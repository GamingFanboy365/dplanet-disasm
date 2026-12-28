# DLL 574 (id 0x816D): SB_Propeller (objects: SB_Propeller)
# text 0x740, rodata 0x10, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   SB_Propeller_ctor
dll_dtor   SB_Propeller_dtor
dll_export SB_Propeller_setup  # 0
dll_export SB_Propeller_control  # 1
dll_export SB_Propeller_update  # 2
dll_export SB_Propeller_print  # 3
dll_export SB_Propeller_free  # 4
dll_export SB_Propeller_getModelFlags  # 5
dll_export SB_Propeller_getStateSize  # 6
dll_header_end

dll_got
got_import D_8008C9A4, 0x10
got_import D_8008C950, 0x14
got_import func_80025F40, 0x18
got_import func_80023914, 0x1C
got_import D_8008C9C4, 0x20
got_import func_80016110, 0x24
got_import func_80036F6C, 0x28
got_import func_80035000, 0x2C
dll_gp_relocs
    .word SB_Propeller_setup
    .word SB_Propeller_control
    .word SB_Propeller_update
    .word SB_Propeller_print
    .word SB_Propeller_free
dll_data_relocs
dll_got_end

dll_text

glabel SB_Propeller_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SB_Propeller_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SB_Propeller_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a1, 0x4($sp)
/* 0028 */ sw     $a2, 0x8($sp)
/* 002C */ lw     $v0, 0xB8($a0)
/* 0030 */ lui    $at, 0x3F80
/* 0034 */ mtc1   $at, $f4
/* 0038 */ addiu  $t6, $zero, 0x640
/* 003C */ sw     $t6, 0x8($v0)
/* 0040 */ swc1   $f4, 0x4($v0)
/* 0044 */ jr     $ra
/* 0048 */ nop

