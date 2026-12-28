# DLL 771 (id 0x8232): SPDrape (objects: SPDrape)
# text 0x850, rodata 0x50, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   SPDrape_ctor
dll_dtor   SPDrape_dtor
dll_export SPDrape_setup  # 0
dll_export SPDrape_control  # 1
dll_export SPDrape_update  # 2
dll_export SPDrape_print  # 3
dll_export SPDrape_free  # 4
dll_export SPDrape_getModelFlags  # 5
dll_export SPDrape_getStateSize  # 6
dll_header_end

dll_got
got_import sinCosF_A, 0x10
got_import sinCosF_B, 0x14
got_import mathRnd, 0x18
got_import objGetPlayer, 0x1C
got_import D_8008C950, 0x20
got_import gDLL_amsfx, 0x24
got_import vec3fDistanceSquaredXZ, 0x28
got_import objSetAnim, 0x2C
got_import D_8008C958, 0x30
got_import objAdvanceAnim, 0x34
got_import camGetActive, 0x38
got_import bitTableGet, 0x3C
got_import bitTableSet, 0x40
dll_gp_relocs
    .word SPDrape_setup
    .word SPDrape_control
    .word SPDrape_free
    .word SPDrape_toggleSideBit
    .word SPDrape_chooseSide
dll_data_relocs
dll_got_end

dll_text

