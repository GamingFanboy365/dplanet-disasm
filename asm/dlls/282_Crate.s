# DLL 282 (id 0x8049): Crate (objects: Crate, BigCrate)
# text 0x7E0, rodata 0x0, data 0x20, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   Crate_ctor
dll_dtor   Crate_dtor
dll_export Crate_setup  # 0
dll_export Crate_control  # 1
dll_export Crate_update  # 2
dll_export Crate_print  # 3
dll_export Crate_free  # 4
dll_export Crate_getModelFlags  # 5
dll_export Crate_getStateSize  # 6
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import dllLoadActual, 0x14
got_import gDLL_gameplay, 0x18
got_import objGetHitAt, 0x1C
got_import gDLL_amsfx, 0x20
got_import objSetModelNo, 0x24
got_import D_80092A70, 0x28
got_import D_80092A74, 0x2C
got_import bitTableSet, 0x30
got_import objNewPlacement, 0x34
got_import objSetupObject, 0x38
got_import objGetNearestType, 0x3C
got_import D_8008C958, 0x40
got_import objSetNextColour, 0x44
got_import objDrawModel, 0x48
got_import gDLL_modgfx, 0x4C
got_import dllFree, 0x50
got_import objFreeObjectType, 0x54
dll_gp_relocs
    .word Crate_setup
    .word Crate_control
    .word Crate_print
    .word Crate_free
dll_data_relocs
dll_got_end

dll_text

glabel Crate_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel Crate_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel Crate_setup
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
/* 0054 */ addiu  $a1, $zero, 0x3F
/* 0058 */ lw     $t6, 0x2C($sp)
/* 005C */ lhu    $t9, 0xB0($s0)
/* 0060 */ lw     $gp, 0x20($sp)
/* 0064 */ lb     $t7, 0x18($t6)
/* 0068 */ ori    $t0, $t9, 0x2000
/* 006C */ sh     $t0, 0xB0($s0)
/* 0070 */ sll    $t8, $t7, 8
/* 0074 */ sh     $t8, 0x0($s0)
/* 0078 */ lw     $t9, GOT_dllLoadActual($gp)
/* 007C */ addiu  $a0, $zero, 0x1003
/* 0080 */ addiu  $a1, $zero, 0x1
/* 0084 */ jalr   $t9
/* 0088 */ or     $a2, $zero, $zero
/* 008C */ lw     $gp, 0x20($sp)
/* 0090 */ addiu  $a0, $zero, 0x1002
/* 0094 */ addiu  $a1, $zero, 0x1
/* 0098 */ lw     $t9, GOT_dllLoadActual($gp)
/* 009C */ lw     $at, GOT_data($gp)
/* 00A0 */ or     $a2, $zero, $zero
/* 00A4 */ jalr   $t9
/* 00A8 */ sw     $v0, %lo(data_0)($at)
/* 00AC */ lw     $gp, 0x20($sp)
/* 00B0 */ lw     $at, GOT_data($gp)
/* 00B4 */ sw     $v0, %lo(data_4)($at)
/* 00B8 */ lw     $v1, 0x64($s0)
/* 00BC */ beql   $v1, $zero, .LEC
/* 00C0 */ lw     $v0, 0x2C($sp)
/* 00C4 */ lw     $t1, 0x30($v1)
/* 00C8 */ lui    $at, 0x3F00
/* 00CC */ mtc1   $at, $f6
/* 00D0 */ ori    $t2, $t1, 0x810
/* 00D4 */ sw     $t2, 0x30($v1)
/* 00D8 */ lw     $v1, 0x64($s0)
/* 00DC */ lwc1   $f4, 0x0($v1)
/* 00E0 */ mul.s  $f8, $f4, $f6
/* 00E4 */ swc1   $f8, 0x2C($v1)
/* 00E8 */ lw     $v0, 0x2C($sp)
.LEC:
/* 00EC */ addiu  $t3, $zero, 0x2
/* 00F0 */ sb     $t3, 0xA($s1)
/* 00F4 */ lb     $t4, 0x19($v0)
/* 00F8 */ sb     $t4, 0xB($s1)
/* 00FC */ lb     $t5, 0xB($s1)
/* 0100 */ bnel   $t5, $zero, .L14C
/* 0104 */ lw     $ra, 0x24($sp)
/* 0108 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 010C */ lw     $a0, 0x14($v0)
/* 0110 */ lw     $t6, 0x0($t6)
/* 0114 */ lw     $t7, 0x0($t6)
/* 0118 */ lw     $t9, 0x68($t7)  # gDLL_gameplay[25]
/* 011C */ jalr   $t9
/* 0120 */ nop
/* 0124 */ bnez   $v0, .L148
/* 0128 */ lw     $gp, 0x20($sp)
/* 012C */ lw     $v0, 0x54($s0)
/* 0130 */ addiu  $t1, $zero, 0x1
/* 0134 */ lh     $t8, 0x58($v0)
/* 0138 */ andi   $t0, $t8, 0xFFFE
/* 013C */ sh     $t0, 0x58($v0)
/* 0140 */ sb     $t1, 0x9($s1)
/* 0144 */ sb     $zero, 0x8($s1)
.L148:
/* 0148 */ lw     $ra, 0x24($sp)
.L14C:
/* 014C */ lw     $s0, 0x18($sp)
/* 0150 */ lw     $s1, 0x1C($sp)
/* 0154 */ jr     $ra
/* 0158 */ addiu  $sp, $sp, 0x28

