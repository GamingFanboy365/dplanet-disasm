# DLL 469 (id 0x8104): ECSH_Shrine (objects: ECSH_Shrine)
# text 0x1A40, rodata 0x90, data 0x50, bss 0x0
.include "dll.inc"

dll_header 12, 1, 1
dll_ctor   ECSH_Shrine_ctor
dll_dtor   ECSH_Shrine_dtor
dll_export ECSH_Shrine_setup  # 0
dll_export ECSH_Shrine_control  # 1
dll_export ECSH_Shrine_update  # 2
dll_export ECSH_Shrine_print  # 3
dll_export ECSH_Shrine_free  # 4
dll_export ECSH_Shrine_getModelFlags  # 5
dll_export ECSH_Shrine_getStateSize  # 6
dll_export ECSH_Shrine_getStage  # 7
dll_export ECSH_Shrine_getCupPos  # 8
dll_export ECSH_Shrine_getCupState  # 9
dll_export ECSH_Shrine_setCupPos  # 10
dll_export ECSH_Shrine_chooseCup  # 11
dll_header_end

dll_got
got_import objAllocMessages, 0x10
got_import bitTableSet, 0x14
got_import gDLL_amseq, 0x18
got_import dllLoad, 0x1C
got_import dllFree, 0x20
got_import objAddToGroup, 0x24
got_import objGetPlayer, 0x28
got_import D_8008C950, 0x2C
got_import objFindNearestInGroup, 0x30
got_import vec3fDistance, 0x34
got_import gDLL_animseq, 0x38
got_import gDLL_modgfx, 0x3C
got_import gDLL_amsfx, 0x40
got_import mathRnd, 0x44
got_import gDLL_gameplay, 0x48
got_import bitTableGet, 0x4C
got_import objDrawModel, 0x50
got_import objRemoveFromGroup, 0x54
got_import envFxActionStart, 0x58
got_import D_80092A7C, 0x5C
got_import blockTexFind, 0x60
got_import objPopMessage, 0x64
dll_gp_relocs
    .word ECSH_Shrine_setup
    .word ECSH_Shrine_control
    .word ECSH_Shrine_print
    .word ECSH_Shrine_free
    .word ECSH_Shrine_getStage
    .word ECSH_Shrine_getCupPos
    .word ECSH_Shrine_getCupState
    .word ECSH_Shrine_setCupPos
    .word ECSH_Shrine_chooseCup
    .word ECSH_Shrine_seqCallback
    .word ECSH_Shrine_handleMessages
dll_data_relocs
dll_got_end

dll_text

glabel ECSH_Shrine_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel ECSH_Shrine_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel ECSH_Shrine_setup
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
/* 0054 */ addiu  $t8, $zero, -0x1
/* 0058 */ blez   $v0, .L64
/* 005C */ sra    $t7, $v0, 8
/* 0060 */ sh     $t7, 0x0($s0)
.L64:
/* 0064 */ lw     $t9, GOT_text($gp)
/* 0068 */ sb     $zero, 0x1B($s0)
/* 006C */ sb     $zero, 0x1C($s0)
/* 0070 */ sh     $zero, 0x2($s0)
/* 0074 */ sh     $zero, 0x4($s0)
/* 0078 */ sh     $zero, 0x10($s0)
/* 007C */ sh     $zero, 0x12($s0)
/* 0080 */ sh     $zero, 0x16($s0)
/* 0084 */ sh     $t8, 0x18($s0)
/* 0088 */ sb     $zero, 0x1A($s0)
/* 008C */ addiu  $t9, $t9, %lo(ECSH_Shrine_seqCallback)
/* 0090 */ sw     $t9, 0xBC($s1)
/* 0094 */ lw     $t9, GOT_objAllocMessages($gp)
/* 0098 */ or     $a0, $s1, $zero
/* 009C */ addiu  $a1, $zero, 0x4
/* 00A0 */ jalr   $t9
/* 00A4 */ nop
/* 00A8 */ lw     $gp, 0x28($sp)
/* 00AC */ addiu  $a0, $zero, 0x129
/* 00B0 */ addiu  $a1, $zero, 0x1
/* 00B4 */ lw     $t9, GOT_bitTableSet($gp)
/* 00B8 */ jalr   $t9
/* 00BC */ nop
/* 00C0 */ lw     $gp, 0x28($sp)
/* 00C4 */ addiu  $a0, $zero, 0x143
/* 00C8 */ or     $a1, $zero, $zero
/* 00CC */ lw     $t9, GOT_bitTableSet($gp)
/* 00D0 */ jalr   $t9
/* 00D4 */ nop
/* 00D8 */ lw     $gp, 0x28($sp)
/* 00DC */ addiu  $a0, $zero, 0x126
/* 00E0 */ addiu  $a1, $zero, 0x1
/* 00E4 */ lw     $t9, GOT_bitTableSet($gp)
/* 00E8 */ jalr   $t9
/* 00EC */ nop
/* 00F0 */ lw     $gp, 0x28($sp)
/* 00F4 */ addiu  $a0, $zero, 0x127
/* 00F8 */ addiu  $a1, $zero, 0x1
/* 00FC */ lw     $t9, GOT_bitTableSet($gp)
/* 0100 */ jalr   $t9
/* 0104 */ nop
/* 0108 */ lw     $gp, 0x28($sp)
/* 010C */ addiu  $a0, $zero, 0x12D
/* 0110 */ or     $a1, $zero, $zero
/* 0114 */ lw     $t9, GOT_bitTableSet($gp)
/* 0118 */ jalr   $t9
/* 011C */ nop
/* 0120 */ lw     $gp, 0x28($sp)
/* 0124 */ addiu  $t0, $zero, 0xC
/* 0128 */ addiu  $t1, $zero, 0x1E
/* 012C */ lw     $t3, GOT_gDLL_amseq($gp)
/* 0130 */ addiu  $t2, $zero, 0xC8
/* 0134 */ sh     $t0, 0x6($s0)
/* 0138 */ sh     $t1, 0xA($s0)
/* 013C */ sh     $t2, 0x2($s0)
/* 0140 */ lw     $t3, 0x0($t3)
/* 0144 */ sw     $zero, 0x10($sp)
/* 0148 */ addiu  $a0, $zero, 0x2
/* 014C */ lw     $t4, 0x0($t3)
/* 0150 */ addiu  $a1, $zero, 0x2B
/* 0154 */ addiu  $a2, $zero, 0x50
/* 0158 */ lw     $t9, 0x18($t4)  # gDLL_amseq[5]
/* 015C */ addiu  $a3, $zero, 0x1
/* 0160 */ jalr   $t9
/* 0164 */ nop
/* 0168 */ lw     $gp, 0x28($sp)
/* 016C */ sh     $zero, 0x8($s0)
/* 0170 */ sh     $zero, 0xC($s0)
/* 0174 */ sb     $zero, 0x1D($s0)
/* 0178 */ lw     $t9, GOT_dllLoad($gp)
/* 017C */ addiu  $a0, $zero, 0x1012
/* 0180 */ addiu  $a1, $zero, 0x1
/* 0184 */ jalr   $t9
/* 0188 */ nop
/* 018C */ addiu  $t5, $zero, -0x1
/* 0190 */ sw     $v0, 0x30($sp)
/* 0194 */ sw     $t5, 0x10($sp)
/* 0198 */ sw     $zero, 0x14($sp)
/* 019C */ lw     $t6, 0x0($v0)
/* 01A0 */ lw     $gp, 0x28($sp)
/* 01A4 */ or     $a0, $s1, $zero
/* 01A8 */ lw     $t9, 0x4($t6)
/* 01AC */ addiu  $a1, $zero, 0x2
/* 01B0 */ or     $a2, $zero, $zero
/* 01B4 */ jalr   $t9
/* 01B8 */ addiu  $a3, $zero, 0x402
/* 01BC */ lw     $gp, 0x28($sp)
/* 01C0 */ sh     $v0, 0xE($s0)
/* 01C4 */ lw     $a0, 0x30($sp)
/* 01C8 */ lw     $t9, GOT_dllFree($gp)
/* 01CC */ jalr   $t9
/* 01D0 */ nop
/* 01D4 */ lw     $gp, 0x28($sp)
/* 01D8 */ or     $a0, $s1, $zero
/* 01DC */ addiu  $a1, $zero, 0xD
/* 01E0 */ lw     $t9, GOT_objAddToGroup($gp)
/* 01E4 */ lw     $at, GOT_data($gp)
/* 01E8 */ jalr   $t9
/* 01EC */ sw     $s1, %lo(data_40)($at)
/* 01F0 */ lw     $gp, 0x28($sp)
/* 01F4 */ lw     $ra, 0x2C($sp)
/* 01F8 */ lw     $s0, 0x20($sp)
/* 01FC */ lw     $s1, 0x24($sp)
/* 0200 */ jr     $ra
/* 0204 */ addiu  $sp, $sp, 0x38

