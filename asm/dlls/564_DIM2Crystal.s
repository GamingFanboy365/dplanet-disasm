# DLL 564 (id 0x8163): DIM2Crystal (objects: DIM2Crystal, DIM2Crystal2)
# text 0x980, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DIM2Crystal_ctor
dll_dtor   DIM2Crystal_dtor
dll_export DIM2Crystal_setup  # 0
dll_export DIM2Crystal_control  # 1
dll_export DIM2Crystal_update  # 2
dll_export DIM2Crystal_print  # 3
dll_export DIM2Crystal_free  # 4
dll_export DIM2Crystal_getModelFlags  # 5
dll_export DIM2Crystal_getStateSize  # 6
dll_header_end

dll_got
got_import objFindTexture, 0x10
got_import gDLL_flicker, 0x14
got_import mtxfFromTransform, 0x18
got_import mtxfTransformPoint, 0x1C
got_import D_80092A70, 0x20
got_import D_80092A74, 0x24
got_import camProject, 0x28
got_import camToScreen, 0x2C
got_import viReadDepth, 0x30
got_import camGetDirectionFrom, 0x34
got_import D_8008C950, 0x38
got_import viIsOnScreen, 0x3C
got_import gDLL_partfx, 0x40
got_import mathRnd, 0x44
got_import objGetPlayer, 0x48
got_import vec3fDistanceSquared, 0x4C
got_import D_8008C958, 0x50
got_import objDrawModel, 0x54
dll_gp_relocs
    .word DIM2Crystal_setup
    .word DIM2Crystal_control
    .word DIM2Crystal_print
dll_data_relocs
dll_got_end

dll_text

glabel DIM2Crystal_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIM2Crystal_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIM2Crystal_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lbu    $t6, 0x18($a1)
/* 002C */ sll    $t7, $t6, 8
/* 0030 */ sh     $t7, 0x4($a0)
/* 0034 */ lbu    $t8, 0x19($a1)
/* 0038 */ sll    $t9, $t8, 8
/* 003C */ sh     $t9, 0x2($a0)
/* 0040 */ lbu    $t0, 0x1A($a1)
/* 0044 */ sll    $t1, $t0, 8
/* 0048 */ sh     $t1, 0x0($a0)
/* 004C */ lbu    $v0, 0x1B($a1)
/* 0050 */ beqz   $v0, .L90
/* 0054 */ nop
/* 0058 */ mtc1   $v0, $f4
/* 005C */ lui    $at, 0x4F80
/* 0060 */ bgez   $v0, .L74
/* 0064 */ cvt.s.w $f6, $f4
/* 0068 */ mtc1   $at, $f8
/* 006C */ nop
/* 0070 */ add.s  $f6, $f6, $f8
.L74:
/* 0074 */ lui    $at, 0x437F
/* 0078 */ mtc1   $at, $f10
/* 007C */ lw     $t2, 0x50($a0)
/* 0080 */ div.s  $f0, $f6, $f10
/* 0084 */ lwc1   $f16, 0x4($t2)
/* 0088 */ mul.s  $f18, $f16, $f0
/* 008C */ swc1   $f18, 0x8($a0)
.L90:
/* 0090 */ lw     $at, GOT_ro($gp)
/* 0094 */ lw     $v0, 0xB8($a0)
/* 0098 */ lwc1   $f4, %lo(ro_0)($at)
/* 009C */ swc1   $f4, 0x10($v0)
/* 00A0 */ lw     $v1, 0x64($a0)
/* 00A4 */ beql   $v1, $zero, .LBC
/* 00A8 */ lhu    $t5, 0xB0($a0)
/* 00AC */ lw     $t3, 0x30($v1)
/* 00B0 */ ori    $t4, $t3, 0x810
/* 00B4 */ sw     $t4, 0x30($v1)
/* 00B8 */ lhu    $t5, 0xB0($a0)
.LBC:
/* 00BC */ ori    $t6, $t5, 0x2000
/* 00C0 */ sh     $t6, 0xB0($a0)
/* 00C4 */ jr     $ra
/* 00C8 */ nop

