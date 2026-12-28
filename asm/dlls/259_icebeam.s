# DLL 259 (id 0x8032): icebeam (objects: icebeam)
# text 0x700, rodata 0x0, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   icebeam_ctor
dll_dtor   icebeam_dtor
dll_export icebeam_setup  # 0
dll_export icebeam_control  # 1
dll_export icebeam_update  # 2
dll_export icebeam_print  # 3
dll_export icebeam_free  # 4
dll_export icebeam_getModelFlags  # 5
dll_export icebeam_getStateSize  # 6
dll_header_end

dll_got
got_import objSetAttack, 0x10
got_import objClearAttack, 0x14
got_import objFreeObject, 0x18
got_import D_8008C958, 0x1C
got_import D_8008C950, 0x20
got_import mathSinF, 0x24
got_import mathCosF, 0x28
got_import gDLL_expgfx, 0x2C
got_import arctan2f, 0x30
got_import sqrtf, 0x34
dll_gp_relocs
    .word icebeam_setup
    .word icebeam_control
    .word icebeam_free
    .word icebeam_homeOnTarget
dll_data_relocs
dll_got_end

dll_text

glabel icebeam_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel icebeam_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel icebeam_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x2C($sp)
/* 0034 */ sw     $a2, 0x30($sp)
/* 0038 */ lw     $v1, 0x4C($a0)
/* 003C */ lw     $v0, 0xB8($a0)
/* 0040 */ addiu  $a1, $zero, 0x19
/* 0044 */ lb     $t6, 0x19($v1)
/* 0048 */ addiu  $a2, $zero, 0x1
/* 004C */ beqz   $t6, .L5C
/* 0050 */ nop
/* 0054 */ b      .L5C
/* 0058 */ addiu  $a2, $zero, 0x3
.L5C:
/* 005C */ lw     $t9, GOT_objSetAttack($gp)
/* 0060 */ or     $a3, $zero, $zero
/* 0064 */ sw     $v0, 0x24($sp)
/* 0068 */ jalr   $t9
/* 006C */ sw     $v1, 0x20($sp)
/* 0070 */ lw     $v1, 0x20($sp)
/* 0074 */ lw     $gp, 0x18($sp)
/* 0078 */ lw     $v0, 0x24($sp)
/* 007C */ lh     $t7, 0x1A($v1)
/* 0080 */ beql   $t7, $zero, .L98
/* 0084 */ lbu    $t0, 0x36($v0)
/* 0088 */ lbu    $t8, 0x36($v0)
/* 008C */ ori    $t9, $t8, 0x4
/* 0090 */ sb     $t9, 0x36($v0)
/* 0094 */ lbu    $t0, 0x36($v0)
.L98:
/* 0098 */ ori    $t1, $t0, 0x8
/* 009C */ sb     $t1, 0x36($v0)
/* 00A0 */ lw     $ra, 0x1C($sp)
/* 00A4 */ jr     $ra
/* 00A8 */ addiu  $sp, $sp, 0x28

