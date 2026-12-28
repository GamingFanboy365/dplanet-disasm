# DLL 644 (id 0x81B3): DFP_floorbar (objects: DFP_floorbar)
# text 0x6D0, rodata 0x20, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DFP_floorbar_ctor
dll_dtor   DFP_floorbar_dtor
dll_export DFP_floorbar_setup  # 0
dll_export DFP_floorbar_control  # 1
dll_export DFP_floorbar_update  # 2
dll_export DFP_floorbar_print  # 3
dll_export DFP_floorbar_free  # 4
dll_export DFP_floorbar_getModelFlags  # 5
dll_export DFP_floorbar_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import diPrintf, 0x14
got_import gDLL_gameplay, 0x18
got_import objGetList, 0x1C
got_import D_8008C958, 0x20
got_import objGetPlayer, 0x24
got_import gDLL_amsfx, 0x28
got_import bitTableSet, 0x2C
got_import objDrawModel, 0x30
got_import gDLL_expgfx, 0x34
dll_gp_relocs
    .word DFP_floorbar_setup
    .word DFP_floorbar_control
    .word DFP_floorbar_update
    .word DFP_floorbar_print
    .word DFP_floorbar_free
dll_data_relocs
dll_got_end

dll_text

glabel DFP_floorbar_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFP_floorbar_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFP_floorbar_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ lb     $t6, 0x18($a1)
/* 0040 */ lw     $t8, GOT_text($gp)
/* 0044 */ lw     $v1, 0xB8($a2)
/* 0048 */ sll    $t7, $t6, 8
/* 004C */ addiu  $t8, $t8, %lo(DFP_floorbar_emptySeqCallback)
/* 0050 */ sh     $t7, 0x0($a2)
/* 0054 */ sw     $t8, 0xBC($a2)
/* 0058 */ lb     $t9, 0x19($a1)
/* 005C */ sb     $t9, 0x5($v1)
/* 0060 */ lh     $t0, 0x1E($a1)
/* 0064 */ sh     $t0, 0x0($v1)
/* 0068 */ lh     $t1, 0x20($a1)
/* 006C */ sh     $t1, 0x2($v1)
/* 0070 */ lh     $v0, 0x1C($a1)
/* 0074 */ beqz   $v0, .LA0
/* 0078 */ nop
/* 007C */ mtc1   $v0, $f4
/* 0080 */ lui    $at, 0x447A
/* 0084 */ mtc1   $at, $f8
/* 0088 */ cvt.s.w $f6, $f4
/* 008C */ lui    $at, 0x3F80
/* 0090 */ mtc1   $at, $f16
/* 0094 */ div.s  $f10, $f6, $f8
/* 0098 */ div.s  $f18, $f16, $f10
/* 009C */ swc1   $f18, 0x8($a2)
.LA0:
/* 00A0 */ lw     $t9, GOT_bitTableGet($gp)
/* 00A4 */ lh     $a0, 0x2($v1)
/* 00A8 */ sw     $a2, 0x28($sp)
/* 00AC */ sw     $a1, 0x2C($sp)
/* 00B0 */ jalr   $t9
/* 00B4 */ sw     $v1, 0x24($sp)
/* 00B8 */ lw     $gp, 0x18($sp)
/* 00BC */ lw     $v1, 0x24($sp)
/* 00C0 */ lw     $a1, 0x2C($sp)
/* 00C4 */ beqz   $v0, .LE8
/* 00C8 */ lw     $a2, 0x28($sp)
/* 00CC */ lw     $at, GOT_ro($gp)
/* 00D0 */ addiu  $t2, $zero, 0x1
/* 00D4 */ sb     $t2, 0x4($v1)
/* 00D8 */ lwc1   $f4, 0xC($a1)
/* 00DC */ lwc1   $f6, %lo(ro_C)($at)
/* 00E0 */ sub.s  $f8, $f4, $f6
/* 00E4 */ swc1   $f8, 0x10($a2)
.LE8:
/* 00E8 */ lw     $ra, 0x1C($sp)
/* 00EC */ addiu  $sp, $sp, 0x28
/* 00F0 */ jr     $ra
/* 00F4 */ nop

