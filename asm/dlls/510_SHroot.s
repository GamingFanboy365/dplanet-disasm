# DLL 510 (id 0x812D): SHroot (objects: SHroot)
# text 0x680, rodata 0x30, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   SHroot_ctor
dll_dtor   SHroot_dtor
dll_export SHroot_setup  # 0
dll_export SHroot_control  # 1
dll_export SHroot_update  # 2
dll_export SHroot_print  # 3
dll_export SHroot_free  # 4
dll_export SHroot_getModelFlags  # 5
dll_export SHroot_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import func_80025F40, 0x14
got_import func_800155C4, 0x18
got_import D_8008C9A4, 0x1C
got_import func_80057F1C, 0x20
got_import D_8008C950, 0x24
got_import D_8008C958, 0x28
got_import D_8008C9DC, 0x2C
got_import func_80014670, 0x30
got_import func_80035000, 0x34
dll_gp_relocs
    .word SHroot_setup
    .word SHroot_control
    .word SHroot_print
dll_data_relocs
dll_got_end

dll_text

glabel SHroot_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SHroot_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SHroot_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ lh     $t6, 0x1A($a1)
/* 0040 */ lui    $at, 0x437F
/* 0044 */ mtc1   $at, $f8
/* 0048 */ mtc1   $t6, $f4
/* 004C */ lw     $v1, 0xB8($a2)
/* 0050 */ lui    $at, 0x3F00
/* 0054 */ cvt.s.w $f6, $f4
/* 0058 */ mtc1   $at, $f18
/* 005C */ div.s  $f10, $f6, $f8
/* 0060 */ swc1   $f10, 0x0($v1)
/* 0064 */ lwc1   $f16, 0x0($v1)
/* 0068 */ lw     $t7, 0x50($a2)
/* 006C */ mtc1   $zero, $f10
/* 0070 */ mul.s  $f4, $f16, $f18
/* 0074 */ lwc1   $f6, 0x4($t7)
/* 0078 */ sub.s  $f8, $f6, $f4
/* 007C */ swc1   $f8, 0x8($a2)
/* 0080 */ lb     $t8, 0x18($a1)
/* 0084 */ swc1   $f10, 0x28($a2)
/* 0088 */ sll    $t9, $t8, 8
/* 008C */ sh     $t9, 0x0($a2)
/* 0090 */ lw     $t9, GOT_func_800147EC($gp)
/* 0094 */ lh     $a0, 0x1E($a1)
/* 0098 */ sw     $v1, 0x24($sp)
/* 009C */ jalr   $t9
/* 00A0 */ nop
/* 00A4 */ lw     $gp, 0x18($sp)
/* 00A8 */ beqz   $v0, .LB8
/* 00AC */ lw     $v1, 0x24($sp)
/* 00B0 */ addiu  $t0, $zero, 0x4
/* 00B4 */ sb     $t0, 0x12($v1)
.LB8:
/* 00B8 */ lw     $ra, 0x1C($sp)
/* 00BC */ addiu  $sp, $sp, 0x28
/* 00C0 */ jr     $ra
/* 00C4 */ nop

