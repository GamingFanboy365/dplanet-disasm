# DLL 271 (id 0x803E): InfoPoint (objects: InfoPoint)
# text 0x5F0, rodata 0x30, data 0x30, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   InfoPoint_ctor
dll_dtor   InfoPoint_dtor
dll_export InfoPoint_setup  # 0
dll_export InfoPoint_control  # 1
dll_export InfoPoint_update  # 2
dll_export InfoPoint_print  # 3
dll_export InfoPoint_free  # 4
dll_export InfoPoint_getModelFlags  # 5
dll_export InfoPoint_getStateSize  # 6
dll_header_end

dll_got
got_import fontLoad, 0x10
got_import gDLL_gametext, 0x14
got_import joyMaskButtons, 0x18
got_import gDLL_animseq, 0x1C
got_import objDrawModel, 0x20
got_import D_8008C950, 0x24
got_import fontSetWindowCoords, 0x28
got_import fontSetWindowFont, 0x2C
got_import fontClearWindow, 0x30
got_import fontSetWindowTextColour, 0x34
got_import fontDrawWindow, 0x38
got_import fontAddText, 0x3C
got_import fontUnload, 0x40
got_import mmFree, 0x44
got_import objFindTexture, 0x48
got_import func_80060B20, 0x4C
dll_gp_relocs
    .word InfoPoint_setup
    .word InfoPoint_control
    .word InfoPoint_print
    .word InfoPoint_free
    .word InfoPoint_pulseTexture
dll_data_relocs
dll_got_end

dll_text

glabel InfoPoint_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel InfoPoint_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel InfoPoint_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s1, 0x1C($sp)
/* 002C */ or     $s1, $a0, $zero
/* 0030 */ sw     $ra, 0x24($sp)
/* 0034 */ sw     $gp, 0x20($sp)
/* 0038 */ sw     $s0, 0x18($sp)
/* 003C */ sw     $a1, 0x2C($sp)
/* 0040 */ sw     $a2, 0x30($sp)
/* 0044 */ lw     $t9, GOT_fontLoad($gp)
/* 0048 */ lw     $s0, 0xB8($s1)
/* 004C */ addiu  $a0, $zero, 0x3
/* 0050 */ jalr   $t9
/* 0054 */ nop
/* 0058 */ lw     $gp, 0x20($sp)
/* 005C */ addiu  $a0, $zero, 0x1
/* 0060 */ lw     $t9, GOT_fontLoad($gp)
/* 0064 */ jalr   $t9
/* 0068 */ nop
/* 006C */ lw     $gp, 0x20($sp)
/* 0070 */ lw     $t6, GOT_text($gp)
/* 0074 */ lw     $t7, GOT_data($gp)
/* 0078 */ lw     $t9, GOT_gDLL_gametext($gp)
/* 007C */ addiu  $t6, $t6, %lo(InfoPoint_seqCallback)
/* 0080 */ sw     $t6, 0xBC($s1)
/* 0084 */ addiu  $t7, $t7, %lo(data_0)
/* 0088 */ sw     $t7, 0x8($s0)
/* 008C */ lw     $t9, 0x0($t9)
/* 0090 */ lw     $t8, 0x2C($sp)
/* 0094 */ lw     $t0, 0x0($t9)
/* 0098 */ lhu    $a0, 0x18($t8)
/* 009C */ lw     $t9, 0x14($t0)  # gDLL_gametext[4]
/* 00A0 */ jalr   $t9
/* 00A4 */ nop
/* 00A8 */ lw     $t1, 0x8($v0)
/* 00AC */ lw     $gp, 0x20($sp)
/* 00B0 */ or     $v1, $zero, $zero
/* 00B4 */ lw     $t2, 0x0($t1)
/* 00B8 */ sw     $t2, 0x4($s0)
/* 00BC */ lw     $t3, 0x4($v0)
/* 00C0 */ lh     $t4, 0x0($t3)
/* 00C4 */ sw     $v0, 0x0($s0)
/* 00C8 */ sw     $t4, 0xC($s0)
/* 00CC */ lbu    $t5, 0x0($v0)
/* 00D0 */ lw     $t6, 0x2C($sp)
/* 00D4 */ blezl  $t5, .LF4
/* 00D8 */ lbu    $t7, 0x1C($t6)
/* 00DC */ lbu    $v0, 0x0($v0)
/* 00E0 */ addiu  $v1, $v1, 0x1
.LE4:
/* 00E4 */ slt    $at, $v1, $v0
/* 00E8 */ bnel   $at, $zero, .LE4
/* 00EC */ addiu  $v1, $v1, 0x1
/* 00F0 */ lbu    $t7, 0x1C($t6)
.LF4:
/* 00F4 */ addiu  $t0, $zero, 0x2
/* 00F8 */ sll    $t8, $t7, 8
/* 00FC */ sh     $t8, 0x0($s1)
/* 0100 */ sw     $t0, 0x18($s0)
/* 0104 */ lw     $t9, 0x2C($sp)
/* 0108 */ lbu    $t1, 0x1B($t9)
/* 010C */ sh     $zero, 0x16($s0)
/* 0110 */ sb     $t1, 0x10($s0)
/* 0114 */ lhu    $t2, 0xB0($s1)
/* 0118 */ ori    $t3, $t2, 0x2000
/* 011C */ sh     $t3, 0xB0($s1)
/* 0120 */ lw     $ra, 0x24($sp)
/* 0124 */ lw     $s0, 0x18($sp)
/* 0128 */ lw     $s1, 0x1C($sp)
/* 012C */ jr     $ra
/* 0130 */ addiu  $sp, $sp, 0x28

