# DLL 669 (id 0x81CC): DBExpWall (objects: DBExpWall)
# text 0x19A0, rodata 0x120, data 0x320, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DBExpWall_ctor
dll_dtor   DBExpWall_dtor
dll_export DBExpWall_setup  # 0
dll_export DBExpWall_control  # 1
dll_export DBExpWall_update  # 2
dll_export DBExpWall_print  # 3
dll_export DBExpWall_free  # 4
dll_export DBExpWall_getModelFlags  # 5
dll_export DBExpWall_getStateSize  # 6
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import bitTableGet, 0x14
got_import mmAlloc, 0x18
got_import bcopy, 0x1C
got_import joyGetPressed, 0x20
got_import bitTableSet, 0x24
got_import D_8008C950, 0x28
got_import D_8008C958, 0x2C
got_import objDrawModel, 0x30
got_import objFreeObjectType, 0x34
got_import vec3fRotate, 0x38
got_import sqrtf, 0x3C
got_import guNormalize, 0x40
got_import mathRnd, 0x44
got_import camPushTransform, 0x48
got_import dlSetPrimColour, 0x4C
got_import texSetup, 0x50
got_import dlTriangles, 0x54
got_import objGetGroup, 0x58
dll_gp_relocs
    .word DBExpWall_setup
    .word DBExpWall_control
    .word DBExpWall_movePiece
    .word DBExpWall_print
    .word DBExpWall_free
    .word DBExpWall_initPiece
    .word DBExpWall_initPieces
    .word DBExpWall_growCrack
    .word DBExpWall_drawCrack
    .word DBExpWall_collectPieces
dll_data_relocs
dll_got_end

dll_text

glabel DBExpWall_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBExpWall_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBExpWall_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x68
/* 0028 */ sw     $s1, 0x1C($sp)
/* 002C */ sw     $s0, 0x18($sp)
/* 0030 */ or     $s0, $a0, $zero
/* 0034 */ or     $s1, $a2, $zero
/* 0038 */ sw     $ra, 0x34($sp)
/* 003C */ sw     $gp, 0x30($sp)
/* 0040 */ sw     $s5, 0x2C($sp)
/* 0044 */ sw     $s4, 0x28($sp)
/* 0048 */ sw     $s3, 0x24($sp)
/* 004C */ sw     $s2, 0x20($sp)
/* 0050 */ sw     $a1, 0x6C($sp)
/* 0054 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0058 */ or     $a0, $s0, $zero
/* 005C */ addiu  $a1, $zero, 0x23
/* 0060 */ jalr   $t9
/* 0064 */ nop
/* 0068 */ lw     $v1, 0x6C($sp)
/* 006C */ lw     $gp, 0x30($sp)
/* 0070 */ lw     $s5, 0xB8($s0)
/* 0074 */ lbu    $v0, 0x18($v1)
/* 0078 */ addiu  $t6, $zero, 0x1
/* 007C */ bnel   $v0, $zero, .L90
/* 0080 */ sb     $v0, 0x1F80($s5)
/* 0084 */ b      .L90
/* 0088 */ sb     $t6, 0x1F80($s5)
/* 008C */ sb     $v0, 0x1F80($s5)
.L90:
/* 0090 */ lw     $t9, GOT_bitTableGet($gp)
/* 0094 */ lh     $a0, 0x3E($v1)
/* 0098 */ jalr   $t9
/* 009C */ nop
/* 00A0 */ beqz   $v0, .L1B0
/* 00A4 */ lw     $gp, 0x30($sp)
/* 00A8 */ lw     $a3, 0x6C($sp)
/* 00AC */ lhu    $t7, 0x38($a3)
/* 00B0 */ bnez   $t7, .L278
/* 00B4 */ nop
/* 00B8 */ lw     $t8, GOT_data($gp)
/* 00BC */ addiu  $a2, $zero, 0x2
/* 00C0 */ lbu    $t8, %lo(data_2E0)($t8)
/* 00C4 */ bne    $a2, $t8, .L278
/* 00C8 */ nop
/* 00CC */ lw     $t9, 0x14($a3)
/* 00D0 */ lw     $a1, GOT_data($gp)
/* 00D4 */ or     $a0, $zero, $zero
/* 00D8 */ mtc1   $t9, $f4
/* 00DC */ addiu  $a1, $a1, %lo(data_2D0)
/* 00E0 */ bgez   $t9, .LF8
/* 00E4 */ cvt.s.w $f0, $f4
/* 00E8 */ lui    $at, 0x4F80
/* 00EC */ mtc1   $at, $f6
/* 00F0 */ nop
/* 00F4 */ add.s  $f0, $f0, $f6
.LF8:
/* 00F8 */ lwc1   $f8, 0x0($a1)
/* 00FC */ c.eq.s $f0, $f8
/* 0100 */ nop
/* 0104 */ bc1t   .L134
/* 0108 */ addiu  $v0, $a0, 0x1
.L10C:
/* 010C */ sll    $t0, $v0, 2
/* 0110 */ addu   $t1, $a1, $t0
/* 0114 */ lwc1   $f10, 0x0($t1)
/* 0118 */ or     $a0, $v0, $zero
/* 011C */ c.eq.s $f0, $f10
/* 0120 */ nop
/* 0124 */ bc1t   .L134
/* 0128 */ nop
/* 012C */ bnel   $v0, $a2, .L10C
/* 0130 */ addiu  $v0, $a0, 0x1
.L134:
/* 0134 */ beq    $a0, $a2, .L278
/* 0138 */ nop
/* 013C */ lbu    $t2, 0x1F80($s5)
/* 0140 */ or     $s2, $zero, $zero
/* 0144 */ or     $v0, $s5, $zero
/* 0148 */ blez   $t2, .L278
/* 014C */ sll    $t3, $a0, 2
/* 0150 */ subu   $t3, $t3, $a0
/* 0154 */ sll    $t3, $t3, 2
/* 0158 */ lw     $t4, GOT_data($gp)
/* 015C */ subu   $t3, $t3, $a0
/* 0160 */ sll    $t3, $t3, 2
/* 0164 */ addu   $t3, $t3, $a0
/* 0168 */ sll    $t3, $t3, 2
/* 016C */ addiu  $t4, $t4, %lo(data_0)
/* 0170 */ addu   $v1, $t3, $t4
/* 0174 */ lwc1   $f16, 0x0($v1)
.L178:
/* 0178 */ addiu  $s2, $s2, 0x1
/* 017C */ addiu  $v0, $v0, 0x70
/* 0180 */ swc1   $f16, -0x24($v0)
/* 0184 */ lwc1   $f18, 0x4($v1)
/* 0188 */ addiu  $v1, $v1, 0xC
/* 018C */ swc1   $f18, -0x20($v0)
/* 0190 */ lwc1   $f4, -0x4($v1)
/* 0194 */ swc1   $f4, -0x1C($v0)
/* 0198 */ lbu    $t5, 0x1F80($s5)
/* 019C */ slt    $at, $s2, $t5
/* 01A0 */ bnel   $at, $zero, .L178
/* 01A4 */ lwc1   $f16, 0x0($v1)
/* 01A8 */ b      .L278
/* 01AC */ nop
.L1B0:
/* 01B0 */ bnez   $s1, .L278
/* 01B4 */ sb     $zero, 0x1F81($s5)
/* 01B8 */ lw     $v0, 0x6C($sp)
/* 01BC */ addiu  $t9, $zero, 0xFF
/* 01C0 */ addiu  $t0, $zero, 0xFF
/* 01C4 */ lh     $t6, 0x20($v0)
/* 01C8 */ addiu  $t1, $zero, 0xFF
/* 01CC */ addiu  $t2, $zero, 0xFF
/* 01D0 */ sh     $t6, 0x48($sp)
/* 01D4 */ lh     $t7, 0x22($v0)
/* 01D8 */ or     $s2, $zero, $zero
/* 01DC */ or     $s1, $s5, $zero
/* 01E0 */ sh     $t7, 0x4A($sp)
/* 01E4 */ lh     $t8, 0x24($v0)
/* 01E8 */ sb     $t2, 0x57($sp)
/* 01EC */ sb     $t1, 0x56($sp)
/* 01F0 */ sb     $t0, 0x55($sp)
/* 01F4 */ sb     $t9, 0x54($sp)
/* 01F8 */ sh     $t8, 0x4C($sp)
/* 01FC */ lbu    $t3, 0x1F80($s5)
/* 0200 */ addiu  $s0, $s5, 0x690
/* 0204 */ addiu  $s4, $sp, 0x48
/* 0208 */ blez   $t3, .L26C
/* 020C */ addiu  $s3, $zero, 0x1
.L210:
/* 0210 */ sw     $zero, 0x830($s1)
/* 0214 */ sb     $zero, 0x834($s1)
/* 0218 */ lw     $t9, GOT_mmAlloc($gp)
/* 021C */ addiu  $a0, $zero, 0x1E0
/* 0220 */ addiu  $a1, $zero, 0x1A
/* 0224 */ jalr   $t9
/* 0228 */ or     $a2, $zero, $zero
/* 022C */ lw     $gp, 0x30($sp)
/* 0230 */ sw     $v0, 0x0($s0)
/* 0234 */ sw     $zero, 0x19C($s0)
/* 0238 */ sw     $s3, 0x198($s0)
/* 023C */ lw     $t9, GOT_bcopy($gp)
/* 0240 */ or     $a0, $s4, $zero
/* 0244 */ or     $a1, $v0, $zero
/* 0248 */ jalr   $t9
/* 024C */ addiu  $a2, $zero, 0x10
/* 0250 */ lbu    $t4, 0x1F80($s5)
/* 0254 */ addiu  $s2, $s2, 0x1
/* 0258 */ addiu  $s1, $s1, 0x1A8
/* 025C */ slt    $at, $s2, $t4
/* 0260 */ addiu  $s0, $s0, 0x1A8
/* 0264 */ bnez   $at, .L210
/* 0268 */ lw     $gp, 0x30($sp)
.L26C:
/* 026C */ mtc1   $zero, $f6
/* 0270 */ nop
/* 0274 */ swc1   $f6, 0x1F7C($s5)
.L278:
/* 0278 */ lw     $t9, GOT_bitTableGet($gp)
/* 027C */ lw     $a3, 0x6C($sp)
/* 0280 */ jalr   $t9
/* 0284 */ lh     $a0, 0x3E($a3)
/* 0288 */ beqz   $v0, .L29C
/* 028C */ lw     $gp, 0x30($sp)
/* 0290 */ addiu  $t5, $zero, 0x4
/* 0294 */ b      .L2A4
/* 0298 */ sb     $t5, 0x1F91($s5)
.L29C:
/* 029C */ addiu  $t6, $zero, 0x3
/* 02A0 */ sb     $t6, 0x1F91($s5)
.L2A4:
/* 02A4 */ lw     $ra, 0x34($sp)
/* 02A8 */ lw     $s0, 0x18($sp)
/* 02AC */ lw     $s1, 0x1C($sp)
/* 02B0 */ lw     $s2, 0x20($sp)
/* 02B4 */ lw     $s3, 0x24($sp)
/* 02B8 */ lw     $s4, 0x28($sp)
/* 02BC */ lw     $s5, 0x2C($sp)
/* 02C0 */ jr     $ra
/* 02C4 */ addiu  $sp, $sp, 0x68

