# DLL 248 (id 0x8027): PirahnaBaddie (objects: PirahnaBaddie)
# text 0x1130, rodata 0x20, data 0x10, bss 0x10
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   PirahnaBaddie_ctor
dll_dtor   PirahnaBaddie_dtor
dll_export PirahnaBaddie_setup  # 0
dll_export PirahnaBaddie_control  # 1
dll_export PirahnaBaddie_update  # 2
dll_export PirahnaBaddie_print  # 3
dll_export PirahnaBaddie_free  # 4
dll_export PirahnaBaddie_getModelFlags  # 5
dll_export PirahnaBaddie_getStateSize  # 6
dll_header_end

dll_got
got_import mmAlloc, 0x10
got_import bzero, 0x14
got_import gDLL_curves, 0x18
got_import gDLL_amsfx, 0x1C
got_import gDLL_gameplay, 0x20
got_import D_8008C958, 0x24
got_import objHitsOff, 0x28
got_import objGetHitAt, 0x2C
got_import gDLL_partfx, 0x30
got_import gDLL_baddiecontrol, 0x34
got_import objSetAttack, 0x38
got_import objHitsOn, 0x3C
got_import mathRnd, 0x40
got_import objGetPlayer, 0x44
got_import sqrtf, 0x48
got_import objDrawModel, 0x4C
got_import gDLL_partpoints, 0x50
got_import objRemoveFromGroup, 0x54
got_import mmFree, 0x58
got_import curveMoveAdvance, 0x5C
got_import sinCosF_A, 0x60
got_import objMove, 0x64
got_import objAdvanceAnim, 0x68
got_import arctan2f, 0x6C
dll_gp_relocs
    .word PirahnaBaddie_setup
    .word PirahnaBaddie_control
    .word PirahnaBaddie_print
    .word PirahnaBaddie_free
    .word PirahnaBaddie_move
dll_data_relocs
dll_got_end

dll_text

glabel PirahnaBaddie_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel PirahnaBaddie_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel PirahnaBaddie_setup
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
/* 0040 */ lui    $at, 0x42C8
/* 0044 */ mtc1   $at, $f8
/* 0048 */ mtc1   $t6, $f4
/* 004C */ lw     $s0, 0xB8($s1)
/* 0050 */ lw     $at, GOT_ro($gp)
/* 0054 */ cvt.s.w $f6, $f4
/* 0058 */ div.s  $f10, $f6, $f8
/* 005C */ swc1   $f10, 0x8($s0)
/* 0060 */ lwc1   $f16, %lo(ro_0)($at)
/* 0064 */ lui    $at, 0x4080
/* 0068 */ mtc1   $at, $f6
/* 006C */ swc1   $f16, 0xC($s0)
/* 0070 */ lb     $t7, 0x19($a1)
/* 0074 */ addiu  $at, $zero, -0x9
/* 0078 */ mtc1   $t7, $f18
/* 007C */ nop
/* 0080 */ cvt.s.w $f4, $f18
/* 0084 */ mul.s  $f8, $f4, $f6
/* 0088 */ swc1   $f8, 0x20($s0)
/* 008C */ lbu    $t8, 0xAF($s1)
/* 0090 */ and    $t9, $t8, $at
/* 0094 */ bnez   $a2, .L158
/* 0098 */ sb     $t9, 0xAF($s1)
/* 009C */ lw     $t9, GOT_mmAlloc($gp)
/* 00A0 */ addiu  $a0, $zero, 0x108
/* 00A4 */ addiu  $a1, $zero, 0x1A
/* 00A8 */ jalr   $t9
/* 00AC */ or     $a2, $zero, $zero
/* 00B0 */ lw     $gp, 0x30($sp)
/* 00B4 */ beqz   $v0, .LD4
/* 00B8 */ sw     $v0, 0x0($s0)
/* 00BC */ lw     $t9, GOT_bzero($gp)
/* 00C0 */ or     $a0, $v0, $zero
/* 00C4 */ addiu  $a1, $zero, 0x108
/* 00C8 */ jalr   $t9
/* 00CC */ nop
/* 00D0 */ lw     $gp, 0x30($sp)
.LD4:
/* 00D4 */ lw     $t1, GOT_gDLL_curves($gp)
/* 00D8 */ lw     $a0, 0x0($s0)
/* 00DC */ lw     $a2, 0x20($s0)
/* 00E0 */ lw     $t1, 0x0($t1)
/* 00E4 */ addiu  $t0, $zero, -0x1
/* 00E8 */ sw     $t0, 0x10($sp)
/* 00EC */ lw     $t2, 0x0($t1)
/* 00F0 */ lw     $a3, GOT_data($gp)
/* 00F4 */ or     $a1, $s1, $zero
/* 00F8 */ lw     $t9, 0x8C($t2)  # gDLL_curves[34]
/* 00FC */ addiu  $a3, $a3, %lo(data_0)
/* 0100 */ jalr   $t9
/* 0104 */ nop
/* 0108 */ bnez   $v0, .L11C
/* 010C */ lw     $gp, 0x30($sp)
/* 0110 */ lbu    $t3, 0x2E($s0)
/* 0114 */ ori    $t4, $t3, 0x1
/* 0118 */ sb     $t4, 0x2E($s0)
.L11C:
/* 011C */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 0120 */ sw     $zero, 0x10($sp)
/* 0124 */ sw     $zero, 0x14($sp)
/* 0128 */ lw     $t5, 0x0($t5)
/* 012C */ sw     $zero, 0x18($sp)
/* 0130 */ or     $a0, $s1, $zero
/* 0134 */ lw     $t6, 0x0($t5)
/* 0138 */ addiu  $a1, $zero, 0xB74
/* 013C */ addiu  $a2, $zero, 0x7F
/* 0140 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 0144 */ or     $a3, $zero, $zero
/* 0148 */ jalr   $t9
/* 014C */ nop
/* 0150 */ lw     $gp, 0x30($sp)
/* 0154 */ sw     $v0, 0x24($s0)
.L158:
/* 0158 */ lhu    $t7, 0xB0($s1)
/* 015C */ ori    $t8, $t7, 0x2000
/* 0160 */ sh     $t8, 0xB0($s1)
/* 0164 */ lw     $ra, 0x34($sp)
/* 0168 */ lw     $s0, 0x28($sp)
/* 016C */ lw     $s1, 0x2C($sp)
/* 0170 */ jr     $ra
/* 0174 */ addiu  $sp, $sp, 0x38

