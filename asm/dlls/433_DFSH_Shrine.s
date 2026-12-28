# DLL 433 (id 0x80E0): DFSH_Shrine (objects: DFSH_Shrine)
# text 0x13B0, rodata 0x60, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DFSH_Shrine_ctor
dll_dtor   DFSH_Shrine_dtor
dll_export DFSH_Shrine_setup  # 0
dll_export DFSH_Shrine_control  # 1
dll_export DFSH_Shrine_update  # 2
dll_export DFSH_Shrine_print  # 3
dll_export DFSH_Shrine_free  # 4
dll_export DFSH_Shrine_getModelFlags  # 5
dll_export DFSH_Shrine_getStateSize  # 6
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
got_import func_80060B20, 0x3C
got_import bitTableGet, 0x40
got_import objGetGroup, 0x44
got_import objDelete, 0x48
got_import gDLL_gameplay, 0x4C
got_import objDrawModel, 0x50
got_import envFxActionStart, 0x54
got_import D_80092A7C, 0x58
got_import blockTexFind, 0x5C
got_import objPopMessage, 0x60
dll_gp_relocs
    .word DFSH_Shrine_setup
    .word DFSH_Shrine_control
    .word DFSH_Shrine_print
    .word DFSH_Shrine_free
    .word DFSH_Shrine_seqCallback
    .word DFSH_Shrine_handleMessages
dll_data_relocs
dll_got_end

dll_text

glabel DFSH_Shrine_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFSH_Shrine_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFSH_Shrine_setup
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
/* 0064 */ sb     $zero, 0x11($s0)
/* 0068 */ sb     $zero, 0x12($s0)
/* 006C */ sh     $zero, 0x2($s0)
/* 0070 */ sb     $zero, 0x10($s0)
/* 0074 */ addiu  $t8, $t8, %lo(DFSH_Shrine_seqCallback)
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
/* 00AC */ addiu  $a0, $zero, 0x125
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
/* 00F4 */ addiu  $a0, $zero, 0x1E7
/* 00F8 */ or     $a1, $zero, $zero
/* 00FC */ lw     $t9, GOT_bitTableSet($gp)
/* 0100 */ jalr   $t9
/* 0104 */ nop
/* 0108 */ lw     $gp, 0x28($sp)
/* 010C */ addiu  $t9, $zero, 0xC
/* 0110 */ addiu  $t0, $zero, 0x1E
/* 0114 */ addiu  $t1, $zero, 0xC8
/* 0118 */ sh     $t9, 0x4($s0)
/* 011C */ sh     $t0, 0x8($s0)
/* 0120 */ sh     $t1, 0x2($s0)
/* 0124 */ sh     $zero, 0x6($s0)
/* 0128 */ sh     $zero, 0xA($s0)
/* 012C */ sb     $zero, 0x14($s0)
/* 0130 */ sh     $zero, 0xE($s0)
/* 0134 */ lw     $t9, GOT_dllLoad($gp)
/* 0138 */ addiu  $a0, $zero, 0x1012
/* 013C */ addiu  $a1, $zero, 0x1
/* 0140 */ jalr   $t9
/* 0144 */ nop
/* 0148 */ addiu  $t2, $zero, -0x1
/* 014C */ sw     $v0, 0x30($sp)
/* 0150 */ sw     $t2, 0x10($sp)
/* 0154 */ sw     $zero, 0x14($sp)
/* 0158 */ lw     $t3, 0x0($v0)
/* 015C */ lw     $gp, 0x28($sp)
/* 0160 */ or     $a0, $s1, $zero
/* 0164 */ lw     $t9, 0x4($t3)
/* 0168 */ or     $a1, $zero, $zero
/* 016C */ or     $a2, $zero, $zero
/* 0170 */ jalr   $t9
/* 0174 */ addiu  $a3, $zero, 0x402
/* 0178 */ lw     $gp, 0x28($sp)
/* 017C */ sh     $v0, 0xC($s0)
/* 0180 */ lw     $a0, 0x30($sp)
/* 0184 */ lw     $t9, GOT_dllFree($gp)
/* 0188 */ jalr   $t9
/* 018C */ nop
/* 0190 */ lw     $gp, 0x28($sp)
/* 0194 */ lw     $ra, 0x2C($sp)
/* 0198 */ lw     $s0, 0x20($sp)
/* 019C */ lw     $s1, 0x24($sp)
/* 01A0 */ jr     $ra
/* 01A4 */ addiu  $sp, $sp, 0x38

