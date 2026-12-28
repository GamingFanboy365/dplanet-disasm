# DLL 616 (id 0x8197): WM_MovePlatform (objects: WM_MovePlatform)
# text 0x780, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   WM_MovePlatform_ctor
dll_dtor   WM_MovePlatform_dtor
dll_export WM_MovePlatform_setup  # 0
dll_export WM_MovePlatform_control  # 1
dll_export WM_MovePlatform_update  # 2
dll_export WM_MovePlatform_print  # 3
dll_export WM_MovePlatform_free  # 4
dll_export WM_MovePlatform_getModelFlags  # 5
dll_export WM_MovePlatform_getStateSize  # 6
dll_header_end

dll_got
got_import objGetPlayer, 0x10
got_import vec3fDistanceXZ, 0x14
got_import joyClampStickY, 0x18
got_import joyClampStickX, 0x1C
got_import joyGetButtons, 0x20
got_import gDLL_partfx, 0x24
got_import hitTrackGetHeights, 0x28
got_import D_8008C958, 0x2C
got_import objDrawModel, 0x30
dll_gp_relocs
    .word WM_MovePlatform_setup
    .word WM_MovePlatform_control
    .word WM_MovePlatform_print
dll_data_relocs
dll_got_end

dll_text

glabel WM_MovePlatform_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WM_MovePlatform_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WM_MovePlatform_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lui    $at, 0x3E80
/* 002C */ mtc1   $at, $f6
/* 0030 */ lwc1   $f4, 0x8($a0)
/* 0034 */ lw     $v0, 0xB8($a0)
/* 0038 */ mtc1   $zero, $f18
/* 003C */ mul.s  $f8, $f4, $f6
/* 0040 */ swc1   $f8, 0x8($a0)
/* 0044 */ lb     $t6, 0x18($a1)
/* 0048 */ sll    $t7, $t6, 8
/* 004C */ sh     $t7, 0x0($a0)
/* 0050 */ lh     $t8, 0x1A($a1)
/* 0054 */ sb     $zero, 0x8($v0)
/* 0058 */ swc1   $f18, 0x4($v0)
/* 005C */ mtc1   $t8, $f10
/* 0060 */ nop
/* 0064 */ cvt.s.w $f16, $f10
/* 0068 */ swc1   $f16, 0x0($v0)
/* 006C */ jr     $ra
/* 0070 */ nop

