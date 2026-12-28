# DLL 659 (id 0x81C2): DBTrigger (objects: DBTrigger)
# text 0x740, rodata 0x20, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DBTrigger_ctor
dll_dtor   DBTrigger_dtor
dll_export DBTrigger_setup  # 0
dll_export DBTrigger_control  # 1
dll_export DBTrigger_update  # 2
dll_export DBTrigger_print  # 3
dll_export DBTrigger_free  # 4
dll_export DBTrigger_getModelFlags  # 5
dll_export DBTrigger_getStateSize  # 6
dll_header_end

dll_got
got_import objGetSidekick, 0x10
got_import sinCosF_A, 0x14
got_import sinCosF_B, 0x18
got_import objGetPlayer, 0x1C
got_import bitTableGet, 0x20
got_import bitTableSet, 0x24
got_import gDLL_animseq, 0x28
got_import objDrawModel, 0x2C
got_import mathRnd, 0x30
got_import gDLL_partfx, 0x34
dll_gp_relocs
    .word DBTrigger_setup
    .word DBTrigger_control
    .word DBTrigger_print
    .word DBTrigger_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel DBTrigger_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBTrigger_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBTrigger_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x24($sp)
/* 0034 */ sw     $a2, 0x28($sp)
/* 0038 */ lw     $a1, 0xB8($a0)
/* 003C */ lw     $t6, GOT_text($gp)
/* 0040 */ lw     $t9, GOT_text($gp)
/* 0044 */ sb     $zero, 0x18($a1)
/* 0048 */ sb     $zero, 0x19($a1)
/* 004C */ lw     $v0, 0x54($a0)
/* 0050 */ addiu  $t6, $t6, %lo(DBTrigger_seqCallback)
/* 0054 */ sw     $t6, 0xBC($a0)
/* 0058 */ lh     $t7, 0x58($v0)
/* 005C */ addiu  $t9, $t9, %lo(DBTrigger_calcBounds)
/* 0060 */ addiu  $a2, $a1, 0xC
/* 0064 */ ori    $t8, $t7, 0x1
/* 0068 */ jalr   $t9
/* 006C */ sh     $t8, 0x58($v0)
/* 0070 */ lw     $gp, 0x18($sp)
/* 0074 */ lw     $ra, 0x1C($sp)
/* 0078 */ addiu  $sp, $sp, 0x20
/* 007C */ jr     $ra
/* 0080 */ nop

