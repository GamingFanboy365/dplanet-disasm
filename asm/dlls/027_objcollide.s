# DLL 27 (id 0x1B): objcollide ("findBounds")
# text 0x2760, rodata 0x70, data 0x0, bss 0x180
.include "dll.inc"

dll_header 9, 1, 0
dll_ctor   objcollide_ctor
dll_dtor   objcollide_dtor
dll_export objcollideInit  # 0
dll_export objcollideSetLinePoints  # 1
dll_export objcollideSetSpheres  # 2
dll_export objcollideFindBounds  # 3
dll_export objcollideCollect  # 4
dll_export objcollideRun  # 5
dll_export objcollideGetHeights  # 6
dll_export objcollideReset  # 7
dll_export objcollideFindFloor  # 8
dll_header_end

dll_got
got_import bzero, 0x10
got_import carrierToWorld, 0x14
got_import mtxfTransformPoint, 0x18
got_import sqrtf, 0x1C
got_import hitTrackCollect, 0x20
got_func   objcollideReset, 0x24
got_import bcopy, 0x28
got_import carrierFromWorld, 0x2C
got_import hitTrackGetHeights, 0x30
got_func   objcollideGetHeights, 0x34
got_import mtxfFromTransform, 0x38
got_import hitLinesMove, 0x3C
got_import hitTrackMoveSpheres, 0x40
got_import mtxfFromInverseTransform, 0x44
got_import arctan2f, 0x48
got_import D_8008C950, 0x4C
got_import objAddRider, 0x50
dll_gp_relocs
    .word objcollideInit
    .word objcollideFindBounds
    .word objcollideCollect
    .word objcollideRun
    .word objcollideMoveLinePoints
    .word objcollideMoveSpheres
    .word objcollideGetHeights
    .word objcollideFindFloor
    .word objcollideReset
    .word objcollideMakeWorldMatrix
    .word objcollideMakeLocalMatrix
    .word objcollideTestLines
    .word objcollideTestSpheres
    .word objcollideScanHeights
    .word objcollideSnapToFloor
    .word objcollideFollowSlope
    .word objcollidePlaceFromSpheres
    .word objcollidePlaceOnFloor
    .word objcollideTiltFromFeet
dll_data_relocs
dll_got_end

dll_text

glabel objcollide_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel objcollide_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Clears the record and sets type and flags.
# export 0
glabel objcollideInit
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x24($sp)
/* 0034 */ sw     $a2, 0x28($sp)
/* 0038 */ sw     $a3, 0x2C($sp)
/* 003C */ lw     $t9, GOT_bzero($gp)
/* 0040 */ addiu  $a1, $zero, 0x260
/* 0044 */ sw     $a0, 0x20($sp)
/* 0048 */ jalr   $t9
/* 004C */ nop
/* 0050 */ lw     $a0, 0x20($sp)
/* 0054 */ lw     $t6, 0x2C($sp)
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ addiu  $t0, $zero, 0x5
/* 0060 */ sb     $t6, 0x257($a0)
/* 0064 */ lw     $t8, 0x24($sp)
/* 0068 */ lw     $t7, 0x28($sp)
/* 006C */ sb     $t0, 0x254($a0)
/* 0070 */ or     $t9, $t7, $t8
/* 0074 */ sw     $t9, 0x0($a0)
/* 0078 */ lw     $ra, 0x1C($sp)
/* 007C */ jr     $ra
/* 0080 */ addiu  $sp, $sp, 0x20

# Points that are checked as lines from the old to the new place.
# export 1
glabel objcollideSetLinePoints
/* 0084 */ lbu    $t6, 0x258($a0)
/* 0088 */ andi   $t9, $a1, 0xF
/* 008C */ lw     $t2, 0x0($a0)
/* 0090 */ andi   $t8, $t6, 0xF0
/* 0094 */ sb     $t8, 0x258($a0)
/* 0098 */ or     $t0, $t8, $t9
/* 009C */ sb     $t0, 0x258($a0)
/* 00A0 */ lw     $t1, 0x10($sp)
/* 00A4 */ ori    $t3, $t2, 0x8
/* 00A8 */ sw     $a2, 0xD8($a0)
/* 00AC */ sw     $a3, 0xDC($a0)
/* 00B0 */ sw     $t3, 0x0($a0)
/* 00B4 */ sb     $t1, 0x259($a0)
/* 00B8 */ jr     $ra
/* 00BC */ nop

# Centres and radii of the spheres.
# export 2
glabel objcollideSetSpheres
/* 00C0 */ sw     $a3, 0xC($sp)
/* 00C4 */ lbu    $t6, 0x258($a0)
/* 00C8 */ andi   $t9, $a1, 0xF
/* 00CC */ sll    $t4, $t9, 4
/* 00D0 */ andi   $t8, $t6, 0xF
/* 00D4 */ sb     $t8, 0x258($a0)
/* 00D8 */ or     $t5, $t8, $t4
/* 00DC */ sb     $t5, 0x258($a0)
/* 00E0 */ sw     $a2, 0x4($a0)
/* 00E4 */ blez   $a1, .L1D4
/* 00E8 */ or     $v0, $zero, $zero
/* 00EC */ andi   $t3, $a1, 0x3
/* 00F0 */ beqz   $t3, .L148
/* 00F4 */ or     $t2, $t3, $zero
/* 00F8 */ lw     $t7, 0xC($sp)
/* 00FC */ sll    $a3, $zero, 2
/* 0100 */ addu   $t0, $a0, $a3
/* 0104 */ addu   $v1, $a0, $zero
/* 0108 */ lw     $a2, 0x10($sp)
/* 010C */ addiu  $t3, $zero, -0x1
/* 0110 */ addu   $t1, $t7, $a3
.L114:
/* 0114 */ lbu    $t9, 0x0($a2)
/* 0118 */ sb     $t3, 0xB8($v1)
/* 011C */ addiu  $v0, $v0, 0x1
/* 0120 */ sb     $t9, 0xBC($v1)
/* 0124 */ lwc1   $f4, 0x0($t1)
/* 0128 */ addiu  $v1, $v1, 0x1
/* 012C */ addiu  $a2, $a2, 0x1
/* 0130 */ addiu  $t0, $t0, 0x4
/* 0134 */ addiu  $t1, $t1, 0x4
/* 0138 */ bne    $t2, $v0, .L114
/* 013C */ swc1   $f4, 0xA4($t0)
/* 0140 */ beql   $v0, $a1, .L1D8
/* 0144 */ lw     $t5, 0x0($a0)
.L148:
/* 0148 */ lw     $t4, 0xC($sp)
/* 014C */ lw     $t8, 0x10($sp)
/* 0150 */ sll    $a3, $v0, 2
/* 0154 */ sll    $t5, $a1, 2
/* 0158 */ addu   $t0, $a0, $a3
/* 015C */ addiu  $t3, $zero, -0x1
/* 0160 */ addu   $v1, $a0, $v0
/* 0164 */ addu   $t2, $t5, $t4
/* 0168 */ addu   $t1, $t4, $a3
/* 016C */ addu   $a2, $t8, $v0
.L170:
/* 0170 */ lbu    $t6, 0x0($a2)
/* 0174 */ sb     $t3, 0xB8($v1)
/* 0178 */ addiu  $t1, $t1, 0x10
/* 017C */ sb     $t6, 0xBC($v1)
/* 0180 */ lwc1   $f6, -0x10($t1)
/* 0184 */ addiu  $v1, $v1, 0x4
/* 0188 */ addiu  $a2, $a2, 0x4
/* 018C */ swc1   $f6, 0xA8($t0)
/* 0190 */ lbu    $t7, -0x3($a2)
/* 0194 */ sb     $t3, 0xB5($v1)
/* 0198 */ addiu  $t0, $t0, 0x10
/* 019C */ sb     $t7, 0xB9($v1)
/* 01A0 */ lwc1   $f8, -0xC($t1)
/* 01A4 */ swc1   $f8, 0x9C($t0)
/* 01A8 */ lbu    $t9, -0x2($a2)
/* 01AC */ sb     $t3, 0xB6($v1)
/* 01B0 */ sb     $t9, 0xBA($v1)
/* 01B4 */ lwc1   $f10, -0x8($t1)
/* 01B8 */ swc1   $f10, 0xA0($t0)
/* 01BC */ lbu    $t8, -0x1($a2)
/* 01C0 */ sb     $t3, 0xB7($v1)
/* 01C4 */ sb     $t8, 0xBB($v1)
/* 01C8 */ lwc1   $f16, -0x4($t1)
/* 01CC */ bne    $t1, $t2, .L170
/* 01D0 */ swc1   $f16, 0xA4($t0)
.L1D4:
/* 01D4 */ lw     $t5, 0x0($a0)
.L1D8:
/* 01D8 */ ori    $t4, $t5, 0x2000
/* 01DC */ sw     $t4, 0x0($a0)
/* 01E0 */ jr     $ra
/* 01E4 */ nop

# Box around all spheres, old and new, for the triangle search.
# export 3
glabel objcollideFindBounds
/* 01E8 */ lui    $gp, 0x0
/* 01EC */ ori    $gp, $gp, 0x0
/* 01F0 */ nop
/* 01F4 */ addiu  $sp, $sp, -0x150
/* 01F8 */ sw     $s7, 0x74($sp)
/* 01FC */ sw     $s0, 0x58($sp)
/* 0200 */ or     $s0, $a0, $zero
/* 0204 */ or     $s7, $a1, $zero
/* 0208 */ sw     $ra, 0x7C($sp)
/* 020C */ sw     $gp, 0x78($sp)
/* 0210 */ sw     $s6, 0x70($sp)
/* 0214 */ sw     $s5, 0x6C($sp)
/* 0218 */ sw     $s4, 0x68($sp)
/* 021C */ sw     $s3, 0x64($sp)
/* 0220 */ sw     $s2, 0x60($sp)
/* 0224 */ sw     $s1, 0x5C($sp)
/* 0228 */ sdc1   $f30, 0x50($sp)
/* 022C */ sdc1   $f28, 0x48($sp)
/* 0230 */ sdc1   $f26, 0x40($sp)
/* 0234 */ sdc1   $f24, 0x38($sp)
/* 0238 */ sdc1   $f22, 0x30($sp)
/* 023C */ sdc1   $f20, 0x28($sp)
/* 0240 */ sw     $a2, 0x158($sp)
/* 0244 */ lb     $t6, 0x257($s7)
/* 0248 */ addiu  $t7, $s0, 0x1C
/* 024C */ addiu  $t8, $s0, 0x20
/* 0250 */ beql   $t6, $zero, .L568
/* 0254 */ lw     $ra, 0x7C($sp)
/* 0258 */ lwc1   $f12, 0xC($s0)
/* 025C */ lwc1   $f14, 0x10($s0)
/* 0260 */ lw     $a2, 0x14($s0)
/* 0264 */ sw     $t8, 0x14($sp)
/* 0268 */ sw     $t7, 0x10($sp)
/* 026C */ lw     $t9, 0x30($s0)
/* 0270 */ addiu  $a3, $s0, 0x18
/* 0274 */ sw     $t9, 0x18($sp)
/* 0278 */ lw     $t9, GOT_carrierToWorld($gp)
/* 027C */ jalr   $t9
/* 0280 */ nop
/* 0284 */ lw     $gp, 0x78($sp)
/* 0288 */ or     $a0, $s0, $zero
/* 028C */ or     $a1, $s7, $zero
/* 0290 */ lw     $t9, GOT_text($gp)
/* 0294 */ addiu  $a2, $sp, 0x110
/* 0298 */ addiu  $t9, $t9, %lo(objcollideMakeWorldMatrix)
/* 029C */ jalr   $t9
/* 02A0 */ nop
/* 02A4 */ lbu    $v0, 0x258($s7)
/* 02A8 */ lw     $gp, 0x78($sp)
/* 02AC */ or     $s4, $zero, $zero
/* 02B0 */ sra    $t0, $v0, 4
/* 02B4 */ blez   $t0, .L368
/* 02B8 */ or     $v0, $t0, $zero
/* 02BC */ or     $s0, $zero, $zero
/* 02C0 */ addiu  $s6, $sp, 0xE0
/* 02C4 */ addiu  $s1, $sp, 0xE4
/* 02C8 */ addiu  $s2, $sp, 0xE8
/* 02CC */ addiu  $s5, $sp, 0xD0
/* 02D0 */ or     $s3, $s7, $zero
.L2D4:
/* 02D4 */ lw     $t1, 0x4($s7)
/* 02D8 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 02DC */ addiu  $a0, $sp, 0x110
/* 02E0 */ addu   $v0, $t1, $s0
/* 02E4 */ lw     $a1, 0x0($v0)
/* 02E8 */ lw     $a2, 0x4($v0)
/* 02EC */ lw     $a3, 0x8($v0)
/* 02F0 */ sw     $s2, 0x18($sp)
/* 02F4 */ sw     $s1, 0x14($sp)
/* 02F8 */ jalr   $t9
/* 02FC */ sw     $s6, 0x10($sp)
/* 0300 */ lwc1   $f4, 0xA8($s3)
/* 0304 */ lw     $gp, 0x78($sp)
/* 0308 */ lui    $at, 0x4000
/* 030C */ swc1   $f4, 0x0($s5)
/* 0310 */ lwc1   $f2, 0x0($s5)
/* 0314 */ mtc1   $at, $f6
/* 0318 */ lw     $t9, GOT_sqrtf($gp)
/* 031C */ mul.s  $f8, $f6, $f2
/* 0320 */ nop
/* 0324 */ mul.s  $f12, $f2, $f8
/* 0328 */ jalr   $t9
/* 032C */ nop
/* 0330 */ lw     $gp, 0x78($sp)
/* 0334 */ swc1   $f0, 0x0($s5)
/* 0338 */ lbu    $v0, 0x258($s7)
/* 033C */ addiu  $s4, $s4, 0x1
/* 0340 */ addiu  $s5, $s5, 0x4
/* 0344 */ sra    $t2, $v0, 4
/* 0348 */ slt    $at, $s4, $t2
/* 034C */ or     $v0, $t2, $zero
/* 0350 */ addiu  $s3, $s3, 0x4
/* 0354 */ addiu  $s0, $s0, 0xC
/* 0358 */ addiu  $s6, $s6, 0xC
/* 035C */ addiu  $s1, $s1, 0xC
/* 0360 */ bnez   $at, .L2D4
/* 0364 */ addiu  $s2, $s2, 0xC
.L368:
/* 0368 */ lw     $at, GOT_ro($gp)
/* 036C */ addiu  $s6, $sp, 0xE0
/* 0370 */ addiu  $s5, $sp, 0xD0
/* 0374 */ lwc1   $f26, %lo(ro_3C)($at)
/* 0378 */ lw     $at, GOT_ro($gp)
/* 037C */ or     $v1, $s7, $zero
/* 0380 */ sll    $t4, $v0, 2
/* 0384 */ lwc1   $f28, %lo(ro_40)($at)
/* 0388 */ mov.s  $f18, $f26
/* 038C */ mov.s  $f22, $f26
/* 0390 */ mov.s  $f20, $f28
/* 0394 */ blez   $v0, .L4F4
/* 0398 */ mov.s  $f24, $f28
/* 039C */ mtc1   $zero, $f30
/* 03A0 */ addu   $a0, $t4, $s5
.L3A4:
/* 03A4 */ lwc1   $f2, 0x0($s5)
/* 03A8 */ lwc1   $f12, 0x0($s6)
/* 03AC */ addiu  $s5, $s5, 0x4
/* 03B0 */ sltu   $at, $s5, $a0
/* 03B4 */ add.s  $f0, $f2, $f12
/* 03B8 */ c.lt.s $f18, $f0
/* 03BC */ nop
/* 03C0 */ bc1fl  .L3D0
/* 03C4 */ sub.s  $f0, $f12, $f2
/* 03C8 */ mov.s  $f18, $f0
/* 03CC */ sub.s  $f0, $f12, $f2
.L3D0:
/* 03D0 */ c.lt.s $f0, $f20
/* 03D4 */ nop
/* 03D8 */ bc1fl  .L3E8
/* 03DC */ lwc1   $f12, 0x4($s6)
/* 03E0 */ mov.s  $f20, $f0
/* 03E4 */ lwc1   $f12, 0x4($s6)
.L3E8:
/* 03E8 */ add.s  $f0, $f2, $f12
/* 03EC */ c.lt.s $f22, $f0
/* 03F0 */ nop
/* 03F4 */ bc1fl  .L404
/* 03F8 */ sub.s  $f0, $f12, $f2
/* 03FC */ mov.s  $f22, $f0
/* 0400 */ sub.s  $f0, $f12, $f2
.L404:
/* 0404 */ c.lt.s $f0, $f24
/* 0408 */ nop
/* 040C */ bc1fl  .L41C
/* 0410 */ lwc1   $f12, 0x8($s6)
/* 0414 */ mov.s  $f24, $f0
/* 0418 */ lwc1   $f12, 0x8($s6)
.L41C:
/* 041C */ addiu  $s6, $s6, 0xC
/* 0420 */ add.s  $f0, $f2, $f12
/* 0424 */ c.lt.s $f26, $f0
/* 0428 */ nop
/* 042C */ bc1fl  .L43C
/* 0430 */ sub.s  $f0, $f12, $f2
/* 0434 */ mov.s  $f26, $f0
/* 0438 */ sub.s  $f0, $f12, $f2
.L43C:
/* 043C */ c.lt.s $f0, $f28
/* 0440 */ nop
/* 0444 */ bc1fl  .L454
/* 0448 */ lwc1   $f12, 0x38($v1)
/* 044C */ mov.s  $f28, $f0
/* 0450 */ lwc1   $f12, 0x38($v1)
.L454:
/* 0454 */ c.eq.s $f30, $f12
/* 0458 */ add.s  $f0, $f2, $f12
/* 045C */ c.lt.s $f18, $f0
/* 0460 */ lwc1   $f14, 0x3C($v1)
/* 0464 */ lwc1   $f16, 0x40($v1)
/* 0468 */ bc1fl  .L478
/* 046C */ sub.s  $f0, $f12, $f2
/* 0470 */ mov.s  $f18, $f0
/* 0474 */ sub.s  $f0, $f12, $f2
.L478:
/* 0478 */ c.lt.s $f0, $f20
/* 047C */ nop
/* 0480 */ bc1fl  .L490
/* 0484 */ add.s  $f0, $f2, $f14
/* 0488 */ mov.s  $f20, $f0
/* 048C */ add.s  $f0, $f2, $f14
.L490:
/* 0490 */ c.lt.s $f22, $f0
/* 0494 */ nop
/* 0498 */ bc1fl  .L4A8
/* 049C */ sub.s  $f0, $f14, $f2
/* 04A0 */ mov.s  $f22, $f0
/* 04A4 */ sub.s  $f0, $f14, $f2
.L4A8:
/* 04A8 */ c.lt.s $f0, $f24
/* 04AC */ nop
/* 04B0 */ bc1fl  .L4C0
/* 04B4 */ add.s  $f0, $f2, $f16
/* 04B8 */ mov.s  $f24, $f0
/* 04BC */ add.s  $f0, $f2, $f16
.L4C0:
/* 04C0 */ c.lt.s $f26, $f0
/* 04C4 */ nop
/* 04C8 */ bc1fl  .L4D8
/* 04CC */ sub.s  $f0, $f16, $f2
/* 04D0 */ mov.s  $f26, $f0
/* 04D4 */ sub.s  $f0, $f16, $f2
.L4D8:
/* 04D8 */ c.lt.s $f0, $f28
/* 04DC */ nop
/* 04E0 */ bc1f   .L4EC
/* 04E4 */ nop
/* 04E8 */ mov.s  $f28, $f0
.L4EC:
/* 04EC */ bnez   $at, .L3A4
/* 04F0 */ addiu  $v1, $v1, 0xC
.L4F4:
/* 04F4 */ trunc.w.s $f10, $f20
/* 04F8 */ lbu    $t9, 0x254($s7)
/* 04FC */ lui    $at, 0x4F80
/* 0500 */ trunc.w.s $f4, $f18
/* 0504 */ mfc1   $t6, $f10
/* 0508 */ mtc1   $t9, $f6
/* 050C */ mfc1   $t8, $f4
/* 0510 */ sw     $t6, 0x23C($s7)
/* 0514 */ cvt.s.w $f0, $f6
/* 0518 */ bgez   $t9, .L52C
/* 051C */ sw     $t8, 0x248($s7)
/* 0520 */ mtc1   $at, $f8
/* 0524 */ nop
/* 0528 */ add.s  $f0, $f0, $f8
.L52C:
/* 052C */ sub.s  $f10, $f24, $f0
/* 0530 */ add.s  $f6, $f0, $f22
/* 0534 */ trunc.w.s $f4, $f10
/* 0538 */ trunc.w.s $f8, $f6
/* 053C */ mfc1   $t1, $f4
/* 0540 */ trunc.w.s $f10, $f28
/* 0544 */ mfc1   $t4, $f8
/* 0548 */ sw     $t1, 0x240($s7)
/* 054C */ trunc.w.s $f4, $f26
/* 0550 */ mfc1   $t5, $f10
/* 0554 */ sw     $t4, 0x24C($s7)
/* 0558 */ mfc1   $t7, $f4
/* 055C */ sw     $t5, 0x244($s7)
/* 0560 */ sw     $t7, 0x250($s7)
/* 0564 */ lw     $ra, 0x7C($sp)
.L568:
/* 0568 */ ldc1   $f20, 0x28($sp)
/* 056C */ ldc1   $f22, 0x30($sp)
/* 0570 */ ldc1   $f24, 0x38($sp)
/* 0574 */ ldc1   $f26, 0x40($sp)
/* 0578 */ ldc1   $f28, 0x48($sp)
/* 057C */ ldc1   $f30, 0x50($sp)
/* 0580 */ lw     $s0, 0x58($sp)
/* 0584 */ lw     $s1, 0x5C($sp)
/* 0588 */ lw     $s2, 0x60($sp)
/* 058C */ lw     $s3, 0x64($sp)
/* 0590 */ lw     $s4, 0x68($sp)
/* 0594 */ lw     $s5, 0x6C($sp)
/* 0598 */ lw     $s6, 0x70($sp)
/* 059C */ lw     $s7, 0x74($sp)
/* 05A0 */ jr     $ra
/* 05A4 */ addiu  $sp, $sp, 0x150

