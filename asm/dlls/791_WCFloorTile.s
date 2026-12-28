# DLL 791 (id 0x8246): WCFloorTile (objects: WCFloorTile)
# text 0x600, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   WCFloorTile_ctor
dll_dtor   WCFloorTile_dtor
dll_export WCFloorTile_setup  # 0
dll_export WCFloorTile_control  # 1
dll_export WCFloorTile_update  # 2
dll_export WCFloorTile_print  # 3
dll_export WCFloorTile_free  # 4
dll_export WCFloorTile_getModelFlags  # 5
dll_export WCFloorTile_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import gDLL_amsfx, 0x14
got_import D_8008C958, 0x18
got_import mathRnd, 0x1C
got_import objHitsOff, 0x20
got_import objHitsOn, 0x24
got_import objDrawModel, 0x28
got_import hitLinesArePending, 0x2C
got_import hitLinesEnable, 0x30
dll_gp_relocs
    .word WCFloorTile_control
    .word WCFloorTile_print
    .word WCFloorTile_updateHitLine
dll_data_relocs
dll_got_end

dll_text

glabel WCFloorTile_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WCFloorTile_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WCFloorTile_setup
/* 0018 */ sw     $a1, 0x4($sp)
/* 001C */ sw     $a2, 0x8($sp)
/* 0020 */ lw     $v1, 0x54($a0)
/* 0024 */ addiu  $t6, $zero, -0x4000
/* 0028 */ sh     $t6, 0x0($a0)
/* 002C */ lh     $t7, 0x58($v1)
/* 0030 */ lw     $v0, 0xB8($a0)
/* 0034 */ ori    $t8, $t7, 0x1800
/* 0038 */ sh     $t8, 0x58($v1)
/* 003C */ lbu    $t9, 0x7($v0)
/* 0040 */ ori    $t0, $t9, 0x2
/* 0044 */ sb     $t0, 0x7($v0)
/* 0048 */ jr     $ra
/* 004C */ nop

