# DLL 763 (id 0x822A): DR_Light (objects: DR_LightHalo, DR_LightPoleYel, DR_LightLamp, DR_LightLampYel)
# text 0x630, rodata 0x0, data 0x70, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DR_Light_ctor
dll_dtor   DR_Light_dtor
dll_export DR_Light_setup  # 0
dll_export DR_Light_control  # 1
dll_export DR_Light_update  # 2
dll_export DR_Light_print  # 3
dll_export DR_Light_free  # 4
dll_export DR_Light_getModelFlags  # 5
dll_export DR_Light_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import func_80031238, 0x14
got_import D_8008C9A4, 0x18
got_import func_80035000, 0x1C
got_import D_80092A70, 0x20
got_import D_80092A74, 0x24
got_import func_80002D14, 0x28
got_import func_80002E94, 0x2C
got_import func_8005DD4C, 0x30
got_import func_800036A4, 0x34
got_import D_8008C950, 0x38
got_import func_8005DE94, 0x3C
got_import D_8008C9C4, 0x40
got_import func_800155C4, 0x44
got_import func_80022338, 0x48
got_import D_8008C9B4, 0x4C
dll_gp_relocs
    .word DR_Light_setup
    .word DR_Light_control
    .word DR_Light_print
    .word DR_Light_free
dll_data_relocs
dll_got_end

dll_text

glabel DR_Light_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DR_Light_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DR_Light_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lb     $t7, 0x18($a1)
/* 002C */ lw     $v0, 0xB8($a0)
/* 0030 */ lui    $at, 0x3F80
/* 0034 */ sll    $t8, $t7, 10
/* 0038 */ sh     $t8, 0x0($a0)
/* 003C */ lh     $v1, 0x1A($a1)
/* 0040 */ addiu  $t1, $zero, 0x6
/* 0044 */ beql   $v1, $zero, .L6C
/* 0048 */ mtc1   $at, $f16
/* 004C */ mtc1   $v1, $f4
/* 0050 */ lui    $at, 0x3C80
/* 0054 */ mtc1   $at, $f8
/* 0058 */ cvt.s.w $f6, $f4
/* 005C */ mul.s  $f10, $f6, $f8
/* 0060 */ b      .L74
/* 0064 */ swc1   $f10, 0xC($v0)
/* 0068 */ mtc1   $at, $f16
.L6C:
/* 006C */ nop
/* 0070 */ swc1   $f16, 0xC($v0)
.L74:
/* 0074 */ lw     $t9, 0x50($a0)
/* 0078 */ lwc1   $f4, 0xC($v0)
/* 007C */ lwc1   $f18, 0x4($t9)
/* 0080 */ mul.s  $f6, $f18, $f4
/* 0084 */ swc1   $f6, 0x8($a0)
/* 0088 */ lb     $t0, 0x19($a1)
/* 008C */ andi   $v1, $t0, 0xFF
/* 0090 */ sltiu  $at, $v1, 0x7
/* 0094 */ bnez   $at, .LA4
/* 0098 */ sb     $t0, 0x12($v0)
/* 009C */ sb     $t1, 0x12($v0)
/* 00A0 */ andi   $v1, $t1, 0xFF
.LA4:
/* 00A4 */ lw     $t3, GOT_data($gp)
/* 00A8 */ sll    $t2, $v1, 4
/* 00AC */ addiu  $t6, $zero, 0x1
/* 00B0 */ addiu  $t3, $t3, %lo(data_0)
/* 00B4 */ addu   $t4, $t2, $t3
/* 00B8 */ sw     $t4, 0x4($v0)
/* 00BC */ lh     $t5, 0x1E($a1)
/* 00C0 */ sb     $t6, 0x13($v0)
/* 00C4 */ sw     $t5, 0x18($v0)
/* 00C8 */ lhu    $t7, 0xB0($a0)
/* 00CC */ ori    $t8, $t7, 0x2000
/* 00D0 */ sh     $t8, 0xB0($a0)
/* 00D4 */ jr     $ra
/* 00D8 */ nop

