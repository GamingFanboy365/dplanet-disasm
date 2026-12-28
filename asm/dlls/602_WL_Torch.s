# DLL 602 (id 0x8189): WL_Torch (objects: WL_Torch)
# text 0x6B0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   WL_Torch_ctor
dll_dtor   WL_Torch_dtor
dll_export WL_Torch_setup  # 0
dll_export WL_Torch_control  # 1
dll_export WL_Torch_update  # 2
dll_export WL_Torch_print  # 3
dll_export WL_Torch_free  # 4
dll_export WL_Torch_getModelFlags  # 5
dll_export WL_Torch_getStateSize  # 6
dll_header_end

dll_got
got_import dllLoad, 0x10
got_import dllFree, 0x14
got_import func_80023914, 0x18
got_import func_8001621C, 0x1C
got_import gDLL_amsfx, 0x20
got_import D_80092A70, 0x24
got_import D_80092A74, 0x28
got_import func_80002D14, 0x2C
got_import func_80002E94, 0x30
got_import func_8005DD4C, 0x34
got_import func_800036A4, 0x38
got_import D_8008C950, 0x3C
got_import func_8005DE94, 0x40
got_import gDLL_partfx, 0x44
got_import func_80022338, 0x48
got_import gDLL_modgfx, 0x4C
got_import gDLL_expgfx, 0x50
dll_gp_relocs
    .word WL_Torch_setup
    .word WL_Torch_control
    .word WL_Torch_free
dll_data_relocs
dll_got_end

dll_text

