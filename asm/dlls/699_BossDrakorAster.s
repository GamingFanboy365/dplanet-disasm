# DLL 699 (id 0x81EA): BossDrakorAster (objects: BossDrakorAster)
# text 0xD70, rodata 0x10, data 0x10, bss 0x20
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   BossDrakorAster_ctor
dll_dtor   BossDrakorAster_dtor
dll_export BossDrakorAster_setup  # 0
dll_export BossDrakorAster_control  # 1
dll_export BossDrakorAster_update  # 2
dll_export BossDrakorAster_print  # 3
dll_export BossDrakorAster_free  # 4
dll_export BossDrakorAster_getModelFlags  # 5
dll_export BossDrakorAster_getStateSize  # 6
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import objGetPlayer, 0x14
got_import objGetList, 0x18
got_import objGetHit, 0x1C
got_import gDLL_partfx, 0x20
got_import gDLL_amsfx, 0x24
got_import objHitsOff, 0x28
got_import camEnableShakeOffset, 0x2C
got_import camSetShake, 0x30
got_import objSetHitRadius, 0x34
got_import objSetAttack, 0x38
got_import D_8008C950, 0x3C
got_import objFreeObject, 0x40
got_import objHitsOn, 0x44
got_import sqrtf, 0x48
got_import D_8008C958, 0x4C
got_import objMove, 0x50
got_import objNewPlacement, 0x54
got_import objSetupObject, 0x58
dll_gp_relocs
    .word BossDrakorAster_setup
    .word BossDrakorAster_control
    .word BossDrakorAster_createFragment
dll_data_relocs
dll_got_end

dll_text

glabel BossDrakorAster_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel BossDrakorAster_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel BossDrakorAster_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $s0, 0x14($sp)
/* 0034 */ sw     $a0, 0x20($sp)
/* 0038 */ sw     $a1, 0x24($sp)
/* 003C */ sw     $a2, 0x28($sp)
/* 0040 */ lw     $t9, GOT_mathRnd($gp)
/* 0044 */ lw     $t6, 0x20($sp)
/* 0048 */ addiu  $a0, $zero, -0x400
/* 004C */ addiu  $a1, $zero, 0x400
/* 0050 */ jalr   $t9
/* 0054 */ lw     $s0, 0xB8($t6)
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ sh     $v0, 0x10($s0)
/* 0060 */ addiu  $a0, $zero, -0x400
/* 0064 */ lw     $t9, GOT_mathRnd($gp)
/* 0068 */ addiu  $a1, $zero, 0x400
/* 006C */ jalr   $t9
/* 0070 */ nop
/* 0074 */ lw     $gp, 0x18($sp)
/* 0078 */ sh     $v0, 0x12($s0)
/* 007C */ addiu  $a0, $zero, -0x400
/* 0080 */ lw     $t9, GOT_mathRnd($gp)
/* 0084 */ addiu  $a1, $zero, 0x400
/* 0088 */ jalr   $t9
/* 008C */ nop
/* 0090 */ lw     $v1, 0x20($sp)
/* 0094 */ lw     $gp, 0x18($sp)
/* 0098 */ sh     $v0, 0x14($s0)
/* 009C */ lhu    $t7, 0xB0($v1)
/* 00A0 */ addiu  $t9, $zero, 0x7F
/* 00A4 */ ori    $t8, $t7, 0x6000
/* 00A8 */ sh     $t8, 0xB0($v1)
/* 00AC */ sb     $t9, 0x8($s0)
/* 00B0 */ lw     $ra, 0x1C($sp)
/* 00B4 */ lw     $s0, 0x14($sp)
/* 00B8 */ jr     $ra
/* 00BC */ addiu  $sp, $sp, 0x20

