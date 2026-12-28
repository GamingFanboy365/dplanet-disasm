# DLL 481 (id 0x8110): NWSH_Shrine (objects: NWSH_Shrine)
# text 0x1190, rodata 0x80, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   NWSH_Shrine_ctor
dll_dtor   NWSH_Shrine_dtor
dll_export NWSH_Shrine_setup  # 0
dll_export NWSH_Shrine_control  # 1
dll_export NWSH_Shrine_update  # 2
dll_export NWSH_Shrine_print  # 3
dll_export NWSH_Shrine_free  # 4
dll_export NWSH_Shrine_getModelFlags  # 5
dll_export NWSH_Shrine_getStateSize  # 6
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
got_import camSetShake, 0x30
got_import mathRnd, 0x34
got_import gDLL_amsfx, 0x38
got_import vec3fDistance, 0x3C
got_import gDLL_modgfx, 0x40
got_import gDLL_animseq, 0x44
got_import bitTableGet, 0x48
got_import gDLL_gameplay, 0x4C
got_import objDrawModel, 0x50
got_import envFxActionStart, 0x54
got_import D_80092A7C, 0x58
got_import blockTexFind, 0x5C
got_import objPopMessage, 0x60
dll_gp_relocs
    .word NWSH_Shrine_setup
    .word NWSH_Shrine_control
    .word NWSH_Shrine_print
    .word NWSH_Shrine_free
    .word NWSH_Shrine_seqCallback
    .word NWSH_Shrine_handleMessages
dll_data_relocs
dll_got_end

dll_text

glabel NWSH_Shrine_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel NWSH_Shrine_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel NWSH_Shrine_setup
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
/* 0058 */ sra    $t7, $v0, 2
/* 005C */ sh     $t7, 0x0($s0)
.L60:
/* 0060 */ lw     $t8, GOT_text($gp)
/* 0064 */ sb     $zero, 0x12($s0)
/* 0068 */ sb     $zero, 0x13($s0)
/* 006C */ sh     $zero, 0x2($s0)
/* 0070 */ addiu  $t8, $t8, %lo(NWSH_Shrine_seqCallback)
/* 0074 */ sw     $t8, 0xBC($s1)
/* 0078 */ lw     $t9, GOT_objAllocMessages($gp)
/* 007C */ or     $a0, $s1, $zero
/* 0080 */ addiu  $a1, $zero, 0x4
/* 0084 */ jalr   $t9
/* 0088 */ nop
/* 008C */ lw     $gp, 0x28($sp)
/* 0090 */ addiu  $a0, $zero, 0x129
/* 0094 */ addiu  $a1, $zero, 0x1
/* 0098 */ lw     $t9, GOT_bitTableSet($gp)
/* 009C */ jalr   $t9
/* 00A0 */ nop
/* 00A4 */ lw     $gp, 0x28($sp)
/* 00A8 */ addiu  $a0, $zero, 0x15F
/* 00AC */ or     $a1, $zero, $zero
/* 00B0 */ lw     $t9, GOT_bitTableSet($gp)
/* 00B4 */ jalr   $t9
/* 00B8 */ nop
/* 00BC */ lw     $gp, 0x28($sp)
/* 00C0 */ addiu  $a0, $zero, 0x126
/* 00C4 */ addiu  $a1, $zero, 0x1
/* 00C8 */ lw     $t9, GOT_bitTableSet($gp)
/* 00CC */ jalr   $t9
/* 00D0 */ nop
/* 00D4 */ lw     $gp, 0x28($sp)
/* 00D8 */ addiu  $a0, $zero, 0x127
/* 00DC */ addiu  $a1, $zero, 0x1
/* 00E0 */ lw     $t9, GOT_bitTableSet($gp)
/* 00E4 */ jalr   $t9
/* 00E8 */ nop
/* 00EC */ lw     $gp, 0x28($sp)
/* 00F0 */ addiu  $a0, $zero, 0x128
/* 00F4 */ or     $a1, $zero, $zero
/* 00F8 */ lw     $t9, GOT_bitTableSet($gp)
/* 00FC */ jalr   $t9
/* 0100 */ nop
/* 0104 */ lw     $gp, 0x28($sp)
/* 0108 */ addiu  $t9, $zero, 0xC
/* 010C */ addiu  $t0, $zero, 0x1E
/* 0110 */ lw     $t2, GOT_gDLL_amseq($gp)
/* 0114 */ addiu  $t1, $zero, 0xC8
/* 0118 */ sb     $zero, 0x17($s0)
/* 011C */ sh     $t9, 0x4($s0)
/* 0120 */ sh     $t0, 0x8($s0)
/* 0124 */ sh     $t1, 0x2($s0)
/* 0128 */ lw     $t2, 0x0($t2)
/* 012C */ sw     $zero, 0x10($sp)
/* 0130 */ addiu  $a0, $zero, 0x2
/* 0134 */ lw     $t3, 0x0($t2)
/* 0138 */ addiu  $a1, $zero, 0x2B
/* 013C */ addiu  $a2, $zero, 0x50
/* 0140 */ lw     $t9, 0x18($t3)  # gDLL_amseq[5]
/* 0144 */ addiu  $a3, $zero, 0x1
/* 0148 */ jalr   $t9
/* 014C */ nop
/* 0150 */ lw     $gp, 0x28($sp)
/* 0154 */ addiu  $t4, $zero, 0x12C
/* 0158 */ addiu  $t5, $zero, 0x514
/* 015C */ sh     $zero, 0x6($s0)
/* 0160 */ sh     $zero, 0xA($s0)
/* 0164 */ sb     $zero, 0x15($s0)
/* 0168 */ sb     $zero, 0x16($s0)
/* 016C */ sh     $t4, 0xE($s0)
/* 0170 */ sh     $t5, 0x10($s0)
/* 0174 */ lw     $t9, GOT_dllLoad($gp)
/* 0178 */ addiu  $a0, $zero, 0x1012
/* 017C */ addiu  $a1, $zero, 0x1
/* 0180 */ jalr   $t9
/* 0184 */ nop
/* 0188 */ addiu  $t6, $zero, -0x1
/* 018C */ sw     $v0, 0x30($sp)
/* 0190 */ sw     $t6, 0x10($sp)
/* 0194 */ sw     $zero, 0x14($sp)
/* 0198 */ lw     $t7, 0x0($v0)
/* 019C */ lw     $gp, 0x28($sp)
/* 01A0 */ or     $a0, $s1, $zero
/* 01A4 */ lw     $t9, 0x4($t7)
/* 01A8 */ addiu  $a1, $zero, 0x3
/* 01AC */ or     $a2, $zero, $zero
/* 01B0 */ jalr   $t9
/* 01B4 */ addiu  $a3, $zero, 0x402
/* 01B8 */ lw     $gp, 0x28($sp)
/* 01BC */ sh     $v0, 0xC($s0)
/* 01C0 */ lw     $a0, 0x30($sp)
/* 01C4 */ lw     $t9, GOT_dllFree($gp)
/* 01C8 */ jalr   $t9
/* 01CC */ nop
/* 01D0 */ lw     $gp, 0x28($sp)
/* 01D4 */ lw     $ra, 0x2C($sp)
/* 01D8 */ lw     $s0, 0x20($sp)
/* 01DC */ lw     $s1, 0x24($sp)
/* 01E0 */ jr     $ra
/* 01E4 */ addiu  $sp, $sp, 0x38

