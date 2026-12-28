# DLL 402 (id 0x80C1): CFChuckObj1 (objects: CFChuckObj1, CFChuckObj2)
# text 0xB10, rodata 0x90, data 0x100, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   CFChuckObj1_ctor
dll_dtor   CFChuckObj1_dtor
dll_export CFChuckObj1_setup  # 0
dll_export CFChuckObj1_control  # 1
dll_export CFChuckObj1_update  # 2
dll_export CFChuckObj1_print  # 3
dll_export CFChuckObj1_free  # 4
dll_export CFChuckObj1_getModelFlags  # 5
dll_export CFChuckObj1_getStateSize  # 6
dll_header_end

dll_got
got_import objAddToGroup, 0x10
got_import objAllocMessages, 0x14
got_import dllLoad, 0x18
got_import menuSet, 0x1C
got_import objPopMessage, 0x20
got_import D_8008CA24, 0x24
got_import gDLL_amsfx, 0x28
got_import objRemoveFromGroup, 0x2C
got_import objSetAttack, 0x30
got_import sinCosF_B, 0x34
got_import sinCosF_A, 0x38
got_import D_8008C950, 0x3C
got_import D_8008C958, 0x40
got_import hitLinesMove, 0x44
got_import objGetHit, 0x48
got_import objDrawModel, 0x4C
got_import func_80014A80, 0x50
got_import gDLL_expgfx, 0x54
dll_gp_relocs
    .word CFChuckObj1_setup
    .word CFChuckObj1_control
    .word CFChuckObj1_update
    .word CFChuckObj1_print
    .word CFChuckObj1_free
    .word CFChuckObj1_destroy
dll_data_relocs
dll_got_end

dll_text

glabel CFChuckObj1_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFChuckObj1_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFChuckObj1_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s1, 0x1C($sp)
/* 002C */ sw     $a2, 0x30($sp)
/* 0030 */ or     $a2, $a0, $zero
/* 0034 */ or     $s1, $a1, $zero
/* 0038 */ sw     $ra, 0x24($sp)
/* 003C */ sw     $gp, 0x20($sp)
/* 0040 */ sw     $s0, 0x18($sp)
/* 0044 */ sw     $a0, 0x28($sp)
/* 0048 */ lw     $t9, GOT_objAddToGroup($gp)
/* 004C */ lw     $s0, 0xB8($a2)
/* 0050 */ sw     $a2, 0x28($sp)
/* 0054 */ or     $a0, $a2, $zero
/* 0058 */ jalr   $t9
/* 005C */ addiu  $a1, $zero, 0x24
/* 0060 */ lw     $gp, 0x20($sp)
/* 0064 */ lw     $a0, 0x28($sp)
/* 0068 */ addiu  $a1, $zero, 0x5
/* 006C */ lw     $t9, GOT_objAllocMessages($gp)
/* 0070 */ jalr   $t9
/* 0074 */ nop
/* 0078 */ lw     $gp, 0x20($sp)
/* 007C */ lw     $a2, 0x28($sp)
/* 0080 */ sb     $zero, 0x16($s0)
/* 0084 */ lh     $t6, 0x1C($s1)
/* 0088 */ lwc1   $f4, 0x10($a2)
/* 008C */ addiu  $a0, $zero, 0x1003
/* 0090 */ mtc1   $t6, $f6
/* 0094 */ addiu  $a1, $zero, 0x1
/* 0098 */ cvt.s.w $f8, $f6
/* 009C */ sub.s  $f10, $f4, $f8
/* 00A0 */ swc1   $f10, 0xC($s0)
/* 00A4 */ lb     $t7, 0x18($s1)
/* 00A8 */ sll    $t8, $t7, 8
/* 00AC */ sh     $t8, 0x0($a2)
/* 00B0 */ lw     $t9, GOT_dllLoad($gp)
/* 00B4 */ jalr   $t9
/* 00B8 */ nop
/* 00BC */ lw     $gp, 0x20($sp)
/* 00C0 */ sll    $t9, $zero, 2
/* 00C4 */ addiu  $a2, $zero, -0x2
/* 00C8 */ lw     $a3, GOT_data($gp)
/* 00CC */ lw     $at, GOT_data($gp)
/* 00D0 */ or     $a1, $zero, $zero
/* 00D4 */ addiu  $a3, $a3, %lo(data_4)
/* 00D8 */ addu   $t1, $a3, $t9
/* 00DC */ sw     $v0, %lo(data_0)($at)
/* 00E0 */ lw     $t2, 0x0($t1)
/* 00E4 */ beq    $a2, $t2, .L128
/* 00E8 */ nop
/* 00EC */ lw     $v1, GOT_data($gp)
/* 00F0 */ addiu  $t0, $zero, 0x3
/* 00F4 */ addiu  $v1, $v1, %lo(data_4)
/* 00F8 */ lw     $t3, 0x14($s1)
.LFC:
/* 00FC */ lw     $t4, 0x0($v1)
/* 0100 */ addiu  $v0, $a1, 0x1
/* 0104 */ sll    $t5, $v0, 2
/* 0108 */ bne    $t3, $t4, .L114
/* 010C */ addu   $t6, $a3, $t5
/* 0110 */ sb     $t0, 0x16($s0)
.L114:
/* 0114 */ lw     $t7, 0x0($t6)
/* 0118 */ or     $a1, $v0, $zero
/* 011C */ addiu  $v1, $v1, 0x4
/* 0120 */ bnel   $a2, $t7, .LFC
/* 0124 */ lw     $t3, 0x14($s1)
.L128:
/* 0128 */ lw     $t9, GOT_menuSet($gp)
/* 012C */ addiu  $a0, $zero, 0x37
/* 0130 */ jalr   $t9
/* 0134 */ nop
/* 0138 */ lw     $gp, 0x20($sp)
/* 013C */ lw     $ra, 0x24($sp)
/* 0140 */ lw     $s0, 0x18($sp)
/* 0144 */ lw     $s1, 0x1C($sp)
/* 0148 */ jr     $ra
/* 014C */ addiu  $sp, $sp, 0x28

