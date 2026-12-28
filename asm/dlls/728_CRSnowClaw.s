# DLL 728 (id 0x8207): CRSnowClaw (objects: CRSnowClaw, CRSnowClaw2, CRSnowClaw3)
# text 0xF10, rodata 0xA0, data 0x20, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   CRSnowClaw_ctor
dll_dtor   CRSnowClaw_dtor
dll_export CRSnowClaw_setup  # 0
dll_export CRSnowClaw_control  # 1
dll_export CRSnowClaw_update  # 2
dll_export CRSnowClaw_print  # 3
dll_export CRSnowClaw_free  # 4
dll_export CRSnowClaw_getModelFlags  # 5
dll_export CRSnowClaw_getStateSize  # 6
dll_header_end

dll_got
got_import objListRemove, 0x10
got_import objGetGroup, 0x14
got_import bitTableGet, 0x18
got_import objGetPlayer, 0x1C
got_import vec3fDistance, 0x20
got_import objGetHit, 0x24
got_import gDLL_amsfx, 0x28
got_import objHitsOff, 0x2C
got_import objFindNearestInGroup, 0x30
got_import gDLL_animseq, 0x34
got_import sinCosF_A, 0x38
got_import mathRnd, 0x3C
got_import sinCosF_B, 0x40
got_import D_8008C950, 0x44
got_import objCalcOpacity, 0x48
got_import objDrawModel, 0x4C
got_import objGetAttachPoint, 0x50
got_import objSetAnim, 0x54
got_import objSetBlendAnim, 0x58
got_import objAdvanceAnim, 0x5C
dll_gp_relocs
    .word CRSnowClaw_setup
    .word CRSnowClaw_control
    .word CRSnowClaw_update
    .word CRSnowClaw_print
    .word CRSnowClaw_seqCallback
    .word CRSnowClaw_sitOnBike
    .word CRSnowClaw_animateRide
    .word CRSnowClaw_emptyStub
dll_data_relocs
dll_got_end

dll_text

glabel CRSnowClaw_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CRSnowClaw_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CRSnowClaw_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lw     $t6, GOT_text($gp)
/* 002C */ lw     $v0, 0x64($a0)
/* 0030 */ addiu  $t4, $zero, 0x4
/* 0034 */ addiu  $t6, $t6, %lo(CRSnowClaw_seqCallback)
/* 0038 */ beqz   $v0, .L64
/* 003C */ sw     $t6, 0xBC($a0)
/* 0040 */ lw     $t7, 0x30($v0)
/* 0044 */ addiu  $t9, $zero, 0x64
/* 0048 */ addiu  $t1, $zero, 0x96
/* 004C */ ori    $t8, $t7, 0x4000
/* 0050 */ sw     $t8, 0x30($v0)
/* 0054 */ lw     $t0, 0x64($a0)
/* 0058 */ sb     $t9, 0x3A($t0)
/* 005C */ lw     $t2, 0x64($a0)
/* 0060 */ sb     $t1, 0x3B($t2)
.L64:
/* 0064 */ lw     $v0, 0xB8($a0)
/* 0068 */ addiu  $t5, $zero, -0x1
/* 006C */ lw     $t8, GOT_data($gp)
/* 0070 */ sw     $zero, 0x0($v0)
/* 0074 */ lb     $t3, 0x27($a1)
/* 0078 */ sb     $t4, 0x34($v0)
/* 007C */ sb     $t5, 0x35($v0)
/* 0080 */ sb     $t3, 0x32($v0)
/* 0084 */ lb     $t6, 0x26($a1)
/* 0088 */ addiu  $t8, $t8, %lo(data_0)
/* 008C */ sll    $t7, $t6, 2
/* 0090 */ addu   $t9, $t7, $t8
/* 0094 */ sw     $t9, 0x4($v0)
/* 0098 */ jr     $ra
/* 009C */ nop

