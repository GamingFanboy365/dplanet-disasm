# DLL 84 (id 0x54): cam_normal (" CUT CAM ")
# text 0x2BF0, rodata 0x90, data 0x10, bss 0x10
.include "dll.inc"

dll_header 9, 1, 1
dll_ctor   cam_normal_ctor
dll_dtor   cam_normal_dtor
dll_export camNormalStart  # 0
dll_export camNormalUpdate  # 1
dll_export camNormalEnd  # 2
dll_export camNormalSetValues  # 3
dll_export camNormalKeepDistance  # 4
dll_export camNormalAimPitch  # 5
dll_export camNormalKeepHeight  # 6
dll_export camNormalGetValues  # 7
dll_export camNormalCollide  # 8
dll_header_end

dll_got
got_import mmAlloc, 0x10
got_import bzero, 0x14
got_import mmFree, 0x18
got_import sinCosF_A, 0x1C
got_import sinCosF_B, 0x20
got_import gDLL_camcontrol, 0x24
got_import arctan2f, 0x28
got_import D_8008C958, 0x2C
got_func   camNormalKeepDistance, 0x30
got_func   camNormalCollide, 0x34
got_func   camNormalKeepHeight, 0x38
got_func   camNormalAimPitch, 0x3C
got_import sqrtf, 0x40
got_import mtxfFromInverseTransform, 0x44
got_import mtxfTransformPoint, 0x48
got_import D_8008C950, 0x4C
got_import geomBoxOfSpheres, 0x50
got_import hitTrackCollect, 0x54
got_import hitTrackMoveSpheres, 0x58
got_import hitTrackGetHeights, 0x5C
got_import curveEvalHermite, 0x60
got_import voxWorldToCell, 0x64
got_import voxLineOfSight, 0x68
got_import voxCircleSearch, 0x6C
got_import voxCellToWorld, 0x70
got_import joyGetPressed, 0x74
got_import bitTableGet, 0x78
dll_gp_relocs
    .word cam_normal_ctor
    .word cam_normal_dtor
    .word camNormalStart
    .word camNormalUpdate
    .word camNormalEnd
    .word camNormalSetValues
    .word camNormalKeepDistance
    .word camNormalAimPitch
    .word camNormalKeepHeight
    .word camNormalGetValues
    .word camNormalCollide
    .word camNormalBlendValues
    .word camNormalAvoidWalls
    .word camNormalAimYaw
    .word camNormalTurnAside
    .word camNormalFindHeight
    .word camNormalCheckButtons
    .word camNormalRotate
    .word camNormalPlaceBehind
dll_data_relocs
dll_got_end

dll_text

glabel cam_normal_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x20
/* 0010 */ sw     $ra, 0x1C($sp)
/* 0014 */ sw     $gp, 0x18($sp)
/* 0018 */ sw     $a0, 0x20($sp)
/* 001C */ lw     $t9, GOT_mmAlloc($gp)
/* 0020 */ addiu  $a0, $zero, 0xB0
/* 0024 */ addiu  $a1, $zero, 0xF
/* 0028 */ jalr   $t9
/* 002C */ or     $a2, $zero, $zero
/* 0030 */ lw     $gp, 0x18($sp)
/* 0034 */ or     $a0, $v0, $zero
/* 0038 */ addiu  $a1, $zero, 0xB0
/* 003C */ lw     $v1, GOT_bss($gp)
/* 0040 */ addiu  $v1, $v1, %lo(bss_0)
/* 0044 */ sw     $v0, 0x0($v1)
/* 0048 */ lw     $t9, GOT_bzero($gp)
/* 004C */ jalr   $t9
/* 0050 */ nop
/* 0054 */ lw     $gp, 0x18($sp)
/* 0058 */ lw     $ra, 0x1C($sp)
/* 005C */ addiu  $sp, $sp, 0x20
/* 0060 */ jr     $ra
/* 0064 */ nop

glabel cam_normal_dtor
/* 0068 */ lui    $gp, 0x0
/* 006C */ ori    $gp, $gp, 0x0
/* 0070 */ nop
/* 0074 */ addiu  $sp, $sp, -0x20
/* 0078 */ sw     $ra, 0x1C($sp)
/* 007C */ sw     $gp, 0x18($sp)
/* 0080 */ sw     $a0, 0x20($sp)
/* 0084 */ lw     $t9, GOT_mmFree($gp)
/* 0088 */ lw     $a0, GOT_bss($gp)
/* 008C */ jalr   $t9
/* 0090 */ lw     $a0, %lo(bss_0)($a0)
/* 0094 */ lw     $gp, 0x18($sp)
/* 0098 */ lw     $ra, 0x1C($sp)
/* 009C */ addiu  $sp, $sp, 0x20
/* 00A0 */ jr     $ra
/* 00A4 */ nop

# Sets position and values by the way the mode was entered.
# export 0
glabel camNormalStart
/* 00A8 */ lui    $gp, 0x0
/* 00AC */ ori    $gp, $gp, 0x0
/* 00B0 */ nop
/* 00B4 */ addiu  $sp, $sp, -0x58
/* 00B8 */ sw     $s1, 0x20($sp)
/* 00BC */ or     $s1, $a0, $zero
/* 00C0 */ sw     $ra, 0x2C($sp)
/* 00C4 */ sw     $gp, 0x28($sp)
/* 00C8 */ sw     $s2, 0x24($sp)
/* 00CC */ sw     $s0, 0x1C($sp)
/* 00D0 */ sltiu  $at, $a1, 0x5
/* 00D4 */ beqz   $at, .L840
/* 00D8 */ lw     $s2, 0xA0($s1)
/* 00DC */ lw     $at, GOT_ro($gp)
/* 00E0 */ sll    $t6, $a1, 2
/* 00E4 */ addu   $at, $at, $t6
/* 00E8 */ lw     $t6, %lo(jtbl_C)($at)
/* 00EC */ addu   $t6, $t6, $gp
/* 00F0 */ jr     $t6
/* 00F4 */ nop
.LF8:
/* 00F8 */ lw     $t9, GOT_sinCosF_A($gp)
/* 00FC */ lh     $a0, 0x0($s2)
/* 0100 */ sw     $a2, 0x60($sp)
/* 0104 */ jalr   $t9
/* 0108 */ nop
/* 010C */ lw     $a2, 0x60($sp)
/* 0110 */ lw     $gp, 0x28($sp)
/* 0114 */ lhu    $t7, 0x1A($a2)
/* 0118 */ mtc1   $t7, $f4
/* 011C */ bgez   $t7, .L134
/* 0120 */ cvt.s.w $f6, $f4
/* 0124 */ lui    $at, 0x4F80
/* 0128 */ mtc1   $at, $f8
/* 012C */ nop
/* 0130 */ add.s  $f6, $f6, $f8
.L134:
/* 0134 */ mul.s  $f10, $f0, $f6
/* 0138 */ lwc1   $f16, 0xC($s2)
/* 013C */ lui    $at, 0x4F80
/* 0140 */ add.s  $f18, $f10, $f16
/* 0144 */ swc1   $f18, 0xC($s1)
/* 0148 */ lbu    $t8, 0x1F($a2)
/* 014C */ lwc1   $f4, 0x10($s2)
/* 0150 */ mtc1   $t8, $f8
/* 0154 */ bgez   $t8, .L168
/* 0158 */ cvt.s.w $f6, $f8
/* 015C */ mtc1   $at, $f10
/* 0160 */ nop
/* 0164 */ add.s  $f6, $f6, $f10
.L168:
/* 0168 */ add.s  $f16, $f4, $f6
/* 016C */ swc1   $f16, 0x10($s1)
/* 0170 */ lw     $t9, GOT_sinCosF_B($gp)
/* 0174 */ lh     $a0, 0x0($s2)
/* 0178 */ jalr   $t9
/* 017C */ nop
/* 0180 */ lw     $a2, 0x60($sp)
/* 0184 */ lw     $gp, 0x28($sp)
/* 0188 */ lui    $at, 0x4F80
/* 018C */ lhu    $t9, 0x1A($a2)
/* 0190 */ lw     $s0, GOT_bss($gp)
/* 0194 */ mtc1   $t9, $f18
/* 0198 */ addiu  $s0, $s0, %lo(bss_0)
/* 019C */ bgez   $t9, .L1B0
/* 01A0 */ cvt.s.w $f8, $f18
/* 01A4 */ mtc1   $at, $f10
/* 01A8 */ nop
/* 01AC */ add.s  $f8, $f8, $f10
.L1B0:
/* 01B0 */ mul.s  $f4, $f0, $f8
/* 01B4 */ lwc1   $f6, 0x14($s2)
/* 01B8 */ sh     $zero, 0x0($s1)
/* 01BC */ sh     $zero, 0x2($s1)
/* 01C0 */ sh     $zero, 0x4($s1)
/* 01C4 */ lui    $at, 0x4F80
/* 01C8 */ add.s  $f16, $f4, $f6
/* 01CC */ swc1   $f16, 0x14($s1)
/* 01D0 */ lbu    $t0, 0x19($a2)
/* 01D4 */ mtc1   $t0, $f18
/* 01D8 */ bgez   $t0, .L1EC
/* 01DC */ cvt.s.w $f10, $f18
/* 01E0 */ mtc1   $at, $f8
/* 01E4 */ nop
/* 01E8 */ add.s  $f10, $f10, $f8
.L1EC:
/* 01EC */ swc1   $f10, 0xB0($s1)
/* 01F0 */ lw     $t9, GOT_bzero($gp)
/* 01F4 */ lw     $a0, 0x0($s0)
/* 01F8 */ addiu  $a1, $zero, 0xB0
/* 01FC */ jalr   $t9
/* 0200 */ nop
/* 0204 */ lw     $a2, 0x60($sp)
/* 0208 */ lw     $gp, 0x28($sp)
/* 020C */ lui    $at, 0x4F80
/* 0210 */ lhu    $t1, 0x1C($a2)
/* 0214 */ mtc1   $t1, $f4
/* 0218 */ bgez   $t1, .L22C
/* 021C */ cvt.s.w $f0, $f4
/* 0220 */ mtc1   $at, $f6
/* 0224 */ nop
/* 0228 */ add.s  $f0, $f0, $f6
.L22C:
/* 022C */ lw     $t2, 0x0($s0)
/* 0230 */ lui    $at, 0x4F80
/* 0234 */ swc1   $f0, 0x0($t2)
/* 0238 */ lw     $t3, 0x0($s0)
/* 023C */ swc1   $f0, 0x30($t3)
/* 0240 */ lhu    $t4, 0x1A($a2)
/* 0244 */ mtc1   $t4, $f16
/* 0248 */ bgez   $t4, .L25C
/* 024C */ cvt.s.w $f0, $f16
/* 0250 */ mtc1   $at, $f18
/* 0254 */ nop
/* 0258 */ add.s  $f0, $f0, $f18
.L25C:
/* 025C */ lw     $t5, 0x0($s0)
/* 0260 */ lui    $at, 0x4F80
/* 0264 */ swc1   $f0, 0x4($t5)
/* 0268 */ lw     $t6, 0x0($s0)
/* 026C */ swc1   $f0, 0x38($t6)
/* 0270 */ lbu    $t7, 0x1F($a2)
/* 0274 */ mtc1   $t7, $f8
/* 0278 */ bgez   $t7, .L28C
/* 027C */ cvt.s.w $f2, $f8
/* 0280 */ mtc1   $at, $f10
/* 0284 */ nop
/* 0288 */ add.s  $f2, $f2, $f10
.L28C:
/* 028C */ lw     $t8, 0x0($s0)
/* 0290 */ lui    $at, 0x4F80
/* 0294 */ swc1   $f2, 0x98($t8)
/* 0298 */ lw     $t9, 0x0($s0)
/* 029C */ swc1   $f2, 0x8($t9)
/* 02A0 */ lw     $t0, 0x0($s0)
/* 02A4 */ swc1   $f2, 0x40($t0)
/* 02A8 */ lbu    $t1, 0x1F($a2)
/* 02AC */ mtc1   $t1, $f4
/* 02B0 */ bgez   $t1, .L2C4
/* 02B4 */ cvt.s.w $f2, $f4
/* 02B8 */ mtc1   $at, $f6
/* 02BC */ nop
/* 02C0 */ add.s  $f2, $f2, $f6
.L2C4:
/* 02C4 */ lw     $t2, 0x0($s0)
/* 02C8 */ lui    $at, 0x4F80
/* 02CC */ swc1   $f2, 0x9C($t2)
/* 02D0 */ lw     $t3, 0x0($s0)
/* 02D4 */ swc1   $f2, 0xC($t3)
/* 02D8 */ lw     $t4, 0x0($s0)
/* 02DC */ swc1   $f2, 0x48($t4)
/* 02E0 */ lbu    $t5, 0x1E($a2)
/* 02E4 */ mtc1   $t5, $f16
/* 02E8 */ bgez   $t5, .L2FC
/* 02EC */ cvt.s.w $f0, $f16
/* 02F0 */ mtc1   $at, $f18
/* 02F4 */ nop
/* 02F8 */ add.s  $f0, $f0, $f18
.L2FC:
/* 02FC */ lw     $t6, 0x0($s0)
/* 0300 */ lw     $at, GOT_ro($gp)
/* 0304 */ addiu  $t5, $zero, 0x1
/* 0308 */ swc1   $f0, 0x8C($t6)
/* 030C */ lw     $t7, 0x0($s0)
/* 0310 */ swc1   $f0, 0x94($t7)
/* 0314 */ lw     $t8, 0x0($s0)
/* 0318 */ lwc1   $f8, %lo(ro_20)($at)
/* 031C */ lw     $at, GOT_ro($gp)
/* 0320 */ swc1   $f8, 0x10($t8)
/* 0324 */ lw     $v0, 0x0($s0)
/* 0328 */ lwc1   $f10, 0x10($v0)
/* 032C */ swc1   $f10, 0x50($v0)
/* 0330 */ lw     $t9, 0x0($s0)
/* 0334 */ lwc1   $f4, %lo(ro_24)($at)
/* 0338 */ lui    $at, 0x4248
/* 033C */ mtc1   $at, $f6
/* 0340 */ swc1   $f4, 0x54($t9)
/* 0344 */ lw     $v0, 0x0($s0)
/* 0348 */ lui    $at, 0x41F0
/* 034C */ mtc1   $at, $f18
/* 0350 */ lwc1   $f0, 0x54($v0)
/* 0354 */ lw     $at, GOT_ro($gp)
/* 0358 */ swc1   $f0, 0x14($v0)
/* 035C */ lw     $t0, 0x0($s0)
/* 0360 */ swc1   $f0, 0x58($t0)
/* 0364 */ lw     $t1, 0x0($s0)
/* 0368 */ swc1   $f6, 0x18($t1)
/* 036C */ lw     $v0, 0x0($s0)
/* 0370 */ lwc1   $f16, 0x18($v0)
/* 0374 */ swc1   $f16, 0x60($v0)
/* 0378 */ lw     $t2, 0x0($s0)
/* 037C */ swc1   $f18, 0x1C($t2)
/* 0380 */ lw     $v0, 0x0($s0)
/* 0384 */ lwc1   $f8, 0x1C($v0)
/* 0388 */ swc1   $f8, 0x68($v0)
/* 038C */ lw     $t3, 0x0($s0)
/* 0390 */ lwc1   $f10, %lo(ro_28)($at)
/* 0394 */ lw     $at, GOT_ro($gp)
/* 0398 */ swc1   $f10, 0x24($t3)
/* 039C */ lw     $t4, 0x0($s0)
/* 03A0 */ lwc1   $f4, %lo(ro_2C)($at)
/* 03A4 */ swc1   $f4, 0x20($t4)
/* 03A8 */ lw     $t6, 0x0($s0)
/* 03AC */ sb     $t5, 0xAD($t6)
/* 03B0 */ lw     $t7, 0x0($s0)
/* 03B4 */ lwc1   $f6, 0xB0($s1)
/* 03B8 */ b      .L840
/* 03BC */ swc1   $f6, 0x70($t7)
.L3C0:
/* 03C0 */ lw     $t9, GOT_text($gp)
/* 03C4 */ or     $a0, $s1, $zero
/* 03C8 */ or     $a1, $s2, $zero
/* 03CC */ addiu  $t9, $t9, %lo(camNormalPlaceBehind)
/* 03D0 */ jalr   $t9
/* 03D4 */ nop
/* 03D8 */ lw     $gp, 0x28($sp)
/* 03DC */ addiu  $t8, $sp, 0x3C
/* 03E0 */ sw     $t8, 0x10($sp)
/* 03E4 */ lw     $s0, GOT_bss($gp)
/* 03E8 */ lw     $t0, GOT_gDLL_camcontrol($gp)
/* 03EC */ or     $a0, $s1, $zero
/* 03F0 */ addiu  $s0, $s0, %lo(bss_0)
/* 03F4 */ lw     $t9, 0x0($s0)
/* 03F8 */ lw     $t0, 0x0($t0)
/* 03FC */ addiu  $a1, $sp, 0x48
/* 0400 */ lwc1   $f16, 0x8C($t9)
/* 0404 */ addiu  $a2, $sp, 0x44
/* 0408 */ addiu  $a3, $sp, 0x40
/* 040C */ swc1   $f16, 0x14($sp)
/* 0410 */ lw     $t1, 0x0($t0)
/* 0414 */ lw     $t9, 0x38($t1)  # gDLL_camcontrol[13]
/* 0418 */ jalr   $t9
/* 041C */ nop
/* 0420 */ lw     $t2, 0x0($s0)
/* 0424 */ lwc1   $f18, 0x10($s2)
/* 0428 */ lwc1   $f4, 0x10($s1)
/* 042C */ lwc1   $f8, 0x8C($t2)
/* 0430 */ lw     $gp, 0x28($sp)
/* 0434 */ lwc1   $f14, 0x3C($sp)
/* 0438 */ add.s  $f10, $f18, $f8
/* 043C */ lw     $t9, GOT_arctan2f($gp)
/* 0440 */ sub.s  $f6, $f4, $f10
/* 0444 */ swc1   $f6, 0x44($sp)
/* 0448 */ jalr   $t9
/* 044C */ lwc1   $f12, 0x44($sp)
/* 0450 */ lw     $gp, 0x28($sp)
/* 0454 */ lwc1   $f16, 0xC($s1)
/* 0458 */ lwc1   $f18, 0x10($s1)
/* 045C */ lwc1   $f8, 0x14($s1)
/* 0460 */ sh     $v0, 0x2($s1)
/* 0464 */ sh     $zero, 0x4($s1)
/* 0468 */ swc1   $f16, 0xA4($s1)
/* 046C */ swc1   $f18, 0xA8($s1)
/* 0470 */ swc1   $f8, 0xAC($s1)
/* 0474 */ lw     $t3, 0x0($s0)
/* 0478 */ lwc1   $f4, 0x70($t3)
/* 047C */ swc1   $f4, 0xB0($s1)
/* 0480 */ lw     $t4, 0x0($s0)
/* 0484 */ b      .L840
/* 0488 */ sh     $zero, 0x82($t4)
.L48C:
/* 048C */ beqz   $a2, .L68C
/* 0490 */ nop
/* 0494 */ lb     $t5, 0x5($a2)
/* 0498 */ lw     $s0, GOT_bss($gp)
/* 049C */ lui    $at, 0x4F80
/* 04A0 */ mtc1   $t5, $f10
/* 04A4 */ addiu  $s0, $s0, %lo(bss_0)
/* 04A8 */ lw     $t6, 0x0($s0)
/* 04AC */ cvt.s.w $f6, $f10
/* 04B0 */ swc1   $f6, 0x94($t6)
/* 04B4 */ lbu    $t7, 0x6($a2)
/* 04B8 */ mtc1   $t7, $f16
/* 04BC */ bgez   $t7, .L4D0
/* 04C0 */ cvt.s.w $f0, $f16
/* 04C4 */ mtc1   $at, $f18
/* 04C8 */ nop
/* 04CC */ add.s  $f0, $f0, $f18
.L4D0:
/* 04D0 */ lw     $t8, 0x0($s0)
/* 04D4 */ lui    $at, 0x4F80
/* 04D8 */ swc1   $f0, 0x98($t8)
/* 04DC */ lw     $t0, 0x0($s0)
/* 04E0 */ swc1   $f0, 0x40($t0)
/* 04E4 */ lbu    $t1, 0x8($a2)
/* 04E8 */ mtc1   $t1, $f8
/* 04EC */ bgez   $t1, .L500
/* 04F0 */ cvt.s.w $f0, $f8
/* 04F4 */ mtc1   $at, $f4
/* 04F8 */ nop
/* 04FC */ add.s  $f0, $f0, $f4
.L500:
/* 0500 */ lw     $t9, 0x0($s0)
/* 0504 */ lui    $at, 0x4F80
/* 0508 */ swc1   $f0, 0x9C($t9)
/* 050C */ lw     $t2, 0x0($s0)
/* 0510 */ swc1   $f0, 0x48($t2)
/* 0514 */ lbu    $t3, 0x3($a2)
/* 0518 */ mtc1   $t3, $f10
/* 051C */ bgez   $t3, .L530
/* 0520 */ cvt.s.w $f6, $f10
/* 0524 */ mtc1   $at, $f16
/* 0528 */ nop
/* 052C */ add.s  $f6, $f6, $f16
.L530:
/* 0530 */ lw     $t4, 0x0($s0)
/* 0534 */ lui    $at, 0x4F80
/* 0538 */ swc1   $f6, 0x30($t4)
/* 053C */ lbu    $t5, 0x4($a2)
/* 0540 */ mtc1   $t5, $f18
/* 0544 */ bgez   $t5, .L558
/* 0548 */ cvt.s.w $f8, $f18
/* 054C */ mtc1   $at, $f4
/* 0550 */ nop
/* 0554 */ add.s  $f8, $f8, $f4
.L558:
/* 0558 */ lw     $t6, 0x0($s0)
/* 055C */ lui    $at, 0x4F80
/* 0560 */ swc1   $f8, 0x38($t6)
/* 0564 */ lb     $t7, 0x2($a2)
/* 0568 */ lw     $t8, 0x0($s0)
/* 056C */ mtc1   $t7, $f10
/* 0570 */ nop
/* 0574 */ cvt.s.w $f16, $f10
/* 0578 */ swc1   $f16, 0x70($t8)
/* 057C */ lbu    $t0, 0x9($a2)
/* 0580 */ mtc1   $t0, $f6
/* 0584 */ bgez   $t0, .L598
/* 0588 */ cvt.s.w $f18, $f6
/* 058C */ mtc1   $at, $f4
/* 0590 */ nop
/* 0594 */ add.s  $f18, $f18, $f4
.L598:
/* 0598 */ lw     $t1, 0x0($s0)
/* 059C */ lui    $at, 0x4F80
/* 05A0 */ swc1   $f18, 0x60($t1)
/* 05A4 */ lbu    $t9, 0xA($a2)
/* 05A8 */ mtc1   $t9, $f8
/* 05AC */ bgez   $t9, .L5C0
/* 05B0 */ cvt.s.w $f10, $f8
/* 05B4 */ mtc1   $at, $f16
/* 05B8 */ nop
/* 05BC */ add.s  $f10, $f10, $f16
.L5C0:
/* 05C0 */ lw     $t2, 0x0($s0)
/* 05C4 */ swc1   $f10, 0x68($t2)
/* 05C8 */ lbu    $v0, 0xB($a2)
/* 05CC */ beqz   $v0, .L608
/* 05D0 */ nop
/* 05D4 */ mtc1   $v0, $f6
/* 05D8 */ lui    $at, 0x4F80
/* 05DC */ bgez   $v0, .L5F0
/* 05E0 */ cvt.s.w $f4, $f6
/* 05E4 */ mtc1   $at, $f18
/* 05E8 */ nop
/* 05EC */ add.s  $f4, $f4, $f18
.L5F0:
/* 05F0 */ lui    $at, 0x437F
/* 05F4 */ mtc1   $at, $f8
/* 05F8 */ lw     $t3, 0x0($s0)
/* 05FC */ div.s  $f16, $f4, $f8
/* 0600 */ b      .L618
/* 0604 */ swc1   $f16, 0x50($t3)
.L608:
/* 0608 */ lw     $at, GOT_ro($gp)
/* 060C */ lw     $t4, 0x0($s0)
/* 0610 */ lwc1   $f10, %lo(ro_30)($at)
/* 0614 */ swc1   $f10, 0x50($t4)
.L618:
/* 0618 */ lbu    $v0, 0xC($a2)
/* 061C */ beqz   $v0, .L658
/* 0620 */ nop
/* 0624 */ mtc1   $v0, $f6
/* 0628 */ lui    $at, 0x4F80
/* 062C */ bgez   $v0, .L640
/* 0630 */ cvt.s.w $f18, $f6
/* 0634 */ mtc1   $at, $f4
/* 0638 */ nop
/* 063C */ add.s  $f18, $f18, $f4
.L640:
/* 0640 */ lui    $at, 0x437F
/* 0644 */ mtc1   $at, $f8
/* 0648 */ lw     $t5, 0x0($s0)
/* 064C */ div.s  $f16, $f18, $f8
/* 0650 */ b      .L668
/* 0654 */ swc1   $f16, 0x58($t5)
.L658:
/* 0658 */ lw     $at, GOT_ro($gp)
/* 065C */ lw     $t6, 0x0($s0)
/* 0660 */ lwc1   $f10, %lo(ro_34)($at)
/* 0664 */ swc1   $f10, 0x58($t6)
.L668:
/* 0668 */ lb     $t7, 0x1($a2)
/* 066C */ lw     $t8, 0x0($s0)
/* 0670 */ sh     $t7, 0x82($t8)
/* 0674 */ lw     $t1, 0x0($s0)
/* 0678 */ lb     $t0, 0x1($a2)
/* 067C */ sh     $t0, 0x84($t1)
/* 0680 */ lb     $t9, 0x7($a2)
/* 0684 */ b      .L730
/* 0688 */ sb     $t9, 0x115($s1)
.L68C:
/* 068C */ lw     $s0, GOT_bss($gp)
/* 0690 */ addiu  $v1, $zero, 0x3C
/* 0694 */ addiu  $s0, $s0, %lo(bss_0)
/* 0698 */ lw     $v0, 0x0($s0)
/* 069C */ lwc1   $f6, 0x90($v0)
/* 06A0 */ swc1   $f6, 0x94($v0)
/* 06A4 */ lw     $v0, 0x0($s0)
/* 06A8 */ lwc1   $f0, 0x3C($v0)
/* 06AC */ swc1   $f0, 0x98($v0)
/* 06B0 */ lw     $t2, 0x0($s0)
/* 06B4 */ swc1   $f0, 0x40($t2)
/* 06B8 */ lw     $v0, 0x0($s0)
/* 06BC */ lwc1   $f0, 0x44($v0)
/* 06C0 */ swc1   $f0, 0x9C($v0)
/* 06C4 */ lw     $t3, 0x0($s0)
/* 06C8 */ swc1   $f0, 0x48($t3)
/* 06CC */ lw     $v0, 0x0($s0)
/* 06D0 */ lwc1   $f4, 0x2C($v0)
/* 06D4 */ swc1   $f4, 0x30($v0)
/* 06D8 */ lw     $v0, 0x0($s0)
/* 06DC */ lwc1   $f18, 0x34($v0)
/* 06E0 */ swc1   $f18, 0x38($v0)
/* 06E4 */ lw     $v0, 0x0($s0)
/* 06E8 */ lwc1   $f8, 0x6C($v0)
/* 06EC */ swc1   $f8, 0x70($v0)
/* 06F0 */ lw     $v0, 0x0($s0)
/* 06F4 */ lwc1   $f16, 0x5C($v0)
/* 06F8 */ swc1   $f16, 0x60($v0)
/* 06FC */ lw     $v0, 0x0($s0)
/* 0700 */ lwc1   $f10, 0x64($v0)
/* 0704 */ swc1   $f10, 0x68($v0)
/* 0708 */ lw     $v0, 0x0($s0)
/* 070C */ lwc1   $f6, 0x4C($v0)
/* 0710 */ swc1   $f6, 0x50($v0)
/* 0714 */ lw     $v0, 0x0($s0)
/* 0718 */ lwc1   $f4, 0x54($v0)
/* 071C */ swc1   $f4, 0x58($v0)
/* 0720 */ lw     $t4, 0x0($s0)
/* 0724 */ sh     $v1, 0x82($t4)
/* 0728 */ lw     $t5, 0x0($s0)
/* 072C */ sh     $v1, 0x84($t5)
.L730:
/* 0730 */ lw     $v0, 0x0($s0)
/* 0734 */ lwc1   $f18, 0x8C($v0)
/* 0738 */ swc1   $f18, 0x90($v0)
/* 073C */ lw     $v0, 0x0($s0)
/* 0740 */ lwc1   $f8, 0x8($v0)
/* 0744 */ swc1   $f8, 0x3C($v0)
/* 0748 */ lw     $v0, 0x0($s0)
/* 074C */ lwc1   $f16, 0xC($v0)
/* 0750 */ swc1   $f16, 0x44($v0)
/* 0754 */ lw     $v0, 0x0($s0)
/* 0758 */ lwc1   $f10, 0x0($v0)
/* 075C */ swc1   $f10, 0x2C($v0)
/* 0760 */ lw     $v0, 0x0($s0)
/* 0764 */ lwc1   $f6, 0x4($v0)
/* 0768 */ swc1   $f6, 0x34($v0)
/* 076C */ lw     $t6, 0x0($s0)
/* 0770 */ lwc1   $f4, 0xB0($s1)
/* 0774 */ swc1   $f4, 0x6C($t6)
/* 0778 */ lw     $v0, 0x0($s0)
/* 077C */ lwc1   $f18, 0x18($v0)
/* 0780 */ swc1   $f18, 0x5C($v0)
/* 0784 */ lw     $v0, 0x0($s0)
/* 0788 */ lwc1   $f8, 0x1C($v0)
/* 078C */ swc1   $f8, 0x64($v0)
/* 0790 */ lw     $v0, 0x0($s0)
/* 0794 */ lwc1   $f16, 0x10($v0)
/* 0798 */ swc1   $f16, 0x4C($v0)
/* 079C */ lw     $v0, 0x0($s0)
/* 07A0 */ lwc1   $f10, 0x14($v0)
/* 07A4 */ b      .L840
/* 07A8 */ swc1   $f10, 0x54($v0)
.L7AC:
/* 07AC */ lw     $s0, GOT_bss($gp)
/* 07B0 */ addiu  $s0, $s0, %lo(bss_0)
/* 07B4 */ lw     $t7, 0x0($s0)
/* 07B8 */ lwc1   $f6, 0x70($t7)
/* 07BC */ swc1   $f6, 0xB0($s1)
/* 07C0 */ lw     $t8, 0x0($s0)
/* 07C4 */ lwc1   $f4, 0x74($t8)
/* 07C8 */ swc1   $f4, 0xC($s1)
/* 07CC */ lw     $t0, 0x0($s0)
/* 07D0 */ lwc1   $f16, 0xC($s1)
/* 07D4 */ lwc1   $f18, 0x78($t0)
/* 07D8 */ swc1   $f18, 0x10($s1)
/* 07DC */ lw     $t1, 0x0($s0)
/* 07E0 */ lwc1   $f10, 0x10($s1)
/* 07E4 */ lwc1   $f8, 0x7C($t1)
/* 07E8 */ swc1   $f8, 0x14($s1)
/* 07EC */ lw     $t9, 0x0($s0)
/* 07F0 */ lwc1   $f6, 0x14($s1)
/* 07F4 */ lh     $t2, 0x86($t9)
/* 07F8 */ sh     $t2, 0x0($s1)
/* 07FC */ lw     $t3, 0x0($s0)
/* 0800 */ lh     $t4, 0x88($t3)
/* 0804 */ sh     $t4, 0x2($s1)
/* 0808 */ lw     $t5, 0x0($s0)
/* 080C */ lh     $t6, 0x8A($t5)
/* 0810 */ swc1   $f16, 0xA4($s1)
/* 0814 */ swc1   $f10, 0xA8($s1)
/* 0818 */ swc1   $f6, 0xAC($s1)
/* 081C */ sh     $t6, 0x4($s1)
/* 0820 */ lw     $t7, 0x0($s0)
/* 0824 */ b      .L840
/* 0828 */ sh     $zero, 0x82($t7)
.L82C:
/* 082C */ lw     $s0, GOT_bss($gp)
/* 0830 */ addiu  $s0, $s0, %lo(bss_0)
/* 0834 */ lw     $t8, 0x0($s0)
/* 0838 */ lwc1   $f4, 0x70($t8)
/* 083C */ swc1   $f4, 0xB0($s1)
.L840:
/* 0840 */ addiu  $t0, $zero, 0x1
/* 0844 */ sb     $t0, 0x118($s1)
/* 0848 */ lw     $ra, 0x2C($sp)
/* 084C */ lw     $s0, 0x1C($sp)
/* 0850 */ lw     $s1, 0x20($sp)
/* 0854 */ lw     $s2, 0x24($sp)
/* 0858 */ jr     $ra
/* 085C */ addiu  $sp, $sp, 0x58

