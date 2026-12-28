# DLL 694 (id 0x81E5): BossDrakorGalax (objects: BossDrakorGalax)
# text 0x730, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 9, 1, 0
dll_ctor   BossDrakorGalax_ctor
dll_dtor   BossDrakorGalax_dtor
dll_export BossDrakorGalax_setup  # 0
dll_export BossDrakorGalax_control  # 1
dll_export BossDrakorGalax_update  # 2
dll_export BossDrakorGalax_print  # 3
dll_export BossDrakorGalax_free  # 4
dll_export BossDrakorGalax_getModelFlags  # 5
dll_export BossDrakorGalax_getStateSize  # 6
dll_export BossDrakorGalax_fade  # 7
dll_export BossDrakorGalax_getState  # 8
dll_header_end

dll_got
got_import modelSetMorph, 0x10
got_import modelSetMorphAmount, 0x14
got_import D_8008C958, 0x18
got_func   BossDrakorGalax_fade, 0x1C
got_func   BossDrakorGalax_control, 0x20
dll_gp_relocs
    .word BossDrakorGalax_setup
    .word BossDrakorGalax_control
    .word BossDrakorGalax_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel BossDrakorGalax_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel BossDrakorGalax_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel BossDrakorGalax_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $s0, 0x1C($sp)
