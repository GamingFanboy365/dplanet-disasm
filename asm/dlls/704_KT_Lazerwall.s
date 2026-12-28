# DLL 704 (id 0x81EF): KT_Lazerwall (objects: KT_Lazerwall)
# text 0x760, rodata 0x0, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   KT_Lazerwall_ctor
dll_dtor   KT_Lazerwall_dtor
dll_export KT_Lazerwall_setup  # 0
dll_export KT_Lazerwall_control  # 1
dll_export KT_Lazerwall_update  # 2
dll_export KT_Lazerwall_print  # 3
dll_export KT_Lazerwall_free  # 4
dll_export KT_Lazerwall_getModelFlags  # 5
dll_export KT_Lazerwall_getStateSize  # 6
dll_header_end

dll_got
got_import dllLoad, 0x10
got_import func_800147EC, 0x14
got_import func_80014670, 0x18
got_import D_8008C958, 0x1C
got_import gDLL_partfx, 0x20
got_import mathRnd, 0x24
got_import gDLL_amsfx, 0x28
got_import gDLL_modgfx, 0x2C
got_import dllFree, 0x30
dll_gp_relocs
    .word KT_Lazerwall_setup
    .word KT_Lazerwall_control
    .word KT_Lazerwall_free
dll_data_relocs
dll_got_end

dll_text

glabel KT_Lazerwall_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel KT_Lazerwall_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel KT_Lazerwall_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a0, 0x28($sp)
/* 0034 */ sw     $a1, 0x2C($sp)
/* 0038 */ sw     $a2, 0x30($sp)
/* 003C */ lw     $t6, 0x28($sp)
/* 0040 */ lw     $t9, GOT_dllLoad($gp)
/* 0044 */ addiu  $a0, $zero, 0x1042
/* 0048 */ lw     $t7, 0xB8($t6)
/* 004C */ addiu  $a1, $zero, 0x1
/* 0050 */ jalr   $t9
/* 0054 */ sw     $t7, 0x24($sp)
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ lw     $t8, 0x2C($sp)
/* 0060 */ lw     $t1, 0x28($sp)
/* 0064 */ lw     $at, GOT_data($gp)
/* 0068 */ mtc1   $zero, $f4
/* 006C */ sw     $v0, %lo(data_0)($at)
/* 0070 */ lb     $t9, 0x18($t8)
/* 0074 */ sll    $t0, $t9, 8
/* 0078 */ sh     $t0, 0x0($t1)
/* 007C */ lw     $t2, 0x24($sp)
/* 0080 */ swc1   $f4, 0x10($t2)
/* 0084 */ lw     $ra, 0x1C($sp)
/* 0088 */ jr     $ra
/* 008C */ addiu  $sp, $sp, 0x28

