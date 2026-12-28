# DLL 25 (id 0x19): walkgroups ("isPointWithinPatchGroup")
# text 0x2E60, rodata 0x50, data 0x410, bss 0xF0
.include "dll.inc"

dll_header 15, 1, 1
dll_ctor   walkgroups_ctor
dll_dtor   walkgroups_dtor
dll_export walkgroupsBuild  # 0
dll_export walkgroupsGetLinks  # 1
dll_export walkgroupsIsWalkable  # 2
dll_export walkgroupsFindLink  # 3
dll_export walkgroupsIsInLink  # 4
dll_export walkgroupsFindPoint  # 5
dll_export walkgroupsFindAnyPoint  # 6
dll_export walkgroupsLinkEnd  # 7
dll_export walkgroupsCurveStart  # 8
dll_export walkgroupsCurveNext  # 9
dll_export walkgroupsCurveSetNext  # 10
dll_export walkgroupsCurveTurn  # 11
dll_export walkgroupsFindSpot  # 12
dll_export walkgroupsFindAnySpot  # 13
dll_export walkgroupsFindSpotByKind  # 14
dll_header_end

dll_got
got_import bzero, 0x10
got_import mmAlloc, 0x14
got_import mmFree, 0x18
got_import gDLL_curves, 0x1C
got_import sqrtf, 0x20
got_import vec3fDistanceSquared, 0x24
got_import bitTableGet, 0x28
got_import sinCosF_A, 0x2C
got_import sinCosF_B, 0x30
got_import gDLL_walkgroups, 0x34
got_import curveEvalHermite, 0x38
got_import curveCoefHermite, 0x3C
got_import curveMoveInit, 0x40
got_import memcpy, 0x44
got_import curveMoveMeasure, 0x48
dll_gp_relocs
    .word walkgroups_ctor
    .word walkgroups_dtor
    .word walkgroupsBuild
    .word walkgroupsEdge
    .word walkgroupsIsInside
    .word walkgroupsFindGroup
    .word walkgroupsGetLinks
    .word walkgroupsIsWalkable
    .word walkgroupsFindLink
    .word walkgroupsIsInLink
    .word walkgroupsLinkEnd
    .word walkgroupsFindPoint
    .word walkgroupsFindAnyPoint
    .word walkgroupsCurveStart
    .word walkgroupsCurveNext
    .word walkgroupsCurveSetNext
    .word walkgroupsCurveTurn
    .word walkgroupsFindSpot
    .word walkgroupsFindAnySpot
    .word walkgroupsFindSpotByKind
dll_data_relocs
dll_got_end

dll_text

glabel walkgroups_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x20
/* 0010 */ sw     $ra, 0x1C($sp)
/* 0014 */ sw     $gp, 0x18($sp)
/* 0018 */ sw     $a0, 0x20($sp)
/* 001C */ lw     $t9, GOT_bzero($gp)
/* 0020 */ lw     $a0, GOT_bss($gp)
/* 0024 */ addiu  $a1, $zero, 0xD9
/* 0028 */ jalr   $t9
/* 002C */ addiu  $a0, $a0, %lo(bss_0)
/* 0030 */ lw     $gp, 0x18($sp)
/* 0034 */ addiu  $a0, $zero, 0x1B20
/* 0038 */ addiu  $a1, $zero, 0x5
/* 003C */ lw     $t9, GOT_mmAlloc($gp)
/* 0040 */ or     $a2, $zero, $zero
/* 0044 */ jalr   $t9
/* 0048 */ nop
/* 004C */ lw     $gp, 0x18($sp)
/* 0050 */ addiu  $a0, $zero, 0x2800
/* 0054 */ addiu  $a1, $zero, 0x5
/* 0058 */ lw     $t9, GOT_mmAlloc($gp)
/* 005C */ lw     $at, GOT_bss($gp)
/* 0060 */ or     $a2, $zero, $zero
/* 0064 */ jalr   $t9
/* 0068 */ sw     $v0, %lo(bss_DC)($at)
/* 006C */ lw     $gp, 0x18($sp)
/* 0070 */ lw     $ra, 0x1C($sp)
/* 0074 */ lw     $at, GOT_bss($gp)
/* 0078 */ sw     $v0, %lo(bss_E0)($at)
/* 007C */ jr     $ra
/* 0080 */ addiu  $sp, $sp, 0x20

glabel walkgroups_dtor
/* 0084 */ lui    $gp, 0x0
/* 0088 */ ori    $gp, $gp, 0x0
/* 008C */ nop
/* 0090 */ addiu  $sp, $sp, -0x20
/* 0094 */ sw     $ra, 0x1C($sp)
/* 0098 */ sw     $gp, 0x18($sp)
/* 009C */ sw     $a0, 0x20($sp)
/* 00A0 */ lw     $t9, GOT_mmFree($gp)
/* 00A4 */ lw     $a0, GOT_bss($gp)
/* 00A8 */ jalr   $t9
/* 00AC */ lw     $a0, %lo(bss_DC)($a0)
/* 00B0 */ lw     $gp, 0x18($sp)
/* 00B4 */ lw     $t9, GOT_mmFree($gp)
/* 00B8 */ lw     $a0, GOT_bss($gp)
/* 00BC */ jalr   $t9
/* 00C0 */ lw     $a0, %lo(bss_E0)($a0)
/* 00C4 */ lw     $gp, 0x18($sp)
/* 00C8 */ lw     $ra, 0x1C($sp)
/* 00CC */ addiu  $sp, $sp, 0x20
/* 00D0 */ jr     $ra
/* 00D4 */ nop

