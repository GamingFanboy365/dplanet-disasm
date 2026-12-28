# DLL 287 (id 0x804E): WCTemplePressur (objects: WCTemplePressur, DIM2PuzzlePad, VFP_PuzzlePad, DFP_PuzzlePad, DR_PressurePad)
# text 0x820, rodata 0x40, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   WCTemplePressur_ctor
dll_dtor   WCTemplePressur_dtor
dll_export WCTemplePressur_setup  # 0
dll_export WCTemplePressur_control  # 1
dll_export WCTemplePressur_update  # 2
dll_export WCTemplePressur_print  # 3
dll_export WCTemplePressur_free  # 4
dll_export WCTemplePressur_getModelFlags  # 5
dll_export WCTemplePressur_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objAddObjectType, 0x14
got_import D_8008C958, 0x18
got_import bitTableSet, 0x1C
got_import gDLL_amsfx, 0x20
got_import objGetPlayer, 0x24
got_import objGetSidekick, 0x28
got_import vec3fDistanceSquared, 0x2C
got_import objDrawModel, 0x30
got_import objFreeObjectType, 0x34
dll_gp_relocs
    .word WCTemplePressur_setup
    .word WCTemplePressur_control
    .word WCTemplePressur_print
    .word WCTemplePressur_free
    .word WCTemplePressur_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel WCTemplePressur_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WCTemplePressur_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WCTemplePressur_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ lbu    $t6, 0x18($a1)
/* 0040 */ lhu    $t8, 0xB0($a2)
/* 0044 */ lw     $t2, 0x50($a2)
/* 0048 */ sll    $t7, $t6, 8
/* 004C */ ori    $t9, $t8, 0x6000
/* 0050 */ sh     $t7, 0x0($a2)
/* 0054 */ sh     $t9, 0xB0($a2)
/* 0058 */ lbu    $t0, 0x19($a1)
/* 005C */ lw     $a3, 0xB8($a2)
/* 0060 */ sb     $t0, 0xAD($a2)
/* 0064 */ lb     $t1, 0xAD($a2)
/* 0068 */ lb     $t3, 0x5D($t2)
/* 006C */ slt    $at, $t1, $t3
/* 0070 */ bnez   $at, .L7C
/* 0074 */ nop
/* 0078 */ sb     $zero, 0xAD($a2)
.L7C:
/* 007C */ lw     $t9, GOT_bitTableGet($gp)
/* 0080 */ lh     $a0, 0x1A($a1)
/* 0084 */ sw     $a3, 0x24($sp)
/* 0088 */ sw     $a2, 0x28($sp)
/* 008C */ jalr   $t9
/* 0090 */ sw     $a1, 0x2C($sp)
/* 0094 */ lw     $gp, 0x18($sp)
/* 0098 */ lw     $a1, 0x2C($sp)
/* 009C */ lw     $a2, 0x28($sp)
/* 00A0 */ beqz   $v0, .LDC
/* 00A4 */ lw     $a3, 0x24($sp)
/* 00A8 */ lbu    $t4, 0x1C($a1)
/* 00AC */ lwc1   $f4, 0xC($a1)
/* 00B0 */ lui    $at, 0x4F80
/* 00B4 */ mtc1   $t4, $f6
/* 00B8 */ bgez   $t4, .LCC
/* 00BC */ cvt.s.w $f8, $f6
/* 00C0 */ mtc1   $at, $f10
/* 00C4 */ nop
/* 00C8 */ add.s  $f8, $f8, $f10
.LCC:
/* 00CC */ sub.s  $f16, $f4, $f8
/* 00D0 */ addiu  $t5, $zero, 0x1E
/* 00D4 */ swc1   $f16, 0x10($a2)
/* 00D8 */ sb     $t5, 0x4($a3)
.LDC:
/* 00DC */ lw     $t9, GOT_objAddObjectType($gp)
/* 00E0 */ or     $a0, $a2, $zero
/* 00E4 */ addiu  $a1, $zero, 0x33
/* 00E8 */ sw     $a2, 0x28($sp)
/* 00EC */ jalr   $t9
/* 00F0 */ sw     $a3, 0x24($sp)
/* 00F4 */ lw     $a3, 0x24($sp)
/* 00F8 */ lw     $gp, 0x18($sp)
/* 00FC */ lw     $a2, 0x28($sp)
/* 0100 */ addiu  $v1, $zero, 0x2
/* 0104 */ addiu  $a0, $zero, 0xA
/* 0108 */ sw     $zero, 0xC($a3)
/* 010C */ sw     $zero, 0x8($a3)
/* 0110 */ addiu  $v0, $a3, 0x8
.L114:
/* 0114 */ addiu  $v1, $v1, 0x4
/* 0118 */ sw     $zero, 0x8($v0)
/* 011C */ sw     $zero, 0xC($v0)
/* 0120 */ sw     $zero, 0x10($v0)
/* 0124 */ sw     $zero, 0x14($v0)
/* 0128 */ bne    $v1, $a0, .L114
/* 012C */ addiu  $v0, $v0, 0x10
/* 0130 */ lw     $t6, GOT_text($gp)
/* 0134 */ addiu  $t6, $t6, %lo(WCTemplePressur_seqCallback)
/* 0138 */ sw     $t6, 0xBC($a2)
/* 013C */ lw     $ra, 0x1C($sp)
/* 0140 */ jr     $ra
/* 0144 */ addiu  $sp, $sp, 0x28

