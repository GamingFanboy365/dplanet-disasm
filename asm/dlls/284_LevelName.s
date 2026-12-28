# DLL 284 (id 0x804B): LevelName (objects: LevelName)
# text 0x5B0, rodata 0x20, data 0x20, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   LevelName_ctor
dll_dtor   LevelName_dtor
dll_export LevelName_setup  # 0
dll_export LevelName_control  # 1
dll_export LevelName_update  # 2
dll_export LevelName_print  # 3
dll_export LevelName_free  # 4
dll_export LevelName_getModelFlags  # 5
dll_export LevelName_getStateSize  # 6
dll_header_end

dll_got
got_import fontLoad, 0x10
got_import gDLL_gametext, 0x14
got_import bitTableGet, 0x18
got_import objGetPlayer, 0x1C
got_import vec3fDistance, 0x20
got_import bitTableSet, 0x24
got_import D_8008C950, 0x28
got_import sinCosF_A, 0x2C
got_import fontSetWindowCoords, 0x30
got_import fontSetWindowFont, 0x34
got_import fontClearWindow, 0x38
got_import fontSetWindowTextColour, 0x3C
got_import fontAddText, 0x40
got_import fontDrawWindow, 0x44
got_import fontUnload, 0x48
got_import mmFree, 0x4C
dll_gp_relocs
    .word LevelName_setup
    .word LevelName_control
    .word LevelName_print
    .word LevelName_free
    .word LevelName_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel LevelName_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel LevelName_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel LevelName_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a0, 0x28($sp)
/* 0034 */ sw     $a1, 0x2C($sp)
/* 0038 */ sw     $a2, 0x30($sp)
/* 003C */ lw     $t6, 0x28($sp)
/* 0040 */ lw     $t9, GOT_fontLoad($gp)
/* 0044 */ addiu  $a0, $zero, 0x4
/* 0048 */ lw     $v1, 0xB8($t6)
/* 004C */ jalr   $t9
/* 0050 */ sw     $v1, 0x24($sp)
/* 0054 */ lw     $gp, 0x18($sp)
/* 0058 */ lw     $t8, 0x28($sp)
/* 005C */ lw     $t7, GOT_text($gp)
/* 0060 */ lw     $t0, GOT_gDLL_gametext($gp)
/* 0064 */ addiu  $t7, $t7, %lo(LevelName_seqCallback)
/* 0068 */ sw     $t7, 0xBC($t8)
/* 006C */ lw     $t0, 0x0($t0)
/* 0070 */ lw     $t9, 0x2C($sp)
/* 0074 */ lw     $t1, 0x0($t0)
/* 0078 */ lhu    $a0, 0x1E($t9)
/* 007C */ lw     $t9, 0x14($t1)  # gDLL_gametext[4]
/* 0080 */ jalr   $t9
/* 0084 */ nop
/* 0088 */ lw     $t2, 0x8($v0)
/* 008C */ lw     $v1, 0x24($sp)
/* 0090 */ lw     $a1, 0x2C($sp)
/* 0094 */ lw     $t3, 0x0($t2)
/* 0098 */ lw     $gp, 0x18($sp)
/* 009C */ addiu  $at, $zero, -0x1
/* 00A0 */ sw     $t3, 0x4($v1)
/* 00A4 */ lw     $t4, 0x4($v0)
/* 00A8 */ lh     $t5, 0x0($t4)
/* 00AC */ sw     $v0, 0x0($v1)
/* 00B0 */ sw     $t5, 0x8($v1)
/* 00B4 */ lbu    $t6, 0x20($a1)
/* 00B8 */ sb     $t6, 0xC($v1)
/* 00BC */ lh     $t7, 0x18($a1)
/* 00C0 */ sh     $zero, 0x12($v1)
/* 00C4 */ lh     $t8, 0x12($v1)
/* 00C8 */ sh     $t7, 0xE($v1)
/* 00CC */ lh     $a0, 0xE($v1)
/* 00D0 */ sb     $zero, 0x14($v1)
/* 00D4 */ sh     $t8, 0x10($v1)
/* 00D8 */ beql   $a0, $at, .L108
/* 00DC */ lw     $v0, 0x28($sp)
/* 00E0 */ lw     $t9, GOT_bitTableGet($gp)
/* 00E4 */ sw     $v1, 0x24($sp)
/* 00E8 */ jalr   $t9
/* 00EC */ nop
/* 00F0 */ lw     $gp, 0x18($sp)
/* 00F4 */ beqz   $v0, .L104
/* 00F8 */ lw     $v1, 0x24($sp)
/* 00FC */ addiu  $t0, $zero, 0x4
/* 0100 */ sb     $t0, 0x14($v1)
.L104:
/* 0104 */ lw     $v0, 0x28($sp)
.L108:
/* 0108 */ lhu    $t1, 0xB0($v0)
/* 010C */ ori    $t9, $t1, 0x2000
/* 0110 */ sh     $t9, 0xB0($v0)
/* 0114 */ lw     $ra, 0x1C($sp)
/* 0118 */ jr     $ra
/* 011C */ addiu  $sp, $sp, 0x28

