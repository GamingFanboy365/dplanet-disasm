# DLL 640 (id 0x81AF): DFP_Torch (objects: DFP_Torch)
# text 0xAD0, rodata 0x10, data 0x30, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DFP_Torch_ctor
dll_dtor   DFP_Torch_dtor
dll_export DFP_Torch_setup  # 0
dll_export DFP_Torch_control  # 1
dll_export DFP_Torch_update  # 2
dll_export DFP_Torch_print  # 3
dll_export DFP_Torch_free  # 4
dll_export DFP_Torch_getModelFlags  # 5
dll_export DFP_Torch_getStateSize  # 6
dll_header_end

dll_got
got_import dllLoad, 0x10
got_import func_80023914, 0x14
got_import func_8001621C, 0x18
got_import gDLL_amsfx, 0x1C
got_import func_800456AC, 0x20
got_import func_80025F40, 0x24
got_import D_8008C958, 0x28
got_import dllFree, 0x2C
got_import gDLL_partfx, 0x30
got_import func_800147EC, 0x34
got_import func_80014670, 0x38
got_import gDLL_modgfx, 0x3C
got_import gDLL_expgfx, 0x40
got_import func_80035000, 0x44
got_import func_800037D8, 0x48
got_import sqrtf, 0x4C
got_import func_80007EE0, 0x50
got_import func_80008048, 0x54
got_import mathRnd, 0x58
dll_gp_relocs
    .word DFP_Torch_setup
    .word DFP_Torch_control
    .word DFP_Torch_print
    .word DFP_Torch_free
dll_data_relocs
dll_got_end

dll_text

glabel DFP_Torch_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFP_Torch_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFP_Torch_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x68
/* 0028 */ sw     $s1, 0x24($sp)
/* 002C */ sw     $s0, 0x20($sp)
/* 0030 */ or     $s0, $a0, $zero
/* 0034 */ or     $s1, $a1, $zero
/* 0038 */ sw     $ra, 0x2C($sp)
/* 003C */ sw     $gp, 0x28($sp)
/* 0040 */ sw     $a2, 0x70($sp)
/* 0044 */ lw     $t7, GOT_data($gp)
/* 0048 */ addiu  $t6, $sp, 0x3C
/* 004C */ addiu  $t7, $t7, %lo(data_4)
/* 0050 */ lw     $at, 0x0($t7)
/* 0054 */ lw     $t2, 0x4($t7)
/* 0058 */ sw     $at, 0x0($t6)
/* 005C */ sw     $t2, 0x4($t6)
/* 0060 */ lw     $t2, 0xC($t7)
/* 0064 */ lw     $at, 0x8($t7)
/* 0068 */ addiu  $t7, $zero, 0x1
/* 006C */ sw     $t2, 0xC($t6)
/* 0070 */ sw     $at, 0x8($t6)
/* 0074 */ lb     $t4, 0x18($s1)
/* 0078 */ lw     $t0, 0xB8($s0)
/* 007C */ sll    $t5, $t4, 10
/* 0080 */ sh     $t5, 0x0($s0)
/* 0084 */ lh     $v0, 0x1A($s1)
/* 0088 */ blez   $v0, .LAC
/* 008C */ nop
/* 0090 */ mtc1   $v0, $f4
/* 0094 */ lui    $at, 0x3900
/* 0098 */ mtc1   $at, $f8
/* 009C */ cvt.s.w $f6, $f4
/* 00A0 */ mul.s  $f10, $f6, $f8
/* 00A4 */ b      .LB8
/* 00A8 */ swc1   $f10, 0x8($s0)
.LAC:
/* 00AC */ lw     $at, GOT_ro($gp)
/* 00B0 */ lwc1   $f16, %lo(ro_0)($at)
/* 00B4 */ swc1   $f16, 0x8($s0)
.LB8:
/* 00B8 */ lb     $t9, 0x19($s1)
/* 00BC */ lui    $at, 0xC000
/* 00C0 */ mtc1   $at, $f18
/* 00C4 */ sb     $t9, 0xD($t0)
/* 00C8 */ lh     $t8, 0x1E($s1)
/* 00CC */ sw     $t8, 0x0($t0)
/* 00D0 */ swc1   $f18, 0x5C($sp)
/* 00D4 */ lbu    $t6, 0xD($t0)
/* 00D8 */ bnel   $t6, $zero, .L14C
/* 00DC */ lh     $v1, 0x1C($s1)
/* 00E0 */ sb     $t7, 0xE($t0)
/* 00E4 */ lw     $t9, GOT_dllLoad($gp)
/* 00E8 */ sw     $t0, 0x38($sp)
/* 00EC */ addiu  $a0, $zero, 0x1011
/* 00F0 */ jalr   $t9
/* 00F4 */ addiu  $a1, $zero, 0x1
/* 00F8 */ lh     $v1, 0x1C($s1)
/* 00FC */ lw     $gp, 0x28($sp)
/* 0100 */ lw     $t0, 0x38($sp)
/* 0104 */ bnez   $v1, .L14C
/* 0108 */ addiu  $t2, $zero, -0x1
/* 010C */ sw     $t2, 0x10($sp)
/* 0110 */ sw     $zero, 0x14($sp)
/* 0114 */ sw     $t0, 0x38($sp)
/* 0118 */ lw     $t3, 0x0($v0)
/* 011C */ lui    $a3, 0x1
/* 0120 */ ori    $a3, $a3, 0x4
/* 0124 */ lw     $t9, 0x4($t3)
/* 0128 */ or     $a0, $s0, $zero
/* 012C */ or     $a1, $zero, $zero
/* 0130 */ jalr   $t9
/* 0134 */ addiu  $a2, $sp, 0x4C
/* 0138 */ lw     $gp, 0x28($sp)
/* 013C */ lw     $t0, 0x38($sp)
/* 0140 */ b      .L14C
/* 0144 */ lh     $v1, 0x1C($s1)
/* 0148 */ lh     $v1, 0x1C($s1)
.L14C:
/* 014C */ sb     $v1, 0x11($t0)
/* 0150 */ lhu    $t4, 0xB0($s0)
/* 0154 */ ori    $t5, $t4, 0x2000
/* 0158 */ sh     $t5, 0xB0($s0)
/* 015C */ lw     $ra, 0x2C($sp)
/* 0160 */ lw     $s0, 0x20($sp)
/* 0164 */ lw     $s1, 0x24($sp)
/* 0168 */ jr     $ra
/* 016C */ addiu  $sp, $sp, 0x68

