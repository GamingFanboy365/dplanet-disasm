# DLL 4 (id 0x4): race (checkpoint racing: "racePostion")
# text 0x2010, rodata 0x90, data 0x0, bss 0x6B0
.include "dll.inc"

dll_header 15, 1, 0
dll_ctor   race_ctor
dll_dtor   race_dtor
dll_export raceClear  # 0
dll_export raceAddPoint  # 1
dll_export raceRemovePoint  # 2
dll_export raceFindSection  # 3
dll_export raceUpdateProgress  # 4
dll_export raceMoveAlong  # 5
dll_export raceReturnOneExport6  # 6
dll_export raceChooseNext  # 7
dll_export raceFindPoint  # 8
dll_export raceInitProgress  # 9
dll_export raceAddRacer  # 10
dll_export raceGetRacers  # 11
dll_export raceGetPosition  # 12
dll_export raceGetRacerAt  # 13
dll_export raceSwapLists  # 14
dll_header_end

dll_got
got_func   raceClear, 0x10
got_func   raceFindPoint, 0x14
got_import mathSinF, 0x18
got_import mathCosF, 0x1C
got_import sqrtf, 0x20
got_import arctan2f, 0x24
got_import curveEvalHermite, 0x28
got_import mathRnd, 0x2C
dll_gp_relocs
    .word race_ctor
    .word raceClear
    .word raceAddPoint
    .word raceRemovePoint
    .word raceFindSection
    .word raceUpdateProgress
    .word raceAddRacer
    .word raceInitProgress
    .word raceGetRacers
    .word raceSwapLists
    .word raceGetRacerAt
    .word raceGetPosition
    .word raceMoveAlong
    .word raceChooseNext
    .word raceEvalSection
    .word raceFindPoint
dll_data_relocs
dll_got_end

dll_text

glabel race_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x20
/* 0010 */ sw     $ra, 0x1C($sp)
/* 0014 */ sw     $gp, 0x18($sp)
/* 0018 */ sw     $a0, 0x20($sp)
/* 001C */ lw     $t9, GOT_raceClear($gp)
/* 0020 */ jalr   $t9
/* 0024 */ nop
/* 0028 */ lw     $gp, 0x18($sp)
/* 002C */ lw     $ra, 0x1C($sp)
/* 0030 */ lw     $t6, GOT_bss($gp)
/* 0034 */ lw     $at, GOT_bss($gp)
/* 0038 */ lw     $t7, GOT_bss($gp)
/* 003C */ addiu  $t6, $t6, %lo(bss_0)
/* 0040 */ sw     $t6, %lo(bss_50)($at)
/* 0044 */ lw     $at, GOT_bss($gp)
/* 0048 */ addiu  $t7, $t7, %lo(bss_28)
/* 004C */ sw     $t7, %lo(bss_54)($at)
/* 0050 */ jr     $ra
/* 0054 */ addiu  $sp, $sp, 0x20

glabel race_dtor
/* 0058 */ sw     $a0, 0x0($sp)
/* 005C */ jr     $ra
/* 0060 */ nop

# No race points.
# export 0
glabel raceClear
/* 0064 */ lui    $gp, 0x0
/* 0068 */ ori    $gp, $gp, 0x0
/* 006C */ nop
/* 0070 */ lw     $at, GOT_bss($gp)
/* 0074 */ sw     $zero, %lo(bss_6A0)($at)
/* 0078 */ jr     $ra
/* 007C */ nop

# Adds a race point, sorted by its number.
# export 1
glabel raceAddPoint
/* 0080 */ lui    $gp, 0x0
/* 0084 */ ori    $gp, $gp, 0x0
/* 0088 */ nop
/* 008C */ lw     $t1, GOT_bss($gp)
/* 0090 */ or     $a1, $a0, $zero
/* 0094 */ addiu  $t1, $t1, %lo(bss_6A0)
/* 0098 */ lw     $v1, 0x0($t1)
/* 009C */ or     $v0, $zero, $zero
/* 00A0 */ blez   $v1, .LEC
/* 00A4 */ nop
/* 00A8 */ lw     $t6, GOT_bss($gp)
/* 00AC */ lw     $a0, 0x14($a1)
/* 00B0 */ lw     $t6, %lo(bss_60)($t6)
/* 00B4 */ sltu   $at, $t6, $a0
/* 00B8 */ beqz   $at, .LEC
/* 00BC */ nop
/* 00C0 */ lw     $a2, GOT_bss($gp)
/* 00C4 */ addiu  $a2, $a2, %lo(bss_60)
/* 00C8 */ addiu  $v0, $v0, 0x1
.LCC:
/* 00CC */ slt    $at, $v0, $v1
/* 00D0 */ beqz   $at, .LEC
/* 00D4 */ sll    $t7, $v0, 3
/* 00D8 */ addu   $t8, $a2, $t7
/* 00DC */ lw     $t9, 0x0($t8)
/* 00E0 */ sltu   $at, $t9, $a0
/* 00E4 */ bnel   $at, $zero, .LCC
/* 00E8 */ addiu  $v0, $v0, 0x1
.LEC:
/* 00EC */ lw     $t3, GOT_bss($gp)
/* 00F0 */ sll    $t2, $v0, 3
/* 00F4 */ slt    $at, $v0, $v1
/* 00F8 */ addiu  $t3, $t3, %lo(bss_60)
/* 00FC */ or     $a2, $v1, $zero
/* 0100 */ beqz   $at, .L134
/* 0104 */ addu   $a0, $t2, $t3
/* 0108 */ sll    $t4, $a2, 3
/* 010C */ sll    $t5, $v0, 3
/* 0110 */ addu   $t0, $t5, $t3
/* 0114 */ addu   $a3, $t4, $t3
.L118:
/* 0118 */ lw     $t6, -0x4($a3)
/* 011C */ lw     $t7, -0x8($a3)
/* 0120 */ addiu  $a3, $a3, -0x8
/* 0124 */ sltu   $at, $t0, $a3
/* 0128 */ sw     $t6, 0xC($a3)
/* 012C */ bnez   $at, .L118
/* 0130 */ sw     $t7, 0x8($a3)
.L134:
/* 0134 */ addiu  $t8, $v1, 0x1
/* 0138 */ sw     $t8, 0x0($t1)
/* 013C */ sw     $a1, 0x4($a0)
/* 0140 */ lw     $t9, 0x14($a1)
/* 0144 */ sw     $t9, 0x0($a0)
/* 0148 */ jr     $ra
/* 014C */ nop

# Takes a race point out of the list.
# export 2
glabel raceRemovePoint
/* 0150 */ lui    $gp, 0x0
/* 0154 */ ori    $gp, $gp, 0x0
/* 0158 */ nop
/* 015C */ lw     $a2, GOT_bss($gp)
/* 0160 */ addiu  $a2, $a2, %lo(bss_6A0)
/* 0164 */ lw     $v1, 0x0($a2)
/* 0168 */ or     $v0, $zero, $zero
/* 016C */ blez   $v1, .L1B0
/* 0170 */ addiu  $t0, $v1, -0x1
/* 0174 */ lw     $t6, GOT_bss($gp)
/* 0178 */ lw     $a1, 0x14($a0)
/* 017C */ lw     $t6, %lo(bss_60)($t6)
/* 0180 */ beql   $a1, $t6, .L1B4
/* 0184 */ slt    $at, $v0, $v1
/* 0188 */ lw     $a0, GOT_bss($gp)
/* 018C */ addiu  $a0, $a0, %lo(bss_60)
/* 0190 */ addiu  $v0, $v0, 0x1
.L194:
/* 0194 */ slt    $at, $v0, $v1
/* 0198 */ beqz   $at, .L1B0
/* 019C */ sll    $t7, $v0, 3
/* 01A0 */ addu   $t8, $a0, $t7
/* 01A4 */ lw     $t9, 0x0($t8)
/* 01A8 */ bnel   $a1, $t9, .L194
/* 01AC */ addiu  $v0, $v0, 0x1
.L1B0:
/* 01B0 */ slt    $at, $v0, $v1
.L1B4:
/* 01B4 */ beqz   $at, .L1F8
/* 01B8 */ slt    $at, $v0, $t0
/* 01BC */ beqz   $at, .L1F8
/* 01C0 */ sw     $t0, 0x0($a2)
/* 01C4 */ lw     $t2, GOT_bss($gp)
/* 01C8 */ sll    $t1, $v0, 3
/* 01CC */ sll    $t3, $t0, 3
/* 01D0 */ addiu  $t2, $t2, %lo(bss_60)
/* 01D4 */ addu   $a0, $t1, $t2
/* 01D8 */ addu   $a1, $t3, $t2
.L1DC:
/* 01DC */ lw     $t4, 0xC($a0)
/* 01E0 */ lw     $t5, 0x8($a0)
/* 01E4 */ addiu  $a0, $a0, 0x8
/* 01E8 */ sltu   $at, $a0, $a1
/* 01EC */ sw     $t4, -0x4($a0)
/* 01F0 */ bnez   $at, .L1DC
/* 01F4 */ sw     $t5, -0x8($a0)
.L1F8:
/* 01F8 */ jr     $ra
/* 01FC */ nop