# Collects the triangles in the box.
# export 4
glabel objcollideCollect
/* 05A8 */ lui    $gp, 0x0
/* 05AC */ ori    $gp, $gp, 0x0
/* 05B0 */ nop
/* 05B4 */ addiu  $sp, $sp, -0x20
/* 05B8 */ sw     $ra, 0x1C($sp)
/* 05BC */ sw     $gp, 0x18($sp)
/* 05C0 */ or     $a3, $a1, $zero
/* 05C4 */ lb     $v0, 0x257($a3)
/* 05C8 */ addiu  $at, $zero, 0x1
/* 05CC */ or     $a2, $zero, $zero
/* 05D0 */ beq    $v0, $at, .L5E0
/* 05D4 */ addiu  $at, $zero, 0x2
/* 05D8 */ bnel   $v0, $at, .L618
/* 05DC */ lw     $ra, 0x1C($sp)
.L5E0:
/* 05E0 */ lw     $v0, 0x0($a3)
/* 05E4 */ andi   $t6, $v0, 0x4
/* 05E8 */ beqz   $t6, .L5F4
/* 05EC */ sll    $t7, $v0, 7
/* 05F0 */ addiu  $a2, $zero, 0x1
.L5F4:
/* 05F4 */ bgez   $t7, .L600
/* 05F8 */ ori    $t8, $a2, 0x20
/* 05FC */ andi   $a2, $t8, 0xFF
.L600:
/* 0600 */ lw     $t9, GOT_hitTrackCollect($gp)
/* 0604 */ addiu  $a1, $a3, 0x23C
/* 0608 */ jalr   $t9
/* 060C */ nop
/* 0610 */ lw     $gp, 0x18($sp)
/* 0614 */ lw     $ra, 0x1C($sp)
.L618:
/* 0618 */ addiu  $sp, $sp, 0x20
/* 061C */ jr     $ra
/* 0620 */ nop

# Tests lines and spheres, moves the object out and lays it on the ground.
# export 5
glabel objcollideRun
/* 0624 */ lui    $gp, 0x0
/* 0628 */ ori    $gp, $gp, 0x0
/* 062C */ nop
/* 0630 */ addiu  $sp, $sp, -0x40
/* 0634 */ lui    $at, 0x3F80
/* 0638 */ sw     $s1, 0x2C($sp)
/* 063C */ sw     $s0, 0x28($sp)
/* 0640 */ mtc1   $at, $f0
/* 0644 */ mtc1   $a2, $f12
/* 0648 */ or     $s0, $a0, $zero
/* 064C */ or     $s1, $a1, $zero
/* 0650 */ sw     $ra, 0x34($sp)
/* 0654 */ sw     $gp, 0x30($sp)
/* 0658 */ div.s  $f4, $f0, $f12
/* 065C */ addiu  $at, $zero, 0x1
/* 0660 */ swc1   $f4, 0x3C($sp)
/* 0664 */ lb     $v0, 0x257($s1)
/* 0668 */ sw     $zero, 0xD4($s1)
/* 066C */ bnel   $v0, $at, .L968
/* 0670 */ addiu  $at, $zero, 0x2
/* 0674 */ lw     $at, GOT_bss($gp)
/* 0678 */ mtc1   $zero, $f6
/* 067C */ mtc1   $zero, $f8
/* 0680 */ sw     $zero, %lo(bss_0)($at)
/* 0684 */ lw     $at, GOT_bss($gp)
/* 0688 */ sw     $zero, %lo(bss_170)($at)
/* 068C */ lw     $v0, 0x0($s1)
/* 0690 */ swc1   $f0, 0x1A0($s1)
/* 0694 */ swc1   $f6, 0x19C($s1)
/* 0698 */ andi   $t6, $v0, 0x8
/* 069C */ beqz   $t6, .L718
/* 06A0 */ swc1   $f8, 0x1A4($s1)
/* 06A4 */ lw     $t9, GOT_text($gp)
/* 06A8 */ or     $a0, $s0, $zero
/* 06AC */ or     $a1, $s1, $zero
/* 06B0 */ addiu  $t9, $t9, %lo(objcollideMoveLinePoints)
/* 06B4 */ jalr   $t9
/* 06B8 */ nop
/* 06BC */ lw     $gp, 0x30($sp)
/* 06C0 */ or     $a0, $s0, $zero
/* 06C4 */ or     $a1, $s1, $zero
/* 06C8 */ lw     $t9, GOT_text($gp)
/* 06CC */ addiu  $t9, $t9, %lo(objcollideTestLines)
/* 06D0 */ jalr   $t9
/* 06D4 */ nop
/* 06D8 */ lwc1   $f12, 0xC($s0)
/* 06DC */ lwc1   $f14, 0x10($s0)
/* 06E0 */ lw     $a2, 0x14($s0)
/* 06E4 */ addiu  $t7, $s0, 0x1C
/* 06E8 */ addiu  $t8, $s0, 0x20
/* 06EC */ sw     $t8, 0x14($sp)
/* 06F0 */ sw     $t7, 0x10($sp)
/* 06F4 */ lw     $t9, 0x30($s0)
/* 06F8 */ lw     $gp, 0x30($sp)
/* 06FC */ addiu  $a3, $s0, 0x18
/* 0700 */ sw     $t9, 0x18($sp)
/* 0704 */ lw     $t9, GOT_carrierToWorld($gp)
/* 0708 */ jalr   $t9
/* 070C */ nop
/* 0710 */ lw     $gp, 0x30($sp)
/* 0714 */ lw     $v0, 0x0($s1)
.L718:
/* 0718 */ andi   $t0, $v0, 0x2000
/* 071C */ beql   $t0, $zero, .L868
/* 0720 */ andi   $t5, $v0, 0x800
/* 0724 */ lw     $t9, GOT_text($gp)
/* 0728 */ or     $a0, $s0, $zero
/* 072C */ or     $a1, $s1, $zero
/* 0730 */ addiu  $t9, $t9, %lo(objcollideMoveSpheres)
/* 0734 */ jalr   $t9
/* 0738 */ nop
/* 073C */ lw     $gp, 0x30($sp)
/* 0740 */ or     $a0, $s0, $zero
/* 0744 */ or     $a1, $s1, $zero
/* 0748 */ lw     $t9, GOT_text($gp)
/* 074C */ addiu  $t9, $t9, %lo(objcollideTestSpheres)
/* 0750 */ jalr   $t9
/* 0754 */ nop
/* 0758 */ lw     $t1, 0x0($s1)
/* 075C */ lui    $v1, 0x600
/* 0760 */ lui    $at, 0x200
/* 0764 */ and    $v0, $t1, $v1
/* 0768 */ beq    $v0, $at, .L780
/* 076C */ lw     $gp, 0x30($sp)
/* 0770 */ beq    $v0, $v1, .L7A0
/* 0774 */ nop
/* 0778 */ b      .L7C0
/* 077C */ nop
.L780:
/* 0780 */ lw     $t9, GOT_text($gp)
/* 0784 */ or     $a0, $s0, $zero
/* 0788 */ or     $a1, $s1, $zero
/* 078C */ addiu  $t9, $t9, %lo(objcollidePlaceOnFloor)
/* 0790 */ jalr   $t9
/* 0794 */ nop
/* 0798 */ b      .L7DC
/* 079C */ lw     $gp, 0x30($sp)
.L7A0:
/* 07A0 */ lw     $t9, GOT_text($gp)
/* 07A4 */ or     $a0, $s0, $zero
/* 07A8 */ or     $a1, $s1, $zero
/* 07AC */ addiu  $t9, $t9, %lo(objcollideTiltFromFeet)
/* 07B0 */ jalr   $t9
/* 07B4 */ nop
/* 07B8 */ b      .L7DC
/* 07BC */ lw     $gp, 0x30($sp)
.L7C0:
/* 07C0 */ lw     $t9, GOT_text($gp)
/* 07C4 */ or     $a0, $s0, $zero
/* 07C8 */ or     $a1, $s1, $zero
/* 07CC */ addiu  $t9, $t9, %lo(objcollidePlaceFromSpheres)
/* 07D0 */ jalr   $t9
/* 07D4 */ nop
/* 07D8 */ lw     $gp, 0x30($sp)
.L7DC:
/* 07DC */ lw     $v0, 0x0($s1)
/* 07E0 */ andi   $t2, $v0, 0x100
/* 07E4 */ beql   $t2, $zero, .L810
/* 07E8 */ andi   $t3, $v0, 0x80
/* 07EC */ lw     $t9, GOT_text($gp)
/* 07F0 */ or     $a0, $s0, $zero
/* 07F4 */ or     $a1, $s1, $zero
/* 07F8 */ addiu  $t9, $t9, %lo(objcollideSnapToFloor)
/* 07FC */ jalr   $t9
/* 0800 */ nop
/* 0804 */ lw     $gp, 0x30($sp)
/* 0808 */ lw     $v0, 0x0($s1)
/* 080C */ andi   $t3, $v0, 0x80
.L810:
/* 0810 */ beql   $t3, $zero, .L83C
/* 0814 */ andi   $t4, $v0, 0x1
/* 0818 */ lw     $t9, GOT_text($gp)
/* 081C */ or     $a0, $s0, $zero
/* 0820 */ or     $a1, $s1, $zero
/* 0824 */ addiu  $t9, $t9, %lo(objcollideFollowSlope)
/* 0828 */ jalr   $t9
/* 082C */ nop
/* 0830 */ lw     $gp, 0x30($sp)
/* 0834 */ lw     $v0, 0x0($s1)
/* 0838 */ andi   $t4, $v0, 0x1
.L83C:
/* 083C */ beql   $t4, $zero, .L868
/* 0840 */ andi   $t5, $v0, 0x800
/* 0844 */ lw     $t9, GOT_text($gp)
/* 0848 */ or     $a0, $s0, $zero
/* 084C */ or     $a1, $s1, $zero
/* 0850 */ addiu  $t9, $t9, %lo(objcollideScanHeights)
/* 0854 */ jalr   $t9
/* 0858 */ nop
/* 085C */ lw     $gp, 0x30($sp)
/* 0860 */ lw     $v0, 0x0($s1)
/* 0864 */ andi   $t5, $v0, 0x800
.L868:
/* 0868 */ beql   $t5, $zero, .L8A4
/* 086C */ lw     $t8, 0x0($s1)
/* 0870 */ lh     $v0, 0x2($s0)
/* 0874 */ addiu  $t6, $zero, 0x3400
/* 0878 */ addiu  $t7, $zero, -0x3400
/* 087C */ slti   $at, $v0, 0x3401
/* 0880 */ bnel   $at, $zero, .L894
/* 0884 */ slti   $at, $v0, -0x3400
/* 0888 */ sh     $t6, 0x2($s0)
/* 088C */ lh     $v0, 0x2($s0)
/* 0890 */ slti   $at, $v0, -0x3400
.L894:
/* 0894 */ beql   $at, $zero, .L8A4
/* 0898 */ lw     $t8, 0x0($s1)
/* 089C */ sh     $t7, 0x2($s0)
/* 08A0 */ lw     $t8, 0x0($s1)
.L8A4:
/* 08A4 */ andi   $t9, $t8, 0x1000
/* 08A8 */ beql   $t9, $zero, .L8E4
/* 08AC */ lw     $t2, 0x0($s1)
/* 08B0 */ lh     $v0, 0x4($s0)
/* 08B4 */ addiu  $t0, $zero, 0x3400
/* 08B8 */ addiu  $t1, $zero, -0x3400
/* 08BC */ slti   $at, $v0, 0x3401
/* 08C0 */ bnel   $at, $zero, .L8D4
/* 08C4 */ slti   $at, $v0, -0x3400
/* 08C8 */ sh     $t0, 0x4($s0)
/* 08CC */ lh     $v0, 0x4($s0)
/* 08D0 */ slti   $at, $v0, -0x3400
.L8D4:
/* 08D4 */ beql   $at, $zero, .L8E4
/* 08D8 */ lw     $t2, 0x0($s1)
/* 08DC */ sh     $t1, 0x4($s0)
/* 08E0 */ lw     $t2, 0x0($s1)
.L8E4:
/* 08E4 */ sll    $t3, $t2, 13
/* 08E8 */ bltz   $t3, .L95C
/* 08EC */ nop
/* 08F0 */ lw     $v0, 0x54($s0)
/* 08F4 */ beql   $v0, $zero, .L948
/* 08F8 */ lwc1   $f10, 0x1C($s0)
/* 08FC */ lh     $t4, 0x58($v0)
/* 0900 */ andi   $t5, $t4, 0x1
/* 0904 */ beql   $t5, $zero, .L948
/* 0908 */ lwc1   $f10, 0x1C($s0)
/* 090C */ lwc1   $f14, 0x1C($s0)
/* 0910 */ lwc1   $f10, 0x24($v0)
/* 0914 */ lwc1   $f18, 0x3C($sp)
/* 0918 */ sub.s  $f16, $f14, $f10
/* 091C */ mul.s  $f4, $f16, $f18
/* 0920 */ swc1   $f4, 0x28($s0)
/* 0924 */ lwc1   $f6, 0x24($v0)
/* 0928 */ c.lt.s $f6, $f14
/* 092C */ nop
/* 0930 */ bc1f   .L95C
/* 0934 */ nop
/* 0938 */ mtc1   $zero, $f8
/* 093C */ b      .L95C
/* 0940 */ swc1   $f8, 0x28($s0)
/* 0944 */ lwc1   $f10, 0x1C($s0)
.L948:
/* 0948 */ lwc1   $f16, 0x90($s0)
/* 094C */ lwc1   $f4, 0x3C($sp)
/* 0950 */ sub.s  $f18, $f10, $f16
/* 0954 */ mul.s  $f6, $f18, $f4
/* 0958 */ swc1   $f6, 0x28($s0)
.L95C:
/* 095C */ b      .LA30
/* 0960 */ lwc1   $f14, 0x1C($s0)
/* 0964 */ addiu  $at, $zero, 0x2
.L968:
/* 0968 */ bne    $v0, $at, .LA14
/* 096C */ nop
/* 0970 */ lw     $t9, GOT_objcollideReset($gp)
/* 0974 */ or     $a0, $s0, $zero
/* 0978 */ or     $a1, $s1, $zero
/* 097C */ jalr   $t9
/* 0980 */ nop
/* 0984 */ lw     $t6, 0x0($s1)
/* 0988 */ lw     $gp, 0x30($sp)
/* 098C */ andi   $t7, $t6, 0x2000
/* 0990 */ beqz   $t7, .LA0C
/* 0994 */ nop
/* 0998 */ lw     $t9, GOT_text($gp)
/* 099C */ or     $a0, $s0, $zero
/* 09A0 */ or     $a1, $s1, $zero
/* 09A4 */ addiu  $t9, $t9, %lo(objcollideMoveSpheres)
/* 09A8 */ jalr   $t9
/* 09AC */ nop
/* 09B0 */ lbu    $a2, 0x258($s1)
/* 09B4 */ lw     $gp, 0x30($sp)
/* 09B8 */ addiu  $a0, $s1, 0x8
/* 09BC */ sra    $t8, $a2, 4
/* 09C0 */ sll    $t9, $t8, 2
/* 09C4 */ subu   $t9, $t9, $t8
/* 09C8 */ sll    $a2, $t9, 2
/* 09CC */ lw     $t9, GOT_bcopy($gp)
/* 09D0 */ addiu  $a1, $s1, 0x38
/* 09D4 */ jalr   $t9
/* 09D8 */ nop
/* 09DC */ lw     $t0, 0x0($s1)
/* 09E0 */ lw     $gp, 0x30($sp)
/* 09E4 */ andi   $t1, $t0, 0x1
/* 09E8 */ beqz   $t1, .LA0C
/* 09EC */ nop
/* 09F0 */ lw     $t9, GOT_text($gp)
/* 09F4 */ or     $a0, $s0, $zero
/* 09F8 */ or     $a1, $s1, $zero
/* 09FC */ addiu  $t9, $t9, %lo(objcollideScanHeights)
/* 0A00 */ jalr   $t9
/* 0A04 */ nop
/* 0A08 */ lw     $gp, 0x30($sp)
.LA0C:
/* 0A0C */ b      .LA30
/* 0A10 */ lwc1   $f14, 0x1C($s0)
.LA14:
/* 0A14 */ lw     $t9, GOT_objcollideReset($gp)
/* 0A18 */ or     $a0, $s0, $zero
/* 0A1C */ or     $a1, $s1, $zero
/* 0A20 */ jalr   $t9
/* 0A24 */ nop
/* 0A28 */ lw     $gp, 0x30($sp)
/* 0A2C */ lwc1   $f14, 0x1C($s0)
.LA30:
/* 0A30 */ lwc1   $f12, 0x18($s0)
/* 0A34 */ lw     $a2, 0x20($s0)
/* 0A38 */ addiu  $t2, $s0, 0x10
/* 0A3C */ addiu  $t3, $s0, 0x14
/* 0A40 */ lw     $t9, GOT_carrierFromWorld($gp)
/* 0A44 */ sw     $t3, 0x14($sp)
/* 0A48 */ sw     $t2, 0x10($sp)
/* 0A4C */ lw     $t4, 0x30($s0)
/* 0A50 */ addiu  $a3, $s0, 0xC
/* 0A54 */ jalr   $t9
/* 0A58 */ sw     $t4, 0x18($sp)
/* 0A5C */ lw     $gp, 0x30($sp)
/* 0A60 */ lw     $ra, 0x34($sp)
/* 0A64 */ lw     $s0, 0x28($sp)
/* 0A68 */ lw     $s1, 0x2C($sp)
/* 0A6C */ jr     $ra
/* 0A70 */ addiu  $sp, $sp, 0x40