# export 1
glabel DFSH_Shrine_control
/* 01A8 */ lui    $gp, 0x0
/* 01AC */ ori    $gp, $gp, 0x0
/* 01B0 */ nop
/* 01B4 */ addiu  $sp, $sp, -0x58
/* 01B8 */ sw     $ra, 0x24($sp)
/* 01BC */ sw     $gp, 0x20($sp)
/* 01C0 */ sw     $s0, 0x1C($sp)
/* 01C4 */ sw     $a0, 0x58($sp)
/* 01C8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 01CC */ lw     $t6, 0x58($sp)
/* 01D0 */ jalr   $t9
/* 01D4 */ lw     $s0, 0xB8($t6)
/* 01D8 */ lw     $gp, 0x20($sp)
/* 01DC */ lui    $at, 0x447A
/* 01E0 */ mtc1   $at, $f4
/* 01E4 */ lw     $t7, GOT_data($gp)
/* 01E8 */ sw     $v0, 0x50($sp)
/* 01EC */ sw     $zero, 0x34($sp)
/* 01F0 */ lbu    $t7, %lo(data_4)($t7)
/* 01F4 */ lw     $v0, 0x58($sp)
/* 01F8 */ swc1   $f4, 0x44($sp)
/* 01FC */ beqz   $t7, .L264
/* 0200 */ nop
/* 0204 */ lwc1   $f6, 0xC($v0)
/* 0208 */ lwc1   $f8, 0x10($v0)
/* 020C */ lwc1   $f10, 0x14($v0)
/* 0210 */ swc1   $f6, 0x18($v0)
/* 0214 */ swc1   $f8, 0x1C($v0)
/* 0218 */ swc1   $f10, 0x20($v0)
/* 021C */ lw     $t9, GOT_bitTableSet($gp)
/* 0220 */ addiu  $a0, $zero, 0x127
/* 0224 */ addiu  $a1, $zero, 0x1
/* 0228 */ jalr   $t9
/* 022C */ nop
/* 0230 */ lw     $gp, 0x20($sp)
/* 0234 */ sw     $zero, 0x10($sp)
/* 0238 */ addiu  $a0, $zero, 0x2
/* 023C */ lw     $t8, GOT_gDLL_amseq($gp)
/* 0240 */ addiu  $a1, $zero, 0x2B
/* 0244 */ addiu  $a2, $zero, 0x50
/* 0248 */ lw     $t8, 0x0($t8)
/* 024C */ addiu  $a3, $zero, 0x1
/* 0250 */ lw     $t9, 0x0($t8)
/* 0254 */ lw     $t9, 0x18($t9)  # gDLL_amseq[5]
/* 0258 */ jalr   $t9
/* 025C */ nop
/* 0260 */ lw     $gp, 0x20($sp)
.L264:
/* 0264 */ lw     $t0, GOT_data($gp)
/* 0268 */ lw     $a0, 0x50($sp)
/* 026C */ lbu    $t0, %lo(data_4)($t0)
/* 0270 */ beqz   $t0, .L2B4
/* 0274 */ nop
/* 0278 */ lw     $t2, 0x68($a0)
/* 027C */ addiu  $a1, $zero, 0x14
/* 0280 */ lw     $t3, 0x0($t2)
/* 0284 */ lw     $t9, 0x3C($t3)
/* 0288 */ jalr   $t9
/* 028C */ nop
/* 0290 */ lw     $gp, 0x20($sp)
/* 0294 */ addiu  $a0, $zero, 0x1D7
/* 0298 */ addiu  $a1, $zero, 0x1
/* 029C */ lw     $t9, GOT_bitTableSet($gp)
/* 02A0 */ jalr   $t9
/* 02A4 */ nop
/* 02A8 */ lw     $gp, 0x20($sp)
/* 02AC */ lw     $at, GOT_data($gp)
/* 02B0 */ sb     $zero, %lo(data_4)($at)
.L2B4:
/* 02B4 */ lw     $t9, GOT_text($gp)
/* 02B8 */ lw     $a0, 0x58($sp)
/* 02BC */ addiu  $t9, $t9, %lo(DFSH_Shrine_handleMessages)
/* 02C0 */ jalr   $t9
/* 02C4 */ nop
/* 02C8 */ lh     $v1, 0x6($s0)
/* 02CC */ lw     $gp, 0x20($sp)
/* 02D0 */ beql   $v1, $zero, .L348
/* 02D4 */ lh     $v0, 0xA($s0)
/* 02D8 */ lh     $t4, 0x4($s0)
/* 02DC */ addiu  $t6, $zero, 0xC
/* 02E0 */ addu   $t5, $t4, $v1
/* 02E4 */ sh     $t5, 0x4($s0)
/* 02E8 */ lh     $v0, 0x4($s0)
/* 02EC */ slti   $at, $v0, 0xD
/* 02F0 */ beql   $at, $zero, .L30C
/* 02F4 */ slti   $at, $v0, 0x46
/* 02F8 */ sh     $t6, 0x4($s0)
/* 02FC */ lh     $v0, 0x4($s0)
/* 0300 */ b      .L320
/* 0304 */ sh     $zero, 0x6($s0)
/* 0308 */ slti   $at, $v0, 0x46
.L30C:
/* 030C */ bnez   $at, .L320
/* 0310 */ addiu  $t7, $zero, 0x46
/* 0314 */ sh     $t7, 0x4($s0)
/* 0318 */ lh     $v0, 0x4($s0)
/* 031C */ sh     $zero, 0x6($s0)
.L320:
/* 0320 */ lw     $t8, GOT_gDLL_amseq($gp)
/* 0324 */ addiu  $a0, $zero, 0x2
/* 0328 */ andi   $a1, $v0, 0xFF
/* 032C */ lw     $t8, 0x0($t8)
/* 0330 */ lw     $t0, 0x0($t8)
/* 0334 */ lw     $t9, 0x38($t0)  # gDLL_amseq[13]
/* 0338 */ jalr   $t9
/* 033C */ nop
/* 0340 */ lw     $gp, 0x20($sp)
/* 0344 */ lh     $v0, 0xA($s0)
.L348:
/* 0348 */ beql   $v0, $zero, .L3CC
/* 034C */ lh     $v0, 0x2($s0)
/* 0350 */ lh     $t1, 0x8($s0)
/* 0354 */ addu   $t2, $t1, $v0
/* 0358 */ sh     $t2, 0x8($s0)
/* 035C */ lh     $v1, 0x8($s0)
/* 0360 */ slti   $at, $v1, 0x2
/* 0364 */ beql   $at, $zero, .L388
/* 0368 */ slti   $at, $v1, 0x46
/* 036C */ bgtz   $v0, .L384
/* 0370 */ addiu  $t3, $zero, 0x1
/* 0374 */ sh     $t3, 0x8($s0)
/* 0378 */ lh     $v1, 0x8($s0)
/* 037C */ b      .L3A4
/* 0380 */ sh     $zero, 0xA($s0)
.L384:
/* 0384 */ slti   $at, $v1, 0x46
.L388:
/* 0388 */ bnez   $at, .L3A4
/* 038C */ nop
/* 0390 */ bltz   $v0, .L3A4
/* 0394 */ addiu  $t4, $zero, 0x46
/* 0398 */ sh     $t4, 0x8($s0)
/* 039C */ lh     $v1, 0x8($s0)
/* 03A0 */ sh     $zero, 0xA($s0)
.L3A4:
/* 03A4 */ lw     $t5, GOT_gDLL_amseq($gp)
/* 03A8 */ addiu  $a0, $zero, 0x3
/* 03AC */ andi   $a1, $v1, 0xFF
/* 03B0 */ lw     $t5, 0x0($t5)
/* 03B4 */ lw     $t6, 0x0($t5)
/* 03B8 */ lw     $t9, 0x38($t6)  # gDLL_amseq[13]
/* 03BC */ jalr   $t9
/* 03C0 */ nop
/* 03C4 */ lw     $gp, 0x20($sp)
/* 03C8 */ lh     $v0, 0x2($s0)
.L3CC:
/* 03CC */ blez   $v0, .L43C
/* 03D0 */ nop
/* 03D4 */ lw     $t7, GOT_D_8008C950($gp)
/* 03D8 */ lbu    $t7, 0x0($t7)
/* 03DC */ subu   $t8, $v0, $t7
/* 03E0 */ sh     $t8, 0x2($s0)
/* 03E4 */ lh     $t0, 0x2($s0)
/* 03E8 */ bgtzl  $t0, .LDF4
/* 03EC */ lw     $ra, 0x24($sp)
/* 03F0 */ lbu    $t1, 0x14($s0)
/* 03F4 */ sh     $zero, 0x2($s0)
/* 03F8 */ bnel   $t1, $zero, .LDF4
/* 03FC */ lw     $ra, 0x24($sp)
/* 0400 */ lw     $t2, GOT_gDLL_amseq($gp)
/* 0404 */ lh     $a3, 0x8($s0)
/* 0408 */ sw     $zero, 0x10($sp)
/* 040C */ lw     $t2, 0x0($t2)
/* 0410 */ addiu  $a0, $zero, 0x3
/* 0414 */ addiu  $a1, $zero, 0x2C
/* 0418 */ lw     $t3, 0x0($t2)
/* 041C */ addiu  $a2, $zero, 0x50
/* 0420 */ lw     $t9, 0x18($t3)  # gDLL_amseq[5]
/* 0424 */ jalr   $t9
/* 0428 */ nop
/* 042C */ lw     $gp, 0x20($sp)
/* 0430 */ addiu  $t4, $zero, 0x1
/* 0434 */ b      .LDF0
/* 0438 */ sb     $t4, 0x14($s0)
.L43C:
/* 043C */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0440 */ addiu  $a0, $zero, 0x10
/* 0444 */ lw     $a1, 0x50($sp)
/* 0448 */ jalr   $t9
/* 044C */ addiu  $a2, $sp, 0x44
/* 0450 */ beqz   $v0, .L5B0
/* 0454 */ lw     $gp, 0x20($sp)
/* 0458 */ lui    $at, 0x4396
/* 045C */ mtc1   $at, $f18
/* 0460 */ lwc1   $f16, 0x44($sp)
/* 0464 */ lui    $at, 0x42C8
/* 0468 */ c.lt.s $f16, $f18
/* 046C */ nop
/* 0470 */ bc1fl  .L5B4
/* 0474 */ lbu    $t7, 0x11($s0)
/* 0478 */ mtc1   $at, $f14
/* 047C */ lw     $a2, 0x50($sp)
/* 0480 */ c.lt.s $f14, $f16
/* 0484 */ nop
/* 0488 */ bc1fl  .L5B4
/* 048C */ lbu    $t7, 0x11($s0)
/* 0490 */ lwc1   $f4, 0x14($v0)
/* 0494 */ lwc1   $f6, 0x14($a2)
/* 0498 */ mtc1   $zero, $f2
/* 049C */ sub.s  $f0, $f4, $f6
/* 04A0 */ c.le.s $f0, $f2
/* 04A4 */ nop
/* 04A8 */ bc1fl  .L5B4
/* 04AC */ lbu    $t7, 0x11($s0)
/* 04B0 */ c.lt.s $f0, $f2
/* 04B4 */ lui    $at, 0xBF80
/* 04B8 */ bc1fl  .L4D4
/* 04BC */ lh     $v1, 0x8($s0)
/* 04C0 */ mtc1   $at, $f8
/* 04C4 */ nop
/* 04C8 */ mul.s  $f0, $f0, $f8
/* 04CC */ nop
/* 04D0 */ lh     $v1, 0x8($s0)
.L4D4:
/* 04D4 */ addiu  $v0, $zero, 0x1E
/* 04D8 */ lui    $at, 0x4348
/* 04DC */ beq    $v0, $v1, .L4EC
/* 04E0 */ sub.s  $f2, $f0, $f14
/* 04E4 */ sh     $v0, 0x8($s0)
/* 04E8 */ lh     $v1, 0x8($s0)
.L4EC:
/* 04EC */ mtc1   $at, $f12
/* 04F0 */ mtc1   $v1, $f10
/* 04F4 */ div.s  $f16, $f2, $f12
/* 04F8 */ cvt.s.w $f18, $f10
/* 04FC */ mul.s  $f4, $f18, $f16
/* 0500 */ trunc.w.s $f6, $f4
/* 0504 */ mfc1   $v0, $f6
/* 0508 */ nop
/* 050C */ sll    $t6, $v0, 16
/* 0510 */ sra    $v0, $t6, 16
/* 0514 */ bgtz   $v0, .L520
/* 0518 */ nop
/* 051C */ addiu  $v0, $zero, 0x1
.L520:
/* 0520 */ lw     $t8, GOT_gDLL_amseq($gp)
/* 0524 */ swc1   $f2, 0x30($sp)
/* 0528 */ addiu  $a0, $zero, 0x3
/* 052C */ lw     $t8, 0x0($t8)
/* 0530 */ andi   $a1, $v0, 0xFF
/* 0534 */ lw     $t0, 0x0($t8)
/* 0538 */ lw     $t9, 0x38($t0)  # gDLL_amseq[13]
/* 053C */ jalr   $t9
/* 0540 */ nop
/* 0544 */ lui    $at, 0x4348
/* 0548 */ mtc1   $at, $f12
/* 054C */ lwc1   $f2, 0x30($sp)
/* 0550 */ lh     $t1, 0x4($s0)
/* 0554 */ lw     $gp, 0x20($sp)
/* 0558 */ sub.s  $f18, $f12, $f2
/* 055C */ mtc1   $t1, $f8
/* 0560 */ div.s  $f16, $f18, $f12
/* 0564 */ cvt.s.w $f10, $f8
/* 0568 */ mul.s  $f4, $f10, $f16
/* 056C */ trunc.w.s $f6, $f4
/* 0570 */ mfc1   $v0, $f6
/* 0574 */ nop
/* 0578 */ sll    $t3, $v0, 16
/* 057C */ sra    $v0, $t3, 16
/* 0580 */ bgtz   $v0, .L58C
/* 0584 */ nop
/* 0588 */ addiu  $v0, $zero, 0x1
.L58C:
/* 058C */ lw     $t5, GOT_gDLL_amseq($gp)
/* 0590 */ addiu  $a0, $zero, 0x2
/* 0594 */ andi   $a1, $v0, 0xFF
/* 0598 */ lw     $t5, 0x0($t5)
/* 059C */ lw     $t6, 0x0($t5)
/* 05A0 */ lw     $t9, 0x38($t6)  # gDLL_amseq[13]
/* 05A4 */ jalr   $t9
/* 05A8 */ nop
/* 05AC */ lw     $gp, 0x20($sp)
.L5B0:
/* 05B0 */ lbu    $t7, 0x11($s0)
.L5B4:
/* 05B4 */ lw     $a2, 0x50($sp)
/* 05B8 */ sltiu  $at, $t7, 0x9
/* 05BC */ beql   $at, $zero, .LDF4
/* 05C0 */ lw     $ra, 0x24($sp)
/* 05C4 */ lw     $at, GOT_ro($gp)
/* 05C8 */ sll    $t7, $t7, 2
/* 05CC */ addu   $at, $at, $t7
/* 05D0 */ lw     $t7, %lo(jtbl_C)($at)
/* 05D4 */ addu   $t7, $t7, $gp
/* 05D8 */ jr     $t7
/* 05DC */ nop
.L5E0:
/* 05E0 */ lw     $t9, GOT_vec3fDistance($gp)
/* 05E4 */ lw     $a0, 0x58($sp)
/* 05E8 */ addiu  $a1, $a2, 0x18
/* 05EC */ jalr   $t9
/* 05F0 */ addiu  $a0, $a0, 0x18
/* 05F4 */ lh     $t8, 0x0($s0)
/* 05F8 */ lw     $gp, 0x20($sp)
/* 05FC */ mtc1   $t8, $f8
/* 0600 */ nop
/* 0604 */ cvt.s.w $f18, $f8
/* 0608 */ c.lt.s $f0, $f18
/* 060C */ nop
/* 0610 */ bc1fl  .LDF4
/* 0614 */ lw     $ra, 0x24($sp)
/* 0618 */ lw     $t9, GOT_bitTableSet($gp)
/* 061C */ addiu  $a0, $zero, 0x589
/* 0620 */ or     $a1, $zero, $zero
/* 0624 */ jalr   $t9
/* 0628 */ nop
/* 062C */ lw     $gp, 0x20($sp)
/* 0630 */ addiu  $t0, $zero, 0x1
/* 0634 */ sb     $t0, 0x11($s0)
/* 0638 */ lw     $t9, GOT_bitTableSet($gp)
/* 063C */ addiu  $a0, $zero, 0x129
/* 0640 */ or     $a1, $zero, $zero
/* 0644 */ jalr   $t9
/* 0648 */ nop
/* 064C */ lw     $gp, 0x20($sp)
/* 0650 */ or     $a0, $zero, $zero
/* 0654 */ lw     $a1, 0x58($sp)
/* 0658 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 065C */ addiu  $a2, $zero, -0x1
/* 0660 */ lw     $t1, 0x0($t1)
/* 0664 */ lw     $t2, 0x0($t1)
/* 0668 */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 066C */ jalr   $t9
/* 0670 */ nop
/* 0674 */ lw     $gp, 0x20($sp)
/* 0678 */ addiu  $a0, $zero, 0x102B
/* 067C */ addiu  $a1, $zero, 0x1
/* 0680 */ lw     $t9, GOT_dllLoad($gp)
/* 0684 */ jalr   $t9
/* 0688 */ nop
/* 068C */ addiu  $t3, $zero, -0x1
/* 0690 */ sw     $v0, 0x4C($sp)
/* 0694 */ sw     $t3, 0x10($sp)
/* 0698 */ sw     $zero, 0x14($sp)
/* 069C */ lw     $t4, 0x0($v0)
/* 06A0 */ lw     $gp, 0x20($sp)
/* 06A4 */ lw     $a0, 0x58($sp)
/* 06A8 */ lw     $t9, 0x4($t4)
/* 06AC */ or     $a1, $zero, $zero
/* 06B0 */ or     $a2, $zero, $zero
/* 06B4 */ jalr   $t9
/* 06B8 */ addiu  $a3, $zero, 0x1
/* 06BC */ lw     $gp, 0x20($sp)
/* 06C0 */ lw     $a0, 0x4C($sp)
/* 06C4 */ lw     $t9, GOT_dllFree($gp)
/* 06C8 */ jalr   $t9
/* 06CC */ nop
/* 06D0 */ lw     $gp, 0x20($sp)
/* 06D4 */ addiu  $a0, $zero, 0x102C
/* 06D8 */ addiu  $a1, $zero, 0x1
/* 06DC */ lw     $t9, GOT_dllLoad($gp)
/* 06E0 */ jalr   $t9
/* 06E4 */ nop
/* 06E8 */ addiu  $t5, $zero, -0x1
/* 06EC */ sw     $v0, 0x4C($sp)
/* 06F0 */ sw     $t5, 0x10($sp)
/* 06F4 */ sw     $zero, 0x14($sp)
/* 06F8 */ lw     $t6, 0x0($v0)
/* 06FC */ lw     $gp, 0x20($sp)
/* 0700 */ lw     $a0, 0x58($sp)
/* 0704 */ lw     $t9, 0x4($t6)
/* 0708 */ or     $a1, $zero, $zero
/* 070C */ or     $a2, $zero, $zero
/* 0710 */ jalr   $t9
/* 0714 */ addiu  $a3, $zero, 0x1
/* 0718 */ lw     $gp, 0x20($sp)
/* 071C */ lw     $a0, 0x4C($sp)
/* 0720 */ lw     $t9, GOT_dllFree($gp)
/* 0724 */ jalr   $t9
/* 0728 */ nop
/* 072C */ lw     $gp, 0x20($sp)
/* 0730 */ addiu  $a0, $zero, 0x126
/* 0734 */ or     $a1, $zero, $zero
/* 0738 */ lw     $t9, GOT_bitTableSet($gp)
/* 073C */ jalr   $t9
/* 0740 */ nop
/* 0744 */ lw     $gp, 0x20($sp)
/* 0748 */ addiu  $a0, $s0, 0xC
/* 074C */ lw     $t7, GOT_gDLL_modgfx($gp)
/* 0750 */ lw     $t7, 0x0($t7)
/* 0754 */ lw     $t8, 0x0($t7)
/* 0758 */ lw     $t9, 0x20($t8)  # gDLL_modgfx[7]
/* 075C */ jalr   $t9
/* 0760 */ nop
/* 0764 */ b      .LDF0
/* 0768 */ lw     $gp, 0x20($sp)
.L76C:
/* 076C */ lbu    $t0, 0x12($s0)
/* 0770 */ addiu  $at, $zero, 0x1
/* 0774 */ addiu  $t1, $zero, 0x2
/* 0778 */ bne    $t0, $at, .LDF0
/* 077C */ addiu  $t2, $zero, 0xA0
/* 0780 */ addiu  $t3, $zero, 0x1770
/* 0784 */ sb     $t1, 0x11($s0)
/* 0788 */ sh     $t2, 0x2($s0)
/* 078C */ b      .LDF0
/* 0790 */ sh     $t3, 0xE($s0)
.L794:
/* 0794 */ lw     $t5, GOT_D_8008C950($gp)
/* 0798 */ lh     $t4, 0xE($s0)
/* 079C */ lw     $a0, GOT_ro($gp)
/* 07A0 */ lbu    $t5, 0x0($t5)
/* 07A4 */ addiu  $a0, $a0, %lo(ro_0)
/* 07A8 */ subu   $t6, $t4, $t5
/* 07AC */ sh     $t6, 0xE($s0)
/* 07B0 */ lw     $t9, GOT_func_80060B20($gp)
/* 07B4 */ lh     $a1, 0xE($s0)
/* 07B8 */ jalr   $t9
/* 07BC */ nop
/* 07C0 */ lbu    $v1, 0x10($s0)
/* 07C4 */ lw     $gp, 0x20($sp)
/* 07C8 */ addiu  $at, $zero, 0x1
/* 07CC */ bnez   $v1, .L808
/* 07D0 */ nop
/* 07D4 */ lw     $t9, GOT_bitTableGet($gp)
/* 07D8 */ addiu  $a0, $zero, 0xF6
/* 07DC */ jalr   $t9
/* 07E0 */ nop
/* 07E4 */ bnez   $v0, .L8F0
/* 07E8 */ lw     $gp, 0x20($sp)
/* 07EC */ lw     $t9, GOT_bitTableSet($gp)
/* 07F0 */ addiu  $a0, $zero, 0xF6
/* 07F4 */ addiu  $a1, $zero, 0x1
/* 07F8 */ jalr   $t9
/* 07FC */ nop
/* 0800 */ b      .L8F0
/* 0804 */ lw     $gp, 0x20($sp)
.L808:
/* 0808 */ bnel   $v1, $at, .L848
/* 080C */ addiu  $at, $zero, 0x3
/* 0810 */ lw     $t9, GOT_bitTableGet($gp)
/* 0814 */ addiu  $a0, $zero, 0xF7
/* 0818 */ jalr   $t9
/* 081C */ nop
/* 0820 */ bnez   $v0, .L8F0
/* 0824 */ lw     $gp, 0x20($sp)
/* 0828 */ lw     $t9, GOT_bitTableSet($gp)
/* 082C */ addiu  $a0, $zero, 0xF7
/* 0830 */ addiu  $a1, $zero, 0x1
/* 0834 */ jalr   $t9
/* 0838 */ nop
/* 083C */ b      .L8F0
/* 0840 */ lw     $gp, 0x20($sp)
/* 0844 */ addiu  $at, $zero, 0x3
.L848:
/* 0848 */ bnel   $v1, $at, .L888
/* 084C */ addiu  $at, $zero, 0x4
/* 0850 */ lw     $t9, GOT_bitTableGet($gp)
/* 0854 */ addiu  $a0, $zero, 0xF8
/* 0858 */ jalr   $t9
/* 085C */ nop
/* 0860 */ bnez   $v0, .L8F0
/* 0864 */ lw     $gp, 0x20($sp)
/* 0868 */ lw     $t9, GOT_bitTableSet($gp)
/* 086C */ addiu  $a0, $zero, 0xF8
/* 0870 */ addiu  $a1, $zero, 0x1
/* 0874 */ jalr   $t9
/* 0878 */ nop
/* 087C */ b      .L8F0
/* 0880 */ lw     $gp, 0x20($sp)
/* 0884 */ addiu  $at, $zero, 0x4
.L888:
/* 0888 */ bne    $v1, $at, .L8F0
/* 088C */ nop
/* 0890 */ lw     $t9, GOT_bitTableGet($gp)
/* 0894 */ addiu  $a0, $zero, 0xFA
/* 0898 */ jalr   $t9
/* 089C */ nop
/* 08A0 */ bnez   $v0, .L8C0
/* 08A4 */ lw     $gp, 0x20($sp)
/* 08A8 */ lw     $t9, GOT_bitTableSet($gp)
/* 08AC */ addiu  $a0, $zero, 0xFA
/* 08B0 */ addiu  $a1, $zero, 0x1
/* 08B4 */ jalr   $t9
/* 08B8 */ nop
/* 08BC */ lw     $gp, 0x20($sp)
.L8C0:
/* 08C0 */ lw     $t9, GOT_bitTableGet($gp)
/* 08C4 */ addiu  $a0, $zero, 0xFB
/* 08C8 */ jalr   $t9
/* 08CC */ nop
/* 08D0 */ bnez   $v0, .L8F0
/* 08D4 */ lw     $gp, 0x20($sp)
/* 08D8 */ lw     $t9, GOT_bitTableSet($gp)
/* 08DC */ addiu  $a0, $zero, 0xFB
/* 08E0 */ addiu  $a1, $zero, 0x1
/* 08E4 */ jalr   $t9
/* 08E8 */ nop
/* 08EC */ lw     $gp, 0x20($sp)
.L8F0:
/* 08F0 */ lw     $t9, GOT_bitTableGet($gp)
/* 08F4 */ addiu  $a0, $zero, 0x1E7
/* 08F8 */ jalr   $t9
/* 08FC */ nop
/* 0900 */ beqz   $v0, .L998
/* 0904 */ lw     $gp, 0x20($sp)
/* 0908 */ lbu    $t7, 0x10($s0)
/* 090C */ addiu  $t9, $zero, 0x64
/* 0910 */ addiu  $at, $zero, 0x4
/* 0914 */ addiu  $t8, $t7, 0x1
/* 0918 */ andi   $t0, $t8, 0xFF
/* 091C */ sb     $t8, 0x10($s0)
/* 0920 */ bne    $t0, $at, .L97C
/* 0924 */ sh     $t9, 0x2($s0)
/* 0928 */ lw     $t6, GOT_gDLL_amseq($gp)
/* 092C */ addiu  $t1, $zero, 0x3
/* 0930 */ addiu  $t2, $zero, 0xC8
/* 0934 */ addiu  $t3, $zero, -0x3
/* 0938 */ sb     $t1, 0x11($s0)
/* 093C */ sh     $t2, 0x2($s0)
/* 0940 */ sh     $t3, 0xA($s0)
/* 0944 */ lw     $t6, 0x0($t6)
/* 0948 */ lbu    $a3, 0x9($s0)
/* 094C */ sw     $zero, 0x10($sp)
/* 0950 */ lw     $t7, 0x0($t6)
/* 0954 */ sll    $t4, $a3, 16
/* 0958 */ sra    $a3, $t4, 16
/* 095C */ lw     $t9, 0x18($t7)  # gDLL_amseq[5]
/* 0960 */ addiu  $a0, $zero, 0x3
/* 0964 */ addiu  $a1, $zero, 0xE
/* 0968 */ jalr   $t9
/* 096C */ addiu  $a2, $zero, 0x50
/* 0970 */ lw     $gp, 0x20($sp)
/* 0974 */ addiu  $t8, $zero, 0x1
/* 0978 */ sh     $t8, 0xA($s0)
.L97C:
/* 097C */ lw     $t9, GOT_bitTableSet($gp)
/* 0980 */ addiu  $a0, $zero, 0x1E7
/* 0984 */ or     $a1, $zero, $zero
/* 0988 */ jalr   $t9
/* 098C */ nop
/* 0990 */ b      .LDF0
/* 0994 */ lw     $gp, 0x20($sp)
.L998:
/* 0998 */ lh     $t0, 0xE($s0)
/* 099C */ addiu  $t1, $zero, 0x3
/* 09A0 */ bgtzl  $t0, .LDF4
/* 09A4 */ lw     $ra, 0x24($sp)
/* 09A8 */ b      .LDF0
/* 09AC */ sb     $t1, 0x11($s0)
.L9B0:
/* 09B0 */ lbu    $t2, 0x10($s0)
/* 09B4 */ addiu  $at, $zero, 0x4
/* 09B8 */ beql   $t2, $at, .LAA8
/* 09BC */ lw     $t7, 0x68($a2)
/* 09C0 */ lw     $t9, GOT_objGetGroup($gp)
/* 09C4 */ addiu  $a0, $zero, 0x4
/* 09C8 */ addiu  $a1, $sp, 0x34
/* 09CC */ jalr   $t9
/* 09D0 */ nop
/* 09D4 */ lw     $t3, 0x34($sp)
/* 09D8 */ lw     $gp, 0x20($sp)
/* 09DC */ or     $v1, $zero, $zero
/* 09E0 */ blez   $t3, .LA2C
/* 09E4 */ nop
/* 09E8 */ sw     $v0, 0x38($sp)
/* 09EC */ lw     $a1, 0x38($sp)
.L9F0:
/* 09F0 */ lw     $t9, GOT_objDelete($gp)
/* 09F4 */ sll    $t4, $v1, 2
/* 09F8 */ addu   $t5, $a1, $t4
/* 09FC */ lw     $a0, 0x0($t5)
/* 0A00 */ jalr   $t9
/* 0A04 */ sh     $v1, 0x3C($sp)
/* 0A08 */ lh     $v1, 0x3C($sp)
/* 0A0C */ lw     $t9, 0x34($sp)
/* 0A10 */ lw     $gp, 0x20($sp)
/* 0A14 */ addiu  $v1, $v1, 0x1
/* 0A18 */ sll    $t6, $v1, 16
/* 0A1C */ sra    $v1, $t6, 16
/* 0A20 */ slt    $at, $v1, $t9
/* 0A24 */ bnel   $at, $zero, .L9F0
/* 0A28 */ lw     $a1, 0x38($sp)
.LA2C:
/* 0A2C */ lw     $t1, GOT_gDLL_amseq($gp)
/* 0A30 */ sh     $zero, 0x2($s0)
/* 0A34 */ lbu    $a3, 0x9($s0)
/* 0A38 */ lw     $t1, 0x0($t1)
/* 0A3C */ sw     $zero, 0x10($sp)
/* 0A40 */ sll    $t8, $a3, 16
/* 0A44 */ lw     $t2, 0x0($t1)
/* 0A48 */ sra    $a3, $t8, 16
/* 0A4C */ addiu  $a0, $zero, 0x3
/* 0A50 */ lw     $t9, 0x18($t2)  # gDLL_amseq[5]
/* 0A54 */ addiu  $a1, $zero, 0x35
/* 0A58 */ addiu  $a2, $zero, 0x50
/* 0A5C */ jalr   $t9
/* 0A60 */ nop
/* 0A64 */ lw     $gp, 0x20($sp)
/* 0A68 */ addiu  $t3, $zero, 0x1
/* 0A6C */ sh     $t3, 0xA($s0)
/* 0A70 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 0A74 */ lw     $a1, 0x58($sp)
/* 0A78 */ addiu  $a0, $zero, 0x2
/* 0A7C */ lw     $t4, 0x0($t4)
/* 0A80 */ addiu  $a2, $zero, -0x1
/* 0A84 */ lw     $t5, 0x0($t4)
/* 0A88 */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 0A8C */ jalr   $t9
/* 0A90 */ nop
/* 0A94 */ lw     $gp, 0x20($sp)
/* 0A98 */ addiu  $t6, $zero, 0xA
/* 0A9C */ b      .LDF0
/* 0AA0 */ sh     $t6, 0x2($s0)
/* 0AA4 */ lw     $t7, 0x68($a2)
.LAA8:
/* 0AA8 */ or     $a0, $a2, $zero
/* 0AAC */ addiu  $a1, $zero, 0x1
/* 0AB0 */ lw     $t8, 0x0($t7)
/* 0AB4 */ lw     $t9, 0x9C($t8)
/* 0AB8 */ jalr   $t9
/* 0ABC */ nop
/* 0AC0 */ beqz   $v0, .LB30
/* 0AC4 */ lw     $gp, 0x20($sp)
/* 0AC8 */ lw     $t3, GOT_gDLL_amseq($gp)
/* 0ACC */ addiu  $t0, $zero, 0x1
/* 0AD0 */ sh     $t0, 0x8($s0)
/* 0AD4 */ lw     $t3, 0x0($t3)
/* 0AD8 */ lbu    $a3, 0x9($s0)
/* 0ADC */ sw     $zero, 0x10($sp)
/* 0AE0 */ lw     $t4, 0x0($t3)
/* 0AE4 */ sll    $t1, $a3, 16
/* 0AE8 */ sra    $a3, $t1, 16
/* 0AEC */ lw     $t9, 0x18($t4)  # gDLL_amseq[5]
/* 0AF0 */ addiu  $a0, $zero, 0x3
/* 0AF4 */ addiu  $a1, $zero, 0x2C
/* 0AF8 */ jalr   $t9
/* 0AFC */ addiu  $a2, $zero, 0x50
/* 0B00 */ lw     $gp, 0x20($sp)
/* 0B04 */ addiu  $t5, $zero, 0x1
/* 0B08 */ sh     $t5, 0xA($s0)
/* 0B0C */ lw     $t9, GOT_bitTableSet($gp)
/* 0B10 */ addiu  $a0, $zero, 0x129
/* 0B14 */ addiu  $a1, $zero, 0x1
/* 0B18 */ jalr   $t9
/* 0B1C */ nop
/* 0B20 */ lw     $gp, 0x20($sp)
/* 0B24 */ addiu  $t6, $zero, 0x5
/* 0B28 */ b      .LDF0
/* 0B2C */ sb     $t6, 0x11($s0)
.LB30:
/* 0B30 */ sh     $zero, 0x2($s0)
/* 0B34 */ lw     $t9, GOT_bitTableSet($gp)
/* 0B38 */ addiu  $a0, $zero, 0x126
/* 0B3C */ or     $a1, $zero, $zero
/* 0B40 */ jalr   $t9
/* 0B44 */ nop
/* 0B48 */ lw     $gp, 0x20($sp)
/* 0B4C */ addiu  $a0, $zero, 0x1
/* 0B50 */ lw     $a1, 0x58($sp)
/* 0B54 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 0B58 */ addiu  $a2, $zero, -0x1
/* 0B5C */ lw     $t7, 0x0($t7)
/* 0B60 */ lw     $t8, 0x0($t7)
/* 0B64 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 0B68 */ jalr   $t9
/* 0B6C */ nop
/* 0B70 */ lw     $gp, 0x20($sp)
/* 0B74 */ addiu  $t0, $zero, 0xA
/* 0B78 */ b      .LDF0
/* 0B7C */ sh     $t0, 0x2($s0)
.LB80:
/* 0B80 */ lw     $t9, GOT_bitTableSet($gp)
/* 0B84 */ addiu  $a0, $zero, 0x125
/* 0B88 */ or     $a1, $zero, $zero
/* 0B8C */ jalr   $t9
/* 0B90 */ nop
/* 0B94 */ lw     $gp, 0x20($sp)
/* 0B98 */ addiu  $t1, $zero, 0x5
/* 0B9C */ sb     $t1, 0x11($s0)
/* 0BA0 */ lw     $a0, 0x50($sp)
/* 0BA4 */ addiu  $a1, $zero, 0x1
/* 0BA8 */ addiu  $a2, $zero, 0x1
/* 0BAC */ lw     $t3, 0x68($a0)
/* 0BB0 */ lw     $t4, 0x0($t3)
/* 0BB4 */ lw     $t9, 0xA0($t4)
/* 0BB8 */ jalr   $t9
/* 0BBC */ nop
/* 0BC0 */ lw     $gp, 0x20($sp)
/* 0BC4 */ addiu  $a0, $zero, 0xB
/* 0BC8 */ addiu  $a1, $zero, 0x2
/* 0BCC */ lw     $t5, GOT_gDLL_gameplay($gp)
/* 0BD0 */ lw     $t5, 0x0($t5)
/* 0BD4 */ lw     $t6, 0x0($t5)
/* 0BD8 */ lw     $t9, 0x44($t6)  # gDLL_gameplay[16]
/* 0BDC */ jalr   $t9
/* 0BE0 */ nop
/* 0BE4 */ b      .LDF0
/* 0BE8 */ lw     $gp, 0x20($sp)
.LBEC:
/* 0BEC */ lw     $t9, GOT_bitTableGet($gp)
/* 0BF0 */ addiu  $a0, $zero, 0xFD
/* 0BF4 */ jalr   $t9
/* 0BF8 */ nop
/* 0BFC */ bnez   $v0, .LC1C
/* 0C00 */ lw     $gp, 0x20($sp)
/* 0C04 */ lw     $t9, GOT_bitTableSet($gp)
/* 0C08 */ addiu  $a0, $zero, 0xFD
/* 0C0C */ addiu  $a1, $zero, 0x1
/* 0C10 */ jalr   $t9
/* 0C14 */ nop
/* 0C18 */ lw     $gp, 0x20($sp)
.LC1C:
/* 0C1C */ lw     $t9, GOT_bitTableSet($gp)
/* 0C20 */ addiu  $a0, $zero, 0x127
/* 0C24 */ or     $a1, $zero, $zero
/* 0C28 */ jalr   $t9
/* 0C2C */ nop
/* 0C30 */ lw     $gp, 0x20($sp)
/* 0C34 */ addiu  $a0, $zero, 0x129
/* 0C38 */ addiu  $a1, $zero, 0x1
/* 0C3C */ lw     $t9, GOT_bitTableSet($gp)
/* 0C40 */ jalr   $t9
/* 0C44 */ nop
/* 0C48 */ lw     $gp, 0x20($sp)
/* 0C4C */ addiu  $t7, $zero, 0x7
/* 0C50 */ b      .LDF0
/* 0C54 */ sb     $t7, 0x11($s0)
.LC58:
/* 0C58 */ addiu  $t8, $zero, 0x190
/* 0C5C */ sb     $zero, 0x11($s0)
/* 0C60 */ sb     $zero, 0x12($s0)
/* 0C64 */ sh     $t8, 0x2($s0)
/* 0C68 */ sb     $zero, 0x10($s0)
/* 0C6C */ lw     $t9, GOT_bitTableSet($gp)
/* 0C70 */ addiu  $a0, $zero, 0x129
/* 0C74 */ addiu  $a1, $zero, 0x1
/* 0C78 */ jalr   $t9
/* 0C7C */ nop
/* 0C80 */ lw     $gp, 0x20($sp)
/* 0C84 */ addiu  $a0, $zero, 0x125
/* 0C88 */ or     $a1, $zero, $zero
/* 0C8C */ lw     $t9, GOT_bitTableSet($gp)
/* 0C90 */ jalr   $t9
/* 0C94 */ nop
/* 0C98 */ lw     $gp, 0x20($sp)
/* 0C9C */ addiu  $a0, $zero, 0x126
/* 0CA0 */ addiu  $a1, $zero, 0x1
/* 0CA4 */ lw     $t9, GOT_bitTableSet($gp)
/* 0CA8 */ jalr   $t9
/* 0CAC */ nop
/* 0CB0 */ lw     $gp, 0x20($sp)
/* 0CB4 */ addiu  $a0, $zero, 0x127
/* 0CB8 */ addiu  $a1, $zero, 0x1
/* 0CBC */ lw     $t9, GOT_bitTableSet($gp)
/* 0CC0 */ jalr   $t9
/* 0CC4 */ nop
/* 0CC8 */ lw     $gp, 0x20($sp)
/* 0CCC */ addiu  $a0, $zero, 0x1E7
/* 0CD0 */ or     $a1, $zero, $zero
/* 0CD4 */ lw     $t9, GOT_bitTableSet($gp)
/* 0CD8 */ jalr   $t9
/* 0CDC */ nop
/* 0CE0 */ lw     $gp, 0x20($sp)
/* 0CE4 */ addiu  $a0, $zero, 0xF6
/* 0CE8 */ or     $a1, $zero, $zero
/* 0CEC */ lw     $t9, GOT_bitTableSet($gp)
/* 0CF0 */ jalr   $t9
/* 0CF4 */ nop
/* 0CF8 */ lw     $gp, 0x20($sp)
/* 0CFC */ addiu  $a0, $zero, 0xF7
/* 0D00 */ or     $a1, $zero, $zero
/* 0D04 */ lw     $t9, GOT_bitTableSet($gp)
/* 0D08 */ jalr   $t9
/* 0D0C */ nop
/* 0D10 */ lw     $gp, 0x20($sp)
/* 0D14 */ addiu  $a0, $zero, 0xF8
/* 0D18 */ or     $a1, $zero, $zero
/* 0D1C */ lw     $t9, GOT_bitTableSet($gp)
/* 0D20 */ jalr   $t9
/* 0D24 */ nop
/* 0D28 */ lw     $gp, 0x20($sp)
/* 0D2C */ addiu  $a0, $zero, 0xF9
/* 0D30 */ or     $a1, $zero, $zero
/* 0D34 */ lw     $t9, GOT_bitTableSet($gp)
/* 0D38 */ jalr   $t9
/* 0D3C */ nop
/* 0D40 */ lw     $gp, 0x20($sp)
/* 0D44 */ addiu  $a0, $zero, 0xFA
/* 0D48 */ or     $a1, $zero, $zero
/* 0D4C */ lw     $t9, GOT_bitTableSet($gp)
/* 0D50 */ jalr   $t9
/* 0D54 */ nop
/* 0D58 */ lw     $gp, 0x20($sp)
/* 0D5C */ addiu  $a0, $zero, 0xFB
/* 0D60 */ or     $a1, $zero, $zero
/* 0D64 */ lw     $t9, GOT_bitTableSet($gp)
/* 0D68 */ jalr   $t9
/* 0D6C */ nop
/* 0D70 */ lw     $gp, 0x20($sp)
/* 0D74 */ addiu  $a0, $zero, 0x589
/* 0D78 */ addiu  $a1, $zero, 0x1
/* 0D7C */ lw     $t9, GOT_bitTableSet($gp)
/* 0D80 */ jalr   $t9
/* 0D84 */ nop
/* 0D88 */ lw     $gp, 0x20($sp)
/* 0D8C */ sh     $zero, 0xE($s0)
/* 0D90 */ addiu  $a0, $zero, 0x1012
/* 0D94 */ lw     $t9, GOT_dllLoad($gp)
/* 0D98 */ addiu  $a1, $zero, 0x1
/* 0D9C */ jalr   $t9
/* 0DA0 */ nop
/* 0DA4 */ addiu  $t0, $zero, -0x1
/* 0DA8 */ sw     $v0, 0x4C($sp)
/* 0DAC */ sw     $t0, 0x10($sp)
/* 0DB0 */ sw     $zero, 0x14($sp)
/* 0DB4 */ lw     $t1, 0x0($v0)
/* 0DB8 */ lw     $gp, 0x20($sp)
/* 0DBC */ lw     $a0, 0x58($sp)
/* 0DC0 */ lw     $t9, 0x4($t1)
/* 0DC4 */ or     $a1, $zero, $zero
/* 0DC8 */ or     $a2, $zero, $zero
/* 0DCC */ jalr   $t9
/* 0DD0 */ addiu  $a3, $zero, 0x402
/* 0DD4 */ lw     $gp, 0x20($sp)
/* 0DD8 */ sh     $v0, 0xC($s0)
/* 0DDC */ lw     $a0, 0x4C($sp)
/* 0DE0 */ lw     $t9, GOT_dllFree($gp)
/* 0DE4 */ jalr   $t9
/* 0DE8 */ nop
/* 0DEC */ lw     $gp, 0x20($sp)
.LDF0:
/* 0DF0 */ lw     $ra, 0x24($sp)
.LDF4:
/* 0DF4 */ lw     $s0, 0x1C($sp)
/* 0DF8 */ addiu  $sp, $sp, 0x58
/* 0DFC */ jr     $ra
/* 0E00 */ nop

