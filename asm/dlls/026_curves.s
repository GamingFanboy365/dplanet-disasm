# DLL 26 (id 0x1A): curves (path network: "curves.c")
# text 0x5C20, rodata 0xE0, data 0x0, bss 0x28B0
.include "dll.inc"

dll_header 42, 1, 0
dll_ctor   curves_ctor
dll_dtor   curves_dtor
dll_export curvesClear  # 0
dll_export curvesAdd  # 1
dll_export curvesRemove  # 2
dll_export curvesGetList  # 3
dll_export curvesFindNearest  # 4
dll_export curvesFindNearestVisible  # 5
dll_export curvesFind  # 6
dll_export curvesNearestPlace  # 7
dll_export curvesObjectDistance  # 8
dll_export curvesGroundDistance  # 9
dll_export curvesGetNearestPair  # 10
dll_export curvesIsStart  # 11
dll_export curvesIsEnd  # 12
dll_export curvesGetLinkOfType  # 13
dll_export curvesFindRouteToType  # 14
dll_export curvesFindTag  # 15
dll_export curvesFindRouteToTag  # 16
dll_export curvesFindNearestObject  # 17
dll_export curvesIsInsideLoop  # 18
dll_export curvesFindLoop  # 19
dll_export curvesGetNext  # 20
dll_export curvesGetLinks  # 21
dll_export curvesFarthestLink  # 22
dll_export curvesGetPrevious  # 23
dll_export curvesNearestLink  # 24
dll_export curvesFindRouteToMarked  # 25
dll_export curvesGetNeighbours  # 26
dll_export curvesGetPositions  # 27
dll_export curvesCountPoints  # 28
dll_export curvesMakeSpline  # 29
dll_export curvesProject  # 30
dll_export curvesFindPiece  # 31
dll_export curvesLerp  # 32
dll_export curvesDistanceAlong  # 33
dll_export curvesMoveStart  # 34
dll_export curvesMoveNext  # 35
dll_export curvesMoveTurn  # 36
dll_export curvesMoveSetNext  # 37
dll_export curvesMoveNextChoice  # 38
dll_export curvesGetNextChoice  # 39
dll_export curvesGetPreviousChoice  # 40
dll_export curvesMoveStartAt  # 41
dll_header_end

dll_got
got_import sqrtf, 0x10
got_import mathRnd, 0x14
got_func   curvesFind, 0x18
got_func   curvesIsEnd, 0x1C
got_func   curvesGetNext, 0x20
got_import sinCosF_A, 0x24
got_import sinCosF_B, 0x28
got_func   curvesIsStart, 0x2C
got_func   curvesGetPrevious, 0x30
got_import objGetList, 0x34
got_func   curvesGetNeighbours, 0x38
got_func   curvesProject, 0x3C
got_func   curvesIsInsideLoop, 0x40
got_import voxWorldToCell, 0x44
got_import voxLineOfSight, 0x48
got_import hitLinesMove, 0x4C
got_func   curvesFindNearestVisible, 0x50
got_func   curvesMoveNext, 0x54
got_import curveEvalHermite, 0x58
got_import curveCoefHermite, 0x5C
got_import curveMoveInit, 0x60
got_import memcpy, 0x64
got_import curveMoveMeasure, 0x68
got_import curveMoveAdvance, 0x6C
got_func   curvesGetPreviousChoice, 0x70
got_func   curvesGetNextChoice, 0x74
dll_gp_relocs
    .word curvesClear
    .word curvesAdd
    .word curvesRemove
    .word curvesGetList
    .word curvesFindNearest
    .word curvesFind
    .word curvesGetNext
    .word curvesGetPrevious
    .word curvesSegmentDistance
    .word curvesFarthestLink
    .word curvesGetNeighbours
    .word curvesGetPositions
    .word curvesCountPoints
    .word curvesMakeSpline
    .word curvesFindIndex
    .word curvesGetNearestPair
    .word curvesNearestPlace
    .word curvesObjectDistance
    .word curvesGroundDistance
    .word curvesGetLinkOfType
    .word curvesFindRouteToType
    .word curvesFindTag
    .word curvesFindRouteToTag
    .word curvesFindNearestObject
    .word curvesIsInsideLoop
    .word curvesCrossesRay
    .word curvesProject
    .word curvesFindPiece
    .word curvesLerp
    .word curvesDistanceAlong
    .word curvesFindLoop
    .word curvesNearestLink
    .word curvesFindRouteToMarked
    .word curvesFindNearestVisible
    .word curvesMoveStart
    .word curvesMoveNext
    .word curvesMoveTurn
    .word curvesMoveSetNext
    .word curvesMoveNextChoice
    .word curvesGetNextChoice
    .word curvesGetPreviousChoice
    .word curvesMoveStartAt
dll_data_relocs
dll_got_end

dll_text

glabel curves_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel curves_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Empties the list.
# export 0
glabel curvesClear
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lw     $at, GOT_bss($gp)
/* 0028 */ sw     $zero, %lo(bss_28A8)($at)
/* 002C */ jr     $ra
/* 0030 */ nop

# Puts a curve point into the list, sorted by its number.
# export 1
glabel curvesAdd
/* 0034 */ lui    $gp, 0x0
/* 0038 */ ori    $gp, $gp, 0x0
/* 003C */ nop
/* 0040 */ lw     $t2, GOT_bss($gp)
/* 0044 */ or     $a1, $a0, $zero
/* 0048 */ addiu  $t1, $zero, 0x514
/* 004C */ addiu  $t2, $t2, %lo(bss_28A8)
/* 0050 */ lw     $v0, 0x0($t2)
/* 0054 */ beq    $t1, $v0, .L104
/* 0058 */ nop
/* 005C */ blez   $v0, .LA8
/* 0060 */ or     $v1, $zero, $zero
/* 0064 */ lw     $t6, GOT_bss($gp)
/* 0068 */ lw     $a0, 0x14($a1)
/* 006C */ lw     $t6, %lo(bss_8)($t6)
/* 0070 */ sltu   $at, $t6, $a0
/* 0074 */ beqz   $at, .LA8
/* 0078 */ nop
/* 007C */ lw     $a2, GOT_bss($gp)
/* 0080 */ addiu  $a2, $a2, %lo(bss_8)
/* 0084 */ addiu  $v1, $v1, 0x1
.L88:
/* 0088 */ slt    $at, $v1, $v0
/* 008C */ beqz   $at, .LA8
/* 0090 */ sll    $t7, $v1, 3
/* 0094 */ addu   $t8, $a2, $t7
/* 0098 */ lw     $t9, 0x0($t8)
/* 009C */ sltu   $at, $t9, $a0
/* 00A0 */ bnel   $at, $zero, .L88
/* 00A4 */ addiu  $v1, $v1, 0x1
.LA8:
/* 00A8 */ lw     $t4, GOT_bss($gp)
/* 00AC */ sll    $t3, $v1, 3
/* 00B0 */ slt    $at, $v1, $v0
/* 00B4 */ addiu  $t4, $t4, %lo(bss_8)
/* 00B8 */ or     $a2, $v0, $zero
/* 00BC */ beqz   $at, .LF0
/* 00C0 */ addu   $a0, $t3, $t4
/* 00C4 */ sll    $t5, $a2, 3
/* 00C8 */ sll    $t6, $v1, 3
/* 00CC */ addu   $t0, $t6, $t4
/* 00D0 */ addu   $a3, $t5, $t4
.LD4:
/* 00D4 */ lw     $t7, -0x4($a3)
/* 00D8 */ lw     $t8, -0x8($a3)
/* 00DC */ addiu  $a3, $a3, -0x8
/* 00E0 */ sltu   $at, $t0, $a3
/* 00E4 */ sw     $t7, 0xC($a3)
/* 00E8 */ bnez   $at, .LD4
/* 00EC */ sw     $t8, 0x8($a3)
.LF0:
/* 00F0 */ addiu  $t9, $v0, 0x1
/* 00F4 */ sw     $t9, 0x0($t2)
/* 00F8 */ sw     $a1, 0x4($a0)
/* 00FC */ lw     $t3, 0x14($a1)
/* 0100 */ sw     $t3, 0x0($a0)
.L104:
/* 0104 */ jr     $ra
/* 0108 */ nop

# Takes a curve point out of the list.
# export 2
glabel curvesRemove
/* 010C */ lui    $gp, 0x0
/* 0110 */ ori    $gp, $gp, 0x0
/* 0114 */ nop
/* 0118 */ lw     $a2, GOT_bss($gp)
/* 011C */ addiu  $a2, $a2, %lo(bss_28A8)
/* 0120 */ lw     $v1, 0x0($a2)
/* 0124 */ or     $v0, $zero, $zero
/* 0128 */ blez   $v1, .L16C
/* 012C */ addiu  $t0, $v1, -0x1
/* 0130 */ lw     $t6, GOT_bss($gp)
/* 0134 */ lw     $a1, 0x14($a0)
/* 0138 */ lw     $t6, %lo(bss_8)($t6)
/* 013C */ beql   $a1, $t6, .L170
/* 0140 */ slt    $at, $v0, $v1
/* 0144 */ lw     $a0, GOT_bss($gp)
/* 0148 */ addiu  $a0, $a0, %lo(bss_8)
/* 014C */ addiu  $v0, $v0, 0x1
.L150:
/* 0150 */ slt    $at, $v0, $v1
/* 0154 */ beqz   $at, .L16C
/* 0158 */ sll    $t7, $v0, 3
/* 015C */ addu   $t8, $a0, $t7
/* 0160 */ lw     $t9, 0x0($t8)
/* 0164 */ bnel   $a1, $t9, .L150
/* 0168 */ addiu  $v0, $v0, 0x1
.L16C:
/* 016C */ slt    $at, $v0, $v1
.L170:
/* 0170 */ beqz   $at, .L1B4
/* 0174 */ slt    $at, $v0, $t0
/* 0178 */ beqz   $at, .L1B4
/* 017C */ sw     $t0, 0x0($a2)
/* 0180 */ lw     $t2, GOT_bss($gp)
/* 0184 */ sll    $t1, $v0, 3
/* 0188 */ sll    $t3, $t0, 3
/* 018C */ addiu  $t2, $t2, %lo(bss_8)
/* 0190 */ addu   $a0, $t1, $t2
/* 0194 */ addu   $a1, $t3, $t2
.L198:
/* 0198 */ lw     $t4, 0xC($a0)
/* 019C */ lw     $t5, 0x8($a0)
/* 01A0 */ addiu  $a0, $a0, 0x8
/* 01A4 */ sltu   $at, $a0, $a1
/* 01A8 */ sw     $t4, -0x4($a0)
/* 01AC */ bnez   $at, .L198
/* 01B0 */ sw     $t5, -0x8($a0)
.L1B4:
/* 01B4 */ jr     $ra
/* 01B8 */ nop

# Returns the list and the number of points.
# export 3
glabel curvesGetList
/* 01BC */ lui    $gp, 0x0
/* 01C0 */ ori    $gp, $gp, 0x0
/* 01C4 */ nop
/* 01C8 */ lw     $t6, GOT_bss($gp)
/* 01CC */ lw     $v0, GOT_bss($gp)
/* 01D0 */ lw     $t6, %lo(bss_28A8)($t6)
/* 01D4 */ addiu  $v0, $v0, %lo(bss_8)
/* 01D8 */ sw     $t6, 0x0($a0)
/* 01DC */ jr     $ra
/* 01E0 */ nop

# Nearest curve point of some types, with preference for one kind.
# export 4
glabel curvesFindNearest
/* 01E4 */ lui    $gp, 0x0
/* 01E8 */ ori    $gp, $gp, 0x0
/* 01EC */ nop
/* 01F0 */ addiu  $sp, $sp, -0x68
/* 01F4 */ sw     $fp, 0x60($sp)
/* 01F8 */ lw     $fp, GOT_bss($gp)
/* 01FC */ lw     $at, GOT_ro($gp)
/* 0200 */ sdc1   $f28, 0x30($sp)
/* 0204 */ sw     $s3, 0x48($sp)
/* 0208 */ sdc1   $f26, 0x28($sp)
/* 020C */ sdc1   $f24, 0x20($sp)
/* 0210 */ mtc1   $a2, $f28
/* 0214 */ mov.s  $f24, $f12
/* 0218 */ mov.s  $f26, $f14
/* 021C */ or     $s3, $a3, $zero
/* 0220 */ sw     $ra, 0x64($sp)
/* 0224 */ sw     $gp, 0x5C($sp)
/* 0228 */ sw     $s7, 0x58($sp)
/* 022C */ sw     $s6, 0x54($sp)
/* 0230 */ sw     $s5, 0x50($sp)
/* 0234 */ sw     $s4, 0x4C($sp)
/* 0238 */ sw     $s2, 0x44($sp)
/* 023C */ sw     $s1, 0x40($sp)
/* 0240 */ sw     $s0, 0x3C($sp)
/* 0244 */ sdc1   $f22, 0x18($sp)
/* 0248 */ sdc1   $f20, 0x10($sp)
/* 024C */ addiu  $fp, $fp, %lo(bss_28A8)
/* 0250 */ lwc1   $f0, %lo(ro_C8)($at)
/* 0254 */ lw     $t6, 0x0($fp)
/* 0258 */ mov.s  $f20, $f0
/* 025C */ or     $s4, $zero, $zero
/* 0260 */ mov.s  $f22, $f0
/* 0264 */ or     $s5, $zero, $zero
/* 0268 */ blez   $t6, .L340
/* 026C */ or     $s6, $zero, $zero
/* 0270 */ lw     $s7, GOT_bss($gp)
/* 0274 */ lw     $s2, 0x7C($sp)
/* 0278 */ lw     $s1, 0x78($sp)
/* 027C */ addiu  $s7, $s7, %lo(bss_8)
/* 0280 */ lw     $s0, 0x4($s7)
.L284:
/* 0284 */ or     $v0, $zero, $zero
.L288:
/* 0288 */ blez   $s1, .L2A4
/* 028C */ sll    $t8, $v0, 2
/* 0290 */ addu   $t9, $s3, $t8
/* 0294 */ lw     $t0, 0x0($t9)
/* 0298 */ lb     $t7, 0x19($s0)
/* 029C */ bnel   $t7, $t0, .L31C
/* 02A0 */ addiu  $v0, $v0, 0x1
.L2A4:
/* 02A4 */ lwc1   $f4, 0x8($s0)
/* 02A8 */ lwc1   $f6, 0xC($s0)
/* 02AC */ lwc1   $f8, 0x10($s0)
/* 02B0 */ sub.s  $f0, $f4, $f24
/* 02B4 */ lw     $t9, GOT_sqrtf($gp)
/* 02B8 */ sub.s  $f2, $f6, $f26
/* 02BC */ mul.s  $f10, $f0, $f0
/* 02C0 */ sub.s  $f14, $f8, $f28
/* 02C4 */ mul.s  $f16, $f2, $f2
/* 02C8 */ add.s  $f18, $f10, $f16
/* 02CC */ mul.s  $f4, $f14, $f14
/* 02D0 */ jalr   $t9
/* 02D4 */ add.s  $f12, $f18, $f4
/* 02D8 */ c.lt.s $f0, $f20
/* 02DC */ lw     $gp, 0x5C($sp)
/* 02E0 */ or     $v0, $s1, $zero
/* 02E4 */ bc1fl  .L2F8
/* 02E8 */ lb     $t1, 0x18($s0)
/* 02EC */ mov.s  $f20, $f0
/* 02F0 */ or     $s4, $s0, $zero
/* 02F4 */ lb     $t1, 0x18($s0)
.L2F8:
/* 02F8 */ bne    $s2, $t1, .L318
/* 02FC */ nop
/* 0300 */ c.lt.s $f0, $f22
/* 0304 */ nop
/* 0308 */ bc1f   .L318
/* 030C */ nop
/* 0310 */ mov.s  $f22, $f0
/* 0314 */ or     $s5, $s0, $zero
.L318:
/* 0318 */ addiu  $v0, $v0, 0x1
.L31C:
/* 031C */ slt    $at, $v0, $s1
/* 0320 */ bnez   $at, .L288
/* 0324 */ nop
/* 0328 */ lw     $t2, 0x0($fp)
/* 032C */ addiu  $s6, $s6, 0x1
/* 0330 */ addiu  $s7, $s7, 0x8
/* 0334 */ slt    $at, $s6, $t2
/* 0338 */ bnel   $at, $zero, .L284
/* 033C */ lw     $s0, 0x4($s7)
.L340:
/* 0340 */ beqz   $s5, .L34C
/* 0344 */ ldc1   $f20, 0x10($sp)
/* 0348 */ or     $s4, $s5, $zero
.L34C:
/* 034C */ beqz   $s4, .L35C
/* 0350 */ ldc1   $f22, 0x18($sp)
/* 0354 */ b      .L360
/* 0358 */ lw     $v0, 0x14($s4)
.L35C:
/* 035C */ addiu  $v0, $zero, -0x1
.L360:
/* 0360 */ lw     $ra, 0x64($sp)
/* 0364 */ ldc1   $f24, 0x20($sp)
/* 0368 */ ldc1   $f26, 0x28($sp)
/* 036C */ ldc1   $f28, 0x30($sp)
/* 0370 */ lw     $s0, 0x3C($sp)
/* 0374 */ lw     $s1, 0x40($sp)
/* 0378 */ lw     $s2, 0x44($sp)
/* 037C */ lw     $s3, 0x48($sp)
/* 0380 */ lw     $s4, 0x4C($sp)
/* 0384 */ lw     $s5, 0x50($sp)
/* 0388 */ lw     $s6, 0x54($sp)
/* 038C */ lw     $s7, 0x58($sp)
/* 0390 */ lw     $fp, 0x60($sp)
/* 0394 */ jr     $ra
/* 0398 */ addiu  $sp, $sp, 0x68

# Finds a curve point by its number (binary search).
# export 6
glabel curvesFind
/* 039C */ lui    $gp, 0x0
/* 03A0 */ ori    $gp, $gp, 0x0
/* 03A4 */ nop
/* 03A8 */ bgez   $a0, .L3B8
/* 03AC */ nop
/* 03B0 */ jr     $ra
/* 03B4 */ or     $v0, $zero, $zero
.L3B8:
/* 03B8 */ lw     $v0, GOT_bss($gp)
/* 03BC */ or     $v1, $zero, $zero
/* 03C0 */ lw     $v0, %lo(bss_28A8)($v0)
/* 03C4 */ addiu  $v0, $v0, -0x1
/* 03C8 */ bltzl  $v0, .L430
/* 03CC */ or     $v0, $zero, $zero
/* 03D0 */ lw     $t1, GOT_bss($gp)
/* 03D4 */ addiu  $t1, $t1, %lo(bss_8)
/* 03D8 */ addu   $a2, $v0, $v1
.L3DC:
/* 03DC */ sra    $t6, $a2, 1
/* 03E0 */ sll    $t7, $t6, 3
/* 03E4 */ addu   $a3, $t1, $t7
/* 03E8 */ lw     $t0, 0x0($a3)
/* 03EC */ or     $a1, $t6, $zero
/* 03F0 */ sltu   $at, $t0, $a0
/* 03F4 */ beql   $at, $zero, .L408
/* 03F8 */ sltu   $at, $a0, $t0
/* 03FC */ b      .L420
/* 0400 */ addiu  $v1, $t6, 0x1
/* 0404 */ sltu   $at, $a0, $t0
.L408:
/* 0408 */ beqz   $at, .L418
/* 040C */ nop
/* 0410 */ b      .L420
/* 0414 */ addiu  $v0, $a1, -0x1
.L418:
/* 0418 */ jr     $ra
/* 041C */ lw     $v0, 0x4($a3)
.L420:
/* 0420 */ slt    $at, $v0, $v1
/* 0424 */ beql   $at, $zero, .L3DC
/* 0428 */ addu   $a2, $v0, $v1
/* 042C */ or     $v0, $zero, $zero
.L430:
/* 0430 */ jr     $ra
/* 0434 */ nop

# Number of a random point linked forwards.
# export 20
glabel curvesGetNext
/* 0438 */ lui    $gp, 0x0
/* 043C */ ori    $gp, $gp, 0x0
/* 0440 */ nop
/* 0444 */ addiu  $sp, $sp, -0x48
/* 0448 */ sw     $ra, 0x1C($sp)
/* 044C */ sw     $gp, 0x18($sp)
/* 0450 */ or     $v1, $zero, $zero
/* 0454 */ addiu  $a2, $zero, 0x1
/* 0458 */ or     $a3, $zero, $zero
/* 045C */ or     $t0, $a0, $zero
/* 0460 */ addiu  $t1, $sp, 0x38
.L464:
/* 0464 */ lw     $v0, 0x1C($t0)
/* 0468 */ addiu  $a3, $a3, 0x4
/* 046C */ addiu  $t0, $t0, 0x4
/* 0470 */ bltz   $v0, .L49C
/* 0474 */ sll    $t2, $a2, 1
/* 0478 */ lb     $t6, 0x1B($a0)
/* 047C */ and    $t7, $t6, $a2
/* 0480 */ bnel   $t7, $zero, .L4A0
/* 0484 */ slti   $at, $a3, 0x10
/* 0488 */ beq    $a1, $v0, .L49C
/* 048C */ sll    $t8, $v1, 2
/* 0490 */ addu   $t9, $t1, $t8
/* 0494 */ sw     $v0, 0x0($t9)
/* 0498 */ addiu  $v1, $v1, 0x1
.L49C:
/* 049C */ slti   $at, $a3, 0x10
.L4A0:
/* 04A0 */ bnez   $at, .L464
/* 04A4 */ or     $a2, $t2, $zero
/* 04A8 */ beql   $v1, $zero, .L4E0
/* 04AC */ addiu  $v0, $zero, -0x1
/* 04B0 */ lw     $t9, GOT_mathRnd($gp)
/* 04B4 */ or     $a0, $zero, $zero
/* 04B8 */ addiu  $a1, $v1, -0x1
/* 04BC */ jalr   $t9
/* 04C0 */ nop
/* 04C4 */ addiu  $t1, $sp, 0x38
/* 04C8 */ sll    $t3, $v0, 2
/* 04CC */ addu   $t4, $t1, $t3
/* 04D0 */ lw     $gp, 0x18($sp)
/* 04D4 */ b      .L4E0
/* 04D8 */ lw     $v0, 0x0($t4)
/* 04DC */ addiu  $v0, $zero, -0x1
.L4E0:
/* 04E0 */ lw     $ra, 0x1C($sp)
/* 04E4 */ addiu  $sp, $sp, 0x48
/* 04E8 */ jr     $ra
/* 04EC */ nop

# Lists the linked points except one.
# export 21
glabel curvesGetLinks
/* 04F0 */ lw     $v0, 0x1C($a0)
/* 04F4 */ or     $v1, $zero, $zero
/* 04F8 */ or     $a3, $a0, $zero
/* 04FC */ bltzl  $v0, .L518
/* 0500 */ lw     $a0, 0x20($a3)
/* 0504 */ beql   $a1, $v0, .L518
/* 0508 */ lw     $a0, 0x20($a3)
/* 050C */ sw     $v0, 0x0($a2)
/* 0510 */ addiu  $v1, $zero, 0x1
/* 0514 */ lw     $a0, 0x20($a3)
.L518:
/* 0518 */ addiu  $v0, $zero, 0x2
/* 051C */ bltzl  $a0, .L53C
/* 0520 */ lw     $a0, 0x24($a3)
/* 0524 */ beq    $a1, $a0, .L538
/* 0528 */ sll    $t6, $v1, 2
/* 052C */ addu   $t7, $a2, $t6
/* 0530 */ sw     $a0, 0x0($t7)
/* 0534 */ addiu  $v1, $v1, 0x1
.L538:
/* 0538 */ lw     $a0, 0x24($a3)
.L53C:
/* 053C */ sll    $t8, $v0, 1
/* 0540 */ or     $v0, $t8, $zero
/* 0544 */ bltzl  $a0, .L568
/* 0548 */ lw     $a0, 0x28($a3)
/* 054C */ beql   $a1, $a0, .L568
/* 0550 */ lw     $a0, 0x28($a3)
/* 0554 */ sll    $t9, $v1, 2
/* 0558 */ addu   $t0, $a2, $t9
/* 055C */ sw     $a0, 0x0($t0)
/* 0560 */ addiu  $v1, $v1, 0x1
/* 0564 */ lw     $a0, 0x28($a3)
.L568:
/* 0568 */ bltzl  $a0, .L588
/* 056C */ or     $v0, $v1, $zero
/* 0570 */ beq    $a1, $a0, .L584
/* 0574 */ sll    $t2, $v1, 2
/* 0578 */ addu   $t3, $a2, $t2
/* 057C */ sw     $a0, 0x0($t3)
/* 0580 */ addiu  $v1, $v1, 0x1
.L584:
/* 0584 */ or     $v0, $v1, $zero
.L588:
/* 0588 */ jr     $ra
/* 058C */ nop

# Number of a random point linked backwards.
# export 23
glabel curvesGetPrevious
/* 0590 */ lui    $gp, 0x0
/* 0594 */ ori    $gp, $gp, 0x0
/* 0598 */ nop
/* 059C */ addiu  $sp, $sp, -0x48
/* 05A0 */ sw     $ra, 0x1C($sp)
/* 05A4 */ sw     $gp, 0x18($sp)
/* 05A8 */ or     $v1, $zero, $zero
/* 05AC */ addiu  $a2, $zero, 0x1
/* 05B0 */ or     $a3, $zero, $zero
/* 05B4 */ or     $t0, $a0, $zero
/* 05B8 */ addiu  $t1, $sp, 0x38
.L5BC:
/* 05BC */ lw     $v0, 0x1C($t0)
/* 05C0 */ addiu  $a3, $a3, 0x4
/* 05C4 */ addiu  $t0, $t0, 0x4
/* 05C8 */ bltz   $v0, .L5F4
/* 05CC */ sll    $t2, $a2, 1
/* 05D0 */ lb     $t6, 0x1B($a0)
/* 05D4 */ and    $t7, $t6, $a2
/* 05D8 */ beql   $t7, $zero, .L5F8
/* 05DC */ slti   $at, $a3, 0x10
/* 05E0 */ beq    $a1, $v0, .L5F4
/* 05E4 */ sll    $t8, $v1, 2
/* 05E8 */ addu   $t9, $t1, $t8
/* 05EC */ sw     $v0, 0x0($t9)
/* 05F0 */ addiu  $v1, $v1, 0x1
.L5F4:
/* 05F4 */ slti   $at, $a3, 0x10
.L5F8:
/* 05F8 */ bnez   $at, .L5BC
/* 05FC */ or     $a2, $t2, $zero
/* 0600 */ beql   $v1, $zero, .L638
/* 0604 */ addiu  $v0, $zero, -0x1
/* 0608 */ lw     $t9, GOT_mathRnd($gp)
/* 060C */ or     $a0, $zero, $zero
/* 0610 */ addiu  $a1, $v1, -0x1
/* 0614 */ jalr   $t9
/* 0618 */ nop
/* 061C */ addiu  $t1, $sp, 0x38
/* 0620 */ sll    $t3, $v0, 2
/* 0624 */ addu   $t4, $t1, $t3
/* 0628 */ lw     $gp, 0x18($sp)
/* 062C */ b      .L638
/* 0630 */ lw     $v0, 0x0($t4)
/* 0634 */ addiu  $v0, $zero, -0x1
.L638:
/* 0638 */ lw     $ra, 0x1C($sp)
/* 063C */ addiu  $sp, $sp, 0x48
/* 0640 */ jr     $ra
/* 0644 */ nop

# Squared distance of a place to a line between two points, and the nearest place on it.
glabel curvesSegmentDistance
/* 0648 */ lui    $gp, 0x0
/* 064C */ ori    $gp, $gp, 0x0
/* 0650 */ nop
/* 0654 */ addiu  $sp, $sp, -0x70
/* 0658 */ mtc1   $zero, $f0
/* 065C */ sdc1   $f30, 0x30($sp)
/* 0660 */ sdc1   $f28, 0x28($sp)
/* 0664 */ sdc1   $f26, 0x20($sp)
/* 0668 */ sdc1   $f24, 0x18($sp)
/* 066C */ sdc1   $f22, 0x10($sp)
/* 0670 */ sdc1   $f20, 0x8($sp)
/* 0674 */ swc1   $f12, 0x70($sp)
/* 0678 */ swc1   $f14, 0x74($sp)
/* 067C */ sw     $a2, 0x78($sp)
/* 0680 */ lwc1   $f2, 0xC($a3)
/* 0684 */ lwc1   $f28, 0x0($a3)
/* 0688 */ lwc1   $f16, 0x10($a3)
/* 068C */ lwc1   $f30, 0x4($a3)
/* 0690 */ sub.s  $f22, $f2, $f28
/* 0694 */ lwc1   $f18, 0x14($a3)
/* 0698 */ lwc1   $f20, 0x8($a3)
/* 069C */ swc1   $f2, 0x4C($sp)
/* 06A0 */ c.eq.s $f22, $f0
/* 06A4 */ swc1   $f16, 0x44($sp)
/* 06A8 */ sub.s  $f24, $f16, $f30
/* 06AC */ swc1   $f18, 0x3C($sp)
/* 06B0 */ swc1   $f20, 0x38($sp)
/* 06B4 */ bc1f   .L6E4
/* 06B8 */ sub.s  $f26, $f18, $f20
/* 06BC */ c.eq.s $f24, $f0
/* 06C0 */ nop
/* 06C4 */ bc1fl  .L6E8
/* 06C8 */ lwc1   $f4, 0x78($sp)
/* 06CC */ c.eq.s $f26, $f0
/* 06D0 */ nop
/* 06D4 */ bc1fl  .L6E8
/* 06D8 */ lwc1   $f4, 0x78($sp)
/* 06DC */ b      .L72C
/* 06E0 */ mov.s  $f14, $f0
.L6E4:
/* 06E4 */ lwc1   $f4, 0x78($sp)
.L6E8:
/* 06E8 */ lwc1   $f6, 0x38($sp)
/* 06EC */ sub.s  $f8, $f4, $f6
/* 06F0 */ lwc1   $f4, 0x70($sp)
/* 06F4 */ sub.s  $f6, $f4, $f28
/* 06F8 */ mul.s  $f10, $f8, $f26
/* 06FC */ lwc1   $f4, 0x74($sp)
/* 0700 */ mul.s  $f8, $f6, $f22
/* 0704 */ sub.s  $f6, $f4, $f30
/* 0708 */ mul.s  $f4, $f6, $f24
/* 070C */ add.s  $f6, $f8, $f4
/* 0710 */ mul.s  $f4, $f22, $f22
/* 0714 */ add.s  $f8, $f10, $f6
/* 0718 */ mul.s  $f10, $f24, $f24
/* 071C */ add.s  $f6, $f4, $f10
/* 0720 */ mul.s  $f4, $f26, $f26
/* 0724 */ add.s  $f10, $f6, $f4
/* 0728 */ div.s  $f14, $f8, $f10
.L72C:
/* 072C */ c.lt.s $f14, $f0
/* 0730 */ lwc1   $f6, 0x70($sp)
/* 0734 */ lwc1   $f4, 0x74($sp)
/* 0738 */ lui    $at, 0x3F80
/* 073C */ bc1fl  .L784
/* 0740 */ mtc1   $at, $f4
/* 0744 */ sub.s  $f0, $f28, $f6
/* 0748 */ lwc1   $f20, 0x38($sp)
/* 074C */ lwc1   $f8, 0x78($sp)
/* 0750 */ sub.s  $f2, $f30, $f4
/* 0754 */ mul.s  $f10, $f0, $f0
/* 0758 */ mov.s  $f16, $f28
/* 075C */ sub.s  $f12, $f20, $f8
/* 0760 */ mul.s  $f6, $f2, $f2
/* 0764 */ mov.s  $f18, $f30
/* 0768 */ mul.s  $f8, $f12, $f12
/* 076C */ add.s  $f4, $f10, $f6
/* 0770 */ add.s  $f10, $f4, $f8
/* 0774 */ neg.s  $f6, $f10
/* 0778 */ b      .L824
/* 077C */ swc1   $f6, 0x50($sp)
/* 0780 */ mtc1   $at, $f4
.L784:
/* 0784 */ lwc1   $f16, 0x4C($sp)
/* 0788 */ lwc1   $f8, 0x70($sp)
/* 078C */ c.lt.s $f4, $f14
/* 0790 */ nop
/* 0794 */ bc1f   .L7D8
/* 0798 */ nop
/* 079C */ sub.s  $f0, $f16, $f8
/* 07A0 */ lwc1   $f18, 0x44($sp)
/* 07A4 */ lwc1   $f10, 0x74($sp)
/* 07A8 */ lwc1   $f20, 0x3C($sp)
/* 07AC */ mul.s  $f4, $f0, $f0
/* 07B0 */ sub.s  $f2, $f18, $f10
/* 07B4 */ lwc1   $f6, 0x78($sp)
/* 07B8 */ mul.s  $f8, $f2, $f2
/* 07BC */ sub.s  $f12, $f20, $f6
/* 07C0 */ mul.s  $f6, $f12, $f12
/* 07C4 */ add.s  $f10, $f4, $f8
/* 07C8 */ add.s  $f4, $f10, $f6
/* 07CC */ neg.s  $f8, $f4
/* 07D0 */ b      .L824
/* 07D4 */ swc1   $f8, 0x50($sp)
.L7D8:
/* 07D8 */ mul.s  $f10, $f14, $f22
/* 07DC */ lwc1   $f4, 0x38($sp)
/* 07E0 */ mul.s  $f6, $f14, $f24
/* 07E4 */ add.s  $f16, $f28, $f10
/* 07E8 */ mul.s  $f8, $f14, $f26
/* 07EC */ lwc1   $f10, 0x70($sp)
/* 07F0 */ add.s  $f18, $f30, $f6
/* 07F4 */ lwc1   $f6, 0x74($sp)
/* 07F8 */ sub.s  $f0, $f16, $f10
/* 07FC */ add.s  $f20, $f4, $f8
/* 0800 */ mul.s  $f8, $f0, $f0
/* 0804 */ lwc1   $f4, 0x78($sp)
/* 0808 */ sub.s  $f2, $f18, $f6
/* 080C */ sub.s  $f12, $f20, $f4
/* 0810 */ mul.s  $f10, $f2, $f2
/* 0814 */ add.s  $f6, $f8, $f10
/* 0818 */ mul.s  $f4, $f12, $f12
/* 081C */ add.s  $f8, $f6, $f4
/* 0820 */ swc1   $f8, 0x50($sp)
.L824:
/* 0824 */ swc1   $f16, 0x18($a3)
/* 0828 */ swc1   $f18, 0x1C($a3)
/* 082C */ swc1   $f20, 0x20($a3)
/* 0830 */ lwc1   $f0, 0x50($sp)
/* 0834 */ ldc1   $f20, 0x8($sp)
/* 0838 */ ldc1   $f22, 0x10($sp)
/* 083C */ ldc1   $f24, 0x18($sp)
/* 0840 */ ldc1   $f26, 0x20($sp)
/* 0844 */ ldc1   $f28, 0x28($sp)
/* 0848 */ ldc1   $f30, 0x30($sp)
/* 084C */ jr     $ra
/* 0850 */ addiu  $sp, $sp, 0x70

# Of the links of a point, the one whose line is farthest from a place.
# export 22
glabel curvesFarthestLink
/* 0854 */ lui    $gp, 0x0
/* 0858 */ ori    $gp, $gp, 0x0
/* 085C */ nop
/* 0860 */ addiu  $sp, $sp, -0xB8
/* 0864 */ sdc1   $f22, 0x18($sp)
/* 0868 */ sdc1   $f20, 0x10($sp)
/* 086C */ sw     $s4, 0x3C($sp)
/* 0870 */ mtc1   $a2, $f20
/* 0874 */ mtc1   $a3, $f22
/* 0878 */ or     $s4, $a1, $zero
/* 087C */ sw     $ra, 0x54($sp)
/* 0880 */ sw     $fp, 0x50($sp)
/* 0884 */ sw     $gp, 0x4C($sp)
/* 0888 */ sw     $s7, 0x48($sp)
/* 088C */ sw     $s6, 0x44($sp)
/* 0890 */ sw     $s5, 0x40($sp)
/* 0894 */ sw     $s3, 0x38($sp)
/* 0898 */ sw     $s2, 0x34($sp)
/* 089C */ sw     $s1, 0x30($sp)
/* 08A0 */ sw     $s0, 0x2C($sp)
/* 08A4 */ sdc1   $f24, 0x20($sp)
/* 08A8 */ mtc1   $zero, $f4
/* 08AC */ addiu  $t6, $zero, -0x1
/* 08B0 */ addiu  $t7, $zero, -0x1
/* 08B4 */ sw     $t7, 0xAC($sp)
/* 08B8 */ sw     $t6, 0xB0($sp)
/* 08BC */ swc1   $f4, 0xA0($sp)
/* 08C0 */ swc1   $f4, 0x9C($sp)
/* 08C4 */ lwc1   $f6, 0x8($a0)
/* 08C8 */ addiu  $s3, $zero, 0x1
/* 08CC */ or     $s1, $zero, $zero
/* 08D0 */ swc1   $f6, 0x6C($sp)
/* 08D4 */ lwc1   $f8, 0xC($a0)
/* 08D8 */ or     $s0, $a0, $zero
/* 08DC */ lwc1   $f24, 0xC8($sp)
/* 08E0 */ swc1   $f8, 0x70($sp)
/* 08E4 */ lwc1   $f10, 0x10($a0)
/* 08E8 */ addiu  $fp, $zero, 0x10
/* 08EC */ addiu  $s7, $sp, 0xAC
/* 08F0 */ addiu  $s6, $sp, 0x9C
/* 08F4 */ addiu  $s5, $sp, 0x6C
/* 08F8 */ swc1   $f10, 0x74($sp)
.L8FC:
/* 08FC */ lw     $a0, 0x1C($s0)
/* 0900 */ bltzl  $a0, .L9BC
/* 0904 */ addiu  $s1, $s1, 0x4
/* 0908 */ lw     $t9, GOT_curvesFind($gp)
/* 090C */ jalr   $t9
/* 0910 */ nop
/* 0914 */ beqz   $v0, .L9B8
/* 0918 */ lw     $gp, 0x4C($sp)
/* 091C */ lwc1   $f16, 0x8($v0)
/* 0920 */ lw     $t8, 0x1C($s0)
/* 0924 */ lw     $t9, GOT_text($gp)
/* 0928 */ swc1   $f16, 0x78($sp)
/* 092C */ lwc1   $f18, 0xC($v0)
/* 0930 */ mfc1   $a2, $f24
/* 0934 */ xor    $s2, $s4, $t8
/* 0938 */ swc1   $f18, 0x7C($sp)
/* 093C */ lwc1   $f4, 0x10($v0)
/* 0940 */ addiu  $t9, $t9, %lo(curvesSegmentDistance)
/* 0944 */ sltiu  $s2, $s2, 0x1
/* 0948 */ mov.s  $f12, $f20
/* 094C */ mov.s  $f14, $f22
/* 0950 */ or     $a3, $s5, $zero
/* 0954 */ jalr   $t9
/* 0958 */ swc1   $f4, 0x80($sp)
/* 095C */ lwc1   $f6, 0x84($sp)
/* 0960 */ lwc1   $f8, 0x88($sp)
/* 0964 */ lwc1   $f10, 0x8C($sp)
/* 0968 */ sub.s  $f0, $f6, $f20
/* 096C */ sll    $v0, $s2, 2
/* 0970 */ addu   $v1, $s6, $v0
/* 0974 */ sub.s  $f2, $f8, $f22
/* 0978 */ mul.s  $f16, $f0, $f0
/* 097C */ lwc1   $f8, 0x0($v1)
/* 0980 */ sub.s  $f12, $f10, $f24
/* 0984 */ mul.s  $f18, $f2, $f2
/* 0988 */ lw     $gp, 0x4C($sp)
/* 098C */ mul.s  $f6, $f12, $f12
/* 0990 */ add.s  $f4, $f16, $f18
/* 0994 */ add.s  $f0, $f4, $f6
/* 0998 */ c.lt.s $f8, $f0
/* 099C */ nop
/* 09A0 */ bc1fl  .L9BC
/* 09A4 */ addiu  $s1, $s1, 0x4
/* 09A8 */ swc1   $f0, 0x0($v1)
/* 09AC */ lw     $t9, 0x1C($s0)
/* 09B0 */ addu   $t0, $s7, $v0
/* 09B4 */ sw     $t9, 0x0($t0)
.L9B8:
/* 09B8 */ addiu  $s1, $s1, 0x4
.L9BC:
/* 09BC */ sll    $t1, $s3, 1
/* 09C0 */ or     $s3, $t1, $zero
/* 09C4 */ bne    $s1, $fp, .L8FC
/* 09C8 */ addiu  $s0, $s0, 0x4
/* 09CC */ lw     $v1, 0xAC($sp)
/* 09D0 */ addiu  $v0, $zero, -0x1
/* 09D4 */ ldc1   $f20, 0x10($sp)
/* 09D8 */ beq    $v0, $v1, .L9E8
/* 09DC */ ldc1   $f22, 0x18($sp)
/* 09E0 */ b      .LA00
/* 09E4 */ or     $v0, $v1, $zero
.L9E8:
/* 09E8 */ lw     $v1, 0xB0($sp)
/* 09EC */ beql   $v0, $v1, .LA00
/* 09F0 */ addiu  $v0, $zero, -0x1
/* 09F4 */ b      .LA00
/* 09F8 */ or     $v0, $v1, $zero
/* 09FC */ addiu  $v0, $zero, -0x1
.LA00:
/* 0A00 */ lw     $ra, 0x54($sp)
/* 0A04 */ ldc1   $f24, 0x20($sp)
/* 0A08 */ lw     $s0, 0x2C($sp)
/* 0A0C */ lw     $s1, 0x30($sp)
/* 0A10 */ lw     $s2, 0x34($sp)
/* 0A14 */ lw     $s3, 0x38($sp)
/* 0A18 */ lw     $s4, 0x3C($sp)
/* 0A1C */ lw     $s5, 0x40($sp)
/* 0A20 */ lw     $s6, 0x44($sp)
/* 0A24 */ lw     $s7, 0x48($sp)
/* 0A28 */ lw     $fp, 0x50($sp)
/* 0A2C */ jr     $ra
/* 0A30 */ addiu  $sp, $sp, 0xB8

# Numbers of the points before, at and after, and one more after.
# export 26
glabel curvesGetNeighbours
/* 0A34 */ lui    $gp, 0x0
/* 0A38 */ ori    $gp, $gp, 0x0
/* 0A3C */ nop
/* 0A40 */ addiu  $sp, $sp, -0x20
/* 0A44 */ sw     $s0, 0x14($sp)
/* 0A48 */ or     $s0, $a0, $zero
/* 0A4C */ sw     $ra, 0x1C($sp)
/* 0A50 */ sw     $gp, 0x18($sp)
/* 0A54 */ or     $a2, $a1, $zero
/* 0A58 */ addiu  $a3, $zero, -0x1
/* 0A5C */ sw     $a3, 0x0($a2)
/* 0A60 */ sw     $a3, 0x4($a2)
/* 0A64 */ sw     $a3, 0x8($a2)
/* 0A68 */ beqz   $s0, .LB78
/* 0A6C */ sw     $a3, 0xC($a2)
/* 0A70 */ lw     $t6, 0x14($s0)
/* 0A74 */ or     $a0, $zero, $zero
/* 0A78 */ or     $a1, $s0, $zero
/* 0A7C */ sw     $t6, 0x4($a2)
.LA80:
/* 0A80 */ lw     $v0, 0x1C($a1)
/* 0A84 */ beql   $a3, $v0, .LABC
/* 0A88 */ addiu  $a0, $a0, 0x1
/* 0A8C */ lb     $t7, 0x1B($s0)
/* 0A90 */ addiu  $t8, $zero, 0x1
/* 0A94 */ sllv   $t9, $t8, $a0
/* 0A98 */ and    $v1, $t7, $t9
/* 0A9C */ beqz   $v1, .LAAC
/* 0AA0 */ nop
/* 0AA4 */ b      .LAB8
/* 0AA8 */ sw     $v0, 0x0($a2)
.LAAC:
/* 0AAC */ bnel   $v1, $zero, .LABC
/* 0AB0 */ addiu  $a0, $a0, 0x1
/* 0AB4 */ sw     $v0, 0x8($a2)
.LAB8:
/* 0AB8 */ addiu  $a0, $a0, 0x1
.LABC:
/* 0ABC */ slti   $at, $a0, 0x4
/* 0AC0 */ bnez   $at, .LA80
/* 0AC4 */ addiu  $a1, $a1, 0x4
/* 0AC8 */ lw     $a0, 0x8($a2)
/* 0ACC */ bltzl  $a0, .LB7C
/* 0AD0 */ lw     $ra, 0x1C($sp)
/* 0AD4 */ lw     $t9, GOT_curvesFind($gp)
/* 0AD8 */ sw     $a2, 0x24($sp)
/* 0ADC */ jalr   $t9
/* 0AE0 */ nop
/* 0AE4 */ lw     $gp, 0x18($sp)
/* 0AE8 */ lw     $a2, 0x24($sp)
/* 0AEC */ beqz   $v0, .LB78
/* 0AF0 */ addiu  $a3, $zero, -0x1
/* 0AF4 */ lw     $v1, 0x1C($v0)
/* 0AF8 */ or     $a0, $v0, $zero
/* 0AFC */ beql   $a3, $v1, .LB1C
/* 0B00 */ lw     $v1, 0x20($a0)
/* 0B04 */ lb     $t0, 0x1B($v0)
/* 0B08 */ andi   $t1, $t0, 0x1
/* 0B0C */ bnel   $t1, $zero, .LB1C
/* 0B10 */ lw     $v1, 0x20($a0)
/* 0B14 */ sw     $v1, 0xC($a2)
/* 0B18 */ lw     $v1, 0x20($a0)
.LB1C:
/* 0B1C */ beql   $a3, $v1, .LB3C
/* 0B20 */ lw     $v1, 0x24($a0)
/* 0B24 */ lb     $t2, 0x1B($v0)
/* 0B28 */ andi   $t3, $t2, 0x2
/* 0B2C */ bnel   $t3, $zero, .LB3C
/* 0B30 */ lw     $v1, 0x24($a0)
/* 0B34 */ sw     $v1, 0xC($a2)
/* 0B38 */ lw     $v1, 0x24($a0)
.LB3C:
/* 0B3C */ beql   $a3, $v1, .LB5C
/* 0B40 */ lw     $v1, 0x28($a0)
/* 0B44 */ lb     $t4, 0x1B($v0)
/* 0B48 */ andi   $t5, $t4, 0x4
/* 0B4C */ bnel   $t5, $zero, .LB5C
/* 0B50 */ lw     $v1, 0x28($a0)
/* 0B54 */ sw     $v1, 0xC($a2)
/* 0B58 */ lw     $v1, 0x28($a0)
.LB5C:
/* 0B5C */ beql   $a3, $v1, .LB7C
/* 0B60 */ lw     $ra, 0x1C($sp)
/* 0B64 */ lb     $t6, 0x1B($v0)
/* 0B68 */ andi   $t8, $t6, 0x8
/* 0B6C */ bnel   $t8, $zero, .LB7C
/* 0B70 */ lw     $ra, 0x1C($sp)
/* 0B74 */ sw     $v1, 0xC($a2)
.LB78:
/* 0B78 */ lw     $ra, 0x1C($sp)
.LB7C:
/* 0B7C */ lw     $s0, 0x14($sp)
/* 0B80 */ addiu  $sp, $sp, 0x20
/* 0B84 */ jr     $ra
/* 0B88 */ nop

# Positions of four points; a missing end is worked out from the others.
# export 27
glabel curvesGetPositions
/* 0B8C */ lui    $gp, 0x0
/* 0B90 */ ori    $gp, $gp, 0x0
/* 0B94 */ nop
/* 0B98 */ addiu  $sp, $sp, -0x68
/* 0B9C */ sw     $s6, 0x30($sp)
/* 0BA0 */ sw     $s5, 0x2C($sp)
/* 0BA4 */ sw     $s4, 0x28($sp)
/* 0BA8 */ or     $s4, $a1, $zero
/* 0BAC */ or     $s5, $a2, $zero
/* 0BB0 */ or     $s6, $a3, $zero
/* 0BB4 */ sw     $ra, 0x3C($sp)
/* 0BB8 */ sw     $gp, 0x38($sp)
/* 0BBC */ sw     $s7, 0x34($sp)
/* 0BC0 */ sw     $s3, 0x24($sp)
/* 0BC4 */ sw     $s2, 0x20($sp)
/* 0BC8 */ sw     $s1, 0x1C($sp)
/* 0BCC */ sw     $s0, 0x18($sp)
/* 0BD0 */ or     $s3, $zero, $zero
/* 0BD4 */ or     $s0, $zero, $zero
/* 0BD8 */ or     $s2, $a0, $zero
/* 0BDC */ addiu  $s1, $sp, 0x50
/* 0BE0 */ addiu  $s7, $sp, 0x60
.LBE4:
/* 0BE4 */ lw     $t9, GOT_curvesFind($gp)
/* 0BE8 */ lw     $a0, 0x0($s2)
/* 0BEC */ jalr   $t9
/* 0BF0 */ nop
/* 0BF4 */ lw     $gp, 0x38($sp)
/* 0BF8 */ beqz   $v0, .LC30
/* 0BFC */ sw     $v0, 0x0($s1)
/* 0C00 */ lwc1   $f4, 0x8($v0)
/* 0C04 */ addu   $t7, $s4, $s0
/* 0C08 */ addu   $t9, $s5, $s0
/* 0C0C */ swc1   $f4, 0x0($t7)
/* 0C10 */ lw     $t8, 0x0($s1)
/* 0C14 */ addu   $t1, $s6, $s0
/* 0C18 */ addiu  $s3, $s3, 0x1
/* 0C1C */ lwc1   $f6, 0xC($t8)
/* 0C20 */ swc1   $f6, 0x0($t9)
/* 0C24 */ lw     $t0, 0x0($s1)
/* 0C28 */ lwc1   $f8, 0x10($t0)
/* 0C2C */ swc1   $f8, 0x0($t1)
.LC30:
/* 0C30 */ addiu  $s1, $s1, 0x4
/* 0C34 */ sltu   $at, $s1, $s7
/* 0C38 */ addiu  $s0, $s0, 0x4
/* 0C3C */ bnez   $at, .LBE4
/* 0C40 */ addiu  $s2, $s2, 0x4
/* 0C44 */ slti   $at, $s3, 0x2
/* 0C48 */ bnez   $at, .LC60
/* 0C4C */ lw     $t2, 0x54($sp)
/* 0C50 */ beqz   $t2, .LC60
/* 0C54 */ lw     $t3, 0x58($sp)
/* 0C58 */ bnez   $t3, .LC68
/* 0C5C */ or     $s0, $zero, $zero
.LC60:
/* 0C60 */ b      .LD60
/* 0C64 */ or     $v0, $zero, $zero
.LC68:
/* 0C68 */ addiu  $s1, $sp, 0x50
/* 0C6C */ addiu  $a0, $sp, 0x5C
/* 0C70 */ addiu  $v1, $sp, 0x60
/* 0C74 */ addiu  $v0, $sp, 0x50
.LC78:
/* 0C78 */ lw     $t4, 0x0($s1)
/* 0C7C */ bnel   $t4, $zero, .LD54
/* 0C80 */ addiu  $s1, $s1, 0x4
/* 0C84 */ bne    $s1, $v0, .LCEC
/* 0C88 */ lw     $t5, 0x54($sp)
/* 0C8C */ lw     $t6, 0x58($sp)
/* 0C90 */ lwc1   $f0, 0x8($t5)
/* 0C94 */ addu   $t7, $s4, $s0
/* 0C98 */ lwc1   $f10, 0x8($t6)
/* 0C9C */ addu   $t0, $s5, $s0
/* 0CA0 */ addu   $t3, $s6, $s0
/* 0CA4 */ sub.s  $f16, $f0, $f10
/* 0CA8 */ add.s  $f18, $f16, $f0
/* 0CAC */ swc1   $f18, 0x0($t7)
/* 0CB0 */ lw     $t9, 0x58($sp)
/* 0CB4 */ lw     $t8, 0x54($sp)
/* 0CB8 */ lwc1   $f4, 0xC($t9)
/* 0CBC */ lwc1   $f2, 0xC($t8)
/* 0CC0 */ sub.s  $f6, $f2, $f4
/* 0CC4 */ add.s  $f8, $f6, $f2
/* 0CC8 */ swc1   $f8, 0x0($t0)
/* 0CCC */ lw     $t2, 0x58($sp)
/* 0CD0 */ lw     $t1, 0x54($sp)
/* 0CD4 */ lwc1   $f10, 0x10($t2)
/* 0CD8 */ lwc1   $f12, 0x10($t1)
/* 0CDC */ sub.s  $f16, $f12, $f10
/* 0CE0 */ add.s  $f18, $f16, $f12
/* 0CE4 */ b      .LD50
/* 0CE8 */ swc1   $f18, 0x0($t3)
.LCEC:
/* 0CEC */ bne    $s1, $a0, .LD50
/* 0CF0 */ lw     $t4, 0x58($sp)
/* 0CF4 */ lw     $t5, 0x54($sp)
/* 0CF8 */ lwc1   $f0, 0x8($t4)
/* 0CFC */ addu   $t6, $s4, $s0
/* 0D00 */ lwc1   $f4, 0x8($t5)
/* 0D04 */ addu   $t9, $s5, $s0
/* 0D08 */ addu   $t2, $s6, $s0
/* 0D0C */ sub.s  $f6, $f0, $f4
/* 0D10 */ add.s  $f8, $f6, $f0
/* 0D14 */ swc1   $f8, 0x0($t6)
/* 0D18 */ lw     $t8, 0x54($sp)
/* 0D1C */ lw     $t7, 0x58($sp)
/* 0D20 */ lwc1   $f10, 0xC($t8)
/* 0D24 */ lwc1   $f2, 0xC($t7)
/* 0D28 */ sub.s  $f16, $f2, $f10
/* 0D2C */ add.s  $f18, $f16, $f2
/* 0D30 */ swc1   $f18, 0x0($t9)
/* 0D34 */ lw     $t1, 0x54($sp)
/* 0D38 */ lw     $t0, 0x58($sp)
/* 0D3C */ lwc1   $f4, 0x10($t1)
/* 0D40 */ lwc1   $f12, 0x10($t0)
/* 0D44 */ sub.s  $f6, $f12, $f4
/* 0D48 */ add.s  $f8, $f6, $f12
/* 0D4C */ swc1   $f8, 0x0($t2)
.LD50:
/* 0D50 */ addiu  $s1, $s1, 0x4
.LD54:
/* 0D54 */ bne    $s1, $v1, .LC78
/* 0D58 */ addiu  $s0, $s0, 0x4
/* 0D5C */ addiu  $v0, $zero, 0x1
.LD60:
/* 0D60 */ lw     $ra, 0x3C($sp)
/* 0D64 */ lw     $s0, 0x18($sp)
/* 0D68 */ lw     $s1, 0x1C($sp)
/* 0D6C */ lw     $s2, 0x20($sp)
/* 0D70 */ lw     $s3, 0x24($sp)
/* 0D74 */ lw     $s4, 0x28($sp)
/* 0D78 */ lw     $s5, 0x2C($sp)
/* 0D7C */ lw     $s6, 0x30($sp)
/* 0D80 */ lw     $s7, 0x34($sp)
/* 0D84 */ jr     $ra
/* 0D88 */ addiu  $sp, $sp, 0x68

# Counts the points up to the end of a line.
# export 28
glabel curvesCountPoints
/* 0D8C */ lui    $gp, 0x0
/* 0D90 */ ori    $gp, $gp, 0x0
/* 0D94 */ nop
/* 0D98 */ addiu  $sp, $sp, -0x28
/* 0D9C */ sw     $s0, 0x18($sp)
/* 0DA0 */ or     $s0, $a0, $zero
/* 0DA4 */ sw     $ra, 0x24($sp)
/* 0DA8 */ sw     $gp, 0x20($sp)
/* 0DAC */ sw     $s1, 0x1C($sp)
/* 0DB0 */ beqz   $s0, .LE28
/* 0DB4 */ addiu  $s1, $zero, 0x1
/* 0DB8 */ lw     $t9, GOT_curvesIsEnd($gp)
/* 0DBC */ or     $a0, $s0, $zero
/* 0DC0 */ jalr   $t9
/* 0DC4 */ nop
/* 0DC8 */ bnez   $v0, .LE28
/* 0DCC */ lw     $gp, 0x20($sp)
.LDD0:
/* 0DD0 */ lw     $t9, GOT_curvesGetNext($gp)
/* 0DD4 */ or     $a0, $s0, $zero
/* 0DD8 */ or     $a1, $zero, $zero
/* 0DDC */ jalr   $t9
/* 0DE0 */ nop
/* 0DE4 */ lw     $gp, 0x20($sp)
/* 0DE8 */ or     $a0, $v0, $zero
/* 0DEC */ lw     $t9, GOT_curvesFind($gp)
/* 0DF0 */ jalr   $t9
/* 0DF4 */ nop
/* 0DF8 */ lw     $gp, 0x20($sp)
/* 0DFC */ beqz   $v0, .LE08
/* 0E00 */ or     $s0, $v0, $zero
/* 0E04 */ addiu  $s1, $s1, 0x1
.LE08:
/* 0E08 */ beql   $v0, $zero, .LE2C
/* 0E0C */ or     $v0, $s1, $zero
/* 0E10 */ lw     $t9, GOT_curvesIsEnd($gp)
/* 0E14 */ or     $a0, $s0, $zero
/* 0E18 */ jalr   $t9
/* 0E1C */ nop
/* 0E20 */ beqz   $v0, .LDD0
/* 0E24 */ lw     $gp, 0x20($sp)
.LE28:
/* 0E28 */ or     $v0, $s1, $zero
.LE2C:
/* 0E2C */ lw     $ra, 0x24($sp)
/* 0E30 */ lw     $s0, 0x18($sp)
/* 0E34 */ lw     $s1, 0x1C($sp)
/* 0E38 */ jr     $ra
/* 0E3C */ addiu  $sp, $sp, 0x28

# Fills arrays with positions and directions of all pieces of a line.
# export 29
glabel curvesMakeSpline
/* 0E40 */ lui    $gp, 0x0
/* 0E44 */ ori    $gp, $gp, 0x0
/* 0E48 */ nop
/* 0E4C */ addiu  $sp, $sp, -0x48
/* 0E50 */ sw     $fp, 0x40($sp)
/* 0E54 */ sw     $s7, 0x38($sp)
/* 0E58 */ sw     $s4, 0x2C($sp)
/* 0E5C */ or     $s4, $a0, $zero
/* 0E60 */ or     $s7, $a1, $zero
/* 0E64 */ or     $fp, $a2, $zero
/* 0E68 */ sw     $ra, 0x44($sp)
/* 0E6C */ sw     $gp, 0x3C($sp)
/* 0E70 */ sw     $s6, 0x34($sp)
/* 0E74 */ sw     $s5, 0x30($sp)
/* 0E78 */ sw     $s3, 0x28($sp)
/* 0E7C */ sw     $s2, 0x24($sp)
/* 0E80 */ sw     $s1, 0x20($sp)
/* 0E84 */ sw     $s0, 0x1C($sp)
/* 0E88 */ sdc1   $f20, 0x10($sp)
/* 0E8C */ sw     $a3, 0x54($sp)
/* 0E90 */ lw     $t9, GOT_curvesIsEnd($gp)
/* 0E94 */ or     $a0, $s4, $zero
/* 0E98 */ jalr   $t9
/* 0E9C */ nop
/* 0EA0 */ beqz   $v0, .LEB0
/* 0EA4 */ lw     $gp, 0x3C($sp)
/* 0EA8 */ b      .LEB4
/* 0EAC */ addiu  $v0, $zero, 0x1
.LEB0:
/* 0EB0 */ or     $v0, $zero, $zero
.LEB4:
/* 0EB4 */ bnez   $v0, .L1154
/* 0EB8 */ or     $s5, $zero, $zero
/* 0EBC */ beql   $s4, $zero, .L13EC
/* 0EC0 */ or     $v0, $s5, $zero
/* 0EC4 */ lw     $t9, GOT_curvesIsEnd($gp)
/* 0EC8 */ or     $a0, $s4, $zero
/* 0ECC */ jalr   $t9
/* 0ED0 */ nop
/* 0ED4 */ bnez   $v0, .L13E8
/* 0ED8 */ lw     $gp, 0x3C($sp)
/* 0EDC */ lw     $s6, 0x58($sp)
.LEE0:
/* 0EE0 */ lw     $t9, GOT_curvesGetNext($gp)
/* 0EE4 */ or     $a0, $s4, $zero
/* 0EE8 */ or     $a1, $zero, $zero
/* 0EEC */ jalr   $t9
/* 0EF0 */ nop
/* 0EF4 */ lw     $gp, 0x3C($sp)
/* 0EF8 */ or     $a0, $v0, $zero
/* 0EFC */ lw     $t9, GOT_curvesFind($gp)
/* 0F00 */ jalr   $t9
/* 0F04 */ nop
/* 0F08 */ lw     $gp, 0x3C($sp)
/* 0F0C */ beqz   $v0, .L112C
/* 0F10 */ or     $s3, $v0, $zero
/* 0F14 */ lw     $t6, 0x54($sp)
/* 0F18 */ sll    $v1, $s5, 2
/* 0F1C */ addu   $s0, $s7, $v1
/* 0F20 */ addu   $s2, $fp, $v1
/* 0F24 */ beqz   $s6, .LF3C
/* 0F28 */ addu   $s1, $t6, $v1
/* 0F2C */ lb     $t7, 0x19($s4)
/* 0F30 */ sra    $t8, $s5, 2
/* 0F34 */ addu   $t9, $s6, $t8
/* 0F38 */ sb     $t7, 0x0($t9)
.LF3C:
/* 0F3C */ lwc1   $f4, 0x8($s4)
/* 0F40 */ addiu  $s5, $s5, 0x2
/* 0F44 */ addiu  $s0, $s0, 0x8
/* 0F48 */ swc1   $f4, -0x8($s0)
/* 0F4C */ lwc1   $f6, 0xC($s4)
/* 0F50 */ addiu  $s2, $s2, 0x8
/* 0F54 */ addiu  $s1, $s1, 0x8
/* 0F58 */ swc1   $f6, -0x8($s2)
/* 0F5C */ lwc1   $f8, 0x10($s4)
/* 0F60 */ swc1   $f8, -0x8($s1)
/* 0F64 */ lwc1   $f10, 0x8($v0)
/* 0F68 */ swc1   $f10, -0x4($s0)
/* 0F6C */ lwc1   $f16, 0xC($v0)
/* 0F70 */ swc1   $f16, -0x4($s2)
/* 0F74 */ lwc1   $f18, 0x10($v0)
/* 0F78 */ swc1   $f18, -0x4($s1)
/* 0F7C */ lb     $t0, 0x2C($s4)
/* 0F80 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0F84 */ sll    $t1, $t0, 24
/* 0F88 */ jalr   $t9
/* 0F8C */ sra    $a0, $t1, 16
/* 0F90 */ lbu    $t3, 0x2E($s4)
/* 0F94 */ lw     $gp, 0x3C($sp)
/* 0F98 */ lui    $at, 0x4F80
/* 0F9C */ mtc1   $t3, $f4
/* 0FA0 */ bgez   $t3, .LFB4
/* 0FA4 */ cvt.s.w $f6, $f4
/* 0FA8 */ mtc1   $at, $f8
/* 0FAC */ nop
/* 0FB0 */ add.s  $f6, $f6, $f8
.LFB4:
/* 0FB4 */ mul.s  $f20, $f0, $f6
/* 0FB8 */ add.s  $f10, $f20, $f20
/* 0FBC */ swc1   $f10, 0x0($s0)
/* 0FC0 */ lb     $t4, 0x2D($s4)
/* 0FC4 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0FC8 */ sll    $t5, $t4, 24
/* 0FCC */ jalr   $t9
/* 0FD0 */ sra    $a0, $t5, 16
/* 0FD4 */ lbu    $t8, 0x2E($s4)
/* 0FD8 */ lw     $gp, 0x3C($sp)
/* 0FDC */ lui    $at, 0x4F80
/* 0FE0 */ mtc1   $t8, $f16
/* 0FE4 */ bgez   $t8, .LFF8
/* 0FE8 */ cvt.s.w $f18, $f16
/* 0FEC */ mtc1   $at, $f4
/* 0FF0 */ nop
/* 0FF4 */ add.s  $f18, $f18, $f4
.LFF8:
/* 0FF8 */ mul.s  $f20, $f0, $f18
/* 0FFC */ add.s  $f8, $f20, $f20
/* 1000 */ swc1   $f8, 0x0($s2)
/* 1004 */ lb     $t7, 0x2C($s4)
/* 1008 */ sll    $t9, $t7, 24
/* 100C */ sra    $a0, $t9, 16
/* 1010 */ lw     $t9, GOT_sinCosF_B($gp)
/* 1014 */ jalr   $t9
/* 1018 */ nop
/* 101C */ lbu    $t1, 0x2E($s4)
/* 1020 */ lw     $gp, 0x3C($sp)
/* 1024 */ lui    $at, 0x4F80
/* 1028 */ mtc1   $t1, $f6
/* 102C */ bgez   $t1, .L1040
/* 1030 */ cvt.s.w $f10, $f6
/* 1034 */ mtc1   $at, $f16
/* 1038 */ nop
/* 103C */ add.s  $f10, $f10, $f16
.L1040:
/* 1040 */ mul.s  $f20, $f0, $f10
/* 1044 */ addiu  $s5, $s5, 0x1
/* 1048 */ addiu  $s0, $s0, 0x4
/* 104C */ addiu  $s2, $s2, 0x4
/* 1050 */ addiu  $s1, $s1, 0x4
/* 1054 */ add.s  $f4, $f20, $f20
/* 1058 */ swc1   $f4, -0x4($s1)
/* 105C */ lb     $t2, 0x2C($s3)
/* 1060 */ lw     $t9, GOT_sinCosF_A($gp)
/* 1064 */ sll    $t3, $t2, 24
/* 1068 */ jalr   $t9
/* 106C */ sra    $a0, $t3, 16
/* 1070 */ lbu    $t5, 0x2E($s3)
/* 1074 */ lw     $gp, 0x3C($sp)
/* 1078 */ lui    $at, 0x4F80
/* 107C */ mtc1   $t5, $f18
/* 1080 */ bgez   $t5, .L1094
/* 1084 */ cvt.s.w $f8, $f18
/* 1088 */ mtc1   $at, $f6
/* 108C */ nop
/* 1090 */ add.s  $f8, $f8, $f6
.L1094:
/* 1094 */ mul.s  $f20, $f0, $f8
/* 1098 */ add.s  $f16, $f20, $f20
/* 109C */ swc1   $f16, 0x0($s0)
/* 10A0 */ lb     $t6, 0x2D($s3)
/* 10A4 */ lw     $t9, GOT_sinCosF_A($gp)
/* 10A8 */ sll    $t8, $t6, 24
/* 10AC */ jalr   $t9
/* 10B0 */ sra    $a0, $t8, 16
/* 10B4 */ lbu    $t9, 0x2E($s3)
/* 10B8 */ lw     $gp, 0x3C($sp)
/* 10BC */ lui    $at, 0x4F80
/* 10C0 */ mtc1   $t9, $f10
/* 10C4 */ bgez   $t9, .L10D8
/* 10C8 */ cvt.s.w $f4, $f10
/* 10CC */ mtc1   $at, $f18
/* 10D0 */ nop
/* 10D4 */ add.s  $f4, $f4, $f18
.L10D8:
/* 10D8 */ mul.s  $f20, $f0, $f4
/* 10DC */ add.s  $f6, $f20, $f20
/* 10E0 */ swc1   $f6, 0x0($s2)
/* 10E4 */ lb     $t0, 0x2C($s3)
/* 10E8 */ lw     $t9, GOT_sinCosF_B($gp)
/* 10EC */ sll    $t1, $t0, 24
/* 10F0 */ jalr   $t9
/* 10F4 */ sra    $a0, $t1, 16
/* 10F8 */ lbu    $t3, 0x2E($s3)
/* 10FC */ lw     $gp, 0x3C($sp)
/* 1100 */ lui    $at, 0x4F80
/* 1104 */ mtc1   $t3, $f8
/* 1108 */ bgez   $t3, .L111C
/* 110C */ cvt.s.w $f16, $f8
/* 1110 */ mtc1   $at, $f10
/* 1114 */ nop
/* 1118 */ add.s  $f16, $f16, $f10
.L111C:
/* 111C */ mul.s  $f20, $f0, $f16
/* 1120 */ addiu  $s5, $s5, 0x1
/* 1124 */ add.s  $f18, $f20, $f20
/* 1128 */ swc1   $f18, 0x0($s1)
.L112C:
/* 112C */ beqz   $s3, .L13E8
/* 1130 */ or     $s4, $s3, $zero
/* 1134 */ lw     $t9, GOT_curvesIsEnd($gp)
/* 1138 */ or     $a0, $s3, $zero
/* 113C */ jalr   $t9
/* 1140 */ nop
/* 1144 */ beqz   $v0, .LEE0
/* 1148 */ lw     $gp, 0x3C($sp)
/* 114C */ b      .L13EC
/* 1150 */ or     $v0, $s5, $zero
.L1154:
/* 1154 */ beql   $s4, $zero, .L13EC
/* 1158 */ or     $v0, $s5, $zero
/* 115C */ lw     $t9, GOT_curvesIsStart($gp)
/* 1160 */ or     $a0, $s4, $zero
/* 1164 */ jalr   $t9
/* 1168 */ nop
/* 116C */ bnez   $v0, .L13E8
/* 1170 */ lw     $gp, 0x3C($sp)
/* 1174 */ lw     $s6, 0x58($sp)
.L1178:
/* 1178 */ lw     $t9, GOT_curvesGetPrevious($gp)
/* 117C */ or     $a0, $s4, $zero
/* 1180 */ or     $a1, $zero, $zero
/* 1184 */ jalr   $t9
/* 1188 */ nop
/* 118C */ lw     $gp, 0x3C($sp)
/* 1190 */ or     $a0, $v0, $zero
/* 1194 */ lw     $t9, GOT_curvesFind($gp)
/* 1198 */ jalr   $t9
/* 119C */ nop
/* 11A0 */ lw     $gp, 0x3C($sp)
/* 11A4 */ beqz   $v0, .L13C8
/* 11A8 */ or     $s3, $v0, $zero
/* 11AC */ lw     $t4, 0x54($sp)
/* 11B0 */ sll    $v1, $s5, 2
/* 11B4 */ addu   $s0, $s7, $v1
/* 11B8 */ addu   $s2, $fp, $v1
/* 11BC */ beqz   $s6, .L11D4
/* 11C0 */ addu   $s1, $t4, $v1
/* 11C4 */ lb     $t5, 0x19($s4)
/* 11C8 */ sra    $t6, $s5, 2
/* 11CC */ addu   $t8, $s6, $t6
/* 11D0 */ sb     $t5, 0x0($t8)
.L11D4:
/* 11D4 */ lwc1   $f4, 0x8($s4)
/* 11D8 */ addiu  $s5, $s5, 0x2
/* 11DC */ addiu  $s0, $s0, 0x8
/* 11E0 */ swc1   $f4, -0x8($s0)
/* 11E4 */ lwc1   $f6, 0xC($s4)
/* 11E8 */ addiu  $s2, $s2, 0x8
/* 11EC */ addiu  $s1, $s1, 0x8
/* 11F0 */ swc1   $f6, -0x8($s2)
/* 11F4 */ lwc1   $f8, 0x10($s4)
/* 11F8 */ swc1   $f8, -0x8($s1)
/* 11FC */ lwc1   $f10, 0x8($v0)
/* 1200 */ swc1   $f10, -0x4($s0)
/* 1204 */ lwc1   $f16, 0xC($v0)
/* 1208 */ swc1   $f16, -0x4($s2)
/* 120C */ lwc1   $f18, 0x10($v0)
/* 1210 */ swc1   $f18, -0x4($s1)
/* 1214 */ lb     $t7, 0x2C($s4)
/* 1218 */ sll    $t9, $t7, 24
/* 121C */ sra    $a0, $t9, 16
/* 1220 */ lw     $t9, GOT_sinCosF_A($gp)
/* 1224 */ jalr   $t9
/* 1228 */ nop
/* 122C */ lbu    $t1, 0x2E($s4)
/* 1230 */ lw     $gp, 0x3C($sp)
/* 1234 */ lui    $at, 0x4F80
/* 1238 */ mtc1   $t1, $f4
/* 123C */ bgez   $t1, .L1250
/* 1240 */ cvt.s.w $f6, $f4
/* 1244 */ mtc1   $at, $f8
/* 1248 */ nop
/* 124C */ add.s  $f6, $f6, $f8
.L1250:
/* 1250 */ mul.s  $f20, $f0, $f6
/* 1254 */ add.s  $f10, $f20, $f20
/* 1258 */ swc1   $f10, 0x0($s0)
/* 125C */ lb     $t2, 0x2D($s4)
/* 1260 */ lw     $t9, GOT_sinCosF_A($gp)
/* 1264 */ sll    $t3, $t2, 24
/* 1268 */ jalr   $t9
/* 126C */ sra    $a0, $t3, 16
/* 1270 */ lbu    $t6, 0x2E($s4)
/* 1274 */ lw     $gp, 0x3C($sp)
/* 1278 */ lui    $at, 0x4F80
/* 127C */ mtc1   $t6, $f16
/* 1280 */ bgez   $t6, .L1294
/* 1284 */ cvt.s.w $f18, $f16
/* 1288 */ mtc1   $at, $f4
/* 128C */ nop
/* 1290 */ add.s  $f18, $f18, $f4
.L1294:
/* 1294 */ mul.s  $f20, $f0, $f18
/* 1298 */ add.s  $f8, $f20, $f20
/* 129C */ swc1   $f8, 0x0($s2)
/* 12A0 */ lb     $t5, 0x2C($s4)
/* 12A4 */ lw     $t9, GOT_sinCosF_B($gp)
/* 12A8 */ sll    $t8, $t5, 24
/* 12AC */ jalr   $t9
/* 12B0 */ sra    $a0, $t8, 16
/* 12B4 */ lbu    $t9, 0x2E($s4)
/* 12B8 */ lw     $gp, 0x3C($sp)
/* 12BC */ lui    $at, 0x4F80
/* 12C0 */ mtc1   $t9, $f6
/* 12C4 */ bgez   $t9, .L12D8
/* 12C8 */ cvt.s.w $f10, $f6
/* 12CC */ mtc1   $at, $f16
/* 12D0 */ nop
/* 12D4 */ add.s  $f10, $f10, $f16
.L12D8:
/* 12D8 */ mul.s  $f20, $f0, $f10
/* 12DC */ addiu  $s5, $s5, 0x1
/* 12E0 */ addiu  $s0, $s0, 0x4
/* 12E4 */ addiu  $s2, $s2, 0x4
/* 12E8 */ addiu  $s1, $s1, 0x4
/* 12EC */ add.s  $f4, $f20, $f20
/* 12F0 */ swc1   $f4, -0x4($s1)
/* 12F4 */ lb     $t0, 0x2C($s3)
/* 12F8 */ lw     $t9, GOT_sinCosF_A($gp)
/* 12FC */ sll    $t1, $t0, 24
/* 1300 */ jalr   $t9
/* 1304 */ sra    $a0, $t1, 16
/* 1308 */ lbu    $t3, 0x2E($s3)
/* 130C */ lw     $gp, 0x3C($sp)
/* 1310 */ lui    $at, 0x4F80
/* 1314 */ mtc1   $t3, $f18
/* 1318 */ bgez   $t3, .L132C
/* 131C */ cvt.s.w $f8, $f18
/* 1320 */ mtc1   $at, $f6
/* 1324 */ nop
/* 1328 */ add.s  $f8, $f8, $f6
.L132C:
/* 132C */ mul.s  $f20, $f0, $f8
/* 1330 */ add.s  $f16, $f20, $f20
/* 1334 */ swc1   $f16, 0x0($s0)
/* 1338 */ lb     $t4, 0x2D($s3)
/* 133C */ lw     $t9, GOT_sinCosF_A($gp)
/* 1340 */ sll    $t6, $t4, 24
/* 1344 */ jalr   $t9
/* 1348 */ sra    $a0, $t6, 16
/* 134C */ lbu    $t8, 0x2E($s3)
/* 1350 */ lw     $gp, 0x3C($sp)
/* 1354 */ lui    $at, 0x4F80
/* 1358 */ mtc1   $t8, $f10
/* 135C */ bgez   $t8, .L1370
/* 1360 */ cvt.s.w $f4, $f10
/* 1364 */ mtc1   $at, $f18
/* 1368 */ nop
/* 136C */ add.s  $f4, $f4, $f18
.L1370:
/* 1370 */ mul.s  $f20, $f0, $f4
/* 1374 */ add.s  $f6, $f20, $f20
/* 1378 */ swc1   $f6, 0x0($s2)
/* 137C */ lb     $t7, 0x2C($s3)
/* 1380 */ sll    $t9, $t7, 24
/* 1384 */ sra    $a0, $t9, 16
/* 1388 */ lw     $t9, GOT_sinCosF_B($gp)
/* 138C */ jalr   $t9
/* 1390 */ nop
/* 1394 */ lbu    $t1, 0x2E($s3)
/* 1398 */ lw     $gp, 0x3C($sp)
/* 139C */ lui    $at, 0x4F80
/* 13A0 */ mtc1   $t1, $f8
/* 13A4 */ bgez   $t1, .L13B8
/* 13A8 */ cvt.s.w $f16, $f8
/* 13AC */ mtc1   $at, $f10
/* 13B0 */ nop
/* 13B4 */ add.s  $f16, $f16, $f10
.L13B8:
/* 13B8 */ mul.s  $f20, $f0, $f16
/* 13BC */ addiu  $s5, $s5, 0x1
/* 13C0 */ add.s  $f18, $f20, $f20
/* 13C4 */ swc1   $f18, 0x0($s1)
.L13C8:
/* 13C8 */ beqz   $s3, .L13E8
/* 13CC */ or     $s4, $s3, $zero
/* 13D0 */ lw     $t9, GOT_curvesIsStart($gp)
/* 13D4 */ or     $a0, $s3, $zero
/* 13D8 */ jalr   $t9
/* 13DC */ nop
/* 13E0 */ beqz   $v0, .L1178
/* 13E4 */ lw     $gp, 0x3C($sp)
.L13E8:
/* 13E8 */ or     $v0, $s5, $zero
.L13EC:
/* 13EC */ lw     $ra, 0x44($sp)
/* 13F0 */ ldc1   $f20, 0x10($sp)
/* 13F4 */ lw     $s0, 0x1C($sp)
/* 13F8 */ lw     $s1, 0x20($sp)
/* 13FC */ lw     $s2, 0x24($sp)
/* 1400 */ lw     $s3, 0x28($sp)
/* 1404 */ lw     $s4, 0x2C($sp)
/* 1408 */ lw     $s5, 0x30($sp)
/* 140C */ lw     $s6, 0x34($sp)
/* 1410 */ lw     $s7, 0x38($sp)
/* 1414 */ lw     $fp, 0x40($sp)
/* 1418 */ jr     $ra
/* 141C */ addiu  $sp, $sp, 0x48

# As curvesFind, and gives the place in the list.
glabel curvesFindIndex
/* 1420 */ lui    $gp, 0x0
/* 1424 */ ori    $gp, $gp, 0x0
/* 1428 */ nop
/* 142C */ addiu  $t6, $zero, -0x1
/* 1430 */ bgez   $a0, .L1440
/* 1434 */ sw     $t6, 0x0($a1)
/* 1438 */ jr     $ra
/* 143C */ or     $v0, $zero, $zero
.L1440:
/* 1440 */ lw     $v0, GOT_bss($gp)
/* 1444 */ or     $v1, $zero, $zero
/* 1448 */ lw     $v0, %lo(bss_28A8)($v0)
/* 144C */ addiu  $v0, $v0, -0x1
/* 1450 */ bltzl  $v0, .L14C0
/* 1454 */ or     $v0, $zero, $zero
/* 1458 */ lw     $t2, GOT_bss($gp)
/* 145C */ addiu  $t2, $t2, %lo(bss_8)
/* 1460 */ addu   $a3, $v0, $v1
.L1464:
/* 1464 */ sra    $t7, $a3, 1
/* 1468 */ sll    $t8, $t7, 3
/* 146C */ addu   $t0, $t2, $t8
/* 1470 */ lw     $t1, 0x0($t0)
/* 1474 */ or     $a3, $t7, $zero
/* 1478 */ or     $a2, $t7, $zero
/* 147C */ sltu   $at, $t1, $a0
/* 1480 */ beql   $at, $zero, .L1494
/* 1484 */ sltu   $at, $a0, $t1
/* 1488 */ b      .L14B0
/* 148C */ addiu  $v1, $t7, 0x1
/* 1490 */ sltu   $at, $a0, $t1
.L1494:
/* 1494 */ beql   $at, $zero, .L14A8
/* 1498 */ sw     $a3, 0x0($a1)
/* 149C */ b      .L14B0
/* 14A0 */ addiu  $v0, $a2, -0x1
/* 14A4 */ sw     $a3, 0x0($a1)
.L14A8:
/* 14A8 */ jr     $ra
/* 14AC */ lw     $v0, 0x4($t0)
.L14B0:
/* 14B0 */ slt    $at, $v0, $v1
/* 14B4 */ beql   $at, $zero, .L1464
/* 14B8 */ addu   $a3, $v0, $v1
/* 14BC */ or     $v0, $zero, $zero
.L14C0:
/* 14C0 */ jr     $ra
/* 14C4 */ nop

# gives the two points between which curvesNearestPlace found the nearest place
# export 10
glabel curvesGetNearestPair
/* 14C8 */ lui    $gp, 0x0
/* 14CC */ ori    $gp, $gp, 0x0
/* 14D0 */ nop
/* 14D4 */ lw     $t6, GOT_bss($gp)
/* 14D8 */ lw     $t7, GOT_bss($gp)
/* 14DC */ lw     $t6, %lo(bss_0)($t6)
/* 14E0 */ sw     $t6, 0x0($a0)
/* 14E4 */ lw     $t7, %lo(bss_4)($t7)
/* 14E8 */ sw     $t7, 0x0($a1)
/* 14EC */ jr     $ra
/* 14F0 */ nop

# Nearest place on all lines of a type and kind.
# export 7
glabel curvesNearestPlace
/* 14F4 */ lui    $gp, 0x0
/* 14F8 */ ori    $gp, $gp, 0x0
/* 14FC */ nop
/* 1500 */ addiu  $sp, $sp, -0xB8
/* 1504 */ sdc1   $f26, 0x28($sp)
/* 1508 */ sdc1   $f24, 0x20($sp)
/* 150C */ sw     $s5, 0x50($sp)
/* 1510 */ sw     $s4, 0x4C($sp)
/* 1514 */ sw     $s3, 0x48($sp)
/* 1518 */ mtc1   $a2, $f24
/* 151C */ mtc1   $a3, $f26
/* 1520 */ mtc1   $zero, $f0
/* 1524 */ lw     $s3, 0xD4($sp)
/* 1528 */ lw     $s4, 0xD0($sp)
/* 152C */ lw     $s5, 0xCC($sp)
/* 1530 */ sw     $ra, 0x64($sp)
/* 1534 */ sw     $fp, 0x60($sp)
/* 1538 */ sw     $gp, 0x5C($sp)
/* 153C */ sw     $s7, 0x58($sp)
/* 1540 */ sw     $s6, 0x54($sp)
/* 1544 */ sw     $s2, 0x44($sp)
/* 1548 */ sw     $s1, 0x40($sp)
/* 154C */ sw     $s0, 0x3C($sp)
/* 1550 */ sdc1   $f28, 0x30($sp)
/* 1554 */ sdc1   $f22, 0x18($sp)
/* 1558 */ sdc1   $f20, 0x10($sp)
/* 155C */ sw     $a0, 0xB8($sp)
/* 1560 */ sw     $a1, 0xBC($sp)
/* 1564 */ lw     $v0, GOT_bss($gp)
/* 1568 */ swc1   $f0, 0x0($s3)
/* 156C */ swc1   $f0, 0x0($s4)
/* 1570 */ swc1   $f0, 0x0($s5)
/* 1574 */ lw     $v0, %lo(bss_28A8)($v0)
/* 1578 */ lw     $at, GOT_ro($gp)
/* 157C */ sw     $zero, 0xAC($sp)
/* 1580 */ blez   $v0, .L1704
/* 1584 */ lwc1   $f20, %lo(ro_CC)($at)
/* 1588 */ lw     $t6, GOT_bss($gp)
/* 158C */ lw     $fp, GOT_bss($gp)
/* 1590 */ lw     $s7, GOT_bss($gp)
/* 1594 */ addiu  $t6, $t6, %lo(bss_8)
/* 1598 */ mtc1   $zero, $f22
/* 159C */ sw     $t6, 0x6C($sp)
/* 15A0 */ lwc1   $f28, 0xC8($sp)
/* 15A4 */ addiu  $s6, $sp, 0x7C
/* 15A8 */ addiu  $fp, $fp, %lo(bss_4)
/* 15AC */ addiu  $s7, $s7, %lo(bss_0)
.L15B0:
/* 15B0 */ lw     $t7, 0x6C($sp)
/* 15B4 */ lw     $t8, 0xBC($sp)
/* 15B8 */ lw     $t0, 0xB8($sp)
/* 15BC */ lw     $s2, 0x4($t7)
/* 15C0 */ lb     $t9, 0x18($s2)
/* 15C4 */ bnel   $t8, $t9, .L16E8
/* 15C8 */ lw     $t8, 0xAC($sp)
/* 15CC */ lb     $t1, 0x19($s2)
/* 15D0 */ bnel   $t0, $t1, .L16E8
/* 15D4 */ lw     $t8, 0xAC($sp)
/* 15D8 */ lwc1   $f4, 0x8($s2)
/* 15DC */ or     $s1, $zero, $zero
/* 15E0 */ swc1   $f4, 0x7C($sp)
/* 15E4 */ lwc1   $f6, 0xC($s2)
/* 15E8 */ swc1   $f6, 0x80($sp)
/* 15EC */ lwc1   $f8, 0x10($s2)
/* 15F0 */ swc1   $f8, 0x84($sp)
/* 15F4 */ lb     $t2, 0x1B($s2)
.L15F8:
/* 15F8 */ addiu  $t3, $zero, 0x1
/* 15FC */ sllv   $t4, $t3, $s1
/* 1600 */ and    $t5, $t2, $t4
/* 1604 */ bnel   $t5, $zero, .L16D0
/* 1608 */ addiu  $s1, $s1, 0x1
/* 160C */ lw     $t9, GOT_curvesFind($gp)
/* 1610 */ sll    $t6, $s1, 2
/* 1614 */ addu   $t7, $s2, $t6
/* 1618 */ jalr   $t9
/* 161C */ lw     $a0, 0x1C($t7)
/* 1620 */ lw     $gp, 0x5C($sp)
/* 1624 */ beqz   $v0, .L16CC
/* 1628 */ or     $s0, $v0, $zero
/* 162C */ lwc1   $f10, 0x8($v0)
/* 1630 */ lw     $t9, GOT_text($gp)
/* 1634 */ mfc1   $a2, $f28
/* 1638 */ swc1   $f10, 0x88($sp)
/* 163C */ lwc1   $f16, 0xC($v0)
/* 1640 */ addiu  $t9, $t9, %lo(curvesSegmentDistance)
/* 1644 */ mov.s  $f12, $f24
/* 1648 */ swc1   $f16, 0x8C($sp)
/* 164C */ lwc1   $f18, 0x10($v0)
/* 1650 */ mov.s  $f14, $f26
/* 1654 */ or     $a3, $s6, $zero
/* 1658 */ jalr   $t9
/* 165C */ swc1   $f18, 0x90($sp)
/* 1660 */ c.lt.s $f0, $f22
/* 1664 */ lw     $gp, 0x5C($sp)
/* 1668 */ bc1fl  .L167C
/* 166C */ mov.s  $f12, $f0
/* 1670 */ b      .L167C
/* 1674 */ neg.s  $f12, $f0
/* 1678 */ mov.s  $f12, $f0
.L167C:
/* 167C */ c.lt.s $f20, $f22
/* 1680 */ nop
/* 1684 */ bc1fl  .L1698
/* 1688 */ mov.s  $f2, $f20
/* 168C */ b      .L1698
/* 1690 */ neg.s  $f2, $f20
/* 1694 */ mov.s  $f2, $f20
.L1698:
/* 1698 */ c.lt.s $f12, $f2
/* 169C */ nop
/* 16A0 */ bc1fl  .L16D0
/* 16A4 */ addiu  $s1, $s1, 0x1
/* 16A8 */ lwc1   $f4, 0x94($sp)
/* 16AC */ sw     $s2, 0x0($s7)
/* 16B0 */ sw     $s0, 0x0($fp)
/* 16B4 */ swc1   $f4, 0x0($s5)
/* 16B8 */ lwc1   $f6, 0x98($sp)
/* 16BC */ mov.s  $f20, $f0
/* 16C0 */ swc1   $f6, 0x0($s4)
/* 16C4 */ lwc1   $f8, 0x9C($sp)
/* 16C8 */ swc1   $f8, 0x0($s3)
.L16CC:
/* 16CC */ addiu  $s1, $s1, 0x1
.L16D0:
/* 16D0 */ addiu  $at, $zero, 0x4
/* 16D4 */ bnel   $s1, $at, .L15F8
/* 16D8 */ lb     $t2, 0x1B($s2)
/* 16DC */ lw     $v0, GOT_bss($gp)
/* 16E0 */ lw     $v0, %lo(bss_28A8)($v0)
/* 16E4 */ lw     $t8, 0xAC($sp)
.L16E8:
/* 16E8 */ lw     $t0, 0x6C($sp)
/* 16EC */ addiu  $t9, $t8, 0x1
/* 16F0 */ slt    $at, $t9, $v0
/* 16F4 */ addiu  $t1, $t0, 0x8
/* 16F8 */ sw     $t1, 0x6C($sp)
/* 16FC */ bnez   $at, .L15B0
/* 1700 */ sw     $t9, 0xAC($sp)
.L1704:
/* 1704 */ mov.s  $f0, $f20
/* 1708 */ lw     $ra, 0x64($sp)
/* 170C */ ldc1   $f20, 0x10($sp)
/* 1710 */ ldc1   $f22, 0x18($sp)
/* 1714 */ ldc1   $f24, 0x20($sp)
/* 1718 */ ldc1   $f26, 0x28($sp)
/* 171C */ ldc1   $f28, 0x30($sp)
/* 1720 */ lw     $s0, 0x3C($sp)
/* 1724 */ lw     $s1, 0x40($sp)
/* 1728 */ lw     $s2, 0x44($sp)
/* 172C */ lw     $s3, 0x48($sp)
/* 1730 */ lw     $s4, 0x4C($sp)
/* 1734 */ lw     $s5, 0x50($sp)
/* 1738 */ lw     $s6, 0x54($sp)
/* 173C */ lw     $s7, 0x58($sp)
/* 1740 */ lw     $fp, 0x60($sp)
/* 1744 */ jr     $ra
/* 1748 */ addiu  $sp, $sp, 0xB8

# Distance of an object to a point, or -1.
# export 8
glabel curvesObjectDistance
/* 174C */ lui    $gp, 0x0
/* 1750 */ ori    $gp, $gp, 0x0
/* 1754 */ nop
/* 1758 */ addiu  $sp, $sp, -0x20
/* 175C */ sw     $ra, 0x1C($sp)
/* 1760 */ sw     $gp, 0x18($sp)
/* 1764 */ or     $a2, $a0, $zero
/* 1768 */ lw     $t9, GOT_curvesFind($gp)
/* 176C */ or     $a0, $a1, $zero
/* 1770 */ sw     $a2, 0x20($sp)
/* 1774 */ jalr   $t9
/* 1778 */ nop
/* 177C */ lw     $gp, 0x18($sp)
/* 1780 */ beqz   $v0, .L17D8
/* 1784 */ lw     $a2, 0x20($sp)
/* 1788 */ beql   $a2, $zero, .L17DC
/* 178C */ lui    $at, 0xBF80
/* 1790 */ lwc1   $f4, 0x8($v0)
/* 1794 */ lwc1   $f6, 0xC($a2)
/* 1798 */ lwc1   $f8, 0xC($v0)
/* 179C */ lwc1   $f10, 0x10($a2)
/* 17A0 */ sub.s  $f0, $f4, $f6
/* 17A4 */ lwc1   $f16, 0x10($v0)
/* 17A8 */ lwc1   $f18, 0x14($a2)
/* 17AC */ sub.s  $f2, $f8, $f10
/* 17B0 */ mul.s  $f4, $f0, $f0
/* 17B4 */ lw     $t9, GOT_sqrtf($gp)
/* 17B8 */ sub.s  $f14, $f16, $f18
/* 17BC */ mul.s  $f6, $f2, $f2
/* 17C0 */ add.s  $f8, $f4, $f6
/* 17C4 */ mul.s  $f10, $f14, $f14
/* 17C8 */ jalr   $t9
/* 17CC */ add.s  $f12, $f8, $f10
/* 17D0 */ b      .L17E4
/* 17D4 */ lw     $gp, 0x18($sp)
.L17D8:
/* 17D8 */ lui    $at, 0xBF80
.L17DC:
/* 17DC */ mtc1   $at, $f0
/* 17E0 */ nop
.L17E4:
/* 17E4 */ lw     $ra, 0x1C($sp)
/* 17E8 */ addiu  $sp, $sp, 0x20
/* 17EC */ jr     $ra
/* 17F0 */ nop

# Distance on the ground of a place to a point, or -1.
# export 9
glabel curvesGroundDistance
/* 17F4 */ lui    $gp, 0x0
/* 17F8 */ ori    $gp, $gp, 0x0
/* 17FC */ nop
/* 1800 */ addiu  $sp, $sp, -0x20
/* 1804 */ sw     $ra, 0x1C($sp)
/* 1808 */ sw     $gp, 0x18($sp)
/* 180C */ swc1   $f12, 0x20($sp)
/* 1810 */ swc1   $f14, 0x24($sp)
/* 1814 */ lw     $t9, GOT_curvesFind($gp)
/* 1818 */ or     $a0, $a2, $zero
/* 181C */ jalr   $t9
/* 1820 */ nop
/* 1824 */ beqz   $v0, .L1864
/* 1828 */ lw     $gp, 0x18($sp)
/* 182C */ lwc1   $f4, 0x8($v0)
/* 1830 */ lwc1   $f6, 0x20($sp)
/* 1834 */ lwc1   $f8, 0x10($v0)
/* 1838 */ lwc1   $f10, 0x24($sp)
/* 183C */ sub.s  $f0, $f4, $f6
/* 1840 */ lw     $t9, GOT_sqrtf($gp)
/* 1844 */ sub.s  $f2, $f8, $f10
/* 1848 */ mul.s  $f16, $f0, $f0
/* 184C */ nop
/* 1850 */ mul.s  $f18, $f2, $f2
/* 1854 */ jalr   $t9
/* 1858 */ add.s  $f12, $f16, $f18
/* 185C */ b      .L1870
/* 1860 */ lw     $gp, 0x18($sp)
.L1864:
/* 1864 */ lui    $at, 0xBF80
/* 1868 */ mtc1   $at, $f0
/* 186C */ nop
.L1870:
/* 1870 */ lw     $ra, 0x1C($sp)
/* 1874 */ addiu  $sp, $sp, 0x20
/* 1878 */ jr     $ra
/* 187C */ nop

# Has the point no link backwards?
# export 11
glabel curvesIsStart
/* 1880 */ lw     $t6, 0x1C($a0)
/* 1884 */ addiu  $v1, $zero, -0x1
/* 1888 */ or     $v0, $a0, $zero
/* 188C */ beql   $v1, $t6, .L18B0
/* 1890 */ lw     $t9, 0x20($v0)
/* 1894 */ lb     $t7, 0x1B($a0)
/* 1898 */ andi   $t8, $t7, 0x1
/* 189C */ beql   $t8, $zero, .L18B0
/* 18A0 */ lw     $t9, 0x20($v0)
/* 18A4 */ jr     $ra
/* 18A8 */ or     $v0, $zero, $zero
/* 18AC */ lw     $t9, 0x20($v0)
.L18B0:
/* 18B0 */ beql   $v1, $t9, .L18D4
/* 18B4 */ lw     $t2, 0x24($v0)
/* 18B8 */ lb     $t0, 0x1B($a0)
/* 18BC */ andi   $t1, $t0, 0x2
/* 18C0 */ beql   $t1, $zero, .L18D4
/* 18C4 */ lw     $t2, 0x24($v0)
/* 18C8 */ jr     $ra
/* 18CC */ or     $v0, $zero, $zero
/* 18D0 */ lw     $t2, 0x24($v0)
.L18D4:
/* 18D4 */ beql   $v1, $t2, .L18F8
/* 18D8 */ lw     $t5, 0x28($v0)
/* 18DC */ lb     $t3, 0x1B($a0)
/* 18E0 */ andi   $t4, $t3, 0x4
/* 18E4 */ beql   $t4, $zero, .L18F8
/* 18E8 */ lw     $t5, 0x28($v0)
/* 18EC */ jr     $ra
/* 18F0 */ or     $v0, $zero, $zero
/* 18F4 */ lw     $t5, 0x28($v0)
.L18F8:
/* 18F8 */ addiu  $v0, $zero, 0x1
/* 18FC */ beq    $v1, $t5, .L191C
/* 1900 */ nop
/* 1904 */ lb     $t6, 0x1B($a0)
/* 1908 */ andi   $t7, $t6, 0x8
/* 190C */ beqz   $t7, .L191C
/* 1910 */ nop
/* 1914 */ jr     $ra
/* 1918 */ or     $v0, $zero, $zero
.L191C:
/* 191C */ jr     $ra
/* 1920 */ nop

# Has the point no link forwards?
# export 12
glabel curvesIsEnd
/* 1924 */ lw     $t6, 0x1C($a0)
/* 1928 */ addiu  $v1, $zero, -0x1
/* 192C */ or     $v0, $a0, $zero
/* 1930 */ beql   $v1, $t6, .L1954
/* 1934 */ lw     $t9, 0x20($v0)
/* 1938 */ lb     $t7, 0x1B($a0)
/* 193C */ andi   $t8, $t7, 0x1
/* 1940 */ bnel   $t8, $zero, .L1954
/* 1944 */ lw     $t9, 0x20($v0)
/* 1948 */ jr     $ra
/* 194C */ or     $v0, $zero, $zero
/* 1950 */ lw     $t9, 0x20($v0)
.L1954:
/* 1954 */ beql   $v1, $t9, .L1978
/* 1958 */ lw     $t2, 0x24($v0)
/* 195C */ lb     $t0, 0x1B($a0)
/* 1960 */ andi   $t1, $t0, 0x2
/* 1964 */ bnel   $t1, $zero, .L1978
/* 1968 */ lw     $t2, 0x24($v0)
/* 196C */ jr     $ra
/* 1970 */ or     $v0, $zero, $zero
/* 1974 */ lw     $t2, 0x24($v0)
.L1978:
/* 1978 */ beql   $v1, $t2, .L199C
/* 197C */ lw     $t5, 0x28($v0)
/* 1980 */ lb     $t3, 0x1B($a0)
/* 1984 */ andi   $t4, $t3, 0x4
/* 1988 */ bnel   $t4, $zero, .L199C
/* 198C */ lw     $t5, 0x28($v0)
/* 1990 */ jr     $ra
/* 1994 */ or     $v0, $zero, $zero
/* 1998 */ lw     $t5, 0x28($v0)
.L199C:
/* 199C */ addiu  $v0, $zero, 0x1
/* 19A0 */ beq    $v1, $t5, .L19C0
/* 19A4 */ nop
/* 19A8 */ lb     $t6, 0x1B($a0)
/* 19AC */ andi   $t7, $t6, 0x8
/* 19B0 */ bnez   $t7, .L19C0
/* 19B4 */ nop
/* 19B8 */ jr     $ra
/* 19BC */ or     $v0, $zero, $zero
.L19C0:
/* 19C0 */ jr     $ra
/* 19C4 */ nop

# Random linked point of some types, but not the one before if there is a choice.
# export 13
glabel curvesGetLinkOfType
/* 19C8 */ lui    $gp, 0x0
/* 19CC */ ori    $gp, $gp, 0x0
/* 19D0 */ nop
/* 19D4 */ addiu  $sp, $sp, -0x70
/* 19D8 */ sw     $s7, 0x34($sp)
/* 19DC */ sw     $s4, 0x28($sp)
/* 19E0 */ sw     $s1, 0x1C($sp)
/* 19E4 */ or     $s1, $a2, $zero
/* 19E8 */ or     $s4, $a1, $zero
/* 19EC */ or     $s7, $a3, $zero
/* 19F0 */ sw     $ra, 0x3C($sp)
/* 19F4 */ sw     $gp, 0x38($sp)
/* 19F8 */ sw     $s6, 0x30($sp)
/* 19FC */ sw     $s5, 0x2C($sp)
/* 1A00 */ sw     $s3, 0x24($sp)
/* 1A04 */ sw     $s2, 0x20($sp)
/* 1A08 */ sw     $s0, 0x18($sp)
/* 1A0C */ sw     $a0, 0x70($sp)
/* 1A10 */ lw     $t6, 0x70($sp)
/* 1A14 */ or     $s2, $zero, $zero
/* 1A18 */ or     $s6, $zero, $zero
/* 1A1C */ bnez   $t6, .L1A2C
/* 1A20 */ lw     $s3, 0x70($sp)
/* 1A24 */ b      .L1B64
/* 1A28 */ addiu  $v0, $zero, -0x1
.L1A2C:
/* 1A2C */ addiu  $s5, $sp, 0x50
.L1A30:
/* 1A30 */ lw     $a0, 0x1C($s3)
/* 1A34 */ bltzl  $a0, .L1A98
/* 1A38 */ addiu  $s6, $s6, 0x4
/* 1A3C */ lw     $t9, GOT_curvesFind($gp)
/* 1A40 */ or     $s0, $zero, $zero
/* 1A44 */ jalr   $t9
/* 1A48 */ nop
/* 1A4C */ blez   $s1, .L1A94
/* 1A50 */ lw     $gp, 0x38($sp)
/* 1A54 */ sll    $t8, $s0, 2
.L1A58:
/* 1A58 */ addu   $t9, $s4, $t8
/* 1A5C */ lw     $t0, 0x0($t9)
/* 1A60 */ lb     $t7, 0x19($v0)
/* 1A64 */ sll    $t2, $s2, 2
/* 1A68 */ addu   $t3, $s5, $t2
/* 1A6C */ bnel   $t7, $t0, .L1A88
/* 1A70 */ addiu  $s0, $s0, 0x1
/* 1A74 */ lw     $t1, 0x1C($s3)
/* 1A78 */ addiu  $s2, $s2, 0x1
/* 1A7C */ or     $s0, $s1, $zero
/* 1A80 */ sw     $t1, 0x0($t3)
/* 1A84 */ addiu  $s0, $s0, 0x1
.L1A88:
/* 1A88 */ slt    $at, $s0, $s1
/* 1A8C */ bnel   $at, $zero, .L1A58
/* 1A90 */ sll    $t8, $s0, 2
.L1A94:
/* 1A94 */ addiu  $s6, $s6, 0x4
.L1A98:
/* 1A98 */ slti   $at, $s6, 0x10
/* 1A9C */ bnez   $at, .L1A30
/* 1AA0 */ addiu  $s3, $s3, 0x4
/* 1AA4 */ bnez   $s2, .L1AB4
/* 1AA8 */ addiu  $at, $zero, 0x1
/* 1AAC */ b      .L1B64
/* 1AB0 */ addiu  $v0, $zero, -0x1
.L1AB4:
/* 1AB4 */ bne    $s2, $at, .L1ACC
/* 1AB8 */ lw     $t4, 0x70($sp)
/* 1ABC */ lw     $t5, 0x14($t4)
/* 1AC0 */ sw     $t5, 0x0($s7)
/* 1AC4 */ b      .L1B64
/* 1AC8 */ lw     $v0, 0x50($sp)
.L1ACC:
/* 1ACC */ slti   $at, $s2, 0x2
/* 1AD0 */ bnel   $at, $zero, .L1B64
/* 1AD4 */ addiu  $v0, $zero, -0x1
/* 1AD8 */ blez   $s2, .L1B2C
/* 1ADC */ or     $v1, $zero, $zero
/* 1AE0 */ addiu  $v0, $sp, 0x50
.L1AE4:
/* 1AE4 */ lw     $t6, 0x0($v0)
/* 1AE8 */ lw     $t8, 0x0($s7)
/* 1AEC */ addiu  $a0, $s2, -0x1
/* 1AF0 */ slt    $at, $v1, $a0
/* 1AF4 */ bnel   $t6, $t8, .L1B20
/* 1AF8 */ addiu  $v1, $v1, 0x1
/* 1AFC */ beqz   $at, .L1B1C
/* 1B00 */ or     $s2, $a0, $zero
.L1B04:
/* 1B04 */ lw     $t9, 0x4($v0)
/* 1B08 */ addiu  $v1, $v1, 0x1
/* 1B0C */ slt    $at, $v1, $a0
/* 1B10 */ addiu  $v0, $v0, 0x4
/* 1B14 */ bnez   $at, .L1B04
/* 1B18 */ sw     $t9, -0x4($v0)
.L1B1C:
/* 1B1C */ addiu  $v1, $v1, 0x1
.L1B20:
/* 1B20 */ slt    $at, $v1, $s2
/* 1B24 */ bnez   $at, .L1AE4
/* 1B28 */ addiu  $v0, $v0, 0x4
.L1B2C:
/* 1B2C */ lw     $t7, 0x70($sp)
/* 1B30 */ or     $a0, $zero, $zero
/* 1B34 */ addiu  $a1, $s2, -0x1
/* 1B38 */ lw     $t0, 0x14($t7)
/* 1B3C */ sw     $t0, 0x0($s7)
/* 1B40 */ lw     $t9, GOT_mathRnd($gp)
/* 1B44 */ jalr   $t9
/* 1B48 */ nop
/* 1B4C */ sll    $t2, $v0, 2
/* 1B50 */ addu   $t1, $s5, $t2
/* 1B54 */ lw     $gp, 0x38($sp)
/* 1B58 */ b      .L1B64
/* 1B5C */ lw     $v0, 0x0($t1)
/* 1B60 */ addiu  $v0, $zero, -0x1
.L1B64:
/* 1B64 */ lw     $ra, 0x3C($sp)
/* 1B68 */ lw     $s0, 0x18($sp)
/* 1B6C */ lw     $s1, 0x1C($sp)
/* 1B70 */ lw     $s2, 0x20($sp)
/* 1B74 */ lw     $s3, 0x24($sp)
/* 1B78 */ lw     $s4, 0x28($sp)
/* 1B7C */ lw     $s5, 0x2C($sp)
/* 1B80 */ lw     $s6, 0x30($sp)
/* 1B84 */ lw     $s7, 0x34($sp)
/* 1B88 */ jr     $ra
/* 1B8C */ addiu  $sp, $sp, 0x70

# Searches through the links for a type and kind; gives the first link of the shortest way.
# export 14
glabel curvesFindRouteToType
/* 1B90 */ lui    $gp, 0x0
/* 1B94 */ ori    $gp, $gp, 0x0
/* 1B98 */ nop
/* 1B9C */ addiu  $sp, $sp, -0x728
/* 1BA0 */ sw     $s0, 0x1C($sp)
/* 1BA4 */ or     $s0, $a0, $zero
/* 1BA8 */ sw     $ra, 0x44($sp)
/* 1BAC */ sw     $fp, 0x40($sp)
/* 1BB0 */ sw     $gp, 0x3C($sp)
/* 1BB4 */ sw     $s7, 0x38($sp)
/* 1BB8 */ sw     $s6, 0x34($sp)
/* 1BBC */ sw     $s5, 0x30($sp)
/* 1BC0 */ sw     $s4, 0x2C($sp)
/* 1BC4 */ sw     $s3, 0x28($sp)
/* 1BC8 */ sw     $s2, 0x24($sp)
/* 1BCC */ sw     $s1, 0x20($sp)
/* 1BD0 */ sdc1   $f20, 0x10($sp)
/* 1BD4 */ sw     $a1, 0x72C($sp)
/* 1BD8 */ sw     $a2, 0x730($sp)
/* 1BDC */ sw     $a3, 0x734($sp)
/* 1BE0 */ bnez   $s0, .L1BF0
/* 1BE4 */ nop
/* 1BE8 */ b      .L2158
/* 1BEC */ addiu  $v0, $zero, -0x1
.L1BF0:
/* 1BF0 */ lw     $t9, GOT_text($gp)
/* 1BF4 */ lw     $a0, 0x14($s0)
/* 1BF8 */ sw     $s0, 0x728($sp)
/* 1BFC */ addiu  $t9, $t9, %lo(curvesFindIndex)
/* 1C00 */ jalr   $t9
/* 1C04 */ addiu  $a1, $sp, 0x6F0
/* 1C08 */ lw     $gp, 0x3C($sp)
/* 1C0C */ sw     $zero, 0x720($sp)
/* 1C10 */ or     $t0, $zero, $zero
/* 1C14 */ lw     $a2, 0x728($sp)
/* 1C18 */ addiu  $fp, $sp, 0x6F4
/* 1C1C */ addiu  $s7, $sp, 0x1BC
/* 1C20 */ addiu  $s6, $zero, 0x1
/* 1C24 */ addiu  $s5, $sp, 0x11C
/* 1C28 */ addiu  $s1, $sp, 0x7C
.L1C2C:
/* 1C2C */ lw     $t6, 0x1C($a2)
/* 1C30 */ addiu  $v0, $sp, 0x1BC
/* 1C34 */ addiu  $s0, $zero, 0x1
/* 1C38 */ bltz   $t6, .L1F44
/* 1C3C */ addiu  $v1, $sp, 0x6D0
/* 1C40 */ sw     $zero, 0x70C($sp)
.L1C44:
/* 1C44 */ addiu  $v0, $v0, 0x4
/* 1C48 */ sb     $zero, -0x4($v0)
/* 1C4C */ sb     $zero, -0x3($v0)
/* 1C50 */ sb     $zero, -0x2($v0)
/* 1C54 */ bne    $v0, $v1, .L1C44
/* 1C58 */ sb     $zero, -0x1($v0)
/* 1C5C */ lw     $t7, 0x6F0($sp)
/* 1C60 */ lw     $t9, GOT_text($gp)
/* 1C64 */ or     $a1, $fp, $zero
/* 1C68 */ addu   $t8, $s7, $t7
/* 1C6C */ sb     $s6, 0x0($t8)
/* 1C70 */ lw     $a0, 0x1C($a2)
/* 1C74 */ addiu  $t9, $t9, %lo(curvesFindIndex)
/* 1C78 */ sw     $t0, 0x70($sp)
/* 1C7C */ jalr   $t9
/* 1C80 */ sw     $a2, 0x6C($sp)
/* 1C84 */ lw     $t9, 0x728($sp)
/* 1C88 */ lwc1   $f4, 0x8($v0)
/* 1C8C */ lwc1   $f8, 0xC($v0)
/* 1C90 */ lwc1   $f6, 0x8($t9)
/* 1C94 */ lwc1   $f10, 0xC($t9)
/* 1C98 */ lwc1   $f16, 0x10($v0)
/* 1C9C */ sub.s  $f0, $f4, $f6
/* 1CA0 */ lwc1   $f18, 0x10($t9)
/* 1CA4 */ lw     $t4, 0x6F4($sp)
/* 1CA8 */ sub.s  $f2, $f8, $f10
/* 1CAC */ mul.s  $f4, $f0, $f0
/* 1CB0 */ lw     $gp, 0x3C($sp)
/* 1CB4 */ sub.s  $f12, $f16, $f18
/* 1CB8 */ mul.s  $f6, $f2, $f2
/* 1CBC */ sw     $t4, 0x11C($sp)
/* 1CC0 */ addu   $t5, $s7, $t4
/* 1CC4 */ mul.s  $f10, $f12, $f12
/* 1CC8 */ add.s  $f8, $f4, $f6
/* 1CCC */ add.s  $f16, $f8, $f10
/* 1CD0 */ swc1   $f16, 0x7C($sp)
/* 1CD4 */ sb     $s6, 0x0($t5)
.L1CD8:
/* 1CD8 */ blezl  $s0, .L1F30
/* 1CDC */ sw     $s6, 0x70C($sp)
/* 1CE0 */ addiu  $s0, $s0, -0x1
/* 1CE4 */ sll    $v0, $s0, 2
/* 1CE8 */ addu   $t6, $s5, $v0
/* 1CEC */ lw     $t7, 0x0($t6)
/* 1CF0 */ lw     $t4, GOT_bss($gp)
/* 1CF4 */ addu   $t6, $s1, $v0
/* 1CF8 */ sll    $t9, $t7, 3
/* 1CFC */ addiu  $t4, $t4, %lo(bss_8)
/* 1D00 */ addu   $t5, $t9, $t4
/* 1D04 */ sw     $t7, 0x6F4($sp)
/* 1D08 */ lw     $s4, 0x4($t5)
/* 1D0C */ lw     $t7, 0x72C($sp)
/* 1D10 */ lwc1   $f20, 0x0($t6)
/* 1D14 */ lb     $t8, 0x19($s4)
/* 1D18 */ lw     $t9, 0x730($sp)
/* 1D1C */ addiu  $at, $zero, -0x1
/* 1D20 */ bne    $t7, $t8, .L1D78
/* 1D24 */ or     $s2, $zero, $zero
/* 1D28 */ beql   $t9, $at, .L1D40
/* 1D2C */ lw     $v0, 0x720($sp)
/* 1D30 */ lb     $t4, 0x18($s4)
/* 1D34 */ bnel   $t9, $t4, .L1D7C
/* 1D38 */ or     $s3, $s4, $zero
/* 1D3C */ lw     $v0, 0x720($sp)
.L1D40:
/* 1D40 */ addiu  $t6, $sp, 0x6D8
/* 1D44 */ sw     $s6, 0x70C($sp)
/* 1D48 */ sll    $t5, $v0, 2
/* 1D4C */ addu   $t7, $t5, $t6
/* 1D50 */ swc1   $f20, 0x0($t7)
/* 1D54 */ lw     $t8, 0x6C($sp)
/* 1D58 */ addiu  $t4, $sp, 0x6F8
/* 1D5C */ addu   $t5, $t5, $t4
/* 1D60 */ lw     $t9, 0x1C($t8)
/* 1D64 */ sw     $t9, 0x0($t5)
/* 1D68 */ lw     $t6, 0x720($sp)
/* 1D6C */ addiu  $t7, $t6, 0x1
/* 1D70 */ b      .L1F30
/* 1D74 */ sw     $t7, 0x720($sp)
.L1D78:
/* 1D78 */ or     $s3, $s4, $zero
.L1D7C:
/* 1D7C */ lw     $a0, 0x1C($s3)
/* 1D80 */ bltzl  $a0, .L1F18
/* 1D84 */ addiu  $s2, $s2, 0x4
/* 1D88 */ lw     $t9, GOT_text($gp)
/* 1D8C */ or     $a1, $fp, $zero
/* 1D90 */ addiu  $t9, $t9, %lo(curvesFindIndex)
/* 1D94 */ jalr   $t9
/* 1D98 */ nop
/* 1D9C */ beqz   $v0, .L1F14
/* 1DA0 */ lw     $gp, 0x3C($sp)
/* 1DA4 */ lw     $t8, 0x6F4($sp)
/* 1DA8 */ slti   $at, $s0, 0x28
/* 1DAC */ addu   $t2, $s7, $t8
/* 1DB0 */ lb     $t4, 0x0($t2)
/* 1DB4 */ bnel   $t4, $zero, .L1F18
/* 1DB8 */ addiu  $s2, $s2, 0x4
/* 1DBC */ beqz   $at, .L1F14
/* 1DC0 */ or     $a0, $s0, $zero
/* 1DC4 */ lwc1   $f18, 0x8($s4)
/* 1DC8 */ lwc1   $f4, 0x8($v0)
/* 1DCC */ lwc1   $f6, 0xC($s4)
/* 1DD0 */ lwc1   $f8, 0xC($v0)
/* 1DD4 */ sub.s  $f0, $f18, $f4
/* 1DD8 */ lwc1   $f10, 0x10($s4)
/* 1DDC */ lwc1   $f16, 0x10($v0)
/* 1DE0 */ sub.s  $f2, $f6, $f8
/* 1DE4 */ mul.s  $f18, $f0, $f0
/* 1DE8 */ or     $a2, $zero, $zero
/* 1DEC */ sub.s  $f12, $f10, $f16
/* 1DF0 */ mul.s  $f6, $f2, $f2
/* 1DF4 */ lwc1   $f16, 0x7C($sp)
/* 1DF8 */ mul.s  $f10, $f12, $f12
/* 1DFC */ add.s  $f4, $f18, $f20
/* 1E00 */ add.s  $f8, $f4, $f6
/* 1E04 */ blez   $s0, .L1E44
/* 1E08 */ add.s  $f14, $f8, $f10
/* 1E0C */ c.lt.s $f14, $f16
/* 1E10 */ nop
/* 1E14 */ bc1fl  .L1E48
/* 1E18 */ sll    $t1, $a2, 2
/* 1E1C */ addiu  $a2, $a2, 0x1
.L1E20:
/* 1E20 */ slt    $at, $a2, $s0
/* 1E24 */ beqz   $at, .L1E44
/* 1E28 */ sll    $t9, $a2, 2
/* 1E2C */ addu   $t5, $s1, $t9
/* 1E30 */ lwc1   $f18, 0x0($t5)
/* 1E34 */ c.lt.s $f14, $f18
/* 1E38 */ nop
/* 1E3C */ bc1tl  .L1E20
/* 1E40 */ addiu  $a2, $a2, 0x1
.L1E44:
/* 1E44 */ sll    $t1, $a2, 2
.L1E48:
/* 1E48 */ slt    $at, $a2, $s0
/* 1E4C */ beqz   $at, .L1EFC
/* 1E50 */ addu   $t3, $s1, $t1
/* 1E54 */ subu   $t0, $s0, $a2
/* 1E58 */ andi   $t6, $t0, 0x3
/* 1E5C */ negu   $t0, $t6
/* 1E60 */ beqz   $t0, .L1E98
/* 1E64 */ addu   $a1, $t0, $s0
/* 1E68 */ sll    $a3, $a0, 2
/* 1E6C */ addu   $v1, $s5, $a3
/* 1E70 */ addu   $v0, $s1, $a3
.L1E74:
/* 1E74 */ lw     $t7, -0x4($v1)
/* 1E78 */ lwc1   $f4, -0x4($v0)
/* 1E7C */ addiu  $a0, $a0, -0x1
/* 1E80 */ addiu  $v1, $v1, -0x4
/* 1E84 */ addiu  $v0, $v0, -0x4
/* 1E88 */ sw     $t7, 0x4($v1)
/* 1E8C */ bne    $a1, $a0, .L1E74
/* 1E90 */ swc1   $f4, 0x4($v0)
/* 1E94 */ beq    $a2, $a0, .L1EFC
.L1E98:
/* 1E98 */ sll    $a3, $a0, 2
/* 1E9C */ sll    $t8, $a2, 2
/* 1EA0 */ addiu  $t4, $sp, 0x7C
/* 1EA4 */ addu   $a1, $t8, $t4
/* 1EA8 */ addu   $v1, $s5, $a3
/* 1EAC */ addu   $v0, $s1, $a3
.L1EB0:
/* 1EB0 */ lw     $t9, -0x4($v1)
/* 1EB4 */ lwc1   $f6, -0x4($v0)
/* 1EB8 */ lw     $t5, -0x8($v1)
/* 1EBC */ lwc1   $f8, -0x8($v0)
/* 1EC0 */ lw     $t6, -0xC($v1)
/* 1EC4 */ lwc1   $f10, -0xC($v0)
/* 1EC8 */ lw     $t7, -0x10($v1)
/* 1ECC */ lwc1   $f16, -0x10($v0)
/* 1ED0 */ addiu  $v0, $v0, -0x10
/* 1ED4 */ addiu  $v1, $v1, -0x10
/* 1ED8 */ sw     $t9, 0x10($v1)
/* 1EDC */ swc1   $f6, 0x10($v0)
/* 1EE0 */ sw     $t5, 0xC($v1)
/* 1EE4 */ swc1   $f8, 0xC($v0)
/* 1EE8 */ sw     $t6, 0x8($v1)
/* 1EEC */ swc1   $f10, 0x8($v0)
/* 1EF0 */ sw     $t7, 0x4($v1)
/* 1EF4 */ bne    $a1, $v0, .L1EB0
/* 1EF8 */ swc1   $f16, 0x4($v0)
.L1EFC:
/* 1EFC */ swc1   $f14, 0x0($t3)
/* 1F00 */ lw     $t8, 0x6F4($sp)
/* 1F04 */ addu   $t4, $s5, $t1
/* 1F08 */ addiu  $s0, $s0, 0x1
/* 1F0C */ sw     $t8, 0x0($t4)
/* 1F10 */ sb     $s6, 0x0($t2)
.L1F14:
/* 1F14 */ addiu  $s2, $s2, 0x4
.L1F18:
/* 1F18 */ addiu  $at, $zero, 0x10
/* 1F1C */ bne    $s2, $at, .L1D7C
/* 1F20 */ addiu  $s3, $s3, 0x4
/* 1F24 */ b      .L1F34
/* 1F28 */ lw     $t9, 0x70C($sp)
/* 1F2C */ sw     $s6, 0x70C($sp)
.L1F30:
/* 1F30 */ lw     $t9, 0x70C($sp)
.L1F34:
/* 1F34 */ beqz   $t9, .L1CD8
/* 1F38 */ nop
/* 1F3C */ lw     $t0, 0x70($sp)
/* 1F40 */ lw     $a2, 0x6C($sp)
.L1F44:
/* 1F44 */ addiu  $t0, $t0, 0x4
/* 1F48 */ slti   $at, $t0, 0x10
/* 1F4C */ bnez   $at, .L1C2C
/* 1F50 */ addiu  $a2, $a2, 0x4
/* 1F54 */ lw     $t5, 0x720($sp)
/* 1F58 */ lw     $t6, 0x720($sp)
/* 1F5C */ bnez   $t5, .L1F6C
/* 1F60 */ nop
/* 1F64 */ b      .L2158
/* 1F68 */ addiu  $v0, $zero, -0x1
.L1F6C:
/* 1F6C */ bne    $t6, $s6, .L1F88
/* 1F70 */ lw     $t7, 0x728($sp)
/* 1F74 */ lw     $t8, 0x14($t7)
/* 1F78 */ lw     $t4, 0x734($sp)
/* 1F7C */ sw     $t8, 0x0($t4)
/* 1F80 */ b      .L2158
/* 1F84 */ lw     $v0, 0x6F8($sp)
.L1F88:
/* 1F88 */ lw     $t9, 0x720($sp)
/* 1F8C */ or     $a3, $zero, $zero
/* 1F90 */ addiu  $v0, $zero, -0x1
/* 1F94 */ slti   $at, $t9, 0x2
/* 1F98 */ bnez   $at, .L2158
/* 1F9C */ nop
/* 1FA0 */ blez   $t9, .L2024
/* 1FA4 */ or     $a2, $zero, $zero
/* 1FA8 */ or     $a0, $zero, $zero
/* 1FAC */ addiu  $v0, $sp, 0x6F8
/* 1FB0 */ lw     $t0, 0x734($sp)
/* 1FB4 */ or     $v1, $t9, $zero
.L1FB8:
/* 1FB8 */ lw     $t5, 0x0($v0)
/* 1FBC */ lw     $t6, 0x0($t0)
/* 1FC0 */ addiu  $a1, $v1, -0x1
/* 1FC4 */ slt    $at, $a3, $a1
/* 1FC8 */ bnel   $t5, $t6, .L200C
/* 1FCC */ addiu  $a3, $a3, 0x1
/* 1FD0 */ beqz   $at, .L2004
/* 1FD4 */ addiu  $t7, $sp, 0x6D8
/* 1FD8 */ addu   $v1, $a0, $t7
.L1FDC:
/* 1FDC */ lw     $t8, 0x4($v0)
/* 1FE0 */ lwc1   $f18, 0x4($v1)
/* 1FE4 */ addiu  $a3, $a3, 0x1
/* 1FE8 */ slt    $at, $a3, $a1
/* 1FEC */ addiu  $a0, $a0, 0x4
/* 1FF0 */ addiu  $v0, $v0, 0x4
/* 1FF4 */ addiu  $v1, $v1, 0x4
/* 1FF8 */ sw     $t8, -0x4($v0)
/* 1FFC */ bnez   $at, .L1FDC
/* 2000 */ swc1   $f18, -0x4($v1)
.L2004:
/* 2004 */ or     $v1, $a1, $zero
/* 2008 */ addiu  $a3, $a3, 0x1
.L200C:
/* 200C */ slt    $at, $a3, $v1
/* 2010 */ addiu  $a0, $a0, 0x4
/* 2014 */ bnez   $at, .L1FB8
/* 2018 */ addiu  $v0, $v0, 0x4
/* 201C */ or     $a3, $zero, $zero
/* 2020 */ sw     $v1, 0x720($sp)
.L2024:
/* 2024 */ lw     $t4, 0x728($sp)
/* 2028 */ lw     $t0, 0x734($sp)
/* 202C */ lw     $t9, 0x14($t4)
/* 2030 */ sw     $t9, 0x0($t0)
/* 2034 */ lw     $t5, 0x720($sp)
/* 2038 */ blez   $t5, .L2144
/* 203C */ andi   $a0, $t5, 0x3
/* 2040 */ beqz   $a0, .L2090
/* 2044 */ or     $v0, $a0, $zero
/* 2048 */ sll    $t6, $a3, 2
/* 204C */ addiu  $t7, $sp, 0x6D8
/* 2050 */ addu   $v1, $t6, $t7
.L2054:
/* 2054 */ sll    $t8, $a2, 2
/* 2058 */ addiu  $t4, $sp, 0x6D8
/* 205C */ addu   $t9, $t8, $t4
/* 2060 */ lwc1   $f6, 0x0($t9)
/* 2064 */ lwc1   $f4, 0x0($v1)
/* 2068 */ c.lt.s $f4, $f6
/* 206C */ nop
/* 2070 */ bc1fl  .L2080
/* 2074 */ addiu  $a3, $a3, 0x1
/* 2078 */ or     $a2, $a3, $zero
/* 207C */ addiu  $a3, $a3, 0x1
.L2080:
/* 2080 */ bne    $v0, $a3, .L2054
/* 2084 */ addiu  $v1, $v1, 0x4
/* 2088 */ lw     $t5, 0x720($sp)
/* 208C */ beq    $a3, $t5, .L2144
.L2090:
/* 2090 */ sll    $t6, $a3, 2
/* 2094 */ addiu  $t7, $sp, 0x6D8
/* 2098 */ addu   $v1, $t6, $t7
.L209C:
/* 209C */ sll    $t8, $a2, 2
/* 20A0 */ addiu  $t4, $sp, 0x6D8
/* 20A4 */ addu   $t9, $t8, $t4
/* 20A8 */ lwc1   $f0, 0x0($t9)
/* 20AC */ lwc1   $f8, 0x0($v1)
/* 20B0 */ sll    $t5, $a3, 2
/* 20B4 */ addu   $t6, $t5, $t4
/* 20B8 */ c.lt.s $f8, $f0
/* 20BC */ addiu  $t4, $sp, 0x6D8
/* 20C0 */ addiu  $t8, $sp, 0x6D8
/* 20C4 */ bc1fl  .L20D8
/* 20C8 */ lwc1   $f10, 0x4($v1)
/* 20CC */ or     $a2, $a3, $zero
/* 20D0 */ lwc1   $f0, 0x0($t6)
/* 20D4 */ lwc1   $f10, 0x4($v1)
.L20D8:
/* 20D8 */ c.lt.s $f10, $f0
/* 20DC */ nop
/* 20E0 */ bc1fl  .L20FC
/* 20E4 */ lwc1   $f16, 0x8($v1)
/* 20E8 */ addiu  $a2, $a3, 0x1
/* 20EC */ sll    $t7, $a2, 2
/* 20F0 */ addu   $t9, $t7, $t8
/* 20F4 */ lwc1   $f0, 0x0($t9)
/* 20F8 */ lwc1   $f16, 0x8($v1)
.L20FC:
/* 20FC */ lw     $t7, 0x720($sp)
/* 2100 */ c.lt.s $f16, $f0
/* 2104 */ nop
/* 2108 */ bc1fl  .L2124
/* 210C */ lwc1   $f18, 0xC($v1)
/* 2110 */ addiu  $a2, $a3, 0x2
/* 2114 */ sll    $t5, $a2, 2
/* 2118 */ addu   $t6, $t5, $t4
/* 211C */ lwc1   $f0, 0x0($t6)
/* 2120 */ lwc1   $f18, 0xC($v1)
.L2124:
/* 2124 */ c.lt.s $f18, $f0
/* 2128 */ nop
/* 212C */ bc1fl  .L213C
/* 2130 */ addiu  $a3, $a3, 0x4
/* 2134 */ addiu  $a2, $a3, 0x3
/* 2138 */ addiu  $a3, $a3, 0x4
.L213C:
/* 213C */ bne    $a3, $t7, .L209C
/* 2140 */ addiu  $v1, $v1, 0x10
.L2144:
/* 2144 */ sll    $t8, $a2, 2
/* 2148 */ addiu  $t9, $sp, 0x6F8
/* 214C */ addu   $t5, $t8, $t9
/* 2150 */ b      .L2158
/* 2154 */ lw     $v0, 0x0($t5)
.L2158:
/* 2158 */ lw     $ra, 0x44($sp)
/* 215C */ ldc1   $f20, 0x10($sp)
/* 2160 */ lw     $s0, 0x1C($sp)
/* 2164 */ lw     $s1, 0x20($sp)
/* 2168 */ lw     $s2, 0x24($sp)
/* 216C */ lw     $s3, 0x28($sp)
/* 2170 */ lw     $s4, 0x2C($sp)
/* 2174 */ lw     $s5, 0x30($sp)
/* 2178 */ lw     $s6, 0x34($sp)
/* 217C */ lw     $s7, 0x38($sp)
/* 2180 */ lw     $fp, 0x40($sp)
/* 2184 */ jr     $ra
/* 2188 */ addiu  $sp, $sp, 0x728

# Number of the point of type 0x15 with a value.
# export 15
glabel curvesFindTag
/* 218C */ lui    $gp, 0x0
/* 2190 */ ori    $gp, $gp, 0x0
/* 2194 */ nop
/* 2198 */ or     $a2, $a0, $zero
/* 219C */ lw     $v1, GOT_bss($gp)
/* 21A0 */ or     $v0, $zero, $zero
/* 21A4 */ lw     $v1, %lo(bss_28A8)($v1)
/* 21A8 */ blezl  $v1, .L21F4
/* 21AC */ addiu  $v0, $zero, -0x1
/* 21B0 */ lw     $a1, GOT_bss($gp)
/* 21B4 */ addiu  $a3, $zero, 0x15
/* 21B8 */ addiu  $a1, $a1, %lo(bss_8)
.L21BC:
/* 21BC */ lw     $a0, 0x4($a1)
/* 21C0 */ addiu  $v0, $v0, 0x1
/* 21C4 */ slt    $at, $v0, $v1
/* 21C8 */ lb     $t6, 0x19($a0)
/* 21CC */ bne    $a3, $t6, .L21E8
/* 21D0 */ nop
/* 21D4 */ lh     $t7, 0x34($a0)
/* 21D8 */ bne    $a2, $t7, .L21E8
/* 21DC */ nop
/* 21E0 */ jr     $ra
/* 21E4 */ lw     $v0, 0x14($a0)
.L21E8:
/* 21E8 */ bnez   $at, .L21BC
/* 21EC */ addiu  $a1, $a1, 0x8
/* 21F0 */ addiu  $v0, $zero, -0x1
.L21F4:
/* 21F4 */ jr     $ra
/* 21F8 */ nop

# The same with a type and one of the values 0x31-0x33.
# export 16
glabel curvesFindRouteToTag
/* 21FC */ lui    $gp, 0x0
/* 2200 */ ori    $gp, $gp, 0x0
/* 2204 */ nop
/* 2208 */ addiu  $sp, $sp, -0x730
/* 220C */ sw     $ra, 0x44($sp)
/* 2210 */ sw     $fp, 0x40($sp)
/* 2214 */ sw     $gp, 0x3C($sp)
/* 2218 */ sw     $s7, 0x38($sp)
/* 221C */ sw     $s6, 0x34($sp)
/* 2220 */ sw     $s5, 0x30($sp)
/* 2224 */ sw     $s4, 0x2C($sp)
/* 2228 */ sw     $s3, 0x28($sp)
/* 222C */ sw     $s2, 0x24($sp)
/* 2230 */ sw     $s1, 0x20($sp)
/* 2234 */ sw     $s0, 0x1C($sp)
/* 2238 */ sdc1   $f20, 0x10($sp)
/* 223C */ sw     $a1, 0x734($sp)
/* 2240 */ sw     $a2, 0x738($sp)
/* 2244 */ sw     $a3, 0x73C($sp)
/* 2248 */ lw     $t9, GOT_text($gp)
/* 224C */ addiu  $a1, $sp, 0x6F8
/* 2250 */ addiu  $t9, $t9, %lo(curvesFindIndex)
/* 2254 */ jalr   $t9
/* 2258 */ nop
/* 225C */ lw     $gp, 0x3C($sp)
/* 2260 */ bnez   $v0, .L2270
/* 2264 */ sw     $v0, 0x6DC($sp)
/* 2268 */ b      .L2748
/* 226C */ addiu  $v0, $zero, -0x1
.L2270:
/* 2270 */ sw     $zero, 0x728($sp)
/* 2274 */ or     $a3, $zero, $zero
/* 2278 */ lw     $a2, 0x6DC($sp)
/* 227C */ addiu  $fp, $sp, 0x6FC
/* 2280 */ addiu  $s7, $zero, 0x1
/* 2284 */ addiu  $s6, $sp, 0x1C0
/* 2288 */ addiu  $s5, $sp, 0x120
/* 228C */ addiu  $s1, $sp, 0x80
.L2290:
/* 2290 */ lw     $t6, 0x1C($a2)
/* 2294 */ addiu  $v0, $sp, 0x1C0
/* 2298 */ addiu  $s0, $zero, 0x1
/* 229C */ bltz   $t6, .L25E4
/* 22A0 */ addiu  $v1, $sp, 0x6D4
/* 22A4 */ sw     $zero, 0x714($sp)
.L22A8:
/* 22A8 */ addiu  $v0, $v0, 0x4
/* 22AC */ sb     $zero, -0x4($v0)
/* 22B0 */ sb     $zero, -0x3($v0)
/* 22B4 */ sb     $zero, -0x2($v0)
/* 22B8 */ bne    $v0, $v1, .L22A8
/* 22BC */ sb     $zero, -0x1($v0)
/* 22C0 */ lw     $t7, 0x6F8($sp)
/* 22C4 */ lw     $t9, GOT_text($gp)
/* 22C8 */ or     $a1, $fp, $zero
/* 22CC */ addu   $t8, $s6, $t7
/* 22D0 */ sb     $s7, 0x0($t8)
/* 22D4 */ lw     $a0, 0x1C($a2)
/* 22D8 */ addiu  $t9, $t9, %lo(curvesFindIndex)
/* 22DC */ sw     $a3, 0x72C($sp)
/* 22E0 */ jalr   $t9
/* 22E4 */ sw     $a2, 0x70($sp)
/* 22E8 */ lw     $t9, 0x6DC($sp)
/* 22EC */ lwc1   $f4, 0x8($v0)
/* 22F0 */ lwc1   $f8, 0xC($v0)
/* 22F4 */ lwc1   $f6, 0x8($t9)
/* 22F8 */ lwc1   $f10, 0xC($t9)
/* 22FC */ lwc1   $f16, 0x10($v0)
/* 2300 */ sub.s  $f0, $f4, $f6
/* 2304 */ lwc1   $f18, 0x10($t9)
/* 2308 */ lw     $t4, 0x6FC($sp)
/* 230C */ sub.s  $f2, $f8, $f10
/* 2310 */ mul.s  $f4, $f0, $f0
/* 2314 */ lw     $gp, 0x3C($sp)
/* 2318 */ sub.s  $f12, $f16, $f18
/* 231C */ mul.s  $f6, $f2, $f2
/* 2320 */ sw     $t4, 0x120($sp)
/* 2324 */ addu   $t5, $s6, $t4
/* 2328 */ mul.s  $f10, $f12, $f12
/* 232C */ add.s  $f8, $f4, $f6
/* 2330 */ add.s  $f16, $f8, $f10
/* 2334 */ swc1   $f16, 0x80($sp)
/* 2338 */ sb     $s7, 0x0($t5)
/* 233C */ lw     $v1, 0x738($sp)
.L2340:
/* 2340 */ blezl  $s0, .L25D0
/* 2344 */ sw     $s7, 0x714($sp)
/* 2348 */ addiu  $s0, $s0, -0x1
/* 234C */ sll    $v0, $s0, 2
/* 2350 */ addu   $t6, $s5, $v0
/* 2354 */ lw     $t7, 0x0($t6)
/* 2358 */ lw     $t4, GOT_bss($gp)
/* 235C */ lw     $a0, 0x734($sp)
/* 2360 */ sll    $t9, $t7, 3
/* 2364 */ addiu  $t4, $t4, %lo(bss_8)
/* 2368 */ addu   $t5, $t9, $t4
/* 236C */ sw     $t7, 0x6FC($sp)
/* 2370 */ lw     $s4, 0x4($t5)
/* 2374 */ addu   $t6, $s1, $v0
/* 2378 */ lwc1   $f20, 0x0($t6)
/* 237C */ lb     $t7, 0x19($s4)
/* 2380 */ addiu  $at, $zero, -0x1
/* 2384 */ beql   $a0, $t7, .L2398
/* 2388 */ lbu    $t8, 0x31($s4)
/* 238C */ bnel   $a0, $at, .L2418
/* 2390 */ or     $s2, $zero, $zero
/* 2394 */ lbu    $t8, 0x31($s4)
.L2398:
/* 2398 */ beql   $v1, $t8, .L23BC
/* 239C */ lw     $v0, 0x728($sp)
/* 23A0 */ lbu    $t9, 0x32($s4)
/* 23A4 */ beql   $v1, $t9, .L23BC
/* 23A8 */ lw     $v0, 0x728($sp)
/* 23AC */ lbu    $t4, 0x33($s4)
/* 23B0 */ bnel   $v1, $t4, .L2418
/* 23B4 */ or     $s2, $zero, $zero
/* 23B8 */ lw     $v0, 0x728($sp)
.L23BC:
/* 23BC */ addiu  $t6, $sp, 0x6E0
/* 23C0 */ sw     $s7, 0x714($sp)
/* 23C4 */ sll    $t5, $v0, 2
/* 23C8 */ addu   $t7, $t5, $t6
/* 23CC */ swc1   $f20, 0x0($t7)
/* 23D0 */ lw     $t8, 0x728($sp)
/* 23D4 */ or     $v0, $t5, $zero
/* 23D8 */ slti   $at, $t8, 0x4
/* 23DC */ beql   $at, $zero, .L25D4
/* 23E0 */ lw     $t6, 0x714($sp)
/* 23E4 */ lw     $t9, 0x14($s4)
/* 23E8 */ addiu  $t4, $sp, 0x700
/* 23EC */ addu   $t5, $t5, $t4
/* 23F0 */ sw     $t9, 0x0($t5)
/* 23F4 */ lw     $t7, 0x728($sp)
/* 23F8 */ lw     $t6, 0x72C($sp)
/* 23FC */ addiu  $t8, $sp, 0x7C
/* 2400 */ addu   $t4, $t7, $t8
/* 2404 */ addiu  $t9, $t7, 0x1
/* 2408 */ sb     $t6, 0x0($t4)
/* 240C */ b      .L25D0
/* 2410 */ sw     $t9, 0x728($sp)
/* 2414 */ or     $s2, $zero, $zero
.L2418:
/* 2418 */ or     $s3, $s4, $zero
.L241C:
/* 241C */ lw     $a0, 0x1C($s3)
/* 2420 */ bltzl  $a0, .L25B8
/* 2424 */ addiu  $s2, $s2, 0x4
/* 2428 */ lw     $t9, GOT_text($gp)
/* 242C */ or     $a1, $fp, $zero
/* 2430 */ addiu  $t9, $t9, %lo(curvesFindIndex)
/* 2434 */ jalr   $t9
/* 2438 */ nop
/* 243C */ beqz   $v0, .L25B4
/* 2440 */ lw     $gp, 0x3C($sp)
/* 2444 */ lw     $t5, 0x6FC($sp)
/* 2448 */ slti   $at, $s0, 0x28
/* 244C */ addu   $t2, $s6, $t5
/* 2450 */ lb     $t8, 0x0($t2)
/* 2454 */ bnel   $t8, $zero, .L25B8
/* 2458 */ addiu  $s2, $s2, 0x4
/* 245C */ beqz   $at, .L25B4
/* 2460 */ or     $a0, $s0, $zero
/* 2464 */ lwc1   $f18, 0x8($s4)
/* 2468 */ lwc1   $f4, 0x8($v0)
/* 246C */ lwc1   $f6, 0xC($s4)
/* 2470 */ lwc1   $f8, 0xC($v0)
/* 2474 */ sub.s  $f0, $f18, $f4
/* 2478 */ lwc1   $f10, 0x10($s4)
/* 247C */ lwc1   $f16, 0x10($v0)
/* 2480 */ sub.s  $f2, $f6, $f8
/* 2484 */ mul.s  $f18, $f0, $f0
/* 2488 */ or     $a2, $zero, $zero
/* 248C */ sub.s  $f12, $f10, $f16
/* 2490 */ mul.s  $f6, $f2, $f2
/* 2494 */ lwc1   $f16, 0x80($sp)
/* 2498 */ mul.s  $f10, $f12, $f12
/* 249C */ add.s  $f4, $f18, $f20
/* 24A0 */ add.s  $f8, $f4, $f6
/* 24A4 */ blez   $s0, .L24E4
/* 24A8 */ add.s  $f14, $f8, $f10
/* 24AC */ c.lt.s $f14, $f16
/* 24B0 */ nop
/* 24B4 */ bc1fl  .L24E8
/* 24B8 */ sll    $t1, $a2, 2
/* 24BC */ addiu  $a2, $a2, 0x1
.L24C0:
/* 24C0 */ slt    $at, $a2, $s0
/* 24C4 */ beqz   $at, .L24E4
/* 24C8 */ sll    $t6, $a2, 2
/* 24CC */ addu   $t4, $s1, $t6
/* 24D0 */ lwc1   $f18, 0x0($t4)
/* 24D4 */ c.lt.s $f14, $f18
/* 24D8 */ nop
/* 24DC */ bc1tl  .L24C0
/* 24E0 */ addiu  $a2, $a2, 0x1
.L24E4:
/* 24E4 */ sll    $t1, $a2, 2
.L24E8:
/* 24E8 */ slt    $at, $a2, $s0
/* 24EC */ beqz   $at, .L259C
/* 24F0 */ addu   $t3, $s1, $t1
/* 24F4 */ subu   $t0, $s0, $a2
/* 24F8 */ andi   $t7, $t0, 0x3
/* 24FC */ negu   $t0, $t7
/* 2500 */ beqz   $t0, .L2538
/* 2504 */ addu   $a1, $t0, $s0
/* 2508 */ sll    $a3, $a0, 2
/* 250C */ addu   $v1, $s5, $a3
/* 2510 */ addu   $v0, $s1, $a3
.L2514:
/* 2514 */ lw     $t9, -0x4($v1)
/* 2518 */ lwc1   $f4, -0x4($v0)
/* 251C */ addiu  $a0, $a0, -0x1
/* 2520 */ addiu  $v1, $v1, -0x4
/* 2524 */ addiu  $v0, $v0, -0x4
/* 2528 */ sw     $t9, 0x4($v1)
/* 252C */ bne    $a1, $a0, .L2514
/* 2530 */ swc1   $f4, 0x4($v0)
/* 2534 */ beq    $a2, $a0, .L259C
.L2538:
/* 2538 */ sll    $a3, $a0, 2
/* 253C */ sll    $t5, $a2, 2
/* 2540 */ addiu  $t8, $sp, 0x80
/* 2544 */ addu   $a1, $t5, $t8
/* 2548 */ addu   $v1, $s5, $a3
/* 254C */ addu   $v0, $s1, $a3
.L2550:
/* 2550 */ lw     $t6, -0x4($v1)
/* 2554 */ lwc1   $f6, -0x4($v0)
/* 2558 */ lw     $t4, -0x8($v1)
/* 255C */ lwc1   $f8, -0x8($v0)
/* 2560 */ lw     $t7, -0xC($v1)
/* 2564 */ lwc1   $f10, -0xC($v0)
/* 2568 */ lw     $t9, -0x10($v1)
/* 256C */ lwc1   $f16, -0x10($v0)
/* 2570 */ addiu  $v0, $v0, -0x10
/* 2574 */ addiu  $v1, $v1, -0x10
/* 2578 */ sw     $t6, 0x10($v1)
/* 257C */ swc1   $f6, 0x10($v0)
/* 2580 */ sw     $t4, 0xC($v1)
/* 2584 */ swc1   $f8, 0xC($v0)
/* 2588 */ sw     $t7, 0x8($v1)
/* 258C */ swc1   $f10, 0x8($v0)
/* 2590 */ sw     $t9, 0x4($v1)
/* 2594 */ bne    $a1, $v0, .L2550
/* 2598 */ swc1   $f16, 0x4($v0)
.L259C:
/* 259C */ swc1   $f14, 0x0($t3)
/* 25A0 */ lw     $t5, 0x6FC($sp)
/* 25A4 */ addu   $t8, $s5, $t1
/* 25A8 */ addiu  $s0, $s0, 0x1
/* 25AC */ sw     $t5, 0x0($t8)
/* 25B0 */ sb     $s7, 0x0($t2)
.L25B4:
/* 25B4 */ addiu  $s2, $s2, 0x4
.L25B8:
/* 25B8 */ addiu  $at, $zero, 0x10
/* 25BC */ bne    $s2, $at, .L241C
/* 25C0 */ addiu  $s3, $s3, 0x4
/* 25C4 */ b      .L25D0
/* 25C8 */ lw     $v1, 0x738($sp)
/* 25CC */ sw     $s7, 0x714($sp)
.L25D0:
/* 25D0 */ lw     $t6, 0x714($sp)
.L25D4:
/* 25D4 */ beqz   $t6, .L2340
/* 25D8 */ nop
/* 25DC */ lw     $a3, 0x72C($sp)
/* 25E0 */ lw     $a2, 0x70($sp)
.L25E4:
/* 25E4 */ addiu  $a3, $a3, 0x1
/* 25E8 */ slti   $at, $a3, 0x4
/* 25EC */ bnez   $at, .L2290
/* 25F0 */ addiu  $a2, $a2, 0x4
/* 25F4 */ lw     $t4, 0x728($sp)
/* 25F8 */ or     $a2, $zero, $zero
/* 25FC */ addiu  $v0, $zero, -0x1
/* 2600 */ slt    $t7, $zero, $t4
/* 2604 */ beqz   $t7, .L2748
/* 2608 */ nop
/* 260C */ beqz   $t7, .L271C
/* 2610 */ or     $v1, $zero, $zero
/* 2614 */ andi   $a1, $t4, 0x3
/* 2618 */ beqz   $a1, .L2668
/* 261C */ or     $a0, $a1, $zero
/* 2620 */ sll    $t9, $zero, 2
/* 2624 */ addiu  $t5, $sp, 0x6E0
/* 2628 */ addu   $v0, $t9, $t5
.L262C:
/* 262C */ sll    $t8, $a2, 2
/* 2630 */ addiu  $t6, $sp, 0x6E0
/* 2634 */ addu   $t7, $t8, $t6
/* 2638 */ lwc1   $f4, 0x0($t7)
/* 263C */ lwc1   $f18, 0x0($v0)
/* 2640 */ c.lt.s $f18, $f4
/* 2644 */ nop
/* 2648 */ bc1fl  .L2658
/* 264C */ addiu  $v1, $v1, 0x1
/* 2650 */ or     $a2, $v1, $zero
/* 2654 */ addiu  $v1, $v1, 0x1
.L2658:
/* 2658 */ bne    $a0, $v1, .L262C
/* 265C */ addiu  $v0, $v0, 0x4
/* 2660 */ lw     $t4, 0x728($sp)
/* 2664 */ beq    $v1, $t4, .L271C
.L2668:
/* 2668 */ sll    $t9, $v1, 2
/* 266C */ addiu  $t5, $sp, 0x6E0
/* 2670 */ addu   $v0, $t9, $t5
.L2674:
/* 2674 */ sll    $t8, $a2, 2
/* 2678 */ addiu  $t6, $sp, 0x6E0
/* 267C */ addu   $t7, $t8, $t6
/* 2680 */ lwc1   $f0, 0x0($t7)
/* 2684 */ lwc1   $f6, 0x0($v0)
/* 2688 */ sll    $t4, $v1, 2
/* 268C */ addu   $t9, $t4, $t6
/* 2690 */ c.lt.s $f6, $f0
/* 2694 */ addiu  $t6, $sp, 0x6E0
/* 2698 */ addiu  $t8, $sp, 0x6E0
/* 269C */ bc1fl  .L26B0
/* 26A0 */ lwc1   $f8, 0x4($v0)
/* 26A4 */ or     $a2, $v1, $zero
/* 26A8 */ lwc1   $f0, 0x0($t9)
/* 26AC */ lwc1   $f8, 0x4($v0)
.L26B0:
/* 26B0 */ c.lt.s $f8, $f0
/* 26B4 */ nop
/* 26B8 */ bc1fl  .L26D4
/* 26BC */ lwc1   $f10, 0x8($v0)
/* 26C0 */ addiu  $a2, $v1, 0x1
/* 26C4 */ sll    $t5, $a2, 2
/* 26C8 */ addu   $t7, $t5, $t8
/* 26CC */ lwc1   $f0, 0x0($t7)
/* 26D0 */ lwc1   $f10, 0x8($v0)
.L26D4:
/* 26D4 */ lw     $t5, 0x728($sp)
/* 26D8 */ c.lt.s $f10, $f0
/* 26DC */ nop
/* 26E0 */ bc1fl  .L26FC
/* 26E4 */ lwc1   $f16, 0xC($v0)
/* 26E8 */ addiu  $a2, $v1, 0x2
/* 26EC */ sll    $t4, $a2, 2
/* 26F0 */ addu   $t9, $t4, $t6
/* 26F4 */ lwc1   $f0, 0x0($t9)
/* 26F8 */ lwc1   $f16, 0xC($v0)
.L26FC:
/* 26FC */ c.lt.s $f16, $f0
/* 2700 */ nop
/* 2704 */ bc1fl  .L2714
/* 2708 */ addiu  $v1, $v1, 0x4
/* 270C */ addiu  $a2, $v1, 0x3
/* 2710 */ addiu  $v1, $v1, 0x4
.L2714:
/* 2714 */ bne    $v1, $t5, .L2674
/* 2718 */ addiu  $v0, $v0, 0x10
.L271C:
/* 271C */ lw     $v0, 0x73C($sp)
/* 2720 */ sll    $t1, $a2, 2
/* 2724 */ addiu  $t6, $sp, 0x700
/* 2728 */ beqz   $v0, .L2740
/* 272C */ addu   $t9, $t1, $t6
/* 2730 */ addiu  $t8, $sp, 0x7C
/* 2734 */ addu   $t7, $a2, $t8
/* 2738 */ lb     $t4, 0x0($t7)
/* 273C */ sw     $t4, 0x0($v0)
.L2740:
/* 2740 */ b      .L2748
/* 2744 */ lw     $v0, 0x0($t9)
.L2748:
/* 2748 */ lw     $ra, 0x44($sp)
/* 274C */ ldc1   $f20, 0x10($sp)
/* 2750 */ lw     $s0, 0x1C($sp)
/* 2754 */ lw     $s1, 0x20($sp)
/* 2758 */ lw     $s2, 0x24($sp)
/* 275C */ lw     $s3, 0x28($sp)
/* 2760 */ lw     $s4, 0x2C($sp)
/* 2764 */ lw     $s5, 0x30($sp)
/* 2768 */ lw     $s6, 0x34($sp)
/* 276C */ lw     $s7, 0x38($sp)
/* 2770 */ lw     $fp, 0x40($sp)
/* 2774 */ jr     $ra
/* 2778 */ addiu  $sp, $sp, 0x730

# Point number of the nearest object of group 0x2E made from a point of type 0x16.
# export 17
glabel curvesFindNearestObject
/* 277C */ lui    $gp, 0x0
/* 2780 */ ori    $gp, $gp, 0x0
/* 2784 */ nop
/* 2788 */ addiu  $sp, $sp, -0xA0
/* 278C */ sdc1   $f28, 0x38($sp)
/* 2790 */ sw     $s3, 0x54($sp)
/* 2794 */ sdc1   $f26, 0x30($sp)
/* 2798 */ sdc1   $f24, 0x28($sp)
/* 279C */ mtc1   $a2, $f28
/* 27A0 */ mov.s  $f24, $f12
/* 27A4 */ mov.s  $f26, $f14
/* 27A8 */ or     $s3, $a3, $zero
/* 27AC */ sw     $ra, 0x64($sp)
/* 27B0 */ sw     $gp, 0x60($sp)
/* 27B4 */ sw     $s5, 0x5C($sp)
/* 27B8 */ sw     $s4, 0x58($sp)
/* 27BC */ sw     $s2, 0x50($sp)
/* 27C0 */ sw     $s1, 0x4C($sp)
/* 27C4 */ sw     $s0, 0x48($sp)
/* 27C8 */ sdc1   $f30, 0x40($sp)
/* 27CC */ sdc1   $f22, 0x20($sp)
/* 27D0 */ sdc1   $f20, 0x18($sp)
/* 27D4 */ lw     $t9, GOT_objGetList($gp)
/* 27D8 */ addiu  $a0, $sp, 0x90
/* 27DC */ addiu  $a1, $sp, 0x8C
/* 27E0 */ jalr   $t9
/* 27E4 */ nop
/* 27E8 */ lw     $t6, 0x8C($sp)
/* 27EC */ lui    $at, 0xBF80
/* 27F0 */ mtc1   $at, $f30
/* 27F4 */ mtc1   $zero, $f22
/* 27F8 */ lw     $gp, 0x60($sp)
/* 27FC */ or     $s1, $zero, $zero
/* 2800 */ blez   $t6, .L28D8
/* 2804 */ mov.s  $f20, $f30
/* 2808 */ or     $s2, $v0, $zero
/* 280C */ addiu  $s5, $zero, 0x16
/* 2810 */ addiu  $s4, $zero, 0x2E
/* 2814 */ lw     $v0, 0x0($s2)
.L2818:
/* 2818 */ lh     $t7, 0x44($v0)
/* 281C */ bnel   $s4, $t7, .L28C4
/* 2820 */ lw     $t1, 0x8C($sp)
/* 2824 */ lb     $t8, 0xAC($v0)
/* 2828 */ beql   $s3, $t8, .L28C4
/* 282C */ lw     $t1, 0x8C($sp)
/* 2830 */ lw     $s0, 0x4C($v0)
/* 2834 */ beql   $s0, $zero, .L28C4
/* 2838 */ lw     $t1, 0x8C($sp)
/* 283C */ lb     $t9, 0x19($s0)
/* 2840 */ bnel   $s5, $t9, .L28C4
/* 2844 */ lw     $t1, 0x8C($sp)
/* 2848 */ lwc1   $f4, 0x18($v0)
/* 284C */ lwc1   $f6, 0x1C($v0)
/* 2850 */ lwc1   $f8, 0x20($v0)
/* 2854 */ sub.s  $f0, $f4, $f24
/* 2858 */ lw     $t9, GOT_sqrtf($gp)
/* 285C */ sub.s  $f2, $f6, $f26
/* 2860 */ mul.s  $f10, $f0, $f0
/* 2864 */ sub.s  $f14, $f8, $f28
/* 2868 */ mul.s  $f16, $f2, $f2
/* 286C */ add.s  $f18, $f10, $f16
/* 2870 */ mul.s  $f4, $f14, $f14
/* 2874 */ jalr   $t9
/* 2878 */ add.s  $f12, $f18, $f4
/* 287C */ c.eq.s $f20, $f30
/* 2880 */ lw     $gp, 0x60($sp)
/* 2884 */ bc1tl  .L28A0
/* 2888 */ lw     $t0, 0x14($s0)
/* 288C */ c.lt.s $f0, $f22
/* 2890 */ nop
/* 2894 */ bc1fl  .L28C4
/* 2898 */ lw     $t1, 0x8C($sp)
/* 289C */ lw     $t0, 0x14($s0)
.L28A0:
/* 28A0 */ mov.s  $f22, $f0
/* 28A4 */ lui    $at, 0x4F80
/* 28A8 */ mtc1   $t0, $f6
/* 28AC */ bgez   $t0, .L28C0
/* 28B0 */ cvt.s.w $f20, $f6
/* 28B4 */ mtc1   $at, $f8
/* 28B8 */ nop
/* 28BC */ add.s  $f20, $f20, $f8
.L28C0:
/* 28C0 */ lw     $t1, 0x8C($sp)
.L28C4:
/* 28C4 */ addiu  $s1, $s1, 0x1
/* 28C8 */ addiu  $s2, $s2, 0x4
/* 28CC */ slt    $at, $s1, $t1
/* 28D0 */ bnel   $at, $zero, .L2818
/* 28D4 */ lw     $v0, 0x0($s2)
.L28D8:
/* 28D8 */ trunc.w.s $f10, $f20
/* 28DC */ ldc1   $f20, 0x18($sp)
/* 28E0 */ ldc1   $f22, 0x20($sp)
/* 28E4 */ ldc1   $f24, 0x28($sp)
/* 28E8 */ mfc1   $v0, $f10
/* 28EC */ ldc1   $f26, 0x30($sp)
/* 28F0 */ lw     $ra, 0x64($sp)
/* 28F4 */ ldc1   $f28, 0x38($sp)
/* 28F8 */ ldc1   $f30, 0x40($sp)
/* 28FC */ lw     $s0, 0x48($sp)
/* 2900 */ lw     $s1, 0x4C($sp)
/* 2904 */ lw     $s2, 0x50($sp)
/* 2908 */ lw     $s3, 0x54($sp)
/* 290C */ lw     $s4, 0x58($sp)
/* 2910 */ lw     $s5, 0x5C($sp)
/* 2914 */ jr     $ra
/* 2918 */ addiu  $sp, $sp, 0xA0

# Is a place inside a closed line? Counts the crossings.
# export 18
glabel curvesIsInsideLoop
/* 291C */ lui    $gp, 0x0
/* 2920 */ ori    $gp, $gp, 0x0
/* 2924 */ nop
/* 2928 */ addiu  $sp, $sp, -0x70
/* 292C */ sdc1   $f24, 0x28($sp)
/* 2930 */ sdc1   $f22, 0x20($sp)
/* 2934 */ sdc1   $f20, 0x18($sp)
/* 2938 */ sw     $s6, 0x54($sp)
/* 293C */ mtc1   $a1, $f20
/* 2940 */ mtc1   $a2, $f22
/* 2944 */ mtc1   $a3, $f24
/* 2948 */ or     $s6, $a0, $zero
/* 294C */ sw     $ra, 0x5C($sp)
/* 2950 */ sw     $gp, 0x58($sp)
/* 2954 */ sw     $s5, 0x50($sp)
/* 2958 */ sw     $s4, 0x4C($sp)
/* 295C */ sw     $s3, 0x48($sp)
/* 2960 */ sw     $s2, 0x44($sp)
/* 2964 */ sw     $s1, 0x40($sp)
/* 2968 */ sw     $s0, 0x3C($sp)
/* 296C */ sdc1   $f26, 0x30($sp)
/* 2970 */ lw     $t9, GOT_curvesFind($gp)
/* 2974 */ or     $a0, $s6, $zero
/* 2978 */ sw     $s6, 0x64($sp)
/* 297C */ jalr   $t9
/* 2980 */ nop
/* 2984 */ lw     $gp, 0x58($sp)
/* 2988 */ lw     $s4, 0x80($sp)
/* 298C */ lw     $a1, 0x64($sp)
/* 2990 */ lw     $at, GOT_ro($gp)
/* 2994 */ or     $s1, $v0, $zero
/* 2998 */ or     $s5, $zero, $zero
/* 299C */ lwc1   $f4, %lo(ro_D0)($at)
/* 29A0 */ lui    $at, 0x447A
/* 29A4 */ mtc1   $at, $f26
/* 29A8 */ addiu  $s2, $zero, -0x1
/* 29AC */ swc1   $f4, 0x0($s4)
/* 29B0 */ or     $s0, $s2, $zero
.L29B4:
/* 29B4 */ or     $v0, $zero, $zero
/* 29B8 */ lb     $v1, 0x1B($s1)
/* 29BC */ addiu  $t6, $zero, 0x1
.L29C0:
/* 29C0 */ sllv   $t7, $t6, $v0
/* 29C4 */ and    $t8, $v1, $t7
/* 29C8 */ bnel   $t8, $zero, .L29E0
/* 29CC */ addiu  $v0, $v0, 0x1
/* 29D0 */ sll    $t9, $v0, 2
/* 29D4 */ addu   $t0, $s1, $t9
/* 29D8 */ lw     $s0, 0x1C($t0)
/* 29DC */ addiu  $v0, $v0, 0x1
.L29E0:
/* 29E0 */ slti   $at, $v0, 0x4
/* 29E4 */ beqz   $at, .L29F4
/* 29E8 */ nop
/* 29EC */ beql   $s0, $s2, .L29C0
/* 29F0 */ addiu  $t6, $zero, 0x1
.L29F4:
/* 29F4 */ beq    $s0, $s2, .L2A9C
/* 29F8 */ nop
/* 29FC */ lw     $t9, GOT_curvesFind($gp)
/* 2A00 */ or     $a0, $s0, $zero
/* 2A04 */ jalr   $t9
/* 2A08 */ nop
/* 2A0C */ lw     $gp, 0x58($sp)
/* 2A10 */ mfc1   $a2, $f24
/* 2A14 */ or     $s3, $v0, $zero
/* 2A18 */ lw     $t9, GOT_text($gp)
/* 2A1C */ mov.s  $f12, $f20
/* 2A20 */ mov.s  $f14, $f22
/* 2A24 */ addiu  $t9, $t9, %lo(curvesCrossesRay)
/* 2A28 */ or     $a3, $s1, $zero
/* 2A2C */ sw     $v0, 0x10($sp)
/* 2A30 */ jalr   $t9
/* 2A34 */ swc1   $f26, 0x14($sp)
/* 2A38 */ beqz   $v0, .L2A94
/* 2A3C */ lw     $gp, 0x58($sp)
/* 2A40 */ lwc1   $f6, 0x8($s1)
/* 2A44 */ lwc1   $f8, 0xC($s1)
/* 2A48 */ lwc1   $f10, 0x10($s1)
/* 2A4C */ sub.s  $f0, $f6, $f20
/* 2A50 */ lw     $t9, GOT_sqrtf($gp)
/* 2A54 */ sub.s  $f2, $f8, $f22
/* 2A58 */ mul.s  $f16, $f0, $f0
/* 2A5C */ sub.s  $f14, $f10, $f24
/* 2A60 */ mul.s  $f18, $f2, $f2
/* 2A64 */ add.s  $f4, $f16, $f18
/* 2A68 */ mul.s  $f6, $f14, $f14
/* 2A6C */ jalr   $t9
/* 2A70 */ add.s  $f12, $f4, $f6
/* 2A74 */ lwc1   $f8, 0x0($s4)
/* 2A78 */ lw     $gp, 0x58($sp)
/* 2A7C */ addiu  $s5, $s5, 0x1
/* 2A80 */ c.lt.s $f0, $f8
/* 2A84 */ nop
/* 2A88 */ bc1f   .L2A94
/* 2A8C */ nop
/* 2A90 */ swc1   $f0, 0x0($s4)
.L2A94:
/* 2A94 */ or     $a1, $s0, $zero
/* 2A98 */ or     $s1, $s3, $zero
.L2A9C:
/* 2A9C */ beql   $a1, $s6, .L2AB0
/* 2AA0 */ andi   $v0, $s5, 0x1
/* 2AA4 */ bnel   $s0, $s2, .L29B4
/* 2AA8 */ or     $s0, $s2, $zero
/* 2AAC */ andi   $v0, $s5, 0x1
.L2AB0:
/* 2AB0 */ lw     $ra, 0x5C($sp)
/* 2AB4 */ ldc1   $f20, 0x18($sp)
/* 2AB8 */ ldc1   $f22, 0x20($sp)
/* 2ABC */ ldc1   $f24, 0x28($sp)
/* 2AC0 */ ldc1   $f26, 0x30($sp)
/* 2AC4 */ lw     $s0, 0x3C($sp)
/* 2AC8 */ lw     $s1, 0x40($sp)
/* 2ACC */ lw     $s2, 0x44($sp)
/* 2AD0 */ lw     $s3, 0x48($sp)
/* 2AD4 */ lw     $s4, 0x4C($sp)
/* 2AD8 */ lw     $s5, 0x50($sp)
/* 2ADC */ lw     $s6, 0x54($sp)
/* 2AE0 */ jr     $ra
/* 2AE4 */ addiu  $sp, $sp, 0x70

# Does a piece of a line cross the ray from a place?
glabel curvesCrossesRay
/* 2AE8 */ lui    $gp, 0x0
/* 2AEC */ ori    $gp, $gp, 0x0
/* 2AF0 */ nop
/* 2AF4 */ addiu  $sp, $sp, -0x30
/* 2AF8 */ sdc1   $f20, 0x8($sp)
/* 2AFC */ mtc1   $zero, $f20
/* 2B00 */ swc1   $f14, 0x34($sp)
/* 2B04 */ sw     $a2, 0x38($sp)
/* 2B08 */ lw     $a0, 0x40($sp)
/* 2B0C */ lwc1   $f2, 0x10($a3)
/* 2B10 */ lwc1   $f14, 0x8($a0)
/* 2B14 */ lwc1   $f0, 0x8($a3)
/* 2B18 */ lwc1   $f16, 0x10($a0)
/* 2B1C */ mul.s  $f4, $f14, $f2
/* 2B20 */ sub.s  $f8, $f0, $f14
/* 2B24 */ lwc1   $f10, 0x38($sp)
/* 2B28 */ mul.s  $f6, $f0, $f16
/* 2B2C */ sub.s  $f18, $f4, $f6
/* 2B30 */ mul.s  $f4, $f8, $f10
/* 2B34 */ sub.s  $f6, $f16, $f2
/* 2B38 */ mul.s  $f8, $f6, $f12
/* 2B3C */ add.s  $f10, $f8, $f4
/* 2B40 */ add.s  $f6, $f10, $f18
/* 2B44 */ c.le.s $f6, $f20
/* 2B48 */ swc1   $f6, 0x1C($sp)
/* 2B4C */ swc1   $f6, 0x10($sp)
/* 2B50 */ lwc1   $f8, 0x1C($sp)
/* 2B54 */ bc1fl  .L2B70
/* 2B58 */ c.le.s $f20, $f8
/* 2B5C */ c.le.s $f20, $f18
/* 2B60 */ nop
/* 2B64 */ bc1tl  .L2B90
/* 2B68 */ lwc1   $f18, 0x38($sp)
/* 2B6C */ c.le.s $f20, $f8
.L2B70:
/* 2B70 */ nop
/* 2B74 */ bc1fl  .L2C14
/* 2B78 */ or     $v0, $zero, $zero
/* 2B7C */ c.lt.s $f18, $f20
/* 2B80 */ nop
/* 2B84 */ bc1fl  .L2C14
/* 2B88 */ or     $v0, $zero, $zero
/* 2B8C */ lwc1   $f18, 0x38($sp)
.L2B90:
/* 2B90 */ neg.s  $f18, $f18
/* 2B94 */ mul.s  $f4, $f18, $f0
/* 2B98 */ nop
/* 2B9C */ mul.s  $f10, $f12, $f2
/* 2BA0 */ add.s  $f6, $f4, $f10
/* 2BA4 */ c.le.s $f6, $f20
/* 2BA8 */ swc1   $f6, 0x10($sp)
/* 2BAC */ lwc1   $f6, 0x10($sp)
/* 2BB0 */ bc1f   .L2BD8
/* 2BB4 */ nop
/* 2BB8 */ mul.s  $f8, $f18, $f14
/* 2BBC */ nop
/* 2BC0 */ mul.s  $f4, $f12, $f16
/* 2BC4 */ add.s  $f10, $f8, $f4
/* 2BC8 */ c.le.s $f20, $f10
/* 2BCC */ nop
/* 2BD0 */ bc1t   .L2C08
/* 2BD4 */ nop
.L2BD8:
/* 2BD8 */ c.le.s $f20, $f6
/* 2BDC */ nop
/* 2BE0 */ bc1fl  .L2C14
/* 2BE4 */ or     $v0, $zero, $zero
/* 2BE8 */ mul.s  $f8, $f18, $f14
/* 2BEC */ nop
/* 2BF0 */ mul.s  $f4, $f12, $f16
/* 2BF4 */ add.s  $f10, $f8, $f4
/* 2BF8 */ c.lt.s $f10, $f20
/* 2BFC */ nop
/* 2C00 */ bc1f   .L2C10
/* 2C04 */ nop
.L2C08:
/* 2C08 */ b      .L2C14
/* 2C0C */ addiu  $v0, $zero, 0x1
.L2C10:
/* 2C10 */ or     $v0, $zero, $zero
.L2C14:
/* 2C14 */ ldc1   $f20, 0x8($sp)
/* 2C18 */ jr     $ra
/* 2C1C */ addiu  $sp, $sp, 0x30

# Part, side distance and height of a place against the piece between two points.
# export 30
glabel curvesProject
/* 2C20 */ lui    $gp, 0x0
/* 2C24 */ ori    $gp, $gp, 0x0
/* 2C28 */ nop
/* 2C2C */ addiu  $sp, $sp, -0x90
/* 2C30 */ sw     $ra, 0x2C($sp)
/* 2C34 */ sw     $gp, 0x28($sp)
/* 2C38 */ sw     $s2, 0x24($sp)
/* 2C3C */ sw     $s1, 0x20($sp)
/* 2C40 */ sw     $s0, 0x1C($sp)
/* 2C44 */ sdc1   $f20, 0x10($sp)
/* 2C48 */ sw     $a1, 0x94($sp)
/* 2C4C */ sw     $a2, 0x98($sp)
/* 2C50 */ sw     $a3, 0x9C($sp)
/* 2C54 */ or     $s1, $a0, $zero
/* 2C58 */ addiu  $s0, $sp, 0x58
/* 2C5C */ addiu  $s2, $sp, 0x68
.L2C60:
/* 2C60 */ lw     $t9, GOT_curvesFind($gp)
/* 2C64 */ lw     $a0, 0x0($s1)
/* 2C68 */ jalr   $t9
/* 2C6C */ nop
/* 2C70 */ lw     $gp, 0x28($sp)
/* 2C74 */ addiu  $s0, $s0, 0x4
/* 2C78 */ sw     $v0, -0x4($s0)
/* 2C7C */ bne    $s0, $s2, .L2C60
/* 2C80 */ addiu  $s1, $s1, 0x4
/* 2C84 */ lw     $t6, 0x5C($sp)
/* 2C88 */ lw     $t7, 0x60($sp)
/* 2C8C */ lw     $t8, 0x58($sp)
/* 2C90 */ lwc1   $f0, 0x8($t6)
/* 2C94 */ lwc1   $f4, 0x8($t7)
/* 2C98 */ lui    $at, 0x3F00
/* 2C9C */ sub.s  $f18, $f4, $f0
/* 2CA0 */ swc1   $f18, 0x78($sp)
/* 2CA4 */ lwc1   $f12, 0x10($t6)
/* 2CA8 */ lwc1   $f6, 0x10($t7)
/* 2CAC */ sub.s  $f20, $f6, $f12
/* 2CB0 */ beqz   $t8, .L2CCC
/* 2CB4 */ swc1   $f20, 0x74($sp)
/* 2CB8 */ lwc1   $f8, 0x8($t8)
/* 2CBC */ lwc1   $f10, 0x10($t8)
/* 2CC0 */ sub.s  $f2, $f0, $f8
/* 2CC4 */ b      .L2CD4
/* 2CC8 */ sub.s  $f14, $f12, $f10
.L2CCC:
/* 2CCC */ mov.s  $f2, $f18
/* 2CD0 */ mov.s  $f14, $f20
.L2CD4:
/* 2CD4 */ add.s  $f4, $f2, $f18
/* 2CD8 */ mtc1   $at, $f0
/* 2CDC */ lw     $t9, GOT_sqrtf($gp)
/* 2CE0 */ add.s  $f6, $f14, $f20
/* 2CE4 */ mul.s  $f2, $f4, $f0
/* 2CE8 */ swc1   $f18, 0x84($sp)
/* 2CEC */ mul.s  $f14, $f6, $f0
/* 2CF0 */ nop
/* 2CF4 */ mul.s  $f8, $f2, $f2
/* 2CF8 */ swc1   $f2, 0x8C($sp)
/* 2CFC */ mul.s  $f10, $f14, $f14
/* 2D00 */ swc1   $f14, 0x88($sp)
/* 2D04 */ jalr   $t9
/* 2D08 */ add.s  $f12, $f8, $f10
/* 2D0C */ mtc1   $zero, $f4
/* 2D10 */ lw     $gp, 0x28($sp)
/* 2D14 */ lwc1   $f2, 0x8C($sp)
/* 2D18 */ c.eq.s $f0, $f4
/* 2D1C */ lwc1   $f14, 0x88($sp)
/* 2D20 */ lwc1   $f18, 0x84($sp)
/* 2D24 */ lw     $t9, 0x5C($sp)
/* 2D28 */ bc1t   .L2D38
/* 2D2C */ lui    $at, 0x3F00
/* 2D30 */ div.s  $f2, $f2, $f0
/* 2D34 */ div.s  $f14, $f14, $f0
.L2D38:
/* 2D38 */ lwc1   $f12, 0x10($t9)
/* 2D3C */ lwc1   $f0, 0x8($t9)
/* 2D40 */ lw     $t0, 0x60($sp)
/* 2D44 */ mul.s  $f6, $f12, $f14
/* 2D48 */ nop
/* 2D4C */ mul.s  $f8, $f2, $f0
/* 2D50 */ add.s  $f10, $f6, $f8
/* 2D54 */ mul.s  $f6, $f2, $f18
/* 2D58 */ nop
/* 2D5C */ mul.s  $f8, $f14, $f20
/* 2D60 */ neg.s  $f4, $f10
/* 2D64 */ swc1   $f4, 0x54($sp)
/* 2D68 */ add.s  $f4, $f6, $f8
/* 2D6C */ mtc1   $zero, $f6
/* 2D70 */ lwc1   $f8, 0x94($sp)
/* 2D74 */ c.eq.s $f6, $f4
/* 2D78 */ swc1   $f4, 0x40($sp)
/* 2D7C */ mov.s  $f16, $f4
/* 2D80 */ bc1t   .L2DA4
/* 2D84 */ nop
/* 2D88 */ mul.s  $f6, $f2, $f8
/* 2D8C */ lwc1   $f8, 0x9C($sp)
/* 2D90 */ mul.s  $f8, $f14, $f8
/* 2D94 */ add.s  $f6, $f6, $f8
/* 2D98 */ sub.s  $f8, $f6, $f10
/* 2D9C */ neg.s  $f6, $f8
/* 2DA0 */ div.s  $f16, $f6, $f4
.L2DA4:
/* 2DA4 */ lwc1   $f2, 0x8($t0)
/* 2DA8 */ lwc1   $f14, 0x10($t0)
/* 2DAC */ lw     $t1, 0x64($sp)
/* 2DB0 */ sub.s  $f18, $f2, $f0
/* 2DB4 */ swc1   $f2, 0x40($sp)
/* 2DB8 */ swc1   $f14, 0x38($sp)
/* 2DBC */ beqz   $t1, .L2DE0
/* 2DC0 */ sub.s  $f20, $f14, $f12
/* 2DC4 */ lwc1   $f10, 0x8($t1)
/* 2DC8 */ lwc1   $f8, 0x40($sp)
/* 2DCC */ lwc1   $f6, 0x10($t1)
/* 2DD0 */ lwc1   $f4, 0x38($sp)
/* 2DD4 */ sub.s  $f2, $f10, $f8
/* 2DD8 */ b      .L2DE8
/* 2DDC */ sub.s  $f14, $f6, $f4
.L2DE0:
/* 2DE0 */ mov.s  $f2, $f18
/* 2DE4 */ mov.s  $f14, $f20
.L2DE8:
/* 2DE8 */ add.s  $f10, $f2, $f18
/* 2DEC */ mtc1   $at, $f0
/* 2DF0 */ lw     $t9, GOT_sqrtf($gp)
/* 2DF4 */ add.s  $f8, $f14, $f20
/* 2DF8 */ mul.s  $f2, $f10, $f0
/* 2DFC */ swc1   $f16, 0x6C($sp)
/* 2E00 */ swc1   $f18, 0x84($sp)
/* 2E04 */ mul.s  $f14, $f8, $f0
/* 2E08 */ nop
/* 2E0C */ mul.s  $f6, $f2, $f2
/* 2E10 */ swc1   $f2, 0x8C($sp)
/* 2E14 */ mul.s  $f4, $f14, $f14
/* 2E18 */ swc1   $f14, 0x88($sp)
/* 2E1C */ jalr   $t9
/* 2E20 */ add.s  $f12, $f6, $f4
/* 2E24 */ mtc1   $zero, $f10
/* 2E28 */ lw     $gp, 0x28($sp)
/* 2E2C */ lwc1   $f2, 0x8C($sp)
/* 2E30 */ c.eq.s $f0, $f10
/* 2E34 */ lwc1   $f14, 0x88($sp)
/* 2E38 */ lwc1   $f16, 0x6C($sp)
/* 2E3C */ lwc1   $f18, 0x84($sp)
/* 2E40 */ bc1t   .L2E50
/* 2E44 */ lw     $t2, 0x60($sp)
/* 2E48 */ div.s  $f2, $f2, $f0
/* 2E4C */ div.s  $f14, $f14, $f0
.L2E50:
/* 2E50 */ lwc1   $f8, 0x10($t2)
/* 2E54 */ lwc1   $f4, 0x8($t2)
/* 2E58 */ lui    $at, 0x3F80
/* 2E5C */ mul.s  $f6, $f8, $f14
/* 2E60 */ or     $v0, $zero, $zero
/* 2E64 */ mul.s  $f10, $f2, $f4
/* 2E68 */ add.s  $f8, $f6, $f10
/* 2E6C */ lwc1   $f6, 0x78($sp)
/* 2E70 */ neg.s  $f4, $f8
/* 2E74 */ mul.s  $f10, $f2, $f6
/* 2E78 */ swc1   $f4, 0x54($sp)
/* 2E7C */ lwc1   $f4, 0x74($sp)
/* 2E80 */ mul.s  $f6, $f14, $f4
/* 2E84 */ mtc1   $zero, $f4
/* 2E88 */ add.s  $f0, $f10, $f6
/* 2E8C */ lwc1   $f10, 0x94($sp)
/* 2E90 */ c.eq.s $f4, $f0
/* 2E94 */ mov.s  $f12, $f0
/* 2E98 */ lwc1   $f4, 0x9C($sp)
/* 2E9C */ bc1tl  .L2EC4
/* 2EA0 */ sub.s  $f8, $f12, $f16
/* 2EA4 */ mul.s  $f6, $f2, $f10
/* 2EA8 */ nop
/* 2EAC */ mul.s  $f10, $f14, $f4
/* 2EB0 */ add.s  $f4, $f6, $f10
/* 2EB4 */ sub.s  $f6, $f4, $f8
/* 2EB8 */ neg.s  $f10, $f6
/* 2EBC */ div.s  $f12, $f10, $f0
/* 2EC0 */ sub.s  $f8, $f12, $f16
.L2EC4:
/* 2EC4 */ mtc1   $zero, $f6
/* 2EC8 */ neg.s  $f4, $f16
/* 2ECC */ div.s  $f16, $f4, $f8
/* 2ED0 */ c.le.s $f6, $f16
/* 2ED4 */ nop
/* 2ED8 */ bc1f   .L2FFC
/* 2EDC */ nop
/* 2EE0 */ mtc1   $at, $f10
/* 2EE4 */ nop
/* 2EE8 */ c.lt.s $f16, $f10
/* 2EEC */ nop
/* 2EF0 */ bc1f   .L2FFC
/* 2EF4 */ nop
/* 2EF8 */ lw     $t3, 0x60($sp)
/* 2EFC */ lw     $t4, 0x5C($sp)
/* 2F00 */ mul.s  $f6, $f18, $f18
/* 2F04 */ lwc1   $f4, 0xC($t3)
/* 2F08 */ lwc1   $f8, 0xC($t4)
/* 2F0C */ lw     $t9, GOT_sqrtf($gp)
/* 2F10 */ swc1   $f18, 0x84($sp)
/* 2F14 */ sub.s  $f2, $f4, $f8
/* 2F18 */ swc1   $f16, 0x6C($sp)
/* 2F1C */ mul.s  $f10, $f2, $f2
/* 2F20 */ swc1   $f2, 0x80($sp)
/* 2F24 */ mul.s  $f8, $f20, $f20
/* 2F28 */ add.s  $f4, $f6, $f10
/* 2F2C */ jalr   $t9
/* 2F30 */ add.s  $f12, $f4, $f8
/* 2F34 */ mtc1   $zero, $f6
/* 2F38 */ lw     $gp, 0x28($sp)
/* 2F3C */ lwc1   $f2, 0x80($sp)
/* 2F40 */ c.lt.s $f6, $f0
/* 2F44 */ lwc1   $f16, 0x6C($sp)
/* 2F48 */ lwc1   $f18, 0x84($sp)
/* 2F4C */ lui    $at, 0x3F80
/* 2F50 */ bc1f   .L2F7C
/* 2F54 */ nop
/* 2F58 */ mtc1   $at, $f10
/* 2F5C */ neg.s  $f4, $f18
/* 2F60 */ neg.s  $f8, $f20
/* 2F64 */ div.s  $f12, $f10, $f0
/* 2F68 */ mul.s  $f14, $f4, $f12
/* 2F6C */ nop
/* 2F70 */ mul.s  $f6, $f8, $f12
/* 2F74 */ swc1   $f14, 0x78($sp)
/* 2F78 */ swc1   $f6, 0x74($sp)
.L2F7C:
/* 2F7C */ mul.s  $f4, $f18, $f16
/* 2F80 */ lw     $t5, 0x5C($sp)
/* 2F84 */ lwc1   $f14, 0x78($sp)
/* 2F88 */ mul.s  $f6, $f2, $f16
/* 2F8C */ lwc1   $f10, 0x8($t5)
/* 2F90 */ lwc1   $f8, 0xC($t5)
/* 2F94 */ lw     $t6, 0xA0($sp)
/* 2F98 */ addiu  $v0, $zero, 0x1
/* 2F9C */ add.s  $f18, $f10, $f4
/* 2FA0 */ mul.s  $f4, $f20, $f16
/* 2FA4 */ lwc1   $f10, 0x10($t5)
/* 2FA8 */ add.s  $f2, $f8, $f6
/* 2FAC */ lwc1   $f6, 0x74($sp)
/* 2FB0 */ lwc1   $f8, 0x94($sp)
/* 2FB4 */ add.s  $f20, $f10, $f4
/* 2FB8 */ mul.s  $f10, $f8, $f6
/* 2FBC */ lwc1   $f4, 0x9C($sp)
/* 2FC0 */ mul.s  $f8, $f4, $f14
/* 2FC4 */ sub.s  $f4, $f10, $f8
/* 2FC8 */ mul.s  $f10, $f18, $f6
/* 2FCC */ nop
/* 2FD0 */ mul.s  $f8, $f20, $f14
/* 2FD4 */ sub.s  $f6, $f10, $f8
/* 2FD8 */ sub.s  $f10, $f4, $f6
/* 2FDC */ swc1   $f10, 0x0($t6)
/* 2FE0 */ lwc1   $f8, 0x98($sp)
/* 2FE4 */ lw     $t7, 0xA4($sp)
/* 2FE8 */ sub.s  $f4, $f8, $f2
/* 2FEC */ swc1   $f4, 0x0($t7)
/* 2FF0 */ lw     $t8, 0xA8($sp)
/* 2FF4 */ b      .L2FFC
/* 2FF8 */ swc1   $f16, 0x0($t8)
.L2FFC:
/* 2FFC */ lw     $ra, 0x2C($sp)
/* 3000 */ ldc1   $f20, 0x10($sp)
/* 3004 */ lw     $s0, 0x1C($sp)
/* 3008 */ lw     $s1, 0x20($sp)
/* 300C */ lw     $s2, 0x24($sp)
/* 3010 */ jr     $ra
/* 3014 */ addiu  $sp, $sp, 0x90

# Goes along a line to the piece a place belongs to.
# export 31
glabel curvesFindPiece
/* 3018 */ lui    $gp, 0x0
/* 301C */ ori    $gp, $gp, 0x0
/* 3020 */ nop
/* 3024 */ addiu  $sp, $sp, -0x90
/* 3028 */ sdc1   $f30, 0x48($sp)
/* 302C */ sdc1   $f28, 0x40($sp)
/* 3030 */ sw     $s0, 0x54($sp)
/* 3034 */ mtc1   $a1, $f28
/* 3038 */ mtc1   $a2, $f30
/* 303C */ or     $s0, $a0, $zero
/* 3040 */ sw     $ra, 0x6C($sp)
/* 3044 */ sw     $gp, 0x68($sp)
/* 3048 */ sw     $s4, 0x64($sp)
/* 304C */ sw     $s3, 0x60($sp)
/* 3050 */ sw     $s2, 0x5C($sp)
/* 3054 */ sw     $s1, 0x58($sp)
/* 3058 */ sdc1   $f26, 0x38($sp)
/* 305C */ sdc1   $f24, 0x30($sp)
/* 3060 */ sdc1   $f22, 0x28($sp)
/* 3064 */ sdc1   $f20, 0x20($sp)
/* 3068 */ sw     $a3, 0x9C($sp)
/* 306C */ lw     $t9, GOT_curvesIsEnd($gp)
/* 3070 */ or     $a0, $s0, $zero
/* 3074 */ jalr   $t9
/* 3078 */ nop
/* 307C */ bnez   $v0, .L3198
/* 3080 */ lw     $gp, 0x68($sp)
/* 3084 */ lui    $at, 0x42C8
/* 3088 */ mtc1   $at, $f26
/* 308C */ lui    $at, 0xC2C8
/* 3090 */ mtc1   $at, $f24
/* 3094 */ lui    $at, 0x4396
/* 3098 */ mtc1   $at, $f22
/* 309C */ lui    $at, 0xC396
/* 30A0 */ mtc1   $at, $f20
/* 30A4 */ addiu  $s4, $sp, 0x84
/* 30A8 */ addiu  $s3, $sp, 0x88
/* 30AC */ addiu  $s2, $sp, 0x8C
/* 30B0 */ addiu  $s1, $sp, 0x74
.L30B4:
/* 30B4 */ lw     $t9, GOT_curvesGetNeighbours($gp)
/* 30B8 */ or     $a0, $s0, $zero
/* 30BC */ or     $a1, $s1, $zero
/* 30C0 */ jalr   $t9
/* 30C4 */ nop
/* 30C8 */ lw     $gp, 0x68($sp)
/* 30CC */ mfc1   $a1, $f28
/* 30D0 */ mfc1   $a2, $f30
/* 30D4 */ lw     $t9, GOT_curvesProject($gp)
/* 30D8 */ or     $a0, $s1, $zero
/* 30DC */ lw     $a3, 0x9C($sp)
/* 30E0 */ sw     $s2, 0x10($sp)
/* 30E4 */ sw     $s3, 0x14($sp)
/* 30E8 */ jalr   $t9
/* 30EC */ sw     $s4, 0x18($sp)
/* 30F0 */ beqz   $v0, .L3150
/* 30F4 */ lw     $gp, 0x68($sp)
/* 30F8 */ lwc1   $f0, 0x8C($sp)
/* 30FC */ c.lt.s $f20, $f0
/* 3100 */ nop
/* 3104 */ bc1f   .L3150
/* 3108 */ nop
/* 310C */ c.lt.s $f0, $f22
/* 3110 */ lwc1   $f0, 0x88($sp)
/* 3114 */ bc1f   .L3150
/* 3118 */ nop
/* 311C */ c.lt.s $f24, $f0
/* 3120 */ nop
/* 3124 */ bc1f   .L3150
/* 3128 */ nop
/* 312C */ c.lt.s $f0, $f26
/* 3130 */ nop
/* 3134 */ bc1f   .L3150
/* 3138 */ nop
/* 313C */ lwc1   $f4, 0x84($sp)
/* 3140 */ lw     $t6, 0xA0($sp)
/* 3144 */ or     $v0, $s0, $zero
/* 3148 */ b      .L31A8
/* 314C */ swc1   $f4, 0x0($t6)
.L3150:
/* 3150 */ lw     $t9, GOT_curvesGetNext($gp)
/* 3154 */ or     $a0, $s0, $zero
/* 3158 */ or     $a1, $zero, $zero
/* 315C */ jalr   $t9
/* 3160 */ nop
/* 3164 */ lw     $gp, 0x68($sp)
/* 3168 */ or     $a0, $v0, $zero
/* 316C */ lw     $t9, GOT_curvesFind($gp)
/* 3170 */ jalr   $t9
/* 3174 */ nop
/* 3178 */ lw     $gp, 0x68($sp)
/* 317C */ or     $s0, $v0, $zero
/* 3180 */ or     $a0, $v0, $zero
/* 3184 */ lw     $t9, GOT_curvesIsEnd($gp)
/* 3188 */ jalr   $t9
/* 318C */ nop
/* 3190 */ beqz   $v0, .L30B4
/* 3194 */ lw     $gp, 0x68($sp)
.L3198:
/* 3198 */ mtc1   $zero, $f6
/* 319C */ lw     $t7, 0xA0($sp)
/* 31A0 */ or     $v0, $s0, $zero
/* 31A4 */ swc1   $f6, 0x0($t7)
.L31A8:
/* 31A8 */ lw     $ra, 0x6C($sp)
/* 31AC */ ldc1   $f20, 0x20($sp)
/* 31B0 */ ldc1   $f22, 0x28($sp)
/* 31B4 */ ldc1   $f24, 0x30($sp)
/* 31B8 */ ldc1   $f26, 0x38($sp)
/* 31BC */ ldc1   $f28, 0x40($sp)
/* 31C0 */ ldc1   $f30, 0x48($sp)
/* 31C4 */ lw     $s0, 0x54($sp)
/* 31C8 */ lw     $s1, 0x58($sp)
/* 31CC */ lw     $s2, 0x5C($sp)
/* 31D0 */ lw     $s3, 0x60($sp)
/* 31D4 */ lw     $s4, 0x64($sp)
/* 31D8 */ jr     $ra
/* 31DC */ addiu  $sp, $sp, 0x90

# Position between a point and the next.
# export 32
glabel curvesLerp
/* 31E0 */ lui    $gp, 0x0
/* 31E4 */ ori    $gp, $gp, 0x0
/* 31E8 */ nop
/* 31EC */ addiu  $sp, $sp, -0x20
/* 31F0 */ sw     $s0, 0x14($sp)
/* 31F4 */ or     $s0, $a0, $zero
/* 31F8 */ sw     $ra, 0x1C($sp)
/* 31FC */ sw     $gp, 0x18($sp)
/* 3200 */ sw     $a1, 0x24($sp)
/* 3204 */ sw     $a2, 0x28($sp)
/* 3208 */ sw     $a3, 0x2C($sp)
/* 320C */ lw     $t9, GOT_curvesGetNext($gp)
/* 3210 */ or     $a0, $s0, $zero
/* 3214 */ or     $a1, $zero, $zero
/* 3218 */ jalr   $t9
/* 321C */ nop
/* 3220 */ lw     $gp, 0x18($sp)
/* 3224 */ or     $a0, $v0, $zero
/* 3228 */ lw     $t9, GOT_curvesFind($gp)
/* 322C */ jalr   $t9
/* 3230 */ nop
/* 3234 */ bnez   $v0, .L3264
/* 3238 */ lw     $gp, 0x18($sp)
/* 323C */ lwc1   $f4, 0x8($s0)
/* 3240 */ lw     $t6, 0x24($sp)
/* 3244 */ swc1   $f4, 0x0($t6)
/* 3248 */ lw     $t7, 0x28($sp)
/* 324C */ lwc1   $f6, 0xC($s0)
/* 3250 */ swc1   $f6, 0x0($t7)
/* 3254 */ lw     $t8, 0x2C($sp)
/* 3258 */ lwc1   $f8, 0x10($s0)
/* 325C */ b      .L32C4
/* 3260 */ swc1   $f8, 0x0($t8)
.L3264:
/* 3264 */ lwc1   $f0, 0x8($s0)
/* 3268 */ lwc1   $f10, 0x8($v0)
/* 326C */ lwc1   $f16, 0x30($sp)
/* 3270 */ lwc1   $f18, 0xC($v0)
/* 3274 */ sub.s  $f2, $f10, $f0
/* 3278 */ lwc1   $f4, 0xC($s0)
/* 327C */ lwc1   $f6, 0x10($v0)
/* 3280 */ lwc1   $f8, 0x10($s0)
/* 3284 */ mul.s  $f10, $f2, $f16
/* 3288 */ sub.s  $f12, $f18, $f4
/* 328C */ lw     $t9, 0x24($sp)
/* 3290 */ sub.s  $f14, $f6, $f8
/* 3294 */ mul.s  $f6, $f12, $f16
/* 3298 */ add.s  $f18, $f0, $f10
/* 329C */ swc1   $f18, 0x0($t9)
/* 32A0 */ lwc1   $f4, 0xC($s0)
/* 32A4 */ mul.s  $f18, $f14, $f16
/* 32A8 */ lw     $t0, 0x28($sp)
/* 32AC */ add.s  $f8, $f4, $f6
/* 32B0 */ swc1   $f8, 0x0($t0)
/* 32B4 */ lwc1   $f10, 0x10($s0)
/* 32B8 */ lw     $t1, 0x2C($sp)
/* 32BC */ add.s  $f4, $f10, $f18
/* 32C0 */ swc1   $f4, 0x0($t1)
.L32C4:
/* 32C4 */ lw     $ra, 0x1C($sp)
/* 32C8 */ lw     $s0, 0x14($sp)
/* 32CC */ addiu  $sp, $sp, 0x20
/* 32D0 */ jr     $ra
/* 32D4 */ nop

# Distance along a line between two places on it, with sign.
# export 33
glabel curvesDistanceAlong
/* 32D8 */ lui    $gp, 0x0
/* 32DC */ ori    $gp, $gp, 0x0
/* 32E0 */ nop
/* 32E4 */ addiu  $sp, $sp, -0x40
/* 32E8 */ sw     $s4, 0x30($sp)
/* 32EC */ sw     $s3, 0x2C($sp)
/* 32F0 */ sw     $s0, 0x20($sp)
/* 32F4 */ or     $s0, $a0, $zero
/* 32F8 */ or     $s3, $a3, $zero
/* 32FC */ or     $s4, $a1, $zero
/* 3300 */ sw     $ra, 0x3C($sp)
/* 3304 */ sw     $gp, 0x38($sp)
/* 3308 */ sw     $s5, 0x34($sp)
/* 330C */ sw     $s2, 0x28($sp)
/* 3310 */ sw     $s1, 0x24($sp)
/* 3314 */ sdc1   $f20, 0x18($sp)
/* 3318 */ bne    $s0, $s4, .L3388
/* 331C */ or     $s5, $zero, $zero
/* 3320 */ lwc1   $f4, 0x0($s3)
/* 3324 */ lwc1   $f6, 0x0($a2)
/* 3328 */ lwc1   $f8, 0x4($s3)
/* 332C */ lwc1   $f10, 0x4($a2)
/* 3330 */ sub.s  $f0, $f4, $f6
/* 3334 */ lwc1   $f16, 0x8($s3)
/* 3338 */ lwc1   $f18, 0x8($a2)
/* 333C */ sub.s  $f2, $f8, $f10
/* 3340 */ mul.s  $f4, $f0, $f0
/* 3344 */ lw     $t9, GOT_sqrtf($gp)
/* 3348 */ sub.s  $f14, $f16, $f18
/* 334C */ mul.s  $f6, $f2, $f2
/* 3350 */ add.s  $f8, $f4, $f6
/* 3354 */ mul.s  $f10, $f14, $f14
/* 3358 */ jalr   $t9
/* 335C */ add.s  $f12, $f8, $f10
/* 3360 */ lwc1   $f16, 0x54($sp)
/* 3364 */ lwc1   $f18, 0x50($sp)
/* 3368 */ lw     $gp, 0x38($sp)
/* 336C */ mov.s  $f20, $f0
/* 3370 */ c.lt.s $f16, $f18
/* 3374 */ nop
/* 3378 */ bc1fl  .L3584
/* 337C */ mov.s  $f0, $f20
/* 3380 */ b      .L3580
/* 3384 */ neg.s  $f20, $f0
.L3388:
/* 3388 */ or     $s2, $zero, $zero
/* 338C */ or     $s1, $s0, $zero
/* 3390 */ sw     $a2, 0x48($sp)
.L3394:
/* 3394 */ lw     $t9, GOT_curvesIsEnd($gp)
/* 3398 */ or     $a0, $s1, $zero
/* 339C */ jalr   $t9
/* 33A0 */ nop
/* 33A4 */ beqz   $v0, .L33B8
/* 33A8 */ lw     $gp, 0x38($sp)
/* 33AC */ addiu  $s2, $zero, 0x1
/* 33B0 */ b      .L33F4
/* 33B4 */ or     $s5, $zero, $zero
.L33B8:
/* 33B8 */ lw     $t9, GOT_curvesGetNext($gp)
/* 33BC */ or     $a0, $s1, $zero
/* 33C0 */ or     $a1, $zero, $zero
/* 33C4 */ jalr   $t9
/* 33C8 */ nop
/* 33CC */ lw     $gp, 0x38($sp)
/* 33D0 */ or     $a0, $v0, $zero
/* 33D4 */ lw     $t9, GOT_curvesFind($gp)
/* 33D8 */ jalr   $t9
/* 33DC */ nop
/* 33E0 */ lw     $gp, 0x38($sp)
/* 33E4 */ bne    $v0, $s4, .L33F4
/* 33E8 */ or     $s1, $v0, $zero
/* 33EC */ addiu  $s2, $zero, 0x1
/* 33F0 */ addiu  $s5, $zero, 0x1
.L33F4:
/* 33F4 */ beqz   $s2, .L3394
/* 33F8 */ nop
/* 33FC */ bnez   $s5, .L341C
/* 3400 */ or     $s2, $zero, $zero
/* 3404 */ lw     $v0, 0x48($sp)
/* 3408 */ or     $s1, $s0, $zero
/* 340C */ or     $s0, $s4, $zero
/* 3410 */ sw     $s3, 0x48($sp)
/* 3414 */ or     $s4, $s1, $zero
/* 3418 */ or     $s3, $v0, $zero
.L341C:
/* 341C */ lw     $t9, GOT_curvesGetNext($gp)
/* 3420 */ or     $a0, $s0, $zero
/* 3424 */ or     $a1, $zero, $zero
/* 3428 */ jalr   $t9
/* 342C */ nop
/* 3430 */ lw     $gp, 0x38($sp)
/* 3434 */ or     $a0, $v0, $zero
/* 3438 */ lw     $t9, GOT_curvesFind($gp)
/* 343C */ jalr   $t9
/* 3440 */ nop
/* 3444 */ lw     $t6, 0x48($sp)
/* 3448 */ lwc1   $f4, 0x8($v0)
/* 344C */ lwc1   $f8, 0xC($v0)
/* 3450 */ lwc1   $f6, 0x0($t6)
/* 3454 */ lwc1   $f10, 0x4($t6)
/* 3458 */ lwc1   $f16, 0x10($v0)
/* 345C */ sub.s  $f0, $f4, $f6
/* 3460 */ lwc1   $f18, 0x8($t6)
/* 3464 */ lw     $gp, 0x38($sp)
/* 3468 */ sub.s  $f2, $f8, $f10
/* 346C */ mul.s  $f4, $f0, $f0
/* 3470 */ lw     $t9, GOT_sqrtf($gp)
/* 3474 */ sub.s  $f14, $f16, $f18
/* 3478 */ mul.s  $f6, $f2, $f2
/* 347C */ or     $s0, $v0, $zero
/* 3480 */ mul.s  $f10, $f14, $f14
/* 3484 */ add.s  $f8, $f4, $f6
/* 3488 */ jalr   $t9
/* 348C */ add.s  $f12, $f8, $f10
/* 3490 */ lw     $gp, 0x38($sp)
/* 3494 */ mov.s  $f20, $f0
.L3498:
/* 3498 */ bne    $s0, $s4, .L34F0
/* 349C */ nop
/* 34A0 */ lwc1   $f16, 0x0($s3)
/* 34A4 */ lwc1   $f18, 0x8($s0)
/* 34A8 */ lwc1   $f4, 0x4($s3)
/* 34AC */ lwc1   $f6, 0xC($s0)
/* 34B0 */ sub.s  $f0, $f16, $f18
/* 34B4 */ lwc1   $f8, 0x8($s3)
/* 34B8 */ lwc1   $f10, 0x10($s0)
/* 34BC */ sub.s  $f2, $f4, $f6
/* 34C0 */ mul.s  $f16, $f0, $f0
/* 34C4 */ lw     $t9, GOT_sqrtf($gp)
/* 34C8 */ sub.s  $f14, $f8, $f10
/* 34CC */ mul.s  $f18, $f2, $f2
/* 34D0 */ addiu  $s2, $zero, 0x1
/* 34D4 */ mul.s  $f6, $f14, $f14
/* 34D8 */ add.s  $f4, $f16, $f18
/* 34DC */ jalr   $t9
/* 34E0 */ add.s  $f12, $f4, $f6
/* 34E4 */ lw     $gp, 0x38($sp)
/* 34E8 */ b      .L356C
/* 34EC */ add.s  $f20, $f20, $f0
.L34F0:
/* 34F0 */ lw     $t9, GOT_curvesGetNext($gp)
/* 34F4 */ or     $a0, $s0, $zero
/* 34F8 */ or     $a1, $zero, $zero
/* 34FC */ jalr   $t9
/* 3500 */ nop
/* 3504 */ lw     $gp, 0x38($sp)
/* 3508 */ or     $a0, $v0, $zero
/* 350C */ lw     $t9, GOT_curvesFind($gp)
/* 3510 */ jalr   $t9
/* 3514 */ nop
/* 3518 */ lwc1   $f8, 0x8($v0)
/* 351C */ lwc1   $f10, 0x8($s0)
/* 3520 */ lwc1   $f16, 0xC($v0)
/* 3524 */ lwc1   $f18, 0xC($s0)
/* 3528 */ sub.s  $f0, $f8, $f10
/* 352C */ lwc1   $f4, 0x10($v0)
/* 3530 */ lwc1   $f6, 0x10($s0)
/* 3534 */ sub.s  $f2, $f16, $f18
/* 3538 */ mul.s  $f8, $f0, $f0
/* 353C */ lw     $gp, 0x38($sp)
/* 3540 */ sub.s  $f14, $f4, $f6
/* 3544 */ mul.s  $f10, $f2, $f2
/* 3548 */ lw     $t9, GOT_sqrtf($gp)
/* 354C */ or     $s1, $v0, $zero
/* 3550 */ mul.s  $f18, $f14, $f14
/* 3554 */ add.s  $f16, $f8, $f10
/* 3558 */ jalr   $t9
/* 355C */ add.s  $f12, $f16, $f18
/* 3560 */ lw     $gp, 0x38($sp)
/* 3564 */ add.s  $f20, $f20, $f0
/* 3568 */ or     $s0, $s1, $zero
.L356C:
/* 356C */ beqz   $s2, .L3498
/* 3570 */ nop
/* 3574 */ bnel   $s5, $zero, .L3584
/* 3578 */ mov.s  $f0, $f20
/* 357C */ neg.s  $f20, $f20
.L3580:
/* 3580 */ mov.s  $f0, $f20
.L3584:
/* 3584 */ lw     $ra, 0x3C($sp)
/* 3588 */ ldc1   $f20, 0x18($sp)
/* 358C */ lw     $s0, 0x20($sp)
/* 3590 */ lw     $s1, 0x24($sp)
/* 3594 */ lw     $s2, 0x28($sp)
/* 3598 */ lw     $s3, 0x2C($sp)
/* 359C */ lw     $s4, 0x30($sp)
/* 35A0 */ lw     $s5, 0x34($sp)
/* 35A4 */ jr     $ra
/* 35A8 */ addiu  $sp, $sp, 0x40

# Closed line of type 0x17 that holds a place.
# export 19
glabel curvesFindLoop
/* 35AC */ lui    $gp, 0x0
/* 35B0 */ ori    $gp, $gp, 0x0
/* 35B4 */ nop
/* 35B8 */ addiu  $sp, $sp, -0xC0
/* 35BC */ sdc1   $f24, 0x28($sp)
/* 35C0 */ sdc1   $f22, 0x20($sp)
/* 35C4 */ sdc1   $f20, 0x18($sp)
/* 35C8 */ mtc1   $a2, $f24
/* 35CC */ mov.s  $f20, $f12
/* 35D0 */ mov.s  $f22, $f14
/* 35D4 */ sw     $ra, 0x4C($sp)
/* 35D8 */ sw     $gp, 0x48($sp)
/* 35DC */ sw     $s4, 0x44($sp)
/* 35E0 */ sw     $s3, 0x40($sp)
/* 35E4 */ sw     $s2, 0x3C($sp)
/* 35E8 */ sw     $s1, 0x38($sp)
/* 35EC */ sw     $s0, 0x34($sp)
/* 35F0 */ lw     $a1, GOT_bss($gp)
/* 35F4 */ or     $s1, $zero, $zero
/* 35F8 */ sll    $t6, $zero, 3
/* 35FC */ lw     $a1, %lo(bss_28A8)($a1)
/* 3600 */ addiu  $s4, $sp, 0x5C
/* 3604 */ blez   $a1, .L3660
/* 3608 */ sll    $t8, $a1, 3
/* 360C */ lw     $t7, GOT_bss($gp)
/* 3610 */ addiu  $s3, $sp, 0x6C
/* 3614 */ addiu  $a1, $zero, 0x17
/* 3618 */ addiu  $t7, $t7, %lo(bss_8)
/* 361C */ addu   $v0, $t6, $t7
/* 3620 */ addu   $a0, $t8, $t7
/* 3624 */ lw     $v1, 0x4($v0)
.L3628:
/* 3628 */ addiu  $v0, $v0, 0x8
/* 362C */ sltu   $at, $v0, $a0
/* 3630 */ lb     $t9, 0x19($v1)
/* 3634 */ sll    $t1, $s1, 2
/* 3638 */ bne    $a1, $t9, .L3650
/* 363C */ nop
/* 3640 */ lw     $t0, 0x14($v1)
/* 3644 */ addu   $t2, $s3, $t1
/* 3648 */ addiu  $s1, $s1, 0x1
/* 364C */ sw     $t0, 0x0($t2)
.L3650:
/* 3650 */ beqz   $at, .L3660
/* 3654 */ slti   $at, $s1, 0x14
/* 3658 */ bnel   $at, $zero, .L3628
/* 365C */ lw     $v1, 0x4($v0)
.L3660:
/* 3660 */ beqz   $s1, .L371C
/* 3664 */ addiu  $s3, $sp, 0x6C
.L3668:
/* 3668 */ lw     $t9, GOT_curvesIsInsideLoop($gp)
/* 366C */ mfc1   $a1, $f20
/* 3670 */ mfc1   $a2, $f22
/* 3674 */ mfc1   $a3, $f24
/* 3678 */ lw     $a0, 0x6C($sp)
/* 367C */ jalr   $t9
/* 3680 */ sw     $s4, 0x10($sp)
/* 3684 */ beqz   $v0, .L3694
/* 3688 */ lw     $gp, 0x48($sp)
/* 368C */ b      .L3720
/* 3690 */ lw     $v0, 0x6C($sp)
.L3694:
/* 3694 */ lw     $t9, GOT_curvesFind($gp)
/* 3698 */ lw     $a0, 0x6C($sp)
/* 369C */ or     $v1, $zero, $zero
/* 36A0 */ jalr   $t9
/* 36A4 */ nop
/* 36A8 */ lw     $gp, 0x48($sp)
/* 36AC */ blez   $s1, .L3714
/* 36B0 */ lb     $s2, 0x18($v0)
/* 36B4 */ addiu  $s0, $sp, 0x6C
.L36B8:
/* 36B8 */ lw     $t9, GOT_curvesFind($gp)
/* 36BC */ lw     $a0, 0x0($s0)
/* 36C0 */ jalr   $t9
/* 36C4 */ nop
/* 36C8 */ lb     $t3, 0x18($v0)
/* 36CC */ lw     $gp, 0x48($sp)
/* 36D0 */ addiu  $t7, $sp, 0x6C
/* 36D4 */ bne    $s2, $t3, .L36FC
/* 36D8 */ addiu  $t1, $sp, 0x6C
/* 36DC */ addiu  $s1, $s1, -0x1
/* 36E0 */ sll    $t4, $s1, 2
/* 36E4 */ addu   $t5, $s3, $t4
/* 36E8 */ lw     $t6, 0x0($t5)
/* 36EC */ sll    $t8, $s1, 2
/* 36F0 */ addu   $v0, $t8, $t7
/* 36F4 */ b      .L3708
/* 36F8 */ sw     $t6, 0x0($s0)
.L36FC:
/* 36FC */ sll    $t9, $s1, 2
/* 3700 */ addu   $v0, $t9, $t1
/* 3704 */ addiu  $s0, $s0, 0x4
.L3708:
/* 3708 */ sltu   $at, $s0, $v0
/* 370C */ bnez   $at, .L36B8
/* 3710 */ nop
.L3714:
/* 3714 */ bnez   $s1, .L3668
/* 3718 */ nop
.L371C:
/* 371C */ addiu  $v0, $zero, -0x1
.L3720:
/* 3720 */ lw     $ra, 0x4C($sp)
/* 3724 */ ldc1   $f20, 0x18($sp)
/* 3728 */ ldc1   $f22, 0x20($sp)
/* 372C */ ldc1   $f24, 0x28($sp)
/* 3730 */ lw     $s0, 0x34($sp)
/* 3734 */ lw     $s1, 0x38($sp)
/* 3738 */ lw     $s2, 0x3C($sp)
/* 373C */ lw     $s3, 0x40($sp)
/* 3740 */ lw     $s4, 0x44($sp)
/* 3744 */ jr     $ra
/* 3748 */ addiu  $sp, $sp, 0xC0

# Of the links of a point, the one whose line is nearest to a place.
# export 24
glabel curvesNearestLink
/* 374C */ lui    $gp, 0x0
/* 3750 */ ori    $gp, $gp, 0x0
/* 3754 */ nop
/* 3758 */ addiu  $sp, $sp, -0xB8
/* 375C */ sdc1   $f22, 0x18($sp)
/* 3760 */ sdc1   $f20, 0x10($sp)
/* 3764 */ sw     $s4, 0x3C($sp)
/* 3768 */ mtc1   $a2, $f20
/* 376C */ mtc1   $a3, $f22
/* 3770 */ or     $s4, $a1, $zero
/* 3774 */ sw     $ra, 0x54($sp)
/* 3778 */ sw     $fp, 0x50($sp)
/* 377C */ sw     $gp, 0x4C($sp)
/* 3780 */ sw     $s7, 0x48($sp)
/* 3784 */ sw     $s6, 0x44($sp)
/* 3788 */ sw     $s5, 0x40($sp)
/* 378C */ sw     $s3, 0x38($sp)
/* 3790 */ sw     $s2, 0x34($sp)
/* 3794 */ sw     $s1, 0x30($sp)
/* 3798 */ sw     $s0, 0x2C($sp)
/* 379C */ sdc1   $f24, 0x20($sp)
/* 37A0 */ lw     $at, GOT_ro($gp)
/* 37A4 */ addiu  $t6, $zero, -0x1
/* 37A8 */ addiu  $t7, $zero, -0x1
/* 37AC */ lwc1   $f4, %lo(ro_D4)($at)
/* 37B0 */ sw     $t7, 0xAC($sp)
/* 37B4 */ sw     $t6, 0xB0($sp)
/* 37B8 */ swc1   $f4, 0xA0($sp)
/* 37BC */ swc1   $f4, 0x9C($sp)
/* 37C0 */ lwc1   $f6, 0x8($a0)
/* 37C4 */ addiu  $s3, $zero, 0x1
/* 37C8 */ or     $s1, $zero, $zero
/* 37CC */ swc1   $f6, 0x6C($sp)
/* 37D0 */ lwc1   $f8, 0xC($a0)
/* 37D4 */ or     $s0, $a0, $zero
/* 37D8 */ lwc1   $f24, 0xC8($sp)
/* 37DC */ swc1   $f8, 0x70($sp)
/* 37E0 */ lwc1   $f10, 0x10($a0)
/* 37E4 */ addiu  $fp, $zero, 0x10
/* 37E8 */ addiu  $s7, $sp, 0xAC
/* 37EC */ addiu  $s6, $sp, 0x9C
/* 37F0 */ addiu  $s5, $sp, 0x6C
/* 37F4 */ swc1   $f10, 0x74($sp)
.L37F8:
/* 37F8 */ lw     $a0, 0x1C($s0)
/* 37FC */ bltzl  $a0, .L38B8
/* 3800 */ addiu  $s1, $s1, 0x4
/* 3804 */ lw     $t9, GOT_curvesFind($gp)
/* 3808 */ jalr   $t9
/* 380C */ nop
/* 3810 */ beqz   $v0, .L38B4
/* 3814 */ lw     $gp, 0x4C($sp)
/* 3818 */ lwc1   $f16, 0x8($v0)
/* 381C */ lw     $t8, 0x1C($s0)
/* 3820 */ lw     $t9, GOT_text($gp)
/* 3824 */ swc1   $f16, 0x78($sp)
/* 3828 */ lwc1   $f18, 0xC($v0)
/* 382C */ mfc1   $a2, $f24
/* 3830 */ xor    $s2, $s4, $t8
/* 3834 */ swc1   $f18, 0x7C($sp)
/* 3838 */ lwc1   $f4, 0x10($v0)
/* 383C */ addiu  $t9, $t9, %lo(curvesSegmentDistance)
/* 3840 */ sltiu  $s2, $s2, 0x1
/* 3844 */ mov.s  $f12, $f20
/* 3848 */ mov.s  $f14, $f22
/* 384C */ or     $a3, $s5, $zero
/* 3850 */ jalr   $t9
/* 3854 */ swc1   $f4, 0x80($sp)
/* 3858 */ lwc1   $f6, 0x84($sp)
/* 385C */ lwc1   $f8, 0x88($sp)
/* 3860 */ lwc1   $f10, 0x8C($sp)
/* 3864 */ sub.s  $f0, $f6, $f20
/* 3868 */ sll    $v0, $s2, 2
/* 386C */ addu   $v1, $s6, $v0
/* 3870 */ sub.s  $f2, $f8, $f22
/* 3874 */ mul.s  $f16, $f0, $f0
/* 3878 */ lwc1   $f8, 0x0($v1)
/* 387C */ sub.s  $f12, $f10, $f24
/* 3880 */ mul.s  $f18, $f2, $f2
/* 3884 */ lw     $gp, 0x4C($sp)
/* 3888 */ mul.s  $f6, $f12, $f12
/* 388C */ add.s  $f4, $f16, $f18
/* 3890 */ add.s  $f0, $f4, $f6
/* 3894 */ c.lt.s $f0, $f8
/* 3898 */ nop
/* 389C */ bc1fl  .L38B8
/* 38A0 */ addiu  $s1, $s1, 0x4
/* 38A4 */ swc1   $f0, 0x0($v1)
/* 38A8 */ lw     $t9, 0x1C($s0)
/* 38AC */ addu   $t0, $s7, $v0
/* 38B0 */ sw     $t9, 0x0($t0)
.L38B4:
/* 38B4 */ addiu  $s1, $s1, 0x4
.L38B8:
/* 38B8 */ sll    $t1, $s3, 1
/* 38BC */ or     $s3, $t1, $zero
/* 38C0 */ bne    $s1, $fp, .L37F8
/* 38C4 */ addiu  $s0, $s0, 0x4
/* 38C8 */ lw     $v1, 0xAC($sp)
/* 38CC */ addiu  $v0, $zero, -0x1
/* 38D0 */ ldc1   $f20, 0x10($sp)
/* 38D4 */ beq    $v0, $v1, .L38E4
/* 38D8 */ ldc1   $f22, 0x18($sp)
/* 38DC */ b      .L38FC
/* 38E0 */ or     $v0, $v1, $zero
.L38E4:
/* 38E4 */ lw     $v1, 0xB0($sp)
/* 38E8 */ beql   $v0, $v1, .L38FC
/* 38EC */ addiu  $v0, $zero, -0x1
/* 38F0 */ b      .L38FC
/* 38F4 */ or     $v0, $v1, $zero
/* 38F8 */ addiu  $v0, $zero, -0x1
.L38FC:
/* 38FC */ lw     $ra, 0x54($sp)
/* 3900 */ ldc1   $f24, 0x20($sp)
/* 3904 */ lw     $s0, 0x2C($sp)
/* 3908 */ lw     $s1, 0x30($sp)
/* 390C */ lw     $s2, 0x34($sp)
/* 3910 */ lw     $s3, 0x38($sp)
/* 3914 */ lw     $s4, 0x3C($sp)
/* 3918 */ lw     $s5, 0x40($sp)
/* 391C */ lw     $s6, 0x44($sp)
/* 3920 */ lw     $s7, 0x48($sp)
/* 3924 */ lw     $fp, 0x50($sp)
/* 3928 */ jr     $ra
/* 392C */ addiu  $sp, $sp, 0xB8

# As curvesFindRouteToType, to a point with 1 at 0x34.
# export 25
glabel curvesFindRouteToMarked
/* 3930 */ lui    $gp, 0x0
/* 3934 */ ori    $gp, $gp, 0x0
/* 3938 */ nop
/* 393C */ addiu  $sp, $sp, -0x730
/* 3940 */ sw     $a2, 0x738($sp)
/* 3944 */ or     $a2, $a0, $zero
/* 3948 */ sw     $ra, 0x44($sp)
/* 394C */ sw     $fp, 0x40($sp)
/* 3950 */ sw     $gp, 0x3C($sp)
/* 3954 */ sw     $s7, 0x38($sp)
/* 3958 */ sw     $s6, 0x34($sp)
/* 395C */ sw     $s5, 0x30($sp)
/* 3960 */ sw     $s4, 0x2C($sp)
/* 3964 */ sw     $s3, 0x28($sp)
/* 3968 */ sw     $s2, 0x24($sp)
/* 396C */ sw     $s1, 0x20($sp)
/* 3970 */ sw     $s0, 0x1C($sp)
/* 3974 */ sdc1   $f20, 0x10($sp)
/* 3978 */ sw     $a0, 0x730($sp)
/* 397C */ sw     $a1, 0x734($sp)
/* 3980 */ sw     $a3, 0x73C($sp)
/* 3984 */ bnez   $a2, .L3994
/* 3988 */ nop
/* 398C */ b      .L3ECC
/* 3990 */ addiu  $v0, $zero, -0x1
.L3994:
/* 3994 */ lw     $t9, GOT_text($gp)
/* 3998 */ lw     $a0, 0x14($a2)
/* 399C */ sw     $a2, 0x730($sp)
/* 39A0 */ addiu  $t9, $t9, %lo(curvesFindIndex)
/* 39A4 */ jalr   $t9
/* 39A8 */ addiu  $a1, $sp, 0x6F8
/* 39AC */ lw     $gp, 0x3C($sp)
/* 39B0 */ or     $t0, $zero, $zero
/* 39B4 */ or     $t1, $zero, $zero
/* 39B8 */ lw     $a2, 0x730($sp)
/* 39BC */ addiu  $fp, $sp, 0x6FC
/* 39C0 */ addiu  $s7, $sp, 0x1C0
/* 39C4 */ addiu  $s6, $zero, 0x1
/* 39C8 */ addiu  $s5, $sp, 0x120
/* 39CC */ addiu  $s1, $sp, 0x80
.L39D0:
/* 39D0 */ lw     $t6, 0x1C($a2)
/* 39D4 */ addiu  $v0, $sp, 0x1C0
/* 39D8 */ addiu  $s0, $zero, 0x1
/* 39DC */ bltz   $t6, .L3CD4
/* 39E0 */ addiu  $v1, $sp, 0x6D4
/* 39E4 */ sw     $zero, 0x714($sp)
.L39E8:
/* 39E8 */ addiu  $v0, $v0, 0x4
/* 39EC */ sb     $zero, -0x4($v0)
/* 39F0 */ sb     $zero, -0x3($v0)
/* 39F4 */ sb     $zero, -0x2($v0)
/* 39F8 */ bne    $v0, $v1, .L39E8
/* 39FC */ sb     $zero, -0x1($v0)
/* 3A00 */ lw     $t7, 0x6F8($sp)
/* 3A04 */ lw     $t9, GOT_text($gp)
/* 3A08 */ or     $a1, $fp, $zero
/* 3A0C */ addu   $t8, $s7, $t7
/* 3A10 */ sb     $s6, 0x0($t8)
/* 3A14 */ lw     $a0, 0x1C($a2)
/* 3A18 */ addiu  $t9, $t9, %lo(curvesFindIndex)
/* 3A1C */ sw     $t1, 0x74($sp)
/* 3A20 */ sw     $t0, 0x728($sp)
/* 3A24 */ jalr   $t9
/* 3A28 */ sw     $a2, 0x70($sp)
/* 3A2C */ lw     $t9, 0x730($sp)
/* 3A30 */ lwc1   $f4, 0x8($v0)
/* 3A34 */ lwc1   $f8, 0xC($v0)
/* 3A38 */ lwc1   $f6, 0x8($t9)
/* 3A3C */ lwc1   $f10, 0xC($t9)
/* 3A40 */ lwc1   $f16, 0x10($v0)
/* 3A44 */ sub.s  $f0, $f4, $f6
/* 3A48 */ lwc1   $f18, 0x10($t9)
/* 3A4C */ lw     $t4, 0x6FC($sp)
/* 3A50 */ sub.s  $f2, $f8, $f10
/* 3A54 */ mul.s  $f4, $f0, $f0
/* 3A58 */ lw     $gp, 0x3C($sp)
/* 3A5C */ sub.s  $f12, $f16, $f18
/* 3A60 */ mul.s  $f6, $f2, $f2
/* 3A64 */ sw     $t4, 0x120($sp)
/* 3A68 */ addu   $t5, $s7, $t4
/* 3A6C */ mul.s  $f10, $f12, $f12
/* 3A70 */ add.s  $f8, $f4, $f6
/* 3A74 */ add.s  $f16, $f8, $f10
/* 3A78 */ swc1   $f16, 0x80($sp)
/* 3A7C */ sb     $s6, 0x0($t5)
.L3A80:
/* 3A80 */ blezl  $s0, .L3CBC
/* 3A84 */ sw     $s6, 0x714($sp)
/* 3A88 */ addiu  $s0, $s0, -0x1
/* 3A8C */ sll    $v0, $s0, 2
/* 3A90 */ addu   $t6, $s5, $v0
/* 3A94 */ lw     $t7, 0x0($t6)
/* 3A98 */ lw     $t4, GOT_bss($gp)
/* 3A9C */ addu   $t6, $s1, $v0
/* 3AA0 */ sll    $t9, $t7, 3
/* 3AA4 */ addiu  $t4, $t4, %lo(bss_8)
/* 3AA8 */ addu   $t5, $t9, $t4
/* 3AAC */ sw     $t7, 0x6FC($sp)
/* 3AB0 */ lw     $s2, 0x4($t5)
/* 3AB4 */ lwc1   $f20, 0x0($t6)
/* 3AB8 */ or     $s3, $zero, $zero
/* 3ABC */ lbu    $t7, 0x34($s2)
/* 3AC0 */ or     $s4, $s2, $zero
/* 3AC4 */ bne    $s6, $t7, .L3B08
/* 3AC8 */ nop
/* 3ACC */ lw     $v0, 0x728($sp)
/* 3AD0 */ addiu  $t9, $sp, 0x6E0
/* 3AD4 */ sw     $s6, 0x714($sp)
/* 3AD8 */ sll    $t8, $v0, 2
/* 3ADC */ addu   $t4, $t8, $t9
/* 3AE0 */ swc1   $f20, 0x0($t4)
/* 3AE4 */ lw     $t5, 0x70($sp)
/* 3AE8 */ addiu  $t7, $sp, 0x700
/* 3AEC */ addu   $t8, $t8, $t7
/* 3AF0 */ lw     $t6, 0x1C($t5)
/* 3AF4 */ sw     $t6, 0x0($t8)
/* 3AF8 */ lw     $t9, 0x728($sp)
/* 3AFC */ addiu  $t4, $t9, 0x1
/* 3B00 */ b      .L3CBC
/* 3B04 */ sw     $t4, 0x728($sp)
.L3B08:
/* 3B08 */ lw     $a0, 0x1C($s4)
/* 3B0C */ bltzl  $a0, .L3CA4
/* 3B10 */ addiu  $s3, $s3, 0x4
/* 3B14 */ lw     $t9, GOT_text($gp)
/* 3B18 */ or     $a1, $fp, $zero
/* 3B1C */ addiu  $t9, $t9, %lo(curvesFindIndex)
/* 3B20 */ jalr   $t9
/* 3B24 */ nop
/* 3B28 */ beqz   $v0, .L3CA0
/* 3B2C */ lw     $gp, 0x3C($sp)
/* 3B30 */ lw     $t5, 0x6FC($sp)
/* 3B34 */ slti   $at, $s0, 0x28
/* 3B38 */ addu   $t2, $s7, $t5
/* 3B3C */ lb     $t7, 0x0($t2)
/* 3B40 */ bnel   $t7, $zero, .L3CA4
/* 3B44 */ addiu  $s3, $s3, 0x4
/* 3B48 */ beqz   $at, .L3CA0
/* 3B4C */ or     $a0, $s0, $zero
/* 3B50 */ lwc1   $f18, 0x8($s2)
/* 3B54 */ lwc1   $f4, 0x8($v0)
/* 3B58 */ lwc1   $f6, 0xC($s2)
/* 3B5C */ lwc1   $f8, 0xC($v0)
/* 3B60 */ sub.s  $f0, $f18, $f4
/* 3B64 */ lwc1   $f10, 0x10($s2)
/* 3B68 */ lwc1   $f16, 0x10($v0)
/* 3B6C */ sub.s  $f2, $f6, $f8
/* 3B70 */ mul.s  $f18, $f0, $f0
/* 3B74 */ or     $a2, $zero, $zero
/* 3B78 */ sub.s  $f12, $f10, $f16
/* 3B7C */ mul.s  $f6, $f2, $f2
/* 3B80 */ lwc1   $f16, 0x80($sp)
/* 3B84 */ mul.s  $f10, $f12, $f12
/* 3B88 */ add.s  $f4, $f18, $f20
/* 3B8C */ add.s  $f8, $f4, $f6
/* 3B90 */ blez   $s0, .L3BD0
/* 3B94 */ add.s  $f14, $f8, $f10
/* 3B98 */ c.lt.s $f14, $f16
/* 3B9C */ nop
/* 3BA0 */ bc1fl  .L3BD4
/* 3BA4 */ sll    $t1, $a2, 2
/* 3BA8 */ addiu  $a2, $a2, 0x1
.L3BAC:
/* 3BAC */ slt    $at, $a2, $s0
/* 3BB0 */ beqz   $at, .L3BD0
/* 3BB4 */ sll    $t6, $a2, 2
/* 3BB8 */ addu   $t8, $s1, $t6
/* 3BBC */ lwc1   $f18, 0x0($t8)
/* 3BC0 */ c.lt.s $f14, $f18
/* 3BC4 */ nop
/* 3BC8 */ bc1tl  .L3BAC
/* 3BCC */ addiu  $a2, $a2, 0x1
.L3BD0:
/* 3BD0 */ sll    $t1, $a2, 2
.L3BD4:
/* 3BD4 */ slt    $at, $a2, $s0
/* 3BD8 */ beqz   $at, .L3C88
/* 3BDC */ addu   $t3, $s1, $t1
/* 3BE0 */ subu   $t0, $s0, $a2
/* 3BE4 */ andi   $t9, $t0, 0x3
/* 3BE8 */ negu   $t0, $t9
/* 3BEC */ beqz   $t0, .L3C24
/* 3BF0 */ addu   $a1, $t0, $s0
/* 3BF4 */ sll    $a3, $a0, 2
/* 3BF8 */ addu   $v1, $s5, $a3
/* 3BFC */ addu   $v0, $s1, $a3
.L3C00:
/* 3C00 */ lw     $t4, -0x4($v1)
/* 3C04 */ lwc1   $f4, -0x4($v0)
/* 3C08 */ addiu  $a0, $a0, -0x1
/* 3C0C */ addiu  $v1, $v1, -0x4
/* 3C10 */ addiu  $v0, $v0, -0x4
/* 3C14 */ sw     $t4, 0x4($v1)
/* 3C18 */ bne    $a1, $a0, .L3C00
/* 3C1C */ swc1   $f4, 0x4($v0)
/* 3C20 */ beq    $a2, $a0, .L3C88
.L3C24:
/* 3C24 */ sll    $a3, $a0, 2
/* 3C28 */ sll    $t5, $a2, 2
/* 3C2C */ addiu  $t7, $sp, 0x80
/* 3C30 */ addu   $a1, $t5, $t7
/* 3C34 */ addu   $v1, $s5, $a3
/* 3C38 */ addu   $v0, $s1, $a3
.L3C3C:
/* 3C3C */ lw     $t6, -0x4($v1)
/* 3C40 */ lwc1   $f6, -0x4($v0)
/* 3C44 */ lw     $t8, -0x8($v1)
/* 3C48 */ lwc1   $f8, -0x8($v0)
/* 3C4C */ lw     $t9, -0xC($v1)
/* 3C50 */ lwc1   $f10, -0xC($v0)
/* 3C54 */ lw     $t4, -0x10($v1)
/* 3C58 */ lwc1   $f16, -0x10($v0)
/* 3C5C */ addiu  $v0, $v0, -0x10
/* 3C60 */ addiu  $v1, $v1, -0x10
/* 3C64 */ sw     $t6, 0x10($v1)
/* 3C68 */ swc1   $f6, 0x10($v0)
/* 3C6C */ sw     $t8, 0xC($v1)
/* 3C70 */ swc1   $f8, 0xC($v0)
/* 3C74 */ sw     $t9, 0x8($v1)
/* 3C78 */ swc1   $f10, 0x8($v0)
/* 3C7C */ sw     $t4, 0x4($v1)
/* 3C80 */ bne    $a1, $v0, .L3C3C
/* 3C84 */ swc1   $f16, 0x4($v0)
.L3C88:
/* 3C88 */ swc1   $f14, 0x0($t3)
/* 3C8C */ lw     $t5, 0x6FC($sp)
/* 3C90 */ addu   $t7, $s5, $t1
/* 3C94 */ addiu  $s0, $s0, 0x1
/* 3C98 */ sw     $t5, 0x0($t7)
/* 3C9C */ sb     $s6, 0x0($t2)
.L3CA0:
/* 3CA0 */ addiu  $s3, $s3, 0x4
.L3CA4:
/* 3CA4 */ addiu  $at, $zero, 0x10
/* 3CA8 */ bne    $s3, $at, .L3B08
/* 3CAC */ addiu  $s4, $s4, 0x4
/* 3CB0 */ b      .L3CC0
/* 3CB4 */ lw     $t6, 0x714($sp)
/* 3CB8 */ sw     $s6, 0x714($sp)
.L3CBC:
/* 3CBC */ lw     $t6, 0x714($sp)
.L3CC0:
/* 3CC0 */ beqz   $t6, .L3A80
/* 3CC4 */ nop
/* 3CC8 */ lw     $t1, 0x74($sp)
/* 3CCC */ lw     $t0, 0x728($sp)
/* 3CD0 */ lw     $a2, 0x70($sp)
.L3CD4:
/* 3CD4 */ addiu  $t1, $t1, 0x4
/* 3CD8 */ slti   $at, $t1, 0x10
/* 3CDC */ bnez   $at, .L39D0
/* 3CE0 */ addiu  $a2, $a2, 0x4
/* 3CE4 */ bnez   $t0, .L3CF4
/* 3CE8 */ nop
/* 3CEC */ b      .L3ECC
/* 3CF0 */ addiu  $v0, $zero, -0x1
.L3CF4:
/* 3CF4 */ bne    $t0, $s6, .L3D14
/* 3CF8 */ slti   $at, $t0, 0x2
/* 3CFC */ lw     $t8, 0x730($sp)
/* 3D00 */ lw     $t4, 0x73C($sp)
/* 3D04 */ lw     $t9, 0x14($t8)
/* 3D08 */ sw     $t9, 0x0($t4)
/* 3D0C */ b      .L3ECC
/* 3D10 */ lw     $v0, 0x700($sp)
.L3D14:
/* 3D14 */ bnez   $at, .L3ECC
/* 3D18 */ addiu  $v0, $zero, -0x1
/* 3D1C */ or     $a3, $zero, $zero
/* 3D20 */ blez   $t0, .L3DA0
/* 3D24 */ or     $a2, $zero, $zero
/* 3D28 */ or     $a0, $zero, $zero
/* 3D2C */ addiu  $v0, $sp, 0x700
/* 3D30 */ lw     $t1, 0x73C($sp)
.L3D34:
/* 3D34 */ lw     $t5, 0x0($v0)
/* 3D38 */ lw     $t7, 0x0($t1)
/* 3D3C */ addiu  $a1, $t0, -0x1
/* 3D40 */ slt    $at, $a3, $a1
/* 3D44 */ bnel   $t5, $t7, .L3D8C
/* 3D48 */ addiu  $a3, $a3, 0x1
/* 3D4C */ beqz   $at, .L3D84
/* 3D50 */ or     $t0, $a1, $zero
/* 3D54 */ addiu  $t6, $sp, 0x6E0
/* 3D58 */ addu   $v1, $a0, $t6
.L3D5C:
/* 3D5C */ lw     $t8, 0x4($v0)
/* 3D60 */ lwc1   $f18, 0x4($v1)
/* 3D64 */ addiu  $a3, $a3, 0x1
/* 3D68 */ slt    $at, $a3, $a1
/* 3D6C */ addiu  $a0, $a0, 0x4
/* 3D70 */ addiu  $v0, $v0, 0x4
/* 3D74 */ addiu  $v1, $v1, 0x4
/* 3D78 */ sw     $t8, -0x4($v0)
/* 3D7C */ bnez   $at, .L3D5C
/* 3D80 */ swc1   $f18, -0x4($v1)
.L3D84:
/* 3D84 */ sw     $a1, 0x728($sp)
/* 3D88 */ addiu  $a3, $a3, 0x1
.L3D8C:
/* 3D8C */ slt    $at, $a3, $t0
/* 3D90 */ addiu  $a0, $a0, 0x4
/* 3D94 */ bnez   $at, .L3D34
/* 3D98 */ addiu  $v0, $v0, 0x4
/* 3D9C */ or     $a3, $zero, $zero
.L3DA0:
/* 3DA0 */ lw     $t9, 0x730($sp)
/* 3DA4 */ lw     $t1, 0x73C($sp)
/* 3DA8 */ andi   $t5, $t0, 0x3
/* 3DAC */ lw     $t4, 0x14($t9)
/* 3DB0 */ blez   $t0, .L3EB8
/* 3DB4 */ sw     $t4, 0x0($t1)
/* 3DB8 */ beqz   $t5, .L3E0C
/* 3DBC */ sw     $t0, 0x728($sp)
/* 3DC0 */ sll    $t7, $a3, 2
/* 3DC4 */ addiu  $t6, $sp, 0x6E0
/* 3DC8 */ addu   $v1, $t7, $t6
/* 3DCC */ or     $v0, $t5, $zero
/* 3DD0 */ addiu  $a0, $sp, 0x6E0
.L3DD4:
/* 3DD4 */ sll    $t8, $a2, 2
/* 3DD8 */ addu   $t9, $a0, $t8
/* 3DDC */ lwc1   $f6, 0x0($t9)
/* 3DE0 */ lwc1   $f4, 0x0($v1)
/* 3DE4 */ c.lt.s $f4, $f6
/* 3DE8 */ nop
/* 3DEC */ bc1fl  .L3DFC
/* 3DF0 */ addiu  $a3, $a3, 0x1
/* 3DF4 */ or     $a2, $a3, $zero
/* 3DF8 */ addiu  $a3, $a3, 0x1
.L3DFC:
/* 3DFC */ bne    $v0, $a3, .L3DD4
/* 3E00 */ addiu  $v1, $v1, 0x4
/* 3E04 */ lw     $t4, 0x728($sp)
/* 3E08 */ beq    $a3, $t4, .L3EB8
.L3E0C:
/* 3E0C */ addiu  $a0, $sp, 0x6E0
/* 3E10 */ sll    $t5, $a3, 2
/* 3E14 */ addu   $v1, $a0, $t5
.L3E18:
/* 3E18 */ sll    $t7, $a2, 2
/* 3E1C */ addu   $t6, $a0, $t7
/* 3E20 */ lwc1   $f0, 0x0($t6)
/* 3E24 */ lwc1   $f8, 0x0($v1)
/* 3E28 */ sll    $t8, $a3, 2
/* 3E2C */ addu   $t9, $a0, $t8
/* 3E30 */ c.lt.s $f8, $f0
/* 3E34 */ nop
/* 3E38 */ bc1fl  .L3E4C
/* 3E3C */ lwc1   $f10, 0x4($v1)
/* 3E40 */ or     $a2, $a3, $zero
/* 3E44 */ lwc1   $f0, 0x0($t9)
/* 3E48 */ lwc1   $f10, 0x4($v1)
.L3E4C:
/* 3E4C */ lw     $t8, 0x728($sp)
/* 3E50 */ c.lt.s $f10, $f0
/* 3E54 */ nop
/* 3E58 */ bc1fl  .L3E74
/* 3E5C */ lwc1   $f16, 0x8($v1)
/* 3E60 */ addiu  $a2, $a3, 0x1
/* 3E64 */ sll    $t4, $a2, 2
/* 3E68 */ addu   $t5, $a0, $t4
/* 3E6C */ lwc1   $f0, 0x0($t5)
/* 3E70 */ lwc1   $f16, 0x8($v1)
.L3E74:
/* 3E74 */ c.lt.s $f16, $f0
/* 3E78 */ nop
/* 3E7C */ bc1fl  .L3E98
/* 3E80 */ lwc1   $f18, 0xC($v1)
/* 3E84 */ addiu  $a2, $a3, 0x2
/* 3E88 */ sll    $t7, $a2, 2
/* 3E8C */ addu   $t6, $a0, $t7
/* 3E90 */ lwc1   $f0, 0x0($t6)
/* 3E94 */ lwc1   $f18, 0xC($v1)
.L3E98:
/* 3E98 */ c.lt.s $f18, $f0
/* 3E9C */ nop
/* 3EA0 */ bc1fl  .L3EB0
/* 3EA4 */ addiu  $a3, $a3, 0x4
/* 3EA8 */ addiu  $a2, $a3, 0x3
/* 3EAC */ addiu  $a3, $a3, 0x4
.L3EB0:
/* 3EB0 */ bne    $a3, $t8, .L3E18
/* 3EB4 */ addiu  $v1, $v1, 0x10
.L3EB8:
/* 3EB8 */ sll    $t9, $a2, 2
/* 3EBC */ addiu  $t4, $sp, 0x700
/* 3EC0 */ addu   $t5, $t9, $t4
/* 3EC4 */ b      .L3ECC
/* 3EC8 */ lw     $v0, 0x0($t5)
.L3ECC:
/* 3ECC */ lw     $ra, 0x44($sp)
/* 3ED0 */ ldc1   $f20, 0x10($sp)
/* 3ED4 */ lw     $s0, 0x1C($sp)
/* 3ED8 */ lw     $s1, 0x20($sp)
/* 3EDC */ lw     $s2, 0x24($sp)
/* 3EE0 */ lw     $s3, 0x28($sp)
/* 3EE4 */ lw     $s4, 0x2C($sp)
/* 3EE8 */ lw     $s5, 0x30($sp)
/* 3EEC */ lw     $s6, 0x34($sp)
/* 3EF0 */ lw     $s7, 0x38($sp)
/* 3EF4 */ lw     $fp, 0x40($sp)
/* 3EF8 */ jr     $ra
/* 3EFC */ addiu  $sp, $sp, 0x730

# Nearest point of some types with a free line of sight.
# export 5
glabel curvesFindNearestVisible
/* 3F00 */ lui    $gp, 0x0
/* 3F04 */ ori    $gp, $gp, 0x0
/* 3F08 */ nop
/* 3F0C */ addiu  $sp, $sp, -0x120
/* 3F10 */ lw     $at, GOT_ro($gp)
/* 3F14 */ sdc1   $f28, 0x48($sp)
/* 3F18 */ sw     $s4, 0x64($sp)
/* 3F1C */ lwc1   $f0, %lo(ro_D8)($at)
/* 3F20 */ lui    $at, 0x4120
/* 3F24 */ sw     $s3, 0x60($sp)
/* 3F28 */ sw     $s1, 0x58($sp)
/* 3F2C */ mtc1   $at, $f28
/* 3F30 */ or     $s1, $a0, $zero
/* 3F34 */ addiu  $s3, $sp, 0xF0
/* 3F38 */ or     $s4, $a2, $zero
/* 3F3C */ sw     $ra, 0x7C($sp)
/* 3F40 */ sw     $fp, 0x78($sp)
/* 3F44 */ sw     $gp, 0x74($sp)
/* 3F48 */ sw     $s7, 0x70($sp)
/* 3F4C */ sw     $s6, 0x6C($sp)
/* 3F50 */ sw     $s5, 0x68($sp)
/* 3F54 */ sw     $s2, 0x5C($sp)
/* 3F58 */ sw     $s0, 0x54($sp)
/* 3F5C */ sdc1   $f26, 0x40($sp)
/* 3F60 */ sdc1   $f24, 0x38($sp)
/* 3F64 */ sdc1   $f22, 0x30($sp)
/* 3F68 */ sdc1   $f20, 0x28($sp)
/* 3F6C */ sw     $a1, 0x124($sp)
/* 3F70 */ sw     $a3, 0x12C($sp)
/* 3F74 */ sw     $zero, 0xDC($sp)
/* 3F78 */ sw     $zero, 0xD8($sp)
/* 3F7C */ lwc1   $f4, 0xC($s1)
/* 3F80 */ lw     $t9, GOT_voxWorldToCell($gp)
/* 3F84 */ mov.s  $f24, $f0
/* 3F88 */ swc1   $f4, 0xF0($sp)
/* 3F8C */ lwc1   $f6, 0x10($s1)
/* 3F90 */ mov.s  $f26, $f0
/* 3F94 */ or     $a0, $s3, $zero
/* 3F98 */ add.s  $f8, $f6, $f28
/* 3F9C */ addiu  $a1, $sp, 0xFC
/* 3FA0 */ swc1   $f8, 0xF4($sp)
/* 3FA4 */ lwc1   $f10, 0x14($s1)
/* 3FA8 */ jalr   $t9
/* 3FAC */ swc1   $f10, 0xF8($sp)
/* 3FB0 */ lw     $gp, 0x74($sp)
/* 3FB4 */ sw     $zero, 0xEC($sp)
/* 3FB8 */ lui    $at, 0x3F80
/* 3FBC */ lw     $t6, GOT_bss($gp)
/* 3FC0 */ addiu  $fp, $sp, 0x84
/* 3FC4 */ addiu  $s7, $zero, 0x1
/* 3FC8 */ lw     $t6, %lo(bss_28A8)($t6)
/* 3FCC */ addiu  $s6, $sp, 0xE6
/* 3FD0 */ addiu  $s2, $sp, 0x104
/* 3FD4 */ blezl  $t6, .L4224
/* 3FD8 */ lw     $t7, 0xD8($sp)
/* 3FDC */ lw     $t7, GOT_bss($gp)
/* 3FE0 */ mtc1   $at, $f22
/* 3FE4 */ lw     $s5, 0x130($sp)
/* 3FE8 */ addiu  $t7, $t7, %lo(bss_8)
/* 3FEC */ sw     $t7, 0x80($sp)
.L3FF0:
/* 3FF0 */ lw     $t8, 0x80($sp)
/* 3FF4 */ or     $v0, $zero, $zero
/* 3FF8 */ lw     $s0, 0x4($t8)
/* 3FFC */ lw     $t0, 0x124($sp)
.L4000:
/* 4000 */ sll    $t1, $v0, 2
/* 4004 */ lb     $t9, 0x19($s0)
/* 4008 */ addu   $t2, $t0, $t1
/* 400C */ lw     $t3, 0x0($t2)
/* 4010 */ beql   $t9, $t3, .L4024
/* 4014 */ lwc1   $f16, 0x8($s0)
/* 4018 */ bgtzl  $s4, .L41EC
/* 401C */ addiu  $v0, $v0, 0x1
/* 4020 */ lwc1   $f16, 0x8($s0)
.L4024:
/* 4024 */ lwc1   $f18, 0xC($s1)
/* 4028 */ lwc1   $f4, 0xC($s0)
/* 402C */ lwc1   $f6, 0x10($s1)
/* 4030 */ sub.s  $f20, $f16, $f18
/* 4034 */ lwc1   $f8, 0x10($s0)
/* 4038 */ lwc1   $f10, 0x14($s1)
/* 403C */ sub.s  $f0, $f4, $f6
/* 4040 */ mul.s  $f16, $f20, $f20
/* 4044 */ lw     $t9, GOT_sqrtf($gp)
/* 4048 */ sub.s  $f2, $f8, $f10
/* 404C */ mul.s  $f18, $f0, $f0
/* 4050 */ add.s  $f4, $f16, $f18
/* 4054 */ mul.s  $f6, $f2, $f2
/* 4058 */ jalr   $t9
/* 405C */ add.s  $f12, $f4, $f6
/* 4060 */ c.lt.s $f0, $f24
/* 4064 */ lw     $gp, 0x74($sp)
/* 4068 */ mov.s  $f20, $f0
/* 406C */ bc1fl  .L4120
/* 4070 */ lw     $t7, 0x12C($sp)
/* 4074 */ lwc1   $f8, 0x8($s0)
/* 4078 */ lw     $t9, GOT_voxWorldToCell($gp)
/* 407C */ or     $a0, $s3, $zero
/* 4080 */ swc1   $f8, 0xF0($sp)
/* 4084 */ lwc1   $f10, 0xC($s0)
/* 4088 */ or     $a1, $s2, $zero
/* 408C */ add.s  $f16, $f10, $f28
/* 4090 */ swc1   $f16, 0xF4($sp)
/* 4094 */ lwc1   $f18, 0x10($s0)
/* 4098 */ jalr   $t9
/* 409C */ swc1   $f18, 0xF8($sp)
/* 40A0 */ lw     $gp, 0x74($sp)
/* 40A4 */ or     $a0, $s2, $zero
/* 40A8 */ addiu  $a1, $sp, 0xFC
/* 40AC */ lw     $t9, GOT_voxLineOfSight($gp)
/* 40B0 */ or     $a2, $zero, $zero
/* 40B4 */ or     $a3, $s6, $zero
/* 40B8 */ jalr   $t9
/* 40BC */ sw     $zero, 0x10($sp)
/* 40C0 */ lbu    $t4, 0xE6($sp)
/* 40C4 */ lw     $gp, 0x74($sp)
/* 40C8 */ andi   $t5, $v0, 0xFF
/* 40CC */ beq    $s7, $t4, .L40DC
/* 40D0 */ addiu  $a0, $s1, 0xC
/* 40D4 */ beql   $t5, $zero, .L4120
/* 40D8 */ lw     $t7, 0x12C($sp)
.L40DC:
/* 40DC */ lw     $t9, GOT_hitLinesMove($gp)
/* 40E0 */ mfc1   $a2, $f22
/* 40E4 */ addiu  $t6, $zero, -0x1
/* 40E8 */ sw     $t6, 0x1C($sp)
/* 40EC */ or     $a1, $s3, $zero
/* 40F0 */ or     $a3, $zero, $zero
/* 40F4 */ sw     $fp, 0x10($sp)
/* 40F8 */ sw     $s1, 0x14($sp)
/* 40FC */ sw     $s5, 0x18($sp)
/* 4100 */ sw     $zero, 0x20($sp)
/* 4104 */ jalr   $t9
/* 4108 */ sw     $zero, 0x24($sp)
/* 410C */ bnez   $v0, .L411C
/* 4110 */ lw     $gp, 0x74($sp)
/* 4114 */ mov.s  $f24, $f20
/* 4118 */ sw     $s0, 0xDC($sp)
.L411C:
/* 411C */ lw     $t7, 0x12C($sp)
.L4120:
/* 4120 */ lb     $t8, 0x18($s0)
/* 4124 */ bnel   $t7, $t8, .L41E8
/* 4128 */ or     $v0, $s4, $zero
/* 412C */ c.lt.s $f20, $f26
/* 4130 */ nop
/* 4134 */ bc1fl  .L41E8
/* 4138 */ or     $v0, $s4, $zero
/* 413C */ lwc1   $f4, 0x8($s0)
/* 4140 */ lw     $t9, GOT_voxWorldToCell($gp)
/* 4144 */ or     $a0, $s3, $zero
/* 4148 */ swc1   $f4, 0xF0($sp)
/* 414C */ lwc1   $f6, 0xC($s0)
/* 4150 */ or     $a1, $s2, $zero
/* 4154 */ add.s  $f8, $f6, $f28
/* 4158 */ swc1   $f8, 0xF4($sp)
/* 415C */ lwc1   $f10, 0x10($s0)
/* 4160 */ jalr   $t9
/* 4164 */ swc1   $f10, 0xF8($sp)
/* 4168 */ lw     $gp, 0x74($sp)
/* 416C */ or     $a0, $s2, $zero
/* 4170 */ addiu  $a1, $sp, 0xFC
/* 4174 */ lw     $t9, GOT_voxLineOfSight($gp)
/* 4178 */ or     $a2, $zero, $zero
/* 417C */ or     $a3, $s6, $zero
/* 4180 */ jalr   $t9
/* 4184 */ sw     $zero, 0x10($sp)
/* 4188 */ lbu    $t0, 0xE6($sp)
/* 418C */ lw     $gp, 0x74($sp)
/* 4190 */ andi   $t1, $v0, 0xFF
/* 4194 */ beq    $s7, $t0, .L41A4
/* 4198 */ addiu  $a0, $s1, 0xC
/* 419C */ beql   $t1, $zero, .L41E8
/* 41A0 */ or     $v0, $s4, $zero
.L41A4:
/* 41A4 */ lw     $t9, GOT_hitLinesMove($gp)
/* 41A8 */ mfc1   $a2, $f22
/* 41AC */ addiu  $t2, $zero, -0x1
/* 41B0 */ sw     $t2, 0x1C($sp)
/* 41B4 */ or     $a1, $s3, $zero
/* 41B8 */ or     $a3, $zero, $zero
/* 41BC */ sw     $fp, 0x10($sp)
/* 41C0 */ sw     $s1, 0x14($sp)
/* 41C4 */ sw     $s5, 0x18($sp)
/* 41C8 */ sw     $zero, 0x20($sp)
/* 41CC */ jalr   $t9
/* 41D0 */ sw     $zero, 0x24($sp)
/* 41D4 */ bnez   $v0, .L41E4
/* 41D8 */ lw     $gp, 0x74($sp)
/* 41DC */ mov.s  $f26, $f20
/* 41E0 */ sw     $s0, 0xD8($sp)
.L41E4:
/* 41E4 */ or     $v0, $s4, $zero
.L41E8:
/* 41E8 */ addiu  $v0, $v0, 0x1
.L41EC:
/* 41EC */ slt    $at, $v0, $s4
/* 41F0 */ bnel   $at, $zero, .L4000
/* 41F4 */ lw     $t0, 0x124($sp)
/* 41F8 */ lw     $t6, GOT_bss($gp)
/* 41FC */ lw     $t9, 0xEC($sp)
/* 4200 */ lw     $t4, 0x80($sp)
/* 4204 */ lw     $t6, %lo(bss_28A8)($t6)
/* 4208 */ addiu  $t3, $t9, 0x1
/* 420C */ addiu  $t5, $t4, 0x8
/* 4210 */ slt    $at, $t3, $t6
/* 4214 */ sw     $t5, 0x80($sp)
/* 4218 */ bnez   $at, .L3FF0
/* 421C */ sw     $t3, 0xEC($sp)
/* 4220 */ lw     $t7, 0xD8($sp)
.L4224:
/* 4224 */ addiu  $v0, $zero, -0x1
/* 4228 */ beql   $t7, $zero, .L4238
/* 422C */ lw     $t8, 0xDC($sp)
/* 4230 */ sw     $t7, 0xDC($sp)
/* 4234 */ lw     $t8, 0xDC($sp)
.L4238:
/* 4238 */ ldc1   $f20, 0x28($sp)
/* 423C */ ldc1   $f22, 0x30($sp)
/* 4240 */ beqz   $t8, .L4250
/* 4244 */ ldc1   $f24, 0x38($sp)
/* 4248 */ b      .L4250
/* 424C */ lw     $v0, 0x14($t8)
.L4250:
/* 4250 */ lw     $ra, 0x7C($sp)
/* 4254 */ ldc1   $f26, 0x40($sp)
/* 4258 */ ldc1   $f28, 0x48($sp)
/* 425C */ lw     $s0, 0x54($sp)
/* 4260 */ lw     $s1, 0x58($sp)
/* 4264 */ lw     $s2, 0x5C($sp)
/* 4268 */ lw     $s3, 0x60($sp)
/* 426C */ lw     $s4, 0x64($sp)
/* 4270 */ lw     $s5, 0x68($sp)
/* 4274 */ lw     $s6, 0x6C($sp)
/* 4278 */ lw     $s7, 0x70($sp)
/* 427C */ lw     $fp, 0x78($sp)
/* 4280 */ jr     $ra
/* 4284 */ addiu  $sp, $sp, 0x120

# Starts a movement at the nearest visible point and fills in the curves.
# export 34
glabel curvesMoveStart
/* 4288 */ lui    $gp, 0x0
/* 428C */ ori    $gp, $gp, 0x0
/* 4290 */ nop
/* 4294 */ addiu  $sp, $sp, -0x28
/* 4298 */ sw     $s0, 0x1C($sp)
/* 429C */ or     $s0, $a0, $zero
/* 42A0 */ sw     $ra, 0x24($sp)
/* 42A4 */ sw     $gp, 0x20($sp)
/* 42A8 */ sw     $a1, 0x2C($sp)
/* 42AC */ sw     $a2, 0x30($sp)
/* 42B0 */ sw     $a3, 0x34($sp)
/* 42B4 */ bnez   $s0, .L42C4
/* 42B8 */ lw     $a0, 0x2C($sp)
/* 42BC */ b      .L46F0
/* 42C0 */ addiu  $v0, $zero, 0x1
.L42C4:
/* 42C4 */ lw     $t9, GOT_curvesFindNearestVisible($gp)
/* 42C8 */ addiu  $t6, $zero, 0xC
/* 42CC */ sw     $t6, 0x10($sp)
/* 42D0 */ lw     $a1, 0x34($sp)
/* 42D4 */ addiu  $a2, $zero, 0x1
/* 42D8 */ jalr   $t9
/* 42DC */ lw     $a3, 0x38($sp)
/* 42E0 */ addiu  $at, $zero, -0x1
/* 42E4 */ lw     $gp, 0x20($sp)
/* 42E8 */ beq    $v0, $at, .L46EC
/* 42EC */ or     $a0, $v0, $zero
/* 42F0 */ lw     $t7, 0x80($s0)
/* 42F4 */ beqz   $t7, .L433C
/* 42F8 */ nop
/* 42FC */ lw     $t9, GOT_curvesFind($gp)
/* 4300 */ jalr   $t9
/* 4304 */ nop
/* 4308 */ lw     $gp, 0x20($sp)
/* 430C */ sw     $v0, 0xA0($s0)
/* 4310 */ or     $a0, $v0, $zero
/* 4314 */ lw     $t9, GOT_curvesGetNext($gp)
/* 4318 */ addiu  $a1, $zero, -0x1
/* 431C */ jalr   $t9
/* 4320 */ nop
/* 4324 */ addiu  $at, $zero, -0x1
/* 4328 */ lw     $gp, 0x20($sp)
/* 432C */ bne    $v0, $at, .L433C
/* 4330 */ or     $a0, $v0, $zero
/* 4334 */ b      .L46F0
/* 4338 */ addiu  $v0, $zero, 0x1
.L433C:
/* 433C */ lw     $t9, GOT_curvesFind($gp)
/* 4340 */ jalr   $t9
/* 4344 */ nop
/* 4348 */ lw     $gp, 0x20($sp)
/* 434C */ bnez   $v0, .L4360
/* 4350 */ sw     $v0, 0xA0($s0)
/* 4354 */ sw     $zero, 0xA0($s0)
/* 4358 */ b      .L46F0
/* 435C */ addiu  $v0, $zero, 0x1
.L4360:
/* 4360 */ lw     $t8, 0x80($s0)
/* 4364 */ beqz   $t8, .L438C
/* 4368 */ nop
/* 436C */ lw     $t9, GOT_curvesGetPrevious($gp)
/* 4370 */ lw     $a0, 0xA0($s0)
/* 4374 */ addiu  $a1, $zero, -0x1
/* 4378 */ jalr   $t9
/* 437C */ nop
/* 4380 */ lw     $gp, 0x20($sp)
/* 4384 */ b      .L43A8
/* 4388 */ or     $a0, $v0, $zero
.L438C:
/* 438C */ lw     $t9, GOT_curvesGetNext($gp)
/* 4390 */ lw     $a0, 0xA0($s0)
/* 4394 */ addiu  $a1, $zero, -0x1
/* 4398 */ jalr   $t9
/* 439C */ nop
/* 43A0 */ lw     $gp, 0x20($sp)
/* 43A4 */ or     $a0, $v0, $zero
.L43A8:
/* 43A8 */ addiu  $at, $zero, -0x1
/* 43AC */ bne    $v0, $at, .L43BC
/* 43B0 */ nop
/* 43B4 */ b      .L46F0
/* 43B8 */ addiu  $v0, $zero, 0x1
.L43BC:
/* 43BC */ lw     $t9, GOT_curvesFind($gp)
/* 43C0 */ jalr   $t9
/* 43C4 */ nop
/* 43C8 */ lw     $gp, 0x20($sp)
/* 43CC */ bnez   $v0, .L43E0
/* 43D0 */ sw     $v0, 0xA4($s0)
/* 43D4 */ sw     $zero, 0xA4($s0)
/* 43D8 */ b      .L46F0
/* 43DC */ addiu  $v0, $zero, 0x1
.L43E0:
/* 43E0 */ lw     $t9, 0x80($s0)
/* 43E4 */ lw     $v0, 0x2C($sp)
/* 43E8 */ lw     $v1, 0x2C($sp)
/* 43EC */ beql   $t9, $zero, .L4424
/* 43F0 */ lw     $v0, 0xA0($s0)
/* 43F4 */ lw     $v1, 0xA4($s0)
/* 43F8 */ lwc1   $f6, 0xC($v0)
/* 43FC */ lwc1   $f10, 0x10($v0)
/* 4400 */ lwc1   $f18, 0x14($v0)
/* 4404 */ lwc1   $f4, 0x8($v1)
/* 4408 */ lwc1   $f8, 0xC($v1)
/* 440C */ lwc1   $f16, 0x10($v1)
/* 4410 */ sub.s  $f0, $f4, $f6
/* 4414 */ sub.s  $f2, $f8, $f10
/* 4418 */ b      .L4448
/* 441C */ sub.s  $f14, $f16, $f18
/* 4420 */ lw     $v0, 0xA0($s0)
.L4424:
/* 4424 */ lwc1   $f6, 0xC($v1)
/* 4428 */ lwc1   $f10, 0x10($v1)
/* 442C */ lwc1   $f18, 0x14($v1)
/* 4430 */ lwc1   $f4, 0x8($v0)
/* 4434 */ lwc1   $f8, 0xC($v0)
/* 4438 */ lwc1   $f16, 0x10($v0)
/* 443C */ sub.s  $f0, $f4, $f6
/* 4440 */ sub.s  $f2, $f8, $f10
/* 4444 */ sub.s  $f14, $f16, $f18
.L4448:
/* 4448 */ mul.s  $f4, $f0, $f0
/* 444C */ lw     $t9, GOT_sqrtf($gp)
/* 4450 */ mul.s  $f6, $f2, $f2
/* 4454 */ add.s  $f8, $f4, $f6
/* 4458 */ mul.s  $f10, $f14, $f14
/* 445C */ jalr   $t9
/* 4460 */ add.s  $f12, $f8, $f10
/* 4464 */ lwc1   $f16, 0x30($sp)
/* 4468 */ lw     $gp, 0x20($sp)
/* 446C */ c.lt.s $f16, $f0
/* 4470 */ nop
/* 4474 */ bc1fl  .L4488
/* 4478 */ lw     $v0, 0xA0($s0)
/* 447C */ b      .L46F0
/* 4480 */ addiu  $v0, $zero, 0x1
/* 4484 */ lw     $v0, 0xA0($s0)
.L4488:
/* 4488 */ lw     $t0, 0xA4($s0)
/* 448C */ lwc1   $f18, 0x8($v0)
/* 4490 */ swc1   $f18, 0xB8($s0)
/* 4494 */ lwc1   $f4, 0x8($t0)
/* 4498 */ swc1   $f4, 0xBC($s0)
/* 449C */ lb     $t1, 0x2C($v0)
/* 44A0 */ lw     $t9, GOT_sinCosF_A($gp)
/* 44A4 */ sll    $t2, $t1, 24
/* 44A8 */ jalr   $t9
/* 44AC */ sra    $a0, $t2, 16
/* 44B0 */ lw     $t4, 0xA0($s0)
/* 44B4 */ lw     $gp, 0x20($sp)
/* 44B8 */ lbu    $t5, 0x2E($t4)
/* 44BC */ mtc1   $t5, $f6
/* 44C0 */ bgez   $t5, .L44D8
/* 44C4 */ cvt.s.w $f8, $f6
/* 44C8 */ lui    $at, 0x4F80
/* 44CC */ mtc1   $at, $f10
/* 44D0 */ nop
/* 44D4 */ add.s  $f8, $f8, $f10
.L44D8:
/* 44D8 */ mul.s  $f2, $f0, $f8
/* 44DC */ lw     $t6, 0xA4($s0)
/* 44E0 */ add.s  $f16, $f2, $f2
/* 44E4 */ swc1   $f16, 0xC0($s0)
/* 44E8 */ lb     $t7, 0x2C($t6)
/* 44EC */ lw     $t9, GOT_sinCosF_A($gp)
/* 44F0 */ sll    $t8, $t7, 24
/* 44F4 */ jalr   $t9
/* 44F8 */ sra    $a0, $t8, 16
/* 44FC */ lw     $v1, 0xA4($s0)
/* 4500 */ lw     $gp, 0x20($sp)
/* 4504 */ lui    $at, 0x4F80
/* 4508 */ lbu    $t0, 0x2E($v1)
/* 450C */ mtc1   $t0, $f18
/* 4510 */ bgez   $t0, .L4524
/* 4514 */ cvt.s.w $f4, $f18
/* 4518 */ mtc1   $at, $f6
/* 451C */ nop
/* 4520 */ add.s  $f4, $f4, $f6
.L4524:
/* 4524 */ mul.s  $f2, $f0, $f4
/* 4528 */ lw     $v0, 0xA0($s0)
/* 452C */ add.s  $f10, $f2, $f2
/* 4530 */ swc1   $f10, 0xC4($s0)
/* 4534 */ lwc1   $f8, 0xC($v0)
/* 4538 */ swc1   $f8, 0xD8($s0)
/* 453C */ lwc1   $f16, 0xC($v1)
/* 4540 */ swc1   $f16, 0xDC($s0)
/* 4544 */ lb     $t1, 0x2D($v0)
/* 4548 */ lw     $t9, GOT_sinCosF_A($gp)
/* 454C */ sll    $t2, $t1, 24
/* 4550 */ jalr   $t9
/* 4554 */ sra    $a0, $t2, 16
/* 4558 */ lw     $t4, 0xA0($s0)
/* 455C */ lw     $gp, 0x20($sp)
/* 4560 */ lui    $at, 0x4F80
/* 4564 */ lbu    $t5, 0x2E($t4)
/* 4568 */ mtc1   $t5, $f18
/* 456C */ bgez   $t5, .L4580
/* 4570 */ cvt.s.w $f6, $f18
/* 4574 */ mtc1   $at, $f4
/* 4578 */ nop
/* 457C */ add.s  $f6, $f6, $f4
.L4580:
/* 4580 */ mul.s  $f2, $f0, $f6
/* 4584 */ lw     $t6, 0xA4($s0)
/* 4588 */ add.s  $f10, $f2, $f2
/* 458C */ swc1   $f10, 0xE0($s0)
/* 4590 */ lb     $t7, 0x2D($t6)
/* 4594 */ lw     $t9, GOT_sinCosF_A($gp)
/* 4598 */ sll    $t8, $t7, 24
/* 459C */ jalr   $t9
/* 45A0 */ sra    $a0, $t8, 16
/* 45A4 */ lw     $v1, 0xA4($s0)
/* 45A8 */ lw     $gp, 0x20($sp)
/* 45AC */ lui    $at, 0x4F80
/* 45B0 */ lbu    $t0, 0x2E($v1)
/* 45B4 */ mtc1   $t0, $f8
/* 45B8 */ bgez   $t0, .L45CC
/* 45BC */ cvt.s.w $f16, $f8
/* 45C0 */ mtc1   $at, $f18
/* 45C4 */ nop
/* 45C8 */ add.s  $f16, $f16, $f18
.L45CC:
/* 45CC */ mul.s  $f2, $f0, $f16
/* 45D0 */ lw     $v0, 0xA0($s0)
/* 45D4 */ add.s  $f4, $f2, $f2
/* 45D8 */ swc1   $f4, 0xE4($s0)
/* 45DC */ lwc1   $f6, 0x10($v0)
/* 45E0 */ swc1   $f6, 0xF8($s0)
/* 45E4 */ lwc1   $f10, 0x10($v1)
/* 45E8 */ swc1   $f10, 0xFC($s0)
/* 45EC */ lb     $t1, 0x2C($v0)
/* 45F0 */ lw     $t9, GOT_sinCosF_B($gp)
/* 45F4 */ sll    $t2, $t1, 24
/* 45F8 */ jalr   $t9
/* 45FC */ sra    $a0, $t2, 16
/* 4600 */ lw     $t4, 0xA0($s0)
/* 4604 */ lw     $gp, 0x20($sp)
/* 4608 */ lui    $at, 0x4F80
/* 460C */ lbu    $t5, 0x2E($t4)
/* 4610 */ mtc1   $t5, $f8
/* 4614 */ bgez   $t5, .L4628
/* 4618 */ cvt.s.w $f18, $f8
/* 461C */ mtc1   $at, $f16
/* 4620 */ nop
/* 4624 */ add.s  $f18, $f18, $f16
.L4628:
/* 4628 */ mul.s  $f2, $f0, $f18
/* 462C */ lw     $t6, 0xA4($s0)
/* 4630 */ add.s  $f4, $f2, $f2
/* 4634 */ swc1   $f4, 0x100($s0)
/* 4638 */ lb     $t7, 0x2C($t6)
/* 463C */ lw     $t9, GOT_sinCosF_B($gp)
/* 4640 */ sll    $t8, $t7, 24
/* 4644 */ jalr   $t9
/* 4648 */ sra    $a0, $t8, 16
/* 464C */ lw     $t0, 0xA4($s0)
/* 4650 */ lw     $gp, 0x20($sp)
/* 4654 */ lui    $at, 0x4F80
/* 4658 */ lbu    $t1, 0x2E($t0)
/* 465C */ mtc1   $t1, $f6
/* 4660 */ bgez   $t1, .L4674
/* 4664 */ cvt.s.w $f10, $f6
/* 4668 */ mtc1   $at, $f8
/* 466C */ nop
/* 4670 */ add.s  $f10, $f10, $f8
.L4674:
/* 4674 */ mul.s  $f2, $f0, $f10
/* 4678 */ or     $a0, $s0, $zero
/* 467C */ add.s  $f16, $f2, $f2
/* 4680 */ swc1   $f16, 0x104($s0)
/* 4684 */ lw     $t9, GOT_curvesMoveNext($gp)
/* 4688 */ jalr   $t9
/* 468C */ nop
/* 4690 */ beqz   $v0, .L46A0
/* 4694 */ lw     $gp, 0x20($sp)
/* 4698 */ b      .L46F0
/* 469C */ addiu  $v0, $zero, 0x1
.L46A0:
/* 46A0 */ lw     $t2, GOT_curveEvalHermite($gp)
/* 46A4 */ lw     $t3, GOT_curveCoefHermite($gp)
/* 46A8 */ addiu  $t4, $s0, 0xA8
/* 46AC */ addiu  $t5, $s0, 0xC8
/* 46B0 */ addiu  $t6, $s0, 0xE8
/* 46B4 */ addiu  $t7, $zero, 0x8
/* 46B8 */ sw     $t4, 0x84($s0)
/* 46BC */ sw     $t5, 0x88($s0)
/* 46C0 */ sw     $t6, 0x8C($s0)
/* 46C4 */ sw     $t7, 0x90($s0)
/* 46C8 */ sw     $t2, 0x94($s0)
/* 46CC */ sw     $t3, 0x98($s0)
/* 46D0 */ lw     $t9, GOT_curveMoveInit($gp)
/* 46D4 */ or     $a0, $s0, $zero
/* 46D8 */ jalr   $t9
/* 46DC */ nop
/* 46E0 */ lw     $gp, 0x20($sp)
/* 46E4 */ b      .L46F0
/* 46E8 */ or     $v0, $zero, $zero
.L46EC:
/* 46EC */ addiu  $v0, $zero, 0x1
.L46F0:
/* 46F0 */ lw     $ra, 0x24($sp)
/* 46F4 */ lw     $s0, 0x1C($sp)
/* 46F8 */ addiu  $sp, $sp, 0x28
/* 46FC */ jr     $ra
/* 4700 */ nop

# Goes on to the next point of a movement.
# export 35
glabel curvesMoveNext
/* 4704 */ lui    $gp, 0x0
/* 4708 */ ori    $gp, $gp, 0x0
/* 470C */ nop
/* 4710 */ addiu  $sp, $sp, -0x20
/* 4714 */ sw     $s0, 0x14($sp)
/* 4718 */ or     $s0, $a0, $zero
/* 471C */ sw     $ra, 0x1C($sp)
/* 4720 */ sw     $gp, 0x18($sp)
/* 4724 */ bnel   $s0, $zero, .L4738
/* 4728 */ lw     $v0, 0xA0($s0)
/* 472C */ b      .L4CA0
/* 4730 */ addiu  $v0, $zero, 0x1
/* 4734 */ lw     $v0, 0xA0($s0)
.L4738:
/* 4738 */ beqz   $v0, .L474C
/* 473C */ nop
/* 4740 */ lw     $v1, 0xA4($s0)
/* 4744 */ bnel   $v1, $zero, .L4758
/* 4748 */ sw     $v0, 0x9C($s0)
.L474C:
/* 474C */ b      .L4CA0
/* 4750 */ addiu  $v0, $zero, 0x1
/* 4754 */ sw     $v0, 0x9C($s0)
.L4758:
/* 4758 */ sw     $v1, 0xA0($s0)
/* 475C */ lw     $t9, GOT_memcpy($gp)
/* 4760 */ addiu  $a0, $s0, 0xA8
/* 4764 */ addiu  $a1, $s0, 0xB8
/* 4768 */ jalr   $t9
/* 476C */ addiu  $a2, $zero, 0x10
/* 4770 */ lw     $gp, 0x18($sp)
/* 4774 */ addiu  $a0, $s0, 0xC8
/* 4778 */ addiu  $a1, $s0, 0xD8
/* 477C */ lw     $t9, GOT_memcpy($gp)
/* 4780 */ addiu  $a2, $zero, 0x10
/* 4784 */ jalr   $t9
/* 4788 */ nop
/* 478C */ lw     $gp, 0x18($sp)
/* 4790 */ addiu  $a0, $s0, 0xE8
/* 4794 */ addiu  $a1, $s0, 0xF8
/* 4798 */ lw     $t9, GOT_memcpy($gp)
/* 479C */ addiu  $a2, $zero, 0x10
/* 47A0 */ jalr   $t9
/* 47A4 */ nop
/* 47A8 */ lw     $t6, 0x80($s0)
/* 47AC */ lw     $gp, 0x18($sp)
/* 47B0 */ beqz   $t6, .L47D8
/* 47B4 */ nop
/* 47B8 */ lw     $t9, GOT_curvesGetPrevious($gp)
/* 47BC */ lw     $a0, 0xA0($s0)
/* 47C0 */ addiu  $a1, $zero, -0x1
/* 47C4 */ jalr   $t9
/* 47C8 */ nop
/* 47CC */ lw     $gp, 0x18($sp)
/* 47D0 */ b      .L47F4
/* 47D4 */ or     $a0, $v0, $zero
.L47D8:
/* 47D8 */ lw     $t9, GOT_curvesGetNext($gp)
/* 47DC */ lw     $a0, 0xA0($s0)
/* 47E0 */ addiu  $a1, $zero, -0x1
/* 47E4 */ jalr   $t9
/* 47E8 */ nop
/* 47EC */ lw     $gp, 0x18($sp)
/* 47F0 */ or     $a0, $v0, $zero
.L47F4:
/* 47F4 */ addiu  $at, $zero, -0x1
/* 47F8 */ beql   $v0, $at, .L4C9C
/* 47FC */ sw     $zero, 0xA4($s0)
/* 4800 */ lw     $t9, GOT_curvesFind($gp)
/* 4804 */ jalr   $t9
/* 4808 */ nop
/* 480C */ lw     $gp, 0x18($sp)
/* 4810 */ beqz   $v0, .L4C9C
/* 4814 */ sw     $v0, 0xA4($s0)
/* 4818 */ lw     $t7, 0x80($s0)
/* 481C */ beql   $t7, $zero, .L4A34
/* 4820 */ lw     $v0, 0xA0($s0)
/* 4824 */ lw     $v0, 0xA0($s0)
/* 4828 */ lw     $t8, 0x9C($s0)
/* 482C */ lwc1   $f4, 0x8($v0)
/* 4830 */ swc1   $f4, 0xB8($s0)
/* 4834 */ lwc1   $f6, 0x8($t8)
/* 4838 */ swc1   $f6, 0xBC($s0)
/* 483C */ lb     $t9, 0x2C($v0)
/* 4840 */ sll    $t0, $t9, 24
/* 4844 */ lw     $t9, GOT_sinCosF_A($gp)
/* 4848 */ sra    $a0, $t0, 16
/* 484C */ jalr   $t9
/* 4850 */ nop
/* 4854 */ lw     $t2, 0xA0($s0)
/* 4858 */ lw     $gp, 0x18($sp)
/* 485C */ lbu    $t3, 0x2E($t2)
/* 4860 */ mtc1   $t3, $f8
/* 4864 */ bgez   $t3, .L487C
/* 4868 */ cvt.s.w $f10, $f8
/* 486C */ lui    $at, 0x4F80
/* 4870 */ mtc1   $at, $f16
/* 4874 */ nop
/* 4878 */ add.s  $f10, $f10, $f16
.L487C:
/* 487C */ mul.s  $f2, $f0, $f10
/* 4880 */ lw     $t4, 0x9C($s0)
/* 4884 */ add.s  $f18, $f2, $f2
/* 4888 */ swc1   $f18, 0xC0($s0)
/* 488C */ lb     $t5, 0x2C($t4)
/* 4890 */ lw     $t9, GOT_sinCosF_A($gp)
/* 4894 */ sll    $t6, $t5, 24
/* 4898 */ jalr   $t9
/* 489C */ sra    $a0, $t6, 16
/* 48A0 */ lw     $v1, 0x9C($s0)
/* 48A4 */ lw     $gp, 0x18($sp)
/* 48A8 */ lui    $at, 0x4F80
/* 48AC */ lbu    $t8, 0x2E($v1)
/* 48B0 */ mtc1   $t8, $f4
/* 48B4 */ bgez   $t8, .L48C8
/* 48B8 */ cvt.s.w $f6, $f4
/* 48BC */ mtc1   $at, $f8
/* 48C0 */ nop
/* 48C4 */ add.s  $f6, $f6, $f8
.L48C8:
/* 48C8 */ mul.s  $f2, $f0, $f6
/* 48CC */ lw     $v0, 0xA0($s0)
/* 48D0 */ add.s  $f16, $f2, $f2
/* 48D4 */ swc1   $f16, 0xC4($s0)
/* 48D8 */ lwc1   $f10, 0xC($v0)
/* 48DC */ swc1   $f10, 0xD8($s0)
/* 48E0 */ lwc1   $f18, 0xC($v1)
/* 48E4 */ swc1   $f18, 0xDC($s0)
/* 48E8 */ lb     $t9, 0x2D($v0)
/* 48EC */ sll    $t0, $t9, 24
/* 48F0 */ lw     $t9, GOT_sinCosF_A($gp)
/* 48F4 */ sra    $a0, $t0, 16
/* 48F8 */ jalr   $t9
/* 48FC */ nop
/* 4900 */ lw     $t2, 0xA0($s0)
/* 4904 */ lw     $gp, 0x18($sp)
/* 4908 */ lui    $at, 0x4F80
/* 490C */ lbu    $t3, 0x2E($t2)
/* 4910 */ mtc1   $t3, $f4
/* 4914 */ bgez   $t3, .L4928
/* 4918 */ cvt.s.w $f8, $f4
/* 491C */ mtc1   $at, $f6
/* 4920 */ nop
/* 4924 */ add.s  $f8, $f8, $f6
.L4928:
/* 4928 */ mul.s  $f2, $f0, $f8
/* 492C */ lw     $t4, 0x9C($s0)
/* 4930 */ add.s  $f16, $f2, $f2
/* 4934 */ swc1   $f16, 0xE0($s0)
/* 4938 */ lb     $t5, 0x2D($t4)
/* 493C */ lw     $t9, GOT_sinCosF_A($gp)
/* 4940 */ sll    $t6, $t5, 24
/* 4944 */ jalr   $t9
/* 4948 */ sra    $a0, $t6, 16
/* 494C */ lw     $v1, 0x9C($s0)
/* 4950 */ lw     $gp, 0x18($sp)
/* 4954 */ lui    $at, 0x4F80
/* 4958 */ lbu    $t8, 0x2E($v1)
/* 495C */ mtc1   $t8, $f10
/* 4960 */ bgez   $t8, .L4974
/* 4964 */ cvt.s.w $f18, $f10
/* 4968 */ mtc1   $at, $f4
/* 496C */ nop
/* 4970 */ add.s  $f18, $f18, $f4
.L4974:
/* 4974 */ mul.s  $f2, $f0, $f18
/* 4978 */ lw     $v0, 0xA0($s0)
/* 497C */ add.s  $f6, $f2, $f2
/* 4980 */ swc1   $f6, 0xE4($s0)
/* 4984 */ lwc1   $f8, 0x10($v0)
/* 4988 */ swc1   $f8, 0xF8($s0)
/* 498C */ lwc1   $f16, 0x10($v1)
/* 4990 */ swc1   $f16, 0xFC($s0)
/* 4994 */ lb     $t9, 0x2C($v0)
/* 4998 */ sll    $t0, $t9, 24
/* 499C */ lw     $t9, GOT_sinCosF_B($gp)
/* 49A0 */ sra    $a0, $t0, 16
/* 49A4 */ jalr   $t9
/* 49A8 */ nop
/* 49AC */ lw     $t2, 0xA0($s0)
/* 49B0 */ lw     $gp, 0x18($sp)
/* 49B4 */ lui    $at, 0x4F80
/* 49B8 */ lbu    $t3, 0x2E($t2)
/* 49BC */ mtc1   $t3, $f10
/* 49C0 */ bgez   $t3, .L49D4
/* 49C4 */ cvt.s.w $f4, $f10
/* 49C8 */ mtc1   $at, $f18
/* 49CC */ nop
/* 49D0 */ add.s  $f4, $f4, $f18
.L49D4:
/* 49D4 */ mul.s  $f2, $f0, $f4
/* 49D8 */ lw     $t4, 0x9C($s0)
/* 49DC */ add.s  $f6, $f2, $f2
/* 49E0 */ swc1   $f6, 0x100($s0)
/* 49E4 */ lb     $t5, 0x2C($t4)
/* 49E8 */ lw     $t9, GOT_sinCosF_B($gp)
/* 49EC */ sll    $t6, $t5, 24
/* 49F0 */ jalr   $t9
/* 49F4 */ sra    $a0, $t6, 16
/* 49F8 */ lw     $t8, 0x9C($s0)
/* 49FC */ lw     $gp, 0x18($sp)
/* 4A00 */ lui    $at, 0x4F80
/* 4A04 */ lbu    $t9, 0x2E($t8)
/* 4A08 */ mtc1   $t9, $f8
/* 4A0C */ bgez   $t9, .L4A20
/* 4A10 */ cvt.s.w $f16, $f8
/* 4A14 */ mtc1   $at, $f10
/* 4A18 */ nop
/* 4A1C */ add.s  $f16, $f16, $f10
.L4A20:
/* 4A20 */ mul.s  $f2, $f0, $f16
/* 4A24 */ add.s  $f18, $f2, $f2
/* 4A28 */ b      .L4C2C
/* 4A2C */ swc1   $f18, 0x104($s0)
/* 4A30 */ lw     $v0, 0xA0($s0)
.L4A34:
/* 4A34 */ lw     $t0, 0xA4($s0)
/* 4A38 */ lwc1   $f4, 0x8($v0)
/* 4A3C */ swc1   $f4, 0xB8($s0)
/* 4A40 */ lwc1   $f6, 0x8($t0)
/* 4A44 */ swc1   $f6, 0xBC($s0)
/* 4A48 */ lb     $t1, 0x2C($v0)
/* 4A4C */ lw     $t9, GOT_sinCosF_A($gp)
/* 4A50 */ sll    $t2, $t1, 24
/* 4A54 */ jalr   $t9
/* 4A58 */ sra    $a0, $t2, 16
/* 4A5C */ lw     $t4, 0xA0($s0)
/* 4A60 */ lw     $gp, 0x18($sp)
/* 4A64 */ lbu    $t5, 0x2E($t4)
/* 4A68 */ mtc1   $t5, $f8
/* 4A6C */ bgez   $t5, .L4A84
/* 4A70 */ cvt.s.w $f10, $f8
/* 4A74 */ lui    $at, 0x4F80
/* 4A78 */ mtc1   $at, $f16
/* 4A7C */ nop
/* 4A80 */ add.s  $f10, $f10, $f16
.L4A84:
/* 4A84 */ mul.s  $f2, $f0, $f10
/* 4A88 */ lw     $t6, 0xA4($s0)
/* 4A8C */ add.s  $f18, $f2, $f2
/* 4A90 */ swc1   $f18, 0xC0($s0)
/* 4A94 */ lb     $t7, 0x2C($t6)
/* 4A98 */ lw     $t9, GOT_sinCosF_A($gp)
/* 4A9C */ sll    $t8, $t7, 24
/* 4AA0 */ jalr   $t9
/* 4AA4 */ sra    $a0, $t8, 16
/* 4AA8 */ lw     $v1, 0xA4($s0)
/* 4AAC */ lw     $gp, 0x18($sp)
/* 4AB0 */ lui    $at, 0x4F80
/* 4AB4 */ lbu    $t0, 0x2E($v1)
/* 4AB8 */ mtc1   $t0, $f4
/* 4ABC */ bgez   $t0, .L4AD0
/* 4AC0 */ cvt.s.w $f6, $f4
/* 4AC4 */ mtc1   $at, $f8
/* 4AC8 */ nop
/* 4ACC */ add.s  $f6, $f6, $f8
.L4AD0:
/* 4AD0 */ mul.s  $f2, $f0, $f6
/* 4AD4 */ lw     $v0, 0xA0($s0)
/* 4AD8 */ add.s  $f16, $f2, $f2
/* 4ADC */ swc1   $f16, 0xC4($s0)
/* 4AE0 */ lwc1   $f10, 0xC($v0)
/* 4AE4 */ swc1   $f10, 0xD8($s0)
/* 4AE8 */ lwc1   $f18, 0xC($v1)
/* 4AEC */ swc1   $f18, 0xDC($s0)
/* 4AF0 */ lb     $t1, 0x2D($v0)
/* 4AF4 */ lw     $t9, GOT_sinCosF_A($gp)
/* 4AF8 */ sll    $t2, $t1, 24
/* 4AFC */ jalr   $t9
/* 4B00 */ sra    $a0, $t2, 16
/* 4B04 */ lw     $t4, 0xA0($s0)
/* 4B08 */ lw     $gp, 0x18($sp)
/* 4B0C */ lui    $at, 0x4F80
/* 4B10 */ lbu    $t5, 0x2E($t4)
/* 4B14 */ mtc1   $t5, $f4
/* 4B18 */ bgez   $t5, .L4B2C
/* 4B1C */ cvt.s.w $f8, $f4
/* 4B20 */ mtc1   $at, $f6
/* 4B24 */ nop
/* 4B28 */ add.s  $f8, $f8, $f6
.L4B2C:
/* 4B2C */ mul.s  $f2, $f0, $f8
/* 4B30 */ lw     $t6, 0xA4($s0)
/* 4B34 */ add.s  $f16, $f2, $f2
/* 4B38 */ swc1   $f16, 0xE0($s0)
/* 4B3C */ lb     $t7, 0x2D($t6)
/* 4B40 */ lw     $t9, GOT_sinCosF_A($gp)
/* 4B44 */ sll    $t8, $t7, 24
/* 4B48 */ jalr   $t9
/* 4B4C */ sra    $a0, $t8, 16
/* 4B50 */ lw     $v1, 0xA4($s0)
/* 4B54 */ lw     $gp, 0x18($sp)
/* 4B58 */ lui    $at, 0x4F80
/* 4B5C */ lbu    $t0, 0x2E($v1)
/* 4B60 */ mtc1   $t0, $f10
/* 4B64 */ bgez   $t0, .L4B78
/* 4B68 */ cvt.s.w $f18, $f10
/* 4B6C */ mtc1   $at, $f4
/* 4B70 */ nop
/* 4B74 */ add.s  $f18, $f18, $f4
.L4B78:
/* 4B78 */ mul.s  $f2, $f0, $f18
/* 4B7C */ lw     $v0, 0xA0($s0)
/* 4B80 */ add.s  $f6, $f2, $f2
/* 4B84 */ swc1   $f6, 0xE4($s0)
/* 4B88 */ lwc1   $f8, 0x10($v0)
/* 4B8C */ swc1   $f8, 0xF8($s0)
/* 4B90 */ lwc1   $f16, 0x10($v1)
/* 4B94 */ swc1   $f16, 0xFC($s0)
/* 4B98 */ lb     $t1, 0x2C($v0)
/* 4B9C */ lw     $t9, GOT_sinCosF_B($gp)
/* 4BA0 */ sll    $t2, $t1, 24
/* 4BA4 */ jalr   $t9
/* 4BA8 */ sra    $a0, $t2, 16
/* 4BAC */ lw     $t4, 0xA0($s0)
/* 4BB0 */ lw     $gp, 0x18($sp)
/* 4BB4 */ lui    $at, 0x4F80
/* 4BB8 */ lbu    $t5, 0x2E($t4)
/* 4BBC */ mtc1   $t5, $f10
/* 4BC0 */ bgez   $t5, .L4BD4
/* 4BC4 */ cvt.s.w $f4, $f10
/* 4BC8 */ mtc1   $at, $f18
/* 4BCC */ nop
/* 4BD0 */ add.s  $f4, $f4, $f18
.L4BD4:
/* 4BD4 */ mul.s  $f2, $f0, $f4
/* 4BD8 */ lw     $t6, 0xA4($s0)
/* 4BDC */ add.s  $f6, $f2, $f2
/* 4BE0 */ swc1   $f6, 0x100($s0)
/* 4BE4 */ lb     $t7, 0x2C($t6)
/* 4BE8 */ lw     $t9, GOT_sinCosF_B($gp)
/* 4BEC */ sll    $t8, $t7, 24
/* 4BF0 */ jalr   $t9
/* 4BF4 */ sra    $a0, $t8, 16
/* 4BF8 */ lw     $t0, 0xA4($s0)
/* 4BFC */ lw     $gp, 0x18($sp)
/* 4C00 */ lui    $at, 0x4F80
/* 4C04 */ lbu    $t1, 0x2E($t0)
/* 4C08 */ mtc1   $t1, $f8
/* 4C0C */ bgez   $t1, .L4C20
/* 4C10 */ cvt.s.w $f16, $f8
/* 4C14 */ mtc1   $at, $f10
/* 4C18 */ nop
/* 4C1C */ add.s  $f16, $f16, $f10
.L4C20:
/* 4C20 */ mul.s  $f2, $f0, $f16
/* 4C24 */ add.s  $f18, $f2, $f2
/* 4C28 */ swc1   $f18, 0x104($s0)
.L4C2C:
/* 4C2C */ lw     $t2, 0x90($s0)
/* 4C30 */ beql   $t2, $zero, .L4C50
/* 4C34 */ lw     $t3, 0x80($s0)
/* 4C38 */ lw     $t9, GOT_curveMoveMeasure($gp)
/* 4C3C */ or     $a0, $s0, $zero
/* 4C40 */ jalr   $t9
/* 4C44 */ nop
/* 4C48 */ lw     $gp, 0x18($sp)
/* 4C4C */ lw     $t3, 0x80($s0)
.L4C50:
/* 4C50 */ beqz   $t3, .L4C78
/* 4C54 */ nop
/* 4C58 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 4C5C */ or     $a0, $s0, $zero
/* 4C60 */ lui    $a1, 0xBF80
/* 4C64 */ jalr   $t9
/* 4C68 */ nop
/* 4C6C */ lw     $gp, 0x18($sp)
/* 4C70 */ b      .L4CA0
/* 4C74 */ or     $v0, $zero, $zero
.L4C78:
/* 4C78 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 4C7C */ or     $a0, $s0, $zero
/* 4C80 */ lui    $a1, 0x3F80
/* 4C84 */ jalr   $t9
/* 4C88 */ nop
/* 4C8C */ lw     $gp, 0x18($sp)
/* 4C90 */ b      .L4CA0
/* 4C94 */ or     $v0, $zero, $zero
/* 4C98 */ sw     $zero, 0xA4($s0)
.L4C9C:
/* 4C9C */ addiu  $v0, $zero, 0x1
.L4CA0:
/* 4CA0 */ lw     $ra, 0x1C($sp)
/* 4CA4 */ lw     $s0, 0x14($sp)
/* 4CA8 */ addiu  $sp, $sp, 0x20
/* 4CAC */ jr     $ra
/* 4CB0 */ nop

# Changes the direction of a movement.
# export 36
glabel curvesMoveTurn
/* 4CB4 */ lui    $gp, 0x0
/* 4CB8 */ ori    $gp, $gp, 0x0
/* 4CBC */ nop
/* 4CC0 */ addiu  $sp, $sp, -0x28
/* 4CC4 */ sw     $s0, 0x14($sp)
/* 4CC8 */ or     $s0, $a0, $zero
/* 4CCC */ sw     $ra, 0x1C($sp)
/* 4CD0 */ sw     $gp, 0x18($sp)
/* 4CD4 */ or     $a2, $a1, $zero
/* 4CD8 */ lw     $t6, 0x80($s0)
/* 4CDC */ bnel   $a2, $t6, .L4CF0
/* 4CE0 */ lw     $v0, 0xA0($s0)
/* 4CE4 */ b      .L4F94
/* 4CE8 */ or     $v0, $zero, $zero
/* 4CEC */ lw     $v0, 0xA0($s0)
.L4CF0:
/* 4CF0 */ beqz   $v0, .L4D04
/* 4CF4 */ nop
/* 4CF8 */ lw     $a1, 0x9C($s0)
/* 4CFC */ bnel   $a1, $zero, .L4D10
/* 4D00 */ lwc1   $f4, 0x0($s0)
.L4D04:
/* 4D04 */ b      .L4F94
/* 4D08 */ addiu  $v0, $zero, 0x1
/* 4D0C */ lwc1   $f4, 0x0($s0)
.L4D10:
/* 4D10 */ swc1   $f4, 0x24($sp)
/* 4D14 */ lw     $t7, 0xA4($s0)
/* 4D18 */ sw     $a2, 0x80($s0)
/* 4D1C */ sw     $a1, 0xA4($s0)
/* 4D20 */ sw     $t7, 0x9C($s0)
/* 4D24 */ lwc1   $f6, 0x8($v0)
/* 4D28 */ swc1   $f6, 0xB8($s0)
/* 4D2C */ lwc1   $f8, 0x8($a1)
/* 4D30 */ swc1   $f8, 0xBC($s0)
/* 4D34 */ lb     $t8, 0x2C($v0)
/* 4D38 */ sll    $t9, $t8, 24
/* 4D3C */ sra    $a0, $t9, 16
/* 4D40 */ lw     $t9, GOT_sinCosF_A($gp)
/* 4D44 */ jalr   $t9
/* 4D48 */ nop
/* 4D4C */ lw     $t1, 0xA0($s0)
/* 4D50 */ lw     $gp, 0x18($sp)
/* 4D54 */ lbu    $t2, 0x2E($t1)
/* 4D58 */ mtc1   $t2, $f10
/* 4D5C */ bgez   $t2, .L4D74
/* 4D60 */ cvt.s.w $f16, $f10
/* 4D64 */ lui    $at, 0x4F80
/* 4D68 */ mtc1   $at, $f18
/* 4D6C */ nop
/* 4D70 */ add.s  $f16, $f16, $f18
.L4D74:
/* 4D74 */ mul.s  $f2, $f0, $f16
/* 4D78 */ lw     $t3, 0xA4($s0)
/* 4D7C */ add.s  $f4, $f2, $f2
/* 4D80 */ swc1   $f4, 0xC0($s0)
/* 4D84 */ lb     $t4, 0x2C($t3)
/* 4D88 */ lw     $t9, GOT_sinCosF_A($gp)
/* 4D8C */ sll    $t5, $t4, 24
/* 4D90 */ jalr   $t9
/* 4D94 */ sra    $a0, $t5, 16
/* 4D98 */ lw     $v1, 0xA4($s0)
/* 4D9C */ lw     $gp, 0x18($sp)
/* 4DA0 */ lui    $at, 0x4F80
/* 4DA4 */ lbu    $t7, 0x2E($v1)
/* 4DA8 */ mtc1   $t7, $f6
/* 4DAC */ bgez   $t7, .L4DC0
/* 4DB0 */ cvt.s.w $f8, $f6
/* 4DB4 */ mtc1   $at, $f10
/* 4DB8 */ nop
/* 4DBC */ add.s  $f8, $f8, $f10
.L4DC0:
/* 4DC0 */ mul.s  $f2, $f0, $f8
/* 4DC4 */ lw     $v0, 0xA0($s0)
/* 4DC8 */ add.s  $f18, $f2, $f2
/* 4DCC */ swc1   $f18, 0xC4($s0)
/* 4DD0 */ lwc1   $f16, 0xC($v0)
/* 4DD4 */ swc1   $f16, 0xD8($s0)
/* 4DD8 */ lwc1   $f4, 0xC($v1)
/* 4DDC */ swc1   $f4, 0xDC($s0)
/* 4DE0 */ lb     $t8, 0x2D($v0)
/* 4DE4 */ sll    $t9, $t8, 24
/* 4DE8 */ sra    $a0, $t9, 16
/* 4DEC */ lw     $t9, GOT_sinCosF_A($gp)
/* 4DF0 */ jalr   $t9
/* 4DF4 */ nop
/* 4DF8 */ lw     $t1, 0xA0($s0)
/* 4DFC */ lw     $gp, 0x18($sp)
/* 4E00 */ lui    $at, 0x4F80
/* 4E04 */ lbu    $t2, 0x2E($t1)
/* 4E08 */ mtc1   $t2, $f6
/* 4E0C */ bgez   $t2, .L4E20
/* 4E10 */ cvt.s.w $f10, $f6
/* 4E14 */ mtc1   $at, $f8
/* 4E18 */ nop
/* 4E1C */ add.s  $f10, $f10, $f8
.L4E20:
/* 4E20 */ mul.s  $f2, $f0, $f10
/* 4E24 */ lw     $t3, 0xA4($s0)
/* 4E28 */ add.s  $f18, $f2, $f2
/* 4E2C */ swc1   $f18, 0xE0($s0)
/* 4E30 */ lb     $t4, 0x2D($t3)
/* 4E34 */ lw     $t9, GOT_sinCosF_A($gp)
/* 4E38 */ sll    $t5, $t4, 24
/* 4E3C */ jalr   $t9
/* 4E40 */ sra    $a0, $t5, 16
/* 4E44 */ lw     $v1, 0xA4($s0)
/* 4E48 */ lw     $gp, 0x18($sp)
/* 4E4C */ lui    $at, 0x4F80
/* 4E50 */ lbu    $t7, 0x2E($v1)
/* 4E54 */ mtc1   $t7, $f16
/* 4E58 */ bgez   $t7, .L4E6C
/* 4E5C */ cvt.s.w $f4, $f16
/* 4E60 */ mtc1   $at, $f6
/* 4E64 */ nop
/* 4E68 */ add.s  $f4, $f4, $f6
.L4E6C:
/* 4E6C */ mul.s  $f2, $f0, $f4
/* 4E70 */ lw     $v0, 0xA0($s0)
/* 4E74 */ add.s  $f8, $f2, $f2
/* 4E78 */ swc1   $f8, 0xE4($s0)
/* 4E7C */ lwc1   $f10, 0x10($v0)
/* 4E80 */ swc1   $f10, 0xF8($s0)
/* 4E84 */ lwc1   $f18, 0x10($v1)
/* 4E88 */ swc1   $f18, 0xFC($s0)
/* 4E8C */ lb     $t8, 0x2C($v0)
/* 4E90 */ sll    $t9, $t8, 24
/* 4E94 */ sra    $a0, $t9, 16
/* 4E98 */ lw     $t9, GOT_sinCosF_B($gp)
/* 4E9C */ jalr   $t9
/* 4EA0 */ nop
/* 4EA4 */ lw     $t1, 0xA0($s0)
/* 4EA8 */ lw     $gp, 0x18($sp)
/* 4EAC */ lui    $at, 0x4F80
/* 4EB0 */ lbu    $t2, 0x2E($t1)
/* 4EB4 */ mtc1   $t2, $f16
/* 4EB8 */ bgez   $t2, .L4ECC
/* 4EBC */ cvt.s.w $f6, $f16
/* 4EC0 */ mtc1   $at, $f4
/* 4EC4 */ nop
/* 4EC8 */ add.s  $f6, $f6, $f4
.L4ECC:
/* 4ECC */ mul.s  $f2, $f0, $f6
/* 4ED0 */ lw     $t3, 0xA4($s0)
/* 4ED4 */ add.s  $f8, $f2, $f2
/* 4ED8 */ swc1   $f8, 0x100($s0)
/* 4EDC */ lb     $t4, 0x2C($t3)
/* 4EE0 */ lw     $t9, GOT_sinCosF_B($gp)
/* 4EE4 */ sll    $t5, $t4, 24
/* 4EE8 */ jalr   $t9
/* 4EEC */ sra    $a0, $t5, 16
/* 4EF0 */ lw     $t7, 0xA4($s0)
/* 4EF4 */ lw     $gp, 0x18($sp)
/* 4EF8 */ lui    $at, 0x4F80
/* 4EFC */ lbu    $t8, 0x2E($t7)
/* 4F00 */ mtc1   $t8, $f10
/* 4F04 */ bgez   $t8, .L4F18
/* 4F08 */ cvt.s.w $f18, $f10
/* 4F0C */ mtc1   $at, $f16
/* 4F10 */ nop
/* 4F14 */ add.s  $f18, $f18, $f16
.L4F18:
/* 4F18 */ mul.s  $f2, $f0, $f18
/* 4F1C */ or     $a0, $s0, $zero
/* 4F20 */ add.s  $f4, $f2, $f2
/* 4F24 */ swc1   $f4, 0x104($s0)
/* 4F28 */ lw     $t9, GOT_curvesMoveNext($gp)
/* 4F2C */ jalr   $t9
/* 4F30 */ nop
/* 4F34 */ beqz   $v0, .L4F44
/* 4F38 */ lw     $gp, 0x18($sp)
/* 4F3C */ b      .L4F94
/* 4F40 */ addiu  $v0, $zero, 0x1
.L4F44:
/* 4F44 */ lw     $t9, GOT_curveEvalHermite($gp)
/* 4F48 */ lw     $t0, GOT_curveCoefHermite($gp)
/* 4F4C */ addiu  $t1, $s0, 0xA8
/* 4F50 */ addiu  $t2, $s0, 0xC8
/* 4F54 */ addiu  $t3, $s0, 0xE8
/* 4F58 */ addiu  $t4, $zero, 0x8
/* 4F5C */ sw     $t1, 0x84($s0)
/* 4F60 */ sw     $t2, 0x88($s0)
/* 4F64 */ sw     $t3, 0x8C($s0)
/* 4F68 */ sw     $t4, 0x90($s0)
/* 4F6C */ sw     $t9, 0x94($s0)
/* 4F70 */ sw     $t0, 0x98($s0)
/* 4F74 */ lw     $t9, GOT_curveMoveInit($gp)
/* 4F78 */ or     $a0, $s0, $zero
/* 4F7C */ jalr   $t9
/* 4F80 */ nop
/* 4F84 */ lwc1   $f6, 0x24($sp)
/* 4F88 */ lw     $gp, 0x18($sp)
/* 4F8C */ or     $v0, $zero, $zero
/* 4F90 */ swc1   $f6, 0x0($s0)
.L4F94:
/* 4F94 */ lw     $ra, 0x1C($sp)
/* 4F98 */ lw     $s0, 0x14($sp)
/* 4F9C */ addiu  $sp, $sp, 0x28
/* 4FA0 */ jr     $ra
/* 4FA4 */ nop

# Replaces the point after the next one.
# export 37
glabel curvesMoveSetNext
/* 4FA8 */ lui    $gp, 0x0
/* 4FAC */ ori    $gp, $gp, 0x0
/* 4FB0 */ nop
/* 4FB4 */ addiu  $sp, $sp, -0x20
/* 4FB8 */ sw     $s0, 0x14($sp)
/* 4FBC */ or     $s0, $a0, $zero
/* 4FC0 */ sw     $ra, 0x1C($sp)
/* 4FC4 */ sw     $gp, 0x18($sp)
/* 4FC8 */ beql   $a1, $zero, .L50D4
/* 4FCC */ lw     $ra, 0x1C($sp)
/* 4FD0 */ lw     $t6, 0xA4($s0)
/* 4FD4 */ beql   $a1, $t6, .L50D4
/* 4FD8 */ lw     $ra, 0x1C($sp)
/* 4FDC */ sw     $a1, 0xA4($s0)
/* 4FE0 */ lwc1   $f4, 0x8($a1)
/* 4FE4 */ swc1   $f4, 0xBC($s0)
/* 4FE8 */ lb     $t7, 0x2C($a1)
/* 4FEC */ lw     $t9, GOT_sinCosF_A($gp)
/* 4FF0 */ sll    $t8, $t7, 24
/* 4FF4 */ jalr   $t9
/* 4FF8 */ sra    $a0, $t8, 16
/* 4FFC */ lw     $v0, 0xA4($s0)
/* 5000 */ lw     $gp, 0x18($sp)
/* 5004 */ lui    $at, 0x4F80
/* 5008 */ lbu    $t0, 0x2E($v0)
/* 500C */ mtc1   $t0, $f6
/* 5010 */ bgez   $t0, .L5024
/* 5014 */ cvt.s.w $f8, $f6
/* 5018 */ mtc1   $at, $f10
/* 501C */ nop
/* 5020 */ add.s  $f8, $f8, $f10
.L5024:
/* 5024 */ mul.s  $f2, $f0, $f8
/* 5028 */ add.s  $f16, $f2, $f2
/* 502C */ swc1   $f16, 0xC4($s0)
/* 5030 */ lwc1   $f18, 0xC($v0)
/* 5034 */ swc1   $f18, 0xDC($s0)
/* 5038 */ lb     $t1, 0x2D($v0)
/* 503C */ lw     $t9, GOT_sinCosF_A($gp)
/* 5040 */ sll    $t2, $t1, 24
/* 5044 */ jalr   $t9
/* 5048 */ sra    $a0, $t2, 16
/* 504C */ lw     $v0, 0xA4($s0)
/* 5050 */ lw     $gp, 0x18($sp)
/* 5054 */ lui    $at, 0x4F80
/* 5058 */ lbu    $t4, 0x2E($v0)
/* 505C */ mtc1   $t4, $f4
/* 5060 */ bgez   $t4, .L5074
/* 5064 */ cvt.s.w $f6, $f4
/* 5068 */ mtc1   $at, $f10
/* 506C */ nop
/* 5070 */ add.s  $f6, $f6, $f10
.L5074:
/* 5074 */ mul.s  $f2, $f0, $f6
/* 5078 */ add.s  $f8, $f2, $f2
/* 507C */ swc1   $f8, 0xE4($s0)
/* 5080 */ lwc1   $f16, 0x10($v0)
/* 5084 */ swc1   $f16, 0xFC($s0)
/* 5088 */ lb     $t5, 0x2C($v0)
/* 508C */ lw     $t9, GOT_sinCosF_B($gp)
/* 5090 */ sll    $t6, $t5, 24
/* 5094 */ jalr   $t9
/* 5098 */ sra    $a0, $t6, 16
/* 509C */ lw     $t8, 0xA4($s0)
/* 50A0 */ lw     $gp, 0x18($sp)
/* 50A4 */ lui    $at, 0x4F80
/* 50A8 */ lbu    $t9, 0x2E($t8)
/* 50AC */ mtc1   $t9, $f18
/* 50B0 */ bgez   $t9, .L50C4
/* 50B4 */ cvt.s.w $f4, $f18
/* 50B8 */ mtc1   $at, $f10
/* 50BC */ nop
/* 50C0 */ add.s  $f4, $f4, $f10
.L50C4:
/* 50C4 */ mul.s  $f2, $f0, $f4
/* 50C8 */ add.s  $f6, $f2, $f2
/* 50CC */ swc1   $f6, 0x104($s0)
/* 50D0 */ lw     $ra, 0x1C($sp)
.L50D4:
/* 50D4 */ lw     $s0, 0x14($sp)
/* 50D8 */ addiu  $sp, $sp, 0x20
/* 50DC */ jr     $ra
/* 50E0 */ nop

# As curvesMoveNext, but takes the given one of the links.
# export 38
glabel curvesMoveNextChoice
/* 50E4 */ lui    $gp, 0x0
/* 50E8 */ ori    $gp, $gp, 0x0
/* 50EC */ nop
/* 50F0 */ addiu  $sp, $sp, -0x20
/* 50F4 */ sw     $s0, 0x14($sp)
/* 50F8 */ or     $s0, $a0, $zero
/* 50FC */ sw     $ra, 0x1C($sp)
/* 5100 */ sw     $gp, 0x18($sp)
/* 5104 */ sw     $a1, 0x24($sp)
/* 5108 */ bnel   $s0, $zero, .L511C
/* 510C */ lw     $v0, 0xA0($s0)
/* 5110 */ b      .L5684
/* 5114 */ addiu  $v0, $zero, 0x1
/* 5118 */ lw     $v0, 0xA0($s0)
.L511C:
/* 511C */ beqz   $v0, .L5130
/* 5120 */ nop
/* 5124 */ lw     $v1, 0xA4($s0)
/* 5128 */ bnel   $v1, $zero, .L513C
/* 512C */ sw     $v0, 0x9C($s0)
.L5130:
/* 5130 */ b      .L5684
/* 5134 */ addiu  $v0, $zero, 0x1
/* 5138 */ sw     $v0, 0x9C($s0)
.L513C:
/* 513C */ sw     $v1, 0xA0($s0)
/* 5140 */ lw     $t9, GOT_memcpy($gp)
/* 5144 */ addiu  $a0, $s0, 0xA8
/* 5148 */ addiu  $a1, $s0, 0xB8
/* 514C */ jalr   $t9
/* 5150 */ addiu  $a2, $zero, 0x10
/* 5154 */ lw     $gp, 0x18($sp)
/* 5158 */ addiu  $a0, $s0, 0xC8
/* 515C */ addiu  $a1, $s0, 0xD8
/* 5160 */ lw     $t9, GOT_memcpy($gp)
/* 5164 */ addiu  $a2, $zero, 0x10
/* 5168 */ jalr   $t9
/* 516C */ nop
/* 5170 */ lw     $gp, 0x18($sp)
/* 5174 */ addiu  $a0, $s0, 0xE8
/* 5178 */ addiu  $a1, $s0, 0xF8
/* 517C */ lw     $t9, GOT_memcpy($gp)
/* 5180 */ addiu  $a2, $zero, 0x10
/* 5184 */ jalr   $t9
/* 5188 */ nop
/* 518C */ lw     $t6, 0x80($s0)
/* 5190 */ lw     $gp, 0x18($sp)
/* 5194 */ beqz   $t6, .L51BC
/* 5198 */ nop
/* 519C */ lw     $t9, GOT_curvesGetPreviousChoice($gp)
/* 51A0 */ lw     $a0, 0xA0($s0)
/* 51A4 */ addiu  $a1, $zero, -0x1
/* 51A8 */ jalr   $t9
/* 51AC */ lw     $a2, 0x24($sp)
/* 51B0 */ lw     $gp, 0x18($sp)
/* 51B4 */ b      .L51D8
/* 51B8 */ or     $a0, $v0, $zero
.L51BC:
/* 51BC */ lw     $t9, GOT_curvesGetNextChoice($gp)
/* 51C0 */ lw     $a0, 0xA0($s0)
/* 51C4 */ addiu  $a1, $zero, -0x1
/* 51C8 */ jalr   $t9
/* 51CC */ lw     $a2, 0x24($sp)
/* 51D0 */ lw     $gp, 0x18($sp)
/* 51D4 */ or     $a0, $v0, $zero
.L51D8:
/* 51D8 */ addiu  $at, $zero, -0x1
/* 51DC */ beql   $v0, $at, .L5680
/* 51E0 */ sw     $zero, 0xA4($s0)
/* 51E4 */ lw     $t9, GOT_curvesFind($gp)
/* 51E8 */ jalr   $t9
/* 51EC */ nop
/* 51F0 */ lw     $gp, 0x18($sp)
/* 51F4 */ beqz   $v0, .L5680
/* 51F8 */ sw     $v0, 0xA4($s0)
/* 51FC */ lw     $t7, 0x80($s0)
/* 5200 */ beql   $t7, $zero, .L5418
/* 5204 */ lw     $v0, 0xA0($s0)
/* 5208 */ lw     $v0, 0xA0($s0)
/* 520C */ lw     $t8, 0x9C($s0)
/* 5210 */ lwc1   $f4, 0x8($v0)
/* 5214 */ swc1   $f4, 0xB8($s0)
/* 5218 */ lwc1   $f6, 0x8($t8)
/* 521C */ swc1   $f6, 0xBC($s0)
/* 5220 */ lb     $t9, 0x2C($v0)
/* 5224 */ sll    $t0, $t9, 24
/* 5228 */ lw     $t9, GOT_sinCosF_A($gp)
/* 522C */ sra    $a0, $t0, 16
/* 5230 */ jalr   $t9
/* 5234 */ nop
/* 5238 */ lw     $t2, 0xA0($s0)
/* 523C */ lw     $gp, 0x18($sp)
/* 5240 */ lbu    $t3, 0x2E($t2)
/* 5244 */ mtc1   $t3, $f8
/* 5248 */ bgez   $t3, .L5260
/* 524C */ cvt.s.w $f10, $f8
/* 5250 */ lui    $at, 0x4F80
/* 5254 */ mtc1   $at, $f16
/* 5258 */ nop
/* 525C */ add.s  $f10, $f10, $f16
.L5260:
/* 5260 */ mul.s  $f2, $f0, $f10
/* 5264 */ lw     $t4, 0x9C($s0)
/* 5268 */ add.s  $f18, $f2, $f2
/* 526C */ swc1   $f18, 0xC0($s0)
/* 5270 */ lb     $t5, 0x2C($t4)
/* 5274 */ lw     $t9, GOT_sinCosF_A($gp)
/* 5278 */ sll    $t6, $t5, 24
/* 527C */ jalr   $t9
/* 5280 */ sra    $a0, $t6, 16
/* 5284 */ lw     $v1, 0x9C($s0)
/* 5288 */ lw     $gp, 0x18($sp)
/* 528C */ lui    $at, 0x4F80
/* 5290 */ lbu    $t8, 0x2E($v1)
/* 5294 */ mtc1   $t8, $f4
/* 5298 */ bgez   $t8, .L52AC
/* 529C */ cvt.s.w $f6, $f4
/* 52A0 */ mtc1   $at, $f8
/* 52A4 */ nop
/* 52A8 */ add.s  $f6, $f6, $f8
.L52AC:
/* 52AC */ mul.s  $f2, $f0, $f6
/* 52B0 */ lw     $v0, 0xA0($s0)
/* 52B4 */ add.s  $f16, $f2, $f2
/* 52B8 */ swc1   $f16, 0xC4($s0)
/* 52BC */ lwc1   $f10, 0xC($v0)
/* 52C0 */ swc1   $f10, 0xD8($s0)
/* 52C4 */ lwc1   $f18, 0xC($v1)
/* 52C8 */ swc1   $f18, 0xDC($s0)
/* 52CC */ lb     $t9, 0x2D($v0)
/* 52D0 */ sll    $t0, $t9, 24
/* 52D4 */ lw     $t9, GOT_sinCosF_A($gp)
/* 52D8 */ sra    $a0, $t0, 16
/* 52DC */ jalr   $t9
/* 52E0 */ nop
/* 52E4 */ lw     $t2, 0xA0($s0)
/* 52E8 */ lw     $gp, 0x18($sp)
/* 52EC */ lui    $at, 0x4F80
/* 52F0 */ lbu    $t3, 0x2E($t2)
/* 52F4 */ mtc1   $t3, $f4
/* 52F8 */ bgez   $t3, .L530C
/* 52FC */ cvt.s.w $f8, $f4
/* 5300 */ mtc1   $at, $f6
/* 5304 */ nop
/* 5308 */ add.s  $f8, $f8, $f6
.L530C:
/* 530C */ mul.s  $f2, $f0, $f8
/* 5310 */ lw     $t4, 0x9C($s0)
/* 5314 */ add.s  $f16, $f2, $f2
/* 5318 */ swc1   $f16, 0xE0($s0)
/* 531C */ lb     $t5, 0x2D($t4)
/* 5320 */ lw     $t9, GOT_sinCosF_A($gp)
/* 5324 */ sll    $t6, $t5, 24
/* 5328 */ jalr   $t9
/* 532C */ sra    $a0, $t6, 16
/* 5330 */ lw     $v1, 0x9C($s0)
/* 5334 */ lw     $gp, 0x18($sp)
/* 5338 */ lui    $at, 0x4F80
/* 533C */ lbu    $t8, 0x2E($v1)
/* 5340 */ mtc1   $t8, $f10
/* 5344 */ bgez   $t8, .L5358
/* 5348 */ cvt.s.w $f18, $f10
/* 534C */ mtc1   $at, $f4
/* 5350 */ nop
/* 5354 */ add.s  $f18, $f18, $f4
.L5358:
/* 5358 */ mul.s  $f2, $f0, $f18
/* 535C */ lw     $v0, 0xA0($s0)
/* 5360 */ add.s  $f6, $f2, $f2
/* 5364 */ swc1   $f6, 0xE4($s0)
/* 5368 */ lwc1   $f8, 0x10($v0)
/* 536C */ swc1   $f8, 0xF8($s0)
/* 5370 */ lwc1   $f16, 0x10($v1)
/* 5374 */ swc1   $f16, 0xFC($s0)
/* 5378 */ lb     $t9, 0x2C($v0)
/* 537C */ sll    $t0, $t9, 24
/* 5380 */ lw     $t9, GOT_sinCosF_B($gp)
/* 5384 */ sra    $a0, $t0, 16
/* 5388 */ jalr   $t9
/* 538C */ nop
/* 5390 */ lw     $t2, 0xA0($s0)
/* 5394 */ lw     $gp, 0x18($sp)
/* 5398 */ lui    $at, 0x4F80
/* 539C */ lbu    $t3, 0x2E($t2)
/* 53A0 */ mtc1   $t3, $f10
/* 53A4 */ bgez   $t3, .L53B8
/* 53A8 */ cvt.s.w $f4, $f10
/* 53AC */ mtc1   $at, $f18
/* 53B0 */ nop
/* 53B4 */ add.s  $f4, $f4, $f18
.L53B8:
/* 53B8 */ mul.s  $f2, $f0, $f4
/* 53BC */ lw     $t4, 0x9C($s0)
/* 53C0 */ add.s  $f6, $f2, $f2
/* 53C4 */ swc1   $f6, 0x100($s0)
/* 53C8 */ lb     $t5, 0x2C($t4)
/* 53CC */ lw     $t9, GOT_sinCosF_B($gp)
/* 53D0 */ sll    $t6, $t5, 24
/* 53D4 */ jalr   $t9
/* 53D8 */ sra    $a0, $t6, 16
/* 53DC */ lw     $t8, 0x9C($s0)
/* 53E0 */ lw     $gp, 0x18($sp)
/* 53E4 */ lui    $at, 0x4F80
/* 53E8 */ lbu    $t9, 0x2E($t8)
/* 53EC */ mtc1   $t9, $f8
/* 53F0 */ bgez   $t9, .L5404
/* 53F4 */ cvt.s.w $f16, $f8
/* 53F8 */ mtc1   $at, $f10
/* 53FC */ nop
/* 5400 */ add.s  $f16, $f16, $f10
.L5404:
/* 5404 */ mul.s  $f2, $f0, $f16
/* 5408 */ add.s  $f18, $f2, $f2
/* 540C */ b      .L5610
/* 5410 */ swc1   $f18, 0x104($s0)
/* 5414 */ lw     $v0, 0xA0($s0)
.L5418:
/* 5418 */ lw     $t0, 0xA4($s0)
/* 541C */ lwc1   $f4, 0x8($v0)
/* 5420 */ swc1   $f4, 0xB8($s0)
/* 5424 */ lwc1   $f6, 0x8($t0)
/* 5428 */ swc1   $f6, 0xBC($s0)
/* 542C */ lb     $t1, 0x2C($v0)
/* 5430 */ lw     $t9, GOT_sinCosF_A($gp)
/* 5434 */ sll    $t2, $t1, 24
/* 5438 */ jalr   $t9
/* 543C */ sra    $a0, $t2, 16
/* 5440 */ lw     $t4, 0xA0($s0)
/* 5444 */ lw     $gp, 0x18($sp)
/* 5448 */ lbu    $t5, 0x2E($t4)
/* 544C */ mtc1   $t5, $f8
/* 5450 */ bgez   $t5, .L5468
/* 5454 */ cvt.s.w $f10, $f8
/* 5458 */ lui    $at, 0x4F80
/* 545C */ mtc1   $at, $f16
/* 5460 */ nop
/* 5464 */ add.s  $f10, $f10, $f16
.L5468:
/* 5468 */ mul.s  $f2, $f0, $f10
/* 546C */ lw     $t6, 0xA4($s0)
/* 5470 */ add.s  $f18, $f2, $f2
/* 5474 */ swc1   $f18, 0xC0($s0)
/* 5478 */ lb     $t7, 0x2C($t6)
/* 547C */ lw     $t9, GOT_sinCosF_A($gp)
/* 5480 */ sll    $t8, $t7, 24
/* 5484 */ jalr   $t9
/* 5488 */ sra    $a0, $t8, 16
/* 548C */ lw     $v1, 0xA4($s0)
/* 5490 */ lw     $gp, 0x18($sp)
/* 5494 */ lui    $at, 0x4F80
/* 5498 */ lbu    $t0, 0x2E($v1)
/* 549C */ mtc1   $t0, $f4
/* 54A0 */ bgez   $t0, .L54B4
/* 54A4 */ cvt.s.w $f6, $f4
/* 54A8 */ mtc1   $at, $f8
/* 54AC */ nop
/* 54B0 */ add.s  $f6, $f6, $f8
.L54B4:
/* 54B4 */ mul.s  $f2, $f0, $f6
/* 54B8 */ lw     $v0, 0xA0($s0)
/* 54BC */ add.s  $f16, $f2, $f2
/* 54C0 */ swc1   $f16, 0xC4($s0)
/* 54C4 */ lwc1   $f10, 0xC($v0)
/* 54C8 */ swc1   $f10, 0xD8($s0)
/* 54CC */ lwc1   $f18, 0xC($v1)
/* 54D0 */ swc1   $f18, 0xDC($s0)
/* 54D4 */ lb     $t1, 0x2D($v0)
/* 54D8 */ lw     $t9, GOT_sinCosF_A($gp)
/* 54DC */ sll    $t2, $t1, 24
/* 54E0 */ jalr   $t9
/* 54E4 */ sra    $a0, $t2, 16
/* 54E8 */ lw     $t4, 0xA0($s0)
/* 54EC */ lw     $gp, 0x18($sp)
/* 54F0 */ lui    $at, 0x4F80
/* 54F4 */ lbu    $t5, 0x2E($t4)
/* 54F8 */ mtc1   $t5, $f4
/* 54FC */ bgez   $t5, .L5510
/* 5500 */ cvt.s.w $f8, $f4
/* 5504 */ mtc1   $at, $f6
/* 5508 */ nop
/* 550C */ add.s  $f8, $f8, $f6
.L5510:
/* 5510 */ mul.s  $f2, $f0, $f8
/* 5514 */ lw     $t6, 0xA4($s0)
/* 5518 */ add.s  $f16, $f2, $f2
/* 551C */ swc1   $f16, 0xE0($s0)
/* 5520 */ lb     $t7, 0x2D($t6)
/* 5524 */ lw     $t9, GOT_sinCosF_A($gp)
/* 5528 */ sll    $t8, $t7, 24
/* 552C */ jalr   $t9
/* 5530 */ sra    $a0, $t8, 16
/* 5534 */ lw     $v1, 0xA4($s0)
/* 5538 */ lw     $gp, 0x18($sp)
/* 553C */ lui    $at, 0x4F80
/* 5540 */ lbu    $t0, 0x2E($v1)
/* 5544 */ mtc1   $t0, $f10
/* 5548 */ bgez   $t0, .L555C
/* 554C */ cvt.s.w $f18, $f10
/* 5550 */ mtc1   $at, $f4
/* 5554 */ nop
/* 5558 */ add.s  $f18, $f18, $f4
.L555C:
/* 555C */ mul.s  $f2, $f0, $f18
/* 5560 */ lw     $v0, 0xA0($s0)
/* 5564 */ add.s  $f6, $f2, $f2
/* 5568 */ swc1   $f6, 0xE4($s0)
/* 556C */ lwc1   $f8, 0x10($v0)
/* 5570 */ swc1   $f8, 0xF8($s0)
/* 5574 */ lwc1   $f16, 0x10($v1)
/* 5578 */ swc1   $f16, 0xFC($s0)
/* 557C */ lb     $t1, 0x2C($v0)
/* 5580 */ lw     $t9, GOT_sinCosF_B($gp)
/* 5584 */ sll    $t2, $t1, 24
/* 5588 */ jalr   $t9
/* 558C */ sra    $a0, $t2, 16
/* 5590 */ lw     $t4, 0xA0($s0)
/* 5594 */ lw     $gp, 0x18($sp)
/* 5598 */ lui    $at, 0x4F80
/* 559C */ lbu    $t5, 0x2E($t4)
/* 55A0 */ mtc1   $t5, $f10
/* 55A4 */ bgez   $t5, .L55B8
/* 55A8 */ cvt.s.w $f4, $f10
/* 55AC */ mtc1   $at, $f18
/* 55B0 */ nop
/* 55B4 */ add.s  $f4, $f4, $f18
.L55B8:
/* 55B8 */ mul.s  $f2, $f0, $f4
/* 55BC */ lw     $t6, 0xA4($s0)
/* 55C0 */ add.s  $f6, $f2, $f2
/* 55C4 */ swc1   $f6, 0x100($s0)
/* 55C8 */ lb     $t7, 0x2C($t6)
/* 55CC */ lw     $t9, GOT_sinCosF_B($gp)
/* 55D0 */ sll    $t8, $t7, 24
/* 55D4 */ jalr   $t9
/* 55D8 */ sra    $a0, $t8, 16
/* 55DC */ lw     $t0, 0xA4($s0)
/* 55E0 */ lw     $gp, 0x18($sp)
/* 55E4 */ lui    $at, 0x4F80
/* 55E8 */ lbu    $t1, 0x2E($t0)
/* 55EC */ mtc1   $t1, $f8
/* 55F0 */ bgez   $t1, .L5604
/* 55F4 */ cvt.s.w $f16, $f8
/* 55F8 */ mtc1   $at, $f10
/* 55FC */ nop
/* 5600 */ add.s  $f16, $f16, $f10
.L5604:
/* 5604 */ mul.s  $f2, $f0, $f16
/* 5608 */ add.s  $f18, $f2, $f2
/* 560C */ swc1   $f18, 0x104($s0)
.L5610:
/* 5610 */ lw     $t2, 0x90($s0)
/* 5614 */ beql   $t2, $zero, .L5634
/* 5618 */ lw     $t3, 0x80($s0)
/* 561C */ lw     $t9, GOT_curveMoveMeasure($gp)
/* 5620 */ or     $a0, $s0, $zero
/* 5624 */ jalr   $t9
/* 5628 */ nop
/* 562C */ lw     $gp, 0x18($sp)
/* 5630 */ lw     $t3, 0x80($s0)
.L5634:
/* 5634 */ beqz   $t3, .L565C
/* 5638 */ nop
/* 563C */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 5640 */ or     $a0, $s0, $zero
/* 5644 */ lui    $a1, 0xBF80
/* 5648 */ jalr   $t9
/* 564C */ nop
/* 5650 */ lw     $gp, 0x18($sp)
/* 5654 */ b      .L5684
/* 5658 */ or     $v0, $zero, $zero
.L565C:
/* 565C */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 5660 */ or     $a0, $s0, $zero
/* 5664 */ lui    $a1, 0x3F80
/* 5668 */ jalr   $t9
/* 566C */ nop
/* 5670 */ lw     $gp, 0x18($sp)
/* 5674 */ b      .L5684
/* 5678 */ or     $v0, $zero, $zero
/* 567C */ sw     $zero, 0xA4($s0)
.L5680:
/* 5680 */ addiu  $v0, $zero, 0x1
.L5684:
/* 5684 */ lw     $ra, 0x1C($sp)
/* 5688 */ lw     $s0, 0x14($sp)
/* 568C */ addiu  $sp, $sp, 0x20
/* 5690 */ jr     $ra
/* 5694 */ nop

# The given forward link, or a random one with -1.
# export 39
glabel curvesGetNextChoice
/* 5698 */ lui    $gp, 0x0
/* 569C */ ori    $gp, $gp, 0x0
/* 56A0 */ nop
/* 56A4 */ addiu  $sp, $sp, -0x50
/* 56A8 */ sw     $s1, 0x1C($sp)
/* 56AC */ sw     $s0, 0x18($sp)
/* 56B0 */ or     $s0, $a0, $zero
/* 56B4 */ or     $s1, $a2, $zero
/* 56B8 */ sw     $ra, 0x24($sp)
/* 56BC */ sw     $gp, 0x20($sp)
/* 56C0 */ or     $t1, $zero, $zero
/* 56C4 */ addiu  $v1, $zero, 0x1
/* 56C8 */ or     $a3, $zero, $zero
/* 56CC */ or     $t0, $s0, $zero
/* 56D0 */ addiu  $a2, $sp, 0x40
/* 56D4 */ addiu  $a0, $zero, 0x10
.L56D8:
/* 56D8 */ lw     $v0, 0x1C($t0)
/* 56DC */ addiu  $a3, $a3, 0x4
/* 56E0 */ addiu  $t0, $t0, 0x4
/* 56E4 */ bltz   $v0, .L5710
/* 56E8 */ sll    $t2, $v1, 1
/* 56EC */ lb     $t6, 0x1B($s0)
/* 56F0 */ and    $t7, $t6, $v1
/* 56F4 */ bnez   $t7, .L5710
/* 56F8 */ nop
/* 56FC */ beq    $a1, $v0, .L5710
/* 5700 */ sll    $t8, $t1, 2
/* 5704 */ addu   $t9, $a2, $t8
/* 5708 */ sw     $v0, 0x0($t9)
/* 570C */ addiu  $t1, $t1, 0x1
.L5710:
/* 5710 */ bne    $a3, $a0, .L56D8
/* 5714 */ or     $v1, $t2, $zero
/* 5718 */ beqz   $t1, .L5764
/* 571C */ addiu  $a1, $t1, -0x1
/* 5720 */ slt    $at, $a1, $s1
/* 5724 */ beqz   $at, .L5730
/* 5728 */ addiu  $v0, $zero, -0x1
/* 572C */ or     $s1, $a1, $zero
.L5730:
/* 5730 */ bnel   $s1, $v0, .L5758
/* 5734 */ sll    $t3, $s1, 2
/* 5738 */ lw     $t9, GOT_mathRnd($gp)
/* 573C */ or     $a0, $zero, $zero
/* 5740 */ jalr   $t9
/* 5744 */ nop
/* 5748 */ lw     $gp, 0x20($sp)
/* 574C */ addiu  $a2, $sp, 0x40
/* 5750 */ or     $s1, $v0, $zero
/* 5754 */ sll    $t3, $s1, 2
.L5758:
/* 5758 */ addu   $t4, $a2, $t3
/* 575C */ b      .L5768
/* 5760 */ lw     $v0, 0x0($t4)
.L5764:
/* 5764 */ addiu  $v0, $zero, -0x1
.L5768:
/* 5768 */ lw     $ra, 0x24($sp)
/* 576C */ lw     $s0, 0x18($sp)
/* 5770 */ lw     $s1, 0x1C($sp)
/* 5774 */ jr     $ra
/* 5778 */ addiu  $sp, $sp, 0x50

# The given backward link, or a random one with -1.
# export 40
glabel curvesGetPreviousChoice
/* 577C */ lui    $gp, 0x0
/* 5780 */ ori    $gp, $gp, 0x0
/* 5784 */ nop
/* 5788 */ addiu  $sp, $sp, -0x50
/* 578C */ sw     $s1, 0x1C($sp)
/* 5790 */ sw     $s0, 0x18($sp)
/* 5794 */ or     $s0, $a0, $zero
/* 5798 */ or     $s1, $a2, $zero
/* 579C */ sw     $ra, 0x24($sp)
/* 57A0 */ sw     $gp, 0x20($sp)
/* 57A4 */ or     $t1, $zero, $zero
/* 57A8 */ addiu  $v1, $zero, 0x1
/* 57AC */ or     $a3, $zero, $zero
/* 57B0 */ or     $t0, $s0, $zero
/* 57B4 */ addiu  $a2, $sp, 0x40
/* 57B8 */ addiu  $a0, $zero, 0x10
.L57BC:
/* 57BC */ lw     $v0, 0x1C($t0)
/* 57C0 */ addiu  $a3, $a3, 0x4
/* 57C4 */ addiu  $t0, $t0, 0x4
/* 57C8 */ bltz   $v0, .L57F4
/* 57CC */ sll    $t2, $v1, 1
/* 57D0 */ lb     $t6, 0x1B($s0)
/* 57D4 */ and    $t7, $t6, $v1
/* 57D8 */ beqz   $t7, .L57F4
/* 57DC */ nop
/* 57E0 */ beq    $a1, $v0, .L57F4
/* 57E4 */ sll    $t8, $t1, 2
/* 57E8 */ addu   $t9, $a2, $t8
/* 57EC */ sw     $v0, 0x0($t9)
/* 57F0 */ addiu  $t1, $t1, 0x1
.L57F4:
/* 57F4 */ bne    $a3, $a0, .L57BC
/* 57F8 */ or     $v1, $t2, $zero
/* 57FC */ beqz   $t1, .L5848
/* 5800 */ addiu  $a1, $t1, -0x1
/* 5804 */ slt    $at, $a1, $s1
/* 5808 */ beqz   $at, .L5814
/* 580C */ addiu  $v0, $zero, -0x1
/* 5810 */ or     $s1, $a1, $zero
.L5814:
/* 5814 */ bnel   $s1, $v0, .L583C
/* 5818 */ sll    $t3, $s1, 2
/* 581C */ lw     $t9, GOT_mathRnd($gp)
/* 5820 */ or     $a0, $zero, $zero
/* 5824 */ jalr   $t9
/* 5828 */ nop
/* 582C */ lw     $gp, 0x20($sp)
/* 5830 */ addiu  $a2, $sp, 0x40
/* 5834 */ or     $s1, $v0, $zero
/* 5838 */ sll    $t3, $s1, 2
.L583C:
/* 583C */ addu   $t4, $a2, $t3
/* 5840 */ b      .L584C
/* 5844 */ lw     $v0, 0x0($t4)
.L5848:
/* 5848 */ addiu  $v0, $zero, -0x1
.L584C:
/* 584C */ lw     $ra, 0x24($sp)
/* 5850 */ lw     $s0, 0x18($sp)
/* 5854 */ lw     $s1, 0x1C($sp)
/* 5858 */ jr     $ra
/* 585C */ addiu  $sp, $sp, 0x50

# Starts a movement at a given point.
# export 41
glabel curvesMoveStartAt
/* 5860 */ lui    $gp, 0x0
/* 5864 */ ori    $gp, $gp, 0x0
/* 5868 */ nop
/* 586C */ addiu  $sp, $sp, -0x20
/* 5870 */ sw     $s0, 0x14($sp)
/* 5874 */ or     $s0, $a0, $zero
/* 5878 */ sw     $ra, 0x1C($sp)
/* 587C */ sw     $gp, 0x18($sp)
/* 5880 */ sw     $a1, 0x24($sp)
/* 5884 */ bnez   $s0, .L5894
/* 5888 */ addiu  $at, $zero, -0x1
/* 588C */ b      .L5C08
/* 5890 */ addiu  $v0, $zero, 0x1
.L5894:
/* 5894 */ beq    $a2, $at, .L5C08
/* 5898 */ addiu  $v0, $zero, 0x1
/* 589C */ lw     $t6, 0x80($s0)
/* 58A0 */ beqz   $t6, .L58EC
/* 58A4 */ nop
/* 58A8 */ lw     $t9, GOT_curvesFind($gp)
/* 58AC */ or     $a0, $a2, $zero
/* 58B0 */ jalr   $t9
/* 58B4 */ nop
/* 58B8 */ lw     $gp, 0x18($sp)
/* 58BC */ sw     $v0, 0xA0($s0)
/* 58C0 */ or     $a0, $v0, $zero
/* 58C4 */ lw     $t9, GOT_curvesGetNext($gp)
/* 58C8 */ addiu  $a1, $zero, -0x1
/* 58CC */ jalr   $t9
/* 58D0 */ nop
/* 58D4 */ addiu  $at, $zero, -0x1
/* 58D8 */ lw     $gp, 0x18($sp)
/* 58DC */ bne    $v0, $at, .L58EC
/* 58E0 */ or     $a2, $v0, $zero
/* 58E4 */ b      .L5C08
/* 58E8 */ addiu  $v0, $zero, 0x1
.L58EC:
/* 58EC */ lw     $t9, GOT_curvesFind($gp)
/* 58F0 */ or     $a0, $a2, $zero
/* 58F4 */ jalr   $t9
/* 58F8 */ nop
/* 58FC */ lw     $gp, 0x18($sp)
/* 5900 */ bnez   $v0, .L5914
/* 5904 */ sw     $v0, 0xA0($s0)
/* 5908 */ sw     $zero, 0xA0($s0)
/* 590C */ b      .L5C08
/* 5910 */ addiu  $v0, $zero, 0x1
.L5914:
/* 5914 */ lw     $t7, 0x80($s0)
/* 5918 */ beqz   $t7, .L5940
/* 591C */ nop
/* 5920 */ lw     $t9, GOT_curvesGetPrevious($gp)
/* 5924 */ lw     $a0, 0xA0($s0)
/* 5928 */ addiu  $a1, $zero, -0x1
/* 592C */ jalr   $t9
/* 5930 */ nop
/* 5934 */ lw     $gp, 0x18($sp)
/* 5938 */ b      .L595C
/* 593C */ or     $a0, $v0, $zero
.L5940:
/* 5940 */ lw     $t9, GOT_curvesGetNext($gp)
/* 5944 */ lw     $a0, 0xA0($s0)
/* 5948 */ addiu  $a1, $zero, -0x1
/* 594C */ jalr   $t9
/* 5950 */ nop
/* 5954 */ lw     $gp, 0x18($sp)
/* 5958 */ or     $a0, $v0, $zero
.L595C:
/* 595C */ addiu  $at, $zero, -0x1
/* 5960 */ bne    $v0, $at, .L5970
/* 5964 */ nop
/* 5968 */ b      .L5C08
/* 596C */ addiu  $v0, $zero, 0x1
.L5970:
/* 5970 */ lw     $t9, GOT_curvesFind($gp)
/* 5974 */ jalr   $t9
/* 5978 */ nop
/* 597C */ lw     $gp, 0x18($sp)
/* 5980 */ bnez   $v0, .L5994
/* 5984 */ sw     $v0, 0xA4($s0)
/* 5988 */ sw     $zero, 0xA4($s0)
/* 598C */ b      .L5C08
/* 5990 */ addiu  $v0, $zero, 0x1
.L5994:
/* 5994 */ lw     $v0, 0xA0($s0)
/* 5998 */ lw     $t8, 0xA4($s0)
/* 599C */ lwc1   $f4, 0x8($v0)
/* 59A0 */ swc1   $f4, 0xB8($s0)
/* 59A4 */ lwc1   $f6, 0x8($t8)
/* 59A8 */ swc1   $f6, 0xBC($s0)
/* 59AC */ lb     $t9, 0x2C($v0)
/* 59B0 */ sll    $t0, $t9, 24
/* 59B4 */ lw     $t9, GOT_sinCosF_A($gp)
/* 59B8 */ sra    $a0, $t0, 16
/* 59BC */ jalr   $t9
/* 59C0 */ nop
/* 59C4 */ lw     $t2, 0xA0($s0)
/* 59C8 */ lw     $gp, 0x18($sp)
/* 59CC */ lbu    $t3, 0x2E($t2)
/* 59D0 */ mtc1   $t3, $f8
/* 59D4 */ bgez   $t3, .L59EC
/* 59D8 */ cvt.s.w $f10, $f8
/* 59DC */ lui    $at, 0x4F80
/* 59E0 */ mtc1   $at, $f16
/* 59E4 */ nop
/* 59E8 */ add.s  $f10, $f10, $f16
.L59EC:
/* 59EC */ mul.s  $f2, $f0, $f10
/* 59F0 */ lw     $t4, 0xA4($s0)
/* 59F4 */ add.s  $f18, $f2, $f2
/* 59F8 */ swc1   $f18, 0xC0($s0)
/* 59FC */ lb     $t5, 0x2C($t4)
/* 5A00 */ lw     $t9, GOT_sinCosF_A($gp)
/* 5A04 */ sll    $t6, $t5, 24
/* 5A08 */ jalr   $t9
/* 5A0C */ sra    $a0, $t6, 16
/* 5A10 */ lw     $v1, 0xA4($s0)
/* 5A14 */ lw     $gp, 0x18($sp)
/* 5A18 */ lui    $at, 0x4F80
/* 5A1C */ lbu    $t8, 0x2E($v1)
/* 5A20 */ mtc1   $t8, $f4
/* 5A24 */ bgez   $t8, .L5A38
/* 5A28 */ cvt.s.w $f6, $f4
/* 5A2C */ mtc1   $at, $f8
/* 5A30 */ nop
/* 5A34 */ add.s  $f6, $f6, $f8
.L5A38:
/* 5A38 */ mul.s  $f2, $f0, $f6
/* 5A3C */ lw     $v0, 0xA0($s0)
/* 5A40 */ add.s  $f16, $f2, $f2
/* 5A44 */ swc1   $f16, 0xC4($s0)
/* 5A48 */ lwc1   $f10, 0xC($v0)
/* 5A4C */ swc1   $f10, 0xD8($s0)
/* 5A50 */ lwc1   $f18, 0xC($v1)
/* 5A54 */ swc1   $f18, 0xDC($s0)
/* 5A58 */ lb     $t9, 0x2D($v0)
/* 5A5C */ sll    $t0, $t9, 24
/* 5A60 */ lw     $t9, GOT_sinCosF_A($gp)
/* 5A64 */ sra    $a0, $t0, 16
/* 5A68 */ jalr   $t9
/* 5A6C */ nop
/* 5A70 */ lw     $t2, 0xA0($s0)
/* 5A74 */ lw     $gp, 0x18($sp)
/* 5A78 */ lui    $at, 0x4F80
/* 5A7C */ lbu    $t3, 0x2E($t2)
/* 5A80 */ mtc1   $t3, $f4
/* 5A84 */ bgez   $t3, .L5A98
/* 5A88 */ cvt.s.w $f8, $f4
/* 5A8C */ mtc1   $at, $f6
/* 5A90 */ nop
/* 5A94 */ add.s  $f8, $f8, $f6
.L5A98:
/* 5A98 */ mul.s  $f2, $f0, $f8
/* 5A9C */ lw     $t4, 0xA4($s0)
/* 5AA0 */ add.s  $f16, $f2, $f2
/* 5AA4 */ swc1   $f16, 0xE0($s0)
/* 5AA8 */ lb     $t5, 0x2D($t4)
/* 5AAC */ lw     $t9, GOT_sinCosF_A($gp)
/* 5AB0 */ sll    $t6, $t5, 24
/* 5AB4 */ jalr   $t9
/* 5AB8 */ sra    $a0, $t6, 16
/* 5ABC */ lw     $v1, 0xA4($s0)
/* 5AC0 */ lw     $gp, 0x18($sp)
/* 5AC4 */ lui    $at, 0x4F80
/* 5AC8 */ lbu    $t8, 0x2E($v1)
/* 5ACC */ mtc1   $t8, $f10
/* 5AD0 */ bgez   $t8, .L5AE4
/* 5AD4 */ cvt.s.w $f18, $f10
/* 5AD8 */ mtc1   $at, $f4
/* 5ADC */ nop
/* 5AE0 */ add.s  $f18, $f18, $f4
.L5AE4:
/* 5AE4 */ mul.s  $f2, $f0, $f18
/* 5AE8 */ lw     $v0, 0xA0($s0)
/* 5AEC */ add.s  $f6, $f2, $f2
/* 5AF0 */ swc1   $f6, 0xE4($s0)
/* 5AF4 */ lwc1   $f8, 0x10($v0)
/* 5AF8 */ swc1   $f8, 0xF8($s0)
/* 5AFC */ lwc1   $f16, 0x10($v1)
/* 5B00 */ swc1   $f16, 0xFC($s0)
/* 5B04 */ lb     $t9, 0x2C($v0)
/* 5B08 */ sll    $t0, $t9, 24
/* 5B0C */ lw     $t9, GOT_sinCosF_B($gp)
/* 5B10 */ sra    $a0, $t0, 16
/* 5B14 */ jalr   $t9
/* 5B18 */ nop
/* 5B1C */ lw     $t2, 0xA0($s0)
/* 5B20 */ lw     $gp, 0x18($sp)
/* 5B24 */ lui    $at, 0x4F80
/* 5B28 */ lbu    $t3, 0x2E($t2)
/* 5B2C */ mtc1   $t3, $f10
/* 5B30 */ bgez   $t3, .L5B44
/* 5B34 */ cvt.s.w $f4, $f10
/* 5B38 */ mtc1   $at, $f18
/* 5B3C */ nop
/* 5B40 */ add.s  $f4, $f4, $f18
.L5B44:
/* 5B44 */ mul.s  $f2, $f0, $f4
/* 5B48 */ lw     $t4, 0xA4($s0)
/* 5B4C */ add.s  $f6, $f2, $f2
/* 5B50 */ swc1   $f6, 0x100($s0)
/* 5B54 */ lb     $t5, 0x2C($t4)
/* 5B58 */ lw     $t9, GOT_sinCosF_B($gp)
/* 5B5C */ sll    $t6, $t5, 24
/* 5B60 */ jalr   $t9
/* 5B64 */ sra    $a0, $t6, 16
/* 5B68 */ lw     $t8, 0xA4($s0)
/* 5B6C */ lw     $gp, 0x18($sp)
/* 5B70 */ lui    $at, 0x4F80
/* 5B74 */ lbu    $t9, 0x2E($t8)
/* 5B78 */ mtc1   $t9, $f8
/* 5B7C */ bgez   $t9, .L5B90
/* 5B80 */ cvt.s.w $f16, $f8
/* 5B84 */ mtc1   $at, $f10
/* 5B88 */ nop
/* 5B8C */ add.s  $f16, $f16, $f10
.L5B90:
/* 5B90 */ mul.s  $f2, $f0, $f16
/* 5B94 */ or     $a0, $s0, $zero
/* 5B98 */ add.s  $f18, $f2, $f2
/* 5B9C */ swc1   $f18, 0x104($s0)
/* 5BA0 */ lw     $t9, GOT_curvesMoveNext($gp)
/* 5BA4 */ jalr   $t9
/* 5BA8 */ nop
/* 5BAC */ beqz   $v0, .L5BBC
/* 5BB0 */ lw     $gp, 0x18($sp)
/* 5BB4 */ b      .L5C08
/* 5BB8 */ addiu  $v0, $zero, 0x1
.L5BBC:
/* 5BBC */ lw     $t0, GOT_curveEvalHermite($gp)
/* 5BC0 */ lw     $t1, GOT_curveCoefHermite($gp)
/* 5BC4 */ addiu  $t2, $s0, 0xA8
/* 5BC8 */ addiu  $t3, $s0, 0xC8
/* 5BCC */ addiu  $t4, $s0, 0xE8
/* 5BD0 */ addiu  $t5, $zero, 0x8
/* 5BD4 */ sw     $t2, 0x84($s0)
/* 5BD8 */ sw     $t3, 0x88($s0)
/* 5BDC */ sw     $t4, 0x8C($s0)
/* 5BE0 */ sw     $t5, 0x90($s0)
/* 5BE4 */ sw     $t0, 0x94($s0)
/* 5BE8 */ sw     $t1, 0x98($s0)
/* 5BEC */ lw     $t9, GOT_curveMoveInit($gp)
/* 5BF0 */ or     $a0, $s0, $zero
/* 5BF4 */ jalr   $t9
/* 5BF8 */ nop
/* 5BFC */ lw     $gp, 0x18($sp)
/* 5C00 */ b      .L5C08
/* 5C04 */ or     $v0, $zero, $zero
.L5C08:
/* 5C08 */ lw     $ra, 0x1C($sp)
/* 5C0C */ lw     $s0, 0x14($sp)
/* 5C10 */ addiu  $sp, $sp, 0x20
/* 5C14 */ jr     $ra
/* 5C18 */ nop
/* 5C1C */ nop

dll_rodata
ro_0:
    .asciz "curves.c: MAX_ROMCURVES exceeded!!\n"
    .balign 4
    .asciz "addCurveDef: max curves reached %d/%d\n"
    .balign 4
    .asciz " Curve Id %i "
    .balign 4
    .asciz " CI %i "
    .balign 4
    .asciz "Search\n"
    .balign 4
    .asciz "link:(%d) %d\n"
    .balign 4
    .asciz "Found: %d\n"
    .balign 4
    .word 0x25640A00
    .asciz " list Branch No %i "
    .balign 4
    .asciz " list Branch %i Max %i Branch No %i "
    .balign 4
ro_C8:
    .word 0x4A989680  # 5e+06f
ro_CC:
    .word 0x4A989680  # 5e+06f
ro_D0:
    .word 0x48435000  # 200000f
ro_D4:
    .word 0x4A989680  # 5e+06f
ro_D8:
    .word 0x4A989680  # 5e+06f
    .word 0x00000000

dll_bss
bss_0: .space 0x4
bss_4: .space 0x4
bss_8: .space 0x28A0
bss_28A8: .space 0x8
