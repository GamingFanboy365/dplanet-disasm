# DLL 350 (id 0x808D): AlphaAnimator (objects: AlphaAnimator)
# text 0xEB0, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   AlphaAnimator_ctor
dll_dtor   AlphaAnimator_dtor
dll_export AlphaAnimator_setup  # 0
dll_export AlphaAnimator_control  # 1
dll_export AlphaAnimator_update  # 2
dll_export AlphaAnimator_print  # 3
dll_export AlphaAnimator_free  # 4
dll_export AlphaAnimator_getModelFlags  # 5
dll_export AlphaAnimator_getStateSize  # 6
dll_header_end

dll_got
got_import trackFindBlock, 0x10
got_import trackGetBlockByIndex, 0x14
got_import blockCountVertices, 0x18
got_import bitTableGet, 0x1C
got_import mmAlloc, 0x20
got_import gDLL_amsfx, 0x24
got_import D_8008C950, 0x28
got_import bitTableSet, 0x2C
got_import D_8008C958, 0x30
got_import objDrawModel, 0x34
got_import mmFree, 0x38
got_import D_80092A70, 0x3C
got_import func_8001647C, 0x40
got_import D_80092A74, 0x44
got_import sqrtf, 0x48
dll_gp_relocs
    .word AlphaAnimator_control
    .word AlphaAnimator_apply
    .word AlphaAnimator_print
    .word AlphaAnimator_free
    .word AlphaAnimator_measure
dll_data_relocs
dll_got_end

dll_text

glabel AlphaAnimator_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel AlphaAnimator_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel AlphaAnimator_setup
/* 0018 */ sw     $a1, 0x4($sp)
/* 001C */ sw     $a2, 0x8($sp)
/* 0020 */ lw     $v0, 0xB8($a0)
/* 0024 */ addiu  $t6, $zero, -0x1
/* 0028 */ sb     $t6, 0x19($v0)
/* 002C */ jr     $ra
/* 0030 */ nop

