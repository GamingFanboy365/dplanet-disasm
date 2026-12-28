# DLL 90 (id 0x5A): camstatic (camera mode: stands at a camera object)
# text 0xD50, rodata 0x20, data 0x0, bss 0x10
.include "dll.inc"

dll_header 4, 1, 0
dll_ctor   camstatic_ctor
dll_dtor   camstatic_dtor
dll_export camStaticStart  # 0
dll_export camStaticUpdate  # 1
dll_export camStaticEnd  # 2
dll_export camStaticEmptySetValues  # 3
dll_header_end

dll_got
got_import mmAlloc, 0x10
got_import arctan2f, 0x14
got_import sqrtf, 0x18
got_import gDLL_camcontrol, 0x1C
got_import D_8008C950, 0x20
got_import mmFree, 0x24
got_import curveEvalHermite, 0x28
got_import D_8008C958, 0x2C
got_import curveEvalLinear, 0x30
got_import objGetGroup, 0x34
dll_gp_relocs
    .word camStaticStart
    .word camStaticUpdate
    .word camStaticEnd
    .word camStaticStartFlight
    .word camStaticFly
    .word camStaticFind
dll_data_relocs
dll_got_end

dll_text

glabel camstatic_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel camstatic_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Finds the camera object with a number.
# export 0
glabel camStaticStart
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x50
/* 0028 */ sw     $s1, 0x24($sp)
/* 002C */ or     $s1, $a0, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $s0, 0x20($sp)
/* 003C */ sw     $a1, 0x54($sp)
/* 0040 */ sw     $a2, 0x58($sp)
/* 0044 */ lw     $t9, GOT_mmAlloc($gp)
/* 0048 */ lw     $s0, 0xA0($s1)
/* 004C */ addiu  $a0, $zero, 0xF8
/* 0050 */ addiu  $a1, $zero, 0xF
/* 0054 */ jalr   $t9
/* 0058 */ or     $a2, $zero, $zero
/* 005C */ lw     $gp, 0x28($sp)
/* 0060 */ addiu  $t6, $zero, 0x1
/* 0064 */ addiu  $t1, $zero, 0x12
/* 0068 */ lw     $a1, GOT_bss($gp)
/* 006C */ addiu  $a1, $a1, %lo(bss_0)
/* 0070 */ sw     $v0, 0x0($a1)
/* 0074 */ sb     $t6, 0xF4($v0)
/* 0078 */ lw     $t8, 0x0($a1)
/* 007C */ sb     $zero, 0xF5($t8)
/* 0080 */ lw     $t9, 0x58($sp)
/* 0084 */ lw     $a2, 0x14($s0)
/* 0088 */ lwc1   $f14, 0x10($s0)
/* 008C */ lw     $a3, 0x0($t9)
/* 0090 */ lw     $t9, GOT_text($gp)
/* 0094 */ lwc1   $f12, 0xC($s0)
/* 0098 */ sw     $t1, 0x10($sp)
/* 009C */ addiu  $t9, $t9, %lo(camStaticFind)
/* 00A0 */ jalr   $t9
/* 00A4 */ nop
/* 00A8 */ lw     $gp, 0x28($sp)
/* 00AC */ or     $t0, $v0, $zero
/* 00B0 */ lw     $a1, GOT_bss($gp)
/* 00B4 */ bnez   $v0, .LCC
/* 00B8 */ addiu  $a1, $a1, %lo(bss_0)
/* 00BC */ lw     $t3, 0x0($a1)
/* 00C0 */ addiu  $t2, $zero, 0x1
/* 00C4 */ b      .L264
/* 00C8 */ sb     $t2, 0xF5($t3)
.LCC:
/* 00CC */ lw     $t4, 0x0($a1)
/* 00D0 */ sw     $v0, 0x0($t4)
/* 00D4 */ lwc1   $f6, 0x18($s0)
/* 00D8 */ lwc1   $f4, 0x18($v0)
/* 00DC */ lw     $v1, 0x4C($v0)
/* 00E0 */ sub.s  $f8, $f4, $f6
/* 00E4 */ swc1   $f8, 0x44($sp)
/* 00E8 */ lwc1   $f16, 0x1C($s0)
/* 00EC */ lwc1   $f10, 0x1C($v0)
/* 00F0 */ lwc1   $f12, 0x44($sp)
/* 00F4 */ sub.s  $f18, $f10, $f16
/* 00F8 */ swc1   $f18, 0x40($sp)
/* 00FC */ lbu    $a0, 0x1B($v1)
/* 0100 */ lwc1   $f6, 0x20($s0)
/* 0104 */ lwc1   $f4, 0x20($v0)
/* 0108 */ andi   $t5, $a0, 0x1
/* 010C */ beqz   $t5, .L150
/* 0110 */ sub.s  $f14, $f4, $f6
/* 0114 */ lw     $t9, GOT_arctan2f($gp)
/* 0118 */ sw     $v1, 0x48($sp)
/* 011C */ sw     $t0, 0x4C($sp)
/* 0120 */ jalr   $t9
/* 0124 */ swc1   $f14, 0x3C($sp)
/* 0128 */ ori    $t6, $zero, 0x8000
/* 012C */ lw     $v1, 0x48($sp)
/* 0130 */ subu   $a2, $t6, $v0
/* 0134 */ sll    $t7, $a2, 16
/* 0138 */ sra    $a2, $t7, 16
/* 013C */ lw     $gp, 0x28($sp)
/* 0140 */ lw     $t0, 0x4C($sp)
/* 0144 */ lwc1   $f14, 0x3C($sp)
/* 0148 */ b      .L164
/* 014C */ lbu    $a0, 0x1B($v1)
.L150:
/* 0150 */ lh     $a2, 0x1C($v1)
/* 0154 */ ori    $at, $zero, 0x8000
/* 0158 */ addu   $a2, $a2, $at
/* 015C */ sll    $t9, $a2, 16
/* 0160 */ sra    $a2, $t9, 16
.L164:
/* 0164 */ andi   $t2, $a0, 0x2
/* 0168 */ beqz   $t2, .L1D0
/* 016C */ lwc1   $f8, 0x44($sp)
/* 0170 */ mul.s  $f10, $f8, $f8
/* 0174 */ lw     $t9, GOT_sqrtf($gp)
/* 0178 */ sw     $v1, 0x48($sp)
/* 017C */ mul.s  $f16, $f14, $f14
/* 0180 */ sh     $a2, 0x36($sp)
/* 0184 */ sw     $t0, 0x4C($sp)
/* 0188 */ jalr   $t9
/* 018C */ add.s  $f12, $f10, $f16
/* 0190 */ lw     $gp, 0x28($sp)
/* 0194 */ lwc1   $f12, 0x40($sp)
/* 0198 */ mov.s  $f14, $f0
/* 019C */ lw     $t9, GOT_arctan2f($gp)
/* 01A0 */ jalr   $t9
/* 01A4 */ nop
/* 01A8 */ lw     $v1, 0x48($sp)
/* 01AC */ lw     $gp, 0x28($sp)
/* 01B0 */ lh     $a2, 0x36($sp)
/* 01B4 */ lh     $t5, 0x1E($v1)
/* 01B8 */ lw     $t0, 0x4C($sp)
/* 01BC */ lbu    $a0, 0x1B($v1)
/* 01C0 */ subu   $a3, $v0, $t5
/* 01C4 */ sll    $t6, $a3, 16
/* 01C8 */ b      .L1D4
/* 01CC */ sra    $a3, $t6, 16
.L1D0:
/* 01D0 */ lh     $a3, 0x1E($v1)
.L1D4:
/* 01D4 */ andi   $t8, $a0, 0x4
/* 01D8 */ beqz   $t8, .L1E8
/* 01DC */ lw     $t1, 0x58($sp)
/* 01E0 */ b      .L1EC
/* 01E4 */ lh     $v0, 0x4($s0)
.L1E8:
/* 01E8 */ lh     $v0, 0x20($v1)
.L1EC:
/* 01EC */ lbu    $t9, 0x1A($v1)
/* 01F0 */ lui    $at, 0x4F80
/* 01F4 */ or     $a0, $s1, $zero
/* 01F8 */ mtc1   $t9, $f18
/* 01FC */ bgez   $t9, .L210
/* 0200 */ cvt.s.w $f0, $f18
/* 0204 */ mtc1   $at, $f4
/* 0208 */ nop
/* 020C */ add.s  $f0, $f0, $f4
.L210:
/* 0210 */ lbu    $t2, 0x4($t1)
/* 0214 */ bnel   $t2, $zero, .L240
/* 0218 */ lwc1   $f6, 0x18($t0)
/* 021C */ lw     $t9, GOT_text($gp)
/* 0220 */ addiu  $a1, $t0, 0x18
/* 0224 */ sw     $v0, 0x10($sp)
/* 0228 */ addiu  $t9, $t9, %lo(camStaticStartFlight)
/* 022C */ jalr   $t9
/* 0230 */ swc1   $f0, 0x14($sp)
/* 0234 */ b      .L264
/* 0238 */ lw     $gp, 0x28($sp)
/* 023C */ lwc1   $f6, 0x18($t0)
.L240:
/* 0240 */ swc1   $f6, 0xC($s1)
/* 0244 */ lwc1   $f8, 0x1C($t0)
/* 0248 */ swc1   $f8, 0x10($s1)
/* 024C */ lwc1   $f10, 0x20($t0)
/* 0250 */ sh     $a2, 0x0($s1)
/* 0254 */ sh     $a3, 0x2($s1)
/* 0258 */ sh     $v0, 0x4($s1)
/* 025C */ swc1   $f0, 0xB0($s1)
/* 0260 */ swc1   $f10, 0x14($s1)
.L264:
/* 0264 */ lw     $ra, 0x2C($sp)
/* 0268 */ lw     $s0, 0x20($sp)
/* 026C */ lw     $s1, 0x24($sp)
/* 0270 */ jr     $ra
/* 0274 */ addiu  $sp, $sp, 0x50

