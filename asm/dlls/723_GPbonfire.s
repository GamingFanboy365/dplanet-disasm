# DLL 723 (id 0x8202): GPbonfire (objects: GPbonfire)
# text 0xCA0, rodata 0x20, data 0x30, bss 0x0
.include "dll.inc"

dll_header 11, 1, 1
dll_ctor   GPbonfire_ctor
dll_dtor   GPbonfire_dtor
dll_export GPbonfire_setup  # 0
dll_export GPbonfire_control  # 1
dll_export GPbonfire_update  # 2
dll_export GPbonfire_print  # 3
dll_export GPbonfire_free  # 4
dll_export GPbonfire_getModelFlags  # 5
dll_export GPbonfire_getStateSize  # 6
dll_export GPbonfire_kyteCommand  # 7
dll_export GPbonfire_emptyExport8  # 8
dll_export GPbonfire_kyteQuery  # 9
dll_export GPbonfire_getKyteTargetType  # 10
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import objGetPlayer, 0x14
got_import vec3fDistanceSquaredXZ, 0x18
got_import bitTableSet, 0x1C
got_import gDLL_modgfx, 0x20
got_import dllLoad, 0x24
got_import dllFree, 0x28
got_import bitTableGet, 0x2C
got_import gDLL_animseq, 0x30
got_import objGetSidekick, 0x34
got_import gDLL_hud, 0x38
got_import gDLL_partfx, 0x3C
got_import envLightFxStart, 0x40
got_import objGetGroup, 0x44
got_import vec3fDistance, 0x48
got_import objFreeObject, 0x4C
got_import gDLL_expgfx, 0x50
got_import timerStart, 0x54
got_import timerPlaySound, 0x58
got_import D_8008C950, 0x5C
got_import gDLL_amsfx, 0x60
got_import objDrawModel, 0x64
got_import objFreeObjectType, 0x68
got_import gDLL_walkgroups, 0x6C
dll_gp_relocs
    .word GPbonfire_setup
    .word GPbonfire_control
    .word GPbonfire_print
    .word GPbonfire_free
    .word GPbonfire_kyteCommand
    .word GPbonfire_light
dll_data_relocs
dll_got_end

dll_text

glabel GPbonfire_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel GPbonfire_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel GPbonfire_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a1, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x2C($sp)
/* 003C */ lw     $t6, GOT_text($gp)
/* 0040 */ lw     $v0, 0xB8($a0)
/* 0044 */ addiu  $a1, $zero, 0x30
/* 0048 */ addiu  $t6, $t6, %lo(GPbonfire_seqCallback)
/* 004C */ sw     $t6, 0xBC($a0)
/* 0050 */ lbu    $t7, 0x1F($a2)
/* 0054 */ sll    $t8, $t7, 8
/* 0058 */ sh     $t8, 0x0($a0)
/* 005C */ sb     $zero, 0x0($v0)
/* 0060 */ sb     $zero, 0x1($v0)
/* 0064 */ sw     $zero, 0x18($v0)
/* 0068 */ sw     $zero, 0x1C($v0)
/* 006C */ lw     $t9, GOT_objAddObjectType($gp)
/* 0070 */ sw     $v0, 0x24($sp)
/* 0074 */ jalr   $t9
/* 0078 */ nop
/* 007C */ lw     $v0, 0x24($sp)
/* 0080 */ lw     $gp, 0x18($sp)
/* 0084 */ addiu  $t9, $zero, 0x917
/* 0088 */ addiu  $t0, $zero, 0x918
/* 008C */ addiu  $t1, $zero, 0x1
/* 0090 */ sh     $t9, 0x10($v0)
/* 0094 */ sh     $t0, 0x12($v0)
/* 0098 */ sw     $zero, 0x4($v0)
/* 009C */ sw     $t1, 0x8($v0)
/* 00A0 */ sw     $zero, 0x14($v0)
/* 00A4 */ sb     $zero, 0x22($v0)
/* 00A8 */ lw     $ra, 0x1C($sp)
/* 00AC */ addiu  $sp, $sp, 0x28
/* 00B0 */ jr     $ra
/* 00B4 */ nop

