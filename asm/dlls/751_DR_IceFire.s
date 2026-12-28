# DLL 751 (id 0x821E): DR_IceFire (objects: DR_IceFire)
# text 0xB30, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DR_IceFire_ctor
dll_dtor   DR_IceFire_dtor
dll_export DR_IceFire_setup  # 0
dll_export DR_IceFire_control  # 1
dll_export DR_IceFire_update  # 2
dll_export DR_IceFire_print  # 3
dll_export DR_IceFire_free  # 4
dll_export DR_IceFire_getModelFlags  # 5
dll_export DR_IceFire_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import func_80023A18, 0x14
got_import func_800267A4, 0x18
got_import func_80026128, 0x1C
got_import gDLL_amsfx, 0x20
got_import func_80023914, 0x24
got_import gDLL_modgfx, 0x28
got_import dllLoad, 0x2C
got_import dllFree, 0x30
got_import func_8001621C, 0x34
got_import gDLL_partfx, 0x38
got_import D_8008C950, 0x3C
got_import func_80022338, 0x40
got_import func_800233F4, 0x44
got_import mathRnd, 0x48
got_import func_800213EC, 0x4C
got_import func_80025F40, 0x50
got_import func_80014670, 0x54
got_import func_80026160, 0x58
got_import func_80035000, 0x5C
got_import gDLL_expgfx, 0x60
dll_gp_relocs
    .word DR_IceFire_setup
    .word DR_IceFire_control
    .word DR_IceFire_update
    .word DR_IceFire_print
    .word DR_IceFire_free
dll_data_relocs
dll_got_end

dll_text

