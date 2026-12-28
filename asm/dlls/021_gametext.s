# DLL 21 (id 0x15): gametext (reads GAMETEXT.bin: line N of text M in the current language)
# text 0x5A0, rodata 0x0, data 0x10, bss 0x20
.include "dll.inc"

dll_header 6, 1, 1
dll_ctor   gametext_ctor
dll_dtor   gametext_dtor
dll_export gametextGetLanguageCount  # 0
dll_export gametextGetTextCount  # 1
dll_export gametextSetLanguage  # 2
dll_export gametextGetLanguage  # 3
dll_export gametextLoad  # 4
dll_export gametextLoadLine  # 5
dll_header_end

dll_got
got_import mmAlloc, 0x10
got_import queueReadFilePart, 0x14
got_import mmFree, 0x18
got_func   gametextSetLanguage, 0x1C
got_import strlen, 0x20
got_import bcopy, 0x24
dll_gp_relocs
    .word gametext_ctor
    .word gametext_dtor
    .word gametextGetLanguageCount
    .word gametextGetTextCount
    .word gametextSetLanguage
    .word gametextGetLanguage
    .word gametextLoad
    .word gametextLoadLine
dll_data_relocs
dll_got_end

dll_text

glabel gametext_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x28
/* 0010 */ sw     $ra, 0x1C($sp)
/* 0014 */ sw     $gp, 0x18($sp)
/* 0018 */ sw     $a0, 0x28($sp)
/* 001C */ lw     $t9, GOT_mmAlloc($gp)
/* 0020 */ addiu  $a0, $zero, 0x4
/* 0024 */ addiu  $a1, $zero, 0x19
/* 0028 */ jalr   $t9
/* 002C */ or     $a2, $zero, $zero
/* 0030 */ lw     $gp, 0x18($sp)
/* 0034 */ sw     $v0, 0x24($sp)
/* 0038 */ or     $a0, $v0, $zero
/* 003C */ lw     $t9, GOT_queueReadFilePart($gp)
/* 0040 */ addiu  $a1, $zero, 0x14
/* 0044 */ or     $a2, $zero, $zero
/* 0048 */ jalr   $t9
/* 004C */ addiu  $a3, $zero, 0x4
/* 0050 */ lw     $gp, 0x18($sp)
/* 0054 */ lw     $a0, 0x24($sp)
/* 0058 */ lw     $at, GOT_bss($gp)
/* 005C */ lhu    $t6, 0x0($a0)
/* 0060 */ lw     $t9, GOT_mmFree($gp)
/* 0064 */ sh     $t6, %lo(bss_0)($at)
/* 0068 */ lw     $at, GOT_bss($gp)
/* 006C */ lhu    $t7, 0x2($a0)
/* 0070 */ jalr   $t9
/* 0074 */ sh     $t7, %lo(bss_2)($at)
/* 0078 */ lw     $gp, 0x18($sp)
/* 007C */ addiu  $a1, $zero, 0x19
/* 0080 */ or     $a2, $zero, $zero
/* 0084 */ lw     $t8, GOT_bss($gp)
/* 0088 */ lw     $v0, GOT_bss($gp)
/* 008C */ lhu    $t8, %lo(bss_2)($t8)
/* 0090 */ addiu  $v0, $v0, %lo(bss_4)
/* 0094 */ sll    $t9, $t8, 2
/* 0098 */ addu   $t9, $t9, $t8
/* 009C */ addiu  $t0, $t9, 0x4
/* 00A0 */ sh     $t0, 0x0($v0)
/* 00A4 */ lw     $t9, GOT_mmAlloc($gp)
/* 00A8 */ andi   $a0, $t0, 0xFFFF
/* 00AC */ jalr   $t9
/* 00B0 */ nop
/* 00B4 */ lw     $gp, 0x18($sp)
/* 00B8 */ addiu  $t1, $v0, 0x4
/* 00BC */ or     $a0, $zero, $zero
/* 00C0 */ lw     $a2, GOT_bss($gp)
/* 00C4 */ lw     $a1, GOT_bss($gp)
/* 00C8 */ lw     $at, GOT_bss($gp)
/* 00CC */ addiu  $a2, $a2, %lo(bss_8)
/* 00D0 */ sw     $v0, 0x0($a2)
/* 00D4 */ lhu    $a1, %lo(bss_2)($a1)
/* 00D8 */ sw     $t1, %lo(bss_10)($at)
/* 00DC */ lw     $at, GOT_bss($gp)
/* 00E0 */ addu   $t2, $a1, $v0
/* 00E4 */ addiu  $t3, $t2, 0x4
/* 00E8 */ sll    $t4, $a1, 2
/* 00EC */ lw     $t9, GOT_gametextSetLanguage($gp)
/* 00F0 */ subu   $t4, $t4, $a1
/* 00F4 */ sw     $t3, %lo(bss_14)($at)
/* 00F8 */ lw     $at, GOT_bss($gp)
/* 00FC */ addu   $t5, $t4, $v0
/* 0100 */ addiu  $t6, $t5, 0x4
/* 0104 */ jalr   $t9
/* 0108 */ sw     $t6, %lo(bss_18)($at)
/* 010C */ lw     $gp, 0x18($sp)
/* 0110 */ lw     $ra, 0x1C($sp)
/* 0114 */ addiu  $sp, $sp, 0x28
/* 0118 */ jr     $ra
/* 011C */ nop

