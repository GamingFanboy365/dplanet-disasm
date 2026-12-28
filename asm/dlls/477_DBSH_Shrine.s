# DLL 477 (id 0x810C): DBSH_Shrine (objects: DBSH_Shrine)
# text 0x1200, rodata 0x60, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DBSH_Shrine_ctor
dll_dtor   DBSH_Shrine_dtor
dll_export DBSH_Shrine_setup  # 0
dll_export DBSH_Shrine_control  # 1
dll_export DBSH_Shrine_update  # 2
dll_export DBSH_Shrine_print  # 3
dll_export DBSH_Shrine_free  # 4
dll_export DBSH_Shrine_getModelFlags  # 5
dll_export DBSH_Shrine_getStateSize  # 6
dll_header_end

dll_got
got_import objAllocMessages, 0x10
got_import bitTableSet, 0x14
got_import gDLL_amseq, 0x18
got_import dllLoad, 0x1C
got_import dllFree, 0x20
got_import gDLL_gameplay, 0x24
got_import objGetPlayer, 0x28
got_import D_8008C950, 0x2C
got_import objFindNearestInGroup, 0x30
got_import vec3fDistance, 0x34
got_import gDLL_animseq, 0x38
got_import gDLL_modgfx, 0x3C
got_import bitTableGet, 0x40
got_import objDrawModel, 0x44
got_import envFxActionStart, 0x48
got_import D_80092A7C, 0x4C
got_import blockTexFind, 0x50
got_import objPopMessage, 0x54
dll_gp_relocs
    .word DBSH_Shrine_setup
    .word DBSH_Shrine_control
    .word DBSH_Shrine_print
    .word DBSH_Shrine_free
    .word DBSH_Shrine_seqCallback
    .word DBSH_Shrine_handleMessages
dll_data_relocs
dll_got_end

dll_text

glabel DBSH_Shrine_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBSH_Shrine_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBSH_Shrine_setup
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
/* 0064 */ sb     $zero, 0xE($s0)
/* 0068 */ sb     $zero, 0xF($s0)
/* 006C */ sh     $zero, 0x2($s0)
/* 0070 */ addiu  $t8, $t8, %lo(DBSH_Shrine_seqCallback)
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
/* 00F0 */ addiu  $t9, $zero, 0xC
/* 00F4 */ addiu  $t0, $zero, 0x1E
/* 00F8 */ lw     $t2, GOT_gDLL_amseq($gp)
/* 00FC */ addiu  $t1, $zero, 0x3E8
/* 0100 */ sb     $zero, 0x13($s0)
/* 0104 */ sh     $t9, 0x4($s0)
/* 0108 */ sh     $t0, 0x8($s0)
/* 010C */ sh     $t1, 0x2($s0)
/* 0110 */ lw     $t2, 0x0($t2)
/* 0114 */ sw     $zero, 0x10($sp)
/* 0118 */ addiu  $a0, $zero, 0x2
/* 011C */ lw     $t3, 0x0($t2)
/* 0120 */ addiu  $a1, $zero, 0x2B
/* 0124 */ addiu  $a2, $zero, 0x50
/* 0128 */ lw     $t9, 0x18($t3)  # gDLL_amseq[5]
/* 012C */ addiu  $a3, $zero, 0x1
/* 0130 */ jalr   $t9
/* 0134 */ nop
/* 0138 */ lw     $gp, 0x28($sp)
/* 013C */ sh     $zero, 0x6($s0)
/* 0140 */ sh     $zero, 0xA($s0)
/* 0144 */ sb     $zero, 0x11($s0)
/* 0148 */ sb     $zero, 0x12($s0)
/* 014C */ lw     $t9, GOT_dllLoad($gp)
/* 0150 */ addiu  $a0, $zero, 0x1012
/* 0154 */ addiu  $a1, $zero, 0x1
/* 0158 */ jalr   $t9
/* 015C */ nop
/* 0160 */ addiu  $t4, $zero, -0x1
/* 0164 */ sw     $v0, 0x30($sp)
/* 0168 */ sw     $t4, 0x10($sp)
/* 016C */ sw     $zero, 0x14($sp)
/* 0170 */ lw     $t5, 0x0($v0)
/* 0174 */ lw     $gp, 0x28($sp)
/* 0178 */ or     $a0, $s1, $zero
/* 017C */ lw     $t9, 0x4($t5)
/* 0180 */ addiu  $a1, $zero, 0x3
/* 0184 */ or     $a2, $zero, $zero
/* 0188 */ jalr   $t9
/* 018C */ addiu  $a3, $zero, 0x402
/* 0190 */ lw     $gp, 0x28($sp)
/* 0194 */ sh     $v0, 0xC($s0)
/* 0198 */ lw     $a0, 0x30($sp)
/* 019C */ lw     $t9, GOT_dllFree($gp)
/* 01A0 */ jalr   $t9
/* 01A4 */ nop
/* 01A8 */ lw     $gp, 0x28($sp)
/* 01AC */ lb     $a0, 0xAC($s1)
/* 01B0 */ addiu  $a1, $zero, 0x1
/* 01B4 */ lw     $s0, GOT_gDLL_gameplay($gp)
/* 01B8 */ lw     $t6, 0x0($s0)
/* 01BC */ lw     $t7, 0x0($t6)
/* 01C0 */ lw     $t9, 0x4C($t7)  # gDLL_gameplay[18]
/* 01C4 */ jalr   $t9
/* 01C8 */ nop
/* 01CC */ bnez   $v0, .L1F8
/* 01D0 */ lw     $gp, 0x28($sp)
/* 01D4 */ lw     $t8, 0x0($s0)
/* 01D8 */ lb     $a0, 0xAC($s1)
/* 01DC */ addiu  $a1, $zero, 0x1
/* 01E0 */ lw     $t0, 0x0($t8)
/* 01E4 */ addiu  $a2, $zero, 0x1
/* 01E8 */ lw     $t9, 0x50($t0)  # gDLL_gameplay[19]
/* 01EC */ jalr   $t9
/* 01F0 */ nop
/* 01F4 */ lw     $gp, 0x28($sp)
.L1F8:
/* 01F8 */ lwc1   $f4, 0xC($s1)
/* 01FC */ lwc1   $f6, 0x10($s1)
/* 0200 */ lwc1   $f8, 0x14($s1)
/* 0204 */ swc1   $f4, 0x18($s1)
/* 0208 */ swc1   $f6, 0x1C($s1)
/* 020C */ swc1   $f8, 0x20($s1)
/* 0210 */ lw     $ra, 0x2C($sp)
/* 0214 */ lw     $s0, 0x20($sp)
/* 0218 */ lw     $s1, 0x24($sp)
/* 021C */ jr     $ra
/* 0220 */ addiu  $sp, $sp, 0x38