# Per frame: stands at the camera object; can turn to the player.
# export 1
glabel camStaticUpdate
/* 0278 */ lui    $gp, 0x0
/* 027C */ ori    $gp, $gp, 0x0
/* 0280 */ nop
/* 0284 */ lw     $v1, GOT_bss($gp)
/* 0288 */ addiu  $sp, $sp, -0x50
/* 028C */ sw     $ra, 0x2C($sp)
/* 0290 */ sw     $gp, 0x28($sp)
/* 0294 */ or     $a3, $a0, $zero
/* 0298 */ addiu  $v1, $v1, %lo(bss_0)
/* 029C */ lw     $v0, 0x0($v1)
/* 02A0 */ lbu    $t6, 0xF5($v0)
/* 02A4 */ beql   $t6, $zero, .L2F0
/* 02A8 */ lw     $t1, 0x0($v0)
/* 02AC */ lw     $t8, GOT_gDLL_camcontrol($gp)
/* 02B0 */ addiu  $t7, $zero, 0xFF
/* 02B4 */ sw     $t7, 0x18($sp)
/* 02B8 */ lw     $t8, 0x0($t8)
/* 02BC */ sw     $zero, 0x10($sp)
/* 02C0 */ sw     $zero, 0x14($sp)
/* 02C4 */ lw     $t9, 0x0($t8)
/* 02C8 */ addiu  $a0, $zero, 0x54
/* 02CC */ or     $a1, $zero, $zero
/* 02D0 */ lw     $t9, 0x1C($t9)  # gDLL_camcontrol[6]
/* 02D4 */ addiu  $a2, $zero, 0x1
/* 02D8 */ or     $a3, $zero, $zero
/* 02DC */ jalr   $t9
/* 02E0 */ nop
/* 02E4 */ b      .L574
/* 02E8 */ lw     $gp, 0x28($sp)
/* 02EC */ lw     $t1, 0x0($v0)
.L2F0:
/* 02F0 */ lw     $t0, 0xA0($a3)
/* 02F4 */ lw     $a2, 0x4C($t1)
/* 02F8 */ lbu    $a0, 0x1B($a2)
/* 02FC */ andi   $t2, $a0, 0x1
/* 0300 */ bnel   $t2, $zero, .L320
/* 0304 */ andi   $t5, $a0, 0x2
/* 0308 */ lh     $t3, 0x1C($a2)
/* 030C */ ori    $at, $zero, 0x8000
/* 0310 */ addu   $t4, $t3, $at
/* 0314 */ sh     $t4, 0x0($a3)
/* 0318 */ lbu    $a0, 0x1B($a2)
/* 031C */ andi   $t5, $a0, 0x2
.L320:
/* 0320 */ bnez   $t5, .L334
/* 0324 */ lui    $at, 0x4F80
/* 0328 */ lh     $t6, 0x1E($a2)
/* 032C */ sh     $t6, 0x2($a3)
/* 0330 */ lbu    $a0, 0x1B($a2)
.L334:
/* 0334 */ andi   $t7, $a0, 0x4
/* 0338 */ bnez   $t7, .L348
/* 033C */ or     $a0, $a3, $zero
/* 0340 */ lh     $t8, 0x20($a2)
/* 0344 */ sh     $t8, 0x4($a3)
.L348:
/* 0348 */ lw     $t9, 0x0($v1)
/* 034C */ lw     $t1, 0x0($t9)
/* 0350 */ lwc1   $f4, 0x18($t1)
/* 0354 */ swc1   $f4, 0xC($a3)
/* 0358 */ lw     $t2, 0x0($v1)
/* 035C */ lw     $t3, 0x0($t2)
/* 0360 */ lwc1   $f6, 0x1C($t3)
/* 0364 */ swc1   $f6, 0x10($a3)
/* 0368 */ lw     $t4, 0x0($v1)
/* 036C */ lw     $t5, 0x0($t4)
/* 0370 */ lwc1   $f8, 0x20($t5)
/* 0374 */ swc1   $f8, 0x14($a3)
/* 0378 */ lbu    $t6, 0x1A($a2)
/* 037C */ mtc1   $t6, $f10
/* 0380 */ bgez   $t6, .L394
/* 0384 */ cvt.s.w $f16, $f10
/* 0388 */ mtc1   $at, $f18
/* 038C */ nop
/* 0390 */ add.s  $f16, $f16, $f18
.L394:
/* 0394 */ swc1   $f16, 0xB0($a3)
/* 0398 */ lw     $t7, 0x0($v1)
/* 039C */ lbu    $t8, 0xF4($t7)
/* 03A0 */ bnel   $t8, $zero, .L3F0
/* 03A4 */ lwc1   $f4, 0xC($a3)
/* 03A8 */ lw     $t9, GOT_text($gp)
/* 03AC */ lbu    $a1, 0x1B($a2)
/* 03B0 */ sw     $t0, 0x34($sp)
/* 03B4 */ addiu  $t9, $t9, %lo(camStaticFly)
/* 03B8 */ sw     $a3, 0x50($sp)
/* 03BC */ jalr   $t9
/* 03C0 */ sw     $a2, 0x4C($sp)
/* 03C4 */ lw     $gp, 0x28($sp)
/* 03C8 */ lw     $a2, 0x4C($sp)
/* 03CC */ lw     $a3, 0x50($sp)
/* 03D0 */ lw     $v1, GOT_bss($gp)
/* 03D4 */ lw     $t0, 0x34($sp)
/* 03D8 */ beqz   $v0, .L3EC
/* 03DC */ addiu  $v1, $v1, %lo(bss_0)
/* 03E0 */ lw     $t1, 0x0($v1)
/* 03E4 */ addiu  $t9, $zero, 0x1
/* 03E8 */ sb     $t9, 0xF4($t1)
.L3EC:
/* 03EC */ lwc1   $f4, 0xC($a3)
.L3F0:
/* 03F0 */ lwc1   $f6, 0x18($t0)
/* 03F4 */ sub.s  $f8, $f4, $f6
/* 03F8 */ swc1   $f8, 0x40($sp)
/* 03FC */ lwc1   $f18, 0x1C($t0)
/* 0400 */ lwc1   $f10, 0x10($a3)
/* 0404 */ lwc1   $f12, 0x40($sp)
/* 0408 */ sub.s  $f16, $f10, $f18
/* 040C */ swc1   $f16, 0x3C($sp)
/* 0410 */ lbu    $a0, 0x1B($a2)
/* 0414 */ lwc1   $f6, 0x20($t0)
/* 0418 */ lwc1   $f4, 0x14($a3)
/* 041C */ andi   $t2, $a0, 0x1
/* 0420 */ beqz   $t2, .L464
/* 0424 */ sub.s  $f14, $f4, $f6
/* 0428 */ lw     $t9, GOT_arctan2f($gp)
/* 042C */ sw     $a2, 0x4C($sp)
/* 0430 */ sw     $a3, 0x50($sp)
/* 0434 */ sw     $t0, 0x34($sp)
/* 0438 */ jalr   $t9
/* 043C */ swc1   $f14, 0x38($sp)
/* 0440 */ lw     $a3, 0x50($sp)
/* 0444 */ lw     $a2, 0x4C($sp)
/* 0448 */ ori    $t3, $zero, 0x8000
/* 044C */ subu   $t4, $t3, $v0
/* 0450 */ lw     $gp, 0x28($sp)
/* 0454 */ lw     $t0, 0x34($sp)
/* 0458 */ lwc1   $f14, 0x38($sp)
/* 045C */ sh     $t4, 0x0($a3)
/* 0460 */ lbu    $a0, 0x1B($a2)
.L464:
/* 0464 */ andi   $t5, $a0, 0x2
/* 0468 */ beqz   $t5, .L514
/* 046C */ lwc1   $f8, 0x40($sp)
/* 0470 */ mul.s  $f10, $f8, $f8
/* 0474 */ lw     $t9, GOT_sqrtf($gp)
/* 0478 */ sw     $a2, 0x4C($sp)
/* 047C */ mul.s  $f18, $f14, $f14
/* 0480 */ sw     $a3, 0x50($sp)
/* 0484 */ sw     $t0, 0x34($sp)
/* 0488 */ jalr   $t9
/* 048C */ add.s  $f12, $f10, $f18
/* 0490 */ lw     $gp, 0x28($sp)
/* 0494 */ lwc1   $f12, 0x3C($sp)
/* 0498 */ mov.s  $f14, $f0
/* 049C */ lw     $t9, GOT_arctan2f($gp)
/* 04A0 */ jalr   $t9
/* 04A4 */ nop
/* 04A8 */ lw     $a2, 0x4C($sp)
/* 04AC */ lw     $a3, 0x50($sp)
/* 04B0 */ ori    $at, $zero, 0x8001
/* 04B4 */ lh     $t6, 0x1E($a2)
/* 04B8 */ lh     $a1, 0x2($a3)
/* 04BC */ lw     $gp, 0x28($sp)
/* 04C0 */ subu   $t7, $v0, $t6
/* 04C4 */ andi   $t8, $a1, 0xFFFF
/* 04C8 */ subu   $v1, $t7, $t8
/* 04CC */ slt    $at, $v1, $at
/* 04D0 */ bnez   $at, .L4E4
/* 04D4 */ lw     $t0, 0x34($sp)
/* 04D8 */ lui    $at, 0xFFFF
/* 04DC */ ori    $at, $at, 0x1
/* 04E0 */ addu   $v1, $v1, $at
.L4E4:
/* 04E4 */ slti   $at, $v1, -0x8000
/* 04E8 */ beqz   $at, .L4F4
/* 04EC */ ori    $at, $zero, 0xFFFF
/* 04F0 */ addu   $v1, $v1, $at
.L4F4:
/* 04F4 */ lw     $t9, GOT_D_8008C950($gp)
/* 04F8 */ lbu    $t9, 0x0($t9)
/* 04FC */ multu  $v1, $t9
/* 0500 */ mflo   $t1
/* 0504 */ sra    $t2, $t1, 3
/* 0508 */ addu   $t3, $a1, $t2
/* 050C */ sh     $t3, 0x2($a3)
/* 0510 */ lbu    $a0, 0x1B($a2)
.L514:
/* 0514 */ andi   $t4, $a0, 0x4
/* 0518 */ beql   $t4, $zero, .L578
/* 051C */ lw     $ra, 0x2C($sp)
/* 0520 */ lh     $t5, 0x4($t0)
/* 0524 */ lh     $v1, 0x4($a3)
/* 0528 */ ori    $at, $zero, 0x8001
/* 052C */ andi   $t6, $t5, 0xFFFF
/* 0530 */ subu   $v0, $v1, $t6
/* 0534 */ slt    $at, $v0, $at
/* 0538 */ bnez   $at, .L548
/* 053C */ lui    $at, 0xFFFF
/* 0540 */ ori    $at, $at, 0x1
/* 0544 */ addu   $v0, $v0, $at
.L548:
/* 0548 */ slti   $at, $v0, -0x8000
/* 054C */ beqz   $at, .L558
/* 0550 */ ori    $at, $zero, 0xFFFF
/* 0554 */ addu   $v0, $v0, $at
.L558:
/* 0558 */ lw     $t7, GOT_D_8008C950($gp)
/* 055C */ lbu    $t7, 0x0($t7)
/* 0560 */ multu  $v0, $t7
/* 0564 */ mflo   $t8
/* 0568 */ sra    $t9, $t8, 3
/* 056C */ addu   $t1, $v1, $t9
/* 0570 */ sh     $t1, 0x4($a3)
.L574:
/* 0574 */ lw     $ra, 0x2C($sp)
.L578:
/* 0578 */ addiu  $sp, $sp, 0x50
/* 057C */ jr     $ra
/* 0580 */ nop

