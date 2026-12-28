# DLL 580 (id 0x8173): SB_CloudBall (objects: SB_CloudBall)
# text 0x730, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   SB_CloudBall_ctor
dll_dtor   SB_CloudBall_dtor
dll_export SB_CloudBall_setup  # 0
dll_export SB_CloudBall_control  # 1
dll_export SB_CloudBall_update  # 2
dll_export SB_CloudBall_print  # 3
dll_export SB_CloudBall_free  # 4
dll_export SB_CloudBall_getModelFlags  # 5
dll_export SB_CloudBall_getStateSize  # 6
dll_header_end

dll_got
got_import objNewPlacement, 0x10
got_import objSetupObject, 0x14
got_import D_8008C958, 0x18
got_import D_8008C950, 0x1C
got_import objFreeObject, 0x20
got_import arctan2f, 0x24
got_import hitReturnZeroB5A4, 0x28
got_import gDLL_amsfx, 0x2C
got_import gDLL_partfx, 0x30
got_import gDLL_modgfx, 0x34
got_import gDLL_expgfx, 0x38
dll_gp_relocs
    .word SB_CloudBall_control
    .word SB_CloudBall_update
    .word SB_CloudBall_free
dll_data_relocs
dll_got_end

dll_text

glabel SB_CloudBall_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SB_CloudBall_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SB_CloudBall_setup
/* 0018 */ sw     $a1, 0x4($sp)
/* 001C */ sw     $a2, 0x8($sp)
/* 0020 */ lw     $v1, 0x54($a0)
/* 0024 */ lw     $v0, 0xB8($a0)
/* 0028 */ lh     $t6, 0x58($v1)
/* 002C */ andi   $t7, $t6, 0xFFFE
/* 0030 */ sh     $t7, 0x58($v1)
/* 0034 */ sw     $zero, 0x4($v0)
/* 0038 */ jr     $ra
/* 003C */ nop