# export 1
glabel GPbonfire_control
/* 00B8 */ lui    $gp, 0x0
/* 00BC */ ori    $gp, $gp, 0x0
/* 00C0 */ nop
/* 00C4 */ addiu  $sp, $sp, -0x70
/* 00C8 */ sw     $s3, 0x2C($sp)
/* 00CC */ or     $s3, $a0, $zero
/* 00D0 */ sw     $ra, 0x34($sp)
/* 00D4 */ sw     $gp, 0x30($sp)
/* 00D8 */ sw     $s2, 0x28($sp)
/* 00DC */ sw     $s1, 0x24($sp)
/* 00E0 */ sw     $s0, 0x20($sp)
/* 00E4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 00E8 */ lw     $t6, 0x4C($s3)
/* 00EC */ lw     $s2, 0xB8($s3)
/* 00F0 */ jalr   $t9
/* 00F4 */ sw     $t6, 0x68($sp)
/* 00F8 */ lw     $gp, 0x30($sp)
/* 00FC */ addiu  $a1, $s3, 0x18
/* 0100 */ sw     $v0, 0x60($sp)
/* 0104 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 0108 */ sw     $a1, 0x40($sp)
/* 010C */ addiu  $a0, $v0, 0x18
/* 0110 */ jalr   $t9
/* 0114 */ nop
/* 0118 */ lw     $t7, 0x68($sp)
/* 011C */ lw     $gp, 0x30($sp)
/* 0120 */ or     $s1, $zero, $zero
/* 0124 */ lbu    $v0, 0x18($t7)
/* 0128 */ multu  $v0, $v0
/* 012C */ mflo   $t8
/* 0130 */ mtc1   $t8, $f4
/* 0134 */ nop
/* 0138 */ cvt.s.w $f6, $f4
/* 013C */ c.le.s $f0, $f6
/* 0140 */ nop
/* 0144 */ bc1fl  .L154
/* 0148 */ lbu    $t0, 0x1($s2)
/* 014C */ addiu  $s1, $zero, 0x1
/* 0150 */ lbu    $t0, 0x1($s2)
.L154:
/* 0154 */ andi   $t9, $s1, 0xFF
/* 0158 */ or     $s1, $t9, $zero
/* 015C */ andi   $t2, $t0, 0xFFFD
/* 0160 */ andi   $t3, $t2, 0x1
/* 0164 */ beqz   $t3, .L1A0
/* 0168 */ sb     $t2, 0x1($s2)
/* 016C */ lw     $t9, GOT_bitTableSet($gp)
/* 0170 */ lh     $a0, 0x10($s2)
/* 0174 */ addiu  $a1, $zero, 0x1
/* 0178 */ jalr   $t9
/* 017C */ nop
/* 0180 */ lbu    $t5, 0x1($s2)
/* 0184 */ lw     $gp, 0x30($sp)
/* 0188 */ addiu  $t4, $zero, 0x2
/* 018C */ andi   $t6, $t5, 0xFFFE
/* 0190 */ sb     $t4, 0x0($s2)
/* 0194 */ sb     $t6, 0x1($s2)
/* 0198 */ addiu  $t7, $zero, 0x1
/* 019C */ sb     $t7, 0xAD($s3)
.L1A0:
/* 01A0 */ lbu    $t8, 0x23($s2)
/* 01A4 */ beql   $t8, $zero, .L26C
/* 01A8 */ lbu    $t3, 0x0($s2)
/* 01AC */ lb     $t9, 0x22($s2)
/* 01B0 */ lw     $t1, GOT_data($gp)
/* 01B4 */ lw     $t3, GOT_gDLL_modgfx($gp)
/* 01B8 */ sll    $t0, $t9, 2
/* 01BC */ addiu  $t1, $t1, %lo(data_0)
/* 01C0 */ addu   $t2, $t0, $t1
/* 01C4 */ lwc1   $f8, 0x0($t2)
/* 01C8 */ or     $a0, $s3, $zero
/* 01CC */ swc1   $f8, 0x8($s3)
/* 01D0 */ lw     $t3, 0x0($t3)
/* 01D4 */ lw     $t4, 0x0($t3)
/* 01D8 */ lw     $t9, 0x2C($t4)  # gDLL_modgfx[10]
/* 01DC */ jalr   $t9
/* 01E0 */ nop
/* 01E4 */ lw     $gp, 0x30($sp)
/* 01E8 */ addiu  $a0, $zero, 0x104B
/* 01EC */ addiu  $a1, $zero, 0x1
/* 01F0 */ lw     $t9, GOT_dllLoad($gp)
/* 01F4 */ jalr   $t9
/* 01F8 */ nop
/* 01FC */ lw     $gp, 0x30($sp)
/* 0200 */ lb     $t5, 0x22($s2)
/* 0204 */ addiu  $t1, $zero, -0x1
/* 0208 */ lw     $t7, GOT_data($gp)
/* 020C */ sll    $t6, $t5, 2
/* 0210 */ lui    $a3, 0x1
/* 0214 */ addiu  $t7, $t7, %lo(data_14)
/* 0218 */ addu   $t8, $t6, $t7
/* 021C */ lwc1   $f10, 0x0($t8)
/* 0220 */ sw     $zero, 0x14($sp)
/* 0224 */ sw     $t1, 0x10($sp)
/* 0228 */ lw     $t2, 0x0($v0)
/* 022C */ trunc.w.s $f16, $f10
/* 0230 */ or     $s0, $v0, $zero
/* 0234 */ lw     $t9, 0x4($t2)
/* 0238 */ ori    $a3, $a3, 0x4
/* 023C */ mfc1   $a1, $f16
/* 0240 */ or     $a0, $s3, $zero
/* 0244 */ jalr   $t9
/* 0248 */ or     $a2, $zero, $zero
/* 024C */ lw     $gp, 0x30($sp)
/* 0250 */ or     $a0, $s0, $zero
/* 0254 */ lw     $t9, GOT_dllFree($gp)
/* 0258 */ jalr   $t9
/* 025C */ nop
/* 0260 */ lw     $gp, 0x30($sp)
/* 0264 */ sb     $zero, 0x23($s2)
/* 0268 */ lbu    $t3, 0x0($s2)
.L26C:
/* 026C */ sltiu  $at, $t3, 0x5
/* 0270 */ beql   $at, $zero, .L7D4
/* 0274 */ lbu    $t8, 0x1($s2)
/* 0278 */ lw     $at, GOT_ro($gp)
/* 027C */ sll    $t3, $t3, 2
/* 0280 */ addu   $at, $at, $t3
/* 0284 */ lw     $t3, %lo(jtbl_0)($at)
/* 0288 */ addu   $t3, $t3, $gp
/* 028C */ jr     $t3
/* 0290 */ nop
.L294:
/* 0294 */ sb     $zero, 0xAD($s3)
/* 0298 */ addiu  $t4, $zero, 0x1
/* 029C */ sb     $t4, 0x0($s2)
/* 02A0 */ lw     $t9, GOT_bitTableGet($gp)
/* 02A4 */ lh     $a0, 0x10($s2)
/* 02A8 */ jalr   $t9
/* 02AC */ nop
/* 02B0 */ beqz   $v0, .L2C8
/* 02B4 */ lw     $gp, 0x30($sp)
/* 02B8 */ addiu  $t5, $zero, 0x1
/* 02BC */ sb     $t5, 0xAD($s3)
/* 02C0 */ addiu  $t6, $zero, 0x2
/* 02C4 */ sb     $t6, 0x0($s2)
.L2C8:
/* 02C8 */ lw     $t9, GOT_bitTableGet($gp)
/* 02CC */ lh     $a0, 0x12($s2)
/* 02D0 */ jalr   $t9
/* 02D4 */ nop
/* 02D8 */ beqz   $v0, .L7D0
/* 02DC */ lw     $gp, 0x30($sp)
/* 02E0 */ lw     $t9, GOT_text($gp)
/* 02E4 */ addiu  $t7, $zero, 0x7D0
/* 02E8 */ sh     $t7, 0x20($s2)
/* 02EC */ addiu  $t9, $t9, %lo(GPbonfire_light)
/* 02F0 */ jalr   $t9
/* 02F4 */ or     $a0, $s3, $zero
/* 02F8 */ b      .L7D0
/* 02FC */ lw     $gp, 0x30($sp)
.L300:
/* 0300 */ beqz   $s1, .L7D0
/* 0304 */ lw     $a0, 0x60($sp)
/* 0308 */ lw     $t8, 0x68($a0)
/* 030C */ lw     $t0, 0x0($t8)
/* 0310 */ lw     $t9, 0xC4($t0)
/* 0314 */ jalr   $t9
/* 0318 */ nop
/* 031C */ addiu  $at, $zero, 0x4BB
/* 0320 */ bne    $v0, $at, .L7D0
/* 0324 */ lw     $gp, 0x30($sp)
/* 0328 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 032C */ lw     $a0, 0x4($s2)
/* 0330 */ or     $a1, $s3, $zero
/* 0334 */ lw     $t1, 0x0($t1)
/* 0338 */ addiu  $a2, $zero, -0x1
/* 033C */ lw     $t2, 0x0($t1)
/* 0340 */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 0344 */ jalr   $t9
/* 0348 */ nop
/* 034C */ b      .L7D0
/* 0350 */ lw     $gp, 0x30($sp)
.L354:
/* 0354 */ lw     $t9, GOT_objGetSidekick($gp)
/* 0358 */ jalr   $t9
/* 035C */ nop
/* 0360 */ lw     $gp, 0x30($sp)
/* 0364 */ beqz   $v0, .L7D0
/* 0368 */ or     $a0, $v0, $zero
/* 036C */ beql   $s1, $zero, .L7D4
/* 0370 */ lbu    $t8, 0x1($s2)
/* 0374 */ lw     $t3, 0x68($v0)
/* 0378 */ addiu  $a1, $zero, 0x4
/* 037C */ lw     $t4, 0x0($t3)
/* 0380 */ lw     $t9, 0x3C($t4)
/* 0384 */ jalr   $t9
/* 0388 */ nop
/* 038C */ lw     $gp, 0x30($sp)
/* 0390 */ addiu  $a0, $zero, 0x4
/* 0394 */ lw     $t5, GOT_gDLL_hud($gp)
/* 0398 */ lw     $t5, 0x0($t5)
/* 039C */ lw     $t6, 0x0($t5)
/* 03A0 */ lw     $t9, 0x20($t6)  # gDLL_hud[7]
/* 03A4 */ jalr   $t9
/* 03A8 */ nop
/* 03AC */ beqz   $v0, .L7D0
/* 03B0 */ lw     $gp, 0x30($sp)
/* 03B4 */ lw     $t9, GOT_bitTableSet($gp)
/* 03B8 */ lw     $t7, 0x68($sp)
/* 03BC */ addiu  $a0, $zero, 0x46E
/* 03C0 */ jalr   $t9
/* 03C4 */ lhu    $a1, 0x1A($t7)
/* 03C8 */ b      .L7D0
/* 03CC */ lw     $gp, 0x30($sp)
.L3D0:
/* 03D0 */ lw     $t9, GOT_objGetSidekick($gp)
/* 03D4 */ jalr   $t9
/* 03D8 */ nop
/* 03DC */ lw     $gp, 0x30($sp)
/* 03E0 */ addiu  $a0, $v0, 0x18
/* 03E4 */ lw     $a1, 0x40($sp)
/* 03E8 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 03EC */ jalr   $t9
/* 03F0 */ nop
/* 03F4 */ lw     $gp, 0x30($sp)
/* 03F8 */ lw     $at, GOT_ro($gp)
/* 03FC */ lwc1   $f18, %lo(ro_14)($at)
/* 0400 */ c.le.s $f0, $f18
/* 0404 */ nop
/* 0408 */ bc1fl  .L7D4
/* 040C */ lbu    $t8, 0x1($s2)
/* 0410 */ lw     $s0, GOT_gDLL_partfx($gp)
/* 0414 */ addiu  $t8, $zero, -0x1
/* 0418 */ sw     $t8, 0x10($sp)
/* 041C */ lw     $t0, 0x0($s0)
/* 0420 */ sw     $zero, 0x14($sp)
/* 0424 */ or     $a0, $s3, $zero
/* 0428 */ lw     $t1, 0x0($t0)
/* 042C */ addiu  $a1, $zero, 0x425
/* 0430 */ or     $a2, $zero, $zero
/* 0434 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 0438 */ addiu  $a3, $zero, 0x2
/* 043C */ jalr   $t9
/* 0440 */ nop
/* 0444 */ lw     $t3, 0x0($s0)
/* 0448 */ addiu  $t2, $zero, -0x1
/* 044C */ sw     $t2, 0x10($sp)
/* 0450 */ sw     $zero, 0x14($sp)
/* 0454 */ lw     $t4, 0x0($t3)
/* 0458 */ lw     $gp, 0x30($sp)
/* 045C */ or     $a0, $s3, $zero
/* 0460 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 0464 */ addiu  $a1, $zero, 0x426
/* 0468 */ or     $a2, $zero, $zero
/* 046C */ jalr   $t9
/* 0470 */ addiu  $a3, $zero, 0x2
/* 0474 */ b      .L7D0
/* 0478 */ lw     $gp, 0x30($sp)
.L47C:
/* 047C */ beqz   $s1, .L490
/* 0480 */ lbu    $v0, 0x1($s2)
/* 0484 */ ori    $t5, $v0, 0x2
/* 0488 */ sb     $t5, 0x1($s2)
/* 048C */ andi   $v0, $t5, 0xFF
.L490:
/* 0490 */ andi   $v1, $v0, 0x2
/* 0494 */ beqz   $v1, .L4D0
/* 0498 */ nop
/* 049C */ lbu    $t6, 0x2($s2)
/* 04A0 */ or     $a0, $s3, $zero
/* 04A4 */ or     $a1, $s3, $zero
/* 04A8 */ andi   $t7, $t6, 0x2
/* 04AC */ bnez   $t7, .L4D0
/* 04B0 */ addiu  $a2, $zero, 0x59
/* 04B4 */ lw     $t9, GOT_envLightFxStart($gp)
/* 04B8 */ or     $a3, $zero, $zero
/* 04BC */ sw     $zero, 0x10($sp)
/* 04C0 */ jalr   $t9
/* 04C4 */ sw     $zero, 0x14($sp)
/* 04C8 */ b      .L508
/* 04CC */ lw     $gp, 0x30($sp)
.L4D0:
/* 04D0 */ bnez   $v1, .L508
/* 04D4 */ nop
/* 04D8 */ lbu    $t8, 0x2($s2)
/* 04DC */ or     $a0, $s3, $zero
/* 04E0 */ or     $a1, $s3, $zero
/* 04E4 */ andi   $t0, $t8, 0x2
/* 04E8 */ beqz   $t0, .L508
/* 04EC */ addiu  $a2, $zero, 0x5A
/* 04F0 */ lw     $t9, GOT_envLightFxStart($gp)
/* 04F4 */ or     $a3, $zero, $zero
/* 04F8 */ sw     $zero, 0x10($sp)
/* 04FC */ jalr   $t9
/* 0500 */ sw     $zero, 0x14($sp)
/* 0504 */ lw     $gp, 0x30($sp)
.L508:
/* 0508 */ lw     $s0, GOT_gDLL_partfx($gp)
/* 050C */ addiu  $t1, $zero, -0x1
/* 0510 */ sw     $t1, 0x10($sp)
/* 0514 */ lw     $t2, 0x0($s0)
/* 0518 */ sw     $zero, 0x14($sp)
/* 051C */ or     $a0, $s3, $zero
/* 0520 */ lw     $t3, 0x0($t2)
/* 0524 */ addiu  $a1, $zero, 0x425
/* 0528 */ or     $a2, $zero, $zero
/* 052C */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 0530 */ addiu  $a3, $zero, 0x2
/* 0534 */ jalr   $t9
/* 0538 */ nop
/* 053C */ lw     $gp, 0x30($sp)
/* 0540 */ addiu  $a0, $zero, 0x4
/* 0544 */ addiu  $a1, $sp, 0x54
/* 0548 */ lw     $t9, GOT_objGetGroup($gp)
/* 054C */ jalr   $t9
/* 0550 */ nop
/* 0554 */ lw     $t4, 0x54($sp)
/* 0558 */ lw     $gp, 0x30($sp)
/* 055C */ or     $s1, $zero, $zero
/* 0560 */ blez   $t4, .L6D0
/* 0564 */ or     $s0, $v0, $zero
/* 0568 */ lw     $a2, 0x0($s0)
.L56C:
/* 056C */ addiu  $at, $zero, 0x4BA
/* 0570 */ lh     $t5, 0x46($a2)
/* 0574 */ bnel   $t5, $at, .L6BC
/* 0578 */ lw     $t7, 0x54($sp)
/* 057C */ lw     $t9, GOT_vec3fDistance($gp)
/* 0580 */ lw     $a0, 0x40($sp)
/* 0584 */ addiu  $a1, $a2, 0x18
/* 0588 */ jalr   $t9
/* 058C */ nop
/* 0590 */ lui    $at, 0x4220
/* 0594 */ mtc1   $at, $f4
/* 0598 */ lw     $gp, 0x30($sp)
/* 059C */ lui    $at, 0x42C8
/* 05A0 */ c.lt.s $f0, $f4
/* 05A4 */ nop
/* 05A8 */ bc1fl  .L680
/* 05AC */ mtc1   $at, $f6
/* 05B0 */ lw     $t9, GOT_objFreeObject($gp)
/* 05B4 */ lw     $a0, 0x0($s0)
/* 05B8 */ jalr   $t9
/* 05BC */ nop
/* 05C0 */ lb     $v0, 0x22($s2)
/* 05C4 */ lw     $gp, 0x30($sp)
/* 05C8 */ slti   $at, $v0, 0x4
/* 05CC */ beql   $at, $zero, .L6BC
/* 05D0 */ lw     $t7, 0x54($sp)
/* 05D4 */ lw     $t7, GOT_gDLL_modgfx($gp)
/* 05D8 */ addiu  $t6, $v0, 0x1
/* 05DC */ sb     $t6, 0x22($s2)
/* 05E0 */ lw     $t7, 0x0($t7)
/* 05E4 */ or     $a0, $s3, $zero
/* 05E8 */ lw     $t8, 0x0($t7)
/* 05EC */ lw     $t9, 0x18($t8)  # gDLL_modgfx[5]
/* 05F0 */ jalr   $t9
/* 05F4 */ nop
/* 05F8 */ lw     $gp, 0x30($sp)
/* 05FC */ or     $a0, $s3, $zero
/* 0600 */ lw     $t0, GOT_gDLL_expgfx($gp)
/* 0604 */ lw     $t0, 0x0($t0)
/* 0608 */ lw     $t1, 0x0($t0)
/* 060C */ lw     $t9, 0x18($t1)  # gDLL_expgfx[5]
/* 0610 */ jalr   $t9
/* 0614 */ nop
/* 0618 */ lb     $t3, 0x22($s2)
/* 061C */ lw     $gp, 0x30($sp)
/* 0620 */ addiu  $t2, $zero, 0x1
/* 0624 */ addiu  $at, $zero, 0x4
/* 0628 */ bne    $t3, $at, .L670
/* 062C */ sb     $t2, 0x23($s2)
/* 0630 */ lw     $t9, GOT_bitTableSet($gp)
/* 0634 */ addiu  $a0, $zero, 0x7D5
/* 0638 */ addiu  $a1, $zero, 0x1
/* 063C */ jalr   $t9
/* 0640 */ nop
/* 0644 */ lw     $gp, 0x30($sp)
/* 0648 */ addiu  $a0, $zero, 0x15
/* 064C */ addiu  $a1, $zero, 0x3C
/* 0650 */ lw     $t9, GOT_timerStart($gp)
/* 0654 */ jalr   $t9
/* 0658 */ nop
/* 065C */ lw     $gp, 0x30($sp)
/* 0660 */ lw     $t9, GOT_timerPlaySound($gp)
/* 0664 */ jalr   $t9
/* 0668 */ nop
/* 066C */ lw     $gp, 0x30($sp)
.L670:
/* 0670 */ addiu  $t4, $zero, 0x7D0
/* 0674 */ b      .L6B8
/* 0678 */ sh     $t4, 0x20($s2)
/* 067C */ mtc1   $at, $f6
.L680:
/* 0680 */ nop
/* 0684 */ c.lt.s $f0, $f6
/* 0688 */ nop
/* 068C */ bc1fl  .L6BC
/* 0690 */ lw     $t7, 0x54($sp)
/* 0694 */ lw     $a2, 0x0($s0)
/* 0698 */ or     $a1, $s3, $zero
/* 069C */ lw     $t5, 0x68($a2)
/* 06A0 */ or     $a0, $a2, $zero
/* 06A4 */ lw     $t6, 0x0($t5)
/* 06A8 */ lw     $t9, 0x34($t6)
/* 06AC */ jalr   $t9
/* 06B0 */ nop
/* 06B4 */ lw     $gp, 0x30($sp)
.L6B8:
/* 06B8 */ lw     $t7, 0x54($sp)
.L6BC:
/* 06BC */ addiu  $s1, $s1, 0x1
/* 06C0 */ addiu  $s0, $s0, 0x4
/* 06C4 */ slt    $at, $s1, $t7
/* 06C8 */ bnel   $at, $zero, .L56C
/* 06CC */ lw     $a2, 0x0($s0)
.L6D0:
/* 06D0 */ lw     $t0, GOT_D_8008C950($gp)
/* 06D4 */ lh     $t8, 0x20($s2)
/* 06D8 */ lbu    $t0, 0x0($t0)
/* 06DC */ subu   $t1, $t8, $t0
/* 06E0 */ sh     $t1, 0x20($s2)
/* 06E4 */ lh     $t2, 0x20($s2)
/* 06E8 */ bgezl  $t2, .L7D4
/* 06EC */ lbu    $t8, 0x1($s2)
/* 06F0 */ lb     $t3, 0x22($s2)
/* 06F4 */ lw     $t5, GOT_gDLL_modgfx($gp)
/* 06F8 */ or     $a0, $s3, $zero
/* 06FC */ addiu  $t4, $t3, -0x1
/* 0700 */ sb     $t4, 0x22($s2)
/* 0704 */ lw     $t5, 0x0($t5)
/* 0708 */ lw     $t6, 0x0($t5)
/* 070C */ lw     $t9, 0x18($t6)  # gDLL_modgfx[5]
/* 0710 */ jalr   $t9
/* 0714 */ nop
/* 0718 */ lw     $gp, 0x30($sp)
/* 071C */ or     $a0, $s3, $zero
/* 0720 */ lw     $t7, GOT_gDLL_expgfx($gp)
/* 0724 */ lw     $t7, 0x0($t7)
/* 0728 */ lw     $t8, 0x0($t7)
/* 072C */ lw     $t9, 0x18($t8)  # gDLL_expgfx[5]
/* 0730 */ jalr   $t9
/* 0734 */ nop
/* 0738 */ lb     $t0, 0x22($s2)
/* 073C */ lw     $gp, 0x30($sp)
/* 0740 */ addiu  $t1, $zero, 0x1
/* 0744 */ bltz   $t0, .L75C
/* 0748 */ or     $v0, $zero, $zero
/* 074C */ addiu  $t2, $zero, 0x7D0
/* 0750 */ sb     $t1, 0x23($s2)
/* 0754 */ b      .L7D0
/* 0758 */ sh     $t2, 0x20($s2)
.L75C:
/* 075C */ lw     $s0, GOT_gDLL_amsfx($gp)
.L760:
/* 0760 */ sll    $t3, $v0, 2
/* 0764 */ addu   $v1, $s2, $t3
/* 0768 */ lw     $a0, 0x18($v1)
/* 076C */ beql   $a0, $zero, .L7A4
/* 0770 */ addiu  $v0, $v0, 0x1
/* 0774 */ lw     $t4, 0x0($s0)
/* 0778 */ sb     $v0, 0x4F($sp)
/* 077C */ sw     $v1, 0x40($sp)
/* 0780 */ lw     $t5, 0x0($t4)
/* 0784 */ lw     $t9, 0x1C($t5)  # gDLL_amsfx[6]
/* 0788 */ jalr   $t9
/* 078C */ nop
/* 0790 */ lw     $v1, 0x40($sp)
/* 0794 */ lw     $gp, 0x30($sp)
/* 0798 */ lbu    $v0, 0x4F($sp)
/* 079C */ sw     $zero, 0x18($v1)
/* 07A0 */ addiu  $v0, $v0, 0x1
.L7A4:
/* 07A4 */ andi   $t6, $v0, 0xFF
/* 07A8 */ slti   $at, $t6, 0x2
/* 07AC */ bnez   $at, .L760
/* 07B0 */ or     $v0, $t6, $zero
/* 07B4 */ lw     $at, GOT_data($gp)
/* 07B8 */ sb     $zero, 0x22($s2)
/* 07BC */ sb     $zero, 0xAD($s3)
/* 07C0 */ addiu  $t7, $zero, 0x1
/* 07C4 */ sb     $t7, 0x0($s2)
/* 07C8 */ lwc1   $f8, %lo(data_0)($at)
/* 07CC */ swc1   $f8, 0x8($s3)
.L7D0:
/* 07D0 */ lbu    $t8, 0x1($s2)
.L7D4:
/* 07D4 */ sb     $t8, 0x2($s2)
/* 07D8 */ lw     $ra, 0x34($sp)
/* 07DC */ lw     $s0, 0x20($sp)
/* 07E0 */ lw     $s1, 0x24($sp)
/* 07E4 */ lw     $s2, 0x28($sp)
/* 07E8 */ lw     $s3, 0x2C($sp)
/* 07EC */ jr     $ra
/* 07F0 */ addiu  $sp, $sp, 0x70