# Finds between which race points an object is.
# export 3
glabel raceFindSection
/* 0200 */ lui    $gp, 0x0
/* 0204 */ ori    $gp, $gp, 0x0
/* 0208 */ nop
/* 020C */ addiu  $sp, $sp, -0x2D0
/* 0210 */ sw     $s0, 0x44($sp)
/* 0214 */ lw     $s0, GOT_bss($gp)
/* 0218 */ sw     $s6, 0x5C($sp)
/* 021C */ sw     $s1, 0x48($sp)
/* 0220 */ or     $s1, $a2, $zero
/* 0224 */ or     $s6, $a0, $zero
/* 0228 */ sw     $ra, 0x6C($sp)
/* 022C */ sw     $fp, 0x68($sp)
/* 0230 */ sw     $gp, 0x64($sp)
/* 0234 */ sw     $s7, 0x60($sp)
/* 0238 */ sw     $s5, 0x58($sp)
/* 023C */ sw     $s4, 0x54($sp)
/* 0240 */ sw     $s3, 0x50($sp)
/* 0244 */ sw     $s2, 0x4C($sp)
/* 0248 */ sdc1   $f30, 0x38($sp)
/* 024C */ sdc1   $f28, 0x30($sp)
/* 0250 */ sdc1   $f26, 0x28($sp)
/* 0254 */ sdc1   $f24, 0x20($sp)
/* 0258 */ sdc1   $f22, 0x18($sp)
/* 025C */ sdc1   $f20, 0x10($sp)
/* 0260 */ sw     $a1, 0x2D4($sp)
/* 0264 */ addiu  $s0, $s0, %lo(bss_6A0)
/* 0268 */ lw     $a3, 0x0($s0)
/* 026C */ or     $s5, $zero, $zero
/* 0270 */ or     $s2, $zero, $zero
/* 0274 */ blez   $a3, .L294
/* 0278 */ addiu  $a0, $sp, 0x8C
/* 027C */ addu   $v0, $a3, $a0
.L280:
/* 0280 */ addiu  $a0, $a0, 0x1
/* 0284 */ sltu   $at, $a0, $v0
/* 0288 */ bnez   $at, .L280
/* 028C */ sb     $zero, -0x1($a0)
/* 0290 */ or     $s2, $zero, $zero
.L294:
/* 0294 */ lw     $t9, GOT_raceFindPoint($gp)
/* 0298 */ lw     $t7, 0x2D4($sp)
/* 029C */ addiu  $a1, $sp, 0x258
/* 02A0 */ jalr   $t9
/* 02A4 */ lw     $a0, 0x10($t7)
/* 02A8 */ beqz   $v0, .L2C8
/* 02AC */ lw     $gp, 0x64($sp)
/* 02B0 */ lw     $v0, 0x258($sp)
/* 02B4 */ lw     $a3, GOT_bss($gp)
/* 02B8 */ addiu  $s5, $zero, 0x1
/* 02BC */ sw     $v0, 0x154($sp)
/* 02C0 */ b      .L3DC
/* 02C4 */ lw     $a3, %lo(bss_6A0)($a3)
.L2C8:
/* 02C8 */ lw     $a3, 0x0($s0)
/* 02CC */ addiu  $a0, $sp, 0x8C
/* 02D0 */ lui    $at, 0x48C8
/* 02D4 */ blez   $a3, .L3DC
/* 02D8 */ addiu  $fp, $sp, 0x8C
/* 02DC */ lw     $a1, GOT_bss($gp)
/* 02E0 */ mtc1   $at, $f2
/* 02E4 */ addiu  $a2, $zero, -0x1
/* 02E8 */ addiu  $a1, $a1, %lo(bss_60)
.L2EC:
/* 02EC */ lb     $t8, 0x0($a0)
/* 02F0 */ lw     $s0, 0x4($a1)
/* 02F4 */ addiu  $a0, $a0, 0x1
/* 02F8 */ bnel   $t8, $zero, .L3D0
/* 02FC */ addiu  $s2, $s2, 0x1
/* 0300 */ beql   $s1, $a2, .L318
/* 0304 */ lwc1   $f4, 0x8($s0)
/* 0308 */ lb     $t9, 0x28($s0)
/* 030C */ bnel   $s1, $t9, .L3D0
/* 0310 */ addiu  $s2, $s2, 0x1
/* 0314 */ lwc1   $f4, 0x8($s0)
.L318:
/* 0318 */ lwc1   $f6, 0xC($s6)
/* 031C */ sll    $t0, $s5, 2
/* 0320 */ addiu  $t1, $sp, 0x154
/* 0324 */ sub.s  $f8, $f4, $f6
/* 0328 */ addu   $t2, $t0, $t1
/* 032C */ or     $v0, $s2, $zero
/* 0330 */ slt    $at, $s2, $a3
/* 0334 */ swc1   $f8, 0x2BC($sp)
/* 0338 */ lwc1   $f4, 0x10($s6)
/* 033C */ lwc1   $f10, 0xC($s0)
/* 0340 */ lwc1   $f8, 0x14($s6)
/* 0344 */ lwc1   $f6, 0x10($s0)
/* 0348 */ sub.s  $f0, $f10, $f4
/* 034C */ lwc1   $f4, 0x2BC($sp)
/* 0350 */ sub.s  $f10, $f6, $f8
/* 0354 */ mul.s  $f6, $f4, $f4
/* 0358 */ nop
/* 035C */ mul.s  $f8, $f0, $f0
/* 0360 */ swc1   $f10, 0x2B4($sp)
/* 0364 */ lwc1   $f4, 0x2B4($sp)
/* 0368 */ add.s  $f10, $f6, $f8
/* 036C */ mul.s  $f6, $f4, $f4
/* 0370 */ add.s  $f8, $f10, $f6
/* 0374 */ c.lt.s $f8, $f2
/* 0378 */ nop
/* 037C */ bc1f   .L3CC
/* 0380 */ nop
/* 0384 */ sw     $s2, 0x0($t2)
/* 0388 */ beqz   $at, .L3CC
/* 038C */ addiu  $s5, $s5, 0x1
/* 0390 */ lw     $t4, GOT_bss($gp)
/* 0394 */ sll    $t3, $v0, 3
/* 0398 */ addiu  $t4, $t4, %lo(bss_60)
/* 039C */ addu   $v1, $t3, $t4
.L3A0:
/* 03A0 */ lw     $t5, 0x4($v1)
/* 03A4 */ addiu  $t7, $zero, 0x1
/* 03A8 */ addu   $t8, $fp, $v0
/* 03AC */ lb     $t6, 0x28($t5)
/* 03B0 */ bnel   $s1, $t6, .L3C0
/* 03B4 */ addiu  $v0, $v0, 0x1
/* 03B8 */ sb     $t7, 0x0($t8)
/* 03BC */ addiu  $v0, $v0, 0x1
.L3C0:
/* 03C0 */ slt    $at, $v0, $a3
/* 03C4 */ bnez   $at, .L3A0
/* 03C8 */ addiu  $v1, $v1, 0x8
.L3CC:
/* 03CC */ addiu  $s2, $s2, 0x1
.L3D0:
/* 03D0 */ slt    $at, $s2, $a3
/* 03D4 */ bnez   $at, .L2EC
/* 03D8 */ addiu  $a1, $a1, 0x8
.L3DC:
/* 03DC */ blez   $a3, .L400
/* 03E0 */ addiu  $fp, $sp, 0x8C
/* 03E4 */ addiu  $t9, $sp, 0x8C
/* 03E8 */ or     $a0, $t9, $zero
/* 03EC */ addu   $v0, $a3, $t9
.L3F0:
/* 03F0 */ addiu  $a0, $a0, 0x1
/* 03F4 */ sltu   $at, $a0, $v0
/* 03F8 */ bnez   $at, .L3F0
/* 03FC */ sb     $zero, -0x1($a0)
.L400:
/* 0400 */ addiu  $s7, $sp, 0x254
.L404:
/* 0404 */ blez   $s5, .L43C
/* 0408 */ addiu  $t1, $sp, 0x154
/* 040C */ addiu  $s5, $s5, -0x1
/* 0410 */ sll    $t0, $s5, 2
/* 0414 */ addu   $s4, $t0, $t1
/* 0418 */ lw     $v0, 0x0($s4)
/* 041C */ lw     $t3, GOT_bss($gp)
/* 0420 */ or     $s3, $zero, $zero
/* 0424 */ sll    $t2, $v0, 3
/* 0428 */ addiu  $t3, $t3, %lo(bss_60)
/* 042C */ addu   $t4, $t2, $t3
/* 0430 */ lw     $s0, 0x4($t4)
/* 0434 */ b      .L44C
/* 0438 */ sw     $v0, 0x258($sp)
.L43C:
/* 043C */ lw     $t6, 0x2D4($sp)
/* 0440 */ addiu  $t5, $zero, -0x1
/* 0444 */ b      .L968
/* 0448 */ sw     $t5, 0x10($t6)
.L44C:
/* 044C */ beqz   $s0, .L968
/* 0450 */ or     $s2, $s0, $zero
.L454:
/* 0454 */ lw     $t9, GOT_raceFindPoint($gp)
/* 0458 */ lw     $a0, 0x20($s2)
/* 045C */ or     $a1, $s7, $zero
/* 0460 */ jalr   $t9
/* 0464 */ nop
/* 0468 */ lw     $gp, 0x64($sp)
/* 046C */ beqz   $v0, .L888
/* 0470 */ or     $s1, $v0, $zero
/* 0474 */ lbu    $t7, 0x29($s0)
/* 0478 */ lw     $t9, GOT_mathSinF($gp)
/* 047C */ sll    $t8, $t7, 24
/* 0480 */ jalr   $t9
/* 0484 */ sra    $a0, $t8, 16
/* 0488 */ lw     $gp, 0x64($sp)
/* 048C */ lbu    $t0, 0x29($s0)
/* 0490 */ mov.s  $f26, $f0
/* 0494 */ lw     $t9, GOT_mathCosF($gp)
/* 0498 */ sll    $t1, $t0, 24
/* 049C */ sra    $a0, $t1, 16
/* 04A0 */ jalr   $t9
/* 04A4 */ nop
/* 04A8 */ swc1   $f0, 0x284($sp)
/* 04AC */ lwc1   $f4, 0x8($s0)
/* 04B0 */ lwc1   $f6, 0x10($s0)
/* 04B4 */ lw     $gp, 0x64($sp)
/* 04B8 */ mul.s  $f10, $f4, $f26
/* 04BC */ lbu    $t3, 0x29($s1)
/* 04C0 */ lw     $t9, GOT_mathSinF($gp)
/* 04C4 */ mul.s  $f8, $f6, $f0
/* 04C8 */ sll    $t4, $t3, 24
/* 04CC */ sra    $a0, $t4, 16
/* 04D0 */ add.s  $f20, $f10, $f8
/* 04D4 */ jalr   $t9
/* 04D8 */ neg.s  $f20, $f20
/* 04DC */ lw     $gp, 0x64($sp)
/* 04E0 */ lbu    $t6, 0x29($s1)
/* 04E4 */ mov.s  $f28, $f0
/* 04E8 */ lw     $t9, GOT_mathCosF($gp)
/* 04EC */ sll    $t7, $t6, 24
/* 04F0 */ sra    $a0, $t7, 16
/* 04F4 */ jalr   $t9
/* 04F8 */ nop
/* 04FC */ swc1   $f0, 0x278($sp)
/* 0500 */ lwc1   $f30, 0x8($s1)
/* 0504 */ lwc1   $f22, 0x10($s1)
/* 0508 */ lwc1   $f2, 0xC($s6)
/* 050C */ mul.s  $f4, $f30, $f28
/* 0510 */ lwc1   $f12, 0x14($s6)
/* 0514 */ lwc1   $f8, 0x284($sp)
/* 0518 */ mul.s  $f6, $f22, $f0
/* 051C */ lw     $gp, 0x64($sp)
/* 0520 */ mul.s  $f10, $f2, $f26
/* 0524 */ add.s  $f14, $f4, $f6
/* 0528 */ mul.s  $f4, $f8, $f12
/* 052C */ neg.s  $f14, $f14
/* 0530 */ add.s  $f6, $f10, $f4
/* 0534 */ mul.s  $f4, $f2, $f28
/* 0538 */ add.s  $f10, $f6, $f20
/* 053C */ mul.s  $f6, $f0, $f12
/* 0540 */ swc1   $f10, 0x2CC($sp)
/* 0544 */ add.s  $f4, $f4, $f6
/* 0548 */ add.s  $f6, $f4, $f14
/* 054C */ mul.s  $f4, $f30, $f26
/* 0550 */ swc1   $f6, 0x2C8($sp)
/* 0554 */ mul.s  $f6, $f8, $f22
/* 0558 */ lwc1   $f24, 0x8($s0)
/* 055C */ add.s  $f8, $f4, $f6
/* 0560 */ lwc1   $f4, 0x10($s0)
/* 0564 */ mul.s  $f6, $f24, $f28
/* 0568 */ swc1   $f22, 0x70($sp)
/* 056C */ add.s  $f16, $f8, $f20
/* 0570 */ swc1   $f4, 0x80($sp)
/* 0574 */ lwc1   $f8, 0x80($sp)
/* 0578 */ swc1   $f24, 0x84($sp)
/* 057C */ mul.s  $f4, $f0, $f8
/* 0580 */ mtc1   $zero, $f0
/* 0584 */ nop
/* 0588 */ c.le.s $f16, $f0
/* 058C */ add.s  $f8, $f6, $f4
/* 0590 */ bc1f   .L5A8
/* 0594 */ add.s  $f18, $f8, $f14
/* 0598 */ c.le.s $f10, $f0
/* 059C */ nop
/* 05A0 */ bc1tl  .L5CC
/* 05A4 */ c.le.s $f18, $f0
.L5A8:
/* 05A8 */ c.lt.s $f0, $f16
/* 05AC */ lwc1   $f6, 0x2CC($sp)
/* 05B0 */ bc1fl  .L88C
/* 05B4 */ addiu  $s3, $s3, 0x4
/* 05B8 */ c.lt.s $f0, $f6
/* 05BC */ nop
/* 05C0 */ bc1fl  .L88C
/* 05C4 */ addiu  $s3, $s3, 0x4
/* 05C8 */ c.le.s $f18, $f0
.L5CC:
/* 05CC */ lwc1   $f4, 0x2C8($sp)
/* 05D0 */ bc1fl  .L5EC
/* 05D4 */ c.lt.s $f0, $f18
/* 05D8 */ c.le.s $f4, $f0
/* 05DC */ nop
/* 05E0 */ bc1tl  .L60C
/* 05E4 */ lwc1   $f10, 0x84($sp)
/* 05E8 */ c.lt.s $f0, $f18
.L5EC:
/* 05EC */ lwc1   $f8, 0x2C8($sp)
/* 05F0 */ bc1fl  .L88C
/* 05F4 */ addiu  $s3, $s3, 0x4
/* 05F8 */ c.lt.s $f0, $f8
/* 05FC */ nop
/* 0600 */ bc1fl  .L88C
/* 0604 */ addiu  $s3, $s3, 0x4
/* 0608 */ lwc1   $f10, 0x84($sp)
.L60C:
/* 060C */ lwc1   $f6, 0xC($s0)
/* 0610 */ lwc1   $f4, 0xC($s1)
/* 0614 */ sub.s  $f22, $f10, $f30
/* 0618 */ lwc1   $f10, 0x70($sp)
/* 061C */ lwc1   $f8, 0x80($sp)
/* 0620 */ sub.s  $f20, $f6, $f4
/* 0624 */ mul.s  $f6, $f22, $f22
/* 0628 */ lw     $t9, GOT_sqrtf($gp)
/* 062C */ sub.s  $f24, $f8, $f10
/* 0630 */ mul.s  $f4, $f20, $f20
/* 0634 */ add.s  $f8, $f6, $f4
/* 0638 */ mul.s  $f10, $f24, $f24
/* 063C */ jalr   $t9
/* 0640 */ add.s  $f12, $f8, $f10
/* 0644 */ mtc1   $zero, $f7
/* 0648 */ mtc1   $zero, $f6
/* 064C */ cvt.d.s $f4, $f0
/* 0650 */ lw     $gp, 0x64($sp)
/* 0654 */ c.lt.d $f6, $f4
/* 0658 */ lui    $at, 0x3F80
/* 065C */ bc1fl  .L688
/* 0660 */ lwc1   $f14, 0x2BC($sp)
/* 0664 */ mtc1   $at, $f8
/* 0668 */ nop
/* 066C */ div.s  $f2, $f8, $f0
/* 0670 */ mul.s  $f10, $f22, $f2
/* 0674 */ nop
/* 0678 */ mul.s  $f6, $f24, $f2
/* 067C */ swc1   $f10, 0x2BC($sp)
/* 0680 */ swc1   $f6, 0x2B4($sp)
/* 0684 */ lwc1   $f14, 0x2BC($sp)
.L688:
/* 0688 */ lwc1   $f12, 0x2B4($sp)
/* 068C */ lwc1   $f8, 0x284($sp)
/* 0690 */ mul.s  $f4, $f26, $f14
/* 0694 */ lw     $at, GOT_ro($gp)
/* 0698 */ mul.s  $f10, $f8, $f12
/* 069C */ lwc1   $f8, 0x2CC($sp)
/* 06A0 */ add.s  $f6, $f4, $f10
/* 06A4 */ mul.s  $f10, $f28, $f14
/* 06A8 */ neg.s  $f4, $f8
/* 06AC */ lwc1   $f8, 0x278($sp)
/* 06B0 */ div.s  $f2, $f4, $f6
/* 06B4 */ mul.s  $f4, $f8, $f12
/* 06B8 */ lwc1   $f8, 0x2C8($sp)
/* 06BC */ mtc1   $zero, $f12
/* 06C0 */ add.s  $f6, $f10, $f4
/* 06C4 */ lwc1   $f4, %lo(ro_58)($at)
/* 06C8 */ div.s  $f10, $f8, $f6
/* 06CC */ add.s  $f0, $f2, $f10
/* 06D0 */ c.lt.s $f4, $f0
/* 06D4 */ nop
/* 06D8 */ bc1t   .L6F8
/* 06DC */ nop
/* 06E0 */ lw     $at, GOT_ro($gp)
/* 06E4 */ lwc1   $f8, %lo(ro_5C)($at)
/* 06E8 */ c.lt.s $f0, $f8
/* 06EC */ nop
/* 06F0 */ bc1fl  .L704
/* 06F4 */ mtc1   $zero, $f18
.L6F8:
/* 06F8 */ b      .L708
/* 06FC */ div.s  $f18, $f2, $f0
/* 0700 */ mtc1   $zero, $f18
.L704:
/* 0704 */ nop
.L708:
/* 0708 */ c.lt.s $f18, $f12
/* 070C */ mov.s  $f2, $f18
/* 0710 */ bc1f   .L71C
/* 0714 */ nop
/* 0718 */ mov.s  $f2, $f12
.L71C:
/* 071C */ lw     $at, GOT_ro($gp)
/* 0720 */ lwc1   $f0, %lo(ro_60)($at)
/* 0724 */ c.le.s $f0, $f2
/* 0728 */ nop
/* 072C */ bc1fl  .L73C
/* 0730 */ lbu    $t9, 0x2A($s0)
/* 0734 */ mov.s  $f2, $f0
/* 0738 */ lbu    $t9, 0x2A($s0)
.L73C:
/* 073C */ lui    $at, 0x3F80
/* 0740 */ mtc1   $at, $f18
/* 0744 */ mtc1   $t9, $f6
/* 0748 */ lui    $at, 0x4F80
/* 074C */ bgez   $t9, .L760
/* 0750 */ cvt.s.w $f10, $f6
/* 0754 */ mtc1   $at, $f4
/* 0758 */ nop
/* 075C */ add.s  $f10, $f10, $f4
.L760:
/* 0760 */ lbu    $t0, 0x2A($s1)
/* 0764 */ mul.s  $f0, $f10, $f18
/* 0768 */ lui    $at, 0x4F80
/* 076C */ mtc1   $t0, $f8
/* 0770 */ bgez   $t0, .L784
/* 0774 */ cvt.s.w $f6, $f8
/* 0778 */ mtc1   $at, $f4
/* 077C */ nop
/* 0780 */ add.s  $f6, $f6, $f4
.L784:
/* 0784 */ mul.s  $f12, $f6, $f18
/* 0788 */ lwc1   $f10, 0x8($s0)
/* 078C */ lwc1   $f4, 0xC($s0)
/* 0790 */ mul.s  $f8, $f22, $f2
/* 0794 */ lwc1   $f18, 0x2BC($sp)
/* 0798 */ lui    $at, 0xC100
/* 079C */ mul.s  $f6, $f20, $f2
/* 07A0 */ sub.s  $f22, $f10, $f8
/* 07A4 */ mul.s  $f8, $f24, $f2
/* 07A8 */ lwc1   $f10, 0x10($s0)
/* 07AC */ sub.s  $f20, $f4, $f6
/* 07B0 */ sub.s  $f4, $f12, $f0
/* 07B4 */ lwc1   $f12, 0x2B4($sp)
/* 07B8 */ sub.s  $f24, $f10, $f8
/* 07BC */ mul.s  $f6, $f4, $f2
/* 07C0 */ lwc1   $f10, 0x10($s6)
/* 07C4 */ lwc1   $f4, 0xC($s6)
/* 07C8 */ sub.s  $f8, $f10, $f20
/* 07CC */ lwc1   $f10, 0x14($s6)
/* 07D0 */ add.s  $f14, $f6, $f0
/* 07D4 */ mul.s  $f6, $f4, $f12
/* 07D8 */ div.s  $f16, $f8, $f14
/* 07DC */ mul.s  $f8, $f10, $f18
/* 07E0 */ sub.s  $f4, $f6, $f8
/* 07E4 */ mul.s  $f10, $f22, $f12
/* 07E8 */ nop
/* 07EC */ mul.s  $f6, $f24, $f18
/* 07F0 */ sub.s  $f8, $f10, $f6
/* 07F4 */ mtc1   $at, $f10
/* 07F8 */ lui    $at, 0x4100
/* 07FC */ sub.s  $f0, $f4, $f8
/* 0800 */ div.s  $f0, $f0, $f14
/* 0804 */ c.lt.s $f0, $f10
/* 0808 */ nop
/* 080C */ bc1t   .L888
/* 0810 */ nop
/* 0814 */ mtc1   $at, $f6
/* 0818 */ lui    $at, 0xC080
/* 081C */ c.lt.s $f6, $f0
/* 0820 */ nop
/* 0824 */ bc1tl  .L88C
/* 0828 */ addiu  $s3, $s3, 0x4
/* 082C */ mtc1   $at, $f4
/* 0830 */ lui    $at, 0x4100
/* 0834 */ c.lt.s $f16, $f4
/* 0838 */ nop
/* 083C */ bc1tl  .L88C
/* 0840 */ addiu  $s3, $s3, 0x4
/* 0844 */ mtc1   $at, $f8
/* 0848 */ nop
/* 084C */ c.lt.s $f8, $f16
/* 0850 */ nop
/* 0854 */ bc1tl  .L88C
/* 0858 */ addiu  $s3, $s3, 0x4
/* 085C */ lw     $v0, 0x2D4($sp)
/* 0860 */ lw     $t1, 0x14($s0)
/* 0864 */ sw     $t1, 0x10($v0)
/* 0868 */ lw     $t2, 0x14($s0)
/* 086C */ swc1   $f0, 0x0($v0)
/* 0870 */ swc1   $f16, 0x4($v0)
/* 0874 */ swc1   $f2, 0x8($v0)
/* 0878 */ sw     $t2, 0x14($v0)
/* 087C */ lb     $t3, 0x28($s0)
/* 0880 */ b      .L968
/* 0884 */ sh     $t3, 0x20($v0)
.L888:
/* 0888 */ addiu  $s3, $s3, 0x4
.L88C:
/* 088C */ slti   $at, $s3, 0x8
/* 0890 */ bnez   $at, .L454
/* 0894 */ addiu  $s2, $s2, 0x4
/* 0898 */ lw     $v0, 0x258($sp)
/* 089C */ addiu  $s3, $zero, 0x4
/* 08A0 */ addiu  $s2, $s0, 0x4
/* 08A4 */ addu   $t4, $fp, $v0
/* 08A8 */ lb     $t5, 0x0($t4)
/* 08AC */ bnez   $t5, .L960
/* 08B0 */ nop
.L8B4:
/* 08B4 */ lw     $t9, GOT_raceFindPoint($gp)
/* 08B8 */ lw     $a0, 0x18($s2)
/* 08BC */ or     $a1, $s7, $zero
/* 08C0 */ jalr   $t9
/* 08C4 */ nop
/* 08C8 */ beqz   $v0, .L8FC
/* 08CC */ lw     $gp, 0x64($sp)
/* 08D0 */ lw     $v0, 0x254($sp)
/* 08D4 */ slti   $at, $s5, 0x3C
/* 08D8 */ addu   $t6, $fp, $v0
/* 08DC */ lb     $t7, 0x0($t6)
/* 08E0 */ bnez   $t7, .L8FC
/* 08E4 */ nop
/* 08E8 */ beqz   $at, .L8FC
/* 08EC */ nop
/* 08F0 */ sw     $v0, 0x0($s4)
/* 08F4 */ addiu  $s5, $s5, 0x1
/* 08F8 */ addiu  $s4, $s4, 0x4
.L8FC:
/* 08FC */ lw     $t9, GOT_raceFindPoint($gp)
/* 0900 */ lw     $a0, 0x20($s2)
/* 0904 */ or     $a1, $s7, $zero
/* 0908 */ jalr   $t9
/* 090C */ nop
/* 0910 */ beqz   $v0, .L944
/* 0914 */ lw     $gp, 0x64($sp)
/* 0918 */ lw     $v0, 0x254($sp)
/* 091C */ slti   $at, $s5, 0x3C
/* 0920 */ addu   $t8, $fp, $v0
/* 0924 */ lb     $t9, 0x0($t8)
/* 0928 */ bnel   $t9, $zero, .L948
/* 092C */ addiu  $s3, $s3, -0x4
/* 0930 */ beql   $at, $zero, .L948
/* 0934 */ addiu  $s3, $s3, -0x4
/* 0938 */ sw     $v0, 0x0($s4)
/* 093C */ addiu  $s5, $s5, 0x1
/* 0940 */ addiu  $s4, $s4, 0x4
.L944:
/* 0944 */ addiu  $s3, $s3, -0x4
.L948:
/* 0948 */ bgez   $s3, .L8B4
/* 094C */ addiu  $s2, $s2, -0x4
/* 0950 */ lw     $v0, 0x258($sp)
/* 0954 */ addiu  $t0, $zero, 0x1
/* 0958 */ addu   $t1, $fp, $v0
/* 095C */ sb     $t0, 0x0($t1)
.L960:
/* 0960 */ b      .L404
/* 0964 */ nop
.L968:
/* 0968 */ lw     $ra, 0x6C($sp)
/* 096C */ ldc1   $f20, 0x10($sp)
/* 0970 */ ldc1   $f22, 0x18($sp)
/* 0974 */ ldc1   $f24, 0x20($sp)
/* 0978 */ ldc1   $f26, 0x28($sp)
/* 097C */ ldc1   $f28, 0x30($sp)
/* 0980 */ ldc1   $f30, 0x38($sp)
/* 0984 */ lw     $s0, 0x44($sp)
/* 0988 */ lw     $s1, 0x48($sp)
/* 098C */ lw     $s2, 0x4C($sp)
/* 0990 */ lw     $s3, 0x50($sp)
/* 0994 */ lw     $s4, 0x54($sp)
/* 0998 */ lw     $s5, 0x58($sp)
/* 099C */ lw     $s6, 0x5C($sp)
/* 09A0 */ lw     $s7, 0x60($sp)
/* 09A4 */ lw     $fp, 0x68($sp)
/* 09A8 */ jr     $ra
/* 09AC */ addiu  $sp, $sp, 0x2D0

