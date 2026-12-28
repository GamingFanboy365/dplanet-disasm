# DLL 671 (id 0x81CE): crackbeam (after a bit a crack grows along vertices of one colour; "Beam Cont %i"; no object definition uses this DLL)
# text 0xA60, rodata 0x70, data 0x40, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   crackbeam_ctor
dll_dtor   crackbeam_dtor
dll_export crackbeam_setup  # 0
dll_export crackbeam_control  # 1
dll_export crackbeam_update  # 2
dll_export crackbeam_print  # 3
dll_export crackbeam_free  # 4
dll_export crackbeam_getModelFlags  # 5
dll_export crackbeam_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableSet, 0x10
got_import bitTableGet, 0x14
got_import mmAlloc, 0x18
got_import bcopy, 0x1C
got_import D_8008C950, 0x20
got_import objDrawModel, 0x24
got_import mmFree, 0x28
got_import camPushTransform, 0x2C
got_import dlSetPrimColour, 0x30
got_import texSetup, 0x34
got_import dlTriangles, 0x38
dll_gp_relocs
    .word crackbeam_setup
    .word crackbeam_control
    .word crackbeam_print
    .word crackbeam_free
    .word crackbeam_growCrack
    .word crackbeam_drawCrack
dll_data_relocs
dll_got_end

dll_text

glabel crackbeam_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel crackbeam_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel crackbeam_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x70
/* 0028 */ sw     $s2, 0x1C($sp)
/* 002C */ sw     $s1, 0x18($sp)
/* 0030 */ or     $s1, $a1, $zero
/* 0034 */ or     $s2, $a2, $zero
/* 0038 */ sw     $ra, 0x2C($sp)
/* 003C */ sw     $gp, 0x28($sp)
/* 0040 */ sw     $s4, 0x24($sp)
/* 0044 */ sw     $s3, 0x20($sp)
/* 0048 */ sw     $s0, 0x14($sp)
/* 004C */ lbu    $v0, 0x18($s1)
/* 0050 */ lw     $s4, 0xB8($a0)
/* 0054 */ addiu  $t6, $zero, 0x1
/* 0058 */ bnel   $v0, $zero, .L6C
/* 005C */ sb     $v0, 0x18DC($s4)
/* 0060 */ b      .L6C
/* 0064 */ sb     $t6, 0x18DC($s4)
/* 0068 */ sb     $v0, 0x18DC($s4)
.L6C:
/* 006C */ lh     $t7, 0x2C($s1)
/* 0070 */ bnez   $t7, .LD8
/* 0074 */ nop
/* 0078 */ lbu    $v0, 0x18DC($s4)
/* 007C */ or     $a1, $zero, $zero
/* 0080 */ blez   $v0, .LC0
/* 0084 */ sll    $a3, $v0, 2
/* 0088 */ lw     $a2, 0x7C($a0)
.L8C:
/* 008C */ lw     $v1, 0x0($a2)
/* 0090 */ addiu  $a1, $a1, 0x4
/* 0094 */ or     $s0, $zero, $zero
/* 0098 */ lw     $a0, 0x0($v1)
/* 009C */ lh     $v0, 0x62($a0)
/* 00A0 */ blez   $v0, .LB4
/* 00A4 */ addiu  $s0, $s0, 0x1
.LA8:
/* 00A8 */ slt    $at, $s0, $v0
/* 00AC */ bnel   $at, $zero, .LA8
/* 00B0 */ addiu  $s0, $s0, 0x1
.LB4:
/* 00B4 */ slt    $at, $a1, $a3
/* 00B8 */ bnez   $at, .L8C
/* 00BC */ addiu  $a2, $a2, 0x4
.LC0:
/* 00C0 */ lw     $t9, GOT_bitTableSet($gp)
/* 00C4 */ lh     $a0, 0x3E($s1)
/* 00C8 */ addiu  $a1, $zero, 0x1
/* 00CC */ jalr   $t9
/* 00D0 */ nop
/* 00D4 */ lw     $gp, 0x28($sp)
.LD8:
/* 00D8 */ lw     $t9, GOT_bitTableGet($gp)
/* 00DC */ lh     $a0, 0x3E($s1)
/* 00E0 */ jalr   $t9
/* 00E4 */ nop
/* 00E8 */ bnez   $v0, .L1AC
/* 00EC */ lw     $gp, 0x28($sp)
/* 00F0 */ bnez   $s2, .L1B4
/* 00F4 */ sb     $zero, 0x18DD($s4)
/* 00F8 */ lh     $t8, 0x20($s1)
/* 00FC */ addiu  $t1, $zero, 0xFF
/* 0100 */ addiu  $t2, $zero, 0xFF
/* 0104 */ sh     $t8, 0x50($sp)
/* 0108 */ lh     $t9, 0x22($s1)
/* 010C */ addiu  $t3, $zero, 0xFF
/* 0110 */ addiu  $t4, $zero, 0xFF
/* 0114 */ sh     $t9, 0x52($sp)
/* 0118 */ lh     $t0, 0x24($s1)
/* 011C */ sb     $t4, 0x5F($sp)
/* 0120 */ sb     $t3, 0x5E($sp)
/* 0124 */ sb     $t2, 0x5D($sp)
/* 0128 */ sb     $t1, 0x5C($sp)
/* 012C */ sh     $t0, 0x54($sp)
/* 0130 */ lbu    $t5, 0x18DC($s4)
/* 0134 */ or     $s1, $s4, $zero
/* 0138 */ or     $s0, $zero, $zero
/* 013C */ blez   $t5, .L1A0
/* 0140 */ addiu  $s3, $sp, 0x50
/* 0144 */ addiu  $s2, $zero, 0x1
.L148:
/* 0148 */ sw     $zero, 0x1A0($s1)
/* 014C */ sb     $zero, 0x1A4($s1)
/* 0150 */ lw     $t9, GOT_mmAlloc($gp)
/* 0154 */ addiu  $a0, $zero, 0x1E0
/* 0158 */ addiu  $a1, $zero, 0x1A
/* 015C */ jalr   $t9
/* 0160 */ or     $a2, $zero, $zero
/* 0164 */ lw     $gp, 0x28($sp)
/* 0168 */ sw     $v0, 0x0($s1)
/* 016C */ sw     $zero, 0x19C($s1)
/* 0170 */ sw     $s2, 0x198($s1)
/* 0174 */ lw     $t9, GOT_bcopy($gp)
/* 0178 */ or     $a0, $s3, $zero
/* 017C */ or     $a1, $v0, $zero
/* 0180 */ jalr   $t9
/* 0184 */ addiu  $a2, $zero, 0x10
/* 0188 */ lbu    $t6, 0x18DC($s4)
/* 018C */ addiu  $s0, $s0, 0x1
/* 0190 */ addiu  $s1, $s1, 0x1A8
/* 0194 */ slt    $at, $s0, $t6
/* 0198 */ bnez   $at, .L148
/* 019C */ lw     $gp, 0x28($sp)
.L1A0:
/* 01A0 */ mtc1   $zero, $f4
/* 01A4 */ b      .L1B4
/* 01A8 */ swc1   $f4, 0x18D8($s4)
.L1AC:
/* 01AC */ addiu  $t7, $zero, 0x3
/* 01B0 */ sb     $t7, 0x18DE($s4)
.L1B4:
/* 01B4 */ lw     $ra, 0x2C($sp)
/* 01B8 */ lw     $s0, 0x14($sp)
/* 01BC */ lw     $s1, 0x18($sp)
/* 01C0 */ lw     $s2, 0x1C($sp)
/* 01C4 */ lw     $s3, 0x20($sp)
/* 01C8 */ lw     $s4, 0x24($sp)
/* 01CC */ jr     $ra
/* 01D0 */ addiu  $sp, $sp, 0x70

