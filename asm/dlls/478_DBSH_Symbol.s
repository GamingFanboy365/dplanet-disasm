# DLL 478 (id 0x810D): DBSH_Symbol (objects: DBSH_Symbol)
# text 0xE40, rodata 0x20, data 0x10, bss 0x10
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DBSH_Symbol_ctor
dll_dtor   DBSH_Symbol_dtor
dll_export DBSH_Symbol_setup  # 0
dll_export DBSH_Symbol_control  # 1
dll_export DBSH_Symbol_update  # 2
dll_export DBSH_Symbol_print  # 3
dll_export DBSH_Symbol_free  # 4
dll_export DBSH_Symbol_getModelFlags  # 5
dll_export DBSH_Symbol_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import bitTableSet, 0x14
got_import D_8008C950, 0x18
got_import gDLL_animseq, 0x1C
got_import timerStart, 0x20
got_import timerPlaySound, 0x24
got_import gDLL_amsfx, 0x28
got_import D_8008C958, 0x2C
got_import gDLL_partfx, 0x30
got_import objDrawModel, 0x34
got_import timerStop, 0x38
got_import objGetPlayer, 0x3C
got_import objGetList, 0x40
got_import joyGetReleasedAt, 0x44
got_import mathRnd, 0x48
got_import objSetAnim, 0x4C
got_import objAdvanceAnim, 0x50
dll_gp_relocs
    .word DBSH_Symbol_setup
    .word DBSH_Symbol_control
    .word DBSH_Symbol_print
    .word DBSH_Symbol_free
    .word DBSH_Symbol_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel DBSH_Symbol_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBSH_Symbol_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBSH_Symbol_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ mtc1   $zero, $f0
/* 0028 */ sw     $a1, 0x4($sp)
/* 002C */ sw     $a2, 0x8($sp)
/* 0030 */ lw     $v0, 0xB8($a0)
/* 0034 */ lui    $at, 0x4248
/* 0038 */ mtc1   $at, $f8
/* 003C */ swc1   $f0, 0x4($v0)
/* 0040 */ swc1   $f0, 0x8($v0)
/* 0044 */ sw     $zero, 0x10($v0)
/* 0048 */ lwc1   $f4, 0x10($a0)
/* 004C */ lui    $at, 0x3E80
/* 0050 */ mtc1   $at, $f16
/* 0054 */ swc1   $f4, 0xC($v0)
/* 0058 */ lwc1   $f6, 0x10($a0)
/* 005C */ lw     $t6, GOT_text($gp)
/* 0060 */ sub.s  $f10, $f6, $f8
/* 0064 */ addiu  $t6, $t6, %lo(DBSH_Symbol_seqCallback)
/* 0068 */ swc1   $f10, 0x10($a0)
/* 006C */ sh     $zero, 0x1C($v0)
/* 0070 */ sh     $zero, 0x1A($v0)
/* 0074 */ sh     $zero, 0x1E($v0)
/* 0078 */ swc1   $f16, 0x8($a0)
/* 007C */ sw     $zero, 0x0($v0)
/* 0080 */ sw     $zero, 0x24($v0)
/* 0084 */ sb     $zero, 0x28($v0)
/* 0088 */ sw     $t6, 0xBC($a0)
/* 008C */ jr     $ra
/* 0090 */ nop

