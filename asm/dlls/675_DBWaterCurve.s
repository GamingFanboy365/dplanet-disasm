# DLL 675 (id 0x81D2): DBWaterCurve (objects: DBWaterCurve)
# text 0xCC0, rodata 0x40, data 0x360, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DBWaterCurve_ctor
dll_dtor   DBWaterCurve_dtor
dll_export DBWaterCurve_setup  # 0
dll_export DBWaterCurve_control  # 1
dll_export DBWaterCurve_update  # 2
dll_export DBWaterCurve_print  # 3
dll_export DBWaterCurve_free  # 4
dll_export DBWaterCurve_getModelFlags  # 5
dll_export DBWaterCurve_getStateSize  # 6
dll_header_end

dll_got
got_import objFindTexture, 0x10
got_import bitTableGet, 0x14
got_import D_8008C950, 0x18
got_import bitTableSet, 0x1C
got_import joyGetPressed, 0x20
got_import gDLL_partfx, 0x24
got_import objDrawModel, 0x28
got_import mathRnd, 0x2C
got_import sinCosF_B, 0x30
got_import sinCosF_A, 0x34
dll_gp_relocs
    .word DBWaterCurve_setup
    .word DBWaterCurve_control
    .word DBWaterCurve_print
    .word DBWaterCurve_scrollTexture
    .word DBWaterCurve_updateJet
dll_data_relocs
dll_got_end

dll_text

glabel DBWaterCurve_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBWaterCurve_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBWaterCurve_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x38
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x3C($sp)
/* 0034 */ sw     $a2, 0x40($sp)
/* 0038 */ or     $a3, $a0, $zero
/* 003C */ lw     $t9, GOT_objFindTexture($gp)
/* 0040 */ or     $a0, $a3, $zero
/* 0044 */ or     $a1, $zero, $zero
/* 0048 */ or     $a2, $zero, $zero
/* 004C */ jalr   $t9
/* 0050 */ sw     $a3, 0x38($sp)
/* 0054 */ lw     $gp, 0x18($sp)
/* 0058 */ lw     $a1, 0x3C($sp)
/* 005C */ beqz   $v0, .L68
/* 0060 */ lw     $a3, 0x38($sp)
/* 0064 */ sw     $zero, 0x0($v0)
.L68:
/* 0068 */ lb     $t6, 0x18($a1)
/* 006C */ lw     $v1, 0xB8($a3)
/* 0070 */ sll    $t7, $t6, 8
/* 0074 */ sh     $t7, 0x0($a3)
/* 0078 */ lh     $t8, 0x1C($a1)
/* 007C */ sll    $t9, $t8, 8
/* 0080 */ sh     $t9, 0x2($a3)
/* 0084 */ sb     $zero, 0x45($v1)
/* 0088 */ lw     $t9, GOT_bitTableGet($gp)
/* 008C */ lh     $a0, 0x1E($a1)
/* 0090 */ sw     $a3, 0x38($sp)
/* 0094 */ jalr   $t9
/* 0098 */ sw     $v1, 0x24($sp)
/* 009C */ lw     $gp, 0x18($sp)
/* 00A0 */ lw     $v1, 0x24($sp)
/* 00A4 */ beqz   $v0, .LB4
/* 00A8 */ lw     $a3, 0x38($sp)
/* 00AC */ addiu  $t0, $zero, 0x5
/* 00B0 */ sb     $t0, 0x45($v1)
.LB4:
/* 00B4 */ lb     $t2, 0xAD($a3)
/* 00B8 */ lw     $t1, 0x7C($a3)
/* 00BC */ lw     $at, GOT_ro($gp)
/* 00C0 */ sll    $t3, $t2, 2
/* 00C4 */ addu   $t4, $t1, $t3
/* 00C8 */ lw     $v0, 0x0($t4)
/* 00CC */ lwc1   $f4, %lo(ro_10)($at)
/* 00D0 */ lw     $at, GOT_ro($gp)
/* 00D4 */ lw     $a2, 0x0($v0)
/* 00D8 */ swc1   $f4, 0x4($v1)
/* 00DC */ lwc1   $f6, %lo(ro_14)($at)
/* 00E0 */ or     $a0, $zero, $zero
/* 00E4 */ or     $a1, $zero, $zero
/* 00E8 */ swc1   $f6, 0x0($v1)
/* 00EC */ lh     $t5, 0x62($a2)
/* 00F0 */ blezl  $t5, .L15C
/* 00F4 */ lw     $ra, 0x1C($sp)
/* 00F8 */ lw     $t6, 0x4($a2)
.LFC:
/* 00FC */ lwc1   $f10, 0x4($v1)
/* 0100 */ addu   $t7, $t6, $a1
/* 0104 */ lh     $v0, 0x4($t7)
/* 0108 */ mtc1   $v0, $f8
/* 010C */ nop
/* 0110 */ cvt.s.w $f0, $f8
/* 0114 */ c.lt.s $f10, $f0
/* 0118 */ nop
/* 011C */ bc1fl  .L12C
/* 0120 */ lwc1   $f16, 0x0($v1)
/* 0124 */ swc1   $f0, 0x4($v1)
/* 0128 */ lwc1   $f16, 0x0($v1)
.L12C:
/* 012C */ c.lt.s $f0, $f16
/* 0130 */ nop
/* 0134 */ bc1fl  .L144
/* 0138 */ lh     $t8, 0x62($a2)
/* 013C */ swc1   $f0, 0x0($v1)
/* 0140 */ lh     $t8, 0x62($a2)
.L144:
/* 0144 */ addiu  $a0, $a0, 0x1
/* 0148 */ addiu  $a1, $a1, 0x10
/* 014C */ slt    $at, $a0, $t8
/* 0150 */ bnel   $at, $zero, .LFC
/* 0154 */ lw     $t6, 0x4($a2)
/* 0158 */ lw     $ra, 0x1C($sp)
.L15C:
/* 015C */ addiu  $sp, $sp, 0x38
/* 0160 */ jr     $ra
/* 0164 */ nop