# export 1
glabel KT_Lazerwall_control
/* 0090 */ lui    $gp, 0x0
/* 0094 */ ori    $gp, $gp, 0x0
/* 0098 */ nop
/* 009C */ addiu  $sp, $sp, -0x58
/* 00A0 */ sw     $s3, 0x34($sp)
/* 00A4 */ or     $s3, $a0, $zero
/* 00A8 */ sw     $ra, 0x3C($sp)
/* 00AC */ sw     $gp, 0x38($sp)
/* 00B0 */ sw     $s2, 0x30($sp)
/* 00B4 */ sw     $s1, 0x2C($sp)
/* 00B8 */ sw     $s0, 0x28($sp)
/* 00BC */ lw     $s2, 0xB8($s3)
/* 00C0 */ lw     $v1, 0x4C($s3)
/* 00C4 */ lbu    $v0, 0x0($s2)
/* 00C8 */ andi   $t6, $v0, 0xFFFC
/* 00CC */ sb     $t6, 0x0($s2)
/* 00D0 */ sb     $v0, 0x1($s2)
/* 00D4 */ lw     $t9, GOT_func_800147EC($gp)
/* 00D8 */ lh     $a0, 0x1A($v1)
/* 00DC */ sw     $v1, 0x54($sp)
/* 00E0 */ jalr   $t9
/* 00E4 */ nop
/* 00E8 */ lw     $t0, 0x54($sp)
/* 00EC */ sll    $t8, $v0, 16
/* 00F0 */ sll    $s0, $v0, 16
/* 00F4 */ lh     $t1, 0x1C($t0)
/* 00F8 */ sra    $t9, $t8, 16
/* 00FC */ sra    $t7, $s0, 16
/* 0100 */ slt    $at, $t9, $t1
/* 0104 */ or     $s0, $t7, $zero
/* 0108 */ bnez   $at, .L120
/* 010C */ lw     $gp, 0x38($sp)
/* 0110 */ lbu    $t2, 0x0($s2)
/* 0114 */ ori    $t3, $t2, 0x4
/* 0118 */ b      .L144
/* 011C */ sb     $t3, 0x0($s2)
.L120:
/* 0120 */ lbu    $t4, 0x0($s2)
/* 0124 */ andi   $t5, $t4, 0xFFFB
/* 0128 */ sb     $t5, 0x0($s2)
/* 012C */ lw     $t9, GOT_func_800147EC($gp)
/* 0130 */ lw     $t6, 0x54($sp)
/* 0134 */ jalr   $t9
/* 0138 */ lh     $a0, 0x1E($t6)
/* 013C */ beqz   $v0, .L634
/* 0140 */ lw     $gp, 0x38($sp)
.L144:
/* 0144 */ lh     $t7, 0x4($s3)
/* 0148 */ slti   $at, $s0, 0xF
/* 014C */ addiu  $t8, $t7, 0x38E
/* 0150 */ bnez   $at, .L1A4
/* 0154 */ sh     $t8, 0x4($s3)
/* 0158 */ mtc1   $zero, $f4
/* 015C */ lwc1   $f6, 0xC($s2)
/* 0160 */ c.le.s $f6, $f4
/* 0164 */ nop
/* 0168 */ bc1fl  .L198
/* 016C */ lui    $at, 0x42F0
/* 0170 */ lw     $t9, GOT_func_80014670($gp)
/* 0174 */ lw     $t0, 0x54($sp)
/* 0178 */ addiu  $a1, $zero, 0x1
/* 017C */ jalr   $t9
/* 0180 */ lh     $a0, 0x1E($t0)
/* 0184 */ lbu    $t9, 0x0($s2)
/* 0188 */ lw     $gp, 0x38($sp)
/* 018C */ ori    $t1, $t9, 0x9
/* 0190 */ sb     $t1, 0x0($s2)
/* 0194 */ lui    $at, 0x42F0
.L198:
/* 0198 */ mtc1   $at, $f8
/* 019C */ nop
/* 01A0 */ swc1   $f8, 0xC($s2)
.L1A4:
/* 01A4 */ lwc1   $f0, 0xC($s2)
/* 01A8 */ mtc1   $zero, $f10
/* 01AC */ nop
/* 01B0 */ c.lt.s $f10, $f0
/* 01B4 */ nop
/* 01B8 */ bc1fl  .L210
/* 01BC */ lbu    $v1, 0x0($s2)
/* 01C0 */ lw     $at, GOT_D_8008C958($gp)
/* 01C4 */ mtc1   $zero, $f4
/* 01C8 */ lwc1   $f16, 0x0($at)
/* 01CC */ sub.s  $f18, $f0, $f16
/* 01D0 */ swc1   $f18, 0xC($s2)
/* 01D4 */ lwc1   $f6, 0xC($s2)
/* 01D8 */ c.le.s $f6, $f4
/* 01DC */ nop
/* 01E0 */ bc1fl  .L210
/* 01E4 */ lbu    $v1, 0x0($s2)
/* 01E8 */ lw     $t9, GOT_func_80014670($gp)
/* 01EC */ lw     $t2, 0x54($sp)
/* 01F0 */ or     $a1, $zero, $zero
/* 01F4 */ jalr   $t9
/* 01F8 */ lh     $a0, 0x1E($t2)
/* 01FC */ lbu    $t3, 0x0($s2)
/* 0200 */ lw     $gp, 0x38($sp)
/* 0204 */ andi   $t4, $t3, 0xFFF7
/* 0208 */ sb     $t4, 0x0($s2)
/* 020C */ lbu    $v1, 0x0($s2)
.L210:
/* 0210 */ andi   $t5, $v1, 0x1
/* 0214 */ beql   $t5, $zero, .L3AC
/* 0218 */ andi   $t6, $v1, 0x4
/* 021C */ lw     $s0, GOT_data($gp)
/* 0220 */ addiu  $t6, $zero, -0x1
/* 0224 */ addiu  $s0, $s0, %lo(data_0)
/* 0228 */ lw     $v0, 0x0($s0)
/* 022C */ beqz   $v0, .L2F0
/* 0230 */ nop
/* 0234 */ sw     $t6, 0x10($sp)
/* 0238 */ sw     $zero, 0x14($sp)
/* 023C */ lw     $t7, 0x0($v0)
/* 0240 */ or     $a0, $s3, $zero
/* 0244 */ or     $a1, $zero, $zero
/* 0248 */ lw     $t9, 0x4($t7)
/* 024C */ or     $a2, $zero, $zero
/* 0250 */ addiu  $a3, $zero, 0x4
/* 0254 */ jalr   $t9
/* 0258 */ nop
/* 025C */ lw     $t0, 0x0($s0)
/* 0260 */ addiu  $t8, $zero, -0x1
/* 0264 */ sw     $t8, 0x10($sp)
/* 0268 */ sw     $zero, 0x14($sp)
/* 026C */ lw     $t1, 0x0($t0)
/* 0270 */ lw     $gp, 0x38($sp)
/* 0274 */ or     $a0, $s3, $zero
/* 0278 */ lw     $t9, 0x4($t1)
/* 027C */ or     $a1, $zero, $zero
/* 0280 */ or     $a2, $zero, $zero
/* 0284 */ jalr   $t9
/* 0288 */ addiu  $a3, $zero, 0x4
/* 028C */ lw     $t3, 0x0($s0)
/* 0290 */ addiu  $t2, $zero, -0x1
/* 0294 */ sw     $t2, 0x10($sp)
/* 0298 */ sw     $zero, 0x14($sp)
/* 029C */ lw     $t4, 0x0($t3)
/* 02A0 */ lw     $gp, 0x38($sp)
/* 02A4 */ or     $a0, $s3, $zero
/* 02A8 */ lw     $t9, 0x4($t4)
/* 02AC */ or     $a1, $zero, $zero
/* 02B0 */ or     $a2, $zero, $zero
/* 02B4 */ jalr   $t9
/* 02B8 */ addiu  $a3, $zero, 0x4
/* 02BC */ lw     $t6, 0x0($s0)
/* 02C0 */ addiu  $t5, $zero, -0x1
/* 02C4 */ sw     $t5, 0x10($sp)
/* 02C8 */ sw     $zero, 0x14($sp)
/* 02CC */ lw     $t7, 0x0($t6)
/* 02D0 */ lw     $gp, 0x38($sp)
/* 02D4 */ or     $a0, $s3, $zero
/* 02D8 */ lw     $t9, 0x4($t7)
/* 02DC */ or     $a1, $zero, $zero
/* 02E0 */ or     $a2, $zero, $zero
/* 02E4 */ jalr   $t9
/* 02E8 */ addiu  $a3, $zero, 0x4
/* 02EC */ lw     $gp, 0x38($sp)
.L2F0:
/* 02F0 */ lw     $s0, GOT_gDLL_partfx($gp)
/* 02F4 */ addiu  $t8, $zero, -0x1
/* 02F8 */ sw     $t8, 0x10($sp)
/* 02FC */ lw     $t0, 0x0($s0)
/* 0300 */ sw     $zero, 0x14($sp)
/* 0304 */ or     $a0, $s3, $zero
/* 0308 */ lw     $t1, 0x0($t0)
/* 030C */ addiu  $a1, $zero, 0x47E
/* 0310 */ or     $a2, $zero, $zero
/* 0314 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 0318 */ addiu  $a3, $zero, 0x2
/* 031C */ jalr   $t9
/* 0320 */ nop
/* 0324 */ lw     $gp, 0x38($sp)
/* 0328 */ addiu  $v1, $zero, 0xA
/* 032C */ addiu  $s1, $sp, 0x44
/* 0330 */ lw     $t4, 0x0($s0)
.L334:
/* 0334 */ addiu  $t2, $zero, 0x2
/* 0338 */ addiu  $t3, $zero, -0x1
/* 033C */ sw     $t2, 0x44($sp)
/* 0340 */ sw     $t3, 0x10($sp)
/* 0344 */ sw     $s1, 0x14($sp)
/* 0348 */ sw     $v1, 0x48($sp)
/* 034C */ lw     $t5, 0x0($t4)
/* 0350 */ or     $a0, $s3, $zero
/* 0354 */ addiu  $a1, $zero, 0x48C
/* 0358 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 035C */ or     $a2, $zero, $zero
/* 0360 */ addiu  $a3, $zero, 0x2
/* 0364 */ jalr   $t9
/* 0368 */ nop
/* 036C */ lw     $v1, 0x48($sp)
/* 0370 */ lw     $gp, 0x38($sp)
/* 0374 */ addiu  $v1, $v1, -0x1
/* 0378 */ bnel   $v1, $zero, .L334
/* 037C */ lw     $t4, 0x0($s0)
/* 0380 */ lw     $t9, GOT_mathRnd($gp)
/* 0384 */ addiu  $a0, $zero, 0x1
/* 0388 */ addiu  $a1, $zero, 0x3C
/* 038C */ jalr   $t9
/* 0390 */ nop
/* 0394 */ mtc1   $v0, $f8
/* 0398 */ lw     $gp, 0x38($sp)
/* 039C */ lbu    $v1, 0x0($s2)
/* 03A0 */ cvt.s.w $f10, $f8
/* 03A4 */ swc1   $f10, 0x10($s2)
/* 03A8 */ andi   $t6, $v1, 0x4
.L3AC:
/* 03AC */ lw     $s0, GOT_gDLL_partfx($gp)
/* 03B0 */ beqz   $t6, .L4CC
/* 03B4 */ addiu  $s1, $sp, 0x44
/* 03B8 */ lw     $t8, 0x0($s0)
/* 03BC */ addiu  $t7, $zero, -0x1
/* 03C0 */ sw     $zero, 0x44($sp)
/* 03C4 */ sw     $t7, 0x10($sp)
/* 03C8 */ sw     $s1, 0x14($sp)
/* 03CC */ lw     $t0, 0x0($t8)
/* 03D0 */ or     $a0, $s3, $zero
/* 03D4 */ addiu  $a1, $zero, 0x48C
/* 03D8 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 03DC */ or     $a2, $zero, $zero
/* 03E0 */ addiu  $a3, $zero, 0x2
/* 03E4 */ jalr   $t9
/* 03E8 */ nop
/* 03EC */ lw     $t3, 0x0($s0)
/* 03F0 */ addiu  $t1, $zero, 0x1
/* 03F4 */ addiu  $t2, $zero, -0x1
/* 03F8 */ sw     $t1, 0x44($sp)
/* 03FC */ sw     $t2, 0x10($sp)
/* 0400 */ sw     $s1, 0x14($sp)
/* 0404 */ lw     $t4, 0x0($t3)
/* 0408 */ lw     $gp, 0x38($sp)
/* 040C */ or     $a0, $s3, $zero
/* 0410 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 0414 */ addiu  $a1, $zero, 0x48C
/* 0418 */ or     $a2, $zero, $zero
/* 041C */ jalr   $t9
/* 0420 */ addiu  $a3, $zero, 0x2
/* 0424 */ lbu    $t5, 0x1($s2)
/* 0428 */ lw     $gp, 0x38($sp)
/* 042C */ andi   $t6, $t5, 0x4
/* 0430 */ bnel   $t6, $zero, .L4D0
/* 0434 */ lbu    $v1, 0x0($s2)
/* 0438 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 043C */ sw     $zero, 0x10($sp)
/* 0440 */ sw     $zero, 0x14($sp)
/* 0444 */ lw     $t7, 0x0($t7)
/* 0448 */ sw     $zero, 0x18($sp)
/* 044C */ or     $a0, $s3, $zero
/* 0450 */ lw     $t8, 0x0($t7)
/* 0454 */ addiu  $a1, $zero, 0x694
/* 0458 */ addiu  $a2, $zero, 0x7F
/* 045C */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0460 */ or     $a3, $zero, $zero
/* 0464 */ jalr   $t9
/* 0468 */ nop
/* 046C */ lw     $gp, 0x38($sp)
/* 0470 */ sw     $v0, 0x8($s2)
/* 0474 */ lw     $t0, 0x54($sp)
/* 0478 */ lui    $at, 0x4170
/* 047C */ mtc1   $at, $f4
/* 0480 */ lh     $t1, 0x1C($t0)
/* 0484 */ lui    $at, 0x3F00
/* 0488 */ mtc1   $at, $f8
/* 048C */ mtc1   $t1, $f16
/* 0490 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0494 */ lui    $at, 0x3F80
/* 0498 */ cvt.s.w $f18, $f16
/* 049C */ lw     $t2, 0x0($t2)
/* 04A0 */ mtc1   $at, $f16
/* 04A4 */ or     $a0, $v0, $zero
/* 04A8 */ lw     $t3, 0x0($t2)
/* 04AC */ div.s  $f6, $f18, $f4
/* 04B0 */ lw     $t9, 0x18($t3)  # gDLL_amsfx[5]
/* 04B4 */ mul.s  $f10, $f6, $f8
/* 04B8 */ add.s  $f18, $f10, $f16
/* 04BC */ mfc1   $a1, $f18
/* 04C0 */ jalr   $t9
/* 04C4 */ nop
/* 04C8 */ lw     $gp, 0x38($sp)
.L4CC:
/* 04CC */ lbu    $v1, 0x0($s2)
.L4D0:
/* 04D0 */ addiu  $t5, $zero, -0x1
/* 04D4 */ andi   $t4, $v1, 0x8
/* 04D8 */ beqz   $t4, .L558
/* 04DC */ or     $v1, $t4, $zero
/* 04E0 */ lw     $t6, 0x0($s0)
/* 04E4 */ sw     $zero, 0x44($sp)
/* 04E8 */ sw     $t5, 0x10($sp)
/* 04EC */ sw     $s1, 0x14($sp)
/* 04F0 */ lw     $t7, 0x0($t6)
/* 04F4 */ or     $a0, $s3, $zero
/* 04F8 */ addiu  $a1, $zero, 0x48C
/* 04FC */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 0500 */ or     $a2, $zero, $zero
/* 0504 */ addiu  $a3, $zero, 0x2
/* 0508 */ jalr   $t9
/* 050C */ nop
/* 0510 */ lw     $t1, 0x0($s0)
/* 0514 */ addiu  $t8, $zero, 0x2
/* 0518 */ addiu  $t0, $zero, -0x1
/* 051C */ sw     $t8, 0x44($sp)
/* 0520 */ sw     $t0, 0x10($sp)
/* 0524 */ sw     $s1, 0x14($sp)
/* 0528 */ lw     $t2, 0x0($t1)
/* 052C */ lw     $gp, 0x38($sp)
/* 0530 */ or     $a0, $s3, $zero
/* 0534 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0538 */ addiu  $a1, $zero, 0x48C
/* 053C */ or     $a2, $zero, $zero
/* 0540 */ jalr   $t9
/* 0544 */ addiu  $a3, $zero, 0x2
/* 0548 */ lbu    $v1, 0x0($s2)
/* 054C */ lw     $gp, 0x38($sp)
/* 0550 */ andi   $t3, $v1, 0x8
/* 0554 */ or     $v1, $t3, $zero
.L558:
/* 0558 */ bnel   $v1, $zero, .L5B0
/* 055C */ lwc1   $f0, 0x10($s2)
/* 0560 */ lbu    $t4, 0x1($s2)
/* 0564 */ andi   $t5, $t4, 0x8
/* 0568 */ beql   $t5, $zero, .L5B0
/* 056C */ lwc1   $f0, 0x10($s2)
/* 0570 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0574 */ sw     $zero, 0x10($sp)
/* 0578 */ sw     $zero, 0x14($sp)
/* 057C */ lw     $t6, 0x0($t6)
/* 0580 */ sw     $zero, 0x18($sp)
/* 0584 */ or     $a0, $s3, $zero
/* 0588 */ lw     $t7, 0x0($t6)
/* 058C */ addiu  $a1, $zero, 0x696
/* 0590 */ addiu  $a2, $zero, 0x7F
/* 0594 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0598 */ or     $a3, $zero, $zero
/* 059C */ jalr   $t9
/* 05A0 */ nop
/* 05A4 */ lw     $gp, 0x38($sp)
/* 05A8 */ sw     $v0, 0x4($s2)
/* 05AC */ lwc1   $f0, 0x10($s2)
.L5B0:
/* 05B0 */ mtc1   $zero, $f4
/* 05B4 */ nop
/* 05B8 */ c.lt.s $f4, $f0
/* 05BC */ nop
/* 05C0 */ bc1fl  .L638
/* 05C4 */ lw     $ra, 0x3C($sp)
/* 05C8 */ lw     $at, GOT_D_8008C958($gp)
/* 05CC */ mtc1   $zero, $f10
/* 05D0 */ lwc1   $f6, 0x0($at)
/* 05D4 */ sub.s  $f8, $f0, $f6
/* 05D8 */ swc1   $f8, 0x10($s2)
/* 05DC */ lwc1   $f16, 0x10($s2)
/* 05E0 */ c.le.s $f16, $f10
/* 05E4 */ nop
/* 05E8 */ bc1fl  .L638
/* 05EC */ lw     $ra, 0x3C($sp)
/* 05F0 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 05F4 */ sw     $zero, 0x10($sp)
/* 05F8 */ sw     $zero, 0x14($sp)
/* 05FC */ lw     $t8, 0x0($t8)
/* 0600 */ sw     $zero, 0x18($sp)
/* 0604 */ or     $a0, $s3, $zero
/* 0608 */ lw     $t0, 0x0($t8)
/* 060C */ addiu  $a1, $zero, 0x695
/* 0610 */ addiu  $a2, $zero, 0x7F
/* 0614 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0618 */ or     $a3, $zero, $zero
/* 061C */ jalr   $t9
/* 0620 */ nop
/* 0624 */ mtc1   $zero, $f18
/* 0628 */ lw     $gp, 0x38($sp)
/* 062C */ sw     $v0, 0x4($s2)
/* 0630 */ swc1   $f18, 0x10($s2)
.L634:
/* 0634 */ lw     $ra, 0x3C($sp)
.L638:
/* 0638 */ lw     $s0, 0x28($sp)
/* 063C */ lw     $s1, 0x2C($sp)
/* 0640 */ lw     $s2, 0x30($sp)
/* 0644 */ lw     $s3, 0x34($sp)
/* 0648 */ jr     $ra
/* 064C */ addiu  $sp, $sp, 0x58