# export 1
glabel AlphaAnimator_control
/* 0034 */ lui    $gp, 0x0
/* 0038 */ ori    $gp, $gp, 0x0
/* 003C */ nop
/* 0040 */ addiu  $sp, $sp, -0x58
/* 0044 */ sw     $ra, 0x34($sp)
/* 0048 */ sw     $gp, 0x30($sp)
/* 004C */ sw     $s1, 0x2C($sp)
/* 0050 */ sw     $s0, 0x28($sp)
/* 0054 */ lw     $s1, 0x4C($a0)
/* 0058 */ lw     $s0, 0xB8($a0)
/* 005C */ lw     $t9, GOT_trackFindBlock($gp)
/* 0060 */ lbu    $t6, 0x20($s1)
/* 0064 */ andi   $t7, $t6, 0x3
/* 0068 */ sw     $t7, 0x3C($sp)
/* 006C */ lw     $a2, 0x14($a0)
/* 0070 */ lwc1   $f14, 0x10($a0)
/* 0074 */ lwc1   $f12, 0xC($a0)
/* 0078 */ jalr   $t9
/* 007C */ sw     $a0, 0x58($sp)
/* 0080 */ lw     $gp, 0x30($sp)
/* 0084 */ or     $a0, $v0, $zero
/* 0088 */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 008C */ jalr   $t9
/* 0090 */ nop
/* 0094 */ lw     $gp, 0x30($sp)
/* 0098 */ bnez   $v0, .LA8
/* 009C */ sw     $v0, 0x4C($sp)
/* 00A0 */ b      .L7F4
/* 00A4 */ sb     $zero, 0x18($s0)
.LA8:
/* 00A8 */ lh     $t8, 0x30($v0)
/* 00AC */ andi   $t9, $t8, 0x8
/* 00B0 */ beql   $t9, $zero, .L7F8
/* 00B4 */ lw     $ra, 0x34($sp)
/* 00B8 */ lw     $t0, 0x0($s0)
/* 00BC */ bnel   $t0, $zero, .L258
/* 00C0 */ lb     $t6, 0x16($s0)
/* 00C4 */ lb     $t1, 0x1E($s1)
/* 00C8 */ sb     $t1, 0x16($s0)
/* 00CC */ lw     $t9, GOT_blockCountVertices($gp)
/* 00D0 */ lw     $a0, 0x58($sp)
/* 00D4 */ andi   $a1, $t1, 0xFF
/* 00D8 */ jalr   $t9
/* 00DC */ nop
/* 00E0 */ lw     $gp, 0x30($sp)
/* 00E4 */ bnez   $v0, .LF0
/* 00E8 */ sw     $v0, 0x0($s0)
/* 00EC */ sb     $zero, 0x16($s0)
.LF0:
/* 00F0 */ lb     $t2, 0x16($s0)
/* 00F4 */ beql   $t2, $zero, .L7F8
/* 00F8 */ lw     $ra, 0x34($sp)
/* 00FC */ mtc1   $zero, $f0
/* 0100 */ lui    $at, 0x4F80
/* 0104 */ addiu  $t4, $zero, 0x1
/* 0108 */ swc1   $f0, 0x4($s0)
/* 010C */ swc1   $f0, 0x8($s0)
/* 0110 */ lhu    $t3, 0x22($s1)
/* 0114 */ mtc1   $t3, $f4
/* 0118 */ bgez   $t3, .L12C
/* 011C */ cvt.s.w $f6, $f4
/* 0120 */ mtc1   $at, $f8
/* 0124 */ nop
/* 0128 */ add.s  $f6, $f6, $f8
.L12C:
/* 012C */ swc1   $f6, 0xC($s0)
/* 0130 */ lh     $a0, 0x18($s1)
/* 0134 */ addiu  $at, $zero, -0x1
/* 0138 */ bne    $a0, $at, .L148
/* 013C */ nop
/* 0140 */ b      .L15C
/* 0144 */ sb     $t4, 0x17($s0)
.L148:
/* 0148 */ lw     $t9, GOT_bitTableGet($gp)
/* 014C */ jalr   $t9
/* 0150 */ nop
/* 0154 */ lw     $gp, 0x30($sp)
/* 0158 */ sb     $v0, 0x17($s0)
.L15C:
/* 015C */ lbu    $t5, 0x1C($s1)
/* 0160 */ addiu  $at, $zero, -0x1
/* 0164 */ sh     $t5, 0x14($s0)
/* 0168 */ lh     $a0, 0x1A($s1)
/* 016C */ beql   $a0, $at, .L1B0
/* 0170 */ lw     $t8, 0x3C($sp)
/* 0174 */ lw     $t9, GOT_bitTableGet($gp)
/* 0178 */ jalr   $t9
/* 017C */ nop
/* 0180 */ beqz   $v0, .L1AC
/* 0184 */ lw     $gp, 0x30($sp)
/* 0188 */ lui    $at, 0x3F80
/* 018C */ mtc1   $at, $f16
/* 0190 */ lwc1   $f10, 0xC($s0)
/* 0194 */ lbu    $t6, 0x1D($s1)
/* 0198 */ addiu  $t7, $zero, 0x1
/* 019C */ add.s  $f18, $f10, $f16
/* 01A0 */ sb     $t7, 0x17($s0)
/* 01A4 */ sh     $t6, 0x14($s0)
/* 01A8 */ swc1   $f18, 0x4($s0)
.L1AC:
/* 01AC */ lw     $t8, 0x3C($sp)
.L1B0:
/* 01B0 */ addiu  $at, $zero, 0x3
/* 01B4 */ bne    $t8, $at, .L200
/* 01B8 */ nop
/* 01BC */ lw     $a0, 0x0($s0)
/* 01C0 */ addiu  $a1, $zero, 0x5
/* 01C4 */ or     $a2, $zero, $zero
/* 01C8 */ sll    $t9, $a0, 2
/* 01CC */ or     $a0, $t9, $zero
/* 01D0 */ lw     $t9, GOT_mmAlloc($gp)
/* 01D4 */ jalr   $t9
/* 01D8 */ nop
/* 01DC */ lw     $gp, 0x30($sp)
/* 01E0 */ sw     $v0, 0x10($s0)
/* 01E4 */ lw     $a0, 0x58($sp)
/* 01E8 */ lw     $t9, GOT_text($gp)
/* 01EC */ or     $a1, $s0, $zero
/* 01F0 */ addiu  $t9, $t9, %lo(AlphaAnimator_measure)
/* 01F4 */ jalr   $t9
/* 01F8 */ nop
/* 01FC */ lw     $gp, 0x30($sp)
.L200:
/* 0200 */ lw     $t9, GOT_text($gp)
/* 0204 */ or     $a0, $s0, $zero
/* 0208 */ or     $a1, $s1, $zero
/* 020C */ addiu  $t9, $t9, %lo(AlphaAnimator_apply)
/* 0210 */ jalr   $t9
/* 0214 */ lw     $a2, 0x4C($sp)
/* 0218 */ lw     $gp, 0x30($sp)
/* 021C */ lw     $a2, 0x4C($sp)
/* 0220 */ or     $a0, $s0, $zero
/* 0224 */ lw     $t9, GOT_text($gp)
/* 0228 */ lh     $t1, 0x30($a2)
/* 022C */ or     $a1, $s1, $zero
/* 0230 */ addiu  $t9, $t9, %lo(AlphaAnimator_apply)
/* 0234 */ xori   $t2, $t1, 0x1
/* 0238 */ jalr   $t9
/* 023C */ sh     $t2, 0x30($a2)
/* 0240 */ lw     $t3, 0x4C($sp)
/* 0244 */ lw     $gp, 0x30($sp)
/* 0248 */ lh     $t4, 0x30($t3)
/* 024C */ xori   $t5, $t4, 0x1
/* 0250 */ sh     $t5, 0x30($t3)
/* 0254 */ lb     $t6, 0x16($s0)
.L258:
/* 0258 */ lw     $v0, 0x3C($sp)
/* 025C */ addiu  $at, $zero, 0x2
/* 0260 */ beql   $t6, $zero, .L7F8
/* 0264 */ lw     $ra, 0x34($sp)
/* 0268 */ bnel   $v0, $at, .L318
/* 026C */ lb     $t0, 0x18($s0)
/* 0270 */ lw     $t9, GOT_bitTableGet($gp)
/* 0274 */ lh     $a0, 0x18($s1)
/* 0278 */ jalr   $t9
/* 027C */ nop
/* 0280 */ lb     $v1, 0x18($s0)
/* 0284 */ lw     $gp, 0x30($sp)
/* 0288 */ sb     $v0, 0x17($s0)
/* 028C */ slti   $at, $v1, 0x3
/* 0290 */ bnel   $at, $zero, .L304
/* 0294 */ slti   $at, $v1, 0x3
/* 0298 */ lb     $a0, 0x17($s0)
/* 029C */ lb     $t7, 0x19($s0)
/* 02A0 */ beql   $t7, $a0, .L304
/* 02A4 */ slti   $at, $v1, 0x3
/* 02A8 */ lbu    $t8, 0x20($s1)
/* 02AC */ sra    $t9, $t8, 2
/* 02B0 */ beql   $t9, $zero, .L2F8
/* 02B4 */ sb     $zero, 0x18($s0)
/* 02B8 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 02BC */ lhu    $a1, 0x24($s1)
/* 02C0 */ sw     $zero, 0x18($sp)
/* 02C4 */ lw     $t1, 0x0($t1)
/* 02C8 */ sw     $zero, 0x14($sp)
/* 02CC */ sw     $zero, 0x10($sp)
/* 02D0 */ lw     $t2, 0x0($t1)
/* 02D4 */ lw     $a0, 0x58($sp)
/* 02D8 */ addiu  $a2, $zero, 0x7F
/* 02DC */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 02E0 */ or     $a3, $zero, $zero
/* 02E4 */ jalr   $t9
/* 02E8 */ nop
/* 02EC */ lw     $gp, 0x30($sp)
/* 02F0 */ lb     $a0, 0x17($s0)
/* 02F4 */ sb     $zero, 0x18($s0)
.L2F8:
/* 02F8 */ lb     $v1, 0x18($s0)
/* 02FC */ sb     $a0, 0x19($s0)
/* 0300 */ slti   $at, $v1, 0x3
.L304:
/* 0304 */ bnel   $at, $zero, .L3A0
/* 0308 */ lw     $v0, 0x3C($sp)
/* 030C */ b      .L7F8
/* 0310 */ lw     $ra, 0x34($sp)
/* 0314 */ lb     $t0, 0x18($s0)
.L318:
/* 0318 */ slti   $at, $t0, 0x3
/* 031C */ beql   $at, $zero, .L7F8
/* 0320 */ lw     $ra, 0x34($sp)
/* 0324 */ lb     $t4, 0x17($s0)
/* 0328 */ bnel   $t4, $zero, .L3A0
/* 032C */ lw     $v0, 0x3C($sp)
/* 0330 */ lw     $t9, GOT_bitTableGet($gp)
/* 0334 */ lh     $a0, 0x18($s1)
/* 0338 */ jalr   $t9
/* 033C */ nop
/* 0340 */ lw     $gp, 0x30($sp)
/* 0344 */ sb     $v0, 0x17($s0)
/* 0348 */ lb     $t5, 0x17($s0)
/* 034C */ beql   $t5, $zero, .L7F8
/* 0350 */ lw     $ra, 0x34($sp)
/* 0354 */ lbu    $t3, 0x20($s1)
/* 0358 */ sra    $t6, $t3, 2
/* 035C */ beql   $t6, $zero, .L3A0
/* 0360 */ lw     $v0, 0x3C($sp)
/* 0364 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0368 */ lhu    $a1, 0x24($s1)
/* 036C */ sw     $zero, 0x18($sp)
/* 0370 */ lw     $t7, 0x0($t7)
/* 0374 */ sw     $zero, 0x14($sp)
/* 0378 */ sw     $zero, 0x10($sp)
/* 037C */ lw     $t8, 0x0($t7)
/* 0380 */ lw     $a0, 0x58($sp)
/* 0384 */ addiu  $a2, $zero, 0x7F
/* 0388 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 038C */ or     $a3, $zero, $zero
/* 0390 */ jalr   $t9
/* 0394 */ nop
/* 0398 */ lw     $gp, 0x30($sp)
/* 039C */ lw     $v0, 0x3C($sp)
.L3A0:
/* 03A0 */ addiu  $at, $zero, 0x1
/* 03A4 */ beql   $v0, $zero, .L3D0
/* 03A8 */ lbu    $t1, 0x1D($s1)
/* 03AC */ beq    $v0, $at, .L4B8
/* 03B0 */ addiu  $at, $zero, 0x2
/* 03B4 */ beq    $v0, $at, .L55C
/* 03B8 */ addiu  $at, $zero, 0x3
/* 03BC */ beql   $v0, $at, .L744
/* 03C0 */ lb     $v0, 0x1F($s1)
/* 03C4 */ b      .L7D8
/* 03C8 */ nop
/* 03CC */ lbu    $t1, 0x1D($s1)
.L3D0:
/* 03D0 */ lbu    $t2, 0x1C($s1)
/* 03D4 */ slt    $at, $t1, $t2
/* 03D8 */ beqz   $at, .L44C
/* 03DC */ nop
/* 03E0 */ lw     $t4, GOT_D_8008C950($gp)
/* 03E4 */ lb     $t0, 0x1F($s1)
/* 03E8 */ lh     $t3, 0x14($s0)
/* 03EC */ lbu    $t4, 0x0($t4)
/* 03F0 */ multu  $t0, $t4
/* 03F4 */ mflo   $t5
/* 03F8 */ subu   $t6, $t3, $t5
/* 03FC */ sh     $t6, 0x14($s0)
/* 0400 */ lh     $t7, 0x14($s0)
/* 0404 */ lbu    $v0, 0x1D($s1)
/* 0408 */ slt    $at, $v0, $t7
/* 040C */ bnez   $at, .L7D8
/* 0410 */ nop
/* 0414 */ sh     $v0, 0x14($s0)
/* 0418 */ lh     $a0, 0x1A($s1)
/* 041C */ addiu  $at, $zero, -0x1
/* 0420 */ beql   $a0, $at, .L440
/* 0424 */ lb     $t8, 0x18($s0)
/* 0428 */ lw     $t9, GOT_bitTableSet($gp)
/* 042C */ addiu  $a1, $zero, 0x1
/* 0430 */ jalr   $t9
/* 0434 */ nop
/* 0438 */ lw     $gp, 0x30($sp)
/* 043C */ lb     $t8, 0x18($s0)
.L440:
/* 0440 */ addiu  $t9, $t8, 0x1
/* 0444 */ b      .L7D8
/* 0448 */ sb     $t9, 0x18($s0)
.L44C:
/* 044C */ lw     $t2, GOT_D_8008C950($gp)
/* 0450 */ lb     $t1, 0x1F($s1)
/* 0454 */ lh     $t4, 0x14($s0)
/* 0458 */ lbu    $t2, 0x0($t2)
/* 045C */ multu  $t1, $t2
/* 0460 */ mflo   $t0
/* 0464 */ addu   $t3, $t4, $t0
/* 0468 */ sh     $t3, 0x14($s0)
/* 046C */ lh     $t5, 0x14($s0)
/* 0470 */ lbu    $v0, 0x1D($s1)
/* 0474 */ slt    $at, $t5, $v0
/* 0478 */ bnez   $at, .L7D8
/* 047C */ nop
/* 0480 */ sh     $v0, 0x14($s0)
/* 0484 */ lh     $a0, 0x1A($s1)
/* 0488 */ addiu  $at, $zero, -0x1
/* 048C */ beql   $a0, $at, .L4AC
/* 0490 */ lb     $t6, 0x18($s0)
/* 0494 */ lw     $t9, GOT_bitTableSet($gp)
/* 0498 */ addiu  $a1, $zero, 0x1
/* 049C */ jalr   $t9
/* 04A0 */ nop
/* 04A4 */ lw     $gp, 0x30($sp)
/* 04A8 */ lb     $t6, 0x18($s0)
.L4AC:
/* 04AC */ addiu  $t7, $t6, 0x1
/* 04B0 */ b      .L7D8
/* 04B4 */ sb     $t7, 0x18($s0)
.L4B8:
/* 04B8 */ lbu    $t8, 0x1D($s1)
/* 04BC */ lbu    $t9, 0x1C($s1)
/* 04C0 */ slt    $at, $t8, $t9
/* 04C4 */ beqz   $at, .L514
/* 04C8 */ nop
/* 04CC */ lw     $t2, GOT_D_8008C950($gp)
/* 04D0 */ lb     $t1, 0x1F($s1)
/* 04D4 */ lh     $t0, 0x14($s0)
/* 04D8 */ lbu    $t2, 0x0($t2)
/* 04DC */ multu  $t1, $t2
/* 04E0 */ mflo   $t4
/* 04E4 */ subu   $t3, $t0, $t4
/* 04E8 */ sh     $t3, 0x14($s0)
/* 04EC */ lbu    $v0, 0x1D($s1)
/* 04F0 */ lh     $v1, 0x14($s0)
/* 04F4 */ slt    $at, $v1, $v0
/* 04F8 */ beqz   $at, .L7D8
/* 04FC */ nop
/* 0500 */ lbu    $t5, 0x1C($s1)
/* 0504 */ subu   $a0, $v0, $v1
/* 0508 */ subu   $t6, $t5, $a0
/* 050C */ b      .L7D8
/* 0510 */ sh     $t6, 0x14($s0)
.L514:
/* 0514 */ lw     $t8, GOT_D_8008C950($gp)
/* 0518 */ lb     $t7, 0x1F($s1)
/* 051C */ lh     $t1, 0x14($s0)
/* 0520 */ lbu    $t8, 0x0($t8)
/* 0524 */ multu  $t7, $t8
/* 0528 */ mflo   $t9
/* 052C */ addu   $t2, $t1, $t9
/* 0530 */ sh     $t2, 0x14($s0)
/* 0534 */ lbu    $t0, 0x1C($s1)
/* 0538 */ lh     $v1, 0x14($s0)
/* 053C */ slt    $at, $t0, $v1
/* 0540 */ beqz   $at, .L7D8
/* 0544 */ nop
/* 0548 */ lbu    $v0, 0x1D($s1)
/* 054C */ subu   $a0, $v1, $v0
/* 0550 */ addu   $t4, $v0, $a0
/* 0554 */ b      .L7D8
/* 0558 */ sh     $t4, 0x14($s0)
.L55C:
/* 055C */ lb     $t3, 0x17($s0)
/* 0560 */ beql   $t3, $zero, .L658
/* 0564 */ lbu    $t4, 0x1D($s1)
/* 0568 */ lbu    $t5, 0x1D($s1)
/* 056C */ lbu    $t6, 0x1C($s1)
/* 0570 */ slt    $at, $t5, $t6
/* 0574 */ beqz   $at, .L5E8
/* 0578 */ nop
/* 057C */ lw     $t8, GOT_D_8008C950($gp)
/* 0580 */ lb     $t7, 0x1F($s1)
/* 0584 */ lh     $t9, 0x14($s0)
/* 0588 */ lbu    $t8, 0x0($t8)
/* 058C */ multu  $t7, $t8
/* 0590 */ mflo   $t1
/* 0594 */ subu   $t2, $t9, $t1
/* 0598 */ sh     $t2, 0x14($s0)
/* 059C */ lh     $t0, 0x14($s0)
/* 05A0 */ lbu    $v0, 0x1D($s1)
/* 05A4 */ slt    $at, $v0, $t0
/* 05A8 */ bnez   $at, .L7D8
/* 05AC */ nop
/* 05B0 */ sh     $v0, 0x14($s0)
/* 05B4 */ lh     $a0, 0x1A($s1)
/* 05B8 */ addiu  $at, $zero, -0x1
/* 05BC */ beql   $a0, $at, .L5DC
/* 05C0 */ lb     $t4, 0x18($s0)
/* 05C4 */ lw     $t9, GOT_bitTableSet($gp)
/* 05C8 */ addiu  $a1, $zero, 0x1
/* 05CC */ jalr   $t9
/* 05D0 */ nop
/* 05D4 */ lw     $gp, 0x30($sp)
/* 05D8 */ lb     $t4, 0x18($s0)
.L5DC:
/* 05DC */ addiu  $t3, $t4, 0x1
/* 05E0 */ b      .L7D8
/* 05E4 */ sb     $t3, 0x18($s0)
.L5E8:
/* 05E8 */ lw     $t6, GOT_D_8008C950($gp)
/* 05EC */ lb     $t5, 0x1F($s1)
/* 05F0 */ lh     $t8, 0x14($s0)
/* 05F4 */ lbu    $t6, 0x0($t6)
/* 05F8 */ multu  $t5, $t6
/* 05FC */ mflo   $t7
/* 0600 */ addu   $t9, $t8, $t7
/* 0604 */ sh     $t9, 0x14($s0)
/* 0608 */ lh     $t1, 0x14($s0)
/* 060C */ lbu    $v0, 0x1D($s1)
/* 0610 */ slt    $at, $t1, $v0
/* 0614 */ bnez   $at, .L7D8
/* 0618 */ nop
/* 061C */ sh     $v0, 0x14($s0)
/* 0620 */ lh     $a0, 0x1A($s1)
/* 0624 */ addiu  $at, $zero, -0x1
/* 0628 */ beql   $a0, $at, .L648
/* 062C */ lb     $t2, 0x18($s0)
/* 0630 */ lw     $t9, GOT_bitTableSet($gp)
/* 0634 */ addiu  $a1, $zero, 0x1
/* 0638 */ jalr   $t9
/* 063C */ nop
/* 0640 */ lw     $gp, 0x30($sp)
/* 0644 */ lb     $t2, 0x18($s0)
.L648:
/* 0648 */ addiu  $t0, $t2, 0x1
/* 064C */ b      .L7D8
/* 0650 */ sb     $t0, 0x18($s0)
/* 0654 */ lbu    $t4, 0x1D($s1)
.L658:
/* 0658 */ lbu    $t3, 0x1C($s1)
/* 065C */ slt    $at, $t4, $t3
/* 0660 */ beqz   $at, .L6D4
/* 0664 */ nop
/* 0668 */ lw     $t6, GOT_D_8008C950($gp)
/* 066C */ lb     $t5, 0x1F($s1)
/* 0670 */ lh     $t7, 0x14($s0)
/* 0674 */ lbu    $t6, 0x0($t6)
/* 0678 */ multu  $t5, $t6
/* 067C */ mflo   $t8
/* 0680 */ addu   $t9, $t7, $t8
/* 0684 */ sh     $t9, 0x14($s0)
/* 0688 */ lh     $t1, 0x14($s0)
/* 068C */ lbu    $v0, 0x1C($s1)
/* 0690 */ slt    $at, $t1, $v0
/* 0694 */ bnez   $at, .L7D8
/* 0698 */ nop
/* 069C */ sh     $v0, 0x14($s0)
/* 06A0 */ lh     $a0, 0x1A($s1)
/* 06A4 */ addiu  $at, $zero, -0x1
/* 06A8 */ beql   $a0, $at, .L6C8
/* 06AC */ lb     $t2, 0x18($s0)
/* 06B0 */ lw     $t9, GOT_bitTableSet($gp)
/* 06B4 */ or     $a1, $zero, $zero
/* 06B8 */ jalr   $t9
/* 06BC */ nop
/* 06C0 */ lw     $gp, 0x30($sp)
/* 06C4 */ lb     $t2, 0x18($s0)
.L6C8:
/* 06C8 */ addiu  $t0, $t2, 0x1
/* 06CC */ b      .L7D8
/* 06D0 */ sb     $t0, 0x18($s0)
.L6D4:
/* 06D4 */ lw     $t3, GOT_D_8008C950($gp)
/* 06D8 */ lb     $t4, 0x1F($s1)
/* 06DC */ lh     $t6, 0x14($s0)
/* 06E0 */ lbu    $t3, 0x0($t3)
/* 06E4 */ multu  $t4, $t3
/* 06E8 */ mflo   $t5
/* 06EC */ subu   $t7, $t6, $t5
/* 06F0 */ sh     $t7, 0x14($s0)
/* 06F4 */ lh     $t8, 0x14($s0)
/* 06F8 */ lbu    $v0, 0x1C($s1)
/* 06FC */ slt    $at, $v0, $t8
/* 0700 */ bnez   $at, .L7D8
/* 0704 */ nop
/* 0708 */ sh     $v0, 0x14($s0)
/* 070C */ lh     $a0, 0x1A($s1)
/* 0710 */ addiu  $at, $zero, -0x1
/* 0714 */ beql   $a0, $at, .L734
/* 0718 */ lb     $t9, 0x18($s0)
/* 071C */ lw     $t9, GOT_bitTableSet($gp)
/* 0720 */ or     $a1, $zero, $zero
/* 0724 */ jalr   $t9
/* 0728 */ nop
/* 072C */ lw     $gp, 0x30($sp)
/* 0730 */ lb     $t9, 0x18($s0)
.L734:
/* 0734 */ addiu  $t1, $t9, 0x1
/* 0738 */ b      .L7D8
/* 073C */ sb     $t1, 0x18($s0)
/* 0740 */ lb     $v0, 0x1F($s1)
.L744:
/* 0744 */ bgez   $v0, .L754
/* 0748 */ or     $v1, $v0, $zero
/* 074C */ b      .L754
/* 0750 */ negu   $v1, $v0
.L754:
/* 0754 */ mtc1   $v1, $f4
/* 0758 */ lui    $at, 0x4120
/* 075C */ mtc1   $at, $f6
/* 0760 */ cvt.s.w $f8, $f4
/* 0764 */ lw     $at, GOT_D_8008C958($gp)
/* 0768 */ lwc1   $f4, 0x4($s0)
/* 076C */ lwc1   $f2, 0xC($s0)
/* 0770 */ lwc1   $f16, 0x0($at)
/* 0774 */ div.s  $f10, $f8, $f6
/* 0778 */ mul.s  $f18, $f10, $f16
/* 077C */ add.s  $f8, $f4, $f18
/* 0780 */ swc1   $f8, 0x4($s0)
/* 0784 */ lwc1   $f0, 0x4($s0)
/* 0788 */ c.lt.s $f2, $f0
/* 078C */ nop
/* 0790 */ bc1fl  .L7C8
/* 0794 */ lui    $at, 0x4248
/* 0798 */ swc1   $f2, 0x4($s0)
/* 079C */ lw     $t9, GOT_bitTableSet($gp)
/* 07A0 */ lh     $a0, 0x1A($s1)
/* 07A4 */ addiu  $a1, $zero, 0x1
/* 07A8 */ jalr   $t9
/* 07AC */ nop
/* 07B0 */ lb     $t2, 0x18($s0)
/* 07B4 */ lw     $gp, 0x30($sp)
/* 07B8 */ lwc1   $f0, 0x4($s0)
/* 07BC */ addiu  $t0, $t2, 0x1
/* 07C0 */ sb     $t0, 0x18($s0)
/* 07C4 */ lui    $at, 0x4248
.L7C8:
/* 07C8 */ mtc1   $at, $f6
/* 07CC */ nop
/* 07D0 */ sub.s  $f10, $f0, $f6
/* 07D4 */ swc1   $f10, 0x8($s0)
.L7D8:
/* 07D8 */ lw     $t9, GOT_text($gp)
/* 07DC */ or     $a0, $s0, $zero
/* 07E0 */ or     $a1, $s1, $zero
/* 07E4 */ addiu  $t9, $t9, %lo(AlphaAnimator_apply)
/* 07E8 */ jalr   $t9
/* 07EC */ lw     $a2, 0x4C($sp)
/* 07F0 */ lw     $gp, 0x30($sp)
.L7F4:
/* 07F4 */ lw     $ra, 0x34($sp)
.L7F8:
/* 07F8 */ lw     $s0, 0x28($sp)
/* 07FC */ lw     $s1, 0x2C($sp)
/* 0800 */ jr     $ra
/* 0804 */ addiu  $sp, $sp, 0x58

