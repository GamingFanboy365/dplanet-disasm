# DLL 756 (id 0x8223): DRCollapsePieac (objects: DRCollapsePieac, DRPlatformColla)
# text 0x9D0, rodata 0x30, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DRCollapsePieac_ctor
dll_dtor   DRCollapsePieac_dtor
dll_export DRCollapsePieac_setup  # 0
dll_export DRCollapsePieac_control  # 1
dll_export DRCollapsePieac_update  # 2
dll_export DRCollapsePieac_print  # 3
dll_export DRCollapsePieac_free  # 4
dll_export DRCollapsePieac_getModelFlags  # 5
dll_export DRCollapsePieac_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objHitsOff, 0x14
got_import objHitsOn, 0x18
got_import objFreeObject, 0x1C
got_import objClearAttack, 0x20
got_import objSetAttack, 0x24
got_import bitTableSet, 0x28
got_import D_8008C950, 0x2C
got_import D_8008C958, 0x30
got_import gDLL_partfx, 0x34
got_import camEnableShakeOffset, 0x38
got_import camSetShake, 0x3C
got_import mathRnd, 0x40
got_import gDLL_amsfx, 0x44
got_import dllLoad, 0x48
got_import dllFree, 0x4C
got_import objDrawModel, 0x50
got_import gDLL_modgfx, 0x54
got_import gDLL_expgfx, 0x58
got_import hitTrackHeightBelow, 0x5C
dll_gp_relocs
    .word DRCollapsePieac_setup
    .word DRCollapsePieac_control
    .word DRCollapsePieac_fadeOut
    .word DRCollapsePieac_fall
    .word DRCollapsePieac_print
    .word DRCollapsePieac_free
    .word DRCollapsePieac_startFall
dll_data_relocs
dll_got_end

dll_text

glabel DRCollapsePieac_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DRCollapsePieac_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DRCollapsePieac_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x2C($sp)
/* 0034 */ sw     $a2, 0x30($sp)
/* 0038 */ or     $a3, $a0, $zero
/* 003C */ lw     $t9, GOT_text($gp)
/* 0040 */ lw     $a1, 0xB8($a3)
/* 0044 */ sw     $a3, 0x28($sp)
/* 0048 */ addiu  $t9, $t9, %lo(DRCollapsePieac_startFall)
/* 004C */ or     $a0, $a3, $zero
/* 0050 */ lw     $a2, 0x2C($sp)
/* 0054 */ jalr   $t9
/* 0058 */ sw     $a1, 0x24($sp)
/* 005C */ lw     $gp, 0x18($sp)
/* 0060 */ lw     $t6, 0x2C($sp)
/* 0064 */ lw     $t9, GOT_bitTableGet($gp)
/* 0068 */ lh     $a0, 0x20($t6)
/* 006C */ jalr   $t9
/* 0070 */ nop
/* 0074 */ lw     $gp, 0x18($sp)
/* 0078 */ lw     $a1, 0x24($sp)
/* 007C */ beqz   $v0, .L90
/* 0080 */ lw     $a3, 0x28($sp)
/* 0084 */ addiu  $t7, $zero, 0x3
/* 0088 */ b      .L94
/* 008C */ sb     $t7, 0x21($a1)
.L90:
/* 0090 */ sb     $zero, 0x21($a1)
.L94:
/* 0094 */ lw     $v0, 0x64($a3)
/* 0098 */ beql   $v0, $zero, .LC0
/* 009C */ lw     $t2, 0x2C($sp)
/* 00A0 */ lw     $t8, 0x30($v0)
/* 00A4 */ ori    $t9, $t8, 0xA30
/* 00A8 */ sw     $t9, 0x30($v0)
/* 00AC */ lw     $v0, 0x64($a3)
/* 00B0 */ lw     $t0, 0x30($v0)
/* 00B4 */ ori    $t1, $t0, 0x8000
/* 00B8 */ sw     $t1, 0x30($v0)
/* 00BC */ lw     $t2, 0x2C($sp)
.LC0:
/* 00C0 */ lh     $t3, 0x1C($t2)
/* 00C4 */ beql   $t3, $zero, .LF0
/* 00C8 */ lw     $ra, 0x1C($sp)
/* 00CC */ lh     $t4, 0x6($a3)
/* 00D0 */ or     $a0, $a3, $zero
/* 00D4 */ ori    $t5, $t4, 0x4000
/* 00D8 */ sh     $t5, 0x6($a3)
/* 00DC */ lw     $t9, GOT_objHitsOff($gp)
/* 00E0 */ jalr   $t9
/* 00E4 */ nop
/* 00E8 */ lw     $gp, 0x18($sp)
/* 00EC */ lw     $ra, 0x1C($sp)
.LF0:
/* 00F0 */ addiu  $sp, $sp, 0x28
/* 00F4 */ jr     $ra
/* 00F8 */ nop

