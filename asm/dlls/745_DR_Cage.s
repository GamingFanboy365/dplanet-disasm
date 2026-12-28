# DLL 745 (id 0x8218): DR_Cage (objects: DR_Cage)
# text 0xE10, rodata 0x80, data 0x10, bss 0x0
.include "dll.inc"

dll_header 8, 1, 1
dll_ctor   DR_Cage_ctor
dll_dtor   DR_Cage_dtor
dll_export DR_Cage_setup  # 0
dll_export DR_Cage_control  # 1
dll_export DR_Cage_update  # 2
dll_export DR_Cage_print  # 3
dll_export DR_Cage_free  # 4
dll_export DR_Cage_getModelFlags  # 5
dll_export DR_Cage_getStateSize  # 6
dll_export DR_Cage_wasHit  # 7
dll_header_end

dll_got
got_import objHitsOn, 0x10
got_import bitTableGet, 0x14
got_import bitTableSet, 0x18
got_import objNewPlacement, 0x1C
got_import objCreate, 0x20
got_import gDLL_amsfx, 0x24
got_import objFindNearestInGroup, 0x28
got_import objGetGroup, 0x2C
got_import sqrtf, 0x30
got_import arctan2f, 0x34
got_import sinCosF_A, 0x38
got_import D_8008C958, 0x3C
got_import mathRnd, 0x40
got_import objGetHit, 0x44
got_import objGetPlayer, 0x48
got_import objDrawModel, 0x4C
got_import objGetAttachPoint, 0x50
got_import objDelete, 0x54
got_import func_80060B20, 0x58
dll_gp_relocs
    .word DR_Cage_setup
    .word DR_Cage_control
    .word DR_Cage_update
    .word DR_Cage_print
    .word DR_Cage_free
    .word DR_Cage_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel DR_Cage_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DR_Cage_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DR_Cage_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x2C($sp)
/* 0034 */ sw     $a2, 0x30($sp)
/* 0038 */ lw     $t9, GOT_objHitsOn($gp)
/* 003C */ lw     $v1, 0xB8($a0)
/* 0040 */ sw     $a0, 0x28($sp)
/* 0044 */ jalr   $t9
/* 0048 */ sw     $v1, 0x24($sp)
/* 004C */ lw     $gp, 0x18($sp)
/* 0050 */ lw     $t6, 0x2C($sp)
/* 0054 */ lw     $t9, GOT_bitTableGet($gp)
/* 0058 */ lh     $a0, 0x1E($t6)
/* 005C */ jalr   $t9
/* 0060 */ nop
/* 0064 */ lw     $gp, 0x18($sp)
/* 0068 */ lw     $v1, 0x24($sp)
/* 006C */ beqz   $v0, .L88
/* 0070 */ lw     $a2, 0x2C($sp)
/* 0074 */ lbu    $t7, 0x14($v1)
/* 0078 */ andi   $t8, $t7, 0xFF7F
/* 007C */ ori    $t9, $t8, 0x80
/* 0080 */ b      .LA8
/* 0084 */ sb     $t9, 0x14($v1)
.L88:
/* 0088 */ lw     $t9, GOT_bitTableSet($gp)
/* 008C */ addiu  $a0, $zero, 0x7AA
/* 0090 */ addiu  $a1, $zero, 0x5
/* 0094 */ jalr   $t9
/* 0098 */ sw     $v1, 0x24($sp)
/* 009C */ lw     $gp, 0x18($sp)
/* 00A0 */ lw     $v1, 0x24($sp)
/* 00A4 */ lw     $a2, 0x2C($sp)
.LA8:
/* 00A8 */ lw     $v0, 0x28($sp)
/* 00AC */ lb     $t0, 0x18($a2)
/* 00B0 */ lw     $t2, GOT_text($gp)
/* 00B4 */ lui    $at, 0x4120
/* 00B8 */ sll    $t1, $t0, 8
/* 00BC */ addiu  $t2, $t2, %lo(DR_Cage_seqCallback)
/* 00C0 */ sh     $t1, 0x0($v0)
/* 00C4 */ sw     $t2, 0xBC($v0)
/* 00C8 */ lh     $t3, 0x1C($a2)
/* 00CC */ mtc1   $at, $f16
/* 00D0 */ mtc1   $t3, $f4
/* 00D4 */ nop
/* 00D8 */ cvt.s.w $f6, $f4
/* 00DC */ swc1   $f6, 0xC($v1)
/* 00E0 */ lh     $t4, 0x1A($a2)
/* 00E4 */ sw     $zero, 0x4($v1)
/* 00E8 */ mtc1   $t4, $f8
/* 00EC */ nop
/* 00F0 */ cvt.s.w $f10, $f8
/* 00F4 */ div.s  $f18, $f10, $f16
/* 00F8 */ swc1   $f18, 0x10($v1)
/* 00FC */ lw     $ra, 0x1C($sp)
/* 0100 */ jr     $ra
/* 0104 */ addiu  $sp, $sp, 0x28

