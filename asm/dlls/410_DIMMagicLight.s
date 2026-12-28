# DLL 410 (id 0x80C9): DIMMagicLight (objects: DIMMagicLight, IMMagicLight, IMMagicLightHol)
# text 0x710, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DIMMagicLight_ctor
dll_dtor   DIMMagicLight_dtor
dll_export DIMMagicLight_setup  # 0
dll_export DIMMagicLight_control  # 1
dll_export DIMMagicLight_update  # 2
dll_export DIMMagicLight_print  # 3
dll_export DIMMagicLight_free  # 4
dll_export DIMMagicLight_getModelFlags  # 5
dll_export DIMMagicLight_getStateSize  # 6
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import gDLL_animseq, 0x14
got_import objDrawModel, 0x18
got_import D_80092A70, 0x1C
got_import D_80092A74, 0x20
got_import camProject, 0x24
got_import camToScreen, 0x28
got_import viReadDepth, 0x2C
got_import camGetDirectionFrom, 0x30
got_import D_8008C950, 0x34
got_import viIsOnScreen, 0x38
got_import objGetAttachPoint, 0x3C
got_import gDLL_partfx, 0x40
got_import envLightFxStart, 0x44
got_import gDLL_expgfx, 0x48
got_import objGetPlayer, 0x4C
got_import vec3fDistance, 0x50
dll_gp_relocs
    .word DIMMagicLight_setup
    .word DIMMagicLight_control
    .word DIMMagicLight_print
    .word DIMMagicLight_free
    .word DIMMagicLight_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel DIMMagicLight_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIMMagicLight_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIMMagicLight_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ or     $a3, $a1, $zero