# Makes four-sided areas and the passages between them from curve points of type 0x26.
# export 0
glabel walkgroupsBuild
/* 00D8 */ lui    $gp, 0x0
/* 00DC */ ori    $gp, $gp, 0x0
/* 00E0 */ nop
/* 00E4 */ addiu  $sp, $sp, -0x678
/* 00E8 */ sw     $ra, 0x4C($sp)
/* 00EC */ sw     $fp, 0x48($sp)
/* 00F0 */ sw     $gp, 0x44($sp)
/* 00F4 */ sw     $s7, 0x40($sp)
/* 00F8 */ sw     $s6, 0x3C($sp)
/* 00FC */ sw     $s5, 0x38($sp)
/* 0100 */ sw     $s4, 0x34($sp)
/* 0104 */ sw     $s3, 0x30($sp)
/* 0108 */ sw     $s2, 0x2C($sp)
/* 010C */ sw     $s1, 0x28($sp)
/* 0110 */ sw     $s0, 0x24($sp)
/* 0114 */ sdc1   $f22, 0x18($sp)
/* 0118 */ sdc1   $f20, 0x10($sp)
/* 011C */ lw     $t7, GOT_data($gp)
/* 0120 */ addiu  $t6, $sp, 0x274
/* 0124 */ addiu  $t7, $t7, %lo(data_0)
/* 0128 */ addiu  $t4, $t7, 0x3FC
.L12C:
/* 012C */ lw     $at, 0x0($t7)
/* 0130 */ addiu  $t7, $t7, 0xC
/* 0134 */ addiu  $t6, $t6, 0xC
/* 0138 */ sw     $at, -0xC($t6)
/* 013C */ lw     $at, -0x8($t7)
/* 0140 */ sw     $at, -0x8($t6)
/* 0144 */ lw     $at, -0x4($t7)
/* 0148 */ bne    $t7, $t4, .L12C
/* 014C */ sw     $at, -0x4($t6)
/* 0150 */ lw     $at, 0x0($t7)
/* 0154 */ lw     $t5, GOT_gDLL_curves($gp)
/* 0158 */ addiu  $a0, $sp, 0x264
/* 015C */ sw     $at, 0x0($t6)
/* 0160 */ lw     $t5, 0x0($t5)
/* 0164 */ lw     $t9, 0x0($t5)
/* 0168 */ lw     $t9, 0x10($t9)  # gDLL_curves[3]
/* 016C */ jalr   $t9
/* 0170 */ nop
/* 0174 */ lw     $gp, 0x44($sp)
/* 0178 */ or     $s1, $v0, $zero
/* 017C */ addiu  $a1, $zero, 0xD9
/* 0180 */ lw     $t9, GOT_bzero($gp)
/* 0184 */ lw     $a0, GOT_bss($gp)
/* 0188 */ jalr   $t9
/* 018C */ addiu  $a0, $a0, %lo(bss_0)
/* 0190 */ lw     $gp, 0x44($sp)
/* 0194 */ or     $s0, $zero, $zero
/* 0198 */ addiu  $t7, $zero, 0x1
/* 019C */ lw     $s6, GOT_bss($gp)
/* 01A0 */ addiu  $s6, $s6, %lo(bss_E0)
.L1A4:
/* 01A4 */ lw     $t8, 0x0($s6)
/* 01A8 */ addu   $t4, $t8, $s0
/* 01AC */ addiu  $s0, $s0, 0x28
/* 01B0 */ slti   $at, $s0, 0x2800
/* 01B4 */ bnez   $at, .L1A4
/* 01B8 */ sh     $zero, 0x1C($t4)
/* 01BC */ lw     $fp, GOT_bss($gp)
/* 01C0 */ lw     $t6, 0x264($sp)
/* 01C4 */ or     $t0, $zero, $zero
/* 01C8 */ addiu  $fp, $fp, %lo(bss_E4)
/* 01CC */ blez   $t6, .L944
/* 01D0 */ sw     $t7, 0x0($fp)
/* 01D4 */ lui    $at, 0x4000
/* 01D8 */ mtc1   $at, $f22
/* 01DC */ lw     $at, GOT_ro($gp)
/* 01E0 */ or     $v1, $s1, $zero
/* 01E4 */ addiu  $s5, $zero, 0x28
/* 01E8 */ lwc1   $f20, %lo(ro_24)($at)
/* 01EC */ lw     $s4, 0x4($v1)
.L1F0:
/* 01F0 */ addiu  $at, $zero, 0x26
/* 01F4 */ addiu  $t4, $zero, 0x1
/* 01F8 */ lb     $t5, 0x19($s4)
/* 01FC */ bnel   $t5, $at, .L930
/* 0200 */ lw     $t8, 0x264($sp)
/* 0204 */ lw     $t7, GOT_bss($gp)
/* 0208 */ lbu    $v0, 0x3($s4)
/* 020C */ lw     $t8, GOT_bss($gp)
/* 0210 */ addiu  $t7, $t7, %lo(bss_0)
/* 0214 */ addu   $t6, $v0, $t7
/* 0218 */ lw     $t8, %lo(bss_DC)($t8)
/* 021C */ sb     $t4, 0x0($t6)
/* 0220 */ lb     $t5, 0x4($s4)
/* 0224 */ lwc1   $f10, 0x8($s4)
/* 0228 */ sll    $t9, $v0, 5
/* 022C */ mtc1   $t5, $f4
/* 0230 */ addu   $s0, $t9, $t8
/* 0234 */ or     $a2, $s0, $zero
/* 0238 */ cvt.s.w $f6, $f4
/* 023C */ addiu  $a3, $s0, 0x8
/* 0240 */ addiu  $a0, $sp, 0x24C
/* 0244 */ addiu  $a1, $sp, 0x240
/* 0248 */ mul.s  $f8, $f6, $f20
/* 024C */ add.s  $f18, $f8, $f10
/* 0250 */ swc1   $f18, 0x24C($sp)
/* 0254 */ lb     $t9, 0x5($s4)
/* 0258 */ lwc1   $f10, 0x10($s4)
/* 025C */ mtc1   $t9, $f4
/* 0260 */ lw     $t9, GOT_text($gp)
/* 0264 */ cvt.s.w $f6, $f4
/* 0268 */ addiu  $t9, $t9, %lo(walkgroupsEdge)
/* 026C */ mul.s  $f8, $f6, $f20
/* 0270 */ add.s  $f18, $f8, $f10
/* 0274 */ swc1   $f18, 0x254($sp)
/* 0278 */ lb     $t8, 0x6($s4)
/* 027C */ lwc1   $f10, 0x8($s4)
/* 0280 */ mtc1   $t8, $f4
/* 0284 */ nop
/* 0288 */ cvt.s.w $f6, $f4
/* 028C */ mul.s  $f8, $f6, $f20
/* 0290 */ add.s  $f18, $f8, $f10
/* 0294 */ swc1   $f18, 0x240($sp)
/* 0298 */ lb     $t7, 0x7($s4)
/* 029C */ lwc1   $f10, 0x10($s4)
/* 02A0 */ sw     $t0, 0x270($sp)
/* 02A4 */ mtc1   $t7, $f4
/* 02A8 */ sw     $v1, 0x6C($sp)
/* 02AC */ cvt.s.w $f6, $f4
/* 02B0 */ mul.s  $f8, $f6, $f20
/* 02B4 */ add.s  $f18, $f8, $f10
/* 02B8 */ jalr   $t9
/* 02BC */ swc1   $f18, 0x248($sp)
/* 02C0 */ lb     $t4, 0x30($s4)
/* 02C4 */ lwc1   $f10, 0x8($s4)
/* 02C8 */ lw     $gp, 0x44($sp)
/* 02CC */ mtc1   $t4, $f4
/* 02D0 */ addiu  $a0, $sp, 0x240
/* 02D4 */ lw     $t9, GOT_text($gp)
/* 02D8 */ cvt.s.w $f6, $f4
/* 02DC */ addiu  $a1, $sp, 0x24C
/* 02E0 */ addiu  $t9, $t9, %lo(walkgroupsEdge)
/* 02E4 */ addiu  $a2, $s0, 0x2
/* 02E8 */ addiu  $a3, $s0, 0xC
/* 02EC */ mul.s  $f8, $f6, $f20
/* 02F0 */ add.s  $f18, $f8, $f10
/* 02F4 */ swc1   $f18, 0x24C($sp)
/* 02F8 */ lb     $t6, 0x31($s4)
/* 02FC */ lwc1   $f10, 0x10($s4)
/* 0300 */ mtc1   $t6, $f4
/* 0304 */ nop
/* 0308 */ cvt.s.w $f6, $f4
/* 030C */ mul.s  $f8, $f6, $f20
/* 0310 */ add.s  $f18, $f8, $f10
/* 0314 */ jalr   $t9
/* 0318 */ swc1   $f18, 0x254($sp)
/* 031C */ lb     $t5, 0x32($s4)
/* 0320 */ lwc1   $f10, 0x8($s4)
/* 0324 */ lw     $gp, 0x44($sp)
/* 0328 */ mtc1   $t5, $f4
/* 032C */ addiu  $a0, $sp, 0x24C
/* 0330 */ addiu  $a1, $sp, 0x240
/* 0334 */ cvt.s.w $f6, $f4
/* 0338 */ addiu  $a2, $s0, 0x4
/* 033C */ addiu  $a3, $s0, 0x10
/* 0340 */ mul.s  $f8, $f6, $f20
/* 0344 */ add.s  $f18, $f8, $f10
/* 0348 */ swc1   $f18, 0x240($sp)
/* 034C */ lb     $t9, 0x33($s4)
/* 0350 */ lwc1   $f10, 0x10($s4)
/* 0354 */ mtc1   $t9, $f4
/* 0358 */ lw     $t9, GOT_text($gp)
/* 035C */ cvt.s.w $f6, $f4
/* 0360 */ addiu  $t9, $t9, %lo(walkgroupsEdge)
/* 0364 */ mul.s  $f8, $f6, $f20
/* 0368 */ add.s  $f18, $f8, $f10
/* 036C */ jalr   $t9
/* 0370 */ swc1   $f18, 0x248($sp)
/* 0374 */ lb     $t8, 0x4($s4)
/* 0378 */ lwc1   $f10, 0x8($s4)
/* 037C */ lw     $gp, 0x44($sp)
/* 0380 */ mtc1   $t8, $f4
/* 0384 */ addiu  $a0, $sp, 0x240
/* 0388 */ lw     $t9, GOT_text($gp)
/* 038C */ cvt.s.w $f6, $f4
/* 0390 */ addiu  $a1, $sp, 0x24C
/* 0394 */ addiu  $t9, $t9, %lo(walkgroupsEdge)
/* 0398 */ addiu  $a2, $s0, 0x6
/* 039C */ addiu  $a3, $s0, 0x14
/* 03A0 */ mul.s  $f8, $f6, $f20
/* 03A4 */ add.s  $f18, $f8, $f10
/* 03A8 */ swc1   $f18, 0x24C($sp)
/* 03AC */ lb     $t7, 0x5($s4)
/* 03B0 */ lwc1   $f10, 0x10($s4)
/* 03B4 */ mtc1   $t7, $f4
/* 03B8 */ nop
/* 03BC */ cvt.s.w $f6, $f4
/* 03C0 */ mul.s  $f8, $f6, $f20
/* 03C4 */ add.s  $f18, $f8, $f10
/* 03C8 */ jalr   $t9
/* 03CC */ swc1   $f18, 0x254($sp)
/* 03D0 */ lb     $t4, 0x18($s4)
/* 03D4 */ lwc1   $f6, 0xC($s4)
/* 03D8 */ lw     $gp, 0x44($sp)
/* 03DC */ mtc1   $t4, $f4
/* 03E0 */ or     $t3, $s0, $zero
/* 03E4 */ or     $v1, $zero, $zero
/* 03E8 */ cvt.s.w $f14, $f4
/* 03EC */ or     $s7, $s4, $zero
/* 03F0 */ add.s  $f8, $f14, $f14
/* 03F4 */ add.s  $f10, $f6, $f8
/* 03F8 */ trunc.w.s $f18, $f10
/* 03FC */ mfc1   $t5, $f18
/* 0400 */ nop
/* 0404 */ sh     $t5, 0x18($s0)
/* 0408 */ lb     $t9, 0x1A($s4)
/* 040C */ lwc1   $f6, 0xC($s4)
/* 0410 */ mtc1   $t9, $f4
/* 0414 */ nop
/* 0418 */ cvt.s.w $f16, $f4
/* 041C */ add.s  $f8, $f16, $f16
/* 0420 */ sub.s  $f10, $f6, $f8
/* 0424 */ trunc.w.s $f18, $f10
/* 0428 */ mfc1   $t7, $f18
/* 042C */ nop
/* 0430 */ sh     $t7, 0x1A($s0)
.L434:
/* 0434 */ sb     $zero, 0x1C($t3)
/* 0438 */ lw     $a0, 0x1C($s7)
/* 043C */ sw     $v1, 0x64($sp)
/* 0440 */ bltzl  $a0, .L910
/* 0444 */ lw     $v1, 0x64($sp)
/* 0448 */ lw     $t4, GOT_gDLL_curves($gp)
/* 044C */ sw     $v1, 0x64($sp)
/* 0450 */ sw     $t3, 0x68($sp)
/* 0454 */ lw     $t4, 0x0($t4)
/* 0458 */ addiu  $s0, $zero, 0x1
/* 045C */ lw     $t6, 0x0($t4)
/* 0460 */ lw     $t9, 0x1C($t6)  # gDLL_curves[6]
/* 0464 */ jalr   $t9
/* 0468 */ nop
/* 046C */ lbu    $t5, 0x3($s4)
/* 0470 */ lbu    $t8, 0x3($v0)
/* 0474 */ lw     $t0, 0x0($fp)
/* 0478 */ lw     $gp, 0x44($sp)
/* 047C */ multu  $t5, $t8
/* 0480 */ slti   $at, $t0, 0x2
/* 0484 */ addiu  $t2, $zero, 0x10
/* 0488 */ lw     $t3, 0x68($sp)
/* 048C */ or     $s3, $v0, $zero
/* 0490 */ or     $s1, $zero, $zero
/* 0494 */ mflo   $t1
/* 0498 */ bnel   $at, $zero, .L4D0
/* 049C */ lbu    $t4, 0x1C($t3)
/* 04A0 */ lw     $v1, 0x0($s6)
/* 04A4 */ addiu  $v1, $v1, 0x28
.L4A8:
/* 04A8 */ lhu    $t7, 0x1C($v1)
/* 04AC */ bnel   $t1, $t7, .L4C0
/* 04B0 */ addiu  $s0, $s0, 0x1
/* 04B4 */ b      .L4CC
/* 04B8 */ sb     $s0, 0x1C($t3)
/* 04BC */ addiu  $s0, $s0, 0x1
.L4C0:
/* 04C0 */ slt    $at, $s0, $t0
/* 04C4 */ bnez   $at, .L4A8
/* 04C8 */ addiu  $v1, $v1, 0x28
.L4CC:
/* 04CC */ lbu    $t4, 0x1C($t3)
.L4D0:
/* 04D0 */ or     $v1, $v0, $zero
/* 04D4 */ bnel   $t4, $zero, .L910
/* 04D8 */ lw     $v1, 0x64($sp)
/* 04DC */ lw     $t0, 0x0($fp)
/* 04E0 */ lw     $a0, 0x14($s4)
.L4E4:
/* 04E4 */ lw     $t6, 0x1C($v1)
/* 04E8 */ beql   $a0, $t6, .L500
/* 04EC */ sb     $t0, 0x1C($t3)
/* 04F0 */ addiu  $s1, $s1, 0x4
/* 04F4 */ bne    $s1, $t2, .L4E4
/* 04F8 */ addiu  $v1, $v1, 0x4
/* 04FC */ sb     $t0, 0x1C($t3)
.L500:
/* 0500 */ lw     $t5, 0x0($fp)
/* 0504 */ lw     $t9, 0x0($s6)
/* 0508 */ addiu  $t6, $sp, 0x80
/* 050C */ multu  $t5, $s5
/* 0510 */ addiu  $a0, $sp, 0x24C
/* 0514 */ addiu  $a1, $sp, 0x240
/* 0518 */ mflo   $t8
/* 051C */ addu   $t7, $t9, $t8
/* 0520 */ sh     $t1, 0x1C($t7)
/* 0524 */ lw     $t0, 0x0($fp)
/* 0528 */ lbu    $t5, 0x3($s4)
/* 052C */ sll    $t4, $t0, 1
/* 0530 */ addu   $v0, $t4, $t6
/* 0534 */ sb     $t5, 0x0($v0)
/* 0538 */ lbu    $t9, 0x3($s3)
/* 053C */ multu  $t0, $s5
/* 0540 */ sb     $t9, 0x1($v0)
/* 0544 */ lb     $t8, 0x34($s7)
/* 0548 */ lwc1   $f10, 0x8($s4)
/* 054C */ mtc1   $t8, $f4
/* 0550 */ lw     $t8, 0x0($s6)
/* 0554 */ cvt.s.w $f6, $f4
/* 0558 */ mul.s  $f8, $f6, $f20
/* 055C */ add.s  $f18, $f8, $f10
/* 0560 */ swc1   $f18, 0x24C($sp)
/* 0564 */ lb     $t7, 0x35($s7)
/* 0568 */ lwc1   $f10, 0x10($s4)
/* 056C */ mtc1   $t7, $f4
/* 0570 */ mflo   $t7
/* 0574 */ cvt.s.w $f6, $f4
/* 0578 */ mul.s  $f8, $f6, $f20
/* 057C */ add.s  $f4, $f8, $f10
/* 0580 */ swc1   $f4, 0x254($sp)
/* 0584 */ lb     $t4, 0x36($s7)
/* 0588 */ lwc1   $f4, 0x8($s4)
/* 058C */ mtc1   $t4, $f6
/* 0590 */ addu   $t4, $t8, $t7
/* 0594 */ cvt.s.w $f8, $f6
/* 0598 */ mul.s  $f10, $f8, $f20
/* 059C */ add.s  $f6, $f10, $f4
/* 05A0 */ swc1   $f6, 0x240($sp)
/* 05A4 */ lb     $t6, 0x37($s7)
/* 05A8 */ mtc1   $t6, $f8
/* 05AC */ nop
/* 05B0 */ cvt.s.w $f10, $f8
/* 05B4 */ lwc1   $f8, 0x10($s4)
/* 05B8 */ mul.s  $f4, $f10, $f20
/* 05BC */ add.s  $f10, $f4, $f8
/* 05C0 */ add.s  $f4, $f6, $f18
/* 05C4 */ swc1   $f10, 0x248($sp)
/* 05C8 */ div.s  $f8, $f4, $f22
/* 05CC */ trunc.w.s $f10, $f8
/* 05D0 */ mfc1   $t9, $f10
/* 05D4 */ nop
/* 05D8 */ sh     $t9, 0x1E($t4)
/* 05DC */ lwc1   $f18, 0x254($sp)
/* 05E0 */ lwc1   $f6, 0x248($sp)
/* 05E4 */ lw     $t7, 0x0($fp)
/* 05E8 */ lw     $t8, 0x0($s6)
/* 05EC */ add.s  $f4, $f6, $f18
/* 05F0 */ multu  $t7, $s5
/* 05F4 */ div.s  $f8, $f4, $f22
/* 05F8 */ mflo   $t9
/* 05FC */ addu   $t4, $t8, $t9
/* 0600 */ lw     $t9, GOT_text($gp)
/* 0604 */ addiu  $t9, $t9, %lo(walkgroupsEdge)
/* 0608 */ trunc.w.s $f10, $f8
/* 060C */ mfc1   $t5, $f10
/* 0610 */ nop
/* 0614 */ sh     $t5, 0x20($t4)
/* 0618 */ lw     $t6, 0x0($fp)
/* 061C */ lw     $t8, 0x0($s6)
/* 0620 */ sw     $t3, 0x68($sp)
/* 0624 */ multu  $t6, $s5
/* 0628 */ mflo   $t7
/* 062C */ addu   $s0, $t7, $t8
/* 0630 */ or     $a2, $s0, $zero
/* 0634 */ jalr   $t9
/* 0638 */ addiu  $a3, $s0, 0x8
/* 063C */ addu   $s2, $s3, $s1
/* 0640 */ lb     $t9, 0x34($s2)
/* 0644 */ lwc1   $f8, 0x8($s3)
/* 0648 */ lw     $t4, 0x0($fp)
/* 064C */ mtc1   $t9, $f6
/* 0650 */ lw     $gp, 0x44($sp)
/* 0654 */ multu  $t4, $s5
/* 0658 */ cvt.s.w $f18, $f6
/* 065C */ lw     $t7, 0x0($s6)
/* 0660 */ lw     $t9, GOT_text($gp)
/* 0664 */ addiu  $a0, $sp, 0x240
/* 0668 */ addiu  $a1, $sp, 0x24C
/* 066C */ addiu  $t9, $t9, %lo(walkgroupsEdge)
/* 0670 */ mul.s  $f4, $f18, $f20
/* 0674 */ mflo   $t6
/* 0678 */ addu   $s0, $t6, $t7
/* 067C */ addiu  $a2, $s0, 0x2
/* 0680 */ addiu  $a3, $s0, 0xC
/* 0684 */ add.s  $f10, $f4, $f8
/* 0688 */ swc1   $f10, 0x24C($sp)
/* 068C */ lb     $t5, 0x35($s2)
/* 0690 */ lwc1   $f8, 0x10($s3)
/* 0694 */ mtc1   $t5, $f6
/* 0698 */ nop
/* 069C */ cvt.s.w $f18, $f6
/* 06A0 */ mul.s  $f4, $f18, $f20
/* 06A4 */ add.s  $f10, $f4, $f8
/* 06A8 */ jalr   $t9
/* 06AC */ swc1   $f10, 0x254($sp)
/* 06B0 */ lb     $t8, 0x36($s2)
/* 06B4 */ lwc1   $f8, 0x8($s3)
/* 06B8 */ lw     $t7, 0x0($fp)
/* 06BC */ mtc1   $t8, $f6
/* 06C0 */ lw     $t6, 0x0($s6)
/* 06C4 */ multu  $t7, $s5
/* 06C8 */ cvt.s.w $f18, $f6
/* 06CC */ lw     $gp, 0x44($sp)
/* 06D0 */ addiu  $a0, $sp, 0x24C
/* 06D4 */ addiu  $a1, $sp, 0x240
/* 06D8 */ mul.s  $f4, $f18, $f20
/* 06DC */ mflo   $t8
/* 06E0 */ add.s  $f10, $f4, $f8
/* 06E4 */ swc1   $f10, 0x240($sp)
/* 06E8 */ lb     $t9, 0x37($s2)
/* 06EC */ lwc1   $f8, 0x10($s3)
/* 06F0 */ mtc1   $t9, $f6
/* 06F4 */ addu   $t9, $t6, $t8
/* 06F8 */ cvt.s.w $f18, $f6
/* 06FC */ mul.s  $f4, $f18, $f20
/* 0700 */ lwc1   $f18, 0x24C($sp)
/* 0704 */ add.s  $f6, $f4, $f8
/* 0708 */ add.s  $f4, $f10, $f18
/* 070C */ swc1   $f6, 0x248($sp)
/* 0710 */ div.s  $f8, $f4, $f22
/* 0714 */ trunc.w.s $f6, $f8
/* 0718 */ mfc1   $t4, $f6
/* 071C */ nop
/* 0720 */ sh     $t4, 0x22($t9)
/* 0724 */ lwc1   $f18, 0x254($sp)
/* 0728 */ lwc1   $f10, 0x248($sp)
/* 072C */ lw     $t8, 0x0($fp)
/* 0730 */ lw     $t6, 0x0($s6)
/* 0734 */ add.s  $f4, $f10, $f18
/* 0738 */ multu  $t8, $s5
/* 073C */ div.s  $f8, $f4, $f22
/* 0740 */ mflo   $t4
/* 0744 */ addu   $t9, $t6, $t4
/* 0748 */ trunc.w.s $f6, $f8
/* 074C */ mfc1   $t7, $f6
/* 0750 */ nop
/* 0754 */ sh     $t7, 0x24($t9)
/* 0758 */ lw     $t5, 0x0($fp)
/* 075C */ lw     $t6, 0x0($s6)
/* 0760 */ lw     $t9, GOT_text($gp)
/* 0764 */ multu  $t5, $s5
/* 0768 */ addiu  $t9, $t9, %lo(walkgroupsEdge)
/* 076C */ mflo   $t8
/* 0770 */ addu   $s0, $t8, $t6
/* 0774 */ addiu  $a2, $s0, 0x4
/* 0778 */ jalr   $t9
/* 077C */ addiu  $a3, $s0, 0x10
/* 0780 */ lb     $t4, 0x34($s7)
/* 0784 */ lwc1   $f8, 0x8($s4)
/* 0788 */ lw     $t9, 0x0($fp)
/* 078C */ mtc1   $t4, $f10
/* 0790 */ lw     $gp, 0x44($sp)
/* 0794 */ multu  $t9, $s5
/* 0798 */ cvt.s.w $f18, $f10
/* 079C */ lw     $t8, 0x0($s6)
/* 07A0 */ lw     $t9, GOT_text($gp)
/* 07A4 */ addiu  $a0, $sp, 0x240
/* 07A8 */ addiu  $a1, $sp, 0x24C
/* 07AC */ addiu  $t9, $t9, %lo(walkgroupsEdge)
/* 07B0 */ mul.s  $f4, $f18, $f20
/* 07B4 */ mflo   $t5
/* 07B8 */ addu   $s0, $t5, $t8
/* 07BC */ addiu  $a2, $s0, 0x6
/* 07C0 */ addiu  $a3, $s0, 0x14
/* 07C4 */ add.s  $f6, $f4, $f8
/* 07C8 */ swc1   $f6, 0x24C($sp)
/* 07CC */ lb     $t7, 0x35($s7)
/* 07D0 */ lwc1   $f8, 0x10($s4)
/* 07D4 */ mtc1   $t7, $f10
/* 07D8 */ nop
/* 07DC */ cvt.s.w $f18, $f10
/* 07E0 */ mul.s  $f4, $f18, $f20
/* 07E4 */ add.s  $f6, $f4, $f8
/* 07E8 */ jalr   $t9
/* 07EC */ swc1   $f6, 0x254($sp)
/* 07F0 */ lb     $t6, 0x18($s4)
/* 07F4 */ lb     $t4, 0x18($s3)
/* 07F8 */ lwc1   $f18, 0xC($s4)
/* 07FC */ mtc1   $t6, $f10
/* 0800 */ mtc1   $t4, $f8
/* 0804 */ lwc1   $f6, 0xC($s3)
/* 0808 */ cvt.s.w $f14, $f10
/* 080C */ lw     $gp, 0x44($sp)
/* 0810 */ lw     $t3, 0x68($sp)
/* 0814 */ cvt.s.w $f12, $f8
/* 0818 */ add.s  $f4, $f14, $f14
/* 081C */ add.s  $f10, $f12, $f12
/* 0820 */ add.s  $f0, $f18, $f4
/* 0824 */ add.s  $f2, $f6, $f10
/* 0828 */ c.lt.s $f2, $f0
/* 082C */ nop
/* 0830 */ bc1fl  .L860
/* 0834 */ lw     $t6, 0x0($fp)
/* 0838 */ lw     $t8, 0x0($fp)
/* 083C */ trunc.w.s $f18, $f0
/* 0840 */ lw     $t5, 0x0($s6)
/* 0844 */ multu  $t8, $s5
/* 0848 */ mfc1   $t9, $f18
/* 084C */ mflo   $t6
/* 0850 */ addu   $t4, $t5, $t6
/* 0854 */ b      .L87C
/* 0858 */ sh     $t9, 0x18($t4)
/* 085C */ lw     $t6, 0x0($fp)
.L860:
/* 0860 */ trunc.w.s $f4, $f2
/* 0864 */ lw     $t5, 0x0($s6)
/* 0868 */ multu  $t6, $s5
/* 086C */ mfc1   $t8, $f4
/* 0870 */ mflo   $t9
/* 0874 */ addu   $t4, $t5, $t9
/* 0878 */ sh     $t8, 0x18($t4)
.L87C:
/* 087C */ lb     $t7, 0x1A($s4)
/* 0880 */ lb     $t6, 0x1A($s3)
/* 0884 */ lwc1   $f6, 0xC($s4)
/* 0888 */ mtc1   $t7, $f8
/* 088C */ mtc1   $t6, $f18
/* 0890 */ lwc1   $f4, 0xC($s3)
/* 0894 */ cvt.s.w $f16, $f8
/* 0898 */ cvt.s.w $f12, $f18
/* 089C */ add.s  $f10, $f16, $f16
/* 08A0 */ add.s  $f8, $f12, $f12
/* 08A4 */ sub.s  $f0, $f6, $f10
/* 08A8 */ sub.s  $f2, $f4, $f8
/* 08AC */ c.lt.s $f0, $f2
/* 08B0 */ nop
/* 08B4 */ bc1fl  .L8E4
/* 08B8 */ lw     $t7, 0x0($fp)
/* 08BC */ lw     $t4, 0x0($fp)
/* 08C0 */ trunc.w.s $f6, $f0
/* 08C4 */ lw     $t8, 0x0($s6)
/* 08C8 */ multu  $t4, $s5
/* 08CC */ mfc1   $t9, $f6
/* 08D0 */ mflo   $t7
/* 08D4 */ addu   $t6, $t8, $t7
/* 08D8 */ b      .L900
/* 08DC */ sh     $t9, 0x1A($t6)
/* 08E0 */ lw     $t7, 0x0($fp)
.L8E4:
/* 08E4 */ trunc.w.s $f10, $f2
/* 08E8 */ lw     $t8, 0x0($s6)
/* 08EC */ multu  $t7, $s5
/* 08F0 */ mfc1   $t4, $f10
/* 08F4 */ mflo   $t9
/* 08F8 */ addu   $t6, $t8, $t9
/* 08FC */ sh     $t4, 0x1A($t6)
.L900:
/* 0900 */ lw     $t5, 0x0($fp)
/* 0904 */ addiu  $t7, $t5, 0x1
/* 0908 */ sw     $t7, 0x0($fp)
/* 090C */ lw     $v1, 0x64($sp)
.L910:
/* 0910 */ addiu  $at, $zero, 0x10
/* 0914 */ addiu  $t3, $t3, 0x1
/* 0918 */ addiu  $v1, $v1, 0x4
/* 091C */ bne    $v1, $at, .L434
/* 0920 */ addiu  $s7, $s7, 0x4
/* 0924 */ lw     $t0, 0x270($sp)
/* 0928 */ lw     $v1, 0x6C($sp)
/* 092C */ lw     $t8, 0x264($sp)
.L930:
/* 0930 */ addiu  $t0, $t0, 0x1
/* 0934 */ addiu  $v1, $v1, 0x8
/* 0938 */ slt    $at, $t0, $t8
/* 093C */ bnel   $at, $zero, .L1F0
/* 0940 */ lw     $s4, 0x4($v1)
.L944:
/* 0944 */ lw     $t9, 0x0($fp)
/* 0948 */ addiu  $t0, $zero, 0x1
/* 094C */ addiu  $s0, $zero, 0x28
/* 0950 */ slti   $at, $t9, 0x2
/* 0954 */ bnez   $at, .LCC8
/* 0958 */ addiu  $s3, $sp, 0x82
/* 095C */ lui    $at, 0x41A0
/* 0960 */ mtc1   $at, $f20
/* 0964 */ sw     $t0, 0x270($sp)
.L968:
/* 0968 */ lw     $t8, 0x0($s6)
/* 096C */ lw     $v1, GOT_bss($gp)
/* 0970 */ lbu    $t4, 0x0($s3)
/* 0974 */ addu   $v0, $t8, $s0
/* 0978 */ lw     $v1, %lo(bss_DC)($v1)
/* 097C */ sll    $t6, $t4, 5
/* 0980 */ lh     $t4, 0x1E($v0)
/* 0984 */ lh     $t9, 0x22($v0)
/* 0988 */ addu   $s1, $t6, $v1
/* 098C */ lbu    $t5, 0x1($s3)
/* 0990 */ subu   $t6, $t9, $t4
/* 0994 */ mtc1   $t6, $f18
/* 0998 */ sll    $t7, $t5, 5
/* 099C */ addu   $s2, $t7, $v1
/* 09A0 */ cvt.s.w $f4, $f18
/* 09A4 */ or     $a0, $s1, $zero
/* 09A8 */ swc1   $f4, 0x70($sp)
/* 09AC */ lh     $t7, 0x20($v0)
/* 09B0 */ lh     $t5, 0x24($v0)
/* 09B4 */ subu   $t8, $t5, $t7
/* 09B8 */ mtc1   $t8, $f8
/* 09BC */ nop
/* 09C0 */ cvt.s.w $f6, $f8
/* 09C4 */ swc1   $f6, 0x74($sp)
/* 09C8 */ lh     $t4, 0x20($v0)
/* 09CC */ lh     $t9, 0x1E($v0)
/* 09D0 */ mtc1   $t4, $f18
/* 09D4 */ mtc1   $t9, $f10
/* 09D8 */ lw     $t9, GOT_text($gp)
/* 09DC */ cvt.s.w $f18, $f18
/* 09E0 */ addiu  $t9, $t9, %lo(walkgroupsIsInside)
/* 09E4 */ cvt.s.w $f10, $f10
/* 09E8 */ mfc1   $a2, $f18
/* 09EC */ mfc1   $a1, $f10
/* 09F0 */ jalr   $t9
/* 09F4 */ nop
/* 09F8 */ bnez   $v0, .LB34
/* 09FC */ lw     $gp, 0x44($sp)
/* 0A00 */ lw     $t6, 0x0($s6)
/* 0A04 */ lw     $t9, GOT_text($gp)
/* 0A08 */ or     $a0, $s2, $zero
/* 0A0C */ addu   $v0, $t6, $s0
/* 0A10 */ lh     $t5, 0x1E($v0)
/* 0A14 */ lh     $t7, 0x20($v0)
/* 0A18 */ addiu  $t9, $t9, %lo(walkgroupsIsInside)
/* 0A1C */ mtc1   $t5, $f4
/* 0A20 */ mtc1   $t7, $f8
/* 0A24 */ cvt.s.w $f4, $f4
/* 0A28 */ cvt.s.w $f8, $f8
/* 0A2C */ mfc1   $a1, $f4
/* 0A30 */ mfc1   $a2, $f8
/* 0A34 */ jalr   $t9
/* 0A38 */ nop
/* 0A3C */ bnez   $v0, .LB34
/* 0A40 */ lw     $gp, 0x44($sp)
.LA44:
/* 0A44 */ lwc1   $f18, 0x70($sp)
/* 0A48 */ lw     $t8, 0x0($s6)
/* 0A4C */ or     $a0, $s1, $zero
/* 0A50 */ div.s  $f4, $f18, $f20
/* 0A54 */ addu   $v0, $t8, $s0
/* 0A58 */ lh     $t9, 0x1E($v0)
/* 0A5C */ mtc1   $t9, $f6
/* 0A60 */ nop
/* 0A64 */ cvt.s.w $f10, $f6
/* 0A68 */ add.s  $f8, $f10, $f4
/* 0A6C */ trunc.w.s $f6, $f8
/* 0A70 */ mfc1   $t6, $f6
/* 0A74 */ nop
/* 0A78 */ sh     $t6, 0x1E($v0)
/* 0A7C */ lwc1   $f4, 0x74($sp)
/* 0A80 */ lw     $t5, 0x0($s6)
/* 0A84 */ div.s  $f8, $f4, $f20
/* 0A88 */ addu   $v0, $t5, $s0
/* 0A8C */ lh     $t7, 0x20($v0)
/* 0A90 */ mtc1   $t7, $f18
/* 0A94 */ nop
/* 0A98 */ cvt.s.w $f10, $f18
/* 0A9C */ add.s  $f6, $f10, $f8
/* 0AA0 */ trunc.w.s $f18, $f6
/* 0AA4 */ mfc1   $t9, $f18
/* 0AA8 */ nop
/* 0AAC */ sh     $t9, 0x20($v0)
/* 0AB0 */ lw     $t4, 0x0($s6)
/* 0AB4 */ lw     $t9, GOT_text($gp)
/* 0AB8 */ addu   $v0, $t4, $s0
/* 0ABC */ lh     $t6, 0x1E($v0)
/* 0AC0 */ lh     $t5, 0x20($v0)
/* 0AC4 */ addiu  $t9, $t9, %lo(walkgroupsIsInside)
/* 0AC8 */ mtc1   $t6, $f4
/* 0ACC */ mtc1   $t5, $f10
/* 0AD0 */ cvt.s.w $f4, $f4
/* 0AD4 */ cvt.s.w $f10, $f10
/* 0AD8 */ mfc1   $a1, $f4
/* 0ADC */ mfc1   $a2, $f10
/* 0AE0 */ jalr   $t9
/* 0AE4 */ nop
/* 0AE8 */ bnez   $v0, .LB34
/* 0AEC */ lw     $gp, 0x44($sp)
/* 0AF0 */ lw     $t7, 0x0($s6)
/* 0AF4 */ or     $a0, $s2, $zero
/* 0AF8 */ addu   $v0, $t7, $s0
/* 0AFC */ lh     $t8, 0x1E($v0)
/* 0B00 */ lh     $t9, 0x20($v0)
/* 0B04 */ mtc1   $t8, $f8
/* 0B08 */ mtc1   $t9, $f6
/* 0B0C */ lw     $t9, GOT_text($gp)
/* 0B10 */ cvt.s.w $f8, $f8
/* 0B14 */ addiu  $t9, $t9, %lo(walkgroupsIsInside)
/* 0B18 */ cvt.s.w $f6, $f6
/* 0B1C */ mfc1   $a1, $f8
/* 0B20 */ mfc1   $a2, $f6
/* 0B24 */ jalr   $t9
/* 0B28 */ nop
/* 0B2C */ beqz   $v0, .LA44
/* 0B30 */ lw     $gp, 0x44($sp)
.LB34:
/* 0B34 */ lw     $t4, 0x0($s6)
/* 0B38 */ lw     $t9, GOT_text($gp)
/* 0B3C */ or     $a0, $s1, $zero
/* 0B40 */ addu   $v0, $t4, $s0
/* 0B44 */ lh     $t6, 0x22($v0)
/* 0B48 */ lh     $t5, 0x24($v0)
/* 0B4C */ addiu  $t9, $t9, %lo(walkgroupsIsInside)
/* 0B50 */ mtc1   $t6, $f18
/* 0B54 */ mtc1   $t5, $f4
/* 0B58 */ cvt.s.w $f18, $f18
/* 0B5C */ cvt.s.w $f4, $f4
/* 0B60 */ mfc1   $a1, $f18
/* 0B64 */ mfc1   $a2, $f4
/* 0B68 */ jalr   $t9
/* 0B6C */ nop
/* 0B70 */ bnez   $v0, .LCA8
/* 0B74 */ lw     $gp, 0x44($sp)
/* 0B78 */ lw     $t7, 0x0($s6)
/* 0B7C */ or     $a0, $s2, $zero
/* 0B80 */ addu   $v0, $t7, $s0
/* 0B84 */ lh     $t8, 0x22($v0)
/* 0B88 */ lh     $t9, 0x24($v0)
/* 0B8C */ mtc1   $t8, $f10
/* 0B90 */ mtc1   $t9, $f8
/* 0B94 */ lw     $t9, GOT_text($gp)
/* 0B98 */ cvt.s.w $f10, $f10
/* 0B9C */ addiu  $t9, $t9, %lo(walkgroupsIsInside)
/* 0BA0 */ cvt.s.w $f8, $f8
/* 0BA4 */ mfc1   $a1, $f10
/* 0BA8 */ mfc1   $a2, $f8
/* 0BAC */ jalr   $t9
/* 0BB0 */ nop
/* 0BB4 */ bnez   $v0, .LCA8
/* 0BB8 */ lw     $gp, 0x44($sp)
.LBBC:
/* 0BBC */ lwc1   $f4, 0x70($sp)
/* 0BC0 */ lw     $t4, 0x0($s6)
/* 0BC4 */ or     $a0, $s1, $zero
/* 0BC8 */ div.s  $f10, $f4, $f20
/* 0BCC */ addu   $v0, $t4, $s0
/* 0BD0 */ lh     $t6, 0x22($v0)
/* 0BD4 */ mtc1   $t6, $f6
/* 0BD8 */ nop
/* 0BDC */ cvt.s.w $f18, $f6
/* 0BE0 */ sub.s  $f8, $f18, $f10
/* 0BE4 */ trunc.w.s $f6, $f8
/* 0BE8 */ mfc1   $t7, $f6
/* 0BEC */ nop
/* 0BF0 */ sh     $t7, 0x22($v0)
/* 0BF4 */ lwc1   $f10, 0x74($sp)
/* 0BF8 */ lw     $t8, 0x0($s6)
/* 0BFC */ div.s  $f8, $f10, $f20
/* 0C00 */ addu   $v0, $t8, $s0
/* 0C04 */ lh     $t9, 0x24($v0)
/* 0C08 */ mtc1   $t9, $f4
/* 0C0C */ lw     $t9, GOT_text($gp)
/* 0C10 */ cvt.s.w $f18, $f4
/* 0C14 */ addiu  $t9, $t9, %lo(walkgroupsIsInside)
/* 0C18 */ sub.s  $f6, $f18, $f8
/* 0C1C */ trunc.w.s $f4, $f6
/* 0C20 */ mfc1   $t6, $f4
/* 0C24 */ nop
/* 0C28 */ sh     $t6, 0x24($v0)
/* 0C2C */ lw     $t5, 0x0($s6)
/* 0C30 */ addu   $v0, $t5, $s0
/* 0C34 */ lh     $t7, 0x22($v0)
/* 0C38 */ lh     $t8, 0x24($v0)
/* 0C3C */ mtc1   $t7, $f10
/* 0C40 */ mtc1   $t8, $f18
/* 0C44 */ cvt.s.w $f10, $f10
/* 0C48 */ cvt.s.w $f18, $f18
/* 0C4C */ mfc1   $a1, $f10
/* 0C50 */ mfc1   $a2, $f18
/* 0C54 */ jalr   $t9
/* 0C58 */ nop
/* 0C5C */ bnez   $v0, .LCA8
/* 0C60 */ lw     $gp, 0x44($sp)
/* 0C64 */ lw     $t9, 0x0($s6)
/* 0C68 */ or     $a0, $s2, $zero
/* 0C6C */ addu   $v0, $t9, $s0
/* 0C70 */ lh     $t4, 0x22($v0)
/* 0C74 */ lh     $t6, 0x24($v0)
/* 0C78 */ lw     $t9, GOT_text($gp)
/* 0C7C */ mtc1   $t4, $f8
/* 0C80 */ mtc1   $t6, $f6
/* 0C84 */ addiu  $t9, $t9, %lo(walkgroupsIsInside)
/* 0C88 */ cvt.s.w $f8, $f8
/* 0C8C */ cvt.s.w $f6, $f6
/* 0C90 */ mfc1   $a1, $f8
/* 0C94 */ mfc1   $a2, $f6
/* 0C98 */ jalr   $t9
/* 0C9C */ nop
/* 0CA0 */ beqz   $v0, .LBBC
/* 0CA4 */ lw     $gp, 0x44($sp)
.LCA8:
/* 0CA8 */ lw     $t5, 0x270($sp)
/* 0CAC */ lw     $t8, 0x0($fp)
/* 0CB0 */ addiu  $s0, $s0, 0x28
/* 0CB4 */ addiu  $t7, $t5, 0x1
/* 0CB8 */ slt    $at, $t7, $t8
/* 0CBC */ sw     $t7, 0x270($sp)
/* 0CC0 */ bnez   $at, .L968
/* 0CC4 */ addiu  $s3, $s3, 0x2
.LCC8:
/* 0CC8 */ lw     $ra, 0x4C($sp)
/* 0CCC */ ldc1   $f20, 0x10($sp)
/* 0CD0 */ ldc1   $f22, 0x18($sp)
/* 0CD4 */ lw     $s0, 0x24($sp)
/* 0CD8 */ lw     $s1, 0x28($sp)
/* 0CDC */ lw     $s2, 0x2C($sp)
/* 0CE0 */ lw     $s3, 0x30($sp)
/* 0CE4 */ lw     $s4, 0x34($sp)
/* 0CE8 */ lw     $s5, 0x38($sp)
/* 0CEC */ lw     $s6, 0x3C($sp)
/* 0CF0 */ lw     $s7, 0x40($sp)
/* 0CF4 */ lw     $fp, 0x48($sp)
/* 0CF8 */ jr     $ra
/* 0CFC */ addiu  $sp, $sp, 0x678