/* 002C */ mtc1   $zero, $f0
/* 0030 */ or     $s0, $a0, $zero
/* 0034 */ sw     $ra, 0x24($sp)
/* 0038 */ sw     $gp, 0x20($sp)
/* 003C */ sw     $a1, 0x34($sp)
/* 0040 */ sw     $a2, 0x38($sp)
/* 0044 */ lw     $v0, 0xB8($s0)
/* 0048 */ lui    $at, 0x3F80
/* 004C */ mtc1   $at, $f4
/* 0050 */ lw     $at, GOT_ro($gp)
/* 0054 */ addiu  $t6, $zero, 0x1
/* 0058 */ swc1   $f0, 0x0($v0)
/* 005C */ sb     $t6, 0x18($v0)
/* 0060 */ swc1   $f4, 0x4($v0)
/* 0064 */ lwc1   $f6, %lo(ro_0)($at)
/* 0068 */ lw     $at, GOT_ro($gp)
/* 006C */ mfc1   $a3, $f0
/* 0070 */ swc1   $f6, 0x8($v0)
/* 0074 */ lwc1   $f8, %lo(ro_4)($at)
/* 0078 */ lui    $at, 0x3E00
/* 007C */ mtc1   $at, $f10
/* 0080 */ lui    $at, 0x3F60
/* 0084 */ mtc1   $at, $f16
/* 0088 */ swc1   $f8, 0xC($v0)
/* 008C */ swc1   $f10, 0x14($v0)
/* 0090 */ swc1   $f16, 0x10($v0)
/* 0094 */ sb     $zero, 0xAD($s0)
/* 0098 */ lb     $t8, 0xAD($s0)
/* 009C */ lw     $t7, 0x7C($s0)
/* 00A0 */ addiu  $a1, $zero, -0x1
/* 00A4 */ sll    $t9, $t8, 2
/* 00A8 */ addu   $t0, $t7, $t9
/* 00AC */ lw     $a0, 0x0($t0)
/* 00B0 */ lw     $t9, GOT_modelSetMorph($gp)
/* 00B4 */ sw     $zero, 0x14($sp)
/* 00B8 */ sw     $zero, 0x10($sp)
/* 00BC */ or     $a2, $zero, $zero
/* 00C0 */ sw     $v0, 0x2C($sp)
/* 00C4 */ jalr   $t9
/* 00C8 */ sw     $a0, 0x28($sp)
/* 00CC */ lw     $gp, 0x20($sp)
/* 00D0 */ lw     $v0, 0x2C($sp)
/* 00D4 */ lw     $a0, 0x28($sp)
/* 00D8 */ lw     $t9, GOT_modelSetMorphAmount($gp)
/* 00DC */ or     $a1, $zero, $zero
/* 00E0 */ lw     $a2, 0x4($v0)
/* 00E4 */ jalr   $t9
/* 00E8 */ nop
/* 00EC */ lw     $v0, 0x2C($sp)
/* 00F0 */ cfc1   $t1, $31
/* 00F4 */ addiu  $t2, $zero, 0x1
/* 00F8 */ ctc1   $t2, $31
/* 00FC */ lwc1   $f18, 0x0($v0)
/* 0100 */ lw     $gp, 0x20($sp)
/* 0104 */ lui    $at, 0x4F00
/* 0108 */ cvt.w.s $f4, $f18
/* 010C */ cfc1   $t2, $31
/* 0110 */ nop
/* 0114 */ andi   $t2, $t2, 0x78
/* 0118 */ beql   $t2, $zero, .L168
/* 011C */ mfc1   $t2, $f4
/* 0120 */ mtc1   $at, $f4
/* 0124 */ addiu  $t2, $zero, 0x1
/* 0128 */ sub.s  $f4, $f18, $f4
/* 012C */ ctc1   $t2, $31
/* 0130 */ nop
/* 0134 */ cvt.w.s $f4, $f4
/* 0138 */ cfc1   $t2, $31
/* 013C */ nop
/* 0140 */ andi   $t2, $t2, 0x78
/* 0144 */ bnez   $t2, .L15C
/* 0148 */ nop
/* 014C */ mfc1   $t2, $f4
/* 0150 */ lui    $at, 0x8000
/* 0154 */ b      .L174
/* 0158 */ or     $t2, $t2, $at
.L15C:
/* 015C */ b      .L174
/* 0160 */ addiu  $t2, $zero, -0x1
/* 0164 */ mfc1   $t2, $f4
.L168:
/* 0168 */ nop
/* 016C */ bltz   $t2, .L15C
/* 0170 */ nop
.L174:
/* 0174 */ lhu    $t3, 0xB0($s0)
/* 0178 */ lw     $t5, GOT_text($gp)
/* 017C */ ctc1   $t1, $31
/* 0180 */ ori    $t4, $t3, 0x6000
/* 0184 */ addiu  $t5, $t5, %lo(BossDrakorGalax_seqCallback)
/* 0188 */ sb     $t2, 0x36($s0)
/* 018C */ sh     $t4, 0xB0($s0)
/* 0190 */ sw     $t5, 0xBC($s0)
/* 0194 */ lw     $ra, 0x24($sp)
/* 0198 */ lw     $s0, 0x1C($sp)
/* 019C */ addiu  $sp, $sp, 0x30
/* 01A0 */ jr     $ra
/* 01A4 */ nop