# export 1
glabel DBExpWall_control
/* 02C8 */ lui    $gp, 0x0
/* 02CC */ ori    $gp, $gp, 0x0
/* 02D0 */ nop
/* 02D4 */ addiu  $sp, $sp, -0x30
/* 02D8 */ sw     $s0, 0x18($sp)
/* 02DC */ or     $s0, $a0, $zero
/* 02E0 */ sw     $ra, 0x2C($sp)
/* 02E4 */ sw     $gp, 0x28($sp)
/* 02E8 */ sw     $s3, 0x24($sp)
/* 02EC */ sw     $s2, 0x20($sp)
/* 02F0 */ sw     $s1, 0x1C($sp)
/* 02F4 */ lw     $s2, 0xB8($s0)
/* 02F8 */ addiu  $at, $zero, 0x4
/* 02FC */ or     $s3, $zero, $zero
/* 0300 */ lbu    $v0, 0x1F91($s2)
/* 0304 */ lw     $s1, 0x4C($s0)
/* 0308 */ beq    $v0, $at, .L550
/* 030C */ addiu  $at, $zero, 0x3
/* 0310 */ bne    $v0, $at, .L31C
/* 0314 */ nop
/* 0318 */ sb     $zero, 0x1F91($s2)
.L31C:
/* 031C */ lw     $t9, GOT_joyGetPressed($gp)
/* 0320 */ or     $a0, $zero, $zero
/* 0324 */ jalr   $t9
/* 0328 */ nop
/* 032C */ andi   $t6, $v0, 0x4000
/* 0330 */ beqz   $t6, .L350
/* 0334 */ lw     $gp, 0x28($sp)
/* 0338 */ lw     $t9, GOT_bitTableSet($gp)
/* 033C */ lh     $a0, 0x40($s1)
/* 0340 */ addiu  $a1, $zero, 0x1
/* 0344 */ jalr   $t9
/* 0348 */ nop
/* 034C */ lw     $gp, 0x28($sp)
.L350:
/* 0350 */ lbu    $v0, 0x1F91($s2)
/* 0354 */ bnel   $v0, $zero, .L38C
/* 0358 */ addiu  $at, $zero, 0x1
/* 035C */ lw     $t9, GOT_bitTableGet($gp)
/* 0360 */ lh     $a0, 0x40($s1)
/* 0364 */ jalr   $t9
/* 0368 */ nop
/* 036C */ beqz   $v0, .L550
/* 0370 */ lw     $gp, 0x28($sp)
/* 0374 */ mtc1   $zero, $f4
/* 0378 */ addiu  $t7, $zero, 0x1
/* 037C */ sb     $t7, 0x1F91($s2)
/* 0380 */ andi   $v0, $t7, 0xFF
/* 0384 */ swc1   $f4, 0x1F7C($s2)
/* 0388 */ addiu  $at, $zero, 0x1
.L38C:
/* 038C */ bne    $v0, $at, .L49C
/* 0390 */ addiu  $t8, $zero, 0xFF
/* 0394 */ lbu    $v0, 0x1F81($s2)
/* 0398 */ lw     $t9, GOT_text($gp)
/* 039C */ or     $a0, $s0, $zero
/* 03A0 */ sll    $t8, $v0, 2
/* 03A4 */ subu   $t8, $t8, $v0
/* 03A8 */ sll    $t8, $t8, 2
/* 03AC */ addu   $t8, $t8, $v0
/* 03B0 */ sll    $t8, $t8, 2
/* 03B4 */ addu   $t8, $t8, $v0
/* 03B8 */ sll    $t8, $t8, 3
/* 03BC */ addu   $a1, $s2, $t8
/* 03C0 */ addiu  $t9, $t9, %lo(DBExpWall_growCrack)
/* 03C4 */ addiu  $a1, $a1, 0x690
/* 03C8 */ lw     $a3, 0x1F7C($s2)
/* 03CC */ jalr   $t9
/* 03D0 */ or     $a2, $v0, $zero
/* 03D4 */ beqz   $v0, .L450
/* 03D8 */ lw     $gp, 0x28($sp)
/* 03DC */ lbu    $t9, 0x1F81($s2)
/* 03E0 */ lbu    $v0, 0x1F80($s2)
/* 03E4 */ addiu  $t0, $t9, 0x1
/* 03E8 */ andi   $v1, $t0, 0xFF
/* 03EC */ addiu  $t1, $v1, 0x1
/* 03F0 */ bne    $v0, $t1, .L418
/* 03F4 */ sb     $t0, 0x1F81($s2)
/* 03F8 */ lw     $t9, GOT_bitTableSet($gp)
/* 03FC */ lh     $a0, 0x3E($s1)
/* 0400 */ addiu  $a1, $zero, 0x1
/* 0404 */ jalr   $t9
/* 0408 */ nop
/* 040C */ lw     $gp, 0x28($sp)
/* 0410 */ lbu    $v1, 0x1F81($s2)
/* 0414 */ lbu    $v0, 0x1F80($s2)
.L418:
/* 0418 */ slt    $at, $v1, $v0
/* 041C */ bnez   $at, .L450
/* 0420 */ addiu  $t2, $zero, 0x2
/* 0424 */ lw     $t9, GOT_text($gp)
/* 0428 */ addiu  $t3, $v0, -0x1
/* 042C */ sb     $t2, 0x1F91($s2)
/* 0430 */ addiu  $t9, $t9, %lo(DBExpWall_initPieces)
/* 0434 */ sb     $t3, 0x1F81($s2)
/* 0438 */ or     $a0, $s0, $zero
/* 043C */ or     $a1, $s1, $zero
/* 0440 */ or     $a2, $zero, $zero
/* 0444 */ jalr   $t9
/* 0448 */ or     $a3, $s2, $zero
/* 044C */ lw     $gp, 0x28($sp)
.L450:
/* 0450 */ lbu    $t4, 0x1F81($s2)
/* 0454 */ lw     $t6, GOT_data($gp)
/* 0458 */ lwc1   $f6, 0x1F7C($s2)
/* 045C */ sll    $t5, $t4, 2
/* 0460 */ addiu  $t6, $t6, %lo(data_2E4)
/* 0464 */ addu   $t7, $t5, $t6
/* 0468 */ lwc1   $f8, 0x0($t7)
/* 046C */ lui    $at, 0x3F80
/* 0470 */ mtc1   $at, $f2
/* 0474 */ add.s  $f10, $f6, $f8
/* 0478 */ swc1   $f10, 0x1F7C($s2)
/* 047C */ lwc1   $f0, 0x1F7C($s2)
/* 0480 */ c.le.s $f2, $f0
/* 0484 */ nop
/* 0488 */ bc1fl  .L554
/* 048C */ lw     $ra, 0x2C($sp)
/* 0490 */ sub.s  $f16, $f0, $f2
/* 0494 */ b      .L550
/* 0498 */ swc1   $f16, 0x1F7C($s2)
.L49C:
/* 049C */ sb     $t8, 0x36($s0)
/* 04A0 */ lbu    $v0, 0x1F80($s2)
/* 04A4 */ or     $s0, $s2, $zero
/* 04A8 */ or     $s1, $zero, $zero
/* 04AC */ blez   $v0, .L500
/* 04B0 */ nop
.L4B4:
/* 04B4 */ lbu    $t9, 0x1F82($s0)
/* 04B8 */ sll    $t0, $s1, 3
/* 04BC */ subu   $t0, $t0, $s1
/* 04C0 */ beql   $t9, $zero, .L4F4
/* 04C4 */ addiu  $s1, $s1, 0x1
/* 04C8 */ lw     $t9, GOT_text($gp)
/* 04CC */ sll    $t0, $t0, 4
/* 04D0 */ addu   $a0, $s2, $t0
/* 04D4 */ addiu  $t9, $t9, %lo(DBExpWall_movePiece)
/* 04D8 */ jalr   $t9
/* 04DC */ addiu  $a1, $s0, 0x1F82
/* 04E0 */ lbu    $t1, 0x1F82($s0)
/* 04E4 */ lw     $gp, 0x28($sp)
/* 04E8 */ lbu    $v0, 0x1F80($s2)
/* 04EC */ addu   $s3, $s3, $t1
/* 04F0 */ addiu  $s1, $s1, 0x1
.L4F4:
/* 04F4 */ slt    $at, $s1, $v0
/* 04F8 */ bnez   $at, .L4B4
/* 04FC */ addiu  $s0, $s0, 0x1
.L500:
/* 0500 */ bnez   $s3, .L510
/* 0504 */ addiu  $t2, $zero, 0x4
/* 0508 */ sb     $t2, 0x1F91($s2)
/* 050C */ lbu    $v0, 0x1F80($s2)
.L510:
/* 0510 */ sll    $t3, $v0, 1
/* 0514 */ bnel   $s3, $t3, .L554
/* 0518 */ lw     $ra, 0x2C($sp)
/* 051C */ lw     $t4, GOT_data($gp)
/* 0520 */ addiu  $at, $zero, 0x3
/* 0524 */ addiu  $t5, $zero, 0x4
/* 0528 */ lbu    $t4, %lo(data_2E0)($t4)
/* 052C */ bnel   $t4, $at, .L554
/* 0530 */ lw     $ra, 0x2C($sp)
/* 0534 */ blez   $v0, .L54C
/* 0538 */ or     $s1, $zero, $zero
/* 053C */ addiu  $s1, $s1, 0x1
.L540:
/* 0540 */ slt    $at, $s1, $v0
/* 0544 */ bnel   $at, $zero, .L540
/* 0548 */ addiu  $s1, $s1, 0x1
.L54C:
/* 054C */ sb     $t5, 0x1F91($s2)
.L550:
/* 0550 */ lw     $ra, 0x2C($sp)
.L554:
/* 0554 */ lw     $s0, 0x18($sp)
/* 0558 */ lw     $s1, 0x1C($sp)
/* 055C */ lw     $s2, 0x20($sp)
/* 0560 */ lw     $s3, 0x24($sp)
/* 0564 */ jr     $ra
/* 0568 */ addiu  $sp, $sp, 0x30