# export 1
glabel Crate_control
/* 015C */ lui    $gp, 0x0
/* 0160 */ ori    $gp, $gp, 0x0
/* 0164 */ nop
/* 0168 */ addiu  $sp, $sp, -0x88
/* 016C */ sw     $s0, 0x28($sp)
/* 0170 */ or     $s0, $a0, $zero
/* 0174 */ sw     $ra, 0x34($sp)
/* 0178 */ sw     $gp, 0x30($sp)
/* 017C */ sw     $s1, 0x2C($sp)
/* 0180 */ lw     $t7, GOT_data($gp)
/* 0184 */ lw     $s1, 0xB8($s0)
/* 0188 */ addiu  $t6, $sp, 0x5C
/* 018C */ addiu  $t7, $t7, %lo(data_8)
/* 0190 */ lw     $at, 0x0($t7)
/* 0194 */ lw     $t2, 0x4($t7)
/* 0198 */ or     $a0, $s0, $zero
/* 019C */ sw     $at, 0x0($t6)
/* 01A0 */ sw     $t2, 0x4($t6)
/* 01A4 */ lw     $t2, 0xC($t7)
/* 01A8 */ lw     $at, 0x8($t7)
/* 01AC */ or     $a1, $zero, $zero
/* 01B0 */ sw     $t2, 0xC($t6)
/* 01B4 */ sw     $at, 0x8($t6)
/* 01B8 */ lb     $t3, 0x9($s1)
/* 01BC */ or     $a2, $zero, $zero
/* 01C0 */ addiu  $a3, $sp, 0x6C
/* 01C4 */ beqz   $t3, .L244
/* 01C8 */ addiu  $t8, $sp, 0x50
/* 01CC */ lb     $t4, 0xB($s1)
/* 01D0 */ lw     $t0, 0x4C($s0)
/* 01D4 */ bnel   $t4, $zero, .L238
/* 01D8 */ lbu    $t5, 0xAF($s0)
/* 01DC */ lw     $t5, GOT_gDLL_gameplay($gp)
/* 01E0 */ lw     $a0, 0x14($t0)
/* 01E4 */ lw     $t5, 0x0($t5)
/* 01E8 */ lw     $t9, 0x0($t5)
/* 01EC */ lw     $t9, 0x68($t9)  # gDLL_gameplay[25]
/* 01F0 */ jalr   $t9
/* 01F4 */ nop
/* 01F8 */ beqz   $v0, .L234
/* 01FC */ lw     $gp, 0x30($sp)
/* 0200 */ addiu  $t8, $zero, 0x1
/* 0204 */ addiu  $t6, $zero, 0x2
/* 0208 */ sb     $zero, 0x9($s1)
/* 020C */ sb     $t8, 0x8($s1)
/* 0210 */ sb     $t6, 0xA($s1)
/* 0214 */ lw     $v1, 0x54($s0)
/* 0218 */ lh     $t7, 0x58($v1)
/* 021C */ ori    $t2, $t7, 0x1
/* 0220 */ sh     $t2, 0x58($v1)
/* 0224 */ lbu    $t3, 0xAF($s0)
/* 0228 */ andi   $t4, $t3, 0xFFF7
/* 022C */ b      .L5C4
/* 0230 */ sb     $t4, 0xAF($s0)
.L234:
/* 0234 */ lbu    $t5, 0xAF($s0)
.L238:
/* 0238 */ ori    $t9, $t5, 0x8
/* 023C */ b      .L5C4
/* 0240 */ sb     $t9, 0xAF($s0)
.L244:
/* 0244 */ lw     $t9, GOT_objGetHitAt($gp)
/* 0248 */ addiu  $t6, $sp, 0x54
/* 024C */ addiu  $t7, $sp, 0x58
/* 0250 */ sw     $t7, 0x18($sp)
/* 0254 */ sw     $t6, 0x14($sp)
/* 0258 */ jalr   $t9
/* 025C */ sw     $t8, 0x10($sp)
/* 0260 */ beqz   $v0, .L368
/* 0264 */ lw     $gp, 0x30($sp)
/* 0268 */ lb     $t2, 0xA($s1)
/* 026C */ lw     $t3, 0x6C($sp)
/* 0270 */ subu   $t4, $t2, $t3
/* 0274 */ sb     $t4, 0xA($s1)
/* 0278 */ lb     $t5, 0xA($s1)
/* 027C */ blezl  $t5, .L36C
/* 0280 */ lb     $t8, 0xA($s1)
/* 0284 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 0288 */ sw     $zero, 0x10($sp)
/* 028C */ sw     $zero, 0x14($sp)
/* 0290 */ lw     $t9, 0x0($t9)
/* 0294 */ sw     $zero, 0x18($sp)
/* 0298 */ or     $a0, $s0, $zero
/* 029C */ lw     $t8, 0x0($t9)
/* 02A0 */ addiu  $a1, $zero, 0x372
/* 02A4 */ addiu  $a2, $zero, 0x7F
/* 02A8 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 02AC */ or     $a3, $zero, $zero
/* 02B0 */ jalr   $t9
/* 02B4 */ nop
/* 02B8 */ lw     $gp, 0x30($sp)
/* 02BC */ lb     $t6, 0xA($s1)
/* 02C0 */ addiu  $t7, $zero, 0x2
/* 02C4 */ lw     $t9, GOT_objSetModelNo($gp)
/* 02C8 */ or     $a0, $s0, $zero
/* 02CC */ subu   $a1, $t7, $t6
/* 02D0 */ jalr   $t9
/* 02D4 */ nop
/* 02D8 */ lui    $at, 0x3F80
/* 02DC */ mtc1   $at, $f0
/* 02E0 */ lui    $at, 0x4140
/* 02E4 */ lw     $gp, 0x30($sp)
/* 02E8 */ mtc1   $at, $f4
/* 02EC */ swc1   $f0, 0x0($s1)
/* 02F0 */ lw     $at, GOT_D_80092A70($gp)
/* 02F4 */ swc1   $f4, 0x4($s1)
/* 02F8 */ lwc1   $f6, 0x50($sp)
/* 02FC */ lwc1   $f8, 0x0($at)
/* 0300 */ lw     $at, GOT_D_80092A74($gp)
/* 0304 */ lwc1   $f16, 0x58($sp)
/* 0308 */ lw     $t4, GOT_data($gp)
/* 030C */ lwc1   $f18, 0x0($at)
/* 0310 */ add.s  $f10, $f6, $f8
/* 0314 */ lw     $t4, %lo(data_4)($t4)
/* 0318 */ addiu  $t2, $zero, -0x1
/* 031C */ add.s  $f4, $f16, $f18
/* 0320 */ addiu  $t3, $sp, 0x5C
/* 0324 */ swc1   $f10, 0x50($sp)
/* 0328 */ sh     $zero, 0x44($sp)
/* 032C */ swc1   $f4, 0x58($sp)
/* 0330 */ sh     $zero, 0x46($sp)
/* 0334 */ sh     $zero, 0x48($sp)
/* 0338 */ sw     $t3, 0x14($sp)
/* 033C */ sw     $t2, 0x10($sp)
/* 0340 */ swc1   $f0, 0x4C($sp)
/* 0344 */ lw     $t5, 0x0($t4)
/* 0348 */ or     $a0, $zero, $zero
/* 034C */ addiu  $a1, $zero, 0x1
/* 0350 */ lw     $t9, 0x4($t5)
/* 0354 */ addiu  $a2, $sp, 0x44
/* 0358 */ addiu  $a3, $zero, 0x401
/* 035C */ jalr   $t9
/* 0360 */ nop
/* 0364 */ lw     $gp, 0x30($sp)
.L368:
/* 0368 */ lb     $t8, 0xA($s1)
.L36C:
/* 036C */ bgtzl  $t8, .L54C
/* 0370 */ mtc1   $zero, $f12
/* 0374 */ lb     $t7, 0xB($s1)
/* 0378 */ lw     $t0, 0x4C($s0)
/* 037C */ bnel   $t7, $zero, .L3B4
/* 0380 */ addiu  $t3, $zero, 0x1
/* 0384 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 0388 */ lw     $a0, 0x14($t0)
/* 038C */ sw     $t0, 0x74($sp)
/* 0390 */ lw     $t6, 0x0($t6)
/* 0394 */ lui    $a1, 0x4496
/* 0398 */ lw     $t2, 0x0($t6)
/* 039C */ lw     $t9, 0x64($t2)  # gDLL_gameplay[24]
/* 03A0 */ jalr   $t9
/* 03A4 */ nop
/* 03A8 */ lw     $gp, 0x30($sp)
/* 03AC */ lw     $t0, 0x74($sp)
/* 03B0 */ addiu  $t3, $zero, 0x1
.L3B4:
/* 03B4 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 03B8 */ sb     $t3, 0x9($s1)
/* 03BC */ sb     $zero, 0x8($s1)
/* 03C0 */ lw     $t4, 0x0($t4)
/* 03C4 */ sw     $t0, 0x74($sp)
/* 03C8 */ sw     $zero, 0x18($sp)
/* 03CC */ sw     $zero, 0x14($sp)
/* 03D0 */ sw     $zero, 0x10($sp)
/* 03D4 */ lw     $t5, 0x0($t4)
/* 03D8 */ or     $a0, $s0, $zero
/* 03DC */ addiu  $a1, $zero, 0x371
/* 03E0 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 03E4 */ addiu  $a2, $zero, 0x7F
/* 03E8 */ or     $a3, $zero, $zero
/* 03EC */ jalr   $t9
/* 03F0 */ nop
/* 03F4 */ lw     $v1, 0x54($s0)
/* 03F8 */ lw     $t0, 0x74($sp)
/* 03FC */ lw     $gp, 0x30($sp)
/* 0400 */ lh     $t8, 0x58($v1)
/* 0404 */ addiu  $t1, $zero, -0x1
/* 0408 */ andi   $t7, $t8, 0xFFFE
/* 040C */ sh     $t7, 0x58($v1)
/* 0410 */ lh     $a0, 0x1E($t0)
/* 0414 */ beql   $t1, $a0, .L434
/* 0418 */ lb     $t6, 0xB($s1)
/* 041C */ lw     $t9, GOT_bitTableSet($gp)
/* 0420 */ addiu  $a1, $zero, 0x1
/* 0424 */ jalr   $t9
/* 0428 */ nop
/* 042C */ lw     $gp, 0x30($sp)
/* 0430 */ lb     $t6, 0xB($s1)
.L434:
/* 0434 */ lui    $at, 0x4248
/* 0438 */ addiu  $a0, $zero, 0x5
/* 043C */ bnez   $t6, .L4BC
/* 0440 */ or     $a1, $s0, $zero
/* 0444 */ lw     $t9, GOT_objNewPlacement($gp)
/* 0448 */ addiu  $a0, $zero, 0x30
/* 044C */ addiu  $a1, $zero, 0xB
/* 0450 */ jalr   $t9
/* 0454 */ nop
/* 0458 */ lw     $gp, 0x30($sp)
/* 045C */ addiu  $a3, $zero, -0x1
/* 0460 */ sh     $a3, 0x1C($v0)
/* 0464 */ lwc1   $f6, 0xC($s0)
/* 0468 */ lui    $at, 0x4120
/* 046C */ mtc1   $at, $f10
/* 0470 */ swc1   $f6, 0x8($v0)
/* 0474 */ lwc1   $f8, 0x10($s0)
/* 0478 */ addiu  $t2, $zero, 0x3
/* 047C */ or     $a0, $v0, $zero
/* 0480 */ add.s  $f16, $f8, $f10
/* 0484 */ addiu  $a1, $zero, 0x5
/* 0488 */ swc1   $f16, 0xC($v0)
/* 048C */ lwc1   $f18, 0x14($s0)
/* 0490 */ sb     $t2, 0x1A($v0)
/* 0494 */ sh     $a3, 0x2C($v0)
/* 0498 */ sh     $a3, 0x24($v0)
/* 049C */ swc1   $f18, 0x10($v0)
/* 04A0 */ lw     $t9, GOT_objSetupObject($gp)
/* 04A4 */ lw     $t3, 0x30($s0)
/* 04A8 */ lb     $a2, 0xAC($s0)
/* 04AC */ jalr   $t9
/* 04B0 */ sw     $t3, 0x10($sp)
/* 04B4 */ b      .L510
/* 04B8 */ lw     $gp, 0x30($sp)
.L4BC:
/* 04BC */ lw     $t9, GOT_objGetNearestType($gp)
/* 04C0 */ mtc1   $at, $f4
/* 04C4 */ addiu  $a2, $sp, 0x70
/* 04C8 */ jalr   $t9
/* 04CC */ swc1   $f4, 0x70($sp)
/* 04D0 */ beqz   $v0, .L510
/* 04D4 */ lw     $gp, 0x30($sp)
/* 04D8 */ lwc1   $f0, 0xC($s0)
/* 04DC */ lui    $at, 0x4120
/* 04E0 */ mtc1   $at, $f8
/* 04E4 */ swc1   $f0, 0x18($v0)
/* 04E8 */ swc1   $f0, 0xC($v0)
/* 04EC */ lwc1   $f6, 0x10($s0)
/* 04F0 */ add.s  $f0, $f6, $f8
/* 04F4 */ swc1   $f0, 0x1C($v0)
/* 04F8 */ swc1   $f0, 0x10($v0)
/* 04FC */ lwc1   $f0, 0x14($s0)
/* 0500 */ swc1   $f0, 0x20($v0)
/* 0504 */ swc1   $f0, 0x14($v0)
/* 0508 */ lh     $t4, 0x0($s0)
/* 050C */ sh     $t4, 0x0($v0)
.L510:
/* 0510 */ lw     $t9, GOT_data($gp)
/* 0514 */ addiu  $t5, $zero, -0x1
/* 0518 */ sw     $t5, 0x10($sp)
/* 051C */ lw     $t9, %lo(data_0)($t9)
/* 0520 */ sw     $zero, 0x14($sp)
/* 0524 */ or     $a0, $s0, $zero
/* 0528 */ lw     $t8, 0x0($t9)
/* 052C */ addiu  $a1, $zero, 0x1
/* 0530 */ or     $a2, $zero, $zero
/* 0534 */ lw     $t9, 0x4($t8)
/* 0538 */ addiu  $a3, $zero, 0x2
/* 053C */ jalr   $t9
/* 0540 */ nop
/* 0544 */ lw     $gp, 0x30($sp)
/* 0548 */ mtc1   $zero, $f12
.L54C:
/* 054C */ lwc1   $f0, 0x0($s1)
/* 0550 */ c.lt.s $f12, $f0
/* 0554 */ nop
/* 0558 */ bc1fl  .L5C8
/* 055C */ lw     $ra, 0x34($sp)
/* 0560 */ lw     $at, GOT_D_8008C958($gp)
/* 0564 */ lwc1   $f2, 0x4($s1)
/* 0568 */ lwc1   $f10, 0x0($at)
/* 056C */ lui    $at, 0x42F0
/* 0570 */ mul.s  $f16, $f10, $f2
/* 0574 */ add.s  $f18, $f0, $f16
/* 0578 */ swc1   $f18, 0x0($s1)
/* 057C */ lwc1   $f0, 0x0($s1)
/* 0580 */ c.lt.s $f0, $f12
/* 0584 */ nop
/* 0588 */ bc1fl  .L59C
/* 058C */ mtc1   $at, $f12
/* 0590 */ b      .L5C4
/* 0594 */ swc1   $f12, 0x0($s1)
/* 0598 */ mtc1   $at, $f12
.L59C:
/* 059C */ nop
/* 05A0 */ c.lt.s $f12, $f0
/* 05A4 */ nop
/* 05A8 */ bc1fl  .L5C8
/* 05AC */ lw     $ra, 0x34($sp)
/* 05B0 */ sub.s  $f4, $f0, $f12
/* 05B4 */ neg.s  $f8, $f2
/* 05B8 */ sub.s  $f6, $f12, $f4
/* 05BC */ swc1   $f8, 0x4($s1)
/* 05C0 */ swc1   $f6, 0x0($s1)
.L5C4:
/* 05C4 */ lw     $ra, 0x34($sp)
.L5C8:
/* 05C8 */ lw     $s0, 0x28($sp)
/* 05CC */ lw     $s1, 0x2C($sp)
/* 05D0 */ jr     $ra
/* 05D4 */ addiu  $sp, $sp, 0x88

