# DLL 488 (id 0x8117): WGSH_Shrine (objects: WGSH_Shrine)
# text 0x10F0, rodata 0x60, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   WGSH_Shrine_ctor
dll_dtor   WGSH_Shrine_dtor
dll_export WGSH_Shrine_setup  # 0
dll_export WGSH_Shrine_control  # 1
dll_export WGSH_Shrine_update  # 2
dll_export WGSH_Shrine_print  # 3
dll_export WGSH_Shrine_free  # 4
dll_export WGSH_Shrine_getModelFlags  # 5
dll_export WGSH_Shrine_getStateSize  # 6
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
got_import vec3fDistance, 0x30
got_import gDLL_animseq, 0x34
got_import gDLL_modgfx, 0x38
got_import bitTableGet, 0x3C
got_import D_8008C958, 0x40
got_import diPrintf, 0x44
got_import objDrawModel, 0x48
got_import envFxActionStart, 0x4C
got_import D_80092A7C, 0x50
got_import blockTexFind, 0x54
got_import objPopMessage, 0x58
dll_gp_relocs
    .word WGSH_Shrine_setup
    .word WGSH_Shrine_control
    .word WGSH_Shrine_print
    .word WGSH_Shrine_free
    .word WGSH_Shrine_seqCallback
    .word WGSH_Shrine_handleMessages
dll_data_relocs
dll_got_end

dll_text

glabel WGSH_Shrine_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WGSH_Shrine_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WGSH_Shrine_setup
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
/* 0064 */ sb     $zero, 0x13($s0)
/* 0068 */ sb     $zero, 0x14($s0)
/* 006C */ sh     $zero, 0x2($s0)
/* 0070 */ sb     $zero, 0x12($s0)
/* 0074 */ addiu  $t8, $t8, %lo(WGSH_Shrine_seqCallback)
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
/* 00AC */ addiu  $a0, $zero, 0x1D2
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
/* 00F4 */ addiu  $a0, $zero, 0x2D
/* 00F8 */ addiu  $a1, $zero, 0x1
/* 00FC */ lw     $t9, GOT_bitTableSet($gp)
/* 0100 */ jalr   $t9
/* 0104 */ nop
/* 0108 */ lw     $gp, 0x28($sp)
/* 010C */ addiu  $a0, $zero, 0x40
/* 0110 */ addiu  $a1, $zero, 0x1
/* 0114 */ lw     $t9, GOT_bitTableSet($gp)
/* 0118 */ jalr   $t9
/* 011C */ nop
/* 0120 */ lw     $gp, 0x28($sp)
/* 0124 */ addiu  $a0, $zero, 0x1D7
/* 0128 */ addiu  $a1, $zero, 0x1
/* 012C */ lw     $t9, GOT_bitTableSet($gp)
/* 0130 */ jalr   $t9
/* 0134 */ nop
/* 0138 */ lw     $gp, 0x28($sp)
/* 013C */ addiu  $a0, $zero, 0x1D8
/* 0140 */ or     $a1, $zero, $zero
/* 0144 */ lw     $t9, GOT_bitTableSet($gp)
/* 0148 */ jalr   $t9
/* 014C */ nop
/* 0150 */ lw     $gp, 0x28($sp)
/* 0154 */ addiu  $t9, $zero, 0xC
/* 0158 */ addiu  $t0, $zero, 0x1E
/* 015C */ lw     $t2, GOT_gDLL_amseq($gp)
/* 0160 */ addiu  $t1, $zero, 0xC8
/* 0164 */ sh     $t9, 0x4($s0)
/* 0168 */ sh     $t0, 0x8($s0)
/* 016C */ sh     $t1, 0x2($s0)
/* 0170 */ lw     $t2, 0x0($t2)
/* 0174 */ sw     $zero, 0x10($sp)
/* 0178 */ addiu  $a0, $zero, 0x2
/* 017C */ lw     $t3, 0x0($t2)
/* 0180 */ addiu  $a1, $zero, 0x2B
/* 0184 */ addiu  $a2, $zero, 0x50
/* 0188 */ lw     $t9, 0x18($t3)  # gDLL_amseq[5]
/* 018C */ addiu  $a3, $zero, 0x1
/* 0190 */ jalr   $t9
/* 0194 */ nop
/* 0198 */ lw     $gp, 0x28($sp)
/* 019C */ addiu  $t4, $zero, 0xC8
/* 01A0 */ addiu  $t5, $zero, 0xFA0
/* 01A4 */ sh     $zero, 0x6($s0)
/* 01A8 */ sh     $zero, 0xA($s0)
/* 01AC */ sb     $zero, 0x16($s0)
/* 01B0 */ sh     $t4, 0x10($s0)
/* 01B4 */ sh     $t5, 0xE($s0)
/* 01B8 */ lw     $t9, GOT_dllLoad($gp)
/* 01BC */ addiu  $a0, $zero, 0x1012
/* 01C0 */ addiu  $a1, $zero, 0x1
/* 01C4 */ jalr   $t9
/* 01C8 */ nop
/* 01CC */ addiu  $t6, $zero, -0x1
/* 01D0 */ sw     $v0, 0x30($sp)
/* 01D4 */ sw     $t6, 0x10($sp)
/* 01D8 */ sw     $zero, 0x14($sp)
/* 01DC */ lw     $t7, 0x0($v0)
/* 01E0 */ lw     $gp, 0x28($sp)
/* 01E4 */ or     $a0, $s1, $zero
/* 01E8 */ lw     $t9, 0x4($t7)
/* 01EC */ addiu  $a1, $zero, 0x1
/* 01F0 */ or     $a2, $zero, $zero
/* 01F4 */ jalr   $t9
/* 01F8 */ addiu  $a3, $zero, 0x402
/* 01FC */ lw     $gp, 0x28($sp)
/* 0200 */ sh     $v0, 0xC($s0)
/* 0204 */ lw     $a0, 0x30($sp)
/* 0208 */ lw     $t9, GOT_dllFree($gp)
/* 020C */ jalr   $t9
/* 0210 */ nop
/* 0214 */ lwc1   $f4, 0xC($s1)
/* 0218 */ lwc1   $f6, 0x10($s1)
/* 021C */ lwc1   $f8, 0x14($s1)
/* 0220 */ lw     $gp, 0x28($sp)
/* 0224 */ swc1   $f4, 0x18($s1)
/* 0228 */ swc1   $f6, 0x1C($s1)
/* 022C */ swc1   $f8, 0x20($s1)
/* 0230 */ lw     $ra, 0x2C($sp)
/* 0234 */ lw     $s0, 0x20($sp)
/* 0238 */ lw     $s1, 0x24($sp)
/* 023C */ jr     $ra
/* 0240 */ addiu  $sp, $sp, 0x38