# export 1
glabel NWSH_Shrine_control
/* 01E8 */ lui    $gp, 0x0
/* 01EC */ ori    $gp, $gp, 0x0
/* 01F0 */ nop
/* 01F4 */ addiu  $sp, $sp, -0x50
/* 01F8 */ sw     $ra, 0x2C($sp)
/* 01FC */ sw     $gp, 0x28($sp)
/* 0200 */ sw     $s0, 0x24($sp)
/* 0204 */ sw     $a0, 0x50($sp)
/* 0208 */ lw     $t9, GOT_objGetPlayer($gp)
/* 020C */ lw     $t6, 0x50($sp)
/* 0210 */ jalr   $t9
/* 0214 */ lw     $s0, 0xB8($t6)
/* 0218 */ lui    $at, 0x447A
/* 021C */ mtc1   $at, $f4
/* 0220 */ lw     $gp, 0x28($sp)
/* 0224 */ lw     $a0, 0x50($sp)
/* 0228 */ sw     $v0, 0x48($sp)
/* 022C */ swc1   $f4, 0x3C($sp)
/* 0230 */ lw     $t9, GOT_text($gp)
/* 0234 */ lwc1   $f6, 0xC($a0)
/* 0238 */ lwc1   $f8, 0x10($a0)
/* 023C */ lwc1   $f10, 0x14($a0)
/* 0240 */ addiu  $t9, $t9, %lo(NWSH_Shrine_handleMessages)
/* 0244 */ swc1   $f6, 0x18($a0)
/* 0248 */ swc1   $f8, 0x1C($a0)
/* 024C */ jalr   $t9
/* 0250 */ swc1   $f10, 0x20($a0)
/* 0254 */ lw     $gp, 0x28($sp)
/* 0258 */ addiu  $a0, $zero, 0x127
/* 025C */ addiu  $a1, $zero, 0x1
/* 0260 */ lw     $t9, GOT_bitTableSet($gp)
/* 0264 */ jalr   $t9
/* 0268 */ nop
/* 026C */ lh     $v1, 0x6($s0)
/* 0270 */ lw     $gp, 0x28($sp)
/* 0274 */ beql   $v1, $zero, .L2EC
/* 0278 */ lh     $v0, 0xA($s0)
/* 027C */ lh     $t7, 0x4($s0)
/* 0280 */ addiu  $t9, $zero, 0xC
/* 0284 */ addu   $t8, $t7, $v1
/* 0288 */ sh     $t8, 0x4($s0)
/* 028C */ lh     $v0, 0x4($s0)
/* 0290 */ slti   $at, $v0, 0xD
/* 0294 */ beql   $at, $zero, .L2B0
/* 0298 */ slti   $at, $v0, 0x46
/* 029C */ sh     $t9, 0x4($s0)
/* 02A0 */ lh     $v0, 0x4($s0)
/* 02A4 */ b      .L2C4
/* 02A8 */ sh     $zero, 0x6($s0)
/* 02AC */ slti   $at, $v0, 0x46
.L2B0:
/* 02B0 */ bnez   $at, .L2C4
/* 02B4 */ addiu  $t0, $zero, 0x46
/* 02B8 */ sh     $t0, 0x4($s0)
/* 02BC */ lh     $v0, 0x4($s0)
/* 02C0 */ sh     $zero, 0x6($s0)
.L2C4:
/* 02C4 */ lw     $t1, GOT_gDLL_amseq($gp)
/* 02C8 */ addiu  $a0, $zero, 0x2
/* 02CC */ andi   $a1, $v0, 0xFF
/* 02D0 */ lw     $t1, 0x0($t1)
/* 02D4 */ lw     $t2, 0x0($t1)
/* 02D8 */ lw     $t9, 0x38($t2)  # gDLL_amseq[13]
/* 02DC */ jalr   $t9
/* 02E0 */ nop
/* 02E4 */ lw     $gp, 0x28($sp)
/* 02E8 */ lh     $v0, 0xA($s0)
.L2EC:
/* 02EC */ beql   $v0, $zero, .L370
/* 02F0 */ lh     $v0, 0x2($s0)
/* 02F4 */ lh     $t3, 0x8($s0)
/* 02F8 */ addu   $t4, $t3, $v0
/* 02FC */ sh     $t4, 0x8($s0)
/* 0300 */ lh     $v1, 0x8($s0)
/* 0304 */ slti   $at, $v1, 0x2
/* 0308 */ beql   $at, $zero, .L32C
/* 030C */ slti   $at, $v1, 0x46
/* 0310 */ bgtz   $v0, .L328
/* 0314 */ addiu  $t5, $zero, 0x1
/* 0318 */ sh     $t5, 0x8($s0)
/* 031C */ lh     $v1, 0x8($s0)
/* 0320 */ b      .L348
/* 0324 */ sh     $zero, 0xA($s0)
.L328:
/* 0328 */ slti   $at, $v1, 0x46
.L32C:
/* 032C */ bnez   $at, .L348
/* 0330 */ nop
/* 0334 */ bltz   $v0, .L348
/* 0338 */ addiu  $t6, $zero, 0x46
/* 033C */ sh     $t6, 0x8($s0)
/* 0340 */ lh     $v1, 0x8($s0)
/* 0344 */ sh     $zero, 0xA($s0)
.L348:
/* 0348 */ lw     $t7, GOT_gDLL_amseq($gp)
/* 034C */ addiu  $a0, $zero, 0x3
/* 0350 */ andi   $a1, $v1, 0xFF
/* 0354 */ lw     $t7, 0x0($t7)
/* 0358 */ lw     $t8, 0x0($t7)
/* 035C */ lw     $t9, 0x38($t8)  # gDLL_amseq[13]
/* 0360 */ jalr   $t9
/* 0364 */ nop
/* 0368 */ lw     $gp, 0x28($sp)
/* 036C */ lh     $v0, 0x2($s0)
.L370:
/* 0370 */ blez   $v0, .L414
/* 0374 */ nop
/* 0378 */ lw     $t0, GOT_D_8008C950($gp)
/* 037C */ lbu    $t0, 0x0($t0)
/* 0380 */ subu   $t1, $v0, $t0
/* 0384 */ sh     $t1, 0x2($s0)
/* 0388 */ lh     $t2, 0x2($s0)
/* 038C */ bgtzl  $t2, .L3E0
/* 0390 */ lbu    $t7, 0x12($s0)
/* 0394 */ lbu    $t3, 0x15($s0)
/* 0398 */ sh     $zero, 0x2($s0)
/* 039C */ bnel   $t3, $zero, .L3E0
/* 03A0 */ lbu    $t7, 0x12($s0)
/* 03A4 */ lw     $t4, GOT_gDLL_amseq($gp)
/* 03A8 */ lh     $a3, 0x8($s0)
/* 03AC */ sw     $zero, 0x10($sp)
/* 03B0 */ lw     $t4, 0x0($t4)
/* 03B4 */ addiu  $a0, $zero, 0x3
/* 03B8 */ addiu  $a1, $zero, 0x34
/* 03BC */ lw     $t5, 0x0($t4)
/* 03C0 */ addiu  $a2, $zero, 0x50
/* 03C4 */ lw     $t9, 0x18($t5)  # gDLL_amseq[5]
/* 03C8 */ jalr   $t9
/* 03CC */ nop
/* 03D0 */ lw     $gp, 0x28($sp)
/* 03D4 */ addiu  $t6, $zero, 0x1
/* 03D8 */ sb     $t6, 0x15($s0)
/* 03DC */ lbu    $t7, 0x12($s0)
.L3E0:
/* 03E0 */ addiu  $at, $zero, 0x2
/* 03E4 */ bnel   $t7, $at, .LAF8
/* 03E8 */ lw     $ra, 0x2C($sp)
/* 03EC */ lh     $t8, 0x2($s0)
/* 03F0 */ slti   $at, $t8, 0x29
/* 03F4 */ beql   $at, $zero, .LAF8
/* 03F8 */ lw     $ra, 0x2C($sp)
/* 03FC */ lbu    $t0, 0x16($s0)
/* 0400 */ addiu  $t1, $zero, 0x1
/* 0404 */ bnel   $t0, $zero, .LAF8
/* 0408 */ lw     $ra, 0x2C($sp)
/* 040C */ b      .LAF4
/* 0410 */ sb     $t1, 0x16($s0)
.L414:
/* 0414 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0418 */ addiu  $a0, $zero, 0x10
/* 041C */ lw     $a1, 0x48($sp)
/* 0420 */ jalr   $t9
/* 0424 */ addiu  $a2, $sp, 0x3C
/* 0428 */ beqz   $v0, .L588
/* 042C */ lw     $gp, 0x28($sp)
/* 0430 */ lui    $at, 0x4396
/* 0434 */ mtc1   $at, $f16
/* 0438 */ lwc1   $f0, 0x3C($sp)
/* 043C */ lui    $at, 0x42C8
/* 0440 */ c.lt.s $f0, $f16
/* 0444 */ nop
/* 0448 */ bc1fl  .L58C
/* 044C */ lbu    $t4, 0x12($s0)
/* 0450 */ mtc1   $at, $f14
/* 0454 */ lw     $t2, 0x48($sp)
/* 0458 */ c.lt.s $f14, $f0
/* 045C */ nop
/* 0460 */ bc1fl  .L58C
/* 0464 */ lbu    $t4, 0x12($s0)
/* 0468 */ lwc1   $f18, 0x14($v0)
/* 046C */ lwc1   $f4, 0x14($t2)
/* 0470 */ mtc1   $zero, $f2
/* 0474 */ sub.s  $f0, $f18, $f4
/* 0478 */ c.le.s $f0, $f2
/* 047C */ nop
/* 0480 */ bc1fl  .L58C
/* 0484 */ lbu    $t4, 0x12($s0)
/* 0488 */ c.lt.s $f0, $f2
/* 048C */ lui    $at, 0xBF80
/* 0490 */ bc1fl  .L4AC
/* 0494 */ lh     $v1, 0x8($s0)
/* 0498 */ mtc1   $at, $f6
/* 049C */ nop
/* 04A0 */ mul.s  $f0, $f0, $f6
/* 04A4 */ nop
/* 04A8 */ lh     $v1, 0x8($s0)
.L4AC:
/* 04AC */ addiu  $v0, $zero, 0x1E
/* 04B0 */ lui    $at, 0x4348
/* 04B4 */ beq    $v0, $v1, .L4C4
/* 04B8 */ sub.s  $f2, $f0, $f14
/* 04BC */ sh     $v0, 0x8($s0)
/* 04C0 */ lh     $v1, 0x8($s0)
.L4C4:
/* 04C4 */ mtc1   $at, $f12
/* 04C8 */ mtc1   $v1, $f8
/* 04CC */ div.s  $f16, $f2, $f12
/* 04D0 */ cvt.s.w $f10, $f8
/* 04D4 */ mul.s  $f18, $f10, $f16
/* 04D8 */ trunc.w.s $f4, $f18
/* 04DC */ mfc1   $v0, $f4
/* 04E0 */ nop
/* 04E4 */ sll    $t4, $v0, 16
/* 04E8 */ sra    $v0, $t4, 16
/* 04EC */ bgtz   $v0, .L4F8
/* 04F0 */ nop
/* 04F4 */ addiu  $v0, $zero, 0x1
.L4F8:
/* 04F8 */ lw     $t9, GOT_gDLL_amseq($gp)
/* 04FC */ swc1   $f2, 0x34($sp)
/* 0500 */ addiu  $a0, $zero, 0x3
/* 0504 */ lw     $t9, 0x0($t9)
/* 0508 */ andi   $a1, $v0, 0xFF
/* 050C */ lw     $t6, 0x0($t9)
/* 0510 */ lw     $t9, 0x38($t6)  # gDLL_amseq[13]
/* 0514 */ jalr   $t9
/* 0518 */ nop
/* 051C */ lui    $at, 0x4348
/* 0520 */ mtc1   $at, $f12
/* 0524 */ lwc1   $f2, 0x34($sp)
/* 0528 */ lh     $t7, 0x4($s0)
/* 052C */ lw     $gp, 0x28($sp)
/* 0530 */ sub.s  $f10, $f12, $f2
/* 0534 */ mtc1   $t7, $f6
/* 0538 */ div.s  $f16, $f10, $f12
/* 053C */ cvt.s.w $f8, $f6
/* 0540 */ mul.s  $f18, $f8, $f16
/* 0544 */ trunc.w.s $f4, $f18
/* 0548 */ mfc1   $v0, $f4
/* 054C */ nop
/* 0550 */ sll    $t0, $v0, 16
/* 0554 */ sra    $v0, $t0, 16
/* 0558 */ bgtz   $v0, .L564
/* 055C */ nop
/* 0560 */ addiu  $v0, $zero, 0x1
.L564:
/* 0564 */ lw     $t2, GOT_gDLL_amseq($gp)
/* 0568 */ addiu  $a0, $zero, 0x2
/* 056C */ andi   $a1, $v0, 0xFF
/* 0570 */ lw     $t2, 0x0($t2)
/* 0574 */ lw     $t3, 0x0($t2)
/* 0578 */ lw     $t9, 0x38($t3)  # gDLL_amseq[13]
/* 057C */ jalr   $t9
/* 0580 */ nop
/* 0584 */ lw     $gp, 0x28($sp)
.L588:
/* 0588 */ lbu    $t4, 0x12($s0)
.L58C:
/* 058C */ sltiu  $at, $t4, 0x9
/* 0590 */ beql   $at, $zero, .LAF8
/* 0594 */ lw     $ra, 0x2C($sp)
/* 0598 */ lw     $at, GOT_ro($gp)
/* 059C */ sll    $t4, $t4, 2
/* 05A0 */ addu   $at, $at, $t4
/* 05A4 */ lw     $t4, %lo(jtbl_24)($at)
/* 05A8 */ addu   $t4, $t4, $gp
/* 05AC */ jr     $t4
/* 05B0 */ nop
.L5B4:
/* 05B4 */ lh     $t5, 0xE($s0)
/* 05B8 */ bgtzl  $t5, .L61C
/* 05BC */ lh     $v0, 0x10($s0)
/* 05C0 */ lw     $t9, GOT_bitTableSet($gp)
/* 05C4 */ addiu  $a0, $zero, 0x176
/* 05C8 */ addiu  $a1, $zero, 0x1
/* 05CC */ jalr   $t9
/* 05D0 */ nop
/* 05D4 */ lw     $gp, 0x28($sp)
/* 05D8 */ lui    $at, 0x3F80
/* 05DC */ mtc1   $at, $f12
/* 05E0 */ lw     $t9, GOT_camSetShake($gp)
/* 05E4 */ jalr   $t9
/* 05E8 */ nop
/* 05EC */ lw     $gp, 0x28($sp)
/* 05F0 */ addiu  $a0, $zero, 0x64
/* 05F4 */ addiu  $a1, $zero, 0x96
/* 05F8 */ lw     $t9, GOT_mathRnd($gp)
/* 05FC */ jalr   $t9
/* 0600 */ nop
/* 0604 */ lw     $gp, 0x28($sp)
/* 0608 */ addiu  $t6, $zero, 0x91
/* 060C */ sh     $v0, 0xE($s0)
/* 0610 */ b      .L6B0
/* 0614 */ sh     $t6, 0x10($s0)
/* 0618 */ lh     $v0, 0x10($s0)
.L61C:
/* 061C */ addiu  $at, $zero, -0x3E7
/* 0620 */ beq    $v0, $at, .L684
/* 0624 */ nop
/* 0628 */ bgez   $v0, .L674
/* 062C */ nop
/* 0630 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0634 */ sw     $zero, 0x10($sp)
/* 0638 */ sw     $zero, 0x14($sp)
/* 063C */ lw     $t7, 0x0($t7)
/* 0640 */ sw     $zero, 0x18($sp)
/* 0644 */ or     $a0, $zero, $zero
/* 0648 */ lw     $t8, 0x0($t7)
/* 064C */ addiu  $a1, $zero, 0x3B9
/* 0650 */ addiu  $a2, $zero, 0x46
/* 0654 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0658 */ or     $a3, $zero, $zero
/* 065C */ jalr   $t9
/* 0660 */ nop
/* 0664 */ lw     $gp, 0x28($sp)
/* 0668 */ addiu  $t0, $zero, -0x3E7
/* 066C */ b      .L684
/* 0670 */ sh     $t0, 0x10($s0)
.L674:
/* 0674 */ lw     $t1, GOT_D_8008C950($gp)
/* 0678 */ lbu    $t1, 0x0($t1)
/* 067C */ subu   $t2, $v0, $t1
/* 0680 */ sh     $t2, 0x10($s0)
.L684:
/* 0684 */ lw     $t9, GOT_bitTableSet($gp)
/* 0688 */ addiu  $a0, $zero, 0x176
/* 068C */ or     $a1, $zero, $zero
/* 0690 */ jalr   $t9
/* 0694 */ nop
/* 0698 */ lw     $gp, 0x28($sp)
/* 069C */ lh     $t3, 0xE($s0)
/* 06A0 */ lw     $t4, GOT_D_8008C950($gp)
/* 06A4 */ lbu    $t4, 0x0($t4)
/* 06A8 */ subu   $t5, $t3, $t4
/* 06AC */ sh     $t5, 0xE($s0)
.L6B0:
/* 06B0 */ lw     $t9, GOT_vec3fDistance($gp)
/* 06B4 */ lw     $a0, 0x50($sp)
/* 06B8 */ lw     $a1, 0x48($sp)
/* 06BC */ addiu  $a0, $a0, 0x18
/* 06C0 */ jalr   $t9
/* 06C4 */ addiu  $a1, $a1, 0x18
/* 06C8 */ lh     $t6, 0x0($s0)
/* 06CC */ lw     $gp, 0x28($sp)
/* 06D0 */ mtc1   $t6, $f6
/* 06D4 */ nop
/* 06D8 */ cvt.s.w $f10, $f6
/* 06DC */ c.lt.s $f0, $f10
/* 06E0 */ nop
/* 06E4 */ bc1fl  .LAF8
/* 06E8 */ lw     $ra, 0x2C($sp)
/* 06EC */ lw     $t9, GOT_bitTableSet($gp)
/* 06F0 */ addiu  $a0, $zero, 0x5C6
/* 06F4 */ addiu  $a1, $zero, 0x1
/* 06F8 */ jalr   $t9
/* 06FC */ nop
/* 0700 */ lw     $gp, 0x28($sp)
/* 0704 */ addiu  $t7, $zero, 0x1
/* 0708 */ sb     $t7, 0x12($s0)
/* 070C */ lw     $t9, GOT_bitTableSet($gp)
/* 0710 */ addiu  $a0, $zero, 0x129
/* 0714 */ or     $a1, $zero, $zero
/* 0718 */ jalr   $t9
/* 071C */ nop
/* 0720 */ lw     $gp, 0x28($sp)
/* 0724 */ addiu  $t8, $zero, 0x1
/* 0728 */ sb     $t8, 0x13($s0)
/* 072C */ lw     $t9, GOT_gDLL_modgfx($gp)
/* 0730 */ addiu  $a0, $s0, 0xC
/* 0734 */ lw     $t9, 0x0($t9)
/* 0738 */ lw     $t0, 0x0($t9)
/* 073C */ lw     $t9, 0x20($t0)  # gDLL_modgfx[7]
/* 0740 */ jalr   $t9
/* 0744 */ nop
/* 0748 */ b      .LAF4
/* 074C */ lw     $gp, 0x28($sp)
.L750:
/* 0750 */ lbu    $t1, 0x13($s0)
/* 0754 */ addiu  $at, $zero, 0x1
/* 0758 */ addiu  $t2, $zero, 0x2
/* 075C */ bnel   $t1, $at, .LAF8
/* 0760 */ lw     $ra, 0x2C($sp)
/* 0764 */ b      .LAF4
/* 0768 */ sb     $t2, 0x12($s0)
.L76C:
/* 076C */ lw     $t3, GOT_gDLL_animseq($gp)
/* 0770 */ addiu  $a0, $zero, 0x3
/* 0774 */ lw     $a1, 0x50($sp)
/* 0778 */ lw     $t3, 0x0($t3)
/* 077C */ addiu  $a2, $zero, -0x1
/* 0780 */ lw     $t4, 0x0($t3)
/* 0784 */ lw     $t9, 0x48($t4)  # gDLL_animseq[17]
/* 0788 */ jalr   $t9
/* 078C */ nop
/* 0790 */ lw     $gp, 0x28($sp)
/* 0794 */ addiu  $t5, $zero, 0x3
/* 0798 */ b      .LAF4
/* 079C */ sb     $t5, 0x12($s0)
.L7A0:
/* 07A0 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 07A4 */ addiu  $a0, $zero, 0x4
/* 07A8 */ lw     $a1, 0x50($sp)
/* 07AC */ lw     $t6, 0x0($t6)
/* 07B0 */ addiu  $a2, $zero, -0x1
/* 07B4 */ lw     $t7, 0x0($t6)
/* 07B8 */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 07BC */ jalr   $t9
/* 07C0 */ nop
/* 07C4 */ b      .LAF4
/* 07C8 */ lw     $gp, 0x28($sp)
.L7CC:
/* 07CC */ lw     $t8, GOT_gDLL_animseq($gp)
/* 07D0 */ addiu  $a0, $zero, 0x5
/* 07D4 */ lw     $a1, 0x50($sp)
/* 07D8 */ lw     $t8, 0x0($t8)
/* 07DC */ addiu  $a2, $zero, -0x1
/* 07E0 */ lw     $t0, 0x0($t8)
/* 07E4 */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 07E8 */ jalr   $t9
/* 07EC */ nop
/* 07F0 */ lw     $gp, 0x28($sp)
/* 07F4 */ lbu    $a3, 0x9($s0)
/* 07F8 */ sw     $zero, 0x10($sp)
/* 07FC */ lw     $t3, GOT_gDLL_amseq($gp)
/* 0800 */ sll    $t1, $a3, 16
/* 0804 */ sra    $a3, $t1, 16
/* 0808 */ lw     $t3, 0x0($t3)
/* 080C */ addiu  $a0, $zero, 0x3
/* 0810 */ addiu  $a1, $zero, 0x35
/* 0814 */ lw     $t4, 0x0($t3)
/* 0818 */ addiu  $a2, $zero, 0x50
/* 081C */ lw     $t9, 0x18($t4)  # gDLL_amseq[5]
/* 0820 */ jalr   $t9
/* 0824 */ nop
/* 0828 */ lw     $gp, 0x28($sp)
/* 082C */ addiu  $a0, $zero, 0x15F
/* 0830 */ or     $a1, $zero, $zero
/* 0834 */ lw     $t9, GOT_bitTableSet($gp)
/* 0838 */ jalr   $t9
/* 083C */ nop
/* 0840 */ lw     $gp, 0x28($sp)
/* 0844 */ addiu  $a0, $zero, 0x127
/* 0848 */ or     $a1, $zero, $zero
/* 084C */ lw     $t9, GOT_bitTableSet($gp)
/* 0850 */ jalr   $t9
/* 0854 */ nop
/* 0858 */ lw     $gp, 0x28($sp)
/* 085C */ addiu  $a0, $zero, 0x129
/* 0860 */ addiu  $a1, $zero, 0x1
/* 0864 */ lw     $t9, GOT_bitTableSet($gp)
/* 0868 */ jalr   $t9
/* 086C */ nop
/* 0870 */ lw     $gp, 0x28($sp)
/* 0874 */ addiu  $a0, $zero, 0x5BE
/* 0878 */ or     $a1, $zero, $zero
/* 087C */ lw     $t9, GOT_bitTableSet($gp)
/* 0880 */ jalr   $t9
/* 0884 */ nop
/* 0888 */ lw     $gp, 0x28($sp)
/* 088C */ addiu  $a0, $zero, 0x1CB
/* 0890 */ or     $a1, $zero, $zero
/* 0894 */ lw     $t9, GOT_bitTableSet($gp)
/* 0898 */ jalr   $t9
/* 089C */ nop
/* 08A0 */ lw     $gp, 0x28($sp)
/* 08A4 */ addiu  $a0, $zero, 0x5C6
/* 08A8 */ or     $a1, $zero, $zero
/* 08AC */ lw     $t9, GOT_bitTableSet($gp)
/* 08B0 */ jalr   $t9
/* 08B4 */ nop
/* 08B8 */ lw     $gp, 0x28($sp)
/* 08BC */ addiu  $t5, $zero, 0x6
/* 08C0 */ b      .LAF4
/* 08C4 */ sb     $t5, 0x12($s0)
.L8C8:
/* 08C8 */ lw     $t9, GOT_bitTableGet($gp)
/* 08CC */ addiu  $a0, $zero, 0x15E
/* 08D0 */ jalr   $t9
/* 08D4 */ nop
/* 08D8 */ beqz   $v0, .L948
/* 08DC */ lw     $gp, 0x28($sp)
/* 08E0 */ lw     $t0, GOT_gDLL_amseq($gp)
/* 08E4 */ addiu  $t6, $zero, 0x1
/* 08E8 */ sh     $t6, 0x8($s0)
/* 08EC */ lw     $t0, 0x0($t0)
/* 08F0 */ lbu    $a3, 0x9($s0)
/* 08F4 */ sw     $zero, 0x10($sp)
/* 08F8 */ lw     $t1, 0x0($t0)
/* 08FC */ sll    $t7, $a3, 16
/* 0900 */ sra    $a3, $t7, 16
/* 0904 */ lw     $t9, 0x18($t1)  # gDLL_amseq[5]
/* 0908 */ addiu  $a0, $zero, 0x3
/* 090C */ addiu  $a1, $zero, 0x34
/* 0910 */ jalr   $t9
/* 0914 */ addiu  $a2, $zero, 0x50
/* 0918 */ lw     $gp, 0x28($sp)
/* 091C */ addiu  $t2, $zero, 0x1
/* 0920 */ sh     $t2, 0xA($s0)
/* 0924 */ lw     $t9, GOT_bitTableSet($gp)
/* 0928 */ addiu  $a0, $zero, 0x129
/* 092C */ addiu  $a1, $zero, 0x1
/* 0930 */ jalr   $t9
/* 0934 */ nop
/* 0938 */ lw     $gp, 0x28($sp)
/* 093C */ addiu  $t3, $zero, 0x6
/* 0940 */ b      .LAF4
/* 0944 */ sb     $t3, 0x12($s0)
.L948:
/* 0948 */ lw     $t9, GOT_bitTableSet($gp)
/* 094C */ addiu  $a0, $zero, 0x126
/* 0950 */ or     $a1, $zero, $zero
/* 0954 */ jalr   $t9
/* 0958 */ nop
/* 095C */ lw     $gp, 0x28($sp)
/* 0960 */ lbu    $a3, 0x9($s0)
/* 0964 */ sw     $zero, 0x10($sp)
/* 0968 */ lw     $t6, GOT_gDLL_amseq($gp)
/* 096C */ sll    $t4, $a3, 16
/* 0970 */ sra    $a3, $t4, 16
/* 0974 */ lw     $t6, 0x0($t6)
/* 0978 */ addiu  $a0, $zero, 0x3
/* 097C */ addiu  $a1, $zero, 0x34
/* 0980 */ lw     $t7, 0x0($t6)
/* 0984 */ addiu  $a2, $zero, 0x50
/* 0988 */ lw     $t9, 0x18($t7)  # gDLL_amseq[5]
/* 098C */ jalr   $t9
/* 0990 */ nop
/* 0994 */ lw     $gp, 0x28($sp)
/* 0998 */ addiu  $t8, $zero, 0x1
/* 099C */ sh     $t8, 0xA($s0)
/* 09A0 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 09A4 */ lw     $a1, 0x50($sp)
/* 09A8 */ addiu  $a0, $zero, 0x1
/* 09AC */ lw     $t0, 0x0($t0)
/* 09B0 */ addiu  $a2, $zero, -0x1
/* 09B4 */ lw     $t1, 0x0($t0)
/* 09B8 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 09BC */ jalr   $t9
/* 09C0 */ nop
/* 09C4 */ lw     $gp, 0x28($sp)
/* 09C8 */ addiu  $t2, $zero, 0x5
/* 09CC */ b      .LAF4
/* 09D0 */ sb     $t2, 0x12($s0)
.L9D4:
/* 09D4 */ lw     $t9, GOT_bitTableGet($gp)
/* 09D8 */ addiu  $a0, $zero, 0xFD
/* 09DC */ jalr   $t9
/* 09E0 */ nop
/* 09E4 */ bnez   $v0, .LA04
/* 09E8 */ lw     $gp, 0x28($sp)
/* 09EC */ lw     $t9, GOT_bitTableSet($gp)
/* 09F0 */ addiu  $a0, $zero, 0xFD
/* 09F4 */ addiu  $a1, $zero, 0x1
/* 09F8 */ jalr   $t9
/* 09FC */ nop
/* 0A00 */ lw     $gp, 0x28($sp)
.LA04:
/* 0A04 */ lw     $t9, GOT_bitTableSet($gp)
/* 0A08 */ addiu  $a0, $zero, 0x15F
/* 0A0C */ or     $a1, $zero, $zero
/* 0A10 */ jalr   $t9
/* 0A14 */ nop
/* 0A18 */ lw     $gp, 0x28($sp)
/* 0A1C */ addiu  $a0, $zero, 0x127
/* 0A20 */ or     $a1, $zero, $zero
/* 0A24 */ lw     $t9, GOT_bitTableSet($gp)
/* 0A28 */ jalr   $t9
/* 0A2C */ nop
/* 0A30 */ lw     $gp, 0x28($sp)
/* 0A34 */ addiu  $a0, $zero, 0x129
/* 0A38 */ addiu  $a1, $zero, 0x1
/* 0A3C */ lw     $t9, GOT_bitTableSet($gp)
/* 0A40 */ jalr   $t9
/* 0A44 */ nop
/* 0A48 */ lw     $gp, 0x28($sp)
/* 0A4C */ addiu  $t3, $zero, 0x6
/* 0A50 */ sb     $t3, 0x12($s0)
/* 0A54 */ lw     $t9, GOT_bitTableSet($gp)
/* 0A58 */ addiu  $a0, $zero, 0x126
/* 0A5C */ addiu  $a1, $zero, 0x1
/* 0A60 */ jalr   $t9
/* 0A64 */ nop
/* 0A68 */ lw     $gp, 0x28($sp)
/* 0A6C */ addiu  $a0, $zero, 0x15E
/* 0A70 */ addiu  $a1, $zero, 0x1
/* 0A74 */ lw     $t9, GOT_bitTableSet($gp)
/* 0A78 */ jalr   $t9
/* 0A7C */ nop
/* 0A80 */ lw     $gp, 0x28($sp)
/* 0A84 */ addiu  $a0, $zero, 0xB
/* 0A88 */ addiu  $a1, $zero, 0x9
/* 0A8C */ lw     $t4, GOT_gDLL_gameplay($gp)
/* 0A90 */ lw     $t4, 0x0($t4)
/* 0A94 */ lw     $t5, 0x0($t4)
/* 0A98 */ lw     $t9, 0x44($t5)  # gDLL_gameplay[16]
/* 0A9C */ jalr   $t9
/* 0AA0 */ nop
/* 0AA4 */ b      .LAF4
/* 0AA8 */ lw     $gp, 0x28($sp)
.LAAC:
/* 0AAC */ lw     $t9, GOT_bitTableGet($gp)
/* 0AB0 */ addiu  $a0, $zero, 0x5C2
/* 0AB4 */ jalr   $t9
/* 0AB8 */ nop
/* 0ABC */ bnez   $v0, .LADC
/* 0AC0 */ lw     $gp, 0x28($sp)
/* 0AC4 */ lw     $t9, GOT_bitTableSet($gp)
/* 0AC8 */ addiu  $a0, $zero, 0x5C2
/* 0ACC */ addiu  $a1, $zero, 0x1
/* 0AD0 */ jalr   $t9
/* 0AD4 */ nop
/* 0AD8 */ lw     $gp, 0x28($sp)
.LADC:
/* 0ADC */ lw     $t9, GOT_bitTableSet($gp)
/* 0AE0 */ addiu  $a0, $zero, 0x5C6
/* 0AE4 */ or     $a1, $zero, $zero
/* 0AE8 */ jalr   $t9
/* 0AEC */ nop
/* 0AF0 */ lw     $gp, 0x28($sp)
.LAF4:
/* 0AF4 */ lw     $ra, 0x2C($sp)
.LAF8:
/* 0AF8 */ lw     $s0, 0x24($sp)
/* 0AFC */ addiu  $sp, $sp, 0x50
/* 0B00 */ jr     $ra
/* 0B04 */ nop