# export 1
glabel DBSH_Shrine_control
/* 0224 */ lui    $gp, 0x0
/* 0228 */ ori    $gp, $gp, 0x0
/* 022C */ nop
/* 0230 */ addiu  $sp, $sp, -0x50
/* 0234 */ sw     $ra, 0x24($sp)
/* 0238 */ sw     $gp, 0x20($sp)
/* 023C */ sw     $s0, 0x1C($sp)
/* 0240 */ sw     $a0, 0x50($sp)
/* 0244 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0248 */ lw     $t6, 0x50($sp)
/* 024C */ jalr   $t9
/* 0250 */ lw     $s0, 0xB8($t6)
/* 0254 */ lui    $at, 0x447A
/* 0258 */ mtc1   $at, $f4
/* 025C */ lw     $gp, 0x20($sp)
/* 0260 */ sw     $v0, 0x48($sp)
/* 0264 */ beqz   $v0, .LBF8
/* 0268 */ swc1   $f4, 0x38($sp)
/* 026C */ lw     $t9, GOT_text($gp)
/* 0270 */ lw     $a0, 0x50($sp)
/* 0274 */ addiu  $t9, $t9, %lo(DBSH_Shrine_handleMessages)
/* 0278 */ jalr   $t9
/* 027C */ nop
/* 0280 */ lw     $gp, 0x20($sp)
/* 0284 */ addiu  $a0, $zero, 0x127
/* 0288 */ addiu  $a1, $zero, 0x1
/* 028C */ lw     $t9, GOT_bitTableSet($gp)
/* 0290 */ jalr   $t9
/* 0294 */ nop
/* 0298 */ lh     $v1, 0x6($s0)
/* 029C */ lw     $gp, 0x20($sp)
/* 02A0 */ beql   $v1, $zero, .L318
/* 02A4 */ lh     $v0, 0xA($s0)
/* 02A8 */ lh     $t7, 0x4($s0)
/* 02AC */ addiu  $t9, $zero, 0xC
/* 02B0 */ addu   $t8, $t7, $v1
/* 02B4 */ sh     $t8, 0x4($s0)
/* 02B8 */ lh     $v0, 0x4($s0)
/* 02BC */ slti   $at, $v0, 0xD
/* 02C0 */ beql   $at, $zero, .L2DC
/* 02C4 */ slti   $at, $v0, 0x46
/* 02C8 */ sh     $t9, 0x4($s0)
/* 02CC */ lh     $v0, 0x4($s0)
/* 02D0 */ b      .L2F0
/* 02D4 */ sh     $zero, 0x6($s0)
/* 02D8 */ slti   $at, $v0, 0x46
.L2DC:
/* 02DC */ bnez   $at, .L2F0
/* 02E0 */ addiu  $t0, $zero, 0x46
/* 02E4 */ sh     $t0, 0x4($s0)
/* 02E8 */ lh     $v0, 0x4($s0)
/* 02EC */ sh     $zero, 0x6($s0)
.L2F0:
/* 02F0 */ lw     $t1, GOT_gDLL_amseq($gp)
/* 02F4 */ addiu  $a0, $zero, 0x2
/* 02F8 */ andi   $a1, $v0, 0xFF
/* 02FC */ lw     $t1, 0x0($t1)
/* 0300 */ lw     $t2, 0x0($t1)
/* 0304 */ lw     $t9, 0x38($t2)  # gDLL_amseq[13]
/* 0308 */ jalr   $t9
/* 030C */ nop
/* 0310 */ lw     $gp, 0x20($sp)
/* 0314 */ lh     $v0, 0xA($s0)
.L318:
/* 0318 */ beql   $v0, $zero, .L39C
/* 031C */ lh     $v0, 0x2($s0)
/* 0320 */ lh     $t3, 0x8($s0)
/* 0324 */ addu   $t4, $t3, $v0
/* 0328 */ sh     $t4, 0x8($s0)
/* 032C */ lh     $v1, 0x8($s0)
/* 0330 */ slti   $at, $v1, 0x2
/* 0334 */ beql   $at, $zero, .L358
/* 0338 */ slti   $at, $v1, 0x46
/* 033C */ bgtz   $v0, .L354
/* 0340 */ addiu  $t5, $zero, 0x1
/* 0344 */ sh     $t5, 0x8($s0)
/* 0348 */ lh     $v1, 0x8($s0)
/* 034C */ b      .L374
/* 0350 */ sh     $zero, 0xA($s0)
.L354:
/* 0354 */ slti   $at, $v1, 0x46
.L358:
/* 0358 */ bnez   $at, .L374
/* 035C */ nop
/* 0360 */ bltz   $v0, .L374
/* 0364 */ addiu  $t6, $zero, 0x46
/* 0368 */ sh     $t6, 0x8($s0)
/* 036C */ lh     $v1, 0x8($s0)
/* 0370 */ sh     $zero, 0xA($s0)
.L374:
/* 0374 */ lw     $t7, GOT_gDLL_amseq($gp)
/* 0378 */ addiu  $a0, $zero, 0x3
/* 037C */ andi   $a1, $v1, 0xFF
/* 0380 */ lw     $t7, 0x0($t7)
/* 0384 */ lw     $t8, 0x0($t7)
/* 0388 */ lw     $t9, 0x38($t8)  # gDLL_amseq[13]
/* 038C */ jalr   $t9
/* 0390 */ nop
/* 0394 */ lw     $gp, 0x20($sp)
/* 0398 */ lh     $v0, 0x2($s0)
.L39C:
/* 039C */ blez   $v0, .L440
/* 03A0 */ nop
/* 03A4 */ lw     $t0, GOT_D_8008C950($gp)
/* 03A8 */ lbu    $t0, 0x0($t0)
/* 03AC */ subu   $t1, $v0, $t0
/* 03B0 */ sh     $t1, 0x2($s0)
/* 03B4 */ lh     $t2, 0x2($s0)
/* 03B8 */ bgtzl  $t2, .L40C
/* 03BC */ lbu    $t7, 0xE($s0)
/* 03C0 */ lbu    $t3, 0x11($s0)
/* 03C4 */ sh     $zero, 0x2($s0)
/* 03C8 */ bnel   $t3, $zero, .L40C
/* 03CC */ lbu    $t7, 0xE($s0)
/* 03D0 */ lw     $t4, GOT_gDLL_amseq($gp)
/* 03D4 */ lh     $a3, 0x8($s0)
/* 03D8 */ sw     $zero, 0x10($sp)
/* 03DC */ lw     $t4, 0x0($t4)
/* 03E0 */ addiu  $a0, $zero, 0x3
/* 03E4 */ addiu  $a1, $zero, 0x2C
/* 03E8 */ lw     $t5, 0x0($t4)
/* 03EC */ addiu  $a2, $zero, 0x50
/* 03F0 */ lw     $t9, 0x18($t5)  # gDLL_amseq[5]
/* 03F4 */ jalr   $t9
/* 03F8 */ nop
/* 03FC */ lw     $gp, 0x20($sp)
/* 0400 */ addiu  $t6, $zero, 0x1
/* 0404 */ sb     $t6, 0x11($s0)
/* 0408 */ lbu    $t7, 0xE($s0)
.L40C:
/* 040C */ addiu  $at, $zero, 0x2
/* 0410 */ bnel   $t7, $at, .LBFC
/* 0414 */ lw     $ra, 0x24($sp)
/* 0418 */ lh     $t8, 0x2($s0)
/* 041C */ slti   $at, $t8, 0x29
/* 0420 */ beql   $at, $zero, .LBFC
/* 0424 */ lw     $ra, 0x24($sp)
/* 0428 */ lbu    $t0, 0x12($s0)
/* 042C */ addiu  $t1, $zero, 0x1
/* 0430 */ bnel   $t0, $zero, .LBFC
/* 0434 */ lw     $ra, 0x24($sp)
/* 0438 */ b      .LBF8
/* 043C */ sb     $t1, 0x12($s0)
.L440:
/* 0440 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0444 */ addiu  $a0, $zero, 0x10
/* 0448 */ lw     $a1, 0x48($sp)
/* 044C */ jalr   $t9
/* 0450 */ addiu  $a2, $sp, 0x38
/* 0454 */ beqz   $v0, .L5B4
/* 0458 */ lw     $gp, 0x20($sp)
/* 045C */ lui    $at, 0x4396
/* 0460 */ mtc1   $at, $f8
/* 0464 */ lwc1   $f6, 0x38($sp)
/* 0468 */ lui    $at, 0x42C8
/* 046C */ c.lt.s $f6, $f8
/* 0470 */ nop
/* 0474 */ bc1fl  .L5B8
/* 0478 */ lbu    $t3, 0xE($s0)
/* 047C */ mtc1   $at, $f14
/* 0480 */ lw     $a2, 0x48($sp)
/* 0484 */ c.lt.s $f14, $f6
/* 0488 */ nop
/* 048C */ bc1fl  .L5B8
/* 0490 */ lbu    $t3, 0xE($s0)
/* 0494 */ lwc1   $f10, 0x14($v0)
/* 0498 */ lwc1   $f16, 0x14($a2)
/* 049C */ mtc1   $zero, $f2
/* 04A0 */ sub.s  $f0, $f10, $f16
/* 04A4 */ c.le.s $f0, $f2
/* 04A8 */ nop
/* 04AC */ bc1fl  .L5B8
/* 04B0 */ lbu    $t3, 0xE($s0)
/* 04B4 */ c.lt.s $f0, $f2
/* 04B8 */ lui    $at, 0xBF80
/* 04BC */ bc1fl  .L4D8
/* 04C0 */ lh     $v1, 0x8($s0)
/* 04C4 */ mtc1   $at, $f18
/* 04C8 */ nop
/* 04CC */ mul.s  $f0, $f0, $f18
/* 04D0 */ nop
/* 04D4 */ lh     $v1, 0x8($s0)
.L4D8:
/* 04D8 */ addiu  $v0, $zero, 0x1E
/* 04DC */ lui    $at, 0x4348
/* 04E0 */ beq    $v0, $v1, .L4F0
/* 04E4 */ sub.s  $f2, $f0, $f14
/* 04E8 */ sh     $v0, 0x8($s0)
/* 04EC */ lh     $v1, 0x8($s0)
.L4F0:
/* 04F0 */ mtc1   $at, $f12
/* 04F4 */ mtc1   $v1, $f4
/* 04F8 */ div.s  $f6, $f2, $f12
/* 04FC */ cvt.s.w $f8, $f4
/* 0500 */ mul.s  $f10, $f8, $f6
/* 0504 */ trunc.w.s $f16, $f10
/* 0508 */ mfc1   $v0, $f16
/* 050C */ nop
/* 0510 */ sll    $t3, $v0, 16
/* 0514 */ sra    $v0, $t3, 16
/* 0518 */ bgtz   $v0, .L524
/* 051C */ nop
/* 0520 */ addiu  $v0, $zero, 0x1
.L524:
/* 0524 */ lw     $t5, GOT_gDLL_amseq($gp)
/* 0528 */ swc1   $f2, 0x30($sp)
/* 052C */ addiu  $a0, $zero, 0x3
/* 0530 */ lw     $t5, 0x0($t5)
/* 0534 */ andi   $a1, $v0, 0xFF
/* 0538 */ lw     $t9, 0x0($t5)
/* 053C */ lw     $t9, 0x38($t9)  # gDLL_amseq[13]
/* 0540 */ jalr   $t9
/* 0544 */ nop
/* 0548 */ lui    $at, 0x4348
/* 054C */ mtc1   $at, $f12
/* 0550 */ lwc1   $f2, 0x30($sp)
/* 0554 */ lh     $t6, 0x4($s0)
/* 0558 */ lw     $gp, 0x20($sp)
/* 055C */ sub.s  $f8, $f12, $f2
/* 0560 */ mtc1   $t6, $f18
/* 0564 */ div.s  $f6, $f8, $f12
/* 0568 */ cvt.s.w $f4, $f18
/* 056C */ mul.s  $f10, $f4, $f6
/* 0570 */ trunc.w.s $f16, $f10
/* 0574 */ mfc1   $v0, $f16
/* 0578 */ nop
/* 057C */ sll    $t8, $v0, 16
/* 0580 */ sra    $v0, $t8, 16
/* 0584 */ bgtz   $v0, .L590
/* 0588 */ nop
/* 058C */ addiu  $v0, $zero, 0x1
.L590:
/* 0590 */ lw     $t1, GOT_gDLL_amseq($gp)
/* 0594 */ addiu  $a0, $zero, 0x2
/* 0598 */ andi   $a1, $v0, 0xFF
/* 059C */ lw     $t1, 0x0($t1)
/* 05A0 */ lw     $t2, 0x0($t1)
/* 05A4 */ lw     $t9, 0x38($t2)  # gDLL_amseq[13]
/* 05A8 */ jalr   $t9
/* 05AC */ nop
/* 05B0 */ lw     $gp, 0x20($sp)
.L5B4:
/* 05B4 */ lbu    $t3, 0xE($s0)
.L5B8:
/* 05B8 */ lw     $a2, 0x48($sp)
/* 05BC */ sltiu  $at, $t3, 0x9
/* 05C0 */ beql   $at, $zero, .LBFC
/* 05C4 */ lw     $ra, 0x24($sp)
/* 05C8 */ lw     $at, GOT_ro($gp)
/* 05CC */ sll    $t3, $t3, 2
/* 05D0 */ addu   $at, $at, $t3
/* 05D4 */ lw     $t3, %lo(jtbl_0)($at)
/* 05D8 */ addu   $t3, $t3, $gp
/* 05DC */ jr     $t3
/* 05E0 */ nop
.L5E4:
/* 05E4 */ lw     $t9, GOT_vec3fDistance($gp)
/* 05E8 */ lw     $a0, 0x50($sp)
/* 05EC */ addiu  $a1, $a2, 0x18
/* 05F0 */ jalr   $t9
/* 05F4 */ addiu  $a0, $a0, 0x18
/* 05F8 */ lh     $t4, 0x0($s0)
/* 05FC */ lw     $gp, 0x20($sp)
/* 0600 */ mtc1   $t4, $f18
/* 0604 */ nop
/* 0608 */ cvt.s.w $f8, $f18
/* 060C */ c.lt.s $f0, $f8
/* 0610 */ nop
/* 0614 */ bc1fl  .LBFC
/* 0618 */ lw     $ra, 0x24($sp)
/* 061C */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 0620 */ lw     $t5, 0x50($sp)
/* 0624 */ addiu  $a1, $zero, 0x1
/* 0628 */ lw     $t6, 0x0($t6)
/* 062C */ lb     $a0, 0xAC($t5)
/* 0630 */ lw     $t7, 0x0($t6)
/* 0634 */ lw     $t9, 0x4C($t7)  # gDLL_gameplay[18]
/* 0638 */ jalr   $t9
/* 063C */ nop
/* 0640 */ beqz   $v0, .L674
/* 0644 */ lw     $gp, 0x20($sp)
/* 0648 */ lw     $t0, GOT_gDLL_gameplay($gp)
/* 064C */ lw     $t8, 0x50($sp)
/* 0650 */ addiu  $a1, $zero, 0x1
/* 0654 */ lw     $t0, 0x0($t0)
/* 0658 */ or     $a2, $zero, $zero
/* 065C */ lb     $a0, 0xAC($t8)
/* 0660 */ lw     $t1, 0x0($t0)
/* 0664 */ lw     $t9, 0x50($t1)  # gDLL_gameplay[19]
/* 0668 */ jalr   $t9
/* 066C */ nop
/* 0670 */ lw     $gp, 0x20($sp)
.L674:
/* 0674 */ addiu  $t2, $zero, 0x1
/* 0678 */ sb     $t2, 0xE($s0)
/* 067C */ lw     $t9, GOT_bitTableSet($gp)
/* 0680 */ addiu  $a0, $zero, 0x129
/* 0684 */ or     $a1, $zero, $zero
/* 0688 */ jalr   $t9
/* 068C */ nop
/* 0690 */ lw     $gp, 0x20($sp)
/* 0694 */ or     $a0, $zero, $zero
/* 0698 */ lw     $a1, 0x50($sp)
/* 069C */ lw     $t3, GOT_gDLL_animseq($gp)
/* 06A0 */ addiu  $a2, $zero, -0x1
/* 06A4 */ lw     $t3, 0x0($t3)
/* 06A8 */ lw     $t4, 0x0($t3)
/* 06AC */ lw     $t9, 0x48($t4)  # gDLL_animseq[17]
/* 06B0 */ jalr   $t9
/* 06B4 */ nop
/* 06B8 */ lw     $gp, 0x20($sp)
/* 06BC */ addiu  $a0, $zero, 0x102B
/* 06C0 */ addiu  $a1, $zero, 0x1
/* 06C4 */ lw     $t9, GOT_dllLoad($gp)
/* 06C8 */ jalr   $t9
/* 06CC */ nop
/* 06D0 */ addiu  $t5, $zero, -0x1
/* 06D4 */ sw     $v0, 0x44($sp)
/* 06D8 */ sw     $t5, 0x10($sp)
/* 06DC */ sw     $zero, 0x14($sp)
/* 06E0 */ lw     $t6, 0x0($v0)
/* 06E4 */ lw     $gp, 0x20($sp)
/* 06E8 */ lw     $a0, 0x50($sp)
/* 06EC */ lw     $t9, 0x4($t6)
/* 06F0 */ addiu  $a1, $zero, 0x3
/* 06F4 */ or     $a2, $zero, $zero
/* 06F8 */ jalr   $t9
/* 06FC */ addiu  $a3, $zero, 0x1
/* 0700 */ lw     $gp, 0x20($sp)
/* 0704 */ lw     $a0, 0x44($sp)
/* 0708 */ lw     $t9, GOT_dllFree($gp)
/* 070C */ jalr   $t9
/* 0710 */ nop
/* 0714 */ lw     $gp, 0x20($sp)
/* 0718 */ addiu  $a0, $zero, 0x102C
/* 071C */ addiu  $a1, $zero, 0x1
/* 0720 */ lw     $t9, GOT_dllLoad($gp)
/* 0724 */ jalr   $t9
/* 0728 */ nop
/* 072C */ addiu  $t7, $zero, -0x1
/* 0730 */ sw     $v0, 0x44($sp)
/* 0734 */ sw     $t7, 0x10($sp)
/* 0738 */ sw     $zero, 0x14($sp)
/* 073C */ lw     $t8, 0x0($v0)
/* 0740 */ lw     $gp, 0x20($sp)
/* 0744 */ lw     $a0, 0x50($sp)
/* 0748 */ lw     $t9, 0x4($t8)
/* 074C */ or     $a1, $zero, $zero
/* 0750 */ or     $a2, $zero, $zero
/* 0754 */ jalr   $t9
/* 0758 */ addiu  $a3, $zero, 0x1
/* 075C */ lw     $gp, 0x20($sp)
/* 0760 */ lw     $a0, 0x44($sp)
/* 0764 */ lw     $t9, GOT_dllFree($gp)
/* 0768 */ jalr   $t9
/* 076C */ nop
/* 0770 */ lw     $gp, 0x20($sp)
/* 0774 */ addiu  $a0, $zero, 0x126
/* 0778 */ or     $a1, $zero, $zero
/* 077C */ lw     $t9, GOT_bitTableSet($gp)
/* 0780 */ jalr   $t9
/* 0784 */ nop
/* 0788 */ lw     $gp, 0x20($sp)
/* 078C */ addiu  $a0, $s0, 0xC
/* 0790 */ lw     $t0, GOT_gDLL_modgfx($gp)
/* 0794 */ lw     $t0, 0x0($t0)
/* 0798 */ lw     $t1, 0x0($t0)
/* 079C */ lw     $t9, 0x20($t1)  # gDLL_modgfx[7]
/* 07A0 */ jalr   $t9
/* 07A4 */ nop
/* 07A8 */ b      .LBF8
/* 07AC */ lw     $gp, 0x20($sp)
.L7B0:
/* 07B0 */ lbu    $t2, 0xF($s0)
/* 07B4 */ addiu  $at, $zero, 0x1
/* 07B8 */ addiu  $t3, $zero, 0x2
/* 07BC */ bne    $t2, $at, .LBF8
/* 07C0 */ addiu  $t4, $zero, 0x50
/* 07C4 */ sb     $t3, 0xE($s0)
/* 07C8 */ sh     $t4, 0x2($s0)
/* 07CC */ lw     $t9, GOT_bitTableSet($gp)
/* 07D0 */ addiu  $a0, $zero, 0x16A
/* 07D4 */ addiu  $a1, $zero, 0x1
/* 07D8 */ jalr   $t9
/* 07DC */ nop
/* 07E0 */ b      .LBF8
/* 07E4 */ lw     $gp, 0x20($sp)
.L7E8:
/* 07E8 */ lw     $t9, GOT_bitTableGet($gp)
/* 07EC */ addiu  $a0, $zero, 0x16B
/* 07F0 */ jalr   $t9
/* 07F4 */ nop
/* 07F8 */ beqz   $v0, .L818
/* 07FC */ lw     $gp, 0x20($sp)
/* 0800 */ addiu  $t5, $zero, 0x4
/* 0804 */ addiu  $t6, $zero, 0x1
/* 0808 */ sb     $t5, 0xE($s0)
/* 080C */ sh     $zero, 0x2($s0)
/* 0810 */ b      .LBF8
/* 0814 */ sh     $t6, 0x6($s0)
.L818:
/* 0818 */ lw     $t9, GOT_bitTableGet($gp)
/* 081C */ addiu  $a0, $zero, 0x16C
/* 0820 */ jalr   $t9
/* 0824 */ nop
/* 0828 */ beqz   $v0, .LBF8
/* 082C */ lw     $gp, 0x20($sp)
/* 0830 */ lw     $t1, GOT_gDLL_amseq($gp)
/* 0834 */ addiu  $t7, $zero, 0x8
/* 0838 */ sb     $t7, 0xE($s0)
/* 083C */ lw     $t1, 0x0($t1)
/* 0840 */ lbu    $a3, 0x9($s0)
/* 0844 */ sw     $zero, 0x10($sp)
/* 0848 */ lw     $t9, 0x0($t1)
/* 084C */ sll    $t8, $a3, 16
/* 0850 */ sra    $a3, $t8, 16
/* 0854 */ lw     $t9, 0x18($t9)  # gDLL_amseq[5]
/* 0858 */ addiu  $a0, $zero, 0x3
/* 085C */ addiu  $a1, $zero, 0x35
/* 0860 */ jalr   $t9
/* 0864 */ addiu  $a2, $zero, 0x50
/* 0868 */ lw     $gp, 0x20($sp)
/* 086C */ addiu  $t2, $zero, 0x1
/* 0870 */ sh     $t2, 0xA($s0)
/* 0874 */ lw     $t3, GOT_gDLL_animseq($gp)
/* 0878 */ lw     $a1, 0x50($sp)
/* 087C */ addiu  $a0, $zero, 0x2
/* 0880 */ lw     $t3, 0x0($t3)
/* 0884 */ addiu  $a2, $zero, -0x1
/* 0888 */ lw     $t4, 0x0($t3)
/* 088C */ lw     $t9, 0x48($t4)  # gDLL_animseq[17]
/* 0890 */ jalr   $t9
/* 0894 */ nop
/* 0898 */ lw     $gp, 0x20($sp)
/* 089C */ addiu  $t5, $zero, 0xA
/* 08A0 */ b      .LBF8
/* 08A4 */ sh     $t5, 0x2($s0)
.L8A8:
/* 08A8 */ lw     $t6, 0x68($a2)
/* 08AC */ or     $a0, $a2, $zero
/* 08B0 */ addiu  $a1, $zero, 0x2
/* 08B4 */ lw     $t7, 0x0($t6)
/* 08B8 */ lw     $t9, 0x9C($t7)
/* 08BC */ jalr   $t9
/* 08C0 */ nop
/* 08C4 */ beqz   $v0, .L934
/* 08C8 */ lw     $gp, 0x20($sp)
/* 08CC */ lw     $t2, GOT_gDLL_amseq($gp)
/* 08D0 */ addiu  $t8, $zero, 0x1
/* 08D4 */ sh     $t8, 0x8($s0)
/* 08D8 */ lw     $t2, 0x0($t2)
/* 08DC */ lbu    $a3, 0x9($s0)
/* 08E0 */ sw     $zero, 0x10($sp)
/* 08E4 */ lw     $t3, 0x0($t2)
/* 08E8 */ sll    $t0, $a3, 16
/* 08EC */ sra    $a3, $t0, 16
/* 08F0 */ lw     $t9, 0x18($t3)  # gDLL_amseq[5]
/* 08F4 */ addiu  $a0, $zero, 0x3
/* 08F8 */ addiu  $a1, $zero, 0x2C
/* 08FC */ jalr   $t9
/* 0900 */ addiu  $a2, $zero, 0x50
/* 0904 */ lw     $gp, 0x20($sp)
/* 0908 */ addiu  $t4, $zero, 0x1
/* 090C */ sh     $t4, 0xA($s0)
/* 0910 */ lw     $t9, GOT_bitTableSet($gp)
/* 0914 */ addiu  $a0, $zero, 0x129
/* 0918 */ addiu  $a1, $zero, 0x1
/* 091C */ jalr   $t9
/* 0920 */ nop
/* 0924 */ lw     $gp, 0x20($sp)
/* 0928 */ addiu  $t5, $zero, 0x6
/* 092C */ b      .LBF8
/* 0930 */ sb     $t5, 0xE($s0)
.L934:
/* 0934 */ lw     $t9, GOT_bitTableSet($gp)
/* 0938 */ addiu  $a0, $zero, 0x126
/* 093C */ or     $a1, $zero, $zero
/* 0940 */ jalr   $t9
/* 0944 */ nop
/* 0948 */ lw     $gp, 0x20($sp)
/* 094C */ lbu    $a3, 0x9($s0)
/* 0950 */ sw     $zero, 0x10($sp)
/* 0954 */ lw     $t8, GOT_gDLL_amseq($gp)
/* 0958 */ sll    $t6, $a3, 16
/* 095C */ sra    $a3, $t6, 16
/* 0960 */ lw     $t8, 0x0($t8)
/* 0964 */ addiu  $a0, $zero, 0x3
/* 0968 */ addiu  $a1, $zero, 0x2C
/* 096C */ lw     $t0, 0x0($t8)
/* 0970 */ addiu  $a2, $zero, 0x50
/* 0974 */ lw     $t9, 0x18($t0)  # gDLL_amseq[5]
/* 0978 */ jalr   $t9
/* 097C */ nop
/* 0980 */ lw     $gp, 0x20($sp)
/* 0984 */ addiu  $t1, $zero, 0x1
/* 0988 */ sh     $t1, 0xA($s0)
/* 098C */ lw     $t2, GOT_gDLL_animseq($gp)
/* 0990 */ lw     $a1, 0x50($sp)
/* 0994 */ addiu  $a0, $zero, 0x1
/* 0998 */ lw     $t2, 0x0($t2)
/* 099C */ addiu  $a2, $zero, -0x1
/* 09A0 */ lw     $t3, 0x0($t2)
/* 09A4 */ lw     $t9, 0x48($t3)  # gDLL_animseq[17]
/* 09A8 */ jalr   $t9
/* 09AC */ nop
/* 09B0 */ lw     $gp, 0x20($sp)
/* 09B4 */ addiu  $t4, $zero, 0x5
/* 09B8 */ b      .LBF8
/* 09BC */ sb     $t4, 0xE($s0)
.L9C0:
/* 09C0 */ lw     $t9, GOT_bitTableSet($gp)
/* 09C4 */ addiu  $a0, $zero, 0x15F
/* 09C8 */ or     $a1, $zero, $zero
/* 09CC */ jalr   $t9
/* 09D0 */ nop
/* 09D4 */ lw     $gp, 0x20($sp)
/* 09D8 */ addiu  $t5, $zero, 0x6
/* 09DC */ sb     $t5, 0xE($s0)
/* 09E0 */ lw     $a0, 0x48($sp)
/* 09E4 */ addiu  $a1, $zero, 0x2
/* 09E8 */ addiu  $a2, $zero, 0x1
/* 09EC */ lw     $t7, 0x68($a0)
/* 09F0 */ lw     $t8, 0x0($t7)
/* 09F4 */ lw     $t9, 0xA0($t8)
/* 09F8 */ jalr   $t9
/* 09FC */ nop
/* 0A00 */ lw     $gp, 0x20($sp)
/* 0A04 */ addiu  $a0, $zero, 0xB
/* 0A08 */ addiu  $a1, $zero, 0x3
/* 0A0C */ lw     $t0, GOT_gDLL_gameplay($gp)
/* 0A10 */ lw     $t0, 0x0($t0)
/* 0A14 */ lw     $t1, 0x0($t0)
/* 0A18 */ lw     $t9, 0x44($t1)  # gDLL_gameplay[16]
/* 0A1C */ jalr   $t9
/* 0A20 */ nop
/* 0A24 */ b      .LBF8
/* 0A28 */ lw     $gp, 0x20($sp)
.LA2C:
/* 0A2C */ lw     $t9, GOT_bitTableGet($gp)
/* 0A30 */ addiu  $a0, $zero, 0xFD
/* 0A34 */ jalr   $t9
/* 0A38 */ nop
/* 0A3C */ bnez   $v0, .LA5C
/* 0A40 */ lw     $gp, 0x20($sp)
/* 0A44 */ lw     $t9, GOT_bitTableSet($gp)
/* 0A48 */ addiu  $a0, $zero, 0xFD
/* 0A4C */ addiu  $a1, $zero, 0x1
/* 0A50 */ jalr   $t9
/* 0A54 */ nop
/* 0A58 */ lw     $gp, 0x20($sp)
.LA5C:
/* 0A5C */ lw     $t9, GOT_bitTableSet($gp)
/* 0A60 */ addiu  $a0, $zero, 0x127
/* 0A64 */ or     $a1, $zero, $zero
/* 0A68 */ jalr   $t9
/* 0A6C */ nop
/* 0A70 */ lw     $gp, 0x20($sp)
/* 0A74 */ addiu  $a0, $zero, 0x16A
/* 0A78 */ or     $a1, $zero, $zero
/* 0A7C */ lw     $t9, GOT_bitTableSet($gp)
/* 0A80 */ jalr   $t9
/* 0A84 */ nop
/* 0A88 */ lw     $gp, 0x20($sp)
/* 0A8C */ addiu  $a0, $zero, 0x16B
/* 0A90 */ or     $a1, $zero, $zero
/* 0A94 */ lw     $t9, GOT_bitTableSet($gp)
/* 0A98 */ jalr   $t9
/* 0A9C */ nop
/* 0AA0 */ lw     $gp, 0x20($sp)
/* 0AA4 */ addiu  $a0, $zero, 0x16C
/* 0AA8 */ or     $a1, $zero, $zero
/* 0AAC */ lw     $t9, GOT_bitTableSet($gp)
/* 0AB0 */ jalr   $t9
/* 0AB4 */ nop
/* 0AB8 */ lw     $gp, 0x20($sp)
/* 0ABC */ addiu  $a0, $zero, 0x129
/* 0AC0 */ or     $a1, $zero, $zero
/* 0AC4 */ lw     $t9, GOT_bitTableSet($gp)
/* 0AC8 */ jalr   $t9
/* 0ACC */ nop
/* 0AD0 */ lw     $gp, 0x20($sp)
/* 0AD4 */ addiu  $t2, $zero, 0x7
/* 0AD8 */ b      .LBF8
/* 0ADC */ sb     $t2, 0xE($s0)
.LAE0:
/* 0AE0 */ addiu  $t3, $zero, 0x190
/* 0AE4 */ sb     $zero, 0xE($s0)
/* 0AE8 */ sb     $zero, 0xF($s0)
/* 0AEC */ sh     $t3, 0x2($s0)
/* 0AF0 */ lw     $t9, GOT_bitTableSet($gp)
/* 0AF4 */ addiu  $a0, $zero, 0x129
/* 0AF8 */ addiu  $a1, $zero, 0x1
/* 0AFC */ jalr   $t9
/* 0B00 */ nop
/* 0B04 */ lw     $gp, 0x20($sp)
/* 0B08 */ addiu  $a0, $zero, 0x15F
/* 0B0C */ or     $a1, $zero, $zero
/* 0B10 */ lw     $t9, GOT_bitTableSet($gp)
/* 0B14 */ jalr   $t9
/* 0B18 */ nop
/* 0B1C */ lw     $gp, 0x20($sp)
/* 0B20 */ addiu  $a0, $zero, 0x126
/* 0B24 */ addiu  $a1, $zero, 0x1
/* 0B28 */ lw     $t9, GOT_bitTableSet($gp)
/* 0B2C */ jalr   $t9
/* 0B30 */ nop
/* 0B34 */ lw     $gp, 0x20($sp)
/* 0B38 */ addiu  $a0, $zero, 0x127
/* 0B3C */ addiu  $a1, $zero, 0x1
/* 0B40 */ lw     $t9, GOT_bitTableSet($gp)
/* 0B44 */ jalr   $t9
/* 0B48 */ nop
/* 0B4C */ lw     $gp, 0x20($sp)
/* 0B50 */ addiu  $a0, $zero, 0x16A
/* 0B54 */ or     $a1, $zero, $zero
/* 0B58 */ lw     $t9, GOT_bitTableSet($gp)
/* 0B5C */ jalr   $t9
/* 0B60 */ nop
/* 0B64 */ lw     $gp, 0x20($sp)
/* 0B68 */ addiu  $a0, $zero, 0x16B
/* 0B6C */ or     $a1, $zero, $zero
/* 0B70 */ lw     $t9, GOT_bitTableSet($gp)
/* 0B74 */ jalr   $t9
/* 0B78 */ nop
/* 0B7C */ lw     $gp, 0x20($sp)
/* 0B80 */ addiu  $a0, $zero, 0x16C
/* 0B84 */ or     $a1, $zero, $zero
/* 0B88 */ lw     $t9, GOT_bitTableSet($gp)
/* 0B8C */ jalr   $t9
/* 0B90 */ nop
/* 0B94 */ lw     $gp, 0x20($sp)
/* 0B98 */ addiu  $a0, $zero, 0x1012
/* 0B9C */ addiu  $a1, $zero, 0x1
/* 0BA0 */ lw     $t9, GOT_dllLoad($gp)
/* 0BA4 */ jalr   $t9
/* 0BA8 */ nop
/* 0BAC */ addiu  $t4, $zero, -0x1
/* 0BB0 */ sw     $v0, 0x44($sp)
/* 0BB4 */ sw     $t4, 0x10($sp)
/* 0BB8 */ sw     $zero, 0x14($sp)
/* 0BBC */ lw     $t5, 0x0($v0)
/* 0BC0 */ lw     $gp, 0x20($sp)
/* 0BC4 */ lw     $a0, 0x50($sp)
/* 0BC8 */ lw     $t9, 0x4($t5)
/* 0BCC */ addiu  $a1, $zero, 0x3
/* 0BD0 */ or     $a2, $zero, $zero
/* 0BD4 */ jalr   $t9
/* 0BD8 */ addiu  $a3, $zero, 0x402
/* 0BDC */ lw     $gp, 0x20($sp)
/* 0BE0 */ sh     $v0, 0xC($s0)
/* 0BE4 */ lw     $a0, 0x44($sp)
/* 0BE8 */ lw     $t9, GOT_dllFree($gp)
/* 0BEC */ jalr   $t9
/* 0BF0 */ nop
/* 0BF4 */ lw     $gp, 0x20($sp)
.LBF8:
/* 0BF8 */ lw     $ra, 0x24($sp)
.LBFC:
/* 0BFC */ lw     $s0, 0x1C($sp)
/* 0C00 */ addiu  $sp, $sp, 0x50
/* 0C04 */ jr     $ra
/* 0C08 */ nop

