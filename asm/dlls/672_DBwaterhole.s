# DLL 672 (id 0x81CF): DBwaterhole (objects: DBwaterhole, DBwaterspray)
# text 0xE40, rodata 0x30, data 0x40, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DBwaterhole_ctor
dll_dtor   DBwaterhole_dtor
dll_export DBwaterhole_setup  # 0
dll_export DBwaterhole_control  # 1
dll_export DBwaterhole_update  # 2
dll_export DBwaterhole_print  # 3
dll_export DBwaterhole_free  # 4
dll_export DBwaterhole_getModelFlags  # 5
dll_export DBwaterhole_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import D_8008C950, 0x14
got_import bitTableSet, 0x18
got_import gDLL_amsfx, 0x1C
got_import D_8008C958, 0x20
got_import objDrawModel, 0x24
got_import objFindTexture, 0x28
got_import mathRnd, 0x2C
got_import sinCosF_B, 0x30
got_import sinCosF_A, 0x34
dll_gp_relocs
    .word DBwaterhole_setup
    .word DBwaterhole_control
    .word DBwaterhole_print
    .word DBwaterhole_free
    .word DBwaterhole_scrollTexture
    .word DBwaterhole_updateSpout
dll_data_relocs
dll_got_end

dll_text

glabel DBwaterhole_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBwaterhole_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBwaterhole_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x38
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a2, 0x40($sp)
/* 0034 */ or     $a3, $a0, $zero
/* 0038 */ lb     $t6, 0x18($a1)
/* 003C */ lw     $v1, 0xB8($a3)
/* 0040 */ sll    $t7, $t6, 8
/* 0044 */ sh     $t7, 0x0($a3)
/* 0048 */ lh     $t8, 0x1C($a1)
/* 004C */ sll    $t9, $t8, 8
/* 0050 */ sh     $t9, 0x2($a3)
/* 0054 */ sb     $zero, 0xC($v1)
/* 0058 */ lw     $t9, GOT_bitTableGet($gp)
/* 005C */ lh     $a0, 0x1E($a1)
/* 0060 */ sw     $a3, 0x38($sp)
/* 0064 */ sw     $a1, 0x3C($sp)
/* 0068 */ jalr   $t9
/* 006C */ sw     $v1, 0x24($sp)
/* 0070 */ lw     $gp, 0x18($sp)
/* 0074 */ lw     $v1, 0x24($sp)
/* 0078 */ beqz   $v0, .L88
/* 007C */ lw     $a3, 0x38($sp)
/* 0080 */ addiu  $t0, $zero, 0x5
/* 0084 */ sb     $t0, 0xC($v1)
.L88:
/* 0088 */ lb     $t2, 0xAD($a3)
/* 008C */ lw     $t1, 0x7C($a3)
/* 0090 */ lw     $at, GOT_ro($gp)
/* 0094 */ sll    $t3, $t2, 2
/* 0098 */ addu   $t4, $t1, $t3
/* 009C */ lw     $v0, 0x0($t4)
/* 00A0 */ lwc1   $f4, %lo(ro_0)($at)
/* 00A4 */ lw     $at, GOT_ro($gp)
/* 00A8 */ lw     $a2, 0x0($v0)
/* 00AC */ swc1   $f4, 0x4($v1)
/* 00B0 */ lwc1   $f6, %lo(ro_4)($at)
/* 00B4 */ or     $a0, $zero, $zero
/* 00B8 */ or     $a1, $zero, $zero
/* 00BC */ swc1   $f6, 0x0($v1)
/* 00C0 */ lh     $t5, 0x62($a2)
/* 00C4 */ blezl  $t5, .L130
/* 00C8 */ lw     $t9, 0x3C($sp)
/* 00CC */ lw     $t6, 0x4($a2)
.LD0:
/* 00D0 */ lwc1   $f10, 0x4($v1)
/* 00D4 */ addu   $t7, $t6, $a1
/* 00D8 */ lh     $v0, 0x4($t7)
/* 00DC */ mtc1   $v0, $f8
/* 00E0 */ nop
/* 00E4 */ cvt.s.w $f0, $f8
/* 00E8 */ c.lt.s $f10, $f0
/* 00EC */ nop
/* 00F0 */ bc1fl  .L100
/* 00F4 */ lwc1   $f16, 0x0($v1)
/* 00F8 */ swc1   $f0, 0x4($v1)
/* 00FC */ lwc1   $f16, 0x0($v1)
.L100:
/* 0100 */ c.lt.s $f0, $f16
/* 0104 */ nop
/* 0108 */ bc1fl  .L118
/* 010C */ lh     $t8, 0x62($a2)
/* 0110 */ swc1   $f0, 0x0($v1)
/* 0114 */ lh     $t8, 0x62($a2)
.L118:
/* 0118 */ addiu  $a0, $a0, 0x1
/* 011C */ addiu  $a1, $a1, 0x10
/* 0120 */ slt    $at, $a0, $t8
/* 0124 */ bnel   $at, $zero, .LD0
/* 0128 */ lw     $t6, 0x4($a2)
/* 012C */ lw     $t9, 0x3C($sp)
.L130:
/* 0130 */ lh     $t0, 0x1A($t9)
/* 0134 */ bnel   $t0, $zero, .L150
/* 0138 */ lw     $ra, 0x1C($sp)
/* 013C */ lwc1   $f0, 0x4($v1)
/* 0140 */ lwc1   $f18, 0x0($v1)
/* 0144 */ swc1   $f0, 0x0($v1)
/* 0148 */ swc1   $f18, 0x4($v1)
/* 014C */ lw     $ra, 0x1C($sp)
.L150:
/* 0150 */ addiu  $sp, $sp, 0x38
/* 0154 */ jr     $ra
/* 0158 */ nop

