# DLL 738 (id 0x8211): DR_Creator (objects: DR_Creator)
# text 0x7B0, rodata 0x80, data 0x20, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DR_Creator_ctor
dll_dtor   DR_Creator_dtor
dll_export DR_Creator_setup  # 0
dll_export DR_Creator_control  # 1
dll_export DR_Creator_update  # 2
dll_export DR_Creator_print  # 3
dll_export DR_Creator_free  # 4
dll_export DR_Creator_getModelFlags  # 5
dll_export DR_Creator_getStateSize  # 6
dll_header_end

dll_got
got_import func_800155C4, 0x10
got_import D_8008C9C4, 0x14
got_import D_8008C950, 0x18
got_import func_800147EC, 0x1C
got_import func_80060B20, 0x20
got_import func_800311E4, 0x24
got_import D_8008C9A4, 0x28
got_import func_800233F4, 0x2C
got_import func_800213EC, 0x30
got_import D_8008C9A8, 0x34
dll_gp_relocs
    .word DR_Creator_setup
    .word DR_Creator_control
dll_data_relocs
dll_got_end

dll_text

glabel DR_Creator_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DR_Creator_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DR_Creator_setup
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
/* 0040 */ lb     $t6, 0x1E($a2)
/* 0044 */ lw     $v1, 0xB8($a3)
/* 0048 */ or     $a0, $zero, $zero
/* 004C */ sll    $t7, $t6, 8
/* 0050 */ sh     $t7, 0x0($a3)
/* 0054 */ lh     $t8, 0x18($a2)
/* 0058 */ sh     $t8, 0x4($v1)
/* 005C */ lh     $t9, 0x1C($a2)
/* 0060 */ sh     $t9, 0x6($v1)
/* 0064 */ lw     $t9, GOT_func_800155C4($gp)
/* 0068 */ lh     $a1, 0x6($v1)
/* 006C */ sw     $a2, 0x2C($sp)
/* 0070 */ jalr   $t9
/* 0074 */ sw     $v1, 0x24($sp)
/* 0078 */ lw     $v1, 0x24($sp)
/* 007C */ lw     $a2, 0x2C($sp)
/* 0080 */ lw     $gp, 0x18($sp)
/* 0084 */ sh     $v0, 0x8($v1)
/* 0088 */ lb     $t0, 0x1F($a2)
/* 008C */ sh     $t0, 0xA($v1)
/* 0090 */ lbu    $t1, 0x20($a2)
/* 0094 */ sw     $t1, 0x0($v1)
/* 0098 */ lw     $ra, 0x1C($sp)
/* 009C */ jr     $ra
/* 00A0 */ addiu  $sp, $sp, 0x28