# export 1
glabel DBWaterCurve_control
/* 0168 */ lui    $gp, 0x0
/* 016C */ ori    $gp, $gp, 0x0
/* 0170 */ nop
/* 0174 */ addiu  $sp, $sp, -0x70
/* 0178 */ sw     $s1, 0x34($sp)
/* 017C */ or     $s1, $a0, $zero
/* 0180 */ sw     $ra, 0x3C($sp)
/* 0184 */ sw     $gp, 0x38($sp)
/* 0188 */ sw     $s0, 0x30($sp)
/* 018C */ lw     $t1, 0x4C($s1)
/* 0190 */ lw     $s0, 0xB8($s1)
/* 0194 */ lw     $t8, GOT_data($gp)
/* 0198 */ lh     $t6, 0x1A($t1)
/* 019C */ lh     $t9, 0x4A($s0)
/* 01A0 */ addiu  $t8, $t8, %lo(data_0)
/* 01A4 */ sll    $t7, $t6, 2
/* 01A8 */ subu   $t7, $t7, $t6
/* 01AC */ sll    $t7, $t7, 3
/* 01B0 */ bgtz   $t9, .L21C
/* 01B4 */ addu   $v1, $t7, $t8
/* 01B8 */ lw     $t2, GOT_D_8008C950($gp)
/* 01BC */ lbu    $v0, 0x45($s0)
/* 01C0 */ lbu    $t2, 0x0($t2)
/* 01C4 */ slti   $at, $v0, 0x4
/* 01C8 */ addiu  $t3, $t2, 0x80
/* 01CC */ beqz   $v0, .L21C
/* 01D0 */ sh     $t3, 0x4A($s0)
/* 01D4 */ beqz   $at, .L21C
/* 01D8 */ addiu  $t4, $v0, 0x1
/* 01DC */ andi   $t5, $t4, 0xFF
/* 01E0 */ addiu  $at, $zero, 0x2
/* 01E4 */ bne    $t5, $at, .L21C
/* 01E8 */ sb     $t4, 0x45($s0)
/* 01EC */ lh     $t6, 0x1A($t1)
/* 01F0 */ addiu  $a0, $zero, 0x412
/* 01F4 */ bnez   $t6, .L21C
/* 01F8 */ nop
/* 01FC */ lw     $t9, GOT_bitTableSet($gp)
/* 0200 */ addiu  $a1, $zero, 0x1
/* 0204 */ sw     $v1, 0x48($sp)
/* 0208 */ jalr   $t9
/* 020C */ sw     $t1, 0x6C($sp)
/* 0210 */ lw     $gp, 0x38($sp)
/* 0214 */ lw     $v1, 0x48($sp)
/* 0218 */ lw     $t1, 0x6C($sp)
.L21C:
/* 021C */ lw     $t8, GOT_D_8008C950($gp)
/* 0220 */ lh     $t7, 0x4A($s0)
/* 0224 */ or     $a0, $s1, $zero
/* 0228 */ lbu    $t8, 0x0($t8)
/* 022C */ or     $a1, $s0, $zero
/* 0230 */ subu   $t9, $t7, $t8
/* 0234 */ sh     $t9, 0x4A($s0)
/* 0238 */ lh     $t2, 0x4A($s0)
/* 023C */ bgez   $t2, .L248
/* 0240 */ nop
/* 0244 */ sh     $zero, 0x4A($s0)
.L248:
/* 0248 */ lw     $t9, GOT_text($gp)
/* 024C */ lh     $a2, 0x1A($t1)
/* 0250 */ sw     $t1, 0x6C($sp)
/* 0254 */ addiu  $t9, $t9, %lo(DBWaterCurve_scrollTexture)
/* 0258 */ jalr   $t9
/* 025C */ sw     $v1, 0x48($sp)
/* 0260 */ lbu    $t3, 0x45($s0)
/* 0264 */ lw     $v1, 0x48($sp)
/* 0268 */ lw     $gp, 0x38($sp)
/* 026C */ sltiu  $at, $t3, 0x6
/* 0270 */ lw     $t1, 0x6C($sp)
/* 0274 */ beqz   $at, .L66C
/* 0278 */ lw     $t0, 0x14($v1)
/* 027C */ lw     $at, GOT_ro($gp)
/* 0280 */ sll    $t3, $t3, 2
/* 0284 */ addu   $at, $at, $t3
/* 0288 */ lw     $t3, %lo(jtbl_18)($at)
/* 028C */ addu   $t3, $t3, $gp
/* 0290 */ jr     $t3
/* 0294 */ nop
.L298:
/* 0298 */ lw     $t9, GOT_bitTableGet($gp)
/* 029C */ lh     $a0, 0x20($t1)
/* 02A0 */ sw     $t1, 0x6C($sp)
/* 02A4 */ sw     $t0, 0x64($sp)
/* 02A8 */ jalr   $t9
/* 02AC */ sw     $v1, 0x48($sp)
/* 02B0 */ lw     $gp, 0x38($sp)
/* 02B4 */ lw     $v1, 0x48($sp)
/* 02B8 */ lw     $t0, 0x64($sp)
/* 02BC */ beqz   $v0, .L344
/* 02C0 */ lw     $t1, 0x6C($sp)
/* 02C4 */ sh     $t0, 0x4A($s0)
/* 02C8 */ lh     $t5, 0x4A($s0)
/* 02CC */ mtc1   $t0, $f8
/* 02D0 */ lui    $at, 0xBF80
/* 02D4 */ mtc1   $t5, $f4
/* 02D8 */ cvt.s.w $f10, $f8
/* 02DC */ mtc1   $at, $f18
/* 02E0 */ addiu  $t4, $zero, 0x1
/* 02E4 */ sb     $t4, 0x45($s0)
/* 02E8 */ lw     $a2, 0x0($s0)
/* 02EC */ cvt.s.w $f6, $f4
/* 02F0 */ lw     $a3, 0x4($s0)
/* 02F4 */ swc1   $f18, 0x10($sp)
/* 02F8 */ lwc1   $f4, 0x0($v1)
/* 02FC */ lw     $t9, GOT_text($gp)
/* 0300 */ addiu  $t7, $sp, 0x4C
/* 0304 */ div.s  $f16, $f6, $f10
/* 0308 */ swc1   $f4, 0x14($sp)
/* 030C */ lwc1   $f8, 0x4($v1)
/* 0310 */ addiu  $t9, $t9, %lo(DBWaterCurve_updateJet)
/* 0314 */ or     $a0, $s1, $zero
/* 0318 */ swc1   $f8, 0x18($sp)
/* 031C */ lwc1   $f6, 0x8($v1)
/* 0320 */ swc1   $f6, 0x1C($sp)
/* 0324 */ lh     $t6, 0x1A($t1)
/* 0328 */ sw     $t7, 0x24($sp)
/* 032C */ sw     $t6, 0x20($sp)
/* 0330 */ mfc1   $a1, $f16
/* 0334 */ jalr   $t9
/* 0338 */ nop
/* 033C */ b      .L66C
/* 0340 */ lw     $gp, 0x38($sp)
.L344:
/* 0344 */ lw     $t9, GOT_joyGetPressed($gp)
/* 0348 */ or     $a0, $zero, $zero
/* 034C */ sw     $t1, 0x6C($sp)
/* 0350 */ jalr   $t9
/* 0354 */ nop
/* 0358 */ andi   $t8, $v0, 0x4000
/* 035C */ lw     $gp, 0x38($sp)
/* 0360 */ beqz   $t8, .L66C
/* 0364 */ lw     $t1, 0x6C($sp)
/* 0368 */ lw     $t9, GOT_bitTableSet($gp)
/* 036C */ lh     $a0, 0x20($t1)
/* 0370 */ addiu  $a1, $zero, 0x1
/* 0374 */ jalr   $t9
/* 0378 */ nop
/* 037C */ b      .L66C
/* 0380 */ lw     $gp, 0x38($sp)
.L384:
/* 0384 */ lh     $t9, 0x4A($s0)
/* 0388 */ mtc1   $t0, $f18
/* 038C */ lui    $at, 0xBF80
/* 0390 */ mtc1   $t9, $f10
/* 0394 */ cvt.s.w $f4, $f18
/* 0398 */ mtc1   $at, $f6
/* 039C */ lw     $a2, 0x0($s0)
/* 03A0 */ lw     $a3, 0x4($s0)
/* 03A4 */ swc1   $f6, 0x10($sp)
/* 03A8 */ cvt.s.w $f16, $f10
/* 03AC */ lwc1   $f10, 0x0($v1)
/* 03B0 */ lw     $t9, GOT_text($gp)
/* 03B4 */ addiu  $t3, $sp, 0x4C
/* 03B8 */ swc1   $f10, 0x14($sp)
/* 03BC */ lwc1   $f18, 0x4($v1)
/* 03C0 */ div.s  $f8, $f16, $f4
/* 03C4 */ addiu  $t9, $t9, %lo(DBWaterCurve_updateJet)
/* 03C8 */ swc1   $f18, 0x18($sp)
/* 03CC */ lwc1   $f16, 0x8($v1)
/* 03D0 */ or     $a0, $s1, $zero
/* 03D4 */ swc1   $f16, 0x1C($sp)
/* 03D8 */ lh     $t2, 0x1A($t1)
/* 03DC */ sw     $t3, 0x24($sp)
/* 03E0 */ sw     $t2, 0x20($sp)
/* 03E4 */ mfc1   $a1, $f8
/* 03E8 */ jalr   $t9
/* 03EC */ nop
/* 03F0 */ lw     $gp, 0x38($sp)
/* 03F4 */ addiu  $t4, $zero, -0x1
/* 03F8 */ sw     $t4, 0x10($sp)
/* 03FC */ lw     $s0, GOT_gDLL_partfx($gp)
/* 0400 */ sw     $zero, 0x14($sp)
/* 0404 */ or     $a0, $s1, $zero
/* 0408 */ lw     $t5, 0x0($s0)
/* 040C */ addiu  $a1, $zero, 0x3C9
/* 0410 */ addiu  $a2, $sp, 0x4C
/* 0414 */ lw     $t6, 0x0($t5)
/* 0418 */ or     $a3, $zero, $zero
/* 041C */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 0420 */ jalr   $t9
/* 0424 */ nop
/* 0428 */ lw     $t8, 0x0($s0)
/* 042C */ addiu  $t7, $zero, -0x1
/* 0430 */ sw     $t7, 0x10($sp)
/* 0434 */ sw     $zero, 0x14($sp)
/* 0438 */ lw     $t2, 0x0($t8)
/* 043C */ lw     $gp, 0x38($sp)
/* 0440 */ or     $a0, $s1, $zero
/* 0444 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0448 */ addiu  $a1, $zero, 0x3C9
/* 044C */ addiu  $a2, $sp, 0x4C
/* 0450 */ jalr   $t9
/* 0454 */ or     $a3, $zero, $zero
/* 0458 */ b      .L66C
/* 045C */ lw     $gp, 0x38($sp)
.L460:
/* 0460 */ lh     $t3, 0x4A($s0)
/* 0464 */ mtc1   $t0, $f6
/* 0468 */ mtc1   $zero, $f16
/* 046C */ mtc1   $t3, $f4
/* 0470 */ cvt.s.w $f10, $f6
/* 0474 */ lw     $a2, 0x0($s0)
/* 0478 */ lw     $a3, 0x4($s0)
/* 047C */ swc1   $f16, 0x10($sp)
/* 0480 */ lw     $t9, GOT_text($gp)
/* 0484 */ cvt.s.w $f8, $f4
/* 0488 */ lwc1   $f4, 0x0($v1)
/* 048C */ addiu  $t5, $sp, 0x4C
/* 0490 */ addiu  $t9, $t9, %lo(DBWaterCurve_updateJet)
/* 0494 */ swc1   $f4, 0x14($sp)
/* 0498 */ lwc1   $f6, 0x4($v1)
/* 049C */ div.s  $f18, $f8, $f10
/* 04A0 */ or     $a0, $s1, $zero
/* 04A4 */ swc1   $f6, 0x18($sp)
/* 04A8 */ lwc1   $f8, 0x8($v1)
/* 04AC */ swc1   $f8, 0x1C($sp)
/* 04B0 */ lh     $t4, 0x1A($t1)
/* 04B4 */ sw     $t5, 0x24($sp)
/* 04B8 */ sw     $t4, 0x20($sp)
/* 04BC */ mfc1   $a1, $f18
/* 04C0 */ jalr   $t9
/* 04C4 */ nop
/* 04C8 */ lw     $gp, 0x38($sp)
/* 04CC */ addiu  $t6, $zero, -0x1
/* 04D0 */ sw     $t6, 0x10($sp)
/* 04D4 */ lw     $s0, GOT_gDLL_partfx($gp)
/* 04D8 */ sw     $zero, 0x14($sp)
/* 04DC */ or     $a0, $s1, $zero
/* 04E0 */ lw     $t7, 0x0($s0)
/* 04E4 */ addiu  $a1, $zero, 0x3C9
/* 04E8 */ addiu  $a2, $sp, 0x4C
/* 04EC */ lw     $t8, 0x0($t7)
/* 04F0 */ or     $a3, $zero, $zero
/* 04F4 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 04F8 */ jalr   $t9
/* 04FC */ nop
/* 0500 */ lw     $t3, 0x0($s0)
/* 0504 */ addiu  $t2, $zero, -0x1
/* 0508 */ sw     $t2, 0x10($sp)
/* 050C */ sw     $zero, 0x14($sp)
/* 0510 */ lw     $t4, 0x0($t3)
/* 0514 */ lw     $gp, 0x38($sp)
/* 0518 */ or     $a0, $s1, $zero
/* 051C */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 0520 */ addiu  $a1, $zero, 0x3C9
/* 0524 */ addiu  $a2, $sp, 0x4C
/* 0528 */ jalr   $t9
/* 052C */ or     $a3, $zero, $zero
/* 0530 */ lw     $t6, 0x0($s0)
/* 0534 */ addiu  $t5, $zero, -0x1
/* 0538 */ sw     $t5, 0x10($sp)
/* 053C */ sw     $zero, 0x14($sp)
/* 0540 */ lw     $t7, 0x0($t6)
/* 0544 */ lw     $gp, 0x38($sp)
/* 0548 */ or     $a0, $s1, $zero
/* 054C */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 0550 */ addiu  $a1, $zero, 0x3C9
/* 0554 */ addiu  $a2, $sp, 0x4C
/* 0558 */ jalr   $t9
/* 055C */ or     $a3, $zero, $zero
/* 0560 */ lw     $t2, 0x0($s0)
/* 0564 */ addiu  $t8, $zero, -0x1
/* 0568 */ sw     $t8, 0x10($sp)
/* 056C */ sw     $zero, 0x14($sp)
/* 0570 */ lw     $t3, 0x0($t2)
/* 0574 */ lw     $gp, 0x38($sp)
/* 0578 */ or     $a0, $s1, $zero
/* 057C */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 0580 */ addiu  $a1, $zero, 0x3C9
/* 0584 */ addiu  $a2, $sp, 0x4C
/* 0588 */ jalr   $t9
/* 058C */ or     $a3, $zero, $zero
/* 0590 */ b      .L66C
/* 0594 */ lw     $gp, 0x38($sp)
.L598:
/* 0598 */ lh     $t4, 0x4A($s0)
/* 059C */ mtc1   $t0, $f16
/* 05A0 */ lui    $at, 0x3F80
/* 05A4 */ mtc1   $t4, $f10
/* 05A8 */ cvt.s.w $f4, $f16
/* 05AC */ mtc1   $at, $f8
/* 05B0 */ lw     $a2, 0x0($s0)
/* 05B4 */ lw     $a3, 0x4($s0)
/* 05B8 */ swc1   $f8, 0x10($sp)
/* 05BC */ cvt.s.w $f18, $f10
/* 05C0 */ lwc1   $f10, 0x0($v1)
/* 05C4 */ lw     $t9, GOT_text($gp)
/* 05C8 */ addiu  $t6, $sp, 0x4C
/* 05CC */ swc1   $f10, 0x14($sp)
/* 05D0 */ lwc1   $f16, 0x4($v1)
/* 05D4 */ div.s  $f6, $f18, $f4
/* 05D8 */ addiu  $t9, $t9, %lo(DBWaterCurve_updateJet)
/* 05DC */ swc1   $f16, 0x18($sp)
/* 05E0 */ lwc1   $f18, 0x8($v1)
/* 05E4 */ or     $a0, $s1, $zero
/* 05E8 */ swc1   $f18, 0x1C($sp)
/* 05EC */ lh     $t5, 0x1A($t1)
/* 05F0 */ sw     $t6, 0x24($sp)
/* 05F4 */ sw     $t5, 0x20($sp)
/* 05F8 */ mfc1   $a1, $f6
/* 05FC */ jalr   $t9
/* 0600 */ nop
/* 0604 */ lw     $gp, 0x38($sp)
/* 0608 */ addiu  $t7, $zero, -0x1
/* 060C */ sw     $t7, 0x10($sp)
/* 0610 */ lw     $s0, GOT_gDLL_partfx($gp)
/* 0614 */ sw     $zero, 0x14($sp)
/* 0618 */ or     $a0, $s1, $zero
/* 061C */ lw     $t8, 0x0($s0)
/* 0620 */ addiu  $a1, $zero, 0x3C9
/* 0624 */ addiu  $a2, $sp, 0x4C
/* 0628 */ lw     $t2, 0x0($t8)
/* 062C */ or     $a3, $zero, $zero
/* 0630 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0634 */ jalr   $t9
/* 0638 */ nop
/* 063C */ b      .L66C
/* 0640 */ lw     $gp, 0x38($sp)
.L644:
/* 0644 */ lw     $t9, GOT_bitTableSet($gp)
/* 0648 */ lh     $a0, 0x1E($t1)
/* 064C */ addiu  $a1, $zero, 0x1
/* 0650 */ jalr   $t9
/* 0654 */ nop
/* 0658 */ lw     $gp, 0x38($sp)
/* 065C */ addiu  $t3, $zero, 0x1
/* 0660 */ b      .L66C
/* 0664 */ sb     $t3, 0x45($s0)
.L668:
/* 0668 */ sb     $zero, 0x36($s1)
.L66C:
/* 066C */ lw     $ra, 0x3C($sp)
/* 0670 */ lw     $s0, 0x30($sp)
/* 0674 */ lw     $s1, 0x34($sp)
/* 0678 */ jr     $ra
/* 067C */ addiu  $sp, $sp, 0x70

