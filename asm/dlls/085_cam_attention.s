# DLL 85 (id 0x55): cam_attention ("Attention cam given NULL data")
# text 0x1500, rodata 0x40, data 0x0, bss 0x10
.include "dll.inc"

dll_header 4, 1, 0
dll_ctor   cam_attention_ctor
dll_dtor   cam_attention_dtor
dll_export camAttentionStart  # 0
dll_export camAttentionUpdate  # 1
dll_export camAttentionEnd  # 2
dll_export camAttentionEmptySetValues  # 3
dll_header_end

dll_got
got_import mmAlloc, 0x10
got_import bzero, 0x14
got_import gDLL_camcontrol, 0x18
got_import sinCosF_A, 0x1C
got_import sinCosF_B, 0x20
got_import arctan2f, 0x24
got_import sqrtf, 0x28
got_import voxWorldToCell, 0x2C
got_import voxCellToWorld, 0x30
got_import geomBoxOfSpheres, 0x34
got_import hitTrackCollect, 0x38
got_import hitTrackMoveSpheres, 0x3C
got_import curveEvalBSpline, 0x40
got_import curveCoefBSpline, 0x44
got_import curveMoveInit, 0x48
got_import gDLL_amsfx, 0x4C
got_import D_8008C958, 0x50
got_import mmFree, 0x54
got_import joyGetPressed, 0x58
got_import bitTableGet, 0x5C
got_import vec3fRotate, 0x60
got_import curveEvalHermite, 0x64
got_import curveMoveAdvance, 0x68
dll_gp_relocs
    .word camAttentionStart
    .word camAttentionUpdate
    .word camAttentionEnd
    .word camAttentionCheckButtons
    .word camAttentionMakeArc
    .word camAttentionSplitAngle
    .word camAttentionAimYaw
    .word camAttentionFollowArc
    .word camAttentionPlaceBehind
dll_data_relocs
dll_got_end

dll_text