# export 1
glabel CRSnowClaw_control
/* 00A0 */ lui    $gp, 0x0
/* 00A4 */ ori    $gp, $gp, 0x0
/* 00A8 */ nop
/* 00AC */ addiu  $sp, $sp, -0x48
/* 00B0 */ sw     $ra, 0x1C($sp)
/* 00B4 */ sw     $gp, 0x18($sp)
/* 00B8 */ sw     $s0, 0x14($sp)
/* 00BC */ lw     $s0, 0xB8($a0)
/* 00C0 */ addiu  $t6, $zero, 0xFF
/* 00C4 */ lb     $v0, 0x34($s0)
/* 00C8 */ sb     $zero, 0x31($s0)
/* 00CC */ sb     $t6, 0x30($s0)
/* 00D0 */ bgez   $v0, .L140
/* 00D4 */ addiu  $t7, $v0, -0x1
/* 00D8 */ sb     $t7, 0x34($s0)
/* 00DC */ lb     $v0, 0x34($s0)
/* 00E0 */ slti   $at, $v0, -0x2
/* 00E4 */ beqz   $at, .L138
/* 00E8 */ addiu  $t2, $v0, -0x1
/* 00EC */ lw     $t9, GOT_objListRemove($gp)
/* 00F0 */ sw     $a0, 0x48($sp)
/* 00F4 */ jalr   $t9
/* 00F8 */ nop
/* 00FC */ lw     $v0, 0x48($sp)
/* 0100 */ lw     $gp, 0x18($sp)
/* 0104 */ lh     $t8, 0x6($v0)
/* 0108 */ ori    $t9, $t8, 0x4000
/* 010C */ sh     $t9, 0x6($v0)
/* 0110 */ lw     $t9, GOT_objListRemove($gp)
/* 0114 */ lw     $a0, 0x0($s0)
/* 0118 */ jalr   $t9
/* 011C */ nop
/* 0120 */ lw     $a1, 0x0($s0)
/* 0124 */ lw     $gp, 0x18($sp)
/* 0128 */ lh     $t0, 0x6($a1)
/* 012C */ ori    $t1, $t0, 0x4000
/* 0130 */ b      .L3B8
/* 0134 */ sh     $t1, 0x6($a1)
.L138:
/* 0138 */ b      .L3B8
/* 013C */ sb     $t2, 0x34($s0)
.L140:
/* 0140 */ lw     $t9, GOT_text($gp)
/* 0144 */ or     $a1, $s0, $zero
/* 0148 */ sw     $a0, 0x48($sp)
/* 014C */ addiu  $t9, $t9, %lo(CRSnowClaw_emptyStub)
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lw     $t3, 0x0($s0)
/* 015C */ lw     $gp, 0x18($sp)
/* 0160 */ bnez   $t3, .L1FC
/* 0164 */ nop
/* 0168 */ lw     $t9, GOT_objGetGroup($gp)
/* 016C */ addiu  $a0, $zero, 0xB
/* 0170 */ addiu  $a1, $sp, 0x38
/* 0174 */ jalr   $t9
/* 0178 */ nop
/* 017C */ lw     $t4, 0x48($sp)
/* 0180 */ addiu  $at, $zero, 0x389
/* 0184 */ lw     $gp, 0x18($sp)
/* 0188 */ lh     $v1, 0x46($t4)
/* 018C */ lw     $t5, 0x38($sp)
/* 0190 */ beq    $v1, $at, .L1B0
/* 0194 */ addiu  $at, $zero, 0x38A
/* 0198 */ beq    $v1, $at, .L1B8
/* 019C */ addiu  $at, $zero, 0x4D3
/* 01A0 */ beq    $v1, $at, .L1C0
/* 01A4 */ addiu  $a1, $zero, 0x4D4
/* 01A8 */ b      .L1C0
/* 01AC */ lw     $a1, 0x30($sp)
.L1B0:
/* 01B0 */ b      .L1C0
/* 01B4 */ addiu  $a1, $zero, 0x38D
.L1B8:
/* 01B8 */ b      .L1C0
/* 01BC */ addiu  $a1, $zero, 0x38E
.L1C0:
/* 01C0 */ blez   $t5, .L1FC
/* 01C4 */ or     $v1, $zero, $zero
/* 01C8 */ sll    $t6, $v1, 2
.L1CC:
/* 01CC */ addu   $t7, $v0, $t6
/* 01D0 */ lw     $a0, 0x0($t7)
/* 01D4 */ lh     $t8, 0x46($a0)
/* 01D8 */ bnel   $a1, $t8, .L1EC
/* 01DC */ lw     $t9, 0x38($sp)
/* 01E0 */ sw     $a0, 0x0($s0)
/* 01E4 */ lw     $v1, 0x38($sp)
/* 01E8 */ lw     $t9, 0x38($sp)
.L1EC:
/* 01EC */ addiu  $v1, $v1, 0x1
/* 01F0 */ slt    $at, $v1, $t9
/* 01F4 */ bnel   $at, $zero, .L1CC
/* 01F8 */ sll    $t6, $v1, 2
.L1FC:
/* 01FC */ lw     $t9, GOT_bitTableGet($gp)
/* 0200 */ lw     $t0, 0x4($s0)
/* 0204 */ jalr   $t9
/* 0208 */ lh     $a0, 0x0($t0)
/* 020C */ beqz   $v0, .L3B8
/* 0210 */ lw     $gp, 0x18($sp)
/* 0214 */ lw     $a1, 0x0($s0)
/* 0218 */ beqz   $a1, .L23C
/* 021C */ nop
/* 0220 */ lw     $t9, GOT_text($gp)
/* 0224 */ lw     $a0, 0x48($sp)
/* 0228 */ addiu  $t9, $t9, %lo(CRSnowClaw_animateRide)
/* 022C */ jalr   $t9
/* 0230 */ nop
/* 0234 */ lw     $gp, 0x18($sp)
/* 0238 */ lw     $a1, 0x0($s0)
.L23C:
/* 023C */ beqz   $a1, .L38C
/* 0240 */ addiu  $t7, $zero, 0xFF
/* 0244 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0248 */ jalr   $t9
/* 024C */ nop
/* 0250 */ lw     $gp, 0x18($sp)
/* 0254 */ lw     $a0, 0x0($s0)
/* 0258 */ addiu  $a1, $v0, 0x18
/* 025C */ lw     $t9, GOT_vec3fDistance($gp)
/* 0260 */ addiu  $a0, $a0, 0x18
/* 0264 */ jalr   $t9
/* 0268 */ nop
/* 026C */ lui    $at, 0x4416
/* 0270 */ mtc1   $at, $f4
/* 0274 */ lui    $at, 0x4248
/* 0278 */ mtc1   $at, $f8
/* 027C */ sub.s  $f6, $f0, $f4
/* 0280 */ mtc1   $zero, $f14
/* 0284 */ lw     $gp, 0x18($sp)
/* 0288 */ lui    $at, 0x3F80
/* 028C */ div.s  $f12, $f6, $f8
/* 0290 */ addiu  $t6, $zero, 0xFF
/* 0294 */ c.lt.s $f12, $f14
/* 0298 */ mov.s  $f2, $f12
/* 029C */ bc1fl  .L2B8
/* 02A0 */ mtc1   $at, $f0
/* 02A4 */ lui    $at, 0x3F80
/* 02A8 */ mtc1   $at, $f0
/* 02AC */ b      .L2D0
/* 02B0 */ mov.s  $f2, $f14
/* 02B4 */ mtc1   $at, $f0
.L2B8:
/* 02B8 */ nop
/* 02BC */ c.lt.s $f0, $f12
/* 02C0 */ nop
/* 02C4 */ bc1fl  .L2D4
/* 02C8 */ sub.s  $f2, $f0, $f2
/* 02CC */ mov.s  $f2, $f0
.L2D0:
/* 02D0 */ sub.s  $f2, $f0, $f2
.L2D4:
/* 02D4 */ lui    $at, 0x437F
/* 02D8 */ mtc1   $at, $f10
/* 02DC */ addiu  $t2, $zero, 0x1
/* 02E0 */ lui    $at, 0x4F00
/* 02E4 */ mul.s  $f16, $f2, $f10
/* 02E8 */ cfc1   $t1, $31
/* 02EC */ ctc1   $t2, $31
/* 02F0 */ nop
/* 02F4 */ cvt.w.s $f18, $f16
/* 02F8 */ cfc1   $t2, $31
/* 02FC */ nop
/* 0300 */ andi   $t2, $t2, 0x78
/* 0304 */ beql   $t2, $zero, .L354
/* 0308 */ mfc1   $t2, $f18
/* 030C */ mtc1   $at, $f18
/* 0310 */ addiu  $t2, $zero, 0x1
/* 0314 */ sub.s  $f18, $f16, $f18
/* 0318 */ ctc1   $t2, $31
/* 031C */ nop
/* 0320 */ cvt.w.s $f18, $f18
/* 0324 */ cfc1   $t2, $31
/* 0328 */ nop
/* 032C */ andi   $t2, $t2, 0x78
/* 0330 */ bnez   $t2, .L348
/* 0334 */ nop
/* 0338 */ mfc1   $t2, $f18
/* 033C */ lui    $at, 0x8000
/* 0340 */ b      .L360
/* 0344 */ or     $t2, $t2, $at
.L348:
/* 0348 */ b      .L360
/* 034C */ addiu  $t2, $zero, -0x1
/* 0350 */ mfc1   $t2, $f18
.L354:
/* 0354 */ nop
/* 0358 */ bltz   $t2, .L348
/* 035C */ nop
.L360:
/* 0360 */ sb     $t2, 0x30($s0)
/* 0364 */ lw     $t3, 0x48($sp)
/* 0368 */ ctc1   $t1, $31
/* 036C */ lw     $v0, 0x64($t3)
/* 0370 */ beqz   $v0, .L384
/* 0374 */ nop
/* 0378 */ lw     $t4, 0x30($v0)
/* 037C */ ori    $t5, $t4, 0x1000
/* 0380 */ sw     $t5, 0x30($v0)
.L384:
/* 0384 */ b      .L3B8
/* 0388 */ sb     $t6, 0x30($s0)
.L38C:
/* 038C */ sb     $t7, 0x30($s0)
/* 0390 */ lw     $t8, 0x48($sp)
/* 0394 */ lw     $v0, 0x64($t8)
/* 0398 */ beql   $v0, $zero, .L3BC
/* 039C */ lw     $ra, 0x1C($sp)
/* 03A0 */ lw     $t9, 0x30($v0)
/* 03A4 */ addiu  $at, $zero, -0x1001
/* 03A8 */ addiu  $t1, $zero, 0xFF
/* 03AC */ and    $t0, $t9, $at
/* 03B0 */ sw     $t0, 0x30($v0)
/* 03B4 */ sb     $t1, 0x30($s0)
.L3B8:
/* 03B8 */ lw     $ra, 0x1C($sp)
.L3BC:
/* 03BC */ lw     $s0, 0x14($sp)
/* 03C0 */ addiu  $sp, $sp, 0x48
/* 03C4 */ jr     $ra
/* 03C8 */ nop