# export 2
glabel DBWaterCurve_update
/* 0680 */ sw     $a0, 0x0($sp)
/* 0684 */ jr     $ra
/* 0688 */ nop

# export 3
glabel DBWaterCurve_print
/* 068C */ lui    $gp, 0x0
/* 0690 */ ori    $gp, $gp, 0x0
/* 0694 */ nop
/* 0698 */ addiu  $sp, $sp, -0x28
/* 069C */ sw     $ra, 0x24($sp)
/* 06A0 */ sw     $gp, 0x20($sp)
/* 06A4 */ lb     $t6, 0x3F($sp)
/* 06A8 */ lw     $t7, 0x38($sp)
/* 06AC */ lui    $at, 0x3F80
/* 06B0 */ beql   $t6, $zero, .L6D4
/* 06B4 */ lw     $ra, 0x24($sp)
/* 06B8 */ lw     $t9, GOT_objDrawModel($gp)
/* 06BC */ mtc1   $at, $f18
/* 06C0 */ sw     $t7, 0x10($sp)
/* 06C4 */ jalr   $t9
/* 06C8 */ swc1   $f18, 0x14($sp)
/* 06CC */ lw     $gp, 0x20($sp)
/* 06D0 */ lw     $ra, 0x24($sp)
.L6D4:
/* 06D4 */ addiu  $sp, $sp, 0x28
/* 06D8 */ jr     $ra
/* 06DC */ nop

