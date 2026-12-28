# DLL 106 (id 0x1002): modgfx02 (effect script for modgfx (DLL 14))
# text 0x5B0, rodata 0x0, data 0x80, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx02_ctor
dll_dtor   modgfx02_dtor
dll_export modgfx02_start  # 0
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import vec3fRotate, 0x14
got_import gDLL_modgfx, 0x18
dll_gp_relocs
    .word modgfx02_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx02_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx02_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# throws N flat coloured shards 400 units in random directions (80 ticks); variant 1: four-sided ones
# export 0
glabel modgfx02_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x428
/* 0028 */ sw     $s4, 0x4C($sp)
/* 002C */ sw     $s2, 0x44($sp)
/* 0030 */ sw     $s0, 0x3C($sp)
/* 0034 */ lw     $s0, 0x43C($sp)
/* 0038 */ or     $s2, $a1, $zero
/* 003C */ or     $s4, $a2, $zero
/* 0040 */ sw     $ra, 0x64($sp)
/* 0044 */ sw     $fp, 0x60($sp)
/* 0048 */ sw     $gp, 0x5C($sp)
/* 004C */ sw     $s7, 0x58($sp)
/* 0050 */ sw     $s6, 0x54($sp)
/* 0054 */ sw     $s5, 0x50($sp)
/* 0058 */ sw     $s3, 0x48($sp)
/* 005C */ sw     $s1, 0x40($sp)
/* 0060 */ sdc1   $f24, 0x30($sp)
/* 0064 */ sdc1   $f22, 0x28($sp)
/* 0068 */ sdc1   $f20, 0x20($sp)
/* 006C */ sw     $a0, 0x428($sp)
/* 0070 */ or     $v1, $zero, $zero
/* 0074 */ addiu  $s5, $zero, 0xFF
/* 0078 */ addiu  $s6, $zero, 0xFF
/* 007C */ addiu  $s7, $zero, 0xFF
/* 0080 */ beqz   $s0, .L98
/* 0084 */ addiu  $v0, $zero, 0x1
/* 0088 */ lw     $v0, 0x0($s0)
/* 008C */ lh     $s5, 0x6($s0)
/* 0090 */ lh     $s6, 0xA($s0)
/* 0094 */ lh     $s7, 0xE($s0)
.L98:
/* 0098 */ blez   $v0, .L570
/* 009C */ or     $fp, $zero, $zero
/* 00A0 */ lui    $at, 0x200
/* 00A4 */ ori    $at, $at, 0x490
/* 00A8 */ lw     $s3, GOT_data($gp)
/* 00AC */ or     $t6, $a3, $at
/* 00B0 */ lui    $at, 0x3F80
/* 00B4 */ mtc1   $at, $f24
/* 00B8 */ mtc1   $zero, $f22
/* 00BC */ sw     $t6, 0x6C($sp)
/* 00C0 */ sw     $v0, 0xB0($sp)
/* 00C4 */ addiu  $s1, $sp, 0x3C8
/* 00C8 */ addiu  $s3, $s3, %lo(data_6C)
.LCC:
/* 00CC */ bnel   $s2, $zero, .L198
/* 00D0 */ mtc1   $s5, $f4
/* 00D4 */ lw     $t9, GOT_mathRnd($gp)
/* 00D8 */ addiu  $a0, $zero, -0x1B
/* 00DC */ addiu  $a1, $zero, 0x1B
/* 00E0 */ jalr   $t9
/* 00E4 */ nop
/* 00E8 */ addu   $s5, $s5, $v0
/* 00EC */ sll    $t7, $s5, 16
/* 00F0 */ sra    $s5, $t7, 16
/* 00F4 */ slti   $at, $s5, 0x100
/* 00F8 */ bnez   $at, .L108
/* 00FC */ lw     $gp, 0x5C($sp)
/* 0100 */ b      .L114
/* 0104 */ addiu  $s5, $zero, 0xFF
.L108:
/* 0108 */ bgez   $s5, .L114
/* 010C */ nop
/* 0110 */ or     $s5, $zero, $zero
.L114:
/* 0114 */ lw     $t9, GOT_mathRnd($gp)
/* 0118 */ addiu  $a0, $zero, -0x1B
/* 011C */ addiu  $a1, $zero, 0x1B
/* 0120 */ jalr   $t9
/* 0124 */ nop
/* 0128 */ addu   $s6, $s6, $v0
/* 012C */ sll    $t9, $s6, 16
/* 0130 */ sra    $s6, $t9, 16
/* 0134 */ slti   $at, $s6, 0x100
/* 0138 */ bnez   $at, .L148
/* 013C */ lw     $gp, 0x5C($sp)
/* 0140 */ b      .L154
/* 0144 */ addiu  $s6, $zero, 0xFF
.L148:
/* 0148 */ bgez   $s6, .L154
/* 014C */ nop
/* 0150 */ or     $s6, $zero, $zero
.L154:
/* 0154 */ lw     $t9, GOT_mathRnd($gp)
/* 0158 */ addiu  $a0, $zero, -0x1B
/* 015C */ addiu  $a1, $zero, 0x1B
/* 0160 */ jalr   $t9
/* 0164 */ nop
/* 0168 */ addu   $s7, $s7, $v0
/* 016C */ sll    $t1, $s7, 16
/* 0170 */ sra    $s7, $t1, 16
/* 0174 */ slti   $at, $s7, 0x100
/* 0178 */ bnez   $at, .L188
/* 017C */ lw     $gp, 0x5C($sp)
/* 0180 */ b      .L194
/* 0184 */ addiu  $s7, $zero, 0xFF
.L188:
/* 0188 */ bgezl  $s7, .L198
/* 018C */ mtc1   $s5, $f4
/* 0190 */ or     $s7, $zero, $zero
.L194:
/* 0194 */ mtc1   $s5, $f4
.L198:
/* 0198 */ mtc1   $s6, $f6
/* 019C */ mtc1   $s7, $f8
/* 01A0 */ sb     $zero, 0xDE($sp)
/* 01A4 */ cvt.s.w $f0, $f4
/* 01A8 */ cvt.s.w $f2, $f6
/* 01AC */ beqz   $s2, .L1C0
/* 01B0 */ cvt.s.w $f12, $f8
/* 01B4 */ addiu  $t3, $zero, 0x4
/* 01B8 */ b      .L1C8
/* 01BC */ sh     $t3, 0xDC($sp)
.L1C0:
/* 01C0 */ addiu  $t4, $zero, 0x3
/* 01C4 */ sh     $t4, 0xDC($sp)
.L1C8:
/* 01C8 */ beqz   $s2, .L1E0
/* 01CC */ addiu  $t7, $zero, 0x8
/* 01D0 */ lw     $t5, GOT_data($gp)
/* 01D4 */ addiu  $t5, $t5, %lo(data_64)
/* 01D8 */ b      .L1EC
/* 01DC */ sw     $t5, 0xD8($sp)
.L1E0:
/* 01E0 */ lw     $t6, GOT_data($gp)
/* 01E4 */ addiu  $t6, $t6, %lo(data_5C)
/* 01E8 */ sw     $t6, 0xD8($sp)
.L1EC:
/* 01EC */ lw     $t9, GOT_mathRnd($gp)
/* 01F0 */ sw     $t7, 0xC8($sp)
/* 01F4 */ swc1   $f0, 0xCC($sp)
/* 01F8 */ swc1   $f2, 0xD0($sp)
/* 01FC */ swc1   $f12, 0xD4($sp)
/* 0200 */ addiu  $s0, $sp, 0xE0
/* 0204 */ or     $a0, $zero, $zero
/* 0208 */ jalr   $t9
/* 020C */ ori    $a1, $zero, 0xFFFE
/* 0210 */ lw     $gp, 0x5C($sp)
/* 0214 */ mtc1   $v0, $f10
/* 0218 */ addiu  $a0, $zero, -0xBB8
/* 021C */ lw     $t9, GOT_mathRnd($gp)
/* 0220 */ addiu  $a1, $zero, -0x2EE0
/* 0224 */ cvt.s.w $f20, $f10
/* 0228 */ jalr   $t9
/* 022C */ nop
/* 0230 */ mtc1   $v0, $f16
/* 0234 */ lw     $gp, 0x5C($sp)
/* 0238 */ addiu  $t8, $zero, 0x80
/* 023C */ cvt.s.w $f2, $f16
/* 0240 */ sb     $zero, 0x16($s0)
/* 0244 */ sh     $zero, 0x14($s0)
/* 0248 */ sw     $zero, 0x10($s0)
/* 024C */ sw     $t8, 0x0($s0)
/* 0250 */ swc1   $f22, 0x4($s0)
/* 0254 */ swc1   $f2, 0x8($s0)
/* 0258 */ swc1   $f20, 0xC($s0)
/* 025C */ addiu  $s0, $s0, 0x18
/* 0260 */ beqz   $s2, .L274
/* 0264 */ sb     $zero, 0x16($s0)
/* 0268 */ addiu  $t9, $zero, 0x4
/* 026C */ b      .L27C
/* 0270 */ sh     $t9, 0x14($s0)
.L274:
/* 0274 */ addiu  $t0, $zero, 0x3
/* 0278 */ sh     $t0, 0x14($s0)
.L27C:
/* 027C */ beqz   $s2, .L294
/* 0280 */ addiu  $t3, $zero, 0x2
/* 0284 */ lw     $t1, GOT_data($gp)
/* 0288 */ addiu  $t1, $t1, %lo(data_64)
/* 028C */ b      .L2A0
/* 0290 */ sw     $t1, 0x10($s0)
.L294:
/* 0294 */ lw     $t2, GOT_data($gp)
/* 0298 */ addiu  $t2, $t2, %lo(data_5C)
/* 029C */ sw     $t2, 0x10($s0)
.L2A0:
/* 02A0 */ lui    $at, 0x3F00
/* 02A4 */ mtc1   $at, $f18
/* 02A8 */ lui    $at, 0x3FC0
/* 02AC */ mtc1   $at, $f4
/* 02B0 */ trunc.w.s $f10, $f20
/* 02B4 */ lui    $at, 0x43C8
/* 02B8 */ mtc1   $at, $f6
/* 02BC */ addiu  $t4, $zero, 0x1
/* 02C0 */ lui    $t5, 0x40
/* 02C4 */ mfc1   $t9, $f10
/* 02C8 */ sw     $t3, 0x0($s0)
/* 02CC */ swc1   $f24, 0x4($s0)
/* 02D0 */ sb     $t4, 0x2E($s0)
/* 02D4 */ sh     $zero, 0x2C($s0)
/* 02D8 */ sw     $zero, 0x28($s0)
/* 02DC */ sw     $t5, 0x18($s0)
/* 02E0 */ swc1   $f22, 0x1C($s0)
/* 02E4 */ swc1   $f22, 0x20($s0)
/* 02E8 */ swc1   $f18, 0x8($s0)
/* 02EC */ swc1   $f4, 0xC($s0)
/* 02F0 */ swc1   $f6, 0x24($s0)
/* 02F4 */ trunc.w.s $f8, $f2
/* 02F8 */ sh     $t9, 0x8C($sp)
/* 02FC */ lw     $t9, GOT_vec3fRotate($gp)
/* 0300 */ swc1   $f22, 0x98($sp)
/* 0304 */ mfc1   $t7, $f8
/* 0308 */ swc1   $f22, 0x9C($sp)
/* 030C */ swc1   $f22, 0xA0($sp)
/* 0310 */ swc1   $f24, 0x94($sp)
/* 0314 */ sh     $zero, 0x90($sp)
/* 0318 */ addiu  $a0, $sp, 0x8C
/* 031C */ addiu  $a1, $s0, 0x1C
/* 0320 */ jalr   $t9
/* 0324 */ sh     $t7, 0x8E($sp)
/* 0328 */ lw     $t0, 0x428($sp)
/* 032C */ addiu  $t1, $zero, 0x1
/* 0330 */ lw     $gp, 0x5C($sp)
/* 0334 */ sb     $zero, 0x420($sp)
/* 0338 */ sh     $s2, 0x40C($sp)
/* 033C */ swc1   $f22, 0x3F4($sp)
/* 0340 */ swc1   $f22, 0x3F8($sp)
/* 0344 */ swc1   $f22, 0x3FC($sp)
/* 0348 */ swc1   $f22, 0x3E8($sp)
/* 034C */ swc1   $f22, 0x3EC($sp)
/* 0350 */ swc1   $f22, 0x3F0($sp)
/* 0354 */ swc1   $f24, 0x400($sp)
/* 0358 */ sw     $t1, 0x408($sp)
/* 035C */ sw     $zero, 0x404($sp)
/* 0360 */ beqz   $s2, .L374
/* 0364 */ sw     $t0, 0x3CC($sp)
/* 0368 */ addiu  $t2, $zero, 0x4
/* 036C */ b      .L37C
/* 0370 */ sb     $t2, 0x421($sp)
.L374:
/* 0374 */ addiu  $t3, $zero, 0x3
/* 0378 */ sb     $t3, 0x421($sp)
.L37C:
/* 037C */ lw     $t6, GOT_data($gp)
/* 0380 */ lw     $t7, GOT_data($gp)
/* 0384 */ lw     $t8, GOT_data($gp)
/* 0388 */ addiu  $a1, $zero, 0x3
/* 038C */ sll    $a0, $a1, 1
/* 0390 */ lh     $t6, %lo(data_6C)($t6)
/* 0394 */ lh     $t7, %lo(data_6C+2)($t7)
/* 0398 */ lh     $t8, %lo(data_70)($t8)
/* 039C */ addu   $v1, $s3, $a0
/* 03A0 */ addiu  $t4, $zero, 0x10
/* 03A4 */ addiu  $t5, $zero, 0x4
/* 03A8 */ sb     $zero, 0x422($sp)
/* 03AC */ sb     $t4, 0x423($sp)
/* 03B0 */ sb     $t5, 0x425($sp)
/* 03B4 */ addu   $v0, $s1, $a0
/* 03B8 */ sh     $t6, 0x40E($sp)
/* 03BC */ sh     $t7, 0x410($sp)
/* 03C0 */ sh     $t8, 0x412($sp)
/* 03C4 */ lh     $t9, 0x0($v1)
/* 03C8 */ lh     $t0, 0x2($v1)
/* 03CC */ lh     $t1, 0x4($v1)
/* 03D0 */ lh     $t2, 0x6($v1)
/* 03D4 */ sh     $t9, 0x46($v0)
/* 03D8 */ sh     $t0, 0x48($v0)
/* 03DC */ sh     $t1, 0x4A($v0)
/* 03E0 */ sh     $t2, 0x4C($v0)
/* 03E4 */ lw     $v0, 0x6C($sp)
/* 03E8 */ addiu  $t3, $sp, 0xC8
/* 03EC */ sw     $t3, 0x3C8($sp)
/* 03F0 */ andi   $t4, $v0, 0x1
/* 03F4 */ beqz   $t4, .L4CC
/* 03F8 */ sw     $v0, 0x41C($sp)
/* 03FC */ lw     $t5, 0x3CC($sp)
/* 0400 */ lw     $t6, 0x3CC($sp)
/* 0404 */ beqz   $t5, .L460
/* 0408 */ nop
/* 040C */ beqz   $s4, .L460
/* 0410 */ nop
/* 0414 */ lwc1   $f16, 0x18($t5)
/* 0418 */ lwc1   $f18, 0xC($s4)
/* 041C */ lwc1   $f6, 0x3F4($sp)
/* 0420 */ add.s  $f4, $f16, $f18
/* 0424 */ add.s  $f8, $f6, $f4
/* 0428 */ lwc1   $f6, 0x3F8($sp)
/* 042C */ swc1   $f8, 0x3F4($sp)
/* 0430 */ lwc1   $f16, 0x10($s4)
/* 0434 */ lwc1   $f10, 0x1C($t5)
/* 0438 */ add.s  $f18, $f10, $f16
/* 043C */ add.s  $f4, $f6, $f18
/* 0440 */ lwc1   $f6, 0x3FC($sp)
/* 0444 */ swc1   $f4, 0x3F8($sp)
/* 0448 */ lwc1   $f10, 0x14($s4)
/* 044C */ lwc1   $f8, 0x20($t5)
/* 0450 */ add.s  $f16, $f8, $f10
/* 0454 */ add.s  $f18, $f6, $f16
/* 0458 */ b      .L4CC
/* 045C */ swc1   $f18, 0x3FC($sp)
.L460:
/* 0460 */ beqz   $t6, .L498
/* 0464 */ lwc1   $f4, 0x3F4($sp)
/* 0468 */ lwc1   $f8, 0x18($t6)
/* 046C */ lwc1   $f6, 0x3F8($sp)
/* 0470 */ add.s  $f10, $f4, $f8
/* 0474 */ lwc1   $f4, 0x3FC($sp)
/* 0478 */ swc1   $f10, 0x3F4($sp)
/* 047C */ lwc1   $f16, 0x1C($t6)
/* 0480 */ add.s  $f18, $f6, $f16
/* 0484 */ swc1   $f18, 0x3F8($sp)
/* 0488 */ lwc1   $f8, 0x20($t6)
/* 048C */ add.s  $f10, $f4, $f8
/* 0490 */ b      .L4CC
/* 0494 */ swc1   $f10, 0x3FC($sp)
.L498:
/* 0498 */ beqz   $s4, .L4CC
/* 049C */ lwc1   $f6, 0x3F4($sp)
/* 04A0 */ lwc1   $f16, 0xC($s4)
/* 04A4 */ lwc1   $f4, 0x3F8($sp)
/* 04A8 */ add.s  $f18, $f6, $f16
/* 04AC */ lwc1   $f6, 0x3FC($sp)
/* 04B0 */ swc1   $f18, 0x3F4($sp)
/* 04B4 */ lwc1   $f8, 0x10($s4)
/* 04B8 */ add.s  $f10, $f4, $f8
/* 04BC */ swc1   $f10, 0x3F8($sp)
/* 04C0 */ lwc1   $f16, 0x14($s4)
/* 04C4 */ add.s  $f18, $f6, $f16
/* 04C8 */ swc1   $f18, 0x3FC($sp)
.L4CC:
/* 04CC */ beqz   $s2, .L4DC
/* 04D0 */ addiu  $a2, $zero, 0x3
/* 04D4 */ b      .L4DC
/* 04D8 */ addiu  $a2, $zero, 0x4
.L4DC:
/* 04DC */ beqz   $s2, .L4F0
/* 04E0 */ addiu  $v1, $zero, 0x1
/* 04E4 */ lw     $a3, GOT_data($gp)
/* 04E8 */ b      .L4F8
/* 04EC */ addiu  $a3, $a3, %lo(data_20)
.L4F0:
/* 04F0 */ lw     $a3, GOT_data($gp)
/* 04F4 */ addiu  $a3, $a3, %lo(data_0)
.L4F8:
/* 04F8 */ beqz   $s2, .L508
/* 04FC */ nop
/* 0500 */ b      .L508
/* 0504 */ addiu  $v1, $zero, 0x2
.L508:
/* 0508 */ beqz   $s2, .L51C
/* 050C */ nop
/* 0510 */ lw     $v0, GOT_data($gp)
/* 0514 */ b      .L524
/* 0518 */ addiu  $v0, $v0, %lo(data_50)
.L51C:
/* 051C */ lw     $v0, GOT_data($gp)
/* 0520 */ addiu  $v0, $v0, %lo(data_48)
.L524:
/* 0524 */ lw     $t7, GOT_gDLL_modgfx($gp)
/* 0528 */ sw     $v1, 0x10($sp)
/* 052C */ sw     $v0, 0x14($sp)
/* 0530 */ lw     $t7, 0x0($t7)
/* 0534 */ sw     $zero, 0x18($sp)
/* 0538 */ sw     $zero, 0x1C($sp)
/* 053C */ lw     $t8, 0x0($t7)
/* 0540 */ or     $a0, $s1, $zero
/* 0544 */ or     $a1, $zero, $zero
/* 0548 */ lw     $t9, 0x8($t8)  # gDLL_modgfx[1]
/* 054C */ jalr   $t9
/* 0550 */ nop
/* 0554 */ lw     $t1, 0xB0($sp)
/* 0558 */ sll    $v1, $v0, 16
/* 055C */ addiu  $fp, $fp, 0x1
/* 0560 */ sra    $t0, $v1, 16
/* 0564 */ or     $v1, $t0, $zero
/* 0568 */ bne    $fp, $t1, .LCC
/* 056C */ lw     $gp, 0x5C($sp)
.L570:
/* 0570 */ or     $v0, $v1, $zero
/* 0574 */ lw     $ra, 0x64($sp)
/* 0578 */ ldc1   $f20, 0x20($sp)
/* 057C */ ldc1   $f22, 0x28($sp)
/* 0580 */ ldc1   $f24, 0x30($sp)
/* 0584 */ lw     $s0, 0x3C($sp)
/* 0588 */ lw     $s1, 0x40($sp)
/* 058C */ lw     $s2, 0x44($sp)
/* 0590 */ lw     $s3, 0x48($sp)
/* 0594 */ lw     $s4, 0x4C($sp)
/* 0598 */ lw     $s5, 0x50($sp)
/* 059C */ lw     $s6, 0x54($sp)
/* 05A0 */ lw     $s7, 0x58($sp)
/* 05A4 */ lw     $fp, 0x60($sp)
/* 05A8 */ jr     $ra
/* 05AC */ addiu  $sp, $sp, 0x428

dll_data
data_0:
    .word 0x001E0000
    .word 0x00000000
    .word 0x001FFFE2
    .word 0x00000000
    .word 0x000F001F
    .word 0x00000000
    .word 0x03E80008
    .word 0x00000000
data_20:
    .word 0x000F0000
    .word 0x00000000
    .word 0x001FFFF1
    .word 0x00000000
    .word 0x000F001F
    .word 0x000F0000
    .word 0x07D00008
    .word 0x0000FFF1
    .word 0x000007D0
    .word 0x00080000
data_48:
    .word 0x00000001
    .word 0x00020000
data_50:
    .word 0x00000001
    .word 0x00020001
    .word 0x00030002
data_5C:
    .word 0x00000001
    .word 0x00020000
data_64:
    .word 0x00000001
    .word 0x00020003
data_6C:
    .word 0x00000050
data_70:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
