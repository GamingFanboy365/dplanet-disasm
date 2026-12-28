# DLL 283 (id 0x804A): KrazoaText (objects: KrazoaText)
# text 0x6B0, rodata 0x10, data 0x0, bss 0x10
.include "dll.inc"

dll_header 8, 1, 0
dll_ctor   KrazoaText_ctor
dll_dtor   KrazoaText_dtor
dll_export KrazoaText_setup  # 0
dll_export KrazoaText_control  # 1
dll_export KrazoaText_update  # 2
dll_export KrazoaText_print  # 3
dll_export KrazoaText_free  # 4
dll_export KrazoaText_getModelFlags  # 5
dll_export KrazoaText_getStateSize  # 6
dll_export KrazoaText_draw  # 7
dll_header_end

dll_got
got_import objAllocMessages, 0x10
got_import gDLL_gametext, 0x14
got_import strlen, 0x18
got_import bcopy, 0x1C
got_import mmFree, 0x20
got_import objPopMessage, 0x24
got_import joyGetPressed, 0x28
got_import gDLL_amsfx, 0x2C
got_import objDrawModel, 0x30
got_import texDrawRects, 0x34
got_import texLoad, 0x38
got_import texFreeTexture, 0x3C
dll_gp_relocs
    .word KrazoaText_setup
    .word KrazoaText_control
    .word KrazoaText_print
    .word KrazoaText_free
    .word KrazoaText_draw
    .word KrazoaText_loadLetters
    .word KrazoaText_freeLetters
dll_data_relocs
dll_got_end

dll_text

glabel KrazoaText_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel KrazoaText_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel KrazoaText_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x24($sp)
/* 0034 */ sw     $a2, 0x28($sp)
/* 0038 */ lw     $t9, GOT_objAllocMessages($gp)
/* 003C */ addiu  $a1, $zero, 0x2
/* 0040 */ sw     $a0, 0x20($sp)
/* 0044 */ jalr   $t9
/* 0048 */ nop
/* 004C */ lw     $gp, 0x18($sp)
/* 0050 */ lw     $a0, 0x20($sp)
/* 0054 */ lw     $t9, GOT_text($gp)
/* 0058 */ lw     $a1, 0xB8($a0)
/* 005C */ addiu  $t9, $t9, %lo(KrazoaText_freeLetters)
/* 0060 */ jalr   $t9
/* 0064 */ nop
/* 0068 */ lw     $a0, 0x20($sp)
/* 006C */ lw     $gp, 0x18($sp)
/* 0070 */ lhu    $t6, 0xB0($a0)
/* 0074 */ ori    $t7, $t6, 0x2000
/* 0078 */ sh     $t7, 0xB0($a0)
/* 007C */ lw     $ra, 0x1C($sp)
/* 0080 */ jr     $ra
/* 0084 */ addiu  $sp, $sp, 0x20