# export 1
glabel crackbeam_control
/* 01D4 */ lui    $gp, 0x0
/* 01D8 */ ori    $gp, $gp, 0x0
/* 01DC */ nop
/* 01E0 */ addiu  $sp, $sp, -0x40
/* 01E4 */ sw     $s0, 0x1C($sp)
/* 01E8 */ or     $s0, $a0, $zero
/* 01EC */ sw     $ra, 0x24($sp)
/* 01F0 */ sw     $gp, 0x20($sp)
/* 01F4 */ lw     $v1, 0xB8($s0)
/* 01F8 */ addiu  $at, $zero, 0x3
/* 01FC */ lw     $t0, 0x4C($s0)
/* 0200 */ lbu    $v0, 0x18DE($v1)
/* 0204 */ beql   $v0, $at, .L378
/* 0208 */ lw     $ra, 0x24($sp)
/* 020C */ bnel   $v0, $zero, .L250
/* 0210 */ addiu  $at, $zero, 0x1
/* 0214 */ lw     $t9, GOT_bitTableGet($gp)
/* 0218 */ lh     $a0, 0x40($t0)
/* 021C */ sw     $t0, 0x38($sp)
/* 0220 */ jalr   $t9
/* 0224 */ sw     $v1, 0x3C($sp)
/* 0228 */ lw     $gp, 0x20($sp)
/* 022C */ lw     $v1, 0x3C($sp)
/* 0230 */ beqz   $v0, .L374
/* 0234 */ lw     $t0, 0x38($sp)
/* 0238 */ mtc1   $zero, $f4
/* 023C */ addiu  $t6, $zero, 0x1
/* 0240 */ sb     $t6, 0x18DE($v1)
/* 0244 */ andi   $v0, $t6, 0xFF
/* 0248 */ swc1   $f4, 0x18D8($v1)
/* 024C */ addiu  $at, $zero, 0x1
.L250:
/* 0250 */ bnel   $v0, $at, .L340
/* 0254 */ addiu  $at, $zero, 0x2
/* 0258 */ lh     $t7, 0x2C($t0)
/* 025C */ or     $a0, $s0, $zero
/* 0260 */ addiu  $a2, $sp, 0x30
/* 0264 */ sb     $t7, 0x30($sp)
/* 0268 */ lh     $t8, 0x2E($t0)
/* 026C */ sb     $t8, 0x31($sp)
/* 0270 */ lh     $t9, 0x30($t0)
/* 0274 */ sb     $t9, 0x32($sp)
/* 0278 */ lbu    $v0, 0x18DD($v1)
/* 027C */ lw     $t9, GOT_text($gp)
/* 0280 */ lwc1   $f6, 0x18D8($v1)
/* 0284 */ sll    $t1, $v0, 2
/* 0288 */ subu   $t1, $t1, $v0
/* 028C */ sll    $t1, $t1, 2
/* 0290 */ addu   $t1, $t1, $v0
/* 0294 */ sll    $t1, $t1, 2
/* 0298 */ addu   $t1, $t1, $v0
/* 029C */ sll    $t1, $t1, 3
/* 02A0 */ addiu  $t9, $t9, %lo(crackbeam_growCrack)
/* 02A4 */ addu   $a1, $v1, $t1
/* 02A8 */ sw     $v1, 0x3C($sp)
/* 02AC */ or     $a3, $v0, $zero
/* 02B0 */ jalr   $t9
/* 02B4 */ swc1   $f6, 0x10($sp)
/* 02B8 */ lw     $gp, 0x20($sp)
/* 02BC */ beqz   $v0, .L2F0
/* 02C0 */ lw     $v1, 0x3C($sp)
/* 02C4 */ lbu    $t2, 0x18DD($v1)
/* 02C8 */ lbu    $v0, 0x18DC($v1)
/* 02CC */ addiu  $t5, $zero, 0x2
/* 02D0 */ addiu  $t3, $t2, 0x1
/* 02D4 */ andi   $t4, $t3, 0xFF
/* 02D8 */ slt    $at, $t4, $v0
/* 02DC */ bnez   $at, .L2F0
/* 02E0 */ sb     $t3, 0x18DD($v1)
/* 02E4 */ addiu  $t6, $v0, -0x1
/* 02E8 */ sb     $t5, 0x18DE($v1)
/* 02EC */ sb     $t6, 0x18DD($v1)
.L2F0:
/* 02F0 */ lbu    $t7, 0x18DD($v1)
/* 02F4 */ lw     $t9, GOT_data($gp)
/* 02F8 */ lwc1   $f8, 0x18D8($v1)
/* 02FC */ sll    $t8, $t7, 2
/* 0300 */ addiu  $t9, $t9, %lo(data_0)
/* 0304 */ addu   $t1, $t8, $t9
/* 0308 */ lwc1   $f10, 0x0($t1)
/* 030C */ lui    $at, 0x3F80
/* 0310 */ mtc1   $at, $f2
/* 0314 */ add.s  $f16, $f8, $f10
/* 0318 */ swc1   $f16, 0x18D8($v1)
/* 031C */ lwc1   $f0, 0x18D8($v1)
/* 0320 */ c.le.s $f2, $f0
/* 0324 */ nop
/* 0328 */ bc1fl  .L378
/* 032C */ lw     $ra, 0x24($sp)
/* 0330 */ sub.s  $f18, $f0, $f2
/* 0334 */ b      .L374
/* 0338 */ swc1   $f18, 0x18D8($v1)
/* 033C */ addiu  $at, $zero, 0x2
.L340:
/* 0340 */ bnel   $v0, $at, .L378
/* 0344 */ lw     $ra, 0x24($sp)
/* 0348 */ lw     $a1, GOT_D_8008C950($gp)
/* 034C */ lbu    $a0, 0x36($s0)
/* 0350 */ addiu  $t3, $zero, 0x3
/* 0354 */ lbu    $a1, 0x0($a1)
/* 0358 */ subu   $t2, $a0, $a1
/* 035C */ bgez   $t2, .L370
/* 0360 */ subu   $t4, $a0, $a1
/* 0364 */ sb     $zero, 0x36($s0)
/* 0368 */ b      .L374
/* 036C */ sb     $t3, 0x18DE($v1)
.L370:
/* 0370 */ sb     $t4, 0x36($s0)
.L374:
/* 0374 */ lw     $ra, 0x24($sp)
.L378:
/* 0378 */ lw     $s0, 0x1C($sp)
/* 037C */ addiu  $sp, $sp, 0x40
/* 0380 */ jr     $ra
/* 0384 */ nop