# moves and turns one piece, bounces it on the floor, fades it at the end of its time
glabel DBExpWall_movePiece
/* 056C */ lui    $gp, 0x0
/* 0570 */ ori    $gp, $gp, 0x0
/* 0574 */ nop
/* 0578 */ lw     $v0, 0x60($a0)
/* 057C */ addiu  $at, $zero, -0x1
/* 0580 */ beql   $v0, $at, .L5D0
/* 0584 */ lbu    $t1, 0x0($a1)
/* 0588 */ lw     $t7, GOT_D_8008C950($gp)
/* 058C */ lw     $t6, 0x5C($a0)
/* 0590 */ lbu    $t7, 0x0($t7)
/* 0594 */ addu   $v1, $t6, $t7
/* 0598 */ slt    $at, $v1, $v0
/* 059C */ bnez   $at, .L5B8
/* 05A0 */ sw     $v1, 0x5C($a0)
/* 05A4 */ lbu    $t9, 0x6A($a0)
/* 05A8 */ ori    $t0, $t9, 0x2
/* 05AC */ sb     $t0, 0x6A($a0)
/* 05B0 */ b      .L5CC
/* 05B4 */ sb     $zero, 0x0($a1)
.L5B8:
/* 05B8 */ subu   $a2, $v0, $v1
/* 05BC */ slti   $at, $a2, 0xFF
/* 05C0 */ beql   $at, $zero, .L5D0
/* 05C4 */ lbu    $t1, 0x0($a1)
/* 05C8 */ sb     $a2, 0x6B($a0)
.L5CC:
/* 05CC */ lbu    $t1, 0x0($a1)
.L5D0:
/* 05D0 */ addiu  $at, $zero, 0x2
/* 05D4 */ beq    $t1, $at, .L870
/* 05D8 */ nop
/* 05DC */ lw     $v0, GOT_D_8008C958($gp)
/* 05E0 */ lwc1   $f6, 0x34($a0)
/* 05E4 */ lwc1   $f10, 0x40($a0)
/* 05E8 */ lwc1   $f4, 0x0($v0)
/* 05EC */ lui    $at, 0x3F00
/* 05F0 */ mul.s  $f8, $f4, $f6
/* 05F4 */ lwc1   $f4, 0x38($a0)
/* 05F8 */ add.s  $f16, $f10, $f8
/* 05FC */ lwc1   $f10, 0x44($a0)
/* 0600 */ swc1   $f16, 0x40($a0)
/* 0604 */ lwc1   $f18, 0x0($v0)
/* 0608 */ mul.s  $f6, $f18, $f4
/* 060C */ lwc1   $f18, 0x3C($a0)
/* 0610 */ add.s  $f8, $f10, $f6
/* 0614 */ lwc1   $f10, 0x48($a0)
/* 0618 */ swc1   $f8, 0x44($a0)
/* 061C */ lwc1   $f16, 0x0($v0)
/* 0620 */ lwc1   $f0, 0x44($a0)
/* 0624 */ mul.s  $f4, $f16, $f18
/* 0628 */ lwc1   $f16, 0x28($a0)
/* 062C */ add.s  $f6, $f10, $f4
/* 0630 */ lwc1   $f10, 0x1C($a0)
/* 0634 */ swc1   $f6, 0x48($a0)
/* 0638 */ lwc1   $f8, 0x0($v0)
/* 063C */ mul.s  $f18, $f8, $f16
/* 0640 */ lwc1   $f8, 0x2C($a0)
/* 0644 */ add.s  $f4, $f10, $f18
/* 0648 */ lwc1   $f10, 0x20($a0)
/* 064C */ swc1   $f4, 0x1C($a0)
/* 0650 */ lwc1   $f6, 0x0($v0)
/* 0654 */ mul.s  $f16, $f6, $f8
/* 0658 */ lwc1   $f6, 0x30($a0)
/* 065C */ add.s  $f18, $f10, $f16
/* 0660 */ lwc1   $f10, 0x24($a0)
/* 0664 */ swc1   $f18, 0x20($a0)
/* 0668 */ lwc1   $f4, 0x0($v0)
/* 066C */ lwc1   $f18, 0x40($a0)
/* 0670 */ mul.s  $f8, $f4, $f6
/* 0674 */ add.s  $f16, $f10, $f8
/* 0678 */ lwc1   $f10, 0x4C($a0)
/* 067C */ swc1   $f16, 0x24($a0)
/* 0680 */ lwc1   $f4, 0x0($v0)
/* 0684 */ lwc1   $f16, 0x50($a0)
/* 0688 */ mul.s  $f6, $f18, $f4
/* 068C */ add.s  $f8, $f10, $f6
/* 0690 */ lwc1   $f6, 0x48($a0)
/* 0694 */ swc1   $f8, 0x4C($a0)
/* 0698 */ lwc1   $f18, 0x0($v0)
/* 069C */ mul.s  $f4, $f0, $f18
/* 06A0 */ add.s  $f10, $f16, $f4
/* 06A4 */ lwc1   $f16, 0x54($a0)
/* 06A8 */ swc1   $f10, 0x50($a0)
/* 06AC */ lwc1   $f8, 0x0($v0)
/* 06B0 */ lwc1   $f10, 0x50($a0)
/* 06B4 */ mul.s  $f18, $f6, $f8
/* 06B8 */ lwc1   $f6, 0x58($a0)
/* 06BC */ c.lt.s $f10, $f6
/* 06C0 */ add.s  $f4, $f16, $f18
/* 06C4 */ bc1f   .L7EC
/* 06C8 */ swc1   $f4, 0x54($a0)
/* 06CC */ mtc1   $at, $f16
/* 06D0 */ neg.s  $f8, $f0
/* 06D4 */ mtc1   $zero, $f12
/* 06D8 */ mul.s  $f18, $f8, $f16
/* 06DC */ lw     $at, GOT_ro($gp)
/* 06E0 */ lwc1   $f10, 0x30($a0)
/* 06E4 */ neg.s  $f6, $f10
/* 06E8 */ swc1   $f18, 0x44($a0)
/* 06EC */ lwc1   $f0, 0x44($a0)
/* 06F0 */ lwc1   $f4, %lo(ro_FC)($at)
/* 06F4 */ swc1   $f6, 0x30($a0)
/* 06F8 */ c.le.s $f12, $f0
/* 06FC */ swc1   $f4, 0x38($a0)
/* 0700 */ bc1fl  .L714
/* 0704 */ neg.s  $f2, $f0
/* 0708 */ b      .L714
/* 070C */ mov.s  $f2, $f0
/* 0710 */ neg.s  $f2, $f0
.L714:
/* 0714 */ lw     $at, GOT_ro($gp)
/* 0718 */ lwc1   $f8, %lo(ro_100)($at)
/* 071C */ c.lt.s $f2, $f8
/* 0720 */ nop
/* 0724 */ bc1fl  .L7F0
/* 0728 */ lh     $t3, 0x68($a0)
/* 072C */ lw     $at, GOT_ro($gp)
/* 0730 */ lwc1   $f18, 0x40($a0)
/* 0734 */ mtc1   $zero, $f16
/* 0738 */ lwc1   $f14, %lo(ro_104)($at)
/* 073C */ lwc1   $f10, 0x34($a0)
/* 0740 */ lwc1   $f8, 0x3C($a0)
/* 0744 */ mul.s  $f18, $f18, $f14
/* 0748 */ lwc1   $f6, 0x48($a0)
/* 074C */ swc1   $f16, 0x38($a0)
/* 0750 */ mul.s  $f10, $f10, $f14
/* 0754 */ swc1   $f16, 0x30($a0)
/* 0758 */ swc1   $f16, 0x24($a0)
/* 075C */ mul.s  $f8, $f8, $f14
/* 0760 */ swc1   $f18, 0x40($a0)
/* 0764 */ lwc1   $f0, 0x40($a0)
/* 0768 */ mul.s  $f14, $f6, $f14
/* 076C */ swc1   $f16, 0x2C($a0)
/* 0770 */ c.le.s $f12, $f0
/* 0774 */ swc1   $f16, 0x20($a0)
/* 0778 */ swc1   $f10, 0x34($a0)
/* 077C */ swc1   $f16, 0x28($a0)
/* 0780 */ swc1   $f16, 0x1C($a0)
/* 0784 */ swc1   $f8, 0x3C($a0)
/* 0788 */ bc1f   .L798
/* 078C */ swc1   $f14, 0x48($a0)
/* 0790 */ b      .L79C
/* 0794 */ mov.s  $f2, $f0
.L798:
/* 0798 */ neg.s  $f2, $f0
.L79C:
/* 079C */ lw     $at, GOT_ro($gp)
/* 07A0 */ lwc1   $f14, %lo(ro_108)($at)
/* 07A4 */ c.lt.s $f2, $f14
/* 07A8 */ nop
/* 07AC */ bc1fl  .L7F0
/* 07B0 */ lh     $t3, 0x68($a0)
/* 07B4 */ lwc1   $f0, 0x48($a0)
/* 07B8 */ addiu  $t2, $zero, 0x2
/* 07BC */ c.le.s $f12, $f0
/* 07C0 */ nop
/* 07C4 */ bc1fl  .L7D8
/* 07C8 */ neg.s  $f2, $f0
/* 07CC */ b      .L7D8
/* 07D0 */ mov.s  $f2, $f0
/* 07D4 */ neg.s  $f2, $f0
.L7D8:
/* 07D8 */ c.lt.s $f2, $f14
/* 07DC */ nop
/* 07E0 */ bc1fl  .L7F0
/* 07E4 */ lh     $t3, 0x68($a0)
/* 07E8 */ sb     $t2, 0x0($a1)
.L7EC:
/* 07EC */ lh     $t3, 0x68($a0)
.L7F0:
/* 07F0 */ lwc1   $f4, 0x1C($a0)
/* 07F4 */ lwc1   $f10, 0x0($v0)
/* 07F8 */ mtc1   $t3, $f8
/* 07FC */ lh     $t6, 0x66($a0)
/* 0800 */ mul.s  $f6, $f4, $f10
/* 0804 */ lwc1   $f10, 0x20($a0)
/* 0808 */ lh     $t9, 0x64($a0)
/* 080C */ cvt.s.w $f16, $f8
/* 0810 */ add.s  $f18, $f16, $f6
/* 0814 */ mtc1   $t6, $f6
/* 0818 */ trunc.w.s $f4, $f18
/* 081C */ cvt.s.w $f18, $f6
/* 0820 */ mfc1   $t5, $f4
/* 0824 */ nop
/* 0828 */ sh     $t5, 0x68($a0)
/* 082C */ lwc1   $f8, 0x0($v0)
/* 0830 */ mul.s  $f16, $f10, $f8
/* 0834 */ lwc1   $f8, 0x24($a0)
/* 0838 */ add.s  $f4, $f18, $f16
/* 083C */ mtc1   $t9, $f16
/* 0840 */ trunc.w.s $f10, $f4
/* 0844 */ cvt.s.w $f4, $f16
/* 0848 */ mfc1   $t8, $f10
/* 084C */ nop
/* 0850 */ sh     $t8, 0x66($a0)
/* 0854 */ lwc1   $f6, 0x0($v0)
/* 0858 */ mul.s  $f18, $f8, $f6
/* 085C */ add.s  $f10, $f4, $f18
/* 0860 */ trunc.w.s $f8, $f10
/* 0864 */ mfc1   $t1, $f8
/* 0868 */ nop
/* 086C */ sh     $t1, 0x64($a0)
.L870:
/* 0870 */ jr     $ra
/* 0874 */ nop

# export 2
glabel DBExpWall_update
/* 0878 */ sw     $a0, 0x0($sp)
/* 087C */ jr     $ra
/* 0880 */ nop

