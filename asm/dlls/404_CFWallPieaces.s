# DLL 404 (id 0x80C3): CFWallPieaces (objects: CFWallPieaces, CFExplodePieces, CFExplodeTunnPi, CCrockDoorPiece, CCgrassfloorPie, CCexplodedoorPi, DFdebris2piece, DFdebris1piece ... (11))
# text 0xA30, rodata 0x50, data 0x0, bss 0x0
.include "dll.inc"

dll_header 8, 1, 0
dll_ctor   CFWallPieaces_ctor
dll_dtor   CFWallPieaces_dtor
dll_export CFWallPieaces_setup  # 0
dll_export CFWallPieaces_control  # 1
dll_export CFWallPieaces_update  # 2
dll_export CFWallPieaces_print  # 3
dll_export CFWallPieaces_free  # 4
dll_export CFWallPieaces_getModelFlags  # 5
dll_export CFWallPieaces_getStateSize  # 6
dll_export CFWallPieaces_getState  # 7
dll_header_end

dll_got
got_import D_8008C950, 0x10
got_import D_8008C958, 0x14
got_import objDrawModel, 0x18
got_import hitTrackHeightBelow, 0x1C
got_import mathRnd, 0x20
dll_gp_relocs
    .word CFWallPieaces_setup
    .word CFWallPieaces_control
    .word CFWallPieaces_updateFade
    .word CFWallPieaces_updateMotion
    .word CFWallPieaces_print
    .word CFWallPieaces_initMotion
    .word CFWallPieaces_init
dll_data_relocs
dll_got_end

dll_text

glabel CFWallPieaces_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFWallPieaces_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFWallPieaces_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ lbu    $t6, 0x18($a1)
/* 0034 */ lw     $t9, GOT_text($gp)
/* 0038 */ lw     $a3, 0xB8($a0)
/* 003C */ sb     $t6, 0xAD($a0)
/* 0040 */ addiu  $t9, $t9, %lo(CFWallPieaces_init)
/* 0044 */ sw     $a1, 0x2C($sp)
/* 0048 */ jalr   $t9
/* 004C */ sw     $a3, 0x24($sp)
/* 0050 */ lw     $a1, 0x2C($sp)
/* 0054 */ lw     $gp, 0x18($sp)
/* 0058 */ lw     $a3, 0x24($sp)
/* 005C */ lh     $t7, 0x20($a1)
/* 0060 */ addiu  $t3, $zero, 0x1
/* 0064 */ bnez   $t7, .LA8
/* 0068 */ nop
/* 006C */ lh     $t8, 0x22($a1)
/* 0070 */ bnez   $t8, .LA8
/* 0074 */ nop
/* 0078 */ lh     $t9, 0x24($a1)
/* 007C */ bnez   $t9, .LA8
/* 0080 */ nop
/* 0084 */ lh     $t0, 0x26($a1)
/* 0088 */ bnez   $t0, .LA8
/* 008C */ nop
/* 0090 */ lh     $t1, 0x28($a1)
/* 0094 */ bnez   $t1, .LA8
/* 0098 */ nop
/* 009C */ lh     $t2, 0x2A($a1)
/* 00A0 */ beql   $t2, $zero, .LB4
/* 00A4 */ sb     $zero, 0x69($a3)
.LA8:
/* 00A8 */ b      .LB4
/* 00AC */ sb     $t3, 0x69($a3)
/* 00B0 */ sb     $zero, 0x69($a3)
.LB4:
/* 00B4 */ lw     $ra, 0x1C($sp)
/* 00B8 */ addiu  $sp, $sp, 0x28
/* 00BC */ jr     $ra
/* 00C0 */ nop

# export 1
glabel CFWallPieaces_control
/* 00C4 */ lui    $gp, 0x0
/* 00C8 */ ori    $gp, $gp, 0x0
/* 00CC */ nop
/* 00D0 */ addiu  $sp, $sp, -0x28
/* 00D4 */ sw     $ra, 0x1C($sp)
/* 00D8 */ sw     $gp, 0x18($sp)
/* 00DC */ lw     $a1, 0xB8($a0)
/* 00E0 */ addiu  $at, $zero, 0x1
/* 00E4 */ lbu    $v0, 0x69($a1)
/* 00E8 */ beqz   $v0, .L134
/* 00EC */ nop
/* 00F0 */ beq    $v0, $at, .L108
/* 00F4 */ addiu  $at, $zero, 0x2
/* 00F8 */ beq    $v0, $at, .L134
/* 00FC */ nop
/* 0100 */ b      .L134
/* 0104 */ nop
.L108:
/* 0108 */ lw     $t9, GOT_text($gp)
/* 010C */ sw     $a0, 0x28($sp)
/* 0110 */ sw     $a1, 0x24($sp)
/* 0114 */ addiu  $t9, $t9, %lo(CFWallPieaces_updateMotion)
/* 0118 */ jalr   $t9
/* 011C */ nop
/* 0120 */ lw     $gp, 0x18($sp)
/* 0124 */ lw     $a0, 0x28($sp)
/* 0128 */ beqz   $v0, .L134
/* 012C */ lw     $a1, 0x24($sp)
/* 0130 */ sb     $zero, 0x69($a1)
.L134:
/* 0134 */ lw     $t9, GOT_text($gp)
/* 0138 */ sw     $a1, 0x24($sp)
/* 013C */ addiu  $t9, $t9, %lo(CFWallPieaces_updateFade)
/* 0140 */ jalr   $t9
/* 0144 */ nop
/* 0148 */ lw     $gp, 0x18($sp)
/* 014C */ beqz   $v0, .L15C
/* 0150 */ lw     $a1, 0x24($sp)
/* 0154 */ addiu  $t6, $zero, 0x2
/* 0158 */ sb     $t6, 0x69($a1)
.L15C:
/* 015C */ lw     $ra, 0x1C($sp)
/* 0160 */ addiu  $sp, $sp, 0x28
/* 0164 */ jr     $ra
/* 0168 */ nop