glabel cam_attention_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel cam_attention_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Works out an arc from the camera to behind the player.
# export 0
glabel camAttentionStart
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x150
/* 0028 */ sw     $s2, 0x38($sp)
/* 002C */ or     $s2, $a0, $zero
/* 0030 */ sw     $ra, 0x44($sp)
/* 0034 */ sw     $gp, 0x40($sp)
/* 0038 */ sw     $s3, 0x3C($sp)
/* 003C */ sw     $s1, 0x34($sp)
/* 0040 */ sw     $s0, 0x30($sp)
/* 0044 */ sw     $a1, 0x154($sp)
/* 0048 */ or     $a3, $a2, $zero
/* 004C */ addiu  $t6, $zero, 0x1
/* 0050 */ sb     $t6, 0x3($a3)
/* 0054 */ lw     $t9, GOT_mmAlloc($gp)
/* 0058 */ lw     $s3, 0xA0($s2)
/* 005C */ sw     $a3, 0x158($sp)
/* 0060 */ addiu  $a0, $zero, 0x1BC
/* 0064 */ addiu  $a1, $zero, 0xF
/* 0068 */ jalr   $t9
/* 006C */ or     $a2, $zero, $zero
/* 0070 */ lw     $gp, 0x40($sp)
/* 0074 */ or     $a0, $v0, $zero
/* 0078 */ addiu  $a1, $zero, 0x1BC
/* 007C */ lw     $s1, GOT_bss($gp)
/* 0080 */ addiu  $s1, $s1, %lo(bss_0)
/* 0084 */ sw     $v0, 0x0($s1)
/* 0088 */ lw     $t9, GOT_bzero($gp)
/* 008C */ jalr   $t9
/* 0090 */ nop
/* 0094 */ lw     $gp, 0x40($sp)
/* 0098 */ lw     $t7, GOT_gDLL_camcontrol($gp)
/* 009C */ lw     $t7, 0x0($t7)
/* 00A0 */ lw     $t8, 0x0($t7)
/* 00A4 */ lw     $t9, 0x18($t8)  # gDLL_camcontrol[5]
/* 00A8 */ jalr   $t9
/* 00AC */ nop
/* 00B0 */ lw     $s0, 0x0($s1)
/* 00B4 */ lw     $gp, 0x40($sp)
/* 00B8 */ or     $a3, $zero, $zero
/* 00BC */ addiu  $t0, $s0, 0xC
/* 00C0 */ sw     $t0, 0x10($sp)
/* 00C4 */ lw     $t1, 0x4($v0)
/* 00C8 */ or     $a0, $s0, $zero
/* 00CC */ addiu  $a1, $s0, 0x4
/* 00D0 */ lw     $t2, 0x0($t1)
/* 00D4 */ addiu  $a2, $s0, 0x8
/* 00D8 */ lw     $t9, 0x20($t2)
/* 00DC */ jalr   $t9
/* 00E0 */ nop
/* 00E4 */ lw     $t3, 0x0($s1)
/* 00E8 */ lw     $gp, 0x40($sp)
/* 00EC */ sb     $zero, 0x1B8($t3)
/* 00F0 */ lw     $t9, GOT_sinCosF_A($gp)
/* 00F4 */ lh     $a0, 0x0($s3)
/* 00F8 */ jalr   $t9
/* 00FC */ nop
/* 0100 */ lw     $gp, 0x40($sp)
/* 0104 */ swc1   $f0, 0x130($sp)
/* 0108 */ lh     $a0, 0x0($s3)
/* 010C */ lw     $t9, GOT_sinCosF_B($gp)
/* 0110 */ jalr   $t9
/* 0114 */ nop
/* 0118 */ lw     $gp, 0x40($sp)
/* 011C */ swc1   $f0, 0x12C($sp)
/* 0120 */ lwc1   $f6, 0xC($s3)
/* 0124 */ lw     $t9, GOT_arctan2f($gp)
/* 0128 */ lwc1   $f4, 0xC($s2)
/* 012C */ lwc1   $f10, 0x14($s3)
/* 0130 */ lwc1   $f8, 0x14($s2)
/* 0134 */ sub.s  $f12, $f4, $f6
/* 0138 */ jalr   $t9
/* 013C */ sub.s  $f14, $f8, $f10
/* 0140 */ lh     $t4, 0x0($s3)
/* 0144 */ ori    $at, $zero, 0x8001
/* 0148 */ lw     $gp, 0x40($sp)
/* 014C */ subu   $a0, $t4, $v0
/* 0150 */ sll    $t6, $a0, 16
/* 0154 */ sra    $t7, $t6, 16
/* 0158 */ slt    $at, $t7, $at
/* 015C */ bnez   $at, .L178
/* 0160 */ or     $a0, $t7, $zero
/* 0164 */ lui    $at, 0xFFFF
/* 0168 */ ori    $at, $at, 0x1
/* 016C */ addu   $a0, $t7, $at
/* 0170 */ sll    $t8, $a0, 16
/* 0174 */ sra    $a0, $t8, 16
.L178:
/* 0178 */ slti   $at, $a0, -0x8000
/* 017C */ beqz   $at, .L194
/* 0180 */ lw     $t4, 0x158($sp)
/* 0184 */ ori    $at, $zero, 0xFFFF
/* 0188 */ addu   $a0, $a0, $at
/* 018C */ sll    $t1, $a0, 16
/* 0190 */ sra    $a0, $t1, 16
.L194:
/* 0194 */ bgezl  $a0, .L1AC
/* 0198 */ lh     $t5, 0x0($t4)
/* 019C */ negu   $a0, $a0
/* 01A0 */ sll    $t9, $a0, 16
/* 01A4 */ sra    $a0, $t9, 16
/* 01A8 */ lh     $t5, 0x0($t4)
.L1AC:
/* 01AC */ lw     $at, GOT_ro($gp)
/* 01B0 */ mtc1   $t5, $f18
/* 01B4 */ lwc1   $f6, %lo(ro_28)($at)
/* 01B8 */ cvt.s.w $f4, $f18
/* 01BC */ mul.s  $f8, $f4, $f6
/* 01C0 */ trunc.w.s $f10, $f8
/* 01C4 */ mfc1   $t7, $f10
/* 01C8 */ nop
/* 01CC */ sll    $t8, $t7, 16
/* 01D0 */ sra    $t0, $t8, 16
/* 01D4 */ slt    $at, $a0, $t0
/* 01D8 */ beql   $at, $zero, .L1F4
/* 01DC */ lw     $s0, 0x0($s1)
/* 01E0 */ lw     $t2, 0x0($s1)
/* 01E4 */ addiu  $t1, $zero, 0x1
/* 01E8 */ b      .L82C
/* 01EC */ sb     $t1, 0x1B8($t2)
/* 01F0 */ lw     $s0, 0x0($s1)
.L1F4:
/* 01F4 */ lui    $at, 0x40A0
/* 01F8 */ mtc1   $at, $f14
/* 01FC */ lwc1   $f0, 0x0($s0)
/* 0200 */ lwc1   $f2, 0x8($s0)
/* 0204 */ mul.s  $f18, $f0, $f0
/* 0208 */ nop
/* 020C */ mul.s  $f4, $f2, $f2
/* 0210 */ sub.s  $f12, $f18, $f4
/* 0214 */ c.lt.s $f12, $f14
/* 0218 */ nop
/* 021C */ bc1f   .L228
/* 0220 */ nop
/* 0224 */ mov.s  $f12, $f14
.L228:
/* 0228 */ lw     $t9, GOT_sqrtf($gp)
/* 022C */ jalr   $t9
/* 0230 */ nop
/* 0234 */ lwc1   $f8, 0x130($sp)
/* 0238 */ lwc1   $f6, 0xC($s3)
/* 023C */ lw     $s0, 0x0($s1)
/* 0240 */ mul.s  $f10, $f8, $f0
/* 0244 */ lw     $t9, 0x158($sp)
/* 0248 */ lw     $gp, 0x40($sp)
/* 024C */ add.s  $f18, $f6, $f10
/* 0250 */ swc1   $f18, 0x120($sp)
/* 0254 */ lwc1   $f4, 0x10($s3)
/* 0258 */ lwc1   $f8, 0xC($s0)
/* 025C */ lwc1   $f10, 0x8($s0)
/* 0260 */ add.s  $f6, $f4, $f8
/* 0264 */ lwc1   $f8, 0x12C($sp)
/* 0268 */ add.s  $f18, $f6, $f10
/* 026C */ mul.s  $f6, $f8, $f0
/* 0270 */ swc1   $f18, 0x124($sp)
/* 0274 */ lwc1   $f4, 0x14($s3)
/* 0278 */ add.s  $f10, $f4, $f6
/* 027C */ swc1   $f10, 0x128($sp)
/* 0280 */ lbu    $t3, 0x3($t9)
/* 0284 */ beql   $t3, $zero, .L464
/* 0288 */ sw     $zero, 0xEC($sp)
/* 028C */ lwc1   $f18, 0x10($s3)
/* 0290 */ lwc1   $f8, 0xC($s0)
/* 0294 */ addiu  $a0, $s3, 0xC
/* 0298 */ addiu  $a1, $sp, 0x100
/* 029C */ add.s  $f4, $f18, $f8
/* 02A0 */ swc1   $f4, 0x10($s3)
/* 02A4 */ lw     $t9, GOT_voxWorldToCell($gp)
/* 02A8 */ sw     $a0, 0x48($sp)
/* 02AC */ jalr   $t9
/* 02B0 */ nop
/* 02B4 */ lw     $gp, 0x40($sp)
/* 02B8 */ addiu  $s0, $sp, 0x120
/* 02BC */ or     $a0, $s0, $zero
/* 02C0 */ lw     $t9, GOT_voxWorldToCell($gp)
/* 02C4 */ addiu  $a1, $sp, 0xF8
/* 02C8 */ jalr   $t9
/* 02CC */ nop
/* 02D0 */ lw     $gp, 0x40($sp)
/* 02D4 */ addiu  $a0, $sp, 0x108
/* 02D8 */ addiu  $a1, $sp, 0xF0
/* 02DC */ lw     $t9, GOT_voxCellToWorld($gp)
/* 02E0 */ jalr   $t9
/* 02E4 */ nop
/* 02E8 */ lwc1   $f6, 0x120($sp)
/* 02EC */ lwc1   $f10, 0xC($s3)
/* 02F0 */ lwc1   $f18, 0x124($sp)
/* 02F4 */ lwc1   $f8, 0x10($s3)
/* 02F8 */ sub.s  $f0, $f6, $f10
/* 02FC */ lwc1   $f6, 0x14($s3)
/* 0300 */ lwc1   $f4, 0x128($sp)
/* 0304 */ sub.s  $f2, $f18, $f8
/* 0308 */ mul.s  $f10, $f0, $f0
/* 030C */ lw     $gp, 0x40($sp)
/* 0310 */ sub.s  $f14, $f4, $f6
/* 0314 */ mul.s  $f18, $f2, $f2
/* 0318 */ lw     $t9, GOT_sqrtf($gp)
/* 031C */ swc1   $f2, 0x144($sp)
/* 0320 */ mul.s  $f4, $f14, $f14
/* 0324 */ swc1   $f14, 0x140($sp)
/* 0328 */ swc1   $f0, 0x148($sp)
/* 032C */ add.s  $f8, $f10, $f18
/* 0330 */ jalr   $t9
/* 0334 */ add.s  $f12, $f8, $f4
/* 0338 */ mtc1   $zero, $f6
/* 033C */ lw     $gp, 0x40($sp)
/* 0340 */ lwc1   $f2, 0x144($sp)
/* 0344 */ c.eq.s $f0, $f6
/* 0348 */ lui    $at, 0x3F80
/* 034C */ bc1tl  .L384
/* 0350 */ lui    $at, 0x41A0
/* 0354 */ mtc1   $at, $f10
/* 0358 */ lwc1   $f18, 0x148($sp)
/* 035C */ lwc1   $f4, 0x140($sp)
/* 0360 */ div.s  $f16, $f10, $f0
/* 0364 */ mul.s  $f8, $f18, $f16
/* 0368 */ nop
/* 036C */ mul.s  $f2, $f2, $f16
/* 0370 */ nop
/* 0374 */ mul.s  $f6, $f4, $f16
/* 0378 */ swc1   $f8, 0x148($sp)
/* 037C */ swc1   $f6, 0x140($sp)
/* 0380 */ lui    $at, 0x41A0
.L384:
/* 0384 */ mtc1   $at, $f0
/* 0388 */ lwc1   $f18, 0x148($sp)
/* 038C */ lwc1   $f10, 0xC($s3)
/* 0390 */ lw     $t9, GOT_geomBoxOfSpheres($gp)
/* 0394 */ mul.s  $f8, $f18, $f0
/* 0398 */ lui    $at, 0x4090
/* 039C */ addiu  $t4, $zero, -0x1
/* 03A0 */ mul.s  $f18, $f2, $f0
/* 03A4 */ addiu  $t5, $zero, 0x3
/* 03A8 */ addiu  $t6, $zero, 0x1
/* 03AC */ addiu  $a0, $sp, 0x58
/* 03B0 */ lw     $a1, 0x48($sp)
/* 03B4 */ sub.s  $f4, $f10, $f8
/* 03B8 */ or     $a2, $s0, $zero
/* 03BC */ addiu  $a3, $sp, 0xB0
/* 03C0 */ swc1   $f4, 0x114($sp)
/* 03C4 */ lwc1   $f6, 0x10($s3)
/* 03C8 */ lwc1   $f4, 0x140($sp)
/* 03CC */ sub.s  $f10, $f6, $f18
/* 03D0 */ mul.s  $f6, $f4, $f0
/* 03D4 */ mtc1   $at, $f4
/* 03D8 */ swc1   $f10, 0x118($sp)
/* 03DC */ lwc1   $f8, 0x14($s3)
/* 03E0 */ lwc1   $f10, 0x124($sp)
/* 03E4 */ sb     $t4, 0xC0($sp)
/* 03E8 */ sub.s  $f18, $f8, $f6
/* 03EC */ sb     $t5, 0xC4($sp)
/* 03F0 */ sw     $t6, 0x10($sp)
/* 03F4 */ swc1   $f4, 0xB0($sp)
/* 03F8 */ swc1   $f18, 0x11C($sp)
/* 03FC */ jalr   $t9
/* 0400 */ swc1   $f10, 0x118($sp)
/* 0404 */ lw     $gp, 0x40($sp)
/* 0408 */ or     $a0, $s3, $zero
/* 040C */ addiu  $a1, $sp, 0x58
/* 0410 */ lw     $t9, GOT_hitTrackCollect($gp)
/* 0414 */ addiu  $a2, $zero, 0x1
/* 0418 */ jalr   $t9
/* 041C */ nop
/* 0420 */ lw     $gp, 0x40($sp)
/* 0424 */ addiu  $t7, $sp, 0x70
/* 0428 */ sw     $t7, 0x10($sp)
/* 042C */ lw     $t9, GOT_hitTrackMoveSpheres($gp)
/* 0430 */ or     $a0, $s3, $zero
/* 0434 */ addiu  $a1, $sp, 0x114
/* 0438 */ or     $a2, $s0, $zero
/* 043C */ addiu  $a3, $zero, 0x1
/* 0440 */ jalr   $t9
/* 0444 */ sw     $zero, 0x14($sp)
/* 0448 */ lw     $t8, 0x0($s1)
/* 044C */ lwc1   $f8, 0x10($s3)
/* 0450 */ lw     $gp, 0x40($sp)
/* 0454 */ lwc1   $f6, 0xC($t8)
/* 0458 */ sub.s  $f18, $f8, $f6
/* 045C */ swc1   $f18, 0x10($s3)
/* 0460 */ sw     $zero, 0xEC($sp)
.L464:
/* 0464 */ lw     $t1, 0xEC($sp)
/* 0468 */ lw     $t0, 0x0($s1)
/* 046C */ lwc1   $f10, 0xC($s2)
/* 0470 */ sll    $t2, $t1, 2
/* 0474 */ addu   $t9, $t0, $t2
/* 0478 */ swc1   $f10, 0x18($t9)
/* 047C */ lw     $t3, 0x0($s1)
/* 0480 */ lwc1   $f4, 0x10($s2)
/* 0484 */ sll    $t4, $t1, 2
/* 0488 */ addu   $t5, $t3, $t4
/* 048C */ swc1   $f4, 0x68($t5)
/* 0490 */ lw     $t6, 0x0($s1)
/* 0494 */ lwc1   $f8, 0x14($s2)
/* 0498 */ sll    $t7, $t1, 2
/* 049C */ addiu  $t0, $t1, 0x1
/* 04A0 */ addu   $t8, $t6, $t7
/* 04A4 */ slti   $at, $t0, 0x3
/* 04A8 */ swc1   $f8, 0xB8($t8)
/* 04AC */ bnez   $at, .L464
/* 04B0 */ sw     $t0, 0xEC($sp)
/* 04B4 */ lwc1   $f6, 0xC($s2)
/* 04B8 */ lwc1   $f18, 0x120($sp)
/* 04BC */ lwc1   $f10, 0x14($s2)
/* 04C0 */ lwc1   $f4, 0x128($sp)
/* 04C4 */ sub.s  $f0, $f6, $f18
/* 04C8 */ lw     $t9, GOT_sqrtf($gp)
/* 04CC */ sub.s  $f2, $f10, $f4
/* 04D0 */ mul.s  $f8, $f0, $f0
/* 04D4 */ swc1   $f0, 0x148($sp)
/* 04D8 */ mul.s  $f6, $f2, $f2
/* 04DC */ swc1   $f2, 0x140($sp)
/* 04E0 */ jalr   $t9
/* 04E4 */ add.s  $f12, $f8, $f6
/* 04E8 */ lui    $at, 0x3F00
/* 04EC */ mtc1   $at, $f18
/* 04F0 */ lw     $gp, 0x40($sp)
/* 04F4 */ lwc1   $f12, 0x130($sp)
/* 04F8 */ mul.s  $f16, $f0, $f18
/* 04FC */ lw     $t9, GOT_arctan2f($gp)
/* 0500 */ lwc1   $f14, 0x12C($sp)
/* 0504 */ neg.s  $f12, $f12
/* 0508 */ neg.s  $f14, $f14
/* 050C */ jalr   $t9
/* 0510 */ swc1   $f16, 0x13C($sp)
/* 0514 */ lw     $gp, 0x40($sp)
/* 0518 */ or     $s0, $v0, $zero
/* 051C */ lwc1   $f12, 0x148($sp)
/* 0520 */ lw     $t9, GOT_arctan2f($gp)
/* 0524 */ lwc1   $f14, 0x140($sp)
/* 0528 */ jalr   $t9
/* 052C */ nop
/* 0530 */ subu   $v1, $s0, $v0
/* 0534 */ sll    $a1, $v1, 16
/* 0538 */ sra    $t3, $a1, 16
/* 053C */ sll    $a0, $v1, 16
/* 0540 */ ori    $at, $zero, 0x8001
/* 0544 */ slt    $at, $t3, $at
/* 0548 */ sra    $t9, $a0, 16
/* 054C */ or     $a0, $t9, $zero
/* 0550 */ lw     $gp, 0x40($sp)
/* 0554 */ bnez   $at, .L570
/* 0558 */ lwc1   $f16, 0x13C($sp)
/* 055C */ lui    $at, 0xFFFF
/* 0560 */ ori    $at, $at, 0x1
/* 0564 */ addu   $a0, $t3, $at
/* 0568 */ sll    $t4, $a0, 16
/* 056C */ sra    $a0, $t4, 16
.L570:
/* 0570 */ slti   $at, $a0, -0x8000
/* 0574 */ beqz   $at, .L588
/* 0578 */ ori    $at, $zero, 0xFFFF
/* 057C */ addu   $a0, $a0, $at
/* 0580 */ sll    $t6, $a0, 16
/* 0584 */ sra    $a0, $t6, 16
.L588:
/* 0588 */ sll    $a1, $a0, 16
/* 058C */ sra    $t8, $a1, 16
/* 0590 */ bgez   $a0, .L5A4
/* 0594 */ or     $a1, $t8, $zero
/* 0598 */ negu   $a0, $a0
/* 059C */ sll    $t1, $a0, 16
/* 05A0 */ sra    $a0, $t1, 16
.L5A4:
/* 05A4 */ slti   $at, $a0, 0x4001
/* 05A8 */ bnez   $at, .L5B8
/* 05AC */ addiu  $t2, $zero, 0x4000
/* 05B0 */ b      .L5C4
/* 05B4 */ or     $a0, $zero, $zero
.L5B8:
/* 05B8 */ subu   $a0, $t2, $a0
/* 05BC */ sll    $t9, $a0, 16
/* 05C0 */ sra    $a0, $t9, 16
.L5C4:
/* 05C4 */ bgez   $a1, .L5DC
/* 05C8 */ sll    $a1, $a0, 1
/* 05CC */ negu   $a1, $a1
/* 05D0 */ sll    $t4, $a1, 16
/* 05D4 */ b      .L5E8
/* 05D8 */ sra    $a1, $t4, 16
.L5DC:
/* 05DC */ or     $a1, $a0, $zero
/* 05E0 */ sll    $t6, $a1, 17
/* 05E4 */ sra    $a1, $t6, 16
.L5E8:
/* 05E8 */ beql   $a0, $zero, .L61C
/* 05EC */ mtc1   $zero, $f16
/* 05F0 */ lw     $t9, GOT_sinCosF_A($gp)
/* 05F4 */ sh     $a1, 0x14C($sp)
/* 05F8 */ swc1   $f16, 0x13C($sp)
/* 05FC */ jalr   $t9
/* 0600 */ nop
/* 0604 */ lwc1   $f16, 0x13C($sp)
/* 0608 */ lw     $gp, 0x40($sp)
/* 060C */ lh     $a1, 0x14C($sp)
/* 0610 */ b      .L620
/* 0614 */ div.s  $f16, $f16, $f0
/* 0618 */ mtc1   $zero, $f16
.L61C:
/* 061C */ nop
.L620:
/* 0620 */ lw     $s0, 0x0($s1)
/* 0624 */ lwc1   $f10, 0x120($sp)
/* 0628 */ lwc1   $f4, 0x130($sp)
/* 062C */ lwc1   $f6, 0x128($sp)
/* 0630 */ lwc1   $f18, 0x12C($sp)
/* 0634 */ addiu  $t8, $s0, 0x18
/* 0638 */ sw     $t8, 0x1A0($s0)
/* 063C */ lw     $s0, 0x0($s1)
/* 0640 */ lw     $t2, GOT_curveEvalBSpline($gp)
/* 0644 */ mul.s  $f8, $f4, $f16
/* 0648 */ addiu  $t1, $s0, 0x68
/* 064C */ sw     $t1, 0x1A4($s0)
/* 0650 */ lw     $s0, 0x0($s1)
/* 0654 */ lw     $t3, GOT_curveCoefBSpline($gp)
/* 0658 */ mul.s  $f4, $f18, $f16
/* 065C */ addiu  $t0, $s0, 0xB8
/* 0660 */ sw     $t0, 0x1A8($s0)
/* 0664 */ lw     $t9, 0x0($s1)
/* 0668 */ addiu  $t5, $zero, 0x1555
/* 066C */ sub.s  $f12, $f10, $f8
/* 0670 */ sw     $t2, 0x1B0($t9)
/* 0674 */ lw     $t4, 0x0($s1)
/* 0678 */ lw     $t9, GOT_text($gp)
/* 067C */ addiu  $t6, $sp, 0xEC
/* 0680 */ sw     $t3, 0x1B4($t4)
/* 0684 */ lwc1   $f10, 0x14($s2)
/* 0688 */ lw     $a3, 0x10($s2)
/* 068C */ lw     $a2, 0xC($s2)
/* 0690 */ lwc1   $f8, 0x124($sp)
/* 0694 */ addiu  $t9, $t9, %lo(camAttentionMakeArc)
/* 0698 */ sh     $a1, 0x14C($sp)
/* 069C */ sw     $t6, 0x20($sp)
/* 06A0 */ sw     $t5, 0x1C($sp)
/* 06A4 */ sw     $a1, 0x18($sp)
/* 06A8 */ sub.s  $f14, $f6, $f4
/* 06AC */ swc1   $f10, 0x10($sp)
/* 06B0 */ jalr   $t9
/* 06B4 */ swc1   $f8, 0x14($sp)
/* 06B8 */ lw     $v0, 0xEC($sp)
/* 06BC */ lw     $gp, 0x40($sp)
/* 06C0 */ lh     $a1, 0x14C($sp)
/* 06C4 */ addiu  $t7, $v0, 0x3
/* 06C8 */ slt    $at, $v0, $t7
/* 06CC */ beqz   $at, .L724
/* 06D0 */ or     $v1, $v0, $zero
/* 06D4 */ sll    $v0, $v0, 2
/* 06D8 */ lw     $t8, 0x0($s1)
.L6DC:
/* 06DC */ lwc1   $f18, 0x120($sp)
/* 06E0 */ addiu  $v1, $v1, 0x1
/* 06E4 */ addu   $t1, $t8, $v0
/* 06E8 */ swc1   $f18, 0x18($t1)
/* 06EC */ lw     $t0, 0x0($s1)
/* 06F0 */ lwc1   $f6, 0x124($sp)
/* 06F4 */ addu   $t2, $t0, $v0
/* 06F8 */ swc1   $f6, 0x68($t2)
/* 06FC */ lw     $t9, 0x0($s1)
/* 0700 */ lwc1   $f4, 0x128($sp)
/* 0704 */ addu   $t3, $t9, $v0
/* 0708 */ swc1   $f4, 0xB8($t3)
/* 070C */ lw     $t4, 0xEC($sp)
/* 0710 */ addiu  $v0, $v0, 0x4
/* 0714 */ addiu  $t5, $t4, 0x3
/* 0718 */ slt    $at, $v1, $t5
/* 071C */ bnel   $at, $zero, .L6DC
/* 0720 */ lw     $t8, 0x0($s1)
.L724:
/* 0724 */ lw     $t6, 0x0($s1)
/* 0728 */ sw     $v1, 0x1AC($t6)
/* 072C */ lw     $t7, 0x0($s1)
/* 0730 */ sw     $zero, 0x19C($t7)
/* 0734 */ lw     $t9, GOT_curveMoveInit($gp)
/* 0738 */ lw     $a0, 0x0($s1)
/* 073C */ sh     $a1, 0x14C($sp)
/* 0740 */ jalr   $t9
/* 0744 */ addiu  $a0, $a0, 0x11C
/* 0748 */ lh     $a1, 0x14C($sp)
/* 074C */ lw     $gp, 0x40($sp)
/* 0750 */ lw     $t2, 0x158($sp)
/* 0754 */ bgez   $a1, .L76C
/* 0758 */ sll    $a0, $a1, 16
/* 075C */ negu   $a0, $a1
/* 0760 */ sll    $t8, $a0, 16
/* 0764 */ b      .L774
/* 0768 */ sra    $a0, $t8, 16
.L76C:
/* 076C */ sra    $t0, $a0, 16
/* 0770 */ or     $a0, $t0, $zero
.L774:
/* 0774 */ slti   $at, $a0, 0x2000
/* 0778 */ bnel   $at, $zero, .L7C8
/* 077C */ lui    $at, 0x3F80
/* 0780 */ lbu    $t9, 0x2($t2)
/* 0784 */ beql   $t9, $zero, .L7C8
/* 0788 */ lui    $at, 0x3F80
/* 078C */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0790 */ sw     $zero, 0x10($sp)
/* 0794 */ sw     $zero, 0x14($sp)
/* 0798 */ lw     $t3, 0x0($t3)
/* 079C */ sw     $zero, 0x18($sp)
/* 07A0 */ or     $a0, $s3, $zero
/* 07A4 */ lw     $t4, 0x0($t3)
/* 07A8 */ addiu  $a1, $zero, 0x1E
/* 07AC */ addiu  $a2, $zero, 0x7F
/* 07B0 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 07B4 */ or     $a3, $zero, $zero
/* 07B8 */ jalr   $t9
/* 07BC */ nop
/* 07C0 */ lw     $gp, 0x40($sp)
/* 07C4 */ lui    $at, 0x3F80
.L7C8:
/* 07C8 */ mtc1   $at, $f10
/* 07CC */ lw     $s0, 0x0($s1)
/* 07D0 */ lw     $t5, GOT_gDLL_camcontrol($gp)
/* 07D4 */ lui    $at, 0xC120
/* 07D8 */ mtc1   $at, $f8
/* 07DC */ lw     $t5, 0x0($t5)
/* 07E0 */ lwc1   $f12, 0x128($s0)
/* 07E4 */ swc1   $f10, 0x10($sp)
/* 07E8 */ swc1   $f8, 0x14($sp)
/* 07EC */ lw     $t6, 0x0($t5)
/* 07F0 */ lui    $a2, 0x41A0
/* 07F4 */ lui    $a3, 0x3F00
/* 07F8 */ lw     $t9, 0x34($t6)  # gDLL_camcontrol[12]
/* 07FC */ addiu  $a1, $s0, 0x108
/* 0800 */ jalr   $t9
/* 0804 */ nop
/* 0808 */ lw     $gp, 0x40($sp)
/* 080C */ lw     $t7, 0x0($s1)
/* 0810 */ lw     $at, GOT_ro($gp)
/* 0814 */ lwc1   $f18, %lo(ro_2C)($at)
/* 0818 */ lw     $at, GOT_ro($gp)
/* 081C */ swc1   $f18, 0x10($t7)
/* 0820 */ lw     $t8, 0x0($s1)
/* 0824 */ lwc1   $f6, %lo(ro_30)($at)
/* 0828 */ swc1   $f6, 0x14($t8)
.L82C:
/* 082C */ lw     $ra, 0x44($sp)
/* 0830 */ lw     $s0, 0x30($sp)
/* 0834 */ lw     $s1, 0x34($sp)
/* 0838 */ lw     $s2, 0x38($sp)
/* 083C */ lw     $s3, 0x3C($sp)
/* 0840 */ jr     $ra
/* 0844 */ addiu  $sp, $sp, 0x150

