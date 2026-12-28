# DLL 332 (id 0x807B): FXEmit (objects: FXEmit)
# text 0xD60, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   FXEmit_ctor
dll_dtor   FXEmit_dtor
dll_export FXEmit_setup  # 0
dll_export FXEmit_control  # 1
dll_export FXEmit_update  # 2
dll_export FXEmit_print  # 3
dll_export FXEmit_free  # 4
dll_export FXEmit_getModelFlags  # 5
dll_export FXEmit_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import mathRnd, 0x14
got_import D_8008C958, 0x18
got_import objGetPlayer, 0x1C
got_import gDLL_amsfx, 0x20
got_import D_8008C950, 0x24
got_import sqrtf, 0x28
got_import gDLL_expgfx, 0x2C
got_import gDLL_modgfx, 0x30
got_import gDLL_partfx, 0x34
got_import dllLoad, 0x38
got_import dllFree, 0x3C
dll_gp_relocs
    .word FXEmit_setup
    .word FXEmit_control
    .word FXEmit_free
    .word FXEmit_seqCallback
    .word FXEmit_emit
dll_data_relocs
dll_got_end

dll_text

glabel FXEmit_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel FXEmit_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel FXEmit_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ or     $a3, $a1, $zero
/* 0040 */ lw     $t6, GOT_text($gp)
/* 0044 */ sh     $zero, 0x0($a2)
/* 0048 */ lw     $v1, 0xB8($a2)
/* 004C */ addiu  $t6, $t6, %lo(FXEmit_seqCallback)
/* 0050 */ sw     $t6, 0xBC($a2)
/* 0054 */ lb     $t7, 0x18($a3)
/* 0058 */ lw     $at, GOT_ro($gp)
/* 005C */ sll    $t8, $t7, 2
/* 0060 */ mtc1   $t8, $f4
/* 0064 */ nop
/* 0068 */ cvt.s.w $f6, $f4
/* 006C */ swc1   $f6, 0x0($v1)
/* 0070 */ lb     $t9, 0x19($a3)
/* 0074 */ sh     $t9, 0x8($v1)
/* 0078 */ lh     $t0, 0x1A($a3)
/* 007C */ sh     $t0, 0xA($v1)
/* 0080 */ lh     $t1, 0x1C($a3)
/* 0084 */ sh     $t1, 0xE($v1)
/* 0088 */ lwc1   $f8, %lo(ro_0)($at)
/* 008C */ swc1   $f8, 0x8($a2)
/* 0090 */ lh     $t2, 0x1E($a3)
/* 0094 */ lh     $v0, 0xE($v1)
/* 0098 */ sh     $t2, 0x14($v1)
/* 009C */ lh     $t3, 0x20($a3)
/* 00A0 */ sh     $zero, 0x18($v1)
/* 00A4 */ bgtz   $v0, .LB4
/* 00A8 */ sh     $t3, 0x16($v1)
/* 00AC */ b      .LB8
/* 00B0 */ sw     $v0, 0xDC($a2)
.LB4:
/* 00B4 */ sw     $zero, 0xDC($a2)
.LB8:
/* 00B8 */ lh     $a0, 0x16($v1)
/* 00BC */ addiu  $at, $zero, -0x1
/* 00C0 */ beql   $a0, $at, .LFC
/* 00C4 */ lb     $t5, 0x24($a3)
/* 00C8 */ lw     $t9, GOT_bitTableGet($gp)
/* 00CC */ sw     $v1, 0x24($sp)
/* 00D0 */ sw     $a2, 0x28($sp)
/* 00D4 */ jalr   $t9
/* 00D8 */ sw     $a3, 0x2C($sp)
/* 00DC */ lw     $gp, 0x18($sp)
/* 00E0 */ lw     $v1, 0x24($sp)
/* 00E4 */ lw     $a2, 0x28($sp)
/* 00E8 */ beqz   $v0, .LF8
/* 00EC */ lw     $a3, 0x2C($sp)
/* 00F0 */ addiu  $t4, $zero, 0x1
/* 00F4 */ sh     $t4, 0x18($v1)
.LF8:
/* 00F8 */ lb     $t5, 0x24($a3)
.LFC:
/* 00FC */ or     $a0, $zero, $zero
/* 0100 */ addiu  $a1, $zero, 0xA
/* 0104 */ sll    $t6, $t5, 8
/* 0108 */ sh     $t6, 0x0($a2)
/* 010C */ lb     $t7, 0x23($a3)
/* 0110 */ sll    $t8, $t7, 8
/* 0114 */ sh     $t8, 0x2($a2)
/* 0118 */ lb     $t9, 0x22($a3)
/* 011C */ sll    $t0, $t9, 8
/* 0120 */ sh     $t0, 0x4($a2)
/* 0124 */ lbu    $t1, 0x29($a3)
/* 0128 */ sll    $t2, $t1, 2
/* 012C */ subu   $t2, $t2, $t1
/* 0130 */ sll    $t2, $t2, 3
/* 0134 */ addu   $t2, $t2, $t1
/* 0138 */ sll    $t2, $t2, 2
/* 013C */ sh     $t2, 0x1A($v1)
/* 0140 */ lwc1   $f10, 0xC($a2)
/* 0144 */ swc1   $f10, 0x4($v1)
/* 0148 */ lw     $t9, GOT_mathRnd($gp)
/* 014C */ sw     $v1, 0x24($sp)
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lw     $v1, 0x24($sp)
/* 015C */ lw     $gp, 0x18($sp)
/* 0160 */ sh     $v0, 0x12($v1)
/* 0164 */ sh     $zero, 0xC($v1)
/* 0168 */ lw     $ra, 0x1C($sp)
/* 016C */ jr     $ra
/* 0170 */ addiu  $sp, $sp, 0x28

