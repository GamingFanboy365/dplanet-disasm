# DLL 338 (id 0x8081): LFXEmitter (objects: LFXEmitter)
# text 0x760, rodata 0x10, data 0x10, bss 0x30
.include "dll.inc"

dll_header 9, 1, 1
dll_ctor   LFXEmitter_ctor
dll_dtor   LFXEmitter_dtor
dll_export LFXEmitter_setup  # 0
dll_export LFXEmitter_control  # 1
dll_export LFXEmitter_update  # 2
dll_export LFXEmitter_print  # 3
dll_export LFXEmitter_free  # 4
dll_export LFXEmitter_getModelFlags  # 5
dll_export LFXEmitter_getStateSize  # 6
dll_export LFXEmitter_getLight  # 7
dll_export LFXEmitter_setRange  # 8
dll_header_end

dll_got
got_import gDLL_curves, 0x10
got_import objAddObjectType, 0x14
got_import objGetPlayer, 0x18
got_import curveMoveAdvance, 0x1C
got_import D_8008C958, 0x20
got_import bitTableGet, 0x24
got_import D_8008C950, 0x28
got_import objFreeObject, 0x2C
got_import mmAlloc, 0x30
got_import queueReadFilePart, 0x34
got_import gDLL_newlfx, 0x38
got_import mmFree, 0x3C
got_import objFreeObjectType, 0x40
dll_gp_relocs
    .word LFXEmitter_ctor
    .word LFXEmitter_setup
    .word LFXEmitter_control
    .word LFXEmitter_free
    .word LFXEmitter_setRange
dll_data_relocs
dll_got_end

dll_text

glabel LFXEmitter_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ lw     $at, GOT_bss($gp)
/* 0014 */ addiu  $t6, $zero, 0x2710
/* 0018 */ sh     $t6, %lo(bss_E)($at)
/* 001C */ jr     $ra
/* 0020 */ nop

glabel LFXEmitter_dtor
/* 0024 */ sw     $a0, 0x0($sp)
/* 0028 */ jr     $ra
/* 002C */ nop