# Per frame: distance, walls, height, angles and buttons.
# export 1
glabel camNormalUpdate
/* 0860 */ lui    $gp, 0x0
/* 0864 */ ori    $gp, $gp, 0x0
/* 0868 */ nop
/* 086C */ addiu  $sp, $sp, -0x50
/* 0870 */ sw     $s0, 0x20($sp)
/* 0874 */ or     $s0, $a0, $zero
/* 0878 */ sw     $ra, 0x2C($sp)
/* 087C */ sw     $gp, 0x28($sp)
/* 0880 */ sw     $s1, 0x24($sp)
/* 0884 */ lw     $s1, 0xA0($s0)
/* 0888 */ beql   $s1, $zero, .LB60
/* 088C */ lw     $ra, 0x2C($sp)
/* 0890 */ lh     $t6, 0x44($s1)
/* 0894 */ addiu  $at, $zero, 0x1
/* 0898 */ bne    $t6, $at, .L9A8
/* 089C */ nop
/* 08A0 */ lw     $t7, 0x68($s1)
/* 08A4 */ or     $a0, $s1, $zero
/* 08A8 */ addiu  $a1, $sp, 0x38
/* 08AC */ lw     $t8, 0x0($t7)
/* 08B0 */ lw     $t9, 0x94($t8)
/* 08B4 */ jalr   $t9
/* 08B8 */ nop
/* 08BC */ lw     $gp, 0x28($sp)
/* 08C0 */ lwc1   $f6, 0x38($sp)
/* 08C4 */ or     $a0, $s1, $zero
/* 08C8 */ lw     $at, GOT_D_8008C958($gp)
/* 08CC */ lwc1   $f4, 0x0($at)
/* 08D0 */ lw     $at, GOT_bss($gp)
/* 08D4 */ mul.s  $f8, $f4, $f6
/* 08D8 */ swc1   $f8, %lo(bss_4)($at)
/* 08DC */ lw     $t0, 0x68($s1)
/* 08E0 */ lw     $t1, 0x0($t0)
/* 08E4 */ lw     $t9, 0xAC($t1)
/* 08E8 */ jalr   $t9
/* 08EC */ nop
/* 08F0 */ addiu  $at, $zero, 0x1
/* 08F4 */ beq    $v0, $at, .L934
/* 08F8 */ lw     $gp, 0x28($sp)
/* 08FC */ addiu  $at, $zero, 0x2
/* 0900 */ beq    $v0, $at, .L958
/* 0904 */ addiu  $at, $zero, 0x3
/* 0908 */ beq    $v0, $at, .L980
/* 090C */ nop
/* 0910 */ lw     $v0, GOT_bss($gp)
/* 0914 */ lw     $t3, GOT_bss($gp)
/* 0918 */ addiu  $t2, $zero, 0x8
/* 091C */ lw     $v0, %lo(bss_0)($v0)
/* 0920 */ lwc1   $f10, 0x58($v0)
/* 0924 */ swc1   $f10, 0x14($v0)
/* 0928 */ lw     $t3, %lo(bss_0)($t3)
/* 092C */ b      .L9B8
/* 0930 */ sb     $t2, 0xAE($t3)
.L934:
/* 0934 */ lw     $t4, GOT_bss($gp)
/* 0938 */ mtc1   $zero, $f16
/* 093C */ lw     $t6, GOT_bss($gp)
/* 0940 */ lw     $t4, %lo(bss_0)($t4)
/* 0944 */ addiu  $t5, $zero, 0xFF
/* 0948 */ swc1   $f16, 0x14($t4)
/* 094C */ lw     $t6, %lo(bss_0)($t6)
/* 0950 */ b      .L9B8
/* 0954 */ sb     $t5, 0xAE($t6)
.L958:
/* 0958 */ lw     $at, GOT_ro($gp)
/* 095C */ lw     $t7, GOT_bss($gp)
/* 0960 */ lw     $t0, GOT_bss($gp)
/* 0964 */ lwc1   $f18, %lo(ro_38)($at)
/* 0968 */ lw     $t7, %lo(bss_0)($t7)
/* 096C */ addiu  $t8, $zero, 0xC
/* 0970 */ swc1   $f18, 0x14($t7)
/* 0974 */ lw     $t0, %lo(bss_0)($t0)
/* 0978 */ b      .L9B8
/* 097C */ sb     $t8, 0xAE($t0)
.L980:
/* 0980 */ lw     $v0, GOT_bss($gp)
/* 0984 */ lw     $at, GOT_ro($gp)
/* 0988 */ addiu  $t9, $zero, 0x8
/* 098C */ addiu  $v0, $v0, %lo(bss_0)
/* 0990 */ lw     $t1, 0x0($v0)
/* 0994 */ lwc1   $f4, %lo(ro_3C)($at)
/* 0998 */ swc1   $f4, 0x14($t1)
/* 099C */ lw     $t2, 0x0($v0)
/* 09A0 */ b      .L9B8
/* 09A4 */ sb     $t9, 0xAE($t2)
.L9A8:
/* 09A8 */ lw     $at, GOT_D_8008C958($gp)
/* 09AC */ lwc1   $f6, 0x0($at)
/* 09B0 */ lw     $at, GOT_bss($gp)
/* 09B4 */ swc1   $f6, %lo(bss_4)($at)
.L9B8:
/* 09B8 */ lw     $t9, GOT_text($gp)
/* 09BC */ sb     $zero, 0x118($s0)
/* 09C0 */ or     $a0, $s0, $zero
/* 09C4 */ addiu  $t9, $t9, %lo(camNormalBlendValues)
/* 09C8 */ jalr   $t9
/* 09CC */ nop
/* 09D0 */ lw     $gp, 0x28($sp)
/* 09D4 */ or     $a0, $s0, $zero
/* 09D8 */ or     $a1, $s1, $zero
/* 09DC */ lw     $t9, GOT_camNormalKeepDistance($gp)
/* 09E0 */ jalr   $t9
/* 09E4 */ nop
/* 09E8 */ lw     $gp, 0x28($sp)
/* 09EC */ or     $a0, $s0, $zero
/* 09F0 */ or     $a1, $s1, $zero
/* 09F4 */ lw     $t9, GOT_text($gp)
/* 09F8 */ addiu  $t9, $t9, %lo(camNormalAvoidWalls)
/* 09FC */ jalr   $t9
/* 0A00 */ nop
/* 0A04 */ lw     $gp, 0x28($sp)
/* 0A08 */ or     $a0, $s0, $zero
/* 0A0C */ addiu  $a1, $zero, 0x3
/* 0A10 */ lw     $v0, GOT_bss($gp)
/* 0A14 */ lw     $t9, GOT_camNormalCollide($gp)
/* 0A18 */ addiu  $a2, $zero, 0x3
/* 0A1C */ lw     $v0, %lo(bss_0)($v0)
/* 0A20 */ addiu  $t3, $v0, 0xA4
/* 0A24 */ sw     $t3, 0x10($sp)
/* 0A28 */ jalr   $t9
/* 0A2C */ addiu  $a3, $v0, 0xA0
/* 0A30 */ lw     $gp, 0x28($sp)
/* 0A34 */ lwc1   $f8, 0xC($s0)
/* 0A38 */ lwc1   $f10, 0x10($s0)
/* 0A3C */ lwc1   $f16, 0x14($s0)
/* 0A40 */ lw     $v0, GOT_bss($gp)
/* 0A44 */ swc1   $f8, 0xA4($s0)
/* 0A48 */ swc1   $f10, 0xA8($s0)
/* 0A4C */ swc1   $f16, 0xAC($s0)
/* 0A50 */ lw     $t9, GOT_camNormalKeepHeight($gp)
/* 0A54 */ lw     $v0, %lo(bss_0)($v0)
/* 0A58 */ or     $a0, $s0, $zero
/* 0A5C */ or     $a1, $s1, $zero
/* 0A60 */ lw     $a2, 0xA0($v0)
/* 0A64 */ jalr   $t9
/* 0A68 */ lw     $a3, 0xA4($v0)
/* 0A6C */ lw     $gp, 0x28($sp)
/* 0A70 */ or     $a0, $s0, $zero
/* 0A74 */ addiu  $a1, $zero, 0x1
/* 0A78 */ lw     $t9, GOT_camNormalCollide($gp)
/* 0A7C */ addiu  $a2, $zero, 0x5
/* 0A80 */ or     $a3, $zero, $zero
/* 0A84 */ jalr   $t9
/* 0A88 */ sw     $zero, 0x10($sp)
/* 0A8C */ lw     $gp, 0x28($sp)
/* 0A90 */ addiu  $t4, $sp, 0x3C
/* 0A94 */ sw     $t4, 0x10($sp)
/* 0A98 */ lw     $t5, GOT_bss($gp)
/* 0A9C */ lw     $t6, GOT_gDLL_camcontrol($gp)
/* 0AA0 */ or     $a0, $s0, $zero
/* 0AA4 */ lw     $t5, %lo(bss_0)($t5)
/* 0AA8 */ lw     $t6, 0x0($t6)
/* 0AAC */ addiu  $a1, $sp, 0x48
/* 0AB0 */ lwc1   $f18, 0x8C($t5)
/* 0AB4 */ addiu  $a2, $sp, 0x44
/* 0AB8 */ addiu  $a3, $sp, 0x40
/* 0ABC */ swc1   $f18, 0x14($sp)
/* 0AC0 */ lw     $t7, 0x0($t6)
/* 0AC4 */ lw     $t9, 0x38($t7)  # gDLL_camcontrol[13]
/* 0AC8 */ jalr   $t9
/* 0ACC */ nop
/* 0AD0 */ lw     $gp, 0x28($sp)
/* 0AD4 */ or     $a0, $s0, $zero
/* 0AD8 */ lw     $a1, 0x48($sp)
/* 0ADC */ lw     $t9, GOT_text($gp)
/* 0AE0 */ lw     $a2, 0x40($sp)
/* 0AE4 */ addiu  $t9, $t9, %lo(camNormalAimYaw)
/* 0AE8 */ jalr   $t9
/* 0AEC */ nop
/* 0AF0 */ lw     $gp, 0x28($sp)
/* 0AF4 */ or     $a0, $s0, $zero
/* 0AF8 */ lw     $a1, 0x10($s1)
/* 0AFC */ lw     $t9, GOT_camNormalAimPitch($gp)
/* 0B00 */ lw     $a2, 0x3C($sp)
/* 0B04 */ jalr   $t9
/* 0B08 */ nop
/* 0B0C */ lw     $gp, 0x28($sp)
/* 0B10 */ or     $a0, $s0, $zero
/* 0B14 */ or     $a1, $s1, $zero
/* 0B18 */ lw     $t9, GOT_text($gp)
/* 0B1C */ addiu  $t9, $t9, %lo(camNormalCheckButtons)
/* 0B20 */ jalr   $t9
/* 0B24 */ nop
/* 0B28 */ lh     $v0, 0x4($s0)
/* 0B2C */ lw     $gp, 0x28($sp)
/* 0B30 */ mtc1   $v0, $f4
/* 0B34 */ lw     $at, GOT_D_8008C958($gp)
/* 0B38 */ cvt.s.w $f6, $f4
/* 0B3C */ lwc1   $f8, 0x0($at)
/* 0B40 */ mul.s  $f10, $f6, $f8
/* 0B44 */ trunc.w.s $f16, $f10
/* 0B48 */ mfc1   $t0, $f16
/* 0B4C */ nop
/* 0B50 */ sra    $t1, $t0, 3
/* 0B54 */ subu   $t2, $v0, $t1
/* 0B58 */ sh     $t2, 0x4($s0)
/* 0B5C */ lw     $ra, 0x2C($sp)
.LB60:
/* 0B60 */ lw     $s0, 0x20($sp)
/* 0B64 */ lw     $s1, 0x24($sp)
/* 0B68 */ jr     $ra
/* 0B6C */ addiu  $sp, $sp, 0x50