# export 2
glabel crackbeam_update
/* 0388 */ sw     $a0, 0x0($sp)
/* 038C */ jr     $ra
/* 0390 */ nop

# export 3
glabel crackbeam_print
/* 0394 */ lui    $gp, 0x0
/* 0398 */ ori    $gp, $gp, 0x0
/* 039C */ nop
/* 03A0 */ addiu  $sp, $sp, -0x40
/* 03A4 */ sw     $s5, 0x34($sp)
/* 03A8 */ sw     $s4, 0x30($sp)
/* 03AC */ sw     $s2, 0x28($sp)
/* 03B0 */ or     $s2, $a0, $zero
/* 03B4 */ or     $s4, $a1, $zero
/* 03B8 */ or     $s5, $a2, $zero
/* 03BC */ sw     $ra, 0x3C($sp)
/* 03C0 */ sw     $gp, 0x38($sp)
/* 03C4 */ sw     $s3, 0x2C($sp)
/* 03C8 */ sw     $s1, 0x24($sp)
/* 03CC */ sw     $s0, 0x20($sp)
/* 03D0 */ lb     $t6, 0x57($sp)
/* 03D4 */ lw     $s3, 0xB8($s2)
/* 03D8 */ or     $a0, $s2, $zero
/* 03DC */ beqz   $t6, .L408
/* 03E0 */ or     $a1, $s4, $zero
/* 03E4 */ lw     $t9, GOT_objDrawModel($gp)
/* 03E8 */ lui    $at, 0x3F80
/* 03EC */ mtc1   $at, $f4
/* 03F0 */ lw     $t7, 0x50($sp)
/* 03F4 */ or     $a2, $s5, $zero
/* 03F8 */ swc1   $f4, 0x14($sp)
/* 03FC */ jalr   $t9
/* 0400 */ sw     $t7, 0x10($sp)
/* 0404 */ lw     $gp, 0x38($sp)
.L408:
/* 0408 */ lbu    $v0, 0x18DE($s3)
/* 040C */ addiu  $at, $zero, 0x1
/* 0410 */ beq    $v0, $at, .L420
/* 0414 */ addiu  $at, $zero, 0x2
/* 0418 */ bnel   $v0, $at, .L47C
/* 041C */ lw     $ra, 0x3C($sp)
.L420:
/* 0420 */ lbu    $t8, 0x18DD($s3)
/* 0424 */ or     $s0, $zero, $zero
/* 0428 */ or     $s1, $s3, $zero
/* 042C */ addiu  $t9, $t8, 0x1
/* 0430 */ blezl  $t9, .L47C
/* 0434 */ lw     $ra, 0x3C($sp)
.L438:
/* 0438 */ lw     $t9, GOT_text($gp)
/* 043C */ lbu    $t0, 0x36($s2)
/* 0440 */ or     $a0, $s2, $zero
/* 0444 */ addiu  $t9, $t9, %lo(crackbeam_drawCrack)
/* 0448 */ or     $a1, $s4, $zero
/* 044C */ or     $a2, $s5, $zero
/* 0450 */ or     $a3, $s1, $zero
/* 0454 */ jalr   $t9
/* 0458 */ sw     $t0, 0x10($sp)
/* 045C */ lbu    $t1, 0x18DD($s3)
/* 0460 */ addiu  $s0, $s0, 0x1
/* 0464 */ addiu  $s1, $s1, 0x1A8
/* 0468 */ addiu  $t2, $t1, 0x1
/* 046C */ slt    $at, $s0, $t2
/* 0470 */ bnez   $at, .L438
/* 0474 */ lw     $gp, 0x38($sp)
/* 0478 */ lw     $ra, 0x3C($sp)
.L47C:
/* 047C */ lw     $s0, 0x20($sp)
/* 0480 */ lw     $s1, 0x24($sp)
/* 0484 */ lw     $s2, 0x28($sp)
/* 0488 */ lw     $s3, 0x2C($sp)
/* 048C */ lw     $s4, 0x30($sp)
/* 0490 */ lw     $s5, 0x34($sp)
/* 0494 */ jr     $ra
/* 0498 */ addiu  $sp, $sp, 0x40