# export 1
glabel DR_Light_control
/* 00DC */ lui    $gp, 0x0
/* 00E0 */ ori    $gp, $gp, 0x0
/* 00E4 */ nop
/* 00E8 */ addiu  $sp, $sp, -0x50
/* 00EC */ sw     $ra, 0x2C($sp)
/* 00F0 */ sw     $gp, 0x28($sp)
/* 00F4 */ sw     $a0, 0x50($sp)
/* 00F8 */ lw     $t6, 0x50($sp)
/* 00FC */ addiu  $at, $zero, -0x1
/* 0100 */ lw     $v1, 0xB8($t6)
/* 0104 */ lw     $t7, 0x4($v1)
/* 0108 */ sw     $t7, 0x44($sp)
/* 010C */ lw     $v0, 0x4C($t6)
/* 0110 */ lh     $a1, 0x20($v0)
/* 0114 */ beql   $a1, $at, .L140
/* 0118 */ lw     $a0, 0x18($v1)
/* 011C */ lw     $t9, GOT_func_800147EC($gp)
/* 0120 */ or     $a0, $a1, $zero
/* 0124 */ sw     $v1, 0x4C($sp)
/* 0128 */ jalr   $t9
/* 012C */ nop
/* 0130 */ lw     $gp, 0x28($sp)
/* 0134 */ bnez   $v0, .L248
/* 0138 */ lw     $v1, 0x4C($sp)
/* 013C */ lw     $a0, 0x18($v1)
.L140:
/* 0140 */ addiu  $at, $zero, -0x1
/* 0144 */ beql   $a0, $at, .L16C
/* 0148 */ lw     $t8, 0x44($sp)
/* 014C */ lw     $t9, GOT_func_800147EC($gp)
/* 0150 */ sw     $v1, 0x4C($sp)
/* 0154 */ jalr   $t9
/* 0158 */ nop
/* 015C */ lw     $gp, 0x28($sp)
/* 0160 */ beqz   $v0, .L248
/* 0164 */ lw     $v1, 0x4C($sp)
/* 0168 */ lw     $t8, 0x44($sp)
.L16C:
/* 016C */ lw     $t9, GOT_func_80031238($gp)
/* 0170 */ addiu  $a0, $zero, 0x38
/* 0174 */ lwc1   $f4, 0x8($t8)
/* 0178 */ sw     $v1, 0x4C($sp)
/* 017C */ lw     $a1, 0x50($sp)
/* 0180 */ addiu  $a2, $sp, 0x48
/* 0184 */ jalr   $t9
/* 0188 */ swc1   $f4, 0x48($sp)
/* 018C */ lw     $t9, 0x44($sp)
/* 0190 */ addiu  $at, $zero, -0x1
/* 0194 */ lw     $gp, 0x28($sp)
/* 0198 */ lwc1   $f6, 0x8($t9)
/* 019C */ lw     $v1, 0x4C($sp)
/* 01A0 */ swc1   $f6, 0x48($sp)
/* 01A4 */ lw     $t0, 0xC($t9)
/* 01A8 */ beql   $t0, $at, .L24C
/* 01AC */ lw     $ra, 0x2C($sp)
/* 01B0 */ lw     $a0, 0x8($v1)
/* 01B4 */ bnez   $a0, .L20C
/* 01B8 */ nop
/* 01BC */ beql   $v0, $zero, .L24C
/* 01C0 */ lw     $ra, 0x2C($sp)
/* 01C4 */ lbu    $t1, 0x13($v1)
/* 01C8 */ beql   $t1, $zero, .L24C
/* 01CC */ lw     $ra, 0x2C($sp)
/* 01D0 */ lw     $t2, GOT_D_8008C9A4($gp)
/* 01D4 */ sw     $zero, 0x10($sp)
/* 01D8 */ sw     $zero, 0x14($sp)
/* 01DC */ lw     $t2, 0x0($t2)
/* 01E0 */ sw     $zero, 0x18($sp)
/* 01E4 */ lw     $a0, 0x50($sp)
/* 01E8 */ lw     $t3, 0x0($t2)
/* 01EC */ andi   $a1, $t0, 0xFFFF
/* 01F0 */ addiu  $a2, $zero, 0x7F
/* 01F4 */ lw     $t9, 0xC($t3)  # D_8008C9A4[2]
/* 01F8 */ addiu  $a3, $v1, 0x8
/* 01FC */ jalr   $t9
/* 0200 */ nop
/* 0204 */ b      .L248
/* 0208 */ lw     $gp, 0x28($sp)
.L20C:
/* 020C */ bnel   $v0, $zero, .L24C
/* 0210 */ lw     $ra, 0x2C($sp)
/* 0214 */ lbu    $t4, 0x13($v1)
/* 0218 */ beql   $t4, $zero, .L24C
/* 021C */ lw     $ra, 0x2C($sp)
/* 0220 */ lw     $t5, GOT_D_8008C9A4($gp)
/* 0224 */ sw     $v1, 0x4C($sp)
/* 0228 */ lw     $t5, 0x0($t5)
/* 022C */ lw     $t7, 0x0($t5)
/* 0230 */ lw     $t9, 0x1C($t7)  # D_8008C9A4[6]
/* 0234 */ jalr   $t9
/* 0238 */ nop
/* 023C */ lw     $v1, 0x4C($sp)
/* 0240 */ lw     $gp, 0x28($sp)
/* 0244 */ sw     $zero, 0x8($v1)
.L248:
/* 0248 */ lw     $ra, 0x2C($sp)
.L24C:
/* 024C */ addiu  $sp, $sp, 0x50
/* 0250 */ jr     $ra
/* 0254 */ nop

