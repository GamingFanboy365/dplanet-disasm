# DLL 226 (id 0x8011): TumbleWeedBush (objects: TumbleWeedBush1, TumbleWeedBush2, TumbleWeedBush3)
# text 0x9D0, rodata 0x50, data 0x60, bss 0x0
.include "dll.inc"

dll_header 8, 1, 1
dll_ctor   TumbleWeedBush_ctor
dll_dtor   TumbleWeedBush_dtor
dll_export TumbleWeedBush_setup  # 0
dll_export TumbleWeedBush_control  # 1
dll_export TumbleWeedBush_update  # 2
dll_export TumbleWeedBush_print  # 3
dll_export TumbleWeedBush_free  # 4
dll_export TumbleWeedBush_getModelFlags  # 5
dll_export TumbleWeedBush_getStateSize  # 6
dll_export TumbleWeedBush_forgetTumbleweed  # 7
dll_header_end

dll_got
got_import objSetHitCylinder, 0x10
got_import bcopy, 0x14
got_import vec3fRotate, 0x18
got_import objGetPlayer, 0x1C
got_import objGetHit, 0x20
got_import gDLL_newday, 0x24
got_import gDLL_amsfx, 0x28
got_import sqrtf, 0x2C
got_import objSetNextTint, 0x30
got_import objDrawModel, 0x34
got_import objGetList, 0x38
got_import objNewPlacement, 0x3C
got_import objSetupObject, 0x40
dll_gp_relocs
    .word TumbleWeedBush_setup
    .word TumbleWeedBush_control
    .word TumbleWeedBush_print
    .word TumbleWeedBush_growTumbleweed
dll_data_relocs
dll_got_end

dll_text