# export 3
glabel DBExpWall_print
/* 0884 */ lui    $gp, 0x0
/* 0888 */ ori    $gp, $gp, 0x0
/* 088C */ nop
/* 0890 */ addiu  $sp, $sp, -0x88
/* 0894 */ sw     $fp, 0x48($sp)
/* 0898 */ sw     $s7, 0x40($sp)
/* 089C */ sw     $s6, 0x3C($sp)
/* 08A0 */ sw     $s3, 0x30($sp)
/* 08A4 */ or     $s3, $a0, $zero
/* 08A8 */ or     $s6, $a1, $zero
/* 08AC */ or     $s7, $a2, $zero
/* 08B0 */ or     $fp, $a3, $zero
/* 08B4 */ sw     $ra, 0x4C($sp)
/* 08B8 */ sw     $gp, 0x44($sp)
/* 08BC */ sw     $s5, 0x38($sp)
/* 08C0 */ sw     $s4, 0x34($sp)
/* 08C4 */ sw     $s2, 0x2C($sp)
/* 08C8 */ sw     $s1, 0x28($sp)
/* 08CC */ sw     $s0, 0x24($sp)
/* 08D0 */ sdc1   $f20, 0x18($sp)
/* 08D4 */ lw     $t6, 0x4C($s3)
/* 08D8 */ lw     $t9, GOT_text($gp)
/* 08DC */ sw     $t6, 0x74($sp)
/* 08E0 */ lw     $s2, 0xB8($s3)
/* 08E4 */ addiu  $t9, $t9, %lo(DBExpWall_collectPieces)
/* 08E8 */ addiu  $a0, $s2, 0x1F6C
/* 08EC */ jalr   $t9
/* 08F0 */ addiu  $a1, $s2, 0x1F7B
/* 08F4 */ lbu    $t7, 0x1F80($s2)
/* 08F8 */ lbu    $t8, 0x1F7B($s2)
/* 08FC */ lw     $gp, 0x44($sp)
/* 0900 */ sw     $v0, 0x1F68($s2)
/* 0904 */ beql   $t7, $t8, .L914
/* 0908 */ lbu    $v0, 0x1F91($s2)
/* 090C */ sw     $zero, 0x1F68($s2)
/* 0910 */ lbu    $v0, 0x1F91($s2)
.L914:
/* 0914 */ addiu  $at, $zero, 0x4
/* 0918 */ beq    $v0, $at, .L9D0
/* 091C */ addiu  $at, $zero, 0x2
/* 0920 */ beql   $v0, $at, .L9D4
/* 0924 */ lui    $at, 0x3F80
/* 0928 */ lw     $t9, 0x1F68($s2)
/* 092C */ beql   $t9, $zero, .L9D4
/* 0930 */ lui    $at, 0x3F80
/* 0934 */ lbu    $t0, 0x1F7B($s2)
/* 0938 */ or     $s1, $zero, $zero
/* 093C */ or     $s0, $s2, $zero
/* 0940 */ blez   $t0, .L9D0
/* 0944 */ lui    $at, 0x3F80
/* 0948 */ mtc1   $at, $f20
/* 094C */ lw     $s5, 0x98($sp)
.L950:
/* 0950 */ lbu    $t2, 0x1F6C($s0)
/* 0954 */ lw     $t1, 0x1F68($s2)
/* 0958 */ lwc1   $f4, 0xC($s3)
/* 095C */ sll    $t3, $t2, 2
/* 0960 */ addu   $t4, $t1, $t3
/* 0964 */ lw     $a0, 0x0($t4)
/* 0968 */ or     $a1, $s6, $zero
/* 096C */ or     $a2, $s7, $zero
/* 0970 */ swc1   $f4, 0xC($a0)
/* 0974 */ lwc1   $f6, 0x10($s3)
/* 0978 */ or     $a3, $fp, $zero
/* 097C */ swc1   $f6, 0x10($a0)
/* 0980 */ lwc1   $f8, 0x14($s3)
/* 0984 */ swc1   $f8, 0x14($a0)
/* 0988 */ lh     $t5, 0x4($s3)
/* 098C */ sh     $t5, 0x4($a0)
/* 0990 */ lh     $t6, 0x0($s3)
/* 0994 */ sh     $t6, 0x0($a0)
/* 0998 */ lh     $t7, 0x2($s3)
/* 099C */ sh     $t7, 0x2($a0)
/* 09A0 */ lw     $t9, GOT_objDrawModel($gp)
/* 09A4 */ swc1   $f20, 0x14($sp)
/* 09A8 */ sw     $s5, 0x10($sp)
/* 09AC */ jalr   $t9
/* 09B0 */ nop
/* 09B4 */ lbu    $t8, 0x1F7B($s2)
/* 09B8 */ addiu  $s1, $s1, 0x1
/* 09BC */ addiu  $s0, $s0, 0x1
/* 09C0 */ slt    $at, $s1, $t8
/* 09C4 */ bnez   $at, .L950
/* 09C8 */ lw     $gp, 0x44($sp)
/* 09CC */ lbu    $v0, 0x1F91($s2)
.L9D0:
/* 09D0 */ lui    $at, 0x3F80
.L9D4:
/* 09D4 */ mtc1   $at, $f20
/* 09D8 */ addiu  $at, $zero, 0x1
/* 09DC */ bne    $v0, $at, .LA58
/* 09E0 */ lw     $s5, 0x98($sp)
/* 09E4 */ lw     $v0, 0x74($sp)
/* 09E8 */ or     $s1, $zero, $zero
/* 09EC */ addiu  $s0, $s2, 0x690
/* 09F0 */ lwc1   $f10, 0x8($v0)
/* 09F4 */ swc1   $f10, 0xC($s3)
/* 09F8 */ lwc1   $f16, 0xC($v0)
/* 09FC */ swc1   $f16, 0x10($s3)
/* 0A00 */ lwc1   $f18, 0x10($v0)
/* 0A04 */ swc1   $f18, 0x14($s3)
/* 0A08 */ lbu    $t9, 0x1F81($s2)
/* 0A0C */ addiu  $t0, $t9, 0x1
/* 0A10 */ blezl  $t0, .LBDC
/* 0A14 */ lw     $ra, 0x4C($sp)
.LA18:
/* 0A18 */ lw     $t9, GOT_text($gp)
/* 0A1C */ or     $a0, $s3, $zero
/* 0A20 */ or     $a1, $s6, $zero
/* 0A24 */ addiu  $t9, $t9, %lo(DBExpWall_drawCrack)
/* 0A28 */ or     $a2, $s7, $zero
/* 0A2C */ jalr   $t9
/* 0A30 */ or     $a3, $s0, $zero
/* 0A34 */ lbu    $t2, 0x1F81($s2)
/* 0A38 */ addiu  $s1, $s1, 0x1
/* 0A3C */ addiu  $s0, $s0, 0x1A8
/* 0A40 */ addiu  $t1, $t2, 0x1
/* 0A44 */ slt    $at, $s1, $t1
/* 0A48 */ bnez   $at, .LA18
/* 0A4C */ lw     $gp, 0x44($sp)
/* 0A50 */ b      .LBDC
/* 0A54 */ lw     $ra, 0x4C($sp)
.LA58:
/* 0A58 */ lh     $t3, 0x0($s3)
/* 0A5C */ addiu  $at, $zero, 0x2
/* 0A60 */ bne    $v0, $at, .LBD8
/* 0A64 */ sh     $t3, 0x7A($sp)
/* 0A68 */ lw     $t4, 0x1F68($s2)
/* 0A6C */ beql   $t4, $zero, .LB28
/* 0A70 */ lwc1   $f0, 0x1F7C($s2)
/* 0A74 */ lbu    $v0, 0x1F80($s2)
/* 0A78 */ or     $s1, $zero, $zero
/* 0A7C */ or     $s0, $s2, $zero
/* 0A80 */ blez   $v0, .LB24
/* 0A84 */ addiu  $s4, $zero, 0x70
.LA88:
/* 0A88 */ lbu    $t5, 0x1F82($s0)
/* 0A8C */ beql   $t5, $zero, .LB18
/* 0A90 */ addiu  $s1, $s1, 0x1
/* 0A94 */ multu  $s1, $s4
/* 0A98 */ lbu    $t7, 0x1F6C($s0)
/* 0A9C */ lw     $t6, 0x1F68($s2)
/* 0AA0 */ or     $a1, $s6, $zero
/* 0AA4 */ sll    $t8, $t7, 2
/* 0AA8 */ addu   $t9, $t6, $t8
/* 0AAC */ lw     $a0, 0x0($t9)
/* 0AB0 */ or     $a2, $s7, $zero
/* 0AB4 */ or     $a3, $fp, $zero
/* 0AB8 */ mflo   $t0
/* 0ABC */ addu   $v0, $s2, $t0
/* 0AC0 */ lbu    $t2, 0x6B($v0)
/* 0AC4 */ sb     $t2, 0x36($a0)
/* 0AC8 */ lwc1   $f4, 0x4C($v0)
/* 0ACC */ swc1   $f4, 0xC($a0)
/* 0AD0 */ lwc1   $f6, 0x50($v0)
/* 0AD4 */ swc1   $f6, 0x10($a0)
/* 0AD8 */ lwc1   $f8, 0x54($v0)
/* 0ADC */ swc1   $f8, 0x14($a0)
/* 0AE0 */ lh     $t1, 0x68($v0)
/* 0AE4 */ sh     $t1, 0x0($a0)
/* 0AE8 */ lh     $t3, 0x66($v0)
/* 0AEC */ sh     $t3, 0x2($a0)
/* 0AF0 */ lh     $t4, 0x64($v0)
/* 0AF4 */ sh     $t4, 0x4($a0)
/* 0AF8 */ lw     $t9, GOT_objDrawModel($gp)
/* 0AFC */ swc1   $f20, 0x14($sp)
/* 0B00 */ sw     $s5, 0x10($sp)
/* 0B04 */ jalr   $t9
/* 0B08 */ nop
/* 0B0C */ lw     $gp, 0x44($sp)
/* 0B10 */ lbu    $v0, 0x1F80($s2)
/* 0B14 */ addiu  $s1, $s1, 0x1
.LB18:
/* 0B18 */ slt    $at, $s1, $v0
/* 0B1C */ bnez   $at, .LA88
/* 0B20 */ addiu  $s0, $s0, 0x1
.LB24:
/* 0B24 */ lwc1   $f0, 0x1F7C($s2)
.LB28:
/* 0B28 */ c.lt.s $f0, $f20
/* 0B2C */ nop
/* 0B30 */ bc1fl  .LBDC
/* 0B34 */ lw     $ra, 0x4C($sp)
/* 0B38 */ add.s  $f16, $f20, $f0
/* 0B3C */ lwc1   $f10, 0x8($s3)
/* 0B40 */ lh     $t5, 0x7A($sp)
/* 0B44 */ lw     $v0, 0x74($sp)
/* 0B48 */ mul.s  $f18, $f10, $f16
/* 0B4C */ sh     $zero, 0x60($sp)
/* 0B50 */ sh     $t5, 0x5C($sp)
/* 0B54 */ addiu  $s3, $sp, 0x5C
/* 0B58 */ or     $s1, $zero, $zero
/* 0B5C */ addiu  $s0, $s2, 0x690
/* 0B60 */ swc1   $f18, 0x64($sp)
/* 0B64 */ lwc1   $f4, 0x8($v0)
/* 0B68 */ swc1   $f4, 0x68($sp)
/* 0B6C */ lwc1   $f6, 0xC($v0)
/* 0B70 */ swc1   $f6, 0x6C($sp)
/* 0B74 */ lwc1   $f8, 0x10($v0)
/* 0B78 */ swc1   $f8, 0x70($sp)
/* 0B7C */ lbu    $t7, 0x1F81($s2)
/* 0B80 */ addiu  $t6, $t7, 0x1
/* 0B84 */ blez   $t6, .LBC4
/* 0B88 */ nop
.LB8C:
/* 0B8C */ lw     $t9, GOT_text($gp)
/* 0B90 */ or     $a0, $s3, $zero
/* 0B94 */ or     $a1, $s6, $zero
/* 0B98 */ addiu  $t9, $t9, %lo(DBExpWall_drawCrack)
/* 0B9C */ or     $a2, $s7, $zero
/* 0BA0 */ jalr   $t9
/* 0BA4 */ or     $a3, $s0, $zero
/* 0BA8 */ lbu    $t8, 0x1F81($s2)
/* 0BAC */ addiu  $s1, $s1, 0x1
/* 0BB0 */ addiu  $s0, $s0, 0x1A8
/* 0BB4 */ addiu  $t9, $t8, 0x1
/* 0BB8 */ slt    $at, $s1, $t9
/* 0BBC */ bnez   $at, .LB8C
/* 0BC0 */ lw     $gp, 0x44($sp)
.LBC4:
/* 0BC4 */ lw     $at, GOT_ro($gp)
/* 0BC8 */ lwc1   $f10, 0x1F7C($s2)
/* 0BCC */ lwc1   $f16, %lo(ro_10C)($at)
/* 0BD0 */ add.s  $f18, $f10, $f16
/* 0BD4 */ swc1   $f18, 0x1F7C($s2)
.LBD8:
/* 0BD8 */ lw     $ra, 0x4C($sp)
.LBDC:
/* 0BDC */ ldc1   $f20, 0x18($sp)
/* 0BE0 */ lw     $s0, 0x24($sp)
/* 0BE4 */ lw     $s1, 0x28($sp)
/* 0BE8 */ lw     $s2, 0x2C($sp)
/* 0BEC */ lw     $s3, 0x30($sp)
/* 0BF0 */ lw     $s4, 0x34($sp)
/* 0BF4 */ lw     $s5, 0x38($sp)
/* 0BF8 */ lw     $s6, 0x3C($sp)
/* 0BFC */ lw     $s7, 0x40($sp)
/* 0C00 */ lw     $fp, 0x48($sp)
/* 0C04 */ jr     $ra
/* 0C08 */ addiu  $sp, $sp, 0x88

# export 4
glabel DBExpWall_free
/* 0C0C */ lui    $gp, 0x0
/* 0C10 */ ori    $gp, $gp, 0x0
/* 0C14 */ nop
/* 0C18 */ addiu  $sp, $sp, -0x20
/* 0C1C */ sw     $ra, 0x1C($sp)
/* 0C20 */ sw     $gp, 0x18($sp)
/* 0C24 */ sw     $a1, 0x24($sp)
/* 0C28 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0C2C */ addiu  $a1, $zero, 0x23
/* 0C30 */ jalr   $t9
/* 0C34 */ nop
/* 0C38 */ lw     $gp, 0x18($sp)
/* 0C3C */ lw     $ra, 0x1C($sp)
/* 0C40 */ addiu  $sp, $sp, 0x20
/* 0C44 */ jr     $ra
/* 0C48 */ nop

# export 5
glabel DBExpWall_getModelFlags
/* 0C4C */ sw     $a0, 0x0($sp)
/* 0C50 */ or     $v0, $zero, $zero
/* 0C54 */ jr     $ra
/* 0C58 */ nop

# export 6
glabel DBExpWall_getStateSize
/* 0C5C */ sw     $a0, 0x0($sp)
/* 0C60 */ sw     $a1, 0x4($sp)
/* 0C64 */ addiu  $v0, $zero, 0x1F98
/* 0C68 */ jr     $ra
/* 0C6C */ nop