# export 1
glabel ECSH_Shrine_control
/* 0208 */ lui    $gp, 0x0
/* 020C */ ori    $gp, $gp, 0x0
/* 0210 */ nop
/* 0214 */ addiu  $sp, $sp, -0x68
/* 0218 */ sw     $ra, 0x2C($sp)
/* 021C */ sw     $gp, 0x28($sp)
/* 0220 */ sw     $s0, 0x24($sp)
/* 0224 */ sw     $a0, 0x68($sp)
/* 0228 */ lw     $t9, GOT_objGetPlayer($gp)
/* 022C */ lw     $t6, 0x68($sp)
/* 0230 */ jalr   $t9
/* 0234 */ lw     $s0, 0xB8($t6)
/* 0238 */ lw     $gp, 0x28($sp)
/* 023C */ sw     $v0, 0x60($sp)
/* 0240 */ addiu  $t7, $sp, 0x4C
/* 0244 */ lw     $t8, GOT_data($gp)
/* 0248 */ lw     $t9, GOT_text($gp)
/* 024C */ addiu  $t8, $t8, %lo(data_44)
/* 0250 */ lw     $at, 0x0($t8)
/* 0254 */ lw     $t1, 0x4($t8)
/* 0258 */ addiu  $t9, $t9, %lo(ECSH_Shrine_handleMessages)
/* 025C */ sw     $at, 0x0($t7)
/* 0260 */ lui    $at, 0x447A
/* 0264 */ mtc1   $at, $f4
/* 0268 */ sw     $t1, 0x4($t7)
/* 026C */ lw     $a0, 0x68($sp)
/* 0270 */ jalr   $t9
/* 0274 */ swc1   $f4, 0x40($sp)
/* 0278 */ lw     $gp, 0x28($sp)
/* 027C */ addiu  $a0, $zero, 0x127
/* 0280 */ addiu  $a1, $zero, 0x1
/* 0284 */ lw     $t9, GOT_bitTableSet($gp)
/* 0288 */ jalr   $t9
/* 028C */ nop
/* 0290 */ lh     $v1, 0x8($s0)
/* 0294 */ lw     $gp, 0x28($sp)
/* 0298 */ beql   $v1, $zero, .L310
/* 029C */ lh     $v0, 0xC($s0)
/* 02A0 */ lh     $t2, 0x6($s0)
/* 02A4 */ addiu  $t4, $zero, 0xC
/* 02A8 */ addu   $t3, $t2, $v1
/* 02AC */ sh     $t3, 0x6($s0)
/* 02B0 */ lh     $v0, 0x6($s0)
/* 02B4 */ slti   $at, $v0, 0xD
/* 02B8 */ beql   $at, $zero, .L2D4
/* 02BC */ slti   $at, $v0, 0x46
/* 02C0 */ sh     $t4, 0x6($s0)
/* 02C4 */ lh     $v0, 0x6($s0)
/* 02C8 */ b      .L2E8
/* 02CC */ sh     $zero, 0x8($s0)
/* 02D0 */ slti   $at, $v0, 0x46
.L2D4:
/* 02D4 */ bnez   $at, .L2E8
/* 02D8 */ addiu  $t5, $zero, 0x46
/* 02DC */ sh     $t5, 0x6($s0)
/* 02E0 */ lh     $v0, 0x6($s0)
/* 02E4 */ sh     $zero, 0x8($s0)
.L2E8:
/* 02E8 */ lw     $t6, GOT_gDLL_amseq($gp)
/* 02EC */ addiu  $a0, $zero, 0x2
/* 02F0 */ andi   $a1, $v0, 0xFF
/* 02F4 */ lw     $t6, 0x0($t6)
/* 02F8 */ lw     $t0, 0x0($t6)
/* 02FC */ lw     $t9, 0x38($t0)  # gDLL_amseq[13]
/* 0300 */ jalr   $t9
/* 0304 */ nop
/* 0308 */ lw     $gp, 0x28($sp)
/* 030C */ lh     $v0, 0xC($s0)
.L310:
/* 0310 */ beql   $v0, $zero, .L394
/* 0314 */ lh     $v0, 0x2($s0)
/* 0318 */ lh     $t7, 0xA($s0)
/* 031C */ addu   $t8, $t7, $v0
/* 0320 */ sh     $t8, 0xA($s0)
/* 0324 */ lh     $v1, 0xA($s0)
/* 0328 */ slti   $at, $v1, 0x2
/* 032C */ beql   $at, $zero, .L350
/* 0330 */ slti   $at, $v1, 0x46
/* 0334 */ bgtz   $v0, .L34C
/* 0338 */ addiu  $t1, $zero, 0x1
/* 033C */ sh     $t1, 0xA($s0)
/* 0340 */ lh     $v1, 0xA($s0)
/* 0344 */ b      .L36C
/* 0348 */ sh     $zero, 0xC($s0)
.L34C:
/* 034C */ slti   $at, $v1, 0x46
.L350:
/* 0350 */ bnez   $at, .L36C
/* 0354 */ nop
/* 0358 */ bltz   $v0, .L36C
/* 035C */ addiu  $t2, $zero, 0x46
/* 0360 */ sh     $t2, 0xA($s0)
/* 0364 */ lh     $v1, 0xA($s0)
/* 0368 */ sh     $zero, 0xC($s0)
.L36C:
/* 036C */ lw     $t3, GOT_gDLL_amseq($gp)
/* 0370 */ addiu  $a0, $zero, 0x3
/* 0374 */ andi   $a1, $v1, 0xFF
/* 0378 */ lw     $t3, 0x0($t3)
/* 037C */ lw     $t4, 0x0($t3)
/* 0380 */ lw     $t9, 0x38($t4)  # gDLL_amseq[13]
/* 0384 */ jalr   $t9
/* 0388 */ nop
/* 038C */ lw     $gp, 0x28($sp)
/* 0390 */ lh     $v0, 0x2($s0)
.L394:
/* 0394 */ blez   $v0, .L404
/* 0398 */ nop
/* 039C */ lw     $t5, GOT_D_8008C950($gp)
/* 03A0 */ lbu    $t5, 0x0($t5)
/* 03A4 */ subu   $t6, $v0, $t5
/* 03A8 */ sh     $t6, 0x2($s0)
/* 03AC */ lh     $t0, 0x2($s0)
/* 03B0 */ bgtzl  $t0, .L1310
/* 03B4 */ lw     $ra, 0x2C($sp)
/* 03B8 */ lbu    $t7, 0x1D($s0)
/* 03BC */ sh     $zero, 0x2($s0)
/* 03C0 */ bnel   $t7, $zero, .L1310
/* 03C4 */ lw     $ra, 0x2C($sp)
/* 03C8 */ lw     $t8, GOT_gDLL_amseq($gp)
/* 03CC */ lh     $a3, 0xA($s0)
/* 03D0 */ sw     $zero, 0x10($sp)
/* 03D4 */ lw     $t8, 0x0($t8)
/* 03D8 */ addiu  $a0, $zero, 0x3
/* 03DC */ addiu  $a1, $zero, 0x2C
/* 03E0 */ lw     $t1, 0x0($t8)
/* 03E4 */ addiu  $a2, $zero, 0x50
/* 03E8 */ lw     $t9, 0x18($t1)  # gDLL_amseq[5]
/* 03EC */ jalr   $t9
/* 03F0 */ nop
/* 03F4 */ lw     $gp, 0x28($sp)
/* 03F8 */ addiu  $t2, $zero, 0x1
/* 03FC */ b      .L130C
/* 0400 */ sb     $t2, 0x1D($s0)
.L404:
/* 0404 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0408 */ addiu  $a0, $zero, 0x10
/* 040C */ lw     $a1, 0x60($sp)
/* 0410 */ jalr   $t9
/* 0414 */ addiu  $a2, $sp, 0x40
/* 0418 */ beqz   $v0, .L578
/* 041C */ lw     $gp, 0x28($sp)
/* 0420 */ lui    $at, 0x4396
/* 0424 */ mtc1   $at, $f8
/* 0428 */ lwc1   $f6, 0x40($sp)
/* 042C */ lui    $at, 0x42C8
/* 0430 */ c.lt.s $f6, $f8
/* 0434 */ nop
/* 0438 */ bc1fl  .L57C
/* 043C */ lbu    $v0, 0x1B($s0)
/* 0440 */ mtc1   $at, $f14
/* 0444 */ lw     $a2, 0x60($sp)
/* 0448 */ c.lt.s $f14, $f6
/* 044C */ nop
/* 0450 */ bc1fl  .L57C
/* 0454 */ lbu    $v0, 0x1B($s0)
/* 0458 */ lwc1   $f10, 0x14($v0)
/* 045C */ lwc1   $f16, 0x14($a2)
/* 0460 */ mtc1   $zero, $f2
/* 0464 */ sub.s  $f0, $f10, $f16
/* 0468 */ c.le.s $f0, $f2
/* 046C */ nop
/* 0470 */ bc1fl  .L57C
/* 0474 */ lbu    $v0, 0x1B($s0)
/* 0478 */ c.lt.s $f0, $f2
/* 047C */ lui    $at, 0xBF80
/* 0480 */ bc1fl  .L49C
/* 0484 */ lh     $v1, 0xA($s0)
/* 0488 */ mtc1   $at, $f18
/* 048C */ nop
/* 0490 */ mul.s  $f0, $f0, $f18
/* 0494 */ nop
/* 0498 */ lh     $v1, 0xA($s0)
.L49C:
/* 049C */ addiu  $v0, $zero, 0x1E
/* 04A0 */ lui    $at, 0x4348
/* 04A4 */ beq    $v0, $v1, .L4B4
/* 04A8 */ sub.s  $f2, $f0, $f14
/* 04AC */ sh     $v0, 0xA($s0)
/* 04B0 */ lh     $v1, 0xA($s0)
.L4B4:
/* 04B4 */ mtc1   $at, $f12
/* 04B8 */ mtc1   $v1, $f4
/* 04BC */ div.s  $f6, $f2, $f12
/* 04C0 */ cvt.s.w $f8, $f4
/* 04C4 */ mul.s  $f10, $f8, $f6
/* 04C8 */ trunc.w.s $f16, $f10
/* 04CC */ mfc1   $v0, $f16
/* 04D0 */ nop
/* 04D4 */ sll    $t4, $v0, 16
/* 04D8 */ sra    $v0, $t4, 16
/* 04DC */ bgtz   $v0, .L4E8
/* 04E0 */ nop
/* 04E4 */ addiu  $v0, $zero, 0x1
.L4E8:
/* 04E8 */ lw     $t6, GOT_gDLL_amseq($gp)
/* 04EC */ swc1   $f2, 0x34($sp)
/* 04F0 */ addiu  $a0, $zero, 0x3
/* 04F4 */ lw     $t6, 0x0($t6)
/* 04F8 */ andi   $a1, $v0, 0xFF
/* 04FC */ lw     $t0, 0x0($t6)
/* 0500 */ lw     $t9, 0x38($t0)  # gDLL_amseq[13]
/* 0504 */ jalr   $t9
/* 0508 */ nop
/* 050C */ lui    $at, 0x4348
/* 0510 */ mtc1   $at, $f12
/* 0514 */ lwc1   $f2, 0x34($sp)
/* 0518 */ lh     $t7, 0x6($s0)
/* 051C */ lw     $gp, 0x28($sp)
/* 0520 */ sub.s  $f8, $f12, $f2
/* 0524 */ mtc1   $t7, $f18
/* 0528 */ div.s  $f6, $f8, $f12
/* 052C */ cvt.s.w $f4, $f18
/* 0530 */ mul.s  $f10, $f4, $f6
/* 0534 */ trunc.w.s $f16, $f10
/* 0538 */ mfc1   $v0, $f16
/* 053C */ nop
/* 0540 */ sll    $t1, $v0, 16
/* 0544 */ sra    $v0, $t1, 16
/* 0548 */ bgtz   $v0, .L554
/* 054C */ nop
/* 0550 */ addiu  $v0, $zero, 0x1
.L554:
/* 0554 */ lw     $t3, GOT_gDLL_amseq($gp)
/* 0558 */ addiu  $a0, $zero, 0x2
/* 055C */ andi   $a1, $v0, 0xFF
/* 0560 */ lw     $t3, 0x0($t3)
/* 0564 */ lw     $t4, 0x0($t3)
/* 0568 */ lw     $t9, 0x38($t4)  # gDLL_amseq[13]
/* 056C */ jalr   $t9
/* 0570 */ nop
/* 0574 */ lw     $gp, 0x28($sp)
.L578:
/* 0578 */ lbu    $v0, 0x1B($s0)
.L57C:
/* 057C */ lw     $a2, 0x60($sp)
/* 0580 */ sltiu  $at, $v0, 0xB
/* 0584 */ beql   $at, $zero, .L1310
/* 0588 */ lw     $ra, 0x2C($sp)
/* 058C */ lw     $at, GOT_ro($gp)
/* 0590 */ sll    $t5, $v0, 2
/* 0594 */ addu   $at, $at, $t5
/* 0598 */ lw     $t5, %lo(jtbl_0)($at)
/* 059C */ addu   $t5, $t5, $gp
/* 05A0 */ jr     $t5
/* 05A4 */ nop
.L5A8:
/* 05A8 */ lw     $t9, GOT_vec3fDistance($gp)
/* 05AC */ lw     $a0, 0x68($sp)
/* 05B0 */ addiu  $a1, $a2, 0x18
/* 05B4 */ jalr   $t9
/* 05B8 */ addiu  $a0, $a0, 0x18
/* 05BC */ lh     $t6, 0x0($s0)
/* 05C0 */ lw     $gp, 0x28($sp)
/* 05C4 */ addiu  $t0, $zero, 0x1
/* 05C8 */ mtc1   $t6, $f18
/* 05CC */ nop
/* 05D0 */ cvt.s.w $f8, $f18
/* 05D4 */ c.lt.s $f0, $f8
/* 05D8 */ nop
/* 05DC */ bc1fl  .L1310
/* 05E0 */ lw     $ra, 0x2C($sp)
/* 05E4 */ sb     $t0, 0x1B($s0)
/* 05E8 */ lw     $t9, GOT_bitTableSet($gp)
/* 05EC */ addiu  $a0, $zero, 0x129
/* 05F0 */ or     $a1, $zero, $zero
/* 05F4 */ jalr   $t9
/* 05F8 */ nop
/* 05FC */ lw     $gp, 0x28($sp)
/* 0600 */ or     $a0, $zero, $zero
/* 0604 */ lw     $a1, 0x68($sp)
/* 0608 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 060C */ addiu  $a2, $zero, -0x1
/* 0610 */ lw     $t7, 0x0($t7)
/* 0614 */ lw     $t8, 0x0($t7)
/* 0618 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 061C */ jalr   $t9
/* 0620 */ nop
/* 0624 */ lw     $gp, 0x28($sp)
/* 0628 */ addiu  $a0, $zero, 0x102B
/* 062C */ addiu  $a1, $zero, 0x1
/* 0630 */ lw     $t9, GOT_dllLoad($gp)
/* 0634 */ jalr   $t9
/* 0638 */ nop
/* 063C */ addiu  $t1, $zero, -0x1
/* 0640 */ sw     $v0, 0x48($sp)
/* 0644 */ sw     $t1, 0x10($sp)
/* 0648 */ sw     $zero, 0x14($sp)
/* 064C */ lw     $t2, 0x0($v0)
/* 0650 */ lw     $gp, 0x28($sp)
/* 0654 */ lw     $a0, 0x68($sp)
/* 0658 */ lw     $t9, 0x4($t2)
/* 065C */ addiu  $a1, $zero, 0x2
/* 0660 */ or     $a2, $zero, $zero
/* 0664 */ jalr   $t9
/* 0668 */ addiu  $a3, $zero, 0x1
/* 066C */ lw     $gp, 0x28($sp)
/* 0670 */ lw     $a0, 0x48($sp)
/* 0674 */ lw     $t9, GOT_dllFree($gp)
/* 0678 */ jalr   $t9
/* 067C */ nop
/* 0680 */ lw     $gp, 0x28($sp)
/* 0684 */ addiu  $a0, $zero, 0x102C
/* 0688 */ addiu  $a1, $zero, 0x1
/* 068C */ lw     $t9, GOT_dllLoad($gp)
/* 0690 */ jalr   $t9
/* 0694 */ nop
/* 0698 */ addiu  $t3, $zero, -0x1
/* 069C */ sw     $v0, 0x48($sp)
/* 06A0 */ sw     $t3, 0x10($sp)
/* 06A4 */ sw     $zero, 0x14($sp)
/* 06A8 */ lw     $t4, 0x0($v0)
/* 06AC */ lw     $gp, 0x28($sp)
/* 06B0 */ lw     $a0, 0x68($sp)
/* 06B4 */ lw     $t9, 0x4($t4)
/* 06B8 */ or     $a1, $zero, $zero
/* 06BC */ or     $a2, $zero, $zero
/* 06C0 */ jalr   $t9
/* 06C4 */ addiu  $a3, $zero, 0x1
/* 06C8 */ lw     $gp, 0x28($sp)
/* 06CC */ lw     $a0, 0x48($sp)
/* 06D0 */ lw     $t9, GOT_dllFree($gp)
/* 06D4 */ jalr   $t9
/* 06D8 */ nop
/* 06DC */ lw     $gp, 0x28($sp)
/* 06E0 */ addiu  $a0, $zero, 0x126
/* 06E4 */ or     $a1, $zero, $zero
/* 06E8 */ lw     $t9, GOT_bitTableSet($gp)
/* 06EC */ jalr   $t9
/* 06F0 */ nop
/* 06F4 */ lw     $gp, 0x28($sp)
/* 06F8 */ addiu  $a0, $s0, 0xE
/* 06FC */ lw     $t5, GOT_gDLL_modgfx($gp)
/* 0700 */ lw     $t5, 0x0($t5)
/* 0704 */ lw     $t6, 0x0($t5)
/* 0708 */ lw     $t9, 0x20($t6)  # gDLL_modgfx[7]
/* 070C */ jalr   $t9
/* 0710 */ nop
/* 0714 */ b      .L130C
/* 0718 */ lw     $gp, 0x28($sp)
.L71C:
/* 071C */ lbu    $t0, 0x1C($s0)
/* 0720 */ addiu  $at, $zero, 0x1
/* 0724 */ addiu  $t7, $zero, 0x2
/* 0728 */ bne    $t0, $at, .L130C
/* 072C */ addiu  $t8, $zero, 0xC8
/* 0730 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0734 */ addiu  $t1, $zero, 0x6
/* 0738 */ sb     $t7, 0x1B($s0)
/* 073C */ sh     $t8, 0x2($s0)
/* 0740 */ sh     $t1, 0x16($s0)
/* 0744 */ lw     $t2, 0x0($t2)
/* 0748 */ sw     $zero, 0x18($sp)
/* 074C */ sw     $zero, 0x14($sp)
/* 0750 */ sw     $zero, 0x10($sp)
/* 0754 */ lw     $t3, 0x0($t2)
/* 0758 */ or     $a0, $zero, $zero
/* 075C */ addiu  $a1, $zero, 0x33E
/* 0760 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0764 */ addiu  $a2, $zero, 0x7F
/* 0768 */ or     $a3, $zero, $zero
/* 076C */ jalr   $t9
/* 0770 */ nop
/* 0774 */ lw     $gp, 0x28($sp)
/* 0778 */ b      .L130C
/* 077C */ sh     $zero, 0x4($s0)
.L780:
/* 0780 */ addiu  $t4, $zero, 0x3
/* 0784 */ addiu  $t5, $zero, 0x50
/* 0788 */ addiu  $t6, $zero, 0x8
/* 078C */ addiu  $t0, $zero, 0x28
/* 0790 */ addiu  $t7, $zero, 0x10
/* 0794 */ sb     $t4, 0x1B($s0)
/* 0798 */ sh     $t5, 0x2($s0)
/* 079C */ sh     $t6, 0x16($s0)
/* 07A0 */ sh     $t0, 0x4($s0)
/* 07A4 */ sh     $t7, 0x12($s0)
/* 07A8 */ lw     $t9, GOT_mathRnd($gp)
/* 07AC */ or     $a0, $zero, $zero
/* 07B0 */ addiu  $a1, $zero, 0x5
/* 07B4 */ jalr   $t9
/* 07B8 */ nop
/* 07BC */ lw     $gp, 0x28($sp)
/* 07C0 */ sb     $v0, 0x1A($s0)
/* 07C4 */ lw     $a1, 0x68($sp)
/* 07C8 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 07CC */ addiu  $a0, $zero, 0x3
/* 07D0 */ addiu  $a2, $zero, -0x1
/* 07D4 */ lw     $t8, 0x0($t8)
/* 07D8 */ lw     $t1, 0x0($t8)
/* 07DC */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 07E0 */ jalr   $t9
/* 07E4 */ nop
/* 07E8 */ b      .L130C
/* 07EC */ lw     $gp, 0x28($sp)
.L7F0:
/* 07F0 */ lh     $v1, 0x4($s0)
/* 07F4 */ blez   $v1, .L814
/* 07F8 */ addiu  $t2, $v1, -0x1
/* 07FC */ sh     $t2, 0x4($s0)
/* 0800 */ lh     $t3, 0x4($s0)
/* 0804 */ bgezl  $t3, .L1310
/* 0808 */ lw     $ra, 0x2C($sp)
/* 080C */ b      .L130C
/* 0810 */ sh     $zero, 0x4($s0)
.L814:
/* 0814 */ lhu    $t4, 0x16($s0)
/* 0818 */ sltiu  $at, $t4, 0xA
/* 081C */ beql   $at, $zero, .L1310
/* 0820 */ lw     $ra, 0x2C($sp)
/* 0824 */ lw     $at, GOT_ro($gp)
/* 0828 */ sll    $t4, $t4, 2
/* 082C */ addu   $at, $at, $t4
/* 0830 */ lw     $t4, %lo(jtbl_2C)($at)
/* 0834 */ addu   $t4, $t4, $gp
/* 0838 */ jr     $t4
/* 083C */ nop
.L840:
/* 0840 */ addiu  $t5, $zero, 0x2
/* 0844 */ addiu  $t6, $zero, 0x28
/* 0848 */ addiu  $t0, $zero, 0x3C
/* 084C */ sh     $t5, 0x16($s0)
/* 0850 */ sh     $t6, 0x4($s0)
/* 0854 */ b      .L130C
/* 0858 */ sh     $t0, 0x2($s0)
.L85C:
/* 085C */ addiu  $t7, $zero, 0x8
/* 0860 */ addiu  $t8, $zero, 0x28
/* 0864 */ addiu  $t1, $zero, 0x3C
/* 0868 */ sh     $t7, 0x16($s0)
/* 086C */ sh     $t8, 0x4($s0)
/* 0870 */ b      .L130C
/* 0874 */ sh     $t1, 0x2($s0)
.L878:
/* 0878 */ addiu  $t9, $zero, 0x3
/* 087C */ addiu  $t2, $zero, 0x28
/* 0880 */ addiu  $t3, $zero, 0x3C
/* 0884 */ sh     $t9, 0x16($s0)
/* 0888 */ sh     $t2, 0x4($s0)
/* 088C */ b      .L130C
/* 0890 */ sh     $t3, 0x2($s0)
.L894:
/* 0894 */ lh     $t4, 0x12($s0)
/* 0898 */ addiu  $v1, $zero, 0x5
/* 089C */ addiu  $t0, $zero, 0x3E8
/* 08A0 */ addiu  $t5, $t4, -0x1
/* 08A4 */ sh     $t5, 0x12($s0)
/* 08A8 */ lh     $t6, 0x12($s0)
/* 08AC */ addiu  $t7, $zero, 0x2
/* 08B0 */ bgtzl  $t6, .L8C8
/* 08B4 */ lbu    $v0, 0x1B($s0)
/* 08B8 */ sh     $v1, 0x16($s0)
/* 08BC */ b      .L130C
/* 08C0 */ sh     $t0, 0x14($s0)
/* 08C4 */ lbu    $v0, 0x1B($s0)
.L8C8:
/* 08C8 */ addiu  $at, $zero, 0x3
/* 08CC */ sh     $zero, 0x16($s0)
/* 08D0 */ bne    $v0, $at, .L8F4
/* 08D4 */ sh     $t7, 0x4($s0)
/* 08D8 */ lw     $t9, GOT_mathRnd($gp)
/* 08DC */ or     $a0, $zero, $zero
/* 08E0 */ addiu  $a1, $zero, 0x1
/* 08E4 */ jalr   $t9
/* 08E8 */ nop
/* 08EC */ b      .L934
/* 08F0 */ lw     $gp, 0x28($sp)
.L8F4:
/* 08F4 */ addiu  $at, $zero, 0x4
/* 08F8 */ bne    $v0, $at, .L91C
/* 08FC */ nop
/* 0900 */ lw     $t9, GOT_mathRnd($gp)
/* 0904 */ or     $a0, $zero, $zero
/* 0908 */ addiu  $a1, $zero, 0x5
/* 090C */ jalr   $t9
/* 0910 */ nop
/* 0914 */ b      .L934
/* 0918 */ lw     $gp, 0x28($sp)
.L91C:
/* 091C */ lw     $t9, GOT_mathRnd($gp)
/* 0920 */ or     $a0, $zero, $zero
/* 0924 */ addiu  $a1, $zero, 0x7
/* 0928 */ jalr   $t9
/* 092C */ nop
/* 0930 */ lw     $gp, 0x28($sp)
.L934:
/* 0934 */ bnez   $v0, .LA34
/* 0938 */ addiu  $at, $zero, 0x1
/* 093C */ lw     $v0, GOT_data($gp)
/* 0940 */ lw     $at, GOT_data($gp)
/* 0944 */ lh     $v0, %lo(data_30)($v0)
/* 0948 */ addiu  $v0, $v0, 0x1
/* 094C */ sll    $t8, $v0, 16
/* 0950 */ sra    $t1, $t8, 16
/* 0954 */ sh     $t1, %lo(data_30)($at)
/* 0958 */ slti   $at, $t1, 0x6
/* 095C */ bnez   $at, .L96C
/* 0960 */ nop
/* 0964 */ lw     $at, GOT_data($gp)
/* 0968 */ sh     $zero, %lo(data_30)($at)
.L96C:
/* 096C */ lw     $v0, GOT_data($gp)
/* 0970 */ lw     $at, GOT_data($gp)
/* 0974 */ lh     $v0, %lo(data_30+2)($v0)
/* 0978 */ addiu  $v0, $v0, 0x1
/* 097C */ sll    $t9, $v0, 16
/* 0980 */ sra    $t2, $t9, 16
/* 0984 */ sh     $t2, %lo(data_30+2)($at)
/* 0988 */ slti   $at, $t2, 0x6
/* 098C */ bnez   $at, .L99C
/* 0990 */ nop
/* 0994 */ lw     $at, GOT_data($gp)
/* 0998 */ sh     $zero, %lo(data_30+2)($at)
.L99C:
/* 099C */ lw     $a0, GOT_data($gp)
/* 09A0 */ addiu  $v1, $zero, 0x2
/* 09A4 */ sll    $t3, $v1, 1
/* 09A8 */ addiu  $a0, $a0, %lo(data_30)
/* 09AC */ addu   $v0, $a0, $t3
/* 09B0 */ lh     $t4, 0x0($v0)
/* 09B4 */ addiu  $t5, $t4, 0x1
/* 09B8 */ sh     $t5, 0x0($v0)
/* 09BC */ lh     $t6, 0x0($v0)
/* 09C0 */ slti   $at, $t6, 0x6
/* 09C4 */ bnel   $at, $zero, .L9D4
/* 09C8 */ lh     $t0, 0x2($v0)
/* 09CC */ sh     $zero, 0x0($v0)
/* 09D0 */ lh     $t0, 0x2($v0)
.L9D4:
/* 09D4 */ addiu  $t7, $t0, 0x1
/* 09D8 */ sh     $t7, 0x2($v0)
/* 09DC */ lh     $t8, 0x2($v0)
/* 09E0 */ slti   $at, $t8, 0x6
/* 09E4 */ bnel   $at, $zero, .L9F4
/* 09E8 */ lh     $t1, 0x4($v0)
/* 09EC */ sh     $zero, 0x2($v0)
/* 09F0 */ lh     $t1, 0x4($v0)
.L9F4:
/* 09F4 */ addiu  $t9, $t1, 0x1
/* 09F8 */ sh     $t9, 0x4($v0)
/* 09FC */ lh     $t2, 0x4($v0)
/* 0A00 */ slti   $at, $t2, 0x6
/* 0A04 */ bnel   $at, $zero, .LA14
/* 0A08 */ lh     $t3, 0x6($v0)
/* 0A0C */ sh     $zero, 0x4($v0)
/* 0A10 */ lh     $t3, 0x6($v0)
.LA14:
/* 0A14 */ addiu  $t4, $t3, 0x1
/* 0A18 */ sh     $t4, 0x6($v0)
/* 0A1C */ lh     $t5, 0x6($v0)
/* 0A20 */ slti   $at, $t5, 0x6
/* 0A24 */ bnez   $at, .L130C
/* 0A28 */ nop
/* 0A2C */ b      .L130C
/* 0A30 */ sh     $zero, 0x6($v0)
.LA34:
/* 0A34 */ bnel   $v0, $at, .LB28
/* 0A38 */ addiu  $at, $zero, 0x2
/* 0A3C */ lw     $v0, GOT_data($gp)
/* 0A40 */ lw     $at, GOT_data($gp)
/* 0A44 */ lh     $v0, %lo(data_30)($v0)
/* 0A48 */ addiu  $v0, $v0, -0x1
/* 0A4C */ sll    $t6, $v0, 16
/* 0A50 */ sra    $t0, $t6, 16
/* 0A54 */ bgez   $t0, .LA68
/* 0A58 */ sh     $t0, %lo(data_30)($at)
/* 0A5C */ lw     $at, GOT_data($gp)
/* 0A60 */ addiu  $v0, $zero, 0x5
/* 0A64 */ sh     $v0, %lo(data_30)($at)
.LA68:
/* 0A68 */ lw     $v0, GOT_data($gp)
/* 0A6C */ lw     $at, GOT_data($gp)
/* 0A70 */ lh     $v0, %lo(data_30+2)($v0)
/* 0A74 */ addiu  $v0, $v0, -0x1
/* 0A78 */ sll    $t7, $v0, 16
/* 0A7C */ sra    $t8, $t7, 16
/* 0A80 */ bgez   $t8, .LA94
/* 0A84 */ sh     $t8, %lo(data_30+2)($at)
/* 0A88 */ lw     $at, GOT_data($gp)
/* 0A8C */ addiu  $v0, $zero, 0x5
/* 0A90 */ sh     $v0, %lo(data_30+2)($at)
.LA94:
/* 0A94 */ lw     $a0, GOT_data($gp)
/* 0A98 */ addiu  $v1, $zero, 0x2
/* 0A9C */ sll    $t1, $v1, 1
/* 0AA0 */ addiu  $a0, $a0, %lo(data_30)
/* 0AA4 */ addu   $v0, $a0, $t1
/* 0AA8 */ lh     $t9, 0x0($v0)
/* 0AAC */ addiu  $v1, $zero, 0x5
/* 0AB0 */ addiu  $t2, $t9, -0x1
/* 0AB4 */ sh     $t2, 0x0($v0)
/* 0AB8 */ lh     $t3, 0x0($v0)
/* 0ABC */ bgezl  $t3, .LACC
/* 0AC0 */ lh     $t4, 0x2($v0)
/* 0AC4 */ sh     $v1, 0x0($v0)
/* 0AC8 */ lh     $t4, 0x2($v0)
.LACC:
/* 0ACC */ addiu  $v1, $zero, 0x5
/* 0AD0 */ addiu  $t5, $t4, -0x1
/* 0AD4 */ sh     $t5, 0x2($v0)
/* 0AD8 */ lh     $t6, 0x2($v0)
/* 0ADC */ bgezl  $t6, .LAEC
/* 0AE0 */ lh     $t0, 0x4($v0)
/* 0AE4 */ sh     $v1, 0x2($v0)
/* 0AE8 */ lh     $t0, 0x4($v0)
.LAEC:
/* 0AEC */ addiu  $t7, $t0, -0x1
/* 0AF0 */ sh     $t7, 0x4($v0)
/* 0AF4 */ lh     $t8, 0x4($v0)
/* 0AF8 */ bgezl  $t8, .LB08
/* 0AFC */ lh     $t1, 0x6($v0)
/* 0B00 */ sh     $v1, 0x4($v0)
/* 0B04 */ lh     $t1, 0x6($v0)
.LB08:
/* 0B08 */ addiu  $t9, $t1, -0x1
/* 0B0C */ sh     $t9, 0x6($v0)
/* 0B10 */ lh     $t2, 0x6($v0)
/* 0B14 */ bgez   $t2, .L130C
/* 0B18 */ nop
/* 0B1C */ b      .L130C
/* 0B20 */ sh     $v1, 0x6($v0)
/* 0B24 */ addiu  $at, $zero, 0x2
.LB28:
/* 0B28 */ bnel   $v0, $at, .LB58
/* 0B2C */ addiu  $at, $zero, 0x3
/* 0B30 */ lw     $a0, GOT_data($gp)
/* 0B34 */ addiu  $a0, $a0, %lo(data_30)
/* 0B38 */ lh     $v0, 0x0($a0)
/* 0B3C */ lh     $t3, 0x4($a0)
/* 0B40 */ lh     $t4, 0x8($a0)
/* 0B44 */ sh     $v0, 0x8($a0)
/* 0B48 */ sh     $t3, 0x0($a0)
/* 0B4C */ b      .L130C
/* 0B50 */ sh     $t4, 0x4($a0)
/* 0B54 */ addiu  $at, $zero, 0x3
.LB58:
/* 0B58 */ bnel   $v0, $at, .LB88
/* 0B5C */ addiu  $at, $zero, 0x4
/* 0B60 */ lw     $a0, GOT_data($gp)
/* 0B64 */ addiu  $a0, $a0, %lo(data_30)
/* 0B68 */ lh     $v0, 0x8($a0)
/* 0B6C */ lh     $t5, 0x0($a0)
/* 0B70 */ lh     $t6, 0x4($a0)
/* 0B74 */ sh     $v0, 0x4($a0)
/* 0B78 */ sh     $t5, 0x8($a0)
/* 0B7C */ b      .L130C
/* 0B80 */ sh     $t6, 0x0($a0)
/* 0B84 */ addiu  $at, $zero, 0x4
.LB88:
/* 0B88 */ bnel   $v0, $at, .LBB8
/* 0B8C */ addiu  $v1, $zero, 0x5
/* 0B90 */ lw     $a0, GOT_data($gp)
/* 0B94 */ addiu  $a0, $a0, %lo(data_30)
/* 0B98 */ lh     $v0, 0x2($a0)
/* 0B9C */ lh     $t0, 0x6($a0)
/* 0BA0 */ lh     $t7, 0xA($a0)
/* 0BA4 */ sh     $v0, 0xA($a0)
/* 0BA8 */ sh     $t0, 0x2($a0)
/* 0BAC */ b      .L130C
/* 0BB0 */ sh     $t7, 0x6($a0)
/* 0BB4 */ addiu  $v1, $zero, 0x5
.LBB8:
/* 0BB8 */ bnel   $v0, $v1, .LBE8
/* 0BBC */ addiu  $at, $zero, 0x6
/* 0BC0 */ lw     $a0, GOT_data($gp)
/* 0BC4 */ addiu  $a0, $a0, %lo(data_30)
/* 0BC8 */ lh     $v0, 0xA($a0)
/* 0BCC */ lh     $t8, 0x2($a0)
/* 0BD0 */ lh     $t1, 0x6($a0)
/* 0BD4 */ sh     $v0, 0x6($a0)
/* 0BD8 */ sh     $t8, 0xA($a0)
/* 0BDC */ b      .L130C
/* 0BE0 */ sh     $t1, 0x2($a0)
/* 0BE4 */ addiu  $at, $zero, 0x6
.LBE8:
/* 0BE8 */ bnel   $v0, $at, .LC40
/* 0BEC */ addiu  $at, $zero, 0x7
/* 0BF0 */ lw     $v0, GOT_data($gp)
/* 0BF4 */ addiu  $v0, $v0, %lo(data_0)
/* 0BF8 */ lwc1   $f0, 0x8($v0)
/* 0BFC */ lwc1   $f2, 0xC($v0)
/* 0C00 */ lwc1   $f4, 0x10($v0)
/* 0C04 */ lwc1   $f6, 0x14($v0)
/* 0C08 */ lwc1   $f10, 0x20($v0)
/* 0C0C */ lwc1   $f16, 0x24($v0)
/* 0C10 */ lwc1   $f18, 0x28($v0)
/* 0C14 */ lwc1   $f8, 0x2C($v0)
/* 0C18 */ swc1   $f0, 0x28($v0)
/* 0C1C */ swc1   $f2, 0x2C($v0)
/* 0C20 */ swc1   $f4, 0x8($v0)
/* 0C24 */ swc1   $f6, 0xC($v0)
/* 0C28 */ swc1   $f10, 0x10($v0)
/* 0C2C */ swc1   $f16, 0x14($v0)
/* 0C30 */ swc1   $f18, 0x20($v0)
/* 0C34 */ b      .L130C
/* 0C38 */ swc1   $f8, 0x24($v0)
/* 0C3C */ addiu  $at, $zero, 0x7
.LC40:
/* 0C40 */ bnel   $v0, $at, .L1310
/* 0C44 */ lw     $ra, 0x2C($sp)
/* 0C48 */ lw     $v0, GOT_data($gp)
/* 0C4C */ addiu  $v0, $v0, %lo(data_0)
/* 0C50 */ lwc1   $f0, 0x28($v0)
/* 0C54 */ lwc1   $f2, 0x2C($v0)
/* 0C58 */ lwc1   $f4, 0x20($v0)
/* 0C5C */ lwc1   $f6, 0x24($v0)
/* 0C60 */ lwc1   $f10, 0x10($v0)
/* 0C64 */ lwc1   $f16, 0x14($v0)
/* 0C68 */ lwc1   $f18, 0x8($v0)
/* 0C6C */ lwc1   $f8, 0xC($v0)
/* 0C70 */ swc1   $f0, 0x8($v0)
/* 0C74 */ swc1   $f2, 0xC($v0)
/* 0C78 */ swc1   $f4, 0x28($v0)
/* 0C7C */ swc1   $f6, 0x2C($v0)
/* 0C80 */ swc1   $f10, 0x20($v0)
/* 0C84 */ swc1   $f16, 0x24($v0)
/* 0C88 */ swc1   $f18, 0x10($v0)
/* 0C8C */ b      .L130C
/* 0C90 */ swc1   $f8, 0x14($v0)
.LC94:
/* 0C94 */ addiu  $t9, $zero, 0x1
/* 0C98 */ addiu  $t2, $zero, 0xC
/* 0C9C */ sh     $t9, 0x16($s0)
/* 0CA0 */ b      .L130C
/* 0CA4 */ sh     $t2, 0x4($s0)
.LCA8:
/* 0CA8 */ addiu  $t3, $zero, 0x4
/* 0CAC */ sh     $t3, 0x16($s0)
/* 0CB0 */ b      .L130C
/* 0CB4 */ sh     $zero, 0x4($s0)
.LCB8:
/* 0CB8 */ addiu  $t4, $zero, 0x2
/* 0CBC */ sh     $t4, 0x16($s0)
/* 0CC0 */ b      .L130C
/* 0CC4 */ sh     $zero, 0x4($s0)
.LCC8:
/* 0CC8 */ lh     $v1, 0x18($s0)
/* 0CCC */ addiu  $at, $zero, 0x1
/* 0CD0 */ bnez   $v1, .LD90
/* 0CD4 */ nop
/* 0CD8 */ lw     $t7, GOT_gDLL_amseq($gp)
/* 0CDC */ addiu  $t5, $zero, 0x9
/* 0CE0 */ sb     $t5, 0x1B($s0)
/* 0CE4 */ lw     $t7, 0x0($t7)
/* 0CE8 */ lbu    $a3, 0xB($s0)
/* 0CEC */ sw     $zero, 0x10($sp)
/* 0CF0 */ lw     $t8, 0x0($t7)
/* 0CF4 */ sll    $t6, $a3, 16
/* 0CF8 */ sra    $a3, $t6, 16
/* 0CFC */ lw     $t9, 0x18($t8)  # gDLL_amseq[5]
/* 0D00 */ addiu  $a0, $zero, 0x3
/* 0D04 */ addiu  $a1, $zero, 0x35
/* 0D08 */ jalr   $t9
/* 0D0C */ addiu  $a2, $zero, 0x50
/* 0D10 */ lw     $gp, 0x28($sp)
/* 0D14 */ addiu  $t1, $zero, 0x1
/* 0D18 */ sh     $t1, 0xC($s0)
/* 0D1C */ lw     $t2, GOT_gDLL_animseq($gp)
/* 0D20 */ lw     $a1, 0x68($sp)
/* 0D24 */ addiu  $a0, $zero, 0x2
/* 0D28 */ lw     $t2, 0x0($t2)
/* 0D2C */ addiu  $a2, $zero, -0x1
/* 0D30 */ lw     $t3, 0x0($t2)
/* 0D34 */ lw     $t9, 0x48($t3)  # gDLL_animseq[17]
/* 0D38 */ jalr   $t9
/* 0D3C */ nop
/* 0D40 */ lw     $gp, 0x28($sp)
/* 0D44 */ addiu  $t4, $zero, 0xA
/* 0D48 */ addiu  $t5, $zero, 0x7
/* 0D4C */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0D50 */ sh     $t4, 0x2($s0)
/* 0D54 */ sh     $t5, 0x16($s0)
/* 0D58 */ lw     $t6, 0x0($t6)
/* 0D5C */ sw     $zero, 0x18($sp)
/* 0D60 */ sw     $zero, 0x14($sp)
/* 0D64 */ sw     $zero, 0x10($sp)
/* 0D68 */ lw     $t0, 0x0($t6)
/* 0D6C */ or     $a0, $zero, $zero
/* 0D70 */ addiu  $a1, $zero, 0x33E
/* 0D74 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0D78 */ addiu  $a2, $zero, 0x7F
/* 0D7C */ or     $a3, $zero, $zero
/* 0D80 */ jalr   $t9
/* 0D84 */ nop
/* 0D88 */ b      .L130C
/* 0D8C */ lw     $gp, 0x28($sp)
.LD90:
/* 0D90 */ bne    $v1, $at, .LF98
/* 0D94 */ addiu  $at, $zero, 0x3
/* 0D98 */ bnel   $v0, $at, .LE54
/* 0D9C */ addiu  $at, $zero, 0x4
/* 0DA0 */ lw     $t9, GOT_mathRnd($gp)
/* 0DA4 */ or     $a0, $zero, $zero
/* 0DA8 */ addiu  $a1, $zero, 0x5
/* 0DAC */ jalr   $t9
/* 0DB0 */ nop
/* 0DB4 */ lw     $gp, 0x28($sp)
/* 0DB8 */ addiu  $t7, $zero, 0x4
/* 0DBC */ addiu  $t8, $zero, 0x9
/* 0DC0 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 0DC4 */ addiu  $t1, $zero, 0x96
/* 0DC8 */ addiu  $t2, $zero, 0xC
/* 0DCC */ addiu  $t3, $zero, 0xA
/* 0DD0 */ addiu  $t4, $zero, -0x1
/* 0DD4 */ sb     $v0, 0x1A($s0)
/* 0DD8 */ sb     $t7, 0x1B($s0)
/* 0DDC */ sh     $t8, 0x16($s0)
/* 0DE0 */ sh     $t1, 0x2($s0)
/* 0DE4 */ sh     $t2, 0x4($s0)
/* 0DE8 */ sh     $t3, 0x12($s0)
/* 0DEC */ sh     $t4, 0x18($s0)
/* 0DF0 */ lw     $t5, 0x0($t5)
/* 0DF4 */ sw     $zero, 0x18($sp)
/* 0DF8 */ sw     $zero, 0x14($sp)
/* 0DFC */ sw     $zero, 0x10($sp)
/* 0E00 */ lw     $t6, 0x0($t5)
/* 0E04 */ or     $a0, $zero, $zero
/* 0E08 */ addiu  $a1, $zero, 0x344
/* 0E0C */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 0E10 */ addiu  $a2, $zero, 0x7F
/* 0E14 */ or     $a3, $zero, $zero
/* 0E18 */ jalr   $t9
/* 0E1C */ nop
/* 0E20 */ lw     $gp, 0x28($sp)
/* 0E24 */ addiu  $a0, $zero, 0x3
/* 0E28 */ lw     $a1, 0x68($sp)
/* 0E2C */ lw     $t0, GOT_gDLL_animseq($gp)
/* 0E30 */ addiu  $a2, $zero, -0x1
/* 0E34 */ lw     $t0, 0x0($t0)
/* 0E38 */ lw     $t7, 0x0($t0)
/* 0E3C */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 0E40 */ jalr   $t9
/* 0E44 */ nop
/* 0E48 */ b      .L130C
/* 0E4C */ lw     $gp, 0x28($sp)
/* 0E50 */ addiu  $at, $zero, 0x4
.LE54:
/* 0E54 */ bne    $v0, $at, .LF0C
/* 0E58 */ addiu  $t1, $zero, 0x82
/* 0E5C */ lw     $t9, GOT_mathRnd($gp)
/* 0E60 */ or     $a0, $zero, $zero
/* 0E64 */ addiu  $a1, $zero, 0x5
/* 0E68 */ jalr   $t9
/* 0E6C */ nop
/* 0E70 */ lw     $gp, 0x28($sp)
/* 0E74 */ addiu  $t8, $zero, 0x5
/* 0E78 */ addiu  $t1, $zero, 0x9
/* 0E7C */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0E80 */ addiu  $t2, $zero, 0x96
/* 0E84 */ addiu  $t3, $zero, 0xC
/* 0E88 */ addiu  $t4, $zero, 0x10
/* 0E8C */ addiu  $t5, $zero, -0x1
/* 0E90 */ sb     $v0, 0x1A($s0)
/* 0E94 */ sb     $t8, 0x1B($s0)
/* 0E98 */ sh     $t1, 0x16($s0)
/* 0E9C */ sh     $t2, 0x2($s0)
/* 0EA0 */ sh     $t3, 0x4($s0)
/* 0EA4 */ sh     $t4, 0x12($s0)
/* 0EA8 */ sh     $t5, 0x18($s0)
/* 0EAC */ lw     $t6, 0x0($t6)
/* 0EB0 */ sw     $zero, 0x18($sp)
/* 0EB4 */ sw     $zero, 0x14($sp)
/* 0EB8 */ sw     $zero, 0x10($sp)
/* 0EBC */ lw     $t0, 0x0($t6)
/* 0EC0 */ or     $a0, $zero, $zero
/* 0EC4 */ addiu  $a1, $zero, 0x344
/* 0EC8 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0ECC */ addiu  $a2, $zero, 0x7F
/* 0ED0 */ or     $a3, $zero, $zero
/* 0ED4 */ jalr   $t9
/* 0ED8 */ nop
/* 0EDC */ lw     $gp, 0x28($sp)
/* 0EE0 */ addiu  $a0, $zero, 0x3
/* 0EE4 */ lw     $a1, 0x68($sp)
/* 0EE8 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 0EEC */ addiu  $a2, $zero, -0x1
/* 0EF0 */ lw     $t7, 0x0($t7)
/* 0EF4 */ lw     $t8, 0x0($t7)
/* 0EF8 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 0EFC */ jalr   $t9
/* 0F00 */ nop
/* 0F04 */ b      .L130C
/* 0F08 */ lw     $gp, 0x28($sp)
.LF0C:
/* 0F0C */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0F10 */ addiu  $t2, $zero, 0x6
/* 0F14 */ addiu  $t3, $zero, 0x7
/* 0F18 */ sh     $t1, 0x2($s0)
/* 0F1C */ sb     $t2, 0x1B($s0)
/* 0F20 */ sh     $zero, 0x18($s0)
/* 0F24 */ sh     $t3, 0x16($s0)
/* 0F28 */ lw     $t4, 0x0($t4)
/* 0F2C */ sw     $zero, 0x18($sp)
/* 0F30 */ sw     $zero, 0x14($sp)
/* 0F34 */ sw     $zero, 0x10($sp)
/* 0F38 */ lw     $t5, 0x0($t4)
/* 0F3C */ or     $a0, $zero, $zero
/* 0F40 */ addiu  $a1, $zero, 0x344
/* 0F44 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 0F48 */ addiu  $a2, $zero, 0x7F
/* 0F4C */ or     $a3, $zero, $zero
/* 0F50 */ jalr   $t9
/* 0F54 */ nop
/* 0F58 */ lw     $gp, 0x28($sp)
/* 0F5C */ sw     $zero, 0x10($sp)
/* 0F60 */ sw     $zero, 0x14($sp)
/* 0F64 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0F68 */ sw     $zero, 0x18($sp)
/* 0F6C */ or     $a0, $zero, $zero
/* 0F70 */ lw     $t6, 0x0($t6)
/* 0F74 */ addiu  $a1, $zero, 0x33E
/* 0F78 */ addiu  $a2, $zero, 0x7F
/* 0F7C */ lw     $t0, 0x0($t6)
/* 0F80 */ or     $a3, $zero, $zero
/* 0F84 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0F88 */ jalr   $t9
/* 0F8C */ nop
/* 0F90 */ b      .L130C
/* 0F94 */ lw     $gp, 0x28($sp)
.LF98:
/* 0F98 */ lw     $t8, GOT_D_8008C950($gp)
/* 0F9C */ lh     $t7, 0x14($s0)
/* 0FA0 */ addiu  $t3, $zero, 0x82
/* 0FA4 */ lbu    $t8, 0x0($t8)
/* 0FA8 */ addiu  $t4, $zero, 0x6
/* 0FAC */ addiu  $t5, $zero, 0x7
/* 0FB0 */ subu   $t1, $t7, $t8
/* 0FB4 */ sh     $t1, 0x14($s0)
/* 0FB8 */ lh     $t2, 0x14($s0)
/* 0FBC */ bgtzl  $t2, .L1310
/* 0FC0 */ lw     $ra, 0x2C($sp)
/* 0FC4 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0FC8 */ sh     $t3, 0x2($s0)
/* 0FCC */ sb     $t4, 0x1B($s0)
/* 0FD0 */ sh     $zero, 0x18($s0)
/* 0FD4 */ sh     $t5, 0x16($s0)
/* 0FD8 */ lw     $t6, 0x0($t6)
/* 0FDC */ sw     $zero, 0x18($sp)
/* 0FE0 */ sw     $zero, 0x14($sp)
/* 0FE4 */ sw     $zero, 0x10($sp)
/* 0FE8 */ lw     $t0, 0x0($t6)
/* 0FEC */ or     $a0, $zero, $zero
/* 0FF0 */ addiu  $a1, $zero, 0x344
/* 0FF4 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0FF8 */ addiu  $a2, $zero, 0x7F
/* 0FFC */ or     $a3, $zero, $zero
/* 1000 */ jalr   $t9
/* 1004 */ nop
/* 1008 */ lw     $gp, 0x28($sp)
/* 100C */ sw     $zero, 0x10($sp)
/* 1010 */ sw     $zero, 0x14($sp)
/* 1014 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 1018 */ sw     $zero, 0x18($sp)
/* 101C */ or     $a0, $zero, $zero
/* 1020 */ lw     $t7, 0x0($t7)
/* 1024 */ addiu  $a1, $zero, 0x33E
/* 1028 */ addiu  $a2, $zero, 0x7F
/* 102C */ lw     $t8, 0x0($t7)
/* 1030 */ or     $a3, $zero, $zero
/* 1034 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 1038 */ jalr   $t9
/* 103C */ nop
/* 1040 */ b      .L130C
/* 1044 */ lw     $gp, 0x28($sp)
.L1048:
/* 1048 */ lw     $t1, 0x68($a2)
/* 104C */ or     $a0, $a2, $zero
/* 1050 */ addiu  $a1, $zero, 0x2
/* 1054 */ lw     $t2, 0x0($t1)
/* 1058 */ lw     $t9, 0x9C($t2)
/* 105C */ jalr   $t9
/* 1060 */ nop
/* 1064 */ beqz   $v0, .L10D4
/* 1068 */ lw     $gp, 0x28($sp)
/* 106C */ lw     $t6, GOT_gDLL_amseq($gp)
/* 1070 */ addiu  $t3, $zero, 0x1
/* 1074 */ sh     $t3, 0xA($s0)
/* 1078 */ lw     $t6, 0x0($t6)
/* 107C */ lbu    $a3, 0xB($s0)
/* 1080 */ sw     $zero, 0x10($sp)
/* 1084 */ lw     $t0, 0x0($t6)
/* 1088 */ sll    $t4, $a3, 16
/* 108C */ sra    $a3, $t4, 16
/* 1090 */ lw     $t9, 0x18($t0)  # gDLL_amseq[5]
/* 1094 */ addiu  $a0, $zero, 0x3
/* 1098 */ addiu  $a1, $zero, 0x2C
/* 109C */ jalr   $t9
/* 10A0 */ addiu  $a2, $zero, 0x50
/* 10A4 */ lw     $gp, 0x28($sp)
/* 10A8 */ addiu  $t7, $zero, 0x1
/* 10AC */ sh     $t7, 0xC($s0)
/* 10B0 */ lw     $t9, GOT_bitTableSet($gp)
/* 10B4 */ addiu  $a0, $zero, 0x129
/* 10B8 */ addiu  $a1, $zero, 0x1
/* 10BC */ jalr   $t9
/* 10C0 */ nop
/* 10C4 */ lw     $gp, 0x28($sp)
/* 10C8 */ addiu  $t8, $zero, 0x8
/* 10CC */ b      .L130C
/* 10D0 */ sb     $t8, 0x1B($s0)
.L10D4:
/* 10D4 */ lw     $t9, GOT_bitTableSet($gp)
/* 10D8 */ addiu  $a0, $zero, 0x126
/* 10DC */ or     $a1, $zero, $zero
/* 10E0 */ jalr   $t9
/* 10E4 */ nop
/* 10E8 */ lw     $gp, 0x28($sp)
/* 10EC */ lbu    $a3, 0xB($s0)
/* 10F0 */ sw     $zero, 0x10($sp)
/* 10F4 */ lw     $t3, GOT_gDLL_amseq($gp)
/* 10F8 */ sll    $t1, $a3, 16
/* 10FC */ sra    $a3, $t1, 16
/* 1100 */ lw     $t3, 0x0($t3)
/* 1104 */ addiu  $a0, $zero, 0x3
/* 1108 */ addiu  $a1, $zero, 0x2C
/* 110C */ lw     $t4, 0x0($t3)
/* 1110 */ addiu  $a2, $zero, 0x50
/* 1114 */ lw     $t9, 0x18($t4)  # gDLL_amseq[5]
/* 1118 */ jalr   $t9
/* 111C */ nop
/* 1120 */ lw     $gp, 0x28($sp)
/* 1124 */ addiu  $t5, $zero, 0x1
/* 1128 */ sh     $t5, 0xC($s0)
/* 112C */ lw     $t6, GOT_gDLL_animseq($gp)
/* 1130 */ lw     $a1, 0x68($sp)
/* 1134 */ addiu  $a0, $zero, 0x1
/* 1138 */ lw     $t6, 0x0($t6)
/* 113C */ addiu  $a2, $zero, -0x1
/* 1140 */ lw     $t0, 0x0($t6)
/* 1144 */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 1148 */ jalr   $t9
/* 114C */ nop
/* 1150 */ lw     $gp, 0x28($sp)
/* 1154 */ addiu  $t7, $zero, 0x7
/* 1158 */ b      .L130C
/* 115C */ sb     $t7, 0x1B($s0)
.L1160:
/* 1160 */ lw     $t9, GOT_bitTableSet($gp)
/* 1164 */ addiu  $a0, $zero, 0x143
/* 1168 */ or     $a1, $zero, $zero
/* 116C */ jalr   $t9
/* 1170 */ nop
/* 1174 */ lw     $gp, 0x28($sp)
/* 1178 */ addiu  $t8, $zero, 0x8
/* 117C */ sb     $t8, 0x1B($s0)
/* 1180 */ lw     $a0, 0x60($sp)
/* 1184 */ addiu  $a1, $zero, 0x8
/* 1188 */ addiu  $a2, $zero, 0x1
/* 118C */ lw     $t2, 0x68($a0)
/* 1190 */ lw     $t3, 0x0($t2)
/* 1194 */ lw     $t9, 0xA0($t3)
/* 1198 */ jalr   $t9
/* 119C */ nop
/* 11A0 */ lw     $gp, 0x28($sp)
/* 11A4 */ addiu  $a0, $zero, 0xB
/* 11A8 */ addiu  $a1, $zero, 0x5
/* 11AC */ lw     $t4, GOT_gDLL_gameplay($gp)
/* 11B0 */ lw     $t4, 0x0($t4)
/* 11B4 */ lw     $t5, 0x0($t4)
/* 11B8 */ lw     $t9, 0x44($t5)  # gDLL_gameplay[16]
/* 11BC */ jalr   $t9
/* 11C0 */ nop
/* 11C4 */ b      .L130C
/* 11C8 */ lw     $gp, 0x28($sp)
.L11CC:
/* 11CC */ lw     $t9, GOT_bitTableGet($gp)
/* 11D0 */ addiu  $a0, $zero, 0xFD
/* 11D4 */ jalr   $t9
/* 11D8 */ nop
/* 11DC */ bnez   $v0, .L11FC
/* 11E0 */ lw     $gp, 0x28($sp)
/* 11E4 */ lw     $t9, GOT_bitTableSet($gp)
/* 11E8 */ addiu  $a0, $zero, 0xFD
/* 11EC */ addiu  $a1, $zero, 0x1
/* 11F0 */ jalr   $t9
/* 11F4 */ nop
/* 11F8 */ lw     $gp, 0x28($sp)
.L11FC:
/* 11FC */ lw     $t9, GOT_bitTableSet($gp)
/* 1200 */ addiu  $a0, $zero, 0x127
/* 1204 */ or     $a1, $zero, $zero
/* 1208 */ jalr   $t9
/* 120C */ nop
/* 1210 */ lw     $gp, 0x28($sp)
/* 1214 */ addiu  $a0, $zero, 0x129
/* 1218 */ or     $a1, $zero, $zero
/* 121C */ lw     $t9, GOT_bitTableSet($gp)
/* 1220 */ jalr   $t9
/* 1224 */ nop
/* 1228 */ lw     $gp, 0x28($sp)
/* 122C */ addiu  $t6, $zero, 0xA
/* 1230 */ b      .L130C
/* 1234 */ sb     $t6, 0x1B($s0)
.L1238:
/* 1238 */ addiu  $t0, $zero, -0x1
/* 123C */ addiu  $t7, $zero, 0x190
/* 1240 */ sb     $zero, 0x1B($s0)
/* 1244 */ sh     $zero, 0x10($s0)
/* 1248 */ sh     $zero, 0x12($s0)
/* 124C */ sh     $zero, 0x16($s0)
/* 1250 */ sh     $t0, 0x18($s0)
/* 1254 */ sh     $zero, 0x4($s0)
/* 1258 */ sb     $zero, 0x1A($s0)
/* 125C */ sb     $zero, 0x1C($s0)
/* 1260 */ sh     $t7, 0x2($s0)
/* 1264 */ lw     $t9, GOT_bitTableSet($gp)
/* 1268 */ addiu  $a0, $zero, 0x129
/* 126C */ addiu  $a1, $zero, 0x1
/* 1270 */ jalr   $t9
/* 1274 */ nop
/* 1278 */ lw     $gp, 0x28($sp)
/* 127C */ addiu  $a0, $zero, 0x126
/* 1280 */ addiu  $a1, $zero, 0x1
/* 1284 */ lw     $t9, GOT_bitTableSet($gp)
/* 1288 */ jalr   $t9
/* 128C */ nop
/* 1290 */ lw     $gp, 0x28($sp)
/* 1294 */ addiu  $a0, $zero, 0x127
/* 1298 */ addiu  $a1, $zero, 0x1
/* 129C */ lw     $t9, GOT_bitTableSet($gp)
/* 12A0 */ jalr   $t9
/* 12A4 */ nop
/* 12A8 */ lw     $gp, 0x28($sp)
/* 12AC */ addiu  $a0, $zero, 0x1012
/* 12B0 */ addiu  $a1, $zero, 0x1
/* 12B4 */ lw     $t9, GOT_dllLoad($gp)
/* 12B8 */ jalr   $t9
/* 12BC */ nop
/* 12C0 */ addiu  $t8, $zero, -0x1
/* 12C4 */ sw     $v0, 0x48($sp)
/* 12C8 */ sw     $t8, 0x10($sp)
/* 12CC */ sw     $zero, 0x14($sp)
/* 12D0 */ lw     $t1, 0x0($v0)
/* 12D4 */ lw     $gp, 0x28($sp)
/* 12D8 */ lw     $a0, 0x68($sp)
/* 12DC */ lw     $t9, 0x4($t1)
/* 12E0 */ addiu  $a1, $zero, 0x2
/* 12E4 */ or     $a2, $zero, $zero
/* 12E8 */ jalr   $t9
/* 12EC */ addiu  $a3, $zero, 0x402
/* 12F0 */ lw     $gp, 0x28($sp)
/* 12F4 */ sh     $v0, 0xE($s0)
/* 12F8 */ lw     $a0, 0x48($sp)
/* 12FC */ lw     $t9, GOT_dllFree($gp)
/* 1300 */ jalr   $t9
/* 1304 */ nop
/* 1308 */ lw     $gp, 0x28($sp)
.L130C:
/* 130C */ lw     $ra, 0x2C($sp)
.L1310:
/* 1310 */ lw     $s0, 0x24($sp)
/* 1314 */ addiu  $sp, $sp, 0x68
/* 1318 */ jr     $ra
/* 131C */ nop