# export 2
glabel DBSH_Shrine_update
/* 0C0C */ sw     $a0, 0x0($sp)
/* 0C10 */ jr     $ra
/* 0C14 */ nop

# export 3
glabel DBSH_Shrine_print
/* 0C18 */ lui    $gp, 0x0
/* 0C1C */ ori    $gp, $gp, 0x0
/* 0C20 */ nop
/* 0C24 */ addiu  $sp, $sp, -0x28
/* 0C28 */ sw     $ra, 0x24($sp)
/* 0C2C */ sw     $gp, 0x20($sp)
/* 0C30 */ lw     $t9, GOT_objDrawModel($gp)
/* 0C34 */ lw     $t6, 0x38($sp)
/* 0C38 */ lui    $at, 0x3F80
/* 0C3C */ mtc1   $at, $f18
/* 0C40 */ sw     $t6, 0x10($sp)
/* 0C44 */ jalr   $t9
/* 0C48 */ swc1   $f18, 0x14($sp)
/* 0C4C */ lw     $gp, 0x20($sp)
/* 0C50 */ lw     $ra, 0x24($sp)
/* 0C54 */ addiu  $sp, $sp, 0x28
/* 0C58 */ jr     $ra
/* 0C5C */ nop

# export 4
glabel DBSH_Shrine_free
/* 0C60 */ lui    $gp, 0x0
/* 0C64 */ ori    $gp, $gp, 0x0
/* 0C68 */ nop
/* 0C6C */ addiu  $sp, $sp, -0x20
/* 0C70 */ sw     $ra, 0x1C($sp)
/* 0C74 */ sw     $gp, 0x18($sp)
/* 0C78 */ sw     $a0, 0x20($sp)
/* 0C7C */ sw     $a1, 0x24($sp)
/* 0C80 */ lw     $t6, GOT_gDLL_amseq($gp)
/* 0C84 */ addiu  $a0, $zero, 0x3
/* 0C88 */ or     $a1, $zero, $zero
/* 0C8C */ lw     $t6, 0x0($t6)
/* 0C90 */ lw     $t7, 0x0($t6)
/* 0C94 */ lw     $t9, 0x38($t7)  # gDLL_amseq[13]
/* 0C98 */ jalr   $t9
/* 0C9C */ nop
/* 0CA0 */ lw     $gp, 0x18($sp)
/* 0CA4 */ addiu  $a0, $zero, 0x2
/* 0CA8 */ or     $a1, $zero, $zero
/* 0CAC */ lw     $t8, GOT_gDLL_amseq($gp)
/* 0CB0 */ lw     $t8, 0x0($t8)
/* 0CB4 */ lw     $t0, 0x0($t8)
/* 0CB8 */ lw     $t9, 0x38($t0)  # gDLL_amseq[13]
/* 0CBC */ jalr   $t9
/* 0CC0 */ nop
/* 0CC4 */ lw     $gp, 0x18($sp)
/* 0CC8 */ lw     $a0, 0x20($sp)
/* 0CCC */ lw     $t1, GOT_gDLL_modgfx($gp)
/* 0CD0 */ lw     $t1, 0x0($t1)
/* 0CD4 */ lw     $t2, 0x0($t1)
/* 0CD8 */ lw     $t9, 0x18($t2)  # gDLL_modgfx[5]
/* 0CDC */ jalr   $t9
/* 0CE0 */ nop
/* 0CE4 */ lw     $gp, 0x18($sp)
/* 0CE8 */ lw     $ra, 0x1C($sp)
/* 0CEC */ addiu  $sp, $sp, 0x20
/* 0CF0 */ jr     $ra
/* 0CF4 */ nop