/* 0040 */ sw     $zero, 0xDC($a2)
/* 0044 */ lb     $t6, 0x18($a3)
/* 0048 */ lw     $t8, GOT_text($gp)
/* 004C */ lh     $t9, 0x46($a2)
/* 0050 */ addiu  $at, $zero, 0x172
/* 0054 */ sll    $t7, $t6, 8
/* 0058 */ addiu  $t8, $t8, %lo(DIMMagicLight_seqCallback)
/* 005C */ sh     $t7, 0x0($a2)
/* 0060 */ beq    $t9, $at, .L170
/* 0064 */ sw     $t8, 0xBC($a2)
/* 0068 */ lw     $t9, GOT_mathRnd($gp)
/* 006C */ lw     $v1, 0xB8($a2)
/* 0070 */ sw     $a3, 0x2C($sp)
/* 0074 */ sw     $a2, 0x28($sp)
/* 0078 */ addiu  $a0, $zero, 0xC8
/* 007C */ addiu  $a1, $zero, 0x258
/* 0080 */ jalr   $t9
/* 0084 */ sw     $v1, 0x24($sp)
/* 0088 */ lw     $v1, 0x24($sp)
/* 008C */ lw     $a3, 0x2C($sp)
/* 0090 */ lw     $a2, 0x28($sp)
/* 0094 */ lw     $gp, 0x18($sp)
/* 0098 */ sh     $v0, 0x4($v1)
/* 009C */ lh     $t0, 0x1A($a3)
/* 00A0 */ sb     $zero, 0xB($v1)
/* 00A4 */ addiu  $at, $zero, 0x16B
/* 00A8 */ sb     $t0, 0xC($v1)
/* 00AC */ lh     $t1, 0x46($a2)
/* 00B0 */ addiu  $t0, $zero, 0x12D
/* 00B4 */ bnel   $t1, $at, .L16C
/* 00B8 */ addiu  $t1, $zero, 0x12D
/* 00BC */ lb     $v0, 0xC($v1)
/* 00C0 */ addiu  $t2, $zero, 0x90
/* 00C4 */ addiu  $t3, $zero, 0x91
/* 00C8 */ beqz   $v0, .LFC
/* 00CC */ lui    $at, 0x42C8
/* 00D0 */ addiu  $at, $zero, 0x1
/* 00D4 */ beq    $v0, $at, .L110
/* 00D8 */ addiu  $t4, $zero, 0x92
/* 00DC */ addiu  $at, $zero, 0x2
/* 00E0 */ beq    $v0, $at, .L12C
/* 00E4 */ addiu  $t6, $zero, 0x94
/* 00E8 */ addiu  $at, $zero, 0x3
/* 00EC */ beq    $v0, $at, .L148
/* 00F0 */ addiu  $t8, $zero, 0x187
/* 00F4 */ b      .L130
/* 00F8 */ lui    $at, 0x4396
.LFC:
/* 00FC */ mtc1   $at, $f4
/* 0100 */ sh     $t2, 0x6($v1)
/* 0104 */ sh     $t3, 0x8($v1)
/* 0108 */ b      .L160
/* 010C */ swc1   $f4, 0x0($v1)
.L110:
/* 0110 */ lui    $at, 0x42C8
/* 0114 */ mtc1   $at, $f6
/* 0118 */ addiu  $t5, $zero, 0x93
/* 011C */ sh     $t4, 0x6($v1)
/* 0120 */ sh     $t5, 0x8($v1)
/* 0124 */ b      .L160
/* 0128 */ swc1   $f6, 0x0($v1)
.L12C:
/* 012C */ lui    $at, 0x4396
.L130:
/* 0130 */ mtc1   $at, $f8
/* 0134 */ addiu  $t7, $zero, 0x95
/* 0138 */ sh     $t6, 0x6($v1)
/* 013C */ sh     $t7, 0x8($v1)
/* 0140 */ b      .L160
/* 0144 */ swc1   $f8, 0x0($v1)
.L148:
/* 0148 */ lui    $at, 0x42C8
/* 014C */ mtc1   $at, $f10
/* 0150 */ addiu  $t9, $zero, 0x5
/* 0154 */ sh     $t8, 0x6($v1)
/* 0158 */ sh     $t9, 0x8($v1)
/* 015C */ swc1   $f10, 0x0($v1)
.L160:
/* 0160 */ b      .L170
/* 0164 */ sh     $t0, 0x10($v1)
/* 0168 */ addiu  $t1, $zero, 0x12D
.L16C:
/* 016C */ sh     $t1, 0x10($v1)
.L170:
/* 0170 */ lw     $ra, 0x1C($sp)
/* 0174 */ addiu  $sp, $sp, 0x28
/* 0178 */ jr     $ra
/* 017C */ nop

# export 1
glabel DIMMagicLight_control
/* 0180 */ lui    $gp, 0x0
/* 0184 */ ori    $gp, $gp, 0x0
/* 0188 */ nop
/* 018C */ addiu  $sp, $sp, -0x20
/* 0190 */ sw     $ra, 0x1C($sp)
/* 0194 */ sw     $gp, 0x18($sp)
/* 0198 */ or     $a1, $a0, $zero
/* 019C */ lh     $t6, 0x46($a1)
/* 01A0 */ addiu  $at, $zero, 0x172
/* 01A4 */ beql   $t6, $at, .L1FC
/* 01A8 */ lw     $ra, 0x1C($sp)
/* 01AC */ lw     $t7, 0xDC($a1)
/* 01B0 */ bnel   $t7, $zero, .L1FC
/* 01B4 */ lw     $ra, 0x1C($sp)
/* 01B8 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 01BC */ sh     $zero, 0x0($a1)
/* 01C0 */ sh     $zero, 0x2($a1)
/* 01C4 */ sh     $zero, 0x4($a1)
/* 01C8 */ lw     $t8, 0x0($t8)
/* 01CC */ sw     $a1, 0x20($sp)
/* 01D0 */ or     $a0, $zero, $zero
/* 01D4 */ lw     $t9, 0x0($t8)
/* 01D8 */ addiu  $a2, $zero, -0x1
/* 01DC */ lw     $t9, 0x48($t9)  # gDLL_animseq[17]
/* 01E0 */ jalr   $t9
/* 01E4 */ nop
/* 01E8 */ lw     $a1, 0x20($sp)
/* 01EC */ lw     $gp, 0x18($sp)
/* 01F0 */ addiu  $t0, $zero, 0x1
/* 01F4 */ sw     $t0, 0xDC($a1)
/* 01F8 */ lw     $ra, 0x1C($sp)
.L1FC:
/* 01FC */ addiu  $sp, $sp, 0x20
/* 0200 */ jr     $ra
/* 0204 */ nop

