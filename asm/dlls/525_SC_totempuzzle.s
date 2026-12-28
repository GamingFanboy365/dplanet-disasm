# DLL 525 (id 0x813C): SC_totempuzzle (objects: SC_totempuzzle)
# text 0x880, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   SC_totempuzzle_ctor
dll_dtor   SC_totempuzzle_dtor
dll_export SC_totempuzzle_setup  # 0
dll_export SC_totempuzzle_control  # 1
dll_export SC_totempuzzle_update  # 2
dll_export SC_totempuzzle_print  # 3
dll_export SC_totempuzzle_free  # 4
dll_export SC_totempuzzle_getModelFlags  # 5
dll_export SC_totempuzzle_getStateSize  # 6
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import bitTableGet, 0x14
got_import gDLL_animseq, 0x18
got_import objGetPlayer, 0x1C
got_import bitTableSet, 0x20
got_import D_8008C958, 0x24
got_import objGetHit, 0x28
got_import gDLL_amsfx, 0x2C
got_import objDrawModel, 0x30
got_import objGetList, 0x34
dll_gp_relocs
    .word SC_totempuzzle_setup
    .word SC_totempuzzle_control
    .word SC_totempuzzle_print
    .word SC_totempuzzle_free
    .word SC_totempuzzle_isSolved
    .word SC_totempuzzle_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel SC_totempuzzle_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SC_totempuzzle_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SC_totempuzzle_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ lbu    $t6, 0x1B($a1)
/* 0040 */ addiu  $t7, $zero, -0x7FFF
/* 0044 */ lw     $a3, 0xB8($a2)
/* 0048 */ sb     $t6, 0xAD($a2)
/* 004C */ lb     $v0, 0xAD($a2)
/* 0050 */ andi   $t8, $t7, 0xFFFF
/* 0054 */ addiu  $a0, $zero, 0x7
/* 0058 */ bltz   $v0, .L68
/* 005C */ slti   $at, $v0, 0x6
/* 0060 */ bnel   $at, $zero, .L70
/* 0064 */ sh     $t7, 0x0($a2)
.L68:
/* 0068 */ sb     $zero, 0xAD($a2)
/* 006C */ sh     $t7, 0x0($a2)
.L70:
/* 0070 */ bgez   $t8, .L80
/* 0074 */ sra    $t9, $t8, 13
/* 0078 */ addiu  $at, $t8, 0x1FFF
/* 007C */ sra    $t9, $at, 13
.L80:
/* 0080 */ sh     $t9, 0x8($a3)
/* 0084 */ lw     $t9, GOT_mathRnd($gp)
/* 0088 */ sw     $a3, 0x24($sp)
/* 008C */ sw     $a2, 0x28($sp)
/* 0090 */ jalr   $t9
/* 0094 */ addiu  $a1, $zero, 0xA
/* 0098 */ sll    $v1, $v0, 2
/* 009C */ addu   $v1, $v1, $v0
/* 00A0 */ sll    $v1, $v1, 1
/* 00A4 */ sll    $t0, $v1, 16
/* 00A8 */ sra    $t1, $t0, 16
/* 00AC */ mtc1   $t1, $f4
/* 00B0 */ lw     $a3, 0x24($sp)
/* 00B4 */ lw     $gp, 0x18($sp)
/* 00B8 */ cvt.s.w $f6, $f4
/* 00BC */ sh     $v1, 0x0($a3)
/* 00C0 */ or     $a0, $zero, $zero
/* 00C4 */ addiu  $a1, $zero, 0x1
/* 00C8 */ swc1   $f6, 0x4($a3)
/* 00CC */ lw     $t9, GOT_mathRnd($gp)
/* 00D0 */ jalr   $t9
/* 00D4 */ nop
/* 00D8 */ lw     $gp, 0x18($sp)
/* 00DC */ lw     $a2, 0x28($sp)
/* 00E0 */ beqz   $v0, .LF0
/* 00E4 */ lw     $a3, 0x24($sp)
/* 00E8 */ addiu  $t2, $zero, 0x1
/* 00EC */ sh     $t2, 0xA($a3)
.LF0:
/* 00F0 */ lw     $t3, GOT_text($gp)
/* 00F4 */ lhu    $t4, 0xB0($a2)
/* 00F8 */ addiu  $t3, $t3, %lo(SC_totempuzzle_seqCallback)
/* 00FC */ ori    $t5, $t4, 0x6000
/* 0100 */ sw     $t3, 0xBC($a2)
/* 0104 */ sh     $t5, 0xB0($a2)
/* 0108 */ lw     $ra, 0x1C($sp)
/* 010C */ jr     $ra
/* 0110 */ addiu  $sp, $sp, 0x28