# export 5
glabel DBSH_Shrine_getModelFlags
/* 0CF8 */ sw     $a0, 0x0($sp)
/* 0CFC */ or     $v0, $zero, $zero
/* 0D00 */ jr     $ra
/* 0D04 */ nop

# export 6
glabel DBSH_Shrine_getStateSize
/* 0D08 */ sw     $a0, 0x0($sp)
/* 0D0C */ sw     $a1, 0x4($sp)
/* 0D10 */ addiu  $v0, $zero, 0x14
/* 0D14 */ jr     $ra
/* 0D18 */ nop

# Sequence events: sky, music, camera, bits and the next state.
glabel DBSH_Shrine_seqCallback
/* 0D1C */ lui    $gp, 0x0
/* 0D20 */ ori    $gp, $gp, 0x0
/* 0D24 */ nop
/* 0D28 */ addiu  $sp, $sp, -0x40
/* 0D2C */ sw     $s6, 0x34($sp)
/* 0D30 */ sw     $s1, 0x20($sp)
/* 0D34 */ or     $s1, $a0, $zero
/* 0D38 */ or     $s6, $a2, $zero
/* 0D3C */ sw     $ra, 0x3C($sp)
/* 0D40 */ sw     $gp, 0x38($sp)
/* 0D44 */ sw     $s5, 0x30($sp)
/* 0D48 */ sw     $s4, 0x2C($sp)
/* 0D4C */ sw     $s3, 0x28($sp)
/* 0D50 */ sw     $s2, 0x24($sp)
/* 0D54 */ sw     $s0, 0x1C($sp)
/* 0D58 */ sw     $a1, 0x44($sp)
/* 0D5C */ sw     $a3, 0x4C($sp)
/* 0D60 */ lw     $s0, 0xB8($s1)
/* 0D64 */ addiu  $t6, $zero, -0x1
/* 0D68 */ sh     $t6, 0x7A($s6)
/* 0D6C */ sb     $zero, 0x62($s6)
/* 0D70 */ lh     $v0, 0xA($s0)
/* 0D74 */ beql   $v0, $zero, .LDF8
/* 0D78 */ lbu    $t3, 0x98($s6)
/* 0D7C */ lh     $t7, 0x8($s0)
/* 0D80 */ addu   $t8, $t7, $v0
/* 0D84 */ sh     $t8, 0x8($s0)
/* 0D88 */ lh     $v1, 0x8($s0)
/* 0D8C */ slti   $at, $v1, 0x2
/* 0D90 */ beql   $at, $zero, .LDB4
/* 0D94 */ slti   $at, $v1, 0x46
/* 0D98 */ bgtz   $v0, .LDB0
/* 0D9C */ addiu  $t9, $zero, 0x1
/* 0DA0 */ sh     $t9, 0x8($s0)
/* 0DA4 */ lh     $v1, 0x8($s0)
/* 0DA8 */ b      .LDD0
/* 0DAC */ sh     $zero, 0xA($s0)
.LDB0:
/* 0DB0 */ slti   $at, $v1, 0x46
.LDB4:
/* 0DB4 */ bnez   $at, .LDD0
/* 0DB8 */ nop
/* 0DBC */ bltz   $v0, .LDD0
/* 0DC0 */ addiu  $t0, $zero, 0x46
/* 0DC4 */ sh     $t0, 0x8($s0)
/* 0DC8 */ lh     $v1, 0x8($s0)
/* 0DCC */ sh     $zero, 0xA($s0)
.LDD0:
/* 0DD0 */ lw     $t1, GOT_gDLL_amseq($gp)
/* 0DD4 */ addiu  $a0, $zero, 0x3
/* 0DD8 */ andi   $a1, $v1, 0xFF
/* 0DDC */ lw     $t1, 0x0($t1)
/* 0DE0 */ lw     $t2, 0x0($t1)
/* 0DE4 */ lw     $t9, 0x38($t2)  # gDLL_amseq[13]
/* 0DE8 */ jalr   $t9
/* 0DEC */ nop
/* 0DF0 */ lw     $gp, 0x38($sp)
/* 0DF4 */ lbu    $t3, 0x98($s6)
.LDF8:
/* 0DF8 */ or     $s3, $zero, $zero
/* 0DFC */ blezl  $t3, .L1078
/* 0E00 */ or     $v0, $zero, $zero
/* 0E04 */ lw     $s5, GOT_data($gp)
/* 0E08 */ or     $s2, $s6, $zero
/* 0E0C */ addiu  $s4, $zero, -0x3
/* 0E10 */ addiu  $s5, $s5, %lo(data_0)
/* 0E14 */ lbu    $v0, 0x8E($s2)
.LE18:
/* 0E18 */ beqz   $v0, .L1058
/* 0E1C */ addiu  $t4, $v0, -0x1
/* 0E20 */ sltiu  $at, $t4, 0xE
/* 0E24 */ beql   $at, $zero, .L105C
/* 0E28 */ sb     $zero, 0x8E($s2)
/* 0E2C */ lw     $at, GOT_ro($gp)
/* 0E30 */ sll    $t4, $t4, 2
/* 0E34 */ addu   $at, $at, $t4
/* 0E38 */ lw     $t4, %lo(jtbl_24)($at)
/* 0E3C */ addu   $t4, $t4, $gp
/* 0E40 */ jr     $t4
/* 0E44 */ nop
.LE48:
/* 0E48 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0E4C */ or     $a0, $s1, $zero
/* 0E50 */ or     $a1, $s1, $zero
/* 0E54 */ addiu  $a2, $zero, 0xD5
/* 0E58 */ jalr   $t9
/* 0E5C */ or     $a3, $zero, $zero
/* 0E60 */ b      .L1058
/* 0E64 */ lw     $gp, 0x38($sp)
.LE68:
/* 0E68 */ lw     $v0, GOT_D_80092A7C($gp)
/* 0E6C */ addiu  $at, $zero, -0x1
/* 0E70 */ or     $a1, $s1, $zero
/* 0E74 */ lw     $v0, 0x0($v0)
/* 0E78 */ or     $a0, $s1, $zero
/* 0E7C */ bne    $v0, $at, .LEA0
/* 0E80 */ nop
/* 0E84 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0E88 */ or     $a0, $s1, $zero
/* 0E8C */ addiu  $a2, $zero, 0x14
/* 0E90 */ jalr   $t9
/* 0E94 */ or     $a3, $zero, $zero
/* 0E98 */ b      .L1058
/* 0E9C */ lw     $gp, 0x38($sp)
.LEA0:
/* 0EA0 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0EA4 */ or     $a1, $s1, $zero
/* 0EA8 */ andi   $a2, $v0, 0xFFFF
/* 0EAC */ jalr   $t9
/* 0EB0 */ or     $a3, $zero, $zero
/* 0EB4 */ b      .L1058
/* 0EB8 */ lw     $gp, 0x38($sp)
.LEBC:
/* 0EBC */ addiu  $t5, $zero, 0x1
/* 0EC0 */ b      .L1058
/* 0EC4 */ sb     $t5, 0xF($s0)
.LEC8:
/* 0EC8 */ addiu  $t6, $zero, 0x2
/* 0ECC */ sb     $t6, 0xF($s0)
/* 0ED0 */ lw     $t9, GOT_bitTableSet($gp)
/* 0ED4 */ addiu  $a0, $zero, 0x129
/* 0ED8 */ addiu  $a1, $zero, 0x1
/* 0EDC */ jalr   $t9
/* 0EE0 */ nop
/* 0EE4 */ lw     $gp, 0x38($sp)
/* 0EE8 */ addiu  $a0, $zero, 0x15F
/* 0EEC */ or     $a1, $zero, $zero
/* 0EF0 */ lw     $t9, GOT_bitTableSet($gp)
/* 0EF4 */ jalr   $t9
/* 0EF8 */ nop
/* 0EFC */ lw     $gp, 0x38($sp)
/* 0F00 */ addiu  $a0, $zero, 0x126
/* 0F04 */ addiu  $a1, $zero, 0x1
/* 0F08 */ lw     $t9, GOT_bitTableSet($gp)
/* 0F0C */ jalr   $t9
/* 0F10 */ nop
/* 0F14 */ lw     $gp, 0x38($sp)
/* 0F18 */ b      .L1058
/* 0F1C */ sh     $s4, 0xA($s0)
.LF20:
/* 0F20 */ addiu  $t7, $zero, 0x3
/* 0F24 */ sb     $t7, 0xF($s0)
/* 0F28 */ sh     $s4, 0xA($s0)
/* 0F2C */ lw     $t9, GOT_bitTableSet($gp)
/* 0F30 */ addiu  $a0, $zero, 0x129
/* 0F34 */ addiu  $a1, $zero, 0x1
/* 0F38 */ jalr   $t9
/* 0F3C */ nop
/* 0F40 */ b      .L1058
/* 0F44 */ lw     $gp, 0x38($sp)
.LF48:
/* 0F48 */ lw     $t9, GOT_bitTableSet($gp)
/* 0F4C */ addiu  $a0, $zero, 0x15F
/* 0F50 */ addiu  $a1, $zero, 0x1
/* 0F54 */ jalr   $t9
/* 0F58 */ nop
/* 0F5C */ b      .L1058
/* 0F60 */ lw     $gp, 0x38($sp)
.LF64:
/* 0F64 */ lw     $t9, GOT_bitTableSet($gp)
/* 0F68 */ addiu  $a0, $zero, 0x15F
/* 0F6C */ or     $a1, $zero, $zero
/* 0F70 */ jalr   $t9
/* 0F74 */ nop
/* 0F78 */ lw     $gp, 0x38($sp)
/* 0F7C */ b      .L1058
/* 0F80 */ sh     $s4, 0xA($s0)
.LF84:
/* 0F84 */ lw     $t9, GOT_bitTableSet($gp)
/* 0F88 */ addiu  $a0, $zero, 0x128
/* 0F8C */ addiu  $a1, $zero, 0x1
/* 0F90 */ jalr   $t9
/* 0F94 */ nop
/* 0F98 */ lw     $t8, 0x0($s5)
/* 0F9C */ lw     $gp, 0x38($sp)
/* 0FA0 */ bnel   $t8, $zero, .L105C
/* 0FA4 */ sb     $zero, 0x8E($s2)
/* 0FA8 */ lw     $t9, GOT_blockTexFind($gp)
/* 0FAC */ addiu  $a0, $zero, 0x1
/* 0FB0 */ jalr   $t9
/* 0FB4 */ nop
/* 0FB8 */ lw     $gp, 0x38($sp)
/* 0FBC */ b      .L1058
/* 0FC0 */ sw     $v0, 0x0($s5)
.LFC4:
/* 0FC4 */ lw     $t9, GOT_bitTableSet($gp)
/* 0FC8 */ addiu  $a0, $zero, 0x127
/* 0FCC */ addiu  $a1, $zero, 0x1
/* 0FD0 */ jalr   $t9
/* 0FD4 */ nop
/* 0FD8 */ b      .L1058
/* 0FDC */ lw     $gp, 0x38($sp)
.LFE0:
/* 0FE0 */ lw     $t9, GOT_gDLL_amseq($gp)
/* 0FE4 */ addiu  $t0, $zero, 0x50
/* 0FE8 */ sh     $t0, 0x8($s0)
/* 0FEC */ lw     $t9, 0x0($t9)
/* 0FF0 */ lbu    $a3, 0x9($s0)
/* 0FF4 */ sw     $zero, 0x10($sp)
/* 0FF8 */ lw     $t3, 0x0($t9)
/* 0FFC */ sll    $t1, $a3, 16
/* 1000 */ sra    $a3, $t1, 16
/* 1004 */ lw     $t9, 0x18($t3)  # gDLL_amseq[5]
/* 1008 */ addiu  $a0, $zero, 0x3
/* 100C */ addiu  $a1, $zero, 0x2E
/* 1010 */ jalr   $t9
/* 1014 */ addiu  $a2, $zero, 0x50
/* 1018 */ b      .L1058
/* 101C */ lw     $gp, 0x38($sp)
.L1020:
/* 1020 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 1024 */ addiu  $a0, $zero, 0x59
/* 1028 */ addiu  $a1, $zero, 0x1
/* 102C */ lw     $t4, 0x0($t4)
/* 1030 */ or     $a2, $zero, $zero
/* 1034 */ addiu  $a3, $zero, 0x50
/* 1038 */ lw     $t5, 0x0($t4)
/* 103C */ lw     $t9, 0x50($t5)  # gDLL_animseq[19]
/* 1040 */ jalr   $t9
/* 1044 */ nop
/* 1048 */ b      .L1058
/* 104C */ lw     $gp, 0x38($sp)
.L1050:
/* 1050 */ addiu  $t6, $zero, 0x64
/* 1054 */ sh     $t6, 0x8($s0)
.L1058:
/* 1058 */ sb     $zero, 0x8E($s2)
.L105C:
/* 105C */ lbu    $t7, 0x98($s6)
/* 1060 */ addiu  $s3, $s3, 0x1
/* 1064 */ addiu  $s2, $s2, 0x1
/* 1068 */ slt    $at, $s3, $t7
/* 106C */ bnel   $at, $zero, .LE18
/* 1070 */ lbu    $v0, 0x8E($s2)
/* 1074 */ or     $v0, $zero, $zero
.L1078:
/* 1078 */ lw     $ra, 0x3C($sp)
/* 107C */ lw     $s0, 0x1C($sp)
/* 1080 */ lw     $s1, 0x20($sp)
/* 1084 */ lw     $s2, 0x24($sp)
/* 1088 */ lw     $s3, 0x28($sp)
/* 108C */ lw     $s4, 0x2C($sp)
/* 1090 */ lw     $s5, 0x30($sp)
/* 1094 */ lw     $s6, 0x34($sp)
/* 1098 */ jr     $ra
/* 109C */ addiu  $sp, $sp, 0x40

