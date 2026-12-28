# DLL 521 (id 0x8138): SC_totempole (objects: SC_totempole)
# text 0x580, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   SC_totempole_ctor
dll_dtor   SC_totempole_dtor
dll_export SC_totempole_setup  # 0
dll_export SC_totempole_control  # 1
dll_export SC_totempole_update  # 2
dll_export SC_totempole_print  # 3
dll_export SC_totempole_free  # 4
dll_export SC_totempole_getModelFlags  # 5
dll_export SC_totempole_getStateSize  # 6
dll_header_end

dll_got
got_import objGetPlayer, 0x10
got_import sqrtf, 0x14
got_import gDLL_amseq2, 0x18
got_import gDLL_amsfx, 0x1C
got_import gDLL_newday, 0x20
got_import objGetHit, 0x24
got_import objDrawModel, 0x28
got_import objGetList, 0x2C
dll_gp_relocs
    .word SC_totempole_setup
    .word SC_totempole_control
    .word SC_totempole_print
    .word SC_totempole_free
    .word SC_totempole_findLevelControl
dll_data_relocs
dll_got_end

dll_text

glabel SC_totempole_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SC_totempole_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SC_totempole_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lui    $at, 0x43C8
/* 002C */ mtc1   $at, $f6
/* 0030 */ lwc1   $f4, 0x1C($a1)
/* 0034 */ lw     $v0, 0xB8($a0)
/* 0038 */ ori    $t2, $zero, 0xFFFF
/* 003C */ mul.s  $f8, $f4, $f6
/* 0040 */ trunc.w.s $f10, $f8
/* 0044 */ mfc1   $t7, $f10
/* 0048 */ nop
/* 004C */ sh     $t7, 0x4($v0)
/* 0050 */ lbu    $t8, 0x1A($a1)
/* 0054 */ sll    $t9, $t8, 8
/* 0058 */ sh     $t9, 0x0($a0)
/* 005C */ lbu    $t0, 0x1B($a1)
/* 0060 */ sb     $t0, 0xAD($a0)
/* 0064 */ lb     $v1, 0xAD($a0)
/* 0068 */ bltz   $v1, .L78
/* 006C */ slti   $at, $v1, 0x4
/* 0070 */ bnel   $at, $zero, .L80
/* 0074 */ sh     $t2, 0x0($v0)
.L78:
/* 0078 */ sb     $zero, 0xAD($a0)
/* 007C */ sh     $t2, 0x0($v0)
.L80:
/* 0080 */ sh     $t2, 0x2($v0)
/* 0084 */ sw     $zero, 0x8($v0)
/* 0088 */ sw     $zero, 0xC($v0)
/* 008C */ jr     $ra
/* 0090 */ nop

