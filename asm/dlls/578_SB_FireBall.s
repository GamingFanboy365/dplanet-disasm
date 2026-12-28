# DLL 578 (id 0x8171): SB_FireBall (objects: SB_FireBall)
# text 0x560, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   SB_FireBall_ctor
dll_dtor   SB_FireBall_dtor
dll_export SB_FireBall_setup  # 0
dll_export SB_FireBall_control  # 1
dll_export SB_FireBall_update  # 2
dll_export SB_FireBall_print  # 3
dll_export SB_FireBall_free  # 4
dll_export SB_FireBall_getModelFlags  # 5
dll_export SB_FireBall_getStateSize  # 6
dll_header_end

dll_got
got_import dllLoad, 0x10
got_import dllFree, 0x14
got_import D_8008C950, 0x18
got_import objFreeObject, 0x1C
got_import D_8008C958, 0x20
got_import texBlockModes, 0x24
got_import objDrawModel, 0x28
got_import texAllowModes, 0x2C
got_import gDLL_modgfx, 0x30
got_import gDLL_expgfx, 0x34
got_import gDLL_partfx, 0x38
dll_gp_relocs
    .word SB_FireBall_setup
    .word SB_FireBall_control
    .word SB_FireBall_print
    .word SB_FireBall_free
    .word SB_FireBall_trail
dll_data_relocs
dll_got_end

dll_text

glabel SB_FireBall_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SB_FireBall_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SB_FireBall_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $ra, 0x24($sp)
/* 002C */ sw     $gp, 0x20($sp)
/* 0030 */ sw     $a0, 0x30($sp)
/* 0034 */ sw     $a1, 0x34($sp)
/* 0038 */ sw     $a2, 0x38($sp)
/* 003C */ lw     $t6, 0x30($sp)
/* 0040 */ lw     $t9, GOT_dllLoad($gp)
/* 0044 */ addiu  $a0, $zero, 0x101D
/* 0048 */ lw     $t7, 0xB8($t6)
/* 004C */ addiu  $a1, $zero, 0x1
/* 0050 */ jalr   $t9
/* 0054 */ sw     $t7, 0x28($sp)
/* 0058 */ addiu  $t8, $zero, -0x1
/* 005C */ sw     $v0, 0x2C($sp)
/* 0060 */ sw     $t8, 0x10($sp)
/* 0064 */ sw     $zero, 0x14($sp)
/* 0068 */ lw     $t9, 0x0($v0)
/* 006C */ lui    $a3, 0x1
/* 0070 */ lw     $gp, 0x20($sp)
/* 0074 */ lw     $t9, 0x4($t9)
/* 0078 */ ori    $a3, $a3, 0x2
/* 007C */ lw     $a0, 0x30($sp)
/* 0080 */ addiu  $a1, $zero, 0x4
/* 0084 */ jalr   $t9
/* 0088 */ or     $a2, $zero, $zero
/* 008C */ lw     $gp, 0x20($sp)
/* 0090 */ lw     $a0, 0x2C($sp)
/* 0094 */ lw     $t9, GOT_dllFree($gp)
/* 0098 */ jalr   $t9
/* 009C */ nop
/* 00A0 */ lw     $v1, 0x28($sp)
/* 00A4 */ lw     $t1, 0x30($sp)
/* 00A8 */ lw     $gp, 0x20($sp)
/* 00AC */ addiu  $t0, $zero, 0x4B0
/* 00B0 */ sw     $t0, 0xDC($t1)
/* 00B4 */ sh     $zero, 0x6($v1)
/* 00B8 */ sb     $zero, 0x14($v1)
/* 00BC */ lw     $ra, 0x24($sp)
/* 00C0 */ addiu  $sp, $sp, 0x30
/* 00C4 */ jr     $ra
/* 00C8 */ nop