# export 2
glabel DIMMagicLight_update
/* 0208 */ sw     $a0, 0x0($sp)
/* 020C */ jr     $ra
/* 0210 */ nop

# export 3
glabel DIMMagicLight_print
/* 0214 */ lui    $gp, 0x0
/* 0218 */ ori    $gp, $gp, 0x0
/* 021C */ nop
/* 0220 */ addiu  $sp, $sp, -0x80
/* 0224 */ sw     $s0, 0x1C($sp)
/* 0228 */ or     $s0, $a0, $zero
/* 022C */ sw     $ra, 0x24($sp)
/* 0230 */ sw     $gp, 0x20($sp)
/* 0234 */ sw     $a1, 0x84($sp)
/* 0238 */ sw     $a2, 0x88($sp)
/* 023C */ sw     $a3, 0x8C($sp)
/* 0240 */ lh     $t6, 0x46($s0)
/* 0244 */ addiu  $at, $zero, 0x172
/* 0248 */ addiu  $a3, $sp, 0x7C
/* 024C */ bne    $t6, $at, .L290
/* 0250 */ addiu  $t0, $sp, 0x78
/* 0254 */ lb     $t7, 0x97($sp)
/* 0258 */ or     $a0, $s0, $zero
/* 025C */ lw     $a1, 0x84($sp)
/* 0260 */ beqz   $t7, .L508
/* 0264 */ lw     $a2, 0x88($sp)
/* 0268 */ lw     $t9, GOT_objDrawModel($gp)
/* 026C */ lui    $at, 0x3F80
/* 0270 */ mtc1   $at, $f4
/* 0274 */ lw     $t8, 0x90($sp)
/* 0278 */ lw     $a3, 0x8C($sp)
/* 027C */ swc1   $f4, 0x14($sp)
/* 0280 */ jalr   $t9
/* 0284 */ sw     $t8, 0x10($sp)
/* 0288 */ b      .L508
/* 028C */ lw     $gp, 0x20($sp)
.L290:
/* 0290 */ lw     $at, GOT_D_80092A70($gp)
/* 0294 */ lw     $t9, 0xB8($s0)
/* 0298 */ addiu  $t1, $sp, 0x74
/* 029C */ lwc1   $f8, 0x0($at)
/* 02A0 */ lw     $at, GOT_D_80092A74($gp)
/* 02A4 */ sw     $t9, 0x48($sp)
/* 02A8 */ lwc1   $f10, 0x14($s0)
/* 02AC */ lwc1   $f16, 0x0($at)
/* 02B0 */ lwc1   $f6, 0xC($s0)
/* 02B4 */ lwc1   $f14, 0x10($s0)
/* 02B8 */ sub.s  $f0, $f10, $f16
/* 02BC */ lw     $t9, GOT_camProject($gp)
/* 02C0 */ sw     $t1, 0x14($sp)
/* 02C4 */ sub.s  $f12, $f6, $f8
/* 02C8 */ mfc1   $a2, $f0
/* 02CC */ swc1   $f0, 0x68($sp)
/* 02D0 */ sw     $t0, 0x10($sp)
/* 02D4 */ swc1   $f12, 0x70($sp)
/* 02D8 */ jalr   $t9
/* 02DC */ swc1   $f14, 0x6C($sp)
/* 02E0 */ lw     $gp, 0x20($sp)
/* 02E4 */ addiu  $t2, $sp, 0x54
/* 02E8 */ sw     $t2, 0x10($sp)
/* 02EC */ lw     $t9, GOT_camToScreen($gp)
/* 02F0 */ lwc1   $f12, 0x7C($sp)
/* 02F4 */ lwc1   $f14, 0x78($sp)
/* 02F8 */ lw     $a2, 0x74($sp)
/* 02FC */ addiu  $a3, $sp, 0x58
/* 0300 */ jalr   $t9
/* 0304 */ sw     $zero, 0x14($sp)
/* 0308 */ lw     $gp, 0x20($sp)
/* 030C */ lw     $a0, 0x58($sp)
/* 0310 */ lw     $a1, 0x54($sp)
/* 0314 */ lw     $t9, GOT_viReadDepth($gp)
/* 0318 */ or     $a2, $s0, $zero
/* 031C */ jalr   $t9
/* 0320 */ nop
/* 0324 */ lw     $gp, 0x20($sp)
/* 0328 */ sw     $v0, 0x4C($sp)
/* 032C */ lw     $a2, 0x14($s0)
/* 0330 */ lw     $t9, GOT_camGetDirectionFrom($gp)
/* 0334 */ lwc1   $f14, 0x10($s0)
/* 0338 */ lwc1   $f12, 0xC($s0)
/* 033C */ addiu  $t3, $sp, 0x60
/* 0340 */ addiu  $t4, $sp, 0x5C
/* 0344 */ sw     $t4, 0x14($sp)
/* 0348 */ sw     $t3, 0x10($sp)
/* 034C */ jalr   $t9
/* 0350 */ addiu  $a3, $sp, 0x64
/* 0354 */ lui    $at, 0x41A0
/* 0358 */ mtc1   $at, $f0
/* 035C */ lwc1   $f18, 0x64($sp)
/* 0360 */ lwc1   $f6, 0x60($sp)
/* 0364 */ lwc1   $f10, 0x5C($sp)
/* 0368 */ mul.s  $f4, $f18, $f0
/* 036C */ lwc1   $f2, 0x68($sp)
/* 0370 */ lw     $gp, 0x20($sp)
/* 0374 */ mul.s  $f8, $f6, $f0
/* 0378 */ lwc1   $f12, 0x70($sp)
/* 037C */ lw     $t9, GOT_camProject($gp)
/* 0380 */ mul.s  $f16, $f10, $f0
/* 0384 */ lwc1   $f14, 0x6C($sp)
/* 0388 */ addiu  $t5, $sp, 0x78
/* 038C */ addiu  $t6, $sp, 0x74
/* 0390 */ sw     $t6, 0x14($sp)
/* 0394 */ sw     $t5, 0x10($sp)
/* 0398 */ addiu  $a3, $sp, 0x7C
/* 039C */ add.s  $f2, $f2, $f16
/* 03A0 */ add.s  $f12, $f12, $f4
/* 03A4 */ mfc1   $a2, $f2
/* 03A8 */ jalr   $t9
/* 03AC */ add.s  $f14, $f14, $f8
/* 03B0 */ lw     $gp, 0x20($sp)
/* 03B4 */ addiu  $t7, $sp, 0x50
/* 03B8 */ sw     $t7, 0x14($sp)
/* 03BC */ lw     $t9, GOT_camToScreen($gp)
/* 03C0 */ lwc1   $f12, 0x7C($sp)
/* 03C4 */ lwc1   $f14, 0x78($sp)
/* 03C8 */ lw     $a2, 0x74($sp)
/* 03CC */ or     $a3, $zero, $zero
/* 03D0 */ jalr   $t9
/* 03D4 */ sw     $zero, 0x10($sp)
/* 03D8 */ lb     $t8, 0x97($sp)
/* 03DC */ lw     $gp, 0x20($sp)
/* 03E0 */ or     $a0, $s0, $zero
/* 03E4 */ beqz   $t8, .L508
/* 03E8 */ lw     $a1, 0x84($sp)
/* 03EC */ lw     $t9, 0x90($sp)
/* 03F0 */ lui    $at, 0x3F80
/* 03F4 */ mtc1   $at, $f18
/* 03F8 */ sw     $t9, 0x10($sp)
/* 03FC */ lw     $t9, GOT_objDrawModel($gp)
/* 0400 */ lw     $a2, 0x88($sp)
/* 0404 */ lw     $a3, 0x8C($sp)
/* 0408 */ jalr   $t9
/* 040C */ swc1   $f18, 0x14($sp)
/* 0410 */ lw     $v1, 0x48($sp)
/* 0414 */ lw     $gp, 0x20($sp)
/* 0418 */ lh     $v0, 0xE($v1)
/* 041C */ blez   $v0, .L438
/* 0420 */ nop
/* 0424 */ lw     $t0, GOT_D_8008C950($gp)
/* 0428 */ lbu    $t0, 0x0($t0)
/* 042C */ subu   $t1, $v0, $t0
/* 0430 */ b      .L508
/* 0434 */ sh     $t1, 0xE($v1)
.L438:
/* 0438 */ lw     $t9, GOT_viIsOnScreen($gp)
/* 043C */ lw     $a0, 0x58($sp)
/* 0440 */ lw     $a1, 0x54($sp)
/* 0444 */ jalr   $t9
/* 0448 */ nop
/* 044C */ beqz   $v0, .L4FC
/* 0450 */ lw     $gp, 0x20($sp)
/* 0454 */ lw     $v0, 0x50($sp)
/* 0458 */ lw     $t2, 0x4C($sp)
/* 045C */ blez   $v0, .L4FC
/* 0460 */ slt    $at, $v0, $t2
/* 0464 */ beqz   $at, .L4FC
/* 0468 */ or     $a0, $s0, $zero
/* 046C */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 0470 */ addiu  $t3, $sp, 0x44
/* 0474 */ sw     $t3, 0x10($sp)
/* 0478 */ or     $a1, $zero, $zero
/* 047C */ addiu  $a2, $sp, 0x3C
/* 0480 */ addiu  $a3, $sp, 0x40
/* 0484 */ jalr   $t9
/* 0488 */ sw     $zero, 0x14($sp)
/* 048C */ lh     $t4, 0x46($s0)
/* 0490 */ addiu  $at, $zero, 0x16B
/* 0494 */ lw     $gp, 0x20($sp)
/* 0498 */ bnel   $t4, $at, .L4B0
/* 049C */ lui    $at, 0x3F80
/* 04A0 */ mtc1   $zero, $f4
/* 04A4 */ b      .L4BC
/* 04A8 */ swc1   $f4, 0x38($sp)
/* 04AC */ lui    $at, 0x3F80
.L4B0:
/* 04B0 */ mtc1   $at, $f6
/* 04B4 */ nop
/* 04B8 */ swc1   $f6, 0x38($sp)
.L4BC:
/* 04BC */ lw     $t5, 0x48($sp)
/* 04C0 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 04C4 */ addiu  $t6, $zero, -0x1
/* 04C8 */ lh     $a1, 0x10($t5)
/* 04CC */ lw     $t7, 0x0($t7)
/* 04D0 */ sw     $zero, 0x14($sp)
/* 04D4 */ sw     $t6, 0x10($sp)
/* 04D8 */ lw     $t8, 0x0($t7)
/* 04DC */ lui    $a3, 0x20
/* 04E0 */ ori    $a3, $a3, 0x11
/* 04E4 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 04E8 */ or     $a0, $s0, $zero
/* 04EC */ addiu  $a2, $sp, 0x30
/* 04F0 */ jalr   $t9
/* 04F4 */ nop
/* 04F8 */ lw     $gp, 0x20($sp)
.L4FC:
/* 04FC */ lw     $t1, 0x48($sp)
/* 0500 */ addiu  $t0, $zero, 0x3C
/* 0504 */ sh     $t0, 0xE($t1)
.L508:
/* 0508 */ lw     $ra, 0x24($sp)
/* 050C */ lw     $s0, 0x1C($sp)
/* 0510 */ addiu  $sp, $sp, 0x80
/* 0514 */ jr     $ra
/* 0518 */ nop

