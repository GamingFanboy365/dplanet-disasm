# DLL 520 (id 0x8137): SHBirchTree (objects: SHBirchTree, SC_MusicTree, SC_BirchTree)
# text 0x1110, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   SHBirchTree_ctor
dll_dtor   SHBirchTree_dtor
dll_export SHBirchTree_setup  # 0
dll_export SHBirchTree_control  # 1
dll_export SHBirchTree_update  # 2
dll_export SHBirchTree_print  # 3
dll_export SHBirchTree_free  # 4
dll_export SHBirchTree_getModelFlags  # 5
dll_export SHBirchTree_getStateSize  # 6
dll_header_end

dll_got
got_import objSetAnim, 0x10
got_import objAdvanceAnim, 0x14
got_import objSetHitCylinder, 0x18
got_import D_8008C958, 0x1C
got_import objGetHit, 0x20
got_import gDLL_amsfx, 0x24
got_import objAddHit, 0x28
got_import objGetPlayer, 0x2C
got_import sqrtf, 0x30
got_import mathRnd, 0x34
got_import gDLL_partfx, 0x38
got_import objSetNextTint, 0x3C
got_import objDrawModel, 0x40
got_import objGetAttachPoint, 0x44
got_import bitTableSet, 0x48
got_import D_8008C950, 0x4C
got_import objNewPlacement, 0x50
got_import objSetupObject, 0x54
dll_gp_relocs
    .word SHBirchTree_setup
    .word SHBirchTree_control
    .word SHBirchTree_print
    .word SHBirchTree_dropLeaves
    .word SHBirchTree_playNote
    .word SHBirchTree_updateFruit
    .word SHBirchTree_spawnFruit
dll_data_relocs
dll_got_end

dll_text

glabel SHBirchTree_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SHBirchTree_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SHBirchTree_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x50
/* 0028 */ sw     $s2, 0x1C($sp)
/* 002C */ sw     $s0, 0x14($sp)
/* 0030 */ mtc1   $zero, $f2
/* 0034 */ or     $s0, $a1, $zero
/* 0038 */ or     $s2, $a0, $zero
/* 003C */ sw     $ra, 0x24($sp)
/* 0040 */ sw     $gp, 0x20($sp)
/* 0044 */ sw     $s1, 0x18($sp)
/* 0048 */ sw     $a2, 0x58($sp)
/* 004C */ lw     $at, GOT_ro($gp)
/* 0050 */ lw     $s1, 0xB8($s2)
/* 0054 */ mtc1   $zero, $f6
/* 0058 */ lwc1   $f4, %lo(ro_0)($at)
/* 005C */ swc1   $f2, 0x4($s1)
/* 0060 */ mfc1   $a2, $f2
/* 0064 */ swc1   $f4, 0x0($s1)
/* 0068 */ lbu    $t6, 0x1B($s0)
/* 006C */ or     $a0, $s2, $zero
/* 0070 */ or     $a1, $zero, $zero
/* 0074 */ sll    $t7, $t6, 1
/* 0078 */ sh     $t7, 0x10($s1)
/* 007C */ lbu    $t8, 0x23($s0)
/* 0080 */ swc1   $f6, 0xC($s1)
/* 0084 */ or     $a3, $zero, $zero
/* 0088 */ sb     $t8, 0x14($s1)
/* 008C */ lbu    $t9, 0x18($s0)
/* 0090 */ addiu  $t0, $t9, -0x7F
/* 0094 */ sll    $t1, $t0, 7
/* 0098 */ sh     $t1, 0x4($s2)
/* 009C */ lbu    $t2, 0x19($s0)
/* 00A0 */ addiu  $t3, $t2, -0x7F
/* 00A4 */ sll    $t4, $t3, 7
/* 00A8 */ sh     $t4, 0x2($s2)
/* 00AC */ lbu    $t5, 0x1A($s0)
/* 00B0 */ sll    $t6, $t5, 8
/* 00B4 */ sh     $t6, 0x0($s2)
/* 00B8 */ lwc1   $f0, 0x1C($s0)
/* 00BC */ swc1   $f0, 0x8($s1)
/* 00C0 */ swc1   $f0, 0x8($s2)
/* 00C4 */ lw     $t9, GOT_objSetAnim($gp)
/* 00C8 */ jalr   $t9
/* 00CC */ nop
/* 00D0 */ lw     $gp, 0x20($sp)
/* 00D4 */ lui    $at, 0x3F80
/* 00D8 */ mtc1   $at, $f0
/* 00DC */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 00E0 */ or     $a0, $s2, $zero
/* 00E4 */ mfc1   $a1, $f0
/* 00E8 */ mfc1   $a2, $f0
/* 00EC */ jalr   $t9
/* 00F0 */ addiu  $a3, $sp, 0x30
/* 00F4 */ lui    $at, 0x4170
/* 00F8 */ mtc1   $at, $f8
/* 00FC */ lwc1   $f0, 0x8($s1)
/* 0100 */ lui    $at, 0x437F
/* 0104 */ mtc1   $at, $f18
/* 0108 */ mul.s  $f10, $f0, $f8
/* 010C */ lw     $gp, 0x20($sp)
/* 0110 */ or     $a0, $s2, $zero
/* 0114 */ mul.s  $f4, $f0, $f18
/* 0118 */ lw     $t9, GOT_objSetHitCylinder($gp)
/* 011C */ addiu  $a2, $zero, -0x5
/* 0120 */ trunc.w.s $f16, $f10
/* 0124 */ trunc.w.s $f6, $f4
/* 0128 */ mfc1   $a1, $f16
/* 012C */ mfc1   $a3, $f6
/* 0130 */ sll    $t8, $a1, 16
/* 0134 */ sra    $a1, $t8, 16
/* 0138 */ sll    $t1, $a3, 16
/* 013C */ jalr   $t9
/* 0140 */ sra    $a3, $t1, 16
/* 0144 */ lw     $gp, 0x20($sp)
/* 0148 */ sw     $zero, 0xE0($s2)
/* 014C */ lbu    $t3, 0x14($s1)
/* 0150 */ andi   $t4, $t3, 0xC0
/* 0154 */ bnel   $t4, $zero, .L16C
/* 0158 */ lhu    $t7, 0xB0($s2)
/* 015C */ lbu    $t5, 0xAF($s2)
/* 0160 */ ori    $t6, $t5, 0x8
/* 0164 */ sb     $t6, 0xAF($s2)
/* 0168 */ lhu    $t7, 0xB0($s2)
.L16C:
/* 016C */ ori    $t8, $t7, 0x2000
/* 0170 */ sh     $t8, 0xB0($s2)
/* 0174 */ lw     $ra, 0x24($sp)
/* 0178 */ lw     $s0, 0x14($sp)
/* 017C */ lw     $s1, 0x18($sp)
/* 0180 */ lw     $s2, 0x1C($sp)
/* 0184 */ jr     $ra
/* 0188 */ addiu  $sp, $sp, 0x50