# export 1
glabel DBwaterhole_control
/* 015C */ lui    $gp, 0x0
/* 0160 */ ori    $gp, $gp, 0x0
/* 0164 */ nop
/* 0168 */ addiu  $sp, $sp, -0x70
/* 016C */ sw     $ra, 0x34($sp)
/* 0170 */ sw     $gp, 0x30($sp)
/* 0174 */ sw     $s0, 0x2C($sp)
/* 0178 */ sw     $a0, 0x70($sp)
/* 017C */ lw     $t6, 0x70($sp)
/* 0180 */ lw     $t9, GOT_data($gp)
/* 0184 */ lw     $t0, 0x4C($t6)
/* 0188 */ lw     $s0, 0xB8($t6)
/* 018C */ addiu  $t9, $t9, %lo(data_0)
/* 0190 */ lh     $t7, 0x1A($t0)
/* 0194 */ lh     $t2, 0xE($s0)
/* 0198 */ sll    $t8, $t7, 3
/* 019C */ subu   $t8, $t8, $t7
/* 01A0 */ sll    $t8, $t8, 2
/* 01A4 */ bgtz   $t2, .L214
/* 01A8 */ addu   $v1, $t8, $t9
/* 01AC */ lw     $t4, GOT_D_8008C950($gp)
/* 01B0 */ lw     $t3, 0x14($v1)
/* 01B4 */ lbu    $v0, 0xC($s0)
/* 01B8 */ lbu    $t4, 0x0($t4)
/* 01BC */ slti   $at, $v0, 0x4
/* 01C0 */ addu   $t5, $t3, $t4
/* 01C4 */ beqz   $v0, .L214
/* 01C8 */ sh     $t5, 0xE($s0)
/* 01CC */ beqz   $at, .L214
/* 01D0 */ addiu  $t6, $v0, 0x1
/* 01D4 */ andi   $t7, $t6, 0xFF
/* 01D8 */ addiu  $at, $zero, 0x2
/* 01DC */ bne    $t7, $at, .L214
/* 01E0 */ sb     $t6, 0xC($s0)
/* 01E4 */ lh     $t8, 0x1A($t0)
/* 01E8 */ addiu  $a0, $zero, 0x412
/* 01EC */ bnez   $t8, .L214
/* 01F0 */ nop
/* 01F4 */ lw     $t9, GOT_bitTableSet($gp)
/* 01F8 */ addiu  $a1, $zero, 0x1
/* 01FC */ sw     $v1, 0x44($sp)
/* 0200 */ jalr   $t9
/* 0204 */ sw     $t0, 0x6C($sp)
/* 0208 */ lw     $gp, 0x30($sp)
/* 020C */ lw     $v1, 0x44($sp)
/* 0210 */ lw     $t0, 0x6C($sp)
.L214:
/* 0214 */ lw     $t2, GOT_D_8008C950($gp)
/* 0218 */ lh     $t9, 0xE($s0)
/* 021C */ or     $a1, $s0, $zero
/* 0220 */ lbu    $t2, 0x0($t2)
/* 0224 */ subu   $t3, $t9, $t2
/* 0228 */ sh     $t3, 0xE($s0)
/* 022C */ lh     $t4, 0xE($s0)
/* 0230 */ bgez   $t4, .L23C
/* 0234 */ nop
/* 0238 */ sh     $zero, 0xE($s0)
.L23C:
/* 023C */ lw     $t9, GOT_text($gp)
/* 0240 */ lh     $a2, 0x1A($t0)
/* 0244 */ sw     $t0, 0x6C($sp)
/* 0248 */ addiu  $t9, $t9, %lo(DBwaterhole_scrollTexture)
/* 024C */ sw     $v1, 0x44($sp)
/* 0250 */ jalr   $t9
/* 0254 */ lw     $a0, 0x70($sp)
/* 0258 */ lbu    $t5, 0xC($s0)
/* 025C */ lw     $v1, 0x44($sp)
/* 0260 */ lw     $gp, 0x30($sp)
/* 0264 */ sltiu  $at, $t5, 0x6
/* 0268 */ lw     $t0, 0x6C($sp)
/* 026C */ beqz   $at, .L730
/* 0270 */ lw     $t1, 0x14($v1)
/* 0274 */ lw     $at, GOT_ro($gp)
/* 0278 */ sll    $t5, $t5, 2
/* 027C */ addu   $at, $at, $t5
/* 0280 */ lw     $t5, %lo(jtbl_8)($at)
/* 0284 */ addu   $t5, $t5, $gp
/* 0288 */ jr     $t5
/* 028C */ nop
.L290:
/* 0290 */ lw     $t9, GOT_bitTableGet($gp)
/* 0294 */ lh     $a0, 0x20($t0)
/* 0298 */ sw     $t1, 0x64($sp)
/* 029C */ jalr   $t9
/* 02A0 */ sw     $v1, 0x44($sp)
/* 02A4 */ lw     $gp, 0x30($sp)
/* 02A8 */ lw     $v1, 0x44($sp)
/* 02AC */ beqz   $v0, .L730
/* 02B0 */ lw     $t1, 0x64($sp)
/* 02B4 */ addiu  $t6, $zero, 0x1
/* 02B8 */ sb     $t6, 0xC($s0)
/* 02BC */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 02C0 */ sw     $t1, 0x64($sp)
/* 02C4 */ sw     $v1, 0x44($sp)
/* 02C8 */ lw     $t7, 0x0($t7)
/* 02CC */ sw     $zero, 0x18($sp)
/* 02D0 */ sw     $zero, 0x14($sp)
/* 02D4 */ sw     $zero, 0x10($sp)
/* 02D8 */ lw     $t8, 0x0($t7)
/* 02DC */ lw     $a0, 0x70($sp)
/* 02E0 */ addiu  $a1, $zero, 0xA45
/* 02E4 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 02E8 */ addiu  $a2, $zero, 0x7F
/* 02EC */ or     $a3, $zero, $zero
/* 02F0 */ jalr   $t9
/* 02F4 */ nop
/* 02F8 */ lw     $v1, 0x44($sp)
/* 02FC */ lw     $t1, 0x64($sp)
/* 0300 */ lw     $gp, 0x30($sp)
/* 0304 */ lbu    $t2, 0x18($v1)
/* 0308 */ sh     $t1, 0xE($s0)
/* 030C */ lh     $t3, 0xE($s0)
/* 0310 */ mtc1   $t1, $f8
/* 0314 */ lui    $at, 0xBF80
/* 0318 */ mtc1   $t3, $f4
/* 031C */ cvt.s.w $f10, $f8
/* 0320 */ mtc1   $at, $f18
/* 0324 */ lw     $a2, 0x0($s0)
/* 0328 */ lw     $a3, 0x4($s0)
/* 032C */ sb     $t2, 0xD($s0)
/* 0330 */ cvt.s.w $f6, $f4
/* 0334 */ swc1   $f18, 0x10($sp)
/* 0338 */ lwc1   $f4, 0x0($v1)
/* 033C */ lw     $t9, GOT_text($gp)
/* 0340 */ addiu  $t4, $sp, 0x48
/* 0344 */ swc1   $f4, 0x14($sp)
/* 0348 */ div.s  $f16, $f6, $f10
/* 034C */ lwc1   $f8, 0x4($v1)
/* 0350 */ addiu  $t9, $t9, %lo(DBwaterhole_updateSpout)
/* 0354 */ lw     $a0, 0x70($sp)
/* 0358 */ swc1   $f8, 0x18($sp)
/* 035C */ lwc1   $f6, 0x8($v1)
/* 0360 */ sw     $t4, 0x20($sp)
/* 0364 */ swc1   $f6, 0x1C($sp)
/* 0368 */ mfc1   $a1, $f16
/* 036C */ jalr   $t9
/* 0370 */ nop
/* 0374 */ b      .L730
/* 0378 */ lw     $gp, 0x30($sp)
.L37C:
/* 037C */ lw     $t5, 0x8($s0)
/* 0380 */ bnel   $t5, $zero, .L3DC
/* 0384 */ lh     $t8, 0xE($s0)
/* 0388 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 038C */ sw     $zero, 0x10($sp)
/* 0390 */ sw     $zero, 0x14($sp)
/* 0394 */ lw     $t6, 0x0($t6)
/* 0398 */ sw     $zero, 0x18($sp)
/* 039C */ sw     $v1, 0x44($sp)
/* 03A0 */ sw     $t0, 0x6C($sp)
/* 03A4 */ sw     $t1, 0x64($sp)
/* 03A8 */ lw     $t7, 0x0($t6)
/* 03AC */ lw     $a0, 0x70($sp)
/* 03B0 */ addiu  $a1, $zero, 0xA44
/* 03B4 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 03B8 */ addiu  $a2, $zero, 0x7F
/* 03BC */ addiu  $a3, $s0, 0x8
/* 03C0 */ jalr   $t9
/* 03C4 */ nop
/* 03C8 */ lw     $gp, 0x30($sp)
/* 03CC */ lw     $v1, 0x44($sp)
/* 03D0 */ lw     $t0, 0x6C($sp)
/* 03D4 */ lw     $t1, 0x64($sp)
/* 03D8 */ lh     $t8, 0xE($s0)
.L3DC:
/* 03DC */ mtc1   $t1, $f18
/* 03E0 */ lui    $at, 0xBF80
/* 03E4 */ mtc1   $t8, $f10
/* 03E8 */ cvt.s.w $f4, $f18
/* 03EC */ mtc1   $at, $f8
/* 03F0 */ lw     $a2, 0x0($s0)
/* 03F4 */ lw     $a3, 0x4($s0)
/* 03F8 */ swc1   $f8, 0x10($sp)
/* 03FC */ cvt.s.w $f16, $f10
/* 0400 */ lwc1   $f6, 0x0($v1)
/* 0404 */ lw     $t9, GOT_text($gp)
/* 0408 */ addiu  $t2, $sp, 0x48
/* 040C */ swc1   $f6, 0x14($sp)
/* 0410 */ lwc1   $f10, 0x4($v1)
/* 0414 */ div.s  $f0, $f16, $f4
/* 0418 */ addiu  $t9, $t9, %lo(DBwaterhole_updateSpout)
/* 041C */ swc1   $f10, 0x18($sp)
/* 0420 */ lwc1   $f18, 0x8($v1)
/* 0424 */ sw     $t0, 0x6C($sp)
/* 0428 */ sw     $t2, 0x20($sp)
/* 042C */ lw     $a0, 0x70($sp)
/* 0430 */ swc1   $f18, 0x1C($sp)
/* 0434 */ mfc1   $a1, $f0
/* 0438 */ jalr   $t9
/* 043C */ swc1   $f0, 0x60($sp)
/* 0440 */ lw     $t0, 0x6C($sp)
/* 0444 */ lw     $gp, 0x30($sp)
/* 0448 */ lwc1   $f0, 0x60($sp)
/* 044C */ lh     $t3, 0x1A($t0)
/* 0450 */ beql   $t3, $zero, .L734
/* 0454 */ lw     $ra, 0x34($sp)
/* 0458 */ mul.s  $f16, $f0, $f0
/* 045C */ lw     $at, GOT_D_8008C958($gp)
/* 0460 */ lh     $t6, 0xE($s0)
/* 0464 */ lwc1   $f4, 0x0($at)
/* 0468 */ lw     $at, GOT_ro($gp)
/* 046C */ mul.s  $f8, $f16, $f4
/* 0470 */ lwc1   $f6, %lo(ro_20)($at)
/* 0474 */ mul.s  $f10, $f8, $f6
/* 0478 */ trunc.w.s $f18, $f10
/* 047C */ mfc1   $t5, $f18
/* 0480 */ nop
/* 0484 */ addu   $t7, $t6, $t5
/* 0488 */ b      .L730
/* 048C */ sh     $t7, 0xE($s0)
.L490:
/* 0490 */ lw     $t9, GOT_bitTableSet($gp)
/* 0494 */ lh     $a0, 0x1E($t0)
/* 0498 */ sw     $t1, 0x64($sp)
/* 049C */ sw     $v1, 0x44($sp)
/* 04A0 */ jalr   $t9
/* 04A4 */ addiu  $a1, $zero, 0x1
/* 04A8 */ lw     $t1, 0x64($sp)
/* 04AC */ lh     $t9, 0xE($s0)
/* 04B0 */ lui    $at, 0x3F00
/* 04B4 */ mtc1   $t1, $f8
/* 04B8 */ mtc1   $t9, $f16
/* 04BC */ mtc1   $at, $f2
/* 04C0 */ cvt.s.w $f6, $f8
/* 04C4 */ mtc1   $zero, $f10
/* 04C8 */ lw     $v1, 0x44($sp)
/* 04CC */ lw     $a2, 0x0($s0)
/* 04D0 */ lw     $a3, 0x4($s0)
/* 04D4 */ cvt.s.w $f4, $f16
/* 04D8 */ swc1   $f10, 0x10($sp)
/* 04DC */ lwc1   $f18, 0x0($v1)
/* 04E0 */ lw     $gp, 0x30($sp)
/* 04E4 */ addiu  $t8, $sp, 0x48
/* 04E8 */ lw     $a0, 0x70($sp)
/* 04EC */ div.s  $f0, $f4, $f6
/* 04F0 */ lw     $t9, GOT_text($gp)
/* 04F4 */ addiu  $t9, $t9, %lo(DBwaterhole_updateSpout)
/* 04F8 */ mul.s  $f16, $f0, $f2
/* 04FC */ mfc1   $a1, $f0
/* 0500 */ add.s  $f8, $f16, $f2
/* 0504 */ mul.s  $f4, $f18, $f8
/* 0508 */ swc1   $f4, 0x14($sp)
/* 050C */ lwc1   $f6, 0x4($v1)
/* 0510 */ swc1   $f6, 0x18($sp)
/* 0514 */ lwc1   $f10, 0x8($v1)
/* 0518 */ sw     $t8, 0x20($sp)
/* 051C */ jalr   $t9
/* 0520 */ swc1   $f10, 0x1C($sp)
/* 0524 */ lh     $t2, 0xE($s0)
/* 0528 */ lw     $gp, 0x30($sp)
/* 052C */ lw     $t1, 0x64($sp)
/* 0530 */ bnel   $t2, $zero, .L734
/* 0534 */ lw     $ra, 0x34($sp)
/* 0538 */ lbu    $v0, 0xD($s0)
/* 053C */ sltiu  $v1, $v0, 0x1
/* 0540 */ addiu  $t3, $v0, -0x1
/* 0544 */ beqz   $v1, .L730
/* 0548 */ sb     $t3, 0xD($s0)
/* 054C */ b      .L730
/* 0550 */ sh     $t1, 0xE($s0)
.L554:
/* 0554 */ lh     $t4, 0xE($s0)
/* 0558 */ mtc1   $t1, $f16
/* 055C */ lui    $at, 0x3F80
/* 0560 */ mtc1   $t4, $f18
/* 0564 */ cvt.s.w $f0, $f16
/* 0568 */ mtc1   $at, $f6
/* 056C */ lw     $at, GOT_ro($gp)
/* 0570 */ lw     $a2, 0x0($s0)
/* 0574 */ lw     $a3, 0x4($s0)
/* 0578 */ cvt.s.w $f8, $f18
/* 057C */ swc1   $f6, 0x10($sp)
/* 0580 */ lwc1   $f10, 0x0($v1)
/* 0584 */ lwc1   $f16, %lo(ro_24)($at)
/* 0588 */ lw     $t9, GOT_text($gp)
/* 058C */ addiu  $t6, $sp, 0x48
/* 0590 */ div.s  $f4, $f8, $f0
/* 0594 */ addiu  $t9, $t9, %lo(DBwaterhole_updateSpout)
/* 0598 */ lw     $a0, 0x70($sp)
/* 059C */ mul.s  $f18, $f10, $f16
/* 05A0 */ swc1   $f18, 0x14($sp)
/* 05A4 */ lwc1   $f8, 0x4($v1)
/* 05A8 */ swc1   $f8, 0x18($sp)
/* 05AC */ mfc1   $a1, $f4
/* 05B0 */ lwc1   $f4, 0x8($v1)
/* 05B4 */ swc1   $f0, 0x3C($sp)
/* 05B8 */ sw     $t6, 0x20($sp)
/* 05BC */ jalr   $t9
/* 05C0 */ swc1   $f4, 0x1C($sp)
/* 05C4 */ lw     $a0, 0x8($s0)
/* 05C8 */ lw     $gp, 0x30($sp)
/* 05CC */ lwc1   $f0, 0x3C($sp)
/* 05D0 */ beql   $a0, $zero, .L734
/* 05D4 */ lw     $ra, 0x34($sp)
/* 05D8 */ lh     $t5, 0xE($s0)
/* 05DC */ lui    $at, 0x42FE
/* 05E0 */ mtc1   $at, $f16
/* 05E4 */ mtc1   $t5, $f6
/* 05E8 */ addiu  $a1, $zero, 0x1
/* 05EC */ lui    $at, 0x4F00
/* 05F0 */ cvt.s.w $f10, $f6
/* 05F4 */ mul.s  $f18, $f10, $f16
/* 05F8 */ div.s  $f8, $f18, $f0
/* 05FC */ cfc1   $t7, $31
/* 0600 */ ctc1   $a1, $31
/* 0604 */ nop
/* 0608 */ cvt.w.s $f4, $f8
/* 060C */ cfc1   $a1, $31
/* 0610 */ nop
/* 0614 */ andi   $a1, $a1, 0x78
/* 0618 */ beql   $a1, $zero, .L668
/* 061C */ mfc1   $a1, $f4
/* 0620 */ mtc1   $at, $f4
/* 0624 */ addiu  $a1, $zero, 0x1
/* 0628 */ sub.s  $f4, $f8, $f4
/* 062C */ ctc1   $a1, $31
/* 0630 */ nop
/* 0634 */ cvt.w.s $f4, $f4
/* 0638 */ cfc1   $a1, $31
/* 063C */ nop
/* 0640 */ andi   $a1, $a1, 0x78
/* 0644 */ bnez   $a1, .L65C
/* 0648 */ nop
/* 064C */ mfc1   $a1, $f4
/* 0650 */ lui    $at, 0x8000
/* 0654 */ b      .L674
/* 0658 */ or     $a1, $a1, $at
.L65C:
/* 065C */ b      .L674
/* 0660 */ addiu  $a1, $zero, -0x1
/* 0664 */ mfc1   $a1, $f4
.L668:
/* 0668 */ nop
/* 066C */ bltz   $a1, .L65C
/* 0670 */ nop
.L674:
/* 0674 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0678 */ andi   $t9, $a1, 0xFF
/* 067C */ or     $a1, $t9, $zero
/* 0680 */ lw     $t8, 0x0($t8)
/* 0684 */ ctc1   $t7, $31
/* 0688 */ lw     $t2, 0x0($t8)
/* 068C */ lw     $t9, 0x14($t2)  # gDLL_amsfx[4]
/* 0690 */ jalr   $t9
/* 0694 */ nop
/* 0698 */ b      .L730
/* 069C */ lw     $gp, 0x30($sp)
.L6A0:
/* 06A0 */ lw     $a0, 0x8($s0)
/* 06A4 */ beql   $a0, $zero, .L6D8
/* 06A8 */ lh     $t6, 0x1A($t0)
/* 06AC */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 06B0 */ sw     $t0, 0x6C($sp)
/* 06B4 */ lw     $t3, 0x0($t3)
/* 06B8 */ lw     $t4, 0x0($t3)
/* 06BC */ lw     $t9, 0x1C($t4)  # gDLL_amsfx[6]
/* 06C0 */ jalr   $t9
/* 06C4 */ nop
/* 06C8 */ lw     $gp, 0x30($sp)
/* 06CC */ lw     $t0, 0x6C($sp)
/* 06D0 */ sw     $zero, 0x8($s0)
/* 06D4 */ lh     $t6, 0x1A($t0)
.L6D8:
/* 06D8 */ addiu  $t5, $zero, 0x5
/* 06DC */ bnez   $t6, .L6EC
/* 06E0 */ nop
/* 06E4 */ b      .L730
/* 06E8 */ sb     $t5, 0xC($s0)
.L6EC:
/* 06EC */ lw     $t9, GOT_bitTableSet($gp)
/* 06F0 */ lh     $a0, 0x20($t0)
/* 06F4 */ sw     $t0, 0x6C($sp)
/* 06F8 */ jalr   $t9
/* 06FC */ or     $a1, $zero, $zero
/* 0700 */ lw     $gp, 0x30($sp)
/* 0704 */ lw     $t0, 0x6C($sp)
/* 0708 */ or     $a1, $zero, $zero
/* 070C */ lw     $t9, GOT_bitTableSet($gp)
/* 0710 */ lh     $a0, 0x1E($t0)
/* 0714 */ jalr   $t9
/* 0718 */ nop
/* 071C */ lw     $gp, 0x30($sp)
/* 0720 */ b      .L730
/* 0724 */ sb     $zero, 0xC($s0)
.L728:
/* 0728 */ lw     $t7, 0x70($sp)
/* 072C */ sb     $zero, 0x36($t7)
.L730:
/* 0730 */ lw     $ra, 0x34($sp)
.L734:
/* 0734 */ lw     $s0, 0x2C($sp)
/* 0738 */ addiu  $sp, $sp, 0x70
/* 073C */ jr     $ra
/* 0740 */ nop

