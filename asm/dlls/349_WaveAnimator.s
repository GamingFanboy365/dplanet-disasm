# DLL 349 (id 0x808C): WaveAnimator (objects: WaveAnimator)
# text 0x12D0, rodata 0x10, data 0x10, bss 0x10
.include "dll.inc"

dll_header 10, 1, 1
dll_ctor   WaveAnimator_ctor
dll_dtor   WaveAnimator_dtor
dll_export WaveAnimator_setup  # 0
dll_export WaveAnimator_control  # 1
dll_export WaveAnimator_update  # 2
dll_export WaveAnimator_print  # 3
dll_export WaveAnimator_free  # 4
dll_export WaveAnimator_getModelFlags  # 5
dll_export WaveAnimator_getStateSize  # 6
dll_export WaveAnimator_calmTo  # 7
dll_export WaveAnimator_fadeTexture  # 8
dll_export WaveAnimator_fadeColour  # 9
dll_header_end

dll_got
got_import objAddToGroup, 0x10
got_import trackFindBlock, 0x14
got_import trackGetBlockByIndex, 0x18
got_import gDLL_flicker, 0x1C
got_import D_8008C958, 0x20
got_import mathRnd, 0x24
got_import blockFindShapeByTag, 0x28
got_import func_8004A2CC, 0x2C
got_import D_8008C950, 0x30
got_import objDrawModel, 0x34
got_import mmFree, 0x38
got_import objRemoveFromGroup, 0x3C
got_import mmAlloc, 0x40
got_import sinCosF_A, 0x44
dll_gp_relocs
    .word WaveAnimator_setup
    .word WaveAnimator_control
    .word WaveAnimator_update
    .word WaveAnimator_print
    .word WaveAnimator_free
    .word WaveAnimator_buildTables
dll_data_relocs
dll_got_end

dll_text

glabel WaveAnimator_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WaveAnimator_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WaveAnimator_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ lui    $at, 0x3F80
/* 002C */ mtc1   $at, $f0
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a2, 0x28($sp)
/* 003C */ or     $a3, $a0, $zero
/* 0040 */ lw     $a2, 0xB8($a3)
/* 0044 */ lb     $t6, 0x20($a1)
/* 0048 */ lw     $t5, GOT_data($gp)
/* 004C */ sw     $t6, 0x18($a2)
/* 0050 */ lh     $t7, 0x18($a1)
/* 0054 */ sw     $t7, 0x0($a2)
/* 0058 */ lh     $t8, 0x1A($a1)
/* 005C */ sw     $t8, 0x4($a2)
/* 0060 */ lb     $t9, 0x1C($a1)
/* 0064 */ sw     $t9, 0x8($a2)
/* 0068 */ lb     $t0, 0x1D($a1)
/* 006C */ sw     $t0, 0xC($a2)
/* 0070 */ lb     $t1, 0x1E($a1)
/* 0074 */ mtc1   $t1, $f4
/* 0078 */ nop
/* 007C */ cvt.s.w $f6, $f4
/* 0080 */ swc1   $f6, 0x10($a2)
/* 0084 */ lb     $t2, 0x1F($a1)
/* 0088 */ mtc1   $t2, $f8
/* 008C */ nop
/* 0090 */ cvt.s.w $f10, $f8
/* 0094 */ swc1   $f10, 0x14($a2)
/* 0098 */ lb     $t3, 0x21($a1)
/* 009C */ sw     $t3, 0x1C($a2)
/* 00A0 */ lb     $t4, 0x22($a1)
/* 00A4 */ swc1   $f0, 0x2C($a2)
/* 00A8 */ swc1   $f0, 0x30($a2)
/* 00AC */ sw     $t4, 0x20($a2)
/* 00B0 */ lbu    $t5, %lo(data_0)($t5)
/* 00B4 */ bnez   $t5, .LDC
/* 00B8 */ nop
/* 00BC */ lw     $t9, GOT_text($gp)
/* 00C0 */ or     $a0, $a2, $zero
/* 00C4 */ sw     $a3, 0x20($sp)
/* 00C8 */ addiu  $t9, $t9, %lo(WaveAnimator_buildTables)
/* 00CC */ jalr   $t9
/* 00D0 */ nop
/* 00D4 */ lw     $gp, 0x18($sp)
/* 00D8 */ lw     $a3, 0x20($sp)
.LDC:
/* 00DC */ lw     $t9, GOT_objAddToGroup($gp)
/* 00E0 */ or     $a0, $a3, $zero
/* 00E4 */ addiu  $a1, $zero, 0x1D
/* 00E8 */ jalr   $t9
/* 00EC */ nop
/* 00F0 */ lw     $gp, 0x18($sp)
/* 00F4 */ lw     $ra, 0x1C($sp)
/* 00F8 */ lw     $t6, GOT_data($gp)
/* 00FC */ lw     $at, GOT_data($gp)
/* 0100 */ lbu    $t6, %lo(data_0)($t6)
/* 0104 */ addiu  $t7, $t6, 0x1
/* 0108 */ sb     $t7, %lo(data_0)($at)
/* 010C */ jr     $ra
/* 0110 */ addiu  $sp, $sp, 0x20

