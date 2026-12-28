# DLL 70 (id 0x46): menu_levelselect (level select: "LEVEL NOT AVAILABLE", list of 40+ places)
# text 0xC00, rodata 0xF0, data 0xD50, bss 0x10
.include "dll.inc"

dll_header 3, 1, 1
dll_ctor   menu_levelselect_ctor
dll_dtor   menu_levelselect_dtor
dll_export menuLevelselectEmptyUpdate  # 0
dll_export menuLevelselectEmptyExport1  # 1
dll_export menuLevelselectDraw  # 2
dll_header_end

dll_got
got_import mainDelayPause, 0x10
got_import gDLL_screen, 0x14
got_import dllMissingImport_321, 0x18
got_import gDLL_amseq2, 0x1C
got_import gDLL_gameplay, 0x20
got_import fontDrawWindow, 0x24
got_import mainStartMap, 0x28
dll_gp_relocs
    .word menuLevelselectDraw
    .word menuLevelselectStart
dll_data_relocs
dll_got_end

dll_text

glabel menu_levelselect_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel menu_levelselect_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0, called per frame: returns 0; the draw function does the work
# export 0
glabel menuLevelselectEmptyUpdate
/* 0018 */ or     $v0, $zero, $zero
/* 001C */ jr     $ra
/* 0020 */ nop

# does nothing
# export 1
glabel menuLevelselectEmptyExport1
/* 0024 */ jr     $ra
/* 0028 */ nop

