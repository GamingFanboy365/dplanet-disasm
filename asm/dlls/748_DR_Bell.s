# DLL 748 (id 0x821B): DR_Bell (objects: DR_Bell)
# text 0x620, rodata 0x50, data 0x30, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DR_Bell_ctor
dll_dtor   DR_Bell_dtor
dll_export DR_Bell_setup  # 0
dll_export DR_Bell_control  # 1
dll_export DR_Bell_update  # 2
dll_export DR_Bell_print  # 3
dll_export DR_Bell_free  # 4
dll_export DR_Bell_getModelFlags  # 5
dll_export DR_Bell_getStateSize  # 6
dll_header_end

dll_got
got_import func_800323C4, 0x10
got_import func_80034804, 0x14
got_import func_80016110, 0x18
got_import D_8008C9A4, 0x1C
got_import D_8008C950, 0x20
got_import func_80025F40, 0x24
got_import func_80014670, 0x28
dll_gp_relocs
    .word DR_Bell_setup
    .word DR_Bell_control
    .word DR_Bell_update
dll_data_relocs
dll_got_end

dll_text

glabel DR_Bell_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DR_Bell_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DR_Bell_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a2, 0x30($sp)
/* 0034 */ lui    $at, 0x43FA
/* 0038 */ mtc1   $at, $f4
/* 003C */ lw     $v0, 0xB8($a0)
/* 0040 */ addiu  $t6, $zero, -0x1
/* 0044 */ swc1   $f4, 0x20($sp)
/* 0048 */ sh     $t6, 0x0($v0)
/* 004C */ lb     $t7, 0x19($a1)
/* 0050 */ lw     $t2, GOT_data($gp)
/* 0054 */ sh     $t7, 0x2($v0)
/* 0058 */ lb     $t8, 0x18($a1)
/* 005C */ lhu    $t0, 0xB0($a0)
/* 0060 */ sll    $t9, $t8, 8
/* 0064 */ ori    $t1, $t0, 0x4000
/* 0068 */ sh     $t9, 0x0($a0)
/* 006C */ sh     $t1, 0xB0($a0)
/* 0070 */ lw     $t2, %lo(data_20)($t2)
/* 0074 */ bnel   $t2, $zero, .LA0
/* 0078 */ lw     $ra, 0x1C($sp)
/* 007C */ lw     $t9, GOT_func_800323C4($gp)
/* 0080 */ addiu  $a1, $zero, 0x484
/* 0084 */ addiu  $a2, $sp, 0x20
/* 0088 */ jalr   $t9
/* 008C */ nop
/* 0090 */ lw     $gp, 0x18($sp)
/* 0094 */ lw     $at, GOT_data($gp)
/* 0098 */ sw     $v0, %lo(data_20)($at)
/* 009C */ lw     $ra, 0x1C($sp)
.LA0:
/* 00A0 */ addiu  $sp, $sp, 0x28
/* 00A4 */ jr     $ra
/* 00A8 */ nop