# place, speed away from the blast, spin and life of one piece
glabel DBExpWall_initPiece
/* 0C70 */ lui    $gp, 0x0
/* 0C74 */ ori    $gp, $gp, 0x0
/* 0C78 */ nop
/* 0C7C */ addiu  $sp, $sp, -0x48
/* 0C80 */ sw     $s1, 0x1C($sp)
/* 0C84 */ sw     $s0, 0x18($sp)
/* 0C88 */ or     $s0, $a1, $zero
/* 0C8C */ or     $s1, $a2, $zero
/* 0C90 */ sw     $ra, 0x24($sp)
/* 0C94 */ sw     $gp, 0x20($sp)
/* 0C98 */ sw     $a0, 0x48($sp)
/* 0C9C */ lw     $t9, GOT_vec3fRotate($gp)
/* 0CA0 */ addiu  $a0, $s1, 0x1A
/* 0CA4 */ addiu  $a1, $s0, 0x10
/* 0CA8 */ jalr   $t9
/* 0CAC */ nop
/* 0CB0 */ lw     $v0, 0x48($sp)
/* 0CB4 */ lwc1   $f0, 0x10($s0)
/* 0CB8 */ lwc1   $f4, 0x8($s1)
/* 0CBC */ lwc1   $f6, 0x8($v0)
/* 0CC0 */ lw     $gp, 0x20($sp)
/* 0CC4 */ lwc1   $f16, 0x14($s0)
/* 0CC8 */ mul.s  $f8, $f0, $f6
/* 0CCC */ add.s  $f10, $f4, $f8
/* 0CD0 */ swc1   $f10, 0x4C($s0)
/* 0CD4 */ lwc1   $f18, 0x8($v0)
/* 0CD8 */ lwc1   $f4, 0xC($s1)
/* 0CDC */ lwc1   $f10, 0x18($s0)
/* 0CE0 */ mul.s  $f6, $f16, $f18
/* 0CE4 */ add.s  $f8, $f4, $f6
/* 0CE8 */ swc1   $f8, 0x50($s0)
/* 0CEC */ lwc1   $f16, 0x8($v0)
/* 0CF0 */ lwc1   $f4, 0x10($s1)
/* 0CF4 */ mul.s  $f18, $f10, $f16
/* 0CF8 */ add.s  $f6, $f4, $f18
/* 0CFC */ swc1   $f6, 0x54($s0)
/* 0D00 */ lh     $t6, 0x1A($s1)
/* 0D04 */ sh     $t6, 0x68($s0)
/* 0D08 */ lh     $t7, 0x1C($s1)
/* 0D0C */ sh     $t7, 0x66($s0)
/* 0D10 */ lh     $t8, 0x1E($s1)
/* 0D14 */ sh     $t8, 0x64($s0)
/* 0D18 */ lh     $t9, 0x20($s1)
/* 0D1C */ mtc1   $t9, $f8
/* 0D20 */ lw     $t9, GOT_sqrtf($gp)
/* 0D24 */ cvt.s.w $f10, $f8
/* 0D28 */ sub.s  $f16, $f0, $f10
/* 0D2C */ swc1   $f16, 0x44($sp)
/* 0D30 */ lh     $t0, 0x22($s1)
/* 0D34 */ lwc1   $f4, 0x14($s0)
/* 0D38 */ mtc1   $t0, $f18
/* 0D3C */ nop
/* 0D40 */ cvt.s.w $f6, $f18
/* 0D44 */ sub.s  $f8, $f4, $f6
/* 0D48 */ lwc1   $f6, 0x44($sp)
/* 0D4C */ swc1   $f8, 0x40($sp)
/* 0D50 */ lh     $t1, 0x24($s1)
/* 0D54 */ lwc1   $f10, 0x18($s0)
/* 0D58 */ mul.s  $f8, $f6, $f6
/* 0D5C */ mtc1   $t1, $f16
/* 0D60 */ nop
/* 0D64 */ cvt.s.w $f18, $f16
/* 0D68 */ lwc1   $f16, 0x40($sp)
/* 0D6C */ sub.s  $f4, $f10, $f18
/* 0D70 */ mul.s  $f10, $f16, $f16
/* 0D74 */ swc1   $f4, 0x3C($sp)
/* 0D78 */ lwc1   $f4, 0x3C($sp)
/* 0D7C */ mul.s  $f6, $f4, $f4
/* 0D80 */ add.s  $f18, $f8, $f10
/* 0D84 */ jalr   $t9
/* 0D88 */ add.s  $f12, $f18, $f6
/* 0D8C */ mtc1   $zero, $f12
/* 0D90 */ lw     $gp, 0x20($sp)
/* 0D94 */ lui    $at, 0x40A0
/* 0D98 */ c.eq.s $f0, $f12
/* 0D9C */ nop
/* 0DA0 */ bc1tl  .L10FC
/* 0DA4 */ lw     $ra, 0x24($sp)
/* 0DA8 */ lh     $t2, 0x2C($s1)
/* 0DAC */ mtc1   $at, $f10
/* 0DB0 */ lwc1   $f18, 0x44($sp)
/* 0DB4 */ mtc1   $t2, $f16
/* 0DB8 */ mul.s  $f4, $f10, $f0
/* 0DBC */ c.eq.s $f18, $f12
/* 0DC0 */ cvt.s.w $f8, $f16
/* 0DC4 */ bc1f   .LDF4
/* 0DC8 */ div.s  $f2, $f8, $f4
/* 0DCC */ lwc1   $f6, 0x40($sp)
/* 0DD0 */ lwc1   $f16, 0x3C($sp)
/* 0DD4 */ c.eq.s $f6, $f12
/* 0DD8 */ nop
/* 0DDC */ bc1f   .LDF4
/* 0DE0 */ nop
/* 0DE4 */ c.eq.s $f16, $f12
/* 0DE8 */ nop
/* 0DEC */ bc1tl  .LE18
/* 0DF0 */ lwc1   $f10, 0x44($sp)
.LDF4:
/* 0DF4 */ lw     $t9, GOT_guNormalize($gp)
/* 0DF8 */ addiu  $a0, $sp, 0x44
/* 0DFC */ addiu  $a1, $sp, 0x40
/* 0E00 */ addiu  $a2, $sp, 0x3C
/* 0E04 */ jalr   $t9
/* 0E08 */ swc1   $f2, 0x38($sp)
/* 0E0C */ lw     $gp, 0x20($sp)
/* 0E10 */ lwc1   $f2, 0x38($sp)
/* 0E14 */ lwc1   $f10, 0x44($sp)
.LE18:
/* 0E18 */ lui    $at, 0x3F00
/* 0E1C */ or     $a0, $zero, $zero
/* 0E20 */ mul.s  $f8, $f10, $f2
/* 0E24 */ mtc1   $at, $f10
/* 0E28 */ lui    $at, 0x4348
/* 0E2C */ swc1   $f8, 0x40($s0)
/* 0E30 */ lwc1   $f4, 0x40($sp)
/* 0E34 */ add.s  $f8, $f2, $f10
/* 0E38 */ mul.s  $f18, $f4, $f2
/* 0E3C */ mtc1   $at, $f4
/* 0E40 */ swc1   $f18, 0x44($s0)
/* 0E44 */ lwc1   $f6, 0x3C($sp)
/* 0E48 */ mul.s  $f16, $f6, $f2
/* 0E4C */ nop
/* 0E50 */ mul.s  $f18, $f8, $f4
/* 0E54 */ swc1   $f16, 0x48($s0)
/* 0E58 */ lw     $t9, GOT_mathRnd($gp)
/* 0E5C */ trunc.w.s $f6, $f18
/* 0E60 */ mfc1   $a1, $f6
/* 0E64 */ jalr   $t9
/* 0E68 */ sw     $a1, 0x28($sp)
/* 0E6C */ mtc1   $v0, $f16
/* 0E70 */ lui    $at, 0x4248
/* 0E74 */ mtc1   $at, $f8
/* 0E78 */ cvt.s.w $f10, $f16
/* 0E7C */ lw     $gp, 0x20($sp)
/* 0E80 */ or     $a0, $zero, $zero
/* 0E84 */ div.s  $f4, $f10, $f8
/* 0E88 */ swc1   $f4, 0x1C($s0)
/* 0E8C */ lw     $t9, GOT_mathRnd($gp)
/* 0E90 */ lw     $a1, 0x28($sp)
/* 0E94 */ jalr   $t9
/* 0E98 */ nop
/* 0E9C */ mtc1   $v0, $f18
/* 0EA0 */ lui    $at, 0x4248
/* 0EA4 */ mtc1   $at, $f16
/* 0EA8 */ cvt.s.w $f6, $f18
/* 0EAC */ lw     $gp, 0x20($sp)
/* 0EB0 */ or     $a0, $zero, $zero
/* 0EB4 */ div.s  $f10, $f6, $f16
/* 0EB8 */ swc1   $f10, 0x20($s0)
/* 0EBC */ lw     $t9, GOT_mathRnd($gp)
/* 0EC0 */ lw     $a1, 0x28($sp)
/* 0EC4 */ jalr   $t9
/* 0EC8 */ nop
/* 0ECC */ mtc1   $v0, $f8
/* 0ED0 */ lui    $at, 0x4248
/* 0ED4 */ mtc1   $at, $f18
/* 0ED8 */ cvt.s.w $f4, $f8
/* 0EDC */ lw     $v1, 0x48($sp)
/* 0EE0 */ lw     $gp, 0x20($sp)
/* 0EE4 */ mtc1   $zero, $f0
/* 0EE8 */ lui    $at, 0x447A
/* 0EEC */ mtc1   $at, $f8
/* 0EF0 */ div.s  $f6, $f4, $f18
/* 0EF4 */ lui    $at, 0x3F00
/* 0EF8 */ swc1   $f6, 0x24($s0)
/* 0EFC */ lh     $t4, 0x30($s1)
/* 0F00 */ lwc1   $f4, 0x24($v1)
/* 0F04 */ mtc1   $t4, $f16
/* 0F08 */ c.lt.s $f0, $f4
/* 0F0C */ cvt.s.w $f10, $f16
/* 0F10 */ bc1f   .LF24
/* 0F14 */ div.s  $f2, $f10, $f8
/* 0F18 */ lbu    $t5, 0x6C($s0)
/* 0F1C */ ori    $t6, $t5, 0x1
/* 0F20 */ sb     $t6, 0x6C($s0)
.LF24:
/* 0F24 */ lwc1   $f18, 0x2C($v1)
/* 0F28 */ mtc1   $at, $f8
/* 0F2C */ lui    $at, 0x4348
/* 0F30 */ c.lt.s $f0, $f18
/* 0F34 */ mtc1   $at, $f18
/* 0F38 */ add.s  $f4, $f2, $f8
/* 0F3C */ bc1fl  .LF54
/* 0F40 */ lwc1   $f6, 0x1C($s0)
/* 0F44 */ lbu    $t7, 0x6C($s0)
/* 0F48 */ ori    $t8, $t7, 0x2
/* 0F4C */ sb     $t8, 0x6C($s0)
/* 0F50 */ lwc1   $f6, 0x1C($s0)
.LF54:
/* 0F54 */ c.lt.s $f0, $f6
/* 0F58 */ mul.s  $f6, $f4, $f18
/* 0F5C */ bc1fl  .LF74
/* 0F60 */ lwc1   $f16, 0x20($s0)
/* 0F64 */ lbu    $t9, 0x6C($s0)
/* 0F68 */ ori    $t0, $t9, 0x4
/* 0F6C */ sb     $t0, 0x6C($s0)
/* 0F70 */ lwc1   $f16, 0x20($s0)
.LF74:
/* 0F74 */ c.lt.s $f0, $f16
/* 0F78 */ trunc.w.s $f16, $f6
/* 0F7C */ bc1fl  .LF94
/* 0F80 */ lwc1   $f10, 0x24($s0)
/* 0F84 */ lbu    $t1, 0x6C($s0)
/* 0F88 */ ori    $t2, $t1, 0x8
/* 0F8C */ sb     $t2, 0x6C($s0)
/* 0F90 */ lwc1   $f10, 0x24($s0)
.LF94:
/* 0F94 */ or     $a0, $zero, $zero
/* 0F98 */ c.lt.s $f0, $f10
/* 0F9C */ nop
/* 0FA0 */ bc1f   .LFB4
/* 0FA4 */ nop
/* 0FA8 */ lbu    $t3, 0x6C($s0)
/* 0FAC */ ori    $t4, $t3, 0x10
/* 0FB0 */ sb     $t4, 0x6C($s0)
.LFB4:
/* 0FB4 */ lw     $t9, GOT_mathRnd($gp)
/* 0FB8 */ mfc1   $a1, $f16
/* 0FBC */ swc1   $f2, 0x38($sp)
/* 0FC0 */ jalr   $t9
/* 0FC4 */ sw     $a1, 0x28($sp)
/* 0FC8 */ mtc1   $v0, $f10
/* 0FCC */ lui    $at, 0x4348
/* 0FD0 */ mtc1   $at, $f4
/* 0FD4 */ cvt.s.w $f8, $f10
/* 0FD8 */ lw     $gp, 0x20($sp)
/* 0FDC */ or     $a0, $zero, $zero
/* 0FE0 */ div.s  $f18, $f8, $f4
/* 0FE4 */ swc1   $f18, 0x28($s0)
/* 0FE8 */ lw     $t9, GOT_mathRnd($gp)
/* 0FEC */ lw     $a1, 0x28($sp)
/* 0FF0 */ jalr   $t9
/* 0FF4 */ nop
/* 0FF8 */ mtc1   $v0, $f6
/* 0FFC */ lui    $at, 0x4348
/* 1000 */ mtc1   $at, $f10
/* 1004 */ cvt.s.w $f16, $f6
/* 1008 */ lw     $gp, 0x20($sp)
/* 100C */ or     $a0, $zero, $zero
/* 1010 */ div.s  $f8, $f16, $f10
/* 1014 */ swc1   $f8, 0x2C($s0)
/* 1018 */ lw     $t9, GOT_mathRnd($gp)
/* 101C */ lw     $a1, 0x28($sp)
/* 1020 */ jalr   $t9
/* 1024 */ nop
/* 1028 */ mtc1   $v0, $f4
/* 102C */ lui    $at, 0x4348
/* 1030 */ mtc1   $at, $f6
/* 1034 */ cvt.s.w $f18, $f4
/* 1038 */ lw     $gp, 0x20($sp)
/* 103C */ lwc1   $f2, 0x38($sp)
/* 1040 */ addiu  $t1, $zero, -0x1
/* 1044 */ lw     $at, GOT_ro($gp)
/* 1048 */ div.s  $f16, $f18, $f6
/* 104C */ swc1   $f16, 0x30($s0)
/* 1050 */ lwc1   $f10, 0x44($sp)
/* 1054 */ mul.s  $f8, $f10, $f2
/* 1058 */ swc1   $f8, 0x34($s0)
/* 105C */ lwc1   $f4, 0x40($sp)
/* 1060 */ lwc1   $f6, %lo(ro_110)($at)
/* 1064 */ mul.s  $f18, $f4, $f2
/* 1068 */ sub.s  $f16, $f18, $f6
/* 106C */ swc1   $f16, 0x38($s0)
/* 1070 */ lwc1   $f10, 0x3C($sp)
/* 1074 */ mul.s  $f8, $f10, $f2
/* 1078 */ swc1   $f8, 0x3C($s0)
/* 107C */ lh     $v1, 0x2E($s1)
/* 1080 */ beql   $v1, $zero, .L10A0
/* 1084 */ sw     $zero, 0x5C($s0)
/* 1088 */ mtc1   $v1, $f18
/* 108C */ lwc1   $f4, 0xC($s1)
/* 1090 */ cvt.s.w $f6, $f18
/* 1094 */ add.s  $f16, $f4, $f6
/* 1098 */ swc1   $f16, 0x58($s0)
/* 109C */ sw     $zero, 0x5C($s0)
.L10A0:
/* 10A0 */ lhu    $t6, 0x38($s1)
/* 10A4 */ beql   $t6, $zero, .L10F8
/* 10A8 */ sw     $t1, 0x60($s0)
/* 10AC */ lw     $t9, GOT_mathRnd($gp)
/* 10B0 */ or     $a0, $zero, $zero
/* 10B4 */ addiu  $a1, $zero, 0x64
/* 10B8 */ jalr   $t9
/* 10BC */ nop
/* 10C0 */ lhu    $t8, 0x38($s1)
/* 10C4 */ addiu  $t7, $v0, 0x64
/* 10C8 */ addiu  $at, $zero, 0xC8
/* 10CC */ multu  $t7, $t8
/* 10D0 */ lw     $gp, 0x20($sp)
/* 10D4 */ mflo   $t9
/* 10D8 */ nop
/* 10DC */ nop
/* 10E0 */ div    $zero, $t9, $at
/* 10E4 */ mflo   $t0
/* 10E8 */ sw     $t0, 0x60($s0)
/* 10EC */ b      .L10FC
/* 10F0 */ lw     $ra, 0x24($sp)
/* 10F4 */ sw     $t1, 0x60($s0)
.L10F8:
/* 10F8 */ lw     $ra, 0x24($sp)
.L10FC:
/* 10FC */ lw     $s0, 0x18($sp)
/* 1100 */ lw     $s1, 0x1C($sp)
/* 1104 */ jr     $ra
/* 1108 */ addiu  $sp, $sp, 0x48