# export 2
glabel DFSH_Shrine_update
/* 0E04 */ sw     $a0, 0x0($sp)
/* 0E08 */ jr     $ra
/* 0E0C */ nop

# export 3
glabel DFSH_Shrine_print
/* 0E10 */ lui    $gp, 0x0
/* 0E14 */ ori    $gp, $gp, 0x0
/* 0E18 */ nop
/* 0E1C */ addiu  $sp, $sp, -0x28
/* 0E20 */ sw     $ra, 0x24($sp)
/* 0E24 */ sw     $gp, 0x20($sp)
/* 0E28 */ lb     $t6, 0x3F($sp)
/* 0E2C */ lw     $t7, 0x38($sp)
/* 0E30 */ lui    $at, 0x3F80
/* 0E34 */ beql   $t6, $zero, .LE58
/* 0E38 */ lw     $ra, 0x24($sp)
/* 0E3C */ lw     $t9, GOT_objDrawModel($gp)
/* 0E40 */ mtc1   $at, $f18
/* 0E44 */ sw     $t7, 0x10($sp)
/* 0E48 */ jalr   $t9
/* 0E4C */ swc1   $f18, 0x14($sp)
/* 0E50 */ lw     $gp, 0x20($sp)
/* 0E54 */ lw     $ra, 0x24($sp)
.LE58:
/* 0E58 */ addiu  $sp, $sp, 0x28
/* 0E5C */ jr     $ra
/* 0E60 */ nop

