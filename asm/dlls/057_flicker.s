# DLL 57 (id 0x39): flicker (flickering pair of colours started by an effect record)
# text 0xD90, rodata 0x20, data 0x20, bss 0x80
.include "dll.inc"

dll_header 4, 1, 1
dll_ctor   flicker_ctor
dll_dtor   flicker_dtor
dll_export flickerInit  # 0
dll_export flickerStart  # 1
dll_export flickerGetColours  # 2
dll_export flickerUpdate  # 3
dll_header_end

dll_got
got_import gDLL_gameplay, 0x10
got_import D_8008C950, 0x14
got_import mathRnd, 0x18
got_import coss, 0x1C
dll_gp_relocs
    .word flickerInit
    .word flickerStart
    .word flickerGetColours
    .word flickerUpdate
    .word flickerSet
    .word flickerChange
dll_data_relocs
dll_got_end

dll_text

glabel flicker_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel flicker_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Clears both colours.
# export 0
glabel flickerInit
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lw     $v0, GOT_data($gp)
/* 0028 */ lw     $v1, GOT_bss($gp)
/* 002C */ lw     $a0, GOT_data($gp)
/* 0030 */ lui    $at, 0x3F80
/* 0034 */ mtc1   $at, $f0
/* 0038 */ addiu  $v0, $v0, %lo(data_0)
/* 003C */ addiu  $v1, $v1, %lo(bss_30)
/* 0040 */ addiu  $a0, $a0, %lo(data_18)
/* 0044 */ sw     $zero, 0x0($v0)
/* 0048 */ sw     $zero, 0x4($v0)
/* 004C */ sw     $zero, 0x8($v0)
/* 0050 */ sw     $zero, 0xC($v0)
/* 0054 */ sw     $zero, 0x10($v0)
/* 0058 */ sw     $zero, 0x14($v0)
/* 005C */ sb     $zero, 0x24($v1)
/* 0060 */ sb     $zero, 0x4C($v1)
/* 0064 */ swc1   $f0, 0x0($a0)
/* 0068 */ swc1   $f0, 0x4($a0)
/* 006C */ jr     $ra
/* 0070 */ nop

# Starts, changes or ends a flickering colour from an effect record.
# export 1
glabel flickerStart
/* 0074 */ lui    $gp, 0x0
/* 0078 */ ori    $gp, $gp, 0x0
/* 007C */ nop
/* 0080 */ addiu  $sp, $sp, -0x20
/* 0084 */ sw     $ra, 0x1C($sp)
/* 0088 */ sw     $gp, 0x18($sp)
/* 008C */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 0090 */ sw     $a0, 0x20($sp)
/* 0094 */ lw     $t6, 0x0($t6)
/* 0098 */ lw     $t7, 0x0($t6)
/* 009C */ lw     $t9, 0x98($t7)  # gDLL_gameplay[37]
/* 00A0 */ jalr   $t9
/* 00A4 */ nop
/* 00A8 */ lw     $a0, 0x20($sp)
/* 00AC */ lw     $gp, 0x18($sp)
/* 00B0 */ lhu    $v1, 0x10($a0)
/* 00B4 */ slti   $at, $v1, 0x2
/* 00B8 */ bnez   $at, .LD8
/* 00BC */ sll    $t1, $v1, 1
/* 00C0 */ lhu    $t8, 0xE($a0)
/* 00C4 */ addu   $t2, $v0, $t1
/* 00C8 */ addiu  $t3, $zero, 0x1
/* 00CC */ addiu  $t0, $t8, -0x1
/* 00D0 */ sh     $t0, 0x8($t2)
/* 00D4 */ sh     $t3, 0x10($a0)
.LD8:
/* 00D8 */ lbu    $v1, 0x12($a0)
/* 00DC */ andi   $t4, $v1, 0x1
/* 00E0 */ beqz   $t4, .L140
/* 00E4 */ andi   $t1, $v1, 0x2
/* 00E8 */ lhu    $t5, 0x10($a0)
/* 00EC */ lw     $t7, GOT_bss($gp)
/* 00F0 */ sll    $t6, $t5, 2
/* 00F4 */ addu   $t6, $t6, $t5
/* 00F8 */ sll    $t6, $t6, 3
/* 00FC */ addiu  $t7, $t7, %lo(bss_30)
/* 0100 */ addu   $t9, $t6, $t7
/* 0104 */ lbu    $t8, 0x24($t9)
/* 0108 */ bnez   $t8, .L128
/* 010C */ nop
/* 0110 */ lw     $t9, GOT_text($gp)
/* 0114 */ addiu  $t9, $t9, %lo(flickerSet)
/* 0118 */ jalr   $t9
/* 011C */ nop
/* 0120 */ b      .L180
/* 0124 */ lw     $gp, 0x18($sp)
.L128:
/* 0128 */ lw     $t9, GOT_text($gp)
/* 012C */ addiu  $t9, $t9, %lo(flickerChange)
/* 0130 */ jalr   $t9
/* 0134 */ nop
/* 0138 */ b      .L180
/* 013C */ lw     $gp, 0x18($sp)
.L140:
/* 0140 */ beql   $t1, $zero, .L184
/* 0144 */ lw     $ra, 0x1C($sp)
/* 0148 */ lhu    $t0, 0x10($a0)
/* 014C */ lw     $t3, GOT_bss($gp)
/* 0150 */ sll    $t2, $t0, 2
/* 0154 */ addu   $t2, $t2, $t0
/* 0158 */ sll    $t2, $t2, 3
/* 015C */ addiu  $t3, $t3, %lo(bss_30)
/* 0160 */ addu   $t4, $t2, $t3
/* 0164 */ sb     $zero, 0x24($t4)
/* 0168 */ lhu    $t7, 0x10($a0)
/* 016C */ lhu    $t5, 0xE($a0)
/* 0170 */ sll    $t9, $t7, 1
/* 0174 */ addu   $t8, $v0, $t9
/* 0178 */ addiu  $t6, $t5, -0x1
/* 017C */ sh     $t6, 0x8($t8)
.L180:
/* 0180 */ lw     $ra, 0x1C($sp)
.L184:
/* 0184 */ addiu  $sp, $sp, 0x20
/* 0188 */ jr     $ra
/* 018C */ nop

