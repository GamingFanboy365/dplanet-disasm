# DLL 623 (id 0x819E): VFP_statueball (objects: VFP_statueball)
# text 0x750, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   VFP_statueball_ctor
dll_dtor   VFP_statueball_dtor
dll_export VFP_statueball_setup  # 0
dll_export VFP_statueball_control  # 1
dll_export VFP_statueball_update  # 2
dll_export VFP_statueball_print  # 3
dll_export VFP_statueball_free  # 4
dll_export VFP_statueball_getModelFlags  # 5
dll_export VFP_statueball_getStateSize  # 6
dll_header_end

dll_got
got_import D_8008C958, 0x10
got_import func_800147EC, 0x14
got_import gDLL_partfx, 0x18
got_import func_80023914, 0x1C
got_import func_8001621C, 0x20
got_import gDLL_amsfx, 0x24
got_import func_80025F40, 0x28
got_import func_80014670, 0x2C
got_import func_800233F4, 0x30
got_import func_800213EC, 0x34
got_import gDLL_expgfx, 0x38
got_import func_80022338, 0x3C
dll_gp_relocs
    .word VFP_statueball_control
    .word VFP_statueball_free
dll_data_relocs
dll_got_end

dll_text

glabel VFP_statueball_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel VFP_statueball_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel VFP_statueball_setup
/* 0018 */ sw     $a2, 0x8($sp)
/* 001C */ lw     $v0, 0xB8($a0)
/* 0020 */ lh     $t6, 0x1E($a1)
/* 0024 */ addiu  $t7, $zero, 0x19
/* 0028 */ sh     $t7, 0x6($v0)
/* 002C */ sh     $t6, 0x4($v0)
/* 0030 */ lhu    $t8, 0xB0($a0)
/* 0034 */ ori    $t9, $t8, 0x4000
/* 0038 */ sh     $t9, 0xB0($a0)
/* 003C */ jr     $ra
/* 0040 */ nop

