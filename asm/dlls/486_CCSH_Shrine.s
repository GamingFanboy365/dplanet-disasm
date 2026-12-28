# DLL 486 (id 0x8115): CCSH_Shrine (objects: CCSH_Shrine)
# text 0x12A0, rodata 0x60, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   CCSH_Shrine_ctor
dll_dtor   CCSH_Shrine_dtor
dll_export CCSH_Shrine_setup  # 0
dll_export CCSH_Shrine_control  # 1
dll_export CCSH_Shrine_update  # 2
dll_export CCSH_Shrine_print  # 3
dll_export CCSH_Shrine_free  # 4
dll_export CCSH_Shrine_getModelFlags  # 5
dll_export CCSH_Shrine_getStateSize  # 6
dll_header_end

dll_got
got_import objAllocMessages, 0x10
got_import bitTableSet, 0x14
got_import gDLL_amseq, 0x18
got_import dllLoad, 0x1C
got_import dllFree, 0x20
got_import objGetPlayer, 0x24
got_import D_8008C950, 0x28
got_import objFindNearestInGroup, 0x2C
got_import bitTableGet, 0x30
got_import vec3fDistance, 0x34
got_import gDLL_animseq, 0x38
got_import gDLL_modgfx, 0x3C
got_import objDelete, 0x40
got_import gDLL_gameplay, 0x44
got_import objDrawModel, 0x48
got_import envFxActionStart, 0x4C
got_import D_80092A7C, 0x50
got_import blockTexFind, 0x54
got_import joyGetButtons, 0x58
got_import objPopMessage, 0x5C
dll_gp_relocs
    .word CCSH_Shrine_setup
    .word CCSH_Shrine_control
    .word CCSH_Shrine_print
    .word CCSH_Shrine_free
    .word CCSH_Shrine_seqCallback
    .word CCSH_Shrine_handleMessages
dll_data_relocs
dll_got_end

dll_text

glabel CCSH_Shrine_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CCSH_Shrine_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CCSH_Shrine_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x38
/* 0028 */ sw     $s1, 0x24($sp)
/* 002C */ or     $s1, $a0, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $s0, 0x20($sp)
/* 003C */ sw     $a2, 0x40($sp)
/* 0040 */ lw     $s0, 0xB8($s1)
/* 0044 */ sh     $zero, 0x0($s1)
/* 0048 */ addiu  $t6, $zero, 0xA
/* 004C */ sh     $t6, 0x0($s0)
/* 0050 */ lh     $v0, 0x1A($a1)
/* 0054 */ blez   $v0, .L60
/* 0058 */ sra    $t7, $v0, 8
/* 005C */ sh     $t7, 0x0($s0)
.L60:
/* 0060 */ lw     $t8, GOT_text($gp)
/* 0064 */ sb     $zero, 0xF($s0)
/* 0068 */ sb     $zero, 0x10($s0)
/* 006C */ sh     $zero, 0x2($s0)
/* 0070 */ sb     $zero, 0xE($s0)
/* 0074 */ addiu  $t8, $t8, %lo(CCSH_Shrine_seqCallback)
/* 0078 */ sw     $t8, 0xBC($s1)
/* 007C */ lw     $t9, GOT_objAllocMessages($gp)
/* 0080 */ or     $a0, $s1, $zero
/* 0084 */ addiu  $a1, $zero, 0x4
/* 0088 */ jalr   $t9
/* 008C */ nop
/* 0090 */ lw     $gp, 0x28($sp)
/* 0094 */ addiu  $a0, $zero, 0x129
/* 0098 */ addiu  $a1, $zero, 0x1
/* 009C */ lw     $t9, GOT_bitTableSet($gp)
/* 00A0 */ jalr   $t9
/* 00A4 */ nop
/* 00A8 */ lw     $gp, 0x28($sp)
/* 00AC */ addiu  $a0, $zero, 0x1CF
/* 00B0 */ or     $a1, $zero, $zero
/* 00B4 */ lw     $t9, GOT_bitTableSet($gp)
/* 00B8 */ jalr   $t9
/* 00BC */ nop
/* 00C0 */ lw     $gp, 0x28($sp)
/* 00C4 */ addiu  $a0, $zero, 0x126
/* 00C8 */ addiu  $a1, $zero, 0x1
/* 00CC */ lw     $t9, GOT_bitTableSet($gp)
/* 00D0 */ jalr   $t9
/* 00D4 */ nop
/* 00D8 */ lw     $gp, 0x28($sp)
/* 00DC */ addiu  $a0, $zero, 0x127
/* 00E0 */ addiu  $a1, $zero, 0x1
/* 00E4 */ lw     $t9, GOT_bitTableSet($gp)
/* 00E8 */ jalr   $t9
/* 00EC */ nop
/* 00F0 */ lw     $gp, 0x28($sp)
/* 00F4 */ addiu  $a0, $zero, 0x1CD
/* 00F8 */ or     $a1, $zero, $zero
/* 00FC */ lw     $t9, GOT_bitTableSet($gp)
/* 0100 */ jalr   $t9
/* 0104 */ nop
/* 0108 */ lw     $gp, 0x28($sp)
/* 010C */ addiu  $a0, $zero, 0x1E7
/* 0110 */ or     $a1, $zero, $zero
/* 0114 */ lw     $t9, GOT_bitTableSet($gp)
/* 0118 */ jalr   $t9
/* 011C */ nop
/* 0120 */ lw     $gp, 0x28($sp)
/* 0124 */ addiu  $t9, $zero, 0xC
/* 0128 */ addiu  $t0, $zero, 0x1E
/* 012C */ lw     $t2, GOT_gDLL_amseq($gp)
/* 0130 */ addiu  $t1, $zero, 0xC8
/* 0134 */ sh     $t9, 0x4($s0)
/* 0138 */ sh     $t0, 0x8($s0)
/* 013C */ sh     $t1, 0x2($s0)
/* 0140 */ lw     $t2, 0x0($t2)
/* 0144 */ sw     $zero, 0x10($sp)
/* 0148 */ addiu  $a0, $zero, 0x2
/* 014C */ lw     $t3, 0x0($t2)
/* 0150 */ addiu  $a1, $zero, 0x2B
/* 0154 */ addiu  $a2, $zero, 0x50
/* 0158 */ lw     $t9, 0x18($t3)  # gDLL_amseq[5]
/* 015C */ addiu  $a3, $zero, 0x1
/* 0160 */ jalr   $t9
/* 0164 */ nop
/* 0168 */ lw     $gp, 0x28($sp)
/* 016C */ sh     $zero, 0x6($s0)
/* 0170 */ sh     $zero, 0xA($s0)
/* 0174 */ sb     $zero, 0x12($s0)
/* 0178 */ lw     $t9, GOT_dllLoad($gp)
/* 017C */ addiu  $a0, $zero, 0x1012
/* 0180 */ addiu  $a1, $zero, 0x1
/* 0184 */ jalr   $t9
/* 0188 */ nop
/* 018C */ addiu  $t4, $zero, -0x1
/* 0190 */ sw     $v0, 0x30($sp)
/* 0194 */ sw     $t4, 0x10($sp)
/* 0198 */ sw     $zero, 0x14($sp)
/* 019C */ lw     $t5, 0x0($v0)
/* 01A0 */ lw     $gp, 0x28($sp)
/* 01A4 */ or     $a0, $s1, $zero
/* 01A8 */ lw     $t9, 0x4($t5)
/* 01AC */ or     $a1, $zero, $zero
/* 01B0 */ or     $a2, $zero, $zero
/* 01B4 */ jalr   $t9
/* 01B8 */ addiu  $a3, $zero, 0x402
/* 01BC */ lw     $gp, 0x28($sp)
/* 01C0 */ sh     $v0, 0xC($s0)
/* 01C4 */ lw     $a0, 0x30($sp)
/* 01C8 */ lw     $t9, GOT_dllFree($gp)
/* 01CC */ jalr   $t9
/* 01D0 */ nop
/* 01D4 */ lw     $gp, 0x28($sp)
/* 01D8 */ lw     $ra, 0x2C($sp)
/* 01DC */ lw     $s0, 0x20($sp)
/* 01E0 */ lw     $s1, 0x24($sp)
/* 01E4 */ jr     $ra
/* 01E8 */ addiu  $sp, $sp, 0x38