# export 4
glabel crackbeam_free
/* 049C */ lui    $gp, 0x0
/* 04A0 */ ori    $gp, $gp, 0x0
/* 04A4 */ nop
/* 04A8 */ addiu  $sp, $sp, -0x28
/* 04AC */ sw     $ra, 0x24($sp)
/* 04B0 */ sw     $gp, 0x20($sp)
/* 04B4 */ sw     $s2, 0x1C($sp)
/* 04B8 */ sw     $s1, 0x18($sp)
/* 04BC */ sw     $s0, 0x14($sp)
/* 04C0 */ sw     $a1, 0x2C($sp)
/* 04C4 */ lw     $s2, 0xB8($a0)
/* 04C8 */ or     $s0, $zero, $zero
/* 04CC */ lbu    $t6, 0x18DC($s2)
/* 04D0 */ or     $s1, $s2, $zero
/* 04D4 */ blezl  $t6, .L508
/* 04D8 */ lw     $ra, 0x24($sp)
.L4DC:
/* 04DC */ lw     $t9, GOT_mmFree($gp)
/* 04E0 */ lw     $a0, 0x0($s1)
/* 04E4 */ jalr   $t9
/* 04E8 */ nop
/* 04EC */ lbu    $t7, 0x18DC($s2)
/* 04F0 */ addiu  $s0, $s0, 0x1
/* 04F4 */ addiu  $s1, $s1, 0x1A8
/* 04F8 */ slt    $at, $s0, $t7
/* 04FC */ bnez   $at, .L4DC
/* 0500 */ lw     $gp, 0x20($sp)
/* 0504 */ lw     $ra, 0x24($sp)
.L508:
/* 0508 */ lw     $s0, 0x14($sp)
/* 050C */ lw     $s1, 0x18($sp)
/* 0510 */ lw     $s2, 0x1C($sp)
/* 0514 */ jr     $ra
/* 0518 */ addiu  $sp, $sp, 0x28