# export 1
glabel InfoPoint_control
/* 0134 */ lui    $gp, 0x0
/* 0138 */ ori    $gp, $gp, 0x0
/* 013C */ nop
/* 0140 */ addiu  $sp, $sp, -0x20
/* 0144 */ sw     $ra, 0x1C($sp)
/* 0148 */ sw     $gp, 0x18($sp)
/* 014C */ or     $a3, $a0, $zero
/* 0150 */ lbu    $t6, 0xAF($a3)
/* 0154 */ andi   $t7, $t6, 0x1
/* 0158 */ beql   $t7, $zero, .L1A4
/* 015C */ lw     $ra, 0x1C($sp)
/* 0160 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 0164 */ or     $a0, $zero, $zero
/* 0168 */ ori    $a1, $zero, 0x8000
/* 016C */ jalr   $t9
/* 0170 */ sw     $a3, 0x20($sp)
/* 0174 */ lw     $gp, 0x18($sp)
/* 0178 */ lw     $a1, 0x20($sp)
/* 017C */ or     $a0, $zero, $zero
/* 0180 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 0184 */ addiu  $a2, $zero, -0x1
/* 0188 */ lw     $t8, 0x0($t8)
/* 018C */ lw     $t9, 0x0($t8)
/* 0190 */ lw     $t9, 0x48($t9)  # gDLL_animseq[17]
/* 0194 */ jalr   $t9
/* 0198 */ nop
/* 019C */ lw     $gp, 0x18($sp)
/* 01A0 */ lw     $ra, 0x1C($sp)
.L1A4:
/* 01A4 */ addiu  $sp, $sp, 0x20
/* 01A8 */ jr     $ra
/* 01AC */ nop

# export 2
glabel InfoPoint_update
/* 01B0 */ sw     $a0, 0x0($sp)
/* 01B4 */ jr     $ra
/* 01B8 */ nop

