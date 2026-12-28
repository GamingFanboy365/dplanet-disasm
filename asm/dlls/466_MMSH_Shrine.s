# DLL 466 (id 0x8101): MMSH_Shrine (objects: MMSH_Shrine)
# text 0x1250, rodata 0x60, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   MMSH_Shrine_ctor
dll_dtor   MMSH_Shrine_dtor
dll_export MMSH_Shrine_setup  # 0
dll_export MMSH_Shrine_control  # 1
dll_export MMSH_Shrine_update  # 2
dll_export MMSH_Shrine_print  # 3
dll_export MMSH_Shrine_free  # 4
dll_export MMSH_Shrine_getModelFlags  # 5
dll_export MMSH_Shrine_getStateSize  # 6
dll_header_end

dll_got
got_import objAllocMessages, 0x10
got_import bitTableSet, 0x14
got_import dllLoad, 0x18
got_import dllFree, 0x1C
got_import objGetPlayer, 0x20
got_import gDLL_amseq, 0x24
got_import D_8008C950, 0x28
got_import objFindNearestInGroup, 0x2C
got_import vec3fDistance, 0x30
got_import gDLL_animseq, 0x34
got_import gDLL_modgfx, 0x38
got_import bitTableGet, 0x3C
got_import gDLL_gameplay, 0x40
got_import objDrawModel, 0x44
got_import D_80092A7C, 0x48
got_import envFxActionStart, 0x4C
got_import blockTexFind, 0x50
got_import gDLL_amsfx, 0x54
got_import joyGetButtons, 0x58
got_import objPopMessage, 0x5C
dll_gp_relocs
    .word MMSH_Shrine_setup
    .word MMSH_Shrine_control
    .word MMSH_Shrine_print
    .word MMSH_Shrine_free
    .word MMSH_Shrine_seqCallback
    .word MMSH_Shrine_handleMessages
dll_data_relocs
dll_got_end

dll_text

glabel MMSH_Shrine_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel MMSH_Shrine_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel MMSH_Shrine_setup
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
/* 0070 */ addiu  $t8, $t8, %lo(MMSH_Shrine_seqCallback)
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
/* 00A8 */ addiu  $a0, $zero, 0x12B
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
/* 00F0 */ addiu  $a0, $zero, 0x12D
/* 00F4 */ or     $a1, $zero, $zero
/* 00F8 */ lw     $t9, GOT_bitTableSet($gp)
/* 00FC */ jalr   $t9
/* 0100 */ nop
/* 0104 */ lw     $gp, 0x28($sp)
/* 0108 */ addiu  $t9, $zero, 0xC
/* 010C */ addiu  $t0, $zero, 0x1E
/* 0110 */ addiu  $t1, $zero, 0xC8
/* 0114 */ sh     $t9, 0x4($s0)
/* 0118 */ sh     $t0, 0x8($s0)
/* 011C */ sh     $t1, 0x2($s0)
/* 0120 */ sh     $zero, 0x6($s0)
/* 0124 */ sh     $zero, 0xA($s0)
/* 0128 */ sb     $zero, 0x12($s0)
/* 012C */ sb     $zero, 0x13($s0)
/* 0130 */ lw     $t9, GOT_dllLoad($gp)
/* 0134 */ addiu  $a0, $zero, 0x1012
/* 0138 */ addiu  $a1, $zero, 0x1
/* 013C */ jalr   $t9
/* 0140 */ nop
/* 0144 */ addiu  $t2, $zero, -0x1
/* 0148 */ sw     $v0, 0x30($sp)
/* 014C */ sw     $t2, 0x10($sp)
/* 0150 */ sw     $zero, 0x14($sp)
/* 0154 */ lw     $t3, 0x0($v0)
/* 0158 */ lw     $gp, 0x28($sp)
/* 015C */ or     $a0, $s1, $zero
/* 0160 */ lw     $t9, 0x4($t3)
/* 0164 */ addiu  $a1, $zero, 0x1
/* 0168 */ or     $a2, $zero, $zero
/* 016C */ jalr   $t9
/* 0170 */ addiu  $a3, $zero, 0x402
/* 0174 */ lw     $gp, 0x28($sp)
/* 0178 */ sh     $v0, 0xC($s0)
/* 017C */ lw     $a0, 0x30($sp)
/* 0180 */ lw     $t9, GOT_dllFree($gp)
/* 0184 */ jalr   $t9
/* 0188 */ nop
/* 018C */ lw     $gp, 0x28($sp)
/* 0190 */ addiu  $a0, $zero, 0x40
/* 0194 */ addiu  $a1, $zero, 0x1
/* 0198 */ lw     $t9, GOT_bitTableSet($gp)
/* 019C */ jalr   $t9
/* 01A0 */ nop
/* 01A4 */ lw     $gp, 0x28($sp)
/* 01A8 */ lw     $ra, 0x2C($sp)
/* 01AC */ lw     $s0, 0x20($sp)
/* 01B0 */ lw     $s1, 0x24($sp)
/* 01B4 */ jr     $ra
/* 01B8 */ addiu  $sp, $sp, 0x38

