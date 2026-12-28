# DLL 470 (id 0x8105): ECSH_Cup (objects: ECSH_Cup)
# text 0x9C0, rodata 0x10, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   ECSH_Cup_ctor
dll_dtor   ECSH_Cup_dtor
dll_export ECSH_Cup_setup  # 0
dll_export ECSH_Cup_control  # 1
dll_export ECSH_Cup_update  # 2
dll_export ECSH_Cup_print  # 3
dll_export ECSH_Cup_free  # 4
dll_export ECSH_Cup_getModelFlags  # 5
dll_export ECSH_Cup_getStateSize  # 6
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import objFindNearestInGroup, 0x14
got_import objGetPlayer, 0x18
got_import D_8008C950, 0x1C
got_import gDLL_partfx, 0x20
got_import D_8008C958, 0x24
got_import gDLL_amsfx, 0x28
got_import gDLL_animseq, 0x2C
got_import vec3fDistance, 0x30
got_import objDrawModel, 0x34
got_import gDLL_expgfx, 0x38
dll_gp_relocs
    .word ECSH_Cup_setup
    .word ECSH_Cup_control
    .word ECSH_Cup_print
    .word ECSH_Cup_free
dll_data_relocs
dll_got_end

dll_text

glabel ECSH_Cup_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel ECSH_Cup_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel ECSH_Cup_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a1, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x2C($sp)
/* 003C */ or     $a3, $a0, $zero
/* 0040 */ lui    $at, 0x43FA
/* 0044 */ mtc1   $at, $f4
/* 0048 */ lw     $v1, 0xB8($a3)
/* 004C */ lui    $at, 0x4248
/* 0050 */ swc1   $f4, 0x20($sp)
/* 0054 */ lwc1   $f6, 0xC($a3)
/* 0058 */ mtc1   $at, $f4
/* 005C */ mtc1   $zero, $f0
/* 0060 */ swc1   $f6, 0x0($v1)
/* 0064 */ lwc1   $f8, 0x10($a3)
/* 0068 */ or     $a0, $zero, $zero
/* 006C */ addiu  $a1, $zero, 0x258
/* 0070 */ swc1   $f8, 0x4($v1)
/* 0074 */ lwc1   $f10, 0x14($a3)
/* 0078 */ swc1   $f10, 0x8($v1)
/* 007C */ lwc1   $f16, 0x10($a3)
/* 0080 */ swc1   $f16, 0x18($v1)
/* 0084 */ lwc1   $f18, 0x10($a3)
/* 0088 */ sub.s  $f6, $f18, $f4
/* 008C */ swc1   $f6, 0x10($a3)
/* 0090 */ sw     $zero, 0x1C($v1)
/* 0094 */ swc1   $f0, 0xC($v1)
/* 0098 */ swc1   $f0, 0x10($v1)
/* 009C */ swc1   $f0, 0x14($v1)
/* 00A0 */ lh     $t6, 0x1A($a2)
/* 00A4 */ sw     $t6, 0x20($v1)
/* 00A8 */ lw     $t9, GOT_mathRnd($gp)
/* 00AC */ sw     $a3, 0x28($sp)
/* 00B0 */ sw     $v1, 0x24($sp)
/* 00B4 */ jalr   $t9
/* 00B8 */ nop
/* 00BC */ lw     $v1, 0x24($sp)
/* 00C0 */ lw     $gp, 0x18($sp)
/* 00C4 */ addiu  $a0, $zero, -0x320
/* 00C8 */ sh     $v0, 0x28($v1)
/* 00CC */ lw     $t9, GOT_mathRnd($gp)
/* 00D0 */ addiu  $a1, $zero, 0x320
/* 00D4 */ jalr   $t9
/* 00D8 */ nop
/* 00DC */ lw     $v1, 0x24($sp)
/* 00E0 */ lw     $gp, 0x18($sp)
/* 00E4 */ lw     $a3, 0x28($sp)
/* 00E8 */ addiu  $t7, $zero, 0x1
/* 00EC */ lw     $t8, GOT_data($gp)
/* 00F0 */ sh     $v0, 0x26($v1)
/* 00F4 */ sb     $t7, 0x2A($v1)
/* 00F8 */ sb     $zero, 0x37($a3)
/* 00FC */ sh     $zero, 0x24($v1)
/* 0100 */ lw     $t8, %lo(data_0)($t8)
/* 0104 */ bnel   $t8, $zero, .L130
/* 0108 */ lw     $ra, 0x1C($sp)
/* 010C */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0110 */ addiu  $a0, $zero, 0xD
/* 0114 */ or     $a1, $a3, $zero
/* 0118 */ jalr   $t9
/* 011C */ addiu  $a2, $sp, 0x20
/* 0120 */ lw     $gp, 0x18($sp)
/* 0124 */ lw     $at, GOT_data($gp)
/* 0128 */ sw     $v0, %lo(data_0)($at)
/* 012C */ lw     $ra, 0x1C($sp)
.L130:
/* 0130 */ addiu  $sp, $sp, 0x28
/* 0134 */ jr     $ra
/* 0138 */ nop