# export 1
glabel WGSH_Shrine_control
/* 0244 */ lui    $gp, 0x0
/* 0248 */ ori    $gp, $gp, 0x0
/* 024C */ nop
/* 0250 */ addiu  $sp, $sp, -0x50
/* 0254 */ sw     $ra, 0x24($sp)
/* 0258 */ sw     $gp, 0x20($sp)
/* 025C */ sw     $s0, 0x1C($sp)
/* 0260 */ sw     $a0, 0x50($sp)
/* 0264 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0268 */ lw     $t6, 0x50($sp)
/* 026C */ jalr   $t9
/* 0270 */ lw     $s0, 0xB8($t6)
/* 0274 */ lw     $gp, 0x20($sp)
/* 0278 */ lui    $at, 0x447A
/* 027C */ mtc1   $at, $f4
/* 0280 */ lw     $t9, GOT_text($gp)
/* 0284 */ sw     $v0, 0x48($sp)
/* 0288 */ lw     $a0, 0x50($sp)
/* 028C */ addiu  $t9, $t9, %lo(WGSH_Shrine_handleMessages)
/* 0290 */ jalr   $t9
/* 0294 */ swc1   $f4, 0x3C($sp)
/* 0298 */ lw     $gp, 0x20($sp)
/* 029C */ addiu  $a0, $zero, 0x127
/* 02A0 */ addiu  $a1, $zero, 0x1
/* 02A4 */ lw     $t9, GOT_bitTableSet($gp)
/* 02A8 */ jalr   $t9
/* 02AC */ nop
/* 02B0 */ lh     $v1, 0x6($s0)
/* 02B4 */ lw     $gp, 0x20($sp)
/* 02B8 */ beql   $v1, $zero, .L330
/* 02BC */ lh     $v0, 0xA($s0)
/* 02C0 */ lh     $t7, 0x4($s0)
/* 02C4 */ addiu  $t9, $zero, 0xC
/* 02C8 */ addu   $t8, $t7, $v1
/* 02CC */ sh     $t8, 0x4($s0)
/* 02D0 */ lh     $v0, 0x4($s0)
/* 02D4 */ slti   $at, $v0, 0xD
/* 02D8 */ beql   $at, $zero, .L2F4
/* 02DC */ slti   $at, $v0, 0x46
/* 02E0 */ sh     $t9, 0x4($s0)
/* 02E4 */ lh     $v0, 0x4($s0)
/* 02E8 */ b      .L308
/* 02EC */ sh     $zero, 0x6($s0)
/* 02F0 */ slti   $at, $v0, 0x46
.L2F4:
/* 02F4 */ bnez   $at, .L308
/* 02F8 */ addiu  $t0, $zero, 0x46
/* 02FC */ sh     $t0, 0x4($s0)
/* 0300 */ lh     $v0, 0x4($s0)
/* 0304 */ sh     $zero, 0x6($s0)
.L308:
/* 0308 */ lw     $t1, GOT_gDLL_amseq($gp)
/* 030C */ addiu  $a0, $zero, 0x2
/* 0310 */ andi   $a1, $v0, 0xFF
/* 0314 */ lw     $t1, 0x0($t1)
/* 0318 */ lw     $t2, 0x0($t1)
/* 031C */ lw     $t9, 0x38($t2)  # gDLL_amseq[13]
/* 0320 */ jalr   $t9
/* 0324 */ nop
/* 0328 */ lw     $gp, 0x20($sp)
/* 032C */ lh     $v0, 0xA($s0)
.L330:
/* 0330 */ beql   $v0, $zero, .L3B4
/* 0334 */ lh     $v0, 0x2($s0)
/* 0338 */ lh     $t3, 0x8($s0)
/* 033C */ addu   $t4, $t3, $v0
/* 0340 */ sh     $t4, 0x8($s0)
/* 0344 */ lh     $v1, 0x8($s0)
/* 0348 */ slti   $at, $v1, 0x2
/* 034C */ beql   $at, $zero, .L370
/* 0350 */ slti   $at, $v1, 0x46
/* 0354 */ bgtz   $v0, .L36C
/* 0358 */ addiu  $t5, $zero, 0x1
/* 035C */ sh     $t5, 0x8($s0)
/* 0360 */ lh     $v1, 0x8($s0)
/* 0364 */ b      .L38C
/* 0368 */ sh     $zero, 0xA($s0)
.L36C:
/* 036C */ slti   $at, $v1, 0x46
.L370:
/* 0370 */ bnez   $at, .L38C
/* 0374 */ nop
/* 0378 */ bltz   $v0, .L38C
/* 037C */ addiu  $t6, $zero, 0x46
/* 0380 */ sh     $t6, 0x8($s0)
/* 0384 */ lh     $v1, 0x8($s0)
/* 0388 */ sh     $zero, 0xA($s0)
.L38C:
/* 038C */ lw     $t7, GOT_gDLL_amseq($gp)
/* 0390 */ addiu  $a0, $zero, 0x3
/* 0394 */ andi   $a1, $v1, 0xFF
/* 0398 */ lw     $t7, 0x0($t7)
/* 039C */ lw     $t8, 0x0($t7)
/* 03A0 */ lw     $t9, 0x38($t8)  # gDLL_amseq[13]
/* 03A4 */ jalr   $t9
/* 03A8 */ nop
/* 03AC */ lw     $gp, 0x20($sp)
/* 03B0 */ lh     $v0, 0x2($s0)
.L3B4:
/* 03B4 */ blez   $v0, .L424
/* 03B8 */ nop
/* 03BC */ lw     $t0, GOT_D_8008C950($gp)
/* 03C0 */ lbu    $t0, 0x0($t0)
/* 03C4 */ subu   $t1, $v0, $t0
/* 03C8 */ sh     $t1, 0x2($s0)
/* 03CC */ lh     $t2, 0x2($s0)
/* 03D0 */ bgtzl  $t2, .LBB4
/* 03D4 */ lw     $ra, 0x24($sp)
/* 03D8 */ lbu    $t3, 0x16($s0)
/* 03DC */ sh     $zero, 0x2($s0)
/* 03E0 */ bnel   $t3, $zero, .LBB4
/* 03E4 */ lw     $ra, 0x24($sp)
/* 03E8 */ lw     $t4, GOT_gDLL_amseq($gp)
/* 03EC */ lh     $a3, 0x8($s0)
/* 03F0 */ sw     $zero, 0x10($sp)
/* 03F4 */ lw     $t4, 0x0($t4)
/* 03F8 */ addiu  $a0, $zero, 0x3
/* 03FC */ addiu  $a1, $zero, 0x2C
/* 0400 */ lw     $t5, 0x0($t4)
/* 0404 */ addiu  $a2, $zero, 0x50
/* 0408 */ lw     $t9, 0x18($t5)  # gDLL_amseq[5]
/* 040C */ jalr   $t9
/* 0410 */ nop
/* 0414 */ lw     $gp, 0x20($sp)
/* 0418 */ addiu  $t6, $zero, 0x1
/* 041C */ b      .LBB0
/* 0420 */ sb     $t6, 0x16($s0)
.L424:
/* 0424 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0428 */ addiu  $a0, $zero, 0x10
/* 042C */ lw     $a1, 0x48($sp)
/* 0430 */ jalr   $t9
/* 0434 */ addiu  $a2, $sp, 0x3C
/* 0438 */ beqz   $v0, .L598
/* 043C */ lw     $gp, 0x20($sp)
/* 0440 */ lui    $at, 0x4396
/* 0444 */ mtc1   $at, $f8
/* 0448 */ lwc1   $f6, 0x3C($sp)
/* 044C */ lui    $at, 0x42C8
/* 0450 */ c.lt.s $f6, $f8
/* 0454 */ nop
/* 0458 */ bc1fl  .L59C
/* 045C */ lbu    $t1, 0x13($s0)
/* 0460 */ mtc1   $at, $f14
/* 0464 */ lw     $t7, 0x48($sp)
/* 0468 */ c.lt.s $f14, $f6
/* 046C */ nop
/* 0470 */ bc1fl  .L59C
/* 0474 */ lbu    $t1, 0x13($s0)
/* 0478 */ lwc1   $f10, 0x14($v0)
/* 047C */ lwc1   $f16, 0x14($t7)
/* 0480 */ mtc1   $zero, $f2
/* 0484 */ sub.s  $f0, $f10, $f16
/* 0488 */ c.le.s $f0, $f2
/* 048C */ nop
/* 0490 */ bc1fl  .L59C
/* 0494 */ lbu    $t1, 0x13($s0)
/* 0498 */ c.lt.s $f0, $f2
/* 049C */ lui    $at, 0xBF80
/* 04A0 */ bc1fl  .L4BC
/* 04A4 */ lh     $v1, 0x8($s0)
/* 04A8 */ mtc1   $at, $f18
/* 04AC */ nop
/* 04B0 */ mul.s  $f0, $f0, $f18
/* 04B4 */ nop
/* 04B8 */ lh     $v1, 0x8($s0)
.L4BC:
/* 04BC */ addiu  $v0, $zero, 0x1E
/* 04C0 */ lui    $at, 0x4348
/* 04C4 */ beq    $v0, $v1, .L4D4
/* 04C8 */ sub.s  $f2, $f0, $f14
/* 04CC */ sh     $v0, 0x8($s0)
/* 04D0 */ lh     $v1, 0x8($s0)
.L4D4:
/* 04D4 */ mtc1   $at, $f12
/* 04D8 */ mtc1   $v1, $f4
/* 04DC */ div.s  $f6, $f2, $f12
/* 04E0 */ cvt.s.w $f8, $f4
/* 04E4 */ mul.s  $f10, $f8, $f6
/* 04E8 */ trunc.w.s $f16, $f10
/* 04EC */ mfc1   $v0, $f16
/* 04F0 */ nop
/* 04F4 */ sll    $t0, $v0, 16
/* 04F8 */ sra    $v0, $t0, 16
/* 04FC */ bgtz   $v0, .L508
/* 0500 */ nop
/* 0504 */ addiu  $v0, $zero, 0x1
.L508:
/* 0508 */ lw     $t2, GOT_gDLL_amseq($gp)
/* 050C */ swc1   $f2, 0x30($sp)
/* 0510 */ addiu  $a0, $zero, 0x3
/* 0514 */ lw     $t2, 0x0($t2)
/* 0518 */ andi   $a1, $v0, 0xFF
/* 051C */ lw     $t3, 0x0($t2)
/* 0520 */ lw     $t9, 0x38($t3)  # gDLL_amseq[13]
/* 0524 */ jalr   $t9
/* 0528 */ nop
/* 052C */ lui    $at, 0x4348
/* 0530 */ mtc1   $at, $f12
/* 0534 */ lwc1   $f2, 0x30($sp)
/* 0538 */ lh     $t4, 0x4($s0)
/* 053C */ lw     $gp, 0x20($sp)
/* 0540 */ sub.s  $f8, $f12, $f2
/* 0544 */ mtc1   $t4, $f18
/* 0548 */ div.s  $f6, $f8, $f12
/* 054C */ cvt.s.w $f4, $f18
/* 0550 */ mul.s  $f10, $f4, $f6
/* 0554 */ trunc.w.s $f16, $f10
/* 0558 */ mfc1   $v0, $f16
/* 055C */ nop
/* 0560 */ sll    $t6, $v0, 16
/* 0564 */ sra    $v0, $t6, 16
/* 0568 */ bgtz   $v0, .L574
/* 056C */ nop
/* 0570 */ addiu  $v0, $zero, 0x1
.L574:
/* 0574 */ lw     $t8, GOT_gDLL_amseq($gp)
/* 0578 */ addiu  $a0, $zero, 0x2
/* 057C */ andi   $a1, $v0, 0xFF
/* 0580 */ lw     $t8, 0x0($t8)
/* 0584 */ lw     $t0, 0x0($t8)
/* 0588 */ lw     $t9, 0x38($t0)  # gDLL_amseq[13]
/* 058C */ jalr   $t9
/* 0590 */ nop
/* 0594 */ lw     $gp, 0x20($sp)
.L598:
/* 0598 */ lbu    $t1, 0x13($s0)
.L59C:
/* 059C */ sltiu  $at, $t1, 0x7
/* 05A0 */ beql   $at, $zero, .LBB4
/* 05A4 */ lw     $ra, 0x24($sp)
/* 05A8 */ lw     $at, GOT_ro($gp)
/* 05AC */ sll    $t1, $t1, 2
/* 05B0 */ addu   $at, $at, $t1
/* 05B4 */ lw     $t1, %lo(jtbl_C)($at)
/* 05B8 */ addu   $t1, $t1, $gp
/* 05BC */ jr     $t1
/* 05C0 */ nop
.L5C4:
/* 05C4 */ lw     $t9, GOT_vec3fDistance($gp)
/* 05C8 */ lw     $a0, 0x50($sp)
/* 05CC */ lw     $a1, 0x48($sp)
/* 05D0 */ addiu  $a0, $a0, 0x18
/* 05D4 */ jalr   $t9
/* 05D8 */ addiu  $a1, $a1, 0x18
/* 05DC */ lh     $t2, 0x0($s0)
/* 05E0 */ lw     $gp, 0x20($sp)
/* 05E4 */ addiu  $t3, $zero, 0x1
/* 05E8 */ mtc1   $t2, $f18
/* 05EC */ nop
/* 05F0 */ cvt.s.w $f8, $f18
/* 05F4 */ c.lt.s $f0, $f8
/* 05F8 */ nop
/* 05FC */ bc1fl  .LBB4
/* 0600 */ lw     $ra, 0x24($sp)
/* 0604 */ sb     $t3, 0x13($s0)
/* 0608 */ lw     $t9, GOT_bitTableSet($gp)
/* 060C */ addiu  $a0, $zero, 0x129
/* 0610 */ or     $a1, $zero, $zero
/* 0614 */ jalr   $t9
/* 0618 */ nop
/* 061C */ lw     $gp, 0x20($sp)
/* 0620 */ or     $a0, $zero, $zero
/* 0624 */ lw     $a1, 0x50($sp)
/* 0628 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 062C */ addiu  $a2, $zero, -0x1
/* 0630 */ lw     $t4, 0x0($t4)
/* 0634 */ lw     $t5, 0x0($t4)
/* 0638 */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 063C */ jalr   $t9
/* 0640 */ nop
/* 0644 */ lw     $gp, 0x20($sp)
/* 0648 */ addiu  $a0, $zero, 0x102B
/* 064C */ addiu  $a1, $zero, 0x1
/* 0650 */ lw     $t9, GOT_dllLoad($gp)
/* 0654 */ jalr   $t9
/* 0658 */ nop
/* 065C */ addiu  $t6, $zero, -0x1
/* 0660 */ sw     $v0, 0x44($sp)
/* 0664 */ sw     $t6, 0x10($sp)
/* 0668 */ sw     $zero, 0x14($sp)
/* 066C */ lw     $t7, 0x0($v0)
/* 0670 */ lw     $gp, 0x20($sp)
/* 0674 */ lw     $a0, 0x50($sp)
/* 0678 */ lw     $t9, 0x4($t7)
/* 067C */ addiu  $a1, $zero, 0x1
/* 0680 */ or     $a2, $zero, $zero
/* 0684 */ jalr   $t9
/* 0688 */ addiu  $a3, $zero, 0x1
/* 068C */ lw     $gp, 0x20($sp)
/* 0690 */ lw     $a0, 0x44($sp)
/* 0694 */ lw     $t9, GOT_dllFree($gp)
/* 0698 */ jalr   $t9
/* 069C */ nop
/* 06A0 */ lw     $gp, 0x20($sp)
/* 06A4 */ addiu  $a0, $zero, 0x102C
/* 06A8 */ addiu  $a1, $zero, 0x1
/* 06AC */ lw     $t9, GOT_dllLoad($gp)
/* 06B0 */ jalr   $t9
/* 06B4 */ nop
/* 06B8 */ addiu  $t8, $zero, -0x1
/* 06BC */ sw     $v0, 0x44($sp)
/* 06C0 */ sw     $t8, 0x10($sp)
/* 06C4 */ sw     $zero, 0x14($sp)
/* 06C8 */ lw     $t0, 0x0($v0)
/* 06CC */ lw     $gp, 0x20($sp)
/* 06D0 */ lw     $a0, 0x50($sp)
/* 06D4 */ lw     $t9, 0x4($t0)
/* 06D8 */ or     $a1, $zero, $zero
/* 06DC */ or     $a2, $zero, $zero
/* 06E0 */ jalr   $t9
/* 06E4 */ addiu  $a3, $zero, 0x1
/* 06E8 */ lw     $gp, 0x20($sp)
/* 06EC */ lw     $a0, 0x44($sp)
/* 06F0 */ lw     $t9, GOT_dllFree($gp)
/* 06F4 */ jalr   $t9
/* 06F8 */ nop
/* 06FC */ lw     $gp, 0x20($sp)
/* 0700 */ addiu  $a0, $zero, 0x126
/* 0704 */ or     $a1, $zero, $zero
/* 0708 */ lw     $t9, GOT_bitTableSet($gp)
/* 070C */ jalr   $t9
/* 0710 */ nop
/* 0714 */ lw     $gp, 0x20($sp)
/* 0718 */ addiu  $a0, $s0, 0xC
/* 071C */ lw     $t1, GOT_gDLL_modgfx($gp)
/* 0720 */ lw     $t1, 0x0($t1)
/* 0724 */ lw     $t2, 0x0($t1)
/* 0728 */ lw     $t9, 0x20($t2)  # gDLL_modgfx[7]
/* 072C */ jalr   $t9
/* 0730 */ nop
/* 0734 */ b      .LBB0
/* 0738 */ lw     $gp, 0x20($sp)
.L73C:
/* 073C */ lbu    $t3, 0x14($s0)
/* 0740 */ addiu  $at, $zero, 0x1
/* 0744 */ addiu  $t4, $zero, 0x2
/* 0748 */ bne    $t3, $at, .LBB0
/* 074C */ addiu  $t5, $zero, 0xA0
/* 0750 */ sb     $t4, 0x13($s0)
/* 0754 */ b      .LBB0
/* 0758 */ sh     $t5, 0x2($s0)
.L75C:
/* 075C */ lbu    $t6, 0x12($s0)
/* 0760 */ bnez   $t6, .L798
/* 0764 */ nop
/* 0768 */ lw     $t9, GOT_bitTableGet($gp)
/* 076C */ addiu  $a0, $zero, 0x1D3
/* 0770 */ jalr   $t9
/* 0774 */ nop
/* 0778 */ bnez   $v0, .L798
/* 077C */ lw     $gp, 0x20($sp)
/* 0780 */ lw     $t9, GOT_bitTableSet($gp)
/* 0784 */ addiu  $a0, $zero, 0x1D3
/* 0788 */ addiu  $a1, $zero, 0x1
/* 078C */ jalr   $t9
/* 0790 */ nop
/* 0794 */ lw     $gp, 0x20($sp)
.L798:
/* 0798 */ lw     $t9, GOT_bitTableGet($gp)
/* 079C */ addiu  $a0, $zero, 0x1D8
/* 07A0 */ jalr   $t9
/* 07A4 */ nop
/* 07A8 */ beqz   $v0, .L7D4
/* 07AC */ lw     $gp, 0x20($sp)
/* 07B0 */ lbu    $t7, 0x12($s0)
/* 07B4 */ addiu  $a0, $zero, 0x1D8
/* 07B8 */ or     $a1, $zero, $zero
/* 07BC */ addiu  $t8, $t7, 0x1
/* 07C0 */ sb     $t8, 0x12($s0)
/* 07C4 */ lw     $t9, GOT_bitTableSet($gp)
/* 07C8 */ jalr   $t9
/* 07CC */ nop
/* 07D0 */ lw     $gp, 0x20($sp)
.L7D4:
/* 07D4 */ lw     $at, GOT_D_8008C958($gp)
/* 07D8 */ lh     $t0, 0xE($s0)
/* 07DC */ lw     $a0, GOT_ro($gp)
/* 07E0 */ lwc1   $f4, 0x0($at)
/* 07E4 */ addiu  $a0, $a0, %lo(ro_0)
/* 07E8 */ trunc.w.s $f6, $f4
/* 07EC */ mfc1   $t3, $f6
/* 07F0 */ nop
/* 07F4 */ subu   $t4, $t0, $t3
/* 07F8 */ sh     $t4, 0xE($s0)
/* 07FC */ lw     $t9, GOT_diPrintf($gp)
/* 0800 */ lh     $a1, 0xE($s0)
/* 0804 */ jalr   $t9
/* 0808 */ nop
/* 080C */ lh     $t5, 0xE($s0)
/* 0810 */ lw     $gp, 0x20($sp)
/* 0814 */ bgtzl  $t5, .L8C8
/* 0818 */ lbu    $t6, 0x12($s0)
/* 081C */ lw     $t9, GOT_bitTableSet($gp)
/* 0820 */ addiu  $a0, $zero, 0x1D4
/* 0824 */ addiu  $a1, $zero, 0x1
/* 0828 */ jalr   $t9
/* 082C */ nop
/* 0830 */ lw     $gp, 0x20($sp)
/* 0834 */ addiu  $a0, $zero, 0x2
/* 0838 */ lw     $a1, 0x50($sp)
/* 083C */ lw     $t6, GOT_gDLL_animseq($gp)
/* 0840 */ addiu  $a2, $zero, -0x1
/* 0844 */ lw     $t6, 0x0($t6)
/* 0848 */ lw     $t7, 0x0($t6)
/* 084C */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 0850 */ jalr   $t9
/* 0854 */ nop
/* 0858 */ lw     $gp, 0x20($sp)
/* 085C */ addiu  $t8, $zero, 0xA
/* 0860 */ addiu  $t1, $zero, 0x6
/* 0864 */ lw     $t3, GOT_gDLL_amseq($gp)
/* 0868 */ sh     $t8, 0x2($s0)
/* 086C */ sb     $t1, 0x13($s0)
/* 0870 */ lw     $t3, 0x0($t3)
/* 0874 */ lbu    $a3, 0x9($s0)
/* 0878 */ sw     $zero, 0x10($sp)
/* 087C */ lw     $t4, 0x0($t3)
/* 0880 */ sll    $t2, $a3, 16
/* 0884 */ sra    $a3, $t2, 16
/* 0888 */ lw     $t9, 0x18($t4)  # gDLL_amseq[5]
/* 088C */ addiu  $a0, $zero, 0x3
/* 0890 */ addiu  $a1, $zero, 0x35
/* 0894 */ jalr   $t9
/* 0898 */ addiu  $a2, $zero, 0x50
/* 089C */ lw     $gp, 0x20($sp)
/* 08A0 */ addiu  $t5, $zero, 0x1
/* 08A4 */ sh     $t5, 0xA($s0)
/* 08A8 */ lw     $t9, GOT_bitTableSet($gp)
/* 08AC */ addiu  $a0, $zero, 0x1D3
/* 08B0 */ or     $a1, $zero, $zero
/* 08B4 */ jalr   $t9
/* 08B8 */ nop
/* 08BC */ b      .LBB0
/* 08C0 */ lw     $gp, 0x20($sp)
/* 08C4 */ lbu    $t6, 0x12($s0)
.L8C8:
/* 08C8 */ addiu  $at, $zero, 0x1
/* 08CC */ addiu  $t7, $zero, 0x3
/* 08D0 */ bne    $t6, $at, .LBB0
/* 08D4 */ addiu  $t8, $zero, 0xC8
/* 08D8 */ addiu  $t1, $zero, -0x3
/* 08DC */ sb     $t7, 0x13($s0)
/* 08E0 */ sh     $t8, 0x2($s0)
/* 08E4 */ b      .LBB0
/* 08E8 */ sh     $t1, 0xA($s0)
.L8EC:
/* 08EC */ lw     $t9, GOT_bitTableGet($gp)
/* 08F0 */ addiu  $a0, $zero, 0x1D1
/* 08F4 */ jalr   $t9
/* 08F8 */ nop
/* 08FC */ beqz   $v0, .L96C
/* 0900 */ lw     $gp, 0x20($sp)
/* 0904 */ lw     $t4, GOT_gDLL_amseq($gp)
/* 0908 */ addiu  $t2, $zero, 0x1
/* 090C */ sh     $t2, 0x8($s0)
/* 0910 */ lw     $t4, 0x0($t4)
/* 0914 */ lbu    $a3, 0x9($s0)
/* 0918 */ sw     $zero, 0x10($sp)
/* 091C */ lw     $t9, 0x0($t4)
/* 0920 */ sll    $t0, $a3, 16
/* 0924 */ sra    $a3, $t0, 16
/* 0928 */ lw     $t9, 0x18($t9)  # gDLL_amseq[5]
/* 092C */ addiu  $a0, $zero, 0x3
/* 0930 */ addiu  $a1, $zero, 0x2C
/* 0934 */ jalr   $t9
/* 0938 */ addiu  $a2, $zero, 0x50
/* 093C */ lw     $gp, 0x20($sp)
/* 0940 */ addiu  $t5, $zero, 0x1
/* 0944 */ sh     $t5, 0xA($s0)
/* 0948 */ lw     $t9, GOT_bitTableSet($gp)
/* 094C */ addiu  $a0, $zero, 0x129
/* 0950 */ addiu  $a1, $zero, 0x1
/* 0954 */ jalr   $t9
/* 0958 */ nop
/* 095C */ lw     $gp, 0x20($sp)
/* 0960 */ addiu  $t6, $zero, 0x5
/* 0964 */ b      .LBB0
/* 0968 */ sb     $t6, 0x13($s0)
.L96C:
/* 096C */ lw     $a0, 0x48($sp)
/* 0970 */ addiu  $a1, $zero, -0x1
/* 0974 */ lw     $t8, 0x68($a0)
/* 0978 */ lw     $t1, 0x0($t8)
/* 097C */ lw     $t9, 0xD0($t1)
/* 0980 */ jalr   $t9
/* 0984 */ nop
/* 0988 */ lw     $gp, 0x20($sp)
/* 098C */ addiu  $a0, $zero, 0x126
/* 0990 */ or     $a1, $zero, $zero
/* 0994 */ lw     $t9, GOT_bitTableSet($gp)
/* 0998 */ jalr   $t9
/* 099C */ nop
/* 09A0 */ lw     $gp, 0x20($sp)
/* 09A4 */ lbu    $a3, 0x9($s0)
/* 09A8 */ sw     $zero, 0x10($sp)
/* 09AC */ lw     $t3, GOT_gDLL_amseq($gp)
/* 09B0 */ sll    $t2, $a3, 16
/* 09B4 */ sra    $a3, $t2, 16
/* 09B8 */ lw     $t3, 0x0($t3)
/* 09BC */ addiu  $a0, $zero, 0x3
/* 09C0 */ addiu  $a1, $zero, 0x2A
/* 09C4 */ lw     $t4, 0x0($t3)
/* 09C8 */ addiu  $a2, $zero, 0x50
/* 09CC */ lw     $t9, 0x18($t4)  # gDLL_amseq[5]
/* 09D0 */ jalr   $t9
/* 09D4 */ nop
/* 09D8 */ lw     $gp, 0x20($sp)
/* 09DC */ addiu  $t5, $zero, 0x1
/* 09E0 */ sh     $t5, 0xA($s0)
/* 09E4 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 09E8 */ lw     $a1, 0x50($sp)
/* 09EC */ addiu  $a0, $zero, 0x1
/* 09F0 */ lw     $t6, 0x0($t6)
/* 09F4 */ addiu  $a2, $zero, -0x1
/* 09F8 */ lw     $t7, 0x0($t6)
/* 09FC */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 0A00 */ jalr   $t9
/* 0A04 */ nop
/* 0A08 */ lw     $gp, 0x20($sp)
/* 0A0C */ addiu  $t8, $zero, 0x4
/* 0A10 */ b      .LBB0
/* 0A14 */ sb     $t8, 0x13($s0)
.LA18:
/* 0A18 */ lw     $t9, GOT_bitTableGet($gp)
/* 0A1C */ addiu  $a0, $zero, 0xFD
/* 0A20 */ jalr   $t9
/* 0A24 */ nop
/* 0A28 */ bnez   $v0, .LA48
/* 0A2C */ lw     $gp, 0x20($sp)
/* 0A30 */ lw     $t9, GOT_bitTableSet($gp)
/* 0A34 */ addiu  $a0, $zero, 0xFD
/* 0A38 */ addiu  $a1, $zero, 0x1
/* 0A3C */ jalr   $t9
/* 0A40 */ nop
/* 0A44 */ lw     $gp, 0x20($sp)
.LA48:
/* 0A48 */ lw     $t9, GOT_bitTableSet($gp)
/* 0A4C */ addiu  $a0, $zero, 0x1D2
/* 0A50 */ or     $a1, $zero, $zero
/* 0A54 */ jalr   $t9
/* 0A58 */ nop
/* 0A5C */ lw     $gp, 0x20($sp)
/* 0A60 */ addiu  $a0, $zero, 0x127
/* 0A64 */ or     $a1, $zero, $zero
/* 0A68 */ lw     $t9, GOT_bitTableSet($gp)
/* 0A6C */ jalr   $t9
/* 0A70 */ nop
/* 0A74 */ lw     $gp, 0x20($sp)
/* 0A78 */ addiu  $t1, $zero, 0x5
/* 0A7C */ sb     $t1, 0x13($s0)
/* 0A80 */ lw     $t3, GOT_gDLL_amseq($gp)
/* 0A84 */ lbu    $a3, 0x9($s0)
/* 0A88 */ sw     $zero, 0x10($sp)
/* 0A8C */ lw     $t3, 0x0($t3)
/* 0A90 */ sll    $t2, $a3, 16
/* 0A94 */ sra    $a3, $t2, 16
/* 0A98 */ lw     $t4, 0x0($t3)
/* 0A9C */ addiu  $a0, $zero, 0x3
/* 0AA0 */ addiu  $a1, $zero, 0x2C
/* 0AA4 */ lw     $t9, 0x18($t4)  # gDLL_amseq[5]
/* 0AA8 */ addiu  $a2, $zero, 0x50
/* 0AAC */ jalr   $t9
/* 0AB0 */ nop
/* 0AB4 */ b      .LBB0
/* 0AB8 */ lw     $gp, 0x20($sp)
.LABC:
/* 0ABC */ addiu  $t5, $zero, 0x190
/* 0AC0 */ sb     $zero, 0x13($s0)
/* 0AC4 */ sb     $zero, 0x14($s0)
/* 0AC8 */ sh     $t5, 0x2($s0)
/* 0ACC */ lw     $t9, GOT_bitTableSet($gp)
/* 0AD0 */ addiu  $a0, $zero, 0x129
/* 0AD4 */ addiu  $a1, $zero, 0x1
/* 0AD8 */ jalr   $t9
/* 0ADC */ nop
/* 0AE0 */ lw     $gp, 0x20($sp)
/* 0AE4 */ addiu  $a0, $zero, 0x126
/* 0AE8 */ addiu  $a1, $zero, 0x1
/* 0AEC */ lw     $t9, GOT_bitTableSet($gp)
/* 0AF0 */ jalr   $t9
/* 0AF4 */ nop
/* 0AF8 */ lw     $gp, 0x20($sp)
/* 0AFC */ addiu  $a0, $zero, 0x127
/* 0B00 */ addiu  $a1, $zero, 0x1
/* 0B04 */ lw     $t9, GOT_bitTableSet($gp)
/* 0B08 */ jalr   $t9
/* 0B0C */ nop
/* 0B10 */ lw     $gp, 0x20($sp)
/* 0B14 */ addiu  $a0, $zero, 0x1012
/* 0B18 */ addiu  $a1, $zero, 0x1
/* 0B1C */ lw     $t9, GOT_dllLoad($gp)
/* 0B20 */ jalr   $t9
/* 0B24 */ nop
/* 0B28 */ addiu  $t6, $zero, -0x1
/* 0B2C */ sw     $v0, 0x44($sp)
/* 0B30 */ sw     $t6, 0x10($sp)
/* 0B34 */ sw     $zero, 0x14($sp)
/* 0B38 */ lw     $t7, 0x0($v0)
/* 0B3C */ lw     $gp, 0x20($sp)
/* 0B40 */ lw     $a0, 0x50($sp)
/* 0B44 */ lw     $t9, 0x4($t7)
/* 0B48 */ addiu  $a1, $zero, 0x2
/* 0B4C */ or     $a2, $zero, $zero
/* 0B50 */ jalr   $t9
/* 0B54 */ addiu  $a3, $zero, 0x402
/* 0B58 */ lw     $gp, 0x20($sp)
/* 0B5C */ sh     $v0, 0xC($s0)
/* 0B60 */ lw     $a0, 0x44($sp)
/* 0B64 */ lw     $t9, GOT_dllFree($gp)
/* 0B68 */ jalr   $t9
/* 0B6C */ nop
/* 0B70 */ lw     $gp, 0x20($sp)
/* 0B74 */ addiu  $a0, $zero, 0x1D8
/* 0B78 */ or     $a1, $zero, $zero
/* 0B7C */ lw     $t9, GOT_bitTableSet($gp)
/* 0B80 */ jalr   $t9
/* 0B84 */ nop
/* 0B88 */ lw     $gp, 0x20($sp)
/* 0B8C */ addiu  $t8, $zero, 0xFA0
/* 0B90 */ sb     $zero, 0x12($s0)
/* 0B94 */ sh     $t8, 0xE($s0)
/* 0B98 */ lw     $t9, GOT_bitTableSet($gp)
/* 0B9C */ addiu  $a0, $zero, 0x1D4
/* 0BA0 */ or     $a1, $zero, $zero
/* 0BA4 */ jalr   $t9
/* 0BA8 */ nop
/* 0BAC */ lw     $gp, 0x20($sp)
.LBB0:
/* 0BB0 */ lw     $ra, 0x24($sp)
.LBB4:
/* 0BB4 */ lw     $s0, 0x1C($sp)
/* 0BB8 */ addiu  $sp, $sp, 0x50
/* 0BBC */ jr     $ra
/* 0BC0 */ nop