# export 1
glabel MMSH_Shrine_control
/* 01BC */ lui    $gp, 0x0
/* 01C0 */ ori    $gp, $gp, 0x0
/* 01C4 */ nop
/* 01C8 */ addiu  $sp, $sp, -0x50
/* 01CC */ sw     $ra, 0x24($sp)
/* 01D0 */ sw     $gp, 0x20($sp)
/* 01D4 */ sw     $s0, 0x1C($sp)
/* 01D8 */ sw     $a0, 0x50($sp)
/* 01DC */ lw     $t9, GOT_objGetPlayer($gp)
/* 01E0 */ lw     $t6, 0x50($sp)
/* 01E4 */ jalr   $t9
/* 01E8 */ lw     $s0, 0xB8($t6)
/* 01EC */ lw     $gp, 0x20($sp)
/* 01F0 */ lui    $at, 0x447A
/* 01F4 */ mtc1   $at, $f4
/* 01F8 */ lw     $t7, GOT_data($gp)
/* 01FC */ sw     $v0, 0x48($sp)
/* 0200 */ lw     $v0, 0x50($sp)
/* 0204 */ lbu    $t7, %lo(data_4)($t7)
/* 0208 */ swc1   $f4, 0x3C($sp)
/* 020C */ beqz   $t7, .L27C
/* 0210 */ nop
/* 0214 */ lwc1   $f6, 0xC($v0)
/* 0218 */ lwc1   $f8, 0x10($v0)
/* 021C */ lwc1   $f10, 0x14($v0)
/* 0220 */ lw     $t8, GOT_gDLL_amseq($gp)
/* 0224 */ swc1   $f6, 0x18($v0)
/* 0228 */ swc1   $f8, 0x1C($v0)
/* 022C */ swc1   $f10, 0x20($v0)
/* 0230 */ lw     $t8, 0x0($t8)
/* 0234 */ sw     $zero, 0x10($sp)
/* 0238 */ addiu  $a0, $zero, 0x2
/* 023C */ lw     $t9, 0x0($t8)
/* 0240 */ addiu  $a1, $zero, 0x2B
/* 0244 */ addiu  $a2, $zero, 0x50
/* 0248 */ lw     $t9, 0x18($t9)  # gDLL_amseq[5]
/* 024C */ addiu  $a3, $zero, 0x1
/* 0250 */ jalr   $t9
/* 0254 */ nop
/* 0258 */ lw     $gp, 0x20($sp)
/* 025C */ addiu  $a0, $zero, 0x127
/* 0260 */ addiu  $a1, $zero, 0x1
/* 0264 */ lw     $t9, GOT_bitTableSet($gp)
/* 0268 */ jalr   $t9
/* 026C */ nop
/* 0270 */ lw     $gp, 0x20($sp)
/* 0274 */ lw     $at, GOT_data($gp)
/* 0278 */ sb     $zero, %lo(data_4)($at)
.L27C:
/* 027C */ lw     $t9, GOT_text($gp)
/* 0280 */ lw     $a0, 0x50($sp)
/* 0284 */ addiu  $t9, $t9, %lo(MMSH_Shrine_handleMessages)
/* 0288 */ jalr   $t9
/* 028C */ nop
/* 0290 */ lh     $v1, 0x6($s0)
/* 0294 */ lw     $gp, 0x20($sp)
/* 0298 */ beql   $v1, $zero, .L310
/* 029C */ lh     $v0, 0xA($s0)
/* 02A0 */ lh     $t0, 0x4($s0)
/* 02A4 */ addiu  $t2, $zero, 0xC
/* 02A8 */ addu   $t1, $t0, $v1
/* 02AC */ sh     $t1, 0x4($s0)
/* 02B0 */ lh     $v0, 0x4($s0)
/* 02B4 */ slti   $at, $v0, 0xD
/* 02B8 */ beql   $at, $zero, .L2D4
/* 02BC */ slti   $at, $v0, 0x46
/* 02C0 */ sh     $t2, 0x4($s0)
/* 02C4 */ lh     $v0, 0x4($s0)
/* 02C8 */ b      .L2E8
/* 02CC */ sh     $zero, 0x6($s0)
/* 02D0 */ slti   $at, $v0, 0x46
.L2D4:
/* 02D4 */ bnez   $at, .L2E8
/* 02D8 */ addiu  $t3, $zero, 0x46
/* 02DC */ sh     $t3, 0x4($s0)
/* 02E0 */ lh     $v0, 0x4($s0)
/* 02E4 */ sh     $zero, 0x6($s0)
.L2E8:
/* 02E8 */ lw     $t4, GOT_gDLL_amseq($gp)
/* 02EC */ addiu  $a0, $zero, 0x2
/* 02F0 */ andi   $a1, $v0, 0xFF
/* 02F4 */ lw     $t4, 0x0($t4)
/* 02F8 */ lw     $t5, 0x0($t4)
/* 02FC */ lw     $t9, 0x38($t5)  # gDLL_amseq[13]
/* 0300 */ jalr   $t9
/* 0304 */ nop
/* 0308 */ lw     $gp, 0x20($sp)
/* 030C */ lh     $v0, 0xA($s0)
.L310:
/* 0310 */ beql   $v0, $zero, .L394
/* 0314 */ lh     $v0, 0x2($s0)
/* 0318 */ lh     $t6, 0x8($s0)
/* 031C */ addu   $t7, $t6, $v0
/* 0320 */ sh     $t7, 0x8($s0)
/* 0324 */ lh     $v1, 0x8($s0)
/* 0328 */ slti   $at, $v1, 0x2
/* 032C */ beql   $at, $zero, .L350
/* 0330 */ slti   $at, $v1, 0x46
/* 0334 */ bgtz   $v0, .L34C
/* 0338 */ addiu  $t8, $zero, 0x1
/* 033C */ sh     $t8, 0x8($s0)
/* 0340 */ lh     $v1, 0x8($s0)
/* 0344 */ b      .L36C
/* 0348 */ sh     $zero, 0xA($s0)
.L34C:
/* 034C */ slti   $at, $v1, 0x46
.L350:
/* 0350 */ bnez   $at, .L36C
/* 0354 */ nop
/* 0358 */ bltz   $v0, .L36C
/* 035C */ addiu  $t0, $zero, 0x46
/* 0360 */ sh     $t0, 0x8($s0)
/* 0364 */ lh     $v1, 0x8($s0)
/* 0368 */ sh     $zero, 0xA($s0)
.L36C:
/* 036C */ lw     $t1, GOT_gDLL_amseq($gp)
/* 0370 */ addiu  $a0, $zero, 0x3
/* 0374 */ andi   $a1, $v1, 0xFF
/* 0378 */ lw     $t1, 0x0($t1)
/* 037C */ lw     $t2, 0x0($t1)
/* 0380 */ lw     $t9, 0x38($t2)  # gDLL_amseq[13]
/* 0384 */ jalr   $t9
/* 0388 */ nop
/* 038C */ lw     $gp, 0x20($sp)
/* 0390 */ lh     $v0, 0x2($s0)
.L394:
/* 0394 */ blez   $v0, .L438
/* 0398 */ nop
/* 039C */ lw     $t3, GOT_D_8008C950($gp)
/* 03A0 */ lbu    $t3, 0x0($t3)
/* 03A4 */ subu   $t4, $v0, $t3
/* 03A8 */ sh     $t4, 0x2($s0)
/* 03AC */ lh     $t5, 0x2($s0)
/* 03B0 */ bgtzl  $t5, .L404
/* 03B4 */ lbu    $t1, 0xF($s0)
/* 03B8 */ lbu    $t6, 0x12($s0)
/* 03BC */ sh     $zero, 0x2($s0)
/* 03C0 */ bnel   $t6, $zero, .L404
/* 03C4 */ lbu    $t1, 0xF($s0)
/* 03C8 */ lw     $t7, GOT_gDLL_amseq($gp)
/* 03CC */ lh     $a3, 0x8($s0)
/* 03D0 */ sw     $zero, 0x10($sp)
/* 03D4 */ lw     $t7, 0x0($t7)
/* 03D8 */ addiu  $a0, $zero, 0x3
/* 03DC */ addiu  $a1, $zero, 0x2C
/* 03E0 */ lw     $t8, 0x0($t7)
/* 03E4 */ addiu  $a2, $zero, 0x50
/* 03E8 */ lw     $t9, 0x18($t8)  # gDLL_amseq[5]
/* 03EC */ jalr   $t9
/* 03F0 */ nop
/* 03F4 */ lw     $gp, 0x20($sp)
/* 03F8 */ addiu  $t0, $zero, 0x1
/* 03FC */ sb     $t0, 0x12($s0)
/* 0400 */ lbu    $t1, 0xF($s0)
.L404:
/* 0404 */ addiu  $at, $zero, 0x2
/* 0408 */ bnel   $t1, $at, .LB2C
/* 040C */ lw     $ra, 0x24($sp)
/* 0410 */ lh     $t2, 0x2($s0)
/* 0414 */ slti   $at, $t2, 0x29
/* 0418 */ beql   $at, $zero, .LB2C
/* 041C */ lw     $ra, 0x24($sp)
/* 0420 */ lbu    $t3, 0x13($s0)
/* 0424 */ addiu  $t4, $zero, 0x1
/* 0428 */ bnel   $t3, $zero, .LB2C
/* 042C */ lw     $ra, 0x24($sp)
/* 0430 */ b      .LB28
/* 0434 */ sb     $t4, 0x13($s0)
.L438:
/* 0438 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 043C */ addiu  $a0, $zero, 0x10
/* 0440 */ lw     $a1, 0x48($sp)
/* 0444 */ jalr   $t9
/* 0448 */ addiu  $a2, $sp, 0x3C
/* 044C */ beqz   $v0, .L5AC
/* 0450 */ lw     $gp, 0x20($sp)
/* 0454 */ lui    $at, 0x4396
/* 0458 */ mtc1   $at, $f18
/* 045C */ lwc1   $f16, 0x3C($sp)
/* 0460 */ lui    $at, 0x42C8
/* 0464 */ c.lt.s $f16, $f18
/* 0468 */ nop
/* 046C */ bc1fl  .L5B0
/* 0470 */ lbu    $t7, 0xF($s0)
/* 0474 */ mtc1   $at, $f14
/* 0478 */ lw     $t5, 0x48($sp)
/* 047C */ c.lt.s $f14, $f16
/* 0480 */ nop
/* 0484 */ bc1fl  .L5B0
/* 0488 */ lbu    $t7, 0xF($s0)
/* 048C */ lwc1   $f4, 0x14($v0)
/* 0490 */ lwc1   $f6, 0x14($t5)
/* 0494 */ mtc1   $zero, $f2
/* 0498 */ sub.s  $f0, $f4, $f6
/* 049C */ c.le.s $f0, $f2
/* 04A0 */ nop
/* 04A4 */ bc1fl  .L5B0
/* 04A8 */ lbu    $t7, 0xF($s0)
/* 04AC */ c.lt.s $f0, $f2
/* 04B0 */ lui    $at, 0xBF80
/* 04B4 */ bc1fl  .L4D0
/* 04B8 */ lh     $v1, 0x8($s0)
/* 04BC */ mtc1   $at, $f8
/* 04C0 */ nop
/* 04C4 */ mul.s  $f0, $f0, $f8
/* 04C8 */ nop
/* 04CC */ lh     $v1, 0x8($s0)
.L4D0:
/* 04D0 */ addiu  $v0, $zero, 0x1E
/* 04D4 */ lui    $at, 0x4348
/* 04D8 */ beq    $v0, $v1, .L4E8
/* 04DC */ sub.s  $f2, $f0, $f14
/* 04E0 */ sh     $v0, 0x8($s0)
/* 04E4 */ lh     $v1, 0x8($s0)
.L4E8:
/* 04E8 */ mtc1   $at, $f12
/* 04EC */ mtc1   $v1, $f10
/* 04F0 */ div.s  $f16, $f2, $f12
/* 04F4 */ cvt.s.w $f18, $f10
/* 04F8 */ mul.s  $f4, $f18, $f16
/* 04FC */ trunc.w.s $f6, $f4
/* 0500 */ mfc1   $v0, $f6
/* 0504 */ nop
/* 0508 */ sll    $t7, $v0, 16
/* 050C */ sra    $v0, $t7, 16
/* 0510 */ bgtz   $v0, .L51C
/* 0514 */ nop
/* 0518 */ addiu  $v0, $zero, 0x1
.L51C:
/* 051C */ lw     $t9, GOT_gDLL_amseq($gp)
/* 0520 */ swc1   $f2, 0x30($sp)
/* 0524 */ addiu  $a0, $zero, 0x3
/* 0528 */ lw     $t9, 0x0($t9)
/* 052C */ andi   $a1, $v0, 0xFF
/* 0530 */ lw     $t0, 0x0($t9)
/* 0534 */ lw     $t9, 0x38($t0)  # gDLL_amseq[13]
/* 0538 */ jalr   $t9
/* 053C */ nop
/* 0540 */ lui    $at, 0x4348
/* 0544 */ mtc1   $at, $f12
/* 0548 */ lwc1   $f2, 0x30($sp)
/* 054C */ lh     $t1, 0x4($s0)
/* 0550 */ lw     $gp, 0x20($sp)
/* 0554 */ sub.s  $f18, $f12, $f2
/* 0558 */ mtc1   $t1, $f8
/* 055C */ div.s  $f16, $f18, $f12
/* 0560 */ cvt.s.w $f10, $f8
/* 0564 */ mul.s  $f4, $f10, $f16
/* 0568 */ trunc.w.s $f6, $f4
/* 056C */ mfc1   $v0, $f6
/* 0570 */ nop
/* 0574 */ sll    $t3, $v0, 16
/* 0578 */ sra    $v0, $t3, 16
/* 057C */ bgtz   $v0, .L588
/* 0580 */ nop
/* 0584 */ addiu  $v0, $zero, 0x1
.L588:
/* 0588 */ lw     $t5, GOT_gDLL_amseq($gp)
/* 058C */ addiu  $a0, $zero, 0x2
/* 0590 */ andi   $a1, $v0, 0xFF
/* 0594 */ lw     $t5, 0x0($t5)
/* 0598 */ lw     $t6, 0x0($t5)
/* 059C */ lw     $t9, 0x38($t6)  # gDLL_amseq[13]
/* 05A0 */ jalr   $t9
/* 05A4 */ nop
/* 05A8 */ lw     $gp, 0x20($sp)
.L5AC:
/* 05AC */ lbu    $t7, 0xF($s0)
.L5B0:
/* 05B0 */ sltiu  $at, $t7, 0xA
/* 05B4 */ beql   $at, $zero, .LB2C
/* 05B8 */ lw     $ra, 0x24($sp)
/* 05BC */ lw     $at, GOT_ro($gp)
/* 05C0 */ sll    $t7, $t7, 2
/* 05C4 */ addu   $at, $at, $t7
/* 05C8 */ lw     $t7, %lo(jtbl_0)($at)
/* 05CC */ addu   $t7, $t7, $gp
/* 05D0 */ jr     $t7
/* 05D4 */ nop
.L5D8:
/* 05D8 */ lw     $t9, GOT_vec3fDistance($gp)
/* 05DC */ lw     $a0, 0x50($sp)
/* 05E0 */ lw     $a1, 0x48($sp)
/* 05E4 */ addiu  $a0, $a0, 0x18
/* 05E8 */ jalr   $t9
/* 05EC */ addiu  $a1, $a1, 0x18
/* 05F0 */ lh     $t8, 0x0($s0)
/* 05F4 */ lw     $gp, 0x20($sp)
/* 05F8 */ addiu  $t0, $zero, 0x1
/* 05FC */ mtc1   $t8, $f8
/* 0600 */ nop
/* 0604 */ cvt.s.w $f18, $f8
/* 0608 */ c.lt.s $f0, $f18
/* 060C */ nop
/* 0610 */ bc1fl  .LB2C
/* 0614 */ lw     $ra, 0x24($sp)
/* 0618 */ sb     $t0, 0xF($s0)
/* 061C */ lw     $t9, GOT_bitTableSet($gp)
/* 0620 */ addiu  $a0, $zero, 0x129
/* 0624 */ or     $a1, $zero, $zero
/* 0628 */ jalr   $t9
/* 062C */ nop
/* 0630 */ lw     $gp, 0x20($sp)
/* 0634 */ addiu  $a0, $zero, 0x5E
/* 0638 */ or     $a1, $zero, $zero
/* 063C */ lw     $t1, GOT_gDLL_animseq($gp)
/* 0640 */ or     $a2, $zero, $zero
/* 0644 */ or     $a3, $zero, $zero
/* 0648 */ lw     $t1, 0x0($t1)
/* 064C */ lw     $t2, 0x0($t1)
/* 0650 */ lw     $t9, 0x50($t2)  # gDLL_animseq[19]
/* 0654 */ jalr   $t9
/* 0658 */ nop
/* 065C */ lw     $gp, 0x20($sp)
/* 0660 */ or     $a0, $zero, $zero
/* 0664 */ lw     $a1, 0x50($sp)
/* 0668 */ lw     $t3, GOT_gDLL_animseq($gp)
/* 066C */ addiu  $a2, $zero, -0x1
/* 0670 */ lw     $t3, 0x0($t3)
/* 0674 */ lw     $t4, 0x0($t3)
/* 0678 */ lw     $t9, 0x48($t4)  # gDLL_animseq[17]
/* 067C */ jalr   $t9
/* 0680 */ nop
/* 0684 */ lw     $gp, 0x20($sp)
/* 0688 */ addiu  $a0, $zero, 0x102B
/* 068C */ addiu  $a1, $zero, 0x1
/* 0690 */ lw     $t9, GOT_dllLoad($gp)
/* 0694 */ jalr   $t9
/* 0698 */ nop
/* 069C */ addiu  $t5, $zero, -0x1
/* 06A0 */ sw     $v0, 0x44($sp)
/* 06A4 */ sw     $t5, 0x10($sp)
/* 06A8 */ sw     $zero, 0x14($sp)
/* 06AC */ lw     $t6, 0x0($v0)
/* 06B0 */ lw     $gp, 0x20($sp)
/* 06B4 */ lw     $a0, 0x50($sp)
/* 06B8 */ lw     $t9, 0x4($t6)
/* 06BC */ addiu  $a1, $zero, 0x1
/* 06C0 */ or     $a2, $zero, $zero
/* 06C4 */ jalr   $t9
/* 06C8 */ addiu  $a3, $zero, 0x1
/* 06CC */ lw     $gp, 0x20($sp)
/* 06D0 */ lw     $a0, 0x44($sp)
/* 06D4 */ lw     $t9, GOT_dllFree($gp)
/* 06D8 */ jalr   $t9
/* 06DC */ nop
/* 06E0 */ lw     $gp, 0x20($sp)
/* 06E4 */ addiu  $a0, $zero, 0x102C
/* 06E8 */ addiu  $a1, $zero, 0x1
/* 06EC */ lw     $t9, GOT_dllLoad($gp)
/* 06F0 */ jalr   $t9
/* 06F4 */ nop
/* 06F8 */ addiu  $t7, $zero, -0x1
/* 06FC */ sw     $v0, 0x44($sp)
/* 0700 */ sw     $t7, 0x10($sp)
/* 0704 */ sw     $zero, 0x14($sp)
/* 0708 */ lw     $t8, 0x0($v0)
/* 070C */ lw     $gp, 0x20($sp)
/* 0710 */ lw     $a0, 0x50($sp)
/* 0714 */ lw     $t9, 0x4($t8)
/* 0718 */ or     $a1, $zero, $zero
/* 071C */ or     $a2, $zero, $zero
/* 0720 */ jalr   $t9
/* 0724 */ addiu  $a3, $zero, 0x1
/* 0728 */ lw     $gp, 0x20($sp)
/* 072C */ lw     $a0, 0x44($sp)
/* 0730 */ lw     $t9, GOT_dllFree($gp)
/* 0734 */ jalr   $t9
/* 0738 */ nop
/* 073C */ lw     $gp, 0x20($sp)
/* 0740 */ addiu  $a0, $zero, 0x126
/* 0744 */ or     $a1, $zero, $zero
/* 0748 */ lw     $t9, GOT_bitTableSet($gp)
/* 074C */ jalr   $t9
/* 0750 */ nop
/* 0754 */ lw     $gp, 0x20($sp)
/* 0758 */ addiu  $a0, $s0, 0xC
/* 075C */ lw     $t0, GOT_gDLL_modgfx($gp)
/* 0760 */ lw     $t0, 0x0($t0)
/* 0764 */ lw     $t1, 0x0($t0)
/* 0768 */ lw     $t9, 0x20($t1)  # gDLL_modgfx[7]
/* 076C */ jalr   $t9
/* 0770 */ nop
/* 0774 */ b      .LB28
/* 0778 */ lw     $gp, 0x20($sp)
.L77C:
/* 077C */ lbu    $t2, 0x10($s0)
/* 0780 */ addiu  $at, $zero, 0x1
/* 0784 */ addiu  $t3, $zero, 0x2
/* 0788 */ bnel   $t2, $at, .LB2C
/* 078C */ lw     $ra, 0x24($sp)
/* 0790 */ sb     $t3, 0xF($s0)
/* 0794 */ b      .LB28
/* 0798 */ sh     $zero, 0x2($s0)
.L79C:
/* 079C */ lw     $t4, GOT_gDLL_animseq($gp)
/* 07A0 */ addiu  $a0, $zero, 0x3
/* 07A4 */ lw     $a1, 0x50($sp)
/* 07A8 */ lw     $t4, 0x0($t4)
/* 07AC */ addiu  $a2, $zero, -0x1
/* 07B0 */ lw     $t5, 0x0($t4)
/* 07B4 */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 07B8 */ jalr   $t9
/* 07BC */ nop
/* 07C0 */ lw     $gp, 0x20($sp)
/* 07C4 */ addiu  $t6, $zero, 0x8
/* 07C8 */ b      .LB28
/* 07CC */ sb     $t6, 0xF($s0)
.L7D0:
/* 07D0 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 07D4 */ addiu  $a0, $zero, 0x5
/* 07D8 */ lw     $a1, 0x50($sp)
/* 07DC */ lw     $t7, 0x0($t7)
/* 07E0 */ addiu  $a2, $zero, -0x1
/* 07E4 */ lw     $t8, 0x0($t7)
/* 07E8 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 07EC */ jalr   $t9
/* 07F0 */ nop
/* 07F4 */ lw     $gp, 0x20($sp)
/* 07F8 */ addiu  $t0, $zero, 0x4
/* 07FC */ b      .LB28
/* 0800 */ sb     $t0, 0xF($s0)
.L804:
/* 0804 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 0808 */ addiu  $a0, $zero, 0x4
/* 080C */ lw     $a1, 0x50($sp)
/* 0810 */ lw     $t1, 0x0($t1)
/* 0814 */ addiu  $a2, $zero, -0x1
/* 0818 */ lw     $t2, 0x0($t1)
/* 081C */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 0820 */ jalr   $t9
/* 0824 */ nop
/* 0828 */ lw     $gp, 0x20($sp)
/* 082C */ addiu  $t3, $zero, 0x9
/* 0830 */ sb     $t3, 0xF($s0)
/* 0834 */ lw     $t6, GOT_gDLL_amseq($gp)
/* 0838 */ sh     $zero, 0x2($s0)
/* 083C */ lbu    $a3, 0x9($s0)
/* 0840 */ lw     $t6, 0x0($t6)
/* 0844 */ sw     $zero, 0x10($sp)
/* 0848 */ sll    $t4, $a3, 16
/* 084C */ lw     $t7, 0x0($t6)
/* 0850 */ sra    $a3, $t4, 16
/* 0854 */ addiu  $a0, $zero, 0x3
/* 0858 */ lw     $t9, 0x18($t7)  # gDLL_amseq[5]
/* 085C */ addiu  $a1, $zero, 0x35
/* 0860 */ addiu  $a2, $zero, 0x50
/* 0864 */ jalr   $t9
/* 0868 */ nop
/* 086C */ lw     $gp, 0x20($sp)
/* 0870 */ addiu  $t8, $zero, 0x1
/* 0874 */ b      .LB28
/* 0878 */ sh     $t8, 0xA($s0)
.L87C:
/* 087C */ lw     $t9, GOT_bitTableGet($gp)
/* 0880 */ addiu  $a0, $zero, 0x12A
/* 0884 */ jalr   $t9
/* 0888 */ nop
/* 088C */ beqz   $v0, .L8FC
/* 0890 */ lw     $gp, 0x20($sp)
/* 0894 */ lw     $t3, GOT_gDLL_amseq($gp)
/* 0898 */ addiu  $t0, $zero, 0x1
/* 089C */ sh     $t0, 0x8($s0)
/* 08A0 */ lw     $t3, 0x0($t3)
/* 08A4 */ lbu    $a3, 0x9($s0)
/* 08A8 */ sw     $zero, 0x10($sp)
/* 08AC */ lw     $t4, 0x0($t3)
/* 08B0 */ sll    $t1, $a3, 16
/* 08B4 */ sra    $a3, $t1, 16
/* 08B8 */ lw     $t9, 0x18($t4)  # gDLL_amseq[5]
/* 08BC */ addiu  $a0, $zero, 0x3
/* 08C0 */ addiu  $a1, $zero, 0x2C
/* 08C4 */ jalr   $t9
/* 08C8 */ addiu  $a2, $zero, 0x50
/* 08CC */ lw     $gp, 0x20($sp)
/* 08D0 */ addiu  $t5, $zero, 0x1
/* 08D4 */ sh     $t5, 0xA($s0)
/* 08D8 */ lw     $t9, GOT_bitTableSet($gp)
/* 08DC */ addiu  $a0, $zero, 0x129
/* 08E0 */ addiu  $a1, $zero, 0x1
/* 08E4 */ jalr   $t9
/* 08E8 */ nop
/* 08EC */ lw     $gp, 0x20($sp)
/* 08F0 */ addiu  $t6, $zero, 0x6
/* 08F4 */ b      .LB28
/* 08F8 */ sb     $t6, 0xF($s0)
.L8FC:
/* 08FC */ lw     $t9, GOT_bitTableSet($gp)
/* 0900 */ addiu  $a0, $zero, 0x126
/* 0904 */ or     $a1, $zero, $zero
/* 0908 */ jalr   $t9
/* 090C */ nop
/* 0910 */ lw     $gp, 0x20($sp)
/* 0914 */ lbu    $a3, 0x9($s0)
/* 0918 */ sw     $zero, 0x10($sp)
/* 091C */ lw     $t0, GOT_gDLL_amseq($gp)
/* 0920 */ sll    $t7, $a3, 16
/* 0924 */ sra    $a3, $t7, 16
/* 0928 */ lw     $t0, 0x0($t0)
/* 092C */ addiu  $a0, $zero, 0x3
/* 0930 */ addiu  $a1, $zero, 0x2C
/* 0934 */ lw     $t1, 0x0($t0)
/* 0938 */ addiu  $a2, $zero, 0x50
/* 093C */ lw     $t9, 0x18($t1)  # gDLL_amseq[5]
/* 0940 */ jalr   $t9
/* 0944 */ nop
/* 0948 */ lw     $gp, 0x20($sp)
/* 094C */ addiu  $t2, $zero, 0x1
/* 0950 */ sh     $t2, 0xA($s0)
/* 0954 */ lw     $t3, GOT_gDLL_animseq($gp)
/* 0958 */ lw     $a1, 0x50($sp)
/* 095C */ addiu  $a0, $zero, 0x1
/* 0960 */ lw     $t3, 0x0($t3)
/* 0964 */ addiu  $a2, $zero, -0x1
/* 0968 */ lw     $t4, 0x0($t3)
/* 096C */ lw     $t9, 0x48($t4)  # gDLL_animseq[17]
/* 0970 */ jalr   $t9
/* 0974 */ nop
/* 0978 */ b      .LB28
/* 097C */ lw     $gp, 0x20($sp)
.L980:
/* 0980 */ lw     $t9, GOT_bitTableGet($gp)
/* 0984 */ addiu  $a0, $zero, 0xFD
/* 0988 */ jalr   $t9
/* 098C */ nop
/* 0990 */ bnez   $v0, .L9B0
/* 0994 */ lw     $gp, 0x20($sp)
/* 0998 */ lw     $t9, GOT_bitTableSet($gp)
/* 099C */ addiu  $a0, $zero, 0xFD
/* 09A0 */ addiu  $a1, $zero, 0x1
/* 09A4 */ jalr   $t9
/* 09A8 */ nop
/* 09AC */ lw     $gp, 0x20($sp)
.L9B0:
/* 09B0 */ lw     $t9, GOT_bitTableSet($gp)
/* 09B4 */ addiu  $a0, $zero, 0x12B
/* 09B8 */ or     $a1, $zero, $zero
/* 09BC */ jalr   $t9
/* 09C0 */ nop
/* 09C4 */ lw     $gp, 0x20($sp)
/* 09C8 */ addiu  $a0, $zero, 0x127
/* 09CC */ or     $a1, $zero, $zero
/* 09D0 */ lw     $t9, GOT_bitTableSet($gp)
/* 09D4 */ jalr   $t9
/* 09D8 */ nop
/* 09DC */ lw     $gp, 0x20($sp)
/* 09E0 */ addiu  $a0, $zero, 0x129
/* 09E4 */ addiu  $a1, $zero, 0x1
/* 09E8 */ lw     $t9, GOT_bitTableSet($gp)
/* 09EC */ jalr   $t9
/* 09F0 */ nop
/* 09F4 */ lw     $gp, 0x20($sp)
/* 09F8 */ addiu  $t5, $zero, 0x6
/* 09FC */ sb     $t5, 0xF($s0)
/* 0A00 */ lw     $t9, GOT_bitTableSet($gp)
/* 0A04 */ addiu  $a0, $zero, 0x126
/* 0A08 */ addiu  $a1, $zero, 0x1
/* 0A0C */ jalr   $t9
/* 0A10 */ nop
/* 0A14 */ lw     $gp, 0x20($sp)
/* 0A18 */ addiu  $a0, $zero, 0x12A
/* 0A1C */ addiu  $a1, $zero, 0x1
/* 0A20 */ lw     $t9, GOT_bitTableSet($gp)
/* 0A24 */ jalr   $t9
/* 0A28 */ nop
/* 0A2C */ lw     $gp, 0x20($sp)
/* 0A30 */ addiu  $a0, $zero, 0xB
/* 0A34 */ addiu  $a1, $zero, 0x4
/* 0A38 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 0A3C */ lw     $t6, 0x0($t6)
/* 0A40 */ lw     $t7, 0x0($t6)
/* 0A44 */ lw     $t9, 0x44($t7)  # gDLL_gameplay[16]
/* 0A48 */ jalr   $t9
/* 0A4C */ nop
/* 0A50 */ b      .LB28
/* 0A54 */ lw     $gp, 0x20($sp)
.LA58:
/* 0A58 */ addiu  $t8, $zero, 0x190
/* 0A5C */ sb     $zero, 0xF($s0)
/* 0A60 */ sb     $zero, 0x10($s0)
/* 0A64 */ sh     $t8, 0x2($s0)
/* 0A68 */ lw     $t9, GOT_bitTableSet($gp)
/* 0A6C */ addiu  $a0, $zero, 0x129
/* 0A70 */ addiu  $a1, $zero, 0x1
/* 0A74 */ jalr   $t9
/* 0A78 */ nop
/* 0A7C */ lw     $gp, 0x20($sp)
/* 0A80 */ addiu  $a0, $zero, 0x12B
/* 0A84 */ or     $a1, $zero, $zero
/* 0A88 */ lw     $t9, GOT_bitTableSet($gp)
/* 0A8C */ jalr   $t9
/* 0A90 */ nop
/* 0A94 */ lw     $gp, 0x20($sp)
/* 0A98 */ addiu  $a0, $zero, 0x126
/* 0A9C */ addiu  $a1, $zero, 0x1
/* 0AA0 */ lw     $t9, GOT_bitTableSet($gp)
/* 0AA4 */ jalr   $t9
/* 0AA8 */ nop
/* 0AAC */ lw     $gp, 0x20($sp)
/* 0AB0 */ addiu  $a0, $zero, 0x127
/* 0AB4 */ addiu  $a1, $zero, 0x1
/* 0AB8 */ lw     $t9, GOT_bitTableSet($gp)
/* 0ABC */ jalr   $t9
/* 0AC0 */ nop
/* 0AC4 */ lw     $gp, 0x20($sp)
/* 0AC8 */ addiu  $a0, $zero, 0x1012
/* 0ACC */ addiu  $a1, $zero, 0x1
/* 0AD0 */ lw     $t9, GOT_dllLoad($gp)
/* 0AD4 */ jalr   $t9
/* 0AD8 */ nop
/* 0ADC */ addiu  $t0, $zero, -0x1
/* 0AE0 */ sw     $v0, 0x44($sp)
/* 0AE4 */ sw     $t0, 0x10($sp)
/* 0AE8 */ sw     $zero, 0x14($sp)
/* 0AEC */ lw     $t1, 0x0($v0)
/* 0AF0 */ lw     $gp, 0x20($sp)
/* 0AF4 */ lw     $a0, 0x50($sp)
/* 0AF8 */ lw     $t9, 0x4($t1)
/* 0AFC */ or     $a1, $zero, $zero
/* 0B00 */ or     $a2, $zero, $zero
/* 0B04 */ jalr   $t9
/* 0B08 */ addiu  $a3, $zero, 0x402
/* 0B0C */ lw     $gp, 0x20($sp)
/* 0B10 */ sh     $v0, 0xC($s0)
/* 0B14 */ lw     $a0, 0x44($sp)
/* 0B18 */ lw     $t9, GOT_dllFree($gp)
/* 0B1C */ jalr   $t9
/* 0B20 */ nop
/* 0B24 */ lw     $gp, 0x20($sp)
.LB28:
/* 0B28 */ lw     $ra, 0x24($sp)
.LB2C:
/* 0B2C */ lw     $s0, 0x1C($sp)
/* 0B30 */ addiu  $sp, $sp, 0x50
/* 0B34 */ jr     $ra
/* 0B38 */ nop