# export 2
glabel GPbonfire_update
/* 07F4 */ sw     $a0, 0x0($sp)
/* 07F8 */ jr     $ra
/* 07FC */ nop

# export 3
glabel GPbonfire_print
/* 0800 */ lui    $gp, 0x0
/* 0804 */ ori    $gp, $gp, 0x0
/* 0808 */ nop
/* 080C */ addiu  $sp, $sp, -0x28
/* 0810 */ sw     $ra, 0x24($sp)
/* 0814 */ sw     $gp, 0x20($sp)
/* 0818 */ lb     $t6, 0x3F($sp)
/* 081C */ beql   $t6, $zero, .L858
/* 0820 */ lw     $ra, 0x24($sp)
/* 0824 */ lb     $t7, 0xAD($a0)
/* 0828 */ addiu  $at, $zero, 0x1
/* 082C */ lw     $t8, 0x38($sp)
/* 0830 */ bnel   $t7, $at, .L858
/* 0834 */ lw     $ra, 0x24($sp)
/* 0838 */ lw     $t9, GOT_objDrawModel($gp)
/* 083C */ lui    $at, 0x3F80
/* 0840 */ mtc1   $at, $f18
/* 0844 */ sw     $t8, 0x10($sp)
/* 0848 */ jalr   $t9
/* 084C */ swc1   $f18, 0x14($sp)
/* 0850 */ lw     $gp, 0x20($sp)
/* 0854 */ lw     $ra, 0x24($sp)
.L858:
/* 0858 */ addiu  $sp, $sp, 0x28
/* 085C */ jr     $ra
/* 0860 */ nop

