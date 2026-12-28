# DLL 519 (id 0x8136): SC_levelcontrol (objects: SC_levelcontrol)
# text 0x13A0, rodata 0x20, data 0x170, bss 0x0
.include "dll.inc"

dll_header 9, 1, 1
dll_ctor   SC_levelcontrol_ctor
dll_dtor   SC_levelcontrol_dtor
dll_export SC_levelcontrol_setup  # 0
dll_export SC_levelcontrol_control  # 1
dll_export SC_levelcontrol_update  # 2
dll_export SC_levelcontrol_print  # 3
dll_export SC_levelcontrol_free  # 4
dll_export SC_levelcontrol_getModelFlags  # 5
dll_export SC_levelcontrol_getStateSize  # 6
dll_export SC_levelcontrol_setState  # 7
dll_export SC_levelcontrol_getState  # 8
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objGetPlayer, 0x14
got_import bitTableSet, 0x18
got_import trackGetMapAt, 0x1C
got_import timerIsFinished, 0x20
got_import gDLL_amseq2, 0x24
got_import objDrawModel, 0x28
got_import envFxActionStart, 0x2C
got_import timerStop, 0x30
got_import timerStart, 0x34
got_import timerPlaySound, 0x38
got_import gDLL_newday, 0x3C
got_import mathRnd, 0x40
got_import gDLL_gameplay, 0x44
got_import envLightFxStart, 0x48
got_import mapWarp, 0x4C
got_func   SC_levelcontrol_setState, 0x50
got_func   SC_levelcontrol_control, 0x54
dll_gp_relocs
    .word SC_levelcontrol_setup
    .word SC_levelcontrol_control
    .word SC_levelcontrol_print
    .word SC_levelcontrol_free
    .word SC_levelcontrol_setState
    .word SC_levelcontrol_enterMap
    .word SC_levelcontrol_updateSky
    .word SC_levelcontrol_checkWarp
    .word SC_levelcontrol_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel SC_levelcontrol_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SC_levelcontrol_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SC_levelcontrol_setup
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
/* 0040 */ addiu  $t7, $zero, 0xFF
/* 0044 */ addiu  $a0, $zero, 0x2BA
/* 0048 */ lw     $v1, 0xB8($t6)
/* 004C */ sb     $t7, 0x4($v1)
/* 0050 */ sb     $zero, 0x0($v1)
/* 0054 */ sb     $zero, 0x2($v1)
/* 0058 */ lw     $t9, GOT_bitTableGet($gp)
/* 005C */ sw     $v1, 0x24($sp)
/* 0060 */ jalr   $t9
/* 0064 */ nop
/* 0068 */ lw     $gp, 0x18($sp)
/* 006C */ lw     $v1, 0x24($sp)
/* 0070 */ lw     $t8, GOT_text($gp)
/* 0074 */ sb     $v0, 0xC($v1)
/* 0078 */ lw     $t9, 0x28($sp)
/* 007C */ addiu  $t8, $t8, %lo(SC_levelcontrol_seqCallback)
/* 0080 */ sw     $t8, 0xBC($t9)
/* 0084 */ lw     $ra, 0x1C($sp)
/* 0088 */ jr     $ra
/* 008C */ addiu  $sp, $sp, 0x28

# export 1
glabel SC_levelcontrol_control
/* 0090 */ lui    $gp, 0x0
/* 0094 */ ori    $gp, $gp, 0x0
/* 0098 */ nop
/* 009C */ addiu  $sp, $sp, -0x38
/* 00A0 */ sw     $ra, 0x24($sp)
/* 00A4 */ sw     $gp, 0x20($sp)
/* 00A8 */ sw     $s0, 0x1C($sp)
/* 00AC */ sw     $a0, 0x38($sp)
/* 00B0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 00B4 */ lw     $t6, 0x38($sp)
/* 00B8 */ jalr   $t9
/* 00BC */ lw     $s0, 0xB8($t6)
/* 00C0 */ lw     $gp, 0x20($sp)
/* 00C4 */ sw     $v0, 0x30($sp)
/* 00C8 */ sb     $zero, 0x2F($sp)
/* 00CC */ lw     $t9, GOT_bitTableGet($gp)
/* 00D0 */ addiu  $a0, $zero, 0x4BD
/* 00D4 */ jalr   $t9
/* 00D8 */ nop
/* 00DC */ beqz   $v0, .L10C
/* 00E0 */ lw     $gp, 0x20($sp)
/* 00E4 */ lw     $t9, GOT_bitTableSet($gp)
/* 00E8 */ addiu  $a0, $zero, 0x4BD
/* 00EC */ or     $a1, $zero, $zero
/* 00F0 */ jalr   $t9
/* 00F4 */ nop
/* 00F8 */ addiu  $t7, $zero, 0x1
/* 00FC */ lw     $gp, 0x20($sp)
/* 0100 */ sb     $t7, 0x2F($sp)
/* 0104 */ addiu  $t8, $zero, 0xF
/* 0108 */ sb     $t8, 0xC($s0)
.L10C:
/* 010C */ lbu    $t9, 0x4($s0)
/* 0110 */ addiu  $at, $zero, 0xE
/* 0114 */ lw     $v0, 0x30($sp)
/* 0118 */ beql   $t9, $at, .L160
/* 011C */ lw     $t0, 0x30($sp)
/* 0120 */ lw     $t9, GOT_trackGetMapAt($gp)
/* 0124 */ lwc1   $f12, 0xC($v0)
/* 0128 */ lwc1   $f14, 0x14($v0)
/* 012C */ jalr   $t9
/* 0130 */ nop
/* 0134 */ addiu  $at, $zero, 0xE
/* 0138 */ bne    $v0, $at, .L40C
/* 013C */ lw     $gp, 0x20($sp)
/* 0140 */ lw     $t9, GOT_text($gp)
/* 0144 */ lw     $a0, 0x38($sp)
/* 0148 */ sb     $zero, 0x2F($sp)
/* 014C */ addiu  $t9, $t9, %lo(SC_levelcontrol_enterMap)
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lw     $gp, 0x20($sp)
/* 015C */ lw     $t0, 0x30($sp)
.L160:
/* 0160 */ lw     $t9, GOT_trackGetMapAt($gp)
/* 0164 */ lwc1   $f12, 0xC($t0)
/* 0168 */ jalr   $t9
/* 016C */ lwc1   $f14, 0x14($t0)
/* 0170 */ lw     $gp, 0x20($sp)
/* 0174 */ sb     $v0, 0x4($s0)
/* 0178 */ addiu  $a0, $zero, 0x7D
/* 017C */ lw     $t9, GOT_bitTableGet($gp)
/* 0180 */ jalr   $t9
/* 0184 */ nop
/* 0188 */ beqz   $v0, .L1E0
/* 018C */ lw     $gp, 0x20($sp)
/* 0190 */ lw     $t9, GOT_bitTableSet($gp)
/* 0194 */ addiu  $a0, $zero, 0x7D
/* 0198 */ or     $a1, $zero, $zero
/* 019C */ jalr   $t9
/* 01A0 */ nop
/* 01A4 */ lw     $gp, 0x20($sp)
/* 01A8 */ lbu    $v0, 0x1($s0)
/* 01AC */ addiu  $at, $zero, 0x7D
/* 01B0 */ lw     $t2, GOT_data($gp)
/* 01B4 */ sll    $t1, $v0, 1
/* 01B8 */ addiu  $t5, $v0, 0x1
/* 01BC */ addiu  $t2, $t2, %lo(data_0)
/* 01C0 */ addu   $t3, $t1, $t2
/* 01C4 */ lhu    $t4, 0x0($t3)
/* 01C8 */ bne    $t4, $at, .L1D8
/* 01CC */ nop
/* 01D0 */ b      .L2AC
/* 01D4 */ sb     $t5, 0x1($s0)
.L1D8:
/* 01D8 */ b      .L2AC
/* 01DC */ sb     $zero, 0x1($s0)
.L1E0:
/* 01E0 */ lw     $t9, GOT_bitTableGet($gp)
/* 01E4 */ addiu  $a0, $zero, 0x7E
/* 01E8 */ jalr   $t9
/* 01EC */ nop
/* 01F0 */ beqz   $v0, .L248
/* 01F4 */ lw     $gp, 0x20($sp)
/* 01F8 */ lw     $t9, GOT_bitTableSet($gp)
/* 01FC */ addiu  $a0, $zero, 0x7E
/* 0200 */ or     $a1, $zero, $zero
/* 0204 */ jalr   $t9
/* 0208 */ nop
/* 020C */ lw     $gp, 0x20($sp)
/* 0210 */ lbu    $v0, 0x1($s0)
/* 0214 */ addiu  $at, $zero, 0x7E
/* 0218 */ lw     $t7, GOT_data($gp)
/* 021C */ sll    $t6, $v0, 1
/* 0220 */ addiu  $t0, $v0, 0x1
/* 0224 */ addiu  $t7, $t7, %lo(data_0)
/* 0228 */ addu   $t8, $t6, $t7
/* 022C */ lhu    $t9, 0x0($t8)
/* 0230 */ bne    $t9, $at, .L240
/* 0234 */ nop
/* 0238 */ b      .L2AC
/* 023C */ sb     $t0, 0x1($s0)
.L240:
/* 0240 */ b      .L2AC
/* 0244 */ sb     $zero, 0x1($s0)
.L248:
/* 0248 */ lw     $t9, GOT_bitTableGet($gp)
/* 024C */ addiu  $a0, $zero, 0x7F
/* 0250 */ jalr   $t9
/* 0254 */ nop
/* 0258 */ beqz   $v0, .L2AC
/* 025C */ lw     $gp, 0x20($sp)
/* 0260 */ lw     $t9, GOT_bitTableSet($gp)
/* 0264 */ addiu  $a0, $zero, 0x7F
/* 0268 */ or     $a1, $zero, $zero
/* 026C */ jalr   $t9
/* 0270 */ nop
/* 0274 */ lw     $gp, 0x20($sp)
/* 0278 */ lbu    $v0, 0x1($s0)
/* 027C */ addiu  $at, $zero, 0x7F
/* 0280 */ lw     $t2, GOT_data($gp)
/* 0284 */ sll    $t1, $v0, 1
/* 0288 */ addiu  $t5, $v0, 0x1
/* 028C */ addiu  $t2, $t2, %lo(data_0)
/* 0290 */ addu   $t3, $t1, $t2
/* 0294 */ lhu    $t4, 0x0($t3)
/* 0298 */ bnel   $t4, $at, .L2AC
/* 029C */ sb     $zero, 0x1($s0)
/* 02A0 */ b      .L2AC
/* 02A4 */ sb     $t5, 0x1($s0)
/* 02A8 */ sb     $zero, 0x1($s0)
.L2AC:
/* 02AC */ lbu    $t6, 0x1($s0)
/* 02B0 */ slti   $at, $t6, 0x3
/* 02B4 */ bnel   $at, $zero, .L2DC
/* 02B8 */ lbu    $v0, 0x2($s0)
/* 02BC */ lw     $t9, GOT_bitTableSet($gp)
/* 02C0 */ addiu  $a0, $zero, 0x80
/* 02C4 */ addiu  $a1, $zero, 0x1
/* 02C8 */ jalr   $t9
/* 02CC */ nop
/* 02D0 */ lw     $gp, 0x20($sp)
/* 02D4 */ sb     $zero, 0x1($s0)
/* 02D8 */ lbu    $v0, 0x2($s0)
.L2DC:
/* 02DC */ addiu  $at, $zero, 0x5
/* 02E0 */ beqz   $v0, .L3D8
/* 02E4 */ nop
/* 02E8 */ bne    $v0, $at, .L320
/* 02EC */ nop
/* 02F0 */ lw     $t9, GOT_timerIsFinished($gp)
/* 02F4 */ jalr   $t9
/* 02F8 */ nop
/* 02FC */ beqz   $v0, .L3D8
/* 0300 */ lw     $gp, 0x20($sp)
/* 0304 */ lw     $t9, GOT_bitTableSet($gp)
/* 0308 */ addiu  $a0, $zero, 0x7CF
/* 030C */ addiu  $a1, $zero, 0x1
/* 0310 */ jalr   $t9
/* 0314 */ nop
/* 0318 */ b      .L3D8
/* 031C */ lw     $gp, 0x20($sp)
.L320:
/* 0320 */ lw     $t9, GOT_bitTableGet($gp)
/* 0324 */ addiu  $a0, $zero, 0x89
/* 0328 */ jalr   $t9
/* 032C */ nop
/* 0330 */ beqz   $v0, .L3D8
/* 0334 */ lw     $gp, 0x20($sp)
/* 0338 */ lw     $t9, GOT_timerIsFinished($gp)
/* 033C */ jalr   $t9
/* 0340 */ nop
/* 0344 */ beqz   $v0, .L3D8
/* 0348 */ lw     $gp, 0x20($sp)
/* 034C */ lw     $t9, GOT_bitTableSet($gp)
/* 0350 */ addiu  $a0, $zero, 0x87
/* 0354 */ or     $a1, $zero, $zero
/* 0358 */ jalr   $t9
/* 035C */ nop
/* 0360 */ lbu    $t7, 0x0($s0)
/* 0364 */ lw     $gp, 0x20($sp)
/* 0368 */ beqz   $t7, .L3A4
/* 036C */ nop
/* 0370 */ lw     $t8, GOT_gDLL_amseq2($gp)
/* 0374 */ sw     $zero, 0x10($sp)
/* 0378 */ lw     $a0, 0x38($sp)
/* 037C */ lw     $t8, 0x0($t8)
/* 0380 */ addiu  $a1, $zero, 0xEC
/* 0384 */ or     $a2, $zero, $zero
/* 0388 */ lw     $t9, 0x0($t8)
/* 038C */ or     $a3, $zero, $zero
/* 0390 */ lw     $t9, 0x4($t9)  # gDLL_amseq2[0]
/* 0394 */ jalr   $t9
/* 0398 */ nop
/* 039C */ b      .L3D4
/* 03A0 */ lw     $gp, 0x20($sp)
.L3A4:
/* 03A4 */ lw     $t0, GOT_gDLL_amseq2($gp)
/* 03A8 */ sw     $zero, 0x10($sp)
/* 03AC */ lw     $a0, 0x38($sp)
/* 03B0 */ lw     $t0, 0x0($t0)
/* 03B4 */ addiu  $a1, $zero, 0x12
/* 03B8 */ or     $a2, $zero, $zero
/* 03BC */ lw     $t1, 0x0($t0)
/* 03C0 */ or     $a3, $zero, $zero
/* 03C4 */ lw     $t9, 0x4($t1)  # gDLL_amseq2[0]
/* 03C8 */ jalr   $t9
/* 03CC */ nop
/* 03D0 */ lw     $gp, 0x20($sp)
.L3D4:
/* 03D4 */ sb     $zero, 0x2($s0)
.L3D8:
/* 03D8 */ lw     $t9, GOT_text($gp)
/* 03DC */ lw     $a0, 0x38($sp)
/* 03E0 */ lbu    $a1, 0x2F($sp)
/* 03E4 */ addiu  $t9, $t9, %lo(SC_levelcontrol_updateSky)
/* 03E8 */ jalr   $t9
/* 03EC */ nop
/* 03F0 */ lw     $gp, 0x20($sp)
/* 03F4 */ lw     $a0, 0x38($sp)
/* 03F8 */ lw     $t9, GOT_text($gp)
/* 03FC */ addiu  $t9, $t9, %lo(SC_levelcontrol_checkWarp)
/* 0400 */ jalr   $t9
/* 0404 */ nop
/* 0408 */ lw     $gp, 0x20($sp)
.L40C:
/* 040C */ lw     $ra, 0x24($sp)
/* 0410 */ lw     $s0, 0x1C($sp)
/* 0414 */ addiu  $sp, $sp, 0x38
/* 0418 */ jr     $ra
/* 041C */ nop