# export 1
glabel WCTemplePressur_control
/* 0148 */ lui    $gp, 0x0
/* 014C */ ori    $gp, $gp, 0x0
/* 0150 */ nop
/* 0154 */ addiu  $sp, $sp, -0x68
/* 0158 */ sw     $s0, 0x28($sp)
/* 015C */ or     $s0, $a0, $zero
/* 0160 */ sw     $ra, 0x34($sp)
/* 0164 */ sw     $gp, 0x30($sp)
/* 0168 */ sw     $s1, 0x2C($sp)
/* 016C */ lw     $t6, 0xB8($s0)
/* 0170 */ lw     $s1, 0x4C($s0)
/* 0174 */ sw     $t6, 0x4C($sp)
/* 0178 */ lh     $a1, 0x20($s1)
/* 017C */ blezl  $a1, .L1A0
/* 0180 */ lw     $t7, 0x4C($sp)
/* 0184 */ lw     $t9, GOT_bitTableGet($gp)
/* 0188 */ or     $a0, $a1, $zero
/* 018C */ jalr   $t9
/* 0190 */ nop
/* 0194 */ beqz   $v0, .L510
/* 0198 */ lw     $gp, 0x30($sp)
/* 019C */ lw     $t7, 0x4C($sp)
.L1A0:
/* 01A0 */ lb     $t8, 0x4($t7)
/* 01A4 */ addiu  $t9, $t8, -0x1
/* 01A8 */ bgez   $t9, .L1B4
/* 01AC */ sb     $t9, 0x4($t7)
/* 01B0 */ sb     $zero, 0x4($t7)
.L1B4:
/* 01B4 */ lw     $v1, 0x58($s0)
/* 01B8 */ lb     $a0, 0x10F($v1)
/* 01BC */ blez   $a0, .L250
/* 01C0 */ nop
/* 01C4 */ blez   $a0, .L250
/* 01C8 */ or     $a2, $zero, $zero
/* 01CC */ or     $v0, $zero, $zero
.L1D0:
/* 01D0 */ addu   $t0, $v1, $v0
/* 01D4 */ lw     $a1, 0x100($t0)
/* 01D8 */ lbu    $t1, 0x1D($s1)
/* 01DC */ lwc1   $f6, 0x10($s0)
/* 01E0 */ lwc1   $f4, 0x10($a1)
/* 01E4 */ mtc1   $t1, $f8
/* 01E8 */ lui    $at, 0x4F80
/* 01EC */ sub.s  $f0, $f4, $f6
/* 01F0 */ bgez   $t1, .L204
/* 01F4 */ cvt.s.w $f10, $f8
/* 01F8 */ mtc1   $at, $f16
/* 01FC */ nop
/* 0200 */ add.s  $f10, $f10, $f16
.L204:
/* 0204 */ c.lt.s $f10, $f0
/* 0208 */ nop
/* 020C */ bc1fl  .L244
/* 0210 */ addiu  $a2, $a2, 0x1
/* 0214 */ lw     $t9, GOT_text($gp)
/* 0218 */ or     $a0, $s0, $zero
/* 021C */ sw     $v0, 0x38($sp)
/* 0220 */ addiu  $t9, $t9, %lo(WCTemplePressur_addObject)
/* 0224 */ jalr   $t9
/* 0228 */ sw     $a2, 0x44($sp)
/* 022C */ lw     $v1, 0x58($s0)
/* 0230 */ lw     $gp, 0x30($sp)
/* 0234 */ lw     $v0, 0x38($sp)
/* 0238 */ lw     $a2, 0x44($sp)
/* 023C */ lb     $a0, 0x10F($v1)
/* 0240 */ addiu  $a2, $a2, 0x1
.L244:
/* 0244 */ slt    $at, $a2, $a0
/* 0248 */ bnez   $at, .L1D0
/* 024C */ addiu  $v0, $v0, 0x4
.L250:
/* 0250 */ lw     $t9, GOT_text($gp)
/* 0254 */ or     $a0, $s0, $zero
/* 0258 */ addiu  $t9, $t9, %lo(WCTemplePressur_isPressed)
/* 025C */ jalr   $t9
/* 0260 */ nop
/* 0264 */ beqz   $v0, .L278
/* 0268 */ lw     $gp, 0x30($sp)
/* 026C */ lw     $t3, 0x4C($sp)
/* 0270 */ addiu  $t2, $zero, 0x5
/* 0274 */ sb     $t2, 0x4($t3)
.L278:
/* 0278 */ lw     $t4, 0x4C($sp)
/* 027C */ or     $v0, $zero, $zero
/* 0280 */ lui    $at, 0x3E00
/* 0284 */ lb     $t5, 0x4($t4)
/* 0288 */ beql   $t5, $zero, .L380
/* 028C */ mtc1   $at, $f18
/* 0290 */ lbu    $t6, 0x1C($s1)
/* 0294 */ lwc1   $f18, 0xC($s1)
/* 0298 */ lui    $at, 0x4F80
/* 029C */ mtc1   $t6, $f4
/* 02A0 */ bgez   $t6, .L2B4
/* 02A4 */ cvt.s.w $f6, $f4
/* 02A8 */ mtc1   $at, $f8
/* 02AC */ nop
/* 02B0 */ add.s  $f6, $f6, $f8
.L2B4:
/* 02B4 */ sub.s  $f0, $f18, $f6
/* 02B8 */ lwc1   $f2, 0x10($s0)
/* 02BC */ lui    $at, 0x3E00
/* 02C0 */ c.lt.s $f2, $f0
/* 02C4 */ nop
/* 02C8 */ bc1fl  .L328
/* 02CC */ mtc1   $at, $f6
/* 02D0 */ lui    $at, 0x3E80
/* 02D4 */ mtc1   $at, $f16
/* 02D8 */ lw     $at, GOT_D_8008C958($gp)
/* 02DC */ lwc1   $f10, 0x0($at)
/* 02E0 */ mul.s  $f4, $f16, $f10
/* 02E4 */ add.s  $f8, $f2, $f4
/* 02E8 */ swc1   $f8, 0x10($s0)
/* 02EC */ lwc1   $f18, 0x10($s0)
/* 02F0 */ c.lt.s $f0, $f18
/* 02F4 */ nop
/* 02F8 */ bc1f   .L304
/* 02FC */ nop
/* 0300 */ swc1   $f0, 0x10($s0)
.L304:
/* 0304 */ lw     $t9, GOT_bitTableSet($gp)
/* 0308 */ lh     $a0, 0x1A($s1)
/* 030C */ sb     $v0, 0x4B($sp)
/* 0310 */ jalr   $t9
/* 0314 */ addiu  $a1, $zero, 0x1
/* 0318 */ lw     $gp, 0x30($sp)
/* 031C */ b      .L3D8
/* 0320 */ lb     $v0, 0x4B($sp)
/* 0324 */ mtc1   $at, $f6
.L328:
/* 0328 */ lw     $at, GOT_D_8008C958($gp)
/* 032C */ lwc1   $f16, 0x0($at)
/* 0330 */ mul.s  $f10, $f6, $f16
/* 0334 */ sub.s  $f4, $f2, $f10
/* 0338 */ swc1   $f4, 0x10($s0)
/* 033C */ lwc1   $f8, 0x10($s0)
/* 0340 */ c.lt.s $f8, $f0
/* 0344 */ nop
/* 0348 */ bc1f   .L374
/* 034C */ nop
/* 0350 */ swc1   $f0, 0x10($s0)
/* 0354 */ lw     $t9, GOT_bitTableSet($gp)
/* 0358 */ lh     $a0, 0x1A($s1)
/* 035C */ sb     $v0, 0x4B($sp)
/* 0360 */ jalr   $t9
/* 0364 */ addiu  $a1, $zero, 0x1
/* 0368 */ lw     $gp, 0x30($sp)
/* 036C */ b      .L3D8
/* 0370 */ lb     $v0, 0x4B($sp)
.L374:
/* 0374 */ b      .L3D8
/* 0378 */ addiu  $v0, $zero, 0x1
/* 037C */ mtc1   $at, $f18
.L380:
/* 0380 */ lw     $at, GOT_D_8008C958($gp)
/* 0384 */ lwc1   $f10, 0x10($s0)
/* 0388 */ lwc1   $f6, 0x0($at)
/* 038C */ mul.s  $f16, $f18, $f6
/* 0390 */ add.s  $f4, $f10, $f16
/* 0394 */ swc1   $f4, 0x10($s0)
/* 0398 */ lwc1   $f8, 0x10($s0)
/* 039C */ lwc1   $f0, 0xC($s1)
/* 03A0 */ c.lt.s $f0, $f8
/* 03A4 */ nop
/* 03A8 */ bc1fl  .L3D8
/* 03AC */ addiu  $v0, $zero, 0x1
/* 03B0 */ swc1   $f0, 0x10($s0)
/* 03B4 */ lw     $t9, GOT_bitTableSet($gp)
/* 03B8 */ lh     $a0, 0x1A($s1)
/* 03BC */ sb     $v0, 0x4B($sp)
/* 03C0 */ jalr   $t9
/* 03C4 */ or     $a1, $zero, $zero
/* 03C8 */ lw     $gp, 0x30($sp)
/* 03CC */ b      .L3D8
/* 03D0 */ lb     $v0, 0x4B($sp)
/* 03D4 */ addiu  $v0, $zero, 0x1
.L3D8:
/* 03D8 */ beqz   $v0, .L42C
/* 03DC */ lw     $t1, 0x4C($sp)
/* 03E0 */ lw     $t8, 0x4C($sp)
/* 03E4 */ lw     $t9, 0x0($t8)
/* 03E8 */ bnez   $t9, .L45C
/* 03EC */ nop
/* 03F0 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 03F4 */ sw     $zero, 0x10($sp)
/* 03F8 */ sw     $zero, 0x14($sp)
/* 03FC */ lw     $t7, 0x0($t7)
/* 0400 */ sw     $zero, 0x18($sp)
/* 0404 */ or     $a0, $s0, $zero
/* 0408 */ lw     $t0, 0x0($t7)
/* 040C */ addiu  $a1, $zero, 0x1E1
/* 0410 */ addiu  $a2, $zero, 0x7F
/* 0414 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0418 */ or     $a3, $t8, $zero
/* 041C */ jalr   $t9
/* 0420 */ nop
/* 0424 */ b      .L45C
/* 0428 */ lw     $gp, 0x30($sp)
.L42C:
/* 042C */ lw     $a0, 0x0($t1)
/* 0430 */ beqz   $a0, .L45C
/* 0434 */ nop
/* 0438 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 043C */ lw     $t2, 0x0($t2)
/* 0440 */ lw     $t3, 0x0($t2)
/* 0444 */ lw     $t9, 0x1C($t3)  # gDLL_amsfx[6]
/* 0448 */ jalr   $t9
/* 044C */ nop
/* 0450 */ lw     $t4, 0x4C($sp)
/* 0454 */ lw     $gp, 0x30($sp)
/* 0458 */ sw     $zero, 0x0($t4)
.L45C:
/* 045C */ lw     $t9, GOT_bitTableGet($gp)
/* 0460 */ lh     $a0, 0x1A($s1)
/* 0464 */ jalr   $t9
/* 0468 */ nop
/* 046C */ bnez   $v0, .L510
/* 0470 */ lw     $gp, 0x30($sp)
/* 0474 */ lbu    $t5, 0x1E($s1)
/* 0478 */ beql   $t5, $zero, .L514
/* 047C */ lw     $ra, 0x34($sp)
/* 0480 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0484 */ jalr   $t9
/* 0488 */ nop
/* 048C */ lw     $gp, 0x30($sp)
/* 0490 */ sw     $v0, 0x5C($sp)
/* 0494 */ lw     $t9, GOT_objGetSidekick($gp)
/* 0498 */ jalr   $t9
/* 049C */ nop
/* 04A0 */ beqz   $v0, .L510
/* 04A4 */ lw     $gp, 0x30($sp)
/* 04A8 */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 04AC */ lw     $a1, 0x5C($sp)
/* 04B0 */ addiu  $a0, $s0, 0x18
/* 04B4 */ sw     $v0, 0x60($sp)
/* 04B8 */ jalr   $t9
/* 04BC */ addiu  $a1, $a1, 0x18
/* 04C0 */ lbu    $v0, 0x1E($s1)
/* 04C4 */ lw     $gp, 0x30($sp)
/* 04C8 */ lw     $a2, 0x60($sp)
/* 04CC */ multu  $v0, $v0
/* 04D0 */ mflo   $t6
/* 04D4 */ mtc1   $t6, $f18
/* 04D8 */ nop
/* 04DC */ cvt.s.w $f6, $f18
/* 04E0 */ c.le.s $f0, $f6
/* 04E4 */ nop
/* 04E8 */ bc1fl  .L514
/* 04EC */ lw     $ra, 0x34($sp)
/* 04F0 */ lw     $t8, 0x68($a2)
/* 04F4 */ or     $a0, $a2, $zero
/* 04F8 */ addiu  $a1, $zero, 0x3
/* 04FC */ lw     $t7, 0x0($t8)
/* 0500 */ lw     $t9, 0x3C($t7)
/* 0504 */ jalr   $t9
/* 0508 */ nop
/* 050C */ lw     $gp, 0x30($sp)
.L510:
/* 0510 */ lw     $ra, 0x34($sp)
.L514:
/* 0514 */ lw     $s0, 0x28($sp)
/* 0518 */ lw     $s1, 0x2C($sp)
/* 051C */ jr     $ra
/* 0520 */ addiu  $sp, $sp, 0x68