# export 1
glabel DR_Bell_control
/* 00AC */ lui    $gp, 0x0
/* 00B0 */ ori    $gp, $gp, 0x0
/* 00B4 */ nop
/* 00B8 */ addiu  $sp, $sp, -0x48
/* 00BC */ sw     $ra, 0x2C($sp)
/* 00C0 */ sw     $gp, 0x28($sp)
/* 00C4 */ sw     $s0, 0x24($sp)
/* 00C8 */ sw     $a0, 0x48($sp)
/* 00CC */ addiu  $a2, $zero, -0x1
/* 00D0 */ lw     $t6, 0x48($sp)
/* 00D4 */ lui    $at, 0x447A
/* 00D8 */ mtc1   $at, $f4
/* 00DC */ lw     $s0, 0xB8($t6)
/* 00E0 */ lw     $t7, 0x4C($t6)
/* 00E4 */ swc1   $f4, 0x34($sp)
/* 00E8 */ sw     $t7, 0x38($sp)
/* 00EC */ lh     $t8, 0x0($s0)
/* 00F0 */ beql   $a2, $t8, .L368
/* 00F4 */ lh     $t9, 0x2($s0)
/* 00F8 */ lw     $v1, GOT_data($gp)
/* 00FC */ addiu  $v1, $v1, %lo(data_1C)
/* 0100 */ lbu    $t9, 0x0($v1)
/* 0104 */ beqz   $t9, .L150
/* 0108 */ nop
/* 010C */ lw     $a0, GOT_data($gp)
/* 0110 */ sh     $a2, 0x0($s0)
/* 0114 */ lbu    $t0, 0x0($v1)
/* 0118 */ addiu  $a0, $a0, %lo(data_18)
/* 011C */ lbu    $t2, 0x0($a0)
/* 0120 */ lw     $v0, GOT_data($gp)
/* 0124 */ addiu  $t1, $t0, -0x1
/* 0128 */ addiu  $t3, $t2, -0x1
/* 012C */ sb     $t1, 0x0($v1)
/* 0130 */ sb     $t3, 0x0($a0)
/* 0134 */ lw     $v0, %lo(data_20)($v0)
/* 0138 */ beql   $v0, $zero, .L430
/* 013C */ lw     $ra, 0x2C($sp)
/* 0140 */ lbu    $t4, 0xAF($v0)
/* 0144 */ andi   $t5, $t4, 0xFFF7
/* 0148 */ b      .L42C
/* 014C */ sb     $t5, 0xAF($v0)
.L150:
/* 0150 */ lw     $t9, GOT_func_80034804($gp)
/* 0154 */ lw     $a0, 0x48($sp)
/* 0158 */ or     $a1, $zero, $zero
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ beqz   $v0, .L1BC
/* 0168 */ lw     $gp, 0x28($sp)
/* 016C */ lh     $t6, 0x0($s0)
/* 0170 */ lw     $t9, GOT_func_80016110($gp)
/* 0174 */ sw     $v0, 0x44($sp)
/* 0178 */ sll    $t7, $t6, 25
/* 017C */ jalr   $t9
/* 0180 */ sra    $a0, $t7, 16
/* 0184 */ lh     $t9, 0x0($s0)
/* 0188 */ lw     $v1, 0x44($sp)
/* 018C */ lw     $gp, 0x28($sp)
/* 0190 */ sll    $t0, $t9, 2
/* 0194 */ subu   $t0, $t0, $t9
/* 0198 */ sll    $t0, $t0, 1
/* 019C */ mtc1   $t0, $f6
/* 01A0 */ nop
/* 01A4 */ cvt.s.w $f8, $f6
/* 01A8 */ mul.s  $f10, $f0, $f8
/* 01AC */ trunc.w.s $f16, $f10
/* 01B0 */ mfc1   $t2, $f16
/* 01B4 */ nop
/* 01B8 */ sh     $t2, 0x0($v1)
.L1BC:
/* 01BC */ lw     $t7, GOT_D_8008C9A4($gp)
/* 01C0 */ lh     $t3, 0x2($s0)
/* 01C4 */ lw     $t5, GOT_data($gp)
/* 01C8 */ lw     $t7, 0x0($t7)
/* 01CC */ sll    $t4, $t3, 2
/* 01D0 */ addiu  $t5, $t5, %lo(data_8)
/* 01D4 */ lw     $t8, 0x0($t7)
/* 01D8 */ addu   $t6, $t4, $t5
/* 01DC */ lw     $a0, 0x0($t6)
/* 01E0 */ lw     $t9, 0x24($t8)  # D_8008C9A4[8]
/* 01E4 */ jalr   $t9
/* 01E8 */ nop
/* 01EC */ bnez   $v0, .L308
/* 01F0 */ lw     $gp, 0x28($sp)
/* 01F4 */ lw     $t1, 0x38($sp)
/* 01F8 */ lh     $t0, 0x0($s0)
/* 01FC */ lui    $at, 0x427C
/* 0200 */ lh     $t2, 0x1A($t1)
/* 0204 */ mtc1   $t0, $f18
/* 0208 */ mtc1   $at, $f16
/* 020C */ mtc1   $t2, $f6
/* 0210 */ cvt.s.w $f4, $f18
/* 0214 */ lui    $at, 0x4280
/* 0218 */ addiu  $a2, $zero, 0x1
/* 021C */ lh     $v0, 0x2($s0)
/* 0220 */ lw     $t4, GOT_data($gp)
/* 0224 */ cvt.s.w $f8, $f6
/* 0228 */ mtc1   $at, $f6
/* 022C */ sll    $t3, $v0, 1
/* 0230 */ addiu  $t4, $t4, %lo(data_0)
/* 0234 */ addu   $t5, $t3, $t4
/* 0238 */ lhu    $a1, 0x0($t5)
/* 023C */ div.s  $f10, $f4, $f8
/* 0240 */ lui    $at, 0x4F00
/* 0244 */ lw     $a0, 0x48($sp)
/* 0248 */ sll    $t8, $v0, 2
/* 024C */ mul.s  $f18, $f10, $f16
/* 0250 */ add.s  $f0, $f18, $f6
/* 0254 */ cfc1   $t6, $31
/* 0258 */ ctc1   $a2, $31
/* 025C */ nop
/* 0260 */ cvt.w.s $f4, $f0
/* 0264 */ cfc1   $a2, $31
/* 0268 */ nop
/* 026C */ andi   $a2, $a2, 0x78
/* 0270 */ beql   $a2, $zero, .L2C0
/* 0274 */ mfc1   $a2, $f4
/* 0278 */ mtc1   $at, $f4
/* 027C */ addiu  $a2, $zero, 0x1
/* 0280 */ sub.s  $f4, $f0, $f4
/* 0284 */ ctc1   $a2, $31
/* 0288 */ nop
/* 028C */ cvt.w.s $f4, $f4
/* 0290 */ cfc1   $a2, $31
/* 0294 */ nop
/* 0298 */ andi   $a2, $a2, 0x78
/* 029C */ bnez   $a2, .L2B4
/* 02A0 */ nop
/* 02A4 */ mfc1   $a2, $f4
/* 02A8 */ lui    $at, 0x8000
/* 02AC */ b      .L2CC
/* 02B0 */ or     $a2, $a2, $at
.L2B4:
/* 02B4 */ b      .L2CC
/* 02B8 */ addiu  $a2, $zero, -0x1
/* 02BC */ mfc1   $a2, $f4
.L2C0:
/* 02C0 */ nop
/* 02C4 */ bltz   $a2, .L2B4
/* 02C8 */ nop
.L2CC:
/* 02CC */ lw     $t0, GOT_D_8008C9A4($gp)
/* 02D0 */ lw     $t9, GOT_data($gp)
/* 02D4 */ sw     $zero, 0x10($sp)
/* 02D8 */ lw     $t0, 0x0($t0)
/* 02DC */ sw     $zero, 0x14($sp)
/* 02E0 */ sw     $zero, 0x18($sp)
/* 02E4 */ lw     $t1, 0x0($t0)
/* 02E8 */ addiu  $t9, $t9, %lo(data_8)
/* 02EC */ addu   $a3, $t8, $t9
/* 02F0 */ lw     $t9, 0xC($t1)  # D_8008C9A4[2]
/* 02F4 */ ctc1   $t6, $31
/* 02F8 */ andi   $t7, $a2, 0xFF
/* 02FC */ jalr   $t9
/* 0300 */ or     $a2, $t7, $zero
/* 0304 */ lw     $gp, 0x28($sp)
.L308:
/* 0308 */ lw     $t3, GOT_D_8008C950($gp)
/* 030C */ lh     $t2, 0x0($s0)
/* 0310 */ lbu    $t3, 0x0($t3)
/* 0314 */ subu   $t4, $t2, $t3
/* 0318 */ sh     $t4, 0x0($s0)
/* 031C */ lh     $t5, 0x0($s0)
/* 0320 */ bgez   $t5, .L3FC
/* 0324 */ nop
/* 0328 */ lw     $v0, GOT_data($gp)
/* 032C */ addiu  $t6, $zero, -0x1
/* 0330 */ sh     $t6, 0x0($s0)
/* 0334 */ lw     $v0, %lo(data_20)($v0)
/* 0338 */ beqz   $v0, .L34C
/* 033C */ nop
/* 0340 */ lbu    $t7, 0xAF($v0)
/* 0344 */ andi   $t8, $t7, 0xFFF7
/* 0348 */ sb     $t8, 0xAF($v0)
.L34C:
/* 034C */ lw     $a0, GOT_data($gp)
/* 0350 */ addiu  $a0, $a0, %lo(data_18)
/* 0354 */ lbu    $t0, 0x0($a0)
/* 0358 */ addiu  $t1, $t0, -0x1
/* 035C */ b      .L3FC
/* 0360 */ sb     $t1, 0x0($a0)
/* 0364 */ lh     $t9, 0x2($s0)
.L368:
/* 0368 */ lw     $t3, GOT_data($gp)
/* 036C */ sll    $t2, $t9, 2
/* 0370 */ addiu  $t3, $t3, %lo(data_8)
/* 0374 */ addu   $t4, $t2, $t3
/* 0378 */ lw     $a0, 0x0($t4)
/* 037C */ beqz   $a0, .L3B8
/* 0380 */ nop
/* 0384 */ lw     $t5, GOT_D_8008C9A4($gp)
/* 0388 */ lw     $t5, 0x0($t5)
/* 038C */ lw     $t6, 0x0($t5)
/* 0390 */ lw     $t9, 0x1C($t6)  # D_8008C9A4[6]
/* 0394 */ jalr   $t9
/* 0398 */ nop
/* 039C */ lw     $gp, 0x28($sp)
/* 03A0 */ lh     $t7, 0x2($s0)
/* 03A4 */ lw     $t0, GOT_data($gp)
/* 03A8 */ sll    $t8, $t7, 2
/* 03AC */ addiu  $t0, $t0, %lo(data_8)
/* 03B0 */ addu   $t1, $t8, $t0
/* 03B4 */ sw     $zero, 0x0($t1)
.L3B8:
/* 03B8 */ lw     $t9, GOT_func_80034804($gp)
/* 03BC */ lw     $a0, 0x48($sp)
/* 03C0 */ or     $a1, $zero, $zero
/* 03C4 */ jalr   $t9
/* 03C8 */ nop
/* 03CC */ beqz   $v0, .L3E4
/* 03D0 */ lw     $gp, 0x28($sp)
/* 03D4 */ lh     $v1, 0x0($v0)
/* 03D8 */ beqz   $v1, .L3E4
/* 03DC */ sra    $t2, $v1, 1
/* 03E0 */ sh     $t2, 0x0($v0)
.L3E4:
/* 03E4 */ lw     $v1, GOT_data($gp)
/* 03E8 */ addiu  $v1, $v1, %lo(data_1C)
/* 03EC */ lbu    $v0, 0x0($v1)
/* 03F0 */ beqz   $v0, .L3FC
/* 03F4 */ addiu  $t3, $v0, -0x1
/* 03F8 */ sb     $t3, 0x0($v1)
.L3FC:
/* 03FC */ lw     $t4, GOT_data($gp)
/* 0400 */ lw     $t4, %lo(data_20)($t4)
/* 0404 */ bnel   $t4, $zero, .L430
/* 0408 */ lw     $ra, 0x2C($sp)
/* 040C */ lw     $t9, GOT_func_800323C4($gp)
/* 0410 */ lw     $a0, 0x48($sp)
/* 0414 */ addiu  $a1, $zero, 0x484
/* 0418 */ jalr   $t9
/* 041C */ addiu  $a2, $sp, 0x34
/* 0420 */ lw     $gp, 0x28($sp)
/* 0424 */ lw     $at, GOT_data($gp)
/* 0428 */ sw     $v0, %lo(data_20)($at)
.L42C:
/* 042C */ lw     $ra, 0x2C($sp)
.L430:
/* 0430 */ lw     $s0, 0x24($sp)
/* 0434 */ addiu  $sp, $sp, 0x48
/* 0438 */ jr     $ra
/* 043C */ nop