# export 2
glabel CRSnowClaw_update
/* 03CC */ lui    $gp, 0x0
/* 03D0 */ ori    $gp, $gp, 0x0
/* 03D4 */ nop
/* 03D8 */ addiu  $sp, $sp, -0x60
/* 03DC */ sw     $s1, 0x34($sp)
/* 03E0 */ or     $s1, $a0, $zero
/* 03E4 */ sw     $ra, 0x3C($sp)
/* 03E8 */ sw     $gp, 0x38($sp)
/* 03EC */ sw     $s0, 0x30($sp)
/* 03F0 */ lw     $t9, GOT_objGetHit($gp)
/* 03F4 */ lui    $at, 0x43FA
/* 03F8 */ mtc1   $at, $f4
/* 03FC */ lw     $s0, 0xB8($s1)
/* 0400 */ or     $a0, $s1, $zero
/* 0404 */ addiu  $a1, $sp, 0x4C
/* 0408 */ or     $a2, $zero, $zero
/* 040C */ or     $a3, $zero, $zero
/* 0410 */ jalr   $t9
/* 0414 */ swc1   $f4, 0x50($sp)
/* 0418 */ addiu  $at, $zero, 0x14
/* 041C */ bne    $v0, $at, .L5E4
/* 0420 */ lw     $gp, 0x38($sp)
/* 0424 */ lb     $t6, 0x35($s0)
/* 0428 */ bgezl  $t6, .L5E8
/* 042C */ lw     $a0, 0x0($s0)
/* 0430 */ lb     $t7, 0x34($s0)
/* 0434 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 0438 */ or     $a0, $s1, $zero
/* 043C */ addiu  $t8, $t7, -0x1
/* 0440 */ sb     $t8, 0x34($s0)
/* 0444 */ lw     $t9, 0x0($t9)
/* 0448 */ sw     $zero, 0x18($sp)
/* 044C */ sw     $zero, 0x14($sp)
/* 0450 */ sw     $zero, 0x10($sp)
/* 0454 */ lw     $t0, 0x0($t9)
/* 0458 */ addiu  $a1, $zero, 0x292
/* 045C */ addiu  $a2, $zero, 0x7F
/* 0460 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0464 */ or     $a3, $zero, $zero
/* 0468 */ jalr   $t9
/* 046C */ nop
/* 0470 */ lw     $gp, 0x38($sp)
/* 0474 */ sw     $zero, 0x10($sp)
/* 0478 */ sw     $zero, 0x14($sp)
/* 047C */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0480 */ sw     $zero, 0x18($sp)
/* 0484 */ or     $a0, $s1, $zero
/* 0488 */ lw     $t1, 0x0($t1)
/* 048C */ addiu  $a1, $zero, 0x23A
/* 0490 */ addiu  $a2, $zero, 0x7F
/* 0494 */ lw     $t2, 0x0($t1)
/* 0498 */ or     $a3, $zero, $zero
/* 049C */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 04A0 */ jalr   $t9
/* 04A4 */ nop
/* 04A8 */ lb     $t4, 0x34($s0)
/* 04AC */ lw     $gp, 0x38($sp)
/* 04B0 */ addiu  $t3, $zero, 0x14
/* 04B4 */ bgez   $t4, .L5E4
/* 04B8 */ sb     $t3, 0x35($s0)
/* 04BC */ lw     $t9, GOT_objHitsOff($gp)
/* 04C0 */ or     $a0, $s1, $zero
/* 04C4 */ jalr   $t9
/* 04C8 */ nop
/* 04CC */ lw     $a0, 0x0($s0)
/* 04D0 */ lw     $gp, 0x38($sp)
/* 04D4 */ beql   $a0, $zero, .L4FC
/* 04D8 */ lh     $t7, 0x46($s1)
/* 04DC */ lw     $t5, 0x68($a0)
/* 04E0 */ or     $a1, $zero, $zero
/* 04E4 */ lw     $t6, 0x0($t5)
/* 04E8 */ lw     $t9, 0x3C($t6)
/* 04EC */ jalr   $t9
/* 04F0 */ nop
/* 04F4 */ lw     $gp, 0x38($sp)
/* 04F8 */ lh     $t7, 0x46($s1)
.L4FC:
/* 04FC */ addiu  $at, $zero, 0x389
/* 0500 */ bne    $t7, $at, .L544
/* 0504 */ nop
/* 0508 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 050C */ addiu  $a0, $zero, 0x20
/* 0510 */ or     $a1, $s1, $zero
/* 0514 */ jalr   $t9
/* 0518 */ addiu  $a2, $sp, 0x50
/* 051C */ lw     $gp, 0x38($sp)
/* 0520 */ beqz   $v0, .L544
/* 0524 */ or     $a0, $v0, $zero
/* 0528 */ lw     $t8, 0x68($v0)
/* 052C */ addiu  $a1, $zero, 0x2
/* 0530 */ lw     $t0, 0x0($t8)
/* 0534 */ lw     $t9, 0x20($t0)
/* 0538 */ jalr   $t9
/* 053C */ nop
/* 0540 */ lw     $gp, 0x38($sp)
.L544:
/* 0544 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 0548 */ or     $a0, $zero, $zero
/* 054C */ or     $a1, $s1, $zero
/* 0550 */ lw     $t1, 0x0($t1)
/* 0554 */ addiu  $a2, $zero, 0x3
/* 0558 */ lw     $t2, 0x0($t1)
/* 055C */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 0560 */ jalr   $t9
/* 0564 */ nop
/* 0568 */ lw     $gp, 0x38($sp)
/* 056C */ lh     $a0, 0x0($s1)
/* 0570 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0574 */ jalr   $t9
/* 0578 */ nop
/* 057C */ lw     $gp, 0x38($sp)
/* 0580 */ addiu  $a0, $zero, 0x28
/* 0584 */ addiu  $a1, $zero, 0x64
/* 0588 */ lw     $at, GOT_ro($gp)
/* 058C */ lwc1   $f6, %lo(ro_60)($at)
/* 0590 */ mul.s  $f8, $f0, $f6
/* 0594 */ swc1   $f8, 0x24($s0)
/* 0598 */ lw     $t9, GOT_mathRnd($gp)
/* 059C */ jalr   $t9
/* 05A0 */ nop
/* 05A4 */ lw     $gp, 0x38($sp)
/* 05A8 */ mtc1   $v0, $f10
/* 05AC */ lw     $at, GOT_ro($gp)
/* 05B0 */ cvt.s.w $f16, $f10
/* 05B4 */ lwc1   $f18, %lo(ro_64)($at)
/* 05B8 */ mul.s  $f4, $f16, $f18
/* 05BC */ swc1   $f4, 0x28($s0)
/* 05C0 */ lw     $t9, GOT_sinCosF_B($gp)
/* 05C4 */ lh     $a0, 0x0($s1)
/* 05C8 */ jalr   $t9
/* 05CC */ nop
/* 05D0 */ lw     $gp, 0x38($sp)
/* 05D4 */ lw     $at, GOT_ro($gp)
/* 05D8 */ lwc1   $f6, %lo(ro_68)($at)
/* 05DC */ mul.s  $f8, $f0, $f6
/* 05E0 */ swc1   $f8, 0x2C($s0)
.L5E4:
/* 05E4 */ lw     $a0, 0x0($s0)
.L5E8:
/* 05E8 */ beql   $a0, $zero, .L648
/* 05EC */ lb     $v0, 0x35($s0)
/* 05F0 */ lw     $t3, 0x68($a0)
/* 05F4 */ lw     $t4, 0x0($t3)
/* 05F8 */ lw     $t9, 0x38($t4)
/* 05FC */ jalr   $t9
/* 0600 */ nop
/* 0604 */ addiu  $at, $zero, 0x2
/* 0608 */ bne    $v0, $at, .L644
/* 060C */ lw     $gp, 0x38($sp)
/* 0610 */ lw     $t9, GOT_text($gp)
/* 0614 */ lw     $a1, 0x0($s0)
/* 0618 */ sw     $zero, 0x20($sp)
/* 061C */ addiu  $t9, $t9, %lo(CRSnowClaw_sitOnBike)
/* 0620 */ sw     $zero, 0x1C($sp)
/* 0624 */ sw     $zero, 0x18($sp)
/* 0628 */ sw     $zero, 0x14($sp)
/* 062C */ sw     $zero, 0x10($sp)
/* 0630 */ or     $a0, $s1, $zero
/* 0634 */ or     $a2, $zero, $zero
/* 0638 */ jalr   $t9
/* 063C */ or     $a3, $zero, $zero
/* 0640 */ lw     $gp, 0x38($sp)
.L644:
/* 0644 */ lb     $v0, 0x35($s0)
.L648:
/* 0648 */ bltzl  $v0, .L664
/* 064C */ lw     $ra, 0x3C($sp)
/* 0650 */ lw     $t5, GOT_D_8008C950($gp)
/* 0654 */ lbu    $t5, 0x0($t5)
/* 0658 */ subu   $t6, $v0, $t5
/* 065C */ sb     $t6, 0x35($s0)
/* 0660 */ lw     $ra, 0x3C($sp)
.L664:
/* 0664 */ lw     $s0, 0x30($sp)
/* 0668 */ lw     $s1, 0x34($sp)
/* 066C */ jr     $ra
/* 0670 */ addiu  $sp, $sp, 0x60

