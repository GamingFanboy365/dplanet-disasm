# DLL 321 (id 0x8070): Duster (objects: Duster)
# text 0x8B0, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   Duster_ctor
dll_dtor   Duster_dtor
dll_export Duster_setup  # 0
dll_export Duster_control  # 1
dll_export Duster_update  # 2
dll_export Duster_print  # 3
dll_export Duster_free  # 4
dll_export Duster_getModelFlags  # 5
dll_export Duster_getStateSize  # 6
dll_header_end

dll_got
got_import func_800155C4, 0x10
got_import func_800147EC, 0x14
got_import func_800267A4, 0x18
got_import func_80023914, 0x1C
got_import D_8008C958, 0x20
got_import func_80057F1C, 0x24
got_import func_80024108, 0x28
got_import D_8008C9A4, 0x2C
got_import D_8008C9C4, 0x30
got_import func_80015DAC, 0x34
got_import func_80025F40, 0x38
got_import func_80016298, 0x3C
got_import func_80014670, 0x40
got_import D_8008C9F4, 0x44
got_import func_80059C40, 0x48
got_import func_80035000, 0x4C
dll_gp_relocs
    .word Duster_setup
    .word Duster_control
    .word Duster_update
    .word Duster_print
dll_data_relocs
dll_got_end

dll_text

glabel Duster_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel Duster_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel Duster_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $s0, 0x14($sp)
/* 0034 */ sw     $a0, 0x20($sp)
/* 0038 */ sw     $a1, 0x24($sp)
/* 003C */ sw     $a2, 0x28($sp)
/* 0040 */ lw     $t9, GOT_func_800155C4($gp)
/* 0044 */ lw     $t6, 0x20($sp)
/* 0048 */ or     $a0, $zero, $zero
/* 004C */ addiu  $a1, $zero, 0x32
/* 0050 */ jalr   $t9
/* 0054 */ lw     $s0, 0xB8($t6)
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ sh     $v0, 0x4($s0)
/* 0060 */ addiu  $t9, $zero, 0x1
/* 0064 */ lw     $at, GOT_ro($gp)
/* 0068 */ lwc1   $f4, %lo(ro_C)($at)
/* 006C */ swc1   $f4, 0x0($s0)
/* 0070 */ lw     $t7, 0x24($sp)
/* 0074 */ lh     $t8, 0x24($t7)
/* 0078 */ sh     $t8, 0xA($s0)
/* 007C */ lh     $a0, 0xA($s0)
/* 0080 */ slti   $at, $a0, 0x6FE
/* 0084 */ bnez   $at, .L98
/* 0088 */ nop
/* 008C */ sb     $t9, 0xF($s0)
/* 0090 */ b      .LB8
/* 0094 */ sh     $a0, 0x8($s0)
.L98:
/* 0098 */ lw     $t9, GOT_func_800147EC($gp)
/* 009C */ jalr   $t9
/* 00A0 */ nop
/* 00A4 */ lh     $t0, 0xA($s0)
/* 00A8 */ lw     $gp, 0x18($sp)
/* 00AC */ sb     $v0, 0xF($s0)
/* 00B0 */ addiu  $t1, $t0, 0x64
/* 00B4 */ sh     $t1, 0x8($s0)
.LB8:
/* 00B8 */ lw     $t9, GOT_func_800147EC($gp)
/* 00BC */ lh     $a0, 0x8($s0)
/* 00C0 */ jalr   $t9
/* 00C4 */ nop
/* 00C8 */ lw     $a0, 0x20($sp)
/* 00CC */ lw     $gp, 0x18($sp)
/* 00D0 */ sb     $v0, 0x10($s0)
/* 00D4 */ lw     $t2, 0x24($sp)
/* 00D8 */ lbu    $t3, 0x1B($t2)
/* 00DC */ sb     $t3, 0x11($s0)
/* 00E0 */ lw     $v1, 0x54($a0)
/* 00E4 */ beql   $v1, $zero, .L108
/* 00E8 */ lbu    $t7, 0x10($s0)
/* 00EC */ lbu    $t4, 0xF($s0)
/* 00F0 */ bnel   $t4, $zero, .L108
/* 00F4 */ lbu    $t7, 0x10($s0)
/* 00F8 */ lh     $t5, 0x58($v1)
/* 00FC */ ori    $t6, $t5, 0x1
/* 0100 */ sh     $t6, 0x58($v1)
/* 0104 */ lbu    $t7, 0x10($s0)
.L108:
/* 0108 */ bnez   $t7, .L11C
/* 010C */ nop
/* 0110 */ lbu    $t8, 0xF($s0)
/* 0114 */ bnel   $t8, $zero, .L130
/* 0118 */ lw     $ra, 0x1C($sp)
.L11C:
/* 011C */ lw     $t9, GOT_func_800267A4($gp)
/* 0120 */ jalr   $t9
/* 0124 */ nop
/* 0128 */ lw     $gp, 0x18($sp)
/* 012C */ lw     $ra, 0x1C($sp)
.L130:
/* 0130 */ lw     $s0, 0x14($sp)
/* 0134 */ addiu  $sp, $sp, 0x20
/* 0138 */ jr     $ra
/* 013C */ nop