# export 1
glabel DBSH_Symbol_control
/* 0094 */ lui    $gp, 0x0
/* 0098 */ ori    $gp, $gp, 0x0
/* 009C */ nop
/* 00A0 */ addiu  $sp, $sp, -0x38
/* 00A4 */ sw     $s0, 0x24($sp)
/* 00A8 */ or     $s0, $a0, $zero
/* 00AC */ sw     $ra, 0x2C($sp)
/* 00B0 */ sw     $gp, 0x28($sp)
/* 00B4 */ lw     $t9, GOT_bitTableGet($gp)
/* 00B8 */ lw     $v1, 0xB8($s0)
/* 00BC */ addiu  $a0, $zero, 0x16A
/* 00C0 */ jalr   $t9
/* 00C4 */ sw     $v1, 0x34($sp)
/* 00C8 */ lw     $gp, 0x28($sp)
/* 00CC */ bnez   $v0, .L110
/* 00D0 */ lw     $v1, 0x34($sp)
/* 00D4 */ addiu  $t6, $zero, 0xFA0
/* 00D8 */ sh     $t6, 0x20($v1)
/* 00DC */ sh     $zero, 0x1C($v1)
/* 00E0 */ sw     $zero, 0x0($v1)
/* 00E4 */ lw     $t9, GOT_bitTableSet($gp)
/* 00E8 */ addiu  $a0, $zero, 0x16C
/* 00EC */ or     $a1, $zero, $zero
/* 00F0 */ jalr   $t9
/* 00F4 */ nop
/* 00F8 */ lw     $gp, 0x28($sp)
/* 00FC */ lw     $at, GOT_data($gp)
/* 0100 */ sw     $zero, %lo(data_0)($at)
/* 0104 */ lw     $at, GOT_data($gp)
/* 0108 */ b      .L5E4
/* 010C */ sw     $zero, %lo(data_4)($at)
.L110:
/* 0110 */ lh     $v0, 0x1A($v1)
/* 0114 */ beql   $v0, $zero, .L144
/* 0118 */ lh     $v0, 0x1C($v1)
/* 011C */ lw     $t7, GOT_D_8008C950($gp)
/* 0120 */ lbu    $t7, 0x0($t7)
/* 0124 */ subu   $t8, $v0, $t7
/* 0128 */ sh     $t8, 0x1A($v1)
/* 012C */ lh     $t9, 0x1A($v1)
/* 0130 */ bgtzl  $t9, .L5E8
/* 0134 */ lw     $ra, 0x2C($sp)
/* 0138 */ b      .L5E4
/* 013C */ sh     $zero, 0x1A($v1)
/* 0140 */ lh     $v0, 0x1C($v1)
.L144:
/* 0144 */ addiu  $t0, $zero, 0xA
/* 0148 */ addiu  $t1, $zero, 0x1
/* 014C */ bnez   $v0, .L160
/* 0150 */ addiu  $at, $zero, 0x2
/* 0154 */ sh     $t0, 0x1E($v1)
/* 0158 */ b      .L5E4
/* 015C */ sh     $t1, 0x1C($v1)
.L160:
/* 0160 */ bne    $v0, $at, .L1D4
/* 0164 */ addiu  $t2, $zero, 0x3
/* 0168 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 016C */ addiu  $t3, $zero, 0x14
/* 0170 */ sh     $t2, 0x1C($v1)
/* 0174 */ sh     $t3, 0x1A($v1)
/* 0178 */ lw     $t4, 0x0($t4)
/* 017C */ sw     $v1, 0x34($sp)
/* 0180 */ or     $a0, $zero, $zero
/* 0184 */ lw     $t5, 0x0($t4)
/* 0188 */ or     $a1, $s0, $zero
/* 018C */ addiu  $a2, $zero, -0x1
/* 0190 */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 0194 */ jalr   $t9
/* 0198 */ nop
/* 019C */ lw     $v1, 0x34($sp)
/* 01A0 */ lw     $gp, 0x28($sp)
/* 01A4 */ addiu  $a0, $zero, 0x1D
/* 01A8 */ sw     $v0, 0x14($v1)
/* 01AC */ lw     $t9, GOT_timerStart($gp)
/* 01B0 */ addiu  $a1, $zero, 0x42
/* 01B4 */ jalr   $t9
/* 01B8 */ nop
/* 01BC */ lw     $gp, 0x28($sp)
/* 01C0 */ lw     $t9, GOT_timerPlaySound($gp)
/* 01C4 */ jalr   $t9
/* 01C8 */ nop
/* 01CC */ b      .L5E4
/* 01D0 */ lw     $gp, 0x28($sp)
.L1D4:
/* 01D4 */ addiu  $at, $zero, 0x1
/* 01D8 */ bnel   $v0, $at, .L394
/* 01DC */ addiu  $at, $zero, 0x3
/* 01E0 */ lw     $t6, GOT_data($gp)
/* 01E4 */ lbu    $t6, %lo(data_8)($t6)
/* 01E8 */ beql   $t6, $zero, .L23C
/* 01EC */ lwc1   $f0, 0x10($s0)
/* 01F0 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 01F4 */ lw     $at, GOT_data($gp)
/* 01F8 */ sw     $zero, 0x10($sp)
/* 01FC */ lw     $t7, 0x0($t7)
/* 0200 */ sw     $zero, 0x14($sp)
/* 0204 */ sw     $zero, 0x18($sp)
/* 0208 */ sw     $v1, 0x34($sp)
/* 020C */ sb     $zero, %lo(data_8)($at)
/* 0210 */ lw     $t8, 0x0($t7)
/* 0214 */ or     $a0, $zero, $zero
/* 0218 */ addiu  $a1, $zero, 0x358
/* 021C */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0220 */ addiu  $a2, $zero, 0x7F
/* 0224 */ or     $a3, $zero, $zero
/* 0228 */ jalr   $t9
/* 022C */ nop
/* 0230 */ lw     $gp, 0x28($sp)
/* 0234 */ lw     $v1, 0x34($sp)
/* 0238 */ lwc1   $f0, 0x10($s0)
.L23C:
/* 023C */ lwc1   $f4, 0xC($v1)
/* 0240 */ lui    $at, 0x3F00
/* 0244 */ addiu  $t0, $zero, 0x2
/* 0248 */ c.lt.s $f0, $f4
/* 024C */ addiu  $t1, $zero, 0x14
/* 0250 */ addiu  $t2, $zero, 0x1
/* 0254 */ bc1f   .L278
/* 0258 */ nop
/* 025C */ mtc1   $at, $f6
/* 0260 */ lw     $at, GOT_D_8008C958($gp)
/* 0264 */ lwc1   $f8, 0x0($at)
/* 0268 */ mul.s  $f10, $f6, $f8
/* 026C */ add.s  $f16, $f0, $f10
/* 0270 */ b      .L288
/* 0274 */ swc1   $f16, 0x10($s0)
.L278:
/* 0278 */ lw     $at, GOT_data($gp)
/* 027C */ sh     $t0, 0x1C($v1)
/* 0280 */ sh     $t1, 0x1A($v1)
/* 0284 */ sb     $t2, %lo(data_8)($at)
.L288:
/* 0288 */ lw     $t4, GOT_D_8008C950($gp)
/* 028C */ lh     $t3, 0x1E($v1)
/* 0290 */ lbu    $t4, 0x0($t4)
/* 0294 */ subu   $t5, $t3, $t4
/* 0298 */ sh     $t5, 0x1E($v1)
/* 029C */ lh     $t6, 0x1E($v1)
/* 02A0 */ slti   $at, $t6, 0xB
/* 02A4 */ beql   $at, $zero, .L5E8
/* 02A8 */ lw     $ra, 0x2C($sp)
/* 02AC */ lw     $t8, GOT_gDLL_partfx($gp)
/* 02B0 */ addiu  $t7, $zero, -0x1
/* 02B4 */ sw     $t7, 0x10($sp)
/* 02B8 */ lw     $t8, 0x0($t8)
/* 02BC */ sw     $zero, 0x14($sp)
/* 02C0 */ or     $a0, $s0, $zero
/* 02C4 */ lw     $t9, 0x0($t8)
/* 02C8 */ addiu  $a1, $zero, 0x279
/* 02CC */ or     $a2, $zero, $zero
/* 02D0 */ lw     $t9, 0x8($t9)  # gDLL_partfx[1]
/* 02D4 */ or     $a3, $zero, $zero
/* 02D8 */ jalr   $t9
/* 02DC */ nop
/* 02E0 */ lw     $gp, 0x28($sp)
/* 02E4 */ addiu  $t0, $zero, -0x1
/* 02E8 */ sw     $t0, 0x10($sp)
/* 02EC */ lw     $t1, GOT_gDLL_partfx($gp)
/* 02F0 */ sw     $zero, 0x14($sp)
/* 02F4 */ or     $a0, $s0, $zero
/* 02F8 */ lw     $t1, 0x0($t1)
/* 02FC */ addiu  $a1, $zero, 0x279
/* 0300 */ or     $a2, $zero, $zero
/* 0304 */ lw     $t2, 0x0($t1)
/* 0308 */ or     $a3, $zero, $zero
/* 030C */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0310 */ jalr   $t9
/* 0314 */ nop
/* 0318 */ lw     $gp, 0x28($sp)
/* 031C */ addiu  $t3, $zero, -0x1
/* 0320 */ sw     $t3, 0x10($sp)
/* 0324 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 0328 */ sw     $zero, 0x14($sp)
/* 032C */ or     $a0, $s0, $zero
/* 0330 */ lw     $t4, 0x0($t4)
/* 0334 */ addiu  $a1, $zero, 0x279
/* 0338 */ or     $a2, $zero, $zero
/* 033C */ lw     $t5, 0x0($t4)
/* 0340 */ or     $a3, $zero, $zero
/* 0344 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 0348 */ jalr   $t9
/* 034C */ nop
/* 0350 */ lw     $gp, 0x28($sp)
/* 0354 */ addiu  $t6, $zero, -0x1
/* 0358 */ sw     $t6, 0x10($sp)
/* 035C */ lw     $t7, GOT_gDLL_partfx($gp)
/* 0360 */ sw     $zero, 0x14($sp)
/* 0364 */ or     $a0, $s0, $zero
/* 0368 */ lw     $t7, 0x0($t7)
/* 036C */ addiu  $a1, $zero, 0x279
/* 0370 */ or     $a2, $zero, $zero
/* 0374 */ lw     $t8, 0x0($t7)
/* 0378 */ or     $a3, $zero, $zero
/* 037C */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0380 */ jalr   $t9
/* 0384 */ nop
/* 0388 */ b      .L5E4
/* 038C */ lw     $gp, 0x28($sp)
/* 0390 */ addiu  $at, $zero, 0x3
.L394:
/* 0394 */ bnel   $v0, $at, .L5E8
/* 0398 */ lw     $ra, 0x2C($sp)
/* 039C */ lw     $t0, GOT_data($gp)
/* 03A0 */ lui    $at, 0x4248
/* 03A4 */ lbu    $t0, %lo(data_8)($t0)
/* 03A8 */ beql   $t0, $zero, .L3F8
/* 03AC */ mtc1   $at, $f12
/* 03B0 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 03B4 */ lw     $at, GOT_data($gp)
/* 03B8 */ sw     $zero, 0x10($sp)
/* 03BC */ lw     $t1, 0x0($t1)
/* 03C0 */ sw     $zero, 0x14($sp)
/* 03C4 */ sw     $zero, 0x18($sp)
/* 03C8 */ sb     $zero, %lo(data_8)($at)
/* 03CC */ lw     $t2, 0x0($t1)
/* 03D0 */ or     $a0, $zero, $zero
/* 03D4 */ addiu  $a1, $zero, 0x358
/* 03D8 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 03DC */ addiu  $a2, $zero, 0x7F
/* 03E0 */ or     $a3, $zero, $zero
/* 03E4 */ jalr   $t9
/* 03E8 */ nop
/* 03EC */ b      .L5E4
/* 03F0 */ lw     $gp, 0x28($sp)
/* 03F4 */ mtc1   $at, $f12
.L3F8:
/* 03F8 */ lwc1   $f18, 0xC($v1)
/* 03FC */ lwc1   $f0, 0x10($s0)
/* 0400 */ lui    $at, 0x3F00
/* 0404 */ sub.s  $f4, $f18, $f12
/* 0408 */ c.lt.s $f4, $f0
/* 040C */ nop
/* 0410 */ bc1fl  .L5E8
/* 0414 */ lw     $ra, 0x2C($sp)
/* 0418 */ mtc1   $at, $f6
/* 041C */ lw     $at, GOT_D_8008C958($gp)
/* 0420 */ lwc1   $f8, 0x0($at)
/* 0424 */ mul.s  $f10, $f6, $f8
/* 0428 */ sub.s  $f16, $f0, $f10
/* 042C */ swc1   $f16, 0x10($s0)
/* 0430 */ lwc1   $f18, 0xC($v1)
/* 0434 */ lwc1   $f0, 0x10($s0)
/* 0438 */ sub.s  $f2, $f18, $f12
/* 043C */ c.le.s $f0, $f2
/* 0440 */ nop
/* 0444 */ bc1fl  .L47C
/* 0448 */ c.le.s $f0, $f2
/* 044C */ lh     $t3, 0x20($v1)
/* 0450 */ bgtzl  $t3, .L47C
/* 0454 */ c.le.s $f0, $f2
/* 0458 */ lw     $t9, GOT_bitTableSet($gp)
/* 045C */ addiu  $a0, $zero, 0x16C
/* 0460 */ addiu  $a1, $zero, 0x1
/* 0464 */ jalr   $t9
/* 0468 */ sw     $v1, 0x34($sp)
/* 046C */ lw     $gp, 0x28($sp)
/* 0470 */ b      .L4A4
/* 0474 */ lw     $v1, 0x34($sp)
/* 0478 */ c.le.s $f0, $f2
.L47C:
/* 047C */ nop
/* 0480 */ bc1f   .L4A4
/* 0484 */ nop
/* 0488 */ lw     $t9, GOT_bitTableSet($gp)
/* 048C */ addiu  $a0, $zero, 0x16B
/* 0490 */ addiu  $a1, $zero, 0x1
/* 0494 */ jalr   $t9
/* 0498 */ sw     $v1, 0x34($sp)
/* 049C */ lw     $gp, 0x28($sp)
/* 04A0 */ lw     $v1, 0x34($sp)
.L4A4:
/* 04A4 */ lw     $t5, GOT_D_8008C950($gp)
/* 04A8 */ lh     $t4, 0x1E($v1)
/* 04AC */ lbu    $t5, 0x0($t5)
/* 04B0 */ subu   $t6, $t4, $t5
/* 04B4 */ sh     $t6, 0x1E($v1)
/* 04B8 */ lh     $t7, 0x1E($v1)
/* 04BC */ slti   $at, $t7, 0xB
/* 04C0 */ beql   $at, $zero, .L5B4
/* 04C4 */ lw     $a0, 0x24($v1)
/* 04C8 */ lw     $t0, GOT_gDLL_partfx($gp)
/* 04CC */ addiu  $t8, $zero, -0x1
/* 04D0 */ sw     $t8, 0x10($sp)
/* 04D4 */ lw     $t0, 0x0($t0)
/* 04D8 */ sw     $zero, 0x14($sp)
/* 04DC */ sw     $v1, 0x34($sp)
/* 04E0 */ lw     $t1, 0x0($t0)
/* 04E4 */ or     $a0, $s0, $zero
/* 04E8 */ addiu  $a1, $zero, 0x279
/* 04EC */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 04F0 */ or     $a2, $zero, $zero
/* 04F4 */ or     $a3, $zero, $zero
/* 04F8 */ jalr   $t9
/* 04FC */ nop
/* 0500 */ lw     $gp, 0x28($sp)
/* 0504 */ addiu  $t2, $zero, -0x1
/* 0508 */ sw     $t2, 0x10($sp)
/* 050C */ lw     $t3, GOT_gDLL_partfx($gp)
/* 0510 */ sw     $zero, 0x14($sp)
/* 0514 */ or     $a0, $s0, $zero
/* 0518 */ lw     $t3, 0x0($t3)
/* 051C */ addiu  $a1, $zero, 0x279
/* 0520 */ or     $a2, $zero, $zero
/* 0524 */ lw     $t4, 0x0($t3)
/* 0528 */ or     $a3, $zero, $zero
/* 052C */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 0530 */ jalr   $t9
/* 0534 */ nop
/* 0538 */ lw     $gp, 0x28($sp)
/* 053C */ addiu  $t5, $zero, -0x1
/* 0540 */ sw     $t5, 0x10($sp)
/* 0544 */ lw     $t6, GOT_gDLL_partfx($gp)
/* 0548 */ sw     $zero, 0x14($sp)
/* 054C */ or     $a0, $s0, $zero
/* 0550 */ lw     $t6, 0x0($t6)
/* 0554 */ addiu  $a1, $zero, 0x279
/* 0558 */ or     $a2, $zero, $zero
/* 055C */ lw     $t7, 0x0($t6)
/* 0560 */ or     $a3, $zero, $zero
/* 0564 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 0568 */ jalr   $t9
/* 056C */ nop
/* 0570 */ lw     $gp, 0x28($sp)
/* 0574 */ addiu  $t8, $zero, -0x1
/* 0578 */ sw     $t8, 0x10($sp)
/* 057C */ lw     $t0, GOT_gDLL_partfx($gp)
/* 0580 */ sw     $zero, 0x14($sp)
/* 0584 */ or     $a0, $s0, $zero
/* 0588 */ lw     $t0, 0x0($t0)
/* 058C */ addiu  $a1, $zero, 0x279
/* 0590 */ or     $a2, $zero, $zero
/* 0594 */ lw     $t1, 0x0($t0)
/* 0598 */ or     $a3, $zero, $zero
/* 059C */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 05A0 */ jalr   $t9
/* 05A4 */ nop
/* 05A8 */ lw     $gp, 0x28($sp)
/* 05AC */ lw     $v1, 0x34($sp)
/* 05B0 */ lw     $a0, 0x24($v1)
.L5B4:
/* 05B4 */ beql   $a0, $zero, .L5E8
/* 05B8 */ lw     $ra, 0x2C($sp)
/* 05BC */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 05C0 */ sw     $v1, 0x34($sp)
/* 05C4 */ lw     $t2, 0x0($t2)
/* 05C8 */ lw     $t3, 0x0($t2)
/* 05CC */ lw     $t9, 0x1C($t3)  # gDLL_amsfx[6]
/* 05D0 */ jalr   $t9
/* 05D4 */ nop
/* 05D8 */ lw     $v1, 0x34($sp)
/* 05DC */ lw     $gp, 0x28($sp)
/* 05E0 */ sw     $zero, 0x24($v1)
.L5E4:
/* 05E4 */ lw     $ra, 0x2C($sp)
.L5E8:
/* 05E8 */ lw     $s0, 0x24($sp)
/* 05EC */ addiu  $sp, $sp, 0x38
/* 05F0 */ jr     $ra
/* 05F4 */ nop