# centres the vertices of each piece's model and starts all pieces
glabel DBExpWall_initPieces
/* 110C */ lui    $gp, 0x0
/* 1110 */ ori    $gp, $gp, 0x0
/* 1114 */ nop
/* 1118 */ addiu  $sp, $sp, -0x48
/* 111C */ sw     $s5, 0x30($sp)
/* 1120 */ sw     $s4, 0x2C($sp)
/* 1124 */ sw     $s3, 0x28($sp)
/* 1128 */ or     $s3, $a3, $zero
/* 112C */ or     $s4, $a2, $zero
/* 1130 */ or     $s5, $a1, $zero
/* 1134 */ sw     $ra, 0x44($sp)
/* 1138 */ sw     $fp, 0x40($sp)
/* 113C */ sw     $gp, 0x3C($sp)
/* 1140 */ sw     $s7, 0x38($sp)
/* 1144 */ sw     $s6, 0x34($sp)
/* 1148 */ sw     $s2, 0x24($sp)
/* 114C */ sw     $s1, 0x20($sp)
/* 1150 */ sw     $s0, 0x1C($sp)
/* 1154 */ sdc1   $f20, 0x10($sp)
/* 1158 */ sw     $a0, 0x48($sp)
/* 115C */ lbu    $t6, 0x1F80($s3)
/* 1160 */ or     $s1, $zero, $zero
/* 1164 */ or     $s2, $s3, $zero
/* 1168 */ blez   $t6, .L13C0
/* 116C */ or     $s0, $s3, $zero
/* 1170 */ mtc1   $zero, $f20
/* 1174 */ addiu  $fp, $zero, 0x2
/* 1178 */ addiu  $s7, $zero, 0xFF
/* 117C */ addiu  $s6, $zero, 0x1
.L1180:
/* 1180 */ sb     $s6, 0x1F82($s2)
/* 1184 */ lbu    $t7, 0x1F7B($s3)
/* 1188 */ or     $v0, $zero, $zero
/* 118C */ slt    $at, $s1, $t7
/* 1190 */ beql   $at, $zero, .L11B4
/* 1194 */ addiu  $s4, $zero, 0x1
/* 1198 */ lbu    $t9, 0x1F6C($s2)
/* 119C */ lw     $t8, 0x1F68($s3)
/* 11A0 */ sll    $t4, $t9, 2
/* 11A4 */ addu   $t5, $t8, $t4
/* 11A8 */ b      .L11B4
/* 11AC */ lw     $v0, 0x0($t5)
/* 11B0 */ addiu  $s4, $zero, 0x1
.L11B4:
/* 11B4 */ bnel   $s4, $zero, .L1350
/* 11B8 */ lwc1   $f4, 0x4($s0)
/* 11BC */ swc1   $f20, 0x4($s0)
/* 11C0 */ swc1   $f20, 0x8($s0)
/* 11C4 */ swc1   $f20, 0xC($s0)
/* 11C8 */ lw     $t6, 0x7C($v0)
/* 11CC */ sll    $t7, $s1, 2
/* 11D0 */ or     $a2, $zero, $zero
/* 11D4 */ addu   $t9, $t6, $t7
/* 11D8 */ lw     $a1, 0x0($t9)
/* 11DC */ or     $a3, $zero, $zero
/* 11E0 */ or     $t0, $zero, $zero
/* 11E4 */ lw     $t3, 0x0($a1)
/* 11E8 */ or     $a0, $zero, $zero
/* 11EC */ lh     $v1, 0x62($t3)
/* 11F0 */ blez   $v1, .L1228
/* 11F4 */ nop
/* 11F8 */ lw     $v0, 0x4($t3)
.L11FC:
/* 11FC */ lh     $t8, 0x0($v0)
/* 1200 */ lh     $t4, 0x2($v0)
/* 1204 */ lh     $t5, 0x4($v0)
/* 1208 */ addiu  $a0, $a0, 0x1
/* 120C */ slt    $at, $a0, $v1
/* 1210 */ addiu  $v0, $v0, 0x10
/* 1214 */ addu   $a2, $a2, $t8
/* 1218 */ addu   $a3, $a3, $t4
/* 121C */ bnez   $at, .L11FC
/* 1220 */ addu   $t0, $t0, $t5
/* 1224 */ or     $a0, $zero, $zero
.L1228:
/* 1228 */ div    $zero, $a2, $v1
/* 122C */ bnez   $v1, .L1238
/* 1230 */ nop
/* 1234 */ break  7
.L1238:
/* 1238 */ addiu  $at, $zero, -0x1
/* 123C */ bne    $v1, $at, .L1250
/* 1240 */ lui    $at, 0x8000
/* 1244 */ bne    $a2, $at, .L1250
/* 1248 */ nop
/* 124C */ break  6
.L1250:
/* 1250 */ mflo   $a2
/* 1254 */ mtc1   $a2, $f4
/* 1258 */ lw     $t2, 0x4($a1)
/* 125C */ div    $zero, $a3, $v1
/* 1260 */ bnez   $v1, .L126C
/* 1264 */ nop
/* 1268 */ break  7
.L126C:
/* 126C */ addiu  $at, $zero, -0x1
/* 1270 */ bne    $v1, $at, .L1284
/* 1274 */ lui    $at, 0x8000
/* 1278 */ bne    $a3, $at, .L1284
/* 127C */ nop
/* 1280 */ break  6
.L1284:
/* 1284 */ mflo   $a3
/* 1288 */ mtc1   $a3, $f8
/* 128C */ lw     $t1, 0x8($a1)
/* 1290 */ div    $zero, $t0, $v1
/* 1294 */ bnez   $v1, .L12A0
/* 1298 */ nop
/* 129C */ break  7
.L12A0:
/* 12A0 */ addiu  $at, $zero, -0x1
/* 12A4 */ bne    $v1, $at, .L12B8
/* 12A8 */ lui    $at, 0x8000
/* 12AC */ bne    $t0, $at, .L12B8
/* 12B0 */ nop
/* 12B4 */ break  6
.L12B8:
/* 12B8 */ mflo   $t0
/* 12BC */ mtc1   $t0, $f16
/* 12C0 */ blez   $v1, .L1338
/* 12C4 */ cvt.s.w $f6, $f4
/* 12C8 */ or     $a1, $zero, $zero
/* 12CC */ or     $v1, $t2, $zero
.L12D0:
/* 12D0 */ lh     $t6, 0x0($v1)
/* 12D4 */ lh     $t9, 0x2($v1)
/* 12D8 */ lh     $t4, 0x4($v1)
/* 12DC */ subu   $t7, $t6, $a2
/* 12E0 */ subu   $t8, $t9, $a3
/* 12E4 */ subu   $t5, $t4, $t0
/* 12E8 */ sh     $t7, 0x0($v1)
/* 12EC */ sh     $t8, 0x2($v1)
/* 12F0 */ beq    $t1, $t2, .L1320
/* 12F4 */ sh     $t5, 0x4($v1)
/* 12F8 */ addu   $v0, $t1, $a1
/* 12FC */ lh     $t6, 0x0($v0)
/* 1300 */ lh     $t9, 0x2($v0)
/* 1304 */ lh     $t4, 0x4($v0)
/* 1308 */ subu   $t7, $t6, $a2
/* 130C */ subu   $t8, $t9, $a3
/* 1310 */ subu   $t5, $t4, $t0
/* 1314 */ sh     $t7, 0x0($v0)
/* 1318 */ sh     $t8, 0x2($v0)
/* 131C */ sh     $t5, 0x4($v0)
.L1320:
/* 1320 */ lh     $t6, 0x62($t3)
/* 1324 */ addiu  $a0, $a0, 0x1
/* 1328 */ addiu  $a1, $a1, 0x10
/* 132C */ slt    $at, $a0, $t6
/* 1330 */ bnez   $at, .L12D0
/* 1334 */ addiu  $v1, $v1, 0x10
.L1338:
/* 1338 */ cvt.s.w $f10, $f8
/* 133C */ swc1   $f6, 0x4($s0)
/* 1340 */ cvt.s.w $f18, $f16
/* 1344 */ swc1   $f10, 0x8($s0)
/* 1348 */ swc1   $f18, 0xC($s0)
/* 134C */ lwc1   $f4, 0x4($s0)
.L1350:
/* 1350 */ lwc1   $f6, 0x8($s0)
/* 1354 */ lwc1   $f8, 0xC($s0)
/* 1358 */ lw     $t9, GOT_text($gp)
/* 135C */ swc1   $f4, 0x10($s0)
/* 1360 */ swc1   $f6, 0x14($s0)
/* 1364 */ swc1   $f8, 0x18($s0)
/* 1368 */ addiu  $t9, $t9, %lo(DBExpWall_initPiece)
/* 136C */ lw     $a0, 0x48($sp)
/* 1370 */ or     $a1, $s0, $zero
/* 1374 */ jalr   $t9
/* 1378 */ or     $a2, $s5, $zero
/* 137C */ lw     $gp, 0x3C($sp)
/* 1380 */ sb     $s7, 0x6B($s0)
/* 1384 */ lh     $a0, 0x3E($s5)
/* 1388 */ lw     $t9, GOT_bitTableGet($gp)
/* 138C */ jalr   $t9
/* 1390 */ nop
/* 1394 */ beqz   $v0, .L13A4
/* 1398 */ lw     $gp, 0x3C($sp)
/* 139C */ b      .L13A8
/* 13A0 */ sb     $fp, 0x6A($s0)
.L13A4:
/* 13A4 */ sb     $zero, 0x6A($s0)
.L13A8:
/* 13A8 */ lbu    $t7, 0x1F80($s3)
/* 13AC */ addiu  $s1, $s1, 0x1
/* 13B0 */ addiu  $s2, $s2, 0x1
/* 13B4 */ slt    $at, $s1, $t7
/* 13B8 */ bnez   $at, .L1180
/* 13BC */ addiu  $s0, $s0, 0x70
.L13C0:
/* 13C0 */ lw     $ra, 0x44($sp)
/* 13C4 */ ldc1   $f20, 0x10($sp)
/* 13C8 */ lw     $s0, 0x1C($sp)
/* 13CC */ lw     $s1, 0x20($sp)
/* 13D0 */ lw     $s2, 0x24($sp)
/* 13D4 */ lw     $s3, 0x28($sp)
/* 13D8 */ lw     $s4, 0x2C($sp)
/* 13DC */ lw     $s5, 0x30($sp)
/* 13E0 */ lw     $s6, 0x34($sp)
/* 13E4 */ lw     $s7, 0x38($sp)
/* 13E8 */ lw     $fp, 0x40($sp)
/* 13EC */ jr     $ra
/* 13F0 */ addiu  $sp, $sp, 0x48