# export 0
glabel LFXEmitter_setup
/* 0030 */ lui    $gp, 0x0
/* 0034 */ ori    $gp, $gp, 0x0
/* 0038 */ nop
/* 003C */ addiu  $sp, $sp, -0x40
/* 0040 */ sw     $s2, 0x24($sp)
/* 0044 */ sw     $s1, 0x20($sp)
/* 0048 */ or     $s1, $a1, $zero
/* 004C */ or     $s2, $a0, $zero
/* 0050 */ sw     $ra, 0x2C($sp)
/* 0054 */ sw     $gp, 0x28($sp)
/* 0058 */ sw     $s0, 0x1C($sp)
/* 005C */ sw     $a2, 0x48($sp)
/* 0060 */ lw     $s0, 0xB8($s2)
/* 0064 */ addiu  $t6, $zero, 0x21
/* 0068 */ sw     $t6, 0x38($sp)
/* 006C */ lw     $t7, 0x50($s2)
/* 0070 */ addiu  $t0, $zero, -0x2
/* 0074 */ addiu  $t6, $zero, 0x1
/* 0078 */ lwc1   $f0, 0x4($t7)
/* 007C */ add.s  $f4, $f0, $f0
/* 0080 */ swc1   $f4, 0x8($s2)
/* 0084 */ lh     $t8, 0x1E($s1)
/* 0088 */ sh     $t8, 0x112($s0)
/* 008C */ lh     $t9, 0x20($s1)
/* 0090 */ sh     $t0, 0x114($s0)
/* 0094 */ sh     $t9, 0x110($s0)
/* 0098 */ lh     $t1, 0x22($s1)
/* 009C */ sh     $t1, 0x116($s0)
/* 00A0 */ lh     $t2, 0x18($s1)
/* 00A4 */ sh     $t2, 0x118($s0)
/* 00A8 */ lh     $t3, 0x1A($s1)
/* 00AC */ sh     $t3, 0x11A($s0)
/* 00B0 */ lh     $t4, 0x1C($s1)
/* 00B4 */ sh     $t4, 0x11C($s0)
/* 00B8 */ lwc1   $f6, 0x8($s1)
/* 00BC */ swc1   $f6, 0xC($s2)
/* 00C0 */ lwc1   $f8, 0xC($s1)
/* 00C4 */ swc1   $f8, 0x10($s2)
/* 00C8 */ lwc1   $f10, 0x10($s1)
/* 00CC */ swc1   $f10, 0x14($s2)
/* 00D0 */ lh     $t5, 0x110($s0)
/* 00D4 */ beql   $t5, $zero, .LE8
/* 00D8 */ sb     $zero, 0x11E($s0)
/* 00DC */ b      .LE8
/* 00E0 */ sb     $t6, 0x11E($s0)
/* 00E4 */ sb     $zero, 0x11E($s0)
.LE8:
/* 00E8 */ lbu    $t7, 0x24($s1)
/* 00EC */ beqz   $t7, .L150
/* 00F0 */ nop
/* 00F4 */ lbu    $t8, 0x120($s0)
/* 00F8 */ lui    $at, 0x4120
/* 00FC */ mtc1   $at, $f4
/* 0100 */ ori    $t9, $t8, 0x1
/* 0104 */ sb     $t9, 0x120($s0)
/* 0108 */ lb     $t0, 0x25($s1)
/* 010C */ lw     $t2, GOT_gDLL_curves($gp)
/* 0110 */ addiu  $t1, $zero, -0x1
/* 0114 */ mtc1   $t0, $f16
/* 0118 */ or     $a0, $s0, $zero
/* 011C */ or     $a1, $s2, $zero
/* 0120 */ cvt.s.w $f18, $f16
/* 0124 */ lui    $a2, 0x447A
/* 0128 */ addiu  $a3, $sp, 0x38
/* 012C */ div.s  $f6, $f18, $f4
/* 0130 */ swc1   $f6, 0x10C($s0)
/* 0134 */ lw     $t2, 0x0($t2)
/* 0138 */ sw     $t1, 0x10($sp)
/* 013C */ lw     $t3, 0x0($t2)
/* 0140 */ lw     $t9, 0x8C($t3)  # gDLL_curves[34]
/* 0144 */ jalr   $t9
/* 0148 */ nop
/* 014C */ lw     $gp, 0x28($sp)
.L150:
/* 0150 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0154 */ or     $a0, $s2, $zero
/* 0158 */ addiu  $a1, $zero, 0x1E
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ lw     $gp, 0x28($sp)
/* 0168 */ lw     $ra, 0x2C($sp)
/* 016C */ lw     $s0, 0x1C($sp)
/* 0170 */ lw     $s1, 0x20($sp)
/* 0174 */ lw     $s2, 0x24($sp)
/* 0178 */ jr     $ra
/* 017C */ addiu  $sp, $sp, 0x40