# export 2
glabel ECSH_Shrine_update
/* 1320 */ sw     $a0, 0x0($sp)
/* 1324 */ jr     $ra
/* 1328 */ nop

# export 3
glabel ECSH_Shrine_print
/* 132C */ lui    $gp, 0x0
/* 1330 */ ori    $gp, $gp, 0x0
/* 1334 */ nop
/* 1338 */ addiu  $sp, $sp, -0x28
/* 133C */ sw     $ra, 0x24($sp)
/* 1340 */ sw     $gp, 0x20($sp)
/* 1344 */ lb     $t6, 0x3F($sp)
/* 1348 */ lw     $t7, 0x38($sp)
/* 134C */ lui    $at, 0x3F80
/* 1350 */ beql   $t6, $zero, .L1374
/* 1354 */ lw     $ra, 0x24($sp)
/* 1358 */ lw     $t9, GOT_objDrawModel($gp)
/* 135C */ mtc1   $at, $f18
/* 1360 */ sw     $t7, 0x10($sp)
/* 1364 */ jalr   $t9
/* 1368 */ swc1   $f18, 0x14($sp)
/* 136C */ lw     $gp, 0x20($sp)
/* 1370 */ lw     $ra, 0x24($sp)
.L1374:
/* 1374 */ addiu  $sp, $sp, 0x28
/* 1378 */ jr     $ra
/* 137C */ nop

