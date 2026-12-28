# DLL 317 (id 0x806C): DB_fruittree (objects: DB_fruittree, DB_shortfruittr, fruitBranch, fruitBranchMoss, fruitBranchSnow, fruitBranchRock)
# text 0xBC0, rodata 0x0, data 0x70, bss 0x0
.include "dll.inc"

dll_header 8, 1, 1
dll_ctor   DB_fruittree_ctor
dll_dtor   DB_fruittree_dtor
dll_export DB_fruittree_setup  # 0
dll_export DB_fruittree_control  # 1
dll_export DB_fruittree_update  # 2
dll_export DB_fruittree_print  # 3
dll_export DB_fruittree_free  # 4
dll_export DB_fruittree_getModelFlags  # 5
dll_export DB_fruittree_getStateSize  # 6
dll_export DB_fruittree_removeFruit  # 7
dll_header_end

dll_got
got_import vec3fRotate, 0x10
got_import gDLL_gameplay, 0x14
got_import bitTableGet, 0x18
got_import D_8008C958, 0x1C
got_import mathRnd, 0x20
got_import objAddHit, 0x24
got_import objDrawModel, 0x28
got_import objGetAttachPoint, 0x2C
got_import bitTableSet, 0x30
got_import objFreeObject, 0x34
got_import objNewPlacement, 0x38
got_import objSetupObject, 0x3C
dll_gp_relocs
    .word DB_fruittree_setup
    .word DB_fruittree_control
    .word DB_fruittree_print
    .word DB_fruittree_free
    .word DB_fruittree_createFruit
dll_data_relocs
dll_got_end

dll_text

glabel DB_fruittree_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DB_fruittree_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DB_fruittree_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $s4, 0x24($sp)
/* 002C */ or     $s4, $a0, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $s3, 0x20($sp)
/* 003C */ sw     $s2, 0x1C($sp)
/* 0040 */ sw     $s1, 0x18($sp)
/* 0044 */ sw     $s0, 0x14($sp)
/* 0048 */ sw     $a2, 0x38($sp)
/* 004C */ lhu    $t6, 0xB0($s4)
/* 0050 */ lw     $s1, 0xB8($s4)
/* 0054 */ mtc1   $zero, $f4
/* 0058 */ ori    $t7, $t6, 0x2000
/* 005C */ sh     $t7, 0xB0($s4)
/* 0060 */ lb     $t8, 0x27($a1)
/* 0064 */ addiu  $t5, $zero, 0x1
/* 0068 */ sll    $t9, $t8, 8
/* 006C */ sh     $t9, 0x4($s4)
/* 0070 */ lb     $t0, 0x26($a1)
/* 0074 */ sll    $t1, $t0, 8
/* 0078 */ sh     $t1, 0x2($s4)
/* 007C */ lb     $t2, 0x18($a1)
/* 0080 */ sll    $t3, $t2, 8
/* 0084 */ sh     $t3, 0x0($s4)
/* 0088 */ swc1   $f4, 0x0($s1)
/* 008C */ lbu    $t4, 0x19($a1)
/* 0090 */ slti   $at, $t4, 0x2
/* 0094 */ bnel   $at, $zero, .LA8
/* 0098 */ sb     $zero, 0xA4($s1)
/* 009C */ b      .LA8
/* 00A0 */ sb     $t5, 0xA4($s1)
/* 00A4 */ sb     $zero, 0xA4($s1)
.LA8:
/* 00A8 */ lbu    $t6, 0xA4($s1)
/* 00AC */ beql   $t6, $zero, .LC8
/* 00B0 */ addiu  $t9, $zero, 0x8
/* 00B4 */ lw     $t7, 0x50($s4)
/* 00B8 */ lbu    $t8, 0x70($t7)
/* 00BC */ b      .LCC
/* 00C0 */ sb     $t8, 0xA5($s1)
/* 00C4 */ addiu  $t9, $zero, 0x8
.LC8:
/* 00C8 */ sb     $t9, 0xA5($s1)
.LCC:
/* 00CC */ lbu    $t0, 0xA5($s1)
/* 00D0 */ sb     $zero, 0xA6($s1)
/* 00D4 */ or     $s0, $zero, $zero
/* 00D8 */ blezl  $t0, .L178
/* 00DC */ lw     $ra, 0x2C($sp)
/* 00E0 */ lw     $s3, GOT_data($gp)
/* 00E4 */ addiu  $s2, $zero, 0xC
/* 00E8 */ addiu  $s3, $s3, %lo(data_0)
.LEC:
/* 00EC */ multu  $s0, $s2
/* 00F0 */ sll    $t1, $s0, 2
/* 00F4 */ addu   $t2, $s1, $t1
/* 00F8 */ sw     $zero, 0x4($t2)
/* 00FC */ or     $a0, $s4, $zero
/* 0100 */ mflo   $a2
/* 0104 */ addu   $v1, $s3, $a2
/* 0108 */ lw     $t3, 0x0($v1)
/* 010C */ addu   $v0, $s1, $a2
/* 0110 */ addiu  $a1, $v0, 0x44
/* 0114 */ mtc1   $t3, $f6
/* 0118 */ nop
/* 011C */ cvt.s.w $f8, $f6
/* 0120 */ swc1   $f8, 0x44($v0)
/* 0124 */ lw     $t4, 0x4($v1)
/* 0128 */ mtc1   $t4, $f10
/* 012C */ nop
/* 0130 */ cvt.s.w $f16, $f10
/* 0134 */ swc1   $f16, 0x48($v0)
/* 0138 */ lw     $t5, 0x8($v1)
/* 013C */ mtc1   $t5, $f18
/* 0140 */ nop
/* 0144 */ cvt.s.w $f4, $f18
/* 0148 */ swc1   $f4, 0x4C($v0)
/* 014C */ lw     $t9, GOT_vec3fRotate($gp)
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lbu    $t7, 0xA5($s1)
/* 015C */ addiu  $s0, $s0, 0x1
/* 0160 */ andi   $t6, $s0, 0xFFFF
/* 0164 */ slt    $at, $t6, $t7
/* 0168 */ or     $s0, $t6, $zero
/* 016C */ bnez   $at, .LEC
/* 0170 */ lw     $gp, 0x28($sp)
/* 0174 */ lw     $ra, 0x2C($sp)
.L178:
/* 0178 */ lw     $s0, 0x14($sp)
/* 017C */ lw     $s1, 0x18($sp)
/* 0180 */ lw     $s2, 0x1C($sp)
/* 0184 */ lw     $s3, 0x20($sp)
/* 0188 */ lw     $s4, 0x24($sp)
/* 018C */ jr     $ra
/* 0190 */ addiu  $sp, $sp, 0x30