# export 2
glabel MMSH_Shrine_update
/* 0B3C */ sw     $a0, 0x0($sp)
/* 0B40 */ jr     $ra
/* 0B44 */ nop

# export 3
glabel MMSH_Shrine_print
/* 0B48 */ lui    $gp, 0x0
/* 0B4C */ ori    $gp, $gp, 0x0
/* 0B50 */ nop
/* 0B54 */ addiu  $sp, $sp, -0x28
/* 0B58 */ sw     $ra, 0x24($sp)
/* 0B5C */ sw     $gp, 0x20($sp)
/* 0B60 */ lb     $t6, 0x3F($sp)
/* 0B64 */ lw     $t7, 0x38($sp)
/* 0B68 */ lui    $at, 0x3F80
/* 0B6C */ beql   $t6, $zero, .LB90
/* 0B70 */ lw     $ra, 0x24($sp)
/* 0B74 */ lw     $t9, GOT_objDrawModel($gp)
/* 0B78 */ mtc1   $at, $f18
/* 0B7C */ sw     $t7, 0x10($sp)
/* 0B80 */ jalr   $t9
/* 0B84 */ swc1   $f18, 0x14($sp)
/* 0B88 */ lw     $gp, 0x20($sp)
/* 0B8C */ lw     $ra, 0x24($sp)
.LB90:
/* 0B90 */ addiu  $sp, $sp, 0x28
/* 0B94 */ jr     $ra
/* 0B98 */ nop

