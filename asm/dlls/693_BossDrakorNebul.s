# DLL 693 (id 0x81E4): BossDrakorNebul (objects: BossDrakorNebul)
# text 0x880, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 9, 1, 0
dll_ctor   BossDrakorNebul_ctor
dll_dtor   BossDrakorNebul_dtor
dll_export BossDrakorNebul_setup  # 0
dll_export BossDrakorNebul_control  # 1
dll_export BossDrakorNebul_update  # 2
dll_export BossDrakorNebul_print  # 3
dll_export BossDrakorNebul_free  # 4
dll_export BossDrakorNebul_getModelFlags  # 5
dll_export BossDrakorNebul_getStateSize  # 6
dll_export BossDrakorNebul_fade  # 7
dll_export BossDrakorNebul_getState  # 8
dll_header_end

dll_got
got_import D_8008C958, 0x10
got_import objDrawModel, 0x14
got_import objGetAttachPoint, 0x18
got_import mathRnd, 0x1C
got_import gDLL_partfx, 0x20
dll_gp_relocs
    .word BossDrakorNebul_setup
    .word BossDrakorNebul_control
    .word BossDrakorNebul_print
    .word BossDrakorNebul_updateSparks
    .word BossDrakorNebul_sparkOnArm
dll_data_relocs
dll_got_end

dll_text

glabel BossDrakorNebul_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel BossDrakorNebul_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel BossDrakorNebul_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lui    $at, 0x437F
/* 0028 */ mtc1   $at, $f0
/* 002C */ sw     $a1, 0x4($sp)
/* 0030 */ sw     $a2, 0x8($sp)
/* 0034 */ cfc1   $t7, $31
/* 0038 */ addiu  $t8, $zero, 0x1
/* 003C */ ctc1   $t8, $31
/* 0040 */ lw     $v0, 0xB8($a0)
/* 0044 */ lw     $at, GOT_ro($gp)
/* 0048 */ cvt.w.s $f6, $f0
/* 004C */ addiu  $t6, $zero, 0x4
/* 0050 */ swc1   $f0, 0x0($v0)
/* 0054 */ sb     $t6, 0x8($v0)
/* 0058 */ cfc1   $t8, $31
/* 005C */ lwc1   $f4, %lo(ro_0)($at)
/* 0060 */ lui    $at, 0x4F00
/* 0064 */ andi   $t8, $t8, 0x78
/* 0068 */ beqz   $t8, .LB4
/* 006C */ swc1   $f4, 0x4($v0)
/* 0070 */ mtc1   $at, $f6
/* 0074 */ addiu  $t8, $zero, 0x1
/* 0078 */ sub.s  $f6, $f0, $f6
/* 007C */ ctc1   $t8, $31
/* 0080 */ nop
/* 0084 */ cvt.w.s $f6, $f6
/* 0088 */ cfc1   $t8, $31
/* 008C */ nop
/* 0090 */ andi   $t8, $t8, 0x78
/* 0094 */ bnez   $t8, .LAC
/* 0098 */ nop
/* 009C */ mfc1   $t8, $f6
/* 00A0 */ lui    $at, 0x8000
/* 00A4 */ b      .LC4
/* 00A8 */ or     $t8, $t8, $at
.LAC:
/* 00AC */ b      .LC4
/* 00B0 */ addiu  $t8, $zero, -0x1
.LB4:
/* 00B4 */ mfc1   $t8, $f6
/* 00B8 */ nop
/* 00BC */ bltz   $t8, .LAC
/* 00C0 */ nop
.LC4:
/* 00C4 */ ctc1   $t7, $31
/* 00C8 */ sb     $t8, 0x36($a0)
/* 00CC */ nop
/* 00D0 */ jr     $ra
/* 00D4 */ nop