# export 3
glabel CRSnowClaw_print
/* 0674 */ lui    $gp, 0x0
/* 0678 */ ori    $gp, $gp, 0x0
/* 067C */ nop
/* 0680 */ addiu  $sp, $sp, -0x60
/* 0684 */ sw     $s0, 0x30($sp)
/* 0688 */ or     $s0, $a0, $zero
/* 068C */ sw     $ra, 0x3C($sp)
/* 0690 */ sw     $gp, 0x38($sp)
/* 0694 */ sw     $s1, 0x34($sp)
/* 0698 */ sw     $a1, 0x64($sp)
/* 069C */ sw     $a2, 0x68($sp)
/* 06A0 */ sw     $a3, 0x6C($sp)
/* 06A4 */ lw     $at, GOT_ro($gp)
/* 06A8 */ or     $v1, $zero, $zero
/* 06AC */ lwc1   $f4, %lo(ro_6C)($at)
/* 06B0 */ swc1   $f4, 0x48($sp)
/* 06B4 */ lw     $s1, 0xB8($s0)
/* 06B8 */ lw     $t6, 0x0($s1)
/* 06BC */ sw     $t6, 0x58($sp)
/* 06C0 */ lb     $t7, 0x34($s1)
/* 06C4 */ bltz   $t7, .L704
/* 06C8 */ nop
/* 06CC */ beqz   $t6, .L704
/* 06D0 */ nop
/* 06D4 */ sw     $zero, 0x50($sp)
/* 06D8 */ lw     $t9, 0x68($t6)
/* 06DC */ or     $a0, $t6, $zero
/* 06E0 */ lw     $t0, 0x0($t9)
/* 06E4 */ lw     $t9, 0x38($t0)
/* 06E8 */ jalr   $t9
/* 06EC */ nop
/* 06F0 */ addiu  $at, $zero, 0x2
/* 06F4 */ lw     $gp, 0x38($sp)
/* 06F8 */ bne    $v0, $at, .L704
/* 06FC */ lw     $v1, 0x50($sp)
/* 0700 */ addiu  $v1, $zero, 0x1
.L704:
/* 0704 */ beql   $v1, $zero, .L784
/* 0708 */ lh     $t7, 0x6($s0)
/* 070C */ lh     $t1, 0x6($s0)
/* 0710 */ ori    $t2, $t1, 0x8
/* 0714 */ sh     $t2, 0x6($s0)
/* 0718 */ lw     $t9, GOT_objCalcOpacity($gp)
/* 071C */ sw     $v1, 0x50($sp)
/* 0720 */ lw     $a0, 0x58($sp)
/* 0724 */ jalr   $t9
/* 0728 */ nop
/* 072C */ lw     $gp, 0x38($sp)
/* 0730 */ lw     $t3, 0x6C($sp)
/* 0734 */ lw     $t4, 0x70($sp)
/* 0738 */ lw     $t9, GOT_text($gp)
/* 073C */ sb     $v0, 0x77($sp)
/* 0740 */ sw     $v0, 0x18($sp)
/* 0744 */ sw     $t3, 0x10($sp)
/* 0748 */ sw     $t4, 0x14($sp)
/* 074C */ lbu    $t5, 0x30($s1)
/* 0750 */ addiu  $t6, $zero, 0x1
/* 0754 */ addiu  $t9, $t9, %lo(CRSnowClaw_sitOnBike)
/* 0758 */ sw     $t6, 0x20($sp)
/* 075C */ or     $a0, $s0, $zero
/* 0760 */ lw     $a1, 0x58($sp)
/* 0764 */ lw     $a2, 0x64($sp)
/* 0768 */ lw     $a3, 0x68($sp)
/* 076C */ jalr   $t9
/* 0770 */ sw     $t5, 0x1C($sp)
/* 0774 */ lw     $gp, 0x38($sp)
/* 0778 */ b      .L78C
/* 077C */ lw     $v1, 0x50($sp)
/* 0780 */ lh     $t7, 0x6($s0)
.L784:
/* 0784 */ andi   $t8, $t7, 0xFFF7
/* 0788 */ sh     $t8, 0x6($s0)
.L78C:
/* 078C */ sw     $zero, 0xC8($s0)
/* 0790 */ lb     $t0, 0x77($sp)
/* 0794 */ beql   $t0, $zero, .L8B4
/* 0798 */ lw     $ra, 0x3C($sp)
/* 079C */ lbu    $v0, 0x30($s1)
/* 07A0 */ blezl  $v0, .L8B4
/* 07A4 */ lw     $ra, 0x3C($sp)
/* 07A8 */ lbu    $t9, 0x37($s0)
/* 07AC */ beqz   $v1, .L7B8
/* 07B0 */ sw     $t9, 0x4C($sp)
/* 07B4 */ sb     $v0, 0x37($s0)
.L7B8:
/* 07B8 */ lh     $t1, 0x46($s0)
/* 07BC */ addiu  $at, $zero, 0x389
/* 07C0 */ bne    $t1, $at, .L850
/* 07C4 */ nop
/* 07C8 */ lw     $t9, GOT_bitTableGet($gp)
/* 07CC */ lw     $t2, 0x4($s1)
/* 07D0 */ jalr   $t9
/* 07D4 */ lh     $a0, 0x0($t2)
/* 07D8 */ beqz   $v0, .L850
/* 07DC */ lw     $gp, 0x38($sp)
/* 07E0 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 07E4 */ addiu  $a0, $zero, 0x20
/* 07E8 */ or     $a1, $s0, $zero
/* 07EC */ jalr   $t9
/* 07F0 */ addiu  $a2, $sp, 0x48
/* 07F4 */ lw     $gp, 0x38($sp)
/* 07F8 */ beqz   $v0, .L850
/* 07FC */ or     $a0, $v0, $zero
/* 0800 */ sw     $v0, 0x54($sp)
/* 0804 */ lw     $t3, 0x68($v0)
/* 0808 */ lw     $t4, 0x0($t3)
/* 080C */ lw     $t9, 0x24($t4)
/* 0810 */ jalr   $t9
/* 0814 */ nop
/* 0818 */ lw     $gp, 0x38($sp)
/* 081C */ beqz   $v0, .L850
/* 0820 */ lw     $a0, 0x54($sp)
/* 0824 */ sw     $a0, 0x54($sp)
/* 0828 */ lw     $t5, 0x68($a0)
/* 082C */ or     $a1, $zero, $zero
/* 0830 */ lw     $t6, 0x0($t5)
/* 0834 */ lw     $t9, 0x20($t6)
/* 0838 */ jalr   $t9
/* 083C */ nop
/* 0840 */ lw     $gp, 0x38($sp)
/* 0844 */ beqz   $v0, .L850
/* 0848 */ lw     $a0, 0x54($sp)
/* 084C */ sw     $a0, 0xC8($s0)
.L850:
/* 0850 */ lw     $t9, GOT_objDrawModel($gp)
/* 0854 */ lui    $at, 0x3F80
/* 0858 */ mtc1   $at, $f6
/* 085C */ lw     $t7, 0x70($sp)
/* 0860 */ or     $a0, $s0, $zero
/* 0864 */ lw     $a1, 0x64($sp)
/* 0868 */ lw     $a2, 0x68($sp)
/* 086C */ lw     $a3, 0x6C($sp)
/* 0870 */ sw     $t7, 0x10($sp)
/* 0874 */ jalr   $t9
/* 0878 */ swc1   $f6, 0x14($sp)
/* 087C */ lw     $gp, 0x38($sp)
/* 0880 */ addiu  $t8, $s1, 0x20
/* 0884 */ sw     $t8, 0x10($sp)
/* 0888 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 088C */ or     $a0, $s0, $zero
/* 0890 */ addiu  $a1, $zero, 0x1
/* 0894 */ addiu  $a2, $s1, 0x18
/* 0898 */ addiu  $a3, $s1, 0x1C
/* 089C */ jalr   $t9
/* 08A0 */ sw     $zero, 0x14($sp)
/* 08A4 */ lw     $t0, 0x4C($sp)
/* 08A8 */ lw     $gp, 0x38($sp)
/* 08AC */ sb     $t0, 0x37($s0)
/* 08B0 */ lw     $ra, 0x3C($sp)
.L8B4:
/* 08B4 */ lw     $s0, 0x30($sp)
/* 08B8 */ lw     $s1, 0x34($sp)
/* 08BC */ jr     $ra
/* 08C0 */ addiu  $sp, $sp, 0x60

