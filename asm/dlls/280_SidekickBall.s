# DLL 280 (id 0x8047): SidekickBall (objects: SidekickBall)
# text 0xB60, rodata 0x50, data 0x10, bss 0x0
.include "dll.inc"

dll_header 10, 1, 1
dll_ctor   SidekickBall_ctor
dll_dtor   SidekickBall_dtor
dll_export SidekickBall_setup  # 0
dll_export SidekickBall_control  # 1
dll_export SidekickBall_update  # 2
dll_export SidekickBall_print  # 3
dll_export SidekickBall_free  # 4
dll_export SidekickBall_getModelFlags  # 5
dll_export SidekickBall_getStateSize  # 6
dll_export SidekickBall_throw  # 7
dll_export SidekickBall_pickUp  # 8
dll_export SidekickBall_isLying  # 9
dll_header_end

dll_got
got_import bzero, 0x10
got_import objGetPlayer, 0x14
got_import gDLL_objcollide, 0x18
got_import func_800267A4, 0x1C
got_import objAllocMessages, 0x20
got_import bitTableSet, 0x24
got_import D_8008C958, 0x28
got_import objMove, 0x2C
got_import sqrtf, 0x30
got_import gDLL_amsfx, 0x34
got_import gDLL_walkgroups, 0x38
got_import objHitsOn, 0x3C
got_import objPopMessage, 0x40
got_import gDLL_animseq, 0x44
got_import objSendMessage, 0x48
got_import objDelete, 0x4C
got_import objDrawModel, 0x50
dll_gp_relocs
    .word SidekickBall_setup
    .word SidekickBall_collide
    .word SidekickBall_fly
    .word SidekickBall_control
    .word SidekickBall_print
    .word SidekickBall_free
    .word SidekickBall_throw
    .word SidekickBall_pickUp
dll_data_relocs
dll_got_end

dll_text