# export 1
glabel DRCollapsePieac_control
/* 00FC */ lui    $gp, 0x0
/* 0100 */ ori    $gp, $gp, 0x0
/* 0104 */ nop
/* 0108 */ addiu  $sp, $sp, -0x30
/* 010C */ sw     $s0, 0x18($sp)
/* 0110 */ or     $s0, $a0, $zero
/* 0114 */ sw     $ra, 0x24($sp)
/* 0118 */ sw     $gp, 0x20($sp)
/* 011C */ sw     $s1, 0x1C($sp)
/* 0120 */ lw     $t6, 0x4C($s0)
/* 0124 */ lw     $s1, 0xB8($s0)
/* 0128 */ addiu  $at, $zero, 0x1
/* 012C */ sw     $t6, 0x28($sp)
/* 0130 */ lbu    $v0, 0x21($s1)
/* 0134 */ lw     $t7, 0x28($sp)
/* 0138 */ beql   $v0, $zero, .L164
/* 013C */ lh     $a0, 0x20($t7)
/* 0140 */ beq    $v0, $at, .L1C0
/* 0144 */ addiu  $at, $zero, 0x2
/* 0148 */ beq    $v0, $at, .L1E8
/* 014C */ addiu  $at, $zero, 0x3
/* 0150 */ beq    $v0, $at, .L200
/* 0154 */ or     $a0, $s0, $zero
/* 0158 */ b      .L284
/* 015C */ nop
/* 0160 */ lh     $a0, 0x20($t7)
.L164:
/* 0164 */ addiu  $at, $zero, -0x1
/* 0168 */ beql   $a0, $at, .L188
/* 016C */ addiu  $t8, $zero, 0x3
/* 0170 */ lw     $t9, GOT_bitTableGet($gp)
/* 0174 */ jalr   $t9
/* 0178 */ nop
/* 017C */ beqz   $v0, .L284
/* 0180 */ lw     $gp, 0x20($sp)
/* 0184 */ addiu  $t8, $zero, 0x3
.L188:
/* 0188 */ sb     $t8, 0x21($s1)
/* 018C */ lw     $t9, GOT_objHitsOn($gp)
/* 0190 */ or     $a0, $s0, $zero
/* 0194 */ jalr   $t9
/* 0198 */ nop
/* 019C */ lw     $t9, 0x28($sp)
/* 01A0 */ lw     $gp, 0x20($sp)
/* 01A4 */ lh     $t0, 0x1C($t9)
/* 01A8 */ beqz   $t0, .L284
/* 01AC */ nop
/* 01B0 */ lh     $t1, 0x6($s0)
/* 01B4 */ andi   $t2, $t1, 0xBFFF
/* 01B8 */ b      .L284
/* 01BC */ sh     $t2, 0x6($s0)
.L1C0:
/* 01C0 */ lh     $t3, 0x6($s0)
/* 01C4 */ andi   $t4, $t3, 0x2000
/* 01C8 */ beqz   $t4, .L284
/* 01CC */ nop
/* 01D0 */ lw     $t9, GOT_objFreeObject($gp)
/* 01D4 */ or     $a0, $s0, $zero
/* 01D8 */ jalr   $t9
/* 01DC */ nop
/* 01E0 */ b      .L284
/* 01E4 */ lw     $gp, 0x20($sp)
.L1E8:
/* 01E8 */ lw     $t9, GOT_objClearAttack($gp)
/* 01EC */ or     $a0, $s0, $zero
/* 01F0 */ jalr   $t9
/* 01F4 */ nop
/* 01F8 */ b      .L284
/* 01FC */ lw     $gp, 0x20($sp)
.L200:
/* 0200 */ lw     $t9, GOT_objSetAttack($gp)
/* 0204 */ addiu  $a1, $zero, 0xB
/* 0208 */ addiu  $a2, $zero, 0x1
/* 020C */ jalr   $t9
/* 0210 */ or     $a3, $zero, $zero
/* 0214 */ lw     $gp, 0x20($sp)
/* 0218 */ or     $a0, $s0, $zero
/* 021C */ or     $a1, $s1, $zero
/* 0220 */ lw     $t9, GOT_text($gp)
/* 0224 */ addiu  $t9, $t9, %lo(DRCollapsePieac_fall)
/* 0228 */ jalr   $t9
/* 022C */ nop
/* 0230 */ beqz   $v0, .L284
/* 0234 */ lw     $gp, 0x20($sp)
/* 0238 */ addiu  $t5, $zero, 0x2
/* 023C */ sb     $t5, 0x21($s1)
/* 0240 */ lw     $t6, 0x28($sp)
/* 0244 */ addiu  $at, $zero, -0x1
/* 0248 */ lh     $a0, 0x1E($t6)
/* 024C */ beql   $a0, $at, .L26C
/* 0250 */ lw     $t7, 0x28($sp)
/* 0254 */ lw     $t9, GOT_bitTableSet($gp)
/* 0258 */ addiu  $a1, $zero, 0x1
/* 025C */ jalr   $t9
/* 0260 */ nop
/* 0264 */ lw     $gp, 0x20($sp)
/* 0268 */ lw     $t7, 0x28($sp)
.L26C:
/* 026C */ lh     $t8, 0x1C($t7)
/* 0270 */ bnez   $t8, .L284
/* 0274 */ nop
/* 0278 */ lw     $t9, 0x14($s1)
/* 027C */ addiu  $t0, $t9, -0x7F
/* 0280 */ sw     $t0, 0x10($s1)
.L284:
/* 0284 */ lw     $t9, GOT_text($gp)
/* 0288 */ or     $a0, $s0, $zero
/* 028C */ or     $a1, $s1, $zero
/* 0290 */ addiu  $t9, $t9, %lo(DRCollapsePieac_fadeOut)
/* 0294 */ jalr   $t9
/* 0298 */ nop
/* 029C */ beqz   $v0, .L2B8
/* 02A0 */ lw     $gp, 0x20($sp)
/* 02A4 */ lh     $t1, 0x6($s0)
/* 02A8 */ addiu  $t3, $zero, 0x1
/* 02AC */ ori    $t2, $t1, 0x4000
/* 02B0 */ sh     $t2, 0x6($s0)
/* 02B4 */ sb     $t3, 0x21($s1)
.L2B8:
/* 02B8 */ lw     $t9, GOT_text($gp)
/* 02BC */ or     $a0, $s0, $zero
/* 02C0 */ lw     $a1, 0xC($s1)
/* 02C4 */ addiu  $t9, $t9, %lo(DRCollapsePieac_placeShadow)
/* 02C8 */ jalr   $t9
/* 02CC */ nop
/* 02D0 */ lw     $gp, 0x20($sp)
/* 02D4 */ lw     $ra, 0x24($sp)
/* 02D8 */ lw     $s0, 0x18($sp)
/* 02DC */ lw     $s1, 0x1C($sp)
/* 02E0 */ jr     $ra
/* 02E4 */ addiu  $sp, $sp, 0x30