# export 4
glabel CRSnowClaw_free
/* 08C4 */ sw     $a0, 0x0($sp)
/* 08C8 */ sw     $a1, 0x4($sp)
/* 08CC */ jr     $ra
/* 08D0 */ nop

# export 5
glabel CRSnowClaw_getModelFlags
/* 08D4 */ sw     $a0, 0x0($sp)
/* 08D8 */ addiu  $v0, $zero, 0x3
/* 08DC */ jr     $ra
/* 08E0 */ nop

# export 6
glabel CRSnowClaw_getStateSize
/* 08E4 */ sw     $a0, 0x0($sp)
/* 08E8 */ sw     $a1, 0x4($sp)
/* 08EC */ addiu  $v0, $zero, 0x38
/* 08F0 */ jr     $ra
/* 08F4 */ nop

# commands: get on and off the bike, wait for bits, start and end the race object
glabel CRSnowClaw_seqCallback
/* 08F8 */ lui    $gp, 0x0
/* 08FC */ ori    $gp, $gp, 0x0
/* 0900 */ nop
/* 0904 */ addiu  $sp, $sp, -0x58
/* 0908 */ sw     $s4, 0x24($sp)
/* 090C */ sw     $s2, 0x1C($sp)
/* 0910 */ or     $s2, $a2, $zero
/* 0914 */ or     $s4, $a0, $zero
/* 0918 */ sw     $ra, 0x34($sp)
/* 091C */ sw     $gp, 0x30($sp)
/* 0920 */ sw     $s6, 0x2C($sp)
/* 0924 */ sw     $s5, 0x28($sp)
/* 0928 */ sw     $s3, 0x20($sp)
/* 092C */ sw     $s1, 0x18($sp)
/* 0930 */ sw     $s0, 0x14($sp)
/* 0934 */ sw     $a1, 0x5C($sp)
/* 0938 */ sw     $a3, 0x64($sp)
/* 093C */ lw     $at, GOT_ro($gp)
/* 0940 */ addiu  $t6, $zero, 0x1
/* 0944 */ or     $s3, $s2, $zero
/* 0948 */ lwc1   $f4, %lo(ro_70)($at)
/* 094C */ addiu  $at, $zero, 0x2
/* 0950 */ addiu  $s6, $sp, 0x44
/* 0954 */ swc1   $f4, 0x44($sp)
/* 0958 */ lw     $s0, 0xB8($s4)
/* 095C */ sb     $t6, 0x31($s0)
/* 0960 */ lbu    $t7, 0x8B($s2)
/* 0964 */ lw     $s1, 0x0($s0)
/* 0968 */ bnel   $t7, $at, .L980
/* 096C */ lbu    $t1, 0x98($s2)
/* 0970 */ lbu    $t8, 0x9D($s2)
/* 0974 */ ori    $t9, $t8, 0x8
/* 0978 */ sb     $t9, 0x9D($s2)
/* 097C */ lbu    $t1, 0x98($s2)
.L980:
/* 0980 */ lh     $t0, 0x7C($s2)
/* 0984 */ or     $s5, $zero, $zero
/* 0988 */ blez   $t1, .LB74
/* 098C */ sh     $t0, 0x7A($s2)
/* 0990 */ lbu    $t2, 0x8E($s3)
.L994:
/* 0994 */ addiu  $t3, $t2, -0x1
/* 0998 */ sltiu  $at, $t3, 0x7
/* 099C */ beql   $at, $zero, .LB5C
/* 09A0 */ sb     $zero, 0x8E($s3)
/* 09A4 */ lw     $at, GOT_ro($gp)
/* 09A8 */ sll    $t3, $t3, 2
/* 09AC */ addu   $at, $at, $t3
/* 09B0 */ lw     $t3, %lo(jtbl_74)($at)
/* 09B4 */ addu   $t3, $t3, $gp
/* 09B8 */ jr     $t3
/* 09BC */ nop
.L9C0:
/* 09C0 */ addiu  $t4, $zero, -0x1
/* 09C4 */ b      .LB58
/* 09C8 */ sb     $t4, 0x32($s0)
.L9CC:
/* 09CC */ lw     $t9, GOT_bitTableGet($gp)
/* 09D0 */ lw     $t5, 0x4($s0)
/* 09D4 */ jalr   $t9
/* 09D8 */ lh     $a0, 0x2($t5)
/* 09DC */ beqz   $v0, .LB58
/* 09E0 */ lw     $gp, 0x30($sp)
/* 09E4 */ lbu    $t6, 0x9D($s2)
/* 09E8 */ ori    $t7, $t6, 0x4
/* 09EC */ b      .LB58
/* 09F0 */ sb     $t7, 0x9D($s2)
.L9F4:
/* 09F4 */ lw     $t9, GOT_bitTableGet($gp)
/* 09F8 */ lw     $t8, 0x4($s0)
/* 09FC */ jalr   $t9
/* 0A00 */ lh     $a0, 0x0($t8)
/* 0A04 */ beqz   $v0, .LB58
/* 0A08 */ lw     $gp, 0x30($sp)
/* 0A0C */ lbu    $t9, 0x9D($s2)
/* 0A10 */ ori    $t0, $t9, 0x4
/* 0A14 */ b      .LB58
/* 0A18 */ sb     $t0, 0x9D($s2)
.LA1C:
/* 0A1C */ beqz   $s1, .LB58
/* 0A20 */ lui    $at, 0x3F80
/* 0A24 */ mtc1   $at, $f6
/* 0A28 */ lwc1   $f8, 0x18($s0)
/* 0A2C */ lwc1   $f10, 0x1C($s0)
/* 0A30 */ lwc1   $f16, 0x20($s0)
/* 0A34 */ swc1   $f6, 0x8($s0)
/* 0A38 */ swc1   $f8, 0xC($s0)
/* 0A3C */ swc1   $f10, 0x10($s0)
/* 0A40 */ swc1   $f16, 0x14($s0)
/* 0A44 */ lw     $t1, 0x68($s1)
/* 0A48 */ or     $a0, $s1, $zero
/* 0A4C */ addiu  $a1, $zero, 0x2
/* 0A50 */ lw     $t2, 0x0($t1)
/* 0A54 */ lw     $t9, 0x3C($t2)
/* 0A58 */ jalr   $t9
/* 0A5C */ nop
/* 0A60 */ lw     $gp, 0x30($sp)
/* 0A64 */ or     $a0, $s4, $zero
/* 0A68 */ addiu  $a1, $zero, 0x1A
/* 0A6C */ lw     $t9, GOT_objSetAnim($gp)
/* 0A70 */ addiu  $a2, $zero, 0x0
/* 0A74 */ addiu  $a3, $zero, 0x1
/* 0A78 */ jalr   $t9
/* 0A7C */ nop
/* 0A80 */ lw     $v1, 0x64($s4)
/* 0A84 */ lw     $gp, 0x30($sp)
/* 0A88 */ beql   $v1, $zero, .LAA0
/* 0A8C */ lh     $t5, 0x7A($s2)
/* 0A90 */ lw     $t3, 0x30($v1)
/* 0A94 */ ori    $t4, $t3, 0x1000
/* 0A98 */ sw     $t4, 0x30($v1)
/* 0A9C */ lh     $t5, 0x7A($s2)
.LAA0:
/* 0AA0 */ andi   $t6, $t5, 0xFFFB
/* 0AA4 */ b      .LB58
/* 0AA8 */ sh     $t6, 0x7A($s2)
.LAAC:
/* 0AAC */ lw     $s1, 0x0($s0)
/* 0AB0 */ beql   $s1, $zero, .LB5C
/* 0AB4 */ sb     $zero, 0x8E($s3)
/* 0AB8 */ lw     $t7, 0x68($s1)
/* 0ABC */ or     $a0, $s1, $zero
/* 0AC0 */ or     $a1, $zero, $zero
/* 0AC4 */ lw     $t8, 0x0($t7)
/* 0AC8 */ lw     $t9, 0x3C($t8)
/* 0ACC */ jalr   $t9
/* 0AD0 */ nop
/* 0AD4 */ b      .LB58
/* 0AD8 */ lw     $gp, 0x30($sp)
.LADC:
/* 0ADC */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0AE0 */ addiu  $a0, $zero, 0x20
/* 0AE4 */ or     $a1, $s4, $zero
/* 0AE8 */ jalr   $t9
/* 0AEC */ or     $a2, $s6, $zero
/* 0AF0 */ lw     $gp, 0x30($sp)
/* 0AF4 */ beqz   $v0, .LB58
/* 0AF8 */ or     $a0, $v0, $zero
/* 0AFC */ lw     $t0, 0x68($v0)
/* 0B00 */ addiu  $a1, $zero, 0x2
/* 0B04 */ lw     $t1, 0x0($t0)
/* 0B08 */ lw     $t9, 0x20($t1)
/* 0B0C */ jalr   $t9
/* 0B10 */ nop
/* 0B14 */ b      .LB58
/* 0B18 */ lw     $gp, 0x30($sp)
.LB1C:
/* 0B1C */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0B20 */ addiu  $a0, $zero, 0x20
/* 0B24 */ or     $a1, $s4, $zero
/* 0B28 */ jalr   $t9
/* 0B2C */ or     $a2, $s6, $zero
/* 0B30 */ lw     $gp, 0x30($sp)
/* 0B34 */ beqz   $v0, .LB58
/* 0B38 */ or     $a0, $v0, $zero
/* 0B3C */ lw     $t2, 0x68($v0)
/* 0B40 */ or     $a1, $zero, $zero
/* 0B44 */ lw     $t3, 0x0($t2)
/* 0B48 */ lw     $t9, 0x20($t3)
/* 0B4C */ jalr   $t9
/* 0B50 */ nop
/* 0B54 */ lw     $gp, 0x30($sp)
.LB58:
/* 0B58 */ sb     $zero, 0x8E($s3)
.LB5C:
/* 0B5C */ lbu    $t4, 0x98($s2)
/* 0B60 */ addiu  $s5, $s5, 0x1
/* 0B64 */ addiu  $s3, $s3, 0x1
/* 0B68 */ slt    $at, $s5, $t4
/* 0B6C */ bnel   $at, $zero, .L994
/* 0B70 */ lbu    $t2, 0x8E($s3)
.LB74:
/* 0B74 */ lw     $t9, GOT_text($gp)
/* 0B78 */ or     $a0, $s4, $zero
/* 0B7C */ or     $a1, $s0, $zero
/* 0B80 */ addiu  $t9, $t9, %lo(CRSnowClaw_emptyStub)
/* 0B84 */ jalr   $t9
/* 0B88 */ nop
/* 0B8C */ beqz   $s1, .LBC4
/* 0B90 */ lw     $gp, 0x30($sp)
/* 0B94 */ lw     $t5, 0x68($s1)
/* 0B98 */ or     $a0, $s1, $zero
/* 0B9C */ lw     $t6, 0x0($t5)
/* 0BA0 */ lw     $t9, 0x38($t6)
/* 0BA4 */ jalr   $t9
/* 0BA8 */ nop
/* 0BAC */ addiu  $at, $zero, 0x2
/* 0BB0 */ bne    $v0, $at, .LBC4
/* 0BB4 */ lw     $gp, 0x30($sp)
/* 0BB8 */ lh     $t7, 0x7A($s2)
/* 0BBC */ andi   $t8, $t7, 0xFFFC
/* 0BC0 */ sh     $t8, 0x7A($s2)
.LBC4:
/* 0BC4 */ or     $v0, $zero, $zero
/* 0BC8 */ lw     $ra, 0x34($sp)
/* 0BCC */ lw     $s0, 0x14($sp)
/* 0BD0 */ lw     $s1, 0x18($sp)
/* 0BD4 */ lw     $s2, 0x1C($sp)
/* 0BD8 */ lw     $s3, 0x20($sp)
/* 0BDC */ lw     $s4, 0x24($sp)
/* 0BE0 */ lw     $s5, 0x28($sp)
/* 0BE4 */ lw     $s6, 0x2C($sp)
/* 0BE8 */ jr     $ra
/* 0BEC */ addiu  $sp, $sp, 0x58