# export 1
glabel DBTrigger_control
/* 0084 */ lui    $gp, 0x0
/* 0088 */ ori    $gp, $gp, 0x0
/* 008C */ nop
/* 0090 */ addiu  $sp, $sp, -0x50
/* 0094 */ sw     $s0, 0x14($sp)
/* 0098 */ or     $s0, $a0, $zero
/* 009C */ sw     $ra, 0x1C($sp)
/* 00A0 */ sw     $gp, 0x18($sp)
/* 00A4 */ lw     $t6, GOT_data($gp)
/* 00A8 */ lw     $t9, GOT_objGetSidekick($gp)
/* 00AC */ lw     $t6, %lo(data_0)($t6)
/* 00B0 */ sw     $t6, 0x4C($sp)
/* 00B4 */ lw     $t7, 0xB8($s0)
/* 00B8 */ sw     $zero, 0x38($sp)
/* 00BC */ jalr   $t9
/* 00C0 */ sw     $t7, 0x48($sp)
/* 00C4 */ lw     $gp, 0x18($sp)
/* 00C8 */ beqz   $v0, .L19C
/* 00CC */ or     $v1, $v0, $zero
/* 00D0 */ lwc1   $f2, 0xC($v0)
/* 00D4 */ lwc1   $f0, 0xC($s0)
/* 00D8 */ c.le.s $f0, $f2
/* 00DC */ nop
/* 00E0 */ bc1fl  .LF4
/* 00E4 */ sub.s  $f12, $f2, $f0
/* 00E8 */ b      .LF8
/* 00EC */ sub.s  $f12, $f2, $f0
/* 00F0 */ sub.s  $f12, $f2, $f0
.LF4:
/* 00F4 */ neg.s  $f12, $f12
.LF8:
/* 00F8 */ lw     $t9, GOT_sinCosF_A($gp)
/* 00FC */ lh     $a0, 0x0($s0)
/* 0100 */ swc1   $f12, 0x2C($sp)
/* 0104 */ jalr   $t9
/* 0108 */ sw     $v1, 0x3C($sp)
/* 010C */ lw     $v1, 0x3C($sp)
/* 0110 */ lwc1   $f2, 0x14($s0)
/* 0114 */ lwc1   $f12, 0x2C($sp)
/* 0118 */ lwc1   $f14, 0x14($v1)
/* 011C */ lw     $gp, 0x18($sp)
/* 0120 */ mul.s  $f16, $f0, $f12
/* 0124 */ c.le.s $f2, $f14
/* 0128 */ nop
/* 012C */ bc1fl  .L140
/* 0130 */ sub.s  $f12, $f14, $f2
/* 0134 */ b      .L144
/* 0138 */ sub.s  $f12, $f14, $f2
/* 013C */ sub.s  $f12, $f14, $f2
.L140:
/* 0140 */ neg.s  $f12, $f12
.L144:
/* 0144 */ lw     $t9, GOT_sinCosF_B($gp)
/* 0148 */ lh     $a0, 0x0($s0)
/* 014C */ swc1   $f16, 0x34($sp)
/* 0150 */ jalr   $t9
/* 0154 */ swc1   $f12, 0x2C($sp)
/* 0158 */ lw     $t8, 0x48($sp)
/* 015C */ lwc1   $f16, 0x34($sp)
/* 0160 */ lw     $gp, 0x18($sp)
/* 0164 */ lwc1   $f4, 0x0($t8)
/* 0168 */ lwc1   $f12, 0x2C($sp)
/* 016C */ c.lt.s $f16, $f4
/* 0170 */ nop
/* 0174 */ bc1f   .L19C
/* 0178 */ nop
/* 017C */ mul.s  $f6, $f0, $f12
/* 0180 */ lwc1   $f8, 0x8($t8)
/* 0184 */ addiu  $t9, $zero, 0x1
/* 0188 */ c.lt.s $f6, $f8
/* 018C */ nop
/* 0190 */ bc1f   .L19C
/* 0194 */ nop
/* 0198 */ sw     $t9, 0x38($sp)
.L19C:
/* 019C */ lw     $t9, GOT_objGetPlayer($gp)
/* 01A0 */ jalr   $t9
/* 01A4 */ nop
/* 01A8 */ lw     $gp, 0x18($sp)
/* 01AC */ beqz   $v0, .L280
/* 01B0 */ or     $v1, $v0, $zero
/* 01B4 */ lwc1   $f2, 0xC($v0)
/* 01B8 */ lwc1   $f0, 0xC($s0)
/* 01BC */ c.le.s $f0, $f2
/* 01C0 */ nop
/* 01C4 */ bc1fl  .L1D8
/* 01C8 */ sub.s  $f12, $f2, $f0
/* 01CC */ b      .L1DC
/* 01D0 */ sub.s  $f12, $f2, $f0
/* 01D4 */ sub.s  $f12, $f2, $f0
.L1D8:
/* 01D8 */ neg.s  $f12, $f12
.L1DC:
/* 01DC */ lw     $t9, GOT_sinCosF_A($gp)
/* 01E0 */ lh     $a0, 0x0($s0)
/* 01E4 */ swc1   $f12, 0x2C($sp)
/* 01E8 */ jalr   $t9
/* 01EC */ sw     $v1, 0x40($sp)
/* 01F0 */ lw     $v1, 0x40($sp)
/* 01F4 */ lwc1   $f2, 0x14($s0)
/* 01F8 */ lwc1   $f12, 0x2C($sp)
/* 01FC */ lwc1   $f14, 0x14($v1)
/* 0200 */ lw     $gp, 0x18($sp)
/* 0204 */ mul.s  $f16, $f0, $f12
/* 0208 */ c.le.s $f2, $f14
/* 020C */ nop
/* 0210 */ bc1fl  .L224
/* 0214 */ sub.s  $f12, $f14, $f2
/* 0218 */ b      .L228
/* 021C */ sub.s  $f12, $f14, $f2
/* 0220 */ sub.s  $f12, $f14, $f2
.L224:
/* 0224 */ neg.s  $f12, $f12
.L228:
/* 0228 */ lw     $t9, GOT_sinCosF_B($gp)
/* 022C */ lh     $a0, 0x0($s0)
/* 0230 */ swc1   $f16, 0x34($sp)
/* 0234 */ jalr   $t9
/* 0238 */ swc1   $f12, 0x2C($sp)
/* 023C */ lw     $v0, 0x48($sp)
/* 0240 */ lwc1   $f16, 0x34($sp)
/* 0244 */ lw     $gp, 0x18($sp)
/* 0248 */ lwc1   $f10, 0x0($v0)
/* 024C */ lwc1   $f12, 0x2C($sp)
/* 0250 */ c.lt.s $f16, $f10
/* 0254 */ nop
/* 0258 */ bc1fl  .L284
/* 025C */ lw     $v0, 0x48($sp)
/* 0260 */ mul.s  $f18, $f0, $f12
/* 0264 */ lwc1   $f4, 0x8($v0)
/* 0268 */ addiu  $t0, $zero, 0x1
/* 026C */ c.lt.s $f18, $f4
/* 0270 */ nop
/* 0274 */ bc1fl  .L284
/* 0278 */ lw     $v0, 0x48($sp)
/* 027C */ sw     $t0, 0x38($sp)
.L280:
/* 0280 */ lw     $v0, 0x48($sp)
.L284:
/* 0284 */ lw     $t1, 0x38($sp)
/* 0288 */ lw     $t3, 0x38($sp)
/* 028C */ lbu    $t2, 0x18($v0)
/* 0290 */ beql   $t1, $t2, .L320
/* 0294 */ lw     $ra, 0x1C($sp)
/* 0298 */ sb     $t3, 0x18($v0)
/* 029C */ lw     $t4, 0x38($sp)
/* 02A0 */ lw     $v1, 0x4C($s0)
/* 02A4 */ beqz   $t4, .L2E4
/* 02A8 */ nop
/* 02AC */ lw     $t9, GOT_bitTableGet($gp)
/* 02B0 */ lh     $a0, 0x1E($v1)
/* 02B4 */ sw     $v1, 0x44($sp)
/* 02B8 */ jalr   $t9
/* 02BC */ nop
/* 02C0 */ lw     $gp, 0x18($sp)
/* 02C4 */ lw     $v1, 0x44($sp)
/* 02C8 */ xori   $a1, $v0, 0x1
/* 02CC */ lw     $t9, GOT_bitTableSet($gp)
/* 02D0 */ lh     $a0, 0x1E($v1)
/* 02D4 */ jalr   $t9
/* 02D8 */ nop
/* 02DC */ lw     $gp, 0x18($sp)
/* 02E0 */ lw     $v0, 0x48($sp)
.L2E4:
/* 02E4 */ lw     $t9, GOT_gDLL_animseq($gp)
/* 02E8 */ lbu    $t5, 0x18($v0)
/* 02EC */ addiu  $t7, $sp, 0x4C
/* 02F0 */ lw     $t9, 0x0($t9)
/* 02F4 */ sll    $t6, $t5, 1
/* 02F8 */ addu   $t8, $t6, $t7
/* 02FC */ lw     $t0, 0x0($t9)
/* 0300 */ lh     $a0, 0x0($t8)
/* 0304 */ or     $a1, $s0, $zero
/* 0308 */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 030C */ addiu  $a2, $zero, -0x1
/* 0310 */ jalr   $t9
/* 0314 */ nop
/* 0318 */ lw     $gp, 0x18($sp)
/* 031C */ lw     $ra, 0x1C($sp)
.L320:
/* 0320 */ lw     $s0, 0x14($sp)
/* 0324 */ addiu  $sp, $sp, 0x50
/* 0328 */ jr     $ra
/* 032C */ nop