# export 4
glabel GPbonfire_free
/* 0864 */ lui    $gp, 0x0
/* 0868 */ ori    $gp, $gp, 0x0
/* 086C */ nop
/* 0870 */ addiu  $sp, $sp, -0x20
/* 0874 */ sw     $ra, 0x1C($sp)
/* 0878 */ sw     $gp, 0x18($sp)
/* 087C */ sw     $a0, 0x20($sp)
/* 0880 */ sw     $a1, 0x24($sp)
/* 0884 */ lw     $t6, GOT_gDLL_modgfx($gp)
/* 0888 */ lw     $a0, 0x20($sp)
/* 088C */ lw     $t6, 0x0($t6)
/* 0890 */ lw     $t7, 0x0($t6)
/* 0894 */ lw     $t9, 0x18($t7)  # gDLL_modgfx[5]
/* 0898 */ jalr   $t9
/* 089C */ nop
/* 08A0 */ lw     $gp, 0x18($sp)
/* 08A4 */ lw     $a0, 0x20($sp)
/* 08A8 */ lw     $t8, GOT_gDLL_expgfx($gp)
/* 08AC */ lw     $t8, 0x0($t8)
/* 08B0 */ lw     $t0, 0x0($t8)
/* 08B4 */ lw     $t9, 0x18($t0)  # gDLL_expgfx[5]
/* 08B8 */ jalr   $t9
/* 08BC */ nop
/* 08C0 */ lw     $gp, 0x18($sp)
/* 08C4 */ lw     $a0, 0x20($sp)
/* 08C8 */ addiu  $a1, $zero, 0x30
/* 08CC */ lw     $t9, GOT_objFreeObjectType($gp)
/* 08D0 */ jalr   $t9
/* 08D4 */ nop
/* 08D8 */ lw     $gp, 0x18($sp)
/* 08DC */ lw     $ra, 0x1C($sp)
/* 08E0 */ addiu  $sp, $sp, 0x20
/* 08E4 */ jr     $ra
/* 08E8 */ nop