# export 2
glabel DBwaterhole_update
/* 0744 */ sw     $a0, 0x0($sp)
/* 0748 */ jr     $ra
/* 074C */ nop

# export 3
glabel DBwaterhole_print
/* 0750 */ lui    $gp, 0x0
/* 0754 */ ori    $gp, $gp, 0x0
/* 0758 */ nop
/* 075C */ addiu  $sp, $sp, -0x28
/* 0760 */ sw     $ra, 0x24($sp)
/* 0764 */ sw     $gp, 0x20($sp)
/* 0768 */ lb     $t6, 0x3F($sp)
/* 076C */ lw     $v1, 0xB8($a0)
/* 0770 */ beql   $t6, $zero, .L7AC
/* 0774 */ lw     $ra, 0x24($sp)
/* 0778 */ lbu    $v0, 0xC($v1)
/* 077C */ beqz   $v0, .L7A8
/* 0780 */ slti   $at, $v0, 0x4
/* 0784 */ beqz   $at, .L7A8
/* 0788 */ lw     $t7, 0x38($sp)
/* 078C */ lw     $t9, GOT_objDrawModel($gp)
/* 0790 */ lui    $at, 0x3F80
/* 0794 */ mtc1   $at, $f18
/* 0798 */ sw     $t7, 0x10($sp)
/* 079C */ jalr   $t9
/* 07A0 */ swc1   $f18, 0x14($sp)
/* 07A4 */ lw     $gp, 0x20($sp)
.L7A8:
/* 07A8 */ lw     $ra, 0x24($sp)
.L7AC:
/* 07AC */ addiu  $sp, $sp, 0x28
/* 07B0 */ jr     $ra
/* 07B4 */ nop