# export 1
glabel CCSH_Shrine_control
/* 01EC */ lui    $gp, 0x0
/* 01F0 */ ori    $gp, $gp, 0x0
/* 01F4 */ nop
/* 01F8 */ addiu  $sp, $sp, -0x50
/* 01FC */ sw     $ra, 0x24($sp)
/* 0200 */ sw     $gp, 0x20($sp)
/* 0204 */ sw     $s0, 0x1C($sp)
/* 0208 */ sw     $a0, 0x50($sp)
/* 020C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0210 */ lw     $t6, 0x50($sp)
/* 0214 */ jalr   $t9
/* 0218 */ lw     $s0, 0xB8($t6)
/* 021C */ lui    $at, 0x447A
/* 0220 */ mtc1   $at, $f4
/* 0224 */ lw     $gp, 0x20($sp)
/* 0228 */ lw     $a0, 0x50($sp)
/* 022C */ sw     $v0, 0x48($sp)
/* 0230 */ swc1   $f4, 0x38($sp)
/* 0234 */ lw     $t9, GOT_text($gp)
/* 0238 */ lwc1   $f6, 0xC($a0)
/* 023C */ lwc1   $f8, 0x10($a0)
/* 0240 */ lwc1   $f10, 0x14($a0)
/* 0244 */ addiu  $t9, $t9, %lo(CCSH_Shrine_handleMessages)
/* 0248 */ swc1   $f6, 0x18($a0)
/* 024C */ swc1   $f8, 0x1C($a0)
/* 0250 */ jalr   $t9
/* 0254 */ swc1   $f10, 0x20($a0)
/* 0258 */ lw     $gp, 0x20($sp)
/* 025C */ addiu  $a0, $zero, 0x127
/* 0260 */ addiu  $a1, $zero, 0x1
/* 0264 */ lw     $t9, GOT_bitTableSet($gp)
/* 0268 */ jalr   $t9
/* 026C */ nop
/* 0270 */ lh     $v1, 0x6($s0)
/* 0274 */ lw     $gp, 0x20($sp)
/* 0278 */ beql   $v1, $zero, .L2F0
/* 027C */ lh     $v0, 0xA($s0)
/* 0280 */ lh     $t7, 0x4($s0)
/* 0284 */ addiu  $t9, $zero, 0xC
/* 0288 */ addu   $t8, $t7, $v1
/* 028C */ sh     $t8, 0x4($s0)
/* 0290 */ lh     $v0, 0x4($s0)
/* 0294 */ slti   $at, $v0, 0xD
/* 0298 */ beql   $at, $zero, .L2B4
/* 029C */ slti   $at, $v0, 0x46
/* 02A0 */ sh     $t9, 0x4($s0)
/* 02A4 */ lh     $v0, 0x4($s0)
/* 02A8 */ b      .L2C8
/* 02AC */ sh     $zero, 0x6($s0)
/* 02B0 */ slti   $at, $v0, 0x46
.L2B4:
/* 02B4 */ bnez   $at, .L2C8
/* 02B8 */ addiu  $t0, $zero, 0x46
/* 02BC */ sh     $t0, 0x4($s0)
/* 02C0 */ lh     $v0, 0x4($s0)
/* 02C4 */ sh     $zero, 0x6($s0)
.L2C8:
/* 02C8 */ lw     $t1, GOT_gDLL_amseq($gp)
/* 02CC */ addiu  $a0, $zero, 0x2
/* 02D0 */ andi   $a1, $v0, 0xFF
/* 02D4 */ lw     $t1, 0x0($t1)
/* 02D8 */ lw     $t2, 0x0($t1)
/* 02DC */ lw     $t9, 0x38($t2)  # gDLL_amseq[13]
/* 02E0 */ jalr   $t9
/* 02E4 */ nop
/* 02E8 */ lw     $gp, 0x20($sp)
/* 02EC */ lh     $v0, 0xA($s0)
.L2F0:
/* 02F0 */ beql   $v0, $zero, .L374
/* 02F4 */ lh     $v0, 0x2($s0)
/* 02F8 */ lh     $t3, 0x8($s0)
/* 02FC */ addu   $t4, $t3, $v0
/* 0300 */ sh     $t4, 0x8($s0)
/* 0304 */ lh     $v1, 0x8($s0)
/* 0308 */ slti   $at, $v1, 0x2
/* 030C */ beql   $at, $zero, .L330
/* 0310 */ slti   $at, $v1, 0x46
/* 0314 */ bgtz   $v0, .L32C
/* 0318 */ addiu  $t5, $zero, 0x1
/* 031C */ sh     $t5, 0x8($s0)
/* 0320 */ lh     $v1, 0x8($s0)
/* 0324 */ b      .L34C
/* 0328 */ sh     $zero, 0xA($s0)
.L32C:
/* 032C */ slti   $at, $v1, 0x46
.L330:
/* 0330 */ bnez   $at, .L34C
/* 0334 */ nop
/* 0338 */ bltz   $v0, .L34C
/* 033C */ addiu  $t6, $zero, 0x46
/* 0340 */ sh     $t6, 0x8($s0)
/* 0344 */ lh     $v1, 0x8($s0)
/* 0348 */ sh     $zero, 0xA($s0)
.L34C:
/* 034C */ lw     $t7, GOT_gDLL_amseq($gp)
/* 0350 */ addiu  $a0, $zero, 0x3
/* 0354 */ andi   $a1, $v1, 0xFF
/* 0358 */ lw     $t7, 0x0($t7)
/* 035C */ lw     $t8, 0x0($t7)
/* 0360 */ lw     $t9, 0x38($t8)  # gDLL_amseq[13]
/* 0364 */ jalr   $t9
/* 0368 */ nop
/* 036C */ lw     $gp, 0x20($sp)
/* 0370 */ lh     $v0, 0x2($s0)
.L374:
/* 0374 */ blez   $v0, .L3E4
/* 0378 */ nop
/* 037C */ lw     $t0, GOT_D_8008C950($gp)
/* 0380 */ lbu    $t0, 0x0($t0)
/* 0384 */ subu   $t1, $v0, $t0
/* 0388 */ sh     $t1, 0x2($s0)
/* 038C */ lh     $t2, 0x2($s0)
/* 0390 */ bgtzl  $t2, .LC6C
/* 0394 */ lw     $ra, 0x24($sp)
/* 0398 */ lbu    $t3, 0x12($s0)
/* 039C */ sh     $zero, 0x2($s0)
/* 03A0 */ bnel   $t3, $zero, .LC6C
/* 03A4 */ lw     $ra, 0x24($sp)
/* 03A8 */ lw     $t4, GOT_gDLL_amseq($gp)
/* 03AC */ lh     $a3, 0x8($s0)
/* 03B0 */ sw     $zero, 0x10($sp)
/* 03B4 */ lw     $t4, 0x0($t4)
/* 03B8 */ addiu  $a0, $zero, 0x3
/* 03BC */ addiu  $a1, $zero, 0x2C
/* 03C0 */ lw     $t5, 0x0($t4)
/* 03C4 */ addiu  $a2, $zero, 0x50
/* 03C8 */ lw     $t9, 0x18($t5)  # gDLL_amseq[5]
/* 03CC */ jalr   $t9
/* 03D0 */ nop
/* 03D4 */ lw     $gp, 0x20($sp)
/* 03D8 */ addiu  $t6, $zero, 0x1
/* 03DC */ b      .LC68
/* 03E0 */ sb     $t6, 0x12($s0)
.L3E4:
/* 03E4 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 03E8 */ addiu  $a0, $zero, 0x10
/* 03EC */ lw     $a1, 0x48($sp)
/* 03F0 */ jalr   $t9
/* 03F4 */ addiu  $a2, $sp, 0x38
/* 03F8 */ beqz   $v0, .L558
/* 03FC */ lw     $gp, 0x20($sp)
/* 0400 */ lui    $at, 0x4396
/* 0404 */ mtc1   $at, $f16
/* 0408 */ lwc1   $f0, 0x38($sp)
/* 040C */ lui    $at, 0x42C8
/* 0410 */ c.lt.s $f0, $f16
/* 0414 */ nop
/* 0418 */ bc1fl  .L55C
/* 041C */ lbu    $t1, 0xF($s0)
/* 0420 */ mtc1   $at, $f14
/* 0424 */ lw     $t7, 0x48($sp)
/* 0428 */ c.lt.s $f14, $f0
/* 042C */ nop
/* 0430 */ bc1fl  .L55C
/* 0434 */ lbu    $t1, 0xF($s0)
/* 0438 */ lwc1   $f18, 0x14($v0)
/* 043C */ lwc1   $f4, 0x14($t7)
/* 0440 */ mtc1   $zero, $f2
/* 0444 */ sub.s  $f0, $f18, $f4
/* 0448 */ c.le.s $f0, $f2
/* 044C */ nop
/* 0450 */ bc1fl  .L55C
/* 0454 */ lbu    $t1, 0xF($s0)
/* 0458 */ c.lt.s $f0, $f2
/* 045C */ lui    $at, 0xBF80
/* 0460 */ bc1fl  .L47C
/* 0464 */ lh     $v1, 0x8($s0)
/* 0468 */ mtc1   $at, $f6
/* 046C */ nop
/* 0470 */ mul.s  $f0, $f0, $f6
/* 0474 */ nop
/* 0478 */ lh     $v1, 0x8($s0)
.L47C:
/* 047C */ addiu  $v0, $zero, 0x1E
/* 0480 */ lui    $at, 0x4348
/* 0484 */ beq    $v0, $v1, .L494
/* 0488 */ sub.s  $f2, $f0, $f14
/* 048C */ sh     $v0, 0x8($s0)
/* 0490 */ lh     $v1, 0x8($s0)
.L494:
/* 0494 */ mtc1   $at, $f12
/* 0498 */ mtc1   $v1, $f8
/* 049C */ div.s  $f16, $f2, $f12
/* 04A0 */ cvt.s.w $f10, $f8
/* 04A4 */ mul.s  $f18, $f10, $f16
/* 04A8 */ trunc.w.s $f4, $f18
/* 04AC */ mfc1   $v0, $f4
/* 04B0 */ nop
/* 04B4 */ sll    $t0, $v0, 16
/* 04B8 */ sra    $v0, $t0, 16
/* 04BC */ bgtz   $v0, .L4C8
/* 04C0 */ nop
/* 04C4 */ addiu  $v0, $zero, 0x1
.L4C8:
/* 04C8 */ lw     $t2, GOT_gDLL_amseq($gp)
/* 04CC */ swc1   $f2, 0x2C($sp)
/* 04D0 */ addiu  $a0, $zero, 0x3
/* 04D4 */ lw     $t2, 0x0($t2)
/* 04D8 */ andi   $a1, $v0, 0xFF
/* 04DC */ lw     $t3, 0x0($t2)
/* 04E0 */ lw     $t9, 0x38($t3)  # gDLL_amseq[13]
/* 04E4 */ jalr   $t9
/* 04E8 */ nop
/* 04EC */ lui    $at, 0x4348
/* 04F0 */ mtc1   $at, $f12
/* 04F4 */ lwc1   $f2, 0x2C($sp)
/* 04F8 */ lh     $t4, 0x4($s0)
/* 04FC */ lw     $gp, 0x20($sp)
/* 0500 */ sub.s  $f10, $f12, $f2
/* 0504 */ mtc1   $t4, $f6
/* 0508 */ div.s  $f16, $f10, $f12
/* 050C */ cvt.s.w $f8, $f6
/* 0510 */ mul.s  $f18, $f8, $f16
/* 0514 */ trunc.w.s $f4, $f18
/* 0518 */ mfc1   $v0, $f4
/* 051C */ nop
/* 0520 */ sll    $t6, $v0, 16
/* 0524 */ sra    $v0, $t6, 16
/* 0528 */ bgtz   $v0, .L534
/* 052C */ nop
/* 0530 */ addiu  $v0, $zero, 0x1
.L534:
/* 0534 */ lw     $t8, GOT_gDLL_amseq($gp)
/* 0538 */ addiu  $a0, $zero, 0x2
/* 053C */ andi   $a1, $v0, 0xFF
/* 0540 */ lw     $t8, 0x0($t8)
/* 0544 */ lw     $t0, 0x0($t8)
/* 0548 */ lw     $t9, 0x38($t0)  # gDLL_amseq[13]
/* 054C */ jalr   $t9
/* 0550 */ nop
/* 0554 */ lw     $gp, 0x20($sp)
.L558:
/* 0558 */ lbu    $t1, 0xF($s0)
.L55C:
/* 055C */ sltiu  $at, $t1, 0x9
/* 0560 */ beql   $at, $zero, .LC6C
/* 0564 */ lw     $ra, 0x24($sp)
/* 0568 */ lw     $at, GOT_ro($gp)
/* 056C */ sll    $t1, $t1, 2
/* 0570 */ addu   $at, $at, $t1
/* 0574 */ lw     $t1, %lo(jtbl_0)($at)
/* 0578 */ addu   $t1, $t1, $gp
/* 057C */ jr     $t1
/* 0580 */ nop
.L584:
/* 0584 */ lw     $t9, GOT_bitTableGet($gp)
/* 0588 */ addiu  $a0, $zero, 0x5B5
/* 058C */ jalr   $t9
/* 0590 */ nop
/* 0594 */ bnez   $v0, .L5CC
/* 0598 */ lw     $gp, 0x20($sp)
/* 059C */ lw     $t9, GOT_bitTableGet($gp)
/* 05A0 */ addiu  $a0, $zero, 0x594
/* 05A4 */ jalr   $t9
/* 05A8 */ nop
/* 05AC */ beqz   $v0, .L5CC
/* 05B0 */ lw     $gp, 0x20($sp)
/* 05B4 */ lw     $t9, GOT_bitTableSet($gp)
/* 05B8 */ addiu  $a0, $zero, 0x5B5
/* 05BC */ addiu  $a1, $zero, 0x1
/* 05C0 */ jalr   $t9
/* 05C4 */ nop
/* 05C8 */ lw     $gp, 0x20($sp)
.L5CC:
/* 05CC */ lw     $t9, GOT_bitTableSet($gp)
/* 05D0 */ addiu  $a0, $zero, 0x5B9
/* 05D4 */ or     $a1, $zero, $zero
/* 05D8 */ jalr   $t9
/* 05DC */ nop
/* 05E0 */ lw     $gp, 0x20($sp)
/* 05E4 */ lw     $a0, 0x50($sp)
/* 05E8 */ lw     $a1, 0x48($sp)
/* 05EC */ lw     $t9, GOT_vec3fDistance($gp)
/* 05F0 */ addiu  $a0, $a0, 0x18
/* 05F4 */ addiu  $a1, $a1, 0x18
/* 05F8 */ jalr   $t9
/* 05FC */ nop
/* 0600 */ lh     $t2, 0x0($s0)
/* 0604 */ lw     $gp, 0x20($sp)
/* 0608 */ addiu  $t3, $zero, 0x1
/* 060C */ mtc1   $t2, $f6
/* 0610 */ nop
/* 0614 */ cvt.s.w $f10, $f6
/* 0618 */ c.lt.s $f0, $f10
/* 061C */ nop
/* 0620 */ bc1fl  .LC6C
/* 0624 */ lw     $ra, 0x24($sp)
/* 0628 */ sb     $t3, 0xF($s0)
/* 062C */ lw     $t9, GOT_bitTableSet($gp)
/* 0630 */ addiu  $a0, $zero, 0x129
/* 0634 */ or     $a1, $zero, $zero
/* 0638 */ jalr   $t9
/* 063C */ nop
/* 0640 */ lw     $gp, 0x20($sp)
/* 0644 */ or     $a0, $zero, $zero
/* 0648 */ lw     $a1, 0x50($sp)
/* 064C */ lw     $t4, GOT_gDLL_animseq($gp)
/* 0650 */ addiu  $a2, $zero, -0x1
/* 0654 */ lw     $t4, 0x0($t4)
/* 0658 */ lw     $t5, 0x0($t4)
/* 065C */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 0660 */ jalr   $t9
/* 0664 */ nop
/* 0668 */ lw     $gp, 0x20($sp)
/* 066C */ addiu  $a0, $zero, 0x102B
/* 0670 */ addiu  $a1, $zero, 0x1
/* 0674 */ lw     $t9, GOT_dllLoad($gp)
/* 0678 */ jalr   $t9
/* 067C */ nop
/* 0680 */ addiu  $t6, $zero, -0x1
/* 0684 */ sw     $v0, 0x40($sp)
/* 0688 */ sw     $t6, 0x10($sp)
/* 068C */ sw     $zero, 0x14($sp)
/* 0690 */ lw     $t7, 0x0($v0)
/* 0694 */ lw     $gp, 0x20($sp)
/* 0698 */ lw     $a0, 0x50($sp)
/* 069C */ lw     $t9, 0x4($t7)
/* 06A0 */ or     $a1, $zero, $zero
/* 06A4 */ or     $a2, $zero, $zero
/* 06A8 */ jalr   $t9
/* 06AC */ addiu  $a3, $zero, 0x1
/* 06B0 */ lw     $gp, 0x20($sp)
/* 06B4 */ lw     $a0, 0x40($sp)
/* 06B8 */ lw     $t9, GOT_dllFree($gp)
/* 06BC */ jalr   $t9
/* 06C0 */ nop
/* 06C4 */ lw     $gp, 0x20($sp)
/* 06C8 */ addiu  $a0, $zero, 0x102C
/* 06CC */ addiu  $a1, $zero, 0x1
/* 06D0 */ lw     $t9, GOT_dllLoad($gp)
/* 06D4 */ jalr   $t9
/* 06D8 */ nop
/* 06DC */ addiu  $t8, $zero, -0x1
/* 06E0 */ sw     $v0, 0x40($sp)
/* 06E4 */ sw     $t8, 0x10($sp)
/* 06E8 */ sw     $zero, 0x14($sp)
/* 06EC */ lw     $t0, 0x0($v0)
/* 06F0 */ lw     $gp, 0x20($sp)
/* 06F4 */ lw     $a0, 0x50($sp)
/* 06F8 */ lw     $t9, 0x4($t0)
/* 06FC */ or     $a1, $zero, $zero
/* 0700 */ or     $a2, $zero, $zero
/* 0704 */ jalr   $t9
/* 0708 */ addiu  $a3, $zero, 0x1
/* 070C */ lw     $gp, 0x20($sp)
/* 0710 */ lw     $a0, 0x40($sp)
/* 0714 */ lw     $t9, GOT_dllFree($gp)
/* 0718 */ jalr   $t9
/* 071C */ nop
/* 0720 */ lw     $gp, 0x20($sp)
/* 0724 */ addiu  $a0, $zero, 0x126
/* 0728 */ or     $a1, $zero, $zero
/* 072C */ lw     $t9, GOT_bitTableSet($gp)
/* 0730 */ jalr   $t9
/* 0734 */ nop
/* 0738 */ lw     $gp, 0x20($sp)
/* 073C */ addiu  $a0, $s0, 0xC
/* 0740 */ lw     $t1, GOT_gDLL_modgfx($gp)
/* 0744 */ lw     $t1, 0x0($t1)
/* 0748 */ lw     $t2, 0x0($t1)
/* 074C */ lw     $t9, 0x20($t2)  # gDLL_modgfx[7]
/* 0750 */ jalr   $t9
/* 0754 */ nop
/* 0758 */ b      .LC68
/* 075C */ lw     $gp, 0x20($sp)
.L760:
/* 0760 */ lbu    $t3, 0x10($s0)
/* 0764 */ addiu  $at, $zero, 0x1
/* 0768 */ addiu  $t4, $zero, 0x2
/* 076C */ bne    $t3, $at, .LC68
/* 0770 */ addiu  $t5, $zero, 0xA0
/* 0774 */ sb     $t4, 0xF($s0)
/* 0778 */ b      .LC68
/* 077C */ sh     $t5, 0x2($s0)
.L780:
/* 0780 */ lbu    $t6, 0xE($s0)
/* 0784 */ bnez   $t6, .L7BC
/* 0788 */ nop
/* 078C */ lw     $t9, GOT_bitTableGet($gp)
/* 0790 */ addiu  $a0, $zero, 0x1CD
/* 0794 */ jalr   $t9
/* 0798 */ nop
/* 079C */ bnez   $v0, .L7BC
/* 07A0 */ lw     $gp, 0x20($sp)
/* 07A4 */ lw     $t9, GOT_bitTableSet($gp)
/* 07A8 */ addiu  $a0, $zero, 0x1CD
/* 07AC */ addiu  $a1, $zero, 0x1
/* 07B0 */ jalr   $t9
/* 07B4 */ nop
/* 07B8 */ lw     $gp, 0x20($sp)
.L7BC:
/* 07BC */ lw     $t9, GOT_bitTableGet($gp)
/* 07C0 */ addiu  $a0, $zero, 0x5B2
/* 07C4 */ jalr   $t9
/* 07C8 */ nop
/* 07CC */ beqz   $v0, .LC68
/* 07D0 */ lw     $gp, 0x20($sp)
/* 07D4 */ lbu    $t7, 0xE($s0)
/* 07D8 */ addiu  $t0, $zero, 0x64
/* 07DC */ addiu  $at, $zero, 0x1
/* 07E0 */ addiu  $t8, $t7, 0x1
/* 07E4 */ andi   $t1, $t8, 0xFF
/* 07E8 */ sb     $t8, 0xE($s0)
/* 07EC */ bne    $t1, $at, .LC68
/* 07F0 */ sh     $t0, 0x2($s0)
/* 07F4 */ lw     $t2, GOT_gDLL_animseq($gp)
/* 07F8 */ addiu  $a0, $zero, 0x3
/* 07FC */ lw     $a1, 0x50($sp)
/* 0800 */ lw     $t2, 0x0($t2)
/* 0804 */ addiu  $a2, $zero, -0x1
/* 0808 */ lw     $t9, 0x0($t2)
/* 080C */ lw     $t9, 0x48($t9)  # gDLL_animseq[17]
/* 0810 */ jalr   $t9
/* 0814 */ nop
/* 0818 */ b      .LC68
/* 081C */ lw     $gp, 0x20($sp)
.L820:
/* 0820 */ lw     $t3, GOT_gDLL_animseq($gp)
/* 0824 */ addiu  $a0, $zero, 0x5
/* 0828 */ lw     $a1, 0x50($sp)
/* 082C */ lw     $t3, 0x0($t3)
/* 0830 */ addiu  $a2, $zero, -0x1
/* 0834 */ lw     $t4, 0x0($t3)
/* 0838 */ lw     $t9, 0x48($t4)  # gDLL_animseq[17]
/* 083C */ jalr   $t9
/* 0840 */ nop
/* 0844 */ lw     $gp, 0x20($sp)
/* 0848 */ addiu  $t5, $zero, 0x3
/* 084C */ addiu  $t6, $zero, -0x3
/* 0850 */ sb     $t5, 0xF($s0)
/* 0854 */ sh     $zero, 0x2($s0)
/* 0858 */ b      .LC68
/* 085C */ sh     $t6, 0xA($s0)
.L860:
/* 0860 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 0864 */ addiu  $a0, $zero, 0x4
/* 0868 */ lw     $a1, 0x50($sp)
/* 086C */ lw     $t7, 0x0($t7)
/* 0870 */ addiu  $a2, $zero, -0x1
/* 0874 */ lw     $t8, 0x0($t7)
/* 0878 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 087C */ jalr   $t9
/* 0880 */ nop
/* 0884 */ lw     $gp, 0x20($sp)
/* 0888 */ addiu  $t0, $zero, 0x6
/* 088C */ addiu  $t1, $zero, -0x3
/* 0890 */ sb     $t0, 0xF($s0)
/* 0894 */ sh     $zero, 0x2($s0)
/* 0898 */ b      .LC68
/* 089C */ sh     $t1, 0xA($s0)
.L8A0:
/* 08A0 */ lw     $t4, GOT_gDLL_amseq($gp)
/* 08A4 */ lbu    $a3, 0x9($s0)
/* 08A8 */ sw     $zero, 0x10($sp)
/* 08AC */ lw     $t4, 0x0($t4)
/* 08B0 */ sll    $t2, $a3, 16
/* 08B4 */ sra    $a3, $t2, 16
/* 08B8 */ lw     $t5, 0x0($t4)
/* 08BC */ addiu  $a0, $zero, 0x3
/* 08C0 */ addiu  $a1, $zero, 0x35
/* 08C4 */ lw     $t9, 0x18($t5)  # gDLL_amseq[5]
/* 08C8 */ addiu  $a2, $zero, 0x50
/* 08CC */ jalr   $t9
/* 08D0 */ nop
/* 08D4 */ lw     $gp, 0x20($sp)
/* 08D8 */ addiu  $t6, $zero, 0x1
/* 08DC */ sh     $t6, 0xA($s0)
/* 08E0 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 08E4 */ lw     $a1, 0x50($sp)
/* 08E8 */ addiu  $a0, $zero, 0x2
/* 08EC */ lw     $t7, 0x0($t7)
/* 08F0 */ addiu  $a2, $zero, -0x1
/* 08F4 */ lw     $t8, 0x0($t7)
/* 08F8 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 08FC */ jalr   $t9
/* 0900 */ nop
/* 0904 */ lw     $gp, 0x20($sp)
/* 0908 */ addiu  $a0, $zero, 0x4
/* 090C */ lw     $a1, 0x50($sp)
/* 0910 */ lw     $at, GOT_ro($gp)
/* 0914 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0918 */ addiu  $a2, $sp, 0x38
/* 091C */ lwc1   $f0, %lo(ro_24)($at)
/* 0920 */ jalr   $t9
/* 0924 */ swc1   $f0, 0x38($sp)
/* 0928 */ lw     $gp, 0x20($sp)
/* 092C */ beqz   $v0, .L944
/* 0930 */ or     $a0, $v0, $zero
/* 0934 */ lw     $t9, GOT_objDelete($gp)
/* 0938 */ jalr   $t9
/* 093C */ nop
/* 0940 */ lw     $gp, 0x20($sp)
.L944:
/* 0944 */ addiu  $t0, $zero, 0x190
/* 0948 */ sb     $zero, 0xF($s0)
/* 094C */ sh     $t0, 0x2($s0)
/* 0950 */ lw     $t9, GOT_bitTableSet($gp)
/* 0954 */ addiu  $a0, $zero, 0x129
/* 0958 */ addiu  $a1, $zero, 0x1
/* 095C */ jalr   $t9
/* 0960 */ nop
/* 0964 */ lw     $gp, 0x20($sp)
/* 0968 */ addiu  $a0, $zero, 0x126
/* 096C */ addiu  $a1, $zero, 0x1
/* 0970 */ lw     $t9, GOT_bitTableSet($gp)
/* 0974 */ jalr   $t9
/* 0978 */ nop
/* 097C */ lw     $gp, 0x20($sp)
/* 0980 */ addiu  $a0, $zero, 0x127
/* 0984 */ addiu  $a1, $zero, 0x1
/* 0988 */ lw     $t9, GOT_bitTableSet($gp)
/* 098C */ jalr   $t9
/* 0990 */ nop
/* 0994 */ lw     $gp, 0x20($sp)
/* 0998 */ addiu  $a0, $zero, 0x5B2
/* 099C */ or     $a1, $zero, $zero
/* 09A0 */ lw     $t9, GOT_bitTableSet($gp)
/* 09A4 */ jalr   $t9
/* 09A8 */ nop
/* 09AC */ lw     $gp, 0x20($sp)
/* 09B0 */ addiu  $a0, $zero, 0x5B9
/* 09B4 */ addiu  $a1, $zero, 0x1
/* 09B8 */ lw     $t9, GOT_bitTableSet($gp)
/* 09BC */ jalr   $t9
/* 09C0 */ nop
/* 09C4 */ lw     $gp, 0x20($sp)
/* 09C8 */ addiu  $a0, $zero, 0x1012
/* 09CC */ addiu  $a1, $zero, 0x1
/* 09D0 */ lw     $t9, GOT_dllLoad($gp)
/* 09D4 */ jalr   $t9
/* 09D8 */ nop
/* 09DC */ addiu  $t1, $zero, -0x1
/* 09E0 */ sw     $v0, 0x40($sp)
/* 09E4 */ sw     $t1, 0x10($sp)
/* 09E8 */ sw     $zero, 0x14($sp)
/* 09EC */ lw     $t2, 0x0($v0)
/* 09F0 */ lw     $gp, 0x20($sp)
/* 09F4 */ lw     $a0, 0x50($sp)
/* 09F8 */ lw     $t9, 0x4($t2)
/* 09FC */ or     $a1, $zero, $zero
/* 0A00 */ or     $a2, $zero, $zero
/* 0A04 */ jalr   $t9
/* 0A08 */ addiu  $a3, $zero, 0x402
/* 0A0C */ lw     $gp, 0x20($sp)
/* 0A10 */ sh     $v0, 0xC($s0)
/* 0A14 */ lw     $a0, 0x40($sp)
/* 0A18 */ lw     $t9, GOT_dllFree($gp)
/* 0A1C */ jalr   $t9
/* 0A20 */ nop
/* 0A24 */ lw     $gp, 0x20($sp)
/* 0A28 */ addiu  $a0, $zero, 0x1CD
/* 0A2C */ or     $a1, $zero, $zero
/* 0A30 */ lw     $t9, GOT_bitTableSet($gp)
/* 0A34 */ jalr   $t9
/* 0A38 */ nop
/* 0A3C */ lw     $gp, 0x20($sp)
/* 0A40 */ sb     $zero, 0xE($s0)
/* 0A44 */ b      .LC68
/* 0A48 */ sb     $zero, 0x10($s0)
.LA4C:
/* 0A4C */ lw     $at, GOT_ro($gp)
/* 0A50 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0A54 */ addiu  $a0, $zero, 0x4
/* 0A58 */ lwc1   $f0, %lo(ro_28)($at)
/* 0A5C */ lw     $a1, 0x50($sp)
/* 0A60 */ addiu  $a2, $sp, 0x38
/* 0A64 */ jalr   $t9
/* 0A68 */ swc1   $f0, 0x38($sp)
/* 0A6C */ lw     $gp, 0x20($sp)
/* 0A70 */ beqz   $v0, .LA88
/* 0A74 */ or     $a0, $v0, $zero
/* 0A78 */ lw     $t9, GOT_objDelete($gp)
/* 0A7C */ jalr   $t9
/* 0A80 */ nop
/* 0A84 */ lw     $gp, 0x20($sp)
.LA88:
/* 0A88 */ lw     $t9, GOT_bitTableGet($gp)
/* 0A8C */ addiu  $a0, $zero, 0x1CE
/* 0A90 */ jalr   $t9
/* 0A94 */ nop
/* 0A98 */ beqz   $v0, .LB08
/* 0A9C */ lw     $gp, 0x20($sp)
/* 0AA0 */ lw     $t6, GOT_gDLL_amseq($gp)
/* 0AA4 */ addiu  $t3, $zero, 0x1
/* 0AA8 */ sh     $t3, 0x8($s0)
/* 0AAC */ lw     $t6, 0x0($t6)
/* 0AB0 */ lbu    $a3, 0x9($s0)
/* 0AB4 */ sw     $zero, 0x10($sp)
/* 0AB8 */ lw     $t7, 0x0($t6)
/* 0ABC */ sll    $t4, $a3, 16
/* 0AC0 */ sra    $a3, $t4, 16
/* 0AC4 */ lw     $t9, 0x18($t7)  # gDLL_amseq[5]
/* 0AC8 */ addiu  $a0, $zero, 0x3
/* 0ACC */ addiu  $a1, $zero, 0x2C
/* 0AD0 */ jalr   $t9
/* 0AD4 */ addiu  $a2, $zero, 0x50
/* 0AD8 */ lw     $gp, 0x20($sp)
/* 0ADC */ addiu  $t8, $zero, 0x1
/* 0AE0 */ sh     $t8, 0xA($s0)
/* 0AE4 */ lw     $t9, GOT_bitTableSet($gp)
/* 0AE8 */ addiu  $a0, $zero, 0x129
/* 0AEC */ addiu  $a1, $zero, 0x1
/* 0AF0 */ jalr   $t9
/* 0AF4 */ nop
/* 0AF8 */ lw     $gp, 0x20($sp)
/* 0AFC */ addiu  $t0, $zero, 0x5
/* 0B00 */ b      .LC68
/* 0B04 */ sb     $t0, 0xF($s0)
.LB08:
/* 0B08 */ lw     $t9, GOT_bitTableSet($gp)
/* 0B0C */ addiu  $a0, $zero, 0x126
/* 0B10 */ or     $a1, $zero, $zero
/* 0B14 */ jalr   $t9
/* 0B18 */ nop
/* 0B1C */ lw     $gp, 0x20($sp)
/* 0B20 */ lbu    $a3, 0x9($s0)
/* 0B24 */ sw     $zero, 0x10($sp)
/* 0B28 */ lw     $t3, GOT_gDLL_amseq($gp)
/* 0B2C */ sll    $t1, $a3, 16
/* 0B30 */ sra    $a3, $t1, 16
/* 0B34 */ lw     $t3, 0x0($t3)
/* 0B38 */ addiu  $a0, $zero, 0x3
/* 0B3C */ addiu  $a1, $zero, 0x2A
/* 0B40 */ lw     $t4, 0x0($t3)
/* 0B44 */ addiu  $a2, $zero, 0x50
/* 0B48 */ lw     $t9, 0x18($t4)  # gDLL_amseq[5]
/* 0B4C */ jalr   $t9
/* 0B50 */ nop
/* 0B54 */ lw     $gp, 0x20($sp)
/* 0B58 */ addiu  $t5, $zero, 0x1
/* 0B5C */ sh     $t5, 0xA($s0)
/* 0B60 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 0B64 */ lw     $a1, 0x50($sp)
/* 0B68 */ addiu  $a0, $zero, 0x1
/* 0B6C */ lw     $t6, 0x0($t6)
/* 0B70 */ addiu  $a2, $zero, -0x1
/* 0B74 */ lw     $t7, 0x0($t6)
/* 0B78 */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 0B7C */ jalr   $t9
/* 0B80 */ nop
/* 0B84 */ b      .LC68
/* 0B88 */ lw     $gp, 0x20($sp)
.LB8C:
/* 0B8C */ lw     $t9, GOT_bitTableGet($gp)
/* 0B90 */ addiu  $a0, $zero, 0xFD
/* 0B94 */ jalr   $t9
/* 0B98 */ nop
/* 0B9C */ bnez   $v0, .LBBC
/* 0BA0 */ lw     $gp, 0x20($sp)
/* 0BA4 */ lw     $t9, GOT_bitTableSet($gp)
/* 0BA8 */ addiu  $a0, $zero, 0xFD
/* 0BAC */ addiu  $a1, $zero, 0x1
/* 0BB0 */ jalr   $t9
/* 0BB4 */ nop
/* 0BB8 */ lw     $gp, 0x20($sp)
.LBBC:
/* 0BBC */ lw     $t9, GOT_bitTableSet($gp)
/* 0BC0 */ addiu  $a0, $zero, 0x1CF
/* 0BC4 */ or     $a1, $zero, $zero
/* 0BC8 */ jalr   $t9
/* 0BCC */ nop
/* 0BD0 */ lw     $gp, 0x20($sp)
/* 0BD4 */ addiu  $a0, $zero, 0x127
/* 0BD8 */ or     $a1, $zero, $zero
/* 0BDC */ lw     $t9, GOT_bitTableSet($gp)
/* 0BE0 */ jalr   $t9
/* 0BE4 */ nop
/* 0BE8 */ lw     $gp, 0x20($sp)
/* 0BEC */ addiu  $t8, $zero, 0x5
/* 0BF0 */ sb     $t8, 0xF($s0)
/* 0BF4 */ lw     $t2, GOT_gDLL_amseq($gp)
/* 0BF8 */ lbu    $a3, 0x9($s0)
/* 0BFC */ sw     $zero, 0x10($sp)
/* 0C00 */ lw     $t2, 0x0($t2)
/* 0C04 */ sll    $t0, $a3, 16
/* 0C08 */ sra    $a3, $t0, 16
/* 0C0C */ lw     $t3, 0x0($t2)
/* 0C10 */ addiu  $a0, $zero, 0x3
/* 0C14 */ addiu  $a1, $zero, 0x2C
/* 0C18 */ lw     $t9, 0x18($t3)  # gDLL_amseq[5]
/* 0C1C */ addiu  $a2, $zero, 0x50
/* 0C20 */ jalr   $t9
/* 0C24 */ nop
/* 0C28 */ lw     $gp, 0x20($sp)
/* 0C2C */ addiu  $a0, $zero, 0x1CE
/* 0C30 */ addiu  $a1, $zero, 0x1
/* 0C34 */ lw     $t9, GOT_bitTableSet($gp)
/* 0C38 */ jalr   $t9
/* 0C3C */ nop
/* 0C40 */ lw     $gp, 0x20($sp)
/* 0C44 */ addiu  $a0, $zero, 0xB
/* 0C48 */ addiu  $a1, $zero, 0x6
/* 0C4C */ lw     $t4, GOT_gDLL_gameplay($gp)
/* 0C50 */ lw     $t4, 0x0($t4)
/* 0C54 */ lw     $t5, 0x0($t4)
/* 0C58 */ lw     $t9, 0x44($t5)  # gDLL_gameplay[16]
/* 0C5C */ jalr   $t9
/* 0C60 */ nop
/* 0C64 */ lw     $gp, 0x20($sp)
.LC68:
/* 0C68 */ lw     $ra, 0x24($sp)
.LC6C:
/* 0C6C */ lw     $s0, 0x1C($sp)
/* 0C70 */ addiu  $sp, $sp, 0x50
/* 0C74 */ jr     $ra
/* 0C78 */ nop