# export 1
glabel LFXEmitter_control
/* 0180 */ lui    $gp, 0x0
/* 0184 */ ori    $gp, $gp, 0x0
/* 0188 */ nop
/* 018C */ addiu  $sp, $sp, -0x40
/* 0190 */ sw     $s1, 0x24($sp)
/* 0194 */ or     $s1, $a0, $zero
/* 0198 */ sw     $ra, 0x2C($sp)
/* 019C */ sw     $gp, 0x28($sp)
/* 01A0 */ sw     $s0, 0x20($sp)
/* 01A4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 01A8 */ lw     $s0, 0xB8($s1)
/* 01AC */ jalr   $t9
/* 01B0 */ nop
/* 01B4 */ sw     $v0, 0x34($sp)
/* 01B8 */ lh     $t6, 0x0($s1)
/* 01BC */ lh     $t7, 0x11C($s0)
/* 01C0 */ lw     $gp, 0x28($sp)
/* 01C4 */ lh     $t9, 0x4($s1)
/* 01C8 */ addu   $t8, $t6, $t7
/* 01CC */ sh     $t8, 0x0($s1)
/* 01D0 */ lh     $t0, 0x118($s0)
/* 01D4 */ lh     $t2, 0x2($s1)
/* 01D8 */ addu   $t1, $t9, $t0
/* 01DC */ sh     $t1, 0x4($s1)
/* 01E0 */ lh     $t3, 0x11A($s0)
/* 01E4 */ addu   $t4, $t2, $t3
/* 01E8 */ sh     $t4, 0x2($s1)
/* 01EC */ lbu    $t5, 0x120($s0)
/* 01F0 */ andi   $t6, $t5, 0x1
/* 01F4 */ beqz   $t6, .L260
/* 01F8 */ nop
/* 01FC */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 0200 */ or     $a0, $s0, $zero
/* 0204 */ lw     $a1, 0x10C($s0)
/* 0208 */ jalr   $t9
/* 020C */ nop
/* 0210 */ bnez   $v0, .L224
/* 0214 */ lw     $gp, 0x28($sp)
/* 0218 */ lw     $t7, 0x10($s0)
/* 021C */ beql   $t7, $zero, .L248
/* 0220 */ lwc1   $f4, 0x68($s0)
.L224:
/* 0224 */ lw     $t8, GOT_gDLL_curves($gp)
/* 0228 */ or     $a0, $s0, $zero
/* 022C */ lw     $t8, 0x0($t8)
/* 0230 */ lw     $t9, 0x0($t8)
/* 0234 */ lw     $t9, 0x90($t9)  # gDLL_curves[35]
/* 0238 */ jalr   $t9
/* 023C */ nop
/* 0240 */ lw     $gp, 0x28($sp)
/* 0244 */ lwc1   $f4, 0x68($s0)
.L248:
/* 0248 */ swc1   $f4, 0xC($s1)
/* 024C */ lwc1   $f6, 0x6C($s0)
/* 0250 */ swc1   $f6, 0x10($s1)
/* 0254 */ lwc1   $f8, 0x70($s0)
/* 0258 */ b      .L2F0
/* 025C */ swc1   $f8, 0x14($s1)
.L260:
/* 0260 */ lw     $v0, GOT_D_8008C958($gp)
/* 0264 */ lwc1   $f10, 0x24($s1)
/* 0268 */ lwc1   $f4, 0xC($s1)
/* 026C */ lwc1   $f16, 0x0($v0)
/* 0270 */ lwc1   $f0, 0x28($s1)
/* 0274 */ lwc1   $f8, 0x10($s1)
/* 0278 */ mul.s  $f18, $f10, $f16
/* 027C */ lui    $at, 0xC170
/* 0280 */ add.s  $f6, $f4, $f18
/* 0284 */ lwc1   $f18, 0x2C($s1)
/* 0288 */ swc1   $f6, 0xC($s1)
/* 028C */ lwc1   $f10, 0x0($v0)
/* 0290 */ mul.s  $f16, $f0, $f10
/* 0294 */ add.s  $f4, $f8, $f16
/* 0298 */ lwc1   $f8, 0x14($s1)
/* 029C */ swc1   $f4, 0x10($s1)
/* 02A0 */ lwc1   $f6, 0x0($v0)
/* 02A4 */ mul.s  $f10, $f18, $f6
/* 02A8 */ add.s  $f16, $f8, $f10
/* 02AC */ swc1   $f16, 0x14($s1)
/* 02B0 */ lbu    $t0, 0x120($s0)
/* 02B4 */ andi   $t1, $t0, 0x2
/* 02B8 */ beql   $t1, $zero, .L2F4
/* 02BC */ lw     $t2, 0x34($sp)
/* 02C0 */ mtc1   $at, $f4
/* 02C4 */ nop
/* 02C8 */ c.lt.s $f4, $f0
/* 02CC */ nop
/* 02D0 */ bc1fl  .L2F4
/* 02D4 */ lw     $t2, 0x34($sp)
/* 02D8 */ lw     $at, GOT_ro($gp)
/* 02DC */ lwc1   $f6, 0x0($v0)
/* 02E0 */ lwc1   $f18, %lo(ro_0)($at)
/* 02E4 */ mul.s  $f8, $f18, $f6
/* 02E8 */ add.s  $f10, $f0, $f8
/* 02EC */ swc1   $f10, 0x28($s1)
.L2F0:
/* 02F0 */ lw     $t2, 0x34($sp)
.L2F4:
/* 02F4 */ beql   $t2, $zero, .L498
/* 02F8 */ lw     $ra, 0x2C($sp)
/* 02FC */ lh     $a0, 0x116($s0)
/* 0300 */ addiu  $at, $zero, -0x1
/* 0304 */ beql   $a0, $at, .L324
/* 0308 */ lbu    $t3, 0x11E($s0)
/* 030C */ lw     $t9, GOT_bitTableGet($gp)
/* 0310 */ jalr   $t9
/* 0314 */ nop
/* 0318 */ beqz   $v0, .L494
/* 031C */ lw     $gp, 0x28($sp)
/* 0320 */ lbu    $t3, 0x11E($s0)
.L324:
/* 0324 */ beql   $t3, $zero, .L364
/* 0328 */ lbu    $t8, 0x11F($s0)
/* 032C */ lw     $t5, GOT_D_8008C950($gp)
/* 0330 */ lh     $t4, 0x110($s0)
/* 0334 */ lbu    $t5, 0x0($t5)
/* 0338 */ subu   $t6, $t4, $t5
/* 033C */ sh     $t6, 0x110($s0)
/* 0340 */ lh     $t7, 0x110($s0)
/* 0344 */ bgtzl  $t7, .L364
/* 0348 */ lbu    $t8, 0x11F($s0)
/* 034C */ lw     $t9, GOT_objFreeObject($gp)
/* 0350 */ or     $a0, $s1, $zero
/* 0354 */ jalr   $t9
/* 0358 */ nop
/* 035C */ lw     $gp, 0x28($sp)
/* 0360 */ lbu    $t8, 0x11F($s0)
.L364:
/* 0364 */ bnel   $t8, $zero, .L498
/* 0368 */ lw     $ra, 0x2C($sp)
/* 036C */ beqz   $s0, .L3D4
/* 0370 */ nop
/* 0374 */ lw     $t9, GOT_bss($gp)
/* 0378 */ lh     $t0, 0x112($s0)
/* 037C */ lhu    $t9, %lo(bss_E)($t9)
/* 0380 */ addiu  $t1, $t0, 0x1
/* 0384 */ bne    $t9, $t1, .L3D4
/* 0388 */ nop
/* 038C */ lw     $t9, GOT_mmAlloc($gp)
/* 0390 */ addiu  $a0, $zero, 0x28
/* 0394 */ addiu  $a1, $zero, 0x12
/* 0398 */ jalr   $t9
/* 039C */ or     $a2, $zero, $zero
/* 03A0 */ lw     $gp, 0x28($sp)
/* 03A4 */ beqz   $v0, .L3C8
/* 03A8 */ sw     $v0, 0x108($s0)
/* 03AC */ lw     $t9, GOT_text($gp)
/* 03B0 */ lw     $a0, GOT_bss($gp)
/* 03B4 */ or     $a1, $v0, $zero
/* 03B8 */ addiu  $t9, $t9, %lo(LFXEmitter_copySettings)
/* 03BC */ jalr   $t9
/* 03C0 */ addiu  $a0, $a0, %lo(bss_0)
/* 03C4 */ lw     $gp, 0x28($sp)
.L3C8:
/* 03C8 */ lw     $v0, 0x108($s0)
/* 03CC */ b      .L444
/* 03D0 */ sw     $v0, 0x30($sp)
.L3D4:
/* 03D4 */ lw     $t9, GOT_mmAlloc($gp)
/* 03D8 */ addiu  $a0, $zero, 0x28
/* 03DC */ addiu  $a1, $zero, 0x12
/* 03E0 */ jalr   $t9
/* 03E4 */ or     $a2, $zero, $zero
/* 03E8 */ lw     $gp, 0x28($sp)
/* 03EC */ lh     $a2, 0x112($s0)
/* 03F0 */ sw     $v0, 0x108($s0)
/* 03F4 */ lw     $t9, GOT_queueReadFilePart($gp)
/* 03F8 */ sll    $t2, $a2, 2
/* 03FC */ addu   $t2, $t2, $a2
/* 0400 */ sll    $a2, $t2, 3
/* 0404 */ or     $a0, $v0, $zero
/* 0408 */ addiu  $a1, $zero, 0xC
/* 040C */ jalr   $t9
/* 0410 */ addiu  $a3, $zero, 0x28
/* 0414 */ lw     $a0, 0x108($s0)
/* 0418 */ lw     $gp, 0x28($sp)
/* 041C */ beqz   $a0, .L444
/* 0420 */ sw     $a0, 0x30($sp)
/* 0424 */ lw     $t9, GOT_text($gp)
/* 0428 */ lw     $a1, GOT_bss($gp)
/* 042C */ addiu  $t9, $t9, %lo(LFXEmitter_copySettings)
/* 0430 */ jalr   $t9
/* 0434 */ addiu  $a1, $a1, %lo(bss_0)
/* 0438 */ lw     $t3, 0x108($s0)
/* 043C */ lw     $gp, 0x28($sp)
/* 0440 */ sw     $t3, 0x30($sp)
.L444:
/* 0444 */ lw     $v0, 0x30($sp)
/* 0448 */ ori    $t4, $zero, 0xFFFE
/* 044C */ beql   $v0, $zero, .L490
/* 0450 */ addiu  $t7, $zero, 0x1
/* 0454 */ lw     $t5, GOT_gDLL_newlfx($gp)
/* 0458 */ sh     $t4, 0x10($v0)
/* 045C */ lw     $a2, 0x108($s0)
/* 0460 */ lw     $t5, 0x0($t5)
/* 0464 */ sw     $zero, 0x14($sp)
/* 0468 */ sw     $zero, 0x10($sp)
/* 046C */ lw     $t6, 0x0($t5)
/* 0470 */ or     $a0, $s1, $zero
/* 0474 */ or     $a1, $s1, $zero
/* 0478 */ lw     $t9, 0x4($t6)  # gDLL_newlfx[0]
/* 047C */ or     $a3, $zero, $zero
/* 0480 */ jalr   $t9
/* 0484 */ nop
/* 0488 */ lw     $gp, 0x28($sp)
/* 048C */ addiu  $t7, $zero, 0x1
.L490:
/* 0490 */ sb     $t7, 0x11F($s0)
.L494:
/* 0494 */ lw     $ra, 0x2C($sp)
.L498:
/* 0498 */ lw     $s0, 0x20($sp)
/* 049C */ lw     $s1, 0x24($sp)
/* 04A0 */ jr     $ra
/* 04A4 */ addiu  $sp, $sp, 0x40