# Frees the record.
# export 2
glabel camStaticEnd
/* 0584 */ lui    $gp, 0x0
/* 0588 */ ori    $gp, $gp, 0x0
/* 058C */ nop
/* 0590 */ addiu  $sp, $sp, -0x20
/* 0594 */ sw     $ra, 0x1C($sp)
/* 0598 */ sw     $gp, 0x18($sp)
/* 059C */ sw     $a0, 0x20($sp)
/* 05A0 */ lw     $t9, GOT_mmFree($gp)
/* 05A4 */ lw     $a0, GOT_bss($gp)
/* 05A8 */ jalr   $t9
/* 05AC */ lw     $a0, %lo(bss_0)($a0)
/* 05B0 */ lw     $gp, 0x18($sp)
/* 05B4 */ lw     $ra, 0x1C($sp)
/* 05B8 */ addiu  $sp, $sp, 0x20
/* 05BC */ jr     $ra
/* 05C0 */ nop

# export 3 (values from camcontrolCallExport3): does nothing
# export 3
glabel camStaticEmptySetValues
/* 05C4 */ sw     $a0, 0x0($sp)
/* 05C8 */ sw     $a1, 0x4($sp)
/* 05CC */ jr     $ra
/* 05D0 */ nop

# Starts a flight to the camera object.
glabel camStaticStartFlight
/* 05D4 */ lui    $gp, 0x0
/* 05D8 */ ori    $gp, $gp, 0x0
/* 05DC */ nop
/* 05E0 */ lw     $v0, GOT_bss($gp)
/* 05E4 */ addiu  $sp, $sp, -0x28
/* 05E8 */ sw     $ra, 0x24($sp)
/* 05EC */ sw     $gp, 0x20($sp)
/* 05F0 */ addiu  $v0, $v0, %lo(bss_0)
/* 05F4 */ lw     $t6, 0x0($v0)
/* 05F8 */ sb     $zero, 0xF4($t6)
/* 05FC */ lw     $t7, 0x0($v0)
/* 0600 */ lwc1   $f4, 0xC($a0)
/* 0604 */ swc1   $f4, 0x8($t7)
/* 0608 */ lw     $t8, 0x0($v0)
/* 060C */ lwc1   $f6, 0x10($a0)
/* 0610 */ swc1   $f6, 0x10($t8)
/* 0614 */ lw     $t9, 0x0($v0)
/* 0618 */ lwc1   $f8, 0x14($a0)
/* 061C */ swc1   $f8, 0x18($t9)
/* 0620 */ lh     $t0, 0x0($a0)
/* 0624 */ lw     $t1, 0x0($v0)
/* 0628 */ mtc1   $t0, $f10
/* 062C */ nop
/* 0630 */ cvt.s.w $f16, $f10
/* 0634 */ swc1   $f16, 0x20($t1)
/* 0638 */ lh     $t2, 0x2($a0)
/* 063C */ lw     $t3, 0x0($v0)
/* 0640 */ mtc1   $t2, $f18
/* 0644 */ nop
/* 0648 */ cvt.s.w $f4, $f18
/* 064C */ swc1   $f4, 0x28($t3)
/* 0650 */ lh     $t4, 0x4($a0)
/* 0654 */ lw     $t5, 0x0($v0)
/* 0658 */ mtc1   $t4, $f6
/* 065C */ nop
/* 0660 */ cvt.s.w $f8, $f6
/* 0664 */ mtc1   $a2, $f6
/* 0668 */ swc1   $f8, 0x30($t5)
/* 066C */ lw     $t6, 0x0($v0)
/* 0670 */ lwc1   $f10, 0xB0($a0)
/* 0674 */ cvt.s.w $f8, $f6
/* 0678 */ swc1   $f10, 0x38($t6)
/* 067C */ lw     $t7, 0x0($v0)
/* 0680 */ lwc1   $f16, 0x0($a1)
/* 0684 */ mtc1   $a3, $f10
/* 0688 */ swc1   $f16, 0xC($t7)
/* 068C */ lw     $t8, 0x0($v0)
/* 0690 */ lwc1   $f18, 0x4($a1)
/* 0694 */ cvt.s.w $f16, $f10
/* 0698 */ swc1   $f18, 0x14($t8)
/* 069C */ lw     $t9, 0x0($v0)
/* 06A0 */ lwc1   $f4, 0x8($a1)
/* 06A4 */ swc1   $f4, 0x1C($t9)
/* 06A8 */ lw     $t0, 0x0($v0)
/* 06AC */ swc1   $f8, 0x24($t0)
/* 06B0 */ lw     $t1, 0x0($v0)
/* 06B4 */ mtc1   $zero, $f8
/* 06B8 */ swc1   $f16, 0x2C($t1)
/* 06BC */ lw     $t2, 0x38($sp)
/* 06C0 */ lw     $t3, 0x0($v0)
/* 06C4 */ mtc1   $t2, $f18
/* 06C8 */ nop
/* 06CC */ cvt.s.w $f4, $f18
/* 06D0 */ swc1   $f4, 0x34($t3)
/* 06D4 */ lw     $t4, 0x0($v0)
/* 06D8 */ lwc1   $f6, 0x3C($sp)
/* 06DC */ swc1   $f6, 0x3C($t4)
/* 06E0 */ lw     $t5, 0x0($v0)
/* 06E4 */ swc1   $f8, 0x50($t5)
/* 06E8 */ lw     $v1, 0x0($v0)
/* 06EC */ lw     $t9, GOT_sqrtf($gp)
/* 06F0 */ lwc1   $f10, 0xC($v1)
/* 06F4 */ lwc1   $f16, 0x8($v1)
/* 06F8 */ lwc1   $f18, 0x14($v1)
/* 06FC */ lwc1   $f4, 0x10($v1)
/* 0700 */ sub.s  $f0, $f10, $f16
/* 0704 */ lwc1   $f6, 0x1C($v1)
/* 0708 */ lwc1   $f8, 0x18($v1)
/* 070C */ sub.s  $f2, $f18, $f4
/* 0710 */ mul.s  $f10, $f0, $f0
/* 0714 */ sub.s  $f14, $f6, $f8
/* 0718 */ mul.s  $f16, $f2, $f2
/* 071C */ add.s  $f18, $f10, $f16
/* 0720 */ mul.s  $f4, $f14, $f14
/* 0724 */ jalr   $t9
/* 0728 */ add.s  $f12, $f18, $f4
/* 072C */ lw     $gp, 0x20($sp)
/* 0730 */ lui    $a2, 0x42C8
/* 0734 */ lw     $v0, GOT_bss($gp)
/* 0738 */ lw     $at, GOT_ro($gp)
/* 073C */ lw     $t7, GOT_gDLL_camcontrol($gp)
/* 0740 */ addiu  $v0, $v0, %lo(bss_0)
/* 0744 */ lw     $t6, 0x0($v0)
/* 0748 */ lwc1   $f2, %lo(ro_0)($at)
/* 074C */ lui    $at, 0xC0A0
/* 0750 */ swc1   $f0, 0x54($t6)
/* 0754 */ lw     $v1, 0x0($v0)
/* 0758 */ mtc1   $at, $f6
/* 075C */ lw     $t7, 0x0($t7)
/* 0760 */ lwc1   $f12, 0x54($v1)
/* 0764 */ swc1   $f2, 0x10($sp)
/* 0768 */ swc1   $f6, 0x14($sp)
/* 076C */ lw     $t8, 0x0($t7)
/* 0770 */ mfc1   $a3, $f2
/* 0774 */ addiu  $a1, $v1, 0x40
/* 0778 */ lw     $t9, 0x34($t8)  # gDLL_camcontrol[12]
/* 077C */ jalr   $t9
/* 0780 */ nop
/* 0784 */ lw     $gp, 0x20($sp)
/* 0788 */ lw     $ra, 0x24($sp)
/* 078C */ addiu  $sp, $sp, 0x28
/* 0790 */ jr     $ra
/* 0794 */ nop