# export 2
glabel CCSH_Shrine_update
/* 0C7C */ sw     $a0, 0x0($sp)
/* 0C80 */ jr     $ra
/* 0C84 */ nop

# export 3
glabel CCSH_Shrine_print
/* 0C88 */ lui    $gp, 0x0
/* 0C8C */ ori    $gp, $gp, 0x0
/* 0C90 */ nop
/* 0C94 */ addiu  $sp, $sp, -0x28
/* 0C98 */ sw     $ra, 0x24($sp)
/* 0C9C */ sw     $gp, 0x20($sp)
/* 0CA0 */ lb     $t6, 0x3F($sp)
/* 0CA4 */ lw     $t7, 0x38($sp)
/* 0CA8 */ lui    $at, 0x3F80
/* 0CAC */ beql   $t6, $zero, .LCD0
/* 0CB0 */ lw     $ra, 0x24($sp)
/* 0CB4 */ lw     $t9, GOT_objDrawModel($gp)
/* 0CB8 */ mtc1   $at, $f18
/* 0CBC */ sw     $t7, 0x10($sp)
/* 0CC0 */ jalr   $t9
/* 0CC4 */ swc1   $f18, 0x14($sp)
/* 0CC8 */ lw     $gp, 0x20($sp)
/* 0CCC */ lw     $ra, 0x24($sp)
.LCD0:
/* 0CD0 */ addiu  $sp, $sp, 0x28
/* 0CD4 */ jr     $ra
/* 0CD8 */ nop