# export 4
glabel DFSH_Shrine_free
/* 0E64 */ lui    $gp, 0x0
/* 0E68 */ ori    $gp, $gp, 0x0
/* 0E6C */ nop
/* 0E70 */ addiu  $sp, $sp, -0x20
/* 0E74 */ sw     $ra, 0x1C($sp)
/* 0E78 */ sw     $gp, 0x18($sp)
/* 0E7C */ sw     $a1, 0x24($sp)
/* 0E80 */ lw     $t6, GOT_gDLL_modgfx($gp)
/* 0E84 */ lw     $t6, 0x0($t6)
/* 0E88 */ lw     $t7, 0x0($t6)
/* 0E8C */ lw     $t9, 0x18($t7)  # gDLL_modgfx[5]
/* 0E90 */ jalr   $t9
/* 0E94 */ nop
/* 0E98 */ lw     $gp, 0x18($sp)
/* 0E9C */ addiu  $a0, $zero, 0x3
/* 0EA0 */ or     $a1, $zero, $zero
/* 0EA4 */ lw     $t8, GOT_gDLL_amseq($gp)
/* 0EA8 */ lw     $t8, 0x0($t8)
/* 0EAC */ lw     $t0, 0x0($t8)
/* 0EB0 */ lw     $t9, 0x38($t0)  # gDLL_amseq[13]
/* 0EB4 */ jalr   $t9
/* 0EB8 */ nop
/* 0EBC */ lw     $gp, 0x18($sp)
/* 0EC0 */ addiu  $a0, $zero, 0x2
/* 0EC4 */ or     $a1, $zero, $zero
/* 0EC8 */ lw     $t1, GOT_gDLL_amseq($gp)
/* 0ECC */ lw     $t1, 0x0($t1)
/* 0ED0 */ lw     $t2, 0x0($t1)
/* 0ED4 */ lw     $t9, 0x38($t2)  # gDLL_amseq[13]
/* 0ED8 */ jalr   $t9
/* 0EDC */ nop
/* 0EE0 */ lw     $gp, 0x18($sp)
/* 0EE4 */ lw     $ra, 0x1C($sp)
/* 0EE8 */ addiu  $sp, $sp, 0x20
/* 0EEC */ jr     $ra
/* 0EF0 */ nop