# export 2
glabel WCTemplePressur_update
/* 0524 */ sw     $a0, 0x0($sp)
/* 0528 */ jr     $ra
/* 052C */ nop

# export 3
glabel WCTemplePressur_print
/* 0530 */ lui    $gp, 0x0
/* 0534 */ ori    $gp, $gp, 0x0
/* 0538 */ nop
/* 053C */ addiu  $sp, $sp, -0x28
/* 0540 */ sw     $ra, 0x24($sp)
/* 0544 */ sw     $gp, 0x20($sp)
/* 0548 */ lb     $t6, 0x3F($sp)
/* 054C */ lw     $t7, 0x38($sp)
/* 0550 */ lui    $at, 0x3F80
/* 0554 */ beql   $t6, $zero, .L578
/* 0558 */ lw     $ra, 0x24($sp)
/* 055C */ lw     $t9, GOT_objDrawModel($gp)
/* 0560 */ mtc1   $at, $f18
/* 0564 */ sw     $t7, 0x10($sp)
/* 0568 */ jalr   $t9
/* 056C */ swc1   $f18, 0x14($sp)
/* 0570 */ lw     $gp, 0x20($sp)
/* 0574 */ lw     $ra, 0x24($sp)
.L578:
/* 0578 */ addiu  $sp, $sp, 0x28
/* 057C */ jr     $ra
/* 0580 */ nop

