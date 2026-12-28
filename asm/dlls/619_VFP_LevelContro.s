# DLL 619 (id 0x819A): VFP_LevelContro (objects: VFP_LevelContro)
# text 0xB50, rodata 0x10, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   VFP_LevelContro_ctor
dll_dtor   VFP_LevelContro_dtor
dll_export VFP_LevelContro_setup  # 0
dll_export VFP_LevelContro_control  # 1
dll_export VFP_LevelContro_update  # 2
dll_export VFP_LevelContro_print  # 3
dll_export VFP_LevelContro_free  # 4
dll_export VFP_LevelContro_getModelFlags  # 5
dll_export VFP_LevelContro_getStateSize  # 6
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import gDLL_gameplay, 0x14
got_import envFxActionStart, 0x18
got_import envLightFxStart, 0x1C
got_import objGetPlayer, 0x20
got_import trackGetMapAt, 0x24
got_import diPrintf, 0x28
got_import D_8008C958, 0x2C
got_import bitTableSet, 0x30
got_import objFreeObjectType, 0x34
got_import bitTableGet, 0x38
dll_gp_relocs
    .word VFP_LevelContro_setup
    .word VFP_LevelContro_control
    .word VFP_LevelContro_free
    .word VFP_LevelContro_controlAct1
    .word VFP_LevelContro_controlAct2
    .word VFP_LevelContro_controlAct3
dll_data_relocs
dll_got_end

dll_text