# Moves an object's progress over the next race points and counts it.
# export 4
glabel raceUpdateProgress
/* 09B0 */ lui    $gp, 0x0
/* 09B4 */ ori    $gp, $gp, 0x0
/* 09B8 */ nop
/* 09BC */ addiu  $sp, $sp, -0x88
/* 09C0 */ sw     $ra, 0x1C($sp)
/* 09C4 */ sw     $gp, 0x18($sp)
/* 09C8 */ sw     $a0, 0x88($sp)
/* 09CC */ or     $a3, $a1, $zero
/* 09D0 */ lw     $a2, 0x18($a3)
/* 09D4 */ bgez   $a2, .LA00
/* 09D8 */ nop
/* 09DC */ lw     $v0, 0x10($a3)
/* 09E0 */ mtc1   $zero, $f16
/* 09E4 */ sw     $zero, 0x1C($a3)
/* 09E8 */ bgez   $v0, .L9F8
/* 09EC */ swc1   $f16, 0xC($a3)
/* 09F0 */ b      .LE94
/* 09F4 */ or     $v0, $zero, $zero
.L9F8:
/* 09F8 */ sw     $v0, 0x18($a3)
/* 09FC */ or     $a2, $v0, $zero
.LA00:
/* 0A00 */ lw     $t9, GOT_raceFindPoint($gp)
/* 0A04 */ or     $a0, $a2, $zero
/* 0A08 */ addiu  $a1, $sp, 0x50
/* 0A0C */ jalr   $t9
/* 0A10 */ sw     $a3, 0x8C($sp)
/* 0A14 */ lw     $gp, 0x18($sp)
/* 0A18 */ lw     $a3, 0x8C($sp)
/* 0A1C */ bnez   $v0, .LA34
/* 0A20 */ or     $v1, $v0, $zero
/* 0A24 */ addiu  $t6, $zero, -0x1
/* 0A28 */ sw     $t6, 0x18($a3)
/* 0A2C */ b      .LE94
/* 0A30 */ or     $v0, $zero, $zero
.LA34:
/* 0A34 */ lbu    $t7, 0x29($v1)
/* 0A38 */ lw     $t9, GOT_mathSinF($gp)
/* 0A3C */ sw     $a3, 0x8C($sp)
/* 0A40 */ sll    $t8, $t7, 24
/* 0A44 */ sra    $a0, $t8, 16
/* 0A48 */ jalr   $t9
/* 0A4C */ sw     $v1, 0x5C($sp)
/* 0A50 */ lw     $v1, 0x5C($sp)
/* 0A54 */ lw     $gp, 0x18($sp)
/* 0A58 */ swc1   $f0, 0x4C($sp)
/* 0A5C */ lbu    $t0, 0x29($v1)
/* 0A60 */ lw     $t9, GOT_mathCosF($gp)
/* 0A64 */ sll    $t1, $t0, 24
/* 0A68 */ jalr   $t9
/* 0A6C */ sra    $a0, $t1, 16
/* 0A70 */ lw     $v1, 0x5C($sp)
/* 0A74 */ swc1   $f0, 0x48($sp)
/* 0A78 */ lwc1   $f14, 0x4C($sp)
/* 0A7C */ lwc1   $f4, 0x8($v1)
/* 0A80 */ lwc1   $f8, 0x10($v1)
/* 0A84 */ lw     $v0, 0x88($sp)
/* 0A88 */ mul.s  $f6, $f4, $f14
/* 0A8C */ lw     $a0, 0x18($v1)
/* 0A90 */ lwc1   $f4, 0xC($v0)
/* 0A94 */ mul.s  $f10, $f8, $f0
/* 0A98 */ mtc1   $zero, $f16
/* 0A9C */ lw     $gp, 0x18($sp)
/* 0AA0 */ mul.s  $f8, $f4, $f14
/* 0AA4 */ lw     $a3, 0x8C($sp)
/* 0AA8 */ add.s  $f2, $f6, $f10
/* 0AAC */ lwc1   $f6, 0x14($v0)
/* 0AB0 */ mul.s  $f10, $f0, $f6
/* 0AB4 */ neg.s  $f2, $f2
/* 0AB8 */ add.s  $f4, $f8, $f10
/* 0ABC */ bltz   $a0, .LAF8
/* 0AC0 */ add.s  $f12, $f4, $f2
/* 0AC4 */ c.le.s $f16, $f12
/* 0AC8 */ nop
/* 0ACC */ bc1fl  .LAFC
/* 0AD0 */ lw     $a0, 0x20($v1)
/* 0AD4 */ lw     $at, GOT_ro($gp)
/* 0AD8 */ lw     $t3, 0x1C($a3)
/* 0ADC */ sw     $a0, 0x18($a3)
/* 0AE0 */ lwc1   $f6, %lo(ro_64)($at)
/* 0AE4 */ addiu  $t4, $t3, -0x1
/* 0AE8 */ sw     $t4, 0x1C($a3)
/* 0AEC */ swc1   $f6, 0xC($a3)
/* 0AF0 */ b      .LE94
/* 0AF4 */ lbu    $v0, 0x29($v1)
.LAF8:
/* 0AF8 */ lw     $a0, 0x20($v1)
.LAFC:
/* 0AFC */ addiu  $a1, $sp, 0x54
/* 0B00 */ bgez   $a0, .LB10
/* 0B04 */ nop
/* 0B08 */ b      .LE94
/* 0B0C */ lbu    $v0, 0x29($v1)
.LB10:
/* 0B10 */ lw     $t9, GOT_raceFindPoint($gp)
/* 0B14 */ sw     $v1, 0x5C($sp)
/* 0B18 */ sw     $a3, 0x8C($sp)
/* 0B1C */ swc1   $f2, 0x44($sp)
/* 0B20 */ jalr   $t9
/* 0B24 */ swc1   $f12, 0x84($sp)
/* 0B28 */ lw     $gp, 0x18($sp)
/* 0B2C */ lw     $v1, 0x5C($sp)
/* 0B30 */ sw     $v0, 0x58($sp)
/* 0B34 */ lw     $t9, GOT_arctan2f($gp)
/* 0B38 */ lwc1   $f8, 0x8($v0)
/* 0B3C */ lwc1   $f4, 0x10($v0)
/* 0B40 */ lwc1   $f10, 0x8($v1)
/* 0B44 */ lwc1   $f6, 0x10($v1)
/* 0B48 */ sub.s  $f12, $f8, $f10
/* 0B4C */ jalr   $t9
/* 0B50 */ sub.s  $f14, $f4, $f6
/* 0B54 */ lw     $t6, 0x58($sp)
/* 0B58 */ lw     $gp, 0x18($sp)
/* 0B5C */ lbu    $t7, 0x29($t6)
/* 0B60 */ lw     $t9, GOT_mathSinF($gp)
/* 0B64 */ sh     $v0, 0x36($sp)
/* 0B68 */ sll    $t8, $t7, 24
/* 0B6C */ jalr   $t9
/* 0B70 */ sra    $a0, $t8, 16
/* 0B74 */ lw     $v0, 0x58($sp)
/* 0B78 */ lw     $gp, 0x18($sp)
/* 0B7C */ swc1   $f0, 0x40($sp)
/* 0B80 */ lbu    $t0, 0x29($v0)
/* 0B84 */ lw     $t9, GOT_mathCosF($gp)
/* 0B88 */ sll    $t1, $t0, 24
/* 0B8C */ jalr   $t9
/* 0B90 */ sra    $a0, $t1, 16
/* 0B94 */ lw     $v0, 0x58($sp)
/* 0B98 */ swc1   $f0, 0x3C($sp)
/* 0B9C */ lwc1   $f8, 0x40($sp)
/* 0BA0 */ lwc1   $f2, 0x8($v0)
/* 0BA4 */ lwc1   $f12, 0x10($v0)
/* 0BA8 */ lw     $t3, 0x88($sp)
/* 0BAC */ mul.s  $f10, $f2, $f8
/* 0BB0 */ mtc1   $zero, $f16
/* 0BB4 */ lwc1   $f6, 0xC($t3)
/* 0BB8 */ mul.s  $f4, $f12, $f0
/* 0BBC */ lw     $gp, 0x18($sp)
/* 0BC0 */ lw     $v1, 0x5C($sp)
/* 0BC4 */ lh     $a1, 0x36($sp)
/* 0BC8 */ lw     $a3, 0x8C($sp)
/* 0BCC */ add.s  $f14, $f10, $f4
/* 0BD0 */ mul.s  $f10, $f6, $f8
/* 0BD4 */ lwc1   $f4, 0x14($t3)
/* 0BD8 */ swc1   $f2, 0x28($sp)
/* 0BDC */ neg.s  $f14, $f14
/* 0BE0 */ mul.s  $f6, $f0, $f4
/* 0BE4 */ lwc1   $f4, 0x28($sp)
/* 0BE8 */ swc1   $f12, 0x24($sp)
/* 0BEC */ add.s  $f8, $f10, $f6
/* 0BF0 */ lwc1   $f10, 0x4C($sp)
/* 0BF4 */ add.s  $f18, $f8, $f14
/* 0BF8 */ lwc1   $f8, 0x48($sp)
/* 0BFC */ c.lt.s $f18, $f16
/* 0C00 */ nop
/* 0C04 */ bc1f   .LC2C
/* 0C08 */ nop
/* 0C0C */ lw     $t5, 0x1C($a3)
/* 0C10 */ lw     $t4, 0x20($v1)
/* 0C14 */ swc1   $f16, 0xC($a3)
/* 0C18 */ addiu  $t6, $t5, 0x1
/* 0C1C */ sw     $t6, 0x1C($a3)
/* 0C20 */ or     $v0, $a1, $zero
/* 0C24 */ b      .LE94
/* 0C28 */ sw     $t4, 0x18($a3)
.LC2C:
/* 0C2C */ mul.s  $f6, $f4, $f10
/* 0C30 */ lwc1   $f4, 0x24($sp)
/* 0C34 */ mul.s  $f10, $f8, $f4
/* 0C38 */ lwc1   $f4, 0x44($sp)
/* 0C3C */ add.s  $f8, $f6, $f10
/* 0C40 */ lwc1   $f6, 0x8($v1)
/* 0C44 */ add.s  $f2, $f8, $f4
/* 0C48 */ swc1   $f6, 0x30($sp)
/* 0C4C */ lwc1   $f10, 0x10($v1)
/* 0C50 */ lwc1   $f8, 0x30($sp)
/* 0C54 */ lwc1   $f4, 0x40($sp)
/* 0C58 */ swc1   $f10, 0x2C($sp)
/* 0C5C */ lwc1   $f10, 0x2C($sp)
/* 0C60 */ mul.s  $f6, $f8, $f4
/* 0C64 */ c.lt.s $f2, $f16
/* 0C68 */ mul.s  $f8, $f0, $f10
/* 0C6C */ lwc1   $f10, 0x84($sp)
/* 0C70 */ add.s  $f4, $f6, $f8
/* 0C74 */ bc1f   .LC8C
/* 0C78 */ add.s  $f12, $f4, $f14
/* 0C7C */ c.lt.s $f10, $f16
/* 0C80 */ nop
/* 0C84 */ bc1tl  .LCB0
/* 0C88 */ c.le.s $f12, $f16
.LC8C:
/* 0C8C */ c.le.s $f16, $f2
/* 0C90 */ lwc1   $f6, 0x84($sp)
/* 0C94 */ bc1fl  .LE94
/* 0C98 */ or     $v0, $a1, $zero
/* 0C9C */ c.le.s $f16, $f6
/* 0CA0 */ nop
/* 0CA4 */ bc1fl  .LE94
/* 0CA8 */ or     $v0, $a1, $zero
/* 0CAC */ c.le.s $f12, $f16
.LCB0:
/* 0CB0 */ nop
/* 0CB4 */ bc1fl  .LCD0
/* 0CB8 */ c.lt.s $f16, $f12
/* 0CBC */ c.le.s $f18, $f16
/* 0CC0 */ nop
/* 0CC4 */ bc1tl  .LCF0
/* 0CC8 */ lwc1   $f8, 0x30($sp)
/* 0CCC */ c.lt.s $f16, $f12
.LCD0:
/* 0CD0 */ nop
/* 0CD4 */ bc1fl  .LE94
/* 0CD8 */ or     $v0, $a1, $zero
/* 0CDC */ c.lt.s $f16, $f18
/* 0CE0 */ nop
/* 0CE4 */ bc1fl  .LE94
/* 0CE8 */ or     $v0, $a1, $zero
/* 0CEC */ lwc1   $f8, 0x30($sp)
.LCF0:
/* 0CF0 */ lwc1   $f4, 0x28($sp)
/* 0CF4 */ lwc1   $f10, 0xC($v1)
/* 0CF8 */ lwc1   $f6, 0xC($v0)
/* 0CFC */ sub.s  $f2, $f8, $f4
/* 0D00 */ lwc1   $f4, 0x24($sp)
/* 0D04 */ lwc1   $f8, 0x2C($sp)
/* 0D08 */ sub.s  $f0, $f10, $f6
/* 0D0C */ mul.s  $f10, $f2, $f2
/* 0D10 */ lw     $t9, GOT_sqrtf($gp)
/* 0D14 */ sub.s  $f14, $f8, $f4
/* 0D18 */ mul.s  $f6, $f0, $f0
/* 0D1C */ swc1   $f2, 0x68($sp)
/* 0D20 */ swc1   $f18, 0x80($sp)
/* 0D24 */ mul.s  $f4, $f14, $f14
/* 0D28 */ swc1   $f14, 0x60($sp)
/* 0D2C */ sw     $a3, 0x8C($sp)
/* 0D30 */ sh     $a1, 0x36($sp)
/* 0D34 */ add.s  $f8, $f10, $f6
/* 0D38 */ jalr   $t9
/* 0D3C */ add.s  $f12, $f8, $f4
/* 0D40 */ mtc1   $zero, $f16
/* 0D44 */ lw     $gp, 0x18($sp)
/* 0D48 */ lh     $a1, 0x36($sp)
/* 0D4C */ c.lt.s $f16, $f0
/* 0D50 */ lw     $a3, 0x8C($sp)
/* 0D54 */ lwc1   $f2, 0x68($sp)
/* 0D58 */ lwc1   $f14, 0x60($sp)
/* 0D5C */ bc1f   .LD88
/* 0D60 */ lwc1   $f18, 0x80($sp)
/* 0D64 */ lui    $at, 0x3F80
/* 0D68 */ mtc1   $at, $f10
/* 0D6C */ nop
/* 0D70 */ div.s  $f12, $f10, $f0
/* 0D74 */ mul.s  $f6, $f2, $f12
/* 0D78 */ nop
/* 0D7C */ mul.s  $f8, $f14, $f12
/* 0D80 */ swc1   $f6, 0x74($sp)
/* 0D84 */ swc1   $f8, 0x70($sp)
.LD88:
/* 0D88 */ lwc1   $f4, 0x4C($sp)
/* 0D8C */ lwc1   $f10, 0x74($sp)
/* 0D90 */ lwc1   $f8, 0x48($sp)
/* 0D94 */ lw     $at, GOT_ro($gp)
/* 0D98 */ mul.s  $f6, $f4, $f10
/* 0D9C */ lwc1   $f4, 0x70($sp)
/* 0DA0 */ mul.s  $f10, $f8, $f4
/* 0DA4 */ lwc1   $f8, %lo(ro_68)($at)
/* 0DA8 */ add.s  $f14, $f6, $f10
/* 0DAC */ lwc1   $f6, 0x84($sp)
/* 0DB0 */ c.lt.s $f8, $f14
/* 0DB4 */ lwc1   $f8, 0x40($sp)
/* 0DB8 */ bc1fl  .LDE4
/* 0DBC */ lwc1   $f4, 0x74($sp)
/* 0DC0 */ lw     $at, GOT_ro($gp)
/* 0DC4 */ lwc1   $f4, %lo(ro_6C)($at)
/* 0DC8 */ c.lt.s $f14, $f4
/* 0DCC */ nop
/* 0DD0 */ bc1fl  .LDE4
/* 0DD4 */ lwc1   $f4, 0x74($sp)
/* 0DD8 */ b      .LE94
/* 0DDC */ or     $v0, $a1, $zero
/* 0DE0 */ lwc1   $f4, 0x74($sp)
.LDE4:
/* 0DE4 */ neg.s  $f10, $f6
/* 0DE8 */ lw     $at, GOT_ro($gp)
/* 0DEC */ mul.s  $f6, $f8, $f4
/* 0DF0 */ div.s  $f2, $f10, $f14
/* 0DF4 */ lwc1   $f10, 0x3C($sp)
/* 0DF8 */ lwc1   $f8, 0x70($sp)
/* 0DFC */ mul.s  $f4, $f10, $f8
/* 0E00 */ lwc1   $f10, %lo(ro_70)($at)
/* 0E04 */ add.s  $f0, $f6, $f4
/* 0E08 */ c.lt.s $f10, $f0
/* 0E0C */ nop
/* 0E10 */ bc1fl  .LE3C
/* 0E14 */ div.s  $f12, $f18, $f0
/* 0E18 */ lw     $at, GOT_ro($gp)
/* 0E1C */ lwc1   $f8, %lo(ro_74)($at)
/* 0E20 */ c.lt.s $f0, $f8
/* 0E24 */ nop
/* 0E28 */ bc1fl  .LE3C
/* 0E2C */ div.s  $f12, $f18, $f0
/* 0E30 */ b      .LE94
/* 0E34 */ or     $v0, $a1, $zero
/* 0E38 */ div.s  $f12, $f18, $f0
.LE3C:
/* 0E3C */ add.s  $f14, $f2, $f12
/* 0E40 */ c.eq.s $f16, $f14
/* 0E44 */ nop
/* 0E48 */ bc1tl  .LE5C
/* 0E4C */ mov.s  $f12, $f16
/* 0E50 */ b      .LE5C
/* 0E54 */ div.s  $f12, $f2, $f14
/* 0E58 */ mov.s  $f12, $f16
.LE5C:
/* 0E5C */ c.lt.s $f12, $f16
/* 0E60 */ swc1   $f12, 0xC($a3)
/* 0E64 */ bc1f   .LE70
/* 0E68 */ nop
/* 0E6C */ swc1   $f16, 0xC($a3)
.LE70:
/* 0E70 */ lw     $at, GOT_ro($gp)
/* 0E74 */ lwc1   $f6, 0xC($a3)
/* 0E78 */ lwc1   $f0, %lo(ro_78)($at)
/* 0E7C */ c.le.s $f0, $f6
/* 0E80 */ nop
/* 0E84 */ bc1fl  .LE94
/* 0E88 */ or     $v0, $a1, $zero
/* 0E8C */ swc1   $f0, 0xC($a3)
/* 0E90 */ or     $v0, $a1, $zero
.LE94:
/* 0E94 */ lw     $ra, 0x1C($sp)
/* 0E98 */ addiu  $sp, $sp, 0x88
/* 0E9C */ jr     $ra
/* 0EA0 */ nop

