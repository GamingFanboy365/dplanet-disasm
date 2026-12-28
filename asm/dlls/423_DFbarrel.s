# DLL 423 (id 0x80D6): DFbarrel (objects: DFbarrel)
# text 0xBB0, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DFbarrel_ctor
dll_dtor   DFbarrel_dtor
dll_export DFbarrel_setup  # 0
dll_export DFbarrel_control  # 1
dll_export DFbarrel_update  # 2
dll_export DFbarrel_print  # 3
dll_export DFbarrel_free  # 4
dll_export DFbarrel_getModelFlags  # 5
dll_export DFbarrel_getStateSize  # 6
dll_header_end

dll_got
got_import objAddToGroup, 0x10
got_import gDLL_carryable, 0x14
got_import trackFindBlock, 0x18
got_import func_800267A4, 0x1C
got_import objDelete, 0x20
got_import objDrawModel, 0x24
got_import objRemoveFromGroup, 0x28
got_import objGetGroup, 0x2C
got_import sqrtf, 0x30
got_import sinCosF_A, 0x34
got_import sinCosF_B, 0x38
got_import D_8008C958, 0x3C
got_import hitTrackGetHeights, 0x40
got_import objMove, 0x44
got_import hitLinesMove, 0x48
got_import objGetHit, 0x4C
got_import gDLL_amsfx, 0x50
got_import objSetHitRadius, 0x54
got_import objSetAttack, 0x58
got_import objNewPlacement, 0x5C
got_import objCreate, 0x60
got_import gDLL_partfx, 0x64
got_import objFindNearestInGroup, 0x68
got_import bitTableSet, 0x6C
dll_gp_relocs
    .word DFbarrel_setup
    .word DFbarrel_control
    .word DFbarrel_print
    .word DFbarrel_free
    .word DFbarrel_updateFloating
    .word DFbarrel_checkHits
dll_data_relocs
dll_got_end

dll_text

glabel DFbarrel_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFbarrel_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFbarrel_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x24($sp)
/* 0034 */ sw     $a2, 0x28($sp)
/* 0038 */ lw     $t9, GOT_objAddToGroup($gp)
/* 003C */ addiu  $a1, $zero, 0x1B
/* 0040 */ sw     $a0, 0x20($sp)
/* 0044 */ jalr   $t9
/* 0048 */ nop
/* 004C */ lw     $a0, 0x20($sp)
/* 0050 */ lw     $t6, 0x24($sp)
/* 0054 */ lw     $gp, 0x18($sp)
/* 0058 */ lhu    $t9, 0xB0($a0)
/* 005C */ lbu    $t7, 0x1A($t6)
/* 0060 */ lw     $t1, GOT_gDLL_carryable($gp)
/* 0064 */ ori    $t0, $t9, 0x2000
/* 0068 */ sll    $t8, $t7, 8
/* 006C */ sh     $t8, 0x0($a0)
/* 0070 */ sh     $t0, 0xB0($a0)
/* 0074 */ lw     $t1, 0x0($t1)
/* 0078 */ addiu  $a2, $zero, 0x21
/* 007C */ lw     $a1, 0xB8($a0)
/* 0080 */ lw     $t2, 0x0($t1)
/* 0084 */ lw     $t9, 0x4($t2)  # gDLL_carryable[0]
/* 0088 */ jalr   $t9
/* 008C */ nop
/* 0090 */ lw     $gp, 0x18($sp)
/* 0094 */ lw     $ra, 0x1C($sp)
/* 0098 */ addiu  $sp, $sp, 0x20
/* 009C */ jr     $ra
/* 00A0 */ nop