# export 1
glabel SC_totempuzzle_control
/* 0114 */ lui    $gp, 0x0
/* 0118 */ ori    $gp, $gp, 0x0
/* 011C */ nop
/* 0120 */ addiu  $sp, $sp, -0x50
/* 0124 */ sw     $ra, 0x2C($sp)
/* 0128 */ sw     $gp, 0x28($sp)
/* 012C */ sw     $s0, 0x24($sp)
/* 0130 */ sw     $a0, 0x50($sp)
/* 0134 */ lw     $t6, 0x50($sp)
/* 0138 */ addiu  $at, $zero, 0x5
/* 013C */ lb     $t7, 0xAD($t6)
/* 0140 */ lw     $s0, 0xB8($t6)
/* 0144 */ bne    $t7, $at, .L1FC
/* 0148 */ nop
/* 014C */ lw     $t9, GOT_bitTableGet($gp)
/* 0150 */ addiu  $a0, $zero, 0x639
/* 0154 */ jalr   $t9
/* 0158 */ nop
/* 015C */ bnez   $v0, .L190
/* 0160 */ lw     $gp, 0x28($sp)
/* 0164 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 0168 */ or     $a0, $zero, $zero
/* 016C */ lw     $a1, 0x50($sp)
/* 0170 */ lw     $t8, 0x0($t8)
/* 0174 */ addiu  $a2, $zero, -0x1
/* 0178 */ lw     $t9, 0x0($t8)
/* 017C */ lw     $t9, 0x48($t9)  # gDLL_animseq[17]
/* 0180 */ jalr   $t9
/* 0184 */ nop
/* 0188 */ b      .L584
/* 018C */ lw     $gp, 0x28($sp)
.L190:
/* 0190 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0194 */ jalr   $t9
/* 0198 */ nop
/* 019C */ sw     $v0, 0x40($sp)
/* 01A0 */ lw     $t0, 0x68($v0)
/* 01A4 */ lw     $gp, 0x28($sp)
/* 01A8 */ or     $a0, $v0, $zero
/* 01AC */ lw     $t1, 0x0($t0)
/* 01B0 */ lw     $t9, 0x20($t1)
/* 01B4 */ jalr   $t9
/* 01B8 */ nop
/* 01BC */ beqz   $v0, .L1E0
/* 01C0 */ lw     $gp, 0x28($sp)
/* 01C4 */ lw     $t9, GOT_bitTableSet($gp)
/* 01C8 */ addiu  $a0, $zero, 0x63B
/* 01CC */ addiu  $a1, $zero, 0x1
/* 01D0 */ jalr   $t9
/* 01D4 */ nop
/* 01D8 */ b      .L584
/* 01DC */ lw     $gp, 0x28($sp)
.L1E0:
/* 01E0 */ lw     $t9, GOT_bitTableSet($gp)
/* 01E4 */ addiu  $a0, $zero, 0x63B
/* 01E8 */ or     $a1, $zero, $zero
/* 01EC */ jalr   $t9
/* 01F0 */ nop
/* 01F4 */ b      .L584
/* 01F8 */ lw     $gp, 0x28($sp)
.L1FC:
/* 01FC */ lw     $t9, GOT_bitTableGet($gp)
/* 0200 */ addiu  $a0, $zero, 0x639
/* 0204 */ jalr   $t9
/* 0208 */ nop
/* 020C */ bnez   $v0, .L584
/* 0210 */ lw     $gp, 0x28($sp)
/* 0214 */ lw     $at, GOT_D_8008C958($gp)
/* 0218 */ lwc1   $f4, 0x4($s0)
/* 021C */ addiu  $a1, $sp, 0x40
/* 0220 */ lwc1   $f6, 0x0($at)
/* 0224 */ addiu  $a2, $sp, 0x48
/* 0228 */ addiu  $a3, $sp, 0x44
/* 022C */ sub.s  $f8, $f4, $f6
/* 0230 */ swc1   $f8, 0x4($s0)
/* 0234 */ lw     $t9, GOT_objGetHit($gp)
/* 0238 */ lw     $a0, 0x50($sp)
/* 023C */ jalr   $t9
/* 0240 */ nop
/* 0244 */ beqz   $v0, .L2D4
/* 0248 */ lw     $gp, 0x28($sp)
/* 024C */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0250 */ sw     $zero, 0x10($sp)
/* 0254 */ sw     $zero, 0x14($sp)
/* 0258 */ lw     $t2, 0x0($t2)
/* 025C */ sw     $zero, 0x18($sp)
/* 0260 */ lw     $a0, 0x50($sp)
/* 0264 */ lw     $t3, 0x0($t2)
/* 0268 */ addiu  $a1, $zero, 0x797
/* 026C */ addiu  $a2, $zero, 0x7F
/* 0270 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0274 */ or     $a3, $zero, $zero
/* 0278 */ jalr   $t9
/* 027C */ nop
/* 0280 */ lh     $t4, 0xA($s0)
/* 0284 */ lw     $gp, 0x28($sp)
/* 0288 */ xori   $t5, $t4, 0x2
/* 028C */ sh     $t5, 0xA($s0)
/* 0290 */ lh     $t6, 0xA($s0)
/* 0294 */ andi   $t7, $t6, 0x2
/* 0298 */ beql   $t7, $zero, .L2D8
/* 029C */ lh     $v0, 0xA($s0)
/* 02A0 */ lw     $t9, GOT_text($gp)
/* 02A4 */ lw     $a0, 0x50($sp)
/* 02A8 */ or     $a1, $s0, $zero
/* 02AC */ addiu  $t9, $t9, %lo(SC_totempuzzle_isSolved)
/* 02B0 */ jalr   $t9
/* 02B4 */ nop
/* 02B8 */ lw     $gp, 0x28($sp)
/* 02BC */ addiu  $a0, $zero, 0x639
/* 02C0 */ or     $a1, $v0, $zero
/* 02C4 */ lw     $t9, GOT_bitTableSet($gp)
/* 02C8 */ jalr   $t9
/* 02CC */ nop
/* 02D0 */ lw     $gp, 0x28($sp)
.L2D4:
/* 02D4 */ lh     $v0, 0xA($s0)
.L2D8:
/* 02D8 */ andi   $t8, $v0, 0x2
/* 02DC */ bnez   $t8, .L584
/* 02E0 */ andi   $t0, $v0, 0x1
/* 02E4 */ beql   $t0, $zero, .L43C
/* 02E8 */ lwc1   $f8, 0x4($s0)
/* 02EC */ lwc1   $f10, 0x4($s0)
/* 02F0 */ mtc1   $zero, $f16
/* 02F4 */ nop
/* 02F8 */ c.lt.s $f10, $f16
/* 02FC */ nop
/* 0300 */ bc1fl  .L3E8
/* 0304 */ lw     $t8, 0x50($sp)
/* 0308 */ lh     $t1, 0x0($s0)
/* 030C */ lh     $t2, 0x8($s0)
/* 0310 */ mtc1   $t1, $f18
/* 0314 */ addiu  $t3, $t2, 0x1
/* 0318 */ sh     $t3, 0x8($s0)
/* 031C */ cvt.s.w $f4, $f18
/* 0320 */ lh     $t9, 0x8($s0)
/* 0324 */ slti   $at, $t9, 0x8
/* 0328 */ bnez   $at, .L334
/* 032C */ swc1   $f4, 0x4($s0)
/* 0330 */ sh     $zero, 0x8($s0)
.L334:
/* 0334 */ lw     $t9, GOT_mathRnd($gp)
/* 0338 */ addiu  $a0, $zero, 0x40
/* 033C */ addiu  $a1, $zero, 0x7F
/* 0340 */ jalr   $t9
/* 0344 */ nop
/* 0348 */ lw     $gp, 0x28($sp)
/* 034C */ sw     $zero, 0x10($sp)
/* 0350 */ sw     $zero, 0x14($sp)
/* 0354 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0358 */ sw     $zero, 0x18($sp)
/* 035C */ lw     $a0, 0x50($sp)
/* 0360 */ lw     $t4, 0x0($t4)
/* 0364 */ addiu  $a1, $zero, 0x796
/* 0368 */ andi   $a2, $v0, 0xFF
/* 036C */ lw     $t5, 0x0($t4)
/* 0370 */ or     $a3, $zero, $zero
/* 0374 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 0378 */ jalr   $t9
/* 037C */ nop
/* 0380 */ lw     $gp, 0x28($sp)
/* 0384 */ sw     $v0, 0xC($s0)
/* 0388 */ addiu  $a0, $zero, -0x32
/* 038C */ lw     $t9, GOT_mathRnd($gp)
/* 0390 */ addiu  $a1, $zero, 0x32
/* 0394 */ jalr   $t9
/* 0398 */ nop
/* 039C */ mtc1   $v0, $f6
/* 03A0 */ lui    $at, 0x42C8
/* 03A4 */ mtc1   $at, $f10
/* 03A8 */ cvt.s.w $f8, $f6
/* 03AC */ lw     $gp, 0x28($sp)
/* 03B0 */ lui    $at, 0x3F80
/* 03B4 */ mtc1   $at, $f18
/* 03B8 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 03BC */ lw     $a0, 0xC($s0)
/* 03C0 */ div.s  $f16, $f8, $f10
/* 03C4 */ lw     $t6, 0x0($t6)
/* 03C8 */ lw     $t7, 0x0($t6)
/* 03CC */ lw     $t9, 0x18($t7)  # gDLL_amsfx[5]
/* 03D0 */ add.s  $f4, $f16, $f18
/* 03D4 */ mfc1   $a1, $f4
/* 03D8 */ jalr   $t9
/* 03DC */ nop
/* 03E0 */ lw     $gp, 0x28($sp)
/* 03E4 */ lw     $t8, 0x50($sp)
.L3E8:
/* 03E8 */ lh     $t0, 0x8($s0)
/* 03EC */ lh     $v0, 0x0($t8)
/* 03F0 */ andi   $t1, $v0, 0xFFFF
/* 03F4 */ bgez   $t1, .L404
/* 03F8 */ sra    $t2, $t1, 13
/* 03FC */ addiu  $at, $t1, 0x1FFF
/* 0400 */ sra    $t2, $at, 13
.L404:
/* 0404 */ beq    $t0, $t2, .L584
/* 0408 */ lui    $at, 0x4400
/* 040C */ mtc1   $at, $f6
/* 0410 */ lw     $at, GOT_D_8008C958($gp)
/* 0414 */ mtc1   $v0, $f16
/* 0418 */ lwc1   $f8, 0x0($at)
/* 041C */ cvt.s.w $f18, $f16
/* 0420 */ mul.s  $f10, $f6, $f8
/* 0424 */ add.s  $f4, $f18, $f10
/* 0428 */ trunc.w.s $f6, $f4
/* 042C */ mfc1   $t4, $f6
/* 0430 */ b      .L584
/* 0434 */ sh     $t4, 0x0($t8)
/* 0438 */ lwc1   $f8, 0x4($s0)
.L43C:
/* 043C */ mtc1   $zero, $f16
/* 0440 */ nop
/* 0444 */ c.lt.s $f8, $f16
/* 0448 */ nop
/* 044C */ bc1fl  .L534
/* 0450 */ lw     $t8, 0x50($sp)
/* 0454 */ lh     $t5, 0x0($s0)
/* 0458 */ lh     $t6, 0x8($s0)
/* 045C */ addiu  $t1, $zero, 0x7
/* 0460 */ mtc1   $t5, $f18
/* 0464 */ addiu  $t7, $t6, -0x1
/* 0468 */ sh     $t7, 0x8($s0)
/* 046C */ cvt.s.w $f10, $f18
/* 0470 */ lh     $t9, 0x8($s0)
/* 0474 */ bgez   $t9, .L480
/* 0478 */ swc1   $f10, 0x4($s0)
/* 047C */ sh     $t1, 0x8($s0)
.L480:
/* 0480 */ lw     $t9, GOT_mathRnd($gp)
/* 0484 */ addiu  $a0, $zero, 0x40
/* 0488 */ addiu  $a1, $zero, 0x7F
/* 048C */ jalr   $t9
/* 0490 */ nop
/* 0494 */ lw     $gp, 0x28($sp)
/* 0498 */ sw     $zero, 0x10($sp)
/* 049C */ sw     $zero, 0x14($sp)
/* 04A0 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 04A4 */ sw     $zero, 0x18($sp)
/* 04A8 */ lw     $a0, 0x50($sp)
/* 04AC */ lw     $t0, 0x0($t0)
/* 04B0 */ addiu  $a1, $zero, 0x796
/* 04B4 */ andi   $a2, $v0, 0xFF
/* 04B8 */ lw     $t2, 0x0($t0)
/* 04BC */ or     $a3, $zero, $zero
/* 04C0 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 04C4 */ jalr   $t9
/* 04C8 */ nop
/* 04CC */ lw     $gp, 0x28($sp)
/* 04D0 */ sw     $v0, 0xC($s0)
/* 04D4 */ addiu  $a0, $zero, -0x32
/* 04D8 */ lw     $t9, GOT_mathRnd($gp)
/* 04DC */ addiu  $a1, $zero, 0x32
/* 04E0 */ jalr   $t9
/* 04E4 */ nop
/* 04E8 */ mtc1   $v0, $f4
/* 04EC */ lui    $at, 0x42C8
/* 04F0 */ mtc1   $at, $f8
/* 04F4 */ cvt.s.w $f6, $f4
/* 04F8 */ lw     $gp, 0x28($sp)
/* 04FC */ lui    $at, 0x3F80
/* 0500 */ mtc1   $at, $f18
/* 0504 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0508 */ lw     $a0, 0xC($s0)
/* 050C */ div.s  $f16, $f6, $f8
/* 0510 */ lw     $t3, 0x0($t3)
/* 0514 */ lw     $t4, 0x0($t3)
/* 0518 */ lw     $t9, 0x18($t4)  # gDLL_amsfx[5]
/* 051C */ add.s  $f10, $f16, $f18
/* 0520 */ mfc1   $a1, $f10
/* 0524 */ jalr   $t9
/* 0528 */ nop
/* 052C */ lw     $gp, 0x28($sp)
/* 0530 */ lw     $t8, 0x50($sp)
.L534:
/* 0534 */ lh     $t5, 0x8($s0)
/* 0538 */ lh     $v0, 0x0($t8)
/* 053C */ andi   $t6, $v0, 0xFFFF
/* 0540 */ bgez   $t6, .L550
/* 0544 */ sra    $t7, $t6, 13
/* 0548 */ addiu  $at, $t6, 0x1FFF
/* 054C */ sra    $t7, $at, 13
.L550:
/* 0550 */ beq    $t5, $t7, .L584
/* 0554 */ lui    $at, 0x4400
/* 0558 */ mtc1   $at, $f4
/* 055C */ lw     $at, GOT_D_8008C958($gp)
/* 0560 */ mtc1   $v0, $f16
/* 0564 */ lwc1   $f6, 0x0($at)
/* 0568 */ cvt.s.w $f18, $f16
/* 056C */ mul.s  $f8, $f4, $f6
/* 0570 */ sub.s  $f10, $f18, $f8
/* 0574 */ trunc.w.s $f4, $f10
/* 0578 */ mfc1   $t0, $f4
/* 057C */ nop
/* 0580 */ sh     $t0, 0x0($t8)
.L584:
/* 0584 */ lw     $ra, 0x2C($sp)
/* 0588 */ lw     $s0, 0x24($sp)
/* 058C */ addiu  $sp, $sp, 0x50
/* 0590 */ jr     $ra
/* 0594 */ nop

