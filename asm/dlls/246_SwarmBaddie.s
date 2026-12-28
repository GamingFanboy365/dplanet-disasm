# DLL 246 (id 0x8025): SwarmBaddie (objects: SwarmBaddie)
# text 0xA90, rodata 0x20, data 0x10, bss 0x10
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   SwarmBaddie_ctor
dll_dtor   SwarmBaddie_dtor
dll_export SwarmBaddie_setup  # 0
dll_export SwarmBaddie_control  # 1
dll_export SwarmBaddie_update  # 2
dll_export SwarmBaddie_print  # 3
dll_export SwarmBaddie_free  # 4
dll_export SwarmBaddie_getModelFlags  # 5
dll_export SwarmBaddie_getStateSize  # 6
dll_header_end

dll_got
got_import mmAlloc, 0x10
got_import bzero, 0x14
got_import gDLL_curves, 0x18
got_import gDLL_amsfx, 0x1C
got_import objGetHitAt, 0x20
got_import objSetAttack, 0x24
got_import objHitsOn, 0x28
got_import sinCosF_A, 0x2C
got_import gDLL_partfx, 0x30
got_import objGetPlayer, 0x34
got_import sqrtf, 0x38
got_import objRemoveFromGroup, 0x3C
got_import mmFree, 0x40
got_import curveMoveAdvance, 0x44
got_import D_8008C958, 0x48
got_import objMove, 0x4C
dll_gp_relocs
    .word SwarmBaddie_setup
    .word SwarmBaddie_control
    .word SwarmBaddie_free
    .word SwarmBaddie_move
dll_data_relocs
dll_got_end

dll_text

glabel SwarmBaddie_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SwarmBaddie_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SwarmBaddie_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x38
/* 0028 */ sw     $s1, 0x2C($sp)
/* 002C */ or     $s1, $a0, $zero
/* 0030 */ sw     $ra, 0x34($sp)
/* 0034 */ sw     $gp, 0x30($sp)
/* 0038 */ sw     $s0, 0x28($sp)
/* 003C */ lh     $t6, 0x1A($a1)
/* 0040 */ lui    $at, 0x4248
/* 0044 */ mtc1   $at, $f8
/* 0048 */ mtc1   $t6, $f4
/* 004C */ lw     $s0, 0xB8($s1)
/* 0050 */ lui    $at, 0x4080
/* 0054 */ cvt.s.w $f6, $f4
/* 0058 */ mtc1   $at, $f4
/* 005C */ lui    $at, 0x3F80
/* 0060 */ div.s  $f10, $f6, $f8
/* 0064 */ mtc1   $at, $f8
/* 0068 */ swc1   $f10, 0x8($s0)
/* 006C */ lb     $t7, 0x19($a1)
/* 0070 */ swc1   $f8, 0x18($s0)
/* 0074 */ mtc1   $t7, $f16
/* 0078 */ nop
/* 007C */ cvt.s.w $f18, $f16
/* 0080 */ mul.s  $f6, $f18, $f4
/* 0084 */ bnez   $a2, .L1AC
/* 0088 */ swc1   $f6, 0x14($s0)
/* 008C */ lw     $t9, GOT_mmAlloc($gp)
/* 0090 */ addiu  $a0, $zero, 0x108
/* 0094 */ addiu  $a1, $zero, 0x1A
/* 0098 */ jalr   $t9
/* 009C */ or     $a2, $zero, $zero
/* 00A0 */ lw     $gp, 0x30($sp)
/* 00A4 */ beqz   $v0, .LC4
/* 00A8 */ sw     $v0, 0x0($s0)
/* 00AC */ lw     $t9, GOT_bzero($gp)
/* 00B0 */ or     $a0, $v0, $zero
/* 00B4 */ addiu  $a1, $zero, 0x108
/* 00B8 */ jalr   $t9
/* 00BC */ nop
/* 00C0 */ lw     $gp, 0x30($sp)
.LC4:
/* 00C4 */ lw     $t9, GOT_gDLL_curves($gp)
/* 00C8 */ lw     $a0, 0x0($s0)
/* 00CC */ lw     $a2, 0x14($s0)
/* 00D0 */ lw     $t9, 0x0($t9)
/* 00D4 */ addiu  $t8, $zero, -0x1
/* 00D8 */ sw     $t8, 0x10($sp)
/* 00DC */ lw     $t0, 0x0($t9)
/* 00E0 */ lw     $a3, GOT_data($gp)
/* 00E4 */ or     $a1, $s1, $zero
/* 00E8 */ lw     $t9, 0x8C($t0)  # gDLL_curves[34]
/* 00EC */ addiu  $a3, $a3, %lo(data_0)
/* 00F0 */ jalr   $t9
/* 00F4 */ nop
/* 00F8 */ bnez   $v0, .L10C
/* 00FC */ lw     $gp, 0x30($sp)
/* 0100 */ lbu    $t1, 0x24($s0)
/* 0104 */ ori    $t2, $t1, 0x1
/* 0108 */ sb     $t2, 0x24($s0)
.L10C:
/* 010C */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0110 */ sw     $zero, 0x10($sp)
/* 0114 */ sw     $zero, 0x14($sp)
/* 0118 */ lw     $t3, 0x0($t3)
/* 011C */ sw     $zero, 0x18($sp)
/* 0120 */ or     $a0, $s1, $zero
/* 0124 */ lw     $t4, 0x0($t3)
/* 0128 */ addiu  $a1, $zero, 0xB83
/* 012C */ addiu  $a2, $zero, 0x7F
/* 0130 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0134 */ or     $a3, $zero, $zero
/* 0138 */ jalr   $t9
/* 013C */ nop
/* 0140 */ lw     $gp, 0x30($sp)
/* 0144 */ sw     $v0, 0x1C($s0)
/* 0148 */ sw     $zero, 0x18($sp)
/* 014C */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 0150 */ sw     $zero, 0x14($sp)
/* 0154 */ sw     $zero, 0x10($sp)
/* 0158 */ lw     $t5, 0x0($t5)
/* 015C */ or     $a0, $s1, $zero
/* 0160 */ addiu  $a1, $zero, 0xB83
/* 0164 */ lw     $t6, 0x0($t5)
/* 0168 */ addiu  $a2, $zero, 0x40
/* 016C */ or     $a3, $zero, $zero
/* 0170 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 0174 */ jalr   $t9
/* 0178 */ nop
/* 017C */ lw     $gp, 0x30($sp)
/* 0180 */ sw     $v0, 0x20($s0)
/* 0184 */ lui    $a1, 0x3F33
/* 0188 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 018C */ ori    $a1, $a1, 0x3333
/* 0190 */ or     $a0, $v0, $zero
/* 0194 */ lw     $t7, 0x0($t7)
/* 0198 */ lw     $t8, 0x0($t7)
/* 019C */ lw     $t9, 0x18($t8)  # gDLL_amsfx[5]
/* 01A0 */ jalr   $t9
/* 01A4 */ nop
/* 01A8 */ lw     $gp, 0x30($sp)
.L1AC:
/* 01AC */ lhu    $t0, 0xB0($s1)
/* 01B0 */ ori    $t1, $t0, 0x2000
/* 01B4 */ sh     $t1, 0xB0($s1)
/* 01B8 */ lw     $ra, 0x34($sp)
/* 01BC */ lw     $s0, 0x28($sp)
/* 01C0 */ lw     $s1, 0x2C($sp)
/* 01C4 */ jr     $ra
/* 01C8 */ addiu  $sp, $sp, 0x38