# Step of this flight.
glabel camStaticFly
/* 0798 */ lui    $gp, 0x0
/* 079C */ ori    $gp, $gp, 0x0
/* 07A0 */ nop
/* 07A4 */ addiu  $sp, $sp, -0x38
/* 07A8 */ lw     $v1, GOT_bss($gp)
/* 07AC */ lui    $at, 0x3F80
/* 07B0 */ mtc1   $at, $f0
/* 07B4 */ sw     $ra, 0x24($sp)
/* 07B8 */ sw     $gp, 0x20($sp)
/* 07BC */ sdc1   $f20, 0x18($sp)
/* 07C0 */ sw     $a1, 0x3C($sp)
/* 07C4 */ or     $a3, $a0, $zero
/* 07C8 */ addiu  $v1, $v1, %lo(bss_0)
/* 07CC */ lwc1   $f4, 0xC($a3)
/* 07D0 */ lw     $t6, 0x0($v1)
/* 07D4 */ swc1   $f4, 0xC($t6)
/* 07D8 */ lw     $t7, 0x0($v1)
/* 07DC */ lwc1   $f6, 0x10($a3)
/* 07E0 */ swc1   $f6, 0x14($t7)
/* 07E4 */ lw     $t8, 0x0($v1)
/* 07E8 */ lwc1   $f8, 0x14($a3)
/* 07EC */ swc1   $f8, 0x1C($t8)
/* 07F0 */ lh     $t9, 0x0($a3)
/* 07F4 */ lw     $t0, 0x0($v1)
/* 07F8 */ mtc1   $t9, $f10
/* 07FC */ nop
/* 0800 */ cvt.s.w $f4, $f10
/* 0804 */ swc1   $f4, 0x24($t0)
/* 0808 */ lh     $t1, 0x2($a3)
/* 080C */ lw     $t2, 0x0($v1)
/* 0810 */ mtc1   $t1, $f6
/* 0814 */ nop
/* 0818 */ cvt.s.w $f8, $f6
/* 081C */ swc1   $f8, 0x2C($t2)
/* 0820 */ lh     $t3, 0x4($a3)
/* 0824 */ lw     $t4, 0x0($v1)
/* 0828 */ mtc1   $t3, $f10
/* 082C */ nop
/* 0830 */ cvt.s.w $f4, $f10
/* 0834 */ swc1   $f4, 0x34($t4)
/* 0838 */ lw     $t5, 0x0($v1)
/* 083C */ lwc1   $f6, 0xB0($a3)
/* 0840 */ swc1   $f6, 0x3C($t5)
/* 0844 */ lw     $v0, 0x0($v1)
/* 0848 */ lwc1   $f8, 0x50($v0)
/* 084C */ lwc1   $f10, 0x54($v0)
/* 0850 */ addiu  $a0, $v0, 0x40
/* 0854 */ div.s  $f20, $f8, $f10
/* 0858 */ c.lt.s $f0, $f20
/* 085C */ nop
/* 0860 */ bc1f   .L86C
/* 0864 */ nop
/* 0868 */ mov.s  $f20, $f0
.L86C:
/* 086C */ lw     $t9, GOT_curveEvalHermite($gp)
/* 0870 */ mfc1   $a1, $f20
/* 0874 */ or     $a2, $zero, $zero
/* 0878 */ jalr   $t9
/* 087C */ sw     $a3, 0x38($sp)
/* 0880 */ lw     $gp, 0x20($sp)
/* 0884 */ mov.s  $f2, $f0
/* 0888 */ lw     $a3, 0x38($sp)
/* 088C */ lw     $at, GOT_ro($gp)
/* 0890 */ lw     $v1, GOT_bss($gp)
/* 0894 */ or     $a2, $zero, $zero
/* 0898 */ lwc1   $f12, %lo(ro_4)($at)
/* 089C */ lui    $at, 0x3F80
/* 08A0 */ addiu  $v1, $v1, %lo(bss_0)
/* 08A4 */ c.lt.s $f0, $f12
/* 08A8 */ mtc1   $at, $f0
/* 08AC */ bc1f   .L8B8
/* 08B0 */ nop
/* 08B4 */ mov.s  $f2, $f12
.L8B8:
/* 08B8 */ lw     $at, GOT_D_8008C958($gp)
/* 08BC */ lw     $v0, 0x0($v1)
/* 08C0 */ lwc1   $f6, 0x0($at)
/* 08C4 */ lwc1   $f4, 0x50($v0)
/* 08C8 */ mul.s  $f8, $f2, $f6
/* 08CC */ add.s  $f10, $f4, $f8
/* 08D0 */ swc1   $f10, 0x50($v0)
/* 08D4 */ lw     $v0, 0x0($v1)
/* 08D8 */ lwc1   $f6, 0x50($v0)
/* 08DC */ lwc1   $f4, 0x54($v0)
/* 08E0 */ div.s  $f20, $f6, $f4
/* 08E4 */ c.lt.s $f0, $f20
/* 08E8 */ nop
/* 08EC */ bc1f   .L8F8
/* 08F0 */ nop
/* 08F4 */ mov.s  $f20, $f0
.L8F8:
/* 08F8 */ lw     $t9, GOT_curveEvalLinear($gp)
/* 08FC */ mfc1   $a1, $f20
/* 0900 */ addiu  $a0, $v0, 0x8
/* 0904 */ jalr   $t9
/* 0908 */ sw     $a3, 0x38($sp)
/* 090C */ lw     $gp, 0x20($sp)
/* 0910 */ lw     $a3, 0x38($sp)
/* 0914 */ mfc1   $a1, $f20
/* 0918 */ lw     $v1, GOT_bss($gp)
/* 091C */ swc1   $f0, 0xC($a3)
/* 0920 */ lw     $t9, GOT_curveEvalLinear($gp)
/* 0924 */ addiu  $v1, $v1, %lo(bss_0)
/* 0928 */ lw     $a0, 0x0($v1)
/* 092C */ or     $a2, $zero, $zero
/* 0930 */ jalr   $t9
/* 0934 */ addiu  $a0, $a0, 0x10
/* 0938 */ lw     $gp, 0x20($sp)
/* 093C */ lw     $a3, 0x38($sp)
/* 0940 */ mfc1   $a1, $f20
/* 0944 */ lw     $v1, GOT_bss($gp)
/* 0948 */ swc1   $f0, 0x10($a3)
/* 094C */ lw     $t9, GOT_curveEvalLinear($gp)
/* 0950 */ addiu  $v1, $v1, %lo(bss_0)
/* 0954 */ lw     $a0, 0x0($v1)
/* 0958 */ or     $a2, $zero, $zero
/* 095C */ jalr   $t9
/* 0960 */ addiu  $a0, $a0, 0x18
/* 0964 */ lw     $gp, 0x20($sp)
/* 0968 */ lw     $a3, 0x38($sp)
/* 096C */ lui    $at, 0x4700
/* 0970 */ lw     $v1, GOT_bss($gp)
/* 0974 */ swc1   $f0, 0x14($a3)
/* 0978 */ mtc1   $at, $f8
/* 097C */ addiu  $v1, $v1, %lo(bss_0)
/* 0980 */ lw     $v0, 0x0($v1)
/* 0984 */ lui    $at, 0xC700
/* 0988 */ lwc1   $f2, 0x20($v0)
/* 098C */ lwc1   $f14, 0x24($v0)
/* 0990 */ sub.s  $f12, $f2, $f14
/* 0994 */ c.lt.s $f8, $f12
/* 0998 */ nop
/* 099C */ bc1tl  .L9C0
/* 09A0 */ mtc1   $zero, $f16
/* 09A4 */ mtc1   $at, $f10
/* 09A8 */ nop
/* 09AC */ c.lt.s $f12, $f10
/* 09B0 */ nop
/* 09B4 */ bc1fl  .LA14
/* 09B8 */ lwc1   $f0, 0x28($v0)
/* 09BC */ mtc1   $zero, $f16
.L9C0:
/* 09C0 */ nop
/* 09C4 */ c.lt.s $f2, $f16
/* 09C8 */ nop
/* 09CC */ bc1fl  .L9F0
/* 09D0 */ c.lt.s $f14, $f16
/* 09D4 */ lw     $at, GOT_ro($gp)
/* 09D8 */ lwc1   $f18, %lo(ro_8)($at)
/* 09DC */ add.s  $f6, $f2, $f18
/* 09E0 */ swc1   $f6, 0x20($v0)
/* 09E4 */ b      .LA10
/* 09E8 */ lw     $v0, 0x0($v1)
/* 09EC */ c.lt.s $f14, $f16
.L9F0:
/* 09F0 */ nop
/* 09F4 */ bc1fl  .LA14
/* 09F8 */ lwc1   $f0, 0x28($v0)
/* 09FC */ lw     $at, GOT_ro($gp)
/* 0A00 */ lwc1   $f18, %lo(ro_C)($at)
/* 0A04 */ add.s  $f4, $f14, $f18
/* 0A08 */ swc1   $f4, 0x24($v0)
/* 0A0C */ lw     $v0, 0x0($v1)
.LA10:
/* 0A10 */ lwc1   $f0, 0x28($v0)
.LA14:
/* 0A14 */ lwc1   $f12, 0x2C($v0)
/* 0A18 */ lui    $at, 0x4700
/* 0A1C */ mtc1   $at, $f14
/* 0A20 */ sub.s  $f2, $f0, $f12
/* 0A24 */ lw     $at, GOT_ro($gp)
/* 0A28 */ mtc1   $zero, $f16
/* 0A2C */ or     $a2, $zero, $zero
/* 0A30 */ c.lt.s $f14, $f2
/* 0A34 */ lwc1   $f18, %lo(ro_10)($at)
/* 0A38 */ lui    $at, 0xC700
/* 0A3C */ bc1tl  .LA60
/* 0A40 */ c.lt.s $f0, $f16
/* 0A44 */ mtc1   $at, $f8
/* 0A48 */ nop
/* 0A4C */ c.lt.s $f2, $f8
/* 0A50 */ nop
/* 0A54 */ bc1fl  .LA9C
/* 0A58 */ lwc1   $f0, 0x30($v0)
/* 0A5C */ c.lt.s $f0, $f16
.LA60:
/* 0A60 */ nop
/* 0A64 */ bc1fl  .LA80
/* 0A68 */ c.lt.s $f12, $f16
/* 0A6C */ add.s  $f10, $f0, $f18
/* 0A70 */ swc1   $f10, 0x28($v0)
/* 0A74 */ b      .LA98
/* 0A78 */ lw     $v0, 0x0($v1)
/* 0A7C */ c.lt.s $f12, $f16
.LA80:
/* 0A80 */ nop
/* 0A84 */ bc1fl  .LA9C
/* 0A88 */ lwc1   $f0, 0x30($v0)
/* 0A8C */ add.s  $f6, $f12, $f18
/* 0A90 */ swc1   $f6, 0x2C($v0)
/* 0A94 */ lw     $v0, 0x0($v1)
.LA98:
/* 0A98 */ lwc1   $f0, 0x30($v0)
.LA9C:
/* 0A9C */ lwc1   $f12, 0x34($v0)
/* 0AA0 */ lui    $at, 0xC700
/* 0AA4 */ sub.s  $f2, $f0, $f12
/* 0AA8 */ c.lt.s $f14, $f2
/* 0AAC */ nop
/* 0AB0 */ bc1tl  .LAD4
/* 0AB4 */ c.lt.s $f0, $f16
/* 0AB8 */ mtc1   $at, $f4
/* 0ABC */ nop
/* 0AC0 */ c.lt.s $f2, $f4
/* 0AC4 */ nop
/* 0AC8 */ bc1fl  .LB08
/* 0ACC */ lbu    $v0, 0x3F($sp)
/* 0AD0 */ c.lt.s $f0, $f16
.LAD4:
/* 0AD4 */ nop
/* 0AD8 */ bc1fl  .LAF0
/* 0ADC */ c.lt.s $f12, $f16
/* 0AE0 */ add.s  $f8, $f0, $f18
/* 0AE4 */ b      .LB04
/* 0AE8 */ swc1   $f8, 0x30($v0)
/* 0AEC */ c.lt.s $f12, $f16
.LAF0:
/* 0AF0 */ nop
/* 0AF4 */ bc1fl  .LB08
/* 0AF8 */ lbu    $v0, 0x3F($sp)
/* 0AFC */ add.s  $f10, $f12, $f18
/* 0B00 */ swc1   $f10, 0x34($v0)
.LB04:
/* 0B04 */ lbu    $v0, 0x3F($sp)
.LB08:
/* 0B08 */ andi   $t6, $v0, 0x1
/* 0B0C */ bnel   $t6, $zero, .LB54
/* 0B10 */ andi   $t9, $v0, 0x2
/* 0B14 */ lw     $t9, GOT_curveEvalLinear($gp)
/* 0B18 */ lw     $a0, 0x0($v1)
/* 0B1C */ mfc1   $a1, $f20
/* 0B20 */ sw     $v0, 0x2C($sp)
/* 0B24 */ sw     $a3, 0x38($sp)
/* 0B28 */ jalr   $t9
/* 0B2C */ addiu  $a0, $a0, 0x20
/* 0B30 */ trunc.w.s $f6, $f0
/* 0B34 */ lw     $gp, 0x20($sp)
/* 0B38 */ lw     $a3, 0x38($sp)
/* 0B3C */ lw     $v0, 0x2C($sp)
/* 0B40 */ mfc1   $t8, $f6
/* 0B44 */ lw     $v1, GOT_bss($gp)
/* 0B48 */ sh     $t8, 0x0($a3)
/* 0B4C */ addiu  $v1, $v1, %lo(bss_0)
/* 0B50 */ andi   $t9, $v0, 0x2
.LB54:
/* 0B54 */ bnez   $t9, .LB98
/* 0B58 */ or     $a2, $zero, $zero
/* 0B5C */ lw     $t9, GOT_curveEvalLinear($gp)
/* 0B60 */ lw     $a0, 0x0($v1)
/* 0B64 */ mfc1   $a1, $f20
/* 0B68 */ sw     $v0, 0x2C($sp)
/* 0B6C */ sw     $a3, 0x38($sp)
/* 0B70 */ jalr   $t9
/* 0B74 */ addiu  $a0, $a0, 0x28
/* 0B78 */ trunc.w.s $f4, $f0
/* 0B7C */ lw     $gp, 0x20($sp)
/* 0B80 */ lw     $a3, 0x38($sp)
/* 0B84 */ lw     $v0, 0x2C($sp)
/* 0B88 */ mfc1   $t1, $f4
/* 0B8C */ lw     $v1, GOT_bss($gp)
/* 0B90 */ sh     $t1, 0x2($a3)
/* 0B94 */ addiu  $v1, $v1, %lo(bss_0)
.LB98:
/* 0B98 */ andi   $t2, $v0, 0x4
/* 0B9C */ bnez   $t2, .LBD4
/* 0BA0 */ or     $a2, $zero, $zero
/* 0BA4 */ lw     $t9, GOT_curveEvalLinear($gp)
/* 0BA8 */ lw     $a0, 0x0($v1)
/* 0BAC */ mfc1   $a1, $f20
/* 0BB0 */ sw     $a3, 0x38($sp)
/* 0BB4 */ jalr   $t9
/* 0BB8 */ addiu  $a0, $a0, 0x30
/* 0BBC */ trunc.w.s $f8, $f0
/* 0BC0 */ lw     $a3, 0x38($sp)
/* 0BC4 */ lw     $gp, 0x20($sp)
/* 0BC8 */ mfc1   $t4, $f8
/* 0BCC */ nop
/* 0BD0 */ sh     $t4, 0x4($a3)
.LBD4:
/* 0BD4 */ lui    $at, 0x3F80
/* 0BD8 */ mtc1   $at, $f10
/* 0BDC */ or     $v0, $zero, $zero
/* 0BE0 */ lw     $ra, 0x24($sp)
/* 0BE4 */ c.le.s $f10, $f20
/* 0BE8 */ nop
/* 0BEC */ bc1fl  .LBFC
/* 0BF0 */ ldc1   $f20, 0x18($sp)
/* 0BF4 */ addiu  $v0, $zero, 0x1
/* 0BF8 */ ldc1   $f20, 0x18($sp)
.LBFC:
/* 0BFC */ jr     $ra
/* 0C00 */ addiu  $sp, $sp, 0x38