# Per frame: follows the arc, then goes back to the normal mode.
# export 1
glabel camAttentionUpdate
/* 0848 */ lui    $gp, 0x0
/* 084C */ ori    $gp, $gp, 0x0
/* 0850 */ nop
/* 0854 */ addiu  $sp, $sp, -0x60
/* 0858 */ sw     $s0, 0x24($sp)
/* 085C */ or     $s0, $a0, $zero
/* 0860 */ sw     $ra, 0x2C($sp)
/* 0864 */ sw     $gp, 0x28($sp)
/* 0868 */ lw     $t6, GOT_bss($gp)
/* 086C */ addiu  $a0, $sp, 0x40
/* 0870 */ addiu  $a1, $sp, 0x44
/* 0874 */ lw     $t6, %lo(bss_0)($t6)
/* 0878 */ addiu  $a2, $sp, 0x48
/* 087C */ lbu    $t7, 0x1B8($t6)
/* 0880 */ beqz   $t7, .L8C8
/* 0884 */ nop
/* 0888 */ lw     $t9, GOT_gDLL_camcontrol($gp)
/* 088C */ addiu  $t8, $zero, 0xFF
/* 0890 */ sw     $t8, 0x18($sp)
/* 0894 */ lw     $t9, 0x0($t9)
/* 0898 */ sw     $zero, 0x10($sp)
/* 089C */ sw     $zero, 0x14($sp)
/* 08A0 */ lw     $t0, 0x0($t9)
/* 08A4 */ addiu  $a0, $zero, 0x54
/* 08A8 */ or     $a1, $zero, $zero
/* 08AC */ lw     $t9, 0x1C($t0)  # gDLL_camcontrol[6]
/* 08B0 */ addiu  $a2, $zero, 0x1
/* 08B4 */ or     $a3, $zero, $zero
/* 08B8 */ jalr   $t9
/* 08BC */ nop
/* 08C0 */ b      .LAB0
/* 08C4 */ lw     $gp, 0x28($sp)
.L8C8:
/* 08C8 */ lw     $t9, GOT_text($gp)
/* 08CC */ lw     $a3, 0xA0($s0)
/* 08D0 */ lwc1   $f4, 0x10($s0)
/* 08D4 */ addiu  $t9, $t9, %lo(camAttentionFollowArc)
/* 08D8 */ sw     $a3, 0x3C($sp)
/* 08DC */ jalr   $t9
/* 08E0 */ swc1   $f4, 0x44($sp)
/* 08E4 */ lwc1   $f6, 0x40($sp)
/* 08E8 */ lw     $gp, 0x28($sp)
/* 08EC */ sb     $v0, 0x5F($sp)
/* 08F0 */ swc1   $f6, 0xC($s0)
/* 08F4 */ lwc1   $f8, 0x48($sp)
/* 08F8 */ lw     $t1, GOT_gDLL_camcontrol($gp)
/* 08FC */ swc1   $f8, 0x14($s0)
/* 0900 */ lw     $t1, 0x0($t1)
/* 0904 */ lw     $t2, 0x0($t1)
/* 0908 */ lw     $t9, 0x18($t2)  # gDLL_camcontrol[5]
/* 090C */ jalr   $t9
/* 0910 */ nop
/* 0914 */ lw     $gp, 0x28($sp)
/* 0918 */ sw     $v0, 0x38($sp)
/* 091C */ or     $a0, $s0, $zero
/* 0920 */ lw     $v1, GOT_bss($gp)
/* 0924 */ addiu  $a1, $zero, 0x3
/* 0928 */ addiu  $a2, $zero, 0x3
/* 092C */ lw     $v1, %lo(bss_0)($v1)
/* 0930 */ addiu  $t3, $v1, 0x14
/* 0934 */ sw     $t3, 0x10($sp)
/* 0938 */ lw     $t4, 0x4($v0)
/* 093C */ addiu  $a3, $v1, 0x10
/* 0940 */ lw     $t5, 0x0($t4)
/* 0944 */ lw     $t9, 0x24($t5)
/* 0948 */ jalr   $t9
/* 094C */ nop
/* 0950 */ lh     $t6, 0x9C($s0)
/* 0954 */ lw     $gp, 0x28($sp)
/* 0958 */ beqz   $t6, .L97C
/* 095C */ nop
/* 0960 */ lw     $v1, GOT_bss($gp)
/* 0964 */ lw     $at, GOT_D_8008C958($gp)
/* 0968 */ lw     $v1, %lo(bss_0)($v1)
/* 096C */ lwc1   $f16, 0x0($at)
/* 0970 */ lwc1   $f10, 0x118($v1)
/* 0974 */ add.s  $f18, $f10, $f16
/* 0978 */ swc1   $f18, 0x118($v1)
.L97C:
/* 097C */ lw     $t7, GOT_bss($gp)
/* 0980 */ lui    $at, 0x4120
/* 0984 */ mtc1   $at, $f4
/* 0988 */ lw     $t7, %lo(bss_0)($t7)
/* 098C */ lwc1   $f6, 0x118($t7)
/* 0990 */ c.lt.s $f4, $f6
/* 0994 */ nop
/* 0998 */ bc1f   .L9C4
/* 099C */ nop
/* 09A0 */ lw     $t9, GOT_text($gp)
/* 09A4 */ or     $a0, $s0, $zero
/* 09A8 */ lw     $a1, 0x3C($sp)
/* 09AC */ addiu  $t9, $t9, %lo(camAttentionPlaceBehind)
/* 09B0 */ jalr   $t9
/* 09B4 */ nop
/* 09B8 */ addiu  $t8, $zero, 0x1
/* 09BC */ lw     $gp, 0x28($sp)
/* 09C0 */ sb     $t8, 0x5F($sp)
.L9C4:
/* 09C4 */ lw     $t1, GOT_gDLL_camcontrol($gp)
/* 09C8 */ mtc1   $zero, $f8
/* 09CC */ addiu  $t0, $sp, 0x4C
/* 09D0 */ lw     $t1, 0x0($t1)
/* 09D4 */ sw     $t0, 0x10($sp)
/* 09D8 */ swc1   $f8, 0x14($sp)
/* 09DC */ lw     $t2, 0x0($t1)
/* 09E0 */ or     $a0, $s0, $zero
/* 09E4 */ addiu  $a1, $sp, 0x58
/* 09E8 */ lw     $t9, 0x38($t2)  # gDLL_camcontrol[13]
/* 09EC */ addiu  $a2, $sp, 0x54
/* 09F0 */ addiu  $a3, $sp, 0x50
/* 09F4 */ jalr   $t9
/* 09F8 */ nop
/* 09FC */ lw     $gp, 0x28($sp)
/* 0A00 */ or     $a0, $s0, $zero
/* 0A04 */ lw     $a1, 0x58($sp)
/* 0A08 */ lw     $t9, GOT_text($gp)
/* 0A0C */ lw     $a2, 0x50($sp)
/* 0A10 */ addiu  $t9, $t9, %lo(camAttentionAimYaw)
/* 0A14 */ jalr   $t9
/* 0A18 */ nop
/* 0A1C */ lw     $t4, 0x38($sp)
/* 0A20 */ lw     $t3, 0x3C($sp)
/* 0A24 */ lw     $gp, 0x28($sp)
/* 0A28 */ lw     $t5, 0x4($t4)
/* 0A2C */ or     $a0, $s0, $zero
/* 0A30 */ lw     $a2, 0x4C($sp)
/* 0A34 */ lw     $t6, 0x0($t5)
/* 0A38 */ lw     $a1, 0x10($t3)
/* 0A3C */ lw     $t9, 0x18($t6)
/* 0A40 */ jalr   $t9
/* 0A44 */ nop
/* 0A48 */ lbu    $t7, 0x5F($sp)
/* 0A4C */ lw     $gp, 0x28($sp)
/* 0A50 */ beqz   $t7, .LA94
/* 0A54 */ nop
/* 0A58 */ lw     $t0, GOT_gDLL_camcontrol($gp)
/* 0A5C */ addiu  $t8, $zero, 0xFF
/* 0A60 */ sw     $t8, 0x18($sp)
/* 0A64 */ lw     $t0, 0x0($t0)
/* 0A68 */ sw     $zero, 0x10($sp)
/* 0A6C */ sw     $zero, 0x14($sp)
/* 0A70 */ lw     $t1, 0x0($t0)
/* 0A74 */ addiu  $a0, $zero, 0x54
/* 0A78 */ or     $a1, $zero, $zero
/* 0A7C */ lw     $t9, 0x1C($t1)  # gDLL_camcontrol[6]
/* 0A80 */ addiu  $a2, $zero, 0x1
/* 0A84 */ or     $a3, $zero, $zero
/* 0A88 */ jalr   $t9
/* 0A8C */ nop
/* 0A90 */ lw     $gp, 0x28($sp)
.LA94:
/* 0A94 */ lw     $t9, GOT_text($gp)
/* 0A98 */ or     $a0, $s0, $zero
/* 0A9C */ lw     $a1, 0x3C($sp)
/* 0AA0 */ addiu  $t9, $t9, %lo(camAttentionCheckButtons)
/* 0AA4 */ jalr   $t9
/* 0AA8 */ nop
/* 0AAC */ lw     $gp, 0x28($sp)
.LAB0:
/* 0AB0 */ lw     $ra, 0x2C($sp)
/* 0AB4 */ lw     $s0, 0x24($sp)
/* 0AB8 */ addiu  $sp, $sp, 0x60
/* 0ABC */ jr     $ra
/* 0AC0 */ nop