# export 1
glabel FXEmit_control
/* 0174 */ lui    $gp, 0x0
/* 0178 */ ori    $gp, $gp, 0x0
/* 017C */ nop
/* 0180 */ addiu  $sp, $sp, -0x50
/* 0184 */ sw     $s0, 0x24($sp)
/* 0188 */ or     $s0, $a0, $zero
/* 018C */ sw     $ra, 0x2C($sp)
/* 0190 */ sw     $gp, 0x28($sp)
/* 0194 */ lw     $v1, 0xB8($s0)
/* 0198 */ lw     $t0, 0x4C($s0)
/* 019C */ lh     $v0, 0x12($v1)
/* 01A0 */ beqz   $v0, .L1E0
/* 01A4 */ nop
/* 01A8 */ lw     $a0, GOT_D_8008C958($gp)
/* 01AC */ lwc1   $f4, 0x0($a0)
/* 01B0 */ trunc.w.s $f6, $f4
/* 01B4 */ mfc1   $t7, $f6
/* 01B8 */ nop
/* 01BC */ sll    $t8, $t7, 16
/* 01C0 */ sra    $t9, $t8, 16
/* 01C4 */ subu   $t2, $v0, $t9
/* 01C8 */ sh     $t2, 0x12($v1)
/* 01CC */ lh     $t3, 0x12($v1)
/* 01D0 */ bgezl  $t3, .L5F8
/* 01D4 */ lw     $ra, 0x2C($sp)
/* 01D8 */ b      .L5F4
/* 01DC */ sh     $zero, 0x12($v1)
.L1E0:
/* 01E0 */ lw     $a0, GOT_D_8008C958($gp)
/* 01E4 */ lwc1   $f8, 0x24($s0)
/* 01E8 */ lwc1   $f18, 0xC($s0)
/* 01EC */ lwc1   $f10, 0x0($a0)
/* 01F0 */ lwc1   $f6, 0x28($s0)
/* 01F4 */ mul.s  $f16, $f8, $f10
/* 01F8 */ add.s  $f4, $f18, $f16
/* 01FC */ lwc1   $f18, 0x10($s0)
/* 0200 */ swc1   $f4, 0xC($s0)
/* 0204 */ lwc1   $f8, 0x0($a0)
/* 0208 */ lwc1   $f4, 0x2C($s0)
/* 020C */ mul.s  $f10, $f6, $f8
/* 0210 */ add.s  $f16, $f18, $f10
/* 0214 */ lwc1   $f18, 0x14($s0)
/* 0218 */ swc1   $f16, 0x10($s0)
/* 021C */ lwc1   $f6, 0x0($a0)
/* 0220 */ lwc1   $f16, 0xC($s0)
/* 0224 */ mul.s  $f8, $f4, $f6
/* 0228 */ lwc1   $f4, 0x10($s0)
/* 022C */ swc1   $f16, 0x18($s0)
/* 0230 */ swc1   $f4, 0x1C($s0)
/* 0234 */ add.s  $f10, $f18, $f8
/* 0238 */ swc1   $f10, 0x14($s0)
/* 023C */ lwc1   $f6, 0x14($s0)
/* 0240 */ swc1   $f6, 0x20($s0)
/* 0244 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0248 */ sw     $t0, 0x38($sp)
/* 024C */ sw     $v1, 0x4C($sp)
/* 0250 */ jalr   $t9
/* 0254 */ nop
/* 0258 */ lw     $gp, 0x28($sp)
/* 025C */ lw     $v1, 0x4C($sp)
/* 0260 */ lw     $t0, 0x38($sp)
/* 0264 */ beqz   $v0, .L5F4
/* 0268 */ or     $t1, $v0, $zero
/* 026C */ beql   $t0, $zero, .L5F8
/* 0270 */ lw     $ra, 0x2C($sp)
/* 0274 */ lbu    $v0, 0x29($t0)
/* 0278 */ addiu  $at, $zero, 0xFF
/* 027C */ beql   $v0, $zero, .L338
/* 0280 */ lb     $v0, 0x27($t0)
/* 0284 */ beql   $v0, $at, .L338
/* 0288 */ lb     $v0, 0x27($t0)
/* 028C */ lh     $t4, 0x1A($v1)
/* 0290 */ addiu  $t2, $zero, 0x1
/* 0294 */ bgtzl  $t4, .L320
/* 0298 */ sh     $t2, 0x18($v1)
/* 029C */ sh     $zero, 0x18($v1)
/* 02A0 */ lbu    $t5, 0x29($t0)
/* 02A4 */ sll    $t6, $t5, 2
/* 02A8 */ subu   $t6, $t6, $t5
/* 02AC */ sll    $t6, $t6, 3
/* 02B0 */ addu   $t6, $t6, $t5
/* 02B4 */ sll    $t6, $t6, 2
/* 02B8 */ sh     $t6, 0x1A($v1)
/* 02BC */ lh     $v0, 0x2A($t0)
/* 02C0 */ beqz   $v0, .L320
/* 02C4 */ nop
/* 02C8 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 02CC */ sw     $zero, 0x10($sp)
/* 02D0 */ sw     $zero, 0x14($sp)
/* 02D4 */ lw     $t7, 0x0($t7)
/* 02D8 */ sw     $zero, 0x18($sp)
/* 02DC */ sw     $v1, 0x4C($sp)
/* 02E0 */ sw     $t0, 0x38($sp)
/* 02E4 */ sw     $t1, 0x34($sp)
/* 02E8 */ lw     $t8, 0x0($t7)
/* 02EC */ or     $a0, $s0, $zero
/* 02F0 */ andi   $a1, $v0, 0xFFFF
/* 02F4 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 02F8 */ addiu  $a2, $zero, 0x7F
/* 02FC */ or     $a3, $zero, $zero
/* 0300 */ jalr   $t9
/* 0304 */ nop
/* 0308 */ lw     $gp, 0x28($sp)
/* 030C */ lw     $v1, 0x4C($sp)
/* 0310 */ lw     $t0, 0x38($sp)
/* 0314 */ b      .L320
/* 0318 */ lw     $t1, 0x34($sp)
/* 031C */ sh     $t2, 0x18($v1)
.L320:
/* 0320 */ lw     $a1, GOT_D_8008C950($gp)
/* 0324 */ lh     $t3, 0x1A($v1)
/* 0328 */ lbu    $t4, 0x0($a1)
/* 032C */ subu   $t5, $t3, $t4
/* 0330 */ sh     $t5, 0x1A($v1)
/* 0334 */ lb     $v0, 0x27($t0)
.L338:
/* 0338 */ addiu  $a0, $zero, 0x7F
/* 033C */ lw     $a1, GOT_D_8008C950($gp)
/* 0340 */ bnel   $a0, $v0, .L36C
/* 0344 */ lbu    $t3, 0x0($a1)
/* 0348 */ lbu    $t7, 0x0($a1)
/* 034C */ addiu  $a2, $zero, 0xA
/* 0350 */ lh     $t6, 0x0($s0)
/* 0354 */ multu  $t7, $a2
/* 0358 */ mflo   $t8
/* 035C */ addu   $t9, $t6, $t8
/* 0360 */ b      .L398
/* 0364 */ sh     $t9, 0x0($s0)
/* 0368 */ lbu    $t3, 0x0($a1)
.L36C:
/* 036C */ lh     $t2, 0x0($s0)
/* 0370 */ addiu  $a2, $zero, 0xA
/* 0374 */ multu  $v0, $t3
/* 0378 */ mflo   $t4
/* 037C */ sll    $t5, $t4, 2
/* 0380 */ subu   $t5, $t5, $t4
/* 0384 */ sll    $t5, $t5, 3
/* 0388 */ addu   $t5, $t5, $t4
/* 038C */ sll    $t5, $t5, 2
/* 0390 */ addu   $t7, $t2, $t5
/* 0394 */ sh     $t7, 0x0($s0)
.L398:
/* 0398 */ lb     $v0, 0x26($t0)
/* 039C */ bnel   $a0, $v0, .L3C4
/* 03A0 */ lbu    $t2, 0x0($a1)
/* 03A4 */ lbu    $t8, 0x0($a1)
/* 03A8 */ lh     $t6, 0x2($s0)
/* 03AC */ multu  $t8, $a2
/* 03B0 */ mflo   $t9
/* 03B4 */ addu   $t3, $t6, $t9
/* 03B8 */ b      .L3EC
/* 03BC */ sh     $t3, 0x2($s0)
/* 03C0 */ lbu    $t2, 0x0($a1)
.L3C4:
/* 03C4 */ lh     $t4, 0x2($s0)
/* 03C8 */ multu  $v0, $t2
/* 03CC */ mflo   $t5
/* 03D0 */ sll    $t7, $t5, 2
/* 03D4 */ subu   $t7, $t7, $t5
/* 03D8 */ sll    $t7, $t7, 3
/* 03DC */ addu   $t7, $t7, $t5
/* 03E0 */ sll    $t7, $t7, 2
/* 03E4 */ addu   $t8, $t4, $t7
/* 03E8 */ sh     $t8, 0x2($s0)
.L3EC:
/* 03EC */ lb     $v0, 0x25($t0)
/* 03F0 */ bnel   $a0, $v0, .L418
/* 03F4 */ lbu    $t4, 0x0($a1)
/* 03F8 */ lbu    $t9, 0x0($a1)
/* 03FC */ lh     $t6, 0x4($s0)
/* 0400 */ multu  $t9, $a2
/* 0404 */ mflo   $t3
/* 0408 */ addu   $t2, $t6, $t3
/* 040C */ b      .L440
/* 0410 */ sh     $t2, 0x4($s0)
/* 0414 */ lbu    $t4, 0x0($a1)
.L418:
/* 0418 */ lh     $t5, 0x4($s0)
/* 041C */ multu  $v0, $t4
/* 0420 */ mflo   $t7
/* 0424 */ sll    $t8, $t7, 2
/* 0428 */ subu   $t8, $t8, $t7
/* 042C */ sll    $t8, $t8, 3
/* 0430 */ addu   $t8, $t8, $t7
/* 0434 */ sll    $t8, $t8, 2
/* 0438 */ addu   $t9, $t5, $t8
/* 043C */ sh     $t9, 0x4($s0)
.L440:
/* 0440 */ lh     $a0, 0x14($v1)
/* 0444 */ addiu  $at, $zero, -0x1
/* 0448 */ beql   $a0, $at, .L480
/* 044C */ lh     $t6, 0x18($v1)
/* 0450 */ lw     $t9, GOT_bitTableGet($gp)
/* 0454 */ sw     $v1, 0x4C($sp)
/* 0458 */ sw     $t0, 0x38($sp)
/* 045C */ jalr   $t9
/* 0460 */ sw     $t1, 0x34($sp)
/* 0464 */ lw     $gp, 0x28($sp)
/* 0468 */ lw     $v1, 0x4C($sp)
/* 046C */ lw     $t0, 0x38($sp)
/* 0470 */ lw     $t1, 0x34($sp)
/* 0474 */ beqz   $v0, .L5F4
/* 0478 */ lw     $a1, GOT_D_8008C950($gp)
/* 047C */ lh     $t6, 0x18($v1)
.L480:
/* 0480 */ bnel   $t6, $zero, .L5F8
/* 0484 */ lw     $ra, 0x2C($sp)
/* 0488 */ lh     $a0, 0x16($v1)
/* 048C */ addiu  $at, $zero, -0x1
/* 0490 */ beql   $a0, $at, .L4D0
/* 0494 */ lbu    $t3, 0x29($t0)
/* 0498 */ lw     $t9, GOT_bitTableGet($gp)
/* 049C */ sw     $v1, 0x4C($sp)
/* 04A0 */ sw     $t0, 0x38($sp)
/* 04A4 */ jalr   $t9
/* 04A8 */ sw     $t1, 0x34($sp)
/* 04AC */ lw     $gp, 0x28($sp)
/* 04B0 */ lw     $v1, 0x4C($sp)
/* 04B4 */ lw     $t0, 0x38($sp)
/* 04B8 */ lw     $t1, 0x34($sp)
/* 04BC */ beqz   $v0, .L4CC
/* 04C0 */ lw     $a1, GOT_D_8008C950($gp)
/* 04C4 */ addiu  $a0, $zero, 0x1
/* 04C8 */ sh     $a0, 0x18($v1)
.L4CC:
/* 04CC */ lbu    $t3, 0x29($t0)
.L4D0:
/* 04D0 */ addiu  $at, $zero, 0xFF
/* 04D4 */ addiu  $a0, $zero, 0x1
/* 04D8 */ bnel   $t3, $at, .L4E8
/* 04DC */ lh     $v0, 0xE($v1)
/* 04E0 */ sh     $a0, 0x18($v1)
/* 04E4 */ lh     $v0, 0xE($v1)
.L4E8:
/* 04E8 */ bgezl  $v0, .L508
/* 04EC */ lwc1   $f18, 0x18($s0)
/* 04F0 */ bgez   $v0, .L5D4
/* 04F4 */ nop
/* 04F8 */ lw     $t2, 0xDC($s0)
/* 04FC */ bgtz   $t2, .L5D4
/* 0500 */ nop
/* 0504 */ lwc1   $f18, 0x18($s0)
.L508:
/* 0508 */ lwc1   $f8, 0x18($t1)
/* 050C */ sub.s  $f10, $f18, $f8
/* 0510 */ swc1   $f10, 0x40($sp)
/* 0514 */ lwc1   $f4, 0x1C($t1)
/* 0518 */ lwc1   $f16, 0x1C($s0)
/* 051C */ sub.s  $f6, $f16, $f4
/* 0520 */ swc1   $f6, 0x44($sp)
/* 0524 */ lwc1   $f8, 0x20($t1)
/* 0528 */ lwc1   $f18, 0x20($s0)
/* 052C */ sub.s  $f10, $f18, $f8
/* 0530 */ swc1   $f10, 0x48($sp)
/* 0534 */ lh     $t4, 0xE($v1)
/* 0538 */ bnel   $t4, $zero, .L548
/* 053C */ lwc1   $f0, 0x40($sp)
/* 0540 */ sh     $a0, 0x18($v1)
/* 0544 */ lwc1   $f0, 0x40($sp)
.L548:
/* 0548 */ lwc1   $f2, 0x44($sp)
/* 054C */ lwc1   $f14, 0x48($sp)
/* 0550 */ mul.s  $f16, $f0, $f0
/* 0554 */ lw     $t9, GOT_sqrtf($gp)
/* 0558 */ sw     $v1, 0x4C($sp)
/* 055C */ mul.s  $f4, $f2, $f2
/* 0560 */ add.s  $f6, $f16, $f4
/* 0564 */ mul.s  $f18, $f14, $f14
/* 0568 */ jalr   $t9
/* 056C */ add.s  $f12, $f18, $f6
/* 0570 */ lw     $v1, 0x4C($sp)
/* 0574 */ lw     $gp, 0x28($sp)
/* 0578 */ lwc1   $f2, 0x0($v1)
/* 057C */ c.le.s $f0, $f2
/* 0580 */ nop
/* 0584 */ bc1t   .L5A4
/* 0588 */ nop
/* 058C */ mtc1   $zero, $f8
/* 0590 */ nop
/* 0594 */ c.eq.s $f8, $f2
/* 0598 */ nop
/* 059C */ bc1fl  .L5C8
/* 05A0 */ lh     $t7, 0xE($v1)
.L5A4:
/* 05A4 */ lw     $t9, GOT_text($gp)
/* 05A8 */ or     $a0, $s0, $zero
/* 05AC */ sw     $v1, 0x4C($sp)
/* 05B0 */ addiu  $t9, $t9, %lo(FXEmit_emit)
/* 05B4 */ jalr   $t9
/* 05B8 */ nop
/* 05BC */ lw     $gp, 0x28($sp)
/* 05C0 */ lw     $v1, 0x4C($sp)
/* 05C4 */ lh     $t7, 0xE($v1)
.L5C8:
/* 05C8 */ negu   $t5, $t7
/* 05CC */ b      .L5F4
/* 05D0 */ sw     $t5, 0xDC($s0)
.L5D4:
/* 05D4 */ bgezl  $v0, .L5F8
/* 05D8 */ lw     $ra, 0x2C($sp)
/* 05DC */ lw     $v0, 0xDC($s0)
/* 05E0 */ blezl  $v0, .L5F8
/* 05E4 */ lw     $ra, 0x2C($sp)
/* 05E8 */ lbu    $t8, 0x0($a1)
/* 05EC */ subu   $t9, $v0, $t8
/* 05F0 */ sw     $t9, 0xDC($s0)
.L5F4:
/* 05F4 */ lw     $ra, 0x2C($sp)
.L5F8:
/* 05F8 */ lw     $s0, 0x24($sp)
/* 05FC */ addiu  $sp, $sp, 0x50
/* 0600 */ jr     $ra
/* 0604 */ nop