# export 5
glabel crackbeam_getModelFlags
/* 051C */ sw     $a0, 0x0($sp)
/* 0520 */ or     $v0, $zero, $zero
/* 0524 */ jr     $ra
/* 0528 */ nop

# export 6
glabel crackbeam_getStateSize
/* 052C */ sw     $a0, 0x0($sp)
/* 0530 */ sw     $a1, 0x4($sp)
/* 0534 */ addiu  $v0, $zero, 0x18E0
/* 0538 */ jr     $ra
/* 053C */ nop

# grows a crack along the model's vertices that have a given colour
glabel crackbeam_growCrack
/* 0540 */ lui    $gp, 0x0
/* 0544 */ ori    $gp, $gp, 0x0
/* 0548 */ nop
/* 054C */ addiu  $sp, $sp, -0x8
/* 0550 */ sw     $s0, 0x4($sp)
/* 0554 */ or     $s0, $a2, $zero
/* 0558 */ sw     $a0, 0x8($sp)
/* 055C */ lui    $at, 0x437F
/* 0560 */ mtc1   $at, $f6
/* 0564 */ lwc1   $f4, 0x18($sp)
/* 0568 */ lw     $t2, 0x198($a1)
/* 056C */ addiu  $t7, $zero, 0xFF
/* 0570 */ mul.s  $f8, $f4, $f6
/* 0574 */ slti   $at, $t2, 0x3
/* 0578 */ addiu  $t1, $t2, -0x1
/* 057C */ trunc.w.s $f10, $f8
/* 0580 */ mfc1   $v1, $f10
/* 0584 */ nop
/* 0588 */ or     $v0, $v1, $zero
/* 058C */ bnez   $at, .L678
/* 0590 */ subu   $t0, $t7, $v1
/* 0594 */ beql   $v1, $zero, .L648
/* 0598 */ lw     $t6, 0x0($a1)
/* 059C */ lw     $t8, 0x0($a1)
/* 05A0 */ sll    $v1, $t1, 4
/* 05A4 */ addu   $a0, $t8, $v1
/* 05A8 */ lh     $t9, 0x10($a0)
/* 05AC */ lh     $t6, -0x10($a0)
/* 05B0 */ multu  $t9, $v0
/* 05B4 */ mflo   $t5
/* 05B8 */ nop
/* 05BC */ nop
/* 05C0 */ multu  $t6, $t0
/* 05C4 */ mflo   $t7
/* 05C8 */ addu   $t8, $t5, $t7
/* 05CC */ sra    $t9, $t8, 8
/* 05D0 */ sh     $t9, 0x0($a0)
/* 05D4 */ lw     $t6, 0x0($a1)
/* 05D8 */ addu   $a0, $t6, $v1
/* 05DC */ lh     $t5, 0x12($a0)
/* 05E0 */ lh     $t8, -0xE($a0)
/* 05E4 */ multu  $t5, $v0
/* 05E8 */ mflo   $t7
/* 05EC */ nop
/* 05F0 */ nop
/* 05F4 */ multu  $t8, $t0
/* 05F8 */ mflo   $t9
/* 05FC */ addu   $t6, $t7, $t9
/* 0600 */ sra    $t5, $t6, 8
/* 0604 */ sh     $t5, 0x2($a0)
/* 0608 */ lw     $t8, 0x0($a1)
/* 060C */ addu   $a0, $t8, $v1
/* 0610 */ lh     $t7, 0x14($a0)
/* 0614 */ lh     $t6, -0xC($a0)
/* 0618 */ multu  $t7, $v0
/* 061C */ or     $v0, $zero, $zero
/* 0620 */ mflo   $t9
/* 0624 */ nop
/* 0628 */ nop
/* 062C */ multu  $t6, $t0
/* 0630 */ mflo   $t5
/* 0634 */ addu   $t8, $t9, $t5
/* 0638 */ sra    $t7, $t8, 8
/* 063C */ b      .L930
/* 0640 */ sh     $t7, 0x4($a0)
/* 0644 */ lw     $t6, 0x0($a1)
.L648:
/* 0648 */ sll    $v1, $t1, 4
/* 064C */ addu   $a0, $t6, $v1
/* 0650 */ lh     $t9, 0x10($a0)
/* 0654 */ sh     $t9, 0x0($a0)
/* 0658 */ lw     $t5, 0x0($a1)
/* 065C */ addu   $a0, $t5, $v1
/* 0660 */ lh     $t8, 0x12($a0)
/* 0664 */ sh     $t8, 0x2($a0)
/* 0668 */ lw     $t7, 0x0($a1)
/* 066C */ addu   $a0, $t7, $v1
/* 0670 */ lh     $t6, 0x14($a0)
/* 0674 */ sh     $t6, 0x4($a0)
.L678:
/* 0678 */ lw     $t9, 0x8($sp)
/* 067C */ sll    $t8, $a3, 2
/* 0680 */ lw     $a0, 0x1A0($a1)
/* 0684 */ lw     $t5, 0x7C($t9)
/* 0688 */ addiu  $t6, $a0, 0x1
/* 068C */ addu   $t7, $t5, $t8
/* 0690 */ lw     $v0, 0x0($t7)
/* 0694 */ beqz   $a0, .L6A4
/* 0698 */ lw     $v1, 0x0($v0)
/* 069C */ sw     $t6, 0x1A0($a1)
/* 06A0 */ or     $a0, $t6, $zero
.L6A4:
/* 06A4 */ lh     $v0, 0x62($v1)
/* 06A8 */ slt    $at, $a0, $v0
/* 06AC */ bnel   $at, $zero, .L6C0
/* 06B0 */ lw     $t9, 0x4($v1)
/* 06B4 */ b      .L930
/* 06B8 */ addiu  $v0, $zero, 0x1
/* 06BC */ lw     $t9, 0x4($v1)
.L6C0:
/* 06C0 */ sll    $t5, $a0, 4
/* 06C4 */ lbu    $t7, 0x0($s0)
/* 06C8 */ addu   $a2, $t9, $t5
/* 06CC */ lbu    $t8, 0xC($a2)
/* 06D0 */ lw     $a3, 0x0($a1)
/* 06D4 */ slt    $at, $a0, $v0
/* 06D8 */ bne    $t8, $t7, .L700
/* 06DC */ nop
/* 06E0 */ lbu    $t6, 0xD($a2)
/* 06E4 */ lbu    $t9, 0x1($s0)
/* 06E8 */ bne    $t6, $t9, .L700
/* 06EC */ nop
/* 06F0 */ lbu    $t5, 0xE($a2)
/* 06F4 */ lbu    $t8, 0x2($s0)
/* 06F8 */ beql   $t5, $t8, .L758
/* 06FC */ lw     $t5, 0x1A0($a1)
.L700:
/* 0700 */ beqz   $at, .L754
/* 0704 */ addiu  $t7, $a0, 0x1
.L708:
/* 0708 */ sw     $t7, 0x1A0($a1)
/* 070C */ lbu    $t9, 0x0($s0)
/* 0710 */ lbu    $t6, 0x1C($a2)
/* 0714 */ addiu  $a2, $a2, 0x10
/* 0718 */ bnel   $t6, $t9, .L744
/* 071C */ lw     $a0, 0x1A0($a1)
/* 0720 */ lbu    $t5, 0xD($a2)
/* 0724 */ lbu    $t8, 0x1($s0)
/* 0728 */ bnel   $t5, $t8, .L744
/* 072C */ lw     $a0, 0x1A0($a1)
/* 0730 */ lbu    $t7, 0xE($a2)
/* 0734 */ lbu    $t6, 0x2($s0)
/* 0738 */ beql   $t7, $t6, .L758
/* 073C */ lw     $t5, 0x1A0($a1)
/* 0740 */ lw     $a0, 0x1A0($a1)
.L744:
/* 0744 */ lh     $t9, 0x62($v1)
/* 0748 */ slt    $at, $a0, $t9
/* 074C */ bnel   $at, $zero, .L708
/* 0750 */ addiu  $t7, $a0, 0x1
.L754:
/* 0754 */ lw     $t5, 0x1A0($a1)
.L758:
/* 0758 */ lh     $t8, 0x62($v1)
/* 075C */ slt    $at, $t5, $t8
/* 0760 */ bnel   $at, $zero, .L774
/* 0764 */ lw     $t6, 0x198($a1)
/* 0768 */ b      .L930
/* 076C */ addiu  $v0, $zero, 0x1
/* 0770 */ lw     $t6, 0x198($a1)
.L774:
/* 0774 */ lw     $t7, 0x0($a1)
/* 0778 */ addiu  $t4, $zero, 0xFF
/* 077C */ sll    $t9, $t6, 4
/* 0780 */ addu   $t5, $t7, $t9
/* 0784 */ sb     $t4, 0xC($t5)
/* 0788 */ lw     $t6, 0x198($a1)
/* 078C */ lw     $t8, 0x0($a1)
/* 0790 */ sll    $t7, $t6, 4
/* 0794 */ addu   $t9, $t8, $t7
/* 0798 */ sb     $t4, 0xD($t9)
/* 079C */ lw     $t6, 0x198($a1)
/* 07A0 */ lw     $t5, 0x0($a1)
/* 07A4 */ sll    $t8, $t6, 4
/* 07A8 */ addu   $t7, $t5, $t8
/* 07AC */ sb     $t4, 0xE($t7)
/* 07B0 */ lw     $t6, 0x198($a1)
/* 07B4 */ lw     $t9, 0x0($a1)
/* 07B8 */ sll    $t5, $t6, 4
/* 07BC */ addu   $t8, $t9, $t5
/* 07C0 */ sb     $zero, 0xF($t8)
/* 07C4 */ lh     $t7, 0x0($a3)
/* 07C8 */ lh     $v0, 0x0($a2)
/* 07CC */ lh     $t5, 0x2($a3)
/* 07D0 */ lh     $t0, 0x2($a2)
/* 07D4 */ subu   $t6, $v0, $t7
/* 07D8 */ sll    $t9, $t6, 1
/* 07DC */ lh     $t6, 0x4($a3)
/* 07E0 */ lh     $t3, 0x4($a2)
/* 07E4 */ lw     $t2, 0x198($a1)
/* 07E8 */ addu   $v1, $v0, $t9
/* 07EC */ subu   $t8, $t0, $t5
/* 07F0 */ subu   $t9, $t3, $t6
/* 07F4 */ sll    $t7, $t8, 1
/* 07F8 */ sll    $t5, $t9, 1
/* 07FC */ slti   $at, $t2, 0x2
/* 0800 */ addu   $a0, $t0, $t7
/* 0804 */ bnez   $at, .L890
/* 0808 */ addu   $t1, $t3, $t5
/* 080C */ lw     $t8, 0x0($a1)
/* 0810 */ sll    $t7, $t2, 4
/* 0814 */ addu   $v0, $t8, $t7
/* 0818 */ lh     $t6, -0x10($v0)
/* 081C */ sh     $t6, 0x0($v0)
/* 0820 */ lw     $t5, 0x198($a1)
/* 0824 */ lw     $t9, 0x0($a1)
/* 0828 */ sll    $t8, $t5, 4
/* 082C */ addu   $v0, $t9, $t8
/* 0830 */ lh     $t7, -0xE($v0)
/* 0834 */ sh     $t7, 0x2($v0)
/* 0838 */ lw     $t5, 0x198($a1)
/* 083C */ lw     $t6, 0x0($a1)
/* 0840 */ sll    $t9, $t5, 4
/* 0844 */ addu   $v0, $t6, $t9
/* 0848 */ lh     $t8, -0xC($v0)
/* 084C */ sh     $t8, 0x4($v0)
/* 0850 */ lw     $t5, 0x198($a1)
/* 0854 */ lw     $t7, 0x0($a1)
/* 0858 */ sll    $t6, $t5, 4
/* 085C */ addu   $t9, $t7, $t6
/* 0860 */ sh     $v1, 0x10($t9)
/* 0864 */ lw     $t5, 0x198($a1)
/* 0868 */ lw     $t8, 0x0($a1)
/* 086C */ sll    $t7, $t5, 4
/* 0870 */ addu   $t6, $t8, $t7
/* 0874 */ sh     $a0, 0x12($t6)
/* 0878 */ lw     $t5, 0x198($a1)
/* 087C */ lw     $t9, 0x0($a1)
/* 0880 */ sll    $t8, $t5, 4
/* 0884 */ addu   $t7, $t9, $t8
/* 0888 */ b      .L8C8
/* 088C */ sh     $t1, 0x14($t7)
.L890:
/* 0890 */ lw     $t6, 0x0($a1)
/* 0894 */ sll    $t5, $t2, 4
/* 0898 */ addu   $t9, $t6, $t5
/* 089C */ sh     $v1, 0x0($t9)
/* 08A0 */ lw     $t7, 0x198($a1)
/* 08A4 */ lw     $t8, 0x0($a1)
/* 08A8 */ sll    $t6, $t7, 4
/* 08AC */ addu   $t5, $t8, $t6
/* 08B0 */ sh     $a0, 0x2($t5)
/* 08B4 */ lw     $t7, 0x198($a1)
/* 08B8 */ lw     $t9, 0x0($a1)
/* 08BC */ sll    $t8, $t7, 4
/* 08C0 */ addu   $t6, $t9, $t8
/* 08C4 */ sh     $t1, 0x4($t6)
.L8C8:
/* 08C8 */ lw     $t2, 0x198($a1)
/* 08CC */ or     $v0, $zero, $zero
/* 08D0 */ slti   $at, $t2, 0x2
/* 08D4 */ bnel   $at, $zero, .L92C
/* 08D8 */ addiu  $t7, $t2, 0x1
/* 08DC */ lw     $t5, 0x19C($a1)
/* 08E0 */ sll    $t7, $t5, 4
/* 08E4 */ addu   $t9, $a1, $t7
/* 08E8 */ sb     $zero, 0x9($t9)
/* 08EC */ lw     $t5, 0x19C($a1)
/* 08F0 */ lw     $t8, 0x198($a1)
/* 08F4 */ sll    $t7, $t5, 4
/* 08F8 */ addu   $t9, $a1, $t7
/* 08FC */ addiu  $t6, $t8, -0x1
/* 0900 */ sb     $t6, 0xA($t9)
/* 0904 */ lw     $t5, 0x19C($a1)
/* 0908 */ lw     $t8, 0x198($a1)
/* 090C */ sll    $t7, $t5, 4
/* 0910 */ addu   $t6, $a1, $t7
/* 0914 */ sb     $t8, 0xB($t6)
/* 0918 */ lw     $t9, 0x19C($a1)
/* 091C */ lw     $t2, 0x198($a1)
/* 0920 */ addiu  $t5, $t9, 0x1
/* 0924 */ sw     $t5, 0x19C($a1)
/* 0928 */ addiu  $t7, $t2, 0x1
.L92C:
/* 092C */ sw     $t7, 0x198($a1)
.L930:
/* 0930 */ lw     $s0, 0x4($sp)
/* 0934 */ jr     $ra
/* 0938 */ addiu  $sp, $sp, 0x8