# Puts the line points at the object's place.
glabel objcollideMoveLinePoints
/* 0A74 */ lui    $gp, 0x0
/* 0A78 */ ori    $gp, $gp, 0x0
/* 0A7C */ nop
/* 0A80 */ addiu  $sp, $sp, -0xA8
/* 0A84 */ sw     $s6, 0x3C($sp)
/* 0A88 */ sw     $s5, 0x38($sp)
/* 0A8C */ or     $s5, $a1, $zero
/* 0A90 */ addiu  $s6, $sp, 0x60
/* 0A94 */ sw     $ra, 0x44($sp)
/* 0A98 */ sw     $gp, 0x40($sp)
/* 0A9C */ sw     $s4, 0x34($sp)
/* 0AA0 */ sw     $s3, 0x30($sp)
/* 0AA4 */ sw     $s2, 0x2C($sp)
/* 0AA8 */ sw     $s1, 0x28($sp)
/* 0AAC */ sw     $s0, 0x24($sp)
/* 0AB0 */ lw     $t9, GOT_text($gp)
/* 0AB4 */ or     $a1, $s5, $zero
/* 0AB8 */ or     $a2, $s6, $zero
/* 0ABC */ addiu  $t9, $t9, %lo(objcollideMakeLocalMatrix)
/* 0AC0 */ jalr   $t9
/* 0AC4 */ nop
/* 0AC8 */ lbu    $t6, 0x258($s5)
/* 0ACC */ lw     $gp, 0x40($sp)
/* 0AD0 */ or     $s0, $zero, $zero
/* 0AD4 */ andi   $t7, $t6, 0xF
/* 0AD8 */ blez   $t7, .LB40
/* 0ADC */ or     $s1, $zero, $zero
/* 0AE0 */ addiu  $s2, $s5, 0xE0
/* 0AE4 */ addiu  $s3, $s5, 0xE4
/* 0AE8 */ addiu  $s4, $s5, 0xE8
.LAEC:
/* 0AEC */ lw     $t8, 0xD8($s5)
/* 0AF0 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 0AF4 */ or     $a0, $s6, $zero
/* 0AF8 */ addu   $v0, $t8, $s1
/* 0AFC */ lw     $a1, 0x0($v0)
/* 0B00 */ lw     $a2, 0x4($v0)
/* 0B04 */ lw     $a3, 0x8($v0)
/* 0B08 */ sw     $s4, 0x18($sp)
/* 0B0C */ sw     $s3, 0x14($sp)
/* 0B10 */ jalr   $t9
/* 0B14 */ sw     $s2, 0x10($sp)
/* 0B18 */ lbu    $t9, 0x258($s5)
/* 0B1C */ addiu  $s0, $s0, 0x1
/* 0B20 */ lw     $gp, 0x40($sp)
/* 0B24 */ andi   $t0, $t9, 0xF
/* 0B28 */ slt    $at, $s0, $t0
/* 0B2C */ addiu  $s1, $s1, 0xC
/* 0B30 */ addiu  $s2, $s2, 0xC
/* 0B34 */ addiu  $s3, $s3, 0xC
/* 0B38 */ bnez   $at, .LAEC
/* 0B3C */ addiu  $s4, $s4, 0xC
.LB40:
/* 0B40 */ lw     $ra, 0x44($sp)
/* 0B44 */ lw     $s0, 0x24($sp)
/* 0B48 */ lw     $s1, 0x28($sp)
/* 0B4C */ lw     $s2, 0x2C($sp)
/* 0B50 */ lw     $s3, 0x30($sp)
/* 0B54 */ lw     $s4, 0x34($sp)
/* 0B58 */ lw     $s5, 0x38($sp)
/* 0B5C */ lw     $s6, 0x3C($sp)
/* 0B60 */ jr     $ra
/* 0B64 */ addiu  $sp, $sp, 0xA8

# Puts the spheres at the object's place.
glabel objcollideMoveSpheres
/* 0B68 */ lui    $gp, 0x0
/* 0B6C */ ori    $gp, $gp, 0x0
/* 0B70 */ nop
/* 0B74 */ addiu  $sp, $sp, -0xB0
/* 0B78 */ sw     $s7, 0x40($sp)
/* 0B7C */ sw     $s6, 0x3C($sp)
/* 0B80 */ or     $s6, $a1, $zero
/* 0B84 */ addiu  $s7, $sp, 0x68
/* 0B88 */ sw     $ra, 0x4C($sp)
/* 0B8C */ sw     $fp, 0x48($sp)
/* 0B90 */ sw     $gp, 0x44($sp)
/* 0B94 */ sw     $s5, 0x38($sp)
/* 0B98 */ sw     $s4, 0x34($sp)
/* 0B9C */ sw     $s3, 0x30($sp)
/* 0BA0 */ sw     $s2, 0x2C($sp)
/* 0BA4 */ sw     $s1, 0x28($sp)
/* 0BA8 */ sw     $s0, 0x24($sp)
/* 0BAC */ lw     $t9, GOT_text($gp)
/* 0BB0 */ or     $a1, $s6, $zero
/* 0BB4 */ or     $a2, $s7, $zero
/* 0BB8 */ addiu  $t9, $t9, %lo(objcollideMakeWorldMatrix)
/* 0BBC */ jalr   $t9
/* 0BC0 */ nop
/* 0BC4 */ lbu    $t6, 0x258($s6)
/* 0BC8 */ lw     $gp, 0x44($sp)
/* 0BCC */ or     $s0, $zero, $zero
/* 0BD0 */ sra    $t7, $t6, 4
/* 0BD4 */ blez   $t7, .LC4C
/* 0BD8 */ or     $s1, $zero, $zero
/* 0BDC */ addiu  $s2, $s6, 0x8
/* 0BE0 */ addiu  $s3, $s6, 0xC
/* 0BE4 */ addiu  $s4, $s6, 0x10
/* 0BE8 */ or     $s5, $s6, $zero
/* 0BEC */ addiu  $fp, $zero, -0x1
.LBF0:
/* 0BF0 */ lw     $t8, 0x4($s6)
/* 0BF4 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 0BF8 */ or     $a0, $s7, $zero
/* 0BFC */ addu   $v0, $t8, $s1
/* 0C00 */ lw     $a1, 0x0($v0)
/* 0C04 */ lw     $a2, 0x4($v0)
/* 0C08 */ lw     $a3, 0x8($v0)
/* 0C0C */ sw     $s4, 0x18($sp)
/* 0C10 */ sw     $s3, 0x14($sp)
/* 0C14 */ jalr   $t9
/* 0C18 */ sw     $s2, 0x10($sp)
/* 0C1C */ lw     $gp, 0x44($sp)
/* 0C20 */ sb     $fp, 0xB8($s5)
/* 0C24 */ lbu    $t9, 0x258($s6)
/* 0C28 */ addiu  $s0, $s0, 0x1
/* 0C2C */ addiu  $s5, $s5, 0x1
/* 0C30 */ sra    $t0, $t9, 4
/* 0C34 */ slt    $at, $s0, $t0
/* 0C38 */ addiu  $s1, $s1, 0xC
/* 0C3C */ addiu  $s2, $s2, 0xC
/* 0C40 */ addiu  $s3, $s3, 0xC
/* 0C44 */ bnez   $at, .LBF0
/* 0C48 */ addiu  $s4, $s4, 0xC
.LC4C:
/* 0C4C */ lw     $ra, 0x4C($sp)
/* 0C50 */ lw     $s0, 0x24($sp)
/* 0C54 */ lw     $s1, 0x28($sp)
/* 0C58 */ lw     $s2, 0x2C($sp)
/* 0C5C */ lw     $s3, 0x30($sp)
/* 0C60 */ lw     $s4, 0x34($sp)
/* 0C64 */ lw     $s5, 0x38($sp)
/* 0C68 */ lw     $s6, 0x3C($sp)
/* 0C6C */ lw     $s7, 0x40($sp)
/* 0C70 */ lw     $fp, 0x48($sp)
/* 0C74 */ jr     $ra
/* 0C78 */ addiu  $sp, $sp, 0xB0

# Heights of the ground at a point, kept until the next object.
# export 6
glabel objcollideGetHeights
/* 0C7C */ lui    $gp, 0x0
/* 0C80 */ ori    $gp, $gp, 0x0
/* 0C84 */ nop
/* 0C88 */ lw     $v0, GOT_bss($gp)
/* 0C8C */ addiu  $sp, $sp, -0x50
/* 0C90 */ mtc1   $a1, $f12
/* 0C94 */ mtc1   $a2, $f14
/* 0C98 */ sw     $ra, 0x2C($sp)
/* 0C9C */ sw     $gp, 0x28($sp)
/* 0CA0 */ sw     $a3, 0x5C($sp)
/* 0CA4 */ addiu  $v0, $v0, %lo(bss_0)
/* 0CA8 */ lw     $t6, 0x0($v0)
/* 0CAC */ addiu  $t8, $sp, 0x4C
/* 0CB0 */ beq    $a0, $t6, .LDCC
/* 0CB4 */ nop
/* 0CB8 */ lw     $t7, 0x60($sp)
/* 0CBC */ mfc1   $a1, $f12
/* 0CC0 */ mfc1   $a3, $f14
/* 0CC4 */ beqz   $t7, .LCD4
/* 0CC8 */ sw     $a0, 0x0($v0)
/* 0CCC */ b      .LCD8
/* 0CD0 */ or     $v0, $zero, $zero
.LCD4:
/* 0CD4 */ addiu  $v0, $zero, -0x1
.LCD8:
/* 0CD8 */ lw     $t9, GOT_hitTrackGetHeights($gp)
/* 0CDC */ lw     $a2, 0x1C($a0)
/* 0CE0 */ sw     $zero, 0x18($sp)
/* 0CE4 */ sw     $v0, 0x14($sp)
/* 0CE8 */ jalr   $t9
/* 0CEC */ sw     $t8, 0x10($sp)
/* 0CF0 */ lw     $gp, 0x28($sp)
/* 0CF4 */ or     $a1, $v0, $zero
/* 0CF8 */ lw     $a3, GOT_bss($gp)
/* 0CFC */ addiu  $a3, $a3, %lo(bss_170)
/* 0D00 */ blez   $v0, .LDCC
/* 0D04 */ sw     $v0, 0x0($a3)
/* 0D08 */ lw     $v0, 0x4C($sp)
/* 0D0C */ lw     $v1, GOT_bss($gp)
/* 0D10 */ sll    $t9, $a1, 2
/* 0D14 */ addu   $a0, $t9, $v0
/* 0D18 */ addiu  $v1, $v1, %lo(bss_8)
/* 0D1C */ addiu  $v0, $v0, 0x4
/* 0D20 */ sltu   $at, $v0, $a0
/* 0D24 */ beqz   $at, .LD84
/* 0D28 */ lw     $t0, -0x4($v0)
.LD2C:
/* 0D2C */ lwc1   $f18, 0x0($t0)
/* 0D30 */ addiu  $v0, $v0, 0x4
/* 0D34 */ sltu   $at, $v0, $a0
/* 0D38 */ swc1   $f18, 0x0($v1)
/* 0D3C */ lw     $t1, -0x8($v0)
/* 0D40 */ addiu  $v1, $v1, 0x18
/* 0D44 */ lwc1   $f18, 0x4($t1)
/* 0D48 */ swc1   $f18, -0x14($v1)
/* 0D4C */ lw     $t2, -0x8($v0)
/* 0D50 */ lwc1   $f18, 0x8($t2)
/* 0D54 */ swc1   $f18, -0x10($v1)
/* 0D58 */ lw     $t3, -0x8($v0)
/* 0D5C */ lwc1   $f18, 0xC($t3)
/* 0D60 */ swc1   $f18, -0xC($v1)
/* 0D64 */ lw     $t4, -0x8($v0)
/* 0D68 */ lw     $t5, 0x10($t4)
/* 0D6C */ sw     $t5, -0x8($v1)
/* 0D70 */ lw     $t6, -0x8($v0)
/* 0D74 */ lb     $t7, 0x14($t6)
/* 0D78 */ sb     $t7, -0x4($v1)
/* 0D7C */ bnez   $at, .LD2C
/* 0D80 */ lw     $t0, -0x4($v0)
.LD84:
/* 0D84 */ lwc1   $f18, 0x0($t0)
/* 0D88 */ addiu  $v1, $v1, 0x18
/* 0D8C */ swc1   $f18, -0x18($v1)
/* 0D90 */ lw     $t1, -0x4($v0)
/* 0D94 */ lwc1   $f18, 0x4($t1)
/* 0D98 */ swc1   $f18, -0x14($v1)
/* 0D9C */ lw     $t2, -0x4($v0)
/* 0DA0 */ lwc1   $f18, 0x8($t2)
/* 0DA4 */ swc1   $f18, -0x10($v1)
/* 0DA8 */ lw     $t3, -0x4($v0)
/* 0DAC */ lwc1   $f18, 0xC($t3)
/* 0DB0 */ swc1   $f18, -0xC($v1)
/* 0DB4 */ lw     $t4, -0x4($v0)
/* 0DB8 */ lw     $t5, 0x10($t4)
/* 0DBC */ sw     $t5, -0x8($v1)
/* 0DC0 */ lw     $t6, -0x4($v0)
/* 0DC4 */ lb     $t7, 0x14($t6)
/* 0DC8 */ sb     $t7, -0x4($v1)
.LDCC:
/* 0DCC */ lw     $a3, GOT_bss($gp)
/* 0DD0 */ lw     $t9, 0x5C($sp)
/* 0DD4 */ lw     $v0, GOT_bss($gp)
/* 0DD8 */ addiu  $a3, $a3, %lo(bss_170)
/* 0DDC */ lw     $t8, 0x0($a3)
/* 0DE0 */ addiu  $v0, $v0, %lo(bss_8)
/* 0DE4 */ sw     $t8, 0x0($t9)
/* 0DE8 */ lw     $ra, 0x2C($sp)
/* 0DEC */ jr     $ra
/* 0DF0 */ addiu  $sp, $sp, 0x50