# export 1
glabel BossDrakorNebul_control
/* 00D8 */ lui    $gp, 0x0
/* 00DC */ ori    $gp, $gp, 0x0
/* 00E0 */ nop
/* 00E4 */ addiu  $sp, $sp, -0x20
/* 00E8 */ sw     $ra, 0x1C($sp)
/* 00EC */ sw     $gp, 0x18($sp)
/* 00F0 */ lw     $v0, 0xB8($a0)
/* 00F4 */ lbu    $v1, 0x8($v0)
/* 00F8 */ andi   $t6, $v1, 0x4
/* 00FC */ beqz   $t6, .L11C
/* 0100 */ andi   $t7, $v1, 0x2
/* 0104 */ lw     $t9, GOT_text($gp)
/* 0108 */ addiu  $t9, $t9, %lo(BossDrakorNebul_updateSparks)
/* 010C */ jalr   $t9
/* 0110 */ nop
/* 0114 */ b      .L248
/* 0118 */ lw     $gp, 0x18($sp)
.L11C:
/* 011C */ beqz   $t7, .L1C0
/* 0120 */ andi   $t6, $v1, 0x8
/* 0124 */ lw     $at, GOT_D_8008C958($gp)
/* 0128 */ lwc1   $f4, 0x4($v0)
/* 012C */ lwc1   $f10, 0x0($v0)
/* 0130 */ lwc1   $f6, 0x0($at)
/* 0134 */ mul.s  $f8, $f4, $f6
/* 0138 */ add.s  $f16, $f10, $f8
/* 013C */ swc1   $f16, 0x0($v0)
/* 0140 */ lwc1   $f0, 0x0($v0)
/* 0144 */ trunc.w.s $f18, $f0
/* 0148 */ mfc1   $t9, $f18
/* 014C */ nop
/* 0150 */ slti   $at, $t9, 0xFF
/* 0154 */ bnez   $at, .L16C
/* 0158 */ lui    $at, 0x437F
/* 015C */ mtc1   $at, $f4
/* 0160 */ nop
/* 0164 */ swc1   $f4, 0x0($v0)
/* 0168 */ lwc1   $f0, 0x0($v0)
.L16C:
/* 016C */ lui    $at, 0x437F
/* 0170 */ mtc1   $at, $f6
/* 0174 */ nop
/* 0178 */ c.eq.s $f6, $f0
/* 017C */ nop
/* 0180 */ bc1fl  .L1A4
/* 0184 */ trunc.w.s $f10, $f0
/* 0188 */ lbu    $t0, 0x8($v0)
/* 018C */ lwc1   $f0, 0x0($v0)
/* 0190 */ andi   $t2, $t0, 0xFFFD
/* 0194 */ sb     $t2, 0x8($v0)
/* 0198 */ ori    $t3, $t2, 0x4
/* 019C */ sb     $t3, 0x8($v0)
/* 01A0 */ trunc.w.s $f10, $f0
.L1A4:
/* 01A4 */ lw     $t9, GOT_text($gp)
/* 01A8 */ mfc1   $t5, $f10
/* 01AC */ addiu  $t9, $t9, %lo(BossDrakorNebul_updateSparks)
/* 01B0 */ jalr   $t9
/* 01B4 */ sb     $t5, 0x36($a0)
/* 01B8 */ b      .L248
/* 01BC */ lw     $gp, 0x18($sp)
.L1C0:
/* 01C0 */ beql   $t6, $zero, .L24C
/* 01C4 */ lw     $ra, 0x1C($sp)
/* 01C8 */ lw     $at, GOT_D_8008C958($gp)
/* 01CC */ lwc1   $f8, 0x4($v0)
/* 01D0 */ lwc1   $f4, 0x0($v0)
/* 01D4 */ lwc1   $f16, 0x0($at)
/* 01D8 */ mul.s  $f18, $f8, $f16
/* 01DC */ mtc1   $zero, $f16
/* 01E0 */ sub.s  $f6, $f4, $f18
/* 01E4 */ swc1   $f6, 0x0($v0)
/* 01E8 */ lwc1   $f0, 0x0($v0)
/* 01EC */ trunc.w.s $f10, $f0
/* 01F0 */ mfc1   $t8, $f10
/* 01F4 */ nop
/* 01F8 */ bgtzl  $t8, .L214
/* 01FC */ c.eq.s $f16, $f0
/* 0200 */ mtc1   $zero, $f8
/* 0204 */ nop
/* 0208 */ swc1   $f8, 0x0($v0)
/* 020C */ lwc1   $f0, 0x0($v0)
/* 0210 */ c.eq.s $f16, $f0
.L214:
/* 0214 */ nop
/* 0218 */ bc1fl  .L23C
/* 021C */ trunc.w.s $f4, $f0
/* 0220 */ lbu    $t9, 0x8($v0)
/* 0224 */ lwc1   $f0, 0x0($v0)
/* 0228 */ andi   $t1, $t9, 0xFFF7
/* 022C */ sb     $t1, 0x8($v0)
/* 0230 */ ori    $t2, $t1, 0x1
/* 0234 */ sb     $t2, 0x8($v0)
/* 0238 */ trunc.w.s $f4, $f0
.L23C:
/* 023C */ mfc1   $t4, $f4
/* 0240 */ nop
/* 0244 */ sb     $t4, 0x36($a0)
.L248:
/* 0248 */ lw     $ra, 0x1C($sp)
.L24C:
/* 024C */ addiu  $sp, $sp, 0x20
/* 0250 */ jr     $ra
/* 0254 */ nop

