# DLL 252 (id 0x802B): Cannon (objects: Cannon)
# text 0x960, rodata 0x30, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   Cannon_ctor
dll_dtor   Cannon_dtor
dll_export Cannon_setup  # 0
dll_export Cannon_control  # 1
dll_export Cannon_update  # 2
dll_export Cannon_print  # 3
dll_export Cannon_free  # 4
dll_export Cannon_getModelFlags  # 5
dll_export Cannon_getStateSize  # 6
dll_header_end

dll_got
got_import diPrintf, 0x10
got_import gDLL_animseq, 0x14
got_import gDLL_partfx, 0x18
got_import gDLL_amsfx, 0x1C
got_import objSendMessageToAll, 0x20
got_import objFreeObject, 0x24
got_import objGetWorldPosition, 0x28
got_import objNewPlacement, 0x2C
got_import objSetupObject, 0x30
got_import mathSinF, 0x34
got_import mathCosF, 0x38
got_import camEnableShakeOffset, 0x3C
got_import camSetShake, 0x40
got_import objDrawModel, 0x44
got_import gDLL_expgfx, 0x48
dll_gp_relocs
    .word Cannon_setup
    .word Cannon_control
    .word Cannon_print
    .word Cannon_free
dll_data_relocs
dll_got_end

dll_text

glabel Cannon_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel Cannon_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel Cannon_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lui    $at, 0x42C8
/* 002C */ mtc1   $at, $f6
/* 0030 */ lwc1   $f4, 0x10($a0)
/* 0034 */ lbu    $t7, 0x18($a1)
/* 0038 */ lw     $v0, 0xB8($a0)
/* 003C */ sub.s  $f8, $f4, $f6
/* 0040 */ sll    $t8, $t7, 8
/* 0044 */ sh     $t8, 0x0($a0)
/* 0048 */ andi   $t0, $zero, 0xFF
/* 004C */ swc1   $f8, 0x10($a0)
/* 0050 */ lbu    $t9, 0x19($a1)
/* 0054 */ sw     $t9, 0xDC($a0)
/* 0058 */ bnez   $t0, .LAC
/* 005C */ sb     $zero, 0x18($v0)
/* 0060 */ lw     $v1, GOT_data($gp)
/* 0064 */ addiu  $t3, $zero, 0x46
/* 0068 */ mtc1   $zero, $f10
/* 006C */ addiu  $v1, $v1, %lo(data_0)
/* 0070 */ lh     $t1, 0x0($v1)
/* 0074 */ sh     $t1, 0x12($v0)
/* 0078 */ lh     $t2, 0x0($v1)
/* 007C */ subu   $t4, $t3, $t2
/* 0080 */ sh     $t4, 0x0($v1)
/* 0084 */ lbu    $t5, 0x19($a1)
/* 0088 */ sh     $zero, 0x16($v0)
/* 008C */ swc1   $f10, 0x0($v0)
/* 0090 */ sb     $t5, 0x19($v0)
/* 0094 */ lwc1   $f16, 0xC($a0)
/* 0098 */ swc1   $f16, 0x4($v0)
/* 009C */ lwc1   $f18, 0x10($a0)
/* 00A0 */ swc1   $f18, 0x8($v0)
/* 00A4 */ lwc1   $f4, 0x14($a0)
/* 00A8 */ swc1   $f4, 0xC($v0)
.LAC:
/* 00AC */ jr     $ra
/* 00B0 */ nop