# export 4
glabel DBWaterCurve_free
/* 06E0 */ sw     $a0, 0x0($sp)
/* 06E4 */ sw     $a1, 0x4($sp)
/* 06E8 */ jr     $ra
/* 06EC */ nop

# export 5
glabel DBWaterCurve_getModelFlags
/* 06F0 */ sw     $a0, 0x0($sp)
/* 06F4 */ or     $v0, $zero, $zero
/* 06F8 */ jr     $ra
/* 06FC */ nop

# export 6
glabel DBWaterCurve_getStateSize
/* 0700 */ sw     $a0, 0x0($sp)
/* 0704 */ sw     $a1, 0x4($sp)
/* 0708 */ addiu  $v0, $zero, 0x4C
/* 070C */ jr     $ra
/* 0710 */ nop

# same code as DBwaterhole_scrollTexture: scrolls its texture forward or back
glabel DBWaterCurve_scrollTexture
/* 0714 */ lui    $gp, 0x0
/* 0718 */ ori    $gp, $gp, 0x0
/* 071C */ nop
/* 0720 */ addiu  $sp, $sp, -0x20
/* 0724 */ sw     $ra, 0x1C($sp)
/* 0728 */ sw     $gp, 0x18($sp)
/* 072C */ sw     $a1, 0x24($sp)
/* 0730 */ sw     $a2, 0x28($sp)
/* 0734 */ lw     $t9, GOT_objFindTexture($gp)
/* 0738 */ or     $a1, $zero, $zero
/* 073C */ or     $a2, $zero, $zero
/* 0740 */ jalr   $t9
/* 0744 */ nop
/* 0748 */ beqz   $v0, .L7E4
/* 074C */ lw     $gp, 0x18($sp)
/* 0750 */ lw     $t6, 0x28($sp)
/* 0754 */ bnel   $t6, $zero, .L7A8
/* 0758 */ lh     $t3, 0xA($v0)
/* 075C */ lh     $t7, 0xA($v0)
/* 0760 */ addiu  $t8, $t7, -0x40
/* 0764 */ sh     $t8, 0xA($v0)
/* 0768 */ lh     $v1, 0xA($v0)
/* 076C */ slti   $at, $v1, 0x800
/* 0770 */ beql   $at, $zero, .L784
/* 0774 */ lh     $t0, 0x8($v0)
/* 0778 */ addiu  $t9, $v1, 0x800
/* 077C */ sh     $t9, 0xA($v0)
/* 0780 */ lh     $t0, 0x8($v0)
.L784:
/* 0784 */ addiu  $t1, $t0, -0x4
/* 0788 */ sh     $t1, 0x8($v0)
/* 078C */ lh     $v1, 0x8($v0)
/* 0790 */ slti   $at, $v1, 0x800
/* 0794 */ beqz   $at, .L7E4
/* 0798 */ addiu  $t2, $v1, 0x800
/* 079C */ b      .L7E4
/* 07A0 */ sh     $t2, 0x8($v0)
/* 07A4 */ lh     $t3, 0xA($v0)
.L7A8:
/* 07A8 */ addiu  $t4, $t3, 0x40
/* 07AC */ sh     $t4, 0xA($v0)
/* 07B0 */ lh     $v1, 0xA($v0)
/* 07B4 */ slti   $at, $v1, 0x801
/* 07B8 */ bnez   $at, .L7C4
/* 07BC */ addiu  $t5, $v1, -0x800
/* 07C0 */ sh     $t5, 0xA($v0)
.L7C4:
/* 07C4 */ lh     $t6, 0x8($v0)
/* 07C8 */ addiu  $t7, $t6, 0x4
/* 07CC */ sh     $t7, 0x8($v0)
/* 07D0 */ lh     $v1, 0x8($v0)
/* 07D4 */ slti   $at, $v1, 0x801
/* 07D8 */ bnez   $at, .L7E4
/* 07DC */ addiu  $t8, $v1, -0x800
/* 07E0 */ sh     $t8, 0x8($v0)
.L7E4:
/* 07E4 */ lw     $ra, 0x1C($sp)
/* 07E8 */ addiu  $sp, $sp, 0x20
/* 07EC */ jr     $ra
/* 07F0 */ nop

