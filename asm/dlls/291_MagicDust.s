# DLL 291 (id 0x8052): MagicDust (objects: MagicDustSmall, MagicDustMid, MagicDustLarge, MagicDustHuge)
# text 0x1020, rodata 0x20, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   MagicDust_ctor
dll_dtor   MagicDust_dtor
dll_export MagicDust_setup  # 0
dll_export MagicDust_control  # 1
dll_export MagicDust_update  # 2
dll_export MagicDust_print  # 3
dll_export MagicDust_free  # 4
dll_export MagicDust_getModelFlags  # 5
dll_export MagicDust_getStateSize  # 6
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import sinCosF_A, 0x14
got_import sinCosF_B, 0x18
got_import func_800267A4, 0x1C
got_import objGetPlayer, 0x20
got_import gDLL_objcollide, 0x24
got_import objPopMessage, 0x28
got_import gDLL_partfx, 0x2C
got_import D_8008C950, 0x30
got_import gDLL_amsfx, 0x34
got_import D_8008C958, 0x38
got_import gDLL_expgfx, 0x3C
got_import objMove, 0x40
got_import objDelete, 0x44
got_import objListRemove, 0x48
got_import sqrtf, 0x4C
got_import vec3fDistanceSquaredXZ, 0x50
got_import bitTableGet, 0x54
got_import gDLL_animseq, 0x58
got_import objSendMessage, 0x5C
got_import bitTableSet, 0x60
got_import objDrawModel, 0x64
dll_gp_relocs
    .word MagicDust_setup
    .word MagicDust_control
    .word MagicDust_print
    .word MagicDust_collect
dll_data_relocs
dll_got_end

dll_text