# Frees the record.
# export 2
glabel camAttentionEnd
/* 0AC4 */ lui    $gp, 0x0
/* 0AC8 */ ori    $gp, $gp, 0x0
/* 0ACC */ nop
/* 0AD0 */ addiu  $sp, $sp, -0x20
/* 0AD4 */ sw     $ra, 0x1C($sp)
/* 0AD8 */ sw     $gp, 0x18($sp)
/* 0ADC */ sw     $a0, 0x20($sp)
/* 0AE0 */ lw     $t9, GOT_mmFree($gp)
/* 0AE4 */ lw     $a0, GOT_bss($gp)
/* 0AE8 */ jalr   $t9
/* 0AEC */ lw     $a0, %lo(bss_0)($a0)
/* 0AF0 */ lw     $gp, 0x18($sp)
/* 0AF4 */ lw     $ra, 0x1C($sp)
/* 0AF8 */ addiu  $sp, $sp, 0x20
/* 0AFC */ jr     $ra
/* 0B00 */ nop

# export 3 (values from camcontrolCallExport3): does nothing
# export 3
glabel camAttentionEmptySetValues
/* 0B04 */ sw     $a0, 0x0($sp)
/* 0B08 */ sw     $a1, 0x4($sp)
/* 0B0C */ jr     $ra
/* 0B10 */ nop