# export 1
glabel LevelName_control
/* 0120 */ lui    $gp, 0x0
/* 0124 */ ori    $gp, $gp, 0x0
/* 0128 */ nop
/* 012C */ addiu  $sp, $sp, -0x28
/* 0130 */ sw     $ra, 0x1C($sp)
/* 0134 */ sw     $gp, 0x18($sp)
/* 0138 */ or     $a2, $a0, $zero
/* 013C */ lw     $v1, 0xB8($a2)
/* 0140 */ lbu    $t6, 0x14($v1)
/* 0144 */ sltiu  $at, $t6, 0x5
/* 0148 */ beql   $at, $zero, .L2F8
/* 014C */ lw     $ra, 0x1C($sp)
/* 0150 */ lw     $at, GOT_ro($gp)
/* 0154 */ sll    $t6, $t6, 2
/* 0158 */ addu   $at, $at, $t6
/* 015C */ lw     $t6, %lo(jtbl_0)($at)
/* 0160 */ addu   $t6, $t6, $gp
/* 0164 */ jr     $t6
/* 0168 */ nop
.L16C:
/* 016C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0170 */ sw     $v1, 0x24($sp)
/* 0174 */ sw     $a2, 0x28($sp)
/* 0178 */ jalr   $t9
/* 017C */ nop
/* 0180 */ lw     $gp, 0x18($sp)
/* 0184 */ lw     $a2, 0x28($sp)
/* 0188 */ addiu  $a1, $v0, 0x18
/* 018C */ lw     $t9, GOT_vec3fDistance($gp)
/* 0190 */ addiu  $a0, $a2, 0x18
/* 0194 */ jalr   $t9
/* 0198 */ nop
/* 019C */ lw     $v1, 0x24($sp)
/* 01A0 */ lw     $gp, 0x18($sp)
/* 01A4 */ lui    $at, 0x4F80
/* 01A8 */ lbu    $t7, 0xC($v1)
/* 01AC */ mtc1   $t7, $f4
/* 01B0 */ bgez   $t7, .L1C4
/* 01B4 */ cvt.s.w $f6, $f4
/* 01B8 */ mtc1   $at, $f8
/* 01BC */ nop
/* 01C0 */ add.s  $f6, $f6, $f8
.L1C4:
/* 01C4 */ c.lt.s $f0, $f6
/* 01C8 */ nop
/* 01CC */ bc1fl  .L2F8
/* 01D0 */ lw     $ra, 0x1C($sp)
/* 01D4 */ lh     $a0, 0xE($v1)
/* 01D8 */ addiu  $at, $zero, -0x1
/* 01DC */ beql   $a0, $at, .L204
/* 01E0 */ addiu  $t8, $zero, 0x1
/* 01E4 */ lw     $t9, GOT_bitTableSet($gp)
/* 01E8 */ addiu  $a1, $zero, 0x1
/* 01EC */ sw     $v1, 0x24($sp)
/* 01F0 */ jalr   $t9
/* 01F4 */ nop
/* 01F8 */ lw     $gp, 0x18($sp)
/* 01FC */ lw     $v1, 0x24($sp)
/* 0200 */ addiu  $t8, $zero, 0x1
.L204:
/* 0204 */ b      .L2F4
/* 0208 */ sb     $t8, 0x14($v1)
.L20C:
/* 020C */ lw     $t0, GOT_D_8008C950($gp)
/* 0210 */ lh     $t9, 0x12($v1)
/* 0214 */ addiu  $t4, $zero, 0xDC
/* 0218 */ lbu    $t0, 0x0($t0)
/* 021C */ addiu  $t5, $zero, 0x2
/* 0220 */ sll    $t1, $t0, 2
/* 0224 */ addu   $t2, $t9, $t1
/* 0228 */ sh     $t2, 0x12($v1)
/* 022C */ lh     $t3, 0x12($v1)
/* 0230 */ slti   $at, $t3, 0xDD
/* 0234 */ bnel   $at, $zero, .L2F8
/* 0238 */ lw     $ra, 0x1C($sp)
/* 023C */ sh     $t4, 0x12($v1)
/* 0240 */ b      .L2F4
/* 0244 */ sb     $t5, 0x14($v1)
.L248:
/* 0248 */ lw     $t7, GOT_D_8008C950($gp)
/* 024C */ lh     $t6, 0x10($v1)
/* 0250 */ lw     $t0, 0x8($v1)
/* 0254 */ lbu    $t7, 0x0($t7)
/* 0258 */ addiu  $t9, $zero, 0x3
/* 025C */ addu   $t8, $t6, $t7
/* 0260 */ sh     $t8, 0x10($v1)
/* 0264 */ lh     $v0, 0x10($v1)
/* 0268 */ sltu   $at, $t0, $v0
/* 026C */ beqz   $at, .L27C
/* 0270 */ nop
/* 0274 */ sb     $t9, 0x14($v1)
/* 0278 */ lh     $v0, 0x10($v1)
.L27C:
/* 027C */ lw     $t9, GOT_sinCosF_A($gp)
/* 0280 */ sll    $a0, $v0, 2
/* 0284 */ addu   $a0, $a0, $v0
/* 0288 */ sll    $t1, $a0, 24
/* 028C */ sra    $a0, $t1, 16
/* 0290 */ jalr   $t9
/* 0294 */ sw     $v1, 0x24($sp)
/* 0298 */ lui    $at, 0x41F0
/* 029C */ mtc1   $at, $f10
/* 02A0 */ lw     $v1, 0x24($sp)
/* 02A4 */ lw     $gp, 0x18($sp)
/* 02A8 */ mul.s  $f16, $f0, $f10
/* 02AC */ trunc.w.s $f18, $f16
/* 02B0 */ mfc1   $t4, $f18
/* 02B4 */ nop
/* 02B8 */ addiu  $t5, $t4, 0xDC
/* 02BC */ b      .L2F4
/* 02C0 */ sh     $t5, 0x12($v1)
.L2C4:
/* 02C4 */ lw     $t7, GOT_D_8008C950($gp)
/* 02C8 */ lh     $t6, 0x12($v1)
/* 02CC */ addiu  $t1, $zero, 0x4
/* 02D0 */ lbu    $t7, 0x0($t7)
/* 02D4 */ sll    $t8, $t7, 2
/* 02D8 */ subu   $t0, $t6, $t8
/* 02DC */ sh     $t0, 0x12($v1)
/* 02E0 */ lh     $t9, 0x12($v1)
/* 02E4 */ bgezl  $t9, .L2F8
/* 02E8 */ lw     $ra, 0x1C($sp)
/* 02EC */ sh     $zero, 0x12($v1)
/* 02F0 */ sb     $t1, 0x14($v1)
.L2F4:
/* 02F4 */ lw     $ra, 0x1C($sp)
.L2F8:
/* 02F8 */ addiu  $sp, $sp, 0x28
/* 02FC */ jr     $ra
/* 0300 */ nop