glabel gametext_dtor
/* 0120 */ lui    $gp, 0x0
/* 0124 */ ori    $gp, $gp, 0x0
/* 0128 */ nop
/* 012C */ addiu  $sp, $sp, -0x20
/* 0130 */ sw     $ra, 0x1C($sp)
/* 0134 */ sw     $gp, 0x18($sp)
/* 0138 */ sw     $a0, 0x20($sp)
/* 013C */ lw     $t9, GOT_mmFree($gp)
/* 0140 */ lw     $a0, GOT_bss($gp)
/* 0144 */ jalr   $t9
/* 0148 */ lw     $a0, %lo(bss_8)($a0)
/* 014C */ lw     $gp, 0x18($sp)
/* 0150 */ lw     $ra, 0x1C($sp)
/* 0154 */ addiu  $sp, $sp, 0x20
/* 0158 */ jr     $ra
/* 015C */ nop

# returns the first number of GAMETEXT.tab, the number of languages
# export 0
glabel gametextGetLanguageCount
/* 0160 */ lui    $gp, 0x0
/* 0164 */ ori    $gp, $gp, 0x0
/* 0168 */ nop
/* 016C */ lw     $v0, GOT_bss($gp)
/* 0170 */ lhu    $v0, %lo(bss_0)($v0)
/* 0174 */ jr     $ra
/* 0178 */ nop

# returns the second number of GAMETEXT.tab; the tables of a language are this long
# export 1
glabel gametextGetTextCount
/* 017C */ lui    $gp, 0x0
/* 0180 */ ori    $gp, $gp, 0x0
/* 0184 */ nop
/* 0188 */ lw     $v0, GOT_bss($gp)
/* 018C */ lhu    $v0, %lo(bss_2)($v0)
/* 0190 */ jr     $ra
/* 0194 */ nop