# export 4
glabel MMSH_Shrine_free
/* 0B9C */ lui    $gp, 0x0
/* 0BA0 */ ori    $gp, $gp, 0x0
/* 0BA4 */ nop
/* 0BA8 */ addiu  $sp, $sp, -0x20
/* 0BAC */ sw     $ra, 0x1C($sp)
/* 0BB0 */ sw     $gp, 0x18($sp)
/* 0BB4 */ sw     $a1, 0x24($sp)
/* 0BB8 */ lw     $t6, GOT_gDLL_modgfx($gp)
/* 0BBC */ lw     $t6, 0x0($t6)
/* 0BC0 */ lw     $t7, 0x0($t6)
/* 0BC4 */ lw     $t9, 0x18($t7)  # gDLL_modgfx[5]
/* 0BC8 */ jalr   $t9
/* 0BCC */ nop
/* 0BD0 */ lw     $gp, 0x18($sp)
/* 0BD4 */ addiu  $a0, $zero, 0x3
/* 0BD8 */ or     $a1, $zero, $zero
/* 0BDC */ lw     $t8, GOT_gDLL_amseq($gp)
/* 0BE0 */ lw     $t8, 0x0($t8)
/* 0BE4 */ lw     $t0, 0x0($t8)
/* 0BE8 */ lw     $t9, 0x38($t0)  # gDLL_amseq[13]
/* 0BEC */ jalr   $t9
/* 0BF0 */ nop
/* 0BF4 */ lw     $gp, 0x18($sp)
/* 0BF8 */ addiu  $a0, $zero, 0x2
/* 0BFC */ or     $a1, $zero, $zero
/* 0C00 */ lw     $t1, GOT_gDLL_amseq($gp)
/* 0C04 */ lw     $t1, 0x0($t1)
/* 0C08 */ lw     $t2, 0x0($t1)
/* 0C0C */ lw     $t9, 0x38($t2)  # gDLL_amseq[13]
/* 0C10 */ jalr   $t9
/* 0C14 */ nop
/* 0C18 */ lw     $gp, 0x18($sp)
/* 0C1C */ lw     $ra, 0x1C($sp)
/* 0C20 */ addiu  $sp, $sp, 0x20
/* 0C24 */ jr     $ra
/* 0C28 */ nop

