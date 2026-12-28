# DLL 638 (id 0x81AD): DFP_LevelContro (objects: DFP_LevelContro)
# text 0x12F0, rodata 0x0, data 0x30, bss 0x0
.include "dll.inc"

dll_header 8, 1, 1
dll_ctor   DFP_LevelContro_ctor
dll_dtor   DFP_LevelContro_dtor
dll_export DFP_LevelContro_setup  # 0
dll_export DFP_LevelContro_control  # 1
dll_export DFP_LevelContro_update  # 2
dll_export DFP_LevelContro_print  # 3
dll_export DFP_LevelContro_free  # 4
dll_export DFP_LevelContro_getModelFlags  # 5
dll_export DFP_LevelContro_getStateSize  # 6
dll_export DFP_LevelContro_getCode  # 7
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import texLoad, 0x14
got_import gDLL_gameplay, 0x18
got_import envFxActionStart, 0x1C
got_import bitTableSet, 0x20
got_import objGetPlayer, 0x24
got_import trackGetMapAt, 0x28
got_import D_8008C958, 0x2C
got_import envLightFxStart, 0x30
got_import gDLL_amsfx, 0x34
got_import objFreeObjectType, 0x38
got_import texFreeTexture, 0x3C
got_import mathRnd, 0x40
got_import bitTableGet, 0x44
got_import objSendMessage, 0x48
dll_gp_relocs
    .word DFP_LevelContro_setup
    .word DFP_LevelContro_control
    .word DFP_LevelContro_free
    .word DFP_LevelContro_getCode
    .word DFP_LevelContro_seqCallback
    .word DFP_LevelContro_controlAct1
    .word DFP_LevelContro_controlAct2
    .word DFP_LevelContro_controlAct3
dll_data_relocs
dll_got_end

dll_text

glabel DFP_LevelContro_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFP_LevelContro_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFP_LevelContro_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x24($sp)
/* 003C */ sw     $a2, 0x28($sp)
/* 0040 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0044 */ or     $a0, $s0, $zero
/* 0048 */ addiu  $a1, $zero, 0xA
/* 004C */ jalr   $t9
/* 0050 */ nop
/* 0054 */ lw     $gp, 0x18($sp)
/* 0058 */ addiu  $a0, $zero, 0x46C
/* 005C */ lw     $t9, GOT_texLoad($gp)
/* 0060 */ jalr   $t9
/* 0064 */ nop
/* 0068 */ lw     $gp, 0x18($sp)
/* 006C */ addiu  $a1, $zero, 0x1
/* 0070 */ lw     $at, GOT_data($gp)
/* 0074 */ lw     $t6, GOT_text($gp)
/* 0078 */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 007C */ sw     $v0, %lo(data_0)($at)
/* 0080 */ addiu  $t6, $t6, %lo(DFP_LevelContro_seqCallback)
/* 0084 */ sw     $t6, 0xBC($s0)
/* 0088 */ lw     $t7, 0x0($t7)
/* 008C */ lb     $a0, 0xAC($s0)
/* 0090 */ lw     $t8, 0x0($t7)
/* 0094 */ lw     $t9, 0x44($t8)  # gDLL_gameplay[16]
/* 0098 */ jalr   $t9
/* 009C */ nop
/* 00A0 */ lw     $gp, 0x18($sp)
/* 00A4 */ lb     $a0, 0xAC($s0)
/* 00A8 */ lw     $t0, GOT_gDLL_gameplay($gp)
/* 00AC */ lw     $t0, 0x0($t0)
/* 00B0 */ lw     $t1, 0x0($t0)
/* 00B4 */ lw     $t9, 0x40($t1)  # gDLL_gameplay[15]
/* 00B8 */ jalr   $t9
/* 00BC */ nop
/* 00C0 */ beqz   $v0, .LF4
/* 00C4 */ lw     $gp, 0x18($sp)
/* 00C8 */ addiu  $at, $zero, 0x1
/* 00CC */ beq    $v0, $at, .L17C
/* 00D0 */ or     $a0, $s0, $zero
/* 00D4 */ addiu  $at, $zero, 0x2
/* 00D8 */ beq    $v0, $at, .L1B0
/* 00DC */ or     $a0, $s0, $zero
/* 00E0 */ addiu  $at, $zero, 0x3
/* 00E4 */ beq    $v0, $at, .L1FC
/* 00E8 */ or     $a0, $s0, $zero
/* 00EC */ b      .L248
/* 00F0 */ lhu    $t4, 0xB0($s0)
.LF4:
/* 00F4 */ lw     $t9, GOT_envFxActionStart($gp)
/* 00F8 */ or     $a0, $s0, $zero
/* 00FC */ or     $a1, $s0, $zero
/* 0100 */ addiu  $a2, $zero, 0x105
/* 0104 */ jalr   $t9
/* 0108 */ or     $a3, $zero, $zero
/* 010C */ lw     $gp, 0x18($sp)
/* 0110 */ or     $a0, $s0, $zero
/* 0114 */ or     $a1, $s0, $zero
/* 0118 */ lw     $t9, GOT_envFxActionStart($gp)
/* 011C */ addiu  $a2, $zero, 0x106
/* 0120 */ or     $a3, $zero, $zero
/* 0124 */ jalr   $t9
/* 0128 */ nop
/* 012C */ lw     $gp, 0x18($sp)
/* 0130 */ or     $a0, $s0, $zero
/* 0134 */ or     $a1, $s0, $zero
/* 0138 */ lw     $t9, GOT_envFxActionStart($gp)
/* 013C */ addiu  $a2, $zero, 0x107
/* 0140 */ or     $a3, $zero, $zero
/* 0144 */ jalr   $t9
/* 0148 */ nop
/* 014C */ lw     $gp, 0x18($sp)
/* 0150 */ addiu  $a0, $zero, 0x32
/* 0154 */ addiu  $a1, $zero, 0x2
/* 0158 */ lw     $t2, GOT_gDLL_gameplay($gp)
/* 015C */ addiu  $a2, $zero, 0x1
/* 0160 */ lw     $t2, 0x0($t2)
/* 0164 */ lw     $t3, 0x0($t2)
/* 0168 */ lw     $t9, 0x50($t3)  # gDLL_gameplay[19]
/* 016C */ jalr   $t9
/* 0170 */ nop
/* 0174 */ b      .L244
/* 0178 */ lw     $gp, 0x18($sp)
.L17C:
/* 017C */ lw     $t9, GOT_envFxActionStart($gp)
/* 0180 */ or     $a1, $s0, $zero
/* 0184 */ addiu  $a2, $zero, 0x19F
/* 0188 */ jalr   $t9
/* 018C */ or     $a3, $zero, $zero
/* 0190 */ lw     $gp, 0x18($sp)
/* 0194 */ addiu  $a0, $zero, 0x2E8
/* 0198 */ addiu  $a1, $zero, 0x1
/* 019C */ lw     $t9, GOT_bitTableSet($gp)
/* 01A0 */ jalr   $t9
/* 01A4 */ nop
/* 01A8 */ b      .L244
/* 01AC */ lw     $gp, 0x18($sp)
.L1B0:
/* 01B0 */ lw     $t9, GOT_envFxActionStart($gp)
/* 01B4 */ or     $a1, $s0, $zero
/* 01B8 */ addiu  $a2, $zero, 0x19F
/* 01BC */ jalr   $t9
/* 01C0 */ or     $a3, $zero, $zero
/* 01C4 */ lw     $gp, 0x18($sp)
/* 01C8 */ addiu  $a0, $zero, 0x83A
/* 01CC */ addiu  $a1, $zero, 0x1
/* 01D0 */ lw     $t9, GOT_bitTableSet($gp)
/* 01D4 */ jalr   $t9
/* 01D8 */ nop
/* 01DC */ lw     $gp, 0x18($sp)
/* 01E0 */ addiu  $a0, $zero, 0x777
/* 01E4 */ addiu  $a1, $zero, 0x1
/* 01E8 */ lw     $t9, GOT_bitTableSet($gp)
/* 01EC */ jalr   $t9
/* 01F0 */ nop
/* 01F4 */ b      .L244
/* 01F8 */ lw     $gp, 0x18($sp)
.L1FC:
/* 01FC */ lw     $t9, GOT_envFxActionStart($gp)
/* 0200 */ or     $a1, $s0, $zero
/* 0204 */ addiu  $a2, $zero, 0x19F
/* 0208 */ jalr   $t9
/* 020C */ or     $a3, $zero, $zero
/* 0210 */ lw     $gp, 0x18($sp)
/* 0214 */ addiu  $a0, $zero, 0x7BD
/* 0218 */ addiu  $a1, $zero, 0x1
/* 021C */ lw     $t9, GOT_bitTableSet($gp)
/* 0220 */ jalr   $t9
/* 0224 */ nop
/* 0228 */ lw     $gp, 0x18($sp)
/* 022C */ addiu  $a0, $zero, 0x777
/* 0230 */ addiu  $a1, $zero, 0x1
/* 0234 */ lw     $t9, GOT_bitTableSet($gp)
/* 0238 */ jalr   $t9
/* 023C */ nop
/* 0240 */ lw     $gp, 0x18($sp)
.L244:
/* 0244 */ lhu    $t4, 0xB0($s0)
.L248:
/* 0248 */ ori    $t5, $t4, 0x6000
/* 024C */ sh     $t5, 0xB0($s0)
/* 0250 */ lw     $ra, 0x1C($sp)
/* 0254 */ lw     $s0, 0x14($sp)
/* 0258 */ jr     $ra
/* 025C */ addiu  $sp, $sp, 0x20