# export 5
glabel GPbonfire_getModelFlags
/* 08EC */ sw     $a0, 0x0($sp)
/* 08F0 */ addiu  $v0, $zero, 0x1
/* 08F4 */ jr     $ra
/* 08F8 */ nop

# export 6
glabel GPbonfire_getStateSize
/* 08FC */ sw     $a0, 0x0($sp)
/* 0900 */ sw     $a1, 0x4($sp)
/* 0904 */ addiu  $v0, $zero, 0x28
/* 0908 */ jr     $ra
/* 090C */ nop

# 0: Kyte starts to flame, 1: lit if there is wood
# export 7
glabel GPbonfire_kyteCommand
/* 0910 */ lui    $gp, 0x0
/* 0914 */ ori    $gp, $gp, 0x0
/* 0918 */ nop
/* 091C */ addiu  $sp, $sp, -0x28
/* 0920 */ sw     $ra, 0x1C($sp)
/* 0924 */ sw     $gp, 0x18($sp)
/* 0928 */ or     $a3, $a0, $zero
/* 092C */ lw     $v1, 0xB8($a3)
/* 0930 */ bnez   $a1, .L978
/* 0934 */ or     $a2, $zero, $zero
/* 0938 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 093C */ lw     $a0, 0x8($v1)
/* 0940 */ sw     $v1, 0x24($sp)
/* 0944 */ lw     $t6, 0x0($t6)
/* 0948 */ or     $a1, $a3, $zero
/* 094C */ addiu  $a2, $zero, -0x1
/* 0950 */ lw     $t7, 0x0($t6)
/* 0954 */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 0958 */ jalr   $t9
/* 095C */ nop
/* 0960 */ lw     $v1, 0x24($sp)
/* 0964 */ lw     $gp, 0x18($sp)
/* 0968 */ addiu  $t8, $zero, 0x3
/* 096C */ addiu  $a2, $zero, 0x1
/* 0970 */ b      .L9F4
/* 0974 */ sb     $t8, 0x0($v1)
.L978:
/* 0978 */ addiu  $at, $zero, 0x1
/* 097C */ bnel   $a1, $at, .L9F8
/* 0980 */ or     $v0, $a2, $zero
/* 0984 */ lbu    $t0, 0x0($v1)
/* 0988 */ addiu  $at, $zero, 0x3
/* 098C */ bne    $t0, $at, .L998
/* 0990 */ nop
/* 0994 */ addiu  $a2, $zero, 0x1
.L998:
/* 0998 */ lw     $t9, GOT_bitTableGet($gp)
/* 099C */ lh     $a0, 0x10($v1)
/* 09A0 */ sw     $a3, 0x28($sp)
/* 09A4 */ sw     $a2, 0x20($sp)
/* 09A8 */ jalr   $t9
/* 09AC */ sw     $v1, 0x24($sp)
/* 09B0 */ lw     $gp, 0x18($sp)
/* 09B4 */ lw     $v1, 0x24($sp)
/* 09B8 */ lw     $a2, 0x20($sp)
/* 09BC */ beqz   $v0, .L9EC
/* 09C0 */ lw     $a3, 0x28($sp)
/* 09C4 */ lw     $t9, GOT_text($gp)
/* 09C8 */ addiu  $t1, $zero, 0x7D0
/* 09CC */ sh     $t1, 0x20($v1)
/* 09D0 */ addiu  $t9, $t9, %lo(GPbonfire_light)
/* 09D4 */ sw     $a2, 0x20($sp)
/* 09D8 */ jalr   $t9
/* 09DC */ or     $a0, $a3, $zero
/* 09E0 */ lw     $gp, 0x18($sp)
/* 09E4 */ b      .L9F4
/* 09E8 */ lw     $a2, 0x20($sp)
.L9EC:
/* 09EC */ addiu  $t2, $zero, 0x1
/* 09F0 */ sb     $t2, 0x0($v1)
.L9F4:
/* 09F4 */ or     $v0, $a2, $zero
.L9F8:
/* 09F8 */ lw     $ra, 0x1C($sp)
/* 09FC */ addiu  $sp, $sp, 0x28
/* 0A00 */ jr     $ra
/* 0A04 */ nop