# export 2
glabel SC_totempuzzle_update
/* 0598 */ sw     $a0, 0x0($sp)
/* 059C */ jr     $ra
/* 05A0 */ nop

# export 3
glabel SC_totempuzzle_print
/* 05A4 */ lui    $gp, 0x0
/* 05A8 */ ori    $gp, $gp, 0x0
/* 05AC */ nop
/* 05B0 */ addiu  $sp, $sp, -0x28
/* 05B4 */ sw     $ra, 0x24($sp)
/* 05B8 */ sw     $gp, 0x20($sp)
/* 05BC */ lb     $t6, 0x3F($sp)
/* 05C0 */ lw     $t7, 0x38($sp)
/* 05C4 */ lui    $at, 0x3F80
/* 05C8 */ beql   $t6, $zero, .L5EC
/* 05CC */ lw     $ra, 0x24($sp)
/* 05D0 */ lw     $t9, GOT_objDrawModel($gp)
/* 05D4 */ mtc1   $at, $f18
/* 05D8 */ sw     $t7, 0x10($sp)
/* 05DC */ jalr   $t9
/* 05E0 */ swc1   $f18, 0x14($sp)
/* 05E4 */ lw     $gp, 0x20($sp)
/* 05E8 */ lw     $ra, 0x24($sp)
.L5EC:
/* 05EC */ addiu  $sp, $sp, 0x28
/* 05F0 */ jr     $ra
/* 05F4 */ nop

