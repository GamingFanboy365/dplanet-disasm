# DLL 753 (id 0x8220): DR_cradle (objects: DR_cradle)
# text 0x8B0, rodata 0x50, data 0x30, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DR_cradle_ctor
dll_dtor   DR_cradle_dtor
dll_export DR_cradle_setup  # 0
dll_export DR_cradle_control  # 1
dll_export DR_cradle_update  # 2
dll_export DR_cradle_print  # 3
dll_export DR_cradle_free  # 4
dll_export DR_cradle_getModelFlags  # 5
dll_export DR_cradle_getStateSize  # 6
dll_header_end

dll_got
got_import D_8008C9E4, 0x10
got_import mmAlloc, 0x14
got_import func_80004C5C, 0x18
got_import func_80004CE8, 0x1C
got_import func_80005094, 0x20
got_import func_800147EC, 0x24
got_import func_800155C4, 0x28
got_import D_8008C9A4, 0x2C
got_import func_80023914, 0x30
got_import func_800311E4, 0x34
got_import func_8001621C, 0x38
got_import D_8008C958, 0x3C
got_import func_80060B20, 0x40
got_import func_800053B0, 0x44
got_import func_80014670, 0x48
got_import func_800160E0, 0x4C
got_import func_800211B4, 0x50
got_import func_80035000, 0x54
dll_gp_relocs
    .word DR_cradle_setup
    .word DR_cradle_control
    .word DR_cradle_print
dll_data_relocs
dll_got_end

dll_text