# export 1
glabel SHBirchTree_control
/* 018C */ lui    $gp, 0x0
/* 0190 */ ori    $gp, $gp, 0x0
/* 0194 */ nop
/* 0198 */ addiu  $sp, $sp, -0xB0
/* 019C */ sw     $s3, 0x34($sp)
/* 01A0 */ or     $s3, $a0, $zero
/* 01A4 */ sw     $ra, 0x3C($sp)
/* 01A8 */ sw     $gp, 0x38($sp)
/* 01AC */ sw     $s2, 0x30($sp)
/* 01B0 */ sw     $s1, 0x2C($sp)
/* 01B4 */ sw     $s0, 0x28($sp)
/* 01B8 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 01BC */ lw     $s2, 0xB8($s3)
/* 01C0 */ lw     $a2, GOT_D_8008C958($gp)
/* 01C4 */ or     $a0, $s3, $zero
/* 01C8 */ addiu  $a3, $sp, 0x54
/* 01CC */ lw     $a1, 0x0($s2)
/* 01D0 */ jalr   $t9
/* 01D4 */ lw     $a2, 0x0($a2)
/* 01D8 */ lbu    $t6, 0x14($s2)
/* 01DC */ lw     $gp, 0x38($sp)
/* 01E0 */ not    $t7, $t6
/* 01E4 */ andi   $t8, $t7, 0xF
/* 01E8 */ andi   $t9, $t8, 0xFF
/* 01EC */ beqz   $t9, .L798
/* 01F0 */ sb     $t8, 0x7C($sp)
/* 01F4 */ lwc1   $f0, 0xC($s2)
/* 01F8 */ mtc1   $zero, $f4
/* 01FC */ nop
/* 0200 */ c.lt.s $f4, $f0
/* 0204 */ nop
/* 0208 */ bc1f   .L220
/* 020C */ nop
/* 0210 */ lw     $at, GOT_D_8008C958($gp)
/* 0214 */ lwc1   $f6, 0x0($at)
/* 0218 */ sub.s  $f8, $f0, $f6
/* 021C */ swc1   $f8, 0xC($s2)
.L220:
/* 0220 */ lw     $at, GOT_ro($gp)
/* 0224 */ lwc1   $f0, 0x0($s2)
/* 0228 */ lwc1   $f10, %lo(ro_4)($at)
/* 022C */ c.lt.s $f10, $f0
/* 0230 */ nop
/* 0234 */ bc1fl  .L250
/* 0238 */ lbu    $v0, 0x14($s2)
/* 023C */ lw     $at, GOT_ro($gp)
/* 0240 */ lwc1   $f16, %lo(ro_8)($at)
/* 0244 */ sub.s  $f18, $f0, $f16
/* 0248 */ swc1   $f18, 0x0($s2)
/* 024C */ lbu    $v0, 0x14($s2)
.L250:
/* 0250 */ andi   $t0, $v0, 0x80
/* 0254 */ beql   $t0, $zero, .L280
/* 0258 */ andi   $t1, $v0, 0x20
/* 025C */ lw     $t9, GOT_text($gp)
/* 0260 */ or     $a0, $s3, $zero
/* 0264 */ or     $a1, $s2, $zero
/* 0268 */ addiu  $t9, $t9, %lo(SHBirchTree_updateFruit)
/* 026C */ jalr   $t9
/* 0270 */ nop
/* 0274 */ lw     $gp, 0x38($sp)
/* 0278 */ lbu    $v0, 0x14($s2)
/* 027C */ andi   $t1, $v0, 0x20
.L280:
/* 0280 */ beqz   $t1, .L3FC
/* 0284 */ or     $a0, $s3, $zero
/* 0288 */ lw     $t9, GOT_objGetHit($gp)
/* 028C */ addiu  $a1, $sp, 0xA4
/* 0290 */ addiu  $a2, $sp, 0x78
/* 0294 */ jalr   $t9
/* 0298 */ addiu  $a3, $sp, 0x74
/* 029C */ beqz   $v0, .L3FC
/* 02A0 */ lw     $gp, 0x38($sp)
/* 02A4 */ lbu    $t2, 0x14($s2)
/* 02A8 */ andi   $t3, $t2, 0x40
/* 02AC */ beqz   $t3, .L2D4
/* 02B0 */ nop
/* 02B4 */ lw     $t9, GOT_text($gp)
/* 02B8 */ or     $a0, $s3, $zero
/* 02BC */ or     $a1, $s2, $zero
/* 02C0 */ addiu  $t9, $t9, %lo(SHBirchTree_playNote)
/* 02C4 */ jalr   $t9
/* 02C8 */ lbu    $a2, 0x7C($sp)
/* 02CC */ b      .L388
/* 02D0 */ lw     $gp, 0x38($sp)
.L2D4:
/* 02D4 */ lw     $s0, GOT_gDLL_amsfx($gp)
/* 02D8 */ sw     $zero, 0x10($sp)
/* 02DC */ sw     $zero, 0x14($sp)
/* 02E0 */ lw     $t4, 0x0($s0)
/* 02E4 */ sw     $zero, 0x18($sp)
/* 02E8 */ or     $a0, $s3, $zero
/* 02EC */ lw     $t5, 0x0($t4)
/* 02F0 */ addiu  $a1, $zero, 0x544
/* 02F4 */ addiu  $a2, $zero, 0x7F
/* 02F8 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 02FC */ or     $a3, $zero, $zero
/* 0300 */ jalr   $t9
/* 0304 */ nop
/* 0308 */ lw     $t6, 0x0($s0)
/* 030C */ sw     $zero, 0x10($sp)
/* 0310 */ sw     $zero, 0x14($sp)
/* 0314 */ sw     $zero, 0x18($sp)
/* 0318 */ lw     $t7, 0x0($t6)
/* 031C */ lw     $gp, 0x38($sp)
/* 0320 */ or     $a0, $s3, $zero
/* 0324 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0328 */ addiu  $a1, $zero, 0x5D7
/* 032C */ addiu  $a2, $zero, 0x7F
/* 0330 */ jalr   $t9
/* 0334 */ or     $a3, $zero, $zero
/* 0338 */ lui    $at, 0x4304
/* 033C */ mtc1   $at, $f6
/* 0340 */ lwc1   $f4, 0x8($s2)
/* 0344 */ lw     $gp, 0x38($sp)
/* 0348 */ sw     $zero, 0x14($sp)
/* 034C */ mul.s  $f8, $f4, $f6
/* 0350 */ lw     $t9, GOT_text($gp)
/* 0354 */ or     $a0, $s3, $zero
/* 0358 */ or     $a1, $s2, $zero
/* 035C */ addiu  $t9, $t9, %lo(SHBirchTree_dropLeaves)
/* 0360 */ addiu  $a2, $zero, 0x32
/* 0364 */ lbu    $a3, 0x7C($sp)
/* 0368 */ trunc.w.s $f10, $f8
/* 036C */ mfc1   $t0, $f10
/* 0370 */ jalr   $t9
/* 0374 */ sw     $t0, 0x10($sp)
/* 0378 */ lw     $gp, 0x38($sp)
/* 037C */ lw     $at, GOT_ro($gp)
/* 0380 */ lwc1   $f16, %lo(ro_C)($at)
/* 0384 */ swc1   $f16, 0x0($s2)
.L388:
/* 0388 */ lbu    $t1, 0x14($s2)
/* 038C */ or     $s1, $zero, $zero
/* 0390 */ or     $s0, $s2, $zero
/* 0394 */ andi   $t2, $t1, 0x80
/* 0398 */ beqz   $t2, .L3FC
/* 039C */ nop
.L3A0:
/* 03A0 */ lw     $a0, 0x18($s0)
/* 03A4 */ beql   $a0, $zero, .L3F0
/* 03A8 */ addiu  $s1, $s1, 0x4
/* 03AC */ lw     $t3, 0x68($a0)
/* 03B0 */ lw     $t4, 0x0($t3)
/* 03B4 */ lw     $t9, 0x28($t4)
/* 03B8 */ jalr   $t9
/* 03BC */ nop
/* 03C0 */ slti   $at, $v0, 0x2
/* 03C4 */ bnez   $at, .L3EC
/* 03C8 */ lw     $gp, 0x38($sp)
/* 03CC */ lw     $t9, GOT_objAddHit($gp)
/* 03D0 */ lw     $a0, 0x18($s0)
/* 03D4 */ sw     $zero, 0x10($sp)
/* 03D8 */ or     $a1, $s3, $zero
/* 03DC */ addiu  $a2, $zero, 0xF
/* 03E0 */ jalr   $t9
/* 03E4 */ addiu  $a3, $zero, 0x1
/* 03E8 */ lw     $gp, 0x38($sp)
.L3EC:
/* 03EC */ addiu  $s1, $s1, 0x4
.L3F0:
/* 03F0 */ addiu  $at, $zero, 0xC
/* 03F4 */ bne    $s1, $at, .L3A0
/* 03F8 */ addiu  $s0, $s0, 0x4
.L3FC:
/* 03FC */ lw     $t9, GOT_objGetPlayer($gp)
/* 0400 */ jalr   $t9
/* 0404 */ nop
/* 0408 */ lwc1   $f18, 0xC($s3)
/* 040C */ lwc1   $f4, 0xC($v0)
/* 0410 */ lwc1   $f6, 0x14($s3)
/* 0414 */ lwc1   $f8, 0x14($v0)
/* 0418 */ sub.s  $f0, $f18, $f4
/* 041C */ lw     $gp, 0x38($sp)
/* 0420 */ sub.s  $f2, $f6, $f8
/* 0424 */ mul.s  $f10, $f0, $f0
/* 0428 */ lw     $t9, GOT_sqrtf($gp)
/* 042C */ mul.s  $f16, $f2, $f2
/* 0430 */ jalr   $t9
/* 0434 */ add.s  $f12, $f10, $f16
/* 0438 */ cfc1   $t5, $31
/* 043C */ addiu  $v0, $zero, 0x1
/* 0440 */ ctc1   $v0, $31
/* 0444 */ lw     $gp, 0x38($sp)
/* 0448 */ lui    $at, 0x4F00
/* 044C */ cvt.w.s $f18, $f0
/* 0450 */ cfc1   $v0, $31
/* 0454 */ nop
/* 0458 */ andi   $v0, $v0, 0x78
/* 045C */ beql   $v0, $zero, .L4AC
/* 0460 */ mfc1   $v0, $f18
/* 0464 */ mtc1   $at, $f18
/* 0468 */ addiu  $v0, $zero, 0x1
/* 046C */ sub.s  $f18, $f0, $f18
/* 0470 */ ctc1   $v0, $31
/* 0474 */ nop
/* 0478 */ cvt.w.s $f18, $f18
/* 047C */ cfc1   $v0, $31
/* 0480 */ nop
/* 0484 */ andi   $v0, $v0, 0x78
/* 0488 */ bnez   $v0, .L4A0
/* 048C */ nop
/* 0490 */ mfc1   $v0, $f18
/* 0494 */ lui    $at, 0x8000
/* 0498 */ b      .L4B8
/* 049C */ or     $v0, $v0, $at
.L4A0:
/* 04A0 */ b      .L4B8
/* 04A4 */ addiu  $v0, $zero, -0x1
/* 04A8 */ mfc1   $v0, $f18
.L4AC:
/* 04AC */ nop
/* 04B0 */ bltz   $v0, .L4A0
/* 04B4 */ nop
.L4B8:
/* 04B8 */ sh     $v0, 0x82($sp)
/* 04BC */ lhu    $v1, 0x10($s2)
/* 04C0 */ andi   $t6, $v0, 0xFFFF
/* 04C4 */ ctc1   $t5, $31
/* 04C8 */ slt    $at, $t6, $v1
/* 04CC */ beql   $at, $zero, .L794
/* 04D0 */ lhu    $t4, 0x82($sp)
/* 04D4 */ lbu    $t7, 0x14($s2)
/* 04D8 */ andi   $t8, $t7, 0x10
/* 04DC */ beqz   $t8, .L55C
/* 04E0 */ nop
/* 04E4 */ lhu    $t0, 0x12($s2)
/* 04E8 */ slt    $at, $t0, $v1
/* 04EC */ bnez   $at, .L55C
/* 04F0 */ nop
/* 04F4 */ mtc1   $zero, $f4
/* 04F8 */ lwc1   $f6, 0xC($s2)
/* 04FC */ lui    $at, 0x4120
/* 0500 */ c.le.s $f6, $f4
/* 0504 */ nop
/* 0508 */ bc1f   .L55C
/* 050C */ nop
/* 0510 */ lwc1   $f8, 0x8($s2)
/* 0514 */ mtc1   $at, $f10
/* 0518 */ lw     $t9, GOT_text($gp)
/* 051C */ addiu  $t3, $zero, 0x1
/* 0520 */ mul.s  $f16, $f8, $f10
/* 0524 */ addiu  $t9, $t9, %lo(SHBirchTree_dropLeaves)
/* 0528 */ sw     $t3, 0x14($sp)
/* 052C */ or     $a0, $s3, $zero
/* 0530 */ or     $a1, $s2, $zero
/* 0534 */ addiu  $a2, $zero, 0xA
/* 0538 */ lbu    $a3, 0x7C($sp)
/* 053C */ trunc.w.s $f18, $f16
/* 0540 */ mfc1   $t2, $f18
/* 0544 */ jalr   $t9
/* 0548 */ sw     $t2, 0x10($sp)
/* 054C */ lui    $at, 0x43AA
/* 0550 */ mtc1   $at, $f4
/* 0554 */ lw     $gp, 0x38($sp)
/* 0558 */ swc1   $f4, 0xC($s2)
.L55C:
/* 055C */ lw     $at, GOT_D_8008C958($gp)
/* 0560 */ lwc1   $f6, 0x4($s2)
/* 0564 */ mtc1   $zero, $f16
/* 0568 */ lwc1   $f8, 0x0($at)
/* 056C */ lui    $at, 0x4270
/* 0570 */ sub.s  $f10, $f6, $f8
/* 0574 */ swc1   $f10, 0x4($s2)
/* 0578 */ lwc1   $f18, 0x4($s2)
/* 057C */ c.le.s $f18, $f16
/* 0580 */ nop
/* 0584 */ bc1fl  .L794
/* 0588 */ lhu    $t4, 0x82($sp)
/* 058C */ lwc1   $f0, 0x8($s2)
/* 0590 */ mtc1   $at, $f4
/* 0594 */ lui    $at, 0x4248
/* 0598 */ mtc1   $at, $f10
/* 059C */ mul.s  $f6, $f0, $f4
/* 05A0 */ trunc.w.s $f8, $f6
/* 05A4 */ mul.s  $f16, $f0, $f10
/* 05A8 */ mfc1   $s0, $f8
/* 05AC */ nop
/* 05B0 */ sll    $t9, $s0, 16
/* 05B4 */ trunc.w.s $f18, $f16
/* 05B8 */ sra    $a1, $t9, 16
/* 05BC */ lw     $t9, GOT_mathRnd($gp)
/* 05C0 */ negu   $a0, $a1
/* 05C4 */ mfc1   $s1, $f18
/* 05C8 */ or     $s0, $a1, $zero
/* 05CC */ sw     $a0, 0x4C($sp)
/* 05D0 */ sll    $t7, $s1, 16
/* 05D4 */ jalr   $t9
/* 05D8 */ sra    $s1, $t7, 16
/* 05DC */ mtc1   $v0, $f4
/* 05E0 */ lw     $gp, 0x38($sp)
/* 05E4 */ negu   $a0, $s1
/* 05E8 */ cvt.s.w $f6, $f4
/* 05EC */ lw     $t9, GOT_mathRnd($gp)
/* 05F0 */ or     $a1, $s1, $zero
/* 05F4 */ jalr   $t9
/* 05F8 */ swc1   $f6, 0x98($sp)
/* 05FC */ lui    $at, 0x4348
/* 0600 */ mtc1   $at, $f8
/* 0604 */ lwc1   $f10, 0x8($s2)
/* 0608 */ mtc1   $v0, $f18
/* 060C */ lw     $gp, 0x38($sp)
/* 0610 */ mul.s  $f16, $f8, $f10
/* 0614 */ lw     $a0, 0x4C($sp)
/* 0618 */ lw     $t9, GOT_mathRnd($gp)
/* 061C */ or     $a1, $s0, $zero
/* 0620 */ cvt.s.w $f4, $f18
/* 0624 */ add.s  $f6, $f4, $f16
/* 0628 */ jalr   $t9
/* 062C */ swc1   $f6, 0x9C($sp)
/* 0630 */ mtc1   $v0, $f8
/* 0634 */ lw     $gp, 0x38($sp)
/* 0638 */ sh     $zero, 0x92($sp)
/* 063C */ cvt.s.w $f10, $f8
/* 0640 */ lbu    $s0, 0x7C($sp)
/* 0644 */ swc1   $f10, 0xA0($sp)
.L648:
/* 0648 */ lw     $t9, GOT_mathRnd($gp)
/* 064C */ addiu  $a0, $zero, 0x1
/* 0650 */ addiu  $a1, $zero, 0xF
/* 0654 */ jalr   $t9
/* 0658 */ nop
/* 065C */ and    $v1, $v0, $s0
/* 0660 */ andi   $t0, $v1, 0xFF
/* 0664 */ beqz   $t0, .L648
/* 0668 */ lw     $gp, 0x38($sp)
/* 066C */ addiu  $at, $zero, 0x1
/* 0670 */ beq    $t0, $at, .L690
/* 0674 */ addiu  $at, $zero, 0x2
/* 0678 */ beq    $t0, $at, .L6CC
/* 067C */ addiu  $at, $zero, 0x4
/* 0680 */ beq    $t0, $at, .L708
/* 0684 */ nop
/* 0688 */ b      .L744
/* 068C */ nop
.L690:
/* 0690 */ lw     $t2, GOT_gDLL_partfx($gp)
/* 0694 */ addiu  $t1, $zero, -0x1
/* 0698 */ sw     $t1, 0x10($sp)
/* 069C */ lw     $t2, 0x0($t2)
/* 06A0 */ sw     $zero, 0x14($sp)
/* 06A4 */ or     $a0, $s3, $zero
/* 06A8 */ lw     $t3, 0x0($t2)
/* 06AC */ addiu  $a1, $zero, 0x41A
/* 06B0 */ addiu  $a2, $sp, 0x8C
/* 06B4 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 06B8 */ addiu  $a3, $zero, 0x2
/* 06BC */ jalr   $t9
/* 06C0 */ nop
/* 06C4 */ b      .L77C
/* 06C8 */ lw     $gp, 0x38($sp)
.L6CC:
/* 06CC */ lw     $t5, GOT_gDLL_partfx($gp)
/* 06D0 */ addiu  $t4, $zero, -0x1
/* 06D4 */ sw     $t4, 0x10($sp)
/* 06D8 */ lw     $t5, 0x0($t5)
/* 06DC */ sw     $zero, 0x14($sp)
/* 06E0 */ or     $a0, $s3, $zero
/* 06E4 */ lw     $t6, 0x0($t5)
/* 06E8 */ addiu  $a1, $zero, 0x41B
/* 06EC */ addiu  $a2, $sp, 0x8C
/* 06F0 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 06F4 */ addiu  $a3, $zero, 0x2
/* 06F8 */ jalr   $t9
/* 06FC */ nop
/* 0700 */ b      .L77C
/* 0704 */ lw     $gp, 0x38($sp)
.L708:
/* 0708 */ lw     $t8, GOT_gDLL_partfx($gp)
/* 070C */ addiu  $t7, $zero, -0x1
/* 0710 */ sw     $t7, 0x10($sp)
/* 0714 */ lw     $t8, 0x0($t8)
/* 0718 */ sw     $zero, 0x14($sp)
/* 071C */ or     $a0, $s3, $zero
/* 0720 */ lw     $t0, 0x0($t8)
/* 0724 */ addiu  $a1, $zero, 0x41C
/* 0728 */ addiu  $a2, $sp, 0x8C
/* 072C */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 0730 */ addiu  $a3, $zero, 0x2
/* 0734 */ jalr   $t9
/* 0738 */ nop
/* 073C */ b      .L77C
/* 0740 */ lw     $gp, 0x38($sp)
.L744:
/* 0744 */ lw     $t2, GOT_gDLL_partfx($gp)
/* 0748 */ addiu  $t1, $zero, -0x1
/* 074C */ sw     $t1, 0x10($sp)
/* 0750 */ lw     $t2, 0x0($t2)
/* 0754 */ sw     $zero, 0x14($sp)
/* 0758 */ or     $a0, $s3, $zero
/* 075C */ lw     $t3, 0x0($t2)
/* 0760 */ addiu  $a1, $zero, 0x41D
/* 0764 */ addiu  $a2, $sp, 0x8C
/* 0768 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 076C */ addiu  $a3, $zero, 0x2
/* 0770 */ jalr   $t9
/* 0774 */ nop
/* 0778 */ lw     $gp, 0x38($sp)
.L77C:
/* 077C */ lui    $at, 0x41F0
/* 0780 */ mtc1   $at, $f4
/* 0784 */ lwc1   $f18, 0x4($s2)
/* 0788 */ add.s  $f16, $f18, $f4
/* 078C */ swc1   $f16, 0x4($s2)
/* 0790 */ lhu    $t4, 0x82($sp)
.L794:
/* 0794 */ sh     $t4, 0x12($s2)
.L798:
/* 0798 */ lw     $ra, 0x3C($sp)
/* 079C */ lw     $s0, 0x28($sp)
/* 07A0 */ lw     $s1, 0x2C($sp)
/* 07A4 */ lw     $s2, 0x30($sp)
/* 07A8 */ lw     $s3, 0x34($sp)
/* 07AC */ jr     $ra
/* 07B0 */ addiu  $sp, $sp, 0xB0