# Messages 0x30005 and 0x30006 within 200 units set field 0x06 to -3 or 16.
glabel DBSH_Shrine_handleMessages
/* 10A0 */ lui    $gp, 0x0
/* 10A4 */ ori    $gp, $gp, 0x0
/* 10A8 */ nop
/* 10AC */ addiu  $sp, $sp, -0x60
/* 10B0 */ sw     $fp, 0x40($sp)
/* 10B4 */ sw     $s7, 0x38($sp)
/* 10B8 */ sw     $s6, 0x34($sp)
/* 10BC */ sw     $s0, 0x1C($sp)
/* 10C0 */ or     $s0, $a0, $zero
/* 10C4 */ addiu  $s6, $sp, 0x58
/* 10C8 */ addiu  $s7, $sp, 0x5C
/* 10CC */ addiu  $fp, $sp, 0x54
/* 10D0 */ sw     $ra, 0x44($sp)
/* 10D4 */ sw     $gp, 0x3C($sp)
/* 10D8 */ sw     $s5, 0x30($sp)
/* 10DC */ sw     $s4, 0x2C($sp)
/* 10E0 */ sw     $s3, 0x28($sp)
/* 10E4 */ sw     $s2, 0x24($sp)
/* 10E8 */ sw     $s1, 0x20($sp)
/* 10EC */ sdc1   $f20, 0x10($sp)
/* 10F0 */ lw     $t9, GOT_objPopMessage($gp)
/* 10F4 */ lw     $s1, 0xB8($s0)
/* 10F8 */ sw     $zero, 0x54($sp)
/* 10FC */ or     $a0, $s0, $zero
/* 1100 */ or     $a1, $s6, $zero
/* 1104 */ or     $a2, $s7, $zero
/* 1108 */ jalr   $t9
/* 110C */ or     $a3, $fp, $zero
/* 1110 */ beqz   $v0, .L11C8
/* 1114 */ lw     $gp, 0x3C($sp)
/* 1118 */ lui    $at, 0x4348
/* 111C */ lui    $s3, 0x3
/* 1120 */ lui    $s2, 0x3
/* 1124 */ mtc1   $at, $f20
/* 1128 */ ori    $s2, $s2, 0x5
/* 112C */ ori    $s3, $s3, 0x6
/* 1130 */ addiu  $s5, $zero, -0x3
/* 1134 */ addiu  $s4, $zero, 0x10
.L1138:
/* 1138 */ lw     $v0, 0x58($sp)
/* 113C */ beq    $v0, $s2, .L1154
/* 1140 */ nop
/* 1144 */ beq    $v0, $s3, .L1180
/* 1148 */ nop
/* 114C */ b      .L11A8
/* 1150 */ nop
.L1154:
/* 1154 */ lw     $t9, GOT_vec3fDistance($gp)
/* 1158 */ lw     $a1, 0x5C($sp)
/* 115C */ addiu  $a0, $s0, 0x18
/* 1160 */ jalr   $t9
/* 1164 */ addiu  $a1, $a1, 0x18
/* 1168 */ c.lt.s $f0, $f20
/* 116C */ lw     $gp, 0x3C($sp)
/* 1170 */ bc1f   .L11A8
/* 1174 */ nop
/* 1178 */ b      .L11A8
/* 117C */ sh     $s5, 0x6($s1)
.L1180:
/* 1180 */ lw     $t9, GOT_vec3fDistance($gp)
/* 1184 */ lw     $a1, 0x5C($sp)
/* 1188 */ addiu  $a0, $s0, 0x18
/* 118C */ jalr   $t9
/* 1190 */ addiu  $a1, $a1, 0x18
/* 1194 */ c.lt.s $f0, $f20
/* 1198 */ lw     $gp, 0x3C($sp)
/* 119C */ bc1f   .L11A8
/* 11A0 */ nop
/* 11A4 */ sh     $s4, 0x6($s1)
.L11A8:
/* 11A8 */ lw     $t9, GOT_objPopMessage($gp)
/* 11AC */ or     $a0, $s0, $zero
/* 11B0 */ or     $a1, $s6, $zero
/* 11B4 */ or     $a2, $s7, $zero
/* 11B8 */ jalr   $t9
/* 11BC */ or     $a3, $fp, $zero
/* 11C0 */ bnez   $v0, .L1138
/* 11C4 */ lw     $gp, 0x3C($sp)
.L11C8:
/* 11C8 */ lw     $ra, 0x44($sp)
/* 11CC */ ldc1   $f20, 0x10($sp)
/* 11D0 */ lw     $s0, 0x1C($sp)
/* 11D4 */ lw     $s1, 0x20($sp)
/* 11D8 */ lw     $s2, 0x24($sp)
/* 11DC */ lw     $s3, 0x28($sp)
/* 11E0 */ lw     $s4, 0x2C($sp)
/* 11E4 */ lw     $s5, 0x30($sp)
/* 11E8 */ lw     $s6, 0x34($sp)
/* 11EC */ lw     $s7, 0x38($sp)
/* 11F0 */ lw     $fp, 0x40($sp)
/* 11F4 */ jr     $ra
/* 11F8 */ addiu  $sp, $sp, 0x60
/* 11FC */ nop

dll_rodata
jtbl_0:
    .gpword .L5E4
    .gpword .L7B0
    .gpword .L7E8
    .gpword .LBF8
    .gpword .L8A8
    .gpword .L9C0
    .gpword .LA2C
    .gpword .LBF8
    .gpword .LAE0
jtbl_24:
    .gpword .LE48
    .gpword .LE68
    .gpword .LEBC
    .gpword .LEC8
    .gpword .LF20
    .gpword .L1058
    .gpword .LF48
    .gpword .LF64
    .gpword .LFC4
    .gpword .LF84
    .gpword .LFE0
    .gpword .L1058
    .gpword .L1020
    .gpword .L1050
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