# export 1
glabel SHroot_control
/* 00C8 */ lui    $gp, 0x0
/* 00CC */ ori    $gp, $gp, 0x0
/* 00D0 */ nop
/* 00D4 */ addiu  $sp, $sp, -0x60
/* 00D8 */ sw     $s0, 0x24($sp)
/* 00DC */ or     $s0, $a0, $zero
/* 00E0 */ sw     $ra, 0x2C($sp)
/* 00E4 */ sw     $gp, 0x28($sp)
/* 00E8 */ lw     $t6, 0x4C($s0)
/* 00EC */ lw     $t0, 0xB8($s0)
/* 00F0 */ sw     $t6, 0x54($sp)
/* 00F4 */ lbu    $t7, 0x12($t0)
/* 00F8 */ sltiu  $at, $t7, 0x5
/* 00FC */ beql   $at, $zero, .L5D0
/* 0100 */ lw     $ra, 0x2C($sp)
/* 0104 */ lw     $at, GOT_ro($gp)
/* 0108 */ sll    $t7, $t7, 2
/* 010C */ addu   $at, $at, $t7
/* 0110 */ lw     $t7, %lo(jtbl_0)($at)
/* 0114 */ addu   $t7, $t7, $gp
/* 0118 */ jr     $t7
/* 011C */ nop
.L120:
/* 0120 */ lw     $t9, GOT_func_80025F40($gp)
/* 0124 */ or     $a0, $s0, $zero
/* 0128 */ or     $a1, $zero, $zero
/* 012C */ or     $a2, $zero, $zero
/* 0130 */ or     $a3, $zero, $zero
/* 0134 */ jalr   $t9
/* 0138 */ sw     $t0, 0x58($sp)
/* 013C */ addiu  $at, $zero, 0xF
/* 0140 */ lw     $gp, 0x28($sp)
/* 0144 */ bne    $v0, $at, .L5CC
/* 0148 */ lw     $t0, 0x58($sp)
/* 014C */ lw     $t9, GOT_func_800155C4($gp)
/* 0150 */ addiu  $a0, $zero, 0x320
/* 0154 */ addiu  $a1, $zero, 0x4B0
/* 0158 */ jalr   $t9
/* 015C */ sw     $t0, 0x58($sp)
/* 0160 */ lw     $gp, 0x28($sp)
/* 0164 */ lw     $t0, 0x58($sp)
/* 0168 */ addiu  $t8, $zero, 0x3
/* 016C */ lw     $t9, GOT_D_8008C9A4($gp)
/* 0170 */ sh     $v0, 0x10($t0)
/* 0174 */ sb     $t8, 0x12($t0)
/* 0178 */ lw     $t9, 0x0($t9)
/* 017C */ sw     $zero, 0x18($sp)
/* 0180 */ sw     $zero, 0x14($sp)
/* 0184 */ sw     $zero, 0x10($sp)
/* 0188 */ lw     $t1, 0x0($t9)
/* 018C */ or     $a0, $s0, $zero
/* 0190 */ addiu  $a1, $zero, 0x3D6
/* 0194 */ lw     $t9, 0xC($t1)  # D_8008C9A4[2]
/* 0198 */ addiu  $a2, $zero, 0x7F
/* 019C */ or     $a3, $zero, $zero
/* 01A0 */ jalr   $t9
/* 01A4 */ nop
/* 01A8 */ b      .L5CC
/* 01AC */ lw     $gp, 0x28($sp)
.L1B0:
/* 01B0 */ lh     $t2, 0x10($t0)
/* 01B4 */ lw     $at, GOT_ro($gp)
/* 01B8 */ addiu  $t7, $zero, 0x1
/* 01BC */ sh     $t2, 0x2($s0)
/* 01C0 */ lh     $t3, 0x10($t0)
/* 01C4 */ lwc1   $f8, %lo(ro_14)($at)
/* 01C8 */ addiu  $t8, $zero, 0x1E
/* 01CC */ mtc1   $t3, $f4
/* 01D0 */ nop
/* 01D4 */ cvt.s.w $f6, $f4
/* 01D8 */ mul.s  $f10, $f6, $f8
/* 01DC */ trunc.w.s $f16, $f10
/* 01E0 */ mfc1   $t5, $f16
/* 01E4 */ nop
/* 01E8 */ sh     $t5, 0x10($t0)
/* 01EC */ lh     $t6, 0x2($s0)
/* 01F0 */ slti   $at, $t6, 0xA
/* 01F4 */ beql   $at, $zero, .L5D0
/* 01F8 */ lw     $ra, 0x2C($sp)
/* 01FC */ sh     $zero, 0x2($s0)
/* 0200 */ sb     $t7, 0x12($t0)
/* 0204 */ b      .L5CC
/* 0208 */ sh     $t8, 0x14($t0)
.L20C:
/* 020C */ lbu    $t1, 0x13($t0)
/* 0210 */ or     $a0, $s0, $zero
/* 0214 */ addiu  $t2, $sp, 0x48
/* 0218 */ andi   $t9, $t1, 0x2
/* 021C */ bnel   $t9, $zero, .L2F0
/* 0220 */ lh     $v0, 0x14($t0)
/* 0224 */ lw     $t9, GOT_func_80057F1C($gp)
/* 0228 */ lw     $a1, 0xC($s0)
/* 022C */ lw     $a2, 0x10($s0)
/* 0230 */ lw     $a3, 0x14($s0)
/* 0234 */ sw     $t0, 0x58($sp)
/* 0238 */ sw     $zero, 0x18($sp)
/* 023C */ sw     $zero, 0x14($sp)
/* 0240 */ jalr   $t9
/* 0244 */ sw     $t2, 0x10($sp)
/* 0248 */ lw     $gp, 0x28($sp)
/* 024C */ lw     $t0, 0x58($sp)
/* 0250 */ or     $a1, $v0, $zero
/* 0254 */ lw     $at, GOT_ro($gp)
/* 0258 */ sll    $a2, $a1, 2
/* 025C */ addiu  $a3, $zero, 0xE
/* 0260 */ lwc1   $f18, %lo(ro_18)($at)
/* 0264 */ blez   $v0, .L2E0
/* 0268 */ swc1   $f18, 0x4($t0)
/* 026C */ or     $v0, $zero, $zero
/* 0270 */ lw     $t3, 0x48($sp)
.L274:
/* 0274 */ lwc1   $f4, 0x10($s0)
/* 0278 */ addu   $t4, $t3, $v0
/* 027C */ lw     $a0, 0x0($t4)
/* 0280 */ addiu  $v0, $v0, 0x4
/* 0284 */ slt    $at, $v0, $a2
/* 0288 */ lwc1   $f0, 0x0($a0)
/* 028C */ c.lt.s $f0, $f4
/* 0290 */ nop
/* 0294 */ bc1f   .L2D8
/* 0298 */ nop
/* 029C */ lbu    $v1, 0x13($t0)
/* 02A0 */ andi   $t5, $v1, 0x4
/* 02A4 */ bnez   $t5, .L2C8
/* 02A8 */ andi   $t8, $v1, 0x2
/* 02AC */ lb     $t6, 0x14($a0)
/* 02B0 */ ori    $t7, $v1, 0x4
/* 02B4 */ bne    $a3, $t6, .L2C8
/* 02B8 */ nop
/* 02BC */ swc1   $f0, 0x8($t0)
/* 02C0 */ b      .L2D8
/* 02C4 */ sb     $t7, 0x13($t0)
.L2C8:
/* 02C8 */ bnez   $t8, .L2D8
/* 02CC */ ori    $t1, $v1, 0x2
/* 02D0 */ swc1   $f0, 0x4($t0)
/* 02D4 */ sb     $t1, 0x13($t0)
.L2D8:
/* 02D8 */ bnel   $at, $zero, .L274
/* 02DC */ lw     $t3, 0x48($sp)
.L2E0:
/* 02E0 */ lbu    $t9, 0x13($t0)
/* 02E4 */ andi   $t2, $t9, 0xFFFE
/* 02E8 */ sb     $t2, 0x13($t0)
/* 02EC */ lh     $v0, 0x14($t0)
.L2F0:
/* 02F0 */ blezl  $v0, .L358
/* 02F4 */ lui    $at, 0xC120
/* 02F8 */ lw     $t3, GOT_D_8008C950($gp)
/* 02FC */ lbu    $t3, 0x0($t3)
/* 0300 */ subu   $t4, $v0, $t3
/* 0304 */ sh     $t4, 0x14($t0)
/* 0308 */ lh     $t5, 0x14($t0)
/* 030C */ bgtzl  $t5, .L358
/* 0310 */ lui    $at, 0xC120
/* 0314 */ lw     $t6, GOT_D_8008C9A4($gp)
/* 0318 */ sw     $zero, 0x10($sp)
/* 031C */ sw     $zero, 0x14($sp)
/* 0320 */ lw     $t6, 0x0($t6)
/* 0324 */ sw     $zero, 0x18($sp)
/* 0328 */ sw     $t0, 0x58($sp)
/* 032C */ lw     $t7, 0x0($t6)
/* 0330 */ or     $a0, $s0, $zero
/* 0334 */ addiu  $a1, $zero, 0x3D7
/* 0338 */ lw     $t9, 0xC($t7)  # D_8008C9A4[2]
/* 033C */ addiu  $a2, $zero, 0x7F
/* 0340 */ or     $a3, $zero, $zero
/* 0344 */ jalr   $t9
/* 0348 */ nop
/* 034C */ lw     $gp, 0x28($sp)
/* 0350 */ lw     $t0, 0x58($sp)
/* 0354 */ lui    $at, 0xC120
.L358:
/* 0358 */ mtc1   $at, $f2
/* 035C */ lw     $v0, GOT_D_8008C958($gp)
/* 0360 */ lw     $at, GOT_ro($gp)
/* 0364 */ lwc1   $f16, 0x28($s0)
/* 0368 */ lwc1   $f8, 0x0($v0)
/* 036C */ lwc1   $f6, %lo(ro_1C)($at)
/* 0370 */ mul.s  $f10, $f6, $f8
/* 0374 */ sub.s  $f18, $f16, $f10
/* 0378 */ swc1   $f18, 0x28($s0)
/* 037C */ lwc1   $f0, 0x28($s0)
/* 0380 */ c.lt.s $f0, $f2
/* 0384 */ nop
/* 0388 */ bc1fl  .L39C
/* 038C */ lwc1   $f6, 0x0($v0)
/* 0390 */ swc1   $f2, 0x28($s0)
/* 0394 */ lwc1   $f0, 0x28($s0)
/* 0398 */ lwc1   $f6, 0x0($v0)
.L39C:
/* 039C */ lwc1   $f4, 0x10($s0)
/* 03A0 */ mul.s  $f8, $f0, $f6
/* 03A4 */ add.s  $f16, $f4, $f8
/* 03A8 */ swc1   $f16, 0x10($s0)
/* 03AC */ lbu    $v1, 0x13($t0)
/* 03B0 */ andi   $t8, $v1, 0x1
/* 03B4 */ bnez   $t8, .L49C
/* 03B8 */ andi   $t1, $v1, 0x4
/* 03BC */ beqz   $t1, .L49C
/* 03C0 */ lui    $at, 0x4120
/* 03C4 */ mtc1   $at, $f0
/* 03C8 */ lwc1   $f14, 0x8($t0)
/* 03CC */ lwc1   $f10, 0x10($s0)
/* 03D0 */ add.s  $f18, $f14, $f0
/* 03D4 */ c.lt.s $f10, $f18
/* 03D8 */ nop
/* 03DC */ bc1fl  .L4A0
/* 03E0 */ andi   $t3, $v1, 0x2
/* 03E4 */ lw     $t2, GOT_D_8008C9DC($gp)
/* 03E8 */ lwc1   $f12, 0xC($s0)
/* 03EC */ lw     $a2, 0x14($s0)
/* 03F0 */ lw     $t2, 0x0($t2)
/* 03F4 */ sw     $t0, 0x58($sp)
/* 03F8 */ mfc1   $a3, $f0
/* 03FC */ lw     $t3, 0x0($t2)
/* 0400 */ lw     $t9, 0x10($t3)  # D_8008C9DC[3]
/* 0404 */ jalr   $t9
/* 0408 */ nop
/* 040C */ lw     $gp, 0x28($sp)
/* 0410 */ lw     $t0, 0x58($sp)
/* 0414 */ mtc1   $zero, $f6
/* 0418 */ lw     $t5, GOT_D_8008C9DC($gp)
/* 041C */ lwc1   $f12, 0xC($s0)
/* 0420 */ lw     $a2, 0x14($s0)
/* 0424 */ lw     $t5, 0x0($t5)
/* 0428 */ lwc1   $f14, 0x8($t0)
/* 042C */ addiu  $t4, $zero, 0x2
/* 0430 */ sw     $t4, 0x14($sp)
/* 0434 */ swc1   $f6, 0x10($sp)
/* 0438 */ lw     $t6, 0x0($t5)
/* 043C */ or     $a3, $zero, $zero
/* 0440 */ lw     $t9, 0x14($t6)  # D_8008C9DC[4]
/* 0444 */ jalr   $t9
/* 0448 */ nop
/* 044C */ lw     $gp, 0x28($sp)
/* 0450 */ sw     $zero, 0x10($sp)
/* 0454 */ sw     $zero, 0x14($sp)
/* 0458 */ lw     $t7, GOT_D_8008C9A4($gp)
/* 045C */ sw     $zero, 0x18($sp)
/* 0460 */ or     $a0, $s0, $zero
/* 0464 */ lw     $t7, 0x0($t7)
/* 0468 */ addiu  $a1, $zero, 0x3D8
/* 046C */ addiu  $a2, $zero, 0x7F
/* 0470 */ lw     $t8, 0x0($t7)
/* 0474 */ or     $a3, $zero, $zero
/* 0478 */ lw     $t9, 0xC($t8)  # D_8008C9A4[2]
/* 047C */ jalr   $t9
/* 0480 */ nop
/* 0484 */ lw     $t0, 0x58($sp)
/* 0488 */ lw     $gp, 0x28($sp)
/* 048C */ lbu    $t1, 0x13($t0)
/* 0490 */ ori    $t2, $t1, 0x1
/* 0494 */ andi   $v1, $t2, 0xFF
/* 0498 */ sb     $t2, 0x13($t0)
.L49C:
/* 049C */ andi   $t3, $v1, 0x2
.L4A0:
/* 04A0 */ beqz   $t3, .L5CC
/* 04A4 */ lui    $at, 0x4220
/* 04A8 */ lwc1   $f8, 0x4($t0)
/* 04AC */ mtc1   $at, $f16
/* 04B0 */ lwc1   $f4, 0x10($s0)
/* 04B4 */ lw     $t4, 0x54($sp)
/* 04B8 */ add.s  $f10, $f8, $f16
/* 04BC */ c.lt.s $f4, $f10
/* 04C0 */ nop
/* 04C4 */ bc1fl  .L5D0
/* 04C8 */ lw     $ra, 0x2C($sp)
/* 04CC */ lw     $t9, GOT_func_80014670($gp)
/* 04D0 */ lh     $a0, 0x1E($t4)
/* 04D4 */ sw     $t0, 0x58($sp)
/* 04D8 */ jalr   $t9
/* 04DC */ addiu  $a1, $zero, 0x1
/* 04E0 */ lw     $t0, 0x58($sp)
/* 04E4 */ lw     $gp, 0x28($sp)
/* 04E8 */ addiu  $t5, $zero, 0x2
/* 04EC */ b      .L5CC
/* 04F0 */ sb     $t5, 0x12($t0)
.L4F4:
/* 04F4 */ lbu    $t6, 0x13($t0)
/* 04F8 */ or     $a0, $s0, $zero
/* 04FC */ addiu  $t8, $sp, 0x48
/* 0500 */ andi   $t7, $t6, 0x2
/* 0504 */ bnel   $t7, $zero, .L5A4
/* 0508 */ lbu    $t5, 0x13($t0)
/* 050C */ lw     $t9, GOT_func_80057F1C($gp)
/* 0510 */ lw     $a1, 0xC($s0)
/* 0514 */ lw     $a2, 0x10($s0)
/* 0518 */ lw     $a3, 0x14($s0)
/* 051C */ sw     $t0, 0x58($sp)
/* 0520 */ sw     $zero, 0x18($sp)
/* 0524 */ sw     $zero, 0x14($sp)
/* 0528 */ jalr   $t9
/* 052C */ sw     $t8, 0x10($sp)
/* 0530 */ lw     $gp, 0x28($sp)
/* 0534 */ lw     $t0, 0x58($sp)
/* 0538 */ or     $a1, $v0, $zero
/* 053C */ lw     $at, GOT_ro($gp)
/* 0540 */ sll    $a0, $a1, 2
/* 0544 */ lwc1   $f18, %lo(ro_20)($at)
/* 0548 */ blez   $v0, .L5A0
/* 054C */ swc1   $f18, 0x4($t0)
/* 0550 */ or     $v0, $zero, $zero
/* 0554 */ lw     $t9, 0x48($sp)
.L558:
/* 0558 */ lwc1   $f6, 0x10($s0)
/* 055C */ addu   $t1, $t9, $v0
/* 0560 */ lw     $t2, 0x0($t1)
/* 0564 */ addiu  $v0, $v0, 0x4
/* 0568 */ slt    $at, $v0, $a0
/* 056C */ lwc1   $f0, 0x0($t2)
/* 0570 */ c.lt.s $f0, $f6
/* 0574 */ nop
/* 0578 */ bc1f   .L598
/* 057C */ nop
/* 0580 */ lbu    $v1, 0x13($t0)
/* 0584 */ andi   $t3, $v1, 0x2
/* 0588 */ bnez   $t3, .L598
/* 058C */ ori    $t4, $v1, 0x2
/* 0590 */ swc1   $f0, 0x4($t0)
/* 0594 */ sb     $t4, 0x13($t0)
.L598:
/* 0598 */ bnel   $at, $zero, .L558
/* 059C */ lw     $t9, 0x48($sp)
.L5A0:
/* 05A0 */ lbu    $t5, 0x13($t0)
.L5A4:
/* 05A4 */ lui    $at, 0x4220
/* 05A8 */ andi   $t6, $t5, 0x2
/* 05AC */ beql   $t6, $zero, .L5D0
/* 05B0 */ lw     $ra, 0x2C($sp)
/* 05B4 */ lwc1   $f8, 0x4($t0)
/* 05B8 */ mtc1   $at, $f16
/* 05BC */ addiu  $t7, $zero, 0x2
/* 05C0 */ sb     $t7, 0x12($t0)
/* 05C4 */ add.s  $f4, $f8, $f16
/* 05C8 */ swc1   $f4, 0x10($s0)
.L5CC:
/* 05CC */ lw     $ra, 0x2C($sp)
.L5D0:
/* 05D0 */ lw     $s0, 0x24($sp)
/* 05D4 */ addiu  $sp, $sp, 0x60
/* 05D8 */ jr     $ra
/* 05DC */ nop

