# DLL 296 (id 0x8057): MediumBasket (objects: MediumBasket, MediumMetalCrat)
# text 0x16C0, rodata 0x40, data 0x50, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   MediumBasket_ctor
dll_dtor   MediumBasket_dtor
dll_export MediumBasket_setup  # 0
dll_export MediumBasket_control  # 1
dll_export MediumBasket_update  # 2
dll_export MediumBasket_print  # 3
dll_export MediumBasket_free  # 4
dll_export MediumBasket_getModelFlags  # 5
dll_export MediumBasket_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import func_800267A4, 0x14
got_import dllLoadActual, 0x18
got_import func_800155C4, 0x1C
got_import D_8008C980, 0x20
got_import func_80023914, 0x24
got_import D_8008C9F4, 0x28
got_import D_8008C958, 0x2C
got_import func_8002674C, 0x30
got_import D_8008C950, 0x34
got_import func_8002601C, 0x38
got_import D_8008C9A4, 0x3C
got_import D_80092A70, 0x40
got_import D_80092A74, 0x44
got_import func_8001625C, 0x48
got_import func_80036FBC, 0x4C
got_import func_80035000, 0x50
got_import D_8008C9B8, 0x54
got_import dllFree, 0x58
got_import func_800233F4, 0x5C
got_import func_800213EC, 0x60
got_import sqrtf, 0x64
got_import func_80015DAC, 0x68
got_import func_800160E0, 0x6C
got_import func_80014670, 0x70
dll_gp_relocs
    .word MediumBasket_setup
    .word MediumBasket_control
    .word MediumBasket_print
    .word MediumBasket_free
    .word MediumBasket_func_C50
dll_data_relocs
dll_got_end

dll_text

glabel MediumBasket_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel MediumBasket_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel MediumBasket_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x48
/* 0028 */ sw     $s2, 0x1C($sp)
/* 002C */ sw     $s1, 0x18($sp)
/* 0030 */ or     $s1, $a0, $zero
/* 0034 */ or     $s2, $a1, $zero
/* 0038 */ sw     $ra, 0x24($sp)
/* 003C */ sw     $gp, 0x20($sp)
/* 0040 */ sw     $s0, 0x14($sp)
/* 0044 */ sw     $a2, 0x50($sp)
/* 0048 */ lw     $t7, GOT_data($gp)
/* 004C */ addiu  $t6, $sp, 0x38
/* 0050 */ lw     $t2, GOT_data($gp)
/* 0054 */ addiu  $t7, $t7, %lo(data_20)
/* 0058 */ lw     $at, 0x0($t7)
/* 005C */ lw     $t0, 0x4($t7)
/* 0060 */ addiu  $t2, $t2, %lo(data_2C)
/* 0064 */ sw     $at, 0x0($t6)
/* 0068 */ lw     $at, 0x8($t7)
/* 006C */ sw     $t0, 0x4($t6)
/* 0070 */ addiu  $t1, $sp, 0x30
/* 0074 */ sw     $at, 0x8($t6)
/* 0078 */ lw     $t5, 0x4($t2)
/* 007C */ lw     $at, 0x0($t2)
/* 0080 */ sw     $t5, 0x4($t1)
/* 0084 */ sw     $at, 0x0($t1)
/* 0088 */ lb     $t9, 0x18($s2)
/* 008C */ lw     $s0, 0xB8($s1)
/* 0090 */ addiu  $at, $zero, 0xFF
/* 0094 */ sll    $t8, $t9, 8
/* 0098 */ sh     $t8, 0x0($s1)
/* 009C */ lh     $t6, 0x1E($s2)
/* 00A0 */ sh     $t6, 0x12($s0)
/* 00A4 */ lh     $v0, 0x1C($s2)
/* 00A8 */ bnez   $v0, .LB8
/* 00AC */ nop
/* 00B0 */ b      .LD8
/* 00B4 */ sw     $zero, 0x0($s0)
.LB8:
/* 00B8 */ bne    $v0, $at, .LCC
/* 00BC */ sll    $t0, $v0, 4
/* 00C0 */ addiu  $t7, $zero, -0x1
/* 00C4 */ b      .LD8
/* 00C8 */ sw     $t7, 0x0($s0)
.LCC:
/* 00CC */ subu   $t0, $t0, $v0
/* 00D0 */ sll    $t0, $t0, 2
/* 00D4 */ sw     $t0, 0x0($s0)
.LD8:
/* 00D8 */ lw     $t9, GOT_func_800147EC($gp)
/* 00DC */ lh     $a0, 0x12($s0)
/* 00E0 */ jalr   $t9
/* 00E4 */ nop
/* 00E8 */ beqz   $v0, .L110
/* 00EC */ lw     $gp, 0x20($sp)
/* 00F0 */ lui    $at, 0x3F80
/* 00F4 */ mtc1   $at, $f4
/* 00F8 */ or     $a0, $s1, $zero
/* 00FC */ swc1   $f4, 0x4($s0)
/* 0100 */ lw     $t9, GOT_func_800267A4($gp)
/* 0104 */ jalr   $t9
/* 0108 */ nop
/* 010C */ lw     $gp, 0x20($sp)
.L110:
/* 0110 */ lb     $t4, 0x19($s2)
/* 0114 */ addiu  $a0, $zero, 0x1003
/* 0118 */ addiu  $a1, $zero, 0x1
/* 011C */ sb     $t4, 0x15($s0)
/* 0120 */ lw     $t9, GOT_dllLoadActual($gp)
/* 0124 */ or     $a2, $zero, $zero
/* 0128 */ jalr   $t9
/* 012C */ nop
/* 0130 */ lw     $gp, 0x20($sp)
/* 0134 */ addiu  $a0, $zero, 0x1002
/* 0138 */ addiu  $a1, $zero, 0x1
/* 013C */ lw     $t9, GOT_dllLoadActual($gp)
/* 0140 */ lw     $at, GOT_data($gp)
/* 0144 */ or     $a2, $zero, $zero
/* 0148 */ jalr   $t9
/* 014C */ sw     $v0, %lo(data_0)($at)
/* 0150 */ lw     $gp, 0x20($sp)
/* 0154 */ or     $a0, $zero, $zero
/* 0158 */ addiu  $a1, $zero, 0x64
/* 015C */ lw     $at, GOT_data($gp)
/* 0160 */ sw     $v0, %lo(data_4)($at)
/* 0164 */ sw     $zero, 0x8($s0)
/* 0168 */ lw     $t9, GOT_func_800155C4($gp)
/* 016C */ jalr   $t9
/* 0170 */ nop
/* 0174 */ lw     $gp, 0x20($sp)
/* 0178 */ addiu  $t3, $v0, 0x12C
/* 017C */ addiu  $t1, $zero, 0x190
/* 0180 */ sh     $t3, 0xE($s0)
/* 0184 */ sh     $t1, 0x10($s0)
/* 0188 */ lh     $t2, 0x1A($s2)
/* 018C */ addiu  $at, $zero, 0x3DE
/* 0190 */ addiu  $t4, $sp, 0x38
/* 0194 */ sb     $t2, 0x16($s0)
/* 0198 */ lhu    $t5, 0xB0($s1)
/* 019C */ lh     $v1, 0x46($s1)
/* 01A0 */ ori    $t9, $t5, 0x2000
/* 01A4 */ sh     $t9, 0xB0($s1)
/* 01A8 */ lb     $t8, 0x18($s2)
/* 01AC */ sll    $t6, $t8, 8
/* 01B0 */ bne    $v1, $at, .L1E0
/* 01B4 */ sh     $t6, 0x0($s1)
/* 01B8 */ lbu    $t7, 0x15($s0)
/* 01BC */ addiu  $t2, $zero, 0x6B5
/* 01C0 */ addiu  $t5, $zero, 0x6B6
/* 01C4 */ sll    $t0, $t7, 1
/* 01C8 */ addu   $t3, $t0, $t4
/* 01CC */ lh     $t1, 0x0($t3)
/* 01D0 */ sh     $t2, 0x18($s0)
/* 01D4 */ sh     $t5, 0x1A($s0)
/* 01D8 */ b      .L210
/* 01DC */ sb     $t1, 0x15($s0)
.L1E0:
/* 01E0 */ addiu  $at, $zero, 0x49F
/* 01E4 */ bne    $v1, $at, .L210
/* 01E8 */ addiu  $t6, $sp, 0x30
/* 01EC */ lbu    $t9, 0x15($s0)
/* 01F0 */ addiu  $t4, $zero, 0x372
/* 01F4 */ addiu  $t3, $zero, 0x371
/* 01F8 */ sll    $t8, $t9, 1
/* 01FC */ addu   $t7, $t8, $t6
/* 0200 */ lh     $t0, 0x0($t7)
/* 0204 */ sh     $t4, 0x18($s0)
/* 0208 */ sh     $t3, 0x1A($s0)
/* 020C */ sb     $t0, 0x15($s0)
.L210:
/* 0210 */ lw     $v0, 0x64($s1)
/* 0214 */ beql   $v0, $zero, .L23C
/* 0218 */ lw     $ra, 0x24($sp)
/* 021C */ lw     $t1, 0x30($v0)
/* 0220 */ ori    $t2, $t1, 0x8000
/* 0224 */ sw     $t2, 0x30($v0)
/* 0228 */ lw     $v0, 0x64($s1)
/* 022C */ lwc1   $f0, 0x0($v0)
/* 0230 */ add.s  $f6, $f0, $f0
/* 0234 */ swc1   $f6, 0x2C($v0)
/* 0238 */ lw     $ra, 0x24($sp)
.L23C:
/* 023C */ lw     $s0, 0x14($sp)
/* 0240 */ lw     $s1, 0x18($sp)
/* 0244 */ lw     $s2, 0x1C($sp)
/* 0248 */ jr     $ra
/* 024C */ addiu  $sp, $sp, 0x48