# writes the opacity to the vertices of its shapes, evenly or by distance; hides them at 0
glabel AlphaAnimator_apply
/* 0808 */ lui    $gp, 0x0
/* 080C */ ori    $gp, $gp, 0x0
/* 0810 */ nop
/* 0814 */ addiu  $sp, $sp, -0x10
/* 0818 */ sw     $s0, 0x4($sp)
/* 081C */ or     $s0, $a1, $zero
/* 0820 */ sw     $s2, 0xC($sp)
/* 0824 */ sw     $s1, 0x8($sp)
/* 0828 */ lh     $t6, 0x30($a2)
/* 082C */ or     $v1, $zero, $zero
/* 0830 */ or     $a3, $zero, $zero
/* 0834 */ andi   $t7, $t6, 0x1
/* 0838 */ lh     $t6, 0x36($a2)
/* 083C */ sll    $t8, $t7, 2
/* 0840 */ addu   $t9, $a2, $t8
/* 0844 */ lw     $v0, 0x20($t9)
/* 0848 */ blez   $t6, .LBA4
/* 084C */ lw     $t0, 0xC($a2)
/* 0850 */ lui    $at, 0x437F
/* 0854 */ mtc1   $at, $f14
/* 0858 */ lui    $at, 0x3F80
/* 085C */ mtc1   $at, $f12
/* 0860 */ lw     $at, GOT_ro($gp)
/* 0864 */ lui    $s1, 0xFFDF
/* 0868 */ mtc1   $zero, $f16
/* 086C */ ori    $s1, $s1, 0xFFFF
/* 0870 */ or     $a1, $t0, $zero
/* 0874 */ addiu  $s2, $zero, -0x801
/* 0878 */ lui    $t5, 0x20
/* 087C */ addiu  $t4, $zero, 0x3
/* 0880 */ lwc1   $f2, %lo(ro_10)($at)
/* 0884 */ lb     $t7, 0x16($a0)
.L888:
/* 0888 */ lbu    $t8, 0x14($a1)
/* 088C */ bnel   $t7, $t8, .LB90
/* 0890 */ lh     $t7, 0x36($a2)
/* 0894 */ lh     $t0, 0x4($a1)
/* 0898 */ lh     $t1, 0x1C($a1)
/* 089C */ lbu    $t2, 0x20($s0)
/* 08A0 */ sll    $t3, $t0, 4
/* 08A4 */ slt    $at, $t0, $t1
/* 08A8 */ andi   $t9, $t2, 0x3
/* 08AC */ beqz   $at, .LADC
/* 08B0 */ or     $t2, $t9, $zero
.L8B4:
/* 08B4 */ beql   $t4, $t2, .L8E4
/* 08B8 */ lb     $t9, 0x17($a0)
/* 08BC */ lh     $t6, 0x14($a0)
/* 08C0 */ addu   $t7, $v0, $t3
/* 08C4 */ sb     $t6, 0xF($t7)
/* 08C8 */ lbu    $t2, 0x20($s0)
/* 08CC */ lh     $t1, 0x1C($a1)
/* 08D0 */ andi   $t8, $t2, 0x3
/* 08D4 */ or     $t2, $t8, $zero
/* 08D8 */ b      .LACC
/* 08DC */ sll    $t0, $t1, 4
/* 08E0 */ lb     $t9, 0x17($a0)
.L8E4:
/* 08E4 */ beql   $t9, $zero, .LAB0
/* 08E8 */ lbu    $t7, 0x1C($s0)
/* 08EC */ lw     $t6, 0x4($a2)
/* 08F0 */ addu   $t7, $t6, $t3
/* 08F4 */ lbu    $t8, 0xF($t7)
/* 08F8 */ beql   $t8, $zero, .LAA4
/* 08FC */ addiu  $a3, $a3, 0x1
/* 0900 */ lw     $t9, 0x10($a0)
/* 0904 */ sll    $t6, $a3, 2
/* 0908 */ lwc1   $f6, 0x8($a0)
/* 090C */ addu   $t7, $t9, $t6
/* 0910 */ lwc1   $f4, 0x0($t7)
/* 0914 */ addu   $t0, $v0, $t3
/* 0918 */ sub.s  $f8, $f4, $f6
/* 091C */ mul.s  $f0, $f8, $f2
/* 0920 */ c.lt.s $f12, $f0
/* 0924 */ nop
/* 0928 */ bc1fl  .L93C
/* 092C */ c.lt.s $f0, $f16
/* 0930 */ b      .L94C
/* 0934 */ mov.s  $f0, $f12
/* 0938 */ c.lt.s $f0, $f16
.L93C:
/* 093C */ nop
/* 0940 */ bc1fl  .L950
/* 0944 */ lb     $t8, 0x1F($s0)
/* 0948 */ mov.s  $f0, $f16
.L94C:
/* 094C */ lb     $t8, 0x1F($s0)
.L950:
/* 0950 */ bgezl  $t8, .LA04
/* 0954 */ sub.s  $f4, $f12, $f0
/* 0958 */ mul.s  $f10, $f0, $f14
/* 095C */ addiu  $t6, $zero, 0x1
/* 0960 */ lui    $at, 0x4F00
/* 0964 */ addiu  $a3, $a3, 0x1
/* 0968 */ cfc1   $t9, $31
/* 096C */ ctc1   $t6, $31
/* 0970 */ nop
/* 0974 */ cvt.w.s $f18, $f10
/* 0978 */ cfc1   $t6, $31
/* 097C */ nop
/* 0980 */ andi   $t6, $t6, 0x78
/* 0984 */ beql   $t6, $zero, .L9D4
/* 0988 */ mfc1   $t6, $f18
/* 098C */ mtc1   $at, $f18
/* 0990 */ addiu  $t6, $zero, 0x1
/* 0994 */ sub.s  $f18, $f10, $f18
/* 0998 */ ctc1   $t6, $31
/* 099C */ nop
/* 09A0 */ cvt.w.s $f18, $f18
/* 09A4 */ cfc1   $t6, $31
/* 09A8 */ nop
/* 09AC */ andi   $t6, $t6, 0x78
/* 09B0 */ bnez   $t6, .L9C8
/* 09B4 */ nop
/* 09B8 */ mfc1   $t6, $f18
/* 09BC */ lui    $at, 0x8000
/* 09C0 */ b      .L9E0
/* 09C4 */ or     $t6, $t6, $at
.L9C8:
/* 09C8 */ b      .L9E0
/* 09CC */ addiu  $t6, $zero, -0x1
/* 09D0 */ mfc1   $t6, $f18
.L9D4:
/* 09D4 */ nop
/* 09D8 */ bltz   $t6, .L9C8
/* 09DC */ nop
.L9E0:
/* 09E0 */ sb     $t6, 0xF($t0)
/* 09E4 */ lbu    $t2, 0x20($s0)
/* 09E8 */ lh     $t1, 0x1C($a1)
/* 09EC */ ctc1   $t9, $31
/* 09F0 */ andi   $t7, $t2, 0x3
/* 09F4 */ or     $t2, $t7, $zero
/* 09F8 */ b      .LACC
/* 09FC */ sll    $t0, $t1, 4
/* 0A00 */ sub.s  $f4, $f12, $f0
.LA04:
/* 0A04 */ addiu  $t9, $zero, 0x1
/* 0A08 */ lui    $at, 0x4F00
/* 0A0C */ mul.s  $f6, $f4, $f14
/* 0A10 */ cfc1   $t8, $31
/* 0A14 */ ctc1   $t9, $31
/* 0A18 */ nop
/* 0A1C */ cvt.w.s $f8, $f6
/* 0A20 */ cfc1   $t9, $31
/* 0A24 */ nop
/* 0A28 */ andi   $t9, $t9, 0x78
/* 0A2C */ beql   $t9, $zero, .LA7C
/* 0A30 */ mfc1   $t9, $f8
/* 0A34 */ mtc1   $at, $f8
/* 0A38 */ addiu  $t9, $zero, 0x1
/* 0A3C */ sub.s  $f8, $f6, $f8
/* 0A40 */ ctc1   $t9, $31
/* 0A44 */ nop
/* 0A48 */ cvt.w.s $f8, $f8
/* 0A4C */ cfc1   $t9, $31
/* 0A50 */ nop
/* 0A54 */ andi   $t9, $t9, 0x78
/* 0A58 */ bnez   $t9, .LA70
/* 0A5C */ nop
/* 0A60 */ mfc1   $t9, $f8
/* 0A64 */ lui    $at, 0x8000
/* 0A68 */ b      .LA88
/* 0A6C */ or     $t9, $t9, $at
.LA70:
/* 0A70 */ b      .LA88
/* 0A74 */ addiu  $t9, $zero, -0x1
/* 0A78 */ mfc1   $t9, $f8
.LA7C:
/* 0A7C */ nop
/* 0A80 */ bltz   $t9, .LA70
/* 0A84 */ nop
.LA88:
/* 0A88 */ sb     $t9, 0xF($t0)
/* 0A8C */ lbu    $t2, 0x20($s0)
/* 0A90 */ ctc1   $t8, $31
/* 0A94 */ lh     $t1, 0x1C($a1)
/* 0A98 */ andi   $t6, $t2, 0x3
/* 0A9C */ or     $t2, $t6, $zero
/* 0AA0 */ addiu  $a3, $a3, 0x1
.LAA4:
/* 0AA4 */ b      .LACC
/* 0AA8 */ sll    $t0, $t1, 4
/* 0AAC */ lbu    $t7, 0x1C($s0)
.LAB0:
/* 0AB0 */ addu   $t8, $v0, $t3
/* 0AB4 */ sb     $t7, 0xF($t8)
/* 0AB8 */ lbu    $t2, 0x20($s0)
/* 0ABC */ lh     $t1, 0x1C($a1)
/* 0AC0 */ andi   $t9, $t2, 0x3
/* 0AC4 */ or     $t2, $t9, $zero
/* 0AC8 */ sll    $t0, $t1, 4
.LACC:
/* 0ACC */ addiu  $t3, $t3, 0x10
/* 0AD0 */ slt    $at, $t3, $t0
/* 0AD4 */ bnez   $at, .L8B4
/* 0AD8 */ nop
.LADC:
/* 0ADC */ beql   $t4, $t2, .LB3C
/* 0AE0 */ lb     $t9, 0x17($a0)
/* 0AE4 */ lh     $t6, 0x14($a0)
/* 0AE8 */ bnel   $t6, $zero, .LB18
/* 0AEC */ lw     $t8, 0x0($a1)
/* 0AF0 */ lw     $t7, 0x0($a1)
/* 0AF4 */ or     $t8, $t7, $t5
/* 0AF8 */ sw     $t8, 0x0($a1)
/* 0AFC */ lbu    $t9, 0x21($s0)
/* 0B00 */ ori    $t7, $t8, 0x800
/* 0B04 */ beql   $t9, $zero, .LB90
/* 0B08 */ lh     $t7, 0x36($a2)
/* 0B0C */ b      .LB8C
/* 0B10 */ sw     $t7, 0x0($a1)
/* 0B14 */ lw     $t8, 0x0($a1)
.LB18:
/* 0B18 */ and    $t9, $t8, $s1
/* 0B1C */ sw     $t9, 0x0($a1)
/* 0B20 */ lbu    $t6, 0x21($s0)
/* 0B24 */ and    $t8, $t9, $s2
/* 0B28 */ beql   $t6, $zero, .LB90
/* 0B2C */ lh     $t7, 0x36($a2)
/* 0B30 */ b      .LB8C
/* 0B34 */ sw     $t8, 0x0($a1)
/* 0B38 */ lb     $t9, 0x17($a0)
.LB3C:
/* 0B3C */ beql   $t9, $zero, .LB78
/* 0B40 */ lbu    $t8, 0x1C($s0)
/* 0B44 */ lw     $t6, 0x0($a1)
/* 0B48 */ and    $t7, $t6, $s1
/* 0B4C */ sw     $t7, 0x0($a1)
/* 0B50 */ lb     $t8, 0x18($a0)
/* 0B54 */ beql   $t8, $zero, .LB90
/* 0B58 */ lh     $t7, 0x36($a2)
/* 0B5C */ lbu    $t9, 0x1D($s0)
/* 0B60 */ or     $t7, $t7, $t5
/* 0B64 */ bnel   $t9, $zero, .LB90
/* 0B68 */ lh     $t7, 0x36($a2)
/* 0B6C */ b      .LB8C
/* 0B70 */ sw     $t7, 0x0($a1)
/* 0B74 */ lbu    $t8, 0x1C($s0)
.LB78:
/* 0B78 */ bnel   $t8, $zero, .LB90
/* 0B7C */ lh     $t7, 0x36($a2)
/* 0B80 */ lw     $t9, 0x0($a1)
/* 0B84 */ or     $t6, $t9, $t5
/* 0B88 */ sw     $t6, 0x0($a1)
.LB8C:
/* 0B8C */ lh     $t7, 0x36($a2)
.LB90:
/* 0B90 */ addiu  $v1, $v1, 0x1
/* 0B94 */ addiu  $a1, $a1, 0x18
/* 0B98 */ slt    $at, $v1, $t7
/* 0B9C */ bnel   $at, $zero, .L888
/* 0BA0 */ lb     $t7, 0x16($a0)
.LBA4:
/* 0BA4 */ lw     $s0, 0x4($sp)
/* 0BA8 */ lw     $s1, 0x8($sp)
/* 0BAC */ lw     $s2, 0xC($sp)
/* 0BB0 */ jr     $ra
/* 0BB4 */ addiu  $sp, $sp, 0x10