# export 1
glabel Cannon_control
/* 00B4 */ lui    $gp, 0x0
/* 00B8 */ ori    $gp, $gp, 0x0
/* 00BC */ nop
/* 00C0 */ addiu  $sp, $sp, -0x60
/* 00C4 */ sw     $s0, 0x24($sp)
/* 00C8 */ or     $s0, $a0, $zero
/* 00CC */ sw     $ra, 0x2C($sp)
/* 00D0 */ sw     $gp, 0x28($sp)
/* 00D4 */ lw     $t9, GOT_diPrintf($gp)
/* 00D8 */ lw     $v1, 0xB8($s0)
/* 00DC */ lw     $a0, GOT_ro($gp)
/* 00E0 */ sw     $v1, 0x40($sp)
/* 00E4 */ jalr   $t9
/* 00E8 */ addiu  $a0, $a0, %lo(ro_0)
/* 00EC */ lw     $v1, 0x40($sp)
/* 00F0 */ lw     $gp, 0x28($sp)
/* 00F4 */ lhu    $t6, 0x16($v1)
/* 00F8 */ sltiu  $at, $t6, 0x5
/* 00FC */ beql   $at, $zero, .L878
/* 0100 */ lw     $ra, 0x2C($sp)
/* 0104 */ lw     $at, GOT_ro($gp)
/* 0108 */ sll    $t6, $t6, 2
/* 010C */ addu   $at, $at, $t6
/* 0110 */ lw     $t6, %lo(jtbl_8)($at)
/* 0114 */ addu   $t6, $t6, $gp
/* 0118 */ jr     $t6
/* 011C */ nop
.L120:
/* 0120 */ lh     $v0, 0x12($v1)
/* 0124 */ addiu  $t8, $zero, 0x1E
/* 0128 */ bltz   $v0, .L138
/* 012C */ addiu  $t7, $v0, -0x1
/* 0130 */ b      .L874
/* 0134 */ sh     $t7, 0x12($v1)
.L138:
/* 0138 */ mtc1   $zero, $f4
/* 013C */ lwc1   $f6, 0x4($v1)
/* 0140 */ addiu  $t9, $zero, 0x1
/* 0144 */ sh     $t8, 0x12($v1)
/* 0148 */ sh     $t9, 0x16($v1)
/* 014C */ swc1   $f4, 0x0($v1)
/* 0150 */ swc1   $f6, 0xC($s0)
/* 0154 */ lwc1   $f8, 0x8($v1)
/* 0158 */ swc1   $f8, 0x10($s0)
/* 015C */ lwc1   $f10, 0xC($v1)
/* 0160 */ b      .L874
/* 0164 */ swc1   $f10, 0x14($s0)
.L168:
/* 0168 */ lh     $t0, 0x12($v1)
/* 016C */ addiu  $t3, $zero, 0x2
/* 0170 */ addiu  $t4, $zero, 0x14
/* 0174 */ bltzl  $t0, .L1B4
/* 0178 */ mtc1   $zero, $f10
/* 017C */ lwc1   $f16, 0xC($s0)
/* 0180 */ lw     $at, GOT_ro($gp)
/* 0184 */ lwc1   $f18, 0x10($s0)
/* 0188 */ swc1   $f16, 0xC($s0)
/* 018C */ lwc1   $f4, %lo(ro_1C)($at)
/* 0190 */ lwc1   $f8, 0x14($s0)
/* 0194 */ add.s  $f6, $f18, $f4
/* 0198 */ swc1   $f8, 0x14($s0)
/* 019C */ swc1   $f6, 0x10($s0)
/* 01A0 */ lh     $t1, 0x12($v1)
/* 01A4 */ addiu  $t2, $t1, -0x1
/* 01A8 */ b      .L874
/* 01AC */ sh     $t2, 0x12($v1)
/* 01B0 */ mtc1   $zero, $f10
.L1B4:
/* 01B4 */ sh     $t3, 0x16($v1)
/* 01B8 */ sh     $t4, 0x12($v1)
/* 01BC */ b      .L874
/* 01C0 */ swc1   $f10, 0x0($v1)
.L1C4:
/* 01C4 */ lh     $v0, 0x12($v1)
/* 01C8 */ addiu  $t3, $zero, 0x3
/* 01CC */ bltz   $v0, .L3B8
/* 01D0 */ addiu  $t5, $v0, -0x1
/* 01D4 */ beqz   $s0, .L874
/* 01D8 */ sh     $t5, 0x12($v1)
/* 01DC */ lw     $v0, 0x54($s0)
/* 01E0 */ beql   $v0, $zero, .L878
/* 01E4 */ lw     $ra, 0x2C($sp)
/* 01E8 */ lh     $t6, 0x50($v0)
/* 01EC */ slti   $at, $t6, 0x46
/* 01F0 */ beql   $at, $zero, .L878
/* 01F4 */ lw     $ra, 0x2C($sp)
/* 01F8 */ lw     $t7, GOT_data($gp)
/* 01FC */ lw     $v1, 0x0($v0)
/* 0200 */ lw     $t7, %lo(data_4)($t7)
/* 0204 */ beql   $v1, $t7, .L878
/* 0208 */ lw     $ra, 0x2C($sp)
/* 020C */ lh     $t8, 0x44($v1)
/* 0210 */ addiu  $at, $zero, 0x29
/* 0214 */ bnel   $t8, $at, .L878
/* 0218 */ lw     $ra, 0x2C($sp)
/* 021C */ lh     $t9, 0x0($s0)
/* 0220 */ andi   $t0, $t9, 0x8000
/* 0224 */ beqz   $t0, .L27C
/* 0228 */ nop
/* 022C */ lw     $t1, GOT_gDLL_animseq($gp)
/* 0230 */ sw     $v1, 0x5C($sp)
/* 0234 */ lw     $t1, 0x0($t1)
/* 0238 */ lw     $t2, 0x0($t1)
/* 023C */ lw     $t9, 0x64($t2)  # gDLL_animseq[24]
/* 0240 */ jalr   $t9
/* 0244 */ nop
/* 0248 */ lw     $gp, 0x28($sp)
/* 024C */ addiu  $a0, $v0, -0x1
/* 0250 */ sll    $t3, $a0, 16
/* 0254 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 0258 */ sra    $a0, $t3, 16
/* 025C */ lw     $t5, 0x0($t5)
/* 0260 */ lw     $t6, 0x0($t5)
/* 0264 */ lw     $t9, 0x68($t6)  # gDLL_animseq[25]
/* 0268 */ jalr   $t9
/* 026C */ nop
/* 0270 */ lw     $gp, 0x28($sp)
/* 0274 */ b      .L2C4
/* 0278 */ nop
.L27C:
/* 027C */ lw     $t7, GOT_gDLL_animseq($gp)
/* 0280 */ sw     $v1, 0x5C($sp)
/* 0284 */ lw     $t7, 0x0($t7)
/* 0288 */ lw     $t8, 0x0($t7)
/* 028C */ lw     $t9, 0x6C($t8)  # gDLL_animseq[26]
/* 0290 */ jalr   $t9
/* 0294 */ nop
/* 0298 */ lw     $gp, 0x28($sp)
/* 029C */ addiu  $a0, $v0, -0x1
/* 02A0 */ sll    $t0, $a0, 16
/* 02A4 */ lw     $t2, GOT_gDLL_animseq($gp)
/* 02A8 */ sra    $a0, $t0, 16
/* 02AC */ lw     $t2, 0x0($t2)
/* 02B0 */ lw     $t3, 0x0($t2)
/* 02B4 */ lw     $t9, 0x70($t3)  # gDLL_animseq[27]
/* 02B8 */ jalr   $t9
/* 02BC */ nop
/* 02C0 */ lw     $gp, 0x28($sp)
.L2C4:
/* 02C4 */ lw     $t5, GOT_gDLL_partfx($gp)
/* 02C8 */ addiu  $t4, $zero, -0x1
/* 02CC */ sw     $t4, 0x10($sp)
/* 02D0 */ lw     $t5, 0x0($t5)
/* 02D4 */ sw     $zero, 0x14($sp)
/* 02D8 */ or     $a0, $s0, $zero
/* 02DC */ lw     $t6, 0x0($t5)
/* 02E0 */ addiu  $a1, $zero, 0x9
/* 02E4 */ or     $a2, $zero, $zero
/* 02E8 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 02EC */ addiu  $a3, $zero, 0x4
/* 02F0 */ jalr   $t9
/* 02F4 */ nop
/* 02F8 */ lw     $gp, 0x28($sp)
/* 02FC */ addiu  $t7, $zero, -0x1
/* 0300 */ sw     $t7, 0x10($sp)
/* 0304 */ lw     $t8, GOT_gDLL_partfx($gp)
/* 0308 */ sw     $zero, 0x14($sp)
/* 030C */ or     $a0, $s0, $zero
/* 0310 */ lw     $t8, 0x0($t8)
/* 0314 */ addiu  $a1, $zero, 0x5
/* 0318 */ or     $a2, $zero, $zero
/* 031C */ lw     $t0, 0x0($t8)
/* 0320 */ addiu  $a3, $zero, 0x4
/* 0324 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 0328 */ jalr   $t9
/* 032C */ nop
/* 0330 */ lw     $gp, 0x28($sp)
/* 0334 */ sw     $zero, 0x10($sp)
/* 0338 */ sw     $zero, 0x14($sp)
/* 033C */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0340 */ sw     $zero, 0x18($sp)
/* 0344 */ or     $a0, $zero, $zero
/* 0348 */ lw     $t1, 0x0($t1)
/* 034C */ addiu  $a1, $zero, 0x18
/* 0350 */ addiu  $a2, $zero, 0x7F
/* 0354 */ lw     $t2, 0x0($t1)
/* 0358 */ or     $a3, $zero, $zero
/* 035C */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 0360 */ jalr   $t9
/* 0364 */ nop
/* 0368 */ lw     $gp, 0x28($sp)
/* 036C */ addiu  $a0, $zero, 0x36
/* 0370 */ or     $a1, $zero, $zero
/* 0374 */ lw     $t9, GOT_objSendMessageToAll($gp)
/* 0378 */ or     $a2, $zero, $zero
/* 037C */ lui    $a3, 0xE
/* 0380 */ jalr   $t9
/* 0384 */ sw     $s0, 0x10($sp)
/* 0388 */ lw     $gp, 0x28($sp)
/* 038C */ lw     $a0, 0x5C($sp)
/* 0390 */ lw     $t9, GOT_objFreeObject($gp)
/* 0394 */ jalr   $t9
/* 0398 */ nop
/* 039C */ lw     $gp, 0x28($sp)
/* 03A0 */ or     $a0, $s0, $zero
/* 03A4 */ lw     $t9, GOT_objFreeObject($gp)
/* 03A8 */ jalr   $t9
/* 03AC */ nop
/* 03B0 */ b      .L874
/* 03B4 */ lw     $gp, 0x28($sp)
.L3B8:
/* 03B8 */ sh     $zero, 0x12($v1)
/* 03BC */ b      .L874
/* 03C0 */ sh     $t3, 0x16($v1)
.L3C4:
/* 03C4 */ lw     $t9, GOT_objGetWorldPosition($gp)
/* 03C8 */ or     $a0, $s0, $zero
/* 03CC */ addiu  $a1, $sp, 0x50
/* 03D0 */ addiu  $a2, $sp, 0x4C
/* 03D4 */ addiu  $a3, $sp, 0x48
/* 03D8 */ jalr   $t9
/* 03DC */ sw     $v1, 0x40($sp)
/* 03E0 */ lw     $gp, 0x28($sp)
/* 03E4 */ addiu  $a0, $zero, 0x18
/* 03E8 */ addiu  $a1, $zero, 0x2B
/* 03EC */ lw     $t9, GOT_objNewPlacement($gp)
/* 03F0 */ jalr   $t9
/* 03F4 */ nop
/* 03F8 */ lwc1   $f16, 0x50($sp)
/* 03FC */ lw     $gp, 0x28($sp)
/* 0400 */ lui    $at, 0x41F0
/* 0404 */ swc1   $f16, 0x8($v0)
/* 0408 */ lwc1   $f18, 0x4C($sp)
/* 040C */ mtc1   $at, $f4
/* 0410 */ or     $a0, $v0, $zero
/* 0414 */ addiu  $a1, $zero, 0x5
/* 0418 */ add.s  $f6, $f18, $f4
/* 041C */ addiu  $a2, $zero, -0x1
/* 0420 */ addiu  $a3, $zero, -0x1
/* 0424 */ swc1   $f6, 0xC($v0)
/* 0428 */ lwc1   $f8, 0x48($sp)
/* 042C */ swc1   $f8, 0x10($v0)
/* 0430 */ lw     $t9, GOT_objSetupObject($gp)
/* 0434 */ sw     $zero, 0x10($sp)
/* 0438 */ jalr   $t9
/* 043C */ nop
/* 0440 */ sw     $v0, 0x5C($sp)
/* 0444 */ lw     $a1, 0x30($s0)
/* 0448 */ lw     $gp, 0x28($sp)
/* 044C */ lw     $v1, 0x40($sp)
/* 0450 */ beqz   $a1, .L468
/* 0454 */ lh     $a0, 0x0($s0)
/* 0458 */ lh     $t4, 0x0($a1)
/* 045C */ addu   $a0, $a0, $t4
/* 0460 */ sll    $t5, $a0, 16
/* 0464 */ sra    $a0, $t5, 16
.L468:
/* 0468 */ lw     $t9, GOT_mathSinF($gp)
/* 046C */ addiu  $a0, $a0, 0x4000
/* 0470 */ sll    $t7, $a0, 16
/* 0474 */ sra    $a0, $t7, 16
/* 0478 */ sh     $a0, 0x46($sp)
/* 047C */ jalr   $t9
/* 0480 */ sw     $v1, 0x40($sp)
/* 0484 */ lui    $at, 0x40E0
/* 0488 */ mtc1   $at, $f10
/* 048C */ lw     $t0, 0x5C($sp)
/* 0490 */ lw     $gp, 0x28($sp)
/* 0494 */ mul.s  $f16, $f0, $f10
/* 0498 */ lh     $a0, 0x46($sp)
/* 049C */ swc1   $f16, 0x24($t0)
/* 04A0 */ lw     $t9, GOT_mathCosF($gp)
/* 04A4 */ jalr   $t9
/* 04A8 */ nop
/* 04AC */ lui    $at, 0x40E0
/* 04B0 */ mtc1   $at, $f18
/* 04B4 */ lw     $t1, 0x5C($sp)
/* 04B8 */ lw     $gp, 0x28($sp)
/* 04BC */ mul.s  $f4, $f0, $f18
/* 04C0 */ lh     $a0, 0x46($sp)
/* 04C4 */ swc1   $f4, 0x2C($t1)
/* 04C8 */ lw     $t9, GOT_mathSinF($gp)
/* 04CC */ jalr   $t9
/* 04D0 */ nop
/* 04D4 */ lui    $at, 0x42A0
/* 04D8 */ mtc1   $at, $f8
/* 04DC */ lw     $v0, 0x5C($sp)
/* 04E0 */ lw     $gp, 0x28($sp)
/* 04E4 */ mul.s  $f10, $f0, $f8
/* 04E8 */ lwc1   $f6, 0xC($v0)
/* 04EC */ lh     $a0, 0x46($sp)
/* 04F0 */ add.s  $f16, $f6, $f10
/* 04F4 */ swc1   $f16, 0xC($v0)
/* 04F8 */ lw     $t9, GOT_mathCosF($gp)
/* 04FC */ jalr   $t9
/* 0500 */ nop
/* 0504 */ lui    $at, 0x42A0
/* 0508 */ mtc1   $at, $f4
/* 050C */ lw     $t2, 0x5C($sp)
/* 0510 */ lw     $gp, 0x28($sp)
/* 0514 */ mul.s  $f8, $f0, $f4
/* 0518 */ lwc1   $f18, 0x14($t2)
/* 051C */ addiu  $t9, $zero, 0x12C
/* 0520 */ sw     $t9, 0xDC($t2)
/* 0524 */ add.s  $f6, $f18, $f8
/* 0528 */ swc1   $f6, 0x14($t2)
/* 052C */ lw     $t9, GOT_camEnableShakeOffset($gp)
/* 0530 */ jalr   $t9
/* 0534 */ nop
/* 0538 */ lw     $gp, 0x28($sp)
/* 053C */ lw     $t9, GOT_camSetShake($gp)
/* 0540 */ lw     $at, GOT_ro($gp)
/* 0544 */ jalr   $t9
/* 0548 */ lwc1   $f12, %lo(ro_20)($at)
/* 054C */ lw     $gp, 0x28($sp)
/* 0550 */ addiu  $t3, $zero, -0x1
/* 0554 */ sw     $t3, 0x10($sp)
/* 0558 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 055C */ sw     $zero, 0x14($sp)
/* 0560 */ or     $a0, $s0, $zero
/* 0564 */ lw     $t4, 0x0($t4)
/* 0568 */ addiu  $a1, $zero, 0x69
/* 056C */ or     $a2, $zero, $zero
/* 0570 */ lw     $t5, 0x0($t4)
/* 0574 */ addiu  $a3, $zero, 0x4
/* 0578 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 057C */ jalr   $t9
/* 0580 */ nop
/* 0584 */ lw     $gp, 0x28($sp)
/* 0588 */ addiu  $t6, $zero, -0x1
/* 058C */ sw     $t6, 0x10($sp)
/* 0590 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 0594 */ sw     $zero, 0x14($sp)
/* 0598 */ or     $a0, $s0, $zero
/* 059C */ lw     $t7, 0x0($t7)
/* 05A0 */ addiu  $a1, $zero, 0x2
/* 05A4 */ or     $a2, $zero, $zero
/* 05A8 */ lw     $t8, 0x0($t7)
/* 05AC */ addiu  $a3, $zero, 0x4
/* 05B0 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 05B4 */ jalr   $t9
/* 05B8 */ nop
/* 05BC */ lw     $gp, 0x28($sp)
/* 05C0 */ sw     $zero, 0x10($sp)
/* 05C4 */ sw     $zero, 0x14($sp)
/* 05C8 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 05CC */ sw     $zero, 0x18($sp)
/* 05D0 */ or     $a0, $zero, $zero
/* 05D4 */ lw     $t0, 0x0($t0)
/* 05D8 */ addiu  $a1, $zero, 0x96
/* 05DC */ addiu  $a2, $zero, 0x7F
/* 05E0 */ lw     $t1, 0x0($t0)
/* 05E4 */ or     $a3, $zero, $zero
/* 05E8 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 05EC */ jalr   $t9
/* 05F0 */ nop
/* 05F4 */ lw     $v1, 0x40($sp)
/* 05F8 */ lw     $gp, 0x28($sp)
/* 05FC */ mtc1   $zero, $f10
/* 0600 */ addiu  $t2, $zero, 0x4
/* 0604 */ addiu  $t3, $zero, 0x14
/* 0608 */ addiu  $t4, $zero, 0x1E
/* 060C */ sh     $t2, 0x16($v1)
/* 0610 */ sh     $t3, 0x12($v1)
/* 0614 */ sh     $t4, 0x14($v1)
/* 0618 */ b      .L874
/* 061C */ swc1   $f10, 0x0($v1)
.L620:
/* 0620 */ lh     $v0, 0x12($v1)
/* 0624 */ bltz   $v0, .L81C
/* 0628 */ addiu  $t5, $v0, -0x1
/* 062C */ beqz   $s0, .L874
/* 0630 */ sh     $t5, 0x12($v1)
/* 0634 */ lw     $v0, 0x54($s0)
/* 0638 */ beql   $v0, $zero, .L878
/* 063C */ lw     $ra, 0x2C($sp)
/* 0640 */ lh     $t6, 0x50($v0)
/* 0644 */ slti   $at, $t6, 0x46
/* 0648 */ beql   $at, $zero, .L878
/* 064C */ lw     $ra, 0x2C($sp)
/* 0650 */ lw     $t7, GOT_data($gp)
/* 0654 */ lw     $v1, 0x0($v0)
/* 0658 */ lw     $t7, %lo(data_4)($t7)
/* 065C */ beql   $v1, $t7, .L878
/* 0660 */ lw     $ra, 0x2C($sp)
/* 0664 */ lh     $t8, 0x44($v1)
/* 0668 */ addiu  $at, $zero, 0x29
/* 066C */ bnel   $t8, $at, .L878
/* 0670 */ lw     $ra, 0x2C($sp)
/* 0674 */ lh     $t0, 0x0($s0)
/* 0678 */ andi   $t1, $t0, 0x8000
/* 067C */ beqz   $t1, .L6D4
/* 0680 */ nop
/* 0684 */ lw     $t9, GOT_gDLL_animseq($gp)
/* 0688 */ sw     $v1, 0x5C($sp)
/* 068C */ lw     $t9, 0x0($t9)
/* 0690 */ lw     $t2, 0x0($t9)
/* 0694 */ lw     $t9, 0x64($t2)  # gDLL_animseq[24]
/* 0698 */ jalr   $t9
/* 069C */ nop
/* 06A0 */ lw     $gp, 0x28($sp)
/* 06A4 */ addiu  $a0, $v0, -0x1
/* 06A8 */ sll    $t3, $a0, 16
/* 06AC */ lw     $t5, GOT_gDLL_animseq($gp)
/* 06B0 */ sra    $a0, $t3, 16
/* 06B4 */ lw     $t5, 0x0($t5)
/* 06B8 */ lw     $t6, 0x0($t5)
/* 06BC */ lw     $t9, 0x68($t6)  # gDLL_animseq[25]
/* 06C0 */ jalr   $t9
/* 06C4 */ nop
/* 06C8 */ lw     $gp, 0x28($sp)
/* 06CC */ b      .L71C
/* 06D0 */ nop
.L6D4:
/* 06D4 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 06D8 */ sw     $v1, 0x5C($sp)
/* 06DC */ lw     $t7, 0x0($t7)
/* 06E0 */ lw     $t8, 0x0($t7)
/* 06E4 */ lw     $t9, 0x6C($t8)  # gDLL_animseq[26]
/* 06E8 */ jalr   $t9
/* 06EC */ nop
/* 06F0 */ lw     $gp, 0x28($sp)
/* 06F4 */ addiu  $a0, $v0, -0x1
/* 06F8 */ sll    $t0, $a0, 16
/* 06FC */ lw     $t2, GOT_gDLL_animseq($gp)
/* 0700 */ sra    $a0, $t0, 16
/* 0704 */ lw     $t2, 0x0($t2)
/* 0708 */ lw     $t3, 0x0($t2)
/* 070C */ lw     $t9, 0x70($t3)  # gDLL_animseq[27]
/* 0710 */ jalr   $t9
/* 0714 */ nop
/* 0718 */ lw     $gp, 0x28($sp)
.L71C:
/* 071C */ lw     $t5, GOT_gDLL_partfx($gp)
/* 0720 */ addiu  $t4, $zero, -0x1
/* 0724 */ sw     $t4, 0x10($sp)
/* 0728 */ lw     $t5, 0x0($t5)
/* 072C */ sw     $zero, 0x14($sp)
/* 0730 */ or     $a0, $s0, $zero
/* 0734 */ lw     $t6, 0x0($t5)
/* 0738 */ addiu  $a1, $zero, 0x9
/* 073C */ or     $a2, $zero, $zero
/* 0740 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 0744 */ addiu  $a3, $zero, 0x4
/* 0748 */ jalr   $t9
/* 074C */ nop
/* 0750 */ lw     $gp, 0x28($sp)
/* 0754 */ addiu  $t7, $zero, -0x1
/* 0758 */ sw     $t7, 0x10($sp)
/* 075C */ lw     $t8, GOT_gDLL_partfx($gp)
/* 0760 */ sw     $zero, 0x14($sp)
/* 0764 */ or     $a0, $s0, $zero
/* 0768 */ lw     $t8, 0x0($t8)
/* 076C */ addiu  $a1, $zero, 0x5
/* 0770 */ or     $a2, $zero, $zero
/* 0774 */ lw     $t0, 0x0($t8)
/* 0778 */ addiu  $a3, $zero, 0x4
/* 077C */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 0780 */ jalr   $t9
/* 0784 */ nop
/* 0788 */ lw     $gp, 0x28($sp)
/* 078C */ sw     $zero, 0x10($sp)
/* 0790 */ sw     $zero, 0x14($sp)
/* 0794 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0798 */ sw     $zero, 0x18($sp)
/* 079C */ or     $a0, $zero, $zero
/* 07A0 */ lw     $t1, 0x0($t1)
/* 07A4 */ addiu  $a1, $zero, 0x18
/* 07A8 */ addiu  $a2, $zero, 0x7F
/* 07AC */ lw     $t2, 0x0($t1)
/* 07B0 */ or     $a3, $zero, $zero
/* 07B4 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 07B8 */ jalr   $t9
/* 07BC */ nop
/* 07C0 */ lw     $gp, 0x28($sp)
/* 07C4 */ lw     $t3, 0x5C($sp)
/* 07C8 */ addiu  $a0, $zero, 0x36
/* 07CC */ lw     $t9, GOT_objSendMessageToAll($gp)
/* 07D0 */ lw     $at, GOT_data($gp)
/* 07D4 */ or     $a1, $zero, $zero
/* 07D8 */ or     $a2, $zero, $zero
/* 07DC */ lui    $a3, 0xE
/* 07E0 */ sw     $s0, 0x10($sp)
/* 07E4 */ jalr   $t9
/* 07E8 */ sw     $t3, %lo(data_4)($at)
/* 07EC */ lw     $gp, 0x28($sp)
/* 07F0 */ lw     $a0, 0x5C($sp)
/* 07F4 */ lw     $t9, GOT_objFreeObject($gp)
/* 07F8 */ jalr   $t9
/* 07FC */ nop
/* 0800 */ lw     $gp, 0x28($sp)
/* 0804 */ or     $a0, $s0, $zero
/* 0808 */ lw     $t9, GOT_objFreeObject($gp)
/* 080C */ jalr   $t9
/* 0810 */ nop
/* 0814 */ b      .L874
/* 0818 */ lw     $gp, 0x28($sp)
.L81C:
/* 081C */ lh     $t4, 0x14($v1)
/* 0820 */ addiu  $t7, $zero, 0x14
/* 0824 */ bltzl  $t4, .L864
/* 0828 */ mtc1   $zero, $f10
/* 082C */ lwc1   $f16, 0xC($s0)
/* 0830 */ lw     $at, GOT_ro($gp)
/* 0834 */ lwc1   $f4, 0x10($s0)
/* 0838 */ swc1   $f16, 0xC($s0)
/* 083C */ lwc1   $f18, %lo(ro_24)($at)
/* 0840 */ lwc1   $f6, 0x14($s0)
/* 0844 */ sub.s  $f8, $f4, $f18
/* 0848 */ swc1   $f6, 0x14($s0)
/* 084C */ swc1   $f8, 0x10($s0)
/* 0850 */ lh     $t5, 0x14($v1)
/* 0854 */ addiu  $t6, $t5, -0x1
/* 0858 */ b      .L874
/* 085C */ sh     $t6, 0x14($v1)
/* 0860 */ mtc1   $zero, $f10
.L864:
/* 0864 */ sh     $zero, 0x16($v1)
/* 0868 */ sh     $t7, 0x12($v1)
/* 086C */ sh     $zero, 0x14($v1)
/* 0870 */ swc1   $f10, 0x0($v1)
.L874:
/* 0874 */ lw     $ra, 0x2C($sp)
.L878:
/* 0878 */ lw     $s0, 0x24($sp)
/* 087C */ addiu  $sp, $sp, 0x60
/* 0880 */ jr     $ra
/* 0884 */ nop