# returns 0
# export 8
glabel GPbonfire_emptyExport8
/* 0A08 */ sw     $a0, 0x0($sp)
/* 0A0C */ sw     $a1, 0x4($sp)
/* 0A10 */ sw     $a2, 0x8($sp)
/* 0A14 */ or     $v0, $zero, $zero
/* 0A18 */ jr     $ra
/* 0A1C */ nop

# always 0
# export 9
glabel GPbonfire_kyteQuery
/* 0A20 */ sw     $a0, 0x0($sp)
/* 0A24 */ sw     $a1, 0x4($sp)
/* 0A28 */ sw     $a2, 0x8($sp)
/* 0A2C */ or     $v0, $zero, $zero
/* 0A30 */ jr     $ra
/* 0A34 */ nop

# 2: target for flaming
# export 10
glabel GPbonfire_getKyteTargetType
/* 0A38 */ addiu  $v0, $zero, 0x2
/* 0A3C */ jr     $ra
/* 0A40 */ nop

# fire sounds and effect 0x104B, sets its lit bit, state 4
glabel GPbonfire_light
/* 0A44 */ lui    $gp, 0x0
/* 0A48 */ ori    $gp, $gp, 0x0
/* 0A4C */ nop
/* 0A50 */ addiu  $sp, $sp, -0x48
/* 0A54 */ sw     $s0, 0x28($sp)
/* 0A58 */ or     $s0, $a0, $zero
/* 0A5C */ sw     $ra, 0x34($sp)
/* 0A60 */ sw     $gp, 0x30($sp)
/* 0A64 */ sw     $s1, 0x2C($sp)
/* 0A68 */ lw     $t6, 0x4C($s0)
/* 0A6C */ lw     $s1, 0xB8($s0)
/* 0A70 */ lw     $t9, GOT_bitTableGet($gp)
/* 0A74 */ sw     $t6, 0x40($sp)
/* 0A78 */ lh     $a0, 0x10($s1)
/* 0A7C */ jalr   $t9
/* 0A80 */ nop
/* 0A84 */ beqz   $v0, .LC10
/* 0A88 */ lw     $gp, 0x30($sp)
/* 0A8C */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0A90 */ sw     $zero, 0x10($sp)
/* 0A94 */ sw     $zero, 0x14($sp)
/* 0A98 */ lw     $t7, 0x0($t7)
/* 0A9C */ sw     $zero, 0x18($sp)
/* 0AA0 */ or     $a0, $s0, $zero
/* 0AA4 */ lw     $t8, 0x0($t7)
/* 0AA8 */ addiu  $a1, $zero, 0x50A
/* 0AAC */ addiu  $a2, $zero, 0x7F
/* 0AB0 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0AB4 */ or     $a3, $zero, $zero
/* 0AB8 */ jalr   $t9
/* 0ABC */ nop
/* 0AC0 */ lw     $gp, 0x30($sp)
/* 0AC4 */ sw     $v0, 0x18($s1)
/* 0AC8 */ sw     $zero, 0x18($sp)
/* 0ACC */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0AD0 */ sw     $zero, 0x14($sp)
/* 0AD4 */ sw     $zero, 0x10($sp)
/* 0AD8 */ lw     $t0, 0x0($t0)
/* 0ADC */ or     $a0, $s0, $zero
/* 0AE0 */ addiu  $a1, $zero, 0x50B
/* 0AE4 */ lw     $t1, 0x0($t0)
/* 0AE8 */ addiu  $a2, $zero, 0x7F
/* 0AEC */ or     $a3, $zero, $zero
/* 0AF0 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0AF4 */ jalr   $t9
/* 0AF8 */ nop
/* 0AFC */ lw     $gp, 0x30($sp)
/* 0B00 */ sw     $v0, 0x1C($s1)
/* 0B04 */ or     $a0, $s0, $zero
/* 0B08 */ lw     $t2, GOT_gDLL_modgfx($gp)
/* 0B0C */ lw     $t2, 0x0($t2)
/* 0B10 */ lw     $t3, 0x0($t2)
/* 0B14 */ lw     $t9, 0x2C($t3)  # gDLL_modgfx[10]
/* 0B18 */ jalr   $t9
/* 0B1C */ nop
/* 0B20 */ lw     $gp, 0x30($sp)
/* 0B24 */ addiu  $a0, $zero, 0x104B
/* 0B28 */ addiu  $a1, $zero, 0x1
/* 0B2C */ lw     $t9, GOT_dllLoad($gp)
/* 0B30 */ jalr   $t9
/* 0B34 */ nop
/* 0B38 */ sw     $v0, 0x3C($sp)
/* 0B3C */ lb     $a1, 0x22($s1)
/* 0B40 */ addiu  $t4, $zero, -0x1
/* 0B44 */ sw     $t4, 0x10($sp)
/* 0B48 */ sw     $zero, 0x14($sp)
/* 0B4C */ lw     $t5, 0x0($v0)
/* 0B50 */ lui    $a3, 0x1
/* 0B54 */ lw     $gp, 0x30($sp)
/* 0B58 */ lw     $t9, 0x4($t5)
/* 0B5C */ ori    $a3, $a3, 0x4
/* 0B60 */ or     $a0, $s0, $zero
/* 0B64 */ jalr   $t9
/* 0B68 */ or     $a2, $zero, $zero
/* 0B6C */ lw     $gp, 0x30($sp)
/* 0B70 */ lw     $a0, 0x3C($sp)
/* 0B74 */ lw     $t9, GOT_dllFree($gp)
/* 0B78 */ jalr   $t9
/* 0B7C */ nop
/* 0B80 */ lw     $t7, 0x54($s0)
/* 0B84 */ lw     $gp, 0x30($sp)
/* 0B88 */ addiu  $t6, $zero, 0x100
/* 0B8C */ sh     $t6, 0x58($t7)
/* 0B90 */ lbu    $t8, 0xAF($s0)
/* 0B94 */ addiu  $a1, $zero, 0x1
/* 0B98 */ ori    $t0, $t8, 0x8
/* 0B9C */ sb     $t0, 0xAF($s0)
/* 0BA0 */ lw     $t9, GOT_bitTableSet($gp)
/* 0BA4 */ lh     $a0, 0x12($s1)
/* 0BA8 */ jalr   $t9
/* 0BAC */ nop
/* 0BB0 */ lw     $gp, 0x30($sp)
/* 0BB4 */ addiu  $t1, $zero, 0x4
/* 0BB8 */ sb     $t1, 0x0($s1)
/* 0BBC */ lw     $t3, GOT_gDLL_walkgroups($gp)
/* 0BC0 */ lw     $t2, 0x40($sp)
/* 0BC4 */ or     $a0, $s0, $zero
/* 0BC8 */ lw     $t3, 0x0($t3)
/* 0BCC */ lhu    $a1, 0x1A($t2)
/* 0BD0 */ lw     $t4, 0x0($t3)
/* 0BD4 */ lw     $t9, 0x38($t4)  # gDLL_walkgroups[13]
/* 0BD8 */ jalr   $t9
/* 0BDC */ nop
/* 0BE0 */ lw     $gp, 0x30($sp)
/* 0BE4 */ sw     $v0, 0xC($s1)
/* 0BE8 */ lh     $t5, 0x32($v0)
/* 0BEC */ addiu  $at, $zero, -0x1
/* 0BF0 */ beql   $t5, $at, .LC14
/* 0BF4 */ lw     $ra, 0x34($sp)
/* 0BF8 */ lw     $t9, GOT_bitTableSet($gp)
/* 0BFC */ lh     $a0, 0x32($v0)
/* 0C00 */ addiu  $a1, $zero, 0x1
/* 0C04 */ jalr   $t9
/* 0C08 */ nop
/* 0C0C */ lw     $gp, 0x30($sp)
.LC10:
/* 0C10 */ lw     $ra, 0x34($sp)
.LC14:
/* 0C14 */ lw     $s0, 0x28($sp)
/* 0C18 */ lw     $s1, 0x2C($sp)
/* 0C1C */ jr     $ra
/* 0C20 */ addiu  $sp, $sp, 0x48