# export 5
glabel DFSH_Shrine_getModelFlags
/* 0EF4 */ sw     $a0, 0x0($sp)
/* 0EF8 */ or     $v0, $zero, $zero
/* 0EFC */ jr     $ra
/* 0F00 */ nop

# export 6
glabel DFSH_Shrine_getStateSize
/* 0F04 */ sw     $a0, 0x0($sp)
/* 0F08 */ sw     $a1, 0x4($sp)
/* 0F0C */ addiu  $v0, $zero, 0x16
/* 0F10 */ jr     $ra
/* 0F14 */ nop

# Sequence events: sky, music, bits and the next state of the test; fades the music.
glabel DFSH_Shrine_seqCallback
/* 0F18 */ lui    $gp, 0x0
/* 0F1C */ ori    $gp, $gp, 0x0
/* 0F20 */ nop
/* 0F24 */ addiu  $sp, $sp, -0x48
/* 0F28 */ sw     $fp, 0x40($sp)
/* 0F2C */ sw     $s1, 0x20($sp)
/* 0F30 */ or     $s1, $a0, $zero
/* 0F34 */ or     $fp, $a2, $zero
/* 0F38 */ sw     $ra, 0x44($sp)
/* 0F3C */ sw     $gp, 0x3C($sp)
/* 0F40 */ sw     $s7, 0x38($sp)
/* 0F44 */ sw     $s6, 0x34($sp)
/* 0F48 */ sw     $s5, 0x30($sp)
/* 0F4C */ sw     $s4, 0x2C($sp)
/* 0F50 */ sw     $s3, 0x28($sp)
/* 0F54 */ sw     $s2, 0x24($sp)
/* 0F58 */ sw     $s0, 0x1C($sp)
/* 0F5C */ sw     $a1, 0x4C($sp)
/* 0F60 */ sw     $a3, 0x54($sp)
/* 0F64 */ lw     $s0, 0xB8($s1)
/* 0F68 */ sb     $zero, 0x62($fp)
/* 0F6C */ lh     $v0, 0xA($s0)
/* 0F70 */ beql   $v0, $zero, .LFF4
/* 0F74 */ lbu    $t2, 0x98($fp)
/* 0F78 */ lh     $t6, 0x8($s0)
/* 0F7C */ addu   $t7, $t6, $v0
/* 0F80 */ sh     $t7, 0x8($s0)
/* 0F84 */ lh     $v1, 0x8($s0)
/* 0F88 */ slti   $at, $v1, 0x2
/* 0F8C */ beql   $at, $zero, .LFB0
/* 0F90 */ slti   $at, $v1, 0x46
/* 0F94 */ bgtz   $v0, .LFAC
/* 0F98 */ addiu  $t8, $zero, 0x1
/* 0F9C */ sh     $t8, 0x8($s0)
/* 0FA0 */ lh     $v1, 0x8($s0)
/* 0FA4 */ b      .LFCC
/* 0FA8 */ sh     $zero, 0xA($s0)
.LFAC:
/* 0FAC */ slti   $at, $v1, 0x46
.LFB0:
/* 0FB0 */ bnez   $at, .LFCC
/* 0FB4 */ nop
/* 0FB8 */ bltz   $v0, .LFCC
/* 0FBC */ addiu  $t9, $zero, 0x46
/* 0FC0 */ sh     $t9, 0x8($s0)
/* 0FC4 */ lh     $v1, 0x8($s0)
/* 0FC8 */ sh     $zero, 0xA($s0)
.LFCC:
/* 0FCC */ lw     $s7, GOT_gDLL_amseq($gp)
/* 0FD0 */ addiu  $a0, $zero, 0x3
/* 0FD4 */ andi   $a1, $v1, 0xFF
/* 0FD8 */ lw     $t0, 0x0($s7)
/* 0FDC */ lw     $t1, 0x0($t0)
/* 0FE0 */ lw     $t9, 0x38($t1)  # gDLL_amseq[13]
/* 0FE4 */ jalr   $t9
/* 0FE8 */ nop
/* 0FEC */ lw     $gp, 0x3C($sp)
/* 0FF0 */ lbu    $t2, 0x98($fp)
.LFF4:
/* 0FF4 */ lw     $s7, GOT_gDLL_amseq($gp)
/* 0FF8 */ or     $s3, $zero, $zero
/* 0FFC */ blez   $t2, .L1278
/* 1000 */ or     $s2, $fp, $zero
/* 1004 */ lw     $s6, GOT_data($gp)
/* 1008 */ addiu  $s5, $zero, 0x64
/* 100C */ addiu  $s4, $zero, -0x3
/* 1010 */ addiu  $s6, $s6, %lo(data_0)
/* 1014 */ lbu    $v0, 0x8E($s2)
.L1018:
/* 1018 */ beqz   $v0, .L125C
/* 101C */ addiu  $t3, $v0, -0x1
/* 1020 */ sltiu  $at, $t3, 0xB
/* 1024 */ beql   $at, $zero, .L1260
/* 1028 */ sb     $zero, 0x8E($s2)
/* 102C */ lw     $at, GOT_ro($gp)
/* 1030 */ sll    $t3, $t3, 2
/* 1034 */ addu   $at, $at, $t3
/* 1038 */ lw     $t3, %lo(jtbl_30)($at)
/* 103C */ addu   $t3, $t3, $gp
/* 1040 */ jr     $t3
/* 1044 */ nop
.L1048:
/* 1048 */ lw     $t9, GOT_envFxActionStart($gp)
/* 104C */ or     $a0, $s1, $zero
/* 1050 */ or     $a1, $s1, $zero
/* 1054 */ addiu  $a2, $zero, 0xC3
/* 1058 */ jalr   $t9
/* 105C */ or     $a3, $zero, $zero
/* 1060 */ b      .L125C
/* 1064 */ lw     $gp, 0x3C($sp)
.L1068:
/* 1068 */ lw     $v0, GOT_D_80092A7C($gp)
/* 106C */ addiu  $at, $zero, -0x1
/* 1070 */ or     $a1, $s1, $zero
/* 1074 */ lw     $v0, 0x0($v0)
/* 1078 */ or     $a0, $s1, $zero
/* 107C */ bne    $v0, $at, .L10A0
/* 1080 */ nop
/* 1084 */ lw     $t9, GOT_envFxActionStart($gp)
/* 1088 */ or     $a0, $s1, $zero
/* 108C */ addiu  $a2, $zero, 0x14
/* 1090 */ jalr   $t9
/* 1094 */ or     $a3, $zero, $zero
/* 1098 */ b      .L125C
/* 109C */ lw     $gp, 0x3C($sp)
.L10A0:
/* 10A0 */ lw     $t9, GOT_envFxActionStart($gp)
/* 10A4 */ or     $a1, $s1, $zero
/* 10A8 */ andi   $a2, $v0, 0xFFFF
/* 10AC */ jalr   $t9
/* 10B0 */ or     $a3, $zero, $zero
/* 10B4 */ b      .L125C
/* 10B8 */ lw     $gp, 0x3C($sp)
.L10BC:
/* 10BC */ addiu  $t4, $zero, 0x1
/* 10C0 */ b      .L125C
/* 10C4 */ sb     $t4, 0x12($s0)
.L10C8:
/* 10C8 */ addiu  $t5, $zero, 0x4
/* 10CC */ addiu  $t6, $zero, 0x2
/* 10D0 */ sb     $t5, 0x11($s0)
/* 10D4 */ sb     $t6, 0x12($s0)
/* 10D8 */ lw     $t9, GOT_bitTableSet($gp)
/* 10DC */ addiu  $a0, $zero, 0x129
/* 10E0 */ addiu  $a1, $zero, 0x1
/* 10E4 */ jalr   $t9
/* 10E8 */ nop
/* 10EC */ lw     $gp, 0x3C($sp)
/* 10F0 */ addiu  $a0, $zero, 0x125
/* 10F4 */ or     $a1, $zero, $zero
/* 10F8 */ lw     $t9, GOT_bitTableSet($gp)
/* 10FC */ jalr   $t9
/* 1100 */ nop
/* 1104 */ lw     $gp, 0x3C($sp)
/* 1108 */ addiu  $a0, $zero, 0x126
/* 110C */ addiu  $a1, $zero, 0x1
/* 1110 */ lw     $t9, GOT_bitTableSet($gp)
/* 1114 */ jalr   $t9
/* 1118 */ nop
/* 111C */ lw     $gp, 0x3C($sp)
/* 1120 */ b      .L125C
/* 1124 */ sh     $s4, 0xA($s0)
.L1128:
/* 1128 */ addiu  $t7, $zero, 0x8
/* 112C */ addiu  $t8, $zero, 0x3
/* 1130 */ sb     $t7, 0x11($s0)
/* 1134 */ sb     $t8, 0x12($s0)
/* 1138 */ sh     $s4, 0xA($s0)
/* 113C */ lw     $t9, GOT_bitTableSet($gp)
/* 1140 */ addiu  $a0, $zero, 0x129
/* 1144 */ addiu  $a1, $zero, 0x1
/* 1148 */ jalr   $t9
/* 114C */ nop
/* 1150 */ b      .L125C
/* 1154 */ lw     $gp, 0x3C($sp)
.L1158:
/* 1158 */ lw     $t9, GOT_bitTableSet($gp)
/* 115C */ addiu  $a0, $zero, 0x125
/* 1160 */ addiu  $a1, $zero, 0x1
/* 1164 */ jalr   $t9
/* 1168 */ nop
/* 116C */ b      .L125C
/* 1170 */ lw     $gp, 0x3C($sp)
.L1174:
/* 1174 */ lw     $t9, GOT_bitTableSet($gp)
/* 1178 */ addiu  $a0, $zero, 0x125
/* 117C */ or     $a1, $zero, $zero
/* 1180 */ jalr   $t9
/* 1184 */ nop
/* 1188 */ lw     $gp, 0x3C($sp)
/* 118C */ b      .L125C
/* 1190 */ sh     $s4, 0xA($s0)
.L1194:
/* 1194 */ lw     $t9, GOT_bitTableSet($gp)
/* 1198 */ addiu  $a0, $zero, 0x128
/* 119C */ addiu  $a1, $zero, 0x1
/* 11A0 */ jalr   $t9
/* 11A4 */ nop
/* 11A8 */ lw     $t0, 0x0($s6)
/* 11AC */ lw     $gp, 0x3C($sp)
/* 11B0 */ bnel   $t0, $zero, .L1260
/* 11B4 */ sb     $zero, 0x8E($s2)
/* 11B8 */ lw     $t9, GOT_blockTexFind($gp)
/* 11BC */ addiu  $a0, $zero, 0x1
/* 11C0 */ jalr   $t9
/* 11C4 */ nop
/* 11C8 */ lw     $gp, 0x3C($sp)
/* 11CC */ b      .L125C
/* 11D0 */ sw     $v0, 0x0($s6)
.L11D4:
/* 11D4 */ lw     $t9, GOT_bitTableSet($gp)
/* 11D8 */ addiu  $a0, $zero, 0x127
/* 11DC */ addiu  $a1, $zero, 0x1
/* 11E0 */ jalr   $t9
/* 11E4 */ nop
/* 11E8 */ b      .L125C
/* 11EC */ lw     $gp, 0x3C($sp)
.L11F0:
/* 11F0 */ sh     $s5, 0x8($s0)
/* 11F4 */ lw     $t2, 0x0($s7)
/* 11F8 */ lbu    $a3, 0x9($s0)
/* 11FC */ sw     $zero, 0x10($sp)
/* 1200 */ lw     $t3, 0x0($t2)
/* 1204 */ sll    $t1, $a3, 16
/* 1208 */ sra    $a3, $t1, 16
/* 120C */ lw     $t9, 0x18($t3)  # gDLL_amseq[5]
/* 1210 */ addiu  $a0, $zero, 0x3
/* 1214 */ addiu  $a1, $zero, 0x2D
/* 1218 */ jalr   $t9
/* 121C */ addiu  $a2, $zero, 0x50
/* 1220 */ b      .L125C
/* 1224 */ lw     $gp, 0x3C($sp)
.L1228:
/* 1228 */ sh     $s5, 0x8($s0)
/* 122C */ lw     $t6, 0x0($s7)
/* 1230 */ lbu    $a3, 0x9($s0)
/* 1234 */ sw     $zero, 0x10($sp)
/* 1238 */ lw     $t7, 0x0($t6)
/* 123C */ sll    $t4, $a3, 16
/* 1240 */ sra    $a3, $t4, 16
/* 1244 */ lw     $t9, 0x18($t7)  # gDLL_amseq[5]
/* 1248 */ addiu  $a0, $zero, 0x3
/* 124C */ addiu  $a1, $zero, 0x36
/* 1250 */ jalr   $t9
/* 1254 */ addiu  $a2, $zero, 0x50
/* 1258 */ lw     $gp, 0x3C($sp)
.L125C:
/* 125C */ sb     $zero, 0x8E($s2)
.L1260:
/* 1260 */ lbu    $t8, 0x98($fp)
/* 1264 */ addiu  $s3, $s3, 0x1
/* 1268 */ addiu  $s2, $s2, 0x1
/* 126C */ slt    $at, $s3, $t8
/* 1270 */ bnel   $at, $zero, .L1018
/* 1274 */ lbu    $v0, 0x8E($s2)
.L1278:
/* 1278 */ or     $v0, $zero, $zero
/* 127C */ lw     $ra, 0x44($sp)
/* 1280 */ lw     $s0, 0x1C($sp)
/* 1284 */ lw     $s1, 0x20($sp)
/* 1288 */ lw     $s2, 0x24($sp)
/* 128C */ lw     $s3, 0x28($sp)
/* 1290 */ lw     $s4, 0x2C($sp)
/* 1294 */ lw     $s5, 0x30($sp)
/* 1298 */ lw     $s6, 0x34($sp)
/* 129C */ lw     $s7, 0x38($sp)
/* 12A0 */ lw     $fp, 0x40($sp)
/* 12A4 */ jr     $ra
/* 12A8 */ addiu  $sp, $sp, 0x48