# export 2
glabel DBSH_Symbol_update
/* 05F8 */ sw     $a0, 0x0($sp)
/* 05FC */ jr     $ra
/* 0600 */ nop

# export 3
glabel DBSH_Symbol_print
/* 0604 */ lui    $gp, 0x0
/* 0608 */ ori    $gp, $gp, 0x0
/* 060C */ nop
/* 0610 */ addiu  $sp, $sp, -0x28
/* 0614 */ sw     $ra, 0x24($sp)
/* 0618 */ sw     $gp, 0x20($sp)
/* 061C */ lw     $t9, GOT_objDrawModel($gp)
/* 0620 */ lw     $t6, 0x38($sp)
/* 0624 */ lui    $at, 0x3F80
/* 0628 */ mtc1   $at, $f18
/* 062C */ sw     $t6, 0x10($sp)
/* 0630 */ jalr   $t9
/* 0634 */ swc1   $f18, 0x14($sp)
/* 0638 */ lw     $gp, 0x20($sp)
/* 063C */ lw     $ra, 0x24($sp)
/* 0640 */ addiu  $sp, $sp, 0x28
/* 0644 */ jr     $ra
/* 0648 */ nop

# export 4
glabel DBSH_Symbol_free
/* 064C */ lui    $gp, 0x0
/* 0650 */ ori    $gp, $gp, 0x0
/* 0654 */ nop
/* 0658 */ addiu  $sp, $sp, -0x20
/* 065C */ sw     $ra, 0x1C($sp)
/* 0660 */ sw     $gp, 0x18($sp)
/* 0664 */ sw     $a0, 0x20($sp)
/* 0668 */ sw     $a1, 0x24($sp)
/* 066C */ lw     $t9, GOT_timerStop($gp)
/* 0670 */ jalr   $t9
/* 0674 */ nop
/* 0678 */ lw     $gp, 0x18($sp)
/* 067C */ lw     $ra, 0x1C($sp)
/* 0680 */ addiu  $sp, $sp, 0x20
/* 0684 */ jr     $ra
/* 0688 */ nop