glabel SPDrape_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SPDrape_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SPDrape_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $a2, 0x28($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $s0, 0x14($sp)
/* 003C */ sw     $a0, 0x20($sp)
/* 0040 */ lhu    $t6, 0xB0($a2)
/* 0044 */ lw     $at, GOT_ro($gp)
/* 0048 */ lw     $s0, 0xB8($a2)
/* 004C */ ori    $t8, $t6, 0x2000
/* 0050 */ sh     $t8, 0xB0($a2)
/* 0054 */ ori    $t9, $t8, 0x4000
/* 0058 */ sh     $t9, 0xB0($a2)
/* 005C */ lb     $t0, 0x18($a1)
/* 0060 */ sll    $t1, $t0, 8
/* 0064 */ sh     $t1, 0x0($a2)
/* 0068 */ lwc1   $f4, %lo(ro_0)($at)
/* 006C */ swc1   $f4, 0x0($s0)
/* 0070 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0074 */ lh     $a0, 0x0($a2)
/* 0078 */ sw     $a2, 0x20($sp)
/* 007C */ jalr   $t9
/* 0080 */ nop
/* 0084 */ lw     $gp, 0x18($sp)
/* 0088 */ lw     $a2, 0x20($sp)
/* 008C */ swc1   $f0, 0x4($s0)
/* 0090 */ lw     $t9, GOT_sinCosF_B($gp)
/* 0094 */ lh     $a0, 0x0($a2)
/* 0098 */ jalr   $t9
/* 009C */ nop
/* 00A0 */ lw     $a2, 0x20($sp)
/* 00A4 */ lw     $gp, 0x18($sp)
/* 00A8 */ swc1   $f0, 0x8($s0)
/* 00AC */ lwc1   $f6, 0x4($s0)
/* 00B0 */ lwc1   $f8, 0xC($a2)
/* 00B4 */ lwc1   $f16, 0x14($a2)
/* 00B8 */ addiu  $a0, $zero, 0xB4
/* 00BC */ mul.s  $f10, $f6, $f8
/* 00C0 */ addiu  $a1, $zero, 0x12C
/* 00C4 */ mul.s  $f18, $f0, $f16
/* 00C8 */ add.s  $f4, $f10, $f18
/* 00CC */ neg.s  $f6, $f4
/* 00D0 */ swc1   $f6, 0xC($s0)
/* 00D4 */ lw     $t9, GOT_mathRnd($gp)
/* 00D8 */ jalr   $t9
/* 00DC */ nop
/* 00E0 */ lw     $gp, 0x18($sp)
/* 00E4 */ sh     $v0, 0x18($s0)
/* 00E8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 00EC */ jalr   $t9
/* 00F0 */ nop
/* 00F4 */ lw     $gp, 0x18($sp)
/* 00F8 */ or     $a0, $v0, $zero
/* 00FC */ or     $a1, $s0, $zero
/* 0100 */ lw     $t9, GOT_text($gp)
/* 0104 */ addiu  $t9, $t9, %lo(SPDrape_chooseSide)
/* 0108 */ jalr   $t9
/* 010C */ nop
/* 0110 */ lw     $gp, 0x18($sp)
/* 0114 */ lw     $ra, 0x1C($sp)
/* 0118 */ lw     $s0, 0x14($sp)
/* 011C */ addiu  $sp, $sp, 0x20
/* 0120 */ jr     $ra
/* 0124 */ nop

# export 1
glabel SPDrape_control
/* 0128 */ lui    $gp, 0x0
/* 012C */ ori    $gp, $gp, 0x0
/* 0130 */ nop
/* 0134 */ addiu  $sp, $sp, -0x48
/* 0138 */ sw     $s1, 0x2C($sp)
/* 013C */ or     $s1, $a0, $zero
/* 0140 */ sw     $ra, 0x34($sp)
/* 0144 */ sw     $gp, 0x30($sp)
/* 0148 */ sw     $s0, 0x28($sp)
/* 014C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0150 */ lw     $s0, 0xB8($s1)
/* 0154 */ jalr   $t9
/* 0158 */ nop
/* 015C */ sw     $v0, 0x40($sp)
/* 0160 */ lw     $t6, 0x4C($s1)
/* 0164 */ lw     $gp, 0x30($sp)
/* 0168 */ sw     $t6, 0x3C($sp)
/* 016C */ lhu    $t7, 0xA0($s1)
/* 0170 */ sltiu  $at, $t7, 0x7
/* 0174 */ beqz   $at, .L5D4
/* 0178 */ nop
/* 017C */ lw     $at, GOT_ro($gp)
/* 0180 */ sll    $t7, $t7, 2
/* 0184 */ addu   $at, $at, $t7
/* 0188 */ lw     $t7, %lo(jtbl_4)($at)
/* 018C */ addu   $t7, $t7, $gp
/* 0190 */ jr     $t7
/* 0194 */ nop
.L198:
/* 0198 */ lw     $t9, GOT_D_8008C950($gp)
/* 019C */ lh     $t8, 0x18($s0)
/* 01A0 */ lbu    $t9, 0x0($t9)
/* 01A4 */ subu   $t0, $t8, $t9
/* 01A8 */ sh     $t0, 0x18($s0)
/* 01AC */ lh     $t1, 0x18($s0)
/* 01B0 */ bgtz   $t1, .L20C
/* 01B4 */ nop
/* 01B8 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 01BC */ sw     $zero, 0x10($sp)
/* 01C0 */ sw     $zero, 0x14($sp)
/* 01C4 */ lw     $t2, 0x0($t2)
/* 01C8 */ sw     $zero, 0x18($sp)
/* 01CC */ or     $a0, $s1, $zero
/* 01D0 */ lw     $t3, 0x0($t2)
/* 01D4 */ addiu  $a1, $zero, 0x89B
/* 01D8 */ addiu  $a2, $zero, 0x7F
/* 01DC */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 01E0 */ or     $a3, $zero, $zero
/* 01E4 */ jalr   $t9
/* 01E8 */ nop
/* 01EC */ lw     $gp, 0x30($sp)
/* 01F0 */ addiu  $a0, $zero, 0xB4
/* 01F4 */ addiu  $a1, $zero, 0x12C
/* 01F8 */ lw     $t9, GOT_mathRnd($gp)
/* 01FC */ jalr   $t9
/* 0200 */ nop
/* 0204 */ lw     $gp, 0x30($sp)
/* 0208 */ sh     $v0, 0x18($s0)
.L20C:
/* 020C */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 0210 */ lw     $a1, 0x40($sp)
/* 0214 */ addiu  $a0, $s1, 0x18
/* 0218 */ jalr   $t9
/* 021C */ addiu  $a1, $a1, 0x18
/* 0220 */ lw     $gp, 0x30($sp)
/* 0224 */ lw     $at, GOT_ro($gp)
/* 0228 */ lwc1   $f4, %lo(ro_20)($at)
/* 022C */ c.lt.s $f0, $f4
/* 0230 */ nop
/* 0234 */ bc1f   .L5D4
/* 0238 */ nop
/* 023C */ lw     $t9, GOT_text($gp)
/* 0240 */ lw     $a0, 0x40($sp)
/* 0244 */ or     $a1, $s0, $zero
/* 0248 */ addiu  $t9, $t9, %lo(SPDrape_chooseSide)
/* 024C */ jalr   $t9
/* 0250 */ nop
/* 0254 */ lw     $gp, 0x30($sp)
/* 0258 */ lw     $t4, 0x14($s0)
/* 025C */ or     $a0, $s1, $zero
/* 0260 */ lw     $t9, GOT_objSetAnim($gp)
/* 0264 */ addiu  $a2, $zero, 0x0
/* 0268 */ or     $a3, $zero, $zero
/* 026C */ jalr   $t9
/* 0270 */ lbu    $a1, 0x0($t4)
/* 0274 */ lw     $gp, 0x30($sp)
/* 0278 */ or     $a0, $s1, $zero
/* 027C */ addiu  $a1, $zero, 0x899
/* 0280 */ lw     $at, GOT_ro($gp)
/* 0284 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 0288 */ addiu  $a2, $zero, 0x7F
/* 028C */ lwc1   $f6, %lo(ro_24)($at)
/* 0290 */ or     $a3, $zero, $zero
/* 0294 */ swc1   $f6, 0x0($s0)
/* 0298 */ lw     $t5, 0x0($t5)
/* 029C */ sw     $zero, 0x18($sp)
/* 02A0 */ sw     $zero, 0x14($sp)
/* 02A4 */ sw     $zero, 0x10($sp)
/* 02A8 */ lw     $t6, 0x0($t5)
/* 02AC */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 02B0 */ jalr   $t9
/* 02B4 */ nop
/* 02B8 */ lw     $gp, 0x30($sp)
/* 02BC */ or     $a0, $s0, $zero
/* 02C0 */ lw     $a1, 0x3C($sp)
/* 02C4 */ lw     $t9, GOT_text($gp)
/* 02C8 */ addiu  $t9, $t9, %lo(SPDrape_toggleSideBit)
/* 02CC */ jalr   $t9
/* 02D0 */ nop
/* 02D4 */ b      .L5D4
/* 02D8 */ lw     $gp, 0x30($sp)
.L2DC:
/* 02DC */ lbu    $t7, 0x1A($s0)
/* 02E0 */ beqz   $t7, .L5D4
/* 02E4 */ nop
/* 02E8 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 02EC */ lw     $a1, 0x40($sp)
/* 02F0 */ addiu  $a0, $s1, 0x18
/* 02F4 */ jalr   $t9
/* 02F8 */ addiu  $a1, $a1, 0x18
/* 02FC */ lw     $gp, 0x30($sp)
/* 0300 */ or     $a3, $zero, $zero
/* 0304 */ or     $a0, $s1, $zero
/* 0308 */ lw     $at, GOT_ro($gp)
/* 030C */ addiu  $a2, $zero, 0x0
/* 0310 */ lwc1   $f8, %lo(ro_28)($at)
/* 0314 */ c.lt.s $f8, $f0
/* 0318 */ nop
/* 031C */ bc1f   .L388
/* 0320 */ nop
/* 0324 */ lw     $t9, GOT_objSetAnim($gp)
/* 0328 */ lw     $t8, 0x14($s0)
/* 032C */ or     $a0, $s1, $zero
/* 0330 */ addiu  $a2, $zero, 0x0
/* 0334 */ jalr   $t9
/* 0338 */ lbu    $a1, 0x2($t8)
/* 033C */ lw     $gp, 0x30($sp)
/* 0340 */ sw     $zero, 0x10($sp)
/* 0344 */ sw     $zero, 0x14($sp)
/* 0348 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 034C */ sw     $zero, 0x18($sp)
/* 0350 */ or     $a0, $s1, $zero
/* 0354 */ lw     $t0, 0x0($t0)
/* 0358 */ addiu  $a1, $zero, 0x899
/* 035C */ addiu  $a2, $zero, 0x7F
/* 0360 */ lw     $t1, 0x0($t0)
/* 0364 */ or     $a3, $zero, $zero
/* 0368 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 036C */ jalr   $t9
/* 0370 */ nop
/* 0374 */ lw     $gp, 0x30($sp)
/* 0378 */ lw     $at, GOT_ro($gp)
/* 037C */ lwc1   $f10, %lo(ro_2C)($at)
/* 0380 */ b      .L5D4
/* 0384 */ swc1   $f10, 0x0($s0)
.L388:
/* 0388 */ lw     $t9, GOT_objSetAnim($gp)
/* 038C */ lw     $t2, 0x14($s0)
/* 0390 */ or     $a3, $zero, $zero
/* 0394 */ jalr   $t9
/* 0398 */ lbu    $a1, 0x1($t2)
/* 039C */ lw     $gp, 0x30($sp)
/* 03A0 */ lw     $at, GOT_ro($gp)
/* 03A4 */ lwc1   $f16, %lo(ro_30)($at)
/* 03A8 */ b      .L5D4
/* 03AC */ swc1   $f16, 0x0($s0)
.L3B0:
/* 03B0 */ lw     $t3, 0x10($s0)
/* 03B4 */ bnez   $t3, .L3F4
/* 03B8 */ nop
/* 03BC */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 03C0 */ sw     $zero, 0x10($sp)
/* 03C4 */ sw     $zero, 0x14($sp)
/* 03C8 */ lw     $t4, 0x0($t4)
/* 03CC */ sw     $zero, 0x18($sp)
/* 03D0 */ or     $a0, $s1, $zero
/* 03D4 */ lw     $t5, 0x0($t4)
/* 03D8 */ addiu  $a1, $zero, 0x89A
/* 03DC */ addiu  $a2, $zero, 0x7F
/* 03E0 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 03E4 */ addiu  $a3, $s0, 0x10
/* 03E8 */ jalr   $t9
/* 03EC */ nop
/* 03F0 */ lw     $gp, 0x30($sp)
.L3F4:
/* 03F4 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 03F8 */ lw     $a1, 0x40($sp)
/* 03FC */ addiu  $a0, $s1, 0x18
/* 0400 */ jalr   $t9
/* 0404 */ addiu  $a1, $a1, 0x18
/* 0408 */ lw     $gp, 0x30($sp)
/* 040C */ or     $a0, $s1, $zero
/* 0410 */ addiu  $a2, $zero, 0x0
/* 0414 */ lw     $at, GOT_ro($gp)
/* 0418 */ lwc1   $f18, %lo(ro_34)($at)
/* 041C */ c.lt.s $f18, $f0
/* 0420 */ nop
/* 0424 */ bc1f   .L5D4
/* 0428 */ nop
/* 042C */ lw     $t9, GOT_objSetAnim($gp)
/* 0430 */ lw     $t6, 0x14($s0)
/* 0434 */ or     $a3, $zero, $zero
/* 0438 */ jalr   $t9
/* 043C */ lbu    $a1, 0x2($t6)
/* 0440 */ lw     $a0, 0x10($s0)
/* 0444 */ lw     $gp, 0x30($sp)
/* 0448 */ beqz   $a0, .L470
/* 044C */ nop
/* 0450 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0454 */ lw     $t7, 0x0($t7)
/* 0458 */ lw     $t8, 0x0($t7)
/* 045C */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 0460 */ jalr   $t9
/* 0464 */ nop
/* 0468 */ lw     $gp, 0x30($sp)
/* 046C */ sw     $zero, 0x10($s0)
.L470:
/* 0470 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0474 */ sw     $zero, 0x10($sp)
/* 0478 */ sw     $zero, 0x14($sp)
/* 047C */ lw     $t0, 0x0($t0)
/* 0480 */ sw     $zero, 0x18($sp)
/* 0484 */ or     $a0, $s1, $zero
/* 0488 */ lw     $t1, 0x0($t0)
/* 048C */ addiu  $a1, $zero, 0x899
/* 0490 */ addiu  $a2, $zero, 0x7F
/* 0494 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0498 */ or     $a3, $zero, $zero
/* 049C */ jalr   $t9
/* 04A0 */ nop
/* 04A4 */ lw     $gp, 0x30($sp)
/* 04A8 */ lw     $at, GOT_ro($gp)
/* 04AC */ lwc1   $f4, %lo(ro_38)($at)
/* 04B0 */ b      .L5D4
/* 04B4 */ swc1   $f4, 0x0($s0)
.L4B8:
/* 04B8 */ lw     $at, GOT_ro($gp)
/* 04BC */ lwc1   $f8, 0x98($s1)
/* 04C0 */ lwc1   $f6, %lo(ro_3C)($at)
/* 04C4 */ c.lt.s $f6, $f8
/* 04C8 */ nop
/* 04CC */ bc1fl  .L58C
/* 04D0 */ lbu    $t5, 0x1A($s0)
/* 04D4 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 04D8 */ lw     $a1, 0x40($sp)
/* 04DC */ addiu  $a0, $s1, 0x18
/* 04E0 */ jalr   $t9
/* 04E4 */ addiu  $a1, $a1, 0x18
/* 04E8 */ lw     $gp, 0x30($sp)
/* 04EC */ lw     $at, GOT_ro($gp)
/* 04F0 */ lwc1   $f10, %lo(ro_40)($at)
/* 04F4 */ c.lt.s $f0, $f10
/* 04F8 */ nop
/* 04FC */ bc1fl  .L58C
/* 0500 */ lbu    $t5, 0x1A($s0)
/* 0504 */ lw     $t9, GOT_text($gp)
/* 0508 */ lw     $a0, 0x40($sp)
/* 050C */ or     $a1, $s0, $zero
/* 0510 */ addiu  $t9, $t9, %lo(SPDrape_chooseSide)
/* 0514 */ jalr   $t9
/* 0518 */ nop
/* 051C */ lw     $gp, 0x30($sp)
/* 0520 */ lw     $t2, 0x14($s0)
/* 0524 */ or     $a0, $s1, $zero
/* 0528 */ lw     $t9, GOT_objSetAnim($gp)
/* 052C */ addiu  $a2, $zero, 0x0
/* 0530 */ or     $a3, $zero, $zero
/* 0534 */ jalr   $t9
/* 0538 */ lbu    $a1, 0x0($t2)
/* 053C */ lw     $gp, 0x30($sp)
/* 0540 */ sw     $zero, 0x10($sp)
/* 0544 */ sw     $zero, 0x14($sp)
/* 0548 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 054C */ sw     $zero, 0x18($sp)
/* 0550 */ or     $a0, $s1, $zero
/* 0554 */ lw     $t3, 0x0($t3)
/* 0558 */ addiu  $a1, $zero, 0x899
/* 055C */ addiu  $a2, $zero, 0x7F
/* 0560 */ lw     $t4, 0x0($t3)
/* 0564 */ or     $a3, $zero, $zero
/* 0568 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 056C */ jalr   $t9
/* 0570 */ nop
/* 0574 */ lw     $gp, 0x30($sp)
/* 0578 */ lw     $at, GOT_ro($gp)
/* 057C */ lwc1   $f16, %lo(ro_44)($at)
/* 0580 */ b      .L5D4
/* 0584 */ swc1   $f16, 0x0($s0)
/* 0588 */ lbu    $t5, 0x1A($s0)
.L58C:
/* 058C */ or     $a0, $s1, $zero
/* 0590 */ beqz   $t5, .L5D4
/* 0594 */ nop
/* 0598 */ lw     $t9, GOT_objSetAnim($gp)
/* 059C */ or     $a1, $zero, $zero
/* 05A0 */ addiu  $a2, $zero, 0x0
/* 05A4 */ jalr   $t9
/* 05A8 */ or     $a3, $zero, $zero
/* 05AC */ lw     $gp, 0x30($sp)
/* 05B0 */ or     $a0, $s0, $zero
/* 05B4 */ lw     $at, GOT_ro($gp)
/* 05B8 */ lw     $t9, GOT_text($gp)
/* 05BC */ lwc1   $f18, %lo(ro_48)($at)
/* 05C0 */ addiu  $t9, $t9, %lo(SPDrape_toggleSideBit)
/* 05C4 */ swc1   $f18, 0x0($s0)
/* 05C8 */ jalr   $t9
/* 05CC */ lw     $a1, 0x3C($sp)
/* 05D0 */ lw     $gp, 0x30($sp)
.L5D4:
/* 05D4 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 05D8 */ lw     $a2, GOT_D_8008C958($gp)
/* 05DC */ or     $a0, $s1, $zero
/* 05E0 */ lw     $a1, 0x0($s0)
/* 05E4 */ or     $a3, $zero, $zero
/* 05E8 */ jalr   $t9
/* 05EC */ lw     $a2, 0x0($a2)
/* 05F0 */ lw     $gp, 0x30($sp)
/* 05F4 */ sb     $v0, 0x1A($s0)
/* 05F8 */ lw     $ra, 0x34($sp)
/* 05FC */ lw     $s0, 0x28($sp)
/* 0600 */ lw     $s1, 0x2C($sp)
/* 0604 */ jr     $ra
/* 0608 */ addiu  $sp, $sp, 0x48

# export 2
glabel SPDrape_update
/* 060C */ sw     $a0, 0x0($sp)
/* 0610 */ jr     $ra
/* 0614 */ nop

# export 3
glabel SPDrape_print
/* 0618 */ sw     $a0, 0x0($sp)
/* 061C */ sw     $a1, 0x4($sp)
/* 0620 */ sw     $a2, 0x8($sp)
/* 0624 */ sw     $a3, 0xC($sp)
/* 0628 */ jr     $ra
/* 062C */ nop

# export 4
glabel SPDrape_free
/* 0630 */ lui    $gp, 0x0
/* 0634 */ ori    $gp, $gp, 0x0
/* 0638 */ nop
/* 063C */ addiu  $sp, $sp, -0x28
/* 0640 */ sw     $ra, 0x1C($sp)
/* 0644 */ sw     $gp, 0x18($sp)
/* 0648 */ sw     $a1, 0x2C($sp)
/* 064C */ lw     $v0, 0xB8($a0)
/* 0650 */ lw     $a1, 0x10($v0)
/* 0654 */ beql   $a1, $zero, .L68C
/* 0658 */ lw     $ra, 0x1C($sp)
/* 065C */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0660 */ sw     $v0, 0x24($sp)
/* 0664 */ or     $a0, $a1, $zero
/* 0668 */ lw     $t6, 0x0($t6)
/* 066C */ lw     $t7, 0x0($t6)
/* 0670 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 0674 */ jalr   $t9
/* 0678 */ nop
/* 067C */ lw     $v0, 0x24($sp)
/* 0680 */ lw     $gp, 0x18($sp)
/* 0684 */ sw     $zero, 0x10($v0)
/* 0688 */ lw     $ra, 0x1C($sp)
.L68C:
/* 068C */ addiu  $sp, $sp, 0x28
/* 0690 */ jr     $ra
/* 0694 */ nop

# export 5
glabel SPDrape_getModelFlags
/* 0698 */ sw     $a0, 0x0($sp)
/* 069C */ or     $v0, $zero, $zero
/* 06A0 */ jr     $ra
/* 06A4 */ nop

# export 6
glabel SPDrape_getStateSize
/* 06A8 */ sw     $a0, 0x0($sp)
/* 06AC */ sw     $a1, 0x4($sp)
/* 06B0 */ addiu  $v0, $zero, 0x1C
/* 06B4 */ jr     $ra
/* 06B8 */ nop

# same code as SHVineDoor_toggleSideBit: On opening and when shut: toggles the bit for the side of the door the camera is on.
glabel SPDrape_toggleSideBit
/* 06BC */ lui    $gp, 0x0
/* 06C0 */ ori    $gp, $gp, 0x0
/* 06C4 */ nop
/* 06C8 */ addiu  $sp, $sp, -0x20
/* 06CC */ sw     $ra, 0x1C($sp)
/* 06D0 */ sw     $gp, 0x18($sp)
/* 06D4 */ or     $a2, $a1, $zero
/* 06D8 */ lw     $t9, GOT_camGetActive($gp)
/* 06DC */ sw     $a0, 0x20($sp)
/* 06E0 */ sw     $a2, 0x24($sp)
/* 06E4 */ jalr   $t9
/* 06E8 */ nop
/* 06EC */ lw     $a0, 0x20($sp)
/* 06F0 */ lwc1   $f6, 0xC($v0)
/* 06F4 */ lwc1   $f16, 0x14($v0)
/* 06F8 */ lwc1   $f4, 0x4($a0)
/* 06FC */ lwc1   $f10, 0x8($a0)
/* 0700 */ lw     $gp, 0x18($sp)
/* 0704 */ mul.s  $f8, $f4, $f6
/* 0708 */ lwc1   $f6, 0xC($a0)
/* 070C */ lw     $a2, 0x24($sp)
/* 0710 */ mul.s  $f18, $f10, $f16
/* 0714 */ mtc1   $zero, $f10
/* 0718 */ add.s  $f4, $f8, $f18
/* 071C */ add.s  $f0, $f4, $f6
/* 0720 */ c.lt.s $f0, $f10
/* 0724 */ nop
/* 0728 */ bc1fl  .L780
/* 072C */ lh     $a0, 0x20($a2)
/* 0730 */ lh     $a0, 0x1E($a2)
/* 0734 */ addiu  $at, $zero, -0x1
/* 0738 */ beql   $a0, $at, .L7D0
/* 073C */ lw     $ra, 0x1C($sp)
/* 0740 */ lw     $t9, GOT_bitTableGet($gp)
/* 0744 */ sw     $a2, 0x24($sp)
/* 0748 */ jalr   $t9
/* 074C */ nop
/* 0750 */ lw     $a2, 0x24($sp)
/* 0754 */ lw     $gp, 0x18($sp)
/* 0758 */ lh     $t7, 0x1A($a2)
/* 075C */ lw     $t9, GOT_bitTableSet($gp)
/* 0760 */ lh     $a0, 0x1E($a2)
/* 0764 */ xor    $a1, $v0, $t7
/* 0768 */ andi   $t8, $a1, 0xFF
/* 076C */ jalr   $t9
/* 0770 */ or     $a1, $t8, $zero
/* 0774 */ b      .L7CC
/* 0778 */ lw     $gp, 0x18($sp)
/* 077C */ lh     $a0, 0x20($a2)
.L780:
/* 0780 */ addiu  $at, $zero, -0x1
/* 0784 */ beql   $a0, $at, .L7D0
/* 0788 */ lw     $ra, 0x1C($sp)
/* 078C */ lw     $t9, GOT_bitTableGet($gp)
/* 0790 */ sw     $a2, 0x24($sp)
/* 0794 */ jalr   $t9
/* 0798 */ nop
/* 079C */ lw     $a2, 0x24($sp)
/* 07A0 */ lw     $gp, 0x18($sp)
/* 07A4 */ or     $t9, $v0, $zero
/* 07A8 */ lh     $t0, 0x1C($a2)
/* 07AC */ lh     $a0, 0x20($a2)
/* 07B0 */ xor    $a1, $t9, $t0
/* 07B4 */ lw     $t9, GOT_bitTableSet($gp)
/* 07B8 */ andi   $t1, $a1, 0xFF
/* 07BC */ or     $a1, $t1, $zero
/* 07C0 */ jalr   $t9
/* 07C4 */ nop
/* 07C8 */ lw     $gp, 0x18($sp)
.L7CC:
/* 07CC */ lw     $ra, 0x1C($sp)
.L7D0:
/* 07D0 */ addiu  $sp, $sp, 0x20
/* 07D4 */ jr     $ra
/* 07D8 */ nop

# side of the curtain's plane an object is on decides the animation set
glabel SPDrape_chooseSide
/* 07DC */ lui    $gp, 0x0
/* 07E0 */ ori    $gp, $gp, 0x0
/* 07E4 */ nop
/* 07E8 */ beqz   $a0, .L844
/* 07EC */ nop
/* 07F0 */ lwc1   $f4, 0x4($a1)
/* 07F4 */ lwc1   $f6, 0xC($a0)
/* 07F8 */ lwc1   $f10, 0x8($a1)
/* 07FC */ lwc1   $f16, 0x14($a0)
/* 0800 */ mul.s  $f8, $f4, $f6
/* 0804 */ lwc1   $f6, 0xC($a1)
/* 0808 */ mul.s  $f18, $f10, $f16
/* 080C */ mtc1   $zero, $f10
/* 0810 */ add.s  $f4, $f8, $f18
/* 0814 */ add.s  $f0, $f4, $f6
/* 0818 */ c.lt.s $f0, $f10
/* 081C */ nop
/* 0820 */ bc1f   .L838
/* 0824 */ nop
/* 0828 */ lw     $t6, GOT_data($gp)
/* 082C */ addiu  $t6, $t6, %lo(data_0)
/* 0830 */ jr     $ra
/* 0834 */ sw     $t6, 0x14($a1)
.L838:
/* 0838 */ lw     $t7, GOT_data($gp)
/* 083C */ addiu  $t7, $t7, %lo(data_4)
/* 0840 */ sw     $t7, 0x14($a1)
.L844:
/* 0844 */ jr     $ra
/* 0848 */ nop
/* 084C */ nop

dll_rodata
ro_0:
    .word 0x3BEBEDFA  # 0.0072f
jtbl_4:
    .gpword .L198
    .gpword .L2DC
    .gpword .L3B0
    .gpword .L4B8
    .gpword .L2DC
    .gpword .L3B0
    .gpword .L4B8
ro_20:
    .word 0x45992000  # 4900f
ro_24:
    .word 0x3C8F5C29  # 0.0175f
ro_28:
    .word 0x45FD2000  # 8100f
ro_2C:
    .word 0x3C872B02  # 0.0165f
ro_30:
    .word 0x3C6BEDFA  # 0.0144f
ro_34:
    .word 0x45FD2000  # 8100f
ro_38:
    .word 0x3C872B02  # 0.0165f
ro_3C:
    .word 0x3F19999A  # 0.6f
ro_40:
    .word 0x45992000  # 4900f
ro_44:
    .word 0x3C8F5C29  # 0.0175f
ro_48:
    .word 0x3BEBEDFA  # 0.0072f
    .word 0x00000000

dll_data
data_0:
    .word 0x01020300
data_4:
    .word 0x04050600
    .word 0x00000000
    .word 0x00000000