# export 1
glabel DR_Cage_control
/* 0108 */ lui    $gp, 0x0
/* 010C */ ori    $gp, $gp, 0x0
/* 0110 */ nop
/* 0114 */ addiu  $sp, $sp, -0x98
/* 0118 */ sw     $s0, 0x28($sp)
/* 011C */ or     $s0, $a0, $zero
/* 0120 */ sw     $ra, 0x34($sp)
/* 0124 */ sw     $gp, 0x30($sp)
/* 0128 */ sw     $s1, 0x2C($sp)
/* 012C */ lui    $at, 0x4396
/* 0130 */ lw     $s1, 0xB8($s0)
/* 0134 */ lw     $t6, 0x4C($s0)
/* 0138 */ mtc1   $at, $f4
/* 013C */ sw     $t6, 0x90($sp)
/* 0140 */ swc1   $f4, 0x58($sp)
/* 0144 */ lw     $t7, 0x0($s1)
/* 0148 */ bnel   $t7, $zero, .L1CC
/* 014C */ lw     $t3, 0x14($s1)
/* 0150 */ lw     $t9, GOT_objNewPlacement($gp)
/* 0154 */ addiu  $a0, $zero, 0x20
/* 0158 */ addiu  $a1, $zero, 0x477
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ lw     $gp, 0x30($sp)
/* 0168 */ addiu  $t8, $zero, 0x2
/* 016C */ addiu  $t9, $zero, 0x1
/* 0170 */ sb     $t8, 0x4($v0)
/* 0174 */ sb     $t9, 0x5($v0)
/* 0178 */ lwc1   $f6, 0xC($s0)
/* 017C */ or     $a0, $v0, $zero
/* 0180 */ addiu  $a1, $zero, 0x5
/* 0184 */ swc1   $f6, 0x8($v0)
/* 0188 */ lwc1   $f8, 0x10($s0)
/* 018C */ addiu  $a2, $zero, -0x1
/* 0190 */ addiu  $a3, $zero, -0x1
/* 0194 */ swc1   $f8, 0xC($v0)
/* 0198 */ lwc1   $f10, 0x14($s0)
/* 019C */ swc1   $f10, 0x10($v0)
/* 01A0 */ lw     $t9, GOT_objCreate($gp)
/* 01A4 */ lw     $t0, 0x30($s0)
/* 01A8 */ jalr   $t9
/* 01AC */ sw     $t0, 0x10($sp)
/* 01B0 */ lh     $t1, 0x6($v0)
/* 01B4 */ lw     $gp, 0x30($sp)
/* 01B8 */ sw     $s0, 0xC4($v0)
/* 01BC */ ori    $t2, $t1, 0x4000
/* 01C0 */ sh     $t2, 0x6($v0)
/* 01C4 */ sw     $v0, 0x0($s1)
/* 01C8 */ lw     $t3, 0x14($s1)
.L1CC:
/* 01CC */ srl    $t4, $t3, 31
/* 01D0 */ bnel   $t4, $zero, .L920
/* 01D4 */ lw     $ra, 0x34($sp)
/* 01D8 */ lw     $t9, GOT_bitTableGet($gp)
/* 01DC */ lw     $t5, 0x90($sp)
/* 01E0 */ jalr   $t9
/* 01E4 */ lh     $a0, 0x1E($t5)
/* 01E8 */ beqz   $v0, .L278
/* 01EC */ lw     $gp, 0x30($sp)
/* 01F0 */ lbu    $t7, 0x14($s1)
/* 01F4 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 01F8 */ lw     $a0, 0x8($s1)
/* 01FC */ ori    $t8, $t7, 0x80
/* 0200 */ sb     $t8, 0x14($s1)
/* 0204 */ lw     $t9, 0x0($t9)
/* 0208 */ lw     $t0, 0x0($t9)
/* 020C */ lw     $t9, 0x24($t0)  # gDLL_amsfx[8]
/* 0210 */ jalr   $t9
/* 0214 */ nop
/* 0218 */ bnez   $v0, .L240
/* 021C */ lw     $gp, 0x30($sp)
/* 0220 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0224 */ lw     $a0, 0x8($s1)
/* 0228 */ lw     $t1, 0x0($t1)
/* 022C */ lw     $t2, 0x0($t1)
/* 0230 */ lw     $t9, 0x1C($t2)  # gDLL_amsfx[6]
/* 0234 */ jalr   $t9
/* 0238 */ nop
/* 023C */ lw     $gp, 0x30($sp)
.L240:
/* 0240 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0244 */ addiu  $a0, $zero, 0xB
/* 0248 */ or     $a1, $s0, $zero
/* 024C */ jalr   $t9
/* 0250 */ addiu  $a2, $sp, 0x58
/* 0254 */ beqz   $v0, .L91C
/* 0258 */ lw     $gp, 0x30($sp)
/* 025C */ lh     $t3, 0x46($v0)
/* 0260 */ addiu  $at, $zero, 0x419
/* 0264 */ bnel   $t3, $at, .L920
/* 0268 */ lw     $ra, 0x34($sp)
/* 026C */ sw     $zero, 0xC4($v0)
/* 0270 */ b      .L91C
/* 0274 */ sw     $zero, 0x4($s1)
.L278:
/* 0278 */ lw     $t9, GOT_objGetGroup($gp)
/* 027C */ addiu  $a0, $zero, 0x19
/* 0280 */ addiu  $a1, $sp, 0x7C
/* 0284 */ jalr   $t9
/* 0288 */ nop
/* 028C */ lw     $t4, 0x7C($sp)
/* 0290 */ lw     $gp, 0x30($sp)
/* 0294 */ slti   $at, $t4, 0x2
/* 0298 */ bnel   $at, $zero, .L920
/* 029C */ lw     $ra, 0x34($sp)
/* 02A0 */ lw     $a0, 0x0($v0)
/* 02A4 */ lwc1   $f0, 0x10($s0)
/* 02A8 */ lui    $at, 0x4120
/* 02AC */ lwc1   $f12, 0x10($a0)
/* 02B0 */ mtc1   $at, $f16
/* 02B4 */ c.le.s $f0, $f12
/* 02B8 */ nop
/* 02BC */ bc1fl  .L2D0
/* 02C0 */ sub.s  $f2, $f12, $f0
/* 02C4 */ b      .L2D4
/* 02C8 */ sub.s  $f2, $f12, $f0
/* 02CC */ sub.s  $f2, $f12, $f0
.L2D0:
/* 02D0 */ neg.s  $f2, $f2
.L2D4:
/* 02D4 */ c.lt.s $f16, $f2
/* 02D8 */ nop
/* 02DC */ bc1fl  .L2F8
/* 02E0 */ lw     $v1, 0x4($v0)
/* 02E4 */ lw     $t5, 0x4($v0)
/* 02E8 */ or     $v1, $a0, $zero
/* 02EC */ b      .L2FC
/* 02F0 */ sw     $t5, 0x68($sp)
/* 02F4 */ lw     $v1, 0x4($v0)
.L2F8:
/* 02F8 */ sw     $a0, 0x68($sp)
.L2FC:
/* 02FC */ lwc1   $f18, 0xC($v1)
/* 0300 */ lwc1   $f4, 0xC($s0)
/* 0304 */ lw     $t9, GOT_sqrtf($gp)
/* 0308 */ sub.s  $f6, $f18, $f4
/* 030C */ swc1   $f6, 0x84($sp)
/* 0310 */ lwc1   $f10, 0x10($s0)
/* 0314 */ lwc1   $f8, 0x10($v1)
/* 0318 */ sub.s  $f16, $f8, $f10
/* 031C */ lwc1   $f8, 0x84($sp)
/* 0320 */ swc1   $f16, 0x88($sp)
/* 0324 */ lwc1   $f4, 0x14($s0)
/* 0328 */ lwc1   $f18, 0x14($v1)
/* 032C */ mul.s  $f10, $f8, $f8
/* 0330 */ lwc1   $f16, 0x88($sp)
/* 0334 */ sub.s  $f6, $f18, $f4
/* 0338 */ sw     $v1, 0x6C($sp)
/* 033C */ mul.s  $f18, $f16, $f16
/* 0340 */ swc1   $f6, 0x8C($sp)
/* 0344 */ lwc1   $f6, 0x8C($sp)
/* 0348 */ mul.s  $f8, $f6, $f6
/* 034C */ add.s  $f4, $f10, $f18
/* 0350 */ jalr   $t9
/* 0354 */ add.s  $f12, $f8, $f4
/* 0358 */ mtc1   $zero, $f16
/* 035C */ lw     $gp, 0x30($sp)
/* 0360 */ lw     $v1, 0x6C($sp)
/* 0364 */ c.eq.s $f0, $f16
/* 0368 */ swc1   $f0, 0x5C($sp)
/* 036C */ bc1f   .L3BC
/* 0370 */ nop
/* 0374 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0378 */ lw     $a0, 0x8($s1)
/* 037C */ lw     $t6, 0x0($t6)
/* 0380 */ lw     $t7, 0x0($t6)
/* 0384 */ lw     $t9, 0x24($t7)  # gDLL_amsfx[8]
/* 0388 */ jalr   $t9
/* 038C */ nop
/* 0390 */ bnez   $v0, .L91C
/* 0394 */ lw     $gp, 0x30($sp)
/* 0398 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 039C */ lw     $a0, 0x8($s1)
/* 03A0 */ lw     $t8, 0x0($t8)
/* 03A4 */ lw     $t0, 0x0($t8)
/* 03A8 */ lw     $t9, 0x1C($t0)  # gDLL_amsfx[6]
/* 03AC */ jalr   $t9
/* 03B0 */ nop
/* 03B4 */ b      .L91C
/* 03B8 */ lw     $gp, 0x30($sp)
.L3BC:
/* 03BC */ lw     $at, GOT_ro($gp)
/* 03C0 */ lwc1   $f10, 0x24($s0)
/* 03C4 */ lwc1   $f18, %lo(ro_64)($at)
/* 03C8 */ mul.s  $f6, $f10, $f18
/* 03CC */ swc1   $f6, 0x24($s0)
/* 03D0 */ lw     $t9, GOT_arctan2f($gp)
/* 03D4 */ sw     $v1, 0x6C($sp)
/* 03D8 */ lwc1   $f14, 0x88($sp)
/* 03DC */ jalr   $t9
/* 03E0 */ lwc1   $f12, 0x84($sp)
/* 03E4 */ lw     $gp, 0x30($sp)
/* 03E8 */ sll    $a0, $v0, 16
/* 03EC */ sra    $t1, $a0, 16
/* 03F0 */ lw     $t9, GOT_sinCosF_A($gp)
/* 03F4 */ sh     $v0, 0x82($sp)
/* 03F8 */ or     $a0, $t1, $zero
/* 03FC */ jalr   $t9
/* 0400 */ nop
/* 0404 */ lwc1   $f8, 0x10($s1)
/* 0408 */ lw     $gp, 0x30($sp)
/* 040C */ lwc1   $f18, 0x24($s0)
/* 0410 */ mul.s  $f4, $f0, $f8
/* 0414 */ lw     $at, GOT_ro($gp)
/* 0418 */ lwc1   $f8, 0x2C($s0)
/* 041C */ lwc1   $f16, %lo(ro_68)($at)
/* 0420 */ lw     $at, GOT_ro($gp)
/* 0424 */ mul.s  $f10, $f4, $f16
/* 0428 */ add.s  $f6, $f18, $f10
/* 042C */ swc1   $f6, 0x24($s0)
/* 0430 */ lwc1   $f4, %lo(ro_6C)($at)
/* 0434 */ mul.s  $f16, $f8, $f4
/* 0438 */ swc1   $f16, 0x2C($s0)
/* 043C */ lw     $t9, GOT_arctan2f($gp)
/* 0440 */ lwc1   $f14, 0x88($sp)
/* 0444 */ lwc1   $f12, 0x8C($sp)
/* 0448 */ jalr   $t9
/* 044C */ nop
/* 0450 */ lw     $gp, 0x30($sp)
/* 0454 */ sll    $a0, $v0, 16
/* 0458 */ sra    $t2, $a0, 16
/* 045C */ lw     $t9, GOT_sinCosF_A($gp)
/* 0460 */ sh     $v0, 0x80($sp)
/* 0464 */ or     $a0, $t2, $zero
/* 0468 */ jalr   $t9
/* 046C */ nop
/* 0470 */ lwc1   $f18, 0x10($s1)
/* 0474 */ lw     $gp, 0x30($sp)
/* 0478 */ lwc1   $f4, 0x2C($s0)
/* 047C */ mul.s  $f10, $f0, $f18
/* 0480 */ lw     $at, GOT_ro($gp)
/* 0484 */ lw     $v1, 0x6C($sp)
/* 0488 */ lwc1   $f2, 0x5C($sp)
/* 048C */ lwc1   $f6, %lo(ro_70)($at)
/* 0490 */ lw     $v0, GOT_D_8008C958($gp)
/* 0494 */ mul.s  $f8, $f10, $f6
/* 0498 */ add.s  $f16, $f4, $f8
/* 049C */ lwc1   $f4, 0x14($s0)
/* 04A0 */ swc1   $f16, 0x2C($s0)
/* 04A4 */ lwc1   $f18, 0x2C($s0)
/* 04A8 */ lwc1   $f10, 0x0($v0)
/* 04AC */ lwc1   $f16, 0x24($s0)
/* 04B0 */ mul.s  $f6, $f18, $f10
/* 04B4 */ add.s  $f8, $f4, $f6
/* 04B8 */ lwc1   $f4, 0xC($s0)
/* 04BC */ swc1   $f8, 0x14($s0)
/* 04C0 */ lwc1   $f18, 0x0($v0)
/* 04C4 */ mul.s  $f10, $f16, $f18
/* 04C8 */ add.s  $f6, $f4, $f10
/* 04CC */ swc1   $f6, 0xC($s0)
/* 04D0 */ lwc1   $f8, 0xC($s0)
/* 04D4 */ lwc1   $f16, 0xC($v1)
/* 04D8 */ lw     $v0, 0x68($sp)
/* 04DC */ sub.s  $f18, $f8, $f16
/* 04E0 */ swc1   $f18, 0x84($sp)
/* 04E4 */ lwc1   $f4, 0x10($s0)
/* 04E8 */ lwc1   $f10, 0x10($v1)
/* 04EC */ sub.s  $f6, $f4, $f10
/* 04F0 */ lwc1   $f4, 0x84($sp)
/* 04F4 */ swc1   $f6, 0x88($sp)
/* 04F8 */ lwc1   $f8, 0x14($s0)
/* 04FC */ lwc1   $f16, 0x14($v1)
/* 0500 */ sub.s  $f18, $f8, $f16
/* 0504 */ lwc1   $f16, 0x88($sp)
/* 0508 */ swc1   $f18, 0x8C($sp)
/* 050C */ lwc1   $f10, 0xC($s1)
/* 0510 */ div.s  $f6, $f10, $f2
/* 0514 */ mul.s  $f8, $f4, $f6
/* 0518 */ lwc1   $f6, 0x8C($sp)
/* 051C */ swc1   $f8, 0x84($sp)
/* 0520 */ lwc1   $f18, 0xC($s1)
/* 0524 */ div.s  $f10, $f18, $f2
/* 0528 */ mul.s  $f4, $f16, $f10
/* 052C */ swc1   $f4, 0x88($sp)
/* 0530 */ lwc1   $f18, 0xC($s1)
/* 0534 */ div.s  $f16, $f18, $f2
/* 0538 */ mul.s  $f10, $f6, $f16
/* 053C */ swc1   $f10, 0x8C($sp)
/* 0540 */ lwc1   $f4, 0xC($v1)
/* 0544 */ add.s  $f18, $f8, $f4
/* 0548 */ swc1   $f18, 0xC($s0)
/* 054C */ lwc1   $f6, 0x88($sp)
/* 0550 */ lwc1   $f16, 0x10($v1)
/* 0554 */ add.s  $f10, $f6, $f16
/* 0558 */ lwc1   $f6, 0xC($s0)
/* 055C */ swc1   $f10, 0x10($s0)
/* 0560 */ lwc1   $f8, 0x8C($sp)
/* 0564 */ lwc1   $f4, 0x14($v1)
/* 0568 */ add.s  $f18, $f8, $f4
/* 056C */ swc1   $f18, 0x14($s0)
/* 0570 */ swc1   $f6, 0xC($v0)
/* 0574 */ lwc1   $f16, 0x10($s0)
/* 0578 */ swc1   $f16, 0x10($v0)
/* 057C */ lwc1   $f10, 0x14($s0)
/* 0580 */ swc1   $f10, 0x14($v0)
/* 0584 */ lh     $t3, 0x82($sp)
/* 0588 */ bgez   $t3, .L598
/* 058C */ sra    $t4, $t3, 1
/* 0590 */ addiu  $at, $t3, 0x1
/* 0594 */ sra    $t4, $at, 1
.L598:
/* 0598 */ negu   $t5, $t4
/* 059C */ sh     $t5, 0x4($s0)
/* 05A0 */ lh     $t6, 0x80($sp)
/* 05A4 */ lh     $a0, 0x4($s0)
/* 05A8 */ bgez   $t6, .L5B8
/* 05AC */ sra    $t7, $t6, 1
/* 05B0 */ addiu  $at, $t6, 0x1
/* 05B4 */ sra    $t7, $at, 1
.L5B8:
/* 05B8 */ slti   $at, $a0, -0xAAA
/* 05BC */ beqz   $at, .L5D0
/* 05C0 */ sh     $t7, 0x2($s0)
/* 05C4 */ addiu  $t8, $zero, -0xAAA
/* 05C8 */ b      .L5E8
/* 05CC */ sh     $t8, 0x4($s0)
.L5D0:
/* 05D0 */ slti   $at, $a0, 0xAAB
/* 05D4 */ bnez   $at, .L5E4
/* 05D8 */ or     $v0, $a0, $zero
/* 05DC */ b      .L5E4
/* 05E0 */ addiu  $v0, $zero, 0xAAA
.L5E4:
/* 05E4 */ sh     $v0, 0x4($s0)
.L5E8:
/* 05E8 */ lh     $v1, 0x2($s0)
/* 05EC */ slti   $at, $v1, -0xAAA
/* 05F0 */ beqz   $at, .L600
/* 05F4 */ addiu  $t0, $zero, -0xAAA
/* 05F8 */ b      .L618
/* 05FC */ sh     $t0, 0x2($s0)
.L600:
/* 0600 */ slti   $at, $v1, 0xAAB
/* 0604 */ bnez   $at, .L614
/* 0608 */ or     $v0, $v1, $zero
/* 060C */ b      .L614
/* 0610 */ addiu  $v0, $zero, 0xAAA
.L614:
/* 0614 */ sh     $v0, 0x2($s0)
.L618:
/* 0618 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 061C */ lw     $a0, 0x8($s1)
/* 0620 */ lw     $t9, 0x0($t9)
/* 0624 */ lw     $t1, 0x0($t9)
/* 0628 */ lw     $t9, 0x24($t1)  # gDLL_amsfx[8]
/* 062C */ jalr   $t9
/* 0630 */ nop
/* 0634 */ bnez   $v0, .L674
/* 0638 */ lw     $gp, 0x30($sp)
/* 063C */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0640 */ sw     $zero, 0x10($sp)
/* 0644 */ sw     $zero, 0x14($sp)
/* 0648 */ lw     $t2, 0x0($t2)
/* 064C */ sw     $zero, 0x18($sp)
/* 0650 */ or     $a0, $s0, $zero
/* 0654 */ lw     $t3, 0x0($t2)
/* 0658 */ addiu  $a1, $zero, 0x86B
/* 065C */ addiu  $a2, $zero, 0x7F
/* 0660 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0664 */ addiu  $a3, $s1, 0x8
/* 0668 */ jalr   $t9
/* 066C */ nop
/* 0670 */ lw     $gp, 0x30($sp)
.L674:
/* 0674 */ mtc1   $zero, $f2
/* 0678 */ lwc1   $f0, 0x24($s0)
/* 067C */ lui    $at, 0x41F0
/* 0680 */ c.le.s $f2, $f0
/* 0684 */ nop
/* 0688 */ bc1fl  .L69C
/* 068C */ neg.s  $f12, $f0
/* 0690 */ b      .L69C
/* 0694 */ mov.s  $f12, $f0
/* 0698 */ neg.s  $f12, $f0
.L69C:
/* 069C */ lwc1   $f0, 0x2C($s0)
/* 06A0 */ c.le.s $f2, $f0
/* 06A4 */ nop
/* 06A8 */ bc1fl  .L6BC
/* 06AC */ neg.s  $f2, $f0
/* 06B0 */ b      .L6BC
/* 06B4 */ mov.s  $f2, $f0
/* 06B8 */ neg.s  $f2, $f0
.L6BC:
/* 06BC */ add.s  $f8, $f2, $f12
/* 06C0 */ mtc1   $at, $f4
/* 06C4 */ nop
/* 06C8 */ mul.s  $f18, $f8, $f4
/* 06CC */ trunc.w.s $f6, $f18
/* 06D0 */ mfc1   $a2, $f6
/* 06D4 */ nop
/* 06D8 */ sll    $v1, $a2, 2
/* 06DC */ slti   $at, $v1, 0x14
/* 06E0 */ beql   $at, $zero, .L6F4
/* 06E4 */ slti   $at, $v1, 0x80
/* 06E8 */ b      .L708
/* 06EC */ addiu  $v1, $zero, 0x14
/* 06F0 */ slti   $at, $v1, 0x80
.L6F4:
/* 06F4 */ bnez   $at, .L704
/* 06F8 */ or     $v0, $v1, $zero
/* 06FC */ b      .L704
/* 0700 */ addiu  $v0, $zero, 0x7F
.L704:
/* 0704 */ or     $v1, $v0, $zero
.L708:
/* 0708 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 070C */ lw     $a0, 0x8($s1)
/* 0710 */ sw     $a2, 0x44($sp)
/* 0714 */ lw     $t5, 0x0($t5)
/* 0718 */ andi   $a1, $v1, 0xFF
/* 071C */ lw     $t6, 0x0($t5)
/* 0720 */ lw     $t9, 0x14($t6)  # gDLL_amsfx[4]
/* 0724 */ jalr   $t9
/* 0728 */ nop
/* 072C */ lw     $a2, 0x44($sp)
/* 0730 */ addiu  $t7, $zero, 0x32
/* 0734 */ lw     $gp, 0x30($sp)
/* 0738 */ subu   $a1, $t7, $a2
/* 073C */ bgtz   $a1, .L74C
/* 0740 */ slti   $at, $a1, 0x33
/* 0744 */ b      .L760
/* 0748 */ addiu  $a1, $zero, 0x1
.L74C:
/* 074C */ bnez   $at, .L75C
/* 0750 */ or     $v0, $a1, $zero
/* 0754 */ b      .L75C
/* 0758 */ addiu  $v0, $zero, 0x32
.L75C:
/* 075C */ or     $a1, $v0, $zero
.L760:
/* 0760 */ lw     $t9, GOT_mathRnd($gp)
/* 0764 */ or     $a0, $zero, $zero
/* 0768 */ jalr   $t9
/* 076C */ nop
/* 0770 */ bnez   $v0, .L7D8
/* 0774 */ lw     $gp, 0x30($sp)
/* 0778 */ lw     $t9, GOT_mathRnd($gp)
/* 077C */ or     $a0, $zero, $zero
/* 0780 */ addiu  $a1, $zero, 0x1
/* 0784 */ jalr   $t9
/* 0788 */ nop
/* 078C */ beqz   $v0, .L79C
/* 0790 */ lw     $gp, 0x30($sp)
/* 0794 */ b      .L7A0
/* 0798 */ addiu  $v0, $zero, 0x86C
.L79C:
/* 079C */ addiu  $v0, $zero, 0x86D
.L7A0:
/* 07A0 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 07A4 */ sw     $zero, 0x10($sp)
/* 07A8 */ sw     $zero, 0x14($sp)
/* 07AC */ lw     $t8, 0x0($t8)
/* 07B0 */ sw     $zero, 0x18($sp)
/* 07B4 */ or     $a0, $s0, $zero
/* 07B8 */ lw     $t0, 0x0($t8)
/* 07BC */ andi   $a1, $v0, 0xFFFF
/* 07C0 */ addiu  $a2, $zero, 0x7F
/* 07C4 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 07C8 */ or     $a3, $zero, $zero
/* 07CC */ jalr   $t9
/* 07D0 */ nop
/* 07D4 */ lw     $gp, 0x30($sp)
.L7D8:
/* 07D8 */ lw     $v0, 0x0($s1)
/* 07DC */ sw     $zero, 0x4($s1)
/* 07E0 */ beql   $v0, $zero, .L920
/* 07E4 */ lw     $ra, 0x34($sp)
/* 07E8 */ lwc1   $f16, 0xC($s0)
/* 07EC */ addiu  $v1, $zero, 0x78
/* 07F0 */ addiu  $a3, $zero, 0x64
/* 07F4 */ swc1   $f16, 0xC($v0)
/* 07F8 */ lw     $t1, 0x0($s1)
/* 07FC */ lwc1   $f10, 0x10($s0)
/* 0800 */ addiu  $a0, $zero, 0xB
/* 0804 */ or     $a1, $s0, $zero
/* 0808 */ swc1   $f10, 0x10($t1)
/* 080C */ lw     $t2, 0x0($s1)
/* 0810 */ lwc1   $f8, 0x14($s0)
/* 0814 */ addiu  $a2, $sp, 0x58
/* 0818 */ swc1   $f8, 0x14($t2)
/* 081C */ lh     $t3, 0x82($sp)
/* 0820 */ lw     $t7, 0x0($s1)
/* 0824 */ multu  $t3, $v1
/* 0828 */ mflo   $t4
/* 082C */ negu   $t5, $t4
/* 0830 */ nop
/* 0834 */ div    $zero, $t5, $a3
/* 0838 */ mflo   $t6
/* 083C */ sh     $t6, 0x4($t7)
/* 0840 */ lh     $t8, 0x80($sp)
/* 0844 */ bnez   $a3, .L850
/* 0848 */ nop
/* 084C */ break  7
.L850:
/* 0850 */ addiu  $at, $zero, -0x1
/* 0854 */ bne    $a3, $at, .L868
/* 0858 */ lui    $at, 0x8000
/* 085C */ bne    $t5, $at, .L868
/* 0860 */ nop
/* 0864 */ break  6
.L868:
/* 0868 */ multu  $t8, $v1
/* 086C */ lw     $t1, 0x0($s1)
/* 0870 */ mflo   $t0
/* 0874 */ nop
/* 0878 */ nop
/* 087C */ div    $zero, $t0, $a3
/* 0880 */ mflo   $t9
/* 0884 */ sh     $t9, 0x2($t1)
/* 0888 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 088C */ bnez   $a3, .L898
/* 0890 */ nop
/* 0894 */ break  7
.L898:
/* 0898 */ addiu  $at, $zero, -0x1
/* 089C */ bne    $a3, $at, .L8B0
/* 08A0 */ lui    $at, 0x8000
/* 08A4 */ bne    $t0, $at, .L8B0
/* 08A8 */ nop
/* 08AC */ break  6
.L8B0:
/* 08B0 */ jalr   $t9
/* 08B4 */ nop
/* 08B8 */ beqz   $v0, .L8FC
/* 08BC */ lw     $gp, 0x30($sp)
/* 08C0 */ lh     $t2, 0x46($v0)
/* 08C4 */ addiu  $at, $zero, 0x419
/* 08C8 */ bnel   $t2, $at, .L900
/* 08CC */ lw     $v0, 0x4($s1)
/* 08D0 */ lw     $t3, 0x0($s1)
/* 08D4 */ sw     $t3, 0xC4($v0)
/* 08D8 */ lw     $t4, 0x0($s1)
/* 08DC */ sw     $v0, 0x4($s1)
/* 08E0 */ lh     $t5, 0x2($t4)
/* 08E4 */ sh     $t5, 0x2($v0)
/* 08E8 */ lw     $t6, 0x0($s1)
/* 08EC */ lh     $t7, 0x4($t6)
/* 08F0 */ sh     $t7, 0x4($v0)
/* 08F4 */ lw     $t8, 0x0($s1)
/* 08F8 */ sw     $s0, 0xC4($t8)
.L8FC:
/* 08FC */ lw     $v0, 0x4($s1)
.L900:
/* 0900 */ beql   $v0, $zero, .L920
/* 0904 */ lw     $ra, 0x34($sp)
/* 0908 */ lhu    $t0, 0xB0($v0)
/* 090C */ andi   $t9, $t0, 0x40
/* 0910 */ beql   $t9, $zero, .L920
/* 0914 */ lw     $ra, 0x34($sp)
/* 0918 */ sw     $zero, 0x4($s1)
.L91C:
/* 091C */ lw     $ra, 0x34($sp)
.L920:
/* 0920 */ lw     $s0, 0x28($sp)
/* 0924 */ lw     $s1, 0x2C($sp)
/* 0928 */ jr     $ra
/* 092C */ addiu  $sp, $sp, 0x98