glabel MagicDust_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel MagicDust_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel MagicDust_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x58
/* 0028 */ sw     $s1, 0x24($sp)
/* 002C */ or     $s1, $a0, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $s0, 0x20($sp)
/* 003C */ sw     $a1, 0x5C($sp)
/* 0040 */ sw     $a2, 0x60($sp)
/* 0044 */ lw     $t9, GOT_mathRnd($gp)
/* 0048 */ lw     $s0, 0xB8($s1)
/* 004C */ addiu  $t6, $zero, 0x3
/* 0050 */ sb     $t6, 0x47($sp)
/* 0054 */ or     $a0, $zero, $zero
/* 0058 */ jalr   $t9
/* 005C */ ori    $a1, $zero, 0xFFFF
/* 0060 */ lw     $gp, 0x28($sp)
/* 0064 */ sw     $v0, 0x54($sp)
/* 0068 */ addiu  $a0, $zero, 0x27
/* 006C */ lw     $t9, GOT_mathRnd($gp)
/* 0070 */ addiu  $a1, $zero, 0x2C
/* 0074 */ jalr   $t9
/* 0078 */ nop
/* 007C */ mtc1   $v0, $f4
/* 0080 */ lui    $at, 0x42C8
/* 0084 */ mtc1   $at, $f8
/* 0088 */ cvt.s.w $f6, $f4
/* 008C */ lw     $gp, 0x28($sp)
/* 0090 */ lh     $a0, 0x56($sp)
/* 0094 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0098 */ sw     $a0, 0x38($sp)
/* 009C */ div.s  $f10, $f6, $f8
/* 00A0 */ jalr   $t9
/* 00A4 */ swc1   $f10, 0x50($sp)
/* 00A8 */ lwc1   $f16, 0x50($sp)
/* 00AC */ lw     $gp, 0x28($sp)
/* 00B0 */ lw     $a0, 0x38($sp)
/* 00B4 */ mul.s  $f18, $f0, $f16
/* 00B8 */ swc1   $f18, 0x24($s1)
/* 00BC */ lw     $t9, GOT_sinCosF_B($gp)
/* 00C0 */ jalr   $t9
/* 00C4 */ nop
/* 00C8 */ lwc1   $f4, 0x50($sp)
/* 00CC */ lw     $gp, 0x28($sp)
/* 00D0 */ addiu  $a0, $zero, 0x28
/* 00D4 */ mul.s  $f6, $f0, $f4
/* 00D8 */ addiu  $a1, $zero, 0x32
/* 00DC */ swc1   $f6, 0x2C($s1)
/* 00E0 */ lw     $t9, GOT_mathRnd($gp)
/* 00E4 */ jalr   $t9
/* 00E8 */ nop
/* 00EC */ mtc1   $v0, $f8
/* 00F0 */ lui    $at, 0x4248
/* 00F4 */ mtc1   $at, $f16
/* 00F8 */ cvt.s.w $f10, $f8
/* 00FC */ lw     $gp, 0x28($sp)
/* 0100 */ addiu  $at, $zero, 0x1
/* 0104 */ div.s  $f18, $f10, $f16
/* 0108 */ swc1   $f18, 0x28($s1)
/* 010C */ lw     $t7, 0x5C($sp)
/* 0110 */ lh     $v1, 0x2E($t7)
/* 0114 */ bnel   $v1, $at, .L138
/* 0118 */ addiu  $at, $zero, 0x2
/* 011C */ lbu    $t8, 0x272($s0)
/* 0120 */ addiu  $t0, $zero, 0x1
/* 0124 */ ori    $t9, $t8, 0x1
/* 0128 */ sb     $t9, 0x272($s0)
/* 012C */ b      .L1D8
/* 0130 */ sb     $t0, 0x36($s1)
/* 0134 */ addiu  $at, $zero, 0x2
.L138:
/* 0138 */ bnel   $v1, $at, .L1DC
/* 013C */ lw     $t4, 0x5C($sp)
/* 0140 */ lbu    $t1, 0x272($s0)
/* 0144 */ addiu  $t3, $zero, 0x1
/* 0148 */ or     $a0, $s1, $zero
/* 014C */ ori    $t2, $t1, 0x1
/* 0150 */ sb     $t2, 0x272($s0)
/* 0154 */ sb     $t3, 0x36($s1)
/* 0158 */ lw     $t9, GOT_func_800267A4($gp)
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ lui    $at, 0x42F0
/* 0168 */ mtc1   $at, $f0
/* 016C */ mtc1   $zero, $f4
/* 0170 */ lw     $gp, 0x28($sp)
/* 0174 */ c.eq.s $f4, $f0
/* 0178 */ nop
/* 017C */ bc1tl  .L1DC
/* 0180 */ lw     $t4, 0x5C($sp)
/* 0184 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0188 */ jalr   $t9
/* 018C */ nop
/* 0190 */ lwc1   $f6, 0xC($v0)
/* 0194 */ lwc1   $f8, 0xC($s1)
/* 0198 */ lui    $at, 0x42F0
/* 019C */ mtc1   $at, $f0
/* 01A0 */ sub.s  $f10, $f6, $f8
/* 01A4 */ lw     $gp, 0x28($sp)
/* 01A8 */ lwc1   $f4, 0x10($s1)
/* 01AC */ div.s  $f16, $f10, $f0
/* 01B0 */ swc1   $f16, 0x24($s1)
/* 01B4 */ lwc1   $f18, 0x10($v0)
/* 01B8 */ lwc1   $f16, 0x14($s1)
/* 01BC */ sub.s  $f6, $f18, $f4
/* 01C0 */ div.s  $f8, $f6, $f0
/* 01C4 */ swc1   $f8, 0x28($s1)
/* 01C8 */ lwc1   $f10, 0x14($v0)
/* 01CC */ sub.s  $f18, $f10, $f16
/* 01D0 */ div.s  $f4, $f18, $f0
/* 01D4 */ swc1   $f4, 0x2C($s1)
.L1D8:
/* 01D8 */ lw     $t4, 0x5C($sp)
.L1DC:
/* 01DC */ lw     $t7, 0x50($s1)
/* 01E0 */ addiu  $t9, $zero, 0x64
/* 01E4 */ lbu    $t5, 0x26($t4)
/* 01E8 */ addiu  $t2, $zero, 0x54D
/* 01EC */ addiu  $t3, $zero, 0x549
/* 01F0 */ sb     $t5, 0xAD($s1)
/* 01F4 */ lb     $t6, 0xAD($s1)
/* 01F8 */ lb     $t8, 0x5D($t7)
/* 01FC */ addiu  $t4, $zero, 0xB2A
/* 0200 */ addiu  $t5, $zero, 0x5B0
/* 0204 */ slt    $at, $t6, $t8
/* 0208 */ bnel   $at, $zero, .L218
/* 020C */ lw     $v0, 0x64($s1)
/* 0210 */ sb     $zero, 0xAD($s1)
/* 0214 */ lw     $v0, 0x64($s1)
.L218:
/* 0218 */ beql   $v0, $zero, .L244
/* 021C */ lh     $v0, 0x46($s1)
/* 0220 */ sb     $t9, 0x3A($v0)
/* 0224 */ lw     $t1, 0x64($s1)
/* 0228 */ addiu  $t0, $zero, 0x96
/* 022C */ sb     $t0, 0x3B($t1)
/* 0230 */ lw     $v0, 0x64($s1)
/* 0234 */ lwc1   $f0, 0x2C($v0)
/* 0238 */ add.s  $f6, $f0, $f0
/* 023C */ swc1   $f6, 0x2C($v0)
/* 0240 */ lh     $v0, 0x46($s1)
.L244:
/* 0244 */ addiu  $at, $zero, 0x2C4
/* 0248 */ beq    $v0, $at, .L278
/* 024C */ addiu  $at, $zero, 0x2CD
/* 0250 */ beq    $v0, $at, .L28C
/* 0254 */ addiu  $t7, $zero, 0x54E
/* 0258 */ addiu  $at, $zero, 0x2CE
/* 025C */ beq    $v0, $at, .L2AC
/* 0260 */ addiu  $t0, $zero, 0x54F
/* 0264 */ addiu  $at, $zero, 0x2CF
/* 0268 */ beq    $v0, $at, .L2CC
/* 026C */ addiu  $t4, $zero, 0x550
/* 0270 */ b      .L2D0
/* 0274 */ addiu  $t5, $zero, 0x54C
.L278:
/* 0278 */ sh     $t2, 0x26A($s0)
/* 027C */ sh     $t3, 0x268($s0)
/* 0280 */ sh     $t4, 0x26C($s0)
/* 0284 */ b      .L2E8
/* 0288 */ sh     $t5, 0x26E($s0)
.L28C:
/* 028C */ addiu  $t6, $zero, 0x54A
/* 0290 */ addiu  $t8, $zero, 0xB6B
/* 0294 */ addiu  $t9, $zero, 0x5B1
/* 0298 */ sh     $t7, 0x26A($s0)
/* 029C */ sh     $t6, 0x268($s0)
/* 02A0 */ sh     $t8, 0x26C($s0)
/* 02A4 */ b      .L2E8
/* 02A8 */ sh     $t9, 0x26E($s0)
.L2AC:
/* 02AC */ addiu  $t1, $zero, 0x54B
/* 02B0 */ addiu  $t2, $zero, 0xB6C
/* 02B4 */ addiu  $t3, $zero, 0x5B2
/* 02B8 */ sh     $t0, 0x26A($s0)
/* 02BC */ sh     $t1, 0x268($s0)
/* 02C0 */ sh     $t2, 0x26C($s0)
/* 02C4 */ b      .L2E8
/* 02C8 */ sh     $t3, 0x26E($s0)
.L2CC:
/* 02CC */ addiu  $t5, $zero, 0x54C
.L2D0:
/* 02D0 */ addiu  $t7, $zero, 0xB6D
/* 02D4 */ addiu  $t6, $zero, 0x5B3
/* 02D8 */ sh     $t4, 0x26A($s0)
/* 02DC */ sh     $t5, 0x268($s0)
/* 02E0 */ sh     $t7, 0x26C($s0)
/* 02E4 */ sh     $t6, 0x26E($s0)
.L2E8:
/* 02E8 */ lw     $t8, 0x54($s1)
/* 02EC */ lh     $t9, 0x52($t8)
/* 02F0 */ mtc1   $t9, $f8
/* 02F4 */ nop
/* 02F8 */ cvt.s.w $f10, $f8
/* 02FC */ swc1   $f10, 0x260($s0)
/* 0300 */ lh     $t0, 0x6($s1)
/* 0304 */ andi   $t1, $t0, 0x2000
/* 0308 */ beql   $t1, $zero, .L3A0
/* 030C */ lhu    $t0, 0xB0($s1)
/* 0310 */ lw     $t2, GOT_gDLL_objcollide($gp)
/* 0314 */ lui    $a2, 0x4
/* 0318 */ ori    $a2, $a2, 0x7
/* 031C */ lw     $t2, 0x0($t2)
/* 0320 */ or     $a0, $s0, $zero
/* 0324 */ or     $a1, $zero, $zero
/* 0328 */ lw     $t3, 0x0($t2)
/* 032C */ or     $a3, $zero, $zero
/* 0330 */ lw     $t9, 0x4($t3)  # gDLL_objcollide[0]
/* 0334 */ jalr   $t9
/* 0338 */ nop
/* 033C */ lw     $gp, 0x28($sp)
/* 0340 */ addiu  $t4, $sp, 0x47
/* 0344 */ sw     $t4, 0x10($sp)
/* 0348 */ lw     $t5, GOT_gDLL_objcollide($gp)
/* 034C */ lw     $a2, GOT_data($gp)
/* 0350 */ or     $a0, $s0, $zero
/* 0354 */ lw     $t5, 0x0($t5)
/* 0358 */ addiu  $a1, $zero, 0x1
/* 035C */ addiu  $a3, $s0, 0x260
/* 0360 */ lw     $t7, 0x0($t5)
/* 0364 */ addiu  $a2, $a2, %lo(data_0)
/* 0368 */ lw     $t9, 0xC($t7)  # gDLL_objcollide[2]
/* 036C */ jalr   $t9
/* 0370 */ nop
/* 0374 */ lw     $gp, 0x28($sp)
/* 0378 */ or     $a0, $s1, $zero
/* 037C */ or     $a1, $s0, $zero
/* 0380 */ lw     $t6, GOT_gDLL_objcollide($gp)
/* 0384 */ lw     $t6, 0x0($t6)
/* 0388 */ lw     $t8, 0x0($t6)
/* 038C */ lw     $t9, 0x20($t8)  # gDLL_objcollide[7]
/* 0390 */ jalr   $t9
/* 0394 */ nop
/* 0398 */ lw     $gp, 0x28($sp)
/* 039C */ lhu    $t0, 0xB0($s1)
.L3A0:
/* 03A0 */ lui    $at, 0x44E1
/* 03A4 */ ori    $t1, $t0, 0x2000
/* 03A8 */ sh     $t1, 0xB0($s1)
/* 03AC */ lbu    $v0, 0x272($s0)
/* 03B0 */ andi   $t2, $v0, 0x1
/* 03B4 */ beql   $t2, $zero, .L3D0
/* 03B8 */ mtc1   $at, $f18
/* 03BC */ lui    $at, 0x4270
/* 03C0 */ mtc1   $at, $f16
/* 03C4 */ b      .L3DC
/* 03C8 */ swc1   $f16, 0x264($s0)
/* 03CC */ mtc1   $at, $f18
.L3D0:
/* 03D0 */ ori    $t3, $v0, 0x4
/* 03D4 */ sb     $t3, 0x272($s0)
/* 03D8 */ swc1   $f18, 0x264($s0)
.L3DC:
/* 03DC */ lw     $ra, 0x2C($sp)
/* 03E0 */ lw     $s0, 0x20($sp)
/* 03E4 */ lw     $s1, 0x24($sp)
/* 03E8 */ jr     $ra
/* 03EC */ addiu  $sp, $sp, 0x58