# export 1
glabel DFP_floorbar_control
/* 00F8 */ lui    $gp, 0x0
/* 00FC */ ori    $gp, $gp, 0x0
/* 0100 */ nop
/* 0104 */ addiu  $sp, $sp, -0x68
/* 0108 */ sw     $ra, 0x2C($sp)
/* 010C */ sw     $gp, 0x28($sp)
/* 0110 */ or     $a1, $a0, $zero
/* 0114 */ lw     $t6, 0x4C($a1)
/* 0118 */ lw     $t9, GOT_bitTableGet($gp)
/* 011C */ addiu  $t7, $zero, -0x1
/* 0120 */ sw     $t6, 0x64($sp)
/* 0124 */ lw     $t0, 0xB8($a1)
/* 0128 */ sh     $t7, 0x3E($sp)
/* 012C */ lh     $a0, 0x2($t0)
/* 0130 */ sw     $a1, 0x68($sp)
/* 0134 */ jalr   $t9
/* 0138 */ sw     $t0, 0x60($sp)
/* 013C */ lw     $gp, 0x28($sp)
/* 0140 */ or     $a1, $v0, $zero
/* 0144 */ lw     $t9, GOT_diPrintf($gp)
/* 0148 */ lw     $a0, GOT_ro($gp)
/* 014C */ jalr   $t9
/* 0150 */ addiu  $a0, $a0, %lo(ro_0)
/* 0154 */ lw     $gp, 0x28($sp)
/* 0158 */ lw     $t8, 0x68($sp)
/* 015C */ lw     $t9, GOT_gDLL_gameplay($gp)
/* 0160 */ lb     $a0, 0xAC($t8)
/* 0164 */ lw     $t9, 0x0($t9)
/* 0168 */ lw     $t1, 0x0($t9)
/* 016C */ lw     $t9, 0x40($t1)  # gDLL_gameplay[15]
/* 0170 */ jalr   $t9
/* 0174 */ nop
/* 0178 */ addiu  $at, $zero, 0x1
/* 017C */ lw     $gp, 0x28($sp)
/* 0180 */ beq    $v0, $at, .L19C
/* 0184 */ lw     $t0, 0x60($sp)
/* 0188 */ addiu  $at, $zero, 0x2
/* 018C */ beql   $v0, $at, .L1CC
/* 0190 */ lbu    $t5, 0x5($t0)
/* 0194 */ b      .L1F4
/* 0198 */ nop
.L19C:
/* 019C */ lbu    $t2, 0x5($t0)
/* 01A0 */ lw     $t3, 0x64($sp)
/* 01A4 */ slti   $at, $t2, 0x3
/* 01A8 */ bnez   $at, .L1F4
/* 01AC */ lui    $at, 0x41A0
/* 01B0 */ mtc1   $at, $f0
/* 01B4 */ nop
/* 01B8 */ swc1   $f0, 0xC($t3)
/* 01BC */ lw     $t4, 0x68($sp)
/* 01C0 */ b      .L550
/* 01C4 */ swc1   $f0, 0x10($t4)
/* 01C8 */ lbu    $t5, 0x5($t0)
.L1CC:
/* 01CC */ lw     $t6, 0x64($sp)
/* 01D0 */ slti   $at, $t5, 0x6
/* 01D4 */ bnez   $at, .L1F4
/* 01D8 */ lui    $at, 0x41A0
/* 01DC */ mtc1   $at, $f0
/* 01E0 */ nop
/* 01E4 */ swc1   $f0, 0xC($t6)
/* 01E8 */ lw     $t7, 0x68($sp)
/* 01EC */ b      .L550
/* 01F0 */ swc1   $f0, 0x10($t7)
.L1F4:
/* 01F4 */ lw     $t9, GOT_bitTableGet($gp)
/* 01F8 */ addiu  $a0, $zero, 0x5E5
/* 01FC */ sw     $t0, 0x60($sp)
/* 0200 */ jalr   $t9
/* 0204 */ nop
/* 0208 */ lw     $gp, 0x28($sp)
/* 020C */ bnez   $v0, .L234
/* 0210 */ lw     $t0, 0x60($sp)
/* 0214 */ lw     $t9, GOT_bitTableGet($gp)
/* 0218 */ addiu  $a0, $zero, 0x635
/* 021C */ sw     $t0, 0x60($sp)
/* 0220 */ jalr   $t9
/* 0224 */ nop
/* 0228 */ lw     $gp, 0x28($sp)
/* 022C */ beqz   $v0, .L238
/* 0230 */ lw     $t0, 0x60($sp)
.L234:
/* 0234 */ sb     $zero, 0x4($t0)
.L238:
/* 0238 */ lw     $a0, GOT_data($gp)
/* 023C */ lw     $a0, %lo(data_0)($a0)
/* 0240 */ bnel   $a0, $zero, .L2C4
/* 0244 */ sw     $t0, 0x60($sp)
/* 0248 */ lw     $t9, GOT_objGetList($gp)
/* 024C */ addiu  $a0, $sp, 0x54
/* 0250 */ addiu  $a1, $sp, 0x50
/* 0254 */ jalr   $t9
/* 0258 */ sw     $t0, 0x60($sp)
/* 025C */ lw     $v1, 0x54($sp)
/* 0260 */ lw     $t8, 0x50($sp)
/* 0264 */ lw     $gp, 0x28($sp)
/* 0268 */ lw     $t0, 0x60($sp)
/* 026C */ slt    $at, $v1, $t8
/* 0270 */ beqz   $at, .L2B0
/* 0274 */ addiu  $a1, $zero, 0x431
/* 0278 */ sll    $t1, $v1, 2
.L27C:
/* 027C */ addu   $t9, $v0, $t1
/* 0280 */ lw     $a0, 0x0($t9)
/* 0284 */ lh     $t2, 0x46($a0)
/* 0288 */ bnel   $a1, $t2, .L2A0
/* 028C */ lw     $t3, 0x50($sp)
/* 0290 */ lw     $at, GOT_data($gp)
/* 0294 */ lw     $v1, 0x50($sp)
/* 0298 */ sw     $a0, %lo(data_0)($at)
/* 029C */ lw     $t3, 0x50($sp)
.L2A0:
/* 02A0 */ addiu  $v1, $v1, 0x1
/* 02A4 */ slt    $at, $v1, $t3
/* 02A8 */ bnel   $at, $zero, .L27C
/* 02AC */ sll    $t1, $v1, 2
.L2B0:
/* 02B0 */ lw     $a0, GOT_data($gp)
/* 02B4 */ lw     $a0, %lo(data_0)($a0)
/* 02B8 */ beql   $a0, $zero, .L554
/* 02BC */ lw     $ra, 0x2C($sp)
/* 02C0 */ sw     $t0, 0x60($sp)
.L2C4:
/* 02C4 */ lw     $t4, 0x68($a0)
/* 02C8 */ lw     $a1, GOT_data($gp)
/* 02CC */ lw     $t5, 0x0($t4)
/* 02D0 */ addiu  $a1, $a1, %lo(data_4)
/* 02D4 */ lw     $t9, 0x20($t5)
/* 02D8 */ jalr   $t9
/* 02DC */ nop
/* 02E0 */ lw     $gp, 0x28($sp)
/* 02E4 */ lw     $t0, 0x60($sp)
/* 02E8 */ lw     $t7, GOT_data($gp)
/* 02EC */ lbu    $t6, 0x5($t0)
/* 02F0 */ lbu    $v0, 0x4($t0)
/* 02F4 */ addiu  $t7, $t7, %lo(data_4)
/* 02F8 */ addu   $t8, $t6, $t7
/* 02FC */ lbu    $t1, 0x0($t8)
/* 0300 */ beqz   $v0, .L378
/* 0304 */ sb     $t1, 0x6($t0)
/* 0308 */ lw     $a0, 0x64($sp)
/* 030C */ lw     $at, GOT_ro($gp)
/* 0310 */ lw     $v1, 0x68($sp)
/* 0314 */ lwc1   $f4, 0xC($a0)
/* 0318 */ lwc1   $f12, %lo(ro_10)($at)
/* 031C */ lwc1   $f2, 0x10($v1)
/* 0320 */ sub.s  $f6, $f4, $f12
/* 0324 */ c.lt.s $f6, $f2
/* 0328 */ nop
/* 032C */ bc1fl  .L37C
/* 0330 */ lbu    $t2, 0x6($t0)
/* 0334 */ lw     $at, GOT_D_8008C958($gp)
/* 0338 */ lwc1   $f8, 0x0($at)
/* 033C */ lui    $at, 0x4140
/* 0340 */ mtc1   $at, $f10
/* 0344 */ nop
/* 0348 */ div.s  $f16, $f8, $f10
/* 034C */ sub.s  $f18, $f2, $f16
/* 0350 */ swc1   $f18, 0x10($v1)
/* 0354 */ lwc1   $f4, 0xC($a0)
/* 0358 */ lwc1   $f6, 0x10($v1)
/* 035C */ sub.s  $f0, $f4, $f12
/* 0360 */ c.le.s $f6, $f0
/* 0364 */ nop
/* 0368 */ bc1fl  .L554
/* 036C */ lw     $ra, 0x2C($sp)
/* 0370 */ b      .L550
/* 0374 */ swc1   $f0, 0x10($v1)
.L378:
/* 0378 */ lbu    $t2, 0x6($t0)
.L37C:
/* 037C */ lw     $v1, 0x68($sp)
/* 0380 */ lw     $a0, 0x64($sp)
/* 0384 */ beql   $t2, $zero, .L554
/* 0388 */ lw     $ra, 0x2C($sp)
/* 038C */ bnez   $v0, .L3A0
/* 0390 */ nop
/* 0394 */ lwc1   $f8, 0xC($a0)
/* 0398 */ swc1   $f8, 0x10($v1)
/* 039C */ lbu    $v0, 0x4($t0)
.L3A0:
/* 03A0 */ bnel   $v0, $zero, .L554
/* 03A4 */ lw     $ra, 0x2C($sp)
/* 03A8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 03AC */ sw     $t0, 0x60($sp)
/* 03B0 */ jalr   $t9
/* 03B4 */ nop
/* 03B8 */ lw     $gp, 0x28($sp)
/* 03BC */ beqz   $v0, .L550
/* 03C0 */ lw     $t0, 0x60($sp)
/* 03C4 */ lw     $a0, 0x68($sp)
/* 03C8 */ lwc1   $f16, 0x10($v0)
/* 03CC */ mtc1   $zero, $f14
/* 03D0 */ lwc1   $f10, 0x10($a0)
/* 03D4 */ lui    $at, 0xBF80
/* 03D8 */ sub.s  $f0, $f10, $f16
/* 03DC */ c.lt.s $f0, $f14
/* 03E0 */ nop
/* 03E4 */ bc1fl  .L400
/* 03E8 */ lui    $at, 0x42C8
/* 03EC */ mtc1   $at, $f18
/* 03F0 */ nop
/* 03F4 */ mul.s  $f0, $f0, $f18
/* 03F8 */ nop
/* 03FC */ lui    $at, 0x42C8
.L400:
/* 0400 */ mtc1   $at, $f12
/* 0404 */ nop
/* 0408 */ c.lt.s $f0, $f12
/* 040C */ nop
/* 0410 */ bc1fl  .L554
/* 0414 */ lw     $ra, 0x2C($sp)
/* 0418 */ lwc1   $f10, 0x14($a0)
/* 041C */ lwc1   $f16, 0x14($v0)
/* 0420 */ lwc1   $f6, 0xC($a0)
/* 0424 */ lwc1   $f4, 0xC($v0)
/* 0428 */ sub.s  $f0, $f10, $f16
/* 042C */ lui    $at, 0xBF80
/* 0430 */ sub.s  $f8, $f6, $f12
/* 0434 */ c.lt.s $f0, $f14
/* 0438 */ sub.s  $f2, $f4, $f8
/* 043C */ bc1fl  .L458
/* 0440 */ lui    $at, 0x4140
/* 0444 */ mtc1   $at, $f18
/* 0448 */ nop
/* 044C */ mul.s  $f0, $f0, $f18
/* 0450 */ nop
/* 0454 */ lui    $at, 0x4140
.L458:
/* 0458 */ mtc1   $at, $f6
/* 045C */ lui    $at, 0x4316
/* 0460 */ c.lt.s $f0, $f6
/* 0464 */ nop
/* 0468 */ bc1fl  .L554
/* 046C */ lw     $ra, 0x2C($sp)
/* 0470 */ mtc1   $at, $f4
/* 0474 */ addiu  $t3, $zero, 0x4
/* 0478 */ c.le.s $f4, $f2
/* 047C */ nop
/* 0480 */ bc1fl  .L494
/* 0484 */ c.le.s $f12, $f2
/* 0488 */ b      .L4E0
/* 048C */ sh     $t3, 0x3E($sp)
/* 0490 */ c.le.s $f12, $f2
.L494:
/* 0494 */ addiu  $t4, $zero, 0x3
/* 0498 */ lui    $at, 0x4248
/* 049C */ bc1fl  .L4B0
/* 04A0 */ mtc1   $at, $f8
/* 04A4 */ b      .L4E0
/* 04A8 */ sh     $t4, 0x3E($sp)
/* 04AC */ mtc1   $at, $f8
.L4B0:
/* 04B0 */ addiu  $t5, $zero, 0x2
/* 04B4 */ c.le.s $f8, $f2
/* 04B8 */ nop
/* 04BC */ bc1fl  .L4D0
/* 04C0 */ c.le.s $f14, $f2
/* 04C4 */ b      .L4E0
/* 04C8 */ sh     $t5, 0x3E($sp)
/* 04CC */ c.le.s $f14, $f2
.L4D0:
/* 04D0 */ addiu  $t9, $zero, 0x1
/* 04D4 */ bc1fl  .L4E4
/* 04D8 */ lh     $t6, 0x3E($sp)
/* 04DC */ sh     $t9, 0x3E($sp)
.L4E0:
/* 04E0 */ lh     $t6, 0x3E($sp)
.L4E4:
/* 04E4 */ lbu    $t7, 0x6($t0)
/* 04E8 */ bne    $t6, $t7, .L538
/* 04EC */ nop
/* 04F0 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 04F4 */ sw     $zero, 0x10($sp)
/* 04F8 */ sw     $zero, 0x14($sp)
/* 04FC */ lw     $t8, 0x0($t8)
/* 0500 */ sw     $zero, 0x18($sp)
/* 0504 */ sw     $t0, 0x60($sp)
/* 0508 */ lw     $t1, 0x0($t8)
/* 050C */ addiu  $a1, $zero, 0x999
/* 0510 */ addiu  $a2, $zero, 0x7F
/* 0514 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0518 */ or     $a3, $zero, $zero
/* 051C */ jalr   $t9
/* 0520 */ nop
/* 0524 */ lw     $t0, 0x60($sp)
/* 0528 */ lw     $gp, 0x28($sp)
/* 052C */ addiu  $t2, $zero, 0x1
/* 0530 */ b      .L550
/* 0534 */ sb     $t2, 0x4($t0)
.L538:
/* 0538 */ lw     $t9, GOT_bitTableSet($gp)
/* 053C */ addiu  $a0, $zero, 0x5E5
/* 0540 */ addiu  $a1, $zero, 0x1
/* 0544 */ jalr   $t9
/* 0548 */ nop
/* 054C */ lw     $gp, 0x28($sp)
.L550:
/* 0550 */ lw     $ra, 0x2C($sp)
.L554:
/* 0554 */ addiu  $sp, $sp, 0x68
/* 0558 */ jr     $ra
/* 055C */ nop