# export 2
glabel SHBirchTree_update
/* 07B4 */ sw     $a0, 0x0($sp)
/* 07B8 */ jr     $ra
/* 07BC */ nop

# export 3
glabel SHBirchTree_print
/* 07C0 */ lui    $gp, 0x0
/* 07C4 */ ori    $gp, $gp, 0x0
/* 07C8 */ nop
/* 07CC */ addiu  $sp, $sp, -0x40
/* 07D0 */ sw     $s5, 0x34($sp)
/* 07D4 */ sw     $s2, 0x28($sp)
/* 07D8 */ sw     $s1, 0x24($sp)
/* 07DC */ sw     $s0, 0x20($sp)
/* 07E0 */ or     $s0, $a1, $zero
/* 07E4 */ or     $s1, $a2, $zero
/* 07E8 */ or     $s2, $a3, $zero
/* 07EC */ or     $s5, $a0, $zero
/* 07F0 */ sw     $ra, 0x3C($sp)
/* 07F4 */ sw     $gp, 0x38($sp)
/* 07F8 */ sw     $s4, 0x30($sp)
/* 07FC */ sw     $s3, 0x2C($sp)
/* 0800 */ lb     $t6, 0x57($sp)
/* 0804 */ lw     $v0, 0x4C($s5)
/* 0808 */ lw     $s4, 0xB8($s5)
/* 080C */ beql   $t6, $zero, .L8C0
/* 0810 */ lw     $ra, 0x3C($sp)
/* 0814 */ lw     $t9, GOT_objSetNextTint($gp)
/* 0818 */ lbu    $a0, 0x20($v0)
/* 081C */ lbu    $a1, 0x21($v0)
/* 0820 */ jalr   $t9
/* 0824 */ lbu    $a2, 0x22($v0)
/* 0828 */ lw     $gp, 0x38($sp)
/* 082C */ lui    $at, 0x3F80
/* 0830 */ mtc1   $at, $f4
/* 0834 */ lw     $t9, GOT_objDrawModel($gp)
/* 0838 */ lw     $t7, 0x50($sp)
/* 083C */ or     $a0, $s5, $zero
/* 0840 */ or     $a1, $s0, $zero
/* 0844 */ or     $a2, $s1, $zero
/* 0848 */ or     $a3, $s2, $zero
/* 084C */ swc1   $f4, 0x14($sp)
/* 0850 */ jalr   $t9
/* 0854 */ sw     $t7, 0x10($sp)
/* 0858 */ lbu    $t8, 0x14($s4)
/* 085C */ lw     $gp, 0x38($sp)
/* 0860 */ or     $s0, $zero, $zero
/* 0864 */ andi   $t9, $t8, 0x80
/* 0868 */ beqz   $t9, .L8B4
/* 086C */ addiu  $s1, $s4, 0x24
/* 0870 */ addiu  $s2, $s4, 0x28
/* 0874 */ addiu  $s3, $s4, 0x2C
/* 0878 */ addiu  $s4, $zero, 0x3
.L87C:
/* 087C */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 0880 */ or     $a0, $s5, $zero
/* 0884 */ or     $a1, $s0, $zero
/* 0888 */ or     $a2, $s1, $zero
/* 088C */ or     $a3, $s2, $zero
/* 0890 */ sw     $s3, 0x10($sp)
/* 0894 */ jalr   $t9
/* 0898 */ sw     $zero, 0x14($sp)
/* 089C */ addiu  $s0, $s0, 0x1
/* 08A0 */ addiu  $s1, $s1, 0xC
/* 08A4 */ addiu  $s2, $s2, 0xC
/* 08A8 */ addiu  $s3, $s3, 0xC
/* 08AC */ bne    $s0, $s4, .L87C
/* 08B0 */ lw     $gp, 0x38($sp)
.L8B4:
/* 08B4 */ addiu  $t0, $zero, 0x1
/* 08B8 */ sw     $t0, 0xE0($s5)
/* 08BC */ lw     $ra, 0x3C($sp)
.L8C0:
/* 08C0 */ lw     $s0, 0x20($sp)
/* 08C4 */ lw     $s1, 0x24($sp)
/* 08C8 */ lw     $s2, 0x28($sp)
/* 08CC */ lw     $s3, 0x2C($sp)
/* 08D0 */ lw     $s4, 0x30($sp)
/* 08D4 */ lw     $s5, 0x34($sp)
/* 08D8 */ jr     $ra
/* 08DC */ addiu  $sp, $sp, 0x40