# Adds a racer to the list of this frame.
# export 10
glabel raceAddRacer
/* 0EA4 */ lui    $gp, 0x0
/* 0EA8 */ ori    $gp, $gp, 0x0
/* 0EAC */ nop
/* 0EB0 */ lw     $v1, GOT_bss($gp)
/* 0EB4 */ addiu  $v1, $v1, %lo(bss_58)
/* 0EB8 */ lh     $v0, 0x0($v1)
/* 0EBC */ slti   $at, $v0, 0xA
/* 0EC0 */ beqz   $at, .LEE8
/* 0EC4 */ nop
/* 0EC8 */ lw     $t6, GOT_bss($gp)
/* 0ECC */ sll    $t7, $v0, 2
/* 0ED0 */ lw     $t6, %lo(bss_50)($t6)
/* 0ED4 */ addu   $t8, $t6, $t7
/* 0ED8 */ sw     $a0, 0x0($t8)
/* 0EDC */ lh     $t9, 0x0($v1)
/* 0EE0 */ addiu  $t0, $t9, 0x1
/* 0EE4 */ sh     $t0, 0x0($v1)
.LEE8:
/* 0EE8 */ jr     $ra
/* 0EEC */ nop

# Follows the race points back to the start, counts those already behind the racer and resets the position.
# export 9
glabel raceInitProgress
/* 0EF0 */ lui    $gp, 0x0
/* 0EF4 */ ori    $gp, $gp, 0x0
/* 0EF8 */ nop
/* 0EFC */ addiu  $sp, $sp, -0x30
/* 0F00 */ sw     $s2, 0x1C($sp)
/* 0F04 */ sw     $s1, 0x18($sp)
/* 0F08 */ or     $s1, $a0, $zero
/* 0F0C */ addiu  $s2, $sp, 0x2C
/* 0F10 */ sw     $ra, 0x24($sp)
/* 0F14 */ sw     $gp, 0x20($sp)
/* 0F18 */ sw     $s0, 0x14($sp)
/* 0F1C */ lw     $t9, GOT_raceFindPoint($gp)
/* 0F20 */ lw     $a0, 0x10($s1)
/* 0F24 */ or     $a1, $s2, $zero
/* 0F28 */ jalr   $t9
/* 0F2C */ nop
/* 0F30 */ lw     $gp, 0x20($sp)
/* 0F34 */ bnez   $v0, .LF4C
/* 0F38 */ or     $s0, $v0, $zero
/* 0F3C */ mtc1   $zero, $f4
/* 0F40 */ sw     $zero, 0x18($s1)
/* 0F44 */ b      .LF9C
/* 0F48 */ swc1   $f4, 0xC($s1)
.LF4C:
/* 0F4C */ lw     $t6, 0x18($v0)
/* 0F50 */ bltzl  $t6, .LF90
/* 0F54 */ lw     $t0, 0x10($s1)
.LF58:
/* 0F58 */ lw     $t9, GOT_raceFindPoint($gp)
/* 0F5C */ lw     $a0, 0x18($s0)
/* 0F60 */ or     $a1, $s2, $zero
/* 0F64 */ jalr   $t9
/* 0F68 */ nop
/* 0F6C */ lw     $t7, 0x1C($s1)
/* 0F70 */ lw     $gp, 0x20($sp)
/* 0F74 */ or     $s0, $v0, $zero
/* 0F78 */ addiu  $t8, $t7, 0x1
/* 0F7C */ sw     $t8, 0x1C($s1)
/* 0F80 */ lw     $t9, 0x18($v0)
/* 0F84 */ bgez   $t9, .LF58
/* 0F88 */ nop
/* 0F8C */ lw     $t0, 0x10($s1)
.LF90:
/* 0F90 */ mtc1   $zero, $f6
/* 0F94 */ sw     $t0, 0x18($s1)
/* 0F98 */ swc1   $f6, 0xC($s1)
.LF9C:
/* 0F9C */ lw     $ra, 0x24($sp)
/* 0FA0 */ lw     $s0, 0x14($sp)
/* 0FA4 */ lw     $s1, 0x18($sp)
/* 0FA8 */ lw     $s2, 0x1C($sp)
/* 0FAC */ jr     $ra
/* 0FB0 */ addiu  $sp, $sp, 0x30

# List and number of racers of the last frame.
# export 11
glabel raceGetRacers
/* 0FB4 */ lui    $gp, 0x0
/* 0FB8 */ ori    $gp, $gp, 0x0
/* 0FBC */ nop
/* 0FC0 */ lw     $t6, GOT_bss($gp)
/* 0FC4 */ lw     $v0, GOT_bss($gp)
/* 0FC8 */ lh     $t6, %lo(bss_5A)($t6)
/* 0FCC */ sw     $t6, 0x0($a0)
/* 0FD0 */ lw     $v0, %lo(bss_54)($v0)
/* 0FD4 */ jr     $ra
/* 0FD8 */ nop