# export 2
glabel WGSH_Shrine_update
/* 0BC4 */ sw     $a0, 0x0($sp)
/* 0BC8 */ jr     $ra
/* 0BCC */ nop

# export 3
glabel WGSH_Shrine_print
/* 0BD0 */ lui    $gp, 0x0
/* 0BD4 */ ori    $gp, $gp, 0x0
/* 0BD8 */ nop
/* 0BDC */ addiu  $sp, $sp, -0x28
/* 0BE0 */ sw     $ra, 0x24($sp)
/* 0BE4 */ sw     $gp, 0x20($sp)
/* 0BE8 */ lb     $t6, 0x3F($sp)
/* 0BEC */ lw     $t7, 0x38($sp)
/* 0BF0 */ lui    $at, 0x3F80
/* 0BF4 */ beql   $t6, $zero, .LC18
/* 0BF8 */ lw     $ra, 0x24($sp)
/* 0BFC */ lw     $t9, GOT_objDrawModel($gp)
/* 0C00 */ mtc1   $at, $f18
/* 0C04 */ sw     $t7, 0x10($sp)
/* 0C08 */ jalr   $t9
/* 0C0C */ swc1   $f18, 0x14($sp)
/* 0C10 */ lw     $gp, 0x20($sp)
/* 0C14 */ lw     $ra, 0x24($sp)
.LC18:
/* 0C18 */ addiu  $sp, $sp, 0x28
/* 0C1C */ jr     $ra
/* 0C20 */ nop