# export 1
glabel DB_fruittree_control
/* 0194 */ lui    $gp, 0x0
/* 0198 */ ori    $gp, $gp, 0x0
/* 019C */ nop
/* 01A0 */ addiu  $sp, $sp, -0x88
/* 01A4 */ sw     $s4, 0x30($sp)
/* 01A8 */ or     $s4, $a0, $zero
/* 01AC */ sw     $ra, 0x3C($sp)
/* 01B0 */ sw     $gp, 0x38($sp)
/* 01B4 */ sw     $s5, 0x34($sp)
/* 01B8 */ sw     $s3, 0x2C($sp)
/* 01BC */ sw     $s2, 0x28($sp)
/* 01C0 */ sw     $s1, 0x24($sp)
/* 01C4 */ sw     $s0, 0x20($sp)
/* 01C8 */ lw     $s2, 0xB8($s4)
/* 01CC */ lw     $s5, 0x4C($s4)
/* 01D0 */ ori    $a1, $zero, 0xFFFF
/* 01D4 */ lbu    $v1, 0xA6($s2)
/* 01D8 */ addiu  $at, $zero, 0x1
/* 01DC */ beqz   $v1, .L1FC
/* 01E0 */ or     $v0, $v1, $zero
/* 01E4 */ beq    $v0, $at, .L208
/* 01E8 */ addiu  $at, $zero, 0x2
/* 01EC */ beq    $v0, $at, .L450
/* 01F0 */ nop
/* 01F4 */ b      .L594
/* 01F8 */ lw     $ra, 0x3C($sp)
.L1FC:
/* 01FC */ addiu  $t6, $v1, 0x1
/* 0200 */ b      .L590
/* 0204 */ sb     $t6, 0xA6($s2)
.L208:
/* 0208 */ lw     $t8, GOT_gDLL_gameplay($gp)
/* 020C */ addiu  $t7, $v1, 0x1
/* 0210 */ sb     $t7, 0xA6($s2)
/* 0214 */ lw     $t8, 0x0($t8)
/* 0218 */ lw     $a0, 0x14($s5)
/* 021C */ sh     $a1, 0x7A($sp)
/* 0220 */ lw     $t9, 0x0($t8)
/* 0224 */ lw     $t9, 0x6C($t9)  # gDLL_gameplay[26]
/* 0228 */ jalr   $t9
/* 022C */ nop
/* 0230 */ mtc1   $zero, $f4
/* 0234 */ lw     $gp, 0x38($sp)
/* 0238 */ lhu    $a1, 0x7A($sp)
/* 023C */ c.eq.s $f0, $f4
/* 0240 */ mov.s  $f2, $f0
/* 0244 */ bc1tl  .L398
/* 0248 */ lhu    $v1, 0x1A($s5)
/* 024C */ lw     $t9, GOT_bitTableGet($gp)
/* 0250 */ lh     $a0, 0x24($s5)
/* 0254 */ swc1   $f2, 0x50($sp)
/* 0258 */ jalr   $t9
/* 025C */ sh     $a1, 0x7A($sp)
/* 0260 */ lbu    $v1, 0xA5($s2)
/* 0264 */ lw     $gp, 0x38($sp)
/* 0268 */ lhu    $a1, 0x7A($sp)
/* 026C */ lwc1   $f2, 0x50($sp)
/* 0270 */ blez   $v1, .L2D0
/* 0274 */ or     $s1, $zero, $zero
/* 0278 */ or     $s0, $zero, $zero
/* 027C */ addiu  $s3, $sp, 0x68
.L280:
/* 0280 */ sll    $t1, $s0, 2
/* 0284 */ srlv   $t3, $v0, $t1
/* 0288 */ sll    $t0, $s1, 1
/* 028C */ addu   $v1, $s3, $t0
/* 0290 */ sll    $t4, $t3, 12
/* 0294 */ sh     $t3, 0x0($v1)
/* 0298 */ andi   $a0, $t4, 0xFFFF
/* 029C */ beqz   $a0, .L2B4
/* 02A0 */ sh     $t4, 0x0($v1)
/* 02A4 */ slt    $at, $a0, $a1
/* 02A8 */ beql   $at, $zero, .L2B8
/* 02AC */ lbu    $v1, 0xA5($s2)
/* 02B0 */ andi   $a1, $a0, 0xFFFF
.L2B4:
/* 02B4 */ lbu    $v1, 0xA5($s2)
.L2B8:
/* 02B8 */ addiu  $s1, $s1, 0x1
/* 02BC */ andi   $s0, $s1, 0xFFFF
/* 02C0 */ slt    $at, $s0, $v1
/* 02C4 */ bnez   $at, .L280
/* 02C8 */ or     $s1, $s0, $zero
/* 02CC */ or     $s1, $zero, $zero
.L2D0:
/* 02D0 */ trunc.w.s $f6, $f2
/* 02D4 */ lhu    $t6, 0x1A($s5)
/* 02D8 */ addiu  $s3, $sp, 0x68
/* 02DC */ mfc1   $t9, $f6
/* 02E0 */ subu   $t7, $t6, $a1
/* 02E4 */ subu   $t0, $t7, $t9
/* 02E8 */ blez   $v1, .L590
/* 02EC */ sw     $t0, 0x58($sp)
.L2F0:
/* 02F0 */ sll    $t1, $s1, 1
/* 02F4 */ addu   $t2, $s3, $t1
/* 02F8 */ lhu    $a0, 0x0($t2)
/* 02FC */ lw     $t3, 0x58($sp)
/* 0300 */ blezl  $a0, .L37C
/* 0304 */ addiu  $s1, $s1, 0x1
/* 0308 */ lhu    $v1, 0x1A($s5)
/* 030C */ addu   $v0, $a0, $t3
/* 0310 */ or     $s0, $s1, $zero
/* 0314 */ sltu   $at, $v1, $v0
/* 0318 */ beqz   $at, .L354
/* 031C */ or     $a0, $s4, $zero
/* 0320 */ lw     $t9, GOT_text($gp)
/* 0324 */ subu   $a1, $v0, $v1
/* 0328 */ sll    $a2, $s0, 24
/* 032C */ sra    $t5, $a2, 24
/* 0330 */ andi   $t4, $a1, 0xFFFF
/* 0334 */ addiu  $t9, $t9, %lo(DB_fruittree_createFruit)
/* 0338 */ or     $a1, $t4, $zero
/* 033C */ or     $a2, $t5, $zero
/* 0340 */ jalr   $t9
/* 0344 */ or     $a0, $s4, $zero
/* 0348 */ lw     $gp, 0x38($sp)
/* 034C */ b      .L378
/* 0350 */ lbu    $v1, 0xA5($s2)
.L354:
/* 0354 */ lw     $t9, GOT_text($gp)
/* 0358 */ sll    $a2, $s0, 24
/* 035C */ sra    $t6, $a2, 24
/* 0360 */ addiu  $t9, $t9, %lo(DB_fruittree_createFruit)
/* 0364 */ or     $a2, $t6, $zero
/* 0368 */ jalr   $t9
/* 036C */ andi   $a1, $v0, 0xFFFF
/* 0370 */ lw     $gp, 0x38($sp)
/* 0374 */ lbu    $v1, 0xA5($s2)
.L378:
/* 0378 */ addiu  $s1, $s1, 0x1
.L37C:
/* 037C */ andi   $t8, $s1, 0xFFFF
/* 0380 */ slt    $at, $t8, $v1
/* 0384 */ bnez   $at, .L2F0
/* 0388 */ or     $s1, $t8, $zero
/* 038C */ b      .L594
/* 0390 */ lw     $ra, 0x3C($sp)
/* 0394 */ lhu    $v1, 0x1A($s5)
.L398:
/* 0398 */ lhu    $a0, 0x1C($s5)
/* 039C */ addiu  $s1, $zero, 0x1
/* 03A0 */ addiu  $s0, $zero, 0x1
/* 03A4 */ div    $zero, $v1, $a0
/* 03A8 */ mflo   $a2
/* 03AC */ andi   $t7, $a2, 0xFFFF
/* 03B0 */ bnez   $a0, .L3BC
/* 03B4 */ nop
/* 03B8 */ break  7
.L3BC:
/* 03BC */ addiu  $at, $zero, -0x1
/* 03C0 */ bne    $a0, $at, .L3D4
/* 03C4 */ lui    $at, 0x8000
/* 03C8 */ bne    $v1, $at, .L3D4
/* 03CC */ nop
/* 03D0 */ break  6
.L3D4:
/* 03D4 */ or     $a2, $t7, $zero
/* 03D8 */ blez   $t7, .L430
/* 03DC */ or     $v0, $t7, $zero
.L3E0:
/* 03E0 */ lhu    $t9, 0x1C($s5)
/* 03E4 */ sw     $v0, 0x40($sp)
/* 03E8 */ or     $a0, $s4, $zero
/* 03EC */ multu  $s0, $t9
/* 03F0 */ lw     $t9, GOT_text($gp)
/* 03F4 */ addiu  $a2, $zero, -0x1
/* 03F8 */ addiu  $t9, $t9, %lo(DB_fruittree_createFruit)
/* 03FC */ mflo   $a1
/* 0400 */ andi   $t0, $a1, 0xFFFF
/* 0404 */ jalr   $t9
/* 0408 */ or     $a1, $t0, $zero
/* 040C */ lw     $v0, 0x40($sp)
/* 0410 */ addiu  $s1, $s1, 0x1
/* 0414 */ andi   $s0, $s1, 0xFFFF
/* 0418 */ slt    $at, $v0, $s0
/* 041C */ or     $s1, $s0, $zero
/* 0420 */ beqz   $at, .L3E0
/* 0424 */ lw     $gp, 0x38($sp)
/* 0428 */ lhu    $v1, 0x1A($s5)
/* 042C */ lhu    $a0, 0x1C($s5)
.L430:
/* 0430 */ multu  $a0, $v0
/* 0434 */ mflo   $t2
/* 0438 */ subu   $t3, $v1, $t2
/* 043C */ mtc1   $t3, $f8
/* 0440 */ nop
/* 0444 */ cvt.s.w $f10, $f8
/* 0448 */ b      .L590
/* 044C */ swc1   $f10, 0x0($s2)
.L450:
/* 0450 */ lw     $a0, GOT_D_8008C958($gp)
/* 0454 */ lwc1   $f16, 0x0($s2)
/* 0458 */ lbu    $v1, 0xA5($s2)
/* 045C */ lwc1   $f18, 0x0($a0)
/* 0460 */ or     $s1, $zero, $zero
/* 0464 */ or     $a2, $zero, $zero
/* 0468 */ add.s  $f4, $f16, $f18
/* 046C */ addiu  $s0, $sp, 0x60
/* 0470 */ blez   $v1, .L4C8
/* 0474 */ swc1   $f4, 0x0($s2)
.L478:
/* 0478 */ sll    $t4, $s1, 2
/* 047C */ addu   $v0, $s2, $t4
/* 0480 */ lw     $t5, 0x4($v0)
/* 0484 */ addu   $t6, $s0, $a2
/* 0488 */ beql   $t5, $zero, .L4B8
/* 048C */ addiu  $s1, $s1, 0x1
/* 0490 */ sb     $s1, 0x0($t6)
/* 0494 */ lwc1   $f6, 0x24($v0)
/* 0498 */ lwc1   $f8, 0x0($a0)
/* 049C */ addiu  $a2, $a2, 0x1
/* 04A0 */ andi   $t8, $a2, 0xFFFF
/* 04A4 */ add.s  $f10, $f6, $f8
/* 04A8 */ or     $a2, $t8, $zero
/* 04AC */ swc1   $f10, 0x24($v0)
/* 04B0 */ lbu    $v1, 0xA5($s2)
/* 04B4 */ addiu  $s1, $s1, 0x1
.L4B8:
/* 04B8 */ andi   $t7, $s1, 0xFFFF
/* 04BC */ slt    $at, $t7, $v1
/* 04C0 */ bnez   $at, .L478
/* 04C4 */ or     $s1, $t7, $zero
.L4C8:
/* 04C8 */ lw     $v0, 0x58($s4)
/* 04CC */ addiu  $s0, $sp, 0x60
/* 04D0 */ beql   $v0, $zero, .L53C
/* 04D4 */ lhu    $t4, 0x1C($s5)
/* 04D8 */ lb     $t9, 0x10F($v0)
/* 04DC */ beql   $t9, $zero, .L53C
/* 04E0 */ lhu    $t4, 0x1C($s5)
/* 04E4 */ beql   $a2, $zero, .L53C
/* 04E8 */ lhu    $t4, 0x1C($s5)
/* 04EC */ lw     $t9, GOT_mathRnd($gp)
/* 04F0 */ or     $a0, $zero, $zero
/* 04F4 */ addiu  $a1, $a2, -0x1
/* 04F8 */ jalr   $t9
/* 04FC */ nop
/* 0500 */ addu   $t0, $s0, $v0
/* 0504 */ lbu    $s1, 0x0($t0)
/* 0508 */ lw     $gp, 0x38($sp)
/* 050C */ addiu  $t3, $zero, 0x1
/* 0510 */ sll    $t1, $s1, 2
/* 0514 */ lw     $t9, GOT_objAddHit($gp)
/* 0518 */ addu   $t2, $s2, $t1
/* 051C */ lw     $a0, 0x4($t2)
/* 0520 */ sw     $t3, 0x10($sp)
/* 0524 */ or     $a1, $s4, $zero
/* 0528 */ addiu  $a2, $zero, 0xF
/* 052C */ jalr   $t9
/* 0530 */ or     $a3, $zero, $zero
/* 0534 */ lw     $gp, 0x38($sp)
/* 0538 */ lhu    $t4, 0x1C($s5)
.L53C:
/* 053C */ lui    $at, 0x4F80
/* 0540 */ or     $a0, $s4, $zero
/* 0544 */ mtc1   $t4, $f16
/* 0548 */ or     $a1, $zero, $zero
/* 054C */ bgez   $t4, .L560
/* 0550 */ cvt.s.w $f2, $f16
/* 0554 */ mtc1   $at, $f18
/* 0558 */ nop
/* 055C */ add.s  $f2, $f2, $f18
.L560:
/* 0560 */ lwc1   $f0, 0x0($s2)
/* 0564 */ c.lt.s $f2, $f0
/* 0568 */ nop
/* 056C */ bc1fl  .L594
/* 0570 */ lw     $ra, 0x3C($sp)
/* 0574 */ lw     $t9, GOT_text($gp)
/* 0578 */ sub.s  $f4, $f0, $f2
/* 057C */ addiu  $a2, $zero, -0x1
/* 0580 */ addiu  $t9, $t9, %lo(DB_fruittree_createFruit)
/* 0584 */ jalr   $t9
/* 0588 */ swc1   $f4, 0x0($s2)
/* 058C */ lw     $gp, 0x38($sp)
.L590:
/* 0590 */ lw     $ra, 0x3C($sp)
.L594:
/* 0594 */ lw     $s0, 0x20($sp)
/* 0598 */ lw     $s1, 0x24($sp)
/* 059C */ lw     $s2, 0x28($sp)
/* 05A0 */ lw     $s3, 0x2C($sp)
/* 05A4 */ lw     $s4, 0x30($sp)
/* 05A8 */ lw     $s5, 0x34($sp)
/* 05AC */ jr     $ra
/* 05B0 */ addiu  $sp, $sp, 0x88