# Draws the list of places and starts the chosen one.
# export 2
glabel menuLevelselectDraw
/* 002C */ lui    $gp, 0x0
/* 0030 */ ori    $gp, $gp, 0x0
/* 0034 */ nop
/* 0038 */ addiu  $sp, $sp, -0x30
/* 003C */ sw     $ra, 0x2C($sp)
/* 0040 */ sw     $gp, 0x28($sp)
/* 0044 */ sw     $s1, 0x24($sp)
/* 0048 */ sw     $s0, 0x20($sp)
/* 004C */ sw     $a0, 0x30($sp)
/* 0050 */ sw     $a1, 0x34($sp)
/* 0054 */ sw     $a2, 0x38($sp)
/* 0058 */ lw     $t9, GOT_mainDelayPause($gp)
/* 005C */ addiu  $a0, $zero, 0x14
/* 0060 */ jalr   $t9
/* 0064 */ nop
/* 0068 */ lw     $gp, 0x28($sp)
/* 006C */ addiu  $a0, $zero, 0x2
/* 0070 */ lw     $t6, GOT_gDLL_screen($gp)
/* 0074 */ lw     $t6, 0x0($t6)
/* 0078 */ lw     $t7, 0x0($t6)
/* 007C */ lw     $t9, 0x4($t7)  # gDLL_screen[0]
/* 0080 */ jalr   $t9
/* 0084 */ nop
/* 0088 */ lw     $gp, 0x28($sp)
/* 008C */ lw     $t8, GOT_data($gp)
/* 0090 */ lw     $t8, %lo(data_D48)($t8)
/* 0094 */ bnez   $t8, .LAA0
/* 0098 */ nop
/* 009C */ lw     $t0, GOT_dllMissingImport_321($gp)
/* 00A0 */ addiu  $a0, $zero, 0x78
/* 00A4 */ lw     $t0, 0x0($t0)
/* 00A8 */ lw     $t1, 0x0($t0)
/* 00AC */ lw     $t9, 0x4($t1)  # dllMissingImport[0]
/* 00B0 */ jalr   $t9
/* 00B4 */ nop
/* 00B8 */ lw     $gp, 0x28($sp)
/* 00BC */ lw     $a0, GOT_data($gp)
/* 00C0 */ lw     $a0, %lo(data_D44)($a0)
/* 00C4 */ slti   $at, $a0, 0x4
/* 00C8 */ beql   $at, $zero, .L128
/* 00CC */ slti   $at, $a0, 0x31
/* 00D0 */ lw     $s1, GOT_data($gp)
/* 00D4 */ or     $s0, $zero, $zero
/* 00D8 */ addiu  $s1, $s1, %lo(data_0)
.LDC:
/* 00DC */ lw     $t2, GOT_dllMissingImport_321($gp)
/* 00E0 */ lw     $a3, GOT_data($gp)
/* 00E4 */ or     $a0, $s0, $zero
/* 00E8 */ lw     $t2, 0x0($t2)
/* 00EC */ or     $a1, $s1, $zero
/* 00F0 */ addiu  $a2, $zero, 0x20
/* 00F4 */ lw     $t3, 0x0($t2)
/* 00F8 */ lw     $a3, %lo(data_D40)($a3)
/* 00FC */ lw     $t9, 0xC($t3)  # dllMissingImport[2]
/* 0100 */ jalr   $t9
/* 0104 */ nop
/* 0108 */ addiu  $s0, $s0, 0x1
/* 010C */ addiu  $at, $zero, 0x9
/* 0110 */ addiu  $s1, $s1, 0x40
/* 0114 */ bne    $s0, $at, .LDC
/* 0118 */ lw     $gp, 0x28($sp)
/* 011C */ b      .L1F4
/* 0120 */ nop
/* 0124 */ slti   $at, $a0, 0x31
.L128:
/* 0128 */ bnez   $at, .L184
/* 012C */ addiu  $v0, $a0, -0x4
/* 0130 */ lw     $s1, GOT_data($gp)
/* 0134 */ addiu  $s0, $zero, 0x2C
/* 0138 */ addiu  $s1, $s1, %lo(data_B00)
.L13C:
/* 013C */ lw     $t4, GOT_dllMissingImport_321($gp)
/* 0140 */ lw     $a3, GOT_data($gp)
/* 0144 */ or     $a0, $s0, $zero
/* 0148 */ lw     $t4, 0x0($t4)
/* 014C */ or     $a1, $s1, $zero
/* 0150 */ addiu  $a2, $zero, 0x20
/* 0154 */ lw     $t5, 0x0($t4)
/* 0158 */ lw     $a3, %lo(data_D40)($a3)
/* 015C */ lw     $t9, 0xC($t5)  # dllMissingImport[2]
/* 0160 */ jalr   $t9
/* 0164 */ nop
/* 0168 */ addiu  $s0, $s0, 0x1
/* 016C */ addiu  $at, $zero, 0x35
/* 0170 */ addiu  $s1, $s1, 0x40
/* 0174 */ bne    $s0, $at, .L13C
/* 0178 */ lw     $gp, 0x28($sp)
/* 017C */ b      .L1F4
/* 0180 */ nop
.L184:
/* 0184 */ addiu  $t6, $a0, 0x5
/* 0188 */ slt    $at, $v0, $t6
/* 018C */ beqz   $at, .L1F4
/* 0190 */ or     $s0, $v0, $zero
/* 0194 */ lw     $t8, GOT_data($gp)
/* 0198 */ sll    $t7, $v0, 6
/* 019C */ addiu  $t8, $t8, %lo(data_0)
/* 01A0 */ addu   $s1, $t7, $t8
.L1A4:
/* 01A4 */ lw     $t0, GOT_dllMissingImport_321($gp)
/* 01A8 */ lw     $a3, GOT_data($gp)
/* 01AC */ or     $a0, $s0, $zero
/* 01B0 */ lw     $t0, 0x0($t0)
/* 01B4 */ or     $a1, $s1, $zero
/* 01B8 */ addiu  $a2, $zero, 0x20
/* 01BC */ lw     $t1, 0x0($t0)
/* 01C0 */ lw     $a3, %lo(data_D40)($a3)
/* 01C4 */ lw     $t9, 0xC($t1)  # dllMissingImport[2]
/* 01C8 */ jalr   $t9
/* 01CC */ nop
/* 01D0 */ lw     $gp, 0x28($sp)
/* 01D4 */ addiu  $s0, $s0, 0x1
/* 01D8 */ addiu  $s1, $s1, 0x40
/* 01DC */ lw     $a0, GOT_data($gp)
/* 01E0 */ lw     $a0, %lo(data_D44)($a0)
/* 01E4 */ addiu  $t2, $a0, 0x5
/* 01E8 */ slt    $at, $s0, $t2
/* 01EC */ bnez   $at, .L1A4
/* 01F0 */ nop
.L1F4:
/* 01F4 */ lw     $t3, GOT_dllMissingImport_321($gp)
/* 01F8 */ lw     $s0, GOT_data($gp)
/* 01FC */ lw     $a0, GOT_data($gp)
/* 0200 */ lw     $t3, 0x0($t3)
/* 0204 */ lw     $s0, %lo(data_D40)($s0)
/* 0208 */ addiu  $a0, $a0, %lo(data_D40)
/* 020C */ lw     $t4, 0x0($t3)
/* 0210 */ lw     $t9, 0x18($t4)  # dllMissingImport[5]
/* 0214 */ jalr   $t9
/* 0218 */ nop
/* 021C */ bnez   $s0, .L240
/* 0220 */ lw     $gp, 0x28($sp)
/* 0224 */ lw     $v1, GOT_data($gp)
/* 0228 */ addiu  $at, $zero, 0x8
/* 022C */ lw     $v1, %lo(data_D40)($v1)
/* 0230 */ bne    $v1, $at, .L240
/* 0234 */ nop
/* 0238 */ b      .L32C
/* 023C */ addiu  $a0, $zero, 0x34
.L240:
/* 0240 */ lw     $v1, GOT_data($gp)
/* 0244 */ addiu  $at, $zero, 0x8
/* 0248 */ bne    $s0, $at, .L260
/* 024C */ lw     $v1, %lo(data_D40)($v1)
/* 0250 */ bnel   $v1, $zero, .L264
/* 0254 */ slt    $at, $v1, $s0
/* 0258 */ b      .L32C
/* 025C */ or     $a0, $zero, $zero
.L260:
/* 0260 */ slt    $at, $v1, $s0
.L264:
/* 0264 */ beql   $at, $zero, .L2A8
/* 0268 */ slt    $at, $s0, $v1
/* 026C */ lw     $a0, GOT_data($gp)
/* 0270 */ lw     $t6, GOT_data($gp)
/* 0274 */ lw     $a0, %lo(data_D44)($a0)
/* 0278 */ addiu  $t6, $t6, %lo(data_0)
/* 027C */ sll    $t5, $a0, 6
/* 0280 */ addu   $v1, $t5, $t6
/* 0284 */ lbu    $t7, -0x40($v1)
.L288:
/* 0288 */ addiu  $a0, $a0, -0x1
/* 028C */ addiu  $v1, $v1, -0x40
/* 0290 */ beql   $t7, $zero, .L288
/* 0294 */ lbu    $t7, -0x40($v1)
/* 0298 */ lw     $at, GOT_data($gp)
/* 029C */ b      .L2E4
/* 02A0 */ sw     $a0, %lo(data_D44)($at)
/* 02A4 */ slt    $at, $s0, $v1
.L2A8:
/* 02A8 */ beqz   $at, .L2E4
/* 02AC */ nop
/* 02B0 */ lw     $a0, GOT_data($gp)
/* 02B4 */ lw     $t0, GOT_data($gp)
/* 02B8 */ lw     $a0, %lo(data_D44)($a0)
/* 02BC */ addiu  $t0, $t0, %lo(data_0)
/* 02C0 */ sll    $t8, $a0, 6
/* 02C4 */ addu   $v1, $t8, $t0
/* 02C8 */ lbu    $t1, 0x40($v1)
.L2CC:
/* 02CC */ addiu  $a0, $a0, 0x1
/* 02D0 */ addiu  $v1, $v1, 0x40
/* 02D4 */ beql   $t1, $zero, .L2CC
/* 02D8 */ lbu    $t1, 0x40($v1)
/* 02DC */ lw     $at, GOT_data($gp)
/* 02E0 */ sw     $a0, %lo(data_D44)($at)
.L2E4:
/* 02E4 */ lw     $a0, GOT_data($gp)
/* 02E8 */ lw     $a0, %lo(data_D44)($a0)
/* 02EC */ slti   $at, $a0, 0x4
/* 02F0 */ beql   $at, $zero, .L308
/* 02F4 */ slti   $at, $a0, 0x31
/* 02F8 */ lw     $at, GOT_data($gp)
/* 02FC */ b      .L32C
/* 0300 */ sw     $a0, %lo(data_D40)($at)
/* 0304 */ slti   $at, $a0, 0x31
.L308:
/* 0308 */ bnez   $at, .L320
/* 030C */ nop
/* 0310 */ lw     $at, GOT_data($gp)
/* 0314 */ addiu  $v1, $a0, -0x2C
/* 0318 */ b      .L32C
/* 031C */ sw     $v1, %lo(data_D40)($at)
.L320:
/* 0320 */ lw     $at, GOT_data($gp)
/* 0324 */ addiu  $v1, $zero, 0x4
/* 0328 */ sw     $v1, %lo(data_D40)($at)
.L32C:
/* 032C */ lw     $at, GOT_data($gp)
/* 0330 */ bltz   $v0, .LB28
/* 0334 */ sw     $a0, %lo(data_D44)($at)
/* 0338 */ lw     $at, GOT_data($gp)
/* 033C */ sw     $a0, %lo(data_D44)($at)
/* 0340 */ sltiu  $at, $a0, 0x35
/* 0344 */ beqz   $at, .LA90
/* 0348 */ nop
/* 034C */ lw     $at, GOT_ro($gp)
/* 0350 */ sll    $t2, $a0, 2
/* 0354 */ addu   $at, $at, $t2
/* 0358 */ lw     $t2, %lo(jtbl_14)($at)
/* 035C */ addu   $t2, $t2, $gp
/* 0360 */ jr     $t2
/* 0364 */ nop
.L368:
/* 0368 */ lw     $t3, GOT_gDLL_amseq2($gp)
/* 036C */ sw     $zero, 0x10($sp)
/* 0370 */ or     $a0, $zero, $zero
/* 0374 */ lw     $t3, 0x0($t3)
/* 0378 */ addiu  $a1, $zero, 0x23
/* 037C */ or     $a2, $zero, $zero
/* 0380 */ lw     $t4, 0x0($t3)
/* 0384 */ or     $a3, $zero, $zero
/* 0388 */ lw     $t9, 0x4($t4)  # gDLL_amseq2[0]
/* 038C */ jalr   $t9
/* 0390 */ nop
/* 0394 */ lw     $gp, 0x28($sp)
/* 0398 */ or     $a0, $zero, $zero
/* 039C */ or     $a1, $zero, $zero
/* 03A0 */ lw     $t5, GOT_gDLL_gameplay($gp)
/* 03A4 */ lw     $t5, 0x0($t5)
/* 03A8 */ lw     $t6, 0x0($t5)
/* 03AC */ lw     $t9, 0x8($t6)  # gDLL_gameplay[1]
/* 03B0 */ jalr   $t9
/* 03B4 */ nop
/* 03B8 */ b      .LB44
/* 03BC */ lw     $gp, 0x28($sp)
.L3C0:
/* 03C0 */ lw     $t7, GOT_gDLL_amseq2($gp)
/* 03C4 */ sw     $zero, 0x10($sp)
/* 03C8 */ or     $a0, $zero, $zero
/* 03CC */ lw     $t7, 0x0($t7)
/* 03D0 */ addiu  $a1, $zero, 0x23
/* 03D4 */ or     $a2, $zero, $zero
/* 03D8 */ lw     $t8, 0x0($t7)
/* 03DC */ or     $a3, $zero, $zero
/* 03E0 */ lw     $t9, 0x4($t8)  # gDLL_amseq2[0]
/* 03E4 */ jalr   $t9
/* 03E8 */ nop
/* 03EC */ lw     $gp, 0x28($sp)
/* 03F0 */ or     $a0, $zero, $zero
/* 03F4 */ addiu  $a1, $zero, 0x1
/* 03F8 */ lw     $t0, GOT_gDLL_gameplay($gp)
/* 03FC */ lw     $t0, 0x0($t0)
/* 0400 */ lw     $t1, 0x0($t0)
/* 0404 */ lw     $t9, 0xC($t1)  # gDLL_gameplay[2]
/* 0408 */ jalr   $t9
/* 040C */ nop
/* 0410 */ b      .LB44
/* 0414 */ lw     $gp, 0x28($sp)
.L418:
/* 0418 */ lw     $t9, GOT_text($gp)
/* 041C */ or     $a0, $zero, $zero
/* 0420 */ or     $a1, $zero, $zero
/* 0424 */ addiu  $t9, $t9, %lo(menuLevelselectStart)
/* 0428 */ jalr   $t9
/* 042C */ addiu  $a2, $zero, 0x1
/* 0430 */ b      .LB44
/* 0434 */ lw     $gp, 0x28($sp)
.L438:
/* 0438 */ lw     $t9, GOT_text($gp)
/* 043C */ addiu  $a0, $zero, 0x7
/* 0440 */ or     $a1, $zero, $zero
/* 0444 */ addiu  $t9, $t9, %lo(menuLevelselectStart)
/* 0448 */ jalr   $t9
/* 044C */ or     $a2, $zero, $zero
/* 0450 */ b      .LB44
/* 0454 */ lw     $gp, 0x28($sp)
.L458:
/* 0458 */ lw     $t9, GOT_text($gp)
/* 045C */ addiu  $a0, $zero, 0xE
/* 0460 */ addiu  $a1, $zero, 0x1
/* 0464 */ addiu  $t9, $t9, %lo(menuLevelselectStart)
/* 0468 */ jalr   $t9
/* 046C */ addiu  $a2, $zero, 0x1
/* 0470 */ b      .LB44
/* 0474 */ lw     $gp, 0x28($sp)
.L478:
/* 0478 */ lw     $t9, GOT_text($gp)
/* 047C */ addiu  $a0, $zero, 0x13
/* 0480 */ or     $a1, $zero, $zero
/* 0484 */ addiu  $t9, $t9, %lo(menuLevelselectStart)
/* 0488 */ jalr   $t9
/* 048C */ or     $a2, $zero, $zero
/* 0490 */ b      .LB44
/* 0494 */ lw     $gp, 0x28($sp)
.L498:
/* 0498 */ lw     $t9, GOT_text($gp)
/* 049C */ addiu  $a0, $zero, 0x1A
/* 04A0 */ or     $a1, $zero, $zero
/* 04A4 */ addiu  $t9, $t9, %lo(menuLevelselectStart)
/* 04A8 */ jalr   $t9
/* 04AC */ or     $a2, $zero, $zero
/* 04B0 */ b      .LB44
/* 04B4 */ lw     $gp, 0x28($sp)
.L4B8:
/* 04B8 */ lw     $at, GOT_data($gp)
/* 04BC */ addiu  $t2, $zero, 0x1
/* 04C0 */ b      .LB28
/* 04C4 */ sw     $t2, %lo(data_D48)($at)
.L4C8:
/* 04C8 */ lw     $at, GOT_data($gp)
/* 04CC */ addiu  $t3, $zero, 0x1
/* 04D0 */ b      .LB28
/* 04D4 */ sw     $t3, %lo(data_D48)($at)
.L4D8:
/* 04D8 */ lw     $t9, GOT_text($gp)
/* 04DC */ addiu  $a0, $zero, 0xC
/* 04E0 */ or     $a1, $zero, $zero
/* 04E4 */ addiu  $t9, $t9, %lo(menuLevelselectStart)
/* 04E8 */ jalr   $t9
/* 04EC */ addiu  $a2, $zero, 0x1
/* 04F0 */ b      .LB44
/* 04F4 */ lw     $gp, 0x28($sp)
.L4F8:
/* 04F8 */ lw     $at, GOT_data($gp)
/* 04FC */ addiu  $t4, $zero, 0x1
/* 0500 */ b      .LB28
/* 0504 */ sw     $t4, %lo(data_D48)($at)
.L508:
/* 0508 */ lw     $at, GOT_data($gp)
/* 050C */ addiu  $t5, $zero, 0x1
/* 0510 */ b      .LB28
/* 0514 */ sw     $t5, %lo(data_D48)($at)
.L518:
/* 0518 */ lw     $t9, GOT_text($gp)
/* 051C */ addiu  $a0, $zero, 0xA
/* 0520 */ or     $a1, $zero, $zero
/* 0524 */ addiu  $t9, $t9, %lo(menuLevelselectStart)
/* 0528 */ jalr   $t9
/* 052C */ or     $a2, $zero, $zero
/* 0530 */ b      .LB44
/* 0534 */ lw     $gp, 0x28($sp)
.L538:
/* 0538 */ lw     $t9, GOT_text($gp)
/* 053C */ addiu  $a0, $zero, 0x24
/* 0540 */ addiu  $a1, $zero, 0x1
/* 0544 */ addiu  $t9, $t9, %lo(menuLevelselectStart)
/* 0548 */ jalr   $t9
/* 054C */ or     $a2, $zero, $zero
/* 0550 */ b      .LB44
/* 0554 */ lw     $gp, 0x28($sp)
.L558:
/* 0558 */ lw     $t9, GOT_text($gp)
/* 055C */ addiu  $a0, $zero, 0x25
/* 0560 */ or     $a1, $zero, $zero
/* 0564 */ addiu  $t9, $t9, %lo(menuLevelselectStart)
/* 0568 */ jalr   $t9
/* 056C */ addiu  $a2, $zero, 0x1
/* 0570 */ b      .LB44
/* 0574 */ lw     $gp, 0x28($sp)
.L578:
/* 0578 */ lw     $t9, GOT_text($gp)
/* 057C */ addiu  $a0, $zero, 0x23
/* 0580 */ or     $a1, $zero, $zero
/* 0584 */ addiu  $t9, $t9, %lo(menuLevelselectStart)
/* 0588 */ jalr   $t9
/* 058C */ or     $a2, $zero, $zero
/* 0590 */ b      .LB44
/* 0594 */ lw     $gp, 0x28($sp)
.L598:
/* 0598 */ lw     $t9, GOT_text($gp)
/* 059C */ addiu  $a0, $zero, 0x6
/* 05A0 */ or     $a1, $zero, $zero
/* 05A4 */ addiu  $t9, $t9, %lo(menuLevelselectStart)
/* 05A8 */ jalr   $t9
/* 05AC */ addiu  $a2, $zero, 0x1
/* 05B0 */ b      .LB44
/* 05B4 */ lw     $gp, 0x28($sp)
.L5B8:
/* 05B8 */ lw     $t9, GOT_text($gp)
/* 05BC */ addiu  $a0, $zero, 0x12
/* 05C0 */ or     $a1, $zero, $zero
/* 05C4 */ addiu  $t9, $t9, %lo(menuLevelselectStart)
/* 05C8 */ jalr   $t9
/* 05CC */ addiu  $a2, $zero, 0x1
/* 05D0 */ b      .LB44
/* 05D4 */ lw     $gp, 0x28($sp)
.L5D8:
/* 05D8 */ lw     $t9, GOT_text($gp)
/* 05DC */ addiu  $a0, $zero, 0x1D
/* 05E0 */ or     $a1, $zero, $zero
/* 05E4 */ addiu  $t9, $t9, %lo(menuLevelselectStart)
/* 05E8 */ jalr   $t9
/* 05EC */ addiu  $a2, $zero, 0x1
/* 05F0 */ b      .LB44
/* 05F4 */ lw     $gp, 0x28($sp)
.L5F8:
/* 05F8 */ lw     $t9, GOT_text($gp)
/* 05FC */ addiu  $a0, $zero, 0x9
/* 0600 */ or     $a1, $zero, $zero
/* 0604 */ addiu  $t9, $t9, %lo(menuLevelselectStart)
/* 0608 */ jalr   $t9
/* 060C */ addiu  $a2, $zero, 0x1
/* 0610 */ b      .LB44
/* 0614 */ lw     $gp, 0x28($sp)
.L618:
/* 0618 */ lw     $t9, GOT_text($gp)
/* 061C */ addiu  $a0, $zero, 0x1F
/* 0620 */ or     $a1, $zero, $zero
/* 0624 */ addiu  $t9, $t9, %lo(menuLevelselectStart)
/* 0628 */ jalr   $t9
/* 062C */ addiu  $a2, $zero, 0x1
/* 0630 */ b      .LB44
/* 0634 */ lw     $gp, 0x28($sp)
.L638:
/* 0638 */ lw     $t9, GOT_text($gp)
/* 063C */ addiu  $a0, $zero, 0x27
/* 0640 */ or     $a1, $zero, $zero
/* 0644 */ addiu  $t9, $t9, %lo(menuLevelselectStart)
/* 0648 */ jalr   $t9
/* 064C */ or     $a2, $zero, $zero
/* 0650 */ b      .LB44
/* 0654 */ lw     $gp, 0x28($sp)
.L658:
/* 0658 */ lw     $t9, GOT_text($gp)
/* 065C */ addiu  $a0, $zero, 0x20
/* 0660 */ or     $a1, $zero, $zero
/* 0664 */ addiu  $t9, $t9, %lo(menuLevelselectStart)
/* 0668 */ jalr   $t9
/* 066C */ addiu  $a2, $zero, 0x1
/* 0670 */ b      .LB44
/* 0674 */ lw     $gp, 0x28($sp)
.L678:
/* 0678 */ lw     $t9, GOT_text($gp)
/* 067C */ addiu  $a0, $zero, 0x29
/* 0680 */ or     $a1, $zero, $zero
/* 0684 */ addiu  $t9, $t9, %lo(menuLevelselectStart)
/* 0688 */ jalr   $t9
/* 068C */ addiu  $a2, $zero, 0x1
/* 0690 */ b      .LB44
/* 0694 */ lw     $gp, 0x28($sp)
.L698:
/* 0698 */ lw     $t9, GOT_text($gp)
/* 069C */ addiu  $a0, $zero, 0x22
/* 06A0 */ or     $a1, $zero, $zero
/* 06A4 */ addiu  $t9, $t9, %lo(menuLevelselectStart)
/* 06A8 */ jalr   $t9
/* 06AC */ addiu  $a2, $zero, 0x1
/* 06B0 */ b      .LB44
/* 06B4 */ lw     $gp, 0x28($sp)
.L6B8:
/* 06B8 */ lw     $t9, GOT_text($gp)
/* 06BC */ addiu  $a0, $zero, 0x28
/* 06C0 */ or     $a1, $zero, $zero
/* 06C4 */ addiu  $t9, $t9, %lo(menuLevelselectStart)
/* 06C8 */ jalr   $t9
/* 06CC */ or     $a2, $zero, $zero
/* 06D0 */ b      .LB44
/* 06D4 */ lw     $gp, 0x28($sp)
.L6D8:
/* 06D8 */ lw     $t9, GOT_text($gp)
/* 06DC */ addiu  $a0, $zero, 0x21
/* 06E0 */ or     $a1, $zero, $zero
/* 06E4 */ addiu  $t9, $t9, %lo(menuLevelselectStart)
/* 06E8 */ jalr   $t9
/* 06EC */ or     $a2, $zero, $zero
/* 06F0 */ b      .LB44
/* 06F4 */ lw     $gp, 0x28($sp)
.L6F8:
/* 06F8 */ lw     $t9, GOT_text($gp)
/* 06FC */ addiu  $a0, $zero, 0x2A
/* 0700 */ or     $a1, $zero, $zero
/* 0704 */ addiu  $t9, $t9, %lo(menuLevelselectStart)
/* 0708 */ jalr   $t9
/* 070C */ or     $a2, $zero, $zero
/* 0710 */ b      .LB44
/* 0714 */ lw     $gp, 0x28($sp)
.L718:
/* 0718 */ lw     $t9, GOT_text($gp)
/* 071C */ addiu  $a0, $zero, 0x1C
/* 0720 */ or     $a1, $zero, $zero
/* 0724 */ addiu  $t9, $t9, %lo(menuLevelselectStart)
/* 0728 */ jalr   $t9
/* 072C */ addiu  $a2, $zero, 0x1
/* 0730 */ b      .LB44
/* 0734 */ lw     $gp, 0x28($sp)
.L738:
/* 0738 */ lw     $at, GOT_data($gp)
/* 073C */ addiu  $t6, $zero, 0x1
/* 0740 */ b      .LB28
/* 0744 */ sw     $t6, %lo(data_D48)($at)
.L748:
/* 0748 */ lw     $at, GOT_data($gp)
/* 074C */ addiu  $t7, $zero, 0x1
/* 0750 */ b      .LB28
/* 0754 */ sw     $t7, %lo(data_D48)($at)
.L758:
/* 0758 */ lw     $t9, GOT_text($gp)
/* 075C */ addiu  $a0, $zero, 0x2B
/* 0760 */ or     $a1, $zero, $zero
/* 0764 */ addiu  $t9, $t9, %lo(menuLevelselectStart)
/* 0768 */ jalr   $t9
/* 076C */ addiu  $a2, $zero, 0x1
/* 0770 */ b      .LB44
/* 0774 */ lw     $gp, 0x28($sp)
.L778:
/* 0778 */ lw     $at, GOT_data($gp)
/* 077C */ addiu  $t8, $zero, 0x1
/* 0780 */ b      .LB28
/* 0784 */ sw     $t8, %lo(data_D48)($at)
.L788:
/* 0788 */ lw     $t9, GOT_text($gp)
/* 078C */ addiu  $a0, $zero, 0x2C
/* 0790 */ or     $a1, $zero, $zero
/* 0794 */ addiu  $t9, $t9, %lo(menuLevelselectStart)
/* 0798 */ jalr   $t9
/* 079C */ or     $a2, $zero, $zero
/* 07A0 */ b      .LB28
/* 07A4 */ lw     $gp, 0x28($sp)
.L7A8:
/* 07A8 */ lw     $t9, GOT_text($gp)
/* 07AC */ addiu  $a0, $zero, 0x17
/* 07B0 */ or     $a1, $zero, $zero
/* 07B4 */ addiu  $t9, $t9, %lo(menuLevelselectStart)
/* 07B8 */ jalr   $t9
/* 07BC */ or     $a2, $zero, $zero
/* 07C0 */ b      .LB44
/* 07C4 */ lw     $gp, 0x28($sp)
.L7C8:
/* 07C8 */ lw     $t9, GOT_text($gp)
/* 07CC */ addiu  $a0, $zero, 0x15
/* 07D0 */ or     $a1, $zero, $zero
/* 07D4 */ addiu  $t9, $t9, %lo(menuLevelselectStart)
/* 07D8 */ jalr   $t9
/* 07DC */ addiu  $a2, $zero, 0x1
/* 07E0 */ b      .LB44
/* 07E4 */ lw     $gp, 0x28($sp)
.L7E8:
/* 07E8 */ lw     $t9, GOT_text($gp)
/* 07EC */ addiu  $a0, $zero, 0x4
/* 07F0 */ or     $a1, $zero, $zero
/* 07F4 */ addiu  $t9, $t9, %lo(menuLevelselectStart)
/* 07F8 */ jalr   $t9
/* 07FC */ addiu  $a2, $zero, 0x1
/* 0800 */ b      .LB44
/* 0804 */ lw     $gp, 0x28($sp)
.L808:
/* 0808 */ lw     $t0, GOT_gDLL_amseq2($gp)
/* 080C */ sw     $zero, 0x10($sp)
/* 0810 */ or     $a0, $zero, $zero
/* 0814 */ lw     $t0, 0x0($t0)
/* 0818 */ addiu  $a1, $zero, 0x23
/* 081C */ or     $a2, $zero, $zero
/* 0820 */ lw     $t1, 0x0($t0)
/* 0824 */ or     $a3, $zero, $zero
/* 0828 */ lw     $t9, 0x4($t1)  # gDLL_amseq2[0]
/* 082C */ jalr   $t9
/* 0830 */ nop
/* 0834 */ lw     $gp, 0x28($sp)
/* 0838 */ addiu  $a0, $zero, 0x8
/* 083C */ addiu  $a1, $zero, 0x1
/* 0840 */ lw     $t2, GOT_gDLL_gameplay($gp)
/* 0844 */ lw     $t2, 0x0($t2)
/* 0848 */ lw     $t3, 0x0($t2)
/* 084C */ lw     $t9, 0xC($t3)  # gDLL_gameplay[2]
/* 0850 */ jalr   $t9
/* 0854 */ nop
/* 0858 */ b      .LB44
/* 085C */ lw     $gp, 0x28($sp)
.L860:
/* 0860 */ lw     $t9, GOT_text($gp)
/* 0864 */ addiu  $a0, $zero, 0x24
/* 0868 */ addiu  $a1, $zero, 0x5
/* 086C */ addiu  $t9, $t9, %lo(menuLevelselectStart)
/* 0870 */ jalr   $t9
/* 0874 */ addiu  $a2, $zero, 0x1
/* 0878 */ b      .LB44
/* 087C */ lw     $gp, 0x28($sp)
.L880:
/* 0880 */ lw     $t4, GOT_gDLL_amseq2($gp)
/* 0884 */ sw     $zero, 0x10($sp)
/* 0888 */ or     $a0, $zero, $zero
/* 088C */ lw     $t4, 0x0($t4)
/* 0890 */ addiu  $a1, $zero, 0x23
/* 0894 */ or     $a2, $zero, $zero
/* 0898 */ lw     $t5, 0x0($t4)
/* 089C */ or     $a3, $zero, $zero
/* 08A0 */ lw     $t9, 0x4($t5)  # gDLL_amseq2[0]
/* 08A4 */ jalr   $t9
/* 08A8 */ nop
/* 08AC */ lw     $gp, 0x28($sp)
/* 08B0 */ addiu  $a0, $zero, 0xA
/* 08B4 */ addiu  $a1, $zero, 0x1
/* 08B8 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 08BC */ lw     $t6, 0x0($t6)
/* 08C0 */ lw     $t7, 0x0($t6)
/* 08C4 */ lw     $t9, 0xC($t7)  # gDLL_gameplay[2]
/* 08C8 */ jalr   $t9
/* 08CC */ nop
/* 08D0 */ b      .LB44
/* 08D4 */ lw     $gp, 0x28($sp)
.L8D8:
/* 08D8 */ lw     $t8, GOT_gDLL_amseq2($gp)
/* 08DC */ sw     $zero, 0x10($sp)
/* 08E0 */ or     $a0, $zero, $zero
/* 08E4 */ lw     $t8, 0x0($t8)
/* 08E8 */ addiu  $a1, $zero, 0x23
/* 08EC */ or     $a2, $zero, $zero
/* 08F0 */ lw     $t0, 0x0($t8)
/* 08F4 */ or     $a3, $zero, $zero
/* 08F8 */ lw     $t9, 0x4($t0)  # gDLL_amseq2[0]
/* 08FC */ jalr   $t9
/* 0900 */ nop
/* 0904 */ lw     $gp, 0x28($sp)
/* 0908 */ addiu  $a0, $zero, 0xB
/* 090C */ addiu  $a1, $zero, 0x1
/* 0910 */ lw     $t1, GOT_gDLL_gameplay($gp)
/* 0914 */ lw     $t1, 0x0($t1)
/* 0918 */ lw     $t2, 0x0($t1)
/* 091C */ lw     $t9, 0xC($t2)  # gDLL_gameplay[2]
/* 0920 */ jalr   $t9
/* 0924 */ nop
/* 0928 */ b      .LB44
/* 092C */ lw     $gp, 0x28($sp)
.L930:
/* 0930 */ lw     $t3, GOT_gDLL_amseq2($gp)
/* 0934 */ sw     $zero, 0x10($sp)
/* 0938 */ or     $a0, $zero, $zero
/* 093C */ lw     $t3, 0x0($t3)
/* 0940 */ addiu  $a1, $zero, 0x23
/* 0944 */ or     $a2, $zero, $zero
/* 0948 */ lw     $t4, 0x0($t3)
/* 094C */ or     $a3, $zero, $zero
/* 0950 */ lw     $t9, 0x4($t4)  # gDLL_amseq2[0]
/* 0954 */ jalr   $t9
/* 0958 */ nop
/* 095C */ lw     $gp, 0x28($sp)
/* 0960 */ addiu  $a0, $zero, 0xC
/* 0964 */ addiu  $a1, $zero, 0x1
/* 0968 */ lw     $t5, GOT_gDLL_gameplay($gp)
/* 096C */ lw     $t5, 0x0($t5)
/* 0970 */ lw     $t6, 0x0($t5)
/* 0974 */ lw     $t9, 0xC($t6)  # gDLL_gameplay[2]
/* 0978 */ jalr   $t9
/* 097C */ nop
/* 0980 */ b      .LB44
/* 0984 */ lw     $gp, 0x28($sp)
.L988:
/* 0988 */ lw     $t7, GOT_gDLL_amseq2($gp)
/* 098C */ sw     $zero, 0x10($sp)
/* 0990 */ or     $a0, $zero, $zero
/* 0994 */ lw     $t7, 0x0($t7)
/* 0998 */ addiu  $a1, $zero, 0x23
/* 099C */ or     $a2, $zero, $zero
/* 09A0 */ lw     $t8, 0x0($t7)
/* 09A4 */ or     $a3, $zero, $zero
/* 09A8 */ lw     $t9, 0x4($t8)  # gDLL_amseq2[0]
/* 09AC */ jalr   $t9
/* 09B0 */ nop
/* 09B4 */ lw     $gp, 0x28($sp)
/* 09B8 */ addiu  $a0, $zero, 0xD
/* 09BC */ addiu  $a1, $zero, 0x1
/* 09C0 */ lw     $t0, GOT_gDLL_gameplay($gp)
/* 09C4 */ lw     $t0, 0x0($t0)
/* 09C8 */ lw     $t1, 0x0($t0)
/* 09CC */ lw     $t9, 0xC($t1)  # gDLL_gameplay[2]
/* 09D0 */ jalr   $t9
/* 09D4 */ nop
/* 09D8 */ b      .LB44
/* 09DC */ lw     $gp, 0x28($sp)
.L9E0:
/* 09E0 */ lw     $t2, GOT_gDLL_amseq2($gp)
/* 09E4 */ sw     $zero, 0x10($sp)
/* 09E8 */ or     $a0, $zero, $zero
/* 09EC */ lw     $t2, 0x0($t2)
/* 09F0 */ addiu  $a1, $zero, 0x23
/* 09F4 */ or     $a2, $zero, $zero
/* 09F8 */ lw     $t3, 0x0($t2)
/* 09FC */ or     $a3, $zero, $zero
/* 0A00 */ lw     $t9, 0x4($t3)  # gDLL_amseq2[0]
/* 0A04 */ jalr   $t9
/* 0A08 */ nop
/* 0A0C */ lw     $gp, 0x28($sp)
/* 0A10 */ addiu  $a0, $zero, 0xE
/* 0A14 */ addiu  $a1, $zero, 0x1
/* 0A18 */ lw     $t4, GOT_gDLL_gameplay($gp)
/* 0A1C */ lw     $t4, 0x0($t4)
/* 0A20 */ lw     $t5, 0x0($t4)
/* 0A24 */ lw     $t9, 0xC($t5)  # gDLL_gameplay[2]
/* 0A28 */ jalr   $t9
/* 0A2C */ nop
/* 0A30 */ b      .LB44
/* 0A34 */ lw     $gp, 0x28($sp)
.LA38:
/* 0A38 */ lw     $t6, GOT_gDLL_amseq2($gp)
/* 0A3C */ sw     $zero, 0x10($sp)
/* 0A40 */ or     $a0, $zero, $zero
/* 0A44 */ lw     $t6, 0x0($t6)
/* 0A48 */ addiu  $a1, $zero, 0x23
/* 0A4C */ or     $a2, $zero, $zero
/* 0A50 */ lw     $t7, 0x0($t6)
/* 0A54 */ or     $a3, $zero, $zero
/* 0A58 */ lw     $t9, 0x4($t7)  # gDLL_amseq2[0]
/* 0A5C */ jalr   $t9
/* 0A60 */ nop
/* 0A64 */ lw     $gp, 0x28($sp)
/* 0A68 */ addiu  $a0, $zero, 0xF
/* 0A6C */ addiu  $a1, $zero, 0x1
/* 0A70 */ lw     $t8, GOT_gDLL_gameplay($gp)
/* 0A74 */ lw     $t8, 0x0($t8)
/* 0A78 */ lw     $t0, 0x0($t8)
/* 0A7C */ lw     $t9, 0xC($t0)  # gDLL_gameplay[2]
/* 0A80 */ jalr   $t9
/* 0A84 */ nop
/* 0A88 */ b      .LB44
/* 0A8C */ lw     $gp, 0x28($sp)
.LA90:
/* 0A90 */ lw     $at, GOT_data($gp)
/* 0A94 */ addiu  $t1, $zero, 0x1
/* 0A98 */ b      .LB28
/* 0A9C */ sw     $t1, %lo(data_D48)($at)
.LAA0:
/* 0AA0 */ lw     $t2, GOT_dllMissingImport_321($gp)
/* 0AA4 */ lw     $at, GOT_bss($gp)
/* 0AA8 */ addiu  $a0, $zero, 0xB4
/* 0AAC */ lw     $t2, 0x0($t2)
/* 0AB0 */ sw     $zero, %lo(bss_0)($at)
/* 0AB4 */ lw     $t3, 0x0($t2)
/* 0AB8 */ lw     $t9, 0x4($t3)  # dllMissingImport[0]
/* 0ABC */ jalr   $t9
/* 0AC0 */ nop
/* 0AC4 */ lw     $gp, 0x28($sp)
/* 0AC8 */ or     $a0, $zero, $zero
/* 0ACC */ addiu  $a2, $zero, 0xC
/* 0AD0 */ lw     $t4, GOT_dllMissingImport_321($gp)
/* 0AD4 */ lw     $a1, GOT_ro($gp)
/* 0AD8 */ or     $a3, $zero, $zero
/* 0ADC */ lw     $t4, 0x0($t4)
/* 0AE0 */ addiu  $a1, $a1, %lo(ro_0)
/* 0AE4 */ lw     $t5, 0x0($t4)
/* 0AE8 */ lw     $t9, 0xC($t5)  # dllMissingImport[2]
/* 0AEC */ jalr   $t9
/* 0AF0 */ nop
/* 0AF4 */ lw     $gp, 0x28($sp)
/* 0AF8 */ lw     $t6, GOT_dllMissingImport_321($gp)
/* 0AFC */ lw     $a0, GOT_bss($gp)
/* 0B00 */ lw     $t6, 0x0($t6)
/* 0B04 */ addiu  $a0, $a0, %lo(bss_0)
/* 0B08 */ lw     $t7, 0x0($t6)
/* 0B0C */ lw     $t9, 0x18($t7)  # dllMissingImport[5]
/* 0B10 */ jalr   $t9
/* 0B14 */ nop
/* 0B18 */ bltz   $v0, .LB28
/* 0B1C */ lw     $gp, 0x28($sp)
/* 0B20 */ lw     $at, GOT_data($gp)
/* 0B24 */ sw     $zero, %lo(data_D48)($at)
.LB28:
/* 0B28 */ lw     $t9, GOT_fontDrawWindow($gp)
/* 0B2C */ lw     $a0, 0x30($sp)
/* 0B30 */ or     $a1, $zero, $zero
/* 0B34 */ or     $a2, $zero, $zero
/* 0B38 */ jalr   $t9
/* 0B3C */ addiu  $a3, $zero, 0x1
/* 0B40 */ lw     $gp, 0x28($sp)
.LB44:
/* 0B44 */ lw     $ra, 0x2C($sp)
/* 0B48 */ lw     $s0, 0x20($sp)
/* 0B4C */ lw     $s1, 0x24($sp)
/* 0B50 */ jr     $ra
/* 0B54 */ addiu  $sp, $sp, 0x30