# export 1
glabel KrazoaText_control
/* 0088 */ lui    $gp, 0x0
/* 008C */ ori    $gp, $gp, 0x0
/* 0090 */ nop
/* 0094 */ addiu  $sp, $sp, -0x50
/* 0098 */ sw     $s0, 0x28($sp)
/* 009C */ or     $s0, $a0, $zero
/* 00A0 */ sw     $ra, 0x34($sp)
/* 00A4 */ sw     $gp, 0x30($sp)
/* 00A8 */ sw     $s1, 0x2C($sp)
/* 00AC */ lw     $s1, 0xB8($s0)
/* 00B0 */ lw     $t0, 0x4C($s0)
/* 00B4 */ lb     $t6, 0x1($s1)
/* 00B8 */ bnez   $t6, .L190
/* 00BC */ nop
/* 00C0 */ lw     $t7, GOT_gDLL_gametext($gp)
/* 00C4 */ sw     $t0, 0x48($sp)
/* 00C8 */ addiu  $a0, $zero, 0x1
/* 00CC */ lw     $t7, 0x0($t7)
/* 00D0 */ lw     $t8, 0x0($t7)
/* 00D4 */ lw     $t9, 0x14($t8)  # gDLL_gametext[4]
/* 00D8 */ jalr   $t9
/* 00DC */ nop
/* 00E0 */ lw     $t0, 0x48($sp)
/* 00E4 */ lw     $gp, 0x30($sp)
/* 00E8 */ sw     $v0, 0x40($sp)
/* 00EC */ lh     $t2, 0x1A($t0)
/* 00F0 */ lw     $t1, 0x8($v0)
/* 00F4 */ lw     $t9, GOT_strlen($gp)
/* 00F8 */ sll    $t3, $t2, 2
/* 00FC */ addu   $t4, $t1, $t3
/* 0100 */ jalr   $t9
/* 0104 */ lw     $a0, 0x0($t4)
/* 0108 */ addiu  $v1, $v0, 0x1
/* 010C */ andi   $t5, $v1, 0xFFFF
/* 0110 */ slti   $at, $t5, 0x41
/* 0114 */ andi   $a3, $v1, 0xFFFF
/* 0118 */ lw     $gp, 0x30($sp)
/* 011C */ bnez   $at, .L144
/* 0120 */ lw     $t0, 0x48($sp)
/* 0124 */ lw     $t6, 0x40($sp)
/* 0128 */ lh     $t8, 0x1A($t0)
/* 012C */ addiu  $a3, $zero, 0x40
/* 0130 */ lw     $t7, 0x8($t6)
/* 0134 */ sll    $t9, $t8, 2
/* 0138 */ addu   $t2, $t7, $t9
/* 013C */ lw     $t1, 0x0($t2)
/* 0140 */ sb     $zero, 0x3F($t1)
.L144:
/* 0144 */ lw     $t3, 0x40($sp)
/* 0148 */ lh     $t5, 0x1A($t0)
/* 014C */ lw     $t9, GOT_bcopy($gp)
/* 0150 */ lw     $t4, 0x8($t3)
/* 0154 */ sll    $t6, $t5, 2
/* 0158 */ addiu  $a1, $s1, 0x3
/* 015C */ addu   $t8, $t4, $t6
/* 0160 */ lw     $a0, 0x0($t8)
/* 0164 */ jalr   $t9
/* 0168 */ or     $a2, $a3, $zero
/* 016C */ lw     $gp, 0x30($sp)
/* 0170 */ sb     $zero, 0x42($s1)
/* 0174 */ lw     $a0, 0x40($sp)
/* 0178 */ lw     $t9, GOT_mmFree($gp)
/* 017C */ jalr   $t9
/* 0180 */ nop
/* 0184 */ lw     $gp, 0x30($sp)
/* 0188 */ addiu  $t7, $zero, 0x1
/* 018C */ sb     $t7, 0x1($s1)
.L190:
/* 0190 */ lw     $t9, GOT_objPopMessage($gp)
/* 0194 */ or     $a0, $s0, $zero
/* 0198 */ addiu  $a1, $sp, 0x44
/* 019C */ or     $a2, $zero, $zero
/* 01A0 */ jalr   $t9
/* 01A4 */ or     $a3, $zero, $zero
/* 01A8 */ beqz   $v0, .L1D0
/* 01AC */ lw     $gp, 0x30($sp)
.L1B0:
/* 01B0 */ lw     $t9, GOT_objPopMessage($gp)
/* 01B4 */ or     $a0, $s0, $zero
/* 01B8 */ addiu  $a1, $sp, 0x44
/* 01BC */ or     $a2, $zero, $zero
/* 01C0 */ jalr   $t9
/* 01C4 */ or     $a3, $zero, $zero
/* 01C8 */ bnez   $v0, .L1B0
/* 01CC */ lw     $gp, 0x30($sp)
.L1D0:
/* 01D0 */ lb     $t9, 0x0($s1)
/* 01D4 */ beql   $t9, $zero, .L214
/* 01D8 */ lbu    $t5, 0xAF($s0)
/* 01DC */ lbu    $t2, 0xAF($s0)
/* 01E0 */ andi   $t1, $t2, 0x4
/* 01E4 */ beqz   $t1, .L208
/* 01E8 */ nop
/* 01EC */ lw     $t9, GOT_joyGetPressed($gp)
/* 01F0 */ or     $a0, $zero, $zero
/* 01F4 */ jalr   $t9
/* 01F8 */ nop
/* 01FC */ andi   $t3, $v0, 0x4000
/* 0200 */ beqz   $t3, .L26C
/* 0204 */ lw     $gp, 0x30($sp)
.L208:
/* 0208 */ b      .L26C
/* 020C */ sb     $zero, 0x0($s1)
/* 0210 */ lbu    $t5, 0xAF($s0)
.L214:
/* 0214 */ andi   $t4, $t5, 0x1
/* 0218 */ beql   $t4, $zero, .L270
/* 021C */ lb     $t2, 0x0($s1)
/* 0220 */ lw     $t8, 0xAC($s1)
/* 0224 */ addiu  $t6, $zero, 0x1
/* 0228 */ sb     $t6, 0x0($s1)
/* 022C */ bnel   $t8, $zero, .L270
/* 0230 */ lb     $t2, 0x0($s1)
/* 0234 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0238 */ sw     $zero, 0x10($sp)
/* 023C */ sw     $zero, 0x14($sp)
/* 0240 */ lw     $t7, 0x0($t7)
/* 0244 */ sw     $zero, 0x18($sp)
/* 0248 */ or     $a0, $s0, $zero
/* 024C */ lw     $t9, 0x0($t7)
/* 0250 */ addiu  $a1, $zero, 0x286
/* 0254 */ addiu  $a2, $zero, 0x7F
/* 0258 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 025C */ addiu  $a3, $s1, 0xAC
/* 0260 */ jalr   $t9
/* 0264 */ nop
/* 0268 */ lw     $gp, 0x30($sp)
.L26C:
/* 026C */ lb     $t2, 0x0($s1)
.L270:
/* 0270 */ beqz   $t2, .L2A4
/* 0274 */ nop
/* 0278 */ lb     $t1, 0x1($s1)
/* 027C */ beqz   $t1, .L2A4
/* 0280 */ nop
/* 0284 */ lw     $t9, GOT_text($gp)
/* 0288 */ or     $a0, $s0, $zero
/* 028C */ or     $a1, $s1, $zero
/* 0290 */ addiu  $t9, $t9, %lo(KrazoaText_loadLetters)
/* 0294 */ jalr   $t9
/* 0298 */ nop
/* 029C */ b      .L2C0
/* 02A0 */ lw     $gp, 0x30($sp)
.L2A4:
/* 02A4 */ lw     $t9, GOT_text($gp)
/* 02A8 */ or     $a0, $s0, $zero
/* 02AC */ or     $a1, $s1, $zero
/* 02B0 */ addiu  $t9, $t9, %lo(KrazoaText_freeLetters)
/* 02B4 */ jalr   $t9
/* 02B8 */ nop
/* 02BC */ lw     $gp, 0x30($sp)
.L2C0:
/* 02C0 */ lw     $a0, 0xAC($s1)
/* 02C4 */ beql   $a0, $zero, .L314
/* 02C8 */ lw     $ra, 0x34($sp)
/* 02CC */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 02D0 */ lw     $t3, 0x0($t3)
/* 02D4 */ lw     $t5, 0x0($t3)
/* 02D8 */ lw     $t9, 0x24($t5)  # gDLL_amsfx[8]
/* 02DC */ jalr   $t9
/* 02E0 */ nop
/* 02E4 */ bnez   $v0, .L310
/* 02E8 */ lw     $gp, 0x30($sp)
/* 02EC */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 02F0 */ lw     $a0, 0xAC($s1)
/* 02F4 */ lw     $t4, 0x0($t4)
/* 02F8 */ lw     $t6, 0x0($t4)
/* 02FC */ lw     $t9, 0x1C($t6)  # gDLL_amsfx[6]
/* 0300 */ jalr   $t9
/* 0304 */ nop
/* 0308 */ lw     $gp, 0x30($sp)
/* 030C */ sw     $zero, 0xAC($s1)
.L310:
/* 0310 */ lw     $ra, 0x34($sp)
.L314:
/* 0314 */ lw     $s0, 0x28($sp)
/* 0318 */ lw     $s1, 0x2C($sp)
/* 031C */ jr     $ra
/* 0320 */ addiu  $sp, $sp, 0x50

