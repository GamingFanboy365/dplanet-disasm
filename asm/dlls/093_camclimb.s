# DLL 93 (id 0x5D): camclimb (stands behind the player; Sabre asks for it on ladders and climbing walls, also 3 CAMACTIONS records)
# text 0x7D0, rodata 0x10, data 0x0, bss 0x10
.include "dll.inc"

dll_header 4, 1, 0
dll_ctor   camclimb_ctor
dll_dtor   camclimb_dtor
dll_export camclimbStart  # 0
dll_export camclimbUpdate  # 1
dll_export camclimbEnd  # 2
dll_export camclimbEmptySetValues  # 3
dll_header_end

dll_got
got_import mmAlloc, 0x10
got_import bzero, 0x14
got_import gDLL_camcontrol, 0x18
got_import D_8008C958, 0x1C
got_import sinCosF_A, 0x20
got_import sinCosF_B, 0x24
got_import arctan2f, 0x28
got_import D_8008C950, 0x2C
got_import mmFree, 0x30
dll_gp_relocs
    .word camclimbStart
    .word camclimbUpdate
    .word camclimbEnd
    .word camclimbBlendValues
dll_data_relocs
dll_got_end

dll_text

glabel camclimb_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel camclimb_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Takes the values of the normal camera, or new ones with a time.
# export 0
glabel camclimbStart
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x68
/* 0028 */ sw     $s0, 0x20($sp)
/* 002C */ lw     $s0, GOT_bss($gp)
/* 0030 */ sw     $s1, 0x24($sp)
/* 0034 */ or     $s1, $a2, $zero
/* 0038 */ sw     $ra, 0x2C($sp)
/* 003C */ sw     $gp, 0x28($sp)
/* 0040 */ sw     $a0, 0x68($sp)
/* 0044 */ sw     $a1, 0x6C($sp)
/* 0048 */ addiu  $s0, $s0, %lo(bss_0)
/* 004C */ lw     $a3, 0x0($s0)
/* 0050 */ bnel   $a3, $zero, .L7C
/* 0054 */ lw     $t6, 0x6C($sp)
/* 0058 */ lw     $t9, GOT_mmAlloc($gp)
/* 005C */ addiu  $a0, $zero, 0x38
/* 0060 */ addiu  $a1, $zero, 0xF
/* 0064 */ jalr   $t9
/* 0068 */ or     $a2, $zero, $zero
/* 006C */ lw     $gp, 0x28($sp)
/* 0070 */ sw     $v0, 0x0($s0)
/* 0074 */ or     $a3, $v0, $zero
/* 0078 */ lw     $t6, 0x6C($sp)
.L7C:
/* 007C */ addiu  $at, $zero, 0x1
/* 0080 */ beq    $t6, $at, .L150
/* 0084 */ addiu  $at, $zero, 0x2
/* 0088 */ bne    $t6, $at, .L150
/* 008C */ nop
/* 0090 */ lhu    $t7, 0x30($a3)
/* 0094 */ lw     $at, GOT_ro($gp)
/* 0098 */ sh     $t7, 0x32($a3)
/* 009C */ lw     $a3, 0x0($s0)
/* 00A0 */ lwc1   $f4, 0xC($a3)
/* 00A4 */ swc1   $f4, 0x1C($a3)
/* 00A8 */ lw     $a3, 0x0($s0)
/* 00AC */ lwc1   $f6, 0x10($a3)
/* 00B0 */ swc1   $f6, 0x24($a3)
/* 00B4 */ lw     $a3, 0x0($s0)
/* 00B8 */ lwc1   $f8, 0x0($a3)
/* 00BC */ swc1   $f8, 0x14($a3)
/* 00C0 */ lb     $t8, 0x3($s1)
/* 00C4 */ lwc1   $f18, %lo(ro_0)($at)
/* 00C8 */ lw     $t1, 0x0($s0)
/* 00CC */ mtc1   $t8, $f10
/* 00D0 */ nop
/* 00D4 */ cvt.s.w $f16, $f10
/* 00D8 */ mul.s  $f4, $f16, $f18
/* 00DC */ trunc.w.s $f6, $f4
/* 00E0 */ mfc1   $t0, $f6
/* 00E4 */ nop
/* 00E8 */ sh     $t0, 0x34($t1)
/* 00EC */ lb     $t2, 0x5($s1)
/* 00F0 */ lw     $t3, 0x0($s0)
/* 00F4 */ mtc1   $t2, $f8
/* 00F8 */ nop
/* 00FC */ cvt.s.w $f10, $f8
/* 0100 */ swc1   $f10, 0x20($t3)
/* 0104 */ lb     $t4, 0x4($s1)
/* 0108 */ lw     $t5, 0x0($s0)
/* 010C */ mtc1   $t4, $f16
/* 0110 */ nop
/* 0114 */ cvt.s.w $f18, $f16
/* 0118 */ swc1   $f18, 0x28($t5)
/* 011C */ lb     $t6, 0x2($s1)
/* 0120 */ lw     $t7, 0x0($s0)
/* 0124 */ mtc1   $t6, $f4
/* 0128 */ nop
/* 012C */ cvt.s.w $f6, $f4
/* 0130 */ swc1   $f6, 0x18($t7)
/* 0134 */ lw     $t9, 0x0($s0)
/* 0138 */ lb     $t8, 0x1($s1)
/* 013C */ sh     $t8, 0x2C($t9)
/* 0140 */ lw     $t1, 0x0($s0)
/* 0144 */ lb     $t0, 0x1($s1)
/* 0148 */ b      .L32C
/* 014C */ sh     $t0, 0x2E($t1)
.L150:
/* 0150 */ lw     $t9, GOT_bzero($gp)
/* 0154 */ or     $a0, $a3, $zero
/* 0158 */ addiu  $a1, $zero, 0x38
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ lw     $gp, 0x28($sp)
/* 0168 */ lw     $s1, GOT_gDLL_camcontrol($gp)
/* 016C */ lw     $t2, 0x0($s1)
/* 0170 */ lw     $t3, 0x0($t2)
/* 0174 */ lw     $t9, 0x18($t3)  # gDLL_camcontrol[5]
/* 0178 */ jalr   $t9
/* 017C */ nop
/* 0180 */ addiu  $t4, $sp, 0x3C
/* 0184 */ sw     $t4, 0x10($sp)
/* 0188 */ lw     $t5, 0x4($v0)
/* 018C */ lw     $gp, 0x28($sp)
/* 0190 */ addiu  $a0, $sp, 0x4C
/* 0194 */ lw     $t6, 0x0($t5)
/* 0198 */ addiu  $a1, $sp, 0x48
/* 019C */ addiu  $a2, $sp, 0x44
/* 01A0 */ lw     $t9, 0x20($t6)
/* 01A4 */ addiu  $a3, $sp, 0x40
/* 01A8 */ jalr   $t9
/* 01AC */ nop
/* 01B0 */ lw     $t8, 0x0($s0)
/* 01B4 */ addiu  $t7, $sp, 0x54
/* 01B8 */ sw     $t7, 0x10($sp)
/* 01BC */ lhu    $t0, 0x30($t8)
/* 01C0 */ lw     $gp, 0x28($sp)
/* 01C4 */ lw     $a0, 0x68($sp)
/* 01C8 */ mtc1   $t0, $f8
/* 01CC */ addiu  $a1, $sp, 0x60
/* 01D0 */ addiu  $a2, $sp, 0x5C
/* 01D4 */ addiu  $a3, $sp, 0x58
/* 01D8 */ bgez   $t0, .L1F0
/* 01DC */ cvt.s.w $f10, $f8
/* 01E0 */ lui    $at, 0x4F80
/* 01E4 */ mtc1   $at, $f16
/* 01E8 */ nop
/* 01EC */ add.s  $f10, $f10, $f16
.L1F0:
/* 01F0 */ lw     $t1, 0x0($s1)
/* 01F4 */ swc1   $f10, 0x14($sp)
/* 01F8 */ lw     $t2, 0x0($t1)
/* 01FC */ lw     $t9, 0x38($t2)  # gDLL_camcontrol[13]
/* 0200 */ jalr   $t9
/* 0204 */ nop
/* 0208 */ cfc1   $t3, $31
/* 020C */ addiu  $t4, $zero, 0x1
/* 0210 */ ctc1   $t4, $31
/* 0214 */ lwc1   $f18, 0x3C($sp)
/* 0218 */ mtc1   $zero, $f0
/* 021C */ lw     $gp, 0x28($sp)
/* 0220 */ cvt.w.s $f4, $f18
/* 0224 */ addiu  $v0, $zero, 0x3C
/* 0228 */ lui    $at, 0x4F00
/* 022C */ cfc1   $t4, $31
/* 0230 */ nop
/* 0234 */ andi   $t4, $t4, 0x78
/* 0238 */ beql   $t4, $zero, .L288
/* 023C */ mfc1   $t4, $f4
/* 0240 */ mtc1   $at, $f4
/* 0244 */ addiu  $t4, $zero, 0x1
/* 0248 */ sub.s  $f4, $f18, $f4
/* 024C */ ctc1   $t4, $31
/* 0250 */ nop
/* 0254 */ cvt.w.s $f4, $f4
/* 0258 */ cfc1   $t4, $31
/* 025C */ nop
/* 0260 */ andi   $t4, $t4, 0x78
/* 0264 */ bnez   $t4, .L27C
/* 0268 */ nop
/* 026C */ mfc1   $t4, $f4
/* 0270 */ lui    $at, 0x8000
/* 0274 */ b      .L294
/* 0278 */ or     $t4, $t4, $at
.L27C:
/* 027C */ b      .L294
/* 0280 */ addiu  $t4, $zero, -0x1
/* 0284 */ mfc1   $t4, $f4
.L288:
/* 0288 */ nop
/* 028C */ bltz   $t4, .L27C
/* 0290 */ nop
.L294:
/* 0294 */ lw     $t5, 0x0($s0)
/* 0298 */ addiu  $t0, $zero, 0x71C
/* 029C */ ctc1   $t3, $31
/* 02A0 */ sh     $t4, 0x32($t5)
/* 02A4 */ lw     $t6, 0x0($s0)
/* 02A8 */ lwc1   $f6, 0x44($sp)
/* 02AC */ lui    $at, 0x3F00
/* 02B0 */ swc1   $f6, 0x1C($t6)
/* 02B4 */ lw     $t7, 0x0($s0)
/* 02B8 */ lwc1   $f8, 0x40($sp)
/* 02BC */ mtc1   $at, $f6
/* 02C0 */ lw     $at, GOT_ro($gp)
/* 02C4 */ swc1   $f8, 0x24($t7)
/* 02C8 */ lw     $t8, 0x0($s0)
/* 02CC */ lwc1   $f16, 0x54($sp)
/* 02D0 */ swc1   $f16, 0x14($t8)
/* 02D4 */ lw     $t1, 0x0($s0)
/* 02D8 */ sh     $t0, 0x34($t1)
/* 02DC */ lw     $t2, 0x0($s0)
/* 02E0 */ swc1   $f0, 0x20($t2)
/* 02E4 */ lw     $t9, 0x0($s0)
/* 02E8 */ swc1   $f0, 0x28($t9)
/* 02EC */ lwc1   $f18, 0x4C($sp)
/* 02F0 */ lwc1   $f10, 0x48($sp)
/* 02F4 */ lw     $t3, 0x0($s0)
/* 02F8 */ add.s  $f4, $f10, $f18
/* 02FC */ mul.s  $f8, $f4, $f6
/* 0300 */ swc1   $f8, 0x18($t3)
/* 0304 */ lw     $t4, 0x0($s0)
/* 0308 */ sh     $v0, 0x2C($t4)
/* 030C */ lw     $t5, 0x0($s0)
/* 0310 */ sh     $v0, 0x2E($t5)
/* 0314 */ lw     $t6, 0x0($s0)
/* 0318 */ lwc1   $f16, 0x54($sp)
/* 031C */ swc1   $f16, 0x4($t6)
/* 0320 */ lw     $t7, 0x0($s0)
/* 0324 */ lwc1   $f10, %lo(ro_4)($at)
/* 0328 */ swc1   $f10, 0x8($t7)
.L32C:
/* 032C */ lw     $ra, 0x2C($sp)
/* 0330 */ lw     $s0, 0x20($sp)
/* 0334 */ lw     $s1, 0x24($sp)
/* 0338 */ jr     $ra
/* 033C */ addiu  $sp, $sp, 0x68