# grows a crack along the model's vertices that are marked by the colour (0x69, 0x78, 0x9E)
glabel DBExpWall_growCrack
/* 13F4 */ lui    $gp, 0x0
/* 13F8 */ ori    $gp, $gp, 0x0
/* 13FC */ nop
/* 1400 */ mtc1   $a3, $f12
/* 1404 */ sw     $a0, 0x0($sp)
/* 1408 */ lui    $at, 0x437F
/* 140C */ mtc1   $at, $f4
/* 1410 */ lw     $t1, 0x198($a1)
/* 1414 */ addiu  $t7, $zero, 0xFF
/* 1418 */ mul.s  $f6, $f12, $f4
/* 141C */ slti   $at, $t1, 0x3
/* 1420 */ addiu  $t0, $t1, -0x1
/* 1424 */ trunc.w.s $f8, $f6
/* 1428 */ mfc1   $v1, $f8
/* 142C */ nop
/* 1430 */ or     $v0, $v1, $zero
/* 1434 */ bnez   $at, .L1520
/* 1438 */ subu   $a3, $t7, $v1
/* 143C */ beql   $v1, $zero, .L14F0
/* 1440 */ lw     $t6, 0x0($a1)
/* 1444 */ lw     $t8, 0x0($a1)
/* 1448 */ sll    $v1, $t0, 4
/* 144C */ addu   $a0, $t8, $v1
/* 1450 */ lh     $t9, 0x10($a0)
/* 1454 */ lh     $t6, -0x10($a0)
/* 1458 */ multu  $t9, $v0
/* 145C */ mflo   $t5
/* 1460 */ nop
/* 1464 */ nop
/* 1468 */ multu  $t6, $a3
/* 146C */ mflo   $t7
/* 1470 */ addu   $t8, $t5, $t7
/* 1474 */ sra    $t9, $t8, 8
/* 1478 */ sh     $t9, 0x0($a0)
/* 147C */ lw     $t6, 0x0($a1)
/* 1480 */ addu   $a0, $t6, $v1
/* 1484 */ lh     $t5, 0x12($a0)
/* 1488 */ lh     $t8, -0xE($a0)
/* 148C */ multu  $t5, $v0
/* 1490 */ mflo   $t7
/* 1494 */ nop
/* 1498 */ nop
/* 149C */ multu  $t8, $a3
/* 14A0 */ mflo   $t9
/* 14A4 */ addu   $t6, $t7, $t9
/* 14A8 */ sra    $t5, $t6, 8
/* 14AC */ sh     $t5, 0x2($a0)
/* 14B0 */ lw     $t8, 0x0($a1)
/* 14B4 */ addu   $a0, $t8, $v1
/* 14B8 */ lh     $t7, 0x14($a0)
/* 14BC */ lh     $t6, -0xC($a0)
/* 14C0 */ multu  $t7, $v0
/* 14C4 */ or     $v0, $zero, $zero
/* 14C8 */ mflo   $t9
/* 14CC */ nop
/* 14D0 */ nop
/* 14D4 */ multu  $t6, $a3
/* 14D8 */ mflo   $t5
/* 14DC */ addu   $t8, $t9, $t5
/* 14E0 */ sra    $t7, $t8, 8
/* 14E4 */ jr     $ra
/* 14E8 */ sh     $t7, 0x4($a0)
/* 14EC */ lw     $t6, 0x0($a1)
.L14F0:
/* 14F0 */ sll    $v1, $t0, 4
/* 14F4 */ addu   $a0, $t6, $v1
/* 14F8 */ lh     $t9, 0x10($a0)
/* 14FC */ sh     $t9, 0x0($a0)
/* 1500 */ lw     $t5, 0x0($a1)
/* 1504 */ addu   $a0, $t5, $v1
/* 1508 */ lh     $t8, 0x12($a0)
/* 150C */ sh     $t8, 0x2($a0)
/* 1510 */ lw     $t7, 0x0($a1)
/* 1514 */ addu   $a0, $t7, $v1
/* 1518 */ lh     $t6, 0x14($a0)
/* 151C */ sh     $t6, 0x4($a0)
.L1520:
/* 1520 */ lw     $t9, 0x0($sp)
/* 1524 */ sll    $t8, $a2, 2
/* 1528 */ lw     $t6, 0x1A0($a1)
/* 152C */ lw     $t5, 0x7C($t9)
/* 1530 */ addiu  $t9, $t6, 0x1
/* 1534 */ addu   $t7, $t5, $t8
/* 1538 */ lw     $v0, 0x0($t7)
/* 153C */ or     $a0, $t9, $zero
/* 1540 */ lw     $v1, 0x0($v0)
/* 1544 */ sw     $t9, 0x1A0($a1)
/* 1548 */ lh     $a3, 0x62($v1)
/* 154C */ slt    $at, $t9, $a3
/* 1550 */ bnel   $at, $zero, .L1564
/* 1554 */ lw     $t5, 0x4($v1)
/* 1558 */ jr     $ra
/* 155C */ addiu  $v0, $zero, 0x1
/* 1560 */ lw     $t5, 0x4($v1)
.L1564:
/* 1564 */ sll    $t8, $a0, 4
/* 1568 */ addiu  $t0, $zero, 0x69
/* 156C */ addu   $v0, $t5, $t8
/* 1570 */ lbu    $t7, 0xC($v0)
/* 1574 */ lw     $a2, 0x0($a1)
/* 1578 */ slt    $at, $a0, $a3
/* 157C */ bnel   $t0, $t7, .L15A4
/* 1580 */ addiu  $t1, $zero, 0x78
/* 1584 */ lbu    $t6, 0xD($v0)
/* 1588 */ addiu  $t1, $zero, 0x78
/* 158C */ bnel   $t1, $t6, .L15A4
/* 1590 */ addiu  $t1, $zero, 0x78
/* 1594 */ lbu    $t9, 0xE($v0)
/* 1598 */ addiu  $t2, $zero, 0x9E
/* 159C */ beq    $t2, $t9, .L15F0
/* 15A0 */ addiu  $t1, $zero, 0x78
.L15A4:
/* 15A4 */ beqz   $at, .L15F0
/* 15A8 */ addiu  $t2, $zero, 0x9E
/* 15AC */ addiu  $t5, $a0, 0x1
.L15B0:
/* 15B0 */ sw     $t5, 0x1A0($a1)
/* 15B4 */ lbu    $t8, 0x1C($v0)
/* 15B8 */ addiu  $v0, $v0, 0x10
/* 15BC */ bnel   $t0, $t8, .L15E0
/* 15C0 */ lw     $a0, 0x1A0($a1)
/* 15C4 */ lbu    $t7, 0xD($v0)
/* 15C8 */ bnel   $t1, $t7, .L15E0
/* 15CC */ lw     $a0, 0x1A0($a1)
/* 15D0 */ lbu    $t6, 0xE($v0)
/* 15D4 */ beql   $t2, $t6, .L15F4
/* 15D8 */ lw     $t5, 0x1A0($a1)
/* 15DC */ lw     $a0, 0x1A0($a1)
.L15E0:
/* 15E0 */ lh     $t9, 0x62($v1)
/* 15E4 */ slt    $at, $a0, $t9
/* 15E8 */ bnel   $at, $zero, .L15B0
/* 15EC */ addiu  $t5, $a0, 0x1
.L15F0:
/* 15F0 */ lw     $t5, 0x1A0($a1)
.L15F4:
/* 15F4 */ lh     $t8, 0x62($v1)
/* 15F8 */ slt    $at, $t5, $t8
/* 15FC */ bnel   $at, $zero, .L1610
/* 1600 */ lw     $t6, 0x198($a1)
/* 1604 */ jr     $ra
/* 1608 */ addiu  $v0, $zero, 0x1
/* 160C */ lw     $t6, 0x198($a1)
.L1610:
/* 1610 */ lw     $t7, 0x0($a1)
/* 1614 */ addiu  $t4, $zero, 0xFF
/* 1618 */ sll    $t9, $t6, 4
/* 161C */ addu   $t5, $t7, $t9
/* 1620 */ sb     $t4, 0xC($t5)
/* 1624 */ lw     $t6, 0x198($a1)
/* 1628 */ lw     $t8, 0x0($a1)
/* 162C */ sll    $t7, $t6, 4
/* 1630 */ addu   $t9, $t8, $t7
/* 1634 */ sb     $t4, 0xD($t9)
/* 1638 */ lw     $t6, 0x198($a1)
/* 163C */ lw     $t5, 0x0($a1)
/* 1640 */ sll    $t8, $t6, 4
/* 1644 */ addu   $t7, $t5, $t8
/* 1648 */ sb     $t4, 0xE($t7)
/* 164C */ lw     $t6, 0x198($a1)
/* 1650 */ lw     $t9, 0x0($a1)
/* 1654 */ sll    $t5, $t6, 4
/* 1658 */ addu   $t8, $t9, $t5
/* 165C */ sb     $zero, 0xF($t8)
/* 1660 */ lh     $t7, 0x0($a2)
/* 1664 */ lh     $a0, 0x0($v0)
/* 1668 */ lh     $t5, 0x2($a2)
/* 166C */ lh     $t0, 0x2($v0)
/* 1670 */ subu   $t6, $a0, $t7
/* 1674 */ sll    $t9, $t6, 1
/* 1678 */ lh     $t6, 0x4($a2)
/* 167C */ lh     $t3, 0x4($v0)
/* 1680 */ lw     $t1, 0x198($a1)
/* 1684 */ addu   $v1, $a0, $t9
/* 1688 */ subu   $t8, $t0, $t5
/* 168C */ subu   $t9, $t3, $t6
/* 1690 */ sll    $t7, $t8, 1
/* 1694 */ sll    $t5, $t9, 1
/* 1698 */ slti   $at, $t1, 0x2
/* 169C */ addu   $a3, $t0, $t7
/* 16A0 */ bnez   $at, .L172C
/* 16A4 */ addu   $t2, $t3, $t5
/* 16A8 */ lw     $t8, 0x0($a1)
/* 16AC */ sll    $t7, $t1, 4
/* 16B0 */ addu   $v0, $t8, $t7
/* 16B4 */ lh     $t6, -0x10($v0)
/* 16B8 */ sh     $t6, 0x0($v0)
/* 16BC */ lw     $t5, 0x198($a1)
/* 16C0 */ lw     $t9, 0x0($a1)
/* 16C4 */ sll    $t8, $t5, 4
/* 16C8 */ addu   $v0, $t9, $t8
/* 16CC */ lh     $t7, -0xE($v0)
/* 16D0 */ sh     $t7, 0x2($v0)
/* 16D4 */ lw     $t5, 0x198($a1)
/* 16D8 */ lw     $t6, 0x0($a1)
/* 16DC */ sll    $t9, $t5, 4
/* 16E0 */ addu   $v0, $t6, $t9
/* 16E4 */ lh     $t8, -0xC($v0)
/* 16E8 */ sh     $t8, 0x4($v0)
/* 16EC */ lw     $t5, 0x198($a1)
/* 16F0 */ lw     $t7, 0x0($a1)
/* 16F4 */ sll    $t6, $t5, 4
/* 16F8 */ addu   $t9, $t7, $t6
/* 16FC */ sh     $v1, 0x10($t9)
/* 1700 */ lw     $t5, 0x198($a1)
/* 1704 */ lw     $t8, 0x0($a1)
/* 1708 */ sll    $t7, $t5, 4
/* 170C */ addu   $t6, $t8, $t7
/* 1710 */ sh     $a3, 0x12($t6)
/* 1714 */ lw     $t5, 0x198($a1)
/* 1718 */ lw     $t9, 0x0($a1)
/* 171C */ sll    $t8, $t5, 4
/* 1720 */ addu   $t7, $t9, $t8
/* 1724 */ b      .L1764
/* 1728 */ sh     $t2, 0x14($t7)
.L172C:
/* 172C */ lw     $t6, 0x0($a1)
/* 1730 */ sll    $t5, $t1, 4
/* 1734 */ addu   $t9, $t6, $t5
/* 1738 */ sh     $v1, 0x0($t9)
/* 173C */ lw     $t7, 0x198($a1)
/* 1740 */ lw     $t8, 0x0($a1)
/* 1744 */ sll    $t6, $t7, 4
/* 1748 */ addu   $t5, $t8, $t6
/* 174C */ sh     $a3, 0x2($t5)
/* 1750 */ lw     $t7, 0x198($a1)
/* 1754 */ lw     $t9, 0x0($a1)
/* 1758 */ sll    $t8, $t7, 4
/* 175C */ addu   $t6, $t9, $t8
/* 1760 */ sh     $t2, 0x4($t6)
.L1764:
/* 1764 */ lw     $t1, 0x198($a1)
/* 1768 */ or     $v0, $zero, $zero
/* 176C */ slti   $at, $t1, 0x2
/* 1770 */ bnel   $at, $zero, .L17C8
/* 1774 */ addiu  $t7, $t1, 0x1
/* 1778 */ lw     $t5, 0x19C($a1)
/* 177C */ sll    $t7, $t5, 4
/* 1780 */ addu   $t9, $a1, $t7
/* 1784 */ sb     $zero, 0x9($t9)
/* 1788 */ lw     $t5, 0x19C($a1)
/* 178C */ lw     $t8, 0x198($a1)
/* 1790 */ sll    $t7, $t5, 4
/* 1794 */ addu   $t9, $a1, $t7
/* 1798 */ addiu  $t6, $t8, -0x1
/* 179C */ sb     $t6, 0xA($t9)
/* 17A0 */ lw     $t5, 0x19C($a1)
/* 17A4 */ lw     $t8, 0x198($a1)
/* 17A8 */ sll    $t7, $t5, 4
/* 17AC */ addu   $t6, $a1, $t7
/* 17B0 */ sb     $t8, 0xB($t6)
/* 17B4 */ lw     $t9, 0x19C($a1)
/* 17B8 */ lw     $t1, 0x198($a1)
/* 17BC */ addiu  $t5, $t9, 0x1
/* 17C0 */ sw     $t5, 0x19C($a1)
/* 17C4 */ addiu  $t7, $t1, 0x1
.L17C8:
/* 17C8 */ sw     $t7, 0x198($a1)
/* 17CC */ jr     $ra
/* 17D0 */ nop