# export 2
glabel Crate_update
/* 05D8 */ sw     $a0, 0x0($sp)
/* 05DC */ jr     $ra
/* 05E0 */ nop

# export 3
glabel Crate_print
/* 05E4 */ lui    $gp, 0x0
/* 05E8 */ ori    $gp, $gp, 0x0
/* 05EC */ nop
/* 05F0 */ addiu  $sp, $sp, -0x28
/* 05F4 */ sw     $ra, 0x24($sp)
/* 05F8 */ sw     $gp, 0x20($sp)
/* 05FC */ sw     $a0, 0x28($sp)
/* 0600 */ sw     $a1, 0x2C($sp)
/* 0604 */ sw     $a2, 0x30($sp)
/* 0608 */ sw     $a3, 0x34($sp)
/* 060C */ lw     $t6, 0x28($sp)
/* 0610 */ lb     $t8, 0x3F($sp)
/* 0614 */ lw     $v0, 0xB8($t6)
/* 0618 */ lb     $t7, 0x9($v0)
/* 061C */ bnel   $t7, $zero, .L71C
/* 0620 */ lw     $ra, 0x24($sp)
/* 0624 */ beql   $t8, $zero, .L71C
/* 0628 */ lw     $ra, 0x24($sp)
/* 062C */ lwc1   $f0, 0x0($v0)
/* 0630 */ mtc1   $zero, $f4
/* 0634 */ addiu  $a3, $zero, 0x1
/* 0638 */ c.eq.s $f4, $f0
/* 063C */ nop
/* 0640 */ bc1t   .L6E8
/* 0644 */ nop
/* 0648 */ cfc1   $t9, $31
/* 064C */ ctc1   $a3, $31
/* 0650 */ addiu  $a0, $zero, 0xC8
/* 0654 */ or     $a1, $zero, $zero
/* 0658 */ cvt.w.s $f6, $f0
/* 065C */ or     $a2, $zero, $zero
/* 0660 */ lui    $at, 0x4F00
/* 0664 */ cfc1   $a3, $31
/* 0668 */ nop
/* 066C */ andi   $a3, $a3, 0x78
/* 0670 */ beql   $a3, $zero, .L6C0
/* 0674 */ mfc1   $a3, $f6
/* 0678 */ mtc1   $at, $f6
/* 067C */ addiu  $a3, $zero, 0x1
/* 0680 */ sub.s  $f6, $f0, $f6
/* 0684 */ ctc1   $a3, $31
/* 0688 */ nop
/* 068C */ cvt.w.s $f6, $f6
/* 0690 */ cfc1   $a3, $31
/* 0694 */ nop
/* 0698 */ andi   $a3, $a3, 0x78
/* 069C */ bnez   $a3, .L6B4
/* 06A0 */ nop
/* 06A4 */ mfc1   $a3, $f6
/* 06A8 */ lui    $at, 0x8000
/* 06AC */ b      .L6CC
/* 06B0 */ or     $a3, $a3, $at
.L6B4:
/* 06B4 */ b      .L6CC
/* 06B8 */ addiu  $a3, $zero, -0x1
/* 06BC */ mfc1   $a3, $f6
.L6C0:
/* 06C0 */ nop
/* 06C4 */ bltz   $a3, .L6B4
/* 06C8 */ nop
.L6CC:
/* 06CC */ ctc1   $t9, $31
/* 06D0 */ lw     $t9, GOT_objSetNextColour($gp)
/* 06D4 */ andi   $t0, $a3, 0xFF
/* 06D8 */ or     $a3, $t0, $zero
/* 06DC */ jalr   $t9
/* 06E0 */ nop
/* 06E4 */ lw     $gp, 0x20($sp)
.L6E8:
/* 06E8 */ lw     $t9, GOT_objDrawModel($gp)
/* 06EC */ lui    $at, 0x3F80
/* 06F0 */ mtc1   $at, $f8
/* 06F4 */ lw     $t1, 0x38($sp)
/* 06F8 */ lw     $a0, 0x28($sp)
/* 06FC */ lw     $a1, 0x2C($sp)
/* 0700 */ lw     $a2, 0x30($sp)
/* 0704 */ lw     $a3, 0x34($sp)
/* 0708 */ sw     $t1, 0x10($sp)
/* 070C */ jalr   $t9
/* 0710 */ swc1   $f8, 0x14($sp)
/* 0714 */ lw     $gp, 0x20($sp)
/* 0718 */ lw     $ra, 0x24($sp)
.L71C:
/* 071C */ addiu  $sp, $sp, 0x28
/* 0720 */ jr     $ra
/* 0724 */ nop