glabel TumbleWeedBush_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel TumbleWeedBush_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel TumbleWeedBush_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x48
/* 0028 */ sw     $s5, 0x28($sp)
/* 002C */ sw     $s1, 0x18($sp)
/* 0030 */ sw     $s0, 0x14($sp)
/* 0034 */ or     $s0, $a1, $zero
/* 0038 */ or     $s1, $a2, $zero
/* 003C */ or     $s5, $a0, $zero
/* 0040 */ sw     $ra, 0x34($sp)
/* 0044 */ sw     $gp, 0x30($sp)
/* 0048 */ sw     $s6, 0x2C($sp)
/* 004C */ sw     $s4, 0x24($sp)
/* 0050 */ sw     $s3, 0x20($sp)
/* 0054 */ sw     $s2, 0x1C($sp)
/* 0058 */ lw     $s6, 0xB8($s5)
/* 005C */ mtc1   $zero, $f4
/* 0060 */ lui    $at, 0x4170
/* 0064 */ mtc1   $at, $f8
/* 0068 */ swc1   $f4, 0x0($s6)
/* 006C */ lbu    $t6, 0x1B($s0)
/* 0070 */ lui    $at, 0xC0A0
/* 0074 */ mtc1   $at, $f18
/* 0078 */ sll    $t7, $t6, 1
/* 007C */ sh     $t7, 0x8($s6)
/* 0080 */ lbu    $t8, 0x23($s0)
/* 0084 */ lui    $at, 0x42C8
/* 0088 */ or     $a0, $s5, $zero
/* 008C */ sb     $t8, 0x4C($s6)
/* 0090 */ lbu    $t9, 0x18($s0)
/* 0094 */ addiu  $t0, $t9, -0x7F
/* 0098 */ sll    $t1, $t0, 7
/* 009C */ sh     $t1, 0x4($s5)
/* 00A0 */ lbu    $t2, 0x19($s0)
/* 00A4 */ addiu  $t3, $t2, -0x7F
/* 00A8 */ sll    $t4, $t3, 7
/* 00AC */ sh     $t4, 0x2($s5)
/* 00B0 */ lbu    $t5, 0x1A($s0)
/* 00B4 */ sll    $t6, $t5, 8
/* 00B8 */ sh     $t6, 0x0($s5)
/* 00BC */ lwc1   $f6, 0x1C($s0)
/* 00C0 */ swc1   $f6, 0x8($s5)
/* 00C4 */ lwc1   $f0, 0x8($s5)
/* 00C8 */ lw     $t9, GOT_objSetHitCylinder($gp)
/* 00CC */ mul.s  $f10, $f0, $f8
/* 00D0 */ mtc1   $at, $f8
/* 00D4 */ mul.s  $f4, $f0, $f18
/* 00D8 */ trunc.w.s $f16, $f10
/* 00DC */ mul.s  $f10, $f0, $f8
/* 00E0 */ mfc1   $a1, $f16
/* 00E4 */ trunc.w.s $f6, $f4
/* 00E8 */ sll    $t8, $a1, 16
/* 00EC */ sra    $a1, $t8, 16
/* 00F0 */ trunc.w.s $f16, $f10
/* 00F4 */ mfc1   $a2, $f6
/* 00F8 */ mfc1   $a3, $f16
/* 00FC */ sll    $t1, $a2, 16
/* 0100 */ sra    $a2, $t1, 16
/* 0104 */ sll    $t4, $a3, 16
/* 0108 */ jalr   $t9
/* 010C */ sra    $a3, $t4, 16
/* 0110 */ lh     $v0, 0x46($s5)
/* 0114 */ addiu  $at, $zero, 0x28D
/* 0118 */ lw     $gp, 0x30($sp)
/* 011C */ beq    $v0, $at, .L144
/* 0120 */ addiu  $t6, $zero, 0x3
/* 0124 */ addiu  $at, $zero, 0x3FD
/* 0128 */ beq    $v0, $at, .L158
/* 012C */ addiu  $t8, $zero, 0x4
/* 0130 */ addiu  $at, $zero, 0x4B9
/* 0134 */ beql   $v0, $at, .L14C
/* 0138 */ addiu  $t7, $zero, 0x3
/* 013C */ b      .L164
/* 0140 */ nop
.L144:
/* 0144 */ sb     $t6, 0x50($s6)
/* 0148 */ addiu  $t7, $zero, 0x3
.L14C:
/* 014C */ sb     $t7, 0x50($s6)
/* 0150 */ b      .L164
/* 0154 */ sw     $zero, 0x3C($sp)
.L158:
/* 0158 */ sb     $t8, 0x50($s6)
/* 015C */ addiu  $t9, $zero, 0x1
/* 0160 */ sw     $t9, 0x3C($sp)
.L164:
/* 0164 */ bnel   $s1, $zero, .L228
/* 0168 */ lw     $ra, 0x34($sp)
/* 016C */ lbu    $t0, 0x50($s6)
/* 0170 */ or     $s2, $zero, $zero
/* 0174 */ or     $s3, $s6, $zero
/* 0178 */ blez   $t0, .L224
/* 017C */ lw     $t1, 0x3C($sp)
/* 0180 */ lw     $t3, GOT_data($gp)
/* 0184 */ sll    $t2, $t1, 2
/* 0188 */ subu   $t2, $t2, $t1
/* 018C */ sll    $t2, $t2, 4
/* 0190 */ addiu  $t3, $t3, %lo(data_0)
/* 0194 */ addu   $s4, $t2, $t3
/* 0198 */ or     $s0, $s6, $zero
/* 019C */ addiu  $s1, $s6, 0x1C
.L1A0:
/* 01A0 */ sw     $zero, 0xC($s3)
/* 01A4 */ lw     $t9, GOT_bcopy($gp)
/* 01A8 */ or     $a0, $s4, $zero
/* 01AC */ or     $a1, $s1, $zero
/* 01B0 */ jalr   $t9
/* 01B4 */ addiu  $a2, $zero, 0xC
/* 01B8 */ lwc1   $f18, 0x1C($s0)
/* 01BC */ lwc1   $f4, 0x8($s5)
/* 01C0 */ lw     $gp, 0x30($sp)
/* 01C4 */ lwc1   $f8, 0x20($s0)
/* 01C8 */ mul.s  $f6, $f18, $f4
/* 01CC */ lwc1   $f18, 0x24($s0)
/* 01D0 */ or     $a0, $s5, $zero
/* 01D4 */ or     $a1, $s1, $zero
/* 01D8 */ swc1   $f6, 0x1C($s0)
/* 01DC */ lwc1   $f10, 0x8($s5)
/* 01E0 */ mul.s  $f16, $f8, $f10
/* 01E4 */ swc1   $f16, 0x20($s0)
/* 01E8 */ lwc1   $f4, 0x8($s5)
/* 01EC */ mul.s  $f6, $f18, $f4
/* 01F0 */ swc1   $f6, 0x24($s0)
/* 01F4 */ lw     $t9, GOT_vec3fRotate($gp)
/* 01F8 */ jalr   $t9
/* 01FC */ nop
/* 0200 */ lbu    $t4, 0x50($s6)
/* 0204 */ addiu  $s2, $s2, 0x1
/* 0208 */ addiu  $s3, $s3, 0x4
/* 020C */ slt    $at, $s2, $t4
/* 0210 */ addiu  $s4, $s4, 0xC
/* 0214 */ addiu  $s0, $s0, 0xC
/* 0218 */ addiu  $s1, $s1, 0xC
/* 021C */ bnez   $at, .L1A0
/* 0220 */ lw     $gp, 0x30($sp)
.L224:
/* 0224 */ lw     $ra, 0x34($sp)
.L228:
/* 0228 */ lw     $s0, 0x14($sp)
/* 022C */ lw     $s1, 0x18($sp)
/* 0230 */ lw     $s2, 0x1C($sp)
/* 0234 */ lw     $s3, 0x20($sp)
/* 0238 */ lw     $s4, 0x24($sp)
/* 023C */ lw     $s5, 0x28($sp)
/* 0240 */ lw     $s6, 0x2C($sp)
/* 0244 */ jr     $ra
/* 0248 */ addiu  $sp, $sp, 0x48