# export 2
glabel KrazoaText_update
/* 0324 */ sw     $a0, 0x0($sp)
/* 0328 */ jr     $ra
/* 032C */ nop

# export 3
glabel KrazoaText_print
/* 0330 */ lui    $gp, 0x0
/* 0334 */ ori    $gp, $gp, 0x0
/* 0338 */ nop
/* 033C */ addiu  $sp, $sp, -0x28
/* 0340 */ sw     $ra, 0x24($sp)
/* 0344 */ sw     $gp, 0x20($sp)
/* 0348 */ lb     $t6, 0x3F($sp)
/* 034C */ beql   $t6, $zero, .L398
/* 0350 */ lw     $ra, 0x24($sp)
/* 0354 */ lw     $at, GOT_ro($gp)
/* 0358 */ lwc1   $f4, %lo(ro_0)($at)
/* 035C */ lui    $at, 0x3F80
/* 0360 */ mtc1   $at, $f6
/* 0364 */ swc1   $f4, 0x8($a0)
/* 0368 */ lw     $t9, GOT_objDrawModel($gp)
/* 036C */ lw     $t7, 0x38($sp)
/* 0370 */ sw     $a0, 0x28($sp)
/* 0374 */ swc1   $f6, 0x14($sp)
/* 0378 */ jalr   $t9
/* 037C */ sw     $t7, 0x10($sp)
/* 0380 */ lw     $a0, 0x28($sp)
/* 0384 */ lw     $gp, 0x20($sp)
/* 0388 */ lw     $t8, 0x50($a0)
/* 038C */ lwc1   $f8, 0x4($t8)
/* 0390 */ swc1   $f8, 0x8($a0)
/* 0394 */ lw     $ra, 0x24($sp)
.L398:
/* 0398 */ addiu  $sp, $sp, 0x28
/* 039C */ jr     $ra
/* 03A0 */ nop