# export 4
glabel SC_totempuzzle_free
/* 05F8 */ lui    $gp, 0x0
/* 05FC */ ori    $gp, $gp, 0x0
/* 0600 */ nop
/* 0604 */ addiu  $sp, $sp, -0x28
/* 0608 */ sw     $ra, 0x1C($sp)
/* 060C */ sw     $gp, 0x18($sp)
/* 0610 */ sw     $a1, 0x2C($sp)
/* 0614 */ lw     $v0, 0xB8($a0)
/* 0618 */ lw     $a1, 0xC($v0)
/* 061C */ beql   $a1, $zero, .L654
/* 0620 */ lw     $ra, 0x1C($sp)
/* 0624 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0628 */ sw     $v0, 0x24($sp)
/* 062C */ or     $a0, $a1, $zero
/* 0630 */ lw     $t6, 0x0($t6)
/* 0634 */ lw     $t7, 0x0($t6)
/* 0638 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 063C */ jalr   $t9
/* 0640 */ nop
/* 0644 */ lw     $v0, 0x24($sp)
/* 0648 */ lw     $gp, 0x18($sp)
/* 064C */ sw     $zero, 0xC($v0)
/* 0650 */ lw     $ra, 0x1C($sp)
.L654:
/* 0654 */ addiu  $sp, $sp, 0x28
/* 0658 */ jr     $ra
/* 065C */ nop