# export 4
glabel ECSH_Shrine_free
/* 1380 */ lui    $gp, 0x0
/* 1384 */ ori    $gp, $gp, 0x0
/* 1388 */ nop
/* 138C */ addiu  $sp, $sp, -0x20
/* 1390 */ sw     $ra, 0x1C($sp)
/* 1394 */ sw     $gp, 0x18($sp)
/* 1398 */ sw     $a0, 0x20($sp)
/* 139C */ sw     $a1, 0x24($sp)
/* 13A0 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 13A4 */ lw     $a0, 0x20($sp)
/* 13A8 */ addiu  $a1, $zero, 0xD
/* 13AC */ jalr   $t9
/* 13B0 */ nop
/* 13B4 */ lw     $gp, 0x18($sp)
/* 13B8 */ lw     $a0, 0x20($sp)
/* 13BC */ lw     $t6, GOT_gDLL_modgfx($gp)
/* 13C0 */ lw     $t6, 0x0($t6)
/* 13C4 */ lw     $t7, 0x0($t6)
/* 13C8 */ lw     $t9, 0x18($t7)  # gDLL_modgfx[5]
/* 13CC */ jalr   $t9
/* 13D0 */ nop
/* 13D4 */ lw     $gp, 0x18($sp)
/* 13D8 */ addiu  $a0, $zero, 0x3
/* 13DC */ or     $a1, $zero, $zero
/* 13E0 */ lw     $t8, GOT_gDLL_amseq($gp)
/* 13E4 */ lw     $t8, 0x0($t8)
/* 13E8 */ lw     $t0, 0x0($t8)
/* 13EC */ lw     $t9, 0x38($t0)  # gDLL_amseq[13]
/* 13F0 */ jalr   $t9
/* 13F4 */ nop
/* 13F8 */ lw     $gp, 0x18($sp)
/* 13FC */ addiu  $a0, $zero, 0x2
/* 1400 */ or     $a1, $zero, $zero
/* 1404 */ lw     $t1, GOT_gDLL_amseq($gp)
/* 1408 */ lw     $t1, 0x0($t1)
/* 140C */ lw     $t2, 0x0($t1)
/* 1410 */ lw     $t9, 0x38($t2)  # gDLL_amseq[13]
/* 1414 */ jalr   $t9
/* 1418 */ nop
/* 141C */ lw     $gp, 0x18($sp)
/* 1420 */ lw     $ra, 0x1C($sp)
/* 1424 */ addiu  $sp, $sp, 0x20
/* 1428 */ jr     $ra
/* 142C */ nop

