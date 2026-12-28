# DLL 414 (id 0x80CD): IMSpaceThruster (objects: IMSpaceThruster)
# text 0x6F0, rodata 0x30, data 0x20, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   IMSpaceThruster_ctor
dll_dtor   IMSpaceThruster_dtor
dll_export IMSpaceThruster_setup  # 0
dll_export IMSpaceThruster_control  # 1
dll_export IMSpaceThruster_update  # 2
dll_export IMSpaceThruster_print  # 3
dll_export IMSpaceThruster_free  # 4
dll_export IMSpaceThruster_getModelFlags  # 5
dll_export IMSpaceThruster_getStateSize  # 6
dll_header_end

dll_got
got_import modelSetMorph, 0x10
got_import modelSetMorphAmount, 0x14
got_import mmAlloc, 0x18
got_import queueReadFilePart, 0x1C
got_import gDLL_newlfx, 0x20
got_import D_8008C950, 0x24
got_import objFindTexture, 0x28
got_import objDrawModel, 0x2C
got_import mmFree, 0x30
dll_gp_relocs
    .word IMSpaceThruster_setup
    .word IMSpaceThruster_control
    .word IMSpaceThruster_print
    .word IMSpaceThruster_free
dll_data_relocs
dll_got_end

dll_text

glabel IMSpaceThruster_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel IMSpaceThruster_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel IMSpaceThruster_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x40
/* 0028 */ sw     $s0, 0x20($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $s1, 0x24($sp)
/* 003C */ sw     $a2, 0x48($sp)
/* 0040 */ lb     $t6, 0x18($a1)
/* 0044 */ lw     $s1, 0xB8($s0)
/* 0048 */ sll    $t7, $t6, 8
/* 004C */ sh     $t7, 0x0($s0)
/* 0050 */ lh     $t8, 0x1A($a1)
/* 0054 */ sh     $t8, 0x2($s0)
/* 0058 */ lh     $t9, 0x1C($a1)
/* 005C */ sb     $t9, 0xAD($s0)
/* 0060 */ lb     $t0, 0x19($a1)
/* 0064 */ andi   $t1, $t0, 0xFF
/* 0068 */ sltiu  $at, $t1, 0x7
/* 006C */ beqz   $at, .LCC
/* 0070 */ sb     $t0, 0x0($s1)
/* 0074 */ lw     $at, GOT_ro($gp)
/* 0078 */ sll    $t1, $t1, 2
/* 007C */ addu   $at, $at, $t1
/* 0080 */ lw     $t1, %lo(jtbl_0)($at)
/* 0084 */ addu   $t1, $t1, $gp
/* 0088 */ jr     $t1
/* 008C */ nop
.L90:
/* 0090 */ lw     $at, GOT_ro($gp)
/* 0094 */ lwc1   $f4, %lo(ro_1C)($at)
/* 0098 */ b      .LCC
/* 009C */ swc1   $f4, 0x8($s0)
.LA0:
/* 00A0 */ lw     $at, GOT_ro($gp)
/* 00A4 */ lwc1   $f6, %lo(ro_20)($at)
/* 00A8 */ b      .LCC
/* 00AC */ swc1   $f6, 0x8($s0)
.LB0:
/* 00B0 */ lw     $at, GOT_ro($gp)
/* 00B4 */ lwc1   $f8, %lo(ro_24)($at)
/* 00B8 */ b      .LCC
/* 00BC */ swc1   $f8, 0x8($s0)
.LC0:
/* 00C0 */ lw     $at, GOT_ro($gp)
/* 00C4 */ lwc1   $f10, %lo(ro_28)($at)
/* 00C8 */ swc1   $f10, 0x8($s0)
.LCC:
/* 00CC */ lb     $t3, 0xAD($s0)
/* 00D0 */ lw     $t2, 0x7C($s0)
/* 00D4 */ lw     $t9, GOT_modelSetMorph($gp)
/* 00D8 */ sll    $t4, $t3, 2
/* 00DC */ addu   $t5, $t2, $t4
/* 00E0 */ lw     $a0, 0x0($t5)
/* 00E4 */ sw     $zero, 0x14($sp)
/* 00E8 */ sw     $zero, 0x10($sp)
/* 00EC */ addiu  $a1, $zero, -0x1
/* 00F0 */ or     $a2, $zero, $zero
/* 00F4 */ addiu  $a3, $zero, 0x0
/* 00F8 */ jalr   $t9
/* 00FC */ sw     $a0, 0x38($sp)
/* 0100 */ lw     $gp, 0x28($sp)
/* 0104 */ lw     $a0, 0x38($sp)
/* 0108 */ or     $a1, $zero, $zero
/* 010C */ lw     $t9, GOT_modelSetMorphAmount($gp)
/* 0110 */ lui    $a2, 0x3F80
/* 0114 */ jalr   $t9
/* 0118 */ nop
/* 011C */ lbu    $v0, 0x0($s1)
/* 0120 */ lw     $gp, 0x28($sp)
/* 0124 */ addiu  $a0, $zero, 0x28
/* 0128 */ slti   $at, $v0, 0x5
/* 012C */ beql   $at, $zero, .L1F4
/* 0130 */ sb     $zero, 0x36($s0)
/* 0134 */ lw     $t9, GOT_mmAlloc($gp)
/* 0138 */ sw     $v0, 0x34($sp)
/* 013C */ addiu  $a1, $zero, 0x12
/* 0140 */ jalr   $t9
/* 0144 */ or     $a2, $zero, $zero
/* 0148 */ lw     $gp, 0x28($sp)
/* 014C */ sw     $v0, 0x4($s1)
/* 0150 */ lw     $v1, 0x34($sp)
/* 0154 */ lw     $t7, GOT_data($gp)
/* 0158 */ or     $a0, $v0, $zero
/* 015C */ sll    $t6, $v1, 1
/* 0160 */ addiu  $t7, $t7, %lo(data_0)
/* 0164 */ addu   $t8, $t6, $t7
/* 0168 */ lh     $a2, 0x0($t8)
/* 016C */ sw     $t6, 0x30($sp)
/* 0170 */ or     $v1, $t6, $zero
/* 0174 */ sll    $t9, $a2, 2
/* 0178 */ addu   $t9, $t9, $a2
/* 017C */ sll    $a2, $t9, 3
/* 0180 */ lw     $t9, GOT_queueReadFilePart($gp)
/* 0184 */ addiu  $a1, $zero, 0xC
/* 0188 */ addiu  $a3, $zero, 0x28
/* 018C */ jalr   $t9
/* 0190 */ nop
/* 0194 */ lw     $gp, 0x28($sp)
/* 0198 */ addiu  $a0, $zero, 0x28
/* 019C */ addiu  $a1, $zero, 0x12
/* 01A0 */ lw     $t9, GOT_mmAlloc($gp)
/* 01A4 */ or     $a2, $zero, $zero
/* 01A8 */ jalr   $t9
/* 01AC */ nop
/* 01B0 */ lw     $gp, 0x28($sp)
/* 01B4 */ sw     $v0, 0x8($s1)
/* 01B8 */ lw     $t0, 0x30($sp)
/* 01BC */ lw     $t1, GOT_data($gp)
/* 01C0 */ lw     $t9, GOT_queueReadFilePart($gp)
/* 01C4 */ or     $a0, $v0, $zero
/* 01C8 */ addiu  $t1, $t1, %lo(data_C)
/* 01CC */ addu   $t3, $t0, $t1
/* 01D0 */ lh     $a2, 0x0($t3)
/* 01D4 */ addiu  $a1, $zero, 0xC
/* 01D8 */ addiu  $a3, $zero, 0x28
/* 01DC */ sll    $t2, $a2, 2
/* 01E0 */ addu   $t2, $t2, $a2
/* 01E4 */ jalr   $t9
/* 01E8 */ sll    $a2, $t2, 3
/* 01EC */ lw     $gp, 0x28($sp)
/* 01F0 */ sb     $zero, 0x36($s0)
.L1F4:
/* 01F4 */ lw     $ra, 0x2C($sp)
/* 01F8 */ lw     $s0, 0x20($sp)
/* 01FC */ lw     $s1, 0x24($sp)
/* 0200 */ jr     $ra
/* 0204 */ addiu  $sp, $sp, 0x40

# export 1
glabel IMSpaceThruster_control
/* 0208 */ lui    $gp, 0x0
/* 020C */ ori    $gp, $gp, 0x0
/* 0210 */ nop
/* 0214 */ addiu  $sp, $sp, -0x38
/* 0218 */ sw     $s1, 0x24($sp)
/* 021C */ or     $s1, $a0, $zero
/* 0220 */ sw     $ra, 0x2C($sp)
/* 0224 */ sw     $gp, 0x28($sp)
/* 0228 */ sw     $s0, 0x20($sp)
/* 022C */ lw     $s0, 0x30($s1)
/* 0230 */ lw     $t0, 0xB8($s1)
/* 0234 */ beql   $s0, $zero, .L598
/* 0238 */ lw     $ra, 0x2C($sp)
/* 023C */ lbu    $a1, 0x0($t0)
/* 0240 */ sw     $t0, 0x34($sp)
/* 0244 */ lw     $t6, 0x68($s0)
/* 0248 */ or     $a0, $s0, $zero
/* 024C */ lw     $t7, 0x0($t6)
/* 0250 */ lw     $t9, 0x20($t7)
/* 0254 */ jalr   $t9
/* 0258 */ nop
/* 025C */ lw     $t0, 0x34($sp)
/* 0260 */ sll    $t8, $v0, 16
/* 0264 */ lw     $gp, 0x28($sp)
/* 0268 */ lbu    $v1, 0x1($t0)
/* 026C */ addiu  $a0, $zero, 0x1
/* 0270 */ sra    $t1, $t8, 16
/* 0274 */ beqz   $v1, .L29C
/* 0278 */ nop
/* 027C */ addiu  $a0, $zero, 0x1
/* 0280 */ beq    $v1, $a0, .L368
/* 0284 */ sll    $t5, $v0, 16
/* 0288 */ addiu  $at, $zero, 0x2
/* 028C */ beq    $v1, $at, .L418
/* 0290 */ sll    $t7, $v0, 16
/* 0294 */ b      .L454
/* 0298 */ lbu    $a1, 0x0($t0)
.L29C:
/* 029C */ bne    $t1, $a0, .L340
/* 02A0 */ addiu  $a1, $zero, -0x1
/* 02A4 */ lb     $t3, 0xAD($s1)
/* 02A8 */ lw     $t2, 0x7C($s1)
/* 02AC */ lw     $t9, GOT_modelSetMorph($gp)
/* 02B0 */ sll    $t4, $t3, 2
/* 02B4 */ addu   $t5, $t2, $t4
/* 02B8 */ lw     $a0, 0x0($t5)
/* 02BC */ lui    $a3, 0xBE4C
/* 02C0 */ addiu  $t6, $zero, 0x10
/* 02C4 */ sw     $t6, 0x14($sp)
/* 02C8 */ ori    $a3, $a3, 0xCCCD
/* 02CC */ sw     $t0, 0x34($sp)
/* 02D0 */ sw     $zero, 0x10($sp)
/* 02D4 */ jalr   $t9
/* 02D8 */ or     $a2, $zero, $zero
/* 02DC */ lw     $t0, 0x34($sp)
/* 02E0 */ lw     $gp, 0x28($sp)
/* 02E4 */ addiu  $t7, $zero, 0xFF
/* 02E8 */ sb     $t7, 0x36($s1)
/* 02EC */ lw     $a2, 0x4($t0)
/* 02F0 */ beql   $a2, $zero, .L338
/* 02F4 */ addiu  $t1, $zero, 0x1
/* 02F8 */ lw     $t9, GOT_gDLL_newlfx($gp)
/* 02FC */ lw     $s0, 0x30($s1)
/* 0300 */ sw     $t0, 0x34($sp)
/* 0304 */ lw     $t9, 0x0($t9)
/* 0308 */ sw     $zero, 0x14($sp)
/* 030C */ sw     $zero, 0x10($sp)
/* 0310 */ lw     $t8, 0x0($t9)
/* 0314 */ or     $a3, $zero, $zero
/* 0318 */ or     $a0, $s0, $zero
/* 031C */ lw     $t9, 0x4($t8)  # gDLL_newlfx[0]
/* 0320 */ or     $a1, $s0, $zero
/* 0324 */ jalr   $t9
/* 0328 */ nop
/* 032C */ lw     $gp, 0x28($sp)
/* 0330 */ lw     $t0, 0x34($sp)
/* 0334 */ addiu  $t1, $zero, 0x1
.L338:
/* 0338 */ b      .L450
/* 033C */ sb     $t1, 0x1($t0)
.L340:
/* 0340 */ lw     $t2, GOT_D_8008C950($gp)
/* 0344 */ lbu    $t3, 0x36($s1)
/* 0348 */ lbu    $t2, 0x0($t2)
/* 034C */ sll    $t4, $t2, 3
/* 0350 */ subu   $v0, $t3, $t4
/* 0354 */ bgez   $v0, .L360
/* 0358 */ nop
/* 035C */ or     $v0, $zero, $zero
.L360:
/* 0360 */ b      .L450
/* 0364 */ sb     $v0, 0x36($s1)
.L368:
/* 0368 */ sra    $t6, $t5, 16
/* 036C */ bnez   $t6, .L450
/* 0370 */ addiu  $a1, $zero, -0x1
/* 0374 */ lb     $t8, 0xAD($s1)
/* 0378 */ lw     $t7, 0x7C($s1)
/* 037C */ lui    $a3, 0x3E4C
/* 0380 */ sll    $t9, $t8, 2
/* 0384 */ addu   $t1, $t7, $t9
/* 0388 */ lw     $t9, GOT_modelSetMorph($gp)
/* 038C */ lw     $a0, 0x0($t1)
/* 0390 */ addiu  $t2, $zero, 0x10
/* 0394 */ sw     $t2, 0x14($sp)
/* 0398 */ sw     $t0, 0x34($sp)
/* 039C */ sw     $zero, 0x10($sp)
/* 03A0 */ ori    $a3, $a3, 0xCCCD
/* 03A4 */ jalr   $t9
/* 03A8 */ or     $a2, $zero, $zero
/* 03AC */ lw     $t0, 0x34($sp)
/* 03B0 */ lw     $gp, 0x28($sp)
/* 03B4 */ addiu  $t3, $zero, 0xB4
/* 03B8 */ lw     $a2, 0x8($t0)
/* 03BC */ sh     $t3, 0x2($t0)
/* 03C0 */ beql   $a2, $zero, .L408
/* 03C4 */ addiu  $t6, $zero, 0xA4
/* 03C8 */ lw     $t4, GOT_gDLL_newlfx($gp)
/* 03CC */ lw     $s0, 0x30($s1)
/* 03D0 */ sw     $t0, 0x34($sp)
/* 03D4 */ lw     $t4, 0x0($t4)
/* 03D8 */ sw     $zero, 0x14($sp)
/* 03DC */ sw     $zero, 0x10($sp)
/* 03E0 */ lw     $t5, 0x0($t4)
/* 03E4 */ or     $a3, $zero, $zero
/* 03E8 */ or     $a0, $s0, $zero
/* 03EC */ lw     $t9, 0x4($t5)  # gDLL_newlfx[0]
/* 03F0 */ or     $a1, $s0, $zero
/* 03F4 */ jalr   $t9
/* 03F8 */ nop
/* 03FC */ lw     $gp, 0x28($sp)
/* 0400 */ lw     $t0, 0x34($sp)
/* 0404 */ addiu  $t6, $zero, 0xA4
.L408:
/* 0408 */ sb     $t6, 0x36($s1)
/* 040C */ addiu  $t8, $zero, 0x2
/* 0410 */ b      .L450
/* 0414 */ sb     $t8, 0x1($t0)
.L418:
/* 0418 */ sra    $t1, $t7, 16
/* 041C */ bne    $t1, $a0, .L42C
/* 0420 */ addiu  $t2, $zero, 0x1
/* 0424 */ b      .L450
/* 0428 */ sb     $t2, 0x1($t0)
.L42C:
/* 042C */ lw     $t4, GOT_D_8008C950($gp)
/* 0430 */ lh     $t3, 0x2($t0)
/* 0434 */ lbu    $t4, 0x0($t4)
/* 0438 */ subu   $t5, $t3, $t4
/* 043C */ sh     $t5, 0x2($t0)
/* 0440 */ lh     $t9, 0x2($t0)
/* 0444 */ bgezl  $t9, .L454
/* 0448 */ lbu    $a1, 0x0($t0)
/* 044C */ sb     $zero, 0x1($t0)
.L450:
/* 0450 */ lbu    $a1, 0x0($t0)
.L454:
/* 0454 */ slti   $at, $a1, 0x5
/* 0458 */ beqz   $at, .L4F0
/* 045C */ nop
/* 0460 */ lbu    $t6, 0x36($s1)
/* 0464 */ lui    $at, 0x3F80
/* 0468 */ mtc1   $at, $f2
/* 046C */ mtc1   $t6, $f4
/* 0470 */ lui    $at, 0x4F80
/* 0474 */ bgez   $t6, .L488
/* 0478 */ cvt.s.w $f6, $f4
/* 047C */ mtc1   $at, $f8
/* 0480 */ nop
/* 0484 */ add.s  $f6, $f6, $f8
.L488:
/* 0488 */ lui    $at, 0x437F
/* 048C */ mtc1   $at, $f10
/* 0490 */ nop
/* 0494 */ div.s  $f0, $f6, $f10
/* 0498 */ c.lt.s $f2, $f0
/* 049C */ nop
/* 04A0 */ bc1fl  .L4B4
/* 04A4 */ mtc1   $zero, $f2
/* 04A8 */ b      .L4CC
/* 04AC */ mov.s  $f0, $f2
/* 04B0 */ mtc1   $zero, $f2
.L4B4:
/* 04B4 */ nop
/* 04B8 */ c.lt.s $f0, $f2
/* 04BC */ nop
/* 04C0 */ bc1fl  .L4D0
/* 04C4 */ lw     $s0, 0x30($s1)
/* 04C8 */ mov.s  $f0, $f2
.L4CC:
/* 04CC */ lw     $s0, 0x30($s1)
.L4D0:
/* 04D0 */ mfc1   $a2, $f0
/* 04D4 */ lw     $t8, 0x68($s0)
/* 04D8 */ or     $a0, $s0, $zero
/* 04DC */ lw     $t7, 0x0($t8)
/* 04E0 */ lw     $t9, 0x28($t7)
/* 04E4 */ jalr   $t9
/* 04E8 */ nop
/* 04EC */ lw     $gp, 0x28($sp)
.L4F0:
/* 04F0 */ lw     $t9, GOT_objFindTexture($gp)
/* 04F4 */ or     $a0, $s1, $zero
/* 04F8 */ or     $a1, $zero, $zero
/* 04FC */ jalr   $t9
/* 0500 */ or     $a2, $zero, $zero
/* 0504 */ lh     $s0, 0xA($v0)
/* 0508 */ lw     $gp, 0x28($sp)
/* 050C */ or     $v1, $v0, $zero
/* 0510 */ negu   $t2, $s0
/* 0514 */ addiu  $s0, $t2, 0x100
/* 0518 */ sll    $t3, $s0, 16
/* 051C */ sra    $t4, $t3, 16
/* 0520 */ slti   $at, $t4, 0x801
/* 0524 */ bnez   $at, .L538
/* 0528 */ or     $s0, $t4, $zero
/* 052C */ addiu  $s0, $t4, -0x800
/* 0530 */ sll    $t5, $s0, 16
/* 0534 */ sra    $s0, $t5, 16
.L538:
/* 0538 */ negu   $t8, $s0
/* 053C */ sh     $t8, 0xA($v1)
/* 0540 */ lw     $t9, GOT_objFindTexture($gp)
/* 0544 */ or     $a0, $s1, $zero
/* 0548 */ addiu  $a1, $zero, 0x1
/* 054C */ jalr   $t9
/* 0550 */ or     $a2, $zero, $zero
/* 0554 */ lh     $s0, 0xA($v0)
/* 0558 */ lw     $gp, 0x28($sp)
/* 055C */ negu   $s0, $s0
/* 0560 */ sll    $t7, $s0, 16
/* 0564 */ sra    $t9, $t7, 16
/* 0568 */ addiu  $s0, $t9, 0xA0
/* 056C */ sll    $t1, $s0, 16
/* 0570 */ sra    $t2, $t1, 16
/* 0574 */ slti   $at, $t2, 0x801
/* 0578 */ bnez   $at, .L58C
/* 057C */ or     $s0, $t2, $zero
/* 0580 */ addiu  $s0, $t2, -0x800
/* 0584 */ sll    $t3, $s0, 16
/* 0588 */ sra    $s0, $t3, 16
.L58C:
/* 058C */ negu   $t5, $s0
/* 0590 */ sh     $t5, 0xA($v0)
/* 0594 */ lw     $ra, 0x2C($sp)
.L598:
/* 0598 */ lw     $s0, 0x20($sp)
/* 059C */ lw     $s1, 0x24($sp)
/* 05A0 */ jr     $ra
/* 05A4 */ addiu  $sp, $sp, 0x38

# export 2
glabel IMSpaceThruster_update
/* 05A8 */ sw     $a0, 0x0($sp)
/* 05AC */ jr     $ra
/* 05B0 */ nop

# export 3
glabel IMSpaceThruster_print
/* 05B4 */ lui    $gp, 0x0
/* 05B8 */ ori    $gp, $gp, 0x0
/* 05BC */ nop
/* 05C0 */ addiu  $sp, $sp, -0x28
/* 05C4 */ sw     $ra, 0x24($sp)
/* 05C8 */ sw     $gp, 0x20($sp)
/* 05CC */ lb     $t6, 0x3F($sp)
/* 05D0 */ lw     $t7, 0x38($sp)
/* 05D4 */ lui    $at, 0x3F80
/* 05D8 */ beql   $t6, $zero, .L5FC
/* 05DC */ lw     $ra, 0x24($sp)
/* 05E0 */ lw     $t9, GOT_objDrawModel($gp)
/* 05E4 */ mtc1   $at, $f18
/* 05E8 */ sw     $t7, 0x10($sp)
/* 05EC */ jalr   $t9
/* 05F0 */ swc1   $f18, 0x14($sp)
/* 05F4 */ lw     $gp, 0x20($sp)
/* 05F8 */ lw     $ra, 0x24($sp)
.L5FC:
/* 05FC */ addiu  $sp, $sp, 0x28
/* 0600 */ jr     $ra
/* 0604 */ nop

# export 4
glabel IMSpaceThruster_free
/* 0608 */ lui    $gp, 0x0
/* 060C */ ori    $gp, $gp, 0x0
/* 0610 */ nop
/* 0614 */ addiu  $sp, $sp, -0x30
/* 0618 */ sw     $ra, 0x24($sp)
/* 061C */ sw     $gp, 0x20($sp)
/* 0620 */ sw     $a0, 0x30($sp)
/* 0624 */ sw     $a1, 0x34($sp)
/* 0628 */ lw     $t6, 0x30($sp)
/* 062C */ addiu  $at, $zero, 0x1
/* 0630 */ lw     $v0, 0xB8($t6)
/* 0634 */ lbu    $t7, 0x1($v0)
/* 0638 */ bnel   $t7, $at, .L680
/* 063C */ lw     $a0, 0x4($v0)
/* 0640 */ lw     $t8, GOT_gDLL_newlfx($gp)
/* 0644 */ lw     $a0, 0x30($t6)
/* 0648 */ lw     $a2, 0x8($v0)
/* 064C */ lw     $t8, 0x0($t8)
/* 0650 */ sw     $v0, 0x2C($sp)
/* 0654 */ sw     $zero, 0x14($sp)
/* 0658 */ sw     $zero, 0x10($sp)
/* 065C */ lw     $t9, 0x0($t8)
/* 0660 */ or     $a3, $zero, $zero
/* 0664 */ or     $a1, $a0, $zero
/* 0668 */ lw     $t9, 0x4($t9)  # gDLL_newlfx[0]
/* 066C */ jalr   $t9
/* 0670 */ nop
/* 0674 */ lw     $gp, 0x20($sp)
/* 0678 */ lw     $v0, 0x2C($sp)
/* 067C */ lw     $a0, 0x4($v0)
.L680:
/* 0680 */ beql   $a0, $zero, .L6A4
/* 0684 */ lw     $a0, 0x8($v0)
/* 0688 */ lw     $t9, GOT_mmFree($gp)
/* 068C */ sw     $v0, 0x2C($sp)
/* 0690 */ jalr   $t9
/* 0694 */ nop
/* 0698 */ lw     $gp, 0x20($sp)
/* 069C */ lw     $v0, 0x2C($sp)
/* 06A0 */ lw     $a0, 0x8($v0)
.L6A4:
/* 06A4 */ beql   $a0, $zero, .L6C0
/* 06A8 */ lw     $ra, 0x24($sp)
/* 06AC */ lw     $t9, GOT_mmFree($gp)
/* 06B0 */ jalr   $t9
/* 06B4 */ nop
/* 06B8 */ lw     $gp, 0x20($sp)
/* 06BC */ lw     $ra, 0x24($sp)
.L6C0:
/* 06C0 */ addiu  $sp, $sp, 0x30
/* 06C4 */ jr     $ra
/* 06C8 */ nop

# export 5
glabel IMSpaceThruster_getModelFlags
/* 06CC */ sw     $a0, 0x0($sp)
/* 06D0 */ or     $v0, $zero, $zero
/* 06D4 */ jr     $ra
/* 06D8 */ nop

# export 6
glabel IMSpaceThruster_getStateSize
/* 06DC */ sw     $a0, 0x0($sp)
/* 06E0 */ sw     $a1, 0x4($sp)
/* 06E4 */ addiu  $v0, $zero, 0xC
/* 06E8 */ jr     $ra
/* 06EC */ nop

dll_rodata
jtbl_0:
    .gpword .L90
    .gpword .L90
    .gpword .LA0
    .gpword .LA0
    .gpword .LC0
    .gpword .LB0
    .gpword .LB0
ro_1C:
    .word 0x3EFAE148  # 0.49f
ro_20:
    .word 0x3ED70A3D  # 0.42f
ro_24:
    .word 0x3F147AE1  # 0.58f
ro_28:
    .word 0x3F3851EC  # 0.72f
    .word 0x00000000

dll_data
data_0:
    .word 0x01600161
    .word 0x01620163
    .word 0x01650000
data_C:
    .word 0x00030004
    .word 0x00050006
    .word 0x00070000
    .word 0x00000000
    .word 0x00000000