# export 1
glabel BossDrakorGalax_control
/* 01A8 */ lui    $gp, 0x0
/* 01AC */ ori    $gp, $gp, 0x0
/* 01B0 */ nop
/* 01B4 */ addiu  $sp, $sp, -0x28
/* 01B8 */ sw     $ra, 0x1C($sp)
/* 01BC */ sw     $gp, 0x18($sp)
/* 01C0 */ or     $a3, $a0, $zero
/* 01C4 */ lw     $v0, 0xB8($a3)
/* 01C8 */ or     $a1, $zero, $zero
/* 01CC */ lbu    $v1, 0x18($v0)
/* 01D0 */ andi   $t6, $v1, 0x2
/* 01D4 */ beqz   $t6, .L2F8
/* 01D8 */ andi   $t9, $v1, 0x8
/* 01DC */ lwc1   $f0, 0x4($v0)
/* 01E0 */ lwc1   $f4, 0x10($v0)
/* 01E4 */ lb     $t8, 0xAD($a3)
/* 01E8 */ lw     $t7, 0x7C($a3)
/* 01EC */ c.le.s $f4, $f0
/* 01F0 */ sll    $t9, $t8, 2
/* 01F4 */ mtc1   $zero, $f12
/* 01F8 */ addu   $t0, $t7, $t9
/* 01FC */ bc1f   .L224
/* 0200 */ lw     $a0, 0x0($t0)
/* 0204 */ lw     $at, GOT_D_8008C958($gp)
/* 0208 */ lwc1   $f6, 0x8($v0)
/* 020C */ lwc1   $f16, 0x0($v0)
/* 0210 */ lwc1   $f8, 0x0($at)
/* 0214 */ lwc1   $f0, 0x4($v0)
/* 0218 */ mul.s  $f10, $f6, $f8
/* 021C */ add.s  $f18, $f16, $f10
/* 0220 */ swc1   $f18, 0x0($v0)
.L224:
/* 0224 */ lw     $at, GOT_D_8008C958($gp)
/* 0228 */ lwc1   $f4, 0xC($v0)
/* 022C */ lwc1   $f10, 0x0($v0)
/* 0230 */ lwc1   $f6, 0x0($at)
/* 0234 */ trunc.w.s $f18, $f10
/* 0238 */ mul.s  $f8, $f4, $f6
/* 023C */ mfc1   $t2, $f18
/* 0240 */ nop
/* 0244 */ slti   $at, $t2, 0xFF
/* 0248 */ sub.s  $f16, $f0, $f8
/* 024C */ bnez   $at, .L264
/* 0250 */ swc1   $f16, 0x4($v0)
/* 0254 */ lui    $at, 0x437F
/* 0258 */ mtc1   $at, $f4
/* 025C */ nop
/* 0260 */ swc1   $f4, 0x0($v0)
.L264:
/* 0264 */ lwc1   $f0, 0x4($v0)
/* 0268 */ lui    $at, 0x437F
/* 026C */ c.le.s $f0, $f12
/* 0270 */ nop
/* 0274 */ bc1fl  .L288
/* 0278 */ c.eq.s $f12, $f0
/* 027C */ swc1   $f12, 0x4($v0)
/* 0280 */ lwc1   $f0, 0x4($v0)
/* 0284 */ c.eq.s $f12, $f0
.L288:
/* 0288 */ nop
/* 028C */ bc1f   .L2C4
/* 0290 */ nop
/* 0294 */ mtc1   $at, $f6
/* 0298 */ lwc1   $f8, 0x0($v0)
/* 029C */ c.eq.s $f6, $f8
/* 02A0 */ nop
/* 02A4 */ bc1f   .L2C4
/* 02A8 */ nop
/* 02AC */ lbu    $t3, 0x18($v0)
/* 02B0 */ lwc1   $f0, 0x4($v0)
/* 02B4 */ andi   $t5, $t3, 0xFFFD
/* 02B8 */ sb     $t5, 0x18($v0)
/* 02BC */ ori    $t6, $t5, 0x4
/* 02C0 */ sb     $t6, 0x18($v0)
.L2C4:
/* 02C4 */ lw     $t9, GOT_modelSetMorphAmount($gp)
/* 02C8 */ mfc1   $a2, $f0
/* 02CC */ sw     $v0, 0x24($sp)
/* 02D0 */ jalr   $t9
/* 02D4 */ sw     $a3, 0x28($sp)
/* 02D8 */ lw     $v0, 0x24($sp)
/* 02DC */ lw     $a3, 0x28($sp)
/* 02E0 */ lw     $gp, 0x18($sp)
/* 02E4 */ lwc1   $f16, 0x0($v0)
/* 02E8 */ trunc.w.s $f10, $f16
/* 02EC */ mfc1   $t7, $f10
/* 02F0 */ b      .L414
/* 02F4 */ sb     $t7, 0x36($a3)
.L2F8:
/* 02F8 */ beqz   $t9, .L414
/* 02FC */ or     $a1, $zero, $zero
/* 0300 */ lwc1   $f0, 0x4($v0)
/* 0304 */ lwc1   $f18, 0x10($v0)
/* 0308 */ lb     $t1, 0xAD($a3)
/* 030C */ lw     $t0, 0x7C($a3)
/* 0310 */ c.le.s $f18, $f0
/* 0314 */ sll    $t2, $t1, 2
/* 0318 */ addu   $t3, $t0, $t2
/* 031C */ lw     $a0, 0x0($t3)
/* 0320 */ bc1f   .L348
/* 0324 */ nop
/* 0328 */ lw     $at, GOT_D_8008C958($gp)
/* 032C */ lwc1   $f4, 0x8($v0)
/* 0330 */ lwc1   $f16, 0x0($v0)
/* 0334 */ lwc1   $f6, 0x0($at)
/* 0338 */ lwc1   $f0, 0x4($v0)
/* 033C */ mul.s  $f8, $f4, $f6
/* 0340 */ sub.s  $f10, $f16, $f8
/* 0344 */ swc1   $f10, 0x0($v0)
.L348:
/* 0348 */ lw     $at, GOT_D_8008C958($gp)
/* 034C */ lwc1   $f18, 0xC($v0)
/* 0350 */ lwc1   $f8, 0x0($v0)
/* 0354 */ lwc1   $f4, 0x0($at)
/* 0358 */ lui    $at, 0x3F80
/* 035C */ trunc.w.s $f10, $f8
/* 0360 */ mul.s  $f6, $f18, $f4
/* 0364 */ mtc1   $at, $f2
/* 0368 */ mfc1   $t5, $f10
/* 036C */ add.s  $f16, $f0, $f6
/* 0370 */ bgtz   $t5, .L384
/* 0374 */ swc1   $f16, 0x4($v0)
/* 0378 */ mtc1   $zero, $f12
/* 037C */ nop
/* 0380 */ swc1   $f12, 0x0($v0)
.L384:
/* 0384 */ lwc1   $f0, 0x4($v0)
/* 0388 */ mtc1   $zero, $f12
/* 038C */ c.le.s $f2, $f0
/* 0390 */ nop
/* 0394 */ bc1fl  .L3A8
/* 0398 */ c.eq.s $f2, $f0
/* 039C */ swc1   $f2, 0x4($v0)
/* 03A0 */ lwc1   $f0, 0x4($v0)
/* 03A4 */ c.eq.s $f2, $f0
.L3A8:
/* 03A8 */ nop
/* 03AC */ bc1f   .L3E0
/* 03B0 */ nop
/* 03B4 */ lwc1   $f18, 0x0($v0)
/* 03B8 */ c.eq.s $f12, $f18
/* 03BC */ nop
/* 03C0 */ bc1f   .L3E0
/* 03C4 */ nop
/* 03C8 */ lbu    $t6, 0x18($v0)
/* 03CC */ lwc1   $f0, 0x4($v0)
/* 03D0 */ andi   $t7, $t6, 0xFFF7
/* 03D4 */ sb     $t7, 0x18($v0)
/* 03D8 */ ori    $t9, $t7, 0x1
/* 03DC */ sb     $t9, 0x18($v0)
.L3E0:
/* 03E0 */ lw     $t9, GOT_modelSetMorphAmount($gp)
/* 03E4 */ mfc1   $a2, $f0
/* 03E8 */ sw     $v0, 0x24($sp)
/* 03EC */ jalr   $t9
/* 03F0 */ sw     $a3, 0x28($sp)
/* 03F4 */ lw     $v0, 0x24($sp)
/* 03F8 */ lw     $a3, 0x28($sp)
/* 03FC */ lw     $gp, 0x18($sp)
/* 0400 */ lwc1   $f4, 0x0($v0)
/* 0404 */ trunc.w.s $f6, $f4
/* 0408 */ mfc1   $t0, $f6
/* 040C */ nop
/* 0410 */ sb     $t0, 0x36($a3)
.L414:
/* 0414 */ lw     $ra, 0x1C($sp)
/* 0418 */ addiu  $sp, $sp, 0x28
/* 041C */ jr     $ra
/* 0420 */ nop