# export 5
glabel ECSH_Shrine_getModelFlags
/* 1430 */ sw     $a0, 0x0($sp)
/* 1434 */ or     $v0, $zero, $zero
/* 1438 */ jr     $ra
/* 143C */ nop

# export 6
glabel ECSH_Shrine_getStateSize
/* 1440 */ sw     $a0, 0x0($sp)
/* 1444 */ sw     $a1, 0x4($sp)
/* 1448 */ addiu  $v0, $zero, 0x1E
/* 144C */ jr     $ra
/* 1450 */ nop

# Export for the cups: field 0x10 of the running shrine.
# export 7
glabel ECSH_Shrine_getStage
/* 1454 */ lui    $gp, 0x0
/* 1458 */ ori    $gp, $gp, 0x0
/* 145C */ nop
/* 1460 */ lw     $v1, GOT_data($gp)
/* 1464 */ lw     $v1, %lo(data_40)($v1)
/* 1468 */ beqz   $v1, .L147C
/* 146C */ nop
/* 1470 */ lw     $v0, 0xB8($v1)
/* 1474 */ lh     $t6, 0x10($v0)
/* 1478 */ sh     $t6, 0x0($a0)
.L147C:
/* 147C */ jr     $ra
/* 1480 */ nop

# Export: target position of a cup after the shuffling so far.
# export 8
glabel ECSH_Shrine_getCupPos
/* 1484 */ lui    $gp, 0x0
/* 1488 */ ori    $gp, $gp, 0x0
/* 148C */ nop
/* 1490 */ sw     $a0, 0x0($sp)
/* 1494 */ andi   $t6, $a0, 0xFF
/* 1498 */ or     $a0, $t6, $zero
/* 149C */ lw     $t7, GOT_data($gp)
/* 14A0 */ lw     $t7, %lo(data_40)($t7)
/* 14A4 */ beqz   $t7, .L14EC
/* 14A8 */ nop
/* 14AC */ lw     $t9, GOT_data($gp)
/* 14B0 */ sll    $t8, $a0, 1
/* 14B4 */ lw     $v1, GOT_data($gp)
/* 14B8 */ addiu  $t9, $t9, %lo(data_30)
/* 14BC */ addu   $v0, $t8, $t9
/* 14C0 */ lh     $t1, 0x0($v0)
/* 14C4 */ addiu  $v1, $v1, %lo(data_0)
/* 14C8 */ sll    $t2, $t1, 3
/* 14CC */ addu   $t3, $v1, $t2
/* 14D0 */ lwc1   $f4, 0x0($t3)
/* 14D4 */ swc1   $f4, 0x0($a1)
/* 14D8 */ lh     $t5, 0x0($v0)
/* 14DC */ sll    $t6, $t5, 3
/* 14E0 */ addu   $t7, $v1, $t6
/* 14E4 */ lwc1   $f6, 0x4($t7)
/* 14E8 */ swc1   $f6, 0x0($a2)
.L14EC:
/* 14EC */ jr     $ra
/* 14F0 */ nop