# Returns the two colours.
# export 2
glabel flickerGetColours
/* 0190 */ lui    $gp, 0x0
/* 0194 */ ori    $gp, $gp, 0x0
/* 0198 */ nop
/* 019C */ lw     $v0, GOT_data($gp)
/* 01A0 */ addiu  $v0, $v0, %lo(data_0)
/* 01A4 */ lw     $t6, 0x0($v0)
/* 01A8 */ sw     $t6, 0x0($a0)
/* 01AC */ lw     $t7, 0x4($v0)
/* 01B0 */ sw     $t7, 0x0($a1)
/* 01B4 */ lw     $t8, 0x8($v0)
/* 01B8 */ sw     $t8, 0x0($a2)
/* 01BC */ lw     $t9, 0xC($v0)
/* 01C0 */ sw     $t9, 0x0($a3)
/* 01C4 */ lw     $t1, 0x10($sp)
/* 01C8 */ lw     $t0, 0x10($v0)
/* 01CC */ sw     $t0, 0x0($t1)
/* 01D0 */ lw     $t3, 0x14($sp)
/* 01D4 */ lw     $t2, 0x14($v0)
/* 01D8 */ sw     $t2, 0x0($t3)
/* 01DC */ jr     $ra
/* 01E0 */ nop

# Per frame: moves both colours between two values, or blends to a new one.
# export 3
glabel flickerUpdate
/* 01E4 */ lui    $gp, 0x0
/* 01E8 */ ori    $gp, $gp, 0x0
/* 01EC */ nop
/* 01F0 */ addiu  $sp, $sp, -0x88
/* 01F4 */ sw     $ra, 0x64($sp)
/* 01F8 */ sw     $fp, 0x60($sp)
/* 01FC */ sw     $gp, 0x5C($sp)
/* 0200 */ sw     $s7, 0x58($sp)
/* 0204 */ sw     $s6, 0x54($sp)
/* 0208 */ sw     $s5, 0x50($sp)
/* 020C */ sw     $s4, 0x4C($sp)
/* 0210 */ sw     $s3, 0x48($sp)
/* 0214 */ sw     $s2, 0x44($sp)
/* 0218 */ sw     $s1, 0x40($sp)
/* 021C */ sw     $s0, 0x3C($sp)
/* 0220 */ sdc1   $f28, 0x30($sp)
/* 0224 */ sdc1   $f26, 0x28($sp)
/* 0228 */ sdc1   $f24, 0x20($sp)
/* 022C */ sdc1   $f22, 0x18($sp)
/* 0230 */ sdc1   $f20, 0x10($sp)
/* 0234 */ lui    $at, 0x437F
/* 0238 */ mtc1   $at, $f28
/* 023C */ lw     $at, GOT_ro($gp)
/* 0240 */ lw     $fp, GOT_bss($gp)
/* 0244 */ lw     $s7, GOT_data($gp)
/* 0248 */ lwc1   $f26, %lo(ro_0)($at)
/* 024C */ lui    $at, 0x4334
/* 0250 */ lw     $s5, GOT_bss($gp)
/* 0254 */ lw     $s3, GOT_data($gp)
/* 0258 */ mtc1   $at, $f22
/* 025C */ lui    $at, 0x3F80
/* 0260 */ mtc1   $at, $f20
/* 0264 */ mtc1   $zero, $f24
/* 0268 */ addiu  $s4, $zero, 0x2
/* 026C */ or     $s1, $zero, $zero
/* 0270 */ addiu  $s6, $zero, 0xFF
/* 0274 */ addiu  $s2, $zero, 0xC
/* 0278 */ addiu  $fp, $fp, %lo(bss_0)
/* 027C */ addiu  $s7, $s7, %lo(data_18)
/* 0280 */ addiu  $s5, $s5, %lo(bss_18)
/* 0284 */ addiu  $s3, $s3, %lo(data_0)
.L288:
/* 0288 */ lw     $t7, GOT_bss($gp)
/* 028C */ sll    $t6, $s1, 2
/* 0290 */ addu   $t6, $t6, $s1
/* 0294 */ sll    $t6, $t6, 3
/* 0298 */ addiu  $t7, $t7, %lo(bss_30)
/* 029C */ addu   $s0, $t6, $t7
/* 02A0 */ lbu    $t8, 0x1A($s0)
/* 02A4 */ andi   $t9, $t8, 0x8
/* 02A8 */ beql   $t9, $zero, .L73C
/* 02AC */ sll    $t9, $s1, 2
/* 02B0 */ lw     $t5, GOT_D_8008C950($gp)
/* 02B4 */ lwc1   $f4, 0x10($s0)
/* 02B8 */ lui    $at, 0x4F80
/* 02BC */ lbu    $t5, 0x0($t5)
/* 02C0 */ mul.s  $f6, $f22, $f4
/* 02C4 */ mtc1   $t5, $f8
/* 02C8 */ bgez   $t5, .L2DC
/* 02CC */ cvt.s.w $f10, $f8
/* 02D0 */ mtc1   $at, $f16
/* 02D4 */ nop
/* 02D8 */ add.s  $f10, $f10, $f16
.L2DC:
/* 02DC */ mul.s  $f18, $f6, $f10
/* 02E0 */ lwc1   $f4, 0xC($s0)
/* 02E4 */ add.s  $f8, $f4, $f18
/* 02E8 */ swc1   $f8, 0xC($s0)
/* 02EC */ lwc1   $f0, 0xC($s0)
/* 02F0 */ c.lt.s $f22, $f0
/* 02F4 */ nop
/* 02F8 */ bc1f   .L3F8
/* 02FC */ nop
/* 0300 */ lbu    $a1, 0x21($s0)
/* 0304 */ swc1   $f24, 0xC($s0)
/* 0308 */ bnez   $a1, .L3D4
/* 030C */ nop
/* 0310 */ lw     $t9, GOT_mathRnd($gp)
/* 0314 */ lh     $a0, 0x16($s0)
/* 0318 */ lh     $a1, 0x18($s0)
/* 031C */ jalr   $t9
/* 0320 */ nop
/* 0324 */ lh     $t6, 0x18($s0)
/* 0328 */ lui    $at, 0x3F00
/* 032C */ mtc1   $at, $f10
/* 0330 */ subu   $t7, $t6, $v0
/* 0334 */ mtc1   $t7, $f16
/* 0338 */ addiu  $t9, $zero, 0x1
/* 033C */ lui    $at, 0x4F00
/* 0340 */ cvt.s.w $f6, $f16
/* 0344 */ lw     $gp, 0x5C($sp)
/* 0348 */ mul.s  $f4, $f6, $f10
/* 034C */ cfc1   $t8, $31
/* 0350 */ ctc1   $t9, $31
/* 0354 */ nop
/* 0358 */ cvt.w.s $f18, $f4
/* 035C */ cfc1   $t9, $31
/* 0360 */ nop
/* 0364 */ andi   $t9, $t9, 0x78
/* 0368 */ beql   $t9, $zero, .L3B8
/* 036C */ mfc1   $t9, $f18
/* 0370 */ mtc1   $at, $f18
/* 0374 */ addiu  $t9, $zero, 0x1
/* 0378 */ sub.s  $f18, $f4, $f18
/* 037C */ ctc1   $t9, $31
/* 0380 */ nop
/* 0384 */ cvt.w.s $f18, $f18
/* 0388 */ cfc1   $t9, $31
/* 038C */ nop
/* 0390 */ andi   $t9, $t9, 0x78
/* 0394 */ bnez   $t9, .L3AC
/* 0398 */ nop
/* 039C */ mfc1   $t9, $f18
/* 03A0 */ lui    $at, 0x8000
/* 03A4 */ b      .L3C4
/* 03A8 */ or     $t9, $t9, $at
.L3AC:
/* 03AC */ b      .L3C4
/* 03B0 */ addiu  $t9, $zero, -0x1
/* 03B4 */ mfc1   $t9, $f18
.L3B8:
/* 03B8 */ nop
/* 03BC */ bltz   $t9, .L3AC
/* 03C0 */ nop
.L3C4:
/* 03C4 */ ctc1   $t8, $31
/* 03C8 */ sb     $t9, 0x22($s0)
/* 03CC */ b      .L3F8
/* 03D0 */ lwc1   $f0, 0xC($s0)
.L3D4:
/* 03D4 */ lw     $t9, GOT_mathRnd($gp)
/* 03D8 */ lh     $a0, 0x16($s0)
/* 03DC */ jalr   $t9
/* 03E0 */ nop
/* 03E4 */ lh     $t5, 0x16($s0)
/* 03E8 */ lw     $gp, 0x5C($sp)
/* 03EC */ lwc1   $f0, 0xC($s0)
/* 03F0 */ addu   $t6, $v0, $t5
/* 03F4 */ sb     $t6, 0x22($s0)
.L3F8:
/* 03F8 */ lw     $at, GOT_ro($gp)
/* 03FC */ lw     $t9, GOT_coss($gp)
/* 0400 */ lwc1   $f8, %lo(ro_4)($at)
/* 0404 */ mul.s  $f16, $f0, $f8
/* 0408 */ trunc.w.s $f6, $f16
/* 040C */ mfc1   $a0, $f6
/* 0410 */ nop
/* 0414 */ sll    $t8, $a0, 16
/* 0418 */ jalr   $t9
/* 041C */ sra    $a0, $t8, 16
/* 0420 */ lw     $gp, 0x5C($sp)
/* 0424 */ mtc1   $v0, $f10
/* 0428 */ sll    $t9, $s1, 2
/* 042C */ lw     $at, GOT_ro($gp)
/* 0430 */ cvt.s.w $f4, $f10
/* 0434 */ lwc1   $f18, %lo(ro_8)($at)
/* 0438 */ lui    $at, 0xBF80
/* 043C */ div.s  $f0, $f4, $f18
/* 0440 */ c.lt.s $f0, $f24
/* 0444 */ mov.s  $f12, $f0
/* 0448 */ bc1fl  .L464
/* 044C */ lbu    $a3, 0x22($s0)
/* 0450 */ mtc1   $at, $f8
/* 0454 */ nop
/* 0458 */ mul.s  $f12, $f0, $f8
/* 045C */ nop
/* 0460 */ lbu    $a3, 0x22($s0)
.L464:
/* 0464 */ sub.s  $f4, $f20, $f12
/* 0468 */ lui    $at, 0x4F80
/* 046C */ mtc1   $a3, $f16
/* 0470 */ bgez   $a3, .L484
/* 0474 */ cvt.s.w $f6, $f16
/* 0478 */ mtc1   $at, $f10
/* 047C */ nop
/* 0480 */ add.s  $f6, $f6, $f10
.L484:
/* 0484 */ lh     $t5, 0x18($s0)
/* 0488 */ mul.s  $f18, $f6, $f4
/* 048C */ addu   $a2, $s7, $t9
/* 0490 */ mtc1   $t5, $f8
/* 0494 */ lwc1   $f0, 0x0($a2)
/* 0498 */ cvt.s.w $f16, $f8
/* 049C */ c.lt.s $f0, $f20
/* 04A0 */ sub.s  $f10, $f16, $f18
/* 04A4 */ trunc.w.s $f6, $f10
/* 04A8 */ mfc1   $t0, $f6
/* 04AC */ nop
/* 04B0 */ sll    $t7, $t0, 16
/* 04B4 */ bc1f   .L5A8
/* 04B8 */ sra    $t0, $t7, 16
/* 04BC */ multu  $s1, $s2
/* 04C0 */ mflo   $v1
/* 04C4 */ addu   $v0, $s5, $v1
/* 04C8 */ addu   $a1, $fp, $v1
/* 04CC */ lw     $a3, 0x0($a1)
/* 04D0 */ lw     $t5, 0x0($v0)
/* 04D4 */ lw     $t0, 0x4($a1)
/* 04D8 */ mtc1   $a3, $f18
/* 04DC */ subu   $t6, $t5, $a3
/* 04E0 */ mtc1   $t6, $f4
/* 04E4 */ lw     $t5, 0x4($v0)
/* 04E8 */ cvt.s.w $f10, $f18
/* 04EC */ lw     $t1, 0x8($a1)
/* 04F0 */ subu   $t6, $t5, $t0
/* 04F4 */ lw     $t5, 0x8($v0)
/* 04F8 */ addu   $a0, $s3, $v1
/* 04FC */ cvt.s.w $f8, $f4
/* 0500 */ mul.s  $f16, $f8, $f0
/* 0504 */ mtc1   $t6, $f8
/* 0508 */ subu   $t6, $t5, $t1
/* 050C */ cvt.s.w $f18, $f8
/* 0510 */ add.s  $f6, $f16, $f10
/* 0514 */ mtc1   $t0, $f10
/* 0518 */ mul.s  $f16, $f18, $f0
/* 051C */ mtc1   $t6, $f18
/* 0520 */ trunc.w.s $f4, $f6
/* 0524 */ cvt.s.w $f6, $f10
/* 0528 */ mfc1   $t2, $f4
/* 052C */ nop
/* 0530 */ sll    $t8, $t2, 16
/* 0534 */ cvt.s.w $f10, $f18
/* 0538 */ sra    $t2, $t8, 16
/* 053C */ sw     $t2, 0x0($a0)
/* 0540 */ sh     $t2, 0x68($sp)
/* 0544 */ add.s  $f4, $f16, $f6
/* 0548 */ mtc1   $t1, $f6
/* 054C */ mul.s  $f16, $f10, $f0
/* 0550 */ add.s  $f10, $f0, $f26
/* 0554 */ swc1   $f10, 0x0($a2)
/* 0558 */ trunc.w.s $f8, $f4
/* 055C */ cvt.s.w $f4, $f6
/* 0560 */ mfc1   $t3, $f8
/* 0564 */ lwc1   $f6, 0x0($a2)
/* 0568 */ sll    $t8, $t3, 16
/* 056C */ c.lt.s $f20, $f6
/* 0570 */ sra    $t3, $t8, 16
/* 0574 */ add.s  $f8, $f16, $f4
/* 0578 */ sw     $t3, 0x4($a0)
/* 057C */ sh     $t3, 0x6A($sp)
/* 0580 */ trunc.w.s $f18, $f8
/* 0584 */ mfc1   $t4, $f18
/* 0588 */ nop
/* 058C */ sll    $t8, $t4, 16
/* 0590 */ sra    $t9, $t8, 16
/* 0594 */ sw     $t9, 0x8($a0)
/* 0598 */ bc1f   .L6C8
/* 059C */ sh     $t9, 0x6C($sp)
/* 05A0 */ b      .L6C8
/* 05A4 */ swc1   $f20, 0x0($a2)
.L5A8:
/* 05A8 */ lh     $t5, 0x16($s0)
/* 05AC */ mtc1   $t0, $f8
/* 05B0 */ lbu    $v0, 0x1E($s0)
/* 05B4 */ addu   $t6, $a3, $t5
/* 05B8 */ mtc1   $t6, $f16
/* 05BC */ cvt.s.w $f18, $f8
/* 05C0 */ lbu    $t8, 0x1B($s0)
/* 05C4 */ multu  $s1, $s2
/* 05C8 */ lui    $at, 0x4F80
/* 05CC */ subu   $t9, $t8, $v0
/* 05D0 */ cvt.s.w $f4, $f16
/* 05D4 */ mtc1   $t9, $f8
/* 05D8 */ div.s  $f10, $f18, $f28
/* 05DC */ mflo   $t7
/* 05E0 */ addu   $a0, $s3, $t7
/* 05E4 */ cvt.s.w $f18, $f8
/* 05E8 */ div.s  $f2, $f4, $f28
/* 05EC */ sub.s  $f6, $f10, $f2
/* 05F0 */ mul.s  $f16, $f12, $f6
/* 05F4 */ mtc1   $v0, $f6
/* 05F8 */ add.s  $f4, $f16, $f2
/* 05FC */ cvt.s.w $f16, $f6
/* 0600 */ sub.s  $f0, $f20, $f4
/* 0604 */ mul.s  $f10, $f18, $f0
/* 0608 */ bgezl  $v0, .L620
/* 060C */ lbu    $v1, 0x1F($s0)
/* 0610 */ mtc1   $at, $f4
/* 0614 */ nop
/* 0618 */ add.s  $f16, $f16, $f4
/* 061C */ lbu    $v1, 0x1F($s0)
.L620:
/* 0620 */ lbu    $t7, 0x1C($s0)
/* 0624 */ add.s  $f8, $f10, $f16
/* 0628 */ mtc1   $v1, $f16
/* 062C */ subu   $t8, $t7, $v1
/* 0630 */ mtc1   $t8, $f6
/* 0634 */ trunc.w.s $f18, $f8
/* 0638 */ lui    $at, 0x4F80
/* 063C */ cvt.s.w $f4, $f6
/* 0640 */ mfc1   $t6, $f18
/* 0644 */ nop
/* 0648 */ sw     $t6, 0x0($a0)
/* 064C */ cvt.s.w $f8, $f16
/* 0650 */ mul.s  $f10, $f4, $f0
/* 0654 */ bgezl  $v1, .L66C
/* 0658 */ lbu    $a1, 0x20($s0)
/* 065C */ mtc1   $at, $f18
/* 0660 */ nop
/* 0664 */ add.s  $f8, $f8, $f18
/* 0668 */ lbu    $a1, 0x20($s0)
.L66C:
/* 066C */ lbu    $t6, 0x1D($s0)
/* 0670 */ add.s  $f6, $f10, $f8
/* 0674 */ mtc1   $a1, $f8
/* 0678 */ subu   $t7, $t6, $a1
/* 067C */ mtc1   $t7, $f16
/* 0680 */ trunc.w.s $f4, $f6
/* 0684 */ lui    $at, 0x4F80
/* 0688 */ cvt.s.w $f18, $f16
/* 068C */ mfc1   $t5, $f4
/* 0690 */ nop
/* 0694 */ sw     $t5, 0x4($a0)
/* 0698 */ cvt.s.w $f6, $f8
/* 069C */ mul.s  $f10, $f18, $f0
/* 06A0 */ bgezl  $a1, .L6B8
/* 06A4 */ add.s  $f16, $f10, $f6
/* 06A8 */ mtc1   $at, $f4
/* 06AC */ nop
/* 06B0 */ add.s  $f6, $f6, $f4
/* 06B4 */ add.s  $f16, $f10, $f6
.L6B8:
/* 06B8 */ trunc.w.s $f18, $f16
/* 06BC */ mfc1   $t9, $f18
/* 06C0 */ nop
/* 06C4 */ sw     $t9, 0x8($a0)
.L6C8:
/* 06C8 */ c.eq.s $f20, $f20
/* 06CC */ nop
/* 06D0 */ bc1tl  .L8DC
/* 06D4 */ lw     $v0, 0x0($a0)
/* 06D8 */ lw     $t5, 0x0($a0)
/* 06DC */ lw     $t8, 0x4($a0)
/* 06E0 */ lw     $t6, 0x8($a0)
/* 06E4 */ mtc1   $t5, $f8
/* 06E8 */ mtc1   $t8, $f16
/* 06EC */ cvt.s.w $f4, $f8
/* 06F0 */ cvt.s.w $f18, $f16
/* 06F4 */ mul.s  $f10, $f4, $f20
/* 06F8 */ trunc.w.s $f6, $f10
/* 06FC */ mtc1   $t6, $f10
/* 0700 */ mul.s  $f8, $f18, $f20
/* 0704 */ mfc1   $t7, $f6
/* 0708 */ nop
/* 070C */ sw     $t7, 0x0($a0)
/* 0710 */ cvt.s.w $f6, $f10
/* 0714 */ trunc.w.s $f4, $f8
/* 0718 */ mul.s  $f16, $f6, $f20
/* 071C */ mfc1   $t5, $f4
/* 0720 */ nop
/* 0724 */ sw     $t5, 0x4($a0)
/* 0728 */ trunc.w.s $f18, $f16
/* 072C */ mfc1   $t8, $f18
/* 0730 */ b      .L8D8
/* 0734 */ sw     $t8, 0x8($a0)
/* 0738 */ sll    $t9, $s1, 2
.L73C:
/* 073C */ addu   $a2, $s7, $t9
/* 0740 */ lwc1   $f0, 0x0($a2)
/* 0744 */ c.lt.s $f0, $f20
/* 0748 */ nop
/* 074C */ bc1f   .L840
/* 0750 */ nop
/* 0754 */ multu  $s1, $s2
/* 0758 */ mflo   $v1
/* 075C */ addu   $v0, $s5, $v1
/* 0760 */ addu   $a1, $fp, $v1
/* 0764 */ lw     $a3, 0x0($a1)
/* 0768 */ lw     $t5, 0x0($v0)
/* 076C */ lw     $t0, 0x4($a1)
/* 0770 */ mtc1   $a3, $f6
/* 0774 */ subu   $t6, $t5, $a3
/* 0778 */ mtc1   $t6, $f8
/* 077C */ lw     $t5, 0x4($v0)
/* 0780 */ cvt.s.w $f16, $f6
/* 0784 */ lw     $t1, 0x8($a1)
/* 0788 */ subu   $t6, $t5, $t0
/* 078C */ lw     $t5, 0x8($v0)
/* 0790 */ addu   $a0, $s3, $v1
/* 0794 */ cvt.s.w $f4, $f8
/* 0798 */ mul.s  $f10, $f4, $f0
/* 079C */ mtc1   $t6, $f4
/* 07A0 */ subu   $t6, $t5, $t1
/* 07A4 */ cvt.s.w $f6, $f4
/* 07A8 */ add.s  $f18, $f10, $f16
/* 07AC */ mtc1   $t0, $f16
/* 07B0 */ mul.s  $f10, $f6, $f0
/* 07B4 */ mtc1   $t6, $f6
/* 07B8 */ trunc.w.s $f8, $f18
/* 07BC */ cvt.s.w $f18, $f16
/* 07C0 */ mfc1   $t2, $f8
/* 07C4 */ nop
/* 07C8 */ sll    $t8, $t2, 16
/* 07CC */ cvt.s.w $f16, $f6
/* 07D0 */ sra    $t2, $t8, 16
/* 07D4 */ sw     $t2, 0x0($a0)
/* 07D8 */ sh     $t2, 0x68($sp)
/* 07DC */ add.s  $f8, $f10, $f18
/* 07E0 */ mtc1   $t1, $f18
/* 07E4 */ mul.s  $f10, $f16, $f0
/* 07E8 */ add.s  $f16, $f0, $f26
/* 07EC */ swc1   $f16, 0x0($a2)
/* 07F0 */ trunc.w.s $f4, $f8
/* 07F4 */ cvt.s.w $f8, $f18
/* 07F8 */ mfc1   $t3, $f4
/* 07FC */ lwc1   $f18, 0x0($a2)
/* 0800 */ sll    $t8, $t3, 16
/* 0804 */ c.lt.s $f20, $f18
/* 0808 */ sra    $t3, $t8, 16
/* 080C */ add.s  $f4, $f10, $f8
/* 0810 */ sw     $t3, 0x4($a0)
/* 0814 */ sh     $t3, 0x6A($sp)
/* 0818 */ trunc.w.s $f6, $f4
/* 081C */ mfc1   $t4, $f6
/* 0820 */ nop
/* 0824 */ sll    $t8, $t4, 16
/* 0828 */ sra    $t9, $t8, 16
/* 082C */ sw     $t9, 0x8($a0)
/* 0830 */ bc1f   .L868
/* 0834 */ sh     $t9, 0x6C($sp)
/* 0838 */ b      .L868
/* 083C */ swc1   $f20, 0x0($a2)
.L840:
/* 0840 */ multu  $s1, $s2
/* 0844 */ mflo   $v1
/* 0848 */ addu   $v0, $s5, $v1
/* 084C */ lw     $t5, 0x0($v0)
/* 0850 */ lw     $t6, 0x4($v0)
/* 0854 */ lw     $t7, 0x8($v0)
/* 0858 */ addu   $a0, $s3, $v1
/* 085C */ sw     $t5, 0x0($a0)
/* 0860 */ sw     $t6, 0x4($a0)
/* 0864 */ sw     $t7, 0x8($a0)
.L868:
/* 0868 */ c.eq.s $f20, $f20
/* 086C */ nop
/* 0870 */ bc1tl  .L8DC
/* 0874 */ lw     $v0, 0x0($a0)
/* 0878 */ lw     $t8, 0x0($a0)
/* 087C */ lw     $t6, 0x4($a0)
/* 0880 */ lw     $t9, 0x8($a0)
/* 0884 */ mtc1   $t8, $f10
/* 0888 */ mtc1   $t6, $f16
/* 088C */ cvt.s.w $f8, $f10
/* 0890 */ cvt.s.w $f18, $f16
/* 0894 */ mul.s  $f4, $f8, $f20
/* 0898 */ trunc.w.s $f6, $f4
/* 089C */ mtc1   $t9, $f4
/* 08A0 */ mul.s  $f10, $f18, $f20
/* 08A4 */ mfc1   $t5, $f6
/* 08A8 */ nop
/* 08AC */ sw     $t5, 0x0($a0)
/* 08B0 */ cvt.s.w $f6, $f4
/* 08B4 */ trunc.w.s $f8, $f10
/* 08B8 */ mul.s  $f16, $f6, $f20
/* 08BC */ mfc1   $t8, $f8
/* 08C0 */ nop
/* 08C4 */ sw     $t8, 0x4($a0)
/* 08C8 */ trunc.w.s $f18, $f16
/* 08CC */ mfc1   $t6, $f18
/* 08D0 */ nop
/* 08D4 */ sw     $t6, 0x8($a0)
.L8D8:
/* 08D8 */ lw     $v0, 0x0($a0)
.L8DC:
/* 08DC */ addiu  $s1, $s1, 0x1
/* 08E0 */ sll    $t7, $s1, 16
/* 08E4 */ slti   $at, $v0, 0x100
/* 08E8 */ bnez   $at, .L8F8
/* 08EC */ addiu  $s4, $s4, -0x1
/* 08F0 */ b      .L904
/* 08F4 */ sw     $s6, 0x0($a0)
.L8F8:
/* 08F8 */ bgezl  $v0, .L908
/* 08FC */ lw     $v0, 0x4($a0)
/* 0900 */ sw     $zero, 0x0($a0)
.L904:
/* 0904 */ lw     $v0, 0x4($a0)
.L908:
/* 0908 */ sll    $t9, $s4, 16
/* 090C */ sra    $s4, $t9, 16
/* 0910 */ slti   $at, $v0, 0x100
/* 0914 */ bnez   $at, .L924
/* 0918 */ nop
/* 091C */ b      .L930
/* 0920 */ sw     $s6, 0x4($a0)
.L924:
/* 0924 */ bgezl  $v0, .L934
/* 0928 */ lw     $v0, 0x8($a0)
/* 092C */ sw     $zero, 0x4($a0)
.L930:
/* 0930 */ lw     $v0, 0x8($a0)
.L934:
/* 0934 */ slti   $at, $v0, 0x100
/* 0938 */ bnez   $at, .L948
/* 093C */ nop
/* 0940 */ b      .L954
/* 0944 */ sw     $s6, 0x8($a0)
.L948:
/* 0948 */ bgez   $v0, .L954
/* 094C */ nop
/* 0950 */ sw     $zero, 0x8($a0)
.L954:
/* 0954 */ bnez   $s4, .L288
/* 0958 */ sra    $s1, $t7, 16
/* 095C */ lw     $ra, 0x64($sp)
/* 0960 */ ldc1   $f20, 0x10($sp)
/* 0964 */ ldc1   $f22, 0x18($sp)
/* 0968 */ ldc1   $f24, 0x20($sp)
/* 096C */ ldc1   $f26, 0x28($sp)
/* 0970 */ ldc1   $f28, 0x30($sp)
/* 0974 */ lw     $s0, 0x3C($sp)
/* 0978 */ lw     $s1, 0x40($sp)
/* 097C */ lw     $s2, 0x44($sp)
/* 0980 */ lw     $s3, 0x48($sp)
/* 0984 */ lw     $s4, 0x4C($sp)
/* 0988 */ lw     $s5, 0x50($sp)
/* 098C */ lw     $s6, 0x54($sp)
/* 0990 */ lw     $s7, 0x58($sp)
/* 0994 */ lw     $fp, 0x60($sp)
/* 0998 */ jr     $ra
/* 099C */ addiu  $sp, $sp, 0x88