# export 2
glabel BossDrakorGalax_update
/* 0424 */ sw     $a0, 0x0($sp)
/* 0428 */ jr     $ra
/* 042C */ nop

# export 3
glabel BossDrakorGalax_print
/* 0430 */ sw     $a0, 0x0($sp)
/* 0434 */ sw     $a1, 0x4($sp)
/* 0438 */ sw     $a2, 0x8($sp)
/* 043C */ sw     $a3, 0xC($sp)
/* 0440 */ jr     $ra
/* 0444 */ nop

# export 4
glabel BossDrakorGalax_free
/* 0448 */ sw     $a0, 0x0($sp)
/* 044C */ sw     $a1, 0x4($sp)
/* 0450 */ jr     $ra
/* 0454 */ nop

# export 5
glabel BossDrakorGalax_getModelFlags
/* 0458 */ sw     $a0, 0x0($sp)
/* 045C */ or     $v0, $zero, $zero
/* 0460 */ jr     $ra
/* 0464 */ nop

# export 6
glabel BossDrakorGalax_getStateSize
/* 0468 */ sw     $a0, 0x0($sp)
/* 046C */ sw     $a1, 0x4($sp)
/* 0470 */ addiu  $v0, $zero, 0x1C
/* 0474 */ jr     $ra
/* 0478 */ nop