# Direction and distance of the line through two points on the ground.
glabel walkgroupsEdge
/* 0D00 */ lui    $gp, 0x0
/* 0D04 */ ori    $gp, $gp, 0x0
/* 0D08 */ nop
/* 0D0C */ addiu  $sp, $sp, -0x30
/* 0D10 */ sw     $ra, 0x1C($sp)
/* 0D14 */ sw     $gp, 0x18($sp)
/* 0D18 */ sw     $a3, 0x3C($sp)
/* 0D1C */ lwc1   $f4, 0x8($a1)
/* 0D20 */ lwc1   $f6, 0x8($a0)
/* 0D24 */ lwc1   $f8, 0x0($a0)
/* 0D28 */ lwc1   $f10, 0x0($a1)
/* 0D2C */ sub.s  $f2, $f4, $f6
/* 0D30 */ lw     $t9, GOT_sqrtf($gp)
/* 0D34 */ sw     $a2, 0x38($sp)
/* 0D38 */ sub.s  $f14, $f8, $f10
/* 0D3C */ mul.s  $f16, $f2, $f2
/* 0D40 */ swc1   $f2, 0x28($sp)
/* 0D44 */ sw     $a0, 0x30($sp)
/* 0D48 */ mul.s  $f18, $f14, $f14
/* 0D4C */ swc1   $f14, 0x24($sp)
/* 0D50 */ jalr   $t9
/* 0D54 */ add.s  $f12, $f16, $f18
/* 0D58 */ mtc1   $zero, $f4
/* 0D5C */ lw     $gp, 0x18($sp)
/* 0D60 */ lw     $a0, 0x30($sp)
/* 0D64 */ c.eq.s $f0, $f4
/* 0D68 */ lw     $a2, 0x38($sp)
/* 0D6C */ lwc1   $f2, 0x28($sp)
/* 0D70 */ lwc1   $f14, 0x24($sp)
/* 0D74 */ bc1t   .LD84
/* 0D78 */ lui    $at, 0x42FE
/* 0D7C */ div.s  $f2, $f2, $f0
/* 0D80 */ div.s  $f14, $f14, $f0
.LD84:
/* 0D84 */ mtc1   $at, $f0
/* 0D88 */ nop
/* 0D8C */ mul.s  $f6, $f2, $f0
/* 0D90 */ nop
/* 0D94 */ mul.s  $f10, $f14, $f0
/* 0D98 */ trunc.w.s $f8, $f6
/* 0D9C */ trunc.w.s $f16, $f10
/* 0DA0 */ mfc1   $t7, $f8
/* 0DA4 */ mfc1   $t9, $f16
/* 0DA8 */ sb     $t7, 0x0($a2)
/* 0DAC */ lb     $t1, 0x0($a2)
/* 0DB0 */ sb     $t9, 0x1($a2)
/* 0DB4 */ lb     $t0, 0x1($a2)
/* 0DB8 */ mtc1   $t1, $f10
/* 0DBC */ lwc1   $f18, 0x8($a0)
/* 0DC0 */ mtc1   $t0, $f4
/* 0DC4 */ cvt.s.w $f16, $f10
/* 0DC8 */ lw     $t2, 0x3C($sp)
/* 0DCC */ cvt.s.w $f6, $f4
/* 0DD0 */ lwc1   $f4, 0x0($a0)
/* 0DD4 */ mul.s  $f8, $f18, $f6
/* 0DD8 */ nop
/* 0DDC */ mul.s  $f18, $f16, $f4
/* 0DE0 */ add.s  $f6, $f8, $f18
/* 0DE4 */ neg.s  $f10, $f6
/* 0DE8 */ swc1   $f10, 0x0($t2)
/* 0DEC */ lw     $ra, 0x1C($sp)
/* 0DF0 */ jr     $ra
/* 0DF4 */ addiu  $sp, $sp, 0x30

# Is a point on the inner side of all four lines?
glabel walkgroupsIsInside
/* 0DF8 */ lui    $gp, 0x0
/* 0DFC */ ori    $gp, $gp, 0x0
/* 0E00 */ nop
/* 0E04 */ mtc1   $a1, $f12
/* 0E08 */ mtc1   $a2, $f14
/* 0E0C */ or     $v0, $zero, $zero
/* 0E10 */ mtc1   $zero, $f0
/* 0E14 */ or     $v1, $zero, $zero
.LE18:
/* 0E18 */ addu   $t6, $a0, $v1
/* 0E1C */ lb     $t7, 0x0($t6)
/* 0E20 */ addu   $t8, $a0, $v1
/* 0E24 */ lb     $t9, 0x1($t8)
/* 0E28 */ mtc1   $t7, $f4
/* 0E2C */ sll    $t0, $v0, 2
/* 0E30 */ mtc1   $t9, $f10
/* 0E34 */ cvt.s.w $f6, $f4
/* 0E38 */ addu   $t1, $a0, $t0
/* 0E3C */ or     $a1, $v1, $zero
/* 0E40 */ addiu  $v1, $a1, 0x2
/* 0E44 */ andi   $t3, $v1, 0xFF
/* 0E48 */ cvt.s.w $f16, $f10
/* 0E4C */ mul.s  $f8, $f6, $f12
/* 0E50 */ lwc1   $f6, 0x8($t1)
/* 0E54 */ or     $v1, $t3, $zero
/* 0E58 */ mul.s  $f18, $f16, $f14
/* 0E5C */ add.s  $f4, $f8, $f18
/* 0E60 */ add.s  $f10, $f6, $f4
/* 0E64 */ c.lt.s $f0, $f10
/* 0E68 */ nop
/* 0E6C */ bc1fl  .LE80
/* 0E70 */ addiu  $v0, $v0, 0x1
/* 0E74 */ b      .LE90
/* 0E78 */ or     $a2, $v0, $zero
/* 0E7C */ addiu  $v0, $v0, 0x1
.LE80:
/* 0E80 */ andi   $a2, $v0, 0xFF
/* 0E84 */ slti   $at, $a2, 0x4
/* 0E88 */ bnez   $at, .LE18
/* 0E8C */ or     $v0, $a2, $zero
.LE90:
/* 0E90 */ addiu  $at, $zero, 0x4
/* 0E94 */ bne    $a2, $at, .LEA4
/* 0E98 */ or     $v0, $zero, $zero
/* 0E9C */ jr     $ra
/* 0EA0 */ addiu  $v0, $zero, 0x1
.LEA4:
/* 0EA4 */ jr     $ra
/* 0EA8 */ nop

# Number of the area that holds a point, starting with the last one found.
glabel walkgroupsFindGroup
/* 0EAC */ lui    $gp, 0x0
/* 0EB0 */ ori    $gp, $gp, 0x0
/* 0EB4 */ nop
/* 0EB8 */ addiu  $sp, $sp, -0x38
/* 0EBC */ lw     $v1, GOT_data($gp)
/* 0EC0 */ sw     $s2, 0x1C($sp)
/* 0EC4 */ or     $s2, $a0, $zero
/* 0EC8 */ sw     $ra, 0x34($sp)
/* 0ECC */ sw     $gp, 0x30($sp)
/* 0ED0 */ sw     $s6, 0x2C($sp)
/* 0ED4 */ sw     $s5, 0x28($sp)
/* 0ED8 */ sw     $s4, 0x24($sp)
/* 0EDC */ sw     $s3, 0x20($sp)
/* 0EE0 */ sw     $s1, 0x18($sp)
/* 0EE4 */ sw     $s0, 0x14($sp)
/* 0EE8 */ lw     $v1, %lo(data_400)($v1)
/* 0EEC */ sll    $s1, $v1, 16
/* 0EF0 */ sra    $t6, $s1, 16
/* 0EF4 */ addiu  $at, $zero, 0xD8
/* 0EF8 */ bne    $v1, $at, .LF08
/* 0EFC */ or     $s1, $t6, $zero
/* 0F00 */ b      .LF14
/* 0F04 */ or     $s0, $zero, $zero
.LF08:
/* 0F08 */ addiu  $s0, $v1, 0x1
/* 0F0C */ sll    $t7, $s0, 16
/* 0F10 */ sra    $s0, $t7, 16
.LF14:
/* 0F14 */ sll    $t9, $v1, 16
/* 0F18 */ sra    $t0, $t9, 16
/* 0F1C */ beq    $t0, $s0, .L108C
/* 0F20 */ addiu  $s6, $zero, 0xD9
/* 0F24 */ lw     $s4, GOT_bss($gp)
/* 0F28 */ lw     $s3, GOT_bss($gp)
/* 0F2C */ addiu  $s5, $zero, -0x1
/* 0F30 */ addiu  $s4, $s4, %lo(bss_DC)
/* 0F34 */ addiu  $s3, $s3, %lo(bss_0)
/* 0F38 */ addu   $t1, $s3, $s1
.LF3C:
/* 0F3C */ lbu    $t2, 0x0($t1)
/* 0F40 */ beql   $t2, $zero, .LFCC
/* 0F44 */ addu   $t7, $s3, $s0
/* 0F48 */ lw     $t4, 0x0($s4)
/* 0F4C */ sll    $t3, $s1, 5
/* 0F50 */ lwc1   $f0, 0x4($s2)
/* 0F54 */ addu   $a0, $t3, $t4
/* 0F58 */ lh     $t5, 0x18($a0)
/* 0F5C */ mtc1   $t5, $f4
/* 0F60 */ nop
/* 0F64 */ cvt.s.w $f6, $f4
/* 0F68 */ c.lt.s $f0, $f6
/* 0F6C */ nop
/* 0F70 */ bc1fl  .LFCC
/* 0F74 */ addu   $t7, $s3, $s0
/* 0F78 */ lh     $t6, 0x1A($a0)
/* 0F7C */ mtc1   $t6, $f8
/* 0F80 */ nop
/* 0F84 */ cvt.s.w $f10, $f8
/* 0F88 */ c.lt.s $f10, $f0
/* 0F8C */ nop
/* 0F90 */ bc1fl  .LFCC
/* 0F94 */ addu   $t7, $s3, $s0
/* 0F98 */ lw     $t9, GOT_text($gp)
/* 0F9C */ lw     $a1, 0x0($s2)
/* 0FA0 */ lw     $a2, 0x8($s2)
/* 0FA4 */ addiu  $t9, $t9, %lo(walkgroupsIsInside)
/* 0FA8 */ jalr   $t9
/* 0FAC */ nop
/* 0FB0 */ beqz   $v0, .LFC8
/* 0FB4 */ lw     $gp, 0x30($sp)
/* 0FB8 */ lw     $at, GOT_data($gp)
/* 0FBC */ or     $v0, $s1, $zero
/* 0FC0 */ b      .L1130
/* 0FC4 */ sw     $s1, %lo(data_400)($at)
.LFC8:
/* 0FC8 */ addu   $t7, $s3, $s0
.LFCC:
/* 0FCC */ lbu    $t8, 0x0($t7)
/* 0FD0 */ beql   $t8, $zero, .L105C
/* 0FD4 */ addiu  $s1, $s1, -0x1
/* 0FD8 */ lw     $t0, 0x0($s4)
/* 0FDC */ sll    $t9, $s0, 5
/* 0FE0 */ lwc1   $f0, 0x4($s2)
/* 0FE4 */ addu   $a0, $t9, $t0
/* 0FE8 */ lh     $t1, 0x18($a0)
/* 0FEC */ mtc1   $t1, $f16
/* 0FF0 */ nop
/* 0FF4 */ cvt.s.w $f18, $f16
/* 0FF8 */ c.lt.s $f0, $f18
/* 0FFC */ nop
/* 1000 */ bc1fl  .L105C
/* 1004 */ addiu  $s1, $s1, -0x1
/* 1008 */ lh     $t2, 0x1A($a0)
/* 100C */ mtc1   $t2, $f4
/* 1010 */ nop
/* 1014 */ cvt.s.w $f6, $f4
/* 1018 */ c.lt.s $f6, $f0
/* 101C */ nop
/* 1020 */ bc1fl  .L105C
/* 1024 */ addiu  $s1, $s1, -0x1
/* 1028 */ lw     $t9, GOT_text($gp)
/* 102C */ lw     $a1, 0x0($s2)
/* 1030 */ lw     $a2, 0x8($s2)
/* 1034 */ addiu  $t9, $t9, %lo(walkgroupsIsInside)
/* 1038 */ jalr   $t9
/* 103C */ nop
/* 1040 */ beqz   $v0, .L1058
/* 1044 */ lw     $gp, 0x30($sp)
/* 1048 */ lw     $at, GOT_data($gp)
/* 104C */ or     $v0, $s0, $zero
/* 1050 */ b      .L1130
/* 1054 */ sw     $s0, %lo(data_400)($at)
.L1058:
/* 1058 */ addiu  $s1, $s1, -0x1
.L105C:
/* 105C */ sll    $t3, $s1, 16
/* 1060 */ sra    $s1, $t3, 16
/* 1064 */ bne    $s1, $s5, .L1070
/* 1068 */ addiu  $s0, $s0, 0x1
/* 106C */ addiu  $s1, $zero, 0xD8
.L1070:
/* 1070 */ sll    $t5, $s0, 16
/* 1074 */ sra    $s0, $t5, 16
/* 1078 */ bne    $s0, $s6, .L1084
/* 107C */ nop
/* 1080 */ or     $s0, $zero, $zero
.L1084:
/* 1084 */ bnel   $s1, $s0, .LF3C
/* 1088 */ addu   $t1, $s3, $s1
.L108C:
/* 108C */ lw     $s3, GOT_bss($gp)
/* 1090 */ lw     $s4, GOT_bss($gp)
/* 1094 */ addiu  $s3, $s3, %lo(bss_0)
/* 1098 */ addu   $t7, $s3, $s1
/* 109C */ lbu    $t8, 0x0($t7)
/* 10A0 */ addiu  $s4, $s4, %lo(bss_DC)
/* 10A4 */ beql   $t8, $zero, .L1130
/* 10A8 */ or     $v0, $zero, $zero
/* 10AC */ lw     $t0, 0x0($s4)
/* 10B0 */ sll    $t9, $s1, 5
/* 10B4 */ lwc1   $f0, 0x4($s2)
/* 10B8 */ addu   $a0, $t9, $t0
/* 10BC */ lh     $t1, 0x18($a0)
/* 10C0 */ mtc1   $t1, $f8
/* 10C4 */ nop
/* 10C8 */ cvt.s.w $f10, $f8
/* 10CC */ c.lt.s $f0, $f10
/* 10D0 */ nop
/* 10D4 */ bc1fl  .L1130
/* 10D8 */ or     $v0, $zero, $zero
/* 10DC */ lh     $t2, 0x1A($a0)
/* 10E0 */ mtc1   $t2, $f16
/* 10E4 */ nop
/* 10E8 */ cvt.s.w $f18, $f16
/* 10EC */ c.lt.s $f18, $f0
/* 10F0 */ nop
/* 10F4 */ bc1fl  .L1130
/* 10F8 */ or     $v0, $zero, $zero
/* 10FC */ lw     $t9, GOT_text($gp)
/* 1100 */ lw     $a1, 0x0($s2)
/* 1104 */ lw     $a2, 0x8($s2)
/* 1108 */ addiu  $t9, $t9, %lo(walkgroupsIsInside)
/* 110C */ jalr   $t9
/* 1110 */ nop
/* 1114 */ beqz   $v0, .L112C
/* 1118 */ lw     $gp, 0x30($sp)
/* 111C */ lw     $at, GOT_data($gp)
/* 1120 */ or     $v0, $s1, $zero
/* 1124 */ b      .L1130
/* 1128 */ sw     $s1, %lo(data_400)($at)
.L112C:
/* 112C */ or     $v0, $zero, $zero
.L1130:
/* 1130 */ lw     $ra, 0x34($sp)
/* 1134 */ lw     $s0, 0x14($sp)
/* 1138 */ lw     $s1, 0x18($sp)
/* 113C */ lw     $s2, 0x1C($sp)
/* 1140 */ lw     $s3, 0x20($sp)
/* 1144 */ lw     $s4, 0x24($sp)
/* 1148 */ lw     $s5, 0x28($sp)
/* 114C */ lw     $s6, 0x2C($sp)
/* 1150 */ jr     $ra
/* 1154 */ addiu  $sp, $sp, 0x38