# Swaps the two lists of racers.
# export 14
glabel raceSwapLists
/* 0FDC */ lui    $gp, 0x0
/* 0FE0 */ ori    $gp, $gp, 0x0
/* 0FE4 */ nop
/* 0FE8 */ lw     $v1, GOT_bss($gp)
/* 0FEC */ lw     $a0, GOT_bss($gp)
/* 0FF0 */ lw     $a1, GOT_bss($gp)
/* 0FF4 */ addiu  $v1, $v1, %lo(bss_54)
/* 0FF8 */ addiu  $a0, $a0, %lo(bss_50)
/* 0FFC */ addiu  $a1, $a1, %lo(bss_58)
/* 1000 */ lw     $v0, 0x0($v1)
/* 1004 */ lw     $t6, 0x0($a0)
/* 1008 */ lh     $t7, 0x0($a1)
/* 100C */ lw     $at, GOT_bss($gp)
/* 1010 */ sw     $v0, 0x0($a0)
/* 1014 */ sw     $t6, 0x0($v1)
/* 1018 */ sh     $t7, %lo(bss_5A)($at)
/* 101C */ sh     $zero, 0x0($a1)
/* 1020 */ jr     $ra
/* 1024 */ nop

# Racer that has a given place.
# export 13
glabel raceGetRacerAt
/* 1028 */ lui    $gp, 0x0
/* 102C */ ori    $gp, $gp, 0x0
/* 1030 */ nop
/* 1034 */ addiu  $sp, $sp, -0x8
/* 1038 */ sw     $s0, 0x4($sp)
/* 103C */ or     $s0, $a0, $zero
/* 1040 */ lw     $v1, GOT_bss($gp)
/* 1044 */ or     $v0, $zero, $zero
/* 1048 */ lh     $v1, %lo(bss_5A)($v1)
/* 104C */ blezl  $v1, .L10F4
/* 1050 */ or     $v0, $zero, $zero
/* 1054 */ lw     $a1, GOT_bss($gp)
/* 1058 */ lw     $a1, %lo(bss_54)($a1)
/* 105C */ or     $a2, $a1, $zero
.L1060:
/* 1060 */ lw     $a0, 0x0($a2)
/* 1064 */ blez   $v1, .L10D4
/* 1068 */ addiu  $a3, $zero, 0x1
/* 106C */ or     $t1, $zero, $zero
/* 1070 */ or     $t2, $a1, $zero
/* 1074 */ sll    $t5, $v1, 2
.L1078:
/* 1078 */ lw     $t0, 0x0($t2)
/* 107C */ addiu  $t1, $t1, 0x4
/* 1080 */ beql   $t0, $a0, .L10CC
/* 1084 */ slt    $at, $t1, $t5
/* 1088 */ lw     $t3, 0x1C($a0)
/* 108C */ lw     $t4, 0x1C($t0)
/* 1090 */ slt    $at, $t3, $t4
/* 1094 */ beqz   $at, .L10A4
/* 1098 */ nop
/* 109C */ b      .L10C8
/* 10A0 */ addiu  $a3, $a3, 0x1
.L10A4:
/* 10A4 */ bnel   $t3, $t4, .L10CC
/* 10A8 */ slt    $at, $t1, $t5
/* 10AC */ lwc1   $f4, 0xC($a0)
/* 10B0 */ lwc1   $f6, 0xC($t0)
/* 10B4 */ c.lt.s $f4, $f6
/* 10B8 */ nop
/* 10BC */ bc1fl  .L10CC
/* 10C0 */ slt    $at, $t1, $t5
/* 10C4 */ addiu  $a3, $a3, 0x1
.L10C8:
/* 10C8 */ slt    $at, $t1, $t5
.L10CC:
/* 10CC */ bnez   $at, .L1078
/* 10D0 */ addiu  $t2, $t2, 0x4
.L10D4:
/* 10D4 */ bne    $a3, $s0, .L10E4
/* 10D8 */ addiu  $v0, $v0, 0x1
/* 10DC */ b      .L10F4
/* 10E0 */ or     $v0, $a0, $zero
.L10E4:
/* 10E4 */ slt    $at, $v0, $v1
/* 10E8 */ bnez   $at, .L1060
/* 10EC */ addiu  $a2, $a2, 0x4
/* 10F0 */ or     $v0, $zero, $zero
.L10F4:
/* 10F4 */ lw     $s0, 0x4($sp)
/* 10F8 */ jr     $ra
/* 10FC */ addiu  $sp, $sp, 0x8

# Place of a racer in the race.
# export 12
glabel raceGetPosition
/* 1100 */ lui    $gp, 0x0
/* 1104 */ ori    $gp, $gp, 0x0
/* 1108 */ nop
/* 110C */ or     $a3, $a0, $zero
/* 1110 */ lw     $a1, GOT_bss($gp)
/* 1114 */ addiu  $v1, $zero, 0x1
/* 1118 */ lh     $a1, %lo(bss_5A)($a1)
/* 111C */ blezl  $a1, .L1194
/* 1120 */ or     $v0, $v1, $zero
/* 1124 */ lw     $a2, GOT_bss($gp)
/* 1128 */ or     $a0, $zero, $zero
/* 112C */ sll    $t1, $a1, 2
/* 1130 */ lw     $a2, %lo(bss_54)($a2)
.L1134:
/* 1134 */ lw     $v0, 0x0($a2)
/* 1138 */ addiu  $a0, $a0, 0x4
/* 113C */ beql   $v0, $a3, .L1188
/* 1140 */ slt    $at, $a0, $t1
/* 1144 */ lw     $a1, 0x1C($a3)
/* 1148 */ lw     $t0, 0x1C($v0)
/* 114C */ slt    $at, $a1, $t0
/* 1150 */ beqz   $at, .L1160
/* 1154 */ nop
/* 1158 */ b      .L1184
/* 115C */ addiu  $v1, $v1, 0x1
.L1160:
/* 1160 */ bnel   $a1, $t0, .L1188
/* 1164 */ slt    $at, $a0, $t1
/* 1168 */ lwc1   $f4, 0xC($a3)
/* 116C */ lwc1   $f6, 0xC($v0)
/* 1170 */ c.lt.s $f4, $f6
/* 1174 */ nop
/* 1178 */ bc1fl  .L1188
/* 117C */ slt    $at, $a0, $t1
/* 1180 */ addiu  $v1, $v1, 0x1
.L1184:
/* 1184 */ slt    $at, $a0, $t1
.L1188:
/* 1188 */ bnez   $at, .L1134
/* 118C */ addiu  $a2, $a2, 0x4
/* 1190 */ or     $v0, $v1, $zero
.L1194:
/* 1194 */ jr     $ra
/* 1198 */ nop

# Moves a racer a distance along the points.
# export 5
glabel raceMoveAlong
/* 119C */ lui    $gp, 0x0
/* 11A0 */ ori    $gp, $gp, 0x0
/* 11A4 */ nop
/* 11A8 */ addiu  $sp, $sp, -0x108
/* 11AC */ sdc1   $f22, 0x28($sp)
/* 11B0 */ sw     $s4, 0x64($sp)
/* 11B4 */ sw     $s0, 0x54($sp)
/* 11B8 */ mtc1   $a2, $f22
/* 11BC */ or     $s0, $a1, $zero
/* 11C0 */ or     $s4, $a0, $zero
/* 11C4 */ sw     $ra, 0x7C($sp)
/* 11C8 */ sw     $fp, 0x78($sp)
/* 11CC */ sw     $gp, 0x74($sp)
/* 11D0 */ sw     $s7, 0x70($sp)
/* 11D4 */ sw     $s6, 0x6C($sp)
/* 11D8 */ sw     $s5, 0x68($sp)
/* 11DC */ sw     $s3, 0x60($sp)
/* 11E0 */ sw     $s2, 0x5C($sp)
/* 11E4 */ sw     $s1, 0x58($sp)
/* 11E8 */ sdc1   $f30, 0x48($sp)
/* 11EC */ sdc1   $f28, 0x40($sp)
/* 11F0 */ sdc1   $f26, 0x38($sp)
/* 11F4 */ sdc1   $f24, 0x30($sp)
/* 11F8 */ sdc1   $f20, 0x20($sp)
/* 11FC */ sw     $a3, 0x114($sp)
/* 1200 */ mtc1   $zero, $f28
/* 1204 */ or     $s5, $zero, $zero
/* 1208 */ addiu  $fp, $sp, 0xE0
/* 120C */ addiu  $s7, $sp, 0xF0
/* 1210 */ lbu    $s6, 0x11B($sp)
.L1214:
/* 1214 */ lw     $a0, 0x10($s0)
/* 1218 */ bgez   $a0, .L1228
/* 121C */ nop
/* 1220 */ b      .L156C
/* 1224 */ addiu  $v0, $zero, 0x1
.L1228:
/* 1228 */ lw     $t9, GOT_raceFindPoint($gp)
/* 122C */ addiu  $a1, $sp, 0x90
/* 1230 */ jalr   $t9
/* 1234 */ nop
/* 1238 */ lw     $gp, 0x74($sp)
/* 123C */ bnez   $v0, .L124C
/* 1240 */ or     $s3, $v0, $zero
/* 1244 */ b      .L156C
/* 1248 */ addiu  $v0, $zero, 0x1
.L124C:
/* 124C */ lw     $t6, 0x20($v0)
/* 1250 */ lw     $v1, 0x114($sp)
/* 1254 */ or     $a0, $s3, $zero
/* 1258 */ bgez   $t6, .L1270
/* 125C */ addiu  $v1, $v1, 0x2
/* 1260 */ addiu  $t7, $zero, -0x1
/* 1264 */ sw     $t7, 0x10($s0)
/* 1268 */ b      .L156C
/* 126C */ addiu  $v0, $zero, 0x1
.L1270:
/* 1270 */ lw     $t9, 0x24($v0)
/* 1274 */ andi   $t8, $v1, 0xFF
/* 1278 */ or     $s1, $zero, $zero
/* 127C */ bltz   $t9, .L1294
/* 1280 */ or     $v1, $t8, $zero
/* 1284 */ lbu    $t0, 0x11F($sp)
/* 1288 */ beqz   $t0, .L1294
/* 128C */ nop
/* 1290 */ addiu  $s1, $zero, 0x1
.L1294:
/* 1294 */ lw     $t9, GOT_text($gp)
/* 1298 */ mtc1   $zero, $f0
/* 129C */ addiu  $t1, $sp, 0xD0
/* 12A0 */ addiu  $t9, $t9, %lo(raceEvalSection)
/* 12A4 */ sw     $t1, 0x10($sp)
/* 12A8 */ or     $a1, $s1, $zero
/* 12AC */ or     $a2, $s7, $zero
/* 12B0 */ or     $a3, $fp, $zero
/* 12B4 */ sw     $v1, 0x14($sp)
/* 12B8 */ swc1   $f0, 0x18($sp)
/* 12BC */ jalr   $t9
/* 12C0 */ swc1   $f0, 0x1C($sp)
/* 12C4 */ bnez   $v0, .L12D4
/* 12C8 */ lw     $gp, 0x74($sp)
/* 12CC */ b      .L156C
/* 12D0 */ addiu  $v0, $zero, 0x1
.L12D4:
/* 12D4 */ lwc1   $f8, 0xF0($sp)
/* 12D8 */ lwc1   $f10, 0xF4($sp)
/* 12DC */ lwc1   $f4, 0xD0($sp)
/* 12E0 */ lwc1   $f6, 0xD4($sp)
/* 12E4 */ sub.s  $f2, $f8, $f10
/* 12E8 */ lwc1   $f16, 0xE0($sp)
/* 12EC */ lwc1   $f18, 0xE4($sp)
/* 12F0 */ sub.s  $f0, $f4, $f6
/* 12F4 */ mul.s  $f4, $f2, $f2
/* 12F8 */ lw     $t9, GOT_sqrtf($gp)
/* 12FC */ sub.s  $f14, $f16, $f18
/* 1300 */ or     $s2, $zero, $zero
/* 1304 */ mul.s  $f6, $f14, $f14
/* 1308 */ add.s  $f8, $f4, $f6
/* 130C */ mul.s  $f10, $f0, $f0
/* 1310 */ jalr   $t9
/* 1314 */ add.s  $f12, $f10, $f8
/* 1318 */ div.s  $f18, $f22, $f0
/* 131C */ lwc1   $f16, 0x8($s0)
/* 1320 */ lui    $at, 0x3F80
/* 1324 */ mtc1   $at, $f0
/* 1328 */ lw     $gp, 0x74($sp)
/* 132C */ add.s  $f20, $f16, $f18
/* 1330 */ c.lt.s $f20, $f28
/* 1334 */ nop
/* 1338 */ bc1fl  .L134C
/* 133C */ c.lt.s $f0, $f20
/* 1340 */ mov.s  $f20, $f28
/* 1344 */ addiu  $s2, $zero, -0x1
/* 1348 */ c.lt.s $f0, $f20
.L134C:
/* 134C */ nop
/* 1350 */ bc1f   .L1360
/* 1354 */ nop
/* 1358 */ mov.s  $f20, $f0
/* 135C */ addiu  $s2, $zero, 0x1
.L1360:
/* 1360 */ lw     $t9, GOT_curveEvalHermite($gp)
/* 1364 */ mfc1   $a1, $f20
/* 1368 */ or     $a0, $s7, $zero
/* 136C */ jalr   $t9
/* 1370 */ addiu  $a2, $sp, 0xB8
/* 1374 */ lw     $gp, 0x74($sp)
/* 1378 */ mfc1   $a1, $f20
/* 137C */ mov.s  $f24, $f0
/* 1380 */ lw     $t9, GOT_curveEvalHermite($gp)
/* 1384 */ or     $a0, $fp, $zero
/* 1388 */ addiu  $a2, $sp, 0xB4
/* 138C */ jalr   $t9
/* 1390 */ nop
/* 1394 */ lw     $gp, 0x74($sp)
/* 1398 */ mfc1   $a1, $f20
/* 139C */ mov.s  $f30, $f0
/* 13A0 */ lw     $t9, GOT_curveEvalHermite($gp)
/* 13A4 */ addiu  $a0, $sp, 0xD0
/* 13A8 */ addiu  $a2, $sp, 0xB0
/* 13AC */ jalr   $t9
/* 13B0 */ nop
/* 13B4 */ lw     $gp, 0x74($sp)
/* 13B8 */ lwc1   $f14, 0xB0($sp)
/* 13BC */ mov.s  $f26, $f0
/* 13C0 */ lw     $t9, GOT_arctan2f($gp)
/* 13C4 */ lwc1   $f12, 0xB8($sp)
/* 13C8 */ jalr   $t9
/* 13CC */ nop
/* 13D0 */ ori    $at, $zero, 0x8000
/* 13D4 */ addu   $t2, $v0, $at
/* 13D8 */ sw     $t2, 0x98($sp)
/* 13DC */ beqz   $s6, .L145C
/* 13E0 */ lw     $gp, 0x74($sp)
/* 13E4 */ lwc1   $f0, 0xB8($sp)
/* 13E8 */ lwc1   $f14, 0xB0($sp)
/* 13EC */ lw     $t9, GOT_sqrtf($gp)
/* 13F0 */ mul.s  $f4, $f0, $f0
/* 13F4 */ nop
/* 13F8 */ mul.s  $f6, $f14, $f14
/* 13FC */ jalr   $t9
/* 1400 */ add.s  $f12, $f4, $f6
/* 1404 */ lw     $gp, 0x74($sp)
/* 1408 */ mov.s  $f12, $f0
/* 140C */ lwc1   $f14, 0xB4($sp)
/* 1410 */ lw     $t9, GOT_arctan2f($gp)
/* 1414 */ jalr   $t9
/* 1418 */ nop
/* 141C */ addiu  $t3, $v0, -0x4000
/* 1420 */ sw     $t3, 0x94($sp)
/* 1424 */ lwc1   $f10, 0xC($s4)
/* 1428 */ lwc1   $f8, 0x14($s4)
/* 142C */ lw     $gp, 0x74($sp)
/* 1430 */ sub.s  $f0, $f24, $f10
/* 1434 */ lw     $t9, GOT_sqrtf($gp)
/* 1438 */ sub.s  $f2, $f26, $f8
/* 143C */ mul.s  $f16, $f0, $f0
/* 1440 */ nop
/* 1444 */ mul.s  $f18, $f2, $f2
/* 1448 */ jalr   $t9
/* 144C */ add.s  $f12, $f16, $f18
/* 1450 */ lw     $gp, 0x74($sp)
/* 1454 */ b      .L148C
/* 1458 */ mov.s  $f2, $f0
.L145C:
/* 145C */ lwc1   $f4, 0xC($s4)
/* 1460 */ lwc1   $f6, 0x14($s4)
/* 1464 */ lw     $t9, GOT_sqrtf($gp)
/* 1468 */ sub.s  $f0, $f24, $f4
/* 146C */ sub.s  $f2, $f26, $f6
/* 1470 */ mul.s  $f10, $f0, $f0
/* 1474 */ nop
/* 1478 */ mul.s  $f8, $f2, $f2
/* 147C */ jalr   $t9
/* 1480 */ add.s  $f12, $f10, $f8
/* 1484 */ lw     $gp, 0x74($sp)
/* 1488 */ mov.s  $f2, $f0
.L148C:
/* 148C */ c.lt.s $f22, $f28
/* 1490 */ addiu  $at, $zero, -0x1
/* 1494 */ addiu  $s5, $s5, 0x1
/* 1498 */ bc1f   .L14A4
/* 149C */ nop
/* 14A0 */ neg.s  $f2, $f0
.L14A4:
/* 14A4 */ bnel   $s2, $at, .L14F0
/* 14A8 */ addiu  $at, $zero, 0x1
/* 14AC */ c.lt.s $f2, $f22
/* 14B0 */ sll    $t4, $s1, 2
/* 14B4 */ addu   $t5, $s3, $t4
/* 14B8 */ bc1fl  .L14F0
/* 14BC */ addiu  $at, $zero, 0x1
/* 14C0 */ lw     $t6, 0x18($t5)
/* 14C4 */ lw     $at, GOT_ro($gp)
/* 14C8 */ sw     $t6, 0x10($s0)
/* 14CC */ lwc1   $f16, %lo(ro_7C)($at)
/* 14D0 */ beqz   $s1, .L1538
/* 14D4 */ swc1   $f16, 0x8($s0)
/* 14D8 */ bgezl  $t6, .L153C
/* 14DC */ sub.s  $f22, $f22, $f2
/* 14E0 */ lw     $t8, 0x18($s3)
/* 14E4 */ b      .L1538
/* 14E8 */ sw     $t8, 0x10($s0)
/* 14EC */ addiu  $at, $zero, 0x1
.L14F0:
/* 14F0 */ bnel   $s2, $at, .L1538
/* 14F4 */ swc1   $f20, 0x8($s0)
/* 14F8 */ c.lt.s $f2, $f22
/* 14FC */ nop
/* 1500 */ bc1fl  .L1538
/* 1504 */ swc1   $f20, 0x8($s0)
/* 1508 */ sll    $t9, $s1, 2
/* 150C */ addu   $t0, $s3, $t9
/* 1510 */ lw     $t1, 0x20($t0)
/* 1514 */ swc1   $f28, 0x8($s0)
/* 1518 */ beqz   $s1, .L1538
/* 151C */ sw     $t1, 0x10($s0)
/* 1520 */ bgezl  $t1, .L153C
/* 1524 */ sub.s  $f22, $f22, $f2
/* 1528 */ lw     $t3, 0x20($s3)
/* 152C */ b      .L1538
/* 1530 */ sw     $t3, 0x10($s0)
/* 1534 */ swc1   $f20, 0x8($s0)
.L1538:
/* 1538 */ sub.s  $f22, $f22, $f2
.L153C:
/* 153C */ beqz   $s6, .L1548
/* 1540 */ swc1   $f24, 0xC($s4)
/* 1544 */ swc1   $f30, 0x10($s4)
.L1548:
/* 1548 */ addiu  $at, $zero, 0x3
/* 154C */ bne    $s5, $at, .L1214
/* 1550 */ swc1   $f26, 0x14($s4)
/* 1554 */ lw     $t4, 0x98($sp)
/* 1558 */ or     $v0, $zero, $zero
/* 155C */ beqz   $s6, .L156C
/* 1560 */ sh     $t4, 0x0($s4)
/* 1564 */ lw     $t5, 0x94($sp)
/* 1568 */ sh     $t5, 0x2($s4)
.L156C:
/* 156C */ lw     $ra, 0x7C($sp)
/* 1570 */ ldc1   $f20, 0x20($sp)
/* 1574 */ ldc1   $f22, 0x28($sp)
/* 1578 */ ldc1   $f24, 0x30($sp)
/* 157C */ ldc1   $f26, 0x38($sp)
/* 1580 */ ldc1   $f28, 0x40($sp)
/* 1584 */ ldc1   $f30, 0x48($sp)
/* 1588 */ lw     $s0, 0x54($sp)
/* 158C */ lw     $s1, 0x58($sp)
/* 1590 */ lw     $s2, 0x5C($sp)
/* 1594 */ lw     $s3, 0x60($sp)
/* 1598 */ lw     $s4, 0x64($sp)
/* 159C */ lw     $s5, 0x68($sp)
/* 15A0 */ lw     $s6, 0x6C($sp)
/* 15A4 */ lw     $s7, 0x70($sp)
/* 15A8 */ lw     $fp, 0x78($sp)
/* 15AC */ jr     $ra
/* 15B0 */ addiu  $sp, $sp, 0x108