# export 4
glabel DBwaterhole_free
/* 07B8 */ lui    $gp, 0x0
/* 07BC */ ori    $gp, $gp, 0x0
/* 07C0 */ nop
/* 07C4 */ addiu  $sp, $sp, -0x28
/* 07C8 */ sw     $ra, 0x1C($sp)
/* 07CC */ sw     $gp, 0x18($sp)
/* 07D0 */ sw     $a1, 0x2C($sp)
/* 07D4 */ lw     $v0, 0xB8($a0)
/* 07D8 */ lw     $a1, 0x8($v0)
/* 07DC */ beql   $a1, $zero, .L814
/* 07E0 */ lw     $ra, 0x1C($sp)
/* 07E4 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 07E8 */ sw     $v0, 0x24($sp)
/* 07EC */ or     $a0, $a1, $zero
/* 07F0 */ lw     $t6, 0x0($t6)
/* 07F4 */ lw     $t7, 0x0($t6)
/* 07F8 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 07FC */ jalr   $t9
/* 0800 */ nop
/* 0804 */ lw     $v0, 0x24($sp)
/* 0808 */ lw     $gp, 0x18($sp)
/* 080C */ sw     $zero, 0x8($v0)
/* 0810 */ lw     $ra, 0x1C($sp)
.L814:
/* 0814 */ addiu  $sp, $sp, 0x28
/* 0818 */ jr     $ra
/* 081C */ nop

