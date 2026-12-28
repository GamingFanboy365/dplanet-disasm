# DLL 536 (id 0x8147): DIMBoulder (objects: DIMBoulder)
# text 0x6D0, rodata 0x10, data 0x30, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DIMBoulder_ctor
dll_dtor   DIMBoulder_dtor
dll_export DIMBoulder_setup  # 0
dll_export DIMBoulder_control  # 1
dll_export DIMBoulder_update  # 2
dll_export DIMBoulder_print  # 3
dll_export DIMBoulder_free  # 4
dll_export DIMBoulder_getModelFlags  # 5
dll_export DIMBoulder_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import D_8008C950, 0x14
got_import D_8008C958, 0x18
got_import objGetHit, 0x1C
got_import joyGetButtons, 0x20
got_import bitTableSet, 0x24
got_import objMove, 0x28
got_import geomBoxOfSpheres, 0x2C
got_import hitTrackCollect, 0x30
got_import hitTrackMoveSpheres, 0x34
got_import sqrtf, 0x38
got_import gDLL_amsfx, 0x3C
got_import mapSaveObjectPosition, 0x40
got_import objDrawModel, 0x44
dll_gp_relocs
    .word DIMBoulder_setup
    .word DIMBoulder_control
    .word DIMBoulder_print
dll_data_relocs
dll_got_end

dll_text

glabel DIMBoulder_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIMBoulder_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIMBoulder_setup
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
/* 0040 */ lw     $v0, 0x54($a2)
/* 0044 */ lw     $v1, 0xB8($a2)
/* 0048 */ sll    $t7, $t6, 8
/* 004C */ beqz   $v0, .L58
/* 0050 */ sh     $t7, 0x0($a2)
/* 0054 */ sb     $zero, 0x5B($v0)
.L58:
/* 0058 */ lui    $at, 0x3F80
/* 005C */ mtc1   $at, $f4
/* 0060 */ nop
/* 0064 */ swc1   $f4, 0x0($v1)
/* 0068 */ lw     $v0, 0x64($a2)
/* 006C */ beql   $v0, $zero, .L84
/* 0070 */ lhu    $t0, 0xB0($a2)
/* 0074 */ lw     $t8, 0x30($v0)
/* 0078 */ ori    $t9, $t8, 0x810
/* 007C */ sw     $t9, 0x30($v0)
/* 0080 */ lhu    $t0, 0xB0($a2)
.L84:
/* 0084 */ addiu  $a0, $zero, 0x4CE
/* 0088 */ ori    $t1, $t0, 0x6000
/* 008C */ sh     $t1, 0xB0($a2)
/* 0090 */ lw     $t9, GOT_bitTableGet($gp)
/* 0094 */ sw     $v1, 0x24($sp)
/* 0098 */ jalr   $t9
/* 009C */ nop
/* 00A0 */ lw     $v1, 0x24($sp)
/* 00A4 */ lw     $gp, 0x18($sp)
/* 00A8 */ andi   $t2, $v0, 0xFF
/* 00AC */ addiu  $at, $zero, 0x3
/* 00B0 */ bne    $t2, $at, .LC0
/* 00B4 */ sb     $v0, 0x7($v1)
/* 00B8 */ addiu  $t3, $zero, 0x2
/* 00BC */ sb     $t3, 0x6($v1)
.LC0:
/* 00C0 */ lw     $ra, 0x1C($sp)
/* 00C4 */ addiu  $sp, $sp, 0x28
/* 00C8 */ jr     $ra
/* 00CC */ nop