# export 1
glabel DFP_LevelContro_control
/* 0260 */ lui    $gp, 0x0
/* 0264 */ ori    $gp, $gp, 0x0
/* 0268 */ nop
/* 026C */ addiu  $sp, $sp, -0x38
/* 0270 */ sw     $s0, 0x24($sp)
/* 0274 */ or     $s0, $a0, $zero
/* 0278 */ sw     $ra, 0x2C($sp)
/* 027C */ sw     $gp, 0x28($sp)
/* 0280 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0284 */ jalr   $t9
/* 0288 */ nop
/* 028C */ lw     $gp, 0x28($sp)
/* 0290 */ or     $a0, $v0, $zero
/* 0294 */ sw     $v0, 0x34($sp)
/* 0298 */ lw     $v1, GOT_data($gp)
/* 029C */ lw     $at, GOT_data($gp)
/* 02A0 */ lh     $v1, %lo(data_18)($v1)
/* 02A4 */ addiu  $v1, $v1, 0x1
/* 02A8 */ sll    $t6, $v1, 16
/* 02AC */ sra    $t7, $t6, 16
/* 02B0 */ sh     $t7, %lo(data_18)($at)
/* 02B4 */ slti   $at, $t7, 0x3E9
/* 02B8 */ bnel   $at, $zero, .L2EC
/* 02BC */ lw     $a0, 0x34($sp)
/* 02C0 */ lw     $at, GOT_data($gp)
/* 02C4 */ sw     $v0, 0x34($sp)
/* 02C8 */ addiu  $a1, $zero, 0x14
/* 02CC */ sh     $zero, %lo(data_18)($at)
/* 02D0 */ lw     $t8, 0x68($v0)
/* 02D4 */ lw     $t9, 0x0($t8)
/* 02D8 */ lw     $t9, 0x3C($t9)
/* 02DC */ jalr   $t9
/* 02E0 */ nop
/* 02E4 */ lw     $gp, 0x28($sp)
/* 02E8 */ lw     $a0, 0x34($sp)
.L2EC:
/* 02EC */ lw     $t9, GOT_trackGetMapAt($gp)
/* 02F0 */ lwc1   $f12, 0xC($a0)
/* 02F4 */ jalr   $t9
/* 02F8 */ lwc1   $f14, 0x14($a0)
/* 02FC */ lw     $gp, 0x28($sp)
/* 0300 */ lb     $a0, 0xAC($s0)
/* 0304 */ lw     $t0, GOT_gDLL_gameplay($gp)
/* 0308 */ lw     $t0, 0x0($t0)
/* 030C */ lw     $t1, 0x0($t0)
/* 0310 */ lw     $t9, 0x40($t1)  # gDLL_gameplay[15]
/* 0314 */ jalr   $t9
/* 0318 */ nop
/* 031C */ beqz   $v0, .L508
/* 0320 */ lw     $gp, 0x28($sp)
/* 0324 */ addiu  $at, $zero, 0x1
/* 0328 */ beq    $v0, $at, .L348
/* 032C */ addiu  $at, $zero, 0x2
/* 0330 */ beq    $v0, $at, .L3A8
/* 0334 */ addiu  $at, $zero, 0x3
/* 0338 */ beq    $v0, $at, .L4F0
/* 033C */ nop
/* 0340 */ b      .L50C
/* 0344 */ lw     $ra, 0x2C($sp)
.L348:
/* 0348 */ lw     $v0, GOT_data($gp)
/* 034C */ lh     $v0, %lo(data_14)($v0)
/* 0350 */ beqz   $v0, .L38C
/* 0354 */ nop
/* 0358 */ lw     $at, GOT_D_8008C958($gp)
/* 035C */ lwc1   $f4, 0x0($at)
/* 0360 */ lw     $at, GOT_data($gp)
/* 0364 */ trunc.w.s $f6, $f4
/* 0368 */ mfc1   $t5, $f6
/* 036C */ nop
/* 0370 */ subu   $v0, $v0, $t5
/* 0374 */ sll    $t6, $v0, 16
/* 0378 */ sra    $t7, $t6, 16
/* 037C */ bgtz   $t7, .L38C
/* 0380 */ sh     $t7, %lo(data_14)($at)
/* 0384 */ lw     $at, GOT_data($gp)
/* 0388 */ sh     $zero, %lo(data_14)($at)
.L38C:
/* 038C */ lw     $t9, GOT_text($gp)
/* 0390 */ or     $a0, $s0, $zero
/* 0394 */ addiu  $t9, $t9, %lo(DFP_LevelContro_controlAct1)
/* 0398 */ jalr   $t9
/* 039C */ nop
/* 03A0 */ b      .L508
/* 03A4 */ lw     $gp, 0x28($sp)
.L3A8:
/* 03A8 */ lw     $v0, GOT_data($gp)
/* 03AC */ lh     $v0, %lo(data_14)($v0)
/* 03B0 */ beqz   $v0, .L4D4
/* 03B4 */ nop
/* 03B8 */ lw     $at, GOT_D_8008C958($gp)
/* 03BC */ or     $a0, $s0, $zero
/* 03C0 */ or     $a1, $s0, $zero
/* 03C4 */ lwc1   $f8, 0x0($at)
/* 03C8 */ lw     $at, GOT_data($gp)
/* 03CC */ addiu  $a2, $zero, 0x19F
/* 03D0 */ trunc.w.s $f10, $f8
/* 03D4 */ mfc1   $t9, $f10
/* 03D8 */ nop
/* 03DC */ subu   $v0, $v0, $t9
/* 03E0 */ sll    $t2, $v0, 16
/* 03E4 */ sra    $t3, $t2, 16
/* 03E8 */ bgtz   $t3, .L4D4
/* 03EC */ sh     $t3, %lo(data_14)($at)
/* 03F0 */ lw     $t9, GOT_envFxActionStart($gp)
/* 03F4 */ lw     $at, GOT_data($gp)
/* 03F8 */ or     $a3, $zero, $zero
/* 03FC */ jalr   $t9
/* 0400 */ sh     $zero, %lo(data_14)($at)
/* 0404 */ lw     $gp, 0x28($sp)
/* 0408 */ or     $a0, $s0, $zero
/* 040C */ or     $a1, $s0, $zero
/* 0410 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0414 */ addiu  $a2, $zero, 0x166
/* 0418 */ or     $a3, $zero, $zero
/* 041C */ sw     $zero, 0x10($sp)
/* 0420 */ jalr   $t9
/* 0424 */ sw     $zero, 0x14($sp)
/* 0428 */ lw     $gp, 0x28($sp)
/* 042C */ sw     $zero, 0x10($sp)
/* 0430 */ sw     $zero, 0x14($sp)
/* 0434 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0438 */ sw     $zero, 0x18($sp)
/* 043C */ or     $a0, $s0, $zero
/* 0440 */ lw     $t4, 0x0($t4)
/* 0444 */ addiu  $a1, $zero, 0x78C
/* 0448 */ addiu  $a2, $zero, 0x7F
/* 044C */ lw     $t5, 0x0($t4)
/* 0450 */ or     $a3, $zero, $zero
/* 0454 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 0458 */ jalr   $t9
/* 045C */ nop
/* 0460 */ lw     $gp, 0x28($sp)
/* 0464 */ sw     $zero, 0x10($sp)
/* 0468 */ sw     $zero, 0x14($sp)
/* 046C */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0470 */ sw     $zero, 0x18($sp)
/* 0474 */ or     $a0, $s0, $zero
/* 0478 */ lw     $t6, 0x0($t6)
/* 047C */ addiu  $a1, $zero, 0x793
/* 0480 */ addiu  $a2, $zero, 0x7F
/* 0484 */ lw     $t7, 0x0($t6)
/* 0488 */ or     $a3, $zero, $zero
/* 048C */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0490 */ jalr   $t9
/* 0494 */ nop
/* 0498 */ lw     $a0, 0x34($sp)
/* 049C */ lw     $gp, 0x28($sp)
/* 04A0 */ addiu  $a1, $zero, 0x14
/* 04A4 */ lw     $t0, 0x68($a0)
/* 04A8 */ lw     $t1, 0x0($t0)
/* 04AC */ lw     $t9, 0x3C($t1)
/* 04B0 */ jalr   $t9
/* 04B4 */ nop
/* 04B8 */ lw     $gp, 0x28($sp)
/* 04BC */ addiu  $a0, $zero, 0x1D7
/* 04C0 */ addiu  $a1, $zero, 0x1
/* 04C4 */ lw     $t9, GOT_bitTableSet($gp)
/* 04C8 */ jalr   $t9
/* 04CC */ nop
/* 04D0 */ lw     $gp, 0x28($sp)
.L4D4:
/* 04D4 */ lw     $t9, GOT_text($gp)
/* 04D8 */ or     $a0, $s0, $zero
/* 04DC */ addiu  $t9, $t9, %lo(DFP_LevelContro_controlAct2)
/* 04E0 */ jalr   $t9
/* 04E4 */ nop
/* 04E8 */ b      .L508
/* 04EC */ lw     $gp, 0x28($sp)
.L4F0:
/* 04F0 */ lw     $t9, GOT_text($gp)
/* 04F4 */ or     $a0, $s0, $zero
/* 04F8 */ addiu  $t9, $t9, %lo(DFP_LevelContro_controlAct3)
/* 04FC */ jalr   $t9
/* 0500 */ nop
/* 0504 */ lw     $gp, 0x28($sp)
.L508:
/* 0508 */ lw     $ra, 0x2C($sp)
.L50C:
/* 050C */ lw     $s0, 0x24($sp)
/* 0510 */ addiu  $sp, $sp, 0x38
/* 0514 */ jr     $ra
/* 0518 */ nop

