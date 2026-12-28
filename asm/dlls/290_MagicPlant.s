# DLL 290 (id 0x8051): MagicPlant (objects: MagicPlant)
# text 0x1050, rodata 0x50, data 0x30, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   MagicPlant_ctor
dll_dtor   MagicPlant_dtor
dll_export MagicPlant_setup  # 0
dll_export MagicPlant_control  # 1
dll_export MagicPlant_update  # 2
dll_export MagicPlant_print  # 3
dll_export MagicPlant_free  # 4
dll_export MagicPlant_getModelFlags  # 5
dll_export MagicPlant_getStateSize  # 6
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import gDLL_gameplay, 0x14
got_import objSetAnimProgress, 0x18
got_import bitTableGet, 0x1C
got_import gDLL_animseq, 0x20
got_import bitTableSet, 0x24
got_import D_8008C958, 0x28
got_import objAdvanceAnim, 0x2C
got_import objDrawModel, 0x30
got_import objGetAttachMatrix, 0x34
got_import objGetDefPoint, 0x38
got_import mtxfFromTransform, 0x3C
got_import mtxfMulAffine, 0x40
got_import D_80092A70, 0x44
got_import D_80092A74, 0x48
got_import objSetNextMatrix, 0x4C
got_import gDLL_amsfx, 0x50
got_import objFreeObjectType, 0x54
got_import objNewPlacement, 0x58
got_import objSetupObject, 0x5C
got_import mathRnd, 0x60
got_import objSetAnim, 0x64
got_import objGetPlayer, 0x68
got_import objGetHitAt, 0x6C
got_import gDLL_partfx, 0x70
got_import dllLoadActual, 0x74
got_import dllFree, 0x78
got_import D_8008C950, 0x7C
got_import vec3fDistance, 0x80
got_import arctan2f, 0x84
got_import mathSinF, 0x88
got_import mathCosF, 0x8C
dll_gp_relocs
    .word MagicPlant_setup
    .word MagicPlant_control
    .word MagicPlant_print
    .word MagicPlant_free
    .word MagicPlant_createDust
    .word MagicPlant_updateGrowing
    .word MagicPlant_updateRipe
    .word MagicPlant_updateRelease
    .word MagicPlant_updateWither
    .word MagicPlant_updateReturn
    .word MagicPlant_getGrowth
dll_data_relocs
dll_got_end

dll_text