# sequence callback; command 1 shows its second model
glabel GPbonfire_seqCallback
/* 0C24 */ sw     $a1, 0x4($sp)
/* 0C28 */ sw     $a3, 0xC($sp)
/* 0C2C */ lw     $v1, 0xB8($a0)
/* 0C30 */ lbu    $t6, 0x24($v1)
/* 0C34 */ bnel   $t6, $zero, .LC80
/* 0C38 */ lbu    $t8, 0x1($v1)
/* 0C3C */ lbu    $a1, 0x98($a2)
/* 0C40 */ or     $v0, $zero, $zero
/* 0C44 */ or     $a3, $a2, $zero
/* 0C48 */ blez   $a1, .LC7C
/* 0C4C */ addiu  $t1, $zero, 0x1
/* 0C50 */ addiu  $t0, $zero, 0x1
.LC54:
/* 0C54 */ lbu    $t7, 0x8E($a3)
/* 0C58 */ addiu  $v0, $v0, 0x1
/* 0C5C */ bnel   $t0, $t7, .LC74
/* 0C60 */ slt    $at, $v0, $a1
/* 0C64 */ sb     $t1, 0x24($v1)
/* 0C68 */ sb     $t0, 0xAD($a0)
/* 0C6C */ lbu    $a1, 0x98($a2)
/* 0C70 */ slt    $at, $v0, $a1
.LC74:
/* 0C74 */ bnez   $at, .LC54
/* 0C78 */ addiu  $a3, $a3, 0x1
.LC7C:
/* 0C7C */ lbu    $t8, 0x1($v1)
.LC80:
/* 0C80 */ or     $v0, $zero, $zero
/* 0C84 */ ori    $t9, $t8, 0x1
/* 0C88 */ sb     $t9, 0x1($v1)
/* 0C8C */ jr     $ra
/* 0C90 */ nop
/* 0C94 */ nop
/* 0C98 */ nop
/* 0C9C */ nop

dll_rodata
jtbl_0:
    .gpword .L294
    .gpword .L300
    .gpword .L354
    .gpword .L3D0
    .gpword .L47C
ro_14:
    .word 0x451C4000  # 2500f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x3E0F5C29  # 0.14f
    .word 0x3E48B439  # 0.196f
    .word 0x3E8C7E28  # 0.2744f
    .word 0x3EC4B09E  # 0.38416f
data_14:
    .word 0x40C00000  # 6f
    .word 0x41400000  # 12f
    .word 0x41900000  # 18f
    .word 0x41C00000  # 24f
    .word 0x41F00000  # 30f
    .word 0x00000000
    .word 0x00000000