# export 2
glabel DBTrigger_update
/* 0330 */ sw     $a0, 0x0($sp)
/* 0334 */ jr     $ra
/* 0338 */ nop

# export 3
glabel DBTrigger_print
/* 033C */ lui    $gp, 0x0
/* 0340 */ ori    $gp, $gp, 0x0
/* 0344 */ nop
/* 0348 */ addiu  $sp, $sp, -0x28
/* 034C */ sw     $ra, 0x24($sp)
/* 0350 */ sw     $gp, 0x20($sp)
/* 0354 */ lb     $t6, 0x3F($sp)
/* 0358 */ lw     $t7, 0x38($sp)
/* 035C */ lui    $at, 0x3F80
/* 0360 */ beql   $t6, $zero, .L384
/* 0364 */ lw     $ra, 0x24($sp)
/* 0368 */ lw     $t9, GOT_objDrawModel($gp)
/* 036C */ mtc1   $at, $f18
/* 0370 */ sw     $t7, 0x10($sp)
/* 0374 */ jalr   $t9
/* 0378 */ swc1   $f18, 0x14($sp)
/* 037C */ lw     $gp, 0x20($sp)
/* 0380 */ lw     $ra, 0x24($sp)
.L384:
/* 0384 */ addiu  $sp, $sp, 0x28
/* 0388 */ jr     $ra
/* 038C */ nop