# export 1
glabel TumbleWeedBush_control
/* 024C */ lui    $gp, 0x0
/* 0250 */ ori    $gp, $gp, 0x0
/* 0254 */ nop
/* 0258 */ addiu  $sp, $sp, -0x78
/* 025C */ sw     $s3, 0x30($sp)
/* 0260 */ or     $s3, $a0, $zero
/* 0264 */ sw     $ra, 0x44($sp)
/* 0268 */ sw     $gp, 0x40($sp)
/* 026C */ sw     $s6, 0x3C($sp)
/* 0270 */ sw     $s5, 0x38($sp)
/* 0274 */ sw     $s4, 0x34($sp)
/* 0278 */ sw     $s2, 0x2C($sp)
/* 027C */ sw     $s1, 0x28($sp)
/* 0280 */ sw     $s0, 0x24($sp)
/* 0284 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0288 */ lw     $s2, 0xB8($s3)
/* 028C */ jalr   $t9
/* 0290 */ nop
/* 0294 */ lw     $gp, 0x40($sp)
/* 0298 */ sw     $v0, 0x70($sp)
/* 029C */ or     $a0, $s3, $zero
/* 02A0 */ lw     $t9, GOT_objGetHit($gp)
/* 02A4 */ addiu  $a1, $sp, 0x6C
/* 02A8 */ addiu  $a2, $sp, 0x68
/* 02AC */ jalr   $t9
/* 02B0 */ addiu  $a3, $sp, 0x64
/* 02B4 */ beqz   $v0, .L380
/* 02B8 */ lw     $gp, 0x40($sp)
/* 02BC */ lbu    $t6, 0x50($s2)
/* 02C0 */ or     $s1, $zero, $zero
/* 02C4 */ addiu  $s5, $sp, 0x58
/* 02C8 */ blez   $t6, .L348
/* 02CC */ addiu  $s4, $zero, 0x28D
/* 02D0 */ lw     $s6, GOT_gDLL_newday($gp)
.L2D4:
/* 02D4 */ sll    $t7, $s1, 2
/* 02D8 */ addu   $s0, $s2, $t7
/* 02DC */ lw     $a0, 0xC($s0)
/* 02E0 */ beql   $a0, $zero, .L334
/* 02E4 */ lbu    $t4, 0x50($s2)
/* 02E8 */ lh     $t8, 0x46($s3)
/* 02EC */ bnel   $s4, $t8, .L31C
/* 02F0 */ lw     $t1, 0x68($a0)
/* 02F4 */ lw     $t9, 0x0($s6)
/* 02F8 */ or     $a0, $s5, $zero
/* 02FC */ lw     $t0, 0x0($t9)
/* 0300 */ lw     $t9, 0x24($t0)  # gDLL_newday[8]
/* 0304 */ jalr   $t9
/* 0308 */ nop
/* 030C */ beqz   $v0, .L330
/* 0310 */ lw     $gp, 0x40($sp)
/* 0314 */ lw     $a0, 0xC($s0)
/* 0318 */ lw     $t1, 0x68($a0)
.L31C:
/* 031C */ lw     $t2, 0x0($t1)
/* 0320 */ lw     $t9, 0x28($t2)
/* 0324 */ jalr   $t9
/* 0328 */ nop
/* 032C */ lw     $gp, 0x40($sp)
.L330:
/* 0330 */ lbu    $t4, 0x50($s2)
.L334:
/* 0334 */ addiu  $s1, $s1, 0x1
/* 0338 */ andi   $t3, $s1, 0xFF
/* 033C */ slt    $at, $t3, $t4
/* 0340 */ bnez   $at, .L2D4
/* 0344 */ or     $s1, $t3, $zero
.L348:
/* 0348 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 034C */ sw     $zero, 0x10($sp)
/* 0350 */ sw     $zero, 0x14($sp)
/* 0354 */ lw     $t5, 0x0($t5)
/* 0358 */ sw     $zero, 0x18($sp)
/* 035C */ or     $a0, $s3, $zero
/* 0360 */ lw     $t6, 0x0($t5)
/* 0364 */ addiu  $a1, $zero, 0x544
/* 0368 */ addiu  $a2, $zero, 0x7F
/* 036C */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 0370 */ or     $a3, $zero, $zero
/* 0374 */ jalr   $t9
/* 0378 */ nop
/* 037C */ lw     $gp, 0x40($sp)
.L380:
/* 0380 */ lw     $v0, 0x70($sp)
/* 0384 */ lwc1   $f4, 0xC($s3)
/* 0388 */ lwc1   $f8, 0x14($s3)
/* 038C */ lwc1   $f6, 0xC($v0)
/* 0390 */ lwc1   $f10, 0x14($v0)
/* 0394 */ lw     $t9, GOT_sqrtf($gp)
/* 0398 */ sub.s  $f0, $f4, $f6
/* 039C */ or     $s1, $zero, $zero
/* 03A0 */ sub.s  $f2, $f8, $f10
/* 03A4 */ mul.s  $f16, $f0, $f0
/* 03A8 */ nop
/* 03AC */ mul.s  $f18, $f2, $f2
/* 03B0 */ jalr   $t9
/* 03B4 */ add.s  $f12, $f16, $f18
/* 03B8 */ cfc1   $t7, $31
/* 03BC */ addiu  $t8, $zero, 0x1
/* 03C0 */ ctc1   $t8, $31
/* 03C4 */ lw     $gp, 0x40($sp)
/* 03C8 */ lui    $at, 0x4F00
/* 03CC */ cvt.w.s $f4, $f0
/* 03D0 */ cfc1   $t8, $31
/* 03D4 */ nop
/* 03D8 */ andi   $t8, $t8, 0x78
/* 03DC */ beql   $t8, $zero, .L42C
/* 03E0 */ mfc1   $t8, $f4
/* 03E4 */ mtc1   $at, $f4
/* 03E8 */ addiu  $t8, $zero, 0x1
/* 03EC */ sub.s  $f4, $f0, $f4
/* 03F0 */ ctc1   $t8, $31
/* 03F4 */ nop
/* 03F8 */ cvt.w.s $f4, $f4
/* 03FC */ cfc1   $t8, $31
/* 0400 */ nop
/* 0404 */ andi   $t8, $t8, 0x78
/* 0408 */ bnez   $t8, .L420
/* 040C */ nop
/* 0410 */ mfc1   $t8, $f4
/* 0414 */ lui    $at, 0x8000
/* 0418 */ b      .L438
/* 041C */ or     $t8, $t8, $at
.L420:
/* 0420 */ b      .L438
/* 0424 */ addiu  $t8, $zero, -0x1
/* 0428 */ mfc1   $t8, $f4
.L42C:
/* 042C */ nop
/* 0430 */ bltz   $t8, .L420
/* 0434 */ nop
.L438:
/* 0438 */ lhu    $t1, 0x8($s2)
/* 043C */ andi   $t0, $t8, 0xFFFF
/* 0440 */ ctc1   $t7, $31
/* 0444 */ slt    $at, $t0, $t1
/* 0448 */ beql   $at, $zero, .L490
/* 044C */ lbu    $t2, 0x50($s2)
/* 0450 */ lw     $t9, GOT_text($gp)
/* 0454 */ or     $a0, $s3, $zero
/* 0458 */ addiu  $t9, $t9, %lo(TumbleWeedBush_growTumbleweed)
/* 045C */ jalr   $t9
/* 0460 */ nop
/* 0464 */ addiu  $s0, $zero, -0x1
/* 0468 */ beq    $v0, $s0, .L48C
/* 046C */ lw     $gp, 0x40($sp)
.L470:
/* 0470 */ lw     $t9, GOT_text($gp)
/* 0474 */ or     $a0, $s3, $zero
/* 0478 */ addiu  $t9, $t9, %lo(TumbleWeedBush_growTumbleweed)
/* 047C */ jalr   $t9
/* 0480 */ nop
/* 0484 */ bne    $v0, $s0, .L470
/* 0488 */ lw     $gp, 0x40($sp)
.L48C:
/* 048C */ lbu    $t2, 0x50($s2)
.L490:
/* 0490 */ blez   $t2, .L4E4
.L494:
/* 0494 */ sll    $t3, $s1, 2
/* 0498 */ addu   $s0, $s2, $t3
/* 049C */ lw     $a0, 0xC($s0)
/* 04A0 */ beql   $a0, $zero, .L4D0
/* 04A4 */ lbu    $t7, 0x50($s2)
/* 04A8 */ lw     $t4, 0x68($a0)
/* 04AC */ lw     $t5, 0x0($t4)
/* 04B0 */ lw     $t9, 0x20($t5)
/* 04B4 */ jalr   $t9
/* 04B8 */ nop
/* 04BC */ slti   $at, $v0, 0x2
/* 04C0 */ bnez   $at, .L4CC
/* 04C4 */ lw     $gp, 0x40($sp)
/* 04C8 */ sw     $zero, 0xC($s0)
.L4CC:
/* 04CC */ lbu    $t7, 0x50($s2)
.L4D0:
/* 04D0 */ addiu  $s1, $s1, 0x1
/* 04D4 */ andi   $t6, $s1, 0xFF
/* 04D8 */ slt    $at, $t6, $t7
/* 04DC */ bnez   $at, .L494
/* 04E0 */ or     $s1, $t6, $zero
.L4E4:
/* 04E4 */ lw     $ra, 0x44($sp)
/* 04E8 */ lw     $s0, 0x24($sp)
/* 04EC */ lw     $s1, 0x28($sp)
/* 04F0 */ lw     $s2, 0x2C($sp)
/* 04F4 */ lw     $s3, 0x30($sp)
/* 04F8 */ lw     $s4, 0x34($sp)
/* 04FC */ lw     $s5, 0x38($sp)
/* 0500 */ lw     $s6, 0x3C($sp)
/* 0504 */ jr     $ra
/* 0508 */ addiu  $sp, $sp, 0x78