# export 1
glabel DIM2Crystal_control
/* 00CC */ lui    $gp, 0x0
/* 00D0 */ ori    $gp, $gp, 0x0
/* 00D4 */ nop
/* 00D8 */ addiu  $sp, $sp, -0xE8
/* 00DC */ sw     $s0, 0x24($sp)
/* 00E0 */ or     $s0, $a0, $zero
/* 00E4 */ sw     $ra, 0x2C($sp)
/* 00E8 */ sw     $gp, 0x28($sp)
/* 00EC */ lw     $t9, GOT_objFindTexture($gp)
/* 00F0 */ sw     $zero, 0xDC($sp)
/* 00F4 */ sw     $zero, 0xD8($sp)
/* 00F8 */ sw     $zero, 0xD4($sp)
/* 00FC */ sw     $zero, 0xD0($sp)
/* 0100 */ sw     $zero, 0xCC($sp)
/* 0104 */ sw     $zero, 0xC8($sp)
/* 0108 */ lw     $t6, 0xB8($s0)
/* 010C */ or     $a0, $s0, $zero
/* 0110 */ or     $a1, $zero, $zero
/* 0114 */ or     $a2, $zero, $zero
/* 0118 */ jalr   $t9
/* 011C */ sw     $t6, 0xE0($sp)
/* 0120 */ beqz   $v0, .L520
/* 0124 */ lw     $gp, 0x28($sp)
/* 0128 */ lw     $t9, GOT_gDLL_flicker($gp)
/* 012C */ addiu  $t7, $sp, 0xCC
/* 0130 */ addiu  $t8, $sp, 0xC8
/* 0134 */ lw     $t9, 0x0($t9)
/* 0138 */ sw     $t8, 0x14($sp)
/* 013C */ sw     $t7, 0x10($sp)
/* 0140 */ sw     $v0, 0xE4($sp)
/* 0144 */ lw     $t0, 0x0($t9)
/* 0148 */ addiu  $a0, $sp, 0xDC
/* 014C */ addiu  $a1, $sp, 0xD8
/* 0150 */ lw     $t9, 0xC($t0)  # gDLL_flicker[2]
/* 0154 */ addiu  $a2, $sp, 0xD4
/* 0158 */ addiu  $a3, $sp, 0xD0
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ lh     $t1, 0x46($s0)
/* 0168 */ addiu  $at, $zero, 0xD1
/* 016C */ lw     $gp, 0x28($sp)
/* 0170 */ bne    $t1, $at, .L34C
/* 0174 */ lw     $v1, 0xE4($sp)
/* 0178 */ lw     $t2, 0xDC($sp)
/* 017C */ lui    $at, 0x3F40
/* 0180 */ mtc1   $at, $f0
/* 0184 */ mtc1   $t2, $f4
/* 0188 */ addiu  $t4, $zero, 0x1
/* 018C */ lui    $at, 0x4F00
/* 0190 */ cvt.s.w $f6, $f4
/* 0194 */ mul.s  $f8, $f6, $f0
/* 0198 */ cfc1   $t3, $31
/* 019C */ ctc1   $t4, $31
/* 01A0 */ nop
/* 01A4 */ cvt.w.s $f10, $f8
/* 01A8 */ cfc1   $t4, $31
/* 01AC */ nop
/* 01B0 */ andi   $t4, $t4, 0x78
/* 01B4 */ beql   $t4, $zero, .L204
/* 01B8 */ mfc1   $t4, $f10
/* 01BC */ mtc1   $at, $f10
/* 01C0 */ addiu  $t4, $zero, 0x1
/* 01C4 */ sub.s  $f10, $f8, $f10
/* 01C8 */ ctc1   $t4, $31
/* 01CC */ nop
/* 01D0 */ cvt.w.s $f10, $f10
/* 01D4 */ cfc1   $t4, $31
/* 01D8 */ nop
/* 01DC */ andi   $t4, $t4, 0x78
/* 01E0 */ bnez   $t4, .L1F8
/* 01E4 */ nop
/* 01E8 */ mfc1   $t4, $f10
/* 01EC */ lui    $at, 0x8000
/* 01F0 */ b      .L210
/* 01F4 */ or     $t4, $t4, $at
.L1F8:
/* 01F8 */ b      .L210
/* 01FC */ addiu  $t4, $zero, -0x1
/* 0200 */ mfc1   $t4, $f10
.L204:
/* 0204 */ nop
/* 0208 */ bltz   $t4, .L1F8
/* 020C */ nop
.L210:
/* 0210 */ sb     $t4, 0xC($v1)
/* 0214 */ lw     $t5, 0xD8($sp)
/* 0218 */ ctc1   $t3, $31
/* 021C */ addiu  $t7, $zero, 0x1
/* 0220 */ mtc1   $t5, $f16
/* 0224 */ lui    $at, 0x4F00
/* 0228 */ cvt.s.w $f18, $f16
/* 022C */ mul.s  $f4, $f18, $f0
/* 0230 */ cfc1   $t6, $31
/* 0234 */ ctc1   $t7, $31
/* 0238 */ nop
/* 023C */ cvt.w.s $f6, $f4
/* 0240 */ cfc1   $t7, $31
/* 0244 */ nop
/* 0248 */ andi   $t7, $t7, 0x78
/* 024C */ beql   $t7, $zero, .L29C
/* 0250 */ mfc1   $t7, $f6
/* 0254 */ mtc1   $at, $f6
/* 0258 */ addiu  $t7, $zero, 0x1
/* 025C */ sub.s  $f6, $f4, $f6
/* 0260 */ ctc1   $t7, $31
/* 0264 */ nop
/* 0268 */ cvt.w.s $f6, $f6
/* 026C */ cfc1   $t7, $31
/* 0270 */ nop
/* 0274 */ andi   $t7, $t7, 0x78
/* 0278 */ bnez   $t7, .L290
/* 027C */ nop
/* 0280 */ mfc1   $t7, $f6
/* 0284 */ lui    $at, 0x8000
/* 0288 */ b      .L2A8
/* 028C */ or     $t7, $t7, $at
.L290:
/* 0290 */ b      .L2A8
/* 0294 */ addiu  $t7, $zero, -0x1
/* 0298 */ mfc1   $t7, $f6
.L29C:
/* 029C */ nop
/* 02A0 */ bltz   $t7, .L290
/* 02A4 */ nop
.L2A8:
/* 02A8 */ sb     $t7, 0xD($v1)
/* 02AC */ lw     $t8, 0xD4($sp)
/* 02B0 */ ctc1   $t6, $31
/* 02B4 */ addiu  $t9, $zero, 0x1
/* 02B8 */ mtc1   $t8, $f8
/* 02BC */ lui    $at, 0x4F00
/* 02C0 */ cvt.s.w $f10, $f8
/* 02C4 */ mul.s  $f16, $f10, $f0
/* 02C8 */ cfc1   $t0, $31
/* 02CC */ ctc1   $t9, $31
/* 02D0 */ nop
/* 02D4 */ cvt.w.s $f18, $f16
/* 02D8 */ cfc1   $t9, $31
/* 02DC */ nop
/* 02E0 */ andi   $t9, $t9, 0x78
/* 02E4 */ beql   $t9, $zero, .L334
/* 02E8 */ mfc1   $t9, $f18
/* 02EC */ mtc1   $at, $f18
/* 02F0 */ addiu  $t9, $zero, 0x1
/* 02F4 */ sub.s  $f18, $f16, $f18
/* 02F8 */ ctc1   $t9, $31
/* 02FC */ nop
/* 0300 */ cvt.w.s $f18, $f18
/* 0304 */ cfc1   $t9, $31
/* 0308 */ nop
/* 030C */ andi   $t9, $t9, 0x78
/* 0310 */ bnez   $t9, .L328
/* 0314 */ nop
/* 0318 */ mfc1   $t9, $f18
/* 031C */ lui    $at, 0x8000
/* 0320 */ b      .L340
/* 0324 */ or     $t9, $t9, $at
.L328:
/* 0328 */ b      .L340
/* 032C */ addiu  $t9, $zero, -0x1
/* 0330 */ mfc1   $t9, $f18
.L334:
/* 0334 */ nop
/* 0338 */ bltz   $t9, .L328
/* 033C */ nop
.L340:
/* 0340 */ ctc1   $t0, $31
/* 0344 */ b      .L520
/* 0348 */ sb     $t9, 0xE($v1)
.L34C:
/* 034C */ lw     $t1, 0xDC($sp)
/* 0350 */ lw     $at, GOT_ro($gp)
/* 0354 */ addiu  $t3, $zero, 0x1
/* 0358 */ mtc1   $t1, $f4
/* 035C */ lwc1   $f0, %lo(ro_4)($at)
/* 0360 */ lui    $at, 0x4F00
/* 0364 */ cvt.s.w $f6, $f4
/* 0368 */ mul.s  $f8, $f6, $f0
/* 036C */ cfc1   $t2, $31
/* 0370 */ ctc1   $t3, $31
/* 0374 */ nop
/* 0378 */ cvt.w.s $f10, $f8
/* 037C */ cfc1   $t3, $31
/* 0380 */ nop
/* 0384 */ andi   $t3, $t3, 0x78
/* 0388 */ beql   $t3, $zero, .L3D8
/* 038C */ mfc1   $t3, $f10
/* 0390 */ mtc1   $at, $f10
/* 0394 */ addiu  $t3, $zero, 0x1
/* 0398 */ sub.s  $f10, $f8, $f10
/* 039C */ ctc1   $t3, $31
/* 03A0 */ nop
/* 03A4 */ cvt.w.s $f10, $f10
/* 03A8 */ cfc1   $t3, $31
/* 03AC */ nop
/* 03B0 */ andi   $t3, $t3, 0x78
/* 03B4 */ bnez   $t3, .L3CC
/* 03B8 */ nop
/* 03BC */ mfc1   $t3, $f10
/* 03C0 */ lui    $at, 0x8000
/* 03C4 */ b      .L3E4
/* 03C8 */ or     $t3, $t3, $at
.L3CC:
/* 03CC */ b      .L3E4
/* 03D0 */ addiu  $t3, $zero, -0x1
/* 03D4 */ mfc1   $t3, $f10
.L3D8:
/* 03D8 */ nop
/* 03DC */ bltz   $t3, .L3CC
/* 03E0 */ nop
.L3E4:
/* 03E4 */ sb     $t3, 0xC($v1)
/* 03E8 */ lw     $t4, 0xD8($sp)
/* 03EC */ ctc1   $t2, $31
/* 03F0 */ addiu  $t6, $zero, 0x1
/* 03F4 */ mtc1   $t4, $f16
/* 03F8 */ lui    $at, 0x4F00
/* 03FC */ cvt.s.w $f18, $f16
/* 0400 */ mul.s  $f4, $f18, $f0
/* 0404 */ cfc1   $t5, $31
/* 0408 */ ctc1   $t6, $31
/* 040C */ nop
/* 0410 */ cvt.w.s $f6, $f4
/* 0414 */ cfc1   $t6, $31
/* 0418 */ nop
/* 041C */ andi   $t6, $t6, 0x78
/* 0420 */ beql   $t6, $zero, .L470
/* 0424 */ mfc1   $t6, $f6
/* 0428 */ mtc1   $at, $f6
/* 042C */ addiu  $t6, $zero, 0x1
/* 0430 */ sub.s  $f6, $f4, $f6
/* 0434 */ ctc1   $t6, $31
/* 0438 */ nop
/* 043C */ cvt.w.s $f6, $f6
/* 0440 */ cfc1   $t6, $31
/* 0444 */ nop
/* 0448 */ andi   $t6, $t6, 0x78
/* 044C */ bnez   $t6, .L464
/* 0450 */ nop
/* 0454 */ mfc1   $t6, $f6
/* 0458 */ lui    $at, 0x8000
/* 045C */ b      .L47C
/* 0460 */ or     $t6, $t6, $at
.L464:
/* 0464 */ b      .L47C
/* 0468 */ addiu  $t6, $zero, -0x1
/* 046C */ mfc1   $t6, $f6
.L470:
/* 0470 */ nop
/* 0474 */ bltz   $t6, .L464
/* 0478 */ nop
.L47C:
/* 047C */ sb     $t6, 0xD($v1)
/* 0480 */ lw     $t7, 0xD4($sp)
/* 0484 */ ctc1   $t5, $31
/* 0488 */ addiu  $t0, $zero, 0x1
/* 048C */ mtc1   $t7, $f8
/* 0490 */ lui    $at, 0x4F00
/* 0494 */ cvt.s.w $f10, $f8
/* 0498 */ mul.s  $f16, $f10, $f0
/* 049C */ cfc1   $t8, $31
/* 04A0 */ ctc1   $t0, $31
/* 04A4 */ nop
/* 04A8 */ cvt.w.s $f18, $f16
/* 04AC */ cfc1   $t0, $31
/* 04B0 */ nop
/* 04B4 */ andi   $t0, $t0, 0x78
/* 04B8 */ beql   $t0, $zero, .L508
/* 04BC */ mfc1   $t0, $f18
/* 04C0 */ mtc1   $at, $f18
/* 04C4 */ addiu  $t0, $zero, 0x1
/* 04C8 */ sub.s  $f18, $f16, $f18
/* 04CC */ ctc1   $t0, $31
/* 04D0 */ nop
/* 04D4 */ cvt.w.s $f18, $f18
/* 04D8 */ cfc1   $t0, $31
/* 04DC */ nop
/* 04E0 */ andi   $t0, $t0, 0x78
/* 04E4 */ bnez   $t0, .L4FC
/* 04E8 */ nop
/* 04EC */ mfc1   $t0, $f18
/* 04F0 */ lui    $at, 0x8000
/* 04F4 */ b      .L514
/* 04F8 */ or     $t0, $t0, $at
.L4FC:
/* 04FC */ b      .L514
/* 0500 */ addiu  $t0, $zero, -0x1
/* 0504 */ mfc1   $t0, $f18
.L508:
/* 0508 */ nop
/* 050C */ bltz   $t0, .L4FC
/* 0510 */ nop
.L514:
/* 0514 */ ctc1   $t8, $31
/* 0518 */ sb     $t0, 0xE($v1)
/* 051C */ nop
.L520:
/* 0520 */ lh     $t9, 0x46($s0)
/* 0524 */ addiu  $at, $zero, 0xD1
/* 0528 */ bne    $t9, $at, .L574
/* 052C */ lui    $at, 0x4040
/* 0530 */ mtc1   $at, $f4
/* 0534 */ lui    $at, 0x41D0
/* 0538 */ mtc1   $at, $f6
/* 053C */ lui    $at, 0xC040
/* 0540 */ mtc1   $at, $f8
/* 0544 */ lui    $at, 0x3FC0
/* 0548 */ swc1   $f4, 0xBC($sp)
/* 054C */ swc1   $f6, 0xC0($sp)
/* 0550 */ swc1   $f8, 0xC4($sp)
/* 0554 */ lwc1   $f10, 0x8($s0)
/* 0558 */ mtc1   $at, $f16
/* 055C */ lui    $at, 0x41C8
/* 0560 */ mtc1   $at, $f4
/* 0564 */ mul.s  $f18, $f10, $f16
/* 0568 */ swc1   $f4, 0x6C($sp)
/* 056C */ b      .L5C8
/* 0570 */ swc1   $f18, 0xB8($sp)
.L574:
/* 0574 */ lui    $at, 0x4110
/* 0578 */ mtc1   $at, $f6
/* 057C */ lui    $at, 0x4234
/* 0580 */ mtc1   $at, $f8
/* 0584 */ lui    $at, 0xC110
/* 0588 */ mtc1   $at, $f10
/* 058C */ lw     $at, GOT_ro($gp)
/* 0590 */ swc1   $f6, 0xBC($sp)
/* 0594 */ swc1   $f8, 0xC0($sp)
/* 0598 */ swc1   $f10, 0xC4($sp)
/* 059C */ lwc1   $f16, 0x8($s0)
/* 05A0 */ lwc1   $f18, %lo(ro_8)($at)
/* 05A4 */ lui    $at, 0x3FC0
/* 05A8 */ mtc1   $at, $f6
/* 05AC */ mul.s  $f4, $f16, $f18
/* 05B0 */ lui    $at, 0x42A0
/* 05B4 */ mtc1   $at, $f10
/* 05B8 */ nop
/* 05BC */ swc1   $f10, 0x6C($sp)
/* 05C0 */ mul.s  $f8, $f4, $f6
/* 05C4 */ swc1   $f8, 0xB8($sp)
.L5C8:
/* 05C8 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 05CC */ addiu  $a0, $sp, 0x70
/* 05D0 */ or     $a1, $s0, $zero
/* 05D4 */ jalr   $t9
/* 05D8 */ nop
/* 05DC */ lw     $gp, 0x28($sp)
/* 05E0 */ addiu  $t1, $sp, 0xBC
/* 05E4 */ addiu  $t2, $sp, 0xC0
/* 05E8 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 05EC */ addiu  $t3, $sp, 0xC4
/* 05F0 */ sw     $t3, 0x18($sp)
/* 05F4 */ sw     $t2, 0x14($sp)
/* 05F8 */ sw     $t1, 0x10($sp)
/* 05FC */ addiu  $a0, $sp, 0x70
/* 0600 */ lw     $a1, 0xBC($sp)
/* 0604 */ lw     $a2, 0xC0($sp)
/* 0608 */ jalr   $t9
/* 060C */ lw     $a3, 0xC4($sp)
/* 0610 */ lw     $gp, 0x28($sp)
/* 0614 */ lwc1   $f4, 0xC4($sp)
/* 0618 */ lwc1   $f16, 0xBC($sp)
/* 061C */ lw     $at, GOT_D_80092A70($gp)
/* 0620 */ lw     $t9, GOT_camProject($gp)
/* 0624 */ lwc1   $f14, 0xC0($sp)
/* 0628 */ lwc1   $f18, 0x0($at)
/* 062C */ lw     $at, GOT_D_80092A74($gp)
/* 0630 */ addiu  $t4, $sp, 0x54
/* 0634 */ sub.s  $f12, $f16, $f18
/* 0638 */ lwc1   $f6, 0x0($at)
/* 063C */ addiu  $t5, $sp, 0x50
/* 0640 */ sw     $t5, 0x14($sp)
/* 0644 */ sub.s  $f0, $f4, $f6
/* 0648 */ swc1   $f12, 0x4C($sp)
/* 064C */ sw     $t4, 0x10($sp)
/* 0650 */ addiu  $a3, $sp, 0x58
/* 0654 */ mfc1   $a2, $f0
/* 0658 */ swc1   $f0, 0x44($sp)
/* 065C */ jalr   $t9
/* 0660 */ swc1   $f14, 0x48($sp)
/* 0664 */ lw     $gp, 0x28($sp)
/* 0668 */ addiu  $t6, $sp, 0x64
/* 066C */ sw     $t6, 0x10($sp)
/* 0670 */ lw     $t9, GOT_camToScreen($gp)
/* 0674 */ lwc1   $f12, 0x58($sp)
/* 0678 */ lwc1   $f14, 0x54($sp)
/* 067C */ lw     $a2, 0x50($sp)
/* 0680 */ addiu  $a3, $sp, 0x68
/* 0684 */ jalr   $t9
/* 0688 */ sw     $zero, 0x14($sp)
/* 068C */ lw     $gp, 0x28($sp)
/* 0690 */ lw     $a0, 0x68($sp)
/* 0694 */ lw     $a1, 0x64($sp)
/* 0698 */ lw     $t9, GOT_viReadDepth($gp)
/* 069C */ or     $a2, $s0, $zero
/* 06A0 */ jalr   $t9
/* 06A4 */ nop
/* 06A8 */ lw     $gp, 0x28($sp)
/* 06AC */ addiu  $t7, $sp, 0x3C
/* 06B0 */ addiu  $t8, $sp, 0x38
/* 06B4 */ lw     $t9, GOT_camGetDirectionFrom($gp)
/* 06B8 */ lwc1   $f14, 0xC0($sp)
/* 06BC */ sw     $v0, 0x5C($sp)
/* 06C0 */ sw     $t8, 0x14($sp)
/* 06C4 */ sw     $t7, 0x10($sp)
/* 06C8 */ lwc1   $f12, 0xBC($sp)
/* 06CC */ lw     $a2, 0xC4($sp)
/* 06D0 */ jalr   $t9
/* 06D4 */ addiu  $a3, $sp, 0x40
/* 06D8 */ lwc1   $f18, 0x6C($sp)
/* 06DC */ lwc1   $f16, 0x38($sp)
/* 06E0 */ lwc1   $f10, 0x44($sp)
/* 06E4 */ lwc1   $f8, 0x40($sp)
/* 06E8 */ mul.s  $f16, $f16, $f18
/* 06EC */ lw     $gp, 0x28($sp)
/* 06F0 */ lwc1   $f6, 0x3C($sp)
/* 06F4 */ mul.s  $f8, $f8, $f18
/* 06F8 */ lwc1   $f12, 0x4C($sp)
/* 06FC */ lwc1   $f14, 0x48($sp)
/* 0700 */ mul.s  $f18, $f6, $f18
/* 0704 */ addiu  $t9, $sp, 0x50
/* 0708 */ add.s  $f16, $f10, $f16
/* 070C */ sw     $t9, 0x14($sp)
/* 0710 */ lw     $t9, GOT_camProject($gp)
/* 0714 */ add.s  $f12, $f12, $f8
/* 0718 */ mfc1   $a2, $f16
/* 071C */ addiu  $t0, $sp, 0x54
/* 0720 */ add.s  $f14, $f14, $f18
/* 0724 */ addiu  $a3, $sp, 0x58
/* 0728 */ jalr   $t9
/* 072C */ sw     $t0, 0x10($sp)
/* 0730 */ lw     $gp, 0x28($sp)
/* 0734 */ addiu  $t1, $sp, 0x60
/* 0738 */ sw     $t1, 0x14($sp)
/* 073C */ lw     $t9, GOT_camToScreen($gp)
/* 0740 */ lwc1   $f12, 0x58($sp)
/* 0744 */ lwc1   $f14, 0x54($sp)
/* 0748 */ lw     $a2, 0x50($sp)
/* 074C */ or     $a3, $zero, $zero
/* 0750 */ jalr   $t9
/* 0754 */ sw     $zero, 0x10($sp)
/* 0758 */ lw     $t2, 0xE0($sp)
/* 075C */ lw     $gp, 0x28($sp)
/* 0760 */ lb     $v0, 0x14($t2)
/* 0764 */ blez   $v0, .L780
/* 0768 */ nop
/* 076C */ lw     $t3, GOT_D_8008C950($gp)
/* 0770 */ lbu    $t3, 0x0($t3)
/* 0774 */ subu   $t4, $v0, $t3
/* 0778 */ b      .L814
/* 077C */ sb     $t4, 0x14($t2)
.L780:
/* 0780 */ lw     $t9, GOT_viIsOnScreen($gp)
/* 0784 */ lw     $a0, 0x68($sp)
/* 0788 */ lw     $a1, 0x64($sp)
/* 078C */ jalr   $t9
/* 0790 */ nop
/* 0794 */ beqz   $v0, .L7F0
/* 0798 */ lw     $gp, 0x28($sp)
/* 079C */ lw     $v0, 0x60($sp)
/* 07A0 */ lw     $t5, 0x5C($sp)
/* 07A4 */ blez   $v0, .L7F0
/* 07A8 */ slt    $at, $v0, $t5
/* 07AC */ beqz   $at, .L7F0
/* 07B0 */ nop
/* 07B4 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 07B8 */ addiu  $t6, $zero, -0x1
/* 07BC */ sw     $t6, 0x10($sp)
/* 07C0 */ lw     $t7, 0x0($t7)
/* 07C4 */ sw     $zero, 0x14($sp)
/* 07C8 */ lui    $a3, 0x20
/* 07CC */ lw     $t8, 0x0($t7)
/* 07D0 */ ori    $a3, $a3, 0x11
/* 07D4 */ or     $a0, $s0, $zero
/* 07D8 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 07DC */ addiu  $a1, $zero, 0x1F8
/* 07E0 */ addiu  $a2, $sp, 0xB0
/* 07E4 */ jalr   $t9
/* 07E8 */ nop
/* 07EC */ lw     $gp, 0x28($sp)
.L7F0:
/* 07F0 */ lw     $t9, GOT_mathRnd($gp)
/* 07F4 */ addiu  $a0, $zero, -0xA
/* 07F8 */ addiu  $a1, $zero, 0xA
/* 07FC */ jalr   $t9
/* 0800 */ nop
/* 0804 */ lw     $t1, 0xE0($sp)
/* 0808 */ lw     $gp, 0x28($sp)
/* 080C */ addiu  $t0, $v0, 0x3C
/* 0810 */ sb     $t0, 0x14($t1)
.L814:
/* 0814 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0818 */ jalr   $t9
/* 081C */ nop
/* 0820 */ lw     $gp, 0x28($sp)
/* 0824 */ addiu  $a0, $v0, 0x18
/* 0828 */ addiu  $a1, $s0, 0x18
/* 082C */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 0830 */ jalr   $t9
/* 0834 */ nop
/* 0838 */ lw     $gp, 0x28($sp)
/* 083C */ lw     $v0, 0xE0($sp)
/* 0840 */ lw     $at, GOT_ro($gp)
/* 0844 */ lwc1   $f8, %lo(ro_C)($at)
/* 0848 */ c.lt.s $f0, $f8
/* 084C */ nop
/* 0850 */ bc1fl  .L8D0
/* 0854 */ lw     $ra, 0x2C($sp)
/* 0858 */ lw     $at, GOT_D_8008C958($gp)
/* 085C */ lwc1   $f10, 0x24($v0)
/* 0860 */ mtc1   $zero, $f6
/* 0864 */ lwc1   $f16, 0x0($at)
/* 0868 */ sub.s  $f18, $f10, $f16
/* 086C */ swc1   $f18, 0x24($v0)
/* 0870 */ lwc1   $f4, 0x24($v0)
/* 0874 */ c.lt.s $f4, $f6
/* 0878 */ nop
/* 087C */ bc1fl  .L8D0
/* 0880 */ lw     $ra, 0x2C($sp)
/* 0884 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 0888 */ addiu  $t3, $zero, -0x1
/* 088C */ sw     $t3, 0x10($sp)
/* 0890 */ lw     $t4, 0x0($t4)
/* 0894 */ sw     $zero, 0x14($sp)
/* 0898 */ or     $a0, $s0, $zero
/* 089C */ lw     $t2, 0x0($t4)
/* 08A0 */ addiu  $a1, $zero, 0x20D
/* 08A4 */ or     $a2, $zero, $zero
/* 08A8 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 08AC */ addiu  $a3, $zero, 0x2
/* 08B0 */ jalr   $t9
/* 08B4 */ nop
/* 08B8 */ lui    $at, 0x4140
/* 08BC */ mtc1   $at, $f8
/* 08C0 */ lw     $t5, 0xE0($sp)
/* 08C4 */ lw     $gp, 0x28($sp)
/* 08C8 */ swc1   $f8, 0x24($t5)
/* 08CC */ lw     $ra, 0x2C($sp)
.L8D0:
/* 08D0 */ lw     $s0, 0x24($sp)
/* 08D4 */ addiu  $sp, $sp, 0xE8
/* 08D8 */ jr     $ra
/* 08DC */ nop

