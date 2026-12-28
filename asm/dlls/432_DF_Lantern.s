# DLL 432 (id 0x80DF): DF_Lantern (objects: DF_Lantern)
# text 0x970, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DF_Lantern_ctor
dll_dtor   DF_Lantern_dtor
dll_export DF_Lantern_setup  # 0
dll_export DF_Lantern_control  # 1
dll_export DF_Lantern_update  # 2
dll_export DF_Lantern_print  # 3
dll_export DF_Lantern_free  # 4
dll_export DF_Lantern_getModelFlags  # 5
dll_export DF_Lantern_getStateSize  # 6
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
got_import gDLL_partfx, 0x4C
got_import gDLL_expgfx, 0x50
dll_gp_relocs
    .word DF_Lantern_setup
    .word DF_Lantern_control
    .word DF_Lantern_print
    .word DF_Lantern_free
dll_data_relocs
dll_got_end

dll_text

glabel DF_Lantern_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DF_Lantern_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DF_Lantern_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a2, 0x28($sp)
/* 0034 */ lbu    $t6, 0x1B($a1)
/* 0038 */ lw     $v0, 0xB8($a0)
/* 003C */ addiu  $t2, $zero, 0x1EC
/* 0040 */ andi   $t7, $t6, 0xFF
/* 0044 */ sb     $t6, 0xA($v0)
/* 0048 */ bnez   $t7, .L74
/* 004C */ sb     $zero, 0xB($v0)
/* 0050 */ addiu  $t8, $zero, 0x1EA
/* 0054 */ addiu  $t9, $zero, 0x1EB
/* 0058 */ addiu  $t0, $zero, 0x64
/* 005C */ addiu  $t1, $zero, 0xFA
/* 0060 */ sh     $t8, 0x0($v0)
/* 0064 */ sh     $t9, 0x2($v0)
/* 0068 */ sh     $t0, 0x6($v0)
/* 006C */ b      .L90
/* 0070 */ sh     $t1, 0x8($v0)
.L74:
/* 0074 */ addiu  $t3, $zero, 0x1ED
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
/* 0184 */ beqz   $t3, .L1A0
/* 0188 */ nop
/* 018C */ lw     $t9, GOT_func_800267A4($gp)
/* 0190 */ jalr   $t9
/* 0194 */ nop
/* 0198 */ b      .L1B0
/* 019C */ lw     $gp, 0x18($sp)
.L1A0:
/* 01A0 */ lw     $t9, GOT_func_8002674C($gp)
/* 01A4 */ jalr   $t9
/* 01A8 */ nop
/* 01AC */ lw     $gp, 0x18($sp)
.L1B0:
/* 01B0 */ lw     $ra, 0x1C($sp)
/* 01B4 */ addiu  $sp, $sp, 0x20
/* 01B8 */ jr     $ra
/* 01BC */ nop