# returns 1, ignores its four arguments
# export 6
glabel raceReturnOneExport6
/* 15B4 */ sw     $a0, 0x0($sp)
/* 15B8 */ sw     $a1, 0x4($sp)
/* 15BC */ sw     $a2, 0x8($sp)
/* 15C0 */ sw     $a3, 0xC($sp)
/* 15C4 */ addiu  $v0, $zero, 0x1
/* 15C8 */ jr     $ra
/* 15CC */ nop

# Random side offset and next point for a racer.
# export 7
glabel raceChooseNext
/* 15D0 */ lui    $gp, 0x0
/* 15D4 */ ori    $gp, $gp, 0x0
/* 15D8 */ nop
/* 15DC */ addiu  $sp, $sp, -0x38
/* 15E0 */ sw     $s0, 0x14($sp)
/* 15E4 */ or     $s0, $a1, $zero
/* 15E8 */ sw     $ra, 0x1C($sp)
/* 15EC */ sw     $gp, 0x18($sp)
/* 15F0 */ sw     $a2, 0x40($sp)
/* 15F4 */ lw     $t9, GOT_raceFindPoint($gp)
/* 15F8 */ addiu  $a1, $sp, 0x30
/* 15FC */ jalr   $t9
/* 1600 */ nop
/* 1604 */ beqz   $v0, .L1744
/* 1608 */ lw     $gp, 0x18($sp)
/* 160C */ lw     $t9, GOT_mathRnd($gp)
/* 1610 */ addiu  $a0, $zero, -0x63
/* 1614 */ addiu  $a1, $zero, 0x63
/* 1618 */ jalr   $t9
/* 161C */ sw     $v0, 0x2C($sp)
/* 1620 */ mtc1   $v0, $f4
/* 1624 */ lui    $at, 0x42C8
/* 1628 */ mtc1   $at, $f8
/* 162C */ cvt.s.w $f6, $f4
/* 1630 */ lw     $gp, 0x18($sp)
/* 1634 */ addiu  $a0, $zero, -0x63
/* 1638 */ addiu  $a1, $zero, 0x63
/* 163C */ div.s  $f10, $f6, $f8
/* 1640 */ swc1   $f10, 0x0($s0)
/* 1644 */ lw     $t9, GOT_mathRnd($gp)
/* 1648 */ jalr   $t9
/* 164C */ nop
/* 1650 */ mtc1   $v0, $f16
/* 1654 */ lui    $at, 0x42C8
/* 1658 */ mtc1   $at, $f4
/* 165C */ cvt.s.w $f18, $f16
/* 1660 */ lw     $gp, 0x18($sp)
/* 1664 */ or     $a0, $zero, $zero
/* 1668 */ addiu  $a1, $zero, 0x63
/* 166C */ div.s  $f6, $f18, $f4
/* 1670 */ swc1   $f6, 0x4($s0)
/* 1674 */ lw     $t9, GOT_mathRnd($gp)
/* 1678 */ jalr   $t9
/* 167C */ nop
/* 1680 */ mtc1   $v0, $f8
/* 1684 */ lui    $at, 0x42C8
/* 1688 */ mtc1   $at, $f16
/* 168C */ cvt.s.w $f10, $f8
/* 1690 */ lw     $a2, 0x2C($sp)
/* 1694 */ lw     $gp, 0x18($sp)
/* 1698 */ or     $v1, $zero, $zero
/* 169C */ div.s  $f18, $f10, $f16
/* 16A0 */ swc1   $f18, 0x8($s0)
/* 16A4 */ lw     $a0, 0x20($a2)
/* 16A8 */ beql   $a0, $zero, .L16E0
/* 16AC */ lw     $a0, 0x40($sp)
/* 16B0 */ lw     $t9, GOT_raceFindPoint($gp)
/* 16B4 */ addiu  $a1, $sp, 0x30
/* 16B8 */ sw     $zero, 0x34($sp)
/* 16BC */ jalr   $t9
/* 16C0 */ sw     $a2, 0x2C($sp)
/* 16C4 */ lw     $t6, 0x20($v0)
/* 16C8 */ lw     $gp, 0x18($sp)
/* 16CC */ lw     $v1, 0x34($sp)
/* 16D0 */ bltz   $t6, .L16DC
/* 16D4 */ lw     $a2, 0x2C($sp)
/* 16D8 */ addiu  $v1, $zero, 0x1
.L16DC:
/* 16DC */ lw     $a0, 0x40($sp)
.L16E0:
/* 16E0 */ lb     $t7, 0x0($a0)
/* 16E4 */ bnel   $t7, $zero, .L1720
/* 16E8 */ lw     $v0, 0x18($a2)
/* 16EC */ beql   $v1, $zero, .L1704
/* 16F0 */ lw     $v0, 0x18($a2)
/* 16F4 */ lw     $t8, 0x20($a2)
/* 16F8 */ b      .L1744
/* 16FC */ sw     $t8, 0x10($s0)
/* 1700 */ lw     $v0, 0x18($a2)
.L1704:
/* 1704 */ bltzl  $v0, .L1748
/* 1708 */ lw     $ra, 0x1C($sp)
/* 170C */ sw     $v0, 0x10($s0)
/* 1710 */ addiu  $t9, $zero, 0x1
/* 1714 */ b      .L1744
/* 1718 */ sb     $t9, 0x0($a0)
/* 171C */ lw     $v0, 0x18($a2)
.L1720:
/* 1720 */ beqz   $v0, .L1730
/* 1724 */ nop
/* 1728 */ b      .L1744
/* 172C */ sw     $v0, 0x10($s0)
.L1730:
/* 1730 */ beql   $v1, $zero, .L1748
/* 1734 */ lw     $ra, 0x1C($sp)
/* 1738 */ lw     $t0, 0x20($a2)
/* 173C */ sw     $t0, 0x10($s0)
/* 1740 */ sb     $zero, 0x0($a0)
.L1744:
/* 1744 */ lw     $ra, 0x1C($sp)
.L1748:
/* 1748 */ lw     $s0, 0x14($sp)
/* 174C */ addiu  $sp, $sp, 0x38
/* 1750 */ jr     $ra
/* 1754 */ nop