# export 2
glabel DIM2Crystal_update
/* 08E0 */ sw     $a0, 0x0($sp)
/* 08E4 */ jr     $ra
/* 08E8 */ nop

# export 3
glabel DIM2Crystal_print
/* 08EC */ lui    $gp, 0x0
/* 08F0 */ ori    $gp, $gp, 0x0
/* 08F4 */ nop
/* 08F8 */ addiu  $sp, $sp, -0x28
/* 08FC */ sw     $ra, 0x24($sp)
/* 0900 */ sw     $gp, 0x20($sp)
/* 0904 */ lb     $t6, 0x3F($sp)
/* 0908 */ lw     $t7, 0x38($sp)
/* 090C */ lui    $at, 0x3F80
/* 0910 */ beql   $t6, $zero, .L934
/* 0914 */ lw     $ra, 0x24($sp)
/* 0918 */ lw     $t9, GOT_objDrawModel($gp)
/* 091C */ mtc1   $at, $f18
/* 0920 */ sw     $t7, 0x10($sp)
/* 0924 */ jalr   $t9
/* 0928 */ swc1   $f18, 0x14($sp)
/* 092C */ lw     $gp, 0x20($sp)
/* 0930 */ lw     $ra, 0x24($sp)
.L934:
/* 0934 */ addiu  $sp, $sp, 0x28
/* 0938 */ jr     $ra
/* 093C */ nop

# export 4
glabel DIM2Crystal_free
/* 0940 */ sw     $a0, 0x0($sp)
/* 0944 */ sw     $a1, 0x4($sp)
/* 0948 */ jr     $ra
/* 094C */ nop

# export 5
glabel DIM2Crystal_getModelFlags
/* 0950 */ sw     $a0, 0x0($sp)
/* 0954 */ or     $v0, $zero, $zero
/* 0958 */ jr     $ra
/* 095C */ nop

# export 6
glabel DIM2Crystal_getStateSize
/* 0960 */ sw     $a0, 0x0($sp)
/* 0964 */ sw     $a1, 0x4($sp)
/* 0968 */ addiu  $v0, $zero, 0x28
/* 096C */ jr     $ra
/* 0970 */ nop
/* 0974 */ nop
/* 0978 */ nop
/* 097C */ nop

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
ro_4:
    .word 0x3F59999A  # 0.85f
ro_8:
    .word 0x3F8CCCCD  # 1.1f
ro_C:
    .word 0x47AFC800  # 90000f