# export 2
glabel Cannon_update
/* 0888 */ sw     $a0, 0x0($sp)
/* 088C */ jr     $ra
/* 0890 */ nop

# export 3
glabel Cannon_print
/* 0894 */ lui    $gp, 0x0
/* 0898 */ ori    $gp, $gp, 0x0
/* 089C */ nop
/* 08A0 */ addiu  $sp, $sp, -0x28
/* 08A4 */ sw     $ra, 0x24($sp)
/* 08A8 */ sw     $gp, 0x20($sp)
/* 08AC */ lb     $t6, 0x3F($sp)
/* 08B0 */ lw     $t7, 0x38($sp)
/* 08B4 */ lui    $at, 0x3F80
/* 08B8 */ beql   $t6, $zero, .L8DC
/* 08BC */ lw     $ra, 0x24($sp)
/* 08C0 */ lw     $t9, GOT_objDrawModel($gp)
/* 08C4 */ mtc1   $at, $f18
/* 08C8 */ sw     $t7, 0x10($sp)
/* 08CC */ jalr   $t9
/* 08D0 */ swc1   $f18, 0x14($sp)
/* 08D4 */ lw     $gp, 0x20($sp)
/* 08D8 */ lw     $ra, 0x24($sp)
.L8DC:
/* 08DC */ addiu  $sp, $sp, 0x28
/* 08E0 */ jr     $ra
/* 08E4 */ nop