# export 1
glabel DFP_Torch_control
/* 0170 */ lui    $gp, 0x0
/* 0174 */ ori    $gp, $gp, 0x0
/* 0178 */ nop
/* 017C */ addiu  $sp, $sp, -0x78
/* 0180 */ sw     $ra, 0x2C($sp)
/* 0184 */ sw     $gp, 0x28($sp)
/* 0188 */ sw     $s0, 0x24($sp)
/* 018C */ sw     $a0, 0x78($sp)
/* 0190 */ lw     $t8, GOT_data($gp)
/* 0194 */ lw     $t6, 0x78($sp)
/* 0198 */ addiu  $t7, $sp, 0x3C
/* 019C */ addiu  $t8, $t8, %lo(data_14)
/* 01A0 */ lw     $at, 0x0($t8)
/* 01A4 */ lw     $t1, 0x4($t8)
/* 01A8 */ lw     $s0, 0xB8($t6)
/* 01AC */ sw     $at, 0x0($t7)
/* 01B0 */ sw     $t1, 0x4($t7)
/* 01B4 */ lw     $t1, 0xC($t8)
/* 01B8 */ lw     $at, 0x8($t8)
/* 01BC */ sw     $t1, 0xC($t7)
/* 01C0 */ sw     $at, 0x8($t7)
/* 01C4 */ lw     $t9, GOT_func_80023914($gp)
/* 01C8 */ jalr   $t9
/* 01CC */ nop
/* 01D0 */ lw     $gp, 0x28($sp)
/* 01D4 */ lw     $a1, 0x78($sp)
/* 01D8 */ addiu  $a0, $v0, 0x18
/* 01DC */ lw     $t9, GOT_func_8001621C($gp)
/* 01E0 */ addiu  $a1, $a1, 0x18
/* 01E4 */ jalr   $t9
/* 01E8 */ nop
/* 01EC */ lw     $a0, 0x4($s0)
/* 01F0 */ lw     $gp, 0x28($sp)
/* 01F4 */ lui    $at, 0x42B4
/* 01F8 */ bnel   $a0, $zero, .L268
/* 01FC */ mtc1   $at, $f6
/* 0200 */ lui    $at, 0x42B4
/* 0204 */ mtc1   $at, $f4
/* 0208 */ nop
/* 020C */ c.lt.s $f0, $f4
/* 0210 */ nop
/* 0214 */ bc1f   .L2A8
/* 0218 */ nop
/* 021C */ lbu    $t2, 0xE($s0)
/* 0220 */ beqz   $t2, .L2A8
/* 0224 */ nop
/* 0228 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 022C */ sw     $zero, 0x10($sp)
/* 0230 */ sw     $zero, 0x14($sp)
/* 0234 */ lw     $t3, 0x0($t3)
/* 0238 */ sw     $zero, 0x18($sp)
/* 023C */ lw     $a0, 0x78($sp)
/* 0240 */ lw     $t4, 0x0($t3)
/* 0244 */ addiu  $a1, $zero, 0x1D3
/* 0248 */ addiu  $a2, $zero, 0x7F
/* 024C */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0250 */ addiu  $a3, $s0, 0x4
/* 0254 */ jalr   $t9
/* 0258 */ nop
/* 025C */ b      .L2A8
/* 0260 */ lw     $gp, 0x28($sp)
/* 0264 */ mtc1   $at, $f6
.L268:
/* 0268 */ nop
/* 026C */ c.le.s $f6, $f0
/* 0270 */ nop
/* 0274 */ bc1f   .L2A8
/* 0278 */ nop
/* 027C */ lbu    $t5, 0xE($s0)
/* 0280 */ beqz   $t5, .L2A8
/* 0284 */ nop
/* 0288 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 028C */ lw     $t6, 0x0($t6)
/* 0290 */ lw     $t0, 0x0($t6)
/* 0294 */ lw     $t9, 0x1C($t0)  # gDLL_amsfx[6]
/* 0298 */ jalr   $t9
/* 029C */ nop
/* 02A0 */ lw     $gp, 0x28($sp)
/* 02A4 */ sw     $zero, 0x4($s0)
.L2A8:
/* 02A8 */ lw     $t9, GOT_func_800456AC($gp)
/* 02AC */ lw     $a0, 0x78($sp)
/* 02B0 */ jalr   $t9
/* 02B4 */ nop
/* 02B8 */ lbu    $v1, 0xD($s0)
/* 02BC */ lw     $gp, 0x28($sp)
/* 02C0 */ addiu  $at, $zero, 0x1
/* 02C4 */ beql   $v1, $zero, .L6E0
/* 02C8 */ lw     $ra, 0x2C($sp)
/* 02CC */ bne    $v1, $at, .L6DC
/* 02D0 */ lui    $at, 0xC000
/* 02D4 */ mtc1   $at, $f8
/* 02D8 */ or     $a1, $zero, $zero
/* 02DC */ or     $a2, $zero, $zero
/* 02E0 */ swc1   $f8, 0x5C($sp)
/* 02E4 */ lbu    $t7, 0xE($s0)
/* 02E8 */ or     $a3, $zero, $zero
/* 02EC */ sb     $t7, 0x10($s0)
/* 02F0 */ lw     $t9, GOT_func_80025F40($gp)
/* 02F4 */ lw     $a0, 0x78($sp)
/* 02F8 */ jalr   $t9
/* 02FC */ nop
/* 0300 */ beqz   $v0, .L328
/* 0304 */ lw     $gp, 0x28($sp)
/* 0308 */ lbu    $t8, 0xE($s0)
/* 030C */ addiu  $t1, $zero, 0x1
/* 0310 */ addiu  $t4, $zero, 0x7D0
/* 0314 */ subu   $t2, $t1, $t8
/* 0318 */ andi   $t3, $t2, 0xFF
/* 031C */ beqz   $t3, .L328
/* 0320 */ sb     $t2, 0xE($s0)
/* 0324 */ sh     $t4, 0xA($s0)
.L328:
/* 0328 */ lbu    $t5, 0xE($s0)
/* 032C */ beql   $t5, $zero, .L37C
/* 0330 */ lbu    $v1, 0xE($s0)
/* 0334 */ lh     $v0, 0xA($s0)
/* 0338 */ beql   $v0, $zero, .L37C
/* 033C */ lbu    $v1, 0xE($s0)
/* 0340 */ lw     $at, GOT_D_8008C958($gp)
/* 0344 */ lwc1   $f10, 0x0($at)
/* 0348 */ trunc.w.s $f16, $f10
/* 034C */ mfc1   $t0, $f16
/* 0350 */ nop
/* 0354 */ sll    $t9, $t0, 16
/* 0358 */ sra    $t7, $t9, 16
/* 035C */ subu   $t1, $v0, $t7
/* 0360 */ sh     $t1, 0xA($s0)
/* 0364 */ lh     $t8, 0xA($s0)
/* 0368 */ bgtzl  $t8, .L37C
/* 036C */ lbu    $v1, 0xE($s0)
/* 0370 */ sh     $zero, 0xA($s0)
/* 0374 */ sb     $zero, 0xE($s0)
/* 0378 */ lbu    $v1, 0xE($s0)
.L37C:
/* 037C */ beql   $v1, $zero, .L3E0
/* 0380 */ lbu    $t6, 0x10($s0)
/* 0384 */ lh     $t2, 0x8($s0)
/* 0388 */ bgtzl  $t2, .L3E0
/* 038C */ lbu    $t6, 0x10($s0)
/* 0390 */ lbu    $t3, 0xF($s0)
/* 0394 */ beql   $t3, $zero, .L3E0
/* 0398 */ lbu    $t6, 0x10($s0)
/* 039C */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 03A0 */ sb     $zero, 0xF($s0)
/* 03A4 */ sw     $zero, 0x18($sp)
/* 03A8 */ lw     $t4, 0x0($t4)
/* 03AC */ sw     $zero, 0x14($sp)
/* 03B0 */ sw     $zero, 0x10($sp)
/* 03B4 */ lw     $t5, 0x0($t4)
/* 03B8 */ lw     $a0, 0x78($sp)
/* 03BC */ addiu  $a1, $zero, 0x424
/* 03C0 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 03C4 */ addiu  $a2, $zero, 0x7F
/* 03C8 */ or     $a3, $zero, $zero
/* 03CC */ jalr   $t9
/* 03D0 */ nop
/* 03D4 */ lw     $gp, 0x28($sp)
/* 03D8 */ lbu    $v1, 0xE($s0)
/* 03DC */ lbu    $t6, 0x10($s0)
.L3E0:
/* 03E0 */ beql   $t6, $v1, .L6E0
/* 03E4 */ lw     $ra, 0x2C($sp)
/* 03E8 */ beql   $v1, $zero, .L5B8
/* 03EC */ lw     $a0, 0x4($s0)
/* 03F0 */ lw     $t9, GOT_dllLoad($gp)
/* 03F4 */ addiu  $a0, $zero, 0x1011
/* 03F8 */ addiu  $a1, $zero, 0x1
/* 03FC */ jalr   $t9
/* 0400 */ nop
/* 0404 */ sw     $v0, 0x64($sp)
/* 0408 */ lbu    $t0, 0x11($s0)
/* 040C */ addiu  $t4, $zero, -0x1
/* 0410 */ addiu  $t5, $sp, 0x3C
/* 0414 */ sll    $t7, $t0, 1
/* 0418 */ addiu  $t1, $t7, 0x19D
/* 041C */ sw     $t1, 0x40($sp)
/* 0420 */ lbu    $t8, 0x11($s0)
/* 0424 */ sw     $t5, 0x14($sp)
/* 0428 */ sw     $t4, 0x10($sp)
/* 042C */ sll    $t2, $t8, 1
/* 0430 */ addiu  $t3, $t2, 0x19E
/* 0434 */ sw     $t3, 0x44($sp)
/* 0438 */ lw     $t9, 0x0($v0)
/* 043C */ lui    $a3, 0x1
/* 0440 */ lw     $gp, 0x28($sp)
/* 0444 */ lw     $t9, 0x4($t9)
/* 0448 */ ori    $a3, $a3, 0x4
/* 044C */ lw     $a0, 0x78($sp)
/* 0450 */ addiu  $a1, $zero, 0x1
/* 0454 */ jalr   $t9
/* 0458 */ addiu  $a2, $sp, 0x4C
/* 045C */ lw     $gp, 0x28($sp)
/* 0460 */ lw     $a0, 0x64($sp)
/* 0464 */ lw     $t9, GOT_dllFree($gp)
/* 0468 */ jalr   $t9
/* 046C */ nop
/* 0470 */ lw     $gp, 0x28($sp)
/* 0474 */ or     $v1, $zero, $zero
.L478:
/* 0478 */ lw     $t0, GOT_gDLL_partfx($gp)
/* 047C */ addiu  $t6, $zero, -0x1
/* 0480 */ sw     $t6, 0x10($sp)
/* 0484 */ lw     $t0, 0x0($t0)
/* 0488 */ sw     $zero, 0x14($sp)
/* 048C */ sw     $v1, 0x68($sp)
/* 0490 */ lw     $t7, 0x0($t0)
/* 0494 */ lw     $a0, 0x78($sp)
/* 0498 */ addiu  $a1, $zero, 0x1A3
/* 049C */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 04A0 */ or     $a2, $zero, $zero
/* 04A4 */ or     $a3, $zero, $zero
/* 04A8 */ jalr   $t9
/* 04AC */ nop
/* 04B0 */ lw     $v1, 0x68($sp)
/* 04B4 */ addiu  $at, $zero, 0x64
/* 04B8 */ lw     $gp, 0x28($sp)
/* 04BC */ addiu  $v1, $v1, 0x1
/* 04C0 */ bne    $v1, $at, .L478
/* 04C4 */ nop
/* 04C8 */ lw     $a0, 0x0($s0)
/* 04CC */ addiu  $at, $zero, -0x1
/* 04D0 */ beq    $a0, $at, .L504
/* 04D4 */ nop
/* 04D8 */ lw     $t9, GOT_func_800147EC($gp)
/* 04DC */ jalr   $t9
/* 04E0 */ nop
/* 04E4 */ bnez   $v0, .L504
/* 04E8 */ lw     $gp, 0x28($sp)
/* 04EC */ lw     $t9, GOT_func_80014670($gp)
/* 04F0 */ lw     $a0, 0x0($s0)
/* 04F4 */ addiu  $a1, $zero, 0x1
/* 04F8 */ jalr   $t9
/* 04FC */ nop
/* 0500 */ lw     $gp, 0x28($sp)
.L504:
/* 0504 */ lw     $t1, GOT_data($gp)
/* 0508 */ lb     $t1, %lo(data_0)($t1)
/* 050C */ bnez   $t1, .L544
/* 0510 */ nop
/* 0514 */ lbu    $t8, 0x11($s0)
/* 0518 */ bnez   $t8, .L544
/* 051C */ nop
/* 0520 */ lw     $t9, GOT_func_800147EC($gp)
/* 0524 */ lw     $a0, 0x0($s0)
/* 0528 */ jalr   $t9
/* 052C */ nop
/* 0530 */ beqz   $v0, .L544
/* 0534 */ lw     $gp, 0x28($sp)
/* 0538 */ lw     $at, GOT_data($gp)
/* 053C */ addiu  $v0, $zero, 0x1
/* 0540 */ sb     $v0, %lo(data_0)($at)
.L544:
/* 0544 */ lw     $t2, GOT_data($gp)
/* 0548 */ addiu  $v0, $zero, 0x1
/* 054C */ lb     $t2, %lo(data_0)($t2)
/* 0550 */ bnel   $v0, $t2, .L5A4
/* 0554 */ addiu  $v0, $zero, 0x1
/* 0558 */ lbu    $t3, 0x11($s0)
/* 055C */ bnel   $v0, $t3, .L5A4
/* 0560 */ addiu  $v0, $zero, 0x1
/* 0564 */ lw     $t9, GOT_func_800147EC($gp)
/* 0568 */ lw     $a0, 0x0($s0)
/* 056C */ jalr   $t9
/* 0570 */ nop
/* 0574 */ beqz   $v0, .L5A0
/* 0578 */ lw     $gp, 0x28($sp)
/* 057C */ lw     $t9, GOT_func_80014670($gp)
/* 0580 */ addiu  $a0, $zero, 0x5E2
/* 0584 */ addiu  $a1, $zero, 0x1
/* 0588 */ jalr   $t9
/* 058C */ nop
/* 0590 */ lw     $gp, 0x28($sp)
/* 0594 */ addiu  $t4, $zero, 0x2
/* 0598 */ lw     $at, GOT_data($gp)
/* 059C */ sb     $t4, %lo(data_0)($at)
.L5A0:
/* 05A0 */ addiu  $v0, $zero, 0x1
.L5A4:
/* 05A4 */ addiu  $t5, $zero, 0x1
/* 05A8 */ sb     $t5, 0xF($s0)
/* 05AC */ b      .L6DC
/* 05B0 */ sh     $v0, 0x8($s0)
/* 05B4 */ lw     $a0, 0x4($s0)
.L5B8:
/* 05B8 */ beqz   $a0, .L5E0
/* 05BC */ nop
/* 05C0 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 05C4 */ lw     $t6, 0x0($t6)
/* 05C8 */ lw     $t0, 0x0($t6)
/* 05CC */ lw     $t9, 0x1C($t0)  # gDLL_amsfx[6]
/* 05D0 */ jalr   $t9
/* 05D4 */ nop
/* 05D8 */ lw     $gp, 0x28($sp)
/* 05DC */ sw     $zero, 0x4($s0)
.L5E0:
/* 05E0 */ lw     $t7, GOT_gDLL_modgfx($gp)
/* 05E4 */ lw     $a0, 0x78($sp)
/* 05E8 */ lw     $t7, 0x0($t7)
/* 05EC */ lw     $t1, 0x0($t7)
/* 05F0 */ lw     $t9, 0x18($t1)  # gDLL_modgfx[5]
/* 05F4 */ jalr   $t9
/* 05F8 */ nop
/* 05FC */ lw     $gp, 0x28($sp)
/* 0600 */ lw     $a0, 0x78($sp)
/* 0604 */ lw     $t8, GOT_gDLL_expgfx($gp)
/* 0608 */ lw     $t8, 0x0($t8)
/* 060C */ lw     $t2, 0x0($t8)
/* 0610 */ lw     $t9, 0x14($t2)  # gDLL_expgfx[4]
/* 0614 */ jalr   $t9
/* 0618 */ nop
/* 061C */ lw     $a0, 0x0($s0)
/* 0620 */ addiu  $at, $zero, -0x1
/* 0624 */ lw     $gp, 0x28($sp)
/* 0628 */ beq    $a0, $at, .L65C
/* 062C */ nop
/* 0630 */ lw     $t9, GOT_func_800147EC($gp)
/* 0634 */ jalr   $t9
/* 0638 */ nop
/* 063C */ beqz   $v0, .L65C
/* 0640 */ lw     $gp, 0x28($sp)
/* 0644 */ lw     $t9, GOT_func_80014670($gp)
/* 0648 */ lw     $a0, 0x0($s0)
/* 064C */ or     $a1, $zero, $zero
/* 0650 */ jalr   $t9
/* 0654 */ nop
/* 0658 */ lw     $gp, 0x28($sp)
.L65C:
/* 065C */ lw     $v0, GOT_data($gp)
/* 0660 */ addiu  $at, $zero, 0x1
/* 0664 */ lb     $v0, %lo(data_0)($v0)
/* 0668 */ bnel   $v0, $at, .L68C
/* 066C */ addiu  $at, $zero, 0x2
/* 0670 */ lbu    $t3, 0x11($s0)
/* 0674 */ bnel   $t3, $zero, .L68C
/* 0678 */ addiu  $at, $zero, 0x2
/* 067C */ lw     $at, GOT_data($gp)
/* 0680 */ or     $v0, $zero, $zero
/* 0684 */ sb     $zero, %lo(data_0)($at)
/* 0688 */ addiu  $at, $zero, 0x2
.L68C:
/* 068C */ bnel   $v0, $at, .L6E0
/* 0690 */ lw     $ra, 0x2C($sp)
/* 0694 */ lbu    $t4, 0x11($s0)
/* 0698 */ addiu  $at, $zero, 0x1
/* 069C */ bnel   $t4, $at, .L6E0
/* 06A0 */ lw     $ra, 0x2C($sp)
/* 06A4 */ lw     $t9, GOT_func_800147EC($gp)
/* 06A8 */ addiu  $a0, $zero, 0x5E2
/* 06AC */ jalr   $t9
/* 06B0 */ nop
/* 06B4 */ bnez   $v0, .L6DC
/* 06B8 */ lw     $gp, 0x28($sp)
/* 06BC */ lw     $t9, GOT_func_80014670($gp)
/* 06C0 */ addiu  $a0, $zero, 0x5E2
/* 06C4 */ or     $a1, $zero, $zero
/* 06C8 */ jalr   $t9
/* 06CC */ nop
/* 06D0 */ lw     $gp, 0x28($sp)
/* 06D4 */ lw     $at, GOT_data($gp)
/* 06D8 */ sb     $zero, %lo(data_0)($at)
.L6DC:
/* 06DC */ lw     $ra, 0x2C($sp)
.L6E0:
/* 06E0 */ lw     $s0, 0x24($sp)
/* 06E4 */ addiu  $sp, $sp, 0x78
/* 06E8 */ jr     $ra
/* 06EC */ nop