# export 1
glabel BossDrakorAster_control
/* 00C0 */ lui    $gp, 0x0
/* 00C4 */ ori    $gp, $gp, 0x0
/* 00C8 */ nop
/* 00CC */ addiu  $sp, $sp, -0x80
/* 00D0 */ sw     $s0, 0x24($sp)
/* 00D4 */ or     $s0, $a0, $zero
/* 00D8 */ sw     $ra, 0x3C($sp)
/* 00DC */ sw     $gp, 0x38($sp)
/* 00E0 */ sw     $s4, 0x34($sp)
/* 00E4 */ sw     $s3, 0x30($sp)
/* 00E8 */ sw     $s2, 0x2C($sp)
/* 00EC */ sw     $s1, 0x28($sp)
/* 00F0 */ lw     $s4, 0xB8($s0)
/* 00F4 */ lw     $t6, 0x0($s4)
/* 00F8 */ bnel   $t6, $zero, .L118
/* 00FC */ lw     $t7, 0x4($s4)
/* 0100 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0104 */ jalr   $t9
/* 0108 */ nop
/* 010C */ lw     $gp, 0x38($sp)
/* 0110 */ sw     $v0, 0x0($s4)
/* 0114 */ lw     $t7, 0x4($s4)
.L118:
/* 0118 */ bnez   $t7, .L188
/* 011C */ nop
/* 0120 */ lw     $t9, GOT_objGetList($gp)
/* 0124 */ addiu  $a0, $sp, 0x54
/* 0128 */ addiu  $a1, $sp, 0x50
/* 012C */ jalr   $t9
/* 0130 */ nop
/* 0134 */ lw     $v1, 0x54($sp)
/* 0138 */ lw     $t8, 0x50($sp)
/* 013C */ lw     $gp, 0x38($sp)
/* 0140 */ addiu  $a0, $zero, 0x366
/* 0144 */ slt    $at, $v1, $t8
/* 0148 */ beqz   $at, .L188
/* 014C */ nop
.L150:
/* 0150 */ lw     $t9, 0x54($sp)
/* 0154 */ sll    $t0, $t9, 2
/* 0158 */ addu   $t1, $v0, $t0
/* 015C */ lw     $v1, 0x0($t1)
/* 0160 */ lh     $t2, 0x46($v1)
/* 0164 */ bnel   $a0, $t2, .L174
/* 0168 */ lw     $v1, 0x54($sp)
/* 016C */ sw     $v1, 0x4($s4)
/* 0170 */ lw     $v1, 0x54($sp)
.L174:
/* 0174 */ lw     $t3, 0x50($sp)
/* 0178 */ addiu  $v1, $v1, 0x1
/* 017C */ slt    $at, $v1, $t3
/* 0180 */ bnez   $at, .L150
/* 0184 */ sw     $v1, 0x54($sp)
.L188:
/* 0188 */ lw     $t9, GOT_objGetHit($gp)
/* 018C */ or     $a0, $s0, $zero
/* 0190 */ addiu  $a1, $sp, 0x74
/* 0194 */ addiu  $a2, $sp, 0x70
/* 0198 */ jalr   $t9
/* 019C */ addiu  $a3, $sp, 0x6C
/* 01A0 */ beqz   $v0, .L6B4
/* 01A4 */ lw     $gp, 0x38($sp)
/* 01A8 */ lwc1   $f4, 0xC($s0)
/* 01AC */ lw     $at, GOT_bss($gp)
/* 01B0 */ lw     $s1, GOT_bss($gp)
/* 01B4 */ lui    $s2, 0x20
/* 01B8 */ swc1   $f4, %lo(bss_C)($at)
/* 01BC */ lwc1   $f6, 0x10($s0)
/* 01C0 */ lw     $at, GOT_bss($gp)
/* 01C4 */ ori    $s2, $s2, 0x1
/* 01C8 */ lw     $s3, GOT_gDLL_partfx($gp)
/* 01CC */ swc1   $f6, %lo(bss_10)($at)
/* 01D0 */ lwc1   $f8, 0x14($s0)
/* 01D4 */ lw     $at, GOT_bss($gp)
/* 01D8 */ sw     $zero, 0x54($sp)
/* 01DC */ addiu  $s1, $s1, %lo(bss_0)
/* 01E0 */ swc1   $f8, %lo(bss_14)($at)
/* 01E4 */ lui    $at, 0x3F80
/* 01E8 */ mtc1   $at, $f10
/* 01EC */ lw     $at, GOT_bss($gp)
/* 01F0 */ swc1   $f10, %lo(bss_8)($at)
.L1F4:
/* 01F4 */ lw     $t5, 0x0($s3)
/* 01F8 */ addiu  $t4, $zero, -0x1
/* 01FC */ sw     $t4, 0x10($sp)
/* 0200 */ sw     $zero, 0x14($sp)
/* 0204 */ lw     $t6, 0x0($t5)
/* 0208 */ or     $a0, $s0, $zero
/* 020C */ addiu  $a1, $zero, 0x6DF
/* 0210 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 0214 */ or     $a2, $s1, $zero
/* 0218 */ or     $a3, $s2, $zero
/* 021C */ jalr   $t9
/* 0220 */ nop
/* 0224 */ lw     $v1, 0x54($sp)
/* 0228 */ lw     $gp, 0x38($sp)
/* 022C */ addiu  $v1, $v1, 0x1
/* 0230 */ slti   $at, $v1, 0x14
/* 0234 */ bnez   $at, .L1F4
/* 0238 */ sw     $v1, 0x54($sp)
/* 023C */ lw     $t7, 0x74($sp)
/* 0240 */ addiu  $at, $zero, 0x4DB
/* 0244 */ lh     $v0, 0x46($t7)
/* 0248 */ beq    $v0, $at, .L258
/* 024C */ addiu  $at, $zero, 0x4DC
/* 0250 */ bnel   $v0, $at, .L498
/* 0254 */ lwc1   $f4, 0xC($s0)
.L258:
/* 0258 */ lw     $t0, GOT_data($gp)
/* 025C */ lb     $t8, 0xAD($s0)
/* 0260 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0264 */ addiu  $t0, $t0, %lo(data_C)
/* 0268 */ addu   $t1, $t8, $t0
/* 026C */ lbu    $a2, 0x0($t1)
/* 0270 */ lw     $t2, 0x0($t2)
/* 0274 */ sw     $zero, 0x18($sp)
/* 0278 */ sw     $zero, 0x14($sp)
/* 027C */ sw     $zero, 0x10($sp)
/* 0280 */ lw     $t3, 0x0($t2)
/* 0284 */ or     $a0, $s0, $zero
/* 0288 */ addiu  $a1, $zero, 0x991
/* 028C */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0290 */ or     $a3, $zero, $zero
/* 0294 */ jalr   $t9
/* 0298 */ nop
/* 029C */ lw     $gp, 0x38($sp)
/* 02A0 */ sw     $v0, 0x4C($sp)
/* 02A4 */ addiu  $a0, $zero, 0x50
/* 02A8 */ lw     $t9, GOT_mathRnd($gp)
/* 02AC */ addiu  $a1, $zero, 0x78
/* 02B0 */ jalr   $t9
/* 02B4 */ nop
/* 02B8 */ mtc1   $v0, $f4
/* 02BC */ lui    $at, 0x42C8
/* 02C0 */ mtc1   $at, $f8
/* 02C4 */ cvt.s.w $f6, $f4
/* 02C8 */ lwc1   $f4, 0x24($s0)
/* 02CC */ lw     $gp, 0x38($sp)
/* 02D0 */ addiu  $a0, $zero, 0x50
/* 02D4 */ addiu  $a1, $zero, 0x78
/* 02D8 */ div.s  $f10, $f6, $f8
/* 02DC */ mtc1   $zero, $f8
/* 02E0 */ mul.s  $f6, $f10, $f4
/* 02E4 */ sub.s  $f10, $f8, $f6
/* 02E8 */ swc1   $f10, 0x24($s0)
/* 02EC */ lw     $t9, GOT_mathRnd($gp)
/* 02F0 */ jalr   $t9
/* 02F4 */ nop
/* 02F8 */ mtc1   $v0, $f4
/* 02FC */ lui    $at, 0x42C8
/* 0300 */ mtc1   $at, $f6
/* 0304 */ cvt.s.w $f8, $f4
/* 0308 */ lwc1   $f4, 0x28($s0)
/* 030C */ lw     $gp, 0x38($sp)
/* 0310 */ addiu  $a0, $zero, 0x50
/* 0314 */ addiu  $a1, $zero, 0x78
/* 0318 */ div.s  $f10, $f8, $f6
/* 031C */ mtc1   $zero, $f6
/* 0320 */ mul.s  $f8, $f10, $f4
/* 0324 */ sub.s  $f10, $f6, $f8
/* 0328 */ swc1   $f10, 0x28($s0)
/* 032C */ lw     $t9, GOT_mathRnd($gp)
/* 0330 */ jalr   $t9
/* 0334 */ nop
/* 0338 */ mtc1   $v0, $f4
/* 033C */ lui    $at, 0x42C8
/* 0340 */ mtc1   $at, $f8
/* 0344 */ cvt.s.w $f6, $f4
/* 0348 */ lwc1   $f4, 0x2C($s0)
/* 034C */ lw     $gp, 0x38($sp)
/* 0350 */ addiu  $a0, $zero, -0x400
/* 0354 */ addiu  $a1, $zero, 0x400
/* 0358 */ div.s  $f10, $f6, $f8
/* 035C */ mtc1   $zero, $f8
/* 0360 */ mul.s  $f6, $f10, $f4
/* 0364 */ sub.s  $f10, $f8, $f6
/* 0368 */ swc1   $f10, 0x2C($s0)
/* 036C */ lw     $t9, GOT_mathRnd($gp)
/* 0370 */ jalr   $t9
/* 0374 */ nop
/* 0378 */ lw     $gp, 0x38($sp)
/* 037C */ sh     $v0, 0x10($s4)
/* 0380 */ addiu  $a0, $zero, -0x400
/* 0384 */ lw     $t9, GOT_mathRnd($gp)
/* 0388 */ addiu  $a1, $zero, 0x400
/* 038C */ jalr   $t9
/* 0390 */ nop
/* 0394 */ lw     $gp, 0x38($sp)
/* 0398 */ sh     $v0, 0x12($s4)
/* 039C */ addiu  $a0, $zero, -0x400
/* 03A0 */ lw     $t9, GOT_mathRnd($gp)
/* 03A4 */ addiu  $a1, $zero, 0x400
/* 03A8 */ jalr   $t9
/* 03AC */ nop
/* 03B0 */ lw     $gp, 0x38($sp)
/* 03B4 */ addiu  $t4, $zero, 0x7F
/* 03B8 */ sh     $v0, 0x14($s4)
/* 03BC */ sb     $t4, 0x8($s4)
/* 03C0 */ lw     $t9, GOT_objHitsOff($gp)
/* 03C4 */ or     $a0, $s0, $zero
/* 03C8 */ jalr   $t9
/* 03CC */ nop
/* 03D0 */ lw     $t5, 0x74($sp)
/* 03D4 */ addiu  $at, $zero, 0x4DC
/* 03D8 */ lw     $gp, 0x38($sp)
/* 03DC */ lh     $t6, 0x46($t5)
/* 03E0 */ bne    $t6, $at, .L660
/* 03E4 */ nop
/* 03E8 */ lw     $t9, GOT_camEnableShakeOffset($gp)
/* 03EC */ jalr   $t9
/* 03F0 */ nop
/* 03F4 */ lw     $gp, 0x38($sp)
/* 03F8 */ lui    $at, 0x3FC0
/* 03FC */ mtc1   $at, $f12
/* 0400 */ lw     $t9, GOT_camSetShake($gp)
/* 0404 */ jalr   $t9
/* 0408 */ nop
/* 040C */ lw     $gp, 0x38($sp)
/* 0410 */ sw     $zero, 0x54($sp)
.L414:
/* 0414 */ lw     $t8, 0x0($s3)
/* 0418 */ addiu  $t7, $zero, -0x1
/* 041C */ sw     $t7, 0x10($sp)
/* 0420 */ sw     $zero, 0x14($sp)
/* 0424 */ lw     $t0, 0x0($t8)
/* 0428 */ or     $a0, $s0, $zero
/* 042C */ addiu  $a1, $zero, 0x6E0
/* 0430 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 0434 */ or     $a2, $s1, $zero
/* 0438 */ or     $a3, $s2, $zero
/* 043C */ jalr   $t9
/* 0440 */ nop
/* 0444 */ lw     $v1, 0x54($sp)
/* 0448 */ lw     $gp, 0x38($sp)
/* 044C */ addiu  $v1, $v1, 0x1
/* 0450 */ slti   $at, $v1, 0xA
/* 0454 */ bnez   $at, .L414
/* 0458 */ sw     $v1, 0x54($sp)
/* 045C */ lw     $t2, 0x0($s3)
/* 0460 */ addiu  $t1, $zero, -0x1
/* 0464 */ sw     $t1, 0x10($sp)
/* 0468 */ sw     $zero, 0x14($sp)
/* 046C */ lw     $t3, 0x0($t2)
/* 0470 */ or     $a0, $s0, $zero
/* 0474 */ addiu  $a1, $zero, 0x6E1
/* 0478 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 047C */ or     $a2, $s1, $zero
/* 0480 */ or     $a3, $s2, $zero
/* 0484 */ jalr   $t9
/* 0488 */ nop
/* 048C */ b      .L660
/* 0490 */ lw     $gp, 0x38($sp)
/* 0494 */ lwc1   $f4, 0xC($s0)
.L498:
/* 0498 */ lw     $at, GOT_bss($gp)
/* 049C */ swc1   $f4, %lo(bss_C)($at)
/* 04A0 */ lwc1   $f8, 0x10($s0)
/* 04A4 */ lw     $at, GOT_bss($gp)
/* 04A8 */ swc1   $f8, %lo(bss_10)($at)
/* 04AC */ lwc1   $f6, 0x14($s0)
/* 04B0 */ lw     $at, GOT_bss($gp)
/* 04B4 */ sw     $zero, 0x54($sp)
/* 04B8 */ swc1   $f6, %lo(bss_14)($at)
/* 04BC */ lui    $at, 0x3F80
/* 04C0 */ mtc1   $at, $f10
/* 04C4 */ lw     $at, GOT_bss($gp)
/* 04C8 */ swc1   $f10, %lo(bss_8)($at)
.L4CC:
/* 04CC */ lw     $t5, 0x0($s3)
/* 04D0 */ addiu  $t4, $zero, -0x1
/* 04D4 */ sw     $t4, 0x10($sp)
/* 04D8 */ sw     $zero, 0x14($sp)
/* 04DC */ lw     $t6, 0x0($t5)
/* 04E0 */ or     $a0, $s0, $zero
/* 04E4 */ addiu  $a1, $zero, 0x6E0
/* 04E8 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 04EC */ or     $a2, $s1, $zero
/* 04F0 */ or     $a3, $s2, $zero
/* 04F4 */ jalr   $t9
/* 04F8 */ nop
/* 04FC */ lw     $v1, 0x54($sp)
/* 0500 */ lw     $gp, 0x38($sp)
/* 0504 */ addiu  $v1, $v1, 0x1
/* 0508 */ slti   $at, $v1, 0xA
/* 050C */ bnez   $at, .L4CC
/* 0510 */ sw     $v1, 0x54($sp)
/* 0514 */ lw     $t8, 0x0($s3)
/* 0518 */ addiu  $t7, $zero, -0x1
/* 051C */ sw     $t7, 0x10($sp)
/* 0520 */ sw     $zero, 0x14($sp)
/* 0524 */ lw     $t0, 0x0($t8)
/* 0528 */ or     $a0, $s0, $zero
/* 052C */ addiu  $a1, $zero, 0x6E1
/* 0530 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 0534 */ or     $a2, $s1, $zero
/* 0538 */ or     $a3, $s2, $zero
/* 053C */ jalr   $t9
/* 0540 */ nop
/* 0544 */ lb     $v1, 0xAD($s0)
/* 0548 */ lw     $gp, 0x38($sp)
/* 054C */ addiu  $t1, $zero, 0x7F
/* 0550 */ bnez   $v1, .L5BC
/* 0554 */ addiu  $t0, $v1, -0x1
/* 0558 */ sb     $t1, 0x8($s4)
/* 055C */ sb     $zero, 0x36($s0)
/* 0560 */ lbu    $t2, 0x9($s4)
/* 0564 */ lw     $t5, GOT_data($gp)
/* 0568 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 056C */ ori    $t3, $t2, 0x1
/* 0570 */ sb     $t3, 0x9($s4)
/* 0574 */ lb     $t4, 0xAD($s0)
/* 0578 */ addiu  $t5, $t5, %lo(data_C)
/* 057C */ lw     $t7, 0x0($t7)
/* 0580 */ addu   $t6, $t4, $t5
/* 0584 */ lbu    $a2, 0x0($t6)
/* 0588 */ sw     $zero, 0x18($sp)
/* 058C */ sw     $zero, 0x14($sp)
/* 0590 */ sw     $zero, 0x10($sp)
/* 0594 */ lw     $t8, 0x0($t7)
/* 0598 */ or     $a0, $s0, $zero
/* 059C */ addiu  $a1, $zero, 0x992
/* 05A0 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 05A4 */ or     $a3, $zero, $zero
/* 05A8 */ jalr   $t9
/* 05AC */ nop
/* 05B0 */ lw     $gp, 0x38($sp)
/* 05B4 */ b      .L660
/* 05B8 */ sw     $v0, 0x4C($sp)
.L5BC:
/* 05BC */ lw     $t9, GOT_text($gp)
/* 05C0 */ sb     $t0, 0xAD($s0)
/* 05C4 */ or     $a0, $s0, $zero
/* 05C8 */ addiu  $t9, $t9, %lo(BossDrakorAster_createFragment)
/* 05CC */ jalr   $t9
/* 05D0 */ andi   $a1, $t0, 0xFF
/* 05D4 */ lw     $gp, 0x38($sp)
/* 05D8 */ lb     $t1, 0xAD($s0)
/* 05DC */ or     $a0, $s0, $zero
/* 05E0 */ lw     $t2, GOT_data($gp)
/* 05E4 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 05E8 */ addiu  $a1, $zero, 0x992
/* 05EC */ addiu  $t2, $t2, %lo(data_C)
/* 05F0 */ addu   $t3, $t1, $t2
/* 05F4 */ lbu    $a2, 0x0($t3)
/* 05F8 */ lw     $t4, 0x0($t4)
/* 05FC */ sw     $zero, 0x18($sp)
/* 0600 */ sw     $zero, 0x14($sp)
/* 0604 */ sw     $zero, 0x10($sp)
/* 0608 */ lw     $t5, 0x0($t4)
/* 060C */ or     $a3, $zero, $zero
/* 0610 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 0614 */ jalr   $t9
/* 0618 */ nop
/* 061C */ lw     $gp, 0x38($sp)
/* 0620 */ sw     $v0, 0x4C($sp)
/* 0624 */ lb     $t6, 0xAD($s0)
/* 0628 */ lw     $t8, GOT_data($gp)
/* 062C */ lw     $t9, GOT_objSetHitRadius($gp)
/* 0630 */ sll    $t7, $t6, 2
/* 0634 */ addiu  $t8, $t8, %lo(data_0)
/* 0638 */ addu   $t0, $t7, $t8
/* 063C */ lwc1   $f4, 0x0($t0)
/* 0640 */ or     $a0, $s0, $zero
/* 0644 */ trunc.w.s $f8, $f4
/* 0648 */ mfc1   $a1, $f8
/* 064C */ nop
/* 0650 */ sll    $t2, $a1, 16
/* 0654 */ jalr   $t9
/* 0658 */ sra    $a1, $t2, 16
/* 065C */ lw     $gp, 0x38($sp)
.L660:
/* 0660 */ lw     $t9, GOT_mathRnd($gp)
/* 0664 */ addiu  $a0, $zero, 0x50
/* 0668 */ addiu  $a1, $zero, 0x78
/* 066C */ jalr   $t9
/* 0670 */ nop
/* 0674 */ mtc1   $v0, $f6
/* 0678 */ lui    $at, 0x42C8
/* 067C */ mtc1   $at, $f4
/* 0680 */ cvt.s.w $f10, $f6
/* 0684 */ lw     $gp, 0x38($sp)
/* 0688 */ lw     $a0, 0x4C($sp)
/* 068C */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0690 */ div.s  $f8, $f10, $f4
/* 0694 */ lw     $t4, 0x0($t4)
/* 0698 */ lw     $t5, 0x0($t4)
/* 069C */ lw     $t9, 0x18($t5)  # gDLL_amsfx[5]
/* 06A0 */ mfc1   $a1, $f8
/* 06A4 */ jalr   $t9
/* 06A8 */ nop
/* 06AC */ b      .L6D0
/* 06B0 */ lw     $gp, 0x38($sp)
.L6B4:
/* 06B4 */ lw     $t9, GOT_objSetAttack($gp)
/* 06B8 */ or     $a0, $s0, $zero
/* 06BC */ addiu  $a1, $zero, 0xA
/* 06C0 */ addiu  $a2, $zero, 0x1
/* 06C4 */ jalr   $t9
/* 06C8 */ or     $a3, $zero, $zero
/* 06CC */ lw     $gp, 0x38($sp)
.L6D0:
/* 06D0 */ lb     $v0, 0x8($s4)
/* 06D4 */ blezl  $v0, .L738
/* 06D8 */ lw     $v0, 0x4($s4)
/* 06DC */ lw     $t6, GOT_D_8008C950($gp)
/* 06E0 */ lbu    $t6, 0x0($t6)
/* 06E4 */ subu   $t7, $v0, $t6
/* 06E8 */ sb     $t7, 0x8($s4)
/* 06EC */ lb     $t8, 0x8($s4)
/* 06F0 */ bgtzl  $t8, .L738
/* 06F4 */ lw     $v0, 0x4($s4)
/* 06F8 */ lbu    $t0, 0x9($s4)
/* 06FC */ andi   $t1, $t0, 0x1
/* 0700 */ beqz   $t1, .L720
/* 0704 */ nop
/* 0708 */ lw     $t9, GOT_objFreeObject($gp)
/* 070C */ or     $a0, $s0, $zero
/* 0710 */ jalr   $t9
/* 0714 */ nop
/* 0718 */ b      .L734
/* 071C */ lw     $gp, 0x38($sp)
.L720:
/* 0720 */ lw     $t9, GOT_objHitsOn($gp)
/* 0724 */ or     $a0, $s0, $zero
/* 0728 */ jalr   $t9
/* 072C */ nop
/* 0730 */ lw     $gp, 0x38($sp)
.L734:
/* 0734 */ lw     $v0, 0x4($s4)
.L738:
/* 0738 */ lwc1   $f10, 0xC($s0)
/* 073C */ lwc1   $f8, 0x10($s0)
/* 0740 */ lwc1   $f6, 0xC($v0)
/* 0744 */ lwc1   $f4, 0x10($v0)
/* 0748 */ lw     $t9, GOT_sqrtf($gp)
/* 074C */ sub.s  $f2, $f6, $f10
/* 0750 */ lwc1   $f10, 0x14($s0)
/* 0754 */ lwc1   $f6, 0x14($v0)
/* 0758 */ sub.s  $f14, $f4, $f8
/* 075C */ mul.s  $f4, $f2, $f2
/* 0760 */ swc1   $f2, 0x68($sp)
/* 0764 */ sub.s  $f16, $f6, $f10
/* 0768 */ mul.s  $f8, $f14, $f14
/* 076C */ swc1   $f14, 0x64($sp)
/* 0770 */ mul.s  $f10, $f16, $f16
/* 0774 */ swc1   $f16, 0x60($sp)
/* 0778 */ add.s  $f6, $f4, $f8
/* 077C */ jalr   $t9
/* 0780 */ add.s  $f12, $f6, $f10
/* 0784 */ lui    $at, 0x42C8
/* 0788 */ mtc1   $at, $f4
/* 078C */ mtc1   $zero, $f8
/* 0790 */ lw     $gp, 0x38($sp)
/* 0794 */ mul.s  $f18, $f0, $f4
/* 0798 */ lwc1   $f2, 0x68($sp)
/* 079C */ lwc1   $f14, 0x64($sp)
/* 07A0 */ lwc1   $f16, 0x60($sp)
/* 07A4 */ c.eq.s $f8, $f18
/* 07A8 */ nop
/* 07AC */ bc1fl  .L7C0
/* 07B0 */ div.s  $f10, $f2, $f18
/* 07B4 */ lw     $at, GOT_ro($gp)
/* 07B8 */ lwc1   $f18, %lo(ro_0)($at)
/* 07BC */ div.s  $f10, $f2, $f18
.L7C0:
/* 07C0 */ lwc1   $f6, 0x24($s0)
/* 07C4 */ lwc1   $f8, 0x28($s0)
/* 07C8 */ lh     $t2, 0x0($s0)
/* 07CC */ lh     $t5, 0x2($s0)
/* 07D0 */ lh     $t7, 0x4($s0)
/* 07D4 */ lw     $at, GOT_D_8008C958($gp)
/* 07D8 */ or     $a0, $s0, $zero
/* 07DC */ add.s  $f4, $f6, $f10
/* 07E0 */ div.s  $f6, $f14, $f18
/* 07E4 */ swc1   $f4, 0x24($s0)
/* 07E8 */ lwc1   $f4, 0x2C($s0)
/* 07EC */ add.s  $f10, $f8, $f6
/* 07F0 */ div.s  $f8, $f16, $f18
/* 07F4 */ swc1   $f10, 0x28($s0)
/* 07F8 */ lwc1   $f10, 0x24($s0)
/* 07FC */ add.s  $f6, $f4, $f8
/* 0800 */ lwc1   $f8, 0x28($s0)
/* 0804 */ swc1   $f6, 0x2C($s0)
/* 0808 */ lh     $t3, 0x14($s4)
/* 080C */ addu   $t4, $t2, $t3
/* 0810 */ sh     $t4, 0x0($s0)
/* 0814 */ lh     $t9, 0x12($s4)
/* 0818 */ addu   $t6, $t5, $t9
/* 081C */ sh     $t6, 0x2($s0)
/* 0820 */ lh     $t8, 0x10($s4)
/* 0824 */ addu   $t0, $t7, $t8
/* 0828 */ sh     $t0, 0x4($s0)
/* 082C */ lwc1   $f0, 0x0($at)
/* 0830 */ lw     $t9, GOT_objMove($gp)
/* 0834 */ mul.s  $f4, $f10, $f0
/* 0838 */ lwc1   $f10, 0x2C($s0)
/* 083C */ mul.s  $f6, $f8, $f0
/* 0840 */ mfc1   $a1, $f4
/* 0844 */ mul.s  $f4, $f10, $f0
/* 0848 */ mfc1   $a2, $f6
/* 084C */ mfc1   $a3, $f4
/* 0850 */ jalr   $t9
/* 0854 */ nop
/* 0858 */ lw     $v1, 0x0($s4)
/* 085C */ lwc1   $f6, 0x18($s0)
/* 0860 */ lwc1   $f4, 0x1C($s0)
/* 0864 */ lwc1   $f8, 0x18($v1)
/* 0868 */ lwc1   $f10, 0x1C($v1)
/* 086C */ lw     $gp, 0x38($sp)
/* 0870 */ sub.s  $f2, $f8, $f6
/* 0874 */ lwc1   $f6, 0x20($s0)
/* 0878 */ lwc1   $f8, 0x20($v1)
/* 087C */ sub.s  $f14, $f10, $f4
/* 0880 */ mul.s  $f10, $f2, $f2
/* 0884 */ lw     $t9, GOT_sqrtf($gp)
/* 0888 */ sub.s  $f16, $f8, $f6
/* 088C */ mul.s  $f4, $f14, $f14
/* 0890 */ add.s  $f8, $f10, $f4
/* 0894 */ mul.s  $f6, $f16, $f16
/* 0898 */ jalr   $t9
/* 089C */ add.s  $f12, $f8, $f6
/* 08A0 */ lui    $at, 0x4370
/* 08A4 */ mtc1   $at, $f2
/* 08A8 */ lw     $gp, 0x38($sp)
/* 08AC */ c.lt.s $f0, $f2
/* 08B0 */ nop
/* 08B4 */ bc1fl  .LB68
/* 08B8 */ lw     $a0, 0xC($s4)
/* 08BC */ div.s  $f4, $f0, $f2
/* 08C0 */ lw     $a0, 0xC($s4)
/* 08C4 */ lui    $at, 0x3F80
/* 08C8 */ mtc1   $at, $f10
/* 08CC */ bnez   $a0, .LA28
/* 08D0 */ sub.s  $f18, $f10, $f4
/* 08D4 */ lw     $t2, GOT_data($gp)
/* 08D8 */ lb     $t1, 0xAD($s0)
/* 08DC */ or     $a0, $s0, $zero
/* 08E0 */ addiu  $t2, $t2, %lo(data_C)
/* 08E4 */ addu   $t3, $t1, $t2
/* 08E8 */ lbu    $t4, 0x0($t3)
/* 08EC */ addiu  $a1, $zero, 0x993
/* 08F0 */ lui    $at, 0x4F80
/* 08F4 */ mtc1   $t4, $f8
/* 08F8 */ bgez   $t4, .L90C
/* 08FC */ cvt.s.w $f6, $f8
/* 0900 */ mtc1   $at, $f10
/* 0904 */ nop
/* 0908 */ add.s  $f6, $f6, $f10
.L90C:
/* 090C */ mul.s  $f4, $f6, $f18
/* 0910 */ addiu  $a2, $zero, 0x1
/* 0914 */ lui    $at, 0x4F00
/* 0918 */ cfc1   $t5, $31
/* 091C */ ctc1   $a2, $31
/* 0920 */ nop
/* 0924 */ cvt.w.s $f8, $f4
/* 0928 */ cfc1   $a2, $31
/* 092C */ nop
/* 0930 */ andi   $a2, $a2, 0x78
/* 0934 */ beql   $a2, $zero, .L984
/* 0938 */ mfc1   $a2, $f8
/* 093C */ mtc1   $at, $f8
/* 0940 */ addiu  $a2, $zero, 0x1
/* 0944 */ sub.s  $f8, $f4, $f8
/* 0948 */ ctc1   $a2, $31
/* 094C */ nop
/* 0950 */ cvt.w.s $f8, $f8
/* 0954 */ cfc1   $a2, $31
/* 0958 */ nop
/* 095C */ andi   $a2, $a2, 0x78
/* 0960 */ bnez   $a2, .L978
/* 0964 */ nop
/* 0968 */ mfc1   $a2, $f8
/* 096C */ lui    $at, 0x8000
/* 0970 */ b      .L990
/* 0974 */ or     $a2, $a2, $at
.L978:
/* 0978 */ b      .L990
/* 097C */ addiu  $a2, $zero, -0x1
/* 0980 */ mfc1   $a2, $f8
.L984:
/* 0984 */ nop
/* 0988 */ bltz   $a2, .L978
/* 098C */ nop
.L990:
/* 0990 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0994 */ sw     $zero, 0x10($sp)
/* 0998 */ sw     $zero, 0x14($sp)
/* 099C */ lw     $t6, 0x0($t6)
/* 09A0 */ sw     $zero, 0x18($sp)
/* 09A4 */ swc1   $f18, 0x5C($sp)
/* 09A8 */ lw     $t7, 0x0($t6)
/* 09AC */ andi   $t9, $a2, 0xFF
/* 09B0 */ or     $a2, $t9, $zero
/* 09B4 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 09B8 */ ctc1   $t5, $31
/* 09BC */ or     $a3, $zero, $zero
/* 09C0 */ jalr   $t9
/* 09C4 */ nop
/* 09C8 */ lw     $gp, 0x38($sp)
/* 09CC */ sw     $v0, 0xC($s4)
/* 09D0 */ addiu  $a0, $zero, 0x50
/* 09D4 */ lw     $t9, GOT_mathRnd($gp)
/* 09D8 */ addiu  $a1, $zero, 0x78
/* 09DC */ jalr   $t9
/* 09E0 */ nop
/* 09E4 */ mtc1   $v0, $f10
/* 09E8 */ lui    $at, 0x42C8
/* 09EC */ mtc1   $at, $f4
/* 09F0 */ cvt.s.w $f6, $f10
/* 09F4 */ lw     $gp, 0x38($sp)
/* 09F8 */ lw     $a0, 0xC($s4)
/* 09FC */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0A00 */ div.s  $f8, $f6, $f4
/* 0A04 */ lw     $t8, 0x0($t8)
/* 0A08 */ lw     $t0, 0x0($t8)
/* 0A0C */ lw     $t9, 0x18($t0)  # gDLL_amsfx[5]
/* 0A10 */ mfc1   $a1, $f8
/* 0A14 */ jalr   $t9
/* 0A18 */ nop
/* 0A1C */ lw     $gp, 0x38($sp)
/* 0A20 */ lwc1   $f18, 0x5C($sp)
/* 0A24 */ lw     $a0, 0xC($s4)
.LA28:
/* 0A28 */ lhu    $t1, 0x4($s0)
/* 0A2C */ lhu    $t2, 0x2($s0)
/* 0A30 */ lhu    $t4, 0x0($s0)
/* 0A34 */ addu   $t3, $t1, $t2
/* 0A38 */ addu   $v0, $t3, $t4
/* 0A3C */ andi   $t5, $v0, 0xFFFF
/* 0A40 */ sra    $t6, $t5, 10
/* 0A44 */ sll    $t7, $t6, 24
/* 0A48 */ sra    $t8, $t7, 24
/* 0A4C */ bgez   $t8, .LA5C
/* 0A50 */ or     $v0, $t8, $zero
/* 0A54 */ b      .LA60
/* 0A58 */ negu   $v1, $t8
.LA5C:
/* 0A5C */ or     $v1, $v0, $zero
.LA60:
/* 0A60 */ addiu  $t0, $v1, 0x3F
/* 0A64 */ mtc1   $t0, $f10
/* 0A68 */ lui    $at, 0x42FE
/* 0A6C */ mtc1   $at, $f4
/* 0A70 */ cvt.s.w $f6, $f10
/* 0A74 */ lw     $t1, GOT_data($gp)
/* 0A78 */ lb     $t9, 0xAD($s0)
/* 0A7C */ lui    $at, 0x4F80
/* 0A80 */ addiu  $t1, $t1, %lo(data_C)
/* 0A84 */ addu   $t2, $t9, $t1
/* 0A88 */ div.s  $f8, $f6, $f4
/* 0A8C */ lbu    $t3, 0x0($t2)
/* 0A90 */ mtc1   $t3, $f6
/* 0A94 */ nop
/* 0A98 */ cvt.s.w $f4, $f6
/* 0A9C */ mul.s  $f10, $f8, $f18
/* 0AA0 */ bgez   $t3, .LAB4
/* 0AA4 */ nop
/* 0AA8 */ mtc1   $at, $f8
/* 0AAC */ nop
/* 0AB0 */ add.s  $f4, $f4, $f8
.LAB4:
/* 0AB4 */ mul.s  $f6, $f4, $f10
/* 0AB8 */ addiu  $a1, $zero, 0x1
/* 0ABC */ lui    $at, 0x4F00
/* 0AC0 */ cfc1   $t4, $31
/* 0AC4 */ ctc1   $a1, $31
/* 0AC8 */ nop
/* 0ACC */ cvt.w.s $f8, $f6
/* 0AD0 */ cfc1   $a1, $31
/* 0AD4 */ nop
/* 0AD8 */ andi   $a1, $a1, 0x78
/* 0ADC */ beql   $a1, $zero, .LB2C
/* 0AE0 */ mfc1   $a1, $f8
/* 0AE4 */ mtc1   $at, $f8
/* 0AE8 */ addiu  $a1, $zero, 0x1
/* 0AEC */ sub.s  $f8, $f6, $f8
/* 0AF0 */ ctc1   $a1, $31
/* 0AF4 */ nop
/* 0AF8 */ cvt.w.s $f8, $f8
/* 0AFC */ cfc1   $a1, $31
/* 0B00 */ nop
/* 0B04 */ andi   $a1, $a1, 0x78
/* 0B08 */ bnez   $a1, .LB20
/* 0B0C */ nop
/* 0B10 */ mfc1   $a1, $f8
/* 0B14 */ lui    $at, 0x8000
/* 0B18 */ b      .LB38
/* 0B1C */ or     $a1, $a1, $at
.LB20:
/* 0B20 */ b      .LB38
/* 0B24 */ addiu  $a1, $zero, -0x1
/* 0B28 */ mfc1   $a1, $f8
.LB2C:
/* 0B2C */ nop
/* 0B30 */ bltz   $a1, .LB20
/* 0B34 */ nop
.LB38:
/* 0B38 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0B3C */ ctc1   $t4, $31
/* 0B40 */ andi   $t5, $a1, 0xFF
/* 0B44 */ lw     $t6, 0x0($t6)
/* 0B48 */ or     $a1, $t5, $zero
/* 0B4C */ lw     $t7, 0x0($t6)
/* 0B50 */ lw     $t9, 0x14($t7)  # gDLL_amsfx[4]
/* 0B54 */ jalr   $t9
/* 0B58 */ nop
/* 0B5C */ b      .LB90
/* 0B60 */ lw     $gp, 0x38($sp)
/* 0B64 */ lw     $a0, 0xC($s4)
.LB68:
/* 0B68 */ beql   $a0, $zero, .LB94
/* 0B6C */ lw     $ra, 0x3C($sp)
/* 0B70 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0B74 */ lw     $t8, 0x0($t8)
/* 0B78 */ lw     $t0, 0x0($t8)
/* 0B7C */ lw     $t9, 0x1C($t0)  # gDLL_amsfx[6]
/* 0B80 */ jalr   $t9
/* 0B84 */ nop
/* 0B88 */ lw     $gp, 0x38($sp)
/* 0B8C */ sw     $zero, 0xC($s4)
.LB90:
/* 0B90 */ lw     $ra, 0x3C($sp)
.LB94:
/* 0B94 */ lw     $s0, 0x24($sp)
/* 0B98 */ lw     $s1, 0x28($sp)
/* 0B9C */ lw     $s2, 0x2C($sp)
/* 0BA0 */ lw     $s3, 0x30($sp)
/* 0BA4 */ lw     $s4, 0x34($sp)
/* 0BA8 */ jr     $ra
/* 0BAC */ addiu  $sp, $sp, 0x80

