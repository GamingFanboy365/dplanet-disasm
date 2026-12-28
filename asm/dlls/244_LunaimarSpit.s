# DLL 244 (id 0x8023): LunaimarSpit (objects: LunaimarSpit)
# text 0x6C0, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   LunaimarSpit_ctor
dll_dtor   LunaimarSpit_dtor
dll_export LunaimarSpit_setup  # 0
dll_export LunaimarSpit_control  # 1
dll_export LunaimarSpit_update  # 2
dll_export LunaimarSpit_print  # 3
dll_export LunaimarSpit_free  # 4
dll_export LunaimarSpit_getModelFlags  # 5
dll_export LunaimarSpit_getStateSize  # 6
dll_header_end

dll_got
got_import objHitsOff, 0x10
got_import gDLL_amsfx, 0x14
got_import D_8008C958, 0x18
got_import objFreeObject, 0x1C
got_import objMove, 0x20
got_import arctan2f, 0x24
got_import sqrtf, 0x28
got_import objSetAttack, 0x2C
got_import objHitsOn, 0x30
got_import objGetPlayer, 0x34
got_import objGetSidekick, 0x38
got_import gDLL_partfx, 0x3C
dll_gp_relocs
    .word LunaimarSpit_setup
    .word LunaimarSpit_control
    .word LunaimarSpit_free
    .word LunaimarSpit_burst
dll_data_relocs
dll_got_end

dll_text

glabel LunaimarSpit_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel LunaimarSpit_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel LunaimarSpit_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $ra, 0x2C($sp)
/* 002C */ sw     $gp, 0x28($sp)
/* 0030 */ sw     $a1, 0x34($sp)
/* 0034 */ sw     $a2, 0x38($sp)
/* 0038 */ addiu  $t6, $zero, 0x12C
/* 003C */ sw     $t6, 0xDC($a0)
/* 0040 */ lw     $t9, GOT_objHitsOff($gp)
/* 0044 */ sw     $a0, 0x30($sp)
/* 0048 */ jalr   $t9
/* 004C */ nop
/* 0050 */ lw     $a0, 0x30($sp)
/* 0054 */ lw     $gp, 0x28($sp)
/* 0058 */ addiu  $t7, $zero, 0xFF
/* 005C */ lw     $v0, 0x64($a0)
/* 0060 */ sb     $t7, 0x36($a0)
/* 0064 */ beqz   $v0, .L90
/* 0068 */ nop
/* 006C */ lw     $t8, 0x30($v0)
/* 0070 */ lui    $at, 0x4020
/* 0074 */ mtc1   $at, $f6
/* 0078 */ ori    $t9, $t8, 0x810
/* 007C */ sw     $t9, 0x30($v0)
/* 0080 */ lw     $v0, 0x64($a0)
/* 0084 */ lwc1   $f4, 0x0($v0)
/* 0088 */ mul.s  $f8, $f4, $f6
/* 008C */ swc1   $f8, 0x2C($v0)
.L90:
/* 0090 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0094 */ sw     $zero, 0x10($sp)
/* 0098 */ sw     $zero, 0x14($sp)
/* 009C */ lw     $t0, 0x0($t0)
/* 00A0 */ sw     $zero, 0x18($sp)
/* 00A4 */ sw     $a0, 0x30($sp)
/* 00A8 */ lw     $t1, 0x0($t0)
/* 00AC */ addiu  $a1, $zero, 0xAAB
/* 00B0 */ addiu  $a2, $zero, 0x7F
/* 00B4 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 00B8 */ or     $a3, $zero, $zero
/* 00BC */ jalr   $t9
/* 00C0 */ nop
/* 00C4 */ lw     $a0, 0x30($sp)
/* 00C8 */ lw     $gp, 0x28($sp)
/* 00CC */ lhu    $t2, 0xB0($a0)
/* 00D0 */ sw     $v0, 0xE0($a0)
/* 00D4 */ ori    $t3, $t2, 0x6000
/* 00D8 */ sh     $t3, 0xB0($a0)
/* 00DC */ lw     $ra, 0x2C($sp)
/* 00E0 */ jr     $ra
/* 00E4 */ addiu  $sp, $sp, 0x30