# export 2
glabel SC_levelcontrol_update
/* 0420 */ sw     $a0, 0x0($sp)
/* 0424 */ jr     $ra
/* 0428 */ nop

# export 3
glabel SC_levelcontrol_print
/* 042C */ lui    $gp, 0x0
/* 0430 */ ori    $gp, $gp, 0x0
/* 0434 */ nop
/* 0438 */ addiu  $sp, $sp, -0x28
/* 043C */ sw     $ra, 0x24($sp)
/* 0440 */ sw     $gp, 0x20($sp)
/* 0444 */ lb     $t6, 0x3F($sp)
/* 0448 */ lw     $t7, 0x38($sp)
/* 044C */ lui    $at, 0x3F80
/* 0450 */ beql   $t6, $zero, .L474
/* 0454 */ lw     $ra, 0x24($sp)
/* 0458 */ lw     $t9, GOT_objDrawModel($gp)
/* 045C */ mtc1   $at, $f18
/* 0460 */ sw     $t7, 0x10($sp)
/* 0464 */ jalr   $t9
/* 0468 */ swc1   $f18, 0x14($sp)
/* 046C */ lw     $gp, 0x20($sp)
/* 0470 */ lw     $ra, 0x24($sp)
.L474:
/* 0474 */ addiu  $sp, $sp, 0x28
/* 0478 */ jr     $ra
/* 047C */ nop