# export 1
glabel SC_totempole_control
/* 0094 */ lui    $gp, 0x0
/* 0098 */ ori    $gp, $gp, 0x0
/* 009C */ nop
/* 00A0 */ addiu  $sp, $sp, -0x60
/* 00A4 */ sw     $s1, 0x2C($sp)
/* 00A8 */ or     $s1, $a0, $zero
/* 00AC */ sw     $ra, 0x34($sp)
/* 00B0 */ sw     $gp, 0x30($sp)
/* 00B4 */ sw     $s0, 0x28($sp)
/* 00B8 */ lw     $t6, 0x4C($s1)
/* 00BC */ lw     $s0, 0xB8($s1)
/* 00C0 */ sw     $t6, 0x58($sp)
/* 00C4 */ lw     $t7, 0xC($s0)
/* 00C8 */ bnez   $t7, .LEC
/* 00CC */ nop
/* 00D0 */ lw     $t9, GOT_text($gp)
/* 00D4 */ or     $a0, $s1, $zero
/* 00D8 */ addiu  $t9, $t9, %lo(SC_totempole_findLevelControl)
/* 00DC */ jalr   $t9
/* 00E0 */ nop
/* 00E4 */ lw     $gp, 0x30($sp)
/* 00E8 */ sw     $v0, 0xC($s0)
.LEC:
/* 00EC */ lw     $t9, GOT_objGetPlayer($gp)
/* 00F0 */ jalr   $t9
/* 00F4 */ nop
/* 00F8 */ lwc1   $f4, 0xC($s1)
/* 00FC */ lwc1   $f6, 0xC($v0)
/* 0100 */ lwc1   $f8, 0x14($s1)
/* 0104 */ lwc1   $f10, 0x14($v0)
/* 0108 */ sub.s  $f0, $f4, $f6
/* 010C */ lw     $gp, 0x30($sp)
/* 0110 */ sub.s  $f2, $f8, $f10
/* 0114 */ mul.s  $f16, $f0, $f0
/* 0118 */ lw     $t9, GOT_sqrtf($gp)
/* 011C */ mul.s  $f18, $f2, $f2
/* 0120 */ jalr   $t9
/* 0124 */ add.s  $f12, $f16, $f18
/* 0128 */ cfc1   $t8, $31
/* 012C */ addiu  $t9, $zero, 0x1
/* 0130 */ ctc1   $t9, $31
/* 0134 */ lw     $gp, 0x30($sp)
/* 0138 */ lui    $at, 0x4F00
/* 013C */ cvt.w.s $f4, $f0
/* 0140 */ cfc1   $t9, $31
/* 0144 */ nop
/* 0148 */ andi   $t9, $t9, 0x78
/* 014C */ beql   $t9, $zero, .L19C
/* 0150 */ mfc1   $t9, $f4
/* 0154 */ mtc1   $at, $f4
/* 0158 */ addiu  $t9, $zero, 0x1
/* 015C */ sub.s  $f4, $f0, $f4
/* 0160 */ ctc1   $t9, $31
/* 0164 */ nop
/* 0168 */ cvt.w.s $f4, $f4
/* 016C */ cfc1   $t9, $31
/* 0170 */ nop
/* 0174 */ andi   $t9, $t9, 0x78
/* 0178 */ bnez   $t9, .L190
/* 017C */ nop
/* 0180 */ mfc1   $t9, $f4
/* 0184 */ lui    $at, 0x8000
/* 0188 */ b      .L1A8
/* 018C */ or     $t9, $t9, $at
.L190:
/* 0190 */ b      .L1A8
/* 0194 */ addiu  $t9, $zero, -0x1
/* 0198 */ mfc1   $t9, $f4
.L19C:
/* 019C */ nop
/* 01A0 */ bltz   $t9, .L190
/* 01A4 */ nop
.L1A8:
/* 01A8 */ lhu    $v0, 0x4($s0)
/* 01AC */ andi   $t0, $t9, 0xFFFF
/* 01B0 */ ctc1   $t8, $31
/* 01B4 */ slt    $at, $t0, $v0
/* 01B8 */ beqz   $at, .L278
/* 01BC */ sh     $t9, 0x0($s0)
/* 01C0 */ lhu    $t1, 0x2($s0)
/* 01C4 */ slt    $at, $t1, $v0
/* 01C8 */ bnel   $at, $zero, .L360
/* 01CC */ lw     $t3, 0x58($sp)
/* 01D0 */ lw     $a0, 0xC($s0)
/* 01D4 */ lw     $t2, 0x68($a0)
/* 01D8 */ lw     $t3, 0x0($t2)
/* 01DC */ lw     $t9, 0x24($t3)
/* 01E0 */ jalr   $t9
/* 01E4 */ nop
/* 01E8 */ bnez   $v0, .L220
/* 01EC */ lw     $gp, 0x30($sp)
/* 01F0 */ lw     $t4, GOT_gDLL_amseq2($gp)
/* 01F4 */ sw     $zero, 0x10($sp)
/* 01F8 */ or     $a0, $s1, $zero
/* 01FC */ lw     $t4, 0x0($t4)
/* 0200 */ addiu  $a1, $zero, 0xB4
/* 0204 */ or     $a2, $zero, $zero
/* 0208 */ lw     $t5, 0x0($t4)
/* 020C */ or     $a3, $zero, $zero
/* 0210 */ lw     $t9, 0x4($t5)  # gDLL_amseq2[0]
/* 0214 */ jalr   $t9
/* 0218 */ nop
/* 021C */ lw     $gp, 0x30($sp)
.L220:
/* 0220 */ lw     $t6, 0x58($sp)
/* 0224 */ lui    $at, 0x3
/* 0228 */ ori    $at, $at, 0xC5A
/* 022C */ lw     $t7, 0x14($t6)
/* 0230 */ bnel   $t7, $at, .L360
/* 0234 */ lw     $t3, 0x58($sp)
/* 0238 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 023C */ sw     $zero, 0x10($sp)
/* 0240 */ sw     $zero, 0x14($sp)
/* 0244 */ lw     $t8, 0x0($t8)
/* 0248 */ sw     $zero, 0x18($sp)
/* 024C */ or     $a0, $s1, $zero
/* 0250 */ lw     $t0, 0x0($t8)
/* 0254 */ addiu  $a1, $zero, 0x786
/* 0258 */ addiu  $a2, $zero, 0x7F
/* 025C */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0260 */ or     $a3, $zero, $zero
/* 0264 */ jalr   $t9
/* 0268 */ nop
/* 026C */ lw     $gp, 0x30($sp)
/* 0270 */ b      .L35C
/* 0274 */ sw     $v0, 0x8($s0)
.L278:
/* 0278 */ lhu    $t1, 0x2($s0)
/* 027C */ slt    $at, $t1, $v0
/* 0280 */ beql   $at, $zero, .L360
/* 0284 */ lw     $t3, 0x58($sp)
/* 0288 */ lw     $a0, 0xC($s0)
/* 028C */ lw     $t2, 0x68($a0)
/* 0290 */ lw     $t3, 0x0($t2)
/* 0294 */ lw     $t9, 0x24($t3)
/* 0298 */ jalr   $t9
/* 029C */ nop
/* 02A0 */ bnez   $v0, .L330
/* 02A4 */ lw     $gp, 0x30($sp)
/* 02A8 */ lw     $t4, GOT_gDLL_newday($gp)
/* 02AC */ addiu  $a0, $sp, 0x3C
/* 02B0 */ lw     $t4, 0x0($t4)
/* 02B4 */ lw     $t5, 0x0($t4)
/* 02B8 */ lw     $t9, 0x24($t5)  # gDLL_newday[8]
/* 02BC */ jalr   $t9
/* 02C0 */ nop
/* 02C4 */ beqz   $v0, .L300
/* 02C8 */ lw     $gp, 0x30($sp)
/* 02CC */ lw     $t6, GOT_gDLL_amseq2($gp)
/* 02D0 */ sw     $zero, 0x10($sp)
/* 02D4 */ or     $a0, $s1, $zero
/* 02D8 */ lw     $t6, 0x0($t6)
/* 02DC */ addiu  $a1, $zero, 0xEC
/* 02E0 */ or     $a2, $zero, $zero
/* 02E4 */ lw     $t7, 0x0($t6)
/* 02E8 */ or     $a3, $zero, $zero
/* 02EC */ lw     $t9, 0x4($t7)  # gDLL_amseq2[0]
/* 02F0 */ jalr   $t9
/* 02F4 */ nop
/* 02F8 */ b      .L330
/* 02FC */ lw     $gp, 0x30($sp)
.L300:
/* 0300 */ lw     $t8, GOT_gDLL_amseq2($gp)
/* 0304 */ sw     $zero, 0x10($sp)
/* 0308 */ or     $a0, $s1, $zero
/* 030C */ lw     $t8, 0x0($t8)
/* 0310 */ addiu  $a1, $zero, 0x12
/* 0314 */ or     $a2, $zero, $zero
/* 0318 */ lw     $t0, 0x0($t8)
/* 031C */ or     $a3, $zero, $zero
/* 0320 */ lw     $t9, 0x4($t0)  # gDLL_amseq2[0]
/* 0324 */ jalr   $t9
/* 0328 */ nop
/* 032C */ lw     $gp, 0x30($sp)
.L330:
/* 0330 */ lw     $a0, 0x8($s0)
/* 0334 */ beql   $a0, $zero, .L360
/* 0338 */ lw     $t3, 0x58($sp)
/* 033C */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0340 */ lw     $t1, 0x0($t1)
/* 0344 */ lw     $t2, 0x0($t1)
/* 0348 */ lw     $t9, 0x1C($t2)  # gDLL_amsfx[6]
/* 034C */ jalr   $t9
/* 0350 */ nop
/* 0354 */ lw     $gp, 0x30($sp)
/* 0358 */ sw     $zero, 0x8($s0)
.L35C:
/* 035C */ lw     $t3, 0x58($sp)
.L360:
/* 0360 */ lui    $at, 0x3
/* 0364 */ ori    $at, $at, 0xC5A
/* 0368 */ lw     $t4, 0x14($t3)
/* 036C */ or     $a0, $s1, $zero
/* 0370 */ bnel   $t4, $at, .L3C4
/* 0374 */ lhu    $t0, 0x0($s0)
/* 0378 */ lw     $t9, GOT_objGetHit($gp)
/* 037C */ addiu  $a1, $sp, 0x48
/* 0380 */ addiu  $a2, $sp, 0x54
/* 0384 */ jalr   $t9
/* 0388 */ addiu  $a3, $sp, 0x50
/* 038C */ beqz   $v0, .L3B4
/* 0390 */ lw     $gp, 0x30($sp)
/* 0394 */ lw     $a0, 0xC($s0)
/* 0398 */ addiu  $a1, $zero, 0x1
/* 039C */ lw     $t5, 0x68($a0)
/* 03A0 */ lw     $t6, 0x0($t5)
/* 03A4 */ lw     $t9, 0x20($t6)
/* 03A8 */ jalr   $t9
/* 03AC */ nop
/* 03B0 */ lw     $gp, 0x30($sp)
.L3B4:
/* 03B4 */ lh     $t7, 0x0($s1)
/* 03B8 */ addiu  $t8, $t7, 0xB6
/* 03BC */ sh     $t8, 0x0($s1)
/* 03C0 */ lhu    $t0, 0x0($s0)
.L3C4:
/* 03C4 */ sh     $t0, 0x2($s0)
/* 03C8 */ lw     $ra, 0x34($sp)
/* 03CC */ lw     $s0, 0x28($sp)
/* 03D0 */ lw     $s1, 0x2C($sp)
/* 03D4 */ jr     $ra
/* 03D8 */ addiu  $sp, $sp, 0x60