# export 2
glabel DR_Cage_update
/* 0930 */ lui    $gp, 0x0
/* 0934 */ ori    $gp, $gp, 0x0
/* 0938 */ nop
/* 093C */ addiu  $sp, $sp, -0x50
/* 0940 */ sw     $ra, 0x2C($sp)
/* 0944 */ sw     $gp, 0x28($sp)
/* 0948 */ sw     $s0, 0x24($sp)
/* 094C */ lw     $t7, GOT_data($gp)
/* 0950 */ lw     $v1, 0x4C($a0)
/* 0954 */ addiu  $t6, $sp, 0x34
/* 0958 */ addiu  $t7, $t7, %lo(data_0)
/* 095C */ lw     $at, 0x0($t7)
/* 0960 */ lw     $t0, 0x4($t7)
/* 0964 */ sw     $at, 0x0($t6)
/* 0968 */ lw     $at, 0x8($t7)
/* 096C */ sw     $t0, 0x4($t6)
/* 0970 */ sw     $at, 0x8($t6)
/* 0974 */ lw     $s0, 0xB8($a0)
/* 0978 */ lw     $t1, 0x14($s0)
/* 097C */ srl    $t2, $t1, 31
/* 0980 */ bnel   $t2, $zero, .LAD8
/* 0984 */ lw     $ra, 0x2C($sp)
/* 0988 */ lbu    $t3, 0x14($s0)
/* 098C */ addiu  $a1, $sp, 0x40
/* 0990 */ or     $a2, $zero, $zero
/* 0994 */ andi   $t4, $t3, 0xFFBF
/* 0998 */ sb     $t4, 0x14($s0)
/* 099C */ lw     $t9, GOT_objGetHit($gp)
/* 09A0 */ sw     $a0, 0x50($sp)
/* 09A4 */ sw     $v1, 0x44($sp)
/* 09A8 */ jalr   $t9
/* 09AC */ addiu  $a3, $sp, 0x48
/* 09B0 */ addiu  $at, $zero, 0x1A
/* 09B4 */ lw     $gp, 0x28($sp)
/* 09B8 */ lw     $v1, 0x44($sp)
/* 09BC */ bne    $v0, $at, .LA10
/* 09C0 */ lw     $a0, 0x50($sp)
/* 09C4 */ lw     $t9, GOT_bitTableSet($gp)
/* 09C8 */ lh     $a0, 0x1E($v1)
/* 09CC */ addiu  $a1, $zero, 0x1
/* 09D0 */ jalr   $t9
/* 09D4 */ nop
/* 09D8 */ lw     $gp, 0x28($sp)
/* 09DC */ lw     $t9, GOT_objGetPlayer($gp)
/* 09E0 */ jalr   $t9
/* 09E4 */ nop
/* 09E8 */ beqz   $v0, .LA00
/* 09EC */ lw     $gp, 0x28($sp)
/* 09F0 */ lbu    $t5, 0x14($s0)
/* 09F4 */ andi   $t9, $t5, 0xFFBF
/* 09F8 */ b      .LAD4
/* 09FC */ sb     $t9, 0x14($s0)
.LA00:
/* 0A00 */ lbu    $t6, 0x14($s0)
/* 0A04 */ ori    $t7, $t6, 0x40
/* 0A08 */ b      .LAD4
/* 0A0C */ sb     $t7, 0x14($s0)
.LA10:
/* 0A10 */ addiu  $at, $zero, 0xF
/* 0A14 */ beq    $v0, $at, .LA24
/* 0A18 */ addiu  $at, $zero, 0x19
/* 0A1C */ bnel   $v0, $at, .LAD8
/* 0A20 */ lw     $ra, 0x2C($sp)
.LA24:
/* 0A24 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0A28 */ sw     $zero, 0x10($sp)
/* 0A2C */ sw     $zero, 0x14($sp)
/* 0A30 */ lw     $t0, 0x0($t0)
/* 0A34 */ sw     $zero, 0x18($sp)
/* 0A38 */ sw     $a0, 0x50($sp)
/* 0A3C */ lw     $t1, 0x0($t0)
/* 0A40 */ addiu  $a1, $zero, 0x857
/* 0A44 */ addiu  $a2, $zero, 0x7F
/* 0A48 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0A4C */ or     $a3, $zero, $zero
/* 0A50 */ jalr   $t9
/* 0A54 */ nop
/* 0A58 */ lw     $gp, 0x28($sp)
/* 0A5C */ lw     $t2, 0x40($sp)
/* 0A60 */ lw     $a0, 0x50($sp)
/* 0A64 */ lw     $at, GOT_ro($gp)
/* 0A68 */ lwc1   $f4, 0x24($t2)
/* 0A6C */ lwc1   $f0, %lo(ro_74)($at)
/* 0A70 */ swc1   $f4, 0x34($sp)
/* 0A74 */ lwc1   $f6, 0x28($t2)
/* 0A78 */ mul.s  $f10, $f4, $f0
/* 0A7C */ swc1   $f6, 0x38($sp)
/* 0A80 */ mul.s  $f16, $f6, $f0
/* 0A84 */ lwc1   $f8, 0x2C($t2)
/* 0A88 */ mul.s  $f18, $f8, $f0
/* 0A8C */ swc1   $f8, 0x3C($sp)
/* 0A90 */ swc1   $f10, 0x34($sp)
/* 0A94 */ swc1   $f16, 0x38($sp)
/* 0A98 */ swc1   $f18, 0x3C($sp)
/* 0A9C */ lwc1   $f4, 0x24($a0)
/* 0AA0 */ lwc1   $f8, 0x28($a0)
/* 0AA4 */ add.s  $f6, $f10, $f4
/* 0AA8 */ lwc1   $f4, 0x2C($a0)
/* 0AAC */ swc1   $f6, 0x24($a0)
/* 0AB0 */ lwc1   $f16, 0x38($sp)
/* 0AB4 */ add.s  $f18, $f16, $f8
/* 0AB8 */ swc1   $f18, 0x28($a0)
/* 0ABC */ lwc1   $f10, 0x3C($sp)
/* 0AC0 */ add.s  $f6, $f10, $f4
/* 0AC4 */ swc1   $f6, 0x2C($a0)
/* 0AC8 */ lbu    $t4, 0x14($s0)
/* 0ACC */ ori    $t5, $t4, 0x40
/* 0AD0 */ sb     $t5, 0x14($s0)
.LAD4:
/* 0AD4 */ lw     $ra, 0x2C($sp)
.LAD8:
/* 0AD8 */ lw     $s0, 0x24($sp)
/* 0ADC */ addiu  $sp, $sp, 0x50
/* 0AE0 */ jr     $ra
/* 0AE4 */ nop