# export 4
glabel SC_levelcontrol_free
/* 0480 */ lui    $gp, 0x0
/* 0484 */ ori    $gp, $gp, 0x0
/* 0488 */ nop
/* 048C */ addiu  $sp, $sp, -0x38
/* 0490 */ sw     $s0, 0x20($sp)
/* 0494 */ or     $s0, $a0, $zero
/* 0498 */ sw     $ra, 0x2C($sp)
/* 049C */ sw     $gp, 0x28($sp)
/* 04A0 */ sw     $s1, 0x24($sp)
/* 04A4 */ lw     $t6, 0xB8($s0)
/* 04A8 */ bnez   $a1, .L4E0
/* 04AC */ sw     $t6, 0x34($sp)
/* 04B0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 04B4 */ jalr   $t9
/* 04B8 */ nop
/* 04BC */ lw     $gp, 0x28($sp)
/* 04C0 */ or     $a0, $s0, $zero
/* 04C4 */ or     $a1, $v0, $zero
/* 04C8 */ lw     $t9, GOT_envFxActionStart($gp)
/* 04CC */ addiu  $a2, $zero, 0x1C3
/* 04D0 */ or     $a3, $zero, $zero
/* 04D4 */ jalr   $t9
/* 04D8 */ nop
/* 04DC */ lw     $gp, 0x28($sp)
.L4E0:
/* 04E0 */ lw     $t9, GOT_bitTableSet($gp)
/* 04E4 */ lw     $t7, 0x34($sp)
/* 04E8 */ addiu  $a0, $zero, 0x2BA
/* 04EC */ jalr   $t9
/* 04F0 */ lbu    $a1, 0xC($t7)
/* 04F4 */ lw     $gp, 0x28($sp)
/* 04F8 */ lw     $t9, GOT_timerStop($gp)
/* 04FC */ jalr   $t9
/* 0500 */ nop
/* 0504 */ lw     $gp, 0x28($sp)
/* 0508 */ sw     $zero, 0x10($sp)
/* 050C */ or     $a0, $s0, $zero
/* 0510 */ lw     $s1, GOT_gDLL_amseq2($gp)
/* 0514 */ addiu  $a1, $zero, 0xBB
/* 0518 */ or     $a2, $zero, $zero
/* 051C */ lw     $t8, 0x0($s1)
/* 0520 */ or     $a3, $zero, $zero
/* 0524 */ lw     $t9, 0x0($t8)
/* 0528 */ lw     $t9, 0x4($t9)  # gDLL_amseq2[0]
/* 052C */ jalr   $t9
/* 0530 */ nop
/* 0534 */ lw     $t0, 0x0($s1)
/* 0538 */ sw     $zero, 0x10($sp)
/* 053C */ lw     $gp, 0x28($sp)
/* 0540 */ lw     $t1, 0x0($t0)
/* 0544 */ or     $a0, $s0, $zero
/* 0548 */ addiu  $a1, $zero, 0xDA
/* 054C */ lw     $t9, 0x4($t1)  # gDLL_amseq2[0]
/* 0550 */ or     $a2, $zero, $zero
/* 0554 */ or     $a3, $zero, $zero
/* 0558 */ jalr   $t9
/* 055C */ nop
/* 0560 */ lw     $t2, 0x34($sp)
/* 0564 */ lw     $gp, 0x28($sp)
/* 0568 */ lbu    $t3, 0x0($t2)
/* 056C */ beql   $t3, $zero, .L5D4
/* 0570 */ lw     $t8, 0x0($s1)
/* 0574 */ lw     $t4, 0x0($s1)
/* 0578 */ sw     $zero, 0x10($sp)
/* 057C */ or     $a0, $s0, $zero
/* 0580 */ lw     $t5, 0x0($t4)
/* 0584 */ addiu  $a1, $zero, 0xEC
/* 0588 */ or     $a2, $zero, $zero
/* 058C */ lw     $t9, 0x8($t5)  # gDLL_amseq2[1]
/* 0590 */ or     $a3, $zero, $zero
/* 0594 */ jalr   $t9
/* 0598 */ nop
/* 059C */ lw     $t6, 0x0($s1)
/* 05A0 */ sw     $zero, 0x10($sp)
/* 05A4 */ lw     $gp, 0x28($sp)
/* 05A8 */ lw     $t7, 0x0($t6)
/* 05AC */ or     $a0, $s0, $zero
/* 05B0 */ addiu  $a1, $zero, 0xBA
/* 05B4 */ lw     $t9, 0x8($t7)  # gDLL_amseq2[1]
/* 05B8 */ or     $a2, $zero, $zero
/* 05BC */ or     $a3, $zero, $zero
/* 05C0 */ jalr   $t9
/* 05C4 */ nop
/* 05C8 */ b      .L628
/* 05CC */ lw     $gp, 0x28($sp)
/* 05D0 */ lw     $t8, 0x0($s1)
.L5D4:
/* 05D4 */ sw     $zero, 0x10($sp)
/* 05D8 */ or     $a0, $s0, $zero
/* 05DC */ lw     $t0, 0x0($t8)
/* 05E0 */ addiu  $a1, $zero, 0x12
/* 05E4 */ or     $a2, $zero, $zero
/* 05E8 */ lw     $t9, 0x8($t0)  # gDLL_amseq2[1]
/* 05EC */ or     $a3, $zero, $zero
/* 05F0 */ jalr   $t9
/* 05F4 */ nop
/* 05F8 */ lw     $t1, 0x0($s1)
/* 05FC */ sw     $zero, 0x10($sp)
/* 0600 */ lw     $gp, 0x28($sp)
/* 0604 */ lw     $t2, 0x0($t1)
/* 0608 */ or     $a0, $s0, $zero
/* 060C */ addiu  $a1, $zero, 0xB9
/* 0610 */ lw     $t9, 0x8($t2)  # gDLL_amseq2[1]
/* 0614 */ or     $a2, $zero, $zero
/* 0618 */ or     $a3, $zero, $zero
/* 061C */ jalr   $t9
/* 0620 */ nop
/* 0624 */ lw     $gp, 0x28($sp)
.L628:
/* 0628 */ lw     $ra, 0x2C($sp)
/* 062C */ lw     $s0, 0x20($sp)
/* 0630 */ lw     $s1, 0x24($sp)
/* 0634 */ jr     $ra
/* 0638 */ addiu  $sp, $sp, 0x38

# export 5
glabel SC_levelcontrol_getModelFlags
/* 063C */ sw     $a0, 0x0($sp)
/* 0640 */ or     $v0, $zero, $zero
/* 0644 */ jr     $ra
/* 0648 */ nop

# export 6
glabel SC_levelcontrol_getStateSize
/* 064C */ sw     $a0, 0x0($sp)
/* 0650 */ sw     $a1, 0x4($sp)
/* 0654 */ addiu  $v0, $zero, 0x10
/* 0658 */ jr     $ra
/* 065C */ nop

# 1, 5: start a timer and music; 3: back to day or night music.
# export 7
glabel SC_levelcontrol_setState
/* 0660 */ lui    $gp, 0x0
/* 0664 */ ori    $gp, $gp, 0x0
/* 0668 */ nop
/* 066C */ addiu  $sp, $sp, -0x38
/* 0670 */ sw     $a1, 0x3C($sp)
/* 0674 */ andi   $t6, $a1, 0xFF
/* 0678 */ or     $a1, $t6, $zero
/* 067C */ sw     $ra, 0x24($sp)
/* 0680 */ sw     $gp, 0x20($sp)
/* 0684 */ sw     $s0, 0x1C($sp)
/* 0688 */ sw     $a0, 0x38($sp)
/* 068C */ lw     $t7, 0x38($sp)
/* 0690 */ andi   $v0, $a1, 0xFF
/* 0694 */ addiu  $at, $zero, 0x1
/* 0698 */ lw     $s0, 0xB8($t7)
/* 069C */ bne    $v0, $at, .L730
/* 06A0 */ sb     $a1, 0x2($s0)
/* 06A4 */ lw     $t9, GOT_bitTableSet($gp)
/* 06A8 */ addiu  $a0, $zero, 0x87
/* 06AC */ addiu  $a1, $zero, 0x1
/* 06B0 */ jalr   $t9
/* 06B4 */ nop
/* 06B8 */ lw     $gp, 0x20($sp)
/* 06BC */ addiu  $a0, $zero, 0x2B8
/* 06C0 */ addiu  $a1, $zero, 0x1
/* 06C4 */ lw     $t9, GOT_bitTableSet($gp)
/* 06C8 */ jalr   $t9
/* 06CC */ nop
/* 06D0 */ lw     $gp, 0x20($sp)
/* 06D4 */ sw     $zero, 0x10($sp)
/* 06D8 */ lw     $a0, 0x38($sp)
/* 06DC */ lw     $t8, GOT_gDLL_amseq2($gp)
/* 06E0 */ addiu  $a1, $zero, 0xEC
/* 06E4 */ or     $a2, $zero, $zero
/* 06E8 */ lw     $t8, 0x0($t8)
/* 06EC */ or     $a3, $zero, $zero
/* 06F0 */ lw     $t9, 0x0($t8)
/* 06F4 */ lw     $t9, 0x4($t9)  # gDLL_amseq2[0]
/* 06F8 */ jalr   $t9
/* 06FC */ nop
/* 0700 */ lw     $gp, 0x20($sp)
/* 0704 */ addiu  $a0, $zero, 0x1D
/* 0708 */ addiu  $a1, $zero, 0x2D
/* 070C */ lw     $t9, GOT_timerStart($gp)
/* 0710 */ jalr   $t9
/* 0714 */ nop
/* 0718 */ lw     $gp, 0x20($sp)
/* 071C */ lw     $t9, GOT_timerPlaySound($gp)
/* 0720 */ jalr   $t9
/* 0724 */ nop
/* 0728 */ b      .L890
/* 072C */ lw     $gp, 0x20($sp)
.L730:
/* 0730 */ addiu  $at, $zero, 0x3
/* 0734 */ bnel   $v0, $at, .L830
/* 0738 */ addiu  $at, $zero, 0x5
/* 073C */ lw     $t0, GOT_gDLL_newday($gp)
/* 0740 */ addiu  $a0, $sp, 0x30
/* 0744 */ lw     $t0, 0x0($t0)
/* 0748 */ lw     $t1, 0x0($t0)
/* 074C */ lw     $t9, 0x24($t1)  # gDLL_newday[8]
/* 0750 */ jalr   $t9
/* 0754 */ nop
/* 0758 */ beqz   $v0, .L7C4
/* 075C */ lw     $gp, 0x20($sp)
/* 0760 */ lw     $t2, GOT_gDLL_amseq2($gp)
/* 0764 */ sw     $zero, 0x10($sp)
/* 0768 */ lw     $a0, 0x38($sp)
/* 076C */ lw     $t2, 0x0($t2)
/* 0770 */ addiu  $a1, $zero, 0xEC
/* 0774 */ or     $a2, $zero, $zero
/* 0778 */ lw     $t3, 0x0($t2)
/* 077C */ or     $a3, $zero, $zero
/* 0780 */ lw     $t9, 0x4($t3)  # gDLL_amseq2[0]
/* 0784 */ jalr   $t9
/* 0788 */ nop
/* 078C */ lw     $gp, 0x20($sp)
/* 0790 */ sw     $zero, 0x10($sp)
/* 0794 */ lw     $a0, 0x38($sp)
/* 0798 */ lw     $t4, GOT_gDLL_amseq2($gp)
/* 079C */ addiu  $a1, $zero, 0xBA
/* 07A0 */ or     $a2, $zero, $zero
/* 07A4 */ lw     $t4, 0x0($t4)
/* 07A8 */ or     $a3, $zero, $zero
/* 07AC */ lw     $t5, 0x0($t4)
/* 07B0 */ lw     $t9, 0x4($t5)  # gDLL_amseq2[0]
/* 07B4 */ jalr   $t9
/* 07B8 */ nop
/* 07BC */ b      .L824
/* 07C0 */ lw     $gp, 0x20($sp)
.L7C4:
/* 07C4 */ lw     $t6, GOT_gDLL_amseq2($gp)
/* 07C8 */ sw     $zero, 0x10($sp)
/* 07CC */ lw     $a0, 0x38($sp)
/* 07D0 */ lw     $t6, 0x0($t6)
/* 07D4 */ addiu  $a1, $zero, 0x12
/* 07D8 */ or     $a2, $zero, $zero
/* 07DC */ lw     $t7, 0x0($t6)
/* 07E0 */ or     $a3, $zero, $zero
/* 07E4 */ lw     $t9, 0x4($t7)  # gDLL_amseq2[0]
/* 07E8 */ jalr   $t9
/* 07EC */ nop
/* 07F0 */ lw     $gp, 0x20($sp)
/* 07F4 */ sw     $zero, 0x10($sp)
/* 07F8 */ lw     $a0, 0x38($sp)
/* 07FC */ lw     $t8, GOT_gDLL_amseq2($gp)
/* 0800 */ addiu  $a1, $zero, 0xB9
/* 0804 */ or     $a2, $zero, $zero
/* 0808 */ lw     $t8, 0x0($t8)
/* 080C */ or     $a3, $zero, $zero
/* 0810 */ lw     $t0, 0x0($t8)
/* 0814 */ lw     $t9, 0x4($t0)  # gDLL_amseq2[0]
/* 0818 */ jalr   $t9
/* 081C */ nop
/* 0820 */ lw     $gp, 0x20($sp)
.L824:
/* 0824 */ b      .L890
/* 0828 */ sb     $zero, 0x2($s0)
/* 082C */ addiu  $at, $zero, 0x5
.L830:
/* 0830 */ bnel   $v0, $at, .L894
/* 0834 */ lw     $ra, 0x24($sp)
/* 0838 */ lw     $t9, GOT_mathRnd($gp)
/* 083C */ or     $a0, $zero, $zero
/* 0840 */ addiu  $a1, $zero, 0x2
/* 0844 */ jalr   $t9
/* 0848 */ nop
/* 084C */ lw     $gp, 0x20($sp)
/* 0850 */ sb     $v0, 0xD($s0)
/* 0854 */ andi   $t1, $v0, 0xFF
/* 0858 */ lw     $t3, GOT_data($gp)
/* 085C */ lw     $t9, GOT_timerStart($gp)
/* 0860 */ sll    $t2, $t1, 2
/* 0864 */ addu   $t2, $t2, $t1
/* 0868 */ addiu  $t3, $t3, %lo(data_158)
/* 086C */ addu   $t4, $t2, $t3
/* 0870 */ lbu    $a1, 0x4($t4)
/* 0874 */ jalr   $t9
/* 0878 */ addiu  $a0, $zero, 0x1D
/* 087C */ lw     $gp, 0x20($sp)
/* 0880 */ lw     $t9, GOT_timerPlaySound($gp)
/* 0884 */ jalr   $t9
/* 0888 */ nop
/* 088C */ lw     $gp, 0x20($sp)
.L890:
/* 0890 */ lw     $ra, 0x24($sp)
.L894:
/* 0894 */ lw     $s0, 0x1C($sp)
/* 0898 */ addiu  $sp, $sp, 0x38
/* 089C */ jr     $ra
/* 08A0 */ nop