# export 2
glabel SC_totempole_update
/* 03DC */ sw     $a0, 0x0($sp)
/* 03E0 */ jr     $ra
/* 03E4 */ nop

# export 3
glabel SC_totempole_print
/* 03E8 */ lui    $gp, 0x0
/* 03EC */ ori    $gp, $gp, 0x0
/* 03F0 */ nop
/* 03F4 */ addiu  $sp, $sp, -0x28
/* 03F8 */ sw     $ra, 0x24($sp)
/* 03FC */ sw     $gp, 0x20($sp)
/* 0400 */ lb     $t6, 0x3F($sp)
/* 0404 */ lw     $t7, 0x38($sp)
/* 0408 */ lui    $at, 0x3F80
/* 040C */ beql   $t6, $zero, .L430
/* 0410 */ lw     $ra, 0x24($sp)
/* 0414 */ lw     $t9, GOT_objDrawModel($gp)
/* 0418 */ mtc1   $at, $f18
/* 041C */ sw     $t7, 0x10($sp)
/* 0420 */ jalr   $t9
/* 0424 */ swc1   $f18, 0x14($sp)
/* 0428 */ lw     $gp, 0x20($sp)
/* 042C */ lw     $ra, 0x24($sp)
.L430:
/* 0430 */ addiu  $sp, $sp, 0x28
/* 0434 */ jr     $ra
/* 0438 */ nop