# export 1
glabel DR_Creator_control
/* 00A4 */ lui    $gp, 0x0
/* 00A8 */ ori    $gp, $gp, 0x0
/* 00AC */ nop
/* 00B0 */ addiu  $sp, $sp, -0x58
/* 00B4 */ sw     $s1, 0x2C($sp)
/* 00B8 */ or     $s1, $a0, $zero
/* 00BC */ sw     $ra, 0x34($sp)
/* 00C0 */ sw     $gp, 0x30($sp)
/* 00C4 */ sw     $s0, 0x28($sp)
/* 00C8 */ lw     $v0, 0x4C($s1)
/* 00CC */ lw     $s0, 0xB8($s1)
/* 00D0 */ addiu  $at, $zero, 0x1
/* 00D4 */ lh     $v1, 0x1A($v0)
/* 00D8 */ beql   $v1, $zero, .LFC
/* 00DC */ lh     $t6, 0x10($s0)
/* 00E0 */ beq    $v1, $at, .L3AC
/* 00E4 */ addiu  $at, $zero, 0x2
/* 00E8 */ beq    $v1, $at, .L5A8
/* 00EC */ nop
/* 00F0 */ b      .L73C
/* 00F4 */ lw     $ra, 0x34($sp)
/* 00F8 */ lh     $t6, 0x10($s0)
.LFC:
/* 00FC */ beqz   $t6, .L160
/* 0100 */ nop
/* 0104 */ lw     $t8, GOT_D_8008C9C4($gp)
/* 0108 */ lw     $a0, 0x14($s0)
/* 010C */ addiu  $t7, $zero, -0x1
/* 0110 */ lw     $t8, 0x0($t8)
/* 0114 */ sw     $t7, 0x10($sp)
/* 0118 */ sw     $zero, 0x14($sp)
/* 011C */ lw     $t9, 0x0($t8)
/* 0120 */ addiu  $a1, $zero, 0x681
/* 0124 */ or     $a2, $zero, $zero
/* 0128 */ lw     $t9, 0x8($t9)  # D_8008C9C4[1]
/* 012C */ addiu  $a3, $zero, 0x2
/* 0130 */ jalr   $t9
/* 0134 */ nop
/* 0138 */ lw     $gp, 0x30($sp)
/* 013C */ lh     $t0, 0x10($s0)
/* 0140 */ lw     $t1, GOT_D_8008C950($gp)
/* 0144 */ lbu    $t1, 0x0($t1)
/* 0148 */ subu   $t2, $t0, $t1
/* 014C */ sh     $t2, 0x10($s0)
/* 0150 */ lh     $t3, 0x10($s0)
/* 0154 */ bgez   $t3, .L160
/* 0158 */ nop
/* 015C */ sh     $zero, 0x10($s0)
.L160:
/* 0160 */ lw     $t9, GOT_func_800147EC($gp)
/* 0164 */ lh     $a0, 0x4($s0)
/* 0168 */ jalr   $t9
/* 016C */ nop
/* 0170 */ beqz   $v0, .L188
/* 0174 */ lw     $gp, 0x30($sp)
/* 0178 */ lh     $t4, 0x4($s0)
/* 017C */ addiu  $v1, $zero, -0x1
/* 0180 */ bnel   $v1, $t4, .L73C
/* 0184 */ lw     $ra, 0x34($sp)
.L188:
/* 0188 */ lw     $t6, GOT_D_8008C950($gp)
/* 018C */ lh     $t5, 0x8($s0)
/* 0190 */ lw     $a0, GOT_ro($gp)
/* 0194 */ lbu    $t6, 0x0($t6)
/* 0198 */ addiu  $a0, $a0, %lo(ro_8)
/* 019C */ subu   $t7, $t5, $t6
/* 01A0 */ sh     $t7, 0x8($s0)
/* 01A4 */ lw     $t9, GOT_func_80060B20($gp)
/* 01A8 */ lh     $a1, 0x8($s0)
/* 01AC */ jalr   $t9
/* 01B0 */ nop
/* 01B4 */ lh     $t8, 0x8($s0)
/* 01B8 */ lw     $gp, 0x30($sp)
/* 01BC */ bgtzl  $t8, .L73C
/* 01C0 */ lw     $ra, 0x34($sp)
/* 01C4 */ lw     $t9, GOT_func_800311E4($gp)
/* 01C8 */ addiu  $a0, $zero, 0x4
/* 01CC */ addiu  $a1, $sp, 0x40
/* 01D0 */ jalr   $t9
/* 01D4 */ nop
/* 01D8 */ lw     $t9, 0x40($sp)
/* 01DC */ lw     $gp, 0x30($sp)
/* 01E0 */ slti   $at, $t9, 0x15
/* 01E4 */ beql   $at, $zero, .L73C
/* 01E8 */ lw     $ra, 0x34($sp)
/* 01EC */ lw     $t0, GOT_D_8008C9A4($gp)
/* 01F0 */ sw     $zero, 0x10($sp)
/* 01F4 */ sw     $zero, 0x14($sp)
/* 01F8 */ lw     $t0, 0x0($t0)
/* 01FC */ sw     $zero, 0x18($sp)
/* 0200 */ or     $a0, $s1, $zero
/* 0204 */ lw     $t1, 0x0($t0)
/* 0208 */ addiu  $a1, $zero, 0x985
/* 020C */ addiu  $a2, $zero, 0x7F
/* 0210 */ lw     $t9, 0xC($t1)  # D_8008C9A4[2]
/* 0214 */ or     $a3, $zero, $zero
/* 0218 */ jalr   $t9
/* 021C */ nop
/* 0220 */ lw     $gp, 0x30($sp)
/* 0224 */ addiu  $a0, $zero, 0x24
/* 0228 */ addiu  $a1, $zero, 0x43E
/* 022C */ lw     $t9, GOT_func_800233F4($gp)
/* 0230 */ jalr   $t9
/* 0234 */ nop
/* 0238 */ lw     $gp, 0x30($sp)
/* 023C */ sw     $v0, 0x4C($sp)
/* 0240 */ addiu  $a0, $zero, -0x7F
/* 0244 */ lw     $t9, GOT_func_800155C4($gp)
/* 0248 */ addiu  $a1, $zero, 0x7E
/* 024C */ jalr   $t9
/* 0250 */ nop
/* 0254 */ lw     $t2, 0x4C($sp)
/* 0258 */ lw     $gp, 0x30($sp)
/* 025C */ addiu  $a0, $zero, -0x1E
/* 0260 */ sb     $v0, 0x18($t2)
/* 0264 */ lw     $t9, GOT_func_800155C4($gp)
/* 0268 */ addiu  $a1, $zero, 0x1E
/* 026C */ jalr   $t9
/* 0270 */ nop
/* 0274 */ mtc1   $v0, $f4
/* 0278 */ lwc1   $f8, 0xC($s1)
/* 027C */ lw     $v1, 0x4C($sp)
/* 0280 */ cvt.s.w $f6, $f4
/* 0284 */ lw     $gp, 0x30($sp)
/* 0288 */ addiu  $a0, $zero, -0x1E
/* 028C */ addiu  $a1, $zero, 0x1E
/* 0290 */ add.s  $f10, $f6, $f8
/* 0294 */ swc1   $f10, 0x8($v1)
/* 0298 */ lwc1   $f16, 0x10($s1)
/* 029C */ swc1   $f16, 0xC($v1)
/* 02A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 02A4 */ jalr   $t9
/* 02A8 */ nop
/* 02AC */ mtc1   $v0, $f18
/* 02B0 */ lwc1   $f6, 0x14($s1)
/* 02B4 */ lw     $a0, 0x4C($sp)
/* 02B8 */ cvt.s.w $f4, $f18
/* 02BC */ lw     $gp, 0x30($sp)
/* 02C0 */ addiu  $t3, $zero, 0xBB8
/* 02C4 */ addiu  $t4, $zero, 0x14
/* 02C8 */ addiu  $t5, $zero, 0x5
/* 02CC */ sh     $t3, 0x1A($a0)
/* 02D0 */ add.s  $f8, $f4, $f6
/* 02D4 */ sh     $t4, 0x1C($a0)
/* 02D8 */ sb     $t5, 0x19($a0)
/* 02DC */ addiu  $a1, $zero, 0x5
/* 02E0 */ swc1   $f8, 0x10($a0)
/* 02E4 */ lw     $t9, GOT_func_800213EC($gp)
/* 02E8 */ lw     $t6, 0x30($s1)
/* 02EC */ lb     $a2, 0xAC($s1)
/* 02F0 */ addiu  $a3, $zero, -0x1
/* 02F4 */ jalr   $t9
/* 02F8 */ sw     $t6, 0x10($sp)
/* 02FC */ beqz   $v0, .L324
/* 0300 */ lw     $gp, 0x30($sp)
/* 0304 */ lw     $t8, GOT_data($gp)
/* 0308 */ addiu  $t7, $zero, 0x78
/* 030C */ sw     $v0, 0x14($s0)
/* 0310 */ sh     $t7, 0x10($s0)
/* 0314 */ lw     $t8, %lo(data_10)($t8)
/* 0318 */ lw     $at, GOT_data($gp)
/* 031C */ addiu  $t0, $t8, 0x1
/* 0320 */ sw     $t0, %lo(data_10)($at)
.L324:
/* 0324 */ lw     $t9, GOT_func_800147EC($gp)
/* 0328 */ addiu  $a0, $zero, 0x789
/* 032C */ jalr   $t9
/* 0330 */ nop
/* 0334 */ lw     $gp, 0x30($sp)
/* 0338 */ or     $s1, $v0, $zero
/* 033C */ or     $a0, $zero, $zero
/* 0340 */ lw     $t9, GOT_func_800155C4($gp)
/* 0344 */ lh     $a1, 0xA($s0)
/* 0348 */ jalr   $t9
/* 034C */ nop
/* 0350 */ lh     $t1, 0x6($s0)
/* 0354 */ addiu  $v1, $zero, 0x3
/* 0358 */ subu   $t9, $v1, $s1
/* 035C */ multu  $t1, $t9
/* 0360 */ lw     $gp, 0x30($sp)
/* 0364 */ mflo   $t2
/* 0368 */ nop
/* 036C */ nop
/* 0370 */ div    $zero, $t2, $v1
/* 0374 */ mflo   $t3
/* 0378 */ addu   $t4, $v0, $t3
/* 037C */ bnez   $v1, .L388
/* 0380 */ nop
/* 0384 */ break  7
.L388:
/* 0388 */ addiu  $at, $zero, -0x1
/* 038C */ bne    $v1, $at, .L3A0
/* 0390 */ lui    $at, 0x8000
/* 0394 */ bne    $t2, $at, .L3A0
/* 0398 */ nop
/* 039C */ break  6
.L3A0:
/* 03A0 */ sh     $t4, 0x8($s0)
/* 03A4 */ b      .L73C
/* 03A8 */ lw     $ra, 0x34($sp)
.L3AC:
/* 03AC */ lw     $t9, GOT_func_800147EC($gp)
/* 03B0 */ lh     $a0, 0x4($s0)
/* 03B4 */ jalr   $t9
/* 03B8 */ nop
/* 03BC */ sltiu  $at, $v0, 0x28
/* 03C0 */ bnez   $at, .L3D8
/* 03C4 */ lw     $gp, 0x30($sp)
/* 03C8 */ lh     $t5, 0x4($s0)
/* 03CC */ addiu  $v1, $zero, -0x1
/* 03D0 */ bnel   $v1, $t5, .L73C
/* 03D4 */ lw     $ra, 0x34($sp)
.L3D8:
/* 03D8 */ lw     $t7, GOT_D_8008C950($gp)
/* 03DC */ lh     $t6, 0x8($s0)
/* 03E0 */ lw     $a0, GOT_ro($gp)
/* 03E4 */ lbu    $t7, 0x0($t7)
/* 03E8 */ addiu  $a0, $a0, %lo(ro_14)
/* 03EC */ subu   $t8, $t6, $t7
/* 03F0 */ sh     $t8, 0x8($s0)
/* 03F4 */ lw     $t9, GOT_func_80060B20($gp)
/* 03F8 */ lh     $a1, 0x8($s0)
/* 03FC */ jalr   $t9
/* 0400 */ nop
/* 0404 */ lh     $t0, 0x8($s0)
/* 0408 */ lw     $gp, 0x30($sp)
/* 040C */ bgtzl  $t0, .L73C
/* 0410 */ lw     $ra, 0x34($sp)
/* 0414 */ lw     $t9, GOT_func_800311E4($gp)
/* 0418 */ addiu  $a0, $zero, 0x4
/* 041C */ addiu  $a1, $sp, 0x40
/* 0420 */ jalr   $t9
/* 0424 */ nop
/* 0428 */ lw     $t1, 0x40($sp)
/* 042C */ lw     $gp, 0x30($sp)
/* 0430 */ slti   $at, $t1, 0xB
/* 0434 */ beql   $at, $zero, .L73C
/* 0438 */ lw     $ra, 0x34($sp)
/* 043C */ lw     $t9, GOT_func_800147EC($gp)
/* 0440 */ lh     $a0, 0x4($s0)
/* 0444 */ jalr   $t9
/* 0448 */ nop
/* 044C */ slti   $at, $v0, 0x29
/* 0450 */ lw     $gp, 0x30($sp)
/* 0454 */ beqz   $at, .L738
/* 0458 */ sw     $v0, 0x40($sp)
/* 045C */ lw     $t9, 0x0($s0)
/* 0460 */ lw     $t3, GOT_D_8008C9A8($gp)
/* 0464 */ addiu  $a0, $s1, 0xC
/* 0468 */ sll    $t2, $t9, 4
/* 046C */ mtc1   $t2, $f10
/* 0470 */ lw     $t3, 0x0($t3)
/* 0474 */ cvt.s.w $f10, $f10
/* 0478 */ lw     $t4, 0x0($t3)
/* 047C */ lw     $t9, 0x14($t4)  # D_8008C9A8[4]
/* 0480 */ mfc1   $a1, $f10
/* 0484 */ jalr   $t9
/* 0488 */ nop
/* 048C */ mtc1   $zero, $f16
/* 0490 */ lw     $gp, 0x30($sp)
/* 0494 */ c.le.s $f16, $f0
/* 0498 */ nop
/* 049C */ bc1tl  .L73C
/* 04A0 */ lw     $ra, 0x34($sp)
/* 04A4 */ lw     $t9, GOT_func_800233F4($gp)
/* 04A8 */ addiu  $a0, $zero, 0x38
/* 04AC */ addiu  $a1, $zero, 0x4AC
/* 04B0 */ jalr   $t9
/* 04B4 */ nop
/* 04B8 */ lw     $gp, 0x30($sp)
/* 04BC */ sw     $v0, 0x48($sp)
/* 04C0 */ addiu  $a0, $zero, -0x7F
/* 04C4 */ lw     $t9, GOT_func_800155C4($gp)
/* 04C8 */ addiu  $a1, $zero, 0x7E
/* 04CC */ jalr   $t9
/* 04D0 */ nop
/* 04D4 */ lw     $t5, 0x48($sp)
/* 04D8 */ lw     $gp, 0x30($sp)
/* 04DC */ addiu  $a0, $zero, -0x1E
/* 04E0 */ sb     $v0, 0x2A($t5)
/* 04E4 */ lw     $t9, GOT_func_800155C4($gp)
/* 04E8 */ addiu  $a1, $zero, 0x1E
/* 04EC */ jalr   $t9
/* 04F0 */ nop
/* 04F4 */ mtc1   $v0, $f18
/* 04F8 */ lwc1   $f6, 0xC($s1)
/* 04FC */ lw     $v1, 0x48($sp)
/* 0500 */ cvt.s.w $f4, $f18
/* 0504 */ lw     $gp, 0x30($sp)
/* 0508 */ addiu  $a0, $zero, -0x1E
/* 050C */ addiu  $a1, $zero, 0x1E
/* 0510 */ add.s  $f8, $f4, $f6
/* 0514 */ swc1   $f8, 0x8($v1)
/* 0518 */ lwc1   $f10, 0x10($s1)
/* 051C */ swc1   $f10, 0xC($v1)
/* 0520 */ lw     $t9, GOT_func_800155C4($gp)
/* 0524 */ jalr   $t9
/* 0528 */ nop
/* 052C */ mtc1   $v0, $f16
/* 0530 */ lwc1   $f4, 0x14($s1)
/* 0534 */ lw     $a0, 0x48($sp)
/* 0538 */ cvt.s.w $f18, $f16
/* 053C */ lw     $gp, 0x30($sp)
/* 0540 */ addiu  $a1, $zero, 0x5
/* 0544 */ addiu  $a3, $zero, -0x1
/* 0548 */ add.s  $f6, $f18, $f4
/* 054C */ swc1   $f6, 0x10($a0)
/* 0550 */ lw     $t9, GOT_func_800213EC($gp)
/* 0554 */ lw     $t6, 0x30($s1)
/* 0558 */ lb     $a2, 0xAC($s1)
/* 055C */ jalr   $t9
/* 0560 */ sw     $t6, 0x10($sp)
/* 0564 */ beqz   $v0, .L580
/* 0568 */ lw     $gp, 0x30($sp)
/* 056C */ lw     $t7, GOT_data($gp)
/* 0570 */ lw     $at, GOT_data($gp)
/* 0574 */ lw     $t7, %lo(data_10)($t7)
/* 0578 */ addiu  $t8, $t7, 0x1
/* 057C */ sw     $t8, %lo(data_10)($at)
.L580:
/* 0580 */ lw     $t9, GOT_func_800155C4($gp)
/* 0584 */ or     $a0, $zero, $zero
/* 0588 */ lh     $a1, 0xA($s0)
/* 058C */ jalr   $t9
/* 0590 */ nop
/* 0594 */ lh     $t0, 0x6($s0)
/* 0598 */ lw     $gp, 0x30($sp)
/* 059C */ addu   $t1, $v0, $t0
/* 05A0 */ b      .L738
/* 05A4 */ sh     $t1, 0x8($s0)
.L5A8:
/* 05A8 */ lw     $t9, GOT_func_800147EC($gp)
/* 05AC */ lh     $a0, 0x4($s0)
/* 05B0 */ jalr   $t9
/* 05B4 */ nop
/* 05B8 */ beqz   $v0, .L738
/* 05BC */ lw     $gp, 0x30($sp)
/* 05C0 */ lw     $t3, GOT_D_8008C950($gp)
/* 05C4 */ lh     $t2, 0x8($s0)
/* 05C8 */ lw     $a0, GOT_ro($gp)
/* 05CC */ lbu    $t3, 0x0($t3)
/* 05D0 */ addiu  $a0, $a0, %lo(ro_58)
/* 05D4 */ subu   $t4, $t2, $t3
/* 05D8 */ sh     $t4, 0x8($s0)
/* 05DC */ lw     $t9, GOT_func_80060B20($gp)
/* 05E0 */ lh     $a1, 0x8($s0)
/* 05E4 */ jalr   $t9
/* 05E8 */ nop
/* 05EC */ lh     $t9, 0x8($s0)
/* 05F0 */ lw     $gp, 0x30($sp)
/* 05F4 */ bgtzl  $t9, .L73C
/* 05F8 */ lw     $ra, 0x34($sp)
/* 05FC */ lw     $t9, GOT_func_800233F4($gp)
/* 0600 */ addiu  $a0, $zero, 0x24
/* 0604 */ addiu  $a1, $zero, 0x4B4
/* 0608 */ jalr   $t9
/* 060C */ nop
/* 0610 */ lw     $gp, 0x30($sp)
/* 0614 */ sw     $v0, 0x4C($sp)
/* 0618 */ addiu  $t5, $zero, 0x1
/* 061C */ addiu  $t6, $zero, 0x2
/* 0620 */ sb     $t5, 0x5($v0)
/* 0624 */ sb     $t6, 0x4($v0)
/* 0628 */ lwc1   $f8, 0x10($s1)
/* 062C */ addiu  $v1, $zero, -0x1
/* 0630 */ or     $a0, $zero, $zero
/* 0634 */ swc1   $f8, 0xC($v0)
/* 0638 */ lwc1   $f10, 0xC($s1)
/* 063C */ addiu  $a1, $zero, 0x7F
/* 0640 */ swc1   $f10, 0x8($v0)
/* 0644 */ lwc1   $f16, 0x14($s1)
/* 0648 */ sh     $v1, 0x20($v0)
/* 064C */ sh     $v1, 0x1E($v0)
/* 0650 */ swc1   $f16, 0x10($v0)
/* 0654 */ lw     $t9, GOT_func_800155C4($gp)
/* 0658 */ jalr   $t9
/* 065C */ nop
/* 0660 */ lw     $t7, 0x4C($sp)
/* 0664 */ lw     $gp, 0x30($sp)
/* 0668 */ addiu  $a0, $zero, 0x320
/* 066C */ sb     $v0, 0x18($t7)
/* 0670 */ lw     $t9, GOT_func_800155C4($gp)
/* 0674 */ addiu  $a1, $zero, 0x3E8
/* 0678 */ jalr   $t9
/* 067C */ nop
/* 0680 */ lw     $a0, 0x4C($sp)
/* 0684 */ lw     $gp, 0x30($sp)
/* 0688 */ addiu  $a1, $zero, 0x5
/* 068C */ sh     $v0, 0x1A($a0)
/* 0690 */ lw     $t9, GOT_func_800213EC($gp)
/* 0694 */ lw     $t8, 0x30($s1)
/* 0698 */ lb     $a2, 0xAC($s1)
/* 069C */ addiu  $a3, $zero, -0x1
/* 06A0 */ jalr   $t9
/* 06A4 */ sw     $t8, 0x10($sp)
/* 06A8 */ lw     $gp, 0x30($sp)
/* 06AC */ sw     $v0, 0x44($sp)
/* 06B0 */ addiu  $a0, $zero, -0x32
/* 06B4 */ lw     $t9, GOT_func_800155C4($gp)
/* 06B8 */ addiu  $a1, $zero, 0x32
/* 06BC */ jalr   $t9
/* 06C0 */ nop
/* 06C4 */ lw     $gp, 0x30($sp)
/* 06C8 */ mtc1   $v0, $f18
/* 06CC */ lw     $s1, 0x44($sp)
/* 06D0 */ lw     $at, GOT_ro($gp)
/* 06D4 */ cvt.s.w $f4, $f18
/* 06D8 */ addiu  $a0, $zero, -0x32
/* 06DC */ lwc1   $f6, %lo(ro_78)($at)
/* 06E0 */ addiu  $a1, $zero, 0x32
/* 06E4 */ mul.s  $f8, $f4, $f6
/* 06E8 */ swc1   $f8, 0x24($s1)
/* 06EC */ lw     $t9, GOT_func_800155C4($gp)
/* 06F0 */ jalr   $t9
/* 06F4 */ nop
/* 06F8 */ lw     $gp, 0x30($sp)
/* 06FC */ mtc1   $v0, $f10
/* 0700 */ or     $a0, $zero, $zero
/* 0704 */ lw     $at, GOT_ro($gp)
/* 0708 */ cvt.s.w $f16, $f10
/* 070C */ lwc1   $f18, %lo(ro_7C)($at)
/* 0710 */ mul.s  $f4, $f16, $f18
/* 0714 */ swc1   $f4, 0x2C($s1)
/* 0718 */ lw     $t9, GOT_func_800155C4($gp)
/* 071C */ lh     $a1, 0xA($s0)
/* 0720 */ jalr   $t9
/* 0724 */ nop
/* 0728 */ lh     $t0, 0x6($s0)
/* 072C */ lw     $gp, 0x30($sp)
/* 0730 */ addu   $t1, $v0, $t0
/* 0734 */ sh     $t1, 0x8($s0)
.L738:
/* 0738 */ lw     $ra, 0x34($sp)
.L73C:
/* 073C */ lw     $s0, 0x28($sp)
/* 0740 */ lw     $s1, 0x2C($sp)
/* 0744 */ jr     $ra
/* 0748 */ addiu  $sp, $sp, 0x58