# export 1
glabel MediumBasket_control
/* 0250 */ lui    $gp, 0x0
/* 0254 */ ori    $gp, $gp, 0x0
/* 0258 */ nop
/* 025C */ addiu  $sp, $sp, -0xA0
/* 0260 */ sw     $s1, 0x2C($sp)
/* 0264 */ or     $s1, $a0, $zero
/* 0268 */ sw     $ra, 0x34($sp)
/* 026C */ sw     $gp, 0x30($sp)
/* 0270 */ sw     $s0, 0x28($sp)
/* 0274 */ lw     $t7, GOT_data($gp)
/* 0278 */ lw     $v1, 0x4C($s1)
/* 027C */ addiu  $t6, $sp, 0x88
/* 0280 */ addiu  $t7, $t7, %lo(data_34)
/* 0284 */ lw     $at, 0x0($t7)
/* 0288 */ lw     $t0, 0x4($t7)
/* 028C */ lw     $t3, GOT_data($gp)
/* 0290 */ sw     $at, 0x0($t6)
/* 0294 */ lw     $at, 0x8($t7)
/* 0298 */ sw     $t0, 0x4($t6)
/* 029C */ addiu  $t1, $zero, -0x1
/* 02A0 */ sw     $at, 0x8($t6)
/* 02A4 */ lui    $at, 0x3F80
/* 02A8 */ mtc1   $at, $f4
/* 02AC */ sw     $t1, 0x7C($sp)
/* 02B0 */ addiu  $t3, $t3, %lo(data_40)
/* 02B4 */ swc1   $f4, 0x70($sp)
/* 02B8 */ lw     $t9, 0x4($t3)
/* 02BC */ lw     $at, 0x0($t3)
/* 02C0 */ addiu  $t2, $sp, 0x60
/* 02C4 */ sw     $t9, 0x4($t2)
/* 02C8 */ sw     $at, 0x0($t2)
/* 02CC */ lw     $at, 0x8($t3)
/* 02D0 */ lw     $t9, 0xC($t3)
/* 02D4 */ lw     $t8, GOT_D_8008C980($gp)
/* 02D8 */ sw     $at, 0x8($t2)
/* 02DC */ sw     $t9, 0xC($t2)
/* 02E0 */ lw     $t8, 0x0($t8)
/* 02E4 */ sw     $v1, 0x94($sp)
/* 02E8 */ addiu  $a0, $sp, 0x70
/* 02EC */ lw     $t6, 0x0($t8)
/* 02F0 */ lw     $t9, 0x18($t6)  # D_8008C980[5]
/* 02F4 */ jalr   $t9
/* 02F8 */ nop
/* 02FC */ lw     $gp, 0x30($sp)
/* 0300 */ lw     $s0, 0xB8($s1)
/* 0304 */ lw     $t9, GOT_func_80023914($gp)
/* 0308 */ jalr   $t9
/* 030C */ nop
/* 0310 */ lw     $gp, 0x30($sp)
/* 0314 */ sw     $v0, 0x98($sp)
/* 0318 */ lw     $v1, 0x94($sp)
/* 031C */ lw     $t7, GOT_D_8008C9F4($gp)
/* 0320 */ lw     $a0, 0x14($v1)
/* 0324 */ lw     $t7, 0x0($t7)
/* 0328 */ lw     $t0, 0x0($t7)
/* 032C */ lw     $t9, 0x68($t0)  # D_8008C9F4[25]
/* 0330 */ jalr   $t9
/* 0334 */ nop
/* 0338 */ lw     $gp, 0x30($sp)
/* 033C */ beqz   $v0, .L9AC
/* 0340 */ lw     $v1, 0x94($sp)
/* 0344 */ mtc1   $zero, $f2
/* 0348 */ lwc1   $f0, 0x4($s0)
/* 034C */ c.lt.s $f2, $f0
/* 0350 */ nop
/* 0354 */ bc1fl  .L3C8
/* 0358 */ lh     $v0, 0xC($s0)
/* 035C */ lw     $t1, 0x0($s0)
/* 0360 */ addiu  $at, $zero, -0x1
/* 0364 */ beql   $t1, $at, .L9B0
/* 0368 */ lw     $ra, 0x34($sp)
/* 036C */ lw     $at, GOT_D_8008C958($gp)
/* 0370 */ lwc1   $f8, 0x70($sp)
/* 0374 */ lwc1   $f6, 0x0($at)
/* 0378 */ mul.s  $f10, $f6, $f8
/* 037C */ sub.s  $f16, $f0, $f10
/* 0380 */ swc1   $f16, 0x4($s0)
/* 0384 */ lwc1   $f18, 0x4($s0)
/* 0388 */ c.le.s $f18, $f2
/* 038C */ nop
/* 0390 */ bc1fl  .L9B0
/* 0394 */ lw     $ra, 0x34($sp)
/* 0398 */ swc1   $f2, 0x4($s0)
/* 039C */ sh     $zero, 0xC($s0)
/* 03A0 */ lw     $t9, GOT_func_8002674C($gp)
/* 03A4 */ or     $a0, $s1, $zero
/* 03A8 */ jalr   $t9
/* 03AC */ nop
/* 03B0 */ lbu    $t5, 0xAF($s1)
/* 03B4 */ lw     $gp, 0x30($sp)
/* 03B8 */ andi   $t4, $t5, 0xFFF7
/* 03BC */ b      .L9AC
/* 03C0 */ sb     $t4, 0xAF($s1)
/* 03C4 */ lh     $v0, 0xC($s0)
.L3C8:
/* 03C8 */ beql   $v0, $zero, .L4BC
/* 03CC */ lh     $t7, 0x1C($s0)
/* 03D0 */ mtc1   $zero, $f4
/* 03D4 */ lw     $t2, GOT_D_8008C950($gp)
/* 03D8 */ swc1   $f4, 0x20($s0)
/* 03DC */ lbu    $t2, 0x0($t2)
/* 03E0 */ subu   $t3, $v0, $t2
/* 03E4 */ sh     $t3, 0xC($s0)
/* 03E8 */ lh     $v0, 0xC($s0)
/* 03EC */ bgtzl  $v0, .L4B0
/* 03F0 */ slti   $at, $v0, 0x33
/* 03F4 */ lw     $v0, 0x0($s0)
/* 03F8 */ lui    $at, 0x3F80
/* 03FC */ blezl  $v0, .L450
/* 0400 */ mtc1   $at, $f10
/* 0404 */ lui    $at, 0x3F80
/* 0408 */ mtc1   $at, $f6
/* 040C */ lw     $t8, GOT_D_8008C9F4($gp)
/* 0410 */ mtc1   $v0, $f8
/* 0414 */ swc1   $f6, 0x4($s0)
/* 0418 */ lw     $t8, 0x0($t8)
/* 041C */ lw     $a0, 0x14($v1)
/* 0420 */ cvt.s.w $f8, $f8
/* 0424 */ sw     $v1, 0x94($sp)
/* 0428 */ lw     $t6, 0x0($t8)
/* 042C */ lw     $t9, 0x64($t6)  # D_8008C9F4[24]
/* 0430 */ mfc1   $a1, $f8
/* 0434 */ jalr   $t9
/* 0438 */ nop
/* 043C */ mtc1   $zero, $f2
/* 0440 */ lw     $gp, 0x30($sp)
/* 0444 */ b      .L458
/* 0448 */ lw     $v1, 0x94($sp)
/* 044C */ mtc1   $at, $f10
.L450:
/* 0450 */ nop
/* 0454 */ swc1   $f10, 0x4($s0)
.L458:
/* 0458 */ lwc1   $f16, 0x8($v1)
/* 045C */ or     $a0, $s1, $zero
/* 0460 */ swc1   $f16, 0xC($s1)
/* 0464 */ lwc1   $f18, 0xC($v1)
/* 0468 */ swc1   $f18, 0x10($s1)
/* 046C */ lwc1   $f4, 0x10($v1)
/* 0470 */ swc1   $f4, 0x14($s1)
/* 0474 */ lwc1   $f6, 0x8($v1)
/* 0478 */ swc1   $f6, 0x80($s1)
/* 047C */ lwc1   $f8, 0xC($v1)
/* 0480 */ swc1   $f8, 0x84($s1)
/* 0484 */ lwc1   $f10, 0x10($v1)
/* 0488 */ swc1   $f2, 0x24($s1)
/* 048C */ swc1   $f2, 0x28($s1)
/* 0490 */ swc1   $f2, 0x2C($s1)
/* 0494 */ swc1   $f10, 0x88($s1)
/* 0498 */ lw     $t9, GOT_func_800267A4($gp)
/* 049C */ jalr   $t9
/* 04A0 */ nop
/* 04A4 */ lw     $gp, 0x30($sp)
/* 04A8 */ lh     $v0, 0xC($s0)
/* 04AC */ slti   $at, $v0, 0x33
.L4B0:
/* 04B0 */ bnel   $at, $zero, .L9B0
/* 04B4 */ lw     $ra, 0x34($sp)
/* 04B8 */ lh     $t7, 0x1C($s0)
.L4BC:
/* 04BC */ lui    $at, 0xBF00
/* 04C0 */ mtc1   $at, $f4
/* 04C4 */ sh     $t7, 0x2($s1)
/* 04C8 */ lh     $t0, 0x1C($s0)
/* 04CC */ or     $a0, $s1, $zero
/* 04D0 */ addiu  $a1, $sp, 0x9C
/* 04D4 */ mtc1   $t0, $f16
/* 04D8 */ addiu  $a2, $sp, 0x7C
/* 04DC */ addiu  $a3, $sp, 0x78
/* 04E0 */ cvt.s.w $f18, $f16
/* 04E4 */ addiu  $t4, $sp, 0x54
/* 04E8 */ addiu  $t2, $sp, 0x58
/* 04EC */ addiu  $t3, $sp, 0x5C
/* 04F0 */ mul.s  $f6, $f18, $f4
/* 04F4 */ trunc.w.s $f8, $f6
/* 04F8 */ mfc1   $t5, $f8
/* 04FC */ nop
/* 0500 */ sh     $t5, 0x1C($s0)
/* 0504 */ lh     $v0, 0x2($s1)
/* 0508 */ slti   $at, $v0, 0xA
/* 050C */ beqz   $at, .L520
/* 0510 */ slti   $at, $v0, -0x9
/* 0514 */ bnez   $at, .L520
/* 0518 */ nop
/* 051C */ sh     $zero, 0x2($s1)
.L520:
/* 0520 */ lw     $t9, GOT_func_8002601C($gp)
/* 0524 */ sw     $t4, 0x10($sp)
/* 0528 */ sw     $t2, 0x14($sp)
/* 052C */ jalr   $t9
/* 0530 */ sw     $t3, 0x18($sp)
/* 0534 */ lw     $gp, 0x30($sp)
/* 0538 */ beqz   $v0, .L734
/* 053C */ sw     $v0, 0x80($sp)
/* 0540 */ lbu    $t8, 0x17($s0)
/* 0544 */ lw     $t6, 0x78($sp)
/* 0548 */ addu   $t9, $t8, $t6
/* 054C */ andi   $t7, $t9, 0xFF
/* 0550 */ slti   $at, $t7, 0x2
/* 0554 */ beqz   $at, .L664
/* 0558 */ sb     $t9, 0x17($s0)
/* 055C */ lw     $t0, GOT_D_8008C9A4($gp)
/* 0560 */ lhu    $a1, 0x18($s0)
/* 0564 */ sw     $zero, 0x18($sp)
/* 0568 */ lw     $t0, 0x0($t0)
/* 056C */ sw     $zero, 0x14($sp)
/* 0570 */ sw     $zero, 0x10($sp)
/* 0574 */ lw     $t1, 0x0($t0)
/* 0578 */ or     $a0, $s1, $zero
/* 057C */ addiu  $a2, $zero, 0x7F
/* 0580 */ lw     $t9, 0xC($t1)  # D_8008C9A4[2]
/* 0584 */ or     $a3, $zero, $zero
/* 0588 */ jalr   $t9
/* 058C */ nop
/* 0590 */ lui    $at, 0x3F80
/* 0594 */ mtc1   $at, $f10
/* 0598 */ lui    $at, 0x4140
/* 059C */ mtc1   $at, $f16
/* 05A0 */ lw     $gp, 0x30($sp)
/* 05A4 */ swc1   $f10, 0x20($s0)
/* 05A8 */ swc1   $f16, 0x24($s0)
/* 05AC */ lh     $t5, 0x46($s1)
/* 05B0 */ addiu  $at, $zero, 0x3DE
/* 05B4 */ bnel   $t5, $at, .L5DC
/* 05B8 */ lw     $t4, 0x80($sp)
/* 05BC */ lw     $t9, GOT_func_800155C4($gp)
/* 05C0 */ addiu  $a0, $zero, 0x258
/* 05C4 */ addiu  $a1, $zero, 0x320
/* 05C8 */ jalr   $t9
/* 05CC */ nop
/* 05D0 */ lw     $gp, 0x30($sp)
/* 05D4 */ sh     $v0, 0x1C($s0)
/* 05D8 */ lw     $t4, 0x80($sp)
.L5DC:
/* 05DC */ addiu  $at, $zero, 0xF
/* 05E0 */ lwc1   $f18, 0x54($sp)
/* 05E4 */ beq    $t4, $at, .L734
/* 05E8 */ addiu  $t2, $zero, -0x1
/* 05EC */ lw     $at, GOT_D_80092A70($gp)
/* 05F0 */ lwc1   $f8, 0x5C($sp)
/* 05F4 */ lw     $t8, GOT_data($gp)
/* 05F8 */ lwc1   $f4, 0x0($at)
/* 05FC */ lw     $at, GOT_D_80092A74($gp)
/* 0600 */ lw     $t8, %lo(data_4)($t8)
/* 0604 */ add.s  $f6, $f18, $f4
/* 0608 */ lwc1   $f10, 0x0($at)
/* 060C */ lui    $at, 0x3F80
/* 0610 */ mtc1   $at, $f18
/* 0614 */ add.s  $f16, $f8, $f10
/* 0618 */ addiu  $t3, $sp, 0x60
/* 061C */ swc1   $f6, 0x54($sp)
/* 0620 */ sh     $zero, 0x4C($sp)
/* 0624 */ swc1   $f16, 0x5C($sp)
/* 0628 */ sh     $zero, 0x4A($sp)
/* 062C */ sh     $zero, 0x48($sp)
/* 0630 */ sw     $t3, 0x14($sp)
/* 0634 */ sw     $t2, 0x10($sp)
/* 0638 */ swc1   $f18, 0x50($sp)
/* 063C */ lw     $t6, 0x0($t8)
/* 0640 */ or     $a0, $zero, $zero
/* 0644 */ addiu  $a1, $zero, 0x1
/* 0648 */ lw     $t9, 0x4($t6)
/* 064C */ addiu  $a2, $sp, 0x48
/* 0650 */ addiu  $a3, $zero, 0x401
/* 0654 */ jalr   $t9
/* 0658 */ nop
/* 065C */ b      .L734
/* 0660 */ lw     $gp, 0x30($sp)
.L664:
/* 0664 */ lw     $a0, 0x8($s0)
/* 0668 */ beqz   $a0, .L690
/* 066C */ nop
/* 0670 */ lw     $t7, GOT_D_8008C9A4($gp)
/* 0674 */ lw     $t7, 0x0($t7)
/* 0678 */ lw     $t0, 0x0($t7)
/* 067C */ lw     $t9, 0x1C($t0)  # D_8008C9A4[6]
/* 0680 */ jalr   $t9
/* 0684 */ nop
/* 0688 */ lw     $gp, 0x30($sp)
/* 068C */ sw     $zero, 0x8($s0)
.L690:
/* 0690 */ lw     $t5, GOT_data($gp)
/* 0694 */ addiu  $t1, $zero, -0x1
/* 0698 */ sw     $t1, 0x10($sp)
/* 069C */ lw     $t5, %lo(data_0)($t5)
/* 06A0 */ sw     $zero, 0x14($sp)
/* 06A4 */ or     $a0, $s1, $zero
/* 06A8 */ lw     $t4, 0x0($t5)
/* 06AC */ addiu  $a1, $zero, 0x1
/* 06B0 */ or     $a2, $zero, $zero
/* 06B4 */ lw     $t9, 0x4($t4)
/* 06B8 */ addiu  $a3, $zero, 0x2
/* 06BC */ jalr   $t9
/* 06C0 */ nop
/* 06C4 */ lw     $gp, 0x30($sp)
/* 06C8 */ lhu    $a1, 0x1A($s0)
/* 06CC */ sw     $zero, 0x18($sp)
/* 06D0 */ lw     $t2, GOT_D_8008C9A4($gp)
/* 06D4 */ sw     $zero, 0x14($sp)
/* 06D8 */ sw     $zero, 0x10($sp)
/* 06DC */ lw     $t2, 0x0($t2)
/* 06E0 */ or     $a0, $s1, $zero
/* 06E4 */ addiu  $a2, $zero, 0x7F
/* 06E8 */ lw     $t3, 0x0($t2)
/* 06EC */ or     $a3, $zero, $zero
/* 06F0 */ lw     $t9, 0xC($t3)  # D_8008C9A4[2]
/* 06F4 */ jalr   $t9
/* 06F8 */ nop
/* 06FC */ lw     $gp, 0x30($sp)
/* 0700 */ addiu  $t8, $zero, 0x32
/* 0704 */ sh     $t8, 0xC($s0)
/* 0708 */ lw     $t9, GOT_text($gp)
/* 070C */ sb     $zero, 0x17($s0)
/* 0710 */ lw     $a1, 0x98($sp)
/* 0714 */ addiu  $t9, $t9, %lo(MediumBasket_func_C50)
/* 0718 */ or     $a0, $s1, $zero
/* 071C */ jalr   $t9
/* 0720 */ or     $a2, $s0, $zero
/* 0724 */ lbu    $t6, 0xAF($s1)
/* 0728 */ lw     $gp, 0x30($sp)
/* 072C */ ori    $t7, $t6, 0x8
/* 0730 */ sb     $t7, 0xAF($s1)
.L734:
/* 0734 */ lw     $t9, GOT_func_80023914($gp)
/* 0738 */ jalr   $t9
/* 073C */ nop
/* 0740 */ lw     $gp, 0x30($sp)
/* 0744 */ addiu  $a0, $v0, 0x18
/* 0748 */ addiu  $a1, $s1, 0x18
/* 074C */ lw     $t9, GOT_func_8001625C($gp)
/* 0750 */ jalr   $t9
/* 0754 */ nop
/* 0758 */ lw     $gp, 0x30($sp)
/* 075C */ lh     $t0, 0xE($s0)
/* 0760 */ mov.s  $f2, $f0
/* 0764 */ lw     $t1, GOT_D_8008C950($gp)
/* 0768 */ lbu    $t1, 0x0($t1)
/* 076C */ subu   $t5, $t0, $t1
/* 0770 */ sh     $t5, 0xE($s0)
/* 0774 */ lh     $t4, 0xE($s0)
/* 0778 */ bgtzl  $t4, .L868
/* 077C */ lbu    $v0, 0x15($s0)
/* 0780 */ lw     $t9, GOT_func_800155C4($gp)
/* 0784 */ or     $a0, $zero, $zero
/* 0788 */ addiu  $a1, $zero, 0x64
/* 078C */ jalr   $t9
/* 0790 */ swc1   $f2, 0x74($sp)
/* 0794 */ lw     $gp, 0x30($sp)
/* 0798 */ lwc1   $f2, 0x74($sp)
/* 079C */ addiu  $t2, $v0, 0x12C
/* 07A0 */ lw     $at, GOT_ro($gp)
/* 07A4 */ sh     $t2, 0xE($s0)
/* 07A8 */ lwc1   $f4, %lo(ro_0)($at)
/* 07AC */ c.lt.s $f2, $f4
/* 07B0 */ nop
/* 07B4 */ bc1fl  .L928
/* 07B8 */ lwc1   $f0, 0x20($s0)
/* 07BC */ lbu    $v0, 0x15($s0)
/* 07C0 */ addiu  $at, $zero, 0x5
/* 07C4 */ beq    $v0, $at, .L7E4
/* 07C8 */ addiu  $at, $zero, 0x6
/* 07CC */ beq    $v0, $at, .L7E4
/* 07D0 */ addiu  $at, $zero, 0x7
/* 07D4 */ beq    $v0, $at, .L7E4
/* 07D8 */ addiu  $at, $zero, 0x8
/* 07DC */ bne    $v0, $at, .L820
/* 07E0 */ nop
.L7E4:
/* 07E4 */ lw     $t3, GOT_D_8008C9A4($gp)
/* 07E8 */ sw     $zero, 0x10($sp)
/* 07EC */ sw     $zero, 0x14($sp)
/* 07F0 */ lw     $t3, 0x0($t3)
/* 07F4 */ sw     $zero, 0x18($sp)
/* 07F8 */ or     $a0, $zero, $zero
/* 07FC */ lw     $t9, 0x0($t3)
/* 0800 */ addiu  $a1, $zero, 0x64D
/* 0804 */ addiu  $a2, $zero, 0x39
/* 0808 */ lw     $t9, 0xC($t9)  # D_8008C9A4[2]
/* 080C */ or     $a3, $zero, $zero
/* 0810 */ jalr   $t9
/* 0814 */ nop
/* 0818 */ b      .L924
/* 081C */ lw     $gp, 0x30($sp)
.L820:
/* 0820 */ bnel   $v0, $zero, .L928
/* 0824 */ lwc1   $f0, 0x20($s0)
/* 0828 */ lw     $t8, GOT_D_8008C9A4($gp)
/* 082C */ sw     $zero, 0x10($sp)
/* 0830 */ sw     $zero, 0x14($sp)
/* 0834 */ lw     $t8, 0x0($t8)
/* 0838 */ sw     $zero, 0x18($sp)
/* 083C */ or     $a0, $zero, $zero
/* 0840 */ lw     $t6, 0x0($t8)
/* 0844 */ addiu  $a1, $zero, 0x6B7
/* 0848 */ addiu  $a2, $zero, 0x39
/* 084C */ lw     $t9, 0xC($t6)  # D_8008C9A4[2]
/* 0850 */ or     $a3, $zero, $zero
/* 0854 */ jalr   $t9
/* 0858 */ nop
/* 085C */ b      .L924
/* 0860 */ lw     $gp, 0x30($sp)
/* 0864 */ lbu    $v0, 0x15($s0)
.L868:
/* 0868 */ addiu  $at, $zero, 0x1
/* 086C */ beq    $v0, $at, .L88C
/* 0870 */ addiu  $at, $zero, 0x2
/* 0874 */ beq    $v0, $at, .L88C
/* 0878 */ addiu  $at, $zero, 0x3
/* 087C */ beq    $v0, $at, .L88C
/* 0880 */ addiu  $at, $zero, 0x4
/* 0884 */ bnel   $v0, $at, .L928
/* 0888 */ lwc1   $f0, 0x20($s0)
.L88C:
/* 088C */ lw     $a0, 0x8($s0)
/* 0890 */ bnez   $a0, .L8EC
/* 0894 */ nop
/* 0898 */ lw     $at, GOT_ro($gp)
/* 089C */ lwc1   $f6, %lo(ro_4)($at)
/* 08A0 */ c.lt.s $f0, $f6
/* 08A4 */ nop
/* 08A8 */ bc1fl  .L928
/* 08AC */ lwc1   $f0, 0x20($s0)
/* 08B0 */ lw     $t7, GOT_D_8008C9A4($gp)
/* 08B4 */ sw     $zero, 0x10($sp)
/* 08B8 */ sw     $zero, 0x14($sp)
/* 08BC */ lw     $t7, 0x0($t7)
/* 08C0 */ sw     $zero, 0x18($sp)
/* 08C4 */ or     $a0, $s1, $zero
/* 08C8 */ lw     $t0, 0x0($t7)
/* 08CC */ addiu  $a1, $zero, 0x64C
/* 08D0 */ addiu  $a2, $zero, 0x39
/* 08D4 */ lw     $t9, 0xC($t0)  # D_8008C9A4[2]
/* 08D8 */ addiu  $a3, $s0, 0x8
/* 08DC */ jalr   $t9
/* 08E0 */ nop
/* 08E4 */ b      .L924
/* 08E8 */ lw     $gp, 0x30($sp)
.L8EC:
/* 08EC */ lw     $at, GOT_ro($gp)
/* 08F0 */ lwc1   $f8, %lo(ro_8)($at)
/* 08F4 */ c.le.s $f8, $f0
/* 08F8 */ nop
/* 08FC */ bc1fl  .L928
/* 0900 */ lwc1   $f0, 0x20($s0)
/* 0904 */ lw     $t1, GOT_D_8008C9A4($gp)
/* 0908 */ lw     $t1, 0x0($t1)
/* 090C */ lw     $t5, 0x0($t1)
/* 0910 */ lw     $t9, 0x1C($t5)  # D_8008C9A4[6]
/* 0914 */ jalr   $t9
/* 0918 */ nop
/* 091C */ lw     $gp, 0x30($sp)
/* 0920 */ sw     $zero, 0x8($s0)
.L924:
/* 0924 */ lwc1   $f0, 0x20($s0)
.L928:
/* 0928 */ mtc1   $zero, $f10
/* 092C */ nop
/* 0930 */ c.lt.s $f10, $f0
/* 0934 */ nop
/* 0938 */ bc1fl  .L9B0
/* 093C */ lw     $ra, 0x34($sp)
/* 0940 */ lw     $at, GOT_D_8008C958($gp)
/* 0944 */ lwc1   $f2, 0x24($s0)
/* 0948 */ mtc1   $zero, $f6
/* 094C */ lwc1   $f16, 0x0($at)
/* 0950 */ lui    $at, 0x42F0
/* 0954 */ mul.s  $f18, $f16, $f2
/* 0958 */ add.s  $f4, $f0, $f18
/* 095C */ swc1   $f4, 0x20($s0)
/* 0960 */ lwc1   $f0, 0x20($s0)
/* 0964 */ c.lt.s $f0, $f6
/* 0968 */ nop
/* 096C */ bc1fl  .L984
/* 0970 */ mtc1   $at, $f12
/* 0974 */ mtc1   $zero, $f8
/* 0978 */ b      .L9AC
/* 097C */ swc1   $f8, 0x20($s0)
/* 0980 */ mtc1   $at, $f12
.L984:
/* 0984 */ nop
/* 0988 */ c.lt.s $f12, $f0
/* 098C */ nop
/* 0990 */ bc1fl  .L9B0
/* 0994 */ lw     $ra, 0x34($sp)
/* 0998 */ sub.s  $f10, $f0, $f12
/* 099C */ neg.s  $f18, $f2
/* 09A0 */ sub.s  $f16, $f12, $f10
/* 09A4 */ swc1   $f18, 0x24($s0)
/* 09A8 */ swc1   $f16, 0x20($s0)
.L9AC:
/* 09AC */ lw     $ra, 0x34($sp)
.L9B0:
/* 09B0 */ lw     $s0, 0x28($sp)
/* 09B4 */ lw     $s1, 0x2C($sp)
/* 09B8 */ jr     $ra
/* 09BC */ addiu  $sp, $sp, 0xA0