# Keeps position and angles of the camera.
# export 2
glabel camNormalEnd
/* 0B70 */ lui    $gp, 0x0
/* 0B74 */ ori    $gp, $gp, 0x0
/* 0B78 */ nop
/* 0B7C */ lw     $v0, GOT_bss($gp)
/* 0B80 */ addiu  $v0, $v0, %lo(bss_0)
/* 0B84 */ lwc1   $f4, 0xC($a0)
/* 0B88 */ lw     $t6, 0x0($v0)
/* 0B8C */ swc1   $f4, 0x74($t6)
/* 0B90 */ lw     $t7, 0x0($v0)
/* 0B94 */ lwc1   $f6, 0x10($a0)
/* 0B98 */ swc1   $f6, 0x78($t7)
/* 0B9C */ lw     $t8, 0x0($v0)
/* 0BA0 */ lwc1   $f8, 0x14($a0)
/* 0BA4 */ swc1   $f8, 0x7C($t8)
/* 0BA8 */ lw     $t0, 0x0($v0)
/* 0BAC */ lh     $t9, 0x0($a0)
/* 0BB0 */ sh     $t9, 0x86($t0)
/* 0BB4 */ lw     $t2, 0x0($v0)
/* 0BB8 */ lh     $t1, 0x2($a0)
/* 0BBC */ sh     $t1, 0x88($t2)
/* 0BC0 */ lw     $t4, 0x0($v0)
/* 0BC4 */ lh     $t3, 0x4($a0)
/* 0BC8 */ sh     $t3, 0x8A($t4)
/* 0BCC */ jr     $ra
/* 0BD0 */ nop

# Starts the change to other distances, heights and view angle.
# export 3
glabel camNormalSetValues
/* 0BD4 */ lui    $gp, 0x0
/* 0BD8 */ ori    $gp, $gp, 0x0
/* 0BDC */ nop
/* 0BE0 */ addiu  $sp, $sp, -0x20
/* 0BE4 */ sw     $a1, 0x24($sp)
/* 0BE8 */ or     $a1, $a0, $zero
/* 0BEC */ sw     $ra, 0x1C($sp)
/* 0BF0 */ sw     $gp, 0x18($sp)
/* 0BF4 */ sw     $a0, 0x20($sp)
/* 0BF8 */ lw     $t6, GOT_gDLL_camcontrol($gp)
/* 0BFC */ sw     $a1, 0x20($sp)
/* 0C00 */ lw     $t6, 0x0($t6)
/* 0C04 */ lw     $t7, 0x0($t6)
/* 0C08 */ lw     $t9, 0xC($t7)  # gDLL_camcontrol[2]
/* 0C0C */ jalr   $t9
/* 0C10 */ nop
/* 0C14 */ lw     $gp, 0x18($sp)
/* 0C18 */ lw     $a1, 0x20($sp)
/* 0C1C */ lui    $at, 0x4F80
/* 0C20 */ lw     $a0, GOT_bss($gp)
/* 0C24 */ addiu  $a0, $a0, %lo(bss_0)
/* 0C28 */ lw     $v1, 0x0($a0)
/* 0C2C */ lwc1   $f4, 0x8C($v1)
/* 0C30 */ swc1   $f4, 0x90($v1)
/* 0C34 */ lw     $v1, 0x0($a0)
/* 0C38 */ lwc1   $f6, 0x8($v1)
/* 0C3C */ swc1   $f6, 0x3C($v1)
/* 0C40 */ lw     $v1, 0x0($a0)
/* 0C44 */ lwc1   $f8, 0xC($v1)
/* 0C48 */ swc1   $f8, 0x44($v1)
/* 0C4C */ lw     $v1, 0x0($a0)
/* 0C50 */ lwc1   $f10, 0x0($v1)
/* 0C54 */ swc1   $f10, 0x2C($v1)
/* 0C58 */ lw     $v1, 0x0($a0)
/* 0C5C */ lwc1   $f16, 0x4($v1)
/* 0C60 */ swc1   $f16, 0x34($v1)
/* 0C64 */ lw     $t8, 0x0($a0)
/* 0C68 */ lwc1   $f18, 0xB0($v0)
/* 0C6C */ swc1   $f18, 0x6C($t8)
/* 0C70 */ lw     $v1, 0x0($a0)
/* 0C74 */ lwc1   $f4, 0x18($v1)
/* 0C78 */ swc1   $f4, 0x5C($v1)
/* 0C7C */ lw     $v1, 0x0($a0)
/* 0C80 */ lwc1   $f6, 0x1C($v1)
/* 0C84 */ swc1   $f6, 0x64($v1)
/* 0C88 */ lw     $v1, 0x0($a0)
/* 0C8C */ lwc1   $f8, 0x14($v1)
/* 0C90 */ swc1   $f8, 0x54($v1)
/* 0C94 */ lw     $v1, 0x0($a0)
/* 0C98 */ lwc1   $f10, 0x10($v1)
/* 0C9C */ swc1   $f10, 0x4C($v1)
/* 0CA0 */ lb     $t0, 0x5($a1)
/* 0CA4 */ lw     $t1, 0x0($a0)
/* 0CA8 */ mtc1   $t0, $f16
/* 0CAC */ nop
/* 0CB0 */ cvt.s.w $f0, $f16
/* 0CB4 */ swc1   $f0, 0x8C($t1)
/* 0CB8 */ lw     $t2, 0x0($a0)
/* 0CBC */ swc1   $f0, 0x94($t2)
/* 0CC0 */ lbu    $t3, 0x6($a1)
/* 0CC4 */ mtc1   $t3, $f18
/* 0CC8 */ bgez   $t3, .LCDC
/* 0CCC */ cvt.s.w $f2, $f18
/* 0CD0 */ mtc1   $at, $f4
/* 0CD4 */ nop
/* 0CD8 */ add.s  $f2, $f2, $f4
.LCDC:
/* 0CDC */ lw     $t4, 0x0($a0)
/* 0CE0 */ lui    $at, 0x4F80
/* 0CE4 */ swc1   $f2, 0x8($t4)
/* 0CE8 */ lw     $t5, 0x0($a0)
/* 0CEC */ swc1   $f2, 0x98($t5)
/* 0CF0 */ lw     $t6, 0x0($a0)
/* 0CF4 */ swc1   $f2, 0x40($t6)
/* 0CF8 */ lbu    $t7, 0x8($a1)
/* 0CFC */ mtc1   $t7, $f6
/* 0D00 */ bgez   $t7, .LD14
/* 0D04 */ cvt.s.w $f2, $f6
/* 0D08 */ mtc1   $at, $f8
/* 0D0C */ nop
/* 0D10 */ add.s  $f2, $f2, $f8
.LD14:
/* 0D14 */ lw     $t9, 0x0($a0)
/* 0D18 */ lui    $at, 0x4F80
/* 0D1C */ swc1   $f2, 0xC($t9)
/* 0D20 */ lw     $t8, 0x0($a0)
/* 0D24 */ swc1   $f2, 0x9C($t8)
/* 0D28 */ lw     $t0, 0x0($a0)
/* 0D2C */ swc1   $f2, 0x48($t0)
/* 0D30 */ lbu    $t1, 0x3($a1)
/* 0D34 */ mtc1   $t1, $f10
/* 0D38 */ bgez   $t1, .LD4C
/* 0D3C */ cvt.s.w $f0, $f10
/* 0D40 */ mtc1   $at, $f16
/* 0D44 */ nop
/* 0D48 */ add.s  $f0, $f0, $f16
.LD4C:
/* 0D4C */ lw     $t2, 0x0($a0)
/* 0D50 */ lui    $at, 0x4F80
/* 0D54 */ swc1   $f0, 0x0($t2)
/* 0D58 */ lw     $t3, 0x0($a0)
/* 0D5C */ swc1   $f0, 0x30($t3)
/* 0D60 */ lbu    $t4, 0x4($a1)
/* 0D64 */ mtc1   $t4, $f18
/* 0D68 */ bgez   $t4, .LD7C
/* 0D6C */ cvt.s.w $f0, $f18
/* 0D70 */ mtc1   $at, $f4
/* 0D74 */ nop
/* 0D78 */ add.s  $f0, $f0, $f4
.LD7C:
/* 0D7C */ lw     $t5, 0x0($a0)
/* 0D80 */ lui    $at, 0x4F80
/* 0D84 */ swc1   $f0, 0x4($t5)
/* 0D88 */ lw     $t6, 0x0($a0)
/* 0D8C */ swc1   $f0, 0x38($t6)
/* 0D90 */ lb     $t7, 0x2($a1)
/* 0D94 */ mtc1   $t7, $f6
/* 0D98 */ nop
/* 0D9C */ cvt.s.w $f0, $f6
/* 0DA0 */ swc1   $f0, 0xB0($v0)
/* 0DA4 */ lw     $t9, 0x0($a0)
/* 0DA8 */ swc1   $f0, 0x70($t9)
/* 0DAC */ lbu    $t8, 0x9($a1)
/* 0DB0 */ mtc1   $t8, $f8
/* 0DB4 */ bgez   $t8, .LDC8
/* 0DB8 */ cvt.s.w $f0, $f8
/* 0DBC */ mtc1   $at, $f10
/* 0DC0 */ nop
/* 0DC4 */ add.s  $f0, $f0, $f10
.LDC8:
/* 0DC8 */ lw     $t0, 0x0($a0)
/* 0DCC */ lui    $at, 0x4F80
/* 0DD0 */ swc1   $f0, 0x18($t0)
/* 0DD4 */ lw     $t1, 0x0($a0)
/* 0DD8 */ swc1   $f0, 0x60($t1)
/* 0DDC */ lbu    $t2, 0xA($a1)
/* 0DE0 */ mtc1   $t2, $f16
/* 0DE4 */ bgez   $t2, .LDF8
/* 0DE8 */ cvt.s.w $f0, $f16
/* 0DEC */ mtc1   $at, $f18
/* 0DF0 */ nop
/* 0DF4 */ add.s  $f0, $f0, $f18
.LDF8:
/* 0DF8 */ lw     $t3, 0x0($a0)
/* 0DFC */ swc1   $f0, 0x1C($t3)
/* 0E00 */ lw     $t4, 0x0($a0)
/* 0E04 */ swc1   $f0, 0x68($t4)
/* 0E08 */ lbu    $v0, 0xB($a1)
/* 0E0C */ beqz   $v0, .LE50
/* 0E10 */ nop
/* 0E14 */ mtc1   $v0, $f4
/* 0E18 */ lui    $at, 0x4F80
/* 0E1C */ bgez   $v0, .LE30
/* 0E20 */ cvt.s.w $f6, $f4
/* 0E24 */ mtc1   $at, $f8
/* 0E28 */ nop
/* 0E2C */ add.s  $f6, $f6, $f8
.LE30:
/* 0E30 */ lui    $at, 0x437F
/* 0E34 */ mtc1   $at, $f10
/* 0E38 */ lw     $t5, 0x0($a0)
/* 0E3C */ div.s  $f0, $f6, $f10
/* 0E40 */ swc1   $f0, 0x10($t5)
/* 0E44 */ lw     $t6, 0x0($a0)
/* 0E48 */ b      .LE60
/* 0E4C */ swc1   $f0, 0x50($t6)
.LE50:
/* 0E50 */ lw     $at, GOT_ro($gp)
/* 0E54 */ lw     $t7, 0x0($a0)
/* 0E58 */ lwc1   $f16, %lo(ro_40)($at)
/* 0E5C */ swc1   $f16, 0x50($t7)
.LE60:
/* 0E60 */ lbu    $v0, 0xC($a1)
/* 0E64 */ beqz   $v0, .LEA8
/* 0E68 */ nop
/* 0E6C */ mtc1   $v0, $f18
/* 0E70 */ lui    $at, 0x4F80
/* 0E74 */ bgez   $v0, .LE88
/* 0E78 */ cvt.s.w $f4, $f18
/* 0E7C */ mtc1   $at, $f8
/* 0E80 */ nop
/* 0E84 */ add.s  $f4, $f4, $f8
.LE88:
/* 0E88 */ lui    $at, 0x437F
/* 0E8C */ mtc1   $at, $f6
/* 0E90 */ lw     $t9, 0x0($a0)
/* 0E94 */ div.s  $f0, $f4, $f6
/* 0E98 */ swc1   $f0, 0x14($t9)
/* 0E9C */ lw     $t8, 0x0($a0)
/* 0EA0 */ b      .LEB8
/* 0EA4 */ swc1   $f0, 0x58($t8)
.LEA8:
/* 0EA8 */ lw     $at, GOT_ro($gp)
/* 0EAC */ lw     $t0, 0x0($a0)
/* 0EB0 */ lwc1   $f10, %lo(ro_44)($at)
/* 0EB4 */ swc1   $f10, 0x58($t0)
.LEB8:
/* 0EB8 */ lw     $t1, 0x0($a0)
/* 0EBC */ sh     $zero, 0x82($t1)
/* 0EC0 */ lw     $t2, 0x0($a0)
/* 0EC4 */ sh     $zero, 0x84($t2)
/* 0EC8 */ lw     $ra, 0x1C($sp)
/* 0ECC */ jr     $ra
/* 0ED0 */ addiu  $sp, $sp, 0x20