glabel WL_Torch_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WL_Torch_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WL_Torch_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x50
/* 0028 */ sw     $s0, 0x1C($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x24($sp)
/* 0034 */ sw     $gp, 0x20($sp)
/* 0038 */ sw     $a2, 0x58($sp)
/* 003C */ lh     $v1, 0x1A($a1)
/* 0040 */ lw     $v0, 0xB8($s0)
/* 0044 */ lui    $at, 0x4296
/* 0048 */ beqz   $v1, .L64
/* 004C */ addiu  $t6, $zero, 0x8C
/* 0050 */ mtc1   $v1, $f4
/* 0054 */ nop
/* 0058 */ cvt.s.w $f6, $f4
/* 005C */ b      .L70
/* 0060 */ swc1   $f6, 0x4($v0)
.L64:
/* 0064 */ mtc1   $at, $f8
/* 0068 */ nop
/* 006C */ swc1   $f8, 0x4($v0)
.L70:
/* 0070 */ lh     $v1, 0x1C($a1)
/* 0074 */ lui    $at, 0xC000
/* 0078 */ beql   $v1, $zero, .L8C
/* 007C */ sh     $t6, 0xE($v0)
/* 0080 */ b      .L8C
/* 0084 */ sh     $v1, 0xE($v0)
/* 0088 */ sh     $t6, 0xE($v0)
.L8C:
/* 008C */ lb     $t7, 0x19($a1)
/* 0090 */ mtc1   $at, $f10
/* 0094 */ addiu  $at, $zero, 0x7F
/* 0098 */ sb     $t7, 0x10($v0)
/* 009C */ swc1   $f10, 0x44($sp)
/* 00A0 */ lbu    $v1, 0x10($v0)
/* 00A4 */ bnez   $v1, .L114
/* 00A8 */ nop
/* 00AC */ lw     $t9, GOT_dllLoad($gp)
/* 00B0 */ addiu  $a0, $zero, 0x1011
/* 00B4 */ addiu  $a1, $zero, 0x1
/* 00B8 */ jalr   $t9
/* 00BC */ nop
/* 00C0 */ sw     $v0, 0x4C($sp)
/* 00C4 */ lui    $at, 0x3F00
/* 00C8 */ mtc1   $at, $f18
/* 00CC */ lwc1   $f16, 0x8($s0)
/* 00D0 */ lw     $gp, 0x20($sp)
/* 00D4 */ addiu  $t8, $zero, -0x1
/* 00D8 */ mul.s  $f4, $f16, $f18
/* 00DC */ lui    $a3, 0x1
/* 00E0 */ ori    $a3, $a3, 0x4
/* 00E4 */ or     $a0, $s0, $zero
/* 00E8 */ addiu  $a1, $zero, 0x1
/* 00EC */ addiu  $a2, $sp, 0x34
/* 00F0 */ swc1   $f4, 0x8($s0)
/* 00F4 */ sw     $zero, 0x14($sp)
/* 00F8 */ sw     $t8, 0x10($sp)
/* 00FC */ lw     $t9, 0x0($v0)
/* 0100 */ lw     $t9, 0x4($t9)
/* 0104 */ jalr   $t9
/* 0108 */ nop
/* 010C */ b      .L1E8
/* 0110 */ lw     $gp, 0x20($sp)
.L114:
/* 0114 */ bne    $v1, $at, .L184
/* 0118 */ nop
/* 011C */ lw     $t9, GOT_dllLoad($gp)
/* 0120 */ addiu  $a0, $zero, 0x1011
/* 0124 */ addiu  $a1, $zero, 0x1
/* 0128 */ jalr   $t9
/* 012C */ nop
/* 0130 */ sw     $v0, 0x4C($sp)
/* 0134 */ lui    $at, 0x3F00
/* 0138 */ mtc1   $at, $f8
/* 013C */ lwc1   $f6, 0x8($s0)
/* 0140 */ lw     $gp, 0x20($sp)
/* 0144 */ addiu  $t0, $zero, -0x1
/* 0148 */ mul.s  $f10, $f6, $f8
/* 014C */ lui    $a3, 0x1
/* 0150 */ ori    $a3, $a3, 0x4
/* 0154 */ or     $a0, $s0, $zero
/* 0158 */ addiu  $a1, $zero, 0x2
/* 015C */ addiu  $a2, $sp, 0x34
/* 0160 */ swc1   $f10, 0x8($s0)
/* 0164 */ sw     $zero, 0x14($sp)
/* 0168 */ sw     $t0, 0x10($sp)
/* 016C */ lw     $t1, 0x0($v0)
/* 0170 */ lw     $t9, 0x4($t1)
/* 0174 */ jalr   $t9
/* 0178 */ nop
/* 017C */ b      .L1E8
/* 0180 */ lw     $gp, 0x20($sp)
.L184:
/* 0184 */ lw     $t9, GOT_dllLoad($gp)
/* 0188 */ addiu  $a0, $zero, 0x100B
/* 018C */ addiu  $a1, $zero, 0x1
/* 0190 */ jalr   $t9
/* 0194 */ nop
/* 0198 */ sw     $v0, 0x4C($sp)
/* 019C */ lui    $at, 0x3F00
/* 01A0 */ mtc1   $at, $f18
/* 01A4 */ lwc1   $f16, 0x8($s0)
/* 01A8 */ lw     $gp, 0x20($sp)
/* 01AC */ addiu  $t2, $zero, -0x1
/* 01B0 */ mul.s  $f4, $f16, $f18
/* 01B4 */ lui    $a3, 0x1
/* 01B8 */ ori    $a3, $a3, 0x4
/* 01BC */ or     $a0, $s0, $zero
/* 01C0 */ addiu  $a1, $zero, 0x2
/* 01C4 */ addiu  $a2, $sp, 0x34
/* 01C8 */ swc1   $f4, 0x8($s0)
/* 01CC */ sw     $zero, 0x14($sp)
/* 01D0 */ sw     $t2, 0x10($sp)
/* 01D4 */ lw     $t3, 0x0($v0)
/* 01D8 */ lw     $t9, 0x4($t3)
/* 01DC */ jalr   $t9
/* 01E0 */ nop
/* 01E4 */ lw     $gp, 0x20($sp)
.L1E8:
/* 01E8 */ lwc1   $f0, 0x8($s0)
/* 01EC */ add.s  $f6, $f0, $f0
/* 01F0 */ swc1   $f6, 0x8($s0)
/* 01F4 */ lw     $t9, GOT_dllFree($gp)
/* 01F8 */ lw     $a0, 0x4C($sp)
/* 01FC */ jalr   $t9
/* 0200 */ nop
/* 0204 */ lhu    $t4, 0xB0($s0)
/* 0208 */ lw     $gp, 0x20($sp)
/* 020C */ ori    $t5, $t4, 0x2000
/* 0210 */ sh     $t5, 0xB0($s0)
/* 0214 */ lw     $ra, 0x24($sp)
/* 0218 */ lw     $s0, 0x1C($sp)
/* 021C */ jr     $ra
/* 0220 */ addiu  $sp, $sp, 0x50

# export 1
glabel WL_Torch_control
/* 0224 */ lui    $gp, 0x0
/* 0228 */ ori    $gp, $gp, 0x0
/* 022C */ nop
/* 0230 */ addiu  $sp, $sp, -0x98
/* 0234 */ sw     $s0, 0x28($sp)
/* 0238 */ or     $s0, $a0, $zero
/* 023C */ sw     $ra, 0x34($sp)
/* 0240 */ sw     $gp, 0x30($sp)
/* 0244 */ sw     $s1, 0x2C($sp)
/* 0248 */ lw     $s1, 0xB8($s0)
/* 024C */ addiu  $at, $zero, 0x2
/* 0250 */ lbu    $t6, 0x10($s1)
/* 0254 */ bne    $t6, $at, .L268
/* 0258 */ nop
/* 025C */ lh     $t7, 0x0($s0)
/* 0260 */ addiu  $t8, $t7, 0x32
/* 0264 */ sh     $t8, 0x0($s0)
.L268:
/* 0268 */ lw     $t9, GOT_func_80023914($gp)
/* 026C */ jalr   $t9
/* 0270 */ nop
/* 0274 */ lw     $gp, 0x30($sp)
/* 0278 */ addiu  $a0, $v0, 0x18
/* 027C */ addiu  $a1, $s0, 0x18
/* 0280 */ lw     $t9, GOT_func_8001621C($gp)
/* 0284 */ jalr   $t9
/* 0288 */ nop
/* 028C */ lw     $a0, 0x8($s1)
/* 0290 */ lw     $gp, 0x30($sp)
/* 0294 */ lui    $at, 0x42B4
/* 0298 */ bnel   $a0, $zero, .L2FC
/* 029C */ mtc1   $at, $f6
/* 02A0 */ lui    $at, 0x42B4
/* 02A4 */ mtc1   $at, $f4
/* 02A8 */ nop
/* 02AC */ c.lt.s $f0, $f4
/* 02B0 */ nop
/* 02B4 */ bc1fl  .L334
/* 02B8 */ lbu    $t3, 0x10($s1)
/* 02BC */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 02C0 */ sw     $zero, 0x10($sp)
/* 02C4 */ sw     $zero, 0x14($sp)
/* 02C8 */ lw     $t9, 0x0($t9)
/* 02CC */ sw     $zero, 0x18($sp)
/* 02D0 */ or     $a0, $s0, $zero
/* 02D4 */ lw     $t0, 0x0($t9)
/* 02D8 */ addiu  $a1, $zero, 0x1D3
/* 02DC */ addiu  $a2, $zero, 0x7F
/* 02E0 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 02E4 */ addiu  $a3, $s1, 0x8
/* 02E8 */ jalr   $t9
/* 02EC */ nop
/* 02F0 */ b      .L330
/* 02F4 */ lw     $gp, 0x30($sp)
/* 02F8 */ mtc1   $at, $f6
.L2FC:
/* 02FC */ nop
/* 0300 */ c.le.s $f6, $f0
/* 0304 */ nop
/* 0308 */ bc1fl  .L334
/* 030C */ lbu    $t3, 0x10($s1)
/* 0310 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0314 */ lw     $t1, 0x0($t1)
/* 0318 */ lw     $t2, 0x0($t1)
/* 031C */ lw     $t9, 0x1C($t2)  # gDLL_amsfx[6]
/* 0320 */ jalr   $t9
/* 0324 */ nop
/* 0328 */ lw     $gp, 0x30($sp)
/* 032C */ sw     $zero, 0x8($s1)
.L330:
/* 0330 */ lbu    $t3, 0x10($s1)
.L334:
/* 0334 */ addiu  $at, $zero, 0x2
/* 0338 */ addiu  $a3, $sp, 0x64
/* 033C */ beq    $t3, $at, .L580
/* 0340 */ addiu  $t4, $sp, 0x60
/* 0344 */ lw     $at, GOT_D_80092A70($gp)
/* 0348 */ lwc1   $f16, 0x14($s0)
/* 034C */ lwc1   $f8, 0xC($s0)
/* 0350 */ lwc1   $f10, 0x0($at)
/* 0354 */ lw     $at, GOT_D_80092A74($gp)
/* 0358 */ lwc1   $f14, 0x10($s0)
/* 035C */ sub.s  $f12, $f8, $f10
/* 0360 */ lwc1   $f18, 0x0($at)
/* 0364 */ lw     $t9, GOT_func_80002D14($gp)
/* 0368 */ addiu  $t5, $sp, 0x5C
/* 036C */ sub.s  $f0, $f16, $f18
/* 0370 */ sw     $t5, 0x14($sp)
/* 0374 */ swc1   $f12, 0x58($sp)
/* 0378 */ sw     $t4, 0x10($sp)
/* 037C */ mfc1   $a2, $f0
/* 0380 */ swc1   $f0, 0x50($sp)
/* 0384 */ jalr   $t9
/* 0388 */ swc1   $f14, 0x54($sp)
/* 038C */ lw     $gp, 0x30($sp)
/* 0390 */ addiu  $t6, $sp, 0x70
/* 0394 */ sw     $t6, 0x10($sp)
/* 0398 */ lw     $t9, GOT_func_80002E94($gp)
/* 039C */ lwc1   $f12, 0x64($sp)
/* 03A0 */ lwc1   $f14, 0x60($sp)
/* 03A4 */ lw     $a2, 0x5C($sp)
/* 03A8 */ addiu  $a3, $sp, 0x74
/* 03AC */ jalr   $t9
/* 03B0 */ sw     $zero, 0x14($sp)
/* 03B4 */ lw     $gp, 0x30($sp)
/* 03B8 */ lw     $a0, 0x74($sp)
/* 03BC */ lw     $a1, 0x70($sp)
/* 03C0 */ lw     $t9, GOT_func_8005DD4C($gp)
/* 03C4 */ or     $a2, $s0, $zero
/* 03C8 */ jalr   $t9
/* 03CC */ nop
/* 03D0 */ lw     $gp, 0x30($sp)
/* 03D4 */ sw     $v0, 0x68($sp)
/* 03D8 */ lw     $a2, 0x14($s0)
/* 03DC */ lw     $t9, GOT_func_800036A4($gp)
/* 03E0 */ lwc1   $f14, 0x10($s0)
/* 03E4 */ lwc1   $f12, 0xC($s0)
/* 03E8 */ addiu  $t7, $sp, 0x48
/* 03EC */ addiu  $t8, $sp, 0x44
/* 03F0 */ sw     $t8, 0x14($sp)
/* 03F4 */ sw     $t7, 0x10($sp)
/* 03F8 */ jalr   $t9
/* 03FC */ addiu  $a3, $sp, 0x4C
/* 0400 */ lui    $at, 0x41A0
/* 0404 */ mtc1   $at, $f0
/* 0408 */ lwc1   $f4, 0x4C($sp)
/* 040C */ lwc1   $f8, 0x48($sp)
/* 0410 */ lwc1   $f16, 0x44($sp)
/* 0414 */ mul.s  $f6, $f4, $f0
/* 0418 */ lwc1   $f2, 0x50($sp)
/* 041C */ lw     $gp, 0x30($sp)
/* 0420 */ mul.s  $f10, $f8, $f0
/* 0424 */ lwc1   $f12, 0x58($sp)
/* 0428 */ lw     $t9, GOT_func_80002D14($gp)
/* 042C */ mul.s  $f18, $f16, $f0
/* 0430 */ lwc1   $f14, 0x54($sp)
/* 0434 */ addiu  $t0, $sp, 0x60
/* 0438 */ addiu  $t1, $sp, 0x5C
/* 043C */ sw     $t1, 0x14($sp)
/* 0440 */ sw     $t0, 0x10($sp)
/* 0444 */ addiu  $a3, $sp, 0x64
/* 0448 */ add.s  $f2, $f2, $f18
/* 044C */ add.s  $f12, $f12, $f6
/* 0450 */ mfc1   $a2, $f2
/* 0454 */ jalr   $t9
/* 0458 */ add.s  $f14, $f14, $f10
/* 045C */ lw     $gp, 0x30($sp)
/* 0460 */ addiu  $t2, $sp, 0x6C
/* 0464 */ sw     $t2, 0x14($sp)
/* 0468 */ lw     $t9, GOT_func_80002E94($gp)
/* 046C */ lwc1   $f12, 0x64($sp)
/* 0470 */ lwc1   $f14, 0x60($sp)
/* 0474 */ lw     $a2, 0x5C($sp)
/* 0478 */ or     $a3, $zero, $zero
/* 047C */ jalr   $t9
/* 0480 */ sw     $zero, 0x10($sp)
/* 0484 */ lh     $v0, 0xC($s1)
/* 0488 */ lw     $gp, 0x30($sp)
/* 048C */ blez   $v0, .L4A8
/* 0490 */ nop
/* 0494 */ lw     $t9, GOT_D_8008C950($gp)
/* 0498 */ lbu    $t9, 0x0($t9)
/* 049C */ subu   $t3, $v0, $t9
/* 04A0 */ b      .L580
/* 04A4 */ sh     $t3, 0xC($s1)
.L4A8:
/* 04A8 */ lw     $t9, GOT_func_8005DE94($gp)
/* 04AC */ lw     $a0, 0x74($sp)
/* 04B0 */ lw     $a1, 0x70($sp)
/* 04B4 */ jalr   $t9
/* 04B8 */ nop
/* 04BC */ beqz   $v0, .L578
/* 04C0 */ lw     $gp, 0x30($sp)
/* 04C4 */ lw     $v0, 0x6C($sp)
/* 04C8 */ lw     $t4, 0x68($sp)
/* 04CC */ blez   $v0, .L578
/* 04D0 */ slt    $at, $v0, $t4
/* 04D4 */ beql   $at, $zero, .L57C
/* 04D8 */ addiu  $t3, $zero, 0x3C
/* 04DC */ mtc1   $zero, $f0
/* 04E0 */ lui    $at, 0x4150
/* 04E4 */ mtc1   $at, $f4
/* 04E8 */ swc1   $f0, 0x84($sp)
/* 04EC */ swc1   $f0, 0x8C($sp)
/* 04F0 */ swc1   $f4, 0x88($sp)
/* 04F4 */ lbu    $t5, 0x10($s1)
/* 04F8 */ addiu  $at, $zero, 0x7F
/* 04FC */ bne    $t5, $at, .L540
/* 0500 */ nop
/* 0504 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 0508 */ addiu  $t6, $zero, -0x1
/* 050C */ sw     $t6, 0x10($sp)
/* 0510 */ lw     $t7, 0x0($t7)
/* 0514 */ sw     $zero, 0x14($sp)
/* 0518 */ or     $a0, $s0, $zero
/* 051C */ lw     $t8, 0x0($t7)
/* 0520 */ addiu  $a1, $zero, 0x741
/* 0524 */ addiu  $a2, $sp, 0x78
/* 0528 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 052C */ addiu  $a3, $zero, 0x12
/* 0530 */ jalr   $t9
/* 0534 */ nop
/* 0538 */ b      .L578
/* 053C */ lw     $gp, 0x30($sp)
.L540:
/* 0540 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 0544 */ addiu  $t0, $zero, -0x1
/* 0548 */ sw     $t0, 0x10($sp)
/* 054C */ lw     $t1, 0x0($t1)
/* 0550 */ sw     $zero, 0x14($sp)
/* 0554 */ or     $a0, $s0, $zero
/* 0558 */ lw     $t2, 0x0($t1)
/* 055C */ addiu  $a1, $zero, 0x1F7
/* 0560 */ addiu  $a2, $sp, 0x78
/* 0564 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0568 */ addiu  $a3, $zero, 0x12
/* 056C */ jalr   $t9
/* 0570 */ nop
/* 0574 */ lw     $gp, 0x30($sp)
.L578:
/* 0578 */ addiu  $t3, $zero, 0x3C
.L57C:
/* 057C */ sh     $t3, 0xC($s1)
.L580:
/* 0580 */ lw     $ra, 0x34($sp)
/* 0584 */ lw     $s0, 0x28($sp)
/* 0588 */ lw     $s1, 0x2C($sp)
/* 058C */ jr     $ra
/* 0590 */ addiu  $sp, $sp, 0x98

# export 2
glabel WL_Torch_update
/* 0594 */ sw     $a0, 0x0($sp)
/* 0598 */ jr     $ra
/* 059C */ nop

# export 3
glabel WL_Torch_print
/* 05A0 */ sw     $a0, 0x0($sp)
/* 05A4 */ sw     $a1, 0x4($sp)
/* 05A8 */ sw     $a2, 0x8($sp)
/* 05AC */ sw     $a3, 0xC($sp)
/* 05B0 */ jr     $ra
/* 05B4 */ nop

# export 4
glabel WL_Torch_free
/* 05B8 */ lui    $gp, 0x0
/* 05BC */ ori    $gp, $gp, 0x0
/* 05C0 */ nop
/* 05C4 */ addiu  $sp, $sp, -0x28
/* 05C8 */ sw     $ra, 0x1C($sp)
/* 05CC */ sw     $gp, 0x18($sp)
/* 05D0 */ sw     $a0, 0x28($sp)
/* 05D4 */ sw     $a1, 0x2C($sp)
/* 05D8 */ lw     $t6, 0x28($sp)
/* 05DC */ lw     $v0, 0xB8($t6)
/* 05E0 */ lw     $a2, 0x8($v0)
/* 05E4 */ beql   $a2, $zero, .L618
/* 05E8 */ lw     $t0, 0x2C($sp)
/* 05EC */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 05F0 */ sw     $v0, 0x24($sp)
/* 05F4 */ or     $a0, $a2, $zero
/* 05F8 */ lw     $t7, 0x0($t7)
/* 05FC */ lw     $t8, 0x0($t7)
/* 0600 */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 0604 */ jalr   $t9
/* 0608 */ nop
/* 060C */ lw     $gp, 0x18($sp)
/* 0610 */ lw     $v0, 0x24($sp)
/* 0614 */ lw     $t0, 0x2C($sp)
.L618:
/* 0618 */ bnez   $t0, .L63C
/* 061C */ nop
/* 0620 */ lw     $a0, 0x0($v0)
/* 0624 */ beqz   $a0, .L63C
/* 0628 */ nop
/* 062C */ lw     $t9, GOT_func_80022338($gp)
/* 0630 */ jalr   $t9
/* 0634 */ nop
/* 0638 */ lw     $gp, 0x18($sp)
.L63C:
/* 063C */ lw     $t1, GOT_gDLL_modgfx($gp)
/* 0640 */ lw     $a0, 0x28($sp)
/* 0644 */ lw     $t1, 0x0($t1)
/* 0648 */ lw     $t2, 0x0($t1)
/* 064C */ lw     $t9, 0x18($t2)  # gDLL_modgfx[5]
/* 0650 */ jalr   $t9
/* 0654 */ nop
/* 0658 */ lw     $gp, 0x18($sp)
/* 065C */ lw     $a0, 0x28($sp)
/* 0660 */ lw     $t3, GOT_gDLL_expgfx($gp)
/* 0664 */ lw     $t3, 0x0($t3)
/* 0668 */ lw     $t4, 0x0($t3)
/* 066C */ lw     $t9, 0x14($t4)  # gDLL_expgfx[4]
/* 0670 */ jalr   $t9
/* 0674 */ nop
/* 0678 */ lw     $gp, 0x18($sp)
/* 067C */ lw     $ra, 0x1C($sp)
/* 0680 */ addiu  $sp, $sp, 0x28
/* 0684 */ jr     $ra
/* 0688 */ nop

# export 5
glabel WL_Torch_getModelFlags
/* 068C */ sw     $a0, 0x0($sp)
/* 0690 */ addiu  $v0, $zero, 0x1
/* 0694 */ jr     $ra
/* 0698 */ nop

# export 6
glabel WL_Torch_getStateSize
/* 069C */ sw     $a0, 0x0($sp)
/* 06A0 */ sw     $a1, 0x4($sp)
/* 06A4 */ addiu  $v0, $zero, 0x14
/* 06A8 */ jr     $ra
/* 06AC */ nop