# export 2
glabel LFXEmitter_update
/* 04A8 */ sw     $a0, 0x0($sp)
/* 04AC */ jr     $ra
/* 04B0 */ nop

# export 3
glabel LFXEmitter_print
/* 04B4 */ sw     $a0, 0x0($sp)
/* 04B8 */ sw     $a1, 0x4($sp)
/* 04BC */ sw     $a2, 0x8($sp)
/* 04C0 */ sw     $a3, 0xC($sp)
/* 04C4 */ jr     $ra
/* 04C8 */ nop

# export 4
glabel LFXEmitter_free
/* 04CC */ lui    $gp, 0x0
/* 04D0 */ ori    $gp, $gp, 0x0
/* 04D4 */ nop
/* 04D8 */ addiu  $sp, $sp, -0x30
/* 04DC */ sw     $ra, 0x24($sp)
/* 04E0 */ sw     $gp, 0x20($sp)
/* 04E4 */ sw     $a1, 0x34($sp)
/* 04E8 */ lw     $v0, 0xB8($a0)
/* 04EC */ addiu  $t6, $zero, 0x2
/* 04F0 */ lw     $v1, 0x108($v0)
/* 04F4 */ beqz   $v1, .L564
/* 04F8 */ nop
/* 04FC */ sb     $t6, 0x12($v1)
/* 0500 */ lw     $t7, 0x108($v0)
/* 0504 */ lw     $t9, GOT_gDLL_newlfx($gp)
/* 0508 */ or     $a1, $a0, $zero
/* 050C */ sh     $zero, 0xE($t7)
/* 0510 */ lw     $t8, 0x108($v0)
/* 0514 */ or     $a3, $zero, $zero
/* 0518 */ sb     $zero, 0x1B($t8)
/* 051C */ lw     $a2, 0x108($v0)
/* 0520 */ lw     $t9, 0x0($t9)
/* 0524 */ sw     $a0, 0x30($sp)
/* 0528 */ sw     $v0, 0x2C($sp)
/* 052C */ sw     $zero, 0x14($sp)
/* 0530 */ sw     $zero, 0x10($sp)
/* 0534 */ lw     $t0, 0x0($t9)
/* 0538 */ lw     $t9, 0x4($t0)  # gDLL_newlfx[0]
/* 053C */ jalr   $t9
/* 0540 */ nop
/* 0544 */ lw     $gp, 0x20($sp)
/* 0548 */ lw     $v0, 0x2C($sp)
/* 054C */ lw     $t9, GOT_mmFree($gp)
/* 0550 */ lw     $a0, 0x108($v0)
/* 0554 */ jalr   $t9
/* 0558 */ nop
/* 055C */ lw     $gp, 0x20($sp)
/* 0560 */ lw     $a0, 0x30($sp)
.L564:
/* 0564 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0568 */ addiu  $a1, $zero, 0x1E
/* 056C */ jalr   $t9
/* 0570 */ nop
/* 0574 */ lw     $gp, 0x20($sp)
/* 0578 */ lw     $ra, 0x24($sp)
/* 057C */ addiu  $sp, $sp, 0x30
/* 0580 */ jr     $ra
/* 0584 */ nop

