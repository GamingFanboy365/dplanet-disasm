# DLL 455 (id 0x80F6): CChightop (objects: CChightop)
# text 0x710, rodata 0x50, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CChightop_ctor
dll_dtor   CChightop_dtor
dll_export CChightop_setup  # 0
dll_export CChightop_control  # 1
dll_export CChightop_update  # 2
dll_export CChightop_print  # 3
dll_export CChightop_free  # 4
dll_export CChightop_getModelFlags  # 5
dll_export CChightop_getStateSize  # 6
dll_header_end

dll_got
got_import objFindTexture, 0x10
got_import objSetAnim, 0x14
got_import gDLL_amsfx, 0x18
got_import D_8008C958, 0x1C
got_import mathRnd, 0x20
got_import objGetPlayer, 0x24
got_import objLookUpdate, 0x28
got_import objBlinkEyes, 0x2C
got_import gDLL_animseq, 0x30
got_import objAdvanceAnim, 0x34
got_import objDrawModel, 0x38
got_func   CChightop_control, 0x3C
dll_gp_relocs
    .word CChightop_setup
    .word CChightop_control
    .word CChightop_print
    .word CChightop_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel CChightop_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CChightop_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CChightop_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lbu    $t6, 0x1A($a1)
/* 002C */ lw     $t2, GOT_text($gp)
/* 0030 */ lw     $v0, 0xB8($a0)
/* 0034 */ sll    $t7, $t6, 8
/* 0038 */ sh     $t7, 0x0($a0)
/* 003C */ lbu    $t8, 0x19($a1)
/* 0040 */ addiu  $t2, $t2, %lo(CChightop_seqCallback)
/* 0044 */ sll    $t9, $t8, 8
/* 0048 */ sh     $t9, 0x2($a0)
/* 004C */ lbu    $t0, 0x18($a1)
/* 0050 */ sw     $t2, 0xBC($a0)
/* 0054 */ sll    $t1, $t0, 8
/* 0058 */ sh     $t1, 0x4($a0)
/* 005C */ sb     $zero, 0x24($v0)
/* 0060 */ sb     $zero, 0x25($v0)
/* 0064 */ jr     $ra
/* 0068 */ nop