# First upward surface below a height.
# export 8
glabel objcollideFindFloor
/* 0DF4 */ lui    $gp, 0x0
/* 0DF8 */ ori    $gp, $gp, 0x0
/* 0DFC */ nop
/* 0E00 */ addiu  $sp, $sp, -0x48
/* 0E04 */ mtc1   $a1, $f12
/* 0E08 */ mtc1   $a3, $f14
/* 0E0C */ sw     $ra, 0x24($sp)
/* 0E10 */ sw     $gp, 0x20($sp)
/* 0E14 */ sw     $a2, 0x50($sp)
/* 0E18 */ lw     $t9, GOT_objcollideGetHeights($gp)
/* 0E1C */ mfc1   $a1, $f12
/* 0E20 */ mfc1   $a2, $f14
/* 0E24 */ addiu  $t6, $zero, 0x1
/* 0E28 */ sw     $t6, 0x10($sp)
/* 0E2C */ jalr   $t9
/* 0E30 */ addiu  $a3, $sp, 0x40
/* 0E34 */ lw     $t7, 0x40($sp)
/* 0E38 */ lw     $gp, 0x20($sp)
/* 0E3C */ lwc1   $f14, 0x50($sp)
/* 0E40 */ blez   $t7, .LFA4
/* 0E44 */ or     $a0, $zero, $zero
/* 0E48 */ andi   $a2, $t7, 0x3
/* 0E4C */ beqz   $a2, .LEB8
/* 0E50 */ or     $a1, $a2, $zero
/* 0E54 */ lwc1   $f4, 0x58($sp)
/* 0E58 */ sll    $t8, $zero, 2
/* 0E5C */ subu   $t8, $t8, $zero
/* 0E60 */ sll    $t8, $t8, 3
/* 0E64 */ mtc1   $zero, $f12
/* 0E68 */ addu   $v1, $v0, $t8
/* 0E6C */ add.s  $f0, $f14, $f4
.LE70:
/* 0E70 */ lwc1   $f2, 0x0($v1)
/* 0E74 */ addiu  $a0, $a0, 0x1
/* 0E78 */ c.lt.s $f2, $f0
/* 0E7C */ nop
/* 0E80 */ bc1f   .LEA4
/* 0E84 */ nop
/* 0E88 */ lwc1   $f6, 0x8($v1)
/* 0E8C */ c.lt.s $f12, $f6
/* 0E90 */ nop
/* 0E94 */ bc1f   .LEA4
/* 0E98 */ nop
/* 0E9C */ b      .LFA8
/* 0EA0 */ mov.s  $f0, $f2
.LEA4:
/* 0EA4 */ bne    $a1, $a0, .LE70
/* 0EA8 */ addiu  $v1, $v1, 0x18
/* 0EAC */ lw     $t9, 0x40($sp)
/* 0EB0 */ beql   $a0, $t9, .LFA8
/* 0EB4 */ mov.s  $f0, $f14
.LEB8:
/* 0EB8 */ lwc1   $f8, 0x58($sp)
/* 0EBC */ sll    $t0, $a0, 2
/* 0EC0 */ subu   $t0, $t0, $a0
/* 0EC4 */ sll    $t0, $t0, 3
/* 0EC8 */ mtc1   $zero, $f12
/* 0ECC */ addu   $v1, $v0, $t0
/* 0ED0 */ add.s  $f0, $f14, $f8
.LED4:
/* 0ED4 */ lwc1   $f2, 0x0($v1)
/* 0ED8 */ c.lt.s $f2, $f0
/* 0EDC */ nop
/* 0EE0 */ bc1fl  .LF08
/* 0EE4 */ lwc1   $f2, 0x18($v1)
/* 0EE8 */ lwc1   $f10, 0x8($v1)
/* 0EEC */ c.lt.s $f12, $f10
/* 0EF0 */ nop
/* 0EF4 */ bc1fl  .LF08
/* 0EF8 */ lwc1   $f2, 0x18($v1)
/* 0EFC */ b      .LFA8
/* 0F00 */ mov.s  $f0, $f2
/* 0F04 */ lwc1   $f2, 0x18($v1)
.LF08:
/* 0F08 */ c.lt.s $f2, $f0
/* 0F0C */ nop
/* 0F10 */ bc1fl  .LF38
/* 0F14 */ lwc1   $f2, 0x30($v1)
/* 0F18 */ lwc1   $f16, 0x20($v1)
/* 0F1C */ c.lt.s $f12, $f16
/* 0F20 */ nop
/* 0F24 */ bc1fl  .LF38
/* 0F28 */ lwc1   $f2, 0x30($v1)
/* 0F2C */ b      .LFA8
/* 0F30 */ mov.s  $f0, $f2
/* 0F34 */ lwc1   $f2, 0x30($v1)
.LF38:
/* 0F38 */ c.lt.s $f2, $f0
/* 0F3C */ nop
/* 0F40 */ bc1fl  .LF68
/* 0F44 */ lwc1   $f2, 0x48($v1)
/* 0F48 */ lwc1   $f18, 0x38($v1)
/* 0F4C */ c.lt.s $f12, $f18
/* 0F50 */ nop
/* 0F54 */ bc1fl  .LF68
/* 0F58 */ lwc1   $f2, 0x48($v1)
/* 0F5C */ b      .LFA8
/* 0F60 */ mov.s  $f0, $f2
/* 0F64 */ lwc1   $f2, 0x48($v1)
.LF68:
/* 0F68 */ lw     $t1, 0x40($sp)
/* 0F6C */ c.lt.s $f2, $f0
/* 0F70 */ nop
/* 0F74 */ bc1fl  .LF9C
/* 0F78 */ addiu  $a0, $a0, 0x4
/* 0F7C */ lwc1   $f4, 0x50($v1)
/* 0F80 */ c.lt.s $f12, $f4
/* 0F84 */ nop
/* 0F88 */ bc1fl  .LF9C
/* 0F8C */ addiu  $a0, $a0, 0x4
/* 0F90 */ b      .LFA8
/* 0F94 */ mov.s  $f0, $f2
/* 0F98 */ addiu  $a0, $a0, 0x4
.LF9C:
/* 0F9C */ bne    $a0, $t1, .LED4
/* 0FA0 */ addiu  $v1, $v1, 0x60
.LFA4:
/* 0FA4 */ mov.s  $f0, $f14
.LFA8:
/* 0FA8 */ lw     $ra, 0x24($sp)
/* 0FAC */ addiu  $sp, $sp, 0x48
/* 0FB0 */ jr     $ra
/* 0FB4 */ nop

# Puts all points at the object, so that a jump is not tested as a movement.
# export 7
glabel objcollideReset
/* 0FB8 */ lui    $gp, 0x0
/* 0FBC */ ori    $gp, $gp, 0x0
/* 0FC0 */ nop
/* 0FC4 */ addiu  $sp, $sp, -0x30
/* 0FC8 */ sw     $s0, 0x24($sp)
/* 0FCC */ or     $s0, $a1, $zero
/* 0FD0 */ sw     $ra, 0x2C($sp)
/* 0FD4 */ sw     $gp, 0x28($sp)
/* 0FD8 */ lwc1   $f12, 0xC($a0)
/* 0FDC */ lwc1   $f14, 0x10($a0)
/* 0FE0 */ lw     $a2, 0x14($a0)
/* 0FE4 */ addiu  $t6, $a0, 0x1C
/* 0FE8 */ addiu  $t7, $a0, 0x20
/* 0FEC */ lw     $t9, GOT_carrierToWorld($gp)
/* 0FF0 */ sw     $t7, 0x14($sp)
/* 0FF4 */ sw     $t6, 0x10($sp)
/* 0FF8 */ lw     $t8, 0x30($a0)
/* 0FFC */ sw     $a0, 0x30($sp)
/* 1000 */ addiu  $a3, $a0, 0x18
/* 1004 */ jalr   $t9
/* 1008 */ sw     $t8, 0x18($sp)
/* 100C */ lbu    $a1, 0x258($s0)
/* 1010 */ lw     $gp, 0x28($sp)
/* 1014 */ lw     $a0, 0x30($sp)
/* 1018 */ sra    $t9, $a1, 4
/* 101C */ blez   $t9, .L106C
/* 1020 */ or     $v1, $zero, $zero
/* 1024 */ lui    $at, 0x40A0
/* 1028 */ mtc1   $at, $f0
/* 102C */ or     $v0, $s0, $zero
/* 1030 */ lwc1   $f4, 0x18($a0)
.L1034:
/* 1034 */ addiu  $v1, $v1, 0x1
/* 1038 */ addiu  $v0, $v0, 0xC
/* 103C */ swc1   $f4, 0x2C($v0)
/* 1040 */ lwc1   $f6, 0x1C($a0)
/* 1044 */ add.s  $f8, $f6, $f0
/* 1048 */ swc1   $f8, 0x30($v0)
/* 104C */ lwc1   $f10, 0x20($a0)
/* 1050 */ swc1   $f10, 0x34($v0)
/* 1054 */ lbu    $a1, 0x258($s0)
/* 1058 */ sra    $t0, $a1, 4
/* 105C */ slt    $at, $v1, $t0
/* 1060 */ bnel   $at, $zero, .L1034
/* 1064 */ lwc1   $f4, 0x18($a0)
/* 1068 */ or     $v1, $zero, $zero
.L106C:
/* 106C */ lui    $at, 0x40A0
/* 1070 */ mtc1   $at, $f0
/* 1074 */ andi   $t1, $a1, 0xF
/* 1078 */ blez   $t1, .L10B8
/* 107C */ or     $v0, $s0, $zero
/* 1080 */ lwc1   $f16, 0x18($a0)
.L1084:
/* 1084 */ addiu  $v1, $v1, 0x1
/* 1088 */ addiu  $v0, $v0, 0xC
/* 108C */ swc1   $f16, 0x104($v0)
/* 1090 */ lwc1   $f18, 0x1C($a0)
/* 1094 */ add.s  $f4, $f18, $f0
/* 1098 */ swc1   $f4, 0x108($v0)
/* 109C */ lwc1   $f6, 0x20($a0)
/* 10A0 */ swc1   $f6, 0x10C($v0)
/* 10A4 */ lbu    $t2, 0x258($s0)
/* 10A8 */ andi   $t3, $t2, 0xF
/* 10AC */ slt    $at, $v1, $t3
/* 10B0 */ bnel   $at, $zero, .L1084
/* 10B4 */ lwc1   $f16, 0x18($a0)
.L10B8:
/* 10B8 */ lb     $t4, 0x257($s0)
/* 10BC */ addiu  $at, $zero, 0x2
/* 10C0 */ sb     $zero, 0x25C($s0)
/* 10C4 */ beq    $t4, $at, .L1134
/* 10C8 */ sb     $zero, 0x25B($s0)
/* 10CC */ lw     $at, GOT_ro($gp)
/* 10D0 */ lbu    $t5, 0x258($s0)
/* 10D4 */ mtc1   $zero, $f12
/* 10D8 */ lwc1   $f0, %lo(ro_44)($at)
/* 10DC */ lw     $at, GOT_ro($gp)
/* 10E0 */ sra    $t6, $t5, 4
/* 10E4 */ or     $v1, $zero, $zero
/* 10E8 */ lwc1   $f2, %lo(ro_48)($at)
/* 10EC */ sw     $zero, 0xD4($s0)
/* 10F0 */ swc1   $f0, 0x1B8($s0)
/* 10F4 */ swc1   $f0, 0x1B4($s0)
/* 10F8 */ swc1   $f12, 0x1B0($s0)
/* 10FC */ swc1   $f12, 0x1A8($s0)
/* 1100 */ blez   $t6, .L1134
/* 1104 */ swc1   $f2, 0x1AC($s0)
/* 1108 */ or     $v0, $s0, $zero
/* 110C */ swc1   $f0, 0x1FC($v0)
.L1110:
/* 1110 */ swc1   $f0, 0x1EC($v0)
/* 1114 */ swc1   $f2, 0x1CC($v0)
/* 1118 */ lbu    $t7, 0x258($s0)
/* 111C */ addiu  $v1, $v1, 0x1
/* 1120 */ addiu  $v0, $v0, 0x4
/* 1124 */ sra    $t8, $t7, 4
/* 1128 */ slt    $at, $v1, $t8
/* 112C */ bnel   $at, $zero, .L1110
/* 1130 */ swc1   $f0, 0x1FC($v0)
.L1134:
/* 1134 */ lw     $ra, 0x2C($sp)
/* 1138 */ lw     $s0, 0x24($sp)
/* 113C */ addiu  $sp, $sp, 0x30
/* 1140 */ jr     $ra
/* 1144 */ nop

# Matrix from the angles and world position of the object.
glabel objcollideMakeWorldMatrix
/* 1148 */ lui    $gp, 0x0
/* 114C */ ori    $gp, $gp, 0x0
/* 1150 */ nop
/* 1154 */ addiu  $sp, $sp, -0x38
/* 1158 */ sw     $ra, 0x1C($sp)
/* 115C */ sw     $gp, 0x18($sp)
/* 1160 */ or     $a3, $a0, $zero
/* 1164 */ lh     $t6, 0x0($a3)
/* 1168 */ lui    $at, 0x3F80
/* 116C */ mtc1   $at, $f4
/* 1170 */ sh     $t6, 0x20($sp)
/* 1174 */ lw     $t7, 0x0($a1)
/* 1178 */ andi   $t8, $t7, 0x20
/* 117C */ beql   $t8, $zero, .L1194
/* 1180 */ lh     $t9, 0x2($a3)
/* 1184 */ sh     $zero, 0x22($sp)
/* 1188 */ b      .L11A0
/* 118C */ sh     $zero, 0x24($sp)
/* 1190 */ lh     $t9, 0x2($a3)
.L1194:
/* 1194 */ sh     $t9, 0x22($sp)
/* 1198 */ lh     $t0, 0x4($a3)
/* 119C */ sh     $t0, 0x24($sp)
.L11A0:
/* 11A0 */ swc1   $f4, 0x28($sp)
/* 11A4 */ lwc1   $f6, 0x18($a3)
/* 11A8 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 11AC */ or     $a0, $a2, $zero
/* 11B0 */ swc1   $f6, 0x2C($sp)
/* 11B4 */ lwc1   $f8, 0x1C($a3)
/* 11B8 */ addiu  $a1, $sp, 0x20
/* 11BC */ swc1   $f8, 0x30($sp)
/* 11C0 */ lwc1   $f10, 0x20($a3)
/* 11C4 */ jalr   $t9
/* 11C8 */ swc1   $f10, 0x34($sp)
/* 11CC */ lw     $gp, 0x18($sp)
/* 11D0 */ lw     $ra, 0x1C($sp)
/* 11D4 */ addiu  $sp, $sp, 0x38
/* 11D8 */ jr     $ra
/* 11DC */ nop

# Matrix from the angles and own position of the object.
glabel objcollideMakeLocalMatrix
/* 11E0 */ lui    $gp, 0x0
/* 11E4 */ ori    $gp, $gp, 0x0
/* 11E8 */ nop
/* 11EC */ addiu  $sp, $sp, -0x38
/* 11F0 */ sw     $ra, 0x1C($sp)
/* 11F4 */ sw     $gp, 0x18($sp)
/* 11F8 */ or     $a3, $a0, $zero
/* 11FC */ lh     $t6, 0x0($a3)
/* 1200 */ lui    $at, 0x3F80
/* 1204 */ mtc1   $at, $f4
/* 1208 */ sh     $t6, 0x20($sp)
/* 120C */ lw     $t7, 0x0($a1)
/* 1210 */ andi   $t8, $t7, 0x20
/* 1214 */ beql   $t8, $zero, .L122C
/* 1218 */ lh     $t9, 0x2($a3)
/* 121C */ sh     $zero, 0x22($sp)
/* 1220 */ b      .L1238
/* 1224 */ sh     $zero, 0x24($sp)
/* 1228 */ lh     $t9, 0x2($a3)
.L122C:
/* 122C */ sh     $t9, 0x22($sp)
/* 1230 */ lh     $t0, 0x4($a3)
/* 1234 */ sh     $t0, 0x24($sp)
.L1238:
/* 1238 */ swc1   $f4, 0x28($sp)
/* 123C */ lwc1   $f6, 0xC($a3)
/* 1240 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 1244 */ or     $a0, $a2, $zero
/* 1248 */ swc1   $f6, 0x2C($sp)
/* 124C */ lwc1   $f8, 0x10($a3)
/* 1250 */ addiu  $a1, $sp, 0x20
/* 1254 */ swc1   $f8, 0x30($sp)
/* 1258 */ lwc1   $f10, 0x14($a3)
/* 125C */ jalr   $t9
/* 1260 */ swc1   $f10, 0x34($sp)
/* 1264 */ lw     $gp, 0x18($sp)
/* 1268 */ lw     $ra, 0x1C($sp)
/* 126C */ addiu  $sp, $sp, 0x38
/* 1270 */ jr     $ra
/* 1274 */ nop

# Tests the line points with hitLinesMove and takes the mean as new place.
glabel objcollideTestLines
/* 1278 */ lui    $gp, 0x0
/* 127C */ ori    $gp, $gp, 0x0
/* 1280 */ nop
/* 1284 */ addiu  $sp, $sp, -0xD0
/* 1288 */ sw     $s3, 0x38($sp)
/* 128C */ sw     $s2, 0x34($sp)
/* 1290 */ or     $s2, $a0, $zero
/* 1294 */ or     $s3, $a1, $zero
/* 1298 */ sw     $ra, 0x54($sp)
/* 129C */ sw     $fp, 0x50($sp)
/* 12A0 */ sw     $gp, 0x4C($sp)
/* 12A4 */ sw     $s7, 0x48($sp)
/* 12A8 */ sw     $s6, 0x44($sp)
/* 12AC */ sw     $s5, 0x40($sp)
/* 12B0 */ sw     $s4, 0x3C($sp)
/* 12B4 */ sw     $s1, 0x30($sp)
/* 12B8 */ sw     $s0, 0x2C($sp)
/* 12BC */ lbu    $t6, 0x258($s3)
/* 12C0 */ or     $s0, $zero, $zero
/* 12C4 */ addiu  $s4, $s3, 0x110
/* 12C8 */ andi   $t7, $t6, 0xF
/* 12CC */ sb     $t7, 0x7B($sp)
/* 12D0 */ sb     $zero, 0x25A($s3)
/* 12D4 */ lbu    $s7, 0x7B($sp)
/* 12D8 */ addiu  $s5, $s3, 0xE0
/* 12DC */ or     $s1, $zero, $zero
/* 12E0 */ blez   $s7, .L1368
/* 12E4 */ lui    $s6, 0x20
/* 12E8 */ addiu  $fp, $s3, 0x140
.L12EC:
/* 12EC */ lw     $t8, 0x0($s3)
/* 12F0 */ or     $a0, $s4, $zero
/* 12F4 */ or     $a1, $s5, $zero
/* 12F8 */ and    $t9, $t8, $s6
/* 12FC */ beqz   $t9, .L130C
/* 1300 */ or     $a3, $zero, $zero
/* 1304 */ b      .L130C
/* 1308 */ addiu  $a3, $zero, 0x2
.L130C:
/* 130C */ lw     $t0, 0xDC($s3)
/* 1310 */ lw     $t9, GOT_hitLinesMove($gp)
/* 1314 */ addiu  $t3, $zero, -0x1
/* 1318 */ addu   $t1, $t0, $s1
/* 131C */ lw     $a2, 0x0($t1)
/* 1320 */ sw     $s2, 0x14($sp)
/* 1324 */ sw     $fp, 0x10($sp)
/* 1328 */ lb     $t2, 0x259($s3)
/* 132C */ sw     $zero, 0x24($sp)
/* 1330 */ sw     $zero, 0x20($sp)
/* 1334 */ sw     $t3, 0x1C($sp)
/* 1338 */ jalr   $t9
/* 133C */ sw     $t2, 0x18($sp)
/* 1340 */ lbu    $t4, 0x25A($s3)
/* 1344 */ sllv   $t5, $v0, $s0
/* 1348 */ addiu  $s0, $s0, 0x1
/* 134C */ lw     $gp, 0x4C($sp)
/* 1350 */ or     $t6, $t4, $t5
/* 1354 */ addiu  $s1, $s1, 0x4
/* 1358 */ addiu  $s4, $s4, 0xC
/* 135C */ addiu  $s5, $s5, 0xC
/* 1360 */ bne    $s0, $s7, .L12EC
/* 1364 */ sb     $t6, 0x25A($s3)
.L1368:
/* 1368 */ slti   $at, $s7, 0x2
/* 136C */ bnel   $at, $zero, .L1440
/* 1370 */ lwc1   $f4, 0xE0($s3)
/* 1374 */ mtc1   $zero, $f0
/* 1378 */ sll    $s6, $s7, 2
/* 137C */ subu   $s6, $s6, $s7
/* 1380 */ swc1   $f0, 0xC($s2)
/* 1384 */ blez   $s6, .L13F0
/* 1388 */ swc1   $f0, 0x14($s2)
/* 138C */ sll    $t7, $s6, 2
/* 1390 */ addu   $v0, $t7, $s3
/* 1394 */ or     $s0, $s3, $zero
/* 1398 */ addiu  $s0, $s0, 0xC
/* 139C */ sltu   $at, $s0, $v0
/* 13A0 */ beqz   $at, .L13D4
/* 13A4 */ lwc1   $f18, 0xC($s2)
.L13A8:
/* 13A8 */ lwc1   $f16, 0xD4($s0)
/* 13AC */ lwc1   $f14, 0x14($s2)
/* 13B0 */ addiu  $s0, $s0, 0xC
/* 13B4 */ add.s  $f16, $f18, $f16
/* 13B8 */ sltu   $at, $s0, $v0
/* 13BC */ swc1   $f16, 0xC($s2)
/* 13C0 */ lwc1   $f16, 0xD0($s0)
/* 13C4 */ lwc1   $f18, 0xC($s2)
/* 13C8 */ add.s  $f16, $f14, $f16
/* 13CC */ bnez   $at, .L13A8
/* 13D0 */ swc1   $f16, 0x14($s2)
.L13D4:
/* 13D4 */ lwc1   $f16, 0xD4($s0)
/* 13D8 */ lwc1   $f14, 0x14($s2)
/* 13DC */ add.s  $f16, $f18, $f16
/* 13E0 */ swc1   $f16, 0xC($s2)
/* 13E4 */ lwc1   $f16, 0xDC($s0)
/* 13E8 */ add.s  $f16, $f14, $f16
/* 13EC */ swc1   $f16, 0x14($s2)
.L13F0:
/* 13F0 */ lbu    $t8, 0x7B($sp)
/* 13F4 */ lui    $at, 0x3F80
/* 13F8 */ mtc1   $at, $f4
/* 13FC */ mtc1   $t8, $f6
/* 1400 */ lui    $at, 0x4F80
/* 1404 */ bgez   $t8, .L1418
/* 1408 */ cvt.s.w $f8, $f6
/* 140C */ mtc1   $at, $f10
/* 1410 */ nop
/* 1414 */ add.s  $f8, $f8, $f10
.L1418:
/* 1418 */ div.s  $f0, $f4, $f8
/* 141C */ lwc1   $f16, 0xC($s2)
/* 1420 */ lwc1   $f6, 0x14($s2)
/* 1424 */ mul.s  $f18, $f16, $f0
/* 1428 */ nop
/* 142C */ mul.s  $f10, $f6, $f0
/* 1430 */ swc1   $f18, 0xC($s2)
/* 1434 */ b      .L1454
/* 1438 */ swc1   $f10, 0x14($s2)
/* 143C */ lwc1   $f4, 0xE0($s3)
.L1440:
/* 1440 */ sll    $s6, $s7, 2
/* 1444 */ subu   $s6, $s6, $s7
/* 1448 */ swc1   $f4, 0xC($s2)
/* 144C */ lwc1   $f8, 0xE8($s3)
/* 1450 */ swc1   $f8, 0x14($s2)
.L1454:
/* 1454 */ lw     $t9, GOT_text($gp)
/* 1458 */ addiu  $s5, $sp, 0x90
/* 145C */ or     $a2, $s5, $zero
/* 1460 */ addiu  $t9, $t9, %lo(objcollideMakeLocalMatrix)
/* 1464 */ or     $a0, $s2, $zero
/* 1468 */ jalr   $t9
/* 146C */ or     $a1, $s3, $zero
/* 1470 */ blez   $s6, .L14EC
/* 1474 */ lw     $gp, 0x4C($sp)
/* 1478 */ sll    $t9, $s6, 2
/* 147C */ addu   $s4, $t9, $s3
/* 1480 */ addiu  $s4, $s4, 0x114
/* 1484 */ addiu  $s6, $sp, 0x8C
/* 1488 */ or     $s1, $zero, $zero
/* 148C */ or     $s0, $s3, $zero
/* 1490 */ addiu  $s2, $s3, 0x114
/* 1494 */ addiu  $s7, $sp, 0x88
.L1498:
/* 1498 */ lwc1   $f16, 0xE0($s0)
/* 149C */ lwc1   $f18, 0xE8($s0)
/* 14A0 */ or     $a0, $s5, $zero
/* 14A4 */ swc1   $f16, 0x110($s0)
/* 14A8 */ swc1   $f18, 0x118($s0)
/* 14AC */ lw     $t0, 0xD8($s3)
/* 14B0 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 14B4 */ addu   $v0, $t0, $s1
/* 14B8 */ lw     $a1, 0x0($v0)
/* 14BC */ lw     $a2, 0x4($v0)
/* 14C0 */ lw     $a3, 0x8($v0)
/* 14C4 */ sw     $s7, 0x18($sp)
/* 14C8 */ sw     $s2, 0x14($sp)
/* 14CC */ jalr   $t9
/* 14D0 */ sw     $s6, 0x10($sp)
/* 14D4 */ addiu  $s2, $s2, 0xC
/* 14D8 */ sltu   $at, $s2, $s4
/* 14DC */ addiu  $s1, $s1, 0xC
/* 14E0 */ addiu  $s0, $s0, 0xC
/* 14E4 */ bnez   $at, .L1498
/* 14E8 */ lw     $gp, 0x4C($sp)
.L14EC:
/* 14EC */ lw     $ra, 0x54($sp)
/* 14F0 */ lw     $s0, 0x2C($sp)
/* 14F4 */ lw     $s1, 0x30($sp)
/* 14F8 */ lw     $s2, 0x34($sp)
/* 14FC */ lw     $s3, 0x38($sp)
/* 1500 */ lw     $s4, 0x3C($sp)
/* 1504 */ lw     $s5, 0x40($sp)
/* 1508 */ lw     $s6, 0x44($sp)
/* 150C */ lw     $s7, 0x48($sp)
/* 1510 */ lw     $fp, 0x50($sp)
/* 1514 */ jr     $ra
/* 1518 */ addiu  $sp, $sp, 0xD0