# export 4
glabel WGSH_Shrine_free
/* 0C24 */ lui    $gp, 0x0
/* 0C28 */ ori    $gp, $gp, 0x0
/* 0C2C */ nop
/* 0C30 */ addiu  $sp, $sp, -0x20
/* 0C34 */ sw     $ra, 0x1C($sp)
/* 0C38 */ sw     $gp, 0x18($sp)
/* 0C3C */ sw     $a1, 0x24($sp)
/* 0C40 */ lw     $t6, GOT_gDLL_modgfx($gp)
/* 0C44 */ lw     $t6, 0x0($t6)
/* 0C48 */ lw     $t7, 0x0($t6)
/* 0C4C */ lw     $t9, 0x18($t7)  # gDLL_modgfx[5]
/* 0C50 */ jalr   $t9
/* 0C54 */ nop
/* 0C58 */ lw     $gp, 0x18($sp)
/* 0C5C */ lw     $ra, 0x1C($sp)
/* 0C60 */ addiu  $sp, $sp, 0x20
/* 0C64 */ jr     $ra
/* 0C68 */ nop

# export 5
glabel WGSH_Shrine_getModelFlags
/* 0C6C */ sw     $a0, 0x0($sp)
/* 0C70 */ or     $v0, $zero, $zero
/* 0C74 */ jr     $ra
/* 0C78 */ nop