# export 1
glabel Duster_control
/* 0140 */ lui    $gp, 0x0
/* 0144 */ ori    $gp, $gp, 0x0
/* 0148 */ nop
/* 014C */ addiu  $sp, $sp, -0x78
/* 0150 */ sw     $s0, 0x28($sp)
/* 0154 */ or     $s0, $a0, $zero
/* 0158 */ sw     $ra, 0x34($sp)
/* 015C */ sw     $gp, 0x30($sp)
/* 0160 */ sw     $s1, 0x2C($sp)
/* 0164 */ lw     $t9, GOT_func_80023914($gp)
/* 0168 */ lw     $s1, 0xB8($s0)
/* 016C */ jalr   $t9
/* 0170 */ nop
/* 0174 */ sw     $v0, 0x70($sp)
/* 0178 */ lbu    $v1, 0xF($s1)
/* 017C */ lw     $gp, 0x30($sp)
/* 0180 */ beqz   $v1, .L19C
/* 0184 */ nop
/* 0188 */ lbu    $t6, 0x10($s1)
/* 018C */ addiu  $at, $zero, 0x1
/* 0190 */ or     $a0, $s0, $zero
/* 0194 */ bne    $t6, $at, .L1C4
/* 0198 */ addiu  $t7, $sp, 0x54
.L19C:
/* 019C */ bnel   $v1, $zero, .L744
/* 01A0 */ lw     $ra, 0x34($sp)
/* 01A4 */ lw     $t9, GOT_func_800147EC($gp)
/* 01A8 */ lh     $a0, 0xA($s1)
/* 01AC */ jalr   $t9
/* 01B0 */ nop
/* 01B4 */ lw     $gp, 0x30($sp)
/* 01B8 */ sb     $v0, 0xF($s1)
/* 01BC */ b      .L740
/* 01C0 */ sh     $zero, 0x4($s1)
.L1C4:
/* 01C4 */ lui    $at, 0xC080
/* 01C8 */ mtc1   $at, $f4
/* 01CC */ lwc1   $f0, 0x28($s0)
/* 01D0 */ c.lt.s $f4, $f0
/* 01D4 */ nop
/* 01D8 */ bc1fl  .L200
/* 01DC */ sb     $zero, 0xE($s1)
/* 01E0 */ lw     $at, GOT_ro($gp)
/* 01E4 */ lwc1   $f6, %lo(ro_10)($at)
/* 01E8 */ lw     $at, GOT_D_8008C958($gp)
/* 01EC */ lwc1   $f8, 0x0($at)
/* 01F0 */ mul.s  $f10, $f6, $f8
/* 01F4 */ add.s  $f16, $f0, $f10
/* 01F8 */ swc1   $f16, 0x28($s0)
/* 01FC */ sb     $zero, 0xE($s1)
.L200:
/* 0200 */ lw     $t9, GOT_func_80057F1C($gp)
/* 0204 */ lw     $a3, 0x14($s0)
/* 0208 */ lw     $a2, 0x10($s0)
/* 020C */ lw     $a1, 0xC($s0)
/* 0210 */ sw     $zero, 0x18($sp)
/* 0214 */ sw     $zero, 0x14($sp)
/* 0218 */ jalr   $t9
/* 021C */ sw     $t7, 0x10($sp)
/* 0220 */ lw     $gp, 0x30($sp)
/* 0224 */ or     $a0, $v0, $zero
/* 0228 */ blez   $v0, .L274
/* 022C */ or     $v1, $zero, $zero
/* 0230 */ lui    $at, 0x430C
/* 0234 */ mtc1   $at, $f4
/* 0238 */ lwc1   $f18, 0x10($s0)
/* 023C */ lw     $v0, 0x54($sp)
/* 0240 */ add.s  $f2, $f18, $f4
.L244:
/* 0244 */ lw     $t8, 0x0($v0)
/* 0248 */ addiu  $v1, $v1, 0x1
/* 024C */ slt    $at, $v1, $a0
/* 0250 */ lwc1   $f0, 0x0($t8)
/* 0254 */ c.lt.s $f0, $f2
/* 0258 */ nop
/* 025C */ bc1f   .L26C
/* 0260 */ nop
/* 0264 */ b      .L274
/* 0268 */ swc1   $f0, 0x10($s0)
.L26C:
/* 026C */ bnez   $at, .L244
/* 0270 */ addiu  $v0, $v0, 0x4
.L274:
/* 0274 */ lh     $v0, 0x4($s1)
/* 0278 */ bnez   $v0, .L4EC
/* 027C */ nop
/* 0280 */ lh     $t9, 0x6($s1)
/* 0284 */ or     $a0, $s0, $zero
/* 0288 */ or     $a3, $zero, $zero
/* 028C */ bnez   $t9, .L4EC
/* 0290 */ nop
/* 0294 */ lw     $t9, GOT_func_80024108($gp)
/* 0298 */ lw     $a2, GOT_D_8008C958($gp)
/* 029C */ lw     $a1, 0x0($s1)
/* 02A0 */ jalr   $t9
/* 02A4 */ lw     $a2, 0x0($a2)
/* 02A8 */ bnez   $v0, .L2BC
/* 02AC */ lw     $gp, 0x30($sp)
/* 02B0 */ lbu    $t0, 0xE($s1)
/* 02B4 */ beqz   $t0, .L44C
/* 02B8 */ nop
.L2BC:
/* 02BC */ lw     $t1, GOT_D_8008C9A4($gp)
/* 02C0 */ sw     $zero, 0x10($sp)
/* 02C4 */ sw     $zero, 0x14($sp)
/* 02C8 */ lw     $t1, 0x0($t1)
/* 02CC */ sw     $zero, 0x18($sp)
/* 02D0 */ or     $a0, $s0, $zero
/* 02D4 */ lw     $t2, 0x0($t1)
/* 02D8 */ addiu  $a1, $zero, 0x87B
/* 02DC */ addiu  $a2, $zero, 0x25
/* 02E0 */ lw     $t9, 0xC($t2)  # D_8008C9A4[2]
/* 02E4 */ or     $a3, $zero, $zero
/* 02E8 */ jalr   $t9
/* 02EC */ nop
/* 02F0 */ lw     $gp, 0x30($sp)
/* 02F4 */ addiu  $t3, $zero, -0x1
/* 02F8 */ sw     $t3, 0x10($sp)
/* 02FC */ lw     $t4, GOT_D_8008C9C4($gp)
/* 0300 */ sw     $zero, 0x14($sp)
/* 0304 */ or     $a0, $s0, $zero
/* 0308 */ lw     $t4, 0x0($t4)
/* 030C */ addiu  $a1, $zero, 0x51F
/* 0310 */ or     $a2, $zero, $zero
/* 0314 */ lw     $t5, 0x0($t4)
/* 0318 */ addiu  $a3, $zero, 0x2
/* 031C */ lw     $t9, 0x8($t5)  # D_8008C9C4[1]
/* 0320 */ jalr   $t9
/* 0324 */ nop
/* 0328 */ lw     $gp, 0x30($sp)
/* 032C */ addiu  $t6, $zero, -0x1
/* 0330 */ sw     $t6, 0x10($sp)
/* 0334 */ lw     $t7, GOT_D_8008C9C4($gp)
/* 0338 */ sw     $zero, 0x14($sp)
/* 033C */ or     $a0, $s0, $zero
/* 0340 */ lw     $t7, 0x0($t7)
/* 0344 */ addiu  $a1, $zero, 0x51F
/* 0348 */ or     $a2, $zero, $zero
/* 034C */ lw     $t8, 0x0($t7)
/* 0350 */ addiu  $a3, $zero, 0x2
/* 0354 */ lw     $t9, 0x8($t8)  # D_8008C9C4[1]
/* 0358 */ jalr   $t9
/* 035C */ nop
/* 0360 */ lw     $gp, 0x30($sp)
/* 0364 */ or     $a0, $zero, $zero
/* 0368 */ addiu  $a1, $zero, 0x4
/* 036C */ lw     $t9, GOT_func_800155C4($gp)
/* 0370 */ jalr   $t9
/* 0374 */ nop
/* 0378 */ lw     $gp, 0x30($sp)
/* 037C */ andi   $t0, $v0, 0xFF
/* 0380 */ addiu  $at, $zero, 0x4
/* 0384 */ bne    $t0, $at, .L3C4
/* 0388 */ sb     $v0, 0xC($s1)
/* 038C */ lw     $t1, GOT_D_8008C9A4($gp)
/* 0390 */ sw     $zero, 0x10($sp)
/* 0394 */ sw     $zero, 0x14($sp)
/* 0398 */ lw     $t1, 0x0($t1)
/* 039C */ sw     $zero, 0x18($sp)
/* 03A0 */ or     $a0, $s0, $zero
/* 03A4 */ lw     $t2, 0x0($t1)
/* 03A8 */ addiu  $a1, $zero, 0x87E
/* 03AC */ addiu  $a2, $zero, 0x25
/* 03B0 */ lw     $t9, 0xC($t2)  # D_8008C9A4[2]
/* 03B4 */ or     $a3, $zero, $zero
/* 03B8 */ jalr   $t9
/* 03BC */ nop
/* 03C0 */ lw     $gp, 0x30($sp)
.L3C4:
/* 03C4 */ lbu    $t3, 0x11($s1)
/* 03C8 */ beql   $t3, $zero, .L428
/* 03CC */ mtc1   $zero, $f0
/* 03D0 */ lw     $at, GOT_ro($gp)
/* 03D4 */ mtc1   $zero, $f0
/* 03D8 */ addiu  $a0, $sp, 0x58
/* 03DC */ lwc1   $f6, %lo(ro_14)($at)
/* 03E0 */ swc1   $f0, 0x2C($s0)
/* 03E4 */ lui    $at, 0x3F80
/* 03E8 */ swc1   $f6, 0x24($s0)
/* 03EC */ mtc1   $at, $f8
/* 03F0 */ lw     $t9, GOT_func_80015DAC($gp)
/* 03F4 */ sh     $zero, 0x5C($sp)
/* 03F8 */ sh     $zero, 0x5A($sp)
/* 03FC */ swc1   $f0, 0x64($sp)
/* 0400 */ swc1   $f0, 0x68($sp)
/* 0404 */ swc1   $f0, 0x6C($sp)
/* 0408 */ swc1   $f8, 0x60($sp)
/* 040C */ lh     $t4, 0x0($s0)
/* 0410 */ addiu  $a1, $s0, 0x24
/* 0414 */ jalr   $t9
/* 0418 */ sh     $t4, 0x58($sp)
/* 041C */ b      .L434
/* 0420 */ lw     $gp, 0x30($sp)
/* 0424 */ mtc1   $zero, $f0
.L428:
/* 0428 */ nop
/* 042C */ swc1   $f0, 0x24($s0)
/* 0430 */ swc1   $f0, 0x2C($s0)
.L434:
/* 0434 */ lbu    $t5, 0xD($s1)
/* 0438 */ addiu  $t6, $zero, 0xFA
/* 043C */ beqz   $t5, .L484
/* 0440 */ nop
/* 0444 */ b      .L484
/* 0448 */ sh     $t6, 0x6($s1)
.L44C:
/* 044C */ lw     $at, GOT_D_8008C958($gp)
/* 0450 */ lwc1   $f10, 0x24($s0)
/* 0454 */ lwc1   $f4, 0xC($s0)
/* 0458 */ lwc1   $f16, 0x0($at)
/* 045C */ lw     $at, GOT_D_8008C958($gp)
/* 0460 */ lwc1   $f8, 0x2C($s0)
/* 0464 */ mul.s  $f18, $f10, $f16
/* 0468 */ add.s  $f6, $f4, $f18
/* 046C */ lwc1   $f4, 0x14($s0)
/* 0470 */ swc1   $f6, 0xC($s0)
/* 0474 */ lwc1   $f10, 0x0($at)
/* 0478 */ mul.s  $f16, $f8, $f10
/* 047C */ add.s  $f18, $f4, $f16
/* 0480 */ swc1   $f18, 0x14($s0)
.L484:
/* 0484 */ lw     $t9, GOT_func_80025F40($gp)
/* 0488 */ or     $a0, $s0, $zero
/* 048C */ or     $a1, $zero, $zero
/* 0490 */ or     $a2, $zero, $zero
/* 0494 */ jalr   $t9
/* 0498 */ or     $a3, $zero, $zero
/* 049C */ addiu  $at, $zero, 0xF
/* 04A0 */ bne    $v0, $at, .L55C
/* 04A4 */ lw     $gp, 0x30($sp)
/* 04A8 */ lw     $t8, GOT_D_8008C9A4($gp)
/* 04AC */ addiu  $t7, $zero, 0x1
/* 04B0 */ sb     $t7, 0xD($s1)
/* 04B4 */ lw     $t8, 0x0($t8)
/* 04B8 */ sw     $zero, 0x18($sp)
/* 04BC */ sw     $zero, 0x14($sp)
/* 04C0 */ sw     $zero, 0x10($sp)
/* 04C4 */ lw     $t0, 0x0($t8)
/* 04C8 */ or     $a0, $s0, $zero
/* 04CC */ addiu  $a1, $zero, 0x6BC
/* 04D0 */ lw     $t9, 0xC($t0)  # D_8008C9A4[2]
/* 04D4 */ addiu  $a2, $zero, 0x7F
/* 04D8 */ or     $a3, $zero, $zero
/* 04DC */ jalr   $t9
/* 04E0 */ nop
/* 04E4 */ b      .L55C
/* 04E8 */ lw     $gp, 0x30($sp)
.L4EC:
/* 04EC */ beql   $v0, $zero, .L524
/* 04F0 */ lh     $v0, 0x6($s1)
/* 04F4 */ lw     $at, GOT_D_8008C958($gp)
/* 04F8 */ lwc1   $f6, 0x0($at)
/* 04FC */ trunc.w.s $f8, $f6
/* 0500 */ mfc1   $t4, $f8
/* 0504 */ nop
/* 0508 */ subu   $t5, $v0, $t4
/* 050C */ sh     $t5, 0x4($s1)
/* 0510 */ lh     $t6, 0x4($s1)
/* 0514 */ bgtzl  $t6, .L524
/* 0518 */ lh     $v0, 0x6($s1)
/* 051C */ sh     $zero, 0x4($s1)
/* 0520 */ lh     $v0, 0x6($s1)
.L524:
/* 0524 */ beql   $v0, $zero, .L560
/* 0528 */ lbu    $t3, 0xC($s1)
/* 052C */ lw     $at, GOT_D_8008C958($gp)
/* 0530 */ lwc1   $f10, 0x0($at)
/* 0534 */ trunc.w.s $f4, $f10
/* 0538 */ mfc1   $t9, $f4
/* 053C */ nop
/* 0540 */ subu   $t1, $v0, $t9
/* 0544 */ sh     $t1, 0x6($s1)
/* 0548 */ lh     $t2, 0x6($s1)
/* 054C */ bgtzl  $t2, .L560
/* 0550 */ lbu    $t3, 0xC($s1)
/* 0554 */ sh     $zero, 0x6($s1)
/* 0558 */ sb     $zero, 0xD($s1)
.L55C:
/* 055C */ lbu    $t3, 0xC($s1)
.L560:
/* 0560 */ addiu  $at, $zero, 0x4
/* 0564 */ bne    $t3, $at, .L5C4
/* 0568 */ nop
/* 056C */ lbu    $t4, 0xE($s1)
/* 0570 */ beqz   $t4, .L588
/* 0574 */ nop
/* 0578 */ lh     $t5, 0x0($s0)
/* 057C */ addiu  $t6, $t5, -0x7FFF
/* 0580 */ sh     $t6, 0x0($s0)
/* 0584 */ sb     $zero, 0xC($s1)
.L588:
/* 0588 */ lw     $at, GOT_D_8008C958($gp)
/* 058C */ lh     $t7, 0x0($s0)
/* 0590 */ lwc1   $f16, 0x0($at)
/* 0594 */ trunc.w.s $f18, $f16
/* 0598 */ mfc1   $t1, $f18
/* 059C */ nop
/* 05A0 */ sll    $t2, $t1, 2
/* 05A4 */ subu   $t2, $t2, $t1
/* 05A8 */ sll    $t2, $t2, 4
/* 05AC */ subu   $t2, $t2, $t1
/* 05B0 */ sll    $t2, $t2, 3
/* 05B4 */ subu   $t2, $t2, $t1
/* 05B8 */ sll    $t2, $t2, 3
/* 05BC */ addu   $t3, $t7, $t2
/* 05C0 */ sh     $t3, 0x0($s0)
.L5C4:
/* 05C4 */ lw     $t9, GOT_func_80016298($gp)
/* 05C8 */ lw     $a0, 0x70($sp)
/* 05CC */ addiu  $a1, $s0, 0x18
/* 05D0 */ jalr   $t9
/* 05D4 */ addiu  $a0, $a0, 0x18
/* 05D8 */ lui    $at, 0x41A0
/* 05DC */ mtc1   $at, $f6
/* 05E0 */ lw     $gp, 0x30($sp)
/* 05E4 */ c.lt.s $f0, $f6
/* 05E8 */ nop
/* 05EC */ bc1fl  .L734
/* 05F0 */ lwc1   $f8, 0x10($s0)
/* 05F4 */ lw     $t4, GOT_D_8008C9A4($gp)
/* 05F8 */ sw     $zero, 0x10($sp)
/* 05FC */ sw     $zero, 0x14($sp)
/* 0600 */ lw     $t4, 0x0($t4)
/* 0604 */ sw     $zero, 0x18($sp)
/* 0608 */ or     $a0, $s0, $zero
/* 060C */ lw     $t5, 0x0($t4)
/* 0610 */ addiu  $a1, $zero, 0x6CA
/* 0614 */ addiu  $a2, $zero, 0x7F
/* 0618 */ lw     $t9, 0xC($t5)  # D_8008C9A4[2]
/* 061C */ or     $a3, $zero, $zero
/* 0620 */ jalr   $t9
/* 0624 */ nop
/* 0628 */ lw     $gp, 0x30($sp)
/* 062C */ addiu  $t6, $zero, -0x1
/* 0630 */ sw     $t6, 0x10($sp)
/* 0634 */ lw     $t8, GOT_D_8008C9C4($gp)
/* 0638 */ sw     $zero, 0x14($sp)
/* 063C */ or     $a0, $s0, $zero
/* 0640 */ lw     $t8, 0x0($t8)
/* 0644 */ addiu  $a1, $zero, 0x51A
/* 0648 */ or     $a2, $zero, $zero
/* 064C */ lw     $t0, 0x0($t8)
/* 0650 */ addiu  $a3, $zero, 0x1
/* 0654 */ lw     $t9, 0x8($t0)  # D_8008C9C4[1]
/* 0658 */ jalr   $t9
/* 065C */ nop
/* 0660 */ lw     $gp, 0x30($sp)
/* 0664 */ addiu  $t1, $zero, -0x1
/* 0668 */ sw     $t1, 0x10($sp)
/* 066C */ lw     $t7, GOT_D_8008C9C4($gp)
/* 0670 */ sw     $zero, 0x14($sp)
/* 0674 */ or     $a0, $s0, $zero
/* 0678 */ lw     $t7, 0x0($t7)
/* 067C */ addiu  $a1, $zero, 0x51A
/* 0680 */ or     $a2, $zero, $zero
/* 0684 */ lw     $t2, 0x0($t7)
/* 0688 */ addiu  $a3, $zero, 0x1
/* 068C */ lw     $t9, 0x8($t2)  # D_8008C9C4[1]
/* 0690 */ jalr   $t9
/* 0694 */ nop
/* 0698 */ lw     $gp, 0x30($sp)
/* 069C */ addiu  $t3, $zero, -0x1
/* 06A0 */ sw     $t3, 0x10($sp)
/* 06A4 */ lw     $t4, GOT_D_8008C9C4($gp)
/* 06A8 */ sw     $zero, 0x14($sp)
/* 06AC */ or     $a0, $s0, $zero
/* 06B0 */ lw     $t4, 0x0($t4)
/* 06B4 */ addiu  $a1, $zero, 0x51A
/* 06B8 */ or     $a2, $zero, $zero
/* 06BC */ lw     $t5, 0x0($t4)
/* 06C0 */ addiu  $a3, $zero, 0x1
/* 06C4 */ lw     $t9, 0x8($t5)  # D_8008C9C4[1]
/* 06C8 */ jalr   $t9
/* 06CC */ nop
/* 06D0 */ lw     $gp, 0x30($sp)
/* 06D4 */ lh     $a0, 0x8($s1)
/* 06D8 */ addiu  $a1, $zero, 0x1
/* 06DC */ lw     $t9, GOT_func_80014670($gp)
/* 06E0 */ jalr   $t9
/* 06E4 */ nop
/* 06E8 */ lw     $gp, 0x30($sp)
/* 06EC */ addiu  $t6, $zero, 0x1
/* 06F0 */ sb     $t6, 0x10($s1)
/* 06F4 */ lw     $t9, GOT_func_800267A4($gp)
/* 06F8 */ or     $a0, $s0, $zero
/* 06FC */ jalr   $t9
/* 0700 */ nop
/* 0704 */ lw     $gp, 0x30($sp)
/* 0708 */ lw     $t8, GOT_D_8008C9F4($gp)
/* 070C */ lw     $t8, 0x0($t8)
/* 0710 */ lw     $t0, 0x0($t8)
/* 0714 */ lw     $t9, 0x8C($t0)  # D_8008C9F4[34]
/* 0718 */ jalr   $t9
/* 071C */ nop
/* 0720 */ lb     $t1, 0xB($v0)
/* 0724 */ lw     $gp, 0x30($sp)
/* 0728 */ addiu  $t7, $t1, 0x1
/* 072C */ sb     $t7, 0xB($v0)
/* 0730 */ lwc1   $f8, 0x10($s0)
.L734:
/* 0734 */ lwc1   $f10, 0x28($s0)
/* 0738 */ add.s  $f4, $f8, $f10
/* 073C */ swc1   $f4, 0x10($s0)
.L740:
/* 0740 */ lw     $ra, 0x34($sp)
.L744:
/* 0744 */ lw     $s0, 0x28($sp)
/* 0748 */ lw     $s1, 0x2C($sp)
/* 074C */ jr     $ra
/* 0750 */ addiu  $sp, $sp, 0x78