# Export: state 0x16 and the number of the cup with the prize (0x1A).
# export 9
glabel ECSH_Shrine_getCupState
/* 14F4 */ lui    $gp, 0x0
/* 14F8 */ ori    $gp, $gp, 0x0
/* 14FC */ nop
/* 1500 */ lw     $v1, GOT_data($gp)
/* 1504 */ lw     $v1, %lo(data_40)($v1)
/* 1508 */ beqz   $v1, .L1524
/* 150C */ nop
/* 1510 */ lw     $v0, 0xB8($v1)
/* 1514 */ lbu    $t6, 0x1A($v0)
/* 1518 */ sb     $t6, 0x0($a1)
/* 151C */ lh     $t7, 0x16($v0)
/* 1520 */ sw     $t7, 0x0($a0)
.L1524:
/* 1524 */ jr     $ra
/* 1528 */ nop

# Export: a cup writes its position back.
# export 10
glabel ECSH_Shrine_setCupPos
/* 152C */ lui    $gp, 0x0
/* 1530 */ ori    $gp, $gp, 0x0
/* 1534 */ nop
/* 1538 */ sw     $a0, 0x0($sp)
/* 153C */ andi   $t6, $a0, 0xFF
/* 1540 */ mtc1   $a1, $f12
/* 1544 */ mtc1   $a2, $f14
/* 1548 */ or     $a0, $t6, $zero
/* 154C */ lw     $t7, GOT_data($gp)
/* 1550 */ lw     $t7, %lo(data_40)($t7)
/* 1554 */ beqz   $t7, .L1588
/* 1558 */ nop
/* 155C */ lw     $t9, GOT_data($gp)
/* 1560 */ sll    $t8, $a0, 1
/* 1564 */ lw     $t4, GOT_data($gp)
/* 1568 */ addiu  $t9, $t9, %lo(data_30)
/* 156C */ addu   $t0, $t8, $t9
/* 1570 */ lh     $t2, 0x0($t0)
/* 1574 */ addiu  $t4, $t4, %lo(data_0)
/* 1578 */ sll    $t3, $t2, 3
/* 157C */ addu   $v0, $t3, $t4
/* 1580 */ swc1   $f12, 0x0($v0)
/* 1584 */ swc1   $f14, 0x4($v0)
.L1588:
/* 1588 */ jr     $ra
/* 158C */ nop