# export 2
glabel DFP_LevelContro_update
/* 051C */ sw     $a0, 0x0($sp)
/* 0520 */ jr     $ra
/* 0524 */ nop

# export 3
glabel DFP_LevelContro_print
/* 0528 */ sw     $a0, 0x0($sp)
/* 052C */ sw     $a1, 0x4($sp)
/* 0530 */ sw     $a2, 0x8($sp)
/* 0534 */ sw     $a3, 0xC($sp)
/* 0538 */ jr     $ra
/* 053C */ nop

# export 4
glabel DFP_LevelContro_free
/* 0540 */ lui    $gp, 0x0
/* 0544 */ ori    $gp, $gp, 0x0
/* 0548 */ nop
/* 054C */ addiu  $sp, $sp, -0x20
/* 0550 */ sw     $ra, 0x1C($sp)
/* 0554 */ sw     $gp, 0x18($sp)
/* 0558 */ sw     $a1, 0x24($sp)
/* 055C */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0560 */ addiu  $a1, $zero, 0xA
/* 0564 */ jalr   $t9
/* 0568 */ nop
/* 056C */ lw     $gp, 0x18($sp)
/* 0570 */ addiu  $a0, $zero, 0x32
/* 0574 */ addiu  $a1, $zero, 0x2
/* 0578 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 057C */ or     $a2, $zero, $zero
/* 0580 */ lw     $t6, 0x0($t6)
/* 0584 */ lw     $t7, 0x0($t6)
/* 0588 */ lw     $t9, 0x50($t7)  # gDLL_gameplay[19]
/* 058C */ jalr   $t9
/* 0590 */ nop
/* 0594 */ lw     $gp, 0x18($sp)
/* 0598 */ lw     $t9, GOT_texFreeTexture($gp)
/* 059C */ lw     $a0, GOT_data($gp)
/* 05A0 */ jalr   $t9
/* 05A4 */ lw     $a0, %lo(data_0)($a0)
/* 05A8 */ lw     $gp, 0x18($sp)
/* 05AC */ lw     $ra, 0x1C($sp)
/* 05B0 */ lw     $at, GOT_data($gp)
/* 05B4 */ sw     $zero, %lo(data_0)($at)
/* 05B8 */ jr     $ra
/* 05BC */ addiu  $sp, $sp, 0x20

# export 5
glabel DFP_LevelContro_getModelFlags
/* 05C0 */ sw     $a0, 0x0($sp)
/* 05C4 */ or     $v0, $zero, $zero
/* 05C8 */ jr     $ra
/* 05CC */ nop

# export 6
glabel DFP_LevelContro_getStateSize
/* 05D0 */ sw     $a0, 0x0($sp)
/* 05D4 */ sw     $a1, 0x4($sp)
/* 05D8 */ addiu  $v0, $zero, 0x6
/* 05DC */ jr     $ra
/* 05E0 */ nop

# export 7; copies the nine random numbers (1-4) of the code
# export 7
glabel DFP_LevelContro_getCode
/* 05E4 */ lui    $gp, 0x0
/* 05E8 */ ori    $gp, $gp, 0x0
/* 05EC */ nop
/* 05F0 */ sw     $a0, 0x0($sp)
/* 05F4 */ lw     $v1, GOT_data($gp)
/* 05F8 */ or     $v0, $zero, $zero
/* 05FC */ addiu  $v1, $v1, %lo(data_4)
.L600:
/* 0600 */ addu   $t6, $v1, $v0
/* 0604 */ addu   $t8, $a1, $v0
/* 0608 */ addiu  $v0, $v0, 0x1
/* 060C */ sll    $t9, $v0, 16
/* 0610 */ lbu    $t7, 0x0($t6)
/* 0614 */ sra    $v0, $t9, 16
/* 0618 */ slti   $at, $v0, 0x9
/* 061C */ bnez   $at, .L600
/* 0620 */ sb     $t7, 0x0($t8)
/* 0624 */ jr     $ra
/* 0628 */ nop

# sequence callback; counts a timer down and tells the player's export 0x124 with bit 0x51E
glabel DFP_LevelContro_seqCallback
/* 062C */ lui    $gp, 0x0
/* 0630 */ ori    $gp, $gp, 0x0
/* 0634 */ nop
/* 0638 */ addiu  $sp, $sp, -0x28
/* 063C */ sw     $ra, 0x1C($sp)
/* 0640 */ sw     $gp, 0x18($sp)
/* 0644 */ sw     $a1, 0x2C($sp)
/* 0648 */ sw     $a2, 0x30($sp)
/* 064C */ sw     $a3, 0x34($sp)
/* 0650 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0654 */ lw     $v1, 0xB8($a0)
/* 0658 */ jalr   $t9
/* 065C */ sw     $v1, 0x24($sp)
/* 0660 */ lw     $v1, 0x24($sp)
/* 0664 */ lw     $gp, 0x18($sp)
/* 0668 */ or     $a0, $v0, $zero
/* 066C */ lh     $a2, 0x0($v1)
/* 0670 */ blezl  $a2, .L6B4
/* 0674 */ or     $v0, $zero, $zero
/* 0678 */ lw     $at, GOT_D_8008C958($gp)
/* 067C */ addiu  $a1, $zero, 0x51E
/* 0680 */ lwc1   $f4, 0x0($at)
/* 0684 */ trunc.w.s $f6, $f4
/* 0688 */ mfc1   $t9, $f6
/* 068C */ nop
/* 0690 */ subu   $t0, $a2, $t9
/* 0694 */ sh     $t0, 0x0($v1)
/* 0698 */ lw     $t1, 0x68($v0)
/* 069C */ lw     $t2, 0x0($t1)
/* 06A0 */ lw     $t9, 0x124($t2)
/* 06A4 */ jalr   $t9
/* 06A8 */ nop
/* 06AC */ lw     $gp, 0x18($sp)
/* 06B0 */ or     $v0, $zero, $zero
.L6B4:
/* 06B4 */ lw     $ra, 0x1C($sp)
/* 06B8 */ addiu  $sp, $sp, 0x28
/* 06BC */ jr     $ra
/* 06C0 */ nop