# Tests the spheres with hitTrackMoveSpheres.
glabel objcollideTestSpheres
/* 151C */ lui    $gp, 0x0
/* 1520 */ ori    $gp, $gp, 0x0
/* 1524 */ nop
/* 1528 */ addiu  $sp, $sp, -0x28
/* 152C */ sw     $s0, 0x1C($sp)
/* 1530 */ or     $s0, $a1, $zero
/* 1534 */ sw     $ra, 0x24($sp)
/* 1538 */ sw     $gp, 0x20($sp)
/* 153C */ lw     $t6, 0x0($s0)
/* 1540 */ addiu  $a1, $s0, 0x38
/* 1544 */ addiu  $a2, $s0, 0x8
/* 1548 */ andi   $t7, $t6, 0x2
/* 154C */ beqz   $t7, .L1584
/* 1550 */ addiu  $t9, $s0, 0x68
/* 1554 */ lbu    $a3, 0x258($s0)
/* 1558 */ sw     $t9, 0x10($sp)
/* 155C */ lw     $t9, GOT_hitTrackMoveSpheres($gp)
/* 1560 */ sra    $t8, $a3, 4
/* 1564 */ or     $a3, $t8, $zero
/* 1568 */ jalr   $t9
/* 156C */ sw     $zero, 0x14($sp)
/* 1570 */ lh     $t0, 0xD0($s0)
/* 1574 */ lw     $gp, 0x20($sp)
/* 1578 */ sb     $v0, 0x25C($s0)
/* 157C */ sb     $zero, 0x25B($s0)
/* 1580 */ sb     $t0, 0x25D($s0)
.L1584:
/* 1584 */ lbu    $a2, 0x258($s0)
/* 1588 */ lw     $t9, GOT_bcopy($gp)
/* 158C */ addiu  $a0, $s0, 0x8
/* 1590 */ sra    $t1, $a2, 4
/* 1594 */ sll    $t2, $t1, 2
/* 1598 */ subu   $t2, $t2, $t1
/* 159C */ sll    $a2, $t2, 2
/* 15A0 */ jalr   $t9
/* 15A4 */ addiu  $a1, $s0, 0x38
/* 15A8 */ lw     $gp, 0x20($sp)
/* 15AC */ lw     $ra, 0x24($sp)
/* 15B0 */ lw     $s0, 0x1C($sp)
/* 15B4 */ addiu  $sp, $sp, 0x28
/* 15B8 */ jr     $ra
/* 15BC */ nop

# Nearest surfaces below and above each sphere.
glabel objcollideScanHeights
/* 15C0 */ lui    $gp, 0x0
/* 15C4 */ ori    $gp, $gp, 0x0
/* 15C8 */ nop
/* 15CC */ addiu  $sp, $sp, -0x68
/* 15D0 */ sw     $s1, 0x24($sp)
/* 15D4 */ sw     $s0, 0x20($sp)
/* 15D8 */ or     $s0, $a0, $zero
/* 15DC */ or     $s1, $a1, $zero
/* 15E0 */ sw     $ra, 0x2C($sp)
/* 15E4 */ sw     $gp, 0x28($sp)
/* 15E8 */ lbu    $v0, 0x258($s1)
/* 15EC */ lw     $t8, 0x0($s1)
/* 15F0 */ lui    $at, 0x800
/* 15F4 */ sra    $t6, $v0, 4
/* 15F8 */ and    $t9, $t8, $at
/* 15FC */ bnez   $t9, .L1608
/* 1600 */ andi   $v0, $t6, 0xFF
/* 1604 */ addiu  $v0, $zero, 0x1
.L1608:
/* 1608 */ or     $t4, $zero, $zero
/* 160C */ blez   $v0, .L1A64
/* 1610 */ or     $ra, $v0, $zero
/* 1614 */ or     $t5, $s1, $zero
/* 1618 */ or     $t0, $s1, $zero
.L161C:
/* 161C */ slti   $at, $ra, 0x2
/* 1620 */ or     $t2, $zero, $zero
/* 1624 */ bnez   $at, .L1634
/* 1628 */ or     $t1, $zero, $zero
/* 162C */ lw     $at, GOT_bss($gp)
/* 1630 */ sw     $zero, %lo(bss_0)($at)
.L1634:
/* 1634 */ lw     $a1, 0x8($t5)
/* 1638 */ lw     $a2, 0x10($t5)
/* 163C */ lw     $t9, GOT_objcollideGetHeights($gp)
/* 1640 */ sw     $ra, 0x48($sp)
/* 1644 */ sw     $t5, 0x44($sp)
/* 1648 */ sw     $t4, 0x58($sp)
/* 164C */ sb     $t2, 0x57($sp)
/* 1650 */ sw     $t1, 0x5C($sp)
/* 1654 */ sw     $t0, 0x40($sp)
/* 1658 */ sw     $zero, 0x10($sp)
/* 165C */ or     $a0, $s0, $zero
/* 1660 */ jalr   $t9
/* 1664 */ addiu  $a3, $sp, 0x60
/* 1668 */ lw     $gp, 0x28($sp)
/* 166C */ lw     $t0, 0x40($sp)
/* 1670 */ lw     $t5, 0x44($sp)
/* 1674 */ lw     $at, GOT_ro($gp)
/* 1678 */ lw     $t1, 0x5C($sp)
/* 167C */ lb     $t2, 0x57($sp)
/* 1680 */ lwc1   $f14, %lo(ro_54)($at)
/* 1684 */ lui    $at, 0x40A0
/* 1688 */ mtc1   $at, $f16
/* 168C */ lw     $at, GOT_ro($gp)
/* 1690 */ lw     $t4, 0x58($sp)
/* 1694 */ lw     $ra, 0x48($sp)
/* 1698 */ lwc1   $f18, %lo(ro_58)($at)
/* 169C */ lw     $at, GOT_ro($gp)
/* 16A0 */ mtc1   $zero, $f12
/* 16A4 */ swc1   $f18, 0x1FC($t0)
/* 16A8 */ swc1   $f18, 0x1EC($t0)
/* 16AC */ lwc1   $f4, %lo(ro_5C)($at)
/* 16B0 */ lui    $at, 0x3F80
/* 16B4 */ mtc1   $zero, $f6
/* 16B8 */ mtc1   $zero, $f8
/* 16BC */ mtc1   $at, $f10
/* 16C0 */ swc1   $f12, 0x20C($t0)
/* 16C4 */ swc1   $f12, 0x22C($t0)
/* 16C8 */ swc1   $f4, 0x1CC($t0)
/* 16CC */ swc1   $f6, 0x1DC($t0)
/* 16D0 */ swc1   $f8, 0x1BC($t0)
/* 16D4 */ swc1   $f10, 0x21C($t0)
/* 16D8 */ lw     $t6, 0x60($sp)
/* 16DC */ addiu  $t3, $zero, 0xE
/* 16E0 */ addiu  $t5, $t5, 0xC
/* 16E4 */ blez   $t6, .L18C8
/* 16E8 */ andi   $v1, $t6, 0x1
/* 16EC */ beql   $v1, $zero, .L1794
/* 16F0 */ sll    $t9, $t1, 2
/* 16F4 */ lb     $t7, 0x14($v0)
/* 16F8 */ or     $v1, $v0, $zero
/* 16FC */ beql   $t3, $t7, .L1788
/* 1700 */ lw     $t8, 0x60($sp)
/* 1704 */ lwc1   $f4, 0x1C($s0)
/* 1708 */ lwc1   $f0, 0x0($v1)
/* 170C */ add.s  $f6, $f4, $f16
/* 1710 */ c.lt.s $f0, $f6
/* 1714 */ nop
/* 1718 */ bc1fl  .L1754
/* 171C */ lwc1   $f8, 0x1C($s0)
/* 1720 */ lwc1   $f8, 0x8($v1)
/* 1724 */ c.lt.s $f14, $f8
/* 1728 */ nop
/* 172C */ bc1fl  .L1754
/* 1730 */ lwc1   $f8, 0x1C($s0)
/* 1734 */ swc1   $f0, 0x1EC($t0)
/* 1738 */ lwc1   $f4, 0x0($v1)
/* 173C */ lwc1   $f10, 0x1C($s0)
/* 1740 */ addiu  $t2, $zero, 0x1
/* 1744 */ sub.s  $f6, $f10, $f4
/* 1748 */ b      .L1784
/* 174C */ swc1   $f6, 0x1BC($t0)
/* 1750 */ lwc1   $f8, 0x1C($s0)
.L1754:
/* 1754 */ lwc1   $f0, 0x0($v1)
/* 1758 */ add.s  $f10, $f8, $f16
/* 175C */ c.le.s $f10, $f0
/* 1760 */ nop
/* 1764 */ bc1fl  .L1788
/* 1768 */ lw     $t8, 0x60($sp)
/* 176C */ lwc1   $f4, 0x8($v1)
/* 1770 */ c.lt.s $f4, $f12
/* 1774 */ nop
/* 1778 */ bc1fl  .L1788
/* 177C */ lw     $t8, 0x60($sp)
/* 1780 */ swc1   $f0, 0x1CC($t0)
.L1784:
/* 1784 */ lw     $t8, 0x60($sp)
.L1788:
/* 1788 */ addiu  $t1, $zero, 0x1
/* 178C */ beq    $t1, $t8, .L18C4
/* 1790 */ sll    $t9, $t1, 2
.L1794:
/* 1794 */ subu   $t9, $t9, $t1
/* 1798 */ sll    $t9, $t9, 3
/* 179C */ addu   $v1, $v0, $t9
/* 17A0 */ lb     $t6, 0x14($v1)
.L17A4:
/* 17A4 */ beql   $t3, $t6, .L182C
/* 17A8 */ lb     $t7, 0x2C($v1)
/* 17AC */ lwc1   $f6, 0x1C($s0)
/* 17B0 */ bnez   $t2, .L17FC
/* 17B4 */ add.s  $f2, $f6, $f16
/* 17B8 */ lwc1   $f0, 0x0($v1)
/* 17BC */ c.lt.s $f0, $f2
/* 17C0 */ nop
/* 17C4 */ bc1fl  .L1800
/* 17C8 */ lwc1   $f0, 0x0($v1)
/* 17CC */ lwc1   $f8, 0x8($v1)
/* 17D0 */ c.lt.s $f14, $f8
/* 17D4 */ nop
/* 17D8 */ bc1fl  .L1800
/* 17DC */ lwc1   $f0, 0x0($v1)
/* 17E0 */ swc1   $f0, 0x1EC($t0)
/* 17E4 */ lwc1   $f4, 0x0($v1)
/* 17E8 */ lwc1   $f10, 0x1C($s0)
/* 17EC */ addiu  $t2, $zero, 0x1
/* 17F0 */ sub.s  $f6, $f10, $f4
/* 17F4 */ b      .L1828
/* 17F8 */ swc1   $f6, 0x1BC($t0)
.L17FC:
/* 17FC */ lwc1   $f0, 0x0($v1)
.L1800:
/* 1800 */ c.le.s $f2, $f0
/* 1804 */ nop
/* 1808 */ bc1fl  .L182C
/* 180C */ lb     $t7, 0x2C($v1)
/* 1810 */ lwc1   $f8, 0x8($v1)
/* 1814 */ c.lt.s $f8, $f12
/* 1818 */ nop
/* 181C */ bc1fl  .L182C
/* 1820 */ lb     $t7, 0x2C($v1)
/* 1824 */ swc1   $f0, 0x1CC($t0)
.L1828:
/* 1828 */ lb     $t7, 0x2C($v1)
.L182C:
/* 182C */ beql   $t3, $t7, .L18B4
/* 1830 */ lw     $t8, 0x60($sp)
/* 1834 */ lwc1   $f10, 0x1C($s0)
/* 1838 */ bnez   $t2, .L1884
/* 183C */ add.s  $f2, $f10, $f16
/* 1840 */ lwc1   $f0, 0x18($v1)
/* 1844 */ c.lt.s $f0, $f2
/* 1848 */ nop
/* 184C */ bc1fl  .L1888
/* 1850 */ lwc1   $f0, 0x18($v1)
/* 1854 */ lwc1   $f4, 0x20($v1)
/* 1858 */ c.lt.s $f14, $f4
/* 185C */ nop
/* 1860 */ bc1fl  .L1888
/* 1864 */ lwc1   $f0, 0x18($v1)
/* 1868 */ swc1   $f0, 0x1EC($t0)
/* 186C */ lwc1   $f8, 0x18($v1)
/* 1870 */ lwc1   $f6, 0x1C($s0)
/* 1874 */ addiu  $t2, $zero, 0x1
/* 1878 */ sub.s  $f10, $f6, $f8
/* 187C */ b      .L18B0
/* 1880 */ swc1   $f10, 0x1BC($t0)
.L1884:
/* 1884 */ lwc1   $f0, 0x18($v1)
.L1888:
/* 1888 */ c.le.s $f2, $f0
/* 188C */ nop
/* 1890 */ bc1fl  .L18B4
/* 1894 */ lw     $t8, 0x60($sp)
/* 1898 */ lwc1   $f4, 0x20($v1)
/* 189C */ c.lt.s $f4, $f12
/* 18A0 */ nop
/* 18A4 */ bc1fl  .L18B4
/* 18A8 */ lw     $t8, 0x60($sp)
/* 18AC */ swc1   $f0, 0x1CC($t0)
.L18B0:
/* 18B0 */ lw     $t8, 0x60($sp)
.L18B4:
/* 18B4 */ addiu  $t1, $t1, 0x2
/* 18B8 */ addiu  $v1, $v1, 0x30
/* 18BC */ bnel   $t1, $t8, .L17A4
/* 18C0 */ lb     $t6, 0x14($v1)
.L18C4:
/* 18C4 */ or     $t1, $zero, $zero
.L18C8:
/* 18C8 */ bnez   $t2, .L18DC
/* 18CC */ lui    $at, 0x42C8
/* 18D0 */ mtc1   $at, $f6
/* 18D4 */ nop
/* 18D8 */ swc1   $f6, 0x1BC($t0)
.L18DC:
/* 18DC */ lb     $t9, 0x25C($s1)
/* 18E0 */ addiu  $t6, $zero, 0x10
/* 18E4 */ sllv   $t7, $t6, $t4
/* 18E8 */ and    $t8, $t9, $t7
/* 18EC */ beqz   $t8, .L18F8
/* 18F0 */ addiu  $t4, $t4, 0x1
/* 18F4 */ swc1   $f12, 0x1BC($t0)
.L18F8:
/* 18F8 */ lw     $t6, 0x60($sp)
/* 18FC */ blez   $t6, .L1A3C
/* 1900 */ andi   $a0, $t6, 0x1
/* 1904 */ beql   $a0, $zero, .L1974
/* 1908 */ sll    $t7, $t1, 2
/* 190C */ lb     $a0, 0x14($v0)
/* 1910 */ or     $v1, $v0, $zero
/* 1914 */ bnel   $t3, $a0, .L1968
/* 1918 */ lw     $t9, 0x60($sp)
/* 191C */ lwc1   $f0, 0x0($v1)
/* 1920 */ lwc1   $f8, 0x1CC($t0)
/* 1924 */ c.lt.s $f0, $f8
/* 1928 */ nop
/* 192C */ bc1fl  .L1968
/* 1930 */ lw     $t9, 0x60($sp)
/* 1934 */ lwc1   $f10, 0x1EC($t0)
/* 1938 */ c.lt.s $f10, $f0
/* 193C */ nop
/* 1940 */ bc1fl  .L1968
/* 1944 */ lw     $t9, 0x60($sp)
/* 1948 */ swc1   $f0, 0x1FC($t0)
/* 194C */ lwc1   $f4, 0x4($v1)
/* 1950 */ swc1   $f4, 0x20C($t0)
/* 1954 */ lwc1   $f6, 0x8($v1)
/* 1958 */ swc1   $f6, 0x21C($t0)
/* 195C */ lwc1   $f8, 0xC($v1)
/* 1960 */ swc1   $f8, 0x22C($t0)
/* 1964 */ lw     $t9, 0x60($sp)
.L1968:
/* 1968 */ addiu  $t1, $zero, 0x1
/* 196C */ beq    $t1, $t9, .L1A3C
/* 1970 */ sll    $t7, $t1, 2
.L1974:
/* 1974 */ subu   $t7, $t7, $t1
/* 1978 */ sll    $t7, $t7, 3
/* 197C */ addu   $v1, $v0, $t7
/* 1980 */ lb     $t8, 0x14($v1)
.L1984:
/* 1984 */ bnel   $t3, $t8, .L19D8
/* 1988 */ lb     $t6, 0x2C($v1)
/* 198C */ lwc1   $f0, 0x0($v1)
/* 1990 */ lwc1   $f10, 0x1CC($t0)
/* 1994 */ c.lt.s $f0, $f10
/* 1998 */ nop
/* 199C */ bc1fl  .L19D8
/* 19A0 */ lb     $t6, 0x2C($v1)
/* 19A4 */ lwc1   $f4, 0x1EC($t0)
/* 19A8 */ c.lt.s $f4, $f0
/* 19AC */ nop
/* 19B0 */ bc1fl  .L19D8
/* 19B4 */ lb     $t6, 0x2C($v1)
/* 19B8 */ swc1   $f0, 0x1FC($t0)
/* 19BC */ lwc1   $f6, 0x4($v1)
/* 19C0 */ swc1   $f6, 0x20C($t0)
/* 19C4 */ lwc1   $f8, 0x8($v1)
/* 19C8 */ swc1   $f8, 0x21C($t0)
/* 19CC */ lwc1   $f10, 0xC($v1)
/* 19D0 */ swc1   $f10, 0x22C($t0)
/* 19D4 */ lb     $t6, 0x2C($v1)
.L19D8:
/* 19D8 */ bnel   $t3, $t6, .L1A2C
/* 19DC */ lw     $t9, 0x60($sp)
/* 19E0 */ lwc1   $f0, 0x18($v1)
/* 19E4 */ lwc1   $f4, 0x1CC($t0)
/* 19E8 */ c.lt.s $f0, $f4
/* 19EC */ nop
/* 19F0 */ bc1fl  .L1A2C
/* 19F4 */ lw     $t9, 0x60($sp)
/* 19F8 */ lwc1   $f6, 0x1EC($t0)
/* 19FC */ c.lt.s $f6, $f0
/* 1A00 */ nop
/* 1A04 */ bc1fl  .L1A2C
/* 1A08 */ lw     $t9, 0x60($sp)
/* 1A0C */ swc1   $f0, 0x1FC($t0)
/* 1A10 */ lwc1   $f8, 0x1C($v1)
/* 1A14 */ swc1   $f8, 0x20C($t0)
/* 1A18 */ lwc1   $f10, 0x20($v1)
/* 1A1C */ swc1   $f10, 0x21C($t0)
/* 1A20 */ lwc1   $f4, 0x24($v1)
/* 1A24 */ swc1   $f4, 0x22C($t0)
/* 1A28 */ lw     $t9, 0x60($sp)
.L1A2C:
/* 1A2C */ addiu  $t1, $t1, 0x2
/* 1A30 */ addiu  $v1, $v1, 0x30
/* 1A34 */ bnel   $t1, $t9, .L1984
/* 1A38 */ lb     $t8, 0x14($v1)
.L1A3C:
/* 1A3C */ lwc1   $f0, 0x1FC($t0)
/* 1A40 */ c.eq.s $f18, $f0
/* 1A44 */ nop
/* 1A48 */ bc1t   .L1A5C
/* 1A4C */ nop
/* 1A50 */ lwc1   $f6, 0x1C($s0)
/* 1A54 */ sub.s  $f8, $f0, $f6
/* 1A58 */ swc1   $f8, 0x1DC($t0)
.L1A5C:
/* 1A5C */ bne    $t4, $ra, .L161C
/* 1A60 */ addiu  $t0, $t0, 0x4
.L1A64:
/* 1A64 */ lwc1   $f10, 0x1FC($s1)
/* 1A68 */ lwc1   $f4, 0x1EC($s1)
/* 1A6C */ lwc1   $f6, 0x1CC($s1)
/* 1A70 */ swc1   $f10, 0x1B8($s1)
/* 1A74 */ lwc1   $f8, 0x1DC($s1)
/* 1A78 */ lwc1   $f10, 0x1BC($s1)
/* 1A7C */ swc1   $f4, 0x1B4($s1)
/* 1A80 */ swc1   $f6, 0x1AC($s1)
/* 1A84 */ swc1   $f8, 0x1B0($s1)
/* 1A88 */ swc1   $f10, 0x1A8($s1)
/* 1A8C */ lw     $ra, 0x2C($sp)
/* 1A90 */ lw     $s0, 0x20($sp)
/* 1A94 */ lw     $s1, 0x24($sp)
/* 1A98 */ jr     $ra
/* 1A9C */ addiu  $sp, $sp, 0x68