# Area at a point and the numbers of its passages.
# export 1
glabel walkgroupsGetLinks
/* 1158 */ lui    $gp, 0x0
/* 115C */ ori    $gp, $gp, 0x0
/* 1160 */ nop
/* 1164 */ addiu  $sp, $sp, -0x28
/* 1168 */ sw     $s1, 0x1C($sp)
/* 116C */ sw     $s0, 0x18($sp)
/* 1170 */ or     $s0, $a1, $zero
/* 1174 */ or     $s1, $a0, $zero
/* 1178 */ sw     $ra, 0x24($sp)
/* 117C */ sw     $gp, 0x20($sp)
/* 1180 */ lw     $t9, GOT_text($gp)
/* 1184 */ or     $a0, $s1, $zero
/* 1188 */ addiu  $t9, $t9, %lo(walkgroupsFindGroup)
/* 118C */ jalr   $t9
/* 1190 */ nop
/* 1194 */ lw     $gp, 0x20($sp)
/* 1198 */ beqz   $s0, .L12E4
/* 119C */ andi   $ra, $v0, 0xFF
/* 11A0 */ andi   $t1, $v0, 0xFF
/* 11A4 */ beqz   $t1, .L12E4
/* 11A8 */ or     $a3, $zero, $zero
/* 11AC */ lw     $t4, GOT_bss($gp)
/* 11B0 */ lw     $t2, GOT_bss($gp)
/* 11B4 */ mtc1   $zero, $f12
/* 11B8 */ sb     $t1, 0x0($s0)
/* 11BC */ sb     $zero, 0x1($s0)
/* 11C0 */ addiu  $t0, $zero, 0x1
/* 11C4 */ addiu  $t5, $zero, 0x4
/* 11C8 */ addiu  $t3, $zero, 0x28
/* 11CC */ addiu  $t4, $t4, %lo(bss_E0)
/* 11D0 */ addiu  $t2, $t2, %lo(bss_DC)
.L11D4:
/* 11D4 */ lw     $t6, 0x0($t2)
/* 11D8 */ sll    $t7, $t1, 5
/* 11DC */ or     $v0, $t0, $zero
/* 11E0 */ addu   $t8, $t6, $t7
/* 11E4 */ addu   $t9, $t8, $a3
/* 11E8 */ lbu    $a1, 0x1C($t9)
/* 11EC */ sll    $t8, $a3, 1
/* 11F0 */ addu   $t6, $s0, $t8
/* 11F4 */ beql   $a1, $zero, .L12C4
/* 11F8 */ sh     $zero, 0x2($t6)
/* 11FC */ multu  $a1, $t3
/* 1200 */ lw     $t7, 0x0($t4)
/* 1204 */ sll    $t9, $a3, 1
/* 1208 */ or     $v0, $zero, $zero
/* 120C */ or     $a0, $zero, $zero
/* 1210 */ mflo   $t6
/* 1214 */ addu   $v1, $t6, $t7
/* 1218 */ lhu    $t8, 0x1C($v1)
/* 121C */ addu   $t6, $s0, $t9
/* 1220 */ sh     $t8, 0x2($t6)
/* 1224 */ lwc1   $f2, 0x8($s1)
/* 1228 */ lwc1   $f0, 0x0($s1)
.L122C:
/* 122C */ addu   $t7, $v1, $a0
/* 1230 */ lb     $t9, 0x0($t7)
/* 1234 */ addu   $t8, $v1, $a0
/* 1238 */ lb     $t6, 0x1($t8)
/* 123C */ mtc1   $t9, $f4
/* 1240 */ sll    $t7, $v0, 2
/* 1244 */ mtc1   $t6, $f10
/* 1248 */ cvt.s.w $f6, $f4
/* 124C */ addu   $t9, $v1, $t7
/* 1250 */ or     $a1, $a0, $zero
/* 1254 */ addiu  $a0, $a1, 0x2
/* 1258 */ andi   $t6, $a0, 0xFF
/* 125C */ cvt.s.w $f16, $f10
/* 1260 */ mul.s  $f8, $f6, $f0
/* 1264 */ lwc1   $f6, 0x8($t9)
/* 1268 */ or     $a0, $t6, $zero
/* 126C */ mul.s  $f18, $f16, $f2
/* 1270 */ add.s  $f4, $f8, $f18
/* 1274 */ add.s  $f10, $f6, $f4
/* 1278 */ c.lt.s $f12, $f10
/* 127C */ nop
/* 1280 */ bc1fl  .L1294
/* 1284 */ addiu  $v0, $v0, 0x1
/* 1288 */ b      .L12A4
/* 128C */ or     $a2, $v0, $zero
/* 1290 */ addiu  $v0, $v0, 0x1
.L1294:
/* 1294 */ andi   $a2, $v0, 0xFF
/* 1298 */ slti   $at, $a2, 0x4
/* 129C */ bnez   $at, .L122C
/* 12A0 */ or     $v0, $a2, $zero
.L12A4:
/* 12A4 */ bne    $t5, $a2, .L12B8
/* 12A8 */ nop
/* 12AC */ lbu    $t7, 0x1($s0)
/* 12B0 */ or     $t9, $t7, $t0
/* 12B4 */ sb     $t9, 0x1($s0)
.L12B8:
/* 12B8 */ b      .L12C4
/* 12BC */ or     $v0, $t0, $zero
/* 12C0 */ sh     $zero, 0x2($t6)
.L12C4:
/* 12C4 */ addiu  $a3, $a3, 0x1
/* 12C8 */ andi   $t7, $a3, 0xFF
/* 12CC */ sll    $t0, $v0, 1
/* 12D0 */ andi   $t9, $t0, 0xFF
/* 12D4 */ slti   $at, $t7, 0x4
/* 12D8 */ or     $t0, $t9, $zero
/* 12DC */ bnez   $at, .L11D4
/* 12E0 */ or     $a3, $t7, $zero
.L12E4:
/* 12E4 */ or     $v0, $ra, $zero
/* 12E8 */ lw     $ra, 0x24($sp)
/* 12EC */ lw     $s0, 0x18($sp)
/* 12F0 */ lw     $s1, 0x1C($sp)
/* 12F4 */ jr     $ra
/* 12F8 */ addiu  $sp, $sp, 0x28

# Is a point in any area or passage?
# export 2
glabel walkgroupsIsWalkable
/* 12FC */ lui    $gp, 0x0
/* 1300 */ ori    $gp, $gp, 0x0
/* 1304 */ nop
/* 1308 */ addiu  $sp, $sp, -0x20
/* 130C */ sw     $ra, 0x1C($sp)
/* 1310 */ sw     $gp, 0x18($sp)
/* 1314 */ or     $a3, $a0, $zero
/* 1318 */ lw     $t9, GOT_text($gp)
/* 131C */ or     $a0, $a3, $zero
/* 1320 */ sw     $a3, 0x20($sp)
/* 1324 */ addiu  $t9, $t9, %lo(walkgroupsFindGroup)
/* 1328 */ jalr   $t9
/* 132C */ nop
/* 1330 */ lw     $gp, 0x18($sp)
/* 1334 */ beqz   $v0, .L1344
/* 1338 */ lw     $a3, 0x20($sp)
/* 133C */ b      .L1464
/* 1340 */ addiu  $v0, $zero, 0x1
.L1344:
/* 1344 */ lw     $t2, GOT_bss($gp)
/* 1348 */ addiu  $a2, $zero, 0x1
/* 134C */ addiu  $t1, $zero, 0x4
/* 1350 */ lw     $t2, %lo(bss_E4)($t2)
/* 1354 */ addiu  $t0, $zero, 0x28
/* 1358 */ slti   $at, $t2, 0x2
/* 135C */ bnel   $at, $zero, .L1464
/* 1360 */ or     $v0, $zero, $zero
/* 1364 */ lw     $t3, GOT_bss($gp)
/* 1368 */ mtc1   $zero, $f12
/* 136C */ lwc1   $f14, 0x4($a3)
/* 1370 */ lw     $t3, %lo(bss_E0)($t3)
.L1374:
/* 1374 */ multu  $a2, $t0
/* 1378 */ addiu  $a2, $a2, 0x1
/* 137C */ mflo   $t6
/* 1380 */ addu   $a1, $t6, $t3
/* 1384 */ lh     $t7, 0x18($a1)
/* 1388 */ mtc1   $t7, $f4
/* 138C */ nop
/* 1390 */ cvt.s.w $f6, $f4
/* 1394 */ c.lt.s $f14, $f6
/* 1398 */ nop
/* 139C */ bc1fl  .L1450
/* 13A0 */ sll    $t5, $a2, 16
/* 13A4 */ lh     $t8, 0x1A($a1)
/* 13A8 */ or     $a0, $zero, $zero
/* 13AC */ or     $v1, $zero, $zero
/* 13B0 */ mtc1   $t8, $f8
/* 13B4 */ nop
/* 13B8 */ cvt.s.w $f10, $f8
/* 13BC */ c.lt.s $f10, $f14
/* 13C0 */ nop
/* 13C4 */ bc1fl  .L1450
/* 13C8 */ sll    $t5, $a2, 16
/* 13CC */ lwc1   $f0, 0x0($a3)
/* 13D0 */ lwc1   $f2, 0x8($a3)
.L13D4:
/* 13D4 */ addu   $v0, $a1, $v1
/* 13D8 */ lb     $t9, 0x0($v0)
/* 13DC */ lb     $t4, 0x1($v0)
/* 13E0 */ sll    $t5, $a0, 2
/* 13E4 */ mtc1   $t9, $f16
/* 13E8 */ mtc1   $t4, $f6
/* 13EC */ addu   $t6, $a1, $t5
/* 13F0 */ cvt.s.w $f18, $f16
/* 13F4 */ addiu  $v1, $v1, 0x2
/* 13F8 */ cvt.s.w $f8, $f6
/* 13FC */ mul.s  $f4, $f18, $f0
/* 1400 */ lwc1   $f18, 0x8($t6)
/* 1404 */ mul.s  $f10, $f8, $f2
/* 1408 */ add.s  $f16, $f4, $f10
/* 140C */ add.s  $f6, $f18, $f16
/* 1410 */ c.lt.s $f12, $f6
/* 1414 */ nop
/* 1418 */ bc1t   .L143C
/* 141C */ nop
/* 1420 */ addiu  $a0, $a0, 0x1
/* 1424 */ sll    $t7, $a0, 16
/* 1428 */ sra    $a0, $t7, 16
/* 142C */ slti   $at, $a0, 0x4
/* 1430 */ sll    $t9, $v1, 16
/* 1434 */ bnez   $at, .L13D4
/* 1438 */ sra    $v1, $t9, 16
.L143C:
/* 143C */ bnel   $a0, $t1, .L1450
/* 1440 */ sll    $t5, $a2, 16
/* 1444 */ b      .L1464
/* 1448 */ addiu  $v0, $zero, 0x1
/* 144C */ sll    $t5, $a2, 16
.L1450:
/* 1450 */ sra    $a2, $t5, 16
/* 1454 */ slt    $at, $a2, $t2
/* 1458 */ bnez   $at, .L1374
/* 145C */ nop
/* 1460 */ or     $v0, $zero, $zero
.L1464:
/* 1464 */ lw     $ra, 0x1C($sp)
/* 1468 */ addiu  $sp, $sp, 0x20
/* 146C */ jr     $ra
/* 1470 */ nop

# Passage of an area that holds a point.
# export 3
glabel walkgroupsFindLink
/* 1474 */ lui    $gp, 0x0
/* 1478 */ ori    $gp, $gp, 0x0
/* 147C */ nop
/* 1480 */ addiu  $sp, $sp, -0x8
/* 1484 */ sw     $s0, 0x4($sp)
/* 1488 */ or     $s0, $a0, $zero
/* 148C */ lw     $t6, GOT_bss($gp)
/* 1490 */ lw     $t4, GOT_bss($gp)
/* 1494 */ lw     $t2, GOT_bss($gp)
/* 1498 */ addiu  $t6, $t6, %lo(bss_0)
/* 149C */ addu   $t7, $a1, $t6
/* 14A0 */ mtc1   $zero, $f12
/* 14A4 */ lbu    $v1, 0x0($t7)
/* 14A8 */ or     $v0, $zero, $zero
/* 14AC */ addiu  $t5, $zero, 0x4
/* 14B0 */ addiu  $t3, $zero, 0x28
/* 14B4 */ addiu  $t4, $t4, %lo(bss_E0)
/* 14B8 */ addiu  $t2, $t2, %lo(bss_DC)
.L14BC:
/* 14BC */ beql   $v1, $zero, .L1590
/* 14C0 */ addiu  $v0, $v0, 0x1
/* 14C4 */ lw     $t8, 0x0($t2)
/* 14C8 */ sll    $t9, $a1, 5
/* 14CC */ addu   $t6, $t8, $t9
/* 14D0 */ addu   $t7, $t6, $v0
/* 14D4 */ lbu    $a0, 0x1C($t7)
/* 14D8 */ beql   $a0, $zero, .L1590
/* 14DC */ addiu  $v0, $v0, 0x1
/* 14E0 */ multu  $a0, $t3
/* 14E4 */ lw     $t9, 0x0($t4)
/* 14E8 */ or     $a3, $zero, $zero
/* 14EC */ or     $t0, $zero, $zero
/* 14F0 */ lwc1   $f0, 0x0($s0)
/* 14F4 */ lwc1   $f2, 0x8($s0)
/* 14F8 */ mflo   $t8
/* 14FC */ addu   $a2, $t8, $t9
/* 1500 */ nop
.L1504:
/* 1504 */ addu   $t6, $a2, $t0
/* 1508 */ lb     $t7, 0x0($t6)
/* 150C */ addu   $t8, $a2, $t0
/* 1510 */ lb     $t9, 0x1($t8)
/* 1514 */ mtc1   $t7, $f4
/* 1518 */ sll    $t6, $a3, 2
/* 151C */ mtc1   $t9, $f10
/* 1520 */ cvt.s.w $f6, $f4
/* 1524 */ addu   $t7, $a2, $t6
/* 1528 */ or     $a0, $t0, $zero
/* 152C */ addiu  $t0, $a0, 0x2
/* 1530 */ cvt.s.w $f16, $f10
/* 1534 */ mul.s  $f8, $f6, $f0
/* 1538 */ lwc1   $f6, 0x8($t7)
/* 153C */ mul.s  $f18, $f16, $f2
/* 1540 */ add.s  $f4, $f8, $f18
/* 1544 */ add.s  $f10, $f6, $f4
/* 1548 */ c.lt.s $f12, $f10
/* 154C */ nop
/* 1550 */ bc1fl  .L1564
/* 1554 */ addiu  $a3, $a3, 0x1
/* 1558 */ b      .L157C
/* 155C */ or     $t1, $a3, $zero
/* 1560 */ addiu  $a3, $a3, 0x1
.L1564:
/* 1564 */ andi   $t1, $a3, 0xFF
/* 1568 */ slti   $at, $t1, 0x4
/* 156C */ andi   $t9, $t0, 0xFF
/* 1570 */ or     $t0, $t9, $zero
/* 1574 */ bnez   $at, .L1504
/* 1578 */ or     $a3, $t1, $zero
.L157C:
/* 157C */ bnel   $t5, $t1, .L1590
/* 1580 */ addiu  $v0, $v0, 0x1
/* 1584 */ b      .L15A4
/* 1588 */ lhu    $v0, 0x1C($a2)
/* 158C */ addiu  $v0, $v0, 0x1
.L1590:
/* 1590 */ andi   $t6, $v0, 0xFF
/* 1594 */ slti   $at, $t6, 0x4
/* 1598 */ bnez   $at, .L14BC
/* 159C */ or     $v0, $t6, $zero
/* 15A0 */ or     $v0, $zero, $zero
.L15A4:
/* 15A4 */ lw     $s0, 0x4($sp)
/* 15A8 */ jr     $ra
/* 15AC */ addiu  $sp, $sp, 0x8

# Is a point in the given passage of an area?
# export 4
glabel walkgroupsIsInLink
/* 15B0 */ lui    $gp, 0x0
/* 15B4 */ ori    $gp, $gp, 0x0
/* 15B8 */ nop
/* 15BC */ sw     $a0, 0x0($sp)
/* 15C0 */ lw     $t6, GOT_bss($gp)
/* 15C4 */ lw     $t0, GOT_bss($gp)
/* 15C8 */ sll    $t7, $a1, 5
/* 15CC */ lw     $t6, %lo(bss_DC)($t6)
/* 15D0 */ addiu  $a1, $zero, 0x28
/* 15D4 */ or     $v0, $zero, $zero
/* 15D8 */ addiu  $t0, $t0, %lo(bss_E0)
/* 15DC */ addu   $a3, $t6, $t7
.L15E0:
/* 15E0 */ addu   $t8, $a3, $v0
/* 15E4 */ lbu    $v1, 0x1C($t8)
/* 15E8 */ addiu  $v0, $v0, 0x1
/* 15EC */ andi   $t3, $v0, 0xFF
/* 15F0 */ beqz   $v1, .L16C0
/* 15F4 */ slti   $at, $t3, 0x4
/* 15F8 */ multu  $v1, $a1
/* 15FC */ lw     $t1, 0x0($t0)
/* 1600 */ mflo   $t9
/* 1604 */ addu   $a0, $t9, $t1
/* 1608 */ lhu    $t2, 0x1C($a0)
/* 160C */ bne    $a2, $t2, .L16C0
/* 1610 */ nop
/* 1614 */ lw     $t3, 0x0($sp)
/* 1618 */ mtc1   $zero, $f12
/* 161C */ or     $v0, $zero, $zero
/* 1620 */ or     $v1, $zero, $zero
/* 1624 */ lwc1   $f0, 0x0($t3)
/* 1628 */ lwc1   $f2, 0x8($t3)
.L162C:
/* 162C */ addu   $t4, $a0, $v1
/* 1630 */ lb     $t5, 0x0($t4)
/* 1634 */ addu   $t6, $a0, $v1
/* 1638 */ lb     $t7, 0x1($t6)
/* 163C */ mtc1   $t5, $f4
/* 1640 */ sll    $t8, $v0, 2
/* 1644 */ mtc1   $t7, $f10
/* 1648 */ cvt.s.w $f6, $f4
/* 164C */ addu   $t9, $a0, $t8
/* 1650 */ or     $a1, $v1, $zero
/* 1654 */ addiu  $v1, $a1, 0x2
/* 1658 */ andi   $t2, $v1, 0xFF
/* 165C */ cvt.s.w $f16, $f10
/* 1660 */ mul.s  $f8, $f6, $f0
/* 1664 */ lwc1   $f6, 0x8($t9)
/* 1668 */ or     $v1, $t2, $zero
/* 166C */ mul.s  $f18, $f16, $f2
/* 1670 */ add.s  $f4, $f8, $f18
/* 1674 */ add.s  $f10, $f6, $f4
/* 1678 */ c.lt.s $f12, $f10
/* 167C */ nop
/* 1680 */ bc1fl  .L1694
/* 1684 */ addiu  $v0, $v0, 0x1
/* 1688 */ b      .L16A4
/* 168C */ or     $a2, $v0, $zero
/* 1690 */ addiu  $v0, $v0, 0x1
.L1694:
/* 1694 */ andi   $a2, $v0, 0xFF
/* 1698 */ slti   $at, $a2, 0x4
/* 169C */ bnez   $at, .L162C
/* 16A0 */ or     $v0, $a2, $zero
.L16A4:
/* 16A4 */ addiu  $at, $zero, 0x4
/* 16A8 */ bne    $a2, $at, .L16B8
/* 16AC */ nop
/* 16B0 */ jr     $ra
/* 16B4 */ addiu  $v0, $zero, 0x1
.L16B8:
/* 16B8 */ jr     $ra
/* 16BC */ or     $v0, $zero, $zero
.L16C0:
/* 16C0 */ bnez   $at, .L15E0
/* 16C4 */ or     $v0, $t3, $zero
/* 16C8 */ or     $v0, $zero, $zero
/* 16CC */ jr     $ra
/* 16D0 */ nop

