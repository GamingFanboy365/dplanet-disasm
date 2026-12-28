# DLL 522 (id 0x8139): SC_Lantern (objects: SC_Lantern)
# text 0x9F0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   SC_Lantern_ctor
dll_dtor   SC_Lantern_dtor
dll_export SC_Lantern_setup  # 0
dll_export SC_Lantern_control  # 1
dll_export SC_Lantern_update  # 2
dll_export SC_Lantern_print  # 3
dll_export SC_Lantern_free  # 4
dll_export SC_Lantern_getModelFlags  # 5
dll_export SC_Lantern_getStateSize  # 6
dll_header_end

dll_got
got_import func_800267A4, 0x10
got_import func_8002674C, 0x14
got_import gDLL_newday, 0x18
got_import func_800037D8, 0x1C
got_import sqrtf, 0x20
got_import func_80023914, 0x24
got_import D_80092A70, 0x28
got_import D_80092A74, 0x2C
got_import func_80002D14, 0x30
got_import func_80002E94, 0x34
got_import func_8005DD4C, 0x38
got_import func_800036A4, 0x3C
got_import func_8005DE94, 0x40
got_import func_80000450, 0x44
got_import gDLL_amsfx, 0x48
got_import func_80036F6C, 0x4C
got_import func_80035000, 0x50
got_import gDLL_partfx, 0x54
got_import gDLL_expgfx, 0x58
dll_gp_relocs
    .word SC_Lantern_setup
    .word SC_Lantern_control
    .word SC_Lantern_print
    .word SC_Lantern_free
dll_data_relocs
dll_got_end

dll_text

glabel SC_Lantern_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SC_Lantern_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SC_Lantern_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a2, 0x28($sp)
/* 0034 */ lbu    $t6, 0x1B($a1)
/* 0038 */ lw     $v0, 0xB8($a0)
/* 003C */ addiu  $t2, $zero, 0x1E1
/* 0040 */ andi   $t7, $t6, 0xFF
/* 0044 */ sb     $t6, 0xA($v0)
/* 0048 */ bnez   $t7, .L74
/* 004C */ sb     $zero, 0xB($v0)
/* 0050 */ addiu  $t8, $zero, 0x1DF
/* 0054 */ addiu  $t9, $zero, 0x1E0
/* 0058 */ addiu  $t0, $zero, 0x64
/* 005C */ addiu  $t1, $zero, 0xFA
/* 0060 */ sh     $t8, 0x0($v0)
/* 0064 */ sh     $t9, 0x2($v0)
/* 0068 */ sh     $t0, 0x6($v0)
/* 006C */ b      .L90
/* 0070 */ sh     $t1, 0x8($v0)
.L74:
/* 0074 */ addiu  $t3, $zero, 0x1E2
/* 0078 */ addiu  $t4, $zero, 0x64
/* 007C */ addiu  $t5, $zero, 0xFA
/* 0080 */ sh     $t2, 0x0($v0)
/* 0084 */ sh     $t3, 0x2($v0)
/* 0088 */ sh     $t4, 0x6($v0)
/* 008C */ sh     $t5, 0x8($v0)
.L90:
/* 0090 */ lbu    $t6, 0x23($a1)
/* 0094 */ addiu  $t9, $zero, 0x1
/* 0098 */ andi   $t7, $t6, 0x20
/* 009C */ beql   $t7, $zero, .L130
/* 00A0 */ lwc1   $f8, 0x1C($a1)
/* 00A4 */ cfc1   $t8, $31
/* 00A8 */ ctc1   $t9, $31
/* 00AC */ lwc1   $f4, 0x40($a0)
/* 00B0 */ lui    $at, 0x4F00
/* 00B4 */ cvt.w.s $f6, $f4
/* 00B8 */ cfc1   $t9, $31
/* 00BC */ nop
/* 00C0 */ andi   $t9, $t9, 0x78
/* 00C4 */ beql   $t9, $zero, .L114
/* 00C8 */ mfc1   $t9, $f6
/* 00CC */ mtc1   $at, $f6
/* 00D0 */ addiu  $t9, $zero, 0x1
/* 00D4 */ sub.s  $f6, $f4, $f6
/* 00D8 */ ctc1   $t9, $31
/* 00DC */ nop
/* 00E0 */ cvt.w.s $f6, $f6
/* 00E4 */ cfc1   $t9, $31
/* 00E8 */ nop
/* 00EC */ andi   $t9, $t9, 0x78
/* 00F0 */ bnez   $t9, .L108
/* 00F4 */ nop
/* 00F8 */ mfc1   $t9, $f6
/* 00FC */ lui    $at, 0x8000
/* 0100 */ b      .L120
/* 0104 */ or     $t9, $t9, $at
.L108:
/* 0108 */ b      .L120
/* 010C */ addiu  $t9, $zero, -0x1
/* 0110 */ mfc1   $t9, $f6
.L114:
/* 0114 */ nop
/* 0118 */ bltz   $t9, .L108
/* 011C */ nop
.L120:
/* 0120 */ ctc1   $t8, $31
/* 0124 */ sh     $t9, 0x8($v0)
/* 0128 */ nop
/* 012C */ lwc1   $f8, 0x1C($a1)
.L130:
/* 0130 */ swc1   $f8, 0x8($a0)
/* 0134 */ lbu    $t0, 0x18($a1)
/* 0138 */ addiu  $t1, $t0, -0x7F
/* 013C */ sll    $t2, $t1, 8
/* 0140 */ sh     $t2, 0x4($a0)
/* 0144 */ lbu    $t3, 0x19($a1)
/* 0148 */ addiu  $t4, $t3, -0x7F
/* 014C */ sll    $t5, $t4, 8
/* 0150 */ sh     $t5, 0x2($a0)
/* 0154 */ lbu    $t6, 0x1A($a1)
/* 0158 */ sll    $t7, $t6, 8
/* 015C */ sh     $t7, 0x0($a0)
/* 0160 */ lbu    $t8, 0x23($a1)
/* 0164 */ andi   $t9, $t8, 0x1
/* 0168 */ beql   $t9, $zero, .L180
/* 016C */ lbu    $t2, 0xB($v0)
/* 0170 */ lbu    $t0, 0xB($v0)
/* 0174 */ ori    $t1, $t0, 0x1
/* 0178 */ sb     $t1, 0xB($v0)
/* 017C */ lbu    $t2, 0xB($v0)
.L180:
/* 0180 */ andi   $t3, $t2, 0x1
/* 0184 */ beqz   $t3, .L1A8
/* 0188 */ nop
/* 018C */ lw     $t9, GOT_func_800267A4($gp)
/* 0190 */ sw     $a0, 0x20($sp)
/* 0194 */ jalr   $t9
/* 0198 */ nop
/* 019C */ lw     $gp, 0x18($sp)
/* 01A0 */ b      .L1C0
/* 01A4 */ lw     $a0, 0x20($sp)
.L1A8:
/* 01A8 */ lw     $t9, GOT_func_8002674C($gp)
/* 01AC */ sw     $a0, 0x20($sp)
/* 01B0 */ jalr   $t9
/* 01B4 */ nop
/* 01B8 */ lw     $gp, 0x18($sp)
/* 01BC */ lw     $a0, 0x20($sp)
.L1C0:
/* 01C0 */ lhu    $t4, 0xB0($a0)
/* 01C4 */ ori    $t5, $t4, 0x2000
/* 01C8 */ sh     $t5, 0xB0($a0)
/* 01CC */ lw     $ra, 0x1C($sp)
/* 01D0 */ jr     $ra
/* 01D4 */ addiu  $sp, $sp, 0x20