# same code as GPSharpClaw_sitOnBike: Copies the bike's seat position and angles; also draws the bike if asked.
glabel CRSnowClaw_sitOnBike
/* 0BF0 */ lui    $gp, 0x0
/* 0BF4 */ ori    $gp, $gp, 0x0
/* 0BF8 */ nop
/* 0BFC */ addiu  $sp, $sp, -0x40
/* 0C00 */ sw     $s1, 0x24($sp)
/* 0C04 */ sw     $s0, 0x20($sp)
/* 0C08 */ or     $s0, $a0, $zero
/* 0C0C */ or     $s1, $a1, $zero
/* 0C10 */ sw     $ra, 0x2C($sp)
/* 0C14 */ sw     $gp, 0x28($sp)
/* 0C18 */ sw     $a2, 0x48($sp)
/* 0C1C */ sw     $a3, 0x4C($sp)
/* 0C20 */ lw     $t6, 0x60($sp)
/* 0C24 */ lb     $t7, 0x5B($sp)
/* 0C28 */ beql   $t6, $zero, .LC90
/* 0C2C */ lwc1   $f4, 0x18($s0)
/* 0C30 */ beqz   $t7, .LC8C
/* 0C34 */ lw     $v0, 0x5C($sp)
/* 0C38 */ blezl  $v0, .LC90
/* 0C3C */ lwc1   $f4, 0x18($s0)
/* 0C40 */ lbu    $t8, 0x37($s1)
/* 0C44 */ addiu  $t0, $zero, -0x1
/* 0C48 */ or     $a0, $s1, $zero
/* 0C4C */ sw     $t8, 0x3C($sp)
/* 0C50 */ sb     $v0, 0x37($s1)
/* 0C54 */ lw     $t9, 0x54($sp)
/* 0C58 */ sw     $t0, 0x14($sp)
/* 0C5C */ lw     $a3, 0x50($sp)
/* 0C60 */ sw     $t9, 0x10($sp)
/* 0C64 */ lw     $t1, 0x68($s1)
/* 0C68 */ lw     $a2, 0x4C($sp)
/* 0C6C */ lw     $a1, 0x48($sp)
/* 0C70 */ lw     $t2, 0x0($t1)
/* 0C74 */ lw     $t9, 0x10($t2)
/* 0C78 */ jalr   $t9
/* 0C7C */ nop
/* 0C80 */ lw     $t3, 0x3C($sp)
/* 0C84 */ lw     $gp, 0x28($sp)
/* 0C88 */ sb     $t3, 0x37($s1)
.LC8C:
/* 0C8C */ lwc1   $f4, 0x18($s0)
.LC90:
/* 0C90 */ lwc1   $f6, 0x1C($s0)
/* 0C94 */ lwc1   $f8, 0x20($s0)
/* 0C98 */ lwc1   $f10, 0xC($s0)
/* 0C9C */ lwc1   $f16, 0x10($s0)
/* 0CA0 */ lwc1   $f18, 0x14($s0)
/* 0CA4 */ swc1   $f4, 0x8C($s0)
/* 0CA8 */ swc1   $f6, 0x90($s0)
/* 0CAC */ swc1   $f8, 0x94($s0)
/* 0CB0 */ swc1   $f10, 0x80($s0)
/* 0CB4 */ swc1   $f16, 0x84($s0)
/* 0CB8 */ swc1   $f18, 0x88($s0)
/* 0CBC */ lw     $t4, 0x68($s1)
/* 0CC0 */ or     $a0, $s1, $zero
/* 0CC4 */ addiu  $a1, $sp, 0x38
/* 0CC8 */ lw     $t5, 0x0($t4)
/* 0CCC */ addiu  $a2, $sp, 0x34
/* 0CD0 */ addiu  $a3, $sp, 0x30
/* 0CD4 */ lw     $t9, 0x28($t5)
/* 0CD8 */ jalr   $t9
/* 0CDC */ nop
/* 0CE0 */ lwc1   $f4, 0x38($sp)
/* 0CE4 */ lw     $gp, 0x28($sp)
/* 0CE8 */ swc1   $f4, 0xC($s0)
/* 0CEC */ lwc1   $f6, 0x34($sp)
/* 0CF0 */ lwc1   $f10, 0xC($s0)
/* 0CF4 */ swc1   $f6, 0x10($s0)
/* 0CF8 */ lwc1   $f8, 0x30($sp)
/* 0CFC */ lwc1   $f16, 0x10($s0)
/* 0D00 */ swc1   $f8, 0x14($s0)
/* 0D04 */ lh     $t6, 0x0($s1)
/* 0D08 */ lwc1   $f18, 0x14($s0)
/* 0D0C */ sh     $t6, 0x0($s0)
/* 0D10 */ lh     $t7, 0x2($s1)
/* 0D14 */ sh     $t7, 0x2($s0)
/* 0D18 */ lh     $t8, 0x4($s1)
/* 0D1C */ swc1   $f10, 0x18($s0)
/* 0D20 */ swc1   $f16, 0x1C($s0)
/* 0D24 */ swc1   $f18, 0x20($s0)
/* 0D28 */ sh     $t8, 0x4($s0)
/* 0D2C */ lwc1   $f4, 0x24($s1)
/* 0D30 */ swc1   $f4, 0x24($s0)
/* 0D34 */ lwc1   $f6, 0x28($s1)
/* 0D38 */ swc1   $f6, 0x28($s0)
/* 0D3C */ lwc1   $f8, 0x2C($s1)
/* 0D40 */ swc1   $f8, 0x2C($s0)
/* 0D44 */ lw     $ra, 0x2C($sp)
/* 0D48 */ lw     $s0, 0x20($sp)
/* 0D4C */ lw     $s1, 0x24($sp)
/* 0D50 */ jr     $ra
/* 0D54 */ addiu  $sp, $sp, 0x40