# export 1
glabel DFbarrel_control
/* 00A4 */ lui    $gp, 0x0
/* 00A8 */ ori    $gp, $gp, 0x0
/* 00AC */ nop
/* 00B0 */ addiu  $sp, $sp, -0x28
/* 00B4 */ sw     $s0, 0x14($sp)
/* 00B8 */ or     $s0, $a0, $zero
/* 00BC */ sw     $ra, 0x1C($sp)
/* 00C0 */ sw     $gp, 0x18($sp)
/* 00C4 */ lw     $t9, GOT_trackFindBlock($gp)
/* 00C8 */ lw     $a1, 0xB8($s0)
/* 00CC */ lwc1   $f12, 0xC($s0)
/* 00D0 */ lwc1   $f14, 0x10($s0)
/* 00D4 */ lw     $a2, 0x14($s0)
/* 00D8 */ jalr   $t9
/* 00DC */ sw     $a1, 0x24($sp)
/* 00E0 */ addiu  $at, $zero, -0x1
/* 00E4 */ lw     $gp, 0x18($sp)
/* 00E8 */ beq    $v0, $at, .L1BC
/* 00EC */ lw     $a1, 0x24($sp)
/* 00F0 */ lbu    $v1, 0xB($a1)
/* 00F4 */ addiu  $at, $zero, 0x1
/* 00F8 */ beqz   $v1, .L118
/* 00FC */ nop
/* 0100 */ beq    $v1, $at, .L170
/* 0104 */ addiu  $at, $zero, 0x14
/* 0108 */ beq    $v1, $at, .L1A8
/* 010C */ addiu  $t2, $v1, 0x1
/* 0110 */ b      .L1A8
/* 0114 */ sb     $t2, 0xB($a1)
.L118:
/* 0118 */ lw     $t6, GOT_gDLL_carryable($gp)
/* 011C */ or     $a0, $s0, $zero
/* 0120 */ lw     $t6, 0x0($t6)
/* 0124 */ lw     $t7, 0x0($t6)
/* 0128 */ lw     $t9, 0x8($t7)  # gDLL_carryable[1]
/* 012C */ jalr   $t9
/* 0130 */ nop
/* 0134 */ bnez   $v0, .L1BC
/* 0138 */ lw     $gp, 0x18($sp)
/* 013C */ lw     $t9, GOT_text($gp)
/* 0140 */ or     $a0, $s0, $zero
/* 0144 */ addiu  $t9, $t9, %lo(DFbarrel_updateFloating)
/* 0148 */ jalr   $t9
/* 014C */ nop
/* 0150 */ lw     $gp, 0x18($sp)
/* 0154 */ or     $a0, $s0, $zero
/* 0158 */ lw     $t9, GOT_text($gp)
/* 015C */ addiu  $t9, $t9, %lo(DFbarrel_checkHits)
/* 0160 */ jalr   $t9
/* 0164 */ nop
/* 0168 */ b      .L1BC
/* 016C */ lw     $gp, 0x18($sp)
.L170:
/* 0170 */ lw     $t9, GOT_func_800267A4($gp)
/* 0174 */ or     $a0, $s0, $zero
/* 0178 */ sw     $a1, 0x24($sp)
/* 017C */ jalr   $t9
/* 0180 */ nop
/* 0184 */ lbu    $t8, 0xAF($s0)
/* 0188 */ lw     $a1, 0x24($sp)
/* 018C */ lw     $gp, 0x18($sp)
/* 0190 */ ori    $t0, $t8, 0x8
/* 0194 */ sb     $t0, 0xAF($s0)
/* 0198 */ addiu  $t1, $zero, 0x14
/* 019C */ b      .L1BC
/* 01A0 */ sb     $t1, 0xB($a1)
/* 01A4 */ sb     $t2, 0xB($a1)
.L1A8:
/* 01A8 */ lw     $t9, GOT_objDelete($gp)
/* 01AC */ or     $a0, $s0, $zero
/* 01B0 */ jalr   $t9
/* 01B4 */ nop
/* 01B8 */ lw     $gp, 0x18($sp)
.L1BC:
/* 01BC */ lw     $ra, 0x1C($sp)
/* 01C0 */ lw     $s0, 0x14($sp)
/* 01C4 */ addiu  $sp, $sp, 0x28
/* 01C8 */ jr     $ra
/* 01CC */ nop

# export 2
glabel DFbarrel_update
/* 01D0 */ sw     $a0, 0x0($sp)
/* 01D4 */ jr     $ra
/* 01D8 */ nop

# export 3
glabel DFbarrel_print
/* 01DC */ lui    $gp, 0x0
/* 01E0 */ ori    $gp, $gp, 0x0
/* 01E4 */ nop
/* 01E8 */ addiu  $sp, $sp, -0x28
/* 01EC */ sw     $ra, 0x24($sp)
/* 01F0 */ sw     $gp, 0x20($sp)
/* 01F4 */ sw     $a1, 0x2C($sp)
/* 01F8 */ sw     $a2, 0x30($sp)
/* 01FC */ sw     $a3, 0x34($sp)
/* 0200 */ lw     $v0, 0xB8($a0)
/* 0204 */ lbu    $t6, 0xB($v0)
/* 0208 */ bnel   $t6, $zero, .L26C
/* 020C */ lw     $ra, 0x24($sp)
/* 0210 */ lw     $t7, GOT_gDLL_carryable($gp)
/* 0214 */ sw     $a0, 0x28($sp)
/* 0218 */ lb     $a1, 0x3F($sp)
/* 021C */ lw     $t7, 0x0($t7)
/* 0220 */ lw     $t8, 0x0($t7)
/* 0224 */ lw     $t9, 0xC($t8)  # gDLL_carryable[2]
/* 0228 */ jalr   $t9
/* 022C */ nop
/* 0230 */ lw     $gp, 0x20($sp)
/* 0234 */ beqz   $v0, .L268
/* 0238 */ lw     $a0, 0x28($sp)
/* 023C */ lw     $t9, GOT_objDrawModel($gp)
/* 0240 */ lui    $at, 0x3F80
/* 0244 */ mtc1   $at, $f4
/* 0248 */ lw     $t0, 0x38($sp)
/* 024C */ lw     $a1, 0x2C($sp)
/* 0250 */ lw     $a2, 0x30($sp)
/* 0254 */ lw     $a3, 0x34($sp)
/* 0258 */ sw     $t0, 0x10($sp)
/* 025C */ jalr   $t9
/* 0260 */ swc1   $f4, 0x14($sp)
/* 0264 */ lw     $gp, 0x20($sp)
.L268:
/* 0268 */ lw     $ra, 0x24($sp)
.L26C:
/* 026C */ addiu  $sp, $sp, 0x28
/* 0270 */ jr     $ra
/* 0274 */ nop

# export 4
glabel DFbarrel_free
/* 0278 */ lui    $gp, 0x0
/* 027C */ ori    $gp, $gp, 0x0
/* 0280 */ nop
/* 0284 */ addiu  $sp, $sp, -0x20
/* 0288 */ sw     $ra, 0x1C($sp)
/* 028C */ sw     $gp, 0x18($sp)
/* 0290 */ sw     $a0, 0x20($sp)
/* 0294 */ sw     $a1, 0x24($sp)
/* 0298 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 029C */ lw     $a0, 0x20($sp)
/* 02A0 */ addiu  $a1, $zero, 0x1B
/* 02A4 */ jalr   $t9
/* 02A8 */ nop
/* 02AC */ lw     $gp, 0x18($sp)
/* 02B0 */ lw     $a0, 0x20($sp)
/* 02B4 */ lw     $t6, GOT_gDLL_carryable($gp)
/* 02B8 */ lw     $t6, 0x0($t6)
/* 02BC */ lw     $t7, 0x0($t6)
/* 02C0 */ lw     $t9, 0x10($t7)  # gDLL_carryable[3]
/* 02C4 */ jalr   $t9
/* 02C8 */ nop
/* 02CC */ lw     $gp, 0x18($sp)
/* 02D0 */ lw     $ra, 0x1C($sp)
/* 02D4 */ addiu  $sp, $sp, 0x20
/* 02D8 */ jr     $ra
/* 02DC */ nop