# export 5
glabel LFXEmitter_getModelFlags
/* 0588 */ sw     $a0, 0x0($sp)
/* 058C */ or     $v0, $zero, $zero
/* 0590 */ jr     $ra
/* 0594 */ nop

# export 6
glabel LFXEmitter_getStateSize
/* 0598 */ sw     $a0, 0x0($sp)
/* 059C */ sw     $a1, 0x4($sp)
/* 05A0 */ addiu  $v0, $zero, 0x124
/* 05A4 */ jr     $ra
/* 05A8 */ nop

# copies a light description with its two sets of values
glabel LFXEmitter_copySettings
/* 05AC */ lhu    $t6, 0x0($a0)
/* 05B0 */ addiu  $v0, $zero, 0x2
/* 05B4 */ addu   $a2, $a0, $v0
/* 05B8 */ sh     $t6, 0x0($a1)
/* 05BC */ lhu    $t7, 0x2($a0)
/* 05C0 */ addu   $v1, $a1, $v0
/* 05C4 */ sh     $t7, 0x2($a1)
/* 05C8 */ lh     $t8, 0x4($a0)
/* 05CC */ sh     $t8, 0x4($a1)
/* 05D0 */ lh     $t9, 0x6($a0)
/* 05D4 */ sh     $t9, 0x6($a1)
/* 05D8 */ lh     $t0, 0x8($a0)
/* 05DC */ sh     $t0, 0x8($a1)
/* 05E0 */ lh     $t1, 0xA($a0)
/* 05E4 */ sh     $t1, 0xA($a1)
/* 05E8 */ lh     $t2, 0xC($a0)
/* 05EC */ sh     $t2, 0xC($a1)
/* 05F0 */ lhu    $t3, 0xE($a0)
/* 05F4 */ sh     $t3, 0xE($a1)
/* 05F8 */ lhu    $t4, 0x10($a0)
/* 05FC */ sh     $t4, 0x10($a1)
/* 0600 */ lbu    $t5, 0x12($a0)
/* 0604 */ sb     $t5, 0x12($a1)
/* 0608 */ lbu    $t6, 0x13($a0)
/* 060C */ sb     $t6, 0x13($a1)
/* 0610 */ lbu    $t7, 0x1B($a0)
/* 0614 */ sb     $t7, 0x1B($a1)
/* 0618 */ lbu    $t8, 0x1C($a0)
/* 061C */ sb     $t8, 0x1C($a1)
/* 0620 */ lbu    $t9, 0x1D($a0)
/* 0624 */ sb     $t9, 0x1D($a1)
/* 0628 */ lbu    $t0, 0x1E($a0)
/* 062C */ sb     $t0, 0x1E($a1)
/* 0630 */ lbu    $t1, 0x1F($a0)
/* 0634 */ sb     $t1, 0x1F($a1)
/* 0638 */ lbu    $t2, 0x20($a0)
/* 063C */ sb     $t2, 0x20($a1)
/* 0640 */ lbu    $t3, 0x21($a0)
/* 0644 */ sb     $t3, 0x21($a1)
/* 0648 */ lbu    $t4, 0x22($a0)
/* 064C */ sb     $t4, 0x22($a1)
/* 0650 */ lbu    $t5, 0x15($a0)
/* 0654 */ sb     $t5, 0x15($a1)
/* 0658 */ lbu    $t6, 0x23($a0)
/* 065C */ sb     $t6, 0x23($a1)
/* 0660 */ lbu    $t7, 0x16($a0)
/* 0664 */ sb     $t7, 0x16($a1)
/* 0668 */ lbu    $t8, 0x24($a0)
/* 066C */ sb     $t8, 0x24($a1)
/* 0670 */ lbu    $t9, 0x15($a2)
/* 0674 */ sb     $t9, 0x15($v1)
/* 0678 */ lbu    $t0, 0x23($a2)
/* 067C */ sb     $t0, 0x23($v1)
/* 0680 */ lbu    $t1, 0x16($a2)
/* 0684 */ sb     $t1, 0x16($v1)
/* 0688 */ lbu    $t2, 0x24($a2)
/* 068C */ sb     $t2, 0x24($v1)
/* 0690 */ lbu    $t3, 0x17($a2)
/* 0694 */ sb     $t3, 0x17($v1)
/* 0698 */ lbu    $t4, 0x25($a2)
/* 069C */ sb     $t4, 0x25($v1)
/* 06A0 */ lbu    $t5, 0x18($a2)
/* 06A4 */ sb     $t5, 0x18($v1)
/* 06A8 */ lbu    $t6, 0x26($a2)
/* 06AC */ sb     $t6, 0x26($v1)
/* 06B0 */ jr     $ra
/* 06B4 */ nop