# Loads the table of the language from GAMETEXT.tab.
# export 2
glabel gametextSetLanguage
/* 0198 */ lui    $gp, 0x0
/* 019C */ ori    $gp, $gp, 0x0
/* 01A0 */ nop
/* 01A4 */ lw     $v0, GOT_data($gp)
/* 01A8 */ addiu  $sp, $sp, -0x20
/* 01AC */ sw     $ra, 0x1C($sp)
/* 01B0 */ sw     $gp, 0x18($sp)
/* 01B4 */ sw     $a0, 0x20($sp)
/* 01B8 */ addiu  $v0, $v0, %lo(data_0)
/* 01BC */ lw     $a3, GOT_bss($gp)
/* 01C0 */ lb     $t6, 0x23($sp)
/* 01C4 */ lb     $t7, 0x0($v0)
/* 01C8 */ lhu    $a3, %lo(bss_4)($a3)
/* 01CC */ lb     $t8, 0x23($sp)
/* 01D0 */ multu  $a3, $t6
/* 01D4 */ mflo   $a2
/* 01D8 */ addiu  $a2, $a2, 0x4
/* 01DC */ beql   $t6, $t7, .L218
/* 01E0 */ lw     $ra, 0x1C($sp)
/* 01E4 */ sb     $t8, 0x0($v0)
/* 01E8 */ lw     $t9, GOT_queueReadFilePart($gp)
/* 01EC */ lw     $a0, GOT_bss($gp)
/* 01F0 */ addiu  $a1, $zero, 0x14
/* 01F4 */ jalr   $t9
/* 01F8 */ lw     $a0, %lo(bss_8)($a0)
/* 01FC */ lw     $gp, 0x18($sp)
/* 0200 */ lw     $t9, GOT_bss($gp)
/* 0204 */ lw     $at, GOT_bss($gp)
/* 0208 */ lw     $t9, %lo(bss_8)($t9)
/* 020C */ lw     $t0, 0x0($t9)
/* 0210 */ sw     $t0, %lo(bss_C)($at)
/* 0214 */ lw     $ra, 0x1C($sp)
.L218:
/* 0218 */ addiu  $sp, $sp, 0x20
/* 021C */ jr     $ra
/* 0220 */ nop

# Number of the language in use.
# export 3
glabel gametextGetLanguage
/* 0224 */ lui    $gp, 0x0
/* 0228 */ ori    $gp, $gp, 0x0
/* 022C */ nop
/* 0230 */ lw     $v0, GOT_data($gp)
/* 0234 */ lb     $v0, %lo(data_0)($v0)
/* 0238 */ jr     $ra
/* 023C */ nop