# Position and speed on the curve between two race points.
glabel raceEvalSection
/* 1758 */ lui    $gp, 0x0
/* 175C */ ori    $gp, $gp, 0x0
/* 1760 */ nop
/* 1764 */ addiu  $sp, $sp, -0xD8
/* 1768 */ sw     $fp, 0x68($sp)
/* 176C */ sw     $s4, 0x54($sp)
/* 1770 */ sw     $s2, 0x4C($sp)
/* 1774 */ sw     $s0, 0x44($sp)
/* 1778 */ or     $s0, $a0, $zero
/* 177C */ or     $s2, $a1, $zero
/* 1780 */ or     $s4, $a2, $zero
/* 1784 */ or     $fp, $a3, $zero
/* 1788 */ sw     $ra, 0x6C($sp)
/* 178C */ sw     $gp, 0x64($sp)
/* 1790 */ sw     $s7, 0x60($sp)
/* 1794 */ sw     $s6, 0x5C($sp)
/* 1798 */ sw     $s5, 0x58($sp)
/* 179C */ sw     $s3, 0x50($sp)
/* 17A0 */ sw     $s1, 0x48($sp)
/* 17A4 */ sdc1   $f30, 0x38($sp)
/* 17A8 */ sdc1   $f28, 0x30($sp)
/* 17AC */ sdc1   $f26, 0x28($sp)
/* 17B0 */ sdc1   $f24, 0x20($sp)
/* 17B4 */ sdc1   $f22, 0x18($sp)
/* 17B8 */ sdc1   $f20, 0x10($sp)
/* 17BC */ addiu  $t6, $zero, 0x1
/* 17C0 */ bnez   $s0, .L17D0
/* 17C4 */ sw     $t6, 0xD0($sp)
/* 17C8 */ b      .L1F18
/* 17CC */ or     $v0, $zero, $zero
.L17D0:
/* 17D0 */ lw     $t9, GOT_raceFindPoint($gp)
/* 17D4 */ sll    $s1, $s2, 2
/* 17D8 */ addiu  $s3, $sp, 0xD4
/* 17DC */ sw     $s0, 0xAC($sp)
/* 17E0 */ addu   $t7, $s0, $s1
/* 17E4 */ lw     $a0, 0x20($t7)
/* 17E8 */ jalr   $t9
/* 17EC */ or     $a1, $s3, $zero
/* 17F0 */ lw     $gp, 0x64($sp)
/* 17F4 */ bnez   $v0, .L1828
/* 17F8 */ sw     $v0, 0xB0($sp)
/* 17FC */ negu   $t8, $s1
/* 1800 */ addu   $t9, $s0, $t8
/* 1804 */ lw     $a0, 0x24($t9)
/* 1808 */ lw     $t9, GOT_raceFindPoint($gp)
/* 180C */ or     $a1, $s3, $zero
/* 1810 */ jalr   $t9
/* 1814 */ nop
/* 1818 */ addiu  $t0, $zero, 0x2
/* 181C */ lw     $gp, 0x64($sp)
/* 1820 */ sw     $t0, 0xD0($sp)
/* 1824 */ sw     $v0, 0xB0($sp)
.L1828:
/* 1828 */ bnez   $v0, .L1838
/* 182C */ lw     $s5, 0xAC($sp)
/* 1830 */ b      .L1F18
/* 1834 */ or     $v0, $zero, $zero
.L1838:
/* 1838 */ lbu    $t1, 0x29($s5)
/* 183C */ lw     $t9, GOT_mathSinF($gp)
/* 1840 */ lw     $s6, 0xB0($sp)
/* 1844 */ sll    $t2, $t1, 24
/* 1848 */ jalr   $t9
/* 184C */ sra    $a0, $t2, 16
/* 1850 */ neg.s  $f4, $f0
/* 1854 */ lw     $gp, 0x64($sp)
/* 1858 */ swc1   $f4, 0xA8($sp)
/* 185C */ lbu    $t4, 0x29($s5)
/* 1860 */ lw     $t9, GOT_mathCosF($gp)
/* 1864 */ sll    $t5, $t4, 24
/* 1868 */ jalr   $t9
/* 186C */ sra    $a0, $t5, 16
/* 1870 */ lw     $gp, 0x64($sp)
/* 1874 */ lbu    $t7, 0x29($s6)
/* 1878 */ lwc1   $f30, 0xA8($sp)
/* 187C */ lw     $t9, GOT_mathSinF($gp)
/* 1880 */ sll    $t8, $t7, 24
/* 1884 */ neg.s  $f20, $f0
/* 1888 */ jalr   $t9
/* 188C */ sra    $a0, $t8, 16
/* 1890 */ neg.s  $f6, $f0
/* 1894 */ lw     $gp, 0x64($sp)
/* 1898 */ swc1   $f6, 0xA0($sp)
/* 189C */ lbu    $t0, 0x29($s6)
/* 18A0 */ lw     $t9, GOT_mathCosF($gp)
/* 18A4 */ sll    $t1, $t0, 24
/* 18A8 */ jalr   $t9
/* 18AC */ sra    $a0, $t1, 16
/* 18B0 */ lw     $gp, 0x64($sp)
/* 18B4 */ lbu    $t3, 0x2A($s5)
/* 18B8 */ lwc1   $f8, 0xA0($sp)
/* 18BC */ lw     $at, GOT_ro($gp)
/* 18C0 */ mtc1   $t3, $f10
/* 18C4 */ lbu    $v0, 0xEF($sp)
/* 18C8 */ neg.s  $f2, $f0
/* 18CC */ mov.s  $f28, $f8
/* 18D0 */ lwc1   $f12, %lo(ro_80)($at)
/* 18D4 */ bgez   $t3, .L18EC
/* 18D8 */ cvt.s.w $f16, $f10
/* 18DC */ lui    $at, 0x4F80
/* 18E0 */ mtc1   $at, $f18
/* 18E4 */ nop
/* 18E8 */ add.s  $f16, $f16, $f18
.L18EC:
/* 18EC */ lbu    $t4, 0x2A($s6)
/* 18F0 */ mul.s  $f22, $f16, $f12
/* 18F4 */ lui    $at, 0x4F80
/* 18F8 */ mtc1   $t4, $f4
/* 18FC */ bgez   $t4, .L1910
/* 1900 */ cvt.s.w $f6, $f4
/* 1904 */ mtc1   $at, $f10
/* 1908 */ nop
/* 190C */ add.s  $f6, $f6, $f10
.L1910:
/* 1910 */ mul.s  $f24, $f6, $f12
/* 1914 */ addiu  $at, $zero, 0x1
/* 1918 */ bne    $v0, $at, .L1B5C
/* 191C */ or     $s0, $v0, $zero
/* 1920 */ mul.s  $f26, $f22, $f20
/* 1924 */ lwc1   $f18, 0xA8($sp)
/* 1928 */ neg.s  $f16, $f8
/* 192C */ mul.s  $f28, $f24, $f2
/* 1930 */ neg.s  $f18, $f18
/* 1934 */ mtc1   $zero, $f20
/* 1938 */ mul.s  $f16, $f24, $f16
/* 193C */ or     $s1, $fp, $zero
/* 1940 */ lw     $s2, 0xE8($sp)
/* 1944 */ mul.s  $f30, $f22, $f18
/* 1948 */ or     $s7, $zero, $zero
/* 194C */ or     $s0, $s4, $zero
/* 1950 */ addiu  $fp, $zero, 0x10
/* 1954 */ swc1   $f16, 0x70($sp)
.L1958:
/* 1958 */ sra    $v0, $s7, 2
/* 195C */ addu   $s3, $s5, $v0
/* 1960 */ lb     $t5, 0x2D($s3)
/* 1964 */ lwc1   $f8, 0x8($s5)
/* 1968 */ addu   $s4, $s6, $v0
/* 196C */ mtc1   $t5, $f6
/* 1970 */ nop
/* 1974 */ cvt.s.w $f18, $f6
/* 1978 */ mul.s  $f16, $f18, $f26
/* 197C */ add.s  $f4, $f16, $f8
/* 1980 */ swc1   $f4, 0x0($s0)
/* 1984 */ lb     $t6, 0x2D($s4)
/* 1988 */ lwc1   $f16, 0x8($s6)
/* 198C */ mtc1   $t6, $f10
/* 1990 */ nop
/* 1994 */ cvt.s.w $f6, $f10
/* 1998 */ mul.s  $f18, $f6, $f28
/* 199C */ add.s  $f8, $f18, $f16
/* 19A0 */ swc1   $f8, 0x4($s0)
/* 19A4 */ lbu    $t7, 0x3E($s5)
/* 19A8 */ lw     $t9, GOT_mathSinF($gp)
/* 19AC */ sll    $t8, $t7, 24
/* 19B0 */ jalr   $t9
/* 19B4 */ sra    $a0, $t8, 16
/* 19B8 */ lbu    $t0, 0x3D($s5)
/* 19BC */ lw     $gp, 0x64($sp)
/* 19C0 */ lui    $at, 0x4F80
/* 19C4 */ mtc1   $t0, $f4
/* 19C8 */ bgez   $t0, .L19DC
/* 19CC */ cvt.s.w $f10, $f4
/* 19D0 */ mtc1   $at, $f6
/* 19D4 */ nop
/* 19D8 */ add.s  $f10, $f10, $f6
.L19DC:
/* 19DC */ mul.s  $f2, $f0, $f10
/* 19E0 */ add.s  $f18, $f2, $f2
/* 19E4 */ swc1   $f18, 0x8($s0)
/* 19E8 */ lbu    $t1, 0x3E($s6)
/* 19EC */ lw     $t9, GOT_mathSinF($gp)
/* 19F0 */ sll    $t2, $t1, 24
/* 19F4 */ jalr   $t9
/* 19F8 */ sra    $a0, $t2, 16
/* 19FC */ lbu    $t4, 0x3D($s6)
/* 1A00 */ lw     $gp, 0x64($sp)
/* 1A04 */ lui    $at, 0x4F80
/* 1A08 */ mtc1   $t4, $f16
/* 1A0C */ bgez   $t4, .L1A20
/* 1A10 */ cvt.s.w $f8, $f16
/* 1A14 */ mtc1   $at, $f4
/* 1A18 */ nop
/* 1A1C */ add.s  $f8, $f8, $f4
.L1A20:
/* 1A20 */ mul.s  $f2, $f0, $f8
/* 1A24 */ add.s  $f6, $f2, $f2
/* 1A28 */ swc1   $f6, 0xC($s0)
/* 1A2C */ lb     $t5, 0x31($s3)
/* 1A30 */ lwc1   $f4, 0xC($s5)
/* 1A34 */ mtc1   $t5, $f10
/* 1A38 */ nop
/* 1A3C */ cvt.s.w $f18, $f10
/* 1A40 */ mul.s  $f16, $f18, $f22
/* 1A44 */ add.s  $f8, $f16, $f4
/* 1A48 */ swc1   $f8, 0x0($s1)
/* 1A4C */ lb     $t6, 0x31($s4)
/* 1A50 */ lwc1   $f16, 0xC($s6)
/* 1A54 */ swc1   $f20, 0x8($s1)
/* 1A58 */ mtc1   $t6, $f6
/* 1A5C */ swc1   $f20, 0xC($s1)
/* 1A60 */ cvt.s.w $f10, $f6
/* 1A64 */ mul.s  $f18, $f10, $f24
/* 1A68 */ add.s  $f4, $f18, $f16
/* 1A6C */ swc1   $f4, 0x4($s1)
/* 1A70 */ lb     $t7, 0x2D($s3)
/* 1A74 */ lwc1   $f18, 0x10($s5)
/* 1A78 */ mtc1   $t7, $f8
/* 1A7C */ nop
/* 1A80 */ cvt.s.w $f6, $f8
/* 1A84 */ mul.s  $f10, $f6, $f30
/* 1A88 */ add.s  $f16, $f10, $f18
/* 1A8C */ swc1   $f16, 0x0($s2)
/* 1A90 */ lb     $t8, 0x2D($s4)
/* 1A94 */ lwc1   $f6, 0x70($sp)
/* 1A98 */ lwc1   $f18, 0x10($s6)
/* 1A9C */ mtc1   $t8, $f4
/* 1AA0 */ nop
/* 1AA4 */ cvt.s.w $f8, $f4
/* 1AA8 */ mul.s  $f10, $f8, $f6
/* 1AAC */ add.s  $f16, $f10, $f18
/* 1AB0 */ swc1   $f16, 0x4($s2)
/* 1AB4 */ lbu    $t9, 0x3E($s5)
/* 1AB8 */ sll    $t0, $t9, 24
/* 1ABC */ lw     $t9, GOT_mathCosF($gp)
/* 1AC0 */ sra    $a0, $t0, 16
/* 1AC4 */ jalr   $t9
/* 1AC8 */ nop
/* 1ACC */ lbu    $t2, 0x3D($s5)
/* 1AD0 */ lw     $gp, 0x64($sp)
/* 1AD4 */ lui    $at, 0x4F80
/* 1AD8 */ mtc1   $t2, $f4
/* 1ADC */ bgez   $t2, .L1AF0
/* 1AE0 */ cvt.s.w $f8, $f4
/* 1AE4 */ mtc1   $at, $f6
/* 1AE8 */ nop
/* 1AEC */ add.s  $f8, $f8, $f6
.L1AF0:
/* 1AF0 */ mul.s  $f2, $f0, $f8
/* 1AF4 */ add.s  $f10, $f2, $f2
/* 1AF8 */ swc1   $f10, 0x8($s2)
/* 1AFC */ lbu    $t3, 0x3E($s6)
/* 1B00 */ lw     $t9, GOT_mathCosF($gp)
/* 1B04 */ sll    $t4, $t3, 24
/* 1B08 */ jalr   $t9
/* 1B0C */ sra    $a0, $t4, 16
/* 1B10 */ lbu    $t6, 0x3D($s6)
/* 1B14 */ lw     $gp, 0x64($sp)
/* 1B18 */ lui    $at, 0x4F80
/* 1B1C */ mtc1   $t6, $f18
/* 1B20 */ bgez   $t6, .L1B34
/* 1B24 */ cvt.s.w $f16, $f18
/* 1B28 */ mtc1   $at, $f4
/* 1B2C */ nop
/* 1B30 */ add.s  $f16, $f16, $f4
.L1B34:
/* 1B34 */ mul.s  $f2, $f0, $f16
/* 1B38 */ addiu  $s7, $s7, 0x4
/* 1B3C */ addiu  $s0, $s0, 0x10
/* 1B40 */ addiu  $s1, $s1, 0x10
/* 1B44 */ addiu  $s2, $s2, 0x10
/* 1B48 */ add.s  $f6, $f2, $f2
/* 1B4C */ bne    $s7, $fp, .L1958
/* 1B50 */ swc1   $f6, -0x4($s2)
/* 1B54 */ b      .L1F18
/* 1B58 */ lw     $v0, 0xD0($sp)
.L1B5C:
/* 1B5C */ bnez   $v0, .L1D10
/* 1B60 */ addu   $t3, $s5, $s0
/* 1B64 */ mul.s  $f10, $f22, $f20
/* 1B68 */ lwc1   $f26, 0xF0($sp)
/* 1B6C */ lwc1   $f8, 0x8($s5)
/* 1B70 */ mul.s  $f18, $f10, $f26
/* 1B74 */ nop
/* 1B78 */ mul.s  $f6, $f24, $f2
/* 1B7C */ add.s  $f4, $f8, $f18
/* 1B80 */ mul.s  $f10, $f6, $f26
/* 1B84 */ swc1   $f4, 0x0($s4)
/* 1B88 */ lwc1   $f16, 0x8($s6)
/* 1B8C */ add.s  $f8, $f16, $f10
/* 1B90 */ swc1   $f8, 0x4($s4)
/* 1B94 */ lbu    $t7, 0x3E($s5)
/* 1B98 */ lw     $t9, GOT_mathSinF($gp)
/* 1B9C */ sll    $t8, $t7, 24
/* 1BA0 */ jalr   $t9
/* 1BA4 */ sra    $a0, $t8, 16
/* 1BA8 */ lbu    $t0, 0x3D($s5)
/* 1BAC */ lw     $gp, 0x64($sp)
/* 1BB0 */ lui    $at, 0x4F80
/* 1BB4 */ mtc1   $t0, $f18
/* 1BB8 */ bgez   $t0, .L1BCC
/* 1BBC */ cvt.s.w $f4, $f18
/* 1BC0 */ mtc1   $at, $f6
/* 1BC4 */ nop
/* 1BC8 */ add.s  $f4, $f4, $f6
.L1BCC:
/* 1BCC */ mul.s  $f2, $f0, $f4
/* 1BD0 */ add.s  $f16, $f2, $f2
/* 1BD4 */ swc1   $f16, 0x8($s4)
/* 1BD8 */ lbu    $t1, 0x3E($s6)
/* 1BDC */ lw     $t9, GOT_mathSinF($gp)
/* 1BE0 */ sll    $t2, $t1, 24
/* 1BE4 */ jalr   $t9
/* 1BE8 */ sra    $a0, $t2, 16
/* 1BEC */ lbu    $t4, 0x3D($s6)
/* 1BF0 */ mtc1   $zero, $f20
/* 1BF4 */ lw     $gp, 0x64($sp)
/* 1BF8 */ mtc1   $t4, $f10
/* 1BFC */ lw     $s3, 0xE8($sp)
/* 1C00 */ lwc1   $f12, 0xF4($sp)
/* 1C04 */ bgez   $t4, .L1C1C
/* 1C08 */ cvt.s.w $f8, $f10
/* 1C0C */ lui    $at, 0x4F80
/* 1C10 */ mtc1   $at, $f18
/* 1C14 */ nop
/* 1C18 */ add.s  $f8, $f8, $f18
.L1C1C:
/* 1C1C */ mul.s  $f2, $f0, $f8
/* 1C20 */ add.s  $f6, $f2, $f2
/* 1C24 */ mul.s  $f16, $f22, $f12
/* 1C28 */ swc1   $f6, 0xC($s4)
/* 1C2C */ lwc1   $f4, 0xC($s5)
/* 1C30 */ mul.s  $f8, $f24, $f12
/* 1C34 */ add.s  $f10, $f4, $f16
/* 1C38 */ neg.s  $f16, $f30
/* 1C3C */ swc1   $f10, 0x0($fp)
/* 1C40 */ mul.s  $f10, $f22, $f16
/* 1C44 */ lwc1   $f18, 0xC($s6)
/* 1C48 */ neg.s  $f16, $f28
/* 1C4C */ swc1   $f20, 0x8($fp)
/* 1C50 */ swc1   $f20, 0xC($fp)
/* 1C54 */ add.s  $f6, $f18, $f8
/* 1C58 */ mul.s  $f18, $f10, $f26
/* 1C5C */ swc1   $f6, 0x4($fp)
/* 1C60 */ mul.s  $f10, $f24, $f16
/* 1C64 */ lwc1   $f4, 0x10($s5)
/* 1C68 */ add.s  $f8, $f4, $f18
/* 1C6C */ mul.s  $f4, $f10, $f26
/* 1C70 */ swc1   $f8, 0x0($s3)
/* 1C74 */ lwc1   $f6, 0x10($s6)
/* 1C78 */ add.s  $f18, $f6, $f4
/* 1C7C */ swc1   $f18, 0x4($s3)
/* 1C80 */ lbu    $t5, 0x3E($s5)
/* 1C84 */ lw     $t9, GOT_mathCosF($gp)
/* 1C88 */ sll    $t6, $t5, 24
/* 1C8C */ jalr   $t9
/* 1C90 */ sra    $a0, $t6, 16
/* 1C94 */ lbu    $t8, 0x3D($s5)
/* 1C98 */ lw     $gp, 0x64($sp)
/* 1C9C */ lui    $at, 0x4F80
/* 1CA0 */ mtc1   $t8, $f8
/* 1CA4 */ bgez   $t8, .L1CB8
/* 1CA8 */ cvt.s.w $f16, $f8
/* 1CAC */ mtc1   $at, $f10
/* 1CB0 */ nop
/* 1CB4 */ add.s  $f16, $f16, $f10
.L1CB8:
/* 1CB8 */ mul.s  $f2, $f0, $f16
/* 1CBC */ add.s  $f6, $f2, $f2
/* 1CC0 */ swc1   $f6, 0x8($s3)
/* 1CC4 */ lbu    $t9, 0x3E($s6)
/* 1CC8 */ sll    $t0, $t9, 24
/* 1CCC */ lw     $t9, GOT_mathCosF($gp)
/* 1CD0 */ sra    $a0, $t0, 16
/* 1CD4 */ jalr   $t9
/* 1CD8 */ nop
/* 1CDC */ lbu    $t2, 0x3D($s6)
/* 1CE0 */ lw     $gp, 0x64($sp)
/* 1CE4 */ lui    $at, 0x4F80
/* 1CE8 */ mtc1   $t2, $f4
/* 1CEC */ bgez   $t2, .L1D00
/* 1CF0 */ cvt.s.w $f18, $f4
/* 1CF4 */ mtc1   $at, $f8
/* 1CF8 */ nop
/* 1CFC */ add.s  $f18, $f18, $f8
.L1D00:
/* 1D00 */ mul.s  $f2, $f0, $f18
/* 1D04 */ add.s  $f10, $f2, $f2
/* 1D08 */ b      .L1F14
/* 1D0C */ swc1   $f10, 0xC($s3)
.L1D10:
/* 1D10 */ lb     $t4, 0x2B($t3)
/* 1D14 */ mul.s  $f4, $f22, $f20
/* 1D18 */ lwc1   $f18, 0x8($s5)
/* 1D1C */ mtc1   $t4, $f16
/* 1D20 */ addu   $t5, $s6, $s0
/* 1D24 */ cvt.s.w $f6, $f16
/* 1D28 */ mul.s  $f8, $f6, $f4
/* 1D2C */ add.s  $f10, $f8, $f18
/* 1D30 */ mul.s  $f4, $f24, $f2
/* 1D34 */ swc1   $f10, 0x0($s4)
/* 1D38 */ lb     $t6, 0x2B($t5)
/* 1D3C */ lwc1   $f18, 0x8($s6)
/* 1D40 */ mtc1   $t6, $f16
/* 1D44 */ nop
/* 1D48 */ cvt.s.w $f6, $f16
/* 1D4C */ mul.s  $f8, $f6, $f4
/* 1D50 */ add.s  $f10, $f8, $f18
/* 1D54 */ swc1   $f10, 0x4($s4)
/* 1D58 */ lbu    $t7, 0x3E($s5)
/* 1D5C */ lw     $t9, GOT_mathSinF($gp)
/* 1D60 */ sll    $t8, $t7, 24
/* 1D64 */ jalr   $t9
/* 1D68 */ sra    $a0, $t8, 16
/* 1D6C */ lbu    $t0, 0x3D($s5)
/* 1D70 */ lw     $gp, 0x64($sp)
/* 1D74 */ lui    $at, 0x4F80
/* 1D78 */ mtc1   $t0, $f16
/* 1D7C */ bgez   $t0, .L1D90
/* 1D80 */ cvt.s.w $f6, $f16
/* 1D84 */ mtc1   $at, $f4
/* 1D88 */ nop
/* 1D8C */ add.s  $f6, $f6, $f4
.L1D90:
/* 1D90 */ mul.s  $f2, $f0, $f6
/* 1D94 */ add.s  $f8, $f2, $f2
/* 1D98 */ swc1   $f8, 0x8($s4)
/* 1D9C */ lbu    $t1, 0x3E($s6)
/* 1DA0 */ lw     $t9, GOT_mathSinF($gp)
/* 1DA4 */ sll    $t2, $t1, 24
/* 1DA8 */ jalr   $t9
/* 1DAC */ sra    $a0, $t2, 16
/* 1DB0 */ lbu    $t4, 0x3D($s6)
/* 1DB4 */ mtc1   $zero, $f20
/* 1DB8 */ lw     $gp, 0x64($sp)
/* 1DBC */ mtc1   $t4, $f18
/* 1DC0 */ lw     $s3, 0xE8($sp)
/* 1DC4 */ bgez   $t4, .L1DDC
/* 1DC8 */ cvt.s.w $f10, $f18
/* 1DCC */ lui    $at, 0x4F80
/* 1DD0 */ mtc1   $at, $f16
/* 1DD4 */ nop
/* 1DD8 */ add.s  $f10, $f10, $f16
.L1DDC:
/* 1DDC */ mul.s  $f2, $f0, $f10
/* 1DE0 */ addiu  $v0, $s0, -0x2
/* 1DE4 */ addu   $v1, $s5, $v0
/* 1DE8 */ addu   $a1, $s6, $v0
/* 1DEC */ add.s  $f4, $f2, $f2
/* 1DF0 */ swc1   $f4, 0xC($s4)
/* 1DF4 */ lb     $t5, 0x31($v1)
/* 1DF8 */ lwc1   $f16, 0xC($s5)
/* 1DFC */ mtc1   $t5, $f6
/* 1E00 */ nop
/* 1E04 */ cvt.s.w $f8, $f6
/* 1E08 */ mul.s  $f18, $f8, $f22
/* 1E0C */ add.s  $f10, $f18, $f16
/* 1E10 */ swc1   $f10, 0x0($fp)
/* 1E14 */ lb     $t6, 0x31($a1)
/* 1E18 */ lwc1   $f18, 0xC($s6)
/* 1E1C */ swc1   $f20, 0x8($fp)
/* 1E20 */ mtc1   $t6, $f4
/* 1E24 */ swc1   $f20, 0xC($fp)
/* 1E28 */ cvt.s.w $f6, $f4
/* 1E2C */ mul.s  $f8, $f6, $f24
/* 1E30 */ neg.s  $f6, $f30
/* 1E34 */ add.s  $f16, $f8, $f18
/* 1E38 */ mul.s  $f8, $f22, $f6
/* 1E3C */ swc1   $f16, 0x4($fp)
/* 1E40 */ lb     $t7, 0x2D($v1)
/* 1E44 */ lwc1   $f16, 0x10($s5)
/* 1E48 */ mtc1   $t7, $f10
/* 1E4C */ nop
/* 1E50 */ cvt.s.w $f4, $f10
/* 1E54 */ mul.s  $f18, $f4, $f8
/* 1E58 */ neg.s  $f8, $f28
/* 1E5C */ add.s  $f10, $f18, $f16
/* 1E60 */ mul.s  $f18, $f24, $f8
/* 1E64 */ swc1   $f10, 0x0($s3)
/* 1E68 */ lb     $t8, 0x2D($a1)
/* 1E6C */ lwc1   $f10, 0x10($s6)
/* 1E70 */ mtc1   $t8, $f6
/* 1E74 */ nop
/* 1E78 */ cvt.s.w $f4, $f6
/* 1E7C */ mul.s  $f16, $f4, $f18
/* 1E80 */ add.s  $f6, $f16, $f10
/* 1E84 */ swc1   $f6, 0x4($s3)
/* 1E88 */ lbu    $t9, 0x3E($s5)
/* 1E8C */ sll    $t0, $t9, 24
/* 1E90 */ lw     $t9, GOT_mathCosF($gp)
/* 1E94 */ sra    $a0, $t0, 16
/* 1E98 */ jalr   $t9
/* 1E9C */ nop
/* 1EA0 */ lbu    $t2, 0x3D($s5)
/* 1EA4 */ lw     $gp, 0x64($sp)
/* 1EA8 */ lui    $at, 0x4F80
/* 1EAC */ mtc1   $t2, $f8
/* 1EB0 */ bgez   $t2, .L1EC4
/* 1EB4 */ cvt.s.w $f4, $f8
/* 1EB8 */ mtc1   $at, $f18
/* 1EBC */ nop
/* 1EC0 */ add.s  $f4, $f4, $f18
.L1EC4:
/* 1EC4 */ mul.s  $f2, $f0, $f4
/* 1EC8 */ add.s  $f16, $f2, $f2
/* 1ECC */ swc1   $f16, 0x8($s3)
/* 1ED0 */ lbu    $t3, 0x3E($s6)
/* 1ED4 */ lw     $t9, GOT_mathCosF($gp)
/* 1ED8 */ sll    $t4, $t3, 24
/* 1EDC */ jalr   $t9
/* 1EE0 */ sra    $a0, $t4, 16
/* 1EE4 */ lbu    $t6, 0x3D($s6)
/* 1EE8 */ lw     $gp, 0x64($sp)
/* 1EEC */ lui    $at, 0x4F80
/* 1EF0 */ mtc1   $t6, $f10
/* 1EF4 */ bgez   $t6, .L1F08
/* 1EF8 */ cvt.s.w $f6, $f10
/* 1EFC */ mtc1   $at, $f8
/* 1F00 */ nop
/* 1F04 */ add.s  $f6, $f6, $f8
.L1F08:
/* 1F08 */ mul.s  $f2, $f0, $f6
/* 1F0C */ add.s  $f18, $f2, $f2
/* 1F10 */ swc1   $f18, 0xC($s3)
.L1F14:
/* 1F14 */ lw     $v0, 0xD0($sp)
.L1F18:
/* 1F18 */ lw     $ra, 0x6C($sp)
/* 1F1C */ ldc1   $f20, 0x10($sp)
/* 1F20 */ ldc1   $f22, 0x18($sp)
/* 1F24 */ ldc1   $f24, 0x20($sp)
/* 1F28 */ ldc1   $f26, 0x28($sp)
/* 1F2C */ ldc1   $f28, 0x30($sp)
/* 1F30 */ ldc1   $f30, 0x38($sp)
/* 1F34 */ lw     $s0, 0x44($sp)
/* 1F38 */ lw     $s1, 0x48($sp)
/* 1F3C */ lw     $s2, 0x4C($sp)
/* 1F40 */ lw     $s3, 0x50($sp)
/* 1F44 */ lw     $s4, 0x54($sp)
/* 1F48 */ lw     $s5, 0x58($sp)
/* 1F4C */ lw     $s6, 0x5C($sp)
/* 1F50 */ lw     $s7, 0x60($sp)
/* 1F54 */ lw     $fp, 0x68($sp)
/* 1F58 */ jr     $ra
/* 1F5C */ addiu  $sp, $sp, 0xD8