# puts its shadow at the given height
glabel DRCollapsePieac_placeShadow
/* 02E8 */ mtc1   $a1, $f12
/* 02EC */ nop
/* 02F0 */ lw     $v0, 0x64($a0)
/* 02F4 */ lwc1   $f4, 0xC($a0)
/* 02F8 */ swc1   $f4, 0x20($v0)
/* 02FC */ lwc1   $f6, 0x14($a0)
/* 0300 */ swc1   $f12, 0x24($v0)
/* 0304 */ swc1   $f6, 0x28($v0)
/* 0308 */ jr     $ra
/* 030C */ nop

# counts its time, fades in the last 127 ticks; true at the end
glabel DRCollapsePieac_fadeOut
/* 0310 */ lui    $gp, 0x0
/* 0314 */ ori    $gp, $gp, 0x0
/* 0318 */ nop
/* 031C */ addiu  $sp, $sp, -0x20
/* 0320 */ sw     $ra, 0x1C($sp)
/* 0324 */ sw     $gp, 0x18($sp)
/* 0328 */ or     $a2, $a0, $zero
/* 032C */ addiu  $a3, $zero, -0x1
/* 0330 */ lw     $v0, 0x14($a1)
/* 0334 */ beql   $a3, $v0, .L39C
/* 0338 */ or     $v0, $zero, $zero
/* 033C */ lw     $t7, GOT_D_8008C950($gp)
/* 0340 */ lw     $t6, 0x10($a1)
/* 0344 */ lbu    $t7, 0x0($t7)
/* 0348 */ addu   $v1, $t6, $t7
/* 034C */ slt    $at, $v1, $v0
/* 0350 */ bnez   $at, .L364
/* 0354 */ sw     $v1, 0x10($a1)
/* 0358 */ sw     $a3, 0x14($a1)
/* 035C */ b      .L39C
/* 0360 */ addiu  $v0, $zero, 0x1
.L364:
/* 0364 */ subu   $a0, $v0, $v1
/* 0368 */ slti   $at, $a0, 0x7F
/* 036C */ beql   $at, $zero, .L39C
/* 0370 */ or     $v0, $zero, $zero
/* 0374 */ andi   $t9, $a0, 0xFF
/* 0378 */ slti   $at, $t9, 0x40
/* 037C */ beqz   $at, .L398
/* 0380 */ sb     $a0, 0x36($a2)
/* 0384 */ lw     $t9, GOT_objHitsOff($gp)
/* 0388 */ or     $a0, $a2, $zero
/* 038C */ jalr   $t9
/* 0390 */ nop
/* 0394 */ lw     $gp, 0x18($sp)
.L398:
/* 0398 */ or     $v0, $zero, $zero
.L39C:
/* 039C */ lw     $ra, 0x1C($sp)
/* 03A0 */ addiu  $sp, $sp, 0x20
/* 03A4 */ jr     $ra
/* 03A8 */ nop