# export 4
glabel SC_totempole_free
/* 043C */ lui    $gp, 0x0
/* 0440 */ ori    $gp, $gp, 0x0
/* 0444 */ nop
/* 0448 */ addiu  $sp, $sp, -0x28
/* 044C */ sw     $ra, 0x1C($sp)
/* 0450 */ sw     $gp, 0x18($sp)
/* 0454 */ sw     $a1, 0x2C($sp)
/* 0458 */ lw     $v0, 0xB8($a0)
/* 045C */ lw     $a1, 0x8($v0)
/* 0460 */ beql   $a1, $zero, .L498
/* 0464 */ lw     $ra, 0x1C($sp)
/* 0468 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 046C */ sw     $v0, 0x24($sp)
/* 0470 */ or     $a0, $a1, $zero
/* 0474 */ lw     $t6, 0x0($t6)
/* 0478 */ lw     $t7, 0x0($t6)
/* 047C */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 0480 */ jalr   $t9
/* 0484 */ nop
/* 0488 */ lw     $v0, 0x24($sp)
/* 048C */ lw     $gp, 0x18($sp)
/* 0490 */ sw     $zero, 0x8($v0)
/* 0494 */ lw     $ra, 0x1C($sp)
.L498:
/* 0498 */ addiu  $sp, $sp, 0x28
/* 049C */ jr     $ra
/* 04A0 */ nop