# Makes a new game and starts at a place.
glabel menuLevelselectStart
/* 0B58 */ lui    $gp, 0x0
/* 0B5C */ ori    $gp, $gp, 0x0
/* 0B60 */ nop
/* 0B64 */ addiu  $sp, $sp, -0x28
/* 0B68 */ sw     $ra, 0x24($sp)
/* 0B6C */ sw     $gp, 0x20($sp)
/* 0B70 */ sw     $a0, 0x28($sp)
/* 0B74 */ sw     $a1, 0x2C($sp)
/* 0B78 */ sw     $a2, 0x30($sp)
/* 0B7C */ lw     $t6, GOT_gDLL_amseq2($gp)
/* 0B80 */ sw     $zero, 0x10($sp)
/* 0B84 */ or     $a0, $zero, $zero
/* 0B88 */ lw     $t6, 0x0($t6)
/* 0B8C */ addiu  $a1, $zero, 0x23
/* 0B90 */ or     $a2, $zero, $zero
/* 0B94 */ lw     $t7, 0x0($t6)
/* 0B98 */ or     $a3, $zero, $zero
/* 0B9C */ lw     $t9, 0x4($t7)  # gDLL_amseq2[0]
/* 0BA0 */ jalr   $t9
/* 0BA4 */ nop
/* 0BA8 */ lw     $gp, 0x20($sp)
/* 0BAC */ or     $a0, $zero, $zero
/* 0BB0 */ or     $a1, $zero, $zero
/* 0BB4 */ lw     $t8, GOT_gDLL_gameplay($gp)
/* 0BB8 */ lw     $t8, 0x0($t8)
/* 0BBC */ lw     $t0, 0x0($t8)
/* 0BC0 */ lw     $t9, 0x8($t0)  # gDLL_gameplay[1]
/* 0BC4 */ jalr   $t9
/* 0BC8 */ nop
/* 0BCC */ lw     $gp, 0x20($sp)
/* 0BD0 */ lw     $a0, 0x28($sp)
/* 0BD4 */ lw     $a1, 0x2C($sp)
/* 0BD8 */ lw     $t9, GOT_mainStartMap($gp)
/* 0BDC */ lw     $a2, 0x30($sp)
/* 0BE0 */ addiu  $a3, $zero, 0x1
/* 0BE4 */ jalr   $t9
/* 0BE8 */ nop
/* 0BEC */ lw     $gp, 0x20($sp)
/* 0BF0 */ lw     $ra, 0x24($sp)
/* 0BF4 */ addiu  $sp, $sp, 0x28
/* 0BF8 */ jr     $ra
/* 0BFC */ nop

