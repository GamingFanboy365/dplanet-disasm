# DLL 505 (id 0x8128): SHspore (objects: SHspore)
# text 0xC20, rodata 0x20, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   SHspore_ctor
dll_dtor   SHspore_dtor
dll_export SHspore_setup  # 0
dll_export SHspore_control  # 1
dll_export SHspore_update  # 2
dll_export SHspore_print  # 3
dll_export SHspore_free  # 4
dll_export SHspore_getModelFlags  # 5
dll_export SHspore_getStateSize  # 6
dll_header_end

dll_got
got_import func_800267A4, 0x10
got_import mathRnd, 0x14
got_import gDLL_objcollide, 0x18
got_import gDLL_partfx, 0x1C
got_import D_8008C958, 0x20
got_import D_8008C950, 0x24
got_import objDelete, 0x28
got_import objHitsOn, 0x2C
got_import objMove, 0x30
got_import objSetAttack, 0x34
got_import objGetPlayer, 0x38
got_import bitTableIncrement, 0x3C
got_import gDLL_amsfx, 0x40
got_import gDLL_expgfx, 0x44
got_import sinCosF_A, 0x48
got_import sinCosF_B, 0x4C
dll_gp_relocs
    .word SHspore_setup
    .word SHspore_control
    .word SHspore_updateDrift
    .word SHspore_startGust
    .word SHspore_free
dll_data_relocs
dll_got_end

dll_text

glabel SHspore_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SHspore_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SHspore_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x40
/* 0028 */ sw     $s1, 0x24($sp)
/* 002C */ or     $s1, $a0, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $s0, 0x20($sp)
/* 003C */ sw     $a1, 0x44($sp)
/* 0040 */ sw     $a2, 0x48($sp)
/* 0044 */ lw     $at, GOT_ro($gp)
/* 0048 */ lw     $s0, 0xB8($s1)
/* 004C */ addiu  $t6, $zero, 0x5
/* 0050 */ lwc1   $f4, %lo(ro_0)($at)
/* 0054 */ sb     $t6, 0x37($sp)
/* 0058 */ lui    $at, 0x4040
/* 005C */ swc1   $f4, 0x260($s0)
/* 0060 */ lhu    $t7, 0xB0($s1)
/* 0064 */ mtc1   $at, $f6
/* 0068 */ or     $a0, $s1, $zero
/* 006C */ ori    $t8, $t7, 0x6000
/* 0070 */ sh     $t8, 0xB0($s1)
/* 0074 */ swc1   $f6, 0x28($s1)
/* 0078 */ lw     $t9, GOT_func_800267A4($gp)
/* 007C */ jalr   $t9
/* 0080 */ nop
/* 0084 */ lw     $gp, 0x28($sp)
/* 0088 */ or     $a0, $zero, $zero
/* 008C */ ori    $a1, $zero, 0xFFFF
/* 0090 */ lw     $t9, GOT_mathRnd($gp)
/* 0094 */ jalr   $t9
/* 0098 */ nop
/* 009C */ lw     $gp, 0x28($sp)
/* 00A0 */ sh     $v0, 0x298($s0)
/* 00A4 */ or     $a0, $zero, $zero
/* 00A8 */ lw     $t9, GOT_mathRnd($gp)
/* 00AC */ addiu  $a1, $zero, 0x3E8
/* 00B0 */ jalr   $t9
/* 00B4 */ nop
/* 00B8 */ mtc1   $v0, $f8
/* 00BC */ lui    $at, 0x447A
/* 00C0 */ mtc1   $at, $f16
/* 00C4 */ cvt.s.w $f10, $f8
/* 00C8 */ lw     $gp, 0x28($sp)
/* 00CC */ lui    $a2, 0x4
/* 00D0 */ ori    $a2, $a2, 0x2
/* 00D4 */ lw     $t9, GOT_gDLL_objcollide($gp)
/* 00D8 */ or     $a0, $s0, $zero
/* 00DC */ div.s  $f18, $f10, $f16
/* 00E0 */ or     $a1, $zero, $zero
/* 00E4 */ addiu  $a3, $zero, 0x1
/* 00E8 */ swc1   $f18, 0x26C($s0)
/* 00EC */ lw     $t9, 0x0($t9)
/* 00F0 */ lw     $t0, 0x0($t9)
/* 00F4 */ lw     $t9, 0x4($t0)  # gDLL_objcollide[0]
/* 00F8 */ jalr   $t9
/* 00FC */ nop
/* 0100 */ lw     $gp, 0x28($sp)
/* 0104 */ addiu  $t1, $sp, 0x37
/* 0108 */ sw     $t1, 0x10($sp)
/* 010C */ lw     $t2, GOT_gDLL_objcollide($gp)
/* 0110 */ lw     $a2, GOT_data($gp)
/* 0114 */ lw     $a3, GOT_data($gp)
/* 0118 */ lw     $t2, 0x0($t2)
/* 011C */ or     $a0, $s0, $zero
/* 0120 */ addiu  $a1, $zero, 0x1
/* 0124 */ lw     $t3, 0x0($t2)
/* 0128 */ addiu  $a2, $a2, %lo(data_0)
/* 012C */ addiu  $a3, $a3, %lo(data_C)
/* 0130 */ lw     $t9, 0xC($t3)  # gDLL_objcollide[2]
/* 0134 */ jalr   $t9
/* 0138 */ nop
/* 013C */ lw     $gp, 0x28($sp)
/* 0140 */ addiu  $t4, $zero, -0x1
/* 0144 */ sw     $t4, 0x10($sp)
/* 0148 */ lw     $t5, GOT_gDLL_partfx($gp)
/* 014C */ sw     $zero, 0x14($sp)
/* 0150 */ or     $a0, $s1, $zero
/* 0154 */ lw     $t5, 0x0($t5)
/* 0158 */ addiu  $a1, $zero, 0x3F1
/* 015C */ or     $a2, $zero, $zero
/* 0160 */ lw     $t6, 0x0($t5)
/* 0164 */ addiu  $a3, $zero, 0x4
/* 0168 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 016C */ jalr   $t9
/* 0170 */ nop
/* 0174 */ lw     $gp, 0x28($sp)
/* 0178 */ lw     $ra, 0x2C($sp)
/* 017C */ lw     $s0, 0x20($sp)
/* 0180 */ lw     $s1, 0x24($sp)
/* 0184 */ jr     $ra
/* 0188 */ addiu  $sp, $sp, 0x40