# export 2
glabel BossDrakorAster_update
/* 0BB0 */ sw     $a0, 0x0($sp)
/* 0BB4 */ jr     $ra
/* 0BB8 */ nop

# export 3
glabel BossDrakorAster_print
/* 0BBC */ sw     $a0, 0x0($sp)
/* 0BC0 */ sw     $a1, 0x4($sp)
/* 0BC4 */ sw     $a2, 0x8($sp)
/* 0BC8 */ sw     $a3, 0xC($sp)
/* 0BCC */ jr     $ra
/* 0BD0 */ nop

# export 4
glabel BossDrakorAster_free
/* 0BD4 */ sw     $a0, 0x0($sp)
/* 0BD8 */ sw     $a1, 0x4($sp)
/* 0BDC */ jr     $ra
/* 0BE0 */ nop

# export 5
glabel BossDrakorAster_getModelFlags
/* 0BE4 */ sw     $a0, 0x0($sp)
/* 0BE8 */ or     $v0, $zero, $zero
/* 0BEC */ jr     $ra
/* 0BF0 */ nop

# export 6
glabel BossDrakorAster_getStateSize
/* 0BF4 */ sw     $a0, 0x0($sp)
/* 0BF8 */ sw     $a1, 0x4($sp)
/* 0BFC */ addiu  $v0, $zero, 0x18
/* 0C00 */ jr     $ra
/* 0C04 */ nop