# export 4
glabel DBTrigger_free
/* 0390 */ sw     $a0, 0x0($sp)
/* 0394 */ sw     $a1, 0x4($sp)
/* 0398 */ jr     $ra
/* 039C */ nop

# export 5
glabel DBTrigger_getModelFlags
/* 03A0 */ sw     $a0, 0x0($sp)
/* 03A4 */ or     $v0, $zero, $zero
/* 03A8 */ jr     $ra
/* 03AC */ nop

# export 6
glabel DBTrigger_getStateSize
/* 03B0 */ sw     $a0, 0x0($sp)
/* 03B4 */ sw     $a1, 0x4($sp)
/* 03B8 */ addiu  $v0, $zero, 0x1C
/* 03BC */ jr     $ra
/* 03C0 */ nop

# sequence callback; particle 0x3B6 at a random place on the edge of its area
glabel DBTrigger_seqCallback
/* 03C4 */ lui    $gp, 0x0
/* 03C8 */ ori    $gp, $gp, 0x0
/* 03CC */ nop
/* 03D0 */ addiu  $sp, $sp, -0x50
/* 03D4 */ sw     $ra, 0x24($sp)
/* 03D8 */ sw     $gp, 0x20($sp)
/* 03DC */ sw     $a0, 0x50($sp)
/* 03E0 */ sw     $a1, 0x54($sp)
/* 03E4 */ sw     $a2, 0x58($sp)
/* 03E8 */ sw     $a3, 0x5C($sp)
/* 03EC */ lw     $t6, 0x50($sp)
/* 03F0 */ lw     $v1, 0xB8($t6)
/* 03F4 */ lbu    $t7, 0x18($v1)
/* 03F8 */ beql   $t7, $zero, .L56C
/* 03FC */ or     $v0, $zero, $zero
/* 0400 */ lw     $t9, GOT_mathRnd($gp)
/* 0404 */ or     $a0, $zero, $zero
/* 0408 */ addiu  $a1, $zero, 0x2
/* 040C */ jalr   $t9
/* 0410 */ sw     $v1, 0x4C($sp)
/* 0414 */ lw     $gp, 0x20($sp)
/* 0418 */ beqz   $v0, .L568
/* 041C */ lw     $v1, 0x4C($sp)
/* 0420 */ lwc1   $f0, 0x0($v1)
/* 0424 */ lw     $t9, GOT_mathRnd($gp)
/* 0428 */ sw     $v1, 0x4C($sp)
/* 042C */ neg.s  $f4, $f0
/* 0430 */ trunc.w.s $f8, $f0
/* 0434 */ trunc.w.s $f6, $f4
/* 0438 */ mfc1   $a1, $f8
/* 043C */ mfc1   $a0, $f6
/* 0440 */ jalr   $t9
/* 0444 */ nop
/* 0448 */ mtc1   $v0, $f10
/* 044C */ lw     $v1, 0x4C($sp)
/* 0450 */ lw     $gp, 0x20($sp)
/* 0454 */ cvt.s.w $f18, $f10
/* 0458 */ lw     $t9, GOT_mathRnd($gp)
/* 045C */ swc1   $f18, 0x40($sp)
/* 0460 */ lwc1   $f0, 0x8($v1)
/* 0464 */ neg.s  $f4, $f0
/* 0468 */ trunc.w.s $f8, $f0
/* 046C */ trunc.w.s $f6, $f4
/* 0470 */ mfc1   $a1, $f8
/* 0474 */ mfc1   $a0, $f6
/* 0478 */ jalr   $t9
/* 047C */ nop
/* 0480 */ lwc1   $f2, 0x40($sp)
/* 0484 */ mtc1   $zero, $f16
/* 0488 */ mtc1   $v0, $f10
/* 048C */ lw     $gp, 0x20($sp)
/* 0490 */ c.le.s $f16, $f2
/* 0494 */ lw     $v1, 0x4C($sp)
/* 0498 */ cvt.s.w $f12, $f10
/* 049C */ bc1fl  .L4B0
/* 04A0 */ neg.s  $f14, $f2
/* 04A4 */ b      .L4B0
/* 04A8 */ mov.s  $f14, $f2
/* 04AC */ neg.s  $f14, $f2
.L4B0:
/* 04B0 */ c.le.s $f16, $f12
/* 04B4 */ nop
/* 04B8 */ bc1fl  .L4CC
/* 04BC */ neg.s  $f0, $f12
/* 04C0 */ b      .L4CC
/* 04C4 */ mov.s  $f0, $f12
/* 04C8 */ neg.s  $f0, $f12
.L4CC:
/* 04CC */ c.lt.s $f0, $f14
/* 04D0 */ nop
/* 04D4 */ bc1fl  .L50C
/* 04D8 */ c.lt.s $f16, $f12
/* 04DC */ c.lt.s $f16, $f2
/* 04E0 */ swc1   $f12, 0x48($sp)
/* 04E4 */ bc1fl  .L4FC
/* 04E8 */ lwc1   $f4, 0x0($v1)
/* 04EC */ lwc1   $f18, 0x0($v1)
/* 04F0 */ b      .L530
/* 04F4 */ swc1   $f18, 0x40($sp)
/* 04F8 */ lwc1   $f4, 0x0($v1)
.L4FC:
/* 04FC */ neg.s  $f6, $f4
/* 0500 */ b      .L530
/* 0504 */ swc1   $f6, 0x40($sp)
/* 0508 */ c.lt.s $f16, $f12
.L50C:
/* 050C */ swc1   $f12, 0x48($sp)
/* 0510 */ bc1fl  .L528
/* 0514 */ lwc1   $f10, 0x8($v1)
/* 0518 */ lwc1   $f8, 0x8($v1)
/* 051C */ b      .L530
/* 0520 */ swc1   $f8, 0x48($sp)
/* 0524 */ lwc1   $f10, 0x8($v1)
.L528:
/* 0528 */ neg.s  $f18, $f10
/* 052C */ swc1   $f18, 0x48($sp)
.L530:
/* 0530 */ lw     $t3, GOT_gDLL_partfx($gp)
/* 0534 */ addiu  $t2, $zero, -0x1
/* 0538 */ sw     $t2, 0x10($sp)
/* 053C */ lw     $t3, 0x0($t3)
/* 0540 */ sw     $zero, 0x14($sp)
/* 0544 */ lw     $a0, 0x50($sp)
/* 0548 */ lw     $t4, 0x0($t3)
/* 054C */ addiu  $a1, $zero, 0x3B6
/* 0550 */ addiu  $a2, $sp, 0x34
/* 0554 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 0558 */ or     $a3, $zero, $zero
/* 055C */ jalr   $t9
/* 0560 */ nop
/* 0564 */ lw     $gp, 0x20($sp)
.L568:
/* 0568 */ or     $v0, $zero, $zero
.L56C:
/* 056C */ lw     $ra, 0x24($sp)
/* 0570 */ addiu  $sp, $sp, 0x50
/* 0574 */ jr     $ra
/* 0578 */ nop