# export 1
glabel SHspore_control
/* 018C */ lui    $gp, 0x0
/* 0190 */ ori    $gp, $gp, 0x0
/* 0194 */ nop
/* 0198 */ addiu  $sp, $sp, -0x58
/* 019C */ sw     $s2, 0x30($sp)
/* 01A0 */ mtc1   $zero, $f12
/* 01A4 */ or     $s2, $a0, $zero
/* 01A8 */ sw     $ra, 0x3C($sp)
/* 01AC */ sw     $gp, 0x38($sp)
/* 01B0 */ sw     $s3, 0x34($sp)
/* 01B4 */ sw     $s1, 0x2C($sp)
/* 01B8 */ sw     $s0, 0x28($sp)
/* 01BC */ lw     $s3, 0xB8($s2)
/* 01C0 */ lwc1   $f4, 0x290($s3)
/* 01C4 */ c.eq.s $f12, $f4
/* 01C8 */ nop
/* 01CC */ bc1t   .L22C
/* 01D0 */ nop
/* 01D4 */ lw     $t7, GOT_D_8008C950($gp)
/* 01D8 */ lh     $t6, 0x0($s2)
/* 01DC */ lw     $s1, GOT_D_8008C958($gp)
/* 01E0 */ lbu    $t7, 0x0($t7)
/* 01E4 */ sll    $t8, $t7, 6
/* 01E8 */ addu   $t9, $t6, $t8
/* 01EC */ sh     $t9, 0x0($s2)
/* 01F0 */ lwc1   $f6, 0x290($s3)
/* 01F4 */ lwc1   $f8, 0x0($s1)
/* 01F8 */ sub.s  $f10, $f6, $f8
/* 01FC */ swc1   $f10, 0x290($s3)
/* 0200 */ lwc1   $f16, 0x290($s3)
/* 0204 */ c.le.s $f16, $f12
/* 0208 */ nop
/* 020C */ bc1fl  .L738
/* 0210 */ lw     $ra, 0x3C($sp)
/* 0214 */ lw     $t9, GOT_objDelete($gp)
/* 0218 */ or     $a0, $s2, $zero
/* 021C */ jalr   $t9
/* 0220 */ nop
/* 0224 */ b      .L734
/* 0228 */ lw     $gp, 0x38($sp)
.L22C:
/* 022C */ lw     $s1, GOT_D_8008C958($gp)
/* 0230 */ lwc1   $f18, 0x270($s3)
/* 0234 */ lwc1   $f4, 0x0($s1)
/* 0238 */ sub.s  $f6, $f18, $f4
/* 023C */ swc1   $f6, 0x270($s3)
/* 0240 */ lwc1   $f8, 0x270($s3)
/* 0244 */ c.lt.s $f8, $f12
/* 0248 */ nop
/* 024C */ bc1fl  .L25C
/* 0250 */ lwc1   $f10, 0x28C($s3)
/* 0254 */ swc1   $f12, 0x270($s3)
/* 0258 */ lwc1   $f10, 0x28C($s3)
.L25C:
/* 025C */ lwc1   $f16, 0x0($s1)
/* 0260 */ sub.s  $f18, $f10, $f16
/* 0264 */ swc1   $f18, 0x28C($s3)
/* 0268 */ lwc1   $f4, 0x28C($s3)
/* 026C */ c.lt.s $f4, $f12
/* 0270 */ mtc1   $zero, $f4
/* 0274 */ bc1f   .L280
/* 0278 */ nop
/* 027C */ swc1   $f12, 0x28C($s3)
.L280:
/* 0280 */ lw     $at, GOT_ro($gp)
/* 0284 */ lwc1   $f8, 0x0($s1)
/* 0288 */ lwc1   $f16, 0x28($s2)
/* 028C */ lwc1   $f2, %lo(ro_4)($at)
/* 0290 */ lw     $at, GOT_ro($gp)
/* 0294 */ lwc1   $f6, %lo(ro_8)($at)
/* 0298 */ mul.s  $f10, $f6, $f8
/* 029C */ add.s  $f18, $f16, $f10
/* 02A0 */ swc1   $f18, 0x28($s2)
/* 02A4 */ lwc1   $f0, 0x28($s2)
/* 02A8 */ c.lt.s $f0, $f2
/* 02AC */ nop
/* 02B0 */ bc1fl  .L2C4
/* 02B4 */ c.lt.s $f4, $f0
/* 02B8 */ swc1   $f2, 0x28($s2)
/* 02BC */ lwc1   $f0, 0x28($s2)
/* 02C0 */ c.lt.s $f4, $f0
.L2C4:
/* 02C4 */ nop
/* 02C8 */ bc1fl  .L2E8
/* 02CC */ c.lt.s $f0, $f12
/* 02D0 */ lw     $at, GOT_ro($gp)
/* 02D4 */ lwc1   $f6, %lo(ro_C)($at)
/* 02D8 */ mul.s  $f8, $f0, $f6
/* 02DC */ swc1   $f8, 0x28($s2)
/* 02E0 */ lwc1   $f0, 0x28($s2)
/* 02E4 */ c.lt.s $f0, $f12
.L2E8:
/* 02E8 */ nop
/* 02EC */ bc1f   .L308
/* 02F0 */ nop
/* 02F4 */ lw     $t9, GOT_objHitsOn($gp)
/* 02F8 */ or     $a0, $s2, $zero
/* 02FC */ jalr   $t9
/* 0300 */ nop
/* 0304 */ lw     $gp, 0x38($sp)
.L308:
/* 0308 */ lw     $t9, GOT_text($gp)
/* 030C */ or     $a0, $s2, $zero
/* 0310 */ or     $a1, $s3, $zero
/* 0314 */ addiu  $t9, $t9, %lo(SHspore_updateDrift)
/* 0318 */ jalr   $t9
/* 031C */ nop
/* 0320 */ lw     $gp, 0x38($sp)
/* 0324 */ or     $a0, $zero, $zero
/* 0328 */ addiu  $a1, $zero, 0x64
/* 032C */ lw     $t9, GOT_mathRnd($gp)
/* 0330 */ jalr   $t9
/* 0334 */ nop
/* 0338 */ mtc1   $zero, $f12
/* 033C */ slti   $at, $v0, 0x5
/* 0340 */ beqz   $at, .L37C
/* 0344 */ lw     $gp, 0x38($sp)
/* 0348 */ lwc1   $f16, 0x270($s3)
/* 034C */ c.le.s $f16, $f12
/* 0350 */ nop
/* 0354 */ bc1fl  .L380
/* 0358 */ lwc1   $f10, 0x284($s3)
/* 035C */ lw     $t9, GOT_text($gp)
/* 0360 */ or     $a0, $s2, $zero
/* 0364 */ or     $a1, $s3, $zero
/* 0368 */ addiu  $t9, $t9, %lo(SHspore_startGust)
/* 036C */ jalr   $t9
/* 0370 */ nop
/* 0374 */ mtc1   $zero, $f12
/* 0378 */ lw     $gp, 0x38($sp)
.L37C:
/* 037C */ lwc1   $f10, 0x284($s3)
.L380:
/* 0380 */ lwc1   $f18, 0x0($s1)
/* 0384 */ sub.s  $f4, $f10, $f18
/* 0388 */ swc1   $f4, 0x284($s3)
/* 038C */ lwc1   $f6, 0x284($s3)
/* 0390 */ c.le.s $f6, $f12
/* 0394 */ nop
/* 0398 */ bc1fl  .L3D4
/* 039C */ lwc1   $f0, 0x268($s3)
/* 03A0 */ lw     $at, GOT_ro($gp)
/* 03A4 */ lwc1   $f8, 0x27C($s3)
/* 03A8 */ lwc1   $f18, 0x280($s3)
/* 03AC */ lwc1   $f16, %lo(ro_10)($at)
/* 03B0 */ lw     $at, GOT_ro($gp)
/* 03B4 */ mul.s  $f10, $f8, $f16
/* 03B8 */ swc1   $f10, 0x27C($s3)
/* 03BC */ lwc1   $f4, %lo(ro_14)($at)
/* 03C0 */ swc1   $f12, 0x284($s3)
/* 03C4 */ mul.s  $f6, $f18, $f4
/* 03C8 */ b      .L3FC
/* 03CC */ swc1   $f6, 0x280($s3)
/* 03D0 */ lwc1   $f0, 0x268($s3)
.L3D4:
/* 03D4 */ lwc1   $f8, 0x288($s3)
/* 03D8 */ lw     $at, GOT_ro($gp)
/* 03DC */ lwc1   $f18, 0x0($s1)
/* 03E0 */ sub.s  $f2, $f8, $f0
/* 03E4 */ lwc1   $f16, %lo(ro_18)($at)
/* 03E8 */ mul.s  $f10, $f2, $f16
/* 03EC */ nop
/* 03F0 */ mul.s  $f4, $f10, $f18
/* 03F4 */ add.s  $f6, $f0, $f4
/* 03F8 */ swc1   $f6, 0x268($s3)
.L3FC:
/* 03FC */ lwc1   $f8, 0x27C($s3)
/* 0400 */ lwc1   $f16, 0x268($s3)
/* 0404 */ lwc1   $f18, 0x274($s3)
/* 0408 */ or     $a0, $s2, $zero
/* 040C */ mul.s  $f10, $f8, $f16
/* 0410 */ add.s  $f4, $f18, $f10
/* 0414 */ swc1   $f4, 0x24($s2)
/* 0418 */ lwc1   $f8, 0x268($s3)
/* 041C */ lwc1   $f6, 0x280($s3)
/* 0420 */ lwc1   $f18, 0x278($s3)
/* 0424 */ lwc1   $f4, 0x24($s2)
/* 0428 */ mul.s  $f16, $f6, $f8
/* 042C */ lwc1   $f8, 0x28($s2)
/* 0430 */ add.s  $f10, $f18, $f16
/* 0434 */ swc1   $f10, 0x2C($s2)
/* 0438 */ lwc1   $f0, 0x0($s1)
/* 043C */ lwc1   $f16, 0x2C($s2)
/* 0440 */ lw     $t9, GOT_objMove($gp)
/* 0444 */ mul.s  $f6, $f4, $f0
/* 0448 */ nop
/* 044C */ mul.s  $f18, $f8, $f0
/* 0450 */ nop
/* 0454 */ mul.s  $f10, $f16, $f0
/* 0458 */ mfc1   $a1, $f6
/* 045C */ mfc1   $a2, $f18
/* 0460 */ mfc1   $a3, $f10
/* 0464 */ jalr   $t9
/* 0468 */ nop
/* 046C */ lw     $gp, 0x38($sp)
/* 0470 */ or     $a0, $s2, $zero
/* 0474 */ or     $a1, $s3, $zero
/* 0478 */ lw     $s0, GOT_gDLL_objcollide($gp)
/* 047C */ lw     $a2, 0x0($s1)
/* 0480 */ lw     $t0, 0x0($s0)
/* 0484 */ lw     $t1, 0x0($t0)
/* 0488 */ lw     $t9, 0x10($t1)  # gDLL_objcollide[3]
/* 048C */ jalr   $t9
/* 0490 */ nop
/* 0494 */ lw     $t2, 0x0($s0)
/* 0498 */ lw     $gp, 0x38($sp)
/* 049C */ or     $a0, $s2, $zero
/* 04A0 */ lw     $t3, 0x0($t2)
/* 04A4 */ or     $a1, $s3, $zero
/* 04A8 */ lw     $t9, 0x14($t3)  # gDLL_objcollide[4]
/* 04AC */ jalr   $t9
/* 04B0 */ nop
/* 04B4 */ lw     $t4, 0x0($s0)
/* 04B8 */ lw     $gp, 0x38($sp)
/* 04BC */ or     $a0, $s2, $zero
/* 04C0 */ lw     $t5, 0x0($t4)
/* 04C4 */ or     $a1, $s3, $zero
/* 04C8 */ lw     $a2, 0x0($s1)
/* 04CC */ lw     $t9, 0x18($t5)  # gDLL_objcollide[5]
/* 04D0 */ jalr   $t9
/* 04D4 */ nop
/* 04D8 */ lw     $gp, 0x38($sp)
/* 04DC */ or     $a0, $s2, $zero
/* 04E0 */ addiu  $a1, $zero, 0xA
/* 04E4 */ lw     $t9, GOT_objSetAttack($gp)
/* 04E8 */ or     $a2, $zero, $zero
/* 04EC */ or     $a3, $zero, $zero
/* 04F0 */ jalr   $t9
/* 04F4 */ nop
/* 04F8 */ lw     $t7, 0x54($s2)
/* 04FC */ mtc1   $zero, $f12
/* 0500 */ lw     $gp, 0x38($sp)
/* 0504 */ lw     $s0, 0x48($t7)
/* 0508 */ beql   $s0, $zero, .L638
/* 050C */ lwc1   $f6, 0x260($s3)
/* 0510 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0514 */ addiu  $t6, $zero, 0x14
/* 0518 */ sw     $t6, 0x44($sp)
/* 051C */ jalr   $t9
/* 0520 */ nop
/* 0524 */ bne    $v0, $s0, .L544
/* 0528 */ lw     $gp, 0x38($sp)
/* 052C */ lw     $t9, GOT_bitTableIncrement($gp)
/* 0530 */ addiu  $a0, $zero, 0x66C
/* 0534 */ jalr   $t9
/* 0538 */ nop
/* 053C */ lw     $gp, 0x38($sp)
/* 0540 */ sw     $zero, 0x44($sp)
.L544:
/* 0544 */ lh     $t8, 0x46($s0)
/* 0548 */ addiu  $at, $zero, 0x36D
/* 054C */ beql   $t8, $at, .L738
/* 0550 */ lw     $ra, 0x3C($sp)
/* 0554 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0558 */ sw     $zero, 0x10($sp)
/* 055C */ sw     $zero, 0x14($sp)
/* 0560 */ lw     $t0, 0x0($t0)
/* 0564 */ sw     $zero, 0x18($sp)
/* 0568 */ or     $a0, $s2, $zero
/* 056C */ lw     $t1, 0x0($t0)
/* 0570 */ addiu  $a1, $zero, 0xB31
/* 0574 */ addiu  $a2, $zero, 0x7F
/* 0578 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 057C */ or     $a3, $zero, $zero
/* 0580 */ jalr   $t9
/* 0584 */ nop
/* 0588 */ lw     $gp, 0x38($sp)
/* 058C */ or     $a0, $s2, $zero
/* 0590 */ lw     $t2, GOT_gDLL_expgfx($gp)
/* 0594 */ lw     $t2, 0x0($t2)
/* 0598 */ lw     $t3, 0x0($t2)
/* 059C */ lw     $t9, 0x14($t3)  # gDLL_expgfx[4]
/* 05A0 */ jalr   $t9
/* 05A4 */ nop
/* 05A8 */ lw     $t4, 0x44($sp)
/* 05AC */ lw     $gp, 0x38($sp)
/* 05B0 */ or     $s0, $zero, $zero
/* 05B4 */ blezl  $t4, .L608
/* 05B8 */ lui    $at, 0x4348
/* 05BC */ lw     $s1, GOT_gDLL_partfx($gp)
/* 05C0 */ lw     $t7, 0x0($s1)
.L5C4:
/* 05C4 */ addiu  $t5, $zero, -0x1
/* 05C8 */ sw     $t5, 0x10($sp)
/* 05CC */ sw     $zero, 0x14($sp)
/* 05D0 */ lw     $t6, 0x0($t7)
/* 05D4 */ or     $a0, $s2, $zero
/* 05D8 */ addiu  $a1, $zero, 0x3F3
/* 05DC */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 05E0 */ or     $a2, $zero, $zero
/* 05E4 */ addiu  $a3, $zero, 0x4
/* 05E8 */ jalr   $t9
/* 05EC */ nop
/* 05F0 */ lw     $t8, 0x44($sp)
/* 05F4 */ addiu  $s0, $s0, 0x1
/* 05F8 */ lw     $gp, 0x38($sp)
/* 05FC */ bnel   $s0, $t8, .L5C4
/* 0600 */ lw     $t7, 0x0($s1)
/* 0604 */ lui    $at, 0x4348
.L608:
/* 0608 */ mtc1   $at, $f4
/* 060C */ or     $a0, $s2, $zero
/* 0610 */ swc1   $f4, 0x290($s3)
/* 0614 */ lh     $t0, 0x6($s2)
/* 0618 */ ori    $t1, $t0, 0x4000
/* 061C */ sh     $t1, 0x6($s2)
/* 0620 */ lw     $t9, GOT_func_800267A4($gp)
/* 0624 */ jalr   $t9
/* 0628 */ nop
/* 062C */ b      .L734
/* 0630 */ lw     $gp, 0x38($sp)
/* 0634 */ lwc1   $f6, 0x260($s3)
.L638:
/* 0638 */ lwc1   $f8, 0x0($s1)
/* 063C */ sub.s  $f18, $f6, $f8
/* 0640 */ swc1   $f18, 0x260($s3)
/* 0644 */ lwc1   $f16, 0x260($s3)
/* 0648 */ c.le.s $f16, $f12
/* 064C */ nop
/* 0650 */ bc1t   .L668
/* 0654 */ nop
/* 0658 */ lb     $t2, 0x25C($s3)
/* 065C */ andi   $t3, $t2, 0x11
/* 0660 */ beql   $t3, $zero, .L738
/* 0664 */ lw     $ra, 0x3C($sp)
.L668:
/* 0668 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 066C */ sw     $zero, 0x10($sp)
/* 0670 */ sw     $zero, 0x14($sp)
/* 0674 */ lw     $t4, 0x0($t4)
/* 0678 */ sw     $zero, 0x18($sp)
/* 067C */ or     $a0, $s2, $zero
/* 0680 */ lw     $t5, 0x0($t4)
/* 0684 */ addiu  $a1, $zero, 0x8A2
/* 0688 */ addiu  $a2, $zero, 0x7F
/* 068C */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 0690 */ or     $a3, $zero, $zero
/* 0694 */ jalr   $t9
/* 0698 */ nop
/* 069C */ lw     $gp, 0x38($sp)
/* 06A0 */ or     $a0, $s2, $zero
/* 06A4 */ lw     $t7, GOT_gDLL_expgfx($gp)
/* 06A8 */ lw     $t7, 0x0($t7)
/* 06AC */ lw     $t6, 0x0($t7)
/* 06B0 */ lw     $t9, 0x14($t6)  # gDLL_expgfx[4]
/* 06B4 */ jalr   $t9
/* 06B8 */ nop
/* 06BC */ lw     $gp, 0x38($sp)
/* 06C0 */ or     $s0, $zero, $zero
/* 06C4 */ lw     $s1, GOT_gDLL_partfx($gp)
.L6C8:
/* 06C8 */ lw     $t0, 0x0($s1)
/* 06CC */ addiu  $t8, $zero, -0x1
/* 06D0 */ sw     $t8, 0x10($sp)
/* 06D4 */ sw     $zero, 0x14($sp)
/* 06D8 */ lw     $t1, 0x0($t0)
/* 06DC */ or     $a0, $s2, $zero
/* 06E0 */ addiu  $a1, $zero, 0x3F3
/* 06E4 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 06E8 */ or     $a2, $zero, $zero
/* 06EC */ addiu  $a3, $zero, 0x4
/* 06F0 */ jalr   $t9
/* 06F4 */ nop
/* 06F8 */ addiu  $s0, $s0, 0x1
/* 06FC */ addiu  $at, $zero, 0x14
/* 0700 */ bne    $s0, $at, .L6C8
/* 0704 */ lw     $gp, 0x38($sp)
/* 0708 */ lui    $at, 0x4348
/* 070C */ mtc1   $at, $f10
/* 0710 */ or     $a0, $s2, $zero
/* 0714 */ swc1   $f10, 0x290($s3)
/* 0718 */ lh     $t2, 0x6($s2)
/* 071C */ ori    $t3, $t2, 0x4000
/* 0720 */ sh     $t3, 0x6($s2)
/* 0724 */ lw     $t9, GOT_func_800267A4($gp)
/* 0728 */ jalr   $t9
/* 072C */ nop
/* 0730 */ lw     $gp, 0x38($sp)
.L734:
/* 0734 */ lw     $ra, 0x3C($sp)
.L738:
/* 0738 */ lw     $s0, 0x28($sp)
/* 073C */ lw     $s1, 0x2C($sp)
/* 0740 */ lw     $s2, 0x30($sp)
/* 0744 */ lw     $s3, 0x34($sp)
/* 0748 */ jr     $ra
/* 074C */ addiu  $sp, $sp, 0x58