glabel MagicPlant_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel MagicPlant_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel MagicPlant_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x18($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x24($sp)
/* 0034 */ sw     $gp, 0x20($sp)
/* 0038 */ sw     $s1, 0x1C($sp)
/* 003C */ sw     $a1, 0x2C($sp)
/* 0040 */ sw     $a2, 0x30($sp)
/* 0044 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0048 */ lw     $s1, 0xB8($s0)
/* 004C */ or     $a0, $s0, $zero
/* 0050 */ jalr   $t9
/* 0054 */ addiu  $a1, $zero, 0x36
/* 0058 */ lw     $gp, 0x20($sp)
/* 005C */ or     $a0, $s0, $zero
/* 0060 */ addiu  $a1, $zero, 0x3F
/* 0064 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0068 */ jalr   $t9
/* 006C */ nop
/* 0070 */ lw     $gp, 0x20($sp)
/* 0074 */ lw     $t6, 0x2C($sp)
/* 0078 */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 007C */ lw     $a0, 0x14($t6)
/* 0080 */ lw     $t7, 0x0($t7)
/* 0084 */ lw     $t8, 0x0($t7)
/* 0088 */ lw     $t9, 0x68($t8)  # gDLL_gameplay[25]
/* 008C */ jalr   $t9
/* 0090 */ nop
/* 0094 */ bnez   $v0, .LBC
/* 0098 */ lw     $gp, 0x20($sp)
/* 009C */ lw     $t9, GOT_text($gp)
/* 00A0 */ lw     $a0, 0x2C($sp)
/* 00A4 */ addiu  $t9, $t9, %lo(MagicPlant_getGrowth)
/* 00A8 */ jalr   $t9
/* 00AC */ nop
/* 00B0 */ lw     $gp, 0x20($sp)
/* 00B4 */ b      .LCC
/* 00B8 */ swc1   $f0, 0x4($s1)
.LBC:
/* 00BC */ lui    $at, 0x3F80
/* 00C0 */ mtc1   $at, $f4
/* 00C4 */ nop
/* 00C8 */ swc1   $f4, 0x4($s1)
.LCC:
/* 00CC */ mtc1   $zero, $f6
/* 00D0 */ sb     $zero, 0x13($s1)
/* 00D4 */ or     $a0, $s0, $zero
/* 00D8 */ swc1   $f6, 0x8($s1)
/* 00DC */ lw     $t9, GOT_objSetAnimProgress($gp)
/* 00E0 */ lw     $a1, 0x4($s1)
/* 00E4 */ jalr   $t9
/* 00E8 */ nop
/* 00EC */ lw     $t0, 0x2C($sp)
/* 00F0 */ lhu    $t3, 0xB0($s0)
/* 00F4 */ lw     $gp, 0x20($sp)
/* 00F8 */ lbu    $t1, 0x1D($t0)
/* 00FC */ ori    $t4, $t3, 0x2000
/* 0100 */ sh     $t4, 0xB0($s0)
/* 0104 */ sll    $t2, $t1, 8
/* 0108 */ sh     $t2, 0x0($s0)
/* 010C */ lw     $t5, 0x2C($sp)
/* 0110 */ lw     $t8, 0x50($s0)
/* 0114 */ lbu    $t6, 0x1C($t5)
/* 0118 */ sb     $t6, 0xAD($s0)
/* 011C */ lb     $t7, 0xAD($s0)
/* 0120 */ lb     $t9, 0x5D($t8)
/* 0124 */ slt    $at, $t7, $t9
/* 0128 */ bnel   $at, $zero, .L138
/* 012C */ lw     $v0, 0x64($s0)
/* 0130 */ sb     $zero, 0xAD($s0)
/* 0134 */ lw     $v0, 0x64($s0)
.L138:
/* 0138 */ beql   $v0, $zero, .L150
/* 013C */ lw     $ra, 0x24($sp)
/* 0140 */ lw     $t0, 0x30($v0)
/* 0144 */ ori    $t1, $t0, 0x810
/* 0148 */ sw     $t1, 0x30($v0)
/* 014C */ lw     $ra, 0x24($sp)
.L150:
/* 0150 */ lw     $s0, 0x18($sp)
/* 0154 */ lw     $s1, 0x1C($sp)
/* 0158 */ jr     $ra
/* 015C */ addiu  $sp, $sp, 0x28

# export 1
glabel MagicPlant_control
/* 0160 */ lui    $gp, 0x0
/* 0164 */ ori    $gp, $gp, 0x0
/* 0168 */ nop
/* 016C */ addiu  $sp, $sp, -0x30
/* 0170 */ sw     $s0, 0x18($sp)
/* 0174 */ or     $s0, $a0, $zero
/* 0178 */ sw     $ra, 0x24($sp)
/* 017C */ sw     $gp, 0x20($sp)
/* 0180 */ sw     $s1, 0x1C($sp)
/* 0184 */ lbu    $t6, 0xAF($s0)
/* 0188 */ lw     $a1, 0x4C($s0)
/* 018C */ lw     $s1, 0xB8($s0)
/* 0190 */ ori    $t8, $t6, 0x8
/* 0194 */ andi   $t9, $t8, 0x4
/* 0198 */ beqz   $t9, .L204
/* 019C */ sb     $t8, 0xAF($s0)
/* 01A0 */ lw     $t9, GOT_bitTableGet($gp)
/* 01A4 */ addiu  $a0, $zero, 0x914
/* 01A8 */ sw     $a1, 0x2C($sp)
/* 01AC */ jalr   $t9
/* 01B0 */ nop
/* 01B4 */ lw     $gp, 0x20($sp)
/* 01B8 */ bnez   $v0, .L204
/* 01BC */ lw     $a1, 0x2C($sp)
/* 01C0 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 01C4 */ or     $a0, $zero, $zero
/* 01C8 */ or     $a1, $s0, $zero
/* 01CC */ lw     $t0, 0x0($t0)
/* 01D0 */ addiu  $a2, $zero, -0x1
/* 01D4 */ lw     $t1, 0x0($t0)
/* 01D8 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 01DC */ jalr   $t9
/* 01E0 */ nop
/* 01E4 */ lw     $gp, 0x20($sp)
/* 01E8 */ addiu  $a0, $zero, 0x914
/* 01EC */ addiu  $a1, $zero, 0x1
/* 01F0 */ lw     $t9, GOT_bitTableSet($gp)
/* 01F4 */ jalr   $t9
/* 01F8 */ nop
/* 01FC */ b      .L2EC
/* 0200 */ lw     $gp, 0x20($sp)
.L204:
/* 0204 */ lbu    $t2, 0x13($s1)
/* 0208 */ sltiu  $at, $t2, 0x5
/* 020C */ beqz   $at, .L2CC
/* 0210 */ nop
/* 0214 */ lw     $at, GOT_ro($gp)
/* 0218 */ sll    $t2, $t2, 2
/* 021C */ addu   $at, $at, $t2
/* 0220 */ lw     $t2, %lo(jtbl_1C)($at)
/* 0224 */ addu   $t2, $t2, $gp
/* 0228 */ jr     $t2
/* 022C */ nop
.L230:
/* 0230 */ lw     $t9, GOT_text($gp)
/* 0234 */ or     $a0, $s0, $zero
/* 0238 */ or     $a2, $s1, $zero
/* 023C */ addiu  $t9, $t9, %lo(MagicPlant_updateGrowing)
/* 0240 */ jalr   $t9
/* 0244 */ nop
/* 0248 */ b      .L2CC
/* 024C */ lw     $gp, 0x20($sp)
.L250:
/* 0250 */ lw     $t9, GOT_text($gp)
/* 0254 */ or     $a0, $s0, $zero
/* 0258 */ or     $a2, $s1, $zero
/* 025C */ addiu  $t9, $t9, %lo(MagicPlant_updateRipe)
/* 0260 */ jalr   $t9
/* 0264 */ nop
/* 0268 */ b      .L2CC
/* 026C */ lw     $gp, 0x20($sp)
.L270:
/* 0270 */ lw     $t9, GOT_text($gp)
/* 0274 */ or     $a0, $s0, $zero
/* 0278 */ or     $a2, $s1, $zero
/* 027C */ addiu  $t9, $t9, %lo(MagicPlant_updateRelease)
/* 0280 */ jalr   $t9
/* 0284 */ nop
/* 0288 */ b      .L2CC
/* 028C */ lw     $gp, 0x20($sp)
.L290:
/* 0290 */ lw     $t9, GOT_text($gp)
/* 0294 */ or     $a0, $s0, $zero
/* 0298 */ or     $a2, $s1, $zero
/* 029C */ addiu  $t9, $t9, %lo(MagicPlant_updateWither)
/* 02A0 */ jalr   $t9
/* 02A4 */ nop
/* 02A8 */ b      .L2CC
/* 02AC */ lw     $gp, 0x20($sp)
.L2B0:
/* 02B0 */ lw     $t9, GOT_text($gp)
/* 02B4 */ or     $a0, $s0, $zero
/* 02B8 */ or     $a2, $s1, $zero
/* 02BC */ addiu  $t9, $t9, %lo(MagicPlant_updateReturn)
/* 02C0 */ jalr   $t9
/* 02C4 */ nop
/* 02C8 */ lw     $gp, 0x20($sp)
.L2CC:
/* 02CC */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 02D0 */ lw     $a2, GOT_D_8008C958($gp)
/* 02D4 */ or     $a0, $s0, $zero
/* 02D8 */ lw     $a1, 0x8($s1)
/* 02DC */ or     $a3, $zero, $zero
/* 02E0 */ jalr   $t9
/* 02E4 */ lw     $a2, 0x0($a2)
/* 02E8 */ lw     $gp, 0x20($sp)
.L2EC:
/* 02EC */ lw     $ra, 0x24($sp)
/* 02F0 */ lw     $s0, 0x18($sp)
/* 02F4 */ lw     $s1, 0x1C($sp)
/* 02F8 */ jr     $ra
/* 02FC */ addiu  $sp, $sp, 0x30

# export 2
glabel MagicPlant_update
/* 0300 */ sw     $a0, 0x0($sp)
/* 0304 */ jr     $ra
/* 0308 */ nop

# export 3
glabel MagicPlant_print
/* 030C */ lui    $gp, 0x0
/* 0310 */ ori    $gp, $gp, 0x0
/* 0314 */ nop
/* 0318 */ addiu  $sp, $sp, -0xB0
/* 031C */ sw     $s0, 0x20($sp)
/* 0320 */ or     $s0, $a0, $zero
/* 0324 */ sw     $ra, 0x2C($sp)
/* 0328 */ sw     $gp, 0x28($sp)
/* 032C */ sw     $s1, 0x24($sp)
/* 0330 */ sw     $a1, 0xB4($sp)
/* 0334 */ sw     $a2, 0xB8($sp)
/* 0338 */ sw     $a3, 0xBC($sp)
/* 033C */ lb     $t7, 0xC7($sp)
/* 0340 */ lw     $t6, 0x4C($s0)
/* 0344 */ lw     $s1, 0xB8($s0)
/* 0348 */ beqz   $t7, .L518
/* 034C */ sw     $t6, 0x40($sp)
/* 0350 */ lw     $t9, GOT_objDrawModel($gp)
/* 0354 */ lui    $at, 0x3F80
/* 0358 */ mtc1   $at, $f4
/* 035C */ lw     $t8, 0xC0($sp)
/* 0360 */ or     $a0, $s0, $zero
/* 0364 */ lw     $a1, 0xB4($sp)
/* 0368 */ lw     $a2, 0xB8($sp)
/* 036C */ lw     $a3, 0xBC($sp)
/* 0370 */ sw     $t8, 0x10($sp)
/* 0374 */ jalr   $t9
/* 0378 */ swc1   $f4, 0x14($sp)
/* 037C */ lb     $t0, 0xAD($s0)
/* 0380 */ lw     $t9, 0x7C($s0)
/* 0384 */ lw     $v0, 0x0($s1)
/* 0388 */ sll    $t1, $t0, 2
/* 038C */ addu   $t2, $t9, $t1
/* 0390 */ lw     $gp, 0x28($sp)
/* 0394 */ beqz   $v0, .L518
/* 0398 */ lw     $v1, 0x0($t2)
/* 039C */ lhu    $t3, 0x34($v1)
/* 03A0 */ andi   $t4, $t3, 0x8
/* 03A4 */ beql   $t4, $zero, .L51C
/* 03A8 */ lw     $ra, 0x2C($sp)
/* 03AC */ lw     $t5, 0xC4($v0)
/* 03B0 */ beql   $t5, $zero, .L51C
/* 03B4 */ lw     $ra, 0x2C($sp)
/* 03B8 */ lw     $t9, GOT_objGetAttachMatrix($gp)
/* 03BC */ or     $a0, $s0, $zero
/* 03C0 */ addiu  $a1, $zero, 0x5
/* 03C4 */ jalr   $t9
/* 03C8 */ nop
/* 03CC */ lw     $gp, 0x28($sp)
/* 03D0 */ beqz   $v0, .L518
/* 03D4 */ sw     $v0, 0xAC($sp)
/* 03D8 */ lw     $t9, GOT_objGetDefPoint($gp)
/* 03DC */ addiu  $t6, $sp, 0xA0
/* 03E0 */ sw     $t6, 0x10($sp)
/* 03E4 */ or     $a0, $s0, $zero
/* 03E8 */ addiu  $a1, $zero, 0x5
/* 03EC */ addiu  $a2, $sp, 0xA8
/* 03F0 */ jalr   $t9
/* 03F4 */ addiu  $a3, $sp, 0xA4
/* 03F8 */ lw     $t7, 0x40($sp)
/* 03FC */ lw     $gp, 0x28($sp)
/* 0400 */ lwc1   $f6, 0xA8($sp)
/* 0404 */ lbu    $v0, 0x1B($t7)
/* 0408 */ lw     $t9, GOT_data($gp)
/* 040C */ swc1   $f6, 0x54($sp)
/* 0410 */ andi   $t8, $v0, 0x3
/* 0414 */ sll    $t0, $t8, 2
/* 0418 */ addiu  $t9, $t9, %lo(data_8)
/* 041C */ addu   $t1, $t0, $t9
/* 0420 */ lwc1   $f8, 0x0($t1)
/* 0424 */ lwc1   $f10, 0xA0($sp)
/* 0428 */ sh     $zero, 0x48($sp)
/* 042C */ sh     $zero, 0x4A($sp)
/* 0430 */ sh     $zero, 0x4C($sp)
/* 0434 */ swc1   $f8, 0x58($sp)
/* 0438 */ swc1   $f10, 0x5C($sp)
/* 043C */ lw     $t2, 0x0($s1)
/* 0440 */ lwc1   $f18, 0x8($s0)
/* 0444 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 0448 */ lwc1   $f16, 0x8($t2)
/* 044C */ addiu  $a0, $sp, 0x60
/* 0450 */ addiu  $a1, $sp, 0x48
/* 0454 */ div.s  $f4, $f16, $f18
/* 0458 */ jalr   $t9
/* 045C */ swc1   $f4, 0x50($sp)
/* 0460 */ lw     $gp, 0x28($sp)
/* 0464 */ addiu  $s0, $sp, 0x60
/* 0468 */ or     $a0, $s0, $zero
/* 046C */ lw     $t9, GOT_mtxfMulAffine($gp)
/* 0470 */ or     $a2, $s0, $zero
/* 0474 */ lw     $a1, 0xAC($sp)
/* 0478 */ jalr   $t9
/* 047C */ nop
/* 0480 */ lw     $gp, 0x28($sp)
/* 0484 */ lwc1   $f6, 0x90($sp)
/* 0488 */ lw     $t3, 0x0($s1)
/* 048C */ lw     $at, GOT_D_80092A70($gp)
/* 0490 */ or     $a0, $s0, $zero
/* 0494 */ lwc1   $f8, 0x0($at)
/* 0498 */ lw     $at, GOT_D_80092A74($gp)
/* 049C */ add.s  $f10, $f6, $f8
/* 04A0 */ swc1   $f10, 0xC($t3)
/* 04A4 */ lw     $t4, 0x0($s1)
/* 04A8 */ lwc1   $f16, 0x94($sp)
/* 04AC */ swc1   $f16, 0x10($t4)
/* 04B0 */ lwc1   $f18, 0x98($sp)
/* 04B4 */ lwc1   $f4, 0x0($at)
/* 04B8 */ lw     $t5, 0x0($s1)
/* 04BC */ add.s  $f6, $f18, $f4
/* 04C0 */ swc1   $f6, 0x14($t5)
/* 04C4 */ lw     $t9, GOT_objSetNextMatrix($gp)
/* 04C8 */ jalr   $t9
/* 04CC */ nop
/* 04D0 */ lw     $gp, 0x28($sp)
/* 04D4 */ lui    $at, 0x3F80
/* 04D8 */ mtc1   $at, $f8
/* 04DC */ lw     $t9, GOT_objDrawModel($gp)
/* 04E0 */ lw     $t6, 0xC0($sp)
/* 04E4 */ lw     $a0, 0x0($s1)
/* 04E8 */ lw     $a1, 0xB4($sp)
/* 04EC */ lw     $a2, 0xB8($sp)
/* 04F0 */ lw     $a3, 0xBC($sp)
/* 04F4 */ swc1   $f8, 0x14($sp)
/* 04F8 */ jalr   $t9
/* 04FC */ sw     $t6, 0x10($sp)
/* 0500 */ lw     $gp, 0x28($sp)
/* 0504 */ or     $a0, $zero, $zero
/* 0508 */ lw     $t9, GOT_objSetNextMatrix($gp)
/* 050C */ jalr   $t9
/* 0510 */ nop
/* 0514 */ lw     $gp, 0x28($sp)
.L518:
/* 0518 */ lw     $ra, 0x2C($sp)
.L51C:
/* 051C */ lw     $s0, 0x20($sp)
/* 0520 */ lw     $s1, 0x24($sp)
/* 0524 */ jr     $ra
/* 0528 */ addiu  $sp, $sp, 0xB0

# export 4
glabel MagicPlant_free
/* 052C */ lui    $gp, 0x0
/* 0530 */ ori    $gp, $gp, 0x0
/* 0534 */ nop
/* 0538 */ addiu  $sp, $sp, -0x28
/* 053C */ sw     $ra, 0x1C($sp)
/* 0540 */ sw     $gp, 0x18($sp)
/* 0544 */ sw     $a0, 0x28($sp)
/* 0548 */ sw     $a1, 0x2C($sp)
/* 054C */ lw     $t6, 0x28($sp)
/* 0550 */ lw     $v0, 0xB8($t6)
/* 0554 */ lw     $a1, 0xC($v0)
/* 0558 */ beqz   $a1, .L58C
/* 055C */ nop
/* 0560 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0564 */ sw     $v0, 0x24($sp)
/* 0568 */ or     $a0, $a1, $zero
/* 056C */ lw     $t7, 0x0($t7)
/* 0570 */ lw     $t8, 0x0($t7)
/* 0574 */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 0578 */ jalr   $t9
/* 057C */ nop
/* 0580 */ lw     $v0, 0x24($sp)
/* 0584 */ lw     $gp, 0x18($sp)
/* 0588 */ sw     $zero, 0xC($v0)
.L58C:
/* 058C */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0590 */ lw     $a0, 0x28($sp)
/* 0594 */ addiu  $a1, $zero, 0x36
/* 0598 */ jalr   $t9
/* 059C */ nop
/* 05A0 */ lw     $gp, 0x18($sp)
/* 05A4 */ lw     $a0, 0x28($sp)
/* 05A8 */ addiu  $a1, $zero, 0x3F
/* 05AC */ lw     $t9, GOT_objFreeObjectType($gp)
/* 05B0 */ jalr   $t9
/* 05B4 */ nop
/* 05B8 */ lw     $gp, 0x18($sp)
/* 05BC */ lw     $ra, 0x1C($sp)
/* 05C0 */ addiu  $sp, $sp, 0x28
/* 05C4 */ jr     $ra
/* 05C8 */ nop

# export 5
glabel MagicPlant_getModelFlags
/* 05CC */ lw     $v1, 0x4C($a0)
/* 05D0 */ lbu    $v0, 0x1C($v1)
/* 05D4 */ sll    $t6, $v0, 11
/* 05D8 */ ori    $v0, $t6, 0x400
/* 05DC */ jr     $ra
/* 05E0 */ nop

# export 6
glabel MagicPlant_getStateSize
/* 05E4 */ sw     $a0, 0x0($sp)
/* 05E8 */ sw     $a1, 0x4($sp)
/* 05EC */ addiu  $v0, $zero, 0x14
/* 05F0 */ jr     $ra
/* 05F4 */ nop

# creates the MagicDust object it holds
glabel MagicPlant_createDust
/* 05F8 */ lui    $gp, 0x0
/* 05FC */ ori    $gp, $gp, 0x0
/* 0600 */ nop
/* 0604 */ addiu  $sp, $sp, -0x38
/* 0608 */ sw     $s0, 0x1C($sp)
/* 060C */ or     $s0, $a0, $zero
/* 0610 */ sw     $ra, 0x24($sp)
/* 0614 */ sw     $gp, 0x20($sp)
/* 0618 */ lw     $t9, GOT_objNewPlacement($gp)
/* 061C */ lw     $v1, 0x4C($s0)
/* 0620 */ lw     $t6, 0xB8($s0)
/* 0624 */ addiu  $a0, $zero, 0x30
/* 0628 */ sw     $v1, 0x30($sp)
/* 062C */ jalr   $t9
/* 0630 */ sw     $t6, 0x28($sp)
/* 0634 */ lw     $gp, 0x20($sp)
/* 0638 */ lw     $v1, 0x30($sp)
/* 063C */ addiu  $a3, $zero, -0x1
/* 0640 */ addiu  $t7, $zero, 0x14
/* 0644 */ sb     $t7, 0x1A($v0)
/* 0648 */ sh     $a3, 0x2C($v0)
/* 064C */ sh     $a3, 0x1C($v0)
/* 0650 */ lwc1   $f4, 0xC($s0)
/* 0654 */ or     $a0, $v0, $zero
/* 0658 */ addiu  $a1, $zero, 0x5
/* 065C */ swc1   $f4, 0x8($v0)
/* 0660 */ lwc1   $f6, 0x10($s0)
/* 0664 */ swc1   $f6, 0xC($v0)
/* 0668 */ lwc1   $f8, 0x14($s0)
/* 066C */ sh     $a3, 0x24($v0)
/* 0670 */ swc1   $f8, 0x10($v0)
/* 0674 */ lbu    $t8, 0x4($v1)
/* 0678 */ sb     $t8, 0x4($v0)
/* 067C */ lbu    $t9, 0x5($v1)
/* 0680 */ sb     $t9, 0x5($v0)
/* 0684 */ lbu    $t1, 0x6($v1)
/* 0688 */ sb     $t1, 0x6($v0)
/* 068C */ lbu    $t2, 0x7($v1)
/* 0690 */ addiu  $t3, $t2, -0xF
/* 0694 */ sb     $t3, 0x7($v0)
/* 0698 */ lw     $t9, GOT_objSetupObject($gp)
/* 069C */ lw     $t4, 0x30($s0)
/* 06A0 */ lb     $a2, 0xAC($s0)
/* 06A4 */ jalr   $t9
/* 06A8 */ sw     $t4, 0x10($sp)
/* 06AC */ lw     $gp, 0x20($sp)
/* 06B0 */ sw     $s0, 0xC4($v0)
/* 06B4 */ lw     $t5, 0x28($sp)
/* 06B8 */ sw     $v0, 0x0($t5)
/* 06BC */ lw     $ra, 0x24($sp)
/* 06C0 */ lw     $s0, 0x1C($sp)
/* 06C4 */ jr     $ra
/* 06C8 */ addiu  $sp, $sp, 0x38

# state 0: grows with its timer; when done makes the dust and goes to state 1
glabel MagicPlant_updateGrowing
/* 06CC */ lui    $gp, 0x0
/* 06D0 */ ori    $gp, $gp, 0x0
/* 06D4 */ nop
/* 06D8 */ addiu  $sp, $sp, -0x20
/* 06DC */ sw     $s0, 0x14($sp)
/* 06E0 */ or     $s0, $a2, $zero
/* 06E4 */ sw     $ra, 0x1C($sp)
/* 06E8 */ sw     $gp, 0x18($sp)
/* 06EC */ sw     $a0, 0x20($sp)
/* 06F0 */ or     $a3, $a1, $zero
/* 06F4 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 06F8 */ lw     $a0, 0x14($a3)
/* 06FC */ sw     $a3, 0x24($sp)
/* 0700 */ lw     $t6, 0x0($t6)
/* 0704 */ lw     $t7, 0x0($t6)
/* 0708 */ lw     $t9, 0x68($t7)  # gDLL_gameplay[25]
/* 070C */ jalr   $t9
/* 0710 */ nop
/* 0714 */ lw     $gp, 0x18($sp)
/* 0718 */ beqz   $v0, .L778
/* 071C */ lw     $a3, 0x24($sp)
/* 0720 */ lbu    $t8, 0x1B($a3)
/* 0724 */ lw     $t2, GOT_data($gp)
/* 0728 */ lw     $t9, GOT_text($gp)
/* 072C */ andi   $t0, $t8, 0x3
/* 0730 */ sll    $t1, $t0, 1
/* 0734 */ addiu  $t2, $t2, %lo(data_0)
/* 0738 */ addu   $t3, $t1, $t2
/* 073C */ addiu  $t9, $t9, %lo(MagicPlant_createDust)
/* 0740 */ lh     $a1, 0x0($t3)
/* 0744 */ jalr   $t9
/* 0748 */ lw     $a0, 0x20($sp)
/* 074C */ lw     $gp, 0x18($sp)
/* 0750 */ addiu  $t4, $zero, 0x1
/* 0754 */ sb     $t4, 0x13($s0)
/* 0758 */ lw     $t9, GOT_mathRnd($gp)
/* 075C */ addiu  $a0, $zero, 0x12C
/* 0760 */ addiu  $a1, $zero, 0x258
/* 0764 */ jalr   $t9
/* 0768 */ nop
/* 076C */ lw     $gp, 0x18($sp)
/* 0770 */ b      .L794
/* 0774 */ sh     $v0, 0x10($s0)
.L778:
/* 0778 */ lw     $t9, GOT_text($gp)
/* 077C */ or     $a0, $a3, $zero
/* 0780 */ addiu  $t9, $t9, %lo(MagicPlant_getGrowth)
/* 0784 */ jalr   $t9
/* 0788 */ nop
/* 078C */ lw     $gp, 0x18($sp)
/* 0790 */ swc1   $f0, 0x4($s0)
.L794:
/* 0794 */ lw     $a0, 0x20($sp)
/* 0798 */ lh     $t5, 0xA0($a0)
/* 079C */ beqz   $t5, .L7C0
/* 07A0 */ nop
/* 07A4 */ lw     $t9, GOT_objSetAnim($gp)
/* 07A8 */ or     $a1, $zero, $zero
/* 07AC */ lw     $a2, 0x4($s0)
/* 07B0 */ jalr   $t9
/* 07B4 */ or     $a3, $zero, $zero
/* 07B8 */ lw     $gp, 0x18($sp)
/* 07BC */ lw     $a0, 0x20($sp)
.L7C0:
/* 07C0 */ lw     $t9, GOT_objSetAnimProgress($gp)
/* 07C4 */ lw     $a1, 0x4($s0)
/* 07C8 */ jalr   $t9
/* 07CC */ nop
/* 07D0 */ lw     $gp, 0x18($sp)
/* 07D4 */ lw     $ra, 0x1C($sp)
/* 07D8 */ lw     $s0, 0x14($sp)
/* 07DC */ addiu  $sp, $sp, 0x20
/* 07E0 */ jr     $ra
/* 07E4 */ nop

# state 1: waits for a hit, then sound, sparks and state 4; hums when the player is near
glabel MagicPlant_updateRipe
/* 07E8 */ lui    $gp, 0x0
/* 07EC */ ori    $gp, $gp, 0x0
/* 07F0 */ nop
/* 07F4 */ addiu  $sp, $sp, -0x88
/* 07F8 */ sw     $s1, 0x2C($sp)
/* 07FC */ sw     $s0, 0x28($sp)
/* 0800 */ or     $s0, $a0, $zero
/* 0804 */ or     $s1, $a2, $zero
/* 0808 */ sw     $ra, 0x34($sp)
/* 080C */ sw     $gp, 0x30($sp)
/* 0810 */ sw     $a1, 0x8C($sp)
/* 0814 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0818 */ jalr   $t9
/* 081C */ nop
/* 0820 */ lw     $gp, 0x30($sp)
/* 0824 */ sw     $v0, 0x68($sp)
/* 0828 */ addiu  $t6, $sp, 0x58
/* 082C */ lw     $t7, GOT_data($gp)
/* 0830 */ addiu  $t3, $sp, 0x48
/* 0834 */ addiu  $t4, $sp, 0x4C
/* 0838 */ addiu  $t7, $t7, %lo(data_18)
/* 083C */ lw     $at, 0x0($t7)
/* 0840 */ lw     $t0, 0x4($t7)
/* 0844 */ addiu  $t5, $sp, 0x50
/* 0848 */ sw     $at, 0x0($t6)
/* 084C */ sw     $t0, 0x4($t6)
/* 0850 */ lw     $t0, 0xC($t7)
/* 0854 */ lw     $at, 0x8($t7)
/* 0858 */ or     $a0, $s0, $zero
/* 085C */ sw     $t0, 0xC($t6)
/* 0860 */ sw     $at, 0x8($t6)
/* 0864 */ lbu    $t1, 0xAF($s0)
/* 0868 */ addiu  $a1, $sp, 0x74
/* 086C */ addiu  $a2, $sp, 0x78
/* 0870 */ andi   $t2, $t1, 0xFFF7
/* 0874 */ sb     $t2, 0xAF($s0)
/* 0878 */ lw     $t9, GOT_objGetHitAt($gp)
/* 087C */ sw     $t5, 0x18($sp)
/* 0880 */ sw     $t4, 0x14($sp)
/* 0884 */ sw     $t3, 0x10($sp)
/* 0888 */ jalr   $t9
/* 088C */ addiu  $a3, $sp, 0x80
/* 0890 */ beqz   $v0, .LA10
/* 0894 */ lw     $gp, 0x30($sp)
/* 0898 */ lw     $t9, 0x80($sp)
/* 089C */ beql   $t9, $zero, .LA14
/* 08A0 */ lb     $t8, 0x13($s1)
/* 08A4 */ beql   $v0, $zero, .LA14
/* 08A8 */ lb     $t8, 0x13($s1)
/* 08AC */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 08B0 */ sw     $zero, 0x10($sp)
/* 08B4 */ sw     $zero, 0x14($sp)
/* 08B8 */ lw     $t8, 0x0($t8)
/* 08BC */ sw     $zero, 0x18($sp)
/* 08C0 */ or     $a0, $s0, $zero
/* 08C4 */ lw     $t6, 0x0($t8)
/* 08C8 */ addiu  $a1, $zero, 0x618
/* 08CC */ addiu  $a2, $zero, 0x7F
/* 08D0 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 08D4 */ or     $a3, $zero, $zero
/* 08D8 */ jalr   $t9
/* 08DC */ nop
/* 08E0 */ lw     $gp, 0x30($sp)
/* 08E4 */ addiu  $t7, $zero, 0x4
/* 08E8 */ sb     $t7, 0x13($s1)
/* 08EC */ lw     $at, GOT_ro($gp)
/* 08F0 */ or     $a0, $s0, $zero
/* 08F4 */ addiu  $a1, $zero, 0x3
/* 08F8 */ lwc1   $f4, %lo(ro_30)($at)
/* 08FC */ addiu  $a2, $zero, 0x0
/* 0900 */ or     $a3, $zero, $zero
/* 0904 */ swc1   $f4, 0x8($s1)
/* 0908 */ lw     $t9, GOT_objSetAnim($gp)
/* 090C */ jalr   $t9
/* 0910 */ nop
/* 0914 */ lw     $gp, 0x30($sp)
/* 0918 */ addiu  $v1, $zero, 0x14
.L91C:
/* 091C */ lw     $t1, GOT_gDLL_partfx($gp)
/* 0920 */ addiu  $t0, $zero, -0x1
/* 0924 */ sw     $t0, 0x10($sp)
/* 0928 */ lw     $t1, 0x0($t1)
/* 092C */ sw     $zero, 0x14($sp)
/* 0930 */ sw     $v1, 0x7C($sp)
/* 0934 */ lw     $t2, 0x0($t1)
/* 0938 */ or     $a0, $s0, $zero
/* 093C */ addiu  $a1, $zero, 0x34E
/* 0940 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0944 */ or     $a2, $zero, $zero
/* 0948 */ addiu  $a3, $zero, 0x2
/* 094C */ jalr   $t9
/* 0950 */ nop
/* 0954 */ lw     $v1, 0x7C($sp)
/* 0958 */ lw     $gp, 0x30($sp)
/* 095C */ addiu  $v1, $v1, -0x1
/* 0960 */ bnez   $v1, .L91C
/* 0964 */ nop
/* 0968 */ lw     $at, GOT_D_80092A70($gp)
/* 096C */ lwc1   $f6, 0x48($sp)
/* 0970 */ lwc1   $f16, 0x50($sp)
/* 0974 */ lwc1   $f8, 0x0($at)
/* 0978 */ lw     $at, GOT_D_80092A74($gp)
/* 097C */ lw     $t9, GOT_dllLoadActual($gp)
/* 0980 */ add.s  $f10, $f6, $f8
/* 0984 */ lwc1   $f18, 0x0($at)
/* 0988 */ lui    $at, 0x3F80
/* 098C */ mtc1   $at, $f6
/* 0990 */ add.s  $f4, $f16, $f18
/* 0994 */ swc1   $f10, 0x48($sp)
/* 0998 */ sh     $zero, 0x40($sp)
/* 099C */ sh     $zero, 0x3E($sp)
/* 09A0 */ swc1   $f4, 0x50($sp)
/* 09A4 */ sh     $zero, 0x3C($sp)
/* 09A8 */ addiu  $a0, $zero, 0x1002
/* 09AC */ addiu  $a1, $zero, 0x1
/* 09B0 */ or     $a2, $zero, $zero
/* 09B4 */ jalr   $t9
/* 09B8 */ swc1   $f6, 0x44($sp)
/* 09BC */ addiu  $t3, $zero, -0x1
/* 09C0 */ addiu  $t4, $sp, 0x58
/* 09C4 */ sw     $v0, 0x54($sp)
/* 09C8 */ sw     $t4, 0x14($sp)
/* 09CC */ sw     $t3, 0x10($sp)
/* 09D0 */ lw     $t5, 0x0($v0)
/* 09D4 */ lw     $gp, 0x30($sp)
/* 09D8 */ or     $a0, $zero, $zero
/* 09DC */ lw     $t9, 0x4($t5)
/* 09E0 */ addiu  $a1, $zero, 0x1
/* 09E4 */ addiu  $a2, $sp, 0x3C
/* 09E8 */ jalr   $t9
/* 09EC */ addiu  $a3, $zero, 0x401
/* 09F0 */ lw     $a0, 0x54($sp)
/* 09F4 */ lw     $gp, 0x30($sp)
/* 09F8 */ beql   $a0, $zero, .LA14
/* 09FC */ lb     $t8, 0x13($s1)
/* 0A00 */ lw     $t9, GOT_dllFree($gp)
/* 0A04 */ jalr   $t9
/* 0A08 */ nop
/* 0A0C */ lw     $gp, 0x30($sp)
.LA10:
/* 0A10 */ lb     $t8, 0x13($s1)
.LA14:
/* 0A14 */ addiu  $v0, $zero, 0x1
/* 0A18 */ bne    $v0, $t8, .LB34
/* 0A1C */ nop
/* 0A20 */ lh     $t6, 0xA0($s0)
/* 0A24 */ lui    $at, 0x3F80
/* 0A28 */ bne    $v0, $t6, .LA8C
/* 0A2C */ nop
/* 0A30 */ lwc1   $f8, 0x98($s0)
/* 0A34 */ mtc1   $at, $f10
/* 0A38 */ nop
/* 0A3C */ c.le.s $f10, $f8
/* 0A40 */ nop
/* 0A44 */ bc1f   .LA7C
/* 0A48 */ nop
/* 0A4C */ lw     $at, GOT_ro($gp)
/* 0A50 */ or     $a0, $s0, $zero
/* 0A54 */ addiu  $a1, $zero, 0x4
/* 0A58 */ lwc1   $f16, %lo(ro_34)($at)
/* 0A5C */ addiu  $a2, $zero, 0x0
/* 0A60 */ or     $a3, $zero, $zero
/* 0A64 */ swc1   $f16, 0x8($s1)
/* 0A68 */ lw     $t9, GOT_objSetAnim($gp)
/* 0A6C */ jalr   $t9
/* 0A70 */ nop
/* 0A74 */ b      .LB34
/* 0A78 */ lw     $gp, 0x30($sp)
.LA7C:
/* 0A7C */ lw     $at, GOT_ro($gp)
/* 0A80 */ lwc1   $f18, %lo(ro_38)($at)
/* 0A84 */ b      .LB34
/* 0A88 */ swc1   $f18, 0x8($s1)
.LA8C:
/* 0A8C */ lw     $t0, GOT_D_8008C950($gp)
/* 0A90 */ lh     $t7, 0x10($s1)
/* 0A94 */ lbu    $t0, 0x0($t0)
/* 0A98 */ subu   $t1, $t7, $t0
/* 0A9C */ sh     $t1, 0x10($s1)
/* 0AA0 */ lh     $t2, 0x10($s1)
/* 0AA4 */ bgtzl  $t2, .LAD0
/* 0AA8 */ lh     $t3, 0xA0($s0)
/* 0AAC */ lw     $t9, GOT_mathRnd($gp)
/* 0AB0 */ addiu  $a0, $zero, 0x12C
/* 0AB4 */ addiu  $a1, $zero, 0x258
/* 0AB8 */ jalr   $t9
/* 0ABC */ nop
/* 0AC0 */ lw     $gp, 0x30($sp)
/* 0AC4 */ b      .LB34
/* 0AC8 */ sh     $v0, 0x10($s1)
/* 0ACC */ lh     $t3, 0xA0($s0)
.LAD0:
/* 0AD0 */ addiu  $at, $zero, 0x4
/* 0AD4 */ beq    $t3, $at, .LB34
/* 0AD8 */ nop
/* 0ADC */ lw     $at, GOT_ro($gp)
/* 0AE0 */ or     $a0, $zero, $zero
/* 0AE4 */ addiu  $a1, $zero, 0x63
/* 0AE8 */ lwc1   $f4, %lo(ro_3C)($at)
/* 0AEC */ swc1   $f4, 0x8($s1)
/* 0AF0 */ lw     $t9, GOT_mathRnd($gp)
/* 0AF4 */ jalr   $t9
/* 0AF8 */ nop
/* 0AFC */ lw     $gp, 0x30($sp)
/* 0B00 */ mtc1   $v0, $f6
/* 0B04 */ or     $a0, $s0, $zero
/* 0B08 */ lw     $at, GOT_ro($gp)
/* 0B0C */ cvt.s.w $f8, $f6
/* 0B10 */ lw     $t9, GOT_objSetAnim($gp)
/* 0B14 */ lwc1   $f10, %lo(ro_40)($at)
/* 0B18 */ addiu  $a1, $zero, 0x4
/* 0B1C */ or     $a3, $zero, $zero
/* 0B20 */ mul.s  $f16, $f8, $f10
/* 0B24 */ mfc1   $a2, $f16
/* 0B28 */ jalr   $t9
/* 0B2C */ nop
/* 0B30 */ lw     $gp, 0x30($sp)
.LB34:
/* 0B34 */ lw     $t9, GOT_vec3fDistance($gp)
/* 0B38 */ lw     $a1, 0x68($sp)
/* 0B3C */ addiu  $a0, $s0, 0x18
/* 0B40 */ jalr   $t9
/* 0B44 */ addiu  $a1, $a1, 0x18
/* 0B48 */ lw     $a0, 0xC($s1)
/* 0B4C */ lw     $gp, 0x30($sp)
/* 0B50 */ lui    $at, 0x428C
/* 0B54 */ bnel   $a0, $zero, .LBB8
/* 0B58 */ mtc1   $at, $f4
/* 0B5C */ lui    $at, 0x4248
/* 0B60 */ mtc1   $at, $f18
/* 0B64 */ nop
/* 0B68 */ c.lt.s $f0, $f18
/* 0B6C */ nop
/* 0B70 */ bc1fl  .LBF0
/* 0B74 */ lw     $ra, 0x34($sp)
/* 0B78 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0B7C */ sw     $zero, 0x10($sp)
/* 0B80 */ sw     $zero, 0x14($sp)
/* 0B84 */ lw     $t4, 0x0($t4)
/* 0B88 */ sw     $zero, 0x18($sp)
/* 0B8C */ or     $a0, $s0, $zero
/* 0B90 */ lw     $t5, 0x0($t4)
/* 0B94 */ addiu  $a1, $zero, 0x619
/* 0B98 */ addiu  $a2, $zero, 0x60
/* 0B9C */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 0BA0 */ addiu  $a3, $s1, 0xC
/* 0BA4 */ jalr   $t9
/* 0BA8 */ nop
/* 0BAC */ b      .LBEC
/* 0BB0 */ lw     $gp, 0x30($sp)
/* 0BB4 */ mtc1   $at, $f4
.LBB8:
/* 0BB8 */ nop
/* 0BBC */ c.lt.s $f4, $f0
/* 0BC0 */ nop
/* 0BC4 */ bc1fl  .LBF0
/* 0BC8 */ lw     $ra, 0x34($sp)
/* 0BCC */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0BD0 */ lw     $t8, 0x0($t8)
/* 0BD4 */ lw     $t6, 0x0($t8)
/* 0BD8 */ lw     $t9, 0x1C($t6)  # gDLL_amsfx[6]
/* 0BDC */ jalr   $t9
/* 0BE0 */ nop
/* 0BE4 */ lw     $gp, 0x30($sp)
/* 0BE8 */ sw     $zero, 0xC($s1)
.LBEC:
/* 0BEC */ lw     $ra, 0x34($sp)
.LBF0:
/* 0BF0 */ lw     $s0, 0x28($sp)
/* 0BF4 */ lw     $s1, 0x2C($sp)
/* 0BF8 */ jr     $ra
/* 0BFC */ addiu  $sp, $sp, 0x88

# state 4: throws the dust out late in the animation, then state 2
glabel MagicPlant_updateRelease
/* 0C00 */ lui    $gp, 0x0
/* 0C04 */ ori    $gp, $gp, 0x0
/* 0C08 */ nop
/* 0C0C */ addiu  $sp, $sp, -0x48
/* 0C10 */ sw     $s2, 0x2C($sp)
/* 0C14 */ sw     $s1, 0x28($sp)
/* 0C18 */ or     $s1, $a0, $zero
/* 0C1C */ or     $s2, $a2, $zero
/* 0C20 */ sw     $ra, 0x34($sp)
/* 0C24 */ sw     $gp, 0x30($sp)
/* 0C28 */ sw     $s0, 0x24($sp)
/* 0C2C */ sw     $a1, 0x4C($sp)
/* 0C30 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0C34 */ jalr   $t9
/* 0C38 */ nop
/* 0C3C */ lw     $a0, 0xC($s2)
/* 0C40 */ lw     $gp, 0x30($sp)
/* 0C44 */ or     $v1, $v0, $zero
/* 0C48 */ beql   $a0, $zero, .LC7C
/* 0C4C */ lw     $s0, 0x0($s2)
/* 0C50 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0C54 */ sw     $v0, 0x40($sp)
/* 0C58 */ lw     $t6, 0x0($t6)
/* 0C5C */ lw     $t7, 0x0($t6)
/* 0C60 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 0C64 */ jalr   $t9
/* 0C68 */ nop
/* 0C6C */ lw     $gp, 0x30($sp)
/* 0C70 */ lw     $v1, 0x40($sp)
/* 0C74 */ sw     $zero, 0xC($s2)
/* 0C78 */ lw     $s0, 0x0($s2)
.LC7C:
/* 0C7C */ beql   $s0, $zero, .LDA0
/* 0C80 */ lui    $at, 0x3F80
/* 0C84 */ lw     $t8, 0xC4($s0)
/* 0C88 */ beql   $t8, $zero, .LDA0
/* 0C8C */ lui    $at, 0x3F80
/* 0C90 */ lw     $at, GOT_ro($gp)
/* 0C94 */ lwc1   $f4, 0x98($s1)
/* 0C98 */ lwc1   $f6, %lo(ro_44)($at)
/* 0C9C */ c.le.s $f6, $f4
/* 0CA0 */ nop
/* 0CA4 */ bc1fl  .LDA0
/* 0CA8 */ lui    $at, 0x3F80
/* 0CAC */ sw     $zero, 0x0($s2)
/* 0CB0 */ sw     $zero, 0xC4($s0)
/* 0CB4 */ lw     $t9, GOT_mathRnd($gp)
/* 0CB8 */ sw     $v1, 0x40($sp)
/* 0CBC */ addiu  $a0, $zero, 0x27
/* 0CC0 */ jalr   $t9
/* 0CC4 */ addiu  $a1, $zero, 0x2C
/* 0CC8 */ mtc1   $v0, $f8
/* 0CCC */ lui    $at, 0x42C8
/* 0CD0 */ mtc1   $at, $f16
/* 0CD4 */ cvt.s.w $f10, $f8
/* 0CD8 */ lw     $gp, 0x30($sp)
/* 0CDC */ lw     $v1, 0x40($sp)
/* 0CE0 */ lw     $t9, GOT_arctan2f($gp)
/* 0CE4 */ div.s  $f18, $f10, $f16
/* 0CE8 */ swc1   $f18, 0x3C($sp)
/* 0CEC */ lwc1   $f4, 0xC($s1)
/* 0CF0 */ lwc1   $f8, 0x14($s1)
/* 0CF4 */ lwc1   $f6, 0xC($v1)
/* 0CF8 */ lwc1   $f10, 0x14($v1)
/* 0CFC */ sub.s  $f12, $f4, $f6
/* 0D00 */ jalr   $t9
/* 0D04 */ sub.s  $f14, $f8, $f10
/* 0D08 */ lw     $gp, 0x30($sp)
/* 0D0C */ addiu  $a0, $v0, -0x1000
/* 0D10 */ addiu  $a1, $v0, 0x1000
/* 0D14 */ lw     $t9, GOT_mathRnd($gp)
/* 0D18 */ jalr   $t9
/* 0D1C */ nop
/* 0D20 */ lw     $gp, 0x30($sp)
/* 0D24 */ lh     $a0, 0x0($s1)
/* 0D28 */ lw     $t9, GOT_mathSinF($gp)
/* 0D2C */ jalr   $t9
/* 0D30 */ nop
/* 0D34 */ lwc1   $f16, 0x3C($sp)
/* 0D38 */ lw     $gp, 0x30($sp)
/* 0D3C */ mul.s  $f18, $f0, $f16
/* 0D40 */ swc1   $f18, 0x24($s0)
/* 0D44 */ lw     $t9, GOT_mathCosF($gp)
/* 0D48 */ lh     $a0, 0x0($s1)
/* 0D4C */ jalr   $t9
/* 0D50 */ nop
/* 0D54 */ lwc1   $f4, 0x3C($sp)
/* 0D58 */ lw     $gp, 0x30($sp)
/* 0D5C */ or     $a0, $s1, $zero
/* 0D60 */ mul.s  $f6, $f0, $f4
/* 0D64 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0D68 */ addiu  $a1, $zero, 0x61A
/* 0D6C */ addiu  $a2, $zero, 0x7F
/* 0D70 */ or     $a3, $zero, $zero
/* 0D74 */ swc1   $f6, 0x2C($s0)
/* 0D78 */ lw     $t0, 0x0($t0)
/* 0D7C */ sw     $zero, 0x18($sp)
/* 0D80 */ sw     $zero, 0x14($sp)
/* 0D84 */ sw     $zero, 0x10($sp)
/* 0D88 */ lw     $t1, 0x0($t0)
/* 0D8C */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0D90 */ jalr   $t9
/* 0D94 */ nop
/* 0D98 */ lw     $gp, 0x30($sp)
/* 0D9C */ lui    $at, 0x3F80
.LDA0:
/* 0DA0 */ mtc1   $at, $f10
/* 0DA4 */ lwc1   $f8, 0x98($s1)
/* 0DA8 */ c.le.s $f10, $f8
/* 0DAC */ nop
/* 0DB0 */ bc1fl  .LDF0
/* 0DB4 */ lw     $ra, 0x34($sp)
/* 0DB8 */ lw     $at, GOT_ro($gp)
/* 0DBC */ addiu  $t2, $zero, 0x2
/* 0DC0 */ sb     $t2, 0x13($s2)
/* 0DC4 */ lwc1   $f16, %lo(ro_48)($at)
/* 0DC8 */ or     $a0, $s1, $zero
/* 0DCC */ addiu  $a1, $zero, 0x2
/* 0DD0 */ swc1   $f16, 0x8($s2)
/* 0DD4 */ lw     $t9, GOT_objSetAnim($gp)
/* 0DD8 */ addiu  $a2, $zero, 0x0
/* 0DDC */ or     $a3, $zero, $zero
/* 0DE0 */ jalr   $t9
/* 0DE4 */ nop
/* 0DE8 */ lw     $gp, 0x30($sp)
/* 0DEC */ lw     $ra, 0x34($sp)
.LDF0:
/* 0DF0 */ lw     $s0, 0x24($sp)
/* 0DF4 */ lw     $s1, 0x28($sp)
/* 0DF8 */ lw     $s2, 0x2C($sp)
/* 0DFC */ jr     $ra
/* 0E00 */ addiu  $sp, $sp, 0x48

# state 2: fades out after its animation, then state 3
glabel MagicPlant_updateWither
/* 0E04 */ lui    $gp, 0x0
/* 0E08 */ ori    $gp, $gp, 0x0
/* 0E0C */ nop
/* 0E10 */ addiu  $sp, $sp, -0x28
/* 0E14 */ sw     $ra, 0x1C($sp)
/* 0E18 */ sw     $gp, 0x18($sp)
/* 0E1C */ sw     $a1, 0x2C($sp)
/* 0E20 */ sw     $a2, 0x30($sp)
/* 0E24 */ lui    $at, 0x3F80
/* 0E28 */ mtc1   $at, $f6
/* 0E2C */ lwc1   $f4, 0x98($a0)
/* 0E30 */ c.le.s $f6, $f4
/* 0E34 */ nop
/* 0E38 */ bc1fl  .LEC0
/* 0E3C */ lw     $v0, 0x54($a0)
/* 0E40 */ lw     $t6, GOT_D_8008C950($gp)
/* 0E44 */ lbu    $v0, 0x36($a0)
/* 0E48 */ addiu  $t8, $zero, 0x3
/* 0E4C */ lbu    $t6, 0x0($t6)
/* 0E50 */ or     $a1, $zero, $zero
/* 0E54 */ sll    $t7, $t6, 1
/* 0E58 */ subu   $v0, $v0, $t7
/* 0E5C */ bgezl  $v0, .LEBC
/* 0E60 */ sb     $v0, 0x36($a0)
/* 0E64 */ lw     $t9, 0x30($sp)
/* 0E68 */ mtc1   $zero, $f0
/* 0E6C */ or     $a3, $zero, $zero
/* 0E70 */ sb     $t8, 0x13($t9)
/* 0E74 */ swc1   $f0, 0x4($t9)
/* 0E78 */ swc1   $f0, 0x8($t9)
/* 0E7C */ lw     $t9, GOT_objSetAnim($gp)
/* 0E80 */ mfc1   $a2, $f0
/* 0E84 */ sw     $a0, 0x28($sp)
/* 0E88 */ jalr   $t9
/* 0E8C */ sw     $zero, 0x24($sp)
/* 0E90 */ lw     $gp, 0x18($sp)
/* 0E94 */ mtc1   $zero, $f0
/* 0E98 */ lw     $a0, 0x28($sp)
/* 0E9C */ lw     $t9, GOT_objSetAnimProgress($gp)
/* 0EA0 */ mfc1   $a1, $f0
/* 0EA4 */ jalr   $t9
/* 0EA8 */ nop
/* 0EAC */ lw     $gp, 0x18($sp)
/* 0EB0 */ lw     $v0, 0x24($sp)
/* 0EB4 */ lw     $a0, 0x28($sp)
/* 0EB8 */ sb     $v0, 0x36($a0)
.LEBC:
/* 0EBC */ lw     $v0, 0x54($a0)
.LEC0:
/* 0EC0 */ lh     $t0, 0x58($v0)
/* 0EC4 */ andi   $t1, $t0, 0xFFFE
/* 0EC8 */ sh     $t1, 0x58($v0)
/* 0ECC */ lw     $ra, 0x1C($sp)
/* 0ED0 */ jr     $ra
/* 0ED4 */ addiu  $sp, $sp, 0x28

# state 3: fades in again and starts the timer for growing
glabel MagicPlant_updateReturn
/* 0ED8 */ lui    $gp, 0x0
/* 0EDC */ ori    $gp, $gp, 0x0
/* 0EE0 */ nop
/* 0EE4 */ addiu  $sp, $sp, -0x28
/* 0EE8 */ sw     $ra, 0x1C($sp)
/* 0EEC */ sw     $gp, 0x18($sp)
/* 0EF0 */ sw     $a1, 0x2C($sp)
/* 0EF4 */ or     $a3, $a0, $zero
/* 0EF8 */ lw     $t6, GOT_D_8008C950($gp)
/* 0EFC */ lbu    $v0, 0x36($a3)
/* 0F00 */ lbu    $t6, 0x0($t6)
/* 0F04 */ addu   $v0, $v0, $t6
/* 0F08 */ slti   $at, $v0, 0xFF
/* 0F0C */ bnel   $at, $zero, .LF78
/* 0F10 */ lw     $v1, 0x54($a3)
/* 0F14 */ sb     $zero, 0x13($a2)
/* 0F18 */ lw     $t7, 0x2C($sp)
/* 0F1C */ addiu  $v0, $zero, 0xFF
/* 0F20 */ lui    $at, 0x4F80
/* 0F24 */ lhu    $t8, 0x18($t7)
/* 0F28 */ lw     $a0, 0x14($t7)
/* 0F2C */ mtc1   $t8, $f4
/* 0F30 */ bgez   $t8, .LF44
/* 0F34 */ cvt.s.w $f4, $f4
/* 0F38 */ mtc1   $at, $f6
/* 0F3C */ nop
/* 0F40 */ add.s  $f4, $f4, $f6
.LF44:
/* 0F44 */ lw     $t9, GOT_gDLL_gameplay($gp)
/* 0F48 */ sw     $v0, 0x24($sp)
/* 0F4C */ sw     $a3, 0x28($sp)
/* 0F50 */ lw     $t9, 0x0($t9)
/* 0F54 */ mfc1   $a1, $f4
/* 0F58 */ lw     $t0, 0x0($t9)
/* 0F5C */ lw     $t9, 0x64($t0)  # gDLL_gameplay[24]
/* 0F60 */ jalr   $t9
/* 0F64 */ nop
/* 0F68 */ lw     $gp, 0x18($sp)
/* 0F6C */ lw     $v0, 0x24($sp)
/* 0F70 */ lw     $a3, 0x28($sp)
/* 0F74 */ lw     $v1, 0x54($a3)
.LF78:
/* 0F78 */ sb     $v0, 0x36($a3)
/* 0F7C */ lh     $t1, 0x58($v1)
/* 0F80 */ ori    $t2, $t1, 0x1
/* 0F84 */ sh     $t2, 0x58($v1)
/* 0F88 */ lw     $ra, 0x1C($sp)
/* 0F8C */ jr     $ra
/* 0F90 */ addiu  $sp, $sp, 0x28

# part of the growing time that has passed, 0 to 1
glabel MagicPlant_getGrowth
/* 0F94 */ lui    $gp, 0x0
/* 0F98 */ ori    $gp, $gp, 0x0
/* 0F9C */ nop
/* 0FA0 */ addiu  $sp, $sp, -0x20
/* 0FA4 */ sw     $ra, 0x1C($sp)
/* 0FA8 */ sw     $gp, 0x18($sp)
/* 0FAC */ sw     $a0, 0x20($sp)
/* 0FB0 */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 0FB4 */ lw     $t6, 0x20($sp)
/* 0FB8 */ lw     $t7, 0x0($t7)
/* 0FBC */ lw     $a0, 0x14($t6)
/* 0FC0 */ lw     $t8, 0x0($t7)
/* 0FC4 */ lw     $t9, 0x6C($t8)  # gDLL_gameplay[26]
/* 0FC8 */ jalr   $t9
/* 0FCC */ nop
/* 0FD0 */ lw     $t0, 0x20($sp)
/* 0FD4 */ lw     $gp, 0x18($sp)
/* 0FD8 */ lw     $ra, 0x1C($sp)
/* 0FDC */ lhu    $v0, 0x18($t0)
/* 0FE0 */ slti   $at, $v0, 0x64
/* 0FE4 */ beql   $at, $zero, .LFF4
/* 0FE8 */ mtc1   $v0, $f4
/* 0FEC */ addiu  $v0, $zero, 0x64
/* 0FF0 */ mtc1   $v0, $f4
.LFF4:
/* 0FF4 */ lui    $at, 0x3F80
/* 0FF8 */ mtc1   $at, $f14
/* 0FFC */ cvt.s.w $f6, $f4
/* 1000 */ div.s  $f12, $f0, $f6
/* 1004 */ c.lt.s $f14, $f12
/* 1008 */ mov.s  $f2, $f12
/* 100C */ bc1fl  .L1020
/* 1010 */ mtc1   $zero, $f16
/* 1014 */ b      .L1038
/* 1018 */ mov.s  $f2, $f14
/* 101C */ mtc1   $zero, $f16
.L1020:
/* 1020 */ nop
/* 1024 */ c.lt.s $f12, $f16
/* 1028 */ nop
/* 102C */ bc1fl  .L103C
/* 1030 */ sub.s  $f2, $f14, $f2
/* 1034 */ mov.s  $f2, $f16
.L1038:
/* 1038 */ sub.s  $f2, $f14, $f2
.L103C:
/* 103C */ mov.s  $f0, $f2
/* 1040 */ jr     $ra
/* 1044 */ addiu  $sp, $sp, 0x20
/* 1048 */ nop
/* 104C */ nop

dll_rodata
ro_0:
    .asciz "MAGICPLANT: modelno error\n"
    .balign 4
jtbl_1C:
    .gpword .L230
    .gpword .L250
    .gpword .L290
    .gpword .L2B0
    .gpword .L270
ro_30:
    .word 0x3CF5C28F  # 0.03f
ro_34:
    .word 0x3BA3D70A  # 0.005f
ro_38:
    .word 0x3C23D70A  # 0.01f
ro_3C:
    .word 0x3BA3D70A  # 0.005f
ro_40:
    .word 0x3C23D70A  # 0.01f
ro_44:
    .word 0x3F4CCCCD  # 0.8f
ro_48:
    .word 0x3B83126F  # 0.004f
    .word 0x00000000

dll_data
data_0:
    .word 0x02C402CD
    .word 0x02CE02CF
data_8:
    .word 0xC2200000  # -40f
    .word 0xC20C0000  # -35f
    .word 0xC1F00000  # -30f
    .word 0xC1C80000  # -25f
data_18:
    .word 0x00000008
    .word 0x000000FF
    .word 0x000000FF
    .word 0x00000078
    .word 0x00000000
    .word 0x00000000