# export 3
glabel DR_Cage_print
/* 0AE8 */ lui    $gp, 0x0
/* 0AEC */ ori    $gp, $gp, 0x0
/* 0AF0 */ nop
/* 0AF4 */ addiu  $sp, $sp, -0x30
/* 0AF8 */ sw     $ra, 0x24($sp)
/* 0AFC */ sw     $gp, 0x20($sp)
/* 0B00 */ sw     $s0, 0x1C($sp)
/* 0B04 */ sw     $a1, 0x34($sp)
/* 0B08 */ sw     $a2, 0x38($sp)
/* 0B0C */ sw     $a3, 0x3C($sp)
/* 0B10 */ lb     $t6, 0x47($sp)
/* 0B14 */ lw     $v0, 0xB8($a0)
/* 0B18 */ lw     $a1, 0x34($sp)
/* 0B1C */ beqz   $t6, .LC08
/* 0B20 */ lw     $a2, 0x38($sp)
/* 0B24 */ lw     $t9, GOT_objDrawModel($gp)
/* 0B28 */ lui    $at, 0x3F80
/* 0B2C */ mtc1   $at, $f4
/* 0B30 */ lw     $t7, 0x40($sp)
/* 0B34 */ lw     $a3, 0x3C($sp)
/* 0B38 */ sw     $v0, 0x2C($sp)
/* 0B3C */ sw     $t7, 0x10($sp)
/* 0B40 */ jalr   $t9
/* 0B44 */ swc1   $f4, 0x14($sp)
/* 0B48 */ lw     $v0, 0x2C($sp)
/* 0B4C */ lw     $gp, 0x20($sp)
/* 0B50 */ lw     $a1, 0x34($sp)
/* 0B54 */ lw     $a0, 0x0($v0)
/* 0B58 */ lw     $a2, 0x38($sp)
/* 0B5C */ lw     $a3, 0x3C($sp)
/* 0B60 */ beqz   $a0, .LC08
/* 0B64 */ lw     $t8, 0x40($sp)
/* 0B68 */ lw     $t9, GOT_objDrawModel($gp)
/* 0B6C */ lui    $at, 0x3F80
/* 0B70 */ mtc1   $at, $f6
/* 0B74 */ sw     $t8, 0x10($sp)
/* 0B78 */ sw     $v0, 0x2C($sp)
/* 0B7C */ jalr   $t9
/* 0B80 */ swc1   $f6, 0x14($sp)
/* 0B84 */ lw     $v0, 0x2C($sp)
/* 0B88 */ lw     $gp, 0x20($sp)
/* 0B8C */ lw     $s0, 0x4($v0)
/* 0B90 */ beql   $s0, $zero, .LC0C
/* 0B94 */ lw     $ra, 0x24($sp)
/* 0B98 */ lw     $t9, 0x0($v0)
/* 0B9C */ addiu  $t3, $s0, 0x14
/* 0BA0 */ or     $a1, $zero, $zero
/* 0BA4 */ lh     $t0, 0x2($t9)
/* 0BA8 */ addiu  $a2, $s0, 0xC
/* 0BAC */ addiu  $a3, $s0, 0x10
/* 0BB0 */ sh     $t0, 0x2($s0)
/* 0BB4 */ lw     $t1, 0x0($v0)
/* 0BB8 */ lh     $t2, 0x4($t1)
/* 0BBC */ sh     $t2, 0x4($s0)
/* 0BC0 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 0BC4 */ lw     $a0, 0x0($v0)
/* 0BC8 */ sw     $zero, 0x14($sp)
/* 0BCC */ jalr   $t9
/* 0BD0 */ sw     $t3, 0x10($sp)
/* 0BD4 */ lw     $gp, 0x20($sp)
/* 0BD8 */ lui    $at, 0x3F80
/* 0BDC */ mtc1   $at, $f8
/* 0BE0 */ lw     $t9, GOT_objDrawModel($gp)
/* 0BE4 */ lw     $t4, 0x40($sp)
/* 0BE8 */ or     $a0, $s0, $zero
/* 0BEC */ lw     $a1, 0x34($sp)
/* 0BF0 */ lw     $a2, 0x38($sp)
/* 0BF4 */ lw     $a3, 0x3C($sp)
/* 0BF8 */ swc1   $f8, 0x14($sp)
/* 0BFC */ jalr   $t9
/* 0C00 */ sw     $t4, 0x10($sp)
/* 0C04 */ lw     $gp, 0x20($sp)
.LC08:
/* 0C08 */ lw     $ra, 0x24($sp)
.LC0C:
/* 0C0C */ lw     $s0, 0x1C($sp)
/* 0C10 */ addiu  $sp, $sp, 0x30
/* 0C14 */ jr     $ra
/* 0C18 */ nop