# export 3
glabel InfoPoint_print
/* 01BC */ lui    $gp, 0x0
/* 01C0 */ ori    $gp, $gp, 0x0
/* 01C4 */ nop
/* 01C8 */ addiu  $sp, $sp, -0x38
/* 01CC */ sw     $s1, 0x20($sp)
/* 01D0 */ or     $s1, $a0, $zero
/* 01D4 */ sw     $ra, 0x34($sp)
/* 01D8 */ sw     $gp, 0x30($sp)
/* 01DC */ sw     $s4, 0x2C($sp)
/* 01E0 */ sw     $s3, 0x28($sp)
/* 01E4 */ sw     $s2, 0x24($sp)
/* 01E8 */ sw     $s0, 0x1C($sp)
/* 01EC */ sw     $a1, 0x3C($sp)
/* 01F0 */ sw     $a2, 0x40($sp)
/* 01F4 */ sw     $a3, 0x44($sp)
/* 01F8 */ lw     $s4, 0xB8($s1)
/* 01FC */ lb     $t6, 0x4F($sp)
/* 0200 */ or     $a0, $s1, $zero
/* 0204 */ lw     $s0, 0x8($s4)
/* 0208 */ lw     $a1, 0x3C($sp)
/* 020C */ beqz   $t6, .L3EC
/* 0210 */ lw     $s2, 0x8($s0)
/* 0214 */ lw     $t9, GOT_objDrawModel($gp)
/* 0218 */ lui    $at, 0x3F80
/* 021C */ mtc1   $at, $f4
/* 0220 */ lw     $t7, 0x48($sp)
/* 0224 */ lw     $a2, 0x40($sp)
/* 0228 */ lw     $a3, 0x44($sp)
/* 022C */ sw     $t7, 0x10($sp)
/* 0230 */ jalr   $t9
/* 0234 */ swc1   $f4, 0x14($sp)
/* 0238 */ lh     $t8, 0x16($s4)
/* 023C */ lw     $gp, 0x30($sp)
/* 0240 */ beql   $t8, $zero, .L3F0
/* 0244 */ lw     $ra, 0x34($sp)
/* 0248 */ lw     $t9, GOT_text($gp)
/* 024C */ or     $a0, $s1, $zero
/* 0250 */ addiu  $a1, $zero, 0x1
/* 0254 */ addiu  $t9, $t9, %lo(InfoPoint_pulseTexture)
/* 0258 */ jalr   $t9
/* 025C */ addiu  $a2, $s4, 0x18
/* 0260 */ lh     $v0, 0x16($s4)
/* 0264 */ lw     $gp, 0x30($sp)
/* 0268 */ addiu  $a0, $zero, 0x6
/* 026C */ slti   $at, $v0, 0xC8
/* 0270 */ beqz   $at, .L294
/* 0274 */ nop
/* 0278 */ lw     $t9, GOT_D_8008C950($gp)
/* 027C */ lbu    $t9, 0x0($t9)
/* 0280 */ sll    $t0, $t9, 2
/* 0284 */ addu   $t0, $t0, $t9
/* 0288 */ sll    $t0, $t0, 2
/* 028C */ addu   $t1, $v0, $t0
/* 0290 */ sh     $t1, 0x16($s4)
.L294:
/* 0294 */ lw     $t9, GOT_fontSetWindowCoords($gp)
/* 0298 */ lw     $t2, 0xC($s0)
/* 029C */ lw     $s3, 0x0($s4)
/* 02A0 */ lw     $a1, 0x0($s0)
/* 02A4 */ lw     $a2, 0x8($s0)
/* 02A8 */ lw     $a3, 0x4($s0)
/* 02AC */ jalr   $t9
/* 02B0 */ sw     $t2, 0x10($sp)
/* 02B4 */ lw     $gp, 0x30($sp)
/* 02B8 */ addiu  $a0, $zero, 0x6
/* 02BC */ addiu  $a1, $zero, 0x1
/* 02C0 */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 02C4 */ jalr   $t9
/* 02C8 */ nop
/* 02CC */ lw     $gp, 0x30($sp)
/* 02D0 */ addiu  $a0, $zero, 0x6
/* 02D4 */ lw     $t9, GOT_fontClearWindow($gp)
/* 02D8 */ jalr   $t9
/* 02DC */ nop
/* 02E0 */ lw     $gp, 0x30($sp)
/* 02E4 */ addiu  $t3, $zero, 0xFF
/* 02E8 */ sw     $t3, 0x10($sp)
/* 02EC */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 02F0 */ lh     $t4, 0x16($s4)
/* 02F4 */ addiu  $a0, $zero, 0x6
/* 02F8 */ or     $a1, $zero, $zero
/* 02FC */ addiu  $a2, $zero, 0xFF
/* 0300 */ addiu  $a3, $zero, 0xFF
/* 0304 */ jalr   $t9
/* 0308 */ sw     $t4, 0x14($sp)
/* 030C */ lw     $gp, 0x30($sp)
/* 0310 */ lw     $a0, 0x3C($sp)
/* 0314 */ lw     $a1, 0x40($sp)
/* 0318 */ lw     $t9, GOT_fontDrawWindow($gp)
/* 031C */ lw     $a2, 0x44($sp)
/* 0320 */ addiu  $a3, $zero, 0x6
/* 0324 */ jalr   $t9
/* 0328 */ nop
/* 032C */ lbu    $t5, 0x0($s3)
/* 0330 */ lw     $gp, 0x30($sp)
/* 0334 */ or     $s1, $zero, $zero
/* 0338 */ blez   $t5, .L3D0
/* 033C */ or     $s0, $zero, $zero
.L340:
/* 0340 */ lw     $t6, 0x8($s3)
/* 0344 */ addiu  $t9, $zero, 0x4
/* 0348 */ addiu  $t8, $zero, 0x1
/* 034C */ addu   $t7, $t6, $s0
/* 0350 */ lw     $a3, 0x0($t7)
/* 0354 */ sw     $t9, 0x14($sp)
/* 0358 */ lw     $t9, GOT_fontAddText($gp)
/* 035C */ sw     $t8, 0x10($sp)
/* 0360 */ addiu  $a0, $zero, 0x6
/* 0364 */ addiu  $a1, $zero, -0x8000
/* 0368 */ jalr   $t9
/* 036C */ or     $a2, $s2, $zero
/* 0370 */ lw     $gp, 0x30($sp)
/* 0374 */ addiu  $a0, $zero, 0x6
/* 0378 */ addiu  $a1, $zero, 0x1
/* 037C */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 0380 */ jalr   $t9
/* 0384 */ nop
/* 0388 */ lw     $gp, 0x30($sp)
/* 038C */ addiu  $t0, $zero, 0xFF
/* 0390 */ sw     $t0, 0x10($sp)
/* 0394 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0398 */ lh     $t1, 0x16($s4)
/* 039C */ addiu  $a0, $zero, 0x6
/* 03A0 */ addiu  $a1, $zero, 0xFF
/* 03A4 */ addiu  $a2, $zero, 0xFF
/* 03A8 */ addiu  $a3, $zero, 0xFF
/* 03AC */ jalr   $t9
/* 03B0 */ sw     $t1, 0x14($sp)
/* 03B4 */ lbu    $t2, 0x0($s3)
/* 03B8 */ addiu  $s1, $s1, 0x1
/* 03BC */ addiu  $s0, $s0, 0x4
/* 03C0 */ slt    $at, $s1, $t2
/* 03C4 */ addiu  $s2, $s2, 0x12
/* 03C8 */ bnez   $at, .L340
/* 03CC */ lw     $gp, 0x30($sp)
.L3D0:
/* 03D0 */ lw     $t9, GOT_fontDrawWindow($gp)
/* 03D4 */ lw     $a0, 0x3C($sp)
/* 03D8 */ lw     $a1, 0x40($sp)
/* 03DC */ lw     $a2, 0x44($sp)
/* 03E0 */ jalr   $t9
/* 03E4 */ addiu  $a3, $zero, 0x6
/* 03E8 */ lw     $gp, 0x30($sp)
.L3EC:
/* 03EC */ lw     $ra, 0x34($sp)
.L3F0:
/* 03F0 */ lw     $s0, 0x1C($sp)
/* 03F4 */ lw     $s1, 0x20($sp)
/* 03F8 */ lw     $s2, 0x24($sp)
/* 03FC */ lw     $s3, 0x28($sp)
/* 0400 */ lw     $s4, 0x2C($sp)
/* 0404 */ jr     $ra
/* 0408 */ addiu  $sp, $sp, 0x38