# export 2
glabel LevelName_update
/* 0304 */ sw     $a0, 0x0($sp)
/* 0308 */ jr     $ra
/* 030C */ nop

# export 3
glabel LevelName_print
/* 0310 */ lui    $gp, 0x0
/* 0314 */ ori    $gp, $gp, 0x0
/* 0318 */ nop
/* 031C */ addiu  $sp, $sp, -0x40
/* 0320 */ sw     $s6, 0x34($sp)
/* 0324 */ sw     $s5, 0x30($sp)
/* 0328 */ sw     $s4, 0x2C($sp)
/* 032C */ or     $s4, $a1, $zero
/* 0330 */ or     $s5, $a2, $zero
/* 0334 */ or     $s6, $a3, $zero
/* 0338 */ sw     $ra, 0x3C($sp)
/* 033C */ sw     $gp, 0x38($sp)
/* 0340 */ sw     $s3, 0x28($sp)
/* 0344 */ sw     $s2, 0x24($sp)
/* 0348 */ sw     $s1, 0x20($sp)
/* 034C */ sw     $s0, 0x1C($sp)
/* 0350 */ lw     $s0, 0xB8($a0)
/* 0354 */ addiu  $s2, $zero, 0x50
/* 0358 */ addiu  $a0, $zero, 0x6
/* 035C */ lh     $t6, 0x12($s0)
/* 0360 */ or     $a1, $zero, $zero
/* 0364 */ or     $a2, $zero, $zero
/* 0368 */ beqz   $t6, .L458
/* 036C */ addiu  $a3, $zero, 0x140
/* 0370 */ lw     $t9, GOT_fontSetWindowCoords($gp)
/* 0374 */ lw     $s3, 0x0($s0)
/* 0378 */ addiu  $t7, $zero, 0xF0
/* 037C */ jalr   $t9
/* 0380 */ sw     $t7, 0x10($sp)
/* 0384 */ lw     $gp, 0x38($sp)
/* 0388 */ addiu  $a0, $zero, 0x6
/* 038C */ addiu  $a1, $zero, 0x4
/* 0390 */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 0394 */ jalr   $t9
/* 0398 */ nop
/* 039C */ lw     $gp, 0x38($sp)
/* 03A0 */ addiu  $a0, $zero, 0x6
/* 03A4 */ lw     $t9, GOT_fontClearWindow($gp)
/* 03A8 */ jalr   $t9
/* 03AC */ nop
/* 03B0 */ lw     $gp, 0x38($sp)
/* 03B4 */ sw     $zero, 0x10($sp)
/* 03B8 */ lh     $t8, 0x12($s0)
/* 03BC */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 03C0 */ addiu  $a0, $zero, 0x6
/* 03C4 */ addiu  $a1, $zero, 0xFF
/* 03C8 */ addiu  $a2, $zero, 0xFF
/* 03CC */ addiu  $a3, $zero, 0xFF
/* 03D0 */ jalr   $t9
/* 03D4 */ sw     $t8, 0x14($sp)
/* 03D8 */ lbu    $t9, 0x0($s3)
/* 03DC */ lw     $gp, 0x38($sp)
/* 03E0 */ or     $s0, $zero, $zero
/* 03E4 */ blez   $t9, .L458
/* 03E8 */ or     $s1, $zero, $zero
.L3EC:
/* 03EC */ lw     $t0, 0x8($s3)
/* 03F0 */ lw     $t9, GOT_fontAddText($gp)
/* 03F4 */ addiu  $t2, $zero, 0x1
/* 03F8 */ addu   $t1, $t0, $s1
/* 03FC */ lw     $a3, 0x0($t1)
/* 0400 */ addiu  $t3, $zero, 0x4
/* 0404 */ sw     $t3, 0x14($sp)
/* 0408 */ sw     $t2, 0x10($sp)
/* 040C */ addiu  $a0, $zero, 0x6
/* 0410 */ addiu  $a1, $zero, -0x8000
/* 0414 */ jalr   $t9
/* 0418 */ or     $a2, $s2, $zero
/* 041C */ lw     $gp, 0x38($sp)
/* 0420 */ or     $a0, $s4, $zero
/* 0424 */ or     $a1, $s5, $zero
/* 0428 */ lw     $t9, GOT_fontDrawWindow($gp)
/* 042C */ or     $a2, $s6, $zero
/* 0430 */ addiu  $a3, $zero, 0x6
/* 0434 */ jalr   $t9
/* 0438 */ nop
/* 043C */ lbu    $t4, 0x0($s3)
/* 0440 */ addiu  $s0, $s0, 0x1
/* 0444 */ addiu  $s1, $s1, 0x4
/* 0448 */ slt    $at, $s0, $t4
/* 044C */ addiu  $s2, $s2, 0x1E
/* 0450 */ bnez   $at, .L3EC
/* 0454 */ lw     $gp, 0x38($sp)
.L458:
/* 0458 */ lw     $ra, 0x3C($sp)
/* 045C */ lw     $s0, 0x1C($sp)
/* 0460 */ lw     $s1, 0x20($sp)
/* 0464 */ lw     $s2, 0x24($sp)
/* 0468 */ lw     $s3, 0x28($sp)
/* 046C */ lw     $s4, 0x2C($sp)
/* 0470 */ lw     $s5, 0x30($sp)
/* 0474 */ lw     $s6, 0x34($sp)
/* 0478 */ jr     $ra
/* 047C */ addiu  $sp, $sp, 0x40