# export 1
glabel SB_FireBall_control
/* 00CC */ lui    $gp, 0x0
/* 00D0 */ ori    $gp, $gp, 0x0
/* 00D4 */ nop
/* 00D8 */ addiu  $sp, $sp, -0x38
/* 00DC */ sw     $s0, 0x18($sp)
/* 00E0 */ or     $s0, $a0, $zero
/* 00E4 */ sw     $ra, 0x24($sp)
/* 00E8 */ sw     $gp, 0x20($sp)
/* 00EC */ sw     $s1, 0x1C($sp)
/* 00F0 */ lw     $s1, 0xB8($s0)
/* 00F4 */ lw     $a3, 0x0($s1)
/* 00F8 */ bnez   $a3, .L108
/* 00FC */ nop
/* 0100 */ lw     $a3, 0xE0($s0)
/* 0104 */ sw     $a3, 0x0($s1)
.L108:
/* 0108 */ beql   $a3, $zero, .L2BC
/* 010C */ lw     $ra, 0x24($sp)
/* 0110 */ lw     $t8, GOT_D_8008C950($gp)
/* 0114 */ sh     $zero, 0x0($s0)
/* 0118 */ lh     $t7, 0x4($s0)
/* 011C */ lbu    $t8, 0x0($t8)
/* 0120 */ addiu  $a1, $sp, 0x30
/* 0124 */ addiu  $a2, $sp, 0x2C
/* 0128 */ negu   $at, $t8
/* 012C */ sll    $t9, $at, 2
/* 0130 */ subu   $t9, $t9, $at
/* 0134 */ sll    $t9, $t9, 3
/* 0138 */ addu   $t9, $t9, $at
/* 013C */ sll    $t9, $t9, 5
/* 0140 */ addu   $t0, $t7, $t9
/* 0144 */ sh     $t0, 0x4($s0)
/* 0148 */ lw     $a3, 0x0($s1)
/* 014C */ lw     $t1, 0x68($a3)
/* 0150 */ or     $a0, $a3, $zero
/* 0154 */ lw     $t2, 0x0($t1)
/* 0158 */ lw     $t9, 0x2C($t2)
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ lw     $gp, 0x20($sp)
/* 0168 */ lw     $t3, 0xDC($s0)
/* 016C */ lw     $t4, GOT_D_8008C950($gp)
/* 0170 */ lbu    $t4, 0x0($t4)
/* 0174 */ subu   $t5, $t3, $t4
/* 0178 */ bgez   $t5, .L194
/* 017C */ sw     $t5, 0xDC($s0)
/* 0180 */ lw     $t9, GOT_objFreeObject($gp)
/* 0184 */ or     $a0, $s0, $zero
/* 0188 */ jalr   $t9
/* 018C */ nop
/* 0190 */ lw     $gp, 0x20($sp)
.L194:
/* 0194 */ lb     $t8, 0x14($s1)
/* 0198 */ lui    $at, 0x3E80
/* 019C */ mtc1   $at, $f16
/* 01A0 */ bnel   $t8, $zero, .L1CC
/* 01A4 */ lwc1   $f10, 0x30($sp)
/* 01A8 */ lwc1   $f4, 0x24($s0)
/* 01AC */ addiu  $t7, $zero, 0x1
/* 01B0 */ swc1   $f4, 0x8($s1)
/* 01B4 */ lwc1   $f6, 0x28($s0)
/* 01B8 */ swc1   $f6, 0xC($s1)
/* 01BC */ lwc1   $f8, 0x2C($s0)
/* 01C0 */ sb     $t7, 0x14($s1)
/* 01C4 */ swc1   $f8, 0x10($s1)
/* 01C8 */ lwc1   $f10, 0x30($sp)
.L1CC:
/* 01CC */ lw     $v0, GOT_D_8008C958($gp)
/* 01D0 */ lwc1   $f8, 0x14($s0)
/* 01D4 */ mul.s  $f18, $f10, $f16
/* 01D8 */ lwc1   $f4, 0x0($v0)
/* 01DC */ lw     $t9, GOT_text($gp)
/* 01E0 */ or     $a0, $s0, $zero
/* 01E4 */ addiu  $t9, $t9, %lo(SB_FireBall_trail)
/* 01E8 */ mul.s  $f6, $f18, $f4
/* 01EC */ sub.s  $f10, $f8, $f6
/* 01F0 */ lwc1   $f8, 0xC($s0)
/* 01F4 */ swc1   $f10, 0x14($s0)
/* 01F8 */ lwc1   $f16, 0x8($s1)
/* 01FC */ lwc1   $f18, 0x0($v0)
/* 0200 */ mul.s  $f4, $f16, $f18
/* 0204 */ add.s  $f6, $f8, $f4
/* 0208 */ lwc1   $f8, 0x10($s0)
/* 020C */ swc1   $f6, 0xC($s0)
/* 0210 */ lwc1   $f10, 0xC($s1)
/* 0214 */ lwc1   $f16, 0x0($v0)
/* 0218 */ mul.s  $f18, $f10, $f16
/* 021C */ add.s  $f4, $f8, $f18
/* 0220 */ lwc1   $f8, 0x14($s0)
/* 0224 */ swc1   $f4, 0x10($s0)
/* 0228 */ lwc1   $f6, 0x10($s1)
/* 022C */ lwc1   $f10, 0x0($v0)
/* 0230 */ mul.s  $f16, $f6, $f10
/* 0234 */ add.s  $f18, $f8, $f16
/* 0238 */ jalr   $t9
/* 023C */ swc1   $f18, 0x14($s0)
/* 0240 */ lh     $t0, 0x4($s1)
/* 0244 */ lw     $gp, 0x20($sp)
/* 0248 */ slti   $at, $t0, 0x10
/* 024C */ bnel   $at, $zero, .L298
/* 0250 */ lw     $v0, 0x54($s0)
/* 0254 */ lw     $t2, 0x54($s0)
/* 0258 */ addiu  $t1, $zero, 0x5
/* 025C */ addiu  $t9, $zero, 0x1
/* 0260 */ sb     $t1, 0x5F($t2)
/* 0264 */ lw     $t3, 0x54($s0)
/* 0268 */ addiu  $v1, $zero, 0x10
/* 026C */ sb     $t9, 0x60($t3)
/* 0270 */ lw     $t4, 0x54($s0)
/* 0274 */ sw     $v1, 0x40($t4)
/* 0278 */ lw     $t5, 0x54($s0)
/* 027C */ sw     $v1, 0x44($t5)
/* 0280 */ lw     $v0, 0x54($s0)
/* 0284 */ lh     $t6, 0x58($v0)
/* 0288 */ ori    $t8, $t6, 0x1
/* 028C */ b      .L2A4
/* 0290 */ sh     $t8, 0x58($v0)
/* 0294 */ lw     $v0, 0x54($s0)
.L298:
/* 0298 */ lh     $t7, 0x58($v0)
/* 029C */ andi   $t0, $t7, 0xFFFE
/* 02A0 */ sh     $t0, 0x58($v0)
.L2A4:
/* 02A4 */ lw     $t2, GOT_D_8008C950($gp)
/* 02A8 */ lh     $t1, 0x4($s1)
/* 02AC */ lbu    $t2, 0x0($t2)
/* 02B0 */ addu   $t9, $t1, $t2
/* 02B4 */ sh     $t9, 0x4($s1)
/* 02B8 */ lw     $ra, 0x24($sp)
.L2BC:
/* 02BC */ lw     $s0, 0x18($sp)
/* 02C0 */ lw     $s1, 0x1C($sp)
/* 02C4 */ jr     $ra
/* 02C8 */ addiu  $sp, $sp, 0x38

