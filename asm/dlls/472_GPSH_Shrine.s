# DLL 472 (id 0x8107): GPSH_Shrine (objects: GPSH_Shrine)
# text 0x14F0, rodata 0xC0, data 0x10, bss 0x20
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   GPSH_Shrine_ctor
dll_dtor   GPSH_Shrine_dtor
dll_export GPSH_Shrine_setup  # 0
dll_export GPSH_Shrine_control  # 1
dll_export GPSH_Shrine_update  # 2
dll_export GPSH_Shrine_print  # 3
dll_export GPSH_Shrine_free  # 4
dll_export GPSH_Shrine_getModelFlags  # 5
dll_export GPSH_Shrine_getStateSize  # 6
dll_header_end

dll_got
got_import objAllocMessages, 0x10
got_import bitTableSet, 0x14
got_import gDLL_amseq, 0x18
got_import dllLoad, 0x1C
got_import dllFree, 0x20
got_import objGetPlayer, 0x24
got_import bitTableGet, 0x28
got_import diPrintf, 0x2C
got_import D_8008C950, 0x30
got_import objGetNearestType, 0x34
got_import vec3fDistance, 0x38
got_import gDLL_animseq, 0x3C
got_import gDLL_modgfx, 0x40
got_import objGetGroup, 0x44
got_import objFreeObject, 0x48
got_import gDLL_gameplay, 0x4C
got_import objDrawModel, 0x50
got_import envFxActionStart, 0x54
got_import D_80092A7C, 0x58
got_import blockTexFind, 0x5C
got_import objPopMessage, 0x60
dll_gp_relocs
    .word GPSH_Shrine_setup
    .word GPSH_Shrine_control
    .word GPSH_Shrine_print
    .word GPSH_Shrine_free
    .word GPSH_Shrine_seqCallback
    .word GPSH_Shrine_handleMessages
dll_data_relocs
dll_got_end

dll_text

glabel GPSH_Shrine_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel GPSH_Shrine_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel GPSH_Shrine_setup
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
/* 0064 */ sb     $zero, 0x15($s0)
/* 0068 */ sb     $zero, 0x16($s0)
/* 006C */ sh     $zero, 0x2($s0)
/* 0070 */ addiu  $t8, $t8, %lo(GPSH_Shrine_seqCallback)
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
/* 0108 */ addiu  $a0, $zero, 0x149
/* 010C */ or     $a1, $zero, $zero
/* 0110 */ lw     $t9, GOT_bitTableSet($gp)
/* 0114 */ jalr   $t9
/* 0118 */ nop
/* 011C */ lw     $gp, 0x28($sp)
/* 0120 */ addiu  $a0, $zero, 0x14C
/* 0124 */ or     $a1, $zero, $zero
/* 0128 */ lw     $t9, GOT_bitTableSet($gp)
/* 012C */ jalr   $t9
/* 0130 */ nop
/* 0134 */ lw     $gp, 0x28($sp)
/* 0138 */ addiu  $a0, $zero, 0x14D
/* 013C */ or     $a1, $zero, $zero
/* 0140 */ lw     $t9, GOT_bitTableSet($gp)
/* 0144 */ jalr   $t9
/* 0148 */ nop
/* 014C */ lw     $gp, 0x28($sp)
/* 0150 */ addiu  $a0, $zero, 0x14E
/* 0154 */ or     $a1, $zero, $zero
/* 0158 */ lw     $t9, GOT_bitTableSet($gp)
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ lw     $gp, 0x28($sp)
/* 0168 */ addiu  $a0, $zero, 0x14A
/* 016C */ or     $a1, $zero, $zero
/* 0170 */ lw     $t9, GOT_bitTableSet($gp)
/* 0174 */ jalr   $t9
/* 0178 */ nop
/* 017C */ lw     $gp, 0x28($sp)
/* 0180 */ addiu  $a0, $zero, 0x14B
/* 0184 */ or     $a1, $zero, $zero
/* 0188 */ lw     $t9, GOT_bitTableSet($gp)
/* 018C */ jalr   $t9
/* 0190 */ nop
/* 0194 */ lw     $gp, 0x28($sp)
/* 0198 */ addiu  $t9, $zero, 0xC
/* 019C */ addiu  $t0, $zero, 0x1E
/* 01A0 */ lw     $t2, GOT_gDLL_amseq($gp)
/* 01A4 */ addiu  $t1, $zero, 0xC8
/* 01A8 */ sw     $zero, 0x10($s0)
/* 01AC */ sh     $t9, 0x4($s0)
/* 01B0 */ sh     $t0, 0x8($s0)
/* 01B4 */ sh     $t1, 0x2($s0)
/* 01B8 */ lw     $t2, 0x0($t2)
/* 01BC */ sw     $zero, 0x10($sp)
/* 01C0 */ addiu  $a0, $zero, 0x2
/* 01C4 */ lw     $t3, 0x0($t2)
/* 01C8 */ addiu  $a1, $zero, 0x2B
/* 01CC */ addiu  $a2, $zero, 0x50
/* 01D0 */ lw     $t9, 0x18($t3)  # gDLL_amseq[5]
/* 01D4 */ addiu  $a3, $zero, 0x1
/* 01D8 */ jalr   $t9
/* 01DC */ nop
/* 01E0 */ lw     $gp, 0x28($sp)
/* 01E4 */ sh     $zero, 0x6($s0)
/* 01E8 */ sh     $zero, 0xA($s0)
/* 01EC */ sb     $zero, 0x18($s0)
/* 01F0 */ sb     $zero, 0x19($s0)
/* 01F4 */ lw     $t9, GOT_dllLoad($gp)
/* 01F8 */ addiu  $a0, $zero, 0x1012
/* 01FC */ addiu  $a1, $zero, 0x1
/* 0200 */ jalr   $t9
/* 0204 */ nop
/* 0208 */ addiu  $t4, $zero, -0x1
/* 020C */ sw     $v0, 0x30($sp)
/* 0210 */ sw     $t4, 0x10($sp)
/* 0214 */ sw     $zero, 0x14($sp)
/* 0218 */ lw     $t5, 0x0($v0)
/* 021C */ lw     $gp, 0x28($sp)
/* 0220 */ or     $a0, $s1, $zero
/* 0224 */ lw     $t9, 0x4($t5)
/* 0228 */ addiu  $a1, $zero, 0x2
/* 022C */ or     $a2, $zero, $zero
/* 0230 */ jalr   $t9
/* 0234 */ addiu  $a3, $zero, 0x402
/* 0238 */ lw     $gp, 0x28($sp)
/* 023C */ sh     $v0, 0xC($s0)
/* 0240 */ lw     $a0, 0x30($sp)
/* 0244 */ lw     $t9, GOT_dllFree($gp)
/* 0248 */ jalr   $t9
/* 024C */ nop
/* 0250 */ lw     $gp, 0x28($sp)
/* 0254 */ lw     $at, GOT_ro($gp)
/* 0258 */ lwc1   $f4, %lo(ro_34)($at)
/* 025C */ lw     $at, GOT_bss($gp)
/* 0260 */ swc1   $f4, %lo(bss_8)($at)
/* 0264 */ lwc1   $f6, 0xC($s1)
/* 0268 */ lwc1   $f8, 0x10($s1)
/* 026C */ lwc1   $f10, 0x14($s1)
/* 0270 */ swc1   $f6, 0x18($s1)
/* 0274 */ swc1   $f8, 0x1C($s1)
/* 0278 */ swc1   $f10, 0x20($s1)
/* 027C */ lw     $ra, 0x2C($sp)
/* 0280 */ lw     $s0, 0x20($sp)
/* 0284 */ lw     $s1, 0x24($sp)
/* 0288 */ jr     $ra
/* 028C */ addiu  $sp, $sp, 0x38