# export 4
glabel DIMMagicLight_free
/* 051C */ lui    $gp, 0x0
/* 0520 */ ori    $gp, $gp, 0x0
/* 0524 */ nop
/* 0528 */ addiu  $sp, $sp, -0x28
/* 052C */ sw     $ra, 0x24($sp)
/* 0530 */ sw     $gp, 0x20($sp)
/* 0534 */ sw     $a1, 0x2C($sp)
/* 0538 */ lh     $t6, 0x46($a0)
/* 053C */ addiu  $at, $zero, 0x172
/* 0540 */ lw     $v0, 0xB8($a0)
/* 0544 */ beql   $t6, $at, .L5A0
/* 0548 */ lw     $ra, 0x24($sp)
/* 054C */ lb     $t7, 0xB($v0)
/* 0550 */ or     $a1, $a0, $zero
/* 0554 */ or     $a3, $zero, $zero
/* 0558 */ beqz   $t7, .L580
/* 055C */ nop
/* 0560 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0564 */ lhu    $a2, 0x8($v0)
/* 0568 */ sw     $a0, 0x28($sp)
/* 056C */ sw     $zero, 0x14($sp)
/* 0570 */ jalr   $t9
/* 0574 */ sw     $zero, 0x10($sp)
/* 0578 */ lw     $gp, 0x20($sp)
/* 057C */ lw     $a0, 0x28($sp)
.L580:
/* 0580 */ lw     $t8, GOT_gDLL_expgfx($gp)
/* 0584 */ lw     $t8, 0x0($t8)
/* 0588 */ lw     $t9, 0x0($t8)
/* 058C */ lw     $t9, 0x18($t9)  # gDLL_expgfx[5]
/* 0590 */ jalr   $t9
/* 0594 */ nop
/* 0598 */ lw     $gp, 0x20($sp)
/* 059C */ lw     $ra, 0x24($sp)
.L5A0:
/* 05A0 */ addiu  $sp, $sp, 0x28
/* 05A4 */ jr     $ra
/* 05A8 */ nop