# export 2
glabel DR_Light_update
/* 0258 */ sw     $a0, 0x0($sp)
/* 025C */ jr     $ra
/* 0260 */ nop

# export 3
glabel DR_Light_print
/* 0264 */ lui    $gp, 0x0
/* 0268 */ ori    $gp, $gp, 0x0
/* 026C */ nop
/* 0270 */ addiu  $sp, $sp, -0x88
/* 0274 */ sw     $s0, 0x20($sp)
/* 0278 */ or     $s0, $a0, $zero
/* 027C */ sw     $ra, 0x2C($sp)
/* 0280 */ sw     $gp, 0x28($sp)
/* 0284 */ sw     $s1, 0x24($sp)
/* 0288 */ lb     $t6, 0x9F($sp)
/* 028C */ lw     $s1, 0xB8($s0)
/* 0290 */ lw     $v0, 0x4C($s0)
/* 0294 */ bnel   $t6, $zero, .L2A8
/* 0298 */ lh     $t7, 0x1C($v0)
/* 029C */ b      .L53C
/* 02A0 */ sh     $zero, 0x10($s1)
/* 02A4 */ lh     $t7, 0x1C($v0)
.L2A8:
/* 02A8 */ or     $a0, $s0, $zero
/* 02AC */ lw     $t8, 0x98($sp)
/* 02B0 */ bnez   $t7, .L2D8
/* 02B4 */ lui    $at, 0x3F80
/* 02B8 */ lw     $t9, GOT_func_80035000($gp)
/* 02BC */ mtc1   $at, $f4
/* 02C0 */ sw     $t8, 0x10($sp)
/* 02C4 */ sw     $v0, 0x34($sp)
/* 02C8 */ jalr   $t9
/* 02CC */ swc1   $f4, 0x14($sp)
/* 02D0 */ lw     $gp, 0x28($sp)
/* 02D4 */ lw     $v0, 0x34($sp)
.L2D8:
/* 02D8 */ lh     $a0, 0x20($v0)
/* 02DC */ addiu  $at, $zero, -0x1
/* 02E0 */ beql   $a0, $at, .L300
/* 02E4 */ lw     $a0, 0x18($s1)
/* 02E8 */ lw     $t9, GOT_func_800147EC($gp)
/* 02EC */ jalr   $t9
/* 02F0 */ nop
/* 02F4 */ bnez   $v0, .L53C
/* 02F8 */ lw     $gp, 0x28($sp)
/* 02FC */ lw     $a0, 0x18($s1)
.L300:
/* 0300 */ addiu  $at, $zero, -0x1
/* 0304 */ beql   $a0, $at, .L324
/* 0308 */ lbu    $t9, 0x13($s1)
/* 030C */ lw     $t9, GOT_func_800147EC($gp)
/* 0310 */ jalr   $t9
/* 0314 */ nop
/* 0318 */ beqz   $v0, .L53C
/* 031C */ lw     $gp, 0x28($sp)
/* 0320 */ lbu    $t9, 0x13($s1)
.L324:
/* 0324 */ addiu  $a3, $sp, 0x74
/* 0328 */ addiu  $t0, $sp, 0x70
/* 032C */ beqz   $t9, .L53C
/* 0330 */ addiu  $t1, $sp, 0x6C
/* 0334 */ lw     $at, GOT_D_80092A70($gp)
/* 0338 */ lwc1   $f10, 0x14($s0)
/* 033C */ lwc1   $f6, 0xC($s0)
/* 0340 */ lwc1   $f8, 0x0($at)
/* 0344 */ lw     $at, GOT_D_80092A74($gp)
/* 0348 */ lwc1   $f14, 0x10($s0)
/* 034C */ sub.s  $f12, $f6, $f8
/* 0350 */ lwc1   $f16, 0x0($at)
/* 0354 */ lw     $t9, GOT_func_80002D14($gp)
/* 0358 */ sw     $t1, 0x14($sp)
/* 035C */ sub.s  $f0, $f10, $f16
/* 0360 */ swc1   $f12, 0x80($sp)
/* 0364 */ sw     $t0, 0x10($sp)
/* 0368 */ swc1   $f14, 0x7C($sp)
/* 036C */ mfc1   $a2, $f0
/* 0370 */ jalr   $t9
/* 0374 */ swc1   $f0, 0x78($sp)
/* 0378 */ lw     $gp, 0x28($sp)
/* 037C */ addiu  $t2, $sp, 0x58
/* 0380 */ sw     $t2, 0x10($sp)
/* 0384 */ lw     $t9, GOT_func_80002E94($gp)
/* 0388 */ lwc1   $f12, 0x74($sp)
/* 038C */ lwc1   $f14, 0x70($sp)
/* 0390 */ lw     $a2, 0x6C($sp)
/* 0394 */ addiu  $a3, $sp, 0x5C
/* 0398 */ jalr   $t9
/* 039C */ sw     $zero, 0x14($sp)
/* 03A0 */ lw     $gp, 0x28($sp)
/* 03A4 */ lw     $a0, 0x5C($sp)
/* 03A8 */ lw     $a1, 0x58($sp)
/* 03AC */ lw     $t9, GOT_func_8005DD4C($gp)
/* 03B0 */ or     $a2, $s0, $zero
/* 03B4 */ jalr   $t9
/* 03B8 */ nop
/* 03BC */ lw     $gp, 0x28($sp)
/* 03C0 */ sw     $v0, 0x50($sp)
/* 03C4 */ lw     $a2, 0x14($s0)
/* 03C8 */ lw     $t9, GOT_func_800036A4($gp)
/* 03CC */ lwc1   $f14, 0x10($s0)
/* 03D0 */ lwc1   $f12, 0xC($s0)
/* 03D4 */ addiu  $t3, $sp, 0x64
/* 03D8 */ addiu  $t4, $sp, 0x60
/* 03DC */ sw     $t4, 0x14($sp)
/* 03E0 */ sw     $t3, 0x10($sp)
/* 03E4 */ jalr   $t9
/* 03E8 */ addiu  $a3, $sp, 0x68
/* 03EC */ lui    $at, 0x41A0
/* 03F0 */ mtc1   $at, $f0
/* 03F4 */ lwc1   $f18, 0x68($sp)
/* 03F8 */ lwc1   $f6, 0x64($sp)
/* 03FC */ lwc1   $f10, 0x60($sp)
/* 0400 */ mul.s  $f4, $f18, $f0
/* 0404 */ lwc1   $f2, 0x78($sp)
/* 0408 */ lw     $gp, 0x28($sp)
/* 040C */ mul.s  $f8, $f6, $f0
/* 0410 */ lwc1   $f12, 0x80($sp)
/* 0414 */ lw     $t9, GOT_func_80002D14($gp)
/* 0418 */ mul.s  $f16, $f10, $f0
/* 041C */ lwc1   $f14, 0x7C($sp)
/* 0420 */ addiu  $t5, $sp, 0x70
/* 0424 */ addiu  $t6, $sp, 0x6C
/* 0428 */ sw     $t6, 0x14($sp)
/* 042C */ sw     $t5, 0x10($sp)
/* 0430 */ addiu  $a3, $sp, 0x74
/* 0434 */ add.s  $f2, $f2, $f16
/* 0438 */ add.s  $f12, $f12, $f4
/* 043C */ mfc1   $a2, $f2
/* 0440 */ jalr   $t9
/* 0444 */ add.s  $f14, $f14, $f8
/* 0448 */ lw     $gp, 0x28($sp)
/* 044C */ addiu  $t7, $sp, 0x54
/* 0450 */ sw     $t7, 0x14($sp)
/* 0454 */ lw     $t9, GOT_func_80002E94($gp)
/* 0458 */ lwc1   $f12, 0x74($sp)
/* 045C */ lwc1   $f14, 0x70($sp)
/* 0460 */ lw     $a2, 0x6C($sp)
/* 0464 */ or     $a3, $zero, $zero
/* 0468 */ jalr   $t9
/* 046C */ sw     $zero, 0x10($sp)
/* 0470 */ lh     $v0, 0x10($s1)
/* 0474 */ lw     $gp, 0x28($sp)
/* 0478 */ blez   $v0, .L494
/* 047C */ nop
/* 0480 */ lw     $t8, GOT_D_8008C950($gp)
/* 0484 */ lbu    $t8, 0x0($t8)
/* 0488 */ subu   $t9, $v0, $t8
/* 048C */ b      .L53C
/* 0490 */ sh     $t9, 0x10($s1)
.L494:
/* 0494 */ lw     $t9, GOT_func_8005DE94($gp)
/* 0498 */ lw     $a0, 0x5C($sp)
/* 049C */ lw     $a1, 0x58($sp)
/* 04A0 */ jalr   $t9
/* 04A4 */ nop
/* 04A8 */ beqz   $v0, .L51C
/* 04AC */ lw     $gp, 0x28($sp)
/* 04B0 */ lw     $v0, 0x54($sp)
/* 04B4 */ lw     $t0, 0x50($sp)
/* 04B8 */ blez   $v0, .L51C
/* 04BC */ slt    $at, $v0, $t0
/* 04C0 */ beqz   $at, .L51C
/* 04C4 */ nop
/* 04C8 */ mtc1   $zero, $f0
/* 04CC */ lw     $t3, GOT_D_8008C9C4($gp)
/* 04D0 */ addiu  $t2, $zero, -0x1
/* 04D4 */ swc1   $f0, 0x44($sp)
/* 04D8 */ swc1   $f0, 0x48($sp)
/* 04DC */ swc1   $f0, 0x4C($sp)
/* 04E0 */ lwc1   $f18, 0xC($s1)
/* 04E4 */ lw     $t3, 0x0($t3)
/* 04E8 */ or     $a0, $s0, $zero
/* 04EC */ swc1   $f18, 0x40($sp)
/* 04F0 */ lw     $t1, 0x4($s1)
/* 04F4 */ addiu  $a2, $sp, 0x38
/* 04F8 */ addiu  $a3, $zero, 0x12
/* 04FC */ lw     $a1, 0x0($t1)
/* 0500 */ sw     $zero, 0x14($sp)
/* 0504 */ sw     $t2, 0x10($sp)
/* 0508 */ lw     $t4, 0x0($t3)
/* 050C */ lw     $t9, 0x8($t4)  # D_8008C9C4[1]
/* 0510 */ jalr   $t9
/* 0514 */ nop
/* 0518 */ lw     $gp, 0x28($sp)
.L51C:
/* 051C */ lw     $t9, GOT_func_800155C4($gp)
/* 0520 */ addiu  $a0, $zero, -0xA
/* 0524 */ addiu  $a1, $zero, 0xA
/* 0528 */ jalr   $t9
/* 052C */ nop
/* 0530 */ lw     $gp, 0x28($sp)
/* 0534 */ addiu  $t5, $v0, 0x3C
/* 0538 */ sh     $t5, 0x10($s1)
.L53C:
/* 053C */ lw     $ra, 0x2C($sp)
/* 0540 */ lw     $s0, 0x20($sp)
/* 0544 */ lw     $s1, 0x24($sp)
/* 0548 */ jr     $ra
/* 054C */ addiu  $sp, $sp, 0x88