# export 2
glabel AlphaAnimator_update
/* 0BB8 */ sw     $a0, 0x0($sp)
/* 0BBC */ jr     $ra
/* 0BC0 */ nop

# export 3
glabel AlphaAnimator_print
/* 0BC4 */ lui    $gp, 0x0
/* 0BC8 */ ori    $gp, $gp, 0x0
/* 0BCC */ nop
/* 0BD0 */ addiu  $sp, $sp, -0x28
/* 0BD4 */ sw     $ra, 0x24($sp)
/* 0BD8 */ sw     $gp, 0x20($sp)
/* 0BDC */ lb     $t6, 0x3F($sp)
/* 0BE0 */ lw     $t7, 0x38($sp)
/* 0BE4 */ lui    $at, 0x3F80
/* 0BE8 */ beql   $t6, $zero, .LC0C
/* 0BEC */ lw     $ra, 0x24($sp)
/* 0BF0 */ lw     $t9, GOT_objDrawModel($gp)
/* 0BF4 */ mtc1   $at, $f18
/* 0BF8 */ sw     $t7, 0x10($sp)
/* 0BFC */ jalr   $t9
/* 0C00 */ swc1   $f18, 0x14($sp)
/* 0C04 */ lw     $gp, 0x20($sp)
/* 0C08 */ lw     $ra, 0x24($sp)
.LC0C:
/* 0C0C */ addiu  $sp, $sp, 0x28
/* 0C10 */ jr     $ra
/* 0C14 */ nop