# export 2
glabel FXEmit_update
/* 0608 */ sw     $a0, 0x0($sp)
/* 060C */ jr     $ra
/* 0610 */ nop

# export 3
glabel FXEmit_print
/* 0614 */ sw     $a0, 0x0($sp)
/* 0618 */ sw     $a1, 0x4($sp)
/* 061C */ sw     $a2, 0x8($sp)
/* 0620 */ sw     $a3, 0xC($sp)
/* 0624 */ jr     $ra
/* 0628 */ nop

# export 4
glabel FXEmit_free
/* 062C */ lui    $gp, 0x0
/* 0630 */ ori    $gp, $gp, 0x0
/* 0634 */ nop
/* 0638 */ addiu  $sp, $sp, -0x20
/* 063C */ sw     $ra, 0x1C($sp)
/* 0640 */ sw     $gp, 0x18($sp)
/* 0644 */ sw     $a0, 0x20($sp)
/* 0648 */ sw     $a1, 0x24($sp)
/* 064C */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 0650 */ lw     $a0, 0x20($sp)
/* 0654 */ lw     $t6, 0x0($t6)
/* 0658 */ lw     $t7, 0x0($t6)
/* 065C */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 0660 */ jalr   $t9
/* 0664 */ nop
/* 0668 */ lw     $gp, 0x18($sp)
/* 066C */ lw     $a0, 0x20($sp)
/* 0670 */ lw     $t8, GOT_gDLL_modgfx($gp)
/* 0674 */ lw     $t8, 0x0($t8)
/* 0678 */ lw     $t0, 0x0($t8)
/* 067C */ lw     $t9, 0x14($t0)  # gDLL_modgfx[4]
/* 0680 */ jalr   $t9
/* 0684 */ nop
/* 0688 */ lw     $gp, 0x18($sp)
/* 068C */ lw     $ra, 0x1C($sp)
/* 0690 */ addiu  $sp, $sp, 0x20
/* 0694 */ jr     $ra
/* 0698 */ nop