# export 1
glabel CFChuckObj1_control
/* 0150 */ lui    $gp, 0x0
/* 0154 */ ori    $gp, $gp, 0x0
/* 0158 */ nop
/* 015C */ addiu  $sp, $sp, -0x88
/* 0160 */ sw     $s0, 0x3C($sp)
/* 0164 */ or     $s0, $a0, $zero
/* 0168 */ sw     $ra, 0x4C($sp)
/* 016C */ sw     $gp, 0x48($sp)
/* 0170 */ sw     $s2, 0x44($sp)
/* 0174 */ sw     $s1, 0x40($sp)
/* 0178 */ sdc1   $f22, 0x30($sp)
/* 017C */ sdc1   $f20, 0x28($sp)
/* 0180 */ lw     $s2, 0xB8($s0)
/* 0184 */ lw     $t6, 0x4C($s0)
/* 0188 */ sw     $zero, 0x78($sp)
/* 018C */ or     $s1, $zero, $zero
/* 0190 */ sw     $t6, 0x7C($sp)
/* 0194 */ lbu    $v0, 0x16($s2)
/* 0198 */ addiu  $at, $zero, 0x1
/* 019C */ or     $a0, $s0, $zero
/* 01A0 */ beqz   $v0, .L1CC
/* 01A4 */ nop
/* 01A8 */ beq    $v0, $at, .L378
/* 01AC */ addiu  $v1, $zero, 0x10
/* 01B0 */ addiu  $at, $zero, 0x2
/* 01B4 */ beq    $v0, $at, .L624
/* 01B8 */ addiu  $at, $zero, 0x3
/* 01BC */ beql   $v0, $at, .L7E0
/* 01C0 */ lw     $v0, 0x54($s0)
/* 01C4 */ b      .L7F0
/* 01C8 */ lw     $ra, 0x4C($sp)
.L1CC:
/* 01CC */ lw     $t9, GOT_objPopMessage($gp)
/* 01D0 */ addiu  $a1, $sp, 0x74
/* 01D4 */ addiu  $a2, $sp, 0x84
/* 01D8 */ jalr   $t9
/* 01DC */ addiu  $a3, $sp, 0x78
/* 01E0 */ beqz   $v0, .L7EC
/* 01E4 */ lw     $gp, 0x48($sp)
/* 01E8 */ lui    $at, 0x4080
/* 01EC */ mtc1   $at, $f22
/* 01F0 */ lui    $at, 0x3F00
/* 01F4 */ mtc1   $at, $f20
/* 01F8 */ nop
.L1FC:
/* 01FC */ lw     $t7, 0x74($sp)
/* 0200 */ addiu  $at, $zero, 0x11
/* 0204 */ lw     $t9, 0x78($sp)
/* 0208 */ bne    $t7, $at, .L350
/* 020C */ nop
/* 0210 */ mtc1   $t9, $f4
/* 0214 */ ori    $t8, $s1, 0x32
/* 0218 */ or     $s1, $t8, $zero
/* 021C */ bgez   $t9, .L234
/* 0220 */ cvt.s.w $f6, $f4
/* 0224 */ lui    $at, 0x4F80
/* 0228 */ mtc1   $at, $f8
/* 022C */ nop
/* 0230 */ add.s  $f6, $f6, $f8
.L234:
/* 0234 */ lui    $at, 0x4170
/* 0238 */ mtc1   $at, $f10
/* 023C */ nop
/* 0240 */ div.s  $f0, $f6, $f10
/* 0244 */ c.lt.s $f0, $f20
/* 0248 */ nop
/* 024C */ bc1fl  .L260
/* 0250 */ c.lt.s $f22, $f0
/* 0254 */ b      .L27C
/* 0258 */ mov.s  $f0, $f20
/* 025C */ c.lt.s $f22, $f0
.L260:
/* 0260 */ nop
/* 0264 */ bc1fl  .L278
/* 0268 */ mov.s  $f2, $f0
/* 026C */ b      .L278
/* 0270 */ mov.s  $f2, $f22
/* 0274 */ mov.s  $f2, $f0
.L278:
/* 0278 */ mov.s  $f0, $f2
.L27C:
/* 027C */ lw     $t0, GOT_D_8008CA24($gp)
/* 0280 */ sw     $s1, 0x10($sp)
/* 0284 */ sw     $s2, 0x14($sp)
/* 0288 */ lw     $t0, 0x8($t0)
/* 028C */ lw     $a1, 0x84($sp)
/* 0290 */ mfc1   $a2, $f0
/* 0294 */ lw     $t1, 0x0($t0)
/* 0298 */ lui    $a3, 0x3E99
/* 029C */ ori    $a3, $a3, 0x999A
/* 02A0 */ lw     $t9, 0x4($t1)
/* 02A4 */ or     $a0, $s0, $zero
/* 02A8 */ addiu  $a1, $a1, 0xC
/* 02AC */ jalr   $t9
/* 02B0 */ nop
/* 02B4 */ beqz   $v0, .L350
/* 02B8 */ lw     $gp, 0x48($sp)
/* 02BC */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 02C0 */ sw     $zero, 0x10($sp)
/* 02C4 */ sw     $zero, 0x14($sp)
/* 02C8 */ lw     $t2, 0x0($t2)
/* 02CC */ sw     $zero, 0x18($sp)
/* 02D0 */ or     $a0, $s0, $zero
/* 02D4 */ lw     $t3, 0x0($t2)
/* 02D8 */ addiu  $a1, $zero, 0xB26
/* 02DC */ addiu  $a2, $zero, 0x7F
/* 02E0 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 02E4 */ or     $a3, $zero, $zero
/* 02E8 */ jalr   $t9
/* 02EC */ nop
/* 02F0 */ lw     $gp, 0x48($sp)
/* 02F4 */ or     $a0, $s0, $zero
/* 02F8 */ addiu  $a1, $zero, 0x24
/* 02FC */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 0300 */ jalr   $t9
/* 0304 */ nop
/* 0308 */ lw     $gp, 0x48($sp)
/* 030C */ addiu  $t4, $zero, 0x1
/* 0310 */ sb     $t4, 0x16($s2)
/* 0314 */ lw     $v0, 0x54($s0)
/* 0318 */ or     $a0, $s0, $zero
/* 031C */ addiu  $a1, $zero, 0x12
/* 0320 */ lh     $t5, 0x58($v0)
/* 0324 */ addiu  $a2, $zero, 0x1
/* 0328 */ addiu  $a3, $zero, 0x10
/* 032C */ ori    $t6, $t5, 0x40
/* 0330 */ sh     $t6, 0x58($v0)
/* 0334 */ lw     $t9, GOT_objSetAttack($gp)
/* 0338 */ jalr   $t9
/* 033C */ nop
/* 0340 */ lh     $t7, 0x2($s0)
/* 0344 */ lw     $gp, 0x48($sp)
/* 0348 */ sh     $t7, 0x14($s2)
/* 034C */ sh     $zero, 0x2($s0)
.L350:
/* 0350 */ lw     $t9, GOT_objPopMessage($gp)
/* 0354 */ or     $a0, $s0, $zero
/* 0358 */ addiu  $a1, $sp, 0x74
/* 035C */ addiu  $a2, $sp, 0x84
/* 0360 */ jalr   $t9
/* 0364 */ addiu  $a3, $sp, 0x78
/* 0368 */ bnez   $v0, .L1FC
/* 036C */ lw     $gp, 0x48($sp)
/* 0370 */ b      .L7F0
/* 0374 */ lw     $ra, 0x4C($sp)
.L378:
/* 0378 */ lwc1   $f16, 0xC($s0)
/* 037C */ lwc1   $f18, 0x10($s0)
/* 0380 */ lwc1   $f4, 0x14($s0)
/* 0384 */ lw     $t8, 0x54($s0)
/* 0388 */ swc1   $f16, 0x80($s0)
/* 038C */ swc1   $f18, 0x84($s0)
/* 0390 */ swc1   $f4, 0x88($s0)
/* 0394 */ sw     $v1, 0x44($t8)
/* 0398 */ lw     $t0, 0x54($s0)
/* 039C */ sw     $v1, 0x40($t0)
/* 03A0 */ lw     $v0, 0x54($s0)
/* 03A4 */ lh     $t1, 0x58($v0)
/* 03A8 */ ori    $t2, $t1, 0x1
/* 03AC */ sh     $t2, 0x58($v0)
/* 03B0 */ lw     $t9, GOT_sinCosF_B($gp)
/* 03B4 */ lh     $a0, 0x2($s0)
/* 03B8 */ jalr   $t9
/* 03BC */ nop
/* 03C0 */ lw     $gp, 0x48($sp)
/* 03C4 */ lui    $at, 0x420C
/* 03C8 */ mtc1   $at, $f8
/* 03CC */ lw     $t9, GOT_sinCosF_A($gp)
/* 03D0 */ lh     $a0, 0x2($s0)
/* 03D4 */ mul.s  $f20, $f0, $f8
/* 03D8 */ jalr   $t9
/* 03DC */ nop
/* 03E0 */ lui    $at, 0x41A0
/* 03E4 */ mtc1   $at, $f10
/* 03E8 */ neg.s  $f6, $f0
/* 03EC */ lw     $gp, 0x48($sp)
/* 03F0 */ mul.s  $f2, $f6, $f10
/* 03F4 */ c.lt.s $f2, $f20
/* 03F8 */ nop
/* 03FC */ bc1fl  .L410
/* 0400 */ mov.s  $f22, $f20
/* 0404 */ b      .L410
/* 0408 */ mov.s  $f22, $f2
/* 040C */ mov.s  $f22, $f20
.L410:
/* 0410 */ mtc1   $zero, $f20
/* 0414 */ nop
/* 0418 */ c.lt.s $f20, $f22
/* 041C */ nop
/* 0420 */ bc1fl  .L430
/* 0424 */ lwc1   $f16, 0x10($s0)
/* 0428 */ mov.s  $f22, $f20
/* 042C */ lwc1   $f16, 0x10($s0)
.L430:
/* 0430 */ lwc1   $f0, 0xC($s2)
/* 0434 */ add.s  $f18, $f16, $f22
/* 0438 */ c.le.s $f18, $f0
/* 043C */ nop
/* 0440 */ bc1f   .L53C
/* 0444 */ nop
/* 0448 */ sub.s  $f4, $f0, $f22
/* 044C */ lw     $at, GOT_ro($gp)
/* 0450 */ mtc1   $zero, $f18
/* 0454 */ swc1   $f4, 0x10($s0)
/* 0458 */ lwc1   $f8, 0x4($s2)
/* 045C */ lwc1   $f10, %lo(ro_70)($at)
/* 0460 */ neg.s  $f6, $f8
/* 0464 */ mul.s  $f16, $f6, $f10
/* 0468 */ swc1   $f16, 0x4($s2)
/* 046C */ lwc1   $f12, 0x4($s2)
/* 0470 */ c.le.s $f18, $f12
/* 0474 */ nop
/* 0478 */ bc1fl  .L48C
/* 047C */ neg.s  $f2, $f12
/* 0480 */ b      .L48C
/* 0484 */ mov.s  $f2, $f12
/* 0488 */ neg.s  $f2, $f12
.L48C:
/* 048C */ lw     $at, GOT_ro($gp)
/* 0490 */ lwc1   $f4, %lo(ro_74)($at)
/* 0494 */ c.lt.s $f4, $f2
/* 0498 */ nop
/* 049C */ bc1fl  .L4E4
/* 04A0 */ mtc1   $zero, $f8
/* 04A4 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 04A8 */ sw     $zero, 0x10($sp)
/* 04AC */ sw     $zero, 0x14($sp)
/* 04B0 */ lw     $t3, 0x0($t3)
/* 04B4 */ sw     $zero, 0x18($sp)
/* 04B8 */ or     $a0, $s0, $zero
/* 04BC */ lw     $t9, 0x0($t3)
/* 04C0 */ addiu  $a1, $zero, 0xB28
/* 04C4 */ addiu  $a2, $zero, 0x7F
/* 04C8 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 04CC */ or     $a3, $zero, $zero
/* 04D0 */ jalr   $t9
/* 04D4 */ nop
/* 04D8 */ lw     $gp, 0x48($sp)
/* 04DC */ lwc1   $f12, 0x4($s2)
/* 04E0 */ mtc1   $zero, $f8
.L4E4:
/* 04E4 */ nop
/* 04E8 */ c.le.s $f8, $f12
/* 04EC */ nop
/* 04F0 */ bc1fl  .L504
/* 04F4 */ neg.s  $f2, $f12
/* 04F8 */ b      .L504
/* 04FC */ mov.s  $f2, $f12
/* 0500 */ neg.s  $f2, $f12
.L504:
/* 0504 */ lw     $at, GOT_ro($gp)
/* 0508 */ lwc1   $f6, %lo(ro_78)($at)
/* 050C */ c.lt.s $f2, $f6
/* 0510 */ nop
/* 0514 */ bc1f   .L550
/* 0518 */ nop
/* 051C */ lbu    $t4, 0xAF($s0)
/* 0520 */ ori    $t5, $t4, 0x8
/* 0524 */ sb     $t5, 0xAF($s0)
/* 0528 */ lwc1   $f10, 0xC($s2)
/* 052C */ swc1   $f20, 0x4($s2)
/* 0530 */ sub.s  $f16, $f10, $f22
/* 0534 */ b      .L550
/* 0538 */ swc1   $f16, 0x10($s0)
.L53C:
/* 053C */ lw     $at, GOT_ro($gp)
/* 0540 */ lwc1   $f18, 0x4($s2)
/* 0544 */ lwc1   $f4, %lo(ro_7C)($at)
/* 0548 */ add.s  $f8, $f18, $f4
/* 054C */ swc1   $f8, 0x4($s2)
.L550:
/* 0550 */ lw     $v1, GOT_D_8008C958($gp)
/* 0554 */ lwc1   $f6, 0x0($s2)
/* 0558 */ lwc1   $f18, 0xC($s0)
/* 055C */ lwc1   $f10, 0x0($v1)
/* 0560 */ lw     $v0, GOT_D_8008C950($gp)
/* 0564 */ lh     $t0, 0x2($s0)
/* 0568 */ mul.s  $f16, $f6, $f10
/* 056C */ addiu  $t9, $zero, 0xFF
/* 0570 */ addiu  $t2, $zero, 0x4
/* 0574 */ addiu  $t3, $zero, -0x1
/* 0578 */ addiu  $a0, $s0, 0x80
/* 057C */ addiu  $a1, $s0, 0xC
/* 0580 */ lui    $a2, 0x40C0
/* 0584 */ add.s  $f4, $f18, $f16
/* 0588 */ lwc1   $f18, 0x10($s0)
/* 058C */ addiu  $a3, $zero, 0x1
/* 0590 */ swc1   $f4, 0xC($s0)
/* 0594 */ lwc1   $f8, 0x4($s2)
/* 0598 */ lwc1   $f6, 0x0($v1)
/* 059C */ mul.s  $f10, $f8, $f6
/* 05A0 */ add.s  $f16, $f18, $f10
/* 05A4 */ lwc1   $f18, 0x14($s0)
/* 05A8 */ swc1   $f16, 0x10($s0)
/* 05AC */ lwc1   $f4, 0x8($s2)
/* 05B0 */ lwc1   $f8, 0x0($v1)
/* 05B4 */ mul.s  $f6, $f4, $f8
/* 05B8 */ add.s  $f10, $f18, $f6
/* 05BC */ swc1   $f10, 0x14($s0)
/* 05C0 */ lh     $t7, 0x14($s2)
/* 05C4 */ lbu    $t6, 0x0($v0)
/* 05C8 */ multu  $t6, $t7
/* 05CC */ mflo   $t8
/* 05D0 */ addu   $t1, $t0, $t8
/* 05D4 */ sh     $t1, 0x2($s0)
/* 05D8 */ sw     $t9, 0x20($sp)
/* 05DC */ lw     $t9, GOT_hitLinesMove($gp)
/* 05E0 */ sw     $zero, 0x24($sp)
/* 05E4 */ sw     $t3, 0x1C($sp)
/* 05E8 */ sw     $t2, 0x18($sp)
/* 05EC */ sw     $s0, 0x14($sp)
/* 05F0 */ jalr   $t9
/* 05F4 */ sw     $zero, 0x10($sp)
/* 05F8 */ beqz   $v0, .L7EC
/* 05FC */ lw     $gp, 0x48($sp)
/* 0600 */ lw     $t9, GOT_text($gp)
/* 0604 */ lw     $t4, 0x7C($sp)
/* 0608 */ or     $a0, $s0, $zero
/* 060C */ addiu  $t9, $t9, %lo(CFChuckObj1_destroy)
/* 0610 */ or     $a1, $s2, $zero
/* 0614 */ jalr   $t9
/* 0618 */ lh     $a2, 0x1A($t4)
/* 061C */ b      .L7EC
/* 0620 */ lw     $gp, 0x48($sp)
.L624:
/* 0624 */ lw     $v0, GOT_D_8008C950($gp)
/* 0628 */ lw     $at, GOT_ro($gp)
/* 062C */ lbu    $t5, 0x0($v0)
/* 0630 */ lwc1   $f16, %lo(ro_80)($at)
/* 0634 */ lui    $at, 0x4F80
/* 0638 */ mtc1   $t5, $f4
/* 063C */ bgez   $t5, .L650
/* 0640 */ cvt.s.w $f8, $f4
/* 0644 */ mtc1   $at, $f18
/* 0648 */ nop
/* 064C */ add.s  $f8, $f8, $f18
.L650:
/* 0650 */ mul.s  $f6, $f16, $f8
/* 0654 */ lwc1   $f10, 0x4($s2)
/* 0658 */ lwc1   $f18, 0x0($s2)
/* 065C */ lui    $at, 0x4F80
/* 0660 */ add.s  $f4, $f10, $f6
/* 0664 */ swc1   $f4, 0x4($s2)
/* 0668 */ lbu    $t6, 0x0($v0)
/* 066C */ mtc1   $t6, $f16
/* 0670 */ bgez   $t6, .L684
/* 0674 */ cvt.s.w $f8, $f16
/* 0678 */ mtc1   $at, $f10
/* 067C */ nop
/* 0680 */ add.s  $f8, $f8, $f10
.L684:
/* 0684 */ mul.s  $f6, $f18, $f8
/* 0688 */ lwc1   $f4, 0xC($s0)
/* 068C */ lui    $at, 0x4F80
/* 0690 */ addiu  $t8, $zero, 0x3
/* 0694 */ add.s  $f16, $f4, $f6
/* 0698 */ swc1   $f16, 0xC($s0)
/* 069C */ lbu    $t7, 0x0($v0)
/* 06A0 */ lwc1   $f10, 0x4($s2)
/* 06A4 */ mtc1   $t7, $f18
/* 06A8 */ bgez   $t7, .L6BC
/* 06AC */ cvt.s.w $f8, $f18
/* 06B0 */ mtc1   $at, $f4
/* 06B4 */ nop
/* 06B8 */ add.s  $f8, $f8, $f4
.L6BC:
/* 06BC */ mul.s  $f6, $f10, $f8
/* 06C0 */ lwc1   $f16, 0x10($s0)
/* 06C4 */ lui    $at, 0x4F80
/* 06C8 */ add.s  $f18, $f16, $f6
/* 06CC */ swc1   $f18, 0x10($s0)
/* 06D0 */ lbu    $t0, 0x0($v0)
/* 06D4 */ lwc1   $f4, 0x8($s2)
/* 06D8 */ mtc1   $t0, $f10
/* 06DC */ bgez   $t0, .L6F0
/* 06E0 */ cvt.s.w $f8, $f10
/* 06E4 */ mtc1   $at, $f16
/* 06E8 */ nop
/* 06EC */ add.s  $f8, $f8, $f16
.L6F0:
/* 06F0 */ mul.s  $f6, $f4, $f8
/* 06F4 */ lwc1   $f18, 0x14($s0)
/* 06F8 */ lbu    $v1, 0x36($s0)
/* 06FC */ slti   $at, $v1, 0x14
/* 0700 */ add.s  $f10, $f18, $f6
/* 0704 */ beqz   $at, .L728
/* 0708 */ swc1   $f10, 0x14($s0)
/* 070C */ sb     $zero, 0x36($s0)
/* 0710 */ sb     $t8, 0x16($s2)
/* 0714 */ lw     $v0, 0x54($s0)
/* 0718 */ lh     $t1, 0x58($v0)
/* 071C */ andi   $t2, $t1, 0xFFFE
/* 0720 */ b      .L738
/* 0724 */ sh     $t2, 0x58($v0)
.L728:
/* 0728 */ lbu    $t3, 0x0($v0)
/* 072C */ sll    $t9, $t3, 3
/* 0730 */ subu   $t4, $v1, $t9
/* 0734 */ sb     $t4, 0x36($s0)
.L738:
/* 0738 */ lw     $t9, GOT_sinCosF_B($gp)
/* 073C */ lh     $a0, 0x2($s0)
/* 0740 */ jalr   $t9
/* 0744 */ nop
/* 0748 */ lw     $gp, 0x48($sp)
/* 074C */ lui    $at, 0x420C
/* 0750 */ mtc1   $at, $f16
/* 0754 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0758 */ lh     $a0, 0x2($s0)
/* 075C */ mul.s  $f20, $f0, $f16
/* 0760 */ jalr   $t9
/* 0764 */ nop
/* 0768 */ lui    $at, 0x41A0
/* 076C */ mtc1   $at, $f8
/* 0770 */ neg.s  $f4, $f0
/* 0774 */ lw     $gp, 0x48($sp)
/* 0778 */ mul.s  $f2, $f4, $f8
/* 077C */ c.lt.s $f2, $f20
/* 0780 */ nop
/* 0784 */ bc1fl  .L798
/* 0788 */ mov.s  $f22, $f20
/* 078C */ b      .L798
/* 0790 */ mov.s  $f22, $f2
/* 0794 */ mov.s  $f22, $f20
.L798:
/* 0798 */ mtc1   $zero, $f20
/* 079C */ nop
/* 07A0 */ c.lt.s $f20, $f22
/* 07A4 */ nop
/* 07A8 */ bc1fl  .L7B8
/* 07AC */ lwc1   $f18, 0x10($s0)
/* 07B0 */ mov.s  $f22, $f20
/* 07B4 */ lwc1   $f18, 0x10($s0)
.L7B8:
/* 07B8 */ lwc1   $f0, 0xC($s2)
/* 07BC */ add.s  $f6, $f18, $f22
/* 07C0 */ c.le.s $f6, $f0
/* 07C4 */ nop
/* 07C8 */ bc1fl  .L7F0
/* 07CC */ lw     $ra, 0x4C($sp)
/* 07D0 */ sub.s  $f10, $f0, $f22
/* 07D4 */ b      .L7EC
/* 07D8 */ swc1   $f10, 0x10($s0)
/* 07DC */ lw     $v0, 0x54($s0)
.L7E0:
/* 07E0 */ lh     $t5, 0x58($v0)
/* 07E4 */ andi   $t6, $t5, 0xFFFE
/* 07E8 */ sh     $t6, 0x58($v0)
.L7EC:
/* 07EC */ lw     $ra, 0x4C($sp)
.L7F0:
/* 07F0 */ ldc1   $f20, 0x28($sp)
/* 07F4 */ ldc1   $f22, 0x30($sp)
/* 07F8 */ lw     $s0, 0x3C($sp)
/* 07FC */ lw     $s1, 0x40($sp)
/* 0800 */ lw     $s2, 0x44($sp)
/* 0804 */ jr     $ra
/* 0808 */ addiu  $sp, $sp, 0x88