# export 4
glabel CCSH_Shrine_free
/* 0CDC */ lui    $gp, 0x0
/* 0CE0 */ ori    $gp, $gp, 0x0
/* 0CE4 */ nop
/* 0CE8 */ addiu  $sp, $sp, -0x20
/* 0CEC */ sw     $ra, 0x1C($sp)
/* 0CF0 */ sw     $gp, 0x18($sp)
/* 0CF4 */ sw     $a1, 0x24($sp)
/* 0CF8 */ lw     $t6, GOT_gDLL_modgfx($gp)
/* 0CFC */ lw     $t6, 0x0($t6)
/* 0D00 */ lw     $t7, 0x0($t6)
/* 0D04 */ lw     $t9, 0x18($t7)  # gDLL_modgfx[5]
/* 0D08 */ jalr   $t9
/* 0D0C */ nop
/* 0D10 */ lw     $gp, 0x18($sp)
/* 0D14 */ addiu  $a0, $zero, 0x3
/* 0D18 */ or     $a1, $zero, $zero
/* 0D1C */ lw     $t8, GOT_gDLL_amseq($gp)
/* 0D20 */ lw     $t8, 0x0($t8)
/* 0D24 */ lw     $t0, 0x0($t8)
/* 0D28 */ lw     $t9, 0x38($t0)  # gDLL_amseq[13]
/* 0D2C */ jalr   $t9
/* 0D30 */ nop
/* 0D34 */ lw     $gp, 0x18($sp)
/* 0D38 */ addiu  $a0, $zero, 0x2
/* 0D3C */ or     $a1, $zero, $zero
/* 0D40 */ lw     $t1, GOT_gDLL_amseq($gp)
/* 0D44 */ lw     $t1, 0x0($t1)
/* 0D48 */ lw     $t2, 0x0($t1)
/* 0D4C */ lw     $t9, 0x38($t2)  # gDLL_amseq[13]
/* 0D50 */ jalr   $t9
/* 0D54 */ nop
/* 0D58 */ lw     $gp, 0x18($sp)
/* 0D5C */ lw     $ra, 0x1C($sp)
/* 0D60 */ addiu  $sp, $sp, 0x20
/* 0D64 */ jr     $ra
/* 0D68 */ nop