# export 4
glabel SHBirchTree_free
/* 08E0 */ sw     $a0, 0x0($sp)
/* 08E4 */ sw     $a1, 0x4($sp)
/* 08E8 */ jr     $ra
/* 08EC */ nop

# export 5
glabel SHBirchTree_getModelFlags
/* 08F0 */ sw     $a0, 0x0($sp)
/* 08F4 */ or     $v0, $zero, $zero
/* 08F8 */ jr     $ra
/* 08FC */ nop

# export 6
glabel SHBirchTree_getStateSize
/* 0900 */ sw     $a0, 0x0($sp)
/* 0904 */ sw     $a1, 0x4($sp)
/* 0908 */ addiu  $v0, $zero, 0x48
/* 090C */ jr     $ra
/* 0910 */ nop

# Lets a number of leaves fall, of the kinds allowed by a mask.
glabel SHBirchTree_dropLeaves
/* 0914 */ lui    $gp, 0x0
/* 0918 */ ori    $gp, $gp, 0x0
/* 091C */ nop
/* 0920 */ addiu  $sp, $sp, -0x78
/* 0924 */ sw     $s3, 0x28($sp)
/* 0928 */ sw     $s2, 0x24($sp)
/* 092C */ sw     $s1, 0x20($sp)
/* 0930 */ sw     $a3, 0x84($sp)
/* 0934 */ andi   $t6, $a3, 0xFF
/* 0938 */ or     $a3, $t6, $zero
/* 093C */ or     $s1, $a1, $zero
/* 0940 */ andi   $s2, $a2, 0xFF
/* 0944 */ or     $s3, $a0, $zero
/* 0948 */ sw     $ra, 0x44($sp)
/* 094C */ sw     $fp, 0x40($sp)
/* 0950 */ sw     $gp, 0x3C($sp)
/* 0954 */ sw     $s7, 0x38($sp)
/* 0958 */ sw     $s6, 0x34($sp)
/* 095C */ sw     $s5, 0x30($sp)
/* 0960 */ sw     $s4, 0x2C($sp)
/* 0964 */ sw     $s0, 0x1C($sp)
/* 0968 */ sw     $a2, 0x80($sp)
/* 096C */ or     $s0, $a3, $zero
.L970:
/* 0970 */ lw     $t9, GOT_mathRnd($gp)
/* 0974 */ addiu  $a0, $zero, 0x1
/* 0978 */ addiu  $a1, $zero, 0xF
/* 097C */ jalr   $t9
/* 0980 */ nop
/* 0984 */ and    $v1, $v0, $s0
/* 0988 */ andi   $t7, $v1, 0xFF
/* 098C */ andi   $a0, $v1, 0xFF
/* 0990 */ beqz   $t7, .L970
/* 0994 */ lw     $gp, 0x3C($sp)
/* 0998 */ lui    $at, 0x4270
/* 099C */ mtc1   $at, $f4
/* 09A0 */ lwc1   $f0, 0x8($s1)
/* 09A4 */ lui    $at, 0x4352
/* 09A8 */ mtc1   $at, $f10
/* 09AC */ mul.s  $f6, $f0, $f4
/* 09B0 */ lh     $t4, 0x8A($sp)
/* 09B4 */ or     $s4, $zero, $zero
/* 09B8 */ mul.s  $f16, $f0, $f10
/* 09BC */ addiu  $s0, $sp, 0x60
/* 09C0 */ trunc.w.s $f8, $f6
/* 09C4 */ trunc.w.s $f18, $f16
/* 09C8 */ mfc1   $s6, $f8
/* 09CC */ mfc1   $s7, $f18
/* 09D0 */ sll    $t9, $s6, 16
/* 09D4 */ sra    $s6, $t9, 16
/* 09D8 */ sll    $t2, $s7, 16
/* 09DC */ sra    $t3, $t2, 16
/* 09E0 */ slt    $at, $t3, $t4
/* 09E4 */ beqz   $at, .L9F0
/* 09E8 */ or     $s7, $t3, $zero
/* 09EC */ sh     $t3, 0x8A($sp)
.L9F0:
/* 09F0 */ lbu    $t5, 0x8F($sp)
/* 09F4 */ or     $fp, $s2, $zero
/* 09F8 */ blez   $s2, .LB7C
/* 09FC */ sh     $t5, 0x66($sp)
/* 0A00 */ negu   $s5, $s6
/* 0A04 */ or     $s2, $a0, $zero
/* 0A08 */ lw     $s1, GOT_gDLL_partfx($gp)
.LA0C:
/* 0A0C */ lw     $t9, GOT_mathRnd($gp)
/* 0A10 */ or     $a0, $s5, $zero
/* 0A14 */ or     $a1, $s6, $zero
/* 0A18 */ jalr   $t9
/* 0A1C */ nop
/* 0A20 */ mtc1   $v0, $f4
/* 0A24 */ lw     $gp, 0x3C($sp)
/* 0A28 */ lh     $a0, 0x8A($sp)
/* 0A2C */ cvt.s.w $f6, $f4
/* 0A30 */ lw     $t9, GOT_mathRnd($gp)
/* 0A34 */ or     $a1, $s7, $zero
/* 0A38 */ jalr   $t9
/* 0A3C */ swc1   $f6, 0x6C($sp)
/* 0A40 */ mtc1   $v0, $f8
/* 0A44 */ lw     $gp, 0x3C($sp)
/* 0A48 */ or     $a0, $s5, $zero
/* 0A4C */ cvt.s.w $f10, $f8
/* 0A50 */ lw     $t9, GOT_mathRnd($gp)
/* 0A54 */ or     $a1, $s6, $zero
/* 0A58 */ jalr   $t9
/* 0A5C */ swc1   $f10, 0x70($sp)
/* 0A60 */ mtc1   $v0, $f16
/* 0A64 */ addiu  $at, $zero, 0x1
/* 0A68 */ lw     $gp, 0x3C($sp)
/* 0A6C */ cvt.s.w $f18, $f16
/* 0A70 */ addiu  $t6, $zero, -0x1
/* 0A74 */ beq    $s2, $at, .LA9C
/* 0A78 */ swc1   $f18, 0x74($sp)
/* 0A7C */ addiu  $at, $zero, 0x2
/* 0A80 */ beq    $s2, $at, .LAD0
/* 0A84 */ addiu  $t0, $zero, -0x1
/* 0A88 */ addiu  $at, $zero, 0x4
/* 0A8C */ beq    $s2, $at, .LB04
/* 0A90 */ addiu  $t3, $zero, -0x1
/* 0A94 */ b      .LB38
/* 0A98 */ addiu  $t6, $zero, -0x1
.LA9C:
/* 0A9C */ lw     $t7, 0x0($s1)
/* 0AA0 */ sw     $t6, 0x10($sp)
/* 0AA4 */ sw     $zero, 0x14($sp)
/* 0AA8 */ lw     $t8, 0x0($t7)
/* 0AAC */ or     $a0, $s3, $zero
/* 0AB0 */ addiu  $a1, $zero, 0x41A
/* 0AB4 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0AB8 */ or     $a2, $s0, $zero
/* 0ABC */ addiu  $a3, $zero, 0x2
/* 0AC0 */ jalr   $t9
/* 0AC4 */ nop
/* 0AC8 */ b      .LB68
/* 0ACC */ lw     $gp, 0x3C($sp)
.LAD0:
/* 0AD0 */ lw     $t1, 0x0($s1)
/* 0AD4 */ sw     $t0, 0x10($sp)
/* 0AD8 */ sw     $zero, 0x14($sp)
/* 0ADC */ lw     $t2, 0x0($t1)
/* 0AE0 */ or     $a0, $s3, $zero
/* 0AE4 */ addiu  $a1, $zero, 0x41B
/* 0AE8 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0AEC */ or     $a2, $s0, $zero
/* 0AF0 */ addiu  $a3, $zero, 0x2
/* 0AF4 */ jalr   $t9
/* 0AF8 */ nop
/* 0AFC */ b      .LB68
/* 0B00 */ lw     $gp, 0x3C($sp)
.LB04:
/* 0B04 */ lw     $t4, 0x0($s1)
/* 0B08 */ sw     $t3, 0x10($sp)
/* 0B0C */ sw     $zero, 0x14($sp)
/* 0B10 */ lw     $t5, 0x0($t4)
/* 0B14 */ or     $a0, $s3, $zero
/* 0B18 */ addiu  $a1, $zero, 0x41C
/* 0B1C */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 0B20 */ or     $a2, $s0, $zero
/* 0B24 */ addiu  $a3, $zero, 0x2
/* 0B28 */ jalr   $t9
/* 0B2C */ nop
/* 0B30 */ b      .LB68
/* 0B34 */ lw     $gp, 0x3C($sp)
.LB38:
/* 0B38 */ lw     $t7, 0x0($s1)
/* 0B3C */ sw     $t6, 0x10($sp)
/* 0B40 */ sw     $zero, 0x14($sp)
/* 0B44 */ lw     $t8, 0x0($t7)
/* 0B48 */ or     $a0, $s3, $zero
/* 0B4C */ addiu  $a1, $zero, 0x41D
/* 0B50 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0B54 */ or     $a2, $s0, $zero
/* 0B58 */ addiu  $a3, $zero, 0x2
/* 0B5C */ jalr   $t9
/* 0B60 */ nop
/* 0B64 */ lw     $gp, 0x3C($sp)
.LB68:
/* 0B68 */ addiu  $s4, $s4, 0x1
/* 0B6C */ andi   $t0, $s4, 0xFF
/* 0B70 */ slt    $at, $t0, $fp
/* 0B74 */ bnez   $at, .LA0C
/* 0B78 */ or     $s4, $t0, $zero
.LB7C:
/* 0B7C */ lw     $ra, 0x44($sp)
/* 0B80 */ lw     $s0, 0x1C($sp)
/* 0B84 */ lw     $s1, 0x20($sp)
/* 0B88 */ lw     $s2, 0x24($sp)
/* 0B8C */ lw     $s3, 0x28($sp)
/* 0B90 */ lw     $s4, 0x2C($sp)
/* 0B94 */ lw     $s5, 0x30($sp)
/* 0B98 */ lw     $s6, 0x34($sp)
/* 0B9C */ lw     $s7, 0x38($sp)
/* 0BA0 */ lw     $fp, 0x40($sp)
/* 0BA4 */ jr     $ra
/* 0BA8 */ addiu  $sp, $sp, 0x78