# export 2
glabel DB_fruittree_update
/* 05B4 */ sw     $a0, 0x0($sp)
/* 05B8 */ jr     $ra
/* 05BC */ nop

# export 3
glabel DB_fruittree_print
/* 05C0 */ lui    $gp, 0x0
/* 05C4 */ ori    $gp, $gp, 0x0
/* 05C8 */ nop
/* 05CC */ addiu  $sp, $sp, -0x48
/* 05D0 */ sw     $s2, 0x28($sp)
/* 05D4 */ or     $s2, $a0, $zero
/* 05D8 */ sw     $ra, 0x3C($sp)
/* 05DC */ sw     $gp, 0x38($sp)
/* 05E0 */ sw     $s5, 0x34($sp)
/* 05E4 */ sw     $s4, 0x30($sp)
/* 05E8 */ sw     $s3, 0x2C($sp)
/* 05EC */ sw     $s1, 0x24($sp)
/* 05F0 */ sw     $s0, 0x20($sp)
/* 05F4 */ lb     $t6, 0x5F($sp)
/* 05F8 */ lw     $v0, 0xB8($s2)
/* 05FC */ or     $a0, $s2, $zero
/* 0600 */ beqz   $t6, .L6D8
/* 0604 */ lw     $t7, 0x58($sp)
/* 0608 */ lw     $t9, GOT_objDrawModel($gp)
/* 060C */ lui    $at, 0x3F80
/* 0610 */ mtc1   $at, $f4
/* 0614 */ sw     $t7, 0x10($sp)
/* 0618 */ sw     $v0, 0x44($sp)
/* 061C */ jalr   $t9
/* 0620 */ swc1   $f4, 0x14($sp)
/* 0624 */ lw     $v0, 0x44($sp)
/* 0628 */ lw     $gp, 0x38($sp)
/* 062C */ lbu    $t8, 0xA4($v0)
/* 0630 */ beql   $t8, $zero, .L6DC
/* 0634 */ lw     $ra, 0x3C($sp)
/* 0638 */ sb     $zero, 0xA4($v0)
/* 063C */ lw     $t9, 0x50($s2)
/* 0640 */ or     $s1, $zero, $zero
/* 0644 */ or     $s0, $v0, $zero
/* 0648 */ lbu    $t0, 0x70($t9)
/* 064C */ addiu  $s3, $v0, 0x44
/* 0650 */ addiu  $s4, $v0, 0x48
/* 0654 */ blez   $t0, .L6D8
/* 0658 */ addiu  $s5, $v0, 0x4C
.L65C:
/* 065C */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 0660 */ or     $a0, $s2, $zero
/* 0664 */ or     $a1, $s1, $zero
/* 0668 */ or     $a2, $s3, $zero
/* 066C */ or     $a3, $s4, $zero
/* 0670 */ sw     $s5, 0x10($sp)
/* 0674 */ jalr   $t9
/* 0678 */ sw     $zero, 0x14($sp)
/* 067C */ lwc1   $f6, 0x44($s0)
/* 0680 */ lwc1   $f8, 0xC($s2)
/* 0684 */ lw     $gp, 0x38($sp)
/* 0688 */ lwc1   $f16, 0x48($s0)
/* 068C */ sub.s  $f10, $f6, $f8
/* 0690 */ lwc1   $f6, 0x4C($s0)
/* 0694 */ addiu  $s1, $s1, 0x1
/* 0698 */ addiu  $s0, $s0, 0xC
/* 069C */ swc1   $f10, 0x38($s0)
/* 06A0 */ lwc1   $f18, 0x10($s2)
/* 06A4 */ addiu  $s3, $s3, 0xC
/* 06A8 */ addiu  $s4, $s4, 0xC
/* 06AC */ sub.s  $f4, $f16, $f18
/* 06B0 */ addiu  $s5, $s5, 0xC
/* 06B4 */ swc1   $f4, 0x3C($s0)
/* 06B8 */ lwc1   $f8, 0x14($s2)
/* 06BC */ sub.s  $f10, $f6, $f8
/* 06C0 */ swc1   $f10, 0x40($s0)
/* 06C4 */ lw     $t1, 0x50($s2)
/* 06C8 */ lbu    $t2, 0x70($t1)
/* 06CC */ slt    $at, $s1, $t2
/* 06D0 */ bnez   $at, .L65C
/* 06D4 */ nop
.L6D8:
/* 06D8 */ lw     $ra, 0x3C($sp)
.L6DC:
/* 06DC */ lw     $s0, 0x20($sp)
/* 06E0 */ lw     $s1, 0x24($sp)
/* 06E4 */ lw     $s2, 0x28($sp)
/* 06E8 */ lw     $s3, 0x2C($sp)
/* 06EC */ lw     $s4, 0x30($sp)
/* 06F0 */ lw     $s5, 0x34($sp)
/* 06F4 */ jr     $ra
/* 06F8 */ addiu  $sp, $sp, 0x48