glabel DR_cradle_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DR_cradle_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DR_cradle_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x40
/* 0028 */ sw     $ra, 0x24($sp)
/* 002C */ sw     $gp, 0x20($sp)
/* 0030 */ sw     $s0, 0x1C($sp)
/* 0034 */ lw     $t6, GOT_data($gp)
/* 0038 */ lw     $s0, 0xB8($a0)
/* 003C */ or     $a3, $zero, $zero
/* 0040 */ lw     $t6, %lo(data_24)($t6)
/* 0044 */ addiu  $t3, $zero, 0x1
/* 0048 */ addiu  $t4, $zero, -0x1
/* 004C */ sw     $t6, 0x38($sp)
/* 0050 */ lbu    $t7, 0x18($a1)
/* 0054 */ sll    $t8, $t7, 8
/* 0058 */ sh     $t8, 0x4($a0)
/* 005C */ lbu    $t9, 0x19($a1)
/* 0060 */ sll    $t0, $t9, 8
/* 0064 */ sh     $t0, 0x2($a0)
/* 0068 */ lbu    $t1, 0x1A($a1)
/* 006C */ sll    $t2, $t1, 8
/* 0070 */ bnez   $a2, .LB0
/* 0074 */ sh     $t2, 0x0($a0)
/* 0078 */ lw     $t5, GOT_D_8008C9E4($gp)
/* 007C */ lwc1   $f12, 0xC($a0)
/* 0080 */ lwc1   $f14, 0x10($a0)
/* 0084 */ lw     $t5, 0x0($t5)
/* 0088 */ lw     $a2, 0x14($a0)
/* 008C */ sw     $t4, 0x14($sp)
/* 0090 */ sw     $t3, 0x10($sp)
/* 0094 */ lw     $t6, 0x0($t5)
/* 0098 */ addiu  $a3, $sp, 0x38
/* 009C */ lw     $t9, 0x14($t6)  # D_8008C9E4[4]
/* 00A0 */ jalr   $t9
/* 00A4 */ nop
/* 00A8 */ lw     $gp, 0x20($sp)
/* 00AC */ or     $a3, $v0, $zero
.LB0:
/* 00B0 */ beqz   $a3, .L1A8
/* 00B4 */ nop
/* 00B8 */ lw     $t7, GOT_D_8008C9E4($gp)
/* 00BC */ or     $a0, $a3, $zero
/* 00C0 */ lw     $t7, 0x0($t7)
/* 00C4 */ lw     $t8, 0x0($t7)
/* 00C8 */ lw     $t9, 0x1C($t8)  # D_8008C9E4[6]
/* 00CC */ jalr   $t9
/* 00D0 */ nop
/* 00D4 */ lw     $gp, 0x20($sp)
/* 00D8 */ sw     $v0, 0x2C($sp)
/* 00DC */ or     $a0, $v0, $zero
/* 00E0 */ lw     $t0, GOT_D_8008C9E4($gp)
/* 00E4 */ lw     $t0, 0x0($t0)
/* 00E8 */ lw     $t1, 0x0($t0)
/* 00EC */ lw     $t9, 0x74($t1)  # D_8008C9E4[28]
/* 00F0 */ jalr   $t9
/* 00F4 */ nop
/* 00F8 */ lw     $gp, 0x20($sp)
/* 00FC */ addiu  $v1, $v0, -0x1
/* 0100 */ sll    $t2, $v1, 2
/* 0104 */ lw     $t9, GOT_mmAlloc($gp)
/* 0108 */ sll    $a0, $t2, 2
/* 010C */ subu   $a0, $a0, $t2
/* 0110 */ sll    $t3, $a0, 2
/* 0114 */ sw     $t2, 0x30($sp)
/* 0118 */ or     $a0, $t3, $zero
/* 011C */ addiu  $a1, $zero, 0xFF
/* 0120 */ jalr   $t9
/* 0124 */ or     $a2, $zero, $zero
/* 0128 */ lw     $gp, 0x20($sp)
/* 012C */ sw     $v0, 0xA0($s0)
/* 0130 */ lw     $v1, 0x30($sp)
/* 0134 */ lw     $t5, GOT_func_80004C5C($gp)
/* 0138 */ lw     $t6, GOT_func_80004CE8($gp)
/* 013C */ sll    $t4, $v1, 2
/* 0140 */ addu   $a2, $v0, $t4
/* 0144 */ lw     $t7, GOT_D_8008C9E4($gp)
/* 0148 */ addu   $a3, $a2, $t4
/* 014C */ sw     $a2, 0xA4($s0)
/* 0150 */ sw     $a3, 0xA8($s0)
/* 0154 */ sw     $v0, 0x84($s0)
/* 0158 */ sw     $a2, 0x88($s0)
/* 015C */ sw     $a3, 0x8C($s0)
/* 0160 */ sw     $zero, 0x80($s0)
/* 0164 */ sw     $t5, 0x94($s0)
/* 0168 */ sw     $t6, 0x98($s0)
/* 016C */ lw     $t7, 0x0($t7)
/* 0170 */ sw     $zero, 0x10($sp)
/* 0174 */ lw     $a0, 0x2C($sp)
/* 0178 */ lw     $t8, 0x0($t7)
/* 017C */ or     $a1, $v0, $zero
/* 0180 */ lw     $t9, 0x78($t8)  # D_8008C9E4[29]
/* 0184 */ jalr   $t9
/* 0188 */ nop
/* 018C */ lw     $gp, 0x20($sp)
/* 0190 */ sw     $v0, 0x90($s0)
/* 0194 */ or     $a0, $s0, $zero
/* 0198 */ lw     $t9, GOT_func_80005094($gp)
/* 019C */ jalr   $t9
/* 01A0 */ nop
/* 01A4 */ lw     $gp, 0x20($sp)
.L1A8:
/* 01A8 */ lw     $t9, GOT_func_800147EC($gp)
/* 01AC */ addiu  $a0, $zero, 0x65F
/* 01B0 */ jalr   $t9
/* 01B4 */ nop
/* 01B8 */ lw     $gp, 0x20($sp)
/* 01BC */ mtc1   $zero, $f4
/* 01C0 */ addiu  $t0, $zero, 0x1
/* 01C4 */ sb     $v0, 0xB4($s0)
/* 01C8 */ sb     $t0, 0xB5($s0)
/* 01CC */ sb     $zero, 0xB6($s0)
/* 01D0 */ sb     $zero, 0xB8($s0)
/* 01D4 */ swc1   $f4, 0x9C($s0)
/* 01D8 */ lw     $ra, 0x24($sp)
/* 01DC */ lw     $s0, 0x1C($sp)
/* 01E0 */ addiu  $sp, $sp, 0x40
/* 01E4 */ jr     $ra
/* 01E8 */ nop