# export 2
glabel SHroot_update
/* 05E0 */ sw     $a0, 0x0($sp)
/* 05E4 */ jr     $ra
/* 05E8 */ nop

# export 3
glabel SHroot_print
/* 05EC */ lui    $gp, 0x0
/* 05F0 */ ori    $gp, $gp, 0x0
/* 05F4 */ nop
/* 05F8 */ addiu  $sp, $sp, -0x28
/* 05FC */ sw     $ra, 0x24($sp)
/* 0600 */ sw     $gp, 0x20($sp)
/* 0604 */ lb     $t6, 0x3F($sp)
/* 0608 */ lw     $t7, 0x38($sp)
/* 060C */ lui    $at, 0x3F80
/* 0610 */ beql   $t6, $zero, .L634
/* 0614 */ lw     $ra, 0x24($sp)
/* 0618 */ lw     $t9, GOT_func_80035000($gp)
/* 061C */ mtc1   $at, $f18
/* 0620 */ sw     $t7, 0x10($sp)
/* 0624 */ jalr   $t9
/* 0628 */ swc1   $f18, 0x14($sp)
/* 062C */ lw     $gp, 0x20($sp)
/* 0630 */ lw     $ra, 0x24($sp)
.L634:
/* 0634 */ addiu  $sp, $sp, 0x28
/* 0638 */ jr     $ra
/* 063C */ nop

# export 4
glabel SHroot_free
/* 0640 */ sw     $a0, 0x0($sp)
/* 0644 */ sw     $a1, 0x4($sp)
/* 0648 */ jr     $ra
/* 064C */ nop

# export 5
glabel SHroot_getModelFlags
/* 0650 */ sw     $a0, 0x0($sp)
/* 0654 */ or     $v0, $zero, $zero
/* 0658 */ jr     $ra
/* 065C */ nop

# export 6
glabel SHroot_getStateSize
/* 0660 */ sw     $a0, 0x0($sp)
/* 0664 */ sw     $a1, 0x4($sp)
/* 0668 */ addiu  $v0, $zero, 0x18
/* 066C */ jr     $ra
/* 0670 */ nop
/* 0674 */ nop
/* 0678 */ nop
/* 067C */ nop

dll_rodata
jtbl_0:
    .gpword .L120
    .gpword .L20C
    .gpword .L5CC
    .gpword .L1B0
    .gpword .L4F4
ro_14:
    .word 0x3EAA7EFA  # 0.333f
ro_18:
    .word 0xC7C35000  # -100000f
ro_1C:
    .word 0x3DCCCCCD  # 0.1f
ro_20:
    .word 0xC7C35000  # -100000f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