# export 4
glabel DB_fruittree_free
/* 06FC */ lui    $gp, 0x0
/* 0700 */ ori    $gp, $gp, 0x0
/* 0704 */ nop
/* 0708 */ addiu  $sp, $sp, -0x30
/* 070C */ sw     $ra, 0x24($sp)
/* 0710 */ sw     $gp, 0x20($sp)
/* 0714 */ sw     $s2, 0x1C($sp)
/* 0718 */ sw     $s1, 0x18($sp)
/* 071C */ sw     $s0, 0x14($sp)
/* 0720 */ sw     $a1, 0x34($sp)
/* 0724 */ lw     $a2, 0x4C($a0)
/* 0728 */ addiu  $at, $zero, -0x1
/* 072C */ lw     $s2, 0xB8($a0)
/* 0730 */ lh     $a3, 0x24($a2)
/* 0734 */ or     $a1, $zero, $zero
/* 0738 */ beql   $a3, $at, .L824
/* 073C */ lhu    $t1, 0x1A($a2)
/* 0740 */ lbu    $v0, 0xA5($s2)
/* 0744 */ or     $v1, $zero, $zero
/* 0748 */ or     $s0, $s2, $zero
/* 074C */ blez   $v0, .L804
/* 0750 */ sll    $a0, $v0, 2
.L754:
/* 0754 */ lw     $t6, 0x4($s0)
/* 0758 */ addiu  $v0, $zero, 0x1
/* 075C */ beql   $t6, $zero, .L7F8
/* 0760 */ addiu  $v1, $v1, 0x4
/* 0764 */ cfc1   $t7, $31
/* 0768 */ ctc1   $v0, $31
/* 076C */ lwc1   $f4, 0x24($s0)
/* 0770 */ lui    $at, 0x4F00
/* 0774 */ cvt.w.s $f6, $f4
/* 0778 */ cfc1   $v0, $31
/* 077C */ nop
/* 0780 */ andi   $v0, $v0, 0x78
/* 0784 */ beql   $v0, $zero, .L7D4
/* 0788 */ mfc1   $v0, $f6
/* 078C */ mtc1   $at, $f6
/* 0790 */ addiu  $v0, $zero, 0x1
/* 0794 */ sub.s  $f6, $f4, $f6
/* 0798 */ ctc1   $v0, $31
/* 079C */ nop
/* 07A0 */ cvt.w.s $f6, $f6
/* 07A4 */ cfc1   $v0, $31
/* 07A8 */ nop
/* 07AC */ andi   $v0, $v0, 0x78
/* 07B0 */ bnez   $v0, .L7C8
/* 07B4 */ nop
/* 07B8 */ mfc1   $v0, $f6
/* 07BC */ lui    $at, 0x8000
/* 07C0 */ b      .L7E0
/* 07C4 */ or     $v0, $v0, $at
.L7C8:
/* 07C8 */ b      .L7E0
/* 07CC */ addiu  $v0, $zero, -0x1
/* 07D0 */ mfc1   $v0, $f6
.L7D4:
/* 07D4 */ nop
/* 07D8 */ bltz   $v0, .L7C8
/* 07DC */ nop
.L7E0:
/* 07E0 */ srl    $t8, $v0, 12
/* 07E4 */ andi   $t9, $t8, 0xF
/* 07E8 */ ctc1   $t7, $31
/* 07EC */ sllv   $t0, $t9, $v1
/* 07F0 */ or     $a1, $a1, $t0
/* 07F4 */ addiu  $v1, $v1, 0x4
.L7F8:
/* 07F8 */ slt    $at, $v1, $a0
/* 07FC */ bnez   $at, .L754
/* 0800 */ addiu  $s0, $s0, 0x4
.L804:
/* 0804 */ lw     $t9, GOT_bitTableSet($gp)
/* 0808 */ or     $a0, $a3, $zero
/* 080C */ sw     $a2, 0x28($sp)
/* 0810 */ jalr   $t9
/* 0814 */ nop
/* 0818 */ lw     $gp, 0x20($sp)
/* 081C */ lw     $a2, 0x28($sp)
/* 0820 */ lhu    $t1, 0x1A($a2)
.L824:
/* 0824 */ lui    $at, 0x4F80
/* 0828 */ mtc1   $t1, $f8
/* 082C */ bgez   $t1, .L840
/* 0830 */ cvt.s.w $f10, $f8
/* 0834 */ mtc1   $at, $f16
/* 0838 */ nop
/* 083C */ add.s  $f10, $f10, $f16
.L840:
/* 0840 */ lwc1   $f18, 0x0($s2)
/* 0844 */ lui    $at, 0x41A0
/* 0848 */ mtc1   $at, $f4
/* 084C */ sub.s  $f0, $f10, $f18
/* 0850 */ lw     $t2, GOT_gDLL_gameplay($gp)
/* 0854 */ lw     $a0, 0x14($a2)
/* 0858 */ or     $s1, $zero, $zero
/* 085C */ div.s  $f6, $f0, $f4
/* 0860 */ lw     $t2, 0x0($t2)
/* 0864 */ lw     $t3, 0x0($t2)
/* 0868 */ lw     $t9, 0x64($t3)  # gDLL_gameplay[24]
/* 086C */ mfc1   $a1, $f6
/* 0870 */ jalr   $t9
/* 0874 */ nop
/* 0878 */ lbu    $v0, 0xA5($s2)
/* 087C */ lw     $gp, 0x20($sp)
/* 0880 */ or     $s0, $s2, $zero
/* 0884 */ blezl  $v0, .L8DC
/* 0888 */ lw     $ra, 0x24($sp)
.L88C:
/* 088C */ lw     $a0, 0x4($s0)
/* 0890 */ beql   $a0, $zero, .L8CC
/* 0894 */ addiu  $s1, $s1, 0x1
/* 0898 */ lw     $t4, 0x68($a0)
/* 089C */ lw     $t5, 0x0($t4)
/* 08A0 */ lw     $t9, 0x20($t5)
/* 08A4 */ jalr   $t9
/* 08A8 */ nop
/* 08AC */ lw     $gp, 0x20($sp)
/* 08B0 */ lw     $a0, 0x4($s0)
/* 08B4 */ lw     $t9, GOT_objFreeObject($gp)
/* 08B8 */ jalr   $t9
/* 08BC */ nop
/* 08C0 */ lw     $gp, 0x20($sp)
/* 08C4 */ lbu    $v0, 0xA5($s2)
/* 08C8 */ addiu  $s1, $s1, 0x1
.L8CC:
/* 08CC */ slt    $at, $s1, $v0
/* 08D0 */ bnez   $at, .L88C
/* 08D4 */ addiu  $s0, $s0, 0x4
/* 08D8 */ lw     $ra, 0x24($sp)
.L8DC:
/* 08DC */ lw     $s0, 0x14($sp)
/* 08E0 */ lw     $s1, 0x18($sp)
/* 08E4 */ lw     $s2, 0x1C($sp)
/* 08E8 */ jr     $ra
/* 08EC */ addiu  $sp, $sp, 0x30