# Keeps the camera between the smallest and the largest distance.
# export 4
glabel camNormalKeepDistance
/* 0ED4 */ lui    $gp, 0x0
/* 0ED8 */ ori    $gp, $gp, 0x0
/* 0EDC */ nop
/* 0EE0 */ addiu  $sp, $sp, -0x50
/* 0EE4 */ sw     $s0, 0x1C($sp)
/* 0EE8 */ or     $s0, $a0, $zero
/* 0EEC */ sw     $ra, 0x24($sp)
/* 0EF0 */ sw     $gp, 0x20($sp)
/* 0EF4 */ sw     $a1, 0x54($sp)
/* 0EF8 */ lw     $at, GOT_bss($gp)
/* 0EFC */ lw     $t7, GOT_bss($gp)
/* 0F00 */ lw     $t8, GOT_gDLL_camcontrol($gp)
/* 0F04 */ lwc1   $f4, %lo(bss_4)($at)
/* 0F08 */ lw     $t7, %lo(bss_0)($t7)
/* 0F0C */ addiu  $t6, $sp, 0x34
/* 0F10 */ sw     $t6, 0x10($sp)
/* 0F14 */ swc1   $f4, 0x30($sp)
/* 0F18 */ lwc1   $f6, 0x8C($t7)
/* 0F1C */ lw     $t8, 0x0($t8)
/* 0F20 */ or     $a0, $s0, $zero
/* 0F24 */ swc1   $f6, 0x14($sp)
/* 0F28 */ lw     $t9, 0x0($t8)
/* 0F2C */ addiu  $a1, $sp, 0x40
/* 0F30 */ addiu  $a2, $sp, 0x3C
/* 0F34 */ lw     $t9, 0x38($t9)  # gDLL_camcontrol[13]
/* 0F38 */ addiu  $a3, $sp, 0x38
/* 0F3C */ jalr   $t9
/* 0F40 */ nop
/* 0F44 */ lwc1   $f0, 0x40($sp)
/* 0F48 */ lwc1   $f2, 0x3C($sp)
/* 0F4C */ lwc1   $f12, 0x38($sp)
/* 0F50 */ mul.s  $f8, $f0, $f0
/* 0F54 */ mtc1   $zero, $f4
/* 0F58 */ lw     $gp, 0x20($sp)
/* 0F5C */ mul.s  $f10, $f2, $f2
/* 0F60 */ add.s  $f16, $f8, $f10
/* 0F64 */ mul.s  $f18, $f12, $f12
/* 0F68 */ add.s  $f14, $f16, $f18
/* 0F6C */ c.lt.s $f4, $f14
/* 0F70 */ nop
/* 0F74 */ bc1fl  .LF9C
/* 0F78 */ lui    $at, 0x40A0
/* 0F7C */ lw     $t9, GOT_sqrtf($gp)
/* 0F80 */ mov.s  $f12, $f14
/* 0F84 */ swc1   $f14, 0x34($sp)
/* 0F88 */ jalr   $t9
/* 0F8C */ nop
/* 0F90 */ lw     $gp, 0x20($sp)
/* 0F94 */ mov.s  $f14, $f0
/* 0F98 */ lui    $at, 0x40A0
.LF9C:
/* 0F9C */ mtc1   $at, $f2
/* 0FA0 */ swc1   $f14, 0x34($sp)
/* 0FA4 */ c.lt.s $f14, $f2
/* 0FA8 */ nop
/* 0FAC */ bc1f   .LFB8
/* 0FB0 */ nop
/* 0FB4 */ swc1   $f2, 0x34($sp)
.LFB8:
/* 0FB8 */ lw     $t0, GOT_bss($gp)
/* 0FBC */ lwc1   $f8, 0x34($sp)
/* 0FC0 */ lw     $t0, %lo(bss_0)($t0)
/* 0FC4 */ lwc1   $f0, 0x4($t0)
/* 0FC8 */ add.s  $f6, $f0, $f0
/* 0FCC */ c.lt.s $f6, $f8
/* 0FD0 */ nop
/* 0FD4 */ bc1f   .L10C4
/* 0FD8 */ nop
/* 0FDC */ lw     $t9, GOT_text($gp)
/* 0FE0 */ or     $a0, $s0, $zero
/* 0FE4 */ lw     $a1, 0x54($sp)
/* 0FE8 */ addiu  $t9, $t9, %lo(camNormalPlaceBehind)
/* 0FEC */ jalr   $t9
/* 0FF0 */ nop
/* 0FF4 */ lw     $gp, 0x20($sp)
/* 0FF8 */ lwc1   $f10, 0xC($s0)
/* 0FFC */ lwc1   $f16, 0x10($s0)
/* 1000 */ lwc1   $f18, 0x14($s0)
/* 1004 */ lw     $t2, GOT_bss($gp)
/* 1008 */ swc1   $f10, 0xA4($s0)
/* 100C */ swc1   $f16, 0xA8($s0)
/* 1010 */ swc1   $f18, 0xAC($s0)
/* 1014 */ lw     $t2, %lo(bss_0)($t2)
/* 1018 */ lw     $t3, GOT_gDLL_camcontrol($gp)
/* 101C */ addiu  $t1, $sp, 0x34
/* 1020 */ sw     $t1, 0x10($sp)
/* 1024 */ lwc1   $f4, 0x8C($t2)
/* 1028 */ lw     $t3, 0x0($t3)
/* 102C */ or     $a0, $s0, $zero
/* 1030 */ swc1   $f4, 0x14($sp)
/* 1034 */ lw     $t4, 0x0($t3)
/* 1038 */ addiu  $a1, $sp, 0x40
/* 103C */ addiu  $a2, $sp, 0x3C
/* 1040 */ lw     $t9, 0x38($t4)  # gDLL_camcontrol[13]
/* 1044 */ addiu  $a3, $sp, 0x38
/* 1048 */ jalr   $t9
/* 104C */ nop
/* 1050 */ lwc1   $f0, 0x40($sp)
/* 1054 */ lwc1   $f2, 0x3C($sp)
/* 1058 */ lwc1   $f12, 0x38($sp)
/* 105C */ mul.s  $f6, $f0, $f0
/* 1060 */ mtc1   $zero, $f18
/* 1064 */ lw     $gp, 0x20($sp)
/* 1068 */ mul.s  $f8, $f2, $f2
/* 106C */ add.s  $f10, $f6, $f8
/* 1070 */ mul.s  $f16, $f12, $f12
/* 1074 */ add.s  $f14, $f10, $f16
/* 1078 */ c.lt.s $f18, $f14
/* 107C */ nop
/* 1080 */ bc1fl  .L10A8
/* 1084 */ lui    $at, 0x40A0
/* 1088 */ lw     $t9, GOT_sqrtf($gp)
/* 108C */ mov.s  $f12, $f14
/* 1090 */ swc1   $f14, 0x34($sp)
/* 1094 */ jalr   $t9
/* 1098 */ nop
/* 109C */ lw     $gp, 0x20($sp)
/* 10A0 */ mov.s  $f14, $f0
/* 10A4 */ lui    $at, 0x40A0
.L10A8:
/* 10A8 */ mtc1   $at, $f0
/* 10AC */ swc1   $f14, 0x34($sp)
/* 10B0 */ c.lt.s $f14, $f0
/* 10B4 */ nop
/* 10B8 */ bc1f   .L10C4
/* 10BC */ nop
/* 10C0 */ swc1   $f0, 0x34($sp)
.L10C4:
/* 10C4 */ lw     $v0, GOT_bss($gp)
/* 10C8 */ lwc1   $f4, 0x34($sp)
/* 10CC */ lwc1   $f6, 0x34($sp)
/* 10D0 */ lw     $v0, %lo(bss_0)($v0)
/* 10D4 */ lwc1   $f8, 0x34($sp)
/* 10D8 */ lwc1   $f0, 0x4($v0)
/* 10DC */ c.lt.s $f0, $f4
/* 10E0 */ nop
/* 10E4 */ bc1fl  .L10F8
/* 10E8 */ lwc1   $f0, 0x0($v0)
/* 10EC */ b      .L1114
/* 10F0 */ mov.s  $f2, $f0
/* 10F4 */ lwc1   $f0, 0x0($v0)
.L10F8:
/* 10F8 */ lwc1   $f2, 0x34($sp)
/* 10FC */ c.lt.s $f6, $f0
/* 1100 */ nop
/* 1104 */ bc1f   .L1114
/* 1108 */ nop
/* 110C */ b      .L1114
/* 1110 */ mov.s  $f2, $f0
.L1114:
/* 1114 */ c.eq.s $f2, $f8
/* 1118 */ nop
/* 111C */ bc1tl  .L11E0
/* 1120 */ lw     $ra, 0x24($sp)
/* 1124 */ lwc1   $f0, 0x10($v0)
/* 1128 */ mtc1   $zero, $f10
/* 112C */ lui    $at, 0x3F80
/* 1130 */ c.eq.s $f10, $f0
/* 1134 */ nop
/* 1138 */ bc1tl  .L11E0
/* 113C */ lw     $ra, 0x24($sp)
/* 1140 */ mtc1   $at, $f12
/* 1144 */ nop
/* 1148 */ c.lt.s $f8, $f12
/* 114C */ nop
/* 1150 */ bc1fl  .L1164
/* 1154 */ lwc1   $f14, 0x30($sp)
/* 1158 */ swc1   $f12, 0x34($sp)
/* 115C */ lwc1   $f0, 0x10($v0)
/* 1160 */ lwc1   $f14, 0x30($sp)
.L1164:
/* 1164 */ lwc1   $f16, 0x34($sp)
/* 1168 */ mul.s  $f14, $f14, $f0
/* 116C */ sub.s  $f2, $f16, $f2
/* 1170 */ c.lt.s $f12, $f14
/* 1174 */ swc1   $f14, 0x30($sp)
/* 1178 */ bc1fl  .L1188
/* 117C */ lwc1   $f18, 0x30($sp)
/* 1180 */ swc1   $f12, 0x30($sp)
/* 1184 */ lwc1   $f18, 0x30($sp)
.L1188:
/* 1188 */ lwc1   $f14, 0x34($sp)
/* 118C */ mtc1   $zero, $f6
/* 1190 */ mul.s  $f2, $f2, $f18
/* 1194 */ lwc1   $f10, 0x40($sp)
/* 1198 */ add.s  $f4, $f14, $f2
/* 119C */ div.s  $f0, $f4, $f14
/* 11A0 */ c.lt.s $f6, $f0
/* 11A4 */ nop
/* 11A8 */ bc1fl  .L11E0
/* 11AC */ lw     $ra, 0x24($sp)
/* 11B0 */ div.s  $f8, $f10, $f0
/* 11B4 */ lw     $t5, 0x54($sp)
/* 11B8 */ lwc1   $f16, 0xC($t5)
/* 11BC */ add.s  $f18, $f8, $f16
/* 11C0 */ swc1   $f18, 0xC($s0)
/* 11C4 */ lwc1   $f4, 0x38($sp)
/* 11C8 */ lw     $t6, 0x54($sp)
/* 11CC */ div.s  $f6, $f4, $f0
/* 11D0 */ lwc1   $f10, 0x14($t6)
/* 11D4 */ add.s  $f8, $f6, $f10
/* 11D8 */ swc1   $f8, 0x14($s0)
/* 11DC */ lw     $ra, 0x24($sp)
.L11E0:
/* 11E0 */ lw     $s0, 0x1C($sp)
/* 11E4 */ addiu  $sp, $sp, 0x50
/* 11E8 */ jr     $ra
/* 11EC */ nop

# Turns up or down to the player.
# export 5
glabel camNormalAimPitch
/* 11F0 */ lui    $gp, 0x0
/* 11F4 */ ori    $gp, $gp, 0x0
/* 11F8 */ nop
/* 11FC */ addiu  $sp, $sp, -0x20
/* 1200 */ sw     $a1, 0x24($sp)
/* 1204 */ mtc1   $a2, $f14
/* 1208 */ or     $a1, $a0, $zero
/* 120C */ sw     $ra, 0x1C($sp)
/* 1210 */ sw     $gp, 0x18($sp)
/* 1214 */ sw     $a0, 0x20($sp)
/* 1218 */ lw     $t6, GOT_bss($gp)
/* 121C */ lwc1   $f4, 0x24($sp)
/* 1220 */ lw     $t9, GOT_arctan2f($gp)
/* 1224 */ lw     $t6, %lo(bss_0)($t6)
/* 1228 */ lwc1   $f10, 0x10($a1)
/* 122C */ lwc1   $f6, 0x8C($t6)
/* 1230 */ sw     $a1, 0x20($sp)
/* 1234 */ add.s  $f8, $f4, $f6
/* 1238 */ jalr   $t9
/* 123C */ sub.s  $f12, $f10, $f8
/* 1240 */ lw     $a1, 0x20($sp)
/* 1244 */ ori    $at, $zero, 0x8001
/* 1248 */ lw     $gp, 0x18($sp)
/* 124C */ lh     $a0, 0x2($a1)
/* 1250 */ andi   $t7, $a0, 0xFFFF
/* 1254 */ subu   $v1, $v0, $t7
/* 1258 */ slt    $at, $v1, $at
/* 125C */ bnez   $at, .L126C
/* 1260 */ lui    $at, 0xFFFF
/* 1264 */ ori    $at, $at, 0x1
/* 1268 */ addu   $v1, $v1, $at
.L126C:
/* 126C */ slti   $at, $v1, -0x8000
/* 1270 */ beqz   $at, .L127C
/* 1274 */ ori    $at, $zero, 0xFFFF
/* 1278 */ addu   $v1, $v1, $at
.L127C:
/* 127C */ mtc1   $v1, $f16
/* 1280 */ lw     $at, GOT_bss($gp)
/* 1284 */ lw     $t0, GOT_bss($gp)
/* 1288 */ cvt.s.w $f18, $f16
/* 128C */ lwc1   $f4, %lo(bss_4)($at)
/* 1290 */ lw     $t0, %lo(bss_0)($t0)
/* 1294 */ lbu    $t1, 0xAE($t0)
/* 1298 */ mul.s  $f6, $f18, $f4
/* 129C */ trunc.w.s $f10, $f6
/* 12A0 */ mfc1   $t9, $f10
/* 12A4 */ nop
/* 12A8 */ div    $zero, $t9, $t1
/* 12AC */ mflo   $t2
/* 12B0 */ addu   $t3, $a0, $t2
/* 12B4 */ sh     $t3, 0x2($a1)
/* 12B8 */ lw     $ra, 0x1C($sp)
/* 12BC */ bnez   $t1, .L12C8
/* 12C0 */ nop
/* 12C4 */ break  7
.L12C8:
/* 12C8 */ addiu  $at, $zero, -0x1
/* 12CC */ bne    $t1, $at, .L12E0
/* 12D0 */ lui    $at, 0x8000
/* 12D4 */ bne    $t9, $at, .L12E0
/* 12D8 */ nop
/* 12DC */ break  6
.L12E0:
/* 12E0 */ jr     $ra
/* 12E4 */ addiu  $sp, $sp, 0x20