# export 5
glabel DFbarrel_getModelFlags
/* 02E0 */ sw     $a0, 0x0($sp)
/* 02E4 */ or     $v0, $zero, $zero
/* 02E8 */ jr     $ra
/* 02EC */ nop

# export 6
glabel DFbarrel_getStateSize
/* 02F0 */ sw     $a0, 0x0($sp)
/* 02F4 */ sw     $a1, 0x4($sp)
/* 02F8 */ addiu  $v0, $zero, 0x24
/* 02FC */ jr     $ra
/* 0300 */ nop

# Drifts with the DFriverflow currents, floats on water and is stopped by hit lines.
glabel DFbarrel_updateFloating
/* 0304 */ lui    $gp, 0x0
/* 0308 */ ori    $gp, $gp, 0x0
/* 030C */ nop
/* 0310 */ addiu  $sp, $sp, -0xA8
/* 0314 */ sw     $s3, 0x40($sp)
/* 0318 */ mtc1   $zero, $f0
/* 031C */ or     $s3, $a0, $zero
/* 0320 */ sw     $ra, 0x4C($sp)
/* 0324 */ sw     $gp, 0x48($sp)
/* 0328 */ sw     $s4, 0x44($sp)
/* 032C */ sw     $s2, 0x3C($sp)
/* 0330 */ sw     $s1, 0x38($sp)
/* 0334 */ sw     $s0, 0x34($sp)
/* 0338 */ sdc1   $f20, 0x28($sp)
/* 033C */ lw     $s4, 0xB8($s3)
/* 0340 */ addiu  $a0, $zero, 0x16
/* 0344 */ addiu  $a1, $sp, 0x98
/* 0348 */ swc1   $f0, 0x14($s4)
/* 034C */ swc1   $f0, 0x10($s4)
/* 0350 */ lw     $t9, GOT_objGetGroup($gp)
/* 0354 */ jalr   $t9
/* 0358 */ nop
/* 035C */ lw     $t6, 0x98($sp)
/* 0360 */ lw     $gp, 0x48($sp)
/* 0364 */ or     $s2, $zero, $zero
/* 0368 */ blez   $t6, .L4B0
/* 036C */ or     $s1, $v0, $zero
/* 0370 */ lw     $s0, 0x0($s1)
.L374:
/* 0374 */ lwc1   $f6, 0x10($s3)
/* 0378 */ lui    $at, 0x4348
/* 037C */ lwc1   $f4, 0x10($s0)
/* 0380 */ mtc1   $at, $f8
/* 0384 */ lui    $at, 0xC348
/* 0388 */ sub.s  $f0, $f4, $f6
/* 038C */ c.le.s $f0, $f8
/* 0390 */ nop
/* 0394 */ bc1fl  .L49C
/* 0398 */ lw     $t9, 0x98($sp)
/* 039C */ mtc1   $at, $f10
/* 03A0 */ nop
/* 03A4 */ c.le.s $f10, $f0
/* 03A8 */ nop
/* 03AC */ bc1fl  .L49C
/* 03B0 */ lw     $t9, 0x98($sp)
/* 03B4 */ lwc1   $f4, 0xC($s0)
/* 03B8 */ lwc1   $f6, 0xC($s3)
/* 03BC */ lwc1   $f8, 0x14($s0)
/* 03C0 */ lwc1   $f10, 0x14($s3)
/* 03C4 */ sub.s  $f20, $f4, $f6
/* 03C8 */ lw     $t9, GOT_sqrtf($gp)
/* 03CC */ sub.s  $f0, $f8, $f10
/* 03D0 */ mul.s  $f4, $f20, $f20
/* 03D4 */ nop
/* 03D8 */ mul.s  $f6, $f0, $f0
/* 03DC */ jalr   $t9
/* 03E0 */ add.s  $f12, $f4, $f6
/* 03E4 */ lw     $t7, 0x4C($s0)
/* 03E8 */ lw     $gp, 0x48($sp)
/* 03EC */ mov.s  $f20, $f0
/* 03F0 */ lbu    $t8, 0x19($t7)
/* 03F4 */ lui    $at, 0x4F80
/* 03F8 */ mtc1   $t8, $f8
/* 03FC */ bgez   $t8, .L410
/* 0400 */ cvt.s.w $f10, $f8
/* 0404 */ mtc1   $at, $f4
/* 0408 */ nop
/* 040C */ add.s  $f10, $f10, $f4
.L410:
/* 0410 */ lui    $at, 0x3FC0
/* 0414 */ mtc1   $at, $f6
/* 0418 */ nop
/* 041C */ mul.s  $f2, $f10, $f6
/* 0420 */ c.lt.s $f0, $f2
/* 0424 */ nop
/* 0428 */ bc1fl  .L49C
/* 042C */ lw     $t9, 0x98($sp)
/* 0430 */ sub.s  $f8, $f2, $f20
/* 0434 */ lui    $at, 0x4120
/* 0438 */ mtc1   $at, $f10
/* 043C */ lwc1   $f4, 0x8($s0)
/* 0440 */ div.s  $f20, $f8, $f2
/* 0444 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0448 */ lh     $a0, 0x0($s0)
/* 044C */ mul.s  $f6, $f4, $f10
/* 0450 */ nop
/* 0454 */ mul.s  $f20, $f20, $f6
/* 0458 */ jalr   $t9
/* 045C */ nop
/* 0460 */ mul.s  $f4, $f0, $f20
/* 0464 */ lwc1   $f8, 0x10($s4)
/* 0468 */ lw     $gp, 0x48($sp)
/* 046C */ add.s  $f10, $f8, $f4
/* 0470 */ swc1   $f10, 0x10($s4)
/* 0474 */ lw     $t9, GOT_sinCosF_B($gp)
/* 0478 */ lh     $a0, 0x0($s0)
/* 047C */ jalr   $t9
/* 0480 */ nop
/* 0484 */ mul.s  $f8, $f0, $f20
/* 0488 */ lwc1   $f6, 0x14($s4)
/* 048C */ lw     $gp, 0x48($sp)
/* 0490 */ add.s  $f4, $f6, $f8
/* 0494 */ swc1   $f4, 0x14($s4)
/* 0498 */ lw     $t9, 0x98($sp)
.L49C:
/* 049C */ addiu  $s2, $s2, 0x1
/* 04A0 */ addiu  $s1, $s1, 0x4
/* 04A4 */ slt    $at, $s2, $t9
/* 04A8 */ bnel   $at, $zero, .L374
/* 04AC */ lw     $s0, 0x0($s1)
.L4B0:
/* 04B0 */ lw     $t0, 0x98($sp)
/* 04B4 */ beql   $t0, $zero, .L5BC
/* 04B8 */ lwc1   $f10, 0x28($s3)
/* 04BC */ mtc1   $t0, $f6
/* 04C0 */ lwc1   $f10, 0x10($s4)
/* 04C4 */ lw     $at, GOT_ro($gp)
/* 04C8 */ cvt.s.w $f8, $f6
/* 04CC */ lwc1   $f6, 0x14($s4)
/* 04D0 */ lwc1   $f14, %lo(ro_0)($at)
/* 04D4 */ lw     $at, GOT_ro($gp)
/* 04D8 */ div.s  $f4, $f10, $f8
/* 04DC */ lwc1   $f16, %lo(ro_4)($at)
/* 04E0 */ swc1   $f4, 0x10($s4)
/* 04E4 */ lw     $t1, 0x98($sp)
/* 04E8 */ mtc1   $t1, $f10
/* 04EC */ nop
/* 04F0 */ cvt.s.w $f8, $f10
/* 04F4 */ lwc1   $f10, 0x18($s4)
/* 04F8 */ div.s  $f4, $f6, $f8
/* 04FC */ lwc1   $f6, 0x10($s4)
/* 0500 */ mul.s  $f8, $f6, $f14
/* 0504 */ lwc1   $f6, 0x20($s4)
/* 0508 */ swc1   $f4, 0x14($s4)
/* 050C */ sub.s  $f4, $f10, $f8
/* 0510 */ lwc1   $f10, 0x14($s4)
/* 0514 */ mul.s  $f8, $f10, $f14
/* 0518 */ swc1   $f4, 0x18($s4)
/* 051C */ lwc1   $f10, 0x18($s4)
/* 0520 */ sub.s  $f4, $f6, $f8
/* 0524 */ mul.s  $f6, $f10, $f16
/* 0528 */ swc1   $f4, 0x20($s4)
/* 052C */ lwc1   $f8, 0x20($s4)
/* 0530 */ mul.s  $f4, $f8, $f16
/* 0534 */ swc1   $f6, 0x18($s4)
/* 0538 */ lwc1   $f0, 0x18($s4)
/* 053C */ mul.s  $f10, $f0, $f0
/* 0540 */ swc1   $f4, 0x20($s4)
/* 0544 */ lwc1   $f2, 0x20($s4)
/* 0548 */ lw     $t9, GOT_sqrtf($gp)
/* 054C */ mul.s  $f6, $f2, $f2
/* 0550 */ jalr   $t9
/* 0554 */ add.s  $f12, $f10, $f6
/* 0558 */ lw     $gp, 0x48($sp)
/* 055C */ lw     $at, GOT_ro($gp)
/* 0560 */ lwc1   $f12, %lo(ro_8)($at)
/* 0564 */ c.lt.s $f12, $f0
/* 0568 */ nop
/* 056C */ bc1f   .L594
/* 0570 */ nop
/* 0574 */ div.s  $f2, $f12, $f0
/* 0578 */ lwc1   $f8, 0x18($s4)
/* 057C */ lwc1   $f10, 0x20($s4)
/* 0580 */ mul.s  $f4, $f8, $f2
/* 0584 */ nop
/* 0588 */ mul.s  $f6, $f10, $f2
/* 058C */ swc1   $f4, 0x18($s4)
/* 0590 */ swc1   $f6, 0x20($s4)
.L594:
/* 0594 */ lw     $v0, GOT_D_8008C958($gp)
/* 0598 */ lwc1   $f8, 0x18($s4)
/* 059C */ lwc1   $f4, 0x0($v0)
/* 05A0 */ mul.s  $f10, $f8, $f4
/* 05A4 */ swc1   $f10, 0x24($s3)
/* 05A8 */ lwc1   $f6, 0x20($s4)
/* 05AC */ lwc1   $f8, 0x0($v0)
/* 05B0 */ mul.s  $f4, $f6, $f8
/* 05B4 */ swc1   $f4, 0x2C($s3)
/* 05B8 */ lwc1   $f10, 0x28($s3)
.L5BC:
/* 05BC */ addiu  $t2, $sp, 0x7C
/* 05C0 */ or     $a0, $s3, $zero
/* 05C4 */ swc1   $f10, 0x1C($s4)
/* 05C8 */ lw     $t9, GOT_hitTrackGetHeights($gp)
/* 05CC */ lw     $a3, 0x14($s3)
/* 05D0 */ lw     $a2, 0x10($s3)
/* 05D4 */ lw     $a1, 0xC($s3)
/* 05D8 */ sw     $zero, 0x18($sp)
/* 05DC */ sw     $zero, 0x14($sp)
/* 05E0 */ jalr   $t9
/* 05E4 */ sw     $t2, 0x10($sp)
/* 05E8 */ lw     $gp, 0x48($sp)
/* 05EC */ beqz   $v0, .L8C0
/* 05F0 */ sw     $v0, 0x98($sp)
/* 05F4 */ lw     $at, GOT_ro($gp)
/* 05F8 */ or     $s2, $zero, $zero
/* 05FC */ andi   $v1, $v0, 0x3
/* 0600 */ lwc1   $f18, %lo(ro_C)($at)
/* 0604 */ blez   $v0, .L870
/* 0608 */ mov.s  $f20, $f18
/* 060C */ beqz   $v1, .L6A4
/* 0610 */ or     $a2, $v1, $zero
/* 0614 */ lw     $t3, 0x7C($sp)
/* 0618 */ sll    $t4, $zero, 2
/* 061C */ mtc1   $zero, $f16
/* 0620 */ addiu  $a1, $zero, 0xE
/* 0624 */ addu   $a0, $t3, $t4
.L628:
/* 0628 */ lw     $v1, 0x0($a0)
/* 062C */ addiu  $s2, $s2, 0x1
/* 0630 */ lb     $t5, 0x14($v1)
/* 0634 */ bne    $a1, $t5, .L694
/* 0638 */ nop
/* 063C */ lwc1   $f6, 0x10($s3)
/* 0640 */ lwc1   $f8, 0x0($v1)
/* 0644 */ sub.s  $f12, $f6, $f8
/* 0648 */ c.le.s $f16, $f12
/* 064C */ nop
/* 0650 */ bc1fl  .L664
/* 0654 */ neg.s  $f14, $f12
/* 0658 */ b      .L664
/* 065C */ mov.s  $f14, $f12
/* 0660 */ neg.s  $f14, $f12
.L664:
/* 0664 */ c.le.s $f16, $f20
/* 0668 */ nop
/* 066C */ bc1fl  .L680
/* 0670 */ neg.s  $f0, $f20
/* 0674 */ b      .L680
/* 0678 */ mov.s  $f0, $f20
/* 067C */ neg.s  $f0, $f20
.L680:
/* 0680 */ c.lt.s $f14, $f0
/* 0684 */ nop
/* 0688 */ bc1f   .L694
/* 068C */ nop
/* 0690 */ mov.s  $f20, $f12
.L694:
/* 0694 */ bne    $a2, $s2, .L628
/* 0698 */ addiu  $a0, $a0, 0x4
/* 069C */ beql   $s2, $v0, .L874
/* 06A0 */ c.eq.s $f20, $f18
.L6A4:
/* 06A4 */ lw     $t6, 0x7C($sp)
/* 06A8 */ lw     $t8, 0x98($sp)
/* 06AC */ sll    $t7, $s2, 2
/* 06B0 */ mtc1   $zero, $f16
/* 06B4 */ sll    $t9, $t8, 2
/* 06B8 */ addiu  $a1, $zero, 0xE
/* 06BC */ addu   $a2, $t9, $t6
/* 06C0 */ addu   $a0, $t6, $t7
/* 06C4 */ lw     $v1, 0x0($a0)
.L6C8:
/* 06C8 */ lb     $t0, 0x14($v1)
/* 06CC */ bnel   $a1, $t0, .L730
/* 06D0 */ lw     $v0, 0x4($a0)
/* 06D4 */ lwc1   $f4, 0x10($s3)
/* 06D8 */ lwc1   $f10, 0x0($v1)
/* 06DC */ sub.s  $f12, $f4, $f10
/* 06E0 */ c.le.s $f16, $f12
/* 06E4 */ nop
/* 06E8 */ bc1fl  .L6FC
/* 06EC */ neg.s  $f14, $f12
/* 06F0 */ b      .L6FC
/* 06F4 */ mov.s  $f14, $f12
/* 06F8 */ neg.s  $f14, $f12
.L6FC:
/* 06FC */ c.le.s $f16, $f20
/* 0700 */ nop
/* 0704 */ bc1fl  .L718
/* 0708 */ neg.s  $f0, $f20
/* 070C */ b      .L718
/* 0710 */ mov.s  $f0, $f20
/* 0714 */ neg.s  $f0, $f20
.L718:
/* 0718 */ c.lt.s $f14, $f0
/* 071C */ nop
/* 0720 */ bc1fl  .L730
/* 0724 */ lw     $v0, 0x4($a0)
/* 0728 */ mov.s  $f20, $f12
/* 072C */ lw     $v0, 0x4($a0)
.L730:
/* 0730 */ lb     $t1, 0x14($v0)
/* 0734 */ bnel   $a1, $t1, .L798
/* 0738 */ lw     $v0, 0x8($a0)
/* 073C */ lwc1   $f6, 0x10($s3)
/* 0740 */ lwc1   $f8, 0x0($v0)
/* 0744 */ sub.s  $f2, $f6, $f8
/* 0748 */ c.le.s $f16, $f2
/* 074C */ nop
/* 0750 */ bc1fl  .L764
/* 0754 */ neg.s  $f14, $f2
/* 0758 */ b      .L764
/* 075C */ mov.s  $f14, $f2
/* 0760 */ neg.s  $f14, $f2
.L764:
/* 0764 */ c.le.s $f16, $f20
/* 0768 */ nop
/* 076C */ bc1fl  .L780
/* 0770 */ neg.s  $f0, $f20
/* 0774 */ b      .L780
/* 0778 */ mov.s  $f0, $f20
/* 077C */ neg.s  $f0, $f20
.L780:
/* 0780 */ c.lt.s $f14, $f0
/* 0784 */ nop
/* 0788 */ bc1fl  .L798
/* 078C */ lw     $v0, 0x8($a0)
/* 0790 */ mov.s  $f20, $f2
/* 0794 */ lw     $v0, 0x8($a0)
.L798:
/* 0798 */ lb     $t2, 0x14($v0)
/* 079C */ bnel   $a1, $t2, .L800
/* 07A0 */ lw     $v0, 0xC($a0)
/* 07A4 */ lwc1   $f4, 0x10($s3)
/* 07A8 */ lwc1   $f10, 0x0($v0)
/* 07AC */ sub.s  $f2, $f4, $f10
/* 07B0 */ c.le.s $f16, $f2
/* 07B4 */ nop
/* 07B8 */ bc1fl  .L7CC
/* 07BC */ neg.s  $f14, $f2
/* 07C0 */ b      .L7CC
/* 07C4 */ mov.s  $f14, $f2
/* 07C8 */ neg.s  $f14, $f2
.L7CC:
/* 07CC */ c.le.s $f16, $f20
/* 07D0 */ nop
/* 07D4 */ bc1fl  .L7E8
/* 07D8 */ neg.s  $f0, $f20
/* 07DC */ b      .L7E8
/* 07E0 */ mov.s  $f0, $f20
/* 07E4 */ neg.s  $f0, $f20
.L7E8:
/* 07E8 */ c.lt.s $f14, $f0
/* 07EC */ nop
/* 07F0 */ bc1fl  .L800
/* 07F4 */ lw     $v0, 0xC($a0)
/* 07F8 */ mov.s  $f20, $f2
/* 07FC */ lw     $v0, 0xC($a0)
.L800:
/* 0800 */ addiu  $a0, $a0, 0x10
/* 0804 */ lb     $t3, 0x14($v0)
/* 0808 */ bne    $a1, $t3, .L868
/* 080C */ nop
/* 0810 */ lwc1   $f6, 0x10($s3)
/* 0814 */ lwc1   $f8, 0x0($v0)
/* 0818 */ sub.s  $f2, $f6, $f8
/* 081C */ c.le.s $f16, $f2
/* 0820 */ nop
/* 0824 */ bc1fl  .L838
/* 0828 */ neg.s  $f14, $f2
/* 082C */ b      .L838
/* 0830 */ mov.s  $f14, $f2
/* 0834 */ neg.s  $f14, $f2
.L838:
/* 0838 */ c.le.s $f16, $f20
/* 083C */ nop
/* 0840 */ bc1fl  .L854
/* 0844 */ neg.s  $f0, $f20
/* 0848 */ b      .L854
/* 084C */ mov.s  $f0, $f20
/* 0850 */ neg.s  $f0, $f20
.L854:
/* 0854 */ c.lt.s $f14, $f0
/* 0858 */ nop
/* 085C */ bc1f   .L868
/* 0860 */ nop
/* 0864 */ mov.s  $f20, $f2
.L868:
/* 0868 */ bnel   $a0, $a2, .L6C8
/* 086C */ lw     $v1, 0x0($a0)
.L870:
/* 0870 */ c.eq.s $f20, $f18
.L874:
/* 0874 */ mtc1   $zero, $f16
/* 0878 */ bc1tl  .L8C4
/* 087C */ lwc1   $f4, 0x1C($s4)
/* 0880 */ c.lt.s $f20, $f16
/* 0884 */ nop
/* 0888 */ bc1fl  .L8C4
/* 088C */ lwc1   $f4, 0x1C($s4)
/* 0890 */ lw     $at, GOT_ro($gp)
/* 0894 */ neg.s  $f4, $f20
/* 0898 */ lwc1   $f8, 0x1C($s4)
/* 089C */ lwc1   $f10, %lo(ro_10)($at)
/* 08A0 */ lw     $at, GOT_ro($gp)
/* 08A4 */ mul.s  $f6, $f4, $f10
/* 08A8 */ add.s  $f4, $f8, $f6
/* 08AC */ swc1   $f4, 0x1C($s4)
/* 08B0 */ lwc1   $f10, 0x1C($s4)
/* 08B4 */ lwc1   $f8, %lo(ro_14)($at)
/* 08B8 */ mul.s  $f6, $f10, $f8
/* 08BC */ swc1   $f6, 0x1C($s4)
.L8C0:
/* 08C0 */ lwc1   $f4, 0x1C($s4)
.L8C4:
/* 08C4 */ lwc1   $f10, 0xC($s3)
/* 08C8 */ or     $a0, $s3, $zero
/* 08CC */ swc1   $f4, 0x28($s3)
/* 08D0 */ swc1   $f10, 0x70($sp)
/* 08D4 */ lwc1   $f8, 0x10($s3)
/* 08D8 */ lw     $t9, GOT_objMove($gp)
/* 08DC */ swc1   $f8, 0x74($sp)
/* 08E0 */ lwc1   $f6, 0x14($s3)
/* 08E4 */ swc1   $f6, 0x78($sp)
/* 08E8 */ lw     $a3, 0x2C($s3)
/* 08EC */ lw     $a2, 0x28($s3)
/* 08F0 */ jalr   $t9
/* 08F4 */ lw     $a1, 0x24($s3)
/* 08F8 */ lw     $gp, 0x48($sp)
/* 08FC */ addiu  $t4, $zero, 0x8
/* 0900 */ addiu  $t5, $zero, -0x1
/* 0904 */ lw     $t9, GOT_hitLinesMove($gp)
/* 0908 */ addiu  $t7, $zero, 0xFF
/* 090C */ sw     $t7, 0x20($sp)
/* 0910 */ sw     $t5, 0x1C($sp)
/* 0914 */ sw     $t4, 0x18($sp)
/* 0918 */ addiu  $a0, $sp, 0x70
/* 091C */ addiu  $a1, $s3, 0xC
/* 0920 */ lui    $a2, 0x4120
/* 0924 */ or     $a3, $zero, $zero
/* 0928 */ sw     $zero, 0x10($sp)
/* 092C */ sw     $s3, 0x14($sp)
/* 0930 */ jalr   $t9
/* 0934 */ sw     $zero, 0x24($sp)
/* 0938 */ lw     $gp, 0x48($sp)
/* 093C */ lw     $ra, 0x4C($sp)
/* 0940 */ ldc1   $f20, 0x28($sp)
/* 0944 */ lw     $s0, 0x34($sp)
/* 0948 */ lw     $s1, 0x38($sp)
/* 094C */ lw     $s2, 0x3C($sp)
/* 0950 */ lw     $s3, 0x40($sp)
/* 0954 */ lw     $s4, 0x44($sp)
/* 0958 */ jr     $ra
/* 095C */ addiu  $sp, $sp, 0xA8