# export 1
glabel DF_Lantern_control
/* 01C0 */ lui    $gp, 0x0
/* 01C4 */ ori    $gp, $gp, 0x0
/* 01C8 */ nop
/* 01CC */ addiu  $sp, $sp, -0x88
/* 01D0 */ sw     $s1, 0x2C($sp)
/* 01D4 */ or     $s1, $a0, $zero
/* 01D8 */ sw     $ra, 0x34($sp)
/* 01DC */ sw     $gp, 0x30($sp)
/* 01E0 */ sw     $s0, 0x28($sp)
/* 01E4 */ lw     $t6, 0x4C($s1)
/* 01E8 */ lw     $s0, 0xB8($s1)
/* 01EC */ lw     $t9, GOT_gDLL_newday($gp)
/* 01F0 */ sw     $t6, 0x4C($sp)
/* 01F4 */ lbu    $t7, 0xB($s0)
/* 01F8 */ addiu  $a0, $sp, 0x80
/* 01FC */ andi   $t8, $t7, 0xFFF1
/* 0200 */ sb     $t8, 0xB($s0)
/* 0204 */ lw     $t9, 0x0($t9)
/* 0208 */ lw     $t0, 0x0($t9)
/* 020C */ lw     $t9, 0x24($t0)  # gDLL_newday[8]
/* 0210 */ jalr   $t9
/* 0214 */ nop
/* 0218 */ bnez   $v0, .L234
/* 021C */ lw     $gp, 0x30($sp)
/* 0220 */ lw     $t1, 0x4C($sp)
/* 0224 */ lbu    $t2, 0x23($t1)
/* 0228 */ andi   $t3, $t2, 0x10
/* 022C */ beql   $t3, $zero, .L600
/* 0230 */ lbu    $a0, 0xB($s0)
.L234:
/* 0234 */ lw     $t9, GOT_func_800037D8($gp)
/* 0238 */ jalr   $t9
/* 023C */ nop
/* 0240 */ lwc1   $f4, 0xC($s1)
/* 0244 */ lwc1   $f6, 0xC($v0)
/* 0248 */ lw     $gp, 0x30($sp)
/* 024C */ sub.s  $f8, $f4, $f6
/* 0250 */ lw     $t9, GOT_sqrtf($gp)
/* 0254 */ swc1   $f8, 0x80($sp)
/* 0258 */ lwc1   $f16, 0x10($v0)
/* 025C */ lwc1   $f10, 0x10($s1)
/* 0260 */ sub.s  $f18, $f10, $f16
/* 0264 */ lwc1   $f10, 0x80($sp)
/* 0268 */ swc1   $f18, 0x7C($sp)
/* 026C */ lwc1   $f6, 0x14($v0)
/* 0270 */ lwc1   $f4, 0x14($s1)
/* 0274 */ mul.s  $f16, $f10, $f10
/* 0278 */ lwc1   $f18, 0x7C($sp)
/* 027C */ sub.s  $f8, $f4, $f6
/* 0280 */ mul.s  $f4, $f18, $f18
/* 0284 */ swc1   $f8, 0x78($sp)
/* 0288 */ lwc1   $f8, 0x78($sp)
/* 028C */ mul.s  $f10, $f8, $f8
/* 0290 */ add.s  $f6, $f16, $f4
/* 0294 */ jalr   $t9
/* 0298 */ add.s  $f12, $f6, $f10
/* 029C */ cfc1   $t4, $31
/* 02A0 */ addiu  $t5, $zero, 0x1
/* 02A4 */ ctc1   $t5, $31
/* 02A8 */ lw     $gp, 0x30($sp)
/* 02AC */ lui    $at, 0x4F00
/* 02B0 */ cvt.w.s $f18, $f0
/* 02B4 */ cfc1   $t5, $31
/* 02B8 */ nop
/* 02BC */ andi   $t5, $t5, 0x78
/* 02C0 */ beql   $t5, $zero, .L310
/* 02C4 */ mfc1   $t5, $f18
/* 02C8 */ mtc1   $at, $f18
/* 02CC */ addiu  $t5, $zero, 0x1
/* 02D0 */ sub.s  $f18, $f0, $f18
/* 02D4 */ ctc1   $t5, $31
/* 02D8 */ nop
/* 02DC */ cvt.w.s $f18, $f18
/* 02E0 */ cfc1   $t5, $31
/* 02E4 */ nop
/* 02E8 */ andi   $t5, $t5, 0x78
/* 02EC */ bnez   $t5, .L304
/* 02F0 */ nop
/* 02F4 */ mfc1   $t5, $f18
/* 02F8 */ lui    $at, 0x8000
/* 02FC */ b      .L31C
/* 0300 */ or     $t5, $t5, $at
.L304:
/* 0304 */ b      .L31C
/* 0308 */ addiu  $t5, $zero, -0x1
/* 030C */ mfc1   $t5, $f18
.L310:
/* 0310 */ nop
/* 0314 */ bltz   $t5, .L304
/* 0318 */ nop
.L31C:
/* 031C */ sh     $t5, 0x4($s0)
/* 0320 */ lw     $t9, GOT_func_80023914($gp)
/* 0324 */ ctc1   $t4, $31
/* 0328 */ jalr   $t9
/* 032C */ nop
/* 0330 */ lwc1   $f16, 0xC($s1)
/* 0334 */ lwc1   $f4, 0xC($v0)
/* 0338 */ lw     $gp, 0x30($sp)
/* 033C */ sub.s  $f8, $f16, $f4
/* 0340 */ lw     $t9, GOT_sqrtf($gp)
/* 0344 */ swc1   $f8, 0x80($sp)
/* 0348 */ lwc1   $f10, 0x14($v0)
/* 034C */ lwc1   $f6, 0x14($s1)
/* 0350 */ lwc1   $f16, 0x80($sp)
/* 0354 */ sub.s  $f18, $f6, $f10
/* 0358 */ mul.s  $f4, $f16, $f16
/* 035C */ swc1   $f18, 0x78($sp)
/* 0360 */ lwc1   $f8, 0x78($sp)
/* 0364 */ mul.s  $f6, $f8, $f8
/* 0368 */ jalr   $t9
/* 036C */ add.s  $f12, $f4, $f6
/* 0370 */ cfc1   $t6, $31
/* 0374 */ addiu  $t7, $zero, 0x1
/* 0378 */ ctc1   $t7, $31
/* 037C */ lw     $gp, 0x30($sp)
/* 0380 */ lui    $at, 0x4F00
/* 0384 */ cvt.w.s $f10, $f0
/* 0388 */ addiu  $a3, $sp, 0x80
/* 038C */ cfc1   $t7, $31
/* 0390 */ nop
/* 0394 */ andi   $t7, $t7, 0x78
/* 0398 */ beql   $t7, $zero, .L3E8
/* 039C */ mfc1   $t7, $f10
/* 03A0 */ mtc1   $at, $f10
/* 03A4 */ addiu  $t7, $zero, 0x1
/* 03A8 */ sub.s  $f10, $f0, $f10
/* 03AC */ ctc1   $t7, $31
/* 03B0 */ nop
/* 03B4 */ cvt.w.s $f10, $f10
/* 03B8 */ cfc1   $t7, $31
/* 03BC */ nop
/* 03C0 */ andi   $t7, $t7, 0x78
/* 03C4 */ bnez   $t7, .L3DC
/* 03C8 */ nop
/* 03CC */ mfc1   $t7, $f10
/* 03D0 */ lui    $at, 0x8000
/* 03D4 */ b      .L3F4
/* 03D8 */ or     $t7, $t7, $at
.L3DC:
/* 03DC */ b      .L3F4
/* 03E0 */ addiu  $t7, $zero, -0x1
/* 03E4 */ mfc1   $t7, $f10
.L3E8:
/* 03E8 */ nop
/* 03EC */ bltz   $t7, .L3DC
/* 03F0 */ nop
.L3F4:
/* 03F4 */ andi   $t8, $t7, 0xFFFF
/* 03F8 */ mtc1   $t8, $f18
/* 03FC */ ctc1   $t6, $31
/* 0400 */ lui    $at, 0x4F80
/* 0404 */ bgez   $t8, .L418
/* 0408 */ cvt.s.w $f16, $f18
/* 040C */ mtc1   $at, $f8
/* 0410 */ nop
/* 0414 */ add.s  $f16, $f16, $f8
.L418:
/* 0418 */ lhu    $t0, 0x6($s0)
/* 041C */ lui    $at, 0x4F80
/* 0420 */ addiu  $t6, $sp, 0x7C
/* 0424 */ mtc1   $t0, $f4
/* 0428 */ bgez   $t0, .L43C
/* 042C */ cvt.s.w $f6, $f4
/* 0430 */ mtc1   $at, $f10
/* 0434 */ nop
/* 0438 */ add.s  $f6, $f6, $f10
.L43C:
/* 043C */ c.lt.s $f16, $f6
/* 0440 */ nop
/* 0444 */ bc1fl  .L45C
/* 0448 */ lhu    $t2, 0x4($s0)
/* 044C */ lbu    $t9, 0xB($s0)
/* 0450 */ ori    $t1, $t9, 0xA
/* 0454 */ sb     $t1, 0xB($s0)
/* 0458 */ lhu    $t2, 0x4($s0)
.L45C:
/* 045C */ lhu    $t3, 0x8($s0)
/* 0460 */ slt    $at, $t2, $t3
/* 0464 */ beql   $at, $zero, .L600
/* 0468 */ lbu    $a0, 0xB($s0)
/* 046C */ lbu    $t4, 0xB($s0)
/* 0470 */ lw     $at, GOT_D_80092A70($gp)
/* 0474 */ addiu  $t7, $sp, 0x78
/* 0478 */ ori    $t5, $t4, 0x8
/* 047C */ sb     $t5, 0xB($s0)
/* 0480 */ lwc1   $f8, 0x0($at)
/* 0484 */ lw     $at, GOT_D_80092A74($gp)
/* 0488 */ lwc1   $f4, 0x14($s1)
/* 048C */ lwc1   $f18, 0xC($s1)
/* 0490 */ lwc1   $f10, 0x0($at)
/* 0494 */ lwc1   $f14, 0x10($s1)
/* 0498 */ sub.s  $f12, $f18, $f8
/* 049C */ lw     $t9, GOT_func_80002D14($gp)
/* 04A0 */ sw     $t7, 0x14($sp)
/* 04A4 */ sub.s  $f0, $f4, $f10
/* 04A8 */ swc1   $f12, 0x74($sp)
/* 04AC */ sw     $t6, 0x10($sp)
/* 04B0 */ swc1   $f14, 0x70($sp)
/* 04B4 */ mfc1   $a2, $f0
/* 04B8 */ jalr   $t9
/* 04BC */ swc1   $f0, 0x6C($sp)
/* 04C0 */ lw     $gp, 0x30($sp)
/* 04C4 */ addiu  $t8, $sp, 0x60
/* 04C8 */ sw     $t8, 0x10($sp)
/* 04CC */ lw     $t9, GOT_func_80002E94($gp)
/* 04D0 */ lwc1   $f12, 0x80($sp)
/* 04D4 */ lwc1   $f14, 0x7C($sp)
/* 04D8 */ lw     $a2, 0x78($sp)
/* 04DC */ addiu  $a3, $sp, 0x64
/* 04E0 */ jalr   $t9
/* 04E4 */ sw     $zero, 0x14($sp)
/* 04E8 */ lw     $gp, 0x30($sp)
/* 04EC */ lw     $a0, 0x64($sp)
/* 04F0 */ lw     $a1, 0x60($sp)
/* 04F4 */ lw     $t9, GOT_func_8005DD4C($gp)
/* 04F8 */ or     $a2, $s1, $zero
/* 04FC */ jalr   $t9
/* 0500 */ nop
/* 0504 */ sw     $v0, 0x58($sp)
/* 0508 */ lw     $gp, 0x30($sp)
/* 050C */ lw     $a2, 0x14($s1)
/* 0510 */ lwc1   $f14, 0x10($s1)
/* 0514 */ lwc1   $f12, 0xC($s1)
/* 0518 */ addiu  $t9, $sp, 0x78
/* 051C */ sw     $t9, 0x14($sp)
/* 0520 */ lw     $t9, GOT_func_800036A4($gp)
/* 0524 */ addiu  $t0, $sp, 0x7C
/* 0528 */ sw     $t0, 0x10($sp)
/* 052C */ jalr   $t9
/* 0530 */ addiu  $a3, $sp, 0x80
/* 0534 */ lui    $at, 0x41A0
/* 0538 */ mtc1   $at, $f0
/* 053C */ lwc1   $f16, 0x80($sp)
/* 0540 */ lwc1   $f18, 0x7C($sp)
/* 0544 */ lwc1   $f4, 0x78($sp)
/* 0548 */ mul.s  $f6, $f16, $f0
/* 054C */ lwc1   $f2, 0x6C($sp)
/* 0550 */ lw     $gp, 0x30($sp)
/* 0554 */ mul.s  $f8, $f18, $f0
/* 0558 */ lwc1   $f12, 0x74($sp)
/* 055C */ lw     $t9, GOT_func_80002D14($gp)
/* 0560 */ mul.s  $f10, $f4, $f0
/* 0564 */ lwc1   $f14, 0x70($sp)
/* 0568 */ addiu  $t1, $sp, 0x7C
/* 056C */ addiu  $t2, $sp, 0x78
/* 0570 */ sw     $t2, 0x14($sp)
/* 0574 */ sw     $t1, 0x10($sp)
/* 0578 */ addiu  $a3, $sp, 0x80
/* 057C */ add.s  $f2, $f2, $f10
/* 0580 */ add.s  $f12, $f12, $f6
/* 0584 */ mfc1   $a2, $f2
/* 0588 */ jalr   $t9
/* 058C */ add.s  $f14, $f14, $f8
/* 0590 */ lw     $gp, 0x30($sp)
/* 0594 */ addiu  $t3, $sp, 0x5C
/* 0598 */ sw     $t3, 0x14($sp)
/* 059C */ lw     $t9, GOT_func_80002E94($gp)
/* 05A0 */ lwc1   $f12, 0x80($sp)
/* 05A4 */ lwc1   $f14, 0x7C($sp)
/* 05A8 */ lw     $a2, 0x78($sp)
/* 05AC */ or     $a3, $zero, $zero
/* 05B0 */ jalr   $t9
/* 05B4 */ sw     $zero, 0x10($sp)
/* 05B8 */ lw     $gp, 0x30($sp)
/* 05BC */ lw     $a0, 0x64($sp)
/* 05C0 */ lw     $a1, 0x60($sp)
/* 05C4 */ lw     $t9, GOT_func_8005DE94($gp)
/* 05C8 */ jalr   $t9
/* 05CC */ nop
/* 05D0 */ beqz   $v0, .L5FC
/* 05D4 */ lw     $gp, 0x30($sp)
/* 05D8 */ lw     $v0, 0x5C($sp)
/* 05DC */ lw     $t4, 0x58($sp)
/* 05E0 */ blez   $v0, .L5FC
/* 05E4 */ slt    $at, $v0, $t4
/* 05E8 */ beql   $at, $zero, .L600
/* 05EC */ lbu    $a0, 0xB($s0)
/* 05F0 */ lbu    $t5, 0xB($s0)
/* 05F4 */ ori    $t6, $t5, 0x4
/* 05F8 */ sb     $t6, 0xB($s0)
.L5FC:
/* 05FC */ lbu    $a0, 0xB($s0)
.L600:
/* 0600 */ lbu    $v0, 0xC($s0)
/* 0604 */ or     $v1, $a0, $zero
/* 0608 */ beq    $v0, $a0, .L720
/* 060C */ andi   $a1, $v1, 0x2
/* 0610 */ beqz   $a1, .L64C
/* 0614 */ andi   $t7, $v0, 0x2
/* 0618 */ bnez   $t7, .L64C
/* 061C */ or     $a3, $zero, $zero
/* 0620 */ lw     $t9, GOT_func_80000450($gp)
/* 0624 */ lhu    $a2, 0x0($s0)
/* 0628 */ sw     $zero, 0x14($sp)
/* 062C */ sw     $zero, 0x10($sp)
/* 0630 */ or     $a0, $s1, $zero
/* 0634 */ jalr   $t9
/* 0638 */ or     $a1, $s1, $zero
/* 063C */ lbu    $a0, 0xB($s0)
/* 0640 */ lw     $gp, 0x30($sp)
/* 0644 */ b      .L684
/* 0648 */ or     $v1, $a0, $zero
.L64C:
/* 064C */ bnez   $a1, .L684
/* 0650 */ andi   $t8, $v0, 0x2
/* 0654 */ beqz   $t8, .L684
/* 0658 */ or     $a1, $s1, $zero
/* 065C */ lw     $t9, GOT_func_80000450($gp)
/* 0660 */ lhu    $a2, 0x2($s0)
/* 0664 */ sw     $zero, 0x14($sp)
/* 0668 */ sw     $zero, 0x10($sp)
/* 066C */ or     $a0, $s1, $zero
/* 0670 */ jalr   $t9
/* 0674 */ or     $a3, $zero, $zero
/* 0678 */ lbu    $a0, 0xB($s0)
/* 067C */ lw     $gp, 0x30($sp)
/* 0680 */ or     $v1, $a0, $zero
.L684:
/* 0684 */ andi   $v0, $v1, 0x8
/* 0688 */ beqz   $v0, .L6E4
/* 068C */ nop
/* 0690 */ lbu    $t0, 0xC($s0)
/* 0694 */ andi   $t9, $t0, 0x8
/* 0698 */ bnez   $t9, .L6E4
/* 069C */ nop
/* 06A0 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 06A4 */ sw     $zero, 0x10($sp)
/* 06A8 */ sw     $zero, 0x14($sp)
/* 06AC */ lw     $t1, 0x0($t1)
/* 06B0 */ sw     $zero, 0x18($sp)
/* 06B4 */ or     $a0, $s1, $zero
/* 06B8 */ lw     $t2, 0x0($t1)
/* 06BC */ addiu  $a1, $zero, 0x612
/* 06C0 */ addiu  $a2, $zero, 0x7F
/* 06C4 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 06C8 */ or     $a3, $zero, $zero
/* 06CC */ jalr   $t9
/* 06D0 */ nop
/* 06D4 */ lw     $gp, 0x30($sp)
/* 06D8 */ sw     $v0, 0x10($s0)
/* 06DC */ b      .L720
/* 06E0 */ lbu    $a0, 0xB($s0)
.L6E4:
/* 06E4 */ bnel   $v0, $zero, .L724
/* 06E8 */ sb     $a0, 0xC($s0)
/* 06EC */ lbu    $t3, 0xC($s0)
/* 06F0 */ andi   $t4, $t3, 0x8
/* 06F4 */ beql   $t4, $zero, .L724
/* 06F8 */ sb     $a0, 0xC($s0)
/* 06FC */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 0700 */ lw     $a0, 0x10($s0)
/* 0704 */ lw     $t5, 0x0($t5)
/* 0708 */ lw     $t6, 0x0($t5)
/* 070C */ lw     $t9, 0x1C($t6)  # gDLL_amsfx[6]
/* 0710 */ jalr   $t9
/* 0714 */ nop
/* 0718 */ lw     $gp, 0x30($sp)
/* 071C */ lbu    $a0, 0xB($s0)
.L720:
/* 0720 */ sb     $a0, 0xC($s0)
.L724:
/* 0724 */ lw     $ra, 0x34($sp)
/* 0728 */ lw     $s0, 0x28($sp)
/* 072C */ lw     $s1, 0x2C($sp)
/* 0730 */ jr     $ra
/* 0734 */ addiu  $sp, $sp, 0x88