# The nearer of the two ends of a passage.
# export 7
glabel walkgroupsLinkEnd
/* 16D4 */ lui    $gp, 0x0
/* 16D8 */ ori    $gp, $gp, 0x0
/* 16DC */ nop
/* 16E0 */ addiu  $sp, $sp, -0x38
/* 16E4 */ sw     $s0, 0x14($sp)
/* 16E8 */ or     $s0, $a2, $zero
/* 16EC */ sw     $ra, 0x1C($sp)
/* 16F0 */ sw     $gp, 0x18($sp)
/* 16F4 */ sw     $a0, 0x38($sp)
/* 16F8 */ lw     $a3, GOT_bss($gp)
/* 16FC */ or     $v0, $zero, $zero
/* 1700 */ addiu  $a0, $zero, 0x28
/* 1704 */ lw     $a3, %lo(bss_E0)($a3)
.L1708:
/* 1708 */ multu  $v0, $a0
/* 170C */ addiu  $v0, $v0, 0x1
/* 1710 */ andi   $t7, $v0, 0xFF
/* 1714 */ slti   $at, $t7, 0x100
/* 1718 */ mflo   $a2
/* 171C */ addu   $v1, $a3, $a2
/* 1720 */ lhu    $t6, 0x1C($v1)
/* 1724 */ beql   $s0, $t6, .L1748
/* 1728 */ lh     $t8, 0x1E($v1)
/* 172C */ bnez   $at, .L1708
/* 1730 */ or     $v0, $t7, $zero
/* 1734 */ sll    $a2, $t7, 2
/* 1738 */ addu   $a2, $a2, $t7
/* 173C */ sll    $a2, $a2, 3
/* 1740 */ addu   $v1, $a3, $a2
/* 1744 */ lh     $t8, 0x1E($v1)
.L1748:
/* 1748 */ lw     $s0, GOT_bss($gp)
/* 174C */ mtc1   $t8, $f4
/* 1750 */ addiu  $s0, $s0, %lo(bss_E0)
/* 1754 */ cvt.s.w $f6, $f4
/* 1758 */ swc1   $f6, 0x0($a1)
/* 175C */ lw     $t9, 0x38($sp)
/* 1760 */ lwc1   $f8, 0x4($t9)
/* 1764 */ swc1   $f8, 0x4($a1)
/* 1768 */ lw     $t0, 0x0($s0)
/* 176C */ addu   $t1, $t0, $a2
/* 1770 */ lh     $t2, 0x20($t1)
/* 1774 */ mtc1   $t2, $f10
/* 1778 */ nop
/* 177C */ cvt.s.w $f16, $f10
/* 1780 */ swc1   $f16, 0x8($a1)
/* 1784 */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 1788 */ sw     $a2, 0x24($sp)
/* 178C */ sw     $a1, 0x3C($sp)
/* 1790 */ jalr   $t9
/* 1794 */ lw     $a0, 0x38($sp)
/* 1798 */ lw     $a2, 0x24($sp)
/* 179C */ lw     $t3, 0x0($s0)
/* 17A0 */ swc1   $f0, 0x30($sp)
/* 17A4 */ lw     $a1, 0x3C($sp)
/* 17A8 */ addu   $t4, $t3, $a2
/* 17AC */ lh     $t5, 0x22($t4)
/* 17B0 */ lw     $gp, 0x18($sp)
/* 17B4 */ mtc1   $t5, $f18
/* 17B8 */ nop
/* 17BC */ cvt.s.w $f4, $f18
/* 17C0 */ swc1   $f4, 0x0($a1)
/* 17C4 */ lw     $t6, 0x0($s0)
/* 17C8 */ addu   $t7, $t6, $a2
/* 17CC */ lh     $t8, 0x24($t7)
/* 17D0 */ mtc1   $t8, $f6
/* 17D4 */ nop
/* 17D8 */ cvt.s.w $f8, $f6
/* 17DC */ swc1   $f8, 0x8($a1)
/* 17E0 */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 17E4 */ lw     $a0, 0x38($sp)
/* 17E8 */ jalr   $t9
/* 17EC */ nop
/* 17F0 */ lwc1   $f10, 0x30($sp)
/* 17F4 */ lw     $gp, 0x18($sp)
/* 17F8 */ lw     $a1, 0x3C($sp)
/* 17FC */ c.lt.s $f0, $f10
/* 1800 */ lw     $a2, 0x24($sp)
/* 1804 */ bc1fl  .L1818
/* 1808 */ lw     $t9, 0x0($s0)
/* 180C */ b      .L1850
/* 1810 */ addiu  $v0, $zero, 0x1
/* 1814 */ lw     $t9, 0x0($s0)
.L1818:
/* 1818 */ addiu  $v0, $zero, 0x1
/* 181C */ addu   $t0, $t9, $a2
/* 1820 */ lh     $t1, 0x1E($t0)
/* 1824 */ mtc1   $t1, $f16
/* 1828 */ nop
/* 182C */ cvt.s.w $f18, $f16
/* 1830 */ swc1   $f18, 0x0($a1)
/* 1834 */ lw     $t2, 0x0($s0)
/* 1838 */ addu   $t3, $t2, $a2
/* 183C */ lh     $t4, 0x20($t3)
/* 1840 */ mtc1   $t4, $f4
/* 1844 */ nop
/* 1848 */ cvt.s.w $f6, $f4
/* 184C */ swc1   $f6, 0x8($a1)
.L1850:
/* 1850 */ lw     $ra, 0x1C($sp)
/* 1854 */ lw     $s0, 0x14($sp)
/* 1858 */ addiu  $sp, $sp, 0x38
/* 185C */ jr     $ra
/* 1860 */ nop

# Nearest curve point of type 0x24 whose game bits allow it.
# export 5
glabel walkgroupsFindPoint
/* 1864 */ lui    $gp, 0x0
/* 1868 */ ori    $gp, $gp, 0x0
/* 186C */ nop
/* 1870 */ addiu  $sp, $sp, -0x78
/* 1874 */ sw     $s6, 0x34($sp)
/* 1878 */ sw     $s5, 0x30($sp)
/* 187C */ sw     $s4, 0x2C($sp)
/* 1880 */ or     $s4, $a0, $zero
/* 1884 */ or     $s5, $a1, $zero
/* 1888 */ or     $s6, $a2, $zero
/* 188C */ sw     $ra, 0x44($sp)
/* 1890 */ sw     $fp, 0x40($sp)
/* 1894 */ sw     $gp, 0x3C($sp)
/* 1898 */ sw     $s7, 0x38($sp)
/* 189C */ sw     $s3, 0x28($sp)
/* 18A0 */ sw     $s2, 0x24($sp)
/* 18A4 */ sw     $s1, 0x20($sp)
/* 18A8 */ sw     $s0, 0x1C($sp)
/* 18AC */ sdc1   $f20, 0x10($sp)
/* 18B0 */ lw     $t6, GOT_gDLL_curves($gp)
/* 18B4 */ addiu  $a0, $sp, 0x5C
/* 18B8 */ lw     $t6, 0x0($t6)
/* 18BC */ lw     $t7, 0x0($t6)
/* 18C0 */ lw     $t9, 0x10($t7)  # gDLL_curves[3]
/* 18C4 */ jalr   $t9
/* 18C8 */ nop
/* 18CC */ lw     $gp, 0x3C($sp)
/* 18D0 */ lw     $t8, 0x5C($sp)
/* 18D4 */ or     $s7, $zero, $zero
/* 18D8 */ lw     $at, GOT_ro($gp)
/* 18DC */ or     $s2, $zero, $zero
/* 18E0 */ blez   $t8, .L19F4
/* 18E4 */ lwc1   $f20, %lo(ro_28)($at)
/* 18E8 */ or     $s3, $v0, $zero
/* 18EC */ addiu  $fp, $zero, 0x24
/* 18F0 */ addiu  $s1, $zero, -0x1
/* 18F4 */ lw     $s0, 0x4($s3)
.L18F8:
/* 18F8 */ beql   $s0, $zero, .L19E0
/* 18FC */ lw     $t5, 0x5C($sp)
/* 1900 */ lb     $t0, 0x19($s0)
/* 1904 */ bnel   $fp, $t0, .L19E0
/* 1908 */ lw     $t5, 0x5C($sp)
/* 190C */ beq    $s5, $s1, .L1920
/* 1910 */ nop
/* 1914 */ lbu    $t1, 0x3($s0)
/* 1918 */ bnel   $s5, $t1, .L19E0
/* 191C */ lw     $t5, 0x5C($sp)
.L1920:
/* 1920 */ beql   $s6, $s1, .L1938
/* 1924 */ lw     $t3, 0x1C($s0)
/* 1928 */ lb     $t2, 0x1A($s0)
/* 192C */ bnel   $s6, $t2, .L19E0
/* 1930 */ lw     $t5, 0x5C($sp)
/* 1934 */ lw     $t3, 0x1C($s0)
.L1938:
/* 1938 */ bnel   $s1, $t3, .L1950
/* 193C */ lh     $a0, 0x30($s0)
/* 1940 */ lb     $t4, 0x2F($s0)
/* 1944 */ bnel   $s1, $t4, .L19E0
/* 1948 */ lw     $t5, 0x5C($sp)
/* 194C */ lh     $a0, 0x30($s0)
.L1950:
/* 1950 */ beql   $s1, $a0, .L1970
/* 1954 */ lh     $a0, 0x32($s0)
/* 1958 */ lw     $t9, GOT_bitTableGet($gp)
/* 195C */ jalr   $t9
/* 1960 */ nop
/* 1964 */ beqz   $v0, .L19DC
/* 1968 */ lw     $gp, 0x3C($sp)
/* 196C */ lh     $a0, 0x32($s0)
.L1970:
/* 1970 */ beql   $s1, $a0, .L1990
/* 1974 */ lwc1   $f4, 0x0($s4)
/* 1978 */ lw     $t9, GOT_bitTableGet($gp)
/* 197C */ jalr   $t9
/* 1980 */ nop
/* 1984 */ bnez   $v0, .L19DC
/* 1988 */ lw     $gp, 0x3C($sp)
/* 198C */ lwc1   $f4, 0x0($s4)
.L1990:
/* 1990 */ lwc1   $f6, 0x8($s0)
/* 1994 */ lwc1   $f8, 0x4($s4)
/* 1998 */ lwc1   $f10, 0xC($s0)
/* 199C */ sub.s  $f0, $f4, $f6
/* 19A0 */ lwc1   $f16, 0x8($s4)
/* 19A4 */ lwc1   $f18, 0x10($s0)
/* 19A8 */ sub.s  $f2, $f8, $f10
/* 19AC */ mul.s  $f4, $f0, $f0
/* 19B0 */ sub.s  $f12, $f16, $f18
/* 19B4 */ mul.s  $f6, $f2, $f2
/* 19B8 */ add.s  $f8, $f4, $f6
/* 19BC */ mul.s  $f10, $f12, $f12
/* 19C0 */ add.s  $f14, $f8, $f10
/* 19C4 */ c.lt.s $f14, $f20
/* 19C8 */ nop
/* 19CC */ bc1fl  .L19E0
/* 19D0 */ lw     $t5, 0x5C($sp)
/* 19D4 */ mov.s  $f20, $f14
/* 19D8 */ or     $s7, $s0, $zero
.L19DC:
/* 19DC */ lw     $t5, 0x5C($sp)
.L19E0:
/* 19E0 */ addiu  $s2, $s2, 0x1
/* 19E4 */ addiu  $s3, $s3, 0x8
/* 19E8 */ slt    $at, $s2, $t5
/* 19EC */ bnel   $at, $zero, .L18F8
/* 19F0 */ lw     $s0, 0x4($s3)
.L19F4:
/* 19F4 */ or     $v0, $s7, $zero
/* 19F8 */ lw     $ra, 0x44($sp)
/* 19FC */ ldc1   $f20, 0x10($sp)
/* 1A00 */ lw     $s0, 0x1C($sp)
/* 1A04 */ lw     $s1, 0x20($sp)
/* 1A08 */ lw     $s2, 0x24($sp)
/* 1A0C */ lw     $s3, 0x28($sp)
/* 1A10 */ lw     $s4, 0x2C($sp)
/* 1A14 */ lw     $s5, 0x30($sp)
/* 1A18 */ lw     $s6, 0x34($sp)
/* 1A1C */ lw     $s7, 0x38($sp)
/* 1A20 */ lw     $fp, 0x40($sp)
/* 1A24 */ jr     $ra
/* 1A28 */ addiu  $sp, $sp, 0x78

# Nearest curve point of type 0x24, without the game bits.
# export 6
glabel walkgroupsFindAnyPoint
/* 1A2C */ lui    $gp, 0x0
/* 1A30 */ ori    $gp, $gp, 0x0
/* 1A34 */ nop
/* 1A38 */ addiu  $sp, $sp, -0x78
/* 1A3C */ sw     $s1, 0x24($sp)
/* 1A40 */ sw     $s0, 0x20($sp)
/* 1A44 */ or     $s0, $a1, $zero
/* 1A48 */ or     $s1, $a2, $zero
/* 1A4C */ sw     $ra, 0x2C($sp)
/* 1A50 */ sw     $gp, 0x28($sp)
/* 1A54 */ sdc1   $f20, 0x18($sp)
/* 1A58 */ or     $a3, $a0, $zero
/* 1A5C */ lw     $t6, GOT_gDLL_curves($gp)
/* 1A60 */ sw     $a3, 0x78($sp)
/* 1A64 */ addiu  $a0, $sp, 0x5C
/* 1A68 */ lw     $t6, 0x0($t6)
/* 1A6C */ lw     $t7, 0x0($t6)
/* 1A70 */ lw     $t9, 0x10($t7)  # gDLL_curves[3]
/* 1A74 */ jalr   $t9
/* 1A78 */ nop
/* 1A7C */ lw     $gp, 0x28($sp)
/* 1A80 */ lw     $t8, 0x5C($sp)
/* 1A84 */ lw     $a3, 0x78($sp)
/* 1A88 */ lw     $at, GOT_ro($gp)
/* 1A8C */ or     $t1, $zero, $zero
/* 1A90 */ or     $v1, $zero, $zero
/* 1A94 */ blez   $t8, .L1D14
/* 1A98 */ lwc1   $f20, %lo(ro_2C)($at)
/* 1A9C */ andi   $a0, $t8, 0x1
/* 1AA0 */ beqz   $a0, .L1B7C
/* 1AA4 */ lw     $t8, 0x5C($sp)
/* 1AA8 */ lw     $a0, 0x4($v0)
/* 1AAC */ addiu  $v1, $zero, 0x1
/* 1AB0 */ beqz   $a0, .L1B74
/* 1AB4 */ nop
/* 1AB8 */ lb     $t4, 0x19($a0)
/* 1ABC */ addiu  $t3, $zero, 0x24
/* 1AC0 */ addiu  $a1, $zero, -0x1
/* 1AC4 */ bne    $t3, $t4, .L1B74
/* 1AC8 */ nop
/* 1ACC */ beq    $s0, $a1, .L1AE0
/* 1AD0 */ nop
/* 1AD4 */ lbu    $t5, 0x3($a0)
/* 1AD8 */ bne    $s0, $t5, .L1B74
/* 1ADC */ nop
.L1AE0:
/* 1AE0 */ beql   $s1, $a1, .L1AF8
/* 1AE4 */ lw     $t7, 0x1C($a0)
/* 1AE8 */ lb     $t6, 0x1A($a0)
/* 1AEC */ bne    $s1, $t6, .L1B74
/* 1AF0 */ nop
/* 1AF4 */ lw     $t7, 0x1C($a0)
.L1AF8:
/* 1AF8 */ bnel   $a1, $t7, .L1B10
/* 1AFC */ lwc1   $f4, 0x0($a3)
/* 1B00 */ lb     $t9, 0x2F($a0)
/* 1B04 */ bne    $a1, $t9, .L1B74
/* 1B08 */ nop
/* 1B0C */ lwc1   $f4, 0x0($a3)
.L1B10:
/* 1B10 */ lwc1   $f6, 0x8($a0)
/* 1B14 */ lwc1   $f8, 0x4($a3)
/* 1B18 */ lwc1   $f10, 0xC($a0)
/* 1B1C */ sub.s  $f14, $f4, $f6
/* 1B20 */ lwc1   $f6, 0x10($a0)
/* 1B24 */ lwc1   $f4, 0x8($a3)
/* 1B28 */ sub.s  $f16, $f8, $f10
/* 1B2C */ mul.s  $f8, $f14, $f14
/* 1B30 */ lw     $at, GOT_ro($gp)
/* 1B34 */ sub.s  $f18, $f4, $f6
/* 1B38 */ mul.s  $f10, $f16, $f16
/* 1B3C */ add.s  $f4, $f8, $f10
/* 1B40 */ mul.s  $f6, $f18, $f18
/* 1B44 */ lwc1   $f10, %lo(ro_30)($at)
/* 1B48 */ add.s  $f8, $f4, $f6
/* 1B4C */ c.lt.s $f8, $f10
/* 1B50 */ nop
/* 1B54 */ bc1f   .L1B74
/* 1B58 */ nop
/* 1B5C */ mul.s  $f4, $f14, $f14
/* 1B60 */ or     $t1, $a0, $zero
/* 1B64 */ mul.s  $f6, $f16, $f16
/* 1B68 */ add.s  $f8, $f4, $f6
/* 1B6C */ mul.s  $f10, $f18, $f18
/* 1B70 */ add.s  $f20, $f8, $f10
.L1B74:
/* 1B74 */ beql   $v1, $t8, .L1D18
/* 1B78 */ or     $v0, $t1, $zero
.L1B7C:
/* 1B7C */ lw     $t2, 0x5C($sp)
/* 1B80 */ sll    $t0, $v1, 3
/* 1B84 */ addu   $a2, $v0, $t0
/* 1B88 */ sll    $t4, $t2, 3
/* 1B8C */ or     $t2, $t4, $zero
/* 1B90 */ addiu  $a1, $zero, -0x1
/* 1B94 */ addiu  $t3, $zero, 0x24
.L1B98:
/* 1B98 */ lw     $a0, 0x4($a2)
/* 1B9C */ addiu  $t0, $t0, 0x10
/* 1BA0 */ beql   $a0, $zero, .L1C58
/* 1BA4 */ lw     $v1, 0xC($a2)
/* 1BA8 */ lb     $t5, 0x19($a0)
/* 1BAC */ bnel   $t3, $t5, .L1C58
/* 1BB0 */ lw     $v1, 0xC($a2)
/* 1BB4 */ beq    $s0, $a1, .L1BC8
/* 1BB8 */ nop
/* 1BBC */ lbu    $t6, 0x3($a0)
/* 1BC0 */ bnel   $s0, $t6, .L1C58
/* 1BC4 */ lw     $v1, 0xC($a2)
.L1BC8:
/* 1BC8 */ beql   $s1, $a1, .L1BE0
/* 1BCC */ lw     $t9, 0x1C($a0)
/* 1BD0 */ lb     $t7, 0x1A($a0)
/* 1BD4 */ bnel   $s1, $t7, .L1C58
/* 1BD8 */ lw     $v1, 0xC($a2)
/* 1BDC */ lw     $t9, 0x1C($a0)
.L1BE0:
/* 1BE0 */ bnel   $a1, $t9, .L1BF8
/* 1BE4 */ lwc1   $f4, 0x0($a3)
/* 1BE8 */ lb     $t8, 0x2F($a0)
/* 1BEC */ bnel   $a1, $t8, .L1C58
/* 1BF0 */ lw     $v1, 0xC($a2)
/* 1BF4 */ lwc1   $f4, 0x0($a3)
.L1BF8:
/* 1BF8 */ lwc1   $f6, 0x8($a0)
/* 1BFC */ lwc1   $f8, 0x4($a3)
/* 1C00 */ lwc1   $f10, 0xC($a0)
/* 1C04 */ sub.s  $f14, $f4, $f6
/* 1C08 */ lwc1   $f6, 0x10($a0)
/* 1C0C */ lwc1   $f4, 0x8($a3)
/* 1C10 */ sub.s  $f16, $f8, $f10
/* 1C14 */ mul.s  $f8, $f14, $f14
/* 1C18 */ sub.s  $f18, $f4, $f6
/* 1C1C */ mul.s  $f10, $f16, $f16
/* 1C20 */ add.s  $f4, $f8, $f10
/* 1C24 */ mul.s  $f6, $f18, $f18
/* 1C28 */ add.s  $f8, $f4, $f6
/* 1C2C */ c.lt.s $f8, $f20
/* 1C30 */ nop
/* 1C34 */ bc1fl  .L1C58
/* 1C38 */ lw     $v1, 0xC($a2)
/* 1C3C */ mul.s  $f10, $f14, $f14
/* 1C40 */ or     $t1, $a0, $zero
/* 1C44 */ mul.s  $f4, $f16, $f16
/* 1C48 */ add.s  $f6, $f10, $f4
/* 1C4C */ mul.s  $f8, $f18, $f18
/* 1C50 */ add.s  $f20, $f6, $f8
/* 1C54 */ lw     $v1, 0xC($a2)
.L1C58:
/* 1C58 */ beqz   $v1, .L1D0C
/* 1C5C */ nop
/* 1C60 */ lb     $t4, 0x19($v1)
/* 1C64 */ bne    $t3, $t4, .L1D0C
/* 1C68 */ nop
/* 1C6C */ beq    $s0, $a1, .L1C80
/* 1C70 */ nop
/* 1C74 */ lbu    $t5, 0x3($v1)
/* 1C78 */ bne    $s0, $t5, .L1D0C
/* 1C7C */ nop
.L1C80:
/* 1C80 */ beql   $s1, $a1, .L1C98
/* 1C84 */ lw     $t7, 0x1C($v1)
/* 1C88 */ lb     $t6, 0x1A($v1)
/* 1C8C */ bne    $s1, $t6, .L1D0C
/* 1C90 */ nop
/* 1C94 */ lw     $t7, 0x1C($v1)
.L1C98:
/* 1C98 */ bnel   $a1, $t7, .L1CB0
/* 1C9C */ lwc1   $f10, 0x0($a3)
/* 1CA0 */ lb     $t9, 0x2F($v1)
/* 1CA4 */ bne    $a1, $t9, .L1D0C
/* 1CA8 */ nop
/* 1CAC */ lwc1   $f10, 0x0($a3)
.L1CB0:
/* 1CB0 */ lwc1   $f4, 0x8($v1)
/* 1CB4 */ lwc1   $f6, 0x4($a3)
/* 1CB8 */ lwc1   $f8, 0xC($v1)
/* 1CBC */ sub.s  $f14, $f10, $f4
/* 1CC0 */ lwc1   $f4, 0x10($v1)
/* 1CC4 */ lwc1   $f10, 0x8($a3)
/* 1CC8 */ sub.s  $f16, $f6, $f8
/* 1CCC */ mul.s  $f6, $f14, $f14
/* 1CD0 */ sub.s  $f18, $f10, $f4
/* 1CD4 */ mul.s  $f8, $f16, $f16
/* 1CD8 */ add.s  $f10, $f6, $f8
/* 1CDC */ mul.s  $f4, $f18, $f18
/* 1CE0 */ add.s  $f6, $f10, $f4
/* 1CE4 */ c.lt.s $f6, $f20
/* 1CE8 */ nop
/* 1CEC */ bc1f   .L1D0C
/* 1CF0 */ nop
/* 1CF4 */ mul.s  $f8, $f14, $f14
/* 1CF8 */ or     $t1, $v1, $zero
/* 1CFC */ mul.s  $f10, $f16, $f16
/* 1D00 */ add.s  $f4, $f8, $f10
/* 1D04 */ mul.s  $f6, $f18, $f18
/* 1D08 */ add.s  $f20, $f4, $f6
.L1D0C:
/* 1D0C */ bne    $t0, $t2, .L1B98
/* 1D10 */ addiu  $a2, $a2, 0x10
.L1D14:
/* 1D14 */ or     $v0, $t1, $zero
.L1D18:
/* 1D18 */ lw     $ra, 0x2C($sp)
/* 1D1C */ ldc1   $f20, 0x18($sp)
/* 1D20 */ lw     $s0, 0x20($sp)
/* 1D24 */ lw     $s1, 0x24($sp)
/* 1D28 */ jr     $ra
/* 1D2C */ addiu  $sp, $sp, 0x78