# export 5
glabel DB_fruittree_getModelFlags
/* 08F0 */ sw     $a0, 0x0($sp)
/* 08F4 */ or     $v0, $zero, $zero
/* 08F8 */ jr     $ra
/* 08FC */ nop

# export 6
glabel DB_fruittree_getStateSize
/* 0900 */ sw     $a0, 0x0($sp)
/* 0904 */ sw     $a1, 0x4($sp)
/* 0908 */ addiu  $v0, $zero, 0xA8
/* 090C */ jr     $ra
/* 0910 */ nop

# a fruit tells the tree that it is gone
# export 7
glabel DB_fruittree_removeFruit
/* 0914 */ lw     $v0, 0xB8($a0)
/* 0918 */ or     $v1, $zero, $zero
/* 091C */ lw     $t6, 0x4($v0)
/* 0920 */ or     $a0, $v0, $zero
/* 0924 */ beql   $a1, $t6, .L944
/* 0928 */ sll    $t8, $v1, 2
/* 092C */ lw     $t7, 0x8($a0)
.L930:
/* 0930 */ addiu  $v1, $v1, 0x1
/* 0934 */ addiu  $a0, $a0, 0x4
/* 0938 */ bnel   $a1, $t7, .L930
/* 093C */ lw     $t7, 0x8($a0)
/* 0940 */ sll    $t8, $v1, 2
.L944:
/* 0944 */ addu   $t9, $v0, $t8
/* 0948 */ sw     $zero, 0x4($t9)
/* 094C */ jr     $ra
/* 0950 */ nop