# export 1
glabel DIMBoulder_control
/* 00D0 */ lui    $gp, 0x0
/* 00D4 */ ori    $gp, $gp, 0x0
/* 00D8 */ nop
/* 00DC */ addiu  $sp, $sp, -0x110
/* 00E0 */ sw     $s0, 0x24($sp)
/* 00E4 */ or     $s0, $a0, $zero
/* 00E8 */ sw     $ra, 0x2C($sp)
/* 00EC */ sw     $gp, 0x28($sp)
/* 00F0 */ lw     $t6, GOT_D_8008C950($gp)
/* 00F4 */ lw     $v1, 0xB8($s0)
/* 00F8 */ lw     $at, GOT_D_8008C958($gp)
/* 00FC */ lbu    $t6, 0x0($t6)
/* 0100 */ or     $a0, $s0, $zero
/* 0104 */ lwc1   $f0, 0x0($at)
/* 0108 */ sw     $t6, 0xBC($sp)
/* 010C */ lbu    $v0, 0x6($v1)
/* 0110 */ or     $a1, $zero, $zero
/* 0114 */ addiu  $at, $zero, 0x2
/* 0118 */ bnez   $v0, .L1EC
/* 011C */ nop
/* 0120 */ lw     $t9, GOT_objGetHit($gp)
/* 0124 */ or     $a2, $zero, $zero
/* 0128 */ or     $a3, $zero, $zero
/* 012C */ jalr   $t9
/* 0130 */ sw     $v1, 0xC4($sp)
/* 0134 */ addiu  $at, $zero, 0x5
/* 0138 */ lw     $gp, 0x28($sp)
/* 013C */ beq    $v0, $at, .L168
/* 0140 */ lw     $v1, 0xC4($sp)
/* 0144 */ lw     $t9, GOT_joyGetButtons($gp)
/* 0148 */ addiu  $a0, $zero, 0x1
/* 014C */ sw     $v1, 0xC4($sp)
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ andi   $t7, $v0, 0x8000
/* 015C */ lw     $gp, 0x28($sp)
/* 0160 */ beqz   $t7, .L620
/* 0164 */ lw     $v1, 0xC4($sp)
.L168:
/* 0168 */ lbu    $t9, 0x7($v1)
/* 016C */ addiu  $a2, $zero, 0xC
/* 0170 */ lw     $v0, GOT_data($gp)
/* 0174 */ multu  $t9, $a2
/* 0178 */ addiu  $t8, $zero, 0x1
/* 017C */ addiu  $v0, $v0, %lo(data_0)
/* 0180 */ sb     $t8, 0x6($v1)
/* 0184 */ addiu  $a0, $zero, 0x4CE
/* 0188 */ mflo   $t1
/* 018C */ addu   $t2, $v0, $t1
/* 0190 */ lwc1   $f4, 0x0($t2)
/* 0194 */ swc1   $f4, 0x24($s0)
/* 0198 */ lbu    $t3, 0x7($v1)
/* 019C */ multu  $t3, $a2
/* 01A0 */ mflo   $t4
/* 01A4 */ addu   $t5, $v0, $t4
/* 01A8 */ lwc1   $f6, 0x4($t5)
/* 01AC */ swc1   $f6, 0x28($s0)
/* 01B0 */ lbu    $t6, 0x7($v1)
/* 01B4 */ multu  $t6, $a2
/* 01B8 */ mflo   $t7
/* 01BC */ addu   $t8, $v0, $t7
/* 01C0 */ lwc1   $f8, 0x8($t8)
/* 01C4 */ swc1   $f8, 0x2C($s0)
/* 01C8 */ lbu    $t9, 0x7($v1)
/* 01CC */ addiu  $t1, $t9, 0x1
/* 01D0 */ sb     $t1, 0x7($v1)
/* 01D4 */ lw     $t9, GOT_bitTableSet($gp)
/* 01D8 */ andi   $a1, $t1, 0xFF
/* 01DC */ jalr   $t9
/* 01E0 */ nop
/* 01E4 */ b      .L620
/* 01E8 */ lw     $gp, 0x28($sp)
.L1EC:
/* 01EC */ beql   $v0, $at, .L624
/* 01F0 */ lw     $ra, 0x2C($sp)
/* 01F4 */ lw     $at, GOT_ro($gp)
/* 01F8 */ lwc1   $f10, 0x28($s0)
/* 01FC */ lwc1   $f6, 0x24($s0)
/* 0200 */ lwc1   $f16, %lo(ro_0)($at)
/* 0204 */ or     $a0, $s0, $zero
/* 0208 */ mul.s  $f18, $f16, $f0
/* 020C */ sub.s  $f4, $f10, $f18
/* 0210 */ mul.s  $f8, $f6, $f0
/* 0214 */ lwc1   $f18, 0x2C($s0)
/* 0218 */ swc1   $f4, 0x28($s0)
/* 021C */ lwc1   $f16, 0x28($s0)
/* 0220 */ lw     $t9, GOT_objMove($gp)
/* 0224 */ sw     $v1, 0xC4($sp)
/* 0228 */ mul.s  $f10, $f16, $f0
/* 022C */ mfc1   $a1, $f8
/* 0230 */ mul.s  $f4, $f18, $f0
/* 0234 */ mfc1   $a2, $f10
/* 0238 */ mfc1   $a3, $f4
/* 023C */ jalr   $t9
/* 0240 */ nop
/* 0244 */ lui    $at, 0x42A0
/* 0248 */ mtc1   $at, $f0
/* 024C */ lwc1   $f6, 0x80($s0)
/* 0250 */ lw     $gp, 0x28($sp)
/* 0254 */ lui    $at, 0x425C
/* 0258 */ sub.s  $f8, $f6, $f0
/* 025C */ lw     $t9, GOT_geomBoxOfSpheres($gp)
/* 0260 */ addiu  $t2, $zero, -0x1
/* 0264 */ addiu  $t3, $zero, 0x5
/* 0268 */ swc1   $f8, 0xEC($sp)
/* 026C */ lwc1   $f16, 0x84($s0)
/* 0270 */ addiu  $t4, $zero, 0x1
/* 0274 */ addiu  $a0, $sp, 0x34
/* 0278 */ sub.s  $f10, $f16, $f0
/* 027C */ addiu  $a1, $sp, 0xEC
/* 0280 */ addiu  $a2, $sp, 0xE0
/* 0284 */ addiu  $a3, $sp, 0x8C
/* 0288 */ swc1   $f10, 0xF0($sp)
/* 028C */ lwc1   $f18, 0x88($s0)
/* 0290 */ sub.s  $f4, $f18, $f0
/* 0294 */ swc1   $f4, 0xF4($sp)
/* 0298 */ lwc1   $f6, 0xC($s0)
/* 029C */ add.s  $f8, $f6, $f0
/* 02A0 */ mtc1   $at, $f6
/* 02A4 */ swc1   $f8, 0xE0($sp)
/* 02A8 */ lwc1   $f16, 0x10($s0)
/* 02AC */ add.s  $f10, $f16, $f0
/* 02B0 */ swc1   $f10, 0xE4($sp)
/* 02B4 */ lwc1   $f18, 0x14($s0)
/* 02B8 */ sb     $t2, 0x9C($sp)
/* 02BC */ sb     $t3, 0xA0($sp)
/* 02C0 */ add.s  $f4, $f18, $f0
/* 02C4 */ sw     $t4, 0x10($sp)
/* 02C8 */ swc1   $f6, 0x8C($sp)
/* 02CC */ jalr   $t9
/* 02D0 */ swc1   $f4, 0xE8($sp)
/* 02D4 */ lw     $gp, 0x28($sp)
/* 02D8 */ or     $a0, $s0, $zero
/* 02DC */ addiu  $a1, $sp, 0x34
/* 02E0 */ lw     $t9, GOT_hitTrackCollect($gp)
/* 02E4 */ or     $a2, $zero, $zero
/* 02E8 */ jalr   $t9
/* 02EC */ nop
/* 02F0 */ lw     $gp, 0x28($sp)
/* 02F4 */ addiu  $t5, $sp, 0x4C
/* 02F8 */ sw     $t5, 0x10($sp)
/* 02FC */ lw     $t9, GOT_hitTrackMoveSpheres($gp)
/* 0300 */ or     $a0, $s0, $zero
/* 0304 */ addiu  $a1, $s0, 0x80
/* 0308 */ addiu  $a2, $s0, 0xC
/* 030C */ addiu  $a3, $zero, 0x1
/* 0310 */ jalr   $t9
/* 0314 */ sw     $zero, 0x14($sp)
/* 0318 */ lw     $gp, 0x28($sp)
/* 031C */ beqz   $v0, .L578
/* 0320 */ lw     $v1, 0xC4($sp)
/* 0324 */ lwc1   $f8, 0x24($s0)
/* 0328 */ lw     $t9, GOT_sqrtf($gp)
/* 032C */ neg.s  $f16, $f8
/* 0330 */ swc1   $f16, 0xD4($sp)
/* 0334 */ lwc1   $f10, 0x28($s0)
/* 0338 */ lwc1   $f8, 0xD4($sp)
/* 033C */ neg.s  $f18, $f10
/* 0340 */ mul.s  $f16, $f8, $f8
/* 0344 */ swc1   $f18, 0xD8($sp)
/* 0348 */ lwc1   $f4, 0x2C($s0)
/* 034C */ lwc1   $f10, 0xD8($sp)
/* 0350 */ sw     $v1, 0xC4($sp)
/* 0354 */ neg.s  $f6, $f4
/* 0358 */ mul.s  $f18, $f10, $f10
/* 035C */ swc1   $f6, 0xDC($sp)
/* 0360 */ lwc1   $f6, 0xDC($sp)
/* 0364 */ mul.s  $f8, $f6, $f6
/* 0368 */ add.s  $f4, $f16, $f18
/* 036C */ jalr   $t9
/* 0370 */ add.s  $f12, $f8, $f4
/* 0374 */ lw     $gp, 0x28($sp)
/* 0378 */ lw     $v1, 0xC4($sp)
/* 037C */ mov.s  $f14, $f0
/* 0380 */ lw     $at, GOT_ro($gp)
/* 0384 */ lwc1   $f10, %lo(ro_4)($at)
/* 0388 */ c.lt.s $f0, $f10
/* 038C */ nop
/* 0390 */ bc1fl  .L3CC
/* 0394 */ lh     $t8, 0x4($v1)
/* 0398 */ mtc1   $zero, $f14
/* 039C */ addiu  $at, $zero, 0x3
/* 03A0 */ addiu  $t7, $zero, 0x2
/* 03A4 */ swc1   $f14, 0xD4($sp)
/* 03A8 */ swc1   $f14, 0xD8($sp)
/* 03AC */ swc1   $f14, 0xDC($sp)
/* 03B0 */ lbu    $t6, 0x7($v1)
/* 03B4 */ bnel   $t6, $at, .L3C8
/* 03B8 */ sb     $zero, 0x6($v1)
/* 03BC */ b      .L3C8
/* 03C0 */ sb     $t7, 0x6($v1)
/* 03C4 */ sb     $zero, 0x6($v1)
.L3C8:
/* 03C8 */ lh     $t8, 0x4($v1)
.L3CC:
/* 03CC */ lui    $at, 0x3F00
/* 03D0 */ bgtzl  $t8, .L460
/* 03D4 */ mtc1   $zero, $f10
/* 03D8 */ mtc1   $at, $f16
/* 03DC */ lui    $at, 0x42FE
/* 03E0 */ mtc1   $at, $f6
/* 03E4 */ mul.s  $f18, $f14, $f16
/* 03E8 */ nop
/* 03EC */ mul.s  $f8, $f18, $f6
/* 03F0 */ trunc.w.s $f4, $f8
/* 03F4 */ mfc1   $t0, $f4
/* 03F8 */ nop
/* 03FC */ slti   $at, $t0, 0x80
/* 0400 */ bnez   $at, .L40C
/* 0404 */ nop
/* 0408 */ addiu  $t0, $zero, 0x7F
.L40C:
/* 040C */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0410 */ sw     $zero, 0x10($sp)
/* 0414 */ sw     $zero, 0x14($sp)
/* 0418 */ lw     $t1, 0x0($t1)
/* 041C */ sw     $zero, 0x18($sp)
/* 0420 */ sw     $v1, 0xC4($sp)
/* 0424 */ swc1   $f14, 0x108($sp)
/* 0428 */ lw     $t2, 0x0($t1)
/* 042C */ or     $a0, $s0, $zero
/* 0430 */ addiu  $a1, $zero, 0x111
/* 0434 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 0438 */ andi   $a2, $t0, 0xFF
/* 043C */ or     $a3, $zero, $zero
/* 0440 */ jalr   $t9
/* 0444 */ nop
/* 0448 */ lw     $v1, 0xC4($sp)
/* 044C */ lw     $gp, 0x28($sp)
/* 0450 */ lwc1   $f14, 0x108($sp)
/* 0454 */ addiu  $t3, $zero, 0x1E
/* 0458 */ sh     $t3, 0x4($v1)
/* 045C */ mtc1   $zero, $f10
.L460:
/* 0460 */ lui    $at, 0x3F80
/* 0464 */ c.eq.s $f14, $f10
/* 0468 */ nop
/* 046C */ bc1tl  .L4AC
/* 0470 */ lwc1   $f18, 0x4C($sp)
/* 0474 */ mtc1   $at, $f16
/* 0478 */ lwc1   $f18, 0xD4($sp)
/* 047C */ lwc1   $f8, 0xD8($sp)
/* 0480 */ div.s  $f0, $f16, $f14
/* 0484 */ lwc1   $f10, 0xDC($sp)
/* 0488 */ mul.s  $f6, $f18, $f0
/* 048C */ nop
/* 0490 */ mul.s  $f4, $f8, $f0
/* 0494 */ nop
/* 0498 */ mul.s  $f16, $f10, $f0
/* 049C */ swc1   $f6, 0xD4($sp)
/* 04A0 */ swc1   $f4, 0xD8($sp)
/* 04A4 */ swc1   $f16, 0xDC($sp)
/* 04A8 */ lwc1   $f18, 0x4C($sp)
.L4AC:
/* 04AC */ lwc1   $f4, 0xD4($sp)
/* 04B0 */ lwc1   $f6, 0x50($sp)
/* 04B4 */ lwc1   $f16, 0xD8($sp)
/* 04B8 */ mul.s  $f10, $f4, $f18
/* 04BC */ swc1   $f6, 0xCC($sp)
/* 04C0 */ lwc1   $f8, 0x54($sp)
/* 04C4 */ mul.s  $f4, $f16, $f6
/* 04C8 */ lwc1   $f6, 0xDC($sp)
/* 04CC */ swc1   $f18, 0xC8($sp)
/* 04D0 */ swc1   $f8, 0xD0($sp)
/* 04D4 */ lw     $at, GOT_ro($gp)
/* 04D8 */ add.s  $f16, $f10, $f4
/* 04DC */ mul.s  $f10, $f8, $f6
/* 04E0 */ add.s  $f2, $f10, $f16
/* 04E4 */ add.s  $f0, $f2, $f2
/* 04E8 */ mul.s  $f4, $f18, $f0
/* 04EC */ swc1   $f4, 0x24($s0)
/* 04F0 */ lwc1   $f8, 0xCC($sp)
/* 04F4 */ lwc1   $f18, 0x24($s0)
/* 04F8 */ mul.s  $f6, $f8, $f0
/* 04FC */ swc1   $f6, 0x28($s0)
/* 0500 */ lwc1   $f10, 0xD0($sp)
/* 0504 */ lwc1   $f6, 0x28($s0)
/* 0508 */ mul.s  $f16, $f10, $f0
/* 050C */ swc1   $f16, 0x2C($s0)
/* 0510 */ lwc1   $f4, 0xD4($sp)
/* 0514 */ sub.s  $f8, $f18, $f4
/* 0518 */ lwc1   $f18, 0x2C($s0)
/* 051C */ swc1   $f8, 0x24($s0)
/* 0520 */ lwc1   $f10, 0xD8($sp)
/* 0524 */ sub.s  $f16, $f6, $f10
/* 0528 */ lwc1   $f10, 0x24($s0)
/* 052C */ swc1   $f16, 0x28($s0)
/* 0530 */ lwc1   $f4, 0xDC($sp)
/* 0534 */ sub.s  $f8, $f18, $f4
/* 0538 */ lwc1   $f18, 0x28($s0)
/* 053C */ swc1   $f8, 0x2C($s0)
/* 0540 */ lwc1   $f6, %lo(ro_8)($at)
/* 0544 */ lui    $at, 0x3F00
/* 0548 */ mtc1   $at, $f4
/* 054C */ mul.s  $f12, $f14, $f6
/* 0550 */ nop
/* 0554 */ mul.s  $f16, $f10, $f12
/* 0558 */ lwc1   $f10, 0x2C($s0)
/* 055C */ mul.s  $f8, $f14, $f4
/* 0560 */ swc1   $f16, 0x24($s0)
/* 0564 */ mul.s  $f6, $f18, $f8
/* 0568 */ nop
/* 056C */ mul.s  $f16, $f10, $f12
/* 0570 */ swc1   $f6, 0x28($s0)
/* 0574 */ swc1   $f16, 0x2C($s0)
.L578:
/* 0578 */ lh     $v0, 0x4($v1)
/* 057C */ lw     $t4, 0xBC($sp)
/* 0580 */ lui    $at, 0x447A
/* 0584 */ blez   $v0, .L590
/* 0588 */ subu   $t5, $v0, $t4
/* 058C */ sh     $t5, 0x4($v1)
.L590:
/* 0590 */ lwc1   $f2, 0x2C($s0)
/* 0594 */ lh     $t6, 0x2($s0)
/* 0598 */ mtc1   $at, $f12
/* 059C */ neg.s  $f2, $f2
/* 05A0 */ mtc1   $t6, $f4
/* 05A4 */ mul.s  $f8, $f2, $f12
/* 05A8 */ lh     $t1, 0x4($s0)
/* 05AC */ lwc1   $f0, 0x24($s0)
/* 05B0 */ lw     $t3, 0x50($s0)
/* 05B4 */ mtc1   $t1, $f16
/* 05B8 */ lw     $a0, 0x4C($s0)
/* 05BC */ cvt.s.w $f18, $f4
/* 05C0 */ lb     $a1, 0xAC($s0)
/* 05C4 */ lw     $a2, 0xC($s0)
/* 05C8 */ lw     $a3, 0x10($s0)
/* 05CC */ cvt.s.w $f4, $f16
/* 05D0 */ sub.s  $f6, $f18, $f8
/* 05D4 */ mul.s  $f18, $f0, $f12
/* 05D8 */ trunc.w.s $f10, $f6
/* 05DC */ sub.s  $f8, $f4, $f18
/* 05E0 */ mfc1   $t8, $f10
/* 05E4 */ lwc1   $f18, 0x14($s0)
/* 05E8 */ trunc.w.s $f6, $f8
/* 05EC */ sh     $t8, 0x2($s0)
/* 05F0 */ mfc1   $t9, $f6
/* 05F4 */ nop
/* 05F8 */ sh     $t9, 0x4($s0)
/* 05FC */ lwc1   $f16, 0x0($v1)
/* 0600 */ lwc1   $f10, 0x4($t3)
/* 0604 */ mul.s  $f4, $f10, $f16
/* 0608 */ swc1   $f4, 0x8($s0)
/* 060C */ lw     $t9, GOT_mapSaveObjectPosition($gp)
/* 0610 */ swc1   $f18, 0x10($sp)
/* 0614 */ jalr   $t9
/* 0618 */ nop
/* 061C */ lw     $gp, 0x28($sp)
.L620:
/* 0620 */ lw     $ra, 0x2C($sp)
.L624:
/* 0624 */ lw     $s0, 0x24($sp)
/* 0628 */ addiu  $sp, $sp, 0x110
/* 062C */ jr     $ra
/* 0630 */ nop

