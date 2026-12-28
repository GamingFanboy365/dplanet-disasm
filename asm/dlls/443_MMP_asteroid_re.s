# DLL 443 (id 0x80EA): MMP_asteroid_re (objects: MMP_asteroid_re)
# text 0xC80, rodata 0x20, data 0x0, bss 0x20
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   MMP_asteroid_re_ctor
dll_dtor   MMP_asteroid_re_dtor
dll_export MMP_asteroid_re_setup  # 0
dll_export MMP_asteroid_re_control  # 1
dll_export MMP_asteroid_re_update  # 2
dll_export MMP_asteroid_re_print  # 3
dll_export MMP_asteroid_re_free  # 4
dll_export MMP_asteroid_re_getModelFlags  # 5
dll_export MMP_asteroid_re_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objGetPlayer, 0x14
got_import envLightFxStart, 0x18
got_import gDLL_amsfx, 0x1C
got_import D_8008C958, 0x20
got_import objMove, 0x24
got_import sinCosF_A, 0x28
got_import gDLL_partfx, 0x2C
got_import mathRnd, 0x30
got_import bitTableSet, 0x34
got_import objDrawModel, 0x38
got_import trackSetStars, 0x3C
got_func   MMP_asteroid_re_control, 0x40
dll_gp_relocs
    .word MMP_asteroid_re_setup
    .word MMP_asteroid_re_control
    .word MMP_asteroid_re_print
    .word MMP_asteroid_re_free
    .word MMP_asteroid_re_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel MMP_asteroid_re_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel MMP_asteroid_re_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel MMP_asteroid_re_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $s0, 0x20($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $s1, 0x24($sp)
/* 003C */ sw     $a1, 0x34($sp)
/* 0040 */ sw     $a2, 0x38($sp)
/* 0044 */ lhu    $t6, 0xB0($s0)
/* 0048 */ lw     $t8, GOT_text($gp)
/* 004C */ lw     $s1, 0xB8($s0)
/* 0050 */ ori    $t7, $t6, 0x6000
/* 0054 */ addiu  $t8, $t8, %lo(MMP_asteroid_re_seqCallback)
/* 0058 */ sh     $t7, 0xB0($s0)
/* 005C */ sw     $t8, 0xBC($s0)
/* 0060 */ sb     $zero, 0x0($s1)
/* 0064 */ lw     $t9, GOT_bitTableGet($gp)
/* 0068 */ addiu  $a0, $zero, 0x88C
/* 006C */ jalr   $t9
/* 0070 */ nop
/* 0074 */ lw     $gp, 0x28($sp)
/* 0078 */ sb     $v0, 0x2($s1)
/* 007C */ addiu  $a0, $zero, 0x87B
/* 0080 */ lw     $t9, GOT_bitTableGet($gp)
/* 0084 */ jalr   $t9
/* 0088 */ nop
/* 008C */ lw     $gp, 0x28($sp)
/* 0090 */ andi   $v1, $v0, 0xFF
/* 0094 */ beqz   $v1, .LC8
/* 0098 */ sb     $v0, 0x1($s1)
/* 009C */ addiu  $v0, $zero, 0x1
/* 00A0 */ beq    $v1, $v0, .LD4
/* 00A4 */ addiu  $t0, $zero, 0x4
/* 00A8 */ addiu  $at, $zero, 0x2
/* 00AC */ beq    $v1, $at, .L128
/* 00B0 */ addiu  $t3, $zero, 0xFF
/* 00B4 */ addiu  $at, $zero, 0x3
/* 00B8 */ beq    $v1, $at, .L170
/* 00BC */ addiu  $t5, $zero, 0xFF
/* 00C0 */ b      .L1B8
/* 00C4 */ lwc1   $f0, 0x10($s0)
.LC8:
/* 00C8 */ sb     $zero, 0x36($s0)
/* 00CC */ b      .L1B4
/* 00D0 */ sb     $zero, 0xAD($s0)
.LD4:
/* 00D4 */ addiu  $t9, $zero, 0xFF
/* 00D8 */ sb     $t9, 0x36($s0)
/* 00DC */ sb     $t0, 0x0($s1)
/* 00E0 */ sb     $v0, 0xAD($s0)
/* 00E4 */ lbu    $t1, 0x0($s1)
/* 00E8 */ ori    $t2, $t1, 0x40
/* 00EC */ sb     $t2, 0x0($s1)
/* 00F0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 00F4 */ jalr   $t9
/* 00F8 */ nop
/* 00FC */ lw     $gp, 0x28($sp)
/* 0100 */ or     $a0, $s0, $zero
/* 0104 */ or     $a1, $v0, $zero
/* 0108 */ lw     $t9, GOT_envLightFxStart($gp)
/* 010C */ addiu  $a2, $zero, 0x274
/* 0110 */ or     $a3, $zero, $zero
/* 0114 */ sw     $zero, 0x10($sp)
/* 0118 */ jalr   $t9
/* 011C */ sw     $zero, 0x14($sp)
/* 0120 */ b      .L1B4
/* 0124 */ lw     $gp, 0x28($sp)
.L128:
/* 0128 */ sb     $t3, 0x36($s0)
/* 012C */ addiu  $t4, $zero, 0x4
/* 0130 */ sb     $t4, 0x0($s1)
/* 0134 */ sb     $v0, 0xAD($s0)
/* 0138 */ lw     $t9, GOT_objGetPlayer($gp)
/* 013C */ jalr   $t9
/* 0140 */ nop
/* 0144 */ lw     $gp, 0x28($sp)
/* 0148 */ or     $a0, $s0, $zero
/* 014C */ or     $a1, $v0, $zero
/* 0150 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0154 */ addiu  $a2, $zero, 0x274
/* 0158 */ or     $a3, $zero, $zero
/* 015C */ sw     $zero, 0x10($sp)
/* 0160 */ jalr   $t9
/* 0164 */ sw     $zero, 0x14($sp)
/* 0168 */ b      .L1B4
/* 016C */ lw     $gp, 0x28($sp)
.L170:
/* 0170 */ sb     $t5, 0x36($s0)
/* 0174 */ addiu  $t6, $zero, 0x4
/* 0178 */ sb     $t6, 0x0($s1)
/* 017C */ sb     $v0, 0xAD($s0)
/* 0180 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0184 */ jalr   $t9
/* 0188 */ nop
/* 018C */ lw     $gp, 0x28($sp)
/* 0190 */ or     $a0, $s0, $zero
/* 0194 */ or     $a1, $v0, $zero
/* 0198 */ lw     $t9, GOT_envLightFxStart($gp)
/* 019C */ addiu  $a2, $zero, 0x274
/* 01A0 */ or     $a3, $zero, $zero
/* 01A4 */ sw     $zero, 0x10($sp)
/* 01A8 */ jalr   $t9
/* 01AC */ sw     $zero, 0x14($sp)
/* 01B0 */ lw     $gp, 0x28($sp)
.L1B4:
/* 01B4 */ lwc1   $f0, 0x10($s0)
.L1B8:
/* 01B8 */ swc1   $f0, 0xC($s1)
/* 01BC */ swc1   $f0, 0x10($s1)
/* 01C0 */ lw     $ra, 0x2C($sp)
/* 01C4 */ lw     $s0, 0x20($sp)
/* 01C8 */ lw     $s1, 0x24($sp)
/* 01CC */ jr     $ra
/* 01D0 */ addiu  $sp, $sp, 0x30

# export 1
glabel MMP_asteroid_re_control
/* 01D4 */ lui    $gp, 0x0
/* 01D8 */ ori    $gp, $gp, 0x0
/* 01DC */ nop
/* 01E0 */ addiu  $sp, $sp, -0x48
/* 01E4 */ sw     $s0, 0x24($sp)
/* 01E8 */ or     $s0, $a0, $zero
/* 01EC */ sw     $ra, 0x34($sp)
/* 01F0 */ sw     $gp, 0x30($sp)
/* 01F4 */ sw     $s2, 0x2C($sp)
/* 01F8 */ sw     $s1, 0x28($sp)
/* 01FC */ lw     $s1, 0xB8($s0)
/* 0200 */ lbu    $a1, 0x0($s1)
/* 0204 */ andi   $t6, $a1, 0x80
/* 0208 */ bnez   $t6, .L54C
/* 020C */ nop
/* 0210 */ lw     $t9, GOT_bitTableGet($gp)
/* 0214 */ addiu  $a0, $zero, 0x88C
/* 0218 */ jalr   $t9
/* 021C */ nop
/* 0220 */ lhu    $a0, 0x1A($s1)
/* 0224 */ lw     $gp, 0x30($sp)
/* 0228 */ addiu  $t7, $zero, 0x2
/* 022C */ sb     $v0, 0x2($s1)
/* 0230 */ bnez   $a0, .L278
/* 0234 */ sb     $t7, 0x1($s1)
/* 0238 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 023C */ sw     $zero, 0x10($sp)
/* 0240 */ sw     $zero, 0x14($sp)
/* 0244 */ lw     $t8, 0x0($t8)
/* 0248 */ sw     $zero, 0x18($sp)
/* 024C */ or     $a0, $s0, $zero
/* 0250 */ lw     $t9, 0x0($t8)
/* 0254 */ addiu  $a1, $zero, 0xAE7
/* 0258 */ addiu  $a2, $zero, 0x1
/* 025C */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 0260 */ or     $a3, $zero, $zero
/* 0264 */ jalr   $t9
/* 0268 */ nop
/* 026C */ lw     $gp, 0x30($sp)
/* 0270 */ sh     $v0, 0x1A($s1)
/* 0274 */ andi   $a0, $v0, 0xFFFF
.L278:
/* 0278 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 027C */ lbu    $a1, 0x2($s1)
/* 0280 */ lw     $t2, 0x0($t2)
/* 0284 */ sll    $t0, $a1, 5
/* 0288 */ addiu  $a1, $t0, 0x20
/* 028C */ lw     $t3, 0x0($t2)
/* 0290 */ andi   $t1, $a1, 0xFF
/* 0294 */ or     $a1, $t1, $zero
/* 0298 */ lw     $t9, 0x14($t3)  # gDLL_amsfx[4]
/* 029C */ jalr   $t9
/* 02A0 */ nop
/* 02A4 */ lbu    $t4, 0x2($s1)
/* 02A8 */ lw     $gp, 0x30($sp)
/* 02AC */ lui    $at, 0x4F80
/* 02B0 */ mtc1   $t4, $f4
/* 02B4 */ bgez   $t4, .L2C8
/* 02B8 */ cvt.s.w $f6, $f4
/* 02BC */ mtc1   $at, $f8
/* 02C0 */ nop
/* 02C4 */ add.s  $f6, $f6, $f8
.L2C8:
/* 02C8 */ lui    $at, 0x4150
/* 02CC */ mtc1   $at, $f10
/* 02D0 */ lwc1   $f18, 0xC($s1)
/* 02D4 */ lwc1   $f4, 0x10($s0)
/* 02D8 */ mul.s  $f16, $f6, $f10
/* 02DC */ lw     $at, GOT_ro($gp)
/* 02E0 */ lwc1   $f12, 0x28($s0)
/* 02E4 */ lwc1   $f6, %lo(ro_0)($at)
/* 02E8 */ add.s  $f0, $f18, $f16
/* 02EC */ sub.s  $f8, $f0, $f4
/* 02F0 */ mul.s  $f2, $f8, $f6
/* 02F4 */ c.lt.s $f12, $f2
/* 02F8 */ nop
/* 02FC */ bc1f   .L318
/* 0300 */ nop
/* 0304 */ lw     $at, GOT_ro($gp)
/* 0308 */ lwc1   $f10, %lo(ro_4)($at)
/* 030C */ add.s  $f18, $f12, $f10
/* 0310 */ b      .L328
/* 0314 */ swc1   $f18, 0x28($s0)
.L318:
/* 0318 */ lw     $at, GOT_ro($gp)
/* 031C */ lwc1   $f16, %lo(ro_8)($at)
/* 0320 */ sub.s  $f4, $f12, $f16
/* 0324 */ swc1   $f4, 0x28($s0)
.L328:
/* 0328 */ lhu    $t5, 0x14($s1)
/* 032C */ lhu    $t7, 0x16($s1)
/* 0330 */ lhu    $t0, 0x18($s1)
/* 0334 */ lw     $at, GOT_D_8008C958($gp)
/* 0338 */ addiu  $t6, $t5, 0x1000
/* 033C */ addiu  $t8, $t7, 0xDAC
/* 0340 */ addiu  $t1, $t0, 0x800
/* 0344 */ sh     $t6, 0x14($s1)
/* 0348 */ sh     $t8, 0x16($s1)
/* 034C */ sh     $t1, 0x18($s1)
/* 0350 */ lwc1   $f8, 0x28($s0)
/* 0354 */ lwc1   $f6, 0x0($at)
/* 0358 */ mtc1   $zero, $f0
/* 035C */ lw     $t9, GOT_objMove($gp)
/* 0360 */ mul.s  $f10, $f8, $f6
/* 0364 */ mfc1   $a1, $f0
/* 0368 */ mfc1   $a3, $f0
/* 036C */ or     $a0, $s0, $zero
/* 0370 */ mfc1   $a2, $f10
/* 0374 */ jalr   $t9
/* 0378 */ nop
/* 037C */ lw     $gp, 0x30($sp)
/* 0380 */ lh     $a0, 0x14($s1)
/* 0384 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0388 */ jalr   $t9
/* 038C */ nop
/* 0390 */ lwc1   $f18, 0x10($s0)
/* 0394 */ lw     $gp, 0x30($sp)
/* 0398 */ add.s  $f16, $f18, $f0
/* 039C */ swc1   $f16, 0x10($s0)
/* 03A0 */ lwc1   $f4, 0x10($s0)
/* 03A4 */ lwc1   $f2, 0xC($s1)
/* 03A8 */ c.lt.s $f4, $f2
/* 03AC */ nop
/* 03B0 */ bc1f   .L3BC
/* 03B4 */ nop
/* 03B8 */ swc1   $f2, 0x10($s0)
.L3BC:
/* 03BC */ lw     $t9, GOT_sinCosF_A($gp)
/* 03C0 */ lh     $a0, 0x16($s1)
/* 03C4 */ jalr   $t9
/* 03C8 */ nop
/* 03CC */ lui    $at, 0x4336
/* 03D0 */ mtc1   $at, $f8
/* 03D4 */ lh     $t2, 0x4($s0)
/* 03D8 */ lw     $gp, 0x30($sp)
/* 03DC */ mul.s  $f6, $f0, $f8
/* 03E0 */ trunc.w.s $f10, $f6
/* 03E4 */ mfc1   $t9, $f10
/* 03E8 */ nop
/* 03EC */ addu   $t4, $t2, $t9
/* 03F0 */ sh     $t4, 0x4($s0)
/* 03F4 */ lw     $t9, GOT_sinCosF_A($gp)
/* 03F8 */ lh     $a0, 0x18($s1)
/* 03FC */ jalr   $t9
/* 0400 */ nop
/* 0404 */ lui    $at, 0x4336
/* 0408 */ mtc1   $at, $f18
/* 040C */ lw     $gp, 0x30($sp)
/* 0410 */ lh     $t5, 0x2($s0)
/* 0414 */ mul.s  $f16, $f0, $f18
/* 0418 */ lui    $at, 0x3F80
/* 041C */ mtc1   $at, $f8
/* 0420 */ lw     $at, GOT_bss($gp)
/* 0424 */ lw     $s2, GOT_gDLL_partfx($gp)
/* 0428 */ lw     $t2, GOT_bss($gp)
/* 042C */ addiu  $t3, $zero, -0x1
/* 0430 */ trunc.w.s $f4, $f16
/* 0434 */ addiu  $t2, $t2, %lo(bss_0)
/* 0438 */ or     $a0, $s0, $zero
/* 043C */ addiu  $a1, $zero, 0x722
/* 0440 */ mfc1   $t7, $f4
/* 0444 */ or     $a2, $zero, $zero
/* 0448 */ addiu  $a3, $zero, 0x2
/* 044C */ addu   $t8, $t5, $t7
/* 0450 */ sh     $t8, 0x2($s0)
/* 0454 */ swc1   $f8, %lo(bss_10)($at)
/* 0458 */ lwc1   $f6, 0xC($s0)
/* 045C */ lw     $at, GOT_bss($gp)
/* 0460 */ swc1   $f6, %lo(bss_14)($at)
/* 0464 */ lui    $at, 0x425C
/* 0468 */ mtc1   $at, $f18
/* 046C */ lwc1   $f10, 0xC($s1)
/* 0470 */ lw     $at, GOT_bss($gp)
/* 0474 */ sub.s  $f16, $f10, $f18
/* 0478 */ swc1   $f16, %lo(bss_18)($at)
/* 047C */ lwc1   $f4, 0x14($s0)
/* 0480 */ lw     $at, GOT_bss($gp)
/* 0484 */ swc1   $f4, %lo(bss_1C)($at)
/* 0488 */ lwc1   $f6, 0xC($s1)
/* 048C */ lwc1   $f8, 0x10($s0)
/* 0490 */ lw     $at, GOT_bss($gp)
/* 0494 */ sw     $t2, 0x14($sp)
/* 0498 */ sub.s  $f10, $f8, $f6
/* 049C */ sw     $t3, 0x10($sp)
/* 04A0 */ trunc.w.s $f18, $f10
/* 04A4 */ mfc1   $t1, $f18
/* 04A8 */ nop
/* 04AC */ sw     $t1, %lo(bss_0)($at)
/* 04B0 */ lw     $t9, 0x0($s2)
/* 04B4 */ lw     $t4, 0x0($t9)
/* 04B8 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 04BC */ jalr   $t9
/* 04C0 */ nop
/* 04C4 */ lw     $gp, 0x30($sp)
/* 04C8 */ lw     $t7, 0x0($s2)
/* 04CC */ addiu  $t6, $zero, -0x1
/* 04D0 */ lw     $t5, GOT_bss($gp)
/* 04D4 */ sw     $t6, 0x10($sp)
/* 04D8 */ lw     $a2, GOT_bss($gp)
/* 04DC */ addiu  $t5, $t5, %lo(bss_0)
/* 04E0 */ sw     $t5, 0x14($sp)
/* 04E4 */ lw     $t8, 0x0($t7)
/* 04E8 */ lui    $a3, 0x20
/* 04EC */ ori    $a3, $a3, 0x1
/* 04F0 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 04F4 */ or     $a0, $s0, $zero
/* 04F8 */ addiu  $a1, $zero, 0x723
/* 04FC */ jalr   $t9
/* 0500 */ addiu  $a2, $a2, %lo(bss_8)
/* 0504 */ lw     $gp, 0x30($sp)
/* 0508 */ lw     $t3, 0x0($s2)
/* 050C */ addiu  $t0, $zero, -0x1
/* 0510 */ lw     $t1, GOT_bss($gp)
/* 0514 */ sw     $t0, 0x10($sp)
/* 0518 */ lw     $a2, GOT_bss($gp)
/* 051C */ addiu  $t1, $t1, %lo(bss_0)
/* 0520 */ sw     $t1, 0x14($sp)
/* 0524 */ lw     $t2, 0x0($t3)
/* 0528 */ lui    $a3, 0x20
/* 052C */ ori    $a3, $a3, 0x1
/* 0530 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0534 */ or     $a0, $s0, $zero
/* 0538 */ addiu  $a1, $zero, 0x723
/* 053C */ jalr   $t9
/* 0540 */ addiu  $a2, $a2, %lo(bss_8)
/* 0544 */ lw     $gp, 0x30($sp)
/* 0548 */ lbu    $a1, 0x0($s1)
.L54C:
/* 054C */ beqz   $a1, .L870
/* 0550 */ lw     $s2, GOT_gDLL_partfx($gp)
/* 0554 */ andi   $t4, $a1, 0x1
/* 0558 */ beqz   $t4, .L5F8
/* 055C */ or     $v1, $a1, $zero
/* 0560 */ lw     $t5, 0x0($s2)
/* 0564 */ addiu  $t6, $zero, -0x1
/* 0568 */ sw     $t6, 0x10($sp)
/* 056C */ sw     $zero, 0x14($sp)
/* 0570 */ lw     $t7, 0x0($t5)
/* 0574 */ or     $a0, $s0, $zero
/* 0578 */ addiu  $a1, $zero, 0x716
/* 057C */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 0580 */ or     $a2, $zero, $zero
/* 0584 */ addiu  $a3, $zero, 0x1
/* 0588 */ jalr   $t9
/* 058C */ nop
/* 0590 */ lw     $t0, 0x0($s2)
/* 0594 */ addiu  $t8, $zero, -0x1
/* 0598 */ sw     $t8, 0x10($sp)
/* 059C */ sw     $zero, 0x14($sp)
/* 05A0 */ lw     $t1, 0x0($t0)
/* 05A4 */ lw     $gp, 0x30($sp)
/* 05A8 */ or     $a0, $s0, $zero
/* 05AC */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 05B0 */ addiu  $a1, $zero, 0x716
/* 05B4 */ or     $a2, $zero, $zero
/* 05B8 */ jalr   $t9
/* 05BC */ addiu  $a3, $zero, 0x1
/* 05C0 */ lw     $t2, 0x0($s2)
/* 05C4 */ addiu  $t3, $zero, -0x1
/* 05C8 */ sw     $t3, 0x10($sp)
/* 05CC */ sw     $zero, 0x14($sp)
/* 05D0 */ lw     $t4, 0x0($t2)
/* 05D4 */ lw     $gp, 0x30($sp)
/* 05D8 */ or     $a0, $s0, $zero
/* 05DC */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 05E0 */ addiu  $a1, $zero, 0x716
/* 05E4 */ or     $a2, $zero, $zero
/* 05E8 */ jalr   $t9
/* 05EC */ addiu  $a3, $zero, 0x1
/* 05F0 */ lw     $gp, 0x30($sp)
/* 05F4 */ lbu    $v1, 0x0($s1)
.L5F8:
/* 05F8 */ andi   $t6, $v1, 0x2
/* 05FC */ beqz   $t6, .L698
/* 0600 */ addiu  $t5, $zero, -0x1
/* 0604 */ lw     $t7, 0x0($s2)
/* 0608 */ sw     $t5, 0x10($sp)
/* 060C */ sw     $zero, 0x14($sp)
/* 0610 */ lw     $t8, 0x0($t7)
/* 0614 */ or     $a0, $s0, $zero
/* 0618 */ addiu  $a1, $zero, 0x719
/* 061C */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0620 */ or     $a2, $zero, $zero
/* 0624 */ addiu  $a3, $zero, 0x1
/* 0628 */ jalr   $t9
/* 062C */ nop
/* 0630 */ lw     $t1, 0x0($s2)
/* 0634 */ addiu  $t0, $zero, -0x1
/* 0638 */ sw     $t0, 0x10($sp)
/* 063C */ sw     $zero, 0x14($sp)
/* 0640 */ lw     $t3, 0x0($t1)
/* 0644 */ lw     $gp, 0x30($sp)
/* 0648 */ or     $a0, $s0, $zero
/* 064C */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 0650 */ addiu  $a1, $zero, 0x719
/* 0654 */ or     $a2, $zero, $zero
/* 0658 */ jalr   $t9
/* 065C */ addiu  $a3, $zero, 0x1
/* 0660 */ lw     $t4, 0x0($s2)
/* 0664 */ addiu  $t2, $zero, -0x1
/* 0668 */ sw     $t2, 0x10($sp)
/* 066C */ sw     $zero, 0x14($sp)
/* 0670 */ lw     $t6, 0x0($t4)
/* 0674 */ lw     $gp, 0x30($sp)
/* 0678 */ or     $a0, $s0, $zero
/* 067C */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 0680 */ addiu  $a1, $zero, 0x719
/* 0684 */ or     $a2, $zero, $zero
/* 0688 */ jalr   $t9
/* 068C */ addiu  $a3, $zero, 0x1
/* 0690 */ lw     $gp, 0x30($sp)
/* 0694 */ lbu    $v1, 0x0($s1)
.L698:
/* 0698 */ andi   $t5, $v1, 0x8
/* 069C */ beqz   $t5, .L6D8
/* 06A0 */ addiu  $t7, $zero, -0x1
/* 06A4 */ lw     $t8, 0x0($s2)
/* 06A8 */ sw     $t7, 0x10($sp)
/* 06AC */ sw     $zero, 0x14($sp)
/* 06B0 */ lw     $t0, 0x0($t8)
/* 06B4 */ or     $a0, $s0, $zero
/* 06B8 */ addiu  $a1, $zero, 0x71A
/* 06BC */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 06C0 */ or     $a2, $zero, $zero
/* 06C4 */ addiu  $a3, $zero, 0x2
/* 06C8 */ jalr   $t9
/* 06CC */ nop
/* 06D0 */ lw     $gp, 0x30($sp)
/* 06D4 */ lbu    $v1, 0x0($s1)
.L6D8:
/* 06D8 */ andi   $t1, $v1, 0x10
/* 06DC */ beqz   $t1, .L770
/* 06E0 */ addiu  $t3, $zero, -0x1
/* 06E4 */ lw     $t2, 0x0($s2)
/* 06E8 */ sw     $t3, 0x10($sp)
/* 06EC */ sw     $zero, 0x14($sp)
/* 06F0 */ lw     $t4, 0x0($t2)
/* 06F4 */ or     $a0, $s0, $zero
/* 06F8 */ addiu  $a1, $zero, 0x71B
/* 06FC */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 0700 */ or     $a2, $zero, $zero
/* 0704 */ addiu  $a3, $zero, 0x1
/* 0708 */ jalr   $t9
/* 070C */ nop
/* 0710 */ lw     $gp, 0x30($sp)
/* 0714 */ addiu  $v1, $zero, 0x28
/* 0718 */ lw     $t5, 0x0($s2)
.L71C:
/* 071C */ addiu  $t6, $zero, -0x1
/* 0720 */ sw     $t6, 0x10($sp)
/* 0724 */ sw     $zero, 0x14($sp)
/* 0728 */ sw     $v1, 0x38($sp)
/* 072C */ lw     $t7, 0x0($t5)
/* 0730 */ or     $a0, $s0, $zero
/* 0734 */ addiu  $a1, $zero, 0x71C
/* 0738 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 073C */ or     $a2, $zero, $zero
/* 0740 */ addiu  $a3, $zero, 0x1
/* 0744 */ jalr   $t9
/* 0748 */ nop
/* 074C */ lw     $v1, 0x38($sp)
/* 0750 */ lw     $gp, 0x30($sp)
/* 0754 */ addiu  $v1, $v1, -0x1
/* 0758 */ bnel   $v1, $zero, .L71C
/* 075C */ lw     $t5, 0x0($s2)
/* 0760 */ lbu    $t8, 0x0($s1)
/* 0764 */ andi   $t0, $t8, 0xFFEF
/* 0768 */ sb     $t0, 0x0($s1)
/* 076C */ andi   $v1, $t0, 0xFF
.L770:
/* 0770 */ andi   $t1, $v1, 0x20
/* 0774 */ beqz   $t1, .L7E0
/* 0778 */ addiu  $t3, $zero, -0x1
/* 077C */ lw     $t2, 0x0($s2)
/* 0780 */ sw     $t3, 0x10($sp)
/* 0784 */ sw     $zero, 0x14($sp)
/* 0788 */ lw     $t4, 0x0($t2)
/* 078C */ or     $a0, $s0, $zero
/* 0790 */ addiu  $a1, $zero, 0x71D
/* 0794 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 0798 */ or     $a2, $zero, $zero
/* 079C */ addiu  $a3, $zero, 0x1
/* 07A0 */ jalr   $t9
/* 07A4 */ nop
/* 07A8 */ lw     $t5, 0x0($s2)
/* 07AC */ addiu  $t6, $zero, -0x1
/* 07B0 */ sw     $t6, 0x10($sp)
/* 07B4 */ sw     $zero, 0x14($sp)
/* 07B8 */ lw     $t7, 0x0($t5)
/* 07BC */ lw     $gp, 0x30($sp)
/* 07C0 */ or     $a0, $s0, $zero
/* 07C4 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 07C8 */ addiu  $a1, $zero, 0x71D
/* 07CC */ or     $a2, $zero, $zero
/* 07D0 */ jalr   $t9
/* 07D4 */ addiu  $a3, $zero, 0x1
/* 07D8 */ lw     $gp, 0x30($sp)
/* 07DC */ lbu    $v1, 0x0($s1)
.L7E0:
/* 07E0 */ andi   $t8, $v1, 0x40
/* 07E4 */ beql   $t8, $zero, .L874
/* 07E8 */ mtc1   $zero, $f2
/* 07EC */ lw     $at, GOT_D_8008C958($gp)
/* 07F0 */ lwc1   $f16, 0x8($s1)
/* 07F4 */ mtc1   $zero, $f2
/* 07F8 */ lwc1   $f4, 0x0($at)
/* 07FC */ sub.s  $f8, $f16, $f4
/* 0800 */ swc1   $f8, 0x8($s1)
/* 0804 */ lwc1   $f6, 0x8($s1)
/* 0808 */ c.lt.s $f6, $f2
/* 080C */ nop
/* 0810 */ bc1fl  .L874
/* 0814 */ mtc1   $zero, $f2
/* 0818 */ lw     $t9, GOT_mathRnd($gp)
/* 081C */ addiu  $a0, $zero, 0xA
/* 0820 */ addiu  $a1, $zero, 0x3C
/* 0824 */ jalr   $t9
/* 0828 */ nop
/* 082C */ mtc1   $v0, $f10
/* 0830 */ lw     $gp, 0x30($sp)
/* 0834 */ addiu  $t0, $zero, -0x1
/* 0838 */ cvt.s.w $f18, $f10
/* 083C */ or     $a0, $s0, $zero
/* 0840 */ addiu  $a1, $zero, 0x71E
/* 0844 */ or     $a2, $zero, $zero
/* 0848 */ addiu  $a3, $zero, 0x1
/* 084C */ swc1   $f18, 0x8($s1)
/* 0850 */ lw     $t1, 0x0($s2)
/* 0854 */ sw     $zero, 0x14($sp)
/* 0858 */ sw     $t0, 0x10($sp)
/* 085C */ lw     $t3, 0x0($t1)
/* 0860 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 0864 */ jalr   $t9
/* 0868 */ nop
/* 086C */ lw     $gp, 0x30($sp)
.L870:
/* 0870 */ mtc1   $zero, $f2
.L874:
/* 0874 */ lwc1   $f0, 0x4($s1)
/* 0878 */ c.lt.s $f2, $f0
/* 087C */ nop
/* 0880 */ bc1fl  .L8C8
/* 0884 */ lbu    $t2, 0x0($s1)
/* 0888 */ lw     $at, GOT_D_8008C958($gp)
/* 088C */ lwc1   $f16, 0x0($at)
/* 0890 */ sub.s  $f4, $f0, $f16
/* 0894 */ swc1   $f4, 0x4($s1)
/* 0898 */ lwc1   $f8, 0x4($s1)
/* 089C */ c.le.s $f8, $f2
/* 08A0 */ nop
/* 08A4 */ bc1fl  .L8C8
/* 08A8 */ lbu    $t2, 0x0($s1)
/* 08AC */ lw     $t9, GOT_bitTableSet($gp)
/* 08B0 */ addiu  $a0, $zero, 0x88B
/* 08B4 */ or     $a1, $zero, $zero
/* 08B8 */ jalr   $t9
/* 08BC */ nop
/* 08C0 */ lw     $gp, 0x30($sp)
/* 08C4 */ lbu    $t2, 0x0($s1)
.L8C8:
/* 08C8 */ andi   $t4, $t2, 0xFF7F
/* 08CC */ sb     $t4, 0x0($s1)
/* 08D0 */ lw     $ra, 0x34($sp)
/* 08D4 */ lw     $s0, 0x24($sp)
/* 08D8 */ lw     $s1, 0x28($sp)
/* 08DC */ lw     $s2, 0x2C($sp)
/* 08E0 */ jr     $ra
/* 08E4 */ addiu  $sp, $sp, 0x48

# export 2
glabel MMP_asteroid_re_update
/* 08E8 */ sw     $a0, 0x0($sp)
/* 08EC */ jr     $ra
/* 08F0 */ nop

# export 3
glabel MMP_asteroid_re_print
/* 08F4 */ lui    $gp, 0x0
/* 08F8 */ ori    $gp, $gp, 0x0
/* 08FC */ nop
/* 0900 */ addiu  $sp, $sp, -0x28
/* 0904 */ sw     $ra, 0x24($sp)
/* 0908 */ sw     $gp, 0x20($sp)
/* 090C */ lb     $t6, 0x3F($sp)
/* 0910 */ lw     $t7, 0x38($sp)
/* 0914 */ lui    $at, 0x3F80
/* 0918 */ beql   $t6, $zero, .L93C
/* 091C */ lw     $ra, 0x24($sp)
/* 0920 */ lw     $t9, GOT_objDrawModel($gp)
/* 0924 */ mtc1   $at, $f18
/* 0928 */ sw     $t7, 0x10($sp)
/* 092C */ jalr   $t9
/* 0930 */ swc1   $f18, 0x14($sp)
/* 0934 */ lw     $gp, 0x20($sp)
/* 0938 */ lw     $ra, 0x24($sp)
.L93C:
/* 093C */ addiu  $sp, $sp, 0x28
/* 0940 */ jr     $ra
/* 0944 */ nop

# export 4
glabel MMP_asteroid_re_free
/* 0948 */ lui    $gp, 0x0
/* 094C */ ori    $gp, $gp, 0x0
/* 0950 */ nop
/* 0954 */ addiu  $sp, $sp, -0x20
/* 0958 */ sw     $ra, 0x1C($sp)
/* 095C */ sw     $gp, 0x18($sp)
/* 0960 */ sw     $a1, 0x24($sp)
/* 0964 */ lw     $v0, 0xB8($a0)
/* 0968 */ lhu    $a1, 0x1A($v0)
/* 096C */ beql   $a1, $zero, .L998
/* 0970 */ lw     $ra, 0x1C($sp)
/* 0974 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0978 */ or     $a0, $a1, $zero
/* 097C */ lw     $t6, 0x0($t6)
/* 0980 */ lw     $t7, 0x0($t6)
/* 0984 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 0988 */ jalr   $t9
/* 098C */ nop
/* 0990 */ lw     $gp, 0x18($sp)
/* 0994 */ lw     $ra, 0x1C($sp)
.L998:
/* 0998 */ addiu  $sp, $sp, 0x20
/* 099C */ jr     $ra
/* 09A0 */ nop

# export 5
glabel MMP_asteroid_re_getModelFlags
/* 09A4 */ sw     $a0, 0x0($sp)
/* 09A8 */ or     $v0, $zero, $zero
/* 09AC */ jr     $ra
/* 09B0 */ nop

# export 6
glabel MMP_asteroid_re_getStateSize
/* 09B4 */ sw     $a0, 0x0($sp)
/* 09B8 */ sw     $a1, 0x4($sp)
/* 09BC */ addiu  $v0, $zero, 0x1C
/* 09C0 */ jr     $ra
/* 09C4 */ nop

# Events 0 to 4: stars, light, model and bit 0x87B of the asteroid's fall.
glabel MMP_asteroid_re_seqCallback
/* 09C8 */ lui    $gp, 0x0
/* 09CC */ ori    $gp, $gp, 0x0
/* 09D0 */ nop
/* 09D4 */ addiu  $sp, $sp, -0x50
/* 09D8 */ sw     $s2, 0x2C($sp)
/* 09DC */ sw     $s1, 0x28($sp)
/* 09E0 */ or     $s1, $a2, $zero
/* 09E4 */ or     $s2, $a0, $zero
/* 09E8 */ sw     $ra, 0x4C($sp)
/* 09EC */ sw     $fp, 0x48($sp)
/* 09F0 */ sw     $gp, 0x44($sp)
/* 09F4 */ sw     $s7, 0x40($sp)
/* 09F8 */ sw     $s6, 0x3C($sp)
/* 09FC */ sw     $s5, 0x38($sp)
/* 0A00 */ sw     $s4, 0x34($sp)
/* 0A04 */ sw     $s3, 0x30($sp)
/* 0A08 */ sw     $s0, 0x24($sp)
/* 0A0C */ sdc1   $f20, 0x18($sp)
/* 0A10 */ sw     $a1, 0x54($sp)
/* 0A14 */ sw     $a3, 0x5C($sp)
/* 0A18 */ lbu    $v1, 0x98($s1)
/* 0A1C */ lw     $s0, 0xB8($s2)
/* 0A20 */ sb     $zero, 0x62($s1)
/* 0A24 */ blez   $v1, .LC20
/* 0A28 */ or     $s3, $s1, $zero
/* 0A2C */ lui    $at, 0x4561
/* 0A30 */ mtc1   $at, $f20
/* 0A34 */ addiu  $fp, $zero, 0xF
/* 0A38 */ addiu  $s7, $zero, 0x1
/* 0A3C */ addiu  $s6, $zero, -0xA
/* 0A40 */ addiu  $s5, $zero, -0x23
/* 0A44 */ addiu  $s4, $zero, 0x1
/* 0A48 */ lbu    $t6, 0x8E($s3)
.LA4C:
/* 0A4C */ sltiu  $at, $t6, 0x5
/* 0A50 */ beql   $at, $zero, .LC10
/* 0A54 */ addu   $a0, $v1, $s1
/* 0A58 */ lw     $at, GOT_ro($gp)
/* 0A5C */ sll    $t6, $t6, 2
/* 0A60 */ addu   $at, $at, $t6
/* 0A64 */ lw     $t6, %lo(jtbl_C)($at)
/* 0A68 */ addu   $t6, $t6, $gp
/* 0A6C */ jr     $t6
/* 0A70 */ nop
.LA74:
/* 0A74 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0A78 */ jalr   $t9
/* 0A7C */ nop
/* 0A80 */ lw     $gp, 0x44($sp)
/* 0A84 */ or     $a0, $s2, $zero
/* 0A88 */ or     $a1, $v0, $zero
/* 0A8C */ lw     $t9, GOT_envLightFxStart($gp)
/* 0A90 */ addiu  $a2, $zero, 0x273
/* 0A94 */ or     $a3, $zero, $zero
/* 0A98 */ sw     $zero, 0x10($sp)
/* 0A9C */ jalr   $t9
/* 0AA0 */ sw     $zero, 0x14($sp)
/* 0AA4 */ lw     $gp, 0x44($sp)
/* 0AA8 */ or     $a0, $zero, $zero
/* 0AAC */ lw     $t9, GOT_trackSetStars($gp)
/* 0AB0 */ jalr   $t9
/* 0AB4 */ nop
/* 0AB8 */ lbu    $v1, 0x98($s1)
/* 0ABC */ lw     $gp, 0x44($sp)
/* 0AC0 */ b      .LC10
/* 0AC4 */ addu   $a0, $v1, $s1
.LAC8:
/* 0AC8 */ sb     $fp, 0x0($s0)
/* 0ACC */ sb     $s4, 0x1($s0)
/* 0AD0 */ lw     $t9, GOT_bitTableSet($gp)
/* 0AD4 */ addiu  $a0, $zero, 0x87B
/* 0AD8 */ andi   $a1, $s4, 0xFF
/* 0ADC */ jalr   $t9
/* 0AE0 */ nop
/* 0AE4 */ lw     $gp, 0x44($sp)
/* 0AE8 */ addiu  $t7, $zero, 0xFF
/* 0AEC */ sb     $t7, 0x36($s2)
/* 0AF0 */ lbu    $v1, 0x98($s1)
/* 0AF4 */ b      .LC10
/* 0AF8 */ addu   $a0, $v1, $s1
.LAFC:
/* 0AFC */ lbu    $t8, 0x0($s0)
/* 0B00 */ and    $t9, $t8, $s6
/* 0B04 */ sb     $t9, 0x0($s0)
/* 0B08 */ ori    $t1, $t9, 0x30
/* 0B0C */ sb     $t1, 0x0($s0)
/* 0B10 */ sb     $s7, 0xAD($s2)
/* 0B14 */ lbu    $v1, 0x98($s1)
/* 0B18 */ b      .LC10
/* 0B1C */ addu   $a0, $v1, $s1
.LB20:
/* 0B20 */ lbu    $t2, 0x0($s0)
/* 0B24 */ addiu  $a0, $zero, 0xA
/* 0B28 */ addiu  $a1, $zero, 0x3C
/* 0B2C */ and    $t4, $t2, $s5
/* 0B30 */ sb     $t4, 0x0($s0)
/* 0B34 */ ori    $t5, $t4, 0x50
/* 0B38 */ sb     $t5, 0x0($s0)
/* 0B3C */ lw     $t9, GOT_mathRnd($gp)
/* 0B40 */ jalr   $t9
/* 0B44 */ nop
/* 0B48 */ mtc1   $v0, $f4
/* 0B4C */ lw     $gp, 0x44($sp)
/* 0B50 */ sb     $s4, 0x1($s0)
/* 0B54 */ cvt.s.w $f6, $f4
/* 0B58 */ addiu  $a0, $zero, 0x87B
/* 0B5C */ andi   $a1, $s4, 0xFF
/* 0B60 */ swc1   $f6, 0x8($s0)
/* 0B64 */ lw     $t9, GOT_bitTableSet($gp)
/* 0B68 */ jalr   $t9
/* 0B6C */ nop
/* 0B70 */ lw     $gp, 0x44($sp)
/* 0B74 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0B78 */ jalr   $t9
/* 0B7C */ nop
/* 0B80 */ lw     $gp, 0x44($sp)
/* 0B84 */ or     $a0, $s2, $zero
/* 0B88 */ or     $a1, $v0, $zero
/* 0B8C */ lw     $t9, GOT_envLightFxStart($gp)
/* 0B90 */ addiu  $a2, $zero, 0x274
/* 0B94 */ or     $a3, $zero, $zero
/* 0B98 */ sw     $zero, 0x10($sp)
/* 0B9C */ jalr   $t9
/* 0BA0 */ sw     $zero, 0x14($sp)
/* 0BA4 */ lbu    $v1, 0x98($s1)
/* 0BA8 */ lw     $gp, 0x44($sp)
/* 0BAC */ b      .LC10
/* 0BB0 */ addu   $a0, $v1, $s1
.LBB4:
/* 0BB4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0BB8 */ jalr   $t9
/* 0BBC */ nop
/* 0BC0 */ lw     $gp, 0x44($sp)
/* 0BC4 */ or     $a0, $s2, $zero
/* 0BC8 */ or     $a1, $v0, $zero
/* 0BCC */ lw     $t9, GOT_envLightFxStart($gp)
/* 0BD0 */ addiu  $a2, $zero, 0x1DC
/* 0BD4 */ or     $a3, $zero, $zero
/* 0BD8 */ sw     $zero, 0x10($sp)
/* 0BDC */ jalr   $t9
/* 0BE0 */ sw     $zero, 0x14($sp)
/* 0BE4 */ lw     $gp, 0x44($sp)
/* 0BE8 */ swc1   $f20, 0x4($s0)
/* 0BEC */ or     $a0, $s7, $zero
/* 0BF0 */ lw     $t9, GOT_trackSetStars($gp)
/* 0BF4 */ jalr   $t9
/* 0BF8 */ nop
/* 0BFC */ lbu    $v1, 0x98($s1)
/* 0C00 */ lw     $gp, 0x44($sp)
/* 0C04 */ b      .LC10
/* 0C08 */ addu   $a0, $v1, $s1
/* 0C0C */ addu   $a0, $v1, $s1
.LC10:
/* 0C10 */ addiu  $s3, $s3, 0x1
/* 0C14 */ sltu   $at, $s3, $a0
/* 0C18 */ bnel   $at, $zero, .LA4C
/* 0C1C */ lbu    $t6, 0x8E($s3)
.LC20:
/* 0C20 */ lbu    $t6, 0x0($s0)
/* 0C24 */ or     $a0, $s2, $zero
/* 0C28 */ ori    $t7, $t6, 0x80
/* 0C2C */ sb     $t7, 0x0($s0)
/* 0C30 */ lw     $t9, GOT_MMP_asteroid_re_control($gp)
/* 0C34 */ jalr   $t9
/* 0C38 */ nop
/* 0C3C */ lw     $gp, 0x44($sp)
/* 0C40 */ or     $v0, $zero, $zero
/* 0C44 */ lw     $ra, 0x4C($sp)
/* 0C48 */ ldc1   $f20, 0x18($sp)
/* 0C4C */ lw     $s0, 0x24($sp)
/* 0C50 */ lw     $s1, 0x28($sp)
/* 0C54 */ lw     $s2, 0x2C($sp)
/* 0C58 */ lw     $s3, 0x30($sp)
/* 0C5C */ lw     $s4, 0x34($sp)
/* 0C60 */ lw     $s5, 0x38($sp)
/* 0C64 */ lw     $s6, 0x3C($sp)
/* 0C68 */ lw     $s7, 0x40($sp)
/* 0C6C */ lw     $fp, 0x48($sp)
/* 0C70 */ jr     $ra
/* 0C74 */ addiu  $sp, $sp, 0x50
/* 0C78 */ nop
/* 0C7C */ nop

dll_rodata
ro_0:
    .word 0x3DCCCCCD  # 0.1f
ro_4:
    .word 0x3CF5C28F  # 0.03f
ro_8:
    .word 0x3D50E560  # 0.051f
jtbl_C:
    .gpword .LA74
    .gpword .LAC8
    .gpword .LAFC
    .gpword .LB20
    .gpword .LBB4

dll_bss
bss_0: .space 0x8
bss_8: .space 0x8
bss_10: .space 0x4
bss_14: .space 0x4
bss_18: .space 0x4
bss_1C: .space 0x4