dll_rodata
ro_0:
    .asciz "LEVEL NOT AVAILABLE"
    .balign 4
jtbl_14:
    .gpword .L368
    .gpword .L3C0
    .gpword .L418
    .gpword .L438
    .gpword .L458
    .gpword .LB28
    .gpword .L478
    .gpword .L498
    .gpword .L4B8
    .gpword .L4C8
    .gpword .L4D8
    .gpword .L4F8
    .gpword .L508
    .gpword .LB28
    .gpword .L518
    .gpword .L538
    .gpword .L558
    .gpword .L578
    .gpword .L598
    .gpword .L5B8
    .gpword .L5D8
    .gpword .L5F8
    .gpword .LB28
    .gpword .L618
    .gpword .L638
    .gpword .L658
    .gpword .L678
    .gpword .L698
    .gpword .L6B8
    .gpword .L6D8
    .gpword .L6F8
    .gpword .LB28
    .gpword .LB28
    .gpword .L718
    .gpword .L738
    .gpword .L748
    .gpword .L758
    .gpword .L778
    .gpword .L788
    .gpword .L7A8
    .gpword .LB28
    .gpword .L7C8
    .gpword .L7E8
    .gpword .LB28
    .gpword .L808
    .gpword .L860
    .gpword .LB28
    .gpword .L880
    .gpword .L8D8
    .gpword .L930
    .gpword .L988
    .gpword .L9E0
    .gpword .LA38
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .asciz "NEW GAME"
    .balign 4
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
    .asciz "LOAD GAME"
    .balign 4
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
    .asciz "SWAPSTONE HOLLOW"
    .balign 4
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
    .asciz "SWAPSTONE CIRCLE"
    .balign 4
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
    .asciz "DARKICE MINES"
    .balign 4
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
    .asciz "DARKICE MINES TWO"
    .balign 4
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
    .asciz "WALLED CITY"
    .balign 4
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
    .asciz "DRAGON ROCK"
    .balign 4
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
    .asciz "CLOUDRUNNER FORTRESS"
    .balign 4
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
    .asciz "KRAZOA PALACE"
    .balign 4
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
    .asciz "BLACKWATER CANYON"
    .balign 4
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
    .asciz "NORTHERN WASTES"
    .balign 4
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
    .asciz "EARTHWALKER TEMPLE"
    .balign 4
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
    .asciz "WILLOW GROVE"
    .balign 4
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
    .asciz "DIAMOND BAY"
    .balign 4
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
    .asciz "DISCOVERY FALLS"
    .balign 4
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
    .asciz "MOON MOUNTAIN PASS"
    .balign 4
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
    .asciz "CAPE CLAW"
    .balign 4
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
    .asciz "GOLDEN PLAINS"
    .balign 4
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
    .asciz "TEST OF COMBAT"
    .balign 4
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
    .asciz "TEST OF STRENGTH"
    .balign 4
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
    .asciz "TEST OF FEAR"
    .balign 4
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
    .asciz "TEST OF CHARACTER"
    .balign 4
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
    .asciz "TEST OF KNOWLEDGE"
    .balign 4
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
    .asciz "TEST OF SACRIFICE"
    .balign 4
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
    .asciz "TEST OF SKILL"
    .balign 4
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
    .asciz "TEST OF MAGIC"
    .balign 4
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
    .asciz "DARKICE BOSS"
    .balign 4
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
    .asciz "GENERAL SCALES BOSS"
    .balign 4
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
    .asciz "BLACKWATER BOSS"
    .balign 4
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
    .asciz "CLOUDRUNNER RACE"
    .balign 4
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
    .asciz "KAMERIA DRAGON BOSS"
    .balign 4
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
    .asciz "DRAKOR FINAL BOSS"
    .balign 4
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
    .asciz "ICE MOUNTAIN"
    .balign 4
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
    .asciz "DESERT FORCE POINT"
    .balign 4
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
    .asciz "VOLCANO FORCE POINT"
    .balign 4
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
data_B00:
    .asciz "EARTHWALKER ACT TWO"
    .balign 4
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
    .asciz "ENERGY DEMO"
    .balign 4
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
    .asciz "WARLOCK ACT ONE"
    .balign 4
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
    .asciz "WARLOCK ACT TWO"
    .balign 4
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
    .asciz "WARLOCK ACT THREE"
    .balign 4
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
    .asciz "WARLOCK ACT FOUR"
    .balign 4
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
    .asciz "WARLOCK ACT FIVE"
    .balign 4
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
    .asciz "WARLOCK ACT SIX"
    .balign 4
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
data_D40:
    .word 0x00000000
data_D44:
    .word 0x00000000
data_D48:
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x10