# Lays the object on the ground a short way below.
glabel objcollideSnapToFloor
/* 1AA0 */ lui    $gp, 0x0
/* 1AA4 */ ori    $gp, $gp, 0x0
/* 1AA8 */ nop
/* 1AAC */ addiu  $sp, $sp, -0x50
/* 1AB0 */ sw     $s1, 0x24($sp)
/* 1AB4 */ sw     $s0, 0x20($sp)
/* 1AB8 */ or     $s0, $a1, $zero
/* 1ABC */ or     $s1, $a0, $zero
/* 1AC0 */ sw     $ra, 0x2C($sp)
/* 1AC4 */ sw     $gp, 0x28($sp)
/* 1AC8 */ lw     $t9, GOT_objcollideGetHeights($gp)
/* 1ACC */ lw     $a1, 0x8($s0)
/* 1AD0 */ lw     $a2, 0x10($s0)
/* 1AD4 */ sw     $zero, 0x10($sp)
/* 1AD8 */ or     $a0, $s1, $zero
/* 1ADC */ jalr   $t9
/* 1AE0 */ addiu  $a3, $sp, 0x48
/* 1AE4 */ lw     $gp, 0x28($sp)
/* 1AE8 */ lw     $v1, 0x48($sp)
/* 1AEC */ lwc1   $f2, 0x1C($s1)
/* 1AF0 */ lw     $at, GOT_ro($gp)
/* 1AF4 */ addiu  $v1, $v1, -0x1
/* 1AF8 */ bltz   $v1, .L1B94
/* 1AFC */ lwc1   $f12, %lo(ro_60)($at)
/* 1B00 */ sll    $a0, $v1, 2
/* 1B04 */ subu   $a0, $a0, $v1
/* 1B08 */ lui    $at, 0x41A0
/* 1B0C */ sll    $a0, $a0, 3
/* 1B10 */ mtc1   $at, $f14
/* 1B14 */ addu   $v1, $v0, $a0
/* 1B18 */ addiu  $a1, $zero, 0xE
.L1B1C:
/* 1B1C */ lb     $t6, 0x14($v1)
/* 1B20 */ addiu  $a0, $a0, -0x18
/* 1B24 */ beq    $a1, $t6, .L1B8C
/* 1B28 */ nop
/* 1B2C */ lwc1   $f0, 0x0($v1)
/* 1B30 */ c.le.s $f2, $f0
/* 1B34 */ nop
/* 1B38 */ bc1fl  .L1B8C
/* 1B3C */ mov.s  $f12, $f14
/* 1B40 */ sub.s  $f4, $f0, $f12
/* 1B44 */ c.le.s $f4, $f2
/* 1B48 */ nop
/* 1B4C */ bc1fl  .L1B8C
/* 1B50 */ mov.s  $f12, $f14
/* 1B54 */ swc1   $f0, 0x1C($s1)
/* 1B58 */ lwc1   $f6, 0x4($v1)
/* 1B5C */ lb     $t7, 0x25C($s0)
/* 1B60 */ lb     $t9, 0x25D($s0)
/* 1B64 */ swc1   $f6, 0x19C($s0)
/* 1B68 */ lwc1   $f8, 0x8($v1)
/* 1B6C */ ori    $t8, $t7, 0x11
/* 1B70 */ addiu  $t0, $t9, 0x1
/* 1B74 */ swc1   $f8, 0x1A0($s0)
/* 1B78 */ lwc1   $f10, 0xC($v1)
/* 1B7C */ sb     $t8, 0x25C($s0)
/* 1B80 */ sb     $t0, 0x25D($s0)
/* 1B84 */ swc1   $f10, 0x1A4($s0)
/* 1B88 */ mov.s  $f12, $f14
.L1B8C:
/* 1B8C */ bgez   $a0, .L1B1C
/* 1B90 */ addiu  $v1, $v1, -0x18
.L1B94:
/* 1B94 */ lw     $ra, 0x2C($sp)
/* 1B98 */ lw     $s0, 0x20($sp)
/* 1B9C */ lw     $s1, 0x24($sp)
/* 1BA0 */ jr     $ra
/* 1BA4 */ addiu  $sp, $sp, 0x50

# Turns two tilt angles to the slope of the ground a part each frame.
glabel objcollideFollowSlope
/* 1BA8 */ lui    $gp, 0x0
/* 1BAC */ ori    $gp, $gp, 0x0
/* 1BB0 */ nop
/* 1BB4 */ addiu  $sp, $sp, -0x98
/* 1BB8 */ sw     $s0, 0x24($sp)
/* 1BBC */ or     $s0, $a1, $zero
/* 1BC0 */ sw     $ra, 0x2C($sp)
/* 1BC4 */ sw     $gp, 0x28($sp)
/* 1BC8 */ or     $a2, $a0, $zero
/* 1BCC */ lb     $t6, 0x25C($s0)
/* 1BD0 */ lui    $at, 0x3F80
/* 1BD4 */ addiu  $a0, $sp, 0x3C
/* 1BD8 */ andi   $t7, $t6, 0x10
/* 1BDC */ beqz   $t7, .L1CF8
/* 1BE0 */ addiu  $a1, $sp, 0x7C
/* 1BE4 */ lh     $t8, 0x0($a2)
/* 1BE8 */ mtc1   $zero, $f0
/* 1BEC */ mtc1   $at, $f4
/* 1BF0 */ negu   $t9, $t8
/* 1BF4 */ sh     $t9, 0x7C($sp)
/* 1BF8 */ lw     $t9, GOT_mtxfFromInverseTransform($gp)
/* 1BFC */ sh     $zero, 0x7E($sp)
/* 1C00 */ sh     $zero, 0x80($sp)
/* 1C04 */ swc1   $f0, 0x88($sp)
/* 1C08 */ swc1   $f0, 0x8C($sp)
/* 1C0C */ swc1   $f0, 0x90($sp)
/* 1C10 */ jalr   $t9
/* 1C14 */ swc1   $f4, 0x84($sp)
/* 1C18 */ lw     $gp, 0x28($sp)
/* 1C1C */ lw     $a1, 0x19C($s0)
/* 1C20 */ lw     $a2, 0x1A0($s0)
/* 1C24 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 1C28 */ lw     $a3, 0x1A4($s0)
/* 1C2C */ addiu  $t0, $sp, 0x38
/* 1C30 */ addiu  $t1, $sp, 0x34
/* 1C34 */ addiu  $t2, $sp, 0x30
/* 1C38 */ sw     $t2, 0x18($sp)
/* 1C3C */ sw     $t1, 0x14($sp)
/* 1C40 */ sw     $t0, 0x10($sp)
/* 1C44 */ jalr   $t9
/* 1C48 */ addiu  $a0, $sp, 0x3C
/* 1C4C */ lw     $gp, 0x28($sp)
/* 1C50 */ lwc1   $f12, 0x34($sp)
/* 1C54 */ lwc1   $f14, 0x30($sp)
/* 1C58 */ lw     $t9, GOT_arctan2f($gp)
/* 1C5C */ jalr   $t9
/* 1C60 */ nop
/* 1C64 */ lw     $gp, 0x28($sp)
/* 1C68 */ addiu  $t3, $zero, 0x4000
/* 1C6C */ subu   $v1, $t3, $v0
/* 1C70 */ lw     $t7, GOT_D_8008C950($gp)
/* 1C74 */ lh     $a0, 0x194($s0)
/* 1C78 */ sh     $v1, 0x198($s0)
/* 1C7C */ lbu    $t7, 0x0($t7)
/* 1C80 */ sll    $t4, $v1, 16
/* 1C84 */ sra    $t5, $t4, 16
/* 1C88 */ subu   $t6, $t5, $a0
/* 1C8C */ multu  $t6, $t7
/* 1C90 */ mflo   $t8
/* 1C94 */ sra    $t9, $t8, 4
/* 1C98 */ addu   $t0, $a0, $t9
/* 1C9C */ sh     $t0, 0x194($s0)
/* 1CA0 */ lw     $t9, GOT_arctan2f($gp)
/* 1CA4 */ lwc1   $f14, 0x38($sp)
/* 1CA8 */ lwc1   $f12, 0x34($sp)
/* 1CAC */ jalr   $t9
/* 1CB0 */ nop
/* 1CB4 */ lw     $gp, 0x28($sp)
/* 1CB8 */ negu   $t1, $v0
/* 1CBC */ addiu  $t2, $zero, -0x4000
/* 1CC0 */ lw     $a2, GOT_D_8008C950($gp)
/* 1CC4 */ subu   $v1, $t2, $t1
/* 1CC8 */ lh     $a1, 0x196($s0)
/* 1CCC */ sh     $v1, 0x19A($s0)
/* 1CD0 */ lbu    $t6, 0x0($a2)
/* 1CD4 */ sll    $t3, $v1, 16
/* 1CD8 */ sra    $t4, $t3, 16
/* 1CDC */ subu   $t5, $t4, $a1
/* 1CE0 */ multu  $t5, $t6
/* 1CE4 */ mflo   $t7
/* 1CE8 */ sra    $t8, $t7, 4
/* 1CEC */ addu   $t9, $a1, $t8
/* 1CF0 */ b      .L1D4C
/* 1CF4 */ sh     $t9, 0x196($s0)
.L1CF8:
/* 1CF8 */ lw     $a2, GOT_D_8008C950($gp)
/* 1CFC */ lh     $a0, 0x194($s0)
/* 1D00 */ lh     $a1, 0x196($s0)
/* 1D04 */ lbu    $t0, 0x0($a2)
/* 1D08 */ mtc1   $zero, $f0
/* 1D0C */ lui    $at, 0x3F80
/* 1D10 */ multu  $a0, $t0
/* 1D14 */ mtc1   $at, $f6
/* 1D18 */ mflo   $t2
/* 1D1C */ sra    $t1, $t2, 4
/* 1D20 */ subu   $t3, $a0, $t1
/* 1D24 */ sh     $t3, 0x194($s0)
/* 1D28 */ lbu    $t4, 0x0($a2)
/* 1D2C */ swc1   $f0, 0x19C($s0)
/* 1D30 */ swc1   $f0, 0x1A4($s0)
/* 1D34 */ multu  $a1, $t4
/* 1D38 */ swc1   $f6, 0x1A0($s0)
/* 1D3C */ mflo   $t5
/* 1D40 */ sra    $t6, $t5, 4
/* 1D44 */ subu   $t7, $a1, $t6
/* 1D48 */ sh     $t7, 0x196($s0)
.L1D4C:
/* 1D4C */ lw     $ra, 0x2C($sp)
/* 1D50 */ lw     $s0, 0x24($sp)
/* 1D54 */ addiu  $sp, $sp, 0x98
/* 1D58 */ jr     $ra
/* 1D5C */ nop