# Sets up a curve between two points, forward or backward.
# export 8
glabel walkgroupsCurveStart
/* 1D30 */ lui    $gp, 0x0
/* 1D34 */ ori    $gp, $gp, 0x0
/* 1D38 */ nop
/* 1D3C */ addiu  $sp, $sp, -0x20
/* 1D40 */ sw     $s0, 0x14($sp)
/* 1D44 */ or     $s0, $a0, $zero
/* 1D48 */ sw     $ra, 0x1C($sp)
/* 1D4C */ sw     $gp, 0x18($sp)
/* 1D50 */ sw     $a3, 0x2C($sp)
/* 1D54 */ lw     $t6, 0x80($s0)
/* 1D58 */ beql   $t6, $zero, .L1F64
/* 1D5C */ sw     $a1, 0xA0($s0)
/* 1D60 */ sw     $a1, 0xA0($s0)
/* 1D64 */ sw     $a2, 0xA4($s0)
/* 1D68 */ lwc1   $f4, 0x8($a2)
/* 1D6C */ swc1   $f4, 0xA8($s0)
/* 1D70 */ lwc1   $f6, 0x8($a1)
/* 1D74 */ swc1   $f6, 0xAC($s0)
/* 1D78 */ lb     $t7, 0x2C($a2)
/* 1D7C */ lw     $t9, GOT_sinCosF_A($gp)
/* 1D80 */ sll    $t8, $t7, 24
/* 1D84 */ jalr   $t9
/* 1D88 */ sra    $a0, $t8, 16
/* 1D8C */ lw     $t0, 0xA4($s0)
/* 1D90 */ lw     $gp, 0x18($sp)
/* 1D94 */ lbu    $t1, 0x2E($t0)
/* 1D98 */ mtc1   $t1, $f8
/* 1D9C */ bgez   $t1, .L1DB4
/* 1DA0 */ cvt.s.w $f10, $f8
/* 1DA4 */ lui    $at, 0x4F80
/* 1DA8 */ mtc1   $at, $f16
/* 1DAC */ nop
/* 1DB0 */ add.s  $f10, $f10, $f16
.L1DB4:
/* 1DB4 */ mul.s  $f2, $f0, $f10
/* 1DB8 */ lw     $t2, 0xA0($s0)
/* 1DBC */ add.s  $f18, $f2, $f2
/* 1DC0 */ swc1   $f18, 0xB0($s0)
/* 1DC4 */ lb     $t3, 0x2C($t2)
/* 1DC8 */ lw     $t9, GOT_sinCosF_A($gp)
/* 1DCC */ sll    $t4, $t3, 24
/* 1DD0 */ jalr   $t9
/* 1DD4 */ sra    $a0, $t4, 16
/* 1DD8 */ lw     $v1, 0xA0($s0)
/* 1DDC */ lw     $gp, 0x18($sp)
/* 1DE0 */ lui    $at, 0x4F80
/* 1DE4 */ lbu    $t6, 0x2E($v1)
/* 1DE8 */ mtc1   $t6, $f4
/* 1DEC */ bgez   $t6, .L1E00
/* 1DF0 */ cvt.s.w $f6, $f4
/* 1DF4 */ mtc1   $at, $f8
/* 1DF8 */ nop
/* 1DFC */ add.s  $f6, $f6, $f8
.L1E00:
/* 1E00 */ mul.s  $f2, $f0, $f6
/* 1E04 */ lw     $v0, 0xA4($s0)
/* 1E08 */ add.s  $f16, $f2, $f2
/* 1E0C */ swc1   $f16, 0xB4($s0)
/* 1E10 */ lwc1   $f10, 0xC($v0)
/* 1E14 */ swc1   $f10, 0xC8($s0)
/* 1E18 */ lwc1   $f18, 0xC($v1)
/* 1E1C */ swc1   $f18, 0xCC($s0)
/* 1E20 */ lb     $t7, 0x2D($v0)
/* 1E24 */ lw     $t9, GOT_sinCosF_A($gp)
/* 1E28 */ sll    $t8, $t7, 24
/* 1E2C */ jalr   $t9
/* 1E30 */ sra    $a0, $t8, 16
/* 1E34 */ lw     $t0, 0xA4($s0)
/* 1E38 */ lw     $gp, 0x18($sp)
/* 1E3C */ lui    $at, 0x4F80
/* 1E40 */ lbu    $t1, 0x2E($t0)
/* 1E44 */ mtc1   $t1, $f4
/* 1E48 */ bgez   $t1, .L1E5C
/* 1E4C */ cvt.s.w $f8, $f4
/* 1E50 */ mtc1   $at, $f6
/* 1E54 */ nop
/* 1E58 */ add.s  $f8, $f8, $f6
.L1E5C:
/* 1E5C */ mul.s  $f2, $f0, $f8
/* 1E60 */ lw     $t2, 0xA0($s0)
/* 1E64 */ add.s  $f16, $f2, $f2
/* 1E68 */ swc1   $f16, 0xD0($s0)
/* 1E6C */ lb     $t3, 0x2D($t2)
/* 1E70 */ lw     $t9, GOT_sinCosF_A($gp)
/* 1E74 */ sll    $t4, $t3, 24
/* 1E78 */ jalr   $t9
/* 1E7C */ sra    $a0, $t4, 16
/* 1E80 */ lw     $v1, 0xA0($s0)
/* 1E84 */ lw     $gp, 0x18($sp)
/* 1E88 */ lui    $at, 0x4F80
/* 1E8C */ lbu    $t6, 0x2E($v1)
/* 1E90 */ mtc1   $t6, $f10
/* 1E94 */ bgez   $t6, .L1EA8
/* 1E98 */ cvt.s.w $f18, $f10
/* 1E9C */ mtc1   $at, $f4
/* 1EA0 */ nop
/* 1EA4 */ add.s  $f18, $f18, $f4
.L1EA8:
/* 1EA8 */ mul.s  $f2, $f0, $f18
/* 1EAC */ lw     $v0, 0xA4($s0)
/* 1EB0 */ add.s  $f6, $f2, $f2
/* 1EB4 */ swc1   $f6, 0xD4($s0)
/* 1EB8 */ lwc1   $f8, 0x10($v0)
/* 1EBC */ swc1   $f8, 0xE8($s0)
/* 1EC0 */ lwc1   $f16, 0x10($v1)
/* 1EC4 */ swc1   $f16, 0xEC($s0)
/* 1EC8 */ lb     $t7, 0x2C($v0)
/* 1ECC */ lw     $t9, GOT_sinCosF_B($gp)
/* 1ED0 */ sll    $t8, $t7, 24
/* 1ED4 */ jalr   $t9
/* 1ED8 */ sra    $a0, $t8, 16
/* 1EDC */ lw     $t0, 0xA4($s0)
/* 1EE0 */ lw     $gp, 0x18($sp)
/* 1EE4 */ lui    $at, 0x4F80
/* 1EE8 */ lbu    $t1, 0x2E($t0)
/* 1EEC */ mtc1   $t1, $f10
/* 1EF0 */ bgez   $t1, .L1F04
/* 1EF4 */ cvt.s.w $f4, $f10
/* 1EF8 */ mtc1   $at, $f18
/* 1EFC */ nop
/* 1F00 */ add.s  $f4, $f4, $f18
.L1F04:
/* 1F04 */ mul.s  $f2, $f0, $f4
/* 1F08 */ lw     $t2, 0xA0($s0)
/* 1F0C */ add.s  $f6, $f2, $f2
/* 1F10 */ swc1   $f6, 0xF0($s0)
/* 1F14 */ lb     $t3, 0x2C($t2)
/* 1F18 */ lw     $t9, GOT_sinCosF_B($gp)
/* 1F1C */ sll    $t4, $t3, 24
/* 1F20 */ jalr   $t9
/* 1F24 */ sra    $a0, $t4, 16
/* 1F28 */ lw     $t6, 0xA0($s0)
/* 1F2C */ lw     $gp, 0x18($sp)
/* 1F30 */ lui    $at, 0x4F80
/* 1F34 */ lbu    $t7, 0x2E($t6)
/* 1F38 */ mtc1   $t7, $f8
/* 1F3C */ bgez   $t7, .L1F50
/* 1F40 */ cvt.s.w $f16, $f8
/* 1F44 */ mtc1   $at, $f10
/* 1F48 */ nop
/* 1F4C */ add.s  $f16, $f16, $f10
.L1F50:
/* 1F50 */ mul.s  $f2, $f0, $f16
/* 1F54 */ add.s  $f18, $f2, $f2
/* 1F58 */ b      .L2168
/* 1F5C */ swc1   $f18, 0xF4($s0)
/* 1F60 */ sw     $a1, 0xA0($s0)
.L1F64:
/* 1F64 */ sw     $a2, 0xA4($s0)
/* 1F68 */ lwc1   $f4, 0x8($a1)
/* 1F6C */ swc1   $f4, 0xB8($s0)
/* 1F70 */ lwc1   $f6, 0x8($a2)
/* 1F74 */ swc1   $f6, 0xBC($s0)
/* 1F78 */ lb     $t8, 0x2C($a1)
/* 1F7C */ sll    $t9, $t8, 24
/* 1F80 */ sra    $a0, $t9, 16
/* 1F84 */ lw     $t9, GOT_sinCosF_A($gp)
/* 1F88 */ jalr   $t9
/* 1F8C */ nop
/* 1F90 */ lw     $t1, 0xA0($s0)
/* 1F94 */ lw     $gp, 0x18($sp)
/* 1F98 */ lbu    $t2, 0x2E($t1)
/* 1F9C */ mtc1   $t2, $f8
/* 1FA0 */ bgez   $t2, .L1FB8
/* 1FA4 */ cvt.s.w $f10, $f8
/* 1FA8 */ lui    $at, 0x4F80
/* 1FAC */ mtc1   $at, $f16
/* 1FB0 */ nop
/* 1FB4 */ add.s  $f10, $f10, $f16
.L1FB8:
/* 1FB8 */ mul.s  $f2, $f0, $f10
/* 1FBC */ lw     $t3, 0xA4($s0)
/* 1FC0 */ add.s  $f18, $f2, $f2
/* 1FC4 */ swc1   $f18, 0xC0($s0)
/* 1FC8 */ lb     $t4, 0x2C($t3)
/* 1FCC */ lw     $t9, GOT_sinCosF_A($gp)
/* 1FD0 */ sll    $t5, $t4, 24
/* 1FD4 */ jalr   $t9
/* 1FD8 */ sra    $a0, $t5, 16
/* 1FDC */ lw     $v0, 0xA4($s0)
/* 1FE0 */ lw     $gp, 0x18($sp)
/* 1FE4 */ lui    $at, 0x4F80
/* 1FE8 */ lbu    $t7, 0x2E($v0)
/* 1FEC */ mtc1   $t7, $f4
/* 1FF0 */ bgez   $t7, .L2004
/* 1FF4 */ cvt.s.w $f6, $f4
/* 1FF8 */ mtc1   $at, $f8
/* 1FFC */ nop
/* 2000 */ add.s  $f6, $f6, $f8
.L2004:
/* 2004 */ mul.s  $f2, $f0, $f6
/* 2008 */ lw     $v1, 0xA0($s0)
/* 200C */ add.s  $f16, $f2, $f2
/* 2010 */ swc1   $f16, 0xC4($s0)
/* 2014 */ lwc1   $f10, 0xC($v1)
/* 2018 */ swc1   $f10, 0xD8($s0)
/* 201C */ lwc1   $f18, 0xC($v0)
/* 2020 */ swc1   $f18, 0xDC($s0)
/* 2024 */ lb     $t8, 0x2D($v1)
/* 2028 */ sll    $t9, $t8, 24
/* 202C */ sra    $a0, $t9, 16
/* 2030 */ lw     $t9, GOT_sinCosF_A($gp)
/* 2034 */ jalr   $t9
/* 2038 */ nop
/* 203C */ lw     $t1, 0xA0($s0)
/* 2040 */ lw     $gp, 0x18($sp)
/* 2044 */ lui    $at, 0x4F80
/* 2048 */ lbu    $t2, 0x2E($t1)
/* 204C */ mtc1   $t2, $f4
/* 2050 */ bgez   $t2, .L2064
/* 2054 */ cvt.s.w $f8, $f4
/* 2058 */ mtc1   $at, $f6
/* 205C */ nop
/* 2060 */ add.s  $f8, $f8, $f6
.L2064:
/* 2064 */ mul.s  $f2, $f0, $f8
/* 2068 */ lw     $t3, 0xA4($s0)
/* 206C */ add.s  $f16, $f2, $f2
/* 2070 */ swc1   $f16, 0xE0($s0)
/* 2074 */ lb     $t4, 0x2D($t3)
/* 2078 */ lw     $t9, GOT_sinCosF_A($gp)
/* 207C */ sll    $t5, $t4, 24
/* 2080 */ jalr   $t9
/* 2084 */ sra    $a0, $t5, 16
/* 2088 */ lw     $v0, 0xA4($s0)
/* 208C */ lw     $gp, 0x18($sp)
/* 2090 */ lui    $at, 0x4F80
/* 2094 */ lbu    $t7, 0x2E($v0)
/* 2098 */ mtc1   $t7, $f10
/* 209C */ bgez   $t7, .L20B0
/* 20A0 */ cvt.s.w $f18, $f10
/* 20A4 */ mtc1   $at, $f4
/* 20A8 */ nop
/* 20AC */ add.s  $f18, $f18, $f4
.L20B0:
/* 20B0 */ mul.s  $f2, $f0, $f18
/* 20B4 */ lw     $v1, 0xA0($s0)
/* 20B8 */ add.s  $f6, $f2, $f2
/* 20BC */ swc1   $f6, 0xE4($s0)
/* 20C0 */ lwc1   $f8, 0x10($v1)
/* 20C4 */ swc1   $f8, 0xF8($s0)
/* 20C8 */ lwc1   $f16, 0x10($v0)
/* 20CC */ swc1   $f16, 0xFC($s0)
/* 20D0 */ lb     $t8, 0x2C($v1)
/* 20D4 */ sll    $t9, $t8, 24
/* 20D8 */ sra    $a0, $t9, 16
/* 20DC */ lw     $t9, GOT_sinCosF_B($gp)
/* 20E0 */ jalr   $t9
/* 20E4 */ nop
/* 20E8 */ lw     $t1, 0xA0($s0)
/* 20EC */ lw     $gp, 0x18($sp)
/* 20F0 */ lui    $at, 0x4F80
/* 20F4 */ lbu    $t2, 0x2E($t1)
/* 20F8 */ mtc1   $t2, $f10
/* 20FC */ bgez   $t2, .L2110
/* 2100 */ cvt.s.w $f4, $f10
/* 2104 */ mtc1   $at, $f18
/* 2108 */ nop
/* 210C */ add.s  $f4, $f4, $f18
.L2110:
/* 2110 */ mul.s  $f2, $f0, $f4
/* 2114 */ lw     $t3, 0xA4($s0)
/* 2118 */ add.s  $f6, $f2, $f2
/* 211C */ swc1   $f6, 0x100($s0)
/* 2120 */ lb     $t4, 0x2C($t3)
/* 2124 */ lw     $t9, GOT_sinCosF_B($gp)
/* 2128 */ sll    $t5, $t4, 24
/* 212C */ jalr   $t9
/* 2130 */ sra    $a0, $t5, 16
/* 2134 */ lw     $t7, 0xA4($s0)
/* 2138 */ lw     $gp, 0x18($sp)
/* 213C */ lui    $at, 0x4F80
/* 2140 */ lbu    $t8, 0x2E($t7)
/* 2144 */ mtc1   $t8, $f8
/* 2148 */ bgez   $t8, .L215C
/* 214C */ cvt.s.w $f16, $f8
/* 2150 */ mtc1   $at, $f10
/* 2154 */ nop
/* 2158 */ add.s  $f16, $f16, $f10
.L215C:
/* 215C */ mul.s  $f2, $f0, $f16
/* 2160 */ add.s  $f18, $f2, $f2
/* 2164 */ swc1   $f18, 0x104($s0)
.L2168:
/* 2168 */ lw     $t9, GOT_gDLL_walkgroups($gp)
/* 216C */ or     $a0, $s0, $zero
/* 2170 */ lw     $a1, 0x2C($sp)
/* 2174 */ lw     $t9, 0x0($t9)
/* 2178 */ lw     $t0, 0x0($t9)
/* 217C */ lw     $t9, 0x28($t0)  # gDLL_walkgroups[9]
/* 2180 */ jalr   $t9
/* 2184 */ nop
/* 2188 */ beqz   $v0, .L2198
/* 218C */ lw     $gp, 0x18($sp)
/* 2190 */ b      .L21E0
/* 2194 */ addiu  $v0, $zero, 0x1
.L2198:
/* 2198 */ lw     $t1, GOT_curveEvalHermite($gp)
/* 219C */ lw     $t2, GOT_curveCoefHermite($gp)
/* 21A0 */ addiu  $t3, $s0, 0xA8
/* 21A4 */ addiu  $t4, $s0, 0xC8
/* 21A8 */ addiu  $t5, $s0, 0xE8
/* 21AC */ addiu  $t6, $zero, 0x8
/* 21B0 */ sw     $t3, 0x84($s0)
/* 21B4 */ sw     $t4, 0x88($s0)
/* 21B8 */ sw     $t5, 0x8C($s0)
/* 21BC */ sw     $t6, 0x90($s0)
/* 21C0 */ sw     $t1, 0x94($s0)
/* 21C4 */ sw     $t2, 0x98($s0)
/* 21C8 */ lw     $t9, GOT_curveMoveInit($gp)
/* 21CC */ or     $a0, $s0, $zero
/* 21D0 */ jalr   $t9
/* 21D4 */ nop
/* 21D8 */ lw     $gp, 0x18($sp)
/* 21DC */ or     $v0, $zero, $zero
.L21E0:
/* 21E0 */ lw     $ra, 0x1C($sp)
/* 21E4 */ lw     $s0, 0x14($sp)
/* 21E8 */ addiu  $sp, $sp, 0x20
/* 21EC */ jr     $ra
/* 21F0 */ nop