# export 4
glabel KrazoaText_free
/* 03A4 */ lui    $gp, 0x0
/* 03A8 */ ori    $gp, $gp, 0x0
/* 03AC */ nop
/* 03B0 */ addiu  $sp, $sp, -0x28
/* 03B4 */ sw     $ra, 0x1C($sp)
/* 03B8 */ sw     $gp, 0x18($sp)
/* 03BC */ sw     $a1, 0x2C($sp)
/* 03C0 */ lw     $t9, GOT_text($gp)
/* 03C4 */ lw     $a1, 0xB8($a0)
/* 03C8 */ addiu  $t9, $t9, %lo(KrazoaText_freeLetters)
/* 03CC */ jalr   $t9
/* 03D0 */ sw     $a1, 0x24($sp)
/* 03D4 */ lw     $a1, 0x24($sp)
/* 03D8 */ lw     $gp, 0x18($sp)
/* 03DC */ lw     $a0, 0xAC($a1)
/* 03E0 */ beql   $a0, $zero, .L408
/* 03E4 */ lw     $ra, 0x1C($sp)
/* 03E8 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 03EC */ lw     $t6, 0x0($t6)
/* 03F0 */ lw     $t7, 0x0($t6)
/* 03F4 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 03F8 */ jalr   $t9
/* 03FC */ nop
/* 0400 */ lw     $gp, 0x18($sp)
/* 0404 */ lw     $ra, 0x1C($sp)
.L408:
/* 0408 */ addiu  $sp, $sp, 0x28
/* 040C */ jr     $ra
/* 0410 */ nop

# export 5
glabel KrazoaText_getModelFlags
/* 0414 */ sw     $a0, 0x0($sp)
/* 0418 */ or     $v0, $zero, $zero
/* 041C */ jr     $ra
/* 0420 */ nop

# export 6
glabel KrazoaText_getStateSize
/* 0424 */ sw     $a0, 0x0($sp)
/* 0428 */ sw     $a1, 0x4($sp)
/* 042C */ addiu  $v0, $zero, 0xB0
/* 0430 */ jr     $ra
/* 0434 */ nop