# export 2
glabel TumbleWeedBush_update
/* 050C */ sw     $a0, 0x0($sp)
/* 0510 */ jr     $ra
/* 0514 */ nop

# export 3
glabel TumbleWeedBush_print
/* 0518 */ lui    $gp, 0x0
/* 051C */ ori    $gp, $gp, 0x0
/* 0520 */ nop
/* 0524 */ addiu  $sp, $sp, -0x28
/* 0528 */ sw     $ra, 0x24($sp)
/* 052C */ sw     $gp, 0x20($sp)
/* 0530 */ sw     $a0, 0x28($sp)
/* 0534 */ sw     $a1, 0x2C($sp)
/* 0538 */ sw     $a2, 0x30($sp)
/* 053C */ sw     $a3, 0x34($sp)
/* 0540 */ lb     $t7, 0x3F($sp)
/* 0544 */ lw     $t6, 0x28($sp)
/* 0548 */ beqz   $t7, .L598
/* 054C */ lw     $v0, 0x4C($t6)
/* 0550 */ lw     $t9, GOT_objSetNextTint($gp)
/* 0554 */ lbu    $a0, 0x20($v0)
/* 0558 */ lbu    $a1, 0x21($v0)
/* 055C */ jalr   $t9
/* 0560 */ lbu    $a2, 0x22($v0)
/* 0564 */ lw     $gp, 0x20($sp)
/* 0568 */ lui    $at, 0x3F80
/* 056C */ mtc1   $at, $f4
/* 0570 */ lw     $t9, GOT_objDrawModel($gp)
/* 0574 */ lw     $t8, 0x38($sp)
/* 0578 */ lw     $a0, 0x28($sp)
/* 057C */ lw     $a1, 0x2C($sp)
/* 0580 */ lw     $a2, 0x30($sp)
/* 0584 */ lw     $a3, 0x34($sp)
/* 0588 */ swc1   $f4, 0x14($sp)
/* 058C */ jalr   $t9
/* 0590 */ sw     $t8, 0x10($sp)
/* 0594 */ lw     $gp, 0x20($sp)
.L598:
/* 0598 */ lw     $ra, 0x24($sp)
/* 059C */ addiu  $sp, $sp, 0x28
/* 05A0 */ jr     $ra
/* 05A4 */ nop