# Position and angles of the object from 2 or 4 spheres.
glabel objcollidePlaceFromSpheres
/* 1D60 */ lui    $gp, 0x0
/* 1D64 */ ori    $gp, $gp, 0x0
/* 1D68 */ nop
/* 1D6C */ addiu  $sp, $sp, -0x118
/* 1D70 */ sw     $fp, 0x48($sp)
/* 1D74 */ sw     $s5, 0x38($sp)
/* 1D78 */ or     $s5, $a0, $zero
/* 1D7C */ or     $fp, $a1, $zero
/* 1D80 */ sw     $ra, 0x4C($sp)
/* 1D84 */ sw     $gp, 0x44($sp)
/* 1D88 */ sw     $s7, 0x40($sp)
/* 1D8C */ sw     $s6, 0x3C($sp)
/* 1D90 */ sw     $s4, 0x34($sp)
/* 1D94 */ sw     $s3, 0x30($sp)
/* 1D98 */ sw     $s2, 0x2C($sp)
/* 1D9C */ sw     $s1, 0x28($sp)
/* 1DA0 */ sw     $s0, 0x24($sp)
/* 1DA4 */ lbu    $a2, 0x258($fp)
/* 1DA8 */ addiu  $at, $zero, 0x2
/* 1DAC */ sra    $t6, $a2, 4
/* 1DB0 */ andi   $t7, $t6, 0xFF
/* 1DB4 */ or     $a2, $t7, $zero
/* 1DB8 */ beq    $t7, $at, .L1DCC
/* 1DBC */ or     $s7, $t7, $zero
/* 1DC0 */ addiu  $at, $zero, 0x4
/* 1DC4 */ bnel   $t7, $at, .L2108
/* 1DC8 */ lwc1   $f4, 0x38($fp)
.L1DCC:
/* 1DCC */ mtc1   $zero, $f0
/* 1DD0 */ sll    $a0, $s7, 2
/* 1DD4 */ subu   $a0, $a0, $s7
/* 1DD8 */ swc1   $f0, 0x18($s5)
/* 1DDC */ swc1   $f0, 0x1C($s5)
/* 1DE0 */ blez   $a0, .L1E6C
/* 1DE4 */ swc1   $f0, 0x20($s5)
/* 1DE8 */ sll    $t8, $a0, 2
/* 1DEC */ addu   $v1, $t8, $fp
/* 1DF0 */ or     $v0, $fp, $zero
/* 1DF4 */ addiu  $v0, $v0, 0xC
/* 1DF8 */ sltu   $at, $v0, $v1
/* 1DFC */ beqz   $at, .L1E40
/* 1E00 */ lwc1   $f18, 0x18($s5)
.L1E04:
/* 1E04 */ lwc1   $f16, 0x2C($v0)
/* 1E08 */ lwc1   $f14, 0x1C($s5)
/* 1E0C */ lwc1   $f12, 0x20($s5)
/* 1E10 */ add.s  $f16, $f18, $f16
/* 1E14 */ addiu  $v0, $v0, 0xC
/* 1E18 */ sltu   $at, $v0, $v1
/* 1E1C */ swc1   $f16, 0x18($s5)
/* 1E20 */ lwc1   $f16, 0x24($v0)
/* 1E24 */ lwc1   $f18, 0x18($s5)
/* 1E28 */ add.s  $f16, $f14, $f16
/* 1E2C */ swc1   $f16, 0x1C($s5)
/* 1E30 */ lwc1   $f16, 0x28($v0)
/* 1E34 */ add.s  $f16, $f12, $f16
/* 1E38 */ bnez   $at, .L1E04
/* 1E3C */ swc1   $f16, 0x20($s5)
.L1E40:
/* 1E40 */ lwc1   $f16, 0x2C($v0)
/* 1E44 */ lwc1   $f14, 0x1C($s5)
/* 1E48 */ lwc1   $f12, 0x20($s5)
/* 1E4C */ add.s  $f16, $f18, $f16
/* 1E50 */ swc1   $f16, 0x18($s5)
/* 1E54 */ lwc1   $f16, 0x30($v0)
/* 1E58 */ add.s  $f16, $f14, $f16
/* 1E5C */ swc1   $f16, 0x1C($s5)
/* 1E60 */ lwc1   $f16, 0x34($v0)
/* 1E64 */ add.s  $f16, $f12, $f16
/* 1E68 */ swc1   $f16, 0x20($s5)
.L1E6C:
/* 1E6C */ mtc1   $a2, $f8
/* 1E70 */ lui    $at, 0x3F80
/* 1E74 */ mtc1   $at, $f6
/* 1E78 */ bgez   $a2, .L1E90
/* 1E7C */ cvt.s.w $f10, $f8
/* 1E80 */ lui    $at, 0x4F80
/* 1E84 */ mtc1   $at, $f4
/* 1E88 */ nop
/* 1E8C */ add.s  $f10, $f10, $f4
.L1E90:
/* 1E90 */ div.s  $f0, $f6, $f10
/* 1E94 */ lwc1   $f8, 0x18($s5)
/* 1E98 */ lwc1   $f6, 0x1C($s5)
/* 1E9C */ mul.s  $f4, $f8, $f0
/* 1EA0 */ lwc1   $f8, 0x20($s5)
/* 1EA4 */ mul.s  $f10, $f6, $f0
/* 1EA8 */ swc1   $f4, 0x18($s5)
/* 1EAC */ mul.s  $f4, $f8, $f0
/* 1EB0 */ swc1   $f10, 0x1C($s5)
/* 1EB4 */ swc1   $f4, 0x20($s5)
/* 1EB8 */ lw     $t9, 0x0($fp)
/* 1EBC */ andi   $t0, $t9, 0xA400
/* 1EC0 */ beql   $t0, $zero, .L2120
/* 1EC4 */ lw     $ra, 0x4C($sp)
/* 1EC8 */ lh     $t1, 0x0($s5)
/* 1ECC */ lui    $at, 0x3F80
/* 1ED0 */ mtc1   $at, $f6
/* 1ED4 */ negu   $t2, $t1
/* 1ED8 */ sh     $t2, 0xDC($sp)
/* 1EDC */ lh     $t3, 0x2($s5)
/* 1EE0 */ lw     $t9, GOT_mtxfFromInverseTransform($gp)
/* 1EE4 */ addiu  $s6, $sp, 0x68
/* 1EE8 */ negu   $t4, $t3
/* 1EEC */ sh     $t4, 0xDE($sp)
/* 1EF0 */ lh     $t5, 0x4($s5)
/* 1EF4 */ swc1   $f6, 0xE4($sp)
/* 1EF8 */ or     $a0, $s6, $zero
/* 1EFC */ negu   $t6, $t5
/* 1F00 */ sh     $t6, 0xE0($sp)
/* 1F04 */ lwc1   $f10, 0x18($s5)
/* 1F08 */ addiu  $a1, $sp, 0xDC
/* 1F0C */ or     $s4, $zero, $zero
/* 1F10 */ neg.s  $f8, $f10
/* 1F14 */ swc1   $f8, 0xE8($sp)
/* 1F18 */ lwc1   $f4, 0x1C($s5)
/* 1F1C */ neg.s  $f6, $f4
/* 1F20 */ swc1   $f6, 0xEC($sp)
/* 1F24 */ lwc1   $f10, 0x20($s5)
/* 1F28 */ neg.s  $f8, $f10
/* 1F2C */ jalr   $t9
/* 1F30 */ swc1   $f8, 0xF0($sp)
/* 1F34 */ blez   $s7, .L1F8C
/* 1F38 */ lw     $gp, 0x44($sp)
/* 1F3C */ or     $s0, $fp, $zero
/* 1F40 */ addiu  $s1, $sp, 0xC8
/* 1F44 */ addiu  $s2, $sp, 0xB8
/* 1F48 */ addiu  $s3, $sp, 0xA8
.L1F4C:
/* 1F4C */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 1F50 */ lw     $a1, 0x38($s0)
/* 1F54 */ lw     $a2, 0x3C($s0)
/* 1F58 */ lw     $a3, 0x40($s0)
/* 1F5C */ sw     $s3, 0x18($sp)
/* 1F60 */ sw     $s2, 0x14($sp)
/* 1F64 */ sw     $s1, 0x10($sp)
/* 1F68 */ jalr   $t9
/* 1F6C */ or     $a0, $s6, $zero
/* 1F70 */ addiu  $s4, $s4, 0x1
/* 1F74 */ addiu  $s1, $s1, 0x4
/* 1F78 */ addiu  $s2, $s2, 0x4
/* 1F7C */ addiu  $s3, $s3, 0x4
/* 1F80 */ lw     $gp, 0x44($sp)
/* 1F84 */ bne    $s4, $s7, .L1F4C
/* 1F88 */ addiu  $s0, $s0, 0xC
.L1F8C:
/* 1F8C */ addiu  $at, $zero, 0x2
/* 1F90 */ addiu  $s1, $zero, 0x1
/* 1F94 */ addiu  $s0, $zero, 0x2
/* 1F98 */ bne    $s7, $at, .L1FAC
/* 1F9C */ addiu  $a1, $zero, 0x3
/* 1FA0 */ or     $s1, $zero, $zero
/* 1FA4 */ addiu  $s0, $zero, 0x1
/* 1FA8 */ addiu  $a1, $zero, 0x1
.L1FAC:
/* 1FAC */ lw     $v1, 0x0($fp)
/* 1FB0 */ addiu  $s2, $sp, 0xA8
/* 1FB4 */ addiu  $s3, $sp, 0xC8
/* 1FB8 */ andi   $t7, $v1, 0x8000
/* 1FBC */ beqz   $t7, .L204C
/* 1FC0 */ sll    $v0, $s1, 2
/* 1FC4 */ addu   $t8, $s3, $v0
/* 1FC8 */ addu   $t9, $s2, $v0
/* 1FCC */ lwc1   $f4, 0x0($t8)
/* 1FD0 */ lwc1   $f6, 0xC8($sp)
/* 1FD4 */ lwc1   $f10, 0x0($t9)
/* 1FD8 */ lwc1   $f8, 0xA8($sp)
/* 1FDC */ sll    $v1, $a1, 2
/* 1FE0 */ sll    $a0, $s0, 2
/* 1FE4 */ add.s  $f0, $f4, $f6
/* 1FE8 */ addu   $t1, $s3, $a0
/* 1FEC */ addu   $t0, $s3, $v1
/* 1FF0 */ add.s  $f2, $f10, $f8
/* 1FF4 */ addu   $t3, $s2, $a0
/* 1FF8 */ addu   $t2, $s2, $v1
/* 1FFC */ lwc1   $f4, 0x0($t0)
/* 2000 */ lwc1   $f6, 0x0($t1)
/* 2004 */ lwc1   $f10, 0x0($t2)
/* 2008 */ lwc1   $f8, 0x0($t3)
/* 200C */ add.s  $f16, $f4, $f6
/* 2010 */ lw     $t9, GOT_arctan2f($gp)
/* 2014 */ add.s  $f18, $f10, $f8
/* 2018 */ sub.s  $f12, $f0, $f16
/* 201C */ jalr   $t9
/* 2020 */ sub.s  $f14, $f2, $f18
/* 2024 */ ori    $at, $zero, 0x8000
/* 2028 */ addu   $t6, $v0, $at
/* 202C */ lh     $t4, 0x0($s5)
/* 2030 */ sll    $t7, $t6, 16
/* 2034 */ sra    $t8, $t7, 16
/* 2038 */ sra    $t9, $t8, 2
/* 203C */ lw     $gp, 0x44($sp)
/* 2040 */ addu   $t0, $t4, $t9
/* 2044 */ sh     $t0, 0x0($s5)
/* 2048 */ lw     $v1, 0x0($fp)
.L204C:
/* 204C */ andi   $t1, $v1, 0x200
/* 2050 */ addiu  $s2, $sp, 0xA8
/* 2054 */ beqz   $t1, .L20A0
/* 2058 */ addiu  $s3, $sp, 0xC8
/* 205C */ sll    $a0, $s0, 2
/* 2060 */ addiu  $t3, $sp, 0xB8
/* 2064 */ lw     $t9, GOT_arctan2f($gp)
/* 2068 */ addu   $t2, $s2, $a0
/* 206C */ addu   $t5, $a0, $t3
/* 2070 */ lwc1   $f4, 0x0($t2)
/* 2074 */ lwc1   $f6, 0xA8($sp)
/* 2078 */ lwc1   $f10, 0x0($t5)
/* 207C */ lwc1   $f8, 0xB8($sp)
/* 2080 */ sub.s  $f12, $f4, $f6
/* 2084 */ jalr   $t9
/* 2088 */ sub.s  $f14, $f10, $f8
/* 208C */ lh     $t6, 0x2($s5)
/* 2090 */ addiu  $t8, $v0, -0x4000
/* 2094 */ lw     $gp, 0x44($sp)
/* 2098 */ addu   $t4, $t6, $t8
/* 209C */ sh     $t4, 0x2($s5)
.L20A0:
/* 20A0 */ addiu  $at, $zero, 0x4
/* 20A4 */ bnel   $s7, $at, .L2120
/* 20A8 */ lw     $ra, 0x4C($sp)
/* 20AC */ lw     $t9, 0x0($fp)
/* 20B0 */ sll    $v0, $s1, 2
/* 20B4 */ addu   $t1, $s3, $v0
/* 20B8 */ andi   $t0, $t9, 0x400
/* 20BC */ beqz   $t0, .L211C
/* 20C0 */ lwc1   $f6, 0xC8($sp)
/* 20C4 */ addiu  $t2, $sp, 0xB8
/* 20C8 */ lw     $t9, GOT_arctan2f($gp)
/* 20CC */ addu   $t3, $v0, $t2
/* 20D0 */ lwc1   $f4, 0x0($t1)
/* 20D4 */ lwc1   $f10, 0x0($t3)
/* 20D8 */ lwc1   $f8, 0xB8($sp)
/* 20DC */ sub.s  $f12, $f4, $f6
/* 20E0 */ jalr   $t9
/* 20E4 */ sub.s  $f14, $f10, $f8
/* 20E8 */ lh     $t5, 0x4($s5)
/* 20EC */ addiu  $t7, $zero, 0x4000
/* 20F0 */ subu   $t8, $t7, $v0
/* 20F4 */ lw     $gp, 0x44($sp)
/* 20F8 */ addu   $t4, $t5, $t8
/* 20FC */ b      .L211C
/* 2100 */ sh     $t4, 0x4($s5)
/* 2104 */ lwc1   $f4, 0x38($fp)
.L2108:
/* 2108 */ swc1   $f4, 0x18($s5)
/* 210C */ lwc1   $f6, 0x3C($fp)
/* 2110 */ swc1   $f6, 0x1C($s5)
/* 2114 */ lwc1   $f10, 0x40($fp)
/* 2118 */ swc1   $f10, 0x20($s5)
.L211C:
/* 211C */ lw     $ra, 0x4C($sp)
.L2120:
/* 2120 */ lw     $s0, 0x24($sp)
/* 2124 */ lw     $s1, 0x28($sp)
/* 2128 */ lw     $s2, 0x2C($sp)
/* 212C */ lw     $s3, 0x30($sp)
/* 2130 */ lw     $s4, 0x34($sp)
/* 2134 */ lw     $s5, 0x38($sp)
/* 2138 */ lw     $s6, 0x3C($sp)
/* 213C */ lw     $s7, 0x40($sp)
/* 2140 */ lw     $fp, 0x48($sp)
/* 2144 */ jr     $ra
/* 2148 */ addiu  $sp, $sp, 0x118

# Position from the first sphere, laid on the ground.
glabel objcollidePlaceOnFloor
/* 214C */ lui    $gp, 0x0
/* 2150 */ ori    $gp, $gp, 0x0
/* 2154 */ nop
/* 2158 */ addiu  $sp, $sp, -0xD0
/* 215C */ sw     $s1, 0x24($sp)
/* 2160 */ sw     $s0, 0x20($sp)
/* 2164 */ or     $s0, $a1, $zero
/* 2168 */ or     $s1, $a0, $zero
/* 216C */ sw     $ra, 0x2C($sp)
/* 2170 */ sw     $gp, 0x28($sp)
/* 2174 */ lbu    $v0, 0x258($s0)
/* 2178 */ or     $a0, $s1, $zero
/* 217C */ addiu  $a3, $sp, 0xCC
/* 2180 */ sra    $t6, $v0, 4
/* 2184 */ andi   $t7, $t6, 0xFF
/* 2188 */ slti   $at, $t7, 0x3
/* 218C */ bnel   $at, $zero, .L21D0
/* 2190 */ lwc1   $f16, 0x44($s0)
/* 2194 */ lb     $t8, 0x25C($s0)
/* 2198 */ andi   $t9, $t8, 0x4
/* 219C */ beql   $t9, $zero, .L21BC
/* 21A0 */ lwc1   $f16, 0x44($s0)
/* 21A4 */ lwc1   $f16, 0x50($s0)
/* 21A8 */ lwc1   $f18, 0x58($s0)
/* 21AC */ swc1   $f16, 0x44($s0)
/* 21B0 */ b      .L21D4
/* 21B4 */ swc1   $f18, 0x4C($s0)
/* 21B8 */ lwc1   $f16, 0x44($s0)
.L21BC:
/* 21BC */ lwc1   $f18, 0x4C($s0)
/* 21C0 */ swc1   $f16, 0x50($s0)
/* 21C4 */ b      .L21D4
/* 21C8 */ swc1   $f18, 0x58($s0)
/* 21CC */ lwc1   $f16, 0x44($s0)
.L21D0:
/* 21D0 */ lwc1   $f18, 0x4C($s0)
.L21D4:
/* 21D4 */ swc1   $f16, 0x18($s1)
/* 21D8 */ swc1   $f18, 0x20($s1)
/* 21DC */ lw     $t9, GOT_objcollideGetHeights($gp)
/* 21E0 */ mfc1   $a1, $f16
/* 21E4 */ mfc1   $a2, $f18
/* 21E8 */ swc1   $f18, 0xC0($sp)
/* 21EC */ swc1   $f16, 0xC4($sp)
/* 21F0 */ jalr   $t9
/* 21F4 */ sw     $zero, 0x10($sp)
/* 21F8 */ lw     $t0, 0xCC($sp)
/* 21FC */ lw     $gp, 0x28($sp)
/* 2200 */ lwc1   $f16, 0xC4($sp)
/* 2204 */ lwc1   $f18, 0xC0($sp)
/* 2208 */ blez   $t0, .L22CC
/* 220C */ or     $a0, $zero, $zero
/* 2210 */ lui    $at, 0x4248
/* 2214 */ mtc1   $at, $f14
/* 2218 */ lw     $at, GOT_ro($gp)
/* 221C */ or     $v1, $v0, $zero
/* 2220 */ addiu  $a1, $zero, 0xE
/* 2224 */ lwc1   $f12, %lo(ro_64)($at)
.L2228:
/* 2228 */ lb     $t1, 0x14($v1)
/* 222C */ lw     $t8, 0xCC($sp)
/* 2230 */ beql   $a1, $t1, .L22C4
/* 2234 */ addiu  $a0, $a0, 0x1
/* 2238 */ lwc1   $f4, 0x8($v1)
/* 223C */ c.lt.s $f12, $f4
/* 2240 */ nop
/* 2244 */ bc1fl  .L22C4
/* 2248 */ addiu  $a0, $a0, 0x1
/* 224C */ lwc1   $f0, 0x0($v1)
/* 2250 */ lwc1   $f2, 0x1C($s1)
/* 2254 */ c.le.s $f2, $f0
/* 2258 */ nop
/* 225C */ bc1fl  .L22C4
/* 2260 */ addiu  $a0, $a0, 0x1
/* 2264 */ sub.s  $f6, $f0, $f14
/* 2268 */ c.le.s $f6, $f2
/* 226C */ nop
/* 2270 */ bc1fl  .L22C4
/* 2274 */ addiu  $a0, $a0, 0x1
/* 2278 */ swc1   $f0, 0x1C($s1)
/* 227C */ lwc1   $f8, 0x4($v1)
/* 2280 */ lb     $t2, 0x25C($s0)
/* 2284 */ lb     $t6, 0x25D($s0)
/* 2288 */ swc1   $f8, 0x19C($s0)
/* 228C */ lwc1   $f10, 0x8($v1)
/* 2290 */ ori    $t3, $t2, 0x11
/* 2294 */ addiu  $t7, $t6, 0x1
/* 2298 */ swc1   $f10, 0x1A0($s0)
/* 229C */ lwc1   $f4, 0xC($v1)
/* 22A0 */ sb     $t3, 0x25C($s0)
/* 22A4 */ swc1   $f4, 0x1A4($s0)
/* 22A8 */ lw     $t4, 0x10($v1)
/* 22AC */ sw     $t4, 0xD4($s0)
/* 22B0 */ lb     $t5, 0x14($v1)
/* 22B4 */ sb     $t7, 0x25D($s0)
/* 22B8 */ b      .L22CC
/* 22BC */ sb     $t5, 0xB8($s0)
/* 22C0 */ addiu  $a0, $a0, 0x1
.L22C4:
/* 22C4 */ bne    $a0, $t8, .L2228
/* 22C8 */ addiu  $v1, $v1, 0x18
.L22CC:
/* 22CC */ lw     $a0, 0xD4($s0)
/* 22D0 */ beql   $a0, $zero, .L22FC
/* 22D4 */ lb     $t9, 0x25C($s0)
/* 22D8 */ lw     $t9, GOT_objAddRider($gp)
/* 22DC */ or     $a1, $s1, $zero
/* 22E0 */ swc1   $f16, 0xC4($sp)
/* 22E4 */ jalr   $t9
/* 22E8 */ swc1   $f18, 0xC0($sp)
/* 22EC */ lw     $gp, 0x28($sp)
/* 22F0 */ lwc1   $f16, 0xC4($sp)
/* 22F4 */ lwc1   $f18, 0xC0($sp)
/* 22F8 */ lb     $t9, 0x25C($s0)
.L22FC:
/* 22FC */ addiu  $a1, $sp, 0xB0
/* 2300 */ addiu  $t1, $zero, 0x2
/* 2304 */ andi   $t0, $t9, 0x20
/* 2308 */ beqz   $t0, .L2370
/* 230C */ or     $a0, $s1, $zero
/* 2310 */ swc1   $f16, 0xB0($sp)
/* 2314 */ lwc1   $f6, 0x48($s0)
/* 2318 */ swc1   $f18, 0xB8($sp)
/* 231C */ lw     $t9, GOT_hitTrackMoveSpheres($gp)
/* 2320 */ swc1   $f6, 0xB4($sp)
/* 2324 */ lwc1   $f8, 0xAC($s0)
/* 2328 */ addiu  $t2, $sp, 0x40
/* 232C */ addiu  $t3, $zero, 0x3
/* 2330 */ sb     $t1, 0x94($sp)
/* 2334 */ sw     $t3, 0x14($sp)
/* 2338 */ sw     $t2, 0x10($sp)
/* 233C */ or     $a2, $a1, $zero
/* 2340 */ addiu  $a3, $zero, 0x1
/* 2344 */ jalr   $t9
/* 2348 */ swc1   $f8, 0x80($sp)
/* 234C */ lwc1   $f10, 0xB0($sp)
/* 2350 */ lw     $gp, 0x28($sp)
/* 2354 */ swc1   $f10, 0x44($s0)
/* 2358 */ lwc1   $f4, 0xB8($sp)
/* 235C */ swc1   $f4, 0x4C($s0)
/* 2360 */ lwc1   $f6, 0xB0($sp)
/* 2364 */ swc1   $f6, 0x18($s1)
/* 2368 */ lwc1   $f8, 0xB8($sp)
/* 236C */ swc1   $f8, 0x20($s1)
.L2370:
/* 2370 */ lwc1   $f10, 0x18($s1)
/* 2374 */ swc1   $f10, 0x38($s0)
/* 2378 */ lwc1   $f4, 0x20($s1)
/* 237C */ swc1   $f4, 0x40($s0)
/* 2380 */ lw     $ra, 0x2C($sp)
/* 2384 */ lw     $s0, 0x20($sp)
/* 2388 */ lw     $s1, 0x24($sp)
/* 238C */ jr     $ra
/* 2390 */ addiu  $sp, $sp, 0xD0