# export 4
glabel LevelName_free
/* 0480 */ lui    $gp, 0x0
/* 0484 */ ori    $gp, $gp, 0x0
/* 0488 */ nop
/* 048C */ addiu  $sp, $sp, -0x28
/* 0490 */ sw     $a1, 0x2C($sp)
/* 0494 */ or     $a1, $a0, $zero
/* 0498 */ sw     $ra, 0x1C($sp)
/* 049C */ sw     $gp, 0x18($sp)
/* 04A0 */ sw     $a0, 0x28($sp)
/* 04A4 */ lw     $t9, GOT_fontUnload($gp)
/* 04A8 */ lw     $t6, 0xB8($a1)
/* 04AC */ addiu  $a0, $zero, 0x4
/* 04B0 */ jalr   $t9
/* 04B4 */ sw     $t6, 0x24($sp)
/* 04B8 */ lw     $gp, 0x18($sp)
/* 04BC */ lw     $t7, 0x24($sp)
/* 04C0 */ lw     $t9, GOT_mmFree($gp)
/* 04C4 */ lw     $a0, 0x0($t7)
/* 04C8 */ jalr   $t9
/* 04CC */ nop
/* 04D0 */ lw     $gp, 0x18($sp)
/* 04D4 */ lw     $ra, 0x1C($sp)
/* 04D8 */ addiu  $sp, $sp, 0x28
/* 04DC */ jr     $ra
/* 04E0 */ nop