# export 1
glabel ECSH_Cup_control
/* 013C */ lui    $gp, 0x0
/* 0140 */ ori    $gp, $gp, 0x0
/* 0144 */ nop
/* 0148 */ addiu  $sp, $sp, -0x58
/* 014C */ sw     $s0, 0x24($sp)
/* 0150 */ or     $s0, $a0, $zero
/* 0154 */ sw     $ra, 0x2C($sp)
/* 0158 */ sw     $gp, 0x28($sp)
/* 015C */ lw     $t8, GOT_data($gp)
/* 0160 */ lw     $t0, 0xB8($s0)
/* 0164 */ addiu  $t6, $zero, -0x1
/* 0168 */ sw     $t6, 0x50($sp)
/* 016C */ addiu  $t8, $t8, %lo(data_4)
/* 0170 */ lw     $at, 0x0($t8)
/* 0174 */ addiu  $t7, $sp, 0x44
/* 0178 */ lw     $t6, 0x4($t8)
/* 017C */ sw     $at, 0x0($t7)
/* 0180 */ lw     $at, 0x8($t8)
/* 0184 */ sw     $t6, 0x4($t7)
/* 0188 */ sw     $at, 0x8($t7)
/* 018C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0190 */ lui    $at, 0x43FA
/* 0194 */ mtc1   $at, $f4
/* 0198 */ sb     $zero, 0x43($sp)
/* 019C */ sw     $t0, 0x54($sp)
/* 01A0 */ jalr   $t9
/* 01A4 */ swc1   $f4, 0x3C($sp)
/* 01A8 */ lw     $gp, 0x28($sp)
/* 01AC */ lw     $t0, 0x54($sp)
/* 01B0 */ sw     $v0, 0x38($sp)
/* 01B4 */ lw     $t2, GOT_data($gp)
/* 01B8 */ addiu  $a0, $zero, 0xD
/* 01BC */ addiu  $t2, $t2, %lo(data_0)
/* 01C0 */ lw     $v1, 0x0($t2)
/* 01C4 */ bnez   $v1, .L1F8
/* 01C8 */ nop
/* 01CC */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 01D0 */ or     $a1, $s0, $zero
/* 01D4 */ addiu  $a2, $sp, 0x3C
/* 01D8 */ jalr   $t9
/* 01DC */ sw     $t0, 0x54($sp)
/* 01E0 */ lw     $gp, 0x28($sp)
/* 01E4 */ lw     $t0, 0x54($sp)
/* 01E8 */ or     $v1, $v0, $zero
/* 01EC */ lw     $t2, GOT_data($gp)
/* 01F0 */ addiu  $t2, $t2, %lo(data_0)
/* 01F4 */ sw     $v0, 0x0($t2)
.L1F8:
/* 01F8 */ beql   $v1, $zero, .L8D8
/* 01FC */ lw     $ra, 0x2C($sp)
/* 0200 */ sw     $t0, 0x54($sp)
/* 0204 */ lw     $t9, 0x68($v1)
/* 0208 */ addiu  $a0, $sp, 0x50
/* 020C */ addiu  $a1, $sp, 0x43
/* 0210 */ lw     $t7, 0x0($t9)
/* 0214 */ lw     $t9, 0x28($t7)
/* 0218 */ jalr   $t9
/* 021C */ nop
/* 0220 */ lw     $t0, 0x54($sp)
/* 0224 */ lh     $t8, 0x0($s0)
/* 0228 */ lw     $gp, 0x28($sp)
/* 022C */ lh     $t6, 0x26($t0)
/* 0230 */ addiu  $t3, $zero, 0x6
/* 0234 */ lw     $t2, GOT_data($gp)
/* 0238 */ addu   $t7, $t8, $t6
/* 023C */ sh     $t7, 0x0($s0)
/* 0240 */ lw     $t9, 0x50($sp)
/* 0244 */ addiu  $t2, $t2, %lo(data_0)
/* 0248 */ beq    $t9, $t3, .L2E4
/* 024C */ nop
/* 0250 */ lw     $t1, GOT_D_8008C950($gp)
/* 0254 */ lh     $t8, 0x24($t0)
/* 0258 */ addiu  $t4, $zero, 0xA
/* 025C */ lbu    $t6, 0x0($t1)
/* 0260 */ subu   $t7, $t8, $t6
/* 0264 */ sh     $t7, 0x24($t0)
/* 0268 */ lh     $t9, 0x24($t0)
/* 026C */ bgtz   $t9, .L2E4
/* 0270 */ nop
/* 0274 */ sh     $t4, 0x24($t0)
/* 0278 */ lw     $t8, 0x50($sp)
/* 027C */ addiu  $t5, $zero, 0x3
/* 0280 */ beq    $t8, $t5, .L2E4
/* 0284 */ nop
/* 0288 */ beq    $t8, $t3, .L2E4
/* 028C */ addiu  $at, $zero, 0x7
/* 0290 */ beq    $t8, $at, .L2E4
/* 0294 */ nop
/* 0298 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 029C */ addiu  $t6, $zero, -0x1
/* 02A0 */ sw     $t6, 0x10($sp)
/* 02A4 */ lw     $t7, 0x0($t7)
/* 02A8 */ sw     $zero, 0x14($sp)
/* 02AC */ sw     $t0, 0x54($sp)
/* 02B0 */ lw     $t9, 0x0($t7)
/* 02B4 */ or     $a0, $s0, $zero
/* 02B8 */ addiu  $a1, $zero, 0x270
/* 02BC */ lw     $t9, 0x8($t9)  # gDLL_partfx[1]
/* 02C0 */ or     $a2, $zero, $zero
/* 02C4 */ or     $a3, $zero, $zero
/* 02C8 */ jalr   $t9
/* 02CC */ nop
/* 02D0 */ lw     $gp, 0x28($sp)
/* 02D4 */ lw     $t0, 0x54($sp)
/* 02D8 */ addiu  $t3, $zero, 0x6
/* 02DC */ lw     $t2, GOT_data($gp)
/* 02E0 */ addiu  $t2, $t2, %lo(data_0)
.L2E4:
/* 02E4 */ lw     $t1, GOT_D_8008C950($gp)
/* 02E8 */ lh     $t8, 0x28($t0)
/* 02EC */ addiu  $t4, $zero, 0xA
/* 02F0 */ lbu    $t6, 0x0($t1)
/* 02F4 */ addiu  $t5, $zero, 0x3
/* 02F8 */ subu   $t7, $t8, $t6
/* 02FC */ sh     $t7, 0x28($t0)
/* 0300 */ lh     $t9, 0x28($t0)
/* 0304 */ bgtzl  $t9, .L324
/* 0308 */ lb     $t9, 0x2A($t0)
/* 030C */ lb     $t8, 0x2A($t0)
/* 0310 */ addiu  $t7, $zero, 0x64
/* 0314 */ sh     $t7, 0x28($t0)
/* 0318 */ negu   $t6, $t8
/* 031C */ sb     $t6, 0x2A($t0)
/* 0320 */ lb     $t9, 0x2A($t0)
.L324:
/* 0324 */ lw     $at, GOT_ro($gp)
/* 0328 */ lwc1   $f18, 0x10($s0)
/* 032C */ mtc1   $t9, $f8
/* 0330 */ lwc1   $f6, %lo(ro_0)($at)
/* 0334 */ addiu  $at, $zero, 0x7
/* 0338 */ cvt.s.w $f10, $f8
/* 033C */ mul.s  $f16, $f6, $f10
/* 0340 */ add.s  $f4, $f18, $f16
/* 0344 */ swc1   $f4, 0x10($s0)
/* 0348 */ lw     $t6, 0x20($t0)
/* 034C */ lbu    $t8, 0x43($sp)
/* 0350 */ lw     $v1, 0x50($sp)
/* 0354 */ bne    $t8, $t6, .L358
.L358:
/* 0358 */ addiu  $v0, $zero, 0x1
/* 035C */ bnel   $v1, $v0, .L394
/* 0360 */ lw     $v1, 0x50($sp)
/* 0364 */ lw     $t7, 0x1C($t0)
/* 0368 */ bnel   $v0, $t7, .L394
/* 036C */ lw     $v1, 0x50($sp)
/* 0370 */ lwc1   $f8, 0xC($s0)
/* 0374 */ lwc1   $f6, 0xC($t0)
/* 0378 */ lwc1   $f18, 0x14($s0)
/* 037C */ add.s  $f10, $f8, $f6
/* 0380 */ swc1   $f10, 0xC($s0)
/* 0384 */ lwc1   $f16, 0x14($t0)
/* 0388 */ add.s  $f4, $f18, $f16
/* 038C */ swc1   $f4, 0x14($s0)
/* 0390 */ lw     $v1, 0x50($sp)
.L394:
/* 0394 */ bne    $v1, $t3, .L464
/* 0398 */ nop
/* 039C */ lwc1   $f0, 0x10($s0)
/* 03A0 */ lwc1   $f8, 0x18($t0)
/* 03A4 */ lui    $at, 0x3F00
/* 03A8 */ c.lt.s $f0, $f8
/* 03AC */ nop
/* 03B0 */ bc1fl  .L3D4
/* 03B4 */ lbu    $v1, 0x37($s0)
/* 03B8 */ mtc1   $at, $f6
/* 03BC */ lw     $at, GOT_D_8008C958($gp)
/* 03C0 */ lwc1   $f10, 0x0($at)
/* 03C4 */ mul.s  $f18, $f6, $f10
/* 03C8 */ add.s  $f16, $f0, $f18
/* 03CC */ swc1   $f16, 0x10($s0)
/* 03D0 */ lbu    $v1, 0x37($s0)
.L3D4:
/* 03D4 */ addiu  $at, $zero, 0xFF
/* 03D8 */ beql   $v1, $at, .L40C
/* 03DC */ lh     $t8, 0x24($t0)
/* 03E0 */ lbu    $t8, 0x0($t1)
/* 03E4 */ sll    $t6, $t8, 1
/* 03E8 */ addu   $v0, $v1, $t6
/* 03EC */ sll    $t7, $v0, 16
/* 03F0 */ sra    $v0, $t7, 16
/* 03F4 */ slti   $at, $v0, 0xFF
/* 03F8 */ bnel   $at, $zero, .L408
/* 03FC */ sb     $v0, 0x37($s0)
/* 0400 */ addiu  $v0, $zero, 0xFF
/* 0404 */ sb     $v0, 0x37($s0)
.L408:
/* 0408 */ lh     $t8, 0x24($t0)
.L40C:
/* 040C */ lbu    $t6, 0x0($t1)
/* 0410 */ subu   $t7, $t8, $t6
/* 0414 */ sh     $t7, 0x24($t0)
/* 0418 */ lh     $t9, 0x24($t0)
/* 041C */ bgtzl  $t9, .L8D8
/* 0420 */ lw     $ra, 0x2C($sp)
/* 0424 */ lw     $t6, GOT_gDLL_partfx($gp)
/* 0428 */ sh     $t4, 0x24($t0)
/* 042C */ addiu  $t8, $zero, -0x1
/* 0430 */ lw     $t6, 0x0($t6)
/* 0434 */ sw     $t8, 0x10($sp)
/* 0438 */ sw     $zero, 0x14($sp)
/* 043C */ lw     $t7, 0x0($t6)
/* 0440 */ or     $a0, $s0, $zero
/* 0444 */ addiu  $a1, $zero, 0x271
/* 0448 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 044C */ or     $a2, $zero, $zero
/* 0450 */ or     $a3, $zero, $zero
/* 0454 */ jalr   $t9
/* 0458 */ nop
/* 045C */ b      .L8D4
/* 0460 */ lw     $gp, 0x28($sp)
.L464:
/* 0464 */ bne    $v1, $at, .L564
/* 0468 */ lui    $at, 0x4248
/* 046C */ mtc1   $at, $f8
/* 0470 */ lwc1   $f4, 0x18($t0)
/* 0474 */ lwc1   $f0, 0x10($s0)
/* 0478 */ lui    $at, 0x3F00
/* 047C */ sub.s  $f6, $f4, $f8
/* 0480 */ c.lt.s $f6, $f0
/* 0484 */ nop
/* 0488 */ bc1fl  .L514
/* 048C */ lbu    $v1, 0x37($s0)
/* 0490 */ mtc1   $at, $f10
/* 0494 */ lw     $at, GOT_D_8008C958($gp)
/* 0498 */ lwc1   $f18, 0x0($at)
/* 049C */ mul.s  $f16, $f10, $f18
/* 04A0 */ sub.s  $f4, $f0, $f16
/* 04A4 */ swc1   $f4, 0x10($s0)
/* 04A8 */ lh     $t8, 0x24($t0)
/* 04AC */ lbu    $t6, 0x0($t1)
/* 04B0 */ subu   $t7, $t8, $t6
/* 04B4 */ sh     $t7, 0x24($t0)
/* 04B8 */ lh     $t9, 0x24($t0)
/* 04BC */ bgtzl  $t9, .L514
/* 04C0 */ lbu    $v1, 0x37($s0)
/* 04C4 */ sh     $t4, 0x24($t0)
/* 04C8 */ lw     $t8, 0x50($sp)
/* 04CC */ beql   $t8, $t5, .L514
/* 04D0 */ lbu    $v1, 0x37($s0)
/* 04D4 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 04D8 */ addiu  $t6, $zero, -0x1
/* 04DC */ sw     $t6, 0x10($sp)
/* 04E0 */ lw     $t7, 0x0($t7)
/* 04E4 */ sw     $zero, 0x14($sp)
/* 04E8 */ or     $a0, $s0, $zero
/* 04EC */ lw     $t9, 0x0($t7)
/* 04F0 */ addiu  $a1, $zero, 0x271
/* 04F4 */ or     $a2, $zero, $zero
/* 04F8 */ lw     $t9, 0x8($t9)  # gDLL_partfx[1]
/* 04FC */ or     $a3, $zero, $zero
/* 0500 */ jalr   $t9
/* 0504 */ nop
/* 0508 */ lw     $gp, 0x28($sp)
/* 050C */ lw     $t1, GOT_D_8008C950($gp)
/* 0510 */ lbu    $v1, 0x37($s0)
.L514:
/* 0514 */ beqz   $v1, .L540
/* 0518 */ nop
/* 051C */ lbu    $t6, 0x0($t1)
/* 0520 */ sll    $t7, $t6, 1
/* 0524 */ subu   $v0, $v1, $t7
/* 0528 */ sll    $t9, $v0, 16
/* 052C */ sra    $v0, $t9, 16
/* 0530 */ bgtzl  $v0, .L540
/* 0534 */ sb     $v0, 0x37($s0)
/* 0538 */ or     $v0, $zero, $zero
/* 053C */ sb     $v0, 0x37($s0)
.L540:
/* 0540 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0544 */ or     $a0, $s0, $zero
/* 0548 */ lw     $t6, 0x0($t6)
/* 054C */ lw     $t7, 0x0($t6)
/* 0550 */ lw     $t9, 0x44($t7)  # gDLL_amsfx[16]
/* 0554 */ jalr   $t9
/* 0558 */ nop
/* 055C */ b      .L8D4
/* 0560 */ lw     $gp, 0x28($sp)
.L564:
/* 0564 */ addiu  $at, $zero, 0x8
/* 0568 */ bne    $v1, $at, .L67C
/* 056C */ lw     $t8, 0x50($sp)
/* 0570 */ lw     $t6, 0x1C($t0)
/* 0574 */ lbu    $t7, 0x43($sp)
/* 0578 */ beql   $t8, $t6, .L680
/* 057C */ lw     $t8, 0x50($sp)
/* 0580 */ lw     $t9, 0x20($t0)
/* 0584 */ bne    $t7, $t9, .L630
/* 0588 */ nop
/* 058C */ lw     $t8, GOT_gDLL_animseq($gp)
/* 0590 */ sw     $t0, 0x54($sp)
/* 0594 */ or     $a0, $zero, $zero
/* 0598 */ lw     $t8, 0x0($t8)
/* 059C */ or     $a1, $s0, $zero
/* 05A0 */ addiu  $a2, $zero, -0x1
/* 05A4 */ lw     $t6, 0x0($t8)
/* 05A8 */ lw     $t9, 0x48($t6)  # gDLL_animseq[17]
/* 05AC */ jalr   $t9
/* 05B0 */ nop
/* 05B4 */ lw     $gp, 0x28($sp)
/* 05B8 */ sw     $zero, 0x10($sp)
/* 05BC */ sw     $zero, 0x14($sp)
/* 05C0 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 05C4 */ sw     $zero, 0x18($sp)
/* 05C8 */ or     $a0, $zero, $zero
/* 05CC */ lw     $t7, 0x0($t7)
/* 05D0 */ addiu  $a1, $zero, 0x343
/* 05D4 */ addiu  $a2, $zero, 0x57
/* 05D8 */ lw     $t8, 0x0($t7)
/* 05DC */ or     $a3, $zero, $zero
/* 05E0 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 05E4 */ jalr   $t9
/* 05E8 */ nop
/* 05EC */ lw     $gp, 0x28($sp)
/* 05F0 */ sw     $zero, 0x10($sp)
/* 05F4 */ sw     $zero, 0x14($sp)
/* 05F8 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 05FC */ sw     $zero, 0x18($sp)
/* 0600 */ or     $a0, $s0, $zero
/* 0604 */ lw     $t6, 0x0($t6)
/* 0608 */ addiu  $a1, $zero, 0x33F
/* 060C */ addiu  $a2, $zero, 0x7F
/* 0610 */ lw     $t7, 0x0($t6)
/* 0614 */ or     $a3, $zero, $zero
/* 0618 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 061C */ jalr   $t9
/* 0620 */ nop
/* 0624 */ lw     $gp, 0x28($sp)
/* 0628 */ b      .L670
/* 062C */ lw     $t0, 0x54($sp)
.L630:
/* 0630 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0634 */ sw     $zero, 0x10($sp)
/* 0638 */ sw     $zero, 0x14($sp)
/* 063C */ lw     $t8, 0x0($t8)
/* 0640 */ sw     $zero, 0x18($sp)
/* 0644 */ sw     $t0, 0x54($sp)
/* 0648 */ lw     $t6, 0x0($t8)
/* 064C */ or     $a0, $s0, $zero
/* 0650 */ addiu  $a1, $zero, 0x33F
/* 0654 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 0658 */ addiu  $a2, $zero, 0x1E
/* 065C */ or     $a3, $zero, $zero
/* 0660 */ jalr   $t9
/* 0664 */ nop
/* 0668 */ lw     $gp, 0x28($sp)
/* 066C */ lw     $t0, 0x54($sp)
.L670:
/* 0670 */ lw     $t7, 0x50($sp)
/* 0674 */ b      .L8D4
/* 0678 */ sw     $t7, 0x1C($t0)
.L67C:
/* 067C */ lw     $t8, 0x50($sp)
.L680:
/* 0680 */ lw     $t7, 0x50($sp)
/* 0684 */ bne    $t8, $v0, .L714
/* 0688 */ nop
/* 068C */ lw     $t6, 0x1C($t0)
/* 0690 */ beq    $t8, $t6, .L714
/* 0694 */ nop
/* 0698 */ lw     $t9, 0x0($t2)
/* 069C */ lbu    $a0, 0x23($t0)
/* 06A0 */ sw     $t0, 0x54($sp)
/* 06A4 */ lw     $t7, 0x68($t9)
/* 06A8 */ addiu  $a1, $sp, 0x44
/* 06AC */ addiu  $a2, $sp, 0x4C
/* 06B0 */ lw     $t8, 0x0($t7)
/* 06B4 */ lw     $t9, 0x24($t8)
/* 06B8 */ jalr   $t9
/* 06BC */ nop
/* 06C0 */ lwc1   $f8, 0x44($sp)
/* 06C4 */ lwc1   $f6, 0xC($s0)
/* 06C8 */ lui    $at, 0x4140
/* 06CC */ mtc1   $at, $f0
/* 06D0 */ sub.s  $f10, $f8, $f6
/* 06D4 */ lw     $t0, 0x54($sp)
/* 06D8 */ lw     $gp, 0x28($sp)
/* 06DC */ div.s  $f18, $f10, $f0
/* 06E0 */ swc1   $f18, 0xC($t0)
/* 06E4 */ lwc1   $f4, 0x14($s0)
/* 06E8 */ lwc1   $f16, 0x4C($sp)
/* 06EC */ sub.s  $f8, $f16, $f4
/* 06F0 */ div.s  $f6, $f8, $f0
/* 06F4 */ swc1   $f6, 0x14($t0)
/* 06F8 */ lwc1   $f10, 0xC($s0)
/* 06FC */ swc1   $f10, 0x0($t0)
/* 0700 */ lwc1   $f18, 0x14($s0)
/* 0704 */ swc1   $f18, 0x8($t0)
/* 0708 */ lw     $t6, 0x50($sp)
/* 070C */ b      .L8D4
/* 0710 */ sw     $t6, 0x1C($t0)
.L714:
/* 0714 */ bnez   $t7, .L744
/* 0718 */ lw     $t6, 0x50($sp)
/* 071C */ lw     $t8, 0x1C($t0)
/* 0720 */ beql   $t7, $t8, .L748
/* 0724 */ addiu  $at, $zero, 0x2
/* 0728 */ mtc1   $zero, $f0
/* 072C */ nop
/* 0730 */ swc1   $f0, 0xC($t0)
/* 0734 */ swc1   $f0, 0x14($t0)
/* 0738 */ lw     $t9, 0x50($sp)
/* 073C */ b      .L8D4
/* 0740 */ sw     $t9, 0x1C($t0)
.L744:
/* 0744 */ addiu  $at, $zero, 0x2
.L748:
/* 0748 */ bne    $t6, $at, .L7A4
/* 074C */ lw     $t8, 0x50($sp)
/* 0750 */ lw     $t7, 0x1C($t0)
/* 0754 */ beq    $t6, $t7, .L7A4
/* 0758 */ nop
/* 075C */ mtc1   $zero, $f0
/* 0760 */ lbu    $a0, 0x23($t0)
/* 0764 */ swc1   $f0, 0xC($t0)
/* 0768 */ swc1   $f0, 0x14($t0)
/* 076C */ lw     $t8, 0x0($t2)
/* 0770 */ lw     $a2, 0x14($s0)
/* 0774 */ lw     $a1, 0xC($s0)
/* 0778 */ sw     $t0, 0x54($sp)
/* 077C */ lw     $t9, 0x68($t8)
/* 0780 */ lw     $t6, 0x0($t9)
/* 0784 */ lw     $t9, 0x2C($t6)
/* 0788 */ jalr   $t9
/* 078C */ nop
/* 0790 */ lw     $t0, 0x54($sp)
/* 0794 */ lw     $t7, 0x50($sp)
/* 0798 */ lw     $gp, 0x28($sp)
/* 079C */ b      .L8D4
/* 07A0 */ sw     $t7, 0x1C($t0)
.L7A4:
/* 07A4 */ bnel   $t8, $t5, .L7C4
/* 07A8 */ lw     $t9, 0x50($sp)
/* 07AC */ lw     $t6, 0x1C($t0)
/* 07B0 */ beql   $t8, $t6, .L7C4
/* 07B4 */ lw     $t9, 0x50($sp)
/* 07B8 */ b      .L8D4
/* 07BC */ sw     $t8, 0x1C($t0)
/* 07C0 */ lw     $t9, 0x50($sp)
.L7C4:
/* 07C4 */ addiu  $at, $zero, 0x4
/* 07C8 */ lw     $v1, 0x50($sp)
/* 07CC */ bnel   $t9, $at, .L830
/* 07D0 */ addiu  $at, $zero, 0x5
/* 07D4 */ lw     $t7, 0x1C($t0)
/* 07D8 */ beql   $t9, $t7, .L830
/* 07DC */ addiu  $at, $zero, 0x5
/* 07E0 */ lw     $t6, 0x0($t2)
/* 07E4 */ lbu    $a0, 0x23($t0)
/* 07E8 */ sw     $t0, 0x54($sp)
/* 07EC */ lw     $t8, 0x68($t6)
/* 07F0 */ addiu  $a1, $sp, 0x44
/* 07F4 */ addiu  $a2, $sp, 0x4C
/* 07F8 */ lw     $t9, 0x0($t8)
/* 07FC */ lw     $t9, 0x24($t9)
/* 0800 */ jalr   $t9
/* 0804 */ nop
/* 0808 */ lwc1   $f16, 0x44($sp)
/* 080C */ lw     $t0, 0x54($sp)
/* 0810 */ lw     $gp, 0x28($sp)
/* 0814 */ swc1   $f16, 0xC($s0)
/* 0818 */ lwc1   $f4, 0x4C($sp)
/* 081C */ swc1   $f4, 0x14($s0)
/* 0820 */ lw     $t7, 0x50($sp)
/* 0824 */ b      .L8D4
/* 0828 */ sw     $t7, 0x1C($t0)
/* 082C */ addiu  $at, $zero, 0x5
.L830:
/* 0830 */ bne    $v1, $at, .L8D4
/* 0834 */ lw     $t6, 0x38($sp)
/* 0838 */ beql   $t6, $zero, .L8D8
/* 083C */ lw     $ra, 0x2C($sp)
/* 0840 */ lw     $t9, GOT_vec3fDistance($gp)
/* 0844 */ addiu  $a0, $s0, 0x18
/* 0848 */ addiu  $a1, $t6, 0x18
/* 084C */ jalr   $t9
/* 0850 */ sw     $t0, 0x54($sp)
/* 0854 */ lui    $at, 0x41F0
/* 0858 */ mtc1   $at, $f8
/* 085C */ lw     $gp, 0x28($sp)
/* 0860 */ lw     $t0, 0x54($sp)
/* 0864 */ c.lt.s $f0, $f8
/* 0868 */ lw     $t2, GOT_data($gp)
/* 086C */ bc1f   .L8D4
/* 0870 */ addiu  $t2, $t2, %lo(data_0)
/* 0874 */ lw     $t8, 0x0($t2)
/* 0878 */ lbu    $a0, 0x23($t0)
/* 087C */ sw     $t0, 0x54($sp)
/* 0880 */ lw     $t9, 0x68($t8)
/* 0884 */ lw     $t7, 0x0($t9)
/* 0888 */ lw     $t9, 0x30($t7)
/* 088C */ jalr   $t9
/* 0890 */ nop
/* 0894 */ lw     $t0, 0x54($sp)
/* 0898 */ lbu    $t6, 0x43($sp)
/* 089C */ lw     $gp, 0x28($sp)
/* 08A0 */ lw     $t8, 0x20($t0)
/* 08A4 */ bnel   $t6, $t8, .L8D8
/* 08A8 */ lw     $ra, 0x2C($sp)
/* 08AC */ lw     $t7, GOT_gDLL_animseq($gp)
/* 08B0 */ addiu  $a0, $zero, 0x1
/* 08B4 */ or     $a1, $s0, $zero
/* 08B8 */ lw     $t7, 0x0($t7)
/* 08BC */ addiu  $a2, $zero, -0x1
/* 08C0 */ lw     $t9, 0x0($t7)
/* 08C4 */ lw     $t9, 0x48($t9)  # gDLL_animseq[17]
/* 08C8 */ jalr   $t9
/* 08CC */ nop
/* 08D0 */ lw     $gp, 0x28($sp)
.L8D4:
/* 08D4 */ lw     $ra, 0x2C($sp)
.L8D8:
/* 08D8 */ lw     $s0, 0x24($sp)
/* 08DC */ addiu  $sp, $sp, 0x58
/* 08E0 */ jr     $ra
/* 08E4 */ nop