# bends and fades the vertices of the water jet by its progress and gives the point at its tip
glabel DBWaterCurve_updateJet
/* 07F4 */ lui    $gp, 0x0
/* 07F8 */ ori    $gp, $gp, 0x0
/* 07FC */ nop
/* 0800 */ addiu  $sp, $sp, -0x98
/* 0804 */ sdc1   $f30, 0x38($sp)
/* 0808 */ lui    $at, 0x3F80
/* 080C */ mtc1   $at, $f30
/* 0810 */ sw     $ra, 0x64($sp)
/* 0814 */ sw     $gp, 0x60($sp)
/* 0818 */ sw     $s6, 0x5C($sp)
/* 081C */ sw     $s5, 0x58($sp)
/* 0820 */ sw     $s4, 0x54($sp)
/* 0824 */ sw     $s3, 0x50($sp)
/* 0828 */ sw     $s2, 0x4C($sp)
/* 082C */ sw     $s1, 0x48($sp)
/* 0830 */ sw     $s0, 0x44($sp)
/* 0834 */ sdc1   $f28, 0x30($sp)
/* 0838 */ sdc1   $f26, 0x28($sp)
/* 083C */ sdc1   $f24, 0x20($sp)
/* 0840 */ sdc1   $f22, 0x18($sp)
/* 0844 */ sdc1   $f20, 0x10($sp)
/* 0848 */ sw     $a0, 0x98($sp)
/* 084C */ sw     $a1, 0x9C($sp)
/* 0850 */ sw     $a2, 0xA0($sp)
/* 0854 */ sw     $a3, 0xA4($sp)
/* 0858 */ lwc1   $f4, 0x9C($sp)
/* 085C */ lui    $at, 0x4248
/* 0860 */ mtc1   $at, $f8
/* 0864 */ c.lt.s $f30, $f4
/* 0868 */ lui    $at, 0xBF80
/* 086C */ mtc1   $at, $f16
/* 0870 */ lwc1   $f6, 0x9C($sp)
/* 0874 */ bc1fl  .L888
/* 0878 */ swc1   $f6, 0x6C($sp)
/* 087C */ b      .L888
/* 0880 */ swc1   $f30, 0x6C($sp)
/* 0884 */ swc1   $f6, 0x6C($sp)
.L888:
/* 0888 */ lwc1   $f10, 0xA8($sp)
/* 088C */ swc1   $f8, 0x74($sp)
/* 0890 */ or     $s6, $zero, $zero
/* 0894 */ c.eq.s $f10, $f16
/* 0898 */ nop
/* 089C */ bc1f   .L8AC
/* 08A0 */ nop
/* 08A4 */ b      .L8DC
/* 08A8 */ lwc1   $f28, 0x9C($sp)
.L8AC:
/* 08AC */ lw     $t9, GOT_mathRnd($gp)
/* 08B0 */ or     $a0, $zero, $zero
/* 08B4 */ addiu  $a1, $zero, 0x14
/* 08B8 */ jalr   $t9
/* 08BC */ nop
/* 08C0 */ lw     $gp, 0x60($sp)
/* 08C4 */ mtc1   $v0, $f18
/* 08C8 */ lw     $at, GOT_ro($gp)
/* 08CC */ cvt.s.w $f4, $f18
/* 08D0 */ lwc1   $f6, %lo(ro_30)($at)
/* 08D4 */ mul.s  $f28, $f4, $f6
/* 08D8 */ nop
.L8DC:
/* 08DC */ lw     $t6, 0x98($sp)
/* 08E0 */ or     $s3, $zero, $zero
/* 08E4 */ or     $s2, $zero, $zero
/* 08E8 */ lb     $t8, 0xAD($t6)
/* 08EC */ lw     $t7, 0x7C($t6)
/* 08F0 */ lui    $at, 0x437F
/* 08F4 */ sll    $t9, $t8, 2
/* 08F8 */ addu   $t0, $t7, $t9
/* 08FC */ lw     $v0, 0x0($t0)
/* 0900 */ lhu    $t1, 0x34($v0)
/* 0904 */ lw     $s5, 0x0($v0)
/* 0908 */ sra    $t2, $t1, 1
/* 090C */ andi   $t3, $t2, 0x1
/* 0910 */ xori   $t4, $t3, 0x1
/* 0914 */ sll    $t5, $t4, 2
/* 0918 */ addu   $t6, $v0, $t5
/* 091C */ lw     $t8, 0x4($t6)
/* 0920 */ sw     $t8, 0x80($sp)
/* 0924 */ lh     $t7, 0x62($s5)
/* 0928 */ or     $s1, $t8, $zero
/* 092C */ blezl  $t7, .LC10
/* 0930 */ lw     $v1, 0xBC($sp)
/* 0934 */ lw     $s4, GOT_data($gp)
/* 0938 */ mtc1   $at, $f26
/* 093C */ mtc1   $zero, $f24
/* 0940 */ addiu  $s4, $s4, %lo(data_214)
.L944:
/* 0944 */ lwc1   $f22, 0x0($s4)
/* 0948 */ lwc1   $f8, 0x9C($sp)
/* 094C */ lui    $at, 0x40A0
/* 0950 */ mtc1   $at, $f16
/* 0954 */ sub.s  $f10, $f8, $f22
/* 0958 */ lwc1   $f4, 0xA8($sp)
/* 095C */ lui    $at, 0x4400
/* 0960 */ mtc1   $at, $f6
/* 0964 */ mul.s  $f18, $f10, $f16
/* 0968 */ mtc1   $zero, $f10
/* 096C */ lwc1   $f8, 0xA8($sp)
/* 0970 */ addiu  $t0, $zero, 0x1
/* 0974 */ mul.s  $f20, $f18, $f4
/* 0978 */ c.lt.s $f30, $f20
/* 097C */ nop
/* 0980 */ bc1fl  .L990
/* 0984 */ c.lt.s $f20, $f24
/* 0988 */ mov.s  $f20, $f30
/* 098C */ c.lt.s $f20, $f24
.L990:
/* 0990 */ nop
/* 0994 */ bc1f   .L9A0
/* 0998 */ nop
/* 099C */ mov.s  $f20, $f24
.L9A0:
/* 09A0 */ mul.s  $f0, $f20, $f6
/* 09A4 */ c.lt.s $f0, $f26
/* 09A8 */ nop
/* 09AC */ bc1fl  .L9C0
/* 09B0 */ mov.s  $f2, $f26
/* 09B4 */ b      .L9C0
/* 09B8 */ mov.s  $f2, $f0
/* 09BC */ mov.s  $f2, $f26
.L9C0:
/* 09C0 */ c.eq.s $f8, $f10
/* 09C4 */ nop
/* 09C8 */ bc1fl  .L9DC
/* 09CC */ c.eq.s $f22, $f24
/* 09D0 */ mov.s  $f2, $f26
/* 09D4 */ mov.s  $f20, $f30
/* 09D8 */ c.eq.s $f22, $f24
.L9DC:
/* 09DC */ nop
/* 09E0 */ bc1fl  .L9F4
/* 09E4 */ cfc1   $t9, $31
/* 09E8 */ b      .LA74
/* 09EC */ sb     $zero, 0xF($s1)
/* 09F0 */ cfc1   $t9, $31
.L9F4:
/* 09F4 */ ctc1   $t0, $31
/* 09F8 */ lui    $at, 0x4F00
/* 09FC */ cvt.w.s $f16, $f2
/* 0A00 */ cfc1   $t0, $31
/* 0A04 */ nop
/* 0A08 */ andi   $t0, $t0, 0x78
/* 0A0C */ beql   $t0, $zero, .LA5C
/* 0A10 */ mfc1   $t0, $f16
/* 0A14 */ mtc1   $at, $f16
/* 0A18 */ addiu  $t0, $zero, 0x1
/* 0A1C */ sub.s  $f16, $f2, $f16
/* 0A20 */ ctc1   $t0, $31
/* 0A24 */ nop
/* 0A28 */ cvt.w.s $f16, $f16
/* 0A2C */ cfc1   $t0, $31
/* 0A30 */ nop
/* 0A34 */ andi   $t0, $t0, 0x78
/* 0A38 */ bnez   $t0, .LA50
/* 0A3C */ nop
/* 0A40 */ mfc1   $t0, $f16
/* 0A44 */ lui    $at, 0x8000
/* 0A48 */ b      .LA68
/* 0A4C */ or     $t0, $t0, $at
.LA50:
/* 0A50 */ b      .LA68
/* 0A54 */ addiu  $t0, $zero, -0x1
/* 0A58 */ mfc1   $t0, $f16
.LA5C:
/* 0A5C */ nop
/* 0A60 */ bltz   $t0, .LA50
/* 0A64 */ nop
.LA68:
/* 0A68 */ ctc1   $t9, $31
/* 0A6C */ sb     $t0, 0xF($s1)
/* 0A70 */ nop
.LA74:
/* 0A74 */ lwc1   $f18, 0x6C($sp)
/* 0A78 */ lw     $at, GOT_ro($gp)
/* 0A7C */ addiu  $s0, $zero, 0x1
/* 0A80 */ add.s  $f4, $f22, $f18
/* 0A84 */ lwc1   $f6, %lo(ro_34)($at)
/* 0A88 */ lui    $at, 0x4F00
/* 0A8C */ mul.s  $f8, $f4, $f6
/* 0A90 */ cfc1   $t1, $31
/* 0A94 */ ctc1   $s0, $31
/* 0A98 */ nop
/* 0A9C */ cvt.w.s $f10, $f8
/* 0AA0 */ cfc1   $s0, $31
/* 0AA4 */ nop
/* 0AA8 */ andi   $s0, $s0, 0x78
/* 0AAC */ beql   $s0, $zero, .LAFC
/* 0AB0 */ mfc1   $s0, $f10
/* 0AB4 */ mtc1   $at, $f10
/* 0AB8 */ addiu  $s0, $zero, 0x1
/* 0ABC */ sub.s  $f10, $f8, $f10
/* 0AC0 */ ctc1   $s0, $31
/* 0AC4 */ nop
/* 0AC8 */ cvt.w.s $f10, $f10
/* 0ACC */ cfc1   $s0, $31
/* 0AD0 */ nop
/* 0AD4 */ andi   $s0, $s0, 0x78
/* 0AD8 */ bnez   $s0, .LAF0
/* 0ADC */ nop
/* 0AE0 */ mfc1   $s0, $f10
/* 0AE4 */ lui    $at, 0x8000
/* 0AE8 */ b      .LB08
/* 0AEC */ or     $s0, $s0, $at
.LAF0:
/* 0AF0 */ b      .LB08
/* 0AF4 */ addiu  $s0, $zero, -0x1
/* 0AF8 */ mfc1   $s0, $f10
.LAFC:
/* 0AFC */ nop
/* 0B00 */ bltz   $s0, .LAF0
/* 0B04 */ nop
.LB08:
/* 0B08 */ sll    $t2, $s0, 16
/* 0B0C */ lw     $t9, GOT_sinCosF_B($gp)
/* 0B10 */ sra    $a0, $t2, 16
/* 0B14 */ or     $s0, $a0, $zero
/* 0B18 */ sll    $t4, $a0, 17
/* 0B1C */ ctc1   $t1, $31
/* 0B20 */ jalr   $t9
/* 0B24 */ sra    $a0, $t4, 16
/* 0B28 */ lw     $t6, 0x4($s5)
/* 0B2C */ lwc1   $f4, 0xAC($sp)
/* 0B30 */ lwc1   $f10, 0xB0($sp)
/* 0B34 */ addu   $t8, $t6, $s2
/* 0B38 */ lh     $t7, 0x2($t8)
/* 0B3C */ mul.s  $f6, $f20, $f4
/* 0B40 */ lw     $gp, 0x60($sp)
/* 0B44 */ mtc1   $t7, $f16
/* 0B48 */ sll    $a0, $s0, 16
/* 0B4C */ sra    $t1, $a0, 16
/* 0B50 */ or     $a0, $t1, $zero
/* 0B54 */ cvt.s.w $f18, $f16
/* 0B58 */ mul.s  $f16, $f0, $f10
/* 0B5C */ add.s  $f8, $f18, $f6
/* 0B60 */ add.s  $f4, $f16, $f8
/* 0B64 */ trunc.w.s $f18, $f4
/* 0B68 */ mfc1   $t0, $f18
/* 0B6C */ nop
/* 0B70 */ sh     $t0, 0x2($s1)
/* 0B74 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0B78 */ jalr   $t9
/* 0B7C */ nop
/* 0B80 */ lw     $t2, 0x4($s5)
/* 0B84 */ lwc1   $f6, 0xB4($sp)
/* 0B88 */ c.le.s $f28, $f22
/* 0B8C */ addu   $t3, $t2, $s2
/* 0B90 */ lh     $t4, 0x0($t3)
/* 0B94 */ mul.s  $f10, $f0, $f6
/* 0B98 */ lw     $gp, 0x60($sp)
/* 0B9C */ mtc1   $t4, $f16
/* 0BA0 */ addiu  $s4, $s4, 0x4
/* 0BA4 */ cvt.s.w $f8, $f16
/* 0BA8 */ add.s  $f4, $f10, $f8
/* 0BAC */ trunc.w.s $f18, $f4
/* 0BB0 */ mfc1   $t6, $f18
/* 0BB4 */ nop
/* 0BB8 */ sh     $t6, 0x0($s1)
/* 0BBC */ bc1f   .LBCC
/* 0BC0 */ lwc1   $f6, 0x74($sp)
/* 0BC4 */ b      .LBD4
/* 0BC8 */ sub.s  $f20, $f22, $f28
.LBCC:
/* 0BCC */ sub.s  $f20, $f22, $f28
/* 0BD0 */ neg.s  $f20, $f20
.LBD4:
/* 0BD4 */ c.lt.s $f20, $f6
/* 0BD8 */ nop
/* 0BDC */ bc1fl  .LBF8
/* 0BE0 */ lh     $t7, 0x62($s5)
/* 0BE4 */ sll    $s6, $s3, 16
/* 0BE8 */ sra    $t8, $s6, 16
/* 0BEC */ swc1   $f20, 0x74($sp)
/* 0BF0 */ or     $s6, $t8, $zero
/* 0BF4 */ lh     $t7, 0x62($s5)
.LBF8:
/* 0BF8 */ addiu  $s3, $s3, 0x1
/* 0BFC */ addiu  $s2, $s2, 0x10
/* 0C00 */ slt    $at, $s3, $t7
/* 0C04 */ bnez   $at, .L944
/* 0C08 */ addiu  $s1, $s1, 0x10
/* 0C0C */ lw     $v1, 0xBC($sp)
.LC10:
/* 0C10 */ beql   $v1, $zero, .LC80
/* 0C14 */ lw     $ra, 0x64($sp)
/* 0C18 */ lw     $t9, 0x80($sp)
/* 0C1C */ sll    $t0, $s6, 4
/* 0C20 */ lw     $t2, 0x98($sp)
/* 0C24 */ addu   $v0, $t9, $t0
/* 0C28 */ lh     $t1, 0x0($v0)
/* 0C2C */ lwc1   $f8, 0x8($t2)
/* 0C30 */ mtc1   $t1, $f16
/* 0C34 */ nop
/* 0C38 */ cvt.s.w $f10, $f16
/* 0C3C */ mul.s  $f4, $f10, $f8
/* 0C40 */ swc1   $f4, 0xC($v1)
/* 0C44 */ lh     $t3, 0x2($v0)
/* 0C48 */ lw     $t4, 0x98($sp)
/* 0C4C */ mtc1   $t3, $f18
/* 0C50 */ lwc1   $f16, 0x8($t4)
/* 0C54 */ cvt.s.w $f6, $f18
/* 0C58 */ mul.s  $f10, $f6, $f16
/* 0C5C */ swc1   $f10, 0x10($v1)
/* 0C60 */ lh     $t5, 0x4($v0)
/* 0C64 */ lw     $t6, 0x98($sp)
/* 0C68 */ mtc1   $t5, $f8
/* 0C6C */ lwc1   $f18, 0x8($t6)
/* 0C70 */ cvt.s.w $f4, $f8
/* 0C74 */ mul.s  $f6, $f4, $f18
/* 0C78 */ swc1   $f6, 0x14($v1)
/* 0C7C */ lw     $ra, 0x64($sp)
.LC80:
/* 0C80 */ ldc1   $f20, 0x10($sp)
/* 0C84 */ ldc1   $f22, 0x18($sp)
/* 0C88 */ ldc1   $f24, 0x20($sp)
/* 0C8C */ ldc1   $f26, 0x28($sp)
/* 0C90 */ ldc1   $f28, 0x30($sp)
/* 0C94 */ ldc1   $f30, 0x38($sp)
/* 0C98 */ lw     $s0, 0x44($sp)
/* 0C9C */ lw     $s1, 0x48($sp)
/* 0CA0 */ lw     $s2, 0x4C($sp)
/* 0CA4 */ lw     $s3, 0x50($sp)
/* 0CA8 */ lw     $s4, 0x54($sp)
/* 0CAC */ lw     $s5, 0x58($sp)
/* 0CB0 */ lw     $s6, 0x5C($sp)
/* 0CB4 */ jr     $ra
/* 0CB8 */ addiu  $sp, $sp, 0x98
/* 0CBC */ nop