# export 5
glabel MMSH_Shrine_getModelFlags
/* 0C2C */ sw     $a0, 0x0($sp)
/* 0C30 */ or     $v0, $zero, $zero
/* 0C34 */ jr     $ra
/* 0C38 */ nop

# export 6
glabel MMSH_Shrine_getStateSize
/* 0C3C */ sw     $a0, 0x0($sp)
/* 0C40 */ sw     $a1, 0x4($sp)
/* 0C44 */ addiu  $v0, $zero, 0x14
/* 0C48 */ jr     $ra
/* 0C4C */ nop

# Sequence events: sky, music, bits and the next state; state 8 ends on any button or movement.
glabel MMSH_Shrine_seqCallback
/* 0C50 */ lui    $gp, 0x0
/* 0C54 */ ori    $gp, $gp, 0x0
/* 0C58 */ nop
/* 0C5C */ addiu  $sp, $sp, -0x50
/* 0C60 */ sw     $s0, 0x24($sp)
/* 0C64 */ or     $s0, $a0, $zero
/* 0C68 */ sw     $ra, 0x44($sp)
/* 0C6C */ sw     $gp, 0x40($sp)
/* 0C70 */ sw     $s6, 0x3C($sp)
/* 0C74 */ sw     $s5, 0x38($sp)
/* 0C78 */ sw     $s4, 0x34($sp)
/* 0C7C */ sw     $s3, 0x30($sp)
/* 0C80 */ sw     $s2, 0x2C($sp)
/* 0C84 */ sw     $s1, 0x28($sp)
/* 0C88 */ sw     $a1, 0x54($sp)
/* 0C8C */ sw     $a2, 0x58($sp)
/* 0C90 */ sw     $a3, 0x5C($sp)
/* 0C94 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0C98 */ lw     $s1, 0xB8($s0)
/* 0C9C */ jalr   $t9
/* 0CA0 */ nop
/* 0CA4 */ lw     $a2, 0x58($sp)
/* 0CA8 */ lw     $gp, 0x40($sp)
/* 0CAC */ sw     $v0, 0x48($sp)
/* 0CB0 */ addiu  $s6, $zero, -0x1
/* 0CB4 */ sh     $s6, 0x7A($a2)
/* 0CB8 */ sb     $zero, 0x62($a2)
/* 0CBC */ lh     $v1, 0xA($s1)
/* 0CC0 */ beql   $v1, $zero, .LD48
/* 0CC4 */ lbu    $t2, 0x98($a2)
/* 0CC8 */ lh     $t6, 0x8($s1)
/* 0CCC */ addu   $t7, $t6, $v1
/* 0CD0 */ sh     $t7, 0x8($s1)
/* 0CD4 */ lh     $v0, 0x8($s1)
/* 0CD8 */ slti   $at, $v0, 0x2
/* 0CDC */ beql   $at, $zero, .LD00
/* 0CE0 */ slti   $at, $v0, 0x46
/* 0CE4 */ bgtz   $v1, .LCFC
/* 0CE8 */ addiu  $t8, $zero, 0x1
/* 0CEC */ sh     $t8, 0x8($s1)
/* 0CF0 */ lh     $v0, 0x8($s1)
/* 0CF4 */ b      .LD1C
/* 0CF8 */ sh     $zero, 0xA($s1)
.LCFC:
/* 0CFC */ slti   $at, $v0, 0x46
.LD00:
/* 0D00 */ bnez   $at, .LD1C
/* 0D04 */ nop
/* 0D08 */ bltz   $v1, .LD1C
/* 0D0C */ addiu  $t9, $zero, 0x46
/* 0D10 */ sh     $t9, 0x8($s1)
/* 0D14 */ lh     $v0, 0x8($s1)
/* 0D18 */ sh     $zero, 0xA($s1)
.LD1C:
/* 0D1C */ lw     $t0, GOT_gDLL_amseq($gp)
/* 0D20 */ addiu  $a0, $zero, 0x3
/* 0D24 */ andi   $a1, $v0, 0xFF
/* 0D28 */ lw     $t0, 0x0($t0)
/* 0D2C */ lw     $t1, 0x0($t0)
/* 0D30 */ lw     $t9, 0x38($t1)  # gDLL_amseq[13]
/* 0D34 */ jalr   $t9
/* 0D38 */ nop
/* 0D3C */ lw     $gp, 0x40($sp)
/* 0D40 */ lw     $a2, 0x58($sp)
/* 0D44 */ lbu    $t2, 0x98($a2)
.LD48:
/* 0D48 */ or     $s3, $zero, $zero
/* 0D4C */ blezl  $t2, .L1064
/* 0D50 */ lbu    $t8, 0xF($s1)
/* 0D54 */ lw     $s5, GOT_data($gp)
/* 0D58 */ or     $s2, $a2, $zero
/* 0D5C */ lw     $s4, GOT_D_80092A7C($gp)
/* 0D60 */ addiu  $s5, $s5, %lo(data_0)
/* 0D64 */ lbu    $v0, 0x8E($s2)
.LD68:
/* 0D68 */ beqz   $v0, .L1044
/* 0D6C */ addiu  $t3, $v0, -0x1
/* 0D70 */ sltiu  $at, $t3, 0xD
/* 0D74 */ beql   $at, $zero, .L1048
/* 0D78 */ sb     $zero, 0x8E($s2)
/* 0D7C */ lw     $at, GOT_ro($gp)
/* 0D80 */ sll    $t3, $t3, 2
/* 0D84 */ addu   $at, $at, $t3
/* 0D88 */ lw     $t3, %lo(jtbl_28)($at)
/* 0D8C */ addu   $t3, $t3, $gp
/* 0D90 */ jr     $t3
/* 0D94 */ nop
.LD98:
/* 0D98 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0D9C */ or     $a0, $s0, $zero
/* 0DA0 */ or     $a1, $s0, $zero
/* 0DA4 */ addiu  $a2, $zero, 0xC7
/* 0DA8 */ jalr   $t9
/* 0DAC */ or     $a3, $zero, $zero
/* 0DB0 */ lw     $gp, 0x40($sp)
/* 0DB4 */ b      .L1044
/* 0DB8 */ lw     $a2, 0x58($sp)
.LDBC:
/* 0DBC */ lw     $v0, 0x0($s4)
/* 0DC0 */ or     $a1, $s0, $zero
/* 0DC4 */ or     $a0, $s0, $zero
/* 0DC8 */ bne    $s6, $v0, .LDEC
/* 0DCC */ nop
/* 0DD0 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0DD4 */ or     $a0, $s0, $zero
/* 0DD8 */ addiu  $a2, $zero, 0x14
/* 0DDC */ jalr   $t9
/* 0DE0 */ or     $a3, $zero, $zero
/* 0DE4 */ b      .LE04
/* 0DE8 */ lw     $gp, 0x40($sp)
.LDEC:
/* 0DEC */ lw     $t9, GOT_envFxActionStart($gp)
/* 0DF0 */ or     $a1, $s0, $zero
/* 0DF4 */ andi   $a2, $v0, 0xFFFF
/* 0DF8 */ jalr   $t9
/* 0DFC */ or     $a3, $zero, $zero
/* 0E00 */ lw     $gp, 0x40($sp)
.LE04:
/* 0E04 */ b      .L1044
/* 0E08 */ lw     $a2, 0x58($sp)
.LE0C:
/* 0E0C */ addiu  $t4, $zero, 0x1
/* 0E10 */ b      .L1044
/* 0E14 */ sb     $t4, 0x10($s1)
.LE18:
/* 0E18 */ b      .L1044
/* 0E1C */ sh     $zero, 0x2($s1)
.LE20:
/* 0E20 */ addiu  $t5, $zero, 0x5
/* 0E24 */ addiu  $t6, $zero, 0x2
/* 0E28 */ sb     $t5, 0xF($s1)
/* 0E2C */ sb     $t6, 0x10($s1)
/* 0E30 */ lw     $t9, GOT_bitTableSet($gp)
/* 0E34 */ addiu  $a0, $zero, 0x129
/* 0E38 */ addiu  $a1, $zero, 0x1
/* 0E3C */ jalr   $t9
/* 0E40 */ nop
/* 0E44 */ lw     $gp, 0x40($sp)
/* 0E48 */ b      .L1044
/* 0E4C */ lw     $a2, 0x58($sp)
.LE50:
/* 0E50 */ addiu  $t7, $zero, 0x3
/* 0E54 */ sb     $t7, 0x10($s1)
/* 0E58 */ lw     $t9, GOT_bitTableSet($gp)
/* 0E5C */ addiu  $a0, $zero, 0x129
/* 0E60 */ addiu  $a1, $zero, 0x1
/* 0E64 */ jalr   $t9
/* 0E68 */ nop
/* 0E6C */ lw     $gp, 0x40($sp)
/* 0E70 */ b      .L1044
/* 0E74 */ lw     $a2, 0x58($sp)
.LE78:
/* 0E78 */ lw     $t9, GOT_bitTableSet($gp)
/* 0E7C */ addiu  $a0, $zero, 0x12B
/* 0E80 */ addiu  $a1, $zero, 0x1
/* 0E84 */ jalr   $t9
/* 0E88 */ nop
/* 0E8C */ lw     $gp, 0x40($sp)
/* 0E90 */ b      .L1044
/* 0E94 */ lw     $a2, 0x58($sp)
.LE98:
/* 0E98 */ lw     $t9, GOT_bitTableSet($gp)
/* 0E9C */ addiu  $a0, $zero, 0x12B
/* 0EA0 */ or     $a1, $zero, $zero
/* 0EA4 */ jalr   $t9
/* 0EA8 */ nop
/* 0EAC */ lw     $gp, 0x40($sp)
/* 0EB0 */ addiu  $t8, $zero, -0x3
/* 0EB4 */ sh     $t8, 0xA($s1)
/* 0EB8 */ b      .L1044
/* 0EBC */ lw     $a2, 0x58($sp)
.LEC0:
/* 0EC0 */ lw     $t9, GOT_bitTableSet($gp)
/* 0EC4 */ addiu  $a0, $zero, 0x128
/* 0EC8 */ addiu  $a1, $zero, 0x1
/* 0ECC */ jalr   $t9
/* 0ED0 */ nop
/* 0ED4 */ lw     $t0, 0x0($s5)
/* 0ED8 */ lw     $gp, 0x40($sp)
/* 0EDC */ bnez   $t0, .LEFC
/* 0EE0 */ nop
/* 0EE4 */ lw     $t9, GOT_blockTexFind($gp)
/* 0EE8 */ addiu  $a0, $zero, 0x1
/* 0EEC */ jalr   $t9
/* 0EF0 */ nop
/* 0EF4 */ lw     $gp, 0x40($sp)
/* 0EF8 */ sw     $v0, 0x0($s5)
.LEFC:
/* 0EFC */ b      .L1044
/* 0F00 */ lw     $a2, 0x58($sp)
.LF04:
/* 0F04 */ lw     $t9, GOT_bitTableSet($gp)
/* 0F08 */ addiu  $a0, $zero, 0x127
/* 0F0C */ addiu  $a1, $zero, 0x1
/* 0F10 */ jalr   $t9
/* 0F14 */ nop
/* 0F18 */ lw     $gp, 0x40($sp)
/* 0F1C */ b      .L1044
/* 0F20 */ lw     $a2, 0x58($sp)
.LF24:
/* 0F24 */ lw     $t3, GOT_gDLL_amseq($gp)
/* 0F28 */ addiu  $t1, $zero, 0x64
/* 0F2C */ sh     $t1, 0x8($s1)
/* 0F30 */ lbu    $a3, 0x9($s1)
/* 0F34 */ lw     $t3, 0x0($t3)
/* 0F38 */ sw     $zero, 0x10($sp)
/* 0F3C */ sll    $t9, $a3, 16
/* 0F40 */ lw     $t4, 0x0($t3)
/* 0F44 */ sra    $a3, $t9, 16
/* 0F48 */ addiu  $a0, $zero, 0x3
/* 0F4C */ lw     $t9, 0x18($t4)  # gDLL_amseq[5]
/* 0F50 */ addiu  $a1, $zero, 0x2F
/* 0F54 */ addiu  $a2, $zero, 0x50
/* 0F58 */ jalr   $t9
/* 0F5C */ nop
/* 0F60 */ lw     $gp, 0x40($sp)
/* 0F64 */ b      .L1044
/* 0F68 */ lw     $a2, 0x58($sp)
.LF6C:
/* 0F6C */ lw     $t9, GOT_envFxActionStart($gp)
/* 0F70 */ or     $a0, $s0, $zero
/* 0F74 */ or     $a1, $s0, $zero
/* 0F78 */ addiu  $a2, $zero, 0xCE
/* 0F7C */ jalr   $t9
/* 0F80 */ or     $a3, $zero, $zero
/* 0F84 */ lw     $gp, 0x40($sp)
/* 0F88 */ addiu  $a0, $zero, 0x12D
/* 0F8C */ addiu  $a1, $zero, 0x1
/* 0F90 */ lw     $t9, GOT_bitTableSet($gp)
/* 0F94 */ jalr   $t9
/* 0F98 */ nop
/* 0F9C */ lw     $gp, 0x40($sp)
/* 0FA0 */ sw     $zero, 0x10($sp)
/* 0FA4 */ sw     $zero, 0x14($sp)
/* 0FA8 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 0FAC */ sw     $zero, 0x18($sp)
/* 0FB0 */ or     $a0, $zero, $zero
/* 0FB4 */ lw     $t5, 0x0($t5)
/* 0FB8 */ addiu  $a1, $zero, 0x342
/* 0FBC */ addiu  $a2, $zero, 0x7F
/* 0FC0 */ lw     $t6, 0x0($t5)
/* 0FC4 */ or     $a3, $zero, $zero
/* 0FC8 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 0FCC */ jalr   $t9
/* 0FD0 */ nop
/* 0FD4 */ lw     $gp, 0x40($sp)
/* 0FD8 */ b      .L1044
/* 0FDC */ lw     $a2, 0x58($sp)
.LFE0:
/* 0FE0 */ lw     $v0, 0x0($s4)
/* 0FE4 */ or     $a1, $s0, $zero
/* 0FE8 */ or     $a0, $s0, $zero
/* 0FEC */ bne    $s6, $v0, .L1010
/* 0FF0 */ nop
/* 0FF4 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0FF8 */ or     $a0, $s0, $zero
/* 0FFC */ addiu  $a2, $zero, 0x14
/* 1000 */ jalr   $t9
/* 1004 */ or     $a3, $zero, $zero
/* 1008 */ b      .L1028
/* 100C */ lw     $gp, 0x40($sp)
.L1010:
/* 1010 */ lw     $t9, GOT_envFxActionStart($gp)
/* 1014 */ or     $a1, $s0, $zero
/* 1018 */ andi   $a2, $v0, 0xFFFF
/* 101C */ jalr   $t9
/* 1020 */ or     $a3, $zero, $zero
/* 1024 */ lw     $gp, 0x40($sp)
.L1028:
/* 1028 */ lw     $t9, GOT_bitTableSet($gp)
/* 102C */ addiu  $a0, $zero, 0x12D
/* 1030 */ or     $a1, $zero, $zero
/* 1034 */ jalr   $t9
/* 1038 */ nop
/* 103C */ lw     $gp, 0x40($sp)
/* 1040 */ lw     $a2, 0x58($sp)
.L1044:
/* 1044 */ sb     $zero, 0x8E($s2)
.L1048:
/* 1048 */ lbu    $t7, 0x98($a2)
/* 104C */ addiu  $s3, $s3, 0x1
/* 1050 */ addiu  $s2, $s2, 0x1
/* 1054 */ slt    $at, $s3, $t7
/* 1058 */ bnel   $at, $zero, .LD68
/* 105C */ lbu    $v0, 0x8E($s2)
/* 1060 */ lbu    $t8, 0xF($s1)
.L1064:
/* 1064 */ addiu  $at, $zero, 0x8
/* 1068 */ bnel   $t8, $at, .L1118
/* 106C */ or     $v0, $zero, $zero
/* 1070 */ lw     $t9, GOT_vec3fDistance($gp)
/* 1074 */ lw     $a1, 0x48($sp)
/* 1078 */ addiu  $a0, $s0, 0x18
/* 107C */ jalr   $t9
/* 1080 */ addiu  $a1, $a1, 0x18
/* 1084 */ lui    $at, 0x4120
/* 1088 */ mtc1   $at, $f4
/* 108C */ lw     $gp, 0x40($sp)
/* 1090 */ c.lt.s $f4, $f0
/* 1094 */ nop
/* 1098 */ bc1f   .L10D0
/* 109C */ nop
/* 10A0 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 10A4 */ lw     $t0, 0x58($sp)
/* 10A8 */ lw     $t1, 0x0($t1)
/* 10AC */ lb     $a0, 0x63($t0)
/* 10B0 */ lw     $t2, 0x0($t1)
/* 10B4 */ lw     $t9, 0x4C($t2)  # gDLL_animseq[18]
/* 10B8 */ jalr   $t9
/* 10BC */ nop
/* 10C0 */ lw     $gp, 0x40($sp)
/* 10C4 */ addiu  $t3, $zero, 0x7
/* 10C8 */ b      .L1114
/* 10CC */ sb     $t3, 0xF($s1)
.L10D0:
/* 10D0 */ lw     $t9, GOT_joyGetButtons($gp)
/* 10D4 */ or     $a0, $zero, $zero
/* 10D8 */ jalr   $t9
/* 10DC */ nop
/* 10E0 */ beqz   $v0, .L1114
/* 10E4 */ lw     $gp, 0x40($sp)
/* 10E8 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 10EC */ lw     $t4, 0x58($sp)
/* 10F0 */ lw     $t5, 0x0($t5)
/* 10F4 */ lb     $a0, 0x63($t4)
/* 10F8 */ lw     $t6, 0x0($t5)
/* 10FC */ lw     $t9, 0x4C($t6)  # gDLL_animseq[18]
/* 1100 */ jalr   $t9
/* 1104 */ nop
/* 1108 */ lw     $gp, 0x40($sp)
/* 110C */ addiu  $t7, $zero, 0x7
/* 1110 */ sb     $t7, 0xF($s1)
.L1114:
/* 1114 */ or     $v0, $zero, $zero
.L1118:
/* 1118 */ lw     $ra, 0x44($sp)
/* 111C */ lw     $s0, 0x24($sp)
/* 1120 */ lw     $s1, 0x28($sp)
/* 1124 */ lw     $s2, 0x2C($sp)
/* 1128 */ lw     $s3, 0x30($sp)
/* 112C */ lw     $s4, 0x34($sp)
/* 1130 */ lw     $s5, 0x38($sp)
/* 1134 */ lw     $s6, 0x3C($sp)
/* 1138 */ jr     $ra
/* 113C */ addiu  $sp, $sp, 0x50