# Nearest camera object with a number.
glabel camStaticFind
/* 0C04 */ lui    $gp, 0x0
/* 0C08 */ ori    $gp, $gp, 0x0
/* 0C0C */ nop
/* 0C10 */ addiu  $sp, $sp, -0x88
/* 0C14 */ sdc1   $f26, 0x30($sp)
/* 0C18 */ sw     $s4, 0x48($sp)
/* 0C1C */ sdc1   $f24, 0x28($sp)
/* 0C20 */ sdc1   $f22, 0x20($sp)
/* 0C24 */ mtc1   $a2, $f26
/* 0C28 */ mov.s  $f22, $f12
/* 0C2C */ mov.s  $f24, $f14
/* 0C30 */ or     $s4, $a3, $zero
/* 0C34 */ sw     $ra, 0x54($sp)
/* 0C38 */ sw     $gp, 0x50($sp)
/* 0C3C */ sw     $s5, 0x4C($sp)
/* 0C40 */ sw     $s3, 0x44($sp)
/* 0C44 */ sw     $s2, 0x40($sp)
/* 0C48 */ sw     $s1, 0x3C($sp)
/* 0C4C */ sw     $s0, 0x38($sp)
/* 0C50 */ sdc1   $f20, 0x18($sp)
/* 0C54 */ lw     $t9, GOT_objGetGroup($gp)
/* 0C58 */ lw     $at, GOT_ro($gp)
/* 0C5C */ or     $s5, $zero, $zero
/* 0C60 */ addiu  $a0, $zero, 0x8
/* 0C64 */ addiu  $a1, $sp, 0x80
/* 0C68 */ jalr   $t9
/* 0C6C */ lwc1   $f20, %lo(ro_14)($at)
/* 0C70 */ lw     $t6, 0x80($sp)
/* 0C74 */ lw     $gp, 0x50($sp)
/* 0C78 */ or     $s1, $zero, $zero
/* 0C7C */ blez   $t6, .LD0C
/* 0C80 */ or     $s2, $v0, $zero
/* 0C84 */ lw     $s3, 0x98($sp)
/* 0C88 */ lw     $s0, 0x0($s2)
.LC8C:
/* 0C8C */ lh     $t7, 0x44($s0)
/* 0C90 */ bnel   $s3, $t7, .LCF8
/* 0C94 */ lw     $t9, 0x80($sp)
/* 0C98 */ lw     $v0, 0x4C($s0)
/* 0C9C */ lbu    $t8, 0x18($v0)
/* 0CA0 */ bnel   $s4, $t8, .LCF8
/* 0CA4 */ lw     $t9, 0x80($sp)
/* 0CA8 */ lwc1   $f4, 0xC($s0)
/* 0CAC */ lwc1   $f6, 0x10($s0)
/* 0CB0 */ lwc1   $f8, 0x14($s0)
/* 0CB4 */ sub.s  $f0, $f22, $f4
/* 0CB8 */ lw     $t9, GOT_sqrtf($gp)
/* 0CBC */ sub.s  $f2, $f24, $f6
/* 0CC0 */ mul.s  $f10, $f0, $f0
/* 0CC4 */ sub.s  $f14, $f26, $f8
/* 0CC8 */ mul.s  $f16, $f2, $f2
/* 0CCC */ add.s  $f18, $f10, $f16
/* 0CD0 */ mul.s  $f4, $f14, $f14
/* 0CD4 */ jalr   $t9
/* 0CD8 */ add.s  $f12, $f18, $f4
/* 0CDC */ c.lt.s $f0, $f20
/* 0CE0 */ lw     $gp, 0x50($sp)
/* 0CE4 */ bc1fl  .LCF8
/* 0CE8 */ lw     $t9, 0x80($sp)
/* 0CEC */ mov.s  $f20, $f0
/* 0CF0 */ or     $s5, $s0, $zero
/* 0CF4 */ lw     $t9, 0x80($sp)
.LCF8:
/* 0CF8 */ addiu  $s1, $s1, 0x1
/* 0CFC */ addiu  $s2, $s2, 0x4
/* 0D00 */ slt    $at, $s1, $t9
/* 0D04 */ bnel   $at, $zero, .LC8C
/* 0D08 */ lw     $s0, 0x0($s2)
.LD0C:
/* 0D0C */ or     $v0, $s5, $zero
/* 0D10 */ lw     $ra, 0x54($sp)
/* 0D14 */ ldc1   $f20, 0x18($sp)
/* 0D18 */ ldc1   $f22, 0x20($sp)
/* 0D1C */ ldc1   $f24, 0x28($sp)
/* 0D20 */ ldc1   $f26, 0x30($sp)
/* 0D24 */ lw     $s0, 0x38($sp)
/* 0D28 */ lw     $s1, 0x3C($sp)
/* 0D2C */ lw     $s2, 0x40($sp)
/* 0D30 */ lw     $s3, 0x44($sp)
/* 0D34 */ lw     $s4, 0x48($sp)
/* 0D38 */ lw     $s5, 0x4C($sp)
/* 0D3C */ jr     $ra
/* 0D40 */ addiu  $sp, $sp, 0x88
/* 0D44 */ nop
/* 0D48 */ nop
/* 0D4C */ nop

dll_rodata
ro_0:
    .word 0x3DCCCCCD  # 0.1f
ro_4:
    .word 0x3E4CCCCD  # 0.2f
ro_8:
    .word 0x477FFF00  # 65535f
ro_C:
    .word 0x477FFF00  # 65535f
ro_10:
    .word 0x477FFF00  # 65535f
ro_14:
    .word 0x47C35000  # 100000f
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x10