# export 1
glabel SC_Lantern_control
/* 01D8 */ lui    $gp, 0x0
/* 01DC */ ori    $gp, $gp, 0x0
/* 01E0 */ nop
/* 01E4 */ addiu  $sp, $sp, -0x88
/* 01E8 */ sw     $s1, 0x2C($sp)
/* 01EC */ or     $s1, $a0, $zero
/* 01F0 */ sw     $ra, 0x34($sp)
/* 01F4 */ sw     $gp, 0x30($sp)
/* 01F8 */ sw     $s0, 0x28($sp)
/* 01FC */ lw     $t6, 0x4C($s1)
/* 0200 */ lw     $s0, 0xB8($s1)
/* 0204 */ lw     $t9, GOT_gDLL_newday($gp)
/* 0208 */ sw     $t6, 0x4C($sp)
/* 020C */ lbu    $t7, 0xB($s0)
/* 0210 */ addiu  $a0, $sp, 0x80
/* 0214 */ andi   $t8, $t7, 0xFFF1
/* 0218 */ sb     $t8, 0xB($s0)
/* 021C */ lw     $t9, 0x0($t9)
/* 0220 */ lw     $t0, 0x0($t9)
/* 0224 */ lw     $t9, 0x24($t0)  # gDLL_newday[8]
/* 0228 */ jalr   $t9
/* 022C */ nop
/* 0230 */ bnez   $v0, .L24C
/* 0234 */ lw     $gp, 0x30($sp)
/* 0238 */ lw     $t1, 0x4C($sp)
/* 023C */ lbu    $t2, 0x23($t1)
/* 0240 */ andi   $t3, $t2, 0x10
/* 0244 */ beql   $t3, $zero, .L618
/* 0248 */ lbu    $a0, 0xB($s0)
.L24C:
/* 024C */ lw     $t9, GOT_func_800037D8($gp)
/* 0250 */ jalr   $t9
/* 0254 */ nop
/* 0258 */ lwc1   $f4, 0xC($s1)
/* 025C */ lwc1   $f6, 0xC($v0)
/* 0260 */ lw     $gp, 0x30($sp)
/* 0264 */ sub.s  $f8, $f4, $f6
/* 0268 */ lw     $t9, GOT_sqrtf($gp)
/* 026C */ swc1   $f8, 0x80($sp)
/* 0270 */ lwc1   $f16, 0x10($v0)
/* 0274 */ lwc1   $f10, 0x10($s1)
/* 0278 */ sub.s  $f18, $f10, $f16
/* 027C */ lwc1   $f10, 0x80($sp)
/* 0280 */ swc1   $f18, 0x7C($sp)
/* 0284 */ lwc1   $f6, 0x14($v0)
/* 0288 */ lwc1   $f4, 0x14($s1)
/* 028C */ mul.s  $f16, $f10, $f10
/* 0290 */ lwc1   $f18, 0x7C($sp)
/* 0294 */ sub.s  $f8, $f4, $f6
/* 0298 */ mul.s  $f4, $f18, $f18
/* 029C */ swc1   $f8, 0x78($sp)
/* 02A0 */ lwc1   $f8, 0x78($sp)
/* 02A4 */ mul.s  $f10, $f8, $f8
/* 02A8 */ add.s  $f6, $f16, $f4
/* 02AC */ jalr   $t9
/* 02B0 */ add.s  $f12, $f6, $f10
/* 02B4 */ cfc1   $t4, $31
/* 02B8 */ addiu  $t5, $zero, 0x1
/* 02BC */ ctc1   $t5, $31
/* 02C0 */ lw     $gp, 0x30($sp)
/* 02C4 */ lui    $at, 0x4F00
/* 02C8 */ cvt.w.s $f18, $f0
/* 02CC */ cfc1   $t5, $31
/* 02D0 */ nop
/* 02D4 */ andi   $t5, $t5, 0x78
/* 02D8 */ beql   $t5, $zero, .L328
/* 02DC */ mfc1   $t5, $f18
/* 02E0 */ mtc1   $at, $f18
/* 02E4 */ addiu  $t5, $zero, 0x1
/* 02E8 */ sub.s  $f18, $f0, $f18
/* 02EC */ ctc1   $t5, $31
/* 02F0 */ nop
/* 02F4 */ cvt.w.s $f18, $f18
/* 02F8 */ cfc1   $t5, $31
/* 02FC */ nop
/* 0300 */ andi   $t5, $t5, 0x78
/* 0304 */ bnez   $t5, .L31C
/* 0308 */ nop
/* 030C */ mfc1   $t5, $f18
/* 0310 */ lui    $at, 0x8000
/* 0314 */ b      .L334
/* 0318 */ or     $t5, $t5, $at
.L31C:
/* 031C */ b      .L334
/* 0320 */ addiu  $t5, $zero, -0x1
/* 0324 */ mfc1   $t5, $f18
.L328:
/* 0328 */ nop
/* 032C */ bltz   $t5, .L31C
/* 0330 */ nop
.L334:
/* 0334 */ sh     $t5, 0x4($s0)
/* 0338 */ lw     $t9, GOT_func_80023914($gp)
/* 033C */ ctc1   $t4, $31
/* 0340 */ jalr   $t9
/* 0344 */ nop
/* 0348 */ lwc1   $f16, 0xC($s1)
/* 034C */ lwc1   $f4, 0xC($v0)
/* 0350 */ lw     $gp, 0x30($sp)
/* 0354 */ sub.s  $f8, $f16, $f4
/* 0358 */ lw     $t9, GOT_sqrtf($gp)
/* 035C */ swc1   $f8, 0x80($sp)
/* 0360 */ lwc1   $f10, 0x14($v0)
/* 0364 */ lwc1   $f6, 0x14($s1)
/* 0368 */ lwc1   $f16, 0x80($sp)
/* 036C */ sub.s  $f18, $f6, $f10
/* 0370 */ mul.s  $f4, $f16, $f16
/* 0374 */ swc1   $f18, 0x78($sp)
/* 0378 */ lwc1   $f8, 0x78($sp)
/* 037C */ mul.s  $f6, $f8, $f8
/* 0380 */ jalr   $t9
/* 0384 */ add.s  $f12, $f4, $f6
/* 0388 */ cfc1   $t6, $31
/* 038C */ addiu  $t7, $zero, 0x1
/* 0390 */ ctc1   $t7, $31
/* 0394 */ lw     $gp, 0x30($sp)
/* 0398 */ lui    $at, 0x4F00
/* 039C */ cvt.w.s $f10, $f0
/* 03A0 */ addiu  $a3, $sp, 0x80
/* 03A4 */ cfc1   $t7, $31
/* 03A8 */ nop
/* 03AC */ andi   $t7, $t7, 0x78
/* 03B0 */ beql   $t7, $zero, .L400
/* 03B4 */ mfc1   $t7, $f10
/* 03B8 */ mtc1   $at, $f10
/* 03BC */ addiu  $t7, $zero, 0x1
/* 03C0 */ sub.s  $f10, $f0, $f10
/* 03C4 */ ctc1   $t7, $31
/* 03C8 */ nop
/* 03CC */ cvt.w.s $f10, $f10
/* 03D0 */ cfc1   $t7, $31
/* 03D4 */ nop
/* 03D8 */ andi   $t7, $t7, 0x78
/* 03DC */ bnez   $t7, .L3F4
/* 03E0 */ nop
/* 03E4 */ mfc1   $t7, $f10
/* 03E8 */ lui    $at, 0x8000
/* 03EC */ b      .L40C
/* 03F0 */ or     $t7, $t7, $at
.L3F4:
/* 03F4 */ b      .L40C
/* 03F8 */ addiu  $t7, $zero, -0x1
/* 03FC */ mfc1   $t7, $f10
.L400:
/* 0400 */ nop
/* 0404 */ bltz   $t7, .L3F4
/* 0408 */ nop
.L40C:
/* 040C */ andi   $t8, $t7, 0xFFFF
/* 0410 */ mtc1   $t8, $f18
/* 0414 */ ctc1   $t6, $31
/* 0418 */ lui    $at, 0x4F80
/* 041C */ bgez   $t8, .L430
/* 0420 */ cvt.s.w $f16, $f18
/* 0424 */ mtc1   $at, $f8
/* 0428 */ nop
/* 042C */ add.s  $f16, $f16, $f8
.L430:
/* 0430 */ lhu    $t0, 0x6($s0)
/* 0434 */ lui    $at, 0x4F80
/* 0438 */ addiu  $t6, $sp, 0x7C
/* 043C */ mtc1   $t0, $f4
/* 0440 */ bgez   $t0, .L454
/* 0444 */ cvt.s.w $f6, $f4
/* 0448 */ mtc1   $at, $f10
/* 044C */ nop
/* 0450 */ add.s  $f6, $f6, $f10
.L454:
/* 0454 */ c.lt.s $f16, $f6
/* 0458 */ nop
/* 045C */ bc1fl  .L474
/* 0460 */ lhu    $t2, 0x4($s0)
/* 0464 */ lbu    $t9, 0xB($s0)
/* 0468 */ ori    $t1, $t9, 0xA
/* 046C */ sb     $t1, 0xB($s0)
/* 0470 */ lhu    $t2, 0x4($s0)
.L474:
/* 0474 */ lhu    $t3, 0x8($s0)
/* 0478 */ slt    $at, $t2, $t3
/* 047C */ beql   $at, $zero, .L618
/* 0480 */ lbu    $a0, 0xB($s0)
/* 0484 */ lbu    $t4, 0xB($s0)
/* 0488 */ lw     $at, GOT_D_80092A70($gp)
/* 048C */ addiu  $t7, $sp, 0x78
/* 0490 */ ori    $t5, $t4, 0x8
/* 0494 */ sb     $t5, 0xB($s0)
/* 0498 */ lwc1   $f8, 0x0($at)
/* 049C */ lw     $at, GOT_D_80092A74($gp)
/* 04A0 */ lwc1   $f4, 0x14($s1)
/* 04A4 */ lwc1   $f18, 0xC($s1)
/* 04A8 */ lwc1   $f10, 0x0($at)
/* 04AC */ lwc1   $f14, 0x10($s1)
/* 04B0 */ sub.s  $f12, $f18, $f8
/* 04B4 */ lw     $t9, GOT_func_80002D14($gp)
/* 04B8 */ sw     $t7, 0x14($sp)
/* 04BC */ sub.s  $f0, $f4, $f10
/* 04C0 */ swc1   $f12, 0x74($sp)
/* 04C4 */ sw     $t6, 0x10($sp)
/* 04C8 */ swc1   $f14, 0x70($sp)
/* 04CC */ mfc1   $a2, $f0
/* 04D0 */ jalr   $t9
/* 04D4 */ swc1   $f0, 0x6C($sp)
/* 04D8 */ lw     $gp, 0x30($sp)
/* 04DC */ addiu  $t8, $sp, 0x60
/* 04E0 */ sw     $t8, 0x10($sp)
/* 04E4 */ lw     $t9, GOT_func_80002E94($gp)
/* 04E8 */ lwc1   $f12, 0x80($sp)
/* 04EC */ lwc1   $f14, 0x7C($sp)
/* 04F0 */ lw     $a2, 0x78($sp)
/* 04F4 */ addiu  $a3, $sp, 0x64
/* 04F8 */ jalr   $t9
/* 04FC */ sw     $zero, 0x14($sp)
/* 0500 */ lw     $gp, 0x30($sp)
/* 0504 */ lw     $a0, 0x64($sp)
/* 0508 */ lw     $a1, 0x60($sp)
/* 050C */ lw     $t9, GOT_func_8005DD4C($gp)
/* 0510 */ or     $a2, $s1, $zero
/* 0514 */ jalr   $t9
/* 0518 */ nop
/* 051C */ sw     $v0, 0x58($sp)
/* 0520 */ lw     $gp, 0x30($sp)
/* 0524 */ lw     $a2, 0x14($s1)
/* 0528 */ lwc1   $f14, 0x10($s1)
/* 052C */ lwc1   $f12, 0xC($s1)
/* 0530 */ addiu  $t9, $sp, 0x78
/* 0534 */ sw     $t9, 0x14($sp)
/* 0538 */ lw     $t9, GOT_func_800036A4($gp)
/* 053C */ addiu  $t0, $sp, 0x7C
/* 0540 */ sw     $t0, 0x10($sp)
/* 0544 */ jalr   $t9
/* 0548 */ addiu  $a3, $sp, 0x80
/* 054C */ lui    $at, 0x41A0
/* 0550 */ mtc1   $at, $f0
/* 0554 */ lwc1   $f16, 0x80($sp)
/* 0558 */ lwc1   $f18, 0x7C($sp)
/* 055C */ lwc1   $f4, 0x78($sp)
/* 0560 */ mul.s  $f6, $f16, $f0
/* 0564 */ lwc1   $f2, 0x6C($sp)
/* 0568 */ lw     $gp, 0x30($sp)
/* 056C */ mul.s  $f8, $f18, $f0
/* 0570 */ lwc1   $f12, 0x74($sp)
/* 0574 */ lw     $t9, GOT_func_80002D14($gp)
/* 0578 */ mul.s  $f10, $f4, $f0
/* 057C */ lwc1   $f14, 0x70($sp)
/* 0580 */ addiu  $t1, $sp, 0x7C
/* 0584 */ addiu  $t2, $sp, 0x78
/* 0588 */ sw     $t2, 0x14($sp)
/* 058C */ sw     $t1, 0x10($sp)
/* 0590 */ addiu  $a3, $sp, 0x80
/* 0594 */ add.s  $f2, $f2, $f10
/* 0598 */ add.s  $f12, $f12, $f6
/* 059C */ mfc1   $a2, $f2
/* 05A0 */ jalr   $t9
/* 05A4 */ add.s  $f14, $f14, $f8
/* 05A8 */ lw     $gp, 0x30($sp)
/* 05AC */ addiu  $t3, $sp, 0x5C
/* 05B0 */ sw     $t3, 0x14($sp)
/* 05B4 */ lw     $t9, GOT_func_80002E94($gp)
/* 05B8 */ lwc1   $f12, 0x80($sp)
/* 05BC */ lwc1   $f14, 0x7C($sp)
/* 05C0 */ lw     $a2, 0x78($sp)
/* 05C4 */ or     $a3, $zero, $zero
/* 05C8 */ jalr   $t9
/* 05CC */ sw     $zero, 0x10($sp)
/* 05D0 */ lw     $gp, 0x30($sp)
/* 05D4 */ lw     $a0, 0x64($sp)
/* 05D8 */ lw     $a1, 0x60($sp)
/* 05DC */ lw     $t9, GOT_func_8005DE94($gp)
/* 05E0 */ jalr   $t9
/* 05E4 */ nop
/* 05E8 */ beqz   $v0, .L614
/* 05EC */ lw     $gp, 0x30($sp)
/* 05F0 */ lw     $v0, 0x5C($sp)
/* 05F4 */ lw     $t4, 0x58($sp)
/* 05F8 */ blez   $v0, .L614
/* 05FC */ slt    $at, $v0, $t4
/* 0600 */ beql   $at, $zero, .L618
/* 0604 */ lbu    $a0, 0xB($s0)
/* 0608 */ lbu    $t5, 0xB($s0)
/* 060C */ ori    $t6, $t5, 0x4
/* 0610 */ sb     $t6, 0xB($s0)
.L614:
/* 0614 */ lbu    $a0, 0xB($s0)
.L618:
/* 0618 */ lbu    $v0, 0xC($s0)
/* 061C */ or     $v1, $a0, $zero
/* 0620 */ beq    $v0, $a0, .L738
/* 0624 */ andi   $a1, $v1, 0x2
/* 0628 */ beqz   $a1, .L664
/* 062C */ andi   $t7, $v0, 0x2
/* 0630 */ bnez   $t7, .L664
/* 0634 */ or     $a3, $zero, $zero
/* 0638 */ lw     $t9, GOT_func_80000450($gp)
/* 063C */ lhu    $a2, 0x0($s0)
/* 0640 */ sw     $zero, 0x14($sp)
/* 0644 */ sw     $zero, 0x10($sp)
/* 0648 */ or     $a0, $s1, $zero
/* 064C */ jalr   $t9
/* 0650 */ or     $a1, $s1, $zero
/* 0654 */ lbu    $a0, 0xB($s0)
/* 0658 */ lw     $gp, 0x30($sp)
/* 065C */ b      .L69C
/* 0660 */ or     $v1, $a0, $zero
.L664:
/* 0664 */ bnez   $a1, .L69C
/* 0668 */ andi   $t8, $v0, 0x2
/* 066C */ beqz   $t8, .L69C
/* 0670 */ or     $a1, $s1, $zero
/* 0674 */ lw     $t9, GOT_func_80000450($gp)
/* 0678 */ lhu    $a2, 0x2($s0)
/* 067C */ sw     $zero, 0x14($sp)
/* 0680 */ sw     $zero, 0x10($sp)
/* 0684 */ or     $a0, $s1, $zero
/* 0688 */ jalr   $t9
/* 068C */ or     $a3, $zero, $zero
/* 0690 */ lbu    $a0, 0xB($s0)
/* 0694 */ lw     $gp, 0x30($sp)
/* 0698 */ or     $v1, $a0, $zero
.L69C:
/* 069C */ andi   $v0, $v1, 0x8
/* 06A0 */ beqz   $v0, .L6FC
/* 06A4 */ nop
/* 06A8 */ lbu    $t0, 0xC($s0)
/* 06AC */ andi   $t9, $t0, 0x8
/* 06B0 */ bnez   $t9, .L6FC
/* 06B4 */ nop
/* 06B8 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 06BC */ sw     $zero, 0x10($sp)
/* 06C0 */ sw     $zero, 0x14($sp)
/* 06C4 */ lw     $t1, 0x0($t1)
/* 06C8 */ sw     $zero, 0x18($sp)
/* 06CC */ or     $a0, $s1, $zero
/* 06D0 */ lw     $t2, 0x0($t1)
/* 06D4 */ addiu  $a1, $zero, 0x612
/* 06D8 */ addiu  $a2, $zero, 0x7F
/* 06DC */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 06E0 */ or     $a3, $zero, $zero
/* 06E4 */ jalr   $t9
/* 06E8 */ nop
/* 06EC */ lw     $gp, 0x30($sp)
/* 06F0 */ sw     $v0, 0x10($s0)
/* 06F4 */ b      .L738
/* 06F8 */ lbu    $a0, 0xB($s0)
.L6FC:
/* 06FC */ bnel   $v0, $zero, .L73C
/* 0700 */ sb     $a0, 0xC($s0)
/* 0704 */ lbu    $t3, 0xC($s0)
/* 0708 */ andi   $t4, $t3, 0x8
/* 070C */ beql   $t4, $zero, .L73C
/* 0710 */ sb     $a0, 0xC($s0)
/* 0714 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 0718 */ lw     $a0, 0x10($s0)
/* 071C */ lw     $t5, 0x0($t5)
/* 0720 */ lw     $t6, 0x0($t5)
/* 0724 */ lw     $t9, 0x1C($t6)  # gDLL_amsfx[6]
/* 0728 */ jalr   $t9
/* 072C */ nop
/* 0730 */ lw     $gp, 0x30($sp)
/* 0734 */ lbu    $a0, 0xB($s0)
.L738:
/* 0738 */ sb     $a0, 0xC($s0)
.L73C:
/* 073C */ lw     $ra, 0x34($sp)
/* 0740 */ lw     $s0, 0x28($sp)
/* 0744 */ lw     $s1, 0x2C($sp)
/* 0748 */ jr     $ra
/* 074C */ addiu  $sp, $sp, 0x88