# export 4
glabel InfoPoint_free
/* 040C */ lui    $gp, 0x0
/* 0410 */ ori    $gp, $gp, 0x0
/* 0414 */ nop
/* 0418 */ addiu  $sp, $sp, -0x28
/* 041C */ sw     $a1, 0x2C($sp)
/* 0420 */ or     $a1, $a0, $zero
/* 0424 */ sw     $ra, 0x1C($sp)
/* 0428 */ sw     $gp, 0x18($sp)
/* 042C */ sw     $a0, 0x28($sp)
/* 0430 */ lw     $t9, GOT_fontUnload($gp)
/* 0434 */ lw     $t6, 0xB8($a1)
/* 0438 */ addiu  $a0, $zero, 0x1
/* 043C */ jalr   $t9
/* 0440 */ sw     $t6, 0x24($sp)
/* 0444 */ lw     $gp, 0x18($sp)
/* 0448 */ addiu  $a0, $zero, 0x3
/* 044C */ lw     $t9, GOT_fontUnload($gp)
/* 0450 */ jalr   $t9
/* 0454 */ nop
/* 0458 */ lw     $gp, 0x18($sp)
/* 045C */ lw     $t7, 0x24($sp)
/* 0460 */ lw     $t9, GOT_mmFree($gp)
/* 0464 */ lw     $a0, 0x0($t7)
/* 0468 */ jalr   $t9
/* 046C */ nop
/* 0470 */ lw     $gp, 0x18($sp)
/* 0474 */ lw     $ra, 0x1C($sp)
/* 0478 */ addiu  $sp, $sp, 0x28
/* 047C */ jr     $ra
/* 0480 */ nop