# Keeps the height, with slope of the ground, floor and ceiling.
# export 6
glabel camNormalKeepHeight
/* 12E8 */ lui    $gp, 0x0
/* 12EC */ ori    $gp, $gp, 0x0
/* 12F0 */ nop
/* 12F4 */ addiu  $sp, $sp, -0xD8
/* 12F8 */ lw     $t0, GOT_bss($gp)
/* 12FC */ sw     $ra, 0x2C($sp)
/* 1300 */ sw     $gp, 0x28($sp)
/* 1304 */ sw     $a0, 0xD8($sp)
/* 1308 */ sw     $a1, 0xDC($sp)
/* 130C */ sw     $a2, 0xE0($sp)
/* 1310 */ sw     $a3, 0xE4($sp)
/* 1314 */ addiu  $t0, $t0, %lo(bss_0)
/* 1318 */ lw     $at, GOT_bss($gp)
/* 131C */ lw     $t7, 0x0($t0)
/* 1320 */ lw     $t8, GOT_gDLL_camcontrol($gp)
/* 1324 */ lwc1   $f4, %lo(bss_4)($at)
/* 1328 */ addiu  $t6, $sp, 0xC8
/* 132C */ sw     $t6, 0x10($sp)
/* 1330 */ swc1   $f4, 0xB0($sp)
/* 1334 */ lwc1   $f6, 0x8C($t7)
/* 1338 */ lw     $t8, 0x0($t8)
/* 133C */ lw     $a0, 0xD8($sp)
/* 1340 */ swc1   $f6, 0x14($sp)
/* 1344 */ lw     $t9, 0x0($t8)
/* 1348 */ addiu  $a1, $sp, 0xD4
/* 134C */ addiu  $a2, $sp, 0xD0
/* 1350 */ lw     $t9, 0x38($t9)  # gDLL_camcontrol[13]
/* 1354 */ addiu  $a3, $sp, 0xCC
/* 1358 */ jalr   $t9
/* 135C */ nop
/* 1360 */ lwc1   $f0, 0xD4($sp)
/* 1364 */ lwc1   $f14, 0xD0($sp)
/* 1368 */ lwc1   $f2, 0xCC($sp)
/* 136C */ mul.s  $f8, $f0, $f0
/* 1370 */ lw     $gp, 0x28($sp)
/* 1374 */ mul.s  $f10, $f14, $f14
/* 1378 */ lw     $t0, GOT_bss($gp)
/* 137C */ mul.s  $f6, $f2, $f2
/* 1380 */ addiu  $t0, $t0, %lo(bss_0)
/* 1384 */ add.s  $f4, $f8, $f10
/* 1388 */ mtc1   $zero, $f8
/* 138C */ add.s  $f12, $f4, $f6
/* 1390 */ c.lt.s $f8, $f12
/* 1394 */ nop
/* 1398 */ bc1fl  .L13C4
/* 139C */ lui    $at, 0x40A0
/* 13A0 */ lw     $t9, GOT_sqrtf($gp)
/* 13A4 */ swc1   $f12, 0xC8($sp)
/* 13A8 */ jalr   $t9
/* 13AC */ nop
/* 13B0 */ lw     $gp, 0x28($sp)
/* 13B4 */ mov.s  $f12, $f0
/* 13B8 */ lw     $t0, GOT_bss($gp)
/* 13BC */ addiu  $t0, $t0, %lo(bss_0)
/* 13C0 */ lui    $at, 0x40A0
.L13C4:
/* 13C4 */ mtc1   $at, $f0
/* 13C8 */ swc1   $f12, 0xC8($sp)
/* 13CC */ c.lt.s $f12, $f0
/* 13D0 */ nop
/* 13D4 */ bc1fl  .L13E4
/* 13D8 */ lw     $a2, 0xDC($sp)
/* 13DC */ swc1   $f0, 0xC8($sp)
/* 13E0 */ lw     $a2, 0xDC($sp)
.L13E4:
/* 13E4 */ lw     $v1, 0x0($t0)
/* 13E8 */ addiu  $at, $zero, 0x1
/* 13EC */ lwc1   $f10, 0x10($a2)
/* 13F0 */ lwc1   $f4, 0x8C($v1)
/* 13F4 */ lwc1   $f6, 0xC($v1)
/* 13F8 */ add.s  $f0, $f10, $f4
/* 13FC */ add.s  $f8, $f0, $f6
/* 1400 */ swc1   $f8, 0xC4($sp)
/* 1404 */ lwc1   $f10, 0x8($v1)
/* 1408 */ add.s  $f4, $f0, $f10
/* 140C */ swc1   $f4, 0xC0($sp)
/* 1410 */ lh     $t1, 0x44($a2)
/* 1414 */ bne    $t1, $at, .L1518
/* 1418 */ nop
/* 141C */ lw     $t9, GOT_arctan2f($gp)
/* 1420 */ lw     $t2, 0xB8($a2)
/* 1424 */ lwc1   $f12, 0xD4($sp)
/* 1428 */ lwc1   $f14, 0xCC($sp)
/* 142C */ jalr   $t9
/* 1430 */ sw     $t2, 0x40($sp)
/* 1434 */ lw     $gp, 0x28($sp)
/* 1438 */ lui    $at, 0x3F80
/* 143C */ mtc1   $at, $f6
/* 1440 */ lw     $t9, GOT_mtxfFromInverseTransform($gp)
/* 1444 */ mtc1   $zero, $f8
/* 1448 */ mtc1   $zero, $f10
/* 144C */ mtc1   $zero, $f4
/* 1450 */ ori    $t3, $zero, 0x8000
/* 1454 */ subu   $t4, $t3, $v0
/* 1458 */ sh     $t4, 0x44($sp)
/* 145C */ sh     $zero, 0x46($sp)
/* 1460 */ sh     $zero, 0x48($sp)
/* 1464 */ addiu  $a0, $sp, 0x6C
/* 1468 */ addiu  $a1, $sp, 0x44
/* 146C */ swc1   $f6, 0x4C($sp)
/* 1470 */ swc1   $f8, 0x50($sp)
/* 1474 */ swc1   $f10, 0x54($sp)
/* 1478 */ jalr   $t9
/* 147C */ swc1   $f4, 0x58($sp)
/* 1480 */ lw     $v0, 0x40($sp)
/* 1484 */ lw     $gp, 0x28($sp)
/* 1488 */ addiu  $t5, $sp, 0x68
/* 148C */ lw     $a3, 0x1A8($v0)
/* 1490 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 1494 */ lw     $a2, 0x1A4($v0)
/* 1498 */ lw     $a1, 0x1A0($v0)
/* 149C */ addiu  $t6, $sp, 0x64
/* 14A0 */ addiu  $t7, $sp, 0x60
/* 14A4 */ sw     $t7, 0x18($sp)
/* 14A8 */ sw     $t6, 0x14($sp)
/* 14AC */ sw     $t5, 0x10($sp)
/* 14B0 */ addiu  $a0, $sp, 0x6C
/* 14B4 */ jalr   $t9
/* 14B8 */ addiu  $v0, $v0, 0x4
/* 14BC */ lw     $gp, 0x28($sp)
/* 14C0 */ lwc1   $f12, 0x64($sp)
/* 14C4 */ lwc1   $f14, 0x60($sp)
/* 14C8 */ lw     $t9, GOT_arctan2f($gp)
/* 14CC */ jalr   $t9
/* 14D0 */ nop
/* 14D4 */ lw     $gp, 0x28($sp)
/* 14D8 */ negu   $t8, $v0
/* 14DC */ lw     $t0, GOT_bss($gp)
/* 14E0 */ lw     $t2, GOT_D_8008C950($gp)
/* 14E4 */ addiu  $t0, $t0, %lo(bss_0)
/* 14E8 */ lw     $v1, 0x0($t0)
/* 14EC */ lbu    $t2, 0x0($t2)
/* 14F0 */ lw     $a1, 0xA8($v1)
/* 14F4 */ subu   $t9, $t8, $a1
/* 14F8 */ addiu  $t1, $t9, 0x4000
/* 14FC */ multu  $t1, $t2
/* 1500 */ mflo   $t3
/* 1504 */ sra    $t4, $t3, 5
/* 1508 */ addu   $t5, $a1, $t4
/* 150C */ sw     $t5, 0xA8($v1)
/* 1510 */ b      .L1538
/* 1514 */ lw     $a2, 0xDC($sp)
.L1518:
/* 1518 */ lw     $t6, GOT_D_8008C950($gp)
/* 151C */ lw     $a1, 0xA8($v1)
/* 1520 */ lbu    $t6, 0x0($t6)
/* 1524 */ multu  $a1, $t6
/* 1528 */ mflo   $t7
/* 152C */ sra    $t8, $t7, 5
/* 1530 */ subu   $t9, $a1, $t8
/* 1534 */ sw     $t9, 0xA8($v1)
.L1538:
/* 1538 */ lw     $v1, 0x0($t0)
/* 153C */ lw     $a1, 0xA8($v1)
/* 1540 */ bgez   $a1, .L1580
/* 1544 */ nop
/* 1548 */ lw     $t9, GOT_sinCosF_A($gp)
/* 154C */ sll    $a0, $a1, 16
/* 1550 */ sra    $t1, $a0, 16
/* 1554 */ jalr   $t9
/* 1558 */ or     $a0, $t1, $zero
/* 155C */ lw     $gp, 0x28($sp)
/* 1560 */ lw     $a2, 0xDC($sp)
/* 1564 */ lw     $t0, GOT_bss($gp)
/* 1568 */ addiu  $t0, $t0, %lo(bss_0)
/* 156C */ lw     $v1, 0x0($t0)
/* 1570 */ lwc1   $f6, 0x1C($v1)
/* 1574 */ mul.s  $f2, $f0, $f6
/* 1578 */ b      .L15CC
/* 157C */ lwc1   $f10, 0xC0($sp)
.L1580:
/* 1580 */ blezl  $a1, .L15C4
/* 1584 */ mtc1   $zero, $f2
/* 1588 */ lw     $t9, GOT_sinCosF_A($gp)
/* 158C */ sll    $a0, $a1, 16
/* 1590 */ sra    $t2, $a0, 16
/* 1594 */ jalr   $t9
/* 1598 */ or     $a0, $t2, $zero
/* 159C */ lw     $gp, 0x28($sp)
/* 15A0 */ lw     $a2, 0xDC($sp)
/* 15A4 */ lw     $t0, GOT_bss($gp)
/* 15A8 */ addiu  $t0, $t0, %lo(bss_0)
/* 15AC */ lw     $v1, 0x0($t0)
/* 15B0 */ lwc1   $f8, 0x18($v1)
/* 15B4 */ mul.s  $f2, $f0, $f8
/* 15B8 */ b      .L15CC
/* 15BC */ lwc1   $f10, 0xC0($sp)
/* 15C0 */ mtc1   $zero, $f2
.L15C4:
/* 15C4 */ nop
/* 15C8 */ lwc1   $f10, 0xC0($sp)
.L15CC:
/* 15CC */ lwc1   $f6, 0xC4($sp)
/* 15D0 */ lui    $at, 0x41F0
/* 15D4 */ add.s  $f4, $f10, $f2
/* 15D8 */ mtc1   $at, $f14
/* 15DC */ lui    $at, 0x41C8
/* 15E0 */ add.s  $f8, $f6, $f2
/* 15E4 */ swc1   $f4, 0xC0($sp)
/* 15E8 */ mtc1   $at, $f4
/* 15EC */ swc1   $f8, 0xC4($sp)
/* 15F0 */ lwc1   $f10, 0x0($v1)
/* 15F4 */ sub.s  $f16, $f10, $f4
/* 15F8 */ c.lt.s $f16, $f14
/* 15FC */ nop
/* 1600 */ bc1fl  .L1610
/* 1604 */ lh     $t3, 0x44($a2)
/* 1608 */ mov.s  $f16, $f14
/* 160C */ lh     $t3, 0x44($a2)
.L1610:
/* 1610 */ addiu  $at, $zero, 0x1
/* 1614 */ bnel   $t3, $at, .L18FC
/* 1618 */ lw     $v0, 0xD8($sp)
/* 161C */ swc1   $f16, 0xB8($sp)
/* 1620 */ lw     $t4, 0x68($a2)
/* 1624 */ or     $a0, $a2, $zero
/* 1628 */ lw     $t5, 0x0($t4)
/* 162C */ lw     $t9, 0x140($t5)
/* 1630 */ jalr   $t9
/* 1634 */ nop
/* 1638 */ lui    $at, 0x41F0
/* 163C */ mtc1   $at, $f14
/* 1640 */ lw     $gp, 0x28($sp)
/* 1644 */ lwc1   $f16, 0xB8($sp)
/* 1648 */ c.le.s $f0, $f14
/* 164C */ lw     $t0, GOT_bss($gp)
/* 1650 */ bc1f   .L173C
/* 1654 */ addiu  $t0, $t0, %lo(bss_0)
/* 1658 */ lw     $at, GOT_ro($gp)
/* 165C */ lw     $v1, 0x0($t0)
/* 1660 */ lwc1   $f2, %lo(ro_48)($at)
/* 1664 */ lw     $at, GOT_ro($gp)
/* 1668 */ lwc1   $f6, 0x4($v1)
/* 166C */ lwc1   $f10, 0x8($v1)
/* 1670 */ lwc1   $f12, %lo(ro_4C)($at)
/* 1674 */ lui    $at, 0x4120
/* 1678 */ mtc1   $at, $f18
/* 167C */ mul.s  $f8, $f6, $f12
/* 1680 */ sub.s  $f4, $f8, $f10
/* 1684 */ mul.s  $f6, $f4, $f2
/* 1688 */ swc1   $f4, 0xD0($sp)
/* 168C */ c.lt.s $f18, $f6
/* 1690 */ swc1   $f6, 0xD0($sp)
/* 1694 */ bc1fl  .L16A4
/* 1698 */ lwc1   $f8, 0x8($v1)
/* 169C */ swc1   $f18, 0xD0($sp)
/* 16A0 */ lwc1   $f8, 0x8($v1)
.L16A4:
/* 16A4 */ lwc1   $f10, 0xD0($sp)
/* 16A8 */ add.s  $f4, $f8, $f10
/* 16AC */ swc1   $f4, 0x8($v1)
/* 16B0 */ lw     $v1, 0x0($t0)
/* 16B4 */ lwc1   $f0, 0x4($v1)
/* 16B8 */ lwc1   $f6, 0x8($v1)
/* 16BC */ c.lt.s $f0, $f6
/* 16C0 */ nop
/* 16C4 */ bc1f   .L16D8
/* 16C8 */ nop
/* 16CC */ swc1   $f0, 0x8($v1)
/* 16D0 */ lw     $v1, 0x0($t0)
/* 16D4 */ lwc1   $f0, 0x4($v1)
.L16D8:
/* 16D8 */ mul.s  $f8, $f0, $f12
/* 16DC */ lwc1   $f10, 0xC($v1)
/* 16E0 */ sub.s  $f4, $f8, $f10
/* 16E4 */ mul.s  $f6, $f4, $f2
/* 16E8 */ swc1   $f4, 0xD0($sp)
/* 16EC */ c.lt.s $f18, $f6
/* 16F0 */ swc1   $f6, 0xD0($sp)
/* 16F4 */ bc1fl  .L1704
/* 16F8 */ lwc1   $f8, 0xC($v1)
/* 16FC */ swc1   $f18, 0xD0($sp)
/* 1700 */ lwc1   $f8, 0xC($v1)
.L1704:
/* 1704 */ lwc1   $f10, 0xD0($sp)
/* 1708 */ add.s  $f4, $f8, $f10
/* 170C */ swc1   $f4, 0xC($v1)
/* 1710 */ lw     $v1, 0x0($t0)
/* 1714 */ lwc1   $f0, 0x4($v1)
/* 1718 */ lwc1   $f6, 0xC($v1)
/* 171C */ c.lt.s $f0, $f6
/* 1720 */ nop
/* 1724 */ bc1fl  .L18FC
/* 1728 */ lw     $v0, 0xD8($sp)
/* 172C */ swc1   $f0, 0xC($v1)
/* 1730 */ lw     $v1, GOT_bss($gp)
/* 1734 */ b      .L18F8
/* 1738 */ lw     $v1, %lo(bss_0)($v1)
.L173C:
/* 173C */ lw     $v1, 0x0($t0)
/* 1740 */ lw     $at, GOT_ro($gp)
/* 1744 */ lwc1   $f8, 0x98($v1)
/* 1748 */ lwc1   $f10, 0x8($v1)
/* 174C */ lwc1   $f2, %lo(ro_50)($at)
/* 1750 */ lui    $at, 0x4120
/* 1754 */ sub.s  $f4, $f8, $f10
/* 1758 */ mtc1   $at, $f18
/* 175C */ swc1   $f4, 0xD0($sp)
/* 1760 */ lwc1   $f6, 0xD0($sp)
/* 1764 */ mul.s  $f8, $f6, $f2
/* 1768 */ c.lt.s $f18, $f8
/* 176C */ swc1   $f8, 0xD0($sp)
/* 1770 */ bc1fl  .L1780
/* 1774 */ lwc1   $f10, 0x8($v1)
/* 1778 */ swc1   $f18, 0xD0($sp)
/* 177C */ lwc1   $f10, 0x8($v1)
.L1780:
/* 1780 */ lwc1   $f4, 0xD0($sp)
/* 1784 */ add.s  $f6, $f10, $f4
/* 1788 */ swc1   $f6, 0x8($v1)
/* 178C */ lw     $v1, 0x0($t0)
/* 1790 */ lwc1   $f0, 0x98($v1)
/* 1794 */ lwc1   $f8, 0x8($v1)
/* 1798 */ c.lt.s $f8, $f0
/* 179C */ nop
/* 17A0 */ bc1fl  .L17B4
/* 17A4 */ lwc1   $f10, 0x9C($v1)
/* 17A8 */ swc1   $f0, 0x8($v1)
/* 17AC */ lw     $v1, 0x0($t0)
/* 17B0 */ lwc1   $f10, 0x9C($v1)
.L17B4:
/* 17B4 */ lwc1   $f4, 0xC($v1)
/* 17B8 */ sub.s  $f6, $f10, $f4
/* 17BC */ swc1   $f6, 0xD0($sp)
/* 17C0 */ lwc1   $f8, 0xD0($sp)
/* 17C4 */ mul.s  $f10, $f8, $f2
/* 17C8 */ c.lt.s $f18, $f10
/* 17CC */ swc1   $f10, 0xD0($sp)
/* 17D0 */ bc1fl  .L17E0
/* 17D4 */ lwc1   $f4, 0xC($v1)
/* 17D8 */ swc1   $f18, 0xD0($sp)
/* 17DC */ lwc1   $f4, 0xC($v1)
.L17E0:
/* 17E0 */ lwc1   $f6, 0xD0($sp)
/* 17E4 */ add.s  $f8, $f4, $f6
/* 17E8 */ swc1   $f8, 0xC($v1)
/* 17EC */ lw     $v1, 0x0($t0)
/* 17F0 */ lwc1   $f0, 0x9C($v1)
/* 17F4 */ lwc1   $f10, 0xC($v1)
/* 17F8 */ c.lt.s $f10, $f0
/* 17FC */ nop
/* 1800 */ bc1fl  .L1818
/* 1804 */ lwc1   $f12, 0xC8($sp)
/* 1808 */ swc1   $f0, 0xC($v1)
/* 180C */ lw     $v1, GOT_bss($gp)
/* 1810 */ lw     $v1, %lo(bss_0)($v1)
/* 1814 */ lwc1   $f12, 0xC8($sp)
.L1818:
/* 1818 */ lw     $t7, 0xDC($sp)
/* 181C */ c.lt.s $f14, $f12
/* 1820 */ nop
/* 1824 */ bc1fl  .L18D0
/* 1828 */ lwc1   $f8, 0x10($t7)
/* 182C */ c.le.s $f12, $f16
/* 1830 */ swc1   $f12, 0xC8($sp)
/* 1834 */ bc1fl  .L18FC
/* 1838 */ lw     $v0, 0xD8($sp)
/* 183C */ sub.s  $f4, $f12, $f14
/* 1840 */ mtc1   $zero, $f8
/* 1844 */ lui    $at, 0x3F80
/* 1848 */ sub.s  $f6, $f16, $f14
/* 184C */ div.s  $f12, $f4, $f6
/* 1850 */ c.lt.s $f12, $f8
/* 1854 */ nop
/* 1858 */ bc1fl  .L1870
/* 185C */ mtc1   $at, $f10
/* 1860 */ mtc1   $zero, $f12
/* 1864 */ b      .L1894
/* 1868 */ swc1   $f12, 0xC8($sp)
/* 186C */ mtc1   $at, $f10
.L1870:
/* 1870 */ lui    $at, 0x3F80
/* 1874 */ swc1   $f12, 0xC8($sp)
/* 1878 */ c.lt.s $f10, $f12
/* 187C */ nop
/* 1880 */ bc1fl  .L1898
/* 1884 */ lw     $t6, 0xDC($sp)
/* 1888 */ mtc1   $at, $f12
/* 188C */ nop
/* 1890 */ swc1   $f12, 0xC8($sp)
.L1894:
/* 1894 */ lw     $t6, 0xDC($sp)
.L1898:
/* 1898 */ lwc1   $f6, 0x8C($v1)
/* 189C */ lwc1   $f8, 0x8($v1)
/* 18A0 */ lwc1   $f4, 0x10($t6)
/* 18A4 */ lwc1   $f10, 0xC8($sp)
/* 18A8 */ add.s  $f0, $f4, $f6
/* 18AC */ mul.s  $f4, $f8, $f10
/* 18B0 */ add.s  $f6, $f0, $f4
/* 18B4 */ swc1   $f6, 0xC0($sp)
/* 18B8 */ lwc1   $f8, 0xC($v1)
/* 18BC */ mul.s  $f4, $f8, $f10
/* 18C0 */ add.s  $f6, $f0, $f4
/* 18C4 */ b      .L18F8
/* 18C8 */ swc1   $f6, 0xC4($sp)
/* 18CC */ lwc1   $f8, 0x10($t7)
.L18D0:
/* 18D0 */ lwc1   $f10, 0x8C($v1)
/* 18D4 */ lwc1   $f6, 0xC8($sp)
/* 18D8 */ lw     $at, GOT_ro($gp)
/* 18DC */ add.s  $f4, $f8, $f10
/* 18E0 */ lwc1   $f12, %lo(ro_54)($at)
/* 18E4 */ sub.s  $f8, $f14, $f6
/* 18E8 */ mul.s  $f10, $f8, $f12
/* 18EC */ add.s  $f6, $f4, $f10
/* 18F0 */ swc1   $f6, 0xC4($sp)
/* 18F4 */ swc1   $f6, 0xC0($sp)
.L18F8:
/* 18F8 */ lw     $v0, 0xD8($sp)
.L18FC:
/* 18FC */ lwc1   $f8, 0xC0($sp)
/* 1900 */ lui    $at, 0x4120
/* 1904 */ lwc1   $f0, 0x10($v0)
/* 1908 */ mtc1   $at, $f18
/* 190C */ lwc1   $f10, 0xC4($sp)
/* 1910 */ c.lt.s $f0, $f8
/* 1914 */ nop
/* 1918 */ bc1fl  .L1930
/* 191C */ c.lt.s $f10, $f0
/* 1920 */ sub.s  $f4, $f8, $f0
/* 1924 */ b      .L1954
/* 1928 */ swc1   $f4, 0xD0($sp)
/* 192C */ c.lt.s $f10, $f0
.L1930:
/* 1930 */ nop
/* 1934 */ bc1fl  .L194C
/* 1938 */ mtc1   $zero, $f8
/* 193C */ sub.s  $f6, $f10, $f0
/* 1940 */ b      .L1954
/* 1944 */ swc1   $f6, 0xD0($sp)
/* 1948 */ mtc1   $zero, $f8
.L194C:
/* 194C */ nop
/* 1950 */ swc1   $f8, 0xD0($sp)
.L1954:
/* 1954 */ lwc1   $f2, 0xB0($sp)
/* 1958 */ lwc1   $f4, 0x14($v1)
/* 195C */ lui    $at, 0x3F80
/* 1960 */ mtc1   $at, $f0
/* 1964 */ mul.s  $f2, $f2, $f4
/* 1968 */ c.lt.s $f0, $f2
/* 196C */ swc1   $f2, 0xB0($sp)
/* 1970 */ bc1fl  .L1980
/* 1974 */ lwc1   $f10, 0xD0($sp)
/* 1978 */ swc1   $f0, 0xB0($sp)
/* 197C */ lwc1   $f10, 0xD0($sp)
.L1980:
/* 1980 */ lwc1   $f6, 0xB0($sp)
/* 1984 */ mul.s  $f8, $f10, $f6
/* 1988 */ swc1   $f8, 0xD0($sp)
/* 198C */ lwc1   $f4, 0x10($v0)
/* 1990 */ add.s  $f10, $f4, $f8
/* 1994 */ swc1   $f10, 0x10($v0)
/* 1998 */ lwc1   $f6, 0xE0($sp)
/* 199C */ lwc1   $f0, 0x10($v0)
/* 19A0 */ add.s  $f2, $f6, $f18
/* 19A4 */ c.lt.s $f0, $f2
/* 19A8 */ nop
/* 19AC */ bc1fl  .L19C0
/* 19B0 */ lwc1   $f4, 0xE4($sp)
/* 19B4 */ swc1   $f2, 0x10($v0)
/* 19B8 */ lwc1   $f0, 0x10($v0)
/* 19BC */ lwc1   $f4, 0xE4($sp)
.L19C0:
/* 19C0 */ sub.s  $f2, $f4, $f18
/* 19C4 */ c.lt.s $f2, $f0
/* 19C8 */ nop
/* 19CC */ bc1fl  .L19DC
/* 19D0 */ lw     $ra, 0x2C($sp)
/* 19D4 */ swc1   $f2, 0x10($v0)
/* 19D8 */ lw     $ra, 0x2C($sp)
.L19DC:
/* 19DC */ addiu  $sp, $sp, 0xD8
/* 19E0 */ jr     $ra
/* 19E4 */ nop

# Returns distances, heights and height of the target.
# export 7
glabel camNormalGetValues
/* 19E8 */ lui    $gp, 0x0
/* 19EC */ ori    $gp, $gp, 0x0
/* 19F0 */ nop
/* 19F4 */ lw     $v1, GOT_bss($gp)
/* 19F8 */ addiu  $v1, $v1, %lo(bss_0)
/* 19FC */ lw     $t6, 0x0($v1)
/* 1A00 */ lwc1   $f4, 0x0($t6)
/* 1A04 */ swc1   $f4, 0x0($a0)
/* 1A08 */ lw     $t7, 0x0($v1)
/* 1A0C */ lwc1   $f6, 0x4($t7)
/* 1A10 */ beqz   $a2, .L1A24
/* 1A14 */ swc1   $f6, 0x0($a1)
/* 1A18 */ lw     $t8, 0x0($v1)
/* 1A1C */ lwc1   $f8, 0x8($t8)
/* 1A20 */ swc1   $f8, 0x0($a2)
.L1A24:
/* 1A24 */ beql   $a3, $zero, .L1A3C
/* 1A28 */ lw     $v0, 0x10($sp)
/* 1A2C */ lw     $t9, 0x0($v1)
/* 1A30 */ lwc1   $f10, 0xC($t9)
/* 1A34 */ swc1   $f10, 0x0($a3)
/* 1A38 */ lw     $v0, 0x10($sp)
.L1A3C:
/* 1A3C */ beqz   $v0, .L1A50
/* 1A40 */ nop
/* 1A44 */ lw     $t0, 0x0($v1)
/* 1A48 */ lwc1   $f16, 0x8C($t0)
/* 1A4C */ swc1   $f16, 0x0($v0)
.L1A50:
/* 1A50 */ jr     $ra
/* 1A54 */ nop

