# DLL 491 (id 0x811A): WGSH_projball (objects: WGSH_projball)
# text 0x750, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   WGSH_projball_ctor
dll_dtor   WGSH_projball_dtor
dll_export WGSH_projball_setup  # 0
dll_export WGSH_projball_control  # 1
dll_export WGSH_projball_update  # 2
dll_export WGSH_projball_print  # 3
dll_export WGSH_projball_free  # 4
dll_export WGSH_projball_getModelFlags  # 5
dll_export WGSH_projball_getStateSize  # 6
dll_header_end

dll_got
got_import objSetAttack, 0x10
got_import envLightFxStart, 0x14
got_import gDLL_amsfx, 0x18
got_import gDLL_partfx, 0x1C
got_import objClearAttack, 0x20
got_import objFreeObject, 0x24
got_import D_8008C950, 0x28
got_import D_8008C958, 0x2C
got_import gDLL_expgfx, 0x30
dll_gp_relocs
    .word WGSH_projball_setup
    .word WGSH_projball_control
    .word WGSH_projball_update
    .word WGSH_projball_free
dll_data_relocs
dll_got_end

dll_text

glabel WGSH_projball_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WGSH_projball_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WGSH_projball_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $ra, 0x24($sp)
/* 002C */ sw     $gp, 0x20($sp)
/* 0030 */ sw     $a1, 0x34($sp)
/* 0034 */ sw     $a2, 0x38($sp)
/* 0038 */ lw     $v0, 0x4C($a0)
/* 003C */ addiu  $a1, $zero, 0xF
/* 0040 */ addiu  $a2, $zero, 0x1
/* 0044 */ lb     $t6, 0x19($v0)
/* 0048 */ beqz   $t6, .L58
/* 004C */ nop
/* 0050 */ b      .L58
/* 0054 */ addiu  $a2, $zero, 0x3
.L58:
/* 0058 */ lw     $t9, GOT_objSetAttack($gp)
/* 005C */ or     $a3, $zero, $zero
/* 0060 */ sw     $v0, 0x2C($sp)
/* 0064 */ jalr   $t9
/* 0068 */ sw     $a0, 0x30($sp)
/* 006C */ lw     $v0, 0x2C($sp)
/* 0070 */ lw     $a0, 0x30($sp)
/* 0074 */ addiu  $at, $zero, 0x1
/* 0078 */ lb     $v1, 0x19($v0)
/* 007C */ lw     $gp, 0x20($sp)
/* 0080 */ addiu  $a2, $zero, 0x203
/* 0084 */ bne    $v1, $at, .LA8
/* 0088 */ or     $a1, $a0, $zero
/* 008C */ lw     $t9, GOT_envLightFxStart($gp)
/* 0090 */ or     $a3, $zero, $zero
/* 0094 */ sw     $zero, 0x10($sp)
/* 0098 */ jalr   $t9
/* 009C */ sw     $zero, 0x14($sp)
/* 00A0 */ b      .LF4
/* 00A4 */ lw     $gp, 0x20($sp)
.LA8:
/* 00A8 */ addiu  $at, $zero, 0x2
/* 00AC */ bne    $v1, $at, .LD8
/* 00B0 */ or     $a1, $a0, $zero
/* 00B4 */ lw     $t9, GOT_envLightFxStart($gp)
/* 00B8 */ or     $a1, $a0, $zero
/* 00BC */ addiu  $a2, $zero, 0x204
/* 00C0 */ or     $a3, $zero, $zero
/* 00C4 */ sw     $zero, 0x10($sp)
/* 00C8 */ jalr   $t9
/* 00CC */ sw     $zero, 0x14($sp)
/* 00D0 */ b      .LF4
/* 00D4 */ lw     $gp, 0x20($sp)
.LD8:
/* 00D8 */ lw     $t9, GOT_envLightFxStart($gp)
/* 00DC */ addiu  $a2, $zero, 0x201
/* 00E0 */ or     $a3, $zero, $zero
/* 00E4 */ sw     $zero, 0x10($sp)
/* 00E8 */ jalr   $t9
/* 00EC */ sw     $zero, 0x14($sp)
/* 00F0 */ lw     $gp, 0x20($sp)
.LF4:
/* 00F4 */ lw     $ra, 0x24($sp)
/* 00F8 */ addiu  $sp, $sp, 0x30
/* 00FC */ jr     $ra
/* 0100 */ nop