dll_rodata
ro_0:
    .asciz " noverts %i "
    .balign 4
ro_10:
    .word 0xC7C35000  # -100000f
ro_14:
    .word 0x47C35000  # 100000f
jtbl_18:
    .gpword .L298
    .gpword .L384
    .gpword .L460
    .gpword .L598
    .gpword .L644
    .gpword .L668
ro_30:
    .word 0x3C23D70A  # 0.01f
ro_34:
    .word 0x477FFF00  # 65535f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x42480000  # 50f
    .word 0x40A00000  # 5f
    .word 0x40A00000  # 5f
    .word 0x3F800000  # 1f
    .word 0xC1400000  # -12f
    .word 0x00000100
    .word 0x43480000  # 200f
    .word 0x41A00000  # 20f
    .word 0x41200000  # 10f
    .word 0x3F800000  # 1f
    .word 0x3F800000  # 1f
    .word 0x00000080
    .word 0x3D54FDF4  # 0.052f
    .word 0x3C83126F  # 0.016f
    .word 0x3C75C28F  # 0.015f
    .word 0x3F2AC083  # 0.667f
    .word 0x3F251EB8  # 0.645f
    .word 0x3F239581  # 0.639f
    .word 0x3F1C6A7F  # 0.611f
    .word 0x3F1BA5E3  # 0.608f
    .word 0x3F2AC083  # 0.667f
    .word 0x3F2AC083  # 0.667f
    .word 0x3F0A7EFA  # 0.541f
    .word 0x3F0978D5  # 0.537f
    .word 0x3F12B021  # 0.573f
    .word 0x3F122D0E  # 0.571f
    .word 0x3EF1A9FC  # 0.472f
    .word 0x3EEE147B  # 0.465f
    .word 0x3F004189  # 0.501f
    .word 0x3F008312  # 0.502f
    .word 0x3ECF5C29  # 0.405f
    .word 0x3ECA3D71  # 0.395f
    .word 0x3EDD2F1B  # 0.432f
    .word 0x3EDEB852  # 0.435f
    .word 0x3EB95810  # 0.362f
    .word 0x3EBB645A  # 0.366f
    .word 0x3EAC8B44  # 0.337f
    .word 0x3EA56042  # 0.323f
    .word 0x3E839581  # 0.257f
    .word 0x3E73B646  # 0.238f
    .word 0x3E8D4FDF  # 0.276f
    .word 0x3E960419  # 0.293f
    .word 0x3E5A1CAC  # 0.213f
    .word 0x3E439581  # 0.191f
    .word 0x3E374BC7  # 0.179f
    .word 0x3E1DB22D  # 0.154f
    .word 0x3E439581  # 0.191f
    .word 0x3E5A1CAC  # 0.213f
    .word 0x3DD0E560  # 0.102f
    .word 0x3D8F5C29  # 0.07f
    .word 0x3DD70A3D  # 0.105f
    .word 0x3E09374C  # 0.134f
    .word 0x3C75C28F  # 0.015f
    .word 0x3D54FDF4  # 0.052f
    .word 0x3F17CED9  # 0.593f
    .word 0x3F1EB852  # 0.62f
    .word 0x3F12B021  # 0.573f
    .word 0x3F10E560  # 0.566f
    .word 0x3F0D4FDF  # 0.552f
    .word 0x3F17CED9  # 0.593f
    .word 0x3F2AC083  # 0.667f
    .word 0x3F36872B  # 0.713f
    .word 0x3F27AE14  # 0.655f
    .word 0x3F0B4396  # 0.544f
    .word 0x3F05A1CB  # 0.522f
    .word 0x3F189375  # 0.596f
    .word 0x3F1374BC  # 0.576f
    .word 0x3F2F9DB2  # 0.686f
    .word 0x3F389375  # 0.721f
    .word 0x3F26A7F0  # 0.651f
    .word 0x3F1F7CEE  # 0.623f
    .word 0x3F1DB22D  # 0.616f
    .word 0x3F0E5604  # 0.556f
    .word 0x3F0978D5  # 0.537f
    .word 0x3F000000  # 0.5f
    .word 0x3EF53F7D  # 0.479f
    .word 0x3F024DD3  # 0.509f
    .word 0x3EF7CED9  # 0.484f
    .word 0x3EE8F5C3  # 0.455f
    .word 0x3EED0E56  # 0.463f
    .word 0x3EE24DD3  # 0.442f
    .word 0x3E8E5604  # 0.278f
    .word 0x3E9A9FBE  # 0.302f
    .word 0x3E90624E  # 0.282f
    .word 0x3E820C4A  # 0.254f
    .word 0x3E810625  # 0.252f
    .word 0x3E820C4A  # 0.254f
    .word 0x3E810625  # 0.252f
    .word 0x3E656042  # 0.224f
    .word 0x3E624DD3  # 0.221f
    .word 0x3E46A7F0  # 0.194f
    .word 0x3EB4BC6A  # 0.353f
    .word 0x3EB3B646  # 0.351f
    .word 0x3EA6E979  # 0.326f
    .word 0x3EA76C8B  # 0.327f
    .word 0x3E9A9FBE  # 0.302f
    .word 0x3EB4BC6A  # 0.353f
    .word 0x3EA24DD3  # 0.317f
    .word 0x3E90624E  # 0.282f
    .word 0x3EBE76C9  # 0.372f
    .word 0x3EC9374C  # 0.393f
    .word 0x3ECED917  # 0.404f
    .word 0x3EC18937  # 0.378f
    .word 0x3EE24DD3  # 0.442f
    .word 0x3EE8F5C3  # 0.455f
    .word 0x3EDC28F6  # 0.43f
    .word 0x3ED58106  # 0.417f
    .word 0x3E3645A2  # 0.178f
    .word 0x3E333333  # 0.175f
    .word 0x3E25E354  # 0.162f
    .word 0x3E083127  # 0.133f
    .word 0x3E49BA5E  # 0.197f
    .word 0x3E1CAC08  # 0.153f
    .word 0x3E072B02  # 0.132f
    .word 0x3DD91687  # 0.106f
    .word 0x3DD70A3D  # 0.105f
    .word 0x3DAC0831  # 0.084f
    .word 0x3DAE147B  # 0.085f
    .word 0x3DAE147B  # 0.085f
    .word 0x3DAC0831  # 0.084f
    .word 0x3D810625  # 0.063f
    .word 0x3D83126F  # 0.064f
    .word 0x3D343958  # 0.044f
    .word 0x3CC49BA6  # 0.024f
    .word 0x3D3C6A7F  # 0.046f
    .word 0x3CF5C28F  # 0.03f
    .word 0x3C449BA6  # 0.012f
    .word 0x3C9BA5E3  # 0.019f
    .word 0x3F400000  # 0.75f
    .word 0x3F400000  # 0.75f
    .word 0x3F400000  # 0.75f
    .word 0x3F400000  # 0.75f
    .word 0x3F400000  # 0.75f