# export 4
glabel DR_Cage_free
/* 0C1C */ lui    $gp, 0x0
/* 0C20 */ ori    $gp, $gp, 0x0
/* 0C24 */ nop
/* 0C28 */ addiu  $sp, $sp, -0x20
/* 0C2C */ sw     $ra, 0x1C($sp)
/* 0C30 */ sw     $gp, 0x18($sp)
/* 0C34 */ lw     $v0, 0xB8($a0)
/* 0C38 */ lw     $v1, 0x0($v0)
/* 0C3C */ beql   $v1, $zero, .LC7C
/* 0C40 */ lw     $ra, 0x1C($sp)
/* 0C44 */ bnel   $a1, $zero, .LC7C
/* 0C48 */ lw     $ra, 0x1C($sp)
/* 0C4C */ lw     $a0, 0x4($v0)
/* 0C50 */ beql   $a0, $zero, .LC64
/* 0C54 */ sw     $zero, 0xC4($v1)
/* 0C58 */ sw     $zero, 0xC4($a0)
/* 0C5C */ lw     $v1, 0x0($v0)
/* 0C60 */ sw     $zero, 0xC4($v1)
.LC64:
/* 0C64 */ lw     $t9, GOT_objDelete($gp)
/* 0C68 */ lw     $a0, 0x0($v0)
/* 0C6C */ jalr   $t9
/* 0C70 */ nop
/* 0C74 */ lw     $gp, 0x18($sp)
/* 0C78 */ lw     $ra, 0x1C($sp)
.LC7C:
/* 0C7C */ addiu  $sp, $sp, 0x20
/* 0C80 */ jr     $ra
/* 0C84 */ nop