# export 2
glabel SB_FireBall_update
/* 02CC */ sw     $a0, 0x0($sp)
/* 02D0 */ jr     $ra
/* 02D4 */ nop

# export 3
glabel SB_FireBall_print
/* 02D8 */ lui    $gp, 0x0
/* 02DC */ ori    $gp, $gp, 0x0
/* 02E0 */ nop
/* 02E4 */ addiu  $sp, $sp, -0x28
/* 02E8 */ sw     $ra, 0x24($sp)
/* 02EC */ sw     $gp, 0x20($sp)
/* 02F0 */ sw     $a0, 0x28($sp)
/* 02F4 */ sw     $a1, 0x2C($sp)
/* 02F8 */ sw     $a2, 0x30($sp)
/* 02FC */ sw     $a3, 0x34($sp)
/* 0300 */ lb     $t6, 0x3F($sp)
/* 0304 */ beql   $t6, $zero, .L368
/* 0308 */ lw     $ra, 0x24($sp)
/* 030C */ lw     $t9, GOT_texBlockModes($gp)
/* 0310 */ addiu  $a0, $zero, 0x8
/* 0314 */ jalr   $t9
/* 0318 */ nop
/* 031C */ lw     $gp, 0x20($sp)
/* 0320 */ lui    $at, 0x3F80
/* 0324 */ mtc1   $at, $f4
/* 0328 */ lw     $t9, GOT_objDrawModel($gp)
/* 032C */ lw     $t7, 0x38($sp)
/* 0330 */ lw     $a0, 0x28($sp)
/* 0334 */ lw     $a1, 0x2C($sp)
/* 0338 */ lw     $a2, 0x30($sp)
/* 033C */ lw     $a3, 0x34($sp)
/* 0340 */ swc1   $f4, 0x14($sp)
/* 0344 */ jalr   $t9
/* 0348 */ sw     $t7, 0x10($sp)
/* 034C */ lw     $gp, 0x20($sp)
/* 0350 */ addiu  $a0, $zero, 0x8
/* 0354 */ lw     $t9, GOT_texAllowModes($gp)
/* 0358 */ jalr   $t9
/* 035C */ nop
/* 0360 */ lw     $gp, 0x20($sp)
/* 0364 */ lw     $ra, 0x24($sp)
.L368:
/* 0368 */ addiu  $sp, $sp, 0x28
/* 036C */ jr     $ra
/* 0370 */ nop