# export 2
glabel DIMBoulder_update
/* 0634 */ sw     $a0, 0x0($sp)
/* 0638 */ jr     $ra
/* 063C */ nop

# export 3
glabel DIMBoulder_print
/* 0640 */ lui    $gp, 0x0
/* 0644 */ ori    $gp, $gp, 0x0
/* 0648 */ nop
/* 064C */ addiu  $sp, $sp, -0x28
/* 0650 */ sw     $ra, 0x24($sp)
/* 0654 */ sw     $gp, 0x20($sp)
/* 0658 */ lb     $t6, 0x3F($sp)
/* 065C */ lw     $t7, 0x38($sp)
/* 0660 */ lui    $at, 0x3F80
/* 0664 */ beql   $t6, $zero, .L688
/* 0668 */ lw     $ra, 0x24($sp)
/* 066C */ lw     $t9, GOT_objDrawModel($gp)
/* 0670 */ mtc1   $at, $f18
/* 0674 */ sw     $t7, 0x10($sp)
/* 0678 */ jalr   $t9
/* 067C */ swc1   $f18, 0x14($sp)
/* 0680 */ lw     $gp, 0x20($sp)
/* 0684 */ lw     $ra, 0x24($sp)
.L688:
/* 0688 */ addiu  $sp, $sp, 0x28
/* 068C */ jr     $ra
/* 0690 */ nop