# export 1
glabel SwarmBaddie_control
/* 01CC */ lui    $gp, 0x0
/* 01D0 */ ori    $gp, $gp, 0x0
/* 01D4 */ nop
/* 01D8 */ addiu  $sp, $sp, -0x70
/* 01DC */ sw     $s1, 0x2C($sp)
/* 01E0 */ or     $s1, $a0, $zero
/* 01E4 */ sw     $ra, 0x34($sp)
/* 01E8 */ sw     $gp, 0x30($sp)
/* 01EC */ sw     $s0, 0x28($sp)
/* 01F0 */ lw     $s0, 0xB8($s1)
/* 01F4 */ addiu  $t9, $sp, 0x4C
/* 01F8 */ addiu  $t7, $sp, 0x54
/* 01FC */ lw     $t6, 0x0($s0)
/* 0200 */ sw     $t9, 0x18($sp)
/* 0204 */ lw     $t9, GOT_objGetHitAt($gp)
/* 0208 */ addiu  $t8, $sp, 0x50
/* 020C */ sw     $t8, 0x14($sp)
/* 0210 */ sw     $t7, 0x10($sp)
/* 0214 */ or     $a0, $s1, $zero
/* 0218 */ addiu  $a1, $sp, 0x64
/* 021C */ addiu  $a2, $sp, 0x44
/* 0220 */ addiu  $a3, $sp, 0x40
/* 0224 */ jalr   $t9
/* 0228 */ sw     $t6, 0x68($sp)
/* 022C */ beqz   $v0, .L244
/* 0230 */ lw     $gp, 0x30($sp)
/* 0234 */ lui    $at, 0x4000
/* 0238 */ mtc1   $at, $f4
/* 023C */ nop
/* 0240 */ swc1   $f4, 0x18($s0)
.L244:
/* 0244 */ lw     $t9, GOT_objSetAttack($gp)
/* 0248 */ or     $a0, $s1, $zero
/* 024C */ addiu  $a1, $zero, 0xA
/* 0250 */ addiu  $a2, $zero, 0x1
/* 0254 */ jalr   $t9
/* 0258 */ or     $a3, $zero, $zero
/* 025C */ lw     $gp, 0x30($sp)
/* 0260 */ or     $a0, $s1, $zero
/* 0264 */ lw     $t9, GOT_objHitsOn($gp)
/* 0268 */ jalr   $t9
/* 026C */ nop
/* 0270 */ lui    $at, 0x3F80
/* 0274 */ mtc1   $at, $f6
/* 0278 */ lwc1   $f0, 0x18($s0)
/* 027C */ lw     $gp, 0x30($sp)
/* 0280 */ c.lt.s $f6, $f0
/* 0284 */ nop
/* 0288 */ bc1fl  .L2A4
/* 028C */ lh     $t0, 0x26($s0)
/* 0290 */ lw     $at, GOT_ro($gp)
/* 0294 */ lwc1   $f8, %lo(ro_0)($at)
/* 0298 */ sub.s  $f10, $f0, $f8
/* 029C */ swc1   $f10, 0x18($s0)
/* 02A0 */ lh     $t0, 0x26($s0)
.L2A4:
/* 02A4 */ lh     $t1, 0x28($s0)
/* 02A8 */ lw     $t9, GOT_sinCosF_A($gp)
/* 02AC */ addu   $a0, $t0, $t1
/* 02B0 */ sll    $t2, $a0, 16
/* 02B4 */ jalr   $t9
/* 02B8 */ sra    $a0, $t2, 16
/* 02BC */ lw     $gp, 0x30($sp)
/* 02C0 */ lwc1   $f4, 0x18($s0)
/* 02C4 */ lw     $a0, 0x1C($s0)
/* 02C8 */ lw     $at, GOT_ro($gp)
/* 02CC */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 02D0 */ lwc1   $f16, %lo(ro_4)($at)
/* 02D4 */ lw     $t4, 0x0($t4)
/* 02D8 */ mul.s  $f18, $f0, $f16
/* 02DC */ lw     $t5, 0x0($t4)
/* 02E0 */ lw     $t9, 0x18($t5)  # gDLL_amsfx[5]
/* 02E4 */ add.s  $f6, $f18, $f4
/* 02E8 */ mfc1   $a1, $f6
/* 02EC */ jalr   $t9
/* 02F0 */ nop
/* 02F4 */ lui    $at, 0x427C
/* 02F8 */ mtc1   $at, $f10
/* 02FC */ lwc1   $f8, 0x18($s0)
/* 0300 */ addiu  $a1, $zero, 0x1
/* 0304 */ lw     $gp, 0x30($sp)
/* 0308 */ mul.s  $f16, $f8, $f10
/* 030C */ lw     $a0, 0x1C($s0)
/* 0310 */ cfc1   $t6, $31
/* 0314 */ ctc1   $a1, $31
/* 0318 */ nop
/* 031C */ cvt.w.s $f18, $f16
/* 0320 */ cfc1   $a1, $31
/* 0324 */ nop
/* 0328 */ andi   $a1, $a1, 0x78
/* 032C */ beqz   $a1, .L378
/* 0330 */ lui    $at, 0x4F00
/* 0334 */ mtc1   $at, $f18
/* 0338 */ addiu  $a1, $zero, 0x1
/* 033C */ sub.s  $f18, $f16, $f18
/* 0340 */ ctc1   $a1, $31
/* 0344 */ nop
/* 0348 */ cvt.w.s $f18, $f18
/* 034C */ cfc1   $a1, $31
/* 0350 */ nop
/* 0354 */ andi   $a1, $a1, 0x78
/* 0358 */ bnez   $a1, .L370
/* 035C */ nop
/* 0360 */ mfc1   $a1, $f18
/* 0364 */ lui    $at, 0x8000
/* 0368 */ b      .L388
/* 036C */ or     $a1, $a1, $at
.L370:
/* 0370 */ b      .L388
/* 0374 */ addiu  $a1, $zero, -0x1
.L378:
/* 0378 */ mfc1   $a1, $f18
/* 037C */ nop
/* 0380 */ bltz   $a1, .L370
/* 0384 */ nop
.L388:
/* 0388 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 038C */ ctc1   $t6, $31
/* 0390 */ andi   $t7, $a1, 0xFF
/* 0394 */ lw     $t8, 0x0($t8)
/* 0398 */ or     $a1, $t7, $zero
/* 039C */ lw     $t0, 0x0($t8)
/* 03A0 */ lw     $t9, 0x14($t0)  # gDLL_amsfx[4]
/* 03A4 */ jalr   $t9
/* 03A8 */ nop
/* 03AC */ lw     $gp, 0x30($sp)
/* 03B0 */ addiu  $t1, $zero, -0x1
/* 03B4 */ addiu  $t2, $s0, 0x18
/* 03B8 */ lw     $t3, GOT_gDLL_partfx($gp)
/* 03BC */ sw     $t2, 0x14($sp)
/* 03C0 */ sw     $t1, 0x10($sp)
/* 03C4 */ lw     $t3, 0x0($t3)
/* 03C8 */ or     $a0, $s1, $zero
/* 03CC */ addiu  $a1, $zero, 0x336
/* 03D0 */ lw     $t4, 0x0($t3)
/* 03D4 */ or     $a2, $zero, $zero
/* 03D8 */ addiu  $a3, $zero, 0x2
/* 03DC */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 03E0 */ jalr   $t9
/* 03E4 */ nop
/* 03E8 */ lw     $gp, 0x30($sp)
/* 03EC */ lw     $t9, GOT_objGetPlayer($gp)
/* 03F0 */ jalr   $t9
/* 03F4 */ nop
/* 03F8 */ lw     $gp, 0x30($sp)
/* 03FC */ beqz   $v0, .L46C
/* 0400 */ sw     $v0, 0x4($s0)
/* 0404 */ lwc1   $f4, 0x18($v0)
/* 0408 */ lwc1   $f6, 0x18($s1)
/* 040C */ lw     $t9, GOT_sqrtf($gp)
/* 0410 */ sub.s  $f8, $f4, $f6
/* 0414 */ swc1   $f8, 0x58($sp)
/* 0418 */ lw     $t6, 0x4($s0)
/* 041C */ lwc1   $f16, 0x1C($s1)
/* 0420 */ lwc1   $f10, 0x1C($t6)
/* 0424 */ sub.s  $f18, $f10, $f16
/* 0428 */ lwc1   $f10, 0x58($sp)
/* 042C */ swc1   $f18, 0x5C($sp)
/* 0430 */ lw     $t7, 0x4($s0)
/* 0434 */ lwc1   $f6, 0x20($s1)
/* 0438 */ mul.s  $f16, $f10, $f10
/* 043C */ lwc1   $f4, 0x20($t7)
/* 0440 */ lwc1   $f18, 0x5C($sp)
/* 0444 */ sub.s  $f8, $f4, $f6
/* 0448 */ mul.s  $f4, $f18, $f18
/* 044C */ swc1   $f8, 0x60($sp)
/* 0450 */ lwc1   $f8, 0x60($sp)
/* 0454 */ mul.s  $f10, $f8, $f8
/* 0458 */ add.s  $f6, $f16, $f4
/* 045C */ jalr   $t9
/* 0460 */ add.s  $f12, $f10, $f6
/* 0464 */ lw     $gp, 0x30($sp)
/* 0468 */ swc1   $f0, 0xC($s0)
.L46C:
/* 046C */ lw     $v0, 0x68($sp)
/* 0470 */ beql   $v0, $zero, .L4DC
/* 0474 */ lbu    $v0, 0x24($s0)
/* 0478 */ lwc1   $f18, 0x68($v0)
/* 047C */ lwc1   $f16, 0x18($s1)
/* 0480 */ lw     $t9, GOT_sqrtf($gp)
/* 0484 */ sub.s  $f4, $f18, $f16
/* 0488 */ swc1   $f4, 0x58($sp)
/* 048C */ lwc1   $f10, 0x1C($s1)
/* 0490 */ lwc1   $f8, 0x6C($v0)
/* 0494 */ sub.s  $f6, $f8, $f10
/* 0498 */ lwc1   $f8, 0x58($sp)
/* 049C */ swc1   $f6, 0x5C($sp)
/* 04A0 */ lwc1   $f16, 0x20($s1)
/* 04A4 */ lwc1   $f18, 0x70($v0)
/* 04A8 */ mul.s  $f10, $f8, $f8
/* 04AC */ lwc1   $f6, 0x5C($sp)
/* 04B0 */ sub.s  $f4, $f18, $f16
/* 04B4 */ mul.s  $f18, $f6, $f6
/* 04B8 */ swc1   $f4, 0x60($sp)
/* 04BC */ lwc1   $f4, 0x60($sp)
/* 04C0 */ mul.s  $f8, $f4, $f4
/* 04C4 */ add.s  $f16, $f10, $f18
/* 04C8 */ jalr   $t9
/* 04CC */ add.s  $f12, $f8, $f16
/* 04D0 */ lw     $gp, 0x30($sp)
/* 04D4 */ swc1   $f0, 0x10($s0)
/* 04D8 */ lbu    $v0, 0x24($s0)
.L4DC:
/* 04DC */ lui    $at, 0x437A
/* 04E0 */ andi   $t8, $v0, 0x2
/* 04E4 */ beql   $t8, $zero, .L51C
/* 04E8 */ andi   $t3, $v0, 0x4
/* 04EC */ mtc1   $at, $f6
/* 04F0 */ lwc1   $f10, 0x10($s0)
/* 04F4 */ andi   $t1, $v0, 0xFFFD
/* 04F8 */ ori    $t2, $t1, 0x4
/* 04FC */ c.lt.s $f6, $f10
/* 0500 */ nop
/* 0504 */ bc1fl  .L51C
/* 0508 */ andi   $t3, $v0, 0x4
/* 050C */ sb     $t1, 0x24($s0)
/* 0510 */ sb     $t2, 0x24($s0)
/* 0514 */ andi   $v0, $t2, 0xFF
/* 0518 */ andi   $t3, $v0, 0x4
.L51C:
/* 051C */ beqz   $t3, .L548
/* 0520 */ lui    $at, 0x4270
/* 0524 */ lwc1   $f18, 0x10($s0)
/* 0528 */ mtc1   $at, $f4
/* 052C */ andi   $t4, $v0, 0xFFFB
/* 0530 */ c.lt.s $f18, $f4
/* 0534 */ nop
/* 0538 */ bc1fl  .L54C
/* 053C */ andi   $t9, $v0, 0x6
/* 0540 */ sb     $t4, 0x24($s0)
/* 0544 */ andi   $v0, $t4, 0xFF
.L548:
/* 0548 */ andi   $t9, $v0, 0x6
.L54C:
/* 054C */ bnez   $t9, .L580
/* 0550 */ nop
/* 0554 */ lw     $t5, 0x4($s0)
/* 0558 */ beqz   $t5, .L580
/* 055C */ nop
/* 0560 */ lwc1   $f8, 0xC($s0)
/* 0564 */ lwc1   $f16, 0x14($s0)
/* 0568 */ ori    $t6, $v0, 0x2
/* 056C */ c.lt.s $f8, $f16
/* 0570 */ nop
/* 0574 */ bc1f   .L580
/* 0578 */ nop
/* 057C */ sb     $t6, 0x24($s0)
.L580:
/* 0580 */ lw     $t9, GOT_text($gp)
/* 0584 */ or     $a0, $s1, $zero
/* 0588 */ or     $a1, $s0, $zero
/* 058C */ addiu  $t9, $t9, %lo(SwarmBaddie_move)
/* 0590 */ jalr   $t9
/* 0594 */ nop
/* 0598 */ lw     $gp, 0x30($sp)
/* 059C */ lw     $ra, 0x34($sp)
/* 05A0 */ lw     $s0, 0x28($sp)
/* 05A4 */ lw     $s1, 0x2C($sp)
/* 05A8 */ jr     $ra
/* 05AC */ addiu  $sp, $sp, 0x70