# export 1
glabel PirahnaBaddie_control
/* 0178 */ lui    $gp, 0x0
/* 017C */ ori    $gp, $gp, 0x0
/* 0180 */ nop
/* 0184 */ addiu  $sp, $sp, -0x70
/* 0188 */ sw     $s1, 0x2C($sp)
/* 018C */ or     $s1, $a0, $zero
/* 0190 */ sw     $ra, 0x34($sp)
/* 0194 */ sw     $gp, 0x30($sp)
/* 0198 */ sw     $s0, 0x28($sp)
/* 019C */ lw     $s0, 0xB8($s1)
/* 01A0 */ lw     $t6, 0x0($s0)
/* 01A4 */ sw     $t6, 0x68($sp)
/* 01A8 */ lw     $t7, 0xDC($s1)
/* 01AC */ lw     $v0, 0x4C($s1)
/* 01B0 */ beql   $t7, $zero, .L27C
/* 01B4 */ mtc1   $zero, $f2
/* 01B8 */ lw     $t8, GOT_gDLL_gameplay($gp)
/* 01BC */ lw     $a0, 0x14($v0)
/* 01C0 */ lw     $t8, 0x0($t8)
/* 01C4 */ lw     $t9, 0x0($t8)
/* 01C8 */ lw     $t9, 0x68($t9)  # gDLL_gameplay[25]
/* 01CC */ jalr   $t9
/* 01D0 */ nop
/* 01D4 */ beqz   $v0, .L7F4
/* 01D8 */ lw     $gp, 0x30($sp)
/* 01DC */ lbu    $t1, 0xAF($s1)
/* 01E0 */ addiu  $t0, $zero, 0xFF
/* 01E4 */ sw     $zero, 0xDC($s1)
/* 01E8 */ andi   $t2, $t1, 0xFFF7
/* 01EC */ sb     $t0, 0x36($s1)
/* 01F0 */ sb     $t2, 0xAF($s1)
/* 01F4 */ lbu    $t3, 0x2E($s0)
/* 01F8 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 01FC */ or     $a0, $s1, $zero
/* 0200 */ ori    $t4, $t3, 0x8
/* 0204 */ sb     $t4, 0x2E($s0)
/* 0208 */ lw     $t5, 0x0($t5)
/* 020C */ sw     $zero, 0x18($sp)
/* 0210 */ sw     $zero, 0x14($sp)
/* 0214 */ sw     $zero, 0x10($sp)
/* 0218 */ lw     $t6, 0x0($t5)
/* 021C */ addiu  $a1, $zero, 0xB20
/* 0220 */ addiu  $a2, $zero, 0x7F
/* 0224 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 0228 */ or     $a3, $zero, $zero
/* 022C */ jalr   $t9
/* 0230 */ nop
/* 0234 */ lw     $gp, 0x30($sp)
/* 0238 */ sw     $zero, 0x10($sp)
/* 023C */ sw     $zero, 0x14($sp)
/* 0240 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0244 */ sw     $zero, 0x18($sp)
/* 0248 */ or     $a0, $s1, $zero
/* 024C */ lw     $t7, 0x0($t7)
/* 0250 */ addiu  $a1, $zero, 0xB74
/* 0254 */ addiu  $a2, $zero, 0x7F
/* 0258 */ lw     $t8, 0x0($t7)
/* 025C */ or     $a3, $zero, $zero
/* 0260 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0264 */ jalr   $t9
/* 0268 */ nop
/* 026C */ lw     $gp, 0x30($sp)
/* 0270 */ b      .L7F4
/* 0274 */ sw     $v0, 0x24($s0)
/* 0278 */ mtc1   $zero, $f2
.L27C:
/* 027C */ lwc1   $f0, 0x18($s0)
/* 0280 */ or     $a0, $s1, $zero
/* 0284 */ addiu  $a1, $sp, 0x60
/* 0288 */ c.lt.s $f2, $f0
/* 028C */ addiu  $a2, $sp, 0x40
/* 0290 */ addiu  $a3, $sp, 0x3C
/* 0294 */ addiu  $t5, $sp, 0x50
/* 0298 */ bc1f   .L3C4
/* 029C */ addiu  $t6, $sp, 0x4C
/* 02A0 */ lw     $at, GOT_D_8008C958($gp)
/* 02A4 */ addiu  $t0, $zero, 0x1
/* 02A8 */ lwc1   $f4, 0x0($at)
/* 02AC */ lw     $at, GOT_ro($gp)
/* 02B0 */ lwc1   $f6, %lo(ro_4)($at)
/* 02B4 */ lui    $at, 0x4040
/* 02B8 */ mtc1   $at, $f16
/* 02BC */ mul.s  $f8, $f4, $f6
/* 02C0 */ lui    $at, 0x4000
/* 02C4 */ add.s  $f10, $f0, $f8
/* 02C8 */ swc1   $f10, 0x18($s0)
/* 02CC */ lwc1   $f0, 0x18($s0)
/* 02D0 */ c.lt.s $f16, $f0
/* 02D4 */ nop
/* 02D8 */ bc1fl  .L2F0
/* 02DC */ mtc1   $at, $f2
/* 02E0 */ sw     $t0, 0xDC($s1)
/* 02E4 */ b      .L3AC
/* 02E8 */ swc1   $f2, 0x18($s0)
/* 02EC */ mtc1   $at, $f2
.L2F0:
/* 02F0 */ lui    $at, 0x437F
/* 02F4 */ c.lt.s $f2, $f0
/* 02F8 */ nop
/* 02FC */ bc1fl  .L318
/* 0300 */ sub.s  $f18, $f2, $f0
/* 0304 */ lbu    $t1, 0x2E($s0)
/* 0308 */ andi   $t2, $t1, 0xFFCF
/* 030C */ b      .L3AC
/* 0310 */ sb     $t2, 0x2E($s0)
/* 0314 */ sub.s  $f18, $f2, $f0
.L318:
/* 0318 */ mtc1   $at, $f4
/* 031C */ addiu  $t4, $zero, 0x1
/* 0320 */ lui    $at, 0x4F00
/* 0324 */ mul.s  $f6, $f18, $f4
/* 0328 */ cfc1   $t3, $31
/* 032C */ ctc1   $t4, $31
/* 0330 */ nop
/* 0334 */ cvt.w.s $f8, $f6
/* 0338 */ cfc1   $t4, $31
/* 033C */ nop
/* 0340 */ andi   $t4, $t4, 0x78
/* 0344 */ beql   $t4, $zero, .L394
/* 0348 */ mfc1   $t4, $f8
/* 034C */ mtc1   $at, $f8
/* 0350 */ addiu  $t4, $zero, 0x1
/* 0354 */ sub.s  $f8, $f6, $f8
/* 0358 */ ctc1   $t4, $31
/* 035C */ nop
/* 0360 */ cvt.w.s $f8, $f8
/* 0364 */ cfc1   $t4, $31
/* 0368 */ nop
/* 036C */ andi   $t4, $t4, 0x78
/* 0370 */ bnez   $t4, .L388
/* 0374 */ nop
/* 0378 */ mfc1   $t4, $f8
/* 037C */ lui    $at, 0x8000
/* 0380 */ b      .L3A0
/* 0384 */ or     $t4, $t4, $at
.L388:
/* 0388 */ b      .L3A0
/* 038C */ addiu  $t4, $zero, -0x1
/* 0390 */ mfc1   $t4, $f8
.L394:
/* 0394 */ nop
/* 0398 */ bltz   $t4, .L388
/* 039C */ nop
.L3A0:
/* 03A0 */ ctc1   $t3, $31
/* 03A4 */ sb     $t4, 0x36($s1)
/* 03A8 */ nop
.L3AC:
/* 03AC */ lw     $t9, GOT_objHitsOff($gp)
/* 03B0 */ or     $a0, $s1, $zero
/* 03B4 */ jalr   $t9
/* 03B8 */ nop
/* 03BC */ b      .L644
/* 03C0 */ lw     $gp, 0x30($sp)
.L3C4:
/* 03C4 */ lw     $t9, GOT_objGetHitAt($gp)
/* 03C8 */ addiu  $t7, $sp, 0x48
/* 03CC */ sw     $t7, 0x18($sp)
/* 03D0 */ sw     $t5, 0x10($sp)
/* 03D4 */ sw     $t6, 0x14($sp)
/* 03D8 */ jalr   $t9
/* 03DC */ sw     $v0, 0x64($sp)
/* 03E0 */ beqz   $v0, .L58C
/* 03E4 */ lw     $gp, 0x30($sp)
/* 03E8 */ lw     $v0, 0x24($s0)
/* 03EC */ beql   $v0, $zero, .L41C
/* 03F0 */ lbu    $t0, 0x2E($s0)
/* 03F4 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 03F8 */ or     $a0, $v0, $zero
/* 03FC */ lw     $t8, 0x0($t8)
/* 0400 */ lw     $t9, 0x0($t8)
/* 0404 */ lw     $t9, 0x1C($t9)  # gDLL_amsfx[6]
/* 0408 */ jalr   $t9
/* 040C */ nop
/* 0410 */ lw     $gp, 0x30($sp)
/* 0414 */ sw     $zero, 0x24($s0)
/* 0418 */ lbu    $t0, 0x2E($s0)
.L41C:
/* 041C */ lui    $at, 0x3F80
/* 0420 */ mtc1   $at, $f10
/* 0424 */ ori    $t1, $t0, 0x30
/* 0428 */ sb     $t1, 0x2E($s0)
/* 042C */ swc1   $f10, 0x18($s0)
/* 0430 */ lbu    $t2, 0xAF($s1)
/* 0434 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0438 */ or     $a0, $s1, $zero
/* 043C */ ori    $t3, $t2, 0x8
/* 0440 */ sb     $t3, 0xAF($s1)
/* 0444 */ lw     $t4, 0x0($t4)
/* 0448 */ sw     $zero, 0x18($sp)
/* 044C */ sw     $zero, 0x14($sp)
/* 0450 */ sw     $zero, 0x10($sp)
/* 0454 */ lw     $t5, 0x0($t4)
/* 0458 */ addiu  $a1, $zero, 0xB21
/* 045C */ addiu  $a2, $zero, 0x7F
/* 0460 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 0464 */ or     $a3, $zero, $zero
/* 0468 */ jalr   $t9
/* 046C */ nop
/* 0470 */ lw     $gp, 0x30($sp)
/* 0474 */ sw     $zero, 0x10($sp)
/* 0478 */ sw     $zero, 0x14($sp)
/* 047C */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0480 */ sw     $zero, 0x18($sp)
/* 0484 */ or     $a0, $s1, $zero
/* 0488 */ lw     $t6, 0x0($t6)
/* 048C */ addiu  $a1, $zero, 0xB1F
/* 0490 */ addiu  $a2, $zero, 0x7F
/* 0494 */ lw     $t7, 0x0($t6)
/* 0498 */ or     $a3, $zero, $zero
/* 049C */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 04A0 */ jalr   $t9
/* 04A4 */ nop
/* 04A8 */ lw     $gp, 0x30($sp)
/* 04AC */ sw     $zero, 0x10($sp)
/* 04B0 */ sw     $zero, 0x14($sp)
/* 04B4 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 04B8 */ sw     $zero, 0x18($sp)
/* 04BC */ or     $a0, $s1, $zero
/* 04C0 */ lw     $t8, 0x0($t8)
/* 04C4 */ addiu  $a1, $zero, 0xB75
/* 04C8 */ addiu  $a2, $zero, 0x7F
/* 04CC */ lw     $t0, 0x0($t8)
/* 04D0 */ or     $a3, $zero, $zero
/* 04D4 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 04D8 */ jalr   $t9
/* 04DC */ nop
/* 04E0 */ lw     $gp, 0x30($sp)
/* 04E4 */ addiu  $t1, $zero, -0x1
/* 04E8 */ sw     $t1, 0x10($sp)
/* 04EC */ lw     $t2, GOT_gDLL_partfx($gp)
/* 04F0 */ sw     $zero, 0x14($sp)
/* 04F4 */ or     $a0, $s1, $zero
/* 04F8 */ lw     $t2, 0x0($t2)
/* 04FC */ addiu  $a1, $zero, 0x331
/* 0500 */ or     $a2, $zero, $zero
/* 0504 */ lw     $t3, 0x0($t2)
/* 0508 */ addiu  $a3, $zero, 0x2
/* 050C */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 0510 */ jalr   $t9
/* 0514 */ nop
/* 0518 */ lw     $gp, 0x30($sp)
/* 051C */ lw     $t4, 0x64($sp)
/* 0520 */ or     $a0, $s1, $zero
/* 0524 */ lw     $t5, GOT_gDLL_baddiecontrol($gp)
/* 0528 */ addiu  $a2, $zero, -0x1
/* 052C */ or     $a3, $zero, $zero
/* 0530 */ lw     $t5, 0x0($t5)
/* 0534 */ lb     $a1, 0x18($t4)
/* 0538 */ lw     $t6, 0x0($t5)
/* 053C */ lw     $t9, 0x4C($t6)  # gDLL_baddiecontrol[18]
/* 0540 */ jalr   $t9
/* 0544 */ nop
/* 0548 */ lw     $t7, 0x64($sp)
/* 054C */ lw     $gp, 0x30($sp)
/* 0550 */ lh     $t8, 0x1C($t7)
/* 0554 */ lw     $t1, GOT_gDLL_gameplay($gp)
/* 0558 */ lw     $a0, 0x14($t7)
/* 055C */ sll    $t0, $t8, 4
/* 0560 */ subu   $t0, $t0, $t8
/* 0564 */ sll    $t0, $t0, 2
/* 0568 */ mtc1   $t0, $f16
/* 056C */ lw     $t1, 0x0($t1)
/* 0570 */ cvt.s.w $f16, $f16
/* 0574 */ lw     $t2, 0x0($t1)
/* 0578 */ lw     $t9, 0x64($t2)  # gDLL_gameplay[24]
/* 057C */ mfc1   $a1, $f16
/* 0580 */ jalr   $t9
/* 0584 */ nop
/* 0588 */ lw     $gp, 0x30($sp)
.L58C:
/* 058C */ lw     $t9, GOT_objSetAttack($gp)
/* 0590 */ or     $a0, $s1, $zero
/* 0594 */ addiu  $a1, $zero, 0xA
/* 0598 */ addiu  $a2, $zero, 0x1
/* 059C */ jalr   $t9
/* 05A0 */ or     $a3, $zero, $zero
/* 05A4 */ lw     $gp, 0x30($sp)
/* 05A8 */ or     $a0, $s1, $zero
/* 05AC */ lw     $t9, GOT_objHitsOn($gp)
/* 05B0 */ jalr   $t9
/* 05B4 */ nop
/* 05B8 */ lw     $gp, 0x30($sp)
/* 05BC */ lwc1   $f18, 0x1C($s0)
/* 05C0 */ mtc1   $zero, $f10
/* 05C4 */ lw     $at, GOT_D_8008C958($gp)
/* 05C8 */ lwc1   $f4, 0x0($at)
/* 05CC */ sub.s  $f6, $f18, $f4
/* 05D0 */ swc1   $f6, 0x1C($s0)
/* 05D4 */ lwc1   $f8, 0x1C($s0)
/* 05D8 */ c.lt.s $f8, $f10
/* 05DC */ nop
/* 05E0 */ bc1f   .L644
/* 05E4 */ nop
/* 05E8 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 05EC */ addiu  $t3, $zero, -0x1
/* 05F0 */ sw     $t3, 0x10($sp)
/* 05F4 */ lw     $t4, 0x0($t4)
/* 05F8 */ sw     $zero, 0x14($sp)
/* 05FC */ or     $a0, $s1, $zero
/* 0600 */ lw     $t5, 0x0($t4)
/* 0604 */ addiu  $a1, $zero, 0x335
/* 0608 */ or     $a2, $zero, $zero
/* 060C */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 0610 */ addiu  $a3, $zero, 0x2
/* 0614 */ jalr   $t9
/* 0618 */ nop
/* 061C */ lw     $gp, 0x30($sp)
/* 0620 */ addiu  $a0, $zero, 0x1E
/* 0624 */ addiu  $a1, $zero, 0x78
/* 0628 */ lw     $t9, GOT_mathRnd($gp)
/* 062C */ jalr   $t9
/* 0630 */ nop
/* 0634 */ mtc1   $v0, $f16
/* 0638 */ lw     $gp, 0x30($sp)
/* 063C */ cvt.s.w $f18, $f16
/* 0640 */ swc1   $f18, 0x1C($s0)
.L644:
/* 0644 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0648 */ jalr   $t9
/* 064C */ nop
/* 0650 */ lw     $gp, 0x30($sp)
/* 0654 */ beqz   $v0, .L6C4
/* 0658 */ sw     $v0, 0x4($s0)
/* 065C */ lwc1   $f4, 0x18($v0)
/* 0660 */ lwc1   $f6, 0x18($s1)
/* 0664 */ lw     $t9, GOT_sqrtf($gp)
/* 0668 */ sub.s  $f8, $f4, $f6
/* 066C */ swc1   $f8, 0x54($sp)
/* 0670 */ lw     $t7, 0x4($s0)
/* 0674 */ lwc1   $f16, 0x1C($s1)
/* 0678 */ lwc1   $f10, 0x1C($t7)
/* 067C */ sub.s  $f18, $f10, $f16
/* 0680 */ lwc1   $f10, 0x54($sp)
/* 0684 */ swc1   $f18, 0x58($sp)
/* 0688 */ lw     $t8, 0x4($s0)
/* 068C */ lwc1   $f6, 0x20($s1)
/* 0690 */ mul.s  $f16, $f10, $f10
/* 0694 */ lwc1   $f4, 0x20($t8)
/* 0698 */ lwc1   $f18, 0x58($sp)
/* 069C */ sub.s  $f8, $f4, $f6
/* 06A0 */ mul.s  $f4, $f18, $f18
/* 06A4 */ swc1   $f8, 0x5C($sp)
/* 06A8 */ lwc1   $f8, 0x5C($sp)
/* 06AC */ mul.s  $f10, $f8, $f8
/* 06B0 */ add.s  $f6, $f16, $f4
/* 06B4 */ jalr   $t9
/* 06B8 */ add.s  $f12, $f10, $f6
/* 06BC */ lw     $gp, 0x30($sp)
/* 06C0 */ swc1   $f0, 0x10($s0)
.L6C4:
/* 06C4 */ lw     $v0, 0x68($sp)
/* 06C8 */ beql   $v0, $zero, .L734
/* 06CC */ lbu    $v0, 0x2E($s0)
/* 06D0 */ lwc1   $f18, 0x68($v0)
/* 06D4 */ lwc1   $f16, 0x18($s1)
/* 06D8 */ lw     $t9, GOT_sqrtf($gp)
/* 06DC */ sub.s  $f4, $f18, $f16
/* 06E0 */ swc1   $f4, 0x54($sp)
/* 06E4 */ lwc1   $f10, 0x1C($s1)
/* 06E8 */ lwc1   $f8, 0x6C($v0)
/* 06EC */ sub.s  $f6, $f8, $f10
/* 06F0 */ lwc1   $f8, 0x54($sp)
/* 06F4 */ swc1   $f6, 0x58($sp)
/* 06F8 */ lwc1   $f16, 0x20($s1)
/* 06FC */ lwc1   $f18, 0x70($v0)
/* 0700 */ mul.s  $f10, $f8, $f8
/* 0704 */ lwc1   $f6, 0x58($sp)
/* 0708 */ sub.s  $f4, $f18, $f16
/* 070C */ mul.s  $f18, $f6, $f6
/* 0710 */ swc1   $f4, 0x5C($sp)
/* 0714 */ lwc1   $f4, 0x5C($sp)
/* 0718 */ mul.s  $f8, $f4, $f4
/* 071C */ add.s  $f16, $f10, $f18
/* 0720 */ jalr   $t9
/* 0724 */ add.s  $f12, $f8, $f16
/* 0728 */ lw     $gp, 0x30($sp)
/* 072C */ swc1   $f0, 0x14($s0)
/* 0730 */ lbu    $v0, 0x2E($s0)
.L734:
/* 0734 */ lui    $at, 0x437A
/* 0738 */ andi   $t0, $v0, 0x2
/* 073C */ beql   $t0, $zero, .L774
/* 0740 */ andi   $t4, $v0, 0x4
/* 0744 */ mtc1   $at, $f6
/* 0748 */ lwc1   $f10, 0x14($s0)
/* 074C */ andi   $t2, $v0, 0xFFFD
/* 0750 */ ori    $t3, $t2, 0x4
/* 0754 */ c.lt.s $f6, $f10
/* 0758 */ nop
/* 075C */ bc1fl  .L774
/* 0760 */ andi   $t4, $v0, 0x4
/* 0764 */ sb     $t2, 0x2E($s0)
/* 0768 */ sb     $t3, 0x2E($s0)
/* 076C */ andi   $v0, $t3, 0xFF
/* 0770 */ andi   $t4, $v0, 0x4
.L774:
/* 0774 */ beqz   $t4, .L7A0
/* 0778 */ lui    $at, 0x41F0
/* 077C */ lwc1   $f18, 0x14($s0)
/* 0780 */ mtc1   $at, $f4
/* 0784 */ andi   $t5, $v0, 0xFFFB
/* 0788 */ c.lt.s $f18, $f4
/* 078C */ nop
/* 0790 */ bc1fl  .L7A4
/* 0794 */ andi   $t9, $v0, 0x6
/* 0798 */ sb     $t5, 0x2E($s0)
/* 079C */ andi   $v0, $t5, 0xFF
.L7A0:
/* 07A0 */ andi   $t9, $v0, 0x6
.L7A4:
/* 07A4 */ bnez   $t9, .L7D8
/* 07A8 */ nop
/* 07AC */ lw     $t6, 0x4($s0)
/* 07B0 */ beqz   $t6, .L7D8
/* 07B4 */ nop
/* 07B8 */ lwc1   $f8, 0x10($s0)
/* 07BC */ lwc1   $f16, 0x20($s0)
/* 07C0 */ ori    $t7, $v0, 0x2
/* 07C4 */ c.lt.s $f8, $f16
/* 07C8 */ nop
/* 07CC */ bc1f   .L7D8
/* 07D0 */ nop
/* 07D4 */ sb     $t7, 0x2E($s0)
.L7D8:
/* 07D8 */ lw     $t9, GOT_text($gp)
/* 07DC */ or     $a0, $s1, $zero
/* 07E0 */ or     $a1, $s0, $zero
/* 07E4 */ addiu  $t9, $t9, %lo(PirahnaBaddie_move)
/* 07E8 */ jalr   $t9
/* 07EC */ nop
/* 07F0 */ lw     $gp, 0x30($sp)
.L7F4:
/* 07F4 */ lw     $ra, 0x34($sp)
/* 07F8 */ lw     $s0, 0x28($sp)
/* 07FC */ lw     $s1, 0x2C($sp)
/* 0800 */ jr     $ra
/* 0804 */ addiu  $sp, $sp, 0x70