# Changes to target or look mode by the buttons.
glabel camAttentionCheckButtons
/* 0B14 */ lui    $gp, 0x0
/* 0B18 */ ori    $gp, $gp, 0x0
/* 0B1C */ nop
/* 0B20 */ addiu  $sp, $sp, -0x48
/* 0B24 */ sw     $ra, 0x2C($sp)
/* 0B28 */ sw     $gp, 0x28($sp)
/* 0B2C */ sw     $a0, 0x48($sp)
/* 0B30 */ lw     $t6, 0xC0($a1)
/* 0B34 */ bnel   $t6, $zero, .LD64
/* 0B38 */ lw     $ra, 0x2C($sp)
/* 0B3C */ lw     $t9, GOT_joyGetPressed($gp)
/* 0B40 */ or     $a0, $zero, $zero
/* 0B44 */ sw     $a1, 0x4C($sp)
/* 0B48 */ jalr   $t9
/* 0B4C */ nop
/* 0B50 */ lw     $t0, 0x48($sp)
/* 0B54 */ lw     $gp, 0x28($sp)
/* 0B58 */ lw     $a1, 0x4C($sp)
/* 0B5C */ lw     $t7, 0x110($t0)
/* 0B60 */ andi   $a2, $v0, 0xFFFF
/* 0B64 */ bnel   $t7, $zero, .LB80
/* 0B68 */ lbu    $t1, 0x11A($t0)
/* 0B6C */ lh     $t8, 0x6($t0)
/* 0B70 */ andi   $t9, $t8, 0x2
/* 0B74 */ beql   $t9, $zero, .LC6C
/* 0B78 */ andi   $t6, $a2, 0x8
/* 0B7C */ lbu    $t1, 0x11A($t0)
.LB80:
/* 0B80 */ andi   $t2, $t1, 0x2
/* 0B84 */ bnel   $t2, $zero, .LC6C
/* 0B88 */ andi   $t6, $a2, 0x8
/* 0B8C */ lw     $t9, GOT_bitTableGet($gp)
/* 0B90 */ addiu  $a0, $zero, 0x4AD
/* 0B94 */ sw     $a1, 0x4C($sp)
/* 0B98 */ jalr   $t9
/* 0B9C */ sh     $a2, 0x46($sp)
/* 0BA0 */ andi   $v1, $v0, 0xFF
/* 0BA4 */ lw     $gp, 0x28($sp)
/* 0BA8 */ lw     $a1, 0x4C($sp)
/* 0BAC */ lhu    $a2, 0x46($sp)
/* 0BB0 */ bnez   $v1, .LBC4
/* 0BB4 */ lw     $t0, 0x48($sp)
/* 0BB8 */ andi   $t3, $a2, 0x2000
/* 0BBC */ bnel   $t3, $zero, .LBE8
/* 0BC0 */ lh     $t7, 0x44($a1)
.LBC4:
/* 0BC4 */ beqz   $v1, .LBD4
/* 0BC8 */ andi   $t4, $a2, 0x10
/* 0BCC */ bnel   $t4, $zero, .LBE8
/* 0BD0 */ lh     $t7, 0x44($a1)
.LBD4:
/* 0BD4 */ lbu    $t5, 0x11B($t0)
/* 0BD8 */ andi   $t6, $t5, 0x2
/* 0BDC */ beql   $t6, $zero, .LC6C
/* 0BE0 */ andi   $t6, $a2, 0x8
/* 0BE4 */ lh     $t7, 0x44($a1)
.LBE8:
/* 0BE8 */ addiu  $at, $zero, 0x1
/* 0BEC */ bnel   $t7, $at, .LC6C
/* 0BF0 */ andi   $t6, $a2, 0x8
/* 0BF4 */ sh     $a2, 0x46($sp)
/* 0BF8 */ lw     $t8, 0x68($a1)
/* 0BFC */ or     $a0, $a1, $zero
/* 0C00 */ lw     $t9, 0x0($t8)
/* 0C04 */ lw     $t9, 0xF4($t9)
/* 0C08 */ jalr   $t9
/* 0C0C */ nop
/* 0C10 */ lw     $gp, 0x28($sp)
/* 0C14 */ lhu    $a2, 0x46($sp)
/* 0C18 */ beqz   $v0, .LC68
/* 0C1C */ lw     $t0, 0x48($sp)
/* 0C20 */ lw     $t4, GOT_gDLL_camcontrol($gp)
/* 0C24 */ addiu  $t1, $t0, 0x110
/* 0C28 */ addiu  $t2, $zero, 0x3C
/* 0C2C */ lw     $t4, 0x0($t4)
/* 0C30 */ addiu  $t3, $zero, 0xFF
/* 0C34 */ sw     $t3, 0x18($sp)
/* 0C38 */ sw     $t2, 0x14($sp)
/* 0C3C */ sw     $t1, 0x10($sp)
/* 0C40 */ lw     $t5, 0x0($t4)
/* 0C44 */ addiu  $a0, $zero, 0x5B
/* 0C48 */ addiu  $a1, $zero, 0x1
/* 0C4C */ lw     $t9, 0x1C($t5)  # gDLL_camcontrol[6]
/* 0C50 */ or     $a2, $zero, $zero
/* 0C54 */ addiu  $a3, $zero, 0x4
/* 0C58 */ jalr   $t9
/* 0C5C */ nop
/* 0C60 */ b      .LD60
/* 0C64 */ lw     $gp, 0x28($sp)
.LC68:
/* 0C68 */ andi   $t6, $a2, 0x8
.LC6C:
/* 0C6C */ beql   $t6, $zero, .LD64
/* 0C70 */ lw     $ra, 0x2C($sp)
/* 0C74 */ lbu    $t7, 0x11B($t0)
/* 0C78 */ addiu  $t3, $sp, 0x38
/* 0C7C */ addiu  $t4, $zero, 0xFF
/* 0C80 */ andi   $t8, $t7, 0x1
/* 0C84 */ bnel   $t8, $zero, .LD64
/* 0C88 */ lw     $ra, 0x2C($sp)
/* 0C8C */ lw     $v0, GOT_bss($gp)
/* 0C90 */ cfc1   $t1, $31
/* 0C94 */ addiu  $t2, $zero, 0x1
/* 0C98 */ lw     $v0, %lo(bss_0)($v0)
/* 0C9C */ ctc1   $t2, $31
/* 0CA0 */ lui    $at, 0x4F00
/* 0CA4 */ lwc1   $f4, 0x4($v0)
/* 0CA8 */ swc1   $f4, 0x38($sp)
/* 0CAC */ lwc1   $f6, 0x8($v0)
/* 0CB0 */ swc1   $f6, 0x3C($sp)
/* 0CB4 */ lwc1   $f8, 0xC($v0)
/* 0CB8 */ cvt.w.s $f10, $f8
/* 0CBC */ cfc1   $t2, $31
/* 0CC0 */ nop
/* 0CC4 */ andi   $t2, $t2, 0x78
/* 0CC8 */ beql   $t2, $zero, .LD18
/* 0CCC */ mfc1   $t2, $f10
/* 0CD0 */ mtc1   $at, $f10
/* 0CD4 */ addiu  $t2, $zero, 0x1
/* 0CD8 */ sub.s  $f10, $f8, $f10
/* 0CDC */ ctc1   $t2, $31
/* 0CE0 */ nop
/* 0CE4 */ cvt.w.s $f10, $f10
/* 0CE8 */ cfc1   $t2, $31
/* 0CEC */ nop
/* 0CF0 */ andi   $t2, $t2, 0x78
/* 0CF4 */ bnez   $t2, .LD0C
/* 0CF8 */ nop
/* 0CFC */ mfc1   $t2, $f10
/* 0D00 */ lui    $at, 0x8000
/* 0D04 */ b      .LD24
/* 0D08 */ or     $t2, $t2, $at
.LD0C:
/* 0D0C */ b      .LD24
/* 0D10 */ addiu  $t2, $zero, -0x1
/* 0D14 */ mfc1   $t2, $f10
.LD18:
/* 0D18 */ nop
/* 0D1C */ bltz   $t2, .LD0C
/* 0D20 */ nop
.LD24:
/* 0D24 */ lw     $t5, GOT_gDLL_camcontrol($gp)
/* 0D28 */ sh     $t2, 0x40($sp)
/* 0D2C */ sw     $t3, 0x10($sp)
/* 0D30 */ lw     $t5, 0x0($t5)
/* 0D34 */ sw     $zero, 0x14($sp)
/* 0D38 */ sw     $t4, 0x18($sp)
/* 0D3C */ lw     $t9, 0x0($t5)
/* 0D40 */ ctc1   $t1, $31
/* 0D44 */ addiu  $a0, $zero, 0x56
/* 0D48 */ lw     $t9, 0x1C($t9)  # gDLL_camcontrol[6]
/* 0D4C */ addiu  $a1, $zero, 0x1
/* 0D50 */ or     $a2, $zero, $zero
/* 0D54 */ jalr   $t9
/* 0D58 */ addiu  $a3, $zero, 0xC
/* 0D5C */ lw     $gp, 0x28($sp)
.LD60:
/* 0D60 */ lw     $ra, 0x2C($sp)
.LD64:
/* 0D64 */ addiu  $sp, $sp, 0x48
/* 0D68 */ jr     $ra
/* 0D6C */ nop