# export 2
glabel SwarmBaddie_update
/* 05B0 */ sw     $a0, 0x0($sp)
/* 05B4 */ jr     $ra
/* 05B8 */ nop

# export 3
glabel SwarmBaddie_print
/* 05BC */ sw     $a0, 0x0($sp)
/* 05C0 */ sw     $a1, 0x4($sp)
/* 05C4 */ sw     $a2, 0x8($sp)
/* 05C8 */ sw     $a3, 0xC($sp)
/* 05CC */ jr     $ra
/* 05D0 */ nop

# export 4
glabel SwarmBaddie_free
/* 05D4 */ lui    $gp, 0x0
/* 05D8 */ ori    $gp, $gp, 0x0
/* 05DC */ nop
/* 05E0 */ addiu  $sp, $sp, -0x28
/* 05E4 */ sw     $ra, 0x1C($sp)
/* 05E8 */ sw     $gp, 0x18($sp)
/* 05EC */ sw     $a1, 0x2C($sp)
/* 05F0 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 05F4 */ lw     $v0, 0xB8($a0)
/* 05F8 */ addiu  $a1, $zero, 0x4
/* 05FC */ jalr   $t9
/* 0600 */ sw     $v0, 0x24($sp)
/* 0604 */ lw     $v0, 0x24($sp)
/* 0608 */ lw     $gp, 0x18($sp)
/* 060C */ lw     $a0, 0x0($v0)
/* 0610 */ beql   $a0, $zero, .L638
/* 0614 */ lw     $v1, 0x1C($v0)
/* 0618 */ lw     $t9, GOT_mmFree($gp)
/* 061C */ sw     $v0, 0x24($sp)
/* 0620 */ jalr   $t9
/* 0624 */ nop
/* 0628 */ lw     $v0, 0x24($sp)
/* 062C */ lw     $gp, 0x18($sp)
/* 0630 */ sw     $zero, 0x0($v0)
/* 0634 */ lw     $v1, 0x1C($v0)
.L638:
/* 0638 */ beql   $v1, $zero, .L66C
/* 063C */ lw     $v1, 0x20($v0)
/* 0640 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0644 */ sw     $v0, 0x24($sp)
/* 0648 */ or     $a0, $v1, $zero
/* 064C */ lw     $t6, 0x0($t6)
/* 0650 */ lw     $t7, 0x0($t6)
/* 0654 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 0658 */ jalr   $t9
/* 065C */ nop
/* 0660 */ lw     $gp, 0x18($sp)
/* 0664 */ lw     $v0, 0x24($sp)
/* 0668 */ lw     $v1, 0x20($v0)
.L66C:
/* 066C */ beql   $v1, $zero, .L698
/* 0670 */ lw     $ra, 0x1C($sp)
/* 0674 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0678 */ or     $a0, $v1, $zero
/* 067C */ lw     $t8, 0x0($t8)
/* 0680 */ lw     $t0, 0x0($t8)
/* 0684 */ lw     $t9, 0x1C($t0)  # gDLL_amsfx[6]
/* 0688 */ jalr   $t9
/* 068C */ nop
/* 0690 */ lw     $gp, 0x18($sp)
/* 0694 */ lw     $ra, 0x1C($sp)
.L698:
/* 0698 */ addiu  $sp, $sp, 0x28
/* 069C */ jr     $ra
/* 06A0 */ nop