# Export: notes if the chosen cup is the right one.
# export 11
glabel ECSH_Shrine_chooseCup
/* 1590 */ lui    $gp, 0x0
/* 1594 */ ori    $gp, $gp, 0x0
/* 1598 */ nop
/* 159C */ sw     $a0, 0x0($sp)
/* 15A0 */ andi   $t6, $a0, 0xFF
/* 15A4 */ or     $a0, $t6, $zero
/* 15A8 */ lw     $v1, GOT_data($gp)
/* 15AC */ lw     $v1, %lo(data_40)($v1)
/* 15B0 */ beqz   $v1, .L15D8
/* 15B4 */ nop
/* 15B8 */ lw     $v0, 0xB8($v1)
/* 15BC */ addiu  $t8, $zero, 0x1
/* 15C0 */ lbu    $t7, 0x1A($v0)
/* 15C4 */ bnel   $t7, $a0, .L15D8
/* 15C8 */ sh     $zero, 0x18($v0)
/* 15CC */ jr     $ra
/* 15D0 */ sh     $t8, 0x18($v0)
/* 15D4 */ sh     $zero, 0x18($v0)
.L15D8:
/* 15D8 */ jr     $ra
/* 15DC */ nop

# Sequence events: sky, music, camera, bits and the next state.
glabel ECSH_Shrine_seqCallback
/* 15E0 */ lui    $gp, 0x0
/* 15E4 */ ori    $gp, $gp, 0x0
/* 15E8 */ nop
/* 15EC */ addiu  $sp, $sp, -0x40
/* 15F0 */ sw     $s5, 0x34($sp)
/* 15F4 */ sw     $s1, 0x24($sp)
/* 15F8 */ or     $s1, $a0, $zero
/* 15FC */ or     $s5, $a2, $zero
/* 1600 */ sw     $ra, 0x3C($sp)
/* 1604 */ sw     $gp, 0x38($sp)
/* 1608 */ sw     $s4, 0x30($sp)
/* 160C */ sw     $s3, 0x2C($sp)
/* 1610 */ sw     $s2, 0x28($sp)
/* 1614 */ sw     $s0, 0x20($sp)
/* 1618 */ sw     $a1, 0x44($sp)
/* 161C */ sw     $a3, 0x4C($sp)
/* 1620 */ lw     $s0, 0xB8($s1)
/* 1624 */ addiu  $t6, $zero, -0x1
/* 1628 */ sh     $t6, 0x7A($s5)
/* 162C */ sb     $zero, 0x62($s5)
/* 1630 */ lh     $v0, 0xC($s0)
/* 1634 */ beql   $v0, $zero, .L16B8
/* 1638 */ lbu    $t3, 0x98($s5)
/* 163C */ lh     $t7, 0xA($s0)
/* 1640 */ addu   $t8, $t7, $v0
/* 1644 */ sh     $t8, 0xA($s0)
/* 1648 */ lh     $v1, 0xA($s0)
/* 164C */ slti   $at, $v1, 0x2
/* 1650 */ beql   $at, $zero, .L1674
/* 1654 */ slti   $at, $v1, 0x46
/* 1658 */ bgtz   $v0, .L1670
/* 165C */ addiu  $t9, $zero, 0x1
/* 1660 */ sh     $t9, 0xA($s0)
/* 1664 */ lh     $v1, 0xA($s0)
/* 1668 */ b      .L1690
/* 166C */ sh     $zero, 0xC($s0)
.L1670:
/* 1670 */ slti   $at, $v1, 0x46
.L1674:
/* 1674 */ bnez   $at, .L1690
/* 1678 */ nop
/* 167C */ bltz   $v0, .L1690
/* 1680 */ addiu  $t0, $zero, 0x46
/* 1684 */ sh     $t0, 0xA($s0)
/* 1688 */ lh     $v1, 0xA($s0)
/* 168C */ sh     $zero, 0xC($s0)
.L1690:
/* 1690 */ lw     $t1, GOT_gDLL_amseq($gp)
/* 1694 */ addiu  $a0, $zero, 0x3
/* 1698 */ andi   $a1, $v1, 0xFF
/* 169C */ lw     $t1, 0x0($t1)
/* 16A0 */ lw     $t2, 0x0($t1)
/* 16A4 */ lw     $t9, 0x38($t2)  # gDLL_amseq[13]
/* 16A8 */ jalr   $t9
/* 16AC */ nop
/* 16B0 */ lw     $gp, 0x38($sp)
/* 16B4 */ lbu    $t3, 0x98($s5)
.L16B8:
/* 16B8 */ or     $s3, $zero, $zero
/* 16BC */ blezl  $t3, .L1918
/* 16C0 */ or     $v0, $zero, $zero
/* 16C4 */ lw     $s4, GOT_data($gp)
/* 16C8 */ or     $s2, $s5, $zero
/* 16CC */ addiu  $s4, $s4, %lo(data_3C)
/* 16D0 */ lbu    $v0, 0x8E($s2)
.L16D4:
/* 16D4 */ beqz   $v0, .L18F8
/* 16D8 */ addiu  $t4, $v0, -0x1
/* 16DC */ sltiu  $at, $t4, 0xD
/* 16E0 */ beql   $at, $zero, .L18FC
/* 16E4 */ sb     $zero, 0x8E($s2)
/* 16E8 */ lw     $at, GOT_ro($gp)
/* 16EC */ sll    $t4, $t4, 2
/* 16F0 */ addu   $at, $at, $t4
/* 16F4 */ lw     $t4, %lo(jtbl_54)($at)
/* 16F8 */ addu   $t4, $t4, $gp
/* 16FC */ jr     $t4
/* 1700 */ nop
.L1704:
/* 1704 */ lw     $t9, GOT_envFxActionStart($gp)
/* 1708 */ or     $a0, $s1, $zero
/* 170C */ or     $a1, $s1, $zero
/* 1710 */ addiu  $a2, $zero, 0xCB
/* 1714 */ jalr   $t9
/* 1718 */ or     $a3, $zero, $zero
/* 171C */ b      .L18F8
/* 1720 */ lw     $gp, 0x38($sp)
.L1724:
/* 1724 */ lw     $v0, GOT_D_80092A7C($gp)
/* 1728 */ addiu  $at, $zero, -0x1
/* 172C */ or     $a1, $s1, $zero
/* 1730 */ lw     $v0, 0x0($v0)
/* 1734 */ or     $a0, $s1, $zero
/* 1738 */ bne    $v0, $at, .L175C
/* 173C */ nop
/* 1740 */ lw     $t9, GOT_envFxActionStart($gp)
/* 1744 */ or     $a0, $s1, $zero
/* 1748 */ addiu  $a2, $zero, 0x14
/* 174C */ jalr   $t9
/* 1750 */ or     $a3, $zero, $zero
/* 1754 */ b      .L18F8
/* 1758 */ lw     $gp, 0x38($sp)
.L175C:
/* 175C */ lw     $t9, GOT_envFxActionStart($gp)
/* 1760 */ or     $a1, $s1, $zero
/* 1764 */ andi   $a2, $v0, 0xFFFF
/* 1768 */ jalr   $t9
/* 176C */ or     $a3, $zero, $zero
/* 1770 */ b      .L18F8
/* 1774 */ lw     $gp, 0x38($sp)
.L1778:
/* 1778 */ addiu  $t5, $zero, 0x1
/* 177C */ b      .L18F8
/* 1780 */ sb     $t5, 0x1C($s0)
.L1784:
/* 1784 */ lw     $t9, GOT_bitTableSet($gp)
/* 1788 */ addiu  $a0, $zero, 0x143
/* 178C */ or     $a1, $zero, $zero
/* 1790 */ jalr   $t9
/* 1794 */ nop
/* 1798 */ lw     $gp, 0x38($sp)
/* 179C */ addiu  $t6, $zero, 0x2
/* 17A0 */ sb     $t6, 0x1C($s0)
/* 17A4 */ lw     $t9, GOT_bitTableSet($gp)
/* 17A8 */ addiu  $a0, $zero, 0x129
/* 17AC */ addiu  $a1, $zero, 0x1
/* 17B0 */ jalr   $t9
/* 17B4 */ nop
/* 17B8 */ b      .L18F8
/* 17BC */ lw     $gp, 0x38($sp)
.L17C0:
/* 17C0 */ addiu  $t7, $zero, 0x7
/* 17C4 */ addiu  $t8, $zero, 0x3
/* 17C8 */ sb     $t7, 0x1B($s0)
/* 17CC */ sb     $t8, 0x1C($s0)
/* 17D0 */ lw     $t9, GOT_bitTableSet($gp)
/* 17D4 */ addiu  $a0, $zero, 0x129
/* 17D8 */ addiu  $a1, $zero, 0x1
/* 17DC */ jalr   $t9
/* 17E0 */ nop
/* 17E4 */ b      .L18F8
/* 17E8 */ lw     $gp, 0x38($sp)
.L17EC:
/* 17EC */ lw     $t9, GOT_bitTableSet($gp)
/* 17F0 */ addiu  $a0, $zero, 0x143
/* 17F4 */ addiu  $a1, $zero, 0x1
/* 17F8 */ jalr   $t9
/* 17FC */ nop
/* 1800 */ b      .L18F8
/* 1804 */ lw     $gp, 0x38($sp)
.L1808:
/* 1808 */ lw     $t9, GOT_bitTableSet($gp)
/* 180C */ addiu  $a0, $zero, 0x143
/* 1810 */ or     $a1, $zero, $zero
/* 1814 */ jalr   $t9
/* 1818 */ nop
/* 181C */ lw     $gp, 0x38($sp)
/* 1820 */ addiu  $t0, $zero, -0x3
/* 1824 */ b      .L18F8
/* 1828 */ sh     $t0, 0xC($s0)
.L182C:
/* 182C */ lw     $t9, GOT_bitTableSet($gp)
/* 1830 */ addiu  $a0, $zero, 0x128
/* 1834 */ addiu  $a1, $zero, 0x1
/* 1838 */ jalr   $t9
/* 183C */ nop
/* 1840 */ lw     $t1, 0x0($s4)
/* 1844 */ lw     $gp, 0x38($sp)
/* 1848 */ bnel   $t1, $zero, .L18FC
/* 184C */ sb     $zero, 0x8E($s2)
/* 1850 */ lw     $t9, GOT_blockTexFind($gp)
/* 1854 */ addiu  $a0, $zero, 0x1
/* 1858 */ jalr   $t9
/* 185C */ nop
/* 1860 */ lw     $gp, 0x38($sp)
/* 1864 */ b      .L18F8
/* 1868 */ sw     $v0, 0x0($s4)
.L186C:
/* 186C */ lw     $t9, GOT_bitTableSet($gp)
/* 1870 */ addiu  $a0, $zero, 0x127
/* 1874 */ addiu  $a1, $zero, 0x1
/* 1878 */ jalr   $t9
/* 187C */ nop
/* 1880 */ b      .L18F8
/* 1884 */ lw     $gp, 0x38($sp)
.L1888:
/* 1888 */ lw     $t4, GOT_gDLL_amseq($gp)
/* 188C */ addiu  $t2, $zero, 0x64
/* 1890 */ sh     $t2, 0xA($s0)
/* 1894 */ lbu    $a3, 0xB($s0)
/* 1898 */ lw     $t4, 0x0($t4)
/* 189C */ sw     $zero, 0x10($sp)
/* 18A0 */ sll    $t9, $a3, 16
/* 18A4 */ lw     $t5, 0x0($t4)
/* 18A8 */ sra    $a3, $t9, 16
/* 18AC */ addiu  $a0, $zero, 0x3
/* 18B0 */ lw     $t9, 0x18($t5)  # gDLL_amseq[5]
/* 18B4 */ addiu  $a1, $zero, 0x30
/* 18B8 */ addiu  $a2, $zero, 0x50
/* 18BC */ jalr   $t9
/* 18C0 */ nop
/* 18C4 */ b      .L18F8
/* 18C8 */ lw     $gp, 0x38($sp)
.L18CC:
/* 18CC */ lw     $t6, GOT_gDLL_animseq($gp)
/* 18D0 */ addiu  $a0, $zero, 0x5A
/* 18D4 */ addiu  $a1, $zero, 0x64
/* 18D8 */ lw     $t6, 0x0($t6)
/* 18DC */ or     $a2, $zero, $zero
/* 18E0 */ addiu  $a3, $zero, 0x50
/* 18E4 */ lw     $t7, 0x0($t6)
/* 18E8 */ lw     $t9, 0x50($t7)  # gDLL_animseq[19]
/* 18EC */ jalr   $t9
/* 18F0 */ nop
/* 18F4 */ lw     $gp, 0x38($sp)
.L18F8:
/* 18F8 */ sb     $zero, 0x8E($s2)
.L18FC:
/* 18FC */ lbu    $t8, 0x98($s5)
/* 1900 */ addiu  $s3, $s3, 0x1
/* 1904 */ addiu  $s2, $s2, 0x1
/* 1908 */ slt    $at, $s3, $t8
/* 190C */ bnel   $at, $zero, .L16D4
/* 1910 */ lbu    $v0, 0x8E($s2)
/* 1914 */ or     $v0, $zero, $zero
.L1918:
/* 1918 */ lw     $ra, 0x3C($sp)
/* 191C */ lw     $s0, 0x20($sp)
/* 1920 */ lw     $s1, 0x24($sp)
/* 1924 */ lw     $s2, 0x28($sp)
/* 1928 */ lw     $s3, 0x2C($sp)
/* 192C */ lw     $s4, 0x30($sp)
/* 1930 */ lw     $s5, 0x34($sp)
/* 1934 */ jr     $ra
/* 1938 */ addiu  $sp, $sp, 0x40

