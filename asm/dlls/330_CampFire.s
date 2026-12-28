# DLL 330 (id 0x8079): CampFire (objects: CampFire)
# text 0x680, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CampFire_ctor
dll_dtor   CampFire_dtor
dll_export CampFire_setup  # 0
dll_export CampFire_control  # 1
dll_export CampFire_update  # 2
dll_export CampFire_print  # 3
dll_export CampFire_free  # 4
dll_export CampFire_getModelFlags  # 5
dll_export CampFire_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import D_8008C9A4, 0x14
got_import func_80023914, 0x18
got_import func_80026128, 0x1C
got_import D_8008C9B8, 0x20
got_import dllLoad, 0x24
got_import dllFree, 0x28
got_import func_8001621C, 0x2C
got_import func_80022338, 0x30
got_import func_800233F4, 0x34
got_import func_800155C4, 0x38
got_import func_800213EC, 0x3C
got_import func_80035000, 0x40
got_import D_8008C9B4, 0x44
dll_gp_relocs
    .word CampFire_setup
    .word CampFire_control
    .word CampFire_print
    .word CampFire_free
dll_data_relocs
dll_got_end

dll_text

glabel CampFire_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CampFire_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CampFire_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x38
/* 0028 */ sw     $s0, 0x24($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $a2, 0x40($sp)
/* 003C */ lbu    $v0, 0x1A($a1)
/* 0040 */ lw     $v1, 0xB8($s0)
/* 0044 */ beql   $v0, $zero, .L7C
/* 0048 */ sw     $zero, 0xE0($s0)
/* 004C */ mtc1   $v0, $f4
/* 0050 */ lui    $at, 0x4F80
/* 0054 */ bgez   $v0, .L68
/* 0058 */ cvt.s.w $f6, $f4
/* 005C */ mtc1   $at, $f8
/* 0060 */ nop
/* 0064 */ add.s  $f6, $f6, $f8
.L68:
/* 0068 */ lw     $at, GOT_ro($gp)
/* 006C */ lwc1   $f10, %lo(ro_0)($at)
/* 0070 */ mul.s  $f16, $f6, $f10
/* 0074 */ swc1   $f16, 0x8($s0)
/* 0078 */ sw     $zero, 0xE0($s0)
.L7C:
/* 007C */ lw     $t9, GOT_func_800147EC($gp)
/* 0080 */ sw     $a1, 0x3C($sp)
/* 0084 */ sw     $v1, 0x30($sp)
/* 0088 */ jalr   $t9
/* 008C */ addiu  $a0, $zero, 0x8C
/* 0090 */ lw     $gp, 0x28($sp)
/* 0094 */ lw     $v1, 0x30($sp)
/* 0098 */ beqz   $v0, .LAC
/* 009C */ lw     $a1, 0x3C($sp)
/* 00A0 */ lbu    $t6, 0x9($v1)
/* 00A4 */ ori    $t7, $t6, 0x1
/* 00A8 */ sb     $t7, 0x9($v1)
.LAC:
/* 00AC */ lh     $t8, 0x18($a1)
/* 00B0 */ addiu  $at, $zero, -0x1
/* 00B4 */ sh     $t8, 0x4($v1)
/* 00B8 */ lh     $a0, 0x4($v1)
/* 00BC */ beql   $a0, $at, .LF8
/* 00C0 */ lbu    $t1, 0x1B($a1)
/* 00C4 */ lw     $t9, GOT_func_800147EC($gp)
/* 00C8 */ sw     $v1, 0x30($sp)
/* 00CC */ sw     $a1, 0x3C($sp)
/* 00D0 */ jalr   $t9
/* 00D4 */ nop
/* 00D8 */ lw     $gp, 0x28($sp)
/* 00DC */ lw     $v1, 0x30($sp)
/* 00E0 */ beqz   $v0, .LF4
/* 00E4 */ lw     $a1, 0x3C($sp)
/* 00E8 */ lbu    $t9, 0x9($v1)
/* 00EC */ ori    $t0, $t9, 0x4
/* 00F0 */ sb     $t0, 0x9($v1)
.LF4:
/* 00F4 */ lbu    $t1, 0x1B($a1)
.LF8:
/* 00F8 */ sw     $zero, 0x0($v1)
/* 00FC */ sb     $t1, 0x8($v1)
/* 0100 */ lw     $t2, 0x50($s0)
/* 0104 */ lw     $v0, 0x54($s0)
/* 0108 */ lwc1   $f18, 0x8($s0)
/* 010C */ lwc1   $f4, 0x4($t2)
/* 0110 */ beqz   $v0, .L18C
/* 0114 */ div.s  $f0, $f18, $f4
/* 0118 */ lh     $t3, 0x52($v0)
/* 011C */ mtc1   $t3, $f8
/* 0120 */ nop
/* 0124 */ cvt.s.w $f6, $f8
/* 0128 */ mul.s  $f10, $f6, $f0
/* 012C */ trunc.w.s $f16, $f10
/* 0130 */ mfc1   $t5, $f16
/* 0134 */ nop
/* 0138 */ sh     $t5, 0x52($v0)
/* 013C */ lw     $v0, 0x54($s0)
/* 0140 */ lh     $t6, 0x56($v0)
/* 0144 */ mtc1   $t6, $f18
/* 0148 */ nop
/* 014C */ cvt.s.w $f4, $f18
/* 0150 */ mul.s  $f8, $f4, $f0
/* 0154 */ trunc.w.s $f6, $f8
/* 0158 */ mfc1   $t8, $f6
/* 015C */ nop
/* 0160 */ sh     $t8, 0x56($v0)
/* 0164 */ lw     $v0, 0x54($s0)
/* 0168 */ lh     $t9, 0x54($v0)
/* 016C */ mtc1   $t9, $f10
/* 0170 */ nop
/* 0174 */ cvt.s.w $f16, $f10
/* 0178 */ mul.s  $f18, $f16, $f0
/* 017C */ trunc.w.s $f4, $f18
/* 0180 */ mfc1   $t1, $f4
/* 0184 */ nop
/* 0188 */ sh     $t1, 0x54($v0)
.L18C:
/* 018C */ lw     $t2, GOT_D_8008C9A4($gp)
/* 0190 */ sw     $zero, 0x10($sp)
/* 0194 */ sw     $zero, 0x14($sp)
/* 0198 */ lw     $t2, 0x0($t2)
/* 019C */ sw     $zero, 0x18($sp)
/* 01A0 */ or     $a0, $s0, $zero
/* 01A4 */ lw     $t3, 0x0($t2)
/* 01A8 */ addiu  $a1, $zero, 0x50A
/* 01AC */ addiu  $a2, $zero, 0x7F
/* 01B0 */ lw     $t9, 0xC($t3)  # D_8008C9A4[2]
/* 01B4 */ or     $a3, $zero, $zero
/* 01B8 */ jalr   $t9
/* 01BC */ nop
/* 01C0 */ lw     $gp, 0x28($sp)
/* 01C4 */ sw     $zero, 0x10($sp)
/* 01C8 */ sw     $zero, 0x14($sp)
/* 01CC */ lw     $t4, GOT_D_8008C9A4($gp)
/* 01D0 */ sw     $zero, 0x18($sp)
/* 01D4 */ or     $a0, $s0, $zero
/* 01D8 */ lw     $t4, 0x0($t4)
/* 01DC */ addiu  $a1, $zero, 0x50B
/* 01E0 */ addiu  $a2, $zero, 0x7F
/* 01E4 */ lw     $t5, 0x0($t4)
/* 01E8 */ or     $a3, $zero, $zero
/* 01EC */ lw     $t9, 0xC($t5)  # D_8008C9A4[2]
/* 01F0 */ jalr   $t9
/* 01F4 */ nop
/* 01F8 */ lw     $gp, 0x28($sp)
/* 01FC */ lw     $ra, 0x2C($sp)
/* 0200 */ lw     $s0, 0x24($sp)
/* 0204 */ addiu  $sp, $sp, 0x38
/* 0208 */ jr     $ra
/* 020C */ nop

# export 1
glabel CampFire_control
/* 0210 */ lui    $gp, 0x0
/* 0214 */ ori    $gp, $gp, 0x0
/* 0218 */ nop
/* 021C */ addiu  $sp, $sp, -0x58
/* 0220 */ sw     $s1, 0x24($sp)
/* 0224 */ or     $s1, $a0, $zero
/* 0228 */ sw     $ra, 0x2C($sp)
/* 022C */ sw     $gp, 0x28($sp)
/* 0230 */ sw     $s0, 0x20($sp)
/* 0234 */ lw     $t9, GOT_func_80023914($gp)
/* 0238 */ lw     $t6, 0xB8($s1)
/* 023C */ jalr   $t9
/* 0240 */ sw     $t6, 0x54($sp)
/* 0244 */ lw     $gp, 0x28($sp)
/* 0248 */ sw     $v0, 0x4C($sp)
/* 024C */ lw     $t7, 0x4C($s1)
/* 0250 */ lw     $t9, GOT_func_80026128($gp)
/* 0254 */ or     $a0, $s1, $zero
/* 0258 */ addiu  $a1, $zero, 0xB
/* 025C */ addiu  $a2, $zero, 0x1
/* 0260 */ or     $a3, $zero, $zero
/* 0264 */ jalr   $t9
/* 0268 */ sw     $t7, 0x40($sp)
/* 026C */ lw     $t8, 0xE0($s1)
/* 0270 */ lw     $gp, 0x28($sp)
/* 0274 */ bnez   $t8, .L3E4
/* 0278 */ nop
/* 027C */ lw     $t9, GOT_D_8008C9B8($gp)
/* 0280 */ or     $a0, $s1, $zero
/* 0284 */ lw     $t9, 0x0($t9)
/* 0288 */ lw     $t0, 0x0($t9)
/* 028C */ lw     $t9, 0x2C($t0)  # D_8008C9B8[10]
/* 0290 */ jalr   $t9
/* 0294 */ nop
/* 0298 */ lw     $gp, 0x28($sp)
/* 029C */ addiu  $a0, $zero, 0x100C
/* 02A0 */ addiu  $a1, $zero, 0x1
/* 02A4 */ lw     $t9, GOT_dllLoad($gp)
/* 02A8 */ jalr   $t9
/* 02AC */ nop
/* 02B0 */ lw     $t1, 0x40($sp)
/* 02B4 */ or     $s0, $v0, $zero
/* 02B8 */ lw     $gp, 0x28($sp)
/* 02BC */ lbu    $t2, 0x1D($t1)
/* 02C0 */ or     $v0, $zero, $zero
/* 02C4 */ addiu  $t3, $zero, -0x1
/* 02C8 */ beqz   $t2, .L2D8
/* 02CC */ nop
/* 02D0 */ b      .L2D8
/* 02D4 */ addiu  $v0, $zero, 0x1
.L2D8:
/* 02D8 */ sw     $t3, 0x10($sp)
/* 02DC */ sw     $zero, 0x14($sp)
/* 02E0 */ sw     $v0, 0x34($sp)
/* 02E4 */ lw     $t4, 0x0($s0)
/* 02E8 */ lui    $a3, 0x1
/* 02EC */ ori    $a3, $a3, 0x4
/* 02F0 */ lw     $t9, 0x4($t4)
/* 02F4 */ or     $a0, $s1, $zero
/* 02F8 */ or     $a1, $v0, $zero
/* 02FC */ jalr   $t9
/* 0300 */ or     $a2, $zero, $zero
/* 0304 */ lw     $gp, 0x28($sp)
/* 0308 */ or     $a0, $s0, $zero
/* 030C */ lw     $t9, GOT_dllFree($gp)
/* 0310 */ jalr   $t9
/* 0314 */ nop
/* 0318 */ lw     $gp, 0x28($sp)
/* 031C */ addiu  $a0, $zero, 0x100B
/* 0320 */ addiu  $a1, $zero, 0x1
/* 0324 */ lw     $t9, GOT_dllLoad($gp)
/* 0328 */ jalr   $t9
/* 032C */ nop
/* 0330 */ addiu  $t5, $zero, -0x1
/* 0334 */ sw     $t5, 0x10($sp)
/* 0338 */ sw     $zero, 0x14($sp)
/* 033C */ lw     $t6, 0x0($v0)
/* 0340 */ lui    $a3, 0x1
/* 0344 */ lw     $gp, 0x28($sp)
/* 0348 */ lw     $t9, 0x4($t6)
/* 034C */ or     $s0, $v0, $zero
/* 0350 */ ori    $a3, $a3, 0x4
/* 0354 */ or     $a0, $s1, $zero
/* 0358 */ lw     $a1, 0x34($sp)
/* 035C */ jalr   $t9
/* 0360 */ or     $a2, $zero, $zero
/* 0364 */ lw     $gp, 0x28($sp)
/* 0368 */ or     $a0, $s0, $zero
/* 036C */ lw     $t9, GOT_dllFree($gp)
/* 0370 */ jalr   $t9
/* 0374 */ nop
/* 0378 */ lw     $gp, 0x28($sp)
/* 037C */ addiu  $a0, $zero, 0x100A
/* 0380 */ addiu  $a1, $zero, 0x1
/* 0384 */ lw     $t9, GOT_dllLoad($gp)
/* 0388 */ jalr   $t9
/* 038C */ nop
/* 0390 */ addiu  $t7, $zero, -0x1
/* 0394 */ sw     $t7, 0x10($sp)
/* 0398 */ sw     $zero, 0x14($sp)
/* 039C */ lw     $t8, 0x0($v0)
/* 03A0 */ lui    $a3, 0x1
/* 03A4 */ lw     $gp, 0x28($sp)
/* 03A8 */ lw     $t9, 0x4($t8)
/* 03AC */ or     $s0, $v0, $zero
/* 03B0 */ ori    $a3, $a3, 0x4
/* 03B4 */ or     $a0, $s1, $zero
/* 03B8 */ lw     $a1, 0x34($sp)
/* 03BC */ jalr   $t9
/* 03C0 */ or     $a2, $zero, $zero
/* 03C4 */ lw     $gp, 0x28($sp)
/* 03C8 */ or     $a0, $s0, $zero
/* 03CC */ lw     $t9, GOT_dllFree($gp)
/* 03D0 */ jalr   $t9
/* 03D4 */ nop
/* 03D8 */ lw     $gp, 0x28($sp)
/* 03DC */ addiu  $t0, $zero, 0x1
/* 03E0 */ sw     $t0, 0xE0($s1)
.L3E4:
/* 03E4 */ lw     $t9, GOT_func_8001621C($gp)
/* 03E8 */ lw     $a0, 0x4C($sp)
/* 03EC */ addiu  $a1, $s1, 0x18
/* 03F0 */ jalr   $t9
/* 03F4 */ addiu  $a0, $a0, 0x18
/* 03F8 */ lw     $t1, 0x54($sp)
/* 03FC */ lw     $gp, 0x28($sp)
/* 0400 */ lw     $t2, 0x40($sp)
/* 0404 */ lw     $a0, 0x0($t1)
/* 0408 */ lw     $t5, 0x40($sp)
/* 040C */ beql   $a0, $zero, .L45C
/* 0410 */ lbu    $t6, 0x1C($t5)
/* 0414 */ lbu    $t3, 0x1C($t2)
/* 0418 */ lui    $at, 0x42DC
/* 041C */ bnel   $t3, $zero, .L570
/* 0420 */ lw     $ra, 0x2C($sp)
/* 0424 */ mtc1   $at, $f4
/* 0428 */ nop
/* 042C */ c.lt.s $f4, $f0
/* 0430 */ nop
/* 0434 */ bc1fl  .L570
/* 0438 */ lw     $ra, 0x2C($sp)
/* 043C */ lw     $t9, GOT_func_80022338($gp)
/* 0440 */ jalr   $t9
/* 0444 */ nop
/* 0448 */ lw     $t4, 0x54($sp)
/* 044C */ lw     $gp, 0x28($sp)
/* 0450 */ b      .L56C
/* 0454 */ sw     $zero, 0x0($t4)
/* 0458 */ lbu    $t6, 0x1C($t5)
.L45C:
/* 045C */ or     $v0, $zero, $zero
/* 0460 */ lui    $at, 0x42C8
/* 0464 */ bnel   $t6, $zero, .L490
/* 0468 */ addiu  $v0, $zero, 0x1
/* 046C */ mtc1   $at, $f6
/* 0470 */ nop
/* 0474 */ c.lt.s $f0, $f6
/* 0478 */ nop
/* 047C */ bc1f   .L490
/* 0480 */ nop
/* 0484 */ b      .L490
/* 0488 */ addiu  $v0, $zero, 0x1
/* 048C */ addiu  $v0, $zero, 0x1
.L490:
/* 0490 */ beql   $v0, $zero, .L570
/* 0494 */ lw     $ra, 0x2C($sp)
/* 0498 */ lw     $t9, GOT_func_800233F4($gp)
/* 049C */ addiu  $a0, $zero, 0x28
/* 04A0 */ addiu  $a1, $zero, 0x263
/* 04A4 */ jalr   $t9
/* 04A8 */ nop
/* 04AC */ lw     $v1, 0x4C($s1)
/* 04B0 */ lw     $gp, 0x28($sp)
/* 04B4 */ or     $s0, $v0, $zero
/* 04B8 */ lbu    $t7, 0x4($v1)
/* 04BC */ or     $a0, $zero, $zero
/* 04C0 */ addiu  $a1, $zero, 0x1E
/* 04C4 */ sb     $t7, 0x4($v0)
/* 04C8 */ lbu    $t8, 0x6($v1)
/* 04CC */ sb     $t8, 0x6($v0)
/* 04D0 */ lwc1   $f8, 0xC($s1)
/* 04D4 */ swc1   $f8, 0x8($v0)
/* 04D8 */ lw     $t9, GOT_func_800155C4($gp)
/* 04DC */ jalr   $t9
/* 04E0 */ nop
/* 04E4 */ mtc1   $v0, $f10
/* 04E8 */ lwc1   $f18, 0x10($s1)
/* 04EC */ lw     $gp, 0x28($sp)
/* 04F0 */ cvt.s.w $f16, $f10
/* 04F4 */ addiu  $v0, $zero, 0x960
/* 04F8 */ addiu  $t2, $zero, 0x59
/* 04FC */ addiu  $t3, $zero, -0x1
/* 0500 */ addiu  $t4, $zero, 0xC8
/* 0504 */ or     $a0, $s0, $zero
/* 0508 */ add.s  $f4, $f16, $f18
/* 050C */ addiu  $a1, $zero, 0x5
/* 0510 */ addiu  $a3, $zero, -0x1
/* 0514 */ swc1   $f4, 0xC($s0)
/* 0518 */ lwc1   $f6, 0x14($s1)
/* 051C */ swc1   $f6, 0x10($s0)
/* 0520 */ lw     $t9, 0x40($sp)
/* 0524 */ lhu    $t0, 0x1E($t9)
/* 0528 */ sh     $t0, 0x1E($s0)
/* 052C */ lh     $t1, 0x1E($s0)
/* 0530 */ bnel   $t1, $zero, .L540
/* 0534 */ sh     $t3, 0x22($s0)
/* 0538 */ sh     $t2, 0x1E($s0)
/* 053C */ sh     $t3, 0x22($s0)
.L540:
/* 0540 */ sh     $v0, 0x18($s0)
/* 0544 */ sh     $v0, 0x1A($s0)
/* 0548 */ sh     $t4, 0x1C($s0)
/* 054C */ lw     $t9, GOT_func_800213EC($gp)
/* 0550 */ lw     $t5, 0x30($s1)
/* 0554 */ lb     $a2, 0xAC($s1)
/* 0558 */ jalr   $t9
/* 055C */ sw     $t5, 0x10($sp)
/* 0560 */ lw     $t6, 0x54($sp)
/* 0564 */ lw     $gp, 0x28($sp)
/* 0568 */ sw     $v0, 0x0($t6)
.L56C:
/* 056C */ lw     $ra, 0x2C($sp)
.L570:
/* 0570 */ lw     $s0, 0x20($sp)
/* 0574 */ lw     $s1, 0x24($sp)
/* 0578 */ jr     $ra
/* 057C */ addiu  $sp, $sp, 0x58

# export 2
glabel CampFire_update
/* 0580 */ sw     $a0, 0x0($sp)
/* 0584 */ jr     $ra
/* 0588 */ nop

# export 3
glabel CampFire_print
/* 058C */ lui    $gp, 0x0
/* 0590 */ ori    $gp, $gp, 0x0
/* 0594 */ nop
/* 0598 */ addiu  $sp, $sp, -0x28
/* 059C */ sw     $ra, 0x24($sp)
/* 05A0 */ sw     $gp, 0x20($sp)
/* 05A4 */ lb     $t6, 0x3F($sp)
/* 05A8 */ lw     $t7, 0x38($sp)
/* 05AC */ lui    $at, 0x3F80
/* 05B0 */ beql   $t6, $zero, .L5D4
/* 05B4 */ lw     $ra, 0x24($sp)
/* 05B8 */ lw     $t9, GOT_func_80035000($gp)
/* 05BC */ mtc1   $at, $f18
/* 05C0 */ sw     $t7, 0x10($sp)
/* 05C4 */ jalr   $t9
/* 05C8 */ swc1   $f18, 0x14($sp)
/* 05CC */ lw     $gp, 0x20($sp)
/* 05D0 */ lw     $ra, 0x24($sp)
.L5D4:
/* 05D4 */ addiu  $sp, $sp, 0x28
/* 05D8 */ jr     $ra
/* 05DC */ nop

# export 4
glabel CampFire_free
/* 05E0 */ lui    $gp, 0x0
/* 05E4 */ ori    $gp, $gp, 0x0
/* 05E8 */ nop
/* 05EC */ addiu  $sp, $sp, -0x20
/* 05F0 */ sw     $ra, 0x1C($sp)
/* 05F4 */ sw     $gp, 0x18($sp)
/* 05F8 */ sw     $a0, 0x20($sp)
/* 05FC */ sw     $a1, 0x24($sp)
/* 0600 */ lw     $t6, GOT_D_8008C9B8($gp)
/* 0604 */ lw     $a0, 0x20($sp)
/* 0608 */ lw     $t6, 0x0($t6)
/* 060C */ lw     $t7, 0x0($t6)
/* 0610 */ lw     $t9, 0x18($t7)  # D_8008C9B8[5]
/* 0614 */ jalr   $t9
/* 0618 */ nop
/* 061C */ lw     $gp, 0x18($sp)
/* 0620 */ lw     $a0, 0x20($sp)
/* 0624 */ lw     $t8, GOT_D_8008C9B4($gp)
/* 0628 */ lw     $t8, 0x0($t8)
/* 062C */ lw     $t0, 0x0($t8)
/* 0630 */ lw     $t9, 0x18($t0)  # D_8008C9B4[5]
/* 0634 */ jalr   $t9
/* 0638 */ nop
/* 063C */ lw     $gp, 0x18($sp)
/* 0640 */ lw     $ra, 0x1C($sp)
/* 0644 */ addiu  $sp, $sp, 0x20
/* 0648 */ jr     $ra
/* 064C */ nop

# export 5
glabel CampFire_getModelFlags
/* 0650 */ sw     $a0, 0x0($sp)
/* 0654 */ addiu  $v0, $zero, 0x1
/* 0658 */ jr     $ra
/* 065C */ nop

# export 6
glabel CampFire_getStateSize
/* 0660 */ sw     $a0, 0x0($sp)
/* 0664 */ sw     $a1, 0x4($sp)
/* 0668 */ addiu  $v0, $zero, 0xC
/* 066C */ jr     $ra
/* 0670 */ nop
/* 0674 */ nop
/* 0678 */ nop
/* 067C */ nop

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