# export 2
glabel SC_Lantern_update
/* 0750 */ sw     $a0, 0x0($sp)
/* 0754 */ jr     $ra
/* 0758 */ nop

# export 3
glabel SC_Lantern_print
/* 075C */ lui    $gp, 0x0
/* 0760 */ ori    $gp, $gp, 0x0
/* 0764 */ nop
/* 0768 */ addiu  $sp, $sp, -0x38
/* 076C */ sw     $ra, 0x24($sp)
/* 0770 */ sw     $gp, 0x20($sp)
/* 0774 */ sw     $a0, 0x38($sp)
/* 0778 */ sw     $a1, 0x3C($sp)
/* 077C */ sw     $a2, 0x40($sp)
/* 0780 */ sw     $a3, 0x44($sp)
/* 0784 */ lw     $t6, 0x38($sp)
/* 0788 */ lb     $t7, 0x4F($sp)
/* 078C */ lw     $v0, 0xB8($t6)
/* 0790 */ beqz   $t7, .L92C
/* 0794 */ lw     $v1, 0x4C($t6)
/* 0798 */ lw     $t9, GOT_func_80036F6C($gp)
/* 079C */ lbu    $a0, 0x20($v1)
/* 07A0 */ lbu    $a1, 0x21($v1)
/* 07A4 */ lbu    $a2, 0x22($v1)
/* 07A8 */ jalr   $t9
/* 07AC */ sw     $v0, 0x34($sp)
/* 07B0 */ lw     $gp, 0x20($sp)
/* 07B4 */ lui    $at, 0x3F80
/* 07B8 */ mtc1   $at, $f4
/* 07BC */ lw     $t9, GOT_func_80035000($gp)
/* 07C0 */ lw     $t8, 0x48($sp)
/* 07C4 */ lw     $a0, 0x38($sp)
/* 07C8 */ lw     $a1, 0x3C($sp)
/* 07CC */ lw     $a2, 0x40($sp)
/* 07D0 */ lw     $a3, 0x44($sp)
/* 07D4 */ swc1   $f4, 0x14($sp)
/* 07D8 */ jalr   $t9
/* 07DC */ sw     $t8, 0x10($sp)
/* 07E0 */ lw     $v0, 0x34($sp)
/* 07E4 */ lw     $gp, 0x20($sp)
/* 07E8 */ lbu    $t9, 0xB($v0)
/* 07EC */ andi   $t0, $t9, 0x4
/* 07F0 */ beql   $t0, $zero, .L930
/* 07F4 */ lw     $ra, 0x24($sp)
/* 07F8 */ lhu    $t1, 0x4($v0)
/* 07FC */ lui    $at, 0x4F80
/* 0800 */ addiu  $t6, $zero, 0xFF
/* 0804 */ mtc1   $t1, $f6
/* 0808 */ bgez   $t1, .L81C
/* 080C */ cvt.s.w $f8, $f6
/* 0810 */ mtc1   $at, $f10
/* 0814 */ nop
/* 0818 */ add.s  $f8, $f8, $f10
.L81C:
/* 081C */ lhu    $t2, 0x8($v0)
/* 0820 */ lui    $at, 0x4F80
/* 0824 */ mtc1   $t2, $f16
/* 0828 */ bgez   $t2, .L83C
/* 082C */ cvt.s.w $f18, $f16
/* 0830 */ mtc1   $at, $f4
/* 0834 */ nop
/* 0838 */ add.s  $f18, $f18, $f4
.L83C:
/* 083C */ div.s  $f6, $f8, $f18
/* 0840 */ lui    $at, 0x3F80
/* 0844 */ mtc1   $at, $f10
/* 0848 */ lui    $at, 0x4400
/* 084C */ mtc1   $at, $f4
/* 0850 */ addiu  $t4, $zero, 0x1
/* 0854 */ lui    $at, 0x4F00
/* 0858 */ sub.s  $f16, $f10, $f6
/* 085C */ mul.s  $f8, $f16, $f4
/* 0860 */ cfc1   $t3, $31
/* 0864 */ ctc1   $t4, $31
/* 0868 */ nop
/* 086C */ cvt.w.s $f18, $f8
/* 0870 */ cfc1   $t4, $31
/* 0874 */ nop
/* 0878 */ andi   $t4, $t4, 0x78
/* 087C */ beql   $t4, $zero, .L8CC
/* 0880 */ mfc1   $t4, $f18
/* 0884 */ mtc1   $at, $f18
/* 0888 */ addiu  $t4, $zero, 0x1
/* 088C */ sub.s  $f18, $f8, $f18
/* 0890 */ ctc1   $t4, $31
/* 0894 */ nop
/* 0898 */ cvt.w.s $f18, $f18
/* 089C */ cfc1   $t4, $31
/* 08A0 */ nop
/* 08A4 */ andi   $t4, $t4, 0x78
/* 08A8 */ bnez   $t4, .L8C0
/* 08AC */ nop
/* 08B0 */ mfc1   $t4, $f18
/* 08B4 */ lui    $at, 0x8000
/* 08B8 */ b      .L8D8
/* 08BC */ or     $t4, $t4, $at
.L8C0:
/* 08C0 */ b      .L8D8
/* 08C4 */ addiu  $t4, $zero, -0x1
/* 08C8 */ mfc1   $t4, $f18
.L8CC:
/* 08CC */ nop
/* 08D0 */ bltz   $t4, .L8C0
/* 08D4 */ nop
.L8D8:
/* 08D8 */ andi   $t5, $t4, 0xFFFF
/* 08DC */ ctc1   $t3, $31
/* 08E0 */ slti   $at, $t5, 0x100
/* 08E4 */ bnez   $at, .L8F0
/* 08E8 */ sh     $t4, 0x2E($sp)
/* 08EC */ sh     $t6, 0x2E($sp)
.L8F0:
/* 08F0 */ lw     $t9, GOT_gDLL_partfx($gp)
/* 08F4 */ addiu  $t7, $zero, -0x1
/* 08F8 */ addiu  $t8, $sp, 0x2E
/* 08FC */ lw     $t9, 0x0($t9)
/* 0900 */ sw     $t8, 0x14($sp)
/* 0904 */ sw     $t7, 0x10($sp)
/* 0908 */ lw     $t0, 0x0($t9)
/* 090C */ lw     $a0, 0x38($sp)
/* 0910 */ addiu  $a1, $zero, 0x422
/* 0914 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 0918 */ or     $a2, $zero, $zero
/* 091C */ addiu  $a3, $zero, 0x12
/* 0920 */ jalr   $t9
/* 0924 */ nop
/* 0928 */ lw     $gp, 0x20($sp)
.L92C:
/* 092C */ lw     $ra, 0x24($sp)
.L930:
/* 0930 */ addiu  $sp, $sp, 0x38
/* 0934 */ jr     $ra
/* 0938 */ nop