data_214:
    .word 0x3EFBE76D  # 0.492f
    .word 0x3F020C4A  # 0.508f
    .word 0x3F639581  # 0.889f
    .word 0x3EF33333  # 0.475f
    .word 0x3F639581  # 0.889f
    .word 0x3F639581  # 0.889f
    .word 0x3F09374C  # 0.536f
    .word 0x3F0F5C29  # 0.56f
    .word 0x3F08B439  # 0.534f
    .word 0x3EEC8B44  # 0.462f
    .word 0x3EE56042  # 0.448f
    .word 0x3EF6C8B4  # 0.482f
    .word 0x3EF0A3D7  # 0.47f
    .word 0x3F09374C  # 0.536f
    .word 0x3F0E5604  # 0.556f
    .word 0x3F03D70A  # 0.515f
    .word 0x3F000000  # 0.5f
    .word 0x3EFCED91  # 0.494f
    .word 0x3EEA7EFA  # 0.458f
    .word 0x3EE45A1D  # 0.446f
    .word 0x3EDB22D1  # 0.428f
    .word 0x3ECFDF3B  # 0.406f
    .word 0x3ED89375  # 0.423f
    .word 0x3ECCCCCD  # 0.4f
    .word 0x3EC28F5C  # 0.38f
    .word 0x3EC20C4A  # 0.379f
    .word 0x3EB74BC7  # 0.358f
    .word 0x3E818937  # 0.253f
    .word 0x3E883127  # 0.266f
    .word 0x3E88B439  # 0.267f
    .word 0x3E75C28F  # 0.24f
    .word 0x3E810625  # 0.252f
    .word 0x3E75C28F  # 0.24f
    .word 0x3E810625  # 0.252f
    .word 0x3E71A9FC  # 0.236f
    .word 0x3E6353F8  # 0.222f
    .word 0x3E5D2F1B  # 0.216f
    .word 0x3E970A3D  # 0.295f
    .word 0x3E970A3D  # 0.295f
    .word 0x3E8FDF3B  # 0.281f
    .word 0x3E8F5C29  # 0.28f
    .word 0x3E883127  # 0.266f
    .word 0x3E9B22D1  # 0.303f
    .word 0x3E91EB85  # 0.285f
    .word 0x3E88B439  # 0.267f
    .word 0x3E9D2F1B  # 0.307f
    .word 0x3EA353F8  # 0.319f
    .word 0x3EA872B0  # 0.329f
    .word 0x3EA1CAC1  # 0.316f
    .word 0x3EB74BC7  # 0.358f
    .word 0x3EC28F5C  # 0.38f
    .word 0x3EB4BC6A  # 0.353f
    .word 0x3EAA7EFA  # 0.333f
    .word 0x3E50E560  # 0.204f
    .word 0x3E48B439  # 0.196f
    .word 0x3E45A1CB  # 0.193f
    .word 0x3E3020C5  # 0.172f
    .word 0x3E560419  # 0.209f
    .word 0x3E3B645A  # 0.183f
    .word 0x3E2F1AA0  # 0.171f
    .word 0x3E1CAC08  # 0.153f
    .word 0x3E1EB852  # 0.155f
    .word 0x3E0C49BA  # 0.137f
    .word 0x3E10624E  # 0.141f
    .word 0x3E10624E  # 0.141f
    .word 0x3E0C49BA  # 0.137f
    .word 0x3DF5C28F  # 0.12f
    .word 0x3E020C4A  # 0.127f
    .word 0x3DE56042  # 0.112f
    .word 0x3DC49BA6  # 0.096f
    .word 0x3DD70A3D  # 0.105f
    .word 0x3DBA5E35  # 0.091f
    .word 0x3DB020C5  # 0.086f
    .word 0x3DA5E354  # 0.081f
    .word 0x3D916873  # 0.071f
    .word 0x3D7DF3B6  # 0.062f
    .word 0x3D75C28F  # 0.06f
    .word 0x3D343958  # 0.044f
    .word 0x3D449BA6  # 0.048f
    .word 0xFF0F002B
    .word 0x79FF0000
    .word 0x00000000
    .word 0x00000000