# export 2
glabel DF_Lantern_update
/* 0738 */ sw     $a0, 0x0($sp)
/* 073C */ jr     $ra
/* 0740 */ nop

# export 3
glabel DF_Lantern_print
/* 0744 */ lui    $gp, 0x0
/* 0748 */ ori    $gp, $gp, 0x0
/* 074C */ nop
/* 0750 */ addiu  $sp, $sp, -0x30
/* 0754 */ sw     $ra, 0x24($sp)
/* 0758 */ sw     $gp, 0x20($sp)
/* 075C */ sw     $a1, 0x34($sp)
/* 0760 */ sw     $a2, 0x38($sp)
/* 0764 */ sw     $a3, 0x3C($sp)
/* 0768 */ lb     $t6, 0x47($sp)
/* 076C */ lw     $v0, 0xB8($a0)
/* 0770 */ beql   $t6, $zero, .L8BC
/* 0774 */ lw     $ra, 0x24($sp)
/* 0778 */ lbu    $t7, 0xB($v0)
/* 077C */ andi   $t8, $t7, 0x4
/* 0780 */ beql   $t8, $zero, .L8BC
/* 0784 */ lw     $ra, 0x24($sp)
/* 0788 */ lhu    $t9, 0x4($v0)
/* 078C */ lui    $at, 0x4F80
/* 0790 */ addiu  $t4, $zero, 0xFF
/* 0794 */ mtc1   $t9, $f4
/* 0798 */ bgez   $t9, .L7AC
/* 079C */ cvt.s.w $f6, $f4
/* 07A0 */ mtc1   $at, $f8
/* 07A4 */ nop
/* 07A8 */ add.s  $f6, $f6, $f8
.L7AC:
/* 07AC */ lhu    $t0, 0x8($v0)
/* 07B0 */ lui    $at, 0x4F80
/* 07B4 */ mtc1   $t0, $f10
/* 07B8 */ bgez   $t0, .L7CC
/* 07BC */ cvt.s.w $f16, $f10
/* 07C0 */ mtc1   $at, $f18
/* 07C4 */ nop
/* 07C8 */ add.s  $f16, $f16, $f18
.L7CC:
/* 07CC */ div.s  $f4, $f6, $f16
/* 07D0 */ lui    $at, 0x3F80
/* 07D4 */ mtc1   $at, $f8
/* 07D8 */ lui    $at, 0x4400
/* 07DC */ mtc1   $at, $f18
/* 07E0 */ addiu  $t2, $zero, 0x1
/* 07E4 */ lui    $at, 0x4F00
/* 07E8 */ sub.s  $f10, $f8, $f4
/* 07EC */ mul.s  $f6, $f10, $f18
/* 07F0 */ cfc1   $t1, $31
/* 07F4 */ ctc1   $t2, $31
/* 07F8 */ nop
/* 07FC */ cvt.w.s $f16, $f6
/* 0800 */ cfc1   $t2, $31
/* 0804 */ nop
/* 0808 */ andi   $t2, $t2, 0x78
/* 080C */ beql   $t2, $zero, .L85C
/* 0810 */ mfc1   $t2, $f16
/* 0814 */ mtc1   $at, $f16
/* 0818 */ addiu  $t2, $zero, 0x1
/* 081C */ sub.s  $f16, $f6, $f16
/* 0820 */ ctc1   $t2, $31
/* 0824 */ nop
/* 0828 */ cvt.w.s $f16, $f16
/* 082C */ cfc1   $t2, $31
/* 0830 */ nop
/* 0834 */ andi   $t2, $t2, 0x78
/* 0838 */ bnez   $t2, .L850
/* 083C */ nop
/* 0840 */ mfc1   $t2, $f16
/* 0844 */ lui    $at, 0x8000
/* 0848 */ b      .L868
/* 084C */ or     $t2, $t2, $at
.L850:
/* 0850 */ b      .L868
/* 0854 */ addiu  $t2, $zero, -0x1
/* 0858 */ mfc1   $t2, $f16
.L85C:
/* 085C */ nop
/* 0860 */ bltz   $t2, .L850
/* 0864 */ nop
.L868:
/* 0868 */ andi   $t3, $t2, 0xFFFF
/* 086C */ ctc1   $t1, $31
/* 0870 */ slti   $at, $t3, 0x100
/* 0874 */ bnez   $at, .L880
/* 0878 */ sh     $t2, 0x2A($sp)
/* 087C */ sh     $t4, 0x2A($sp)
.L880:
/* 0880 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 0884 */ addiu  $t5, $zero, -0x1
/* 0888 */ addiu  $t6, $sp, 0x2A
/* 088C */ lw     $t7, 0x0($t7)
/* 0890 */ sw     $t6, 0x14($sp)
/* 0894 */ sw     $t5, 0x10($sp)
/* 0898 */ lw     $t8, 0x0($t7)
/* 089C */ addiu  $a1, $zero, 0x42B
/* 08A0 */ or     $a2, $zero, $zero
/* 08A4 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 08A8 */ addiu  $a3, $zero, 0x12
/* 08AC */ jalr   $t9
/* 08B0 */ nop
/* 08B4 */ lw     $gp, 0x20($sp)
/* 08B8 */ lw     $ra, 0x24($sp)
.L8BC:
/* 08BC */ addiu  $sp, $sp, 0x30
/* 08C0 */ jr     $ra
/* 08C4 */ nop