# export 2
glabel NWSH_Shrine_update
/* 0B08 */ sw     $a0, 0x0($sp)
/* 0B0C */ jr     $ra
/* 0B10 */ nop

# export 3
glabel NWSH_Shrine_print
/* 0B14 */ lui    $gp, 0x0
/* 0B18 */ ori    $gp, $gp, 0x0
/* 0B1C */ nop
/* 0B20 */ addiu  $sp, $sp, -0x28
/* 0B24 */ sw     $ra, 0x24($sp)
/* 0B28 */ sw     $gp, 0x20($sp)
/* 0B2C */ lw     $t9, GOT_objDrawModel($gp)
/* 0B30 */ lw     $t6, 0x38($sp)
/* 0B34 */ lui    $at, 0x3F80
/* 0B38 */ mtc1   $at, $f18
/* 0B3C */ sw     $t6, 0x10($sp)
/* 0B40 */ jalr   $t9
/* 0B44 */ swc1   $f18, 0x14($sp)
/* 0B48 */ lw     $gp, 0x20($sp)
/* 0B4C */ lw     $ra, 0x24($sp)
/* 0B50 */ addiu  $sp, $sp, 0x28
/* 0B54 */ jr     $ra
/* 0B58 */ nop

# export 4
glabel NWSH_Shrine_free
/* 0B5C */ lui    $gp, 0x0
/* 0B60 */ ori    $gp, $gp, 0x0
/* 0B64 */ nop
/* 0B68 */ addiu  $sp, $sp, -0x20
/* 0B6C */ sw     $ra, 0x1C($sp)
/* 0B70 */ sw     $gp, 0x18($sp)
/* 0B74 */ sw     $a1, 0x24($sp)
/* 0B78 */ lw     $t6, GOT_gDLL_modgfx($gp)
/* 0B7C */ lw     $t6, 0x0($t6)
/* 0B80 */ lw     $t7, 0x0($t6)
/* 0B84 */ lw     $t9, 0x18($t7)  # gDLL_modgfx[5]
/* 0B88 */ jalr   $t9
/* 0B8C */ nop
/* 0B90 */ lw     $gp, 0x18($sp)
/* 0B94 */ addiu  $a0, $zero, 0x3
/* 0B98 */ or     $a1, $zero, $zero
/* 0B9C */ lw     $t8, GOT_gDLL_amseq($gp)
/* 0BA0 */ lw     $t8, 0x0($t8)
/* 0BA4 */ lw     $t0, 0x0($t8)
/* 0BA8 */ lw     $t9, 0x38($t0)  # gDLL_amseq[13]
/* 0BAC */ jalr   $t9
/* 0BB0 */ nop
/* 0BB4 */ lw     $gp, 0x18($sp)
/* 0BB8 */ addiu  $a0, $zero, 0x2
/* 0BBC */ or     $a1, $zero, $zero
/* 0BC0 */ lw     $t1, GOT_gDLL_amseq($gp)
/* 0BC4 */ lw     $t1, 0x0($t1)
/* 0BC8 */ lw     $t2, 0x0($t1)
/* 0BCC */ lw     $t9, 0x38($t2)  # gDLL_amseq[13]
/* 0BD0 */ jalr   $t9
/* 0BD4 */ nop
/* 0BD8 */ lw     $gp, 0x18($sp)
/* 0BDC */ lw     $ra, 0x1C($sp)
/* 0BE0 */ addiu  $sp, $sp, 0x20
/* 0BE4 */ jr     $ra
/* 0BE8 */ nop