# export 4
glabel WCTemplePressur_free
/* 0584 */ lui    $gp, 0x0
/* 0588 */ ori    $gp, $gp, 0x0
/* 058C */ nop
/* 0590 */ addiu  $sp, $sp, -0x20
/* 0594 */ sw     $ra, 0x1C($sp)
/* 0598 */ sw     $gp, 0x18($sp)
/* 059C */ sw     $a1, 0x24($sp)
/* 05A0 */ or     $a2, $a0, $zero
/* 05A4 */ lw     $v0, 0xB8($a2)
/* 05A8 */ lw     $a1, 0x0($v0)
/* 05AC */ beqz   $a1, .L5DC
/* 05B0 */ nop
/* 05B4 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 05B8 */ sw     $a2, 0x20($sp)
/* 05BC */ or     $a0, $a1, $zero
/* 05C0 */ lw     $t6, 0x0($t6)
/* 05C4 */ lw     $t7, 0x0($t6)
/* 05C8 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 05CC */ jalr   $t9
/* 05D0 */ nop
/* 05D4 */ lw     $gp, 0x18($sp)
/* 05D8 */ lw     $a2, 0x20($sp)
.L5DC:
/* 05DC */ lw     $t9, GOT_objFreeObjectType($gp)
/* 05E0 */ or     $a0, $a2, $zero
/* 05E4 */ addiu  $a1, $zero, 0x33
/* 05E8 */ jalr   $t9
/* 05EC */ nop
/* 05F0 */ lw     $gp, 0x18($sp)
/* 05F4 */ lw     $ra, 0x1C($sp)
/* 05F8 */ addiu  $sp, $sp, 0x20
/* 05FC */ jr     $ra
/* 0600 */ nop