# export 2
glabel DR_Creator_update
/* 074C */ sw     $a0, 0x0($sp)
/* 0750 */ jr     $ra
/* 0754 */ nop

# export 3
glabel DR_Creator_print
/* 0758 */ sw     $a0, 0x0($sp)
/* 075C */ sw     $a1, 0x4($sp)
/* 0760 */ sw     $a2, 0x8($sp)
/* 0764 */ sw     $a3, 0xC($sp)
/* 0768 */ jr     $ra
/* 076C */ nop

# export 4
glabel DR_Creator_free
/* 0770 */ sw     $a0, 0x0($sp)
/* 0774 */ sw     $a1, 0x4($sp)
/* 0778 */ jr     $ra
/* 077C */ nop

# export 5
glabel DR_Creator_getModelFlags
/* 0780 */ sw     $a0, 0x0($sp)
/* 0784 */ or     $v0, $zero, $zero
/* 0788 */ jr     $ra
/* 078C */ nop

# export 6
glabel DR_Creator_getStateSize
/* 0790 */ sw     $a0, 0x0($sp)
/* 0794 */ sw     $a1, 0x4($sp)
/* 0798 */ addiu  $v0, $zero, 0x18
/* 079C */ jr     $ra
/* 07A0 */ nop
/* 07A4 */ nop
/* 07A8 */ nop
/* 07AC */ nop

dll_rodata
ro_0:
    .asciz " %i "
    .balign 4
ro_8:
    .asciz " Time %i "
    .balign 4
ro_14:
    .asciz " Time %i "
    .balign 4
    .asciz " Exceed Max "
    .balign 4
    .asciz " Killed Them All "
    .balign 4
    .asciz " Light Too CLose "
    .balign 4
ro_58:
    .asciz " Time %i "
    .balign 4
    .asciz "Creating The Boyo "
    .balign 4
ro_78:
    .word 0x3BA3D70A  # 0.005f
ro_7C:
    .word 0x3BA3D70A  # 0.005f

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_10:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