# export 5
glabel NWSH_Shrine_getModelFlags
/* 0BEC */ sw     $a0, 0x0($sp)
/* 0BF0 */ or     $v0, $zero, $zero
/* 0BF4 */ jr     $ra
/* 0BF8 */ nop

# export 6
glabel NWSH_Shrine_getStateSize
/* 0BFC */ sw     $a0, 0x0($sp)
/* 0C00 */ sw     $a1, 0x4($sp)
/* 0C04 */ addiu  $v0, $zero, 0x18
/* 0C08 */ jr     $ra
/* 0C0C */ nop

# Sequence events; in state 3 shakes the camera at random and checks bits 0x5BE and 0x1CB.
glabel NWSH_Shrine_seqCallback
/* 0C10 */ lui    $gp, 0x0
/* 0C14 */ ori    $gp, $gp, 0x0
/* 0C18 */ nop
/* 0C1C */ addiu  $sp, $sp, -0x28
/* 0C20 */ sw     $ra, 0x24($sp)
/* 0C24 */ sw     $gp, 0x20($sp)
/* 0C28 */ sw     $s0, 0x1C($sp)
/* 0C2C */ sw     $a1, 0x2C($sp)
/* 0C30 */ sw     $a3, 0x34($sp)
/* 0C34 */ lw     $t9, GOT_text($gp)
/* 0C38 */ lw     $s0, 0xB8($a0)
/* 0C3C */ addiu  $t6, $zero, -0x1
/* 0C40 */ sh     $t6, 0x7A($a2)
/* 0C44 */ sb     $zero, 0x62($a2)
/* 0C48 */ addiu  $t9, $t9, %lo(NWSH_Shrine_handleMessages)
/* 0C4C */ sw     $a2, 0x30($sp)
/* 0C50 */ jalr   $t9
/* 0C54 */ sw     $a0, 0x28($sp)
/* 0C58 */ lh     $v0, 0xA($s0)
/* 0C5C */ lw     $gp, 0x20($sp)
/* 0C60 */ beql   $v0, $zero, .LCE4
/* 0C64 */ lw     $t3, 0x30($sp)
/* 0C68 */ lh     $t7, 0x8($s0)
/* 0C6C */ addu   $t8, $t7, $v0
/* 0C70 */ sh     $t8, 0x8($s0)
/* 0C74 */ lh     $v1, 0x8($s0)
/* 0C78 */ slti   $at, $v1, 0x2
/* 0C7C */ beql   $at, $zero, .LCA0
/* 0C80 */ slti   $at, $v1, 0x46
/* 0C84 */ bgtz   $v0, .LC9C
/* 0C88 */ addiu  $t9, $zero, 0x1
/* 0C8C */ sh     $t9, 0x8($s0)
/* 0C90 */ lh     $v1, 0x8($s0)
/* 0C94 */ b      .LCBC
/* 0C98 */ sh     $zero, 0xA($s0)
.LC9C:
/* 0C9C */ slti   $at, $v1, 0x46
.LCA0:
/* 0CA0 */ bnez   $at, .LCBC
/* 0CA4 */ nop
/* 0CA8 */ bltz   $v0, .LCBC
/* 0CAC */ addiu  $t0, $zero, 0x46
/* 0CB0 */ sh     $t0, 0x8($s0)
/* 0CB4 */ lh     $v1, 0x8($s0)
/* 0CB8 */ sh     $zero, 0xA($s0)
.LCBC:
/* 0CBC */ lw     $t1, GOT_gDLL_amseq($gp)
/* 0CC0 */ addiu  $a0, $zero, 0x3
/* 0CC4 */ andi   $a1, $v1, 0xFF
/* 0CC8 */ lw     $t1, 0x0($t1)
/* 0CCC */ lw     $t2, 0x0($t1)
/* 0CD0 */ lw     $t9, 0x38($t2)  # gDLL_amseq[13]
/* 0CD4 */ jalr   $t9
/* 0CD8 */ nop
/* 0CDC */ lw     $gp, 0x20($sp)
/* 0CE0 */ lw     $t3, 0x30($sp)
.LCE4:
/* 0CE4 */ lbu    $v0, 0x8D($t3)
/* 0CE8 */ beqz   $v0, .LF0C
/* 0CEC */ addiu  $t4, $v0, -0x1
/* 0CF0 */ sltiu  $at, $t4, 0xD
/* 0CF4 */ beql   $at, $zero, .LF10
/* 0CF8 */ lw     $t1, 0x30($sp)
/* 0CFC */ lw     $at, GOT_ro($gp)
/* 0D00 */ sll    $t4, $t4, 2
/* 0D04 */ addu   $at, $at, $t4
/* 0D08 */ lw     $t4, %lo(jtbl_48)($at)
/* 0D0C */ addu   $t4, $t4, $gp
/* 0D10 */ jr     $t4
/* 0D14 */ nop
.LD18:
/* 0D18 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0D1C */ lw     $a0, 0x28($sp)
/* 0D20 */ addiu  $a2, $zero, 0xD5
/* 0D24 */ or     $a3, $zero, $zero
/* 0D28 */ jalr   $t9
/* 0D2C */ or     $a1, $a0, $zero
/* 0D30 */ b      .LF0C
/* 0D34 */ lw     $gp, 0x20($sp)
.LD38:
/* 0D38 */ lw     $v0, GOT_D_80092A7C($gp)
/* 0D3C */ addiu  $at, $zero, -0x1
/* 0D40 */ lw     $a0, 0x28($sp)
/* 0D44 */ lw     $v0, 0x0($v0)
/* 0D48 */ addiu  $a2, $zero, 0x14
/* 0D4C */ bne    $v0, $at, .LD70
/* 0D50 */ nop
/* 0D54 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0D58 */ lw     $a0, 0x28($sp)
/* 0D5C */ or     $a3, $zero, $zero
/* 0D60 */ jalr   $t9
/* 0D64 */ or     $a1, $a0, $zero
/* 0D68 */ b      .LF0C
/* 0D6C */ lw     $gp, 0x20($sp)
.LD70:
/* 0D70 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0D74 */ or     $a1, $a0, $zero
/* 0D78 */ andi   $a2, $v0, 0xFFFF
/* 0D7C */ jalr   $t9
/* 0D80 */ or     $a3, $zero, $zero
/* 0D84 */ b      .LF0C
/* 0D88 */ lw     $gp, 0x20($sp)
.LD8C:
/* 0D8C */ addiu  $t5, $zero, 0x1
/* 0D90 */ b      .LF0C
/* 0D94 */ sb     $t5, 0x13($s0)
.LD98:
/* 0D98 */ addiu  $t6, $zero, 0x4
/* 0D9C */ b      .LF0C
/* 0DA0 */ sb     $t6, 0x12($s0)
.LDA4:
/* 0DA4 */ addiu  $t7, $zero, 0x5
/* 0DA8 */ addiu  $t8, $zero, 0x2
/* 0DAC */ sb     $t7, 0x12($s0)
/* 0DB0 */ sb     $t8, 0x13($s0)
/* 0DB4 */ lw     $t9, GOT_bitTableSet($gp)
/* 0DB8 */ addiu  $a0, $zero, 0x129
/* 0DBC */ addiu  $a1, $zero, 0x1
/* 0DC0 */ jalr   $t9
/* 0DC4 */ nop
/* 0DC8 */ b      .LF0C
/* 0DCC */ lw     $gp, 0x20($sp)
.LDD0:
/* 0DD0 */ addiu  $t0, $zero, 0x4
/* 0DD4 */ addiu  $t1, $zero, 0x3
/* 0DD8 */ sb     $t0, 0x12($s0)
/* 0DDC */ sb     $t1, 0x13($s0)
/* 0DE0 */ lw     $t9, GOT_bitTableSet($gp)
/* 0DE4 */ addiu  $a0, $zero, 0x129
/* 0DE8 */ addiu  $a1, $zero, 0x1
/* 0DEC */ jalr   $t9
/* 0DF0 */ nop
/* 0DF4 */ b      .LF0C
/* 0DF8 */ lw     $gp, 0x20($sp)
.LDFC:
/* 0DFC */ lw     $t9, GOT_bitTableSet($gp)
/* 0E00 */ addiu  $a0, $zero, 0x15F
/* 0E04 */ addiu  $a1, $zero, 0x1
/* 0E08 */ jalr   $t9
/* 0E0C */ nop
/* 0E10 */ b      .LF0C
/* 0E14 */ lw     $gp, 0x20($sp)
.LE18:
/* 0E18 */ lw     $t9, GOT_bitTableSet($gp)
/* 0E1C */ addiu  $a0, $zero, 0x15F
/* 0E20 */ or     $a1, $zero, $zero
/* 0E24 */ jalr   $t9
/* 0E28 */ nop
/* 0E2C */ lw     $gp, 0x20($sp)
/* 0E30 */ addiu  $t2, $zero, -0x3
/* 0E34 */ b      .LF0C
/* 0E38 */ sh     $t2, 0xA($s0)
.LE3C:
/* 0E3C */ lw     $t9, GOT_bitTableSet($gp)
/* 0E40 */ addiu  $a0, $zero, 0x128
/* 0E44 */ addiu  $a1, $zero, 0x1
/* 0E48 */ jalr   $t9
/* 0E4C */ nop
/* 0E50 */ lw     $gp, 0x20($sp)
/* 0E54 */ lw     $t9, GOT_data($gp)
/* 0E58 */ lw     $t9, %lo(data_0)($t9)
/* 0E5C */ bnel   $t9, $zero, .LF10
/* 0E60 */ lw     $t1, 0x30($sp)
/* 0E64 */ lw     $t9, GOT_blockTexFind($gp)
/* 0E68 */ addiu  $a0, $zero, 0x1
/* 0E6C */ jalr   $t9
/* 0E70 */ nop
/* 0E74 */ lw     $gp, 0x20($sp)
/* 0E78 */ lw     $at, GOT_data($gp)
/* 0E7C */ b      .LF0C
/* 0E80 */ sw     $v0, %lo(data_0)($at)
.LE84:
/* 0E84 */ lw     $t9, GOT_bitTableSet($gp)
/* 0E88 */ addiu  $a0, $zero, 0x127
/* 0E8C */ addiu  $a1, $zero, 0x1
/* 0E90 */ jalr   $t9
/* 0E94 */ nop
/* 0E98 */ b      .LF0C
/* 0E9C */ lw     $gp, 0x20($sp)
.LEA0:
/* 0EA0 */ lw     $t6, GOT_gDLL_amseq($gp)
/* 0EA4 */ addiu  $t3, $zero, 0x64
/* 0EA8 */ sh     $t3, 0x8($s0)
/* 0EAC */ lw     $t6, 0x0($t6)
/* 0EB0 */ lbu    $a3, 0x9($s0)
/* 0EB4 */ sw     $zero, 0x10($sp)
/* 0EB8 */ lw     $t7, 0x0($t6)
/* 0EBC */ sll    $t4, $a3, 16
/* 0EC0 */ sra    $a3, $t4, 16
/* 0EC4 */ lw     $t9, 0x18($t7)  # gDLL_amseq[5]
/* 0EC8 */ addiu  $a0, $zero, 0x3
/* 0ECC */ addiu  $a1, $zero, 0x34
/* 0ED0 */ jalr   $t9
/* 0ED4 */ addiu  $a2, $zero, 0x50
/* 0ED8 */ b      .LF0C
/* 0EDC */ lw     $gp, 0x20($sp)
.LEE0:
/* 0EE0 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 0EE4 */ addiu  $a0, $zero, 0x5A
/* 0EE8 */ addiu  $a1, $zero, 0x65
/* 0EEC */ lw     $t8, 0x0($t8)
/* 0EF0 */ or     $a2, $zero, $zero
/* 0EF4 */ addiu  $a3, $zero, 0x50
/* 0EF8 */ lw     $t0, 0x0($t8)
/* 0EFC */ lw     $t9, 0x50($t0)  # gDLL_animseq[19]
/* 0F00 */ jalr   $t9
/* 0F04 */ nop
/* 0F08 */ lw     $gp, 0x20($sp)
.LF0C:
/* 0F0C */ lw     $t1, 0x30($sp)
.LF10:
/* 0F10 */ addiu  $at, $zero, 0x3
/* 0F14 */ sb     $zero, 0x8D($t1)
/* 0F18 */ lbu    $t2, 0x12($s0)
/* 0F1C */ bnel   $t2, $at, .L1070
/* 0F20 */ or     $v0, $zero, $zero
/* 0F24 */ lw     $t9, GOT_bitTableGet($gp)
/* 0F28 */ addiu  $a0, $zero, 0x5BE
/* 0F2C */ jalr   $t9
/* 0F30 */ nop
/* 0F34 */ beqz   $v0, .LF6C
/* 0F38 */ lw     $gp, 0x20($sp)
/* 0F3C */ lw     $t5, GOT_gDLL_animseq($gp)
/* 0F40 */ addiu  $t3, $zero, 0x7
/* 0F44 */ sb     $t3, 0x12($s0)
/* 0F48 */ lw     $t5, 0x0($t5)
/* 0F4C */ lw     $t4, 0x30($sp)
/* 0F50 */ lw     $t6, 0x0($t5)
/* 0F54 */ lb     $a0, 0x63($t4)
/* 0F58 */ lw     $t9, 0x4C($t6)  # gDLL_animseq[18]
/* 0F5C */ jalr   $t9
/* 0F60 */ nop
/* 0F64 */ b      .L106C
/* 0F68 */ lw     $gp, 0x20($sp)
.LF6C:
/* 0F6C */ lw     $t9, GOT_bitTableGet($gp)
/* 0F70 */ addiu  $a0, $zero, 0x1CB
/* 0F74 */ jalr   $t9
/* 0F78 */ nop
/* 0F7C */ beqz   $v0, .LFB4
/* 0F80 */ lw     $gp, 0x20($sp)
/* 0F84 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 0F88 */ addiu  $t7, $zero, 0x8
/* 0F8C */ sb     $t7, 0x12($s0)
/* 0F90 */ lw     $t0, 0x0($t0)
/* 0F94 */ lw     $t8, 0x30($sp)
/* 0F98 */ lw     $t1, 0x0($t0)
/* 0F9C */ lb     $a0, 0x63($t8)
/* 0FA0 */ lw     $t9, 0x4C($t1)  # gDLL_animseq[18]
/* 0FA4 */ jalr   $t9
/* 0FA8 */ nop
/* 0FAC */ b      .L106C
/* 0FB0 */ lw     $gp, 0x20($sp)
.LFB4:
/* 0FB4 */ lh     $t2, 0xE($s0)
/* 0FB8 */ bgtz   $t2, .L1028
/* 0FBC */ nop
/* 0FC0 */ lw     $t9, GOT_bitTableSet($gp)
/* 0FC4 */ addiu  $a0, $zero, 0x176
/* 0FC8 */ addiu  $a1, $zero, 0x1
/* 0FCC */ jalr   $t9
/* 0FD0 */ nop
/* 0FD4 */ lw     $gp, 0x20($sp)
/* 0FD8 */ addiu  $a0, $zero, 0x1CA
/* 0FDC */ addiu  $a1, $zero, 0x1
/* 0FE0 */ lw     $t9, GOT_bitTableSet($gp)
/* 0FE4 */ jalr   $t9
/* 0FE8 */ nop
/* 0FEC */ lw     $gp, 0x20($sp)
/* 0FF0 */ lui    $at, 0x3F80
/* 0FF4 */ mtc1   $at, $f12
/* 0FF8 */ lw     $t9, GOT_camSetShake($gp)
/* 0FFC */ jalr   $t9
/* 1000 */ nop
/* 1004 */ lw     $gp, 0x20($sp)
/* 1008 */ addiu  $a0, $zero, 0xC8
/* 100C */ addiu  $a1, $zero, 0xFA
/* 1010 */ lw     $t9, GOT_mathRnd($gp)
/* 1014 */ jalr   $t9
/* 1018 */ nop
/* 101C */ lw     $gp, 0x20($sp)
/* 1020 */ b      .L106C
/* 1024 */ sh     $v0, 0xE($s0)
.L1028:
/* 1028 */ lw     $t9, GOT_bitTableSet($gp)
/* 102C */ addiu  $a0, $zero, 0x176
/* 1030 */ or     $a1, $zero, $zero
/* 1034 */ jalr   $t9
/* 1038 */ nop
/* 103C */ lw     $gp, 0x20($sp)
/* 1040 */ addiu  $a0, $zero, 0x1CA
/* 1044 */ or     $a1, $zero, $zero
/* 1048 */ lw     $t9, GOT_bitTableSet($gp)
/* 104C */ jalr   $t9
/* 1050 */ nop
/* 1054 */ lw     $gp, 0x20($sp)
/* 1058 */ lh     $t3, 0xE($s0)
/* 105C */ lw     $t4, GOT_D_8008C950($gp)
/* 1060 */ lbu    $t4, 0x0($t4)
/* 1064 */ subu   $t5, $t3, $t4
/* 1068 */ sh     $t5, 0xE($s0)
.L106C:
/* 106C */ or     $v0, $zero, $zero
.L1070:
/* 1070 */ lw     $ra, 0x24($sp)
/* 1074 */ lw     $s0, 0x1C($sp)
/* 1078 */ addiu  $sp, $sp, 0x28
/* 107C */ jr     $ra
/* 1080 */ nop