# export 1
glabel LunaimarSpit_control
/* 00E8 */ lui    $gp, 0x0
/* 00EC */ ori    $gp, $gp, 0x0
/* 00F0 */ nop
/* 00F4 */ addiu  $sp, $sp, -0x38
/* 00F8 */ sw     $s0, 0x1C($sp)
/* 00FC */ or     $s0, $a0, $zero
/* 0100 */ sw     $ra, 0x24($sp)
/* 0104 */ sw     $gp, 0x20($sp)
/* 0108 */ lw     $t0, GOT_D_8008C958($gp)
/* 010C */ lw     $t6, 0xDC($s0)
/* 0110 */ lwc1   $f8, 0x0($t0)
/* 0114 */ mtc1   $t6, $f4
/* 0118 */ nop
/* 011C */ cvt.s.w $f6, $f4
/* 0120 */ sub.s  $f10, $f6, $f8
/* 0124 */ trunc.w.s $f16, $f10
/* 0128 */ mfc1   $v0, $f16
/* 012C */ nop
/* 0130 */ bgez   $v0, .L150
/* 0134 */ sw     $v0, 0xDC($s0)
/* 0138 */ lw     $t9, GOT_objFreeObject($gp)
/* 013C */ or     $a0, $s0, $zero
/* 0140 */ jalr   $t9
/* 0144 */ nop
/* 0148 */ b      .L4F8
/* 014C */ lw     $gp, 0x20($sp)
.L150:
/* 0150 */ lbu    $v1, 0x36($s0)
/* 0154 */ slti   $at, $v0, 0xB7
/* 0158 */ beql   $v1, $zero, .L4FC
/* 015C */ lw     $ra, 0x24($sp)
/* 0160 */ beql   $at, $zero, .L2CC
/* 0164 */ lwc1   $f0, 0x0($t0)
/* 0168 */ lw     $at, GOT_ro($gp)
/* 016C */ lwc1   $f4, 0x0($t0)
/* 0170 */ lwc1   $f8, 0x28($s0)
/* 0174 */ lwc1   $f18, %lo(ro_0)($at)
/* 0178 */ lui    $at, 0x4080
/* 017C */ mtc1   $at, $f16
/* 0180 */ mul.s  $f6, $f18, $f4
/* 0184 */ mtc1   $v1, $f4
/* 0188 */ lui    $at, 0x4F80
/* 018C */ cvt.s.w $f2, $f4
/* 0190 */ sub.s  $f10, $f8, $f6
/* 0194 */ swc1   $f10, 0x28($s0)
/* 0198 */ lwc1   $f18, 0x0($t0)
/* 019C */ mul.s  $f0, $f16, $f18
/* 01A0 */ bgezl  $v1, .L1B8
/* 01A4 */ c.lt.s $f0, $f2
/* 01A8 */ mtc1   $at, $f8
/* 01AC */ nop
/* 01B0 */ add.s  $f2, $f2, $f8
/* 01B4 */ c.lt.s $f0, $f2
.L1B8:
/* 01B8 */ nop
/* 01BC */ bc1fl  .L258
/* 01C0 */ lw     $v0, 0xE0($s0)
/* 01C4 */ sub.s  $f6, $f2, $f0
/* 01C8 */ addiu  $t1, $zero, 0x1
/* 01CC */ lui    $at, 0x4F00
/* 01D0 */ cfc1   $t9, $31
/* 01D4 */ ctc1   $t1, $31
/* 01D8 */ nop
/* 01DC */ cvt.w.s $f10, $f6
/* 01E0 */ cfc1   $t1, $31
/* 01E4 */ nop
/* 01E8 */ andi   $t1, $t1, 0x78
/* 01EC */ beql   $t1, $zero, .L23C
/* 01F0 */ mfc1   $t1, $f10
/* 01F4 */ mtc1   $at, $f10
/* 01F8 */ addiu  $t1, $zero, 0x1
/* 01FC */ sub.s  $f10, $f6, $f10
/* 0200 */ ctc1   $t1, $31
/* 0204 */ nop
/* 0208 */ cvt.w.s $f10, $f10
/* 020C */ cfc1   $t1, $31
/* 0210 */ nop
/* 0214 */ andi   $t1, $t1, 0x78
/* 0218 */ bnez   $t1, .L230
/* 021C */ nop
/* 0220 */ mfc1   $t1, $f10
/* 0224 */ lui    $at, 0x8000
/* 0228 */ b      .L248
/* 022C */ or     $t1, $t1, $at
.L230:
/* 0230 */ b      .L248
/* 0234 */ addiu  $t1, $zero, -0x1
/* 0238 */ mfc1   $t1, $f10
.L23C:
/* 023C */ nop
/* 0240 */ bltz   $t1, .L230
/* 0244 */ nop
.L248:
/* 0248 */ ctc1   $t9, $31
/* 024C */ b      .L28C
/* 0250 */ sb     $t1, 0x36($s0)
/* 0254 */ lw     $v0, 0xE0($s0)
.L258:
/* 0258 */ beql   $v0, $zero, .L288
/* 025C */ sb     $zero, 0x36($s0)
/* 0260 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0264 */ or     $a0, $v0, $zero
/* 0268 */ lw     $t2, 0x0($t2)
/* 026C */ lw     $t3, 0x0($t2)
/* 0270 */ lw     $t9, 0x1C($t3)  # gDLL_amsfx[6]
/* 0274 */ jalr   $t9
/* 0278 */ nop
/* 027C */ lw     $gp, 0x20($sp)
/* 0280 */ lw     $t0, GOT_D_8008C958($gp)
/* 0284 */ sb     $zero, 0x36($s0)
.L288:
/* 0288 */ sw     $zero, 0xE0($s0)
.L28C:
/* 028C */ lw     $v0, 0xE0($s0)
/* 0290 */ beql   $v0, $zero, .L2CC
/* 0294 */ lwc1   $f0, 0x0($t0)
/* 0298 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 029C */ lbu    $a1, 0x36($s0)
/* 02A0 */ or     $a0, $v0, $zero
/* 02A4 */ lw     $t6, 0x0($t6)
/* 02A8 */ sra    $t4, $a1, 1
/* 02AC */ andi   $a1, $t4, 0xFF
/* 02B0 */ lw     $t7, 0x0($t6)
/* 02B4 */ lw     $t9, 0x14($t7)  # gDLL_amsfx[4]
/* 02B8 */ jalr   $t9
/* 02BC */ nop
/* 02C0 */ lw     $gp, 0x20($sp)
/* 02C4 */ lw     $t0, GOT_D_8008C958($gp)
/* 02C8 */ lwc1   $f0, 0x0($t0)
.L2CC:
/* 02CC */ lwc1   $f16, 0x24($s0)
/* 02D0 */ lwc1   $f18, 0x28($s0)
/* 02D4 */ lwc1   $f4, 0x2C($s0)
/* 02D8 */ mul.s  $f2, $f16, $f0
/* 02DC */ lw     $t9, GOT_objMove($gp)
/* 02E0 */ or     $a0, $s0, $zero
/* 02E4 */ mul.s  $f12, $f18, $f0
/* 02E8 */ nop
/* 02EC */ mul.s  $f14, $f4, $f0
/* 02F0 */ mfc1   $a1, $f2
/* 02F4 */ swc1   $f2, 0x34($sp)
/* 02F8 */ mfc1   $a2, $f12
/* 02FC */ swc1   $f12, 0x30($sp)
/* 0300 */ mfc1   $a3, $f14
/* 0304 */ jalr   $t9
/* 0308 */ swc1   $f14, 0x2C($sp)
/* 030C */ lw     $gp, 0x20($sp)
/* 0310 */ lwc1   $f14, 0x2C($sp)
/* 0314 */ lwc1   $f12, 0x34($sp)
/* 0318 */ lw     $t9, GOT_arctan2f($gp)
/* 031C */ jalr   $t9
/* 0320 */ nop
/* 0324 */ lwc1   $f0, 0x34($sp)
/* 0328 */ lwc1   $f14, 0x2C($sp)
/* 032C */ lw     $gp, 0x20($sp)
/* 0330 */ mul.s  $f8, $f0, $f0
/* 0334 */ addiu  $at, $zero, -0x8000
/* 0338 */ addu   $t8, $v0, $at
/* 033C */ mul.s  $f6, $f14, $f14
/* 0340 */ sh     $t8, 0x0($s0)
/* 0344 */ lw     $t9, GOT_sqrtf($gp)
/* 0348 */ jalr   $t9
/* 034C */ add.s  $f12, $f8, $f6
/* 0350 */ lw     $gp, 0x20($sp)
/* 0354 */ mov.s  $f12, $f0
/* 0358 */ lwc1   $f14, 0x30($sp)
/* 035C */ lw     $t9, GOT_arctan2f($gp)
/* 0360 */ jalr   $t9
/* 0364 */ nop
/* 0368 */ lw     $gp, 0x20($sp)
/* 036C */ addiu  $t1, $zero, 0x4000
/* 0370 */ subu   $t2, $t1, $v0
/* 0374 */ sh     $t2, 0x2($s0)
/* 0378 */ lw     $t9, GOT_objSetAttack($gp)
/* 037C */ or     $a0, $s0, $zero
/* 0380 */ addiu  $a1, $zero, 0xA
/* 0384 */ addiu  $a2, $zero, 0x1
/* 0388 */ jalr   $t9
/* 038C */ or     $a3, $zero, $zero
/* 0390 */ lw     $gp, 0x20($sp)
/* 0394 */ or     $a0, $s0, $zero
/* 0398 */ lw     $t9, GOT_objHitsOn($gp)
/* 039C */ jalr   $t9
/* 03A0 */ nop
/* 03A4 */ lw     $v1, 0x54($s0)
/* 03A8 */ lw     $gp, 0x20($sp)
/* 03AC */ lw     $t3, 0x48($v1)
/* 03B0 */ beql   $t3, $zero, .L418
/* 03B4 */ lb     $t7, 0x9D($v1)
/* 03B8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 03BC */ jalr   $t9
/* 03C0 */ nop
/* 03C4 */ lw     $t4, 0x54($s0)
/* 03C8 */ lw     $gp, 0x20($sp)
/* 03CC */ lw     $t5, 0x48($t4)
/* 03D0 */ beq    $v0, $t5, .L3F8
/* 03D4 */ nop
/* 03D8 */ lw     $t9, GOT_objGetSidekick($gp)
/* 03DC */ jalr   $t9
/* 03E0 */ nop
/* 03E4 */ lw     $v1, 0x54($s0)
/* 03E8 */ lw     $gp, 0x20($sp)
/* 03EC */ lw     $t6, 0x48($v1)
/* 03F0 */ bnel   $v0, $t6, .L418
/* 03F4 */ lb     $t7, 0x9D($v1)
.L3F8:
/* 03F8 */ lw     $t9, GOT_text($gp)
/* 03FC */ or     $a0, $s0, $zero
/* 0400 */ addiu  $t9, $t9, %lo(LunaimarSpit_burst)
/* 0404 */ jalr   $t9
/* 0408 */ nop
/* 040C */ b      .L4F8
/* 0410 */ lw     $gp, 0x20($sp)
/* 0414 */ lb     $t7, 0x9D($v1)
.L418:
/* 0418 */ beqz   $t7, .L43C
/* 041C */ nop
/* 0420 */ lw     $t9, GOT_text($gp)
/* 0424 */ or     $a0, $s0, $zero
/* 0428 */ addiu  $t9, $t9, %lo(LunaimarSpit_burst)
/* 042C */ jalr   $t9
/* 0430 */ nop
/* 0434 */ b      .L4F8
/* 0438 */ lw     $gp, 0x20($sp)
.L43C:
/* 043C */ lw     $t1, GOT_gDLL_partfx($gp)
/* 0440 */ addiu  $t9, $zero, -0x1
/* 0444 */ addiu  $t8, $s0, 0x36
/* 0448 */ lw     $t1, 0x0($t1)
/* 044C */ sw     $t8, 0x14($sp)
/* 0450 */ sw     $t9, 0x10($sp)
/* 0454 */ lw     $t2, 0x0($t1)
/* 0458 */ or     $a0, $s0, $zero
/* 045C */ addiu  $a1, $zero, 0x714
/* 0460 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0464 */ or     $a2, $zero, $zero
/* 0468 */ addiu  $a3, $zero, 0x2
/* 046C */ jalr   $t9
/* 0470 */ nop
/* 0474 */ lw     $gp, 0x20($sp)
/* 0478 */ addiu  $t3, $zero, -0x1
/* 047C */ sw     $t3, 0x10($sp)
/* 0480 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 0484 */ sw     $zero, 0x14($sp)
/* 0488 */ or     $a0, $s0, $zero
/* 048C */ lw     $t4, 0x0($t4)
/* 0490 */ addiu  $a1, $zero, 0x715
/* 0494 */ or     $a2, $zero, $zero
/* 0498 */ lw     $t5, 0x0($t4)
/* 049C */ addiu  $a3, $zero, 0x1
/* 04A0 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 04A4 */ jalr   $t9
/* 04A8 */ nop
/* 04AC */ lw     $t6, 0xE0($s0)
/* 04B0 */ lw     $gp, 0x20($sp)
/* 04B4 */ beql   $t6, $zero, .L4FC
/* 04B8 */ lw     $ra, 0x24($sp)
/* 04BC */ lw     $t9, GOT_objGetPlayer($gp)
/* 04C0 */ jalr   $t9
/* 04C4 */ nop
/* 04C8 */ lw     $gp, 0x20($sp)
/* 04CC */ lw     $a0, 0xE0($s0)
/* 04D0 */ or     $a1, $s0, $zero
/* 04D4 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 04D8 */ or     $a2, $v0, $zero
/* 04DC */ lui    $a3, 0x42C8
/* 04E0 */ lw     $t7, 0x0($t7)
/* 04E4 */ lw     $t8, 0x0($t7)
/* 04E8 */ lw     $t9, 0x48($t8)  # gDLL_amsfx[17]
/* 04EC */ jalr   $t9
/* 04F0 */ nop
/* 04F4 */ lw     $gp, 0x20($sp)
.L4F8:
/* 04F8 */ lw     $ra, 0x24($sp)
.L4FC:
/* 04FC */ lw     $s0, 0x1C($sp)
/* 0500 */ addiu  $sp, $sp, 0x38
/* 0504 */ jr     $ra
/* 0508 */ nop