# export 1
glabel VFP_statueball_control
/* 0044 */ lui    $gp, 0x0
/* 0048 */ ori    $gp, $gp, 0x0
/* 004C */ nop
/* 0050 */ addiu  $sp, $sp, -0x60
/* 0054 */ sw     $s0, 0x28($sp)
/* 0058 */ or     $s0, $a0, $zero
/* 005C */ sw     $ra, 0x34($sp)
/* 0060 */ sw     $gp, 0x30($sp)
/* 0064 */ sw     $s1, 0x2C($sp)
/* 0068 */ lw     $at, GOT_D_8008C958($gp)
/* 006C */ lw     $t6, 0x4C($s0)
/* 0070 */ lwc1   $f4, 0x0($at)
/* 0074 */ sw     $t6, 0x54($sp)
/* 0078 */ lw     $s1, 0xB8($s0)
/* 007C */ trunc.w.s $f6, $f4
/* 0080 */ sw     $zero, 0x44($sp)
/* 0084 */ lh     $t7, 0x6($s1)
/* 0088 */ mfc1   $t1, $f6
/* 008C */ nop
/* 0090 */ subu   $t2, $t7, $t1
/* 0094 */ sh     $t2, 0x6($s1)
/* 0098 */ lh     $t3, 0x6($s1)
/* 009C */ bgtz   $t3, .L134
/* 00A0 */ addiu  $t4, $zero, 0x19
/* 00A4 */ sh     $t4, 0x6($s1)
/* 00A8 */ lw     $t9, GOT_func_800147EC($gp)
/* 00AC */ lh     $a0, 0x4($s1)
/* 00B0 */ jalr   $t9
/* 00B4 */ nop
/* 00B8 */ beqz   $v0, .LFC
/* 00BC */ lw     $gp, 0x30($sp)
/* 00C0 */ lw     $t6, GOT_gDLL_partfx($gp)
/* 00C4 */ addiu  $t5, $zero, -0x1
/* 00C8 */ sw     $t5, 0x10($sp)
/* 00CC */ lw     $t6, 0x0($t6)
/* 00D0 */ sw     $zero, 0x14($sp)
/* 00D4 */ or     $a0, $s0, $zero
/* 00D8 */ lw     $t8, 0x0($t6)
/* 00DC */ addiu  $a1, $zero, 0x3A7
/* 00E0 */ or     $a2, $zero, $zero
/* 00E4 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 00E8 */ or     $a3, $zero, $zero
/* 00EC */ jalr   $t9
/* 00F0 */ nop
/* 00F4 */ b      .L134
/* 00F8 */ lw     $gp, 0x30($sp)
.LFC:
/* 00FC */ lw     $t7, GOT_gDLL_partfx($gp)
/* 0100 */ addiu  $t0, $zero, -0x1
/* 0104 */ sw     $t0, 0x10($sp)
/* 0108 */ lw     $t7, 0x0($t7)
/* 010C */ sw     $zero, 0x14($sp)
/* 0110 */ or     $a0, $s0, $zero
/* 0114 */ lw     $t1, 0x0($t7)
/* 0118 */ addiu  $a1, $zero, 0x396
/* 011C */ or     $a2, $zero, $zero
/* 0120 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 0124 */ or     $a3, $zero, $zero
/* 0128 */ jalr   $t9
/* 012C */ nop
/* 0130 */ lw     $gp, 0x30($sp)
.L134:
/* 0134 */ lw     $t9, GOT_func_80023914($gp)
/* 0138 */ jalr   $t9
/* 013C */ nop
/* 0140 */ lw     $gp, 0x30($sp)
/* 0144 */ addiu  $a0, $v0, 0x18
/* 0148 */ addiu  $a1, $s0, 0x18
/* 014C */ lw     $t9, GOT_func_8001621C($gp)
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lw     $a0, 0x8($s1)
/* 015C */ lw     $gp, 0x30($sp)
/* 0160 */ lui    $at, 0x42B4
/* 0164 */ bnel   $a0, $zero, .L1D4
/* 0168 */ mtc1   $at, $f10
/* 016C */ lui    $at, 0x433E
/* 0170 */ mtc1   $at, $f8
/* 0174 */ nop
/* 0178 */ c.lt.s $f0, $f8
/* 017C */ nop
/* 0180 */ bc1f   .L214
/* 0184 */ nop
/* 0188 */ lbu    $t2, 0xD($s1)
/* 018C */ beqz   $t2, .L214
/* 0190 */ nop
/* 0194 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0198 */ sw     $zero, 0x10($sp)
/* 019C */ sw     $zero, 0x14($sp)
/* 01A0 */ lw     $t3, 0x0($t3)
/* 01A4 */ sw     $zero, 0x18($sp)
/* 01A8 */ or     $a0, $s0, $zero
/* 01AC */ lw     $t4, 0x0($t3)
/* 01B0 */ addiu  $a1, $zero, 0x1D3
/* 01B4 */ addiu  $a2, $zero, 0x7F
/* 01B8 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 01BC */ addiu  $a3, $s1, 0x8
/* 01C0 */ jalr   $t9
/* 01C4 */ nop
/* 01C8 */ b      .L214
/* 01CC */ lw     $gp, 0x30($sp)
/* 01D0 */ mtc1   $at, $f10
.L1D4:
/* 01D4 */ nop
/* 01D8 */ c.le.s $f10, $f0
/* 01DC */ nop
/* 01E0 */ bc1f   .L214
/* 01E4 */ nop
/* 01E8 */ lbu    $t5, 0xD($s1)
/* 01EC */ beqz   $t5, .L214
/* 01F0 */ nop
/* 01F4 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 01F8 */ lw     $t6, 0x0($t6)
/* 01FC */ lw     $t8, 0x0($t6)
/* 0200 */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 0204 */ jalr   $t9
/* 0208 */ nop
/* 020C */ lw     $gp, 0x30($sp)
/* 0210 */ sw     $zero, 0x8($s1)
.L214:
/* 0214 */ lw     $v0, GOT_D_8008C958($gp)
/* 0218 */ lh     $t0, 0x0($s0)
/* 021C */ lh     $t6, 0x2($s0)
/* 0220 */ lwc1   $f16, 0x0($v0)
/* 0224 */ or     $a0, $s0, $zero
/* 0228 */ addiu  $a1, $sp, 0x44
/* 022C */ trunc.w.s $f18, $f16
/* 0230 */ or     $a2, $zero, $zero
/* 0234 */ or     $a3, $zero, $zero
/* 0238 */ mfc1   $t3, $f18
/* 023C */ nop
/* 0240 */ sll    $t4, $t3, 6
/* 0244 */ addu   $t4, $t4, $t3
/* 0248 */ sll    $t4, $t4, 1
/* 024C */ addu   $t5, $t0, $t4
/* 0250 */ sh     $t5, 0x0($s0)
/* 0254 */ lwc1   $f4, 0x0($v0)
/* 0258 */ lh     $t0, 0x4($s0)
/* 025C */ trunc.w.s $f6, $f4
/* 0260 */ mfc1   $t1, $f6
/* 0264 */ nop
/* 0268 */ sll    $t2, $t1, 3
/* 026C */ subu   $t2, $t2, $t1
/* 0270 */ sll    $t2, $t2, 3
/* 0274 */ subu   $t2, $t2, $t1
/* 0278 */ sll    $t2, $t2, 1
/* 027C */ addu   $t3, $t6, $t2
/* 0280 */ sh     $t3, 0x2($s0)
/* 0284 */ lwc1   $f8, 0x0($v0)
/* 0288 */ trunc.w.s $f10, $f8
/* 028C */ mfc1   $t9, $f10
/* 0290 */ nop
/* 0294 */ sll    $t7, $t9, 2
/* 0298 */ subu   $t7, $t7, $t9
/* 029C */ sll    $t7, $t7, 3
/* 02A0 */ addu   $t7, $t7, $t9
/* 02A4 */ sll    $t7, $t7, 1
/* 02A8 */ addu   $t1, $t0, $t7
/* 02AC */ sh     $t1, 0x4($s0)
/* 02B0 */ lbu    $t6, 0xD($s1)
/* 02B4 */ sb     $t6, 0xF($s1)
/* 02B8 */ lw     $t9, GOT_func_80025F40($gp)
/* 02BC */ jalr   $t9
/* 02C0 */ nop
/* 02C4 */ lw     $t2, 0x44($sp)
/* 02C8 */ lw     $gp, 0x30($sp)
/* 02CC */ beql   $t2, $zero, .L308
/* 02D0 */ lbu    $t9, 0xD($s1)
/* 02D4 */ beql   $v0, $zero, .L308
/* 02D8 */ lbu    $t9, 0xD($s1)
/* 02DC */ beql   $t2, $zero, .L308
/* 02E0 */ lbu    $t9, 0xD($s1)
/* 02E4 */ lh     $t3, 0x46($t2)
/* 02E8 */ addiu  $at, $zero, 0x14B
/* 02EC */ bnel   $t3, $at, .L308
/* 02F0 */ lbu    $t9, 0xD($s1)
/* 02F4 */ lbu    $t4, 0xD($s1)
/* 02F8 */ addiu  $t5, $zero, 0x1
/* 02FC */ subu   $t8, $t5, $t4
/* 0300 */ sb     $t8, 0xD($s1)
/* 0304 */ lbu    $t9, 0xD($s1)
.L308:
/* 0308 */ beqz   $t9, .L358
/* 030C */ nop
/* 0310 */ lbu    $t0, 0xE($s1)
/* 0314 */ beqz   $t0, .L358
/* 0318 */ nop
/* 031C */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0320 */ sb     $zero, 0xE($s1)
/* 0324 */ sw     $zero, 0x18($sp)
/* 0328 */ lw     $t7, 0x0($t7)
/* 032C */ sw     $zero, 0x14($sp)
/* 0330 */ sw     $zero, 0x10($sp)
/* 0334 */ lw     $t1, 0x0($t7)
/* 0338 */ or     $a0, $s0, $zero
/* 033C */ addiu  $a1, $zero, 0x424
/* 0340 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0344 */ addiu  $a2, $zero, 0x7F
/* 0348 */ or     $a3, $zero, $zero
/* 034C */ jalr   $t9
/* 0350 */ nop
/* 0354 */ lw     $gp, 0x30($sp)
.L358:
/* 0358 */ lw     $t9, GOT_func_800147EC($gp)
/* 035C */ lh     $a0, 0x4($s1)
/* 0360 */ jalr   $t9
/* 0364 */ nop
/* 0368 */ beqz   $v0, .L3D0
/* 036C */ lw     $gp, 0x30($sp)
/* 0370 */ lw     $t6, 0x54($sp)
/* 0374 */ lui    $at, 0x41F0
/* 0378 */ mtc1   $at, $f12
/* 037C */ lwc1   $f16, 0x8($t6)
/* 0380 */ lwc1   $f0, 0xC($s0)
/* 0384 */ sub.s  $f18, $f16, $f12
/* 0388 */ c.lt.s $f18, $f0
/* 038C */ nop
/* 0390 */ bc1f   .L3D0
/* 0394 */ nop
/* 0398 */ lw     $at, GOT_ro($gp)
/* 039C */ lwc1   $f4, %lo(ro_0)($at)
/* 03A0 */ sub.s  $f6, $f0, $f4
/* 03A4 */ swc1   $f6, 0xC($s0)
/* 03A8 */ lw     $t2, 0x54($sp)
/* 03AC */ lwc1   $f10, 0xC($s0)
/* 03B0 */ lwc1   $f8, 0x8($t2)
/* 03B4 */ sub.s  $f2, $f8, $f12
/* 03B8 */ c.lt.s $f10, $f2
/* 03BC */ nop
/* 03C0 */ bc1fl  .L438
/* 03C4 */ lw     $a0, 0x0($s1)
/* 03C8 */ b      .L434
/* 03CC */ swc1   $f2, 0xC($s0)
.L3D0:
/* 03D0 */ lw     $t9, GOT_func_800147EC($gp)
/* 03D4 */ lh     $a0, 0x4($s1)
/* 03D8 */ jalr   $t9
/* 03DC */ nop
/* 03E0 */ bnez   $v0, .L434
/* 03E4 */ lw     $gp, 0x30($sp)
/* 03E8 */ lw     $t3, 0x54($sp)
/* 03EC */ lwc1   $f0, 0xC($s0)
/* 03F0 */ lwc1   $f16, 0x8($t3)
/* 03F4 */ c.lt.s $f0, $f16
/* 03F8 */ nop
/* 03FC */ bc1fl  .L438
/* 0400 */ lw     $a0, 0x0($s1)
/* 0404 */ lw     $at, GOT_ro($gp)
/* 0408 */ lwc1   $f18, %lo(ro_4)($at)
/* 040C */ add.s  $f4, $f0, $f18
/* 0410 */ swc1   $f4, 0xC($s0)
/* 0414 */ lw     $t5, 0x54($sp)
/* 0418 */ lwc1   $f6, 0xC($s0)
/* 041C */ lwc1   $f2, 0x8($t5)
/* 0420 */ c.lt.s $f2, $f6
/* 0424 */ nop
/* 0428 */ bc1fl  .L438
/* 042C */ lw     $a0, 0x0($s1)
/* 0430 */ swc1   $f2, 0xC($s0)
.L434:
/* 0434 */ lw     $a0, 0x0($s1)
.L438:
/* 0438 */ beql   $a0, $zero, .L488
/* 043C */ lbu    $v0, 0xD($s1)
/* 0440 */ lwc1   $f8, 0xC($s0)
/* 0444 */ swc1   $f8, 0xC($a0)
/* 0448 */ lw     $t4, 0x0($s1)
/* 044C */ lwc1   $f10, 0x10($s0)
/* 0450 */ swc1   $f10, 0x10($t4)
/* 0454 */ lw     $t8, 0x0($s1)
/* 0458 */ lwc1   $f16, 0x14($s0)
/* 045C */ swc1   $f16, 0x14($t8)
/* 0460 */ lw     $t7, 0x0($s1)
/* 0464 */ lh     $t0, 0x0($s0)
/* 0468 */ sh     $t0, 0x0($t7)
/* 046C */ lw     $t9, 0x0($s1)
/* 0470 */ lh     $t1, 0x2($s0)
/* 0474 */ sh     $t1, 0x2($t9)
/* 0478 */ lw     $t2, 0x0($s1)
/* 047C */ lh     $t6, 0x4($s0)
/* 0480 */ sh     $t6, 0x4($t2)
/* 0484 */ lbu    $v0, 0xD($s1)
.L488:
/* 0488 */ lbu    $t3, 0xF($s1)
/* 048C */ beql   $t3, $v0, .L690
/* 0490 */ lw     $ra, 0x34($sp)
/* 0494 */ beqz   $v0, .L5E4
/* 0498 */ or     $v1, $zero, $zero
.L49C:
/* 049C */ lw     $t4, GOT_gDLL_partfx($gp)
/* 04A0 */ addiu  $t5, $zero, -0x1
/* 04A4 */ sw     $t5, 0x10($sp)
/* 04A8 */ lw     $t4, 0x0($t4)
/* 04AC */ sw     $zero, 0x14($sp)
/* 04B0 */ sw     $v1, 0x5C($sp)
/* 04B4 */ lw     $t8, 0x0($t4)
/* 04B8 */ or     $a0, $s0, $zero
/* 04BC */ addiu  $a1, $zero, 0x392
/* 04C0 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 04C4 */ or     $a2, $zero, $zero
/* 04C8 */ or     $a3, $zero, $zero
/* 04CC */ jalr   $t9
/* 04D0 */ nop
/* 04D4 */ lw     $v1, 0x5C($sp)
/* 04D8 */ addiu  $at, $zero, 0x28
/* 04DC */ lw     $gp, 0x30($sp)
/* 04E0 */ addiu  $v1, $v1, 0x1
/* 04E4 */ bne    $v1, $at, .L49C
/* 04E8 */ nop
/* 04EC */ lh     $a0, 0x4($s1)
/* 04F0 */ addiu  $at, $zero, -0x1
/* 04F4 */ beql   $a0, $at, .L52C
/* 04F8 */ lw     $t7, 0x0($s1)
/* 04FC */ lw     $t9, GOT_func_800147EC($gp)
/* 0500 */ jalr   $t9
/* 0504 */ nop
/* 0508 */ bnez   $v0, .L528
/* 050C */ lw     $gp, 0x30($sp)
/* 0510 */ lw     $t9, GOT_func_80014670($gp)
/* 0514 */ lh     $a0, 0x4($s1)
/* 0518 */ addiu  $a1, $zero, 0x1
/* 051C */ jalr   $t9
/* 0520 */ nop
/* 0524 */ lw     $gp, 0x30($sp)
.L528:
/* 0528 */ lw     $t7, 0x0($s1)
.L52C:
/* 052C */ addiu  $t0, $zero, 0x1
/* 0530 */ sb     $t0, 0xE($s1)
/* 0534 */ bnel   $t7, $zero, .L690
/* 0538 */ lw     $ra, 0x34($sp)
/* 053C */ lw     $t9, GOT_func_800233F4($gp)
/* 0540 */ addiu  $a0, $zero, 0x28
/* 0544 */ addiu  $a1, $zero, 0x263
/* 0548 */ jalr   $t9
/* 054C */ nop
/* 0550 */ lw     $gp, 0x30($sp)
/* 0554 */ addiu  $v1, $zero, 0xAF
/* 0558 */ addiu  $t1, $zero, 0x4
/* 055C */ addiu  $t6, $zero, 0x2
/* 0560 */ sb     $v1, 0x6($v0)
/* 0564 */ sb     $v1, 0x7($v0)
/* 0568 */ sb     $t1, 0x4($v0)
/* 056C */ sb     $t6, 0x5($v0)
/* 0570 */ lwc1   $f18, 0xC($s0)
/* 0574 */ addiu  $t2, $zero, 0x173
/* 0578 */ addiu  $t3, $zero, -0x1
/* 057C */ swc1   $f18, 0x8($v0)
/* 0580 */ lwc1   $f4, 0x10($s0)
/* 0584 */ or     $a0, $v0, $zero
/* 0588 */ addiu  $a1, $zero, 0x5
/* 058C */ swc1   $f4, 0xC($v0)
/* 0590 */ lwc1   $f6, 0x14($s0)
/* 0594 */ sh     $t2, 0x1E($v0)
/* 0598 */ sh     $t3, 0x22($v0)
/* 059C */ swc1   $f6, 0x10($v0)
/* 05A0 */ lw     $t9, GOT_func_800213EC($gp)
/* 05A4 */ lw     $t5, 0x30($s0)
/* 05A8 */ lb     $a2, 0xAC($s0)
/* 05AC */ addiu  $a3, $zero, -0x1
/* 05B0 */ jalr   $t9
/* 05B4 */ sw     $t5, 0x10($sp)
/* 05B8 */ lw     $gp, 0x30($sp)
/* 05BC */ sw     $v0, 0x0($s1)
/* 05C0 */ lwc1   $f8, 0xC($s0)
/* 05C4 */ swc1   $f8, 0xC($v0)
/* 05C8 */ lw     $t4, 0x0($s1)
/* 05CC */ lwc1   $f10, 0x10($s0)
/* 05D0 */ swc1   $f10, 0x10($t4)
/* 05D4 */ lw     $t8, 0x0($s1)
/* 05D8 */ lwc1   $f16, 0x14($s0)
/* 05DC */ b      .L68C
/* 05E0 */ swc1   $f16, 0x14($t8)
.L5E4:
/* 05E4 */ lw     $a0, 0x8($s1)
/* 05E8 */ beqz   $a0, .L610
/* 05EC */ nop
/* 05F0 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 05F4 */ lw     $t9, 0x0($t9)
/* 05F8 */ lw     $t0, 0x0($t9)
/* 05FC */ lw     $t9, 0x1C($t0)  # gDLL_amsfx[6]
/* 0600 */ jalr   $t9
/* 0604 */ nop
/* 0608 */ lw     $gp, 0x30($sp)
/* 060C */ sw     $zero, 0x8($s1)
.L610:
/* 0610 */ lw     $t7, GOT_gDLL_expgfx($gp)
/* 0614 */ or     $a0, $s0, $zero
/* 0618 */ lw     $t7, 0x0($t7)
/* 061C */ lw     $t1, 0x0($t7)
/* 0620 */ lw     $t9, 0x14($t1)  # gDLL_expgfx[4]
/* 0624 */ jalr   $t9
/* 0628 */ nop
/* 062C */ lh     $a0, 0x4($s1)
/* 0630 */ addiu  $at, $zero, -0x1
/* 0634 */ lw     $gp, 0x30($sp)
/* 0638 */ beql   $a0, $at, .L670
/* 063C */ lw     $a0, 0x0($s1)
/* 0640 */ lw     $t9, GOT_func_800147EC($gp)
/* 0644 */ jalr   $t9
/* 0648 */ nop
/* 064C */ beqz   $v0, .L66C
/* 0650 */ lw     $gp, 0x30($sp)
/* 0654 */ lw     $t9, GOT_func_80014670($gp)
/* 0658 */ lh     $a0, 0x4($s1)
/* 065C */ or     $a1, $zero, $zero
/* 0660 */ jalr   $t9
/* 0664 */ nop
/* 0668 */ lw     $gp, 0x30($sp)
.L66C:
/* 066C */ lw     $a0, 0x0($s1)
.L670:
/* 0670 */ beql   $a0, $zero, .L690
/* 0674 */ lw     $ra, 0x34($sp)
/* 0678 */ lw     $t9, GOT_func_80022338($gp)
/* 067C */ jalr   $t9
/* 0680 */ nop
/* 0684 */ lw     $gp, 0x30($sp)
/* 0688 */ sw     $zero, 0x0($s1)
.L68C:
/* 068C */ lw     $ra, 0x34($sp)
.L690:
/* 0690 */ lw     $s0, 0x28($sp)
/* 0694 */ lw     $s1, 0x2C($sp)
/* 0698 */ jr     $ra
/* 069C */ addiu  $sp, $sp, 0x60