# export 5
glabel SwarmBaddie_getModelFlags
/* 06A4 */ sw     $a0, 0x0($sp)
/* 06A8 */ addiu  $v0, $zero, 0x9
/* 06AC */ jr     $ra
/* 06B0 */ nop

# export 6
glabel SwarmBaddie_getStateSize
/* 06B4 */ sw     $a0, 0x0($sp)
/* 06B8 */ sw     $a1, 0x4($sp)
/* 06BC */ addiu  $v0, $zero, 0x2C
/* 06C0 */ jr     $ra
/* 06C4 */ nop

# follows its curve or flies to the player (30 above); speed limit 0.8, wobbles
glabel SwarmBaddie_move
/* 06C8 */ lui    $gp, 0x0
/* 06CC */ ori    $gp, $gp, 0x0
/* 06D0 */ nop
/* 06D4 */ addiu  $sp, $sp, -0x30
/* 06D8 */ sw     $s2, 0x24($sp)
/* 06DC */ sw     $s0, 0x1C($sp)
/* 06E0 */ or     $s0, $a0, $zero
/* 06E4 */ or     $s2, $a1, $zero
/* 06E8 */ sw     $ra, 0x2C($sp)
/* 06EC */ sw     $gp, 0x28($sp)
/* 06F0 */ sw     $s1, 0x20($sp)
/* 06F4 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 06F8 */ lw     $s1, 0x0($s2)
/* 06FC */ lw     $a1, 0x8($s2)
/* 0700 */ jalr   $t9
/* 0704 */ or     $a0, $s1, $zero
/* 0708 */ bnez   $v0, .L724
/* 070C */ lw     $gp, 0x28($sp)
/* 0710 */ lw     $t6, GOT_bss($gp)
/* 0714 */ lw     $t7, 0x10($s1)
/* 0718 */ lw     $t6, %lo(bss_0)($t6)
/* 071C */ beql   $t6, $t7, .L794
/* 0720 */ lw     $t5, 0x10($s1)
.L724:
/* 0724 */ lw     $t8, GOT_gDLL_curves($gp)
/* 0728 */ or     $a0, $s1, $zero
/* 072C */ lw     $t8, 0x0($t8)
/* 0730 */ lw     $t9, 0x0($t8)
/* 0734 */ lw     $t9, 0x90($t9)  # gDLL_curves[35]
/* 0738 */ jalr   $t9
/* 073C */ nop
/* 0740 */ beqz   $v0, .L790
/* 0744 */ lw     $gp, 0x28($sp)
/* 0748 */ lw     $t1, GOT_gDLL_curves($gp)
/* 074C */ lw     $a0, 0x0($s2)
/* 0750 */ addiu  $t0, $zero, -0x1
/* 0754 */ lw     $t1, 0x0($t1)
/* 0758 */ sw     $t0, 0x10($sp)
/* 075C */ lw     $a3, GOT_data($gp)
/* 0760 */ lw     $t2, 0x0($t1)
/* 0764 */ or     $a1, $s0, $zero
/* 0768 */ lui    $a2, 0x43C8
/* 076C */ lw     $t9, 0x8C($t2)  # gDLL_curves[34]
/* 0770 */ addiu  $a3, $a3, %lo(data_0)
/* 0774 */ jalr   $t9
/* 0778 */ nop
/* 077C */ beqz   $v0, .L790
/* 0780 */ lw     $gp, 0x28($sp)
/* 0784 */ lbu    $t3, 0x24($s2)
/* 0788 */ andi   $t4, $t3, 0xFFFE
/* 078C */ sb     $t4, 0x24($s2)
.L790:
/* 0790 */ lw     $t5, 0x10($s1)
.L794:
/* 0794 */ lw     $at, GOT_bss($gp)
/* 0798 */ sw     $t5, %lo(bss_0)($at)
/* 079C */ lbu    $t6, 0x24($s2)
/* 07A0 */ andi   $t7, $t6, 0x2
/* 07A4 */ beql   $t7, $zero, .L828
/* 07A8 */ lwc1   $f8, 0x68($s1)
/* 07AC */ lw     $t8, 0x4($s2)
/* 07B0 */ lwc1   $f6, 0xC($s0)
/* 07B4 */ lw     $at, GOT_ro($gp)
/* 07B8 */ lwc1   $f4, 0xC($t8)
/* 07BC */ lwc1   $f16, 0x24($s0)
/* 07C0 */ lwc1   $f0, %lo(ro_8)($at)
/* 07C4 */ sub.s  $f8, $f4, $f6
/* 07C8 */ lui    $at, 0x41F0
/* 07CC */ mtc1   $at, $f6
/* 07D0 */ mul.s  $f10, $f8, $f0
/* 07D4 */ add.s  $f18, $f16, $f10
/* 07D8 */ lwc1   $f16, 0x10($s0)
/* 07DC */ swc1   $f18, 0x24($s0)
/* 07E0 */ lw     $t0, 0x4($s2)
/* 07E4 */ lwc1   $f4, 0x10($t0)
/* 07E8 */ add.s  $f8, $f4, $f6
/* 07EC */ lwc1   $f4, 0x28($s0)
/* 07F0 */ sub.s  $f10, $f8, $f16
/* 07F4 */ lwc1   $f16, 0x14($s0)
/* 07F8 */ mul.s  $f18, $f10, $f0
/* 07FC */ add.s  $f6, $f4, $f18
/* 0800 */ lwc1   $f18, 0x2C($s0)
/* 0804 */ swc1   $f6, 0x28($s0)
/* 0808 */ lw     $t1, 0x4($s2)
/* 080C */ lwc1   $f8, 0x14($t1)
/* 0810 */ sub.s  $f10, $f8, $f16
/* 0814 */ mul.s  $f4, $f10, $f0
/* 0818 */ add.s  $f6, $f18, $f4
/* 081C */ b      .L880
/* 0820 */ swc1   $f6, 0x2C($s0)
/* 0824 */ lwc1   $f8, 0x68($s1)
.L828:
/* 0828 */ lwc1   $f16, 0xC($s0)
/* 082C */ lw     $at, GOT_ro($gp)
/* 0830 */ lwc1   $f4, 0x24($s0)
/* 0834 */ sub.s  $f10, $f8, $f16
/* 0838 */ lwc1   $f0, %lo(ro_C)($at)
/* 083C */ lwc1   $f16, 0x10($s0)
/* 0840 */ mul.s  $f18, $f10, $f0
/* 0844 */ add.s  $f6, $f4, $f18
/* 0848 */ lwc1   $f18, 0x28($s0)
/* 084C */ swc1   $f6, 0x24($s0)
/* 0850 */ lwc1   $f8, 0x6C($s1)
/* 0854 */ sub.s  $f10, $f8, $f16
/* 0858 */ lwc1   $f16, 0x14($s0)
/* 085C */ mul.s  $f4, $f10, $f0
/* 0860 */ add.s  $f6, $f18, $f4
/* 0864 */ lwc1   $f4, 0x2C($s0)
/* 0868 */ swc1   $f6, 0x28($s0)
/* 086C */ lwc1   $f8, 0x70($s1)
/* 0870 */ sub.s  $f10, $f8, $f16
/* 0874 */ mul.s  $f18, $f10, $f0
/* 0878 */ add.s  $f6, $f4, $f18
/* 087C */ swc1   $f6, 0x2C($s0)
.L880:
/* 0880 */ lw     $at, GOT_ro($gp)
/* 0884 */ lwc1   $f8, 0x24($s0)
/* 0888 */ lwc1   $f10, 0x28($s0)
/* 088C */ lwc1   $f0, %lo(ro_10)($at)
/* 0890 */ lw     $at, GOT_ro($gp)
/* 0894 */ lwc1   $f18, 0x2C($s0)
/* 0898 */ mul.s  $f16, $f8, $f0
/* 089C */ lwc1   $f2, %lo(ro_14)($at)
/* 08A0 */ mul.s  $f4, $f10, $f0
/* 08A4 */ nop
/* 08A8 */ mul.s  $f6, $f18, $f0
/* 08AC */ swc1   $f16, 0x24($s0)
/* 08B0 */ lwc1   $f8, 0x24($s0)
/* 08B4 */ swc1   $f4, 0x28($s0)
/* 08B8 */ c.lt.s $f2, $f8
/* 08BC */ swc1   $f6, 0x2C($s0)
/* 08C0 */ bc1f   .L8CC
/* 08C4 */ nop
/* 08C8 */ swc1   $f2, 0x24($s0)
.L8CC:
/* 08CC */ lwc1   $f16, 0x28($s0)
/* 08D0 */ c.lt.s $f2, $f16
/* 08D4 */ nop
/* 08D8 */ bc1fl  .L8E8
/* 08DC */ lwc1   $f10, 0x2C($s0)
/* 08E0 */ swc1   $f2, 0x28($s0)
/* 08E4 */ lwc1   $f10, 0x2C($s0)
.L8E8:
/* 08E8 */ c.lt.s $f2, $f10
/* 08EC */ nop
/* 08F0 */ bc1f   .L8FC
/* 08F4 */ nop
/* 08F8 */ swc1   $f2, 0x2C($s0)
.L8FC:
/* 08FC */ lw     $at, GOT_ro($gp)
/* 0900 */ lwc1   $f4, 0x24($s0)
/* 0904 */ lwc1   $f0, %lo(ro_18)($at)
/* 0908 */ c.lt.s $f4, $f0
/* 090C */ nop
/* 0910 */ bc1fl  .L920
/* 0914 */ lwc1   $f18, 0x28($s0)
/* 0918 */ swc1   $f0, 0x24($s0)
/* 091C */ lwc1   $f18, 0x28($s0)
.L920:
/* 0920 */ c.lt.s $f18, $f0
/* 0924 */ nop
/* 0928 */ bc1fl  .L938
/* 092C */ lwc1   $f2, 0x2C($s0)
/* 0930 */ swc1   $f0, 0x28($s0)
/* 0934 */ lwc1   $f2, 0x2C($s0)
.L938:
/* 0938 */ c.lt.s $f2, $f0
/* 093C */ nop
/* 0940 */ bc1f   .L950
/* 0944 */ nop
/* 0948 */ swc1   $f0, 0x2C($s0)
/* 094C */ lwc1   $f2, 0x2C($s0)
.L950:
/* 0950 */ lw     $s1, GOT_D_8008C958($gp)
/* 0954 */ lwc1   $f6, 0x24($s0)
/* 0958 */ lwc1   $f16, 0x28($s0)
/* 095C */ lwc1   $f0, 0x0($s1)
/* 0960 */ lw     $t9, GOT_objMove($gp)
/* 0964 */ or     $a0, $s0, $zero
/* 0968 */ mul.s  $f8, $f6, $f0
/* 096C */ nop
/* 0970 */ mul.s  $f10, $f16, $f0
/* 0974 */ nop
/* 0978 */ mul.s  $f4, $f2, $f0
/* 097C */ mfc1   $a1, $f8
/* 0980 */ mfc1   $a2, $f10
/* 0984 */ mfc1   $a3, $f4
/* 0988 */ jalr   $t9
/* 098C */ nop
/* 0990 */ lui    $at, 0x4200
/* 0994 */ mtc1   $at, $f18
/* 0998 */ lwc1   $f6, 0x0($s1)
/* 099C */ lh     $t5, 0x26($s2)
/* 09A0 */ lw     $gp, 0x28($sp)
/* 09A4 */ mul.s  $f8, $f18, $f6
/* 09A8 */ lui    $at, 0x41B8
/* 09AC */ mtc1   $at, $f10
/* 09B0 */ lh     $t2, 0x28($s2)
/* 09B4 */ trunc.w.s $f16, $f8
/* 09B8 */ mfc1   $t4, $f16
/* 09BC */ nop
/* 09C0 */ addu   $t6, $t5, $t4
/* 09C4 */ sh     $t6, 0x26($s2)
/* 09C8 */ lwc1   $f4, 0x0($s1)
/* 09CC */ lh     $a0, 0x26($s2)
/* 09D0 */ mul.s  $f18, $f10, $f4
/* 09D4 */ trunc.w.s $f6, $f18
/* 09D8 */ mfc1   $t1, $f6
/* 09DC */ nop
/* 09E0 */ addu   $t9, $t2, $t1
/* 09E4 */ sh     $t9, 0x28($s2)
/* 09E8 */ lw     $t9, GOT_sinCosF_A($gp)
/* 09EC */ jalr   $t9
/* 09F0 */ nop
/* 09F4 */ lui    $at, 0x4336
/* 09F8 */ mtc1   $at, $f8
/* 09FC */ lui    $at, 0x4080
/* 0A00 */ mtc1   $at, $f10
/* 0A04 */ mul.s  $f16, $f0, $f8
/* 0A08 */ lh     $t7, 0x0($s0)
/* 0A0C */ lw     $gp, 0x28($sp)
/* 0A10 */ mul.s  $f4, $f16, $f10
/* 0A14 */ trunc.w.s $f18, $f4
/* 0A18 */ mfc1   $t6, $f18
/* 0A1C */ nop
/* 0A20 */ addu   $t8, $t7, $t6
/* 0A24 */ sh     $t8, 0x0($s0)
/* 0A28 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0A2C */ lh     $a0, 0x28($s2)
/* 0A30 */ jalr   $t9
/* 0A34 */ nop
/* 0A38 */ lui    $at, 0x4336
/* 0A3C */ mtc1   $at, $f6
/* 0A40 */ lui    $at, 0x4080
/* 0A44 */ mtc1   $at, $f16
/* 0A48 */ mul.s  $f8, $f0, $f6
/* 0A4C */ lh     $t3, 0x4($s0)
/* 0A50 */ lw     $gp, 0x28($sp)
/* 0A54 */ mul.s  $f10, $f8, $f16
/* 0A58 */ trunc.w.s $f4, $f10
/* 0A5C */ mfc1   $t2, $f4
/* 0A60 */ nop
/* 0A64 */ sll    $t1, $t2, 16
/* 0A68 */ sra    $t9, $t1, 16
/* 0A6C */ addu   $t5, $t3, $t9
/* 0A70 */ sh     $t5, 0x4($s0)
/* 0A74 */ lw     $ra, 0x2C($sp)
/* 0A78 */ lw     $s0, 0x1C($sp)
/* 0A7C */ lw     $s1, 0x20($sp)
/* 0A80 */ lw     $s2, 0x24($sp)
/* 0A84 */ jr     $ra
/* 0A88 */ addiu  $sp, $sp, 0x30
/* 0A8C */ nop

dll_rodata
ro_0:
    .word 0x3BA3D70A  # 0.005f
ro_4:
    .word 0x3D4CCCCD  # 0.05f
ro_8:
    .word 0x3B449BA6  # 0.003f
ro_C:
    .word 0x3B449BA6  # 0.003f
ro_10:
    .word 0x3F666666  # 0.9f
ro_14:
    .word 0x3F4CCCCD  # 0.8f
ro_18:
    .word 0xBF4CCCCD  # -0.8f
    .word 0x00000000

dll_data
data_0:
    .word 0x00000002
    .word 0x00000003
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x10