# export 5
glabel WCTemplePressur_getModelFlags
/* 0604 */ sw     $a0, 0x0($sp)
/* 0608 */ or     $v0, $zero, $zero
/* 060C */ jr     $ra
/* 0610 */ nop

# export 6
glabel WCTemplePressur_getStateSize
/* 0614 */ sw     $a0, 0x0($sp)
/* 0618 */ sw     $a1, 0x4($sp)
/* 061C */ addiu  $v0, $zero, 0x80
/* 0620 */ jr     $ra
/* 0624 */ nop

# remembers an object standing on the plate and its place
glabel WCTemplePressur_addObject
/* 0628 */ lw     $v0, 0xB8($a0)
/* 062C */ or     $v1, $zero, $zero
/* 0630 */ lw     $t6, 0x8($v0)
/* 0634 */ beql   $t6, $zero, .L66C
/* 0638 */ sll    $t1, $v1, 2
/* 063C */ addiu  $v1, $v1, 0x1
.L640:
/* 0640 */ andi   $t7, $v1, 0xFF
/* 0644 */ sll    $t8, $t7, 2
/* 0648 */ addu   $t9, $v0, $t8
/* 064C */ lw     $t0, 0x8($t9)
/* 0650 */ or     $v1, $t7, $zero
/* 0654 */ addiu  $a0, $zero, 0x9
/* 0658 */ bnel   $t0, $zero, .L640
/* 065C */ addiu  $v1, $v1, 0x1
/* 0660 */ beql   $a0, $t7, .L640
/* 0664 */ addiu  $v1, $v1, 0x1
/* 0668 */ sll    $t1, $v1, 2
.L66C:
/* 066C */ addu   $t2, $v0, $t1
/* 0670 */ sw     $a1, 0x8($t2)
/* 0674 */ lwc1   $f4, 0xC($a1)
/* 0678 */ sll    $t3, $v1, 3
/* 067C */ addu   $a0, $v0, $t3
/* 0680 */ swc1   $f4, 0x30($a0)
/* 0684 */ lwc1   $f6, 0x14($a1)
/* 0688 */ swc1   $f6, 0x34($a0)
/* 068C */ jr     $ra
/* 0690 */ nop