# export 6
glabel WGSH_Shrine_getStateSize
/* 0C7C */ sw     $a0, 0x0($sp)
/* 0C80 */ sw     $a1, 0x4($sp)
/* 0C84 */ addiu  $v0, $zero, 0x18
/* 0C88 */ jr     $ra
/* 0C8C */ nop

# Sequence events: sky, music, bits and the next state.
glabel WGSH_Shrine_seqCallback
/* 0C90 */ lui    $gp, 0x0
/* 0C94 */ ori    $gp, $gp, 0x0
/* 0C98 */ nop
/* 0C9C */ addiu  $sp, $sp, -0x40
/* 0CA0 */ sw     $s6, 0x34($sp)
/* 0CA4 */ sw     $s1, 0x20($sp)
/* 0CA8 */ or     $s1, $a0, $zero
/* 0CAC */ or     $s6, $a2, $zero
/* 0CB0 */ sw     $ra, 0x3C($sp)
/* 0CB4 */ sw     $gp, 0x38($sp)
/* 0CB8 */ sw     $s5, 0x30($sp)
/* 0CBC */ sw     $s4, 0x2C($sp)
/* 0CC0 */ sw     $s3, 0x28($sp)
/* 0CC4 */ sw     $s2, 0x24($sp)
/* 0CC8 */ sw     $s0, 0x1C($sp)
/* 0CCC */ sw     $a1, 0x44($sp)
/* 0CD0 */ sw     $a3, 0x4C($sp)
/* 0CD4 */ lw     $s0, 0xB8($s1)
/* 0CD8 */ addiu  $t6, $zero, -0x1
/* 0CDC */ sh     $t6, 0x7A($s6)
/* 0CE0 */ sb     $zero, 0x62($s6)
/* 0CE4 */ lh     $v0, 0xA($s0)
/* 0CE8 */ beql   $v0, $zero, .LD6C
/* 0CEC */ lbu    $t3, 0x98($s6)
/* 0CF0 */ lh     $t7, 0x8($s0)
/* 0CF4 */ addu   $t8, $t7, $v0
/* 0CF8 */ sh     $t8, 0x8($s0)
/* 0CFC */ lh     $v1, 0x8($s0)
/* 0D00 */ slti   $at, $v1, 0x2
/* 0D04 */ beql   $at, $zero, .LD28
/* 0D08 */ slti   $at, $v1, 0x46
/* 0D0C */ bgtz   $v0, .LD24
/* 0D10 */ addiu  $t9, $zero, 0x1
/* 0D14 */ sh     $t9, 0x8($s0)
/* 0D18 */ lh     $v1, 0x8($s0)
/* 0D1C */ b      .LD44
/* 0D20 */ sh     $zero, 0xA($s0)
.LD24:
/* 0D24 */ slti   $at, $v1, 0x46
.LD28:
/* 0D28 */ bnez   $at, .LD44
/* 0D2C */ nop
/* 0D30 */ bltz   $v0, .LD44
/* 0D34 */ addiu  $t0, $zero, 0x46
/* 0D38 */ sh     $t0, 0x8($s0)
/* 0D3C */ lh     $v1, 0x8($s0)
/* 0D40 */ sh     $zero, 0xA($s0)
.LD44:
/* 0D44 */ lw     $t1, GOT_gDLL_amseq($gp)
/* 0D48 */ addiu  $a0, $zero, 0x3
/* 0D4C */ andi   $a1, $v1, 0xFF
/* 0D50 */ lw     $t1, 0x0($t1)
/* 0D54 */ lw     $t2, 0x0($t1)
/* 0D58 */ lw     $t9, 0x38($t2)  # gDLL_amseq[13]
/* 0D5C */ jalr   $t9
/* 0D60 */ nop
/* 0D64 */ lw     $gp, 0x38($sp)
/* 0D68 */ lbu    $t3, 0x98($s6)
.LD6C:
/* 0D6C */ or     $s4, $zero, $zero
/* 0D70 */ blezl  $t3, .LFC4
/* 0D74 */ or     $v0, $zero, $zero
/* 0D78 */ lw     $s5, GOT_data($gp)
/* 0D7C */ or     $s2, $s6, $zero
/* 0D80 */ addiu  $s3, $zero, -0x3
/* 0D84 */ addiu  $s5, $s5, %lo(data_0)
/* 0D88 */ lbu    $v0, 0x8E($s2)
.LD8C:
/* 0D8C */ beqz   $v0, .LFA4
/* 0D90 */ addiu  $t4, $v0, -0x1
/* 0D94 */ sltiu  $at, $t4, 0xB
/* 0D98 */ beql   $at, $zero, .LFA8
/* 0D9C */ sb     $zero, 0x8E($s2)
/* 0DA0 */ lw     $at, GOT_ro($gp)
/* 0DA4 */ sll    $t4, $t4, 2
/* 0DA8 */ addu   $at, $at, $t4
/* 0DAC */ lw     $t4, %lo(jtbl_28)($at)
/* 0DB0 */ addu   $t4, $t4, $gp
/* 0DB4 */ jr     $t4
/* 0DB8 */ nop
.LDBC:
/* 0DBC */ lw     $t9, GOT_envFxActionStart($gp)
/* 0DC0 */ or     $a0, $s1, $zero
/* 0DC4 */ or     $a1, $s1, $zero
/* 0DC8 */ addiu  $a2, $zero, 0xC3
/* 0DCC */ jalr   $t9
/* 0DD0 */ or     $a3, $zero, $zero
/* 0DD4 */ b      .LFA4
/* 0DD8 */ lw     $gp, 0x38($sp)
.LDDC:
/* 0DDC */ lw     $v0, GOT_D_80092A7C($gp)
/* 0DE0 */ addiu  $at, $zero, -0x1
/* 0DE4 */ or     $a1, $s1, $zero
/* 0DE8 */ lw     $v0, 0x0($v0)
/* 0DEC */ or     $a0, $s1, $zero
/* 0DF0 */ bne    $v0, $at, .LE14
/* 0DF4 */ nop
/* 0DF8 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0DFC */ or     $a0, $s1, $zero
/* 0E00 */ addiu  $a2, $zero, 0x14
/* 0E04 */ jalr   $t9
/* 0E08 */ or     $a3, $zero, $zero
/* 0E0C */ b      .LFA4
/* 0E10 */ lw     $gp, 0x38($sp)
.LE14:
/* 0E14 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0E18 */ or     $a1, $s1, $zero
/* 0E1C */ andi   $a2, $v0, 0xFFFF
/* 0E20 */ jalr   $t9
/* 0E24 */ or     $a3, $zero, $zero
/* 0E28 */ b      .LFA4
/* 0E2C */ lw     $gp, 0x38($sp)
.LE30:
/* 0E30 */ addiu  $t5, $zero, 0x1
/* 0E34 */ b      .LFA4
/* 0E38 */ sb     $t5, 0x14($s0)
.LE3C:
/* 0E3C */ addiu  $t6, $zero, 0x4
/* 0E40 */ addiu  $t7, $zero, 0x2
/* 0E44 */ sb     $t6, 0x13($s0)
/* 0E48 */ sb     $t7, 0x14($s0)
/* 0E4C */ lw     $t9, GOT_bitTableSet($gp)
/* 0E50 */ addiu  $a0, $zero, 0x129
/* 0E54 */ addiu  $a1, $zero, 0x1
/* 0E58 */ jalr   $t9
/* 0E5C */ nop
/* 0E60 */ lw     $gp, 0x38($sp)
/* 0E64 */ addiu  $a0, $zero, 0x1D2
/* 0E68 */ or     $a1, $zero, $zero
/* 0E6C */ lw     $t9, GOT_bitTableSet($gp)
/* 0E70 */ jalr   $t9
/* 0E74 */ nop
/* 0E78 */ lw     $gp, 0x38($sp)
/* 0E7C */ addiu  $a0, $zero, 0x126
/* 0E80 */ addiu  $a1, $zero, 0x1
/* 0E84 */ lw     $t9, GOT_bitTableSet($gp)
/* 0E88 */ jalr   $t9
/* 0E8C */ nop
/* 0E90 */ lw     $gp, 0x38($sp)
/* 0E94 */ b      .LFA4
/* 0E98 */ sh     $s3, 0xA($s0)
.LE9C:
/* 0E9C */ addiu  $t8, $zero, 0x6
/* 0EA0 */ addiu  $t0, $zero, 0x3
/* 0EA4 */ sb     $t8, 0x13($s0)
/* 0EA8 */ sb     $t0, 0x14($s0)
/* 0EAC */ sh     $s3, 0xA($s0)
/* 0EB0 */ lw     $t9, GOT_bitTableSet($gp)
/* 0EB4 */ addiu  $a0, $zero, 0x129
/* 0EB8 */ addiu  $a1, $zero, 0x1
/* 0EBC */ jalr   $t9
/* 0EC0 */ nop
/* 0EC4 */ b      .LFA4
/* 0EC8 */ lw     $gp, 0x38($sp)
.LECC:
/* 0ECC */ lw     $t9, GOT_bitTableSet($gp)
/* 0ED0 */ addiu  $a0, $zero, 0x1D2
/* 0ED4 */ addiu  $a1, $zero, 0x1
/* 0ED8 */ jalr   $t9
/* 0EDC */ nop
/* 0EE0 */ b      .LFA4
/* 0EE4 */ lw     $gp, 0x38($sp)
.LEE8:
/* 0EE8 */ lw     $t9, GOT_bitTableSet($gp)
/* 0EEC */ addiu  $a0, $zero, 0x1D2
/* 0EF0 */ or     $a1, $zero, $zero
/* 0EF4 */ jalr   $t9
/* 0EF8 */ nop
/* 0EFC */ lw     $gp, 0x38($sp)
/* 0F00 */ b      .LFA4
/* 0F04 */ sh     $s3, 0xA($s0)
.LF08:
/* 0F08 */ lw     $t9, GOT_bitTableSet($gp)
/* 0F0C */ addiu  $a0, $zero, 0x128
/* 0F10 */ addiu  $a1, $zero, 0x1
/* 0F14 */ jalr   $t9
/* 0F18 */ nop
/* 0F1C */ lw     $t1, 0x0($s5)
/* 0F20 */ lw     $gp, 0x38($sp)
/* 0F24 */ bnel   $t1, $zero, .LFA8
/* 0F28 */ sb     $zero, 0x8E($s2)
/* 0F2C */ lw     $t9, GOT_blockTexFind($gp)
/* 0F30 */ addiu  $a0, $zero, 0x1
/* 0F34 */ jalr   $t9
/* 0F38 */ nop
/* 0F3C */ lw     $gp, 0x38($sp)
/* 0F40 */ b      .LFA4
/* 0F44 */ sw     $v0, 0x0($s5)
.LF48:
/* 0F48 */ lw     $t9, GOT_bitTableSet($gp)
/* 0F4C */ addiu  $a0, $zero, 0x127
/* 0F50 */ addiu  $a1, $zero, 0x1
/* 0F54 */ jalr   $t9
/* 0F58 */ nop
/* 0F5C */ b      .LFA4
/* 0F60 */ lw     $gp, 0x38($sp)
.LF64:
/* 0F64 */ lw     $t4, GOT_gDLL_amseq($gp)
/* 0F68 */ addiu  $t2, $zero, 0x64
/* 0F6C */ sh     $t2, 0x8($s0)
/* 0F70 */ lbu    $a3, 0x9($s0)
/* 0F74 */ lw     $t4, 0x0($t4)
/* 0F78 */ sw     $zero, 0x10($sp)
/* 0F7C */ sll    $t9, $a3, 16
/* 0F80 */ lw     $t5, 0x0($t4)
/* 0F84 */ sra    $a3, $t9, 16
/* 0F88 */ addiu  $a0, $zero, 0x3
/* 0F8C */ lw     $t9, 0x18($t5)  # gDLL_amseq[5]
/* 0F90 */ addiu  $a1, $zero, 0x2D
/* 0F94 */ addiu  $a2, $zero, 0x50
/* 0F98 */ jalr   $t9
/* 0F9C */ nop
/* 0FA0 */ lw     $gp, 0x38($sp)
.LFA4:
/* 0FA4 */ sb     $zero, 0x8E($s2)
.LFA8:
/* 0FA8 */ lbu    $t6, 0x98($s6)
/* 0FAC */ addiu  $s4, $s4, 0x1
/* 0FB0 */ addiu  $s2, $s2, 0x1
/* 0FB4 */ slt    $at, $s4, $t6
/* 0FB8 */ bnel   $at, $zero, .LD8C
/* 0FBC */ lbu    $v0, 0x8E($s2)
/* 0FC0 */ or     $v0, $zero, $zero
.LFC4:
/* 0FC4 */ lw     $ra, 0x3C($sp)
/* 0FC8 */ lw     $s0, 0x1C($sp)
/* 0FCC */ lw     $s1, 0x20($sp)
/* 0FD0 */ lw     $s2, 0x24($sp)
/* 0FD4 */ lw     $s3, 0x28($sp)
/* 0FD8 */ lw     $s4, 0x2C($sp)
/* 0FDC */ lw     $s5, 0x30($sp)
/* 0FE0 */ lw     $s6, 0x34($sp)
/* 0FE4 */ jr     $ra
/* 0FE8 */ addiu  $sp, $sp, 0x40