# export 2
glabel Duster_update
/* 0754 */ lui    $gp, 0x0
/* 0758 */ ori    $gp, $gp, 0x0
/* 075C */ nop
/* 0760 */ addiu  $sp, $sp, -0x98
/* 0764 */ sw     $s0, 0x2C($sp)
/* 0768 */ or     $s0, $a0, $zero
/* 076C */ sw     $ra, 0x34($sp)
/* 0770 */ sw     $gp, 0x30($sp)
/* 0774 */ lw     $t6, 0xB8($s0)
/* 0778 */ addiu  $t9, $zero, -0x1
/* 077C */ sw     $t9, 0x1C($sp)
/* 0780 */ lw     $t9, GOT_func_80059C40($gp)
/* 0784 */ addiu  $t7, $sp, 0x3C
/* 0788 */ addiu  $t8, $zero, 0x8
/* 078C */ addiu  $t0, $zero, 0xFF
/* 0790 */ sw     $t0, 0x20($sp)
/* 0794 */ sw     $t8, 0x18($sp)
/* 0798 */ sw     $t7, 0x10($sp)
/* 079C */ sw     $zero, 0x24($sp)
/* 07A0 */ sw     $s0, 0x14($sp)
/* 07A4 */ addiu  $a0, $s0, 0x80
/* 07A8 */ addiu  $a1, $s0, 0xC
/* 07AC */ lui    $a2, 0x41F0
/* 07B0 */ addiu  $a3, $zero, 0x2
/* 07B4 */ jalr   $t9
/* 07B8 */ sw     $t6, 0x94($sp)
/* 07BC */ beqz   $v0, .L7D0
/* 07C0 */ lw     $gp, 0x30($sp)
/* 07C4 */ lw     $t2, 0x94($sp)
/* 07C8 */ addiu  $t1, $zero, 0x1
/* 07CC */ sb     $t1, 0xE($t2)
.L7D0:
/* 07D0 */ lwc1   $f4, 0xC($s0)
/* 07D4 */ lwc1   $f6, 0x10($s0)
/* 07D8 */ lwc1   $f8, 0x14($s0)
/* 07DC */ swc1   $f4, 0x80($s0)
/* 07E0 */ swc1   $f6, 0x84($s0)
/* 07E4 */ swc1   $f8, 0x88($s0)
/* 07E8 */ lw     $ra, 0x34($sp)
/* 07EC */ lw     $s0, 0x2C($sp)
/* 07F0 */ addiu  $sp, $sp, 0x98
/* 07F4 */ jr     $ra
/* 07F8 */ nop