# does a remembered object still stand in its place? forgets the others
glabel WCTemplePressur_isPressed
/* 0694 */ lw     $v0, 0xB8($a0)
/* 0698 */ or     $v1, $zero, $zero
/* 069C */ or     $a1, $zero, $zero
.L6A0:
/* 06A0 */ sll    $t6, $a1, 2
/* 06A4 */ addu   $a0, $v0, $t6
/* 06A8 */ lw     $a2, 0x8($a0)
/* 06AC */ sll    $t7, $a1, 3
/* 06B0 */ addu   $a3, $v0, $t7
/* 06B4 */ beql   $a2, $zero, .L6FC
/* 06B8 */ addiu  $a1, $a1, 0x1
/* 06BC */ lwc1   $f4, 0x30($a3)
/* 06C0 */ lwc1   $f6, 0xC($a2)
/* 06C4 */ c.eq.s $f4, $f6
/* 06C8 */ nop
/* 06CC */ bc1fl  .L6F8
/* 06D0 */ sw     $zero, 0x8($a0)
/* 06D4 */ lwc1   $f8, 0x34($a3)
/* 06D8 */ lwc1   $f10, 0x14($a2)
/* 06DC */ c.eq.s $f8, $f10
/* 06E0 */ nop
/* 06E4 */ bc1fl  .L6F8
/* 06E8 */ sw     $zero, 0x8($a0)
/* 06EC */ b      .L6F8
/* 06F0 */ addiu  $v1, $zero, 0x1
/* 06F4 */ sw     $zero, 0x8($a0)
.L6F8:
/* 06F8 */ addiu  $a1, $a1, 0x1
.L6FC:
/* 06FC */ andi   $t8, $a1, 0xFF
/* 0700 */ slti   $at, $t8, 0xA
/* 0704 */ bnez   $at, .L6A0
/* 0708 */ or     $a1, $t8, $zero
/* 070C */ or     $v0, $v1, $zero
/* 0710 */ jr     $ra
/* 0714 */ nop