# Random heading inside the allowed angle and speed 0.5 to 1.0, reached slowly.
glabel SHspore_updateDrift
/* 0750 */ lui    $gp, 0x0
/* 0754 */ ori    $gp, $gp, 0x0
/* 0758 */ nop
/* 075C */ addiu  $sp, $sp, -0x30
/* 0760 */ sw     $s0, 0x14($sp)
/* 0764 */ or     $s0, $a1, $zero
/* 0768 */ sw     $ra, 0x1C($sp)
/* 076C */ sw     $gp, 0x18($sp)
/* 0770 */ or     $a2, $a0, $zero
/* 0774 */ lw     $v0, 0x4C($a2)
/* 0778 */ lw     $t9, GOT_mathRnd($gp)
/* 077C */ or     $a0, $zero, $zero
/* 0780 */ lh     $t6, 0x1C($v0)
/* 0784 */ addiu  $a1, $zero, 0x64
/* 0788 */ sw     $v0, 0x28($sp)
/* 078C */ jalr   $t9
/* 0790 */ sw     $t6, 0x20($sp)
/* 0794 */ slti   $at, $v0, 0xA
/* 0798 */ beqz   $at, .L884
/* 079C */ lw     $gp, 0x18($sp)
/* 07A0 */ mtc1   $zero, $f4
/* 07A4 */ lwc1   $f6, 0x28C($s0)
/* 07A8 */ c.le.s $f6, $f4
/* 07AC */ nop
/* 07B0 */ bc1f   .L884
/* 07B4 */ nop
/* 07B8 */ lw     $t9, GOT_mathRnd($gp)
/* 07BC */ addiu  $a0, $zero, 0x7D0
/* 07C0 */ addiu  $a1, $zero, 0xFA0
/* 07C4 */ jalr   $t9
/* 07C8 */ nop
/* 07CC */ lw     $gp, 0x18($sp)
/* 07D0 */ sh     $v0, 0x298($s0)
/* 07D4 */ or     $a0, $zero, $zero
/* 07D8 */ lw     $t9, GOT_mathRnd($gp)
/* 07DC */ addiu  $a1, $zero, 0x1
/* 07E0 */ jalr   $t9
/* 07E4 */ nop
/* 07E8 */ beqz   $v0, .L7FC
/* 07EC */ lw     $gp, 0x18($sp)
/* 07F0 */ lh     $t7, 0x298($s0)
/* 07F4 */ negu   $t8, $t7
/* 07F8 */ sh     $t8, 0x298($s0)
.L7FC:
/* 07FC */ lh     $t9, 0x298($s0)
/* 0800 */ lh     $t0, 0x294($s0)
/* 0804 */ lw     $a0, 0x20($sp)
/* 0808 */ ori    $at, $zero, 0x8001
/* 080C */ addu   $t1, $t9, $t0
/* 0810 */ sh     $t1, 0x298($s0)
/* 0814 */ lh     $t2, 0x298($s0)
/* 0818 */ andi   $t3, $a0, 0xFFFF
/* 081C */ lw     $a1, 0x28($sp)
/* 0820 */ subu   $v0, $t2, $t3
/* 0824 */ slt    $at, $v0, $at
/* 0828 */ bnez   $at, .L838
/* 082C */ lui    $at, 0xFFFF
/* 0830 */ ori    $at, $at, 0x1
/* 0834 */ addu   $v0, $v0, $at
.L838:
/* 0838 */ slti   $at, $v0, -0x8000
/* 083C */ beqz   $at, .L848
/* 0840 */ ori    $at, $zero, 0xFFFF
/* 0844 */ addu   $v0, $v0, $at
.L848:
/* 0848 */ lh     $v1, 0x1A($a1)
/* 084C */ slt    $at, $v1, $v0
/* 0850 */ beqz   $at, .L860
/* 0854 */ addu   $t4, $v1, $a0
/* 0858 */ sh     $t4, 0x298($s0)
/* 085C */ lh     $v1, 0x1A($a1)
.L860:
/* 0860 */ negu   $t5, $v1
/* 0864 */ slt    $at, $v0, $t5
/* 0868 */ beqz   $at, .L874
/* 086C */ subu   $t6, $a0, $v1
/* 0870 */ sh     $t6, 0x298($s0)
.L874:
/* 0874 */ lui    $at, 0x4316
/* 0878 */ mtc1   $at, $f8
/* 087C */ nop
/* 0880 */ swc1   $f8, 0x28C($s0)
.L884:
/* 0884 */ lw     $t9, GOT_mathRnd($gp)
/* 0888 */ or     $a0, $zero, $zero
/* 088C */ addiu  $a1, $zero, 0x64
/* 0890 */ jalr   $t9
/* 0894 */ nop
/* 0898 */ slti   $at, $v0, 0xA
/* 089C */ beqz   $at, .L930
/* 08A0 */ lw     $gp, 0x18($sp)
/* 08A4 */ mtc1   $zero, $f10
/* 08A8 */ lwc1   $f16, 0x28C($s0)
/* 08AC */ c.le.s $f16, $f10
/* 08B0 */ nop
/* 08B4 */ bc1fl  .L934
/* 08B8 */ lh     $v1, 0x294($s0)
/* 08BC */ lw     $t9, GOT_mathRnd($gp)
/* 08C0 */ addiu  $a0, $zero, -0xC8
/* 08C4 */ addiu  $a1, $zero, 0xC8
/* 08C8 */ jalr   $t9
/* 08CC */ nop
/* 08D0 */ mtc1   $v0, $f18
/* 08D4 */ lui    $at, 0x3F00
/* 08D8 */ mtc1   $at, $f2
/* 08DC */ cvt.s.w $f4, $f18
/* 08E0 */ lui    $at, 0x447A
/* 08E4 */ mtc1   $at, $f6
/* 08E8 */ lwc1   $f10, 0x264($s0)
/* 08EC */ lw     $gp, 0x18($sp)
/* 08F0 */ lui    $at, 0x3F80
/* 08F4 */ div.s  $f8, $f4, $f6
/* 08F8 */ add.s  $f0, $f8, $f10
/* 08FC */ c.lt.s $f0, $f2
/* 0900 */ swc1   $f0, 0x26C($s0)
/* 0904 */ bc1fl  .L918
/* 0908 */ mtc1   $at, $f0
/* 090C */ b      .L930
/* 0910 */ swc1   $f2, 0x26C($s0)
/* 0914 */ mtc1   $at, $f0
.L918:
/* 0918 */ lwc1   $f16, 0x26C($s0)
/* 091C */ c.lt.s $f0, $f16
/* 0920 */ nop
/* 0924 */ bc1fl  .L934
/* 0928 */ lh     $v1, 0x294($s0)
/* 092C */ swc1   $f0, 0x26C($s0)
.L930:
/* 0930 */ lh     $v1, 0x294($s0)
.L934:
/* 0934 */ lh     $t7, 0x298($s0)
/* 0938 */ ori    $at, $zero, 0x8001
/* 093C */ andi   $t8, $v1, 0xFFFF
/* 0940 */ subu   $v0, $t7, $t8
/* 0944 */ slt    $at, $v0, $at
/* 0948 */ lwc1   $f2, 0x264($s0)
/* 094C */ bnez   $at, .L960
/* 0950 */ lwc1   $f12, 0x26C($s0)
/* 0954 */ lui    $at, 0xFFFF
/* 0958 */ ori    $at, $at, 0x1
/* 095C */ addu   $v0, $v0, $at
.L960:
/* 0960 */ slti   $at, $v0, -0x8000
/* 0964 */ beqz   $at, .L970
/* 0968 */ ori    $at, $zero, 0xFFFF
/* 096C */ addu   $v0, $v0, $at
.L970:
/* 0970 */ lw     $t9, GOT_D_8008C950($gp)
/* 0974 */ lw     $at, GOT_ro($gp)
/* 0978 */ sub.s  $f0, $f12, $f2
/* 097C */ lbu    $t9, 0x0($t9)
/* 0980 */ multu  $v0, $t9
/* 0984 */ mflo   $t0
/* 0988 */ sra    $t1, $t0, 4
/* 098C */ addu   $t2, $v1, $t1
/* 0990 */ sh     $t2, 0x294($s0)
/* 0994 */ lwc1   $f18, %lo(ro_1C)($at)
/* 0998 */ lw     $at, GOT_D_8008C958($gp)
/* 099C */ lh     $a0, 0x294($s0)
/* 09A0 */ mul.s  $f4, $f0, $f18
/* 09A4 */ lwc1   $f6, 0x0($at)
/* 09A8 */ mul.s  $f8, $f4, $f6
/* 09AC */ add.s  $f10, $f2, $f8
/* 09B0 */ swc1   $f10, 0x264($s0)
/* 09B4 */ lw     $t9, GOT_sinCosF_A($gp)
/* 09B8 */ jalr   $t9
/* 09BC */ nop
/* 09C0 */ lwc1   $f16, 0x264($s0)
/* 09C4 */ lw     $gp, 0x18($sp)
/* 09C8 */ lh     $a0, 0x294($s0)
/* 09CC */ mul.s  $f18, $f0, $f16
/* 09D0 */ swc1   $f18, 0x274($s0)
/* 09D4 */ lw     $t9, GOT_sinCosF_B($gp)
/* 09D8 */ jalr   $t9
/* 09DC */ nop
/* 09E0 */ lwc1   $f4, 0x264($s0)
/* 09E4 */ lw     $gp, 0x18($sp)
/* 09E8 */ mul.s  $f6, $f0, $f4
/* 09EC */ swc1   $f6, 0x278($s0)
/* 09F0 */ lw     $ra, 0x1C($sp)
/* 09F4 */ lw     $s0, 0x14($sp)
/* 09F8 */ jr     $ra
/* 09FC */ addiu  $sp, $sp, 0x30