# export 5
glabel DR_Cage_getModelFlags
/* 0C88 */ sw     $a0, 0x0($sp)
/* 0C8C */ or     $v0, $zero, $zero
/* 0C90 */ jr     $ra
/* 0C94 */ nop

# export 6
glabel DR_Cage_getStateSize
/* 0C98 */ sw     $a0, 0x0($sp)
/* 0C9C */ sw     $a1, 0x4($sp)
/* 0CA0 */ addiu  $v0, $zero, 0x18
/* 0CA4 */ jr     $ra
/* 0CA8 */ nop

# sequence callback: moves the hanging part and the second object with the cage
glabel DR_Cage_seqCallback
/* 0CAC */ lui    $gp, 0x0
/* 0CB0 */ ori    $gp, $gp, 0x0
/* 0CB4 */ nop
/* 0CB8 */ addiu  $sp, $sp, -0x38
/* 0CBC */ sw     $a2, 0x40($sp)
/* 0CC0 */ or     $a2, $a0, $zero
/* 0CC4 */ sw     $ra, 0x1C($sp)
/* 0CC8 */ sw     $gp, 0x18($sp)
/* 0CCC */ sw     $a0, 0x38($sp)
/* 0CD0 */ sw     $a1, 0x3C($sp)
/* 0CD4 */ lw     $v1, 0xB8($a2)
/* 0CD8 */ lw     $v0, 0x0($v1)
/* 0CDC */ beqz   $v0, .LD50
/* 0CE0 */ nop
/* 0CE4 */ lwc1   $f4, 0xC($a2)
/* 0CE8 */ swc1   $f4, 0xC($v0)
/* 0CEC */ lw     $t6, 0x0($v1)
/* 0CF0 */ lwc1   $f6, 0x10($a2)
/* 0CF4 */ swc1   $f6, 0x10($t6)
/* 0CF8 */ lw     $t7, 0x0($v1)
/* 0CFC */ lwc1   $f8, 0x14($a2)
/* 0D00 */ swc1   $f8, 0x14($t7)
/* 0D04 */ lw     $v0, 0x0($v1)
/* 0D08 */ lh     $t9, 0x4($a2)
/* 0D0C */ lh     $t8, 0x4($v0)
/* 0D10 */ addu   $t0, $t8, $t9
/* 0D14 */ sra    $t1, $t0, 1
/* 0D18 */ sh     $t1, 0x4($v0)
/* 0D1C */ lw     $v0, 0x0($v1)
/* 0D20 */ lh     $t3, 0x2($a2)
/* 0D24 */ lh     $t2, 0x2($v0)
/* 0D28 */ addu   $t4, $t2, $t3
/* 0D2C */ sra    $t5, $t4, 1
/* 0D30 */ sh     $t5, 0x2($v0)
/* 0D34 */ lw     $v0, 0x0($v1)
/* 0D38 */ lh     $t7, 0x0($a2)
/* 0D3C */ lh     $t6, 0x0($v0)
/* 0D40 */ addu   $t8, $t6, $t7
/* 0D44 */ sra    $t9, $t8, 1
/* 0D48 */ sh     $t9, 0x0($v0)
/* 0D4C */ sw     $zero, 0x4($v1)
.LD50:
/* 0D50 */ lw     $t9, GOT_objGetGroup($gp)
/* 0D54 */ addiu  $a0, $zero, 0x19
/* 0D58 */ addiu  $a1, $sp, 0x24
/* 0D5C */ jalr   $t9
/* 0D60 */ sw     $a2, 0x38($sp)
/* 0D64 */ lw     $t0, 0x24($sp)
/* 0D68 */ lw     $gp, 0x18($sp)
/* 0D6C */ lw     $a2, 0x38($sp)
/* 0D70 */ slti   $at, $t0, 0x2
/* 0D74 */ beql   $at, $zero, .LD9C
/* 0D78 */ lw     $a0, 0x0($v0)
/* 0D7C */ lw     $t9, GOT_func_80060B20($gp)
/* 0D80 */ lw     $a0, GOT_ro($gp)
/* 0D84 */ jalr   $t9
/* 0D88 */ addiu  $a0, $a0, %lo(ro_54)
/* 0D8C */ lw     $gp, 0x18($sp)
/* 0D90 */ b      .LDDC
/* 0D94 */ or     $v0, $zero, $zero
/* 0D98 */ lw     $a0, 0x0($v0)
.LD9C:
/* 0D9C */ lui    $at, 0x3
/* 0DA0 */ ori    $at, $at, 0x40C4
/* 0DA4 */ lw     $v1, 0x4C($a0)
/* 0DA8 */ lw     $t1, 0x14($v1)
/* 0DAC */ or     $v1, $a0, $zero
/* 0DB0 */ bne    $t1, $at, .LDC0
/* 0DB4 */ nop
/* 0DB8 */ b      .LDC0
/* 0DBC */ lw     $v1, 0x4($v0)
.LDC0:
/* 0DC0 */ lwc1   $f10, 0xC($a2)
/* 0DC4 */ or     $v0, $zero, $zero
/* 0DC8 */ swc1   $f10, 0xC($v1)
/* 0DCC */ lwc1   $f16, 0x10($a2)
/* 0DD0 */ swc1   $f16, 0x10($v1)
/* 0DD4 */ lwc1   $f18, 0x14($a2)
/* 0DD8 */ swc1   $f18, 0x14($v1)
.LDDC:
/* 0DDC */ lw     $ra, 0x1C($sp)
/* 0DE0 */ addiu  $sp, $sp, 0x38
/* 0DE4 */ jr     $ra
/* 0DE8 */ nop