# Points of an arc between two places.
glabel camAttentionMakeArc
/* 0D70 */ lui    $gp, 0x0
/* 0D74 */ ori    $gp, $gp, 0x0
/* 0D78 */ nop
/* 0D7C */ addiu  $sp, $sp, -0xE8
/* 0D80 */ sw     $s7, 0x6C($sp)
/* 0D84 */ sdc1   $f30, 0x48($sp)
/* 0D88 */ mov.s  $f30, $f12
/* 0D8C */ lh     $s7, 0x102($sp)
/* 0D90 */ sw     $ra, 0x74($sp)
/* 0D94 */ sw     $gp, 0x70($sp)
/* 0D98 */ sw     $s6, 0x68($sp)
/* 0D9C */ sw     $s5, 0x64($sp)
/* 0DA0 */ sw     $s4, 0x60($sp)
/* 0DA4 */ sw     $s3, 0x5C($sp)
/* 0DA8 */ sw     $s2, 0x58($sp)
/* 0DAC */ sw     $s1, 0x54($sp)
/* 0DB0 */ sw     $s0, 0x50($sp)
/* 0DB4 */ sdc1   $f28, 0x40($sp)
/* 0DB8 */ sdc1   $f26, 0x38($sp)
/* 0DBC */ sdc1   $f24, 0x30($sp)
/* 0DC0 */ sdc1   $f22, 0x28($sp)
/* 0DC4 */ sdc1   $f20, 0x20($sp)
/* 0DC8 */ swc1   $f14, 0xEC($sp)
/* 0DCC */ sw     $a2, 0xF0($sp)
/* 0DD0 */ sw     $a3, 0xF4($sp)
/* 0DD4 */ bgez   $s7, .LDEC
/* 0DD8 */ addiu  $a0, $sp, 0xC0
/* 0DDC */ negu   $s2, $s7
/* 0DE0 */ sll    $t6, $s2, 16
/* 0DE4 */ b      .LDF8
/* 0DE8 */ sra    $s2, $t6, 16
.LDEC:
/* 0DEC */ sll    $s2, $s7, 16
/* 0DF0 */ sra    $t8, $s2, 16
/* 0DF4 */ or     $s2, $t8, $zero
.LDF8:
/* 0DF8 */ sll    $a3, $s2, 16
/* 0DFC */ sra    $t9, $a3, 16
/* 0E00 */ or     $a3, $t9, $zero
/* 0E04 */ lw     $t9, GOT_text($gp)
/* 0E08 */ lh     $t0, 0x106($sp)
/* 0E0C */ sh     $zero, 0xB4($sp)
/* 0E10 */ addiu  $t9, $t9, %lo(camAttentionSplitAngle)
/* 0E14 */ addiu  $a1, $sp, 0xB4
/* 0E18 */ or     $a2, $zero, $zero
/* 0E1C */ jalr   $t9
/* 0E20 */ sw     $t0, 0x10($sp)
/* 0E24 */ lwc1   $f4, 0xFC($sp)
/* 0E28 */ lwc1   $f6, 0xF4($sp)
/* 0E2C */ lhu    $t1, 0xB4($sp)
/* 0E30 */ lw     $gp, 0x70($sp)
/* 0E34 */ sub.s  $f20, $f4, $f6
/* 0E38 */ slti   $at, $t1, 0x2
/* 0E3C */ addiu  $s3, $zero, 0x1
/* 0E40 */ addiu  $s4, $zero, 0x3
/* 0E44 */ bnez   $at, .LF38
/* 0E48 */ mov.s  $f24, $f20
/* 0E4C */ lwc1   $f18, 0xF0($sp)
/* 0E50 */ mtc1   $s2, $f16
/* 0E54 */ lwc1   $f14, 0xF8($sp)
/* 0E58 */ lwc1   $f12, 0xEC($sp)
/* 0E5C */ cvt.s.w $f28, $f16
/* 0E60 */ lw     $s2, GOT_bss($gp)
/* 0E64 */ addiu  $s0, $sp, 0xC2
/* 0E68 */ addiu  $s1, $zero, 0xC
/* 0E6C */ addiu  $s6, $sp, 0x94
/* 0E70 */ sub.s  $f22, $f18, $f30
/* 0E74 */ addiu  $s5, $sp, 0xB8
/* 0E78 */ addiu  $s2, $s2, %lo(bss_0)
/* 0E7C */ sub.s  $f26, $f14, $f12
/* 0E80 */ swc1   $f22, 0x94($sp)
.LE84:
/* 0E84 */ swc1   $f20, 0x98($sp)
/* 0E88 */ bgez   $s7, .LE9C
/* 0E8C */ swc1   $f26, 0x9C($sp)
/* 0E90 */ lh     $t2, 0x0($s0)
/* 0E94 */ b      .LEA8
/* 0E98 */ sh     $t2, 0xB8($sp)
.LE9C:
/* 0E9C */ lh     $t3, 0x0($s0)
/* 0EA0 */ negu   $t4, $t3
/* 0EA4 */ sh     $t4, 0xB8($sp)
.LEA8:
/* 0EA8 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0EAC */ sh     $zero, 0xBA($sp)
/* 0EB0 */ sh     $zero, 0xBC($sp)
/* 0EB4 */ or     $a0, $s5, $zero
/* 0EB8 */ jalr   $t9
/* 0EBC */ or     $a1, $s6, $zero
/* 0EC0 */ lwc1   $f4, 0x94($sp)
/* 0EC4 */ lw     $t5, 0x0($s2)
/* 0EC8 */ lw     $gp, 0x70($sp)
/* 0ECC */ add.s  $f6, $f4, $f30
/* 0ED0 */ addu   $t6, $t5, $s1
/* 0ED4 */ addiu  $s3, $s3, 0x1
/* 0ED8 */ addiu  $s0, $s0, 0x2
/* 0EDC */ swc1   $f6, 0x18($t6)
/* 0EE0 */ lh     $t7, -0x2($s0)
/* 0EE4 */ lwc1   $f4, 0xF4($sp)
/* 0EE8 */ lw     $t8, 0x0($s2)
/* 0EEC */ mtc1   $t7, $f8
/* 0EF0 */ addiu  $s4, $s4, 0x1
/* 0EF4 */ addu   $t9, $t8, $s1
/* 0EF8 */ cvt.s.w $f10, $f8
/* 0EFC */ div.s  $f16, $f10, $f28
/* 0F00 */ mul.s  $f18, $f16, $f24
/* 0F04 */ add.s  $f6, $f18, $f4
/* 0F08 */ swc1   $f6, 0x68($t9)
/* 0F0C */ lwc1   $f10, 0xEC($sp)
/* 0F10 */ lwc1   $f8, 0x9C($sp)
/* 0F14 */ lw     $t0, 0x0($s2)
/* 0F18 */ add.s  $f16, $f8, $f10
/* 0F1C */ addu   $t1, $t0, $s1
/* 0F20 */ addiu  $s1, $s1, 0x4
/* 0F24 */ swc1   $f16, 0xB8($t1)
/* 0F28 */ lhu    $t2, 0xB4($sp)
/* 0F2C */ slt    $at, $s3, $t2
/* 0F30 */ bnel   $at, $zero, .LE84
/* 0F34 */ swc1   $f22, 0x94($sp)
.LF38:
/* 0F38 */ lw     $t3, 0x108($sp)
/* 0F3C */ sw     $s4, 0x0($t3)
/* 0F40 */ lw     $ra, 0x74($sp)
/* 0F44 */ ldc1   $f20, 0x20($sp)
/* 0F48 */ ldc1   $f22, 0x28($sp)
/* 0F4C */ ldc1   $f24, 0x30($sp)
/* 0F50 */ ldc1   $f26, 0x38($sp)
/* 0F54 */ ldc1   $f28, 0x40($sp)
/* 0F58 */ ldc1   $f30, 0x48($sp)
/* 0F5C */ lw     $s0, 0x50($sp)
/* 0F60 */ lw     $s1, 0x54($sp)
/* 0F64 */ lw     $s2, 0x58($sp)
/* 0F68 */ lw     $s3, 0x5C($sp)
/* 0F6C */ lw     $s4, 0x60($sp)
/* 0F70 */ lw     $s5, 0x64($sp)
/* 0F74 */ lw     $s6, 0x68($sp)
/* 0F78 */ lw     $s7, 0x6C($sp)
/* 0F7C */ jr     $ra
/* 0F80 */ addiu  $sp, $sp, 0xE8