# Random time, heading and strength (0.9 to 1.3) of a gust.
glabel SHspore_startGust
/* 0A00 */ lui    $gp, 0x0
/* 0A04 */ ori    $gp, $gp, 0x0
/* 0A08 */ nop
/* 0A0C */ addiu  $sp, $sp, -0x28
/* 0A10 */ sw     $s0, 0x14($sp)
/* 0A14 */ or     $s0, $a1, $zero
/* 0A18 */ sw     $ra, 0x1C($sp)
/* 0A1C */ sw     $gp, 0x18($sp)
/* 0A20 */ or     $a2, $a0, $zero
/* 0A24 */ lw     $v0, 0x4C($a2)
/* 0A28 */ lw     $t9, GOT_mathRnd($gp)
/* 0A2C */ addiu  $a0, $zero, 0x1E
/* 0A30 */ lh     $t6, 0x1C($v0)
/* 0A34 */ addiu  $a1, $zero, 0x2D
/* 0A38 */ sw     $v0, 0x24($sp)
/* 0A3C */ jalr   $t9
/* 0A40 */ sw     $t6, 0x20($sp)
/* 0A44 */ mtc1   $v0, $f4
/* 0A48 */ lw     $gp, 0x18($sp)
/* 0A4C */ addiu  $a0, $zero, 0x78
/* 0A50 */ cvt.s.w $f6, $f4
/* 0A54 */ addiu  $a1, $zero, 0xB4
/* 0A58 */ swc1   $f6, 0x284($s0)
/* 0A5C */ lw     $t9, GOT_mathRnd($gp)
/* 0A60 */ jalr   $t9
/* 0A64 */ nop
/* 0A68 */ mtc1   $v0, $f8
/* 0A6C */ lwc1   $f16, 0x284($s0)
/* 0A70 */ lw     $gp, 0x18($sp)
/* 0A74 */ cvt.s.w $f10, $f8
/* 0A78 */ addiu  $a0, $zero, -0x7D0
/* 0A7C */ addiu  $a1, $zero, 0x7D0
/* 0A80 */ add.s  $f18, $f10, $f16
/* 0A84 */ swc1   $f18, 0x270($s0)
/* 0A88 */ lw     $t9, GOT_mathRnd($gp)
/* 0A8C */ jalr   $t9
/* 0A90 */ nop
/* 0A94 */ lh     $t7, 0x294($s0)
/* 0A98 */ lw     $a0, 0x20($sp)
/* 0A9C */ lw     $gp, 0x18($sp)
/* 0AA0 */ addu   $t8, $v0, $t7
/* 0AA4 */ sh     $t8, 0x296($s0)
/* 0AA8 */ lh     $t9, 0x296($s0)
/* 0AAC */ andi   $t0, $a0, 0xFFFF
/* 0AB0 */ ori    $at, $zero, 0x8001
/* 0AB4 */ subu   $v1, $t9, $t0
/* 0AB8 */ slt    $at, $v1, $at
/* 0ABC */ bnez   $at, .LAD0
/* 0AC0 */ lw     $a1, 0x24($sp)
/* 0AC4 */ lui    $at, 0xFFFF
/* 0AC8 */ ori    $at, $at, 0x1
/* 0ACC */ addu   $v1, $v1, $at
.LAD0:
/* 0AD0 */ slti   $at, $v1, -0x8000
/* 0AD4 */ beqz   $at, .LAE0
/* 0AD8 */ ori    $at, $zero, 0xFFFF
/* 0ADC */ addu   $v1, $v1, $at
.LAE0:
/* 0AE0 */ lh     $v0, 0x1A($a1)
/* 0AE4 */ slt    $at, $v0, $v1
/* 0AE8 */ beqz   $at, .LAF8
/* 0AEC */ addu   $t1, $v0, $a0
/* 0AF0 */ sh     $t1, 0x296($s0)
/* 0AF4 */ lh     $v0, 0x1A($a1)
.LAF8:
/* 0AF8 */ negu   $t2, $v0
/* 0AFC */ slt    $at, $v1, $t2
/* 0B00 */ beqz   $at, .LB0C
/* 0B04 */ subu   $t3, $a0, $v0
/* 0B08 */ sh     $t3, 0x296($s0)
.LB0C:
/* 0B0C */ lw     $t9, GOT_mathRnd($gp)
/* 0B10 */ addiu  $a0, $zero, 0x384
/* 0B14 */ addiu  $a1, $zero, 0x514
/* 0B18 */ jalr   $t9
/* 0B1C */ nop
/* 0B20 */ mtc1   $v0, $f4
/* 0B24 */ lui    $at, 0x447A
/* 0B28 */ mtc1   $at, $f8
/* 0B2C */ cvt.s.w $f6, $f4
/* 0B30 */ lw     $gp, 0x18($sp)
/* 0B34 */ mtc1   $zero, $f16
/* 0B38 */ lh     $a0, 0x296($s0)
/* 0B3C */ swc1   $f16, 0x268($s0)
/* 0B40 */ div.s  $f10, $f6, $f8
/* 0B44 */ swc1   $f10, 0x288($s0)
/* 0B48 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0B4C */ jalr   $t9
/* 0B50 */ nop
/* 0B54 */ lw     $gp, 0x18($sp)
/* 0B58 */ swc1   $f0, 0x27C($s0)
/* 0B5C */ lh     $a0, 0x296($s0)
/* 0B60 */ lw     $t9, GOT_sinCosF_B($gp)
/* 0B64 */ jalr   $t9
/* 0B68 */ nop
/* 0B6C */ lw     $gp, 0x18($sp)
/* 0B70 */ swc1   $f0, 0x280($s0)
/* 0B74 */ lw     $ra, 0x1C($sp)
/* 0B78 */ lw     $s0, 0x14($sp)
/* 0B7C */ addiu  $sp, $sp, 0x28
/* 0B80 */ jr     $ra
/* 0B84 */ nop