# export 3
glabel Duster_print
/* 07FC */ lui    $gp, 0x0
/* 0800 */ ori    $gp, $gp, 0x0
/* 0804 */ nop
/* 0808 */ addiu  $sp, $sp, -0x28
/* 080C */ sw     $ra, 0x24($sp)
/* 0810 */ sw     $gp, 0x20($sp)
/* 0814 */ lb     $t6, 0x3F($sp)
/* 0818 */ lw     $v0, 0xB8($a0)
/* 081C */ beql   $t6, $zero, .L864
/* 0820 */ lw     $ra, 0x24($sp)
/* 0824 */ lbu    $t7, 0xF($v0)
/* 0828 */ beql   $t7, $zero, .L864
/* 082C */ lw     $ra, 0x24($sp)
/* 0830 */ lbu    $t8, 0x10($v0)
/* 0834 */ bnel   $t8, $zero, .L864
/* 0838 */ lw     $ra, 0x24($sp)
/* 083C */ lw     $t9, 0x38($sp)
/* 0840 */ lui    $at, 0x3F80
/* 0844 */ mtc1   $at, $f4
/* 0848 */ sw     $t9, 0x10($sp)
/* 084C */ lw     $t9, GOT_func_80035000($gp)
/* 0850 */ swc1   $f4, 0x14($sp)
/* 0854 */ jalr   $t9
/* 0858 */ nop
/* 085C */ lw     $gp, 0x20($sp)
/* 0860 */ lw     $ra, 0x24($sp)
.L864:
/* 0864 */ addiu  $sp, $sp, 0x28
/* 0868 */ jr     $ra
/* 086C */ nop

# export 4
glabel Duster_free
/* 0870 */ sw     $a0, 0x0($sp)
/* 0874 */ sw     $a1, 0x4($sp)
/* 0878 */ jr     $ra
/* 087C */ nop

# export 5
glabel Duster_getModelFlags
/* 0880 */ sw     $a0, 0x0($sp)
/* 0884 */ or     $v0, $zero, $zero
/* 0888 */ jr     $ra
/* 088C */ nop

# export 6
glabel Duster_getStateSize
/* 0890 */ sw     $a0, 0x0($sp)
/* 0894 */ sw     $a1, 0x4($sp)
/* 0898 */ addiu  $v0, $zero, 0x14
/* 089C */ jr     $ra
/* 08A0 */ nop
/* 08A4 */ nop
/* 08A8 */ nop
/* 08AC */ nop

dll_rodata
ro_0:
    .asciz "hit wall\n"
    .balign 4
ro_C:
    .word 0x3CA3D70A  # 0.02f
ro_10:
    .word 0xBDF5C28F  # -0.12f
ro_14:
    .word 0x3E4CCCCD  # 0.2f
    .word 0x00000000
    .word 0x00000000