# draws the triangles of the crack
glabel DBExpWall_drawCrack
/* 17D4 */ lui    $gp, 0x0
/* 17D8 */ ori    $gp, $gp, 0x0
/* 17DC */ nop
/* 17E0 */ addiu  $sp, $sp, -0x30
/* 17E4 */ sw     $s0, 0x24($sp)
/* 17E8 */ sw     $a2, 0x38($sp)
/* 17EC */ or     $a2, $a0, $zero
/* 17F0 */ or     $s0, $a1, $zero
/* 17F4 */ sw     $ra, 0x2C($sp)
/* 17F8 */ sw     $gp, 0x28($sp)
/* 17FC */ sw     $a0, 0x30($sp)
/* 1800 */ sw     $a3, 0x3C($sp)
/* 1804 */ lw     $t9, GOT_camPushTransform($gp)
/* 1808 */ mtc1   $zero, $f4
/* 180C */ or     $a0, $s0, $zero
/* 1810 */ lw     $a1, 0x38($sp)
/* 1814 */ lui    $a3, 0x3F80
/* 1818 */ sw     $zero, 0x14($sp)
/* 181C */ jalr   $t9
/* 1820 */ swc1   $f4, 0x10($sp)
/* 1824 */ lw     $gp, 0x28($sp)
/* 1828 */ addiu  $t6, $zero, 0x7D
/* 182C */ sw     $t6, 0x10($sp)
/* 1830 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 1834 */ or     $a0, $s0, $zero
/* 1838 */ addiu  $a1, $zero, 0xFF
/* 183C */ addiu  $a2, $zero, 0xFF
/* 1840 */ jalr   $t9
/* 1844 */ addiu  $a3, $zero, 0xFF
/* 1848 */ lw     $gp, 0x28($sp)
/* 184C */ lui    $a3, 0x8000
/* 1850 */ addiu  $t7, $zero, 0x1
/* 1854 */ lw     $t9, GOT_texSetup($gp)
/* 1858 */ sw     $t7, 0x18($sp)
/* 185C */ ori    $a3, $a3, 0x12
/* 1860 */ or     $a0, $s0, $zero
/* 1864 */ or     $a1, $zero, $zero
/* 1868 */ or     $a2, $zero, $zero
/* 186C */ sw     $zero, 0x10($sp)
/* 1870 */ jalr   $t9
/* 1874 */ sw     $zero, 0x14($sp)
/* 1878 */ lw     $gp, 0x28($sp)
/* 187C */ lw     $t0, 0x3C($sp)
/* 1880 */ lw     $v1, 0x0($s0)
/* 1884 */ lui    $at, 0x100
/* 1888 */ addiu  $t8, $v1, 0x8
/* 188C */ sw     $t8, 0x0($s0)
/* 1890 */ lw     $a3, 0x198($t0)
/* 1894 */ andi   $t9, $a3, 0xFF
/* 1898 */ sll    $t1, $t9, 12
/* 189C */ andi   $t3, $a3, 0x7F
/* 18A0 */ sll    $t4, $t3, 1
/* 18A4 */ or     $t2, $t1, $at
/* 18A8 */ or     $t5, $t2, $t4
/* 18AC */ sw     $t5, 0x0($v1)
/* 18B0 */ lw     $t6, 0x0($t0)
/* 18B4 */ lui    $at, 0x8000
/* 18B8 */ addu   $t7, $t6, $at
/* 18BC */ sw     $t7, 0x4($v1)
/* 18C0 */ lw     $t9, GOT_dlTriangles($gp)
/* 18C4 */ or     $a0, $s0, $zero
/* 18C8 */ addiu  $a1, $t0, 0x8
/* 18CC */ jalr   $t9
/* 18D0 */ lw     $a2, 0x19C($t0)
/* 18D4 */ lw     $gp, 0x28($sp)
/* 18D8 */ lw     $ra, 0x2C($sp)
/* 18DC */ lw     $s0, 0x24($sp)
/* 18E0 */ addiu  $sp, $sp, 0x30
/* 18E4 */ jr     $ra
/* 18E8 */ nop

# reads the model numbers of the objects of group 0x29
glabel DBExpWall_collectPieces
/* 18EC */ lui    $gp, 0x0
/* 18F0 */ ori    $gp, $gp, 0x0
/* 18F4 */ nop
/* 18F8 */ addiu  $sp, $sp, -0x30
/* 18FC */ sw     $ra, 0x1C($sp)
/* 1900 */ sw     $gp, 0x18($sp)
/* 1904 */ sw     $a1, 0x34($sp)
/* 1908 */ or     $a2, $a0, $zero
/* 190C */ lw     $t9, GOT_objGetGroup($gp)
/* 1910 */ addiu  $a0, $zero, 0x29
/* 1914 */ addiu  $a1, $sp, 0x28
/* 1918 */ jalr   $t9
/* 191C */ sw     $a2, 0x30($sp)
/* 1920 */ lw     $t6, 0x28($sp)
/* 1924 */ lw     $gp, 0x18($sp)
/* 1928 */ lw     $a2, 0x30($sp)
/* 192C */ or     $a0, $v0, $zero
/* 1930 */ blez   $t6, .L197C
/* 1934 */ or     $v1, $zero, $zero
/* 1938 */ sll    $t7, $v1, 2
.L193C:
/* 193C */ addu   $t8, $a0, $t7
/* 1940 */ lw     $t9, 0x0($t8)
/* 1944 */ addu   $t0, $a2, $v1
/* 1948 */ lb     $v0, 0xAD($t9)
/* 194C */ slti   $at, $v0, 0x6
/* 1950 */ beql   $at, $zero, .L1964
/* 1954 */ or     $a0, $zero, $zero
/* 1958 */ b      .L1968
/* 195C */ sb     $v0, 0x0($t0)
/* 1960 */ or     $a0, $zero, $zero
.L1964:
/* 1964 */ lw     $v1, 0x28($sp)
.L1968:
/* 1968 */ lw     $t1, 0x28($sp)
/* 196C */ addiu  $v1, $v1, 0x1
/* 1970 */ slt    $at, $v1, $t1
/* 1974 */ bnel   $at, $zero, .L193C
/* 1978 */ sll    $t7, $v1, 2
.L197C:
/* 197C */ lw     $t2, 0x28($sp)
/* 1980 */ lw     $t3, 0x34($sp)
/* 1984 */ or     $v0, $a0, $zero
/* 1988 */ sb     $t2, 0x0($t3)
/* 198C */ lw     $ra, 0x1C($sp)
/* 1990 */ jr     $ra
/* 1994 */ addiu  $sp, $sp, 0x30
/* 1998 */ nop
/* 199C */ nop

dll_rodata
ro_0:
    .asciz " Romdef %i "
    .balign 4
    .asciz " Lists is not given for object "
    .balign 4
    .asciz " Setting Old Position "
    .balign 4
    .asciz " FinalSetPosList for ident %i \n {"
    .balign 4
    .asciz " {%f,%f,%f},"
    .balign 4
    .word 0x207D3B20
    .word 0x00000000
    .asciz " No pieaces %i Not Equal Amt %i "
    .balign 4
    .asciz " Sorry You have no displacement for the force "
    .balign 4
    .asciz "Error in setting up Explode Pieace List"
    .balign 4
ro_FC:
    .word 0xBD8F5C29  # -0.07f
ro_100:
    .word 0x3D4CCCCD  # 0.05f
ro_104:
    .word 0x3F19999A  # 0.6f
ro_108:
    .word 0x3E19999A  # 0.15f
ro_10C:
    .word 0x3DCCCCCD  # 0.1f
ro_110:
    .word 0x3D8F5C29  # 0.07f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0xC665046C
    .word 0x44E9DD2F  # 1870.91f
    .word 0x46AE85FA
    .word 0xC664F5A6
    .word 0x44E99E14  # 1868.94f
    .word 0x46AE9C62
    .word 0xC6652002
    .word 0x44EA1AA8  # 1872.83f
    .word 0x46AE79DF
    .word 0xC6652B49
    .word 0x44EA1C83  # 1872.89f
    .word 0x46AE6563
    .word 0xC664EB2B
    .word 0x44EA2F54  # 1873.48f
    .word 0x46AE7867
    .word 0xC6652056
    .word 0x44E9A8AC  # 1869.27f
    .word 0x46AE6BFD
    .word 0xC664DE27
    .word 0x44E9D744  # 1870.73f
    .word 0x46AE78B5
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0xC6649597
    .word 0x44ED63BE  # 1899.12f
    .word 0x46AE772A
    .word 0xC66491B3
    .word 0x44ED1083  # 1896.52f
    .word 0x46AEC574
    .word 0xC6642D90
    .word 0x44ECD810  # 1894.75f
    .word 0x46AE9E63
    .word 0xC66434CC
    .word 0x44ED6C42  # 1899.38f
    .word 0x46AECBE1
    .word 0xC6644893
    .word 0x44ECD0CD  # 1894.53f
    .word 0x46AE6550
    .word 0xC664EA86
    .word 0x44ED109C  # 1896.52f
    .word 0x46AE5F74
    .word 0xC6650039
    .word 0x44ED185A  # 1896.76f
    .word 0x46AE9C92
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_2D0:
    .word 0x462F6C00
    .word 0x462F7000  # 11228f
    .word 0x00000000
    .word 0x00000000
data_2E0:
    .word 0x02000000
data_2E4:
    .word 0x3D4CCCCD  # 0.05f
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