# export 1
glabel SB_Propeller_control
/* 004C */ lui    $gp, 0x0
/* 0050 */ ori    $gp, $gp, 0x0
/* 0054 */ nop
/* 0058 */ addiu  $sp, $sp, -0x68
/* 005C */ sw     $s0, 0x28($sp)
/* 0060 */ or     $s0, $a0, $zero
/* 0064 */ sw     $ra, 0x34($sp)
/* 0068 */ sw     $gp, 0x30($sp)
/* 006C */ sw     $s1, 0x2C($sp)
/* 0070 */ lw     $a1, 0x30($s0)
/* 0074 */ lw     $s1, 0xB8($s0)
/* 0078 */ beql   $a1, $zero, .L454
/* 007C */ lw     $ra, 0x34($sp)
/* 0080 */ lh     $t6, 0x46($a1)
/* 0084 */ addiu  $at, $zero, 0x139
/* 0088 */ lw     $v1, 0xDC($a1)
/* 008C */ bnel   $t6, $at, .L170
/* 0090 */ sw     $v1, 0x4C($sp)
/* 0094 */ lw     $v0, 0x54($s0)
/* 0098 */ slti   $at, $v1, 0xB
/* 009C */ lh     $t7, 0x58($v0)
/* 00A0 */ andi   $t8, $t7, 0xFFFE
/* 00A4 */ sh     $t8, 0x58($v0)
/* 00A8 */ lw     $t9, 0x0($s1)
/* 00AC */ bnel   $t9, $zero, .L128
/* 00B0 */ lbu    $t5, 0xF($s1)
/* 00B4 */ bnez   $at, .L430
/* 00B8 */ nop
/* 00BC */ lw     $t0, GOT_D_8008C9A4($gp)
/* 00C0 */ sw     $zero, 0x10($sp)
/* 00C4 */ sw     $zero, 0x14($sp)
/* 00C8 */ lw     $t0, 0x0($t0)
/* 00CC */ sw     $zero, 0x18($sp)
/* 00D0 */ or     $a0, $s0, $zero
/* 00D4 */ lw     $t1, 0x0($t0)
/* 00D8 */ addiu  $a1, $zero, 0x290
/* 00DC */ addiu  $a2, $zero, 0x7F
/* 00E0 */ lw     $t9, 0xC($t1)  # D_8008C9A4[2]
/* 00E4 */ or     $a3, $s1, $zero
/* 00E8 */ jalr   $t9
/* 00EC */ nop
/* 00F0 */ lw     $gp, 0x30($sp)
/* 00F4 */ lw     $a0, 0x0($s1)
/* 00F8 */ addiu  $a1, $zero, 0x1
/* 00FC */ lw     $t2, GOT_D_8008C9A4($gp)
/* 0100 */ lw     $t2, 0x0($t2)
/* 0104 */ lw     $t3, 0x0($t2)
/* 0108 */ lw     $t9, 0x14($t3)  # D_8008C9A4[4]
/* 010C */ jalr   $t9
/* 0110 */ nop
/* 0114 */ lw     $gp, 0x30($sp)
/* 0118 */ addiu  $t4, $zero, 0x1
/* 011C */ b      .L430
/* 0120 */ sb     $t4, 0xF($s1)
/* 0124 */ lbu    $t5, 0xF($s1)
.L128:
/* 0128 */ addiu  $t7, $zero, 0x50
/* 012C */ addiu  $t6, $t5, 0x1
/* 0130 */ andi   $a1, $t6, 0xFF
/* 0134 */ slti   $at, $a1, 0x51
/* 0138 */ bnez   $at, .L148
/* 013C */ sb     $t6, 0xF($s1)
/* 0140 */ sb     $t7, 0xF($s1)
/* 0144 */ andi   $a1, $t7, 0xFF
.L148:
/* 0148 */ lw     $t8, GOT_D_8008C9A4($gp)
/* 014C */ lw     $a0, 0x0($s1)
/* 0150 */ lw     $t8, 0x0($t8)
/* 0154 */ lw     $t0, 0x0($t8)
/* 0158 */ lw     $t9, 0x14($t0)  # D_8008C9A4[4]
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ b      .L430
/* 0168 */ lw     $gp, 0x30($sp)
/* 016C */ sw     $v1, 0x4C($sp)
.L170:
/* 0170 */ lw     $t1, 0x68($a1)
/* 0174 */ or     $a0, $a1, $zero
/* 0178 */ lw     $t2, 0x0($t1)
/* 017C */ lw     $t9, 0x24($t2)
/* 0180 */ jalr   $t9
/* 0184 */ nop
/* 0188 */ lw     $v1, 0x4C($sp)
/* 018C */ lw     $gp, 0x30($sp)
/* 0190 */ sw     $v0, 0x54($sp)
/* 0194 */ slti   $at, $v1, 0x4
/* 0198 */ beql   $at, $zero, .L244
/* 019C */ lw     $a0, 0x0($s1)
/* 01A0 */ lw     $v1, 0x8($s1)
/* 01A4 */ addiu  $t3, $zero, 0x708
/* 01A8 */ subu   $v0, $t3, $v1
/* 01AC */ sra    $t4, $v0, 3
/* 01B0 */ slti   $at, $t4, 0x3
/* 01B4 */ bnez   $at, .L1C0
/* 01B8 */ or     $v0, $t4, $zero
/* 01BC */ addiu  $v0, $zero, 0x2
.L1C0:
/* 01C0 */ slti   $at, $v0, -0x2
/* 01C4 */ beqz   $at, .L1D0
/* 01C8 */ nop
/* 01CC */ addiu  $v0, $zero, -0x2
.L1D0:
/* 01D0 */ lw     $t5, GOT_D_8008C950($gp)
/* 01D4 */ lui    $at, 0x44C8
/* 01D8 */ mtc1   $at, $f8
/* 01DC */ lbu    $t5, 0x0($t5)
/* 01E0 */ mtc1   $zero, $f10
/* 01E4 */ multu  $v0, $t5
/* 01E8 */ mflo   $t6
/* 01EC */ addu   $t8, $v1, $t6
/* 01F0 */ mtc1   $t8, $f4
/* 01F4 */ sw     $t8, 0x8($s1)
/* 01F8 */ cvt.s.w $f6, $f4
/* 01FC */ div.s  $f0, $f6, $f8
/* 0200 */ c.lt.s $f0, $f10
/* 0204 */ swc1   $f0, 0x4($s1)
/* 0208 */ bc1f   .L21C
/* 020C */ nop
/* 0210 */ lwc1   $f16, 0x4($s1)
/* 0214 */ neg.s  $f18, $f16
/* 0218 */ swc1   $f18, 0x4($s1)
.L21C:
/* 021C */ lw     $at, GOT_ro($gp)
/* 0220 */ lwc1   $f4, 0x4($s1)
/* 0224 */ lwc1   $f0, %lo(ro_0)($at)
/* 0228 */ c.lt.s $f4, $f0
/* 022C */ nop
/* 0230 */ bc1f   .L268
/* 0234 */ nop
/* 0238 */ b      .L268
/* 023C */ swc1   $f0, 0x4($s1)
/* 0240 */ lw     $a0, 0x0($s1)
.L244:
/* 0244 */ beqz   $a0, .L268
/* 0248 */ nop
/* 024C */ lw     $t0, GOT_D_8008C9A4($gp)
/* 0250 */ lw     $t0, 0x0($t0)
/* 0254 */ lw     $t1, 0x0($t0)
/* 0258 */ lw     $t9, 0x1C($t1)  # D_8008C9A4[6]
/* 025C */ jalr   $t9
/* 0260 */ nop
/* 0264 */ lw     $gp, 0x30($sp)
.L268:
/* 0268 */ lw     $t3, GOT_D_8008C950($gp)
/* 026C */ lw     $t2, 0xDC($s0)
/* 0270 */ or     $a0, $s0, $zero
/* 0274 */ lbu    $t3, 0x0($t3)
/* 0278 */ subu   $t4, $t2, $t3
/* 027C */ bgez   $t4, .L288
/* 0280 */ sw     $t4, 0xDC($s0)
/* 0284 */ sw     $zero, 0xDC($s0)
.L288:
/* 0288 */ lw     $t9, GOT_func_80025F40($gp)
/* 028C */ addiu  $a1, $sp, 0x48
/* 0290 */ or     $a2, $zero, $zero
/* 0294 */ jalr   $t9
/* 0298 */ or     $a3, $zero, $zero
/* 029C */ lw     $gp, 0x30($sp)
/* 02A0 */ bnez   $v0, .L2C0
/* 02A4 */ or     $v1, $v0, $zero
/* 02A8 */ lw     $t6, 0x54($s0)
/* 02AC */ lw     $v0, 0x48($t6)
/* 02B0 */ beqz   $v0, .L2C0
/* 02B4 */ nop
/* 02B8 */ addiu  $v1, $zero, 0x1
/* 02BC */ sw     $v0, 0x48($sp)
.L2C0:
/* 02C0 */ beql   $v1, $zero, .L3F4
/* 02C4 */ lw     $t4, 0xDC($s0)
/* 02C8 */ lw     $t7, 0xDC($s0)
/* 02CC */ lw     $t8, 0x48($sp)
/* 02D0 */ bnel   $t7, $zero, .L3F4
/* 02D4 */ lw     $t4, 0xDC($s0)
/* 02D8 */ beql   $t8, $zero, .L3F4
/* 02DC */ lw     $t4, 0xDC($s0)
/* 02E0 */ lw     $t9, GOT_func_80023914($gp)
/* 02E4 */ jalr   $t9
/* 02E8 */ nop
/* 02EC */ lw     $t0, 0x48($sp)
/* 02F0 */ lw     $gp, 0x30($sp)
/* 02F4 */ addiu  $t3, $zero, 0x3C
/* 02F8 */ beql   $t0, $v0, .L3F0
/* 02FC */ sw     $t3, 0xDC($s0)
/* 0300 */ lw     $t9, 0x30($s0)
/* 0304 */ addiu  $t1, $zero, 0x14
/* 0308 */ sw     $t1, 0xDC($s0)
/* 030C */ beqz   $t9, .L3F0
/* 0310 */ lw     $t2, 0x54($sp)
/* 0314 */ addiu  $at, $zero, 0x2
/* 0318 */ beq    $t2, $at, .L328
/* 031C */ addiu  $at, $zero, 0x5
/* 0320 */ bnel   $t2, $at, .L3F4
/* 0324 */ lw     $t4, 0xDC($s0)
.L328:
/* 0328 */ lw     $t3, GOT_D_8008C9A4($gp)
/* 032C */ sw     $zero, 0x10($sp)
/* 0330 */ sw     $zero, 0x14($sp)
/* 0334 */ lw     $t3, 0x0($t3)
/* 0338 */ sw     $zero, 0x18($sp)
/* 033C */ or     $a0, $zero, $zero
/* 0340 */ lw     $t4, 0x0($t3)
/* 0344 */ addiu  $a1, $zero, 0x177
/* 0348 */ addiu  $a2, $zero, 0x7F
/* 034C */ lw     $t9, 0xC($t4)  # D_8008C9A4[2]
/* 0350 */ or     $a3, $zero, $zero
/* 0354 */ jalr   $t9
/* 0358 */ nop
/* 035C */ lw     $t5, 0x8($s1)
/* 0360 */ addiu  $at, $zero, 0x3
/* 0364 */ lw     $gp, 0x30($sp)
/* 0368 */ div    $zero, $t5, $at
/* 036C */ mflo   $t6
/* 0370 */ sw     $t6, 0x8($s1)
/* 0374 */ lw     $a1, 0x30($s0)
/* 0378 */ lw     $t7, 0x68($a1)
/* 037C */ or     $a0, $a1, $zero
/* 0380 */ lw     $t8, 0x0($t7)
/* 0384 */ lw     $t9, 0x20($t8)
/* 0388 */ jalr   $t9
/* 038C */ nop
/* 0390 */ lw     $gp, 0x30($sp)
/* 0394 */ addiu  $v1, $zero, 0xA
.L398:
/* 0398 */ lw     $t1, GOT_D_8008C9C4($gp)
/* 039C */ addiu  $t0, $zero, -0x1
/* 03A0 */ sw     $t0, 0x10($sp)
/* 03A4 */ lw     $t1, 0x0($t1)
/* 03A8 */ sw     $zero, 0x14($sp)
/* 03AC */ sw     $v1, 0x40($sp)
/* 03B0 */ lw     $t2, 0x0($t1)
/* 03B4 */ or     $a0, $s0, $zero
/* 03B8 */ addiu  $a1, $zero, 0xAB
/* 03BC */ lw     $t9, 0x8($t2)  # D_8008C9C4[1]
/* 03C0 */ or     $a2, $zero, $zero
/* 03C4 */ addiu  $a3, $zero, 0x2
/* 03C8 */ jalr   $t9
/* 03CC */ nop
/* 03D0 */ lw     $v1, 0x40($sp)
/* 03D4 */ lw     $gp, 0x30($sp)
/* 03D8 */ addiu  $v1, $v1, -0x1
/* 03DC */ bnez   $v1, .L398
/* 03E0 */ nop
/* 03E4 */ b      .L3F4
/* 03E8 */ lw     $t4, 0xDC($s0)
/* 03EC */ sw     $t3, 0xDC($s0)
.L3F0:
/* 03F0 */ lw     $t4, 0xDC($s0)
.L3F4:
/* 03F4 */ lw     $v0, 0x54($s0)
/* 03F8 */ addiu  $t5, $zero, 0x6
/* 03FC */ bnel   $t4, $zero, .L430
/* 0400 */ sb     $zero, 0x5D($v0)
/* 0404 */ sb     $t5, 0x5F($v0)
/* 0408 */ lw     $t7, 0x54($s0)
/* 040C */ addiu  $t6, $zero, 0x1
/* 0410 */ addiu  $v1, $zero, 0x10
/* 0414 */ sb     $t6, 0x60($t7)
/* 0418 */ lw     $t8, 0x54($s0)
/* 041C */ sw     $v1, 0x40($t8)
/* 0420 */ lw     $t0, 0x54($s0)
/* 0424 */ b      .L430
/* 0428 */ sw     $v1, 0x44($t0)
/* 042C */ sb     $zero, 0x5D($v0)
.L430:
/* 0430 */ lw     $t2, GOT_D_8008C950($gp)
/* 0434 */ lw     $t1, 0x8($s1)
/* 0438 */ lh     $t3, 0x4($s0)
/* 043C */ lbu    $t2, 0x0($t2)
/* 0440 */ multu  $t1, $t2
/* 0444 */ mflo   $t9
/* 0448 */ addu   $t4, $t3, $t9
/* 044C */ sh     $t4, 0x4($s0)
/* 0450 */ lw     $ra, 0x34($sp)
.L454:
/* 0454 */ lw     $s0, 0x28($sp)
/* 0458 */ lw     $s1, 0x2C($sp)
/* 045C */ jr     $ra
/* 0460 */ addiu  $sp, $sp, 0x68