# export 5
glabel InfoPoint_getModelFlags
/* 0484 */ sw     $a0, 0x0($sp)
/* 0488 */ or     $v0, $zero, $zero
/* 048C */ jr     $ra
/* 0490 */ nop

# export 6
glabel InfoPoint_getStateSize
/* 0494 */ sw     $a0, 0x0($sp)
/* 0498 */ sw     $a1, 0x4($sp)
/* 049C */ addiu  $v0, $zero, 0x20
/* 04A0 */ jr     $ra
/* 04A4 */ nop

# sequence events 1 and 2 show and hide the text
glabel InfoPoint_seqCallback
/* 04A8 */ sw     $a1, 0x4($sp)
/* 04AC */ sw     $a3, 0xC($sp)
/* 04B0 */ lbu    $a1, 0x98($a2)
/* 04B4 */ lw     $v0, 0xB8($a0)
/* 04B8 */ or     $a0, $a2, $zero
/* 04BC */ blez   $a1, .L514
/* 04C0 */ addiu  $t1, $zero, 0xFF
/* 04C4 */ addiu  $t0, $zero, 0x2
/* 04C8 */ addiu  $a3, $zero, 0x1
/* 04CC */ lbu    $v1, 0x8E($a0)
.L4D0:
/* 04D0 */ addiu  $a0, $a0, 0x1
/* 04D4 */ beql   $v1, $a3, .L4F0
/* 04D8 */ sh     $t1, 0x16($v0)
/* 04DC */ beql   $v1, $t0, .L500
/* 04E0 */ sh     $zero, 0x16($v0)
/* 04E4 */ b      .L508
/* 04E8 */ addu   $v1, $a1, $a2
/* 04EC */ sh     $t1, 0x16($v0)
.L4F0:
/* 04F0 */ lbu    $a1, 0x98($a2)
/* 04F4 */ b      .L508
/* 04F8 */ addu   $v1, $a1, $a2
/* 04FC */ sh     $zero, 0x16($v0)
.L500:
/* 0500 */ lbu    $a1, 0x98($a2)
/* 0504 */ addu   $v1, $a1, $a2
.L508:
/* 0508 */ sltu   $at, $a0, $v1
/* 050C */ bnel   $at, $zero, .L4D0
/* 0510 */ lbu    $v1, 0x8E($a0)
.L514:
/* 0514 */ or     $v0, $zero, $zero
/* 0518 */ jr     $ra
/* 051C */ nop