# export 2
glabel ECSH_Cup_update
/* 08E8 */ sw     $a0, 0x0($sp)
/* 08EC */ jr     $ra
/* 08F0 */ nop

# export 3
glabel ECSH_Cup_print
/* 08F4 */ lui    $gp, 0x0
/* 08F8 */ ori    $gp, $gp, 0x0
/* 08FC */ nop
/* 0900 */ addiu  $sp, $sp, -0x28
/* 0904 */ sw     $ra, 0x24($sp)
/* 0908 */ sw     $gp, 0x20($sp)
/* 090C */ lb     $t6, 0x3F($sp)
/* 0910 */ lw     $t7, 0x38($sp)
/* 0914 */ lui    $at, 0x3F80
/* 0918 */ beql   $t6, $zero, .L93C
/* 091C */ lw     $ra, 0x24($sp)
/* 0920 */ lw     $t9, GOT_objDrawModel($gp)
/* 0924 */ mtc1   $at, $f18
/* 0928 */ sw     $t7, 0x10($sp)
/* 092C */ jalr   $t9
/* 0930 */ swc1   $f18, 0x14($sp)
/* 0934 */ lw     $gp, 0x20($sp)
/* 0938 */ lw     $ra, 0x24($sp)
.L93C:
/* 093C */ addiu  $sp, $sp, 0x28
/* 0940 */ jr     $ra
/* 0944 */ nop