# Height and tilt from the ground below four spheres.
glabel objcollideTiltFromFeet
/* 2394 */ lui    $gp, 0x0
/* 2398 */ ori    $gp, $gp, 0x0
/* 239C */ nop
/* 23A0 */ addiu  $sp, $sp, -0xC0
/* 23A4 */ sw     $s5, 0x44($sp)
/* 23A8 */ sw     $s3, 0x3C($sp)
/* 23AC */ or     $s3, $a0, $zero
/* 23B0 */ or     $s5, $a1, $zero
/* 23B4 */ sw     $ra, 0x4C($sp)
/* 23B8 */ sw     $gp, 0x48($sp)
/* 23BC */ sw     $s4, 0x40($sp)
/* 23C0 */ sw     $s2, 0x38($sp)
/* 23C4 */ sw     $s1, 0x34($sp)
/* 23C8 */ sw     $s0, 0x30($sp)
/* 23CC */ sdc1   $f20, 0x28($sp)
/* 23D0 */ lbu    $v0, 0x258($s5)
/* 23D4 */ addiu  $at, $zero, 0x4
/* 23D8 */ sra    $t6, $v0, 4
/* 23DC */ bnel   $t6, $at, .L273C
/* 23E0 */ lw     $ra, 0x4C($sp)
/* 23E4 */ mtc1   $zero, $f16
/* 23E8 */ or     $t0, $zero, $zero
/* 23EC */ or     $t1, $zero, $zero
/* 23F0 */ mov.s  $f2, $f16
/* 23F4 */ mov.s  $f12, $f16
/* 23F8 */ blez   $t6, .L2614
/* 23FC */ mov.s  $f14, $f16
/* 2400 */ lui    $at, 0x4248
/* 2404 */ mtc1   $at, $f20
/* 2408 */ addiu  $s2, $sp, 0xB0
/* 240C */ or     $s4, $s5, $zero
/* 2410 */ addiu  $s1, $zero, 0xE
/* 2414 */ lwc1   $f4, 0x3C($s4)
.L2418:
/* 2418 */ lw     $t9, GOT_hitTrackGetHeights($gp)
/* 241C */ addiu  $t7, $sp, 0x6C
/* 2420 */ swc1   $f4, 0x0($s2)
/* 2424 */ lw     $a3, 0x40($s4)
/* 2428 */ lw     $a2, 0x1C($s3)
/* 242C */ lw     $a1, 0x38($s4)
/* 2430 */ addiu  $t8, $zero, -0x1
/* 2434 */ sw     $t8, 0x14($sp)
/* 2438 */ swc1   $f16, 0x88($sp)
/* 243C */ swc1   $f14, 0x8C($sp)
/* 2440 */ swc1   $f12, 0x90($sp)
/* 2444 */ swc1   $f2, 0xAC($sp)
/* 2448 */ sw     $t1, 0x84($sp)
/* 244C */ sw     $t0, 0x74($sp)
/* 2450 */ sw     $zero, 0x18($sp)
/* 2454 */ sw     $t7, 0x10($sp)
/* 2458 */ or     $a0, $s3, $zero
/* 245C */ jalr   $t9
/* 2460 */ or     $s0, $zero, $zero
/* 2464 */ lw     $gp, 0x48($sp)
/* 2468 */ lw     $t0, 0x74($sp)
/* 246C */ lw     $t1, 0x84($sp)
/* 2470 */ lwc1   $f2, 0xAC($sp)
/* 2474 */ lwc1   $f12, 0x90($sp)
/* 2478 */ lwc1   $f14, 0x8C($sp)
/* 247C */ lwc1   $f16, 0x88($sp)
/* 2480 */ beqz   $v0, .L25EC
/* 2484 */ or     $a1, $v0, $zero
/* 2488 */ blez   $v0, .L25EC
/* 248C */ or     $a0, $zero, $zero
/* 2490 */ andi   $v1, $v0, 0x1
/* 2494 */ beqz   $v1, .L2508
/* 2498 */ nop
/* 249C */ lw     $a0, 0x6C($sp)
/* 24A0 */ lwc1   $f6, 0x1C($s3)
/* 24A4 */ lw     $v1, 0x0($a0)
/* 24A8 */ add.s  $f8, $f6, $f20
/* 24AC */ lwc1   $f0, 0x0($v1)
/* 24B0 */ c.lt.s $f0, $f8
/* 24B4 */ nop
/* 24B8 */ bc1fl  .L2500
/* 24BC */ addiu  $a0, $zero, 0x1
/* 24C0 */ lb     $t9, 0x14($v1)
/* 24C4 */ beql   $s1, $t9, .L2500
/* 24C8 */ addiu  $a0, $zero, 0x1
/* 24CC */ swc1   $f0, 0x0($s2)
/* 24D0 */ lw     $v1, 0x0($a0)
/* 24D4 */ addiu  $t0, $t0, 0x1
/* 24D8 */ addiu  $s0, $zero, 0x1
/* 24DC */ lwc1   $f10, 0x4($v1)
/* 24E0 */ lwc1   $f18, 0x8($v1)
/* 24E4 */ lwc1   $f4, 0xC($v1)
/* 24E8 */ lwc1   $f6, 0x0($v1)
/* 24EC */ add.s  $f12, $f12, $f10
/* 24F0 */ add.s  $f14, $f14, $f18
/* 24F4 */ add.s  $f16, $f16, $f4
/* 24F8 */ add.s  $f2, $f2, $f6
/* 24FC */ addiu  $a0, $zero, 0x1
.L2500:
/* 2500 */ beql   $a0, $v0, .L25F0
/* 2504 */ lwc1   $f18, 0x0($s2)
.L2508:
/* 2508 */ bnez   $s0, .L2574
/* 250C */ lw     $t2, 0x6C($sp)
/* 2510 */ sll    $t3, $a0, 2
/* 2514 */ lwc1   $f8, 0x1C($s3)
/* 2518 */ addu   $v1, $t2, $t3
/* 251C */ lw     $v0, 0x0($v1)
/* 2520 */ add.s  $f10, $f8, $f20
/* 2524 */ lwc1   $f0, 0x0($v0)
/* 2528 */ c.lt.s $f0, $f10
/* 252C */ nop
/* 2530 */ bc1f   .L2574
/* 2534 */ nop
/* 2538 */ lb     $t4, 0x14($v0)
/* 253C */ beq    $s1, $t4, .L2574
/* 2540 */ nop
/* 2544 */ swc1   $f0, 0x0($s2)
/* 2548 */ lw     $v0, 0x0($v1)
/* 254C */ addiu  $t0, $t0, 0x1
/* 2550 */ addiu  $s0, $zero, 0x1
/* 2554 */ lwc1   $f18, 0x4($v0)
/* 2558 */ lwc1   $f4, 0x8($v0)
/* 255C */ lwc1   $f6, 0xC($v0)
/* 2560 */ lwc1   $f8, 0x0($v0)
/* 2564 */ add.s  $f12, $f12, $f18
/* 2568 */ add.s  $f14, $f14, $f4
/* 256C */ add.s  $f16, $f16, $f6
/* 2570 */ add.s  $f2, $f2, $f8
.L2574:
/* 2574 */ bnez   $s0, .L25E0
/* 2578 */ lw     $t5, 0x6C($sp)
/* 257C */ sll    $t6, $a0, 2
/* 2580 */ lwc1   $f10, 0x1C($s3)
/* 2584 */ addu   $v1, $t5, $t6
/* 2588 */ lw     $v0, 0x4($v1)
/* 258C */ add.s  $f18, $f10, $f20
/* 2590 */ lwc1   $f0, 0x0($v0)
/* 2594 */ c.lt.s $f0, $f18
/* 2598 */ nop
/* 259C */ bc1fl  .L25E4
/* 25A0 */ addiu  $a0, $a0, 0x2
/* 25A4 */ lb     $t7, 0x14($v0)
/* 25A8 */ beql   $s1, $t7, .L25E4
/* 25AC */ addiu  $a0, $a0, 0x2
/* 25B0 */ swc1   $f0, 0x0($s2)
/* 25B4 */ lw     $v0, 0x4($v1)
/* 25B8 */ addiu  $t0, $t0, 0x1
/* 25BC */ addiu  $s0, $zero, 0x1
/* 25C0 */ lwc1   $f4, 0x4($v0)
/* 25C4 */ lwc1   $f6, 0x8($v0)
/* 25C8 */ lwc1   $f8, 0xC($v0)
/* 25CC */ lwc1   $f10, 0x0($v0)
/* 25D0 */ add.s  $f12, $f12, $f4
/* 25D4 */ add.s  $f14, $f14, $f6
/* 25D8 */ add.s  $f16, $f16, $f8
/* 25DC */ add.s  $f2, $f2, $f10
.L25E0:
/* 25E0 */ addiu  $a0, $a0, 0x2
.L25E4:
/* 25E4 */ bne    $a0, $a1, .L2508
/* 25E8 */ nop
.L25EC:
/* 25EC */ lwc1   $f18, 0x0($s2)
.L25F0:
/* 25F0 */ addiu  $t1, $t1, 0x1
/* 25F4 */ addiu  $s2, $s2, 0x4
/* 25F8 */ swc1   $f18, 0x3C($s4)
/* 25FC */ lbu    $t8, 0x258($s5)
/* 2600 */ addiu  $s4, $s4, 0xC
/* 2604 */ sra    $t9, $t8, 4
/* 2608 */ slt    $at, $t1, $t9
/* 260C */ bnel   $at, $zero, .L2418
/* 2610 */ lwc1   $f4, 0x3C($s4)
.L2614:
/* 2614 */ beql   $t0, $zero, .L2654
/* 2618 */ sb     $zero, 0x25D($s5)
/* 261C */ mtc1   $t0, $f4
/* 2620 */ addiu  $t2, $zero, 0x1
/* 2624 */ cvt.s.w $f0, $f4
/* 2628 */ div.s  $f6, $f2, $f0
/* 262C */ div.s  $f8, $f12, $f0
/* 2630 */ swc1   $f6, 0x1C($s3)
/* 2634 */ sb     $t2, 0x25D($s5)
/* 2638 */ div.s  $f10, $f14, $f0
/* 263C */ swc1   $f8, 0x19C($s5)
/* 2640 */ div.s  $f18, $f16, $f0
/* 2644 */ swc1   $f10, 0x1A0($s5)
/* 2648 */ b      .L2654
/* 264C */ swc1   $f18, 0x1A4($s5)
/* 2650 */ sb     $zero, 0x25D($s5)
.L2654:
/* 2654 */ lwc1   $f4, 0xBC($sp)
/* 2658 */ lwc1   $f8, 0xB0($sp)
/* 265C */ lw     $t9, GOT_arctan2f($gp)
/* 2660 */ swc1   $f4, 0x9C($sp)
/* 2664 */ lw     $t3, 0x4($s5)
/* 2668 */ sub.s  $f12, $f4, $f8
/* 266C */ lwc1   $f6, 0x2C($t3)
/* 2670 */ swc1   $f8, 0xA0($sp)
/* 2674 */ swc1   $f6, 0x94($sp)
/* 2678 */ lw     $t4, 0x4($s5)
/* 267C */ lwc1   $f18, 0x94($sp)
/* 2680 */ lwc1   $f10, 0x8($t4)
/* 2684 */ swc1   $f12, 0x9C($sp)
/* 2688 */ swc1   $f10, 0x98($sp)
/* 268C */ lwc1   $f6, 0x98($sp)
/* 2690 */ sub.s  $f14, $f18, $f6
/* 2694 */ jalr   $t9
/* 2698 */ swc1   $f14, 0x94($sp)
/* 269C */ lh     $t5, 0x2($s3)
/* 26A0 */ andi   $t6, $v0, 0xFFFF
/* 26A4 */ ori    $at, $zero, 0x8001
/* 26A8 */ subu   $v1, $t5, $t6
/* 26AC */ slt    $at, $v1, $at
/* 26B0 */ bnez   $at, .L26B8
/* 26B4 */ lw     $gp, 0x48($sp)
.L26B8:
/* 26B8 */ lw     $t9, GOT_arctan2f($gp)
/* 26BC */ lwc1   $f12, 0x9C($sp)
/* 26C0 */ lwc1   $f14, 0x94($sp)
/* 26C4 */ jalr   $t9
/* 26C8 */ nop
/* 26CC */ lw     $gp, 0x48($sp)
/* 26D0 */ negu   $t7, $v0
/* 26D4 */ sh     $t7, 0x2($s3)
/* 26D8 */ lw     $t8, 0x0($s5)
/* 26DC */ lwc1   $f6, 0xB4($sp)
/* 26E0 */ andi   $t9, $t8, 0x400
/* 26E4 */ beql   $t9, $zero, .L273C
/* 26E8 */ lw     $ra, 0x4C($sp)
/* 26EC */ swc1   $f6, 0x9C($sp)
/* 26F0 */ lw     $t2, 0x4($s5)
/* 26F4 */ lwc1   $f8, 0xB0($sp)
/* 26F8 */ lw     $t9, GOT_arctan2f($gp)
/* 26FC */ lwc1   $f4, 0xC($t2)
/* 2700 */ swc1   $f8, 0xA0($sp)
/* 2704 */ sub.s  $f12, $f6, $f8
/* 2708 */ swc1   $f4, 0xA4($sp)
/* 270C */ lw     $t3, 0x4($s5)
/* 2710 */ lwc1   $f10, 0xA4($sp)
/* 2714 */ lwc1   $f18, 0x0($t3)
/* 2718 */ swc1   $f12, 0x9C($sp)
/* 271C */ swc1   $f18, 0xA8($sp)
/* 2720 */ lwc1   $f4, 0xA8($sp)
/* 2724 */ sub.s  $f14, $f10, $f4
/* 2728 */ jalr   $t9
/* 272C */ swc1   $f14, 0xA4($sp)
/* 2730 */ lw     $gp, 0x48($sp)
/* 2734 */ sh     $v0, 0x4($s3)
/* 2738 */ lw     $ra, 0x4C($sp)
.L273C:
/* 273C */ ldc1   $f20, 0x28($sp)
/* 2740 */ lw     $s0, 0x30($sp)
/* 2744 */ lw     $s1, 0x34($sp)
/* 2748 */ lw     $s2, 0x38($sp)
/* 274C */ lw     $s3, 0x3C($sp)
/* 2750 */ lw     $s4, 0x40($sp)
/* 2754 */ lw     $s5, 0x44($sp)
/* 2758 */ jr     $ra
/* 275C */ addiu  $sp, $sp, 0xC0

dll_rodata
ro_0:
    .asciz "Error findBounds obj romdefno %d  lastpolyworld %f %f %f\n"
    .balign 4
ro_3C:
    .word 0xC7C35000  # -100000f
ro_40:
    .word 0x47C35000  # 100000f
ro_44:
    .word 0xC7C35000  # -100000f
ro_48:
    .word 0x47C35000  # 100000f
    .word 0xC7C35000  # -100000f
    .word 0x3F34FDF4  # 0.707f
ro_54:
    .word 0x3F34FDF4  # 0.707f
ro_58:
    .word 0xC7C35000  # -100000f
ro_5C:
    .word 0x47C35000  # 100000f
ro_60:
    .word 0x461C4000  # 10000f
ro_64:
    .word 0x3F34FDF4  # 0.707f
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x8
bss_8: .space 0x168
bss_170: .space 0x10