# export 2
glabel BossDrakorNebul_update
/* 0258 */ sw     $a0, 0x0($sp)
/* 025C */ jr     $ra
/* 0260 */ nop

# export 3
glabel BossDrakorNebul_print
/* 0264 */ lui    $gp, 0x0
/* 0268 */ ori    $gp, $gp, 0x0
/* 026C */ nop
/* 0270 */ addiu  $sp, $sp, -0x48
/* 0274 */ sw     $s5, 0x34($sp)
/* 0278 */ or     $s5, $a0, $zero
/* 027C */ sw     $ra, 0x44($sp)
/* 0280 */ sw     $gp, 0x40($sp)
/* 0284 */ sw     $s7, 0x3C($sp)
/* 0288 */ sw     $s6, 0x38($sp)
/* 028C */ sw     $s4, 0x30($sp)
/* 0290 */ sw     $s3, 0x2C($sp)
/* 0294 */ sw     $s2, 0x28($sp)
/* 0298 */ sw     $s1, 0x24($sp)
/* 029C */ sw     $s0, 0x20($sp)
/* 02A0 */ lb     $t6, 0x5F($sp)
/* 02A4 */ lw     $s7, 0xB8($s5)
/* 02A8 */ lw     $t7, 0x58($sp)
/* 02AC */ beqz   $t6, .L36C
/* 02B0 */ lui    $at, 0x3F80
/* 02B4 */ lw     $t9, GOT_objDrawModel($gp)
/* 02B8 */ mtc1   $at, $f4
/* 02BC */ or     $a0, $s5, $zero
/* 02C0 */ sw     $t7, 0x10($sp)
/* 02C4 */ jalr   $t9
/* 02C8 */ swc1   $f4, 0x14($sp)
/* 02CC */ lbu    $t8, 0x9($s7)
/* 02D0 */ lw     $gp, 0x40($sp)
/* 02D4 */ or     $s1, $zero, $zero
/* 02D8 */ andi   $t9, $t8, 0x1
/* 02DC */ bnez   $t9, .L36C
/* 02E0 */ or     $s0, $s7, $zero
/* 02E4 */ addiu  $s2, $s7, 0x18
/* 02E8 */ addiu  $s3, $s7, 0x1C
/* 02EC */ addiu  $s4, $s7, 0x20
/* 02F0 */ addiu  $s6, $zero, 0xD
.L2F4:
/* 02F4 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 02F8 */ or     $a0, $s5, $zero
/* 02FC */ or     $a1, $s1, $zero
/* 0300 */ or     $a2, $s2, $zero
/* 0304 */ or     $a3, $s3, $zero
/* 0308 */ sw     $s4, 0x10($sp)
/* 030C */ jalr   $t9
/* 0310 */ sw     $zero, 0x14($sp)
/* 0314 */ lwc1   $f6, 0x18($s0)
/* 0318 */ lwc1   $f8, 0xC($s5)
/* 031C */ lw     $gp, 0x40($sp)
/* 0320 */ lwc1   $f16, 0x1C($s0)
/* 0324 */ sub.s  $f10, $f6, $f8
/* 0328 */ lwc1   $f6, 0x20($s0)
/* 032C */ addiu  $s1, $s1, 0x1
/* 0330 */ addiu  $s0, $s0, 0x18
/* 0334 */ swc1   $f10, 0x0($s0)
/* 0338 */ lwc1   $f18, 0x10($s5)
/* 033C */ addiu  $s2, $s2, 0x18
/* 0340 */ addiu  $s3, $s3, 0x18
/* 0344 */ sub.s  $f4, $f16, $f18
/* 0348 */ addiu  $s4, $s4, 0x18
/* 034C */ swc1   $f4, 0x4($s0)
/* 0350 */ lwc1   $f8, 0x14($s5)
/* 0354 */ sub.s  $f10, $f6, $f8
/* 0358 */ bne    $s1, $s6, .L2F4
/* 035C */ swc1   $f10, 0x8($s0)
/* 0360 */ lbu    $t0, 0x9($s7)
/* 0364 */ ori    $t1, $t0, 0x1
/* 0368 */ sb     $t1, 0x9($s7)
.L36C:
/* 036C */ lw     $ra, 0x44($sp)
/* 0370 */ lw     $s0, 0x20($sp)
/* 0374 */ lw     $s1, 0x24($sp)
/* 0378 */ lw     $s2, 0x28($sp)
/* 037C */ lw     $s3, 0x2C($sp)
/* 0380 */ lw     $s4, 0x30($sp)
/* 0384 */ lw     $s5, 0x34($sp)
/* 0388 */ lw     $s6, 0x38($sp)
/* 038C */ lw     $s7, 0x3C($sp)
/* 0390 */ jr     $ra
/* 0394 */ addiu  $sp, $sp, 0x48