# export 2
glabel DR_Bell_update
/* 0440 */ lui    $gp, 0x0
/* 0444 */ ori    $gp, $gp, 0x0
/* 0448 */ nop
/* 044C */ addiu  $sp, $sp, -0x48
/* 0450 */ sw     $s0, 0x24($sp)
/* 0454 */ or     $s0, $a0, $zero
/* 0458 */ sw     $ra, 0x2C($sp)
/* 045C */ sw     $gp, 0x28($sp)
/* 0460 */ lw     $t6, 0x4C($s0)
/* 0464 */ lw     $t9, GOT_func_80025F40($gp)
/* 0468 */ or     $a0, $s0, $zero
/* 046C */ sw     $t6, 0x3C($sp)
/* 0470 */ lw     $t7, 0xB8($s0)
/* 0474 */ or     $a1, $zero, $zero
/* 0478 */ or     $a2, $zero, $zero
/* 047C */ addiu  $a3, $sp, 0x40
/* 0480 */ jalr   $t9
/* 0484 */ sw     $t7, 0x38($sp)
/* 0488 */ beqz   $v0, .L5B8
/* 048C */ lw     $gp, 0x28($sp)
/* 0490 */ lw     $t0, GOT_data($gp)
/* 0494 */ lw     $t1, 0x38($sp)
/* 0498 */ or     $a0, $s0, $zero
/* 049C */ addiu  $t0, $t0, %lo(data_18)
/* 04A0 */ lh     $v0, 0x2($t1)
/* 04A4 */ lbu    $v1, 0x0($t0)
/* 04A8 */ addiu  $t8, $v0, 0x1
/* 04AC */ beq    $v1, $v0, .L4BC
/* 04B0 */ addiu  $t9, $v0, 0x1
/* 04B4 */ bne    $v1, $t8, .L56C
/* 04B8 */ nop
.L4BC:
/* 04BC */ sb     $t9, 0x0($t0)
/* 04C0 */ lh     $v0, 0x2($t1)
/* 04C4 */ lw     $t3, GOT_data($gp)
/* 04C8 */ lw     $t7, GOT_D_8008C9A4($gp)
/* 04CC */ sll    $t2, $v0, 1
/* 04D0 */ addiu  $t3, $t3, %lo(data_0)
/* 04D4 */ addu   $t4, $t2, $t3
/* 04D8 */ lhu    $a1, 0x0($t4)
/* 04DC */ lw     $t7, 0x0($t7)
/* 04E0 */ sw     $zero, 0x18($sp)
/* 04E4 */ sw     $zero, 0x14($sp)
/* 04E8 */ sw     $zero, 0x10($sp)
/* 04EC */ lw     $t8, 0x0($t7)
/* 04F0 */ lw     $t6, GOT_data($gp)
/* 04F4 */ sll    $t5, $v0, 2
/* 04F8 */ lw     $t9, 0xC($t8)  # D_8008C9A4[2]
/* 04FC */ addiu  $t6, $t6, %lo(data_8)
/* 0500 */ addu   $a3, $t5, $t6
/* 0504 */ jalr   $t9
/* 0508 */ addiu  $a2, $zero, 0x7F
/* 050C */ lw     $gp, 0x28($sp)
/* 0510 */ addiu  $at, $zero, 0x4
/* 0514 */ lw     $t2, GOT_data($gp)
/* 0518 */ lbu    $t2, %lo(data_18)($t2)
/* 051C */ bnel   $t2, $at, .L540
/* 0520 */ lw     $t4, 0x3C($sp)
/* 0524 */ lw     $t9, GOT_func_80014670($gp)
/* 0528 */ lw     $t3, 0x3C($sp)
/* 052C */ addiu  $a1, $zero, 0x1
/* 0530 */ jalr   $t9
/* 0534 */ lh     $a0, 0x1E($t3)
/* 0538 */ lw     $gp, 0x28($sp)
/* 053C */ lw     $t4, 0x3C($sp)
.L540:
/* 0540 */ lw     $t6, 0x38($sp)
/* 0544 */ lw     $v0, GOT_data($gp)
/* 0548 */ lh     $t5, 0x1A($t4)
/* 054C */ sh     $t5, 0x0($t6)
/* 0550 */ lw     $v0, %lo(data_20)($v0)
/* 0554 */ beql   $v0, $zero, .L5B4
/* 0558 */ addiu  $t4, $zero, 0xFD
/* 055C */ lbu    $t7, 0xAF($v0)
/* 0560 */ ori    $t8, $t7, 0x8
/* 0564 */ b      .L5B0
/* 0568 */ sb     $t8, 0xAF($v0)
.L56C:
/* 056C */ lw     $t2, GOT_D_8008C9A4($gp)
/* 0570 */ lw     $at, GOT_data($gp)
/* 0574 */ addiu  $t9, $zero, 0x4
/* 0578 */ lw     $t2, 0x0($t2)
/* 057C */ sw     $zero, 0x10($sp)
/* 0580 */ sw     $zero, 0x14($sp)
/* 0584 */ sw     $zero, 0x18($sp)
/* 0588 */ sb     $t9, %lo(data_1C)($at)
/* 058C */ lw     $t3, 0x0($t2)
/* 0590 */ or     $a0, $s0, $zero
/* 0594 */ addiu  $a1, $zero, 0x82E
/* 0598 */ lw     $t9, 0xC($t3)  # D_8008C9A4[2]
/* 059C */ addiu  $a2, $zero, 0x7F
/* 05A0 */ or     $a3, $zero, $zero
/* 05A4 */ jalr   $t9
/* 05A8 */ nop
/* 05AC */ lw     $gp, 0x28($sp)
.L5B0:
/* 05B0 */ addiu  $t4, $zero, 0xFD
.L5B4:
/* 05B4 */ sb     $t4, 0x36($s0)
.L5B8:
/* 05B8 */ lw     $ra, 0x2C($sp)
/* 05BC */ lw     $s0, 0x24($sp)
/* 05C0 */ addiu  $sp, $sp, 0x48
/* 05C4 */ jr     $ra
/* 05C8 */ nop