# command 1 updates the remembered places, command 2 resets place and bit
glabel WCTemplePressur_seqCallback
/* 0718 */ lui    $gp, 0x0
/* 071C */ ori    $gp, $gp, 0x0
/* 0720 */ nop
/* 0724 */ addiu  $sp, $sp, -0x20
/* 0728 */ sw     $s0, 0x14($sp)
/* 072C */ or     $s0, $a0, $zero
/* 0730 */ sw     $ra, 0x1C($sp)
/* 0734 */ sw     $gp, 0x18($sp)
/* 0738 */ sw     $a1, 0x24($sp)
/* 073C */ sw     $a3, 0x2C($sp)
/* 0740 */ lbu    $v1, 0x8D($a2)
/* 0744 */ addiu  $at, $zero, 0x1
/* 0748 */ lw     $a3, 0xB8($s0)
/* 074C */ bne    $v1, $at, .L7A4
/* 0750 */ lw     $v0, 0x4C($s0)
/* 0754 */ or     $v1, $zero, $zero
.L758:
/* 0758 */ sll    $t6, $v1, 2
/* 075C */ addu   $a0, $a3, $t6
/* 0760 */ lw     $a1, 0x8($a0)
/* 0764 */ beql   $a1, $zero, .L78C
/* 0768 */ addiu  $v1, $v1, 0x1
/* 076C */ lwc1   $f4, 0xC($a1)
/* 0770 */ sll    $t7, $v1, 3
/* 0774 */ addu   $v0, $a3, $t7
/* 0778 */ swc1   $f4, 0x30($v0)
/* 077C */ lw     $t8, 0x8($a0)
/* 0780 */ lwc1   $f6, 0x14($t8)
/* 0784 */ swc1   $f6, 0x34($v0)
/* 0788 */ addiu  $v1, $v1, 0x1
.L78C:
/* 078C */ andi   $t9, $v1, 0xFF
/* 0790 */ slti   $at, $t9, 0xA
/* 0794 */ bnez   $at, .L758
/* 0798 */ or     $v1, $t9, $zero
/* 079C */ b      .L800
/* 07A0 */ sb     $zero, 0x8D($a2)
.L7A4:
/* 07A4 */ addiu  $at, $zero, 0x2
/* 07A8 */ bne    $v1, $at, .L800
/* 07AC */ or     $v1, $zero, $zero
.L7B0:
/* 07B0 */ addiu  $v1, $v1, 0x1
/* 07B4 */ andi   $t0, $v1, 0xFF
/* 07B8 */ slti   $at, $t0, 0xA
/* 07BC */ bnez   $at, .L7B0
/* 07C0 */ or     $v1, $t0, $zero
/* 07C4 */ lwc1   $f8, 0x8($v0)
/* 07C8 */ or     $a1, $zero, $zero
/* 07CC */ swc1   $f8, 0x14($s0)
/* 07D0 */ lwc1   $f10, 0xC($v0)
/* 07D4 */ swc1   $f10, 0x10($s0)
/* 07D8 */ lwc1   $f16, 0x10($v0)
/* 07DC */ swc1   $f16, 0x14($s0)
/* 07E0 */ lw     $t9, GOT_bitTableSet($gp)
/* 07E4 */ lh     $a0, 0x1A($v0)
/* 07E8 */ sw     $a2, 0x28($sp)
/* 07EC */ jalr   $t9
/* 07F0 */ nop
/* 07F4 */ lw     $a2, 0x28($sp)
/* 07F8 */ lw     $gp, 0x18($sp)
/* 07FC */ sb     $zero, 0x8D($a2)
.L800:
/* 0800 */ or     $v0, $zero, $zero
/* 0804 */ lw     $ra, 0x1C($sp)
/* 0808 */ lw     $s0, 0x14($sp)
/* 080C */ addiu  $sp, $sp, 0x20
/* 0810 */ jr     $ra
/* 0814 */ nop
/* 0818 */ nop
/* 081C */ nop

dll_rodata
ro_0:
    .asciz "PRESSURESWITCH.c: modelno out of range romdefno=%d\n"
    .balign 4
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