# export 7; 4 fades in (only when hidden), 1 fades out (only when shown)
# export 7
glabel BossDrakorGalax_fade
/* 047C */ sw     $a1, 0x4($sp)
/* 0480 */ andi   $t6, $a1, 0xFF
/* 0484 */ or     $a1, $t6, $zero
/* 0488 */ addiu  $at, $zero, 0x1
/* 048C */ beq    $a1, $at, .L4C4
/* 0490 */ lw     $v0, 0xB8($a0)
/* 0494 */ addiu  $at, $zero, 0x4
/* 0498 */ bne    $a1, $at, .L4E0
/* 049C */ nop
/* 04A0 */ lbu    $v1, 0x18($v0)
/* 04A4 */ andi   $t7, $v1, 0x1
/* 04A8 */ beqz   $t7, .L4E0
/* 04AC */ andi   $t8, $v1, 0xFFF2
/* 04B0 */ andi   $t9, $t8, 0xFF
/* 04B4 */ sb     $t8, 0x18($v0)
/* 04B8 */ ori    $t0, $t9, 0x2
/* 04BC */ jr     $ra
/* 04C0 */ sb     $t0, 0x18($v0)
.L4C4:
/* 04C4 */ lbu    $v1, 0x18($v0)
/* 04C8 */ andi   $t1, $v1, 0x4
/* 04CC */ beqz   $t1, .L4E0
/* 04D0 */ andi   $t3, $v1, 0xFFF8
/* 04D4 */ sb     $t3, 0x18($v0)
/* 04D8 */ ori    $t4, $t3, 0x8
/* 04DC */ sb     $t4, 0x18($v0)
.L4E0:
/* 04E0 */ jr     $ra
/* 04E4 */ nop

# export 8; flags 1 hidden, 2 fading in, 4 shown, 8 fading out
# export 8
glabel BossDrakorGalax_getState
/* 04E8 */ lw     $v1, 0xB8($a0)
/* 04EC */ lbu    $v0, 0x18($v1)
/* 04F0 */ jr     $ra
/* 04F4 */ nop