# act 1: new random code of three when bit 0x635 is set, map groups 4 and 6
glabel DFP_LevelContro_controlAct1
/* 06C4 */ lui    $gp, 0x0
/* 06C8 */ ori    $gp, $gp, 0x0
/* 06CC */ nop
/* 06D0 */ addiu  $sp, $sp, -0x48
/* 06D4 */ sw     $s2, 0x2C($sp)
/* 06D8 */ or     $s2, $a0, $zero
/* 06DC */ sw     $ra, 0x34($sp)
/* 06E0 */ sw     $gp, 0x30($sp)
/* 06E4 */ sw     $s1, 0x28($sp)
/* 06E8 */ sw     $s0, 0x24($sp)
/* 06EC */ lw     $t9, GOT_objGetPlayer($gp)
/* 06F0 */ lw     $t6, 0xB8($s2)
/* 06F4 */ jalr   $t9
/* 06F8 */ sw     $t6, 0x44($sp)
/* 06FC */ lw     $gp, 0x30($sp)
/* 0700 */ sw     $v0, 0x3C($sp)
/* 0704 */ lw     $t7, GOT_data($gp)
/* 0708 */ lbu    $t7, %lo(data_1C)($t7)
/* 070C */ beqz   $t7, .L8A0
/* 0710 */ nop
/* 0714 */ lw     $t9, GOT_bitTableSet($gp)
/* 0718 */ addiu  $a0, $zero, 0x2D
/* 071C */ addiu  $a1, $zero, 0x1
/* 0720 */ jalr   $t9
/* 0724 */ nop
/* 0728 */ lw     $gp, 0x30($sp)
/* 072C */ addiu  $a0, $zero, 0x1D7
/* 0730 */ addiu  $a1, $zero, 0x1
/* 0734 */ lw     $t9, GOT_bitTableSet($gp)
/* 0738 */ jalr   $t9
/* 073C */ nop
/* 0740 */ lw     $a0, 0x3C($sp)
/* 0744 */ lw     $gp, 0x30($sp)
/* 0748 */ addiu  $a1, $zero, 0x14
/* 074C */ lw     $t9, 0x68($a0)
/* 0750 */ lw     $t0, 0x0($t9)
/* 0754 */ lw     $t9, 0x3C($t0)
/* 0758 */ jalr   $t9
/* 075C */ nop
/* 0760 */ lw     $gp, 0x30($sp)
/* 0764 */ addiu  $s0, $zero, 0x3
/* 0768 */ lw     $s1, GOT_data($gp)
/* 076C */ addiu  $s1, $s1, %lo(data_4)
.L770:
/* 0770 */ addu   $t1, $s1, $s0
/* 0774 */ addiu  $s0, $s0, 0x1
/* 0778 */ sll    $t2, $s0, 16
/* 077C */ sra    $s0, $t2, 16
/* 0780 */ slti   $at, $s0, 0x9
/* 0784 */ bnez   $at, .L770
/* 0788 */ sb     $zero, 0x0($t1)
/* 078C */ or     $s0, $zero, $zero
.L790:
/* 0790 */ lw     $t9, GOT_mathRnd($gp)
/* 0794 */ addiu  $a0, $zero, 0x1
/* 0798 */ addiu  $a1, $zero, 0x4
/* 079C */ jalr   $t9
/* 07A0 */ nop
/* 07A4 */ addu   $t4, $s1, $s0
/* 07A8 */ addiu  $s0, $s0, 0x1
/* 07AC */ sll    $t5, $s0, 16
/* 07B0 */ sra    $s0, $t5, 16
/* 07B4 */ slti   $at, $s0, 0x3
/* 07B8 */ sb     $v0, 0x0($t4)
/* 07BC */ bnez   $at, .L790
/* 07C0 */ lw     $gp, 0x30($sp)
/* 07C4 */ lw     $t9, GOT_bitTableSet($gp)
/* 07C8 */ addiu  $a0, $zero, 0x5E4
/* 07CC */ or     $a1, $zero, $zero
/* 07D0 */ jalr   $t9
/* 07D4 */ nop
/* 07D8 */ lw     $gp, 0x30($sp)
/* 07DC */ or     $a0, $s2, $zero
/* 07E0 */ or     $a1, $s2, $zero
/* 07E4 */ lw     $t9, GOT_envFxActionStart($gp)
/* 07E8 */ addiu  $a2, $zero, 0x19F
/* 07EC */ or     $a3, $zero, $zero
/* 07F0 */ jalr   $t9
/* 07F4 */ nop
/* 07F8 */ lw     $gp, 0x30($sp)
/* 07FC */ or     $a0, $s2, $zero
/* 0800 */ or     $a1, $s2, $zero
/* 0804 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0808 */ addiu  $a2, $zero, 0x166
/* 080C */ or     $a3, $zero, $zero
/* 0810 */ sw     $zero, 0x10($sp)
/* 0814 */ jalr   $t9
/* 0818 */ sw     $zero, 0x14($sp)
/* 081C */ lw     $gp, 0x30($sp)
/* 0820 */ sw     $zero, 0x10($sp)
/* 0824 */ sw     $zero, 0x14($sp)
/* 0828 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 082C */ sw     $zero, 0x18($sp)
/* 0830 */ or     $a0, $s2, $zero
/* 0834 */ lw     $t7, 0x0($t7)
/* 0838 */ addiu  $a1, $zero, 0x78C
/* 083C */ addiu  $a2, $zero, 0x7F
/* 0840 */ lw     $t8, 0x0($t7)
/* 0844 */ or     $a3, $zero, $zero
/* 0848 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 084C */ jalr   $t9
/* 0850 */ nop
/* 0854 */ lw     $gp, 0x30($sp)
/* 0858 */ sw     $zero, 0x10($sp)
/* 085C */ sw     $zero, 0x14($sp)
/* 0860 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0864 */ sw     $zero, 0x18($sp)
/* 0868 */ or     $a0, $s2, $zero
/* 086C */ lw     $t0, 0x0($t0)
/* 0870 */ addiu  $a1, $zero, 0x793
/* 0874 */ addiu  $a2, $zero, 0x7F
/* 0878 */ lw     $t1, 0x0($t0)
/* 087C */ or     $a3, $zero, $zero
/* 0880 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0884 */ jalr   $t9
/* 0888 */ nop
/* 088C */ lw     $gp, 0x30($sp)
/* 0890 */ lw     $t2, 0x44($sp)
/* 0894 */ lw     $at, GOT_data($gp)
/* 0898 */ sh     $zero, 0x0($t2)
/* 089C */ sb     $zero, %lo(data_1C)($at)
.L8A0:
/* 08A0 */ lw     $s0, GOT_data($gp)
/* 08A4 */ lw     $s1, GOT_data($gp)
/* 08A8 */ addiu  $s0, $s0, %lo(data_10)
/* 08AC */ lw     $t3, 0x0($s0)
/* 08B0 */ addiu  $s1, $s1, %lo(data_4)
/* 08B4 */ bnez   $t3, .L900
/* 08B8 */ nop
/* 08BC */ lw     $t9, GOT_bitTableGet($gp)
/* 08C0 */ addiu  $a0, $zero, 0x5E3
/* 08C4 */ jalr   $t9
/* 08C8 */ nop
/* 08CC */ beqz   $v0, .L900
/* 08D0 */ lw     $gp, 0x30($sp)
/* 08D4 */ lw     $t9, GOT_envLightFxStart($gp)
/* 08D8 */ or     $a0, $s2, $zero
/* 08DC */ or     $a1, $s2, $zero
/* 08E0 */ addiu  $a2, $zero, 0x27A
/* 08E4 */ or     $a3, $zero, $zero
/* 08E8 */ sw     $zero, 0x10($sp)
/* 08EC */ jalr   $t9
/* 08F0 */ sw     $zero, 0x14($sp)
/* 08F4 */ addiu  $t4, $zero, 0x1
/* 08F8 */ lw     $gp, 0x30($sp)
/* 08FC */ sw     $t4, 0x0($s0)
.L900:
/* 0900 */ lw     $t9, GOT_bitTableGet($gp)
/* 0904 */ addiu  $a0, $zero, 0x635
/* 0908 */ jalr   $t9
/* 090C */ nop
/* 0910 */ beqz   $v0, .L9C0
/* 0914 */ lw     $gp, 0x30($sp)
/* 0918 */ lw     $t5, 0x44($sp)
/* 091C */ lbu    $t6, 0x5($t5)
/* 0920 */ bnez   $t6, .L9C0
/* 0924 */ nop
/* 0928 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 092C */ sw     $zero, 0x10($sp)
/* 0930 */ sw     $zero, 0x14($sp)
/* 0934 */ lw     $t7, 0x0($t7)
/* 0938 */ sw     $zero, 0x18($sp)
/* 093C */ or     $a0, $s2, $zero
/* 0940 */ lw     $t8, 0x0($t7)
/* 0944 */ addiu  $a1, $zero, 0x96B
/* 0948 */ addiu  $a2, $zero, 0x7F
/* 094C */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0950 */ or     $a3, $zero, $zero
/* 0954 */ jalr   $t9
/* 0958 */ nop
/* 095C */ lw     $gp, 0x30($sp)
/* 0960 */ or     $s0, $zero, $zero
.L964:
/* 0964 */ lw     $t9, GOT_mathRnd($gp)
/* 0968 */ addiu  $a0, $zero, 0x1
/* 096C */ addiu  $a1, $zero, 0x4
/* 0970 */ jalr   $t9
/* 0974 */ nop
/* 0978 */ addu   $t0, $s1, $s0
/* 097C */ addiu  $s0, $s0, 0x1
/* 0980 */ sll    $t1, $s0, 16
/* 0984 */ sra    $s0, $t1, 16
/* 0988 */ slti   $at, $s0, 0x3
/* 098C */ sb     $v0, 0x0($t0)
/* 0990 */ bnez   $at, .L964
/* 0994 */ lw     $gp, 0x30($sp)
/* 0998 */ lw     $t9, GOT_bitTableSet($gp)
/* 099C */ addiu  $a0, $zero, 0x5E4
/* 09A0 */ addiu  $a1, $zero, 0x1
/* 09A4 */ jalr   $t9
/* 09A8 */ nop
/* 09AC */ lw     $t4, 0x44($sp)
/* 09B0 */ lw     $gp, 0x30($sp)
/* 09B4 */ addiu  $t3, $zero, 0x1
/* 09B8 */ b      .LA08
/* 09BC */ sb     $t3, 0x5($t4)
.L9C0:
/* 09C0 */ lw     $t9, GOT_bitTableGet($gp)
/* 09C4 */ addiu  $a0, $zero, 0x635
/* 09C8 */ jalr   $t9
/* 09CC */ nop
/* 09D0 */ bnez   $v0, .LA08
/* 09D4 */ lw     $gp, 0x30($sp)
/* 09D8 */ lw     $t5, 0x44($sp)
/* 09DC */ addiu  $at, $zero, 0x1
/* 09E0 */ lbu    $t6, 0x5($t5)
/* 09E4 */ bne    $t6, $at, .LA08
/* 09E8 */ nop
/* 09EC */ sb     $zero, 0x5($t5)
/* 09F0 */ lw     $t9, GOT_bitTableSet($gp)
/* 09F4 */ addiu  $a0, $zero, 0x5E4
/* 09F8 */ or     $a1, $zero, $zero
/* 09FC */ jalr   $t9
/* 0A00 */ nop
/* 0A04 */ lw     $gp, 0x30($sp)
.LA08:
/* 0A08 */ lw     $t9, GOT_bitTableGet($gp)
/* 0A0C */ addiu  $a0, $zero, 0x5E5
/* 0A10 */ jalr   $t9
/* 0A14 */ nop
/* 0A18 */ beqz   $v0, .LA4C
/* 0A1C */ lw     $gp, 0x30($sp)
/* 0A20 */ lw     $t8, 0x44($sp)
/* 0A24 */ addiu  $t7, $zero, 0x12C
/* 0A28 */ lui    $a1, 0x6
/* 0A2C */ sh     $t7, 0x0($t8)
/* 0A30 */ lw     $t9, GOT_objSendMessage($gp)
/* 0A34 */ lw     $a0, 0x3C($sp)
/* 0A38 */ ori    $a1, $a1, 0x5
/* 0A3C */ or     $a2, $s2, $zero
/* 0A40 */ jalr   $t9
/* 0A44 */ or     $a3, $zero, $zero
/* 0A48 */ lw     $gp, 0x30($sp)
.LA4C:
/* 0A4C */ lw     $t9, GOT_bitTableGet($gp)
/* 0A50 */ addiu  $a0, $zero, 0x681
/* 0A54 */ jalr   $t9
/* 0A58 */ nop
/* 0A5C */ beqz   $v0, .LAB0
/* 0A60 */ lw     $gp, 0x30($sp)
/* 0A64 */ lw     $s0, GOT_gDLL_gameplay($gp)
/* 0A68 */ lb     $a0, 0xAC($s2)
/* 0A6C */ addiu  $a1, $zero, 0x6
/* 0A70 */ lw     $t9, 0x0($s0)
/* 0A74 */ lw     $t0, 0x0($t9)
/* 0A78 */ lw     $t9, 0x4C($t0)  # gDLL_gameplay[18]
/* 0A7C */ jalr   $t9
/* 0A80 */ nop
/* 0A84 */ bnez   $v0, .LAB0
/* 0A88 */ lw     $gp, 0x30($sp)
/* 0A8C */ lw     $t1, 0x0($s0)
/* 0A90 */ lb     $a0, 0xAC($s2)
/* 0A94 */ addiu  $a1, $zero, 0x6
/* 0A98 */ lw     $t2, 0x0($t1)
/* 0A9C */ addiu  $a2, $zero, 0x1
/* 0AA0 */ lw     $t9, 0x50($t2)  # gDLL_gameplay[19]
/* 0AA4 */ jalr   $t9
/* 0AA8 */ nop
/* 0AAC */ lw     $gp, 0x30($sp)
.LAB0:
/* 0AB0 */ lw     $t9, GOT_bitTableGet($gp)
/* 0AB4 */ lw     $s0, GOT_gDLL_gameplay($gp)
/* 0AB8 */ addiu  $a0, $zero, 0x5F1
/* 0ABC */ jalr   $t9
/* 0AC0 */ nop
/* 0AC4 */ beqz   $v0, .LB14
/* 0AC8 */ lw     $gp, 0x30($sp)
/* 0ACC */ lw     $t3, 0x0($s0)
/* 0AD0 */ lb     $a0, 0xAC($s2)
/* 0AD4 */ addiu  $a1, $zero, 0x4
/* 0AD8 */ lw     $t4, 0x0($t3)
/* 0ADC */ lw     $t9, 0x4C($t4)  # gDLL_gameplay[18]
/* 0AE0 */ jalr   $t9
/* 0AE4 */ nop
/* 0AE8 */ bnez   $v0, .LB14
/* 0AEC */ lw     $gp, 0x30($sp)
/* 0AF0 */ lw     $t6, 0x0($s0)
/* 0AF4 */ lb     $a0, 0xAC($s2)
/* 0AF8 */ addiu  $a1, $zero, 0x4
/* 0AFC */ lw     $t5, 0x0($t6)
/* 0B00 */ addiu  $a2, $zero, 0x1
/* 0B04 */ lw     $t9, 0x50($t5)  # gDLL_gameplay[19]
/* 0B08 */ jalr   $t9
/* 0B0C */ nop
/* 0B10 */ lw     $gp, 0x30($sp)
.LB14:
/* 0B14 */ lw     $ra, 0x34($sp)
/* 0B18 */ lw     $s0, 0x24($sp)
/* 0B1C */ lw     $s1, 0x28($sp)
/* 0B20 */ lw     $s2, 0x2C($sp)
/* 0B24 */ jr     $ra
/* 0B28 */ addiu  $sp, $sp, 0x48