# flag 0x40, set when the cage was hit this frame; the caged CloudRunner then plays sequence 2
# export 7
glabel DR_Cage_wasHit
/* 0DEC */ lw     $v1, 0xB8($a0)
/* 0DF0 */ lw     $v0, 0x14($v1)
/* 0DF4 */ sll    $t6, $v0, 1
/* 0DF8 */ srl    $v0, $t6, 31
/* 0DFC */ jr     $ra
/* 0E00 */ nop
/* 0E04 */ nop
/* 0E08 */ nop
/* 0E0C */ nop

dll_rodata
ro_0:
    .asciz " Loading in Cage "
    .balign 4
    .asciz "\n HIT HIT HIT HIT Hit by Booldy Side Kick \n\n\n"
    .balign 4
    .asciz " HIT BY PROJ "
    .balign 4
ro_54:
    .asciz " Only the One "
    .balign 4
ro_64:
    .word 0x3F7851EC  # 0.97f
ro_68:
    .word 0x3F333333  # 0.7f
ro_6C:
    .word 0x3F7851EC  # 0.97f
ro_70:
    .word 0x3F333333  # 0.7f
ro_74:
    .word 0x3E99999A  # 0.3f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0xC00CCCCD  # -2.2f
    .word 0x40600000  # 3.5f
    .word 0x00000000