# export 2
glabel SB_Propeller_update
/* 0464 */ lui    $gp, 0x0
/* 0468 */ ori    $gp, $gp, 0x0
/* 046C */ nop
/* 0470 */ lw     $t7, GOT_D_8008C950($gp)
/* 0474 */ lw     $v0, 0xB8($a0)
/* 0478 */ lbu    $t7, 0x0($t7)
/* 047C */ lh     $t6, 0xC($v0)
/* 0480 */ sll    $t8, $t7, 2
/* 0484 */ addu   $t8, $t8, $t7
/* 0488 */ sll    $t8, $t8, 2
/* 048C */ subu   $t8, $t8, $t7
/* 0490 */ sll    $t8, $t8, 2
/* 0494 */ subu   $t8, $t8, $t7
/* 0498 */ sll    $t8, $t8, 4
/* 049C */ addu   $t9, $t6, $t8
/* 04A0 */ sh     $t9, 0xC($v0)
/* 04A4 */ jr     $ra
/* 04A8 */ nop

# export 3
glabel SB_Propeller_print
/* 04AC */ lui    $gp, 0x0
/* 04B0 */ ori    $gp, $gp, 0x0
/* 04B4 */ nop
/* 04B8 */ addiu  $sp, $sp, -0x38
/* 04BC */ sw     $s0, 0x1C($sp)
/* 04C0 */ or     $s0, $a0, $zero
/* 04C4 */ sw     $ra, 0x24($sp)
/* 04C8 */ sw     $gp, 0x20($sp)
/* 04CC */ sw     $a1, 0x3C($sp)
/* 04D0 */ sw     $a2, 0x40($sp)
/* 04D4 */ sw     $a3, 0x44($sp)
/* 04D8 */ lw     $v0, 0x4C($s0)
/* 04DC */ lw     $v1, 0xB8($s0)
/* 04E0 */ lwc1   $f4, 0x8($v0)
/* 04E4 */ swc1   $f4, 0xC($s0)
/* 04E8 */ lwc1   $f6, 0xC($v0)
/* 04EC */ swc1   $f6, 0x10($s0)
/* 04F0 */ lwc1   $f8, 0x10($v0)
/* 04F4 */ swc1   $f8, 0x14($s0)
/* 04F8 */ lb     $t6, 0x4F($sp)
/* 04FC */ beql   $t6, $zero, .L6A8
/* 0500 */ lw     $ra, 0x24($sp)
/* 0504 */ lw     $v0, 0x30($s0)
/* 0508 */ beqz   $v0, .L520
/* 050C */ nop
/* 0510 */ lw     $t7, 0xDC($v0)
/* 0514 */ addiu  $at, $zero, 0xA
/* 0518 */ beql   $t7, $at, .L6A8
/* 051C */ lw     $ra, 0x24($sp)
.L520:
/* 0520 */ beqz   $v0, .L674
/* 0524 */ nop
/* 0528 */ lh     $t8, 0x46($v0)
/* 052C */ addiu  $at, $zero, 0x8E
/* 0530 */ bne    $t8, $at, .L674
/* 0534 */ nop
/* 0538 */ beqz   $v0, .L674
/* 053C */ nop
/* 0540 */ lw     $t9, GOT_func_80016110($gp)
/* 0544 */ lh     $a0, 0xC($v1)
/* 0548 */ sw     $v0, 0x30($sp)
/* 054C */ jalr   $t9
/* 0550 */ nop
/* 0554 */ lui    $at, 0x437F
/* 0558 */ mtc1   $at, $f14
/* 055C */ lui    $at, 0x3F80
/* 0560 */ mtc1   $at, $f10
/* 0564 */ mtc1   $zero, $f16
/* 0568 */ lw     $gp, 0x20($sp)
/* 056C */ sub.s  $f18, $f10, $f0
/* 0570 */ lw     $a1, 0x30($sp)
/* 0574 */ mul.s  $f2, $f18, $f14
/* 0578 */ c.lt.s $f2, $f16
/* 057C */ mov.s  $f12, $f2
/* 0580 */ bc1fl  .L594
/* 0584 */ c.lt.s $f14, $f2
/* 0588 */ b      .L5A4
/* 058C */ mov.s  $f12, $f16
/* 0590 */ c.lt.s $f14, $f2
.L594:
/* 0594 */ nop
/* 0598 */ bc1fl  .L5A8
/* 059C */ swc1   $f12, 0x28($sp)
/* 05A0 */ mov.s  $f12, $f14
.L5A4:
/* 05A4 */ swc1   $f12, 0x28($sp)
.L5A8:
/* 05A8 */ lw     $t9, 0x68($a1)
/* 05AC */ or     $a0, $a1, $zero
/* 05B0 */ lw     $t0, 0x0($t9)
/* 05B4 */ lw     $t9, 0x24($t0)
/* 05B8 */ jalr   $t9
/* 05BC */ nop
/* 05C0 */ addiu  $at, $zero, 0x2
/* 05C4 */ lw     $gp, 0x20($sp)
/* 05C8 */ bne    $v0, $at, .L674
/* 05CC */ lwc1   $f12, 0x28($sp)
/* 05D0 */ cfc1   $t1, $31
/* 05D4 */ addiu  $a1, $zero, 0x1
/* 05D8 */ ctc1   $a1, $31
/* 05DC */ addiu  $a0, $zero, 0xFF
/* 05E0 */ lui    $at, 0x4F00
/* 05E4 */ cvt.w.s $f4, $f12
/* 05E8 */ cfc1   $a1, $31
/* 05EC */ nop
/* 05F0 */ andi   $a1, $a1, 0x78
/* 05F4 */ beql   $a1, $zero, .L644
/* 05F8 */ mfc1   $a1, $f4
/* 05FC */ mtc1   $at, $f4
/* 0600 */ addiu  $a1, $zero, 0x1
/* 0604 */ sub.s  $f4, $f12, $f4
/* 0608 */ ctc1   $a1, $31
/* 060C */ nop
/* 0610 */ cvt.w.s $f4, $f4
/* 0614 */ cfc1   $a1, $31
/* 0618 */ nop
/* 061C */ andi   $a1, $a1, 0x78
/* 0620 */ bnez   $a1, .L638
/* 0624 */ nop
/* 0628 */ mfc1   $a1, $f4
/* 062C */ lui    $at, 0x8000
/* 0630 */ b      .L650
/* 0634 */ or     $a1, $a1, $at
.L638:
/* 0638 */ b      .L650
/* 063C */ addiu  $a1, $zero, -0x1
/* 0640 */ mfc1   $a1, $f4
.L644:
/* 0644 */ nop
/* 0648 */ bltz   $a1, .L638
/* 064C */ nop
.L650:
/* 0650 */ lw     $t9, GOT_func_80036F6C($gp)
/* 0654 */ andi   $t2, $a1, 0xFF
/* 0658 */ sll    $a2, $t2, 16
/* 065C */ sra    $t3, $a2, 16
/* 0660 */ ctc1   $t1, $31
/* 0664 */ or     $a2, $t3, $zero
/* 0668 */ jalr   $t9
/* 066C */ or     $a1, $t2, $zero
/* 0670 */ lw     $gp, 0x20($sp)
.L674:
/* 0674 */ lw     $t9, GOT_func_80035000($gp)
/* 0678 */ lui    $at, 0x3F80
/* 067C */ mtc1   $at, $f6
/* 0680 */ lw     $t4, 0x48($sp)
/* 0684 */ or     $a0, $s0, $zero
/* 0688 */ lw     $a1, 0x3C($sp)
/* 068C */ lw     $a2, 0x40($sp)
/* 0690 */ lw     $a3, 0x44($sp)
/* 0694 */ sw     $t4, 0x10($sp)
/* 0698 */ jalr   $t9
/* 069C */ swc1   $f6, 0x14($sp)
/* 06A0 */ lw     $gp, 0x20($sp)
/* 06A4 */ lw     $ra, 0x24($sp)
.L6A8:
/* 06A8 */ lw     $s0, 0x1C($sp)
/* 06AC */ addiu  $sp, $sp, 0x38
/* 06B0 */ jr     $ra
/* 06B4 */ nop