# export 5
glabel DBwaterhole_getModelFlags
/* 0820 */ sw     $a0, 0x0($sp)
/* 0824 */ or     $v0, $zero, $zero
/* 0828 */ jr     $ra
/* 082C */ nop

# export 6
glabel DBwaterhole_getStateSize
/* 0830 */ sw     $a0, 0x0($sp)
/* 0834 */ sw     $a1, 0x4($sp)
/* 0838 */ addiu  $v0, $zero, 0x10
/* 083C */ jr     $ra
/* 0840 */ nop

# scrolls its texture forward or back
glabel DBwaterhole_scrollTexture
/* 0844 */ lui    $gp, 0x0
/* 0848 */ ori    $gp, $gp, 0x0
/* 084C */ nop
/* 0850 */ addiu  $sp, $sp, -0x20
/* 0854 */ sw     $ra, 0x1C($sp)
/* 0858 */ sw     $gp, 0x18($sp)
/* 085C */ sw     $a1, 0x24($sp)
/* 0860 */ sw     $a2, 0x28($sp)
/* 0864 */ lw     $t9, GOT_objFindTexture($gp)
/* 0868 */ or     $a1, $zero, $zero
/* 086C */ or     $a2, $zero, $zero
/* 0870 */ jalr   $t9
/* 0874 */ nop
/* 0878 */ beqz   $v0, .L914
/* 087C */ lw     $gp, 0x18($sp)
/* 0880 */ lw     $t6, 0x28($sp)
/* 0884 */ bnel   $t6, $zero, .L8D8
/* 0888 */ lh     $t3, 0xA($v0)
/* 088C */ lh     $t7, 0xA($v0)
/* 0890 */ addiu  $t8, $t7, -0x40
/* 0894 */ sh     $t8, 0xA($v0)
/* 0898 */ lh     $v1, 0xA($v0)
/* 089C */ slti   $at, $v1, 0x800
/* 08A0 */ beql   $at, $zero, .L8B4
/* 08A4 */ lh     $t0, 0x8($v0)
/* 08A8 */ addiu  $t9, $v1, 0x800
/* 08AC */ sh     $t9, 0xA($v0)
/* 08B0 */ lh     $t0, 0x8($v0)
.L8B4:
/* 08B4 */ addiu  $t1, $t0, -0x4
/* 08B8 */ sh     $t1, 0x8($v0)
/* 08BC */ lh     $v1, 0x8($v0)
/* 08C0 */ slti   $at, $v1, 0x800
/* 08C4 */ beqz   $at, .L914
/* 08C8 */ addiu  $t2, $v1, 0x800
/* 08CC */ b      .L914
/* 08D0 */ sh     $t2, 0x8($v0)
/* 08D4 */ lh     $t3, 0xA($v0)
.L8D8:
/* 08D8 */ addiu  $t4, $t3, 0x40
/* 08DC */ sh     $t4, 0xA($v0)
/* 08E0 */ lh     $v1, 0xA($v0)
/* 08E4 */ slti   $at, $v1, 0x801
/* 08E8 */ bnez   $at, .L8F4
/* 08EC */ addiu  $t5, $v1, -0x800
/* 08F0 */ sh     $t5, 0xA($v0)
.L8F4:
/* 08F4 */ lh     $t6, 0x8($v0)
/* 08F8 */ addiu  $t7, $t6, 0x4
/* 08FC */ sh     $t7, 0x8($v0)
/* 0900 */ lh     $v1, 0x8($v0)
/* 0904 */ slti   $at, $v1, 0x801
/* 0908 */ bnez   $at, .L914
/* 090C */ addiu  $t8, $v1, -0x800
/* 0910 */ sh     $t8, 0x8($v0)
.L914:
/* 0914 */ lw     $ra, 0x1C($sp)
/* 0918 */ addiu  $sp, $sp, 0x20
/* 091C */ jr     $ra
/* 0920 */ nop