glabel SidekickBall_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SidekickBall_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SidekickBall_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x40
/* 0028 */ sw     $s0, 0x20($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $s1, 0x24($sp)
/* 003C */ sw     $a1, 0x44($sp)
/* 0040 */ sw     $a2, 0x48($sp)
/* 0044 */ lw     $t9, GOT_bzero($gp)
/* 0048 */ lw     $s1, 0xB8($s0)
/* 004C */ addiu  $t6, $zero, 0x5
/* 0050 */ sb     $t6, 0x37($sp)
/* 0054 */ addiu  $a1, $zero, 0x270
/* 0058 */ jalr   $t9
/* 005C */ or     $a0, $s1, $zero
/* 0060 */ lw     $gp, 0x28($sp)
/* 0064 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0068 */ jalr   $t9
/* 006C */ nop
/* 0070 */ mtc1   $zero, $f0
/* 0074 */ lw     $gp, 0x28($sp)
/* 0078 */ sb     $zero, 0x26C($s1)
/* 007C */ swc1   $f0, 0x264($s1)
/* 0080 */ swc1   $f0, 0x268($s1)
/* 0084 */ lh     $t7, 0x6($s0)
/* 0088 */ lhu    $t9, 0xB0($s0)
/* 008C */ or     $a0, $v0, $zero
/* 0090 */ ori    $t8, $t7, 0x4000
/* 0094 */ ori    $t0, $t9, 0x6000
/* 0098 */ sh     $t8, 0x6($s0)
/* 009C */ beqz   $v0, .LC0
/* 00A0 */ sh     $t0, 0xB0($s0)
/* 00A4 */ lw     $t1, 0x68($v0)
/* 00A8 */ or     $a1, $s0, $zero
/* 00AC */ lw     $t2, 0x0($t1)
/* 00B0 */ lw     $t9, 0x28($t2)
/* 00B4 */ jalr   $t9
/* 00B8 */ nop
/* 00BC */ lw     $gp, 0x28($sp)
.LC0:
/* 00C0 */ lbu    $t3, 0xAF($s0)
/* 00C4 */ lw     $t5, 0x54($s0)
/* 00C8 */ lw     $t7, GOT_gDLL_objcollide($gp)
/* 00CC */ ori    $t4, $t3, 0x8
/* 00D0 */ sb     $t4, 0xAF($s0)
/* 00D4 */ lh     $t6, 0x52($t5)
/* 00D8 */ lui    $a2, 0x4
/* 00DC */ ori    $a2, $a2, 0x2
/* 00E0 */ mtc1   $t6, $f4
/* 00E4 */ or     $a0, $s1, $zero
/* 00E8 */ or     $a1, $zero, $zero
/* 00EC */ cvt.s.w $f6, $f4
/* 00F0 */ addiu  $a3, $zero, 0x1
/* 00F4 */ swc1   $f6, 0x260($s1)
/* 00F8 */ lw     $t7, 0x0($t7)
/* 00FC */ lw     $t8, 0x0($t7)
/* 0100 */ lw     $t9, 0x4($t8)  # gDLL_objcollide[0]
/* 0104 */ jalr   $t9
/* 0108 */ nop
/* 010C */ lw     $gp, 0x28($sp)
/* 0110 */ addiu  $t0, $sp, 0x37
/* 0114 */ sw     $t0, 0x10($sp)
/* 0118 */ lw     $t1, GOT_gDLL_objcollide($gp)
/* 011C */ lw     $a2, GOT_data($gp)
/* 0120 */ or     $a0, $s1, $zero
/* 0124 */ lw     $t1, 0x0($t1)
/* 0128 */ addiu  $a1, $zero, 0x1
/* 012C */ addiu  $a3, $s1, 0x260
/* 0130 */ lw     $t2, 0x0($t1)
/* 0134 */ addiu  $a2, $a2, %lo(data_0)
/* 0138 */ lw     $t9, 0xC($t2)  # gDLL_objcollide[2]
/* 013C */ jalr   $t9
/* 0140 */ nop
/* 0144 */ lw     $gp, 0x28($sp)
/* 0148 */ or     $a0, $s0, $zero
/* 014C */ lw     $t9, GOT_func_800267A4($gp)
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lw     $gp, 0x28($sp)
/* 015C */ sb     $zero, 0x257($s1)
/* 0160 */ or     $a0, $s0, $zero
/* 0164 */ lw     $t9, GOT_objAllocMessages($gp)
/* 0168 */ addiu  $a1, $zero, 0x1
/* 016C */ jalr   $t9
/* 0170 */ nop
/* 0174 */ lw     $gp, 0x28($sp)
/* 0178 */ addiu  $a0, $zero, 0x3F8
/* 017C */ or     $a1, $zero, $zero
/* 0180 */ lw     $t9, GOT_bitTableSet($gp)
/* 0184 */ jalr   $t9
/* 0188 */ nop
/* 018C */ lw     $gp, 0x28($sp)
/* 0190 */ lw     $ra, 0x2C($sp)
/* 0194 */ lw     $s0, 0x20($sp)
/* 0198 */ lw     $s1, 0x24($sp)
/* 019C */ jr     $ra
/* 01A0 */ addiu  $sp, $sp, 0x40

# runs the collision for the ball
glabel SidekickBall_collide
/* 01A4 */ lui    $gp, 0x0
/* 01A8 */ ori    $gp, $gp, 0x0
/* 01AC */ nop
/* 01B0 */ addiu  $sp, $sp, -0x20
/* 01B4 */ sw     $ra, 0x1C($sp)
/* 01B8 */ sw     $gp, 0x18($sp)
/* 01BC */ sw     $a0, 0x20($sp)
/* 01C0 */ sw     $a1, 0x24($sp)
/* 01C4 */ lw     $t6, GOT_gDLL_objcollide($gp)
/* 01C8 */ lw     $a2, GOT_D_8008C958($gp)
/* 01CC */ lw     $a0, 0x20($sp)
/* 01D0 */ lw     $t6, 0x0($t6)
/* 01D4 */ lw     $a1, 0x24($sp)
/* 01D8 */ lw     $a2, 0x0($a2)
/* 01DC */ lw     $t7, 0x0($t6)
/* 01E0 */ lw     $t9, 0x10($t7)  # gDLL_objcollide[3]
/* 01E4 */ jalr   $t9
/* 01E8 */ nop
/* 01EC */ lw     $gp, 0x18($sp)
/* 01F0 */ lw     $a0, 0x20($sp)
/* 01F4 */ lw     $a1, 0x24($sp)
/* 01F8 */ lw     $t8, GOT_gDLL_objcollide($gp)
/* 01FC */ lw     $t8, 0x0($t8)
/* 0200 */ lw     $t0, 0x0($t8)
/* 0204 */ lw     $t9, 0x14($t0)  # gDLL_objcollide[4]
/* 0208 */ jalr   $t9
/* 020C */ nop
/* 0210 */ lw     $gp, 0x18($sp)
/* 0214 */ lw     $a0, 0x20($sp)
/* 0218 */ lw     $a1, 0x24($sp)
/* 021C */ lw     $t1, GOT_gDLL_objcollide($gp)
/* 0220 */ lw     $a2, GOT_D_8008C958($gp)
/* 0224 */ lw     $t1, 0x0($t1)
/* 0228 */ lw     $a2, 0x0($a2)
/* 022C */ lw     $t2, 0x0($t1)
/* 0230 */ lw     $t9, 0x18($t2)  # gDLL_objcollide[5]
/* 0234 */ jalr   $t9
/* 0238 */ nop
/* 023C */ lw     $gp, 0x18($sp)
/* 0240 */ lw     $ra, 0x1C($sp)
/* 0244 */ addiu  $sp, $sp, 0x20
/* 0248 */ jr     $ra
/* 024C */ nop

# gravity, bouncing with sound, rolling; returns 1 when it lies on walkable ground
glabel SidekickBall_fly
/* 0250 */ lui    $gp, 0x0
/* 0254 */ ori    $gp, $gp, 0x0
/* 0258 */ nop
/* 025C */ addiu  $sp, $sp, -0x58
/* 0260 */ sw     $s0, 0x28($sp)
/* 0264 */ or     $s0, $a0, $zero
/* 0268 */ sw     $ra, 0x34($sp)
/* 026C */ sw     $gp, 0x30($sp)
/* 0270 */ sw     $s1, 0x2C($sp)
/* 0274 */ lw     $v0, GOT_D_8008C958($gp)
/* 0278 */ lw     $at, GOT_ro($gp)
/* 027C */ lwc1   $f6, 0x0($v0)
/* 0280 */ lwc1   $f10, 0x28($s0)
/* 0284 */ lwc1   $f4, %lo(ro_20)($at)
/* 0288 */ lwc1   $f18, 0x24($s0)
/* 028C */ lw     $s1, 0xB8($s0)
/* 0290 */ mul.s  $f8, $f4, $f6
/* 0294 */ or     $a0, $s0, $zero
/* 0298 */ sub.s  $f16, $f10, $f8
/* 029C */ lwc1   $f8, 0x2C($s0)
/* 02A0 */ swc1   $f16, 0x28($s0)
/* 02A4 */ lwc1   $f0, 0x0($v0)
/* 02A8 */ lwc1   $f6, 0x28($s0)
/* 02AC */ lw     $t9, GOT_objMove($gp)
/* 02B0 */ mul.s  $f4, $f18, $f0
/* 02B4 */ nop
/* 02B8 */ mul.s  $f10, $f6, $f0
/* 02BC */ nop
/* 02C0 */ mul.s  $f16, $f8, $f0
/* 02C4 */ mfc1   $a1, $f4
/* 02C8 */ mfc1   $a2, $f10
/* 02CC */ mfc1   $a3, $f16
/* 02D0 */ jalr   $t9
/* 02D4 */ nop
/* 02D8 */ lw     $gp, 0x30($sp)
/* 02DC */ or     $a0, $s0, $zero
/* 02E0 */ or     $a1, $s1, $zero
/* 02E4 */ lw     $t9, GOT_text($gp)
/* 02E8 */ addiu  $t9, $t9, %lo(SidekickBall_collide)
/* 02EC */ jalr   $t9
/* 02F0 */ nop
/* 02F4 */ lb     $t6, 0x25D($s1)
/* 02F8 */ lw     $gp, 0x30($sp)
/* 02FC */ beql   $t6, $zero, .L60C
/* 0300 */ lui    $at, 0x447A
/* 0304 */ lwc1   $f18, 0x24($s0)
/* 0308 */ lw     $t9, GOT_sqrtf($gp)
/* 030C */ neg.s  $f4, $f18
/* 0310 */ swc1   $f4, 0x4C($sp)
/* 0314 */ lwc1   $f6, 0x28($s0)
/* 0318 */ lwc1   $f18, 0x4C($sp)
/* 031C */ neg.s  $f10, $f6
/* 0320 */ mul.s  $f4, $f18, $f18
/* 0324 */ swc1   $f10, 0x50($sp)
/* 0328 */ lwc1   $f8, 0x2C($s0)
/* 032C */ lwc1   $f6, 0x50($sp)
/* 0330 */ neg.s  $f16, $f8
/* 0334 */ mul.s  $f10, $f6, $f6
/* 0338 */ swc1   $f16, 0x54($sp)
/* 033C */ lwc1   $f16, 0x54($sp)
/* 0340 */ mul.s  $f18, $f16, $f16
/* 0344 */ add.s  $f8, $f4, $f10
/* 0348 */ jalr   $t9
/* 034C */ add.s  $f12, $f18, $f8
/* 0350 */ lui    $at, 0x3F00
/* 0354 */ mtc1   $at, $f6
/* 0358 */ lw     $gp, 0x30($sp)
/* 035C */ mov.s  $f12, $f0
/* 0360 */ c.lt.s $f6, $f0
/* 0364 */ mov.s  $f2, $f0
/* 0368 */ lui    $at, 0x4000
/* 036C */ bc1fl  .L460
/* 0370 */ mtc1   $zero, $f18
/* 0374 */ mtc1   $at, $f14
/* 0378 */ lui    $at, 0x4200
/* 037C */ mtc1   $at, $f4
/* 0380 */ c.lt.s $f14, $f0
/* 0384 */ lui    $at, 0x4F00
/* 0388 */ bc1f   .L394
/* 038C */ nop
/* 0390 */ mov.s  $f2, $f14
.L394:
/* 0394 */ mul.s  $f10, $f2, $f4
/* 0398 */ addiu  $a2, $zero, 0x1
/* 039C */ or     $a0, $s0, $zero
/* 03A0 */ addiu  $a1, $zero, 0x161
/* 03A4 */ cfc1   $t7, $31
/* 03A8 */ ctc1   $a2, $31
/* 03AC */ nop
/* 03B0 */ cvt.w.s $f16, $f10
/* 03B4 */ cfc1   $a2, $31
/* 03B8 */ nop
/* 03BC */ andi   $a2, $a2, 0x78
/* 03C0 */ beql   $a2, $zero, .L410
/* 03C4 */ mfc1   $a2, $f16
/* 03C8 */ mtc1   $at, $f16
/* 03CC */ addiu  $a2, $zero, 0x1
/* 03D0 */ sub.s  $f16, $f10, $f16
/* 03D4 */ ctc1   $a2, $31
/* 03D8 */ nop
/* 03DC */ cvt.w.s $f16, $f16
/* 03E0 */ cfc1   $a2, $31
/* 03E4 */ nop
/* 03E8 */ andi   $a2, $a2, 0x78
/* 03EC */ bnez   $a2, .L404
/* 03F0 */ nop
/* 03F4 */ mfc1   $a2, $f16
/* 03F8 */ lui    $at, 0x8000
/* 03FC */ b      .L41C
/* 0400 */ or     $a2, $a2, $at
.L404:
/* 0404 */ b      .L41C
/* 0408 */ addiu  $a2, $zero, -0x1
/* 040C */ mfc1   $a2, $f16
.L410:
/* 0410 */ nop
/* 0414 */ bltz   $a2, .L404
/* 0418 */ nop
.L41C:
/* 041C */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 0420 */ sw     $zero, 0x10($sp)
/* 0424 */ sw     $zero, 0x14($sp)
/* 0428 */ lw     $t9, 0x0($t9)
/* 042C */ sw     $zero, 0x18($sp)
/* 0430 */ swc1   $f12, 0x3C($sp)
/* 0434 */ lw     $t0, 0x0($t9)
/* 0438 */ ctc1   $t7, $31
/* 043C */ andi   $t8, $a2, 0xFF
/* 0440 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0444 */ or     $a2, $t8, $zero
/* 0448 */ or     $a3, $zero, $zero
/* 044C */ jalr   $t9
/* 0450 */ nop
/* 0454 */ lw     $gp, 0x30($sp)
/* 0458 */ lwc1   $f12, 0x3C($sp)
/* 045C */ mtc1   $zero, $f18
.L460:
/* 0460 */ lui    $at, 0x3F80
/* 0464 */ c.eq.s $f12, $f18
/* 0468 */ nop
/* 046C */ bc1tl  .L4AC
/* 0470 */ lwc1   $f6, 0x68($s1)
/* 0474 */ mtc1   $at, $f8
/* 0478 */ lwc1   $f6, 0x4C($sp)
/* 047C */ lwc1   $f10, 0x50($sp)
/* 0480 */ div.s  $f0, $f8, $f12
/* 0484 */ lwc1   $f18, 0x54($sp)
/* 0488 */ mul.s  $f4, $f6, $f0
/* 048C */ nop
/* 0490 */ mul.s  $f16, $f10, $f0
/* 0494 */ nop
/* 0498 */ mul.s  $f8, $f18, $f0
/* 049C */ swc1   $f4, 0x4C($sp)
/* 04A0 */ swc1   $f16, 0x50($sp)
/* 04A4 */ swc1   $f8, 0x54($sp)
/* 04A8 */ lwc1   $f6, 0x68($s1)
.L4AC:
/* 04AC */ lwc1   $f16, 0x4C($sp)
/* 04B0 */ lw     $at, GOT_ro($gp)
/* 04B4 */ swc1   $f6, 0x40($sp)
/* 04B8 */ lwc1   $f4, 0x6C($s1)
/* 04BC */ lwc1   $f18, 0x40($sp)
/* 04C0 */ lwc1   $f6, 0x50($sp)
/* 04C4 */ swc1   $f4, 0x44($sp)
/* 04C8 */ lwc1   $f10, 0x70($s1)
/* 04CC */ mul.s  $f8, $f16, $f18
/* 04D0 */ lwc1   $f4, 0x44($sp)
/* 04D4 */ swc1   $f10, 0x48($sp)
/* 04D8 */ mul.s  $f10, $f6, $f4
/* 04DC */ lwc1   $f4, 0x54($sp)
/* 04E0 */ lwc1   $f6, 0x48($sp)
/* 04E4 */ add.s  $f16, $f8, $f10
/* 04E8 */ mul.s  $f8, $f6, $f4
/* 04EC */ add.s  $f2, $f8, $f16
/* 04F0 */ add.s  $f0, $f2, $f2
/* 04F4 */ mul.s  $f10, $f18, $f0
/* 04F8 */ swc1   $f10, 0x24($s0)
/* 04FC */ lwc1   $f6, 0x44($sp)
/* 0500 */ lwc1   $f18, 0x24($s0)
/* 0504 */ mul.s  $f4, $f6, $f0
/* 0508 */ swc1   $f4, 0x28($s0)
/* 050C */ lwc1   $f8, 0x48($sp)
/* 0510 */ lwc1   $f4, 0x28($s0)
/* 0514 */ mul.s  $f16, $f8, $f0
/* 0518 */ swc1   $f16, 0x2C($s0)
/* 051C */ lwc1   $f10, 0x4C($sp)
/* 0520 */ sub.s  $f6, $f18, $f10
/* 0524 */ lwc1   $f18, 0x2C($s0)
/* 0528 */ swc1   $f6, 0x24($s0)
/* 052C */ lwc1   $f8, 0x50($sp)
/* 0530 */ sub.s  $f16, $f4, $f8
/* 0534 */ swc1   $f16, 0x28($s0)
/* 0538 */ lwc1   $f10, 0x54($sp)
/* 053C */ sub.s  $f6, $f18, $f10
/* 0540 */ swc1   $f6, 0x2C($s0)
/* 0544 */ lwc1   $f4, %lo(ro_24)($at)
/* 0548 */ c.lt.s $f12, $f4
/* 054C */ nop
/* 0550 */ bc1f   .L5C0
/* 0554 */ nop
/* 0558 */ lw     $t1, GOT_gDLL_walkgroups($gp)
/* 055C */ swc1   $f12, 0x3C($sp)
/* 0560 */ addiu  $a0, $s0, 0xC
/* 0564 */ lw     $t1, 0x0($t1)
/* 0568 */ lw     $t2, 0x0($t1)
/* 056C */ lw     $t9, 0xC($t2)  # gDLL_walkgroups[2]
/* 0570 */ jalr   $t9
/* 0574 */ nop
/* 0578 */ lw     $gp, 0x30($sp)
/* 057C */ beqz   $v0, .L58C
/* 0580 */ lwc1   $f12, 0x3C($sp)
/* 0584 */ b      .L650
/* 0588 */ addiu  $v0, $zero, 0x1
.L58C:
/* 058C */ lui    $at, 0x4120
/* 0590 */ mtc1   $at, $f0
/* 0594 */ lwc1   $f8, 0x24($s0)
/* 0598 */ lwc1   $f18, 0x28($s0)
/* 059C */ lwc1   $f6, 0x2C($s0)
/* 05A0 */ mul.s  $f16, $f8, $f0
/* 05A4 */ nop
/* 05A8 */ mul.s  $f10, $f18, $f0
/* 05AC */ nop
/* 05B0 */ mul.s  $f4, $f6, $f0
/* 05B4 */ swc1   $f16, 0x24($s0)
/* 05B8 */ swc1   $f10, 0x28($s0)
/* 05BC */ swc1   $f4, 0x2C($s0)
.L5C0:
/* 05C0 */ lw     $at, GOT_ro($gp)
/* 05C4 */ lwc1   $f16, 0x24($s0)
/* 05C8 */ lwc1   $f10, 0x28($s0)
/* 05CC */ lwc1   $f8, %lo(ro_28)($at)
/* 05D0 */ lw     $at, GOT_ro($gp)
/* 05D4 */ mul.s  $f0, $f12, $f8
/* 05D8 */ nop
/* 05DC */ mul.s  $f18, $f16, $f0
/* 05E0 */ lwc1   $f16, 0x2C($s0)
/* 05E4 */ swc1   $f18, 0x24($s0)
/* 05E8 */ lwc1   $f6, %lo(ro_2C)($at)
/* 05EC */ mul.s  $f4, $f12, $f6
/* 05F0 */ nop
/* 05F4 */ mul.s  $f8, $f10, $f4
/* 05F8 */ nop
/* 05FC */ mul.s  $f18, $f16, $f0
/* 0600 */ swc1   $f8, 0x28($s0)
/* 0604 */ swc1   $f18, 0x2C($s0)
/* 0608 */ lui    $at, 0x447A
.L60C:
/* 060C */ mtc1   $at, $f0
/* 0610 */ lwc1   $f6, 0x2C($s0)
/* 0614 */ lh     $t5, 0x4($s0)
/* 0618 */ lwc1   $f18, 0x24($s0)
/* 061C */ mul.s  $f10, $f6, $f0
/* 0620 */ mtc1   $t5, $f8
/* 0624 */ addiu  $v0, $zero, 0x2
/* 0628 */ mul.s  $f6, $f18, $f0
/* 062C */ cvt.s.w $f16, $f8
/* 0630 */ trunc.w.s $f4, $f10
/* 0634 */ sub.s  $f10, $f16, $f6
/* 0638 */ mfc1   $t4, $f4
/* 063C */ trunc.w.s $f4, $f10
/* 0640 */ sh     $t4, 0x2($s0)
/* 0644 */ mfc1   $t7, $f4
/* 0648 */ nop
/* 064C */ sh     $t7, 0x4($s0)
.L650:
/* 0650 */ lw     $ra, 0x34($sp)
/* 0654 */ lw     $s0, 0x28($sp)
/* 0658 */ lw     $s1, 0x2C($sp)
/* 065C */ jr     $ra
/* 0660 */ addiu  $sp, $sp, 0x58

# export 1
glabel SidekickBall_control
/* 0664 */ lui    $gp, 0x0
/* 0668 */ ori    $gp, $gp, 0x0
/* 066C */ nop
/* 0670 */ addiu  $sp, $sp, -0x48
/* 0674 */ sdc1   $f20, 0x10($sp)
/* 0678 */ sw     $s4, 0x2C($sp)
/* 067C */ mtc1   $zero, $f20
/* 0680 */ or     $s4, $a0, $zero
/* 0684 */ sw     $ra, 0x34($sp)
/* 0688 */ sw     $gp, 0x30($sp)
/* 068C */ sw     $s3, 0x28($sp)
/* 0690 */ sw     $s2, 0x24($sp)
/* 0694 */ sw     $s1, 0x20($sp)
/* 0698 */ sw     $s0, 0x1C($sp)
/* 069C */ lw     $s1, 0xB8($s4)
/* 06A0 */ lwc1   $f0, 0x268($s1)
/* 06A4 */ c.eq.s $f20, $f0
/* 06A8 */ nop
/* 06AC */ bc1t   .L704
/* 06B0 */ nop
/* 06B4 */ lw     $at, GOT_D_8008C958($gp)
/* 06B8 */ lwc1   $f4, 0x0($at)
/* 06BC */ sub.s  $f6, $f0, $f4
/* 06C0 */ swc1   $f6, 0x268($s1)
/* 06C4 */ lwc1   $f8, 0x268($s1)
/* 06C8 */ c.le.s $f8, $f20
/* 06CC */ nop
/* 06D0 */ bc1f   .L704
/* 06D4 */ nop
/* 06D8 */ swc1   $f20, 0x268($s1)
/* 06DC */ lbu    $t6, 0xAF($s4)
/* 06E0 */ or     $a0, $s4, $zero
/* 06E4 */ andi   $t7, $t6, 0xFFF7
/* 06E8 */ sb     $t7, 0xAF($s4)
/* 06EC */ lw     $t9, GOT_objHitsOn($gp)
/* 06F0 */ jalr   $t9
/* 06F4 */ nop
/* 06F8 */ lw     $gp, 0x30($sp)
/* 06FC */ addiu  $t8, $zero, 0x1
/* 0700 */ sb     $t8, 0x257($s1)
.L704:
/* 0704 */ lw     $t9, GOT_objPopMessage($gp)
/* 0708 */ addiu  $s2, $sp, 0x44
/* 070C */ or     $a1, $s2, $zero
/* 0710 */ or     $a0, $s4, $zero
/* 0714 */ or     $a2, $zero, $zero
/* 0718 */ jalr   $t9
/* 071C */ or     $a3, $zero, $zero
/* 0720 */ beqz   $v0, .L768
/* 0724 */ lw     $gp, 0x30($sp)
/* 0728 */ lui    $s0, 0x7
/* 072C */ ori    $s0, $s0, 0xB
/* 0730 */ addiu  $s3, $zero, 0x4
.L734:
/* 0734 */ lw     $t9, 0x44($sp)
/* 0738 */ or     $a0, $s4, $zero
/* 073C */ bne    $t9, $s0, .L74C
/* 0740 */ nop
/* 0744 */ swc1   $f20, 0x264($s1)
/* 0748 */ sb     $s3, 0x26C($s1)
.L74C:
/* 074C */ lw     $t9, GOT_objPopMessage($gp)
/* 0750 */ or     $a1, $s2, $zero
/* 0754 */ or     $a2, $zero, $zero
/* 0758 */ jalr   $t9
/* 075C */ or     $a3, $zero, $zero
/* 0760 */ bnez   $v0, .L734
/* 0764 */ lw     $gp, 0x30($sp)
.L768:
/* 0768 */ lbu    $t0, 0x26C($s1)
/* 076C */ addiu  $s3, $zero, 0x4
/* 0770 */ sltiu  $at, $t0, 0x5
/* 0774 */ beqz   $at, .L914
/* 0778 */ nop
/* 077C */ lw     $at, GOT_ro($gp)
/* 0780 */ sll    $t0, $t0, 2
/* 0784 */ addu   $at, $at, $t0
/* 0788 */ lw     $t0, %lo(jtbl_30)($at)
/* 078C */ addu   $t0, $t0, $gp
/* 0790 */ jr     $t0
/* 0794 */ nop
.L798:
/* 0798 */ lw     $at, GOT_D_8008C958($gp)
/* 079C */ lwc1   $f10, 0x264($s1)
/* 07A0 */ lwc1   $f16, 0x0($at)
/* 07A4 */ lw     $at, GOT_ro($gp)
/* 07A8 */ add.s  $f18, $f10, $f16
/* 07AC */ swc1   $f18, 0x264($s1)
/* 07B0 */ lwc1   $f4, 0x264($s1)
/* 07B4 */ lwc1   $f6, %lo(ro_44)($at)
/* 07B8 */ c.le.s $f6, $f4
/* 07BC */ nop
/* 07C0 */ bc1f   .L7D4
/* 07C4 */ nop
/* 07C8 */ swc1   $f20, 0x264($s1)
/* 07CC */ b      .L930
/* 07D0 */ sb     $s3, 0x26C($s1)
.L7D4:
/* 07D4 */ lw     $t9, GOT_text($gp)
/* 07D8 */ or     $a0, $s4, $zero
/* 07DC */ addiu  $t9, $t9, %lo(SidekickBall_fly)
/* 07E0 */ jalr   $t9
/* 07E4 */ nop
/* 07E8 */ lw     $gp, 0x30($sp)
/* 07EC */ b      .L930
/* 07F0 */ sb     $v0, 0x26C($s1)
.L7F4:
/* 07F4 */ lw     $at, GOT_D_8008C958($gp)
/* 07F8 */ lwc1   $f8, 0x264($s1)
/* 07FC */ lwc1   $f10, 0x0($at)
/* 0800 */ lw     $at, GOT_ro($gp)
/* 0804 */ add.s  $f16, $f8, $f10
/* 0808 */ swc1   $f16, 0x264($s1)
/* 080C */ lwc1   $f18, 0x264($s1)
/* 0810 */ lwc1   $f4, %lo(ro_48)($at)
/* 0814 */ c.le.s $f4, $f18
/* 0818 */ nop
/* 081C */ bc1fl  .L834
/* 0820 */ lbu    $t1, 0xAF($s4)
/* 0824 */ swc1   $f20, 0x264($s1)
/* 0828 */ b      .L930
/* 082C */ sb     $s3, 0x26C($s1)
/* 0830 */ lbu    $t1, 0xAF($s4)
.L834:
/* 0834 */ andi   $t2, $t1, 0x1
/* 0838 */ beqz   $t2, .L914
/* 083C */ nop
/* 0840 */ lw     $t3, GOT_gDLL_animseq($gp)
/* 0844 */ addiu  $a0, $zero, 0x5BA
/* 0848 */ or     $a1, $zero, $zero
/* 084C */ lw     $t3, 0x0($t3)
/* 0850 */ or     $a2, $zero, $zero
/* 0854 */ lw     $t4, 0x0($t3)
/* 0858 */ lw     $t9, 0x7C($t4)  # gDLL_animseq[30]
/* 085C */ jalr   $t9
/* 0860 */ nop
/* 0864 */ lw     $gp, 0x30($sp)
/* 0868 */ lw     $t9, GOT_objGetPlayer($gp)
/* 086C */ jalr   $t9
/* 0870 */ nop
/* 0874 */ lw     $gp, 0x30($sp)
/* 0878 */ lui    $a1, 0x7
/* 087C */ ori    $a1, $a1, 0xA
/* 0880 */ lw     $t9, GOT_objSendMessage($gp)
/* 0884 */ or     $a0, $v0, $zero
/* 0888 */ or     $a2, $s4, $zero
/* 088C */ jalr   $t9
/* 0890 */ addiu  $a3, $zero, 0x95
/* 0894 */ lw     $gp, 0x30($sp)
/* 0898 */ addiu  $t5, $zero, 0x3
/* 089C */ b      .L914
/* 08A0 */ sb     $t5, 0x26C($s1)
.L8A4:
/* 08A4 */ lui    $at, 0x4270
/* 08A8 */ mtc1   $at, $f2
/* 08AC */ lw     $at, GOT_D_8008C958($gp)
/* 08B0 */ lwc1   $f6, 0x264($s1)
/* 08B4 */ lwc1   $f8, 0x0($at)
/* 08B8 */ lui    $at, 0x437F
/* 08BC */ add.s  $f10, $f6, $f8
/* 08C0 */ swc1   $f10, 0x264($s1)
/* 08C4 */ lwc1   $f0, 0x264($s1)
/* 08C8 */ c.le.s $f2, $f0
/* 08CC */ nop
/* 08D0 */ bc1fl  .L8F4
/* 08D4 */ mtc1   $at, $f16
/* 08D8 */ lw     $t9, GOT_objDelete($gp)
/* 08DC */ or     $a0, $s4, $zero
/* 08E0 */ jalr   $t9
/* 08E4 */ nop
/* 08E8 */ b      .L930
/* 08EC */ lw     $gp, 0x30($sp)
/* 08F0 */ mtc1   $at, $f16
.L8F4:
/* 08F4 */ addiu  $t8, $zero, 0xFF
/* 08F8 */ mul.s  $f18, $f0, $f16
/* 08FC */ div.s  $f4, $f18, $f2
/* 0900 */ trunc.w.s $f6, $f4
/* 0904 */ mfc1   $t7, $f6
/* 0908 */ nop
/* 090C */ subu   $t0, $t8, $t7
/* 0910 */ sb     $t0, 0x36($s4)
.L914:
/* 0914 */ lw     $t9, GOT_text($gp)
/* 0918 */ or     $a0, $s4, $zero
/* 091C */ or     $a1, $s1, $zero
/* 0920 */ addiu  $t9, $t9, %lo(SidekickBall_collide)
/* 0924 */ jalr   $t9
/* 0928 */ nop
/* 092C */ lw     $gp, 0x30($sp)
.L930:
/* 0930 */ lw     $ra, 0x34($sp)
/* 0934 */ ldc1   $f20, 0x10($sp)
/* 0938 */ lw     $s0, 0x1C($sp)
/* 093C */ lw     $s1, 0x20($sp)
/* 0940 */ lw     $s2, 0x24($sp)
/* 0944 */ lw     $s3, 0x28($sp)
/* 0948 */ lw     $s4, 0x2C($sp)
/* 094C */ jr     $ra
/* 0950 */ addiu  $sp, $sp, 0x48

# export 2
glabel SidekickBall_update
/* 0954 */ sw     $a0, 0x0($sp)
/* 0958 */ jr     $ra
/* 095C */ nop

# export 3
glabel SidekickBall_print
/* 0960 */ lui    $gp, 0x0
/* 0964 */ ori    $gp, $gp, 0x0
/* 0968 */ nop
/* 096C */ addiu  $sp, $sp, -0x28
/* 0970 */ sw     $ra, 0x24($sp)
/* 0974 */ sw     $gp, 0x20($sp)
/* 0978 */ lb     $t6, 0x3F($sp)
/* 097C */ lw     $t7, 0x38($sp)
/* 0980 */ lui    $at, 0x3F80
/* 0984 */ beql   $t6, $zero, .L9A8
/* 0988 */ lw     $ra, 0x24($sp)
/* 098C */ lw     $t9, GOT_objDrawModel($gp)
/* 0990 */ mtc1   $at, $f18
/* 0994 */ sw     $t7, 0x10($sp)
/* 0998 */ jalr   $t9
/* 099C */ swc1   $f18, 0x14($sp)
/* 09A0 */ lw     $gp, 0x20($sp)
/* 09A4 */ lw     $ra, 0x24($sp)
.L9A8:
/* 09A8 */ addiu  $sp, $sp, 0x28
/* 09AC */ jr     $ra
/* 09B0 */ nop

# export 4
glabel SidekickBall_free
/* 09B4 */ lui    $gp, 0x0
/* 09B8 */ ori    $gp, $gp, 0x0
/* 09BC */ nop
/* 09C0 */ addiu  $sp, $sp, -0x28
/* 09C4 */ sw     $ra, 0x1C($sp)
/* 09C8 */ sw     $gp, 0x18($sp)
/* 09CC */ sw     $a0, 0x28($sp)
/* 09D0 */ sw     $a1, 0x2C($sp)
/* 09D4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 09D8 */ jalr   $t9
/* 09DC */ nop
/* 09E0 */ lw     $gp, 0x18($sp)
/* 09E4 */ beqz   $v0, .LA3C
/* 09E8 */ or     $a0, $v0, $zero
/* 09EC */ sw     $v0, 0x24($sp)
/* 09F0 */ lw     $t6, 0x68($v0)
/* 09F4 */ addiu  $a1, $sp, 0x20
/* 09F8 */ lw     $t7, 0x0($t6)
/* 09FC */ lw     $t9, 0x24($t7)
/* 0A00 */ jalr   $t9
/* 0A04 */ nop
/* 0A08 */ lw     $t8, 0x20($sp)
/* 0A0C */ lw     $t0, 0x28($sp)
/* 0A10 */ lw     $gp, 0x18($sp)
/* 0A14 */ lw     $a0, 0x24($sp)
/* 0A18 */ bne    $t8, $t0, .LA3C
/* 0A1C */ nop
/* 0A20 */ lw     $t1, 0x68($a0)
/* 0A24 */ or     $a1, $zero, $zero
/* 0A28 */ lw     $t2, 0x0($t1)
/* 0A2C */ lw     $t9, 0x28($t2)
/* 0A30 */ jalr   $t9
/* 0A34 */ nop
/* 0A38 */ lw     $gp, 0x18($sp)
.LA3C:
/* 0A3C */ lw     $t9, GOT_bitTableSet($gp)
/* 0A40 */ addiu  $a0, $zero, 0x3F8
/* 0A44 */ addiu  $a1, $zero, 0x1
/* 0A48 */ jalr   $t9
/* 0A4C */ nop
/* 0A50 */ lw     $gp, 0x18($sp)
/* 0A54 */ lw     $ra, 0x1C($sp)
/* 0A58 */ addiu  $sp, $sp, 0x28
/* 0A5C */ jr     $ra
/* 0A60 */ nop

# export 5
glabel SidekickBall_getModelFlags
/* 0A64 */ sw     $a0, 0x0($sp)
/* 0A68 */ or     $v0, $zero, $zero
/* 0A6C */ jr     $ra
/* 0A70 */ nop

# export 6
glabel SidekickBall_getStateSize
/* 0A74 */ sw     $a0, 0x0($sp)
/* 0A78 */ sw     $a1, 0x4($sp)
/* 0A7C */ addiu  $v0, $zero, 0x270
/* 0A80 */ jr     $ra
/* 0A84 */ nop

# state 2 with the given speed, visible; hits on after 30 ticks
# export 7
glabel SidekickBall_throw
/* 0A88 */ lui    $gp, 0x0
/* 0A8C */ ori    $gp, $gp, 0x0
/* 0A90 */ nop
/* 0A94 */ mtc1   $a2, $f12
/* 0A98 */ mtc1   $a3, $f14
/* 0A9C */ sw     $a1, 0x4($sp)
/* 0AA0 */ lw     $v0, 0xB8($a0)
/* 0AA4 */ mtc1   $zero, $f4
/* 0AA8 */ addiu  $t6, $zero, 0x2
/* 0AAC */ sb     $t6, 0x26C($v0)
/* 0AB0 */ swc1   $f4, 0x264($v0)
/* 0AB4 */ swc1   $f12, 0x24($a0)
/* 0AB8 */ swc1   $f14, 0x28($a0)
/* 0ABC */ lwc1   $f6, 0x10($sp)
/* 0AC0 */ lui    $at, 0x41F0
/* 0AC4 */ mtc1   $at, $f8
/* 0AC8 */ sh     $zero, 0x6($a0)
/* 0ACC */ swc1   $f6, 0x2C($a0)
/* 0AD0 */ swc1   $f8, 0x268($v0)
/* 0AD4 */ jr     $ra
/* 0AD8 */ nop

# state 0: hidden and without hits
# export 8
glabel SidekickBall_pickUp
/* 0ADC */ lui    $gp, 0x0
/* 0AE0 */ ori    $gp, $gp, 0x0
/* 0AE4 */ nop
/* 0AE8 */ addiu  $sp, $sp, -0x28
/* 0AEC */ sw     $ra, 0x1C($sp)
/* 0AF0 */ sw     $gp, 0x18($sp)
/* 0AF4 */ sw     $a1, 0x2C($sp)
/* 0AF8 */ lw     $v0, 0xB8($a0)
/* 0AFC */ mtc1   $zero, $f4
/* 0B00 */ sb     $zero, 0x26C($v0)
/* 0B04 */ swc1   $f4, 0x264($v0)
/* 0B08 */ lh     $t6, 0x6($a0)
/* 0B0C */ ori    $t7, $t6, 0x4000
/* 0B10 */ sh     $t7, 0x6($a0)
/* 0B14 */ lw     $t9, GOT_func_800267A4($gp)
/* 0B18 */ sw     $v0, 0x24($sp)
/* 0B1C */ jalr   $t9
/* 0B20 */ nop
/* 0B24 */ lw     $v0, 0x24($sp)
/* 0B28 */ lw     $gp, 0x18($sp)
/* 0B2C */ sb     $zero, 0x257($v0)
/* 0B30 */ lw     $ra, 0x1C($sp)
/* 0B34 */ jr     $ra
/* 0B38 */ addiu  $sp, $sp, 0x28

# is it in state 1?
# export 9
glabel SidekickBall_isLying
/* 0B3C */ lw     $v1, 0xB8($a0)
/* 0B40 */ lbu    $v0, 0x26C($v1)
/* 0B44 */ xori   $t6, $v0, 0x1
/* 0B48 */ sltiu  $v0, $t6, 0x1
/* 0B4C */ jr     $ra
/* 0B50 */ nop
/* 0B54 */ nop
/* 0B58 */ nop
/* 0B5C */ nop

dll_rodata
ro_0:
    .asciz "the side kick toy is unloading\n"
    .balign 4
ro_20:
    .word 0x3D4CCCCD  # 0.05f
ro_24:
    .word 0x3E99999A  # 0.3f
ro_28:
    .word 0x3F333333  # 0.7f
ro_2C:
    .word 0x3F333333  # 0.7f
jtbl_30:
    .gpword .L914
    .gpword .L7F4
    .gpword .L798
    .gpword .L914
    .gpword .L8A4
ro_44:
    .word 0x45BB8000  # 6000f
ro_48:
    .word 0x453B8000  # 3000f
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