# Returns the state set by setState.
# export 8
glabel SC_levelcontrol_getState
/* 08A4 */ lw     $v1, 0xB8($a0)
/* 08A8 */ lbu    $v0, 0x2($v1)
/* 08AC */ jr     $ra
/* 08B0 */ nop

# On entering the map: moves the act on by bits and spirits, sets sky and music.
glabel SC_levelcontrol_enterMap
/* 08B4 */ lui    $gp, 0x0
/* 08B8 */ ori    $gp, $gp, 0x0
/* 08BC */ nop
/* 08C0 */ addiu  $sp, $sp, -0x30
/* 08C4 */ sw     $ra, 0x24($sp)
/* 08C8 */ sw     $gp, 0x20($sp)
/* 08CC */ sw     $a0, 0x30($sp)
/* 08D0 */ lw     $t6, 0x30($sp)
/* 08D4 */ lw     $t8, GOT_gDLL_gameplay($gp)
/* 08D8 */ addiu  $a0, $zero, 0xE
/* 08DC */ lw     $t7, 0xB8($t6)
/* 08E0 */ lw     $t8, 0x0($t8)
/* 08E4 */ sw     $t7, 0x2C($sp)
/* 08E8 */ lw     $t9, 0x0($t8)
/* 08EC */ lw     $t9, 0x40($t9)  # gDLL_gameplay[15]
/* 08F0 */ jalr   $t9
/* 08F4 */ nop
/* 08F8 */ lw     $gp, 0x20($sp)
/* 08FC */ sw     $v0, 0x28($sp)
/* 0900 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0904 */ jalr   $t9
/* 0908 */ nop
/* 090C */ lw     $v1, 0x28($sp)
/* 0910 */ lw     $gp, 0x20($sp)
/* 0914 */ or     $a0, $v0, $zero
/* 0918 */ slti   $at, $v1, 0x3
/* 091C */ beqz   $at, .L964
/* 0920 */ addiu  $t2, $v1, -0x3
/* 0924 */ lw     $t9, GOT_bitTableGet($gp)
/* 0928 */ addiu  $a0, $zero, 0x2C5
/* 092C */ jalr   $t9
/* 0930 */ nop
/* 0934 */ beqz   $v0, .LAD8
/* 0938 */ lw     $gp, 0x20($sp)
/* 093C */ lw     $t0, GOT_gDLL_gameplay($gp)
/* 0940 */ addiu  $a0, $zero, 0xE
/* 0944 */ addiu  $a1, $zero, 0x3
/* 0948 */ lw     $t0, 0x0($t0)
/* 094C */ lw     $t1, 0x0($t0)
/* 0950 */ lw     $t9, 0x44($t1)  # gDLL_gameplay[16]
/* 0954 */ jalr   $t9
/* 0958 */ nop
/* 095C */ b      .LAD8
/* 0960 */ lw     $gp, 0x20($sp)
.L964:
/* 0964 */ sltiu  $at, $t2, 0x7
/* 0968 */ beqz   $at, .LAD8
/* 096C */ nop
/* 0970 */ lw     $at, GOT_ro($gp)
/* 0974 */ sll    $t2, $t2, 2
/* 0978 */ addu   $at, $at, $t2
/* 097C */ lw     $t2, %lo(jtbl_0)($at)
/* 0980 */ addu   $t2, $t2, $gp
/* 0984 */ jr     $t2
/* 0988 */ nop
.L98C:
/* 098C */ lw     $t3, 0x68($a0)
/* 0990 */ addiu  $a1, $zero, 0x1
/* 0994 */ lw     $t4, 0x0($t3)
/* 0998 */ lw     $t9, 0x9C($t4)
/* 099C */ jalr   $t9
/* 09A0 */ nop
/* 09A4 */ beqz   $v0, .LAD8
/* 09A8 */ lw     $gp, 0x20($sp)
/* 09AC */ lw     $t5, GOT_gDLL_gameplay($gp)
/* 09B0 */ addiu  $a0, $zero, 0xE
/* 09B4 */ addiu  $a1, $zero, 0x8
/* 09B8 */ lw     $t5, 0x0($t5)
/* 09BC */ lw     $t6, 0x0($t5)
/* 09C0 */ lw     $t9, 0x44($t6)  # gDLL_gameplay[16]
/* 09C4 */ jalr   $t9
/* 09C8 */ nop
/* 09CC */ b      .LAD8
/* 09D0 */ lw     $gp, 0x20($sp)
.L9D4:
/* 09D4 */ lw     $t9, GOT_bitTableGet($gp)
/* 09D8 */ addiu  $a0, $zero, 0x316
/* 09DC */ jalr   $t9
/* 09E0 */ nop
/* 09E4 */ beqz   $v0, .LAD8
/* 09E8 */ lw     $gp, 0x20($sp)
/* 09EC */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 09F0 */ addiu  $a0, $zero, 0xE
/* 09F4 */ addiu  $a1, $zero, 0x9
/* 09F8 */ lw     $t7, 0x0($t7)
/* 09FC */ lw     $t8, 0x0($t7)
/* 0A00 */ lw     $t9, 0x44($t8)  # gDLL_gameplay[16]
/* 0A04 */ jalr   $t9
/* 0A08 */ nop
/* 0A0C */ b      .LAD8
/* 0A10 */ lw     $gp, 0x20($sp)
.LA14:
/* 0A14 */ lw     $t9, GOT_bitTableGet($gp)
/* 0A18 */ addiu  $a0, $zero, 0x4B8
/* 0A1C */ jalr   $t9
/* 0A20 */ nop
/* 0A24 */ beqz   $v0, .LAD8
/* 0A28 */ lw     $gp, 0x20($sp)
/* 0A2C */ lw     $t0, GOT_gDLL_gameplay($gp)
/* 0A30 */ addiu  $a0, $zero, 0xE
/* 0A34 */ addiu  $a1, $zero, 0x5
/* 0A38 */ lw     $t0, 0x0($t0)
/* 0A3C */ lw     $t1, 0x0($t0)
/* 0A40 */ lw     $t9, 0x44($t1)  # gDLL_gameplay[16]
/* 0A44 */ jalr   $t9
/* 0A48 */ nop
/* 0A4C */ b      .LAD8
/* 0A50 */ lw     $gp, 0x20($sp)
.LA54:
/* 0A54 */ lw     $t9, GOT_bitTableGet($gp)
/* 0A58 */ addiu  $a0, $zero, 0x317
/* 0A5C */ jalr   $t9
/* 0A60 */ nop
/* 0A64 */ beqz   $v0, .LAD8
/* 0A68 */ lw     $gp, 0x20($sp)
/* 0A6C */ lw     $t2, GOT_gDLL_gameplay($gp)
/* 0A70 */ addiu  $a0, $zero, 0xE
/* 0A74 */ addiu  $a1, $zero, 0x6
/* 0A78 */ lw     $t2, 0x0($t2)
/* 0A7C */ lw     $t3, 0x0($t2)
/* 0A80 */ lw     $t9, 0x44($t3)  # gDLL_gameplay[16]
/* 0A84 */ jalr   $t9
/* 0A88 */ nop
/* 0A8C */ b      .LAD8
/* 0A90 */ lw     $gp, 0x20($sp)
.LA94:
/* 0A94 */ lw     $t4, 0x68($a0)
/* 0A98 */ addiu  $a1, $zero, 0x80
/* 0A9C */ lw     $t5, 0x0($t4)
/* 0AA0 */ lw     $t9, 0x9C($t5)
/* 0AA4 */ jalr   $t9
/* 0AA8 */ nop
/* 0AAC */ beqz   $v0, .LAD8
/* 0AB0 */ lw     $gp, 0x20($sp)
/* 0AB4 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 0AB8 */ addiu  $a0, $zero, 0xE
/* 0ABC */ addiu  $a1, $zero, 0x7
/* 0AC0 */ lw     $t6, 0x0($t6)
/* 0AC4 */ lw     $t7, 0x0($t6)
/* 0AC8 */ lw     $t9, 0x44($t7)  # gDLL_gameplay[16]
/* 0ACC */ jalr   $t9
/* 0AD0 */ nop
/* 0AD4 */ lw     $gp, 0x20($sp)
.LAD8:
/* 0AD8 */ lw     $t0, GOT_gDLL_gameplay($gp)
/* 0ADC */ lw     $t8, 0x30($sp)
/* 0AE0 */ lw     $t0, 0x0($t0)
/* 0AE4 */ lb     $a0, 0xAC($t8)
/* 0AE8 */ lw     $t1, 0x0($t0)
/* 0AEC */ lw     $t9, 0x40($t1)  # gDLL_gameplay[15]
/* 0AF0 */ jalr   $t9
/* 0AF4 */ nop
/* 0AF8 */ lw     $gp, 0x20($sp)
/* 0AFC */ lw     $a0, 0x30($sp)
/* 0B00 */ addiu  $a1, $zero, 0x1
/* 0B04 */ lw     $t9, GOT_text($gp)
/* 0B08 */ sw     $v0, 0x28($sp)
/* 0B0C */ addiu  $t9, $t9, %lo(SC_levelcontrol_updateSky)
/* 0B10 */ jalr   $t9
/* 0B14 */ nop
/* 0B18 */ lw     $v1, 0x28($sp)
/* 0B1C */ addiu  $at, $zero, 0x1
/* 0B20 */ lw     $gp, 0x20($sp)
/* 0B24 */ beq    $v1, $at, .LB3C
/* 0B28 */ addiu  $at, $zero, 0x6
/* 0B2C */ beq    $v1, $at, .LB7C
/* 0B30 */ nop
/* 0B34 */ b      .LBB0
/* 0B38 */ lw     $ra, 0x24($sp)
.LB3C:
/* 0B3C */ lw     $t2, GOT_gDLL_amseq2($gp)
/* 0B40 */ sw     $zero, 0x10($sp)
/* 0B44 */ lw     $a0, 0x30($sp)
/* 0B48 */ lw     $t2, 0x0($t2)
/* 0B4C */ addiu  $a1, $zero, 0xCB
/* 0B50 */ or     $a2, $zero, $zero
/* 0B54 */ lw     $t3, 0x0($t2)
/* 0B58 */ or     $a3, $zero, $zero
/* 0B5C */ lw     $t9, 0x4($t3)  # gDLL_amseq2[0]
/* 0B60 */ jalr   $t9
/* 0B64 */ nop
/* 0B68 */ lw     $t5, 0x2C($sp)
/* 0B6C */ lw     $gp, 0x20($sp)
/* 0B70 */ addiu  $t4, $zero, 0x7
/* 0B74 */ b      .LBAC
/* 0B78 */ sb     $t4, 0x2($t5)
.LB7C:
/* 0B7C */ lw     $t9, GOT_bitTableSet($gp)
/* 0B80 */ addiu  $a0, $zero, 0x2C8
/* 0B84 */ or     $a1, $zero, $zero
/* 0B88 */ jalr   $t9
/* 0B8C */ nop
/* 0B90 */ lw     $gp, 0x20($sp)
/* 0B94 */ addiu  $a0, $zero, 0x2C9
/* 0B98 */ or     $a1, $zero, $zero
/* 0B9C */ lw     $t9, GOT_bitTableSet($gp)
/* 0BA0 */ jalr   $t9
/* 0BA4 */ nop
/* 0BA8 */ lw     $gp, 0x20($sp)
.LBAC:
/* 0BAC */ lw     $ra, 0x24($sp)
.LBB0:
/* 0BB0 */ addiu  $sp, $sp, 0x30
/* 0BB4 */ jr     $ra
/* 0BB8 */ nop