# export 1
glabel icebeam_control
/* 00AC */ lui    $gp, 0x0
/* 00B0 */ ori    $gp, $gp, 0x0
/* 00B4 */ nop
/* 00B8 */ addiu  $sp, $sp, -0x28
/* 00BC */ sw     $s0, 0x14($sp)
/* 00C0 */ or     $s0, $a0, $zero
/* 00C4 */ sw     $ra, 0x1C($sp)
/* 00C8 */ sw     $gp, 0x18($sp)
/* 00CC */ lw     $a1, 0xB8($s0)
/* 00D0 */ lw     $a2, 0xE0($s0)
/* 00D4 */ lbu    $v0, 0x36($a1)
/* 00D8 */ andi   $t6, $v0, 0x1
/* 00DC */ bnel   $t6, $zero, .L108
/* 00E0 */ lh     $t8, 0x32($a1)
/* 00E4 */ lwc1   $f4, 0xC($s0)
/* 00E8 */ ori    $t7, $v0, 0x1
/* 00EC */ swc1   $f4, 0x8($a1)
/* 00F0 */ lwc1   $f6, 0x10($s0)
/* 00F4 */ swc1   $f6, 0xC($a1)
/* 00F8 */ lwc1   $f8, 0x14($s0)
/* 00FC */ sb     $t7, 0x36($a1)
/* 0100 */ swc1   $f8, 0x10($a1)
/* 0104 */ lh     $t8, 0x32($a1)
.L108:
/* 0108 */ beql   $t8, $zero, .L184
/* 010C */ lwc1   $f10, 0xC($s0)
/* 0110 */ lbu    $v0, 0x36($a1)
/* 0114 */ mtc1   $zero, $f0
/* 0118 */ andi   $t9, $v0, 0x2
/* 011C */ bnez   $t9, .L128
/* 0120 */ ori    $t0, $v0, 0x2
/* 0124 */ sb     $t0, 0x36($a1)
.L128:
/* 0128 */ swc1   $f0, 0x24($s0)
/* 012C */ swc1   $f0, 0x28($s0)
/* 0130 */ swc1   $f0, 0x2C($s0)
/* 0134 */ lw     $t9, GOT_objClearAttack($gp)
/* 0138 */ sw     $a1, 0x24($sp)
/* 013C */ or     $a0, $s0, $zero
/* 0140 */ jalr   $t9
/* 0144 */ nop
/* 0148 */ lw     $a1, 0x24($sp)
/* 014C */ lw     $gp, 0x18($sp)
/* 0150 */ lh     $t1, 0x32($a1)
/* 0154 */ addiu  $t2, $t1, -0x1
/* 0158 */ sh     $t2, 0x32($a1)
/* 015C */ lh     $t3, 0x32($a1)
/* 0160 */ bgtzl  $t3, .L300
/* 0164 */ lw     $ra, 0x1C($sp)
/* 0168 */ lw     $t9, GOT_objFreeObject($gp)
/* 016C */ or     $a0, $s0, $zero
/* 0170 */ jalr   $t9
/* 0174 */ nop
/* 0178 */ b      .L2FC
/* 017C */ lw     $gp, 0x18($sp)
/* 0180 */ lwc1   $f10, 0xC($s0)
.L184:
/* 0184 */ lwc1   $f16, 0x10($s0)
/* 0188 */ lwc1   $f18, 0x14($s0)
/* 018C */ swc1   $f10, 0x80($s0)
/* 0190 */ swc1   $f16, 0x84($s0)
/* 0194 */ beqz   $a2, .L1D8
/* 0198 */ swc1   $f18, 0x88($s0)
/* 019C */ lhu    $t4, 0xB0($a2)
/* 01A0 */ andi   $t5, $t4, 0x40
/* 01A4 */ beqz   $t5, .L1B4
/* 01A8 */ nop
/* 01AC */ b      .L1D8
/* 01B0 */ sw     $zero, 0xE0($s0)
.L1B4:
/* 01B4 */ lw     $t9, GOT_text($gp)
/* 01B8 */ or     $a0, $s0, $zero
/* 01BC */ sw     $a1, 0x24($sp)
/* 01C0 */ addiu  $t9, $t9, %lo(icebeam_homeOnTarget)
/* 01C4 */ jalr   $t9
/* 01C8 */ sw     $a2, 0x20($sp)
/* 01CC */ lw     $gp, 0x18($sp)
/* 01D0 */ lw     $a1, 0x24($sp)
/* 01D4 */ lw     $a2, 0x20($sp)
.L1D8:
/* 01D8 */ lw     $v0, GOT_D_8008C958($gp)
/* 01DC */ lwc1   $f4, 0x24($s0)
/* 01E0 */ lwc1   $f10, 0x8($a1)
/* 01E4 */ lwc1   $f6, 0x0($v0)
/* 01E8 */ lw     $t7, GOT_D_8008C950($gp)
/* 01EC */ lhu    $t6, 0x34($a1)
/* 01F0 */ mul.s  $f8, $f4, $f6
/* 01F4 */ add.s  $f16, $f10, $f8
/* 01F8 */ lwc1   $f10, 0xC($a1)
/* 01FC */ swc1   $f16, 0x8($a1)
/* 0200 */ lwc1   $f18, 0x28($s0)
/* 0204 */ lwc1   $f4, 0x0($v0)
/* 0208 */ mul.s  $f6, $f18, $f4
/* 020C */ add.s  $f8, $f10, $f6
/* 0210 */ lwc1   $f10, 0x10($a1)
/* 0214 */ swc1   $f8, 0xC($a1)
/* 0218 */ lwc1   $f16, 0x2C($s0)
/* 021C */ lwc1   $f18, 0x0($v0)
/* 0220 */ lwc1   $f8, 0x8($a1)
/* 0224 */ mul.s  $f4, $f16, $f18
/* 0228 */ add.s  $f6, $f10, $f4
/* 022C */ swc1   $f6, 0x10($a1)
/* 0230 */ lbu    $t7, 0x0($t7)
/* 0234 */ sll    $t8, $t7, 2
/* 0238 */ subu   $t8, $t8, $t7
/* 023C */ sll    $t8, $t8, 4
/* 0240 */ subu   $t8, $t8, $t7
/* 0244 */ sll    $t8, $t8, 3
/* 0248 */ subu   $t8, $t8, $t7
/* 024C */ sll    $t8, $t8, 2
/* 0250 */ addu   $t9, $t6, $t8
/* 0254 */ sh     $t9, 0x34($a1)
/* 0258 */ swc1   $f8, 0xC($s0)
/* 025C */ lwc1   $f16, 0xC($a1)
/* 0260 */ swc1   $f16, 0x10($s0)
/* 0264 */ lwc1   $f18, 0x10($a1)
/* 0268 */ beqz   $a2, .L2D0
/* 026C */ swc1   $f18, 0x14($s0)
/* 0270 */ lw     $t9, GOT_mathSinF($gp)
/* 0274 */ lh     $a0, 0x34($a1)
/* 0278 */ sw     $a1, 0x24($sp)
/* 027C */ jalr   $t9
/* 0280 */ nop
/* 0284 */ lui    $at, 0x4100
/* 0288 */ mtc1   $at, $f4
/* 028C */ lwc1   $f10, 0xC($s0)
/* 0290 */ lw     $gp, 0x18($sp)
/* 0294 */ mul.s  $f6, $f0, $f4
/* 0298 */ lw     $a1, 0x24($sp)
/* 029C */ add.s  $f8, $f10, $f6
/* 02A0 */ swc1   $f8, 0xC($s0)
/* 02A4 */ lw     $t9, GOT_mathCosF($gp)
/* 02A8 */ lh     $a0, 0x34($a1)
/* 02AC */ jalr   $t9
/* 02B0 */ nop
/* 02B4 */ lui    $at, 0x4100
/* 02B8 */ mtc1   $at, $f18
/* 02BC */ lwc1   $f16, 0x14($s0)
/* 02C0 */ lw     $gp, 0x18($sp)
/* 02C4 */ mul.s  $f4, $f0, $f18
/* 02C8 */ add.s  $f10, $f16, $f4
/* 02CC */ swc1   $f10, 0x14($s0)
.L2D0:
/* 02D0 */ lw     $t1, GOT_D_8008C950($gp)
/* 02D4 */ lw     $t0, 0xDC($s0)
/* 02D8 */ lbu    $t1, 0x0($t1)
/* 02DC */ subu   $t2, $t0, $t1
/* 02E0 */ bgez   $t2, .L2FC
/* 02E4 */ sw     $t2, 0xDC($s0)
/* 02E8 */ lw     $t9, GOT_objFreeObject($gp)
/* 02EC */ or     $a0, $s0, $zero
/* 02F0 */ jalr   $t9
/* 02F4 */ nop
/* 02F8 */ lw     $gp, 0x18($sp)
.L2FC:
/* 02FC */ lw     $ra, 0x1C($sp)
.L300:
/* 0300 */ lw     $s0, 0x14($sp)
/* 0304 */ addiu  $sp, $sp, 0x28
/* 0308 */ jr     $ra
/* 030C */ nop