# export 5
glabel FXEmit_getModelFlags
/* 069C */ sw     $a0, 0x0($sp)
/* 06A0 */ or     $v0, $zero, $zero
/* 06A4 */ jr     $ra
/* 06A8 */ nop

# export 6
glabel FXEmit_getStateSize
/* 06AC */ sw     $a0, 0x0($sp)
/* 06B0 */ sw     $a1, 0x4($sp)
/* 06B4 */ addiu  $v0, $zero, 0x20
/* 06B8 */ jr     $ra
/* 06BC */ nop

# event 1 one burst, event 2 on or off; turns and emits while on
glabel FXEmit_seqCallback
/* 06C0 */ lui    $gp, 0x0
/* 06C4 */ ori    $gp, $gp, 0x0
/* 06C8 */ nop
/* 06CC */ addiu  $sp, $sp, -0x40
/* 06D0 */ sw     $s5, 0x28($sp)
/* 06D4 */ sw     $s4, 0x24($sp)
/* 06D8 */ or     $s4, $a0, $zero
/* 06DC */ or     $s5, $a2, $zero
/* 06E0 */ sw     $ra, 0x34($sp)
/* 06E4 */ sw     $gp, 0x30($sp)
/* 06E8 */ sw     $s6, 0x2C($sp)
/* 06EC */ sw     $s3, 0x20($sp)
/* 06F0 */ sw     $s2, 0x1C($sp)
/* 06F4 */ sw     $s1, 0x18($sp)
/* 06F8 */ sw     $s0, 0x14($sp)
/* 06FC */ sw     $a1, 0x44($sp)
/* 0700 */ sw     $a3, 0x4C($sp)
/* 0704 */ lw     $t6, 0x4C($s4)
/* 0708 */ lw     $s3, 0xB8($s4)
/* 070C */ or     $s1, $zero, $zero
/* 0710 */ sw     $t6, 0x38($sp)
/* 0714 */ lbu    $t7, 0x98($s5)
/* 0718 */ or     $s0, $s5, $zero
/* 071C */ addiu  $s6, $zero, 0x2
/* 0720 */ blez   $t7, .L780
/* 0724 */ addiu  $s2, $zero, 0x1
/* 0728 */ lbu    $v0, 0x8E($s0)
.L72C:
/* 072C */ bne    $s2, $v0, .L750
/* 0730 */ nop
/* 0734 */ lw     $t9, GOT_text($gp)
/* 0738 */ or     $a0, $s4, $zero
/* 073C */ addiu  $t9, $t9, %lo(FXEmit_emit)
/* 0740 */ jalr   $t9
/* 0744 */ nop
/* 0748 */ lw     $gp, 0x30($sp)
/* 074C */ lbu    $v0, 0x8E($s0)
.L750:
/* 0750 */ bnel   $s6, $v0, .L768
/* 0754 */ sb     $zero, 0x8E($s0)
/* 0758 */ lbu    $t8, 0x1C($s3)
/* 075C */ subu   $t9, $s2, $t8
/* 0760 */ sb     $t9, 0x1C($s3)
/* 0764 */ sb     $zero, 0x8E($s0)
.L768:
/* 0768 */ lbu    $t0, 0x98($s5)
/* 076C */ addiu  $s1, $s1, 0x1
/* 0770 */ addiu  $s0, $s0, 0x1
/* 0774 */ slt    $at, $s1, $t0
/* 0778 */ bnel   $at, $zero, .L72C
/* 077C */ lbu    $v0, 0x8E($s0)
.L780:
/* 0780 */ lbu    $t1, 0x1C($s3)
/* 0784 */ lw     $t2, 0x38($sp)
/* 0788 */ beql   $t1, $zero, .L8C0
/* 078C */ or     $v0, $zero, $zero
/* 0790 */ lb     $v0, 0x27($t2)
/* 0794 */ addiu  $a0, $zero, 0x7F
/* 0798 */ bne    $a0, $v0, .L7C8
/* 079C */ nop
/* 07A0 */ lw     $v1, GOT_D_8008C950($gp)
/* 07A4 */ addiu  $a1, $zero, 0xA
/* 07A8 */ lh     $t3, 0x0($s4)
/* 07AC */ lbu    $t4, 0x0($v1)
/* 07B0 */ addiu  $a2, $zero, 0x64
/* 07B4 */ multu  $t4, $a1
/* 07B8 */ mflo   $t5
/* 07BC */ addu   $t6, $t3, $t5
/* 07C0 */ b      .L7FC
/* 07C4 */ sh     $t6, 0x0($s4)
.L7C8:
/* 07C8 */ lw     $v1, GOT_D_8008C950($gp)
/* 07CC */ addiu  $a2, $zero, 0x64
/* 07D0 */ lh     $t7, 0x0($s4)
/* 07D4 */ lbu    $t8, 0x0($v1)
/* 07D8 */ addiu  $a1, $zero, 0xA
/* 07DC */ multu  $v0, $t8
/* 07E0 */ mflo   $t9
/* 07E4 */ nop
/* 07E8 */ nop
/* 07EC */ multu  $t9, $a2
/* 07F0 */ mflo   $t0
/* 07F4 */ addu   $t1, $t7, $t0
/* 07F8 */ sh     $t1, 0x0($s4)
.L7FC:
/* 07FC */ lw     $t2, 0x38($sp)
/* 0800 */ lb     $v0, 0x26($t2)
/* 0804 */ bnel   $a0, $v0, .L82C
/* 0808 */ lbu    $t9, 0x0($v1)
/* 080C */ lbu    $t3, 0x0($v1)
/* 0810 */ lh     $t4, 0x2($s4)
/* 0814 */ multu  $t3, $a1
/* 0818 */ mflo   $t5
/* 081C */ addu   $t6, $t4, $t5
/* 0820 */ b      .L850
/* 0824 */ sh     $t6, 0x2($s4)
/* 0828 */ lbu    $t9, 0x0($v1)
.L82C:
/* 082C */ lh     $t8, 0x2($s4)
/* 0830 */ multu  $v0, $t9
/* 0834 */ mflo   $t7
/* 0838 */ nop
/* 083C */ nop
/* 0840 */ multu  $t7, $a2
/* 0844 */ mflo   $t0
/* 0848 */ addu   $t1, $t8, $t0
/* 084C */ sh     $t1, 0x2($s4)
.L850:
/* 0850 */ lw     $t2, 0x38($sp)
/* 0854 */ lb     $v0, 0x25($t2)
/* 0858 */ bnel   $a0, $v0, .L880
/* 085C */ lbu    $t7, 0x0($v1)
/* 0860 */ lbu    $t4, 0x0($v1)
/* 0864 */ lh     $t3, 0x4($s4)
/* 0868 */ multu  $t4, $a1
/* 086C */ mflo   $t5
/* 0870 */ addu   $t6, $t3, $t5
/* 0874 */ b      .L8A4
/* 0878 */ sh     $t6, 0x4($s4)
/* 087C */ lbu    $t7, 0x0($v1)
.L880:
/* 0880 */ lh     $t9, 0x4($s4)
/* 0884 */ multu  $v0, $t7
/* 0888 */ mflo   $t8
/* 088C */ nop
/* 0890 */ nop
/* 0894 */ multu  $t8, $a2
/* 0898 */ mflo   $t0
/* 089C */ addu   $t1, $t9, $t0
/* 08A0 */ sh     $t1, 0x4($s4)
.L8A4:
/* 08A4 */ lw     $t9, GOT_text($gp)
/* 08A8 */ or     $a0, $s4, $zero
/* 08AC */ addiu  $t9, $t9, %lo(FXEmit_emit)
/* 08B0 */ jalr   $t9
/* 08B4 */ nop
/* 08B8 */ lw     $gp, 0x30($sp)
/* 08BC */ or     $v0, $zero, $zero
.L8C0:
/* 08C0 */ lw     $ra, 0x34($sp)
/* 08C4 */ lw     $s0, 0x14($sp)
/* 08C8 */ lw     $s1, 0x18($sp)
/* 08CC */ lw     $s2, 0x1C($sp)
/* 08D0 */ lw     $s3, 0x20($sp)
/* 08D4 */ lw     $s4, 0x24($sp)
/* 08D8 */ lw     $s5, 0x28($sp)
/* 08DC */ lw     $s6, 0x2C($sp)
/* 08E0 */ jr     $ra
/* 08E4 */ addiu  $sp, $sp, 0x40

