# DLL 788 (id 0x8243): WCSunTempleLase (objects: WCSunTempleLase)
# text 0xAE0, rodata 0x10, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   WCSunTempleLase_ctor
dll_dtor   WCSunTempleLase_dtor
dll_export WCSunTempleLase_setup  # 0
dll_export WCSunTempleLase_control  # 1
dll_export WCSunTempleLase_update  # 2
dll_export WCSunTempleLase_print  # 3
dll_export WCSunTempleLase_free  # 4
dll_export WCSunTempleLase_getModelFlags  # 5
dll_export WCSunTempleLase_getStateSize  # 6
dll_header_end

dll_got
got_import func_80031620, 0x10
got_import func_800155C4, 0x14
got_import dllLoad, 0x18
got_import func_8003CD7C, 0x1C
got_import D_8008C958, 0x20
got_import func_800147EC, 0x24
got_import func_80014670, 0x28
got_import D_8008C9A4, 0x2C
got_import D_8008C9B8, 0x30
got_import func_80016110, 0x34
got_import func_80016144, 0x38
got_import func_80023914, 0x3C
got_import D_8008C950, 0x40
got_import D_8008C9C4, 0x44
got_import func_8003168C, 0x48
got_import dllFree, 0x4C
got_import func_8003DA40, 0x50
dll_gp_relocs
    .word WCSunTempleLase_setup
    .word WCSunTempleLase_control
    .word WCSunTempleLase_free
dll_data_relocs
dll_got_end

dll_text