# export 4
glabel DR_Light_free
/* 0550 */ lui    $gp, 0x0
/* 0554 */ ori    $gp, $gp, 0x0
/* 0558 */ nop
/* 055C */ addiu  $sp, $sp, -0x28
/* 0560 */ sw     $ra, 0x1C($sp)
/* 0564 */ sw     $gp, 0x18($sp)
/* 0568 */ sw     $a0, 0x28($sp)
/* 056C */ sw     $a1, 0x2C($sp)
/* 0570 */ lw     $t6, 0x28($sp)
/* 0574 */ lw     $v0, 0xB8($t6)
/* 0578 */ lw     $a2, 0x8($v0)
/* 057C */ beql   $a2, $zero, .L5B0
/* 0580 */ lw     $t0, 0x2C($sp)
/* 0584 */ lw     $t7, GOT_D_8008C9A4($gp)
/* 0588 */ sw     $v0, 0x24($sp)
/* 058C */ or     $a0, $a2, $zero
/* 0590 */ lw     $t7, 0x0($t7)
/* 0594 */ lw     $t8, 0x0($t7)
/* 0598 */ lw     $t9, 0x1C($t8)  # D_8008C9A4[6]
/* 059C */ jalr   $t9
/* 05A0 */ nop
/* 05A4 */ lw     $gp, 0x18($sp)
/* 05A8 */ lw     $v0, 0x24($sp)
/* 05AC */ lw     $t0, 0x2C($sp)
.L5B0:
/* 05B0 */ bnez   $t0, .L5D4
/* 05B4 */ nop
/* 05B8 */ lw     $a0, 0x0($v0)
/* 05BC */ beqz   $a0, .L5D4
/* 05C0 */ nop
/* 05C4 */ lw     $t9, GOT_func_80022338($gp)
/* 05C8 */ jalr   $t9
/* 05CC */ nop
/* 05D0 */ lw     $gp, 0x18($sp)
.L5D4:
/* 05D4 */ lw     $t1, GOT_D_8008C9B4($gp)
/* 05D8 */ lw     $a0, 0x28($sp)
/* 05DC */ lw     $t1, 0x0($t1)
/* 05E0 */ lw     $t2, 0x0($t1)
/* 05E4 */ lw     $t9, 0x18($t2)  # D_8008C9B4[5]
/* 05E8 */ jalr   $t9
/* 05EC */ nop
/* 05F0 */ lw     $gp, 0x18($sp)
/* 05F4 */ lw     $ra, 0x1C($sp)
/* 05F8 */ addiu  $sp, $sp, 0x28
/* 05FC */ jr     $ra
/* 0600 */ nop