# export 1
glabel WM_MovePlatform_control
/* 0074 */ lui    $gp, 0x0
/* 0078 */ ori    $gp, $gp, 0x0
/* 007C */ nop
/* 0080 */ addiu  $sp, $sp, -0x90
/* 0084 */ sw     $s0, 0x24($sp)
/* 0088 */ or     $s0, $a0, $zero
/* 008C */ sw     $ra, 0x2C($sp)
/* 0090 */ sw     $gp, 0x28($sp)
/* 0094 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0098 */ lw     $t6, 0xB8($s0)
/* 009C */ jalr   $t9
/* 00A0 */ sw     $t6, 0x8C($sp)
/* 00A4 */ lw     $gp, 0x28($sp)
/* 00A8 */ lui    $at, 0x3F80
/* 00AC */ mtc1   $at, $f4
/* 00B0 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 00B4 */ mtc1   $zero, $f6
/* 00B8 */ sw     $zero, 0x78($sp)
/* 00BC */ addiu  $a0, $v0, 0x18
/* 00C0 */ addiu  $a1, $s0, 0x18
/* 00C4 */ sw     $v0, 0x88($sp)
/* 00C8 */ swc1   $f4, 0x7C($sp)
/* 00CC */ jalr   $t9
/* 00D0 */ swc1   $f6, 0x64($sp)
/* 00D4 */ lw     $a1, 0x8C($sp)
/* 00D8 */ lw     $gp, 0x28($sp)
/* 00DC */ lw     $v1, 0x88($sp)
/* 00E0 */ lwc1   $f8, 0x0($a1)
/* 00E4 */ addiu  $at, $zero, 0x1
/* 00E8 */ c.lt.s $f0, $f8
/* 00EC */ nop
/* 00F0 */ bc1fl  .L110
/* 00F4 */ lbu    $v0, 0x8($a1)
/* 00F8 */ lbu    $t7, 0x8($a1)
/* 00FC */ addiu  $t8, $zero, 0x1
/* 0100 */ bnel   $t7, $zero, .L110
/* 0104 */ lbu    $v0, 0x8($a1)
/* 0108 */ sb     $t8, 0x8($a1)
/* 010C */ lbu    $v0, 0x8($a1)
.L110:
/* 0110 */ beql   $v0, $zero, .L6D4
/* 0114 */ lw     $ra, 0x2C($sp)
/* 0118 */ bnel   $v0, $at, .L6D4
/* 011C */ lw     $ra, 0x2C($sp)
/* 0120 */ lwc1   $f10, 0xC($s0)
/* 0124 */ lw     $at, GOT_ro($gp)
/* 0128 */ or     $a0, $zero, $zero
/* 012C */ swc1   $f10, 0xC($v1)
/* 0130 */ lwc1   $f4, 0x10($s0)
/* 0134 */ swc1   $f4, 0x10($v1)
/* 0138 */ lwc1   $f6, 0x14($s0)
/* 013C */ swc1   $f6, 0x14($v1)
/* 0140 */ lwc1   $f8, 0x28($s0)
/* 0144 */ lwc1   $f10, %lo(ro_0)($at)
/* 0148 */ add.s  $f4, $f8, $f10
/* 014C */ swc1   $f4, 0x28($s0)
/* 0150 */ lw     $t9, GOT_joyClampStickY($gp)
/* 0154 */ jalr   $t9
/* 0158 */ nop
/* 015C */ lw     $gp, 0x28($sp)
/* 0160 */ mtc1   $v0, $f6
/* 0164 */ or     $a0, $zero, $zero
/* 0168 */ lw     $at, GOT_ro($gp)
/* 016C */ cvt.s.w $f8, $f6
/* 0170 */ lwc1   $f6, 0x24($s0)
/* 0174 */ lwc1   $f10, %lo(ro_4)($at)
/* 0178 */ mul.s  $f4, $f8, $f10
/* 017C */ add.s  $f8, $f6, $f4
/* 0180 */ swc1   $f8, 0x24($s0)
/* 0184 */ lw     $t9, GOT_joyClampStickX($gp)
/* 0188 */ jalr   $t9
/* 018C */ nop
/* 0190 */ lw     $gp, 0x28($sp)
/* 0194 */ mtc1   $v0, $f10
/* 0198 */ or     $a0, $zero, $zero
/* 019C */ lw     $at, GOT_ro($gp)
/* 01A0 */ cvt.s.w $f6, $f10
/* 01A4 */ lwc1   $f10, 0x2C($s0)
/* 01A8 */ lwc1   $f4, %lo(ro_8)($at)
/* 01AC */ mul.s  $f8, $f6, $f4
/* 01B0 */ add.s  $f6, $f10, $f8
/* 01B4 */ swc1   $f6, 0x2C($s0)
/* 01B8 */ lw     $t9, GOT_joyGetButtons($gp)
/* 01BC */ jalr   $t9
/* 01C0 */ nop
/* 01C4 */ andi   $t9, $v0, 0x200
/* 01C8 */ beqz   $t9, .L438
/* 01CC */ lw     $gp, 0x28($sp)
/* 01D0 */ lw     $v0, 0x8C($sp)
/* 01D4 */ lw     $at, GOT_ro($gp)
/* 01D8 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 01DC */ lwc1   $f4, 0x4($v0)
/* 01E0 */ lwc1   $f10, %lo(ro_C)($at)
/* 01E4 */ lui    $at, 0x4080
/* 01E8 */ addiu  $t0, $zero, -0x1
/* 01EC */ add.s  $f8, $f4, $f10
/* 01F0 */ mtc1   $at, $f4
/* 01F4 */ or     $a0, $s0, $zero
/* 01F8 */ addiu  $a1, $zero, 0x1A5
/* 01FC */ swc1   $f8, 0x4($v0)
/* 0200 */ lwc1   $f6, 0x4($v0)
/* 0204 */ lw     $t1, 0x0($t1)
/* 0208 */ sw     $zero, 0x14($sp)
/* 020C */ mul.s  $f10, $f6, $f4
/* 0210 */ sw     $t0, 0x10($sp)
/* 0214 */ addiu  $a2, $sp, 0x4C
/* 0218 */ addiu  $a3, $zero, 0x2
/* 021C */ swc1   $f10, 0x54($sp)
/* 0220 */ lw     $t2, 0x0($t1)
/* 0224 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0228 */ jalr   $t9
/* 022C */ nop
/* 0230 */ lw     $gp, 0x28($sp)
/* 0234 */ addiu  $t3, $zero, -0x1
/* 0238 */ sw     $t3, 0x10($sp)
/* 023C */ lw     $t4, GOT_gDLL_partfx($gp)
/* 0240 */ sw     $zero, 0x14($sp)
/* 0244 */ or     $a0, $s0, $zero
/* 0248 */ lw     $t4, 0x0($t4)
/* 024C */ addiu  $a1, $zero, 0x1A5
/* 0250 */ addiu  $a2, $sp, 0x4C
/* 0254 */ lw     $t5, 0x0($t4)
/* 0258 */ addiu  $a3, $zero, 0x2
/* 025C */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 0260 */ jalr   $t9
/* 0264 */ nop
/* 0268 */ lw     $gp, 0x28($sp)
/* 026C */ addiu  $t6, $zero, -0x1
/* 0270 */ sw     $t6, 0x10($sp)
/* 0274 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 0278 */ sw     $zero, 0x14($sp)
/* 027C */ or     $a0, $s0, $zero
/* 0280 */ lw     $t7, 0x0($t7)
/* 0284 */ addiu  $a1, $zero, 0x1A5
/* 0288 */ addiu  $a2, $sp, 0x4C
/* 028C */ lw     $t8, 0x0($t7)
/* 0290 */ addiu  $a3, $zero, 0x2
/* 0294 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0298 */ jalr   $t9
/* 029C */ nop
/* 02A0 */ lw     $gp, 0x28($sp)
/* 02A4 */ addiu  $t0, $zero, -0x1
/* 02A8 */ sw     $t0, 0x10($sp)
/* 02AC */ lw     $t1, GOT_gDLL_partfx($gp)
/* 02B0 */ sw     $zero, 0x14($sp)
/* 02B4 */ or     $a0, $s0, $zero
/* 02B8 */ lw     $t1, 0x0($t1)
/* 02BC */ addiu  $a1, $zero, 0x1A5
/* 02C0 */ addiu  $a2, $sp, 0x4C
/* 02C4 */ lw     $t2, 0x0($t1)
/* 02C8 */ addiu  $a3, $zero, 0x2
/* 02CC */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 02D0 */ jalr   $t9
/* 02D4 */ nop
/* 02D8 */ lw     $gp, 0x28($sp)
/* 02DC */ addiu  $t3, $zero, -0x1
/* 02E0 */ sw     $t3, 0x10($sp)
/* 02E4 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 02E8 */ sw     $zero, 0x14($sp)
/* 02EC */ or     $a0, $s0, $zero
/* 02F0 */ lw     $t4, 0x0($t4)
/* 02F4 */ addiu  $a1, $zero, 0x1A5
/* 02F8 */ addiu  $a2, $sp, 0x4C
/* 02FC */ lw     $t5, 0x0($t4)
/* 0300 */ addiu  $a3, $zero, 0x2
/* 0304 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 0308 */ jalr   $t9
/* 030C */ nop
/* 0310 */ lw     $gp, 0x28($sp)
/* 0314 */ addiu  $t6, $zero, -0x1
/* 0318 */ sw     $t6, 0x10($sp)
/* 031C */ lw     $t7, GOT_gDLL_partfx($gp)
/* 0320 */ sw     $zero, 0x14($sp)
/* 0324 */ or     $a0, $s0, $zero
/* 0328 */ lw     $t7, 0x0($t7)
/* 032C */ addiu  $a1, $zero, 0x1A5
/* 0330 */ addiu  $a2, $sp, 0x4C
/* 0334 */ lw     $t8, 0x0($t7)
/* 0338 */ addiu  $a3, $zero, 0x2
/* 033C */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0340 */ jalr   $t9
/* 0344 */ nop
/* 0348 */ lw     $gp, 0x28($sp)
/* 034C */ addiu  $t0, $zero, -0x1
/* 0350 */ sw     $t0, 0x10($sp)
/* 0354 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 0358 */ sw     $zero, 0x14($sp)
/* 035C */ or     $a0, $s0, $zero
/* 0360 */ lw     $t1, 0x0($t1)
/* 0364 */ addiu  $a1, $zero, 0x1A5
/* 0368 */ addiu  $a2, $sp, 0x4C
/* 036C */ lw     $t2, 0x0($t1)
/* 0370 */ addiu  $a3, $zero, 0x2
/* 0374 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0378 */ jalr   $t9
/* 037C */ nop
/* 0380 */ lw     $gp, 0x28($sp)
/* 0384 */ addiu  $t3, $zero, -0x1
/* 0388 */ sw     $t3, 0x10($sp)
/* 038C */ lw     $t4, GOT_gDLL_partfx($gp)
/* 0390 */ sw     $zero, 0x14($sp)
/* 0394 */ or     $a0, $s0, $zero
/* 0398 */ lw     $t4, 0x0($t4)
/* 039C */ addiu  $a1, $zero, 0x1A5
/* 03A0 */ addiu  $a2, $sp, 0x4C
/* 03A4 */ lw     $t5, 0x0($t4)
/* 03A8 */ addiu  $a3, $zero, 0x2
/* 03AC */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 03B0 */ jalr   $t9
/* 03B4 */ nop
/* 03B8 */ lw     $gp, 0x28($sp)
/* 03BC */ addiu  $t6, $zero, -0x1
/* 03C0 */ sw     $t6, 0x10($sp)
/* 03C4 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 03C8 */ sw     $zero, 0x14($sp)
/* 03CC */ or     $a0, $s0, $zero
/* 03D0 */ lw     $t7, 0x0($t7)
/* 03D4 */ addiu  $a1, $zero, 0x1A5
/* 03D8 */ addiu  $a2, $sp, 0x4C
/* 03DC */ lw     $t8, 0x0($t7)
/* 03E0 */ addiu  $a3, $zero, 0x2
/* 03E4 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 03E8 */ jalr   $t9
/* 03EC */ nop
/* 03F0 */ lw     $gp, 0x28($sp)
/* 03F4 */ addiu  $t0, $zero, -0x1
/* 03F8 */ sw     $t0, 0x10($sp)
/* 03FC */ lw     $t1, GOT_gDLL_partfx($gp)
/* 0400 */ sw     $zero, 0x14($sp)
/* 0404 */ or     $a0, $s0, $zero
/* 0408 */ lw     $t1, 0x0($t1)
/* 040C */ addiu  $a1, $zero, 0x1A5
/* 0410 */ addiu  $a2, $sp, 0x4C
/* 0414 */ lw     $t2, 0x0($t1)
/* 0418 */ addiu  $a3, $zero, 0x2
/* 041C */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0420 */ jalr   $t9
/* 0424 */ nop
/* 0428 */ lw     $t3, 0x8C($sp)
/* 042C */ lw     $gp, 0x28($sp)
/* 0430 */ b      .L468
/* 0434 */ lwc1   $f0, 0x4($t3)
.L438:
/* 0438 */ lw     $t4, 0x8C($sp)
/* 043C */ mtc1   $zero, $f8
/* 0440 */ lwc1   $f0, 0x4($t4)
/* 0444 */ c.le.s $f8, $f0
/* 0448 */ nop
/* 044C */ bc1fl  .L46C
/* 0450 */ lwc1   $f10, 0x28($s0)
/* 0454 */ lw     $at, GOT_ro($gp)
/* 0458 */ lwc1   $f6, %lo(ro_10)($at)
/* 045C */ sub.s  $f4, $f0, $f6
/* 0460 */ swc1   $f4, 0x4($t4)
/* 0464 */ mov.s  $f0, $f4
.L468:
/* 0468 */ lwc1   $f10, 0x28($s0)
.L46C:
/* 046C */ lw     $at, GOT_ro($gp)
/* 0470 */ lw     $a1, 0xC($s0)
/* 0474 */ add.s  $f8, $f10, $f0
/* 0478 */ lw     $a2, 0x10($s0)
/* 047C */ lw     $a3, 0x14($s0)
/* 0480 */ addiu  $t5, $sp, 0x78
/* 0484 */ swc1   $f8, 0x28($s0)
/* 0488 */ lw     $t9, GOT_hitTrackGetHeights($gp)
/* 048C */ lwc1   $f12, %lo(ro_14)($at)
/* 0490 */ sw     $zero, 0x18($sp)
/* 0494 */ sw     $zero, 0x14($sp)
/* 0498 */ sw     $t5, 0x10($sp)
/* 049C */ or     $a0, $s0, $zero
/* 04A0 */ jalr   $t9
/* 04A4 */ swc1   $f12, 0x6C($sp)
/* 04A8 */ lw     $gp, 0x28($sp)
/* 04AC */ lwc1   $f12, 0x6C($sp)
/* 04B0 */ blez   $v0, .L520
/* 04B4 */ or     $a1, $v0, $zero
/* 04B8 */ lui    $at, 0xBF80
/* 04BC */ mtc1   $at, $f18
/* 04C0 */ mtc1   $zero, $f14
/* 04C4 */ lwc1   $f16, 0x10($s0)
/* 04C8 */ or     $v1, $zero, $zero
/* 04CC */ lw     $a0, 0x78($sp)
/* 04D0 */ sll    $a2, $a1, 2
.L4D4:
/* 04D4 */ lw     $t6, 0x0($a0)
/* 04D8 */ addiu  $v1, $v1, 0x4
/* 04DC */ slt    $at, $v1, $a2
/* 04E0 */ lwc1   $f6, 0x0($t6)
/* 04E4 */ sub.s  $f2, $f6, $f16
/* 04E8 */ c.lt.s $f2, $f14
/* 04EC */ mov.s  $f0, $f2
/* 04F0 */ bc1fl  .L504
/* 04F4 */ c.lt.s $f0, $f12
/* 04F8 */ mul.s  $f0, $f0, $f18
/* 04FC */ nop
/* 0500 */ c.lt.s $f0, $f12
.L504:
/* 0504 */ nop
/* 0508 */ bc1f   .L518
/* 050C */ nop
/* 0510 */ mov.s  $f12, $f0
/* 0514 */ swc1   $f2, 0x64($sp)
.L518:
/* 0518 */ bnez   $at, .L4D4
/* 051C */ addiu  $a0, $a0, 0x4
.L520:
/* 0520 */ lui    $at, 0xBF80
/* 0524 */ mtc1   $at, $f18
/* 0528 */ beqz   $v0, .L59C
/* 052C */ lui    $at, 0xC120
/* 0530 */ mtc1   $at, $f4
/* 0534 */ lwc1   $f10, 0x64($sp)
/* 0538 */ lui    $at, 0xC1F0
/* 053C */ c.lt.s $f4, $f10
/* 0540 */ lwc1   $f10, 0x64($sp)
/* 0544 */ bc1fl  .L57C
/* 0548 */ mtc1   $at, $f4
/* 054C */ mtc1   $zero, $f16
/* 0550 */ lwc1   $f8, 0x28($s0)
/* 0554 */ lui    $at, 0x41A0
/* 0558 */ mtc1   $at, $f6
/* 055C */ c.lt.s $f8, $f16
/* 0560 */ nop
/* 0564 */ bc1f   .L570
/* 0568 */ nop
/* 056C */ swc1   $f16, 0x28($s0)
.L570:
/* 0570 */ b      .L59C
/* 0574 */ swc1   $f6, 0x7C($sp)
/* 0578 */ mtc1   $at, $f4
.L57C:
/* 057C */ lui    $at, 0x4120
/* 0580 */ c.lt.s $f4, $f10
/* 0584 */ nop
/* 0588 */ bc1fl  .L5A0
/* 058C */ lwc1   $f2, 0x24($s0)
/* 0590 */ mtc1   $at, $f8
/* 0594 */ nop
/* 0598 */ swc1   $f8, 0x7C($sp)
.L59C:
/* 059C */ lwc1   $f2, 0x24($s0)
.L5A0:
/* 05A0 */ lw     $at, GOT_ro($gp)
/* 05A4 */ mtc1   $zero, $f16
/* 05A8 */ mul.s  $f6, $f2, $f2
/* 05AC */ lwc1   $f14, %lo(ro_18)($at)
/* 05B0 */ c.lt.s $f16, $f2
/* 05B4 */ lwc1   $f10, 0x7C($sp)
/* 05B8 */ mul.s  $f4, $f6, $f14
/* 05BC */ nop
/* 05C0 */ mul.s  $f0, $f4, $f10
/* 05C4 */ bc1f   .L5D4
/* 05C8 */ nop
/* 05CC */ mul.s  $f0, $f0, $f18
/* 05D0 */ nop
.L5D4:
/* 05D4 */ lwc1   $f12, 0x2C($s0)
/* 05D8 */ add.s  $f8, $f2, $f0
/* 05DC */ mul.s  $f6, $f12, $f12
/* 05E0 */ c.lt.s $f16, $f12
/* 05E4 */ swc1   $f8, 0x24($s0)
/* 05E8 */ lwc1   $f10, 0x7C($sp)
/* 05EC */ mul.s  $f4, $f6, $f14
/* 05F0 */ nop
/* 05F4 */ mul.s  $f0, $f4, $f10
/* 05F8 */ bc1f   .L608
/* 05FC */ nop
/* 0600 */ mul.s  $f0, $f0, $f18
/* 0604 */ nop
.L608:
/* 0608 */ add.s  $f8, $f12, $f0
/* 060C */ or     $a0, $zero, $zero
/* 0610 */ swc1   $f8, 0x2C($s0)
/* 0614 */ lw     $t9, GOT_joyGetButtons($gp)
/* 0618 */ jalr   $t9
/* 061C */ nop
/* 0620 */ lui    $at, 0xBF80
/* 0624 */ mtc1   $at, $f18
/* 0628 */ andi   $t7, $v0, 0x200
/* 062C */ beqz   $t7, .L644
/* 0630 */ lw     $gp, 0x28($sp)
/* 0634 */ lui    $at, 0x3F80
/* 0638 */ mtc1   $at, $f6
/* 063C */ nop
/* 0640 */ swc1   $f6, 0x7C($sp)
.L644:
/* 0644 */ lwc1   $f2, 0x28($s0)
/* 0648 */ lw     $at, GOT_ro($gp)
/* 064C */ lwc1   $f6, 0x7C($sp)
/* 0650 */ mul.s  $f4, $f2, $f2
/* 0654 */ lwc1   $f10, %lo(ro_1C)($at)
/* 0658 */ mul.s  $f8, $f4, $f10
/* 065C */ mtc1   $zero, $f4
/* 0660 */ nop
/* 0664 */ c.lt.s $f4, $f2
/* 0668 */ mul.s  $f0, $f8, $f6
/* 066C */ bc1fl  .L680
/* 0670 */ add.s  $f10, $f2, $f0
/* 0674 */ mul.s  $f0, $f0, $f18
/* 0678 */ nop
/* 067C */ add.s  $f10, $f2, $f0
.L680:
/* 0680 */ lw     $v0, GOT_D_8008C958($gp)
/* 0684 */ lwc1   $f8, 0x24($s0)
/* 0688 */ swc1   $f10, 0x28($s0)
/* 068C */ lwc1   $f6, 0x0($v0)
/* 0690 */ lwc1   $f10, 0xC($s0)
/* 0694 */ mul.s  $f4, $f8, $f6
/* 0698 */ lwc1   $f6, 0x28($s0)
/* 069C */ add.s  $f8, $f10, $f4
/* 06A0 */ swc1   $f8, 0xC($s0)
/* 06A4 */ lwc1   $f10, 0x0($v0)
/* 06A8 */ lwc1   $f8, 0x10($s0)
/* 06AC */ mul.s  $f4, $f6, $f10
/* 06B0 */ lwc1   $f10, 0x2C($s0)
/* 06B4 */ add.s  $f6, $f8, $f4
/* 06B8 */ swc1   $f6, 0x10($s0)
/* 06BC */ lwc1   $f8, 0x0($v0)
/* 06C0 */ lwc1   $f6, 0x14($s0)
/* 06C4 */ mul.s  $f4, $f10, $f8
/* 06C8 */ add.s  $f10, $f6, $f4
/* 06CC */ swc1   $f10, 0x14($s0)
/* 06D0 */ lw     $ra, 0x2C($sp)
.L6D4:
/* 06D4 */ lw     $s0, 0x24($sp)
/* 06D8 */ addiu  $sp, $sp, 0x90
/* 06DC */ jr     $ra
/* 06E0 */ nop