# export 1
glabel WCFloorTile_control
/* 0050 */ lui    $gp, 0x0
/* 0054 */ ori    $gp, $gp, 0x0
/* 0058 */ nop
/* 005C */ addiu  $sp, $sp, -0x60
/* 0060 */ sw     $s0, 0x28($sp)
/* 0064 */ or     $s0, $a0, $zero
/* 0068 */ sw     $ra, 0x34($sp)
/* 006C */ sw     $gp, 0x30($sp)
/* 0070 */ sw     $s1, 0x2C($sp)
/* 0074 */ lw     $t9, GOT_bitTableGet($gp)
/* 0078 */ lw     $t6, 0x4C($s0)
/* 007C */ lw     $s1, 0xB8($s0)
/* 0080 */ addiu  $a0, $zero, 0x338
/* 0084 */ jalr   $t9
/* 0088 */ sw     $t6, 0x48($sp)
/* 008C */ beqz   $v0, .LA8
/* 0090 */ lw     $gp, 0x30($sp)
/* 0094 */ lw     $t7, 0x48($sp)
/* 0098 */ addiu  $t8, $zero, 0x3
/* 009C */ lwc1   $f4, 0xC($t7)
/* 00A0 */ swc1   $f4, 0x10($s0)
/* 00A4 */ sb     $t8, 0x6($s1)
.LA8:
/* 00A8 */ lbu    $v0, 0x6($s1)
/* 00AC */ addiu  $at, $zero, 0x1
/* 00B0 */ beql   $v0, $zero, .LD4
/* 00B4 */ lbu    $t9, 0x7($s1)
/* 00B8 */ beq    $v0, $at, .L1B4
/* 00BC */ addiu  $at, $zero, 0x2
/* 00C0 */ beq    $v0, $at, .L36C
/* 00C4 */ addiu  $at, $zero, 0x3
/* 00C8 */ beq    $v0, $at, .L394
/* 00CC */ addiu  $t5, $zero, 0x1
/* 00D0 */ lbu    $t9, 0x7($s1)
.LD4:
/* 00D4 */ andi   $t1, $t9, 0x4
/* 00D8 */ beqz   $t1, .L18C
/* 00DC */ nop
/* 00E0 */ lw     $a0, 0x58($s0)
/* 00E4 */ lb     $a1, 0x10F($a0)
/* 00E8 */ blez   $a1, .L480
/* 00EC */ nop
/* 00F0 */ blez   $a1, .L480
/* 00F4 */ or     $t0, $zero, $zero
/* 00F8 */ or     $v1, $zero, $zero
.LFC:
/* 00FC */ addu   $t2, $a0, $v1
/* 0100 */ lw     $v0, 0x100($t2)
/* 0104 */ lh     $t3, 0x46($v0)
/* 0108 */ bnel   $t3, $zero, .L178
/* 010C */ addiu  $t0, $t0, 0x1
/* 0110 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0114 */ sw     $zero, 0x10($sp)
/* 0118 */ sw     $zero, 0x14($sp)
/* 011C */ lw     $t4, 0x0($t4)
/* 0120 */ sw     $zero, 0x18($sp)
/* 0124 */ sw     $v1, 0x38($sp)
/* 0128 */ sw     $t0, 0x58($sp)
/* 012C */ lw     $t5, 0x0($t4)
/* 0130 */ or     $a0, $s0, $zero
/* 0134 */ addiu  $a1, $zero, 0xA11
/* 0138 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 013C */ addiu  $a2, $zero, 0x28
/* 0140 */ or     $a3, $zero, $zero
/* 0144 */ jalr   $t9
/* 0148 */ nop
/* 014C */ mtc1   $zero, $f0
/* 0150 */ lw     $gp, 0x30($sp)
/* 0154 */ lw     $v1, 0x38($sp)
/* 0158 */ lw     $t0, 0x58($sp)
/* 015C */ addiu  $t6, $zero, 0x1
/* 0160 */ sb     $t6, 0x6($s1)
/* 0164 */ swc1   $f0, 0x0($s1)
/* 0168 */ lw     $a0, 0x58($s0)
/* 016C */ swc1   $f0, 0x28($s0)
/* 0170 */ lb     $a1, 0x10F($a0)
/* 0174 */ addiu  $t0, $t0, 0x1
.L178:
/* 0178 */ slt    $at, $t0, $a1
/* 017C */ bnez   $at, .LFC
/* 0180 */ addiu  $v1, $v1, 0x4
/* 0184 */ b      .L480
/* 0188 */ nop
.L18C:
/* 018C */ lw     $t9, GOT_bitTableGet($gp)
/* 0190 */ addiu  $a0, $zero, 0x265
/* 0194 */ jalr   $t9
/* 0198 */ nop
/* 019C */ beqz   $v0, .L480
/* 01A0 */ lw     $gp, 0x30($sp)
/* 01A4 */ lbu    $t7, 0x7($s1)
/* 01A8 */ ori    $t8, $t7, 0x4
/* 01AC */ b      .L480
/* 01B0 */ sb     $t8, 0x7($s1)
.L1B4:
/* 01B4 */ lw     $v0, GOT_D_8008C958($gp)
/* 01B8 */ lwc1   $f6, 0x0($s1)
/* 01BC */ lui    $at, 0x42F0
/* 01C0 */ lwc1   $f8, 0x0($v0)
/* 01C4 */ mtc1   $at, $f2
/* 01C8 */ add.s  $f10, $f6, $f8
/* 01CC */ swc1   $f10, 0x0($s1)
/* 01D0 */ lwc1   $f0, 0x0($s1)
/* 01D4 */ c.lt.s $f2, $f0
/* 01D8 */ nop
/* 01DC */ bc1fl  .L218
/* 01E0 */ div.s  $f18, $f0, $f2
/* 01E4 */ lbu    $t1, 0x7($s1)
/* 01E8 */ lw     $at, GOT_ro($gp)
/* 01EC */ swc1   $f2, 0x0($s1)
/* 01F0 */ ori    $t2, $t1, 0x3
/* 01F4 */ sb     $t2, 0x7($s1)
/* 01F8 */ lwc1   $f18, 0x0($v0)
/* 01FC */ lwc1   $f4, %lo(ro_0)($at)
/* 0200 */ lwc1   $f8, 0x28($s0)
/* 0204 */ mul.s  $f6, $f18, $f4
/* 0208 */ add.s  $f10, $f8, $f6
/* 020C */ swc1   $f10, 0x28($s0)
/* 0210 */ lwc1   $f0, 0x0($s1)
/* 0214 */ div.s  $f18, $f0, $f2
.L218:
/* 0218 */ lui    $at, 0x4380
/* 021C */ mtc1   $at, $f4
/* 0220 */ nop
/* 0224 */ mul.s  $f8, $f18, $f4
/* 0228 */ trunc.w.s $f6, $f8
/* 022C */ mfc1   $t4, $f6
/* 0230 */ nop
/* 0234 */ sh     $t4, 0x4($s1)
/* 0238 */ lw     $t9, GOT_mathRnd($gp)
/* 023C */ lh     $a1, 0x4($s1)
/* 0240 */ jalr   $t9
/* 0244 */ negu   $a0, $a1
/* 0248 */ lw     $gp, 0x30($sp)
/* 024C */ sh     $v0, 0x2($s0)
/* 0250 */ lh     $a1, 0x4($s1)
/* 0254 */ lw     $t9, GOT_mathRnd($gp)
/* 0258 */ negu   $a0, $a1
/* 025C */ jalr   $t9
/* 0260 */ nop
/* 0264 */ lw     $gp, 0x30($sp)
/* 0268 */ lui    $at, 0x4248
/* 026C */ mtc1   $at, $f16
/* 0270 */ lw     $at, GOT_D_8008C958($gp)
/* 0274 */ sh     $v0, 0x4($s0)
/* 0278 */ lwc1   $f10, 0x28($s0)
/* 027C */ lwc1   $f18, 0x0($at)
/* 0280 */ lwc1   $f8, 0x10($s0)
/* 0284 */ lui    $at, 0x4316
/* 0288 */ mul.s  $f4, $f10, $f18
/* 028C */ addiu  $t8, $zero, 0x2
/* 0290 */ add.s  $f6, $f8, $f4
/* 0294 */ swc1   $f6, 0x10($s0)
/* 0298 */ lw     $t5, 0x48($sp)
/* 029C */ lwc1   $f18, 0x10($s0)
/* 02A0 */ lwc1   $f10, 0xC($t5)
/* 02A4 */ sub.s  $f0, $f10, $f18
/* 02A8 */ c.lt.s $f0, $f16
/* 02AC */ nop
/* 02B0 */ bc1fl  .L2CC
/* 02B4 */ mtc1   $at, $f8
/* 02B8 */ lui    $at, 0x437F
/* 02BC */ mtc1   $at, $f2
/* 02C0 */ b      .L350
/* 02C4 */ trunc.w.s $f18, $f2
/* 02C8 */ mtc1   $at, $f8
.L2CC:
/* 02CC */ lui    $at, 0x3F80
/* 02D0 */ c.lt.s $f8, $f0
/* 02D4 */ nop
/* 02D8 */ bc1fl  .L2F0
/* 02DC */ mtc1   $at, $f14
/* 02E0 */ mtc1   $zero, $f2
/* 02E4 */ b      .L350
/* 02E8 */ trunc.w.s $f18, $f2
/* 02EC */ mtc1   $at, $f14
.L2F0:
/* 02F0 */ sub.s  $f4, $f0, $f16
/* 02F4 */ lui    $at, 0x42C8
/* 02F8 */ mtc1   $at, $f6
/* 02FC */ lui    $at, 0x437F
/* 0300 */ div.s  $f10, $f4, $f6
/* 0304 */ sub.s  $f12, $f14, $f10
/* 0308 */ c.lt.s $f14, $f12
/* 030C */ mov.s  $f2, $f12
/* 0310 */ bc1fl  .L324
/* 0314 */ mtc1   $zero, $f0
/* 0318 */ b      .L33C
/* 031C */ mov.s  $f2, $f14
/* 0320 */ mtc1   $zero, $f0
.L324:
/* 0324 */ nop
/* 0328 */ c.lt.s $f12, $f0
/* 032C */ nop
/* 0330 */ bc1fl  .L340
/* 0334 */ mtc1   $at, $f0
/* 0338 */ mov.s  $f2, $f0
.L33C:
/* 033C */ mtc1   $at, $f0
.L340:
/* 0340 */ nop
/* 0344 */ mul.s  $f2, $f2, $f0
/* 0348 */ nop
/* 034C */ trunc.w.s $f18, $f2
.L350:
/* 0350 */ mfc1   $t6, $f18
/* 0354 */ nop
/* 0358 */ andi   $t7, $t6, 0xFF
/* 035C */ bnez   $t7, .L480
/* 0360 */ sb     $t6, 0x36($s0)
/* 0364 */ b      .L480
/* 0368 */ sb     $t8, 0x6($s1)
.L36C:
/* 036C */ sb     $zero, 0x36($s0)
/* 0370 */ lw     $t9, GOT_objHitsOff($gp)
/* 0374 */ or     $a0, $s0, $zero
/* 0378 */ jalr   $t9
/* 037C */ nop
/* 0380 */ lbu    $t1, 0x7($s1)
/* 0384 */ lw     $gp, 0x30($sp)
/* 0388 */ ori    $t2, $t1, 0x3
/* 038C */ b      .L480
/* 0390 */ sb     $t2, 0x7($s1)
.L394:
/* 0394 */ lbu    $t3, 0x36($s0)
/* 0398 */ lui    $at, 0x437F
/* 039C */ mtc1   $at, $f0
/* 03A0 */ mtc1   $t3, $f8
/* 03A4 */ lui    $at, 0x4F80
/* 03A8 */ bgez   $t3, .L3BC
/* 03AC */ cvt.s.w $f2, $f8
/* 03B0 */ mtc1   $at, $f4
/* 03B4 */ nop
/* 03B8 */ add.s  $f2, $f2, $f4
.L3BC:
/* 03BC */ lw     $at, GOT_D_8008C958($gp)
/* 03C0 */ lwc1   $f6, 0x0($at)
/* 03C4 */ lui    $at, 0x4100
/* 03C8 */ mtc1   $at, $f10
/* 03CC */ lui    $at, 0x4F00
/* 03D0 */ mul.s  $f18, $f6, $f10
/* 03D4 */ add.s  $f2, $f2, $f18
/* 03D8 */ c.lt.s $f0, $f2
/* 03DC */ nop
/* 03E0 */ bc1fl  .L3F0
/* 03E4 */ cfc1   $t4, $31
/* 03E8 */ mov.s  $f2, $f0
/* 03EC */ cfc1   $t4, $31
.L3F0:
/* 03F0 */ ctc1   $t5, $31
/* 03F4 */ nop
/* 03F8 */ cvt.w.s $f8, $f2
/* 03FC */ cfc1   $t5, $31
/* 0400 */ nop
/* 0404 */ andi   $t5, $t5, 0x78
/* 0408 */ beql   $t5, $zero, .L458
/* 040C */ mfc1   $t5, $f8
/* 0410 */ mtc1   $at, $f8
/* 0414 */ addiu  $t5, $zero, 0x1
/* 0418 */ sub.s  $f8, $f2, $f8
/* 041C */ ctc1   $t5, $31
/* 0420 */ nop
/* 0424 */ cvt.w.s $f8, $f8
/* 0428 */ cfc1   $t5, $31
/* 042C */ nop
/* 0430 */ andi   $t5, $t5, 0x78
/* 0434 */ bnez   $t5, .L44C
/* 0438 */ nop
/* 043C */ mfc1   $t5, $f8
/* 0440 */ lui    $at, 0x8000
/* 0444 */ b      .L464
/* 0448 */ or     $t5, $t5, $at
.L44C:
/* 044C */ b      .L464
/* 0450 */ addiu  $t5, $zero, -0x1
/* 0454 */ mfc1   $t5, $f8
.L458:
/* 0458 */ nop
/* 045C */ bltz   $t5, .L44C
/* 0460 */ nop
.L464:
/* 0464 */ sb     $t5, 0x36($s0)
/* 0468 */ lw     $t9, GOT_objHitsOn($gp)
/* 046C */ ctc1   $t4, $31
/* 0470 */ or     $a0, $s0, $zero
/* 0474 */ jalr   $t9
/* 0478 */ nop
/* 047C */ lw     $gp, 0x30($sp)
.L480:
/* 0480 */ lw     $t9, GOT_text($gp)
/* 0484 */ or     $a0, $s0, $zero
/* 0488 */ or     $a1, $s1, $zero
/* 048C */ addiu  $t9, $t9, %lo(WCFloorTile_updateHitLine)
/* 0490 */ jalr   $t9
/* 0494 */ nop
/* 0498 */ lw     $gp, 0x30($sp)
/* 049C */ lw     $ra, 0x34($sp)
/* 04A0 */ lw     $s0, 0x28($sp)
/* 04A4 */ lw     $s1, 0x2C($sp)
/* 04A8 */ jr     $ra
/* 04AC */ addiu  $sp, $sp, 0x60