# export 1
glabel WGSH_projball_control
/* 0104 */ lui    $gp, 0x0
/* 0108 */ ori    $gp, $gp, 0x0
/* 010C */ nop
/* 0110 */ addiu  $sp, $sp, -0x60
/* 0114 */ sw     $s0, 0x28($sp)
/* 0118 */ mtc1   $zero, $f0
/* 011C */ or     $s0, $a0, $zero
/* 0120 */ sw     $ra, 0x34($sp)
/* 0124 */ sw     $gp, 0x30($sp)
/* 0128 */ sw     $s1, 0x2C($sp)
/* 012C */ lw     $v0, 0x4C($s0)
/* 0130 */ lw     $s1, 0xB8($s0)
/* 0134 */ swc1   $f0, 0x4C($sp)
/* 0138 */ swc1   $f0, 0x50($sp)
/* 013C */ swc1   $f0, 0x54($sp)
/* 0140 */ lb     $t6, 0x19($v0)
/* 0144 */ mtc1   $t6, $f4
/* 0148 */ nop
/* 014C */ cvt.s.w $f6, $f4
/* 0150 */ swc1   $f6, 0x48($sp)
/* 0154 */ lbu    $v1, 0x36($s1)
/* 0158 */ andi   $t7, $v1, 0x1
/* 015C */ bnel   $t7, $zero, .L188
/* 0160 */ lw     $t9, 0x54($s0)
/* 0164 */ lwc1   $f8, 0xC($s0)
/* 0168 */ ori    $t8, $v1, 0x1
/* 016C */ swc1   $f8, 0x8($s1)
/* 0170 */ lwc1   $f10, 0x10($s0)
/* 0174 */ swc1   $f10, 0xC($s1)
/* 0178 */ lwc1   $f16, 0x14($s0)
/* 017C */ sb     $t8, 0x36($s1)
/* 0180 */ swc1   $f16, 0x10($s1)
/* 0184 */ lw     $t9, 0x54($s0)
.L188:
/* 0188 */ lb     $t0, 0x9D($t9)
/* 018C */ beql   $t0, $zero, .L284
/* 0190 */ lh     $t4, 0x32($s1)
/* 0194 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0198 */ sw     $zero, 0x10($sp)
/* 019C */ sw     $zero, 0x14($sp)
/* 01A0 */ lw     $t1, 0x0($t1)
/* 01A4 */ sw     $zero, 0x18($sp)
/* 01A8 */ or     $a0, $s0, $zero
/* 01AC */ lw     $t2, 0x0($t1)
/* 01B0 */ addiu  $a1, $zero, 0x6C3
/* 01B4 */ addiu  $a2, $zero, 0x7F
/* 01B8 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 01BC */ or     $a3, $zero, $zero
/* 01C0 */ jalr   $t9
/* 01C4 */ nop
/* 01C8 */ lw     $gp, 0x30($sp)
/* 01CC */ addiu  $t3, $zero, -0x1
/* 01D0 */ sw     $t3, 0x10($sp)
/* 01D4 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 01D8 */ sw     $zero, 0x14($sp)
/* 01DC */ or     $a0, $s0, $zero
/* 01E0 */ lw     $t4, 0x0($t4)
/* 01E4 */ addiu  $a1, $zero, 0x2A0
/* 01E8 */ addiu  $a2, $sp, 0x40
/* 01EC */ lw     $t5, 0x0($t4)
/* 01F0 */ addiu  $a3, $zero, 0x1
/* 01F4 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 01F8 */ jalr   $t9
/* 01FC */ nop
/* 0200 */ lw     $gp, 0x30($sp)
/* 0204 */ addiu  $t6, $zero, -0x1
/* 0208 */ sw     $t6, 0x10($sp)
/* 020C */ lw     $t7, GOT_gDLL_partfx($gp)
/* 0210 */ sw     $zero, 0x14($sp)
/* 0214 */ or     $a0, $s0, $zero
/* 0218 */ lw     $t7, 0x0($t7)
/* 021C */ addiu  $a1, $zero, 0x2A0
/* 0220 */ addiu  $a2, $sp, 0x40
/* 0224 */ lw     $t8, 0x0($t7)
/* 0228 */ addiu  $a3, $zero, 0x1
/* 022C */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0230 */ jalr   $t9
/* 0234 */ nop
/* 0238 */ lw     $gp, 0x30($sp)
/* 023C */ addiu  $t0, $zero, -0x1
/* 0240 */ sw     $t0, 0x10($sp)
/* 0244 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 0248 */ sw     $zero, 0x14($sp)
/* 024C */ or     $a0, $s0, $zero
/* 0250 */ lw     $t1, 0x0($t1)
/* 0254 */ addiu  $a1, $zero, 0x2A0
/* 0258 */ addiu  $a2, $sp, 0x40
/* 025C */ lw     $t2, 0x0($t1)
/* 0260 */ addiu  $a3, $zero, 0x1
/* 0264 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0268 */ jalr   $t9
/* 026C */ nop
/* 0270 */ lw     $gp, 0x30($sp)
/* 0274 */ addiu  $t3, $zero, 0x32
/* 0278 */ mtc1   $zero, $f0
/* 027C */ sh     $t3, 0x32($s1)
/* 0280 */ lh     $t4, 0x32($s1)
.L284:
/* 0284 */ beql   $t4, $zero, .L320
/* 0288 */ lwc1   $f18, 0xC($s0)
/* 028C */ lbu    $t5, 0x36($s1)
/* 0290 */ or     $a0, $s0, $zero
/* 0294 */ or     $a1, $s0, $zero
/* 0298 */ andi   $t6, $t5, 0x2
/* 029C */ bnez   $t6, .L2CC
/* 02A0 */ addiu  $a2, $zero, 0x1
/* 02A4 */ lw     $t9, GOT_envLightFxStart($gp)
/* 02A8 */ or     $a3, $zero, $zero
/* 02AC */ sw     $zero, 0x10($sp)
/* 02B0 */ jalr   $t9
/* 02B4 */ sw     $zero, 0x14($sp)
/* 02B8 */ lbu    $t7, 0x36($s1)
/* 02BC */ lw     $gp, 0x30($sp)
/* 02C0 */ mtc1   $zero, $f0
/* 02C4 */ ori    $t8, $t7, 0x2
/* 02C8 */ sb     $t8, 0x36($s1)
.L2CC:
/* 02CC */ swc1   $f0, 0x24($s0)
/* 02D0 */ swc1   $f0, 0x28($s0)
/* 02D4 */ swc1   $f0, 0x2C($s0)
/* 02D8 */ lw     $t9, GOT_objClearAttack($gp)
/* 02DC */ or     $a0, $s0, $zero
/* 02E0 */ jalr   $t9
/* 02E4 */ nop
/* 02E8 */ lh     $t0, 0x32($s1)
/* 02EC */ lw     $gp, 0x30($sp)
/* 02F0 */ addiu  $t1, $t0, -0x1
/* 02F4 */ sh     $t1, 0x32($s1)
/* 02F8 */ lh     $t2, 0x32($s1)
/* 02FC */ bgtzl  $t2, .L538
/* 0300 */ lw     $ra, 0x34($sp)
/* 0304 */ lw     $t9, GOT_objFreeObject($gp)
/* 0308 */ or     $a0, $s0, $zero
/* 030C */ jalr   $t9
/* 0310 */ nop
/* 0314 */ b      .L534
/* 0318 */ lw     $gp, 0x30($sp)
/* 031C */ lwc1   $f18, 0xC($s0)
.L320:
/* 0320 */ lwc1   $f4, 0x10($s0)
/* 0324 */ lwc1   $f6, 0x14($s0)
/* 0328 */ lw     $v0, GOT_D_8008C950($gp)
/* 032C */ swc1   $f18, 0x80($s0)
/* 0330 */ swc1   $f4, 0x84($s0)
/* 0334 */ swc1   $f6, 0x88($s0)
/* 0338 */ lh     $t9, 0x2E($s1)
/* 033C */ lbu    $t3, 0x0($v0)
/* 0340 */ lh     $t5, 0x0($s0)
/* 0344 */ lh     $t1, 0x4($s0)
/* 0348 */ multu  $t9, $t3
/* 034C */ lw     $t3, GOT_gDLL_partfx($gp)
/* 0350 */ addiu  $t9, $zero, -0x1
/* 0354 */ or     $a0, $s0, $zero
/* 0358 */ addiu  $a1, $zero, 0x29D
/* 035C */ addiu  $a2, $sp, 0x40
/* 0360 */ addiu  $a3, $zero, 0x4
/* 0364 */ mflo   $t4
/* 0368 */ addu   $t6, $t5, $t4
/* 036C */ sh     $t6, 0x0($s0)
/* 0370 */ lh     $t7, 0x2C($s1)
/* 0374 */ lbu    $t8, 0x0($v0)
/* 0378 */ multu  $t7, $t8
/* 037C */ mflo   $t0
/* 0380 */ addu   $t2, $t1, $t0
/* 0384 */ sh     $t2, 0x4($s0)
/* 0388 */ lw     $t3, 0x0($t3)
/* 038C */ sw     $zero, 0x14($sp)
/* 0390 */ sw     $t9, 0x10($sp)
/* 0394 */ lw     $t5, 0x0($t3)
/* 0398 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 039C */ jalr   $t9
/* 03A0 */ nop
/* 03A4 */ lw     $gp, 0x30($sp)
/* 03A8 */ lh     $t4, 0x30($s1)
/* 03AC */ lw     $v1, GOT_D_8008C950($gp)
/* 03B0 */ lbu    $t6, 0x0($v1)
/* 03B4 */ subu   $t7, $t4, $t6
/* 03B8 */ sh     $t7, 0x30($s1)
/* 03BC */ lh     $t8, 0x30($s1)
/* 03C0 */ bgtz   $t8, .L47C
/* 03C4 */ nop
/* 03C8 */ lw     $t0, GOT_gDLL_partfx($gp)
/* 03CC */ addiu  $t1, $zero, -0x1
/* 03D0 */ sw     $t1, 0x10($sp)
/* 03D4 */ lw     $t0, 0x0($t0)
/* 03D8 */ sw     $zero, 0x14($sp)
/* 03DC */ or     $a0, $s0, $zero
/* 03E0 */ lw     $t2, 0x0($t0)
/* 03E4 */ addiu  $a1, $zero, 0x29E
/* 03E8 */ addiu  $a2, $sp, 0x40
/* 03EC */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 03F0 */ addiu  $a3, $zero, 0x4
/* 03F4 */ jalr   $t9
/* 03F8 */ nop
/* 03FC */ lw     $gp, 0x30($sp)
/* 0400 */ addiu  $t3, $zero, -0x1
/* 0404 */ sw     $t3, 0x10($sp)
/* 0408 */ lw     $t5, GOT_gDLL_partfx($gp)
/* 040C */ sw     $zero, 0x14($sp)
/* 0410 */ or     $a0, $s0, $zero
/* 0414 */ lw     $t5, 0x0($t5)
/* 0418 */ addiu  $a1, $zero, 0x29F
/* 041C */ addiu  $a2, $sp, 0x40
/* 0420 */ lw     $t4, 0x0($t5)
/* 0424 */ addiu  $a3, $zero, 0x4
/* 0428 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 042C */ jalr   $t9
/* 0430 */ nop
/* 0434 */ lw     $gp, 0x30($sp)
/* 0438 */ addiu  $t6, $zero, -0x1
/* 043C */ sw     $t6, 0x10($sp)
/* 0440 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 0444 */ sw     $zero, 0x14($sp)
/* 0448 */ or     $a0, $s0, $zero
/* 044C */ lw     $t7, 0x0($t7)
/* 0450 */ addiu  $a1, $zero, 0x2A1
/* 0454 */ addiu  $a2, $sp, 0x40
/* 0458 */ lw     $t8, 0x0($t7)
/* 045C */ addiu  $a3, $zero, 0x4
/* 0460 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0464 */ jalr   $t9
/* 0468 */ nop
/* 046C */ lw     $gp, 0x30($sp)
/* 0470 */ addiu  $t1, $zero, 0x32
/* 0474 */ sh     $t1, 0x30($s1)
/* 0478 */ lw     $v1, GOT_D_8008C950($gp)
.L47C:
/* 047C */ lw     $v0, GOT_D_8008C958($gp)
/* 0480 */ lwc1   $f8, 0x24($s0)
/* 0484 */ lwc1   $f18, 0x8($s1)
/* 0488 */ lwc1   $f10, 0x0($v0)
/* 048C */ lhu    $t0, 0x34($s1)
/* 0490 */ mul.s  $f16, $f8, $f10
/* 0494 */ add.s  $f4, $f18, $f16
/* 0498 */ lwc1   $f18, 0xC($s1)
/* 049C */ swc1   $f4, 0x8($s1)
/* 04A0 */ lwc1   $f6, 0x28($s0)
/* 04A4 */ lwc1   $f8, 0x0($v0)
/* 04A8 */ mul.s  $f10, $f6, $f8
/* 04AC */ add.s  $f16, $f18, $f10
/* 04B0 */ lwc1   $f18, 0x10($s1)
/* 04B4 */ swc1   $f16, 0xC($s1)
/* 04B8 */ lwc1   $f4, 0x2C($s0)
/* 04BC */ lwc1   $f6, 0x0($v0)
/* 04C0 */ lwc1   $f16, 0x8($s1)
/* 04C4 */ mul.s  $f8, $f4, $f6
/* 04C8 */ add.s  $f10, $f18, $f8
/* 04CC */ swc1   $f10, 0x10($s1)
/* 04D0 */ lbu    $t2, 0x0($v1)
/* 04D4 */ sll    $t3, $t2, 2
/* 04D8 */ subu   $t3, $t3, $t2
/* 04DC */ sll    $t3, $t3, 4
/* 04E0 */ subu   $t3, $t3, $t2
/* 04E4 */ sll    $t3, $t3, 3
/* 04E8 */ subu   $t3, $t3, $t2
/* 04EC */ sll    $t3, $t3, 2
/* 04F0 */ addu   $t5, $t0, $t3
/* 04F4 */ sh     $t5, 0x34($s1)
/* 04F8 */ swc1   $f16, 0xC($s0)
/* 04FC */ lwc1   $f4, 0xC($s1)
/* 0500 */ lw     $t4, 0xDC($s0)
/* 0504 */ swc1   $f4, 0x10($s0)
/* 0508 */ lwc1   $f6, 0x10($s1)
/* 050C */ swc1   $f6, 0x14($s0)
/* 0510 */ lbu    $t6, 0x0($v1)
/* 0514 */ subu   $t7, $t4, $t6
/* 0518 */ bgez   $t7, .L534
/* 051C */ sw     $t7, 0xDC($s0)
/* 0520 */ lw     $t9, GOT_objFreeObject($gp)
/* 0524 */ or     $a0, $s0, $zero
/* 0528 */ jalr   $t9
/* 052C */ nop
/* 0530 */ lw     $gp, 0x30($sp)
.L534:
/* 0534 */ lw     $ra, 0x34($sp)
.L538:
/* 0538 */ lw     $s0, 0x28($sp)
/* 053C */ lw     $s1, 0x2C($sp)
/* 0540 */ jr     $ra
/* 0544 */ addiu  $sp, $sp, 0x60