# export 1
glabel MagicDust_control
/* 03F0 */ lui    $gp, 0x0
/* 03F4 */ ori    $gp, $gp, 0x0
/* 03F8 */ nop
/* 03FC */ addiu  $sp, $sp, -0xA0
/* 0400 */ sw     $s0, 0x28($sp)
/* 0404 */ or     $s0, $a0, $zero
/* 0408 */ sw     $ra, 0x34($sp)
/* 040C */ sw     $gp, 0x30($sp)
/* 0410 */ sw     $s1, 0x2C($sp)
/* 0414 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0418 */ jalr   $t9
/* 041C */ nop
/* 0420 */ sw     $v0, 0x9C($sp)
/* 0424 */ lw     $s1, 0xB8($s0)
/* 0428 */ lw     $gp, 0x30($sp)
/* 042C */ or     $a0, $s0, $zero
/* 0430 */ lbu    $v1, 0x272($s1)
/* 0434 */ andi   $t0, $v1, 0x10
/* 0438 */ beql   $t0, $zero, .L4CC
/* 043C */ lw     $t6, 0xDC($s0)
/* 0440 */ lw     $t9, GOT_objPopMessage($gp)
/* 0444 */ addiu  $a1, $sp, 0x4C
/* 0448 */ or     $a2, $zero, $zero
/* 044C */ jalr   $t9
/* 0450 */ or     $a3, $zero, $zero
/* 0454 */ beqz   $v0, .L4B8
/* 0458 */ lw     $gp, 0x30($sp)
.L45C:
/* 045C */ lw     $t2, 0x4C($sp)
/* 0460 */ lui    $at, 0x7
/* 0464 */ ori    $at, $at, 0xB
/* 0468 */ bne    $t2, $at, .L498
/* 046C */ nop
/* 0470 */ lw     $t9, GOT_text($gp)
/* 0474 */ or     $a0, $s0, $zero
/* 0478 */ lw     $a1, 0x9C($sp)
/* 047C */ addiu  $t9, $t9, %lo(MagicDust_collect)
/* 0480 */ jalr   $t9
/* 0484 */ or     $a2, $s1, $zero
/* 0488 */ lbu    $t3, 0x272($s1)
/* 048C */ lw     $gp, 0x30($sp)
/* 0490 */ andi   $t4, $t3, 0xFFEF
/* 0494 */ sb     $t4, 0x272($s1)
.L498:
/* 0498 */ lw     $t9, GOT_objPopMessage($gp)
/* 049C */ or     $a0, $s0, $zero
/* 04A0 */ addiu  $a1, $sp, 0x4C
/* 04A4 */ or     $a2, $zero, $zero
/* 04A8 */ jalr   $t9
/* 04AC */ or     $a3, $zero, $zero
/* 04B0 */ bnez   $v0, .L45C
/* 04B4 */ lw     $gp, 0x30($sp)
.L4B8:
/* 04B8 */ lbu    $v1, 0x272($s1)
/* 04BC */ andi   $t5, $v1, 0x10
/* 04C0 */ bnel   $t5, $zero, .LEEC
/* 04C4 */ lw     $ra, 0x34($sp)
/* 04C8 */ lw     $t6, 0xDC($s0)
.L4CC:
/* 04CC */ addiu  $t7, $zero, -0x1
/* 04D0 */ addiu  $t8, $sp, 0x52
/* 04D4 */ bnel   $t6, $zero, .L5B8
/* 04D8 */ andi   $t3, $v1, 0x2
/* 04DC */ lw     $t1, GOT_gDLL_partfx($gp)
/* 04E0 */ sb     $zero, 0x52($sp)
/* 04E4 */ lhu    $a1, 0x26A($s1)
/* 04E8 */ lw     $t1, 0x0($t1)
/* 04EC */ sw     $t8, 0x14($sp)
/* 04F0 */ sw     $t7, 0x10($sp)
/* 04F4 */ lw     $t9, 0x0($t1)
/* 04F8 */ lui    $a3, 0x1
/* 04FC */ ori    $a3, $a3, 0x2
/* 0500 */ lw     $t9, 0x8($t9)  # gDLL_partfx[1]
/* 0504 */ or     $a0, $s0, $zero
/* 0508 */ or     $a2, $zero, $zero
/* 050C */ jalr   $t9
/* 0510 */ nop
/* 0514 */ lw     $gp, 0x30($sp)
/* 0518 */ addiu  $t0, $zero, 0x1
/* 051C */ sb     $t0, 0x52($sp)
/* 0520 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 0524 */ lhu    $a1, 0x26A($s1)
/* 0528 */ addiu  $t2, $zero, -0x1
/* 052C */ lw     $t4, 0x0($t4)
/* 0530 */ addiu  $t3, $sp, 0x52
/* 0534 */ sw     $t3, 0x14($sp)
/* 0538 */ sw     $t2, 0x10($sp)
/* 053C */ lw     $t5, 0x0($t4)
/* 0540 */ lui    $a3, 0x1
/* 0544 */ ori    $a3, $a3, 0x2
/* 0548 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 054C */ or     $a0, $s0, $zero
/* 0550 */ or     $a2, $zero, $zero
/* 0554 */ jalr   $t9
/* 0558 */ nop
/* 055C */ lw     $gp, 0x30($sp)
/* 0560 */ addiu  $t6, $zero, 0x2
/* 0564 */ sb     $t6, 0x52($sp)
/* 0568 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 056C */ lhu    $a1, 0x26A($s1)
/* 0570 */ addiu  $t7, $zero, -0x1
/* 0574 */ lw     $t1, 0x0($t1)
/* 0578 */ addiu  $t8, $sp, 0x52
/* 057C */ sw     $t8, 0x14($sp)
/* 0580 */ sw     $t7, 0x10($sp)
/* 0584 */ lw     $t0, 0x0($t1)
/* 0588 */ lui    $a3, 0x1
/* 058C */ ori    $a3, $a3, 0x2
/* 0590 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 0594 */ or     $a0, $s0, $zero
/* 0598 */ or     $a2, $zero, $zero
/* 059C */ jalr   $t9
/* 05A0 */ nop
/* 05A4 */ lw     $gp, 0x30($sp)
/* 05A8 */ addiu  $t2, $zero, 0x1
/* 05AC */ sw     $t2, 0xDC($s0)
/* 05B0 */ lbu    $v1, 0x272($s1)
/* 05B4 */ andi   $t3, $v1, 0x2
.L5B8:
/* 05B8 */ beql   $t3, $zero, .L64C
/* 05BC */ lh     $t5, 0x6($s0)
/* 05C0 */ lw     $v0, GOT_D_8008C950($gp)
/* 05C4 */ lh     $t4, 0x0($s0)
/* 05C8 */ lbu    $t5, 0x0($v0)
/* 05CC */ sll    $t6, $t5, 8
/* 05D0 */ addu   $t7, $t4, $t6
/* 05D4 */ sh     $t7, 0x0($s0)
/* 05D8 */ lh     $t8, 0x270($s1)
/* 05DC */ lbu    $t1, 0x0($v0)
/* 05E0 */ subu   $t0, $t8, $t1
/* 05E4 */ sh     $t0, 0x270($s1)
/* 05E8 */ lh     $t9, 0x270($s1)
/* 05EC */ bgezl  $t9, .L64C
/* 05F0 */ lh     $t5, 0x6($s0)
/* 05F4 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 05F8 */ sw     $zero, 0x10($sp)
/* 05FC */ sw     $zero, 0x14($sp)
/* 0600 */ lw     $t2, 0x0($t2)
/* 0604 */ sw     $zero, 0x18($sp)
/* 0608 */ or     $a0, $s0, $zero
/* 060C */ lw     $t3, 0x0($t2)
/* 0610 */ addiu  $a1, $zero, 0xBA1
/* 0614 */ addiu  $a2, $zero, 0x7F
/* 0618 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 061C */ or     $a3, $zero, $zero
/* 0620 */ jalr   $t9
/* 0624 */ nop
/* 0628 */ lw     $gp, 0x30($sp)
/* 062C */ addiu  $a0, $zero, 0xF0
/* 0630 */ addiu  $a1, $zero, 0x12C
/* 0634 */ lw     $t9, GOT_mathRnd($gp)
/* 0638 */ jalr   $t9
/* 063C */ nop
/* 0640 */ lw     $gp, 0x30($sp)
/* 0644 */ sh     $v0, 0x270($s1)
/* 0648 */ lh     $t5, 0x6($s0)
.L64C:
/* 064C */ andi   $t4, $t5, 0x2000
/* 0650 */ beql   $t4, $zero, .LD14
/* 0654 */ lw     $t1, 0x9C($sp)
/* 0658 */ lw     $t6, 0xC4($s0)
/* 065C */ beql   $t6, $zero, .L6A0
/* 0660 */ lw     $v0, 0x64($s0)
/* 0664 */ lw     $v0, 0x64($s0)
/* 0668 */ lw     $t1, GOT_gDLL_objcollide($gp)
/* 066C */ or     $a0, $s0, $zero
/* 0670 */ lw     $t7, 0x30($v0)
/* 0674 */ or     $a1, $s1, $zero
/* 0678 */ ori    $t8, $t7, 0x1000
/* 067C */ sw     $t8, 0x30($v0)
/* 0680 */ lw     $t1, 0x0($t1)
/* 0684 */ lw     $t0, 0x0($t1)
/* 0688 */ lw     $t9, 0x20($t0)  # gDLL_objcollide[7]
/* 068C */ jalr   $t9
/* 0690 */ nop
/* 0694 */ b      .LEE8
/* 0698 */ lw     $gp, 0x30($sp)
/* 069C */ lw     $v0, 0x64($s0)
.L6A0:
/* 06A0 */ addiu  $at, $zero, -0x1001
/* 06A4 */ addiu  $t5, $zero, 0x1
/* 06A8 */ lw     $t2, 0x30($v0)
/* 06AC */ and    $t3, $t2, $at
/* 06B0 */ sw     $t3, 0x30($v0)
/* 06B4 */ lbu    $v1, 0x272($s1)
/* 06B8 */ sb     $t5, 0x257($s1)
/* 06BC */ andi   $t4, $v1, 0x3
/* 06C0 */ bnez   $t4, .L710
/* 06C4 */ nop
/* 06C8 */ lw     $at, GOT_ro($gp)
/* 06CC */ lwc1   $f18, 0x24($s0)
/* 06D0 */ lwc1   $f8, 0x2C($s0)
/* 06D4 */ lwc1   $f0, %lo(ro_0)($at)
/* 06D8 */ lw     $at, GOT_ro($gp)
/* 06DC */ mul.s  $f4, $f18, $f0
/* 06E0 */ nop
/* 06E4 */ mul.s  $f10, $f8, $f0
/* 06E8 */ swc1   $f4, 0x24($s0)
/* 06EC */ lwc1   $f4, 0x28($s0)
/* 06F0 */ swc1   $f10, 0x2C($s0)
/* 06F4 */ lwc1   $f16, %lo(ro_4)($at)
/* 06F8 */ lw     $at, GOT_D_8008C958($gp)
/* 06FC */ lwc1   $f6, 0x0($at)
/* 0700 */ mul.s  $f18, $f16, $f6
/* 0704 */ sub.s  $f8, $f4, $f18
/* 0708 */ swc1   $f8, 0x28($s0)
/* 070C */ lbu    $v1, 0x272($s1)
.L710:
/* 0710 */ lw     $at, GOT_D_8008C958($gp)
/* 0714 */ lwc1   $f10, 0x264($s1)
/* 0718 */ andi   $t6, $v1, 0x1
/* 071C */ lwc1   $f16, 0x0($at)
/* 0720 */ andi   $t1, $v1, 0x4
/* 0724 */ sub.s  $f6, $f10, $f16
/* 0728 */ beqz   $t6, .L7F4
/* 072C */ swc1   $f6, 0x264($s1)
/* 0730 */ mtc1   $zero, $f4
/* 0734 */ lwc1   $f18, 0x264($s1)
/* 0738 */ andi   $t8, $v1, 0xFFFE
/* 073C */ ori    $t1, $t8, 0x4
/* 0740 */ c.le.s $f18, $f4
/* 0744 */ lui    $at, 0x44E1
/* 0748 */ addiu  $t0, $zero, 0xFF
/* 074C */ bc1fl  .L76C
/* 0750 */ lw     $t9, 0x30($s0)
/* 0754 */ mtc1   $at, $f8
/* 0758 */ sb     $t8, 0x272($s1)
/* 075C */ sb     $t1, 0x272($s1)
/* 0760 */ swc1   $f8, 0x264($s1)
/* 0764 */ sb     $t0, 0x36($s0)
/* 0768 */ lw     $t9, 0x30($s0)
.L76C:
/* 076C */ bnel   $t9, $zero, .L7E8
/* 0770 */ lbu    $v1, 0x272($s1)
/* 0774 */ lw     $t3, GOT_gDLL_partfx($gp)
/* 0778 */ lhu    $a1, 0x268($s1)
/* 077C */ addiu  $t2, $zero, -0x1
/* 0780 */ lw     $t3, 0x0($t3)
/* 0784 */ sw     $t2, 0x10($sp)
/* 0788 */ sw     $zero, 0x14($sp)
/* 078C */ lw     $t5, 0x0($t3)
/* 0790 */ or     $a0, $s0, $zero
/* 0794 */ or     $a2, $zero, $zero
/* 0798 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 079C */ addiu  $a3, $zero, 0x1
/* 07A0 */ jalr   $t9
/* 07A4 */ nop
/* 07A8 */ lw     $gp, 0x30($sp)
/* 07AC */ lhu    $a1, 0x268($s1)
/* 07B0 */ addiu  $t4, $zero, -0x1
/* 07B4 */ lw     $t6, GOT_gDLL_partfx($gp)
/* 07B8 */ sw     $t4, 0x10($sp)
/* 07BC */ sw     $zero, 0x14($sp)
/* 07C0 */ lw     $t6, 0x0($t6)
/* 07C4 */ or     $a0, $s0, $zero
/* 07C8 */ or     $a2, $zero, $zero
/* 07CC */ lw     $t7, 0x0($t6)
/* 07D0 */ addiu  $a3, $zero, 0x1
/* 07D4 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 07D8 */ jalr   $t9
/* 07DC */ nop
/* 07E0 */ lw     $gp, 0x30($sp)
/* 07E4 */ lbu    $v1, 0x272($s1)
.L7E8:
/* 07E8 */ andi   $t8, $v1, 0x3
/* 07EC */ b      .L9A8
/* 07F0 */ or     $v1, $t8, $zero
.L7F4:
/* 07F4 */ beql   $t1, $zero, .L948
/* 07F8 */ mtc1   $zero, $f4
/* 07FC */ mtc1   $zero, $f10
/* 0800 */ lwc1   $f16, 0x264($s1)
/* 0804 */ andi   $t2, $v1, 0xFFFB
/* 0808 */ ori    $t3, $t2, 0x8
/* 080C */ c.le.s $f16, $f10
/* 0810 */ lui    $at, 0x4334
/* 0814 */ bc1f   .L8F0
/* 0818 */ nop
/* 081C */ mtc1   $at, $f6
/* 0820 */ lw     $t5, GOT_gDLL_expgfx($gp)
/* 0824 */ sb     $t2, 0x272($s1)
/* 0828 */ sb     $t3, 0x272($s1)
/* 082C */ swc1   $f6, 0x264($s1)
/* 0830 */ lw     $t5, 0x0($t5)
/* 0834 */ or     $a0, $s0, $zero
/* 0838 */ lw     $t4, 0x0($t5)
/* 083C */ lw     $t9, 0x18($t4)  # gDLL_expgfx[5]
/* 0840 */ jalr   $t9
/* 0844 */ nop
/* 0848 */ lw     $t6, 0x30($s0)
/* 084C */ lw     $gp, 0x30($sp)
/* 0850 */ addiu  $v1, $zero, 0x1E
/* 0854 */ bnez   $t6, .L8B0
/* 0858 */ nop
/* 085C */ sb     $v1, 0x53($sp)
.L860:
/* 0860 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 0864 */ lhu    $a1, 0x268($s1)
/* 0868 */ addiu  $t7, $zero, -0x1
/* 086C */ lw     $t1, 0x0($t1)
/* 0870 */ addiu  $t8, $sp, 0x53
/* 0874 */ sw     $t8, 0x14($sp)
/* 0878 */ sw     $t7, 0x10($sp)
/* 087C */ lw     $t0, 0x0($t1)
/* 0880 */ or     $a0, $s0, $zero
/* 0884 */ or     $a2, $zero, $zero
/* 0888 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 088C */ addiu  $a3, $zero, 0x1
/* 0890 */ jalr   $t9
/* 0894 */ nop
/* 0898 */ lbu    $v1, 0x53($sp)
/* 089C */ lw     $gp, 0x30($sp)
/* 08A0 */ addiu  $v1, $v1, -0x1
/* 08A4 */ andi   $t2, $v1, 0xFF
/* 08A8 */ bnez   $t2, .L860
/* 08AC */ sb     $t2, 0x53($sp)
.L8B0:
/* 08B0 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 08B4 */ addiu  $t3, $zero, 0x1
/* 08B8 */ sb     $t3, 0x36($s0)
/* 08BC */ lw     $t5, 0x0($t5)
/* 08C0 */ sw     $zero, 0x18($sp)
/* 08C4 */ sw     $zero, 0x14($sp)
/* 08C8 */ sw     $zero, 0x10($sp)
/* 08CC */ lw     $t4, 0x0($t5)
/* 08D0 */ or     $a0, $s0, $zero
/* 08D4 */ addiu  $a1, $zero, 0xB2B
/* 08D8 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 08DC */ addiu  $a2, $zero, 0x7F
/* 08E0 */ or     $a3, $zero, $zero
/* 08E4 */ jalr   $t9
/* 08E8 */ nop
/* 08EC */ lw     $gp, 0x30($sp)
.L8F0:
/* 08F0 */ lw     $at, GOT_D_8008C958($gp)
/* 08F4 */ lwc1   $f4, 0x24($s0)
/* 08F8 */ lwc1   $f8, 0x28($s0)
/* 08FC */ lwc1   $f0, 0x0($at)
/* 0900 */ lwc1   $f16, 0x2C($s0)
/* 0904 */ lw     $t9, GOT_objMove($gp)
/* 0908 */ mul.s  $f18, $f4, $f0
/* 090C */ or     $a0, $s0, $zero
/* 0910 */ mul.s  $f10, $f8, $f0
/* 0914 */ nop
/* 0918 */ mul.s  $f6, $f16, $f0
/* 091C */ mfc1   $a1, $f18
/* 0920 */ mfc1   $a2, $f10
/* 0924 */ mfc1   $a3, $f6
/* 0928 */ jalr   $t9
/* 092C */ nop
/* 0930 */ lbu    $v1, 0x272($s1)
/* 0934 */ lw     $gp, 0x30($sp)
/* 0938 */ andi   $t6, $v1, 0x3
/* 093C */ b      .L9A8
/* 0940 */ or     $v1, $t6, $zero
/* 0944 */ mtc1   $zero, $f4
.L948:
/* 0948 */ lwc1   $f18, 0x264($s1)
/* 094C */ c.le.s $f18, $f4
/* 0950 */ nop
/* 0954 */ bc1fl  .LEEC
/* 0958 */ lw     $ra, 0x34($sp)
/* 095C */ lh     $t7, 0x6($s0)
/* 0960 */ andi   $t8, $t7, 0x2000
/* 0964 */ beqz   $t8, .L984
/* 0968 */ nop
/* 096C */ lw     $t9, GOT_objDelete($gp)
/* 0970 */ or     $a0, $s0, $zero
/* 0974 */ jalr   $t9
/* 0978 */ nop
/* 097C */ b      .LEE8
/* 0980 */ lw     $gp, 0x30($sp)
.L984:
/* 0984 */ lw     $t9, GOT_objListRemove($gp)
/* 0988 */ or     $a0, $s0, $zero
/* 098C */ jalr   $t9
/* 0990 */ nop
/* 0994 */ lh     $t1, 0x6($s0)
/* 0998 */ lw     $gp, 0x30($sp)
/* 099C */ ori    $t0, $t1, 0x4000
/* 09A0 */ b      .LEE8
/* 09A4 */ sh     $t0, 0x6($s0)
.L9A8:
/* 09A8 */ bnel   $v1, $zero, .LD14
/* 09AC */ lw     $t1, 0x9C($sp)
/* 09B0 */ lw     $t2, GOT_gDLL_objcollide($gp)
/* 09B4 */ lw     $a2, GOT_D_8008C958($gp)
/* 09B8 */ or     $a0, $s0, $zero
/* 09BC */ lw     $t2, 0x0($t2)
/* 09C0 */ or     $a1, $s1, $zero
/* 09C4 */ lw     $a2, 0x0($a2)
/* 09C8 */ lw     $t3, 0x0($t2)
/* 09CC */ lw     $t9, 0x10($t3)  # gDLL_objcollide[3]
/* 09D0 */ jalr   $t9
/* 09D4 */ nop
/* 09D8 */ lw     $gp, 0x30($sp)
/* 09DC */ or     $a0, $s0, $zero
/* 09E0 */ or     $a1, $s1, $zero
/* 09E4 */ lw     $t5, GOT_gDLL_objcollide($gp)
/* 09E8 */ lw     $t5, 0x0($t5)
/* 09EC */ lw     $t4, 0x0($t5)
/* 09F0 */ lw     $t9, 0x14($t4)  # gDLL_objcollide[4]
/* 09F4 */ jalr   $t9
/* 09F8 */ nop
/* 09FC */ lw     $gp, 0x30($sp)
/* 0A00 */ or     $a0, $s0, $zero
/* 0A04 */ or     $a1, $s1, $zero
/* 0A08 */ lw     $t6, GOT_gDLL_objcollide($gp)
/* 0A0C */ lw     $a2, GOT_D_8008C958($gp)
/* 0A10 */ lw     $t6, 0x0($t6)
/* 0A14 */ lw     $a2, 0x0($a2)
/* 0A18 */ lw     $t7, 0x0($t6)
/* 0A1C */ lw     $t9, 0x18($t7)  # gDLL_objcollide[5]
/* 0A20 */ jalr   $t9
/* 0A24 */ nop
/* 0A28 */ lb     $t8, 0x25D($s1)
/* 0A2C */ lw     $gp, 0x30($sp)
/* 0A30 */ beql   $t8, $zero, .LD14
/* 0A34 */ lw     $t1, 0x9C($sp)
/* 0A38 */ lwc1   $f8, 0x24($s0)
/* 0A3C */ lw     $t9, GOT_sqrtf($gp)
/* 0A40 */ neg.s  $f10, $f8
/* 0A44 */ swc1   $f10, 0x84($sp)
/* 0A48 */ lwc1   $f16, 0x28($s0)
/* 0A4C */ lwc1   $f8, 0x84($sp)
/* 0A50 */ neg.s  $f6, $f16
/* 0A54 */ mul.s  $f10, $f8, $f8
/* 0A58 */ swc1   $f6, 0x88($sp)
/* 0A5C */ lwc1   $f4, 0x2C($s0)
/* 0A60 */ lwc1   $f16, 0x88($sp)
/* 0A64 */ neg.s  $f18, $f4
/* 0A68 */ mul.s  $f6, $f16, $f16
/* 0A6C */ swc1   $f18, 0x8C($sp)
/* 0A70 */ lwc1   $f18, 0x8C($sp)
/* 0A74 */ mul.s  $f8, $f18, $f18
/* 0A78 */ add.s  $f4, $f10, $f6
/* 0A7C */ jalr   $t9
/* 0A80 */ add.s  $f12, $f8, $f4
/* 0A84 */ lui    $at, 0x3F00
/* 0A88 */ mtc1   $at, $f16
/* 0A8C */ lw     $gp, 0x30($sp)
/* 0A90 */ mov.s  $f12, $f0
/* 0A94 */ c.lt.s $f16, $f0
/* 0A98 */ mov.s  $f2, $f0
/* 0A9C */ lui    $at, 0x4000
/* 0AA0 */ bc1fl  .LB94
/* 0AA4 */ mtc1   $zero, $f8
/* 0AA8 */ mtc1   $at, $f14
/* 0AAC */ lui    $at, 0x4200
/* 0AB0 */ mtc1   $at, $f10
/* 0AB4 */ c.lt.s $f14, $f0
/* 0AB8 */ lui    $at, 0x4F00
/* 0ABC */ bc1f   .LAC8
/* 0AC0 */ nop
/* 0AC4 */ mov.s  $f2, $f14
.LAC8:
/* 0AC8 */ mul.s  $f6, $f2, $f10
/* 0ACC */ addiu  $a2, $zero, 0x1
/* 0AD0 */ or     $a0, $s0, $zero
/* 0AD4 */ addiu  $a1, $zero, 0x66E
/* 0AD8 */ cfc1   $t1, $31
/* 0ADC */ ctc1   $a2, $31
/* 0AE0 */ nop
/* 0AE4 */ cvt.w.s $f18, $f6
/* 0AE8 */ cfc1   $a2, $31
/* 0AEC */ nop
/* 0AF0 */ andi   $a2, $a2, 0x78
/* 0AF4 */ beql   $a2, $zero, .LB44
/* 0AF8 */ mfc1   $a2, $f18
/* 0AFC */ mtc1   $at, $f18
/* 0B00 */ addiu  $a2, $zero, 0x1
/* 0B04 */ sub.s  $f18, $f6, $f18
/* 0B08 */ ctc1   $a2, $31
/* 0B0C */ nop
/* 0B10 */ cvt.w.s $f18, $f18
/* 0B14 */ cfc1   $a2, $31
/* 0B18 */ nop
/* 0B1C */ andi   $a2, $a2, 0x78
/* 0B20 */ bnez   $a2, .LB38
/* 0B24 */ nop
/* 0B28 */ mfc1   $a2, $f18
/* 0B2C */ lui    $at, 0x8000
/* 0B30 */ b      .LB50
/* 0B34 */ or     $a2, $a2, $at
.LB38:
/* 0B38 */ b      .LB50
/* 0B3C */ addiu  $a2, $zero, -0x1
/* 0B40 */ mfc1   $a2, $f18
.LB44:
/* 0B44 */ nop
/* 0B48 */ bltz   $a2, .LB38
/* 0B4C */ nop
.LB50:
/* 0B50 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0B54 */ sw     $zero, 0x10($sp)
/* 0B58 */ sw     $zero, 0x14($sp)
/* 0B5C */ lw     $t2, 0x0($t2)
/* 0B60 */ sw     $zero, 0x18($sp)
/* 0B64 */ swc1   $f12, 0x68($sp)
/* 0B68 */ lw     $t3, 0x0($t2)
/* 0B6C */ ctc1   $t1, $31
/* 0B70 */ andi   $t0, $a2, 0xFF
/* 0B74 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0B78 */ or     $a2, $t0, $zero
/* 0B7C */ or     $a3, $zero, $zero
/* 0B80 */ jalr   $t9
/* 0B84 */ nop
/* 0B88 */ lw     $gp, 0x30($sp)
/* 0B8C */ lwc1   $f12, 0x68($sp)
/* 0B90 */ mtc1   $zero, $f8
.LB94:
/* 0B94 */ lui    $at, 0x3F80
/* 0B98 */ c.eq.s $f12, $f8
/* 0B9C */ nop
/* 0BA0 */ bc1tl  .LBE0
/* 0BA4 */ lwc1   $f16, 0x68($s1)
/* 0BA8 */ mtc1   $at, $f4
/* 0BAC */ lwc1   $f16, 0x84($sp)
/* 0BB0 */ lwc1   $f6, 0x88($sp)
/* 0BB4 */ div.s  $f0, $f4, $f12
/* 0BB8 */ lwc1   $f8, 0x8C($sp)
/* 0BBC */ mul.s  $f10, $f16, $f0
/* 0BC0 */ nop
/* 0BC4 */ mul.s  $f18, $f6, $f0
/* 0BC8 */ nop
/* 0BCC */ mul.s  $f4, $f8, $f0
/* 0BD0 */ swc1   $f10, 0x84($sp)
/* 0BD4 */ swc1   $f18, 0x88($sp)
/* 0BD8 */ swc1   $f4, 0x8C($sp)
/* 0BDC */ lwc1   $f16, 0x68($s1)
.LBE0:
/* 0BE0 */ lwc1   $f18, 0x84($sp)
/* 0BE4 */ lw     $at, GOT_ro($gp)
/* 0BE8 */ swc1   $f16, 0x6C($sp)
/* 0BEC */ lwc1   $f10, 0x6C($s1)
/* 0BF0 */ lwc1   $f8, 0x6C($sp)
/* 0BF4 */ lwc1   $f16, 0x88($sp)
/* 0BF8 */ swc1   $f10, 0x70($sp)
/* 0BFC */ lwc1   $f6, 0x70($s1)
/* 0C00 */ mul.s  $f4, $f18, $f8
/* 0C04 */ lwc1   $f10, 0x70($sp)
/* 0C08 */ swc1   $f6, 0x74($sp)
/* 0C0C */ swc1   $f18, 0x38($sp)
/* 0C10 */ mul.s  $f6, $f16, $f10
/* 0C14 */ lwc1   $f18, 0x8C($sp)
/* 0C18 */ swc1   $f8, 0x3C($sp)
/* 0C1C */ add.s  $f4, $f4, $f6
/* 0C20 */ lwc1   $f6, 0x74($sp)
/* 0C24 */ mul.s  $f8, $f6, $f18
/* 0C28 */ add.s  $f2, $f8, $f4
/* 0C2C */ lwc1   $f8, 0x3C($sp)
/* 0C30 */ swc1   $f16, 0x3C($sp)
/* 0C34 */ lwc1   $f16, 0x38($sp)
/* 0C38 */ add.s  $f0, $f2, $f2
/* 0C3C */ mul.s  $f4, $f8, $f0
/* 0C40 */ swc1   $f4, 0x78($sp)
/* 0C44 */ mul.s  $f8, $f10, $f0
/* 0C48 */ sub.s  $f4, $f4, $f16
/* 0C4C */ lwc1   $f16, 0x3C($sp)
/* 0C50 */ mul.s  $f6, $f6, $f0
/* 0C54 */ swc1   $f4, 0x78($sp)
/* 0C58 */ swc1   $f8, 0x7C($sp)
/* 0C5C */ sub.s  $f4, $f8, $f16
/* 0C60 */ lwc1   $f16, %lo(ro_8)($at)
/* 0C64 */ swc1   $f6, 0x80($sp)
/* 0C68 */ sub.s  $f8, $f6, $f18
/* 0C6C */ swc1   $f4, 0x7C($sp)
/* 0C70 */ c.le.s $f16, $f10
/* 0C74 */ swc1   $f8, 0x80($sp)
/* 0C78 */ bc1fl  .LCDC
/* 0C7C */ lwc1   $f10, 0x24($s0)
/* 0C80 */ lwc1   $f4, 0x28($s0)
/* 0C84 */ lw     $at, GOT_ro($gp)
/* 0C88 */ neg.s  $f6, $f4
/* 0C8C */ lwc1   $f0, %lo(ro_C)($at)
/* 0C90 */ swc1   $f6, 0x28($s0)
/* 0C94 */ lwc1   $f18, 0x28($s0)
/* 0C98 */ mul.s  $f8, $f18, $f0
/* 0C9C */ swc1   $f8, 0x28($s0)
/* 0CA0 */ lbu    $t5, 0x273($s1)
/* 0CA4 */ addiu  $t4, $t5, 0x1
/* 0CA8 */ andi   $t6, $t4, 0xFF
/* 0CAC */ slti   $at, $t6, 0x6
/* 0CB0 */ bnez   $at, .LD10
/* 0CB4 */ sb     $t4, 0x273($s1)
/* 0CB8 */ lbu    $t7, 0x272($s1)
/* 0CBC */ mtc1   $zero, $f0
/* 0CC0 */ ori    $t8, $t7, 0x2
/* 0CC4 */ sb     $t8, 0x272($s1)
/* 0CC8 */ swc1   $f0, 0x24($s0)
/* 0CCC */ swc1   $f0, 0x28($s0)
/* 0CD0 */ b      .LD10
/* 0CD4 */ swc1   $f0, 0x2C($s0)
/* 0CD8 */ lwc1   $f10, 0x24($s0)
.LCDC:
/* 0CDC */ lw     $at, GOT_ro($gp)
/* 0CE0 */ lwc1   $f4, 0x2C($s0)
/* 0CE4 */ neg.s  $f16, $f10
/* 0CE8 */ lwc1   $f0, %lo(ro_10)($at)
/* 0CEC */ swc1   $f16, 0x24($s0)
/* 0CF0 */ lwc1   $f18, 0x24($s0)
/* 0CF4 */ neg.s  $f6, $f4
/* 0CF8 */ swc1   $f6, 0x2C($s0)
/* 0CFC */ mul.s  $f8, $f18, $f0
/* 0D00 */ lwc1   $f10, 0x2C($s0)
/* 0D04 */ mul.s  $f16, $f10, $f0
/* 0D08 */ swc1   $f8, 0x24($s0)
/* 0D0C */ swc1   $f16, 0x2C($s0)
.LD10:
/* 0D10 */ lw     $t1, 0x9C($sp)
.LD14:
/* 0D14 */ lwc1   $f4, 0x10($s0)
/* 0D18 */ mtc1   $zero, $f18
/* 0D1C */ lwc1   $f6, 0x10($t1)
/* 0D20 */ lui    $at, 0x41A0
/* 0D24 */ mtc1   $at, $f8
/* 0D28 */ sub.s  $f2, $f4, $f6
/* 0D2C */ c.lt.s $f2, $f18
/* 0D30 */ nop
/* 0D34 */ bc1fl  .LD44
/* 0D38 */ c.lt.s $f2, $f8
/* 0D3C */ neg.s  $f2, $f2
/* 0D40 */ c.lt.s $f2, $f8
.LD44:
/* 0D44 */ nop
/* 0D48 */ bc1fl  .LEEC
/* 0D4C */ lw     $ra, 0x34($sp)
/* 0D50 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 0D54 */ lw     $a1, 0x9C($sp)
/* 0D58 */ addiu  $a0, $s0, 0x18
/* 0D5C */ jalr   $t9
/* 0D60 */ addiu  $a1, $a1, 0x18
/* 0D64 */ lui    $at, 0x4100
/* 0D68 */ mtc1   $at, $f16
/* 0D6C */ lwc1   $f10, 0x260($s1)
/* 0D70 */ lw     $gp, 0x30($sp)
/* 0D74 */ add.s  $f2, $f10, $f16
/* 0D78 */ mul.s  $f4, $f2, $f2
/* 0D7C */ c.lt.s $f0, $f4
/* 0D80 */ nop
/* 0D84 */ bc1fl  .LEEC
/* 0D88 */ lw     $ra, 0x34($sp)
/* 0D8C */ lw     $t9, GOT_bitTableGet($gp)
/* 0D90 */ addiu  $a0, $zero, 0x90D
/* 0D94 */ jalr   $t9
/* 0D98 */ nop
/* 0D9C */ bnez   $v0, .LE18
/* 0DA0 */ lw     $gp, 0x30($sp)
/* 0DA4 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 0DA8 */ lh     $a0, 0x26E($s1)
/* 0DAC */ or     $a1, $zero, $zero
/* 0DB0 */ lw     $t0, 0x0($t0)
/* 0DB4 */ or     $a2, $zero, $zero
/* 0DB8 */ lw     $t2, 0x0($t0)
/* 0DBC */ lw     $t9, 0x7C($t2)  # gDLL_animseq[30]
/* 0DC0 */ jalr   $t9
/* 0DC4 */ nop
/* 0DC8 */ lw     $gp, 0x30($sp)
/* 0DCC */ lui    $a1, 0x7
/* 0DD0 */ sw     $zero, 0x4C($sp)
/* 0DD4 */ lw     $t9, GOT_objSendMessage($gp)
/* 0DD8 */ ori    $a1, $a1, 0xA
/* 0DDC */ lw     $a0, 0x9C($sp)
/* 0DE0 */ or     $a2, $s0, $zero
/* 0DE4 */ jalr   $t9
/* 0DE8 */ or     $a3, $zero, $zero
/* 0DEC */ lw     $gp, 0x30($sp)
/* 0DF0 */ addiu  $a0, $zero, 0x90D
/* 0DF4 */ addiu  $a1, $zero, 0x1
/* 0DF8 */ lw     $t9, GOT_bitTableSet($gp)
/* 0DFC */ jalr   $t9
/* 0E00 */ nop
/* 0E04 */ lbu    $t3, 0x272($s1)
/* 0E08 */ lw     $gp, 0x30($sp)
/* 0E0C */ ori    $t5, $t3, 0x10
/* 0E10 */ b      .LE34
/* 0E14 */ sb     $t5, 0x272($s1)
.LE18:
/* 0E18 */ lw     $t9, GOT_text($gp)
/* 0E1C */ or     $a0, $s0, $zero
/* 0E20 */ lw     $a1, 0x9C($sp)
/* 0E24 */ addiu  $t9, $t9, %lo(MagicDust_collect)
/* 0E28 */ jalr   $t9
/* 0E2C */ or     $a2, $s1, $zero
/* 0E30 */ lw     $gp, 0x30($sp)
.LE34:
/* 0E34 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 0E38 */ addiu  $t4, $zero, 0x1
/* 0E3C */ sb     $t4, 0x36($s0)
/* 0E40 */ lw     $t6, 0x0($t6)
/* 0E44 */ or     $a0, $s0, $zero
/* 0E48 */ lw     $t7, 0x0($t6)
/* 0E4C */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 0E50 */ jalr   $t9
/* 0E54 */ nop
/* 0E58 */ addiu  $v1, $zero, 0xA
/* 0E5C */ lw     $gp, 0x30($sp)
/* 0E60 */ sb     $v1, 0x53($sp)
.LE64:
/* 0E64 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 0E68 */ lhu    $a1, 0x268($s1)
/* 0E6C */ addiu  $t8, $zero, -0x1
/* 0E70 */ lw     $t1, 0x0($t1)
/* 0E74 */ sw     $t8, 0x10($sp)
/* 0E78 */ sw     $zero, 0x14($sp)
/* 0E7C */ lw     $t0, 0x0($t1)
/* 0E80 */ or     $a0, $s0, $zero
/* 0E84 */ or     $a2, $zero, $zero
/* 0E88 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 0E8C */ addiu  $a3, $zero, 0x1
/* 0E90 */ jalr   $t9
/* 0E94 */ nop
/* 0E98 */ lbu    $v1, 0x53($sp)
/* 0E9C */ lw     $gp, 0x30($sp)
/* 0EA0 */ addiu  $v1, $v1, -0x1
/* 0EA4 */ andi   $t2, $v1, 0xFF
/* 0EA8 */ bnez   $t2, .LE64
/* 0EAC */ sb     $t2, 0x53($sp)
/* 0EB0 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0EB4 */ lhu    $a1, 0x26C($s1)
/* 0EB8 */ sw     $zero, 0x18($sp)
/* 0EBC */ lw     $t3, 0x0($t3)
/* 0EC0 */ sw     $zero, 0x14($sp)
/* 0EC4 */ sw     $zero, 0x10($sp)
/* 0EC8 */ lw     $t5, 0x0($t3)
/* 0ECC */ or     $a0, $s0, $zero
/* 0ED0 */ addiu  $a2, $zero, 0x7F
/* 0ED4 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 0ED8 */ or     $a3, $zero, $zero
/* 0EDC */ jalr   $t9
/* 0EE0 */ nop
/* 0EE4 */ lw     $gp, 0x30($sp)
.LEE8:
/* 0EE8 */ lw     $ra, 0x34($sp)
.LEEC:
/* 0EEC */ lw     $s0, 0x28($sp)
/* 0EF0 */ lw     $s1, 0x2C($sp)
/* 0EF4 */ jr     $ra
/* 0EF8 */ addiu  $sp, $sp, 0xA0