# export 4
glabel BossDrakorNebul_free
/* 0398 */ sw     $a0, 0x0($sp)
/* 039C */ sw     $a1, 0x4($sp)
/* 03A0 */ jr     $ra
/* 03A4 */ nop

# export 5
glabel BossDrakorNebul_getModelFlags
/* 03A8 */ sw     $a0, 0x0($sp)
/* 03AC */ or     $v0, $zero, $zero
/* 03B0 */ jr     $ra
/* 03B4 */ nop

# export 6
glabel BossDrakorNebul_getStateSize
/* 03B8 */ sw     $a0, 0x0($sp)
/* 03BC */ sw     $a1, 0x4($sp)
/* 03C0 */ addiu  $v0, $zero, 0x148
/* 03C4 */ jr     $ra
/* 03C8 */ nop

# export 7; 4 fades in (only when hidden), 1 fades out (only when shown)
# export 7
glabel BossDrakorNebul_fade
/* 03CC */ sw     $a1, 0x4($sp)
/* 03D0 */ andi   $t6, $a1, 0xFF
/* 03D4 */ or     $a1, $t6, $zero
/* 03D8 */ addiu  $at, $zero, 0x1
/* 03DC */ beq    $a1, $at, .L414
/* 03E0 */ lw     $v0, 0xB8($a0)
/* 03E4 */ addiu  $at, $zero, 0x4
/* 03E8 */ bne    $a1, $at, .L430
/* 03EC */ nop
/* 03F0 */ lbu    $v1, 0x8($v0)
/* 03F4 */ andi   $t7, $v1, 0x1
/* 03F8 */ beqz   $t7, .L430
/* 03FC */ andi   $t8, $v1, 0xFFF2
/* 0400 */ andi   $t9, $t8, 0xFF
/* 0404 */ sb     $t8, 0x8($v0)
/* 0408 */ ori    $t0, $t9, 0x2
/* 040C */ jr     $ra
/* 0410 */ sb     $t0, 0x8($v0)
.L414:
/* 0414 */ lbu    $v1, 0x8($v0)
/* 0418 */ andi   $t1, $v1, 0x4
/* 041C */ beqz   $t1, .L430
/* 0420 */ andi   $t3, $v1, 0xFFF8
/* 0424 */ sb     $t3, 0x8($v0)
/* 0428 */ ori    $t4, $t3, 0x8
/* 042C */ sb     $t4, 0x8($v0)
.L430:
/* 0430 */ jr     $ra
/* 0434 */ nop