# starts its particle, modgfx or projgfx effect with the flags of the placement
glabel FXEmit_emit
/* 08E8 */ lui    $gp, 0x0
/* 08EC */ ori    $gp, $gp, 0x0
/* 08F0 */ nop
/* 08F4 */ addiu  $sp, $sp, -0x78
/* 08F8 */ sw     $s4, 0x34($sp)
/* 08FC */ or     $s4, $a0, $zero
/* 0900 */ sw     $ra, 0x3C($sp)
/* 0904 */ sw     $gp, 0x38($sp)
/* 0908 */ sw     $s3, 0x30($sp)
/* 090C */ sw     $s2, 0x2C($sp)
/* 0910 */ sw     $s1, 0x28($sp)
/* 0914 */ sw     $s0, 0x24($sp)
/* 0918 */ lw     $v1, 0x4C($s4)
/* 091C */ lw     $s2, 0xB8($s4)
/* 0920 */ or     $s3, $zero, $zero
/* 0924 */ lbu    $v0, 0x28($v1)
/* 0928 */ addiu  $v1, $zero, 0x1
/* 092C */ addiu  $a0, $zero, 0x2
/* 0930 */ beql   $v0, $zero, .L964
/* 0934 */ lh     $v0, 0x8($s2)
/* 0938 */ addiu  $v1, $zero, 0x1
/* 093C */ beq    $v0, $v1, .L98C
/* 0940 */ addiu  $a0, $zero, 0x2
/* 0944 */ addiu  $a0, $zero, 0x2
/* 0948 */ beq    $v0, $a0, .L9B8
/* 094C */ addiu  $at, $zero, 0x3
/* 0950 */ beql   $v0, $at, .L9E8
/* 0954 */ andi   $t6, $s3, 0x1
/* 0958 */ b      .L9E4
/* 095C */ or     $s3, $a0, $zero
/* 0960 */ lh     $v0, 0x8($s2)
.L964:
/* 0964 */ bnez   $v0, .L970
/* 0968 */ nop
/* 096C */ addiu  $s3, $zero, 0x2
.L970:
/* 0970 */ bne    $v1, $v0, .L97C
/* 0974 */ nop
/* 0978 */ addiu  $s3, $zero, 0x2
.L97C:
/* 097C */ bnel   $a0, $v0, .L9E8
/* 0980 */ andi   $t6, $s3, 0x1
/* 0984 */ b      .L9E4
/* 0988 */ or     $s3, $a0, $zero
.L98C:
/* 098C */ lh     $v0, 0x8($s2)
/* 0990 */ bnez   $v0, .L99C
/* 0994 */ nop
/* 0998 */ addiu  $s3, $zero, 0x4
.L99C:
/* 099C */ bne    $v1, $v0, .L9A8
/* 09A0 */ nop
/* 09A4 */ addiu  $s3, $zero, 0x4
.L9A8:
/* 09A8 */ bnel   $a0, $v0, .L9E8
/* 09AC */ andi   $t6, $s3, 0x1
/* 09B0 */ b      .L9E4
/* 09B4 */ addiu  $s3, $zero, 0x4
.L9B8:
/* 09B8 */ lh     $v0, 0x8($s2)
/* 09BC */ bnez   $v0, .L9CC
/* 09C0 */ nop
/* 09C4 */ lui    $s3, 0x20
/* 09C8 */ ori    $s3, $s3, 0x1
.L9CC:
/* 09CC */ bne    $v1, $v0, .L9D8
/* 09D0 */ nop
/* 09D4 */ or     $s3, $v1, $zero
.L9D8:
/* 09D8 */ bnel   $a0, $v0, .L9E8
/* 09DC */ andi   $t6, $s3, 0x1
/* 09E0 */ or     $s3, $v1, $zero
.L9E4:
/* 09E4 */ andi   $t6, $s3, 0x1
.L9E8:
/* 09E8 */ beql   $t6, $zero, .LAD8
/* 09EC */ lh     $v0, 0x8($s2)
/* 09F0 */ lwc1   $f4, 0xC($s4)
/* 09F4 */ lui    $at, 0x3F80
/* 09F8 */ mtc1   $at, $f10
/* 09FC */ swc1   $f4, 0x54($sp)
/* 0A00 */ lwc1   $f6, 0x10($s4)
/* 0A04 */ swc1   $f6, 0x58($sp)
/* 0A08 */ lwc1   $f8, 0x14($s4)
/* 0A0C */ swc1   $f8, 0x5C($sp)
/* 0A10 */ lh     $t7, 0x0($s4)
/* 0A14 */ sh     $t7, 0x48($sp)
/* 0A18 */ lh     $t8, 0x4($s4)
/* 0A1C */ sh     $t8, 0x4C($sp)
/* 0A20 */ lh     $t9, 0x2($s4)
/* 0A24 */ swc1   $f10, 0x50($sp)
/* 0A28 */ sh     $t9, 0x4A($sp)
/* 0A2C */ lh     $v1, 0xE($s2)
/* 0A30 */ blez   $v1, .LA98
/* 0A34 */ nop
/* 0A38 */ blez   $v1, .LD3C
/* 0A3C */ or     $s0, $zero, $zero
/* 0A40 */ lw     $s1, GOT_gDLL_partfx($gp)
.LA44:
/* 0A44 */ lw     $t1, 0x0($s1)
/* 0A48 */ lh     $a1, 0xA($s2)
/* 0A4C */ addiu  $t0, $zero, -0x1
/* 0A50 */ sw     $t0, 0x10($sp)
/* 0A54 */ sw     $zero, 0x14($sp)
/* 0A58 */ lw     $t2, 0x0($t1)
/* 0A5C */ or     $a0, $s4, $zero
/* 0A60 */ addiu  $a2, $sp, 0x48
/* 0A64 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0A68 */ or     $a3, $s3, $zero
/* 0A6C */ jalr   $t9
/* 0A70 */ nop
/* 0A74 */ lh     $t5, 0xE($s2)
/* 0A78 */ addiu  $s0, $s0, 0x1
/* 0A7C */ sll    $t3, $s0, 16
/* 0A80 */ sra    $s0, $t3, 16
/* 0A84 */ slt    $at, $s0, $t5
/* 0A88 */ bnez   $at, .LA44
/* 0A8C */ lw     $gp, 0x38($sp)
/* 0A90 */ b      .LD40
/* 0A94 */ lw     $ra, 0x3C($sp)
.LA98:
/* 0A98 */ lw     $s1, GOT_gDLL_partfx($gp)
/* 0A9C */ lh     $a1, 0xC($s2)
/* 0AA0 */ addiu  $t6, $zero, -0x1
/* 0AA4 */ lw     $t7, 0x0($s1)
/* 0AA8 */ sw     $t6, 0x10($sp)
/* 0AAC */ sw     $zero, 0x14($sp)
/* 0AB0 */ lw     $t8, 0x0($t7)
/* 0AB4 */ or     $a0, $s4, $zero
/* 0AB8 */ addiu  $a2, $sp, 0x48
/* 0ABC */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0AC0 */ or     $a3, $s3, $zero
/* 0AC4 */ jalr   $t9
/* 0AC8 */ nop
/* 0ACC */ b      .LD3C
/* 0AD0 */ lw     $gp, 0x38($sp)
/* 0AD4 */ lh     $v0, 0x8($s2)
.LAD8:
/* 0AD8 */ bnez   $v0, .LB88
/* 0ADC */ nop
/* 0AE0 */ lh     $v1, 0xE($s2)
/* 0AE4 */ blez   $v1, .LB4C
/* 0AE8 */ nop
/* 0AEC */ blez   $v1, .LD3C
/* 0AF0 */ or     $s0, $zero, $zero
/* 0AF4 */ lw     $s1, GOT_gDLL_partfx($gp)
.LAF8:
/* 0AF8 */ lw     $t1, 0x0($s1)
/* 0AFC */ lh     $a1, 0xA($s2)
/* 0B00 */ addiu  $t0, $zero, -0x1
/* 0B04 */ sw     $t0, 0x10($sp)
/* 0B08 */ sw     $zero, 0x14($sp)
/* 0B0C */ lw     $t2, 0x0($t1)
/* 0B10 */ or     $a0, $s4, $zero
/* 0B14 */ or     $a2, $zero, $zero
/* 0B18 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0B1C */ or     $a3, $s3, $zero
/* 0B20 */ jalr   $t9
/* 0B24 */ nop
/* 0B28 */ lh     $t5, 0xE($s2)
/* 0B2C */ addiu  $s0, $s0, 0x1
/* 0B30 */ sll    $t3, $s0, 16
/* 0B34 */ sra    $s0, $t3, 16
/* 0B38 */ slt    $at, $s0, $t5
/* 0B3C */ bnez   $at, .LAF8
/* 0B40 */ lw     $gp, 0x38($sp)
/* 0B44 */ b      .LD40
/* 0B48 */ lw     $ra, 0x3C($sp)
.LB4C:
/* 0B4C */ lw     $s1, GOT_gDLL_partfx($gp)
/* 0B50 */ lh     $a1, 0xA($s2)
/* 0B54 */ addiu  $t6, $zero, -0x1
/* 0B58 */ lw     $t7, 0x0($s1)
/* 0B5C */ sw     $t6, 0x10($sp)
/* 0B60 */ sw     $zero, 0x14($sp)
/* 0B64 */ lw     $t8, 0x0($t7)
/* 0B68 */ or     $a0, $s4, $zero
/* 0B6C */ or     $a2, $zero, $zero
/* 0B70 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0B74 */ or     $a3, $s3, $zero
/* 0B78 */ jalr   $t9
/* 0B7C */ nop
/* 0B80 */ b      .LD3C
/* 0B84 */ lw     $gp, 0x38($sp)
.LB88:
/* 0B88 */ bne    $v1, $v0, .LC5C
/* 0B8C */ nop
/* 0B90 */ lh     $a0, 0xA($s2)
/* 0B94 */ lw     $t9, GOT_dllLoad($gp)
/* 0B98 */ addiu  $a1, $zero, 0x1
/* 0B9C */ addiu  $a0, $a0, 0x1000
/* 0BA0 */ andi   $t0, $a0, 0xFFFF
/* 0BA4 */ jalr   $t9
/* 0BA8 */ or     $a0, $t0, $zero
/* 0BAC */ lh     $v1, 0xE($s2)
/* 0BB0 */ lw     $gp, 0x38($sp)
/* 0BB4 */ or     $s1, $v0, $zero
/* 0BB8 */ blez   $v1, .LC18
/* 0BBC */ addiu  $t6, $zero, -0x1
/* 0BC0 */ blez   $v1, .LC44
/* 0BC4 */ or     $s0, $zero, $zero
.LBC8:
/* 0BC8 */ addiu  $t1, $zero, -0x1
/* 0BCC */ sw     $t1, 0x10($sp)
/* 0BD0 */ sw     $zero, 0x14($sp)
/* 0BD4 */ lw     $t2, 0x0($s1)
/* 0BD8 */ or     $a0, $s4, $zero
/* 0BDC */ or     $a1, $zero, $zero
/* 0BE0 */ lw     $t9, 0x4($t2)
/* 0BE4 */ or     $a2, $zero, $zero
/* 0BE8 */ or     $a3, $s3, $zero
/* 0BEC */ jalr   $t9
/* 0BF0 */ nop
/* 0BF4 */ lh     $t5, 0xE($s2)
/* 0BF8 */ addiu  $s0, $s0, 0x1
/* 0BFC */ sll    $t3, $s0, 16
/* 0C00 */ sra    $s0, $t3, 16
/* 0C04 */ slt    $at, $s0, $t5
/* 0C08 */ bnez   $at, .LBC8
/* 0C0C */ lw     $gp, 0x38($sp)
/* 0C10 */ b      .LC44
/* 0C14 */ nop
.LC18:
/* 0C18 */ sw     $t6, 0x10($sp)
/* 0C1C */ sw     $zero, 0x14($sp)
/* 0C20 */ lw     $t7, 0x0($s1)
/* 0C24 */ or     $a0, $s4, $zero
/* 0C28 */ or     $a1, $zero, $zero
/* 0C2C */ lw     $t9, 0x4($t7)
/* 0C30 */ or     $a2, $zero, $zero
/* 0C34 */ or     $a3, $s3, $zero
/* 0C38 */ jalr   $t9
/* 0C3C */ nop
/* 0C40 */ lw     $gp, 0x38($sp)
.LC44:
/* 0C44 */ lw     $t9, GOT_dllFree($gp)
/* 0C48 */ or     $a0, $s1, $zero
/* 0C4C */ jalr   $t9
/* 0C50 */ nop
/* 0C54 */ b      .LD3C
/* 0C58 */ lw     $gp, 0x38($sp)
.LC5C:
/* 0C5C */ bnel   $a0, $v0, .LD40
/* 0C60 */ lw     $ra, 0x3C($sp)
/* 0C64 */ lh     $a0, 0xA($s2)
/* 0C68 */ lw     $t9, GOT_dllLoad($gp)
/* 0C6C */ addiu  $a1, $zero, 0x1
/* 0C70 */ addiu  $a0, $a0, 0x2000
/* 0C74 */ andi   $t8, $a0, 0xFFFF
/* 0C78 */ jalr   $t9
/* 0C7C */ or     $a0, $t8, $zero
/* 0C80 */ lh     $v1, 0xE($s2)
/* 0C84 */ lw     $gp, 0x38($sp)
/* 0C88 */ or     $s1, $v0, $zero
/* 0C8C */ blez   $v1, .LCF4
/* 0C90 */ addiu  $t6, $zero, -0x1
/* 0C94 */ blez   $v1, .LD28
/* 0C98 */ or     $s0, $zero, $zero
.LC9C:
/* 0C9C */ addiu  $t0, $zero, -0x1
/* 0CA0 */ sw     $t0, 0x10($sp)
/* 0CA4 */ lh     $t1, 0xA($s2)
/* 0CA8 */ sw     $zero, 0x18($sp)
/* 0CAC */ or     $a0, $s4, $zero
/* 0CB0 */ sw     $t1, 0x14($sp)
/* 0CB4 */ lw     $t2, 0x0($s1)
/* 0CB8 */ or     $a1, $zero, $zero
/* 0CBC */ or     $a2, $zero, $zero
/* 0CC0 */ lw     $t9, 0x4($t2)
/* 0CC4 */ or     $a3, $s3, $zero
/* 0CC8 */ jalr   $t9
/* 0CCC */ nop
/* 0CD0 */ lh     $t5, 0xE($s2)
/* 0CD4 */ addiu  $s0, $s0, 0x1
/* 0CD8 */ sll    $t3, $s0, 16
/* 0CDC */ sra    $s0, $t3, 16
/* 0CE0 */ slt    $at, $s0, $t5
/* 0CE4 */ bnez   $at, .LC9C
/* 0CE8 */ lw     $gp, 0x38($sp)
/* 0CEC */ b      .LD28
/* 0CF0 */ nop
.LCF4:
/* 0CF4 */ sw     $t6, 0x10($sp)
/* 0CF8 */ lh     $t7, 0xA($s2)
/* 0CFC */ sw     $zero, 0x18($sp)
/* 0D00 */ or     $a0, $s4, $zero
/* 0D04 */ sw     $t7, 0x14($sp)
/* 0D08 */ lw     $t8, 0x0($s1)
/* 0D0C */ or     $a1, $zero, $zero
/* 0D10 */ or     $a2, $zero, $zero
/* 0D14 */ lw     $t9, 0x4($t8)
/* 0D18 */ or     $a3, $s3, $zero
/* 0D1C */ jalr   $t9
/* 0D20 */ nop
/* 0D24 */ lw     $gp, 0x38($sp)
.LD28:
/* 0D28 */ lw     $t9, GOT_dllFree($gp)
/* 0D2C */ or     $a0, $s1, $zero
/* 0D30 */ jalr   $t9
/* 0D34 */ nop
/* 0D38 */ lw     $gp, 0x38($sp)
.LD3C:
/* 0D3C */ lw     $ra, 0x3C($sp)
.LD40:
/* 0D40 */ lw     $s0, 0x24($sp)
/* 0D44 */ lw     $s1, 0x28($sp)
/* 0D48 */ lw     $s2, 0x2C($sp)
/* 0D4C */ lw     $s3, 0x30($sp)
/* 0D50 */ lw     $s4, 0x34($sp)
/* 0D54 */ jr     $ra
/* 0D58 */ addiu  $sp, $sp, 0x78
/* 0D5C */ nop

dll_rodata
ro_0:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