# gravity, bounce with camera shake and sound; true when it lies still
glabel DRCollapsePieac_fall
/* 03AC */ lui    $gp, 0x0
/* 03B0 */ ori    $gp, $gp, 0x0
/* 03B4 */ nop
/* 03B8 */ addiu  $sp, $sp, -0x70
/* 03BC */ sw     $s1, 0x2C($sp)
/* 03C0 */ sw     $s0, 0x28($sp)
/* 03C4 */ or     $s0, $a0, $zero
/* 03C8 */ or     $s1, $a1, $zero
/* 03CC */ sw     $ra, 0x34($sp)
/* 03D0 */ sw     $gp, 0x30($sp)
/* 03D4 */ lw     $v1, GOT_D_8008C958($gp)
/* 03D8 */ lw     $t7, GOT_data($gp)
/* 03DC */ addiu  $t6, $sp, 0x68
/* 03E0 */ addiu  $t7, $t7, %lo(data_0)
/* 03E4 */ lw     $at, 0x0($t7)
/* 03E8 */ sw     $at, 0x0($t6)
/* 03EC */ lhu    $at, 0x4($t7)
/* 03F0 */ sh     $at, 0x4($t6)
/* 03F4 */ lw     $at, GOT_ro($gp)
/* 03F8 */ lwc1   $f4, 0x28($s0)
/* 03FC */ lwc1   $f10, 0x24($s0)
/* 0400 */ lwc1   $f6, %lo(ro_18)($at)
/* 0404 */ lui    $at, 0x3F00
/* 0408 */ add.s  $f8, $f4, $f6
/* 040C */ lwc1   $f4, 0xC($s0)
/* 0410 */ swc1   $f8, 0x28($s0)
/* 0414 */ lwc1   $f16, 0x0($v1)
/* 0418 */ lwc1   $f0, 0x28($s0)
/* 041C */ lwc1   $f8, 0x10($s0)
/* 0420 */ mul.s  $f18, $f10, $f16
/* 0424 */ add.s  $f6, $f4, $f18
/* 0428 */ lwc1   $f18, 0x2C($s0)
/* 042C */ swc1   $f6, 0xC($s0)
/* 0430 */ lwc1   $f10, 0x0($v1)
/* 0434 */ mul.s  $f16, $f0, $f10
/* 0438 */ add.s  $f4, $f8, $f16
/* 043C */ lwc1   $f8, 0x14($s0)
/* 0440 */ swc1   $f4, 0x10($s0)
/* 0444 */ lwc1   $f6, 0x0($v1)
/* 0448 */ lwc1   $f4, 0x10($s0)
/* 044C */ mul.s  $f10, $f18, $f6
/* 0450 */ add.s  $f16, $f8, $f10
/* 0454 */ swc1   $f16, 0x14($s0)
/* 0458 */ lwc1   $f18, 0xC($s1)
/* 045C */ c.lt.s $f4, $f18
/* 0460 */ nop
/* 0464 */ bc1fl  .L6A8
/* 0468 */ lbu    $t5, 0x1E($s1)
/* 046C */ mtc1   $at, $f8
/* 0470 */ neg.s  $f6, $f0
/* 0474 */ lw     $at, GOT_ro($gp)
/* 0478 */ mul.s  $f10, $f6, $f8
/* 047C */ lw     $t2, GOT_gDLL_partfx($gp)
/* 0480 */ addiu  $t1, $zero, -0x1
/* 0484 */ or     $a0, $s0, $zero
/* 0488 */ addiu  $a1, $zero, 0x67A
/* 048C */ or     $a2, $zero, $zero
/* 0490 */ addiu  $a3, $zero, 0x1
/* 0494 */ swc1   $f10, 0x28($s0)
/* 0498 */ lwc1   $f4, 0x8($s1)
/* 049C */ lwc1   $f16, %lo(ro_1C)($at)
/* 04A0 */ neg.s  $f18, $f4
/* 04A4 */ swc1   $f16, 0x0($s1)
/* 04A8 */ swc1   $f18, 0x8($s1)
/* 04AC */ lw     $t2, 0x0($t2)
/* 04B0 */ sw     $zero, 0x14($sp)
/* 04B4 */ sw     $t1, 0x10($sp)
/* 04B8 */ lw     $t3, 0x0($t2)
/* 04BC */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 04C0 */ jalr   $t9
/* 04C4 */ nop
/* 04C8 */ lw     $gp, 0x30($sp)
/* 04CC */ lw     $t9, GOT_camEnableShakeOffset($gp)
/* 04D0 */ jalr   $t9
/* 04D4 */ nop
/* 04D8 */ lw     $gp, 0x30($sp)
/* 04DC */ lui    $at, 0x3FC0
/* 04E0 */ mtc1   $at, $f12
/* 04E4 */ lw     $t9, GOT_camSetShake($gp)
/* 04E8 */ jalr   $t9
/* 04EC */ nop
/* 04F0 */ lw     $gp, 0x30($sp)
/* 04F4 */ or     $a0, $zero, $zero
/* 04F8 */ addiu  $a1, $zero, 0x2
/* 04FC */ lw     $t9, GOT_mathRnd($gp)
/* 0500 */ jalr   $t9
/* 0504 */ nop
/* 0508 */ lw     $gp, 0x30($sp)
/* 050C */ sw     $zero, 0x10($sp)
/* 0510 */ sw     $zero, 0x14($sp)
/* 0514 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 0518 */ sw     $zero, 0x18($sp)
/* 051C */ addiu  $a1, $v0, 0x8C0
/* 0520 */ lw     $t5, 0x0($t5)
/* 0524 */ andi   $t4, $a1, 0xFFFF
/* 0528 */ or     $a1, $t4, $zero
/* 052C */ lw     $t8, 0x0($t5)
/* 0530 */ or     $a0, $s0, $zero
/* 0534 */ addiu  $a2, $zero, 0x7F
/* 0538 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 053C */ or     $a3, $zero, $zero
/* 0540 */ jalr   $t9
/* 0544 */ nop
/* 0548 */ mtc1   $zero, $f2
/* 054C */ lwc1   $f0, 0x28($s0)
/* 0550 */ lw     $gp, 0x30($sp)
/* 0554 */ c.lt.s $f2, $f0
/* 0558 */ nop
/* 055C */ bc1fl  .L578
/* 0560 */ c.eq.s $f2, $f0
/* 0564 */ lbu    $t6, 0x1E($s1)
/* 0568 */ andi   $t7, $t6, 0x4
/* 056C */ bnez   $t7, .L584
/* 0570 */ nop
/* 0574 */ c.eq.s $f2, $f0
.L578:
/* 0578 */ nop
/* 057C */ bc1fl  .L694
/* 0580 */ lbu    $t3, 0x1E($s1)
.L584:
/* 0584 */ lw     $at, GOT_ro($gp)
/* 0588 */ mtc1   $zero, $f14
/* 058C */ lwc1   $f12, %lo(ro_20)($at)
/* 0590 */ swc1   $f2, 0x8($s1)
/* 0594 */ swc1   $f2, 0x4($s1)
/* 0598 */ swc1   $f2, 0x0($s1)
/* 059C */ lwc1   $f6, 0x24($s0)
/* 05A0 */ lwc1   $f10, 0x2C($s0)
/* 05A4 */ swc1   $f2, 0x28($s0)
/* 05A8 */ mul.s  $f8, $f6, $f12
/* 05AC */ swc1   $f8, 0x24($s0)
/* 05B0 */ lwc1   $f0, 0x24($s0)
/* 05B4 */ mul.s  $f16, $f10, $f12
/* 05B8 */ c.le.s $f14, $f0
/* 05BC */ nop
/* 05C0 */ bc1f   .L5D0
/* 05C4 */ swc1   $f16, 0x2C($s0)
/* 05C8 */ b      .L5D4
/* 05CC */ mov.s  $f2, $f0
.L5D0:
/* 05D0 */ neg.s  $f2, $f0
.L5D4:
/* 05D4 */ lw     $at, GOT_ro($gp)
/* 05D8 */ lwc1   $f12, %lo(ro_24)($at)
/* 05DC */ c.lt.s $f2, $f12
/* 05E0 */ nop
/* 05E4 */ bc1fl  .L694
/* 05E8 */ lbu    $t3, 0x1E($s1)
/* 05EC */ lwc1   $f0, 0x2C($s0)
/* 05F0 */ lui    $at, 0x4000
/* 05F4 */ addiu  $a0, $zero, 0x104C
/* 05F8 */ c.le.s $f14, $f0
/* 05FC */ nop
/* 0600 */ bc1fl  .L614
/* 0604 */ neg.s  $f2, $f0
/* 0608 */ b      .L614
/* 060C */ mov.s  $f2, $f0
/* 0610 */ neg.s  $f2, $f0
.L614:
/* 0614 */ c.lt.s $f2, $f12
/* 0618 */ nop
/* 061C */ bc1fl  .L694
/* 0620 */ lbu    $t3, 0x1E($s1)
/* 0624 */ lw     $t9, GOT_dllLoad($gp)
/* 0628 */ mtc1   $at, $f4
/* 062C */ addiu  $a1, $zero, 0x1
/* 0630 */ jalr   $t9
/* 0634 */ swc1   $f4, 0x54($sp)
/* 0638 */ addiu  $t0, $zero, -0x1
/* 063C */ addiu  $t1, $sp, 0x68
/* 0640 */ sw     $t1, 0x14($sp)
/* 0644 */ sw     $t0, 0x10($sp)
/* 0648 */ lw     $t2, 0x0($v0)
/* 064C */ lui    $a3, 0x1
/* 0650 */ lw     $gp, 0x30($sp)
/* 0654 */ lw     $t9, 0x4($t2)
/* 0658 */ or     $s1, $v0, $zero
/* 065C */ ori    $a3, $a3, 0x2
/* 0660 */ or     $a0, $s0, $zero
/* 0664 */ or     $a1, $zero, $zero
/* 0668 */ jalr   $t9
/* 066C */ addiu  $a2, $sp, 0x4C
/* 0670 */ lw     $gp, 0x30($sp)
/* 0674 */ or     $a0, $s1, $zero
/* 0678 */ lw     $t9, GOT_dllFree($gp)
/* 067C */ jalr   $t9
/* 0680 */ nop
/* 0684 */ lw     $gp, 0x30($sp)
/* 0688 */ b      .L738
/* 068C */ addiu  $v0, $zero, 0x1
/* 0690 */ lbu    $t3, 0x1E($s1)
.L694:
/* 0694 */ lw     $v1, GOT_D_8008C958($gp)
/* 0698 */ ori    $t4, $t3, 0x4
/* 069C */ b      .L6B0
/* 06A0 */ sb     $t4, 0x1E($s1)
/* 06A4 */ lbu    $t5, 0x1E($s1)
.L6A8:
/* 06A8 */ andi   $t8, $t5, 0xFFFB
/* 06AC */ sb     $t8, 0x1E($s1)
.L6B0:
/* 06B0 */ lh     $t6, 0x0($s0)
/* 06B4 */ lwc1   $f18, 0x0($s1)
/* 06B8 */ lwc1   $f6, 0x0($v1)
/* 06BC */ mtc1   $t6, $f10
/* 06C0 */ lh     $t1, 0x2($s0)
/* 06C4 */ mul.s  $f8, $f18, $f6
/* 06C8 */ lh     $t3, 0x4($s0)
/* 06CC */ or     $v0, $zero, $zero
/* 06D0 */ cvt.s.w $f16, $f10
/* 06D4 */ add.s  $f4, $f16, $f8
/* 06D8 */ mtc1   $t1, $f8
/* 06DC */ trunc.w.s $f18, $f4
/* 06E0 */ cvt.s.w $f4, $f8
/* 06E4 */ mfc1   $t0, $f18
/* 06E8 */ nop
/* 06EC */ sh     $t0, 0x0($s0)
/* 06F0 */ lwc1   $f10, 0x0($v1)
/* 06F4 */ lwc1   $f6, 0x4($s1)
/* 06F8 */ mul.s  $f16, $f6, $f10
/* 06FC */ add.s  $f18, $f4, $f16
/* 0700 */ mtc1   $t3, $f16
/* 0704 */ trunc.w.s $f6, $f18
/* 0708 */ cvt.s.w $f18, $f16
/* 070C */ mfc1   $t9, $f6
/* 0710 */ nop
/* 0714 */ sh     $t9, 0x2($s0)
/* 0718 */ lwc1   $f8, 0x0($v1)
/* 071C */ lwc1   $f10, 0x8($s1)
/* 0720 */ mul.s  $f4, $f10, $f8
/* 0724 */ add.s  $f6, $f18, $f4
/* 0728 */ trunc.w.s $f10, $f6
/* 072C */ mfc1   $t5, $f10
/* 0730 */ nop
/* 0734 */ sh     $t5, 0x4($s0)
.L738:
/* 0738 */ lw     $ra, 0x34($sp)
/* 073C */ lw     $s0, 0x28($sp)
/* 0740 */ lw     $s1, 0x2C($sp)
/* 0744 */ jr     $ra
/* 0748 */ addiu  $sp, $sp, 0x70