# export 4
glabel DF_Lantern_free
/* 08C8 */ lui    $gp, 0x0
/* 08CC */ ori    $gp, $gp, 0x0
/* 08D0 */ nop
/* 08D4 */ addiu  $sp, $sp, -0x28
/* 08D8 */ sw     $ra, 0x24($sp)
/* 08DC */ sw     $gp, 0x20($sp)
/* 08E0 */ sw     $a1, 0x2C($sp)
/* 08E4 */ lw     $v0, 0xB8($a0)
/* 08E8 */ or     $a1, $a0, $zero
/* 08EC */ or     $a3, $zero, $zero
/* 08F0 */ lbu    $t6, 0xB($v0)
/* 08F4 */ andi   $t7, $t6, 0x2
/* 08F8 */ beqz   $t7, .L920
/* 08FC */ nop
/* 0900 */ lw     $t9, GOT_func_80000450($gp)
/* 0904 */ lhu    $a2, 0x2($v0)
/* 0908 */ sw     $a0, 0x28($sp)
/* 090C */ sw     $zero, 0x14($sp)
/* 0910 */ jalr   $t9
/* 0914 */ sw     $zero, 0x10($sp)
/* 0918 */ lw     $gp, 0x20($sp)
/* 091C */ lw     $a0, 0x28($sp)
.L920:
/* 0920 */ lw     $t8, GOT_gDLL_expgfx($gp)
/* 0924 */ lw     $t8, 0x0($t8)
/* 0928 */ lw     $t9, 0x0($t8)
/* 092C */ lw     $t9, 0x18($t9)  # gDLL_expgfx[5]
/* 0930 */ jalr   $t9
/* 0934 */ nop
/* 0938 */ lw     $gp, 0x20($sp)
/* 093C */ lw     $ra, 0x24($sp)
/* 0940 */ addiu  $sp, $sp, 0x28
/* 0944 */ jr     $ra
/* 0948 */ nop

# export 5
glabel DF_Lantern_getModelFlags
/* 094C */ sw     $a0, 0x0($sp)
/* 0950 */ or     $v0, $zero, $zero
/* 0954 */ jr     $ra
/* 0958 */ nop

# export 6
glabel DF_Lantern_getStateSize
/* 095C */ sw     $a0, 0x0($sp)
/* 0960 */ sw     $a1, 0x4($sp)
/* 0964 */ addiu  $v0, $zero, 0x14
/* 0968 */ jr     $ra
/* 096C */ nop