# export 2
glabel CFChuckObj1_update
/* 080C */ lui    $gp, 0x0
/* 0810 */ ori    $gp, $gp, 0x0
/* 0814 */ nop
/* 0818 */ addiu  $sp, $sp, -0x30
/* 081C */ sw     $ra, 0x1C($sp)
/* 0820 */ sw     $gp, 0x18($sp)
/* 0824 */ lw     $t9, GOT_objGetHit($gp)
/* 0828 */ lw     $t6, 0xB8($a0)
/* 082C */ sw     $a0, 0x30($sp)
/* 0830 */ addiu  $a1, $sp, 0x2C
/* 0834 */ or     $a2, $zero, $zero
/* 0838 */ addiu  $a3, $sp, 0x20
/* 083C */ jalr   $t9
/* 0840 */ sw     $t6, 0x28($sp)
/* 0844 */ lw     $gp, 0x18($sp)
/* 0848 */ beqz   $v0, .L85C
/* 084C */ lw     $a0, 0x30($sp)
/* 0850 */ lw     $t7, 0x20($sp)
/* 0854 */ bnez   $t7, .L86C
/* 0858 */ nop
.L85C:
/* 085C */ lw     $t8, 0x54($a0)
/* 0860 */ lw     $t9, 0x48($t8)
/* 0864 */ beql   $t9, $zero, .L88C
/* 0868 */ lw     $ra, 0x1C($sp)
.L86C:
/* 086C */ lw     $t9, GOT_text($gp)
/* 0870 */ lw     $a1, 0x28($sp)
/* 0874 */ or     $a2, $zero, $zero
/* 0878 */ addiu  $t9, $t9, %lo(CFChuckObj1_destroy)
/* 087C */ jalr   $t9
/* 0880 */ nop
/* 0884 */ lw     $gp, 0x18($sp)
/* 0888 */ lw     $ra, 0x1C($sp)
.L88C:
/* 088C */ addiu  $sp, $sp, 0x30
/* 0890 */ jr     $ra
/* 0894 */ nop