# act 2: as act 1 with a code of six
glabel DFP_LevelContro_controlAct2
/* 0B2C */ lui    $gp, 0x0
/* 0B30 */ ori    $gp, $gp, 0x0
/* 0B34 */ nop
/* 0B38 */ addiu  $sp, $sp, -0x48
/* 0B3C */ sw     $ra, 0x34($sp)
/* 0B40 */ sw     $gp, 0x30($sp)
/* 0B44 */ sw     $s1, 0x2C($sp)
/* 0B48 */ sw     $s0, 0x28($sp)
/* 0B4C */ sw     $a0, 0x48($sp)
/* 0B50 */ lw     $t6, 0x48($sp)
/* 0B54 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0B58 */ lw     $t7, 0xB8($t6)
/* 0B5C */ jalr   $t9
/* 0B60 */ sw     $t7, 0x44($sp)
/* 0B64 */ lw     $gp, 0x30($sp)
/* 0B68 */ sw     $v0, 0x3C($sp)
/* 0B6C */ lw     $t8, GOT_data($gp)
/* 0B70 */ lbu    $t8, %lo(data_20)($t8)
/* 0B74 */ beqz   $t8, .LCFC
/* 0B78 */ nop
/* 0B7C */ lw     $t9, GOT_bitTableSet($gp)
/* 0B80 */ addiu  $a0, $zero, 0x2D
/* 0B84 */ addiu  $a1, $zero, 0x1
/* 0B88 */ jalr   $t9
/* 0B8C */ nop
/* 0B90 */ lw     $gp, 0x30($sp)
/* 0B94 */ addiu  $a0, $zero, 0x1D7
/* 0B98 */ addiu  $a1, $zero, 0x1
/* 0B9C */ lw     $t9, GOT_bitTableSet($gp)
/* 0BA0 */ jalr   $t9
/* 0BA4 */ nop
/* 0BA8 */ lw     $a0, 0x3C($sp)
/* 0BAC */ lw     $gp, 0x30($sp)
/* 0BB0 */ addiu  $a1, $zero, 0x14
/* 0BB4 */ lw     $t9, 0x68($a0)
/* 0BB8 */ lw     $t0, 0x0($t9)
/* 0BBC */ lw     $t9, 0x3C($t0)
/* 0BC0 */ jalr   $t9
/* 0BC4 */ nop
/* 0BC8 */ lw     $gp, 0x30($sp)
/* 0BCC */ addiu  $s0, $zero, 0x6
/* 0BD0 */ lw     $s1, GOT_data($gp)
/* 0BD4 */ addiu  $s1, $s1, %lo(data_4)
.LBD8:
/* 0BD8 */ addu   $t1, $s1, $s0
/* 0BDC */ addiu  $s0, $s0, 0x1
/* 0BE0 */ sll    $t2, $s0, 16
/* 0BE4 */ sra    $s0, $t2, 16
/* 0BE8 */ slti   $at, $s0, 0x9
/* 0BEC */ bnez   $at, .LBD8
/* 0BF0 */ sb     $zero, 0x0($t1)
/* 0BF4 */ or     $s0, $zero, $zero
.LBF8:
/* 0BF8 */ lw     $t9, GOT_mathRnd($gp)
/* 0BFC */ addiu  $a0, $zero, 0x1
/* 0C00 */ addiu  $a1, $zero, 0x4
/* 0C04 */ jalr   $t9
/* 0C08 */ nop
/* 0C0C */ addu   $t4, $s1, $s0
/* 0C10 */ addiu  $s0, $s0, 0x1
/* 0C14 */ sll    $t5, $s0, 16
/* 0C18 */ sra    $s0, $t5, 16
/* 0C1C */ slti   $at, $s0, 0x6
/* 0C20 */ sb     $v0, 0x0($t4)
/* 0C24 */ bnez   $at, .LBF8
/* 0C28 */ lw     $gp, 0x30($sp)
/* 0C2C */ lw     $t9, GOT_bitTableSet($gp)
/* 0C30 */ addiu  $a0, $zero, 0x5E4
/* 0C34 */ or     $a1, $zero, $zero
/* 0C38 */ jalr   $t9
/* 0C3C */ nop
/* 0C40 */ lw     $t7, 0x44($sp)
/* 0C44 */ lw     $gp, 0x30($sp)
/* 0C48 */ lw     $a0, 0x48($sp)
/* 0C4C */ sh     $zero, 0x0($t7)
/* 0C50 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0C54 */ addiu  $a2, $zero, 0x19F
/* 0C58 */ or     $a3, $zero, $zero
/* 0C5C */ jalr   $t9
/* 0C60 */ or     $a1, $a0, $zero
/* 0C64 */ lw     $gp, 0x30($sp)
/* 0C68 */ lw     $a0, 0x48($sp)
/* 0C6C */ addiu  $a2, $zero, 0x166
/* 0C70 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0C74 */ or     $a3, $zero, $zero
/* 0C78 */ sw     $zero, 0x10($sp)
/* 0C7C */ sw     $zero, 0x14($sp)
/* 0C80 */ jalr   $t9
/* 0C84 */ or     $a1, $a0, $zero
/* 0C88 */ lw     $gp, 0x30($sp)
/* 0C8C */ sw     $zero, 0x10($sp)
/* 0C90 */ sw     $zero, 0x14($sp)
/* 0C94 */ lw     $s0, GOT_gDLL_amsfx($gp)
/* 0C98 */ sw     $zero, 0x18($sp)
/* 0C9C */ lw     $a0, 0x48($sp)
/* 0CA0 */ lw     $t8, 0x0($s0)
/* 0CA4 */ addiu  $a1, $zero, 0x78C
/* 0CA8 */ addiu  $a2, $zero, 0x7F
/* 0CAC */ lw     $t0, 0x0($t8)
/* 0CB0 */ or     $a3, $zero, $zero
/* 0CB4 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0CB8 */ jalr   $t9
/* 0CBC */ nop
/* 0CC0 */ lw     $t1, 0x0($s0)
/* 0CC4 */ sw     $zero, 0x10($sp)
/* 0CC8 */ sw     $zero, 0x14($sp)
/* 0CCC */ sw     $zero, 0x18($sp)
/* 0CD0 */ lw     $t2, 0x0($t1)
/* 0CD4 */ lw     $gp, 0x30($sp)
/* 0CD8 */ lw     $a0, 0x48($sp)
/* 0CDC */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 0CE0 */ addiu  $a1, $zero, 0x793
/* 0CE4 */ addiu  $a2, $zero, 0x7F
/* 0CE8 */ jalr   $t9
/* 0CEC */ or     $a3, $zero, $zero
/* 0CF0 */ lw     $gp, 0x30($sp)
/* 0CF4 */ lw     $at, GOT_data($gp)
/* 0CF8 */ sb     $zero, %lo(data_20)($at)
.LCFC:
/* 0CFC */ lw     $t9, GOT_bitTableGet($gp)
/* 0D00 */ lw     $s1, GOT_data($gp)
/* 0D04 */ lw     $s0, GOT_gDLL_amsfx($gp)
/* 0D08 */ addiu  $a0, $zero, 0x635
/* 0D0C */ jalr   $t9
/* 0D10 */ addiu  $s1, $s1, %lo(data_4)
/* 0D14 */ beqz   $v0, .LDC0
/* 0D18 */ lw     $gp, 0x30($sp)
/* 0D1C */ lw     $t3, 0x44($sp)
/* 0D20 */ lbu    $t4, 0x5($t3)
/* 0D24 */ bnez   $t4, .LDC0
/* 0D28 */ nop
/* 0D2C */ lw     $t5, 0x0($s0)
/* 0D30 */ sw     $zero, 0x10($sp)
/* 0D34 */ sw     $zero, 0x14($sp)
/* 0D38 */ sw     $zero, 0x18($sp)
/* 0D3C */ lw     $t6, 0x0($t5)
/* 0D40 */ lw     $a0, 0x48($sp)
/* 0D44 */ addiu  $a1, $zero, 0x96B
/* 0D48 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 0D4C */ addiu  $a2, $zero, 0x7F
/* 0D50 */ or     $a3, $zero, $zero
/* 0D54 */ jalr   $t9
/* 0D58 */ nop
/* 0D5C */ lw     $gp, 0x30($sp)
/* 0D60 */ or     $s0, $zero, $zero
.LD64:
/* 0D64 */ lw     $t9, GOT_mathRnd($gp)
/* 0D68 */ addiu  $a0, $zero, 0x1
/* 0D6C */ addiu  $a1, $zero, 0x4
/* 0D70 */ jalr   $t9
/* 0D74 */ nop
/* 0D78 */ addu   $t7, $s1, $s0
/* 0D7C */ addiu  $s0, $s0, 0x1
/* 0D80 */ sll    $t8, $s0, 16
/* 0D84 */ sra    $s0, $t8, 16
/* 0D88 */ slti   $at, $s0, 0x6
/* 0D8C */ sb     $v0, 0x0($t7)
/* 0D90 */ bnez   $at, .LD64
/* 0D94 */ lw     $gp, 0x30($sp)
/* 0D98 */ lw     $t9, GOT_bitTableSet($gp)
/* 0D9C */ addiu  $a0, $zero, 0x5E4
/* 0DA0 */ addiu  $a1, $zero, 0x1
/* 0DA4 */ jalr   $t9
/* 0DA8 */ nop
/* 0DAC */ lw     $t2, 0x44($sp)
/* 0DB0 */ lw     $gp, 0x30($sp)
/* 0DB4 */ addiu  $t1, $zero, 0x1
/* 0DB8 */ b      .LE08
/* 0DBC */ sb     $t1, 0x5($t2)
.LDC0:
/* 0DC0 */ lw     $t9, GOT_bitTableGet($gp)
/* 0DC4 */ addiu  $a0, $zero, 0x635
/* 0DC8 */ jalr   $t9
/* 0DCC */ nop
/* 0DD0 */ bnez   $v0, .LE08
/* 0DD4 */ lw     $gp, 0x30($sp)
/* 0DD8 */ lw     $t3, 0x44($sp)
/* 0DDC */ addiu  $at, $zero, 0x1
/* 0DE0 */ lbu    $t4, 0x5($t3)
/* 0DE4 */ bne    $t4, $at, .LE08
/* 0DE8 */ nop
/* 0DEC */ sb     $zero, 0x5($t3)
/* 0DF0 */ lw     $t9, GOT_bitTableSet($gp)
/* 0DF4 */ addiu  $a0, $zero, 0x5E4
/* 0DF8 */ or     $a1, $zero, $zero
/* 0DFC */ jalr   $t9
/* 0E00 */ nop
/* 0E04 */ lw     $gp, 0x30($sp)
.LE08:
/* 0E08 */ lw     $t9, GOT_bitTableGet($gp)
/* 0E0C */ addiu  $a0, $zero, 0x5E5
/* 0E10 */ jalr   $t9
/* 0E14 */ nop
/* 0E18 */ beqz   $v0, .LE4C
/* 0E1C */ lw     $gp, 0x30($sp)
/* 0E20 */ lw     $t6, 0x44($sp)
/* 0E24 */ addiu  $t5, $zero, 0x12C
/* 0E28 */ lui    $a1, 0x6
/* 0E2C */ sh     $t5, 0x0($t6)
/* 0E30 */ lw     $t9, GOT_objSendMessage($gp)
/* 0E34 */ lw     $a2, 0x48($sp)
/* 0E38 */ lw     $a0, 0x3C($sp)
/* 0E3C */ ori    $a1, $a1, 0x5
/* 0E40 */ jalr   $t9
/* 0E44 */ or     $a3, $zero, $zero
/* 0E48 */ lw     $gp, 0x30($sp)
.LE4C:
/* 0E4C */ lw     $t9, GOT_bitTableGet($gp)
/* 0E50 */ addiu  $a0, $zero, 0x7A1
/* 0E54 */ jalr   $t9
/* 0E58 */ nop
/* 0E5C */ beqz   $v0, .LEB8
/* 0E60 */ lw     $gp, 0x30($sp)
/* 0E64 */ lw     $s0, GOT_gDLL_gameplay($gp)
/* 0E68 */ lw     $t9, 0x48($sp)
/* 0E6C */ addiu  $a1, $zero, 0x6
/* 0E70 */ lw     $t7, 0x0($s0)
/* 0E74 */ lb     $a0, 0xAC($t9)
/* 0E78 */ lw     $t8, 0x0($t7)
/* 0E7C */ lw     $t9, 0x4C($t8)  # gDLL_gameplay[18]
/* 0E80 */ jalr   $t9
/* 0E84 */ nop
/* 0E88 */ bnez   $v0, .LEB8
/* 0E8C */ lw     $gp, 0x30($sp)
/* 0E90 */ lw     $t1, 0x0($s0)
/* 0E94 */ lw     $t0, 0x48($sp)
/* 0E98 */ addiu  $a1, $zero, 0x6
/* 0E9C */ lw     $t2, 0x0($t1)
/* 0EA0 */ addiu  $a2, $zero, 0x1
/* 0EA4 */ lb     $a0, 0xAC($t0)
/* 0EA8 */ lw     $t9, 0x50($t2)  # gDLL_gameplay[19]
/* 0EAC */ jalr   $t9
/* 0EB0 */ nop
/* 0EB4 */ lw     $gp, 0x30($sp)
.LEB8:
/* 0EB8 */ lw     $ra, 0x34($sp)
/* 0EBC */ lw     $s0, 0x28($sp)
/* 0EC0 */ lw     $s1, 0x2C($sp)
/* 0EC4 */ jr     $ra
/* 0EC8 */ addiu  $sp, $sp, 0x48