glabel DR_IceFire_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DR_IceFire_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DR_IceFire_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x38
/* 0028 */ sw     $s0, 0x28($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x34($sp)
/* 0034 */ sw     $gp, 0x30($sp)
/* 0038 */ sw     $s1, 0x2C($sp)
/* 003C */ sw     $a2, 0x40($sp)
/* 0040 */ lbu    $v0, 0x1A($a1)
/* 0044 */ lw     $s1, 0xB8($s0)
/* 0048 */ beql   $v0, $zero, .L80
/* 004C */ sw     $zero, 0xE0($s0)
/* 0050 */ mtc1   $v0, $f4
/* 0054 */ lui    $at, 0x4F80
/* 0058 */ bgez   $v0, .L6C
/* 005C */ cvt.s.w $f6, $f4
/* 0060 */ mtc1   $at, $f8
/* 0064 */ nop
/* 0068 */ add.s  $f6, $f6, $f8
.L6C:
/* 006C */ lw     $at, GOT_ro($gp)
/* 0070 */ lwc1   $f10, %lo(ro_0)($at)
/* 0074 */ mul.s  $f16, $f6, $f10
/* 0078 */ swc1   $f16, 0x8($s0)
/* 007C */ sw     $zero, 0xE0($s0)
.L80:
/* 0080 */ lw     $t9, GOT_func_800147EC($gp)
/* 0084 */ lh     $a0, 0x18($a1)
/* 0088 */ sw     $a1, 0x3C($sp)
/* 008C */ jalr   $t9
/* 0090 */ nop
/* 0094 */ sll    $t6, $v0, 16
/* 0098 */ sra    $t7, $t6, 16
/* 009C */ lw     $gp, 0x30($sp)
/* 00A0 */ beqz   $t7, .LD8
/* 00A4 */ sh     $v0, 0x10($s1)
/* 00A8 */ lw     $t9, GOT_func_80023A18($gp)
/* 00AC */ or     $a0, $s0, $zero
/* 00B0 */ addiu  $a1, $zero, 0x1
/* 00B4 */ jalr   $t9
/* 00B8 */ nop
/* 00BC */ lw     $gp, 0x30($sp)
/* 00C0 */ or     $a0, $s0, $zero
/* 00C4 */ lw     $t9, GOT_func_800267A4($gp)
/* 00C8 */ jalr   $t9
/* 00CC */ nop
/* 00D0 */ b      .L164
/* 00D4 */ lw     $gp, 0x30($sp)
.LD8:
/* 00D8 */ lw     $t9, GOT_func_80026128($gp)
/* 00DC */ or     $a0, $s0, $zero
/* 00E0 */ addiu  $a1, $zero, 0x13
/* 00E4 */ addiu  $a2, $zero, 0x1
/* 00E8 */ jalr   $t9
/* 00EC */ addiu  $a3, $zero, 0xF
/* 00F0 */ lw     $gp, 0x30($sp)
/* 00F4 */ sw     $zero, 0x10($sp)
/* 00F8 */ sw     $zero, 0x14($sp)
/* 00FC */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0100 */ sw     $zero, 0x18($sp)
/* 0104 */ or     $a0, $s0, $zero
/* 0108 */ lw     $t8, 0x0($t8)
/* 010C */ addiu  $a1, $zero, 0x9D2
/* 0110 */ addiu  $a2, $zero, 0x7F
/* 0114 */ lw     $t9, 0x0($t8)
/* 0118 */ addiu  $a3, $s1, 0x4
/* 011C */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 0120 */ jalr   $t9
/* 0124 */ nop
/* 0128 */ lw     $gp, 0x30($sp)
/* 012C */ sw     $zero, 0x10($sp)
/* 0130 */ sw     $zero, 0x14($sp)
/* 0134 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0138 */ sw     $zero, 0x18($sp)
/* 013C */ or     $a0, $s0, $zero
/* 0140 */ lw     $t0, 0x0($t0)
/* 0144 */ addiu  $a1, $zero, 0x50B
/* 0148 */ addiu  $a2, $zero, 0x7F
/* 014C */ lw     $t1, 0x0($t0)
/* 0150 */ addiu  $a3, $s1, 0x8
/* 0154 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0158 */ jalr   $t9
/* 015C */ nop
/* 0160 */ lw     $gp, 0x30($sp)
.L164:
/* 0164 */ addiu  $v1, $zero, 0x7FFF
/* 0168 */ sh     $v1, 0x4($s0)
/* 016C */ sh     $v1, 0x0($s0)
/* 0170 */ lw     $t2, 0x3C($sp)
/* 0174 */ addiu  $t4, $zero, 0x14
/* 0178 */ lw     $at, GOT_ro($gp)
/* 017C */ lbu    $t3, 0x1B($t2)
/* 0180 */ sw     $zero, 0x0($s1)
/* 0184 */ sb     $t4, 0x14($s1)
/* 0188 */ sb     $t3, 0x15($s1)
/* 018C */ lw     $t5, 0x50($s0)
/* 0190 */ lwc1   $f18, 0x8($s0)
/* 0194 */ lwc1   $f6, %lo(ro_4)($at)
/* 0198 */ lwc1   $f4, 0x4($t5)
/* 019C */ lw     $v0, 0x54($s0)
/* 01A0 */ div.s  $f8, $f18, $f4
/* 01A4 */ mul.s  $f0, $f8, $f6
/* 01A8 */ beql   $v0, $zero, .L228
/* 01AC */ lw     $ra, 0x34($sp)
/* 01B0 */ lh     $t6, 0x52($v0)
/* 01B4 */ mtc1   $t6, $f10
/* 01B8 */ nop
/* 01BC */ cvt.s.w $f16, $f10
/* 01C0 */ mul.s  $f18, $f16, $f0
/* 01C4 */ trunc.w.s $f4, $f18
/* 01C8 */ mfc1   $t8, $f4
/* 01CC */ nop
/* 01D0 */ sh     $t8, 0x52($v0)
/* 01D4 */ lw     $v0, 0x54($s0)
/* 01D8 */ lh     $t0, 0x56($v0)
/* 01DC */ mtc1   $t0, $f8
/* 01E0 */ nop
/* 01E4 */ cvt.s.w $f6, $f8
/* 01E8 */ mul.s  $f10, $f6, $f0
/* 01EC */ trunc.w.s $f16, $f10
/* 01F0 */ mfc1   $t9, $f16
/* 01F4 */ nop
/* 01F8 */ sh     $t9, 0x56($v0)
/* 01FC */ lw     $v0, 0x54($s0)
/* 0200 */ lh     $t2, 0x54($v0)
/* 0204 */ mtc1   $t2, $f18
/* 0208 */ nop
/* 020C */ cvt.s.w $f4, $f18
/* 0210 */ mul.s  $f8, $f4, $f0
/* 0214 */ trunc.w.s $f6, $f8
/* 0218 */ mfc1   $t4, $f6
/* 021C */ nop
/* 0220 */ sh     $t4, 0x54($v0)
/* 0224 */ lw     $ra, 0x34($sp)
.L228:
/* 0228 */ lw     $s0, 0x28($sp)
/* 022C */ lw     $s1, 0x2C($sp)
/* 0230 */ jr     $ra
/* 0234 */ addiu  $sp, $sp, 0x38

# export 1
glabel DR_IceFire_control
/* 0238 */ lui    $gp, 0x0
/* 023C */ ori    $gp, $gp, 0x0
/* 0240 */ nop
/* 0244 */ addiu  $sp, $sp, -0x78
/* 0248 */ sw     $s0, 0x28($sp)
/* 024C */ or     $s0, $a0, $zero
/* 0250 */ sw     $ra, 0x34($sp)
/* 0254 */ sw     $gp, 0x30($sp)
/* 0258 */ sw     $s1, 0x2C($sp)
/* 025C */ lw     $t9, GOT_func_80023914($gp)
/* 0260 */ lw     $s1, 0xB8($s0)
/* 0264 */ jalr   $t9
/* 0268 */ nop
/* 026C */ sw     $v0, 0x6C($sp)
/* 0270 */ lw     $t6, 0x4C($s0)
/* 0274 */ addiu  $at, $zero, 0x1
/* 0278 */ lw     $gp, 0x30($sp)
/* 027C */ sw     $t6, 0x48($sp)
/* 0280 */ lh     $v1, 0x10($s1)
/* 0284 */ beql   $v1, $at, .L7C4
/* 0288 */ lw     $ra, 0x34($sp)
/* 028C */ bnez   $v1, .L428
/* 0290 */ nop
/* 0294 */ lw     $t7, 0xE0($s0)
/* 0298 */ bnez   $t7, .L428
/* 029C */ nop
/* 02A0 */ mtc1   $zero, $f0
/* 02A4 */ nop
/* 02A8 */ swc1   $f0, 0x60($sp)
/* 02AC */ swc1   $f0, 0x64($sp)
/* 02B0 */ swc1   $f0, 0x68($sp)
/* 02B4 */ lbu    $t9, 0x1A($t6)
/* 02B8 */ mtc1   $t9, $f4
/* 02BC */ bgez   $t9, .L2D4
/* 02C0 */ cvt.s.w $f6, $f4
/* 02C4 */ lui    $at, 0x4F80
/* 02C8 */ mtc1   $at, $f8
/* 02CC */ nop
/* 02D0 */ add.s  $f6, $f6, $f8
.L2D4:
/* 02D4 */ lw     $t0, GOT_gDLL_modgfx($gp)
/* 02D8 */ swc1   $f6, 0x5C($sp)
/* 02DC */ sh     $zero, 0x58($sp)
/* 02E0 */ lw     $t0, 0x0($t0)
/* 02E4 */ sh     $zero, 0x54($sp)
/* 02E8 */ or     $a0, $s0, $zero
/* 02EC */ lw     $t1, 0x0($t0)
/* 02F0 */ lw     $t9, 0x2C($t1)  # gDLL_modgfx[10]
/* 02F4 */ jalr   $t9
/* 02F8 */ nop
/* 02FC */ lw     $gp, 0x30($sp)
/* 0300 */ addiu  $a0, $zero, 0x100C
/* 0304 */ addiu  $a1, $zero, 0x1
/* 0308 */ lw     $t9, GOT_dllLoad($gp)
/* 030C */ jalr   $t9
/* 0310 */ nop
/* 0314 */ addiu  $t2, $zero, -0x1
/* 0318 */ sw     $v0, 0x70($sp)
/* 031C */ sw     $t2, 0x10($sp)
/* 0320 */ sw     $zero, 0x14($sp)
/* 0324 */ lw     $t3, 0x0($v0)
/* 0328 */ lui    $a3, 0x1
/* 032C */ lw     $gp, 0x30($sp)
/* 0330 */ lw     $t9, 0x4($t3)
/* 0334 */ ori    $a3, $a3, 0x4
/* 0338 */ or     $a0, $s0, $zero
/* 033C */ or     $a1, $zero, $zero
/* 0340 */ jalr   $t9
/* 0344 */ addiu  $a2, $sp, 0x54
/* 0348 */ lw     $gp, 0x30($sp)
/* 034C */ lw     $a0, 0x70($sp)
/* 0350 */ lw     $t9, GOT_dllFree($gp)
/* 0354 */ jalr   $t9
/* 0358 */ nop
/* 035C */ lw     $gp, 0x30($sp)
/* 0360 */ addiu  $a0, $zero, 0x100B
/* 0364 */ addiu  $a1, $zero, 0x1
/* 0368 */ lw     $t9, GOT_dllLoad($gp)
/* 036C */ jalr   $t9
/* 0370 */ nop
/* 0374 */ addiu  $t4, $zero, -0x1
/* 0378 */ sw     $v0, 0x70($sp)
/* 037C */ sw     $t4, 0x10($sp)
/* 0380 */ sw     $zero, 0x14($sp)
/* 0384 */ lw     $t5, 0x0($v0)
/* 0388 */ lui    $a3, 0x1
/* 038C */ lw     $gp, 0x30($sp)
/* 0390 */ lw     $t9, 0x4($t5)
/* 0394 */ ori    $a3, $a3, 0x4
/* 0398 */ or     $a0, $s0, $zero
/* 039C */ or     $a1, $zero, $zero
/* 03A0 */ jalr   $t9
/* 03A4 */ addiu  $a2, $sp, 0x54
/* 03A8 */ lw     $gp, 0x30($sp)
/* 03AC */ lw     $a0, 0x70($sp)
/* 03B0 */ lw     $t9, GOT_dllFree($gp)
/* 03B4 */ jalr   $t9
/* 03B8 */ nop
/* 03BC */ lw     $gp, 0x30($sp)
/* 03C0 */ addiu  $a0, $zero, 0x100A
/* 03C4 */ addiu  $a1, $zero, 0x1
/* 03C8 */ lw     $t9, GOT_dllLoad($gp)
/* 03CC */ jalr   $t9
/* 03D0 */ nop
/* 03D4 */ addiu  $t6, $zero, -0x1
/* 03D8 */ sw     $v0, 0x70($sp)
/* 03DC */ sw     $t6, 0x10($sp)
/* 03E0 */ sw     $zero, 0x14($sp)
/* 03E4 */ lw     $t7, 0x0($v0)
/* 03E8 */ lui    $a3, 0x1
/* 03EC */ lw     $gp, 0x30($sp)
/* 03F0 */ lw     $t9, 0x4($t7)
/* 03F4 */ ori    $a3, $a3, 0x4
/* 03F8 */ or     $a0, $s0, $zero
/* 03FC */ or     $a1, $zero, $zero
/* 0400 */ jalr   $t9
/* 0404 */ addiu  $a2, $sp, 0x54
/* 0408 */ lw     $gp, 0x30($sp)
/* 040C */ lw     $a0, 0x70($sp)
/* 0410 */ lw     $t9, GOT_dllFree($gp)
/* 0414 */ jalr   $t9
/* 0418 */ nop
/* 041C */ lw     $gp, 0x30($sp)
/* 0420 */ addiu  $t8, $zero, 0x1
/* 0424 */ sw     $t8, 0xE0($s0)
.L428:
/* 0428 */ lw     $t9, GOT_func_80026128($gp)
/* 042C */ or     $a0, $s0, $zero
/* 0430 */ addiu  $a1, $zero, 0x8
/* 0434 */ addiu  $a2, $zero, 0x1
/* 0438 */ jalr   $t9
/* 043C */ or     $a3, $zero, $zero
/* 0440 */ lw     $gp, 0x30($sp)
/* 0444 */ lw     $a0, 0x6C($sp)
/* 0448 */ addiu  $a1, $s0, 0x18
/* 044C */ lw     $t9, GOT_func_8001621C($gp)
/* 0450 */ addiu  $a0, $a0, 0x18
/* 0454 */ jalr   $t9
/* 0458 */ nop
/* 045C */ swc1   $f0, 0x44($sp)
/* 0460 */ lh     $t0, 0x10($s1)
/* 0464 */ addiu  $at, $zero, 0x2
/* 0468 */ lw     $gp, 0x30($sp)
/* 046C */ bnel   $t0, $at, .L65C
/* 0470 */ lw     $a0, 0x0($s1)
/* 0474 */ lw     $t2, GOT_gDLL_partfx($gp)
/* 0478 */ addiu  $t1, $zero, -0x1
/* 047C */ sw     $t1, 0x10($sp)
/* 0480 */ lw     $t2, 0x0($t2)
/* 0484 */ sw     $zero, 0x14($sp)
/* 0488 */ or     $a0, $s0, $zero
/* 048C */ lw     $t3, 0x0($t2)
/* 0490 */ addiu  $a1, $zero, 0x5A
/* 0494 */ or     $a2, $zero, $zero
/* 0498 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 049C */ or     $a3, $zero, $zero
/* 04A0 */ jalr   $t9
/* 04A4 */ nop
/* 04A8 */ lw     $gp, 0x30($sp)
/* 04AC */ addiu  $t4, $zero, -0x1
/* 04B0 */ sw     $t4, 0x10($sp)
/* 04B4 */ lw     $t5, GOT_gDLL_partfx($gp)
/* 04B8 */ sw     $zero, 0x14($sp)
/* 04BC */ or     $a0, $s0, $zero
/* 04C0 */ lw     $t5, 0x0($t5)
/* 04C4 */ addiu  $a1, $zero, 0x5B
/* 04C8 */ or     $a2, $zero, $zero
/* 04CC */ lw     $t6, 0x0($t5)
/* 04D0 */ or     $a3, $zero, $zero
/* 04D4 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 04D8 */ jalr   $t9
/* 04DC */ nop
/* 04E0 */ lh     $v1, 0x12($s1)
/* 04E4 */ lw     $gp, 0x30($sp)
/* 04E8 */ slti   $at, $v1, 0x3C
/* 04EC */ beqz   $at, .L54C
/* 04F0 */ nop
/* 04F4 */ lw     $t7, GOT_D_8008C950($gp)
/* 04F8 */ addiu  $t8, $zero, 0x3C
/* 04FC */ lbu    $t7, 0x0($t7)
/* 0500 */ subu   $t0, $t8, $t7
/* 0504 */ slt    $at, $v1, $t0
/* 0508 */ bnez   $at, .L54C
/* 050C */ nop
/* 0510 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0514 */ sw     $zero, 0x10($sp)
/* 0518 */ sw     $zero, 0x14($sp)
/* 051C */ lw     $t1, 0x0($t1)
/* 0520 */ sw     $zero, 0x18($sp)
/* 0524 */ or     $a0, $s0, $zero
/* 0528 */ lw     $t2, 0x0($t1)
/* 052C */ addiu  $a1, $zero, 0x80C
/* 0530 */ addiu  $a2, $zero, 0x7F
/* 0534 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 0538 */ or     $a3, $zero, $zero
/* 053C */ jalr   $t9
/* 0540 */ nop
/* 0544 */ lw     $gp, 0x30($sp)
/* 0548 */ lh     $v1, 0x12($s1)
.L54C:
/* 054C */ lw     $t3, GOT_D_8008C950($gp)
/* 0550 */ addiu  $t6, $zero, 0x1
/* 0554 */ lbu    $t3, 0x0($t3)
/* 0558 */ subu   $t4, $v1, $t3
/* 055C */ sh     $t4, 0x12($s1)
/* 0560 */ lh     $t5, 0x12($s1)
/* 0564 */ bgezl  $t5, .L65C
/* 0568 */ lw     $a0, 0x0($s1)
/* 056C */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0570 */ sh     $t6, 0x10($s1)
/* 0574 */ sw     $zero, 0x18($sp)
/* 0578 */ lw     $t8, 0x0($t8)
/* 057C */ sw     $zero, 0x14($sp)
/* 0580 */ sw     $zero, 0x10($sp)
/* 0584 */ lw     $t7, 0x0($t8)
/* 0588 */ or     $a0, $s0, $zero
/* 058C */ addiu  $a1, $zero, 0x80B
/* 0590 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0594 */ addiu  $a2, $zero, 0x7F
/* 0598 */ or     $a3, $zero, $zero
/* 059C */ jalr   $t9
/* 05A0 */ nop
/* 05A4 */ lw     $gp, 0x30($sp)
/* 05A8 */ lw     $a0, 0x4($s1)
/* 05AC */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 05B0 */ lw     $t0, 0x0($t0)
/* 05B4 */ lw     $t1, 0x0($t0)
/* 05B8 */ lw     $t9, 0x24($t1)  # gDLL_amsfx[8]
/* 05BC */ jalr   $t9
/* 05C0 */ nop
/* 05C4 */ beqz   $v0, .L5EC
/* 05C8 */ lw     $gp, 0x30($sp)
/* 05CC */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 05D0 */ lw     $a0, 0x4($s1)
/* 05D4 */ lw     $t2, 0x0($t2)
/* 05D8 */ lw     $t3, 0x0($t2)
/* 05DC */ lw     $t9, 0x1C($t3)  # gDLL_amsfx[6]
/* 05E0 */ jalr   $t9
/* 05E4 */ nop
/* 05E8 */ lw     $gp, 0x30($sp)
.L5EC:
/* 05EC */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 05F0 */ sw     $zero, 0x4($s1)
/* 05F4 */ lw     $a0, 0x8($s1)
/* 05F8 */ lw     $t4, 0x0($t4)
/* 05FC */ lw     $t5, 0x0($t4)
/* 0600 */ lw     $t9, 0x24($t5)  # gDLL_amsfx[8]
/* 0604 */ jalr   $t9
/* 0608 */ nop
/* 060C */ beqz   $v0, .L634
/* 0610 */ lw     $gp, 0x30($sp)
/* 0614 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0618 */ lw     $a0, 0x8($s1)
/* 061C */ lw     $t6, 0x0($t6)
/* 0620 */ lw     $t8, 0x0($t6)
/* 0624 */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 0628 */ jalr   $t9
/* 062C */ nop
/* 0630 */ lw     $gp, 0x30($sp)
.L634:
/* 0634 */ lw     $a0, 0x0($s1)
/* 0638 */ sw     $zero, 0x8($s1)
/* 063C */ beql   $a0, $zero, .L65C
/* 0640 */ lw     $a0, 0x0($s1)
/* 0644 */ lw     $t9, GOT_func_80022338($gp)
/* 0648 */ jalr   $t9
/* 064C */ nop
/* 0650 */ lw     $gp, 0x30($sp)
/* 0654 */ sw     $zero, 0x0($s1)
/* 0658 */ lw     $a0, 0x0($s1)
.L65C:
/* 065C */ lw     $t7, 0x48($sp)
/* 0660 */ lw     $t1, 0x48($sp)
/* 0664 */ beql   $a0, $zero, .L6B4
/* 0668 */ lbu    $t2, 0x1C($t1)
/* 066C */ lbu    $t0, 0x1C($t7)
/* 0670 */ lui    $at, 0x42DC
/* 0674 */ lwc1   $f16, 0x44($sp)
/* 0678 */ bnel   $t0, $zero, .L7C4
/* 067C */ lw     $ra, 0x34($sp)
/* 0680 */ mtc1   $at, $f10
/* 0684 */ nop
/* 0688 */ c.lt.s $f10, $f16
/* 068C */ nop
/* 0690 */ bc1fl  .L7C4
/* 0694 */ lw     $ra, 0x34($sp)
/* 0698 */ lw     $t9, GOT_func_80022338($gp)
/* 069C */ jalr   $t9
/* 06A0 */ nop
/* 06A4 */ lw     $gp, 0x30($sp)
/* 06A8 */ b      .L7C0
/* 06AC */ sw     $zero, 0x0($s1)
/* 06B0 */ lbu    $t2, 0x1C($t1)
.L6B4:
/* 06B4 */ or     $v0, $zero, $zero
/* 06B8 */ lwc1   $f18, 0x44($sp)
/* 06BC */ bnez   $t2, .L6E4
/* 06C0 */ lui    $at, 0x42C8
/* 06C4 */ mtc1   $at, $f4
/* 06C8 */ nop
/* 06CC */ c.lt.s $f18, $f4
/* 06D0 */ nop
/* 06D4 */ bc1f   .L6E8
/* 06D8 */ nop
/* 06DC */ b      .L6E8
/* 06E0 */ addiu  $v0, $zero, 0x1
.L6E4:
/* 06E4 */ addiu  $v0, $zero, 0x1
.L6E8:
/* 06E8 */ beql   $v0, $zero, .L7C4
/* 06EC */ lw     $ra, 0x34($sp)
/* 06F0 */ lw     $t9, GOT_func_800233F4($gp)
/* 06F4 */ addiu  $a0, $zero, 0x28
/* 06F8 */ addiu  $a1, $zero, 0x263
/* 06FC */ jalr   $t9
/* 0700 */ nop
/* 0704 */ sw     $v0, 0x50($sp)
/* 0708 */ lw     $v1, 0x4C($s0)
/* 070C */ lw     $gp, 0x30($sp)
/* 0710 */ or     $a0, $zero, $zero
/* 0714 */ lbu    $t3, 0x4($v1)
/* 0718 */ addiu  $a1, $zero, 0x1E
/* 071C */ sb     $t3, 0x4($v0)
/* 0720 */ lbu    $t4, 0x6($v1)
/* 0724 */ sb     $t4, 0x6($v0)
/* 0728 */ lwc1   $f8, 0xC($s0)
/* 072C */ swc1   $f8, 0x8($v0)
/* 0730 */ lw     $t9, GOT_mathRnd($gp)
/* 0734 */ jalr   $t9
/* 0738 */ nop
/* 073C */ mtc1   $v0, $f6
/* 0740 */ lwc1   $f16, 0x10($s0)
/* 0744 */ lw     $a0, 0x50($sp)
/* 0748 */ cvt.s.w $f10, $f6
/* 074C */ lw     $gp, 0x30($sp)
/* 0750 */ addiu  $v0, $zero, 0x960
/* 0754 */ addiu  $t9, $zero, 0x59
/* 0758 */ addiu  $t7, $zero, -0x1
/* 075C */ addiu  $t0, $zero, 0xC8
/* 0760 */ add.s  $f18, $f10, $f16
/* 0764 */ addiu  $a1, $zero, 0x5
/* 0768 */ addiu  $a3, $zero, -0x1
/* 076C */ swc1   $f18, 0xC($a0)
/* 0770 */ lwc1   $f4, 0x14($s0)
/* 0774 */ swc1   $f4, 0x10($a0)
/* 0778 */ lw     $t5, 0x48($sp)
/* 077C */ lhu    $t6, 0x1E($t5)
/* 0780 */ sh     $t6, 0x1E($a0)
/* 0784 */ lh     $t8, 0x1E($a0)
/* 0788 */ bnel   $t8, $zero, .L798
/* 078C */ sh     $t7, 0x22($a0)
/* 0790 */ sh     $t9, 0x1E($a0)
/* 0794 */ sh     $t7, 0x22($a0)
.L798:
/* 0798 */ sh     $v0, 0x18($a0)
/* 079C */ sh     $v0, 0x1A($a0)
/* 07A0 */ sh     $t0, 0x1C($a0)
/* 07A4 */ lw     $t9, GOT_func_800213EC($gp)
/* 07A8 */ lw     $t1, 0x30($s0)
/* 07AC */ lb     $a2, 0xAC($s0)
/* 07B0 */ jalr   $t9
/* 07B4 */ sw     $t1, 0x10($sp)
/* 07B8 */ lw     $gp, 0x30($sp)
/* 07BC */ sw     $v0, 0x0($s1)
.L7C0:
/* 07C0 */ lw     $ra, 0x34($sp)
.L7C4:
/* 07C4 */ lw     $s0, 0x28($sp)
/* 07C8 */ lw     $s1, 0x2C($sp)
/* 07CC */ jr     $ra
/* 07D0 */ addiu  $sp, $sp, 0x78

# export 2
glabel DR_IceFire_update
/* 07D4 */ lui    $gp, 0x0
/* 07D8 */ ori    $gp, $gp, 0x0
/* 07DC */ nop
/* 07E0 */ addiu  $sp, $sp, -0x40
/* 07E4 */ sw     $s1, 0x2C($sp)
/* 07E8 */ or     $s1, $a0, $zero
/* 07EC */ sw     $ra, 0x34($sp)
/* 07F0 */ sw     $gp, 0x30($sp)
/* 07F4 */ sw     $s0, 0x28($sp)
/* 07F8 */ lw     $t9, GOT_func_80025F40($gp)
/* 07FC */ lw     $t6, 0x4C($s1)
/* 0800 */ lw     $s0, 0xB8($s1)
/* 0804 */ or     $a0, $s1, $zero
/* 0808 */ or     $a1, $zero, $zero
/* 080C */ or     $a2, $zero, $zero
/* 0810 */ or     $a3, $zero, $zero
/* 0814 */ jalr   $t9
/* 0818 */ sw     $t6, 0x38($sp)
/* 081C */ addiu  $at, $zero, 0x19
/* 0820 */ bne    $v0, $at, .LA2C
/* 0824 */ lw     $gp, 0x30($sp)
/* 0828 */ lb     $v0, 0x14($s0)
/* 082C */ addiu  $t7, $v0, -0x1
/* 0830 */ bgez   $v0, .L940
/* 0834 */ sb     $t7, 0x14($s0)
/* 0838 */ lw     $t9, GOT_func_80014670($gp)
/* 083C */ lw     $t8, 0x38($sp)
/* 0840 */ addiu  $a1, $zero, 0x1
/* 0844 */ jalr   $t9
/* 0848 */ lh     $a0, 0x18($t8)
/* 084C */ lw     $gp, 0x30($sp)
/* 0850 */ addiu  $t9, $zero, 0x2
/* 0854 */ sh     $t9, 0x10($s0)
/* 0858 */ lw     $t9, GOT_func_80023A18($gp)
/* 085C */ or     $a0, $s1, $zero
/* 0860 */ addiu  $a1, $zero, 0x1
/* 0864 */ jalr   $t9
/* 0868 */ nop
/* 086C */ lw     $gp, 0x30($sp)
/* 0870 */ or     $a0, $s1, $zero
/* 0874 */ lw     $t0, GOT_gDLL_modgfx($gp)
/* 0878 */ lw     $t0, 0x0($t0)
/* 087C */ lw     $t1, 0x0($t0)
/* 0880 */ lw     $t9, 0x2C($t1)  # gDLL_modgfx[10]
/* 0884 */ jalr   $t9
/* 0888 */ nop
/* 088C */ lw     $gp, 0x30($sp)
/* 0890 */ addiu  $t2, $zero, 0xB4
/* 0894 */ sh     $t2, 0x12($s0)
/* 0898 */ lw     $t9, GOT_func_800267A4($gp)
/* 089C */ or     $a0, $s1, $zero
/* 08A0 */ jalr   $t9
/* 08A4 */ nop
/* 08A8 */ lw     $gp, 0x30($sp)
/* 08AC */ or     $a0, $s1, $zero
/* 08B0 */ lw     $t9, GOT_func_80026160($gp)
/* 08B4 */ jalr   $t9
/* 08B8 */ nop
/* 08BC */ lw     $gp, 0x30($sp)
/* 08C0 */ lw     $a0, 0x4($s0)
/* 08C4 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 08C8 */ lw     $t3, 0x0($t3)
/* 08CC */ lw     $t4, 0x0($t3)
/* 08D0 */ lw     $t9, 0x24($t4)  # gDLL_amsfx[8]
/* 08D4 */ jalr   $t9
/* 08D8 */ nop
/* 08DC */ beqz   $v0, .L904
/* 08E0 */ lw     $gp, 0x30($sp)
/* 08E4 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 08E8 */ lw     $a0, 0x4($s0)
/* 08EC */ lw     $t5, 0x0($t5)
/* 08F0 */ lw     $t6, 0x0($t5)
/* 08F4 */ lw     $t9, 0x1C($t6)  # gDLL_amsfx[6]
/* 08F8 */ jalr   $t9
/* 08FC */ nop
/* 0900 */ lw     $gp, 0x30($sp)
.L904:
/* 0904 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0908 */ sw     $zero, 0x10($sp)
/* 090C */ sw     $zero, 0x14($sp)
/* 0910 */ lw     $t7, 0x0($t7)
/* 0914 */ sw     $zero, 0x18($sp)
/* 0918 */ or     $a0, $s1, $zero
/* 091C */ lw     $t8, 0x0($t7)
/* 0920 */ addiu  $a1, $zero, 0x9CD
/* 0924 */ addiu  $a2, $zero, 0x7F
/* 0928 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 092C */ addiu  $a3, $s0, 0x4
/* 0930 */ jalr   $t9
/* 0934 */ nop
/* 0938 */ b      .LA2C
/* 093C */ lw     $gp, 0x30($sp)
.L940:
/* 0940 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 0944 */ addiu  $t0, $zero, -0x1
/* 0948 */ sw     $t0, 0x10($sp)
/* 094C */ lw     $t1, 0x0($t1)
/* 0950 */ sw     $zero, 0x14($sp)
/* 0954 */ or     $a0, $s1, $zero
/* 0958 */ lw     $t2, 0x0($t1)
/* 095C */ addiu  $a1, $zero, 0x5A
/* 0960 */ or     $a2, $zero, $zero
/* 0964 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0968 */ or     $a3, $zero, $zero
/* 096C */ jalr   $t9
/* 0970 */ nop
/* 0974 */ lw     $gp, 0x30($sp)
/* 0978 */ addiu  $t3, $zero, -0x1
/* 097C */ sw     $t3, 0x10($sp)
/* 0980 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 0984 */ sw     $zero, 0x14($sp)
/* 0988 */ or     $a0, $s1, $zero
/* 098C */ lw     $t4, 0x0($t4)
/* 0990 */ addiu  $a1, $zero, 0x5B
/* 0994 */ or     $a2, $zero, $zero
/* 0998 */ lw     $t5, 0x0($t4)
/* 099C */ or     $a3, $zero, $zero
/* 09A0 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 09A4 */ jalr   $t9
/* 09A8 */ nop
/* 09AC */ lw     $gp, 0x30($sp)
/* 09B0 */ lw     $a0, 0xC($s0)
/* 09B4 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 09B8 */ lw     $t6, 0x0($t6)
/* 09BC */ lw     $t7, 0x0($t6)
/* 09C0 */ lw     $t9, 0x24($t7)  # gDLL_amsfx[8]
/* 09C4 */ jalr   $t9
/* 09C8 */ nop
/* 09CC */ beqz   $v0, .L9F4
/* 09D0 */ lw     $gp, 0x30($sp)
/* 09D4 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 09D8 */ lw     $a0, 0xC($s0)
/* 09DC */ lw     $t8, 0x0($t8)
/* 09E0 */ lw     $t0, 0x0($t8)
/* 09E4 */ lw     $t9, 0x1C($t0)  # gDLL_amsfx[6]
/* 09E8 */ jalr   $t9
/* 09EC */ nop
/* 09F0 */ lw     $gp, 0x30($sp)
.L9F4:
/* 09F4 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 09F8 */ sw     $zero, 0x10($sp)
/* 09FC */ sw     $zero, 0x14($sp)
/* 0A00 */ lw     $t1, 0x0($t1)
/* 0A04 */ sw     $zero, 0x18($sp)
/* 0A08 */ or     $a0, $s1, $zero
/* 0A0C */ lw     $t2, 0x0($t1)
/* 0A10 */ addiu  $a1, $zero, 0x9F5
/* 0A14 */ addiu  $a2, $zero, 0x7F
/* 0A18 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 0A1C */ addiu  $a3, $s0, 0xC
/* 0A20 */ jalr   $t9
/* 0A24 */ nop
/* 0A28 */ lw     $gp, 0x30($sp)
.LA2C:
/* 0A2C */ lw     $ra, 0x34($sp)
/* 0A30 */ lw     $s0, 0x28($sp)
/* 0A34 */ lw     $s1, 0x2C($sp)
/* 0A38 */ jr     $ra
/* 0A3C */ addiu  $sp, $sp, 0x40

# export 3
glabel DR_IceFire_print
/* 0A40 */ lui    $gp, 0x0
/* 0A44 */ ori    $gp, $gp, 0x0
/* 0A48 */ nop
/* 0A4C */ addiu  $sp, $sp, -0x28
/* 0A50 */ sw     $ra, 0x24($sp)
/* 0A54 */ sw     $gp, 0x20($sp)
/* 0A58 */ lb     $t6, 0x3F($sp)
/* 0A5C */ lw     $t7, 0x38($sp)
/* 0A60 */ lui    $at, 0x3F80
/* 0A64 */ beql   $t6, $zero, .LA88
/* 0A68 */ lw     $ra, 0x24($sp)
/* 0A6C */ lw     $t9, GOT_func_80035000($gp)
/* 0A70 */ mtc1   $at, $f18
/* 0A74 */ sw     $t7, 0x10($sp)
/* 0A78 */ jalr   $t9
/* 0A7C */ swc1   $f18, 0x14($sp)
/* 0A80 */ lw     $gp, 0x20($sp)
/* 0A84 */ lw     $ra, 0x24($sp)
.LA88:
/* 0A88 */ addiu  $sp, $sp, 0x28
/* 0A8C */ jr     $ra
/* 0A90 */ nop

# export 4
glabel DR_IceFire_free
/* 0A94 */ lui    $gp, 0x0
/* 0A98 */ ori    $gp, $gp, 0x0
/* 0A9C */ nop
/* 0AA0 */ addiu  $sp, $sp, -0x20
/* 0AA4 */ sw     $ra, 0x1C($sp)
/* 0AA8 */ sw     $gp, 0x18($sp)
/* 0AAC */ sw     $a0, 0x20($sp)
/* 0AB0 */ sw     $a1, 0x24($sp)
/* 0AB4 */ lw     $t6, GOT_gDLL_modgfx($gp)
/* 0AB8 */ lw     $a0, 0x20($sp)
/* 0ABC */ lw     $t6, 0x0($t6)
/* 0AC0 */ lw     $t7, 0x0($t6)
/* 0AC4 */ lw     $t9, 0x18($t7)  # gDLL_modgfx[5]
/* 0AC8 */ jalr   $t9
/* 0ACC */ nop
/* 0AD0 */ lw     $gp, 0x18($sp)
/* 0AD4 */ lw     $a0, 0x20($sp)
/* 0AD8 */ lw     $t8, GOT_gDLL_expgfx($gp)
/* 0ADC */ lw     $t8, 0x0($t8)
/* 0AE0 */ lw     $t0, 0x0($t8)
/* 0AE4 */ lw     $t9, 0x18($t0)  # gDLL_expgfx[5]
/* 0AE8 */ jalr   $t9
/* 0AEC */ nop
/* 0AF0 */ lw     $gp, 0x18($sp)
/* 0AF4 */ lw     $ra, 0x1C($sp)
/* 0AF8 */ addiu  $sp, $sp, 0x20
/* 0AFC */ jr     $ra
/* 0B00 */ nop

# export 5
glabel DR_IceFire_getModelFlags
/* 0B04 */ sw     $a0, 0x0($sp)
/* 0B08 */ addiu  $v0, $zero, 0x1
/* 0B0C */ jr     $ra
/* 0B10 */ nop

# export 6
glabel DR_IceFire_getStateSize
/* 0B14 */ sw     $a0, 0x0($sp)
/* 0B18 */ sw     $a1, 0x4($sp)
/* 0B1C */ addiu  $v0, $zero, 0x18
/* 0B20 */ jr     $ra
/* 0B24 */ nop
/* 0B28 */ nop
/* 0B2C */ nop

dll_rodata
ro_0:
    .word 0x3E051EB8  # 0.13f
ro_4:
    .word 0x3FCCCCCD  # 1.6f
    .word 0x00000000
    .word 0x00000000