# export 1
glabel SB_CloudBall_control
/* 0040 */ lui    $gp, 0x0
/* 0044 */ ori    $gp, $gp, 0x0
/* 0048 */ nop
/* 004C */ addiu  $sp, $sp, -0xB8
/* 0050 */ sw     $s0, 0x38($sp)
/* 0054 */ or     $s0, $a0, $zero
/* 0058 */ sw     $ra, 0x44($sp)
/* 005C */ sw     $gp, 0x40($sp)
/* 0060 */ sw     $s1, 0x3C($sp)
/* 0064 */ mtc1   $zero, $f4
/* 0068 */ sb     $zero, 0x82($sp)
/* 006C */ swc1   $f4, 0x84($sp)
/* 0070 */ lw     $s1, 0xB8($s0)
/* 0074 */ lw     $t6, 0x0($s1)
/* 0078 */ bnel   $t6, $zero, .LD8
/* 007C */ lw     $t2, 0x0($s1)
/* 0080 */ lw     $a0, 0xE0($s0)
/* 0084 */ sw     $a0, 0x0($s1)
/* 0088 */ lw     $t8, 0x68($a0)
/* 008C */ lw     $t9, 0x0($t8)
/* 0090 */ lw     $t9, 0x24($t9)
/* 0094 */ jalr   $t9
/* 0098 */ nop
/* 009C */ beqz   $v0, .LD4
/* 00A0 */ lw     $gp, 0x40($sp)
/* 00A4 */ addiu  $t0, $zero, -0x1
/* 00A8 */ sw     $t0, 0x10($sp)
/* 00AC */ sw     $zero, 0x14($sp)
/* 00B0 */ lw     $t1, 0x0($v0)
/* 00B4 */ lui    $a3, 0x1
/* 00B8 */ ori    $a3, $a3, 0x4
/* 00BC */ lw     $t9, 0x4($t1)
/* 00C0 */ or     $a0, $s0, $zero
/* 00C4 */ or     $a1, $zero, $zero
/* 00C8 */ jalr   $t9
/* 00CC */ or     $a2, $zero, $zero
/* 00D0 */ lw     $gp, 0x40($sp)
.LD4:
/* 00D4 */ lw     $t2, 0x0($s1)
.LD8:
/* 00D8 */ beql   $t2, $zero, .L4B0
/* 00DC */ lw     $ra, 0x44($sp)
/* 00E0 */ lwc1   $f6, 0xC($s0)
/* 00E4 */ lwc1   $f8, 0x10($s0)
/* 00E8 */ lwc1   $f10, 0x14($s0)
/* 00EC */ swc1   $f6, 0x80($s0)
/* 00F0 */ swc1   $f8, 0x84($s0)
/* 00F4 */ swc1   $f10, 0x88($s0)
/* 00F8 */ lw     $a0, 0x0($s1)
/* 00FC */ lw     $t3, 0x68($a0)
/* 0100 */ lw     $t4, 0x0($t3)
/* 0104 */ lw     $t9, 0x28($t4)
/* 0108 */ jalr   $t9
/* 010C */ nop
/* 0110 */ sh     $v0, 0x76($sp)
/* 0114 */ lw     $a0, 0x0($s1)
/* 0118 */ lw     $gp, 0x40($sp)
/* 011C */ addiu  $a1, $sp, 0x70
/* 0120 */ lw     $t5, 0x68($a0)
/* 0124 */ addiu  $a2, $sp, 0x6C
/* 0128 */ lw     $t6, 0x0($t5)
/* 012C */ lw     $t9, 0x2C($t6)
/* 0130 */ jalr   $t9
/* 0134 */ nop
/* 0138 */ lb     $t7, 0x30($s1)
/* 013C */ lw     $gp, 0x40($sp)
/* 0140 */ bnel   $t7, $zero, .L1A8
/* 0144 */ lw     $t1, 0x4($s1)
/* 0148 */ lwc1   $f16, 0x24($s0)
/* 014C */ addiu  $t8, $zero, 0x1
/* 0150 */ lw     $a0, 0x0($s1)
/* 0154 */ swc1   $f16, 0x8($s1)
/* 0158 */ lwc1   $f18, 0x28($s0)
/* 015C */ swc1   $f18, 0xC($s1)
/* 0160 */ lwc1   $f4, 0x2C($s0)
/* 0164 */ sb     $t8, 0x30($s1)
/* 0168 */ swc1   $f4, 0x10($s1)
/* 016C */ lwc1   $f6, 0xC($s0)
/* 0170 */ swc1   $f6, 0x14($s1)
/* 0174 */ lwc1   $f8, 0x10($s0)
/* 0178 */ swc1   $f8, 0x18($s1)
/* 017C */ lwc1   $f10, 0x14($s0)
/* 0180 */ swc1   $f10, 0x1C($s1)
/* 0184 */ lh     $t0, 0x76($sp)
/* 0188 */ sh     $t0, 0x2E($s1)
/* 018C */ lwc1   $f16, 0xC($a0)
/* 0190 */ swc1   $f16, 0x20($s1)
/* 0194 */ lwc1   $f18, 0x10($a0)
/* 0198 */ swc1   $f18, 0x24($s1)
/* 019C */ lwc1   $f4, 0x14($a0)
/* 01A0 */ swc1   $f4, 0x28($s1)
/* 01A4 */ lw     $t1, 0x4($s1)
.L1A8:
/* 01A8 */ bnez   $t1, .L248
/* 01AC */ nop
/* 01B0 */ lw     $t9, GOT_objNewPlacement($gp)
/* 01B4 */ addiu  $a0, $zero, 0x28
/* 01B8 */ addiu  $a1, $zero, 0x263
/* 01BC */ jalr   $t9
/* 01C0 */ nop
/* 01C4 */ lw     $gp, 0x40($sp)
/* 01C8 */ addiu  $t2, $zero, 0x20
/* 01CC */ addiu  $t3, $zero, 0xFF
/* 01D0 */ sb     $t2, 0x4($v0)
/* 01D4 */ sb     $t3, 0x7($v0)
/* 01D8 */ lwc1   $f6, 0xC($s0)
/* 01DC */ addiu  $t4, $zero, 0x7D0
/* 01E0 */ addiu  $t5, $zero, 0x5E
/* 01E4 */ swc1   $f6, 0x8($v0)
/* 01E8 */ lwc1   $f8, 0x10($s0)
/* 01EC */ addiu  $t6, $zero, -0x1
/* 01F0 */ or     $a0, $v0, $zero
/* 01F4 */ swc1   $f8, 0xC($v0)
/* 01F8 */ lwc1   $f10, 0x14($s0)
/* 01FC */ sh     $t4, 0x20($v0)
/* 0200 */ sh     $t5, 0x1E($v0)
/* 0204 */ sh     $t6, 0x22($v0)
/* 0208 */ sh     $zero, 0x18($v0)
/* 020C */ sh     $zero, 0x1A($v0)
/* 0210 */ sh     $zero, 0x1C($v0)
/* 0214 */ sb     $zero, 0x24($v0)
/* 0218 */ swc1   $f10, 0x10($v0)
/* 021C */ lw     $t9, 0x0($s1)
/* 0220 */ lb     $a2, 0xAC($s0)
/* 0224 */ addiu  $a1, $zero, 0x5
/* 0228 */ lw     $t7, 0x30($t9)
/* 022C */ lw     $t9, GOT_objSetupObject($gp)
/* 0230 */ addiu  $a3, $zero, -0x1
/* 0234 */ sw     $t7, 0x10($sp)
/* 0238 */ jalr   $t9
/* 023C */ nop
/* 0240 */ lw     $gp, 0x40($sp)
/* 0244 */ sw     $v0, 0x4($s1)
.L248:
/* 0248 */ lw     $v0, GOT_D_8008C958($gp)
/* 024C */ lwc1   $f16, 0x8($s1)
/* 0250 */ lwc1   $f6, 0x14($s1)
/* 0254 */ lwc1   $f18, 0x0($v0)
/* 0258 */ lwc1   $f10, 0xC($s1)
/* 025C */ lw     $t8, 0x0($s1)
/* 0260 */ mul.s  $f4, $f16, $f18
/* 0264 */ lw     $t6, GOT_D_8008C950($gp)
/* 0268 */ add.s  $f8, $f6, $f4
/* 026C */ lwc1   $f6, 0x18($s1)
/* 0270 */ swc1   $f8, 0x14($s1)
/* 0274 */ lwc1   $f16, 0x0($v0)
/* 0278 */ lwc1   $f8, 0x10($s1)
/* 027C */ mul.s  $f18, $f10, $f16
/* 0280 */ add.s  $f4, $f6, $f18
/* 0284 */ lwc1   $f6, 0x1C($s1)
/* 0288 */ swc1   $f4, 0x18($s1)
/* 028C */ lwc1   $f10, 0x0($v0)
/* 0290 */ mul.s  $f16, $f8, $f10
/* 0294 */ lwc1   $f8, 0x20($s1)
/* 0298 */ add.s  $f18, $f6, $f16
/* 029C */ lwc1   $f6, 0x14($s1)
/* 02A0 */ swc1   $f18, 0x1C($s1)
/* 02A4 */ lwc1   $f4, 0xC($t8)
/* 02A8 */ sub.s  $f10, $f4, $f8
/* 02AC */ add.s  $f16, $f6, $f10
/* 02B0 */ swc1   $f16, 0xC($s0)
/* 02B4 */ lw     $t0, 0x0($s1)
/* 02B8 */ lwc1   $f4, 0x24($s1)
/* 02BC */ lwc1   $f6, 0x18($s1)
/* 02C0 */ lwc1   $f18, 0x10($t0)
/* 02C4 */ sub.s  $f8, $f18, $f4
/* 02C8 */ add.s  $f10, $f6, $f8
/* 02CC */ swc1   $f10, 0x10($s0)
/* 02D0 */ lw     $t1, 0x0($s1)
/* 02D4 */ lwc1   $f18, 0x28($s1)
/* 02D8 */ lwc1   $f6, 0x1C($s1)
/* 02DC */ lwc1   $f16, 0x14($t1)
/* 02E0 */ lwc1   $f10, 0xC($s0)
/* 02E4 */ sub.s  $f4, $f16, $f18
/* 02E8 */ add.s  $f8, $f6, $f4
/* 02EC */ swc1   $f8, 0x14($s0)
/* 02F0 */ lw     $t2, 0x4($s1)
/* 02F4 */ swc1   $f10, 0xC($t2)
/* 02F8 */ lw     $t3, 0x4($s1)
/* 02FC */ lwc1   $f16, 0x10($s0)
/* 0300 */ swc1   $f16, 0x10($t3)
/* 0304 */ lw     $t4, 0x4($s1)
/* 0308 */ lwc1   $f18, 0x14($s0)
/* 030C */ swc1   $f18, 0x14($t4)
/* 0310 */ lw     $t5, 0xDC($s0)
/* 0314 */ lbu    $t6, 0x0($t6)
/* 0318 */ subu   $t9, $t5, $t6
/* 031C */ bgez   $t9, .L338
/* 0320 */ sw     $t9, 0xDC($s0)
/* 0324 */ lw     $t9, GOT_objFreeObject($gp)
/* 0328 */ or     $a0, $s0, $zero
/* 032C */ jalr   $t9
/* 0330 */ nop
/* 0334 */ lw     $gp, 0x40($sp)
.L338:
/* 0338 */ lw     $t9, GOT_arctan2f($gp)
/* 033C */ lwc1   $f6, 0xC($s0)
/* 0340 */ lwc1   $f4, 0x80($s0)
/* 0344 */ lwc1   $f8, 0x14($s0)
/* 0348 */ lwc1   $f10, 0x88($s0)
/* 034C */ sub.s  $f12, $f6, $f4
/* 0350 */ jalr   $t9
/* 0354 */ sub.s  $f14, $f8, $f10
/* 0358 */ lw     $gp, 0x40($sp)
/* 035C */ sh     $v0, 0x0($s0)
/* 0360 */ lh     $t8, 0x0($s0)
/* 0364 */ lwc1   $f16, 0x10($s0)
/* 0368 */ lwc1   $f18, 0x84($s0)
/* 036C */ addiu  $t0, $t8, 0x4000
/* 0370 */ sh     $t0, 0x0($s0)
/* 0374 */ lw     $t9, GOT_arctan2f($gp)
/* 0378 */ lwc1   $f6, 0x80($s0)
/* 037C */ lwc1   $f4, 0xC($s0)
/* 0380 */ sub.s  $f12, $f16, $f18
/* 0384 */ jalr   $t9
/* 0388 */ sub.s  $f14, $f6, $f4
/* 038C */ lw     $gp, 0x40($sp)
/* 0390 */ sh     $v0, 0x2($s0)
/* 0394 */ lh     $t1, 0x2C($s1)
/* 0398 */ or     $v1, $zero, $zero
/* 039C */ addiu  $v0, $zero, 0x10
/* 03A0 */ slti   $at, $t1, 0x10
/* 03A4 */ bnez   $at, .L434
/* 03A8 */ addiu  $t2, $zero, 0x5
/* 03AC */ lw     $t3, 0x54($s0)
/* 03B0 */ addiu  $t4, $zero, 0x1
/* 03B4 */ addiu  $t7, $s0, 0x80
/* 03B8 */ sb     $t2, 0x5F($t3)
/* 03BC */ lw     $t5, 0x54($s0)
/* 03C0 */ addiu  $t2, $sp, 0x82
/* 03C4 */ addiu  $t8, $s0, 0xC
/* 03C8 */ sb     $t4, 0x60($t5)
/* 03CC */ lw     $t6, 0x54($s0)
/* 03D0 */ addiu  $t0, $sp, 0x84
/* 03D4 */ addiu  $t1, $sp, 0x83
/* 03D8 */ sw     $v0, 0x40($t6)
/* 03DC */ lw     $t9, 0x54($s0)
/* 03E0 */ or     $a0, $s0, $zero
/* 03E4 */ addiu  $a2, $zero, 0x1
/* 03E8 */ sw     $v0, 0x44($t9)
/* 03EC */ lw     $a1, 0x54($s0)
/* 03F0 */ lw     $t9, GOT_hitReturnZeroB5A4($gp)
/* 03F4 */ sw     $zero, 0x28($sp)
/* 03F8 */ sw     $zero, 0x24($sp)
/* 03FC */ sw     $t2, 0x20($sp)
/* 0400 */ sw     $t1, 0x1C($sp)
/* 0404 */ sw     $t0, 0x18($sp)
/* 0408 */ sw     $t8, 0x14($sp)
/* 040C */ sw     $t7, 0x10($sp)
/* 0410 */ jalr   $t9
/* 0414 */ addiu  $a3, $sp, 0x90
/* 0418 */ or     $v1, $v0, $zero
/* 041C */ lw     $v0, 0x54($s0)
/* 0420 */ lw     $gp, 0x40($sp)
/* 0424 */ lh     $t3, 0x58($v0)
/* 0428 */ ori    $t4, $t3, 0x1
/* 042C */ b      .L444
/* 0430 */ sh     $t4, 0x58($v0)
.L434:
/* 0434 */ lw     $v0, 0x54($s0)
/* 0438 */ lh     $t5, 0x58($v0)
/* 043C */ andi   $t6, $t5, 0xFFFE
/* 0440 */ sh     $t6, 0x58($v0)
.L444:
/* 0444 */ beqz   $v1, .L498
/* 0448 */ nop
/* 044C */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 0450 */ sw     $zero, 0x10($sp)
/* 0454 */ sw     $zero, 0x14($sp)
/* 0458 */ lw     $t9, 0x0($t9)
/* 045C */ sw     $zero, 0x18($sp)
/* 0460 */ or     $a0, $zero, $zero
/* 0464 */ lw     $t7, 0x0($t9)
/* 0468 */ addiu  $a1, $zero, 0x95
/* 046C */ addiu  $a2, $zero, 0x7F
/* 0470 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0474 */ or     $a3, $zero, $zero
/* 0478 */ jalr   $t9
/* 047C */ nop
/* 0480 */ lw     $gp, 0x40($sp)
/* 0484 */ or     $a0, $s0, $zero
/* 0488 */ lw     $t9, GOT_objFreeObject($gp)
/* 048C */ jalr   $t9
/* 0490 */ nop
/* 0494 */ lw     $gp, 0x40($sp)
.L498:
/* 0498 */ lw     $t0, GOT_D_8008C950($gp)
/* 049C */ lh     $t8, 0x2C($s1)
/* 04A0 */ lbu    $t0, 0x0($t0)
/* 04A4 */ addu   $t1, $t8, $t0
/* 04A8 */ sh     $t1, 0x2C($s1)
/* 04AC */ lw     $ra, 0x44($sp)
.L4B0:
/* 04B0 */ lw     $s0, 0x38($sp)
/* 04B4 */ lw     $s1, 0x3C($sp)
/* 04B8 */ jr     $ra
/* 04BC */ addiu  $sp, $sp, 0xB8