# export 4
glabel SB_Propeller_free
/* 06B8 */ lui    $gp, 0x0
/* 06BC */ ori    $gp, $gp, 0x0
/* 06C0 */ nop
/* 06C4 */ addiu  $sp, $sp, -0x20
/* 06C8 */ sw     $ra, 0x1C($sp)
/* 06CC */ sw     $gp, 0x18($sp)
/* 06D0 */ sw     $a1, 0x24($sp)
/* 06D4 */ lw     $v0, 0xB8($a0)
/* 06D8 */ lw     $a1, 0x0($v0)
/* 06DC */ beql   $a1, $zero, .L708
/* 06E0 */ lw     $ra, 0x1C($sp)
/* 06E4 */ lw     $t6, GOT_D_8008C9A4($gp)
/* 06E8 */ or     $a0, $a1, $zero
/* 06EC */ lw     $t6, 0x0($t6)
/* 06F0 */ lw     $t7, 0x0($t6)
/* 06F4 */ lw     $t9, 0x1C($t7)  # D_8008C9A4[6]
/* 06F8 */ jalr   $t9
/* 06FC */ nop
/* 0700 */ lw     $gp, 0x18($sp)
/* 0704 */ lw     $ra, 0x1C($sp)
.L708:
/* 0708 */ addiu  $sp, $sp, 0x20
/* 070C */ jr     $ra
/* 0710 */ nop

# export 5
glabel SB_Propeller_getModelFlags
/* 0714 */ sw     $a0, 0x0($sp)
/* 0718 */ or     $v0, $zero, $zero
/* 071C */ jr     $ra
/* 0720 */ nop

# export 6
glabel SB_Propeller_getStateSize
/* 0724 */ sw     $a0, 0x0($sp)
/* 0728 */ sw     $a1, 0x4($sp)
/* 072C */ addiu  $v0, $zero, 0x10
/* 0730 */ jr     $ra
/* 0734 */ nop
/* 0738 */ nop
/* 073C */ nop

dll_rodata
ro_0:
    .word 0x3E4CCCCD  # 0.2f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000258
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