# Goes on to the next point of a curve.
# export 9
glabel walkgroupsCurveNext
/* 21F4 */ lui    $gp, 0x0
/* 21F8 */ ori    $gp, $gp, 0x0
/* 21FC */ nop
/* 2200 */ addiu  $sp, $sp, -0x20
/* 2204 */ sw     $s0, 0x14($sp)
/* 2208 */ or     $s0, $a0, $zero
/* 220C */ sw     $ra, 0x1C($sp)
/* 2210 */ sw     $gp, 0x18($sp)
/* 2214 */ or     $a3, $a1, $zero
/* 2218 */ lw     $v0, 0xA0($s0)
/* 221C */ beqz   $v0, .L2238
/* 2220 */ nop
/* 2224 */ lw     $v1, 0xA4($s0)
/* 2228 */ beqz   $v1, .L2238
/* 222C */ nop
/* 2230 */ bnel   $a3, $zero, .L2244
/* 2234 */ lw     $t6, 0x80($s0)
.L2238:
/* 2238 */ b      .L2794
/* 223C */ addiu  $v0, $zero, 0x1
/* 2240 */ lw     $t6, 0x80($s0)
.L2244:
/* 2244 */ beql   $t6, $zero, .L24F8
/* 2248 */ sw     $v0, 0x9C($s0)
/* 224C */ sw     $v0, 0x9C($s0)
/* 2250 */ sw     $v1, 0xA0($s0)
/* 2254 */ sw     $a3, 0xA4($s0)
/* 2258 */ lw     $t9, GOT_memcpy($gp)
/* 225C */ addiu  $a0, $s0, 0xB8
/* 2260 */ addiu  $a1, $s0, 0xA8
/* 2264 */ jalr   $t9
/* 2268 */ addiu  $a2, $zero, 0x10
/* 226C */ lw     $gp, 0x18($sp)
/* 2270 */ addiu  $a0, $s0, 0xD8
/* 2274 */ addiu  $a1, $s0, 0xC8
/* 2278 */ lw     $t9, GOT_memcpy($gp)
/* 227C */ addiu  $a2, $zero, 0x10
/* 2280 */ jalr   $t9
/* 2284 */ nop
/* 2288 */ lw     $gp, 0x18($sp)
/* 228C */ addiu  $a0, $s0, 0xF8
/* 2290 */ addiu  $a1, $s0, 0xE8
/* 2294 */ lw     $t9, GOT_memcpy($gp)
/* 2298 */ addiu  $a2, $zero, 0x10
/* 229C */ jalr   $t9
/* 22A0 */ nop
/* 22A4 */ lw     $v1, 0xA4($s0)
/* 22A8 */ lw     $t7, 0xA0($s0)
/* 22AC */ lw     $gp, 0x18($sp)
/* 22B0 */ lwc1   $f4, 0x8($v1)
/* 22B4 */ swc1   $f4, 0xA8($s0)
/* 22B8 */ lwc1   $f6, 0x8($t7)
/* 22BC */ swc1   $f6, 0xAC($s0)
/* 22C0 */ lb     $t8, 0x2C($v1)
/* 22C4 */ sll    $t9, $t8, 24
/* 22C8 */ sra    $a0, $t9, 16
/* 22CC */ lw     $t9, GOT_sinCosF_A($gp)
/* 22D0 */ jalr   $t9
/* 22D4 */ nop
/* 22D8 */ lw     $t1, 0xA4($s0)
/* 22DC */ lw     $gp, 0x18($sp)
/* 22E0 */ lbu    $t2, 0x2E($t1)
/* 22E4 */ mtc1   $t2, $f8
/* 22E8 */ bgez   $t2, .L2300
/* 22EC */ cvt.s.w $f10, $f8
/* 22F0 */ lui    $at, 0x4F80
/* 22F4 */ mtc1   $at, $f16
/* 22F8 */ nop
/* 22FC */ add.s  $f10, $f10, $f16
.L2300:
/* 2300 */ mul.s  $f2, $f0, $f10
/* 2304 */ lw     $t3, 0xA0($s0)
/* 2308 */ add.s  $f18, $f2, $f2
/* 230C */ swc1   $f18, 0xB0($s0)
/* 2310 */ lb     $t4, 0x2C($t3)
/* 2314 */ lw     $t9, GOT_sinCosF_A($gp)
/* 2318 */ sll    $t5, $t4, 24
/* 231C */ jalr   $t9
/* 2320 */ sra    $a0, $t5, 16
/* 2324 */ lw     $v0, 0xA0($s0)
/* 2328 */ lw     $gp, 0x18($sp)
/* 232C */ lui    $at, 0x4F80
/* 2330 */ lbu    $t7, 0x2E($v0)
/* 2334 */ mtc1   $t7, $f4
/* 2338 */ bgez   $t7, .L234C
/* 233C */ cvt.s.w $f6, $f4
/* 2340 */ mtc1   $at, $f8
/* 2344 */ nop
/* 2348 */ add.s  $f6, $f6, $f8
.L234C:
/* 234C */ mul.s  $f2, $f0, $f6
/* 2350 */ lw     $v1, 0xA4($s0)
/* 2354 */ add.s  $f16, $f2, $f2
/* 2358 */ swc1   $f16, 0xB4($s0)
/* 235C */ lwc1   $f10, 0xC($v1)
/* 2360 */ swc1   $f10, 0xC8($s0)
/* 2364 */ lwc1   $f18, 0xC($v0)
/* 2368 */ swc1   $f18, 0xCC($s0)
/* 236C */ lb     $t8, 0x2D($v1)
/* 2370 */ sll    $t9, $t8, 24
/* 2374 */ sra    $a0, $t9, 16
/* 2378 */ lw     $t9, GOT_sinCosF_A($gp)
/* 237C */ jalr   $t9
/* 2380 */ nop
/* 2384 */ lw     $t1, 0xA4($s0)
/* 2388 */ lw     $gp, 0x18($sp)
/* 238C */ lui    $at, 0x4F80
/* 2390 */ lbu    $t2, 0x2E($t1)
/* 2394 */ mtc1   $t2, $f4
/* 2398 */ bgez   $t2, .L23AC
/* 239C */ cvt.s.w $f8, $f4
/* 23A0 */ mtc1   $at, $f6
/* 23A4 */ nop
/* 23A8 */ add.s  $f8, $f8, $f6
.L23AC:
/* 23AC */ mul.s  $f2, $f0, $f8
/* 23B0 */ lw     $t3, 0xA0($s0)
/* 23B4 */ add.s  $f16, $f2, $f2
/* 23B8 */ swc1   $f16, 0xD0($s0)
/* 23BC */ lb     $t4, 0x2D($t3)
/* 23C0 */ lw     $t9, GOT_sinCosF_A($gp)
/* 23C4 */ sll    $t5, $t4, 24
/* 23C8 */ jalr   $t9
/* 23CC */ sra    $a0, $t5, 16
/* 23D0 */ lw     $v0, 0xA0($s0)
/* 23D4 */ lw     $gp, 0x18($sp)
/* 23D8 */ lui    $at, 0x4F80
/* 23DC */ lbu    $t7, 0x2E($v0)
/* 23E0 */ mtc1   $t7, $f10
/* 23E4 */ bgez   $t7, .L23F8
/* 23E8 */ cvt.s.w $f18, $f10
/* 23EC */ mtc1   $at, $f4
/* 23F0 */ nop
/* 23F4 */ add.s  $f18, $f18, $f4
.L23F8:
/* 23F8 */ mul.s  $f2, $f0, $f18
/* 23FC */ lw     $v1, 0xA4($s0)
/* 2400 */ add.s  $f6, $f2, $f2
/* 2404 */ swc1   $f6, 0xD4($s0)
/* 2408 */ lwc1   $f8, 0x10($v1)
/* 240C */ swc1   $f8, 0xE8($s0)
/* 2410 */ lwc1   $f16, 0x10($v0)
/* 2414 */ swc1   $f16, 0xEC($s0)
/* 2418 */ lb     $t8, 0x2C($v1)
/* 241C */ sll    $t9, $t8, 24
/* 2420 */ sra    $a0, $t9, 16
/* 2424 */ lw     $t9, GOT_sinCosF_B($gp)
/* 2428 */ jalr   $t9
/* 242C */ nop
/* 2430 */ lw     $t1, 0xA4($s0)
/* 2434 */ lw     $gp, 0x18($sp)
/* 2438 */ lui    $at, 0x4F80
/* 243C */ lbu    $t2, 0x2E($t1)
/* 2440 */ mtc1   $t2, $f10
/* 2444 */ bgez   $t2, .L2458
/* 2448 */ cvt.s.w $f4, $f10
/* 244C */ mtc1   $at, $f18
/* 2450 */ nop
/* 2454 */ add.s  $f4, $f4, $f18
.L2458:
/* 2458 */ mul.s  $f2, $f0, $f4
/* 245C */ lw     $t3, 0xA0($s0)
/* 2460 */ add.s  $f6, $f2, $f2
/* 2464 */ swc1   $f6, 0xF0($s0)
/* 2468 */ lb     $t4, 0x2C($t3)
/* 246C */ lw     $t9, GOT_sinCosF_B($gp)
/* 2470 */ sll    $t5, $t4, 24
/* 2474 */ jalr   $t9
/* 2478 */ sra    $a0, $t5, 16
/* 247C */ lw     $t7, 0xA0($s0)
/* 2480 */ lw     $gp, 0x18($sp)
/* 2484 */ lui    $at, 0x4F80
/* 2488 */ lbu    $t8, 0x2E($t7)
/* 248C */ mtc1   $t8, $f8
/* 2490 */ bgez   $t8, .L24A4
/* 2494 */ cvt.s.w $f16, $f8
/* 2498 */ mtc1   $at, $f10
/* 249C */ nop
/* 24A0 */ add.s  $f16, $f16, $f10
.L24A4:
/* 24A4 */ mul.s  $f2, $f0, $f16
/* 24A8 */ lw     $t9, 0x90($s0)
/* 24AC */ add.s  $f18, $f2, $f2
/* 24B0 */ beqz   $t9, .L2790
/* 24B4 */ swc1   $f18, 0xF4($s0)
/* 24B8 */ lw     $t9, GOT_curveMoveMeasure($gp)
/* 24BC */ or     $a0, $s0, $zero
/* 24C0 */ jalr   $t9
/* 24C4 */ nop
/* 24C8 */ mtc1   $zero, $f4
/* 24CC */ lwc1   $f6, 0x0($s0)
/* 24D0 */ lw     $gp, 0x18($sp)
/* 24D4 */ c.le.s $f6, $f4
/* 24D8 */ nop
/* 24DC */ bc1fl  .L2794
/* 24E0 */ or     $v0, $zero, $zero
/* 24E4 */ lw     $at, GOT_ro($gp)
/* 24E8 */ lwc1   $f8, %lo(ro_34)($at)
/* 24EC */ b      .L2790
/* 24F0 */ swc1   $f8, 0x0($s0)
/* 24F4 */ sw     $v0, 0x9C($s0)
.L24F8:
/* 24F8 */ sw     $v1, 0xA0($s0)
/* 24FC */ sw     $a3, 0xA4($s0)
/* 2500 */ lw     $t9, GOT_memcpy($gp)
/* 2504 */ addiu  $a0, $s0, 0xA8
/* 2508 */ addiu  $a1, $s0, 0xB8
/* 250C */ jalr   $t9
/* 2510 */ addiu  $a2, $zero, 0x10
/* 2514 */ lw     $gp, 0x18($sp)
/* 2518 */ addiu  $a0, $s0, 0xC8
/* 251C */ addiu  $a1, $s0, 0xD8
/* 2520 */ lw     $t9, GOT_memcpy($gp)
/* 2524 */ addiu  $a2, $zero, 0x10
/* 2528 */ jalr   $t9
/* 252C */ nop
/* 2530 */ lw     $gp, 0x18($sp)
/* 2534 */ addiu  $a0, $s0, 0xE8
/* 2538 */ addiu  $a1, $s0, 0xF8
/* 253C */ lw     $t9, GOT_memcpy($gp)
/* 2540 */ addiu  $a2, $zero, 0x10
/* 2544 */ jalr   $t9
/* 2548 */ nop
/* 254C */ lw     $v0, 0xA0($s0)
/* 2550 */ lw     $t0, 0xA4($s0)
/* 2554 */ lw     $gp, 0x18($sp)
/* 2558 */ lwc1   $f10, 0x8($v0)
/* 255C */ swc1   $f10, 0xB8($s0)
/* 2560 */ lwc1   $f16, 0x8($t0)
/* 2564 */ swc1   $f16, 0xBC($s0)
/* 2568 */ lb     $t1, 0x2C($v0)
/* 256C */ lw     $t9, GOT_sinCosF_A($gp)
/* 2570 */ sll    $t2, $t1, 24
/* 2574 */ jalr   $t9
/* 2578 */ sra    $a0, $t2, 16
/* 257C */ lw     $t4, 0xA0($s0)
/* 2580 */ lw     $gp, 0x18($sp)
/* 2584 */ lbu    $t5, 0x2E($t4)
/* 2588 */ mtc1   $t5, $f18
/* 258C */ bgez   $t5, .L25A4
/* 2590 */ cvt.s.w $f4, $f18
/* 2594 */ lui    $at, 0x4F80
/* 2598 */ mtc1   $at, $f6
/* 259C */ nop
/* 25A0 */ add.s  $f4, $f4, $f6
.L25A4:
/* 25A4 */ mul.s  $f2, $f0, $f4
/* 25A8 */ lw     $t6, 0xA4($s0)
/* 25AC */ add.s  $f8, $f2, $f2
/* 25B0 */ swc1   $f8, 0xC0($s0)
/* 25B4 */ lb     $t7, 0x2C($t6)
/* 25B8 */ lw     $t9, GOT_sinCosF_A($gp)
/* 25BC */ sll    $t8, $t7, 24
/* 25C0 */ jalr   $t9
/* 25C4 */ sra    $a0, $t8, 16
/* 25C8 */ lw     $v1, 0xA4($s0)
/* 25CC */ lw     $gp, 0x18($sp)
/* 25D0 */ lui    $at, 0x4F80
/* 25D4 */ lbu    $t0, 0x2E($v1)
/* 25D8 */ mtc1   $t0, $f10
/* 25DC */ bgez   $t0, .L25F0
/* 25E0 */ cvt.s.w $f16, $f10
/* 25E4 */ mtc1   $at, $f18
/* 25E8 */ nop
/* 25EC */ add.s  $f16, $f16, $f18
.L25F0:
/* 25F0 */ mul.s  $f2, $f0, $f16
/* 25F4 */ lw     $v0, 0xA0($s0)
/* 25F8 */ add.s  $f6, $f2, $f2
/* 25FC */ swc1   $f6, 0xC4($s0)
/* 2600 */ lwc1   $f4, 0xC($v0)
/* 2604 */ swc1   $f4, 0xD8($s0)
/* 2608 */ lwc1   $f8, 0xC($v1)
/* 260C */ swc1   $f8, 0xDC($s0)
/* 2610 */ lb     $t1, 0x2D($v0)
/* 2614 */ lw     $t9, GOT_sinCosF_A($gp)
/* 2618 */ sll    $t2, $t1, 24
/* 261C */ jalr   $t9
/* 2620 */ sra    $a0, $t2, 16
/* 2624 */ lw     $t4, 0xA0($s0)
/* 2628 */ lw     $gp, 0x18($sp)
/* 262C */ lui    $at, 0x4F80
/* 2630 */ lbu    $t5, 0x2E($t4)
/* 2634 */ mtc1   $t5, $f10
/* 2638 */ bgez   $t5, .L264C
/* 263C */ cvt.s.w $f18, $f10
/* 2640 */ mtc1   $at, $f16
/* 2644 */ nop
/* 2648 */ add.s  $f18, $f18, $f16
.L264C:
/* 264C */ mul.s  $f2, $f0, $f18
/* 2650 */ lw     $t6, 0xA4($s0)
/* 2654 */ add.s  $f6, $f2, $f2
/* 2658 */ swc1   $f6, 0xE0($s0)
/* 265C */ lb     $t7, 0x2D($t6)
/* 2660 */ lw     $t9, GOT_sinCosF_A($gp)
/* 2664 */ sll    $t8, $t7, 24
/* 2668 */ jalr   $t9
/* 266C */ sra    $a0, $t8, 16
/* 2670 */ lw     $v1, 0xA4($s0)
/* 2674 */ lw     $gp, 0x18($sp)
/* 2678 */ lui    $at, 0x4F80
/* 267C */ lbu    $t0, 0x2E($v1)
/* 2680 */ mtc1   $t0, $f4
/* 2684 */ bgez   $t0, .L2698
/* 2688 */ cvt.s.w $f8, $f4
/* 268C */ mtc1   $at, $f10
/* 2690 */ nop
/* 2694 */ add.s  $f8, $f8, $f10
.L2698:
/* 2698 */ mul.s  $f2, $f0, $f8
/* 269C */ lw     $v0, 0xA0($s0)
/* 26A0 */ add.s  $f16, $f2, $f2
/* 26A4 */ swc1   $f16, 0xE4($s0)
/* 26A8 */ lwc1   $f18, 0x10($v0)
/* 26AC */ swc1   $f18, 0xF8($s0)
/* 26B0 */ lwc1   $f6, 0x10($v1)
/* 26B4 */ swc1   $f6, 0xFC($s0)
/* 26B8 */ lb     $t1, 0x2C($v0)
/* 26BC */ lw     $t9, GOT_sinCosF_B($gp)
/* 26C0 */ sll    $t2, $t1, 24
/* 26C4 */ jalr   $t9
/* 26C8 */ sra    $a0, $t2, 16
/* 26CC */ lw     $t4, 0xA0($s0)
/* 26D0 */ lw     $gp, 0x18($sp)
/* 26D4 */ lui    $at, 0x4F80
/* 26D8 */ lbu    $t5, 0x2E($t4)
/* 26DC */ mtc1   $t5, $f4
/* 26E0 */ bgez   $t5, .L26F4
/* 26E4 */ cvt.s.w $f10, $f4
/* 26E8 */ mtc1   $at, $f8
/* 26EC */ nop
/* 26F0 */ add.s  $f10, $f10, $f8
.L26F4:
/* 26F4 */ mul.s  $f2, $f0, $f10
/* 26F8 */ lw     $t6, 0xA4($s0)
/* 26FC */ add.s  $f16, $f2, $f2
/* 2700 */ swc1   $f16, 0x100($s0)
/* 2704 */ lb     $t7, 0x2C($t6)
/* 2708 */ lw     $t9, GOT_sinCosF_B($gp)
/* 270C */ sll    $t8, $t7, 24
/* 2710 */ jalr   $t9
/* 2714 */ sra    $a0, $t8, 16
/* 2718 */ lw     $t0, 0xA4($s0)
/* 271C */ lw     $gp, 0x18($sp)
/* 2720 */ lui    $at, 0x4F80
/* 2724 */ lbu    $t1, 0x2E($t0)
/* 2728 */ mtc1   $t1, $f18
/* 272C */ bgez   $t1, .L2740
/* 2730 */ cvt.s.w $f6, $f18
/* 2734 */ mtc1   $at, $f4
/* 2738 */ nop
/* 273C */ add.s  $f6, $f6, $f4
.L2740:
/* 2740 */ mul.s  $f2, $f0, $f6
/* 2744 */ lw     $t2, 0x90($s0)
/* 2748 */ add.s  $f8, $f2, $f2
/* 274C */ beqz   $t2, .L2790
/* 2750 */ swc1   $f8, 0x104($s0)
/* 2754 */ lw     $t9, GOT_curveMoveMeasure($gp)
/* 2758 */ or     $a0, $s0, $zero
/* 275C */ jalr   $t9
/* 2760 */ nop
/* 2764 */ lui    $at, 0x3F80
/* 2768 */ mtc1   $at, $f16
/* 276C */ lwc1   $f10, 0x0($s0)
/* 2770 */ lw     $gp, 0x18($sp)
/* 2774 */ c.le.s $f16, $f10
/* 2778 */ nop
/* 277C */ bc1fl  .L2794
/* 2780 */ or     $v0, $zero, $zero
/* 2784 */ lw     $at, GOT_ro($gp)
/* 2788 */ lwc1   $f18, %lo(ro_38)($at)
/* 278C */ swc1   $f18, 0x0($s0)
.L2790:
/* 2790 */ or     $v0, $zero, $zero
.L2794:
/* 2794 */ lw     $ra, 0x1C($sp)
/* 2798 */ lw     $s0, 0x14($sp)
/* 279C */ addiu  $sp, $sp, 0x20
/* 27A0 */ jr     $ra
/* 27A4 */ nop

# Changes the point that follows.
# export 10
glabel walkgroupsCurveSetNext
/* 27A8 */ lui    $gp, 0x0
/* 27AC */ ori    $gp, $gp, 0x0
/* 27B0 */ nop
/* 27B4 */ addiu  $sp, $sp, -0x30
/* 27B8 */ sw     $s1, 0x24($sp)
/* 27BC */ sw     $s0, 0x20($sp)
/* 27C0 */ or     $s0, $a1, $zero
/* 27C4 */ or     $s1, $a0, $zero
/* 27C8 */ sw     $ra, 0x2C($sp)
/* 27CC */ sw     $gp, 0x28($sp)
/* 27D0 */ sdc1   $f20, 0x18($sp)
/* 27D4 */ lw     $t6, 0xA0($s1)
/* 27D8 */ beqz   $t6, .L27F4
/* 27DC */ nop
/* 27E0 */ lw     $t7, 0xA4($s1)
/* 27E4 */ beqz   $t7, .L27F4
/* 27E8 */ nop
/* 27EC */ bnel   $s0, $zero, .L2800
/* 27F0 */ lw     $t8, 0x80($s1)
.L27F4:
/* 27F4 */ b      .L29E4
/* 27F8 */ addiu  $v0, $zero, 0x1
/* 27FC */ lw     $t8, 0x80($s1)
.L2800:
/* 2800 */ sw     $s0, 0xA4($s1)
/* 2804 */ beql   $t8, $zero, .L28FC
/* 2808 */ lwc1   $f8, 0x8($s0)
/* 280C */ lwc1   $f4, 0x8($s0)
/* 2810 */ swc1   $f4, 0xA8($s1)
/* 2814 */ lb     $t9, 0x2C($s0)
/* 2818 */ sll    $t0, $t9, 24
/* 281C */ lw     $t9, GOT_sinCosF_A($gp)
/* 2820 */ sra    $a0, $t0, 16
/* 2824 */ jalr   $t9
/* 2828 */ nop
/* 282C */ lbu    $t2, 0x2E($s0)
/* 2830 */ lw     $gp, 0x28($sp)
/* 2834 */ lui    $at, 0x4F80
/* 2838 */ mtc1   $t2, $f6
/* 283C */ bgez   $t2, .L2850
/* 2840 */ cvt.s.w $f8, $f6
/* 2844 */ mtc1   $at, $f10
/* 2848 */ nop
/* 284C */ add.s  $f8, $f8, $f10
.L2850:
/* 2850 */ mul.s  $f20, $f0, $f8
/* 2854 */ add.s  $f16, $f20, $f20
/* 2858 */ swc1   $f16, 0xB0($s1)
/* 285C */ lwc1   $f18, 0xC($s0)
/* 2860 */ swc1   $f18, 0xC8($s1)
/* 2864 */ lb     $t3, 0x2D($s0)
/* 2868 */ lw     $t9, GOT_sinCosF_A($gp)
/* 286C */ sll    $t4, $t3, 24
/* 2870 */ jalr   $t9
/* 2874 */ sra    $a0, $t4, 16
/* 2878 */ lbu    $t6, 0x2E($s0)
/* 287C */ lw     $gp, 0x28($sp)
/* 2880 */ lui    $at, 0x4F80
/* 2884 */ mtc1   $t6, $f4
/* 2888 */ bgez   $t6, .L289C
/* 288C */ cvt.s.w $f6, $f4
/* 2890 */ mtc1   $at, $f10
/* 2894 */ nop
/* 2898 */ add.s  $f6, $f6, $f10
.L289C:
/* 289C */ mul.s  $f20, $f0, $f6
/* 28A0 */ add.s  $f8, $f20, $f20
/* 28A4 */ swc1   $f8, 0xD0($s1)
/* 28A8 */ lwc1   $f16, 0x10($s0)
/* 28AC */ swc1   $f16, 0xE8($s1)
/* 28B0 */ lb     $t7, 0x2C($s0)
/* 28B4 */ lw     $t9, GOT_sinCosF_B($gp)
/* 28B8 */ sll    $t8, $t7, 24
/* 28BC */ jalr   $t9
/* 28C0 */ sra    $a0, $t8, 16
/* 28C4 */ lbu    $t0, 0x2E($s0)
/* 28C8 */ lw     $gp, 0x28($sp)
/* 28CC */ lui    $at, 0x4F80
/* 28D0 */ mtc1   $t0, $f18
/* 28D4 */ bgez   $t0, .L28E8
/* 28D8 */ cvt.s.w $f4, $f18
/* 28DC */ mtc1   $at, $f10
/* 28E0 */ nop
/* 28E4 */ add.s  $f4, $f4, $f10
.L28E8:
/* 28E8 */ mul.s  $f20, $f0, $f4
/* 28EC */ add.s  $f6, $f20, $f20
/* 28F0 */ b      .L29E0
/* 28F4 */ swc1   $f6, 0xF0($s1)
/* 28F8 */ lwc1   $f8, 0x8($s0)
.L28FC:
/* 28FC */ swc1   $f8, 0xBC($s1)
/* 2900 */ lb     $t1, 0x2C($s0)
/* 2904 */ lw     $t9, GOT_sinCosF_A($gp)
/* 2908 */ sll    $t2, $t1, 24
/* 290C */ jalr   $t9
/* 2910 */ sra    $a0, $t2, 16
/* 2914 */ lbu    $t4, 0x2E($s0)
/* 2918 */ lw     $gp, 0x28($sp)
/* 291C */ lui    $at, 0x4F80
/* 2920 */ mtc1   $t4, $f16
/* 2924 */ bgez   $t4, .L2938
/* 2928 */ cvt.s.w $f18, $f16
/* 292C */ mtc1   $at, $f10
/* 2930 */ nop
/* 2934 */ add.s  $f18, $f18, $f10
.L2938:
/* 2938 */ mul.s  $f20, $f0, $f18
/* 293C */ add.s  $f4, $f20, $f20
/* 2940 */ swc1   $f4, 0xC4($s1)
/* 2944 */ lwc1   $f6, 0xC($s0)
/* 2948 */ swc1   $f6, 0xDC($s1)
/* 294C */ lb     $t5, 0x2D($s0)
/* 2950 */ lw     $t9, GOT_sinCosF_A($gp)
/* 2954 */ sll    $t6, $t5, 24
/* 2958 */ jalr   $t9
/* 295C */ sra    $a0, $t6, 16
/* 2960 */ lbu    $t8, 0x2E($s0)
/* 2964 */ lw     $gp, 0x28($sp)
/* 2968 */ lui    $at, 0x4F80
/* 296C */ mtc1   $t8, $f8
/* 2970 */ bgez   $t8, .L2984
/* 2974 */ cvt.s.w $f16, $f8
/* 2978 */ mtc1   $at, $f10
/* 297C */ nop
/* 2980 */ add.s  $f16, $f16, $f10
.L2984:
/* 2984 */ mul.s  $f20, $f0, $f16
/* 2988 */ add.s  $f18, $f20, $f20
/* 298C */ swc1   $f18, 0xE4($s1)
/* 2990 */ lwc1   $f4, 0x10($s0)
/* 2994 */ swc1   $f4, 0xFC($s1)
/* 2998 */ lb     $t9, 0x2C($s0)
/* 299C */ sll    $t0, $t9, 24
/* 29A0 */ lw     $t9, GOT_sinCosF_B($gp)
/* 29A4 */ sra    $a0, $t0, 16
/* 29A8 */ jalr   $t9
/* 29AC */ nop
/* 29B0 */ lbu    $t2, 0x2E($s0)
/* 29B4 */ lw     $gp, 0x28($sp)
/* 29B8 */ lui    $at, 0x4F80
/* 29BC */ mtc1   $t2, $f6
/* 29C0 */ bgez   $t2, .L29D4
/* 29C4 */ cvt.s.w $f8, $f6
/* 29C8 */ mtc1   $at, $f10
/* 29CC */ nop
/* 29D0 */ add.s  $f8, $f8, $f10
.L29D4:
/* 29D4 */ mul.s  $f20, $f0, $f8
/* 29D8 */ add.s  $f16, $f20, $f20
/* 29DC */ swc1   $f16, 0x104($s1)
.L29E0:
/* 29E0 */ or     $v0, $zero, $zero
.L29E4:
/* 29E4 */ lw     $ra, 0x2C($sp)
/* 29E8 */ ldc1   $f20, 0x18($sp)
/* 29EC */ lw     $s0, 0x20($sp)
/* 29F0 */ lw     $s1, 0x24($sp)
/* 29F4 */ jr     $ra
/* 29F8 */ addiu  $sp, $sp, 0x30