# same code as DFSH_Shrine_handleMessages: Messages 0x30005 and 0x30006 set field 0x06 to -3 or 16.
glabel WGSH_Shrine_handleMessages
/* 0FEC */ lui    $gp, 0x0
/* 0FF0 */ ori    $gp, $gp, 0x0
/* 0FF4 */ nop
/* 0FF8 */ addiu  $sp, $sp, -0x58
/* 0FFC */ sw     $fp, 0x38($sp)
/* 1000 */ sw     $s7, 0x30($sp)
/* 1004 */ sw     $s6, 0x2C($sp)
/* 1008 */ sw     $s5, 0x28($sp)
/* 100C */ or     $s5, $a0, $zero
/* 1010 */ addiu  $s6, $sp, 0x50
/* 1014 */ addiu  $s7, $sp, 0x54
/* 1018 */ addiu  $fp, $sp, 0x4C
/* 101C */ sw     $ra, 0x3C($sp)
/* 1020 */ sw     $gp, 0x34($sp)
/* 1024 */ sw     $s4, 0x24($sp)
/* 1028 */ sw     $s3, 0x20($sp)
/* 102C */ sw     $s2, 0x1C($sp)
/* 1030 */ sw     $s1, 0x18($sp)
/* 1034 */ sw     $s0, 0x14($sp)
/* 1038 */ lw     $t9, GOT_objPopMessage($gp)
/* 103C */ lw     $s0, 0xB8($s5)
/* 1040 */ sw     $zero, 0x4C($sp)
/* 1044 */ or     $a0, $s5, $zero
/* 1048 */ or     $a1, $s6, $zero
/* 104C */ or     $a2, $s7, $zero
/* 1050 */ jalr   $t9
/* 1054 */ or     $a3, $fp, $zero
/* 1058 */ beqz   $v0, .L10C0
/* 105C */ lw     $gp, 0x34($sp)
/* 1060 */ lui    $s2, 0x3
/* 1064 */ lui    $s1, 0x3
/* 1068 */ ori    $s1, $s1, 0x5
/* 106C */ ori    $s2, $s2, 0x6
/* 1070 */ addiu  $s4, $zero, -0x3
/* 1074 */ addiu  $s3, $zero, 0x10
.L1078:
/* 1078 */ lw     $v0, 0x50($sp)
/* 107C */ or     $a0, $s5, $zero
/* 1080 */ beq    $v0, $s1, .L1098
/* 1084 */ nop
/* 1088 */ beql   $v0, $s2, .L10A4
/* 108C */ sh     $s3, 0x6($s0)
/* 1090 */ b      .L10A4
/* 1094 */ nop
.L1098:
/* 1098 */ b      .L10A4
/* 109C */ sh     $s4, 0x6($s0)
/* 10A0 */ sh     $s3, 0x6($s0)
.L10A4:
/* 10A4 */ lw     $t9, GOT_objPopMessage($gp)
/* 10A8 */ or     $a1, $s6, $zero
/* 10AC */ or     $a2, $s7, $zero
/* 10B0 */ jalr   $t9
/* 10B4 */ or     $a3, $fp, $zero
/* 10B8 */ bnez   $v0, .L1078
/* 10BC */ lw     $gp, 0x34($sp)
.L10C0:
/* 10C0 */ lw     $ra, 0x3C($sp)
/* 10C4 */ lw     $s0, 0x14($sp)
/* 10C8 */ lw     $s1, 0x18($sp)
/* 10CC */ lw     $s2, 0x1C($sp)
/* 10D0 */ lw     $s3, 0x20($sp)
/* 10D4 */ lw     $s4, 0x24($sp)
/* 10D8 */ lw     $s5, 0x28($sp)
/* 10DC */ lw     $s6, 0x2C($sp)
/* 10E0 */ lw     $s7, 0x30($sp)
/* 10E4 */ lw     $fp, 0x38($sp)
/* 10E8 */ jr     $ra
/* 10EC */ addiu  $sp, $sp, 0x58

dll_rodata
ro_0:
    .asciz "time %d\n"
    .balign 4
jtbl_C:
    .gpword .L5C4
    .gpword .L73C
    .gpword .L75C
    .gpword .L8EC
    .gpword .LA18
    .gpword .LBB0
    .gpword .LABC
jtbl_28:
    .gpword .LDBC
    .gpword .LDDC
    .gpword .LE30
    .gpword .LE3C
    .gpword .LE9C
    .gpword .LECC
    .gpword .LEE8
    .gpword .LF48
    .gpword .LF08
    .gpword .LFA4
    .gpword .LF64
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