# export 5
glabel SC_totempuzzle_getModelFlags
/* 0660 */ sw     $a0, 0x0($sp)
/* 0664 */ or     $v0, $zero, $zero
/* 0668 */ jr     $ra
/* 066C */ nop

# export 6
glabel SC_totempuzzle_getStateSize
/* 0670 */ sw     $a0, 0x0($sp)
/* 0674 */ sw     $a1, 0x4($sp)
/* 0678 */ addiu  $v0, $zero, 0x10
/* 067C */ jr     $ra
/* 0680 */ nop

# Counts the pieces that are set right; true at five.
glabel SC_totempuzzle_isSolved
/* 0684 */ lui    $gp, 0x0
/* 0688 */ ori    $gp, $gp, 0x0
/* 068C */ nop
/* 0690 */ addiu  $sp, $sp, -0x68
/* 0694 */ sw     $s0, 0x24($sp)
/* 0698 */ or     $s0, $a0, $zero
/* 069C */ sw     $ra, 0x44($sp)
/* 06A0 */ sw     $gp, 0x40($sp)
/* 06A4 */ sw     $s6, 0x3C($sp)
/* 06A8 */ sw     $s5, 0x38($sp)
/* 06AC */ sw     $s4, 0x34($sp)
/* 06B0 */ sw     $s3, 0x30($sp)
/* 06B4 */ sw     $s2, 0x2C($sp)
/* 06B8 */ sw     $s1, 0x28($sp)
/* 06BC */ sw     $a1, 0x6C($sp)
/* 06C0 */ lw     $t9, GOT_objGetList($gp)
/* 06C4 */ or     $s1, $zero, $zero
/* 06C8 */ addiu  $a0, $sp, 0x5C
/* 06CC */ jalr   $t9
/* 06D0 */ addiu  $a1, $sp, 0x58
/* 06D4 */ lw     $t6, 0x5C($sp)
/* 06D8 */ lw     $t7, 0x58($sp)
/* 06DC */ lw     $gp, 0x40($sp)
/* 06E0 */ or     $s6, $v0, $zero
/* 06E4 */ slt    $at, $t6, $t7
/* 06E8 */ beqz   $at, .L7E0
/* 06EC */ addiu  $s5, $zero, 0x3
/* 06F0 */ addiu  $s4, $zero, 0x4
/* 06F4 */ addiu  $s3, $zero, 0x3C1
/* 06F8 */ lw     $s2, GOT_gDLL_amsfx($gp)
.L6FC:
/* 06FC */ lw     $t8, 0x5C($sp)
/* 0700 */ sll    $t9, $t8, 2
/* 0704 */ addu   $t0, $s6, $t9
/* 0708 */ lw     $v1, 0x0($t0)
/* 070C */ lh     $t1, 0x46($v1)
/* 0710 */ bnel   $s3, $t1, .L7CC
/* 0714 */ lw     $t1, 0x5C($sp)
/* 0718 */ lw     $v0, 0xB8($v1)
/* 071C */ lh     $a0, 0xA($v0)
/* 0720 */ andi   $t2, $a0, 0x2
/* 0724 */ beqz   $t2, .L7C8
/* 0728 */ andi   $t3, $a0, 0x1
/* 072C */ beql   $t3, $zero, .L784
/* 0730 */ lh     $t7, 0x8($v0)
/* 0734 */ lh     $t4, 0x8($v0)
/* 0738 */ bnel   $s4, $t4, .L7CC
/* 073C */ lw     $t1, 0x5C($sp)
/* 0740 */ bne    $s0, $v1, .L7C8
/* 0744 */ addiu  $s1, $s1, 0x1
/* 0748 */ lw     $t5, 0x0($s2)
/* 074C */ sw     $zero, 0x10($sp)
/* 0750 */ sw     $zero, 0x14($sp)
/* 0754 */ sw     $zero, 0x18($sp)
/* 0758 */ lw     $t6, 0x0($t5)
/* 075C */ or     $a0, $s0, $zero
/* 0760 */ addiu  $a1, $zero, 0x798
/* 0764 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 0768 */ addiu  $a2, $zero, 0x7F
/* 076C */ or     $a3, $zero, $zero
/* 0770 */ jalr   $t9
/* 0774 */ nop
/* 0778 */ b      .L7C8
/* 077C */ lw     $gp, 0x40($sp)
/* 0780 */ lh     $t7, 0x8($v0)
.L784:
/* 0784 */ bnel   $s5, $t7, .L7CC
/* 0788 */ lw     $t1, 0x5C($sp)
/* 078C */ bne    $s0, $v1, .L7C8
/* 0790 */ addiu  $s1, $s1, 0x1
/* 0794 */ lw     $t8, 0x0($s2)
/* 0798 */ sw     $zero, 0x10($sp)
/* 079C */ sw     $zero, 0x14($sp)
/* 07A0 */ sw     $zero, 0x18($sp)
/* 07A4 */ lw     $t0, 0x0($t8)
/* 07A8 */ or     $a0, $s0, $zero
/* 07AC */ addiu  $a1, $zero, 0x798
/* 07B0 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 07B4 */ addiu  $a2, $zero, 0x7F
/* 07B8 */ or     $a3, $zero, $zero
/* 07BC */ jalr   $t9
/* 07C0 */ nop
/* 07C4 */ lw     $gp, 0x40($sp)
.L7C8:
/* 07C8 */ lw     $t1, 0x5C($sp)
.L7CC:
/* 07CC */ lw     $t3, 0x58($sp)
/* 07D0 */ addiu  $t2, $t1, 0x1
/* 07D4 */ slt    $at, $t2, $t3
/* 07D8 */ bnez   $at, .L6FC
/* 07DC */ sw     $t2, 0x5C($sp)
.L7E0:
/* 07E0 */ addiu  $at, $zero, 0x5
/* 07E4 */ bne    $s1, $at, .L7F4
/* 07E8 */ lw     $s0, 0x24($sp)
/* 07EC */ b      .L7F8
/* 07F0 */ addiu  $v0, $zero, 0x1
.L7F4:
/* 07F4 */ or     $v0, $zero, $zero
.L7F8:
/* 07F8 */ lw     $ra, 0x44($sp)
/* 07FC */ lw     $s1, 0x28($sp)
/* 0800 */ lw     $s2, 0x2C($sp)
/* 0804 */ lw     $s3, 0x30($sp)
/* 0808 */ lw     $s4, 0x34($sp)
/* 080C */ lw     $s5, 0x38($sp)
/* 0810 */ lw     $s6, 0x3C($sp)
/* 0814 */ jr     $ra
/* 0818 */ addiu  $sp, $sp, 0x68