# export 1
glabel GPSH_Shrine_control
/* 0290 */ lui    $gp, 0x0
/* 0294 */ ori    $gp, $gp, 0x0
/* 0298 */ nop
/* 029C */ addiu  $sp, $sp, -0x58
/* 02A0 */ sw     $ra, 0x24($sp)
/* 02A4 */ sw     $gp, 0x20($sp)
/* 02A8 */ sw     $s0, 0x1C($sp)
/* 02AC */ sw     $a0, 0x58($sp)
/* 02B0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 02B4 */ lw     $t6, 0x58($sp)
/* 02B8 */ jalr   $t9
/* 02BC */ lw     $s0, 0xB8($t6)
/* 02C0 */ lui    $at, 0x447A
/* 02C4 */ mtc1   $at, $f4
/* 02C8 */ mtc1   $zero, $f0
/* 02CC */ lw     $gp, 0x20($sp)
/* 02D0 */ sw     $v0, 0x50($sp)
/* 02D4 */ sw     $zero, 0x34($sp)
/* 02D8 */ swc1   $f4, 0x40($sp)
/* 02DC */ beqz   $v0, .LEFC
/* 02E0 */ swc1   $f0, 0x3C($sp)
/* 02E4 */ lw     $t9, GOT_bitTableGet($gp)
/* 02E8 */ addiu  $a0, $zero, 0x5B1
/* 02EC */ jalr   $t9
/* 02F0 */ nop
/* 02F4 */ beqz   $v0, .L398
/* 02F8 */ lw     $gp, 0x20($sp)
/* 02FC */ lw     $v0, 0x50($sp)
/* 0300 */ lw     $at, GOT_ro($gp)
/* 0304 */ lwc1   $f6, 0x8($v0)
/* 0308 */ lwc1   $f0, %lo(ro_38)($at)
/* 030C */ c.le.s $f0, $f6
/* 0310 */ nop
/* 0314 */ bc1f   .L390
/* 0318 */ nop
/* 031C */ lw     $at, GOT_ro($gp)
/* 0320 */ lwc1   $f8, 0xC($v0)
/* 0324 */ lw     $a0, GOT_ro($gp)
/* 0328 */ lwc1   $f2, %lo(ro_3C)($at)
/* 032C */ lw     $at, GOT_ro($gp)
/* 0330 */ addiu  $a1, $v0, 0x8
/* 0334 */ addiu  $a2, $sp, 0x3C
/* 0338 */ lwc1   $f10, %lo(ro_40)($at)
/* 033C */ lw     $at, GOT_ro($gp)
/* 0340 */ addiu  $a3, $v0, 0xC
/* 0344 */ add.s  $f16, $f8, $f10
/* 0348 */ lwc1   $f18, %lo(ro_44)($at)
/* 034C */ addiu  $a0, $a0, %lo(ro_0)
/* 0350 */ mul.s  $f4, $f16, $f18
/* 0354 */ sub.s  $f6, $f2, $f4
/* 0358 */ swc1   $f6, 0x8($v0)
/* 035C */ lw     $t9, GOT_diPrintf($gp)
/* 0360 */ jalr   $t9
/* 0364 */ nop
/* 0368 */ lw     $gp, 0x20($sp)
/* 036C */ lw     $v1, 0x50($sp)
/* 0370 */ lw     $at, GOT_ro($gp)
/* 0374 */ lwc1   $f8, 0x8($v1)
/* 0378 */ lwc1   $f0, %lo(ro_48)($at)
/* 037C */ c.lt.s $f8, $f0
/* 0380 */ nop
/* 0384 */ bc1f   .L390
/* 0388 */ nop
/* 038C */ swc1   $f0, 0x8($v1)
.L390:
/* 0390 */ b      .L470
/* 0394 */ nop
.L398:
/* 0398 */ lw     $t9, GOT_bitTableGet($gp)
/* 039C */ addiu  $a0, $zero, 0x5AD
/* 03A0 */ jalr   $t9
/* 03A4 */ nop
/* 03A8 */ beqz   $v0, .L44C
/* 03AC */ lw     $gp, 0x20($sp)
/* 03B0 */ lw     $v0, 0x50($sp)
/* 03B4 */ lw     $at, GOT_ro($gp)
/* 03B8 */ lwc1   $f10, 0x8($v0)
/* 03BC */ lwc1   $f0, %lo(ro_4C)($at)
/* 03C0 */ c.le.s $f0, $f10
/* 03C4 */ nop
/* 03C8 */ bc1f   .L444
/* 03CC */ nop
/* 03D0 */ lw     $at, GOT_ro($gp)
/* 03D4 */ lwc1   $f16, 0xC($v0)
/* 03D8 */ lw     $a0, GOT_ro($gp)
/* 03DC */ lwc1   $f2, %lo(ro_50)($at)
/* 03E0 */ lw     $at, GOT_ro($gp)
/* 03E4 */ addiu  $a1, $v0, 0x8
/* 03E8 */ addiu  $a2, $sp, 0x3C
/* 03EC */ lwc1   $f18, %lo(ro_54)($at)
/* 03F0 */ lw     $at, GOT_ro($gp)
/* 03F4 */ addiu  $a3, $v0, 0xC
/* 03F8 */ add.s  $f4, $f16, $f18
/* 03FC */ lwc1   $f6, %lo(ro_58)($at)
/* 0400 */ addiu  $a0, $a0, %lo(ro_14)
/* 0404 */ mul.s  $f8, $f4, $f6
/* 0408 */ add.s  $f10, $f8, $f2
/* 040C */ swc1   $f10, 0x8($v0)
/* 0410 */ lw     $t9, GOT_diPrintf($gp)
/* 0414 */ jalr   $t9
/* 0418 */ nop
/* 041C */ lw     $gp, 0x20($sp)
/* 0420 */ lw     $t7, 0x50($sp)
/* 0424 */ lw     $at, GOT_ro($gp)
/* 0428 */ lwc1   $f16, 0x8($t7)
/* 042C */ lwc1   $f0, %lo(ro_5C)($at)
/* 0430 */ c.lt.s $f16, $f0
/* 0434 */ nop
/* 0438 */ bc1f   .L444
/* 043C */ nop
/* 0440 */ swc1   $f0, 0x8($t7)
.L444:
/* 0444 */ b      .L470
/* 0448 */ nop
.L44C:
/* 044C */ lw     $at, GOT_ro($gp)
/* 0450 */ lw     $t8, 0x50($sp)
/* 0454 */ lwc1   $f2, %lo(ro_60)($at)
/* 0458 */ lwc1   $f18, 0x8($t8)
/* 045C */ c.eq.s $f2, $f18
/* 0460 */ nop
/* 0464 */ bc1t   .L470
/* 0468 */ nop
/* 046C */ swc1   $f2, 0x8($t8)
.L470:
/* 0470 */ lw     $t9, GOT_text($gp)
/* 0474 */ lw     $a0, 0x58($sp)
/* 0478 */ addiu  $t9, $t9, %lo(GPSH_Shrine_handleMessages)
/* 047C */ jalr   $t9
/* 0480 */ nop
/* 0484 */ lw     $gp, 0x20($sp)
/* 0488 */ addiu  $a0, $zero, 0x127
/* 048C */ addiu  $a1, $zero, 0x1
/* 0490 */ lw     $t9, GOT_bitTableSet($gp)
/* 0494 */ jalr   $t9
/* 0498 */ nop
/* 049C */ lh     $v1, 0x6($s0)
/* 04A0 */ lw     $gp, 0x20($sp)
/* 04A4 */ beql   $v1, $zero, .L51C
/* 04A8 */ lh     $v0, 0xA($s0)
/* 04AC */ lh     $t9, 0x4($s0)
/* 04B0 */ addiu  $t1, $zero, 0xC
/* 04B4 */ addu   $t0, $t9, $v1
/* 04B8 */ sh     $t0, 0x4($s0)
/* 04BC */ lh     $v0, 0x4($s0)
/* 04C0 */ slti   $at, $v0, 0xD
/* 04C4 */ beql   $at, $zero, .L4E0
/* 04C8 */ slti   $at, $v0, 0x46
/* 04CC */ sh     $t1, 0x4($s0)
/* 04D0 */ lh     $v0, 0x4($s0)
/* 04D4 */ b      .L4F4
/* 04D8 */ sh     $zero, 0x6($s0)
/* 04DC */ slti   $at, $v0, 0x46
.L4E0:
/* 04E0 */ bnez   $at, .L4F4
/* 04E4 */ addiu  $t2, $zero, 0x46
/* 04E8 */ sh     $t2, 0x4($s0)
/* 04EC */ lh     $v0, 0x4($s0)
/* 04F0 */ sh     $zero, 0x6($s0)
.L4F4:
/* 04F4 */ lw     $t3, GOT_gDLL_amseq($gp)
/* 04F8 */ addiu  $a0, $zero, 0x2
/* 04FC */ andi   $a1, $v0, 0xFF
/* 0500 */ lw     $t3, 0x0($t3)
/* 0504 */ lw     $t4, 0x0($t3)
/* 0508 */ lw     $t9, 0x38($t4)  # gDLL_amseq[13]
/* 050C */ jalr   $t9
/* 0510 */ nop
/* 0514 */ lw     $gp, 0x20($sp)
/* 0518 */ lh     $v0, 0xA($s0)
.L51C:
/* 051C */ beql   $v0, $zero, .L5A0
/* 0520 */ lh     $v0, 0x2($s0)
/* 0524 */ lh     $t5, 0x8($s0)
/* 0528 */ addu   $t6, $t5, $v0
/* 052C */ sh     $t6, 0x8($s0)
/* 0530 */ lh     $v1, 0x8($s0)
/* 0534 */ slti   $at, $v1, 0x2
/* 0538 */ beql   $at, $zero, .L55C
/* 053C */ slti   $at, $v1, 0x46
/* 0540 */ bgtz   $v0, .L558
/* 0544 */ addiu  $t7, $zero, 0x1
/* 0548 */ sh     $t7, 0x8($s0)
/* 054C */ lh     $v1, 0x8($s0)
/* 0550 */ b      .L578
/* 0554 */ sh     $zero, 0xA($s0)
.L558:
/* 0558 */ slti   $at, $v1, 0x46
.L55C:
/* 055C */ bnez   $at, .L578
/* 0560 */ nop
/* 0564 */ bltz   $v0, .L578
/* 0568 */ addiu  $t8, $zero, 0x46
/* 056C */ sh     $t8, 0x8($s0)
/* 0570 */ lh     $v1, 0x8($s0)
/* 0574 */ sh     $zero, 0xA($s0)
.L578:
/* 0578 */ lw     $t0, GOT_gDLL_amseq($gp)
/* 057C */ addiu  $a0, $zero, 0x3
/* 0580 */ andi   $a1, $v1, 0xFF
/* 0584 */ lw     $t0, 0x0($t0)
/* 0588 */ lw     $t1, 0x0($t0)
/* 058C */ lw     $t9, 0x38($t1)  # gDLL_amseq[13]
/* 0590 */ jalr   $t9
/* 0594 */ nop
/* 0598 */ lw     $gp, 0x20($sp)
/* 059C */ lh     $v0, 0x2($s0)
.L5A0:
/* 05A0 */ blez   $v0, .L644
/* 05A4 */ nop
/* 05A8 */ lw     $t2, GOT_D_8008C950($gp)
/* 05AC */ lbu    $t2, 0x0($t2)
/* 05B0 */ subu   $t3, $v0, $t2
/* 05B4 */ sh     $t3, 0x2($s0)
/* 05B8 */ lh     $t4, 0x2($s0)
/* 05BC */ bgtzl  $t4, .L610
/* 05C0 */ lbu    $t0, 0x15($s0)
/* 05C4 */ lbu    $t5, 0x18($s0)
/* 05C8 */ sh     $zero, 0x2($s0)
/* 05CC */ bnel   $t5, $zero, .L610
/* 05D0 */ lbu    $t0, 0x15($s0)
/* 05D4 */ lw     $t6, GOT_gDLL_amseq($gp)
/* 05D8 */ lh     $a3, 0x8($s0)
/* 05DC */ sw     $zero, 0x10($sp)
/* 05E0 */ lw     $t6, 0x0($t6)
/* 05E4 */ addiu  $a0, $zero, 0x3
/* 05E8 */ addiu  $a1, $zero, 0x2C
/* 05EC */ lw     $t7, 0x0($t6)
/* 05F0 */ addiu  $a2, $zero, 0x50
/* 05F4 */ lw     $t9, 0x18($t7)  # gDLL_amseq[5]
/* 05F8 */ jalr   $t9
/* 05FC */ nop
/* 0600 */ lw     $gp, 0x20($sp)
/* 0604 */ addiu  $t8, $zero, 0x1
/* 0608 */ sb     $t8, 0x18($s0)
/* 060C */ lbu    $t0, 0x15($s0)
.L610:
/* 0610 */ addiu  $at, $zero, 0x2
/* 0614 */ bnel   $t0, $at, .LF00
/* 0618 */ lw     $ra, 0x24($sp)
/* 061C */ lh     $t1, 0x2($s0)
/* 0620 */ slti   $at, $t1, 0x29
/* 0624 */ beql   $at, $zero, .LF00
/* 0628 */ lw     $ra, 0x24($sp)
/* 062C */ lbu    $t2, 0x19($s0)
/* 0630 */ addiu  $t3, $zero, 0x1
/* 0634 */ bnel   $t2, $zero, .LF00
/* 0638 */ lw     $ra, 0x24($sp)
/* 063C */ b      .LEFC
/* 0640 */ sb     $t3, 0x19($s0)
.L644:
/* 0644 */ lw     $t9, GOT_objGetNearestType($gp)
/* 0648 */ addiu  $a0, $zero, 0x10
/* 064C */ lw     $a1, 0x50($sp)
/* 0650 */ jalr   $t9
/* 0654 */ addiu  $a2, $sp, 0x40
/* 0658 */ beqz   $v0, .L7D0
/* 065C */ lw     $gp, 0x20($sp)
/* 0660 */ lui    $at, 0x4396
/* 0664 */ mtc1   $at, $f6
/* 0668 */ lwc1   $f4, 0x40($sp)
/* 066C */ lui    $at, 0x42C8
/* 0670 */ c.lt.s $f4, $f6
/* 0674 */ nop
/* 0678 */ bc1fl  .L7D4
/* 067C */ lbu    $t6, 0x15($s0)
/* 0680 */ mtc1   $at, $f2
/* 0684 */ lw     $t4, 0x50($sp)
/* 0688 */ c.lt.s $f2, $f4
/* 068C */ nop
/* 0690 */ bc1fl  .L7D4
/* 0694 */ lbu    $t6, 0x15($s0)
/* 0698 */ lwc1   $f8, 0x14($v0)
/* 069C */ lwc1   $f10, 0x14($t4)
/* 06A0 */ mtc1   $zero, $f12
/* 06A4 */ sub.s  $f16, $f8, $f10
/* 06A8 */ swc1   $f16, 0x3C($sp)
/* 06AC */ lwc1   $f18, 0x3C($sp)
/* 06B0 */ c.le.s $f18, $f12
/* 06B4 */ nop
/* 06B8 */ bc1fl  .L7D4
/* 06BC */ lbu    $t6, 0x15($s0)
/* 06C0 */ c.lt.s $f18, $f12
/* 06C4 */ lui    $at, 0xBF80
/* 06C8 */ bc1fl  .L6E4
/* 06CC */ lh     $v1, 0x8($s0)
/* 06D0 */ mtc1   $at, $f6
/* 06D4 */ nop
/* 06D8 */ mul.s  $f0, $f18, $f6
/* 06DC */ swc1   $f0, 0x3C($sp)
/* 06E0 */ lh     $v1, 0x8($s0)
.L6E4:
/* 06E4 */ addiu  $v0, $zero, 0x1E
/* 06E8 */ beql   $v0, $v1, .L6FC
/* 06EC */ lwc1   $f10, 0x3C($sp)
/* 06F0 */ sh     $v0, 0x8($s0)
/* 06F4 */ lh     $v1, 0x8($s0)
/* 06F8 */ lwc1   $f10, 0x3C($sp)
.L6FC:
/* 06FC */ lui    $at, 0x4348
/* 0700 */ mtc1   $at, $f0
/* 0704 */ sub.s  $f16, $f10, $f2
/* 0708 */ mtc1   $v1, $f4
/* 070C */ div.s  $f18, $f16, $f0
/* 0710 */ cvt.s.w $f8, $f4
/* 0714 */ mul.s  $f6, $f8, $f18
/* 0718 */ trunc.w.s $f4, $f6
/* 071C */ mfc1   $v0, $f4
/* 0720 */ nop
/* 0724 */ sll    $t6, $v0, 16
/* 0728 */ sra    $v0, $t6, 16
/* 072C */ bgtz   $v0, .L738
/* 0730 */ nop
/* 0734 */ addiu  $v0, $zero, 0x1
.L738:
/* 0738 */ lw     $t9, GOT_gDLL_amseq($gp)
/* 073C */ addiu  $a0, $zero, 0x3
/* 0740 */ andi   $a1, $v0, 0xFF
/* 0744 */ lw     $t9, 0x0($t9)
/* 0748 */ lw     $t8, 0x0($t9)
/* 074C */ lw     $t9, 0x38($t8)  # gDLL_amseq[13]
/* 0750 */ jalr   $t9
/* 0754 */ nop
/* 0758 */ lui    $at, 0x4348
/* 075C */ mtc1   $at, $f0
/* 0760 */ lui    $at, 0x42C8
/* 0764 */ mtc1   $at, $f2
/* 0768 */ lwc1   $f8, 0x3C($sp)
/* 076C */ lh     $t0, 0x4($s0)
/* 0770 */ lw     $gp, 0x20($sp)
/* 0774 */ sub.s  $f18, $f8, $f2
/* 0778 */ mtc1   $t0, $f10
/* 077C */ sub.s  $f6, $f0, $f18
/* 0780 */ cvt.s.w $f16, $f10
/* 0784 */ div.s  $f4, $f6, $f0
/* 0788 */ mul.s  $f10, $f16, $f4
/* 078C */ trunc.w.s $f8, $f10
/* 0790 */ mfc1   $v0, $f8
/* 0794 */ nop
/* 0798 */ sll    $t2, $v0, 16
/* 079C */ sra    $v0, $t2, 16
/* 07A0 */ bgtz   $v0, .L7AC
/* 07A4 */ nop
/* 07A8 */ addiu  $v0, $zero, 0x1
.L7AC:
/* 07AC */ lw     $t4, GOT_gDLL_amseq($gp)
/* 07B0 */ addiu  $a0, $zero, 0x2
/* 07B4 */ andi   $a1, $v0, 0xFF
/* 07B8 */ lw     $t4, 0x0($t4)
/* 07BC */ lw     $t5, 0x0($t4)
/* 07C0 */ lw     $t9, 0x38($t5)  # gDLL_amseq[13]
/* 07C4 */ jalr   $t9
/* 07C8 */ nop
/* 07CC */ lw     $gp, 0x20($sp)
.L7D0:
/* 07D0 */ lbu    $t6, 0x15($s0)
.L7D4:
/* 07D4 */ sltiu  $at, $t6, 0x8
/* 07D8 */ beql   $at, $zero, .LF00
/* 07DC */ lw     $ra, 0x24($sp)
/* 07E0 */ lw     $at, GOT_ro($gp)
/* 07E4 */ sll    $t6, $t6, 2
/* 07E8 */ addu   $at, $at, $t6
/* 07EC */ lw     $t6, %lo(jtbl_64)($at)
/* 07F0 */ addu   $t6, $t6, $gp
/* 07F4 */ jr     $t6
/* 07F8 */ nop
.L7FC:
/* 07FC */ lw     $t9, GOT_vec3fDistance($gp)
/* 0800 */ lw     $a0, 0x58($sp)
/* 0804 */ lw     $a1, 0x50($sp)
/* 0808 */ addiu  $a0, $a0, 0x18
/* 080C */ jalr   $t9
/* 0810 */ addiu  $a1, $a1, 0x18
/* 0814 */ lh     $t7, 0x0($s0)
/* 0818 */ lw     $gp, 0x20($sp)
/* 081C */ addiu  $t8, $zero, 0x1
/* 0820 */ mtc1   $t7, $f18
/* 0824 */ nop
/* 0828 */ cvt.s.w $f6, $f18
/* 082C */ c.lt.s $f0, $f6
/* 0830 */ nop
/* 0834 */ bc1fl  .LF00
/* 0838 */ lw     $ra, 0x24($sp)
/* 083C */ sb     $t8, 0x15($s0)
/* 0840 */ lw     $t9, GOT_bitTableSet($gp)
/* 0844 */ addiu  $a0, $zero, 0x129
/* 0848 */ or     $a1, $zero, $zero
/* 084C */ jalr   $t9
/* 0850 */ nop
/* 0854 */ lw     $gp, 0x20($sp)
/* 0858 */ or     $a0, $zero, $zero
/* 085C */ lw     $a1, 0x58($sp)
/* 0860 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 0864 */ addiu  $a2, $zero, -0x1
/* 0868 */ lw     $t0, 0x0($t0)
/* 086C */ lw     $t1, 0x0($t0)
/* 0870 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 0874 */ jalr   $t9
/* 0878 */ nop
/* 087C */ lw     $gp, 0x20($sp)
/* 0880 */ addiu  $a0, $zero, 0x102B
/* 0884 */ addiu  $a1, $zero, 0x1
/* 0888 */ lw     $t9, GOT_dllLoad($gp)
/* 088C */ jalr   $t9
/* 0890 */ nop
/* 0894 */ addiu  $t2, $zero, -0x1
/* 0898 */ sw     $v0, 0x48($sp)
/* 089C */ sw     $t2, 0x10($sp)
/* 08A0 */ sw     $zero, 0x14($sp)
/* 08A4 */ lw     $t3, 0x0($v0)
/* 08A8 */ lw     $gp, 0x20($sp)
/* 08AC */ lw     $a0, 0x58($sp)
/* 08B0 */ lw     $t9, 0x4($t3)
/* 08B4 */ addiu  $a1, $zero, 0x2
/* 08B8 */ or     $a2, $zero, $zero
/* 08BC */ jalr   $t9
/* 08C0 */ addiu  $a3, $zero, 0x1
/* 08C4 */ lw     $gp, 0x20($sp)
/* 08C8 */ lw     $a0, 0x48($sp)
/* 08CC */ lw     $t9, GOT_dllFree($gp)
/* 08D0 */ jalr   $t9
/* 08D4 */ nop
/* 08D8 */ lw     $gp, 0x20($sp)
/* 08DC */ addiu  $a0, $zero, 0x102C
/* 08E0 */ addiu  $a1, $zero, 0x1
/* 08E4 */ lw     $t9, GOT_dllLoad($gp)
/* 08E8 */ jalr   $t9
/* 08EC */ nop
/* 08F0 */ addiu  $t4, $zero, -0x1
/* 08F4 */ sw     $v0, 0x48($sp)
/* 08F8 */ sw     $t4, 0x10($sp)
/* 08FC */ sw     $zero, 0x14($sp)
/* 0900 */ lw     $t5, 0x0($v0)
/* 0904 */ lw     $gp, 0x20($sp)
/* 0908 */ lw     $a0, 0x58($sp)
/* 090C */ lw     $t9, 0x4($t5)
/* 0910 */ or     $a1, $zero, $zero
/* 0914 */ or     $a2, $zero, $zero
/* 0918 */ jalr   $t9
/* 091C */ addiu  $a3, $zero, 0x1
/* 0920 */ lw     $gp, 0x20($sp)
/* 0924 */ lw     $a0, 0x48($sp)
/* 0928 */ lw     $t9, GOT_dllFree($gp)
/* 092C */ jalr   $t9
/* 0930 */ nop
/* 0934 */ lw     $gp, 0x20($sp)
/* 0938 */ addiu  $a0, $zero, 0x126
/* 093C */ or     $a1, $zero, $zero
/* 0940 */ lw     $t9, GOT_bitTableSet($gp)
/* 0944 */ jalr   $t9
/* 0948 */ nop
/* 094C */ lw     $gp, 0x20($sp)
/* 0950 */ addiu  $a0, $s0, 0xC
/* 0954 */ lw     $t6, GOT_gDLL_modgfx($gp)
/* 0958 */ lw     $t6, 0x0($t6)
/* 095C */ lw     $t7, 0x0($t6)
/* 0960 */ lw     $t9, 0x20($t7)  # gDLL_modgfx[7]
/* 0964 */ jalr   $t9
/* 0968 */ nop
/* 096C */ lw     $gp, 0x20($sp)
/* 0970 */ addiu  $t8, $zero, -0x1
/* 0974 */ sh     $t8, 0xC($s0)
/* 0978 */ lw     $t9, GOT_bitTableSet($gp)
/* 097C */ addiu  $a0, $zero, 0x5AF
/* 0980 */ or     $a1, $zero, $zero
/* 0984 */ jalr   $t9
/* 0988 */ nop
/* 098C */ b      .LEFC
/* 0990 */ lw     $gp, 0x20($sp)
.L994:
/* 0994 */ lbu    $t0, 0x16($s0)
/* 0998 */ addiu  $at, $zero, 0x1
/* 099C */ bnel   $t0, $at, .LF00
/* 09A0 */ lw     $ra, 0x24($sp)
/* 09A4 */ lw     $t9, GOT_bitTableSet($gp)
/* 09A8 */ addiu  $a0, $zero, 0x148
/* 09AC */ addiu  $a1, $zero, 0x1
/* 09B0 */ jalr   $t9
/* 09B4 */ nop
/* 09B8 */ lw     $gp, 0x20($sp)
/* 09BC */ addiu  $t1, $zero, 0x2
/* 09C0 */ addiu  $t2, $zero, 0x50
/* 09C4 */ addiu  $t3, $zero, 0x3A98
/* 09C8 */ sb     $t1, 0x15($s0)
/* 09CC */ sh     $t2, 0x2($s0)
/* 09D0 */ b      .LEFC
/* 09D4 */ sw     $t3, 0x10($s0)
.L9D8:
/* 09D8 */ lw     $t5, GOT_D_8008C950($gp)
/* 09DC */ lw     $t4, 0x10($s0)
/* 09E0 */ lw     $a0, GOT_ro($gp)
/* 09E4 */ lbu    $t5, 0x0($t5)
/* 09E8 */ addiu  $a0, $a0, %lo(ro_28)
/* 09EC */ subu   $a1, $t4, $t5
/* 09F0 */ sw     $a1, 0x10($s0)
/* 09F4 */ lw     $t9, GOT_diPrintf($gp)
/* 09F8 */ jalr   $t9
/* 09FC */ nop
/* 0A00 */ lw     $gp, 0x20($sp)
/* 0A04 */ sb     $zero, 0x14($s0)
/* 0A08 */ addiu  $a0, $zero, 0x149
/* 0A0C */ lw     $t9, GOT_bitTableGet($gp)
/* 0A10 */ jalr   $t9
/* 0A14 */ nop
/* 0A18 */ beqz   $v0, .LA2C
/* 0A1C */ lw     $gp, 0x20($sp)
/* 0A20 */ lbu    $t7, 0x14($s0)
/* 0A24 */ addiu  $t9, $t7, 0x1
/* 0A28 */ sb     $t9, 0x14($s0)
.LA2C:
/* 0A2C */ lw     $t9, GOT_bitTableGet($gp)
/* 0A30 */ addiu  $a0, $zero, 0x14B
/* 0A34 */ jalr   $t9
/* 0A38 */ nop
/* 0A3C */ beqz   $v0, .LA50
/* 0A40 */ lw     $gp, 0x20($sp)
/* 0A44 */ lbu    $t8, 0x14($s0)
/* 0A48 */ addiu  $t0, $t8, 0x1
/* 0A4C */ sb     $t0, 0x14($s0)
.LA50:
/* 0A50 */ lw     $t9, GOT_bitTableGet($gp)
/* 0A54 */ addiu  $a0, $zero, 0x14E
/* 0A58 */ jalr   $t9
/* 0A5C */ nop
/* 0A60 */ beqz   $v0, .LA74
/* 0A64 */ lw     $gp, 0x20($sp)
/* 0A68 */ lbu    $t1, 0x14($s0)
/* 0A6C */ addiu  $t2, $t1, 0x1
/* 0A70 */ sb     $t2, 0x14($s0)
.LA74:
/* 0A74 */ lw     $t9, GOT_bitTableGet($gp)
/* 0A78 */ addiu  $a0, $zero, 0x14D
/* 0A7C */ jalr   $t9
/* 0A80 */ nop
/* 0A84 */ beqz   $v0, .LA98
/* 0A88 */ lw     $gp, 0x20($sp)
/* 0A8C */ lbu    $t3, 0x14($s0)
/* 0A90 */ addiu  $t4, $t3, 0x1
/* 0A94 */ sb     $t4, 0x14($s0)
.LA98:
/* 0A98 */ lw     $t9, GOT_bitTableGet($gp)
/* 0A9C */ addiu  $a0, $zero, 0x14C
/* 0AA0 */ jalr   $t9
/* 0AA4 */ nop
/* 0AA8 */ beqz   $v0, .LABC
/* 0AAC */ lw     $gp, 0x20($sp)
/* 0AB0 */ lbu    $t5, 0x14($s0)
/* 0AB4 */ addiu  $t6, $t5, 0x1
/* 0AB8 */ sb     $t6, 0x14($s0)
.LABC:
/* 0ABC */ lw     $t9, GOT_bitTableGet($gp)
/* 0AC0 */ addiu  $a0, $zero, 0x14A
/* 0AC4 */ jalr   $t9
/* 0AC8 */ nop
/* 0ACC */ beqz   $v0, .LAE0
/* 0AD0 */ lw     $gp, 0x20($sp)
/* 0AD4 */ lbu    $t7, 0x14($s0)
/* 0AD8 */ addiu  $t9, $t7, 0x1
/* 0ADC */ sb     $t9, 0x14($s0)
.LAE0:
/* 0AE0 */ lbu    $t8, 0x14($s0)
/* 0AE4 */ addiu  $at, $zero, 0x6
/* 0AE8 */ addiu  $t0, $zero, 0x4
/* 0AEC */ bne    $t8, $at, .LB00
/* 0AF0 */ addiu  $t1, $zero, 0x78
/* 0AF4 */ sb     $t0, 0x15($s0)
/* 0AF8 */ b      .LEFC
/* 0AFC */ sh     $t1, 0x2($s0)
.LB00:
/* 0B00 */ lw     $t2, 0x10($s0)
/* 0B04 */ addiu  $t3, $zero, 0x7
/* 0B08 */ bgtz   $t2, .LB98
/* 0B0C */ nop
/* 0B10 */ sb     $t3, 0x15($s0)
/* 0B14 */ lw     $t9, GOT_objGetGroup($gp)
/* 0B18 */ addiu  $a0, $zero, 0x12
/* 0B1C */ addiu  $a1, $sp, 0x34
/* 0B20 */ jalr   $t9
/* 0B24 */ nop
/* 0B28 */ lw     $a0, 0x34($sp)
/* 0B2C */ lw     $gp, 0x20($sp)
/* 0B30 */ beqz   $a0, .LB6C
/* 0B34 */ nop
/* 0B38 */ sw     $v0, 0x4C($sp)
.LB3C:
/* 0B3C */ lw     $t4, 0x34($sp)
/* 0B40 */ lw     $v1, 0x4C($sp)
/* 0B44 */ lw     $t9, GOT_objFreeObject($gp)
/* 0B48 */ sll    $t5, $t4, 2
/* 0B4C */ addu   $t6, $v1, $t5
/* 0B50 */ jalr   $t9
/* 0B54 */ lw     $a0, -0x4($t6)
/* 0B58 */ lw     $a0, 0x34($sp)
/* 0B5C */ lw     $gp, 0x20($sp)
/* 0B60 */ addiu  $a0, $a0, -0x1
/* 0B64 */ bnez   $a0, .LB3C
/* 0B68 */ sw     $a0, 0x34($sp)
.LB6C:
/* 0B6C */ lw     $t7, GOT_gDLL_animseq($gp)
/* 0B70 */ addiu  $a0, $zero, 0x2
/* 0B74 */ lw     $a1, 0x58($sp)
/* 0B78 */ lw     $t7, 0x0($t7)
/* 0B7C */ addiu  $a2, $zero, -0x1
/* 0B80 */ lw     $t9, 0x0($t7)
/* 0B84 */ lw     $t9, 0x48($t9)  # gDLL_animseq[17]
/* 0B88 */ jalr   $t9
/* 0B8C */ nop
/* 0B90 */ b      .LEFC
/* 0B94 */ lw     $gp, 0x20($sp)
.LB98:
/* 0B98 */ b      .LEFC
/* 0B9C */ sb     $zero, 0x14($s0)
.LBA0:
/* 0BA0 */ lw     $t9, GOT_bitTableGet($gp)
/* 0BA4 */ addiu  $a0, $zero, 0x12A
/* 0BA8 */ jalr   $t9
/* 0BAC */ nop
/* 0BB0 */ beqz   $v0, .LC20
/* 0BB4 */ lw     $gp, 0x20($sp)
/* 0BB8 */ lw     $t2, GOT_gDLL_amseq($gp)
/* 0BBC */ addiu  $t8, $zero, 0x1
/* 0BC0 */ sh     $t8, 0x8($s0)
/* 0BC4 */ lw     $t2, 0x0($t2)
/* 0BC8 */ lbu    $a3, 0x9($s0)
/* 0BCC */ sw     $zero, 0x10($sp)
/* 0BD0 */ lw     $t3, 0x0($t2)
/* 0BD4 */ sll    $t0, $a3, 16
/* 0BD8 */ sra    $a3, $t0, 16
/* 0BDC */ lw     $t9, 0x18($t3)  # gDLL_amseq[5]
/* 0BE0 */ addiu  $a0, $zero, 0x3
/* 0BE4 */ addiu  $a1, $zero, 0x2C
/* 0BE8 */ jalr   $t9
/* 0BEC */ addiu  $a2, $zero, 0x50
/* 0BF0 */ lw     $gp, 0x20($sp)
/* 0BF4 */ addiu  $t4, $zero, 0x1
/* 0BF8 */ sh     $t4, 0xA($s0)
/* 0BFC */ lw     $t9, GOT_bitTableSet($gp)
/* 0C00 */ addiu  $a0, $zero, 0x129
/* 0C04 */ addiu  $a1, $zero, 0x1
/* 0C08 */ jalr   $t9
/* 0C0C */ nop
/* 0C10 */ lw     $gp, 0x20($sp)
/* 0C14 */ addiu  $t5, $zero, 0x6
/* 0C18 */ b      .LEFC
/* 0C1C */ sb     $t5, 0x15($s0)
.LC20:
/* 0C20 */ lw     $t9, GOT_bitTableSet($gp)
/* 0C24 */ addiu  $a0, $zero, 0x126
/* 0C28 */ or     $a1, $zero, $zero
/* 0C2C */ jalr   $t9
/* 0C30 */ nop
/* 0C34 */ lw     $gp, 0x20($sp)
/* 0C38 */ lbu    $a3, 0x9($s0)
/* 0C3C */ sw     $zero, 0x10($sp)
/* 0C40 */ lw     $t8, GOT_gDLL_amseq($gp)
/* 0C44 */ sll    $t6, $a3, 16
/* 0C48 */ sra    $a3, $t6, 16
/* 0C4C */ lw     $t8, 0x0($t8)
/* 0C50 */ addiu  $a0, $zero, 0x3
/* 0C54 */ addiu  $a1, $zero, 0x2C
/* 0C58 */ lw     $t0, 0x0($t8)
/* 0C5C */ addiu  $a2, $zero, 0x50
/* 0C60 */ lw     $t9, 0x18($t0)  # gDLL_amseq[5]
/* 0C64 */ jalr   $t9
/* 0C68 */ nop
/* 0C6C */ lw     $gp, 0x20($sp)
/* 0C70 */ addiu  $t1, $zero, 0x1
/* 0C74 */ sh     $t1, 0xA($s0)
/* 0C78 */ lw     $t2, GOT_gDLL_animseq($gp)
/* 0C7C */ lw     $a1, 0x58($sp)
/* 0C80 */ addiu  $a0, $zero, 0x1
/* 0C84 */ lw     $t2, 0x0($t2)
/* 0C88 */ addiu  $a2, $zero, -0x1
/* 0C8C */ lw     $t3, 0x0($t2)
/* 0C90 */ lw     $t9, 0x48($t3)  # gDLL_animseq[17]
/* 0C94 */ jalr   $t9
/* 0C98 */ nop
/* 0C9C */ lw     $gp, 0x20($sp)
/* 0CA0 */ addiu  $t4, $zero, 0x5
/* 0CA4 */ b      .LEFC
/* 0CA8 */ sb     $t4, 0x15($s0)
.LCAC:
/* 0CAC */ lw     $t9, GOT_bitTableGet($gp)
/* 0CB0 */ addiu  $a0, $zero, 0xFD
/* 0CB4 */ jalr   $t9
/* 0CB8 */ nop
/* 0CBC */ bnez   $v0, .LCDC
/* 0CC0 */ lw     $gp, 0x20($sp)
/* 0CC4 */ lw     $t9, GOT_bitTableSet($gp)
/* 0CC8 */ addiu  $a0, $zero, 0xFD
/* 0CCC */ addiu  $a1, $zero, 0x1
/* 0CD0 */ jalr   $t9
/* 0CD4 */ nop
/* 0CD8 */ lw     $gp, 0x20($sp)
.LCDC:
/* 0CDC */ lw     $t9, GOT_bitTableSet($gp)
/* 0CE0 */ addiu  $a0, $zero, 0x12B
/* 0CE4 */ or     $a1, $zero, $zero
/* 0CE8 */ jalr   $t9
/* 0CEC */ nop
/* 0CF0 */ lw     $gp, 0x20($sp)
/* 0CF4 */ addiu  $a0, $zero, 0x127
/* 0CF8 */ or     $a1, $zero, $zero
/* 0CFC */ lw     $t9, GOT_bitTableSet($gp)
/* 0D00 */ jalr   $t9
/* 0D04 */ nop
/* 0D08 */ lw     $gp, 0x20($sp)
/* 0D0C */ addiu  $t5, $zero, 0x6
/* 0D10 */ sb     $t5, 0x15($s0)
/* 0D14 */ lw     $t9, GOT_bitTableSet($gp)
/* 0D18 */ addiu  $a0, $zero, 0x126
/* 0D1C */ addiu  $a1, $zero, 0x1
/* 0D20 */ jalr   $t9
/* 0D24 */ nop
/* 0D28 */ lw     $gp, 0x20($sp)
/* 0D2C */ addiu  $a0, $zero, 0x12A
/* 0D30 */ addiu  $a1, $zero, 0x1
/* 0D34 */ lw     $t9, GOT_bitTableSet($gp)
/* 0D38 */ jalr   $t9
/* 0D3C */ nop
/* 0D40 */ lw     $gp, 0x20($sp)
/* 0D44 */ addiu  $a0, $zero, 0xB
/* 0D48 */ addiu  $a1, $zero, 0x8
/* 0D4C */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 0D50 */ lw     $t6, 0x0($t6)
/* 0D54 */ lw     $t7, 0x0($t6)
/* 0D58 */ lw     $t9, 0x44($t7)  # gDLL_gameplay[16]
/* 0D5C */ jalr   $t9
/* 0D60 */ nop
/* 0D64 */ b      .LEFC
/* 0D68 */ lw     $gp, 0x20($sp)
.LD6C:
/* 0D6C */ addiu  $t8, $zero, 0x190
/* 0D70 */ sb     $zero, 0x15($s0)
/* 0D74 */ sb     $zero, 0x16($s0)
/* 0D78 */ sh     $t8, 0x2($s0)
/* 0D7C */ lw     $t9, GOT_bitTableSet($gp)
/* 0D80 */ addiu  $a0, $zero, 0x129
/* 0D84 */ addiu  $a1, $zero, 0x1
/* 0D88 */ jalr   $t9
/* 0D8C */ nop
/* 0D90 */ lw     $gp, 0x20($sp)
/* 0D94 */ addiu  $a0, $zero, 0x126
/* 0D98 */ addiu  $a1, $zero, 0x1
/* 0D9C */ lw     $t9, GOT_bitTableSet($gp)
/* 0DA0 */ jalr   $t9
/* 0DA4 */ nop
/* 0DA8 */ lw     $gp, 0x20($sp)
/* 0DAC */ addiu  $a0, $zero, 0x127
/* 0DB0 */ addiu  $a1, $zero, 0x1
/* 0DB4 */ lw     $t9, GOT_bitTableSet($gp)
/* 0DB8 */ jalr   $t9
/* 0DBC */ nop
/* 0DC0 */ lw     $gp, 0x20($sp)
/* 0DC4 */ addiu  $a0, $zero, 0x1012
/* 0DC8 */ addiu  $a1, $zero, 0x1
/* 0DCC */ lw     $t9, GOT_dllLoad($gp)
/* 0DD0 */ jalr   $t9
/* 0DD4 */ nop
/* 0DD8 */ addiu  $t0, $zero, -0x1
/* 0DDC */ sw     $v0, 0x48($sp)
/* 0DE0 */ sw     $t0, 0x10($sp)
/* 0DE4 */ sw     $zero, 0x14($sp)
/* 0DE8 */ lw     $t1, 0x0($v0)
/* 0DEC */ lw     $gp, 0x20($sp)
/* 0DF0 */ lw     $a0, 0x58($sp)
/* 0DF4 */ lw     $t9, 0x4($t1)
/* 0DF8 */ addiu  $a1, $zero, 0x2
/* 0DFC */ or     $a2, $zero, $zero
/* 0E00 */ jalr   $t9
/* 0E04 */ addiu  $a3, $zero, 0x402
/* 0E08 */ lw     $gp, 0x20($sp)
/* 0E0C */ sh     $v0, 0xC($s0)
/* 0E10 */ lw     $a0, 0x48($sp)
/* 0E14 */ lw     $t9, GOT_dllFree($gp)
/* 0E18 */ jalr   $t9
/* 0E1C */ nop
/* 0E20 */ lw     $gp, 0x20($sp)
/* 0E24 */ addiu  $a0, $zero, 0x149
/* 0E28 */ or     $a1, $zero, $zero
/* 0E2C */ lw     $t9, GOT_bitTableSet($gp)
/* 0E30 */ jalr   $t9
/* 0E34 */ nop
/* 0E38 */ lw     $gp, 0x20($sp)
/* 0E3C */ addiu  $a0, $zero, 0x14C
/* 0E40 */ or     $a1, $zero, $zero
/* 0E44 */ lw     $t9, GOT_bitTableSet($gp)
/* 0E48 */ jalr   $t9
/* 0E4C */ nop
/* 0E50 */ lw     $gp, 0x20($sp)
/* 0E54 */ addiu  $a0, $zero, 0x14D
/* 0E58 */ or     $a1, $zero, $zero
/* 0E5C */ lw     $t9, GOT_bitTableSet($gp)
/* 0E60 */ jalr   $t9
/* 0E64 */ nop
/* 0E68 */ lw     $gp, 0x20($sp)
/* 0E6C */ addiu  $a0, $zero, 0x14E
/* 0E70 */ or     $a1, $zero, $zero
/* 0E74 */ lw     $t9, GOT_bitTableSet($gp)
/* 0E78 */ jalr   $t9
/* 0E7C */ nop
/* 0E80 */ lw     $gp, 0x20($sp)
/* 0E84 */ addiu  $a0, $zero, 0x14A
/* 0E88 */ or     $a1, $zero, $zero
/* 0E8C */ lw     $t9, GOT_bitTableSet($gp)
/* 0E90 */ jalr   $t9
/* 0E94 */ nop
/* 0E98 */ lw     $gp, 0x20($sp)
/* 0E9C */ addiu  $a0, $zero, 0x14B
/* 0EA0 */ or     $a1, $zero, $zero
/* 0EA4 */ lw     $t9, GOT_bitTableSet($gp)
/* 0EA8 */ jalr   $t9
/* 0EAC */ nop
/* 0EB0 */ lw     $gp, 0x20($sp)
/* 0EB4 */ addiu  $a0, $zero, 0x14B
/* 0EB8 */ or     $a1, $zero, $zero
/* 0EBC */ lw     $t9, GOT_bitTableSet($gp)
/* 0EC0 */ jalr   $t9
/* 0EC4 */ nop
/* 0EC8 */ lw     $gp, 0x20($sp)
/* 0ECC */ addiu  $a0, $zero, 0x5AF
/* 0ED0 */ addiu  $a1, $zero, 0x1
/* 0ED4 */ lw     $t9, GOT_bitTableSet($gp)
/* 0ED8 */ jalr   $t9
/* 0EDC */ nop
/* 0EE0 */ lw     $gp, 0x20($sp)
/* 0EE4 */ addiu  $a0, $zero, 0x148
/* 0EE8 */ or     $a1, $zero, $zero
/* 0EEC */ lw     $t9, GOT_bitTableSet($gp)
/* 0EF0 */ jalr   $t9
/* 0EF4 */ nop
/* 0EF8 */ lw     $gp, 0x20($sp)
.LEFC:
/* 0EFC */ lw     $ra, 0x24($sp)
.LF00:
/* 0F00 */ lw     $s0, 0x1C($sp)
/* 0F04 */ addiu  $sp, $sp, 0x58
/* 0F08 */ jr     $ra
/* 0F0C */ nop