# Per frame: stands in the direction of the player at a distance and height.
# export 1
glabel camclimbUpdate
/* 0340 */ lui    $gp, 0x0
/* 0344 */ ori    $gp, $gp, 0x0
/* 0348 */ nop
/* 034C */ addiu  $sp, $sp, -0x60
/* 0350 */ sw     $s1, 0x24($sp)
/* 0354 */ or     $s1, $a0, $zero
/* 0358 */ sw     $ra, 0x2C($sp)
/* 035C */ sw     $gp, 0x28($sp)
/* 0360 */ sw     $s0, 0x20($sp)
/* 0364 */ lw     $t9, GOT_text($gp)
/* 0368 */ lw     $s0, 0xA0($s1)
/* 036C */ or     $a0, $s1, $zero
/* 0370 */ addiu  $t9, $t9, %lo(camclimbBlendValues)
/* 0374 */ jalr   $t9
/* 0378 */ nop
/* 037C */ lw     $gp, 0x28($sp)
/* 0380 */ lwc1   $f0, 0x10($s0)
/* 0384 */ lwc1   $f2, 0x10($s1)
/* 0388 */ lw     $a1, GOT_bss($gp)
/* 038C */ addiu  $a1, $a1, %lo(bss_0)
/* 0390 */ lw     $v0, 0x0($a1)
/* 0394 */ lwc1   $f6, 0xC($v0)
/* 0398 */ lwc1   $f4, 0x10($v0)
/* 039C */ add.s  $f14, $f0, $f6
/* 03A0 */ add.s  $f12, $f0, $f4
/* 03A4 */ c.lt.s $f2, $f14
/* 03A8 */ nop
/* 03AC */ bc1fl  .L3C4
/* 03B0 */ c.lt.s $f12, $f2
/* 03B4 */ sub.s  $f8, $f14, $f2
/* 03B8 */ b      .L3E8
/* 03BC */ swc1   $f8, 0x50($sp)
/* 03C0 */ c.lt.s $f12, $f2
.L3C4:
/* 03C4 */ nop
/* 03C8 */ bc1fl  .L3E0
/* 03CC */ mtc1   $zero, $f16
/* 03D0 */ sub.s  $f10, $f12, $f2
/* 03D4 */ b      .L3E8
/* 03D8 */ swc1   $f10, 0x50($sp)
/* 03DC */ mtc1   $zero, $f16
.L3E0:
/* 03E0 */ nop
/* 03E4 */ swc1   $f16, 0x50($sp)
.L3E8:
/* 03E8 */ lw     $v1, GOT_D_8008C958($gp)
/* 03EC */ lwc1   $f18, 0x8($v0)
/* 03F0 */ lwc1   $f8, 0x50($sp)
/* 03F4 */ lwc1   $f4, 0x0($v1)
/* 03F8 */ lw     $at, GOT_ro($gp)
/* 03FC */ mul.s  $f6, $f18, $f4
/* 0400 */ nop
/* 0404 */ mul.s  $f10, $f8, $f6
/* 0408 */ swc1   $f10, 0x50($sp)
/* 040C */ lwc1   $f16, 0x10($s1)
/* 0410 */ add.s  $f18, $f16, $f10
/* 0414 */ swc1   $f18, 0x10($s1)
/* 0418 */ lw     $v0, 0x0($a1)
/* 041C */ lwc1   $f18, 0x0($v1)
/* 0420 */ lwc1   $f10, %lo(ro_8)($at)
/* 0424 */ lwc1   $f4, 0x0($v0)
/* 0428 */ swc1   $f4, 0x48($sp)
/* 042C */ mul.s  $f4, $f10, $f18
/* 0430 */ lwc1   $f8, 0x48($sp)
/* 0434 */ lwc1   $f6, 0x4($v0)
/* 0438 */ sub.s  $f16, $f8, $f6
/* 043C */ mul.s  $f8, $f16, $f4
/* 0440 */ swc1   $f16, 0x48($sp)
/* 0444 */ swc1   $f8, 0x48($sp)
/* 0448 */ lwc1   $f6, 0x4($v0)
/* 044C */ add.s  $f10, $f6, $f8
/* 0450 */ swc1   $f10, 0x4($v0)
/* 0454 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0458 */ lh     $a0, 0x0($s0)
/* 045C */ jalr   $t9
/* 0460 */ nop
/* 0464 */ lw     $gp, 0x28($sp)
/* 0468 */ lwc1   $f4, 0xC($s0)
/* 046C */ lw     $t6, GOT_bss($gp)
/* 0470 */ lw     $t6, %lo(bss_0)($t6)
/* 0474 */ lwc1   $f18, 0x4($t6)
/* 0478 */ mul.s  $f16, $f0, $f18
/* 047C */ add.s  $f6, $f16, $f4
/* 0480 */ swc1   $f6, 0xC($s1)
/* 0484 */ lw     $t9, GOT_sinCosF_B($gp)
/* 0488 */ lh     $a0, 0x0($s0)
/* 048C */ jalr   $t9
/* 0490 */ nop
/* 0494 */ lw     $gp, 0x28($sp)
/* 0498 */ lwc1   $f18, 0x14($s0)
/* 049C */ mtc1   $zero, $f4
/* 04A0 */ lw     $t7, GOT_bss($gp)
/* 04A4 */ lw     $t9, GOT_gDLL_camcontrol($gp)
/* 04A8 */ addiu  $t8, $sp, 0x48
/* 04AC */ lw     $t7, %lo(bss_0)($t7)
/* 04B0 */ or     $a0, $s1, $zero
/* 04B4 */ addiu  $a1, $sp, 0x54
/* 04B8 */ lwc1   $f8, 0x4($t7)
/* 04BC */ addiu  $a2, $sp, 0x50
/* 04C0 */ addiu  $a3, $sp, 0x4C
/* 04C4 */ mul.s  $f10, $f0, $f8
/* 04C8 */ add.s  $f16, $f10, $f18
/* 04CC */ swc1   $f16, 0x14($s1)
/* 04D0 */ lw     $t9, 0x0($t9)
/* 04D4 */ sw     $t8, 0x10($sp)
/* 04D8 */ swc1   $f4, 0x14($sp)
/* 04DC */ lw     $t0, 0x0($t9)
/* 04E0 */ lw     $t9, 0x38($t0)  # gDLL_camcontrol[13]
/* 04E4 */ jalr   $t9
/* 04E8 */ nop
/* 04EC */ lw     $gp, 0x28($sp)
/* 04F0 */ lwc1   $f12, 0x54($sp)
/* 04F4 */ lwc1   $f14, 0x4C($sp)
/* 04F8 */ lw     $t9, GOT_arctan2f($gp)
/* 04FC */ jalr   $t9
/* 0500 */ nop
/* 0504 */ lh     $a0, 0x0($s1)
/* 0508 */ negu   $t1, $v0
/* 050C */ ori    $at, $zero, 0x8000
/* 0510 */ andi   $t2, $a0, 0xFFFF
/* 0514 */ subu   $v1, $t1, $t2
/* 0518 */ ori    $s0, $zero, 0x8001
/* 051C */ addu   $v1, $v1, $at
/* 0520 */ slt    $at, $v1, $s0
/* 0524 */ bnez   $at, .L538
/* 0528 */ lw     $gp, 0x28($sp)
/* 052C */ lui    $at, 0xFFFF
/* 0530 */ ori    $at, $at, 0x1
/* 0534 */ addu   $v1, $v1, $at
.L538:
/* 0538 */ slti   $at, $v1, -0x8000
/* 053C */ beqz   $at, .L548
/* 0540 */ ori    $at, $zero, 0xFFFF
/* 0544 */ addu   $v1, $v1, $at
.L548:
/* 0548 */ addu   $t3, $a0, $v1
/* 054C */ sh     $t3, 0x0($s1)
/* 0550 */ lw     $t9, GOT_arctan2f($gp)
/* 0554 */ lwc1   $f14, 0x48($sp)
/* 0558 */ lwc1   $f12, 0x50($sp)
/* 055C */ jalr   $t9
/* 0560 */ nop
/* 0564 */ lw     $gp, 0x28($sp)
/* 0568 */ lh     $a0, 0x2($s1)
/* 056C */ lw     $t4, GOT_bss($gp)
/* 0570 */ andi   $t7, $a0, 0xFFFF
/* 0574 */ lw     $t4, %lo(bss_0)($t4)
/* 0578 */ lhu    $t5, 0x30($t4)
/* 057C */ subu   $t6, $v0, $t5
/* 0580 */ subu   $v1, $t6, $t7
/* 0584 */ slt    $at, $v1, $s0
/* 0588 */ bnez   $at, .L598
/* 058C */ lui    $at, 0xFFFF
/* 0590 */ ori    $at, $at, 0x1
/* 0594 */ addu   $v1, $v1, $at
.L598:
/* 0598 */ slti   $at, $v1, -0x8000
/* 059C */ beqz   $at, .L5A8
/* 05A0 */ ori    $at, $zero, 0xFFFF
/* 05A4 */ addu   $v1, $v1, $at
.L5A8:
/* 05A8 */ lw     $t8, GOT_D_8008C950($gp)
/* 05AC */ addiu  $at, $zero, 0x6
/* 05B0 */ lbu    $t8, 0x0($t8)
/* 05B4 */ multu  $v1, $t8
/* 05B8 */ mflo   $t0
/* 05BC */ nop
/* 05C0 */ nop
/* 05C4 */ div    $zero, $t0, $at
/* 05C8 */ mflo   $t9
/* 05CC */ addu   $t1, $a0, $t9
/* 05D0 */ sh     $t1, 0x2($s1)
/* 05D4 */ lw     $ra, 0x2C($sp)
/* 05D8 */ lw     $s0, 0x20($sp)
/* 05DC */ lw     $s1, 0x24($sp)
/* 05E0 */ jr     $ra
/* 05E4 */ addiu  $sp, $sp, 0x60