# export 2
glabel WM_MovePlatform_update
/* 06E4 */ sw     $a0, 0x0($sp)
/* 06E8 */ jr     $ra
/* 06EC */ nop

# export 3
glabel WM_MovePlatform_print
/* 06F0 */ lui    $gp, 0x0
/* 06F4 */ ori    $gp, $gp, 0x0
/* 06F8 */ nop
/* 06FC */ addiu  $sp, $sp, -0x28
/* 0700 */ sw     $ra, 0x24($sp)
/* 0704 */ sw     $gp, 0x20($sp)
/* 0708 */ lb     $t6, 0x3F($sp)
/* 070C */ lw     $t7, 0x38($sp)
/* 0710 */ lui    $at, 0x3F80
/* 0714 */ beql   $t6, $zero, .L738
/* 0718 */ lw     $ra, 0x24($sp)
/* 071C */ lw     $t9, GOT_objDrawModel($gp)
/* 0720 */ mtc1   $at, $f18
/* 0724 */ sw     $t7, 0x10($sp)
/* 0728 */ jalr   $t9
/* 072C */ swc1   $f18, 0x14($sp)
/* 0730 */ lw     $gp, 0x20($sp)
/* 0734 */ lw     $ra, 0x24($sp)
.L738:
/* 0738 */ addiu  $sp, $sp, 0x28
/* 073C */ jr     $ra
/* 0740 */ nop