# export 3
glabel DR_Bell_print
/* 05CC */ sw     $a0, 0x0($sp)
/* 05D0 */ sw     $a1, 0x4($sp)
/* 05D4 */ sw     $a2, 0x8($sp)
/* 05D8 */ sw     $a3, 0xC($sp)
/* 05DC */ jr     $ra
/* 05E0 */ nop

# export 4
glabel DR_Bell_free
/* 05E4 */ sw     $a0, 0x0($sp)
/* 05E8 */ sw     $a1, 0x4($sp)
/* 05EC */ jr     $ra
/* 05F0 */ nop

# export 5
glabel DR_Bell_getModelFlags
/* 05F4 */ sw     $a0, 0x0($sp)
/* 05F8 */ or     $v0, $zero, $zero
/* 05FC */ jr     $ra
/* 0600 */ nop

# export 6
glabel DR_Bell_getStateSize
/* 0604 */ sw     $a0, 0x0($sp)
/* 0608 */ sw     $a1, 0x4($sp)
/* 060C */ addiu  $v0, $zero, 0x4
/* 0610 */ jr     $ra
/* 0614 */ nop
/* 0618 */ nop
/* 061C */ nop

dll_rodata
ro_0:
    .asciz " bellstopcnt %i "
    .balign 4
    .asciz " VOL %f "
    .balign 4
    .asciz "\n HIT HIT HIT HIT Hit by BELL \n\n\n"
    .balign 4
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x082F0830
    .word 0x08310832
data_8:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_18:
    .word 0x00000000
data_1C:
    .word 0x00000000
data_20:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