# export 4
glabel TumbleWeedBush_free
/* 05A8 */ sw     $a0, 0x0($sp)
/* 05AC */ sw     $a1, 0x4($sp)
/* 05B0 */ jr     $ra
/* 05B4 */ nop

# export 5
glabel TumbleWeedBush_getModelFlags
/* 05B8 */ sw     $a0, 0x0($sp)
/* 05BC */ or     $v0, $zero, $zero
/* 05C0 */ jr     $ra
/* 05C4 */ nop

# export 6
glabel TumbleWeedBush_getStateSize
/* 05C8 */ sw     $a0, 0x0($sp)
/* 05CC */ sw     $a1, 0x4($sp)
/* 05D0 */ addiu  $v0, $zero, 0x54
/* 05D4 */ jr     $ra
/* 05D8 */ nop

# clears the entry of a tumbleweed in its list of 3 or 4
# export 7
glabel TumbleWeedBush_forgetTumbleweed
/* 05DC */ lw     $v0, 0xB8($a0)
/* 05E0 */ or     $v1, $zero, $zero
/* 05E4 */ lbu    $a2, 0x50($v0)
/* 05E8 */ or     $a0, $v0, $zero
/* 05EC */ blez   $a2, .L618
/* 05F0 */ nop
.L5F4:
/* 05F4 */ lw     $t6, 0xC($a0)
/* 05F8 */ addiu  $v1, $v1, 0x1
/* 05FC */ bnel   $a1, $t6, .L610
/* 0600 */ slt    $at, $v1, $a2
/* 0604 */ sw     $zero, 0xC($a0)
/* 0608 */ lbu    $a2, 0x50($v0)
/* 060C */ slt    $at, $v1, $a2
.L610:
/* 0610 */ bnez   $at, .L5F4
/* 0614 */ addiu  $a0, $a0, 0x4
.L618:
/* 0618 */ jr     $ra
/* 061C */ nop