# export 1
glabel WaveAnimator_control
/* 0114 */ lui    $gp, 0x0
/* 0118 */ ori    $gp, $gp, 0x0
/* 011C */ nop
/* 0120 */ addiu  $sp, $sp, -0xE0
/* 0124 */ sw     $ra, 0x74($sp)
/* 0128 */ sw     $fp, 0x70($sp)
/* 012C */ sw     $gp, 0x6C($sp)
/* 0130 */ sw     $s7, 0x68($sp)
/* 0134 */ sw     $s6, 0x64($sp)
/* 0138 */ sw     $s5, 0x60($sp)
/* 013C */ sw     $s4, 0x5C($sp)
/* 0140 */ sw     $s3, 0x58($sp)
/* 0144 */ sw     $s2, 0x54($sp)
/* 0148 */ sw     $s1, 0x50($sp)
/* 014C */ sw     $s0, 0x4C($sp)
/* 0150 */ sdc1   $f30, 0x40($sp)
/* 0154 */ sdc1   $f28, 0x38($sp)
/* 0158 */ sdc1   $f26, 0x30($sp)
/* 015C */ sdc1   $f24, 0x28($sp)
/* 0160 */ sdc1   $f22, 0x20($sp)
/* 0164 */ sdc1   $f20, 0x18($sp)
/* 0168 */ sw     $zero, 0xC0($sp)
/* 016C */ sw     $zero, 0xBC($sp)
/* 0170 */ sw     $zero, 0xB8($sp)
/* 0174 */ sw     $zero, 0xB4($sp)
/* 0178 */ sw     $zero, 0xB0($sp)
/* 017C */ sw     $zero, 0xAC($sp)
/* 0180 */ lw     $t6, 0x4C($a0)
/* 0184 */ sw     $t6, 0x8C($sp)
/* 0188 */ lw     $s2, 0xB8($a0)
/* 018C */ lw     $t7, 0x18($s2)
/* 0190 */ beql   $t7, $zero, .L9E4
/* 0194 */ lw     $ra, 0x74($sp)
/* 0198 */ lw     $t9, GOT_trackFindBlock($gp)
/* 019C */ lwc1   $f12, 0xC($a0)
/* 01A0 */ lwc1   $f14, 0x10($a0)
/* 01A4 */ jalr   $t9
/* 01A8 */ lw     $a2, 0x14($a0)
/* 01AC */ lw     $gp, 0x6C($sp)
/* 01B0 */ or     $a0, $v0, $zero
/* 01B4 */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 01B8 */ jalr   $t9
/* 01BC */ nop
/* 01C0 */ lw     $gp, 0x6C($sp)
/* 01C4 */ beqz   $v0, .L9E0
/* 01C8 */ or     $s7, $v0, $zero
/* 01CC */ lh     $t8, 0x30($v0)
/* 01D0 */ andi   $t9, $t8, 0x8
/* 01D4 */ beql   $t9, $zero, .L9E4
/* 01D8 */ lw     $ra, 0x74($sp)
/* 01DC */ lw     $t2, GOT_gDLL_flicker($gp)
/* 01E0 */ addiu  $t0, $sp, 0xB0
/* 01E4 */ addiu  $t1, $sp, 0xAC
/* 01E8 */ lw     $t2, 0x0($t2)
/* 01EC */ sw     $t1, 0x14($sp)
/* 01F0 */ sw     $t0, 0x10($sp)
/* 01F4 */ lw     $t3, 0x0($t2)
/* 01F8 */ addiu  $a0, $sp, 0xC0
/* 01FC */ addiu  $a1, $sp, 0xBC
/* 0200 */ lw     $t9, 0xC($t3)  # gDLL_flicker[2]
/* 0204 */ addiu  $a2, $sp, 0xB8
/* 0208 */ addiu  $a3, $sp, 0xB4
/* 020C */ jalr   $t9
/* 0210 */ nop
/* 0214 */ lbu    $t4, 0x34($s2)
/* 0218 */ lw     $gp, 0x6C($sp)
/* 021C */ addiu  $fp, $zero, 0x5C
/* 0220 */ andi   $t5, $t4, 0x1
/* 0224 */ beql   $t5, $zero, .L26C
/* 0228 */ lh     $t6, 0x30($s7)
/* 022C */ lw     $at, GOT_ro($gp)
/* 0230 */ lwc1   $f10, 0x2C($s2)
/* 0234 */ lwc1   $f0, 0x30($s2)
/* 0238 */ lwc1   $f4, %lo(ro_0)($at)
/* 023C */ lw     $at, GOT_D_8008C958($gp)
/* 0240 */ lwc1   $f6, 0x0($at)
/* 0244 */ mul.s  $f8, $f4, $f6
/* 0248 */ sub.s  $f16, $f10, $f8
/* 024C */ swc1   $f16, 0x2C($s2)
/* 0250 */ lwc1   $f18, 0x2C($s2)
/* 0254 */ c.lt.s $f18, $f0
/* 0258 */ nop
/* 025C */ bc1fl  .L26C
/* 0260 */ lh     $t6, 0x30($s7)
/* 0264 */ swc1   $f0, 0x2C($s2)
/* 0268 */ lh     $t6, 0x30($s7)
.L26C:
/* 026C */ lui    $at, 0x41A0
/* 0270 */ andi   $t7, $t6, 0x1
/* 0274 */ sll    $t8, $t7, 2
/* 0278 */ addu   $t0, $s7, $t8
/* 027C */ lw     $t1, 0x20($t0)
/* 0280 */ sw     $zero, 0xD4($sp)
/* 0284 */ sw     $t1, 0x9C($sp)
/* 0288 */ lh     $v0, 0x36($s7)
/* 028C */ lw     $v1, 0xC($s7)
/* 0290 */ blez   $v0, .L9D8
/* 0294 */ or     $s6, $v1, $zero
/* 0298 */ mtc1   $at, $f30
/* 029C */ lui    $at, 0x4250
/* 02A0 */ mtc1   $at, $f28
/* 02A4 */ lui    $at, 0x437F
/* 02A8 */ mtc1   $at, $f26
/* 02AC */ lui    $at, 0x3F80
/* 02B0 */ lw     $s4, GOT_bss($gp)
/* 02B4 */ mtc1   $at, $f24
/* 02B8 */ lui    $at, 0x41C0
/* 02BC */ mtc1   $at, $f22
/* 02C0 */ addiu  $s4, $s4, %lo(bss_C)
.L2C4:
/* 02C4 */ lw     $t2, 0x18($s2)
/* 02C8 */ lbu    $t3, 0x14($s6)
/* 02CC */ bnel   $t2, $t3, .L9C4
/* 02D0 */ lw     $t3, 0xD4($sp)
/* 02D4 */ lh     $s5, 0x4($s6)
/* 02D8 */ lh     $t9, 0x1C($s6)
/* 02DC */ lw     $t4, 0x9C($sp)
/* 02E0 */ sll    $t5, $s5, 4
/* 02E4 */ slt    $at, $s5, $t9
/* 02E8 */ beqz   $at, .L9C0
/* 02EC */ addu   $s0, $t4, $t5
/* 02F0 */ lw     $t6, 0x4($s7)
.L2F4:
/* 02F4 */ sll    $t7, $s5, 4
/* 02F8 */ lw     $a1, 0x20($s2)
/* 02FC */ addu   $s3, $t6, $t7
/* 0300 */ lh     $t8, 0x0($s3)
/* 0304 */ lh     $t0, 0x4($s3)
/* 0308 */ div    $zero, $t8, $fp
/* 030C */ mflo   $v1
/* 0310 */ bnez   $fp, .L31C
/* 0314 */ nop
/* 0318 */ break  7
.L31C:
/* 031C */ addiu  $at, $zero, -0x1
/* 0320 */ bne    $fp, $at, .L334
/* 0324 */ lui    $at, 0x8000
/* 0328 */ bne    $t8, $at, .L334
/* 032C */ nop
/* 0330 */ break  6
.L334:
/* 0334 */ div    $zero, $t0, $fp
/* 0338 */ bnez   $fp, .L344
/* 033C */ nop
/* 0340 */ break  7
.L344:
/* 0344 */ addiu  $at, $zero, -0x1
/* 0348 */ bne    $fp, $at, .L35C
/* 034C */ lui    $at, 0x8000
/* 0350 */ bne    $t0, $at, .L35C
/* 0354 */ nop
/* 0358 */ break  6
.L35C:
/* 035C */ mflo   $a0
/* 0360 */ slt    $at, $v1, $a1
/* 0364 */ bnel   $at, $zero, .L374
/* 0368 */ slt    $at, $a0, $a1
/* 036C */ or     $v1, $zero, $zero
/* 0370 */ slt    $at, $a0, $a1
.L374:
/* 0374 */ bnez   $at, .L380
/* 0378 */ nop
/* 037C */ or     $a0, $zero, $zero
.L380:
/* 0380 */ multu  $a1, $a0
/* 0384 */ lw     $t2, GOT_bss($gp)
/* 0388 */ lw     $t4, 0x1C($s2)
/* 038C */ lw     $t7, GOT_bss($gp)
/* 0390 */ lw     $t2, %lo(bss_8)($t2)
/* 0394 */ lwc1   $f6, 0x10($s2)
/* 0398 */ lw     $t7, %lo(bss_4)($t7)
/* 039C */ lwc1   $f8, 0x14($s2)
/* 03A0 */ mflo   $t1
/* 03A4 */ addu   $s1, $t1, $v1
/* 03A8 */ sll    $t3, $s1, 2
/* 03AC */ addu   $v0, $t2, $t3
/* 03B0 */ lh     $t9, 0x0($v0)
/* 03B4 */ lh     $t6, 0x2($v0)
/* 03B8 */ lh     $t1, 0x6($s3)
/* 03BC */ multu  $t9, $t4
/* 03C0 */ mflo   $t5
/* 03C4 */ addu   $s1, $t6, $t5
/* 03C8 */ sll    $t8, $s1, 2
/* 03CC */ addu   $t0, $t7, $t8
/* 03D0 */ lwc1   $f4, 0x0($t0)
/* 03D4 */ add.s  $f10, $f4, $f6
/* 03D8 */ bnez   $t1, .L3FC
/* 03DC */ add.s  $f20, $f10, $f8
/* 03E0 */ lw     $t9, GOT_mathRnd($gp)
/* 03E4 */ addiu  $a0, $zero, 0x1
/* 03E8 */ addiu  $a1, $zero, 0x5
/* 03EC */ jalr   $t9
/* 03F0 */ nop
/* 03F4 */ lw     $gp, 0x6C($sp)
/* 03F8 */ sh     $v0, 0x6($s3)
.L3FC:
/* 03FC */ lbu    $t2, 0x34($s2)
/* 0400 */ lw     $t0, 0x8C($sp)
/* 0404 */ andi   $t3, $t2, 0x1
/* 0408 */ beql   $t3, $zero, .L8F8
/* 040C */ lbu    $t1, 0x23($t0)
/* 0410 */ lw     $t9, 0x0($s4)
/* 0414 */ sll    $v0, $s1, 2
/* 0418 */ subu   $v0, $v0, $s1
/* 041C */ addu   $t4, $t9, $v0
/* 0420 */ lbu    $t6, 0x0($t4)
/* 0424 */ lw     $t5, 0xC0($sp)
/* 0428 */ multu  $t6, $t5
/* 042C */ mflo   $t7
/* 0430 */ sra    $t8, $t7, 8
/* 0434 */ sb     $t8, 0xC($s0)
/* 0438 */ lw     $t0, 0x0($s4)
/* 043C */ lw     $t3, 0xBC($sp)
/* 0440 */ addu   $t1, $t0, $v0
/* 0444 */ lbu    $t2, 0x1($t1)
/* 0448 */ multu  $t2, $t3
/* 044C */ mflo   $t9
/* 0450 */ sra    $t4, $t9, 8
/* 0454 */ sb     $t4, 0xD($s0)
/* 0458 */ lw     $t6, 0x0($s4)
/* 045C */ lw     $t8, 0xB8($sp)
/* 0460 */ addu   $t5, $t6, $v0
/* 0464 */ lbu    $t7, 0x2($t5)
/* 0468 */ multu  $t7, $t8
/* 046C */ mflo   $t0
/* 0470 */ sra    $t1, $t0, 8
/* 0474 */ sb     $t1, 0xE($s0)
/* 0478 */ lwc1   $f16, 0x2C($s2)
/* 047C */ lbu    $t2, 0x34($s2)
/* 0480 */ mul.s  $f20, $f20, $f16
/* 0484 */ andi   $t3, $t2, 0x2
/* 0488 */ beql   $t3, $zero, .L500
/* 048C */ lbu    $t4, 0x34($s2)
/* 0490 */ lw     $t9, GOT_blockFindShapeByTag($gp)
/* 0494 */ or     $a0, $s7, $zero
/* 0498 */ lbu    $a1, 0x14($s6)
/* 049C */ jalr   $t9
/* 04A0 */ nop
/* 04A4 */ lw     $gp, 0x6C($sp)
/* 04A8 */ beqz   $v0, .L4FC
/* 04AC */ or     $v1, $v0, $zero
/* 04B0 */ lw     $t9, GOT_func_8004A2CC($gp)
/* 04B4 */ lh     $a0, 0x0($v1)
/* 04B8 */ jalr   $t9
/* 04BC */ nop
/* 04C0 */ lwc1   $f18, 0x2C($s2)
/* 04C4 */ lw     $gp, 0x6C($sp)
/* 04C8 */ sub.s  $f4, $f24, $f18
/* 04CC */ mul.s  $f6, $f4, $f26
/* 04D0 */ trunc.w.s $f10, $f6
/* 04D4 */ mfc1   $v1, $f10
/* 04D8 */ nop
/* 04DC */ bgez   $v1, .L4EC
/* 04E0 */ slti   $at, $v1, 0x100
/* 04E4 */ b      .L4F8
/* 04E8 */ or     $v1, $zero, $zero
.L4EC:
/* 04EC */ bnel   $at, $zero, .L4FC
/* 04F0 */ sw     $v1, 0x4($v0)
/* 04F4 */ addiu  $v1, $zero, 0xFF
.L4F8:
/* 04F8 */ sw     $v1, 0x4($v0)
.L4FC:
/* 04FC */ lbu    $t4, 0x34($s2)
.L500:
/* 0500 */ andi   $t6, $t4, 0x4
/* 0504 */ beql   $t6, $zero, .L940
/* 0508 */ lw     $t2, 0x0($s6)
/* 050C */ lh     $t5, 0x6($s3)
/* 0510 */ lwc1   $f0, 0x2C($s2)
/* 0514 */ slti   $at, $t5, 0x5
/* 0518 */ beql   $at, $zero, .L704
/* 051C */ lbu    $t7, 0xC($s0)
/* 0520 */ lbu    $t7, 0xC($s0)
/* 0524 */ addiu  $t1, $zero, 0x1
/* 0528 */ lui    $at, 0x4F00
/* 052C */ addiu  $t8, $t7, -0x34
/* 0530 */ mtc1   $t8, $f8
/* 0534 */ nop
/* 0538 */ cvt.s.w $f16, $f8
/* 053C */ mul.s  $f18, $f16, $f0
/* 0540 */ add.s  $f4, $f18, $f28
/* 0544 */ cfc1   $t0, $31
/* 0548 */ ctc1   $t1, $31
/* 054C */ nop
/* 0550 */ cvt.w.s $f6, $f4
/* 0554 */ cfc1   $t1, $31
/* 0558 */ nop
/* 055C */ andi   $t1, $t1, 0x78
/* 0560 */ beql   $t1, $zero, .L5B0
/* 0564 */ mfc1   $t1, $f6
/* 0568 */ mtc1   $at, $f6
/* 056C */ addiu  $t1, $zero, 0x1
/* 0570 */ sub.s  $f6, $f4, $f6
/* 0574 */ ctc1   $t1, $31
/* 0578 */ nop
/* 057C */ cvt.w.s $f6, $f6
/* 0580 */ cfc1   $t1, $31
/* 0584 */ nop
/* 0588 */ andi   $t1, $t1, 0x78
/* 058C */ bnez   $t1, .L5A4
/* 0590 */ nop
/* 0594 */ mfc1   $t1, $f6
/* 0598 */ lui    $at, 0x8000
/* 059C */ b      .L5BC
/* 05A0 */ or     $t1, $t1, $at
.L5A4:
/* 05A4 */ b      .L5BC
/* 05A8 */ addiu  $t1, $zero, -0x1
/* 05AC */ mfc1   $t1, $f6
.L5B0:
/* 05B0 */ nop
/* 05B4 */ bltz   $t1, .L5A4
/* 05B8 */ nop
.L5BC:
/* 05BC */ lbu    $t2, 0xD($s0)
/* 05C0 */ ctc1   $t0, $31
/* 05C4 */ sb     $t1, 0xC($s0)
/* 05C8 */ mtc1   $t2, $f10
/* 05CC */ lwc1   $f16, 0x2C($s2)
/* 05D0 */ addiu  $t9, $zero, 0x1
/* 05D4 */ cvt.s.w $f8, $f10
/* 05D8 */ lui    $at, 0x4F00
/* 05DC */ mul.s  $f18, $f8, $f16
/* 05E0 */ cfc1   $t3, $31
/* 05E4 */ ctc1   $t9, $31
/* 05E8 */ nop
/* 05EC */ cvt.w.s $f4, $f18
/* 05F0 */ cfc1   $t9, $31
/* 05F4 */ nop
/* 05F8 */ andi   $t9, $t9, 0x78
/* 05FC */ beql   $t9, $zero, .L64C
/* 0600 */ mfc1   $t9, $f4
/* 0604 */ mtc1   $at, $f4
/* 0608 */ addiu  $t9, $zero, 0x1
/* 060C */ sub.s  $f4, $f18, $f4
/* 0610 */ ctc1   $t9, $31
/* 0614 */ nop
/* 0618 */ cvt.w.s $f4, $f4
/* 061C */ cfc1   $t9, $31
/* 0620 */ nop
/* 0624 */ andi   $t9, $t9, 0x78
/* 0628 */ bnez   $t9, .L640
/* 062C */ nop
/* 0630 */ mfc1   $t9, $f4
/* 0634 */ lui    $at, 0x8000
/* 0638 */ b      .L658
/* 063C */ or     $t9, $t9, $at
.L640:
/* 0640 */ b      .L658
/* 0644 */ addiu  $t9, $zero, -0x1
/* 0648 */ mfc1   $t9, $f4
.L64C:
/* 064C */ nop
/* 0650 */ bltz   $t9, .L640
/* 0654 */ nop
.L658:
/* 0658 */ lbu    $t4, 0xE($s0)
/* 065C */ ctc1   $t3, $31
/* 0660 */ sb     $t9, 0xD($s0)
/* 0664 */ mtc1   $t4, $f6
/* 0668 */ lwc1   $f8, 0x2C($s2)
/* 066C */ addiu  $t5, $zero, 0x1
/* 0670 */ cvt.s.w $f10, $f6
/* 0674 */ lui    $at, 0x4F00
/* 0678 */ mul.s  $f16, $f10, $f8
/* 067C */ cfc1   $t6, $31
/* 0680 */ ctc1   $t5, $31
/* 0684 */ nop
/* 0688 */ cvt.w.s $f18, $f16
/* 068C */ cfc1   $t5, $31
/* 0690 */ nop
/* 0694 */ andi   $t5, $t5, 0x78
/* 0698 */ beql   $t5, $zero, .L6E8
/* 069C */ mfc1   $t5, $f18
/* 06A0 */ mtc1   $at, $f18
/* 06A4 */ addiu  $t5, $zero, 0x1
/* 06A8 */ sub.s  $f18, $f16, $f18
/* 06AC */ ctc1   $t5, $31
/* 06B0 */ nop
/* 06B4 */ cvt.w.s $f18, $f18
/* 06B8 */ cfc1   $t5, $31
/* 06BC */ nop
/* 06C0 */ andi   $t5, $t5, 0x78
/* 06C4 */ bnez   $t5, .L6DC
/* 06C8 */ nop
/* 06CC */ mfc1   $t5, $f18
/* 06D0 */ lui    $at, 0x8000
/* 06D4 */ b      .L6F4
/* 06D8 */ or     $t5, $t5, $at
.L6DC:
/* 06DC */ b      .L6F4
/* 06E0 */ addiu  $t5, $zero, -0x1
/* 06E4 */ mfc1   $t5, $f18
.L6E8:
/* 06E8 */ nop
/* 06EC */ bltz   $t5, .L6DC
/* 06F0 */ nop
.L6F4:
/* 06F4 */ ctc1   $t6, $31
/* 06F8 */ b      .L93C
/* 06FC */ sb     $t5, 0xE($s0)
/* 0700 */ lbu    $t7, 0xC($s0)
.L704:
/* 0704 */ lui    $at, 0x4333
/* 0708 */ mtc1   $at, $f8
/* 070C */ addiu  $t8, $t7, -0xB3
/* 0710 */ mtc1   $t8, $f4
/* 0714 */ addiu  $t1, $zero, 0x1
/* 0718 */ lui    $at, 0x4F00
/* 071C */ cvt.s.w $f6, $f4
/* 0720 */ mul.s  $f10, $f6, $f0
/* 0724 */ add.s  $f16, $f10, $f8
/* 0728 */ cfc1   $t0, $31
/* 072C */ ctc1   $t1, $31
/* 0730 */ nop
/* 0734 */ cvt.w.s $f18, $f16
/* 0738 */ cfc1   $t1, $31
/* 073C */ nop
/* 0740 */ andi   $t1, $t1, 0x78
/* 0744 */ beql   $t1, $zero, .L794
/* 0748 */ mfc1   $t1, $f18
/* 074C */ mtc1   $at, $f18
/* 0750 */ addiu  $t1, $zero, 0x1
/* 0754 */ sub.s  $f18, $f16, $f18
/* 0758 */ ctc1   $t1, $31
/* 075C */ nop
/* 0760 */ cvt.w.s $f18, $f18
/* 0764 */ cfc1   $t1, $31
/* 0768 */ nop
/* 076C */ andi   $t1, $t1, 0x78
/* 0770 */ bnez   $t1, .L788
/* 0774 */ nop
/* 0778 */ mfc1   $t1, $f18
/* 077C */ lui    $at, 0x8000
/* 0780 */ b      .L7A0
/* 0784 */ or     $t1, $t1, $at
.L788:
/* 0788 */ b      .L7A0
/* 078C */ addiu  $t1, $zero, -0x1
/* 0790 */ mfc1   $t1, $f18
.L794:
/* 0794 */ nop
/* 0798 */ bltz   $t1, .L788
/* 079C */ nop
.L7A0:
/* 07A0 */ lbu    $t2, 0xD($s0)
/* 07A4 */ ctc1   $t0, $31
/* 07A8 */ sb     $t1, 0xC($s0)
/* 07AC */ addiu  $t3, $t2, -0x18
/* 07B0 */ mtc1   $t3, $f4
/* 07B4 */ lwc1   $f10, 0x2C($s2)
/* 07B8 */ addiu  $t4, $zero, 0x1
/* 07BC */ cvt.s.w $f6, $f4
/* 07C0 */ lui    $at, 0x4F00
/* 07C4 */ mul.s  $f8, $f6, $f10
/* 07C8 */ add.s  $f16, $f8, $f22
/* 07CC */ cfc1   $t9, $31
/* 07D0 */ ctc1   $t4, $31
/* 07D4 */ nop
/* 07D8 */ cvt.w.s $f18, $f16
/* 07DC */ cfc1   $t4, $31
/* 07E0 */ nop
/* 07E4 */ andi   $t4, $t4, 0x78
/* 07E8 */ beql   $t4, $zero, .L838
/* 07EC */ mfc1   $t4, $f18
/* 07F0 */ mtc1   $at, $f18
/* 07F4 */ addiu  $t4, $zero, 0x1
/* 07F8 */ sub.s  $f18, $f16, $f18
/* 07FC */ ctc1   $t4, $31
/* 0800 */ nop
/* 0804 */ cvt.w.s $f18, $f18
/* 0808 */ cfc1   $t4, $31
/* 080C */ nop
/* 0810 */ andi   $t4, $t4, 0x78
/* 0814 */ bnez   $t4, .L82C
/* 0818 */ nop
/* 081C */ mfc1   $t4, $f18
/* 0820 */ lui    $at, 0x8000
/* 0824 */ b      .L844
/* 0828 */ or     $t4, $t4, $at
.L82C:
/* 082C */ b      .L844
/* 0830 */ addiu  $t4, $zero, -0x1
/* 0834 */ mfc1   $t4, $f18
.L838:
/* 0838 */ nop
/* 083C */ bltz   $t4, .L82C
/* 0840 */ nop
.L844:
/* 0844 */ lbu    $t6, 0xE($s0)
/* 0848 */ ctc1   $t9, $31
/* 084C */ sb     $t4, 0xD($s0)
/* 0850 */ addiu  $t5, $t6, -0x18
/* 0854 */ mtc1   $t5, $f4
/* 0858 */ lwc1   $f10, 0x2C($s2)
/* 085C */ addiu  $t8, $zero, 0x1
/* 0860 */ cvt.s.w $f6, $f4
/* 0864 */ lui    $at, 0x4F00
/* 0868 */ mul.s  $f8, $f6, $f10
/* 086C */ add.s  $f16, $f8, $f22
/* 0870 */ cfc1   $t7, $31
/* 0874 */ ctc1   $t8, $31
/* 0878 */ nop
/* 087C */ cvt.w.s $f18, $f16
/* 0880 */ cfc1   $t8, $31
/* 0884 */ nop
/* 0888 */ andi   $t8, $t8, 0x78
/* 088C */ beql   $t8, $zero, .L8DC
/* 0890 */ mfc1   $t8, $f18
/* 0894 */ mtc1   $at, $f18
/* 0898 */ addiu  $t8, $zero, 0x1
/* 089C */ sub.s  $f18, $f16, $f18
/* 08A0 */ ctc1   $t8, $31
/* 08A4 */ nop
/* 08A8 */ cvt.w.s $f18, $f18
/* 08AC */ cfc1   $t8, $31
/* 08B0 */ nop
/* 08B4 */ andi   $t8, $t8, 0x78
/* 08B8 */ bnez   $t8, .L8D0
/* 08BC */ nop
/* 08C0 */ mfc1   $t8, $f18
/* 08C4 */ lui    $at, 0x8000
/* 08C8 */ b      .L8E8
/* 08CC */ or     $t8, $t8, $at
.L8D0:
/* 08D0 */ b      .L8E8
/* 08D4 */ addiu  $t8, $zero, -0x1
/* 08D8 */ mfc1   $t8, $f18
.L8DC:
/* 08DC */ nop
/* 08E0 */ bltz   $t8, .L8D0
/* 08E4 */ nop
.L8E8:
/* 08E8 */ ctc1   $t7, $31
/* 08EC */ b      .L93C
/* 08F0 */ sb     $t8, 0xE($s0)
/* 08F4 */ lbu    $t1, 0x23($t0)
.L8F8:
/* 08F8 */ andi   $t2, $t1, 0x1
/* 08FC */ bnel   $t2, $zero, .L940
/* 0900 */ lw     $t2, 0x0($s6)
/* 0904 */ lw     $t3, 0x0($s4)
/* 0908 */ sll    $v0, $s1, 2
/* 090C */ subu   $v0, $v0, $s1
/* 0910 */ addu   $t9, $t3, $v0
/* 0914 */ lbu    $t4, 0x0($t9)
/* 0918 */ sb     $t4, 0xC($s0)
/* 091C */ lw     $t6, 0x0($s4)
/* 0920 */ addu   $t5, $t6, $v0
/* 0924 */ lbu    $t7, 0x1($t5)
/* 0928 */ sb     $t7, 0xD($s0)
/* 092C */ lw     $t8, 0x0($s4)
/* 0930 */ addu   $t0, $t8, $v0
/* 0934 */ lbu    $t1, 0x2($t0)
/* 0938 */ sb     $t1, 0xE($s0)
.L93C:
/* 093C */ lw     $t2, 0x0($s6)
.L940:
/* 0940 */ lui    $at, 0x2000
/* 0944 */ and    $t3, $t2, $at
/* 0948 */ beql   $t3, $zero, .L984
/* 094C */ lh     $t8, 0x2($s3)
/* 0950 */ lh     $t9, 0x2($s3)
/* 0954 */ lh     $t4, 0x40($s7)
/* 0958 */ subu   $t6, $t9, $t4
/* 095C */ mtc1   $t6, $f4
/* 0960 */ nop
/* 0964 */ cvt.s.w $f6, $f4
/* 0968 */ add.s  $f10, $f6, $f20
/* 096C */ mul.s  $f8, $f10, $f30
/* 0970 */ trunc.w.s $f16, $f8
/* 0974 */ mfc1   $t7, $f16
/* 0978 */ b      .L9A4
/* 097C */ sh     $t7, 0x2($s0)
/* 0980 */ lh     $t8, 0x2($s3)
.L984:
/* 0984 */ mtc1   $t8, $f18
/* 0988 */ nop
/* 098C */ cvt.s.w $f4, $f18
/* 0990 */ add.s  $f6, $f4, $f20
/* 0994 */ trunc.w.s $f10, $f6
/* 0998 */ mfc1   $t1, $f10
/* 099C */ nop
/* 09A0 */ sh     $t1, 0x2($s0)
.L9A4:
/* 09A4 */ lh     $t2, 0x1C($s6)
/* 09A8 */ addiu  $s5, $s5, 0x1
/* 09AC */ addiu  $s0, $s0, 0x10
/* 09B0 */ slt    $at, $s5, $t2
/* 09B4 */ bnel   $at, $zero, .L2F4
/* 09B8 */ lw     $t6, 0x4($s7)
/* 09BC */ lh     $v0, 0x36($s7)
.L9C0:
/* 09C0 */ lw     $t3, 0xD4($sp)
.L9C4:
/* 09C4 */ addiu  $s6, $s6, 0x18
/* 09C8 */ addiu  $t9, $t3, 0x1
/* 09CC */ slt    $at, $t9, $v0
/* 09D0 */ bnez   $at, .L2C4
/* 09D4 */ sw     $t9, 0xD4($sp)
.L9D8:
/* 09D8 */ lw     $at, GOT_bss($gp)
/* 09DC */ sb     $zero, %lo(bss_0)($at)
.L9E0:
/* 09E0 */ lw     $ra, 0x74($sp)
.L9E4:
/* 09E4 */ ldc1   $f20, 0x18($sp)
/* 09E8 */ ldc1   $f22, 0x20($sp)
/* 09EC */ ldc1   $f24, 0x28($sp)
/* 09F0 */ ldc1   $f26, 0x30($sp)
/* 09F4 */ ldc1   $f28, 0x38($sp)
/* 09F8 */ ldc1   $f30, 0x40($sp)
/* 09FC */ lw     $s0, 0x4C($sp)
/* 0A00 */ lw     $s1, 0x50($sp)
/* 0A04 */ lw     $s2, 0x54($sp)
/* 0A08 */ lw     $s3, 0x58($sp)
/* 0A0C */ lw     $s4, 0x5C($sp)
/* 0A10 */ lw     $s5, 0x60($sp)
/* 0A14 */ lw     $s6, 0x64($sp)
/* 0A18 */ lw     $s7, 0x68($sp)
/* 0A1C */ lw     $fp, 0x70($sp)
/* 0A20 */ jr     $ra
/* 0A24 */ addiu  $sp, $sp, 0xE0