# export 4
glabel SB_FireBall_free
/* 0374 */ lui    $gp, 0x0
/* 0378 */ ori    $gp, $gp, 0x0
/* 037C */ nop
/* 0380 */ addiu  $sp, $sp, -0x20
/* 0384 */ sw     $ra, 0x1C($sp)
/* 0388 */ sw     $gp, 0x18($sp)
/* 038C */ sw     $a0, 0x20($sp)
/* 0390 */ sw     $a1, 0x24($sp)
/* 0394 */ lw     $t6, GOT_gDLL_modgfx($gp)
/* 0398 */ lw     $a0, 0x20($sp)
/* 039C */ lw     $t6, 0x0($t6)
/* 03A0 */ lw     $t7, 0x0($t6)
/* 03A4 */ lw     $t9, 0x18($t7)  # gDLL_modgfx[5]
/* 03A8 */ jalr   $t9
/* 03AC */ nop
/* 03B0 */ lw     $gp, 0x18($sp)
/* 03B4 */ lw     $a0, 0x20($sp)
/* 03B8 */ lw     $t8, GOT_gDLL_expgfx($gp)
/* 03BC */ lw     $t8, 0x0($t8)
/* 03C0 */ lw     $t0, 0x0($t8)
/* 03C4 */ lw     $t9, 0x18($t0)  # gDLL_expgfx[5]
/* 03C8 */ jalr   $t9
/* 03CC */ nop
/* 03D0 */ lw     $gp, 0x18($sp)
/* 03D4 */ lw     $ra, 0x1C($sp)
/* 03D8 */ addiu  $sp, $sp, 0x20
/* 03DC */ jr     $ra
/* 03E0 */ nop

# export 5
glabel SB_FireBall_getModelFlags
/* 03E4 */ sw     $a0, 0x0($sp)
/* 03E8 */ or     $v0, $zero, $zero
/* 03EC */ jr     $ra
/* 03F0 */ nop

# export 6
glabel SB_FireBall_getStateSize
/* 03F4 */ sw     $a0, 0x0($sp)
/* 03F8 */ sw     $a1, 0x4($sp)
/* 03FC */ addiu  $v0, $zero, 0x18
/* 0400 */ jr     $ra
/* 0404 */ nop