# export 2
glabel SB_CloudBall_update
/* 04C0 */ lui    $gp, 0x0
/* 04C4 */ ori    $gp, $gp, 0x0
/* 04C8 */ nop
/* 04CC */ addiu  $sp, $sp, -0x38
/* 04D0 */ sw     $s1, 0x28($sp)
/* 04D4 */ or     $s1, $a0, $zero
/* 04D8 */ sw     $ra, 0x34($sp)
/* 04DC */ sw     $gp, 0x30($sp)
/* 04E0 */ sw     $s2, 0x2C($sp)
/* 04E4 */ sw     $s0, 0x24($sp)
/* 04E8 */ lw     $t6, 0x54($s1)
/* 04EC */ addiu  $s0, $zero, 0x14
/* 04F0 */ lw     $t7, 0x48($t6)
/* 04F4 */ beql   $t7, $zero, .L630
/* 04F8 */ lw     $ra, 0x34($sp)
/* 04FC */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0500 */ sw     $zero, 0x10($sp)
/* 0504 */ sw     $zero, 0x14($sp)
/* 0508 */ lw     $t8, 0x0($t8)
/* 050C */ sw     $zero, 0x18($sp)
/* 0510 */ or     $a0, $zero, $zero
/* 0514 */ lw     $t9, 0x0($t8)
/* 0518 */ addiu  $a1, $zero, 0x95
/* 051C */ addiu  $a2, $zero, 0x7F
/* 0520 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 0524 */ or     $a3, $zero, $zero
/* 0528 */ jalr   $t9
/* 052C */ nop
/* 0530 */ lw     $v0, 0x54($s1)
/* 0534 */ lw     $gp, 0x30($sp)
/* 0538 */ addiu  $t2, $zero, -0x1
/* 053C */ lh     $t0, 0x58($v0)
/* 0540 */ lw     $s2, GOT_gDLL_partfx($gp)
/* 0544 */ or     $a0, $s1, $zero
/* 0548 */ andi   $t1, $t0, 0xFFFE
/* 054C */ sh     $t1, 0x58($v0)
/* 0550 */ lw     $t3, 0x0($s2)
/* 0554 */ sw     $zero, 0x14($sp)
/* 0558 */ sw     $t2, 0x10($sp)
/* 055C */ lw     $t4, 0x0($t3)
/* 0560 */ addiu  $a1, $zero, 0xA7
/* 0564 */ or     $a2, $zero, $zero
/* 0568 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 056C */ addiu  $a3, $zero, 0x1
/* 0570 */ jalr   $t9
/* 0574 */ nop
/* 0578 */ lw     $t6, 0x0($s2)
/* 057C */ addiu  $t5, $zero, -0x1
/* 0580 */ sw     $t5, 0x10($sp)
/* 0584 */ sw     $zero, 0x14($sp)
/* 0588 */ lw     $t7, 0x0($t6)
/* 058C */ lw     $gp, 0x30($sp)
/* 0590 */ or     $a0, $s1, $zero
/* 0594 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 0598 */ addiu  $a1, $zero, 0xA7
/* 059C */ or     $a2, $zero, $zero
/* 05A0 */ jalr   $t9
/* 05A4 */ addiu  $a3, $zero, 0x1
/* 05A8 */ lw     $t0, 0x0($s2)
/* 05AC */ addiu  $t8, $zero, -0x1
/* 05B0 */ sw     $t8, 0x10($sp)
/* 05B4 */ sw     $zero, 0x14($sp)
/* 05B8 */ lw     $t1, 0x0($t0)
/* 05BC */ lw     $gp, 0x30($sp)
/* 05C0 */ or     $a0, $s1, $zero
/* 05C4 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 05C8 */ addiu  $a1, $zero, 0xA7
/* 05CC */ or     $a2, $zero, $zero
/* 05D0 */ jalr   $t9
/* 05D4 */ addiu  $a3, $zero, 0x1
/* 05D8 */ lw     $gp, 0x30($sp)
.L5DC:
/* 05DC */ lw     $t3, 0x0($s2)
/* 05E0 */ addiu  $t2, $zero, -0x1
/* 05E4 */ sw     $t2, 0x10($sp)
/* 05E8 */ sw     $zero, 0x14($sp)
/* 05EC */ lw     $t4, 0x0($t3)
/* 05F0 */ or     $a0, $s1, $zero
/* 05F4 */ addiu  $a1, $zero, 0xAA
/* 05F8 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 05FC */ or     $a2, $zero, $zero
/* 0600 */ addiu  $a3, $zero, 0x1
/* 0604 */ jalr   $t9
/* 0608 */ nop
/* 060C */ addiu  $s0, $s0, -0x1
/* 0610 */ bnez   $s0, .L5DC
/* 0614 */ lw     $gp, 0x30($sp)
/* 0618 */ lw     $t9, GOT_objFreeObject($gp)
/* 061C */ or     $a0, $s1, $zero
/* 0620 */ jalr   $t9
/* 0624 */ nop
/* 0628 */ lw     $gp, 0x30($sp)
/* 062C */ lw     $ra, 0x34($sp)
.L630:
/* 0630 */ lw     $s0, 0x24($sp)
/* 0634 */ lw     $s1, 0x28($sp)
/* 0638 */ lw     $s2, 0x2C($sp)
/* 063C */ jr     $ra
/* 0640 */ addiu  $sp, $sp, 0x38