# export 1
glabel CChightop_control
/* 006C */ lui    $gp, 0x0
/* 0070 */ ori    $gp, $gp, 0x0
/* 0074 */ nop
/* 0078 */ addiu  $sp, $sp, -0x48
/* 007C */ sw     $s1, 0x2C($sp)
/* 0080 */ or     $s1, $a0, $zero
/* 0084 */ sw     $ra, 0x34($sp)
/* 0088 */ sw     $gp, 0x30($sp)
/* 008C */ sw     $s0, 0x28($sp)
/* 0090 */ lw     $t9, GOT_objFindTexture($gp)
/* 0094 */ lw     $s0, 0xB8($s1)
/* 0098 */ or     $a0, $s1, $zero
/* 009C */ addiu  $a1, $zero, 0x5
/* 00A0 */ jalr   $t9
/* 00A4 */ or     $a2, $zero, $zero
/* 00A8 */ lw     $gp, 0x30($sp)
/* 00AC */ sw     $v0, 0x3C($sp)
/* 00B0 */ or     $a0, $s1, $zero
/* 00B4 */ lw     $t9, GOT_objFindTexture($gp)
/* 00B8 */ addiu  $a1, $zero, 0x4
/* 00BC */ or     $a2, $zero, $zero
/* 00C0 */ jalr   $t9
/* 00C4 */ nop
/* 00C8 */ sw     $v0, 0x38($sp)
/* 00CC */ lbu    $v1, 0x24($s0)
/* 00D0 */ lw     $gp, 0x30($sp)
/* 00D4 */ addiu  $at, $zero, 0x1
/* 00D8 */ beql   $v1, $zero, .LF4
/* 00DC */ lbu    $t6, 0x25($s0)
/* 00E0 */ beql   $v1, $at, .L618
/* 00E4 */ lw     $ra, 0x34($sp)
/* 00E8 */ b      .L618
/* 00EC */ lw     $ra, 0x34($sp)
/* 00F0 */ lbu    $t6, 0x25($s0)
.LF4:
/* 00F4 */ sltiu  $at, $t6, 0x5
/* 00F8 */ beql   $at, $zero, .L5C0
/* 00FC */ lbu    $t2, 0xAF($s1)
/* 0100 */ lw     $at, GOT_ro($gp)
/* 0104 */ sll    $t6, $t6, 2
/* 0108 */ addu   $at, $at, $t6
/* 010C */ lw     $t6, %lo(jtbl_10)($at)
/* 0110 */ addu   $t6, $t6, $gp
/* 0114 */ jr     $t6
/* 0118 */ nop
.L11C:
/* 011C */ lw     $t7, 0x3C($sp)
/* 0120 */ addiu  $v0, $zero, 0x200
/* 0124 */ or     $a0, $s1, $zero
/* 0128 */ sw     $v0, 0x0($t7)
/* 012C */ lw     $t8, 0x38($sp)
/* 0130 */ addiu  $a1, $zero, 0x12
/* 0134 */ addiu  $a2, $zero, 0x0
/* 0138 */ sw     $v0, 0x0($t8)
/* 013C */ sb     $zero, 0x0($s0)
/* 0140 */ lw     $t9, GOT_objSetAnim($gp)
/* 0144 */ or     $a3, $zero, $zero
/* 0148 */ jalr   $t9
/* 014C */ nop
/* 0150 */ lw     $gp, 0x30($sp)
/* 0154 */ mtc1   $zero, $f6
/* 0158 */ addiu  $t9, $zero, 0x1
/* 015C */ lw     $at, GOT_ro($gp)
/* 0160 */ lwc1   $f4, %lo(ro_24)($at)
/* 0164 */ sb     $t9, 0x25($s0)
/* 0168 */ sb     $zero, 0x26($s0)
/* 016C */ swc1   $f6, 0x30($s0)
/* 0170 */ b      .L5BC
/* 0174 */ swc1   $f4, 0x2C($s0)
.L178:
/* 0178 */ lbu    $t0, 0xAF($s1)
/* 017C */ lw     $t2, 0x3C($sp)
/* 0180 */ andi   $t1, $t0, 0x4
/* 0184 */ beqz   $t1, .L20C
/* 0188 */ nop
/* 018C */ sw     $zero, 0x0($t2)
/* 0190 */ lw     $t3, 0x38($sp)
/* 0194 */ mtc1   $zero, $f8
/* 0198 */ or     $a0, $s1, $zero
/* 019C */ sw     $zero, 0x0($t3)
/* 01A0 */ swc1   $f8, 0x28($s0)
/* 01A4 */ lw     $t9, GOT_objSetAnim($gp)
/* 01A8 */ addiu  $a1, $zero, 0x10
/* 01AC */ addiu  $a2, $zero, 0x0
/* 01B0 */ jalr   $t9
/* 01B4 */ or     $a3, $zero, $zero
/* 01B8 */ lw     $gp, 0x30($sp)
/* 01BC */ addiu  $t4, $zero, 0x2
/* 01C0 */ or     $a0, $s1, $zero
/* 01C4 */ lw     $at, GOT_ro($gp)
/* 01C8 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 01CC */ addiu  $a1, $zero, 0x841
/* 01D0 */ lwc1   $f10, %lo(ro_28)($at)
/* 01D4 */ sb     $t4, 0x25($s0)
/* 01D8 */ addiu  $a2, $zero, 0x7F
/* 01DC */ swc1   $f10, 0x2C($s0)
/* 01E0 */ lw     $t5, 0x0($t5)
/* 01E4 */ sw     $zero, 0x18($sp)
/* 01E8 */ sw     $zero, 0x14($sp)
/* 01EC */ sw     $zero, 0x10($sp)
/* 01F0 */ lw     $t6, 0x0($t5)
/* 01F4 */ or     $a3, $zero, $zero
/* 01F8 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 01FC */ jalr   $t9
/* 0200 */ nop
/* 0204 */ b      .L2F4
/* 0208 */ lw     $gp, 0x30($sp)
.L20C:
/* 020C */ lw     $at, GOT_D_8008C958($gp)
/* 0210 */ lwc1   $f16, 0x30($s0)
/* 0214 */ mtc1   $zero, $f6
/* 0218 */ lwc1   $f18, 0x0($at)
/* 021C */ sub.s  $f4, $f16, $f18
/* 0220 */ swc1   $f4, 0x30($s0)
/* 0224 */ lwc1   $f8, 0x30($s0)
/* 0228 */ c.le.s $f8, $f6
/* 022C */ nop
/* 0230 */ bc1fl  .L5C0
/* 0234 */ lbu    $t2, 0xAF($s1)
/* 0238 */ lbu    $t7, 0x26($s0)
/* 023C */ addiu  $t8, $zero, 0x1
/* 0240 */ bnez   $t7, .L288
/* 0244 */ nop
/* 0248 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 024C */ sb     $t8, 0x26($s0)
/* 0250 */ sw     $zero, 0x18($sp)
/* 0254 */ lw     $t0, 0x0($t0)
/* 0258 */ sw     $zero, 0x14($sp)
/* 025C */ sw     $zero, 0x10($sp)
/* 0260 */ lw     $t1, 0x0($t0)
/* 0264 */ or     $a0, $s1, $zero
/* 0268 */ addiu  $a1, $zero, 0x83F
/* 026C */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0270 */ addiu  $a2, $zero, 0x7F
/* 0274 */ or     $a3, $zero, $zero
/* 0278 */ jalr   $t9
/* 027C */ nop
/* 0280 */ b      .L2C4
/* 0284 */ lw     $gp, 0x30($sp)
.L288:
/* 0288 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 028C */ sb     $zero, 0x26($s0)
/* 0290 */ sw     $zero, 0x18($sp)
/* 0294 */ lw     $t2, 0x0($t2)
/* 0298 */ sw     $zero, 0x14($sp)
/* 029C */ sw     $zero, 0x10($sp)
/* 02A0 */ lw     $t3, 0x0($t2)
/* 02A4 */ or     $a0, $s1, $zero
/* 02A8 */ addiu  $a1, $zero, 0x840
/* 02AC */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 02B0 */ addiu  $a2, $zero, 0x7F
/* 02B4 */ or     $a3, $zero, $zero
/* 02B8 */ jalr   $t9
/* 02BC */ nop
/* 02C0 */ lw     $gp, 0x30($sp)
.L2C4:
/* 02C4 */ lw     $t9, GOT_mathRnd($gp)
/* 02C8 */ addiu  $a0, $zero, 0x12C
/* 02CC */ addiu  $a1, $zero, 0x190
/* 02D0 */ jalr   $t9
/* 02D4 */ nop
/* 02D8 */ mtc1   $v0, $f16
/* 02DC */ lwc1   $f10, 0x30($s0)
/* 02E0 */ lw     $gp, 0x30($sp)
/* 02E4 */ cvt.s.w $f18, $f16
/* 02E8 */ add.s  $f4, $f10, $f18
/* 02EC */ b      .L5BC
/* 02F0 */ swc1   $f4, 0x30($s0)
.L2F4:
/* 02F4 */ lw     $at, GOT_ro($gp)
/* 02F8 */ lwc1   $f10, 0x2C($s0)
/* 02FC */ addiu  $t4, $zero, 0x1
/* 0300 */ lwc1   $f0, %lo(ro_2C)($at)
/* 0304 */ lw     $at, GOT_D_8008C958($gp)
/* 0308 */ or     $a0, $s1, $zero
/* 030C */ lwc1   $f6, 0x0($at)
/* 0310 */ lw     $at, GOT_ro($gp)
/* 0314 */ lwc1   $f8, %lo(ro_30)($at)
/* 0318 */ mul.s  $f16, $f6, $f8
/* 031C */ add.s  $f18, $f10, $f16
/* 0320 */ swc1   $f18, 0x2C($s0)
/* 0324 */ lwc1   $f4, 0x2C($s0)
/* 0328 */ c.lt.s $f0, $f4
/* 032C */ nop
/* 0330 */ bc1f   .L33C
/* 0334 */ nop
/* 0338 */ swc1   $f0, 0x2C($s0)
.L33C:
/* 033C */ lw     $at, GOT_ro($gp)
/* 0340 */ lwc1   $f8, 0x98($s1)
/* 0344 */ lwc1   $f6, %lo(ro_34)($at)
/* 0348 */ c.lt.s $f6, $f8
/* 034C */ nop
/* 0350 */ bc1fl  .L5C0
/* 0354 */ lbu    $t2, 0xAF($s1)
/* 0358 */ sb     $t4, 0x0($s0)
/* 035C */ lw     $t9, GOT_objSetAnim($gp)
/* 0360 */ addiu  $a1, $zero, 0x11
/* 0364 */ addiu  $a2, $zero, 0x0
/* 0368 */ jalr   $t9
/* 036C */ or     $a3, $zero, $zero
/* 0370 */ lw     $gp, 0x30($sp)
/* 0374 */ mtc1   $zero, $f16
/* 0378 */ addiu  $t5, $zero, 0x3
/* 037C */ lw     $at, GOT_ro($gp)
/* 0380 */ lwc1   $f10, %lo(ro_38)($at)
/* 0384 */ sb     $t5, 0x25($s0)
/* 0388 */ swc1   $f16, 0x30($s0)
/* 038C */ swc1   $f10, 0x2C($s0)
.L390:
/* 0390 */ lbu    $t6, 0xAF($s1)
/* 0394 */ or     $a0, $s1, $zero
/* 0398 */ andi   $t7, $t6, 0x4
/* 039C */ beqz   $t7, .L3B0
/* 03A0 */ nop
/* 03A4 */ mtc1   $zero, $f18
/* 03A8 */ b      .L3C4
/* 03AC */ swc1   $f18, 0x28($s0)
.L3B0:
/* 03B0 */ lw     $at, GOT_D_8008C958($gp)
/* 03B4 */ lwc1   $f4, 0x28($s0)
/* 03B8 */ lwc1   $f6, 0x0($at)
/* 03BC */ add.s  $f8, $f4, $f6
/* 03C0 */ swc1   $f8, 0x28($s0)
.L3C4:
/* 03C4 */ lui    $at, 0x4396
/* 03C8 */ mtc1   $at, $f16
/* 03CC */ lwc1   $f10, 0x28($s0)
/* 03D0 */ c.le.s $f16, $f10
/* 03D4 */ nop
/* 03D8 */ bc1fl  .L418
/* 03DC */ lb     $t0, 0x0($s0)
/* 03E0 */ sb     $zero, 0x0($s0)
/* 03E4 */ lw     $t9, GOT_objSetAnim($gp)
/* 03E8 */ addiu  $a1, $zero, 0x10
/* 03EC */ lui    $a2, 0x3F80
/* 03F0 */ jalr   $t9
/* 03F4 */ or     $a3, $zero, $zero
/* 03F8 */ lw     $gp, 0x30($sp)
/* 03FC */ addiu  $t8, $zero, 0x4
/* 0400 */ lw     $at, GOT_ro($gp)
/* 0404 */ lwc1   $f18, %lo(ro_3C)($at)
/* 0408 */ sb     $t8, 0x25($s0)
/* 040C */ b      .L4F0
/* 0410 */ swc1   $f18, 0x2C($s0)
/* 0414 */ lb     $t0, 0x0($s0)
.L418:
/* 0418 */ beqz   $t0, .L448
/* 041C */ nop
/* 0420 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0424 */ jalr   $t9
/* 0428 */ nop
/* 042C */ lwc1   $f4, 0xC($v0)
/* 0430 */ lw     $gp, 0x30($sp)
/* 0434 */ swc1   $f4, 0x4($s0)
/* 0438 */ lwc1   $f6, 0x10($v0)
/* 043C */ swc1   $f6, 0x8($s0)
/* 0440 */ lwc1   $f8, 0x14($v0)
/* 0444 */ swc1   $f8, 0xC($s0)
.L448:
/* 0448 */ lw     $t9, GOT_objLookUpdate($gp)
/* 044C */ or     $a0, $s1, $zero
/* 0450 */ or     $a1, $s0, $zero
/* 0454 */ jalr   $t9
/* 0458 */ addiu  $a2, $zero, 0x0
/* 045C */ lw     $gp, 0x30($sp)
/* 0460 */ or     $a0, $s1, $zero
/* 0464 */ or     $a1, $s0, $zero
/* 0468 */ lw     $t9, GOT_objBlinkEyes($gp)
/* 046C */ jalr   $t9
/* 0470 */ nop
/* 0474 */ lw     $gp, 0x30($sp)
/* 0478 */ lwc1   $f10, 0x30($s0)
/* 047C */ mtc1   $zero, $f4
/* 0480 */ lw     $at, GOT_D_8008C958($gp)
/* 0484 */ lwc1   $f16, 0x0($at)
/* 0488 */ lui    $at, 0x4316
/* 048C */ sub.s  $f18, $f10, $f16
/* 0490 */ swc1   $f18, 0x30($s0)
/* 0494 */ lwc1   $f0, 0x30($s0)
/* 0498 */ c.le.s $f0, $f4
/* 049C */ nop
/* 04A0 */ bc1fl  .L5C0
/* 04A4 */ lbu    $t2, 0xAF($s1)
/* 04A8 */ mtc1   $at, $f6
/* 04AC */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 04B0 */ or     $a0, $s1, $zero
/* 04B4 */ add.s  $f8, $f0, $f6
/* 04B8 */ addiu  $a1, $zero, 0x842
/* 04BC */ addiu  $a2, $zero, 0x7F
/* 04C0 */ or     $a3, $zero, $zero
/* 04C4 */ swc1   $f8, 0x30($s0)
/* 04C8 */ lw     $t1, 0x0($t1)
/* 04CC */ sw     $zero, 0x18($sp)
/* 04D0 */ sw     $zero, 0x14($sp)
/* 04D4 */ sw     $zero, 0x10($sp)
/* 04D8 */ lw     $t2, 0x0($t1)
/* 04DC */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 04E0 */ jalr   $t9
/* 04E4 */ nop
/* 04E8 */ b      .L5BC
/* 04EC */ lw     $gp, 0x30($sp)
.L4F0:
/* 04F0 */ lbu    $t3, 0xAF($s1)
/* 04F4 */ lw     $t5, 0x3C($sp)
/* 04F8 */ andi   $t4, $t3, 0x4
/* 04FC */ beqz   $t4, .L524
/* 0500 */ nop
/* 0504 */ sw     $zero, 0x0($t5)
/* 0508 */ lw     $t6, 0x38($sp)
/* 050C */ mtc1   $zero, $f10
/* 0510 */ addiu  $t7, $zero, 0x2
/* 0514 */ sw     $zero, 0x0($t6)
/* 0518 */ sb     $t7, 0x25($s0)
/* 051C */ b      .L58C
/* 0520 */ swc1   $f10, 0x28($s0)
.L524:
/* 0524 */ lw     $at, GOT_ro($gp)
/* 0528 */ lwc1   $f16, 0x98($s1)
/* 052C */ lw     $t8, 0x3C($sp)
/* 0530 */ lwc1   $f18, %lo(ro_40)($at)
/* 0534 */ c.lt.s $f16, $f18
/* 0538 */ nop
/* 053C */ bc1f   .L58C
/* 0540 */ addiu  $v0, $zero, 0x200
/* 0544 */ sw     $v0, 0x0($t8)
/* 0548 */ lw     $t0, 0x38($sp)
/* 054C */ addiu  $t1, $zero, 0x1
/* 0550 */ or     $a0, $s1, $zero
/* 0554 */ sw     $v0, 0x0($t0)
/* 0558 */ sb     $t1, 0x25($s0)
/* 055C */ lw     $t9, GOT_objSetAnim($gp)
/* 0560 */ addiu  $a1, $zero, 0x12
/* 0564 */ addiu  $a2, $zero, 0x0
/* 0568 */ jalr   $t9
/* 056C */ or     $a3, $zero, $zero
/* 0570 */ lw     $gp, 0x30($sp)
/* 0574 */ mtc1   $zero, $f6
/* 0578 */ lw     $at, GOT_ro($gp)
/* 057C */ lwc1   $f4, %lo(ro_44)($at)
/* 0580 */ sb     $zero, 0x26($s0)
/* 0584 */ swc1   $f6, 0x30($s0)
/* 0588 */ swc1   $f4, 0x2C($s0)
.L58C:
/* 058C */ lw     $t9, GOT_objLookUpdate($gp)
/* 0590 */ or     $a0, $s1, $zero
/* 0594 */ or     $a1, $s0, $zero
/* 0598 */ jalr   $t9
/* 059C */ addiu  $a2, $zero, 0x0
/* 05A0 */ lw     $gp, 0x30($sp)
/* 05A4 */ or     $a0, $s1, $zero
/* 05A8 */ or     $a1, $s0, $zero
/* 05AC */ lw     $t9, GOT_objBlinkEyes($gp)
/* 05B0 */ jalr   $t9
/* 05B4 */ nop
/* 05B8 */ lw     $gp, 0x30($sp)
.L5BC:
/* 05BC */ lbu    $t2, 0xAF($s1)
.L5C0:
/* 05C0 */ andi   $t9, $t2, 0x1
/* 05C4 */ beqz   $t9, .L5F4
/* 05C8 */ nop
/* 05CC */ lw     $t3, GOT_gDLL_animseq($gp)
/* 05D0 */ or     $a0, $zero, $zero
/* 05D4 */ or     $a1, $s1, $zero
/* 05D8 */ lw     $t3, 0x0($t3)
/* 05DC */ addiu  $a2, $zero, -0x1
/* 05E0 */ lw     $t4, 0x0($t3)
/* 05E4 */ lw     $t9, 0x48($t4)  # gDLL_animseq[17]
/* 05E8 */ jalr   $t9
/* 05EC */ nop
/* 05F0 */ lw     $gp, 0x30($sp)
.L5F4:
/* 05F4 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 05F8 */ lw     $a2, GOT_D_8008C958($gp)
/* 05FC */ or     $a0, $s1, $zero
/* 0600 */ lw     $a1, 0x2C($s0)
/* 0604 */ or     $a3, $zero, $zero
/* 0608 */ jalr   $t9
/* 060C */ lw     $a2, 0x0($a2)
/* 0610 */ lw     $gp, 0x30($sp)
/* 0614 */ lw     $ra, 0x34($sp)
.L618:
/* 0618 */ lw     $s0, 0x28($sp)
/* 061C */ lw     $s1, 0x2C($sp)
/* 0620 */ jr     $ra
/* 0624 */ addiu  $sp, $sp, 0x48