# export 2
glabel WaveAnimator_update
/* 0A28 */ lui    $gp, 0x0
/* 0A2C */ ori    $gp, $gp, 0x0
/* 0A30 */ nop
/* 0A34 */ lw     $t2, GOT_bss($gp)
/* 0A38 */ addiu  $t2, $t2, %lo(bss_0)
/* 0A3C */ lbu    $t6, 0x0($t2)
/* 0A40 */ bnez   $t6, .LB54
/* 0A44 */ nop
/* 0A48 */ lw     $v0, 0xB8($a0)
/* 0A4C */ or     $v1, $zero, $zero
/* 0A50 */ or     $a1, $zero, $zero
/* 0A54 */ lw     $a2, 0x20($v0)
/* 0A58 */ blezl  $a2, .LB50
/* 0A5C */ addiu  $t7, $zero, 0x1
/* 0A60 */ lw     $t4, GOT_bss($gp)
/* 0A64 */ lw     $t3, GOT_D_8008C950($gp)
/* 0A68 */ addiu  $t4, $t4, %lo(bss_8)
.LA6C:
/* 0A6C */ blez   $a2, .LB3C
/* 0A70 */ or     $a0, $zero, $zero
/* 0A74 */ lw     $t7, 0x0($t4)
/* 0A78 */ sll    $a3, $v1, 2
/* 0A7C */ addu   $t0, $t7, $a3
.LA80:
/* 0A80 */ lbu    $t9, 0x0($t3)
/* 0A84 */ lh     $t8, 0x0($t0)
/* 0A88 */ addiu  $v1, $v1, 0x1
/* 0A8C */ sra    $t5, $t9, 1
/* 0A90 */ addu   $t6, $t8, $t5
/* 0A94 */ sh     $t6, 0x0($t0)
/* 0A98 */ lw     $t7, 0x0($t4)
/* 0A9C */ lw     $t1, 0x1C($v0)
/* 0AA0 */ addu   $t0, $t7, $a3
/* 0AA4 */ lh     $a2, 0x0($t0)
/* 0AA8 */ slt    $at, $a2, $t1
/* 0AAC */ bnez   $at, .LAD4
/* 0AB0 */ subu   $t9, $a2, $t1
.LAB4:
/* 0AB4 */ sh     $t9, 0x0($t0)
/* 0AB8 */ lw     $t8, 0x0($t4)
/* 0ABC */ lw     $t1, 0x1C($v0)
/* 0AC0 */ addu   $t0, $t8, $a3
/* 0AC4 */ lh     $a2, 0x0($t0)
/* 0AC8 */ slt    $at, $a2, $t1
/* 0ACC */ beql   $at, $zero, .LAB4
/* 0AD0 */ subu   $t9, $a2, $t1
.LAD4:
/* 0AD4 */ lbu    $t6, 0x0($t3)
/* 0AD8 */ lh     $t5, 0x2($t0)
/* 0ADC */ sra    $t7, $t6, 1
/* 0AE0 */ addu   $t9, $t5, $t7
/* 0AE4 */ sh     $t9, 0x2($t0)
/* 0AE8 */ lw     $t8, 0x0($t4)
/* 0AEC */ lw     $t1, 0x1C($v0)
/* 0AF0 */ addu   $t0, $t8, $a3
/* 0AF4 */ lh     $a2, 0x2($t0)
/* 0AF8 */ slt    $at, $a2, $t1
/* 0AFC */ bnez   $at, .LB24
/* 0B00 */ subu   $t6, $a2, $t1
.LB04:
/* 0B04 */ sh     $t6, 0x2($t0)
/* 0B08 */ lw     $t5, 0x0($t4)
/* 0B0C */ lw     $t1, 0x1C($v0)
/* 0B10 */ addu   $t0, $t5, $a3
/* 0B14 */ lh     $a2, 0x2($t0)
/* 0B18 */ slt    $at, $a2, $t1
/* 0B1C */ beql   $at, $zero, .LB04
/* 0B20 */ subu   $t6, $a2, $t1
.LB24:
/* 0B24 */ lw     $a2, 0x20($v0)
/* 0B28 */ addiu  $a0, $a0, 0x1
/* 0B2C */ addiu  $a3, $a3, 0x4
/* 0B30 */ slt    $at, $a0, $a2
/* 0B34 */ bnez   $at, .LA80
/* 0B38 */ addiu  $t0, $t0, 0x4
.LB3C:
/* 0B3C */ addiu  $a1, $a1, 0x1
/* 0B40 */ slt    $at, $a1, $a2
/* 0B44 */ bnez   $at, .LA6C
/* 0B48 */ nop
/* 0B4C */ addiu  $t7, $zero, 0x1
.LB50:
/* 0B50 */ sb     $t7, 0x0($t2)
.LB54:
/* 0B54 */ jr     $ra
/* 0B58 */ nop