# export 4
glabel Crate_free
/* 0728 */ lui    $gp, 0x0
/* 072C */ ori    $gp, $gp, 0x0
/* 0730 */ nop
/* 0734 */ addiu  $sp, $sp, -0x20
/* 0738 */ sw     $ra, 0x1C($sp)
/* 073C */ sw     $gp, 0x18($sp)
/* 0740 */ sw     $a0, 0x20($sp)
/* 0744 */ sw     $a1, 0x24($sp)
/* 0748 */ lw     $t6, GOT_gDLL_modgfx($gp)
/* 074C */ lw     $a0, 0x20($sp)
/* 0750 */ lw     $t6, 0x0($t6)
/* 0754 */ lw     $t7, 0x0($t6)
/* 0758 */ lw     $t9, 0x18($t7)  # gDLL_modgfx[5]
/* 075C */ jalr   $t9
/* 0760 */ nop
/* 0764 */ lw     $gp, 0x18($sp)
/* 0768 */ lw     $t9, GOT_dllFree($gp)
/* 076C */ lw     $a0, GOT_data($gp)
/* 0770 */ jalr   $t9
/* 0774 */ lw     $a0, %lo(data_0)($a0)
/* 0778 */ lw     $gp, 0x18($sp)
/* 077C */ lw     $t9, GOT_dllFree($gp)
/* 0780 */ lw     $a0, GOT_data($gp)
/* 0784 */ jalr   $t9
/* 0788 */ lw     $a0, %lo(data_4)($a0)
/* 078C */ lw     $gp, 0x18($sp)
/* 0790 */ lw     $a0, 0x20($sp)
/* 0794 */ addiu  $a1, $zero, 0x3F
/* 0798 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 079C */ jalr   $t9
/* 07A0 */ nop
/* 07A4 */ lw     $gp, 0x18($sp)
/* 07A8 */ lw     $ra, 0x1C($sp)
/* 07AC */ addiu  $sp, $sp, 0x20
/* 07B0 */ jr     $ra
/* 07B4 */ nop

# export 5
glabel Crate_getModelFlags
/* 07B8 */ sw     $a0, 0x0($sp)
/* 07BC */ addiu  $v0, $zero, 0x2
/* 07C0 */ jr     $ra
/* 07C4 */ nop

# export 6
glabel Crate_getStateSize
/* 07C8 */ sw     $a0, 0x0($sp)
/* 07CC */ sw     $a1, 0x4($sp)
/* 07D0 */ addiu  $v0, $zero, 0xC
/* 07D4 */ jr     $ra
/* 07D8 */ nop
/* 07DC */ nop

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
data_8:
    .word 0x00000008
    .word 0x000000FF
    .word 0x000000FF
    .word 0x00000078
    .word 0x00000000
    .word 0x00000000