# export 4
glabel SC_Lantern_free
/* 093C */ lui    $gp, 0x0
/* 0940 */ ori    $gp, $gp, 0x0
/* 0944 */ nop
/* 0948 */ addiu  $sp, $sp, -0x28
/* 094C */ sw     $ra, 0x24($sp)
/* 0950 */ sw     $gp, 0x20($sp)
/* 0954 */ sw     $a1, 0x2C($sp)
/* 0958 */ lw     $v0, 0xB8($a0)
/* 095C */ or     $a1, $a0, $zero
/* 0960 */ or     $a3, $zero, $zero
/* 0964 */ lbu    $t6, 0xB($v0)
/* 0968 */ andi   $t7, $t6, 0x2
/* 096C */ beqz   $t7, .L994
/* 0970 */ nop
/* 0974 */ lw     $t9, GOT_func_80000450($gp)
/* 0978 */ lhu    $a2, 0x2($v0)
/* 097C */ sw     $a0, 0x28($sp)
/* 0980 */ sw     $zero, 0x14($sp)
/* 0984 */ jalr   $t9
/* 0988 */ sw     $zero, 0x10($sp)
/* 098C */ lw     $gp, 0x20($sp)
/* 0990 */ lw     $a0, 0x28($sp)
.L994:
/* 0994 */ lw     $t8, GOT_gDLL_expgfx($gp)
/* 0998 */ lw     $t8, 0x0($t8)
/* 099C */ lw     $t9, 0x0($t8)
/* 09A0 */ lw     $t9, 0x18($t9)  # gDLL_expgfx[5]
/* 09A4 */ jalr   $t9
/* 09A8 */ nop
/* 09AC */ lw     $gp, 0x20($sp)
/* 09B0 */ lw     $ra, 0x24($sp)
/* 09B4 */ addiu  $sp, $sp, 0x28
/* 09B8 */ jr     $ra
/* 09BC */ nop

# export 5
glabel SC_Lantern_getModelFlags
/* 09C0 */ sw     $a0, 0x0($sp)
/* 09C4 */ or     $v0, $zero, $zero
/* 09C8 */ jr     $ra
/* 09CC */ nop

# export 6
glabel SC_Lantern_getStateSize
/* 09D0 */ sw     $a0, 0x0($sp)
/* 09D4 */ sw     $a1, 0x4($sp)
/* 09D8 */ addiu  $v0, $zero, 0x14
/* 09DC */ jr     $ra
/* 09E0 */ nop
/* 09E4 */ nop
/* 09E8 */ nop
/* 09EC */ nop