# export 3
glabel WaveAnimator_print
/* 0B5C */ lui    $gp, 0x0
/* 0B60 */ ori    $gp, $gp, 0x0
/* 0B64 */ nop
/* 0B68 */ addiu  $sp, $sp, -0x28
/* 0B6C */ sw     $ra, 0x24($sp)
/* 0B70 */ sw     $gp, 0x20($sp)
/* 0B74 */ lb     $t6, 0x3F($sp)
/* 0B78 */ lw     $t7, 0x38($sp)
/* 0B7C */ lui    $at, 0x3F80
/* 0B80 */ beql   $t6, $zero, .LBA4
/* 0B84 */ lw     $ra, 0x24($sp)
/* 0B88 */ lw     $t9, GOT_objDrawModel($gp)
/* 0B8C */ mtc1   $at, $f18
/* 0B90 */ sw     $t7, 0x10($sp)
/* 0B94 */ jalr   $t9
/* 0B98 */ swc1   $f18, 0x14($sp)
/* 0B9C */ lw     $gp, 0x20($sp)
/* 0BA0 */ lw     $ra, 0x24($sp)
.LBA4:
/* 0BA4 */ addiu  $sp, $sp, 0x28
/* 0BA8 */ jr     $ra
/* 0BAC */ nop

# export 4
glabel WaveAnimator_free
/* 0BB0 */ lui    $gp, 0x0
/* 0BB4 */ ori    $gp, $gp, 0x0
/* 0BB8 */ nop
/* 0BBC */ addiu  $sp, $sp, -0x20
/* 0BC0 */ lw     $v0, GOT_data($gp)
/* 0BC4 */ sw     $ra, 0x1C($sp)
/* 0BC8 */ sw     $gp, 0x18($sp)
/* 0BCC */ sw     $a0, 0x20($sp)
/* 0BD0 */ sw     $a1, 0x24($sp)
/* 0BD4 */ addiu  $v0, $v0, %lo(data_0)
/* 0BD8 */ lbu    $t6, 0x0($v0)
/* 0BDC */ addiu  $t7, $t6, -0x1
/* 0BE0 */ andi   $t8, $t7, 0xFF
/* 0BE4 */ bnez   $t8, .LC4C
/* 0BE8 */ sb     $t7, 0x0($v0)
/* 0BEC */ lw     $a0, GOT_bss($gp)
/* 0BF0 */ lw     $a0, %lo(bss_4)($a0)
/* 0BF4 */ beqz   $a0, .LC0C
/* 0BF8 */ nop
/* 0BFC */ lw     $t9, GOT_mmFree($gp)
/* 0C00 */ jalr   $t9
/* 0C04 */ nop
/* 0C08 */ lw     $gp, 0x18($sp)
.LC0C:
/* 0C0C */ lw     $a0, GOT_bss($gp)
/* 0C10 */ lw     $a0, %lo(bss_8)($a0)
/* 0C14 */ beqz   $a0, .LC2C
/* 0C18 */ nop
/* 0C1C */ lw     $t9, GOT_mmFree($gp)
/* 0C20 */ jalr   $t9
/* 0C24 */ nop
/* 0C28 */ lw     $gp, 0x18($sp)
.LC2C:
/* 0C2C */ lw     $a0, GOT_bss($gp)
/* 0C30 */ lw     $a0, %lo(bss_C)($a0)
/* 0C34 */ beqz   $a0, .LC4C
/* 0C38 */ nop
/* 0C3C */ lw     $t9, GOT_mmFree($gp)
/* 0C40 */ jalr   $t9
/* 0C44 */ nop
/* 0C48 */ lw     $gp, 0x18($sp)
.LC4C:
/* 0C4C */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 0C50 */ lw     $a0, 0x20($sp)
/* 0C54 */ addiu  $a1, $zero, 0x1D
/* 0C58 */ jalr   $t9
/* 0C5C */ nop
/* 0C60 */ lw     $gp, 0x18($sp)
/* 0C64 */ lw     $ra, 0x1C($sp)
/* 0C68 */ addiu  $sp, $sp, 0x20
/* 0C6C */ jr     $ra
/* 0C70 */ nop