# Tests the camera against the track; gives floor and ceiling.
# export 8
glabel camNormalCollide
/* 1A58 */ lui    $gp, 0x0
/* 1A5C */ ori    $gp, $gp, 0x0
/* 1A60 */ nop
/* 1A64 */ addiu  $sp, $sp, -0x98
/* 1A68 */ sw     $s1, 0x3C($sp)
/* 1A6C */ sw     $s0, 0x38($sp)
/* 1A70 */ or     $s0, $a0, $zero
/* 1A74 */ or     $s1, $a3, $zero
/* 1A78 */ sw     $ra, 0x44($sp)
/* 1A7C */ sw     $gp, 0x40($sp)
/* 1A80 */ sdc1   $f22, 0x30($sp)
/* 1A84 */ sdc1   $f20, 0x28($sp)
/* 1A88 */ sw     $a1, 0x9C($sp)
/* 1A8C */ sw     $a2, 0xA0($sp)
/* 1A90 */ lw     $t7, 0x9C($sp)
/* 1A94 */ lw     $t6, 0xA0($s0)
/* 1A98 */ lui    $at, 0x4090
/* 1A9C */ andi   $t8, $t7, 0x1
/* 1AA0 */ beqz   $t8, .L1B30
/* 1AA4 */ sw     $t6, 0x64($sp)
/* 1AA8 */ mtc1   $at, $f4
/* 1AAC */ addiu  $t9, $zero, -0x1
/* 1AB0 */ sb     $t9, 0x84($s0)
/* 1AB4 */ swc1   $f4, 0x74($s0)
/* 1AB8 */ lw     $t0, 0xA0($sp)
/* 1ABC */ addiu  $a1, $s0, 0xA4
/* 1AC0 */ addiu  $a2, $s0, 0xC
/* 1AC4 */ sb     $t0, 0x88($s0)
/* 1AC8 */ lw     $t9, GOT_geomBoxOfSpheres($gp)
/* 1ACC */ addiu  $t1, $zero, 0x1
/* 1AD0 */ sw     $t1, 0x10($sp)
/* 1AD4 */ sw     $a2, 0x58($sp)
/* 1AD8 */ sw     $a1, 0x5C($sp)
/* 1ADC */ addiu  $a0, $sp, 0x68
/* 1AE0 */ jalr   $t9
/* 1AE4 */ addiu  $a3, $s0, 0x74
/* 1AE8 */ lw     $gp, 0x40($sp)
/* 1AEC */ lw     $a0, 0x64($sp)
/* 1AF0 */ addiu  $a1, $sp, 0x68
/* 1AF4 */ lw     $t9, GOT_hitTrackCollect($gp)
/* 1AF8 */ addiu  $a2, $zero, 0x1
/* 1AFC */ jalr   $t9
/* 1B00 */ nop
/* 1B04 */ lw     $gp, 0x40($sp)
/* 1B08 */ addiu  $t2, $s0, 0x34
/* 1B0C */ sw     $t2, 0x10($sp)
/* 1B10 */ lw     $t9, GOT_hitTrackMoveSpheres($gp)
/* 1B14 */ lw     $a0, 0x64($sp)
/* 1B18 */ lw     $a1, 0x5C($sp)
/* 1B1C */ lw     $a2, 0x58($sp)
/* 1B20 */ addiu  $a3, $zero, 0x1
/* 1B24 */ jalr   $t9
/* 1B28 */ sw     $zero, 0x14($sp)
/* 1B2C */ lw     $gp, 0x40($sp)
.L1B30:
/* 1B30 */ lw     $t3, 0x9C($sp)
/* 1B34 */ lw     $a0, 0x64($sp)
/* 1B38 */ addiu  $t5, $sp, 0x80
/* 1B3C */ andi   $t4, $t3, 0x2
/* 1B40 */ beql   $t4, $zero, .L1DD4
/* 1B44 */ lw     $ra, 0x44($sp)
/* 1B48 */ lw     $t9, GOT_hitTrackGetHeights($gp)
/* 1B4C */ lw     $a1, 0xC($s0)
/* 1B50 */ lw     $a2, 0x10($s0)
/* 1B54 */ lw     $a3, 0x14($s0)
/* 1B58 */ sw     $zero, 0x18($sp)
/* 1B5C */ sw     $zero, 0x14($sp)
/* 1B60 */ jalr   $t9
/* 1B64 */ sw     $t5, 0x10($sp)
/* 1B68 */ lw     $gp, 0x40($sp)
/* 1B6C */ lw     $a2, 0xA8($sp)
/* 1B70 */ or     $a3, $v0, $zero
/* 1B74 */ lw     $at, GOT_ro($gp)
/* 1B78 */ or     $v1, $zero, $zero
/* 1B7C */ or     $a1, $zero, $zero
/* 1B80 */ lwc1   $f6, %lo(ro_58)($at)
/* 1B84 */ lw     $at, GOT_ro($gp)
/* 1B88 */ swc1   $f6, 0x0($s1)
/* 1B8C */ lwc1   $f8, %lo(ro_5C)($at)
/* 1B90 */ lw     $at, GOT_ro($gp)
/* 1B94 */ swc1   $f8, 0x0($a2)
/* 1B98 */ lwc1   $f18, %lo(ro_60)($at)
/* 1B9C */ lw     $at, GOT_ro($gp)
/* 1BA0 */ blez   $v0, .L1C40
/* 1BA4 */ lwc1   $f16, %lo(ro_64)($at)
/* 1BA8 */ lui    $at, 0x4120
/* 1BAC */ mtc1   $at, $f20
/* 1BB0 */ mtc1   $zero, $f22
/* 1BB4 */ sll    $a0, $a3, 2
/* 1BB8 */ lw     $t6, 0x80($sp)
.L1BBC:
/* 1BBC */ lw     $at, GOT_ro($gp)
/* 1BC0 */ addu   $t7, $t6, $a1
/* 1BC4 */ lw     $v1, 0x0($t7)
/* 1BC8 */ lwc1   $f4, %lo(ro_68)($at)
/* 1BCC */ addiu  $a1, $a1, 0x4
/* 1BD0 */ lwc1   $f10, 0x8($v1)
/* 1BD4 */ slt    $at, $a1, $a0
/* 1BD8 */ c.lt.s $f10, $f4
/* 1BDC */ nop
/* 1BE0 */ bc1f   .L1C34
/* 1BE4 */ nop
/* 1BE8 */ lwc1   $f2, 0x10($s0)
/* 1BEC */ lwc1   $f14, 0x0($v1)
/* 1BF0 */ sub.s  $f6, $f2, $f20
/* 1BF4 */ c.lt.s $f6, $f14
/* 1BF8 */ nop
/* 1BFC */ bc1f   .L1C34
/* 1C00 */ nop
/* 1C04 */ sub.s  $f12, $f2, $f14
/* 1C08 */ c.lt.s $f12, $f22
/* 1C0C */ mov.s  $f0, $f12
/* 1C10 */ bc1fl  .L1C20
/* 1C14 */ c.lt.s $f0, $f16
/* 1C18 */ neg.s  $f0, $f12
/* 1C1C */ c.lt.s $f0, $f16
.L1C20:
/* 1C20 */ nop
/* 1C24 */ bc1f   .L1C34
/* 1C28 */ nop
/* 1C2C */ swc1   $f14, 0x0($a2)
/* 1C30 */ mov.s  $f16, $f0
.L1C34:
/* 1C34 */ bnel   $at, $zero, .L1BBC
/* 1C38 */ lw     $t6, 0x80($sp)
/* 1C3C */ or     $v1, $zero, $zero
.L1C40:
/* 1C40 */ lui    $at, 0x4120
/* 1C44 */ mtc1   $at, $f20
/* 1C48 */ mtc1   $zero, $f22
/* 1C4C */ blez   $v0, .L1DD0
/* 1C50 */ andi   $a0, $v0, 0x1
/* 1C54 */ beqz   $a0, .L1CDC
/* 1C58 */ lw     $t8, 0x80($sp)
/* 1C5C */ lw     $at, GOT_ro($gp)
/* 1C60 */ lw     $v1, 0x0($t8)
/* 1C64 */ lwc1   $f16, %lo(ro_6C)($at)
/* 1C68 */ lwc1   $f8, 0x8($v1)
/* 1C6C */ c.lt.s $f16, $f8
/* 1C70 */ nop
/* 1C74 */ bc1fl  .L1CD4
/* 1C78 */ addiu  $v1, $zero, 0x1
/* 1C7C */ lwc1   $f2, 0x10($s0)
/* 1C80 */ lwc1   $f12, 0x0($v1)
/* 1C84 */ add.s  $f10, $f2, $f20
/* 1C88 */ c.lt.s $f12, $f10
/* 1C8C */ nop
/* 1C90 */ bc1fl  .L1CD4
/* 1C94 */ addiu  $v1, $zero, 0x1
/* 1C98 */ sub.s  $f14, $f2, $f12
/* 1C9C */ c.lt.s $f14, $f22
/* 1CA0 */ mov.s  $f0, $f14
/* 1CA4 */ bc1f   .L1CB0
/* 1CA8 */ nop
/* 1CAC */ neg.s  $f0, $f14
.L1CB0:
/* 1CB0 */ lw     $at, GOT_ro($gp)
/* 1CB4 */ lwc1   $f4, %lo(ro_70)($at)
/* 1CB8 */ c.lt.s $f0, $f4
/* 1CBC */ nop
/* 1CC0 */ bc1fl  .L1CD4
/* 1CC4 */ addiu  $v1, $zero, 0x1
/* 1CC8 */ swc1   $f12, 0x0($s1)
/* 1CCC */ mov.s  $f18, $f0
/* 1CD0 */ addiu  $v1, $zero, 0x1
.L1CD4:
/* 1CD4 */ beql   $v1, $v0, .L1DD4
/* 1CD8 */ lw     $ra, 0x44($sp)
.L1CDC:
/* 1CDC */ lw     $at, GOT_ro($gp)
/* 1CE0 */ sll    $a1, $v1, 2
/* 1CE4 */ sll    $a2, $a3, 2
/* 1CE8 */ lwc1   $f16, %lo(ro_74)($at)
/* 1CEC */ lw     $t9, 0x80($sp)
.L1CF0:
/* 1CF0 */ addu   $a0, $t9, $a1
/* 1CF4 */ lw     $v1, 0x0($a0)
/* 1CF8 */ lwc1   $f6, 0x8($v1)
/* 1CFC */ c.lt.s $f16, $f6
/* 1D00 */ nop
/* 1D04 */ bc1fl  .L1D64
/* 1D08 */ lw     $v0, 0x4($a0)
/* 1D0C */ lwc1   $f2, 0x10($s0)
/* 1D10 */ lwc1   $f14, 0x0($v1)
/* 1D14 */ add.s  $f8, $f2, $f20
/* 1D18 */ c.lt.s $f14, $f8
/* 1D1C */ nop
/* 1D20 */ bc1fl  .L1D64
/* 1D24 */ lw     $v0, 0x4($a0)
/* 1D28 */ sub.s  $f12, $f2, $f14
/* 1D2C */ c.lt.s $f12, $f22
/* 1D30 */ mov.s  $f0, $f12
/* 1D34 */ bc1fl  .L1D44
/* 1D38 */ c.lt.s $f0, $f18
/* 1D3C */ neg.s  $f0, $f12
/* 1D40 */ c.lt.s $f0, $f18
.L1D44:
/* 1D44 */ nop
/* 1D48 */ bc1fl  .L1D64
/* 1D4C */ lw     $v0, 0x4($a0)
/* 1D50 */ swc1   $f14, 0x0($s1)
/* 1D54 */ lw     $t0, 0x80($sp)
/* 1D58 */ mov.s  $f18, $f0
/* 1D5C */ addu   $a0, $t0, $a1
/* 1D60 */ lw     $v0, 0x4($a0)
.L1D64:
/* 1D64 */ addiu  $a1, $a1, 0x8
/* 1D68 */ lwc1   $f10, 0x8($v0)
/* 1D6C */ c.lt.s $f16, $f10
/* 1D70 */ nop
/* 1D74 */ bc1f   .L1DC8
/* 1D78 */ nop
/* 1D7C */ lwc1   $f2, 0x10($s0)
/* 1D80 */ lwc1   $f12, 0x0($v0)
/* 1D84 */ add.s  $f4, $f2, $f20
/* 1D88 */ c.lt.s $f12, $f4
/* 1D8C */ nop
/* 1D90 */ bc1f   .L1DC8
/* 1D94 */ nop
/* 1D98 */ sub.s  $f0, $f2, $f12
/* 1D9C */ c.lt.s $f0, $f22
/* 1DA0 */ nop
/* 1DA4 */ bc1fl  .L1DB4
/* 1DA8 */ c.lt.s $f0, $f18
/* 1DAC */ neg.s  $f0, $f0
/* 1DB0 */ c.lt.s $f0, $f18
.L1DB4:
/* 1DB4 */ nop
/* 1DB8 */ bc1f   .L1DC8
/* 1DBC */ nop
/* 1DC0 */ swc1   $f12, 0x0($s1)
/* 1DC4 */ mov.s  $f18, $f0
.L1DC8:
/* 1DC8 */ bnel   $a1, $a2, .L1CF0
/* 1DCC */ lw     $t9, 0x80($sp)
.L1DD0:
/* 1DD0 */ lw     $ra, 0x44($sp)
.L1DD4:
/* 1DD4 */ ldc1   $f20, 0x28($sp)
/* 1DD8 */ ldc1   $f22, 0x30($sp)
/* 1DDC */ lw     $s0, 0x38($sp)
/* 1DE0 */ lw     $s1, 0x3C($sp)
/* 1DE4 */ jr     $ra
/* 1DE8 */ addiu  $sp, $sp, 0x98

# Per frame: step of the change to other values.
glabel camNormalBlendValues
/* 1DEC */ lui    $gp, 0x0
/* 1DF0 */ ori    $gp, $gp, 0x0
/* 1DF4 */ nop
/* 1DF8 */ lw     $v1, GOT_bss($gp)
/* 1DFC */ addiu  $sp, $sp, -0x40
/* 1E00 */ sw     $ra, 0x1C($sp)
/* 1E04 */ sw     $gp, 0x18($sp)
/* 1E08 */ sw     $a0, 0x40($sp)
/* 1E0C */ addiu  $v1, $v1, %lo(bss_0)
/* 1E10 */ lw     $v0, 0x0($v1)
/* 1E14 */ lh     $a3, 0x82($v0)
/* 1E18 */ beql   $a3, $zero, .L1FF0
/* 1E1C */ lw     $ra, 0x1C($sp)
/* 1E20 */ lw     $t6, GOT_D_8008C950($gp)
/* 1E24 */ lbu    $t6, 0x0($t6)
/* 1E28 */ subu   $t7, $a3, $t6
/* 1E2C */ sh     $t7, 0x82($v0)
/* 1E30 */ lw     $v0, 0x0($v1)
/* 1E34 */ lh     $a3, 0x82($v0)
/* 1E38 */ bgezl  $a3, .L1E50
/* 1E3C */ lh     $t0, 0x84($v0)
/* 1E40 */ sh     $zero, 0x82($v0)
/* 1E44 */ lw     $v0, 0x0($v1)
/* 1E48 */ lh     $a3, 0x82($v0)
/* 1E4C */ lh     $t0, 0x84($v0)
.L1E50:
/* 1E50 */ mtc1   $zero, $f2
/* 1E54 */ lw     $t9, GOT_curveEvalHermite($gp)
/* 1E58 */ subu   $t8, $t0, $a3
/* 1E5C */ mtc1   $t8, $f4
/* 1E60 */ mtc1   $t0, $f8
/* 1E64 */ lui    $at, 0x3F80
/* 1E68 */ cvt.s.w $f6, $f4
/* 1E6C */ mtc1   $at, $f4
/* 1E70 */ addiu  $a0, $sp, 0x30
/* 1E74 */ or     $a2, $zero, $zero
/* 1E78 */ swc1   $f2, 0x30($sp)
/* 1E7C */ cvt.s.w $f10, $f8
/* 1E80 */ swc1   $f2, 0x38($sp)
/* 1E84 */ swc1   $f2, 0x3C($sp)
/* 1E88 */ swc1   $f4, 0x34($sp)
/* 1E8C */ div.s  $f0, $f6, $f10
/* 1E90 */ mfc1   $a1, $f0
/* 1E94 */ jalr   $t9
/* 1E98 */ nop
/* 1E9C */ lw     $gp, 0x18($sp)
/* 1EA0 */ lw     $v1, GOT_bss($gp)
/* 1EA4 */ addiu  $v1, $v1, %lo(bss_0)
/* 1EA8 */ lw     $v0, 0x0($v1)
/* 1EAC */ lwc1   $f2, 0x90($v0)
/* 1EB0 */ lwc1   $f8, 0x94($v0)
/* 1EB4 */ sub.s  $f6, $f8, $f2
/* 1EB8 */ mul.s  $f10, $f6, $f0
/* 1EBC */ add.s  $f4, $f2, $f10
/* 1EC0 */ swc1   $f4, 0x8C($v0)
/* 1EC4 */ lw     $v0, 0x0($v1)
/* 1EC8 */ lwc1   $f12, 0x2C($v0)
/* 1ECC */ lwc1   $f8, 0x30($v0)
/* 1ED0 */ sub.s  $f6, $f8, $f12
/* 1ED4 */ mul.s  $f10, $f6, $f0
/* 1ED8 */ add.s  $f4, $f12, $f10
/* 1EDC */ swc1   $f4, 0x0($v0)
/* 1EE0 */ lw     $v0, 0x0($v1)
/* 1EE4 */ lwc1   $f14, 0x34($v0)
/* 1EE8 */ lwc1   $f8, 0x38($v0)
/* 1EEC */ sub.s  $f6, $f8, $f14
/* 1EF0 */ mul.s  $f10, $f6, $f0
/* 1EF4 */ add.s  $f4, $f14, $f10
/* 1EF8 */ swc1   $f4, 0x4($v0)
/* 1EFC */ lw     $v0, 0x0($v1)
/* 1F00 */ lwc1   $f16, 0x3C($v0)
/* 1F04 */ lwc1   $f8, 0x40($v0)
/* 1F08 */ sub.s  $f6, $f8, $f16
/* 1F0C */ mul.s  $f10, $f6, $f0
/* 1F10 */ add.s  $f4, $f16, $f10
/* 1F14 */ swc1   $f4, 0x8($v0)
/* 1F18 */ lw     $v0, 0x0($v1)
/* 1F1C */ lwc1   $f18, 0x44($v0)
/* 1F20 */ lwc1   $f8, 0x48($v0)
/* 1F24 */ sub.s  $f6, $f8, $f18
/* 1F28 */ mul.s  $f10, $f6, $f0
/* 1F2C */ add.s  $f4, $f18, $f10
/* 1F30 */ swc1   $f4, 0xC($v0)
/* 1F34 */ lw     $v0, 0x0($v1)
/* 1F38 */ lwc1   $f8, 0x4C($v0)
/* 1F3C */ swc1   $f8, 0x24($sp)
/* 1F40 */ lwc1   $f10, 0x24($sp)
/* 1F44 */ lwc1   $f6, 0x50($v0)
/* 1F48 */ sub.s  $f4, $f6, $f10
/* 1F4C */ mul.s  $f8, $f4, $f0
/* 1F50 */ add.s  $f6, $f10, $f8
/* 1F54 */ swc1   $f6, 0x10($v0)
/* 1F58 */ lw     $v0, 0x0($v1)
/* 1F5C */ lwc1   $f4, 0x54($v0)
/* 1F60 */ swc1   $f4, 0x24($sp)
/* 1F64 */ lwc1   $f8, 0x24($sp)
/* 1F68 */ lwc1   $f10, 0x58($v0)
/* 1F6C */ sub.s  $f6, $f10, $f8
/* 1F70 */ mul.s  $f4, $f6, $f0
/* 1F74 */ add.s  $f10, $f8, $f4
/* 1F78 */ swc1   $f10, 0x14($v0)
/* 1F7C */ lw     $v0, 0x0($v1)
/* 1F80 */ lwc1   $f6, 0x5C($v0)
/* 1F84 */ swc1   $f6, 0x24($sp)
/* 1F88 */ lwc1   $f4, 0x24($sp)
/* 1F8C */ lwc1   $f8, 0x60($v0)
/* 1F90 */ sub.s  $f10, $f8, $f4
/* 1F94 */ mul.s  $f6, $f10, $f0
/* 1F98 */ add.s  $f8, $f4, $f6
/* 1F9C */ swc1   $f8, 0x18($v0)
/* 1FA0 */ lw     $v0, 0x0($v1)
/* 1FA4 */ lwc1   $f10, 0x64($v0)
/* 1FA8 */ swc1   $f10, 0x24($sp)
/* 1FAC */ lwc1   $f6, 0x24($sp)
/* 1FB0 */ lwc1   $f4, 0x68($v0)
/* 1FB4 */ sub.s  $f8, $f4, $f6
/* 1FB8 */ mul.s  $f10, $f8, $f0
/* 1FBC */ add.s  $f4, $f6, $f10
/* 1FC0 */ swc1   $f4, 0x1C($v0)
/* 1FC4 */ lw     $v0, 0x0($v1)
/* 1FC8 */ lw     $t9, 0x40($sp)
/* 1FCC */ lwc1   $f8, 0x6C($v0)
/* 1FD0 */ swc1   $f8, 0x24($sp)
/* 1FD4 */ lwc1   $f10, 0x24($sp)
/* 1FD8 */ lwc1   $f6, 0x70($v0)
/* 1FDC */ sub.s  $f4, $f6, $f10
/* 1FE0 */ mul.s  $f8, $f4, $f0
/* 1FE4 */ add.s  $f6, $f10, $f8
/* 1FE8 */ swc1   $f6, 0xB0($t9)
/* 1FEC */ lw     $ra, 0x1C($sp)
.L1FF0:
/* 1FF0 */ addiu  $sp, $sp, 0x40
/* 1FF4 */ jr     $ra
/* 1FF8 */ nop