# export 2
glabel WCFloorTile_update
/* 04B0 */ sw     $a0, 0x0($sp)
/* 04B4 */ jr     $ra
/* 04B8 */ nop

# export 3
glabel WCFloorTile_print
/* 04BC */ lui    $gp, 0x0
/* 04C0 */ ori    $gp, $gp, 0x0
/* 04C4 */ nop
/* 04C8 */ addiu  $sp, $sp, -0x28
/* 04CC */ sw     $ra, 0x24($sp)
/* 04D0 */ sw     $gp, 0x20($sp)
/* 04D4 */ lb     $t6, 0x3F($sp)
/* 04D8 */ lw     $t7, 0x38($sp)
/* 04DC */ lui    $at, 0x3F80
/* 04E0 */ beql   $t6, $zero, .L504
/* 04E4 */ lw     $ra, 0x24($sp)
/* 04E8 */ lw     $t9, GOT_objDrawModel($gp)
/* 04EC */ mtc1   $at, $f18
/* 04F0 */ sw     $t7, 0x10($sp)
/* 04F4 */ jalr   $t9
/* 04F8 */ swc1   $f18, 0x14($sp)
/* 04FC */ lw     $gp, 0x20($sp)
/* 0500 */ lw     $ra, 0x24($sp)
.L504:
/* 0504 */ addiu  $sp, $sp, 0x28
/* 0508 */ jr     $ra
/* 050C */ nop