# number of its light, or -1
# export 7
glabel LFXEmitter_getLight
/* 06B8 */ lw     $v0, 0xB8($a0)
/* 06BC */ lw     $v1, 0x108($v0)
/* 06C0 */ addiu  $v0, $zero, -0x1
/* 06C4 */ beqz   $v1, .L6D4
/* 06C8 */ nop
/* 06CC */ jr     $ra
/* 06D0 */ lhu    $v0, 0x10($v1)
.L6D4:
/* 06D4 */ jr     $ra
/* 06D8 */ nop

# sets the range of its light if it has one
# export 8
glabel LFXEmitter_setRange
/* 06DC */ lui    $gp, 0x0
/* 06E0 */ ori    $gp, $gp, 0x0
/* 06E4 */ nop
/* 06E8 */ addiu  $sp, $sp, -0x20
/* 06EC */ mtc1   $a1, $f12
/* 06F0 */ sw     $ra, 0x1C($sp)
/* 06F4 */ sw     $gp, 0x18($sp)
/* 06F8 */ lw     $v0, 0xB8($a0)
/* 06FC */ lw     $v1, 0x108($v0)
/* 0700 */ or     $v0, $zero, $zero
/* 0704 */ beqz   $v1, .L748
/* 0708 */ nop
/* 070C */ lw     $t9, GOT_gDLL_newlfx($gp)
/* 0710 */ trunc.w.s $f4, $f12
/* 0714 */ lhu    $a0, 0x10($v1)
/* 0718 */ lw     $t9, 0x0($t9)
/* 071C */ or     $a1, $zero, $zero
/* 0720 */ mfc1   $a2, $f4
/* 0724 */ lw     $t0, 0x0($t9)
/* 0728 */ sll    $t7, $a2, 16
/* 072C */ lw     $t9, 0x1C($t0)  # gDLL_newlfx[6]
/* 0730 */ sra    $a2, $t7, 16
/* 0734 */ jalr   $t9
/* 0738 */ nop
/* 073C */ lw     $gp, 0x18($sp)
/* 0740 */ b      .L748
/* 0744 */ addiu  $v0, $zero, 0x1
.L748:
/* 0748 */ lw     $ra, 0x1C($sp)
/* 074C */ addiu  $sp, $sp, 0x20
/* 0750 */ jr     $ra
/* 0754 */ nop
/* 0758 */ nop
/* 075C */ nop

dll_rodata
ro_0:
    .word 0xBC23D70A  # -0.01f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0xE
bss_E: .space 0x22