# export 5
glabel CCSH_Shrine_getModelFlags
/* 0D6C */ sw     $a0, 0x0($sp)
/* 0D70 */ or     $v0, $zero, $zero
/* 0D74 */ jr     $ra
/* 0D78 */ nop

# export 6
glabel CCSH_Shrine_getStateSize
/* 0D7C */ sw     $a0, 0x0($sp)
/* 0D80 */ sw     $a1, 0x4($sp)
/* 0D84 */ addiu  $v0, $zero, 0x14
/* 0D88 */ jr     $ra
/* 0D8C */ nop

# Sequence events; in state 7 A goes on to state 8, B stays in 7.
glabel CCSH_Shrine_seqCallback
/* 0D90 */ lui    $gp, 0x0
/* 0D94 */ ori    $gp, $gp, 0x0
/* 0D98 */ nop
/* 0D9C */ addiu  $sp, $sp, -0x40
/* 0DA0 */ sw     $s6, 0x34($sp)
/* 0DA4 */ sw     $s1, 0x20($sp)
/* 0DA8 */ or     $s1, $a0, $zero
/* 0DAC */ or     $s6, $a2, $zero
/* 0DB0 */ sw     $ra, 0x3C($sp)
/* 0DB4 */ sw     $gp, 0x38($sp)
/* 0DB8 */ sw     $s5, 0x30($sp)
/* 0DBC */ sw     $s4, 0x2C($sp)
/* 0DC0 */ sw     $s3, 0x28($sp)
/* 0DC4 */ sw     $s2, 0x24($sp)
/* 0DC8 */ sw     $s0, 0x1C($sp)
/* 0DCC */ sw     $a1, 0x44($sp)
/* 0DD0 */ sw     $a3, 0x4C($sp)
/* 0DD4 */ lw     $s0, 0xB8($s1)
/* 0DD8 */ addiu  $t6, $zero, -0x1
/* 0DDC */ sh     $t6, 0x7A($s6)
/* 0DE0 */ sb     $zero, 0x62($s6)
/* 0DE4 */ lh     $v0, 0xA($s0)
/* 0DE8 */ beql   $v0, $zero, .LE6C
/* 0DEC */ lbu    $t3, 0x98($s6)
/* 0DF0 */ lh     $t7, 0x8($s0)
/* 0DF4 */ addu   $t8, $t7, $v0
/* 0DF8 */ sh     $t8, 0x8($s0)
/* 0DFC */ lh     $v1, 0x8($s0)
/* 0E00 */ slti   $at, $v1, 0x2
/* 0E04 */ beql   $at, $zero, .LE28
/* 0E08 */ slti   $at, $v1, 0x46
/* 0E0C */ bgtz   $v0, .LE24
/* 0E10 */ addiu  $t9, $zero, 0x1
/* 0E14 */ sh     $t9, 0x8($s0)
/* 0E18 */ lh     $v1, 0x8($s0)
/* 0E1C */ b      .LE44
/* 0E20 */ sh     $zero, 0xA($s0)
.LE24:
/* 0E24 */ slti   $at, $v1, 0x46
.LE28:
/* 0E28 */ bnez   $at, .LE44
/* 0E2C */ nop
/* 0E30 */ bltz   $v0, .LE44
/* 0E34 */ addiu  $t0, $zero, 0x46
/* 0E38 */ sh     $t0, 0x8($s0)
/* 0E3C */ lh     $v1, 0x8($s0)
/* 0E40 */ sh     $zero, 0xA($s0)
.LE44:
/* 0E44 */ lw     $t1, GOT_gDLL_amseq($gp)
/* 0E48 */ addiu  $a0, $zero, 0x3
/* 0E4C */ andi   $a1, $v1, 0xFF
/* 0E50 */ lw     $t1, 0x0($t1)
/* 0E54 */ lw     $t2, 0x0($t1)
/* 0E58 */ lw     $t9, 0x38($t2)  # gDLL_amseq[13]
/* 0E5C */ jalr   $t9
/* 0E60 */ nop
/* 0E64 */ lw     $gp, 0x38($sp)
/* 0E68 */ lbu    $t3, 0x98($s6)
.LE6C:
/* 0E6C */ or     $s4, $zero, $zero
/* 0E70 */ blezl  $t3, .L10C8
/* 0E74 */ lbu    $t7, 0xF($s0)
/* 0E78 */ lw     $s5, GOT_data($gp)
/* 0E7C */ or     $s2, $s6, $zero
/* 0E80 */ addiu  $s3, $zero, -0x3
/* 0E84 */ addiu  $s5, $s5, %lo(data_0)
/* 0E88 */ lbu    $v0, 0x8E($s2)
.LE8C:
/* 0E8C */ beqz   $v0, .L10A8
/* 0E90 */ addiu  $t4, $v0, -0x1
/* 0E94 */ sltiu  $at, $t4, 0xB
/* 0E98 */ beql   $at, $zero, .L10AC
/* 0E9C */ sb     $zero, 0x8E($s2)
/* 0EA0 */ lw     $at, GOT_ro($gp)
/* 0EA4 */ sll    $t4, $t4, 2
/* 0EA8 */ addu   $at, $at, $t4
/* 0EAC */ lw     $t4, %lo(jtbl_2C)($at)
/* 0EB0 */ addu   $t4, $t4, $gp
/* 0EB4 */ jr     $t4
/* 0EB8 */ nop
.LEBC:
/* 0EBC */ addiu  $t5, $zero, 0x7
/* 0EC0 */ b      .L10A8
/* 0EC4 */ sb     $t5, 0xF($s0)
.LEC8:
/* 0EC8 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0ECC */ or     $a0, $s1, $zero
/* 0ED0 */ or     $a1, $s1, $zero
/* 0ED4 */ addiu  $a2, $zero, 0xC3
/* 0ED8 */ jalr   $t9
/* 0EDC */ or     $a3, $zero, $zero
/* 0EE0 */ b      .L10A8
/* 0EE4 */ lw     $gp, 0x38($sp)
.LEE8:
/* 0EE8 */ lw     $v0, GOT_D_80092A7C($gp)
/* 0EEC */ addiu  $at, $zero, -0x1
/* 0EF0 */ or     $a1, $s1, $zero
/* 0EF4 */ lw     $v0, 0x0($v0)
/* 0EF8 */ or     $a0, $s1, $zero
/* 0EFC */ bne    $v0, $at, .LF20
/* 0F00 */ nop
/* 0F04 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0F08 */ or     $a0, $s1, $zero
/* 0F0C */ addiu  $a2, $zero, 0x14
/* 0F10 */ jalr   $t9
/* 0F14 */ or     $a3, $zero, $zero
/* 0F18 */ b      .L10A8
/* 0F1C */ lw     $gp, 0x38($sp)
.LF20:
/* 0F20 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0F24 */ or     $a1, $s1, $zero
/* 0F28 */ andi   $a2, $v0, 0xFFFF
/* 0F2C */ jalr   $t9
/* 0F30 */ or     $a3, $zero, $zero
/* 0F34 */ b      .L10A8
/* 0F38 */ lw     $gp, 0x38($sp)
.LF3C:
/* 0F3C */ addiu  $t6, $zero, 0x1
/* 0F40 */ b      .L10A8
/* 0F44 */ sb     $t6, 0x10($s0)
.LF48:
/* 0F48 */ addiu  $t7, $zero, 0x4
/* 0F4C */ addiu  $t8, $zero, 0x2
/* 0F50 */ sb     $t7, 0xF($s0)
/* 0F54 */ sb     $t8, 0x10($s0)
/* 0F58 */ lw     $t9, GOT_bitTableSet($gp)
/* 0F5C */ addiu  $a0, $zero, 0x129
/* 0F60 */ addiu  $a1, $zero, 0x1
/* 0F64 */ jalr   $t9
/* 0F68 */ nop
/* 0F6C */ lw     $gp, 0x38($sp)
/* 0F70 */ addiu  $a0, $zero, 0x1CF
/* 0F74 */ or     $a1, $zero, $zero
/* 0F78 */ lw     $t9, GOT_bitTableSet($gp)
/* 0F7C */ jalr   $t9
/* 0F80 */ nop
/* 0F84 */ lw     $gp, 0x38($sp)
/* 0F88 */ addiu  $a0, $zero, 0x126
/* 0F8C */ addiu  $a1, $zero, 0x1
/* 0F90 */ lw     $t9, GOT_bitTableSet($gp)
/* 0F94 */ jalr   $t9
/* 0F98 */ nop
/* 0F9C */ lw     $gp, 0x38($sp)
/* 0FA0 */ b      .L10A8
/* 0FA4 */ sh     $s3, 0xA($s0)
.LFA8:
/* 0FA8 */ addiu  $t0, $zero, 0x3
/* 0FAC */ sb     $t0, 0x10($s0)
/* 0FB0 */ sh     $s3, 0xA($s0)
/* 0FB4 */ lw     $t9, GOT_bitTableSet($gp)
/* 0FB8 */ addiu  $a0, $zero, 0x129
/* 0FBC */ addiu  $a1, $zero, 0x1
/* 0FC0 */ jalr   $t9
/* 0FC4 */ nop
/* 0FC8 */ b      .L10A8
/* 0FCC */ lw     $gp, 0x38($sp)
.LFD0:
/* 0FD0 */ lw     $t9, GOT_bitTableSet($gp)
/* 0FD4 */ addiu  $a0, $zero, 0x1CF
/* 0FD8 */ addiu  $a1, $zero, 0x1
/* 0FDC */ jalr   $t9
/* 0FE0 */ nop
/* 0FE4 */ b      .L10A8
/* 0FE8 */ lw     $gp, 0x38($sp)
.LFEC:
/* 0FEC */ lw     $t9, GOT_bitTableSet($gp)
/* 0FF0 */ addiu  $a0, $zero, 0x1CF
/* 0FF4 */ or     $a1, $zero, $zero
/* 0FF8 */ jalr   $t9
/* 0FFC */ nop
/* 1000 */ lw     $gp, 0x38($sp)
/* 1004 */ b      .L10A8
/* 1008 */ sh     $s3, 0xA($s0)
.L100C:
/* 100C */ lw     $t9, GOT_bitTableSet($gp)
/* 1010 */ addiu  $a0, $zero, 0x128
/* 1014 */ addiu  $a1, $zero, 0x1
/* 1018 */ jalr   $t9
/* 101C */ nop
/* 1020 */ lw     $t1, 0x0($s5)
/* 1024 */ lw     $gp, 0x38($sp)
/* 1028 */ bnel   $t1, $zero, .L10AC
/* 102C */ sb     $zero, 0x8E($s2)
/* 1030 */ lw     $t9, GOT_blockTexFind($gp)
/* 1034 */ addiu  $a0, $zero, 0x1
/* 1038 */ jalr   $t9
/* 103C */ nop
/* 1040 */ lw     $gp, 0x38($sp)
/* 1044 */ b      .L10A8
/* 1048 */ sw     $v0, 0x0($s5)
.L104C:
/* 104C */ lw     $t9, GOT_bitTableSet($gp)
/* 1050 */ addiu  $a0, $zero, 0x127
/* 1054 */ addiu  $a1, $zero, 0x1
/* 1058 */ jalr   $t9
/* 105C */ nop
/* 1060 */ b      .L10A8
/* 1064 */ lw     $gp, 0x38($sp)
.L1068:
/* 1068 */ lw     $t4, GOT_gDLL_amseq($gp)
/* 106C */ addiu  $t2, $zero, 0x64
/* 1070 */ sh     $t2, 0x8($s0)
/* 1074 */ lbu    $a3, 0x9($s0)
/* 1078 */ lw     $t4, 0x0($t4)
/* 107C */ sw     $zero, 0x10($sp)
/* 1080 */ sll    $t9, $a3, 16
/* 1084 */ lw     $t5, 0x0($t4)
/* 1088 */ sra    $a3, $t9, 16
/* 108C */ addiu  $a0, $zero, 0x3
/* 1090 */ lw     $t9, 0x18($t5)  # gDLL_amseq[5]
/* 1094 */ addiu  $a1, $zero, 0x2D
/* 1098 */ addiu  $a2, $zero, 0x50
/* 109C */ jalr   $t9
/* 10A0 */ nop
/* 10A4 */ lw     $gp, 0x38($sp)
.L10A8:
/* 10A8 */ sb     $zero, 0x8E($s2)
.L10AC:
/* 10AC */ lbu    $t6, 0x98($s6)
/* 10B0 */ addiu  $s4, $s4, 0x1
/* 10B4 */ addiu  $s2, $s2, 0x1
/* 10B8 */ slt    $at, $s4, $t6
/* 10BC */ bnel   $at, $zero, .LE8C
/* 10C0 */ lbu    $v0, 0x8E($s2)
/* 10C4 */ lbu    $t7, 0xF($s0)
.L10C8:
/* 10C8 */ addiu  $at, $zero, 0x7
/* 10CC */ bnel   $t7, $at, .L116C
/* 10D0 */ or     $v0, $zero, $zero
/* 10D4 */ lw     $t9, GOT_joyGetButtons($gp)
/* 10D8 */ or     $a0, $zero, $zero
/* 10DC */ jalr   $t9
/* 10E0 */ nop
/* 10E4 */ andi   $t8, $v0, 0x8000
/* 10E8 */ beqz   $t8, .L1120
/* 10EC */ lw     $gp, 0x38($sp)
/* 10F0 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 10F4 */ lb     $a0, 0x63($s6)
/* 10F8 */ lw     $t0, 0x0($t0)
/* 10FC */ lw     $t1, 0x0($t0)
/* 1100 */ lw     $t9, 0x4C($t1)  # gDLL_animseq[18]
/* 1104 */ jalr   $t9
/* 1108 */ nop
/* 110C */ lw     $gp, 0x38($sp)
/* 1110 */ addiu  $t2, $zero, 0x8
/* 1114 */ sb     $t2, 0xF($s0)
/* 1118 */ b      .L1168
/* 111C */ sh     $zero, 0x2($s0)
.L1120:
/* 1120 */ lw     $t9, GOT_joyGetButtons($gp)
/* 1124 */ or     $a0, $zero, $zero
/* 1128 */ jalr   $t9
/* 112C */ nop
/* 1130 */ andi   $t3, $v0, 0x4000
/* 1134 */ beqz   $t3, .L1168
/* 1138 */ lw     $gp, 0x38($sp)
/* 113C */ lw     $t4, GOT_gDLL_animseq($gp)
/* 1140 */ lb     $a0, 0x63($s6)
/* 1144 */ lw     $t4, 0x0($t4)
/* 1148 */ lw     $t5, 0x0($t4)
/* 114C */ lw     $t9, 0x4C($t5)  # gDLL_animseq[18]
/* 1150 */ jalr   $t9
/* 1154 */ nop
/* 1158 */ lw     $gp, 0x38($sp)
/* 115C */ addiu  $t6, $zero, 0x7
/* 1160 */ sb     $t6, 0xF($s0)
/* 1164 */ sh     $zero, 0x2($s0)
.L1168:
/* 1168 */ or     $v0, $zero, $zero
.L116C:
/* 116C */ lw     $ra, 0x3C($sp)
/* 1170 */ lw     $s0, 0x1C($sp)
/* 1174 */ lw     $s1, 0x20($sp)
/* 1178 */ lw     $s2, 0x24($sp)
/* 117C */ lw     $s3, 0x28($sp)
/* 1180 */ lw     $s4, 0x2C($sp)
/* 1184 */ lw     $s5, 0x30($sp)
/* 1188 */ lw     $s6, 0x34($sp)
/* 118C */ jr     $ra
/* 1190 */ addiu  $sp, $sp, 0x40