# export 2
glabel icebeam_update
/* 0310 */ lw     $t6, 0x54($a0)
/* 0314 */ lw     $v0, 0xB8($a0)
/* 0318 */ addiu  $t8, $zero, 0x32
/* 031C */ lw     $t7, 0x48($t6)
/* 0320 */ beqz   $t7, .L32C
/* 0324 */ nop
/* 0328 */ sh     $t8, 0x32($v0)
.L32C:
/* 032C */ jr     $ra
/* 0330 */ nop

# export 3
glabel icebeam_print
/* 0334 */ sw     $a0, 0x0($sp)
/* 0338 */ sw     $a1, 0x4($sp)
/* 033C */ sw     $a2, 0x8($sp)
/* 0340 */ sw     $a3, 0xC($sp)
/* 0344 */ jr     $ra
/* 0348 */ nop

# export 4
glabel icebeam_free
/* 034C */ lui    $gp, 0x0
/* 0350 */ ori    $gp, $gp, 0x0
/* 0354 */ nop
/* 0358 */ addiu  $sp, $sp, -0x20
/* 035C */ sw     $ra, 0x1C($sp)
/* 0360 */ sw     $gp, 0x18($sp)
/* 0364 */ sw     $a1, 0x24($sp)
/* 0368 */ lw     $v0, 0xB8($a0)
/* 036C */ lbu    $v1, 0x36($v0)
/* 0370 */ andi   $t6, $v1, 0x2
/* 0374 */ bnez   $t6, .L380
/* 0378 */ ori    $t7, $v1, 0x2
/* 037C */ sb     $t7, 0x36($v0)
.L380:
/* 0380 */ lw     $t8, GOT_gDLL_expgfx($gp)
/* 0384 */ lw     $t8, 0x0($t8)
/* 0388 */ lw     $t9, 0x0($t8)
/* 038C */ lw     $t9, 0x18($t9)  # gDLL_expgfx[5]
/* 0390 */ jalr   $t9
/* 0394 */ nop
/* 0398 */ lw     $gp, 0x18($sp)
/* 039C */ lw     $ra, 0x1C($sp)
/* 03A0 */ addiu  $sp, $sp, 0x20
/* 03A4 */ jr     $ra
/* 03A8 */ nop