# export 3
glabel CFChuckObj1_print
/* 0898 */ lui    $gp, 0x0
/* 089C */ ori    $gp, $gp, 0x0
/* 08A0 */ nop
/* 08A4 */ addiu  $sp, $sp, -0x28
/* 08A8 */ sw     $ra, 0x24($sp)
/* 08AC */ sw     $gp, 0x20($sp)
/* 08B0 */ lb     $t6, 0x3F($sp)
/* 08B4 */ lw     $v0, 0xB8($a0)
/* 08B8 */ beql   $t6, $zero, .L8F4
/* 08BC */ lw     $ra, 0x24($sp)
/* 08C0 */ lbu    $t7, 0x16($v0)
/* 08C4 */ addiu  $at, $zero, 0x3
/* 08C8 */ lw     $t8, 0x38($sp)
/* 08CC */ beql   $t7, $at, .L8F4
/* 08D0 */ lw     $ra, 0x24($sp)
/* 08D4 */ lw     $t9, GOT_objDrawModel($gp)
/* 08D8 */ lui    $at, 0x3F80
/* 08DC */ mtc1   $at, $f18
/* 08E0 */ sw     $t8, 0x10($sp)
/* 08E4 */ jalr   $t9
/* 08E8 */ swc1   $f18, 0x14($sp)
/* 08EC */ lw     $gp, 0x20($sp)
/* 08F0 */ lw     $ra, 0x24($sp)
.L8F4:
/* 08F4 */ addiu  $sp, $sp, 0x28
/* 08F8 */ jr     $ra
/* 08FC */ nop