# Lifetime: fades during the last 255 ticks, then hides the piece.
glabel CFWallPieaces_updateFade
/* 016C */ lui    $gp, 0x0
/* 0170 */ ori    $gp, $gp, 0x0
/* 0174 */ nop
/* 0178 */ addiu  $a2, $zero, -0x1
/* 017C */ lw     $v0, 0x5C($a1)
/* 0180 */ beql   $a2, $v0, .L1D8
/* 0184 */ or     $v0, $zero, $zero
/* 0188 */ lw     $t7, GOT_D_8008C950($gp)
/* 018C */ lw     $t6, 0x58($a1)
/* 0190 */ lbu    $t7, 0x0($t7)
/* 0194 */ addu   $v1, $t6, $t7
/* 0198 */ slt    $at, $v1, $v0
/* 019C */ bnez   $at, .L1C0
/* 01A0 */ sw     $v1, 0x58($a1)
/* 01A4 */ sw     $a2, 0x5C($a1)
/* 01A8 */ lh     $t9, 0x6($a0)
/* 01AC */ sb     $zero, 0x36($a0)
/* 01B0 */ addiu  $v0, $zero, 0x1
/* 01B4 */ ori    $t0, $t9, 0x4000
/* 01B8 */ jr     $ra
/* 01BC */ sh     $t0, 0x6($a0)
.L1C0:
/* 01C0 */ subu   $a1, $v0, $v1
/* 01C4 */ slti   $at, $a1, 0xFF
/* 01C8 */ beql   $at, $zero, .L1D8
/* 01CC */ or     $v0, $zero, $zero
/* 01D0 */ sb     $a1, 0x36($a0)
/* 01D4 */ or     $v0, $zero, $zero
.L1D8:
/* 01D8 */ jr     $ra
/* 01DC */ nop