# export 2
glabel SHspore_update
/* 0B88 */ sw     $a0, 0x0($sp)
/* 0B8C */ jr     $ra
/* 0B90 */ nop

# export 3
glabel SHspore_print
/* 0B94 */ sw     $a0, 0x0($sp)
/* 0B98 */ sw     $a1, 0x4($sp)
/* 0B9C */ sw     $a2, 0x8($sp)
/* 0BA0 */ sw     $a3, 0xC($sp)
/* 0BA4 */ jr     $ra
/* 0BA8 */ nop

# export 4
glabel SHspore_free
/* 0BAC */ lui    $gp, 0x0
/* 0BB0 */ ori    $gp, $gp, 0x0
/* 0BB4 */ nop
/* 0BB8 */ addiu  $sp, $sp, -0x20
/* 0BBC */ sw     $ra, 0x1C($sp)
/* 0BC0 */ sw     $gp, 0x18($sp)
/* 0BC4 */ sw     $a1, 0x24($sp)
/* 0BC8 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 0BCC */ lw     $t6, 0x0($t6)
/* 0BD0 */ lw     $t7, 0x0($t6)
/* 0BD4 */ lw     $t9, 0x14($t7)  # gDLL_expgfx[4]
/* 0BD8 */ jalr   $t9
/* 0BDC */ nop
/* 0BE0 */ lw     $gp, 0x18($sp)
/* 0BE4 */ lw     $ra, 0x1C($sp)
/* 0BE8 */ addiu  $sp, $sp, 0x20
/* 0BEC */ jr     $ra
/* 0BF0 */ nop

# export 5
glabel SHspore_getModelFlags
/* 0BF4 */ sw     $a0, 0x0($sp)
/* 0BF8 */ or     $v0, $zero, $zero
/* 0BFC */ jr     $ra
/* 0C00 */ nop

# export 6
glabel SHspore_getStateSize
/* 0C04 */ sw     $a0, 0x0($sp)
/* 0C08 */ sw     $a1, 0x4($sp)
/* 0C0C */ addiu  $v0, $zero, 0x29C
/* 0C10 */ jr     $ra
/* 0C14 */ nop
/* 0C18 */ nop
/* 0C1C */ nop

dll_rodata
ro_0:
    .word 0x44BB8000  # 1500f
ro_4:
    .word 0xBE4CCCCD  # -0.2f
ro_8:
    .word 0xBC1374BC  # -0.009f
ro_C:
    .word 0x3F7851EC  # 0.97f
ro_10:
    .word 0x3F7851EC  # 0.97f
ro_14:
    .word 0x3F7851EC  # 0.97f
ro_18:
    .word 0x3C23D70A  # 0.01f
ro_1C:
    .word 0x3BC49BA6  # 0.006f

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_C:
    .word 0x40A00000  # 5f