# same code as NWSH_Shrine_handleMessages: Messages 0x30005 and 0x30006 set field 0x06 to -3 or 16.
glabel CCSH_Shrine_handleMessages
/* 1194 */ lui    $gp, 0x0
/* 1198 */ ori    $gp, $gp, 0x0
/* 119C */ nop
/* 11A0 */ addiu  $sp, $sp, -0x58
/* 11A4 */ sw     $fp, 0x38($sp)
/* 11A8 */ sw     $s7, 0x30($sp)
/* 11AC */ sw     $s6, 0x2C($sp)
/* 11B0 */ sw     $s5, 0x28($sp)
/* 11B4 */ or     $s5, $a0, $zero
/* 11B8 */ addiu  $s6, $sp, 0x50
/* 11BC */ addiu  $s7, $sp, 0x54
/* 11C0 */ addiu  $fp, $sp, 0x4C
/* 11C4 */ sw     $ra, 0x3C($sp)
/* 11C8 */ sw     $gp, 0x34($sp)
/* 11CC */ sw     $s4, 0x24($sp)
/* 11D0 */ sw     $s3, 0x20($sp)
/* 11D4 */ sw     $s2, 0x1C($sp)
/* 11D8 */ sw     $s1, 0x18($sp)
/* 11DC */ sw     $s0, 0x14($sp)
/* 11E0 */ lw     $t9, GOT_objPopMessage($gp)
/* 11E4 */ lw     $s0, 0xB8($s5)
/* 11E8 */ sw     $zero, 0x4C($sp)
/* 11EC */ or     $a0, $s5, $zero
/* 11F0 */ or     $a1, $s6, $zero
/* 11F4 */ or     $a2, $s7, $zero
/* 11F8 */ jalr   $t9
/* 11FC */ or     $a3, $fp, $zero
/* 1200 */ beqz   $v0, .L1268
/* 1204 */ lw     $gp, 0x34($sp)
/* 1208 */ lui    $s2, 0x3
/* 120C */ lui    $s1, 0x3
/* 1210 */ ori    $s1, $s1, 0x5
/* 1214 */ ori    $s2, $s2, 0x6
/* 1218 */ addiu  $s4, $zero, -0x3
/* 121C */ addiu  $s3, $zero, 0x10
.L1220:
/* 1220 */ lw     $v0, 0x50($sp)
/* 1224 */ or     $a0, $s5, $zero
/* 1228 */ beq    $v0, $s1, .L1240
/* 122C */ nop
/* 1230 */ beql   $v0, $s2, .L124C
/* 1234 */ sh     $s3, 0x6($s0)
/* 1238 */ b      .L124C
/* 123C */ nop
.L1240:
/* 1240 */ b      .L124C
/* 1244 */ sh     $s4, 0x6($s0)
/* 1248 */ sh     $s3, 0x6($s0)
.L124C:
/* 124C */ lw     $t9, GOT_objPopMessage($gp)
/* 1250 */ or     $a1, $s6, $zero
/* 1254 */ or     $a2, $s7, $zero
/* 1258 */ jalr   $t9
/* 125C */ or     $a3, $fp, $zero
/* 1260 */ bnez   $v0, .L1220
/* 1264 */ lw     $gp, 0x34($sp)
.L1268:
/* 1268 */ lw     $ra, 0x3C($sp)
/* 126C */ lw     $s0, 0x14($sp)
/* 1270 */ lw     $s1, 0x18($sp)
/* 1274 */ lw     $s2, 0x1C($sp)
/* 1278 */ lw     $s3, 0x20($sp)
/* 127C */ lw     $s4, 0x24($sp)
/* 1280 */ lw     $s5, 0x28($sp)
/* 1284 */ lw     $s6, 0x2C($sp)
/* 1288 */ lw     $s7, 0x30($sp)
/* 128C */ lw     $fp, 0x38($sp)
/* 1290 */ jr     $ra
/* 1294 */ addiu  $sp, $sp, 0x58
/* 1298 */ nop
/* 129C */ nop

dll_rodata
jtbl_0:
    .gpword .L584
    .gpword .L760
    .gpword .L780
    .gpword .LA4C
    .gpword .LB8C
    .gpword .LC68
    .gpword .L8A0
    .gpword .L820
    .gpword .L860
ro_24:
    .word 0x461C4000  # 10000f
ro_28:
    .word 0x461C4000  # 10000f
jtbl_2C:
    .gpword .LEC8
    .gpword .LEE8
    .gpword .LF3C
    .gpword .LF48
    .gpword .LFA8
    .gpword .LFD0
    .gpword .LFEC
    .gpword .L104C
    .gpword .L100C
    .gpword .L1068
    .gpword .LEBC
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