# sequence callback; events 1 hide, 2 show at once, 3 fade out, 4 fade in
glabel BossDrakorGalax_seqCallback
/* 04F8 */ lui    $gp, 0x0
/* 04FC */ ori    $gp, $gp, 0x0
/* 0500 */ nop
/* 0504 */ addiu  $sp, $sp, -0x58
/* 0508 */ sw     $s2, 0x34($sp)
/* 050C */ sw     $s1, 0x30($sp)
/* 0510 */ or     $s1, $a0, $zero
/* 0514 */ or     $s2, $a2, $zero
/* 0518 */ sw     $ra, 0x54($sp)
/* 051C */ sw     $fp, 0x50($sp)
/* 0520 */ sw     $gp, 0x4C($sp)
/* 0524 */ sw     $s7, 0x48($sp)
/* 0528 */ sw     $s6, 0x44($sp)
/* 052C */ sw     $s5, 0x40($sp)
/* 0530 */ sw     $s4, 0x3C($sp)
/* 0534 */ sw     $s3, 0x38($sp)
/* 0538 */ sw     $s0, 0x2C($sp)
/* 053C */ sdc1   $f24, 0x20($sp)
/* 0540 */ sdc1   $f22, 0x18($sp)
/* 0544 */ sdc1   $f20, 0x10($sp)
/* 0548 */ sw     $a1, 0x5C($sp)
/* 054C */ sw     $a3, 0x64($sp)
/* 0550 */ lbu    $v1, 0x98($s2)
/* 0554 */ lw     $s0, 0xB8($s1)
/* 0558 */ or     $s3, $zero, $zero
/* 055C */ blez   $v1, .L6D0
/* 0560 */ lui    $at, 0x437F
/* 0564 */ mtc1   $at, $f24
/* 0568 */ lui    $at, 0x3F80
/* 056C */ mtc1   $at, $f22
/* 0570 */ mtc1   $zero, $f20
/* 0574 */ addiu  $fp, $zero, -0x3
/* 0578 */ addiu  $s7, $zero, 0x4
/* 057C */ addiu  $s6, $zero, 0x3
/* 0580 */ addiu  $s5, $zero, 0x2
/* 0584 */ addiu  $s4, $zero, 0x1
.L588:
/* 0588 */ addu   $t6, $s2, $s3
/* 058C */ lbu    $v0, 0x8E($t6)
/* 0590 */ beql   $v0, $s4, .L5BC
/* 0594 */ lb     $t8, 0xAD($s1)
/* 0598 */ beql   $v0, $s5, .L620
/* 059C */ lb     $t7, 0xAD($s1)
/* 05A0 */ beq    $v0, $s6, .L680
/* 05A4 */ nop
/* 05A8 */ beq    $v0, $s7, .L6A0
/* 05AC */ nop
/* 05B0 */ b      .L6C0
/* 05B4 */ addiu  $s3, $s3, 0x1
/* 05B8 */ lb     $t8, 0xAD($s1)
.L5BC:
/* 05BC */ lw     $t7, 0x7C($s1)
/* 05C0 */ lbu    $t1, 0x18($s0)
/* 05C4 */ sll    $t9, $t8, 2
/* 05C8 */ addu   $t0, $t7, $t9
/* 05CC */ lw     $a0, 0x0($t0)
/* 05D0 */ andi   $t3, $t1, 0xFFF7
/* 05D4 */ sb     $t3, 0x18($s0)
/* 05D8 */ ori    $t4, $t3, 0x1
/* 05DC */ swc1   $f20, 0x0($s0)
/* 05E0 */ swc1   $f22, 0x4($s0)
/* 05E4 */ sb     $t4, 0x18($s0)
/* 05E8 */ lw     $t9, GOT_modelSetMorphAmount($gp)
/* 05EC */ mfc1   $a2, $f22
/* 05F0 */ or     $a1, $zero, $zero
/* 05F4 */ jalr   $t9
/* 05F8 */ nop
/* 05FC */ lwc1   $f4, 0x0($s0)
/* 0600 */ lw     $gp, 0x4C($sp)
/* 0604 */ trunc.w.s $f6, $f4
/* 0608 */ mfc1   $t6, $f6
/* 060C */ nop
/* 0610 */ sb     $t6, 0x36($s1)
/* 0614 */ b      .L6BC
/* 0618 */ lbu    $v1, 0x98($s2)
/* 061C */ lb     $t7, 0xAD($s1)
.L620:
/* 0620 */ lw     $t8, 0x7C($s1)
/* 0624 */ lbu    $t1, 0x18($s0)
/* 0628 */ sll    $t9, $t7, 2
/* 062C */ addu   $t0, $t8, $t9
/* 0630 */ lw     $a0, 0x0($t0)
/* 0634 */ and    $t3, $t1, $fp
/* 0638 */ sb     $t3, 0x18($s0)
/* 063C */ ori    $t4, $t3, 0x4
/* 0640 */ swc1   $f24, 0x0($s0)
/* 0644 */ swc1   $f20, 0x4($s0)
/* 0648 */ sb     $t4, 0x18($s0)
/* 064C */ lw     $t9, GOT_modelSetMorphAmount($gp)
/* 0650 */ mfc1   $a2, $f20
/* 0654 */ or     $a1, $zero, $zero
/* 0658 */ jalr   $t9
/* 065C */ nop
/* 0660 */ lwc1   $f8, 0x0($s0)
/* 0664 */ lw     $gp, 0x4C($sp)
/* 0668 */ trunc.w.s $f10, $f8
/* 066C */ mfc1   $t6, $f10
/* 0670 */ nop
/* 0674 */ sb     $t6, 0x36($s1)
/* 0678 */ b      .L6BC
/* 067C */ lbu    $v1, 0x98($s2)
.L680:
/* 0680 */ lw     $t9, GOT_BossDrakorGalax_fade($gp)
/* 0684 */ or     $a0, $s1, $zero
/* 0688 */ addiu  $a1, $zero, 0x1
/* 068C */ jalr   $t9
/* 0690 */ nop
/* 0694 */ lw     $gp, 0x4C($sp)
/* 0698 */ b      .L6BC
/* 069C */ lbu    $v1, 0x98($s2)
.L6A0:
/* 06A0 */ lw     $t9, GOT_BossDrakorGalax_fade($gp)
/* 06A4 */ or     $a0, $s1, $zero
/* 06A8 */ addiu  $a1, $zero, 0x4
/* 06AC */ jalr   $t9
/* 06B0 */ nop
/* 06B4 */ lw     $gp, 0x4C($sp)
/* 06B8 */ lbu    $v1, 0x98($s2)
.L6BC:
/* 06BC */ addiu  $s3, $s3, 0x1
.L6C0:
/* 06C0 */ andi   $t7, $s3, 0xFF
/* 06C4 */ slt    $at, $t7, $v1
/* 06C8 */ bnez   $at, .L588
/* 06CC */ or     $s3, $t7, $zero
.L6D0:
/* 06D0 */ lw     $t9, GOT_BossDrakorGalax_control($gp)
/* 06D4 */ or     $a0, $s1, $zero
/* 06D8 */ jalr   $t9
/* 06DC */ nop
/* 06E0 */ lw     $gp, 0x4C($sp)
/* 06E4 */ or     $v0, $zero, $zero
/* 06E8 */ lw     $ra, 0x54($sp)
/* 06EC */ ldc1   $f20, 0x10($sp)
/* 06F0 */ ldc1   $f22, 0x18($sp)
/* 06F4 */ ldc1   $f24, 0x20($sp)
/* 06F8 */ lw     $s0, 0x2C($sp)
/* 06FC */ lw     $s1, 0x30($sp)
/* 0700 */ lw     $s2, 0x34($sp)
/* 0704 */ lw     $s3, 0x38($sp)
/* 0708 */ lw     $s4, 0x3C($sp)
/* 070C */ lw     $s5, 0x40($sp)
/* 0710 */ lw     $s6, 0x44($sp)
/* 0714 */ lw     $s7, 0x48($sp)
/* 0718 */ lw     $fp, 0x50($sp)
/* 071C */ jr     $ra
/* 0720 */ addiu  $sp, $sp, 0x58
/* 0724 */ nop
/* 0728 */ nop
/* 072C */ nop

dll_rodata
ro_0:
    .word 0x40D9999A  # 6.8f
ro_4:
    .word 0x3B5A740E  # 0.00333333f
    .word 0x00000000
    .word 0x00000000