# same code as CFBrickTest_calcBounds: Largest and smallest coordinates of the model's vertices, scaled.
glabel DBTrigger_calcBounds
/* 057C */ addiu  $sp, $sp, -0x8
/* 0580 */ sw     $s0, 0x4($sp)
/* 0584 */ lw     $t6, 0x7C($a0)
/* 0588 */ or     $t0, $zero, $zero
/* 058C */ or     $t1, $a1, $zero
/* 0590 */ lw     $v0, 0x0($t6)
/* 0594 */ or     $t3, $a2, $zero
/* 0598 */ addiu  $t5, $zero, 0x3
/* 059C */ lw     $v1, 0x0($v0)
/* 05A0 */ lw     $t2, 0x4($v1)
/* 05A4 */ addiu  $t0, $t0, 0x1
/* 05A8 */ beq    $t0, $t5, .L5E8
/* 05AC */ lh     $t7, 0x0($t2)
.L5B0:
/* 05B0 */ mtc1   $t7, $f18
/* 05B4 */ addiu  $t0, $t0, 0x1
/* 05B8 */ addiu  $t1, $t1, 0x4
/* 05BC */ cvt.s.w $f18, $f18
/* 05C0 */ addiu  $t2, $t2, 0x2
/* 05C4 */ addiu  $t3, $t3, 0x4
/* 05C8 */ swc1   $f18, -0x4($t1)
/* 05CC */ lh     $t8, -0x2($t2)
/* 05D0 */ mtc1   $t8, $f18
/* 05D4 */ nop
/* 05D8 */ cvt.s.w $f18, $f18
/* 05DC */ swc1   $f18, -0x4($t3)
/* 05E0 */ bne    $t0, $t5, .L5B0
/* 05E4 */ lh     $t7, 0x0($t2)
.L5E8:
/* 05E8 */ mtc1   $t7, $f18
/* 05EC */ addiu  $t1, $t1, 0x4
/* 05F0 */ addiu  $t2, $t2, 0x2
/* 05F4 */ cvt.s.w $f18, $f18
/* 05F8 */ addiu  $t3, $t3, 0x4
/* 05FC */ swc1   $f18, -0x4($t1)
/* 0600 */ lh     $t8, -0x2($t2)
/* 0604 */ mtc1   $t8, $f18
/* 0608 */ nop
/* 060C */ cvt.s.w $f18, $f18
/* 0610 */ swc1   $f18, -0x4($t3)
/* 0614 */ lh     $t9, 0x62($v1)
/* 0618 */ addiu  $t4, $zero, 0x1
/* 061C */ addiu  $s0, $zero, 0x6
/* 0620 */ slti   $at, $t9, 0x2
/* 0624 */ bnel   $at, $zero, .L6C0
/* 0628 */ or     $t4, $zero, $zero
/* 062C */ lw     $t6, 0x4($v1)
.L630:
/* 0630 */ sll    $t7, $t4, 4
/* 0634 */ or     $t1, $a1, $zero
/* 0638 */ or     $v0, $zero, $zero
/* 063C */ or     $t3, $a2, $zero
/* 0640 */ addu   $t2, $t6, $t7
.L644:
/* 0644 */ lh     $t8, 0x0($t2)
/* 0648 */ lwc1   $f18, 0x0($t1)
/* 064C */ addiu  $v0, $v0, 0x2
/* 0650 */ mtc1   $t8, $f16
/* 0654 */ nop
/* 0658 */ cvt.s.w $f0, $f16
/* 065C */ c.lt.s $f18, $f0
/* 0660 */ nop
/* 0664 */ bc1fl  .L684
/* 0668 */ lwc1   $f6, 0x0($t3)
/* 066C */ swc1   $f0, 0x0($t1)
/* 0670 */ lh     $t9, 0x0($t2)
/* 0674 */ mtc1   $t9, $f4
/* 0678 */ nop
/* 067C */ cvt.s.w $f0, $f4
/* 0680 */ lwc1   $f6, 0x0($t3)
.L684:
/* 0684 */ addiu  $t1, $t1, 0x4
/* 0688 */ addiu  $t2, $t2, 0x2
/* 068C */ c.lt.s $f0, $f6
/* 0690 */ nop
/* 0694 */ bc1f   .L6A0
/* 0698 */ nop
/* 069C */ swc1   $f0, 0x0($t3)
.L6A0:
/* 06A0 */ bne    $v0, $s0, .L644
/* 06A4 */ addiu  $t3, $t3, 0x4
/* 06A8 */ lh     $v0, 0x62($v1)
/* 06AC */ addiu  $t4, $t4, 0x1
/* 06B0 */ slt    $at, $t4, $v0
/* 06B4 */ bnel   $at, $zero, .L630
/* 06B8 */ lw     $t6, 0x4($v1)
/* 06BC */ or     $t4, $zero, $zero
.L6C0:
/* 06C0 */ or     $v0, $a1, $zero
/* 06C4 */ or     $v1, $a2, $zero
/* 06C8 */ lwc1   $f14, 0x0($v0)
/* 06CC */ lwc1   $f16, 0x8($a0)
/* 06D0 */ addiu  $t4, $t4, 0x1
/* 06D4 */ mul.s  $f18, $f14, $f16
/* 06D8 */ beql   $t4, $t5, .L718
/* 06DC */ swc1   $f18, 0x0($v0)
/* 06E0 */ swc1   $f18, 0x0($v0)
.L6E4:
/* 06E4 */ lwc1   $f16, 0x0($v1)
/* 06E8 */ lwc1   $f14, 0x8($a0)
/* 06EC */ addiu  $t4, $t4, 0x1
/* 06F0 */ addiu  $v0, $v0, 0x4
/* 06F4 */ mul.s  $f14, $f16, $f14
/* 06F8 */ addiu  $v1, $v1, 0x4
/* 06FC */ swc1   $f14, -0x4($v1)
/* 0700 */ lwc1   $f14, 0x0($v0)
/* 0704 */ lwc1   $f16, 0x8($a0)
/* 0708 */ mul.s  $f18, $f14, $f16
/* 070C */ bnel   $t4, $t5, .L6E4
/* 0710 */ swc1   $f18, 0x0($v0)
/* 0714 */ swc1   $f18, 0x0($v0)
.L718:
/* 0718 */ lwc1   $f16, 0x0($v1)
/* 071C */ lwc1   $f14, 0x8($a0)
/* 0720 */ addiu  $v0, $v0, 0x4
/* 0724 */ addiu  $v1, $v1, 0x4
/* 0728 */ mul.s  $f14, $f16, $f14
/* 072C */ swc1   $f14, -0x4($v1)
/* 0730 */ or     $v0, $zero, $zero
/* 0734 */ lw     $s0, 0x4($sp)
/* 0738 */ jr     $ra
/* 073C */ addiu  $sp, $sp, 0x8

dll_rodata
ro_0:
    .asciz " Max X %f Y %f Z %f "
    .balign 4
    .word 0x6F000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00010000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