# export 8; flags 1 hidden, 2 fading in, 4 shown, 8 fading out
# export 8
glabel BossDrakorNebul_getState
/* 0438 */ lw     $v1, 0xB8($a0)
/* 043C */ lbu    $v0, 0x8($v1)
/* 0440 */ jr     $ra
/* 0444 */ nop

# every 24 ticks starts three particles 0x6D7/0x6D8 between random points
glabel BossDrakorNebul_updateSparks
/* 0448 */ lui    $gp, 0x0
/* 044C */ ori    $gp, $gp, 0x0
/* 0450 */ nop
/* 0454 */ addiu  $sp, $sp, -0x20
/* 0458 */ sw     $ra, 0x1C($sp)
/* 045C */ sw     $gp, 0x18($sp)
/* 0460 */ sw     $s0, 0x14($sp)
/* 0464 */ sw     $a0, 0x20($sp)
/* 0468 */ lw     $t6, 0x20($sp)
/* 046C */ lw     $at, GOT_D_8008C958($gp)
/* 0470 */ mtc1   $zero, $f10
/* 0474 */ lw     $s0, 0xB8($t6)
/* 0478 */ lwc1   $f6, 0x0($at)
/* 047C */ lui    $at, 0x41C0
/* 0480 */ lwc1   $f4, 0x144($s0)
/* 0484 */ sub.s  $f8, $f4, $f6
/* 0488 */ swc1   $f8, 0x144($s0)
/* 048C */ lwc1   $f0, 0x144($s0)
/* 0490 */ c.lt.s $f10, $f0
/* 0494 */ nop
/* 0498 */ bc1tl  .L570
/* 049C */ lw     $ra, 0x1C($sp)
/* 04A0 */ mtc1   $at, $f16
/* 04A4 */ lbu    $t7, 0x9($s0)
/* 04A8 */ add.s  $f18, $f0, $f16
/* 04AC */ andi   $t8, $t7, 0x1
/* 04B0 */ beqz   $t8, .L56C
/* 04B4 */ swc1   $f18, 0x144($s0)
/* 04B8 */ lw     $t9, GOT_mathRnd($gp)
/* 04BC */ addiu  $a0, $zero, 0x1
/* 04C0 */ addiu  $a1, $zero, 0x6
/* 04C4 */ jalr   $t9
/* 04C8 */ nop
/* 04CC */ lw     $gp, 0x18($sp)
/* 04D0 */ lw     $a0, 0x20($sp)
/* 04D4 */ or     $a1, $s0, $zero
/* 04D8 */ lw     $t9, GOT_text($gp)
/* 04DC */ andi   $a2, $v0, 0xFF
/* 04E0 */ addiu  $a3, $zero, 0x6D7
/* 04E4 */ addiu  $t9, $t9, %lo(BossDrakorNebul_sparkOnArm)
/* 04E8 */ jalr   $t9
/* 04EC */ nop
/* 04F0 */ lw     $gp, 0x18($sp)
/* 04F4 */ addiu  $a0, $zero, 0x1
/* 04F8 */ addiu  $a1, $zero, 0x3
/* 04FC */ lw     $t9, GOT_mathRnd($gp)
/* 0500 */ jalr   $t9
/* 0504 */ nop
/* 0508 */ lw     $gp, 0x18($sp)
/* 050C */ lw     $a0, 0x20($sp)
/* 0510 */ or     $a1, $s0, $zero
/* 0514 */ lw     $t9, GOT_text($gp)
/* 0518 */ andi   $a2, $v0, 0xFF
/* 051C */ addiu  $a3, $zero, 0x6D7
/* 0520 */ addiu  $t9, $t9, %lo(BossDrakorNebul_sparkOnArm)
/* 0524 */ jalr   $t9
/* 0528 */ nop
/* 052C */ lw     $gp, 0x18($sp)
/* 0530 */ addiu  $a0, $zero, 0x1
/* 0534 */ addiu  $a1, $zero, 0x6
/* 0538 */ lw     $t9, GOT_mathRnd($gp)
/* 053C */ jalr   $t9
/* 0540 */ nop
/* 0544 */ lw     $gp, 0x18($sp)
/* 0548 */ lw     $a0, 0x20($sp)
/* 054C */ or     $a1, $s0, $zero
/* 0550 */ lw     $t9, GOT_text($gp)
/* 0554 */ andi   $a2, $v0, 0xFF
/* 0558 */ addiu  $a3, $zero, 0x6D8
/* 055C */ addiu  $t9, $t9, %lo(BossDrakorNebul_sparkOnArm)
/* 0560 */ jalr   $t9
/* 0564 */ nop
/* 0568 */ lw     $gp, 0x18($sp)
.L56C:
/* 056C */ lw     $ra, 0x1C($sp)
.L570:
/* 0570 */ lw     $s0, 0x14($sp)
/* 0574 */ addiu  $sp, $sp, 0x20
/* 0578 */ jr     $ra
/* 057C */ nop