# export 2
glabel DFP_floorbar_update
/* 0560 */ lui    $gp, 0x0
/* 0564 */ ori    $gp, $gp, 0x0
/* 0568 */ nop
/* 056C */ lw     $v1, GOT_data($gp)
/* 0570 */ sw     $a0, 0x0($sp)
/* 0574 */ addiu  $v1, $v1, %lo(data_0)
/* 0578 */ lw     $v0, 0x0($v1)
/* 057C */ beqz   $v0, .L598
/* 0580 */ nop
/* 0584 */ lh     $t6, 0x6($v0)
/* 0588 */ andi   $t7, $t6, 0x40
/* 058C */ beqz   $t7, .L598
/* 0590 */ nop
/* 0594 */ sw     $zero, 0x0($v1)
.L598:
/* 0598 */ jr     $ra
/* 059C */ nop

# export 3
glabel DFP_floorbar_print
/* 05A0 */ lui    $gp, 0x0
/* 05A4 */ ori    $gp, $gp, 0x0
/* 05A8 */ nop
/* 05AC */ addiu  $sp, $sp, -0x28
/* 05B0 */ sw     $ra, 0x24($sp)
/* 05B4 */ sw     $gp, 0x20($sp)
/* 05B8 */ sw     $a0, 0x28($sp)
/* 05BC */ sw     $a1, 0x2C($sp)
/* 05C0 */ sw     $a2, 0x30($sp)
/* 05C4 */ sw     $a3, 0x34($sp)
/* 05C8 */ lw     $t9, GOT_bitTableGet($gp)
/* 05CC */ addiu  $a0, $zero, 0x635
/* 05D0 */ jalr   $t9
/* 05D4 */ nop
/* 05D8 */ beqz   $v0, .L5F8
/* 05DC */ lw     $gp, 0x20($sp)
/* 05E0 */ lw     $t9, GOT_bitTableSet($gp)
/* 05E4 */ addiu  $a0, $zero, 0x635
/* 05E8 */ or     $a1, $zero, $zero
/* 05EC */ jalr   $t9
/* 05F0 */ nop
/* 05F4 */ lw     $gp, 0x20($sp)
.L5F8:
/* 05F8 */ lb     $t6, 0x3F($sp)
/* 05FC */ lw     $a0, 0x28($sp)
/* 0600 */ lw     $a1, 0x2C($sp)
/* 0604 */ beqz   $t6, .L630
/* 0608 */ lw     $a2, 0x30($sp)
/* 060C */ lw     $t9, GOT_objDrawModel($gp)
/* 0610 */ lui    $at, 0x3F80
/* 0614 */ mtc1   $at, $f4
/* 0618 */ lw     $t7, 0x38($sp)
/* 061C */ lw     $a3, 0x34($sp)
/* 0620 */ swc1   $f4, 0x14($sp)
/* 0624 */ jalr   $t9
/* 0628 */ sw     $t7, 0x10($sp)
/* 062C */ lw     $gp, 0x20($sp)
.L630:
/* 0630 */ lw     $ra, 0x24($sp)
/* 0634 */ addiu  $sp, $sp, 0x28
/* 0638 */ jr     $ra
/* 063C */ nop