# bends and fades the vertices of the water jet by its progress and gives the point at its tip
glabel DBwaterhole_updateSpout
/* 0924 */ lui    $gp, 0x0
/* 0928 */ ori    $gp, $gp, 0x0
/* 092C */ nop
/* 0930 */ addiu  $sp, $sp, -0xA0
/* 0934 */ sdc1   $f30, 0x40($sp)
/* 0938 */ lui    $at, 0x3F80
/* 093C */ mtc1   $at, $f30
/* 0940 */ sw     $ra, 0x64($sp)
/* 0944 */ sw     $gp, 0x60($sp)
/* 0948 */ sw     $s5, 0x5C($sp)
/* 094C */ sw     $s4, 0x58($sp)
/* 0950 */ sw     $s3, 0x54($sp)
/* 0954 */ sw     $s2, 0x50($sp)
/* 0958 */ sw     $s1, 0x4C($sp)
/* 095C */ sw     $s0, 0x48($sp)
/* 0960 */ sdc1   $f28, 0x38($sp)
/* 0964 */ sdc1   $f26, 0x30($sp)
/* 0968 */ sdc1   $f24, 0x28($sp)
/* 096C */ sdc1   $f22, 0x20($sp)
/* 0970 */ sdc1   $f20, 0x18($sp)
/* 0974 */ sw     $a0, 0xA0($sp)
/* 0978 */ sw     $a1, 0xA4($sp)
/* 097C */ sw     $a2, 0xA8($sp)
/* 0980 */ sw     $a3, 0xAC($sp)
/* 0984 */ lwc1   $f4, 0xA4($sp)
/* 0988 */ lui    $at, 0x4248
/* 098C */ mtc1   $at, $f8
/* 0990 */ c.lt.s $f30, $f4
/* 0994 */ lwc1   $f6, 0xA4($sp)
/* 0998 */ bc1fl  .L9AC
/* 099C */ swc1   $f6, 0x74($sp)
/* 09A0 */ b      .L9AC
/* 09A4 */ swc1   $f30, 0x74($sp)
/* 09A8 */ swc1   $f6, 0x74($sp)
.L9AC:
/* 09AC */ lw     $t6, 0xA0($sp)
/* 09B0 */ swc1   $f8, 0x7C($sp)
/* 09B4 */ lui    $at, 0xBF80
/* 09B8 */ lw     $t7, 0x7C($t6)
/* 09BC */ mtc1   $at, $f16
/* 09C0 */ lwc1   $f10, 0xB0($sp)
/* 09C4 */ lw     $v0, 0x0($t7)
/* 09C8 */ or     $s5, $zero, $zero
/* 09CC */ c.eq.s $f10, $f16
/* 09D0 */ lhu    $t8, 0x34($v0)
/* 09D4 */ lw     $s3, 0x0($v0)
/* 09D8 */ sra    $t9, $t8, 1
/* 09DC */ andi   $t0, $t9, 0x1
/* 09E0 */ xori   $t1, $t0, 0x1
/* 09E4 */ sll    $t2, $t1, 2
/* 09E8 */ addu   $t3, $v0, $t2
/* 09EC */ lw     $t4, 0x4($t3)
/* 09F0 */ bc1f   .LA00
/* 09F4 */ sw     $t4, 0x88($sp)
/* 09F8 */ b      .LA30
/* 09FC */ lwc1   $f28, 0xA4($sp)
.LA00:
/* 0A00 */ lw     $t9, GOT_mathRnd($gp)
/* 0A04 */ or     $a0, $zero, $zero
/* 0A08 */ addiu  $a1, $zero, 0x14
/* 0A0C */ jalr   $t9
/* 0A10 */ nop
/* 0A14 */ lw     $gp, 0x60($sp)
/* 0A18 */ mtc1   $v0, $f18
/* 0A1C */ lw     $at, GOT_ro($gp)
/* 0A20 */ cvt.s.w $f4, $f18
/* 0A24 */ lwc1   $f6, %lo(ro_28)($at)
/* 0A28 */ mul.s  $f28, $f4, $f6
/* 0A2C */ nop
.LA30:
/* 0A30 */ lh     $t5, 0x62($s3)
/* 0A34 */ or     $s4, $zero, $zero
/* 0A38 */ lwc1   $f8, 0xA8($sp)
/* 0A3C */ blez   $t5, .LD60
/* 0A40 */ lwc1   $f10, 0xAC($sp)
/* 0A44 */ sub.s  $f16, $f8, $f10
/* 0A48 */ lui    $at, 0x437F
/* 0A4C */ mtc1   $at, $f26
/* 0A50 */ mtc1   $zero, $f24
/* 0A54 */ swc1   $f16, 0x6C($sp)
/* 0A58 */ or     $s2, $zero, $zero
/* 0A5C */ lw     $s1, 0x88($sp)
.LA60:
/* 0A60 */ lw     $t6, 0x4($s3)
/* 0A64 */ lwc1   $f6, 0xAC($sp)
/* 0A68 */ lwc1   $f10, 0x6C($sp)
/* 0A6C */ addu   $t7, $t6, $s2
/* 0A70 */ lh     $t8, 0x4($t7)
/* 0A74 */ lwc1   $f16, 0xA4($sp)
/* 0A78 */ lui    $at, 0x40A0
/* 0A7C */ mtc1   $t8, $f18
/* 0A80 */ addiu  $t0, $zero, 0x1
/* 0A84 */ cvt.s.w $f4, $f18
/* 0A88 */ sub.s  $f8, $f4, $f6
/* 0A8C */ mtc1   $at, $f4
/* 0A90 */ lui    $at, 0x4400
/* 0A94 */ div.s  $f22, $f8, $f10
/* 0A98 */ lwc1   $f8, 0xB0($sp)
/* 0A9C */ mtc1   $at, $f10
/* 0AA0 */ sub.s  $f18, $f16, $f22
/* 0AA4 */ lwc1   $f16, 0xB0($sp)
/* 0AA8 */ mul.s  $f6, $f18, $f4
/* 0AAC */ mtc1   $zero, $f18
/* 0AB0 */ mul.s  $f20, $f6, $f8
/* 0AB4 */ c.lt.s $f30, $f20
/* 0AB8 */ nop
/* 0ABC */ bc1fl  .LACC
/* 0AC0 */ c.lt.s $f20, $f24
/* 0AC4 */ mov.s  $f20, $f30
/* 0AC8 */ c.lt.s $f20, $f24
.LACC:
/* 0ACC */ nop
/* 0AD0 */ bc1f   .LADC
/* 0AD4 */ nop
/* 0AD8 */ mov.s  $f20, $f24
.LADC:
/* 0ADC */ mul.s  $f0, $f20, $f10
/* 0AE0 */ c.lt.s $f0, $f26
/* 0AE4 */ nop
/* 0AE8 */ bc1fl  .LAFC
/* 0AEC */ mov.s  $f2, $f26
/* 0AF0 */ b      .LAFC
/* 0AF4 */ mov.s  $f2, $f0
/* 0AF8 */ mov.s  $f2, $f26
.LAFC:
/* 0AFC */ c.eq.s $f16, $f18
/* 0B00 */ nop
/* 0B04 */ bc1fl  .LB18
/* 0B08 */ c.eq.s $f22, $f24
/* 0B0C */ mov.s  $f2, $f26
/* 0B10 */ mov.s  $f20, $f30
/* 0B14 */ c.eq.s $f22, $f24
.LB18:
/* 0B18 */ nop
/* 0B1C */ bc1fl  .LB30
/* 0B20 */ cfc1   $t9, $31
/* 0B24 */ b      .LBB0
/* 0B28 */ sb     $zero, 0xF($s1)
/* 0B2C */ cfc1   $t9, $31
.LB30:
/* 0B30 */ ctc1   $t0, $31
/* 0B34 */ lui    $at, 0x4F00
/* 0B38 */ cvt.w.s $f4, $f2
/* 0B3C */ cfc1   $t0, $31
/* 0B40 */ nop
/* 0B44 */ andi   $t0, $t0, 0x78
/* 0B48 */ beql   $t0, $zero, .LB98
/* 0B4C */ mfc1   $t0, $f4
/* 0B50 */ mtc1   $at, $f4
/* 0B54 */ addiu  $t0, $zero, 0x1
/* 0B58 */ sub.s  $f4, $f2, $f4
/* 0B5C */ ctc1   $t0, $31
/* 0B60 */ nop
/* 0B64 */ cvt.w.s $f4, $f4
/* 0B68 */ cfc1   $t0, $31
/* 0B6C */ nop
/* 0B70 */ andi   $t0, $t0, 0x78
/* 0B74 */ bnez   $t0, .LB8C
/* 0B78 */ nop
/* 0B7C */ mfc1   $t0, $f4
/* 0B80 */ lui    $at, 0x8000
/* 0B84 */ b      .LBA4
/* 0B88 */ or     $t0, $t0, $at
.LB8C:
/* 0B8C */ b      .LBA4
/* 0B90 */ addiu  $t0, $zero, -0x1
/* 0B94 */ mfc1   $t0, $f4
.LB98:
/* 0B98 */ nop
/* 0B9C */ bltz   $t0, .LB8C
/* 0BA0 */ nop
.LBA4:
/* 0BA4 */ ctc1   $t9, $31
/* 0BA8 */ sb     $t0, 0xF($s1)
/* 0BAC */ nop
.LBB0:
/* 0BB0 */ lwc1   $f6, 0x74($sp)
/* 0BB4 */ lw     $at, GOT_ro($gp)
/* 0BB8 */ addiu  $s0, $zero, 0x1
/* 0BBC */ add.s  $f8, $f22, $f6
/* 0BC0 */ lwc1   $f10, %lo(ro_2C)($at)
/* 0BC4 */ lui    $at, 0x4F00
/* 0BC8 */ mul.s  $f16, $f8, $f10
/* 0BCC */ cfc1   $t1, $31
/* 0BD0 */ ctc1   $s0, $31
/* 0BD4 */ nop
/* 0BD8 */ cvt.w.s $f18, $f16
/* 0BDC */ cfc1   $s0, $31
/* 0BE0 */ nop
/* 0BE4 */ andi   $s0, $s0, 0x78
/* 0BE8 */ beql   $s0, $zero, .LC38
/* 0BEC */ mfc1   $s0, $f18
/* 0BF0 */ mtc1   $at, $f18
/* 0BF4 */ addiu  $s0, $zero, 0x1
/* 0BF8 */ sub.s  $f18, $f16, $f18
/* 0BFC */ ctc1   $s0, $31
/* 0C00 */ nop
/* 0C04 */ cvt.w.s $f18, $f18
/* 0C08 */ cfc1   $s0, $31
/* 0C0C */ nop
/* 0C10 */ andi   $s0, $s0, 0x78
/* 0C14 */ bnez   $s0, .LC2C
/* 0C18 */ nop
/* 0C1C */ mfc1   $s0, $f18
/* 0C20 */ lui    $at, 0x8000
/* 0C24 */ b      .LC44
/* 0C28 */ or     $s0, $s0, $at
.LC2C:
/* 0C2C */ b      .LC44
/* 0C30 */ addiu  $s0, $zero, -0x1
/* 0C34 */ mfc1   $s0, $f18
.LC38:
/* 0C38 */ nop
/* 0C3C */ bltz   $s0, .LC2C
/* 0C40 */ nop
.LC44:
/* 0C44 */ sll    $t2, $s0, 16
/* 0C48 */ lw     $t9, GOT_sinCosF_B($gp)
/* 0C4C */ sra    $a0, $t2, 16
/* 0C50 */ or     $s0, $a0, $zero
/* 0C54 */ sll    $t4, $a0, 17
/* 0C58 */ ctc1   $t1, $31
/* 0C5C */ jalr   $t9
/* 0C60 */ sra    $a0, $t4, 16
/* 0C64 */ lw     $t6, 0x4($s3)
/* 0C68 */ lwc1   $f8, 0xB4($sp)
/* 0C6C */ lwc1   $f18, 0xBC($sp)
/* 0C70 */ addu   $t7, $t6, $s2
/* 0C74 */ lh     $t8, 0x2($t7)
/* 0C78 */ mul.s  $f10, $f20, $f8
/* 0C7C */ lw     $gp, 0x60($sp)
/* 0C80 */ mtc1   $t8, $f4
/* 0C84 */ sll    $a0, $s0, 16
/* 0C88 */ sra    $t1, $a0, 16
/* 0C8C */ or     $a0, $t1, $zero
/* 0C90 */ cvt.s.w $f6, $f4
/* 0C94 */ mul.s  $f4, $f0, $f18
/* 0C98 */ add.s  $f16, $f6, $f10
/* 0C9C */ add.s  $f8, $f4, $f16
/* 0CA0 */ trunc.w.s $f6, $f8
/* 0CA4 */ mfc1   $t0, $f6
/* 0CA8 */ nop
/* 0CAC */ sh     $t0, 0x2($s1)
/* 0CB0 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0CB4 */ jalr   $t9
/* 0CB8 */ nop
/* 0CBC */ lw     $t2, 0x4($s3)
/* 0CC0 */ lwc1   $f10, 0xB8($sp)
/* 0CC4 */ c.le.s $f28, $f22
/* 0CC8 */ addu   $t3, $t2, $s2
/* 0CCC */ lh     $t4, 0x0($t3)
/* 0CD0 */ mul.s  $f18, $f0, $f10
/* 0CD4 */ lw     $gp, 0x60($sp)
/* 0CD8 */ mtc1   $t4, $f4
/* 0CDC */ nop
/* 0CE0 */ cvt.s.w $f16, $f4
/* 0CE4 */ add.s  $f8, $f18, $f16
/* 0CE8 */ trunc.w.s $f6, $f8
/* 0CEC */ mfc1   $t6, $f6
/* 0CF0 */ nop
/* 0CF4 */ sh     $t6, 0x0($s1)
/* 0CF8 */ bc1f   .LD08
/* 0CFC */ lwc1   $f10, 0x7C($sp)
/* 0D00 */ b      .LD10
/* 0D04 */ sub.s  $f20, $f22, $f28
.LD08:
/* 0D08 */ sub.s  $f20, $f22, $f28
/* 0D0C */ neg.s  $f20, $f20
.LD10:
/* 0D10 */ c.lt.s $f20, $f10
/* 0D14 */ nop
/* 0D18 */ bc1fl  .LD34
/* 0D1C */ lw     $t8, 0x4($s3)
/* 0D20 */ sll    $s5, $s4, 16
/* 0D24 */ sra    $t7, $s5, 16
/* 0D28 */ swc1   $f20, 0x7C($sp)
/* 0D2C */ or     $s5, $t7, $zero
/* 0D30 */ lw     $t8, 0x4($s3)
.LD34:
/* 0D34 */ addu   $t9, $t8, $s2
/* 0D38 */ lbu    $t0, 0xF($t9)
/* 0D3C */ bnel   $t0, $zero, .LD4C
/* 0D40 */ lh     $t1, 0x62($s3)
/* 0D44 */ sb     $zero, 0xF($s1)
/* 0D48 */ lh     $t1, 0x62($s3)
.LD4C:
/* 0D4C */ addiu  $s4, $s4, 0x1
/* 0D50 */ addiu  $s2, $s2, 0x10
/* 0D54 */ slt    $at, $s4, $t1
/* 0D58 */ bnez   $at, .LA60
/* 0D5C */ addiu  $s1, $s1, 0x10
.LD60:
/* 0D60 */ lw     $a0, 0xC0($sp)
/* 0D64 */ sll    $v0, $s5, 4
/* 0D68 */ beql   $a0, $zero, .LE00
/* 0D6C */ lw     $ra, 0x64($sp)
/* 0D70 */ lw     $t2, 0x4($s3)
/* 0D74 */ lwc1   $f18, 0xAC($sp)
/* 0D78 */ lwc1   $f4, 0xA8($sp)
/* 0D7C */ addu   $t3, $t2, $v0
/* 0D80 */ lh     $t4, 0x4($t3)
/* 0D84 */ sub.s  $f2, $f4, $f18
/* 0D88 */ mtc1   $t4, $f16
/* 0D8C */ nop
/* 0D90 */ cvt.s.w $f8, $f16
/* 0D94 */ sub.s  $f6, $f8, $f18
/* 0D98 */ div.s  $f22, $f6, $f2
/* 0D9C */ mul.s  $f10, $f2, $f22
/* 0DA0 */ add.s  $f0, $f10, $f18
/* 0DA4 */ swc1   $f0, 0x14($a0)
/* 0DA8 */ lw     $t5, 0xA0($sp)
/* 0DAC */ lwc1   $f4, 0x8($t5)
/* 0DB0 */ mul.s  $f16, $f0, $f4
/* 0DB4 */ swc1   $f16, 0x14($a0)
/* 0DB8 */ lw     $t6, 0x88($sp)
/* 0DBC */ lw     $t8, 0xA0($sp)
/* 0DC0 */ addu   $v1, $t6, $v0
/* 0DC4 */ lh     $t7, 0x0($v1)
/* 0DC8 */ lwc1   $f10, 0x8($t8)
/* 0DCC */ mtc1   $t7, $f8
/* 0DD0 */ nop
/* 0DD4 */ cvt.s.w $f6, $f8
/* 0DD8 */ mul.s  $f18, $f6, $f10
/* 0DDC */ swc1   $f18, 0xC($a0)
/* 0DE0 */ lh     $t9, 0x2($v1)
/* 0DE4 */ lw     $t0, 0xA0($sp)
/* 0DE8 */ mtc1   $t9, $f4
/* 0DEC */ lwc1   $f8, 0x8($t0)
/* 0DF0 */ cvt.s.w $f16, $f4
/* 0DF4 */ mul.s  $f6, $f16, $f8
/* 0DF8 */ swc1   $f6, 0x10($a0)
/* 0DFC */ lw     $ra, 0x64($sp)
.LE00:
/* 0E00 */ ldc1   $f20, 0x18($sp)
/* 0E04 */ ldc1   $f22, 0x20($sp)
/* 0E08 */ ldc1   $f24, 0x28($sp)
/* 0E0C */ ldc1   $f26, 0x30($sp)
/* 0E10 */ ldc1   $f28, 0x38($sp)
/* 0E14 */ ldc1   $f30, 0x40($sp)
/* 0E18 */ lw     $s0, 0x48($sp)
/* 0E1C */ lw     $s1, 0x4C($sp)
/* 0E20 */ lw     $s2, 0x50($sp)
/* 0E24 */ lw     $s3, 0x54($sp)
/* 0E28 */ lw     $s4, 0x58($sp)
/* 0E2C */ lw     $s5, 0x5C($sp)
/* 0E30 */ jr     $ra
/* 0E34 */ addiu  $sp, $sp, 0xA0
/* 0E38 */ nop
/* 0E3C */ nop

dll_rodata
ro_0:
    .word 0xC7C35000  # -100000f
ro_4:
    .word 0x47C35000  # 100000f
jtbl_8:
    .gpword .L290
    .gpword .L37C
    .gpword .L490
    .gpword .L554
    .gpword .L6A0
    .gpword .L728
ro_20:
    .word 0x3F19999A  # 0.6f
ro_24:
    .word 0x3E4CCCCD  # 0.2f
ro_28:
    .word 0x3C23D70A  # 0.01f
ro_2C:
    .word 0x477FFF00  # 65535f

dll_data
data_0:
    .word 0x41A00000  # 20f
    .word 0x41A00000  # 20f
    .word 0x41200000  # 10f
    .word 0x03BD0000
    .word 0xC1400000  # -12f
    .word 0x00000080
    .word 0x00000000
    .word 0x42480000  # 50f
    .word 0x41A00000  # 20f
    .word 0x41200000  # 10f
    .word 0x03C90000
    .word 0x42BE0000  # 95f
    .word 0x00000028
    .word 0x00000000
    .word 0xFF0F002B
    .word 0x79FF0000