# Day or night music and light; one of 28 sets of sky effects, a new one each day.
glabel SC_levelcontrol_updateSky
/* 0BBC */ lui    $gp, 0x0
/* 0BC0 */ ori    $gp, $gp, 0x0
/* 0BC4 */ nop
/* 0BC8 */ addiu  $sp, $sp, -0x48
/* 0BCC */ sw     $s1, 0x24($sp)
/* 0BD0 */ or     $s1, $a0, $zero
/* 0BD4 */ sw     $ra, 0x2C($sp)
/* 0BD8 */ sw     $gp, 0x28($sp)
/* 0BDC */ sw     $s0, 0x20($sp)
/* 0BE0 */ sw     $a1, 0x4C($sp)
/* 0BE4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0BE8 */ lw     $s0, 0xB8($s1)
/* 0BEC */ jalr   $t9
/* 0BF0 */ nop
/* 0BF4 */ lw     $gp, 0x28($sp)
/* 0BF8 */ sw     $v0, 0x38($sp)
/* 0BFC */ addiu  $a0, $sp, 0x40
/* 0C00 */ lw     $t6, GOT_gDLL_newday($gp)
/* 0C04 */ lw     $t6, 0x0($t6)
/* 0C08 */ lw     $t7, 0x0($t6)
/* 0C0C */ lw     $t9, 0x24($t7)  # gDLL_newday[8]
/* 0C10 */ jalr   $t9
/* 0C14 */ nop
/* 0C18 */ lbu    $t8, 0x4F($sp)
/* 0C1C */ lw     $gp, 0x28($sp)
/* 0C20 */ sb     $v0, 0x3F($sp)
/* 0C24 */ beqz   $t8, .LEB4
/* 0C28 */ or     $a0, $s1, $zero
/* 0C2C */ lbu    $v0, 0xC($s0)
/* 0C30 */ or     $a3, $zero, $zero
/* 0C34 */ slti   $at, $v0, 0x1C
/* 0C38 */ bnez   $at, .LC48
/* 0C3C */ nop
/* 0C40 */ sb     $zero, 0xC($s0)
/* 0C44 */ andi   $v0, $zero, 0xFF
.LC48:
/* 0C48 */ lw     $t1, GOT_data($gp)
/* 0C4C */ lw     $t9, GOT_envFxActionStart($gp)
/* 0C50 */ sll    $t0, $v0, 1
/* 0C54 */ addiu  $t1, $t1, %lo(data_40)
/* 0C58 */ addu   $t2, $t0, $t1
/* 0C5C */ lhu    $a2, 0x0($t2)
/* 0C60 */ jalr   $t9
/* 0C64 */ lw     $a1, 0x38($sp)
/* 0C68 */ lw     $gp, 0x28($sp)
/* 0C6C */ lbu    $t3, 0xC($s0)
/* 0C70 */ or     $a0, $s1, $zero
/* 0C74 */ lw     $t5, GOT_data($gp)
/* 0C78 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0C7C */ sll    $t4, $t3, 1
/* 0C80 */ addiu  $t5, $t5, %lo(data_8)
/* 0C84 */ addu   $t6, $t4, $t5
/* 0C88 */ lhu    $a2, 0x0($t6)
/* 0C8C */ lw     $a1, 0x38($sp)
/* 0C90 */ jalr   $t9
/* 0C94 */ or     $a3, $zero, $zero
/* 0C98 */ lw     $gp, 0x28($sp)
/* 0C9C */ lbu    $t7, 0xC($s0)
/* 0CA0 */ or     $a0, $s1, $zero
/* 0CA4 */ lw     $t8, GOT_data($gp)
/* 0CA8 */ sll    $t9, $t7, 1
/* 0CAC */ lw     $a1, 0x38($sp)
/* 0CB0 */ addiu  $t8, $t8, %lo(data_78)
/* 0CB4 */ addu   $t0, $t9, $t8
/* 0CB8 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0CBC */ lhu    $a2, 0x0($t0)
/* 0CC0 */ or     $a3, $zero, $zero
/* 0CC4 */ jalr   $t9
/* 0CC8 */ nop
/* 0CCC */ lw     $gp, 0x28($sp)
/* 0CD0 */ lbu    $v1, 0xC($s0)
/* 0CD4 */ lw     $t2, GOT_data($gp)
/* 0CD8 */ sll    $t1, $v1, 1
/* 0CDC */ or     $v1, $t1, $zero
/* 0CE0 */ addiu  $t2, $t2, %lo(data_B0)
/* 0CE4 */ addu   $t3, $t1, $t2
/* 0CE8 */ lhu    $a2, 0x0($t3)
/* 0CEC */ beqz   $a2, .LD18
/* 0CF0 */ nop
/* 0CF4 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0CF8 */ or     $a0, $s1, $zero
/* 0CFC */ lw     $a1, 0x38($sp)
/* 0D00 */ jalr   $t9
/* 0D04 */ or     $a3, $zero, $zero
/* 0D08 */ lbu    $v1, 0xC($s0)
/* 0D0C */ lw     $gp, 0x28($sp)
/* 0D10 */ sll    $t4, $v1, 1
/* 0D14 */ or     $v1, $t4, $zero
.LD18:
/* 0D18 */ lw     $t5, GOT_data($gp)
/* 0D1C */ lw     $t9, GOT_envLightFxStart($gp)
/* 0D20 */ or     $a0, $s1, $zero
/* 0D24 */ addiu  $t5, $t5, %lo(data_E8)
/* 0D28 */ addu   $t6, $v1, $t5
/* 0D2C */ lhu    $a2, 0x0($t6)
/* 0D30 */ sw     $zero, 0x14($sp)
/* 0D34 */ sw     $zero, 0x10($sp)
/* 0D38 */ lw     $a1, 0x38($sp)
/* 0D3C */ jalr   $t9
/* 0D40 */ or     $a3, $zero, $zero
/* 0D44 */ lw     $gp, 0x28($sp)
/* 0D48 */ lbu    $t7, 0xC($s0)
/* 0D4C */ or     $a0, $s1, $zero
/* 0D50 */ lw     $t8, GOT_data($gp)
/* 0D54 */ sll    $t9, $t7, 1
/* 0D58 */ lw     $a1, 0x38($sp)
/* 0D5C */ addiu  $t8, $t8, %lo(data_120)
/* 0D60 */ addu   $t0, $t9, $t8
/* 0D64 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0D68 */ lhu    $a2, 0x0($t0)
/* 0D6C */ sw     $zero, 0x14($sp)
/* 0D70 */ sw     $zero, 0x10($sp)
/* 0D74 */ jalr   $t9
/* 0D78 */ or     $a3, $zero, $zero
/* 0D7C */ lbu    $t1, 0x3F($sp)
/* 0D80 */ lw     $gp, 0x28($sp)
/* 0D84 */ beqz   $t1, .LE14
/* 0D88 */ nop
/* 0D8C */ lw     $t2, GOT_gDLL_amseq2($gp)
/* 0D90 */ sw     $zero, 0x10($sp)
/* 0D94 */ or     $a0, $s1, $zero
/* 0D98 */ lw     $t2, 0x0($t2)
/* 0D9C */ addiu  $a1, $zero, 0xEC
/* 0DA0 */ or     $a2, $zero, $zero
/* 0DA4 */ lw     $t3, 0x0($t2)
/* 0DA8 */ or     $a3, $zero, $zero
/* 0DAC */ lw     $t9, 0x4($t3)  # gDLL_amseq2[0]
/* 0DB0 */ jalr   $t9
/* 0DB4 */ nop
/* 0DB8 */ lw     $gp, 0x28($sp)
/* 0DBC */ sw     $zero, 0x10($sp)
/* 0DC0 */ or     $a0, $s1, $zero
/* 0DC4 */ lw     $t4, GOT_gDLL_amseq2($gp)
/* 0DC8 */ addiu  $a1, $zero, 0xBA
/* 0DCC */ or     $a2, $zero, $zero
/* 0DD0 */ lw     $t4, 0x0($t4)
/* 0DD4 */ or     $a3, $zero, $zero
/* 0DD8 */ lw     $t5, 0x0($t4)
/* 0DDC */ lw     $t9, 0x4($t5)  # gDLL_amseq2[0]
/* 0DE0 */ jalr   $t9
/* 0DE4 */ nop
/* 0DE8 */ lw     $gp, 0x28($sp)
/* 0DEC */ or     $a0, $s1, $zero
/* 0DF0 */ lw     $a1, 0x38($sp)
/* 0DF4 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0DF8 */ addiu  $a2, $zero, 0x1E3
/* 0DFC */ or     $a3, $zero, $zero
/* 0E00 */ sw     $zero, 0x10($sp)
/* 0E04 */ jalr   $t9
/* 0E08 */ sw     $zero, 0x14($sp)
/* 0E0C */ b      .LE98
/* 0E10 */ lw     $gp, 0x28($sp)
.LE14:
/* 0E14 */ lw     $t6, GOT_gDLL_amseq2($gp)
/* 0E18 */ sw     $zero, 0x10($sp)
/* 0E1C */ or     $a0, $s1, $zero
/* 0E20 */ lw     $t6, 0x0($t6)
/* 0E24 */ addiu  $a1, $zero, 0x12
/* 0E28 */ or     $a2, $zero, $zero
/* 0E2C */ lw     $t7, 0x0($t6)
/* 0E30 */ or     $a3, $zero, $zero
/* 0E34 */ lw     $t9, 0x4($t7)  # gDLL_amseq2[0]
/* 0E38 */ jalr   $t9
/* 0E3C */ nop
/* 0E40 */ lw     $gp, 0x28($sp)
/* 0E44 */ sw     $zero, 0x10($sp)
/* 0E48 */ or     $a0, $s1, $zero
/* 0E4C */ lw     $t8, GOT_gDLL_amseq2($gp)
/* 0E50 */ addiu  $a1, $zero, 0xB9
/* 0E54 */ or     $a2, $zero, $zero
/* 0E58 */ lw     $t8, 0x0($t8)
/* 0E5C */ or     $a3, $zero, $zero
/* 0E60 */ lw     $t0, 0x0($t8)
/* 0E64 */ lw     $t9, 0x4($t0)  # gDLL_amseq2[0]
/* 0E68 */ jalr   $t9
/* 0E6C */ nop
/* 0E70 */ lw     $gp, 0x28($sp)
/* 0E74 */ or     $a0, $s1, $zero
/* 0E78 */ lw     $a1, 0x38($sp)
/* 0E7C */ lw     $t9, GOT_envLightFxStart($gp)
/* 0E80 */ addiu  $a2, $zero, 0x1E4
/* 0E84 */ or     $a3, $zero, $zero
/* 0E88 */ sw     $zero, 0x10($sp)
/* 0E8C */ jalr   $t9
/* 0E90 */ sw     $zero, 0x14($sp)
/* 0E94 */ lw     $gp, 0x28($sp)
.LE98:
/* 0E98 */ lw     $t9, GOT_bitTableSet($gp)
/* 0E9C */ addiu  $a0, $zero, 0x2BA
/* 0EA0 */ lbu    $a1, 0xC($s0)
/* 0EA4 */ jalr   $t9
/* 0EA8 */ nop
/* 0EAC */ b      .L11E8
/* 0EB0 */ lw     $gp, 0x28($sp)
.LEB4:
/* 0EB4 */ lbu    $t1, 0x0($s0)
/* 0EB8 */ andi   $v1, $v0, 0xFF
/* 0EBC */ addiu  $t2, $zero, 0x3C
/* 0EC0 */ beql   $t1, $v1, .LED0
/* 0EC4 */ lbu    $v0, 0x3($s0)
/* 0EC8 */ sb     $t2, 0x3($s0)
/* 0ECC */ lbu    $v0, 0x3($s0)
.LED0:
/* 0ED0 */ blez   $v0, .L11E0
/* 0ED4 */ addiu  $t3, $v0, -0x1
/* 0ED8 */ bnez   $v1, .L10A0
/* 0EDC */ sb     $t3, 0x3($s0)
/* 0EE0 */ andi   $v1, $t3, 0xFF
/* 0EE4 */ addiu  $at, $zero, 0x3B
/* 0EE8 */ bne    $v1, $at, .LF54
/* 0EEC */ or     $a0, $s1, $zero
/* 0EF0 */ lbu    $t4, 0xC($s0)
/* 0EF4 */ or     $a3, $zero, $zero
/* 0EF8 */ addiu  $t5, $t4, 0x1
/* 0EFC */ andi   $v0, $t5, 0xFF
/* 0F00 */ slti   $at, $v0, 0x1C
/* 0F04 */ bnez   $at, .LF14
/* 0F08 */ sb     $t5, 0xC($s0)
/* 0F0C */ sb     $zero, 0xC($s0)
/* 0F10 */ andi   $v0, $zero, 0xFF
.LF14:
/* 0F14 */ lw     $t7, GOT_data($gp)
/* 0F18 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0F1C */ sll    $t6, $v0, 1
/* 0F20 */ addiu  $t7, $t7, %lo(data_40)
/* 0F24 */ addu   $t8, $t6, $t7
/* 0F28 */ lhu    $a2, 0x0($t8)
/* 0F2C */ jalr   $t9
/* 0F30 */ lw     $a1, 0x38($sp)
/* 0F34 */ lw     $gp, 0x28($sp)
/* 0F38 */ addiu  $a0, $zero, 0x2BA
/* 0F3C */ lbu    $a1, 0xC($s0)
/* 0F40 */ lw     $t9, GOT_bitTableSet($gp)
/* 0F44 */ jalr   $t9
/* 0F48 */ nop
/* 0F4C */ lw     $gp, 0x28($sp)
/* 0F50 */ lbu    $v1, 0x3($s0)
.LF54:
/* 0F54 */ addiu  $at, $zero, 0x31
/* 0F58 */ bnel   $v1, $at, .LFA0
/* 0F5C */ addiu  $at, $zero, 0x27
/* 0F60 */ lbu    $t0, 0xC($s0)
/* 0F64 */ lw     $t1, GOT_data($gp)
/* 0F68 */ sll    $t9, $t0, 1
/* 0F6C */ addiu  $t1, $t1, %lo(data_B0)
/* 0F70 */ addu   $t2, $t9, $t1
/* 0F74 */ lhu    $a2, 0x0($t2)
/* 0F78 */ beql   $a2, $zero, .LFA0
/* 0F7C */ addiu  $at, $zero, 0x27
/* 0F80 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0F84 */ or     $a0, $s1, $zero
/* 0F88 */ lw     $a1, 0x38($sp)
/* 0F8C */ jalr   $t9
/* 0F90 */ or     $a3, $zero, $zero
/* 0F94 */ lw     $gp, 0x28($sp)
/* 0F98 */ lbu    $v1, 0x3($s0)
/* 0F9C */ addiu  $at, $zero, 0x27
.LFA0:
/* 0FA0 */ bne    $v1, $at, .LFD8
/* 0FA4 */ or     $a0, $s1, $zero
/* 0FA8 */ lbu    $t3, 0xC($s0)
/* 0FAC */ lw     $t5, GOT_data($gp)
/* 0FB0 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0FB4 */ sll    $t4, $t3, 1
/* 0FB8 */ addiu  $t5, $t5, %lo(data_8)
/* 0FBC */ addu   $t6, $t4, $t5
/* 0FC0 */ lhu    $a2, 0x0($t6)
/* 0FC4 */ lw     $a1, 0x38($sp)
/* 0FC8 */ jalr   $t9
/* 0FCC */ or     $a3, $zero, $zero
/* 0FD0 */ lw     $gp, 0x28($sp)
/* 0FD4 */ lbu    $v1, 0x3($s0)
.LFD8:
/* 0FD8 */ addiu  $at, $zero, 0x1D
/* 0FDC */ bnel   $v1, $at, .L1020
/* 0FE0 */ addiu  $at, $zero, 0x13
/* 0FE4 */ lbu    $t7, 0xC($s0)
/* 0FE8 */ lw     $t0, GOT_data($gp)
/* 0FEC */ or     $a0, $s1, $zero
/* 0FF0 */ sll    $t8, $t7, 1
/* 0FF4 */ addiu  $t0, $t0, %lo(data_78)
/* 0FF8 */ addu   $t9, $t8, $t0
/* 0FFC */ lhu    $a2, 0x0($t9)
/* 1000 */ lw     $t9, GOT_envFxActionStart($gp)
/* 1004 */ lw     $a1, 0x38($sp)
/* 1008 */ or     $a3, $zero, $zero
/* 100C */ jalr   $t9
/* 1010 */ nop
/* 1014 */ lw     $gp, 0x28($sp)
/* 1018 */ lbu    $v1, 0x3($s0)
/* 101C */ addiu  $at, $zero, 0x13
.L1020:
/* 1020 */ bne    $v1, $at, .L1060
/* 1024 */ or     $a0, $s1, $zero
/* 1028 */ lbu    $t1, 0xC($s0)
/* 102C */ lw     $t3, GOT_data($gp)
/* 1030 */ lw     $t9, GOT_envLightFxStart($gp)
/* 1034 */ sll    $t2, $t1, 1
/* 1038 */ addiu  $t3, $t3, %lo(data_E8)
/* 103C */ addu   $t4, $t2, $t3
/* 1040 */ lhu    $a2, 0x0($t4)
/* 1044 */ sw     $zero, 0x14($sp)
/* 1048 */ sw     $zero, 0x10($sp)
/* 104C */ lw     $a1, 0x38($sp)
/* 1050 */ jalr   $t9
/* 1054 */ or     $a3, $zero, $zero
/* 1058 */ lw     $gp, 0x28($sp)
/* 105C */ lbu    $v1, 0x3($s0)
.L1060:
/* 1060 */ addiu  $at, $zero, 0x9
/* 1064 */ bne    $v1, $at, .L10A0
/* 1068 */ or     $a0, $s1, $zero
/* 106C */ lbu    $t5, 0xC($s0)
/* 1070 */ lw     $t7, GOT_data($gp)
/* 1074 */ lw     $t9, GOT_envLightFxStart($gp)
/* 1078 */ sll    $t6, $t5, 1
/* 107C */ addiu  $t7, $t7, %lo(data_120)
/* 1080 */ addu   $t8, $t6, $t7
/* 1084 */ lhu    $a2, 0x0($t8)
/* 1088 */ sw     $zero, 0x14($sp)
/* 108C */ sw     $zero, 0x10($sp)
/* 1090 */ lw     $a1, 0x38($sp)
/* 1094 */ jalr   $t9
/* 1098 */ or     $a3, $zero, $zero
/* 109C */ lw     $gp, 0x28($sp)
.L10A0:
/* 10A0 */ lbu    $t0, 0x3($s0)
/* 10A4 */ bgtzl  $t0, .L11E4
/* 10A8 */ lbu    $t2, 0x3F($sp)
/* 10AC */ lbu    $t9, 0x3F($sp)
/* 10B0 */ beql   $t9, $zero, .L1150
/* 10B4 */ lbu    $t6, 0x2($s0)
/* 10B8 */ lbu    $t1, 0x2($s0)
/* 10BC */ bnez   $t1, .L1124
/* 10C0 */ nop
/* 10C4 */ lw     $t2, GOT_gDLL_amseq2($gp)
/* 10C8 */ sw     $zero, 0x10($sp)
/* 10CC */ or     $a0, $s1, $zero
/* 10D0 */ lw     $t2, 0x0($t2)
/* 10D4 */ addiu  $a1, $zero, 0xEC
/* 10D8 */ or     $a2, $zero, $zero
/* 10DC */ lw     $t3, 0x0($t2)
/* 10E0 */ or     $a3, $zero, $zero
/* 10E4 */ lw     $t9, 0x4($t3)  # gDLL_amseq2[0]
/* 10E8 */ jalr   $t9
/* 10EC */ nop
/* 10F0 */ lw     $gp, 0x28($sp)
/* 10F4 */ sw     $zero, 0x10($sp)
/* 10F8 */ or     $a0, $s1, $zero
/* 10FC */ lw     $t4, GOT_gDLL_amseq2($gp)
/* 1100 */ addiu  $a1, $zero, 0xBA
/* 1104 */ or     $a2, $zero, $zero
/* 1108 */ lw     $t4, 0x0($t4)
/* 110C */ or     $a3, $zero, $zero
/* 1110 */ lw     $t5, 0x0($t4)
/* 1114 */ lw     $t9, 0x4($t5)  # gDLL_amseq2[0]
/* 1118 */ jalr   $t9
/* 111C */ nop
/* 1120 */ lw     $gp, 0x28($sp)
.L1124:
/* 1124 */ lw     $t9, GOT_envLightFxStart($gp)
/* 1128 */ or     $a0, $s1, $zero
/* 112C */ lw     $a1, 0x38($sp)
/* 1130 */ addiu  $a2, $zero, 0x1E3
/* 1134 */ or     $a3, $zero, $zero
/* 1138 */ sw     $zero, 0x10($sp)
/* 113C */ jalr   $t9
/* 1140 */ sw     $zero, 0x14($sp)
/* 1144 */ b      .L11DC
/* 1148 */ lw     $gp, 0x28($sp)
/* 114C */ lbu    $t6, 0x2($s0)
.L1150:
/* 1150 */ bnez   $t6, .L11B8
/* 1154 */ nop
/* 1158 */ lw     $t7, GOT_gDLL_amseq2($gp)
/* 115C */ sw     $zero, 0x10($sp)
/* 1160 */ or     $a0, $s1, $zero
/* 1164 */ lw     $t7, 0x0($t7)
/* 1168 */ addiu  $a1, $zero, 0x12
/* 116C */ or     $a2, $zero, $zero
/* 1170 */ lw     $t8, 0x0($t7)
/* 1174 */ or     $a3, $zero, $zero
/* 1178 */ lw     $t9, 0x4($t8)  # gDLL_amseq2[0]
/* 117C */ jalr   $t9
/* 1180 */ nop
/* 1184 */ lw     $gp, 0x28($sp)
/* 1188 */ sw     $zero, 0x10($sp)
/* 118C */ or     $a0, $s1, $zero
/* 1190 */ lw     $t0, GOT_gDLL_amseq2($gp)
/* 1194 */ addiu  $a1, $zero, 0xB9
/* 1198 */ or     $a2, $zero, $zero
/* 119C */ lw     $t0, 0x0($t0)
/* 11A0 */ or     $a3, $zero, $zero
/* 11A4 */ lw     $t1, 0x0($t0)
/* 11A8 */ lw     $t9, 0x4($t1)  # gDLL_amseq2[0]
/* 11AC */ jalr   $t9
/* 11B0 */ nop
/* 11B4 */ lw     $gp, 0x28($sp)
.L11B8:
/* 11B8 */ lw     $t9, GOT_envLightFxStart($gp)
/* 11BC */ or     $a0, $s1, $zero
/* 11C0 */ lw     $a1, 0x38($sp)
/* 11C4 */ addiu  $a2, $zero, 0x1E4
/* 11C8 */ or     $a3, $zero, $zero
/* 11CC */ sw     $zero, 0x10($sp)
/* 11D0 */ jalr   $t9
/* 11D4 */ sw     $zero, 0x14($sp)
/* 11D8 */ lw     $gp, 0x28($sp)
.L11DC:
/* 11DC */ sb     $zero, 0x3($s0)
.L11E0:
/* 11E0 */ lbu    $t2, 0x3F($sp)
.L11E4:
/* 11E4 */ sb     $t2, 0x0($s0)
.L11E8:
/* 11E8 */ lw     $ra, 0x2C($sp)
/* 11EC */ lw     $s0, 0x20($sp)
/* 11F0 */ lw     $s1, 0x24($sp)
/* 11F4 */ jr     $ra
/* 11F8 */ addiu  $sp, $sp, 0x48