# export 2
glabel PirahnaBaddie_update
/* 0808 */ sw     $a0, 0x0($sp)
/* 080C */ jr     $ra
/* 0810 */ nop

# export 3
glabel PirahnaBaddie_print
/* 0814 */ lui    $gp, 0x0
/* 0818 */ ori    $gp, $gp, 0x0
/* 081C */ nop
/* 0820 */ addiu  $sp, $sp, -0x38
/* 0824 */ sw     $s1, 0x24($sp)
/* 0828 */ or     $s1, $a0, $zero
/* 082C */ sw     $ra, 0x2C($sp)
/* 0830 */ sw     $gp, 0x28($sp)
/* 0834 */ sw     $s0, 0x20($sp)
/* 0838 */ lb     $t6, 0x4F($sp)
/* 083C */ lw     $s0, 0xB8($s1)
/* 0840 */ beql   $t6, $zero, .L98C
/* 0844 */ lw     $ra, 0x2C($sp)
/* 0848 */ lw     $t7, 0xDC($s1)
/* 084C */ lw     $t8, 0x48($sp)
/* 0850 */ lui    $at, 0x3F80
/* 0854 */ bnel   $t7, $zero, .L98C
/* 0858 */ lw     $ra, 0x2C($sp)
/* 085C */ lw     $t9, GOT_objDrawModel($gp)
/* 0860 */ mtc1   $at, $f4
/* 0864 */ or     $a0, $s1, $zero
/* 0868 */ sw     $t8, 0x10($sp)
/* 086C */ jalr   $t9
/* 0870 */ swc1   $f4, 0x14($sp)
/* 0874 */ lbu    $v0, 0x2E($s0)
/* 0878 */ lw     $gp, 0x28($sp)
/* 087C */ andi   $t9, $v0, 0x30
/* 0880 */ beqz   $t9, .L91C
/* 0884 */ andi   $t0, $v0, 0x10
/* 0888 */ beqz   $t0, .L8F0
/* 088C */ nop
/* 0890 */ lw     $t1, GOT_gDLL_partpoints($gp)
/* 0894 */ addiu  $a2, $s0, 0x18
/* 0898 */ sw     $a2, 0x30($sp)
/* 089C */ lw     $t1, 0x0($t1)
/* 08A0 */ or     $a0, $s1, $zero
/* 08A4 */ addiu  $a1, $zero, 0x330
/* 08A8 */ lw     $t2, 0x0($t1)
/* 08AC */ lw     $t9, 0xC($t2)  # gDLL_partpoints[2]
/* 08B0 */ jalr   $t9
/* 08B4 */ nop
/* 08B8 */ lw     $gp, 0x28($sp)
/* 08BC */ lw     $a2, 0x30($sp)
/* 08C0 */ or     $a0, $s1, $zero
/* 08C4 */ lw     $t3, GOT_gDLL_partpoints($gp)
/* 08C8 */ addiu  $a1, $zero, 0x330
/* 08CC */ lw     $t3, 0x0($t3)
/* 08D0 */ lw     $t4, 0x0($t3)
/* 08D4 */ lw     $t9, 0xC($t4)  # gDLL_partpoints[2]
/* 08D8 */ jalr   $t9
/* 08DC */ nop
/* 08E0 */ lbu    $t5, 0x2E($s0)
/* 08E4 */ lw     $gp, 0x28($sp)
/* 08E8 */ andi   $t6, $t5, 0xFFEF
/* 08EC */ sb     $t6, 0x2E($s0)
.L8F0:
/* 08F0 */ lw     $t7, GOT_gDLL_partpoints($gp)
/* 08F4 */ or     $a0, $s1, $zero
/* 08F8 */ addiu  $a1, $zero, 0x32F
/* 08FC */ lw     $t7, 0x0($t7)
/* 0900 */ addiu  $a2, $s0, 0x18
/* 0904 */ lw     $t8, 0x0($t7)
/* 0908 */ lw     $t9, 0xC($t8)  # gDLL_partpoints[2]
/* 090C */ jalr   $t9
/* 0910 */ nop
/* 0914 */ lw     $gp, 0x28($sp)
/* 0918 */ lbu    $v0, 0x2E($s0)
.L91C:
/* 091C */ andi   $t0, $v0, 0x8
/* 0920 */ beql   $t0, $zero, .L98C
/* 0924 */ lw     $ra, 0x2C($sp)
/* 0928 */ lw     $t1, GOT_gDLL_partpoints($gp)
/* 092C */ addiu  $a2, $s0, 0x18
/* 0930 */ sw     $a2, 0x30($sp)
/* 0934 */ lw     $t1, 0x0($t1)
/* 0938 */ or     $a0, $s1, $zero
/* 093C */ addiu  $a1, $zero, 0x333
/* 0940 */ lw     $t2, 0x0($t1)
/* 0944 */ lw     $t9, 0xC($t2)  # gDLL_partpoints[2]
/* 0948 */ jalr   $t9
/* 094C */ nop
/* 0950 */ lw     $gp, 0x28($sp)
/* 0954 */ lw     $a2, 0x30($sp)
/* 0958 */ or     $a0, $s1, $zero
/* 095C */ lw     $t3, GOT_gDLL_partpoints($gp)
/* 0960 */ addiu  $a1, $zero, 0x334
/* 0964 */ lw     $t3, 0x0($t3)
/* 0968 */ lw     $t4, 0x0($t3)
/* 096C */ lw     $t9, 0xC($t4)  # gDLL_partpoints[2]
/* 0970 */ jalr   $t9
/* 0974 */ nop
/* 0978 */ lbu    $t5, 0x2E($s0)
/* 097C */ lw     $gp, 0x28($sp)
/* 0980 */ andi   $t6, $t5, 0xFFF7
/* 0984 */ sb     $t6, 0x2E($s0)
/* 0988 */ lw     $ra, 0x2C($sp)
.L98C:
/* 098C */ lw     $s0, 0x20($sp)
/* 0990 */ lw     $s1, 0x24($sp)
/* 0994 */ jr     $ra
/* 0998 */ addiu  $sp, $sp, 0x38