# export 2
glabel MediumBasket_update
/* 09C0 */ sw     $a0, 0x0($sp)
/* 09C4 */ jr     $ra
/* 09C8 */ nop

# export 3
glabel MediumBasket_print
/* 09CC */ lui    $gp, 0x0
/* 09D0 */ ori    $gp, $gp, 0x0
/* 09D4 */ nop
/* 09D8 */ addiu  $sp, $sp, -0x30
/* 09DC */ sw     $ra, 0x24($sp)
/* 09E0 */ sw     $gp, 0x20($sp)
/* 09E4 */ sw     $a0, 0x30($sp)
/* 09E8 */ sw     $a1, 0x34($sp)
/* 09EC */ sw     $a2, 0x38($sp)
/* 09F0 */ sw     $a3, 0x3C($sp)
/* 09F4 */ lw     $t6, 0x30($sp)
/* 09F8 */ lw     $t7, GOT_D_8008C9F4($gp)
/* 09FC */ lw     $v0, 0x4C($t6)
/* 0A00 */ lw     $v1, 0xB8($t6)
/* 0A04 */ lw     $t7, 0x0($t7)
/* 0A08 */ lw     $a0, 0x14($v0)
/* 0A0C */ sw     $v1, 0x2C($sp)
/* 0A10 */ lw     $t8, 0x0($t7)
/* 0A14 */ lw     $t9, 0x68($t8)  # D_8008C9F4[25]
/* 0A18 */ jalr   $t9
/* 0A1C */ nop
/* 0A20 */ lw     $gp, 0x20($sp)
/* 0A24 */ beqz   $v0, .LB70
/* 0A28 */ lw     $v1, 0x2C($sp)
/* 0A2C */ lh     $v0, 0xC($v1)
/* 0A30 */ beqz   $v0, .LA40
/* 0A34 */ slti   $at, $v0, 0x33
/* 0A38 */ bnel   $at, $zero, .LB74
/* 0A3C */ lw     $ra, 0x24($sp)
.LA40:
/* 0A40 */ mtc1   $zero, $f4
/* 0A44 */ lwc1   $f6, 0x4($v1)
/* 0A48 */ lw     $t0, 0x30($sp)
/* 0A4C */ c.lt.s $f4, $f6
/* 0A50 */ nop
/* 0A54 */ bc1tl  .LB74
/* 0A58 */ lw     $ra, 0x24($sp)
/* 0A5C */ lw     $t1, 0xE0($t0)
/* 0A60 */ lb     $t2, 0x47($sp)
/* 0A64 */ addiu  $at, $zero, -0x1
/* 0A68 */ beqz   $t1, .LA80
/* 0A6C */ lb     $t3, 0x47($sp)
/* 0A70 */ beql   $t2, $at, .LA8C
/* 0A74 */ lwc1   $f0, 0x20($v1)
/* 0A78 */ b      .LB74
/* 0A7C */ lw     $ra, 0x24($sp)
.LA80:
/* 0A80 */ beql   $t3, $zero, .LB74
/* 0A84 */ lw     $ra, 0x24($sp)
/* 0A88 */ lwc1   $f0, 0x20($v1)
.LA8C:
/* 0A8C */ mtc1   $zero, $f8
/* 0A90 */ addiu  $a3, $zero, 0x1
/* 0A94 */ c.eq.s $f8, $f0
/* 0A98 */ nop
/* 0A9C */ bc1t   .LB40
/* 0AA0 */ nop
/* 0AA4 */ cfc1   $t4, $31
/* 0AA8 */ ctc1   $a3, $31
/* 0AAC */ addiu  $a0, $zero, 0xC8
/* 0AB0 */ or     $a1, $zero, $zero
/* 0AB4 */ cvt.w.s $f10, $f0
/* 0AB8 */ or     $a2, $zero, $zero
/* 0ABC */ lui    $at, 0x4F00
/* 0AC0 */ cfc1   $a3, $31
/* 0AC4 */ nop
/* 0AC8 */ andi   $a3, $a3, 0x78
/* 0ACC */ beql   $a3, $zero, .LB1C
/* 0AD0 */ mfc1   $a3, $f10
/* 0AD4 */ mtc1   $at, $f10
/* 0AD8 */ addiu  $a3, $zero, 0x1
/* 0ADC */ sub.s  $f10, $f0, $f10
/* 0AE0 */ ctc1   $a3, $31
/* 0AE4 */ nop
/* 0AE8 */ cvt.w.s $f10, $f10
/* 0AEC */ cfc1   $a3, $31
/* 0AF0 */ nop
/* 0AF4 */ andi   $a3, $a3, 0x78
/* 0AF8 */ bnez   $a3, .LB10
/* 0AFC */ nop
/* 0B00 */ mfc1   $a3, $f10
/* 0B04 */ lui    $at, 0x8000
/* 0B08 */ b      .LB28
/* 0B0C */ or     $a3, $a3, $at
.LB10:
/* 0B10 */ b      .LB28
/* 0B14 */ addiu  $a3, $zero, -0x1
/* 0B18 */ mfc1   $a3, $f10
.LB1C:
/* 0B1C */ nop
/* 0B20 */ bltz   $a3, .LB10
/* 0B24 */ nop
.LB28:
/* 0B28 */ lw     $t9, GOT_func_80036FBC($gp)
/* 0B2C */ ctc1   $t4, $31
/* 0B30 */ andi   $t5, $a3, 0xFF
/* 0B34 */ jalr   $t9
/* 0B38 */ or     $a3, $t5, $zero
/* 0B3C */ lw     $gp, 0x20($sp)
.LB40:
/* 0B40 */ lw     $t9, GOT_func_80035000($gp)
/* 0B44 */ lui    $at, 0x3F80
/* 0B48 */ mtc1   $at, $f16
/* 0B4C */ lw     $t6, 0x40($sp)
/* 0B50 */ lw     $a0, 0x30($sp)
/* 0B54 */ lw     $a1, 0x34($sp)
/* 0B58 */ lw     $a2, 0x38($sp)
/* 0B5C */ lw     $a3, 0x3C($sp)
/* 0B60 */ sw     $t6, 0x10($sp)
/* 0B64 */ jalr   $t9
/* 0B68 */ swc1   $f16, 0x14($sp)
/* 0B6C */ lw     $gp, 0x20($sp)
.LB70:
/* 0B70 */ lw     $ra, 0x24($sp)
.LB74:
/* 0B74 */ addiu  $sp, $sp, 0x30
/* 0B78 */ jr     $ra
/* 0B7C */ nop