# Swaps the point before and the point after.
# export 11
glabel walkgroupsCurveTurn
/* 29FC */ lui    $gp, 0x0
/* 2A00 */ ori    $gp, $gp, 0x0
/* 2A04 */ nop
/* 2A08 */ lui    $at, 0x3F80
/* 2A0C */ lw     $v1, 0xA4($a0)
/* 2A10 */ lw     $t6, 0x9C($a0)
/* 2A14 */ mtc1   $at, $f6
/* 2A18 */ lwc1   $f4, 0x0($a0)
/* 2A1C */ xor    $t7, $t6, $v1
/* 2A20 */ xor    $t9, $v1, $t7
/* 2A24 */ c.le.s $f6, $f4
/* 2A28 */ xor    $t0, $t7, $t9
/* 2A2C */ sw     $t7, 0x9C($a0)
/* 2A30 */ sw     $t0, 0x9C($a0)
/* 2A34 */ bc1f   .L2A48
/* 2A38 */ sw     $t9, 0xA4($a0)
/* 2A3C */ lw     $at, GOT_ro($gp)
/* 2A40 */ lwc1   $f8, %lo(ro_3C)($at)
/* 2A44 */ swc1   $f8, 0x0($a0)
.L2A48:
/* 2A48 */ jr     $ra
/* 2A4C */ nop

# Nearest curve point of type 0x22 by its number, whose game bits allow it.
# export 12
glabel walkgroupsFindSpot
/* 2A50 */ lui    $gp, 0x0
/* 2A54 */ ori    $gp, $gp, 0x0
/* 2A58 */ nop
/* 2A5C */ addiu  $sp, $sp, -0x70
/* 2A60 */ sw     $s7, 0x3C($sp)
/* 2A64 */ sw     $s4, 0x30($sp)
/* 2A68 */ or     $s4, $a1, $zero
/* 2A6C */ or     $s7, $a0, $zero
/* 2A70 */ sw     $ra, 0x44($sp)
/* 2A74 */ sw     $gp, 0x40($sp)
/* 2A78 */ sw     $s6, 0x38($sp)
/* 2A7C */ sw     $s5, 0x34($sp)
/* 2A80 */ sw     $s3, 0x2C($sp)
/* 2A84 */ sw     $s2, 0x28($sp)
/* 2A88 */ sw     $s1, 0x24($sp)
/* 2A8C */ sw     $s0, 0x20($sp)
/* 2A90 */ sdc1   $f20, 0x18($sp)
/* 2A94 */ lw     $t6, GOT_gDLL_curves($gp)
/* 2A98 */ addiu  $a0, $sp, 0x60
/* 2A9C */ lw     $t6, 0x0($t6)
/* 2AA0 */ lw     $t7, 0x0($t6)
/* 2AA4 */ lw     $t9, 0x10($t7)  # gDLL_curves[3]
/* 2AA8 */ jalr   $t9
/* 2AAC */ nop
/* 2AB0 */ lw     $gp, 0x40($sp)
/* 2AB4 */ lw     $t8, 0x60($sp)
/* 2AB8 */ or     $s5, $zero, $zero
/* 2ABC */ lw     $at, GOT_ro($gp)
/* 2AC0 */ or     $s2, $zero, $zero
/* 2AC4 */ blez   $t8, .L2B90
/* 2AC8 */ lwc1   $f20, %lo(ro_40)($at)
/* 2ACC */ or     $s3, $v0, $zero
/* 2AD0 */ addiu  $s6, $zero, 0x22
/* 2AD4 */ addiu  $s1, $zero, -0x1
/* 2AD8 */ lw     $s0, 0x4($s3)
.L2ADC:
/* 2ADC */ lb     $t0, 0x19($s0)
/* 2AE0 */ bnel   $s6, $t0, .L2B7C
/* 2AE4 */ lw     $t3, 0x60($sp)
/* 2AE8 */ lhu    $t1, 0x4($s0)
/* 2AEC */ beql   $s4, $t1, .L2B10
/* 2AF0 */ lh     $a0, 0x30($s0)
/* 2AF4 */ lb     $t2, 0x1A($s0)
/* 2AF8 */ slti   $at, $t2, 0x3
/* 2AFC */ beql   $at, $zero, .L2B7C
/* 2B00 */ lw     $t3, 0x60($sp)
/* 2B04 */ bnel   $s4, $s1, .L2B7C
/* 2B08 */ lw     $t3, 0x60($sp)
/* 2B0C */ lh     $a0, 0x30($s0)
.L2B10:
/* 2B10 */ beql   $s1, $a0, .L2B30
/* 2B14 */ lh     $a0, 0x32($s0)
/* 2B18 */ lw     $t9, GOT_bitTableGet($gp)
/* 2B1C */ jalr   $t9
/* 2B20 */ nop
/* 2B24 */ beqz   $v0, .L2B78
/* 2B28 */ lw     $gp, 0x40($sp)
/* 2B2C */ lh     $a0, 0x32($s0)
.L2B30:
/* 2B30 */ beq    $s1, $a0, .L2B4C
/* 2B34 */ nop
/* 2B38 */ lw     $t9, GOT_bitTableGet($gp)
/* 2B3C */ jalr   $t9
/* 2B40 */ nop
/* 2B44 */ bnez   $v0, .L2B78
/* 2B48 */ lw     $gp, 0x40($sp)
.L2B4C:
/* 2B4C */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 2B50 */ addiu  $a0, $s7, 0x18
/* 2B54 */ addiu  $a1, $s0, 0x8
/* 2B58 */ jalr   $t9
/* 2B5C */ nop
/* 2B60 */ c.lt.s $f0, $f20
/* 2B64 */ lw     $gp, 0x40($sp)
/* 2B68 */ bc1fl  .L2B7C
/* 2B6C */ lw     $t3, 0x60($sp)
/* 2B70 */ mov.s  $f20, $f0
/* 2B74 */ or     $s5, $s0, $zero
.L2B78:
/* 2B78 */ lw     $t3, 0x60($sp)
.L2B7C:
/* 2B7C */ addiu  $s2, $s2, 0x1
/* 2B80 */ addiu  $s3, $s3, 0x8
/* 2B84 */ slt    $at, $s2, $t3
/* 2B88 */ bnel   $at, $zero, .L2ADC
/* 2B8C */ lw     $s0, 0x4($s3)
.L2B90:
/* 2B90 */ or     $v0, $s5, $zero
/* 2B94 */ lw     $ra, 0x44($sp)
/* 2B98 */ ldc1   $f20, 0x18($sp)
/* 2B9C */ lw     $s0, 0x20($sp)
/* 2BA0 */ lw     $s1, 0x24($sp)
/* 2BA4 */ lw     $s2, 0x28($sp)
/* 2BA8 */ lw     $s3, 0x2C($sp)
/* 2BAC */ lw     $s4, 0x30($sp)
/* 2BB0 */ lw     $s5, 0x34($sp)
/* 2BB4 */ lw     $s6, 0x38($sp)
/* 2BB8 */ lw     $s7, 0x3C($sp)
/* 2BBC */ jr     $ra
/* 2BC0 */ addiu  $sp, $sp, 0x70

# As walkgroupsFindSpot without the game bits.
# export 13
glabel walkgroupsFindAnySpot
/* 2BC4 */ lui    $gp, 0x0
/* 2BC8 */ ori    $gp, $gp, 0x0
/* 2BCC */ nop
/* 2BD0 */ addiu  $sp, $sp, -0x68
/* 2BD4 */ sw     $s7, 0x3C($sp)
/* 2BD8 */ sw     $s3, 0x2C($sp)
/* 2BDC */ or     $s3, $a1, $zero
/* 2BE0 */ or     $s7, $a0, $zero
/* 2BE4 */ sw     $ra, 0x44($sp)
/* 2BE8 */ sw     $gp, 0x40($sp)
/* 2BEC */ sw     $s6, 0x38($sp)
/* 2BF0 */ sw     $s5, 0x34($sp)
/* 2BF4 */ sw     $s4, 0x30($sp)
/* 2BF8 */ sw     $s2, 0x28($sp)
/* 2BFC */ sw     $s1, 0x24($sp)
/* 2C00 */ sw     $s0, 0x20($sp)
/* 2C04 */ sdc1   $f20, 0x18($sp)
/* 2C08 */ lw     $t6, GOT_gDLL_curves($gp)
/* 2C0C */ addiu  $a0, $sp, 0x58
/* 2C10 */ lw     $t6, 0x0($t6)
/* 2C14 */ lw     $t7, 0x0($t6)
/* 2C18 */ lw     $t9, 0x10($t7)  # gDLL_curves[3]
/* 2C1C */ jalr   $t9
/* 2C20 */ nop
/* 2C24 */ lw     $gp, 0x40($sp)
/* 2C28 */ lw     $t8, 0x58($sp)
/* 2C2C */ or     $s6, $zero, $zero
/* 2C30 */ lw     $at, GOT_ro($gp)
/* 2C34 */ or     $s1, $zero, $zero
/* 2C38 */ blez   $t8, .L2CC4
/* 2C3C */ lwc1   $f20, %lo(ro_44)($at)
/* 2C40 */ or     $s2, $v0, $zero
/* 2C44 */ addiu  $s5, $zero, -0x1
/* 2C48 */ addiu  $s4, $zero, 0x22
/* 2C4C */ lw     $s0, 0x4($s2)
.L2C50:
/* 2C50 */ lb     $t0, 0x19($s0)
/* 2C54 */ bnel   $s4, $t0, .L2CB0
/* 2C58 */ lw     $t3, 0x58($sp)
/* 2C5C */ lhu    $t1, 0x4($s0)
/* 2C60 */ beq    $s3, $t1, .L2C80
/* 2C64 */ nop
/* 2C68 */ lb     $t2, 0x1A($s0)
/* 2C6C */ slti   $at, $t2, 0x3
/* 2C70 */ beql   $at, $zero, .L2CB0
/* 2C74 */ lw     $t3, 0x58($sp)
/* 2C78 */ bnel   $s3, $s5, .L2CB0
/* 2C7C */ lw     $t3, 0x58($sp)
.L2C80:
/* 2C80 */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 2C84 */ addiu  $a0, $s7, 0x18
/* 2C88 */ addiu  $a1, $s0, 0x8
/* 2C8C */ jalr   $t9
/* 2C90 */ nop
/* 2C94 */ c.lt.s $f0, $f20
/* 2C98 */ lw     $gp, 0x40($sp)
/* 2C9C */ bc1fl  .L2CB0
/* 2CA0 */ lw     $t3, 0x58($sp)
/* 2CA4 */ mov.s  $f20, $f0
/* 2CA8 */ or     $s6, $s0, $zero
/* 2CAC */ lw     $t3, 0x58($sp)
.L2CB0:
/* 2CB0 */ addiu  $s1, $s1, 0x1
/* 2CB4 */ addiu  $s2, $s2, 0x8
/* 2CB8 */ slt    $at, $s1, $t3
/* 2CBC */ bnel   $at, $zero, .L2C50
/* 2CC0 */ lw     $s0, 0x4($s2)
.L2CC4:
/* 2CC4 */ or     $v0, $s6, $zero
/* 2CC8 */ lw     $ra, 0x44($sp)
/* 2CCC */ ldc1   $f20, 0x18($sp)
/* 2CD0 */ lw     $s0, 0x20($sp)
/* 2CD4 */ lw     $s1, 0x24($sp)
/* 2CD8 */ lw     $s2, 0x28($sp)
/* 2CDC */ lw     $s3, 0x2C($sp)
/* 2CE0 */ lw     $s4, 0x30($sp)
/* 2CE4 */ lw     $s5, 0x34($sp)
/* 2CE8 */ lw     $s6, 0x38($sp)
/* 2CEC */ lw     $s7, 0x3C($sp)
/* 2CF0 */ jr     $ra
/* 2CF4 */ addiu  $sp, $sp, 0x68

# As walkgroupsFindSpot, by the kind byte 0x1A.
# export 14
glabel walkgroupsFindSpotByKind
/* 2CF8 */ lui    $gp, 0x0
/* 2CFC */ ori    $gp, $gp, 0x0
/* 2D00 */ nop
/* 2D04 */ addiu  $sp, $sp, -0x70
/* 2D08 */ sw     $s6, 0x38($sp)
/* 2D0C */ sw     $s5, 0x34($sp)
/* 2D10 */ or     $s5, $a1, $zero
/* 2D14 */ or     $s6, $a0, $zero
/* 2D18 */ sw     $ra, 0x44($sp)
/* 2D1C */ sw     $gp, 0x40($sp)
/* 2D20 */ sw     $s7, 0x3C($sp)
/* 2D24 */ sw     $s4, 0x30($sp)
/* 2D28 */ sw     $s3, 0x2C($sp)
/* 2D2C */ sw     $s2, 0x28($sp)
/* 2D30 */ sw     $s1, 0x24($sp)
/* 2D34 */ sw     $s0, 0x20($sp)
/* 2D38 */ sdc1   $f20, 0x18($sp)
/* 2D3C */ lw     $t6, GOT_gDLL_curves($gp)
/* 2D40 */ addiu  $a0, $sp, 0x60
/* 2D44 */ lw     $t6, 0x0($t6)
/* 2D48 */ lw     $t7, 0x0($t6)
/* 2D4C */ lw     $t9, 0x10($t7)  # gDLL_curves[3]
/* 2D50 */ jalr   $t9
/* 2D54 */ nop
/* 2D58 */ lw     $gp, 0x40($sp)
/* 2D5C */ lw     $t8, 0x60($sp)
/* 2D60 */ or     $s4, $zero, $zero
/* 2D64 */ lw     $at, GOT_ro($gp)
/* 2D68 */ or     $s1, $zero, $zero
/* 2D6C */ blez   $t8, .L2E20
/* 2D70 */ lwc1   $f20, %lo(ro_48)($at)
/* 2D74 */ or     $s2, $v0, $zero
/* 2D78 */ addiu  $s7, $zero, 0x22
/* 2D7C */ addiu  $s3, $zero, -0x1
/* 2D80 */ lw     $s0, 0x4($s2)
.L2D84:
/* 2D84 */ lb     $t0, 0x19($s0)
/* 2D88 */ bnel   $s7, $t0, .L2E0C
/* 2D8C */ lw     $t2, 0x60($sp)
/* 2D90 */ lb     $t1, 0x1A($s0)
/* 2D94 */ bnel   $s5, $t1, .L2E0C
/* 2D98 */ lw     $t2, 0x60($sp)
/* 2D9C */ lh     $a0, 0x30($s0)
/* 2DA0 */ beql   $s3, $a0, .L2DC0
/* 2DA4 */ lh     $a0, 0x32($s0)
/* 2DA8 */ lw     $t9, GOT_bitTableGet($gp)
/* 2DAC */ jalr   $t9
/* 2DB0 */ nop
/* 2DB4 */ beqz   $v0, .L2E08
/* 2DB8 */ lw     $gp, 0x40($sp)
/* 2DBC */ lh     $a0, 0x32($s0)
.L2DC0:
/* 2DC0 */ beq    $s3, $a0, .L2DDC
/* 2DC4 */ nop
/* 2DC8 */ lw     $t9, GOT_bitTableGet($gp)
/* 2DCC */ jalr   $t9
/* 2DD0 */ nop
/* 2DD4 */ bnez   $v0, .L2E08
/* 2DD8 */ lw     $gp, 0x40($sp)
.L2DDC:
/* 2DDC */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 2DE0 */ addiu  $a0, $s6, 0x18
/* 2DE4 */ addiu  $a1, $s0, 0x8
/* 2DE8 */ jalr   $t9
/* 2DEC */ nop
/* 2DF0 */ c.lt.s $f0, $f20
/* 2DF4 */ lw     $gp, 0x40($sp)
/* 2DF8 */ bc1fl  .L2E0C
/* 2DFC */ lw     $t2, 0x60($sp)
/* 2E00 */ mov.s  $f20, $f0
/* 2E04 */ or     $s4, $s0, $zero
.L2E08:
/* 2E08 */ lw     $t2, 0x60($sp)
.L2E0C:
/* 2E0C */ addiu  $s1, $s1, 0x1
/* 2E10 */ addiu  $s2, $s2, 0x8
/* 2E14 */ slt    $at, $s1, $t2
/* 2E18 */ bnel   $at, $zero, .L2D84
/* 2E1C */ lw     $s0, 0x4($s2)
.L2E20:
/* 2E20 */ or     $v0, $s4, $zero
/* 2E24 */ lw     $ra, 0x44($sp)
/* 2E28 */ ldc1   $f20, 0x18($sp)
/* 2E2C */ lw     $s0, 0x20($sp)
/* 2E30 */ lw     $s1, 0x24($sp)
/* 2E34 */ lw     $s2, 0x28($sp)
/* 2E38 */ lw     $s3, 0x2C($sp)
/* 2E3C */ lw     $s4, 0x30($sp)
/* 2E40 */ lw     $s5, 0x34($sp)
/* 2E44 */ lw     $s6, 0x38($sp)
/* 2E48 */ lw     $s7, 0x3C($sp)
/* 2E4C */ jr     $ra
/* 2E50 */ addiu  $sp, $sp, 0x70
/* 2E54 */ nop
/* 2E58 */ nop
/* 2E5C */ nop

dll_rodata
ro_0:
    .asciz "Error in isPointWithinPatchGroup\n"
    .balign 4
ro_24:
    .word 0x40B66666  # 5.7f
ro_28:
    .word 0x7F7FFFFF  # 3.40282e+38f
ro_2C:
    .word 0x7F7FFFFF  # 3.40282e+38f
ro_30:
    .word 0x7F7FFFFF  # 3.40282e+38f
ro_34:
    .word 0x3C23D70A  # 0.01f
ro_38:
    .word 0x3F7D70A4  # 0.99f
ro_3C:
    .word 0x3F7D70A4  # 0.99f
ro_40:
    .word 0x5368D4A5  # 1e+12f
ro_44:
    .word 0x5368D4A5  # 1e+12f
ro_48:
    .word 0x5368D4A5  # 1e+12f
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_400:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0xDC
bss_DC: .space 0x4
bss_E0: .space 0x4
bss_E4: .space 0xC