# export 1
glabel DR_cradle_control
/* 01EC */ lui    $gp, 0x0
/* 01F0 */ ori    $gp, $gp, 0x0
/* 01F4 */ nop
/* 01F8 */ addiu  $sp, $sp, -0x80
/* 01FC */ sw     $s3, 0x34($sp)
/* 0200 */ or     $s3, $a0, $zero
/* 0204 */ sw     $ra, 0x3C($sp)
/* 0208 */ sw     $gp, 0x38($sp)
/* 020C */ sw     $s2, 0x30($sp)
/* 0210 */ sw     $s1, 0x2C($sp)
/* 0214 */ sw     $s0, 0x28($sp)
/* 0218 */ lw     $s2, 0xB8($s3)
/* 021C */ lb     $t6, 0xB4($s2)
/* 0220 */ beqz   $t6, .L738
/* 0224 */ nop
/* 0228 */ lb     $v0, 0xB8($s2)
/* 022C */ addiu  $t7, $v0, -0x1
/* 0230 */ bgez   $v0, .L2B4
/* 0234 */ sb     $t7, 0xB8($s2)
/* 0238 */ lw     $t9, GOT_func_800155C4($gp)
/* 023C */ or     $a0, $zero, $zero
/* 0240 */ addiu  $a1, $zero, 0x2
/* 0244 */ jalr   $t9
/* 0248 */ nop
/* 024C */ lw     $gp, 0x38($sp)
/* 0250 */ sll    $t8, $v0, 1
/* 0254 */ or     $a0, $s3, $zero
/* 0258 */ lw     $t9, GOT_data($gp)
/* 025C */ lw     $t1, GOT_D_8008C9A4($gp)
/* 0260 */ addiu  $a2, $zero, 0x7F
/* 0264 */ addiu  $t9, $t9, %lo(data_0)
/* 0268 */ addu   $t0, $t8, $t9
/* 026C */ lhu    $a1, 0x0($t0)
/* 0270 */ lw     $t1, 0x0($t1)
/* 0274 */ sw     $zero, 0x18($sp)
/* 0278 */ sw     $zero, 0x14($sp)
/* 027C */ sw     $zero, 0x10($sp)
/* 0280 */ lw     $t2, 0x0($t1)
/* 0284 */ or     $a3, $zero, $zero
/* 0288 */ lw     $t9, 0xC($t2)  # D_8008C9A4[2]
/* 028C */ jalr   $t9
/* 0290 */ nop
/* 0294 */ lw     $gp, 0x38($sp)
/* 0298 */ addiu  $a0, $zero, 0x28
/* 029C */ addiu  $a1, $zero, 0x3C
/* 02A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 02A4 */ jalr   $t9
/* 02A8 */ nop
/* 02AC */ lw     $gp, 0x38($sp)
/* 02B0 */ sb     $v0, 0xB8($s2)
.L2B4:
/* 02B4 */ lbu    $v0, 0xB6($s2)
/* 02B8 */ beqz   $v0, .L2C4
/* 02BC */ addiu  $t3, $v0, -0x1
/* 02C0 */ sb     $t3, 0xB6($s2)
.L2C4:
/* 02C4 */ lw     $t9, GOT_func_80023914($gp)
/* 02C8 */ jalr   $t9
/* 02CC */ nop
/* 02D0 */ beqz   $v0, .L7FC
/* 02D4 */ lw     $gp, 0x38($sp)
/* 02D8 */ lwc1   $f4, 0x18($s3)
/* 02DC */ lwc1   $f6, 0x18($v0)
/* 02E0 */ lwc1   $f8, 0x1C($s3)
/* 02E4 */ lwc1   $f10, 0x1C($v0)
/* 02E8 */ sub.s  $f12, $f4, $f6
/* 02EC */ lwc1   $f16, 0x20($s3)
/* 02F0 */ lwc1   $f18, 0x20($v0)
/* 02F4 */ sub.s  $f0, $f8, $f10
/* 02F8 */ mul.s  $f4, $f12, $f12
/* 02FC */ lbu    $t4, 0xB6($s2)
/* 0300 */ sub.s  $f2, $f16, $f18
/* 0304 */ mul.s  $f6, $f0, $f0
/* 0308 */ slti   $at, $t4, 0xB
/* 030C */ mul.s  $f10, $f2, $f2
/* 0310 */ add.s  $f8, $f4, $f6
/* 0314 */ beqz   $at, .L6D0
/* 0318 */ add.s  $f12, $f8, $f10
/* 031C */ lw     $t9, GOT_func_800311E4($gp)
/* 0320 */ addiu  $a0, $zero, 0x1A
/* 0324 */ addiu  $a1, $sp, 0x70
/* 0328 */ jalr   $t9
/* 032C */ swc1   $f12, 0x60($sp)
/* 0330 */ lw     $t5, 0x70($sp)
/* 0334 */ lw     $gp, 0x38($sp)
/* 0338 */ or     $s1, $zero, $zero
/* 033C */ blez   $t5, .L460
/* 0340 */ or     $v1, $zero, $zero
/* 0344 */ or     $s0, $v0, $zero
.L348:
/* 0348 */ bnez   $s1, .L394
/* 034C */ or     $v0, $s1, $zero
/* 0350 */ lw     $t9, GOT_func_8001621C($gp)
/* 0354 */ lw     $a1, 0x0($s0)
/* 0358 */ sw     $v1, 0x6C($sp)
/* 035C */ sw     $v0, 0x44($sp)
/* 0360 */ addiu  $a0, $s3, 0x18
/* 0364 */ jalr   $t9
/* 0368 */ addiu  $a1, $a1, 0x18
/* 036C */ lui    $at, 0x42F0
/* 0370 */ mtc1   $at, $f16
/* 0374 */ lw     $gp, 0x38($sp)
/* 0378 */ lw     $v0, 0x44($sp)
/* 037C */ c.lt.s $f0, $f16
/* 0380 */ lw     $v1, 0x6C($sp)
/* 0384 */ bc1fl  .L398
/* 0388 */ addiu  $at, $zero, 0x2
/* 038C */ addiu  $s1, $zero, 0x1
/* 0390 */ addiu  $v0, $zero, 0x1
.L394:
/* 0394 */ addiu  $at, $zero, 0x2
.L398:
/* 0398 */ beq    $v0, $at, .L3D8
/* 039C */ addiu  $a0, $s3, 0x18
/* 03A0 */ lw     $t9, GOT_func_8001621C($gp)
/* 03A4 */ lw     $a1, 0x0($s0)
/* 03A8 */ sw     $v1, 0x6C($sp)
/* 03AC */ jalr   $t9
/* 03B0 */ addiu  $a1, $a1, 0x18
/* 03B4 */ lui    $at, 0x4220
/* 03B8 */ mtc1   $at, $f18
/* 03BC */ lw     $gp, 0x38($sp)
/* 03C0 */ lw     $v1, 0x6C($sp)
/* 03C4 */ c.lt.s $f0, $f18
/* 03C8 */ nop
/* 03CC */ bc1fl  .L3DC
/* 03D0 */ lb     $t6, 0xB5($s2)
/* 03D4 */ addiu  $s1, $zero, 0x2
.L3D8:
/* 03D8 */ lb     $t6, 0xB5($s2)
.L3DC:
/* 03DC */ lui    $at, 0x43FA
/* 03E0 */ mtc1   $at, $f6
/* 03E4 */ lwc1   $f4, 0x9C($s2)
/* 03E8 */ mtc1   $t6, $f10
/* 03EC */ lw     $v0, 0x0($s0)
/* 03F0 */ mul.s  $f8, $f4, $f6
/* 03F4 */ lw     $at, GOT_D_8008C958($gp)
/* 03F8 */ lhu    $t7, 0xB0($v0)
/* 03FC */ lh     $t2, 0x0($v0)
/* 0400 */ lwc1   $f4, 0x0($at)
/* 0404 */ andi   $t8, $t7, 0x1
/* 0408 */ cvt.s.w $f16, $f10
/* 040C */ sll    $t0, $t8, 1
/* 0410 */ addiu  $t1, $t0, -0x1
/* 0414 */ mtc1   $t1, $f10
/* 0418 */ addiu  $v1, $v1, 0x1
/* 041C */ addiu  $s0, $s0, 0x4
/* 0420 */ mul.s  $f18, $f8, $f16
/* 0424 */ cvt.s.w $f8, $f10
/* 0428 */ mul.s  $f6, $f18, $f4
/* 042C */ mtc1   $t2, $f18
/* 0430 */ nop
/* 0434 */ cvt.s.w $f4, $f18
/* 0438 */ mul.s  $f16, $f6, $f8
/* 043C */ sub.s  $f10, $f4, $f16
/* 0440 */ trunc.w.s $f6, $f10
/* 0444 */ mfc1   $t3, $f6
/* 0448 */ nop
/* 044C */ sh     $t3, 0x0($v0)
/* 0450 */ lw     $t4, 0x70($sp)
/* 0454 */ slt    $at, $v1, $t4
/* 0458 */ bnez   $at, .L348
/* 045C */ nop
.L460:
/* 0460 */ lw     $t9, GOT_func_800147EC($gp)
/* 0464 */ addiu  $a0, $zero, 0x65D
/* 0468 */ jalr   $t9
/* 046C */ nop
/* 0470 */ andi   $t5, $v0, 0xFF
/* 0474 */ lw     $gp, 0x38($sp)
/* 0478 */ bnez   $t5, .L490
/* 047C */ andi   $v1, $v0, 0xFF
/* 0480 */ lb     $t6, 0xB5($s2)
/* 0484 */ bnez   $t6, .L490
/* 0488 */ nop
/* 048C */ or     $v1, $zero, $zero
.L490:
/* 0490 */ beqz   $v1, .L4AC
/* 0494 */ nop
/* 0498 */ lb     $t7, 0xB5($s2)
/* 049C */ addiu  $at, $zero, -0x1
/* 04A0 */ bne    $t7, $at, .L4AC
/* 04A4 */ nop
/* 04A8 */ or     $v1, $zero, $zero
.L4AC:
/* 04AC */ beqz   $v1, .L4EC
/* 04B0 */ nop
/* 04B4 */ lw     $at, GOT_ro($gp)
/* 04B8 */ lwc1   $f8, 0x9C($s2)
/* 04BC */ mtc1   $zero, $f12
/* 04C0 */ lwc1   $f18, %lo(ro_38)($at)
/* 04C4 */ mov.s  $f2, $f12
/* 04C8 */ c.lt.s $f8, $f18
/* 04CC */ nop
/* 04D0 */ bc1fl  .L504
/* 04D4 */ cvt.d.s $f4, $f2
/* 04D8 */ lb     $t8, 0xB5($s2)
/* 04DC */ swc1   $f12, 0x9C($s2)
/* 04E0 */ negu   $t0, $t8
/* 04E4 */ b      .L500
/* 04E8 */ sb     $t0, 0xB5($s2)
.L4EC:
/* 04EC */ lw     $t2, GOT_data($gp)
/* 04F0 */ sll    $t1, $s1, 2
/* 04F4 */ addiu  $t2, $t2, %lo(data_8)
/* 04F8 */ addu   $t9, $t1, $t2
/* 04FC */ lwc1   $f2, 0x0($t9)
.L500:
/* 0500 */ cvt.d.s $f4, $f2
.L504:
/* 0504 */ lw     $t9, GOT_func_80060B20($gp)
/* 0508 */ lw     $a0, GOT_ro($gp)
/* 050C */ mfc1   $a3, $f4
/* 0510 */ mfc1   $a2, $f5
/* 0514 */ swc1   $f2, 0x64($sp)
/* 0518 */ jalr   $t9
/* 051C */ addiu  $a0, $a0, %lo(ro_10)
/* 0520 */ lwc1   $f2, 0x64($sp)
/* 0524 */ lwc1   $f0, 0x9C($s2)
/* 0528 */ lw     $gp, 0x38($sp)
/* 052C */ c.lt.s $f2, $f0
/* 0530 */ nop
/* 0534 */ bc1fl  .L558
/* 0538 */ c.lt.s $f0, $f2
/* 053C */ lw     $at, GOT_ro($gp)
/* 0540 */ lwc1   $f16, %lo(ro_3C)($at)
/* 0544 */ sub.s  $f10, $f0, $f16
/* 0548 */ swc1   $f10, 0x9C($s2)
/* 054C */ b      .L578
/* 0550 */ lwc1   $f0, 0x9C($s2)
/* 0554 */ c.lt.s $f0, $f2
.L558:
/* 0558 */ nop
/* 055C */ bc1fl  .L57C
/* 0560 */ lb     $t3, 0xB5($s2)
/* 0564 */ lw     $at, GOT_ro($gp)
/* 0568 */ lwc1   $f6, %lo(ro_40)($at)
/* 056C */ add.s  $f8, $f0, $f6
/* 0570 */ swc1   $f8, 0x9C($s2)
/* 0574 */ lwc1   $f0, 0x9C($s2)
.L578:
/* 0578 */ lb     $t3, 0xB5($s2)
.L57C:
/* 057C */ lui    $at, 0xC254
/* 0580 */ mtc1   $at, $f18
/* 0584 */ mtc1   $t3, $f16
/* 0588 */ lui    $at, 0x4254
/* 058C */ mul.s  $f4, $f0, $f18
/* 0590 */ lw     $t9, GOT_func_800053B0($gp)
/* 0594 */ or     $a0, $s2, $zero
/* 0598 */ cvt.s.w $f10, $f16
/* 059C */ mul.s  $f6, $f4, $f10
/* 05A0 */ mtc1   $at, $f4
/* 05A4 */ trunc.w.s $f8, $f6
/* 05A8 */ mfc1   $v0, $f8
/* 05AC */ nop
/* 05B0 */ sll    $t5, $v0, 24
/* 05B4 */ sra    $t6, $t5, 24
/* 05B8 */ negu   $t7, $t6
/* 05BC */ mtc1   $t7, $f18
/* 05C0 */ sb     $t6, 0x52($sp)
/* 05C4 */ cvt.s.w $f16, $f18
/* 05C8 */ div.s  $f10, $f16, $f4
/* 05CC */ mfc1   $a1, $f10
/* 05D0 */ jalr   $t9
/* 05D4 */ nop
/* 05D8 */ beqz   $v0, .L668
/* 05DC */ lw     $gp, 0x38($sp)
/* 05E0 */ lb     $t8, 0xB5($s2)
/* 05E4 */ mtc1   $zero, $f0
/* 05E8 */ lw     $at, GOT_ro($gp)
/* 05EC */ negu   $t0, $t8
/* 05F0 */ sb     $t0, 0xB5($s2)
/* 05F4 */ swc1   $f0, 0x9C($s2)
/* 05F8 */ lwc1   $f6, 0x60($sp)
/* 05FC */ lwc1   $f8, %lo(ro_44)($at)
/* 0600 */ addiu  $t1, $zero, 0x3C
/* 0604 */ addiu  $t2, $zero, 0x14
/* 0608 */ c.lt.s $f6, $f8
/* 060C */ nop
/* 0610 */ bc1fl  .L624
/* 0614 */ sb     $t2, 0xB6($s2)
/* 0618 */ b      .L624
/* 061C */ sb     $t1, 0xB6($s2)
/* 0620 */ sb     $t2, 0xB6($s2)
.L624:
/* 0624 */ lb     $t9, 0xB5($s2)
/* 0628 */ blez   $t9, .L64C
/* 062C */ nop
/* 0630 */ lw     $t9, GOT_func_80014670($gp)
/* 0634 */ addiu  $a0, $zero, 0x65D
/* 0638 */ or     $a1, $zero, $zero
/* 063C */ jalr   $t9
/* 0640 */ nop
/* 0644 */ b      .L6B4
/* 0648 */ lw     $gp, 0x38($sp)
.L64C:
/* 064C */ lw     $t9, GOT_func_80014670($gp)
/* 0650 */ addiu  $a0, $zero, 0x65D
/* 0654 */ addiu  $a1, $zero, 0x1
/* 0658 */ jalr   $t9
/* 065C */ nop
/* 0660 */ b      .L6B4
/* 0664 */ lw     $gp, 0x38($sp)
.L668:
/* 0668 */ mtc1   $zero, $f0
/* 066C */ lwc1   $f12, 0x74($s2)
/* 0670 */ c.eq.s $f0, $f12
/* 0674 */ nop
/* 0678 */ bc1f   .L694
/* 067C */ nop
/* 0680 */ lwc1   $f18, 0x7C($s2)
/* 0684 */ c.eq.s $f0, $f18
/* 0688 */ nop
/* 068C */ bc1tl  .L6B8
/* 0690 */ lwc1   $f16, 0x68($s2)
.L694:
/* 0694 */ lw     $t9, GOT_func_800160E0($gp)
/* 0698 */ lwc1   $f14, 0x7C($s2)
/* 069C */ jalr   $t9
/* 06A0 */ nop
/* 06A4 */ ori    $at, $zero, 0x8000
/* 06A8 */ addu   $t3, $v0, $at
/* 06AC */ lw     $gp, 0x38($sp)
/* 06B0 */ sh     $t3, 0x0($s3)
.L6B4:
/* 06B4 */ lwc1   $f16, 0x68($s2)
.L6B8:
/* 06B8 */ swc1   $f16, 0xC($s3)
/* 06BC */ lwc1   $f4, 0x6C($s2)
/* 06C0 */ swc1   $f4, 0x10($s3)
/* 06C4 */ lwc1   $f10, 0x70($s2)
/* 06C8 */ b      .L6D4
/* 06CC */ swc1   $f10, 0x14($s3)
.L6D0:
/* 06D0 */ sb     $zero, 0x52($sp)
.L6D4:
/* 06D4 */ lw     $s1, GOT_data($gp)
/* 06D8 */ or     $s0, $zero, $zero
/* 06DC */ addiu  $s1, $s1, %lo(data_14)
.L6E0:
/* 06E0 */ lw     $t9, GOT_func_800211B4($gp)
/* 06E4 */ sll    $t4, $s0, 2
/* 06E8 */ addu   $t5, $s1, $t4
/* 06EC */ jalr   $t9
/* 06F0 */ lw     $a0, 0x0($t5)
/* 06F4 */ lw     $gp, 0x38($sp)
/* 06F8 */ beqz   $v0, .L71C
/* 06FC */ or     $a0, $v0, $zero
/* 0700 */ lw     $t6, 0x68($v0)
/* 0704 */ lb     $a1, 0x52($sp)
/* 0708 */ lw     $t7, 0x0($t6)
/* 070C */ lw     $t9, 0x20($t7)
/* 0710 */ jalr   $t9
/* 0714 */ nop
/* 0718 */ lw     $gp, 0x38($sp)
.L71C:
/* 071C */ addiu  $s0, $s0, 0x1
/* 0720 */ andi   $t8, $s0, 0xFF
/* 0724 */ slti   $at, $t8, 0x4
/* 0728 */ bnez   $at, .L6E0
/* 072C */ or     $s0, $t8, $zero
/* 0730 */ b      .L800
/* 0734 */ lw     $ra, 0x3C($sp)
.L738:
/* 0738 */ lw     $t9, GOT_func_800147EC($gp)
/* 073C */ addiu  $a0, $zero, 0x65F
/* 0740 */ jalr   $t9
/* 0744 */ nop
/* 0748 */ sll    $t0, $v0, 24
/* 074C */ sra    $t1, $t0, 24
/* 0750 */ lw     $gp, 0x38($sp)
/* 0754 */ beqz   $t1, .L7CC
/* 0758 */ sb     $v0, 0xB4($s2)
/* 075C */ lw     $t9, GOT_func_800147EC($gp)
/* 0760 */ addiu  $a0, $zero, 0x690
/* 0764 */ jalr   $t9
/* 0768 */ nop
/* 076C */ beqz   $v0, .L7B8
/* 0770 */ lw     $gp, 0x38($sp)
/* 0774 */ lb     $t2, 0xB4($s2)
/* 0778 */ beqz   $t2, .L7B8
/* 077C */ nop
/* 0780 */ lw     $t9, GOT_func_80023914($gp)
/* 0784 */ jalr   $t9
/* 0788 */ nop
/* 078C */ beqz   $v0, .L7B8
/* 0790 */ lw     $gp, 0x38($sp)
/* 0794 */ lw     $t3, 0x30($v0)
/* 0798 */ beq    $s3, $t3, .L7B8
/* 079C */ nop
/* 07A0 */ sb     $zero, 0xB4($s2)
/* 07A4 */ lw     $t9, GOT_func_80060B20($gp)
/* 07A8 */ lw     $a0, GOT_ro($gp)
/* 07AC */ jalr   $t9
/* 07B0 */ addiu  $a0, $a0, %lo(ro_1C)
/* 07B4 */ lw     $gp, 0x38($sp)
.L7B8:
/* 07B8 */ lw     $t9, GOT_func_80060B20($gp)
/* 07BC */ lw     $a0, GOT_ro($gp)
/* 07C0 */ jalr   $t9
/* 07C4 */ addiu  $a0, $a0, %lo(ro_24)
/* 07C8 */ lw     $gp, 0x38($sp)
.L7CC:
/* 07CC */ mtc1   $zero, $f12
/* 07D0 */ lwc1   $f0, 0x9C($s2)
/* 07D4 */ c.lt.s $f12, $f0
/* 07D8 */ nop
/* 07DC */ bc1fl  .L7FC
/* 07E0 */ swc1   $f12, 0x9C($s2)
/* 07E4 */ lw     $at, GOT_ro($gp)
/* 07E8 */ lwc1   $f6, %lo(ro_48)($at)
/* 07EC */ sub.s  $f8, $f0, $f6
/* 07F0 */ b      .L7FC
/* 07F4 */ swc1   $f8, 0x9C($s2)
/* 07F8 */ swc1   $f12, 0x9C($s2)
.L7FC:
/* 07FC */ lw     $ra, 0x3C($sp)
.L800:
/* 0800 */ lw     $s0, 0x28($sp)
/* 0804 */ lw     $s1, 0x2C($sp)
/* 0808 */ lw     $s2, 0x30($sp)
/* 080C */ lw     $s3, 0x34($sp)
/* 0810 */ jr     $ra
/* 0814 */ addiu  $sp, $sp, 0x80