# export 4
glabel MediumBasket_free
/* 0B80 */ lui    $gp, 0x0
/* 0B84 */ ori    $gp, $gp, 0x0
/* 0B88 */ nop
/* 0B8C */ addiu  $sp, $sp, -0x28
/* 0B90 */ sw     $ra, 0x1C($sp)
/* 0B94 */ sw     $gp, 0x18($sp)
/* 0B98 */ sw     $a1, 0x2C($sp)
/* 0B9C */ lw     $t7, GOT_D_8008C9B8($gp)
/* 0BA0 */ lw     $t6, 0xB8($a0)
/* 0BA4 */ lw     $t7, 0x0($t7)
/* 0BA8 */ sw     $t6, 0x24($sp)
/* 0BAC */ lw     $t8, 0x0($t7)
/* 0BB0 */ lw     $t9, 0x18($t8)  # D_8008C9B8[5]
/* 0BB4 */ jalr   $t9
/* 0BB8 */ nop
/* 0BBC */ lw     $gp, 0x18($sp)
/* 0BC0 */ lw     $t9, GOT_dllFree($gp)
/* 0BC4 */ lw     $a0, GOT_data($gp)
/* 0BC8 */ jalr   $t9
/* 0BCC */ lw     $a0, %lo(data_0)($a0)
/* 0BD0 */ lw     $gp, 0x18($sp)
/* 0BD4 */ lw     $t9, GOT_dllFree($gp)
/* 0BD8 */ lw     $a0, GOT_data($gp)
/* 0BDC */ jalr   $t9
/* 0BE0 */ lw     $a0, %lo(data_4)($a0)
/* 0BE4 */ lw     $t0, 0x24($sp)
/* 0BE8 */ lw     $gp, 0x18($sp)
/* 0BEC */ lw     $a0, 0x8($t0)
/* 0BF0 */ beql   $a0, $zero, .LC20
/* 0BF4 */ lw     $ra, 0x1C($sp)
/* 0BF8 */ lw     $t1, GOT_D_8008C9A4($gp)
/* 0BFC */ lw     $t1, 0x0($t1)
/* 0C00 */ lw     $t2, 0x0($t1)
/* 0C04 */ lw     $t9, 0x1C($t2)  # D_8008C9A4[6]
/* 0C08 */ jalr   $t9
/* 0C0C */ nop
/* 0C10 */ lw     $t3, 0x24($sp)
/* 0C14 */ lw     $gp, 0x18($sp)
/* 0C18 */ sw     $zero, 0x8($t3)
/* 0C1C */ lw     $ra, 0x1C($sp)
.LC20:
/* 0C20 */ addiu  $sp, $sp, 0x28
/* 0C24 */ jr     $ra
/* 0C28 */ nop