# Loads all lines of a text and makes a table of their addresses.
# export 4
glabel gametextLoad
/* 0240 */ lui    $gp, 0x0
/* 0244 */ ori    $gp, $gp, 0x0
/* 0248 */ nop
/* 024C */ addiu  $sp, $sp, -0x40
/* 0250 */ lw     $t1, GOT_bss($gp)
/* 0254 */ sw     $s0, 0x14($sp)
/* 0258 */ andi   $s0, $a0, 0xFFFF
/* 025C */ sw     $ra, 0x1C($sp)
/* 0260 */ sw     $gp, 0x18($sp)
/* 0264 */ sw     $a0, 0x40($sp)
/* 0268 */ addiu  $t1, $t1, %lo(bss_10)
/* 026C */ lw     $t6, 0x0($t1)
/* 0270 */ lw     $t3, GOT_bss($gp)
/* 0274 */ sll    $t0, $s0, 1
/* 0278 */ addu   $t7, $s0, $t6
/* 027C */ lbu    $a0, 0x0($t7)
/* 0280 */ lw     $t3, %lo(bss_14)($t3)
/* 0284 */ addiu  $a1, $zero, 0x19
/* 0288 */ sll    $t8, $a0, 2
/* 028C */ addiu  $a0, $t8, 0xC
/* 0290 */ bgez   $a0, .L2A4
/* 0294 */ andi   $v0, $a0, 0x7
/* 0298 */ beqz   $v0, .L2A4
/* 029C */ nop
/* 02A0 */ addiu  $v0, $v0, -0x8
.L2A4:
/* 02A4 */ sw     $v0, 0x34($sp)
/* 02A8 */ addu   $t4, $t3, $t0
/* 02AC */ lhu    $t5, 0x0($t4)
/* 02B0 */ addu   $t9, $a0, $v0
/* 02B4 */ sw     $t0, 0x24($sp)
/* 02B8 */ addu   $a0, $t9, $t5
/* 02BC */ lw     $t9, GOT_mmAlloc($gp)
/* 02C0 */ or     $a2, $zero, $zero
/* 02C4 */ jalr   $t9
/* 02C8 */ nop
/* 02CC */ lw     $gp, 0x18($sp)
/* 02D0 */ lw     $t0, 0x24($sp)
/* 02D4 */ addiu  $v1, $v0, 0xC
/* 02D8 */ lw     $t1, GOT_bss($gp)
/* 02DC */ sw     $v1, 0x8($v0)
/* 02E0 */ addiu  $a1, $zero, 0x13
/* 02E4 */ addiu  $t1, $t1, %lo(bss_10)
/* 02E8 */ lw     $t6, 0x0($t1)
/* 02EC */ addu   $t7, $s0, $t6
/* 02F0 */ lbu    $t8, 0x0($t7)
/* 02F4 */ sb     $t8, 0x0($v0)
/* 02F8 */ lw     $t3, 0x0($t1)
/* 02FC */ lw     $t7, 0x34($sp)
/* 0300 */ addu   $t4, $s0, $t3
/* 0304 */ lbu    $t9, 0x0($t4)
/* 0308 */ sll    $t5, $t9, 2
/* 030C */ addu   $t6, $t5, $v1
/* 0310 */ addu   $t8, $t6, $t7
/* 0314 */ sw     $t8, 0x4($v0)
/* 0318 */ lw     $t3, 0x0($t1)
/* 031C */ lw     $t6, GOT_bss($gp)
/* 0320 */ addu   $t4, $s0, $t3
/* 0324 */ lbu    $t9, 0x0($t4)
/* 0328 */ sll    $t5, $t9, 1
/* 032C */ addu   $t7, $t5, $t8
/* 0330 */ lw     $t8, GOT_bss($gp)
/* 0334 */ sw     $t7, 0x0($v1)
/* 0338 */ lw     $t5, GOT_bss($gp)
/* 033C */ lw     $t8, %lo(bss_18)($t8)
/* 0340 */ lw     $t6, %lo(bss_14)($t6)
/* 0344 */ lw     $t5, %lo(bss_C)($t5)
/* 0348 */ addu   $t3, $t8, $t0
/* 034C */ lhu    $t4, 0x0($t3)
/* 0350 */ addu   $t7, $t6, $t0
/* 0354 */ lhu    $a3, 0x0($t7)
/* 0358 */ sll    $t9, $t4, 1
/* 035C */ addu   $a2, $t9, $t5
/* 0360 */ lw     $t9, GOT_queueReadFilePart($gp)
/* 0364 */ lw     $a0, 0x4($v0)
/* 0368 */ sw     $v0, 0x3C($sp)
/* 036C */ jalr   $t9
/* 0370 */ nop
/* 0374 */ lw     $gp, 0x18($sp)
/* 0378 */ lw     $t2, 0x3C($sp)
/* 037C */ addiu  $a3, $zero, 0x1
/* 0380 */ lw     $t1, GOT_bss($gp)
/* 0384 */ addiu  $t0, $zero, 0x4
/* 0388 */ addiu  $t1, $t1, %lo(bss_10)
/* 038C */ lw     $t8, 0x0($t1)
/* 0390 */ addu   $t3, $s0, $t8
/* 0394 */ lbu    $t4, 0x0($t3)
/* 0398 */ slti   $at, $t4, 0x2
/* 039C */ bnel   $at, $zero, .L40C
/* 03A0 */ or     $v0, $t2, $zero
/* 03A4 */ lw     $t9, 0x8($t2)
.L3A8:
/* 03A8 */ addiu  $a0, $zero, 0x1
/* 03AC */ addu   $a2, $t9, $t0
/* 03B0 */ lw     $a1, -0x4($a2)
/* 03B4 */ lbu    $v1, 0x0($a1)
/* 03B8 */ addiu  $v0, $a1, 0x1
/* 03BC */ sltu   $t5, $zero, $v1
/* 03C0 */ beql   $t5, $zero, .L3E4
/* 03C4 */ addu   $t7, $a1, $a0
/* 03C8 */ lbu    $v1, 0x0($v0)
.L3CC:
/* 03CC */ addiu  $a0, $a0, 0x1
/* 03D0 */ addiu  $v0, $v0, 0x1
/* 03D4 */ sltu   $t6, $zero, $v1
/* 03D8 */ bnel   $t6, $zero, .L3CC
/* 03DC */ lbu    $v1, 0x0($v0)
/* 03E0 */ addu   $t7, $a1, $a0
.L3E4:
/* 03E4 */ sw     $t7, 0x0($a2)
/* 03E8 */ lw     $t8, 0x0($t1)
/* 03EC */ addiu  $a3, $a3, 0x1
/* 03F0 */ addiu  $t0, $t0, 0x4
/* 03F4 */ addu   $t3, $s0, $t8
/* 03F8 */ lbu    $t4, 0x0($t3)
/* 03FC */ slt    $at, $a3, $t4
/* 0400 */ bnel   $at, $zero, .L3A8
/* 0404 */ lw     $t9, 0x8($t2)
/* 0408 */ or     $v0, $t2, $zero
.L40C:
/* 040C */ lw     $ra, 0x1C($sp)
/* 0410 */ lw     $s0, 0x14($sp)
/* 0414 */ addiu  $sp, $sp, 0x40
/* 0418 */ jr     $ra
/* 041C */ nop