# export 4
glabel AlphaAnimator_free
/* 0C18 */ lui    $gp, 0x0
/* 0C1C */ ori    $gp, $gp, 0x0
/* 0C20 */ nop
/* 0C24 */ addiu  $sp, $sp, -0x20
/* 0C28 */ sw     $ra, 0x1C($sp)
/* 0C2C */ sw     $gp, 0x18($sp)
/* 0C30 */ sw     $a1, 0x24($sp)
/* 0C34 */ lw     $v0, 0xB8($a0)
/* 0C38 */ lw     $a1, 0x10($v0)
/* 0C3C */ beql   $a1, $zero, .LC5C
/* 0C40 */ lw     $ra, 0x1C($sp)
/* 0C44 */ lw     $t9, GOT_mmFree($gp)
/* 0C48 */ or     $a0, $a1, $zero
/* 0C4C */ jalr   $t9
/* 0C50 */ nop
/* 0C54 */ lw     $gp, 0x18($sp)
/* 0C58 */ lw     $ra, 0x1C($sp)
.LC5C:
/* 0C5C */ addiu  $sp, $sp, 0x20
/* 0C60 */ jr     $ra
/* 0C64 */ nop

# export 5
glabel AlphaAnimator_getModelFlags
/* 0C68 */ sw     $a0, 0x0($sp)
/* 0C6C */ or     $v0, $zero, $zero
/* 0C70 */ jr     $ra
/* 0C74 */ nop