# draws the word centred, 18 pixels per letter
# export 7
glabel KrazoaText_draw
/* 0438 */ lui    $gp, 0x0
/* 043C */ ori    $gp, $gp, 0x0
/* 0440 */ nop
/* 0444 */ addiu  $sp, $sp, -0x40
/* 0448 */ sw     $s4, 0x34($sp)
/* 044C */ or     $s4, $a1, $zero
/* 0450 */ sw     $ra, 0x3C($sp)
/* 0454 */ sw     $gp, 0x38($sp)
/* 0458 */ sw     $s3, 0x30($sp)
/* 045C */ sw     $s2, 0x2C($sp)
/* 0460 */ sw     $s1, 0x28($sp)
/* 0464 */ sw     $s0, 0x24($sp)
/* 0468 */ lw     $s3, 0xB8($a0)
/* 046C */ lb     $t6, 0x2($s3)
/* 0470 */ beql   $t6, $zero, .L548
/* 0474 */ lw     $ra, 0x3C($sp)
/* 0478 */ lbu    $v1, 0x3($s3)
/* 047C */ or     $v0, $zero, $zero
/* 0480 */ or     $s0, $s3, $zero
/* 0484 */ beqz   $v1, .L4A0
/* 0488 */ addiu  $t9, $zero, 0xA0
/* 048C */ lbu    $t7, 0x4($s0)
.L490:
/* 0490 */ addiu  $v0, $v0, 0x1
/* 0494 */ addiu  $s0, $s0, 0x1
/* 0498 */ bnel   $t7, $zero, .L490
/* 049C */ lbu    $t7, 0x4($s0)
.L4A0:
/* 04A0 */ sll    $t8, $v0, 3
/* 04A4 */ addu   $t8, $t8, $v0
/* 04A8 */ beqz   $v1, .L544
/* 04AC */ subu   $s2, $t9, $t8
/* 04B0 */ lw     $s1, GOT_bss($gp)
/* 04B4 */ or     $s0, $s3, $zero
/* 04B8 */ lbu    $v0, 0x3($s3)
/* 04BC */ addiu  $s1, $s1, %lo(bss_0)
/* 04C0 */ slti   $at, $v0, 0x41
.L4C4:
/* 04C4 */ bnez   $at, .L530
/* 04C8 */ slti   $at, $v0, 0x5B
/* 04CC */ beqz   $at, .L530
/* 04D0 */ addiu  $v1, $v0, -0x41
/* 04D4 */ sll    $t1, $v1, 2
/* 04D8 */ addu   $t2, $s3, $t1
/* 04DC */ lw     $t0, 0x44($t2)
/* 04E0 */ or     $a0, $s4, $zero
/* 04E4 */ or     $a1, $s1, $zero
/* 04E8 */ beqz   $t0, .L530
/* 04EC */ or     $a2, $s2, $zero
/* 04F0 */ sw     $t0, 0x0($s1)
/* 04F4 */ sh     $zero, 0x8($s1)
/* 04F8 */ sh     $zero, 0xA($s1)
/* 04FC */ sw     $zero, 0x4($s1)
/* 0500 */ lw     $t9, GOT_texDrawRects($gp)
/* 0504 */ addiu  $t3, $zero, 0xFF
/* 0508 */ addiu  $t4, $zero, 0xFF
/* 050C */ addiu  $t5, $zero, 0xFF
/* 0510 */ addiu  $t6, $zero, 0xFF
/* 0514 */ sw     $t6, 0x1C($sp)
/* 0518 */ sw     $t5, 0x18($sp)
/* 051C */ sw     $t4, 0x14($sp)
/* 0520 */ sw     $t3, 0x10($sp)
/* 0524 */ jalr   $t9
/* 0528 */ addiu  $a3, $zero, 0xC3
/* 052C */ lw     $gp, 0x38($sp)
.L530:
/* 0530 */ lbu    $v0, 0x4($s0)
/* 0534 */ addiu  $s2, $s2, 0x12
/* 0538 */ addiu  $s0, $s0, 0x1
/* 053C */ bnel   $v0, $zero, .L4C4
/* 0540 */ slti   $at, $v0, 0x41
.L544:
/* 0544 */ lw     $ra, 0x3C($sp)
.L548:
/* 0548 */ lw     $s0, 0x24($sp)
/* 054C */ lw     $s1, 0x28($sp)
/* 0550 */ lw     $s2, 0x2C($sp)
/* 0554 */ lw     $s3, 0x30($sp)
/* 0558 */ lw     $s4, 0x34($sp)
/* 055C */ jr     $ra
/* 0560 */ addiu  $sp, $sp, 0x40