# creates a tumbleweed at a free place of the bush if there are less than 7; kind 1 only at night
glabel TumbleWeedBush_growTumbleweed
/* 0620 */ lui    $gp, 0x0
/* 0624 */ ori    $gp, $gp, 0x0
/* 0628 */ nop
/* 062C */ addiu  $sp, $sp, -0x58
/* 0630 */ sw     $ra, 0x24($sp)
/* 0634 */ sw     $gp, 0x20($sp)
/* 0638 */ sw     $s0, 0x1C($sp)
/* 063C */ sw     $a0, 0x58($sp)
/* 0640 */ lw     $t6, 0x58($sp)
/* 0644 */ addiu  $at, $zero, 0x28D
/* 0648 */ lh     $a1, 0x46($t6)
/* 064C */ lw     $t1, 0xB8($t6)
/* 0650 */ lw     $a2, 0x4C($t6)
/* 0654 */ beq    $a1, $at, .L674
/* 0658 */ addiu  $at, $zero, 0x3FD
/* 065C */ beq    $a1, $at, .L6B8
/* 0660 */ addiu  $at, $zero, 0x4B9
/* 0664 */ beq    $a1, $at, .L6C0
/* 0668 */ addiu  $s0, $zero, 0x4BA
/* 066C */ b      .L6C0
/* 0670 */ lw     $s0, 0x34($sp)
.L674:
/* 0674 */ lw     $t7, GOT_gDLL_newday($gp)
/* 0678 */ sw     $a2, 0x50($sp)
/* 067C */ sw     $t1, 0x54($sp)
/* 0680 */ lw     $t7, 0x0($t7)
/* 0684 */ addiu  $a0, $sp, 0x30
/* 0688 */ lw     $t8, 0x0($t7)
/* 068C */ lw     $t9, 0x24($t8)  # gDLL_newday[8]
/* 0690 */ jalr   $t9
/* 0694 */ nop
/* 0698 */ lw     $gp, 0x20($sp)
/* 069C */ lw     $a2, 0x50($sp)
/* 06A0 */ bnez   $v0, .L6B0
/* 06A4 */ lw     $t1, 0x54($sp)
/* 06A8 */ b      .L9B8
/* 06AC */ addiu  $v0, $zero, -0x1
.L6B0:
/* 06B0 */ b      .L6C0
/* 06B4 */ addiu  $s0, $zero, 0x39D
.L6B8:
/* 06B8 */ b      .L6C0
/* 06BC */ addiu  $s0, $zero, 0x3FB
.L6C0:
/* 06C0 */ sw     $zero, 0x40($sp)
/* 06C4 */ lbu    $t3, 0x50($t1)
/* 06C8 */ addiu  $t0, $zero, -0x1
/* 06CC */ or     $v0, $t1, $zero
/* 06D0 */ blez   $t3, .L70C
/* 06D4 */ addiu  $v1, $zero, -0x1
/* 06D8 */ lw     $t4, 0xC($v0)
.L6DC:
/* 06DC */ lw     $t5, 0x40($sp)
/* 06E0 */ bnez   $t4, .L6EC
/* 06E4 */ addiu  $t6, $t5, 0x1
/* 06E8 */ lw     $t0, 0x40($sp)
.L6EC:
/* 06EC */ sw     $t6, 0x40($sp)
/* 06F0 */ lbu    $t7, 0x50($t1)
/* 06F4 */ addiu  $v0, $v0, 0x4
/* 06F8 */ slt    $at, $t6, $t7
/* 06FC */ beql   $at, $zero, .L710
/* 0700 */ addiu  $v1, $zero, -0x1
/* 0704 */ beql   $t0, $v1, .L6DC
/* 0708 */ lw     $t4, 0xC($v0)
.L70C:
/* 070C */ addiu  $v1, $zero, -0x1
.L710:
/* 0710 */ bne    $t0, $v1, .L720
/* 0714 */ addiu  $a0, $sp, 0x40
/* 0718 */ b      .L9B8
/* 071C */ addiu  $v0, $zero, -0x1
.L720:
/* 0720 */ lw     $t9, GOT_objGetList($gp)
/* 0724 */ addiu  $a1, $sp, 0x3C
/* 0728 */ sw     $a2, 0x50($sp)
/* 072C */ sw     $t0, 0x44($sp)
/* 0730 */ jalr   $t9
/* 0734 */ sw     $t1, 0x54($sp)
/* 0738 */ lw     $t8, 0x40($sp)
/* 073C */ lw     $t9, 0x3C($sp)
/* 0740 */ lw     $gp, 0x20($sp)
/* 0744 */ lw     $a2, 0x50($sp)
/* 0748 */ slt    $at, $t8, $t9
/* 074C */ lw     $t0, 0x44($sp)
/* 0750 */ lw     $t1, 0x54($sp)
/* 0754 */ beqz   $at, .L798
/* 0758 */ or     $a0, $zero, $zero
/* 075C */ sll    $t3, $t8, 2
/* 0760 */ addu   $v1, $v0, $t3
/* 0764 */ lw     $t4, 0x0($v1)
.L768:
/* 0768 */ lw     $t6, 0x40($sp)
/* 076C */ addiu  $v1, $v1, 0x4
/* 0770 */ lh     $t5, 0x46($t4)
/* 0774 */ addiu  $t7, $t6, 0x1
/* 0778 */ sw     $t7, 0x40($sp)
/* 077C */ bne    $s0, $t5, .L788
/* 0780 */ lw     $t9, 0x40($sp)
/* 0784 */ addiu  $a0, $a0, 0x1
.L788:
/* 0788 */ lw     $t8, 0x3C($sp)
/* 078C */ slt    $at, $t9, $t8
/* 0790 */ bnel   $at, $zero, .L768
/* 0794 */ lw     $t4, 0x0($v1)
.L798:
/* 0798 */ slti   $at, $a0, 0x7
/* 079C */ bnez   $at, .L7AC
/* 07A0 */ addiu  $a0, $zero, 0x20
/* 07A4 */ b      .L9B8
/* 07A8 */ addiu  $v0, $zero, -0x1
.L7AC:
/* 07AC */ lw     $t9, GOT_objNewPlacement($gp)
/* 07B0 */ or     $a1, $s0, $zero
/* 07B4 */ sw     $a2, 0x50($sp)
/* 07B8 */ sw     $t0, 0x44($sp)
/* 07BC */ jalr   $t9
/* 07C0 */ sw     $t1, 0x54($sp)
/* 07C4 */ lw     $t0, 0x44($sp)
/* 07C8 */ lw     $t1, 0x54($sp)
/* 07CC */ lw     $t2, 0x58($sp)
/* 07D0 */ sll    $t3, $t0, 2
/* 07D4 */ subu   $t3, $t3, $t0
/* 07D8 */ sll    $t3, $t3, 2
/* 07DC */ addu   $v1, $t1, $t3
/* 07E0 */ lwc1   $f4, 0x1C($v1)
/* 07E4 */ lwc1   $f6, 0xC($t2)
/* 07E8 */ lw     $a2, 0x50($sp)
/* 07EC */ lw     $gp, 0x20($sp)
/* 07F0 */ add.s  $f8, $f4, $f6
/* 07F4 */ lui    $at, 0x4280
/* 07F8 */ or     $s0, $v0, $zero
/* 07FC */ swc1   $f8, 0x8($v0)
/* 0800 */ lwc1   $f10, 0x20($v1)
/* 0804 */ lwc1   $f16, 0x10($t2)
/* 0808 */ add.s  $f18, $f10, $f16
/* 080C */ mtc1   $at, $f10
/* 0810 */ swc1   $f18, 0xC($v0)
/* 0814 */ lwc1   $f4, 0x24($v1)
/* 0818 */ lwc1   $f6, 0x14($t2)
/* 081C */ add.s  $f8, $f4, $f6
/* 0820 */ swc1   $f8, 0x10($v0)
/* 0824 */ lbu    $t4, 0x4($a2)
/* 0828 */ sb     $t4, 0x4($v0)
/* 082C */ lbu    $t5, 0x5($a2)
/* 0830 */ sb     $t5, 0x5($v0)
/* 0834 */ lbu    $t6, 0x6($a2)
/* 0838 */ sb     $t6, 0x6($v0)
/* 083C */ lbu    $t7, 0x7($a2)
/* 0840 */ swc1   $f10, 0x1C($v0)
/* 0844 */ sb     $t7, 0x7($v0)
/* 0848 */ lbu    $t9, 0x4C($t1)
/* 084C */ andi   $t8, $t9, 0x1
/* 0850 */ beqz   $t8, .L930
/* 0854 */ nop
/* 0858 */ lw     $a2, 0x4C($t2)
/* 085C */ addiu  $at, $zero, 0x292C
/* 0860 */ lw     $t3, 0x14($a2)
/* 0864 */ bne    $t3, $at, .L930
/* 0868 */ nop
/* 086C */ lhu    $t4, 0x4E($t1)
/* 0870 */ addiu  $at, $zero, 0x6
/* 0874 */ addiu  $t5, $zero, 0x1
/* 0878 */ bne    $t4, $at, .L930
/* 087C */ addiu  $a0, $sp, 0x40
/* 0880 */ sb     $t5, 0x1B($v0)
/* 0884 */ lw     $t9, GOT_objGetList($gp)
/* 0888 */ sw     $t1, 0x54($sp)
/* 088C */ sw     $t0, 0x44($sp)
/* 0890 */ jalr   $t9
/* 0894 */ addiu  $a1, $sp, 0x3C
/* 0898 */ lw     $t6, 0x40($sp)
/* 089C */ lw     $t7, 0x3C($sp)
/* 08A0 */ lw     $gp, 0x20($sp)
/* 08A4 */ lw     $t0, 0x44($sp)
/* 08A8 */ slt    $at, $t6, $t7
/* 08AC */ lw     $t1, 0x54($sp)
/* 08B0 */ beqz   $at, .L930
/* 08B4 */ lw     $t2, 0x58($sp)
/* 08B8 */ addiu  $a0, $zero, 0x27F
.L8BC:
/* 08BC */ lw     $t9, 0x40($sp)
/* 08C0 */ sll    $t8, $t9, 2
/* 08C4 */ addu   $t3, $v0, $t8
/* 08C8 */ lw     $v1, 0x0($t3)
/* 08CC */ lh     $t4, 0x46($v1)
/* 08D0 */ bnel   $a0, $t4, .L91C
/* 08D4 */ lw     $t7, 0x40($sp)
/* 08D8 */ lwc1   $f16, 0xC($v1)
/* 08DC */ swc1   $f16, 0x8($s0)
/* 08E0 */ lw     $t5, 0x40($sp)
/* 08E4 */ sll    $t6, $t5, 2
/* 08E8 */ addu   $t7, $v0, $t6
/* 08EC */ lw     $t9, 0x0($t7)
/* 08F0 */ lwc1   $f18, 0x10($t9)
/* 08F4 */ swc1   $f18, 0xC($s0)
/* 08F8 */ lw     $t8, 0x40($sp)
/* 08FC */ sll    $t3, $t8, 2
/* 0900 */ addu   $t4, $v0, $t3
/* 0904 */ lw     $t5, 0x0($t4)
/* 0908 */ lwc1   $f4, 0x14($t5)
/* 090C */ swc1   $f4, 0x10($s0)
/* 0910 */ lw     $t6, 0x3C($sp)
/* 0914 */ sw     $t6, 0x40($sp)
/* 0918 */ lw     $t7, 0x40($sp)
.L91C:
/* 091C */ lw     $t8, 0x3C($sp)
/* 0920 */ addiu  $t9, $t7, 0x1
/* 0924 */ slt    $at, $t9, $t8
/* 0928 */ bnez   $at, .L8BC
/* 092C */ sw     $t9, 0x40($sp)
.L930:
/* 0930 */ lw     $t9, GOT_objSetupObject($gp)
/* 0934 */ lw     $t3, 0x30($t2)
/* 0938 */ lb     $a2, 0xAC($t2)
/* 093C */ sw     $t1, 0x54($sp)
/* 0940 */ sw     $t0, 0x44($sp)
/* 0944 */ or     $a0, $s0, $zero
/* 0948 */ addiu  $a1, $zero, 0x5
/* 094C */ addiu  $a3, $zero, -0x1
/* 0950 */ jalr   $t9
/* 0954 */ sw     $t3, 0x10($sp)
/* 0958 */ lw     $t0, 0x44($sp)
/* 095C */ lw     $t1, 0x54($sp)
/* 0960 */ lw     $t2, 0x58($sp)
/* 0964 */ sll    $t4, $t0, 2
/* 0968 */ lw     $gp, 0x20($sp)
/* 096C */ addu   $t5, $t1, $t4
/* 0970 */ sw     $v0, 0xC($t5)
/* 0974 */ lw     $t6, 0x68($v0)
/* 0978 */ or     $a0, $v0, $zero
/* 097C */ lw     $a2, 0x14($t2)
/* 0980 */ lw     $t7, 0x0($t6)
/* 0984 */ lw     $a1, 0xC($t2)
/* 0988 */ lw     $t9, 0x24($t7)
/* 098C */ jalr   $t9
/* 0990 */ nop
/* 0994 */ lw     $t1, 0x54($sp)
/* 0998 */ lw     $t0, 0x44($sp)
/* 099C */ lw     $gp, 0x20($sp)
/* 09A0 */ lhu    $t8, 0x4E($t1)
/* 09A4 */ sll    $v0, $t0, 24
/* 09A8 */ sra    $t4, $v0, 24
/* 09AC */ addiu  $t3, $t8, 0x1
/* 09B0 */ or     $v0, $t4, $zero
/* 09B4 */ sh     $t3, 0x4E($t1)
.L9B8:
/* 09B8 */ lw     $ra, 0x24($sp)
/* 09BC */ lw     $s0, 0x1C($sp)
/* 09C0 */ addiu  $sp, $sp, 0x58
/* 09C4 */ jr     $ra
/* 09C8 */ nop
/* 09CC */ nop

dll_rodata
ro_0:
    .asciz "TumbleWeed cannot determin control type because of an incorrect object number."
    .balign 4

dll_data
data_0:
    .word 0xC1B00000  # -22f
    .word 0x42600000  # 56f
    .word 0x00000000
    .word 0x00000000
    .word 0x42BE0000  # 95f
    .word 0x42580000  # 54f
    .word 0x41900000  # 18f
    .word 0x42B40000  # 90f
    .word 0xC1400000  # -12f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x42B40000  # 90f
    .word 0x42600000  # 56f
    .word 0x40800000  # 4f
    .word 0x43070000  # 135f
    .word 0xC28C0000  # -70f
    .word 0x42080000  # 34f
    .word 0x42BC0000  # 94f
    .word 0x00000000
    .word 0xC2700000  # -60f
    .word 0x42B00000  # 88f
    .word 0x00000000