# Holds the sequence until bit 0x639 (solved) is set.
glabel SC_totempuzzle_seqCallback
/* 081C */ lui    $gp, 0x0
/* 0820 */ ori    $gp, $gp, 0x0
/* 0824 */ nop
/* 0828 */ addiu  $sp, $sp, -0x20
/* 082C */ sw     $ra, 0x1C($sp)
/* 0830 */ sw     $gp, 0x18($sp)
/* 0834 */ sw     $a0, 0x20($sp)
/* 0838 */ sw     $a1, 0x24($sp)
/* 083C */ sw     $a2, 0x28($sp)
/* 0840 */ sw     $a3, 0x2C($sp)
/* 0844 */ lw     $t9, GOT_bitTableGet($gp)
/* 0848 */ addiu  $a0, $zero, 0x639
/* 084C */ jalr   $t9
/* 0850 */ nop
/* 0854 */ beqz   $v0, .L864
/* 0858 */ lw     $gp, 0x18($sp)
/* 085C */ b      .L868
/* 0860 */ or     $v1, $zero, $zero
.L864:
/* 0864 */ addiu  $v1, $zero, 0x1
.L868:
/* 0868 */ or     $v0, $v1, $zero
/* 086C */ lw     $ra, 0x1C($sp)
/* 0870 */ addiu  $sp, $sp, 0x20
/* 0874 */ jr     $ra
/* 0878 */ nop
/* 087C */ nop