# export 4
glabel Cannon_free
/* 08E8 */ lui    $gp, 0x0
/* 08EC */ ori    $gp, $gp, 0x0
/* 08F0 */ nop
/* 08F4 */ addiu  $sp, $sp, -0x20
/* 08F8 */ sw     $ra, 0x1C($sp)
/* 08FC */ sw     $gp, 0x18($sp)
/* 0900 */ sw     $a1, 0x24($sp)
/* 0904 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 0908 */ lw     $t6, 0x0($t6)
/* 090C */ lw     $t7, 0x0($t6)
/* 0910 */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 0914 */ jalr   $t9
/* 0918 */ nop
/* 091C */ lw     $gp, 0x18($sp)
/* 0920 */ lw     $ra, 0x1C($sp)
/* 0924 */ addiu  $sp, $sp, 0x20
/* 0928 */ jr     $ra
/* 092C */ nop

# export 5
glabel Cannon_getModelFlags
/* 0930 */ sw     $a0, 0x0($sp)
/* 0934 */ addiu  $v0, $zero, 0x9
/* 0938 */ jr     $ra
/* 093C */ nop

# export 6
glabel Cannon_getStateSize
/* 0940 */ sw     $a0, 0x0($sp)
/* 0944 */ sw     $a1, 0x4($sp)
/* 0948 */ addiu  $v0, $zero, 0x1C
/* 094C */ jr     $ra
/* 0950 */ nop
/* 0954 */ nop
/* 0958 */ nop
/* 095C */ nop

dll_rodata
ro_0:
    .asciz "CANNON\n"
    .balign 4
jtbl_8:
    .gpword .L120
    .gpword .L168
    .gpword .L1C4
    .gpword .L3C4
    .gpword .L620
ro_1C:
    .word 0x400CCCCD  # 2.2f
ro_20:
    .word 0x3F666666  # 0.9f
ro_24:
    .word 0x400CCCCD  # 2.2f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00460000
data_4:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