# export 2
glabel VFP_statueball_update
/* 06A0 */ lw     $v0, 0xB8($a0)
/* 06A4 */ lw     $v1, 0x0($v0)
/* 06A8 */ beqz   $v1, .L6C4
/* 06AC */ nop
/* 06B0 */ lh     $t6, 0x6($v1)
/* 06B4 */ andi   $t7, $t6, 0x40
/* 06B8 */ beqz   $t7, .L6C4
/* 06BC */ nop
/* 06C0 */ sw     $zero, 0x0($v0)
.L6C4:
/* 06C4 */ jr     $ra
/* 06C8 */ nop

# export 3
glabel VFP_statueball_print
/* 06CC */ sw     $a0, 0x0($sp)
/* 06D0 */ sw     $a1, 0x4($sp)
/* 06D4 */ sw     $a2, 0x8($sp)
/* 06D8 */ sw     $a3, 0xC($sp)
/* 06DC */ jr     $ra
/* 06E0 */ nop

# export 4
glabel VFP_statueball_free
/* 06E4 */ lui    $gp, 0x0
/* 06E8 */ ori    $gp, $gp, 0x0
/* 06EC */ nop
/* 06F0 */ addiu  $sp, $sp, -0x20
/* 06F4 */ sw     $ra, 0x1C($sp)
/* 06F8 */ sw     $gp, 0x18($sp)
/* 06FC */ sw     $a1, 0x24($sp)
/* 0700 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 0704 */ lw     $t6, 0x0($t6)
/* 0708 */ lw     $t7, 0x0($t6)
/* 070C */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 0710 */ jalr   $t9
/* 0714 */ nop
/* 0718 */ lw     $gp, 0x18($sp)
/* 071C */ lw     $ra, 0x1C($sp)
/* 0720 */ addiu  $sp, $sp, 0x20
/* 0724 */ jr     $ra
/* 0728 */ nop

# export 5
glabel VFP_statueball_getModelFlags
/* 072C */ sw     $a0, 0x0($sp)
/* 0730 */ or     $v0, $zero, $zero
/* 0734 */ jr     $ra
/* 0738 */ nop

# export 6
glabel VFP_statueball_getStateSize
/* 073C */ sw     $a0, 0x0($sp)
/* 0740 */ sw     $a1, 0x4($sp)
/* 0744 */ addiu  $v0, $zero, 0x14
/* 0748 */ jr     $ra
/* 074C */ nop

dll_rodata
ro_0:
    .word 0x3E4CCCCD  # 0.2f
ro_4:
    .word 0x3ECCCCCD  # 0.4f
    .word 0x00000000
    .word 0x00000000