# Fills in a colour that was not in use.
glabel flickerSet
/* 09A0 */ lui    $gp, 0x0
/* 09A4 */ ori    $gp, $gp, 0x0
/* 09A8 */ nop
/* 09AC */ addiu  $sp, $sp, -0x28
/* 09B0 */ sw     $ra, 0x1C($sp)
/* 09B4 */ sw     $gp, 0x18($sp)
/* 09B8 */ or     $a2, $a0, $zero
/* 09BC */ lh     $a3, 0x10($a2)
/* 09C0 */ lw     $t7, GOT_bss($gp)
/* 09C4 */ or     $a0, $zero, $zero
/* 09C8 */ sll    $t6, $a3, 2
/* 09CC */ addu   $t6, $t6, $a3
/* 09D0 */ sll    $t6, $t6, 3
/* 09D4 */ addiu  $t7, $t7, %lo(bss_30)
/* 09D8 */ addu   $v1, $t6, $t7
/* 09DC */ sb     $a3, 0x25($v1)
/* 09E0 */ lbu    $t8, 0x1B($a2)
/* 09E4 */ addiu  $a1, $zero, 0xB4
/* 09E8 */ sh     $t8, 0x14($v1)
/* 09EC */ lbu    $t9, 0x12($a2)
/* 09F0 */ sb     $t9, 0x1A($v1)
/* 09F4 */ lhu    $t0, 0x0($a2)
/* 09F8 */ sw     $t0, 0x4($v1)
/* 09FC */ lbu    $t1, 0x15($a2)
/* 0A00 */ sb     $t1, 0x1B($v1)
/* 0A04 */ lbu    $t2, 0x16($a2)
/* 0A08 */ sb     $t2, 0x1C($v1)
/* 0A0C */ lbu    $t3, 0x17($a2)
/* 0A10 */ sb     $t3, 0x1D($v1)
/* 0A14 */ lbu    $t4, 0x18($a2)
/* 0A18 */ sb     $t4, 0x1E($v1)
/* 0A1C */ lbu    $t5, 0x19($a2)
/* 0A20 */ sb     $t5, 0x1F($v1)
/* 0A24 */ lbu    $t6, 0x1A($a2)
/* 0A28 */ sw     $a2, 0x28($sp)
/* 0A2C */ sw     $v1, 0x20($sp)
/* 0A30 */ sb     $t6, 0x20($v1)
/* 0A34 */ lw     $t9, GOT_mathRnd($gp)
/* 0A38 */ sh     $a3, 0x26($sp)
/* 0A3C */ jalr   $t9
/* 0A40 */ nop
/* 0A44 */ mtc1   $v0, $f4
/* 0A48 */ lw     $v1, 0x20($sp)
/* 0A4C */ lw     $gp, 0x18($sp)
/* 0A50 */ cvt.s.w $f6, $f4
/* 0A54 */ lw     $a2, 0x28($sp)
/* 0A58 */ swc1   $f6, 0xC($v1)
/* 0A5C */ lw     $t9, GOT_mathRnd($gp)
/* 0A60 */ lbu    $a1, 0x1D($a2)
/* 0A64 */ lbu    $a0, 0x1E($a2)
/* 0A68 */ jalr   $t9
/* 0A6C */ nop
/* 0A70 */ lw     $v1, 0x20($sp)
/* 0A74 */ lw     $a2, 0x28($sp)
/* 0A78 */ addiu  $at, $zero, 0xA
/* 0A7C */ sb     $v0, 0x22($v1)
/* 0A80 */ lbu    $a0, 0x22($a2)
/* 0A84 */ lw     $gp, 0x18($sp)
/* 0A88 */ lh     $a3, 0x26($sp)
/* 0A8C */ bne    $a0, $at, .LAA4
/* 0A90 */ nop
/* 0A94 */ lw     $at, GOT_ro($gp)
/* 0A98 */ lwc1   $f8, %lo(ro_C)($at)
/* 0A9C */ b      .LB34
/* 0AA0 */ swc1   $f8, 0x10($v1)
.LAA4:
/* 0AA4 */ beqz   $a0, .LAE8
/* 0AA8 */ addiu  $a1, $zero, 0xA
/* 0AAC */ mtc1   $a0, $f10
/* 0AB0 */ lui    $at, 0x4F80
/* 0AB4 */ bgez   $a0, .LAC8
/* 0AB8 */ cvt.s.w $f16, $f10
/* 0ABC */ mtc1   $at, $f18
/* 0AC0 */ nop
/* 0AC4 */ add.s  $f16, $f16, $f18
.LAC8:
/* 0AC8 */ lui    $at, 0x4270
/* 0ACC */ mtc1   $at, $f4
/* 0AD0 */ lui    $at, 0x3F80
/* 0AD4 */ mtc1   $at, $f8
/* 0AD8 */ mul.s  $f6, $f16, $f4
/* 0ADC */ div.s  $f10, $f8, $f6
/* 0AE0 */ b      .LB34
/* 0AE4 */ swc1   $f10, 0x10($v1)
.LAE8:
/* 0AE8 */ lw     $t9, GOT_mathRnd($gp)
/* 0AEC */ addiu  $a0, $zero, 0x1
/* 0AF0 */ sw     $v1, 0x20($sp)
/* 0AF4 */ sw     $a2, 0x28($sp)
/* 0AF8 */ jalr   $t9
/* 0AFC */ sh     $a3, 0x26($sp)
/* 0B00 */ mtc1   $v0, $f18
/* 0B04 */ lui    $at, 0x4270
/* 0B08 */ mtc1   $at, $f4
/* 0B0C */ cvt.s.w $f16, $f18
/* 0B10 */ lui    $at, 0x3F80
/* 0B14 */ mtc1   $at, $f6
/* 0B18 */ lw     $v1, 0x20($sp)
/* 0B1C */ lw     $gp, 0x18($sp)
/* 0B20 */ lw     $a2, 0x28($sp)
/* 0B24 */ mul.s  $f8, $f16, $f4
/* 0B28 */ lh     $a3, 0x26($sp)
/* 0B2C */ div.s  $f10, $f6, $f8
/* 0B30 */ swc1   $f10, 0x10($v1)
.LB34:
/* 0B34 */ lbu    $t7, 0x22($a2)
/* 0B38 */ lw     $t2, GOT_data($gp)
/* 0B3C */ mtc1   $zero, $f18
/* 0B40 */ sb     $t7, 0x23($v1)
/* 0B44 */ lbu    $t8, 0x1D($a2)
/* 0B48 */ sll    $t1, $a3, 2
/* 0B4C */ addiu  $t2, $t2, %lo(data_18)
/* 0B50 */ sh     $t8, 0x18($v1)
/* 0B54 */ lbu    $t9, 0x1E($a2)
/* 0B58 */ lw     $t5, GOT_bss($gp)
/* 0B5C */ addu   $t3, $t1, $t2
/* 0B60 */ sh     $t9, 0x16($v1)
/* 0B64 */ lbu    $t0, 0x23($a2)
/* 0B68 */ sll    $t4, $a3, 2
/* 0B6C */ subu   $t4, $t4, $a3
/* 0B70 */ sb     $t0, 0x21($v1)
/* 0B74 */ swc1   $f18, 0x0($t3)
/* 0B78 */ lbu    $t6, 0x18($a2)
/* 0B7C */ sll    $t4, $t4, 2
/* 0B80 */ addiu  $t5, $t5, %lo(bss_18)
/* 0B84 */ addu   $v0, $t4, $t5
/* 0B88 */ sw     $t6, 0x0($v0)
/* 0B8C */ lbu    $t7, 0x19($a2)
/* 0B90 */ addiu  $t9, $zero, 0x1
/* 0B94 */ sw     $t7, 0x4($v0)
/* 0B98 */ lbu    $t8, 0x1A($a2)
/* 0B9C */ sb     $t9, 0x24($v1)
/* 0BA0 */ sw     $t8, 0x8($v0)
/* 0BA4 */ lw     $ra, 0x1C($sp)
/* 0BA8 */ jr     $ra
/* 0BAC */ addiu  $sp, $sp, 0x28