# export 2
glabel DRCollapsePieac_update
/* 074C */ sw     $a0, 0x0($sp)
/* 0750 */ jr     $ra
/* 0754 */ nop

# export 3
glabel DRCollapsePieac_print
/* 0758 */ lui    $gp, 0x0
/* 075C */ ori    $gp, $gp, 0x0
/* 0760 */ nop
/* 0764 */ addiu  $sp, $sp, -0x28
/* 0768 */ sw     $ra, 0x24($sp)
/* 076C */ sw     $gp, 0x20($sp)
/* 0770 */ lb     $t6, 0x3F($sp)
/* 0774 */ lw     $t7, 0x38($sp)
/* 0778 */ lui    $at, 0x3F80
/* 077C */ beql   $t6, $zero, .L7A0
/* 0780 */ lw     $ra, 0x24($sp)
/* 0784 */ lw     $t9, GOT_objDrawModel($gp)
/* 0788 */ mtc1   $at, $f18
/* 078C */ sw     $t7, 0x10($sp)
/* 0790 */ jalr   $t9
/* 0794 */ swc1   $f18, 0x14($sp)
/* 0798 */ lw     $gp, 0x20($sp)
/* 079C */ lw     $ra, 0x24($sp)
.L7A0:
/* 07A0 */ addiu  $sp, $sp, 0x28
/* 07A4 */ jr     $ra
/* 07A8 */ nop