# export 2
glabel GPSH_Shrine_update
/* 0F10 */ sw     $a0, 0x0($sp)
/* 0F14 */ jr     $ra
/* 0F18 */ nop

# export 3
glabel GPSH_Shrine_print
/* 0F1C */ lui    $gp, 0x0
/* 0F20 */ ori    $gp, $gp, 0x0
/* 0F24 */ nop
/* 0F28 */ addiu  $sp, $sp, -0x28
/* 0F2C */ sw     $ra, 0x24($sp)
/* 0F30 */ sw     $gp, 0x20($sp)
/* 0F34 */ lb     $t6, 0x3F($sp)
/* 0F38 */ lw     $t7, 0x38($sp)
/* 0F3C */ lui    $at, 0x3F80
/* 0F40 */ beql   $t6, $zero, .LF64
/* 0F44 */ lw     $ra, 0x24($sp)
/* 0F48 */ lw     $t9, GOT_objDrawModel($gp)
/* 0F4C */ mtc1   $at, $f18
/* 0F50 */ sw     $t7, 0x10($sp)
/* 0F54 */ jalr   $t9
/* 0F58 */ swc1   $f18, 0x14($sp)
/* 0F5C */ lw     $gp, 0x20($sp)
/* 0F60 */ lw     $ra, 0x24($sp)
.LF64:
/* 0F64 */ addiu  $sp, $sp, 0x28
/* 0F68 */ jr     $ra
/* 0F6C */ nop