# starts one particle 0x9D and three 0xA1 each frame
glabel SB_FireBall_trail
/* 0408 */ lui    $gp, 0x0
/* 040C */ ori    $gp, $gp, 0x0
/* 0410 */ nop
/* 0414 */ addiu  $sp, $sp, -0x50
/* 0418 */ mtc1   $zero, $f0
/* 041C */ sw     $ra, 0x24($sp)
/* 0420 */ sw     $gp, 0x20($sp)
/* 0424 */ sw     $a0, 0x50($sp)
/* 0428 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 042C */ lui    $at, 0x3F80
/* 0430 */ mtc1   $at, $f4
/* 0434 */ lw     $t7, 0x0($t7)
/* 0438 */ addiu  $t6, $zero, -0x1
/* 043C */ swc1   $f0, 0x38($sp)
/* 0440 */ swc1   $f0, 0x3C($sp)
/* 0444 */ swc1   $f0, 0x40($sp)
/* 0448 */ sh     $zero, 0x30($sp)
/* 044C */ sh     $zero, 0x2E($sp)
/* 0450 */ sh     $zero, 0x2C($sp)
/* 0454 */ sw     $t6, 0x10($sp)
/* 0458 */ sw     $zero, 0x14($sp)
/* 045C */ swc1   $f4, 0x34($sp)
/* 0460 */ lw     $t8, 0x0($t7)
/* 0464 */ lw     $a0, 0x50($sp)
/* 0468 */ addiu  $a1, $zero, 0x9D
/* 046C */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0470 */ or     $a2, $zero, $zero
/* 0474 */ addiu  $a3, $zero, 0x1
/* 0478 */ jalr   $t9
/* 047C */ nop
/* 0480 */ lui    $at, 0x420C
/* 0484 */ mtc1   $at, $f2
/* 0488 */ mtc1   $zero, $f0
/* 048C */ lw     $gp, 0x20($sp)
/* 0490 */ addiu  $t0, $zero, -0x1
/* 0494 */ div.s  $f6, $f0, $f2
/* 0498 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 049C */ sw     $t0, 0x10($sp)
/* 04A0 */ sw     $zero, 0x14($sp)
/* 04A4 */ lw     $t1, 0x0($t1)
/* 04A8 */ lw     $a0, 0x50($sp)
/* 04AC */ addiu  $a1, $zero, 0xA1
/* 04B0 */ addiu  $a2, $sp, 0x2C
/* 04B4 */ addiu  $a3, $zero, 0x1
/* 04B8 */ div.s  $f8, $f0, $f2
/* 04BC */ swc1   $f6, 0x38($sp)
/* 04C0 */ div.s  $f10, $f0, $f2
/* 04C4 */ swc1   $f8, 0x3C($sp)
/* 04C8 */ swc1   $f10, 0x40($sp)
/* 04CC */ lw     $t2, 0x0($t1)
/* 04D0 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 04D4 */ jalr   $t9
/* 04D8 */ nop
/* 04DC */ lw     $gp, 0x20($sp)
/* 04E0 */ addiu  $t3, $zero, -0x1
/* 04E4 */ sw     $t3, 0x10($sp)
/* 04E8 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 04EC */ sw     $zero, 0x14($sp)
/* 04F0 */ lw     $a0, 0x50($sp)
/* 04F4 */ lw     $t4, 0x0($t4)
/* 04F8 */ addiu  $a1, $zero, 0xA1
/* 04FC */ addiu  $a2, $sp, 0x2C
/* 0500 */ lw     $t5, 0x0($t4)
/* 0504 */ addiu  $a3, $zero, 0x1
/* 0508 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 050C */ jalr   $t9
/* 0510 */ nop
/* 0514 */ lw     $gp, 0x20($sp)
/* 0518 */ addiu  $t6, $zero, -0x1
/* 051C */ sw     $t6, 0x10($sp)
/* 0520 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 0524 */ sw     $zero, 0x14($sp)
/* 0528 */ lw     $a0, 0x50($sp)
/* 052C */ lw     $t7, 0x0($t7)
/* 0530 */ addiu  $a1, $zero, 0xA1
/* 0534 */ addiu  $a2, $sp, 0x2C
/* 0538 */ lw     $t8, 0x0($t7)
/* 053C */ addiu  $a3, $zero, 0x1
/* 0540 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0544 */ jalr   $t9
/* 0548 */ nop
/* 054C */ lw     $gp, 0x20($sp)
/* 0550 */ lw     $ra, 0x24($sp)
/* 0554 */ addiu  $sp, $sp, 0x50
/* 0558 */ jr     $ra
/* 055C */ nop