# Bit 0x2B5 set for the first time: warp 0x50.
glabel SC_levelcontrol_checkWarp
/* 11FC */ lui    $gp, 0x0
/* 1200 */ ori    $gp, $gp, 0x0
/* 1204 */ nop
/* 1208 */ addiu  $sp, $sp, -0x20
/* 120C */ sw     $ra, 0x1C($sp)
/* 1210 */ sw     $gp, 0x18($sp)
/* 1214 */ sw     $a0, 0x20($sp)
/* 1218 */ lw     $t9, GOT_bitTableGet($gp)
/* 121C */ addiu  $a0, $zero, 0x4D0
/* 1220 */ jalr   $t9
/* 1224 */ nop
/* 1228 */ bnez   $v0, .L12C8
/* 122C */ lw     $gp, 0x18($sp)
/* 1230 */ lw     $t9, GOT_bitTableGet($gp)
/* 1234 */ addiu  $a0, $zero, 0x2B5
/* 1238 */ jalr   $t9
/* 123C */ nop
/* 1240 */ beqz   $v0, .L12C8
/* 1244 */ lw     $gp, 0x18($sp)
/* 1248 */ lw     $t9, GOT_bitTableSet($gp)
/* 124C */ addiu  $a0, $zero, 0x4D0
/* 1250 */ addiu  $a1, $zero, 0x1
/* 1254 */ jalr   $t9
/* 1258 */ nop
/* 125C */ lw     $gp, 0x18($sp)
/* 1260 */ addiu  $a0, $zero, 0xE
/* 1264 */ addiu  $a1, $zero, 0x2
/* 1268 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 126C */ addiu  $a2, $zero, 0x1
/* 1270 */ lw     $t6, 0x0($t6)
/* 1274 */ lw     $t7, 0x0($t6)
/* 1278 */ lw     $t9, 0x50($t7)  # gDLL_gameplay[19]
/* 127C */ jalr   $t9
/* 1280 */ nop
/* 1284 */ lw     $gp, 0x18($sp)
/* 1288 */ addiu  $a0, $zero, 0x50
/* 128C */ or     $a1, $zero, $zero
/* 1290 */ lw     $t9, GOT_mapWarp($gp)
/* 1294 */ jalr   $t9
/* 1298 */ nop
/* 129C */ lw     $gp, 0x18($sp)
/* 12A0 */ addiu  $a0, $zero, 0xE
/* 12A4 */ addiu  $a1, $zero, 0x1
/* 12A8 */ lw     $t8, GOT_gDLL_gameplay($gp)
/* 12AC */ or     $a2, $zero, $zero
/* 12B0 */ lw     $t8, 0x0($t8)
/* 12B4 */ lw     $t0, 0x0($t8)
/* 12B8 */ lw     $t9, 0x50($t0)  # gDLL_gameplay[19]
/* 12BC */ jalr   $t9
/* 12C0 */ nop
/* 12C4 */ lw     $gp, 0x18($sp)
.L12C8:
/* 12C8 */ lw     $ra, 0x1C($sp)
/* 12CC */ addiu  $sp, $sp, 0x20
/* 12D0 */ jr     $ra
/* 12D4 */ nop