# Flight, spin and bounce with half the speed; true when it lies still.
glabel CFWallPieaces_updateMotion
/* 01E0 */ lui    $gp, 0x0
/* 01E4 */ ori    $gp, $gp, 0x0
/* 01E8 */ nop
/* 01EC */ lw     $v1, GOT_D_8008C958($gp)
/* 01F0 */ lwc1   $f4, 0x0($v1)
/* 01F4 */ lwc1   $f6, 0x30($a1)
/* 01F8 */ lwc1   $f10, 0x24($a0)
/* 01FC */ lui    $at, 0x3F00
/* 0200 */ mul.s  $f8, $f4, $f6
/* 0204 */ add.s  $f16, $f10, $f8
/* 0208 */ lwc1   $f10, 0x28($a0)
/* 020C */ swc1   $f16, 0x24($a0)
/* 0210 */ lwc1   $f18, 0x0($v1)
/* 0214 */ lwc1   $f4, 0x34($a1)
/* 0218 */ mul.s  $f6, $f18, $f4
/* 021C */ add.s  $f8, $f10, $f6
/* 0220 */ lwc1   $f10, 0x2C($a0)
/* 0224 */ swc1   $f8, 0x28($a0)
/* 0228 */ lwc1   $f16, 0x0($v1)
/* 022C */ lwc1   $f18, 0x38($a1)
/* 0230 */ mul.s  $f4, $f16, $f18
/* 0234 */ add.s  $f6, $f10, $f4
/* 0238 */ swc1   $f6, 0x2C($a0)
/* 023C */ lwc1   $f8, 0x0($v1)
/* 0240 */ lwc1   $f16, 0x24($a1)
/* 0244 */ lwc1   $f10, 0x18($a1)
/* 0248 */ mul.s  $f18, $f8, $f16
/* 024C */ lwc1   $f8, 0x28($a1)
/* 0250 */ add.s  $f4, $f10, $f18
/* 0254 */ lwc1   $f10, 0x1C($a1)
/* 0258 */ swc1   $f4, 0x18($a1)
/* 025C */ lwc1   $f6, 0x0($v1)
/* 0260 */ mul.s  $f16, $f6, $f8
/* 0264 */ lwc1   $f6, 0x2C($a1)
/* 0268 */ add.s  $f18, $f10, $f16
/* 026C */ lwc1   $f10, 0x20($a1)
/* 0270 */ swc1   $f18, 0x1C($a1)
/* 0274 */ lwc1   $f4, 0x0($v1)
/* 0278 */ mul.s  $f8, $f4, $f6
/* 027C */ add.s  $f16, $f10, $f8
/* 0280 */ swc1   $f16, 0x20($a1)
/* 0284 */ lwc1   $f4, 0x0($v1)
/* 0288 */ lwc1   $f18, 0x24($a0)
/* 028C */ lwc1   $f10, 0xC($a0)
/* 0290 */ lwc1   $f0, 0x28($a0)
/* 0294 */ mul.s  $f6, $f18, $f4
/* 0298 */ lwc1   $f16, 0x10($a0)
/* 029C */ add.s  $f8, $f10, $f6
/* 02A0 */ lwc1   $f6, 0x2C($a0)
/* 02A4 */ swc1   $f8, 0xC($a0)
/* 02A8 */ lwc1   $f18, 0x0($v1)
/* 02AC */ mul.s  $f4, $f0, $f18
/* 02B0 */ add.s  $f10, $f16, $f4
/* 02B4 */ lwc1   $f16, 0x14($a0)
/* 02B8 */ swc1   $f10, 0x10($a0)
/* 02BC */ lwc1   $f8, 0x0($v1)
/* 02C0 */ lwc1   $f10, 0x10($a0)
/* 02C4 */ mul.s  $f18, $f6, $f8
/* 02C8 */ add.s  $f4, $f16, $f18
/* 02CC */ swc1   $f4, 0x14($a0)
/* 02D0 */ lwc1   $f6, 0x54($a1)
/* 02D4 */ c.lt.s $f10, $f6
/* 02D8 */ nop
/* 02DC */ bc1fl  .L420
/* 02E0 */ lbu    $t0, 0x66($a1)
/* 02E4 */ mtc1   $at, $f16
/* 02E8 */ neg.s  $f8, $f0
/* 02EC */ lw     $at, GOT_ro($gp)
/* 02F0 */ mul.s  $f18, $f8, $f16
/* 02F4 */ mtc1   $zero, $f2
/* 02F8 */ swc1   $f18, 0x28($a0)
/* 02FC */ lwc1   $f10, 0x2C($a1)
/* 0300 */ lwc1   $f4, %lo(ro_3C)($at)
/* 0304 */ neg.s  $f6, $f10
/* 0308 */ swc1   $f4, 0x34($a1)
/* 030C */ swc1   $f6, 0x2C($a1)
/* 0310 */ lwc1   $f0, 0x28($a0)
/* 0314 */ c.lt.s $f2, $f0
/* 0318 */ nop
/* 031C */ bc1fl  .L338
/* 0320 */ c.eq.s $f2, $f0
/* 0324 */ lbu    $t6, 0x66($a1)
/* 0328 */ andi   $t7, $t6, 0x4
/* 032C */ bnez   $t7, .L344
/* 0330 */ nop
/* 0334 */ c.eq.s $f2, $f0
.L338:
/* 0338 */ nop
/* 033C */ bc1fl  .L410
/* 0340 */ lbu    $t8, 0x66($a1)
.L344:
/* 0344 */ lw     $at, GOT_ro($gp)
/* 0348 */ mtc1   $zero, $f14
/* 034C */ lwc1   $f12, %lo(ro_40)($at)
/* 0350 */ swc1   $f2, 0x34($a1)
/* 0354 */ swc1   $f2, 0x2C($a1)
/* 0358 */ swc1   $f2, 0x20($a1)
/* 035C */ swc1   $f2, 0x28($a1)
/* 0360 */ swc1   $f2, 0x1C($a1)
/* 0364 */ swc1   $f2, 0x24($a1)
/* 0368 */ swc1   $f2, 0x18($a1)
/* 036C */ swc1   $f2, 0x28($a0)
/* 0370 */ lwc1   $f8, 0x30($a1)
/* 0374 */ mul.s  $f16, $f8, $f12
/* 0378 */ swc1   $f16, 0x30($a1)
/* 037C */ lwc1   $f18, 0x24($a0)
/* 0380 */ mul.s  $f4, $f18, $f12
/* 0384 */ swc1   $f4, 0x24($a0)
/* 0388 */ lwc1   $f10, 0x38($a1)
/* 038C */ mul.s  $f6, $f10, $f12
/* 0390 */ swc1   $f6, 0x38($a1)
/* 0394 */ lwc1   $f8, 0x2C($a0)
/* 0398 */ lwc1   $f0, 0x24($a0)
/* 039C */ mul.s  $f16, $f8, $f12
/* 03A0 */ c.le.s $f14, $f0
/* 03A4 */ nop
/* 03A8 */ bc1f   .L3B8
/* 03AC */ swc1   $f16, 0x2C($a0)
/* 03B0 */ b      .L3BC
/* 03B4 */ mov.s  $f2, $f0
.L3B8:
/* 03B8 */ neg.s  $f2, $f0
.L3BC:
/* 03BC */ lw     $at, GOT_ro($gp)
/* 03C0 */ lwc1   $f12, %lo(ro_44)($at)
/* 03C4 */ c.lt.s $f2, $f12
/* 03C8 */ nop
/* 03CC */ bc1fl  .L410
/* 03D0 */ lbu    $t8, 0x66($a1)
/* 03D4 */ lwc1   $f0, 0x2C($a0)
/* 03D8 */ c.le.s $f14, $f0
/* 03DC */ nop
/* 03E0 */ bc1fl  .L3F4
/* 03E4 */ neg.s  $f2, $f0
/* 03E8 */ b      .L3F4
/* 03EC */ mov.s  $f2, $f0
/* 03F0 */ neg.s  $f2, $f0
.L3F4:
/* 03F4 */ c.lt.s $f2, $f12
/* 03F8 */ nop
/* 03FC */ bc1fl  .L410
/* 0400 */ lbu    $t8, 0x66($a1)
/* 0404 */ jr     $ra
/* 0408 */ addiu  $v0, $zero, 0x1
/* 040C */ lbu    $t8, 0x66($a1)
.L410:
/* 0410 */ ori    $t9, $t8, 0x4
/* 0414 */ b      .L428
/* 0418 */ sb     $t9, 0x66($a1)
/* 041C */ lbu    $t0, 0x66($a1)
.L420:
/* 0420 */ andi   $t1, $t0, 0xFFFB
/* 0424 */ sb     $t1, 0x66($a1)
.L428:
/* 0428 */ lh     $t2, 0x0($a0)
/* 042C */ lwc1   $f18, 0x18($a1)
/* 0430 */ lwc1   $f4, 0x0($v1)
/* 0434 */ mtc1   $t2, $f6
/* 0438 */ lh     $t5, 0x2($a0)
/* 043C */ mul.s  $f10, $f18, $f4
/* 0440 */ lh     $t8, 0x4($a0)
/* 0444 */ or     $v0, $zero, $zero
/* 0448 */ cvt.s.w $f8, $f6
/* 044C */ add.s  $f16, $f8, $f10
/* 0450 */ mtc1   $t5, $f10
/* 0454 */ trunc.w.s $f18, $f16
/* 0458 */ cvt.s.w $f16, $f10
/* 045C */ mfc1   $t4, $f18
/* 0460 */ nop
/* 0464 */ sh     $t4, 0x0($a0)
/* 0468 */ lwc1   $f6, 0x0($v1)
/* 046C */ lwc1   $f4, 0x1C($a1)
/* 0470 */ mul.s  $f8, $f4, $f6
/* 0474 */ add.s  $f18, $f16, $f8
/* 0478 */ mtc1   $t8, $f8
/* 047C */ trunc.w.s $f4, $f18
/* 0480 */ cvt.s.w $f18, $f8
/* 0484 */ mfc1   $t7, $f4
/* 0488 */ nop
/* 048C */ sh     $t7, 0x2($a0)
/* 0490 */ lwc1   $f10, 0x0($v1)
/* 0494 */ lwc1   $f6, 0x20($a1)
/* 0498 */ mul.s  $f16, $f6, $f10
/* 049C */ add.s  $f4, $f18, $f16
/* 04A0 */ trunc.w.s $f6, $f4
/* 04A4 */ mfc1   $t0, $f6
/* 04A8 */ nop
/* 04AC */ sh     $t0, 0x4($a0)
/* 04B0 */ jr     $ra
/* 04B4 */ nop