glabel VFP_LevelContro_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel VFP_LevelContro_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel VFP_LevelContro_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x1C($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x24($sp)
/* 0034 */ sw     $gp, 0x20($sp)
/* 0038 */ sw     $a1, 0x2C($sp)
/* 003C */ sw     $a2, 0x30($sp)
/* 0040 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0044 */ or     $a0, $s0, $zero
/* 0048 */ addiu  $a1, $zero, 0xA
/* 004C */ jalr   $t9
/* 0050 */ nop
/* 0054 */ lw     $gp, 0x20($sp)
/* 0058 */ lb     $a0, 0xAC($s0)
/* 005C */ addiu  $a1, $zero, 0x1
/* 0060 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 0064 */ lw     $t6, 0x0($t6)
/* 0068 */ lw     $t7, 0x0($t6)
/* 006C */ lw     $t9, 0x44($t7)  # gDLL_gameplay[16]
/* 0070 */ jalr   $t9
/* 0074 */ nop
/* 0078 */ lw     $gp, 0x20($sp)
/* 007C */ lb     $a0, 0xAC($s0)
/* 0080 */ lw     $t8, GOT_gDLL_gameplay($gp)
/* 0084 */ lw     $t8, 0x0($t8)
/* 0088 */ lw     $t0, 0x0($t8)
/* 008C */ lw     $t9, 0x40($t0)  # gDLL_gameplay[15]
/* 0090 */ jalr   $t9
/* 0094 */ nop
/* 0098 */ beqz   $v0, .LC4
/* 009C */ lw     $gp, 0x20($sp)
/* 00A0 */ addiu  $at, $zero, 0x1
/* 00A4 */ beq    $v0, $at, .L230
/* 00A8 */ addiu  $at, $zero, 0x2
/* 00AC */ beq    $v0, $at, .L230
/* 00B0 */ addiu  $at, $zero, 0x3
/* 00B4 */ beq    $v0, $at, .L124
/* 00B8 */ or     $a0, $s0, $zero
/* 00BC */ b      .L234
/* 00C0 */ lhu    $t1, 0xB0($s0)
.LC4:
/* 00C4 */ lw     $t9, GOT_envFxActionStart($gp)
/* 00C8 */ or     $a0, $s0, $zero
/* 00CC */ or     $a1, $s0, $zero
/* 00D0 */ addiu  $a2, $zero, 0x105
/* 00D4 */ jalr   $t9
/* 00D8 */ or     $a3, $zero, $zero
/* 00DC */ lw     $gp, 0x20($sp)
/* 00E0 */ or     $a0, $s0, $zero
/* 00E4 */ or     $a1, $s0, $zero
/* 00E8 */ lw     $t9, GOT_envFxActionStart($gp)
/* 00EC */ addiu  $a2, $zero, 0x106
/* 00F0 */ or     $a3, $zero, $zero
/* 00F4 */ jalr   $t9
/* 00F8 */ nop
/* 00FC */ lw     $gp, 0x20($sp)
/* 0100 */ or     $a0, $s0, $zero
/* 0104 */ or     $a1, $s0, $zero
/* 0108 */ lw     $t9, GOT_envFxActionStart($gp)
/* 010C */ addiu  $a2, $zero, 0x107
/* 0110 */ or     $a3, $zero, $zero
/* 0114 */ jalr   $t9
/* 0118 */ nop
/* 011C */ b      .L230
/* 0120 */ lw     $gp, 0x20($sp)
.L124:
/* 0124 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0128 */ or     $a1, $s0, $zero
/* 012C */ addiu  $a2, $zero, 0x105
/* 0130 */ jalr   $t9
/* 0134 */ or     $a3, $zero, $zero
/* 0138 */ lw     $gp, 0x20($sp)
/* 013C */ or     $a0, $s0, $zero
/* 0140 */ or     $a1, $s0, $zero
/* 0144 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0148 */ addiu  $a2, $zero, 0x106
/* 014C */ or     $a3, $zero, $zero
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lw     $gp, 0x20($sp)
/* 015C */ or     $a0, $s0, $zero
/* 0160 */ or     $a1, $s0, $zero
/* 0164 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0168 */ addiu  $a2, $zero, 0x107
/* 016C */ or     $a3, $zero, $zero
/* 0170 */ jalr   $t9
/* 0174 */ nop
/* 0178 */ lw     $gp, 0x20($sp)
/* 017C */ or     $a0, $s0, $zero
/* 0180 */ or     $a1, $s0, $zero
/* 0184 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0188 */ addiu  $a2, $zero, 0x166
/* 018C */ or     $a3, $zero, $zero
/* 0190 */ sw     $zero, 0x10($sp)
/* 0194 */ jalr   $t9
/* 0198 */ sw     $zero, 0x14($sp)
/* 019C */ lw     $gp, 0x20($sp)
/* 01A0 */ or     $a0, $s0, $zero
/* 01A4 */ or     $a1, $s0, $zero
/* 01A8 */ lw     $t9, GOT_envLightFxStart($gp)
/* 01AC */ addiu  $a2, $zero, 0x167
/* 01B0 */ or     $a3, $zero, $zero
/* 01B4 */ sw     $zero, 0x10($sp)
/* 01B8 */ jalr   $t9
/* 01BC */ sw     $zero, 0x14($sp)
/* 01C0 */ lw     $gp, 0x20($sp)
/* 01C4 */ or     $a0, $s0, $zero
/* 01C8 */ or     $a1, $s0, $zero
/* 01CC */ lw     $t9, GOT_envLightFxStart($gp)
/* 01D0 */ addiu  $a2, $zero, 0x168
/* 01D4 */ or     $a3, $zero, $zero
/* 01D8 */ sw     $zero, 0x10($sp)
/* 01DC */ jalr   $t9
/* 01E0 */ sw     $zero, 0x14($sp)
/* 01E4 */ lw     $gp, 0x20($sp)
/* 01E8 */ or     $a0, $s0, $zero
/* 01EC */ or     $a1, $s0, $zero
/* 01F0 */ lw     $t9, GOT_envLightFxStart($gp)
/* 01F4 */ addiu  $a2, $zero, 0x169
/* 01F8 */ or     $a3, $zero, $zero
/* 01FC */ sw     $zero, 0x10($sp)
/* 0200 */ jalr   $t9
/* 0204 */ sw     $zero, 0x14($sp)
/* 0208 */ lw     $gp, 0x20($sp)
/* 020C */ or     $a0, $s0, $zero
/* 0210 */ or     $a1, $s0, $zero
/* 0214 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0218 */ addiu  $a2, $zero, 0x174
/* 021C */ or     $a3, $zero, $zero
/* 0220 */ sw     $zero, 0x10($sp)
/* 0224 */ jalr   $t9
/* 0228 */ sw     $zero, 0x14($sp)
/* 022C */ lw     $gp, 0x20($sp)
.L230:
/* 0230 */ lhu    $t1, 0xB0($s0)
.L234:
/* 0234 */ ori    $t2, $t1, 0x6000
/* 0238 */ sh     $t2, 0xB0($s0)
/* 023C */ lw     $ra, 0x24($sp)
/* 0240 */ lw     $s0, 0x1C($sp)
/* 0244 */ jr     $ra
/* 0248 */ addiu  $sp, $sp, 0x28

# export 1
glabel VFP_LevelContro_control
/* 024C */ lui    $gp, 0x0
/* 0250 */ ori    $gp, $gp, 0x0
/* 0254 */ nop
/* 0258 */ addiu  $sp, $sp, -0x28
/* 025C */ sw     $s0, 0x1C($sp)
/* 0260 */ or     $s0, $a0, $zero
/* 0264 */ sw     $ra, 0x24($sp)
/* 0268 */ sw     $gp, 0x20($sp)
/* 026C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0270 */ jalr   $t9
/* 0274 */ nop
/* 0278 */ lw     $gp, 0x20($sp)
/* 027C */ lwc1   $f12, 0xC($v0)
/* 0280 */ lwc1   $f14, 0x14($v0)
/* 0284 */ lw     $t9, GOT_trackGetMapAt($gp)
/* 0288 */ jalr   $t9
/* 028C */ nop
/* 0290 */ lw     $gp, 0x20($sp)
/* 0294 */ lb     $a0, 0xAC($s0)
/* 0298 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 029C */ lw     $t6, 0x0($t6)
/* 02A0 */ lw     $t7, 0x0($t6)
/* 02A4 */ lw     $t9, 0x40($t7)  # gDLL_gameplay[15]
/* 02A8 */ jalr   $t9
/* 02AC */ nop
/* 02B0 */ lw     $gp, 0x20($sp)
/* 02B4 */ or     $a1, $v0, $zero
/* 02B8 */ lw     $t9, GOT_diPrintf($gp)
/* 02BC */ lw     $a0, GOT_ro($gp)
/* 02C0 */ jalr   $t9
/* 02C4 */ addiu  $a0, $a0, %lo(ro_0)
/* 02C8 */ lw     $gp, 0x20($sp)
/* 02CC */ lb     $a0, 0xAC($s0)
/* 02D0 */ lw     $t8, GOT_gDLL_gameplay($gp)
/* 02D4 */ lw     $t8, 0x0($t8)
/* 02D8 */ lw     $t0, 0x0($t8)
/* 02DC */ lw     $t9, 0x40($t0)  # gDLL_gameplay[15]
/* 02E0 */ jalr   $t9
/* 02E4 */ nop
/* 02E8 */ beqz   $v0, .L850
/* 02EC */ lw     $gp, 0x20($sp)
/* 02F0 */ addiu  $at, $zero, 0x1
/* 02F4 */ beq    $v0, $at, .L314
/* 02F8 */ addiu  $at, $zero, 0x2
/* 02FC */ beq    $v0, $at, .L4C0
/* 0300 */ addiu  $at, $zero, 0x3
/* 0304 */ beq    $v0, $at, .L69C
/* 0308 */ nop
/* 030C */ b      .L854
/* 0310 */ lw     $ra, 0x24($sp)
.L314:
/* 0314 */ lw     $v0, GOT_data($gp)
/* 0318 */ lh     $v0, %lo(data_0)($v0)
/* 031C */ beqz   $v0, .L4A4
/* 0320 */ nop
/* 0324 */ lw     $at, GOT_D_8008C958($gp)
/* 0328 */ or     $a0, $s0, $zero
/* 032C */ or     $a1, $s0, $zero
/* 0330 */ lwc1   $f4, 0x0($at)
/* 0334 */ lw     $at, GOT_data($gp)
/* 0338 */ addiu  $a2, $zero, 0x105
/* 033C */ trunc.w.s $f6, $f4
/* 0340 */ mfc1   $t4, $f6
/* 0344 */ nop
/* 0348 */ subu   $v0, $v0, $t4
/* 034C */ sll    $t5, $v0, 16
/* 0350 */ sra    $t6, $t5, 16
/* 0354 */ bgtz   $t6, .L4A4
/* 0358 */ sh     $t6, %lo(data_0)($at)
/* 035C */ lw     $t9, GOT_envFxActionStart($gp)
/* 0360 */ lw     $at, GOT_data($gp)
/* 0364 */ or     $a3, $zero, $zero
/* 0368 */ jalr   $t9
/* 036C */ sh     $zero, %lo(data_0)($at)
/* 0370 */ lw     $gp, 0x20($sp)
/* 0374 */ or     $a0, $s0, $zero
/* 0378 */ or     $a1, $s0, $zero
/* 037C */ lw     $t9, GOT_envFxActionStart($gp)
/* 0380 */ addiu  $a2, $zero, 0x106
/* 0384 */ or     $a3, $zero, $zero
/* 0388 */ jalr   $t9
/* 038C */ nop
/* 0390 */ lw     $gp, 0x20($sp)
/* 0394 */ or     $a0, $s0, $zero
/* 0398 */ or     $a1, $s0, $zero
/* 039C */ lw     $t9, GOT_envFxActionStart($gp)
/* 03A0 */ addiu  $a2, $zero, 0x107
/* 03A4 */ or     $a3, $zero, $zero
/* 03A8 */ jalr   $t9
/* 03AC */ nop
/* 03B0 */ lw     $gp, 0x20($sp)
/* 03B4 */ or     $a0, $s0, $zero
/* 03B8 */ or     $a1, $s0, $zero
/* 03BC */ lw     $t9, GOT_envLightFxStart($gp)
/* 03C0 */ addiu  $a2, $zero, 0x166
/* 03C4 */ or     $a3, $zero, $zero
/* 03C8 */ sw     $zero, 0x10($sp)
/* 03CC */ jalr   $t9
/* 03D0 */ sw     $zero, 0x14($sp)
/* 03D4 */ lw     $gp, 0x20($sp)
/* 03D8 */ or     $a0, $s0, $zero
/* 03DC */ or     $a1, $s0, $zero
/* 03E0 */ lw     $t9, GOT_envLightFxStart($gp)
/* 03E4 */ addiu  $a2, $zero, 0x167
/* 03E8 */ or     $a3, $zero, $zero
/* 03EC */ sw     $zero, 0x10($sp)
/* 03F0 */ jalr   $t9
/* 03F4 */ sw     $zero, 0x14($sp)
/* 03F8 */ lw     $gp, 0x20($sp)
/* 03FC */ or     $a0, $s0, $zero
/* 0400 */ or     $a1, $s0, $zero
/* 0404 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0408 */ addiu  $a2, $zero, 0x168
/* 040C */ or     $a3, $zero, $zero
/* 0410 */ sw     $zero, 0x10($sp)
/* 0414 */ jalr   $t9
/* 0418 */ sw     $zero, 0x14($sp)
/* 041C */ lw     $gp, 0x20($sp)
/* 0420 */ or     $a0, $s0, $zero
/* 0424 */ or     $a1, $s0, $zero
/* 0428 */ lw     $t9, GOT_envLightFxStart($gp)
/* 042C */ addiu  $a2, $zero, 0x169
/* 0430 */ or     $a3, $zero, $zero
/* 0434 */ sw     $zero, 0x10($sp)
/* 0438 */ jalr   $t9
/* 043C */ sw     $zero, 0x14($sp)
/* 0440 */ lw     $gp, 0x20($sp)
/* 0444 */ or     $a0, $s0, $zero
/* 0448 */ or     $a1, $s0, $zero
/* 044C */ lw     $t9, GOT_envLightFxStart($gp)
/* 0450 */ addiu  $a2, $zero, 0x174
/* 0454 */ or     $a3, $zero, $zero
/* 0458 */ sw     $zero, 0x10($sp)
/* 045C */ jalr   $t9
/* 0460 */ sw     $zero, 0x14($sp)
/* 0464 */ lw     $gp, 0x20($sp)
/* 0468 */ or     $a0, $s0, $zero
/* 046C */ or     $a1, $s0, $zero
/* 0470 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0474 */ addiu  $a2, $zero, 0x178
/* 0478 */ or     $a3, $zero, $zero
/* 047C */ sw     $zero, 0x10($sp)
/* 0480 */ jalr   $t9
/* 0484 */ sw     $zero, 0x14($sp)
/* 0488 */ lw     $gp, 0x20($sp)
/* 048C */ addiu  $a0, $zero, 0x123
/* 0490 */ addiu  $a1, $zero, 0x1
/* 0494 */ lw     $t9, GOT_bitTableSet($gp)
/* 0498 */ jalr   $t9
/* 049C */ nop
/* 04A0 */ lw     $gp, 0x20($sp)
.L4A4:
/* 04A4 */ lw     $t9, GOT_text($gp)
/* 04A8 */ or     $a0, $s0, $zero
/* 04AC */ addiu  $t9, $t9, %lo(VFP_LevelContro_controlAct1)
/* 04B0 */ jalr   $t9
/* 04B4 */ nop
/* 04B8 */ b      .L850
/* 04BC */ lw     $gp, 0x20($sp)
.L4C0:
/* 04C0 */ lw     $v0, GOT_data($gp)
/* 04C4 */ lh     $v0, %lo(data_0)($v0)
/* 04C8 */ beqz   $v0, .L680
/* 04CC */ nop
/* 04D0 */ lw     $at, GOT_D_8008C958($gp)
/* 04D4 */ addiu  $a0, $zero, 0x4E9
/* 04D8 */ lwc1   $f8, 0x0($at)
/* 04DC */ lw     $at, GOT_data($gp)
/* 04E0 */ trunc.w.s $f10, $f8
/* 04E4 */ mfc1   $t9, $f10
/* 04E8 */ nop
/* 04EC */ subu   $v0, $v0, $t9
/* 04F0 */ sll    $t1, $v0, 16
/* 04F4 */ sra    $t2, $t1, 16
/* 04F8 */ bgtz   $t2, .L680
/* 04FC */ sh     $t2, %lo(data_0)($at)
/* 0500 */ lw     $t9, GOT_bitTableSet($gp)
/* 0504 */ lw     $at, GOT_data($gp)
/* 0508 */ addiu  $a1, $zero, 0x1
/* 050C */ jalr   $t9
/* 0510 */ sh     $zero, %lo(data_0)($at)
/* 0514 */ lw     $gp, 0x20($sp)
/* 0518 */ or     $a0, $s0, $zero
/* 051C */ or     $a1, $s0, $zero
/* 0520 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0524 */ addiu  $a2, $zero, 0x105
/* 0528 */ or     $a3, $zero, $zero
/* 052C */ jalr   $t9
/* 0530 */ nop
/* 0534 */ lw     $gp, 0x20($sp)
/* 0538 */ or     $a0, $s0, $zero
/* 053C */ or     $a1, $s0, $zero
/* 0540 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0544 */ addiu  $a2, $zero, 0x106
/* 0548 */ or     $a3, $zero, $zero
/* 054C */ jalr   $t9
/* 0550 */ nop
/* 0554 */ lw     $gp, 0x20($sp)
/* 0558 */ or     $a0, $s0, $zero
/* 055C */ or     $a1, $s0, $zero
/* 0560 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0564 */ addiu  $a2, $zero, 0x107
/* 0568 */ or     $a3, $zero, $zero
/* 056C */ jalr   $t9
/* 0570 */ nop
/* 0574 */ lw     $gp, 0x20($sp)
/* 0578 */ or     $a0, $s0, $zero
/* 057C */ or     $a1, $s0, $zero
/* 0580 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0584 */ addiu  $a2, $zero, 0x166
/* 0588 */ or     $a3, $zero, $zero
/* 058C */ sw     $zero, 0x10($sp)
/* 0590 */ jalr   $t9
/* 0594 */ sw     $zero, 0x14($sp)
/* 0598 */ lw     $gp, 0x20($sp)
/* 059C */ or     $a0, $s0, $zero
/* 05A0 */ or     $a1, $s0, $zero
/* 05A4 */ lw     $t9, GOT_envLightFxStart($gp)
/* 05A8 */ addiu  $a2, $zero, 0x167
/* 05AC */ or     $a3, $zero, $zero
/* 05B0 */ sw     $zero, 0x10($sp)
/* 05B4 */ jalr   $t9
/* 05B8 */ sw     $zero, 0x14($sp)
/* 05BC */ lw     $gp, 0x20($sp)
/* 05C0 */ or     $a0, $s0, $zero
/* 05C4 */ or     $a1, $s0, $zero
/* 05C8 */ lw     $t9, GOT_envLightFxStart($gp)
/* 05CC */ addiu  $a2, $zero, 0x168
/* 05D0 */ or     $a3, $zero, $zero
/* 05D4 */ sw     $zero, 0x10($sp)
/* 05D8 */ jalr   $t9
/* 05DC */ sw     $zero, 0x14($sp)
/* 05E0 */ lw     $gp, 0x20($sp)
/* 05E4 */ or     $a0, $s0, $zero
/* 05E8 */ or     $a1, $s0, $zero
/* 05EC */ lw     $t9, GOT_envLightFxStart($gp)
/* 05F0 */ addiu  $a2, $zero, 0x169
/* 05F4 */ or     $a3, $zero, $zero
/* 05F8 */ sw     $zero, 0x10($sp)
/* 05FC */ jalr   $t9
/* 0600 */ sw     $zero, 0x14($sp)
/* 0604 */ lw     $gp, 0x20($sp)
/* 0608 */ or     $a0, $s0, $zero
/* 060C */ or     $a1, $s0, $zero
/* 0610 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0614 */ addiu  $a2, $zero, 0x174
/* 0618 */ or     $a3, $zero, $zero
/* 061C */ sw     $zero, 0x10($sp)
/* 0620 */ jalr   $t9
/* 0624 */ sw     $zero, 0x14($sp)
/* 0628 */ lw     $gp, 0x20($sp)
/* 062C */ or     $a0, $s0, $zero
/* 0630 */ or     $a1, $s0, $zero
/* 0634 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0638 */ addiu  $a2, $zero, 0x178
/* 063C */ or     $a3, $zero, $zero
/* 0640 */ sw     $zero, 0x10($sp)
/* 0644 */ jalr   $t9
/* 0648 */ sw     $zero, 0x14($sp)
/* 064C */ lw     $gp, 0x20($sp)
/* 0650 */ addiu  $a0, $zero, 0x83B
/* 0654 */ addiu  $a1, $zero, 0x1
/* 0658 */ lw     $t9, GOT_bitTableSet($gp)
/* 065C */ jalr   $t9
/* 0660 */ nop
/* 0664 */ lw     $gp, 0x20($sp)
/* 0668 */ addiu  $a0, $zero, 0x22B
/* 066C */ addiu  $a1, $zero, 0x1
/* 0670 */ lw     $t9, GOT_bitTableSet($gp)
/* 0674 */ jalr   $t9
/* 0678 */ nop
/* 067C */ lw     $gp, 0x20($sp)
.L680:
/* 0680 */ lw     $t9, GOT_text($gp)
/* 0684 */ or     $a0, $s0, $zero
/* 0688 */ addiu  $t9, $t9, %lo(VFP_LevelContro_controlAct2)
/* 068C */ jalr   $t9
/* 0690 */ nop
/* 0694 */ b      .L850
/* 0698 */ lw     $gp, 0x20($sp)
.L69C:
/* 069C */ lw     $v0, GOT_data($gp)
/* 06A0 */ lh     $v0, %lo(data_0)($v0)
/* 06A4 */ beqz   $v0, .L838
/* 06A8 */ nop
/* 06AC */ lw     $at, GOT_D_8008C958($gp)
/* 06B0 */ addiu  $a0, $zero, 0x4E9
/* 06B4 */ lwc1   $f16, 0x0($at)
/* 06B8 */ lw     $at, GOT_data($gp)
/* 06BC */ trunc.w.s $f18, $f16
/* 06C0 */ mfc1   $t6, $f18
/* 06C4 */ nop
/* 06C8 */ subu   $v0, $v0, $t6
/* 06CC */ sll    $t7, $v0, 16
/* 06D0 */ sra    $t8, $t7, 16
/* 06D4 */ bgtz   $t8, .L838
/* 06D8 */ sh     $t8, %lo(data_0)($at)
/* 06DC */ lw     $t9, GOT_bitTableSet($gp)
/* 06E0 */ lw     $at, GOT_data($gp)
/* 06E4 */ addiu  $a1, $zero, 0x1
/* 06E8 */ jalr   $t9
/* 06EC */ sh     $zero, %lo(data_0)($at)
/* 06F0 */ lw     $gp, 0x20($sp)
/* 06F4 */ addiu  $a0, $zero, 0x63C
/* 06F8 */ addiu  $a1, $zero, 0x1
/* 06FC */ lw     $t9, GOT_bitTableSet($gp)
/* 0700 */ jalr   $t9
/* 0704 */ nop
/* 0708 */ lw     $gp, 0x20($sp)
/* 070C */ or     $a0, $s0, $zero
/* 0710 */ or     $a1, $s0, $zero
/* 0714 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0718 */ addiu  $a2, $zero, 0x105
/* 071C */ or     $a3, $zero, $zero
/* 0720 */ jalr   $t9
/* 0724 */ nop
/* 0728 */ lw     $gp, 0x20($sp)
/* 072C */ or     $a0, $s0, $zero
/* 0730 */ or     $a1, $s0, $zero
/* 0734 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0738 */ addiu  $a2, $zero, 0x106
/* 073C */ or     $a3, $zero, $zero
/* 0740 */ jalr   $t9
/* 0744 */ nop
/* 0748 */ lw     $gp, 0x20($sp)
/* 074C */ or     $a0, $s0, $zero
/* 0750 */ or     $a1, $s0, $zero
/* 0754 */ lw     $t9, GOT_envFxActionStart($gp)
/* 0758 */ addiu  $a2, $zero, 0x107
/* 075C */ or     $a3, $zero, $zero
/* 0760 */ jalr   $t9
/* 0764 */ nop
/* 0768 */ lw     $gp, 0x20($sp)
/* 076C */ or     $a0, $s0, $zero
/* 0770 */ or     $a1, $s0, $zero
/* 0774 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0778 */ addiu  $a2, $zero, 0x166
/* 077C */ or     $a3, $zero, $zero
/* 0780 */ sw     $zero, 0x10($sp)
/* 0784 */ jalr   $t9
/* 0788 */ sw     $zero, 0x14($sp)
/* 078C */ lw     $gp, 0x20($sp)
/* 0790 */ or     $a0, $s0, $zero
/* 0794 */ or     $a1, $s0, $zero
/* 0798 */ lw     $t9, GOT_envLightFxStart($gp)
/* 079C */ addiu  $a2, $zero, 0x167
/* 07A0 */ or     $a3, $zero, $zero
/* 07A4 */ sw     $zero, 0x10($sp)
/* 07A8 */ jalr   $t9
/* 07AC */ sw     $zero, 0x14($sp)
/* 07B0 */ lw     $gp, 0x20($sp)
/* 07B4 */ or     $a0, $s0, $zero
/* 07B8 */ or     $a1, $s0, $zero
/* 07BC */ lw     $t9, GOT_envLightFxStart($gp)
/* 07C0 */ addiu  $a2, $zero, 0x168
/* 07C4 */ or     $a3, $zero, $zero
/* 07C8 */ sw     $zero, 0x10($sp)
/* 07CC */ jalr   $t9
/* 07D0 */ sw     $zero, 0x14($sp)
/* 07D4 */ lw     $gp, 0x20($sp)
/* 07D8 */ or     $a0, $s0, $zero
/* 07DC */ or     $a1, $s0, $zero
/* 07E0 */ lw     $t9, GOT_envLightFxStart($gp)
/* 07E4 */ addiu  $a2, $zero, 0x169
/* 07E8 */ or     $a3, $zero, $zero
/* 07EC */ sw     $zero, 0x10($sp)
/* 07F0 */ jalr   $t9
/* 07F4 */ sw     $zero, 0x14($sp)
/* 07F8 */ lw     $gp, 0x20($sp)
/* 07FC */ or     $a0, $s0, $zero
/* 0800 */ or     $a1, $s0, $zero
/* 0804 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0808 */ addiu  $a2, $zero, 0x174
/* 080C */ or     $a3, $zero, $zero
/* 0810 */ sw     $zero, 0x10($sp)
/* 0814 */ jalr   $t9
/* 0818 */ sw     $zero, 0x14($sp)
/* 081C */ lw     $gp, 0x20($sp)
/* 0820 */ addiu  $a0, $zero, 0x83C
/* 0824 */ addiu  $a1, $zero, 0x1
/* 0828 */ lw     $t9, GOT_bitTableSet($gp)
/* 082C */ jalr   $t9
/* 0830 */ nop
/* 0834 */ lw     $gp, 0x20($sp)
.L838:
/* 0838 */ lw     $t9, GOT_text($gp)
/* 083C */ or     $a0, $s0, $zero
/* 0840 */ addiu  $t9, $t9, %lo(VFP_LevelContro_controlAct3)
/* 0844 */ jalr   $t9
/* 0848 */ nop
/* 084C */ lw     $gp, 0x20($sp)
.L850:
/* 0850 */ lw     $ra, 0x24($sp)
.L854:
/* 0854 */ lw     $s0, 0x1C($sp)
/* 0858 */ addiu  $sp, $sp, 0x28
/* 085C */ jr     $ra
/* 0860 */ nop

# export 2
glabel VFP_LevelContro_update
/* 0864 */ sw     $a0, 0x0($sp)
/* 0868 */ jr     $ra
/* 086C */ nop

# export 3
glabel VFP_LevelContro_print
/* 0870 */ sw     $a0, 0x0($sp)
/* 0874 */ sw     $a1, 0x4($sp)
/* 0878 */ sw     $a2, 0x8($sp)
/* 087C */ sw     $a3, 0xC($sp)
/* 0880 */ jr     $ra
/* 0884 */ nop

# export 4
glabel VFP_LevelContro_free
/* 0888 */ lui    $gp, 0x0
/* 088C */ ori    $gp, $gp, 0x0
/* 0890 */ nop
/* 0894 */ addiu  $sp, $sp, -0x20
/* 0898 */ sw     $ra, 0x1C($sp)
/* 089C */ sw     $gp, 0x18($sp)
/* 08A0 */ sw     $a1, 0x24($sp)
/* 08A4 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 08A8 */ addiu  $a1, $zero, 0xA
/* 08AC */ jalr   $t9
/* 08B0 */ nop
/* 08B4 */ lw     $gp, 0x18($sp)
/* 08B8 */ lw     $ra, 0x1C($sp)
/* 08BC */ addiu  $sp, $sp, 0x20
/* 08C0 */ jr     $ra
/* 08C4 */ nop

# export 5
glabel VFP_LevelContro_getModelFlags
/* 08C8 */ sw     $a0, 0x0($sp)
/* 08CC */ or     $v0, $zero, $zero
/* 08D0 */ jr     $ra
/* 08D4 */ nop

# export 6
glabel VFP_LevelContro_getStateSize
/* 08D8 */ sw     $a0, 0x0($sp)
/* 08DC */ sw     $a1, 0x4($sp)
/* 08E0 */ addiu  $v0, $zero, 0x3
/* 08E4 */ jr     $ra
/* 08E8 */ nop

# act 1: start bits once; sets bit 0x8F5 when 0x522 is set and 0x51F and 0x520 are not
glabel VFP_LevelContro_controlAct1
/* 08EC */ lui    $gp, 0x0
/* 08F0 */ ori    $gp, $gp, 0x0
/* 08F4 */ nop
/* 08F8 */ addiu  $sp, $sp, -0x28
/* 08FC */ sw     $ra, 0x1C($sp)
/* 0900 */ sw     $gp, 0x18($sp)
/* 0904 */ sw     $a0, 0x28($sp)
/* 0908 */ lw     $t9, GOT_objGetPlayer($gp)
/* 090C */ jalr   $t9
/* 0910 */ nop
/* 0914 */ lw     $gp, 0x18($sp)
/* 0918 */ lw     $t6, GOT_data($gp)
/* 091C */ lbu    $t6, %lo(data_4)($t6)
/* 0920 */ beqz   $t6, .L980
/* 0924 */ nop
/* 0928 */ lw     $t9, GOT_bitTableSet($gp)
/* 092C */ addiu  $a0, $zero, 0x2D
/* 0930 */ addiu  $a1, $zero, 0x1
/* 0934 */ jalr   $t9
/* 0938 */ sw     $v0, 0x24($sp)
/* 093C */ lw     $gp, 0x18($sp)
/* 0940 */ addiu  $a0, $zero, 0x1D7
/* 0944 */ addiu  $a1, $zero, 0x1
/* 0948 */ lw     $t9, GOT_bitTableSet($gp)
/* 094C */ jalr   $t9
/* 0950 */ nop
/* 0954 */ lw     $a0, 0x24($sp)
/* 0958 */ lw     $gp, 0x18($sp)
/* 095C */ addiu  $a1, $zero, 0x14
/* 0960 */ lw     $t7, 0x68($a0)
/* 0964 */ lw     $t8, 0x0($t7)
/* 0968 */ lw     $t9, 0x3C($t8)
/* 096C */ jalr   $t9
/* 0970 */ nop
/* 0974 */ lw     $gp, 0x18($sp)
/* 0978 */ lw     $at, GOT_data($gp)
/* 097C */ sb     $zero, %lo(data_4)($at)
.L980:
/* 0980 */ lw     $t9, GOT_bitTableGet($gp)
/* 0984 */ addiu  $a0, $zero, 0x8F5
/* 0988 */ jalr   $t9
/* 098C */ nop
/* 0990 */ bnez   $v0, .L9F8
/* 0994 */ lw     $gp, 0x18($sp)
/* 0998 */ lw     $t9, GOT_bitTableGet($gp)
/* 099C */ addiu  $a0, $zero, 0x51F
/* 09A0 */ jalr   $t9
/* 09A4 */ nop
/* 09A8 */ bnez   $v0, .L9F8
/* 09AC */ lw     $gp, 0x18($sp)
/* 09B0 */ lw     $t9, GOT_bitTableGet($gp)
/* 09B4 */ addiu  $a0, $zero, 0x520
/* 09B8 */ jalr   $t9
/* 09BC */ nop
/* 09C0 */ bnez   $v0, .L9F8
/* 09C4 */ lw     $gp, 0x18($sp)
/* 09C8 */ lw     $t9, GOT_bitTableGet($gp)
/* 09CC */ addiu  $a0, $zero, 0x522
/* 09D0 */ jalr   $t9
/* 09D4 */ nop
/* 09D8 */ beqz   $v0, .L9F8
/* 09DC */ lw     $gp, 0x18($sp)
/* 09E0 */ lw     $t9, GOT_bitTableSet($gp)
/* 09E4 */ addiu  $a0, $zero, 0x8F5
/* 09E8 */ addiu  $a1, $zero, 0x1
/* 09EC */ jalr   $t9
/* 09F0 */ nop
/* 09F4 */ lw     $gp, 0x18($sp)
.L9F8:
/* 09F8 */ lw     $ra, 0x1C($sp)
/* 09FC */ addiu  $sp, $sp, 0x28
/* 0A00 */ jr     $ra
/* 0A04 */ nop

# act 2: start bits, once
glabel VFP_LevelContro_controlAct2
/* 0A08 */ lui    $gp, 0x0
/* 0A0C */ ori    $gp, $gp, 0x0
/* 0A10 */ nop
/* 0A14 */ addiu  $sp, $sp, -0x28
/* 0A18 */ sw     $ra, 0x1C($sp)
/* 0A1C */ sw     $gp, 0x18($sp)
/* 0A20 */ sw     $a0, 0x28($sp)
/* 0A24 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0A28 */ jalr   $t9
/* 0A2C */ nop
/* 0A30 */ lw     $gp, 0x18($sp)
/* 0A34 */ lw     $t6, GOT_data($gp)
/* 0A38 */ lbu    $t6, %lo(data_8)($t6)
/* 0A3C */ beql   $t6, $zero, .LAA0
/* 0A40 */ lw     $ra, 0x1C($sp)
/* 0A44 */ lw     $t9, GOT_bitTableSet($gp)
/* 0A48 */ addiu  $a0, $zero, 0x2D
/* 0A4C */ addiu  $a1, $zero, 0x1
/* 0A50 */ jalr   $t9
/* 0A54 */ sw     $v0, 0x24($sp)
/* 0A58 */ lw     $gp, 0x18($sp)
/* 0A5C */ addiu  $a0, $zero, 0x1D7
/* 0A60 */ addiu  $a1, $zero, 0x1
/* 0A64 */ lw     $t9, GOT_bitTableSet($gp)
/* 0A68 */ jalr   $t9
/* 0A6C */ nop
/* 0A70 */ lw     $a0, 0x24($sp)
/* 0A74 */ lw     $gp, 0x18($sp)
/* 0A78 */ addiu  $a1, $zero, 0x14
/* 0A7C */ lw     $t7, 0x68($a0)
/* 0A80 */ lw     $t8, 0x0($t7)
/* 0A84 */ lw     $t9, 0x3C($t8)
/* 0A88 */ jalr   $t9
/* 0A8C */ nop
/* 0A90 */ lw     $gp, 0x18($sp)
/* 0A94 */ lw     $at, GOT_data($gp)
/* 0A98 */ sb     $zero, %lo(data_8)($at)
/* 0A9C */ lw     $ra, 0x1C($sp)
.LAA0:
/* 0AA0 */ addiu  $sp, $sp, 0x28
/* 0AA4 */ jr     $ra
/* 0AA8 */ nop

# same code as VFP_LevelContro_controlAct2
glabel VFP_LevelContro_controlAct3
/* 0AAC */ lui    $gp, 0x0
/* 0AB0 */ ori    $gp, $gp, 0x0
/* 0AB4 */ nop
/* 0AB8 */ addiu  $sp, $sp, -0x28
/* 0ABC */ sw     $ra, 0x1C($sp)
/* 0AC0 */ sw     $gp, 0x18($sp)
/* 0AC4 */ sw     $a0, 0x28($sp)
/* 0AC8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0ACC */ jalr   $t9
/* 0AD0 */ nop
/* 0AD4 */ lw     $gp, 0x18($sp)
/* 0AD8 */ lw     $t6, GOT_data($gp)
/* 0ADC */ lbu    $t6, %lo(data_C)($t6)
/* 0AE0 */ beql   $t6, $zero, .LB44
/* 0AE4 */ lw     $ra, 0x1C($sp)
/* 0AE8 */ lw     $t9, GOT_bitTableSet($gp)
/* 0AEC */ addiu  $a0, $zero, 0x2D
/* 0AF0 */ addiu  $a1, $zero, 0x1
/* 0AF4 */ jalr   $t9
/* 0AF8 */ sw     $v0, 0x24($sp)
/* 0AFC */ lw     $gp, 0x18($sp)
/* 0B00 */ addiu  $a0, $zero, 0x1D7
/* 0B04 */ addiu  $a1, $zero, 0x1
/* 0B08 */ lw     $t9, GOT_bitTableSet($gp)
/* 0B0C */ jalr   $t9
/* 0B10 */ nop
/* 0B14 */ lw     $a0, 0x24($sp)
/* 0B18 */ lw     $gp, 0x18($sp)
/* 0B1C */ addiu  $a1, $zero, 0x14
/* 0B20 */ lw     $t7, 0x68($a0)
/* 0B24 */ lw     $t8, 0x0($t7)
/* 0B28 */ lw     $t9, 0x3C($t8)
/* 0B2C */ jalr   $t9
/* 0B30 */ nop
/* 0B34 */ lw     $gp, 0x18($sp)
/* 0B38 */ lw     $at, GOT_data($gp)
/* 0B3C */ sb     $zero, %lo(data_C)($at)
/* 0B40 */ lw     $ra, 0x1C($sp)
.LB44:
/* 0B44 */ addiu  $sp, $sp, 0x28
/* 0B48 */ jr     $ra
/* 0B4C */ nop

dll_rodata
ro_0:
    .asciz "ACT %d \n"
    .balign 4
    .word 0x00000000

dll_data
data_0:
    .word 0x00820000
data_4:
    .word 0x01000000
data_8:
    .word 0x01000000
data_C:
    .word 0x01000000