# export 4
glabel GPSH_Shrine_free
/* 0F70 */ lui    $gp, 0x0
/* 0F74 */ ori    $gp, $gp, 0x0
/* 0F78 */ nop
/* 0F7C */ addiu  $sp, $sp, -0x20
/* 0F80 */ sw     $ra, 0x1C($sp)
/* 0F84 */ sw     $gp, 0x18($sp)
/* 0F88 */ sw     $a1, 0x24($sp)
/* 0F8C */ lw     $t6, GOT_gDLL_modgfx($gp)
/* 0F90 */ lw     $t6, 0x0($t6)
/* 0F94 */ lw     $t7, 0x0($t6)
/* 0F98 */ lw     $t9, 0x18($t7)  # gDLL_modgfx[5]
/* 0F9C */ jalr   $t9
/* 0FA0 */ nop
/* 0FA4 */ lw     $gp, 0x18($sp)
/* 0FA8 */ addiu  $a0, $zero, 0x3
/* 0FAC */ or     $a1, $zero, $zero
/* 0FB0 */ lw     $t8, GOT_gDLL_amseq($gp)
/* 0FB4 */ lw     $t8, 0x0($t8)
/* 0FB8 */ lw     $t0, 0x0($t8)
/* 0FBC */ lw     $t9, 0x38($t0)  # gDLL_amseq[13]
/* 0FC0 */ jalr   $t9
/* 0FC4 */ nop
/* 0FC8 */ lw     $gp, 0x18($sp)
/* 0FCC */ addiu  $a0, $zero, 0x2
/* 0FD0 */ or     $a1, $zero, $zero
/* 0FD4 */ lw     $t1, GOT_gDLL_amseq($gp)
/* 0FD8 */ lw     $t1, 0x0($t1)
/* 0FDC */ lw     $t2, 0x0($t1)
/* 0FE0 */ lw     $t9, 0x38($t2)  # gDLL_amseq[13]
/* 0FE4 */ jalr   $t9
/* 0FE8 */ nop
/* 0FEC */ lw     $gp, 0x18($sp)
/* 0FF0 */ lw     $ra, 0x1C($sp)
/* 0FF4 */ addiu  $sp, $sp, 0x20
/* 0FF8 */ jr     $ra
/* 0FFC */ nop