# export 5
glabel LevelName_getModelFlags
/* 04E4 */ sw     $a0, 0x0($sp)
/* 04E8 */ or     $v0, $zero, $zero
/* 04EC */ jr     $ra
/* 04F0 */ nop

# export 6
glabel LevelName_getStateSize
/* 04F4 */ sw     $a0, 0x0($sp)
/* 04F8 */ sw     $a1, 0x4($sp)
/* 04FC */ addiu  $v0, $zero, 0x18
/* 0500 */ jr     $ra
/* 0504 */ nop

# event 1 sets its bit, marks it as done and ends the sequence
glabel LevelName_seqCallback
/* 0508 */ lui    $gp, 0x0
/* 050C */ ori    $gp, $gp, 0x0
/* 0510 */ nop
/* 0514 */ addiu  $sp, $sp, -0x28
/* 0518 */ sw     $ra, 0x1C($sp)
/* 051C */ sw     $gp, 0x18($sp)
/* 0520 */ sw     $a1, 0x2C($sp)
/* 0524 */ sw     $a3, 0x34($sp)
/* 0528 */ lbu    $a1, 0x98($a2)
/* 052C */ lw     $a3, 0xB8($a0)
/* 0530 */ or     $v0, $zero, $zero
/* 0534 */ blez   $a1, .L598
/* 0538 */ or     $v1, $a2, $zero
/* 053C */ addiu  $a0, $zero, 0x1
.L540:
/* 0540 */ lbu    $t6, 0x8E($v1)
/* 0544 */ addiu  $v0, $v0, 0x1
/* 0548 */ slt    $at, $v0, $a1
/* 054C */ bne    $a0, $t6, .L590
/* 0550 */ nop
/* 0554 */ lh     $a0, 0xE($a3)
/* 0558 */ addiu  $at, $zero, -0x1
/* 055C */ beql   $a0, $at, .L584
/* 0560 */ addiu  $t7, $zero, 0x1
/* 0564 */ lw     $t9, GOT_bitTableSet($gp)
/* 0568 */ addiu  $a1, $zero, 0x1
/* 056C */ sw     $a3, 0x24($sp)
/* 0570 */ jalr   $t9
/* 0574 */ nop
/* 0578 */ lw     $gp, 0x18($sp)
/* 057C */ lw     $a3, 0x24($sp)
/* 0580 */ addiu  $t7, $zero, 0x1
.L584:
/* 0584 */ sb     $t7, 0x14($a3)
/* 0588 */ b      .L59C
/* 058C */ addiu  $v0, $zero, 0x4
.L590:
/* 0590 */ bnez   $at, .L540
/* 0594 */ addiu  $v1, $v1, 0x1
.L598:
/* 0598 */ or     $v0, $zero, $zero
.L59C:
/* 059C */ lw     $ra, 0x1C($sp)
/* 05A0 */ addiu  $sp, $sp, 0x28
/* 05A4 */ jr     $ra
/* 05A8 */ nop
/* 05AC */ nop

dll_rodata
jtbl_0:
    .gpword .L16C
    .gpword .L20C
    .gpword .L248
    .gpword .L2C4
    .gpword .L2F4
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .asciz "DIAMOND BAY"
    .balign 4
    .word 0x01EF01F0
    .word 0x01F101F2
    .word 0x01F301F4
    .word 0x01F501F6
    .word 0x00000000