# Goes round or above when something hides the player.
glabel camNormalAvoidWalls
/* 1FFC */ lui    $gp, 0x0
/* 2000 */ ori    $gp, $gp, 0x0
/* 2004 */ nop
/* 2008 */ addiu  $sp, $sp, -0x68
/* 200C */ sw     $ra, 0x24($sp)
/* 2010 */ sw     $gp, 0x20($sp)
/* 2014 */ sw     $a0, 0x68($sp)
/* 2018 */ sw     $a1, 0x6C($sp)
/* 201C */ lw     $t7, GOT_bss($gp)
/* 2020 */ lw     $t8, GOT_gDLL_camcontrol($gp)
/* 2024 */ addiu  $t6, $sp, 0x3C
/* 2028 */ lw     $t7, %lo(bss_0)($t7)
/* 202C */ sw     $t6, 0x10($sp)
/* 2030 */ lw     $t8, 0x0($t8)
/* 2034 */ lwc1   $f4, 0x8C($t7)
/* 2038 */ lw     $a0, 0x68($sp)
/* 203C */ addiu  $a1, $sp, 0x48
/* 2040 */ swc1   $f4, 0x14($sp)
/* 2044 */ lw     $t9, 0x0($t8)
/* 2048 */ addiu  $a2, $sp, 0x44
/* 204C */ addiu  $a3, $sp, 0x40
/* 2050 */ lw     $t9, 0x38($t9)  # gDLL_camcontrol[13]
/* 2054 */ jalr   $t9
/* 2058 */ nop
/* 205C */ lw     $gp, 0x20($sp)
/* 2060 */ lw     $a0, 0x68($sp)
/* 2064 */ addiu  $a1, $sp, 0x5C
/* 2068 */ lw     $t9, GOT_voxWorldToCell($gp)
/* 206C */ addiu  $a0, $a0, 0xC
/* 2070 */ jalr   $t9
/* 2074 */ nop
/* 2078 */ lw     $gp, 0x20($sp)
/* 207C */ lw     $a0, 0x6C($sp)
/* 2080 */ addiu  $a1, $sp, 0x54
/* 2084 */ lw     $t9, GOT_voxWorldToCell($gp)
/* 2088 */ addiu  $a0, $a0, 0xC
/* 208C */ jalr   $t9
/* 2090 */ nop
/* 2094 */ lw     $gp, 0x20($sp)
/* 2098 */ lh     $t1, 0x56($sp)
/* 209C */ addiu  $a0, $sp, 0x5C
/* 20A0 */ lw     $t9, GOT_voxLineOfSight($gp)
/* 20A4 */ addiu  $t2, $t1, 0x2
/* 20A8 */ sh     $t2, 0x56($sp)
/* 20AC */ addiu  $a1, $sp, 0x54
/* 20B0 */ addiu  $a2, $sp, 0x4C
/* 20B4 */ addiu  $a3, $sp, 0x63
/* 20B8 */ jalr   $t9
/* 20BC */ sw     $zero, 0x10($sp)
/* 20C0 */ lw     $gp, 0x20($sp)
/* 20C4 */ sltiu  $v1, $v0, 0x1
/* 20C8 */ addiu  $a1, $sp, 0x5C
/* 20CC */ lw     $t0, GOT_bss($gp)
/* 20D0 */ lw     $at, GOT_ro($gp)
/* 20D4 */ addiu  $t0, $t0, %lo(bss_0)
/* 20D8 */ lw     $t3, 0x0($t0)
/* 20DC */ sb     $v1, 0xAC($t3)
/* 20E0 */ lw     $t4, 0x0($t0)
/* 20E4 */ lwc1   $f0, %lo(ro_78)($at)
/* 20E8 */ swc1   $f0, 0x24($t4)
/* 20EC */ lw     $t5, 0x0($t0)
/* 20F0 */ swc1   $f0, 0x20($t5)
/* 20F4 */ lw     $v0, 0x0($t0)
/* 20F8 */ lw     $a0, 0x68($sp)
/* 20FC */ lbu    $t6, 0xAC($v0)
/* 2100 */ beqz   $t6, .L21BC
/* 2104 */ nop
/* 2108 */ lbu    $t7, 0xAD($v0)
/* 210C */ lbu    $t8, 0x63($sp)
/* 2110 */ beqz   $t7, .L21BC
/* 2114 */ andi   $t9, $t8, 0x1
/* 2118 */ beqz   $t9, .L2170
/* 211C */ lw     $a0, 0x68($sp)
/* 2120 */ lw     $t9, GOT_text($gp)
/* 2124 */ lw     $t1, 0x6C($sp)
/* 2128 */ lw     $a0, 0x68($sp)
/* 212C */ addiu  $t9, $t9, %lo(camNormalReturnZero)
/* 2130 */ addiu  $a1, $sp, 0x5C
/* 2134 */ addiu  $a2, $sp, 0x54
/* 2138 */ jalr   $t9
/* 213C */ lw     $a3, 0x10($t1)
/* 2140 */ bnez   $v0, .L21E8
/* 2144 */ lw     $gp, 0x20($sp)
/* 2148 */ lw     $t9, GOT_text($gp)
/* 214C */ lw     $t2, 0x6C($sp)
/* 2150 */ lw     $a0, 0x68($sp)
/* 2154 */ addiu  $t9, $t9, %lo(camNormalTurnAside)
/* 2158 */ addiu  $a1, $sp, 0x5C
/* 215C */ addiu  $a2, $sp, 0x54
/* 2160 */ jalr   $t9
/* 2164 */ lh     $a3, 0x0($t2)
/* 2168 */ b      .L21E8
/* 216C */ lw     $gp, 0x20($sp)
.L2170:
/* 2170 */ lw     $t9, GOT_text($gp)
/* 2174 */ lw     $t3, 0x6C($sp)
/* 2178 */ addiu  $a1, $sp, 0x5C
/* 217C */ addiu  $t9, $t9, %lo(camNormalTurnAside)
/* 2180 */ addiu  $a2, $sp, 0x54
/* 2184 */ jalr   $t9
/* 2188 */ lh     $a3, 0x0($t3)
/* 218C */ bnez   $v0, .L21E8
/* 2190 */ lw     $gp, 0x20($sp)
/* 2194 */ lw     $t9, GOT_text($gp)
/* 2198 */ lw     $t4, 0x6C($sp)
/* 219C */ lw     $a0, 0x68($sp)
/* 21A0 */ addiu  $t9, $t9, %lo(camNormalReturnZero)
/* 21A4 */ addiu  $a1, $sp, 0x5C
/* 21A8 */ addiu  $a2, $sp, 0x54
/* 21AC */ jalr   $t9
/* 21B0 */ lw     $a3, 0x10($t4)
/* 21B4 */ b      .L21E8
/* 21B8 */ lw     $gp, 0x20($sp)
.L21BC:
/* 21BC */ lw     $t9, GOT_text($gp)
/* 21C0 */ lw     $t5, 0x6C($sp)
/* 21C4 */ addiu  $a2, $sp, 0x54
/* 21C8 */ addiu  $t9, $t9, %lo(camNormalFindHeight)
/* 21CC */ jalr   $t9
/* 21D0 */ lw     $a3, 0x10($t5)
/* 21D4 */ lw     $gp, 0x20($sp)
/* 21D8 */ addiu  $t6, $zero, 0x1
/* 21DC */ lw     $t7, GOT_bss($gp)
/* 21E0 */ lw     $t7, %lo(bss_0)($t7)
/* 21E4 */ sb     $t6, 0xAD($t7)
.L21E8:
/* 21E8 */ lw     $v0, GOT_bss($gp)
/* 21EC */ mtc1   $zero, $f6
/* 21F0 */ lw     $v0, %lo(bss_0)($v0)
/* 21F4 */ lwc1   $f0, 0x28($v0)
/* 21F8 */ c.eq.s $f6, $f0
/* 21FC */ nop
/* 2200 */ bc1tl  .L22C4
/* 2204 */ lw     $ra, 0x24($sp)
/* 2208 */ trunc.w.s $f8, $f0
/* 220C */ lw     $a0, 0x68($sp)
/* 2210 */ lw     $a1, 0x6C($sp)
/* 2214 */ mfc1   $v1, $f8
/* 2218 */ nop
/* 221C */ sll    $t9, $v1, 16
/* 2220 */ sra    $t1, $t9, 16
/* 2224 */ slti   $at, $t1, -0x1E
/* 2228 */ bnez   $at, .L223C
/* 222C */ or     $v1, $t1, $zero
/* 2230 */ slti   $at, $t1, 0x1F
/* 2234 */ bnez   $at, .L2264
/* 2238 */ nop
.L223C:
/* 223C */ lw     $t9, GOT_text($gp)
/* 2240 */ lw     $a2, 0x48($sp)
/* 2244 */ lw     $a3, 0x40($sp)
/* 2248 */ addiu  $t9, $t9, %lo(camNormalRotate)
/* 224C */ jalr   $t9
/* 2250 */ sw     $v1, 0x10($sp)
/* 2254 */ lw     $gp, 0x20($sp)
/* 2258 */ lw     $v0, GOT_bss($gp)
/* 225C */ lw     $v0, %lo(bss_0)($v0)
/* 2260 */ lwc1   $f0, 0x28($v0)
.L2264:
/* 2264 */ lw     $at, GOT_ro($gp)
/* 2268 */ lwc1   $f10, %lo(ro_7C)($at)
/* 226C */ lui    $at, 0x3F00
/* 2270 */ mtc1   $at, $f18
/* 2274 */ mul.s  $f16, $f0, $f10
/* 2278 */ lui    $at, 0xBF00
/* 227C */ swc1   $f16, 0x28($v0)
/* 2280 */ lw     $v0, GOT_bss($gp)
/* 2284 */ lw     $v0, %lo(bss_0)($v0)
/* 2288 */ lwc1   $f0, 0x28($v0)
/* 228C */ c.lt.s $f0, $f18
/* 2290 */ nop
/* 2294 */ bc1fl  .L22C4
/* 2298 */ lw     $ra, 0x24($sp)
/* 229C */ mtc1   $at, $f4
/* 22A0 */ nop
/* 22A4 */ c.lt.s $f4, $f0
/* 22A8 */ nop
/* 22AC */ bc1fl  .L22C4
/* 22B0 */ lw     $ra, 0x24($sp)
/* 22B4 */ mtc1   $zero, $f6
/* 22B8 */ nop
/* 22BC */ swc1   $f6, 0x28($v0)
/* 22C0 */ lw     $ra, 0x24($sp)
.L22C4:
/* 22C4 */ addiu  $sp, $sp, 0x68
/* 22C8 */ jr     $ra
/* 22CC */ nop

# Turns to the player.
glabel camNormalAimYaw
/* 22D0 */ lui    $gp, 0x0
/* 22D4 */ ori    $gp, $gp, 0x0
/* 22D8 */ nop
/* 22DC */ addiu  $sp, $sp, -0x20
/* 22E0 */ mtc1   $a1, $f12
/* 22E4 */ mtc1   $a2, $f14
/* 22E8 */ sw     $ra, 0x1C($sp)
/* 22EC */ sw     $gp, 0x18($sp)
/* 22F0 */ sw     $a0, 0x20($sp)
/* 22F4 */ lw     $t9, GOT_arctan2f($gp)
/* 22F8 */ jalr   $t9
/* 22FC */ nop
/* 2300 */ lw     $a2, 0x20($sp)
/* 2304 */ ori    $t6, $zero, 0x8000
/* 2308 */ subu   $a0, $t6, $v0
/* 230C */ lh     $t7, 0x0($a2)
/* 2310 */ ori    $at, $zero, 0x8001
/* 2314 */ lw     $gp, 0x18($sp)
/* 2318 */ andi   $t8, $t7, 0xFFFF
/* 231C */ subu   $v1, $a0, $t8
/* 2320 */ slt    $at, $v1, $at
/* 2324 */ bnez   $at, .L232C
/* 2328 */ nop
.L232C:
/* 232C */ lw     $a1, GOT_bss($gp)
/* 2330 */ lw     $at, GOT_bss($gp)
/* 2334 */ addiu  $a1, $a1, %lo(bss_0)
/* 2338 */ lw     $v0, 0x0($a1)
/* 233C */ lwc1   $f8, %lo(bss_4)($at)
/* 2340 */ lh     $v1, 0x80($v0)
/* 2344 */ mtc1   $v1, $f4
/* 2348 */ nop
/* 234C */ cvt.s.w $f6, $f4
/* 2350 */ mul.s  $f10, $f6, $f8
/* 2354 */ trunc.w.s $f16, $f10
/* 2358 */ mfc1   $t0, $f16
/* 235C */ nop
/* 2360 */ sra    $t1, $t0, 3
/* 2364 */ subu   $t2, $v1, $t1
/* 2368 */ sh     $t2, 0x80($v0)
/* 236C */ lw     $t3, 0x0($a1)
/* 2370 */ lh     $t4, 0x80($t3)
/* 2374 */ subu   $t5, $a0, $t4
/* 2378 */ sh     $t5, 0x0($a2)
/* 237C */ lw     $ra, 0x1C($sp)
/* 2380 */ jr     $ra
/* 2384 */ addiu  $sp, $sp, 0x20

# Adds speed to one side to get a free line of sight.
glabel camNormalTurnAside
/* 2388 */ lui    $gp, 0x0
/* 238C */ ori    $gp, $gp, 0x0
/* 2390 */ nop
/* 2394 */ addiu  $sp, $sp, -0x40
/* 2398 */ sw     $ra, 0x1C($sp)
/* 239C */ sw     $gp, 0x18($sp)
/* 23A0 */ sw     $a0, 0x40($sp)
/* 23A4 */ sw     $a2, 0x48($sp)
/* 23A8 */ sw     $a3, 0x4C($sp)
/* 23AC */ lw     $t9, GOT_voxCircleSearch($gp)
/* 23B0 */ lw     $a0, 0x48($sp)
/* 23B4 */ addiu  $a2, $sp, 0x24
/* 23B8 */ jalr   $t9
/* 23BC */ sw     $zero, 0x38($sp)
/* 23C0 */ lw     $gp, 0x18($sp)
/* 23C4 */ lw     $v1, 0x38($sp)
/* 23C8 */ beqz   $v0, .L24DC
/* 23CC */ lw     $a0, 0x40($sp)
/* 23D0 */ lh     $t6, 0x0($a0)
/* 23D4 */ lw     $t8, 0x4C($sp)
/* 23D8 */ ori    $at, $zero, 0x8000
/* 23DC */ negu   $t7, $t6
/* 23E0 */ andi   $t9, $t8, 0xFFFF
/* 23E4 */ subu   $v1, $t7, $t9
/* 23E8 */ addu   $v1, $v1, $at
/* 23EC */ ori    $at, $zero, 0x8001
/* 23F0 */ slt    $at, $v1, $at
/* 23F4 */ bnez   $at, .L2404
/* 23F8 */ lui    $at, 0xFFFF
/* 23FC */ ori    $at, $at, 0x1
/* 2400 */ addu   $v1, $v1, $at
.L2404:
/* 2404 */ slti   $at, $v1, -0x8000
/* 2408 */ beqz   $at, .L2414
/* 240C */ ori    $at, $zero, 0xFFFF
/* 2410 */ addu   $v1, $v1, $at
.L2414:
/* 2414 */ bgez   $v1, .L2420
/* 2418 */ lui    $at, 0x42C8
/* 241C */ negu   $v1, $v1
.L2420:
/* 2420 */ mtc1   $v1, $f6
/* 2424 */ mtc1   $at, $f16
/* 2428 */ lui    $at, 0x4080
/* 242C */ cvt.s.w $f8, $f6
/* 2430 */ mtc1   $at, $f4
/* 2434 */ lui    $at, 0x43FA
/* 2438 */ mtc1   $at, $f10
/* 243C */ lwc1   $f2, 0xB4($a0)
/* 2440 */ addiu  $at, $zero, -0x1
/* 2444 */ div.s  $f18, $f8, $f10
/* 2448 */ addiu  $v1, $zero, 0x1
/* 244C */ mul.s  $f0, $f2, $f2
/* 2450 */ nop
/* 2454 */ mul.s  $f0, $f0, $f4
/* 2458 */ add.s  $f14, $f0, $f18
/* 245C */ c.lt.s $f16, $f14
/* 2460 */ nop
/* 2464 */ bc1f   .L2470
/* 2468 */ nop
/* 246C */ mov.s  $f14, $f16
.L2470:
/* 2470 */ bnel   $v0, $at, .L2480
/* 2474 */ lui    $at, 0x447A
/* 2478 */ neg.s  $f14, $f14
/* 247C */ lui    $at, 0x447A
.L2480:
/* 2480 */ mtc1   $at, $f2
/* 2484 */ lw     $at, GOT_bss($gp)
/* 2488 */ lw     $v0, GOT_bss($gp)
/* 248C */ lwc1   $f6, %lo(bss_4)($at)
/* 2490 */ lw     $v0, %lo(bss_0)($v0)
/* 2494 */ lui    $at, 0xC47A
/* 2498 */ mul.s  $f8, $f14, $f6
/* 249C */ lwc1   $f4, 0x28($v0)
/* 24A0 */ add.s  $f0, $f4, $f8
/* 24A4 */ c.lt.s $f2, $f0
/* 24A8 */ nop
/* 24AC */ bc1fl  .L24C0
/* 24B0 */ mtc1   $at, $f2
/* 24B4 */ b      .L24D8
/* 24B8 */ mov.s  $f0, $f2
/* 24BC */ mtc1   $at, $f2
.L24C0:
/* 24C0 */ nop
/* 24C4 */ c.lt.s $f0, $f2
/* 24C8 */ nop
/* 24CC */ bc1fl  .L24DC
/* 24D0 */ swc1   $f0, 0x28($v0)
/* 24D4 */ mov.s  $f0, $f2
.L24D8:
/* 24D8 */ swc1   $f0, 0x28($v0)
.L24DC:
/* 24DC */ or     $v0, $v1, $zero
/* 24E0 */ lw     $ra, 0x1C($sp)
/* 24E4 */ addiu  $sp, $sp, 0x40
/* 24E8 */ jr     $ra
/* 24EC */ nop

# returns 0; camNormalAvoidWalls asks it
glabel camNormalReturnZero
/* 24F0 */ sw     $a0, 0x0($sp)
/* 24F4 */ sw     $a1, 0x4($sp)
/* 24F8 */ sw     $a2, 0x8($sp)
/* 24FC */ sw     $a3, 0xC($sp)
/* 2500 */ or     $v0, $zero, $zero
/* 2504 */ jr     $ra
/* 2508 */ nop

# Searches up or down for a height with a free line of sight.
glabel camNormalFindHeight
/* 250C */ lui    $gp, 0x0
/* 2510 */ ori    $gp, $gp, 0x0
/* 2514 */ nop
/* 2518 */ addiu  $sp, $sp, -0x70
/* 251C */ sw     $s7, 0x3C($sp)
/* 2520 */ lw     $s7, GOT_bss($gp)
/* 2524 */ sw     $s6, 0x38($sp)
/* 2528 */ sw     $s5, 0x34($sp)
/* 252C */ mtc1   $a3, $f12
/* 2530 */ or     $s5, $a2, $zero
/* 2534 */ addiu  $s6, $sp, 0x68
/* 2538 */ sw     $ra, 0x44($sp)
/* 253C */ sw     $gp, 0x40($sp)
/* 2540 */ sw     $s4, 0x30($sp)
/* 2544 */ sw     $s3, 0x2C($sp)
/* 2548 */ sw     $s2, 0x28($sp)
/* 254C */ sw     $s1, 0x24($sp)
/* 2550 */ sw     $s0, 0x20($sp)
/* 2554 */ addiu  $s7, $s7, %lo(bss_0)
/* 2558 */ lwl    $at, 0x0($a1)
/* 255C */ lwr    $at, 0x3($a1)
/* 2560 */ lw     $t9, 0x0($s7)
/* 2564 */ or     $s1, $zero, $zero
/* 2568 */ sw     $at, 0x0($s6)
/* 256C */ lhu    $at, 0x4($a1)
/* 2570 */ or     $s4, $zero, $zero
/* 2574 */ addiu  $s2, $zero, 0x1
/* 2578 */ sh     $at, 0x4($s6)
/* 257C */ lwc1   $f6, 0x8($t9)
/* 2580 */ lwc1   $f4, 0x10($a0)
/* 2584 */ lh     $v0, 0x6A($sp)
/* 2588 */ add.s  $f8, $f12, $f6
/* 258C */ addiu  $at, $zero, -0x1
/* 2590 */ addiu  $s3, $v0, 0xA
/* 2594 */ c.le.s $f8, $f4
/* 2598 */ nop
/* 259C */ bc1f   .L25AC
/* 25A0 */ nop
/* 25A4 */ b      .L25AC
/* 25A8 */ addiu  $s2, $zero, -0x1
.L25AC:
/* 25AC */ bne    $s2, $at, .L25C0
/* 25B0 */ nop
/* 25B4 */ lh     $v0, 0x6A($sp)
/* 25B8 */ b      .L25C0
/* 25BC */ addiu  $s3, $v0, -0xA
.L25C0:
/* 25C0 */ addu   $s0, $v0, $s2
.L25C4:
/* 25C4 */ lw     $t9, GOT_voxLineOfSight($gp)
/* 25C8 */ addiu  $t1, $zero, 0x1
/* 25CC */ sw     $t1, 0x10($sp)
/* 25D0 */ or     $a0, $s6, $zero
/* 25D4 */ or     $a1, $s5, $zero
/* 25D8 */ or     $a2, $zero, $zero
/* 25DC */ or     $a3, $zero, $zero
/* 25E0 */ jalr   $t9
/* 25E4 */ sh     $s0, 0x6A($sp)
/* 25E8 */ bnez   $v0, .L25FC
/* 25EC */ lw     $gp, 0x40($sp)
/* 25F0 */ or     $s4, $s2, $zero
/* 25F4 */ b      .L260C
/* 25F8 */ addiu  $s1, $zero, 0x1
.L25FC:
/* 25FC */ addu   $s0, $s0, $s2
/* 2600 */ bne    $s0, $s3, .L260C
/* 2604 */ nop
/* 2608 */ addiu  $s1, $zero, 0x1
.L260C:
/* 260C */ beqz   $s1, .L25C4
/* 2610 */ nop
/* 2614 */ addiu  $at, $zero, 0x1
/* 2618 */ bnel   $s4, $at, .L265C
/* 261C */ addiu  $at, $zero, -0x1
/* 2620 */ lw     $t9, GOT_voxCellToWorld($gp)
/* 2624 */ addiu  $a0, $sp, 0x48
/* 2628 */ or     $a1, $s6, $zero
/* 262C */ jalr   $t9
/* 2630 */ sh     $s0, 0x6A($sp)
/* 2634 */ lw     $gp, 0x40($sp)
/* 2638 */ lw     $t3, 0x0($s7)
/* 263C */ lw     $at, GOT_ro($gp)
/* 2640 */ lwc1   $f0, %lo(ro_80)($at)
/* 2644 */ swc1   $f0, 0x24($t3)
/* 2648 */ lw     $t4, 0x0($s7)
/* 264C */ lwc1   $f10, 0x4C($sp)
/* 2650 */ b      .L26B4
/* 2654 */ swc1   $f10, 0x20($t4)
/* 2658 */ addiu  $at, $zero, -0x1
.L265C:
/* 265C */ bne    $s4, $at, .L269C
/* 2660 */ addiu  $t7, $s0, 0x1
/* 2664 */ lw     $t9, GOT_voxCellToWorld($gp)
/* 2668 */ addiu  $a0, $sp, 0x48
/* 266C */ or     $a1, $s6, $zero
/* 2670 */ jalr   $t9
/* 2674 */ sh     $t7, 0x6A($sp)
/* 2678 */ lw     $gp, 0x40($sp)
/* 267C */ lwc1   $f16, 0x4C($sp)
/* 2680 */ lw     $t6, 0x0($s7)
/* 2684 */ lw     $at, GOT_ro($gp)
/* 2688 */ lwc1   $f0, %lo(ro_84)($at)
/* 268C */ swc1   $f16, 0x24($t6)
/* 2690 */ lw     $t8, 0x0($s7)
/* 2694 */ b      .L26B4
/* 2698 */ swc1   $f0, 0x20($t8)
.L269C:
/* 269C */ lw     $at, GOT_ro($gp)
/* 26A0 */ lw     $t9, 0x0($s7)
/* 26A4 */ lwc1   $f0, %lo(ro_88)($at)
/* 26A8 */ swc1   $f0, 0x24($t9)
/* 26AC */ lw     $t0, 0x0($s7)
/* 26B0 */ swc1   $f0, 0x20($t0)
.L26B4:
/* 26B4 */ or     $v0, $zero, $zero
/* 26B8 */ lw     $ra, 0x44($sp)
/* 26BC */ lw     $s0, 0x20($sp)
/* 26C0 */ lw     $s1, 0x24($sp)
/* 26C4 */ lw     $s2, 0x28($sp)
/* 26C8 */ lw     $s3, 0x2C($sp)
/* 26CC */ lw     $s4, 0x30($sp)
/* 26D0 */ lw     $s5, 0x34($sp)
/* 26D4 */ lw     $s6, 0x38($sp)
/* 26D8 */ lw     $s7, 0x3C($sp)
/* 26DC */ jr     $ra
/* 26E0 */ addiu  $sp, $sp, 0x70