# export 5
glabel GPSH_Shrine_getModelFlags
/* 1000 */ sw     $a0, 0x0($sp)
/* 1004 */ or     $v0, $zero, $zero
/* 1008 */ jr     $ra
/* 100C */ nop

# export 6
glabel GPSH_Shrine_getStateSize
/* 1010 */ sw     $a0, 0x0($sp)
/* 1014 */ sw     $a1, 0x4($sp)
/* 1018 */ addiu  $v0, $zero, 0x1C
/* 101C */ jr     $ra
/* 1020 */ nop

# Sequence events; stops the sequence of state 3 when the player walks away.
glabel GPSH_Shrine_seqCallback
/* 1024 */ lui    $gp, 0x0
/* 1028 */ ori    $gp, $gp, 0x0
/* 102C */ nop
/* 1030 */ addiu  $sp, $sp, -0x48
/* 1034 */ sw     $s5, 0x34($sp)
/* 1038 */ sw     $s1, 0x24($sp)
/* 103C */ or     $s1, $a0, $zero
/* 1040 */ or     $s5, $a2, $zero
/* 1044 */ sw     $ra, 0x3C($sp)
/* 1048 */ sw     $gp, 0x38($sp)
/* 104C */ sw     $s4, 0x30($sp)
/* 1050 */ sw     $s3, 0x2C($sp)
/* 1054 */ sw     $s2, 0x28($sp)
/* 1058 */ sw     $s0, 0x20($sp)
/* 105C */ sw     $a1, 0x4C($sp)
/* 1060 */ sw     $a3, 0x54($sp)
/* 1064 */ lw     $t9, GOT_objGetPlayer($gp)
/* 1068 */ lw     $s0, 0xB8($s1)
/* 106C */ jalr   $t9
/* 1070 */ nop
/* 1074 */ lw     $gp, 0x38($sp)
/* 1078 */ sw     $v0, 0x40($sp)
/* 107C */ addiu  $t6, $zero, -0x1
/* 1080 */ sh     $t6, 0x7A($s5)
/* 1084 */ sb     $zero, 0x62($s5)
/* 1088 */ lh     $v1, 0xA($s0)
/* 108C */ beql   $v1, $zero, .L1110
/* 1090 */ lbu    $t3, 0x98($s5)
/* 1094 */ lh     $t7, 0x8($s0)
/* 1098 */ addu   $t8, $t7, $v1
/* 109C */ sh     $t8, 0x8($s0)
/* 10A0 */ lh     $v0, 0x8($s0)
/* 10A4 */ slti   $at, $v0, 0x2
/* 10A8 */ beql   $at, $zero, .L10CC
/* 10AC */ slti   $at, $v0, 0x46
/* 10B0 */ bgtz   $v1, .L10C8
/* 10B4 */ addiu  $t9, $zero, 0x1
/* 10B8 */ sh     $t9, 0x8($s0)
/* 10BC */ lh     $v0, 0x8($s0)
/* 10C0 */ b      .L10E8
/* 10C4 */ sh     $zero, 0xA($s0)
.L10C8:
/* 10C8 */ slti   $at, $v0, 0x46
.L10CC:
/* 10CC */ bnez   $at, .L10E8
/* 10D0 */ nop
/* 10D4 */ bltz   $v1, .L10E8
/* 10D8 */ addiu  $t0, $zero, 0x46
/* 10DC */ sh     $t0, 0x8($s0)
/* 10E0 */ lh     $v0, 0x8($s0)
/* 10E4 */ sh     $zero, 0xA($s0)
.L10E8:
/* 10E8 */ lw     $t1, GOT_gDLL_amseq($gp)
/* 10EC */ addiu  $a0, $zero, 0x3
/* 10F0 */ andi   $a1, $v0, 0xFF
/* 10F4 */ lw     $t1, 0x0($t1)
/* 10F8 */ lw     $t2, 0x0($t1)
/* 10FC */ lw     $t9, 0x38($t2)  # gDLL_amseq[13]
/* 1100 */ jalr   $t9
/* 1104 */ nop
/* 1108 */ lw     $gp, 0x38($sp)
/* 110C */ lbu    $t3, 0x98($s5)
.L1110:
/* 1110 */ or     $s3, $zero, $zero
/* 1114 */ blezl  $t3, .L1354
/* 1118 */ lbu    $t0, 0x15($s0)
/* 111C */ lw     $s4, GOT_data($gp)
/* 1120 */ or     $s2, $s5, $zero
/* 1124 */ addiu  $s4, $s4, %lo(data_0)
/* 1128 */ lbu    $v0, 0x8E($s2)
.L112C:
/* 112C */ beqz   $v0, .L1334
/* 1130 */ addiu  $t4, $v0, -0x1
/* 1134 */ sltiu  $at, $t4, 0xC
/* 1138 */ beql   $at, $zero, .L1338
/* 113C */ sb     $zero, 0x8E($s2)
/* 1140 */ lw     $at, GOT_ro($gp)
/* 1144 */ sll    $t4, $t4, 2
/* 1148 */ addu   $at, $at, $t4
/* 114C */ lw     $t4, %lo(jtbl_84)($at)
/* 1150 */ addu   $t4, $t4, $gp
/* 1154 */ jr     $t4
/* 1158 */ nop
.L115C:
/* 115C */ lw     $t9, GOT_envFxActionStart($gp)
/* 1160 */ or     $a0, $s1, $zero
/* 1164 */ or     $a1, $s1, $zero
/* 1168 */ addiu  $a2, $zero, 0xCD
/* 116C */ jalr   $t9
/* 1170 */ or     $a3, $zero, $zero
/* 1174 */ b      .L1334
/* 1178 */ lw     $gp, 0x38($sp)
.L117C:
/* 117C */ lw     $v0, GOT_D_80092A7C($gp)
/* 1180 */ addiu  $at, $zero, -0x1
/* 1184 */ or     $a1, $s1, $zero
/* 1188 */ lw     $v0, 0x0($v0)
/* 118C */ or     $a0, $s1, $zero
/* 1190 */ bne    $v0, $at, .L11B4
/* 1194 */ nop
/* 1198 */ lw     $t9, GOT_envFxActionStart($gp)
/* 119C */ or     $a0, $s1, $zero
/* 11A0 */ addiu  $a2, $zero, 0x14
/* 11A4 */ jalr   $t9
/* 11A8 */ or     $a3, $zero, $zero
/* 11AC */ b      .L1334
/* 11B0 */ lw     $gp, 0x38($sp)
.L11B4:
/* 11B4 */ lw     $t9, GOT_envFxActionStart($gp)
/* 11B8 */ or     $a1, $s1, $zero
/* 11BC */ andi   $a2, $v0, 0xFFFF
/* 11C0 */ jalr   $t9
/* 11C4 */ or     $a3, $zero, $zero
/* 11C8 */ b      .L1334
/* 11CC */ lw     $gp, 0x38($sp)
.L11D0:
/* 11D0 */ addiu  $t5, $zero, 0x1
/* 11D4 */ b      .L1334
/* 11D8 */ sb     $t5, 0x16($s0)
.L11DC:
/* 11DC */ addiu  $t6, $zero, 0x4
/* 11E0 */ addiu  $t7, $zero, 0x5A
/* 11E4 */ sb     $t6, 0x15($s0)
/* 11E8 */ b      .L1334
/* 11EC */ sh     $t7, 0x2($s0)
.L11F0:
/* 11F0 */ addiu  $t8, $zero, 0x2
/* 11F4 */ sb     $t8, 0x16($s0)
/* 11F8 */ lw     $t9, GOT_bitTableSet($gp)
/* 11FC */ addiu  $a0, $zero, 0x129
/* 1200 */ addiu  $a1, $zero, 0x1
/* 1204 */ jalr   $t9
/* 1208 */ nop
/* 120C */ b      .L1334
/* 1210 */ lw     $gp, 0x38($sp)
.L1214:
/* 1214 */ addiu  $t0, $zero, 0x5
/* 1218 */ addiu  $t1, $zero, 0x3
/* 121C */ sb     $t0, 0x15($s0)
/* 1220 */ sb     $t1, 0x16($s0)
/* 1224 */ lw     $t9, GOT_bitTableSet($gp)
/* 1228 */ addiu  $a0, $zero, 0x129
/* 122C */ addiu  $a1, $zero, 0x1
/* 1230 */ jalr   $t9
/* 1234 */ nop
/* 1238 */ b      .L1334
/* 123C */ lw     $gp, 0x38($sp)
.L1240:
/* 1240 */ lw     $t9, GOT_bitTableSet($gp)
/* 1244 */ addiu  $a0, $zero, 0x12B
/* 1248 */ addiu  $a1, $zero, 0x1
/* 124C */ jalr   $t9
/* 1250 */ nop
/* 1254 */ b      .L1334
/* 1258 */ lw     $gp, 0x38($sp)
.L125C:
/* 125C */ lw     $t9, GOT_bitTableSet($gp)
/* 1260 */ addiu  $a0, $zero, 0x12B
/* 1264 */ or     $a1, $zero, $zero
/* 1268 */ jalr   $t9
/* 126C */ nop
/* 1270 */ lw     $gp, 0x38($sp)
/* 1274 */ addiu  $t2, $zero, -0x3
/* 1278 */ b      .L1334
/* 127C */ sh     $t2, 0xA($s0)
.L1280:
/* 1280 */ lw     $t9, GOT_bitTableSet($gp)
/* 1284 */ addiu  $a0, $zero, 0x128
/* 1288 */ addiu  $a1, $zero, 0x1
/* 128C */ jalr   $t9
/* 1290 */ nop
/* 1294 */ lw     $t9, 0x0($s4)
/* 1298 */ lw     $gp, 0x38($sp)
/* 129C */ bnel   $t9, $zero, .L1338
/* 12A0 */ sb     $zero, 0x8E($s2)
/* 12A4 */ lw     $t9, GOT_blockTexFind($gp)
/* 12A8 */ addiu  $a0, $zero, 0x1
/* 12AC */ jalr   $t9
/* 12B0 */ nop
/* 12B4 */ lw     $gp, 0x38($sp)
/* 12B8 */ b      .L1334
/* 12BC */ sw     $v0, 0x0($s4)
.L12C0:
/* 12C0 */ lw     $t9, GOT_bitTableSet($gp)
/* 12C4 */ addiu  $a0, $zero, 0x127
/* 12C8 */ addiu  $a1, $zero, 0x1
/* 12CC */ jalr   $t9
/* 12D0 */ nop
/* 12D4 */ b      .L1334
/* 12D8 */ lw     $gp, 0x38($sp)
.L12DC:
/* 12DC */ lw     $t6, GOT_gDLL_amseq($gp)
/* 12E0 */ addiu  $t3, $zero, 0x64
/* 12E4 */ sh     $t3, 0x8($s0)
/* 12E8 */ lw     $t6, 0x0($t6)
/* 12EC */ lbu    $a3, 0x9($s0)
/* 12F0 */ sw     $zero, 0x10($sp)
/* 12F4 */ lw     $t7, 0x0($t6)
/* 12F8 */ sll    $t4, $a3, 16
/* 12FC */ sra    $a3, $t4, 16
/* 1300 */ lw     $t9, 0x18($t7)  # gDLL_amseq[5]
/* 1304 */ addiu  $a0, $zero, 0x3
/* 1308 */ addiu  $a1, $zero, 0x30
/* 130C */ jalr   $t9
/* 1310 */ addiu  $a2, $zero, 0x50
/* 1314 */ b      .L1334
/* 1318 */ lw     $gp, 0x38($sp)
.L131C:
/* 131C */ lw     $t9, GOT_bitTableSet($gp)
/* 1320 */ addiu  $a0, $zero, 0x12D
/* 1324 */ or     $a1, $zero, $zero
/* 1328 */ jalr   $t9
/* 132C */ nop
/* 1330 */ lw     $gp, 0x38($sp)
.L1334:
/* 1334 */ sb     $zero, 0x8E($s2)
.L1338:
/* 1338 */ lbu    $t8, 0x98($s5)
/* 133C */ addiu  $s3, $s3, 0x1
/* 1340 */ addiu  $s2, $s2, 0x1
/* 1344 */ slt    $at, $s3, $t8
/* 1348 */ bnel   $at, $zero, .L112C
/* 134C */ lbu    $v0, 0x8E($s2)
/* 1350 */ lbu    $t0, 0x15($s0)
.L1354:
/* 1354 */ addiu  $at, $zero, 0x3
/* 1358 */ bnel   $t0, $at, .L13BC
/* 135C */ or     $v0, $zero, $zero
/* 1360 */ lw     $t9, GOT_vec3fDistance($gp)
/* 1364 */ lw     $a1, 0x40($sp)
/* 1368 */ addiu  $a0, $s1, 0x18
/* 136C */ jalr   $t9
/* 1370 */ addiu  $a1, $a1, 0x18
/* 1374 */ lh     $t1, 0x0($s0)
/* 1378 */ lw     $gp, 0x38($sp)
/* 137C */ mtc1   $t1, $f4
/* 1380 */ nop
/* 1384 */ cvt.s.w $f6, $f4
/* 1388 */ c.lt.s $f6, $f0
/* 138C */ nop
/* 1390 */ bc1fl  .L13BC
/* 1394 */ or     $v0, $zero, $zero
/* 1398 */ lw     $t2, GOT_gDLL_animseq($gp)
/* 139C */ lb     $a0, 0x63($s5)
/* 13A0 */ lw     $t2, 0x0($t2)
/* 13A4 */ lw     $t3, 0x0($t2)
/* 13A8 */ lw     $t9, 0x4C($t3)  # gDLL_animseq[18]
/* 13AC */ jalr   $t9
/* 13B0 */ nop
/* 13B4 */ lw     $gp, 0x38($sp)
/* 13B8 */ or     $v0, $zero, $zero
.L13BC:
/* 13BC */ lw     $ra, 0x3C($sp)
/* 13C0 */ lw     $s0, 0x20($sp)
/* 13C4 */ lw     $s1, 0x24($sp)
/* 13C8 */ lw     $s2, 0x28($sp)
/* 13CC */ lw     $s3, 0x2C($sp)
/* 13D0 */ lw     $s4, 0x30($sp)
/* 13D4 */ lw     $s5, 0x34($sp)
/* 13D8 */ jr     $ra
/* 13DC */ addiu  $sp, $sp, 0x48