# export 2
glabel CFWallPieaces_update
/* 04B8 */ sw     $a0, 0x0($sp)
/* 04BC */ jr     $ra
/* 04C0 */ nop

# export 3
glabel CFWallPieaces_print
/* 04C4 */ lui    $gp, 0x0
/* 04C8 */ ori    $gp, $gp, 0x0
/* 04CC */ nop
/* 04D0 */ addiu  $sp, $sp, -0x28
/* 04D4 */ sw     $ra, 0x24($sp)
/* 04D8 */ sw     $gp, 0x20($sp)
/* 04DC */ lb     $t6, 0x3F($sp)
/* 04E0 */ lw     $t7, 0x38($sp)
/* 04E4 */ lui    $at, 0x3F80
/* 04E8 */ beql   $t6, $zero, .L50C
/* 04EC */ lw     $ra, 0x24($sp)
/* 04F0 */ lw     $t9, GOT_objDrawModel($gp)
/* 04F4 */ mtc1   $at, $f18
/* 04F8 */ sw     $t7, 0x10($sp)
/* 04FC */ jalr   $t9
/* 0500 */ swc1   $f18, 0x14($sp)
/* 0504 */ lw     $gp, 0x20($sp)
/* 0508 */ lw     $ra, 0x24($sp)
.L50C:
/* 050C */ addiu  $sp, $sp, 0x28
/* 0510 */ jr     $ra
/* 0514 */ nop