# export 3
glabel SB_CloudBall_print
/* 0644 */ sw     $a0, 0x0($sp)
/* 0648 */ sw     $a1, 0x4($sp)
/* 064C */ sw     $a2, 0x8($sp)
/* 0650 */ sw     $a3, 0xC($sp)
/* 0654 */ jr     $ra
/* 0658 */ nop

# export 4
glabel SB_CloudBall_free
/* 065C */ lui    $gp, 0x0
/* 0660 */ ori    $gp, $gp, 0x0
/* 0664 */ nop
/* 0668 */ addiu  $sp, $sp, -0x28
/* 066C */ sw     $ra, 0x1C($sp)
/* 0670 */ sw     $gp, 0x18($sp)
/* 0674 */ sw     $a1, 0x2C($sp)
/* 0678 */ lw     $t7, GOT_gDLL_modgfx($gp)
/* 067C */ lw     $t6, 0xB8($a0)
/* 0680 */ sw     $a0, 0x28($sp)
/* 0684 */ lw     $t7, 0x0($t7)
/* 0688 */ sw     $t6, 0x24($sp)
/* 068C */ lw     $t8, 0x0($t7)
/* 0690 */ lw     $t9, 0x18($t8)  # gDLL_modgfx[5]
/* 0694 */ jalr   $t9
/* 0698 */ nop
/* 069C */ lw     $gp, 0x18($sp)
/* 06A0 */ lw     $a0, 0x28($sp)
/* 06A4 */ lw     $t0, GOT_gDLL_expgfx($gp)
/* 06A8 */ lw     $t0, 0x0($t0)
/* 06AC */ lw     $t1, 0x0($t0)
/* 06B0 */ lw     $t9, 0x18($t1)  # gDLL_expgfx[5]
/* 06B4 */ jalr   $t9
/* 06B8 */ nop
/* 06BC */ lw     $t2, 0x2C($sp)
/* 06C0 */ lw     $gp, 0x18($sp)
/* 06C4 */ lw     $t3, 0x24($sp)
/* 06C8 */ bnel   $t2, $zero, .L6F8
/* 06CC */ lw     $ra, 0x1C($sp)
/* 06D0 */ lw     $a0, 0x4($t3)
/* 06D4 */ beql   $a0, $zero, .L6F8
/* 06D8 */ lw     $ra, 0x1C($sp)
/* 06DC */ lw     $t9, GOT_objFreeObject($gp)
/* 06E0 */ jalr   $t9
/* 06E4 */ nop
/* 06E8 */ lw     $t4, 0x24($sp)
/* 06EC */ lw     $gp, 0x18($sp)
/* 06F0 */ sw     $zero, 0x4($t4)
/* 06F4 */ lw     $ra, 0x1C($sp)
.L6F8:
/* 06F8 */ addiu  $sp, $sp, 0x28
/* 06FC */ jr     $ra
/* 0700 */ nop

# export 5
glabel SB_CloudBall_getModelFlags
/* 0704 */ sw     $a0, 0x0($sp)
/* 0708 */ or     $v0, $zero, $zero
/* 070C */ jr     $ra
/* 0710 */ nop

# export 6
glabel SB_CloudBall_getStateSize
/* 0714 */ sw     $a0, 0x0($sp)
/* 0718 */ sw     $a1, 0x4($sp)
/* 071C */ addiu  $v0, $zero, 0x34
/* 0720 */ jr     $ra
/* 0724 */ nop
/* 0728 */ nop
/* 072C */ nop