# export 2
glabel DFP_Torch_update
/* 06F0 */ sw     $a0, 0x0($sp)
/* 06F4 */ jr     $ra
/* 06F8 */ nop

# export 3
glabel DFP_Torch_print
/* 06FC */ lui    $gp, 0x0
/* 0700 */ ori    $gp, $gp, 0x0
/* 0704 */ nop
/* 0708 */ addiu  $sp, $sp, -0xA0
/* 070C */ sw     $s0, 0x20($sp)
/* 0710 */ or     $s0, $a0, $zero
/* 0714 */ sw     $ra, 0x2C($sp)
/* 0718 */ sw     $gp, 0x28($sp)
/* 071C */ sw     $s1, 0x24($sp)
/* 0720 */ lb     $t3, 0xB7($sp)
/* 0724 */ lw     $s1, 0xB8($s0)
/* 0728 */ lw     $t4, 0xB0($sp)
/* 072C */ bnez   $t3, .L740
/* 0730 */ lui    $at, 0x3F80
/* 0734 */ sh     $zero, 0x8($s1)
/* 0738 */ b      .L9E4
/* 073C */ sb     $zero, 0xC($s1)
.L740:
/* 0740 */ lw     $t9, GOT_func_80035000($gp)
/* 0744 */ mtc1   $at, $f6
/* 0748 */ or     $a0, $s0, $zero
/* 074C */ sw     $t4, 0x10($sp)
/* 0750 */ jalr   $t9
/* 0754 */ swc1   $f6, 0x14($sp)
/* 0758 */ lbu    $t5, 0xE($s1)
/* 075C */ lw     $gp, 0x28($sp)
/* 0760 */ addiu  $t6, $zero, 0x1
/* 0764 */ beql   $t5, $zero, .L9E8
/* 0768 */ lw     $ra, 0x2C($sp)
/* 076C */ sb     $t6, 0xC($s1)
/* 0770 */ lw     $t9, GOT_func_800037D8($gp)
/* 0774 */ jalr   $t9
/* 0778 */ nop
/* 077C */ lwc1   $f16, 0xC($v0)
/* 0780 */ lwc1   $f8, 0xC($s0)
/* 0784 */ lw     $gp, 0x28($sp)
/* 0788 */ sub.s  $f18, $f16, $f8
/* 078C */ lw     $t9, GOT_sqrtf($gp)
/* 0790 */ swc1   $f18, 0x70($sp)
/* 0794 */ lwc1   $f10, 0x10($s0)
/* 0798 */ lwc1   $f4, 0x10($v0)
/* 079C */ sub.s  $f6, $f4, $f10
/* 07A0 */ lwc1   $f4, 0x70($sp)
/* 07A4 */ swc1   $f6, 0x74($sp)
/* 07A8 */ lwc1   $f8, 0x14($s0)
/* 07AC */ lwc1   $f16, 0x14($v0)
/* 07B0 */ mul.s  $f10, $f4, $f4
/* 07B4 */ lwc1   $f6, 0x74($sp)
/* 07B8 */ sub.s  $f18, $f16, $f8
/* 07BC */ sw     $v0, 0x98($sp)
/* 07C0 */ mul.s  $f16, $f6, $f6
/* 07C4 */ swc1   $f18, 0x78($sp)
/* 07C8 */ lwc1   $f18, 0x78($sp)
/* 07CC */ mul.s  $f4, $f18, $f18
/* 07D0 */ add.s  $f8, $f10, $f16
/* 07D4 */ jalr   $t9
/* 07D8 */ add.s  $f12, $f4, $f8
/* 07DC */ lui    $at, 0x4248
/* 07E0 */ mtc1   $at, $f6
/* 07E4 */ lw     $gp, 0x28($sp)
/* 07E8 */ lw     $v1, 0x98($sp)
/* 07EC */ c.lt.s $f6, $f0
/* 07F0 */ mov.s  $f2, $f0
/* 07F4 */ lui    $at, 0x4200
/* 07F8 */ bc1fl  .L940
/* 07FC */ lh     $v0, 0x8($s1)
/* 0800 */ mtc1   $at, $f0
/* 0804 */ lui    $at, 0xC1A0
/* 0808 */ mtc1   $at, $f12
/* 080C */ lui    $at, 0x3F80
/* 0810 */ mtc1   $at, $f10
/* 0814 */ lwc1   $f16, 0x70($sp)
/* 0818 */ lwc1   $f4, 0x74($sp)
/* 081C */ div.s  $f2, $f10, $f2
/* 0820 */ lwc1   $f6, 0x78($sp)
/* 0824 */ lw     $t9, GOT_func_80007EE0($gp)
/* 0828 */ addiu  $a0, $sp, 0x64
/* 082C */ addiu  $a1, $sp, 0x90
/* 0830 */ mul.s  $f18, $f16, $f2
/* 0834 */ nop
/* 0838 */ mul.s  $f8, $f4, $f2
/* 083C */ nop
/* 0840 */ mul.s  $f10, $f6, $f2
/* 0844 */ swc1   $f18, 0x70($sp)
/* 0848 */ swc1   $f18, 0x30($sp)
/* 084C */ mul.s  $f16, $f18, $f0
/* 0850 */ swc1   $f8, 0x74($sp)
/* 0854 */ mul.s  $f4, $f8, $f0
/* 0858 */ swc1   $f10, 0x78($sp)
/* 085C */ mul.s  $f6, $f10, $f0
/* 0860 */ swc1   $f16, 0x64($sp)
/* 0864 */ swc1   $f4, 0x68($sp)
/* 0868 */ swc1   $f6, 0x6C($sp)
/* 086C */ lwc1   $f18, 0xC($s0)
/* 0870 */ add.s  $f18, $f18, $f16
/* 0874 */ swc1   $f18, 0x64($sp)
/* 0878 */ lwc1   $f16, 0x10($s0)
/* 087C */ add.s  $f18, $f16, $f4
/* 0880 */ swc1   $f18, 0x68($sp)
/* 0884 */ lwc1   $f16, 0x14($s0)
/* 0888 */ lwc1   $f18, 0x30($sp)
/* 088C */ add.s  $f4, $f16, $f6
/* 0890 */ mul.s  $f16, $f18, $f12
/* 0894 */ nop
/* 0898 */ mul.s  $f6, $f8, $f12
/* 089C */ swc1   $f4, 0x6C($sp)
/* 08A0 */ mul.s  $f4, $f10, $f12
/* 08A4 */ swc1   $f16, 0x58($sp)
/* 08A8 */ swc1   $f6, 0x5C($sp)
/* 08AC */ swc1   $f4, 0x60($sp)
/* 08B0 */ lwc1   $f18, 0xC($v1)
/* 08B4 */ add.s  $f8, $f18, $f16
/* 08B8 */ swc1   $f8, 0x58($sp)
/* 08BC */ lwc1   $f10, 0x10($v1)
/* 08C0 */ add.s  $f18, $f10, $f6
/* 08C4 */ swc1   $f18, 0x5C($sp)
/* 08C8 */ lwc1   $f16, 0x14($v1)
/* 08CC */ add.s  $f8, $f16, $f4
/* 08D0 */ jalr   $t9
/* 08D4 */ swc1   $f8, 0x60($sp)
/* 08D8 */ lw     $gp, 0x28($sp)
/* 08DC */ addiu  $a0, $sp, 0x58
/* 08E0 */ addiu  $a1, $sp, 0x88
/* 08E4 */ lw     $t9, GOT_func_80007EE0($gp)
/* 08E8 */ jalr   $t9
/* 08EC */ nop
/* 08F0 */ lw     $gp, 0x28($sp)
/* 08F4 */ addiu  $a0, $sp, 0x90
/* 08F8 */ addiu  $a1, $sp, 0x88
/* 08FC */ lw     $t9, GOT_func_80008048($gp)
/* 0900 */ addiu  $a2, $sp, 0x80
/* 0904 */ or     $a3, $zero, $zero
/* 0908 */ jalr   $t9
/* 090C */ sw     $zero, 0x10($sp)
/* 0910 */ bnez   $v0, .L93C
/* 0914 */ lw     $gp, 0x28($sp)
/* 0918 */ lw     $t7, GOT_gDLL_expgfx($gp)
/* 091C */ sb     $zero, 0xC($s1)
/* 0920 */ or     $a0, $s0, $zero
/* 0924 */ lw     $t7, 0x0($t7)
/* 0928 */ lw     $t8, 0x0($t7)
/* 092C */ lw     $t9, 0x14($t8)  # gDLL_expgfx[4]
/* 0930 */ jalr   $t9
/* 0934 */ nop
/* 0938 */ lw     $gp, 0x28($sp)
.L93C:
/* 093C */ lh     $v0, 0x8($s1)
.L940:
/* 0940 */ blezl  $v0, .L96C
/* 0944 */ lbu    $t5, 0xC($s1)
/* 0948 */ lw     $at, GOT_D_8008C958($gp)
/* 094C */ lwc1   $f10, 0x0($at)
/* 0950 */ trunc.w.s $f6, $f10
/* 0954 */ mfc1   $t3, $f6
/* 0958 */ nop
/* 095C */ subu   $t4, $v0, $t3
/* 0960 */ b      .L9E4
/* 0964 */ sh     $t4, 0x8($s1)
/* 0968 */ lbu    $t5, 0xC($s1)
.L96C:
/* 096C */ lui    $at, 0x40A0
/* 0970 */ addiu  $t6, $zero, -0x1
/* 0974 */ beqz   $t5, .L9C4
/* 0978 */ nop
/* 097C */ lw     $t7, GOT_gDLL_partfx($gp)
/* 0980 */ mtc1   $zero, $f0
/* 0984 */ mtc1   $at, $f18
/* 0988 */ lw     $t7, 0x0($t7)
/* 098C */ sw     $t6, 0x10($sp)
/* 0990 */ sw     $zero, 0x14($sp)
/* 0994 */ swc1   $f0, 0x4C($sp)
/* 0998 */ swc1   $f0, 0x54($sp)
/* 099C */ swc1   $f18, 0x50($sp)
/* 09A0 */ lw     $t8, 0x0($t7)
/* 09A4 */ or     $a0, $s0, $zero
/* 09A8 */ addiu  $a1, $zero, 0x1F7
/* 09AC */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 09B0 */ addiu  $a2, $sp, 0x40
/* 09B4 */ addiu  $a3, $zero, 0x12
/* 09B8 */ jalr   $t9
/* 09BC */ nop
/* 09C0 */ lw     $gp, 0x28($sp)
.L9C4:
/* 09C4 */ lw     $t9, GOT_mathRnd($gp)
/* 09C8 */ addiu  $a0, $zero, -0xA
/* 09CC */ addiu  $a1, $zero, 0xA
/* 09D0 */ jalr   $t9
/* 09D4 */ nop
/* 09D8 */ lw     $gp, 0x28($sp)
/* 09DC */ addiu  $t0, $v0, 0x3C
/* 09E0 */ sh     $t0, 0x8($s1)
.L9E4:
/* 09E4 */ lw     $ra, 0x2C($sp)
.L9E8:
/* 09E8 */ lw     $s0, 0x20($sp)
/* 09EC */ lw     $s1, 0x24($sp)
/* 09F0 */ jr     $ra
/* 09F4 */ addiu  $sp, $sp, 0xA0