# export 2
glabel WGSH_projball_update
/* 0548 */ lui    $gp, 0x0
/* 054C */ ori    $gp, $gp, 0x0
/* 0550 */ nop
/* 0554 */ addiu  $sp, $sp, -0x50
/* 0558 */ mtc1   $zero, $f0
/* 055C */ sw     $ra, 0x24($sp)
/* 0560 */ sw     $gp, 0x20($sp)
/* 0564 */ lw     $t6, 0xB8($a0)
/* 0568 */ sw     $t6, 0x4C($sp)
/* 056C */ lw     $v0, 0x4C($a0)
/* 0570 */ swc1   $f0, 0x40($sp)
/* 0574 */ swc1   $f0, 0x44($sp)
/* 0578 */ swc1   $f0, 0x48($sp)
/* 057C */ lb     $t7, 0x19($v0)
/* 0580 */ mtc1   $t7, $f4
/* 0584 */ nop
/* 0588 */ cvt.s.w $f6, $f4
/* 058C */ swc1   $f6, 0x3C($sp)
/* 0590 */ lw     $t8, 0x54($a0)
/* 0594 */ lw     $v1, 0x48($t8)
/* 0598 */ beql   $v1, $zero, .L668
/* 059C */ lw     $ra, 0x24($sp)
/* 05A0 */ lh     $t9, 0x46($v1)
/* 05A4 */ addiu  $at, $zero, 0x248
/* 05A8 */ beql   $t9, $at, .L668
/* 05AC */ lw     $ra, 0x24($sp)
/* 05B0 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 05B4 */ addiu  $t0, $zero, -0x1
/* 05B8 */ sw     $t0, 0x10($sp)
/* 05BC */ lw     $t1, 0x0($t1)
/* 05C0 */ sw     $zero, 0x14($sp)
/* 05C4 */ sw     $a0, 0x50($sp)
/* 05C8 */ lw     $t2, 0x0($t1)
/* 05CC */ addiu  $a1, $zero, 0x2A0
/* 05D0 */ addiu  $a2, $sp, 0x34
/* 05D4 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 05D8 */ addiu  $a3, $zero, 0x1
/* 05DC */ jalr   $t9
/* 05E0 */ nop
/* 05E4 */ lw     $gp, 0x20($sp)
/* 05E8 */ addiu  $t3, $zero, -0x1
/* 05EC */ sw     $t3, 0x10($sp)
/* 05F0 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 05F4 */ sw     $zero, 0x14($sp)
/* 05F8 */ lw     $a0, 0x50($sp)
/* 05FC */ lw     $t4, 0x0($t4)
/* 0600 */ addiu  $a1, $zero, 0x2A0
/* 0604 */ addiu  $a2, $sp, 0x34
/* 0608 */ lw     $t5, 0x0($t4)
/* 060C */ addiu  $a3, $zero, 0x1
/* 0610 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 0614 */ jalr   $t9
/* 0618 */ nop
/* 061C */ lw     $gp, 0x20($sp)
/* 0620 */ addiu  $t6, $zero, -0x1
/* 0624 */ sw     $t6, 0x10($sp)
/* 0628 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 062C */ sw     $zero, 0x14($sp)
/* 0630 */ lw     $a0, 0x50($sp)
/* 0634 */ lw     $t7, 0x0($t7)
/* 0638 */ addiu  $a1, $zero, 0x2A0
/* 063C */ addiu  $a2, $sp, 0x34
/* 0640 */ lw     $t8, 0x0($t7)
/* 0644 */ addiu  $a3, $zero, 0x1
/* 0648 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 064C */ jalr   $t9
/* 0650 */ nop
/* 0654 */ lw     $t1, 0x4C($sp)
/* 0658 */ lw     $gp, 0x20($sp)
/* 065C */ addiu  $t0, $zero, 0x32
/* 0660 */ sh     $t0, 0x32($t1)
/* 0664 */ lw     $ra, 0x24($sp)
.L668:
/* 0668 */ addiu  $sp, $sp, 0x50
/* 066C */ jr     $ra
/* 0670 */ nop