# Splits an angle into ever smaller steps.
glabel camAttentionSplitAngle
/* 0F84 */ lui    $gp, 0x0
/* 0F88 */ ori    $gp, $gp, 0x0
/* 0F8C */ nop
/* 0F90 */ addiu  $sp, $sp, -0x40
/* 0F94 */ sw     $s3, 0x28($sp)
/* 0F98 */ sw     $s2, 0x24($sp)
/* 0F9C */ sll    $s2, $a2, 16
/* 0FA0 */ sll    $s3, $a3, 16
/* 0FA4 */ sra    $t7, $s3, 16
/* 0FA8 */ sra    $t6, $s2, 16
/* 0FAC */ sw     $s4, 0x2C($sp)
/* 0FB0 */ sw     $s1, 0x20($sp)
/* 0FB4 */ sw     $s0, 0x1C($sp)
/* 0FB8 */ or     $s0, $a1, $zero
/* 0FBC */ or     $s1, $a0, $zero
/* 0FC0 */ lh     $s4, 0x52($sp)
/* 0FC4 */ or     $s2, $t6, $zero
/* 0FC8 */ or     $s3, $t7, $zero
/* 0FCC */ sw     $ra, 0x3C($sp)
/* 0FD0 */ sw     $gp, 0x38($sp)
/* 0FD4 */ sw     $s6, 0x34($sp)
/* 0FD8 */ sw     $s5, 0x30($sp)
/* 0FDC */ sw     $a2, 0x48($sp)
/* 0FE0 */ sw     $a3, 0x4C($sp)
/* 0FE4 */ slt    $at, $s3, $s4
/* 0FE8 */ bnez   $at, .L1058
.LFEC:
/* 0FEC */ sra    $s5, $s3, 1
/* 0FF0 */ sll    $s6, $s5, 16
/* 0FF4 */ sra    $t9, $s6, 16
/* 0FF8 */ or     $s6, $t9, $zero
/* 0FFC */ sll    $a3, $t9, 16
/* 1000 */ lw     $t9, GOT_text($gp)
/* 1004 */ sll    $a2, $s2, 16
/* 1008 */ sra    $t8, $a2, 16
/* 100C */ sra    $t0, $a3, 16
/* 1010 */ addiu  $t9, $t9, %lo(camAttentionSplitAngle)
/* 1014 */ or     $a3, $t0, $zero
/* 1018 */ or     $a2, $t8, $zero
/* 101C */ or     $a0, $s1, $zero
/* 1020 */ or     $a1, $s0, $zero
/* 1024 */ jalr   $t9
/* 1028 */ sw     $s4, 0x10($sp)
/* 102C */ sll    $s3, $s6, 16
/* 1030 */ sll    $t4, $s4, 16
/* 1034 */ sra    $s4, $t4, 16
/* 1038 */ sra    $t3, $s3, 16
/* 103C */ addu   $s2, $s2, $s5
/* 1040 */ slt    $at, $t3, $s4
/* 1044 */ sll    $t1, $s2, 16
/* 1048 */ lw     $gp, 0x38($sp)
/* 104C */ sra    $s2, $t1, 16
/* 1050 */ beqz   $at, .LFEC
/* 1054 */ or     $s3, $t3, $zero
.L1058:
/* 1058 */ lhu    $t6, 0x0($s0)
/* 105C */ sll    $t7, $t6, 1
/* 1060 */ addu   $t8, $s1, $t7
/* 1064 */ sh     $s2, 0x0($t8)
/* 1068 */ lhu    $t9, 0x0($s0)
/* 106C */ addiu  $t0, $t9, 0x1
/* 1070 */ sh     $t0, 0x0($s0)
/* 1074 */ lw     $ra, 0x3C($sp)
/* 1078 */ lw     $s0, 0x1C($sp)
/* 107C */ lw     $s1, 0x20($sp)
/* 1080 */ lw     $s2, 0x24($sp)
/* 1084 */ lw     $s3, 0x28($sp)
/* 1088 */ lw     $s4, 0x2C($sp)
/* 108C */ lw     $s5, 0x30($sp)
/* 1090 */ lw     $s6, 0x34($sp)
/* 1094 */ jr     $ra
/* 1098 */ addiu  $sp, $sp, 0x40

# Turns to the player.
glabel camAttentionAimYaw
/* 109C */ lui    $gp, 0x0
/* 10A0 */ ori    $gp, $gp, 0x0
/* 10A4 */ nop
/* 10A8 */ addiu  $sp, $sp, -0x20
/* 10AC */ mtc1   $a1, $f12
/* 10B0 */ mtc1   $a2, $f14
/* 10B4 */ sw     $ra, 0x1C($sp)
/* 10B8 */ sw     $gp, 0x18($sp)
/* 10BC */ sw     $a0, 0x20($sp)
/* 10C0 */ lw     $t9, GOT_arctan2f($gp)
/* 10C4 */ jalr   $t9
/* 10C8 */ nop
/* 10CC */ lw     $a1, 0x20($sp)
/* 10D0 */ negu   $t6, $v0
/* 10D4 */ ori    $at, $zero, 0x8000
/* 10D8 */ lh     $a0, 0x0($a1)
/* 10DC */ lw     $gp, 0x18($sp)
/* 10E0 */ andi   $t7, $a0, 0xFFFF
/* 10E4 */ subu   $v1, $t6, $t7
/* 10E8 */ addu   $v1, $v1, $at
/* 10EC */ ori    $at, $zero, 0x8001
/* 10F0 */ slt    $at, $v1, $at
/* 10F4 */ bnez   $at, .L1104
/* 10F8 */ lui    $at, 0xFFFF
/* 10FC */ ori    $at, $at, 0x1
/* 1100 */ addu   $v1, $v1, $at
.L1104:
/* 1104 */ slti   $at, $v1, -0x8000
/* 1108 */ beqz   $at, .L1114
/* 110C */ ori    $at, $zero, 0xFFFF
/* 1110 */ addu   $v1, $v1, $at
.L1114:
/* 1114 */ addu   $t8, $a0, $v1
/* 1118 */ sh     $t8, 0x0($a1)
/* 111C */ lw     $ra, 0x1C($sp)
/* 1120 */ addiu  $sp, $sp, 0x20
/* 1124 */ jr     $ra
/* 1128 */ nop

# Next place on the arc.
glabel camAttentionFollowArc
/* 112C */ lui    $gp, 0x0
/* 1130 */ ori    $gp, $gp, 0x0
/* 1134 */ nop
/* 1138 */ addiu  $sp, $sp, -0x160
/* 113C */ sw     $ra, 0x24($sp)
/* 1140 */ sw     $gp, 0x20($sp)
/* 1144 */ sw     $s0, 0x1C($sp)
/* 1148 */ sw     $a0, 0x160($sp)
/* 114C */ sw     $a1, 0x164($sp)
/* 1150 */ sw     $a2, 0x168($sp)
/* 1154 */ sw     $a3, 0x16C($sp)
/* 1158 */ lw     $t9, GOT_bzero($gp)
/* 115C */ addiu  $a0, $sp, 0x34
/* 1160 */ addiu  $a1, $zero, 0x11C
/* 1164 */ jalr   $t9
/* 1168 */ nop
/* 116C */ lw     $gp, 0x20($sp)
/* 1170 */ lw     $t9, 0x164($sp)
/* 1174 */ lw     $t4, 0x16C($sp)
/* 1178 */ lw     $s0, GOT_bss($gp)
/* 117C */ lw     $t5, GOT_gDLL_camcontrol($gp)
/* 1180 */ addiu  $s0, $s0, %lo(bss_0)
/* 1184 */ lw     $t0, 0x0($s0)
/* 1188 */ lw     $t5, 0x0($t5)
/* 118C */ lw     $t6, 0x1AC($t0)
/* 1190 */ sll    $t7, $t6, 2
/* 1194 */ addu   $t8, $t0, $t7
/* 1198 */ lwc1   $f4, 0x10($t8)
/* 119C */ swc1   $f4, 0x40($sp)
/* 11A0 */ lwc1   $f6, 0x0($t9)
/* 11A4 */ lwc1   $f10, 0x40($sp)
/* 11A8 */ swc1   $f6, 0x44($sp)
/* 11AC */ lw     $t1, 0x1AC($t0)
/* 11B0 */ sll    $t2, $t1, 2
/* 11B4 */ addu   $t3, $t0, $t2
/* 11B8 */ lwc1   $f8, 0xB0($t3)
/* 11BC */ sw     $t4, 0xD4($sp)
/* 11C0 */ swc1   $f6, 0xDC($sp)
/* 11C4 */ swc1   $f8, 0x48($sp)
/* 11C8 */ lwc1   $f16, 0x48($sp)
/* 11CC */ swc1   $f10, 0xD8($sp)
/* 11D0 */ swc1   $f16, 0xE0($sp)
/* 11D4 */ lw     $t6, 0x0($t5)
/* 11D8 */ lw     $t9, 0x18($t6)  # gDLL_camcontrol[5]
/* 11DC */ jalr   $t9
/* 11E0 */ nop
/* 11E4 */ sw     $v0, 0x150($sp)
/* 11E8 */ lw     $t7, 0x4($v0)
/* 11EC */ lw     $gp, 0x20($sp)
/* 11F0 */ addiu  $a0, $sp, 0x34
/* 11F4 */ lw     $t8, 0x0($t7)
/* 11F8 */ lw     $a1, 0x16C($sp)
/* 11FC */ lw     $t9, 0x14($t8)
/* 1200 */ jalr   $t9
/* 1204 */ nop
/* 1208 */ lw     $t0, 0x0($s0)
/* 120C */ lw     $t2, 0x150($sp)
/* 1210 */ lw     $gp, 0x20($sp)
/* 1214 */ addiu  $t1, $t0, 0x14
/* 1218 */ sw     $t1, 0x10($sp)
/* 121C */ lw     $t3, 0x4($t2)
/* 1220 */ addiu  $a0, $sp, 0x34
/* 1224 */ addiu  $a1, $zero, 0x1
/* 1228 */ lw     $t4, 0x0($t3)
/* 122C */ addiu  $a2, $zero, 0x3
/* 1230 */ addiu  $a3, $t0, 0x10
/* 1234 */ lw     $t9, 0x24($t4)
/* 1238 */ jalr   $t9
/* 123C */ nop
/* 1240 */ lw     $t0, 0x0($s0)
/* 1244 */ mtc1   $zero, $f12
/* 1248 */ lw     $gp, 0x20($sp)
/* 124C */ lw     $v0, 0x1AC($t0)
/* 1250 */ addiu  $v1, $v0, -0x3
/* 1254 */ slt    $at, $v1, $v0
/* 1258 */ beqz   $at, .L1298
/* 125C */ sll    $v0, $v1, 2
/* 1260 */ lwc1   $f18, 0x40($sp)
.L1264:
/* 1264 */ addu   $t5, $t0, $v0
/* 1268 */ addiu  $v1, $v1, 0x1
/* 126C */ swc1   $f18, 0x18($t5)
/* 1270 */ lw     $t6, 0x0($s0)
/* 1274 */ lwc1   $f4, 0x48($sp)
/* 1278 */ addu   $t7, $t6, $v0
/* 127C */ swc1   $f4, 0xB8($t7)
/* 1280 */ lw     $t0, 0x0($s0)
/* 1284 */ addiu  $v0, $v0, 0x4
/* 1288 */ lw     $t8, 0x1AC($t0)
/* 128C */ slt    $at, $v1, $t8
/* 1290 */ bnel   $at, $zero, .L1264
/* 1294 */ lwc1   $f18, 0x40($sp)
.L1298:
/* 1298 */ lwc1   $f0, 0x128($t0)
/* 129C */ lui    $at, 0x3F80
/* 12A0 */ c.eq.s $f12, $f0
/* 12A4 */ nop
/* 12A8 */ bc1tl  .L12C0
/* 12AC */ mov.s  $f2, $f12
/* 12B0 */ lwc1   $f8, 0x124($t0)
/* 12B4 */ b      .L12C0
/* 12B8 */ div.s  $f2, $f8, $f0
/* 12BC */ mov.s  $f2, $f12
.L12C0:
/* 12C0 */ mtc1   $at, $f0
/* 12C4 */ nop
/* 12C8 */ c.lt.s $f0, $f2
/* 12CC */ nop
/* 12D0 */ bc1fl  .L12E4
/* 12D4 */ c.lt.s $f2, $f12
/* 12D8 */ b      .L12F4
/* 12DC */ mov.s  $f2, $f0
/* 12E0 */ c.lt.s $f2, $f12
.L12E4:
/* 12E4 */ nop
/* 12E8 */ bc1f   .L12F4
/* 12EC */ nop
/* 12F0 */ mov.s  $f2, $f12
.L12F4:
/* 12F4 */ lw     $t9, GOT_curveEvalHermite($gp)
/* 12F8 */ mfc1   $a1, $f2
/* 12FC */ addiu  $a0, $t0, 0x108
/* 1300 */ jalr   $t9
/* 1304 */ or     $a2, $zero, $zero
/* 1308 */ lw     $gp, 0x20($sp)
/* 130C */ mov.s  $f2, $f0
/* 1310 */ lw     $at, GOT_ro($gp)
/* 1314 */ lwc1   $f12, %lo(ro_34)($at)
/* 1318 */ c.lt.s $f0, $f12
/* 131C */ nop
/* 1320 */ bc1f   .L132C
/* 1324 */ nop
/* 1328 */ mov.s  $f2, $f12
.L132C:
/* 132C */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 1330 */ lw     $a0, 0x0($s0)
/* 1334 */ mfc1   $a1, $f2
/* 1338 */ jalr   $t9
/* 133C */ addiu  $a0, $a0, 0x11C
/* 1340 */ lw     $t1, 0x0($s0)
/* 1344 */ lw     $t2, 0x160($sp)
/* 1348 */ lw     $gp, 0x20($sp)
/* 134C */ lwc1   $f10, 0x184($t1)
/* 1350 */ swc1   $f10, 0x0($t2)
/* 1354 */ lw     $t3, 0x0($s0)
/* 1358 */ lw     $t4, 0x168($sp)
/* 135C */ lwc1   $f6, 0x18C($t3)
/* 1360 */ swc1   $f6, 0x0($t4)
/* 1364 */ lw     $ra, 0x24($sp)
/* 1368 */ lw     $s0, 0x1C($sp)
/* 136C */ jr     $ra
/* 1370 */ addiu  $sp, $sp, 0x160