# export 4
glabel CFChuckObj1_free
/* 0900 */ lui    $gp, 0x0
/* 0904 */ ori    $gp, $gp, 0x0
/* 0908 */ nop
/* 090C */ addiu  $sp, $sp, -0x20
/* 0910 */ sw     $ra, 0x1C($sp)
/* 0914 */ sw     $gp, 0x18($sp)
/* 0918 */ sw     $a0, 0x20($sp)
/* 091C */ sw     $a1, 0x24($sp)
/* 0920 */ lw     $t9, GOT_func_80014A80($gp)
/* 0924 */ addiu  $a0, $zero, 0x37
/* 0928 */ jalr   $t9
/* 092C */ nop
/* 0930 */ lw     $gp, 0x18($sp)
/* 0934 */ lw     $a0, 0x20($sp)
/* 0938 */ addiu  $a1, $zero, 0x24
/* 093C */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 0940 */ jalr   $t9
/* 0944 */ nop
/* 0948 */ lw     $gp, 0x18($sp)
/* 094C */ lw     $a0, 0x20($sp)
/* 0950 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 0954 */ lw     $t6, 0x0($t6)
/* 0958 */ lw     $t7, 0x0($t6)
/* 095C */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 0960 */ jalr   $t9
/* 0964 */ nop
/* 0968 */ lw     $gp, 0x18($sp)
/* 096C */ lw     $ra, 0x1C($sp)
/* 0970 */ addiu  $sp, $sp, 0x20
/* 0974 */ jr     $ra
/* 0978 */ nop