# SC_MusicTree: each tree has its own sound and sets bit 0x7A or 0x7D to 0x7F.
glabel SHBirchTree_playNote
/* 0BAC */ lui    $gp, 0x0
/* 0BB0 */ ori    $gp, $gp, 0x0
/* 0BB4 */ nop
/* 0BB8 */ addiu  $sp, $sp, -0x30
/* 0BBC */ sw     $s0, 0x24($sp)
/* 0BC0 */ or     $s0, $a0, $zero
/* 0BC4 */ sw     $ra, 0x2C($sp)
/* 0BC8 */ sw     $gp, 0x28($sp)
/* 0BCC */ sw     $a1, 0x34($sp)
/* 0BD0 */ sw     $a2, 0x38($sp)
/* 0BD4 */ lw     $v1, 0x4C($s0)
/* 0BD8 */ lui    $at, 0x3
/* 0BDC */ ori    $at, $at, 0xD99
/* 0BE0 */ lw     $v0, 0x14($v1)
/* 0BE4 */ beq    $v0, $at, .LC18
/* 0BE8 */ lui    $at, 0x3
/* 0BEC */ ori    $at, $at, 0xD9B
/* 0BF0 */ beq    $v0, $at, .LDBC
/* 0BF4 */ lui    $at, 0x3
/* 0BF8 */ ori    $at, $at, 0xD9C
/* 0BFC */ beq    $v0, $at, .LCA4
/* 0C00 */ lui    $at, 0x3
/* 0C04 */ ori    $at, $at, 0xD9D
/* 0C08 */ beq    $v0, $at, .LD30
/* 0C0C */ nop
/* 0C10 */ b      .LE48
/* 0C14 */ lw     $a1, 0x34($sp)
.LC18:
/* 0C18 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0C1C */ sw     $zero, 0x10($sp)
/* 0C20 */ sw     $zero, 0x14($sp)
/* 0C24 */ lw     $t6, 0x0($t6)
/* 0C28 */ sw     $zero, 0x18($sp)
/* 0C2C */ or     $a0, $s0, $zero
/* 0C30 */ lw     $t7, 0x0($t6)
/* 0C34 */ addiu  $a1, $zero, 0x544
/* 0C38 */ addiu  $a2, $zero, 0x7F
/* 0C3C */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0C40 */ or     $a3, $zero, $zero
/* 0C44 */ jalr   $t9
/* 0C48 */ nop
/* 0C4C */ lw     $gp, 0x28($sp)
/* 0C50 */ sw     $zero, 0x10($sp)
/* 0C54 */ sw     $zero, 0x14($sp)
/* 0C58 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0C5C */ sw     $zero, 0x18($sp)
/* 0C60 */ or     $a0, $s0, $zero
/* 0C64 */ lw     $t8, 0x0($t8)
/* 0C68 */ addiu  $a1, $zero, 0x5D7
/* 0C6C */ addiu  $a2, $zero, 0x7F
/* 0C70 */ lw     $t0, 0x0($t8)
/* 0C74 */ or     $a3, $zero, $zero
/* 0C78 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0C7C */ jalr   $t9
/* 0C80 */ nop
/* 0C84 */ lw     $gp, 0x28($sp)
/* 0C88 */ addiu  $a0, $zero, 0x7A
/* 0C8C */ addiu  $a1, $zero, 0x1
/* 0C90 */ lw     $t9, GOT_bitTableSet($gp)
/* 0C94 */ jalr   $t9
/* 0C98 */ nop
/* 0C9C */ b      .LE44
/* 0CA0 */ lw     $gp, 0x28($sp)
.LCA4:
/* 0CA4 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0CA8 */ sw     $zero, 0x10($sp)
/* 0CAC */ sw     $zero, 0x14($sp)
/* 0CB0 */ lw     $t1, 0x0($t1)
/* 0CB4 */ sw     $zero, 0x18($sp)
/* 0CB8 */ or     $a0, $s0, $zero
/* 0CBC */ lw     $t2, 0x0($t1)
/* 0CC0 */ addiu  $a1, $zero, 0x609
/* 0CC4 */ addiu  $a2, $zero, 0x7F
/* 0CC8 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 0CCC */ or     $a3, $zero, $zero
/* 0CD0 */ jalr   $t9
/* 0CD4 */ nop
/* 0CD8 */ lw     $gp, 0x28($sp)
/* 0CDC */ sw     $zero, 0x10($sp)
/* 0CE0 */ sw     $zero, 0x14($sp)
/* 0CE4 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0CE8 */ sw     $zero, 0x18($sp)
/* 0CEC */ or     $a0, $s0, $zero
/* 0CF0 */ lw     $t3, 0x0($t3)
/* 0CF4 */ addiu  $a1, $zero, 0x5D7
/* 0CF8 */ addiu  $a2, $zero, 0x7F
/* 0CFC */ lw     $t4, 0x0($t3)
/* 0D00 */ or     $a3, $zero, $zero
/* 0D04 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0D08 */ jalr   $t9
/* 0D0C */ nop
/* 0D10 */ lw     $gp, 0x28($sp)
/* 0D14 */ addiu  $a0, $zero, 0x7D
/* 0D18 */ addiu  $a1, $zero, 0x1
/* 0D1C */ lw     $t9, GOT_bitTableSet($gp)
/* 0D20 */ jalr   $t9
/* 0D24 */ nop
/* 0D28 */ b      .LE44
/* 0D2C */ lw     $gp, 0x28($sp)
.LD30:
/* 0D30 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 0D34 */ sw     $zero, 0x10($sp)
/* 0D38 */ sw     $zero, 0x14($sp)
/* 0D3C */ lw     $t5, 0x0($t5)
/* 0D40 */ sw     $zero, 0x18($sp)
/* 0D44 */ or     $a0, $s0, $zero
/* 0D48 */ lw     $t6, 0x0($t5)
/* 0D4C */ addiu  $a1, $zero, 0x60A
/* 0D50 */ addiu  $a2, $zero, 0x7F
/* 0D54 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 0D58 */ or     $a3, $zero, $zero
/* 0D5C */ jalr   $t9
/* 0D60 */ nop
/* 0D64 */ lw     $gp, 0x28($sp)
/* 0D68 */ sw     $zero, 0x10($sp)
/* 0D6C */ sw     $zero, 0x14($sp)
/* 0D70 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0D74 */ sw     $zero, 0x18($sp)
/* 0D78 */ or     $a0, $s0, $zero
/* 0D7C */ lw     $t7, 0x0($t7)
/* 0D80 */ addiu  $a1, $zero, 0x5D7
/* 0D84 */ addiu  $a2, $zero, 0x7F
/* 0D88 */ lw     $t8, 0x0($t7)
/* 0D8C */ or     $a3, $zero, $zero
/* 0D90 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0D94 */ jalr   $t9
/* 0D98 */ nop
/* 0D9C */ lw     $gp, 0x28($sp)
/* 0DA0 */ addiu  $a0, $zero, 0x7E
/* 0DA4 */ addiu  $a1, $zero, 0x1
/* 0DA8 */ lw     $t9, GOT_bitTableSet($gp)
/* 0DAC */ jalr   $t9
/* 0DB0 */ nop
/* 0DB4 */ b      .LE44
/* 0DB8 */ lw     $gp, 0x28($sp)
.LDBC:
/* 0DBC */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0DC0 */ sw     $zero, 0x10($sp)
/* 0DC4 */ sw     $zero, 0x14($sp)
/* 0DC8 */ lw     $t0, 0x0($t0)
/* 0DCC */ sw     $zero, 0x18($sp)
/* 0DD0 */ or     $a0, $s0, $zero
/* 0DD4 */ lw     $t1, 0x0($t0)
/* 0DD8 */ addiu  $a1, $zero, 0x60B
/* 0DDC */ addiu  $a2, $zero, 0x7F
/* 0DE0 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0DE4 */ or     $a3, $zero, $zero
/* 0DE8 */ jalr   $t9
/* 0DEC */ nop
/* 0DF0 */ lw     $gp, 0x28($sp)
/* 0DF4 */ sw     $zero, 0x10($sp)
/* 0DF8 */ sw     $zero, 0x14($sp)
/* 0DFC */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0E00 */ sw     $zero, 0x18($sp)
/* 0E04 */ or     $a0, $s0, $zero
/* 0E08 */ lw     $t2, 0x0($t2)
/* 0E0C */ addiu  $a1, $zero, 0x5D7
/* 0E10 */ addiu  $a2, $zero, 0x7F
/* 0E14 */ lw     $t3, 0x0($t2)
/* 0E18 */ or     $a3, $zero, $zero
/* 0E1C */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0E20 */ jalr   $t9
/* 0E24 */ nop
/* 0E28 */ lw     $gp, 0x28($sp)
/* 0E2C */ addiu  $a0, $zero, 0x7F
/* 0E30 */ addiu  $a1, $zero, 0x1
/* 0E34 */ lw     $t9, GOT_bitTableSet($gp)
/* 0E38 */ jalr   $t9
/* 0E3C */ nop
/* 0E40 */ lw     $gp, 0x28($sp)
.LE44:
/* 0E44 */ lw     $a1, 0x34($sp)
.LE48:
/* 0E48 */ lui    $at, 0x4304
/* 0E4C */ mtc1   $at, $f6
/* 0E50 */ lwc1   $f4, 0x8($a1)
/* 0E54 */ lw     $t9, GOT_text($gp)
/* 0E58 */ sw     $zero, 0x14($sp)
/* 0E5C */ mul.s  $f8, $f4, $f6
/* 0E60 */ addiu  $t9, $t9, %lo(SHBirchTree_dropLeaves)
/* 0E64 */ or     $a0, $s0, $zero
/* 0E68 */ addiu  $a2, $zero, 0x32
/* 0E6C */ lbu    $a3, 0x3B($sp)
/* 0E70 */ trunc.w.s $f10, $f8
/* 0E74 */ mfc1   $t6, $f10
/* 0E78 */ jalr   $t9
/* 0E7C */ sw     $t6, 0x10($sp)
/* 0E80 */ lw     $gp, 0x28($sp)
/* 0E84 */ lw     $t7, 0x34($sp)
/* 0E88 */ lw     $at, GOT_ro($gp)
/* 0E8C */ lwc1   $f16, %lo(ro_10)($at)
/* 0E90 */ swc1   $f16, 0x0($t7)
/* 0E94 */ lw     $ra, 0x2C($sp)
/* 0E98 */ lw     $s0, 0x24($sp)
/* 0E9C */ jr     $ra
/* 0EA0 */ addiu  $sp, $sp, 0x30