# export 2
glabel LunaimarSpit_update
/* 050C */ sw     $a0, 0x0($sp)
/* 0510 */ jr     $ra
/* 0514 */ nop

# export 3
glabel LunaimarSpit_print
/* 0518 */ sw     $a0, 0x0($sp)
/* 051C */ sw     $a1, 0x4($sp)
/* 0520 */ sw     $a2, 0x8($sp)
/* 0524 */ sw     $a3, 0xC($sp)
/* 0528 */ jr     $ra
/* 052C */ nop

# export 4
glabel LunaimarSpit_free
/* 0530 */ lui    $gp, 0x0
/* 0534 */ ori    $gp, $gp, 0x0
/* 0538 */ nop
/* 053C */ addiu  $sp, $sp, -0x20
/* 0540 */ sw     $ra, 0x1C($sp)
/* 0544 */ sw     $gp, 0x18($sp)
/* 0548 */ sw     $a1, 0x24($sp)
/* 054C */ lw     $v0, 0xE0($a0)
/* 0550 */ beql   $v0, $zero, .L57C
/* 0554 */ lw     $ra, 0x1C($sp)
/* 0558 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 055C */ or     $a0, $v0, $zero
/* 0560 */ lw     $t6, 0x0($t6)
/* 0564 */ lw     $t7, 0x0($t6)
/* 0568 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 056C */ jalr   $t9
/* 0570 */ nop
/* 0574 */ lw     $gp, 0x18($sp)
/* 0578 */ lw     $ra, 0x1C($sp)
.L57C:
/* 057C */ addiu  $sp, $sp, 0x20
/* 0580 */ jr     $ra
/* 0584 */ nop