# export 4
glabel PirahnaBaddie_free
/* 099C */ lui    $gp, 0x0
/* 09A0 */ ori    $gp, $gp, 0x0
/* 09A4 */ nop
/* 09A8 */ addiu  $sp, $sp, -0x28
/* 09AC */ sw     $ra, 0x1C($sp)
/* 09B0 */ sw     $gp, 0x18($sp)
/* 09B4 */ sw     $a1, 0x2C($sp)
/* 09B8 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 09BC */ lw     $v0, 0xB8($a0)
/* 09C0 */ addiu  $a1, $zero, 0x4
/* 09C4 */ jalr   $t9
/* 09C8 */ sw     $v0, 0x24($sp)
/* 09CC */ lw     $v0, 0x24($sp)
/* 09D0 */ lw     $gp, 0x18($sp)
/* 09D4 */ lw     $a0, 0x0($v0)
/* 09D8 */ beql   $a0, $zero, .LA00
/* 09DC */ lw     $v1, 0x24($v0)
/* 09E0 */ lw     $t9, GOT_mmFree($gp)
/* 09E4 */ sw     $v0, 0x24($sp)
/* 09E8 */ jalr   $t9
/* 09EC */ nop
/* 09F0 */ lw     $v0, 0x24($sp)
/* 09F4 */ lw     $gp, 0x18($sp)
/* 09F8 */ sw     $zero, 0x0($v0)
/* 09FC */ lw     $v1, 0x24($v0)
.LA00:
/* 0A00 */ beql   $v1, $zero, .LA2C
/* 0A04 */ lw     $ra, 0x1C($sp)
/* 0A08 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0A0C */ or     $a0, $v1, $zero
/* 0A10 */ lw     $t6, 0x0($t6)
/* 0A14 */ lw     $t7, 0x0($t6)
/* 0A18 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 0A1C */ jalr   $t9
/* 0A20 */ nop
/* 0A24 */ lw     $gp, 0x18($sp)
/* 0A28 */ lw     $ra, 0x1C($sp)
.LA2C:
/* 0A2C */ addiu  $sp, $sp, 0x28
/* 0A30 */ jr     $ra
/* 0A34 */ nop