# export 5
glabel SC_totempole_getModelFlags
/* 04A4 */ sw     $a0, 0x0($sp)
/* 04A8 */ or     $v0, $zero, $zero
/* 04AC */ jr     $ra
/* 04B0 */ nop

# export 6
glabel SC_totempole_getStateSize
/* 04B4 */ sw     $a0, 0x0($sp)
/* 04B8 */ sw     $a1, 0x4($sp)
/* 04BC */ addiu  $v0, $zero, 0x10
/* 04C0 */ jr     $ra
/* 04C4 */ nop

# Finds the SC_levelcontrol object.
glabel SC_totempole_findLevelControl
/* 04C8 */ lui    $gp, 0x0
/* 04CC */ ori    $gp, $gp, 0x0
/* 04D0 */ nop
/* 04D4 */ addiu  $sp, $sp, -0x38
/* 04D8 */ sw     $ra, 0x1C($sp)
/* 04DC */ sw     $gp, 0x18($sp)
/* 04E0 */ or     $a3, $a0, $zero
/* 04E4 */ lw     $t9, GOT_objGetList($gp)
/* 04E8 */ addiu  $a0, $sp, 0x30
/* 04EC */ addiu  $a1, $sp, 0x2C
/* 04F0 */ jalr   $t9
/* 04F4 */ sw     $a3, 0x38($sp)
/* 04F8 */ lw     $a0, 0x30($sp)
/* 04FC */ lw     $t6, 0x2C($sp)
/* 0500 */ lw     $gp, 0x18($sp)
/* 0504 */ lw     $a3, 0x38($sp)
/* 0508 */ slt    $at, $a0, $t6
/* 050C */ beqz   $at, .L560
/* 0510 */ or     $t0, $v0, $zero
/* 0514 */ sll    $a1, $a0, 2
/* 0518 */ addu   $v1, $v0, $a1
/* 051C */ addiu  $a2, $zero, 0x282
.L520:
/* 0520 */ lw     $a0, 0x0($v1)
/* 0524 */ addiu  $v1, $v1, 0x4
/* 0528 */ beql   $a3, $a0, .L548
/* 052C */ lw     $a0, 0x30($sp)
/* 0530 */ lh     $t7, 0x46($a0)
/* 0534 */ bne    $a2, $t7, .L544
/* 0538 */ addu   $t8, $t0, $a1
/* 053C */ b      .L564
/* 0540 */ lw     $v0, 0x0($t8)
.L544:
/* 0544 */ lw     $a0, 0x30($sp)
.L548:
/* 0548 */ lw     $t9, 0x2C($sp)
/* 054C */ addiu  $a1, $a1, 0x4
/* 0550 */ addiu  $a0, $a0, 0x1
/* 0554 */ slt    $at, $a0, $t9
/* 0558 */ bnez   $at, .L520
/* 055C */ sw     $a0, 0x30($sp)
.L560:
/* 0560 */ or     $v0, $zero, $zero
.L564:
/* 0564 */ lw     $ra, 0x1C($sp)
/* 0568 */ addiu  $sp, $sp, 0x38
/* 056C */ jr     $ra
/* 0570 */ nop
/* 0574 */ nop
/* 0578 */ nop
/* 057C */ nop