# same code as GPSharpClaw_animateRide: Leaning left and right and animation speed from the bike.
glabel CRSnowClaw_animateRide
/* 0D58 */ lui    $gp, 0x0
/* 0D5C */ ori    $gp, $gp, 0x0
/* 0D60 */ nop
/* 0D64 */ addiu  $sp, $sp, -0x38
/* 0D68 */ sw     $s0, 0x14($sp)
/* 0D6C */ or     $s0, $a0, $zero
/* 0D70 */ sw     $ra, 0x1C($sp)
/* 0D74 */ sw     $gp, 0x18($sp)
/* 0D78 */ sw     $a1, 0x3C($sp)
/* 0D7C */ lh     $t6, 0xA0($s0)
/* 0D80 */ addiu  $at, $zero, 0x1A
/* 0D84 */ or     $a0, $s0, $zero
/* 0D88 */ beql   $t6, $at, .LDAC
/* 0D8C */ lw     $a0, 0x3C($sp)
/* 0D90 */ lw     $t9, GOT_objSetAnim($gp)
/* 0D94 */ addiu  $a1, $zero, 0x1A
/* 0D98 */ addiu  $a2, $zero, 0x0
/* 0D9C */ jalr   $t9
/* 0DA0 */ or     $a3, $zero, $zero
/* 0DA4 */ lw     $gp, 0x18($sp)
/* 0DA8 */ lw     $a0, 0x3C($sp)
.LDAC:
/* 0DAC */ addiu  $a1, $sp, 0x2C
/* 0DB0 */ lw     $t8, 0x68($a0)
/* 0DB4 */ lw     $t9, 0x0($t8)
/* 0DB8 */ lw     $t9, 0x44($t9)
/* 0DBC */ jalr   $t9
/* 0DC0 */ nop
/* 0DC4 */ lw     $gp, 0x18($sp)
/* 0DC8 */ lw     $a0, 0x3C($sp)
/* 0DCC */ addiu  $a1, $sp, 0x34
/* 0DD0 */ lw     $at, GOT_ro($gp)
/* 0DD4 */ addiu  $a2, $sp, 0x24
/* 0DD8 */ lwc1   $f4, %lo(ro_90)($at)
/* 0DDC */ lw     $at, GOT_ro($gp)
/* 0DE0 */ mul.s  $f6, $f0, $f4
/* 0DE4 */ lwc1   $f8, %lo(ro_94)($at)
/* 0DE8 */ add.s  $f10, $f6, $f8
/* 0DEC */ swc1   $f10, 0x2C($sp)
/* 0DF0 */ lw     $t1, 0x68($a0)
/* 0DF4 */ lw     $t2, 0x0($t1)
/* 0DF8 */ lw     $t9, 0x40($t2)
/* 0DFC */ jalr   $t9
/* 0E00 */ nop
/* 0E04 */ lw     $gp, 0x18($sp)
/* 0E08 */ lwc1   $f16, 0x34($sp)
/* 0E0C */ lw     $t4, 0x24($sp)
/* 0E10 */ lw     $at, GOT_ro($gp)
/* 0E14 */ lwc1   $f18, %lo(ro_98)($at)
/* 0E18 */ mul.s  $f4, $f16, $f18
/* 0E1C */ trunc.w.s $f6, $f4
/* 0E20 */ mfc1   $v0, $f6
/* 0E24 */ nop
/* 0E28 */ bgez   $v0, .LE34
/* 0E2C */ or     $a2, $v0, $zero
/* 0E30 */ negu   $a2, $v0
.LE34:
/* 0E34 */ beqz   $t4, .LE58
/* 0E38 */ nop
/* 0E3C */ lw     $t9, GOT_objSetBlendAnim($gp)
/* 0E40 */ or     $a0, $s0, $zero
/* 0E44 */ addiu  $a1, $zero, 0x1B
/* 0E48 */ jalr   $t9
/* 0E4C */ nop
/* 0E50 */ b      .LE70
/* 0E54 */ lw     $gp, 0x18($sp)
.LE58:
/* 0E58 */ lw     $t9, GOT_objSetBlendAnim($gp)
/* 0E5C */ or     $a0, $s0, $zero
/* 0E60 */ addiu  $a1, $zero, 0x1C
/* 0E64 */ jalr   $t9
/* 0E68 */ nop
/* 0E6C */ lw     $gp, 0x18($sp)
.LE70:
/* 0E70 */ lw     $t5, GOT_D_8008C950($gp)
/* 0E74 */ or     $a0, $s0, $zero
/* 0E78 */ lw     $a1, 0x2C($sp)
/* 0E7C */ lbu    $t5, 0x0($t5)
/* 0E80 */ lui    $at, 0x4F80
/* 0E84 */ mtc1   $t5, $f8
/* 0E88 */ bgez   $t5, .LE9C
/* 0E8C */ cvt.s.w $f8, $f8
/* 0E90 */ mtc1   $at, $f10
/* 0E94 */ nop
/* 0E98 */ add.s  $f8, $f8, $f10
.LE9C:
/* 0E9C */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0EA0 */ mfc1   $a2, $f8
/* 0EA4 */ or     $a3, $zero, $zero
/* 0EA8 */ jalr   $t9
/* 0EAC */ nop
/* 0EB0 */ lw     $gp, 0x18($sp)
/* 0EB4 */ lw     $ra, 0x1C($sp)
/* 0EB8 */ lw     $s0, 0x14($sp)
/* 0EBC */ addiu  $sp, $sp, 0x38
/* 0EC0 */ jr     $ra
/* 0EC4 */ nop