# export 4
glabel DFP_Torch_free
/* 09F8 */ lui    $gp, 0x0
/* 09FC */ ori    $gp, $gp, 0x0
/* 0A00 */ nop
/* 0A04 */ addiu  $sp, $sp, -0x28
/* 0A08 */ sw     $ra, 0x1C($sp)
/* 0A0C */ sw     $gp, 0x18($sp)
/* 0A10 */ sw     $a0, 0x28($sp)
/* 0A14 */ sw     $a1, 0x2C($sp)
/* 0A18 */ lw     $t6, 0x28($sp)
/* 0A1C */ lw     $v0, 0xB8($t6)
/* 0A20 */ lw     $a1, 0x4($v0)
/* 0A24 */ beqz   $a1, .LA58
/* 0A28 */ nop
/* 0A2C */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0A30 */ sw     $v0, 0x24($sp)
/* 0A34 */ or     $a0, $a1, $zero
/* 0A38 */ lw     $t7, 0x0($t7)
/* 0A3C */ lw     $t8, 0x0($t7)
/* 0A40 */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 0A44 */ jalr   $t9
/* 0A48 */ nop
/* 0A4C */ lw     $v0, 0x24($sp)
/* 0A50 */ lw     $gp, 0x18($sp)
/* 0A54 */ sw     $zero, 0x4($v0)
.LA58:
/* 0A58 */ lw     $t0, GOT_gDLL_modgfx($gp)
/* 0A5C */ lw     $a0, 0x28($sp)
/* 0A60 */ lw     $t0, 0x0($t0)
/* 0A64 */ lw     $t1, 0x0($t0)
/* 0A68 */ lw     $t9, 0x18($t1)  # gDLL_modgfx[5]
/* 0A6C */ jalr   $t9
/* 0A70 */ nop
/* 0A74 */ lw     $gp, 0x18($sp)
/* 0A78 */ lw     $a0, 0x28($sp)
/* 0A7C */ lw     $t2, GOT_gDLL_expgfx($gp)
/* 0A80 */ lw     $t2, 0x0($t2)
/* 0A84 */ lw     $t3, 0x0($t2)
/* 0A88 */ lw     $t9, 0x18($t3)  # gDLL_expgfx[5]
/* 0A8C */ jalr   $t9
/* 0A90 */ nop
/* 0A94 */ lw     $gp, 0x18($sp)
/* 0A98 */ lw     $ra, 0x1C($sp)
/* 0A9C */ addiu  $sp, $sp, 0x28
/* 0AA0 */ jr     $ra
/* 0AA4 */ nop

# export 5
glabel DFP_Torch_getModelFlags
/* 0AA8 */ sw     $a0, 0x0($sp)
/* 0AAC */ addiu  $v0, $zero, 0x1
/* 0AB0 */ jr     $ra
/* 0AB4 */ nop

# export 6
glabel DFP_Torch_getStateSize
/* 0AB8 */ sw     $a0, 0x0($sp)
/* 0ABC */ sw     $a1, 0x4($sp)
/* 0AC0 */ addiu  $v0, $zero, 0x14
/* 0AC4 */ jr     $ra
/* 0AC8 */ nop
/* 0ACC */ nop

dll_rodata
ro_0:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x000003E7
    .word 0x0000019D
    .word 0x0000019E
    .word 0x00000028
data_14:
    .word 0x000003E7
    .word 0x0000008C
    .word 0x0000008D
    .word 0x00000028
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