# export 2
glabel MagicDust_update
/* 0EFC */ sw     $a0, 0x0($sp)
/* 0F00 */ jr     $ra
/* 0F04 */ nop

# export 3
glabel MagicDust_print
/* 0F08 */ lui    $gp, 0x0
/* 0F0C */ ori    $gp, $gp, 0x0
/* 0F10 */ nop
/* 0F14 */ addiu  $sp, $sp, -0x28
/* 0F18 */ sw     $ra, 0x24($sp)
/* 0F1C */ sw     $gp, 0x20($sp)
/* 0F20 */ lb     $t6, 0x3F($sp)
/* 0F24 */ beql   $t6, $zero, .LF5C
/* 0F28 */ lw     $ra, 0x24($sp)
/* 0F2C */ lw     $t7, 0xC4($a0)
/* 0F30 */ lw     $t8, 0x38($sp)
/* 0F34 */ lui    $at, 0x3F80
/* 0F38 */ bnel   $t7, $zero, .LF5C
/* 0F3C */ lw     $ra, 0x24($sp)
/* 0F40 */ lw     $t9, GOT_objDrawModel($gp)
/* 0F44 */ mtc1   $at, $f18
/* 0F48 */ sw     $t8, 0x10($sp)
/* 0F4C */ jalr   $t9
/* 0F50 */ swc1   $f18, 0x14($sp)
/* 0F54 */ lw     $gp, 0x20($sp)
/* 0F58 */ lw     $ra, 0x24($sp)
.LF5C:
/* 0F5C */ addiu  $sp, $sp, 0x28
/* 0F60 */ jr     $ra
/* 0F64 */ nop