# export 5
glabel DBSH_Symbol_getModelFlags
/* 068C */ sw     $a0, 0x0($sp)
/* 0690 */ or     $v0, $zero, $zero
/* 0694 */ jr     $ra
/* 0698 */ nop

# export 6
glabel DBSH_Symbol_getStateSize
/* 069C */ sw     $a0, 0x0($sp)
/* 06A0 */ sw     $a1, 0x4($sp)
/* 06A4 */ addiu  $v0, $zero, 0x2C
/* 06A8 */ jr     $ra
/* 06AC */ nop

# Test of strength: hammering A pushes the symbol forward against Krystal's double, against a timer.
glabel DBSH_Symbol_seqCallback
/* 06B0 */ lui    $gp, 0x0
/* 06B4 */ ori    $gp, $gp, 0x0
/* 06B8 */ nop
/* 06BC */ addiu  $sp, $sp, -0x98
/* 06C0 */ sw     $s3, 0x50($sp)
/* 06C4 */ sw     $s0, 0x44($sp)
/* 06C8 */ or     $s0, $a2, $zero
/* 06CC */ or     $s3, $a0, $zero
/* 06D0 */ sw     $ra, 0x6C($sp)
/* 06D4 */ sw     $fp, 0x68($sp)
/* 06D8 */ sw     $gp, 0x64($sp)
/* 06DC */ sw     $s7, 0x60($sp)
/* 06E0 */ sw     $s6, 0x5C($sp)
/* 06E4 */ sw     $s5, 0x58($sp)
/* 06E8 */ sw     $s4, 0x54($sp)
/* 06EC */ sw     $s2, 0x4C($sp)
/* 06F0 */ sw     $s1, 0x48($sp)
/* 06F4 */ sdc1   $f26, 0x38($sp)
/* 06F8 */ sdc1   $f24, 0x30($sp)
/* 06FC */ sdc1   $f22, 0x28($sp)
/* 0700 */ sdc1   $f20, 0x20($sp)
/* 0704 */ sw     $a1, 0x9C($sp)
/* 0708 */ sw     $a3, 0xA4($sp)
/* 070C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0710 */ lw     $s1, 0xB8($s3)
/* 0714 */ jalr   $t9
/* 0718 */ nop
/* 071C */ lbu    $v1, 0x98($s0)
/* 0720 */ lw     $gp, 0x64($sp)
/* 0724 */ addiu  $t6, $zero, -0x1
/* 0728 */ or     $s6, $v0, $zero
/* 072C */ sh     $t6, 0x7A($s0)
/* 0730 */ sb     $zero, 0x62($s0)
/* 0734 */ blez   $v1, .L76C
/* 0738 */ or     $s2, $zero, $zero
/* 073C */ or     $v0, $s0, $zero
/* 0740 */ addiu  $fp, $zero, 0x1
/* 0744 */ addiu  $a0, $zero, 0x1
.L748:
/* 0748 */ lbu    $t7, 0x8E($v0)
/* 074C */ addiu  $s2, $s2, 0x1
/* 0750 */ bnel   $fp, $t7, .L764
/* 0754 */ slt    $at, $s2, $v1
/* 0758 */ sb     $a0, 0x28($s1)
/* 075C */ lbu    $v1, 0x98($s0)
/* 0760 */ slt    $at, $s2, $v1
.L764:
/* 0764 */ bnez   $at, .L748
/* 0768 */ addiu  $v0, $v0, 0x1
.L76C:
/* 076C */ lbu    $t8, 0x28($s1)
/* 0770 */ addiu  $fp, $zero, 0x1
/* 0774 */ bnez   $t8, .L784
/* 0778 */ nop
/* 077C */ b      .LDF4
/* 0780 */ or     $v0, $zero, $zero
.L784:
/* 0784 */ lw     $s0, GOT_gDLL_partfx($gp)
/* 0788 */ addiu  $t9, $zero, -0x1
/* 078C */ sw     $t9, 0x10($sp)
/* 0790 */ lw     $t0, 0x0($s0)
/* 0794 */ sw     $zero, 0x14($sp)
/* 0798 */ or     $a0, $s3, $zero
/* 079C */ lw     $t1, 0x0($t0)
/* 07A0 */ addiu  $a1, $zero, 0x27A
/* 07A4 */ or     $a2, $zero, $zero
/* 07A8 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 07AC */ or     $a3, $zero, $zero
/* 07B0 */ or     $s2, $zero, $zero
/* 07B4 */ jalr   $t9
/* 07B8 */ nop
/* 07BC */ lw     $t3, 0x0($s0)
/* 07C0 */ addiu  $t2, $zero, -0x1
/* 07C4 */ sw     $t2, 0x10($sp)
/* 07C8 */ sw     $zero, 0x14($sp)
/* 07CC */ lw     $t4, 0x0($t3)
/* 07D0 */ lw     $gp, 0x64($sp)
/* 07D4 */ or     $a0, $s3, $zero
/* 07D8 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 07DC */ addiu  $a1, $zero, 0x27A
/* 07E0 */ or     $a2, $zero, $zero
/* 07E4 */ jalr   $t9
/* 07E8 */ or     $a3, $zero, $zero
/* 07EC */ lw     $t5, 0x24($s1)
/* 07F0 */ lw     $gp, 0x64($sp)
/* 07F4 */ bnel   $t5, $zero, .L860
/* 07F8 */ lw     $t1, 0x0($s1)
/* 07FC */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0800 */ sw     $zero, 0x10($sp)
/* 0804 */ sw     $zero, 0x14($sp)
/* 0808 */ lw     $t6, 0x0($t6)
/* 080C */ sw     $zero, 0x18($sp)
/* 0810 */ or     $a0, $s3, $zero
/* 0814 */ lw     $t7, 0x0($t6)
/* 0818 */ addiu  $a1, $zero, 0x357
/* 081C */ addiu  $a2, $zero, 0x7F
/* 0820 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0824 */ addiu  $a3, $s1, 0x24
/* 0828 */ jalr   $t9
/* 082C */ nop
/* 0830 */ lw     $gp, 0x64($sp)
/* 0834 */ lui    $a1, 0x3F4C
/* 0838 */ ori    $a1, $a1, 0xCCCD
/* 083C */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0840 */ lw     $a0, 0x24($s1)
/* 0844 */ lw     $t8, 0x0($t8)
/* 0848 */ lw     $t0, 0x0($t8)
/* 084C */ lw     $t9, 0x18($t0)  # gDLL_amsfx[5]
/* 0850 */ jalr   $t9
/* 0854 */ nop
/* 0858 */ lw     $gp, 0x64($sp)
/* 085C */ lw     $t1, 0x0($s1)
.L860:
/* 0860 */ bnez   $t1, .L8D4
/* 0864 */ nop
/* 0868 */ lw     $t9, GOT_objGetList($gp)
/* 086C */ addiu  $a0, $sp, 0x84
/* 0870 */ addiu  $a1, $sp, 0x80
/* 0874 */ jalr   $t9
/* 0878 */ nop
/* 087C */ lw     $v1, 0x84($sp)
/* 0880 */ lw     $t2, 0x80($sp)
/* 0884 */ lw     $gp, 0x64($sp)
/* 0888 */ addiu  $a0, $zero, 0x20F
/* 088C */ slt    $at, $v1, $t2
/* 0890 */ beqz   $at, .L8D4
/* 0894 */ nop
/* 0898 */ lw     $t3, 0x84($sp)
.L89C:
/* 089C */ sll    $t4, $t3, 2
/* 08A0 */ addu   $t5, $v0, $t4
/* 08A4 */ lw     $t6, 0x0($t5)
/* 08A8 */ sw     $t6, 0x0($s1)
/* 08AC */ lh     $t8, 0x46($t6)
/* 08B0 */ lw     $v1, 0x84($sp)
/* 08B4 */ beq    $a0, $t8, .L8D4
/* 08B8 */ nop
/* 08BC */ lw     $t0, 0x80($sp)
/* 08C0 */ addiu  $v1, $v1, 0x1
/* 08C4 */ sw     $v1, 0x84($sp)
/* 08C8 */ slt    $at, $v1, $t0
/* 08CC */ bnel   $at, $zero, .L89C
/* 08D0 */ lw     $t3, 0x84($sp)
.L8D4:
/* 08D4 */ lw     $s7, GOT_D_8008C958($gp)
/* 08D8 */ lh     $t9, 0x20($s1)
/* 08DC */ lw     $t6, GOT_D_8008C950($gp)
/* 08E0 */ lwc1   $f4, 0x0($s7)
/* 08E4 */ lui    $at, 0x3F80
/* 08E8 */ trunc.w.s $f6, $f4
/* 08EC */ mfc1   $t4, $f6
/* 08F0 */ nop
/* 08F4 */ subu   $t5, $t9, $t4
/* 08F8 */ sh     $t5, 0x20($s1)
/* 08FC */ lbu    $t6, 0x0($t6)
/* 0900 */ blezl  $t6, .LDAC
/* 0904 */ lw     $t1, 0x10($s1)
/* 0908 */ mtc1   $at, $f26
/* 090C */ lui    $at, 0x42A0
/* 0910 */ mtc1   $at, $f24
/* 0914 */ lw     $at, GOT_ro($gp)
/* 0918 */ lw     $s4, GOT_data($gp)
/* 091C */ lw     $s3, GOT_data($gp)
/* 0920 */ mtc1   $zero, $f20
/* 0924 */ lw     $s5, GOT_gDLL_animseq($gp)
/* 0928 */ lwc1   $f22, %lo(ro_0)($at)
/* 092C */ addiu  $s4, $s4, %lo(data_4)
/* 0930 */ addiu  $s3, $s3, %lo(data_0)
/* 0934 */ lw     $t7, 0x0($s1)
.L938:
/* 0938 */ bnel   $t7, $zero, .L94C
/* 093C */ lh     $t8, 0x20($s1)
/* 0940 */ b      .LDF4
/* 0944 */ or     $v0, $zero, $zero
/* 0948 */ lh     $t8, 0x20($s1)
.L94C:
/* 094C */ bgtz   $t8, .L980
/* 0950 */ nop
/* 0954 */ lw     $t0, 0x0($s5)
/* 0958 */ lw     $a0, 0x14($s1)
/* 095C */ lw     $t1, 0x0($t0)
/* 0960 */ lw     $t9, 0x4C($t1)  # gDLL_animseq[18]
/* 0964 */ jalr   $t9
/* 0968 */ nop
/* 096C */ lw     $gp, 0x64($sp)
/* 0970 */ lw     $t9, GOT_timerStop($gp)
/* 0974 */ jalr   $t9
/* 0978 */ nop
/* 097C */ lw     $gp, 0x64($sp)
.L980:
/* 0980 */ lw     $t9, GOT_joyGetReleasedAt($gp)
/* 0984 */ or     $a0, $zero, $zero
/* 0988 */ or     $a1, $s2, $zero
/* 098C */ jalr   $t9
/* 0990 */ nop
/* 0994 */ andi   $t2, $v0, 0x8000
/* 0998 */ beqz   $t2, .LA28
/* 099C */ lw     $gp, 0x64($sp)
/* 09A0 */ lw     $at, GOT_ro($gp)
/* 09A4 */ lwc1   $f8, 0x8($s1)
/* 09A8 */ or     $a0, $zero, $zero
/* 09AC */ lwc1   $f10, %lo(ro_4)($at)
/* 09B0 */ addiu  $a1, $zero, 0x14
/* 09B4 */ add.s  $f16, $f8, $f10
/* 09B8 */ swc1   $f16, 0x8($s1)
/* 09BC */ lw     $t9, GOT_mathRnd($gp)
/* 09C0 */ jalr   $t9
/* 09C4 */ nop
/* 09C8 */ bnez   $v0, .LA28
/* 09CC */ lw     $gp, 0x64($sp)
/* 09D0 */ lw     $t9, GOT_mathRnd($gp)
/* 09D4 */ or     $a0, $zero, $zero
/* 09D8 */ addiu  $a1, $zero, 0x2
/* 09DC */ jalr   $t9
/* 09E0 */ nop
/* 09E4 */ lw     $gp, 0x64($sp)
/* 09E8 */ sw     $zero, 0x10($sp)
/* 09EC */ sw     $zero, 0x14($sp)
/* 09F0 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 09F4 */ sw     $zero, 0x18($sp)
/* 09F8 */ addiu  $a1, $v0, 0x710
/* 09FC */ lw     $t4, 0x0($t4)
/* 0A00 */ andi   $t3, $a1, 0xFFFF
/* 0A04 */ or     $a1, $t3, $zero
/* 0A08 */ lw     $t5, 0x0($t4)
/* 0A0C */ or     $a0, $zero, $zero
/* 0A10 */ addiu  $a2, $zero, 0x1E
/* 0A14 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 0A18 */ or     $a3, $zero, $zero
/* 0A1C */ jalr   $t9
/* 0A20 */ nop
/* 0A24 */ lw     $gp, 0x64($sp)
.LA28:
/* 0A28 */ lwc1   $f18, 0x8($s1)
/* 0A2C */ c.lt.s $f24, $f18
/* 0A30 */ nop
/* 0A34 */ bc1fl  .LA44
/* 0A38 */ lw     $s0, 0x10($s1)
/* 0A3C */ swc1   $f24, 0x8($s1)
/* 0A40 */ lw     $s0, 0x10($s1)
.LA44:
/* 0A44 */ slti   $at, $s0, 0x7EF5
/* 0A48 */ beql   $at, $zero, .LA7C
/* 0A4C */ slti   $at, $s0, 0x7EF5
/* 0A50 */ bltzl  $s0, .LA7C
/* 0A54 */ slti   $at, $s0, 0x7EF5
/* 0A58 */ mtc1   $s0, $f4
/* 0A5C */ lwc1   $f8, 0x8($s1)
/* 0A60 */ cvt.s.w $f6, $f4
/* 0A64 */ add.s  $f10, $f6, $f8
/* 0A68 */ trunc.w.s $f16, $f10
/* 0A6C */ mfc1   $s0, $f16
/* 0A70 */ nop
/* 0A74 */ sw     $s0, 0x10($s1)
/* 0A78 */ slti   $at, $s0, 0x7EF5
.LA7C:
/* 0A7C */ bnez   $at, .LAE4
/* 0A80 */ addiu  $t8, $zero, 0x7EF4
/* 0A84 */ sw     $t8, 0x10($s1)
/* 0A88 */ lw     $t0, 0x0($s5)
/* 0A8C */ lw     $a0, 0x14($s1)
/* 0A90 */ lw     $t1, 0x0($t0)
/* 0A94 */ lw     $t9, 0x4C($t1)  # gDLL_animseq[18]
/* 0A98 */ jalr   $t9
/* 0A9C */ nop
/* 0AA0 */ lw     $gp, 0x64($sp)
/* 0AA4 */ lw     $t9, GOT_timerStop($gp)
/* 0AA8 */ jalr   $t9
/* 0AAC */ nop
/* 0AB0 */ lw     $gp, 0x64($sp)
/* 0AB4 */ addiu  $t2, $zero, 0xA
/* 0AB8 */ addiu  $t3, $zero, 0x14
/* 0ABC */ sh     $t2, 0x1E($s1)
/* 0AC0 */ sh     $t3, 0x1A($s1)
/* 0AC4 */ lw     $t9, GOT_objSetAnim($gp)
/* 0AC8 */ mfc1   $a2, $f20
/* 0ACC */ or     $a0, $s6, $zero
/* 0AD0 */ or     $a1, $zero, $zero
/* 0AD4 */ jalr   $t9
/* 0AD8 */ or     $a3, $zero, $zero
/* 0ADC */ b      .LDA8
/* 0AE0 */ lw     $gp, 0x64($sp)
.LAE4:
/* 0AE4 */ lw     $t4, 0x0($s5)
/* 0AE8 */ lw     $a0, 0x14($s1)
/* 0AEC */ or     $a1, $s0, $zero
/* 0AF0 */ lw     $t5, 0x0($t4)
/* 0AF4 */ lw     $t9, 0x74($t5)  # gDLL_animseq[28]
/* 0AF8 */ jalr   $t9
/* 0AFC */ nop
/* 0B00 */ lw     $s0, 0x10($s1)
/* 0B04 */ lw     $gp, 0x64($sp)
/* 0B08 */ lui    $at, 0xC2A0
/* 0B0C */ bgezl  $s0, .LBB0
/* 0B10 */ lwc1   $f0, 0x8($s1)
/* 0B14 */ lwc1   $f18, 0x8($s1)
/* 0B18 */ mfc1   $a2, $f20
/* 0B1C */ sw     $zero, 0x10($s1)
/* 0B20 */ c.lt.s $f18, $f20
/* 0B24 */ or     $a0, $s6, $zero
/* 0B28 */ bc1f   .LB34
/* 0B2C */ nop
/* 0B30 */ swc1   $f20, 0x8($s1)
.LB34:
/* 0B34 */ lw     $t9, GOT_objSetAnim($gp)
/* 0B38 */ lw     $a1, 0x0($s3)
/* 0B3C */ or     $a3, $zero, $zero
/* 0B40 */ jalr   $t9
/* 0B44 */ addiu  $a1, $a1, 0x4A
/* 0B48 */ lw     $gp, 0x64($sp)
/* 0B4C */ lw     $a1, 0x0($s4)
/* 0B50 */ mfc1   $a2, $f26
/* 0B54 */ lw     $t9, GOT_objSetAnim($gp)
/* 0B58 */ lw     $a0, 0x0($s1)
/* 0B5C */ or     $a3, $zero, $zero
/* 0B60 */ jalr   $t9
/* 0B64 */ addiu  $a1, $a1, 0x4A
/* 0B68 */ lw     $gp, 0x64($sp)
/* 0B6C */ lw     $t6, 0x10($s1)
/* 0B70 */ lw     $at, GOT_bss($gp)
/* 0B74 */ sw     $t6, %lo(bss_0)($at)
/* 0B78 */ lui    $at, 0xC396
/* 0B7C */ mtc1   $at, $f4
/* 0B80 */ lwc1   $f0, 0x8($s1)
/* 0B84 */ c.lt.s $f4, $f0
/* 0B88 */ nop
/* 0B8C */ bc1f   .LBA4
/* 0B90 */ nop
/* 0B94 */ lw     $at, GOT_ro($gp)
/* 0B98 */ lwc1   $f6, %lo(ro_8)($at)
/* 0B9C */ sub.s  $f8, $f0, $f6
/* 0BA0 */ swc1   $f8, 0x8($s1)
.LBA4:
/* 0BA4 */ b      .LDF4
/* 0BA8 */ or     $v0, $zero, $zero
/* 0BAC */ lwc1   $f0, 0x8($s1)
.LBB0:
/* 0BB0 */ mtc1   $at, $f10
/* 0BB4 */ nop
/* 0BB8 */ c.lt.s $f10, $f0
/* 0BBC */ nop
/* 0BC0 */ bc1f   .LBEC
/* 0BC4 */ nop
/* 0BC8 */ lw     $at, GOT_ro($gp)
/* 0BCC */ lw     $s0, 0x10($s1)
/* 0BD0 */ lwc1   $f16, %lo(ro_C)($at)
/* 0BD4 */ lw     $at, GOT_ro($gp)
/* 0BD8 */ lwc1   $f18, %lo(ro_10)($at)
/* 0BDC */ mul.s  $f4, $f18, $f0
/* 0BE0 */ add.s  $f6, $f16, $f4
/* 0BE4 */ sub.s  $f8, $f0, $f6
/* 0BE8 */ swc1   $f8, 0x8($s1)
.LBEC:
/* 0BEC */ lw     $t7, GOT_bss($gp)
/* 0BF0 */ mtc1   $s0, $f10
/* 0BF4 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0BF8 */ lw     $t7, %lo(bss_0)($t7)
/* 0BFC */ cvt.s.w $f18, $f10
/* 0C00 */ or     $a0, $s6, $zero
/* 0C04 */ mtc1   $t7, $f16
/* 0C08 */ lw     $a2, 0x0($s7)
/* 0C0C */ or     $a3, $zero, $zero
/* 0C10 */ cvt.s.w $f4, $f16
/* 0C14 */ sub.s  $f6, $f18, $f4
/* 0C18 */ div.s  $f8, $f6, $f22
/* 0C1C */ mfc1   $a1, $f8
/* 0C20 */ jalr   $t9
/* 0C24 */ nop
/* 0C28 */ beqz   $v0, .LCB0
/* 0C2C */ lw     $gp, 0x64($sp)
/* 0C30 */ lw     $t8, 0x0($s3)
/* 0C34 */ lw     $t2, GOT_bss($gp)
/* 0C38 */ or     $a0, $s6, $zero
/* 0C3C */ subu   $t0, $fp, $t8
/* 0C40 */ sw     $t0, 0x0($s3)
/* 0C44 */ lw     $t1, 0x10($s1)
/* 0C48 */ lw     $t2, %lo(bss_0)($t2)
/* 0C4C */ addiu  $a1, $t0, 0x4A
/* 0C50 */ mtc1   $t1, $f10
/* 0C54 */ mtc1   $t2, $f18
/* 0C58 */ or     $a3, $zero, $zero
/* 0C5C */ cvt.s.w $f16, $f10
/* 0C60 */ cvt.s.w $f4, $f18
/* 0C64 */ sub.s  $f6, $f16, $f4
/* 0C68 */ div.s  $f8, $f6, $f22
/* 0C6C */ c.lt.s $f8, $f20
/* 0C70 */ nop
/* 0C74 */ bc1f   .LC98
/* 0C78 */ nop
/* 0C7C */ lw     $t9, GOT_objSetAnim($gp)
/* 0C80 */ mfc1   $a2, $f26
/* 0C84 */ or     $a0, $s6, $zero
/* 0C88 */ jalr   $t9
/* 0C8C */ or     $a3, $zero, $zero
/* 0C90 */ b      .LCB0
/* 0C94 */ lw     $gp, 0x64($sp)
.LC98:
/* 0C98 */ lw     $t9, GOT_objSetAnim($gp)
/* 0C9C */ lw     $a1, 0x0($s3)
/* 0CA0 */ mfc1   $a2, $f20
/* 0CA4 */ jalr   $t9
/* 0CA8 */ addiu  $a1, $a1, 0x4A
/* 0CAC */ lw     $gp, 0x64($sp)
.LCB0:
/* 0CB0 */ lw     $a0, 0x0($s1)
/* 0CB4 */ beqz   $a0, .LD84
/* 0CB8 */ nop
/* 0CBC */ lw     $t4, GOT_bss($gp)
/* 0CC0 */ lw     $t3, 0x10($s1)
/* 0CC4 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0CC8 */ lw     $t4, %lo(bss_0)($t4)
/* 0CCC */ mtc1   $t3, $f10
/* 0CD0 */ lw     $a2, 0x0($s7)
/* 0CD4 */ mtc1   $t4, $f16
/* 0CD8 */ cvt.s.w $f18, $f10
/* 0CDC */ or     $a3, $zero, $zero
/* 0CE0 */ cvt.s.w $f4, $f16
/* 0CE4 */ sub.s  $f6, $f18, $f4
/* 0CE8 */ neg.s  $f8, $f6
/* 0CEC */ div.s  $f10, $f8, $f22
/* 0CF0 */ mfc1   $a1, $f10
/* 0CF4 */ jalr   $t9
/* 0CF8 */ nop
/* 0CFC */ beqz   $v0, .LD84
/* 0D00 */ lw     $gp, 0x64($sp)
/* 0D04 */ lw     $t5, 0x0($s4)
/* 0D08 */ lw     $t7, GOT_bss($gp)
/* 0D0C */ or     $a3, $zero, $zero
/* 0D10 */ subu   $t9, $fp, $t5
/* 0D14 */ sw     $t9, 0x0($s4)
/* 0D18 */ lw     $t6, 0x10($s1)
/* 0D1C */ lw     $t7, %lo(bss_0)($t7)
/* 0D20 */ addiu  $a1, $t9, 0x4A
/* 0D24 */ mtc1   $t6, $f16
/* 0D28 */ mtc1   $t7, $f4
/* 0D2C */ cvt.s.w $f18, $f16
/* 0D30 */ cvt.s.w $f6, $f4
/* 0D34 */ sub.s  $f8, $f18, $f6
/* 0D38 */ div.s  $f10, $f8, $f22
/* 0D3C */ c.lt.s $f10, $f20
/* 0D40 */ nop
/* 0D44 */ bc1f   .LD68
/* 0D48 */ nop
/* 0D4C */ lw     $t9, GOT_objSetAnim($gp)
/* 0D50 */ mfc1   $a2, $f20
/* 0D54 */ lw     $a0, 0x0($s1)
/* 0D58 */ jalr   $t9
/* 0D5C */ or     $a3, $zero, $zero
/* 0D60 */ b      .LD84
/* 0D64 */ lw     $gp, 0x64($sp)
.LD68:
/* 0D68 */ lw     $t9, GOT_objSetAnim($gp)
/* 0D6C */ lw     $a1, 0x0($s4)
/* 0D70 */ mfc1   $a2, $f26
/* 0D74 */ lw     $a0, 0x0($s1)
/* 0D78 */ jalr   $t9
/* 0D7C */ addiu  $a1, $a1, 0x4A
/* 0D80 */ lw     $gp, 0x64($sp)
.LD84:
/* 0D84 */ lw     $t0, GOT_D_8008C950($gp)
/* 0D88 */ lw     $t8, 0x10($s1)
/* 0D8C */ lw     $at, GOT_bss($gp)
/* 0D90 */ lbu    $t0, 0x0($t0)
/* 0D94 */ addiu  $s2, $s2, 0x1
/* 0D98 */ sw     $t8, %lo(bss_0)($at)
/* 0D9C */ slt    $at, $s2, $t0
/* 0DA0 */ bnel   $at, $zero, .L938
/* 0DA4 */ lw     $t7, 0x0($s1)
.LDA8:
/* 0DA8 */ lw     $t1, 0x10($s1)
.LDAC:
/* 0DAC */ lw     $at, GOT_ro($gp)
/* 0DB0 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0DB4 */ mtc1   $t1, $f16
/* 0DB8 */ lwc1   $f18, %lo(ro_14)($at)
/* 0DBC */ lw     $at, GOT_ro($gp)
/* 0DC0 */ cvt.s.w $f4, $f16
/* 0DC4 */ lw     $t2, 0x0($t2)
/* 0DC8 */ lwc1   $f8, %lo(ro_18)($at)
/* 0DCC */ lw     $a0, 0x24($s1)
/* 0DD0 */ lw     $t3, 0x0($t2)
/* 0DD4 */ div.s  $f6, $f4, $f18
/* 0DD8 */ lw     $t9, 0x18($t3)  # gDLL_amsfx[5]
/* 0DDC */ add.s  $f10, $f6, $f8
/* 0DE0 */ mfc1   $a1, $f10
/* 0DE4 */ jalr   $t9
/* 0DE8 */ nop
/* 0DEC */ lw     $gp, 0x64($sp)
/* 0DF0 */ or     $v0, $zero, $zero
.LDF4:
/* 0DF4 */ lw     $ra, 0x6C($sp)
/* 0DF8 */ ldc1   $f20, 0x20($sp)
/* 0DFC */ ldc1   $f22, 0x28($sp)
/* 0E00 */ ldc1   $f24, 0x30($sp)
/* 0E04 */ ldc1   $f26, 0x38($sp)
/* 0E08 */ lw     $s0, 0x44($sp)
/* 0E0C */ lw     $s1, 0x48($sp)
/* 0E10 */ lw     $s2, 0x4C($sp)
/* 0E14 */ lw     $s3, 0x50($sp)
/* 0E18 */ lw     $s4, 0x54($sp)
/* 0E1C */ lw     $s5, 0x58($sp)
/* 0E20 */ lw     $s6, 0x5C($sp)
/* 0E24 */ lw     $s7, 0x60($sp)
/* 0E28 */ lw     $fp, 0x68($sp)
/* 0E2C */ jr     $ra
/* 0E30 */ addiu  $sp, $sp, 0x98
/* 0E34 */ nop
/* 0E38 */ nop
/* 0E3C */ nop

dll_rodata
ro_0:
    .word 0x45EA6000  # 7500f
ro_4:
    .word 0x41966666  # 18.8f
ro_8:
    .word 0x4121999A  # 10.1f
ro_C:
    .word 0x3FE66666  # 1.8f
ro_10:
    .word 0x3C449BA6  # 0.012f
ro_14:
    .word 0x47BE6E00  # 97500f
ro_18:
    .word 0x3F4CCCCD  # 0.8f
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
data_8:
    .word 0x01000000
    .word 0x00000000

dll_bss
bss_0: .space 0x10