# export 5
glabel DIMMagicLight_getModelFlags
/* 05AC */ sw     $a0, 0x0($sp)
/* 05B0 */ or     $v0, $zero, $zero
/* 05B4 */ jr     $ra
/* 05B8 */ nop

# export 6
glabel DIMMagicLight_getStateSize
/* 05BC */ sw     $a1, 0x4($sp)
/* 05C0 */ lh     $t6, 0x46($a0)
/* 05C4 */ addiu  $at, $zero, 0x172
/* 05C8 */ addiu  $v0, $zero, 0x14
/* 05CC */ bne    $t6, $at, .L5DC
/* 05D0 */ nop
/* 05D4 */ jr     $ra
/* 05D8 */ or     $v0, $zero, $zero
.L5DC:
/* 05DC */ jr     $ra
/* 05E0 */ nop

# Turns the light on and off by the player's distance, also during sequences.
glabel DIMMagicLight_seqCallback
/* 05E4 */ lui    $gp, 0x0
/* 05E8 */ ori    $gp, $gp, 0x0
/* 05EC */ nop
/* 05F0 */ addiu  $sp, $sp, -0x30
/* 05F4 */ sw     $s0, 0x1C($sp)
/* 05F8 */ or     $s0, $a0, $zero
/* 05FC */ sw     $ra, 0x24($sp)
/* 0600 */ sw     $gp, 0x20($sp)
/* 0604 */ sw     $a1, 0x34($sp)
/* 0608 */ sw     $a2, 0x38($sp)
/* 060C */ sw     $a3, 0x3C($sp)
/* 0610 */ lh     $t6, 0x46($s0)
/* 0614 */ addiu  $at, $zero, 0x172
/* 0618 */ bne    $t6, $at, .L628
/* 061C */ nop
/* 0620 */ b      .L6F8
/* 0624 */ or     $v0, $zero, $zero
.L628:
/* 0628 */ lw     $t9, GOT_objGetPlayer($gp)
/* 062C */ lw     $v1, 0xB8($s0)
/* 0630 */ jalr   $t9
/* 0634 */ sw     $v1, 0x2C($sp)
/* 0638 */ lw     $gp, 0x20($sp)
/* 063C */ addiu  $a0, $v0, 0x18
/* 0640 */ addiu  $a1, $s0, 0x18
/* 0644 */ lw     $t9, GOT_vec3fDistance($gp)
/* 0648 */ jalr   $t9
/* 064C */ nop
/* 0650 */ lw     $v1, 0x2C($sp)
/* 0654 */ lw     $gp, 0x20($sp)
/* 0658 */ lui    $at, 0x4120
/* 065C */ lwc1   $f2, 0x0($v1)
/* 0660 */ c.lt.s $f0, $f2
/* 0664 */ nop
/* 0668 */ bc1fl  .L6AC
/* 066C */ mtc1   $at, $f4
/* 0670 */ lb     $t7, 0xB($v1)
/* 0674 */ addiu  $t8, $zero, 0x1
/* 0678 */ or     $a0, $s0, $zero
/* 067C */ bnez   $t7, .L6A8
/* 0680 */ or     $a1, $s0, $zero
/* 0684 */ sb     $t8, 0xB($v1)
/* 0688 */ lw     $t9, GOT_envLightFxStart($gp)
/* 068C */ lhu    $a2, 0x6($v1)
/* 0690 */ sw     $zero, 0x14($sp)
/* 0694 */ sw     $zero, 0x10($sp)
/* 0698 */ jalr   $t9
/* 069C */ or     $a3, $zero, $zero
/* 06A0 */ b      .L6F4
/* 06A4 */ lw     $gp, 0x20($sp)
.L6A8:
/* 06A8 */ mtc1   $at, $f4
.L6AC:
/* 06AC */ nop
/* 06B0 */ add.s  $f6, $f2, $f4
/* 06B4 */ c.lt.s $f6, $f0
/* 06B8 */ nop
/* 06BC */ bc1fl  .L6F8
/* 06C0 */ or     $v0, $zero, $zero
/* 06C4 */ lb     $t9, 0xB($v1)
/* 06C8 */ or     $a0, $s0, $zero
/* 06CC */ or     $a1, $s0, $zero
/* 06D0 */ beqz   $t9, .L6F4
/* 06D4 */ or     $a3, $zero, $zero
/* 06D8 */ sb     $zero, 0xB($v1)
/* 06DC */ lw     $t9, GOT_envLightFxStart($gp)
/* 06E0 */ lhu    $a2, 0x8($v1)
/* 06E4 */ sw     $zero, 0x14($sp)
/* 06E8 */ jalr   $t9
/* 06EC */ sw     $zero, 0x10($sp)
/* 06F0 */ lw     $gp, 0x20($sp)
.L6F4:
/* 06F4 */ or     $v0, $zero, $zero
.L6F8:
/* 06F8 */ lw     $ra, 0x24($sp)
/* 06FC */ lw     $s0, 0x1C($sp)
/* 0700 */ addiu  $sp, $sp, 0x30
/* 0704 */ jr     $ra
/* 0708 */ nop
/* 070C */ nop