# export 5
glabel icebeam_getModelFlags
/* 03AC */ sw     $a0, 0x0($sp)
/* 03B0 */ or     $v0, $zero, $zero
/* 03B4 */ jr     $ra
/* 03B8 */ nop

# export 6
glabel icebeam_getStateSize
/* 03BC */ sw     $a0, 0x0($sp)
/* 03C0 */ sw     $a1, 0x4($sp)
/* 03C4 */ addiu  $v0, $zero, 0x38
/* 03C8 */ jr     $ra
/* 03CC */ nop

# same code as projball_homeOnTarget: turns its flight direction a limited step towards the target point; speed stays 5
glabel icebeam_homeOnTarget
/* 03D0 */ lui    $gp, 0x0
/* 03D4 */ ori    $gp, $gp, 0x0
/* 03D8 */ nop
/* 03DC */ addiu  $sp, $sp, -0x40
/* 03E0 */ sw     $s0, 0x14($sp)
/* 03E4 */ or     $s0, $a0, $zero
/* 03E8 */ sw     $ra, 0x1C($sp)
/* 03EC */ sw     $gp, 0x18($sp)
/* 03F0 */ lbu    $t7, 0xD4($a2)
/* 03F4 */ lw     $t6, 0x74($a2)
/* 03F8 */ sll    $t8, $t7, 2
/* 03FC */ subu   $t8, $t8, $t7
/* 0400 */ sll    $t8, $t8, 3
/* 0404 */ addu   $v0, $t6, $t8
/* 0408 */ beql   $v0, $zero, .L6EC
/* 040C */ lw     $ra, 0x1C($sp)
/* 0410 */ lwc1   $f4, 0xC($v0)
/* 0414 */ lwc1   $f6, 0x8($a1)
/* 0418 */ lui    $at, 0x4100
/* 041C */ mtc1   $at, $f16
/* 0420 */ sub.s  $f8, $f4, $f6
/* 0424 */ lw     $t9, GOT_arctan2f($gp)
/* 0428 */ swc1   $f8, 0x3C($sp)
/* 042C */ lwc1   $f10, 0x10($v0)
/* 0430 */ lwc1   $f4, 0xC($a1)
/* 0434 */ sub.s  $f18, $f10, $f16
/* 0438 */ sub.s  $f6, $f18, $f4
/* 043C */ swc1   $f6, 0x38($sp)
/* 0440 */ lwc1   $f10, 0x10($a1)
/* 0444 */ lwc1   $f8, 0x14($v0)
/* 0448 */ sub.s  $f16, $f8, $f10
/* 044C */ swc1   $f16, 0x34($sp)
/* 0450 */ lwc1   $f14, 0x2C($s0)
/* 0454 */ jalr   $t9
/* 0458 */ lwc1   $f12, 0x24($s0)
/* 045C */ sh     $v0, 0x26($sp)
/* 0460 */ lwc1   $f0, 0x24($s0)
/* 0464 */ lwc1   $f2, 0x2C($s0)
/* 0468 */ lw     $gp, 0x18($sp)
/* 046C */ mul.s  $f18, $f0, $f0
/* 0470 */ lw     $t9, GOT_sqrtf($gp)
/* 0474 */ mul.s  $f4, $f2, $f2
/* 0478 */ jalr   $t9
/* 047C */ add.s  $f12, $f18, $f4
/* 0480 */ lw     $gp, 0x18($sp)
/* 0484 */ lwc1   $f12, 0x28($s0)
/* 0488 */ mov.s  $f14, $f0
/* 048C */ lw     $t9, GOT_arctan2f($gp)
/* 0490 */ jalr   $t9
/* 0494 */ nop
/* 0498 */ lw     $gp, 0x18($sp)
/* 049C */ sh     $v0, 0x22($sp)
/* 04A0 */ lwc1   $f12, 0x3C($sp)
/* 04A4 */ lw     $t9, GOT_arctan2f($gp)
/* 04A8 */ lwc1   $f14, 0x34($sp)
/* 04AC */ jalr   $t9
/* 04B0 */ nop
/* 04B4 */ lwc1   $f6, 0x3C($sp)
/* 04B8 */ lwc1   $f10, 0x34($sp)
/* 04BC */ lw     $gp, 0x18($sp)
/* 04C0 */ mul.s  $f8, $f6, $f6
/* 04C4 */ or     $t9, $v0, $zero
/* 04C8 */ sh     $t9, 0x24($sp)
/* 04CC */ mul.s  $f16, $f10, $f10
/* 04D0 */ lw     $t9, GOT_sqrtf($gp)
/* 04D4 */ jalr   $t9
/* 04D8 */ add.s  $f12, $f8, $f16
/* 04DC */ lw     $gp, 0x18($sp)
/* 04E0 */ lwc1   $f12, 0x38($sp)
/* 04E4 */ mov.s  $f14, $f0
/* 04E8 */ lw     $t9, GOT_arctan2f($gp)
/* 04EC */ jalr   $t9
/* 04F0 */ nop
/* 04F4 */ lh     $a1, 0x24($sp)
/* 04F8 */ lh     $a2, 0x26($sp)
/* 04FC */ ori    $a0, $zero, 0x8001
/* 0500 */ lw     $gp, 0x18($sp)
/* 0504 */ subu   $a1, $a1, $a2
/* 0508 */ sll    $t2, $a1, 16
/* 050C */ sra    $t3, $t2, 16
/* 0510 */ slt    $at, $t3, $a0
/* 0514 */ bnez   $at, .L530
/* 0518 */ or     $a1, $t3, $zero
/* 051C */ lui    $at, 0xFFFF
/* 0520 */ ori    $at, $at, 0x1
/* 0524 */ addu   $a1, $t3, $at
/* 0528 */ sll    $t4, $a1, 16
/* 052C */ sra    $a1, $t4, 16
.L530:
/* 0530 */ slti   $at, $a1, -0x8000
/* 0534 */ beqz   $at, .L54C
/* 0538 */ lh     $a3, 0x22($sp)
/* 053C */ ori    $at, $zero, 0xFFFF
/* 0540 */ addu   $a1, $a1, $at
/* 0544 */ sll    $t7, $a1, 16
/* 0548 */ sra    $a1, $t7, 16
.L54C:
/* 054C */ subu   $v1, $v0, $a3
/* 0550 */ sll    $t1, $v1, 16
/* 0554 */ sra    $t2, $t1, 16
/* 0558 */ slt    $at, $t2, $a0
/* 055C */ bnez   $at, .L578
/* 0560 */ or     $v1, $t2, $zero
/* 0564 */ lui    $at, 0xFFFF
/* 0568 */ ori    $at, $at, 0x1
/* 056C */ addu   $v1, $t2, $at
/* 0570 */ sll    $t3, $v1, 16
/* 0574 */ sra    $v1, $t3, 16
.L578:
/* 0578 */ slti   $at, $v1, -0x8000
/* 057C */ beqz   $at, .L594
/* 0580 */ sra    $t6, $a1, 5
/* 0584 */ ori    $at, $zero, 0xFFFF
/* 0588 */ addu   $v1, $v1, $at
/* 058C */ sll    $t5, $v1, 16
/* 0590 */ sra    $v1, $t5, 16
.L594:
/* 0594 */ sll    $t8, $t6, 16
/* 0598 */ sra    $a1, $t8, 16
/* 059C */ slti   $at, $a1, 0x16D
/* 05A0 */ bnez   $at, .L5AC
/* 05A4 */ sra    $t0, $v1, 4
/* 05A8 */ addiu  $a1, $zero, 0x16C
.L5AC:
/* 05AC */ slti   $at, $a1, -0x16C
/* 05B0 */ beqz   $at, .L5BC
/* 05B4 */ sll    $t1, $t0, 16
/* 05B8 */ addiu  $a1, $zero, -0x16C
.L5BC:
/* 05BC */ sra    $v1, $t1, 16
/* 05C0 */ slti   $at, $v1, 0x2D9
/* 05C4 */ bnel   $at, $zero, .L5D4
/* 05C8 */ slti   $at, $v1, -0x2D8
/* 05CC */ addiu  $v1, $zero, 0x2D8
/* 05D0 */ slti   $at, $v1, -0x2D8
.L5D4:
/* 05D4 */ beqz   $at, .L5E0
/* 05D8 */ nop
/* 05DC */ addiu  $v1, $zero, -0x2D8
.L5E0:
/* 05E0 */ lw     $v0, GOT_D_8008C950($gp)
/* 05E4 */ lbu    $v0, 0x0($v0)
/* 05E8 */ multu  $v0, $a1
/* 05EC */ mflo   $t3
/* 05F0 */ addu   $t5, $a2, $t3
/* 05F4 */ sll    $a0, $t5, 16
/* 05F8 */ multu  $v0, $v1
/* 05FC */ sra    $t9, $a0, 16
/* 0600 */ or     $a0, $t9, $zero
/* 0604 */ lw     $t9, GOT_mathSinF($gp)
/* 0608 */ sh     $t5, 0x26($sp)
/* 060C */ mflo   $t7
/* 0610 */ addu   $t8, $a3, $t7
/* 0614 */ jalr   $t9
/* 0618 */ sh     $t8, 0x22($sp)
/* 061C */ lw     $gp, 0x18($sp)
/* 0620 */ swc1   $f0, 0x24($s0)
/* 0624 */ lh     $a0, 0x26($sp)
/* 0628 */ lw     $t9, GOT_mathCosF($gp)
/* 062C */ jalr   $t9
/* 0630 */ nop
/* 0634 */ lw     $gp, 0x18($sp)
/* 0638 */ swc1   $f0, 0x2C($s0)
/* 063C */ lh     $a0, 0x22($sp)
/* 0640 */ lw     $t9, GOT_mathSinF($gp)
/* 0644 */ jalr   $t9
/* 0648 */ nop
/* 064C */ lw     $gp, 0x18($sp)
/* 0650 */ lh     $a0, 0x22($sp)
/* 0654 */ swc1   $f0, 0x2C($sp)
/* 0658 */ lw     $t9, GOT_mathCosF($gp)
/* 065C */ jalr   $t9
/* 0660 */ nop
/* 0664 */ mtc1   $zero, $f18
/* 0668 */ lw     $gp, 0x18($sp)
/* 066C */ lwc1   $f14, 0x2C($sp)
/* 0670 */ c.eq.s $f0, $f18
/* 0674 */ nop
/* 0678 */ bc1tl  .L688
/* 067C */ lwc1   $f0, 0x24($s0)
/* 0680 */ div.s  $f14, $f14, $f0
/* 0684 */ lwc1   $f0, 0x24($s0)
.L688:
/* 0688 */ lwc1   $f2, 0x2C($s0)
/* 068C */ swc1   $f14, 0x28($s0)
/* 0690 */ mul.s  $f4, $f0, $f0
/* 0694 */ lw     $t9, GOT_sqrtf($gp)
/* 0698 */ mul.s  $f6, $f14, $f14
/* 069C */ add.s  $f10, $f4, $f6
/* 06A0 */ mul.s  $f8, $f2, $f2
/* 06A4 */ jalr   $t9
/* 06A8 */ add.s  $f12, $f8, $f10
/* 06AC */ lui    $at, 0x40A0
/* 06B0 */ mtc1   $at, $f16
/* 06B4 */ lwc1   $f18, 0x24($s0)
/* 06B8 */ lwc1   $f6, 0x28($s0)
/* 06BC */ div.s  $f2, $f16, $f0
/* 06C0 */ lwc1   $f10, 0x2C($s0)
/* 06C4 */ lw     $gp, 0x18($sp)
/* 06C8 */ mul.s  $f4, $f18, $f2
/* 06CC */ nop
/* 06D0 */ mul.s  $f8, $f6, $f2
/* 06D4 */ nop
/* 06D8 */ mul.s  $f16, $f10, $f2
/* 06DC */ swc1   $f4, 0x24($s0)
/* 06E0 */ swc1   $f8, 0x28($s0)
/* 06E4 */ swc1   $f16, 0x2C($s0)
/* 06E8 */ lw     $ra, 0x1C($sp)
.L6EC:
/* 06EC */ lw     $s0, 0x14($sp)
/* 06F0 */ addiu  $sp, $sp, 0x40
/* 06F4 */ jr     $ra
/* 06F8 */ nop
/* 06FC */ nop

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