# export 4
glabel DIMBoulder_free
/* 0694 */ sw     $a0, 0x0($sp)
/* 0698 */ sw     $a1, 0x4($sp)
/* 069C */ jr     $ra
/* 06A0 */ nop

# export 5
glabel DIMBoulder_getModelFlags
/* 06A4 */ sw     $a0, 0x0($sp)
/* 06A8 */ addiu  $v0, $zero, 0x2
/* 06AC */ jr     $ra
/* 06B0 */ nop

# export 6
glabel DIMBoulder_getStateSize
/* 06B4 */ sw     $a0, 0x0($sp)
/* 06B8 */ sw     $a1, 0x4($sp)
/* 06BC */ addiu  $v0, $zero, 0x8
/* 06C0 */ jr     $ra
/* 06C4 */ nop
/* 06C8 */ nop
/* 06CC */ nop

dll_rodata
ro_0:
    .word 0x3DB851EC  # 0.09f
ro_4:
    .word 0x3E99999A  # 0.3f
ro_8:
    .asciz "?333"
    .balign 4

dll_data
data_0:
    .word 0xBF000000  # -0.5f
    .word 0x3F19999A  # 0.6f
    .word 0xBE4CCCCD  # -0.2f
    .word 0xBF000000  # -0.5f
    .word 0x3F99999A  # 1.2f
    .word 0xBE4CCCCD  # -0.2f
    .word 0xBF800000  # -1f
    .word 0x40000000  # 2f
    .word 0xC0000000  # -2f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