# Finds a race point by its number (binary search).
# export 8
glabel raceFindPoint
/* 1F60 */ lui    $gp, 0x0
/* 1F64 */ ori    $gp, $gp, 0x0
/* 1F68 */ nop
/* 1F6C */ addiu  $t6, $zero, -0x1
/* 1F70 */ bgez   $a0, .L1F80
/* 1F74 */ sw     $t6, 0x0($a1)
/* 1F78 */ jr     $ra
/* 1F7C */ or     $v0, $zero, $zero
.L1F80:
/* 1F80 */ lw     $v0, GOT_bss($gp)
/* 1F84 */ or     $v1, $zero, $zero
/* 1F88 */ lw     $v0, %lo(bss_6A0)($v0)
/* 1F8C */ addiu  $v0, $v0, -0x1
/* 1F90 */ bltzl  $v0, .L2000
/* 1F94 */ or     $v0, $zero, $zero
/* 1F98 */ lw     $t2, GOT_bss($gp)
/* 1F9C */ addiu  $t2, $t2, %lo(bss_60)
/* 1FA0 */ addu   $a3, $v0, $v1
.L1FA4:
/* 1FA4 */ sra    $t7, $a3, 1
/* 1FA8 */ sll    $t8, $t7, 3
/* 1FAC */ addu   $t0, $t2, $t8
/* 1FB0 */ lw     $t1, 0x0($t0)
/* 1FB4 */ or     $a3, $t7, $zero
/* 1FB8 */ or     $a2, $t7, $zero
/* 1FBC */ sltu   $at, $t1, $a0
/* 1FC0 */ beql   $at, $zero, .L1FD4
/* 1FC4 */ sltu   $at, $a0, $t1
/* 1FC8 */ b      .L1FF0
/* 1FCC */ addiu  $v1, $t7, 0x1
/* 1FD0 */ sltu   $at, $a0, $t1
.L1FD4:
/* 1FD4 */ beql   $at, $zero, .L1FE8
/* 1FD8 */ sw     $a3, 0x0($a1)
/* 1FDC */ b      .L1FF0
/* 1FE0 */ addiu  $v0, $a2, -0x1
/* 1FE4 */ sw     $a3, 0x0($a1)
.L1FE8:
/* 1FE8 */ jr     $ra
/* 1FEC */ lw     $v0, 0x4($t0)
.L1FF0:
/* 1FF0 */ slt    $at, $v0, $v1
/* 1FF4 */ beql   $at, $zero, .L1FA4
/* 1FF8 */ addu   $a3, $v0, $v1
/* 1FFC */ or     $v0, $zero, $zero
.L2000:
/* 2000 */ jr     $ra
/* 2004 */ nop
/* 2008 */ nop
/* 200C */ nop

dll_rodata
ro_0:
    .asciz "Warning: calcPosition: Stack overflow!!\n"
    .balign 4
    .asciz "racePostion: Error! (romdefno: %d) %d %i  \n"
    .balign 4
ro_58:
    .word 0x3DCCCCCD  # 0.1f
ro_5C:
    .word 0xBDCCCCCD  # -0.1f
ro_60:
    .word 0x3F7FBE77  # 0.999f
ro_64:
    .word 0x3F7D70A4  # 0.99f
ro_68:
    .word 0xBC23D70A  # -0.01f
ro_6C:
    .word 0x3C23D70A  # 0.01f
ro_70:
    .word 0xBC23D70A  # -0.01f
ro_74:
    .word 0x3C23D70A  # 0.01f
ro_78:
    .word 0x3F7FBE77  # 0.999f
ro_7C:
    .word 0x3F7FF972  # 0.9999f
ro_80:
    .word 0x3C360B61  # 0.0111111f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x28
bss_28: .space 0x28
bss_50: .space 0x4
bss_54: .space 0x4
bss_58: .space 0x2
bss_5A: .space 0x6
bss_60: .space 0x640
bss_6A0: .space 0x10