# Frees the record.
# export 2
glabel camclimbEnd
/* 05E8 */ lui    $gp, 0x0
/* 05EC */ ori    $gp, $gp, 0x0
/* 05F0 */ nop
/* 05F4 */ addiu  $sp, $sp, -0x20
/* 05F8 */ sw     $ra, 0x1C($sp)
/* 05FC */ sw     $gp, 0x18($sp)
/* 0600 */ sw     $a0, 0x20($sp)
/* 0604 */ lw     $t9, GOT_mmFree($gp)
/* 0608 */ lw     $a0, GOT_bss($gp)
/* 060C */ jalr   $t9
/* 0610 */ lw     $a0, %lo(bss_0)($a0)
/* 0614 */ lw     $gp, 0x18($sp)
/* 0618 */ lw     $ra, 0x1C($sp)
/* 061C */ lw     $at, GOT_bss($gp)
/* 0620 */ sw     $zero, %lo(bss_0)($at)
/* 0624 */ jr     $ra
/* 0628 */ addiu  $sp, $sp, 0x20

# export 3 (values from camcontrolCallExport3): does nothing
# export 3
glabel camclimbEmptySetValues
/* 062C */ sw     $a0, 0x0($sp)
/* 0630 */ sw     $a1, 0x4($sp)
/* 0634 */ jr     $ra
/* 0638 */ nop