# export 3
glabel WGSH_projball_print
/* 0674 */ sw     $a0, 0x0($sp)
/* 0678 */ sw     $a1, 0x4($sp)
/* 067C */ sw     $a2, 0x8($sp)
/* 0680 */ sw     $a3, 0xC($sp)
/* 0684 */ jr     $ra
/* 0688 */ nop

# export 4
glabel WGSH_projball_free
/* 068C */ lui    $gp, 0x0
/* 0690 */ ori    $gp, $gp, 0x0
/* 0694 */ nop
/* 0698 */ addiu  $sp, $sp, -0x30
/* 069C */ sw     $ra, 0x24($sp)
/* 06A0 */ sw     $gp, 0x20($sp)
/* 06A4 */ sw     $a1, 0x34($sp)
/* 06A8 */ lw     $v0, 0xB8($a0)
/* 06AC */ or     $a1, $a0, $zero
/* 06B0 */ addiu  $a2, $zero, 0x1
/* 06B4 */ lbu    $t6, 0x36($v0)
/* 06B8 */ or     $a3, $zero, $zero
/* 06BC */ andi   $t7, $t6, 0x2
/* 06C0 */ bnez   $t7, .L6F8
/* 06C4 */ nop
/* 06C8 */ lw     $t9, GOT_envLightFxStart($gp)
/* 06CC */ sw     $zero, 0x10($sp)
/* 06D0 */ sw     $zero, 0x14($sp)
/* 06D4 */ sw     $v0, 0x2C($sp)
/* 06D8 */ jalr   $t9
/* 06DC */ sw     $a0, 0x30($sp)
/* 06E0 */ lw     $v0, 0x2C($sp)
/* 06E4 */ lw     $gp, 0x20($sp)
/* 06E8 */ lw     $a0, 0x30($sp)
/* 06EC */ lbu    $t8, 0x36($v0)
/* 06F0 */ ori    $t9, $t8, 0x2
/* 06F4 */ sb     $t9, 0x36($v0)
.L6F8:
/* 06F8 */ lw     $t0, GOT_gDLL_expgfx($gp)
/* 06FC */ lw     $t0, 0x0($t0)
/* 0700 */ lw     $t1, 0x0($t0)
/* 0704 */ lw     $t9, 0x18($t1)  # gDLL_expgfx[5]
/* 0708 */ jalr   $t9
/* 070C */ nop
/* 0710 */ lw     $gp, 0x20($sp)
/* 0714 */ lw     $ra, 0x24($sp)
/* 0718 */ addiu  $sp, $sp, 0x30
/* 071C */ jr     $ra
/* 0720 */ nop

# export 5
glabel WGSH_projball_getModelFlags
/* 0724 */ sw     $a0, 0x0($sp)
/* 0728 */ or     $v0, $zero, $zero
/* 072C */ jr     $ra
/* 0730 */ nop

# export 6
glabel WGSH_projball_getStateSize
/* 0734 */ sw     $a0, 0x0($sp)
/* 0738 */ sw     $a1, 0x4($sp)
/* 073C */ addiu  $v0, $zero, 0x38
/* 0740 */ jr     $ra
/* 0744 */ nop
/* 0748 */ nop
/* 074C */ nop