# moves the frame of a texture up and down between 0 and 0x100; debug print "Anim"
glabel InfoPoint_pulseTexture
/* 0520 */ lui    $gp, 0x0
/* 0524 */ ori    $gp, $gp, 0x0
/* 0528 */ nop
/* 052C */ addiu  $sp, $sp, -0x28
/* 0530 */ sw     $ra, 0x1C($sp)
/* 0534 */ sw     $gp, 0x18($sp)
/* 0538 */ sw     $a1, 0x2C($sp)
/* 053C */ or     $a3, $a2, $zero
/* 0540 */ lw     $t9, GOT_objFindTexture($gp)
/* 0544 */ lw     $a1, 0x2C($sp)
/* 0548 */ or     $a2, $zero, $zero
/* 054C */ sw     $a3, 0x30($sp)
/* 0550 */ jalr   $t9
/* 0554 */ addiu  $a1, $a1, -0x1
/* 0558 */ lw     $gp, 0x18($sp)
/* 055C */ beqz   $v0, .L5DC
/* 0560 */ lw     $a3, 0x30($sp)
/* 0564 */ lw     $t9, GOT_func_80060B20($gp)
/* 0568 */ lw     $a0, GOT_ro($gp)
/* 056C */ lw     $a1, 0x2C($sp)
/* 0570 */ sw     $v0, 0x24($sp)
/* 0574 */ sw     $a3, 0x30($sp)
/* 0578 */ jalr   $t9
/* 057C */ addiu  $a0, $a0, %lo(ro_18)
/* 0580 */ lw     $gp, 0x18($sp)
/* 0584 */ lw     $a3, 0x30($sp)
/* 0588 */ lw     $a2, 0x24($sp)
/* 058C */ lw     $t6, GOT_D_8008C950($gp)
/* 0590 */ lw     $a0, 0x0($a3)
/* 0594 */ lw     $t8, 0x0($a2)
/* 0598 */ lbu    $t6, 0x0($t6)
/* 059C */ multu  $a0, $t6
/* 05A0 */ mflo   $t7
/* 05A4 */ addu   $v1, $t7, $t8
/* 05A8 */ slti   $at, $v1, 0x101
/* 05AC */ bnez   $at, .L5C0
/* 05B0 */ nop
/* 05B4 */ negu   $t9, $a0
/* 05B8 */ addiu  $v1, $zero, 0x100
/* 05BC */ sw     $t9, 0x0($a3)
.L5C0:
/* 05C0 */ bgezl  $v1, .L5DC
/* 05C4 */ sw     $v1, 0x0($a2)
/* 05C8 */ lw     $t0, 0x0($a3)
/* 05CC */ or     $v1, $zero, $zero
/* 05D0 */ negu   $t1, $t0
/* 05D4 */ sw     $t1, 0x0($a3)
/* 05D8 */ sw     $v1, 0x0($a2)
.L5DC:
/* 05DC */ lw     $ra, 0x1C($sp)
/* 05E0 */ addiu  $sp, $sp, 0x28
/* 05E4 */ jr     $ra
/* 05E8 */ nop
/* 05EC */ nop

dll_rodata
ro_0:
    .asciz " Name %s Time %i "
    .balign 4
    .word 0x200A0000
ro_18:
    .asciz " Anim %i "
    .balign 4
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000028
    .word 0x00000118
    .word 0x0000001E
    .word 0x000000C8
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