# export 5
glabel LunaimarSpit_getModelFlags
/* 0588 */ sw     $a0, 0x0($sp)
/* 058C */ or     $v0, $zero, $zero
/* 0590 */ jr     $ra
/* 0594 */ nop

# export 6
glabel LunaimarSpit_getStateSize
/* 0598 */ sw     $a0, 0x0($sp)
/* 059C */ sw     $a1, 0x4($sp)
/* 05A0 */ or     $v0, $zero, $zero
/* 05A4 */ jr     $ra
/* 05A8 */ nop

# on a hit: invisible, no more damage, 25 particles, sound, gone after 120 ticks
glabel LunaimarSpit_burst
/* 05AC */ lui    $gp, 0x0
/* 05B0 */ ori    $gp, $gp, 0x0
/* 05B4 */ nop
/* 05B8 */ addiu  $sp, $sp, -0x40
/* 05BC */ sw     $s0, 0x24($sp)
/* 05C0 */ or     $s0, $a0, $zero
/* 05C4 */ sw     $ra, 0x34($sp)
/* 05C8 */ sw     $gp, 0x30($sp)
/* 05CC */ sw     $s2, 0x2C($sp)
/* 05D0 */ sw     $s1, 0x28($sp)
/* 05D4 */ lw     $v0, 0x54($s0)
/* 05D8 */ addiu  $t6, $zero, 0x78
/* 05DC */ sb     $zero, 0x36($s0)
/* 05E0 */ sw     $t6, 0xDC($s0)
/* 05E4 */ lh     $t7, 0x58($v0)
/* 05E8 */ lw     $s2, GOT_gDLL_partfx($gp)
/* 05EC */ addiu  $s1, $sp, 0x3C
/* 05F0 */ andi   $t8, $t7, 0xFFFE
/* 05F4 */ sh     $t8, 0x58($v0)
/* 05F8 */ sw     $zero, 0x3C($sp)
.L5FC:
/* 05FC */ lw     $t0, 0x0($s2)
/* 0600 */ addiu  $t9, $zero, -0x1
/* 0604 */ sw     $t9, 0x10($sp)
/* 0608 */ sw     $s1, 0x14($sp)
/* 060C */ lw     $t1, 0x0($t0)
/* 0610 */ or     $a0, $s0, $zero
/* 0614 */ addiu  $a1, $zero, 0x715
/* 0618 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 061C */ or     $a2, $zero, $zero
/* 0620 */ addiu  $a3, $zero, 0x1
/* 0624 */ jalr   $t9
/* 0628 */ nop
/* 062C */ lw     $v0, 0x3C($sp)
/* 0630 */ lw     $gp, 0x30($sp)
/* 0634 */ addiu  $v0, $v0, 0x1
/* 0638 */ slti   $at, $v0, 0x19
/* 063C */ bnez   $at, .L5FC
/* 0640 */ sw     $v0, 0x3C($sp)
/* 0644 */ lw     $s1, GOT_gDLL_amsfx($gp)
/* 0648 */ sw     $zero, 0x10($sp)
/* 064C */ sw     $zero, 0x14($sp)
/* 0650 */ lw     $t2, 0x0($s1)
/* 0654 */ sw     $zero, 0x18($sp)
/* 0658 */ or     $a0, $s0, $zero
/* 065C */ lw     $t3, 0x0($t2)
/* 0660 */ addiu  $a1, $zero, 0xAAA
/* 0664 */ addiu  $a2, $zero, 0x7F
/* 0668 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 066C */ or     $a3, $zero, $zero
/* 0670 */ jalr   $t9
/* 0674 */ nop
/* 0678 */ lw     $v0, 0xE0($s0)
/* 067C */ lw     $gp, 0x30($sp)
/* 0680 */ beql   $v0, $zero, .L6A8
/* 0684 */ sw     $zero, 0xE0($s0)
/* 0688 */ lw     $t4, 0x0($s1)
/* 068C */ or     $a0, $v0, $zero
/* 0690 */ lw     $t5, 0x0($t4)
/* 0694 */ lw     $t9, 0x1C($t5)  # gDLL_amsfx[6]
/* 0698 */ jalr   $t9
/* 069C */ nop
/* 06A0 */ lw     $gp, 0x30($sp)
/* 06A4 */ sw     $zero, 0xE0($s0)
.L6A8:
/* 06A8 */ lw     $ra, 0x34($sp)
/* 06AC */ lw     $s0, 0x24($sp)
/* 06B0 */ lw     $s1, 0x28($sp)
/* 06B4 */ lw     $s2, 0x2C($sp)
/* 06B8 */ jr     $ra
/* 06BC */ addiu  $sp, $sp, 0x40

dll_rodata
ro_0:
    .word 0x3D8F5C29  # 0.07f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