# act 3: as act 1 with a code of nine
glabel DFP_LevelContro_controlAct3
/* 0ECC */ lui    $gp, 0x0
/* 0ED0 */ ori    $gp, $gp, 0x0
/* 0ED4 */ nop
/* 0ED8 */ addiu  $sp, $sp, -0x48
/* 0EDC */ sw     $s2, 0x2C($sp)
/* 0EE0 */ or     $s2, $a0, $zero
/* 0EE4 */ sw     $ra, 0x34($sp)
/* 0EE8 */ sw     $gp, 0x30($sp)
/* 0EEC */ sw     $s1, 0x28($sp)
/* 0EF0 */ sw     $s0, 0x24($sp)
/* 0EF4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0EF8 */ lw     $t6, 0xB8($s2)
/* 0EFC */ jalr   $t9
/* 0F00 */ sw     $t6, 0x44($sp)
/* 0F04 */ lw     $gp, 0x30($sp)
/* 0F08 */ sw     $v0, 0x3C($sp)
/* 0F0C */ lw     $t7, GOT_data($gp)
/* 0F10 */ lbu    $t7, %lo(data_24)($t7)
/* 0F14 */ beqz   $t7, .L1118
/* 0F18 */ nop
/* 0F1C */ lw     $t9, GOT_bitTableSet($gp)
/* 0F20 */ addiu  $a0, $zero, 0x2D
/* 0F24 */ addiu  $a1, $zero, 0x1
/* 0F28 */ jalr   $t9
/* 0F2C */ nop
/* 0F30 */ lw     $gp, 0x30($sp)
/* 0F34 */ addiu  $a0, $zero, 0x1D7
/* 0F38 */ addiu  $a1, $zero, 0x1
/* 0F3C */ lw     $t9, GOT_bitTableSet($gp)
/* 0F40 */ jalr   $t9
/* 0F44 */ nop
/* 0F48 */ lw     $gp, 0x30($sp)
/* 0F4C */ addiu  $a0, $zero, 0x7BF
/* 0F50 */ addiu  $a1, $zero, 0x1
/* 0F54 */ lw     $t9, GOT_bitTableSet($gp)
/* 0F58 */ jalr   $t9
/* 0F5C */ nop
/* 0F60 */ lw     $a0, 0x3C($sp)
/* 0F64 */ lw     $gp, 0x30($sp)
/* 0F68 */ addiu  $a1, $zero, 0x14
/* 0F6C */ lw     $t8, 0x68($a0)
/* 0F70 */ lw     $t9, 0x0($t8)
/* 0F74 */ lw     $t9, 0x3C($t9)
/* 0F78 */ jalr   $t9
/* 0F7C */ nop
/* 0F80 */ lw     $gp, 0x30($sp)
/* 0F84 */ or     $s0, $zero, $zero
/* 0F88 */ lw     $s1, GOT_data($gp)
/* 0F8C */ addiu  $s1, $s1, %lo(data_4)
.LF90:
/* 0F90 */ lw     $t9, GOT_mathRnd($gp)
/* 0F94 */ addiu  $a0, $zero, 0x1
/* 0F98 */ addiu  $a1, $zero, 0x4
/* 0F9C */ jalr   $t9
/* 0FA0 */ nop
/* 0FA4 */ addu   $t0, $s1, $s0
/* 0FA8 */ addiu  $s0, $s0, 0x1
/* 0FAC */ sll    $t1, $s0, 16
/* 0FB0 */ sra    $s0, $t1, 16
/* 0FB4 */ slti   $at, $s0, 0x9
/* 0FB8 */ sb     $v0, 0x0($t0)
/* 0FBC */ bnez   $at, .LF90
/* 0FC0 */ lw     $gp, 0x30($sp)
/* 0FC4 */ lw     $t9, GOT_bitTableSet($gp)
/* 0FC8 */ addiu  $a0, $zero, 0x5E4
/* 0FCC */ or     $a1, $zero, $zero
/* 0FD0 */ jalr   $t9
/* 0FD4 */ nop
/* 0FD8 */ lw     $gp, 0x30($sp)
/* 0FDC */ addiu  $a0, $zero, 0x5E7
/* 0FE0 */ addiu  $a1, $zero, 0x1
/* 0FE4 */ lw     $t9, GOT_bitTableSet($gp)
/* 0FE8 */ jalr   $t9
/* 0FEC */ nop
/* 0FF0 */ lw     $gp, 0x30($sp)
/* 0FF4 */ addiu  $a0, $zero, 0x5E8
/* 0FF8 */ addiu  $a1, $zero, 0x1
/* 0FFC */ lw     $t9, GOT_bitTableSet($gp)
/* 1000 */ jalr   $t9
/* 1004 */ nop
/* 1008 */ lw     $gp, 0x30($sp)
/* 100C */ addiu  $a0, $zero, 0x76D
/* 1010 */ addiu  $a1, $zero, 0x1
/* 1014 */ lw     $t9, GOT_bitTableSet($gp)
/* 1018 */ jalr   $t9
/* 101C */ nop
/* 1020 */ lw     $gp, 0x30($sp)
/* 1024 */ addiu  $a0, $zero, 0x792
/* 1028 */ addiu  $a1, $zero, 0x1
/* 102C */ lw     $t9, GOT_bitTableSet($gp)
/* 1030 */ jalr   $t9
/* 1034 */ nop
/* 1038 */ lw     $gp, 0x30($sp)
/* 103C */ or     $a0, $s2, $zero
/* 1040 */ or     $a1, $s2, $zero
/* 1044 */ lw     $t9, GOT_envFxActionStart($gp)
/* 1048 */ addiu  $a2, $zero, 0x19F
/* 104C */ or     $a3, $zero, $zero
/* 1050 */ jalr   $t9
/* 1054 */ nop
/* 1058 */ lw     $gp, 0x30($sp)
/* 105C */ or     $a0, $s2, $zero
/* 1060 */ or     $a1, $s2, $zero
/* 1064 */ lw     $t9, GOT_envFxActionStart($gp)
/* 1068 */ addiu  $a2, $zero, 0x1A0
/* 106C */ or     $a3, $zero, $zero
/* 1070 */ jalr   $t9
/* 1074 */ nop
/* 1078 */ lw     $gp, 0x30($sp)
/* 107C */ or     $a0, $s2, $zero
/* 1080 */ or     $a1, $s2, $zero
/* 1084 */ lw     $t9, GOT_envLightFxStart($gp)
/* 1088 */ addiu  $a2, $zero, 0x166
/* 108C */ or     $a3, $zero, $zero
/* 1090 */ sw     $zero, 0x10($sp)
/* 1094 */ jalr   $t9
/* 1098 */ sw     $zero, 0x14($sp)
/* 109C */ lw     $gp, 0x30($sp)
/* 10A0 */ sw     $zero, 0x10($sp)
/* 10A4 */ sw     $zero, 0x14($sp)
/* 10A8 */ lw     $s0, GOT_gDLL_amsfx($gp)
/* 10AC */ sw     $zero, 0x18($sp)
/* 10B0 */ or     $a0, $s2, $zero
/* 10B4 */ lw     $t3, 0x0($s0)
/* 10B8 */ addiu  $a1, $zero, 0x78C
/* 10BC */ addiu  $a2, $zero, 0x7F
/* 10C0 */ lw     $t4, 0x0($t3)
/* 10C4 */ or     $a3, $zero, $zero
/* 10C8 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 10CC */ jalr   $t9
/* 10D0 */ nop
/* 10D4 */ lw     $t5, 0x0($s0)
/* 10D8 */ sw     $zero, 0x10($sp)
/* 10DC */ sw     $zero, 0x14($sp)
/* 10E0 */ sw     $zero, 0x18($sp)
/* 10E4 */ lw     $t6, 0x0($t5)
/* 10E8 */ lw     $gp, 0x30($sp)
/* 10EC */ or     $a0, $s2, $zero
/* 10F0 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 10F4 */ addiu  $a1, $zero, 0x793
/* 10F8 */ addiu  $a2, $zero, 0x7F
/* 10FC */ jalr   $t9
/* 1100 */ or     $a3, $zero, $zero
/* 1104 */ lw     $gp, 0x30($sp)
/* 1108 */ lw     $t7, 0x44($sp)
/* 110C */ lw     $at, GOT_data($gp)
/* 1110 */ sh     $zero, 0x0($t7)
/* 1114 */ sb     $zero, %lo(data_24)($at)
.L1118:
/* 1118 */ lw     $t9, GOT_bitTableGet($gp)
/* 111C */ lw     $s1, GOT_data($gp)
/* 1120 */ lw     $s0, GOT_gDLL_amsfx($gp)
/* 1124 */ addiu  $a0, $zero, 0x635
/* 1128 */ jalr   $t9
/* 112C */ addiu  $s1, $s1, %lo(data_4)
/* 1130 */ beqz   $v0, .L11DC
/* 1134 */ lw     $gp, 0x30($sp)
/* 1138 */ lw     $t8, 0x44($sp)
/* 113C */ lbu    $t0, 0x5($t8)
/* 1140 */ bnez   $t0, .L11DC
/* 1144 */ nop
/* 1148 */ lw     $t1, 0x0($s0)
/* 114C */ sw     $zero, 0x10($sp)
/* 1150 */ sw     $zero, 0x14($sp)
/* 1154 */ sw     $zero, 0x18($sp)
/* 1158 */ lw     $t2, 0x0($t1)
/* 115C */ or     $a0, $s2, $zero
/* 1160 */ addiu  $a1, $zero, 0x96B
/* 1164 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 1168 */ addiu  $a2, $zero, 0x7F
/* 116C */ or     $a3, $zero, $zero
/* 1170 */ jalr   $t9
/* 1174 */ nop
/* 1178 */ lw     $gp, 0x30($sp)
/* 117C */ or     $s0, $zero, $zero
.L1180:
/* 1180 */ lw     $t9, GOT_mathRnd($gp)
/* 1184 */ addiu  $a0, $zero, 0x1
/* 1188 */ addiu  $a1, $zero, 0x4
/* 118C */ jalr   $t9
/* 1190 */ nop
/* 1194 */ addu   $t3, $s1, $s0
/* 1198 */ addiu  $s0, $s0, 0x1
/* 119C */ sll    $t4, $s0, 16
/* 11A0 */ sra    $s0, $t4, 16
/* 11A4 */ slti   $at, $s0, 0x9
/* 11A8 */ sb     $v0, 0x0($t3)
/* 11AC */ bnez   $at, .L1180
/* 11B0 */ lw     $gp, 0x30($sp)
/* 11B4 */ lw     $t9, GOT_bitTableSet($gp)
/* 11B8 */ addiu  $a0, $zero, 0x5E4
/* 11BC */ addiu  $a1, $zero, 0x1
/* 11C0 */ jalr   $t9
/* 11C4 */ nop
/* 11C8 */ lw     $t7, 0x44($sp)
/* 11CC */ lw     $gp, 0x30($sp)
/* 11D0 */ addiu  $t6, $zero, 0x1
/* 11D4 */ b      .L1224
/* 11D8 */ sb     $t6, 0x5($t7)
.L11DC:
/* 11DC */ lw     $t9, GOT_bitTableGet($gp)
/* 11E0 */ addiu  $a0, $zero, 0x635
/* 11E4 */ jalr   $t9
/* 11E8 */ nop
/* 11EC */ bnez   $v0, .L1224
/* 11F0 */ lw     $gp, 0x30($sp)
/* 11F4 */ lw     $t8, 0x44($sp)
/* 11F8 */ addiu  $at, $zero, 0x1
/* 11FC */ lbu    $t0, 0x5($t8)
/* 1200 */ bne    $t0, $at, .L1224
/* 1204 */ nop
/* 1208 */ sb     $zero, 0x5($t8)
/* 120C */ lw     $t9, GOT_bitTableSet($gp)
/* 1210 */ addiu  $a0, $zero, 0x5E4
/* 1214 */ or     $a1, $zero, $zero
/* 1218 */ jalr   $t9
/* 121C */ nop
/* 1220 */ lw     $gp, 0x30($sp)
.L1224:
/* 1224 */ lw     $t9, GOT_bitTableGet($gp)
/* 1228 */ addiu  $a0, $zero, 0x5E5
/* 122C */ jalr   $t9
/* 1230 */ nop
/* 1234 */ beqz   $v0, .L1268
/* 1238 */ lw     $gp, 0x30($sp)
/* 123C */ lw     $t2, 0x44($sp)
/* 1240 */ addiu  $t1, $zero, 0x12C
/* 1244 */ lui    $a1, 0x6
/* 1248 */ sh     $t1, 0x0($t2)
/* 124C */ lw     $t9, GOT_objSendMessage($gp)
/* 1250 */ lw     $a0, 0x3C($sp)
/* 1254 */ ori    $a1, $a1, 0x5
/* 1258 */ or     $a2, $s2, $zero
/* 125C */ jalr   $t9
/* 1260 */ or     $a3, $zero, $zero
/* 1264 */ lw     $gp, 0x30($sp)
.L1268:
/* 1268 */ lw     $t9, GOT_bitTableGet($gp)
/* 126C */ addiu  $a0, $zero, 0x7A1
/* 1270 */ jalr   $t9
/* 1274 */ nop
/* 1278 */ beqz   $v0, .L12CC
/* 127C */ lw     $gp, 0x30($sp)
/* 1280 */ lw     $s0, GOT_gDLL_gameplay($gp)
/* 1284 */ lb     $a0, 0xAC($s2)
/* 1288 */ addiu  $a1, $zero, 0x6
/* 128C */ lw     $t9, 0x0($s0)
/* 1290 */ lw     $t3, 0x0($t9)
/* 1294 */ lw     $t9, 0x4C($t3)  # gDLL_gameplay[18]
/* 1298 */ jalr   $t9
/* 129C */ nop
/* 12A0 */ bnez   $v0, .L12CC
/* 12A4 */ lw     $gp, 0x30($sp)
/* 12A8 */ lw     $t4, 0x0($s0)
/* 12AC */ lb     $a0, 0xAC($s2)
/* 12B0 */ addiu  $a1, $zero, 0x6
/* 12B4 */ lw     $t5, 0x0($t4)
/* 12B8 */ addiu  $a2, $zero, 0x1
/* 12BC */ lw     $t9, 0x50($t5)  # gDLL_gameplay[19]
/* 12C0 */ jalr   $t9
/* 12C4 */ nop
/* 12C8 */ lw     $gp, 0x30($sp)
.L12CC:
/* 12CC */ lw     $ra, 0x34($sp)
/* 12D0 */ lw     $s0, 0x24($sp)
/* 12D4 */ lw     $s1, 0x28($sp)
/* 12D8 */ lw     $s2, 0x2C($sp)
/* 12DC */ jr     $ra
/* 12E0 */ addiu  $sp, $sp, 0x48
/* 12E4 */ nop
/* 12E8 */ nop
/* 12EC */ nop

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x01020300
    .word 0x00000000
    .word 0x00000000
data_10:
    .word 0x00000000
data_14:
    .word 0x00820000
data_18:
    .word 0x00000000
data_1C:
    .word 0x01000000
data_20:
    .word 0x01000000
data_24:
    .word 0x01000000
    .word 0x00000000
    .word 0x00000000