# Keeps three fruits in place; replaces those that have gone.
glabel SHBirchTree_updateFruit
/* 0EA4 */ lui    $gp, 0x0
/* 0EA8 */ ori    $gp, $gp, 0x0
/* 0EAC */ nop
/* 0EB0 */ addiu  $sp, $sp, -0x38
/* 0EB4 */ sw     $s6, 0x2C($sp)
/* 0EB8 */ sw     $s2, 0x1C($sp)
/* 0EBC */ or     $s2, $a1, $zero
/* 0EC0 */ or     $s6, $a0, $zero
/* 0EC4 */ sw     $ra, 0x34($sp)
/* 0EC8 */ sw     $gp, 0x30($sp)
/* 0ECC */ sw     $s5, 0x28($sp)
/* 0ED0 */ sw     $s4, 0x24($sp)
/* 0ED4 */ sw     $s3, 0x20($sp)
/* 0ED8 */ sw     $s1, 0x18($sp)
/* 0EDC */ sw     $s0, 0x14($sp)
/* 0EE0 */ lw     $t6, 0xE0($s6)
/* 0EE4 */ or     $s0, $zero, $zero
/* 0EE8 */ or     $s1, $s2, $zero
/* 0EEC */ beqz   $t6, .LF8C
/* 0EF0 */ addiu  $s5, $zero, 0xC
/* 0EF4 */ addiu  $s4, $zero, 0x3
/* 0EF8 */ lw     $s3, GOT_D_8008C950($gp)
.LEFC:
/* 0EFC */ lw     $a0, 0x18($s1)
/* 0F00 */ sll    $a3, $s0, 24
/* 0F04 */ sra    $t7, $a3, 24
/* 0F08 */ bnez   $a0, .LF30
/* 0F0C */ or     $a1, $s2, $zero
/* 0F10 */ lw     $t9, GOT_text($gp)
/* 0F14 */ or     $a0, $s6, $zero
/* 0F18 */ lbu    $a2, 0x0($s3)
/* 0F1C */ addiu  $t9, $t9, %lo(SHBirchTree_spawnFruit)
/* 0F20 */ jalr   $t9
/* 0F24 */ or     $a3, $t7, $zero
/* 0F28 */ b      .LF80
/* 0F2C */ lw     $gp, 0x30($sp)
.LF30:
/* 0F30 */ lw     $t8, 0x68($a0)
/* 0F34 */ lw     $t9, 0x0($t8)
/* 0F38 */ lw     $t9, 0x28($t9)
/* 0F3C */ jalr   $t9
/* 0F40 */ nop
/* 0F44 */ slti   $at, $v0, 0x4
/* 0F48 */ bnez   $at, .LF58
/* 0F4C */ lw     $gp, 0x30($sp)
/* 0F50 */ b      .LF80
/* 0F54 */ sw     $zero, 0x18($s1)
.LF58:
/* 0F58 */ multu  $s0, $s5
/* 0F5C */ lw     $a0, 0x18($s1)
/* 0F60 */ lw     $t1, 0x68($a0)
/* 0F64 */ lw     $t2, 0x0($t1)
/* 0F68 */ lw     $t9, 0x24($t2)
/* 0F6C */ mflo   $t0
/* 0F70 */ addu   $a1, $s2, $t0
/* 0F74 */ jalr   $t9
/* 0F78 */ addiu  $a1, $a1, 0x24
/* 0F7C */ lw     $gp, 0x30($sp)
.LF80:
/* 0F80 */ addiu  $s0, $s0, 0x1
/* 0F84 */ bne    $s0, $s4, .LEFC
/* 0F88 */ addiu  $s1, $s1, 0x4
.LF8C:
/* 0F8C */ lw     $ra, 0x34($sp)
/* 0F90 */ lw     $s0, 0x14($sp)
/* 0F94 */ lw     $s1, 0x18($sp)
/* 0F98 */ lw     $s2, 0x1C($sp)
/* 0F9C */ lw     $s3, 0x20($sp)
/* 0FA0 */ lw     $s4, 0x24($sp)
/* 0FA4 */ lw     $s5, 0x28($sp)
/* 0FA8 */ lw     $s6, 0x2C($sp)
/* 0FAC */ jr     $ra
/* 0FB0 */ addiu  $sp, $sp, 0x38