# export 4
glabel DRCollapsePieac_free
/* 07AC */ lui    $gp, 0x0
/* 07B0 */ ori    $gp, $gp, 0x0
/* 07B4 */ nop
/* 07B8 */ addiu  $sp, $sp, -0x20
/* 07BC */ sw     $ra, 0x1C($sp)
/* 07C0 */ sw     $gp, 0x18($sp)
/* 07C4 */ sw     $a0, 0x20($sp)
/* 07C8 */ sw     $a1, 0x24($sp)
/* 07CC */ lw     $t6, GOT_gDLL_modgfx($gp)
/* 07D0 */ lw     $a0, 0x20($sp)
/* 07D4 */ lw     $t6, 0x0($t6)
/* 07D8 */ lw     $t7, 0x0($t6)
/* 07DC */ lw     $t9, 0x18($t7)  # gDLL_modgfx[5]
/* 07E0 */ jalr   $t9
/* 07E4 */ nop
/* 07E8 */ lw     $gp, 0x18($sp)
/* 07EC */ lw     $a0, 0x20($sp)
/* 07F0 */ lw     $t8, GOT_gDLL_expgfx($gp)
/* 07F4 */ lw     $t8, 0x0($t8)
/* 07F8 */ lw     $t0, 0x0($t8)
/* 07FC */ lw     $t9, 0x18($t0)  # gDLL_expgfx[5]
/* 0800 */ jalr   $t9
/* 0804 */ nop
/* 0808 */ lw     $gp, 0x18($sp)
/* 080C */ lw     $ra, 0x1C($sp)
/* 0810 */ addiu  $sp, $sp, 0x20
/* 0814 */ jr     $ra
/* 0818 */ nop