# Step of the change to new values.
glabel camclimbBlendValues
/* 063C */ lui    $gp, 0x0
/* 0640 */ ori    $gp, $gp, 0x0
/* 0644 */ nop
/* 0648 */ lw     $a2, GOT_bss($gp)
/* 064C */ sw     $a0, 0x0($sp)
/* 0650 */ addiu  $a2, $a2, %lo(bss_0)
/* 0654 */ lw     $v0, 0x0($a2)
/* 0658 */ lh     $v1, 0x2C($v0)
/* 065C */ beqz   $v1, .L7C4
/* 0660 */ nop
/* 0664 */ lw     $t6, GOT_D_8008C950($gp)
/* 0668 */ lui    $at, 0x4F80
/* 066C */ lbu    $t6, 0x0($t6)
/* 0670 */ subu   $t7, $v1, $t6
/* 0674 */ sh     $t7, 0x2C($v0)
/* 0678 */ lw     $v0, 0x0($a2)
/* 067C */ lh     $v1, 0x2C($v0)
/* 0680 */ bgezl  $v1, .L698
/* 0684 */ lh     $a0, 0x2E($v0)
/* 0688 */ sh     $zero, 0x2C($v0)
/* 068C */ lw     $v0, 0x0($a2)
/* 0690 */ lh     $v1, 0x2C($v0)
/* 0694 */ lh     $a0, 0x2E($v0)
.L698:
/* 0698 */ lhu    $a1, 0x32($v0)
/* 069C */ subu   $t8, $a0, $v1
/* 06A0 */ mtc1   $t8, $f4
/* 06A4 */ mtc1   $a0, $f8
/* 06A8 */ mtc1   $a1, $f16
/* 06AC */ cvt.s.w $f6, $f4
/* 06B0 */ cvt.s.w $f10, $f8
/* 06B4 */ cvt.s.w $f18, $f16
/* 06B8 */ bgez   $a1, .L6CC
/* 06BC */ div.s  $f0, $f6, $f10
/* 06C0 */ mtc1   $at, $f4
/* 06C4 */ nop
/* 06C8 */ add.s  $f18, $f18, $f4
.L6CC:
/* 06CC */ lhu    $t9, 0x34($v0)
/* 06D0 */ addiu  $t2, $zero, 0x1
/* 06D4 */ lui    $at, 0x4F00
/* 06D8 */ subu   $t0, $t9, $a1
/* 06DC */ mtc1   $t0, $f8
/* 06E0 */ nop
/* 06E4 */ cvt.s.w $f6, $f8
/* 06E8 */ mul.s  $f10, $f6, $f0
/* 06EC */ add.s  $f16, $f18, $f10
/* 06F0 */ cfc1   $t1, $31
/* 06F4 */ ctc1   $t2, $31
/* 06F8 */ nop
/* 06FC */ cvt.w.s $f4, $f16
/* 0700 */ cfc1   $t2, $31
/* 0704 */ nop
/* 0708 */ andi   $t2, $t2, 0x78
/* 070C */ beql   $t2, $zero, .L75C
/* 0710 */ mfc1   $t2, $f4
/* 0714 */ mtc1   $at, $f4
/* 0718 */ addiu  $t2, $zero, 0x1
/* 071C */ sub.s  $f4, $f16, $f4
/* 0720 */ ctc1   $t2, $31
/* 0724 */ nop
/* 0728 */ cvt.w.s $f4, $f4
/* 072C */ cfc1   $t2, $31
/* 0730 */ nop
/* 0734 */ andi   $t2, $t2, 0x78
/* 0738 */ bnez   $t2, .L750
/* 073C */ nop
/* 0740 */ mfc1   $t2, $f4
/* 0744 */ lui    $at, 0x8000
/* 0748 */ b      .L768
/* 074C */ or     $t2, $t2, $at
.L750:
/* 0750 */ b      .L768
/* 0754 */ addiu  $t2, $zero, -0x1
/* 0758 */ mfc1   $t2, $f4
.L75C:
/* 075C */ nop
/* 0760 */ bltz   $t2, .L750
/* 0764 */ nop
.L768:
/* 0768 */ sh     $t2, 0x30($v0)
/* 076C */ lw     $v0, 0x0($a2)
/* 0770 */ ctc1   $t1, $31
/* 0774 */ lwc1   $f2, 0x14($v0)
/* 0778 */ lwc1   $f8, 0x18($v0)
/* 077C */ sub.s  $f6, $f8, $f2
/* 0780 */ mul.s  $f18, $f6, $f0
/* 0784 */ add.s  $f10, $f2, $f18
/* 0788 */ swc1   $f10, 0x0($v0)
/* 078C */ lw     $v0, 0x0($a2)
/* 0790 */ lwc1   $f12, 0x1C($v0)
/* 0794 */ lwc1   $f16, 0x20($v0)
/* 0798 */ sub.s  $f4, $f16, $f12
/* 079C */ mul.s  $f8, $f4, $f0
/* 07A0 */ add.s  $f6, $f12, $f8
/* 07A4 */ swc1   $f6, 0xC($v0)
/* 07A8 */ lw     $v0, 0x0($a2)
/* 07AC */ lwc1   $f14, 0x24($v0)
/* 07B0 */ lwc1   $f18, 0x28($v0)
/* 07B4 */ sub.s  $f10, $f18, $f14
/* 07B8 */ mul.s  $f16, $f10, $f0
/* 07BC */ add.s  $f4, $f14, $f16
/* 07C0 */ swc1   $f4, 0x10($v0)
.L7C4:
/* 07C4 */ jr     $ra
/* 07C8 */ nop
/* 07CC */ nop

dll_rodata
ro_0:
    .word 0x43360A3D  # 182.04f
ro_4:
    .word 0x3D4CCCCD  # 0.05f
ro_8:
    .word 0x3D4CCCCD  # 0.05f
    .word 0x00000000

dll_bss
bss_0: .space 0x10