# two particles between neighbouring points of a table, more scattered near the start
glabel BossDrakorNebul_sparkOnArm
/* 0580 */ lui    $gp, 0x0
/* 0584 */ ori    $gp, $gp, 0x0
/* 0588 */ nop
/* 058C */ addiu  $sp, $sp, -0x88
/* 0590 */ sw     $s0, 0x38($sp)
/* 0594 */ sw     $a2, 0x90($sp)
/* 0598 */ andi   $t6, $a2, 0xFF
/* 059C */ or     $a2, $t6, $zero
/* 05A0 */ or     $s0, $a1, $zero
/* 05A4 */ sw     $ra, 0x44($sp)
/* 05A8 */ sw     $gp, 0x40($sp)
/* 05AC */ sw     $s1, 0x3C($sp)
/* 05B0 */ sdc1   $f24, 0x30($sp)
/* 05B4 */ sdc1   $f22, 0x28($sp)
/* 05B8 */ sdc1   $f20, 0x20($sp)
/* 05BC */ sw     $a0, 0x88($sp)
/* 05C0 */ sw     $a3, 0x94($sp)
/* 05C4 */ negu   $s1, $a2
/* 05C8 */ sll    $t7, $s1, 2
/* 05CC */ addu   $t7, $t7, $s1
/* 05D0 */ sll    $t9, $a2, 2
/* 05D4 */ sll    $t7, $t7, 1
/* 05D8 */ sll    $t8, $a2, 2
/* 05DC */ subu   $t9, $t9, $a2
/* 05E0 */ addiu  $s1, $t7, 0x3C
/* 05E4 */ subu   $t8, $t8, $a2
/* 05E8 */ sll    $t9, $t9, 3
/* 05EC */ sh     $s1, 0x72($sp)
/* 05F0 */ sll    $t8, $t8, 3
/* 05F4 */ addu   $t0, $s0, $t9
/* 05F8 */ lwc1   $f4, 0x18($t0)
/* 05FC */ addu   $v1, $s0, $t8
/* 0600 */ lwc1   $f20, 0x0($v1)
/* 0604 */ lwc1   $f24, 0x8($v1)
/* 0608 */ lw     $t9, GOT_mathRnd($gp)
/* 060C */ swc1   $f4, 0x60($sp)
/* 0610 */ lwc1   $f6, 0x20($t0)
/* 0614 */ sw     $s0, 0x8C($sp)
/* 0618 */ sw     $a2, 0x54($sp)
/* 061C */ or     $a0, $zero, $zero
/* 0620 */ addiu  $a1, $zero, 0x64
/* 0624 */ jalr   $t9
/* 0628 */ swc1   $f6, 0x5C($sp)
/* 062C */ mtc1   $v0, $f8
/* 0630 */ lw     $gp, 0x40($sp)
/* 0634 */ lui    $at, 0x42C8
/* 0638 */ cvt.s.w $f10, $f8
/* 063C */ lw     $t9, GOT_mathRnd($gp)
/* 0640 */ sll    $s0, $s1, 16
/* 0644 */ mtc1   $at, $f16
/* 0648 */ sra    $a1, $s0, 16
/* 064C */ negu   $a0, $a1
/* 0650 */ sw     $a0, 0x48($sp)
/* 0654 */ or     $s0, $a1, $zero
/* 0658 */ jalr   $t9
/* 065C */ div.s  $f22, $f10, $f16
/* 0660 */ lwc1   $f6, 0x60($sp)
/* 0664 */ mtc1   $v0, $f18
/* 0668 */ lw     $gp, 0x40($sp)
/* 066C */ sub.s  $f8, $f6, $f20
/* 0670 */ lw     $a0, 0x48($sp)
/* 0674 */ lw     $t9, GOT_mathRnd($gp)
/* 0678 */ cvt.s.w $f4, $f18
/* 067C */ mul.s  $f10, $f8, $f22
/* 0680 */ or     $a1, $s0, $zero
/* 0684 */ add.s  $f16, $f20, $f10
/* 0688 */ add.s  $f18, $f4, $f16
/* 068C */ jalr   $t9
/* 0690 */ swc1   $f18, 0x78($sp)
/* 0694 */ sra    $t2, $v0, 1
/* 0698 */ mtc1   $t2, $f6
/* 069C */ lw     $gp, 0x40($sp)
/* 06A0 */ lw     $a0, 0x48($sp)
/* 06A4 */ cvt.s.w $f8, $f6
/* 06A8 */ lw     $t9, GOT_mathRnd($gp)
/* 06AC */ or     $a1, $s0, $zero
/* 06B0 */ jalr   $t9
/* 06B4 */ swc1   $f8, 0x7C($sp)
/* 06B8 */ lwc1   $f16, 0x5C($sp)
/* 06BC */ mtc1   $v0, $f10
/* 06C0 */ lw     $gp, 0x40($sp)
/* 06C4 */ sub.s  $f18, $f16, $f24
/* 06C8 */ addiu  $t3, $zero, -0x1
/* 06CC */ lw     $t4, GOT_gDLL_partfx($gp)
/* 06D0 */ cvt.s.w $f4, $f10
/* 06D4 */ mul.s  $f6, $f18, $f22
/* 06D8 */ lw     $t4, 0x0($t4)
/* 06DC */ sw     $t3, 0x10($sp)
/* 06E0 */ sw     $zero, 0x14($sp)
/* 06E4 */ lw     $a0, 0x88($sp)
/* 06E8 */ lw     $a1, 0x94($sp)
/* 06EC */ addiu  $a2, $sp, 0x6C
/* 06F0 */ add.s  $f8, $f24, $f6
/* 06F4 */ addiu  $a3, $zero, 0x2
/* 06F8 */ add.s  $f10, $f4, $f8
/* 06FC */ swc1   $f10, 0x80($sp)
/* 0700 */ lw     $t5, 0x0($t4)
/* 0704 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 0708 */ jalr   $t9
/* 070C */ nop
/* 0710 */ lw     $a2, 0x54($sp)
/* 0714 */ lw     $a3, 0x8C($sp)
/* 0718 */ sh     $s1, 0x72($sp)
/* 071C */ addiu  $a2, $a2, 0x6
/* 0720 */ andi   $t7, $a2, 0xFF
/* 0724 */ sll    $t1, $t7, 2
/* 0728 */ sll    $t8, $t7, 2
/* 072C */ subu   $t1, $t1, $t7
/* 0730 */ subu   $t8, $t8, $t7
/* 0734 */ sll    $t1, $t1, 3
/* 0738 */ sll    $t8, $t8, 3
/* 073C */ addu   $t0, $a3, $t1
/* 0740 */ lw     $gp, 0x40($sp)
/* 0744 */ lwc1   $f16, 0x18($t0)
/* 0748 */ addu   $v1, $a3, $t8
/* 074C */ lwc1   $f20, 0x0($v1)
/* 0750 */ lwc1   $f24, 0x8($v1)
/* 0754 */ lw     $t9, GOT_mathRnd($gp)
/* 0758 */ swc1   $f16, 0x60($sp)
/* 075C */ lwc1   $f18, 0x20($t0)
/* 0760 */ sll    $s0, $s1, 16
/* 0764 */ sra    $t6, $s0, 16
/* 0768 */ or     $s0, $t6, $zero
/* 076C */ or     $a0, $zero, $zero
/* 0770 */ addiu  $a1, $zero, 0x64
/* 0774 */ jalr   $t9
/* 0778 */ swc1   $f18, 0x5C($sp)
/* 077C */ mtc1   $v0, $f6
/* 0780 */ lw     $gp, 0x40($sp)
/* 0784 */ lui    $at, 0x42C8
/* 0788 */ cvt.s.w $f4, $f6
/* 078C */ lw     $t9, GOT_mathRnd($gp)
/* 0790 */ mtc1   $at, $f8
/* 0794 */ negu   $a0, $s0
/* 0798 */ sw     $a0, 0x54($sp)
/* 079C */ or     $a1, $s0, $zero
/* 07A0 */ jalr   $t9
/* 07A4 */ div.s  $f22, $f4, $f8
/* 07A8 */ lwc1   $f18, 0x60($sp)
/* 07AC */ mtc1   $v0, $f10
/* 07B0 */ lw     $gp, 0x40($sp)
/* 07B4 */ sub.s  $f6, $f18, $f20
/* 07B8 */ lw     $s1, 0x54($sp)
/* 07BC */ lw     $t9, GOT_mathRnd($gp)
/* 07C0 */ cvt.s.w $f16, $f10
/* 07C4 */ mul.s  $f4, $f6, $f22
/* 07C8 */ or     $a1, $s0, $zero
/* 07CC */ or     $a0, $s1, $zero
/* 07D0 */ add.s  $f8, $f20, $f4
/* 07D4 */ add.s  $f10, $f16, $f8
/* 07D8 */ jalr   $t9
/* 07DC */ swc1   $f10, 0x78($sp)
/* 07E0 */ sra    $t2, $v0, 1
/* 07E4 */ mtc1   $t2, $f18
/* 07E8 */ lw     $gp, 0x40($sp)
/* 07EC */ or     $a0, $s1, $zero
/* 07F0 */ cvt.s.w $f6, $f18
/* 07F4 */ lw     $t9, GOT_mathRnd($gp)
/* 07F8 */ or     $a1, $s0, $zero
/* 07FC */ jalr   $t9
/* 0800 */ swc1   $f6, 0x7C($sp)
/* 0804 */ lwc1   $f8, 0x5C($sp)
/* 0808 */ mtc1   $v0, $f4
/* 080C */ lw     $gp, 0x40($sp)
/* 0810 */ sub.s  $f10, $f8, $f24
/* 0814 */ addiu  $t3, $zero, -0x1
/* 0818 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 081C */ cvt.s.w $f16, $f4
/* 0820 */ mul.s  $f18, $f10, $f22
/* 0824 */ lw     $t4, 0x0($t4)
/* 0828 */ sw     $t3, 0x10($sp)
/* 082C */ sw     $zero, 0x14($sp)
/* 0830 */ lw     $a0, 0x88($sp)
/* 0834 */ lw     $a1, 0x94($sp)
/* 0838 */ addiu  $a2, $sp, 0x6C
/* 083C */ add.s  $f6, $f24, $f18
/* 0840 */ addiu  $a3, $zero, 0x2
/* 0844 */ add.s  $f4, $f16, $f6
/* 0848 */ swc1   $f4, 0x80($sp)
/* 084C */ lw     $t5, 0x0($t4)
/* 0850 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 0854 */ jalr   $t9
/* 0858 */ nop
/* 085C */ lw     $gp, 0x40($sp)
/* 0860 */ lw     $ra, 0x44($sp)
/* 0864 */ ldc1   $f20, 0x20($sp)
/* 0868 */ ldc1   $f22, 0x28($sp)
/* 086C */ ldc1   $f24, 0x30($sp)
/* 0870 */ lw     $s0, 0x38($sp)
/* 0874 */ lw     $s1, 0x3C($sp)
/* 0878 */ jr     $ra
/* 087C */ addiu  $sp, $sp, 0x88

dll_rodata
ro_0:
    .word 0x3F59999A  # 0.85f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