# only copies three constants to its stack, no effect
glabel CRSnowClaw_emptyStub
/* 0EC8 */ lui    $gp, 0x0
/* 0ECC */ ori    $gp, $gp, 0x0
/* 0ED0 */ nop
/* 0ED4 */ addiu  $sp, $sp, -0x10
/* 0ED8 */ sw     $a0, 0x10($sp)
/* 0EDC */ sw     $a1, 0x14($sp)
/* 0EE0 */ lw     $t7, GOT_data($gp)
/* 0EE4 */ addiu  $t6, $sp, 0x4
/* 0EE8 */ addiu  $t7, $t7, %lo(data_8)
/* 0EEC */ lw     $at, 0x0($t7)
/* 0EF0 */ lw     $t0, 0x4($t7)
/* 0EF4 */ sw     $at, 0x0($t6)
/* 0EF8 */ lhu    $at, 0x8($t7)
/* 0EFC */ addiu  $sp, $sp, 0x10
/* 0F00 */ sw     $t0, 0x4($t6)
/* 0F04 */ jr     $ra
/* 0F08 */ sh     $at, 0x8($t6)
/* 0F0C */ nop

dll_rodata
ro_0:
    .asciz " Objlist is NULL"
    .balign 4
    .asciz " Not A Bike Riding Object "
    .balign 4
    .asciz " GETON GETON GETON \n "
    .balign 4
    .asciz " GETOFF LET A WOMAN \n "
    .balign 4
ro_60:
    .word 0x3DCCCCCD  # 0.1f
ro_64:
    .word 0x3C23D70A  # 0.01f
ro_68:
    .word 0x3DCCCCCD  # 0.1f
ro_6C:
    .word 0x459C4000  # 5000f
ro_70:
    .word 0x459C4000  # 5000f
jtbl_74:
    .gpword .LAAC
    .gpword .LA1C
    .gpword .L9C0
    .gpword .L9CC
    .gpword .L9F4
    .gpword .LADC
    .gpword .LB1C
ro_90:
    .word 0x3D4CCCCD  # 0.05f
ro_94:
    .word 0x3C23D70A  # 0.01f
ro_98:
    .word 0x447FC000  # 1023f
    .word 0x00000000

dll_data
data_0:
    .word 0x0497049C
    .word 0x0875049C
data_8:
    .word 0x00230069
    .word 0x00330064
    .word 0x001D0000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