glabel WCSunTempleLase_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WCSunTempleLase_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WCSunTempleLase_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $a2, 0x28($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $s0, 0x14($sp)
/* 003C */ sw     $a0, 0x20($sp)
/* 0040 */ sw     $a1, 0x24($sp)
/* 0044 */ lw     $t9, GOT_func_80031620($gp)
/* 0048 */ lw     $s0, 0xB8($a2)
/* 004C */ sw     $a2, 0x20($sp)
/* 0050 */ or     $a0, $a2, $zero
/* 0054 */ jalr   $t9
/* 0058 */ addiu  $a1, $zero, 0x2
/* 005C */ lw     $t6, 0x24($sp)
/* 0060 */ lw     $a2, 0x20($sp)
/* 0064 */ lw     $gp, 0x18($sp)
/* 0068 */ lb     $t7, 0x18($t6)
/* 006C */ addiu  $a0, $zero, -0x50
/* 0070 */ addiu  $a1, $zero, 0x50
/* 0074 */ sll    $t8, $t7, 8
/* 0078 */ sh     $t8, 0x0($a2)
/* 007C */ lw     $t9, GOT_func_800155C4($gp)
/* 0080 */ jalr   $t9
/* 0084 */ nop
/* 0088 */ addiu  $t9, $v0, 0x190
/* 008C */ mtc1   $t9, $f4
/* 0090 */ lw     $gp, 0x18($sp)
/* 0094 */ addiu  $a0, $zero, 0x1029
/* 0098 */ cvt.s.w $f6, $f4
/* 009C */ addiu  $a1, $zero, 0x1
/* 00A0 */ swc1   $f6, 0x4($s0)
/* 00A4 */ lw     $t9, GOT_dllLoad($gp)
/* 00A8 */ jalr   $t9
/* 00AC */ nop
/* 00B0 */ lw     $gp, 0x18($sp)
/* 00B4 */ addiu  $t0, $zero, 0x118
/* 00B8 */ lw     $at, GOT_data($gp)
/* 00BC */ sw     $v0, %lo(data_0)($at)
/* 00C0 */ lw     $t1, 0x0($s0)
/* 00C4 */ sh     $t0, 0x3A($s0)
/* 00C8 */ bnez   $t1, .LE8
/* 00CC */ nop
/* 00D0 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 00D4 */ addiu  $a0, $zero, 0x2E
/* 00D8 */ jalr   $t9
/* 00DC */ nop
/* 00E0 */ lw     $gp, 0x18($sp)
/* 00E4 */ sw     $v0, 0x0($s0)
.LE8:
/* 00E8 */ lw     $t9, GOT_func_800155C4($gp)
/* 00EC */ lw     $t2, 0x24($sp)
/* 00F0 */ or     $a0, $zero, $zero
/* 00F4 */ jalr   $t9
/* 00F8 */ lh     $a1, 0x1C($t2)
/* 00FC */ mtc1   $v0, $f8
/* 0100 */ lw     $gp, 0x18($sp)
/* 0104 */ or     $a0, $zero, $zero
/* 0108 */ cvt.s.w $f10, $f8
/* 010C */ swc1   $f10, 0x8($s0)
/* 0110 */ lw     $t9, GOT_func_800155C4($gp)
/* 0114 */ lw     $t3, 0x24($sp)
/* 0118 */ jalr   $t9
/* 011C */ lh     $a1, 0x1A($t3)
/* 0120 */ mtc1   $v0, $f16
/* 0124 */ lw     $gp, 0x18($sp)
/* 0128 */ cvt.s.w $f18, $f16
/* 012C */ swc1   $f18, 0xC($s0)
/* 0130 */ lw     $ra, 0x1C($sp)
/* 0134 */ lw     $s0, 0x14($sp)
/* 0138 */ jr     $ra
/* 013C */ addiu  $sp, $sp, 0x20

# export 1
glabel WCSunTempleLase_control
/* 0140 */ lui    $gp, 0x0
/* 0144 */ ori    $gp, $gp, 0x0
/* 0148 */ nop
/* 014C */ addiu  $sp, $sp, -0x90
/* 0150 */ sw     $ra, 0x2C($sp)
/* 0154 */ sw     $gp, 0x28($sp)
/* 0158 */ sw     $s0, 0x24($sp)
/* 015C */ sw     $a0, 0x90($sp)
/* 0160 */ lw     $t6, 0x90($sp)
/* 0164 */ lw     $at, GOT_D_8008C958($gp)
/* 0168 */ lw     $t7, 0x4C($t6)
/* 016C */ lwc1   $f6, 0x0($at)
/* 0170 */ sw     $t7, 0x8C($sp)
/* 0174 */ lw     $s0, 0xB8($t6)
/* 0178 */ lwc1   $f4, 0x4($s0)
/* 017C */ sub.s  $f8, $f4, $f6
/* 0180 */ swc1   $f8, 0x4($s0)
/* 0184 */ lw     $t8, 0x8C($sp)
/* 0188 */ lb     $t9, 0x19($t8)
/* 018C */ beqz   $t9, .L1C4
/* 0190 */ nop
/* 0194 */ lw     $t9, GOT_func_800147EC($gp)
/* 0198 */ addiu  $a0, $zero, 0x338
/* 019C */ jalr   $t9
/* 01A0 */ nop
/* 01A4 */ beqz   $v0, .L1C4
/* 01A8 */ lw     $gp, 0x28($sp)
/* 01AC */ lw     $t9, GOT_func_80014670($gp)
/* 01B0 */ lw     $t0, 0x8C($sp)
/* 01B4 */ or     $a1, $zero, $zero
/* 01B8 */ jalr   $t9
/* 01BC */ lh     $a0, 0x1E($t0)
/* 01C0 */ lw     $gp, 0x28($sp)
.L1C4:
/* 01C4 */ lw     $t9, GOT_func_800147EC($gp)
/* 01C8 */ lw     $t1, 0x8C($sp)
/* 01CC */ jalr   $t9
/* 01D0 */ lh     $a0, 0x1E($t1)
/* 01D4 */ beqz   $v0, .L57C
/* 01D8 */ lw     $gp, 0x28($sp)
/* 01DC */ lbu    $v0, 0x57($s0)
/* 01E0 */ lw     $t3, 0x8C($sp)
/* 01E4 */ lw     $t6, 0x8C($sp)
/* 01E8 */ andi   $t2, $v0, 0x1
/* 01EC */ beql   $t2, $zero, .L500
/* 01F0 */ lb     $t8, 0x19($t6)
/* 01F4 */ lb     $t4, 0x19($t3)
/* 01F8 */ beql   $t4, $zero, .L218
/* 01FC */ lwc1   $f8, 0x8($s0)
/* 0200 */ lw     $at, GOT_D_8008C958($gp)
/* 0204 */ lwc1   $f10, 0x8($s0)
/* 0208 */ lwc1   $f4, 0x0($at)
/* 020C */ sub.s  $f6, $f10, $f4
/* 0210 */ swc1   $f6, 0x8($s0)
/* 0214 */ lwc1   $f8, 0x8($s0)
.L218:
/* 0218 */ mtc1   $zero, $f10
/* 021C */ lw     $t5, 0x8C($sp)
/* 0220 */ c.lt.s $f8, $f10
/* 0224 */ nop
/* 0228 */ bc1fl  .L2D4
/* 022C */ lwc1   $f0, 0x4($s0)
/* 0230 */ lh     $t7, 0x1A($t5)
/* 0234 */ lbu    $t6, 0x57($s0)
/* 0238 */ lw     $a0, 0x10($s0)
/* 023C */ mtc1   $t7, $f4
/* 0240 */ andi   $t8, $t6, 0xFFFE
/* 0244 */ sb     $t8, 0x57($s0)
/* 0248 */ cvt.s.w $f6, $f4
/* 024C */ beqz   $a0, .L274
/* 0250 */ swc1   $f6, 0xC($s0)
/* 0254 */ lw     $t9, GOT_D_8008C9A4($gp)
/* 0258 */ lw     $t9, 0x0($t9)
/* 025C */ lw     $t0, 0x0($t9)
/* 0260 */ lw     $t9, 0x1C($t0)  # D_8008C9A4[6]
/* 0264 */ jalr   $t9
/* 0268 */ nop
/* 026C */ lw     $gp, 0x28($sp)
/* 0270 */ sw     $zero, 0x10($s0)
.L274:
/* 0274 */ lw     $t1, GOT_D_8008C9B8($gp)
/* 0278 */ lw     $a0, 0x90($sp)
/* 027C */ lw     $t1, 0x0($t1)
/* 0280 */ lw     $t2, 0x0($t1)
/* 0284 */ lw     $t9, 0x18($t2)  # D_8008C9B8[5]
/* 0288 */ jalr   $t9
/* 028C */ nop
/* 0290 */ lw     $gp, 0x28($sp)
/* 0294 */ sw     $zero, 0x10($sp)
/* 0298 */ sw     $zero, 0x14($sp)
/* 029C */ lw     $t3, GOT_D_8008C9A4($gp)
/* 02A0 */ sw     $zero, 0x18($sp)
/* 02A4 */ lw     $a0, 0x90($sp)
/* 02A8 */ lw     $t3, 0x0($t3)
/* 02AC */ addiu  $a1, $zero, 0x2BB
/* 02B0 */ addiu  $a2, $zero, 0x7F
/* 02B4 */ lw     $t4, 0x0($t3)
/* 02B8 */ or     $a3, $zero, $zero
/* 02BC */ lw     $t9, 0xC($t4)  # D_8008C9A4[2]
/* 02C0 */ jalr   $t9
/* 02C4 */ nop
/* 02C8 */ b      .L59C
/* 02CC */ lw     $gp, 0x28($sp)
/* 02D0 */ lwc1   $f0, 0x4($s0)
.L2D4:
/* 02D4 */ mtc1   $zero, $f8
/* 02D8 */ nop
/* 02DC */ c.lt.s $f0, $f8
/* 02E0 */ nop
/* 02E4 */ bc1fl  .L304
/* 02E8 */ lh     $t5, 0x3A($s0)
/* 02EC */ lw     $at, GOT_ro($gp)
/* 02F0 */ lwc1   $f10, %lo(ro_0)($at)
/* 02F4 */ sb     $zero, 0x54($s0)
/* 02F8 */ b      .L59C
/* 02FC */ swc1   $f10, 0x4($s0)
/* 0300 */ lh     $t5, 0x3A($s0)
.L304:
/* 0304 */ mtc1   $t5, $f4
/* 0308 */ nop
/* 030C */ cvt.s.w $f6, $f4
/* 0310 */ c.lt.s $f0, $f6
/* 0314 */ nop
/* 0318 */ bc1fl  .L5A0
/* 031C */ lbu    $t5, 0x34($s0)
/* 0320 */ lbu    $t7, 0x54($s0)
/* 0324 */ bnel   $t7, $zero, .L428
/* 0328 */ lui    $at, 0x430C
/* 032C */ lw     $t6, 0x10($s0)
/* 0330 */ bnel   $t6, $zero, .L374
/* 0334 */ lbu    $t1, 0x56($s0)
/* 0338 */ lw     $t8, GOT_D_8008C9A4($gp)
/* 033C */ sw     $zero, 0x10($sp)
/* 0340 */ sw     $zero, 0x14($sp)
/* 0344 */ lw     $t8, 0x0($t8)
/* 0348 */ sw     $zero, 0x18($sp)
/* 034C */ lw     $a0, 0x90($sp)
/* 0350 */ lw     $t0, 0x0($t8)
/* 0354 */ addiu  $a1, $zero, 0x9FA
/* 0358 */ addiu  $a2, $zero, 0x7F
/* 035C */ lw     $t9, 0xC($t0)  # D_8008C9A4[2]
/* 0360 */ addiu  $a3, $s0, 0x10
/* 0364 */ jalr   $t9
/* 0368 */ nop
/* 036C */ lw     $gp, 0x28($sp)
/* 0370 */ lbu    $t1, 0x56($s0)
.L374:
/* 0374 */ addiu  $t2, $zero, 0x1
/* 0378 */ bnez   $t1, .L3BC
/* 037C */ nop
/* 0380 */ lw     $t3, GOT_D_8008C9A4($gp)
/* 0384 */ sb     $t2, 0x56($s0)
/* 0388 */ sw     $zero, 0x18($sp)
/* 038C */ lw     $t3, 0x0($t3)
/* 0390 */ sw     $zero, 0x14($sp)
/* 0394 */ sw     $zero, 0x10($sp)
/* 0398 */ lw     $t4, 0x0($t3)
/* 039C */ lw     $a0, 0x90($sp)
/* 03A0 */ addiu  $a1, $zero, 0x9F9
/* 03A4 */ lw     $t9, 0xC($t4)  # D_8008C9A4[2]
/* 03A8 */ addiu  $a2, $zero, 0x7F
/* 03AC */ or     $a3, $zero, $zero
/* 03B0 */ jalr   $t9
/* 03B4 */ nop
/* 03B8 */ lw     $gp, 0x28($sp)
.L3BC:
/* 03BC */ lw     $v0, GOT_data($gp)
/* 03C0 */ addiu  $t5, $zero, 0x1
/* 03C4 */ sb     $t5, 0x54($s0)
/* 03C8 */ lw     $v0, %lo(data_0)($v0)
/* 03CC */ lw     $t7, 0x8C($sp)
/* 03D0 */ addiu  $t8, $zero, -0x1
/* 03D4 */ beql   $v0, $zero, .L428
/* 03D8 */ lui    $at, 0x430C
/* 03DC */ lb     $t6, 0x19($t7)
/* 03E0 */ addiu  $at, $zero, 0x1
/* 03E4 */ addiu  $a1, $zero, 0xF
/* 03E8 */ bne    $t6, $at, .L3F8
/* 03EC */ nop
/* 03F0 */ b      .L3F8
/* 03F4 */ addiu  $a1, $zero, 0xD
.L3F8:
/* 03F8 */ sw     $t8, 0x10($sp)
/* 03FC */ sw     $zero, 0x14($sp)
/* 0400 */ lw     $t0, 0x0($v0)
/* 0404 */ lui    $a3, 0x1
/* 0408 */ ori    $a3, $a3, 0x4
/* 040C */ lw     $t9, 0x4($t0)
/* 0410 */ lw     $a0, 0x90($sp)
/* 0414 */ or     $a2, $zero, $zero
/* 0418 */ jalr   $t9
/* 041C */ nop
/* 0420 */ lw     $gp, 0x28($sp)
/* 0424 */ lui    $at, 0x430C
.L428:
/* 0428 */ mtc1   $at, $f10
/* 042C */ lwc1   $f8, 0x4($s0)
/* 0430 */ lui    $at, 0x3F80
/* 0434 */ c.lt.s $f8, $f10
/* 0438 */ nop
/* 043C */ bc1fl  .L4C4
/* 0440 */ lwc1   $f0, 0x2C($s0)
/* 0444 */ lbu    $t1, 0x54($s0)
/* 0448 */ addiu  $at, $zero, 0x1
/* 044C */ bnel   $t1, $at, .L5A0
/* 0450 */ lbu    $t5, 0x34($s0)
/* 0454 */ lw     $v0, GOT_data($gp)
/* 0458 */ addiu  $t2, $zero, 0x2
/* 045C */ sb     $t2, 0x54($s0)
/* 0460 */ lw     $v0, %lo(data_0)($v0)
/* 0464 */ lw     $t3, 0x8C($sp)
/* 0468 */ addiu  $t5, $zero, -0x1
/* 046C */ beql   $v0, $zero, .L5A0
/* 0470 */ lbu    $t5, 0x34($s0)
/* 0474 */ lb     $t4, 0x19($t3)
/* 0478 */ addiu  $at, $zero, 0x1
/* 047C */ addiu  $a1, $zero, 0x10
/* 0480 */ bne    $t4, $at, .L490
/* 0484 */ nop
/* 0488 */ b      .L490
/* 048C */ addiu  $a1, $zero, 0xD
.L490:
/* 0490 */ sw     $t5, 0x10($sp)
/* 0494 */ sw     $zero, 0x14($sp)
/* 0498 */ lw     $t7, 0x0($v0)
/* 049C */ lui    $a3, 0x1
/* 04A0 */ ori    $a3, $a3, 0x4
/* 04A4 */ lw     $t9, 0x4($t7)
/* 04A8 */ lw     $a0, 0x90($sp)
/* 04AC */ or     $a2, $zero, $zero
/* 04B0 */ jalr   $t9
/* 04B4 */ nop
/* 04B8 */ b      .L59C
/* 04BC */ lw     $gp, 0x28($sp)
/* 04C0 */ lwc1   $f0, 0x2C($s0)
.L4C4:
/* 04C4 */ mtc1   $at, $f4
/* 04C8 */ nop
/* 04CC */ c.le.s $f0, $f4
/* 04D0 */ nop
/* 04D4 */ bc1fl  .L5A0
/* 04D8 */ lbu    $t5, 0x34($s0)
/* 04DC */ lw     $at, GOT_ro($gp)
/* 04E0 */ lwc1   $f6, %lo(ro_4)($at)
/* 04E4 */ lw     $at, GOT_D_8008C958($gp)
/* 04E8 */ lwc1   $f8, 0x0($at)
/* 04EC */ mul.s  $f10, $f6, $f8
/* 04F0 */ add.s  $f4, $f0, $f10
/* 04F4 */ b      .L59C
/* 04F8 */ swc1   $f4, 0x2C($s0)
/* 04FC */ lb     $t8, 0x19($t6)
.L500:
/* 0500 */ ori    $t4, $v0, 0x1
/* 0504 */ beqz   $t8, .L574
/* 0508 */ nop
/* 050C */ lw     $at, GOT_D_8008C958($gp)
/* 0510 */ lwc1   $f6, 0xC($s0)
/* 0514 */ mtc1   $zero, $f4
/* 0518 */ lwc1   $f8, 0x0($at)
/* 051C */ sub.s  $f10, $f6, $f8
/* 0520 */ swc1   $f10, 0xC($s0)
/* 0524 */ lwc1   $f6, 0xC($s0)
/* 0528 */ lw     $t0, 0x8C($sp)
/* 052C */ c.le.s $f6, $f4
/* 0530 */ nop
/* 0534 */ bc1fl  .L5A0
/* 0538 */ lbu    $t5, 0x34($s0)
/* 053C */ lh     $t1, 0x1C($t0)
/* 0540 */ lbu    $t2, 0x57($s0)
/* 0544 */ mtc1   $zero, $f4
/* 0548 */ mtc1   $t1, $f8
/* 054C */ mtc1   $zero, $f6
/* 0550 */ ori    $t3, $t2, 0x1
/* 0554 */ cvt.s.w $f10, $f8
/* 0558 */ sb     $t3, 0x57($s0)
/* 055C */ sb     $zero, 0x54($s0)
/* 0560 */ sb     $zero, 0x56($s0)
/* 0564 */ swc1   $f4, 0x4($s0)
/* 0568 */ swc1   $f6, 0x2C($s0)
/* 056C */ b      .L59C
/* 0570 */ swc1   $f10, 0x8($s0)
.L574:
/* 0574 */ b      .L59C
/* 0578 */ sb     $t4, 0x57($s0)
.L57C:
/* 057C */ mtc1   $zero, $f8
/* 0580 */ mtc1   $zero, $f10
/* 0584 */ mtc1   $zero, $f4
/* 0588 */ sb     $zero, 0x54($s0)
/* 058C */ sb     $zero, 0x56($s0)
/* 0590 */ swc1   $f8, 0xC($s0)
/* 0594 */ swc1   $f10, 0x4($s0)
/* 0598 */ swc1   $f4, 0x2C($s0)
.L59C:
/* 059C */ lbu    $t5, 0x34($s0)
.L5A0:
/* 05A0 */ beqz   $t5, .L5E8
/* 05A4 */ nop
/* 05A8 */ lw     $a0, 0x10($s0)
/* 05AC */ lui    $at, 0x42FE
/* 05B0 */ beqz   $a0, .L5E8
/* 05B4 */ nop
/* 05B8 */ lwc1   $f6, 0x2C($s0)
/* 05BC */ mtc1   $at, $f8
/* 05C0 */ lw     $t0, GOT_D_8008C9A4($gp)
/* 05C4 */ mul.s  $f10, $f6, $f8
/* 05C8 */ lw     $t0, 0x0($t0)
/* 05CC */ lw     $t1, 0x0($t0)
/* 05D0 */ trunc.w.s $f4, $f10
/* 05D4 */ lw     $t9, 0x14($t1)  # D_8008C9A4[4]
/* 05D8 */ mfc1   $t6, $f4
/* 05DC */ jalr   $t9
/* 05E0 */ andi   $a1, $t6, 0xFF
/* 05E4 */ lw     $gp, 0x28($sp)
.L5E8:
/* 05E8 */ lw     $t9, GOT_func_80016110($gp)
/* 05EC */ lw     $t2, 0x90($sp)
/* 05F0 */ jalr   $t9
/* 05F4 */ lh     $a0, 0x0($t2)
/* 05F8 */ lw     $gp, 0x28($sp)
/* 05FC */ lw     $t3, 0x90($sp)
/* 0600 */ swc1   $f0, 0x78($sp)
/* 0604 */ lw     $t9, GOT_func_80016144($gp)
/* 0608 */ lh     $a0, 0x0($t3)
/* 060C */ jalr   $t9
/* 0610 */ nop
/* 0614 */ lw     $v0, 0x90($sp)
/* 0618 */ swc1   $f0, 0x74($sp)
/* 061C */ lwc1   $f8, 0x78($sp)
/* 0620 */ lwc1   $f6, 0xC($v0)
/* 0624 */ lwc1   $f4, 0x14($v0)
/* 0628 */ lw     $gp, 0x28($sp)
/* 062C */ mul.s  $f10, $f6, $f8
/* 0630 */ lw     $t9, GOT_func_80023914($gp)
/* 0634 */ mul.s  $f6, $f4, $f0
/* 0638 */ add.s  $f8, $f10, $f6
/* 063C */ neg.s  $f4, $f8
/* 0640 */ jalr   $t9
/* 0644 */ swc1   $f4, 0x70($sp)
/* 0648 */ lw     $gp, 0x28($sp)
/* 064C */ sw     $v0, 0x58($sp)
/* 0650 */ lb     $t4, 0x37($s0)
/* 0654 */ lw     $v1, GOT_D_8008C950($gp)
/* 0658 */ lbu    $t5, 0x0($v1)
/* 065C */ subu   $t7, $t4, $t5
/* 0660 */ sb     $t7, 0x37($s0)
/* 0664 */ lb     $t6, 0x37($s0)
/* 0668 */ bgezl  $t6, .L678
/* 066C */ lbu    $t8, 0x34($s0)
/* 0670 */ sb     $zero, 0x37($s0)
/* 0674 */ lbu    $t8, 0x34($s0)
.L678:
/* 0678 */ beql   $t8, $zero, .L6B4
/* 067C */ lbu    $t5, 0x35($s0)
/* 0680 */ lh     $t0, 0x38($s0)
/* 0684 */ lbu    $t1, 0x0($v1)
/* 0688 */ addiu  $t3, $zero, 0x3C
/* 068C */ addiu  $t4, $zero, 0x1
/* 0690 */ addu   $t9, $t0, $t1
/* 0694 */ sh     $t9, 0x38($s0)
/* 0698 */ lh     $t2, 0x38($s0)
/* 069C */ slti   $at, $t2, 0x3D
/* 06A0 */ bnel   $at, $zero, .L6B4
/* 06A4 */ lbu    $t5, 0x35($s0)
/* 06A8 */ sh     $t3, 0x38($s0)
/* 06AC */ sb     $t4, 0x35($s0)
/* 06B0 */ lbu    $t5, 0x35($s0)
.L6B4:
/* 06B4 */ addiu  $t8, $zero, 0x1
/* 06B8 */ bnel   $t5, $zero, .L6D4
/* 06BC */ sb     $t8, 0x34($s0)
/* 06C0 */ lbu    $t7, 0x54($s0)
/* 06C4 */ andi   $t6, $t7, 0x3
/* 06C8 */ b      .L6D4
/* 06CC */ sb     $t6, 0x34($s0)
/* 06D0 */ sb     $t8, 0x34($s0)
.L6D4:
/* 06D4 */ lw     $t9, GOT_func_800147EC($gp)
/* 06D8 */ lw     $t0, 0x8C($sp)
/* 06DC */ jalr   $t9
/* 06E0 */ lh     $a0, 0x1E($t0)
/* 06E4 */ beqz   $v0, .L6FC
/* 06E8 */ lw     $gp, 0x28($sp)
/* 06EC */ lbu    $t1, 0x57($s0)
/* 06F0 */ andi   $t9, $t1, 0x1
/* 06F4 */ bnel   $t9, $zero, .L704
/* 06F8 */ lw     $a0, 0x58($sp)
.L6FC:
/* 06FC */ sb     $zero, 0x34($s0)
/* 0700 */ lw     $a0, 0x58($sp)
.L704:
/* 0704 */ beql   $a0, $zero, .L9C4
/* 0708 */ lw     $ra, 0x2C($sp)
/* 070C */ lb     $t2, 0x37($s0)
/* 0710 */ bnel   $t2, $zero, .L9C4
/* 0714 */ lw     $ra, 0x2C($sp)
/* 0718 */ lbu    $t3, 0x34($s0)
/* 071C */ beql   $t3, $zero, .L9C4
/* 0720 */ lw     $ra, 0x2C($sp)
/* 0724 */ lb     $t4, 0x36($s0)
/* 0728 */ lw     $v0, 0x90($sp)
/* 072C */ lui    $at, 0x40A0
/* 0730 */ mtc1   $t4, $f10
/* 0734 */ mtc1   $at, $f8
/* 0738 */ lwc1   $f4, 0x10($a0)
/* 073C */ cvt.s.w $f6, $f10
/* 0740 */ lwc1   $f10, 0x10($v0)
/* 0744 */ lui    $at, 0x41C8
/* 0748 */ sub.s  $f0, $f4, $f10
/* 074C */ add.s  $f2, $f6, $f8
/* 0750 */ c.lt.s $f0, $f2
/* 0754 */ nop
/* 0758 */ bc1fl  .L9C4
/* 075C */ lw     $ra, 0x2C($sp)
/* 0760 */ mtc1   $at, $f6
/* 0764 */ lwc1   $f10, 0x74($sp)
/* 0768 */ add.s  $f8, $f2, $f6
/* 076C */ neg.s  $f4, $f8
/* 0770 */ c.lt.s $f4, $f0
/* 0774 */ nop
/* 0778 */ bc1fl  .L9C4
/* 077C */ lw     $ra, 0x2C($sp)
/* 0780 */ neg.s  $f16, $f10
/* 0784 */ lwc1   $f8, 0x78($sp)
/* 0788 */ swc1   $f16, 0x6C($sp)
/* 078C */ lwc1   $f6, 0x14($v0)
/* 0790 */ lwc1   $f12, 0xC($a0)
/* 0794 */ lwc1   $f14, 0x14($a0)
/* 0798 */ mul.s  $f4, $f6, $f8
/* 079C */ lwc1   $f6, 0xC($v0)
/* 07A0 */ mul.s  $f6, $f6, $f16
/* 07A4 */ add.s  $f18, $f6, $f4
/* 07A8 */ mul.s  $f6, $f12, $f16
/* 07AC */ nop
/* 07B0 */ mul.s  $f4, $f8, $f14
/* 07B4 */ neg.s  $f18, $f18
/* 07B8 */ add.s  $f6, $f6, $f4
/* 07BC */ add.s  $f0, $f6, $f18
/* 07C0 */ c.lt.s $f0, $f2
/* 07C4 */ nop
/* 07C8 */ bc1f   .L9C0
/* 07CC */ nop
/* 07D0 */ neg.s  $f4, $f2
/* 07D4 */ c.lt.s $f4, $f0
/* 07D8 */ nop
/* 07DC */ bc1fl  .L9C4
/* 07E0 */ lw     $ra, 0x2C($sp)
/* 07E4 */ mul.s  $f6, $f12, $f8
/* 07E8 */ lui    $at, 0x432A
/* 07EC */ mul.s  $f4, $f10, $f14
/* 07F0 */ lwc1   $f10, 0x70($sp)
/* 07F4 */ add.s  $f8, $f6, $f4
/* 07F8 */ mtc1   $zero, $f6
/* 07FC */ add.s  $f0, $f8, $f10
/* 0800 */ c.lt.s $f6, $f0
/* 0804 */ nop
/* 0808 */ bc1fl  .L9C4
/* 080C */ lw     $ra, 0x2C($sp)
/* 0810 */ mtc1   $at, $f4
/* 0814 */ nop
/* 0818 */ c.lt.s $f0, $f4
/* 081C */ nop
/* 0820 */ bc1fl  .L9C4
/* 0824 */ lw     $ra, 0x2C($sp)
/* 0828 */ swc1   $f16, 0x34($sp)
/* 082C */ swc1   $f18, 0x64($sp)
/* 0830 */ lw     $t5, 0x68($a0)
/* 0834 */ lw     $t7, 0x0($t5)
/* 0838 */ lw     $t9, 0xCC($t7)
/* 083C */ jalr   $t9
/* 0840 */ nop
/* 0844 */ addiu  $at, $zero, 0x1D7
/* 0848 */ beq    $v0, $at, .L9A8
/* 084C */ lw     $gp, 0x28($sp)
/* 0850 */ lw     $t6, GOT_D_8008C9A4($gp)
/* 0854 */ sw     $zero, 0x10($sp)
/* 0858 */ sw     $zero, 0x14($sp)
/* 085C */ lw     $t6, 0x0($t6)
/* 0860 */ sw     $zero, 0x18($sp)
/* 0864 */ lw     $a0, 0x90($sp)
/* 0868 */ lw     $t8, 0x0($t6)
/* 086C */ addiu  $a1, $zero, 0x228
/* 0870 */ addiu  $a2, $zero, 0x7F
/* 0874 */ lw     $t9, 0xC($t8)  # D_8008C9A4[2]
/* 0878 */ or     $a3, $zero, $zero
/* 087C */ jalr   $t9
/* 0880 */ nop
/* 0884 */ lw     $gp, 0x28($sp)
/* 0888 */ or     $v1, $zero, $zero
.L88C:
/* 088C */ lw     $t9, GOT_func_80023914($gp)
/* 0890 */ sw     $v1, 0x54($sp)
/* 0894 */ jalr   $t9
/* 0898 */ nop
/* 089C */ lw     $gp, 0x28($sp)
/* 08A0 */ addiu  $t0, $zero, -0x1
/* 08A4 */ sw     $t0, 0x10($sp)
/* 08A8 */ lw     $t1, GOT_D_8008C9C4($gp)
/* 08AC */ sw     $zero, 0x14($sp)
/* 08B0 */ or     $a0, $v0, $zero
/* 08B4 */ lw     $t1, 0x0($t1)
/* 08B8 */ addiu  $a1, $zero, 0x28B
/* 08BC */ or     $a2, $zero, $zero
/* 08C0 */ lw     $t2, 0x0($t1)
/* 08C4 */ addiu  $a3, $zero, 0x4
/* 08C8 */ lw     $t9, 0x8($t2)  # D_8008C9C4[1]
/* 08CC */ jalr   $t9
/* 08D0 */ nop
/* 08D4 */ lw     $v1, 0x54($sp)
/* 08D8 */ addiu  $at, $zero, 0x4
/* 08DC */ lw     $gp, 0x28($sp)
/* 08E0 */ addiu  $v1, $v1, 0x1
/* 08E4 */ bne    $v1, $at, .L88C
/* 08E8 */ nop
/* 08EC */ lw     $a0, 0x58($sp)
/* 08F0 */ lwc1   $f10, 0x6C($sp)
/* 08F4 */ lwc1   $f4, 0x78($sp)
/* 08F8 */ lwc1   $f8, 0x80($a0)
/* 08FC */ lui    $at, 0x41A0
/* 0900 */ lui    $a1, 0x6
/* 0904 */ mul.s  $f6, $f8, $f10
/* 0908 */ lwc1   $f8, 0x88($a0)
/* 090C */ mul.s  $f10, $f4, $f8
/* 0910 */ lwc1   $f8, 0x64($sp)
/* 0914 */ add.s  $f4, $f6, $f10
/* 0918 */ mtc1   $zero, $f6
/* 091C */ add.s  $f0, $f4, $f8
/* 0920 */ lwc1   $f4, 0x34($sp)
/* 0924 */ c.lt.s $f0, $f6
/* 0928 */ nop
/* 092C */ bc1fl  .L948
/* 0930 */ mtc1   $at, $f0
/* 0934 */ lui    $at, 0xC1A0
/* 0938 */ mtc1   $at, $f0
/* 093C */ b      .L94C
/* 0940 */ nop
/* 0944 */ mtc1   $at, $f0
.L948:
/* 0948 */ nop
.L94C:
/* 094C */ mul.s  $f8, $f4, $f0
/* 0950 */ lwc1   $f10, 0xC($a0)
/* 0954 */ lbu    $v0, 0x55($s0)
/* 0958 */ addiu  $at, $zero, 0x1
/* 095C */ add.s  $f6, $f10, $f8
/* 0960 */ swc1   $f6, 0x48($s0)
/* 0964 */ lwc1   $f10, 0x78($sp)
/* 0968 */ lwc1   $f4, 0x14($a0)
/* 096C */ mul.s  $f8, $f10, $f0
/* 0970 */ add.s  $f6, $f4, $f8
/* 0974 */ beqz   $v0, .L984
/* 0978 */ swc1   $f6, 0x50($s0)
/* 097C */ bnel   $v0, $at, .L9A0
/* 0980 */ addiu  $t3, $zero, 0x14
.L984:
/* 0984 */ lw     $t9, GOT_func_8003168C($gp)
/* 0988 */ ori    $a1, $a1, 0x3
/* 098C */ addiu  $a2, $s0, 0x3C
/* 0990 */ jalr   $t9
/* 0994 */ or     $a3, $zero, $zero
/* 0998 */ lw     $gp, 0x28($sp)
/* 099C */ addiu  $t3, $zero, 0x14
.L9A0:
/* 09A0 */ b      .L9C0
/* 09A4 */ sb     $t3, 0x37($s0)
.L9A8:
/* 09A8 */ lw     $t9, GOT_func_80014670($gp)
/* 09AC */ addiu  $a0, $zero, 0x468
/* 09B0 */ addiu  $a1, $zero, 0x1
/* 09B4 */ jalr   $t9
/* 09B8 */ nop
/* 09BC */ lw     $gp, 0x28($sp)
.L9C0:
/* 09C0 */ lw     $ra, 0x2C($sp)
.L9C4:
/* 09C4 */ lw     $s0, 0x24($sp)
/* 09C8 */ addiu  $sp, $sp, 0x90
/* 09CC */ jr     $ra
/* 09D0 */ nop

# export 2
glabel WCSunTempleLase_update
/* 09D4 */ sw     $a0, 0x0($sp)
/* 09D8 */ jr     $ra
/* 09DC */ nop

# export 3
glabel WCSunTempleLase_print
/* 09E0 */ sw     $a0, 0x0($sp)
/* 09E4 */ sw     $a1, 0x4($sp)
/* 09E8 */ sw     $a2, 0x8($sp)
/* 09EC */ sw     $a3, 0xC($sp)
/* 09F0 */ jr     $ra
/* 09F4 */ nop

# export 4
glabel WCSunTempleLase_free
/* 09F8 */ lui    $gp, 0x0
/* 09FC */ ori    $gp, $gp, 0x0
/* 0A00 */ nop
/* 0A04 */ addiu  $sp, $sp, -0x28
/* 0A08 */ sw     $ra, 0x1C($sp)
/* 0A0C */ sw     $gp, 0x18($sp)
/* 0A10 */ sw     $a1, 0x2C($sp)
/* 0A14 */ or     $a2, $a0, $zero
/* 0A18 */ lw     $t6, 0xB8($a2)
/* 0A1C */ sw     $t6, 0x24($sp)
/* 0A20 */ lw     $a1, 0x10($t6)
/* 0A24 */ beqz   $a1, .LA54
/* 0A28 */ nop
/* 0A2C */ lw     $t8, GOT_D_8008C9A4($gp)
/* 0A30 */ sw     $a2, 0x28($sp)
/* 0A34 */ or     $a0, $a1, $zero
/* 0A38 */ lw     $t8, 0x0($t8)
/* 0A3C */ lw     $t9, 0x0($t8)
/* 0A40 */ lw     $t9, 0x1C($t9)  # D_8008C9A4[6]
/* 0A44 */ jalr   $t9
/* 0A48 */ nop
/* 0A4C */ lw     $gp, 0x18($sp)
/* 0A50 */ lw     $a2, 0x28($sp)
.LA54:
/* 0A54 */ lw     $t0, GOT_D_8008C9B8($gp)
/* 0A58 */ or     $a0, $a2, $zero
/* 0A5C */ lw     $t0, 0x0($t0)
/* 0A60 */ lw     $t1, 0x0($t0)
/* 0A64 */ lw     $t9, 0x18($t1)  # D_8008C9B8[5]
/* 0A68 */ jalr   $t9
/* 0A6C */ nop
/* 0A70 */ lw     $gp, 0x18($sp)
/* 0A74 */ lw     $t9, GOT_dllFree($gp)
/* 0A78 */ lw     $a0, GOT_data($gp)
/* 0A7C */ jalr   $t9
/* 0A80 */ lw     $a0, %lo(data_0)($a0)
/* 0A84 */ lw     $t2, 0x24($sp)
/* 0A88 */ lw     $gp, 0x18($sp)
/* 0A8C */ lw     $a0, 0x0($t2)
/* 0A90 */ beql   $a0, $zero, .LAAC
/* 0A94 */ lw     $t3, 0x24($sp)
/* 0A98 */ lw     $t9, GOT_func_8003DA40($gp)
/* 0A9C */ jalr   $t9
/* 0AA0 */ nop
/* 0AA4 */ lw     $gp, 0x18($sp)
/* 0AA8 */ lw     $t3, 0x24($sp)
.LAAC:
/* 0AAC */ sw     $zero, 0x0($t3)
/* 0AB0 */ lw     $ra, 0x1C($sp)
/* 0AB4 */ jr     $ra
/* 0AB8 */ addiu  $sp, $sp, 0x28

# export 5
glabel WCSunTempleLase_getModelFlags
/* 0ABC */ sw     $a0, 0x0($sp)
/* 0AC0 */ or     $v0, $zero, $zero
/* 0AC4 */ jr     $ra
/* 0AC8 */ nop

# export 6
glabel WCSunTempleLase_getStateSize
/* 0ACC */ sw     $a0, 0x0($sp)
/* 0AD0 */ sw     $a1, 0x4($sp)
/* 0AD4 */ addiu  $v0, $zero, 0x58
/* 0AD8 */ jr     $ra
/* 0ADC */ nop

dll_rodata
ro_0:
    .word 0x43898000  # 275f
ro_4:
    .word 0x3D54FDF4  # 0.052f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