# export 5
glabel WaveAnimator_getModelFlags
/* 0C74 */ sw     $a0, 0x0($sp)
/* 0C78 */ or     $v0, $zero, $zero
/* 0C7C */ jr     $ra
/* 0C80 */ nop

# export 6
glabel WaveAnimator_getStateSize
/* 0C84 */ sw     $a0, 0x0($sp)
/* 0C88 */ sw     $a1, 0x4($sp)
/* 0C8C */ addiu  $v0, $zero, 0x3C
/* 0C90 */ jr     $ra
/* 0C94 */ nop

# shared tables of wave height, colour by height and index for the grid
glabel WaveAnimator_buildTables
/* 0C98 */ lui    $gp, 0x0
/* 0C9C */ ori    $gp, $gp, 0x0
/* 0CA0 */ nop
/* 0CA4 */ addiu  $sp, $sp, -0x70
/* 0CA8 */ sw     $s2, 0x3C($sp)
/* 0CAC */ or     $s2, $a0, $zero
/* 0CB0 */ sw     $ra, 0x5C($sp)
/* 0CB4 */ sw     $fp, 0x58($sp)
/* 0CB8 */ sw     $gp, 0x54($sp)
/* 0CBC */ sw     $s7, 0x50($sp)
/* 0CC0 */ sw     $s6, 0x4C($sp)
/* 0CC4 */ sw     $s5, 0x48($sp)
/* 0CC8 */ sw     $s4, 0x44($sp)
/* 0CCC */ sw     $s3, 0x40($sp)
/* 0CD0 */ sw     $s1, 0x38($sp)
/* 0CD4 */ sw     $s0, 0x34($sp)
/* 0CD8 */ sdc1   $f26, 0x28($sp)
/* 0CDC */ sdc1   $f24, 0x20($sp)
/* 0CE0 */ sdc1   $f22, 0x18($sp)
/* 0CE4 */ sdc1   $f20, 0x10($sp)
/* 0CE8 */ lw     $s0, 0x1C($s2)
/* 0CEC */ lw     $t9, GOT_mmAlloc($gp)
/* 0CF0 */ lui    $a1, 0xFF
/* 0CF4 */ sll    $t6, $s0, 2
/* 0CF8 */ multu  $t6, $s0
/* 0CFC */ ori    $a1, $a1, 0xFFFF
/* 0D00 */ or     $a2, $zero, $zero
/* 0D04 */ mflo   $a0
/* 0D08 */ jalr   $t9
/* 0D0C */ nop
/* 0D10 */ lw     $gp, 0x54($sp)
/* 0D14 */ lui    $a1, 0xFF
/* 0D18 */ ori    $a1, $a1, 0xFFFF
/* 0D1C */ lw     $s6, GOT_bss($gp)
/* 0D20 */ or     $a2, $zero, $zero
/* 0D24 */ addiu  $s6, $s6, %lo(bss_4)
/* 0D28 */ sw     $v0, 0x0($s6)
/* 0D2C */ lw     $s0, 0x1C($s2)
/* 0D30 */ lw     $t9, GOT_mmAlloc($gp)
/* 0D34 */ sll    $t7, $s0, 2
/* 0D38 */ subu   $t7, $t7, $s0
/* 0D3C */ multu  $t7, $s0
/* 0D40 */ mflo   $a0
/* 0D44 */ jalr   $t9
/* 0D48 */ nop
/* 0D4C */ lw     $gp, 0x54($sp)
/* 0D50 */ lui    $at, 0x4780
/* 0D54 */ mtc1   $at, $f2
/* 0D58 */ lw     $s3, GOT_bss($gp)
/* 0D5C */ mtc1   $zero, $f26
/* 0D60 */ or     $s5, $zero, $zero
/* 0D64 */ addiu  $s3, $s3, %lo(bss_C)
/* 0D68 */ sw     $v0, 0x0($s3)
/* 0D6C */ lw     $t8, 0x8($s2)
/* 0D70 */ lw     $v1, 0x1C($s2)
/* 0D74 */ lw     $a1, 0x0($s2)
/* 0D78 */ mtc1   $t8, $f6
/* 0D7C */ mtc1   $v1, $f4
/* 0D80 */ or     $a3, $zero, $zero
/* 0D84 */ cvt.s.w $f8, $f6
/* 0D88 */ cvt.s.w $f0, $f4
/* 0D8C */ mul.s  $f10, $f8, $f2
/* 0D90 */ div.s  $f4, $f10, $f0
/* 0D94 */ trunc.w.s $f6, $f4
/* 0D98 */ mfc1   $t0, $f6
/* 0D9C */ nop
/* 0DA0 */ sw     $t0, 0x60($sp)
/* 0DA4 */ lw     $t1, 0xC($s2)
/* 0DA8 */ lw     $s4, 0x4($s2)
/* 0DAC */ swc1   $f26, 0x28($s2)
/* 0DB0 */ mtc1   $t1, $f8
/* 0DB4 */ swc1   $f26, 0x24($s2)
/* 0DB8 */ cvt.s.w $f10, $f8
/* 0DBC */ mul.s  $f4, $f10, $f2
/* 0DC0 */ div.s  $f6, $f4, $f0
/* 0DC4 */ trunc.w.s $f8, $f6
/* 0DC8 */ mfc1   $fp, $f8
/* 0DCC */ blezl  $v1, .LED8
/* 0DD0 */ lwc1   $f24, 0x24($s2)
.LDD4:
/* 0DD4 */ blez   $v1, .LEB8
/* 0DD8 */ or     $s1, $zero, $zero
/* 0DDC */ sll    $s7, $a1, 16
/* 0DE0 */ sra    $t3, $s7, 16
/* 0DE4 */ or     $s7, $t3, $zero
/* 0DE8 */ sll    $s0, $s5, 2
/* 0DEC */ sw     $a1, 0x64($sp)
/* 0DF0 */ sw     $a3, 0x6C($sp)
.LDF4:
/* 0DF4 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0DF8 */ sll    $a0, $s7, 16
/* 0DFC */ sra    $t4, $a0, 16
/* 0E00 */ jalr   $t9
/* 0E04 */ or     $a0, $t4, $zero
/* 0E08 */ lw     $gp, 0x54($sp)
/* 0E0C */ sll    $a0, $s4, 16
/* 0E10 */ sra    $t5, $a0, 16
/* 0E14 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0E18 */ or     $a0, $t5, $zero
/* 0E1C */ mov.s  $f20, $f0
/* 0E20 */ jalr   $t9
/* 0E24 */ nop
/* 0E28 */ lwc1   $f10, 0x14($s2)
/* 0E2C */ lwc1   $f6, 0x10($s2)
/* 0E30 */ lw     $t6, 0x0($s6)
/* 0E34 */ mul.s  $f4, $f0, $f10
/* 0E38 */ lw     $gp, 0x54($sp)
/* 0E3C */ addu   $t7, $t6, $s0
/* 0E40 */ mul.s  $f8, $f20, $f6
/* 0E44 */ addu   $s4, $s4, $fp
/* 0E48 */ add.s  $f10, $f4, $f8
/* 0E4C */ swc1   $f10, 0x0($t7)
/* 0E50 */ lw     $t8, 0x0($s6)
/* 0E54 */ lwc1   $f6, 0x24($s2)
/* 0E58 */ addu   $t9, $t8, $s0
/* 0E5C */ lwc1   $f2, 0x0($t9)
/* 0E60 */ c.lt.s $f2, $f6
/* 0E64 */ nop
/* 0E68 */ bc1fl  .LE84
/* 0E6C */ lwc1   $f4, 0x28($s2)
/* 0E70 */ swc1   $f2, 0x24($s2)
/* 0E74 */ lw     $t0, 0x0($s6)
/* 0E78 */ addu   $t1, $t0, $s0
/* 0E7C */ lwc1   $f2, 0x0($t1)
/* 0E80 */ lwc1   $f4, 0x28($s2)
.LE84:
/* 0E84 */ c.lt.s $f4, $f2
/* 0E88 */ nop
/* 0E8C */ bc1fl  .LE9C
/* 0E90 */ lw     $v1, 0x1C($s2)
/* 0E94 */ swc1   $f2, 0x28($s2)
/* 0E98 */ lw     $v1, 0x1C($s2)
.LE9C:
/* 0E9C */ addiu  $s1, $s1, 0x1
/* 0EA0 */ addiu  $s5, $s5, 0x1
/* 0EA4 */ slt    $at, $s1, $v1
/* 0EA8 */ bnez   $at, .LDF4
/* 0EAC */ addiu  $s0, $s0, 0x4
/* 0EB0 */ lw     $a3, 0x6C($sp)
/* 0EB4 */ lw     $a1, 0x64($sp)
.LEB8:
/* 0EB8 */ lw     $t2, 0x60($sp)
/* 0EBC */ addiu  $a3, $a3, 0x1
/* 0EC0 */ slt    $at, $a3, $v1
/* 0EC4 */ bnez   $at, .LDD4
/* 0EC8 */ addu   $a1, $a1, $t2
/* 0ECC */ or     $s5, $zero, $zero
/* 0ED0 */ or     $a3, $zero, $zero
/* 0ED4 */ lwc1   $f24, 0x24($s2)
.LED8:
/* 0ED8 */ lui    $at, 0x41A0
/* 0EDC */ blez   $v1, .L1174
/* 0EE0 */ neg.s  $f24, $f24
/* 0EE4 */ mtc1   $at, $f22
/* 0EE8 */ lui    $at, 0x436B
/* 0EEC */ mtc1   $at, $f20
/* 0EF0 */ lui    $at, 0x42B4
/* 0EF4 */ mtc1   $at, $f18
/* 0EF8 */ lui    $at, 0x4325
/* 0EFC */ mtc1   $at, $f16
/* 0F00 */ lui    $at, 0x433E
/* 0F04 */ mtc1   $at, $f14
/* 0F08 */ lui    $at, 0x4282
/* 0F0C */ mtc1   $at, $f12
/* 0F10 */ addiu  $a0, $zero, 0xFF
.LF14:
/* 0F14 */ blez   $v1, .L115C
/* 0F18 */ or     $s1, $zero, $zero
/* 0F1C */ sll    $v0, $s5, 2
/* 0F20 */ subu   $v0, $v0, $s5
/* 0F24 */ sll    $s0, $s5, 2
.LF28:
/* 0F28 */ lw     $t3, 0x0($s6)
/* 0F2C */ addiu  $s5, $s5, 0x1
/* 0F30 */ addu   $t4, $t3, $s0
/* 0F34 */ lwc1   $f2, 0x0($t4)
/* 0F38 */ c.lt.s $f2, $f26
/* 0F3C */ nop
/* 0F40 */ bc1fl  .L1124
/* 0F44 */ lw     $t6, 0x0($s3)
/* 0F48 */ lwc1   $f8, 0x24($s2)
/* 0F4C */ addiu  $t6, $zero, 0x1
/* 0F50 */ lui    $at, 0x4F00
/* 0F54 */ sub.s  $f10, $f2, $f8
/* 0F58 */ div.s  $f0, $f10, $f24
/* 0F5C */ mul.s  $f6, $f12, $f0
/* 0F60 */ add.s  $f4, $f6, $f14
/* 0F64 */ cfc1   $t5, $31
/* 0F68 */ ctc1   $t6, $31
/* 0F6C */ nop
/* 0F70 */ cvt.w.s $f8, $f4
/* 0F74 */ cfc1   $t6, $31
/* 0F78 */ nop
/* 0F7C */ andi   $t6, $t6, 0x78
/* 0F80 */ beql   $t6, $zero, .LFD0
/* 0F84 */ mfc1   $t6, $f8
/* 0F88 */ mtc1   $at, $f8
/* 0F8C */ addiu  $t6, $zero, 0x1
/* 0F90 */ sub.s  $f8, $f4, $f8
/* 0F94 */ ctc1   $t6, $31
/* 0F98 */ nop
/* 0F9C */ cvt.w.s $f8, $f8
/* 0FA0 */ cfc1   $t6, $31
/* 0FA4 */ nop
/* 0FA8 */ andi   $t6, $t6, 0x78
/* 0FAC */ bnez   $t6, .LFC4
/* 0FB0 */ nop
/* 0FB4 */ mfc1   $t6, $f8
/* 0FB8 */ lui    $at, 0x8000
/* 0FBC */ b      .LFDC
/* 0FC0 */ or     $t6, $t6, $at
.LFC4:
/* 0FC4 */ b      .LFDC
/* 0FC8 */ addiu  $t6, $zero, -0x1
/* 0FCC */ mfc1   $t6, $f8
.LFD0:
/* 0FD0 */ nop
/* 0FD4 */ bltz   $t6, .LFC4
/* 0FD8 */ nop
.LFDC:
/* 0FDC */ ctc1   $t5, $31
/* 0FE0 */ addiu  $t0, $zero, 0x1
/* 0FE4 */ lw     $t7, 0x0($s3)
/* 0FE8 */ mul.s  $f10, $f16, $f0
/* 0FEC */ lui    $at, 0x4F00
/* 0FF0 */ addu   $t8, $t7, $v0
/* 0FF4 */ sb     $t6, 0x0($t8)
/* 0FF8 */ add.s  $f6, $f10, $f18
/* 0FFC */ cfc1   $t9, $31
/* 1000 */ ctc1   $t0, $31
/* 1004 */ nop
/* 1008 */ cvt.w.s $f4, $f6
/* 100C */ cfc1   $t0, $31
/* 1010 */ nop
/* 1014 */ andi   $t0, $t0, 0x78
/* 1018 */ beql   $t0, $zero, .L1068
/* 101C */ mfc1   $t0, $f4
/* 1020 */ mtc1   $at, $f4
/* 1024 */ addiu  $t0, $zero, 0x1
/* 1028 */ sub.s  $f4, $f6, $f4
/* 102C */ ctc1   $t0, $31
/* 1030 */ nop
/* 1034 */ cvt.w.s $f4, $f4
/* 1038 */ cfc1   $t0, $31
/* 103C */ nop
/* 1040 */ andi   $t0, $t0, 0x78
/* 1044 */ bnez   $t0, .L105C
/* 1048 */ nop
/* 104C */ mfc1   $t0, $f4
/* 1050 */ lui    $at, 0x8000
/* 1054 */ b      .L1074
/* 1058 */ or     $t0, $t0, $at
.L105C:
/* 105C */ b      .L1074
/* 1060 */ addiu  $t0, $zero, -0x1
/* 1064 */ mfc1   $t0, $f4
.L1068:
/* 1068 */ nop
/* 106C */ bltz   $t0, .L105C
/* 1070 */ nop
.L1074:
/* 1074 */ ctc1   $t9, $31
/* 1078 */ addiu  $t4, $zero, 0x1
/* 107C */ lw     $t1, 0x0($s3)
/* 1080 */ mul.s  $f8, $f20, $f0
/* 1084 */ lui    $at, 0x4F00
/* 1088 */ addu   $t2, $t1, $v0
/* 108C */ sb     $t0, 0x1($t2)
/* 1090 */ add.s  $f10, $f8, $f22
/* 1094 */ cfc1   $t3, $31
/* 1098 */ ctc1   $t4, $31
/* 109C */ nop
/* 10A0 */ cvt.w.s $f6, $f10
/* 10A4 */ cfc1   $t4, $31
/* 10A8 */ nop
/* 10AC */ andi   $t4, $t4, 0x78
/* 10B0 */ beql   $t4, $zero, .L1100
/* 10B4 */ mfc1   $t4, $f6
/* 10B8 */ mtc1   $at, $f6
/* 10BC */ addiu  $t4, $zero, 0x1
/* 10C0 */ sub.s  $f6, $f10, $f6
/* 10C4 */ ctc1   $t4, $31
/* 10C8 */ nop
/* 10CC */ cvt.w.s $f6, $f6
/* 10D0 */ cfc1   $t4, $31
/* 10D4 */ nop
/* 10D8 */ andi   $t4, $t4, 0x78
/* 10DC */ bnez   $t4, .L10F4
/* 10E0 */ nop
/* 10E4 */ mfc1   $t4, $f6
/* 10E8 */ lui    $at, 0x8000
/* 10EC */ b      .L110C
/* 10F0 */ or     $t4, $t4, $at
.L10F4:
/* 10F4 */ b      .L110C
/* 10F8 */ addiu  $t4, $zero, -0x1
/* 10FC */ mfc1   $t4, $f6
.L1100:
/* 1100 */ nop
/* 1104 */ bltz   $t4, .L10F4
/* 1108 */ nop
.L110C:
/* 110C */ lw     $t5, 0x0($s3)
/* 1110 */ ctc1   $t3, $31
/* 1114 */ addu   $t7, $t5, $v0
/* 1118 */ b      .L1144
/* 111C */ sb     $t4, 0x2($t7)
/* 1120 */ lw     $t6, 0x0($s3)
.L1124:
/* 1124 */ addu   $t8, $t6, $v0
/* 1128 */ sb     $a0, 0x0($t8)
/* 112C */ lw     $t9, 0x0($s3)
/* 1130 */ addu   $t1, $t9, $v0
/* 1134 */ sb     $a0, 0x1($t1)
/* 1138 */ lw     $t0, 0x0($s3)
/* 113C */ addu   $t2, $t0, $v0
/* 1140 */ sb     $a0, 0x2($t2)
.L1144:
/* 1144 */ lw     $v1, 0x1C($s2)
/* 1148 */ addiu  $s1, $s1, 0x1
/* 114C */ addiu  $s0, $s0, 0x4
/* 1150 */ slt    $at, $s1, $v1
/* 1154 */ bnez   $at, .LF28
/* 1158 */ addiu  $v0, $v0, 0x3
.L115C:
/* 115C */ addiu  $a3, $a3, 0x1
/* 1160 */ slt    $at, $a3, $v1
/* 1164 */ bnez   $at, .LF14
/* 1168 */ nop
/* 116C */ or     $s5, $zero, $zero
/* 1170 */ or     $a3, $zero, $zero
.L1174:
/* 1174 */ lw     $v0, 0x20($s2)
/* 1178 */ lw     $t9, GOT_mmAlloc($gp)
/* 117C */ lui    $a1, 0xFF
/* 1180 */ sll    $t3, $v0, 2
/* 1184 */ multu  $t3, $v0
/* 1188 */ ori    $a1, $a1, 0xFFFF
/* 118C */ sw     $a3, 0x6C($sp)
/* 1190 */ or     $a2, $zero, $zero
/* 1194 */ mflo   $a0
/* 1198 */ jalr   $t9
/* 119C */ nop
/* 11A0 */ lw     $gp, 0x54($sp)
/* 11A4 */ lw     $a0, GOT_bss($gp)
/* 11A8 */ addiu  $a0, $a0, %lo(bss_8)
/* 11AC */ sw     $v0, 0x0($a0)
/* 11B0 */ lw     $v1, 0x20($s2)
/* 11B4 */ blezl  $v1, .L122C
/* 11B8 */ lw     $ra, 0x5C($sp)
.L11BC:
/* 11BC */ blez   $v1, .L1214
/* 11C0 */ or     $s1, $zero, $zero
/* 11C4 */ lw     $a1, 0x6C($sp)
/* 11C8 */ sll    $s0, $s5, 2
/* 11CC */ or     $v0, $zero, $zero
/* 11D0 */ sll    $t5, $a1, 2
/* 11D4 */ addu   $t5, $t5, $a1
/* 11D8 */ sll    $a1, $t5, 1
/* 11DC */ lw     $t4, 0x0($a0)
.L11E0:
/* 11E0 */ addiu  $s1, $s1, 0x1
/* 11E4 */ addiu  $s5, $s5, 0x1
/* 11E8 */ addu   $t7, $t4, $s0
/* 11EC */ sh     $a1, 0x0($t7)
/* 11F0 */ lw     $t6, 0x0($a0)
/* 11F4 */ addu   $t8, $t6, $s0
/* 11F8 */ sh     $v0, 0x2($t8)
/* 11FC */ lw     $v1, 0x20($s2)
/* 1200 */ addiu  $v0, $v0, 0xA
/* 1204 */ addiu  $s0, $s0, 0x4
/* 1208 */ slt    $at, $s1, $v1
/* 120C */ bnel   $at, $zero, .L11E0
/* 1210 */ lw     $t4, 0x0($a0)
.L1214:
/* 1214 */ lw     $t9, 0x6C($sp)
/* 1218 */ addiu  $t1, $t9, 0x1
/* 121C */ slt    $at, $t1, $v1
/* 1220 */ bnez   $at, .L11BC
/* 1224 */ sw     $t1, 0x6C($sp)
/* 1228 */ lw     $ra, 0x5C($sp)
.L122C:
/* 122C */ ldc1   $f20, 0x10($sp)
/* 1230 */ ldc1   $f22, 0x18($sp)
/* 1234 */ ldc1   $f24, 0x20($sp)
/* 1238 */ ldc1   $f26, 0x28($sp)
/* 123C */ lw     $s0, 0x34($sp)
/* 1240 */ lw     $s1, 0x38($sp)
/* 1244 */ lw     $s2, 0x3C($sp)
/* 1248 */ lw     $s3, 0x40($sp)
/* 124C */ lw     $s4, 0x44($sp)
/* 1250 */ lw     $s5, 0x48($sp)
/* 1254 */ lw     $s6, 0x4C($sp)
/* 1258 */ lw     $s7, 0x50($sp)
/* 125C */ lw     $fp, 0x58($sp)
/* 1260 */ jr     $ra
/* 1264 */ addiu  $sp, $sp, 0x70