# export 5
glabel DR_Light_getModelFlags
/* 0604 */ sw     $a0, 0x0($sp)
/* 0608 */ addiu  $v0, $zero, 0x1
/* 060C */ jr     $ra
/* 0610 */ nop

# export 6
glabel DR_Light_getStateSize
/* 0614 */ sw     $a0, 0x0($sp)
/* 0618 */ sw     $a1, 0x4($sp)
/* 061C */ addiu  $v0, $zero, 0x1C
/* 0620 */ jr     $ra
/* 0624 */ nop
/* 0628 */ nop
/* 062C */ nop

dll_data
data_0:
    .word 0x000001F7
    .word 0x0000008C
    .word 0x42AA0000  # 85f
    .word 0x000001D3
    .word 0x0000008D
    .word 0x0000005C
    .word 0x42AA0000  # 85f
    .word 0x000001D3
    .word 0x000001F8
    .word 0xFFFFFFFF
    .word 0x42AA0000  # 85f
    .word 0xFFFFFFFF
    .word 0x0000012D
    .word 0x00000187
    .word 0x42C80000  # 100f
    .word 0xFFFFFFFF
    .word 0x0000067F
    .word 0x0000023E
    .word 0x42C80000  # 100f
    .word 0xFFFFFFFF
    .word 0x00000680
    .word 0x0000023F
    .word 0x42C80000  # 100f
    .word 0xFFFFFFFF
    .word 0x00000686
    .word 0x000001DF
    .word 0x42C80000  # 100f
    .word 0x00000612