# Loads one line of a text into its own memory.
# export 5
glabel gametextLoadLine
/* 0420 */ lui    $gp, 0x0
/* 0424 */ ori    $gp, $gp, 0x0
/* 0428 */ nop
/* 042C */ addiu  $sp, $sp, -0x40
/* 0430 */ sw     $ra, 0x1C($sp)
/* 0434 */ sw     $gp, 0x18($sp)
/* 0438 */ sw     $a0, 0x40($sp)
/* 043C */ sw     $a1, 0x44($sp)
/* 0440 */ lw     $t7, GOT_bss($gp)
/* 0444 */ lhu    $v1, 0x42($sp)
/* 0448 */ lw     $t9, GOT_mmAlloc($gp)
/* 044C */ lw     $t7, %lo(bss_14)($t7)
/* 0450 */ sll    $t6, $v1, 1
/* 0454 */ or     $v1, $t6, $zero
/* 0458 */ addu   $t8, $t7, $t6
/* 045C */ lhu    $a0, 0x0($t8)
/* 0460 */ sw     $t6, 0x20($sp)
/* 0464 */ addiu  $a1, $zero, 0x19
/* 0468 */ jalr   $t9
/* 046C */ or     $a2, $zero, $zero
/* 0470 */ lw     $gp, 0x18($sp)
/* 0474 */ lw     $v1, 0x20($sp)
/* 0478 */ sw     $v0, 0x3C($sp)
/* 047C */ lw     $t9, GOT_bss($gp)
/* 0480 */ lw     $t2, GOT_bss($gp)
/* 0484 */ or     $a0, $v0, $zero
/* 0488 */ lw     $t9, %lo(bss_18)($t9)
/* 048C */ lw     $t2, %lo(bss_14)($t2)
/* 0490 */ addiu  $a1, $zero, 0x13
/* 0494 */ addu   $t0, $t9, $v1
/* 0498 */ lhu    $a2, 0x0($t0)
/* 049C */ lw     $t9, GOT_queueReadFilePart($gp)
/* 04A0 */ addu   $t3, $t2, $v1
/* 04A4 */ sll    $t1, $a2, 1
/* 04A8 */ or     $a2, $t1, $zero
/* 04AC */ jalr   $t9
/* 04B0 */ lhu    $a3, 0x0($t3)
/* 04B4 */ lw     $gp, 0x18($sp)
/* 04B8 */ lhu    $t4, 0x42($sp)
/* 04BC */ lhu    $a2, 0x46($sp)
/* 04C0 */ lw     $t5, GOT_bss($gp)
/* 04C4 */ lw     $t9, 0x3C($sp)
/* 04C8 */ or     $a1, $zero, $zero
/* 04CC */ lw     $t5, %lo(bss_10)($t5)
/* 04D0 */ addu   $t6, $t4, $t5
/* 04D4 */ lbu    $t7, 0x0($t6)
/* 04D8 */ sll    $t8, $t7, 1
/* 04DC */ beqz   $a2, .L51C
/* 04E0 */ addu   $a3, $t8, $t9
.L4E4:
/* 04E4 */ lbu    $v1, 0x0($a3)
/* 04E8 */ addiu  $a1, $a1, 0x1
/* 04EC */ addiu  $a0, $zero, 0x1
/* 04F0 */ sltu   $t0, $zero, $v1
/* 04F4 */ beqz   $t0, .L514
/* 04F8 */ addiu  $v0, $a3, 0x1
/* 04FC */ lbu    $v1, 0x0($v0)
.L500:
/* 0500 */ addiu  $a0, $a0, 0x1
/* 0504 */ addiu  $v0, $v0, 0x1
/* 0508 */ sltu   $t1, $zero, $v1
/* 050C */ bnel   $t1, $zero, .L500
/* 0510 */ lbu    $v1, 0x0($v0)
.L514:
/* 0514 */ bne    $a1, $a2, .L4E4
/* 0518 */ addu   $a3, $a3, $a0
.L51C:
/* 051C */ lw     $t9, GOT_strlen($gp)
/* 0520 */ or     $a0, $a3, $zero
/* 0524 */ sw     $a3, 0x38($sp)
/* 0528 */ jalr   $t9
/* 052C */ nop
/* 0530 */ lw     $gp, 0x18($sp)
/* 0534 */ addiu  $a0, $v0, 0x1
/* 0538 */ sw     $a0, 0x30($sp)
/* 053C */ lw     $t9, GOT_mmAlloc($gp)
/* 0540 */ addiu  $a1, $zero, 0x19
/* 0544 */ or     $a2, $zero, $zero
/* 0548 */ jalr   $t9
/* 054C */ nop
/* 0550 */ lw     $gp, 0x18($sp)
/* 0554 */ lw     $a0, 0x38($sp)
/* 0558 */ sw     $v0, 0x34($sp)
/* 055C */ lw     $t9, GOT_bcopy($gp)
/* 0560 */ or     $a1, $v0, $zero
/* 0564 */ lw     $a2, 0x30($sp)
/* 0568 */ jalr   $t9
/* 056C */ nop
/* 0570 */ lw     $gp, 0x18($sp)
/* 0574 */ lw     $a0, 0x3C($sp)
/* 0578 */ lw     $t9, GOT_mmFree($gp)
/* 057C */ jalr   $t9
/* 0580 */ nop
/* 0584 */ lw     $gp, 0x18($sp)
/* 0588 */ lw     $v0, 0x34($sp)
/* 058C */ lw     $ra, 0x1C($sp)
/* 0590 */ addiu  $sp, $sp, 0x40
/* 0594 */ jr     $ra
/* 0598 */ nop
/* 059C */ nop

dll_data
data_0:
    .word 0xFF000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x2
bss_2: .space 0x2
bss_4: .space 0x4
bss_8: .space 0x4
bss_C: .space 0x4
bss_10: .space 0x4
bss_14: .space 0x4
bss_18: .space 0x8