# the waves sink slowly to a given part of their height
# export 7
glabel WaveAnimator_calmTo
/* 1268 */ mtc1   $a1, $f12
/* 126C */ nop
/* 1270 */ lw     $v0, 0xB8($a0)
/* 1274 */ lbu    $t6, 0x34($v0)
/* 1278 */ swc1   $f12, 0x30($v0)
/* 127C */ ori    $t7, $t6, 0x1
/* 1280 */ sb     $t7, 0x34($v0)
/* 1284 */ jr     $ra
/* 1288 */ nop

# flag 2: the second texture fades in as the waves sink
# export 8
glabel WaveAnimator_fadeTexture
/* 128C */ sw     $a1, 0x4($sp)
/* 1290 */ lw     $v0, 0xB8($a0)
/* 1294 */ lbu    $t6, 0x34($v0)
/* 1298 */ ori    $t7, $t6, 0x2
/* 129C */ sb     $t7, 0x34($v0)
/* 12A0 */ jr     $ra
/* 12A4 */ nop

# flag 4: the colour changes as the waves sink; the three values given are never read
# export 9
glabel WaveAnimator_fadeColour
/* 12A8 */ lw     $v0, 0xB8($a0)
/* 12AC */ lbu    $t6, 0x34($v0)
/* 12B0 */ sb     $a1, 0x36($v0)
/* 12B4 */ sb     $a2, 0x37($v0)
/* 12B8 */ ori    $t7, $t6, 0x4
/* 12BC */ sb     $t7, 0x34($v0)
/* 12C0 */ sb     $a3, 0x38($v0)
/* 12C4 */ jr     $ra
/* 12C8 */ nop
/* 12CC */ nop

dll_rodata
ro_0:
    .word 0x3BA3D70A  # 0.005f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x4
bss_4: .space 0x4
bss_8: .space 0x4
bss_C: .space 0x4