# Any hit blows it up; sets the bit of an object of group 0x23 or 0x1C within 110 units.
glabel DFbarrel_checkHits
/* 0960 */ lui    $gp, 0x0
/* 0964 */ ori    $gp, $gp, 0x0
/* 0968 */ nop
/* 096C */ addiu  $sp, $sp, -0x50
/* 0970 */ sw     $s0, 0x24($sp)
/* 0974 */ or     $s0, $a0, $zero
/* 0978 */ sw     $ra, 0x2C($sp)
/* 097C */ sw     $gp, 0x28($sp)
/* 0980 */ lw     $t9, GOT_objGetHit($gp)
/* 0984 */ lw     $t6, 0xB8($s0)
/* 0988 */ or     $a0, $s0, $zero
/* 098C */ or     $a1, $zero, $zero
/* 0990 */ or     $a2, $zero, $zero
/* 0994 */ addiu  $a3, $sp, 0x44
/* 0998 */ jalr   $t9
/* 099C */ sw     $t6, 0x4C($sp)
/* 09A0 */ beqz   $v0, .LB98
/* 09A4 */ lw     $gp, 0x28($sp)
/* 09A8 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 09AC */ sw     $zero, 0x10($sp)
/* 09B0 */ sw     $zero, 0x14($sp)
/* 09B4 */ lw     $t7, 0x0($t7)
/* 09B8 */ sw     $zero, 0x18($sp)
/* 09BC */ or     $a0, $s0, $zero
/* 09C0 */ lw     $t8, 0x0($t7)
/* 09C4 */ addiu  $a1, $zero, 0x372
/* 09C8 */ addiu  $a2, $zero, 0x7F
/* 09CC */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 09D0 */ or     $a3, $zero, $zero
/* 09D4 */ jalr   $t9
/* 09D8 */ nop
/* 09DC */ lw     $v1, 0x4C($sp)
/* 09E0 */ lw     $t1, 0x44($sp)
/* 09E4 */ lw     $gp, 0x28($sp)
/* 09E8 */ lbu    $t0, 0xA($v1)
/* 09EC */ addu   $t2, $t0, $t1
/* 09F0 */ andi   $t3, $t2, 0xFF
/* 09F4 */ blez   $t3, .LB98
/* 09F8 */ sb     $t2, 0xA($v1)
/* 09FC */ lw     $t9, GOT_objSetHitRadius($gp)
/* 0A00 */ or     $a0, $s0, $zero
/* 0A04 */ addiu  $a1, $zero, 0x28
/* 0A08 */ jalr   $t9
/* 0A0C */ nop
/* 0A10 */ lw     $gp, 0x28($sp)
/* 0A14 */ or     $a0, $s0, $zero
/* 0A18 */ addiu  $a1, $zero, 0x5
/* 0A1C */ lw     $t9, GOT_objSetAttack($gp)
/* 0A20 */ addiu  $a2, $zero, 0x4
/* 0A24 */ or     $a3, $zero, $zero
/* 0A28 */ jalr   $t9
/* 0A2C */ nop
/* 0A30 */ lw     $gp, 0x28($sp)
/* 0A34 */ addiu  $a0, $zero, 0x24
/* 0A38 */ addiu  $a1, $zero, 0x253
/* 0A3C */ lw     $t9, GOT_objNewPlacement($gp)
/* 0A40 */ jalr   $t9
/* 0A44 */ nop
/* 0A48 */ lwc1   $f4, 0xC($s0)
/* 0A4C */ lw     $gp, 0x28($sp)
/* 0A50 */ or     $a0, $v0, $zero
/* 0A54 */ swc1   $f4, 0x8($v0)
/* 0A58 */ lwc1   $f6, 0x10($s0)
/* 0A5C */ addiu  $a1, $zero, 0x5
/* 0A60 */ addiu  $a3, $zero, -0x1
/* 0A64 */ swc1   $f6, 0xC($v0)
/* 0A68 */ lwc1   $f8, 0x14($s0)
/* 0A6C */ swc1   $f8, 0x10($v0)
/* 0A70 */ lw     $t9, GOT_objCreate($gp)
/* 0A74 */ lw     $t4, 0x30($s0)
/* 0A78 */ lb     $a2, 0xAC($s0)
/* 0A7C */ jalr   $t9
/* 0A80 */ sw     $t4, 0x10($sp)
/* 0A84 */ lw     $gp, 0x28($sp)
/* 0A88 */ addiu  $t5, $zero, -0x1
/* 0A8C */ sw     $t5, 0x10($sp)
/* 0A90 */ lw     $t6, GOT_gDLL_partfx($gp)
/* 0A94 */ sw     $zero, 0x14($sp)
/* 0A98 */ or     $a0, $s0, $zero
/* 0A9C */ lw     $t6, 0x0($t6)
/* 0AA0 */ addiu  $a1, $zero, 0x355
/* 0AA4 */ or     $a2, $zero, $zero
/* 0AA8 */ lw     $t7, 0x0($t6)
/* 0AAC */ or     $a3, $zero, $zero
/* 0AB0 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 0AB4 */ jalr   $t9
/* 0AB8 */ nop
/* 0ABC */ lw     $gp, 0x28($sp)
/* 0AC0 */ addiu  $t8, $zero, -0x1
/* 0AC4 */ sw     $t8, 0x10($sp)
/* 0AC8 */ lw     $t0, GOT_gDLL_partfx($gp)
/* 0ACC */ sw     $zero, 0x14($sp)
/* 0AD0 */ or     $a0, $s0, $zero
/* 0AD4 */ lw     $t0, 0x0($t0)
/* 0AD8 */ addiu  $a1, $zero, 0x352
/* 0ADC */ or     $a2, $zero, $zero
/* 0AE0 */ lw     $t1, 0x0($t0)
/* 0AE4 */ or     $a3, $zero, $zero
/* 0AE8 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 0AEC */ jalr   $t9
/* 0AF0 */ nop
/* 0AF4 */ lw     $gp, 0x28($sp)
/* 0AF8 */ lui    $at, 0x42DC
/* 0AFC */ mtc1   $at, $f10
/* 0B00 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0B04 */ addiu  $a0, $zero, 0x23
/* 0B08 */ or     $a1, $s0, $zero
/* 0B0C */ addiu  $a2, $sp, 0x3C
/* 0B10 */ jalr   $t9
/* 0B14 */ swc1   $f10, 0x3C($sp)
/* 0B18 */ beqz   $v0, .LB48
/* 0B1C */ lw     $gp, 0x28($sp)
/* 0B20 */ lw     $v1, 0x4C($v0)
/* 0B24 */ addiu  $at, $zero, -0x1
/* 0B28 */ lh     $a0, 0x40($v1)
/* 0B2C */ beq    $a0, $at, .LB48
/* 0B30 */ nop
/* 0B34 */ lw     $t9, GOT_bitTableSet($gp)
/* 0B38 */ addiu  $a1, $zero, 0x1
/* 0B3C */ jalr   $t9
/* 0B40 */ nop
/* 0B44 */ lw     $gp, 0x28($sp)
.LB48:
/* 0B48 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0B4C */ addiu  $a0, $zero, 0x1C
/* 0B50 */ or     $a1, $s0, $zero
/* 0B54 */ jalr   $t9
/* 0B58 */ addiu  $a2, $sp, 0x3C
/* 0B5C */ beqz   $v0, .LB8C
/* 0B60 */ lw     $gp, 0x28($sp)
/* 0B64 */ lw     $v1, 0x4C($v0)
/* 0B68 */ addiu  $at, $zero, -0x1
/* 0B6C */ lh     $a0, 0x34($v1)
/* 0B70 */ beql   $a0, $at, .LB90
/* 0B74 */ lw     $t3, 0x4C($sp)
/* 0B78 */ lw     $t9, GOT_bitTableSet($gp)
/* 0B7C */ addiu  $a1, $zero, 0x1
/* 0B80 */ jalr   $t9
/* 0B84 */ nop
/* 0B88 */ lw     $gp, 0x28($sp)
.LB8C:
/* 0B8C */ lw     $t3, 0x4C($sp)
.LB90:
/* 0B90 */ addiu  $t2, $zero, 0x1
/* 0B94 */ sb     $t2, 0xB($t3)
.LB98:
/* 0B98 */ lw     $ra, 0x2C($sp)
/* 0B9C */ lw     $s0, 0x24($sp)
/* 0BA0 */ addiu  $sp, $sp, 0x50
/* 0BA4 */ jr     $ra
/* 0BA8 */ nop
/* 0BAC */ nop

dll_rodata
ro_0:
    .word 0x3D4CCCCD  # 0.05f
ro_4:
    .word 0x3F7D70A4  # 0.99f
ro_8:
    .word 0x3F59999A  # 0.85f
ro_C:
    .word 0x461C4000  # 10000f
ro_10:
    .word 0x3DCCCCCD  # 0.1f
ro_14:
    .word 0x3F4CCCCD  # 0.8f
    .word 0x00000000
    .word 0x00000000