# export 4
glabel WM_MovePlatform_free
/* 0744 */ sw     $a0, 0x0($sp)
/* 0748 */ sw     $a1, 0x4($sp)
/* 074C */ jr     $ra
/* 0750 */ nop

# export 5
glabel WM_MovePlatform_getModelFlags
/* 0754 */ sw     $a0, 0x0($sp)
/* 0758 */ or     $v0, $zero, $zero
/* 075C */ jr     $ra
/* 0760 */ nop

# export 6
glabel WM_MovePlatform_getStateSize
/* 0764 */ sw     $a0, 0x0($sp)
/* 0768 */ sw     $a1, 0x4($sp)
/* 076C */ addiu  $v0, $zero, 0xC
/* 0770 */ jr     $ra
/* 0774 */ nop
/* 0778 */ nop
/* 077C */ nop

dll_rodata
ro_0:
    .word 0xBD23D70A  # -0.04f
ro_4:
    .word 0x3A83126F  # 0.001f
ro_8:
    .word 0x3A83126F  # 0.001f
ro_C:
    .word 0x3AC49BA6  # 0.0015f
ro_10:
    .word 0x3BA3D70A  # 0.005f
ro_14:
    .word 0x461C4000  # 10000f
ro_18:
    .word 0x3D3B6ED6  # 0.04576f
ro_1C:
    .word 0x3D54FDF3  # 0.052f