# export 2
glabel CChightop_update
/* 0628 */ sw     $a0, 0x0($sp)
/* 062C */ jr     $ra
/* 0630 */ nop

# export 3
glabel CChightop_print
/* 0634 */ lui    $gp, 0x0
/* 0638 */ ori    $gp, $gp, 0x0
/* 063C */ nop
/* 0640 */ addiu  $sp, $sp, -0x28
/* 0644 */ sw     $ra, 0x24($sp)
/* 0648 */ sw     $gp, 0x20($sp)
/* 064C */ lb     $t6, 0x3F($sp)
/* 0650 */ lw     $t7, 0x38($sp)
/* 0654 */ lui    $at, 0x3F80
/* 0658 */ beql   $t6, $zero, .L67C
/* 065C */ lw     $ra, 0x24($sp)
/* 0660 */ lw     $t9, GOT_objDrawModel($gp)
/* 0664 */ mtc1   $at, $f18
/* 0668 */ sw     $t7, 0x10($sp)
/* 066C */ jalr   $t9
/* 0670 */ swc1   $f18, 0x14($sp)
/* 0674 */ lw     $gp, 0x20($sp)
/* 0678 */ lw     $ra, 0x24($sp)
.L67C:
/* 067C */ addiu  $sp, $sp, 0x28
/* 0680 */ jr     $ra
/* 0684 */ nop