# export 4
glabel CFWallPieaces_free
/* 0518 */ sw     $a0, 0x0($sp)
/* 051C */ sw     $a1, 0x4($sp)
/* 0520 */ jr     $ra
/* 0524 */ nop

# export 5
glabel CFWallPieaces_getModelFlags
/* 0528 */ lw     $v1, 0x4C($a0)
/* 052C */ lbu    $v0, 0x18($v1)
/* 0530 */ sll    $t6, $v0, 11
/* 0534 */ ori    $v0, $t6, 0x400
/* 0538 */ jr     $ra
/* 053C */ nop

# export 6
glabel CFWallPieaces_getStateSize
/* 0540 */ sw     $a0, 0x0($sp)
/* 0544 */ sw     $a1, 0x4($sp)
/* 0548 */ addiu  $v0, $zero, 0x6C
/* 054C */ jr     $ra
/* 0550 */ nop

# Export: state byte 0x69 (1 = flying, 2 = gone).
# export 7
glabel CFWallPieaces_getState
/* 0554 */ lw     $v1, 0xB8($a0)
/* 0558 */ lbu    $v0, 0x69($v1)
/* 055C */ jr     $ra
/* 0560 */ nop

# Reads position, speed, spin, floor and lifetime from the placement.
glabel CFWallPieaces_initMotion
/* 0564 */ lui    $gp, 0x0
/* 0568 */ ori    $gp, $gp, 0x0
/* 056C */ nop
/* 0570 */ addiu  $sp, $sp, -0x38
/* 0574 */ lui    $at, 0x42C8
/* 0578 */ sw     $s1, 0x24($sp)
/* 057C */ sw     $s0, 0x20($sp)
/* 0580 */ mtc1   $at, $f2
/* 0584 */ or     $s0, $a2, $zero
/* 0588 */ or     $s1, $a1, $zero
/* 058C */ sw     $ra, 0x2C($sp)
/* 0590 */ sw     $gp, 0x28($sp)
/* 0594 */ mtc1   $zero, $f4
/* 0598 */ lui    $at, 0x4120
/* 059C */ addiu  $t5, $sp, 0x34
/* 05A0 */ swc1   $f4, 0x34($sp)
/* 05A4 */ lwc1   $f8, 0xC($s1)
/* 05A8 */ lwc1   $f0, 0x8($a0)
/* 05AC */ lwc1   $f6, 0x8($s0)
/* 05B0 */ mul.s  $f10, $f8, $f0
/* 05B4 */ add.s  $f16, $f6, $f10
/* 05B8 */ swc1   $f16, 0xC($a0)
/* 05BC */ lwc1   $f4, 0x10($s1)
/* 05C0 */ lwc1   $f18, 0xC($s0)
/* 05C4 */ mul.s  $f8, $f4, $f0
/* 05C8 */ add.s  $f6, $f18, $f8
/* 05CC */ swc1   $f6, 0x10($a0)
/* 05D0 */ lwc1   $f16, 0x14($s1)
/* 05D4 */ lwc1   $f10, 0x10($s0)
/* 05D8 */ mul.s  $f4, $f16, $f0
/* 05DC */ add.s  $f18, $f10, $f4
/* 05E0 */ swc1   $f18, 0x14($a0)
/* 05E4 */ lh     $t6, 0x1A($s0)
/* 05E8 */ sh     $t6, 0x0($a0)
/* 05EC */ lh     $t7, 0x1C($s0)
/* 05F0 */ sh     $t7, 0x2($a0)
/* 05F4 */ lh     $t8, 0x1E($s0)
/* 05F8 */ sh     $t8, 0x4($a0)
/* 05FC */ lh     $t9, 0x20($s0)
/* 0600 */ mtc1   $t9, $f8
/* 0604 */ nop
/* 0608 */ cvt.s.w $f6, $f8
/* 060C */ div.s  $f16, $f6, $f2
/* 0610 */ swc1   $f16, 0x24($a0)
/* 0614 */ lh     $t0, 0x22($s0)
/* 0618 */ mtc1   $t0, $f10
/* 061C */ nop
/* 0620 */ cvt.s.w $f4, $f10
/* 0624 */ div.s  $f18, $f4, $f2
/* 0628 */ swc1   $f18, 0x28($a0)
/* 062C */ lh     $t1, 0x24($s0)
/* 0630 */ mtc1   $t1, $f8
/* 0634 */ nop
/* 0638 */ cvt.s.w $f6, $f8
/* 063C */ div.s  $f16, $f6, $f2
/* 0640 */ swc1   $f16, 0x2C($a0)
/* 0644 */ lh     $t2, 0x2C($s0)
/* 0648 */ mtc1   $t2, $f10
/* 064C */ nop
/* 0650 */ cvt.s.w $f4, $f10
/* 0654 */ swc1   $f4, 0x18($s1)
/* 0658 */ lh     $t3, 0x2E($s0)
/* 065C */ mtc1   $t3, $f18
/* 0660 */ nop
/* 0664 */ cvt.s.w $f8, $f18
/* 0668 */ swc1   $f8, 0x1C($s1)
/* 066C */ lh     $t4, 0x30($s0)
/* 0670 */ mtc1   $t4, $f6
/* 0674 */ nop
/* 0678 */ cvt.s.w $f16, $f6
/* 067C */ swc1   $f16, 0x20($s1)
/* 0680 */ lhu    $v0, 0x3A($s0)
/* 0684 */ bnez   $v0, .L6DC
/* 0688 */ sll    $t6, $v0, 16
/* 068C */ lwc1   $f10, 0x10($a0)
/* 0690 */ mtc1   $at, $f4
/* 0694 */ lw     $t9, GOT_hitTrackHeightBelow($gp)
/* 0698 */ lw     $a1, 0xC($a0)
/* 069C */ sub.s  $f18, $f10, $f4
/* 06A0 */ lw     $a3, 0x14($a0)
/* 06A4 */ sw     $a0, 0x38($sp)
/* 06A8 */ sw     $zero, 0x14($sp)
/* 06AC */ mfc1   $a2, $f18
/* 06B0 */ jalr   $t9
/* 06B4 */ sw     $t5, 0x10($sp)
/* 06B8 */ lw     $a0, 0x38($sp)
/* 06BC */ lwc1   $f6, 0x34($sp)
/* 06C0 */ lui    $at, 0x4120
/* 06C4 */ lwc1   $f8, 0x10($a0)
/* 06C8 */ mtc1   $at, $f2
/* 06CC */ lw     $gp, 0x28($sp)
/* 06D0 */ sub.s  $f16, $f8, $f6
/* 06D4 */ b      .L6FC
/* 06D8 */ swc1   $f16, 0x54($s1)
.L6DC:
/* 06DC */ sra    $t7, $t6, 16
/* 06E0 */ mtc1   $t7, $f4
/* 06E4 */ lwc1   $f10, 0x10($a0)
/* 06E8 */ lui    $at, 0x4120
/* 06EC */ cvt.s.w $f18, $f4
/* 06F0 */ mtc1   $at, $f2
/* 06F4 */ add.s  $f8, $f10, $f18
/* 06F8 */ swc1   $f8, 0x54($s1)
.L6FC:
/* 06FC */ lh     $t8, 0x32($s0)
/* 0700 */ lui    $at, 0x447A
/* 0704 */ mtc1   $at, $f0
/* 0708 */ mtc1   $t8, $f6
/* 070C */ nop
/* 0710 */ cvt.s.w $f16, $f6
/* 0714 */ div.s  $f4, $f16, $f2
/* 0718 */ swc1   $f4, 0x24($s1)
/* 071C */ lh     $t9, 0x34($s0)
/* 0720 */ mtc1   $t9, $f10
/* 0724 */ addiu  $t9, $zero, -0x1
/* 0728 */ cvt.s.w $f18, $f10
/* 072C */ div.s  $f8, $f18, $f2
/* 0730 */ swc1   $f8, 0x28($s1)
/* 0734 */ lh     $t0, 0x36($s0)
/* 0738 */ mtc1   $t0, $f6
/* 073C */ nop
/* 0740 */ cvt.s.w $f16, $f6
/* 0744 */ div.s  $f4, $f16, $f2
/* 0748 */ swc1   $f4, 0x2C($s1)
/* 074C */ lh     $t1, 0x26($s0)
/* 0750 */ mtc1   $t1, $f10
/* 0754 */ nop
/* 0758 */ cvt.s.w $f18, $f10
/* 075C */ div.s  $f8, $f18, $f0
/* 0760 */ swc1   $f8, 0x30($s1)
/* 0764 */ lh     $t2, 0x28($s0)
/* 0768 */ mtc1   $t2, $f6
/* 076C */ nop
/* 0770 */ cvt.s.w $f16, $f6
/* 0774 */ div.s  $f4, $f16, $f0
/* 0778 */ swc1   $f4, 0x34($s1)
/* 077C */ lh     $t3, 0x2A($s0)
/* 0780 */ sw     $zero, 0x58($s1)
/* 0784 */ mtc1   $t3, $f10
/* 0788 */ nop
/* 078C */ cvt.s.w $f18, $f10
/* 0790 */ div.s  $f8, $f18, $f0
/* 0794 */ swc1   $f8, 0x38($s1)
/* 0798 */ lhu    $t4, 0x38($s0)
/* 079C */ beql   $t4, $zero, .L7F0
/* 07A0 */ sw     $t9, 0x5C($s1)
/* 07A4 */ lw     $t9, GOT_mathRnd($gp)
/* 07A8 */ or     $a0, $zero, $zero
/* 07AC */ addiu  $a1, $zero, 0x64
/* 07B0 */ jalr   $t9
/* 07B4 */ nop
/* 07B8 */ lhu    $t6, 0x38($s0)
/* 07BC */ addiu  $t5, $v0, 0x64
/* 07C0 */ addiu  $at, $zero, 0xC8
/* 07C4 */ multu  $t5, $t6
/* 07C8 */ lw     $gp, 0x28($sp)
/* 07CC */ mflo   $t7
/* 07D0 */ nop
/* 07D4 */ nop
/* 07D8 */ div    $zero, $t7, $at
/* 07DC */ mflo   $t8
/* 07E0 */ sw     $t8, 0x5C($s1)
/* 07E4 */ b      .L7F4
/* 07E8 */ lw     $ra, 0x2C($sp)
/* 07EC */ sw     $t9, 0x5C($s1)
.L7F0:
/* 07F0 */ lw     $ra, 0x2C($sp)
.L7F4:
/* 07F4 */ lw     $s0, 0x20($sp)
/* 07F8 */ lw     $s1, 0x24($sp)
/* 07FC */ jr     $ra
/* 0800 */ addiu  $sp, $sp, 0x38