# Changes to target, look or attention mode by the buttons.
glabel camNormalCheckButtons
/* 26E4 */ lui    $gp, 0x0
/* 26E8 */ ori    $gp, $gp, 0x0
/* 26EC */ nop
/* 26F0 */ addiu  $sp, $sp, -0x50
/* 26F4 */ sw     $ra, 0x2C($sp)
/* 26F8 */ sw     $gp, 0x28($sp)
/* 26FC */ sw     $a0, 0x50($sp)
/* 2700 */ lw     $t6, 0xC0($a1)
/* 2704 */ bnel   $t6, $zero, .L29A8
/* 2708 */ lw     $ra, 0x2C($sp)
/* 270C */ lw     $t9, GOT_joyGetPressed($gp)
/* 2710 */ or     $a0, $zero, $zero
/* 2714 */ sw     $a1, 0x54($sp)
/* 2718 */ jalr   $t9
/* 271C */ nop
/* 2720 */ lw     $t0, 0x50($sp)
/* 2724 */ lw     $gp, 0x28($sp)
/* 2728 */ lw     $a1, 0x54($sp)
/* 272C */ lw     $t7, 0x110($t0)
/* 2730 */ andi   $a2, $v0, 0xFFFF
/* 2734 */ bnel   $t7, $zero, .L2750
/* 2738 */ lbu    $t1, 0x11A($t0)
/* 273C */ lh     $t8, 0x6($t0)
/* 2740 */ andi   $t9, $t8, 0x2
/* 2744 */ beql   $t9, $zero, .L283C
/* 2748 */ andi   $t6, $a2, 0x8
/* 274C */ lbu    $t1, 0x11A($t0)
.L2750:
/* 2750 */ andi   $t2, $t1, 0x2
/* 2754 */ bnel   $t2, $zero, .L283C
/* 2758 */ andi   $t6, $a2, 0x8
/* 275C */ lw     $t9, GOT_bitTableGet($gp)
/* 2760 */ addiu  $a0, $zero, 0x4AD
/* 2764 */ sw     $a1, 0x54($sp)
/* 2768 */ jalr   $t9
/* 276C */ sh     $a2, 0x4E($sp)
/* 2770 */ andi   $v1, $v0, 0xFF
/* 2774 */ lw     $gp, 0x28($sp)
/* 2778 */ lw     $a1, 0x54($sp)
/* 277C */ lhu    $a2, 0x4E($sp)
/* 2780 */ bnez   $v1, .L2794
/* 2784 */ lw     $t0, 0x50($sp)
/* 2788 */ andi   $t3, $a2, 0x2000
/* 278C */ bnel   $t3, $zero, .L27B8
/* 2790 */ lh     $t7, 0x44($a1)
.L2794:
/* 2794 */ beqz   $v1, .L27A4
/* 2798 */ andi   $t4, $a2, 0x10
/* 279C */ bnel   $t4, $zero, .L27B8
/* 27A0 */ lh     $t7, 0x44($a1)
.L27A4:
/* 27A4 */ lbu    $t5, 0x11B($t0)
/* 27A8 */ andi   $t6, $t5, 0x2
/* 27AC */ beql   $t6, $zero, .L283C
/* 27B0 */ andi   $t6, $a2, 0x8
/* 27B4 */ lh     $t7, 0x44($a1)
.L27B8:
/* 27B8 */ addiu  $at, $zero, 0x1
/* 27BC */ bnel   $t7, $at, .L283C
/* 27C0 */ andi   $t6, $a2, 0x8
/* 27C4 */ sh     $a2, 0x4E($sp)
/* 27C8 */ lw     $t8, 0x68($a1)
/* 27CC */ or     $a0, $a1, $zero
/* 27D0 */ lw     $t9, 0x0($t8)
/* 27D4 */ lw     $t9, 0xF4($t9)
/* 27D8 */ jalr   $t9
/* 27DC */ nop
/* 27E0 */ lw     $gp, 0x28($sp)
/* 27E4 */ lhu    $a2, 0x4E($sp)
/* 27E8 */ beqz   $v0, .L2838
/* 27EC */ lw     $t0, 0x50($sp)
/* 27F0 */ lw     $t4, GOT_gDLL_camcontrol($gp)
/* 27F4 */ addiu  $t1, $t0, 0x110
/* 27F8 */ addiu  $t2, $zero, 0x3C
/* 27FC */ lw     $t4, 0x0($t4)
/* 2800 */ addiu  $t3, $zero, 0xFF
/* 2804 */ sw     $t3, 0x18($sp)
/* 2808 */ sw     $t2, 0x14($sp)
/* 280C */ sw     $t1, 0x10($sp)
/* 2810 */ lw     $t5, 0x0($t4)
/* 2814 */ addiu  $a0, $zero, 0x5B
/* 2818 */ addiu  $a1, $zero, 0x1
/* 281C */ lw     $t9, 0x1C($t5)  # gDLL_camcontrol[6]
/* 2820 */ or     $a2, $zero, $zero
/* 2824 */ addiu  $a3, $zero, 0x4
/* 2828 */ jalr   $t9
/* 282C */ nop
/* 2830 */ b      .L29A4
/* 2834 */ lw     $gp, 0x28($sp)
.L2838:
/* 2838 */ andi   $t6, $a2, 0x8
.L283C:
/* 283C */ beqz   $t6, .L2934
/* 2840 */ or     $v0, $a2, $zero
/* 2844 */ lbu    $t7, 0x11A($t0)
/* 2848 */ addiu  $t3, $sp, 0x3C
/* 284C */ addiu  $t4, $zero, 0xFF
/* 2850 */ andi   $t8, $t7, 0x1
/* 2854 */ bnel   $t8, $zero, .L2938
/* 2858 */ andi   $t6, $v0, 0x2000
/* 285C */ lw     $v0, GOT_bss($gp)
/* 2860 */ cfc1   $t1, $31
/* 2864 */ addiu  $t2, $zero, 0x1
/* 2868 */ lw     $v0, %lo(bss_0)($v0)
/* 286C */ ctc1   $t2, $31
/* 2870 */ lui    $at, 0x4F00
/* 2874 */ lwc1   $f4, 0x4($v0)
/* 2878 */ swc1   $f4, 0x3C($sp)
/* 287C */ lwc1   $f6, 0x8($v0)
/* 2880 */ swc1   $f6, 0x40($sp)
/* 2884 */ lwc1   $f8, 0x8C($v0)
/* 2888 */ cvt.w.s $f10, $f8
/* 288C */ cfc1   $t2, $31
/* 2890 */ nop
/* 2894 */ andi   $t2, $t2, 0x78
/* 2898 */ beql   $t2, $zero, .L28E8
/* 289C */ mfc1   $t2, $f10
/* 28A0 */ mtc1   $at, $f10
/* 28A4 */ addiu  $t2, $zero, 0x1
/* 28A8 */ sub.s  $f10, $f8, $f10
/* 28AC */ ctc1   $t2, $31
/* 28B0 */ nop
/* 28B4 */ cvt.w.s $f10, $f10
/* 28B8 */ cfc1   $t2, $31
/* 28BC */ nop
/* 28C0 */ andi   $t2, $t2, 0x78
/* 28C4 */ bnez   $t2, .L28DC
/* 28C8 */ nop
/* 28CC */ mfc1   $t2, $f10
/* 28D0 */ lui    $at, 0x8000
/* 28D4 */ b      .L28F4
/* 28D8 */ or     $t2, $t2, $at
.L28DC:
/* 28DC */ b      .L28F4
/* 28E0 */ addiu  $t2, $zero, -0x1
/* 28E4 */ mfc1   $t2, $f10
.L28E8:
/* 28E8 */ nop
/* 28EC */ bltz   $t2, .L28DC
/* 28F0 */ nop
.L28F4:
/* 28F4 */ lw     $t5, GOT_gDLL_camcontrol($gp)
/* 28F8 */ sh     $t2, 0x44($sp)
/* 28FC */ sw     $t3, 0x10($sp)
/* 2900 */ lw     $t5, 0x0($t5)
/* 2904 */ sw     $zero, 0x14($sp)
/* 2908 */ sw     $t4, 0x18($sp)
/* 290C */ lw     $t9, 0x0($t5)
/* 2910 */ ctc1   $t1, $31
/* 2914 */ addiu  $a0, $zero, 0x56
/* 2918 */ lw     $t9, 0x1C($t9)  # gDLL_camcontrol[6]
/* 291C */ addiu  $a1, $zero, 0x1
/* 2920 */ or     $a2, $zero, $zero
/* 2924 */ jalr   $t9
/* 2928 */ addiu  $a3, $zero, 0xC
/* 292C */ b      .L29A4
/* 2930 */ lw     $gp, 0x28($sp)
.L2934:
/* 2934 */ andi   $t6, $v0, 0x2000
.L2938:
/* 2938 */ beql   $t6, $zero, .L29A8
/* 293C */ lw     $ra, 0x2C($sp)
/* 2940 */ lh     $t7, 0x6($t0)
/* 2944 */ addiu  $t1, $zero, 0x5
/* 2948 */ addiu  $t2, $zero, 0x1
/* 294C */ andi   $t8, $t7, 0x4
/* 2950 */ bnez   $t8, .L29A4
/* 2954 */ addiu  $t3, $zero, 0x1
/* 2958 */ lw     $t9, GOT_gDLL_camcontrol($gp)
/* 295C */ addiu  $t4, $sp, 0x48
/* 2960 */ addiu  $t5, $zero, 0xFF
/* 2964 */ lw     $t9, 0x0($t9)
/* 2968 */ sh     $t1, 0x48($sp)
/* 296C */ sb     $t2, 0x4A($sp)
/* 2970 */ sb     $t3, 0x4B($sp)
/* 2974 */ sw     $t5, 0x18($sp)
/* 2978 */ sw     $t4, 0x10($sp)
/* 297C */ sw     $zero, 0x14($sp)
/* 2980 */ lw     $t6, 0x0($t9)
/* 2984 */ addiu  $a0, $zero, 0x55
/* 2988 */ addiu  $a1, $zero, 0x1
/* 298C */ lw     $t9, 0x1C($t6)  # gDLL_camcontrol[6]
/* 2990 */ or     $a2, $zero, $zero
/* 2994 */ addiu  $a3, $zero, 0x4
/* 2998 */ jalr   $t9
/* 299C */ nop
/* 29A0 */ lw     $gp, 0x28($sp)
.L29A4:
/* 29A4 */ lw     $ra, 0x2C($sp)
.L29A8:
/* 29A8 */ addiu  $sp, $sp, 0x50
/* 29AC */ jr     $ra
/* 29B0 */ nop

# Turns the place of the camera around the player.
glabel camNormalRotate
/* 29B4 */ lui    $gp, 0x0
/* 29B8 */ ori    $gp, $gp, 0x0
/* 29BC */ nop
/* 29C0 */ addiu  $sp, $sp, -0x28
/* 29C4 */ mtc1   $a2, $f12
/* 29C8 */ mtc1   $a3, $f14
/* 29CC */ sw     $ra, 0x1C($sp)
/* 29D0 */ sw     $gp, 0x18($sp)
/* 29D4 */ sw     $a0, 0x28($sp)
/* 29D8 */ sw     $a1, 0x2C($sp)
/* 29DC */ lw     $t9, GOT_sinCosF_A($gp)
/* 29E0 */ lh     $a0, 0x3A($sp)
/* 29E4 */ swc1   $f12, 0x30($sp)
/* 29E8 */ jalr   $t9
/* 29EC */ swc1   $f14, 0x34($sp)
/* 29F0 */ lw     $gp, 0x18($sp)
/* 29F4 */ lh     $a0, 0x3A($sp)
/* 29F8 */ swc1   $f0, 0x24($sp)
/* 29FC */ lw     $t9, GOT_sinCosF_B($gp)
/* 2A00 */ jalr   $t9
/* 2A04 */ nop
/* 2A08 */ lwc1   $f12, 0x30($sp)
/* 2A0C */ lwc1   $f2, 0x24($sp)
/* 2A10 */ lwc1   $f14, 0x34($sp)
/* 2A14 */ mul.s  $f4, $f12, $f0
/* 2A18 */ lw     $v1, 0x2C($sp)
/* 2A1C */ lw     $v0, 0x28($sp)
/* 2A20 */ mul.s  $f6, $f14, $f2
/* 2A24 */ lwc1   $f16, 0xC($v1)
/* 2A28 */ lw     $gp, 0x18($sp)
/* 2A2C */ sub.s  $f12, $f4, $f6
/* 2A30 */ mul.s  $f8, $f12, $f2
/* 2A34 */ add.s  $f18, $f16, $f12
/* 2A38 */ mul.s  $f10, $f14, $f0
/* 2A3C */ swc1   $f18, 0xC($v0)
/* 2A40 */ lwc1   $f4, 0x14($v1)
/* 2A44 */ add.s  $f14, $f8, $f10
/* 2A48 */ add.s  $f6, $f4, $f14
/* 2A4C */ swc1   $f6, 0x14($v0)
/* 2A50 */ lw     $ra, 0x1C($sp)
/* 2A54 */ jr     $ra
/* 2A58 */ addiu  $sp, $sp, 0x28

# Puts the camera behind the player, with a test against walls.
glabel camNormalPlaceBehind
/* 2A5C */ lui    $gp, 0x0
/* 2A60 */ ori    $gp, $gp, 0x0
/* 2A64 */ nop
/* 2A68 */ addiu  $sp, $sp, -0xD8
/* 2A6C */ sw     $s0, 0x1C($sp)
/* 2A70 */ or     $s0, $a1, $zero
/* 2A74 */ sw     $ra, 0x24($sp)
/* 2A78 */ sw     $gp, 0x20($sp)
/* 2A7C */ sw     $a0, 0xD8($sp)
/* 2A80 */ lw     $t9, GOT_sinCosF_A($gp)
/* 2A84 */ lh     $a0, 0x0($s0)
/* 2A88 */ jalr   $t9
/* 2A8C */ nop
/* 2A90 */ lw     $gp, 0x20($sp)
/* 2A94 */ swc1   $f0, 0xD0($sp)
/* 2A98 */ lh     $a0, 0x0($s0)
/* 2A9C */ lw     $t9, GOT_sinCosF_B($gp)
/* 2AA0 */ jalr   $t9
/* 2AA4 */ nop
/* 2AA8 */ lw     $gp, 0x20($sp)
/* 2AAC */ swc1   $f0, 0xCC($sp)
/* 2AB0 */ lw     $v0, GOT_bss($gp)
/* 2AB4 */ lw     $t9, GOT_sqrtf($gp)
/* 2AB8 */ lw     $v0, %lo(bss_0)($v0)
/* 2ABC */ lwc1   $f2, 0x4($v0)
/* 2AC0 */ lwc1   $f14, 0x8($v0)
/* 2AC4 */ mul.s  $f4, $f2, $f2
/* 2AC8 */ nop
/* 2ACC */ mul.s  $f6, $f14, $f14
/* 2AD0 */ jalr   $t9
/* 2AD4 */ sub.s  $f12, $f4, $f6
/* 2AD8 */ lwc1   $f10, 0xD0($sp)
/* 2ADC */ lw     $gp, 0x20($sp)
/* 2AE0 */ lwc1   $f8, 0x18($s0)
/* 2AE4 */ mul.s  $f16, $f10, $f0
/* 2AE8 */ lw     $v0, GOT_bss($gp)
/* 2AEC */ lw     $t9, GOT_geomBoxOfSpheres($gp)
/* 2AF0 */ lui    $at, 0x4090
/* 2AF4 */ lw     $v0, %lo(bss_0)($v0)
/* 2AF8 */ addiu  $t6, $zero, -0x1
/* 2AFC */ addiu  $t7, $zero, 0x3
/* 2B00 */ add.s  $f18, $f8, $f16
/* 2B04 */ addiu  $t8, $zero, 0x1
/* 2B08 */ addiu  $a0, $sp, 0x9C
/* 2B0C */ addiu  $a1, $sp, 0xC0
/* 2B10 */ swc1   $f18, 0xB4($sp)
/* 2B14 */ lwc1   $f4, 0x1C($s0)
/* 2B18 */ lwc1   $f6, 0x8C($v0)
/* 2B1C */ lwc1   $f8, 0x8($v0)
/* 2B20 */ addiu  $a2, $sp, 0xB4
/* 2B24 */ add.s  $f10, $f4, $f6
/* 2B28 */ lwc1   $f4, 0xCC($sp)
/* 2B2C */ addiu  $a3, $sp, 0x70
/* 2B30 */ add.s  $f16, $f10, $f8
/* 2B34 */ mul.s  $f6, $f4, $f0
/* 2B38 */ swc1   $f16, 0xB8($sp)
/* 2B3C */ lwc1   $f18, 0x20($s0)
/* 2B40 */ add.s  $f10, $f18, $f6
/* 2B44 */ mtc1   $at, $f18
/* 2B48 */ swc1   $f10, 0xBC($sp)
/* 2B4C */ lwc1   $f8, 0x18($s0)
/* 2B50 */ swc1   $f16, 0xC4($sp)
/* 2B54 */ swc1   $f8, 0xC0($sp)
/* 2B58 */ lwc1   $f4, 0x20($s0)
/* 2B5C */ sb     $t6, 0x80($sp)
/* 2B60 */ sb     $t7, 0x84($sp)
/* 2B64 */ sw     $t8, 0x10($sp)
/* 2B68 */ swc1   $f18, 0x70($sp)
/* 2B6C */ jalr   $t9
/* 2B70 */ swc1   $f4, 0xC8($sp)
/* 2B74 */ lw     $gp, 0x20($sp)
/* 2B78 */ or     $a0, $s0, $zero
/* 2B7C */ addiu  $a1, $sp, 0x9C
/* 2B80 */ lw     $t9, GOT_hitTrackCollect($gp)
/* 2B84 */ or     $a2, $zero, $zero
/* 2B88 */ jalr   $t9
/* 2B8C */ nop
/* 2B90 */ lw     $gp, 0x20($sp)
/* 2B94 */ addiu  $t9, $sp, 0x30
/* 2B98 */ sw     $t9, 0x10($sp)
/* 2B9C */ lw     $t9, GOT_hitTrackMoveSpheres($gp)
/* 2BA0 */ or     $a0, $s0, $zero
/* 2BA4 */ addiu  $a1, $sp, 0xC0
/* 2BA8 */ addiu  $a2, $sp, 0xB4
/* 2BAC */ addiu  $a3, $zero, 0x1
/* 2BB0 */ jalr   $t9
/* 2BB4 */ sw     $zero, 0x14($sp)
/* 2BB8 */ lw     $v0, 0xD8($sp)
/* 2BBC */ lwc1   $f6, 0xB4($sp)
/* 2BC0 */ lw     $gp, 0x20($sp)
/* 2BC4 */ swc1   $f6, 0xC($v0)
/* 2BC8 */ lwc1   $f10, 0xB8($sp)
/* 2BCC */ swc1   $f10, 0x10($v0)
/* 2BD0 */ lwc1   $f8, 0xBC($sp)
/* 2BD4 */ swc1   $f8, 0x14($v0)
/* 2BD8 */ lw     $ra, 0x24($sp)
/* 2BDC */ lw     $s0, 0x1C($sp)
/* 2BE0 */ jr     $ra
/* 2BE4 */ addiu  $sp, $sp, 0xD8
/* 2BE8 */ nop
/* 2BEC */ nop

dll_rodata
ro_0:
    .asciz " CUT CAM "
    .balign 4
jtbl_C:
    .gpword .LF8
    .gpword .L82C
    .gpword .L48C
    .gpword .L7AC
    .gpword .L3C0
ro_20:
    .word 0x3DB851EC  # 0.09f
ro_24:
    .word 0x3D23D70A  # 0.04f
ro_28:
    .word 0xC7C35000  # -100000f
ro_2C:
    .word 0x47C35000  # 100000f
ro_30:
    .word 0x3DB851EC  # 0.09f
ro_34:
    .word 0x3DB851EC  # 0.09f
ro_38:
    .word 0x3BA3D70A  # 0.005f
ro_3C:
    .word 0x3D6147AE  # 0.055f
ro_40:
    .word 0x3DB851EC  # 0.09f
ro_44:
    .word 0x3DB851EC  # 0.09f
ro_48:
    .word 0x3D4CCCCD  # 0.05f
ro_4C:
    .word 0x3F4CCCCD  # 0.8f
ro_50:
    .word 0x3D4CCCCD  # 0.05f
ro_54:
    .word 0x3F4CCCCD  # 0.8f
ro_58:
    .word 0xC7C35000  # -100000f
ro_5C:
    .word 0x47C35000  # 100000f
ro_60:
    .word 0x47C35000  # 100000f
ro_64:
    .word 0x47C35000  # 100000f
ro_68:
    .word 0xBF34FDF4  # -0.707f
ro_6C:
    .word 0x3F34FDF4  # 0.707f
ro_70:
    .word 0x47C35000  # 100000f
ro_74:
    .word 0x3F34FDF4  # 0.707f
ro_78:
    .word 0x47C35000  # 100000f
ro_7C:
    .word 0x3F666666  # 0.9f
ro_80:
    .word 0x47C35000  # 100000f
ro_84:
    .word 0x47C35000  # 100000f
ro_88:
    .word 0x47C35000  # 100000f
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x4
bss_4: .space 0xC