# export 4
glabel WCFloorTile_free
/* 0510 */ sw     $a0, 0x0($sp)
/* 0514 */ sw     $a1, 0x4($sp)
/* 0518 */ jr     $ra
/* 051C */ nop

# export 5
glabel WCFloorTile_getModelFlags
/* 0520 */ sw     $a0, 0x0($sp)
/* 0524 */ or     $v0, $zero, $zero
/* 0528 */ jr     $ra
/* 052C */ nop

# export 6
glabel WCFloorTile_getStateSize
/* 0530 */ sw     $a0, 0x0($sp)
/* 0534 */ sw     $a1, 0x4($sp)
/* 0538 */ addiu  $v0, $zero, 0x8
/* 053C */ jr     $ra
/* 0540 */ nop

# switches the hit line of the hole on or off by flag 1
glabel WCFloorTile_updateHitLine
/* 0544 */ lui    $gp, 0x0
/* 0548 */ ori    $gp, $gp, 0x0
/* 054C */ nop
/* 0550 */ addiu  $sp, $sp, -0x28
/* 0554 */ sw     $s0, 0x14($sp)
/* 0558 */ or     $s0, $a1, $zero
/* 055C */ sw     $ra, 0x1C($sp)
/* 0560 */ sw     $gp, 0x18($sp)
/* 0564 */ sw     $a0, 0x28($sp)
/* 0568 */ lw     $t6, 0x28($sp)
/* 056C */ lw     $t9, GOT_hitLinesArePending($gp)
/* 0570 */ lw     $t7, 0x4C($t6)
/* 0574 */ jalr   $t9
/* 0578 */ sw     $t7, 0x24($sp)
/* 057C */ beqz   $v0, .L590
/* 0580 */ lw     $gp, 0x18($sp)
/* 0584 */ lbu    $t8, 0x7($s0)
/* 0588 */ ori    $t9, $t8, 0x2
/* 058C */ sb     $t9, 0x7($s0)
.L590:
/* 0590 */ lbu    $t0, 0x7($s0)
/* 0594 */ andi   $t1, $t0, 0x2
/* 0598 */ beql   $t1, $zero, .L5EC
/* 059C */ lw     $ra, 0x1C($sp)
/* 05A0 */ lw     $t9, GOT_hitLinesArePending($gp)
/* 05A4 */ jalr   $t9
/* 05A8 */ nop
/* 05AC */ bnez   $v0, .L5E8
/* 05B0 */ lw     $gp, 0x18($sp)
/* 05B4 */ lbu    $a2, 0x7($s0)
/* 05B8 */ lw     $t9, GOT_hitLinesEnable($gp)
/* 05BC */ lw     $t2, 0x24($sp)
/* 05C0 */ lw     $t3, 0x28($sp)
/* 05C4 */ andi   $t4, $a2, 0x1
/* 05C8 */ or     $a2, $t4, $zero
/* 05CC */ lh     $a0, 0x1A($t2)
/* 05D0 */ jalr   $t9
/* 05D4 */ lw     $a1, 0x30($t3)
/* 05D8 */ lbu    $t5, 0x7($s0)
/* 05DC */ lw     $gp, 0x18($sp)
/* 05E0 */ andi   $t6, $t5, 0xFFFD
/* 05E4 */ sb     $t6, 0x7($s0)
.L5E8:
/* 05E8 */ lw     $ra, 0x1C($sp)
.L5EC:
/* 05EC */ lw     $s0, 0x14($sp)
/* 05F0 */ addiu  $sp, $sp, 0x28
/* 05F4 */ jr     $ra
/* 05F8 */ nop
/* 05FC */ nop

dll_rodata
ro_0:
    .word 0xBDCCCCCD  # -0.1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