# export 5
glabel DRCollapsePieac_getModelFlags
/* 081C */ sw     $a0, 0x0($sp)
/* 0820 */ or     $v0, $zero, $zero
/* 0824 */ jr     $ra
/* 0828 */ nop

# export 6
glabel DRCollapsePieac_getStateSize
/* 082C */ sw     $a0, 0x0($sp)
/* 0830 */ sw     $a1, 0x4($sp)
/* 0834 */ addiu  $v0, $zero, 0x24
/* 0838 */ jr     $ra
/* 083C */ nop

# puts it back on its placement with random spin and life time
glabel DRCollapsePieac_startFall
/* 0840 */ lui    $gp, 0x0
/* 0844 */ ori    $gp, $gp, 0x0
/* 0848 */ nop
/* 084C */ addiu  $sp, $sp, -0x38
/* 0850 */ sw     $s2, 0x24($sp)
/* 0854 */ sw     $s1, 0x20($sp)
/* 0858 */ sw     $s0, 0x1C($sp)
/* 085C */ or     $s0, $a0, $zero
/* 0860 */ or     $s1, $a2, $zero
/* 0864 */ or     $s2, $a1, $zero
/* 0868 */ sw     $ra, 0x2C($sp)
/* 086C */ sw     $gp, 0x28($sp)
/* 0870 */ mtc1   $zero, $f4
/* 0874 */ or     $a0, $zero, $zero
/* 0878 */ addiu  $a1, $zero, 0x190
/* 087C */ swc1   $f4, 0x34($sp)
/* 0880 */ lwc1   $f6, 0x8($s1)
/* 0884 */ swc1   $f6, 0xC($s0)
/* 0888 */ lwc1   $f8, 0xC($s1)
/* 088C */ swc1   $f8, 0x10($s0)
/* 0890 */ lwc1   $f10, 0x10($s1)
/* 0894 */ swc1   $f10, 0x14($s0)
/* 0898 */ lb     $t6, 0x18($s1)
/* 089C */ sll    $t7, $t6, 8
/* 08A0 */ sh     $t7, 0x0($s0)
/* 08A4 */ lw     $t9, GOT_mathRnd($gp)
/* 08A8 */ jalr   $t9
/* 08AC */ nop
/* 08B0 */ mtc1   $v0, $f16
/* 08B4 */ lw     $gp, 0x28($sp)
/* 08B8 */ or     $a0, $zero, $zero
/* 08BC */ cvt.s.w $f18, $f16
/* 08C0 */ addiu  $a1, $zero, 0x190
/* 08C4 */ swc1   $f18, 0x0($s2)
/* 08C8 */ lw     $t9, GOT_mathRnd($gp)
/* 08CC */ jalr   $t9
/* 08D0 */ nop
/* 08D4 */ mtc1   $v0, $f4
/* 08D8 */ lw     $gp, 0x28($sp)
/* 08DC */ or     $a0, $zero, $zero
/* 08E0 */ cvt.s.w $f6, $f4
/* 08E4 */ addiu  $a1, $zero, 0x190
/* 08E8 */ swc1   $f6, 0x4($s2)
/* 08EC */ lw     $t9, GOT_mathRnd($gp)
/* 08F0 */ jalr   $t9
/* 08F4 */ nop
/* 08F8 */ mtc1   $v0, $f8
/* 08FC */ lw     $gp, 0x28($sp)
/* 0900 */ lui    $at, 0x4120
/* 0904 */ cvt.s.w $f10, $f8
/* 0908 */ mtc1   $at, $f18
/* 090C */ addiu  $t8, $sp, 0x34
/* 0910 */ or     $a0, $s0, $zero
/* 0914 */ swc1   $f10, 0x8($s2)
/* 0918 */ lwc1   $f16, 0x10($s0)
/* 091C */ lw     $t9, GOT_hitTrackHeightBelow($gp)
/* 0920 */ lw     $a3, 0x14($s0)
/* 0924 */ sub.s  $f4, $f16, $f18
/* 0928 */ lw     $a1, 0xC($s0)
/* 092C */ sw     $zero, 0x14($sp)
/* 0930 */ sw     $t8, 0x10($sp)
/* 0934 */ mfc1   $a2, $f4
/* 0938 */ jalr   $t9
/* 093C */ nop
/* 0940 */ lwc1   $f6, 0x10($s0)
/* 0944 */ lwc1   $f8, 0x34($sp)
/* 0948 */ lw     $gp, 0x28($sp)
/* 094C */ addiu  $t4, $zero, -0x1
/* 0950 */ sub.s  $f10, $f6, $f8
/* 0954 */ swc1   $f10, 0xC($s2)
/* 0958 */ lh     $t9, 0x1A($s1)
/* 095C */ beql   $t9, $zero, .L9B0
/* 0960 */ sw     $t4, 0x14($s2)
/* 0964 */ lw     $t9, GOT_mathRnd($gp)
/* 0968 */ or     $a0, $zero, $zero
/* 096C */ addiu  $a1, $zero, 0x64
/* 0970 */ jalr   $t9
/* 0974 */ nop
/* 0978 */ lh     $t1, 0x1A($s1)
/* 097C */ addiu  $t0, $v0, 0x64
/* 0980 */ addiu  $at, $zero, 0xC8
/* 0984 */ multu  $t0, $t1
/* 0988 */ lw     $gp, 0x28($sp)
/* 098C */ mflo   $t2
/* 0990 */ nop
/* 0994 */ nop
/* 0998 */ div    $zero, $t2, $at
/* 099C */ mflo   $t3
/* 09A0 */ sw     $t3, 0x14($s2)
/* 09A4 */ b      .L9B4
/* 09A8 */ lw     $ra, 0x2C($sp)
/* 09AC */ sw     $t4, 0x14($s2)
.L9B0:
/* 09B0 */ lw     $ra, 0x2C($sp)
.L9B4:
/* 09B4 */ lw     $s0, 0x1C($sp)
/* 09B8 */ lw     $s1, 0x20($sp)
/* 09BC */ lw     $s2, 0x24($sp)
/* 09C0 */ jr     $ra
/* 09C4 */ addiu  $sp, $sp, 0x38
/* 09C8 */ nop
/* 09CC */ nop

dll_rodata
ro_0:
    .asciz " Freeing Physic Obj "
    .balign 4
ro_18:
    .word 0xBECCCCCD  # -0.4f
ro_1C:
    .word 0xBD8F5C29  # -0.07f
ro_20:
    .word 0x3F19999A  # 0.6f
ro_24:
    .word 0x3E19999A  # 0.15f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00030006
    .word 0x00010000
    .word 0x00000000
    .word 0x00000000