# called by control; creates another asteroid that flies the opposite way
glabel BossDrakorAster_createFragment
/* 0C08 */ lui    $gp, 0x0
/* 0C0C */ ori    $gp, $gp, 0x0
/* 0C10 */ nop
/* 0C14 */ addiu  $sp, $sp, -0x30
/* 0C18 */ sw     $s0, 0x1C($sp)
/* 0C1C */ or     $s0, $a0, $zero
/* 0C20 */ sw     $ra, 0x24($sp)
/* 0C24 */ sw     $gp, 0x20($sp)
/* 0C28 */ sw     $a1, 0x34($sp)
/* 0C2C */ lw     $t9, GOT_objNewPlacement($gp)
/* 0C30 */ addiu  $a0, $zero, 0x24
/* 0C34 */ addiu  $a1, $zero, 0x4DB
/* 0C38 */ jalr   $t9
/* 0C3C */ nop
/* 0C40 */ lui    $at, 0x41A0
/* 0C44 */ mtc1   $at, $f0
/* 0C48 */ lwc1   $f6, 0x24($s0)
/* 0C4C */ lwc1   $f4, 0xC($s0)
/* 0C50 */ lw     $gp, 0x20($sp)
/* 0C54 */ mul.s  $f8, $f6, $f0
/* 0C58 */ addiu  $v1, $zero, 0xFE
/* 0C5C */ addiu  $t6, $zero, 0x2
/* 0C60 */ addiu  $t7, $zero, 0x1
/* 0C64 */ or     $a0, $v0, $zero
/* 0C68 */ addiu  $a1, $zero, 0x5
/* 0C6C */ addiu  $a2, $zero, -0x1
/* 0C70 */ sub.s  $f10, $f4, $f8
/* 0C74 */ addiu  $a3, $zero, -0x1
/* 0C78 */ swc1   $f10, 0x8($v0)
/* 0C7C */ lwc1   $f18, 0x28($s0)
/* 0C80 */ lwc1   $f16, 0x10($s0)
/* 0C84 */ mul.s  $f6, $f18, $f0
/* 0C88 */ sub.s  $f4, $f16, $f6
/* 0C8C */ swc1   $f4, 0xC($v0)
/* 0C90 */ lwc1   $f10, 0x2C($s0)
/* 0C94 */ lwc1   $f8, 0x14($s0)
/* 0C98 */ sb     $t6, 0x4($v0)
/* 0C9C */ mul.s  $f18, $f10, $f0
/* 0CA0 */ sb     $t7, 0x5($v0)
/* 0CA4 */ sb     $v1, 0x6($v0)
/* 0CA8 */ sb     $v1, 0x7($v0)
/* 0CAC */ sub.s  $f16, $f8, $f18
/* 0CB0 */ swc1   $f16, 0x10($v0)
/* 0CB4 */ lw     $t9, GOT_objSetupObject($gp)
/* 0CB8 */ sw     $zero, 0x10($sp)
/* 0CBC */ jalr   $t9
/* 0CC0 */ nop
/* 0CC4 */ lw     $gp, 0x20($sp)
/* 0CC8 */ beqz   $v0, .LD54
/* 0CCC */ or     $a0, $v0, $zero
/* 0CD0 */ mtc1   $zero, $f0
/* 0CD4 */ lwc1   $f6, 0x24($s0)
/* 0CD8 */ lw     $t1, GOT_data($gp)
/* 0CDC */ sub.s  $f4, $f0, $f6
/* 0CE0 */ addiu  $t1, $t1, %lo(data_0)
/* 0CE4 */ swc1   $f4, 0x24($v0)
/* 0CE8 */ lwc1   $f10, 0x28($s0)
/* 0CEC */ sub.s  $f8, $f0, $f10
/* 0CF0 */ swc1   $f8, 0x28($v0)
/* 0CF4 */ lwc1   $f18, 0x2C($s0)
/* 0CF8 */ sub.s  $f16, $f0, $f18
/* 0CFC */ swc1   $f16, 0x2C($v0)
/* 0D00 */ lbu    $t8, 0x37($sp)
/* 0D04 */ sb     $t8, 0xAD($v0)
/* 0D08 */ lb     $t9, 0xAD($v0)
/* 0D0C */ sll    $t0, $t9, 2
/* 0D10 */ addu   $t2, $t0, $t1
/* 0D14 */ lwc1   $f6, 0x0($t2)
/* 0D18 */ lw     $t9, GOT_objSetHitRadius($gp)
/* 0D1C */ sw     $v0, 0x2C($sp)
/* 0D20 */ trunc.w.s $f4, $f6
/* 0D24 */ mfc1   $a1, $f4
/* 0D28 */ nop
/* 0D2C */ sll    $t4, $a1, 16
/* 0D30 */ jalr   $t9
/* 0D34 */ sra    $a1, $t4, 16
/* 0D38 */ lw     $gp, 0x20($sp)
/* 0D3C */ lw     $a0, 0x2C($sp)
/* 0D40 */ lw     $t9, GOT_objHitsOn($gp)
/* 0D44 */ jalr   $t9
/* 0D48 */ nop
/* 0D4C */ lw     $gp, 0x20($sp)
/* 0D50 */ lw     $a0, 0x2C($sp)
.LD54:
/* 0D54 */ or     $v0, $a0, $zero
/* 0D58 */ lw     $ra, 0x24($sp)
/* 0D5C */ lw     $s0, 0x1C($sp)
/* 0D60 */ addiu  $sp, $sp, 0x30
/* 0D64 */ jr     $ra
/* 0D68 */ nop
/* 0D6C */ nop

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x41480000  # 12.5f
    .word 0x41C00000  # 24f
    .word 0x42340000  # 45f
data_C:
    .word 0x40607F00  # 3.50775f

dll_bss
bss_0: .space 0x8
bss_8: .space 0x4
bss_C: .space 0x4
bss_10: .space 0x4
bss_14: .space 0xC