# Messages 0x30005 and 0x30006 set field 0x06 to -3 or 16.
glabel DFSH_Shrine_handleMessages
/* 12AC */ lui    $gp, 0x0
/* 12B0 */ ori    $gp, $gp, 0x0
/* 12B4 */ nop
/* 12B8 */ addiu  $sp, $sp, -0x58
/* 12BC */ sw     $fp, 0x38($sp)
/* 12C0 */ sw     $s7, 0x30($sp)
/* 12C4 */ sw     $s6, 0x2C($sp)
/* 12C8 */ sw     $s5, 0x28($sp)
/* 12CC */ or     $s5, $a0, $zero
/* 12D0 */ addiu  $s6, $sp, 0x50
/* 12D4 */ addiu  $s7, $sp, 0x54
/* 12D8 */ addiu  $fp, $sp, 0x4C
/* 12DC */ sw     $ra, 0x3C($sp)
/* 12E0 */ sw     $gp, 0x34($sp)
/* 12E4 */ sw     $s4, 0x24($sp)
/* 12E8 */ sw     $s3, 0x20($sp)
/* 12EC */ sw     $s2, 0x1C($sp)
/* 12F0 */ sw     $s1, 0x18($sp)
/* 12F4 */ sw     $s0, 0x14($sp)
/* 12F8 */ lw     $t9, GOT_objPopMessage($gp)
/* 12FC */ lw     $s0, 0xB8($s5)
/* 1300 */ sw     $zero, 0x4C($sp)
/* 1304 */ or     $a0, $s5, $zero
/* 1308 */ or     $a1, $s6, $zero
/* 130C */ or     $a2, $s7, $zero
/* 1310 */ jalr   $t9
/* 1314 */ or     $a3, $fp, $zero
/* 1318 */ beqz   $v0, .L1380
/* 131C */ lw     $gp, 0x34($sp)
/* 1320 */ lui    $s2, 0x3
/* 1324 */ lui    $s1, 0x3
/* 1328 */ ori    $s1, $s1, 0x5
/* 132C */ ori    $s2, $s2, 0x6
/* 1330 */ addiu  $s4, $zero, -0x3
/* 1334 */ addiu  $s3, $zero, 0x10
.L1338:
/* 1338 */ lw     $v0, 0x50($sp)
/* 133C */ or     $a0, $s5, $zero
/* 1340 */ beq    $v0, $s1, .L1358
/* 1344 */ nop
/* 1348 */ beql   $v0, $s2, .L1364
/* 134C */ sh     $s3, 0x6($s0)
/* 1350 */ b      .L1364
/* 1354 */ nop
.L1358:
/* 1358 */ b      .L1364
/* 135C */ sh     $s4, 0x6($s0)
/* 1360 */ sh     $s3, 0x6($s0)
.L1364:
/* 1364 */ lw     $t9, GOT_objPopMessage($gp)
/* 1368 */ or     $a1, $s6, $zero
/* 136C */ or     $a2, $s7, $zero
/* 1370 */ jalr   $t9
/* 1374 */ or     $a3, $fp, $zero
/* 1378 */ bnez   $v0, .L1338
/* 137C */ lw     $gp, 0x34($sp)
.L1380:
/* 1380 */ lw     $ra, 0x3C($sp)
/* 1384 */ lw     $s0, 0x14($sp)
/* 1388 */ lw     $s1, 0x18($sp)
/* 138C */ lw     $s2, 0x1C($sp)
/* 1390 */ lw     $s3, 0x20($sp)
/* 1394 */ lw     $s4, 0x24($sp)
/* 1398 */ lw     $s5, 0x28($sp)
/* 139C */ lw     $s6, 0x2C($sp)
/* 13A0 */ lw     $s7, 0x30($sp)
/* 13A4 */ lw     $fp, 0x38($sp)
/* 13A8 */ jr     $ra
/* 13AC */ addiu  $sp, $sp, 0x58

dll_rodata
ro_0:
    .asciz "TIMER %d\n"
    .balign 4
jtbl_C:
    .gpword .L5E0
    .gpword .L76C
    .gpword .L794
    .gpword .L9B0
    .gpword .LB80
    .gpword .LBEC
    .gpword .LDF0
    .gpword .LDF0
    .gpword .LC58
jtbl_30:
    .gpword .L1048
    .gpword .L1068
    .gpword .L10BC
    .gpword .L10C8
    .gpword .L1128
    .gpword .L1158
    .gpword .L1174
    .gpword .L11D4
    .gpword .L1194
    .gpword .L11F0
    .gpword .L1228
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x01000000
    .word 0x00000000
    .word 0x00000000