# export 4
glabel DFP_floorbar_free
/* 0640 */ lui    $gp, 0x0
/* 0644 */ ori    $gp, $gp, 0x0
/* 0648 */ nop
/* 064C */ addiu  $sp, $sp, -0x20
/* 0650 */ sw     $ra, 0x1C($sp)
/* 0654 */ sw     $gp, 0x18($sp)
/* 0658 */ sw     $a1, 0x24($sp)
/* 065C */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 0660 */ lw     $t6, 0x0($t6)
/* 0664 */ lw     $t7, 0x0($t6)
/* 0668 */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 066C */ jalr   $t9
/* 0670 */ nop
/* 0674 */ lw     $gp, 0x18($sp)
/* 0678 */ lw     $ra, 0x1C($sp)
/* 067C */ addiu  $sp, $sp, 0x20
/* 0680 */ jr     $ra
/* 0684 */ nop

# export 5
glabel DFP_floorbar_getModelFlags
/* 0688 */ sw     $a0, 0x0($sp)
/* 068C */ or     $v0, $zero, $zero
/* 0690 */ jr     $ra
/* 0694 */ nop

# export 6
glabel DFP_floorbar_getStateSize
/* 0698 */ sw     $a0, 0x0($sp)
/* 069C */ sw     $a1, 0x4($sp)
/* 06A0 */ addiu  $v0, $zero, 0x8
/* 06A4 */ jr     $ra
/* 06A8 */ nop

# same code as Fall_Ladders_emptySeqCallback: sequence callback that does nothing
glabel DFP_floorbar_emptySeqCallback
/* 06AC */ sw     $a0, 0x0($sp)
/* 06B0 */ sw     $a1, 0x4($sp)
/* 06B4 */ sw     $a2, 0x8($sp)
/* 06B8 */ sw     $a3, 0xC($sp)
/* 06BC */ or     $v0, $zero, $zero
/* 06C0 */ jr     $ra
/* 06C4 */ nop
/* 06C8 */ nop
/* 06CC */ nop

dll_rodata
ro_0:
    .asciz "needbit %d\n"
    .balign 4
ro_C:
    .word 0x404CCCCD  # 3.2f
ro_10:
    .word 0x404CCCCD  # 3.2f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