# Event 1 sets state 6; keeps the control function running.
glabel SC_levelcontrol_seqCallback
/* 12D8 */ lui    $gp, 0x0
/* 12DC */ ori    $gp, $gp, 0x0
/* 12E0 */ nop
/* 12E4 */ addiu  $sp, $sp, -0x30
/* 12E8 */ sw     $s3, 0x24($sp)
/* 12EC */ sw     $s1, 0x1C($sp)
/* 12F0 */ or     $s1, $a2, $zero
/* 12F4 */ or     $s3, $a0, $zero
/* 12F8 */ sw     $ra, 0x2C($sp)
/* 12FC */ sw     $gp, 0x28($sp)
/* 1300 */ sw     $s2, 0x20($sp)
/* 1304 */ sw     $s0, 0x18($sp)
/* 1308 */ sw     $a1, 0x34($sp)
/* 130C */ sw     $a3, 0x3C($sp)
/* 1310 */ lbu    $v1, 0x98($s1)
/* 1314 */ sb     $zero, 0x62($s1)
/* 1318 */ or     $s0, $s1, $zero
/* 131C */ blez   $v1, .L1368
/* 1320 */ addiu  $s2, $zero, 0x1
/* 1324 */ lbu    $t6, 0x8E($s0)
.L1328:
/* 1328 */ addu   $v0, $v1, $s1
/* 132C */ bne    $s2, $t6, .L1358
/* 1330 */ nop
/* 1334 */ lw     $t9, GOT_SC_levelcontrol_setState($gp)
/* 1338 */ or     $a0, $s3, $zero
/* 133C */ addiu  $a1, $zero, 0x6
/* 1340 */ jalr   $t9
/* 1344 */ nop
/* 1348 */ lbu    $v1, 0x98($s1)
/* 134C */ lw     $gp, 0x28($sp)
/* 1350 */ b      .L1358
/* 1354 */ addu   $v0, $v1, $s1
.L1358:
/* 1358 */ addiu  $s0, $s0, 0x1
/* 135C */ sltu   $at, $s0, $v0
/* 1360 */ bnel   $at, $zero, .L1328
/* 1364 */ lbu    $t6, 0x8E($s0)
.L1368:
/* 1368 */ lw     $t9, GOT_SC_levelcontrol_control($gp)
/* 136C */ or     $a0, $s3, $zero
/* 1370 */ jalr   $t9
/* 1374 */ nop
/* 1378 */ lw     $gp, 0x28($sp)
/* 137C */ or     $v0, $zero, $zero
/* 1380 */ lw     $ra, 0x2C($sp)
/* 1384 */ lw     $s0, 0x18($sp)
/* 1388 */ lw     $s1, 0x1C($sp)
/* 138C */ lw     $s2, 0x20($sp)
/* 1390 */ lw     $s3, 0x24($sp)
/* 1394 */ jr     $ra
/* 1398 */ addiu  $sp, $sp, 0x30
/* 139C */ nop