# same code as MMSH_Shrine_handleMessages: Messages 0x30005 and 0x30006 set field 0x06 to -3 or 16.
glabel GPSH_Shrine_handleMessages
/* 13E0 */ lui    $gp, 0x0
/* 13E4 */ ori    $gp, $gp, 0x0
/* 13E8 */ nop
/* 13EC */ addiu  $sp, $sp, -0x58
/* 13F0 */ sw     $fp, 0x38($sp)
/* 13F4 */ sw     $s7, 0x30($sp)
/* 13F8 */ sw     $s6, 0x2C($sp)
/* 13FC */ sw     $s5, 0x28($sp)
/* 1400 */ or     $s5, $a0, $zero
/* 1404 */ addiu  $s6, $sp, 0x50
/* 1408 */ addiu  $s7, $sp, 0x54
/* 140C */ addiu  $fp, $sp, 0x4C
/* 1410 */ sw     $ra, 0x3C($sp)
/* 1414 */ sw     $gp, 0x34($sp)
/* 1418 */ sw     $s4, 0x24($sp)
/* 141C */ sw     $s3, 0x20($sp)
/* 1420 */ sw     $s2, 0x1C($sp)
/* 1424 */ sw     $s1, 0x18($sp)
/* 1428 */ sw     $s0, 0x14($sp)
/* 142C */ lw     $t9, GOT_objPopMessage($gp)
/* 1430 */ lw     $s0, 0xB8($s5)
/* 1434 */ sw     $zero, 0x4C($sp)
/* 1438 */ or     $a0, $s5, $zero
/* 143C */ or     $a1, $s6, $zero
/* 1440 */ or     $a2, $s7, $zero
/* 1444 */ jalr   $t9
/* 1448 */ or     $a3, $fp, $zero
/* 144C */ beqz   $v0, .L14B4
/* 1450 */ lw     $gp, 0x34($sp)
/* 1454 */ lui    $s2, 0x3
/* 1458 */ lui    $s1, 0x3
/* 145C */ ori    $s1, $s1, 0x5
/* 1460 */ ori    $s2, $s2, 0x6
/* 1464 */ addiu  $s4, $zero, -0x3
/* 1468 */ addiu  $s3, $zero, 0x10
.L146C:
/* 146C */ lw     $v0, 0x50($sp)
/* 1470 */ or     $a0, $s5, $zero
/* 1474 */ beq    $v0, $s1, .L148C
/* 1478 */ nop
/* 147C */ beql   $v0, $s2, .L1498
/* 1480 */ sh     $s3, 0x6($s0)
/* 1484 */ b      .L1498
/* 1488 */ nop
.L148C:
/* 148C */ b      .L1498
/* 1490 */ sh     $s4, 0x6($s0)
/* 1494 */ sh     $s3, 0x6($s0)
.L1498:
/* 1498 */ lw     $t9, GOT_objPopMessage($gp)
/* 149C */ or     $a1, $s6, $zero
/* 14A0 */ or     $a2, $s7, $zero
/* 14A4 */ jalr   $t9
/* 14A8 */ or     $a3, $fp, $zero
/* 14AC */ bnez   $v0, .L146C
/* 14B0 */ lw     $gp, 0x34($sp)
.L14B4:
/* 14B4 */ lw     $ra, 0x3C($sp)
/* 14B8 */ lw     $s0, 0x14($sp)
/* 14BC */ lw     $s1, 0x18($sp)
/* 14C0 */ lw     $s2, 0x1C($sp)
/* 14C4 */ lw     $s3, 0x20($sp)
/* 14C8 */ lw     $s4, 0x24($sp)
/* 14CC */ lw     $s5, 0x28($sp)
/* 14D0 */ lw     $s6, 0x2C($sp)
/* 14D4 */ lw     $s7, 0x30($sp)
/* 14D8 */ lw     $fp, 0x38($sp)
/* 14DC */ jr     $ra
/* 14E0 */ addiu  $sp, $sp, 0x58
/* 14E4 */ nop
/* 14E8 */ nop
/* 14EC */ nop