# Puts the camera behind the player, with a test against walls.
glabel camAttentionPlaceBehind
/* 1374 */ lui    $gp, 0x0
/* 1378 */ ori    $gp, $gp, 0x0
/* 137C */ nop
/* 1380 */ addiu  $sp, $sp, -0xD8
/* 1384 */ sw     $s0, 0x1C($sp)
/* 1388 */ or     $s0, $a1, $zero
/* 138C */ sw     $ra, 0x24($sp)
/* 1390 */ sw     $gp, 0x20($sp)
/* 1394 */ sw     $a0, 0xD8($sp)
/* 1398 */ lw     $t9, GOT_sinCosF_A($gp)
/* 139C */ lh     $a0, 0x0($s0)
/* 13A0 */ jalr   $t9
/* 13A4 */ nop
/* 13A8 */ lw     $gp, 0x20($sp)
/* 13AC */ swc1   $f0, 0xD0($sp)
/* 13B0 */ lh     $a0, 0x0($s0)
/* 13B4 */ lw     $t9, GOT_sinCosF_B($gp)
/* 13B8 */ jalr   $t9
/* 13BC */ nop
/* 13C0 */ lw     $gp, 0x20($sp)
/* 13C4 */ swc1   $f0, 0xCC($sp)
/* 13C8 */ lw     $v0, GOT_bss($gp)
/* 13CC */ lw     $t9, GOT_sqrtf($gp)
/* 13D0 */ lw     $v0, %lo(bss_0)($v0)
/* 13D4 */ lwc1   $f2, 0x4($v0)
/* 13D8 */ lwc1   $f14, 0x8($v0)
/* 13DC */ mul.s  $f4, $f2, $f2
/* 13E0 */ nop
/* 13E4 */ mul.s  $f6, $f14, $f14
/* 13E8 */ jalr   $t9
/* 13EC */ sub.s  $f12, $f4, $f6
/* 13F0 */ lwc1   $f10, 0xD0($sp)
/* 13F4 */ lw     $gp, 0x20($sp)
/* 13F8 */ lwc1   $f8, 0x18($s0)
/* 13FC */ mul.s  $f16, $f10, $f0
/* 1400 */ lw     $v0, GOT_bss($gp)
/* 1404 */ lw     $t9, GOT_geomBoxOfSpheres($gp)
/* 1408 */ lui    $at, 0x4090
/* 140C */ lw     $v0, %lo(bss_0)($v0)
/* 1410 */ addiu  $t6, $zero, -0x1
/* 1414 */ addiu  $t7, $zero, 0x3
/* 1418 */ add.s  $f18, $f8, $f16
/* 141C */ addiu  $t8, $zero, 0x1
/* 1420 */ addiu  $a0, $sp, 0x9C
/* 1424 */ addiu  $a1, $sp, 0xC0
/* 1428 */ swc1   $f18, 0xB4($sp)
/* 142C */ lwc1   $f4, 0x1C($s0)
/* 1430 */ lwc1   $f6, 0xC($v0)
/* 1434 */ lwc1   $f8, 0x8($v0)
/* 1438 */ addiu  $a2, $sp, 0xB4
/* 143C */ add.s  $f10, $f4, $f6
/* 1440 */ lwc1   $f4, 0xCC($sp)
/* 1444 */ addiu  $a3, $sp, 0x70
/* 1448 */ add.s  $f16, $f10, $f8
/* 144C */ mul.s  $f6, $f4, $f0
/* 1450 */ swc1   $f16, 0xB8($sp)
/* 1454 */ lwc1   $f18, 0x20($s0)
/* 1458 */ add.s  $f10, $f18, $f6
/* 145C */ mtc1   $at, $f18
/* 1460 */ swc1   $f10, 0xBC($sp)
/* 1464 */ lwc1   $f8, 0x18($s0)
/* 1468 */ swc1   $f16, 0xC4($sp)
/* 146C */ swc1   $f8, 0xC0($sp)
/* 1470 */ lwc1   $f4, 0x20($s0)
/* 1474 */ sb     $t6, 0x80($sp)
/* 1478 */ sb     $t7, 0x84($sp)
/* 147C */ sw     $t8, 0x10($sp)
/* 1480 */ swc1   $f18, 0x70($sp)
/* 1484 */ jalr   $t9
/* 1488 */ swc1   $f4, 0xC8($sp)
/* 148C */ lw     $gp, 0x20($sp)
/* 1490 */ or     $a0, $s0, $zero
/* 1494 */ addiu  $a1, $sp, 0x9C
/* 1498 */ lw     $t9, GOT_hitTrackCollect($gp)
/* 149C */ or     $a2, $zero, $zero
/* 14A0 */ jalr   $t9
/* 14A4 */ nop
/* 14A8 */ lw     $gp, 0x20($sp)
/* 14AC */ addiu  $t9, $sp, 0x30
/* 14B0 */ sw     $t9, 0x10($sp)
/* 14B4 */ lw     $t9, GOT_hitTrackMoveSpheres($gp)
/* 14B8 */ or     $a0, $s0, $zero
/* 14BC */ addiu  $a1, $sp, 0xC0
/* 14C0 */ addiu  $a2, $sp, 0xB4
/* 14C4 */ addiu  $a3, $zero, 0x1
/* 14C8 */ jalr   $t9
/* 14CC */ sw     $zero, 0x14($sp)
/* 14D0 */ lw     $v0, 0xD8($sp)
/* 14D4 */ lwc1   $f6, 0xB4($sp)
/* 14D8 */ lw     $gp, 0x20($sp)
/* 14DC */ swc1   $f6, 0xC($v0)
/* 14E0 */ lwc1   $f10, 0xB8($sp)
/* 14E4 */ swc1   $f10, 0x10($v0)
/* 14E8 */ lwc1   $f8, 0xBC($sp)
/* 14EC */ swc1   $f8, 0x14($v0)
/* 14F0 */ lw     $ra, 0x24($sp)
/* 14F4 */ lw     $s0, 0x1C($sp)
/* 14F8 */ jr     $ra
/* 14FC */ addiu  $sp, $sp, 0xD8

dll_rodata
ro_0:
    .asciz " ERROR: Attention cam given NULL data \n"
    .balign 4
ro_28:
    .word 0x43360A3D  # 182.04f
ro_2C:
    .word 0xC7C35000  # -100000f
ro_30:
    .word 0x47C35000  # 100000f
ro_34:
    .word 0x3E4CCCCD  # 0.2f
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x10