# export 6
glabel AlphaAnimator_getStateSize
/* 0C78 */ sw     $a0, 0x0($sp)
/* 0C7C */ sw     $a1, 0x4($sp)
/* 0C80 */ addiu  $v0, $zero, 0x1C
/* 0C84 */ jr     $ra
/* 0C88 */ nop

# stores the distance of each vertex of its shapes
glabel AlphaAnimator_measure
/* 0C8C */ lui    $gp, 0x0
/* 0C90 */ ori    $gp, $gp, 0x0
/* 0C94 */ nop
/* 0C98 */ addiu  $sp, $sp, -0x50
/* 0C9C */ sw     $s6, 0x40($sp)
/* 0CA0 */ sw     $s0, 0x28($sp)
/* 0CA4 */ or     $s0, $a0, $zero
/* 0CA8 */ or     $s6, $a1, $zero
/* 0CAC */ sw     $ra, 0x4C($sp)
/* 0CB0 */ sw     $gp, 0x48($sp)
/* 0CB4 */ sw     $s7, 0x44($sp)
/* 0CB8 */ sw     $s5, 0x3C($sp)
/* 0CBC */ sw     $s4, 0x38($sp)
/* 0CC0 */ sw     $s3, 0x34($sp)
/* 0CC4 */ sw     $s2, 0x30($sp)
/* 0CC8 */ sw     $s1, 0x2C($sp)
/* 0CCC */ sdc1   $f22, 0x20($sp)
/* 0CD0 */ sdc1   $f20, 0x18($sp)
/* 0CD4 */ lw     $t9, GOT_trackFindBlock($gp)
/* 0CD8 */ lwc1   $f12, 0xC($s0)
/* 0CDC */ lwc1   $f14, 0x10($s0)
/* 0CE0 */ jalr   $t9
/* 0CE4 */ lw     $a2, 0x14($s0)
/* 0CE8 */ lw     $gp, 0x48($sp)
/* 0CEC */ or     $a0, $v0, $zero
/* 0CF0 */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 0CF4 */ jalr   $t9
/* 0CF8 */ nop
/* 0CFC */ lw     $gp, 0x48($sp)
/* 0D00 */ beqz   $v0, .LE70
/* 0D04 */ or     $s5, $v0, $zero
/* 0D08 */ lh     $t6, 0x30($v0)
/* 0D0C */ andi   $t7, $t6, 0x8
/* 0D10 */ beql   $t7, $zero, .LE74
/* 0D14 */ lw     $ra, 0x4C($sp)
/* 0D18 */ lw     $s2, GOT_D_80092A70($gp)
/* 0D1C */ lwc1   $f4, 0xC($s0)
/* 0D20 */ lw     $t9, GOT_func_8001647C($gp)
/* 0D24 */ lwc1   $f6, 0x0($s2)
/* 0D28 */ lui    $at, 0x4420
/* 0D2C */ mtc1   $at, $f10
/* 0D30 */ sub.s  $f8, $f4, $f6
/* 0D34 */ jalr   $t9
/* 0D38 */ div.s  $f12, $f8, $f10
/* 0D3C */ lw     $gp, 0x48($sp)
/* 0D40 */ lwc1   $f16, 0x14($s0)
/* 0D44 */ lui    $at, 0x4420
/* 0D48 */ lw     $s4, GOT_D_80092A74($gp)
/* 0D4C */ lw     $t9, GOT_func_8001647C($gp)
/* 0D50 */ mtc1   $at, $f6
/* 0D54 */ lwc1   $f18, 0x0($s4)
/* 0D58 */ or     $s1, $v0, $zero
/* 0D5C */ sub.s  $f4, $f16, $f18
/* 0D60 */ jalr   $t9
/* 0D64 */ div.s  $f12, $f4, $f6
/* 0D68 */ mtc1   $s1, $f8
/* 0D6C */ lui    $at, 0x4420
/* 0D70 */ mtc1   $at, $f0
/* 0D74 */ cvt.s.w $f10, $f8
/* 0D78 */ mtc1   $v0, $f8
/* 0D7C */ lwc1   $f18, 0x0($s2)
/* 0D80 */ lwc1   $f6, 0xC($s0)
/* 0D84 */ lh     $v1, 0x36($s5)
/* 0D88 */ lw     $a0, 0xC($s5)
/* 0D8C */ mul.s  $f16, $f10, $f0
/* 0D90 */ lw     $gp, 0x48($sp)
/* 0D94 */ or     $s7, $zero, $zero
/* 0D98 */ or     $s3, $zero, $zero
/* 0D9C */ cvt.s.w $f10, $f8
/* 0DA0 */ add.s  $f4, $f16, $f18
/* 0DA4 */ mul.s  $f16, $f10, $f0
/* 0DA8 */ lwc1   $f18, 0x0($s4)
/* 0DAC */ or     $s4, $a0, $zero
/* 0DB0 */ sub.s  $f20, $f6, $f4
/* 0DB4 */ lwc1   $f4, 0x14($s0)
/* 0DB8 */ add.s  $f6, $f16, $f18
/* 0DBC */ blez   $v1, .LE70
/* 0DC0 */ sub.s  $f22, $f4, $f6
.LDC4:
/* 0DC4 */ lb     $t8, 0x16($s6)
/* 0DC8 */ lbu    $t9, 0x14($s4)
/* 0DCC */ bnel   $t8, $t9, .LE64
/* 0DD0 */ addiu  $s7, $s7, 0x1
/* 0DD4 */ lh     $s0, 0x4($s4)
/* 0DD8 */ lh     $t0, 0x1C($s4)
/* 0DDC */ sll    $s2, $s3, 2
/* 0DE0 */ sll    $s1, $s0, 4
/* 0DE4 */ slt    $at, $s0, $t0
/* 0DE8 */ beql   $at, $zero, .LE64
/* 0DEC */ addiu  $s7, $s7, 0x1
.LDF0:
/* 0DF0 */ lw     $t1, 0x4($s5)
/* 0DF4 */ lw     $t9, GOT_sqrtf($gp)
/* 0DF8 */ addu   $v0, $t1, $s1
/* 0DFC */ lh     $t2, 0x0($v0)
/* 0E00 */ lh     $t3, 0x4($v0)
/* 0E04 */ mtc1   $t2, $f8
/* 0E08 */ mtc1   $t3, $f10
/* 0E0C */ cvt.s.w $f0, $f8
/* 0E10 */ cvt.s.w $f2, $f10
/* 0E14 */ sub.s  $f0, $f0, $f20
/* 0E18 */ sub.s  $f2, $f2, $f22
/* 0E1C */ mul.s  $f16, $f0, $f0
/* 0E20 */ nop
/* 0E24 */ mul.s  $f18, $f2, $f2
/* 0E28 */ jalr   $t9
/* 0E2C */ add.s  $f12, $f16, $f18
/* 0E30 */ lw     $t4, 0x10($s6)
/* 0E34 */ lw     $gp, 0x48($sp)
/* 0E38 */ addiu  $s0, $s0, 0x1
/* 0E3C */ addu   $t5, $t4, $s2
/* 0E40 */ swc1   $f0, 0x0($t5)
/* 0E44 */ lh     $t6, 0x1C($s4)
/* 0E48 */ addiu  $s1, $s1, 0x10
/* 0E4C */ addiu  $s2, $s2, 0x4
/* 0E50 */ slt    $at, $s0, $t6
/* 0E54 */ bnez   $at, .LDF0
/* 0E58 */ addiu  $s3, $s3, 0x1
/* 0E5C */ lh     $v1, 0x36($s5)
/* 0E60 */ addiu  $s7, $s7, 0x1
.LE64:
/* 0E64 */ slt    $at, $s7, $v1
/* 0E68 */ bnez   $at, .LDC4
/* 0E6C */ addiu  $s4, $s4, 0x18
.LE70:
/* 0E70 */ lw     $ra, 0x4C($sp)
.LE74:
/* 0E74 */ ldc1   $f20, 0x18($sp)
/* 0E78 */ ldc1   $f22, 0x20($sp)
/* 0E7C */ lw     $s0, 0x28($sp)
/* 0E80 */ lw     $s1, 0x2C($sp)
/* 0E84 */ lw     $s2, 0x30($sp)
/* 0E88 */ lw     $s3, 0x34($sp)
/* 0E8C */ lw     $s4, 0x38($sp)
/* 0E90 */ lw     $s5, 0x3C($sp)
/* 0E94 */ lw     $s6, 0x40($sp)
/* 0E98 */ lw     $s7, 0x44($sp)
/* 0E9C */ jr     $ra
/* 0EA0 */ addiu  $sp, $sp, 0x50
/* 0EA4 */ nop
/* 0EA8 */ nop
/* 0EAC */ nop

dll_rodata
ro_0:
    .asciz "%d:%d,%d %d:%d\n"
    .balign 4
ro_10:
    .word 0x3CA3D70A  # 0.02f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