# Moves the vertices of the model so that its centre is the origin, then initMotion.
glabel CFWallPieaces_init
/* 0804 */ lui    $gp, 0x0
/* 0808 */ ori    $gp, $gp, 0x0
/* 080C */ nop
/* 0810 */ addiu  $sp, $sp, -0x20
/* 0814 */ sw     $s0, 0x14($sp)
/* 0818 */ or     $s0, $a3, $zero
/* 081C */ sw     $ra, 0x1C($sp)
/* 0820 */ sw     $gp, 0x18($sp)
/* 0824 */ sw     $a0, 0x20($sp)
/* 0828 */ sw     $a1, 0x24($sp)
/* 082C */ bnel   $a2, $zero, .L9D8
/* 0830 */ lwc1   $f4, 0x0($s0)
/* 0834 */ mtc1   $zero, $f0
/* 0838 */ or     $a2, $zero, $zero
/* 083C */ or     $a3, $zero, $zero
/* 0840 */ swc1   $f0, 0x0($s0)
/* 0844 */ swc1   $f0, 0x4($s0)
/* 0848 */ swc1   $f0, 0x8($s0)
/* 084C */ lw     $t8, 0x24($sp)
/* 0850 */ lw     $t6, 0x20($sp)
/* 0854 */ or     $t0, $zero, $zero
/* 0858 */ lbu    $t9, 0x18($t8)
/* 085C */ lw     $t7, 0x7C($t6)
/* 0860 */ or     $a0, $zero, $zero
/* 0864 */ sll    $t4, $t9, 2
/* 0868 */ addu   $t5, $t7, $t4
/* 086C */ lw     $a1, 0x0($t5)
/* 0870 */ lw     $t3, 0x0($a1)
/* 0874 */ lh     $v1, 0x62($t3)
/* 0878 */ blez   $v1, .L8B0
/* 087C */ nop
/* 0880 */ lw     $v0, 0x4($t3)
.L884:
/* 0884 */ lh     $t6, 0x0($v0)
/* 0888 */ lh     $t8, 0x2($v0)
/* 088C */ lh     $t9, 0x4($v0)
/* 0890 */ addiu  $a0, $a0, 0x1
/* 0894 */ slt    $at, $a0, $v1
/* 0898 */ addiu  $v0, $v0, 0x10
/* 089C */ addu   $a2, $a2, $t6
/* 08A0 */ addu   $a3, $a3, $t8
/* 08A4 */ bnez   $at, .L884
/* 08A8 */ addu   $t0, $t0, $t9
/* 08AC */ or     $a0, $zero, $zero
.L8B0:
/* 08B0 */ div    $zero, $a2, $v1
/* 08B4 */ bnez   $v1, .L8C0
/* 08B8 */ nop
/* 08BC */ break  7
.L8C0:
/* 08C0 */ addiu  $at, $zero, -0x1
/* 08C4 */ bne    $v1, $at, .L8D8
/* 08C8 */ lui    $at, 0x8000
/* 08CC */ bne    $a2, $at, .L8D8
/* 08D0 */ nop
/* 08D4 */ break  6
.L8D8:
/* 08D8 */ mflo   $a2
/* 08DC */ mtc1   $a2, $f4
/* 08E0 */ lw     $t2, 0x4($a1)
/* 08E4 */ div    $zero, $a3, $v1
/* 08E8 */ bnez   $v1, .L8F4
/* 08EC */ nop
/* 08F0 */ break  7
.L8F4:
/* 08F4 */ addiu  $at, $zero, -0x1
/* 08F8 */ bne    $v1, $at, .L90C
/* 08FC */ lui    $at, 0x8000
/* 0900 */ bne    $a3, $at, .L90C
/* 0904 */ nop
/* 0908 */ break  6
.L90C:
/* 090C */ mflo   $a3
/* 0910 */ mtc1   $a3, $f8
/* 0914 */ lw     $t1, 0x8($a1)
/* 0918 */ div    $zero, $t0, $v1
/* 091C */ bnez   $v1, .L928
/* 0920 */ nop
/* 0924 */ break  7
.L928:
/* 0928 */ addiu  $at, $zero, -0x1
/* 092C */ bne    $v1, $at, .L940
/* 0930 */ lui    $at, 0x8000
/* 0934 */ bne    $t0, $at, .L940
/* 0938 */ nop
/* 093C */ break  6
.L940:
/* 0940 */ mflo   $t0
/* 0944 */ mtc1   $t0, $f16
/* 0948 */ blez   $v1, .L9C0
/* 094C */ cvt.s.w $f6, $f4
/* 0950 */ or     $a1, $zero, $zero
/* 0954 */ or     $v1, $t2, $zero
.L958:
/* 0958 */ lh     $t7, 0x0($v1)
/* 095C */ lh     $t5, 0x2($v1)
/* 0960 */ lh     $t8, 0x4($v1)
/* 0964 */ subu   $t4, $t7, $a2
/* 0968 */ subu   $t6, $t5, $a3
/* 096C */ subu   $t9, $t8, $t0
/* 0970 */ sh     $t4, 0x0($v1)
/* 0974 */ sh     $t6, 0x2($v1)
/* 0978 */ beq    $t1, $t2, .L9A8
/* 097C */ sh     $t9, 0x4($v1)
/* 0980 */ addu   $v0, $t1, $a1
/* 0984 */ lh     $t7, 0x0($v0)
/* 0988 */ lh     $t5, 0x2($v0)
/* 098C */ lh     $t8, 0x4($v0)
/* 0990 */ subu   $t4, $t7, $a2
/* 0994 */ subu   $t6, $t5, $a3
/* 0998 */ subu   $t9, $t8, $t0
/* 099C */ sh     $t4, 0x0($v0)
/* 09A0 */ sh     $t6, 0x2($v0)
/* 09A4 */ sh     $t9, 0x4($v0)
.L9A8:
/* 09A8 */ lh     $t7, 0x62($t3)
/* 09AC */ addiu  $a0, $a0, 0x1
/* 09B0 */ addiu  $a1, $a1, 0x10
/* 09B4 */ slt    $at, $a0, $t7
/* 09B8 */ bnez   $at, .L958
/* 09BC */ addiu  $v1, $v1, 0x10
.L9C0:
/* 09C0 */ cvt.s.w $f10, $f8
/* 09C4 */ swc1   $f6, 0x0($s0)
/* 09C8 */ cvt.s.w $f18, $f16
/* 09CC */ swc1   $f10, 0x4($s0)
/* 09D0 */ swc1   $f18, 0x8($s0)
/* 09D4 */ lwc1   $f4, 0x0($s0)
.L9D8:
/* 09D8 */ lwc1   $f6, 0x4($s0)
/* 09DC */ lwc1   $f8, 0x8($s0)
/* 09E0 */ lw     $t9, GOT_text($gp)
/* 09E4 */ swc1   $f4, 0xC($s0)
/* 09E8 */ swc1   $f6, 0x10($s0)
/* 09EC */ swc1   $f8, 0x14($s0)
/* 09F0 */ addiu  $t9, $t9, %lo(CFWallPieaces_initMotion)
/* 09F4 */ lw     $a2, 0x24($sp)
/* 09F8 */ lw     $a0, 0x20($sp)
/* 09FC */ jalr   $t9
/* 0A00 */ or     $a1, $s0, $zero
/* 0A04 */ lw     $gp, 0x18($sp)
/* 0A08 */ addiu  $t4, $zero, 0xFF
/* 0A0C */ sb     $t4, 0x67($s0)
/* 0A10 */ lw     $ra, 0x1C($sp)
/* 0A14 */ lw     $s0, 0x14($sp)
/* 0A18 */ addiu  $sp, $sp, 0x20
/* 0A1C */ jr     $ra
/* 0A20 */ nop
/* 0A24 */ nop
/* 0A28 */ nop
/* 0A2C */ nop

dll_rodata
ro_0:
    .asciz "phys %i "
    .balign 4
    .asciz " Freeing Physic Obj "
    .balign 4
    .asciz " Hieght From Ground %i "
    .balign 4
ro_3C:
    .word 0xBD8F5C29  # -0.07f
ro_40:
    .word 0x3F19999A  # 0.6f
ro_44:
    .word 0x3E19999A  # 0.15f
    .word 0x00000000
    .word 0x00000000