# Creates a fruit (id 0x210) at place n of the tree.
glabel SHBirchTree_spawnFruit
/* 0FB4 */ lui    $gp, 0x0
/* 0FB8 */ ori    $gp, $gp, 0x0
/* 0FBC */ nop
/* 0FC0 */ addiu  $sp, $sp, -0x30
/* 0FC4 */ sw     $ra, 0x24($sp)
/* 0FC8 */ sw     $gp, 0x20($sp)
/* 0FCC */ sw     $s0, 0x1C($sp)
/* 0FD0 */ sw     $a0, 0x30($sp)
/* 0FD4 */ sw     $a1, 0x34($sp)
/* 0FD8 */ sw     $a2, 0x38($sp)
/* 0FDC */ sw     $a3, 0x3C($sp)
/* 0FE0 */ lw     $t6, 0x30($sp)
/* 0FE4 */ lw     $t9, GOT_objNewPlacement($gp)
/* 0FE8 */ addiu  $a0, $zero, 0x2C
/* 0FEC */ lw     $a2, 0x4C($t6)
/* 0FF0 */ addiu  $a1, $zero, 0x210
/* 0FF4 */ jalr   $t9
/* 0FF8 */ sw     $a2, 0x2C($sp)
/* 0FFC */ lw     $a2, 0x2C($sp)
/* 1000 */ lw     $gp, 0x20($sp)
/* 1004 */ or     $s0, $v0, $zero
/* 1008 */ lbu    $t7, 0x4($a2)
/* 100C */ addiu  $a0, $zero, 0x708
/* 1010 */ addiu  $a1, $zero, 0x1770
/* 1014 */ sb     $t7, 0x4($v0)
/* 1018 */ lbu    $t8, 0x6($a2)
/* 101C */ sb     $t8, 0x6($v0)
/* 1020 */ lbu    $t9, 0x5($a2)
/* 1024 */ sb     $t9, 0x5($v0)
/* 1028 */ lbu    $t2, 0x7($a2)
/* 102C */ addiu  $t3, $t2, -0xA
/* 1030 */ sb     $t3, 0x7($v0)
/* 1034 */ lb     $t5, 0x3F($sp)
/* 1038 */ lw     $t4, 0x34($sp)
/* 103C */ sll    $t6, $t5, 2
/* 1040 */ subu   $t6, $t6, $t5
/* 1044 */ sll    $t6, $t6, 2
/* 1048 */ addu   $v1, $t4, $t6
/* 104C */ lwc1   $f4, 0x24($v1)
/* 1050 */ swc1   $f4, 0x8($v0)
/* 1054 */ lwc1   $f6, 0x28($v1)
/* 1058 */ swc1   $f6, 0xC($v0)
/* 105C */ lwc1   $f8, 0x2C($v1)
/* 1060 */ swc1   $f8, 0x10($v0)
/* 1064 */ lw     $t9, GOT_mathRnd($gp)
/* 1068 */ jalr   $t9
/* 106C */ nop
/* 1070 */ lw     $gp, 0x20($sp)
/* 1074 */ addiu  $v1, $zero, 0x1
/* 1078 */ addiu  $t0, $zero, 0xA
/* 107C */ addiu  $t1, $zero, 0x32
/* 1080 */ addiu  $t7, $zero, 0x28
/* 1084 */ addiu  $t8, $zero, -0x32
/* 1088 */ addiu  $t9, $zero, -0x1
/* 108C */ sh     $v0, 0x1C($s0)
/* 1090 */ sh     $v1, 0x1E($s0)
/* 1094 */ sb     $t0, 0x20($s0)
/* 1098 */ sb     $t7, 0x21($s0)
/* 109C */ sb     $t1, 0x22($s0)
/* 10A0 */ sb     $t0, 0x23($s0)
/* 10A4 */ sb     $t1, 0x24($s0)
/* 10A8 */ sb     $t8, 0x25($s0)
/* 10AC */ sh     $t9, 0x26($s0)
/* 10B0 */ sw     $zero, 0x18($s0)
/* 10B4 */ sb     $v1, 0x28($s0)
/* 10B8 */ lw     $t2, 0x30($sp)
/* 10BC */ lw     $t9, GOT_objSetupObject($gp)
/* 10C0 */ or     $a0, $s0, $zero
/* 10C4 */ lw     $t3, 0x30($t2)
/* 10C8 */ addiu  $a1, $zero, 0x5
/* 10CC */ addiu  $a2, $zero, -0x1
/* 10D0 */ addiu  $a3, $zero, -0x1
/* 10D4 */ jalr   $t9
/* 10D8 */ sw     $t3, 0x10($sp)
/* 10DC */ lb     $t4, 0x3F($sp)
/* 10E0 */ lw     $t5, 0x34($sp)
/* 10E4 */ lw     $gp, 0x20($sp)
/* 10E8 */ sll    $t6, $t4, 2
/* 10EC */ addu   $t7, $t5, $t6
/* 10F0 */ sw     $v0, 0x18($t7)
/* 10F4 */ lw     $ra, 0x24($sp)
/* 10F8 */ lw     $s0, 0x1C($sp)
/* 10FC */ addiu  $sp, $sp, 0x30
/* 1100 */ jr     $ra
/* 1104 */ nop
/* 1108 */ nop
/* 110C */ nop

dll_rodata
ro_0:
    .word 0x3B23D70A  # 0.0025f
ro_4:
    .word 0x3B23D70A  # 0.0025f
ro_8:
    .word 0x3A83126F  # 0.001f
ro_C:
    .word 0x3CB851EC  # 0.0225f
ro_10:
    .word 0x3CB851EC  # 0.0225f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