# export 2
glabel KT_Lazerwall_update
/* 0650 */ sw     $a0, 0x0($sp)
/* 0654 */ jr     $ra
/* 0658 */ nop

# export 3
glabel KT_Lazerwall_print
/* 065C */ sw     $a0, 0x0($sp)
/* 0660 */ sw     $a1, 0x4($sp)
/* 0664 */ sw     $a2, 0x8($sp)
/* 0668 */ sw     $a3, 0xC($sp)
/* 066C */ jr     $ra
/* 0670 */ nop

# export 4
glabel KT_Lazerwall_free
/* 0674 */ lui    $gp, 0x0
/* 0678 */ ori    $gp, $gp, 0x0
/* 067C */ nop
/* 0680 */ addiu  $sp, $sp, -0x28
/* 0684 */ sw     $ra, 0x1C($sp)
/* 0688 */ sw     $gp, 0x18($sp)
/* 068C */ sw     $a0, 0x28($sp)
/* 0690 */ sw     $a1, 0x2C($sp)
/* 0694 */ lw     $t6, 0x28($sp)
/* 0698 */ lw     $v0, 0xB8($t6)
/* 069C */ lw     $a1, 0x4($v0)
/* 06A0 */ beql   $a1, $zero, .L6D4
/* 06A4 */ lw     $a0, 0x8($v0)
/* 06A8 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 06AC */ sw     $v0, 0x24($sp)
/* 06B0 */ or     $a0, $a1, $zero
/* 06B4 */ lw     $t7, 0x0($t7)
/* 06B8 */ lw     $t8, 0x0($t7)
/* 06BC */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 06C0 */ jalr   $t9
/* 06C4 */ nop
/* 06C8 */ lw     $gp, 0x18($sp)
/* 06CC */ lw     $v0, 0x24($sp)
/* 06D0 */ lw     $a0, 0x8($v0)
.L6D4:
/* 06D4 */ beqz   $a0, .L6F8
/* 06D8 */ nop
/* 06DC */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 06E0 */ lw     $t0, 0x0($t0)
/* 06E4 */ lw     $t1, 0x0($t0)
/* 06E8 */ lw     $t9, 0x1C($t1)  # gDLL_amsfx[6]
/* 06EC */ jalr   $t9
/* 06F0 */ nop
/* 06F4 */ lw     $gp, 0x18($sp)
.L6F8:
/* 06F8 */ lw     $t2, GOT_gDLL_modgfx($gp)
/* 06FC */ lw     $a0, 0x28($sp)
/* 0700 */ lw     $t2, 0x0($t2)
/* 0704 */ lw     $t3, 0x0($t2)
/* 0708 */ lw     $t9, 0x18($t3)  # gDLL_modgfx[5]
/* 070C */ jalr   $t9
/* 0710 */ nop
/* 0714 */ lw     $gp, 0x18($sp)
/* 0718 */ lw     $t9, GOT_dllFree($gp)
/* 071C */ lw     $a0, GOT_data($gp)
/* 0720 */ jalr   $t9
/* 0724 */ lw     $a0, %lo(data_0)($a0)
/* 0728 */ lw     $gp, 0x18($sp)
/* 072C */ lw     $ra, 0x1C($sp)
/* 0730 */ addiu  $sp, $sp, 0x28
/* 0734 */ jr     $ra
/* 0738 */ nop

# export 5
glabel KT_Lazerwall_getModelFlags
/* 073C */ sw     $a0, 0x0($sp)
/* 0740 */ or     $v0, $zero, $zero
/* 0744 */ jr     $ra
/* 0748 */ nop

# export 6
glabel KT_Lazerwall_getStateSize
/* 074C */ sw     $a0, 0x0($sp)
/* 0750 */ sw     $a1, 0x4($sp)
/* 0754 */ addiu  $v0, $zero, 0x14
/* 0758 */ jr     $ra
/* 075C */ nop

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