# loads a texture for each letter A to Z of the word
glabel KrazoaText_loadLetters
/* 0564 */ lui    $gp, 0x0
/* 0568 */ ori    $gp, $gp, 0x0
/* 056C */ nop
/* 0570 */ addiu  $sp, $sp, -0x28
/* 0574 */ sw     $s2, 0x1C($sp)
/* 0578 */ or     $s2, $a1, $zero
/* 057C */ sw     $ra, 0x24($sp)
/* 0580 */ sw     $gp, 0x20($sp)
/* 0584 */ sw     $s1, 0x18($sp)
/* 0588 */ sw     $s0, 0x14($sp)
/* 058C */ sw     $a0, 0x28($sp)
/* 0590 */ lb     $t6, 0x2($s2)
/* 0594 */ bnel   $t6, $zero, .L608
/* 0598 */ lw     $ra, 0x24($sp)
/* 059C */ lbu    $t7, 0x3($s2)
/* 05A0 */ or     $s1, $s2, $zero
/* 05A4 */ beqz   $t7, .L5FC
/* 05A8 */ andi   $v0, $t7, 0xFF
/* 05AC */ slti   $at, $v0, 0x41
.L5B0:
/* 05B0 */ bnez   $at, .L5EC
/* 05B4 */ slti   $at, $v0, 0x5B
/* 05B8 */ beqz   $at, .L5EC
/* 05BC */ addiu  $v1, $v0, -0x41
/* 05C0 */ sll    $t8, $v1, 2
/* 05C4 */ addu   $s0, $s2, $t8
/* 05C8 */ lw     $t9, 0x44($s0)
/* 05CC */ bnel   $t9, $zero, .L5F0
/* 05D0 */ lbu    $v0, 0x4($s1)
/* 05D4 */ lw     $t9, GOT_texLoad($gp)
/* 05D8 */ addiu  $a0, $v1, 0x187
/* 05DC */ jalr   $t9
/* 05E0 */ nop
/* 05E4 */ lw     $gp, 0x20($sp)
/* 05E8 */ sw     $v0, 0x44($s0)
.L5EC:
/* 05EC */ lbu    $v0, 0x4($s1)
.L5F0:
/* 05F0 */ addiu  $s1, $s1, 0x1
/* 05F4 */ bnel   $v0, $zero, .L5B0
/* 05F8 */ slti   $at, $v0, 0x41
.L5FC:
/* 05FC */ addiu  $t0, $zero, 0x1
/* 0600 */ sb     $t0, 0x2($s2)
/* 0604 */ lw     $ra, 0x24($sp)
.L608:
/* 0608 */ lw     $s0, 0x14($sp)
/* 060C */ lw     $s1, 0x18($sp)
/* 0610 */ lw     $s2, 0x1C($sp)
/* 0614 */ jr     $ra
/* 0618 */ addiu  $sp, $sp, 0x28

# frees the letter textures
glabel KrazoaText_freeLetters
/* 061C */ lui    $gp, 0x0
/* 0620 */ ori    $gp, $gp, 0x0
/* 0624 */ nop
/* 0628 */ addiu  $sp, $sp, -0x28
/* 062C */ sw     $ra, 0x24($sp)
/* 0630 */ sw     $gp, 0x20($sp)
/* 0634 */ sw     $s2, 0x1C($sp)
/* 0638 */ sw     $s1, 0x18($sp)
/* 063C */ sw     $s0, 0x14($sp)
/* 0640 */ sw     $a0, 0x28($sp)
/* 0644 */ sw     $a1, 0x2C($sp)
/* 0648 */ lw     $t6, 0x2C($sp)
/* 064C */ or     $s1, $zero, $zero
/* 0650 */ addiu  $s2, $zero, 0x1A
/* 0654 */ lb     $t7, 0x2($t6)
/* 0658 */ or     $s0, $t6, $zero
/* 065C */ beql   $t7, $zero, .L69C
/* 0660 */ lw     $ra, 0x24($sp)
.L664:
/* 0664 */ lw     $a0, 0x44($s0)
/* 0668 */ beql   $a0, $zero, .L684
/* 066C */ addiu  $s1, $s1, 0x1
/* 0670 */ lw     $t9, GOT_texFreeTexture($gp)
/* 0674 */ jalr   $t9
/* 0678 */ nop
/* 067C */ lw     $gp, 0x20($sp)
/* 0680 */ addiu  $s1, $s1, 0x1
.L684:
/* 0684 */ addiu  $s0, $s0, 0x4
/* 0688 */ bne    $s1, $s2, .L664
/* 068C */ sw     $zero, 0x40($s0)
/* 0690 */ lw     $t8, 0x2C($sp)
/* 0694 */ sb     $zero, 0x2($t8)
/* 0698 */ lw     $ra, 0x24($sp)
.L69C:
/* 069C */ lw     $s0, 0x14($sp)
/* 06A0 */ lw     $s1, 0x18($sp)
/* 06A4 */ lw     $s2, 0x1C($sp)
/* 06A8 */ jr     $ra
/* 06AC */ addiu  $sp, $sp, 0x28

dll_rodata
ro_0:
    .word 0x3A83126F  # 0.001f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x10