# Messages 0x30005 and 0x30006 set field 0x06 to -3 or 16.
glabel MMSH_Shrine_handleMessages
/* 1140 */ lui    $gp, 0x0
/* 1144 */ ori    $gp, $gp, 0x0
/* 1148 */ nop
/* 114C */ addiu  $sp, $sp, -0x58
/* 1150 */ sw     $fp, 0x38($sp)
/* 1154 */ sw     $s7, 0x30($sp)
/* 1158 */ sw     $s6, 0x2C($sp)
/* 115C */ sw     $s5, 0x28($sp)
/* 1160 */ or     $s5, $a0, $zero
/* 1164 */ addiu  $s6, $sp, 0x50
/* 1168 */ addiu  $s7, $sp, 0x54
/* 116C */ addiu  $fp, $sp, 0x4C
/* 1170 */ sw     $ra, 0x3C($sp)
/* 1174 */ sw     $gp, 0x34($sp)
/* 1178 */ sw     $s4, 0x24($sp)
/* 117C */ sw     $s3, 0x20($sp)
/* 1180 */ sw     $s2, 0x1C($sp)
/* 1184 */ sw     $s1, 0x18($sp)
/* 1188 */ sw     $s0, 0x14($sp)
/* 118C */ lw     $t9, GOT_objPopMessage($gp)
/* 1190 */ lw     $s0, 0xB8($s5)
/* 1194 */ sw     $zero, 0x4C($sp)
/* 1198 */ or     $a0, $s5, $zero
/* 119C */ or     $a1, $s6, $zero
/* 11A0 */ or     $a2, $s7, $zero
/* 11A4 */ jalr   $t9
/* 11A8 */ or     $a3, $fp, $zero
/* 11AC */ beqz   $v0, .L1214
/* 11B0 */ lw     $gp, 0x34($sp)
/* 11B4 */ lui    $s2, 0x3
/* 11B8 */ lui    $s1, 0x3
/* 11BC */ ori    $s1, $s1, 0x5
/* 11C0 */ ori    $s2, $s2, 0x6
/* 11C4 */ addiu  $s4, $zero, -0x3
/* 11C8 */ addiu  $s3, $zero, 0x10
.L11CC:
/* 11CC */ lw     $v0, 0x50($sp)
/* 11D0 */ or     $a0, $s5, $zero
/* 11D4 */ beq    $v0, $s1, .L11EC
/* 11D8 */ nop
/* 11DC */ beql   $v0, $s2, .L11F8
/* 11E0 */ sh     $s3, 0x6($s0)
/* 11E4 */ b      .L11F8
/* 11E8 */ nop
.L11EC:
/* 11EC */ b      .L11F8
/* 11F0 */ sh     $s4, 0x6($s0)
/* 11F4 */ sh     $s3, 0x6($s0)
.L11F8:
/* 11F8 */ lw     $t9, GOT_objPopMessage($gp)
/* 11FC */ or     $a1, $s6, $zero
/* 1200 */ or     $a2, $s7, $zero
/* 1204 */ jalr   $t9
/* 1208 */ or     $a3, $fp, $zero
/* 120C */ bnez   $v0, .L11CC
/* 1210 */ lw     $gp, 0x34($sp)
.L1214:
/* 1214 */ lw     $ra, 0x3C($sp)
/* 1218 */ lw     $s0, 0x14($sp)
/* 121C */ lw     $s1, 0x18($sp)
/* 1220 */ lw     $s2, 0x1C($sp)
/* 1224 */ lw     $s3, 0x20($sp)
/* 1228 */ lw     $s4, 0x24($sp)
/* 122C */ lw     $s5, 0x28($sp)
/* 1230 */ lw     $s6, 0x2C($sp)
/* 1234 */ lw     $s7, 0x30($sp)
/* 1238 */ lw     $fp, 0x38($sp)
/* 123C */ jr     $ra
/* 1240 */ addiu  $sp, $sp, 0x58
/* 1244 */ nop
/* 1248 */ nop
/* 124C */ nop

dll_rodata
jtbl_0:
    .gpword .L5D8
    .gpword .L77C
    .gpword .L79C
    .gpword .LB28
    .gpword .L87C
    .gpword .L980
    .gpword .LB28
    .gpword .L804
    .gpword .L7D0
    .gpword .LA58
jtbl_28:
    .gpword .LD98
    .gpword .LDBC
    .gpword .LE0C
    .gpword .LE18
    .gpword .LE20
    .gpword .LE50
    .gpword .LE78
    .gpword .LE98
    .gpword .LF04
    .gpword .LEC0
    .gpword .LF24
    .gpword .LF6C
    .gpword .LFE0
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x01000000
    .word 0x00000000
    .word 0x00000000