# export 4
glabel ECSH_Cup_free
/* 0948 */ lui    $gp, 0x0
/* 094C */ ori    $gp, $gp, 0x0
/* 0950 */ nop
/* 0954 */ addiu  $sp, $sp, -0x20
/* 0958 */ sw     $ra, 0x1C($sp)
/* 095C */ sw     $gp, 0x18($sp)
/* 0960 */ sw     $a1, 0x24($sp)
/* 0964 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 0968 */ lw     $t6, 0x0($t6)
/* 096C */ lw     $t7, 0x0($t6)
/* 0970 */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 0974 */ jalr   $t9
/* 0978 */ nop
/* 097C */ lw     $gp, 0x18($sp)
/* 0980 */ lw     $ra, 0x1C($sp)
/* 0984 */ addiu  $sp, $sp, 0x20
/* 0988 */ jr     $ra
/* 098C */ nop

# export 5
glabel ECSH_Cup_getModelFlags
/* 0990 */ sw     $a0, 0x0($sp)
/* 0994 */ or     $v0, $zero, $zero
/* 0998 */ jr     $ra
/* 099C */ nop

# export 6
glabel ECSH_Cup_getStateSize
/* 09A0 */ sw     $a0, 0x0($sp)
/* 09A4 */ sw     $a1, 0x4($sp)
/* 09A8 */ addiu  $v0, $zero, 0x2C
/* 09AC */ jr     $ra
/* 09B0 */ nop
/* 09B4 */ nop
/* 09B8 */ nop
/* 09BC */ nop

dll_rodata
ro_0:
    .word 0x3DB851EC  # 0.09f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