# draws the triangles of the crack with a given alpha
glabel crackbeam_drawCrack
/* 093C */ lui    $gp, 0x0
/* 0940 */ ori    $gp, $gp, 0x0
/* 0944 */ nop
/* 0948 */ addiu  $sp, $sp, -0x30
/* 094C */ sw     $s0, 0x24($sp)
/* 0950 */ sw     $a2, 0x38($sp)
/* 0954 */ or     $a2, $a0, $zero
/* 0958 */ or     $s0, $a1, $zero
/* 095C */ sw     $ra, 0x2C($sp)
/* 0960 */ sw     $gp, 0x28($sp)
/* 0964 */ sw     $a0, 0x30($sp)
/* 0968 */ sw     $a3, 0x3C($sp)
/* 096C */ lw     $t9, GOT_camPushTransform($gp)
/* 0970 */ mtc1   $zero, $f4
/* 0974 */ or     $a0, $s0, $zero
/* 0978 */ lw     $a1, 0x38($sp)
/* 097C */ lui    $a3, 0x3F80
/* 0980 */ sw     $zero, 0x14($sp)
/* 0984 */ jalr   $t9
/* 0988 */ swc1   $f4, 0x10($sp)
/* 098C */ lw     $gp, 0x28($sp)
/* 0990 */ lbu    $t6, 0x43($sp)
/* 0994 */ or     $a0, $s0, $zero
/* 0998 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 099C */ addiu  $a1, $zero, 0xFF
/* 09A0 */ addiu  $a2, $zero, 0xFF
/* 09A4 */ addiu  $a3, $zero, 0xFF
/* 09A8 */ jalr   $t9
/* 09AC */ sw     $t6, 0x10($sp)
/* 09B0 */ lw     $gp, 0x28($sp)
/* 09B4 */ lui    $a3, 0x8000
/* 09B8 */ addiu  $t7, $zero, 0x1
/* 09BC */ lw     $t9, GOT_texSetup($gp)
/* 09C0 */ sw     $t7, 0x18($sp)
/* 09C4 */ ori    $a3, $a3, 0x12
/* 09C8 */ or     $a0, $s0, $zero
/* 09CC */ or     $a1, $zero, $zero
/* 09D0 */ or     $a2, $zero, $zero
/* 09D4 */ sw     $zero, 0x10($sp)
/* 09D8 */ jalr   $t9
/* 09DC */ sw     $zero, 0x14($sp)
/* 09E0 */ lw     $gp, 0x28($sp)
/* 09E4 */ lw     $t0, 0x3C($sp)
/* 09E8 */ lw     $v1, 0x0($s0)
/* 09EC */ lui    $at, 0x100
/* 09F0 */ addiu  $t8, $v1, 0x8
/* 09F4 */ sw     $t8, 0x0($s0)
/* 09F8 */ lw     $a3, 0x198($t0)
/* 09FC */ andi   $t9, $a3, 0xFF
/* 0A00 */ sll    $t1, $t9, 12
/* 0A04 */ andi   $t3, $a3, 0x7F
/* 0A08 */ sll    $t4, $t3, 1
/* 0A0C */ or     $t2, $t1, $at
/* 0A10 */ or     $t5, $t2, $t4
/* 0A14 */ sw     $t5, 0x0($v1)
/* 0A18 */ lw     $t6, 0x0($t0)
/* 0A1C */ lui    $at, 0x8000
/* 0A20 */ addu   $t7, $t6, $at
/* 0A24 */ sw     $t7, 0x4($v1)
/* 0A28 */ lw     $t9, GOT_dlTriangles($gp)
/* 0A2C */ or     $a0, $s0, $zero
/* 0A30 */ addiu  $a1, $t0, 0x8
/* 0A34 */ jalr   $t9
/* 0A38 */ lw     $a2, 0x19C($t0)
/* 0A3C */ lw     $gp, 0x28($sp)
/* 0A40 */ lw     $ra, 0x2C($sp)
/* 0A44 */ lw     $s0, 0x24($sp)
/* 0A48 */ addiu  $sp, $sp, 0x30
/* 0A4C */ jr     $ra
/* 0A50 */ nop
/* 0A54 */ nop
/* 0A58 */ nop
/* 0A5C */ nop

dll_rodata
ro_0:
    .asciz "init"
    .balign 4
    .asciz "%i r %i g %i b %i \n"
    .balign 4
    .asciz " Beam Cont %i "
    .balign 4
    .asciz " Add vtx %i vertno %i  "
    .balign 4
    .asciz "%i x %i y %i z %i \n"
    .balign 4
    .asciz " Add polys %i "
    .balign 4
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x3F800000  # 1f
    .word 0x3E4CCCCD  # 0.2f
    .word 0x3F800000  # 1f
    .word 0x3F800000  # 1f
    .word 0x3F800000  # 1f
    .word 0x3F800000  # 1f
    .word 0x3F800000  # 1f
    .word 0x3F800000  # 1f
    .word 0x3F800000  # 1f
    .word 0x3F800000  # 1f
    .word 0x3F800000  # 1f
    .word 0x3F800000  # 1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