dll_rodata
jtbl_0:
    .gpword .L98C
    .gpword .LAD8
    .gpword .LA54
    .gpword .LA94
    .gpword .LAD8
    .gpword .L9D4
    .gpword .LA14
    .word 0x00000000

dll_data
data_0:
    .word 0x007D007E
    .word 0x007F0000
data_8:
    .word 0x005001B3
    .word 0x005001B3
    .word 0x01B601B9
    .word 0x01BC01BC
    .word 0x01B601B3
    .word 0x00500050
    .word 0x005001B3
    .word 0x01B901BF
    .word 0x01BF01BF
    .word 0x01B601B3
    .word 0x00500050
    .word 0x005001B3
    .word 0x01B601B3
    .word 0x00500050
data_40:
    .word 0x004F01B2
    .word 0x004F01B2
    .word 0x01B501B8
    .word 0x01BB01BB
    .word 0x01B501B2
    .word 0x004F004F
    .word 0x004F01B2
    .word 0x01B201BE
    .word 0x01BE01BE
    .word 0x01B501B2
    .word 0x004F004F
    .word 0x004F01B2
    .word 0x004F004F
    .word 0x004F004F
data_78:
    .word 0x005101B4
    .word 0x005101B4
    .word 0x01B701BA
    .word 0x01BD01BD
    .word 0x01B701B4
    .word 0x00510051
    .word 0x005101B4
    .word 0x01BA01C0
    .word 0x01C001C0
    .word 0x01B701B4
    .word 0x00510051
    .word 0x005101B4
    .word 0x01B701B4
    .word 0x00510051
data_B0:
    .word 0x01C301C3
    .word 0x01C301C3
    .word 0x01C301C3
    .word 0x01C301A8
    .word 0x01C301C3
    .word 0x01C301C3
    .word 0x01C301C3
    .word 0x01C301C3
    .word 0x01A801A8
    .word 0x01C301C3
    .word 0x01C301C3
    .word 0x01C301C3
    .word 0x01C301C3
    .word 0x01C301C3
data_E8:
    .word 0x01E501E5
    .word 0x01E501E5
    .word 0x01E501E5
    .word 0x01E501E5
    .word 0x01E501E5
    .word 0x01E501E5
    .word 0x01E501E5
    .word 0x01E501E5
    .word 0x01E501E5
    .word 0x01E501E5
    .word 0x01E501E5
    .word 0x01E501E5
    .word 0x01E501E5
    .word 0x01E501E5
data_120:
    .word 0x01E601E6
    .word 0x01E601E6
    .word 0x01E601E6
    .word 0x01E601E6
    .word 0x01E601E6
    .word 0x01E601E6
    .word 0x01E601E6
    .word 0x01E601E6
    .word 0x01E601E6
    .word 0x01E601E6
    .word 0x01E601E6
    .word 0x01E601E6
    .word 0x01E601E6
    .word 0x01E601E6
data_158:
    .word 0x01020304
    .word 0x20020103
    .word 0x04200301
    .word 0x02042000
    .word 0x00000000
    .word 0x00000000