# makes a fruit of a given age at a place of the tree or a random free one
glabel DB_fruittree_createFruit
/* 0954 */ lui    $gp, 0x0
/* 0958 */ ori    $gp, $gp, 0x0
/* 095C */ nop
/* 0960 */ addiu  $sp, $sp, -0x48
/* 0964 */ sw     $s1, 0x24($sp)
/* 0968 */ sw     $a2, 0x50($sp)
/* 096C */ sll    $t6, $a2, 24
/* 0970 */ sra    $a2, $t6, 24
/* 0974 */ or     $s1, $a0, $zero
/* 0978 */ sw     $ra, 0x2C($sp)
/* 097C */ sw     $gp, 0x28($sp)
/* 0980 */ sw     $s0, 0x20($sp)
/* 0984 */ sw     $a1, 0x4C($sp)
/* 0988 */ addiu  $at, $zero, -0x1
/* 098C */ lw     $v1, 0xB8($s1)
/* 0990 */ bne    $a2, $at, .LA24
/* 0994 */ lw     $a3, 0x4C($s1)
/* 0998 */ lw     $t9, GOT_mathRnd($gp)
/* 099C */ lbu    $a1, 0xA5($v1)
/* 09A0 */ sw     $a3, 0x40($sp)
/* 09A4 */ sw     $v1, 0x44($sp)
/* 09A8 */ or     $a0, $zero, $zero
/* 09AC */ jalr   $t9
/* 09B0 */ addiu  $a1, $a1, -0x1
/* 09B4 */ lw     $v1, 0x44($sp)
/* 09B8 */ sll    $t9, $v0, 24
/* 09BC */ sra    $t0, $t9, 24
/* 09C0 */ sll    $t1, $t0, 2
/* 09C4 */ addu   $t2, $v1, $t1
/* 09C8 */ lw     $t3, 0x4($t2)
/* 09CC */ sll    $a2, $v0, 24
/* 09D0 */ sra    $t8, $a2, 24
/* 09D4 */ or     $a2, $t8, $zero
/* 09D8 */ lw     $gp, 0x28($sp)
/* 09DC */ beqz   $t3, .LA24
/* 09E0 */ lw     $a3, 0x40($sp)
/* 09E4 */ lw     $t4, 0x4($v1)
/* 09E8 */ or     $a2, $zero, $zero
/* 09EC */ beql   $t4, $zero, .LA28
/* 09F0 */ lbu    $t0, 0x19($a3)
/* 09F4 */ lbu    $v0, 0xA5($v1)
/* 09F8 */ addiu  $a2, $a2, 0x1
.L9FC:
/* 09FC */ sll    $t5, $a2, 24
/* 0A00 */ sra    $t6, $t5, 24
/* 0A04 */ slt    $at, $t6, $v0
/* 0A08 */ beqz   $at, .LBA0
/* 0A0C */ or     $a2, $t6, $zero
/* 0A10 */ sll    $t7, $t6, 2
/* 0A14 */ addu   $t8, $v1, $t7
/* 0A18 */ lw     $t9, 0x4($t8)
/* 0A1C */ bnel   $t9, $zero, .L9FC
/* 0A20 */ addiu  $a2, $a2, 0x1
.LA24:
/* 0A24 */ lbu    $t0, 0x19($a3)
.LA28:
/* 0A28 */ lw     $t3, GOT_data($gp)
/* 0A2C */ lw     $t9, GOT_objNewPlacement($gp)
/* 0A30 */ sll    $t5, $a2, 2
/* 0A34 */ addiu  $t3, $t3, %lo(data_60)
/* 0A38 */ addu   $t6, $v1, $t5
/* 0A3C */ addiu  $a0, $zero, 0x2C
/* 0A40 */ bgez   $t0, .LA54
/* 0A44 */ andi   $t1, $t0, 0x1
/* 0A48 */ beqz   $t1, .LA54
/* 0A4C */ nop
/* 0A50 */ addiu  $t1, $t1, -0x2
.LA54:
/* 0A54 */ sll    $t2, $t1, 1
/* 0A58 */ addu   $t4, $t2, $t3
/* 0A5C */ lhu    $a1, 0x0($t4)
/* 0A60 */ sw     $a3, 0x40($sp)
/* 0A64 */ sb     $a2, 0x53($sp)
/* 0A68 */ sw     $v1, 0x44($sp)
/* 0A6C */ jalr   $t9
/* 0A70 */ sw     $t6, 0x34($sp)
/* 0A74 */ lw     $a3, 0x40($sp)
/* 0A78 */ lw     $gp, 0x28($sp)
/* 0A7C */ lw     $v1, 0x44($sp)
/* 0A80 */ lbu    $t7, 0x4($a3)
/* 0A84 */ lb     $a2, 0x53($sp)
/* 0A88 */ or     $s0, $v0, $zero
/* 0A8C */ sb     $t7, 0x4($v0)
/* 0A90 */ lbu    $t8, 0x6($a3)
/* 0A94 */ sll    $t2, $a2, 2
/* 0A98 */ subu   $t2, $t2, $a2
/* 0A9C */ sb     $t8, 0x6($v0)
/* 0AA0 */ lbu    $t9, 0x5($a3)
/* 0AA4 */ sll    $t2, $t2, 2
/* 0AA8 */ addu   $a0, $v1, $t2
/* 0AAC */ sb     $t9, 0x5($v0)
/* 0AB0 */ lbu    $t0, 0x7($a3)
/* 0AB4 */ or     $a1, $zero, $zero
/* 0AB8 */ addiu  $t1, $t0, -0xA
/* 0ABC */ sb     $t1, 0x7($v0)
/* 0AC0 */ lwc1   $f6, 0xC($s1)
/* 0AC4 */ lwc1   $f4, 0x44($a0)
/* 0AC8 */ add.s  $f8, $f4, $f6
/* 0ACC */ swc1   $f8, 0x8($v0)
/* 0AD0 */ lwc1   $f16, 0x10($s1)
/* 0AD4 */ lwc1   $f10, 0x48($a0)
/* 0AD8 */ add.s  $f18, $f10, $f16
/* 0ADC */ swc1   $f18, 0xC($v0)
/* 0AE0 */ lwc1   $f6, 0x14($s1)
/* 0AE4 */ lwc1   $f4, 0x4C($a0)
/* 0AE8 */ sw     $s1, 0x18($v0)
/* 0AEC */ addiu  $a0, $zero, 0x189
/* 0AF0 */ add.s  $f8, $f4, $f6
/* 0AF4 */ swc1   $f8, 0x10($v0)
/* 0AF8 */ lhu    $t3, 0x1A($a3)
/* 0AFC */ sh     $t3, 0x1C($v0)
/* 0B00 */ lhu    $t4, 0x4E($sp)
/* 0B04 */ sh     $t4, 0x1E($v0)
/* 0B08 */ lbu    $t5, 0x1E($a3)
/* 0B0C */ sb     $t5, 0x20($v0)
/* 0B10 */ lbu    $t6, 0x1F($a3)
/* 0B14 */ sb     $t6, 0x21($v0)
/* 0B18 */ lbu    $t7, 0x20($a3)
/* 0B1C */ sb     $t7, 0x22($v0)
/* 0B20 */ lbu    $t8, 0x21($a3)
/* 0B24 */ sb     $t8, 0x23($v0)
/* 0B28 */ lbu    $t9, 0x22($a3)
/* 0B2C */ sb     $t9, 0x24($v0)
/* 0B30 */ lb     $t0, 0x23($a3)
/* 0B34 */ sb     $t0, 0x25($v0)
/* 0B38 */ lw     $t9, GOT_bitTableSet($gp)
/* 0B3C */ jalr   $t9
/* 0B40 */ nop
/* 0B44 */ lw     $gp, 0x28($sp)
/* 0B48 */ addiu  $t1, $zero, 0x189
/* 0B4C */ sh     $t1, 0x26($s0)
/* 0B50 */ lw     $t9, GOT_objSetupObject($gp)
/* 0B54 */ lw     $t2, 0x30($s1)
/* 0B58 */ or     $a0, $s0, $zero
/* 0B5C */ addiu  $a1, $zero, 0x5
/* 0B60 */ addiu  $a2, $zero, -0x1
/* 0B64 */ addiu  $a3, $zero, -0x1
/* 0B68 */ jalr   $t9
/* 0B6C */ sw     $t2, 0x10($sp)
/* 0B70 */ lw     $v1, 0x34($sp)
/* 0B74 */ lw     $gp, 0x28($sp)
/* 0B78 */ lui    $at, 0x4F80
/* 0B7C */ sw     $v0, 0x4($v1)
/* 0B80 */ lhu    $t3, 0x4E($sp)
/* 0B84 */ mtc1   $t3, $f10
/* 0B88 */ bgez   $t3, .LB9C
/* 0B8C */ cvt.s.w $f16, $f10
/* 0B90 */ mtc1   $at, $f18
/* 0B94 */ nop
/* 0B98 */ add.s  $f16, $f16, $f18
.LB9C:
/* 0B9C */ swc1   $f16, 0x24($v1)
.LBA0:
/* 0BA0 */ lw     $ra, 0x2C($sp)
/* 0BA4 */ lw     $s0, 0x20($sp)
/* 0BA8 */ lw     $s1, 0x24($sp)
/* 0BAC */ jr     $ra
/* 0BB0 */ addiu  $sp, $sp, 0x48
/* 0BB4 */ nop
/* 0BB8 */ nop
/* 0BBC */ nop

dll_data
data_0:
    .word 0x0000003D
    .word 0x00000057
    .word 0xFFFFFFF9
    .word 0x00000046
    .word 0x0000004B
    .word 0x0000001C
    .word 0x00000051
    .word 0x00000030
    .word 0xFFFFFFDA
    .word 0x00000061
    .word 0x00000020
    .word 0xFFFFFFEA
    .word 0x00000052
    .word 0x00000012
    .word 0x00000008
    .word 0x0000006C
    .word 0x00000028
    .word 0x0000002F
    .word 0x00000079
    .word 0x0000001C
    .word 0xFFFFFFFA
    .word 0x00000082
    .word 0x0000001C
    .word 0x0000000E
data_60:
    .word 0x021002DC
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