# Starts the blend from the present colour to a new one.
glabel flickerChange
/* 0BB0 */ lui    $gp, 0x0
/* 0BB4 */ ori    $gp, $gp, 0x0
/* 0BB8 */ nop
/* 0BBC */ addiu  $sp, $sp, -0x28
/* 0BC0 */ sw     $ra, 0x1C($sp)
/* 0BC4 */ sw     $gp, 0x18($sp)
/* 0BC8 */ or     $a2, $a0, $zero
/* 0BCC */ lh     $a1, 0x10($a2)
/* 0BD0 */ lw     $t7, GOT_bss($gp)
/* 0BD4 */ lw     $t6, GOT_bss($gp)
/* 0BD8 */ sll    $t0, $a1, 2
/* 0BDC */ subu   $t0, $t0, $a1
/* 0BE0 */ sll    $t0, $t0, 2
/* 0BE4 */ addiu  $t7, $t7, %lo(bss_18)
/* 0BE8 */ addu   $v0, $t0, $t7
/* 0BEC */ lw     $t3, GOT_data($gp)
/* 0BF0 */ addiu  $t6, $t6, %lo(bss_0)
/* 0BF4 */ lw     $t8, 0x0($v0)
/* 0BF8 */ lw     $t9, 0x4($v0)
/* 0BFC */ lw     $t1, 0x8($v0)
/* 0C00 */ addu   $a3, $t0, $t6
/* 0C04 */ mtc1   $zero, $f4
/* 0C08 */ sll    $t2, $a1, 2
/* 0C0C */ addiu  $t3, $t3, %lo(data_18)
/* 0C10 */ addu   $t4, $t2, $t3
/* 0C14 */ sw     $t8, 0x0($a3)
/* 0C18 */ sw     $t9, 0x4($a3)
/* 0C1C */ sw     $t1, 0x8($a3)
/* 0C20 */ swc1   $f4, 0x0($t4)
/* 0C24 */ lbu    $t5, 0x18($a2)
/* 0C28 */ lw     $t9, GOT_bss($gp)
/* 0C2C */ sll    $t8, $a1, 2
/* 0C30 */ sw     $t5, 0x0($v0)
/* 0C34 */ lbu    $t6, 0x19($a2)
/* 0C38 */ addu   $t8, $t8, $a1
/* 0C3C */ sll    $t8, $t8, 3
/* 0C40 */ sw     $t6, 0x4($v0)
/* 0C44 */ lbu    $t7, 0x1A($a2)
/* 0C48 */ addiu  $t9, $t9, %lo(bss_30)
/* 0C4C */ addu   $v1, $t8, $t9
/* 0C50 */ sw     $t7, 0x8($v0)
/* 0C54 */ lbu    $t1, 0x15($a2)
/* 0C58 */ sb     $t1, 0x1B($v1)
/* 0C5C */ lbu    $t2, 0x16($a2)
/* 0C60 */ sb     $t2, 0x1C($v1)
/* 0C64 */ lbu    $t3, 0x17($a2)
/* 0C68 */ sb     $t3, 0x1D($v1)
/* 0C6C */ lbu    $t4, 0x18($a2)
/* 0C70 */ sb     $t4, 0x1E($v1)
/* 0C74 */ lbu    $t5, 0x19($a2)
/* 0C78 */ sb     $t5, 0x1F($v1)
/* 0C7C */ lbu    $t6, 0x1A($a2)
/* 0C80 */ sb     $t6, 0x20($v1)
/* 0C84 */ lbu    $t7, 0x1D($a2)
/* 0C88 */ sh     $t7, 0x18($v1)
/* 0C8C */ lbu    $t8, 0x1E($a2)
/* 0C90 */ sh     $t8, 0x16($v1)
/* 0C94 */ lw     $t9, GOT_mathRnd($gp)
/* 0C98 */ lbu    $a1, 0x1D($a2)
/* 0C9C */ lbu    $a0, 0x1E($a2)
/* 0CA0 */ sw     $a2, 0x28($sp)
/* 0CA4 */ jalr   $t9
/* 0CA8 */ sw     $v1, 0x20($sp)
/* 0CAC */ lw     $v1, 0x20($sp)
/* 0CB0 */ lw     $a2, 0x28($sp)
/* 0CB4 */ addiu  $at, $zero, 0xA
/* 0CB8 */ sb     $v0, 0x22($v1)
/* 0CBC */ lbu    $a0, 0x22($a2)
/* 0CC0 */ lw     $gp, 0x18($sp)
/* 0CC4 */ bne    $a0, $at, .LCDC
/* 0CC8 */ nop
/* 0CCC */ lw     $at, GOT_ro($gp)
/* 0CD0 */ lwc1   $f6, %lo(ro_10)($at)
/* 0CD4 */ b      .LD64
/* 0CD8 */ swc1   $f6, 0x10($v1)
.LCDC:
/* 0CDC */ beqz   $a0, .LD20
/* 0CE0 */ addiu  $a1, $zero, 0xA
/* 0CE4 */ mtc1   $a0, $f8
/* 0CE8 */ lui    $at, 0x4F80
/* 0CEC */ bgez   $a0, .LD00
/* 0CF0 */ cvt.s.w $f10, $f8
/* 0CF4 */ mtc1   $at, $f16
/* 0CF8 */ nop
/* 0CFC */ add.s  $f10, $f10, $f16
.LD00:
/* 0D00 */ lui    $at, 0x4270
/* 0D04 */ mtc1   $at, $f18
/* 0D08 */ lui    $at, 0x3F80
/* 0D0C */ mtc1   $at, $f6
/* 0D10 */ mul.s  $f4, $f10, $f18
/* 0D14 */ div.s  $f8, $f6, $f4
/* 0D18 */ b      .LD64
/* 0D1C */ swc1   $f8, 0x10($v1)
.LD20:
/* 0D20 */ lw     $t9, GOT_mathRnd($gp)
/* 0D24 */ addiu  $a0, $zero, 0x1
/* 0D28 */ sw     $v1, 0x20($sp)
/* 0D2C */ jalr   $t9
/* 0D30 */ sw     $a2, 0x28($sp)
/* 0D34 */ mtc1   $v0, $f16
/* 0D38 */ lui    $at, 0x4270
/* 0D3C */ mtc1   $at, $f18
/* 0D40 */ cvt.s.w $f10, $f16
/* 0D44 */ lui    $at, 0x3F80
/* 0D48 */ mtc1   $at, $f4
/* 0D4C */ lw     $v1, 0x20($sp)
/* 0D50 */ lw     $gp, 0x18($sp)
/* 0D54 */ lw     $a2, 0x28($sp)
/* 0D58 */ mul.s  $f6, $f10, $f18
/* 0D5C */ div.s  $f8, $f4, $f6
/* 0D60 */ swc1   $f8, 0x10($v1)
.LD64:
/* 0D64 */ lbu    $t9, 0x22($a2)
/* 0D68 */ sb     $t9, 0x23($v1)
/* 0D6C */ lbu    $t1, 0x1D($a2)
/* 0D70 */ sh     $t1, 0x18($v1)
/* 0D74 */ lbu    $t2, 0x1E($a2)
/* 0D78 */ sh     $t2, 0x16($v1)
/* 0D7C */ lbu    $t3, 0x23($a2)
/* 0D80 */ sb     $t3, 0x21($v1)
/* 0D84 */ lw     $ra, 0x1C($sp)
/* 0D88 */ jr     $ra
/* 0D8C */ addiu  $sp, $sp, 0x28

dll_rodata
ro_0:
    .word 0x3CA3D70A  # 0.02f
ro_4:
    .word 0x43360AAA  # 182.042f
ro_8:
    .word 0x477FFF00  # 65535f
ro_C:
    .word 0x3E2AAAAB  # 0.166667f
ro_10:
    .word 0x3E2AAAAB  # 0.166667f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x000000FF
    .word 0x000000FF
    .word 0x000000FF
    .word 0x000000FF
    .word 0x000000FF
    .word 0x000000FF
data_18:
    .word 0x3F800000  # 1f
    .word 0x3F800000  # 1f

dll_bss
bss_0: .space 0x18
bss_18: .space 0x18
bss_30: .space 0x50