# export 2
glabel DR_cradle_update
/* 0818 */ sw     $a0, 0x0($sp)
/* 081C */ jr     $ra
/* 0820 */ nop

# export 3
glabel DR_cradle_print
/* 0824 */ lui    $gp, 0x0
/* 0828 */ ori    $gp, $gp, 0x0
/* 082C */ nop
/* 0830 */ addiu  $sp, $sp, -0x28
/* 0834 */ sw     $ra, 0x24($sp)
/* 0838 */ sw     $gp, 0x20($sp)
/* 083C */ lb     $t6, 0x3F($sp)
/* 0840 */ lw     $t7, 0x38($sp)
/* 0844 */ lui    $at, 0x3F80
/* 0848 */ beql   $t6, $zero, .L86C
/* 084C */ lw     $ra, 0x24($sp)
/* 0850 */ lw     $t9, GOT_func_80035000($gp)
/* 0854 */ mtc1   $at, $f18
/* 0858 */ sw     $t7, 0x10($sp)
/* 085C */ jalr   $t9
/* 0860 */ swc1   $f18, 0x14($sp)
/* 0864 */ lw     $gp, 0x20($sp)
/* 0868 */ lw     $ra, 0x24($sp)
.L86C:
/* 086C */ addiu  $sp, $sp, 0x28
/* 0870 */ jr     $ra
/* 0874 */ nop