# export 5
glabel MediumBasket_getModelFlags
/* 0C2C */ sw     $a0, 0x0($sp)
/* 0C30 */ or     $v0, $zero, $zero
/* 0C34 */ jr     $ra
/* 0C38 */ nop

# export 6
glabel MediumBasket_getStateSize
/* 0C3C */ sw     $a0, 0x0($sp)
/* 0C40 */ sw     $a1, 0x4($sp)
/* 0C44 */ addiu  $v0, $zero, 0x28
/* 0C48 */ jr     $ra
/* 0C4C */ nop

glabel MediumBasket_func_C50
/* 0C50 */ lui    $gp, 0x0
/* 0C54 */ ori    $gp, $gp, 0x0
/* 0C58 */ nop
/* 0C5C */ addiu  $sp, $sp, -0xB0
/* 0C60 */ sw     $s2, 0x4C($sp)
/* 0C64 */ sw     $s1, 0x48($sp)
/* 0C68 */ or     $s1, $a0, $zero
/* 0C6C */ or     $s2, $a1, $zero
/* 0C70 */ sw     $ra, 0x6C($sp)
/* 0C74 */ sw     $fp, 0x68($sp)
/* 0C78 */ sw     $gp, 0x64($sp)
/* 0C7C */ sw     $s7, 0x60($sp)
/* 0C80 */ sw     $s6, 0x5C($sp)
/* 0C84 */ sw     $s5, 0x58($sp)
/* 0C88 */ sw     $s4, 0x54($sp)
/* 0C8C */ sw     $s3, 0x50($sp)
/* 0C90 */ sw     $s0, 0x44($sp)
/* 0C94 */ sdc1   $f28, 0x38($sp)
/* 0C98 */ sdc1   $f26, 0x30($sp)
/* 0C9C */ sdc1   $f24, 0x28($sp)
/* 0CA0 */ sdc1   $f22, 0x20($sp)
/* 0CA4 */ sdc1   $f20, 0x18($sp)
/* 0CA8 */ sw     $a2, 0xB8($sp)
/* 0CAC */ lw     $t6, 0xB8($sp)
/* 0CB0 */ addiu  $fp, $zero, -0x1
/* 0CB4 */ ori    $s6, $zero, 0xFFFF
/* 0CB8 */ lbu    $s7, 0x16($t6)
/* 0CBC */ lui    $s5, 0xFFFF
/* 0CC0 */ beql   $s7, $zero, .L1670
/* 0CC4 */ or     $v0, $zero, $zero
/* 0CC8 */ lw     $at, GOT_ro($gp)
/* 0CCC */ mtc1   $zero, $f26
/* 0CD0 */ mtc1   $zero, $f22
/* 0CD4 */ lwc1   $f28, %lo(ro_C)($at)
/* 0CD8 */ lw     $at, GOT_ro($gp)
/* 0CDC */ ori    $s5, $s5, 0x1
/* 0CE0 */ ori    $s4, $zero, 0x8001
/* 0CE4 */ lwc1   $f24, %lo(ro_10)($at)
/* 0CE8 */ lui    $at, 0x3F80
/* 0CEC */ mtc1   $at, $f20
/* 0CF0 */ addiu  $s3, $sp, 0x90
/* 0CF4 */ lw     $t7, 0xB8($sp)
.LCF8:
/* 0CF8 */ addiu  $s7, $s7, -0x1
/* 0CFC */ lbu    $v0, 0x15($t7)
/* 0D00 */ sltiu  $at, $v0, 0x9
/* 0D04 */ beqz   $at, .L1664
/* 0D08 */ nop
/* 0D0C */ lw     $at, GOT_ro($gp)
/* 0D10 */ sll    $t8, $v0, 2
/* 0D14 */ addu   $at, $at, $t8
/* 0D18 */ lw     $t8, %lo(jtbl_14)($at)
/* 0D1C */ addu   $t8, $t8, $gp
/* 0D20 */ jr     $t8
/* 0D24 */ nop
.LD28:
/* 0D28 */ lw     $t9, GOT_func_800233F4($gp)
/* 0D2C */ addiu  $a0, $zero, 0x24
/* 0D30 */ addiu  $a1, $zero, 0x3E2
/* 0D34 */ jalr   $t9
/* 0D38 */ nop
/* 0D3C */ lw     $gp, 0x64($sp)
/* 0D40 */ or     $s0, $v0, $zero
/* 0D44 */ addiu  $a0, $zero, -0x7F
/* 0D48 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D4C */ addiu  $a1, $zero, 0x7E
/* 0D50 */ jalr   $t9
/* 0D54 */ nop
/* 0D58 */ lw     $gp, 0x64($sp)
/* 0D5C */ sb     $v0, 0x18($s0)
/* 0D60 */ addiu  $a0, $zero, -0xA
/* 0D64 */ lw     $t9, GOT_func_800155C4($gp)
/* 0D68 */ addiu  $a1, $zero, 0xA
/* 0D6C */ jalr   $t9
/* 0D70 */ nop
/* 0D74 */ mtc1   $v0, $f4
/* 0D78 */ lwc1   $f8, 0xC($s1)
/* 0D7C */ lw     $gp, 0x64($sp)
/* 0D80 */ cvt.s.w $f6, $f4
/* 0D84 */ addiu  $a0, $zero, -0xA
/* 0D88 */ addiu  $a1, $zero, 0xA
/* 0D8C */ add.s  $f10, $f6, $f8
/* 0D90 */ swc1   $f10, 0x8($s0)
/* 0D94 */ lwc1   $f16, 0x10($s1)
/* 0D98 */ swc1   $f16, 0xC($s0)
/* 0D9C */ lw     $t9, GOT_func_800155C4($gp)
/* 0DA0 */ jalr   $t9
/* 0DA4 */ nop
/* 0DA8 */ mtc1   $v0, $f18
/* 0DAC */ lwc1   $f6, 0x14($s1)
/* 0DB0 */ lw     $gp, 0x64($sp)
/* 0DB4 */ cvt.s.w $f4, $f18
/* 0DB8 */ addiu  $t9, $zero, 0x31
/* 0DBC */ addiu  $t0, $zero, 0x7
/* 0DC0 */ sh     $t9, 0x1A($s0)
/* 0DC4 */ sb     $t0, 0x19($s0)
/* 0DC8 */ or     $a0, $s0, $zero
/* 0DCC */ add.s  $f8, $f4, $f6
/* 0DD0 */ addiu  $a1, $zero, 0x5
/* 0DD4 */ or     $a3, $fp, $zero
/* 0DD8 */ swc1   $f8, 0x10($s0)
/* 0DDC */ lw     $t9, GOT_func_800213EC($gp)
/* 0DE0 */ lw     $t1, 0x30($s1)
/* 0DE4 */ lb     $a2, 0xAC($s1)
/* 0DE8 */ jalr   $t9
/* 0DEC */ sw     $t1, 0x10($sp)
/* 0DF0 */ b      .L1664
/* 0DF4 */ lw     $gp, 0x64($sp)
.LDF8:
/* 0DF8 */ lw     $t9, GOT_func_800233F4($gp)
/* 0DFC */ addiu  $a0, $zero, 0x24
/* 0E00 */ addiu  $a1, $zero, 0x3D3
/* 0E04 */ jalr   $t9
/* 0E08 */ nop
/* 0E0C */ lwc1   $f10, 0xC($s1)
/* 0E10 */ lw     $gp, 0x64($sp)
/* 0E14 */ addiu  $t2, $zero, 0x190
/* 0E18 */ swc1   $f10, 0x8($v0)
/* 0E1C */ lwc1   $f16, 0x10($s1)
/* 0E20 */ or     $a0, $v0, $zero
/* 0E24 */ addiu  $a1, $zero, 0x5
/* 0E28 */ swc1   $f16, 0xC($v0)
/* 0E2C */ lwc1   $f18, 0x14($s1)
/* 0E30 */ sh     $t2, 0x1A($v0)
/* 0E34 */ or     $a3, $fp, $zero
/* 0E38 */ swc1   $f18, 0x10($v0)
/* 0E3C */ lw     $t9, GOT_func_800213EC($gp)
/* 0E40 */ lw     $t3, 0x30($s1)
/* 0E44 */ lb     $a2, 0xAC($s1)
/* 0E48 */ jalr   $t9
/* 0E4C */ sw     $t3, 0x10($sp)
/* 0E50 */ lwc1   $f4, 0xC($s1)
/* 0E54 */ lwc1   $f6, 0xC($s2)
/* 0E58 */ lw     $gp, 0x64($sp)
/* 0E5C */ or     $s0, $v0, $zero
/* 0E60 */ sub.s  $f8, $f4, $f6
/* 0E64 */ swc1   $f8, 0x24($v0)
/* 0E68 */ lwc1   $f16, 0x14($s2)
/* 0E6C */ lwc1   $f10, 0x14($s1)
/* 0E70 */ lwc1   $f0, 0x24($v0)
/* 0E74 */ sub.s  $f18, $f10, $f16
/* 0E78 */ mul.s  $f4, $f0, $f0
/* 0E7C */ swc1   $f18, 0x2C($v0)
/* 0E80 */ lwc1   $f2, 0x2C($v0)
/* 0E84 */ mul.s  $f6, $f2, $f2
/* 0E88 */ add.s  $f12, $f4, $f6
/* 0E8C */ c.eq.s $f12, $f26
/* 0E90 */ nop
/* 0E94 */ bc1t   .LEC4
/* 0E98 */ nop
/* 0E9C */ lw     $t9, GOT_sqrtf($gp)
/* 0EA0 */ jalr   $t9
/* 0EA4 */ nop
/* 0EA8 */ lwc1   $f8, 0x24($s0)
/* 0EAC */ lwc1   $f16, 0x2C($s0)
/* 0EB0 */ lw     $gp, 0x64($sp)
/* 0EB4 */ div.s  $f10, $f8, $f0
/* 0EB8 */ div.s  $f18, $f16, $f0
/* 0EBC */ swc1   $f10, 0x24($s0)
/* 0EC0 */ swc1   $f18, 0x2C($s0)
.LEC4:
/* 0EC4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0EC8 */ or     $a0, $zero, $zero
/* 0ECC */ addiu  $a1, $zero, 0x19
/* 0ED0 */ jalr   $t9
/* 0ED4 */ nop
/* 0ED8 */ mtc1   $v0, $f6
/* 0EDC */ lwc1   $f4, 0x24($s0)
/* 0EE0 */ lw     $gp, 0x64($sp)
/* 0EE4 */ cvt.s.w $f8, $f6
/* 0EE8 */ or     $a0, $zero, $zero
/* 0EEC */ addiu  $a1, $zero, 0x19
/* 0EF0 */ mul.s  $f10, $f24, $f8
/* 0EF4 */ sub.s  $f16, $f20, $f10
/* 0EF8 */ mul.s  $f18, $f4, $f16
/* 0EFC */ swc1   $f18, 0x24($s0)
/* 0F00 */ lw     $t9, GOT_func_800155C4($gp)
/* 0F04 */ jalr   $t9
/* 0F08 */ nop
/* 0F0C */ mtc1   $v0, $f8
/* 0F10 */ lwc1   $f6, 0x2C($s0)
/* 0F14 */ lw     $gp, 0x64($sp)
/* 0F18 */ cvt.s.w $f10, $f8
/* 0F1C */ swc1   $f28, 0x28($s0)
/* 0F20 */ addiu  $a0, $zero, -0x2710
/* 0F24 */ addiu  $a1, $zero, 0x2710
/* 0F28 */ mul.s  $f4, $f24, $f10
/* 0F2C */ sub.s  $f16, $f20, $f4
/* 0F30 */ mul.s  $f18, $f6, $f16
/* 0F34 */ swc1   $f18, 0x2C($s0)
/* 0F38 */ lw     $t9, GOT_func_800155C4($gp)
/* 0F3C */ swc1   $f22, 0x9C($sp)
/* 0F40 */ swc1   $f22, 0xA0($sp)
/* 0F44 */ swc1   $f22, 0xA4($sp)
/* 0F48 */ swc1   $f20, 0x98($sp)
/* 0F4C */ sh     $zero, 0x94($sp)
/* 0F50 */ jalr   $t9
/* 0F54 */ sh     $zero, 0x92($sp)
/* 0F58 */ lw     $gp, 0x64($sp)
/* 0F5C */ sh     $v0, 0x90($sp)
/* 0F60 */ or     $a0, $s3, $zero
/* 0F64 */ lw     $t9, GOT_func_80015DAC($gp)
/* 0F68 */ addiu  $a1, $s0, 0x24
/* 0F6C */ jalr   $t9
/* 0F70 */ nop
/* 0F74 */ lw     $gp, 0x64($sp)
/* 0F78 */ lwc1   $f14, 0x2C($s0)
/* 0F7C */ lwc1   $f12, 0x24($s0)
/* 0F80 */ lw     $t9, GOT_func_800160E0($gp)
/* 0F84 */ neg.s  $f14, $f14
/* 0F88 */ jalr   $t9
/* 0F8C */ nop
/* 0F90 */ lh     $t4, 0x0($s0)
/* 0F94 */ andi   $t7, $v0, 0xFFFF
/* 0F98 */ lw     $gp, 0x64($sp)
/* 0F9C */ subu   $v1, $t4, $t7
/* 0FA0 */ slt    $at, $v1, $s4
/* 0FA4 */ bnel   $at, $zero, .LFB4
/* 0FA8 */ slti   $at, $v1, -0x8000
/* 0FAC */ addu   $v1, $v1, $s5
/* 0FB0 */ slti   $at, $v1, -0x8000
.LFB4:
/* 0FB4 */ beqz   $at, .LFC0
/* 0FB8 */ nop
/* 0FBC */ addu   $v1, $v1, $s6
.LFC0:
/* 0FC0 */ b      .L1664
/* 0FC4 */ sh     $v1, 0x0($s0)
.LFC8:
/* 0FC8 */ lw     $t9, GOT_func_800233F4($gp)
/* 0FCC */ addiu  $a0, $zero, 0x24
/* 0FD0 */ addiu  $a1, $zero, 0x3D4
/* 0FD4 */ jalr   $t9
/* 0FD8 */ nop
/* 0FDC */ lw     $gp, 0x64($sp)
/* 0FE0 */ or     $s0, $v0, $zero
/* 0FE4 */ addiu  $a0, $zero, -0x7F
/* 0FE8 */ lw     $t9, GOT_func_800155C4($gp)
/* 0FEC */ addiu  $a1, $zero, 0x7E
/* 0FF0 */ jalr   $t9
/* 0FF4 */ nop
/* 0FF8 */ lw     $gp, 0x64($sp)
/* 0FFC */ sb     $v0, 0x18($s0)
/* 1000 */ lwc1   $f8, 0xC($s1)
/* 1004 */ addiu  $t8, $zero, 0x190
/* 1008 */ or     $a0, $s0, $zero
/* 100C */ swc1   $f8, 0x8($s0)
/* 1010 */ lwc1   $f10, 0x10($s1)
/* 1014 */ addiu  $a1, $zero, 0x5
/* 1018 */ or     $a3, $fp, $zero
/* 101C */ swc1   $f10, 0xC($s0)
/* 1020 */ lwc1   $f4, 0x14($s1)
/* 1024 */ sh     $t8, 0x1A($s0)
/* 1028 */ swc1   $f4, 0x10($s0)
/* 102C */ lw     $t9, 0x30($s1)
/* 1030 */ lb     $a2, 0xAC($s1)
/* 1034 */ sw     $t9, 0x10($sp)
/* 1038 */ lw     $t9, GOT_func_800213EC($gp)
/* 103C */ jalr   $t9
/* 1040 */ nop
/* 1044 */ lwc1   $f6, 0xC($s1)
/* 1048 */ lwc1   $f16, 0xC($s2)
/* 104C */ lw     $gp, 0x64($sp)
/* 1050 */ or     $s0, $v0, $zero
/* 1054 */ sub.s  $f18, $f6, $f16
/* 1058 */ swc1   $f18, 0x24($v0)
/* 105C */ lwc1   $f10, 0x14($s2)
/* 1060 */ lwc1   $f8, 0x14($s1)
/* 1064 */ lwc1   $f0, 0x24($v0)
/* 1068 */ sub.s  $f4, $f8, $f10
/* 106C */ mul.s  $f6, $f0, $f0
/* 1070 */ swc1   $f4, 0x2C($v0)
/* 1074 */ lwc1   $f2, 0x2C($v0)
/* 1078 */ mul.s  $f16, $f2, $f2
/* 107C */ add.s  $f12, $f6, $f16
/* 1080 */ c.eq.s $f12, $f26
/* 1084 */ nop
/* 1088 */ bc1t   .L10B8
/* 108C */ nop
/* 1090 */ lw     $t9, GOT_sqrtf($gp)
/* 1094 */ jalr   $t9
/* 1098 */ nop
/* 109C */ lwc1   $f18, 0x24($s0)
/* 10A0 */ lwc1   $f10, 0x2C($s0)
/* 10A4 */ lw     $gp, 0x64($sp)
/* 10A8 */ div.s  $f8, $f18, $f0
/* 10AC */ div.s  $f4, $f10, $f0
/* 10B0 */ swc1   $f8, 0x24($s0)
/* 10B4 */ swc1   $f4, 0x2C($s0)
.L10B8:
/* 10B8 */ lw     $t9, GOT_func_800155C4($gp)
/* 10BC */ or     $a0, $zero, $zero
/* 10C0 */ addiu  $a1, $zero, 0x19
/* 10C4 */ jalr   $t9
/* 10C8 */ nop
/* 10CC */ mtc1   $v0, $f16
/* 10D0 */ lwc1   $f6, 0x24($s0)
/* 10D4 */ lw     $gp, 0x64($sp)
/* 10D8 */ cvt.s.w $f18, $f16
/* 10DC */ or     $a0, $zero, $zero
/* 10E0 */ addiu  $a1, $zero, 0x19
/* 10E4 */ mul.s  $f8, $f24, $f18
/* 10E8 */ sub.s  $f10, $f20, $f8
/* 10EC */ mul.s  $f4, $f6, $f10
/* 10F0 */ swc1   $f4, 0x24($s0)
/* 10F4 */ lw     $t9, GOT_func_800155C4($gp)
/* 10F8 */ jalr   $t9
/* 10FC */ nop
/* 1100 */ mtc1   $v0, $f18
/* 1104 */ lwc1   $f16, 0x2C($s0)
/* 1108 */ lw     $gp, 0x64($sp)
/* 110C */ cvt.s.w $f8, $f18
/* 1110 */ swc1   $f28, 0x28($s0)
/* 1114 */ addiu  $a0, $zero, -0x2710
/* 1118 */ addiu  $a1, $zero, 0x2710
/* 111C */ mul.s  $f6, $f24, $f8
/* 1120 */ sub.s  $f10, $f20, $f6
/* 1124 */ mul.s  $f4, $f16, $f10
/* 1128 */ swc1   $f4, 0x2C($s0)
/* 112C */ lw     $t9, GOT_func_800155C4($gp)
/* 1130 */ swc1   $f22, 0x9C($sp)
/* 1134 */ swc1   $f22, 0xA0($sp)
/* 1138 */ swc1   $f22, 0xA4($sp)
/* 113C */ swc1   $f20, 0x98($sp)
/* 1140 */ sh     $zero, 0x94($sp)
/* 1144 */ jalr   $t9
/* 1148 */ sh     $zero, 0x92($sp)
/* 114C */ lw     $gp, 0x64($sp)
/* 1150 */ sh     $v0, 0x90($sp)
/* 1154 */ or     $a0, $s3, $zero
/* 1158 */ lw     $t9, GOT_func_80015DAC($gp)
/* 115C */ addiu  $a1, $s0, 0x24
/* 1160 */ jalr   $t9
/* 1164 */ nop
/* 1168 */ lw     $gp, 0x64($sp)
/* 116C */ lwc1   $f14, 0x2C($s0)
/* 1170 */ lwc1   $f12, 0x24($s0)
/* 1174 */ lw     $t9, GOT_func_800160E0($gp)
/* 1178 */ neg.s  $f14, $f14
/* 117C */ jalr   $t9
/* 1180 */ nop
/* 1184 */ lh     $t0, 0x0($s0)
/* 1188 */ andi   $t3, $v0, 0xFFFF
/* 118C */ lw     $gp, 0x64($sp)
/* 1190 */ subu   $v1, $t0, $t3
/* 1194 */ slt    $at, $v1, $s4
/* 1198 */ bnel   $at, $zero, .L11A8
/* 119C */ slti   $at, $v1, -0x8000
/* 11A0 */ addu   $v1, $v1, $s5
/* 11A4 */ slti   $at, $v1, -0x8000
.L11A8:
/* 11A8 */ beqz   $at, .L11B4
/* 11AC */ nop
/* 11B0 */ addu   $v1, $v1, $s6
.L11B4:
/* 11B4 */ b      .L1664
/* 11B8 */ sh     $v1, 0x0($s0)
.L11BC:
/* 11BC */ lw     $t9, GOT_func_800233F4($gp)
/* 11C0 */ addiu  $a0, $zero, 0x24
/* 11C4 */ addiu  $a1, $zero, 0x3D5
/* 11C8 */ jalr   $t9
/* 11CC */ nop
/* 11D0 */ lw     $gp, 0x64($sp)
/* 11D4 */ or     $s0, $v0, $zero
/* 11D8 */ addiu  $a0, $zero, -0x7F
/* 11DC */ lw     $t9, GOT_func_800155C4($gp)
/* 11E0 */ addiu  $a1, $zero, 0x7E
/* 11E4 */ jalr   $t9
/* 11E8 */ nop
/* 11EC */ lw     $gp, 0x64($sp)
/* 11F0 */ sb     $v0, 0x18($s0)
/* 11F4 */ lwc1   $f18, 0xC($s1)
/* 11F8 */ addiu  $t5, $zero, 0x7D0
/* 11FC */ or     $a0, $s0, $zero
/* 1200 */ swc1   $f18, 0x8($s0)
/* 1204 */ lwc1   $f8, 0x10($s1)
/* 1208 */ addiu  $a1, $zero, 0x5
/* 120C */ or     $a3, $fp, $zero
/* 1210 */ swc1   $f8, 0xC($s0)
/* 1214 */ lwc1   $f6, 0x14($s1)
/* 1218 */ sh     $t5, 0x1A($s0)
/* 121C */ swc1   $f6, 0x10($s0)
/* 1220 */ lw     $t9, GOT_func_800213EC($gp)
/* 1224 */ lw     $t6, 0x30($s1)
/* 1228 */ lb     $a2, 0xAC($s1)
/* 122C */ jalr   $t9
/* 1230 */ sw     $t6, 0x10($sp)
/* 1234 */ lwc1   $f16, 0xC($s1)
/* 1238 */ lwc1   $f10, 0xC($s2)
/* 123C */ lw     $gp, 0x64($sp)
/* 1240 */ or     $s0, $v0, $zero
/* 1244 */ sub.s  $f4, $f16, $f10
/* 1248 */ swc1   $f4, 0x24($v0)
/* 124C */ lwc1   $f8, 0x14($s2)
/* 1250 */ lwc1   $f18, 0x14($s1)
/* 1254 */ lwc1   $f0, 0x24($v0)
/* 1258 */ sub.s  $f6, $f18, $f8
/* 125C */ mul.s  $f16, $f0, $f0
/* 1260 */ swc1   $f6, 0x2C($v0)
/* 1264 */ lwc1   $f2, 0x2C($v0)
/* 1268 */ mul.s  $f10, $f2, $f2
/* 126C */ add.s  $f12, $f16, $f10
/* 1270 */ c.eq.s $f12, $f26
/* 1274 */ nop
/* 1278 */ bc1t   .L12A8
/* 127C */ nop
/* 1280 */ lw     $t9, GOT_sqrtf($gp)
/* 1284 */ jalr   $t9
/* 1288 */ nop
/* 128C */ lwc1   $f4, 0x24($s0)
/* 1290 */ lwc1   $f8, 0x2C($s0)
/* 1294 */ lw     $gp, 0x64($sp)
/* 1298 */ div.s  $f18, $f4, $f0
/* 129C */ div.s  $f6, $f8, $f0
/* 12A0 */ swc1   $f18, 0x24($s0)
/* 12A4 */ swc1   $f6, 0x2C($s0)
.L12A8:
/* 12A8 */ lw     $t9, GOT_func_800155C4($gp)
/* 12AC */ or     $a0, $zero, $zero
/* 12B0 */ addiu  $a1, $zero, 0x19
/* 12B4 */ jalr   $t9
/* 12B8 */ nop
/* 12BC */ mtc1   $v0, $f10
/* 12C0 */ lwc1   $f16, 0x24($s0)
/* 12C4 */ lw     $gp, 0x64($sp)
/* 12C8 */ cvt.s.w $f4, $f10
/* 12CC */ or     $a0, $zero, $zero
/* 12D0 */ addiu  $a1, $zero, 0x19
/* 12D4 */ mul.s  $f18, $f24, $f4
/* 12D8 */ sub.s  $f8, $f20, $f18
/* 12DC */ mul.s  $f6, $f16, $f8
/* 12E0 */ swc1   $f6, 0x24($s0)
/* 12E4 */ lw     $t9, GOT_func_800155C4($gp)
/* 12E8 */ jalr   $t9
/* 12EC */ nop
/* 12F0 */ mtc1   $v0, $f4
/* 12F4 */ lwc1   $f10, 0x2C($s0)
/* 12F8 */ lw     $gp, 0x64($sp)
/* 12FC */ cvt.s.w $f18, $f4
/* 1300 */ swc1   $f28, 0x28($s0)
/* 1304 */ addiu  $a0, $zero, -0x2710
/* 1308 */ addiu  $a1, $zero, 0x2710
/* 130C */ mul.s  $f16, $f24, $f18
/* 1310 */ sub.s  $f8, $f20, $f16
/* 1314 */ mul.s  $f6, $f10, $f8
/* 1318 */ swc1   $f6, 0x2C($s0)
/* 131C */ lw     $t9, GOT_func_800155C4($gp)
/* 1320 */ swc1   $f22, 0x9C($sp)
/* 1324 */ swc1   $f22, 0xA0($sp)
/* 1328 */ swc1   $f22, 0xA4($sp)
/* 132C */ swc1   $f20, 0x98($sp)
/* 1330 */ sh     $zero, 0x94($sp)
/* 1334 */ jalr   $t9
/* 1338 */ sh     $zero, 0x92($sp)
/* 133C */ lw     $gp, 0x64($sp)
/* 1340 */ sh     $v0, 0x90($sp)
/* 1344 */ or     $a0, $s3, $zero
/* 1348 */ lw     $t9, GOT_func_80015DAC($gp)
/* 134C */ addiu  $a1, $s0, 0x24
/* 1350 */ jalr   $t9
/* 1354 */ nop
/* 1358 */ lw     $gp, 0x64($sp)
/* 135C */ lwc1   $f14, 0x2C($s0)
/* 1360 */ lwc1   $f12, 0x24($s0)
/* 1364 */ lw     $t9, GOT_func_800160E0($gp)
/* 1368 */ neg.s  $f14, $f14
/* 136C */ jalr   $t9
/* 1370 */ nop
/* 1374 */ lh     $t4, 0x0($s0)
/* 1378 */ andi   $t9, $v0, 0xFFFF
/* 137C */ lw     $gp, 0x64($sp)
/* 1380 */ subu   $v1, $t4, $t9
/* 1384 */ slt    $at, $v1, $s4
/* 1388 */ bnel   $at, $zero, .L1398
/* 138C */ slti   $at, $v1, -0x8000
/* 1390 */ addu   $v1, $v1, $s5
/* 1394 */ slti   $at, $v1, -0x8000
.L1398:
/* 1398 */ beqz   $at, .L13A4
/* 139C */ nop
/* 13A0 */ addu   $v1, $v1, $s6
.L13A4:
/* 13A4 */ b      .L1664
/* 13A8 */ sh     $v1, 0x0($s0)
.L13AC:
/* 13AC */ lw     $t9, GOT_func_800233F4($gp)
/* 13B0 */ addiu  $a0, $zero, 0x24
/* 13B4 */ addiu  $a1, $zero, 0x3D6
/* 13B8 */ jalr   $t9
/* 13BC */ nop
/* 13C0 */ lw     $gp, 0x64($sp)
/* 13C4 */ or     $s0, $v0, $zero
/* 13C8 */ addiu  $a0, $zero, -0x7F
/* 13CC */ lw     $t9, GOT_func_800155C4($gp)
/* 13D0 */ addiu  $a1, $zero, 0x7E
/* 13D4 */ jalr   $t9
/* 13D8 */ nop
/* 13DC */ lw     $gp, 0x64($sp)
/* 13E0 */ sb     $v0, 0x18($s0)
/* 13E4 */ lwc1   $f4, 0xC($s1)
/* 13E8 */ addiu  $t1, $zero, 0x7D0
/* 13EC */ or     $a0, $s0, $zero
/* 13F0 */ swc1   $f4, 0x8($s0)
/* 13F4 */ lwc1   $f18, 0x10($s1)
/* 13F8 */ addiu  $a1, $zero, 0x5
/* 13FC */ or     $a3, $fp, $zero
/* 1400 */ swc1   $f18, 0xC($s0)
/* 1404 */ lwc1   $f16, 0x14($s1)
/* 1408 */ sh     $t1, 0x1A($s0)
/* 140C */ swc1   $f16, 0x10($s0)
/* 1410 */ lw     $t9, GOT_func_800213EC($gp)
/* 1414 */ lw     $t2, 0x30($s1)
/* 1418 */ lb     $a2, 0xAC($s1)
/* 141C */ jalr   $t9
/* 1420 */ sw     $t2, 0x10($sp)
/* 1424 */ lwc1   $f10, 0xC($s2)
/* 1428 */ lwc1   $f8, 0xC($s1)
/* 142C */ lw     $gp, 0x64($sp)
/* 1430 */ or     $s0, $v0, $zero
/* 1434 */ sub.s  $f6, $f10, $f8
/* 1438 */ swc1   $f6, 0x24($v0)
/* 143C */ lwc1   $f18, 0x14($s1)
/* 1440 */ lwc1   $f4, 0x14($s2)
/* 1444 */ lwc1   $f0, 0x24($v0)
/* 1448 */ sub.s  $f16, $f4, $f18
/* 144C */ mul.s  $f10, $f0, $f0
/* 1450 */ swc1   $f16, 0x2C($v0)
/* 1454 */ lwc1   $f2, 0x2C($v0)
/* 1458 */ mul.s  $f8, $f2, $f2
/* 145C */ add.s  $f12, $f10, $f8
/* 1460 */ c.eq.s $f12, $f26
/* 1464 */ nop
/* 1468 */ bc1t   .L1498
/* 146C */ nop
/* 1470 */ lw     $t9, GOT_sqrtf($gp)
/* 1474 */ jalr   $t9
/* 1478 */ nop
/* 147C */ lwc1   $f6, 0x24($s0)
/* 1480 */ lwc1   $f18, 0x2C($s0)
/* 1484 */ lw     $gp, 0x64($sp)
/* 1488 */ div.s  $f4, $f6, $f0
/* 148C */ div.s  $f16, $f18, $f0
/* 1490 */ swc1   $f4, 0x24($s0)
/* 1494 */ swc1   $f16, 0x2C($s0)
.L1498:
/* 1498 */ lw     $t9, GOT_func_800155C4($gp)
/* 149C */ or     $a0, $zero, $zero
/* 14A0 */ addiu  $a1, $zero, 0x19
/* 14A4 */ jalr   $t9
/* 14A8 */ nop
/* 14AC */ mtc1   $v0, $f8
/* 14B0 */ lwc1   $f10, 0x24($s0)
/* 14B4 */ lw     $gp, 0x64($sp)
/* 14B8 */ cvt.s.w $f6, $f8
/* 14BC */ or     $a0, $zero, $zero
/* 14C0 */ addiu  $a1, $zero, 0x19
/* 14C4 */ mul.s  $f4, $f24, $f6
/* 14C8 */ sub.s  $f18, $f20, $f4
/* 14CC */ mul.s  $f16, $f10, $f18
/* 14D0 */ swc1   $f16, 0x24($s0)
/* 14D4 */ lw     $t9, GOT_func_800155C4($gp)
/* 14D8 */ jalr   $t9
/* 14DC */ nop
/* 14E0 */ mtc1   $v0, $f6
/* 14E4 */ lwc1   $f8, 0x2C($s0)
/* 14E8 */ lw     $gp, 0x64($sp)
/* 14EC */ cvt.s.w $f4, $f6
/* 14F0 */ swc1   $f28, 0x28($s0)
/* 14F4 */ addiu  $a0, $zero, -0x2710
/* 14F8 */ addiu  $a1, $zero, 0x2710
/* 14FC */ mul.s  $f10, $f24, $f4
/* 1500 */ sub.s  $f18, $f20, $f10
/* 1504 */ mul.s  $f16, $f8, $f18
/* 1508 */ swc1   $f16, 0x2C($s0)
/* 150C */ lw     $t9, GOT_func_800155C4($gp)
/* 1510 */ swc1   $f22, 0x9C($sp)
/* 1514 */ swc1   $f22, 0xA0($sp)
/* 1518 */ swc1   $f22, 0xA4($sp)
/* 151C */ swc1   $f20, 0x98($sp)
/* 1520 */ sh     $zero, 0x94($sp)
/* 1524 */ jalr   $t9
/* 1528 */ sh     $zero, 0x92($sp)
/* 152C */ lw     $gp, 0x64($sp)
/* 1530 */ sh     $v0, 0x90($sp)
/* 1534 */ or     $a0, $s3, $zero
/* 1538 */ lw     $t9, GOT_func_80015DAC($gp)
/* 153C */ addiu  $a1, $s0, 0x24
/* 1540 */ jalr   $t9
/* 1544 */ nop
/* 1548 */ lw     $gp, 0x64($sp)
/* 154C */ lwc1   $f14, 0x2C($s0)
/* 1550 */ lwc1   $f12, 0x24($s0)
/* 1554 */ lw     $t9, GOT_func_800160E0($gp)
/* 1558 */ neg.s  $f14, $f14
/* 155C */ jalr   $t9
/* 1560 */ nop
/* 1564 */ lh     $t0, 0x0($s0)
/* 1568 */ andi   $t6, $v0, 0xFFFF
/* 156C */ lw     $gp, 0x64($sp)
/* 1570 */ subu   $v1, $t0, $t6
/* 1574 */ slt    $at, $v1, $s4
/* 1578 */ bnel   $at, $zero, .L1588
/* 157C */ slti   $at, $v1, -0x8000
/* 1580 */ addu   $v1, $v1, $s5
/* 1584 */ slti   $at, $v1, -0x8000
.L1588:
/* 1588 */ beqz   $at, .L1594
/* 158C */ nop
/* 1590 */ addu   $v1, $v1, $s6
.L1594:
/* 1594 */ b      .L1664
/* 1598 */ sh     $v1, 0x0($s0)
.L159C:
/* 159C */ addiu  $at, $zero, 0x5
/* 15A0 */ bne    $v0, $at, .L15C8
/* 15A4 */ nop
/* 15A8 */ lw     $t9, GOT_func_800233F4($gp)
/* 15AC */ addiu  $a0, $zero, 0x30
/* 15B0 */ addiu  $a1, $zero, 0xB
/* 15B4 */ jalr   $t9
/* 15B8 */ nop
/* 15BC */ lw     $gp, 0x64($sp)
/* 15C0 */ b      .L15E4
/* 15C4 */ or     $a0, $v0, $zero
.L15C8:
/* 15C8 */ lw     $t9, GOT_func_800233F4($gp)
/* 15CC */ addiu  $a0, $zero, 0x30
/* 15D0 */ addiu  $a1, $zero, 0x3CD
/* 15D4 */ jalr   $t9
/* 15D8 */ nop
/* 15DC */ lw     $gp, 0x64($sp)
/* 15E0 */ or     $a0, $v0, $zero
.L15E4:
/* 15E4 */ addiu  $t7, $zero, 0x14
/* 15E8 */ sb     $t7, 0x1A($a0)
/* 15EC */ sh     $fp, 0x2C($a0)
/* 15F0 */ sh     $fp, 0x1C($a0)
/* 15F4 */ lwc1   $f6, 0xC($s1)
/* 15F8 */ lui    $at, 0x40A0
/* 15FC */ mtc1   $at, $f10
/* 1600 */ swc1   $f6, 0x8($a0)
/* 1604 */ lwc1   $f4, 0x10($s1)
/* 1608 */ addiu  $a1, $zero, 0x5
/* 160C */ or     $a3, $fp, $zero
/* 1610 */ add.s  $f8, $f4, $f10
/* 1614 */ swc1   $f8, 0xC($a0)
/* 1618 */ lwc1   $f18, 0x14($s1)
/* 161C */ sh     $fp, 0x24($a0)
/* 1620 */ swc1   $f18, 0x10($a0)
/* 1624 */ lw     $t9, GOT_func_800213EC($gp)
/* 1628 */ lw     $t8, 0x30($s1)
/* 162C */ lb     $a2, 0xAC($s1)
/* 1630 */ jalr   $t9
/* 1634 */ sw     $t8, 0x10($sp)
/* 1638 */ lw     $gp, 0x64($sp)
/* 163C */ addiu  $t4, $zero, 0x5460
/* 1640 */ b      .L1664
/* 1644 */ sw     $t4, 0xE0($v0)
.L1648:
/* 1648 */ lw     $t9, 0xB8($sp)
/* 164C */ addiu  $a1, $zero, 0x1
/* 1650 */ lh     $a0, 0x12($t9)
/* 1654 */ lw     $t9, GOT_func_80014670($gp)
/* 1658 */ jalr   $t9
/* 165C */ nop
/* 1660 */ lw     $gp, 0x64($sp)
.L1664:
/* 1664 */ bnel   $s7, $zero, .LCF8
/* 1668 */ lw     $t7, 0xB8($sp)
/* 166C */ or     $v0, $zero, $zero
.L1670:
/* 1670 */ lw     $ra, 0x6C($sp)
/* 1674 */ ldc1   $f20, 0x18($sp)
/* 1678 */ ldc1   $f22, 0x20($sp)
/* 167C */ ldc1   $f24, 0x28($sp)
/* 1680 */ ldc1   $f26, 0x30($sp)
/* 1684 */ ldc1   $f28, 0x38($sp)
/* 1688 */ lw     $s0, 0x44($sp)
/* 168C */ lw     $s1, 0x48($sp)
/* 1690 */ lw     $s2, 0x4C($sp)
/* 1694 */ lw     $s3, 0x50($sp)
/* 1698 */ lw     $s4, 0x54($sp)
/* 169C */ lw     $s5, 0x58($sp)
/* 16A0 */ lw     $s6, 0x5C($sp)
/* 16A4 */ lw     $s7, 0x60($sp)
/* 16A8 */ lw     $fp, 0x68($sp)
/* 16AC */ jr     $ra
/* 16B0 */ addiu  $sp, $sp, 0xB0
/* 16B4 */ nop
/* 16B8 */ nop
/* 16BC */ nop

dll_rodata
ro_0:
    .word 0x45FD2000  # 8100f
ro_4:
    .word 0x45FD2000  # 8100f
ro_8:
    .word 0x45FD2000  # 8100f
ro_C:
    .word 0x400CCCCD  # 2.2f
ro_10:
    .word 0x3C23D70A  # 0.01f
jtbl_14:
    .gpword .LD28
    .gpword .LDF8
    .gpword .LFC8
    .gpword .L11BC
    .gpword .L13AC
    .gpword .L159C
    .gpword .L159C
    .gpword .L1648
    .gpword .L1648
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_20:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040008
data_2C:
    .word 0x00000005
    .word 0x00060007
data_34:
    .word 0x00000000
    .word 0x3F800000  # 1f
    .word 0x00000000
data_40:
    .word 0x00000008
    .word 0x000000FF
    .word 0x000000FF
    .word 0x00000078