# export 4
glabel CChightop_free
/* 0688 */ sw     $a0, 0x0($sp)
/* 068C */ sw     $a1, 0x4($sp)
/* 0690 */ jr     $ra
/* 0694 */ nop

# export 5
glabel CChightop_getModelFlags
/* 0698 */ sw     $a0, 0x0($sp)
/* 069C */ or     $v0, $zero, $zero
/* 06A0 */ jr     $ra
/* 06A4 */ nop

# export 6
glabel CChightop_getStateSize
/* 06A8 */ sw     $a0, 0x0($sp)
/* 06AC */ sw     $a1, 0x4($sp)
/* 06B0 */ addiu  $v0, $zero, 0x34
/* 06B4 */ jr     $ra
/* 06B8 */ nop

# Runs the normal control during sequences.
glabel CChightop_seqCallback
/* 06BC */ lui    $gp, 0x0
/* 06C0 */ ori    $gp, $gp, 0x0
/* 06C4 */ nop
/* 06C8 */ addiu  $sp, $sp, -0x20
/* 06CC */ sw     $ra, 0x1C($sp)
/* 06D0 */ sw     $gp, 0x18($sp)
/* 06D4 */ sw     $a1, 0x24($sp)
/* 06D8 */ sw     $a2, 0x28($sp)
/* 06DC */ sw     $a3, 0x2C($sp)
/* 06E0 */ lw     $t9, GOT_CChightop_control($gp)
/* 06E4 */ jalr   $t9
/* 06E8 */ nop
/* 06EC */ lw     $gp, 0x18($sp)
/* 06F0 */ or     $v0, $zero, $zero
/* 06F4 */ lw     $ra, 0x1C($sp)
/* 06F8 */ addiu  $sp, $sp, 0x20
/* 06FC */ jr     $ra
/* 0700 */ nop
/* 0704 */ nop
/* 0708 */ nop
/* 070C */ nop

dll_rodata
ro_0:
    .asciz "trying to yawn\n"
    .balign 4
jtbl_10:
    .gpword .L11C
    .gpword .L178
    .gpword .L2F4
    .gpword .L390
    .gpword .L4F0
ro_24:
    .word 0x3A83126F  # 0.001f
ro_28:
    .word 0x3BA3D70A  # 0.005f
ro_2C:
    .word 0x3BA3D70A  # 0.005f
ro_30:
    .word 0x3951B717  # 0.0002f
ro_34:
    .word 0x3F733333  # 0.95f
ro_38:
    .word 0x3BA3D70A  # 0.005f
ro_3C:
    .word 0xBB83126F  # -0.004f
ro_40:
    .word 0x3D4CCCCD  # 0.05f
ro_44:
    .word 0x3A83126F  # 0.001f
    .word 0x00000000
    .word 0x00000000