# export 4
glabel DR_cradle_free
/* 0878 */ sw     $a0, 0x0($sp)
/* 087C */ sw     $a1, 0x4($sp)
/* 0880 */ jr     $ra
/* 0884 */ nop

# export 5
glabel DR_cradle_getModelFlags
/* 0888 */ sw     $a0, 0x0($sp)
/* 088C */ or     $v0, $zero, $zero
/* 0890 */ jr     $ra
/* 0894 */ nop

# export 6
glabel DR_cradle_getStateSize
/* 0898 */ sw     $a0, 0x0($sp)
/* 089C */ sw     $a1, 0x4($sp)
/* 08A0 */ addiu  $v0, $zero, 0xBC
/* 08A4 */ jr     $ra
/* 08A8 */ nop
/* 08AC */ nop

dll_rodata
ro_0:
    .asciz " FOUND CURVES "
    .balign 4
ro_10:
    .asciz " Speed %i "
    .balign 4
ro_1C:
    .asciz " NOT ON"
    .balign 4
ro_24:
    .asciz " Cradle Activated "
    .balign 4
ro_38:
    .word 0x3CA3D70A  # 0.02f
ro_3C:
    .word 0x3CF5C28F  # 0.03f
ro_40:
    .word 0x3C23D70A  # 0.01f
ro_44:
    .word 0x471C4000  # 40000f
ro_48:
    .word 0x3CA3D70A  # 0.02f
    .word 0x00000000

dll_data
data_0:
    .word 0x07830784
    .word 0x07850000
data_8:
    .word 0x3FC00000  # 1.5f
    .word 0x3F000000  # 0.5f
    .word 0x3E19999A  # 0.15f
data_14:
    .word 0x0003254B
    .word 0x0003254F
    .word 0x00032562
    .word 0x00032563
data_24:
    .word 0x00000001
    .word 0x00000000
    .word 0x00000000