# export 5
glabel CFChuckObj1_getModelFlags
/* 097C */ sw     $a0, 0x0($sp)
/* 0980 */ or     $v0, $zero, $zero
/* 0984 */ jr     $ra
/* 0988 */ nop

# export 6
glabel CFChuckObj1_getStateSize
/* 098C */ sw     $a0, 0x0($sp)
/* 0990 */ sw     $a1, 0x4($sp)
/* 0994 */ addiu  $v0, $zero, 0x18
/* 0998 */ jr     $ra
/* 099C */ nop

# Hits off, leaves group 0x24, notes its placement id in a list; with break sound and effect if asked.
glabel CFChuckObj1_destroy
/* 09A0 */ lui    $gp, 0x0
/* 09A4 */ ori    $gp, $gp, 0x0
/* 09A8 */ nop
/* 09AC */ addiu  $sp, $sp, -0x38
/* 09B0 */ sw     $s0, 0x24($sp)
/* 09B4 */ or     $s0, $a0, $zero
/* 09B8 */ sw     $ra, 0x2C($sp)
/* 09BC */ sw     $gp, 0x28($sp)
/* 09C0 */ sw     $a1, 0x3C($sp)
/* 09C4 */ sw     $a2, 0x40($sp)
/* 09C8 */ addiu  $a3, $zero, -0x2
/* 09CC */ lw     $t6, 0x4C($s0)
/* 09D0 */ or     $a0, $s0, $zero
/* 09D4 */ addiu  $a1, $zero, 0x24
/* 09D8 */ sw     $t6, 0x30($sp)
/* 09DC */ lw     $v0, 0x54($s0)
/* 09E0 */ lh     $t7, 0x58($v0)
/* 09E4 */ and    $t8, $t7, $a3
/* 09E8 */ sh     $t8, 0x58($v0)
/* 09EC */ lbu    $t9, 0xAF($s0)
/* 09F0 */ ori    $t1, $t9, 0x8
/* 09F4 */ sb     $t1, 0xAF($s0)
/* 09F8 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 09FC */ jalr   $t9
/* 0A00 */ nop
/* 0A04 */ lw     $gp, 0x28($sp)
/* 0A08 */ addiu  $a3, $zero, -0x2
/* 0A0C */ lw     $t0, 0x3C($sp)
/* 0A10 */ lw     $a1, GOT_data($gp)
/* 0A14 */ or     $a0, $zero, $zero
/* 0A18 */ lw     $t7, 0x30($sp)
/* 0A1C */ addiu  $a1, $a1, %lo(data_4)
/* 0A20 */ lw     $t2, 0x0($a1)
/* 0A24 */ addiu  $t1, $zero, 0x2
/* 0A28 */ beq    $a3, $t2, .LA48
/* 0A2C */ addiu  $v0, $a0, 0x1
.LA30:
/* 0A30 */ sll    $t3, $v0, 2
/* 0A34 */ addu   $t4, $a1, $t3
/* 0A38 */ lw     $t5, 0x0($t4)
/* 0A3C */ or     $a0, $v0, $zero
/* 0A40 */ bnel   $a3, $t5, .LA30
/* 0A44 */ addiu  $v0, $a0, 0x1
.LA48:
/* 0A48 */ slti   $at, $a0, 0x3D
/* 0A4C */ beqz   $at, .LA64
/* 0A50 */ sll    $t6, $a0, 2
/* 0A54 */ lw     $t8, 0x14($t7)
/* 0A58 */ addu   $v0, $a1, $t6
/* 0A5C */ sw     $a3, 0x4($v0)
/* 0A60 */ sw     $t8, 0x0($v0)
.LA64:
/* 0A64 */ lw     $t9, 0x40($sp)
/* 0A68 */ addiu  $t2, $zero, 0x3
/* 0A6C */ beqz   $t9, .LA7C
/* 0A70 */ nop
/* 0A74 */ b      .LAF0
/* 0A78 */ sb     $t1, 0x16($t0)
.LA7C:
/* 0A7C */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0A80 */ sb     $t2, 0x16($t0)
/* 0A84 */ sw     $zero, 0x18($sp)
/* 0A88 */ lw     $t3, 0x0($t3)
/* 0A8C */ sw     $zero, 0x14($sp)
/* 0A90 */ sw     $zero, 0x10($sp)
/* 0A94 */ lw     $t4, 0x0($t3)
/* 0A98 */ or     $a0, $s0, $zero
/* 0A9C */ addiu  $a1, $zero, 0xB27
/* 0AA0 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0AA4 */ addiu  $a2, $zero, 0x7F
/* 0AA8 */ or     $a3, $zero, $zero
/* 0AAC */ jalr   $t9
/* 0AB0 */ nop
/* 0AB4 */ lw     $gp, 0x28($sp)
/* 0AB8 */ addiu  $t5, $zero, -0x1
/* 0ABC */ sw     $t5, 0x10($sp)
/* 0AC0 */ lw     $t6, GOT_data($gp)
/* 0AC4 */ sw     $zero, 0x14($sp)
/* 0AC8 */ or     $a0, $s0, $zero
/* 0ACC */ lw     $t6, %lo(data_0)($t6)
/* 0AD0 */ addiu  $a1, $zero, 0x1
/* 0AD4 */ or     $a2, $zero, $zero
/* 0AD8 */ lw     $t7, 0x0($t6)
/* 0ADC */ addiu  $a3, $zero, 0x2
/* 0AE0 */ lw     $t9, 0x4($t7)
/* 0AE4 */ jalr   $t9
/* 0AE8 */ nop
/* 0AEC */ lw     $gp, 0x28($sp)
.LAF0:
/* 0AF0 */ lw     $ra, 0x2C($sp)
/* 0AF4 */ lw     $s0, 0x24($sp)
/* 0AF8 */ addiu  $sp, $sp, 0x38
/* 0AFC */ jr     $ra
/* 0B00 */ nop
/* 0B04 */ nop
/* 0B08 */ nop
/* 0B0C */ nop

dll_rodata
ro_0:
    .asciz " CHuck Gone "
    .balign 4
    .asciz " Pitch inc %i "
    .balign 4
    .asciz " Hieght %f Pitch %i "
    .balign 4
    .asciz " OverFlow with number of Barrels "
    .balign 4
    .asciz " Set ident on Gone"
    .balign 4
ro_70:
    .word 0x3ECCCCCD  # 0.4f
ro_74:
    .word 0x3DCCCCCD  # 0.1f
ro_78:
    .word 0x3A83126F  # 0.001f
ro_7C:
    .word 0xBE99999A  # -0.3f
ro_80:
    .word 0xBE99999A  # -0.3f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0xFFFFFFFE
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