# Messages 0x30005 and 0x30006 set field 0x08 to -3 or 16.
glabel ECSH_Shrine_handleMessages
/* 193C */ lui    $gp, 0x0
/* 1940 */ ori    $gp, $gp, 0x0
/* 1944 */ nop
/* 1948 */ addiu  $sp, $sp, -0x58
/* 194C */ sw     $fp, 0x38($sp)
/* 1950 */ sw     $s7, 0x30($sp)
/* 1954 */ sw     $s6, 0x2C($sp)
/* 1958 */ sw     $s5, 0x28($sp)
/* 195C */ or     $s5, $a0, $zero
/* 1960 */ addiu  $s6, $sp, 0x50
/* 1964 */ addiu  $s7, $sp, 0x54
/* 1968 */ addiu  $fp, $sp, 0x4C
/* 196C */ sw     $ra, 0x3C($sp)
/* 1970 */ sw     $gp, 0x34($sp)
/* 1974 */ sw     $s4, 0x24($sp)
/* 1978 */ sw     $s3, 0x20($sp)
/* 197C */ sw     $s2, 0x1C($sp)
/* 1980 */ sw     $s1, 0x18($sp)
/* 1984 */ sw     $s0, 0x14($sp)
/* 1988 */ lw     $t9, GOT_objPopMessage($gp)
/* 198C */ lw     $s0, 0xB8($s5)
/* 1990 */ sw     $zero, 0x4C($sp)
/* 1994 */ or     $a0, $s5, $zero
/* 1998 */ or     $a1, $s6, $zero
/* 199C */ or     $a2, $s7, $zero
/* 19A0 */ jalr   $t9
/* 19A4 */ or     $a3, $fp, $zero
/* 19A8 */ beqz   $v0, .L1A10
/* 19AC */ lw     $gp, 0x34($sp)
/* 19B0 */ lui    $s2, 0x3
/* 19B4 */ lui    $s1, 0x3
/* 19B8 */ ori    $s1, $s1, 0x5
/* 19BC */ ori    $s2, $s2, 0x6
/* 19C0 */ addiu  $s4, $zero, -0x3
/* 19C4 */ addiu  $s3, $zero, 0x10
.L19C8:
/* 19C8 */ lw     $v0, 0x50($sp)
/* 19CC */ or     $a0, $s5, $zero
/* 19D0 */ beq    $v0, $s1, .L19E8
/* 19D4 */ nop
/* 19D8 */ beql   $v0, $s2, .L19F4
/* 19DC */ sh     $s3, 0x8($s0)
/* 19E0 */ b      .L19F4
/* 19E4 */ nop
.L19E8:
/* 19E8 */ b      .L19F4
/* 19EC */ sh     $s4, 0x8($s0)
/* 19F0 */ sh     $s3, 0x8($s0)
.L19F4:
/* 19F4 */ lw     $t9, GOT_objPopMessage($gp)
/* 19F8 */ or     $a1, $s6, $zero
/* 19FC */ or     $a2, $s7, $zero
/* 1A00 */ jalr   $t9
/* 1A04 */ or     $a3, $fp, $zero
/* 1A08 */ bnez   $v0, .L19C8
/* 1A0C */ lw     $gp, 0x34($sp)
.L1A10:
/* 1A10 */ lw     $ra, 0x3C($sp)
/* 1A14 */ lw     $s0, 0x14($sp)
/* 1A18 */ lw     $s1, 0x18($sp)
/* 1A1C */ lw     $s2, 0x1C($sp)
/* 1A20 */ lw     $s3, 0x20($sp)
/* 1A24 */ lw     $s4, 0x24($sp)
/* 1A28 */ lw     $s5, 0x28($sp)
/* 1A2C */ lw     $s6, 0x2C($sp)
/* 1A30 */ lw     $s7, 0x30($sp)
/* 1A34 */ lw     $fp, 0x38($sp)
/* 1A38 */ jr     $ra
/* 1A3C */ addiu  $sp, $sp, 0x58

dll_rodata
jtbl_0:
    .gpword .L5A8
    .gpword .L71C
    .gpword .L780
    .gpword .L7F0
    .gpword .L7F0
    .gpword .L7F0
    .gpword .L1048
    .gpword .L1160
    .gpword .L11CC
    .gpword .L1238
    .gpword .L130C
jtbl_2C:
    .gpword .LC94
    .gpword .LCA8
    .gpword .L894
    .gpword .L130C
    .gpword .LCB8
    .gpword .LCC8
    .gpword .L130C
    .gpword .L878
    .gpword .L840
    .gpword .L85C
jtbl_54:
    .gpword .L1704
    .gpword .L1724
    .gpword .L1778
    .gpword .L18F8
    .gpword .L1784
    .gpword .L17C0
    .gpword .L17EC
    .gpword .L1808
    .gpword .L186C
    .gpword .L182C
    .gpword .L1888
    .gpword .L18F8
    .gpword .L18CC
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_30:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
data_3C:
    .word 0x00000000
data_40:
    .word 0x00000000
data_44:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