# export 5
glabel PirahnaBaddie_getModelFlags
/* 0A38 */ sw     $a0, 0x0($sp)
/* 0A3C */ addiu  $v0, $zero, 0x9
/* 0A40 */ jr     $ra
/* 0A44 */ nop

# export 6
glabel PirahnaBaddie_getStateSize
/* 0A48 */ sw     $a0, 0x0($sp)
/* 0A4C */ sw     $a1, 0x4($sp)
/* 0A50 */ addiu  $v0, $zero, 0x30
/* 0A54 */ jr     $ra
/* 0A58 */ nop

# same code as PinPonBaddie_move: follows its curve, or flies to the player (60 above) or back; bobs, speed limit 0.5, faces the player
glabel PirahnaBaddie_move
/* 0A5C */ lui    $gp, 0x0
/* 0A60 */ ori    $gp, $gp, 0x0
/* 0A64 */ nop
/* 0A68 */ addiu  $sp, $sp, -0x70
/* 0A6C */ sw     $s1, 0x20($sp)
/* 0A70 */ sw     $s0, 0x1C($sp)
/* 0A74 */ or     $s0, $a0, $zero
/* 0A78 */ or     $s1, $a1, $zero
/* 0A7C */ sw     $ra, 0x2C($sp)
/* 0A80 */ sw     $gp, 0x28($sp)
/* 0A84 */ sw     $s2, 0x24($sp)
/* 0A88 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 0A8C */ lw     $s2, 0x0($s1)
/* 0A90 */ lw     $a1, 0x8($s1)
/* 0A94 */ jalr   $t9
/* 0A98 */ or     $a0, $s2, $zero
/* 0A9C */ bnez   $v0, .LAB8
/* 0AA0 */ lw     $gp, 0x28($sp)
/* 0AA4 */ lw     $t6, GOT_bss($gp)
/* 0AA8 */ lw     $t7, 0x10($s2)
/* 0AAC */ lw     $t6, %lo(bss_0)($t6)
/* 0AB0 */ beql   $t6, $t7, .LB28
/* 0AB4 */ lw     $t5, 0x10($s2)
.LAB8:
/* 0AB8 */ lw     $t8, GOT_gDLL_curves($gp)
/* 0ABC */ or     $a0, $s2, $zero
/* 0AC0 */ lw     $t8, 0x0($t8)
/* 0AC4 */ lw     $t9, 0x0($t8)
/* 0AC8 */ lw     $t9, 0x90($t9)  # gDLL_curves[35]
/* 0ACC */ jalr   $t9
/* 0AD0 */ nop
/* 0AD4 */ beqz   $v0, .LB24
/* 0AD8 */ lw     $gp, 0x28($sp)
/* 0ADC */ lw     $t1, GOT_gDLL_curves($gp)
/* 0AE0 */ lw     $a0, 0x0($s1)
/* 0AE4 */ addiu  $t0, $zero, -0x1
/* 0AE8 */ lw     $t1, 0x0($t1)
/* 0AEC */ sw     $t0, 0x10($sp)
/* 0AF0 */ lw     $a3, GOT_data($gp)
/* 0AF4 */ lw     $t2, 0x0($t1)
/* 0AF8 */ or     $a1, $s0, $zero
/* 0AFC */ lui    $a2, 0x43C8
/* 0B00 */ lw     $t9, 0x8C($t2)  # gDLL_curves[34]
/* 0B04 */ addiu  $a3, $a3, %lo(data_0)
/* 0B08 */ jalr   $t9
/* 0B0C */ nop
/* 0B10 */ beqz   $v0, .LB24
/* 0B14 */ lw     $gp, 0x28($sp)
/* 0B18 */ lbu    $t3, 0x2E($s1)
/* 0B1C */ andi   $t4, $t3, 0xFFF7
/* 0B20 */ sb     $t4, 0x2E($s1)
.LB24:
/* 0B24 */ lw     $t5, 0x10($s2)
.LB28:
/* 0B28 */ lw     $at, GOT_bss($gp)
/* 0B2C */ lw     $v0, GOT_D_8008C958($gp)
/* 0B30 */ addiu  $t7, $zero, 0x1
/* 0B34 */ sw     $t5, %lo(bss_0)($at)
/* 0B38 */ lui    $at, 0x4300
/* 0B3C */ mtc1   $at, $f4
/* 0B40 */ lwc1   $f6, 0x0($v0)
/* 0B44 */ mul.s  $f8, $f4, $f6
/* 0B48 */ cfc1   $t6, $31
/* 0B4C */ ctc1   $t7, $31
/* 0B50 */ nop
/* 0B54 */ cvt.w.s $f10, $f8
/* 0B58 */ cfc1   $t7, $31
/* 0B5C */ nop
/* 0B60 */ andi   $t7, $t7, 0x78
/* 0B64 */ beqz   $t7, .LBB0
/* 0B68 */ lui    $at, 0x4F00
/* 0B6C */ mtc1   $at, $f10
/* 0B70 */ addiu  $t7, $zero, 0x1
/* 0B74 */ sub.s  $f10, $f8, $f10
/* 0B78 */ ctc1   $t7, $31
/* 0B7C */ nop
/* 0B80 */ cvt.w.s $f10, $f10
/* 0B84 */ cfc1   $t7, $31
/* 0B88 */ nop
/* 0B8C */ andi   $t7, $t7, 0x78
/* 0B90 */ bnez   $t7, .LBA8
/* 0B94 */ nop
/* 0B98 */ mfc1   $t7, $f10
/* 0B9C */ lui    $at, 0x8000
/* 0BA0 */ b      .LBC0
/* 0BA4 */ or     $t7, $t7, $at
.LBA8:
/* 0BA8 */ b      .LBC0
/* 0BAC */ addiu  $t7, $zero, -0x1
.LBB0:
/* 0BB0 */ mfc1   $t7, $f10
/* 0BB4 */ nop
/* 0BB8 */ bltz   $t7, .LBA8
/* 0BBC */ nop
.LBC0:
/* 0BC0 */ lhu    $t0, 0x28($s1)
/* 0BC4 */ lui    $at, 0x4380
/* 0BC8 */ ctc1   $t6, $31
/* 0BCC */ addu   $t1, $t0, $t7
/* 0BD0 */ sh     $t1, 0x28($s1)
/* 0BD4 */ lwc1   $f18, 0x0($v0)
/* 0BD8 */ mtc1   $at, $f16
/* 0BDC */ addiu  $t9, $zero, 0x1
/* 0BE0 */ mul.s  $f4, $f16, $f18
/* 0BE4 */ cfc1   $t2, $31
/* 0BE8 */ ctc1   $t9, $31
/* 0BEC */ nop
/* 0BF0 */ cvt.w.s $f6, $f4
/* 0BF4 */ cfc1   $t9, $31
/* 0BF8 */ nop
/* 0BFC */ andi   $t9, $t9, 0x78
/* 0C00 */ beqz   $t9, .LC4C
/* 0C04 */ lui    $at, 0x4F00
/* 0C08 */ mtc1   $at, $f6
/* 0C0C */ addiu  $t9, $zero, 0x1
/* 0C10 */ sub.s  $f6, $f4, $f6
/* 0C14 */ ctc1   $t9, $31
/* 0C18 */ nop
/* 0C1C */ cvt.w.s $f6, $f6
/* 0C20 */ cfc1   $t9, $31
/* 0C24 */ nop
/* 0C28 */ andi   $t9, $t9, 0x78
/* 0C2C */ bnez   $t9, .LC44
/* 0C30 */ nop
/* 0C34 */ mfc1   $t9, $f6
/* 0C38 */ lui    $at, 0x8000
/* 0C3C */ b      .LC5C
/* 0C40 */ or     $t9, $t9, $at
.LC44:
/* 0C44 */ b      .LC5C
/* 0C48 */ addiu  $t9, $zero, -0x1
.LC4C:
/* 0C4C */ mfc1   $t9, $f6
/* 0C50 */ nop
/* 0C54 */ bltz   $t9, .LC44
/* 0C58 */ nop
.LC5C:
/* 0C5C */ lhu    $t4, 0x2A($s1)
/* 0C60 */ lui    $at, 0x4400
/* 0C64 */ ctc1   $t2, $31
/* 0C68 */ addu   $t5, $t4, $t9
/* 0C6C */ sh     $t5, 0x2A($s1)
/* 0C70 */ lwc1   $f10, 0x0($v0)
/* 0C74 */ mtc1   $at, $f8
/* 0C78 */ addiu  $t7, $zero, 0x1
/* 0C7C */ mul.s  $f16, $f8, $f10
/* 0C80 */ cfc1   $t6, $31
/* 0C84 */ ctc1   $t7, $31
/* 0C88 */ nop
/* 0C8C */ cvt.w.s $f18, $f16
/* 0C90 */ cfc1   $t7, $31
/* 0C94 */ nop
/* 0C98 */ andi   $t7, $t7, 0x78
/* 0C9C */ beqz   $t7, .LCE8
/* 0CA0 */ lui    $at, 0x4F00
/* 0CA4 */ mtc1   $at, $f18
/* 0CA8 */ addiu  $t7, $zero, 0x1
/* 0CAC */ sub.s  $f18, $f16, $f18
/* 0CB0 */ ctc1   $t7, $31
/* 0CB4 */ nop
/* 0CB8 */ cvt.w.s $f18, $f18
/* 0CBC */ cfc1   $t7, $31
/* 0CC0 */ nop
/* 0CC4 */ andi   $t7, $t7, 0x78
/* 0CC8 */ bnez   $t7, .LCE0
/* 0CCC */ nop
/* 0CD0 */ mfc1   $t7, $f18
/* 0CD4 */ lui    $at, 0x8000
/* 0CD8 */ b      .LCF8
/* 0CDC */ or     $t7, $t7, $at
.LCE0:
/* 0CE0 */ b      .LCF8
/* 0CE4 */ addiu  $t7, $zero, -0x1
.LCE8:
/* 0CE8 */ mfc1   $t7, $f18
/* 0CEC */ nop
/* 0CF0 */ bltz   $t7, .LCE0
/* 0CF4 */ nop
.LCF8:
/* 0CF8 */ lhu    $t8, 0x2C($s1)
/* 0CFC */ ctc1   $t6, $31
/* 0D00 */ lh     $a0, 0x28($s1)
/* 0D04 */ addu   $t1, $t8, $t7
/* 0D08 */ sh     $t1, 0x2C($s1)
/* 0D0C */ lw     $t9, GOT_sinCosF_A($gp)
/* 0D10 */ jalr   $t9
/* 0D14 */ nop
/* 0D18 */ lw     $gp, 0x28($sp)
/* 0D1C */ swc1   $f0, 0x3C($sp)
/* 0D20 */ lh     $a0, 0x2A($s1)
/* 0D24 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0D28 */ jalr   $t9
/* 0D2C */ nop
/* 0D30 */ lwc1   $f4, 0x3C($sp)
/* 0D34 */ lui    $at, 0x447A
/* 0D38 */ mtc1   $at, $f8
/* 0D3C */ add.s  $f6, $f0, $f4
/* 0D40 */ lw     $gp, 0x28($sp)
/* 0D44 */ mul.s  $f10, $f6, $f8
/* 0D48 */ trunc.w.s $f16, $f10
/* 0D4C */ mfc1   $t9, $f16
/* 0D50 */ nop
/* 0D54 */ sh     $t9, 0x4($s0)
/* 0D58 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0D5C */ lh     $a0, 0x28($s1)
/* 0D60 */ jalr   $t9
/* 0D64 */ nop
/* 0D68 */ lw     $gp, 0x28($sp)
/* 0D6C */ swc1   $f0, 0x3C($sp)
/* 0D70 */ lh     $a0, 0x2C($s1)
/* 0D74 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0D78 */ jalr   $t9
/* 0D7C */ nop
/* 0D80 */ lwc1   $f18, 0x3C($sp)
/* 0D84 */ lui    $at, 0x447A
/* 0D88 */ mtc1   $at, $f6
/* 0D8C */ add.s  $f4, $f0, $f18
/* 0D90 */ lw     $gp, 0x28($sp)
/* 0D94 */ mul.s  $f8, $f4, $f6
/* 0D98 */ trunc.w.s $f10, $f8
/* 0D9C */ mfc1   $t3, $f10
/* 0DA0 */ nop
/* 0DA4 */ sh     $t3, 0x2($s0)
/* 0DA8 */ lbu    $v0, 0x2E($s1)
/* 0DAC */ andi   $t5, $v0, 0x2
/* 0DB0 */ beql   $t5, $zero, .LE34
/* 0DB4 */ andi   $t0, $v0, 0x4
/* 0DB8 */ lw     $t6, 0x4($s1)
/* 0DBC */ lwc1   $f18, 0xC($s0)
/* 0DC0 */ lw     $at, GOT_ro($gp)
/* 0DC4 */ lwc1   $f16, 0xC($t6)
/* 0DC8 */ lwc1   $f8, 0x24($s0)
/* 0DCC */ lwc1   $f2, %lo(ro_8)($at)
/* 0DD0 */ sub.s  $f4, $f16, $f18
/* 0DD4 */ lui    $at, 0x4270
/* 0DD8 */ mtc1   $at, $f18
/* 0DDC */ mul.s  $f6, $f4, $f2
/* 0DE0 */ add.s  $f10, $f8, $f6
/* 0DE4 */ lwc1   $f8, 0x10($s0)
/* 0DE8 */ swc1   $f10, 0x24($s0)
/* 0DEC */ lw     $t7, 0x4($s1)
/* 0DF0 */ lwc1   $f16, 0x10($t7)
/* 0DF4 */ add.s  $f4, $f16, $f18
/* 0DF8 */ lwc1   $f16, 0x28($s0)
/* 0DFC */ sub.s  $f6, $f4, $f8
/* 0E00 */ lwc1   $f8, 0x14($s0)
/* 0E04 */ mul.s  $f10, $f6, $f2
/* 0E08 */ add.s  $f18, $f16, $f10
/* 0E0C */ lwc1   $f10, 0x2C($s0)
/* 0E10 */ swc1   $f18, 0x28($s0)
/* 0E14 */ lw     $t8, 0x4($s1)
/* 0E18 */ lwc1   $f4, 0x14($t8)
/* 0E1C */ sub.s  $f6, $f4, $f8
/* 0E20 */ mul.s  $f16, $f6, $f2
/* 0E24 */ add.s  $f18, $f10, $f16
/* 0E28 */ b      .LF48
/* 0E2C */ swc1   $f18, 0x2C($s0)
/* 0E30 */ andi   $t0, $v0, 0x4
.LE34:
/* 0E34 */ beql   $t0, $zero, .LEA0
/* 0E38 */ lwc1   $f4, 0x68($s2)
/* 0E3C */ lwc1   $f4, 0x68($s2)
/* 0E40 */ lwc1   $f8, 0xC($s0)
/* 0E44 */ lw     $at, GOT_ro($gp)
/* 0E48 */ lwc1   $f16, 0x24($s0)
/* 0E4C */ sub.s  $f6, $f4, $f8
/* 0E50 */ lwc1   $f2, %lo(ro_C)($at)
/* 0E54 */ lwc1   $f8, 0x10($s0)
/* 0E58 */ mul.s  $f10, $f6, $f2
/* 0E5C */ add.s  $f18, $f16, $f10
/* 0E60 */ lwc1   $f10, 0x28($s0)
/* 0E64 */ swc1   $f18, 0x24($s0)
/* 0E68 */ lwc1   $f4, 0x6C($s2)
/* 0E6C */ sub.s  $f6, $f4, $f8
/* 0E70 */ lwc1   $f8, 0x14($s0)
/* 0E74 */ mul.s  $f16, $f6, $f2
/* 0E78 */ add.s  $f18, $f10, $f16
/* 0E7C */ lwc1   $f16, 0x2C($s0)
/* 0E80 */ swc1   $f18, 0x28($s0)
/* 0E84 */ lwc1   $f4, 0x70($s2)
/* 0E88 */ sub.s  $f6, $f4, $f8
/* 0E8C */ mul.s  $f10, $f6, $f2
/* 0E90 */ add.s  $f18, $f16, $f10
/* 0E94 */ b      .LF48
/* 0E98 */ swc1   $f18, 0x2C($s0)
/* 0E9C */ lwc1   $f4, 0x68($s2)
.LEA0:
/* 0EA0 */ lwc1   $f8, 0xC($s0)
/* 0EA4 */ lw     $at, GOT_ro($gp)
/* 0EA8 */ lwc1   $f10, 0x24($s0)
/* 0EAC */ sub.s  $f6, $f4, $f8
/* 0EB0 */ lwc1   $f2, %lo(ro_10)($at)
/* 0EB4 */ mul.s  $f16, $f6, $f2
/* 0EB8 */ add.s  $f18, $f10, $f16
/* 0EBC */ swc1   $f18, 0x24($s0)
/* 0EC0 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0EC4 */ lh     $a0, 0x2A($s1)
/* 0EC8 */ jalr   $t9
/* 0ECC */ nop
/* 0ED0 */ lw     $gp, 0x28($sp)
/* 0ED4 */ swc1   $f0, 0x38($sp)
/* 0ED8 */ lh     $a0, 0x28($s1)
/* 0EDC */ lw     $t9, GOT_sinCosF_A($gp)
/* 0EE0 */ jalr   $t9
/* 0EE4 */ nop
/* 0EE8 */ lw     $gp, 0x28($sp)
/* 0EEC */ lwc1   $f4, 0x38($sp)
/* 0EF0 */ lwc1   $f16, 0x6C($s2)
/* 0EF4 */ lw     $at, GOT_ro($gp)
/* 0EF8 */ add.s  $f8, $f0, $f4
/* 0EFC */ lwc1   $f4, 0x10($s0)
/* 0F00 */ lwc1   $f2, %lo(ro_18)($at)
/* 0F04 */ lui    $at, 0x4120
/* 0F08 */ mtc1   $at, $f6
/* 0F0C */ nop
/* 0F10 */ mul.s  $f10, $f8, $f6
/* 0F14 */ add.s  $f18, $f16, $f10
/* 0F18 */ lwc1   $f16, 0x28($s0)
/* 0F1C */ sub.s  $f8, $f18, $f4
/* 0F20 */ lwc1   $f4, 0x14($s0)
/* 0F24 */ mul.s  $f6, $f8, $f2
/* 0F28 */ add.s  $f10, $f16, $f6
/* 0F2C */ lwc1   $f6, 0x2C($s0)
/* 0F30 */ swc1   $f10, 0x28($s0)
/* 0F34 */ lwc1   $f18, 0x70($s2)
/* 0F38 */ sub.s  $f8, $f18, $f4
/* 0F3C */ mul.s  $f16, $f8, $f2
/* 0F40 */ add.s  $f10, $f6, $f16
/* 0F44 */ swc1   $f10, 0x2C($s0)
.LF48:
/* 0F48 */ lw     $at, GOT_ro($gp)
/* 0F4C */ lwc1   $f18, 0x24($s0)
/* 0F50 */ lwc1   $f8, 0x28($s0)
/* 0F54 */ lwc1   $f0, %lo(ro_1C)($at)
/* 0F58 */ lwc1   $f16, 0x2C($s0)
/* 0F5C */ lui    $at, 0x3F00
/* 0F60 */ mul.s  $f4, $f18, $f0
/* 0F64 */ mtc1   $at, $f2
/* 0F68 */ lui    $at, 0xBF00
/* 0F6C */ mul.s  $f6, $f8, $f0
/* 0F70 */ nop
/* 0F74 */ mul.s  $f10, $f16, $f0
/* 0F78 */ swc1   $f4, 0x24($s0)
/* 0F7C */ lwc1   $f18, 0x24($s0)
/* 0F80 */ mtc1   $at, $f0
/* 0F84 */ swc1   $f6, 0x28($s0)
/* 0F88 */ c.lt.s $f2, $f18
/* 0F8C */ swc1   $f10, 0x2C($s0)
/* 0F90 */ bc1f   .LF9C
/* 0F94 */ nop
/* 0F98 */ swc1   $f2, 0x24($s0)
.LF9C:
/* 0F9C */ lwc1   $f4, 0x28($s0)
/* 0FA0 */ c.lt.s $f2, $f4
/* 0FA4 */ nop
/* 0FA8 */ bc1fl  .LFB8
/* 0FAC */ lwc1   $f8, 0x2C($s0)
/* 0FB0 */ swc1   $f2, 0x28($s0)
/* 0FB4 */ lwc1   $f8, 0x2C($s0)
.LFB8:
/* 0FB8 */ c.lt.s $f2, $f8
/* 0FBC */ nop
/* 0FC0 */ bc1fl  .LFD0
/* 0FC4 */ lwc1   $f6, 0x24($s0)
/* 0FC8 */ swc1   $f2, 0x2C($s0)
/* 0FCC */ lwc1   $f6, 0x24($s0)
.LFD0:
/* 0FD0 */ c.lt.s $f6, $f0
/* 0FD4 */ nop
/* 0FD8 */ bc1fl  .LFE8
/* 0FDC */ lwc1   $f16, 0x28($s0)
/* 0FE0 */ swc1   $f0, 0x24($s0)
/* 0FE4 */ lwc1   $f16, 0x28($s0)
.LFE8:
/* 0FE8 */ c.lt.s $f16, $f0
/* 0FEC */ nop
/* 0FF0 */ bc1fl  .L1000
/* 0FF4 */ lwc1   $f2, 0x2C($s0)
/* 0FF8 */ swc1   $f0, 0x28($s0)
/* 0FFC */ lwc1   $f2, 0x2C($s0)
.L1000:
/* 1000 */ c.lt.s $f2, $f0
/* 1004 */ nop
/* 1008 */ bc1f   .L1018
/* 100C */ nop
/* 1010 */ swc1   $f0, 0x2C($s0)
/* 1014 */ lwc1   $f2, 0x2C($s0)
.L1018:
/* 1018 */ lw     $at, GOT_D_8008C958($gp)
/* 101C */ lwc1   $f10, 0x24($s0)
/* 1020 */ lwc1   $f4, 0x28($s0)
/* 1024 */ lwc1   $f0, 0x0($at)
/* 1028 */ lw     $t9, GOT_objMove($gp)
/* 102C */ or     $a0, $s0, $zero
/* 1030 */ mul.s  $f18, $f10, $f0
/* 1034 */ nop
/* 1038 */ mul.s  $f8, $f4, $f0
/* 103C */ nop
/* 1040 */ mul.s  $f6, $f2, $f0
/* 1044 */ mfc1   $a1, $f18
/* 1048 */ mfc1   $a2, $f8
/* 104C */ mfc1   $a3, $f6
/* 1050 */ jalr   $t9
/* 1054 */ nop
/* 1058 */ lw     $gp, 0x28($sp)
/* 105C */ or     $a0, $s0, $zero
/* 1060 */ lw     $a1, 0xC($s1)
/* 1064 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 1068 */ lw     $a2, GOT_D_8008C958($gp)
/* 106C */ addiu  $a3, $sp, 0x50
/* 1070 */ jalr   $t9
/* 1074 */ lw     $a2, 0x0($a2)
/* 1078 */ lw     $gp, 0x28($sp)
/* 107C */ lw     $v1, 0x4($s1)
/* 1080 */ lwc1   $f16, 0x18($s0)
/* 1084 */ lw     $t9, GOT_arctan2f($gp)
/* 1088 */ lwc1   $f18, 0x20($s0)
/* 108C */ lwc1   $f10, 0x18($v1)
/* 1090 */ lwc1   $f4, 0x20($v1)
/* 1094 */ sub.s  $f12, $f16, $f10
/* 1098 */ jalr   $t9
/* 109C */ sub.s  $f14, $f18, $f4
/* 10A0 */ lh     $a0, 0x0($s0)
/* 10A4 */ ori    $at, $zero, 0x8001
/* 10A8 */ lw     $gp, 0x28($sp)
/* 10AC */ andi   $t1, $a0, 0xFFFF
/* 10B0 */ subu   $v1, $v0, $t1
/* 10B4 */ slt    $at, $v1, $at
/* 10B8 */ bnez   $at, .L10C8
/* 10BC */ lui    $at, 0xFFFF
/* 10C0 */ ori    $at, $at, 0x1
/* 10C4 */ addu   $v1, $v1, $at
.L10C8:
/* 10C8 */ slti   $at, $v1, -0x8000
/* 10CC */ beqz   $at, .L10D8
/* 10D0 */ ori    $at, $zero, 0xFFFF
/* 10D4 */ addu   $v1, $v1, $at
.L10D8:
/* 10D8 */ mtc1   $v1, $f8
/* 10DC */ lw     $at, GOT_D_8008C958($gp)
/* 10E0 */ cvt.s.w $f6, $f8
/* 10E4 */ lwc1   $f16, 0x0($at)
/* 10E8 */ lui    $at, 0x4140
/* 10EC */ mtc1   $at, $f18
/* 10F0 */ mul.s  $f10, $f6, $f16
/* 10F4 */ div.s  $f4, $f10, $f18
/* 10F8 */ trunc.w.s $f8, $f4
/* 10FC */ mfc1   $t9, $f8
/* 1100 */ nop
/* 1104 */ addu   $t4, $a0, $t9
/* 1108 */ sh     $t4, 0x0($s0)
/* 110C */ lw     $ra, 0x2C($sp)
/* 1110 */ lw     $s0, 0x1C($sp)
/* 1114 */ lw     $s1, 0x20($sp)
/* 1118 */ lw     $s2, 0x24($sp)
/* 111C */ jr     $ra
/* 1120 */ addiu  $sp, $sp, 0x70
/* 1124 */ nop
/* 1128 */ nop
/* 112C */ nop

dll_rodata
ro_0:
    .word 0x3BA3D70A  # 0.005f
ro_4:
    .word 0x3C23D70A  # 0.01f
ro_8:
    .word 0x3A83126F  # 0.001f
ro_C:
    .word 0x3A83126F  # 0.001f
ro_10:
    .word 0x3A83126F  # 0.001f
    .word 0x3A83126F  # 0.001f
ro_18:
    .word 0x3A83126F  # 0.001f
ro_1C:
    .word 0x3F666666  # 0.9f

dll_data
data_0:
    .word 0x00000002
    .word 0x00000003
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x10