# Messages 0x30005 and 0x30006 set field 0x06 to -3 or 16.
glabel NWSH_Shrine_handleMessages
/* 1084 */ lui    $gp, 0x0
/* 1088 */ ori    $gp, $gp, 0x0
/* 108C */ nop
/* 1090 */ addiu  $sp, $sp, -0x58
/* 1094 */ sw     $fp, 0x38($sp)
/* 1098 */ sw     $s7, 0x30($sp)
/* 109C */ sw     $s6, 0x2C($sp)
/* 10A0 */ sw     $s5, 0x28($sp)
/* 10A4 */ or     $s5, $a0, $zero
/* 10A8 */ addiu  $s6, $sp, 0x50
/* 10AC */ addiu  $s7, $sp, 0x54
/* 10B0 */ addiu  $fp, $sp, 0x4C
/* 10B4 */ sw     $ra, 0x3C($sp)
/* 10B8 */ sw     $gp, 0x34($sp)
/* 10BC */ sw     $s4, 0x24($sp)
/* 10C0 */ sw     $s3, 0x20($sp)
/* 10C4 */ sw     $s2, 0x1C($sp)
/* 10C8 */ sw     $s1, 0x18($sp)
/* 10CC */ sw     $s0, 0x14($sp)
/* 10D0 */ lw     $t9, GOT_objPopMessage($gp)
/* 10D4 */ lw     $s0, 0xB8($s5)
/* 10D8 */ sw     $zero, 0x4C($sp)
/* 10DC */ or     $a0, $s5, $zero
/* 10E0 */ or     $a1, $s6, $zero
/* 10E4 */ or     $a2, $s7, $zero
/* 10E8 */ jalr   $t9
/* 10EC */ or     $a3, $fp, $zero
/* 10F0 */ beqz   $v0, .L1158
/* 10F4 */ lw     $gp, 0x34($sp)
/* 10F8 */ lui    $s2, 0x3
/* 10FC */ lui    $s1, 0x3
/* 1100 */ ori    $s1, $s1, 0x5
/* 1104 */ ori    $s2, $s2, 0x6
/* 1108 */ addiu  $s4, $zero, -0x3
/* 110C */ addiu  $s3, $zero, 0x10
.L1110:
/* 1110 */ lw     $v0, 0x50($sp)
/* 1114 */ or     $a0, $s5, $zero
/* 1118 */ beq    $v0, $s1, .L1130
/* 111C */ nop
/* 1120 */ beql   $v0, $s2, .L113C
/* 1124 */ sh     $s3, 0x6($s0)
/* 1128 */ b      .L113C
/* 112C */ nop
.L1130:
/* 1130 */ b      .L113C
/* 1134 */ sh     $s4, 0x6($s0)
/* 1138 */ sh     $s3, 0x6($s0)
.L113C:
/* 113C */ lw     $t9, GOT_objPopMessage($gp)
/* 1140 */ or     $a1, $s6, $zero
/* 1144 */ or     $a2, $s7, $zero
/* 1148 */ jalr   $t9
/* 114C */ or     $a3, $fp, $zero
/* 1150 */ bnez   $v0, .L1110
/* 1154 */ lw     $gp, 0x34($sp)
.L1158:
/* 1158 */ lw     $ra, 0x3C($sp)
/* 115C */ lw     $s0, 0x14($sp)
/* 1160 */ lw     $s1, 0x18($sp)
/* 1164 */ lw     $s2, 0x1C($sp)
/* 1168 */ lw     $s3, 0x20($sp)
/* 116C */ lw     $s4, 0x24($sp)
/* 1170 */ lw     $s5, 0x28($sp)
/* 1174 */ lw     $s6, 0x2C($sp)
/* 1178 */ lw     $s7, 0x30($sp)
/* 117C */ lw     $fp, 0x38($sp)
/* 1180 */ jr     $ra
/* 1184 */ addiu  $sp, $sp, 0x58
/* 1188 */ nop
/* 118C */ nop

dll_rodata
ro_0:
    .word 0x23232323
    .word 0x23232323
    .word 0x23232323
    .word 0x23235341
    .word 0x56454423
    .word 0x23232323
    .word 0x23232323
    .word 0x23232323
    .word 0x0A000000
jtbl_24:
    .gpword .L5B4
    .gpword .L750
    .gpword .L76C
    .gpword .LAF4
    .gpword .L8C8
    .gpword .L9D4
    .gpword .LAAC
    .gpword .L7A0
    .gpword .L7CC
jtbl_48:
    .gpword .LD18
    .gpword .LD38
    .gpword .LD8C
    .gpword .LD98
    .gpword .LDA4
    .gpword .LDD0
    .gpword .LDFC
    .gpword .LE18
    .gpword .LE84
    .gpword .LE3C
    .gpword .LEA0
    .gpword .LF0C
    .gpword .LEE0
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