dll_rodata
ro_0:
    .asciz "scale %f %f  %f\n"
    .balign 4
ro_14:
    .asciz "scale %f %f  %f\n"
    .balign 4
ro_28:
    .asciz "\ntime %d\n"
    .balign 4
ro_34:
    .word 0x3727C5AC  # 1e-05f
ro_38:
    .word 0x3CD91687  # 0.0265f
ro_3C:
    .word 0x3D4AC083  # 0.0495f
ro_40:
    .word 0xC6800400  # -16386f
ro_44:
    .word 0x3A03126F  # 0.0005f
ro_48:
    .word 0x3CD91687  # 0.0265f
ro_4C:
    .word 0x3CD91687  # 0.0265f
ro_50:
    .word 0x3D4AC083  # 0.0495f
ro_54:
    .word 0xC673F400  # -15613f
ro_58:
    .word 0x3A03126F  # 0.0005f
ro_5C:
    .word 0x3CD91687  # 0.0265f
ro_60:
    .word 0x3D4AC083  # 0.0495f
jtbl_64:
    .gpword .L7FC
    .gpword .L994
    .gpword .L9D8
    .gpword .LEFC
    .gpword .LBA0
    .gpword .LCAC
    .gpword .LEFC
    .gpword .LD6C
jtbl_84:
    .gpword .L115C
    .gpword .L117C
    .gpword .L11D0
    .gpword .L11DC
    .gpword .L11F0
    .gpword .L1214
    .gpword .L1240
    .gpword .L125C
    .gpword .L12C0
    .gpword .L1280
    .gpword .L12DC
    .gpword .L131C
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x8
bss_8: .space 0x18