# export 4
glabel MagicDust_free
/* 0F68 */ sw     $a0, 0x0($sp)
/* 0F6C */ sw     $a1, 0x4($sp)
/* 0F70 */ jr     $ra
/* 0F74 */ nop

# export 5
glabel MagicDust_getModelFlags
/* 0F78 */ sw     $a0, 0x0($sp)
/* 0F7C */ or     $v0, $zero, $zero
/* 0F80 */ jr     $ra
/* 0F84 */ nop

# export 6
glabel MagicDust_getStateSize
/* 0F88 */ sw     $a0, 0x0($sp)
/* 0F8C */ sw     $a1, 0x4($sp)
/* 0F90 */ addiu  $v0, $zero, 0x274
/* 0F94 */ jr     $ra
/* 0F98 */ nop

# gives its amount of magic to the player and lets the dust end in 180 ticks
glabel MagicDust_collect
/* 0F9C */ lui    $gp, 0x0
/* 0FA0 */ ori    $gp, $gp, 0x0
/* 0FA4 */ nop
/* 0FA8 */ addiu  $sp, $sp, -0x20
/* 0FAC */ sw     $ra, 0x1C($sp)
/* 0FB0 */ sw     $gp, 0x18($sp)
/* 0FB4 */ sw     $a0, 0x20($sp)
/* 0FB8 */ or     $a3, $a1, $zero
/* 0FBC */ lw     $t6, 0x20($sp)
/* 0FC0 */ or     $a0, $a3, $zero
/* 0FC4 */ lw     $t7, 0x50($t6)
/* 0FC8 */ lw     $v0, 0x18($t7)
/* 0FCC */ lb     $a1, 0xB($v0)
/* 0FD0 */ sw     $a2, 0x28($sp)
/* 0FD4 */ lw     $t8, 0x68($a3)
/* 0FD8 */ lw     $t9, 0x0($t8)
/* 0FDC */ lw     $t9, 0x3C($t9)
/* 0FE0 */ jalr   $t9
/* 0FE4 */ nop
/* 0FE8 */ lw     $a2, 0x28($sp)
/* 0FEC */ lui    $at, 0x4334
/* 0FF0 */ mtc1   $at, $f4
/* 0FF4 */ lbu    $t0, 0x272($a2)
/* 0FF8 */ lw     $gp, 0x18($sp)
/* 0FFC */ swc1   $f4, 0x264($a2)
/* 1000 */ andi   $t2, $t0, 0xFFFA
/* 1004 */ ori    $t3, $t2, 0x8
/* 1008 */ sb     $t2, 0x272($a2)
/* 100C */ sb     $t3, 0x272($a2)
/* 1010 */ lw     $ra, 0x1C($sp)
/* 1014 */ addiu  $sp, $sp, 0x20
/* 1018 */ jr     $ra
/* 101C */ nop

dll_rodata
ro_0:
    .word 0x3F7D70A4  # 0.99f
ro_4:
    .word 0x3DCCCCCD  # 0.1f
ro_8:
    .word 0x3F34FDF4  # 0.707f
ro_C:
    .word 0x3F59999A  # 0.85f
ro_10:
    .word 0x3F59999A  # 0.85f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
