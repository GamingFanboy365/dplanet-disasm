# DLL 579 (id 0x8172): SB_CannonBall (objects: SB_CannonBall)
# text 0x970, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   SB_CannonBall_ctor
dll_dtor   SB_CannonBall_dtor
dll_export SB_CannonBall_setup  # 0
dll_export SB_CannonBall_control  # 1
dll_export SB_CannonBall_update  # 2
dll_export SB_CannonBall_print  # 3
dll_export SB_CannonBall_free  # 4
dll_export SB_CannonBall_getModelFlags  # 5
dll_export SB_CannonBall_getStateSize  # 6
dll_header_end

dll_got
got_import dllLoad, 0x10
got_import dllFree, 0x14
got_import objNewPlacement, 0x18
got_import objSetupObject, 0x1C
got_import D_8008C958, 0x20
got_import mathCosF, 0x24
got_import mathSinF, 0x28
got_import D_8008C950, 0x2C
got_import objFreeObject, 0x30
got_import hitReturnZeroB5A4, 0x34
got_import gDLL_amsfx, 0x38
got_import gDLL_partfx, 0x3C
got_import objDrawModel, 0x40
got_import gDLL_modgfx, 0x44
got_import gDLL_expgfx, 0x48
dll_gp_relocs
    .word SB_CannonBall_setup
    .word SB_CannonBall_control
    .word SB_CannonBall_update
    .word SB_CannonBall_print
    .word SB_CannonBall_free
dll_data_relocs
dll_got_end

dll_text

glabel SB_CannonBall_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SB_CannonBall_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SB_CannonBall_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $s0, 0x1C($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x24($sp)
/* 0034 */ sw     $gp, 0x20($sp)
/* 0038 */ sw     $a1, 0x34($sp)
/* 003C */ sw     $a2, 0x38($sp)
/* 0040 */ lw     $t9, GOT_dllLoad($gp)
/* 0044 */ addiu  $a0, $zero, 0x1021
/* 0048 */ addiu  $a1, $zero, 0x1
/* 004C */ jalr   $t9
/* 0050 */ nop
/* 0054 */ addiu  $t6, $zero, -0x1
/* 0058 */ sw     $v0, 0x2C($sp)
/* 005C */ sw     $t6, 0x10($sp)
/* 0060 */ sw     $zero, 0x14($sp)
/* 0064 */ lw     $t7, 0x0($v0)
/* 0068 */ lui    $a3, 0x1
/* 006C */ lw     $gp, 0x20($sp)
/* 0070 */ lw     $t9, 0x4($t7)
/* 0074 */ ori    $a3, $a3, 0x2
/* 0078 */ or     $a0, $s0, $zero
/* 007C */ addiu  $a1, $zero, 0x1
/* 0080 */ jalr   $t9
/* 0084 */ or     $a2, $zero, $zero
/* 0088 */ lw     $t0, 0x2C($sp)
/* 008C */ addiu  $t8, $zero, -0x1
/* 0090 */ sw     $t8, 0x10($sp)
/* 0094 */ sw     $zero, 0x14($sp)
/* 0098 */ lw     $t1, 0x0($t0)
/* 009C */ lui    $a3, 0x1
/* 00A0 */ lw     $gp, 0x20($sp)
/* 00A4 */ lw     $t9, 0x4($t1)
/* 00A8 */ ori    $a3, $a3, 0x2
/* 00AC */ or     $a0, $s0, $zero
/* 00B0 */ addiu  $a1, $zero, 0x1
/* 00B4 */ jalr   $t9
/* 00B8 */ or     $a2, $zero, $zero
/* 00BC */ lw     $gp, 0x20($sp)
/* 00C0 */ lw     $a0, 0x2C($sp)
/* 00C4 */ lw     $t9, GOT_dllFree($gp)
/* 00C8 */ jalr   $t9
/* 00CC */ nop
/* 00D0 */ lw     $v1, 0x54($s0)
/* 00D4 */ lw     $gp, 0x20($sp)
/* 00D8 */ lh     $t2, 0x58($v1)
/* 00DC */ lw     $at, GOT_ro($gp)
/* 00E0 */ andi   $t3, $t2, 0xFFFE
/* 00E4 */ sh     $t3, 0x58($v1)
/* 00E8 */ lwc1   $f4, 0x8($s0)
/* 00EC */ lwc1   $f6, %lo(ro_0)($at)
/* 00F0 */ mul.s  $f8, $f4, $f6
/* 00F4 */ swc1   $f8, 0x8($s0)
/* 00F8 */ lw     $ra, 0x24($sp)
/* 00FC */ lw     $s0, 0x1C($sp)
/* 0100 */ jr     $ra
/* 0104 */ addiu  $sp, $sp, 0x30

# export 1
glabel SB_CannonBall_control
/* 0108 */ lui    $gp, 0x0
/* 010C */ ori    $gp, $gp, 0x0
/* 0110 */ nop
/* 0114 */ addiu  $sp, $sp, -0x90
/* 0118 */ sw     $s1, 0x3C($sp)
/* 011C */ mtc1   $zero, $f0
/* 0120 */ or     $s1, $a0, $zero
/* 0124 */ sw     $ra, 0x44($sp)
/* 0128 */ sw     $gp, 0x40($sp)
/* 012C */ sw     $s0, 0x38($sp)
/* 0130 */ swc1   $f0, 0x64($sp)
/* 0134 */ sb     $zero, 0x62($sp)
/* 0138 */ lw     $s0, 0xB8($s1)
/* 013C */ lw     $a3, 0x0($s0)
/* 0140 */ bnez   $a3, .L150
/* 0144 */ nop
/* 0148 */ lw     $a3, 0xE0($s1)
/* 014C */ sw     $a3, 0x0($s0)
.L150:
/* 0150 */ beql   $a3, $zero, .L600
/* 0154 */ lw     $ra, 0x44($sp)
/* 0158 */ lh     $t7, 0x4($s1)
/* 015C */ lwc1   $f4, 0xC($s1)
/* 0160 */ lwc1   $f6, 0x10($s1)
/* 0164 */ lwc1   $f8, 0x14($s1)
/* 0168 */ addiu  $t8, $t7, 0x2134
/* 016C */ sh     $t8, 0x4($s1)
/* 0170 */ swc1   $f4, 0x80($s1)
/* 0174 */ swc1   $f6, 0x84($s1)
/* 0178 */ swc1   $f8, 0x88($s1)
/* 017C */ lw     $a3, 0x0($s0)
/* 0180 */ lw     $t9, 0x68($a3)
/* 0184 */ or     $a0, $a3, $zero
/* 0188 */ lw     $t0, 0x0($t9)
/* 018C */ lw     $t9, 0x28($t0)
/* 0190 */ jalr   $t9
/* 0194 */ nop
/* 0198 */ sh     $v0, 0x5A($sp)
/* 019C */ lw     $a3, 0x0($s0)
/* 01A0 */ lw     $gp, 0x40($sp)
/* 01A4 */ addiu  $a1, $sp, 0x54
/* 01A8 */ lw     $t1, 0x68($a3)
/* 01AC */ addiu  $a2, $sp, 0x50
/* 01B0 */ or     $a0, $a3, $zero
/* 01B4 */ lw     $t2, 0x0($t1)
/* 01B8 */ lw     $t9, 0x2C($t2)
/* 01BC */ jalr   $t9
/* 01C0 */ nop
/* 01C4 */ lb     $t3, 0x38($s0)
/* 01C8 */ mtc1   $zero, $f0
/* 01CC */ lw     $gp, 0x40($sp)
/* 01D0 */ bnel   $t3, $zero, .L230
/* 01D4 */ lw     $v1, 0x4($s0)
/* 01D8 */ lwc1   $f10, 0x24($s1)
/* 01DC */ addiu  $t4, $zero, 0x1
/* 01E0 */ swc1   $f10, 0x8($s0)
/* 01E4 */ lwc1   $f4, 0x28($s1)
/* 01E8 */ swc1   $f4, 0xC($s0)
/* 01EC */ lwc1   $f6, 0x2C($s1)
/* 01F0 */ sb     $t4, 0x38($s0)
/* 01F4 */ swc1   $f6, 0x10($s0)
/* 01F8 */ lwc1   $f8, 0xC($s1)
/* 01FC */ swc1   $f8, 0x14($s0)
/* 0200 */ lwc1   $f10, 0x10($s1)
/* 0204 */ swc1   $f10, 0x18($s0)
/* 0208 */ lwc1   $f4, 0x14($s1)
/* 020C */ swc1   $f4, 0x1C($s0)
/* 0210 */ lh     $t5, 0x5A($sp)
/* 0214 */ swc1   $f0, 0x20($s0)
/* 0218 */ swc1   $f0, 0x24($s0)
/* 021C */ swc1   $f0, 0x28($s0)
/* 0220 */ sh     $t5, 0x2E($s0)
/* 0224 */ lh     $t6, 0x0($s1)
/* 0228 */ sh     $t6, 0x30($s0)
/* 022C */ lw     $v1, 0x4($s0)
.L230:
/* 0230 */ bnez   $v1, .L2C8
/* 0234 */ nop
/* 0238 */ lw     $t9, GOT_objNewPlacement($gp)
/* 023C */ addiu  $a0, $zero, 0x28
/* 0240 */ addiu  $a1, $zero, 0x263
/* 0244 */ jalr   $t9
/* 0248 */ nop
/* 024C */ lw     $gp, 0x40($sp)
/* 0250 */ addiu  $v1, $zero, 0xFF
/* 0254 */ sb     $v1, 0x6($v0)
/* 0258 */ sb     $v1, 0x7($v0)
/* 025C */ lwc1   $f6, 0xC($s1)
/* 0260 */ addiu  $t7, $zero, 0xBB8
/* 0264 */ addiu  $t8, $zero, 0x18F
/* 0268 */ swc1   $f6, 0x8($v0)
/* 026C */ lwc1   $f8, 0x10($s1)
/* 0270 */ addiu  $t0, $zero, -0x1
/* 0274 */ or     $a0, $v0, $zero
/* 0278 */ swc1   $f8, 0xC($v0)
/* 027C */ lwc1   $f10, 0x14($s1)
/* 0280 */ sh     $t7, 0x20($v0)
/* 0284 */ sh     $t8, 0x1E($v0)
/* 0288 */ sh     $t0, 0x22($v0)
/* 028C */ sh     $zero, 0x18($v0)
/* 0290 */ sh     $zero, 0x1A($v0)
/* 0294 */ sh     $zero, 0x1C($v0)
/* 0298 */ sb     $zero, 0x24($v0)
/* 029C */ swc1   $f10, 0x10($v0)
/* 02A0 */ lw     $t9, GOT_objSetupObject($gp)
/* 02A4 */ lw     $t1, 0x30($s1)
/* 02A8 */ lb     $a2, 0xAC($s1)
/* 02AC */ addiu  $a1, $zero, 0x5
/* 02B0 */ addiu  $a3, $zero, -0x1
/* 02B4 */ jalr   $t9
/* 02B8 */ sw     $t1, 0x10($sp)
/* 02BC */ lw     $gp, 0x40($sp)
/* 02C0 */ sw     $v0, 0x4($s0)
/* 02C4 */ or     $v1, $v0, $zero
.L2C8:
/* 02C8 */ lw     $a1, GOT_D_8008C958($gp)
/* 02CC */ lwc1   $f4, 0x8($s0)
/* 02D0 */ lwc1   $f10, 0x14($s0)
/* 02D4 */ lwc1   $f6, 0x0($a1)
/* 02D8 */ mul.s  $f8, $f4, $f6
/* 02DC */ lwc1   $f6, 0xC($s0)
/* 02E0 */ add.s  $f4, $f10, $f8
/* 02E4 */ swc1   $f4, 0x14($s0)
/* 02E8 */ lwc1   $f10, 0x0($a1)
/* 02EC */ lwc1   $f4, 0x18($s0)
/* 02F0 */ mul.s  $f8, $f6, $f10
/* 02F4 */ lwc1   $f10, 0x10($s0)
/* 02F8 */ add.s  $f6, $f4, $f8
/* 02FC */ swc1   $f6, 0x18($s0)
/* 0300 */ lwc1   $f4, 0x0($a1)
/* 0304 */ lwc1   $f6, 0x1C($s0)
/* 0308 */ mul.s  $f8, $f10, $f4
/* 030C */ add.s  $f10, $f6, $f8
/* 0310 */ beqz   $v1, .L338
/* 0314 */ swc1   $f10, 0x1C($s0)
/* 0318 */ lwc1   $f4, 0x14($s0)
/* 031C */ swc1   $f4, 0xC($v1)
/* 0320 */ lw     $t2, 0x4($s0)
/* 0324 */ lwc1   $f6, 0x18($s0)
/* 0328 */ swc1   $f6, 0x10($t2)
/* 032C */ lw     $t9, 0x4($s0)
/* 0330 */ lwc1   $f8, 0x1C($s0)
/* 0334 */ swc1   $f8, 0x14($t9)
.L338:
/* 0338 */ lh     $t4, 0x5A($sp)
/* 033C */ lh     $t3, 0x2E($s0)
/* 0340 */ ori    $at, $zero, 0x8001
/* 0344 */ andi   $t5, $t4, 0xFFFF
/* 0348 */ subu   $v0, $t3, $t5
/* 034C */ slt    $at, $v0, $at
/* 0350 */ bnez   $at, .L360
/* 0354 */ lui    $at, 0xFFFF
/* 0358 */ ori    $at, $at, 0x1
/* 035C */ addu   $v0, $v0, $at
.L360:
/* 0360 */ slti   $at, $v0, -0x8000
/* 0364 */ beqz   $at, .L370
/* 0368 */ ori    $at, $zero, 0xFFFF
/* 036C */ addu   $v0, $v0, $at
.L370:
/* 0370 */ lw     $t9, GOT_mathCosF($gp)
/* 0374 */ sll    $a0, $v0, 16
/* 0378 */ sra    $t6, $a0, 16
/* 037C */ or     $a0, $t6, $zero
/* 0380 */ sw     $t6, 0x48($sp)
/* 0384 */ jalr   $t9
/* 0388 */ sw     $v0, 0x68($sp)
/* 038C */ lw     $gp, 0x40($sp)
/* 0390 */ lw     $a0, 0x48($sp)
/* 0394 */ swc1   $f0, 0x80($sp)
/* 0398 */ lw     $t9, GOT_mathSinF($gp)
/* 039C */ jalr   $t9
/* 03A0 */ nop
/* 03A4 */ lui    $at, 0x4100
/* 03A8 */ mtc1   $at, $f18
/* 03AC */ lwc1   $f14, 0x80($sp)
/* 03B0 */ lw     $gp, 0x40($sp)
/* 03B4 */ lui    $at, 0xC100
/* 03B8 */ mul.s  $f10, $f18, $f14
/* 03BC */ mtc1   $at, $f4
/* 03C0 */ lw     $a1, GOT_D_8008C958($gp)
/* 03C4 */ lw     $v0, 0x68($sp)
/* 03C8 */ lui    $at, 0x3E80
/* 03CC */ lwc1   $f8, 0x0($a1)
/* 03D0 */ lw     $t1, GOT_D_8008C950($gp)
/* 03D4 */ add.s  $f6, $f10, $f4
/* 03D8 */ lwc1   $f4, 0x20($s0)
/* 03DC */ mul.s  $f10, $f6, $f8
/* 03E0 */ add.s  $f6, $f4, $f10
/* 03E4 */ mul.s  $f8, $f18, $f0
/* 03E8 */ swc1   $f6, 0x20($s0)
/* 03EC */ lwc1   $f4, 0x0($a1)
/* 03F0 */ lwc1   $f6, 0x28($s0)
/* 03F4 */ mul.s  $f10, $f8, $f4
/* 03F8 */ add.s  $f8, $f6, $f10
/* 03FC */ mtc1   $at, $f6
/* 0400 */ swc1   $f8, 0x28($s0)
/* 0404 */ lwc1   $f4, 0x54($sp)
/* 0408 */ mul.s  $f10, $f4, $f6
/* 040C */ lwc1   $f4, 0x0($a1)
/* 0410 */ mul.s  $f2, $f10, $f14
/* 0414 */ swc1   $f10, 0x54($sp)
/* 0418 */ lwc1   $f12, 0x14($s0)
/* 041C */ mul.s  $f8, $f10, $f0
/* 0420 */ lwc1   $f10, 0x20($s0)
/* 0424 */ mul.s  $f6, $f8, $f4
/* 0428 */ lwc1   $f4, 0x28($s0)
/* 042C */ add.s  $f8, $f10, $f6
/* 0430 */ swc1   $f8, 0x20($s0)
/* 0434 */ lwc1   $f10, 0x0($a1)
/* 0438 */ mul.s  $f6, $f2, $f10
/* 043C */ add.s  $f8, $f4, $f6
/* 0440 */ swc1   $f8, 0x28($s0)
/* 0444 */ swc1   $f12, 0xC($s1)
/* 0448 */ lwc1   $f4, 0x18($s0)
/* 044C */ lw     $t0, 0xDC($s1)
/* 0450 */ swc1   $f4, 0x10($s1)
/* 0454 */ lwc1   $f6, 0x1C($s0)
/* 0458 */ swc1   $f6, 0x14($s1)
/* 045C */ lh     $t7, 0x30($s0)
/* 0460 */ subu   $t8, $t7, $v0
/* 0464 */ sh     $t8, 0x0($s1)
/* 0468 */ lbu    $t1, 0x0($t1)
/* 046C */ subu   $t9, $t0, $t1
/* 0470 */ bgez   $t9, .L48C
/* 0474 */ sw     $t9, 0xDC($s1)
/* 0478 */ lw     $t9, GOT_objFreeObject($gp)
/* 047C */ or     $a0, $s1, $zero
/* 0480 */ jalr   $t9
/* 0484 */ nop
/* 0488 */ lw     $gp, 0x40($sp)
.L48C:
/* 048C */ lh     $t4, 0x2C($s0)
/* 0490 */ or     $a0, $zero, $zero
/* 0494 */ addiu  $v0, $zero, 0x10
/* 0498 */ slti   $at, $t4, 0x10
/* 049C */ bnez   $at, .L52C
/* 04A0 */ addiu  $t3, $zero, 0x5
/* 04A4 */ lw     $t5, 0x54($s1)
/* 04A8 */ addiu  $t6, $zero, 0x1
/* 04AC */ addiu  $t9, $sp, 0x64
/* 04B0 */ sb     $t3, 0x5F($t5)
/* 04B4 */ lw     $t7, 0x54($s1)
/* 04B8 */ addiu  $t3, $sp, 0x62
/* 04BC */ addiu  $t1, $s1, 0x80
/* 04C0 */ sb     $t6, 0x60($t7)
/* 04C4 */ lw     $t8, 0x54($s1)
/* 04C8 */ addiu  $t2, $s1, 0xC
/* 04CC */ addiu  $t4, $sp, 0x63
/* 04D0 */ sw     $v0, 0x40($t8)
/* 04D4 */ lw     $t0, 0x54($s1)
/* 04D8 */ or     $a0, $s1, $zero
/* 04DC */ addiu  $a2, $zero, 0x1
/* 04E0 */ sw     $v0, 0x44($t0)
/* 04E4 */ lw     $a1, 0x54($s1)
/* 04E8 */ sw     $t9, 0x18($sp)
/* 04EC */ lw     $t9, GOT_hitReturnZeroB5A4($gp)
/* 04F0 */ sw     $zero, 0x28($sp)
/* 04F4 */ sw     $zero, 0x24($sp)
/* 04F8 */ sw     $t3, 0x20($sp)
/* 04FC */ sw     $t4, 0x1C($sp)
/* 0500 */ sw     $t2, 0x14($sp)
/* 0504 */ sw     $t1, 0x10($sp)
/* 0508 */ jalr   $t9
/* 050C */ addiu  $a3, $sp, 0x6C
/* 0510 */ lw     $v1, 0x54($s1)
/* 0514 */ lw     $gp, 0x40($sp)
/* 0518 */ or     $a0, $v0, $zero
/* 051C */ lh     $t5, 0x58($v1)
/* 0520 */ ori    $t6, $t5, 0x1
/* 0524 */ b      .L53C
/* 0528 */ sh     $t6, 0x58($v1)
.L52C:
/* 052C */ lw     $v1, 0x54($s1)
/* 0530 */ lh     $t7, 0x58($v1)
/* 0534 */ andi   $t8, $t7, 0xFFFE
/* 0538 */ sh     $t8, 0x58($v1)
.L53C:
/* 053C */ beqz   $a0, .L590
/* 0540 */ nop
/* 0544 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0548 */ sw     $zero, 0x10($sp)
/* 054C */ sw     $zero, 0x14($sp)
/* 0550 */ lw     $t0, 0x0($t0)
/* 0554 */ sw     $zero, 0x18($sp)
/* 0558 */ or     $a0, $zero, $zero
/* 055C */ lw     $t1, 0x0($t0)
/* 0560 */ addiu  $a1, $zero, 0x95
/* 0564 */ addiu  $a2, $zero, 0x7F
/* 0568 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 056C */ or     $a3, $zero, $zero
/* 0570 */ jalr   $t9
/* 0574 */ nop
/* 0578 */ lw     $gp, 0x40($sp)
/* 057C */ or     $a0, $s1, $zero
/* 0580 */ lw     $t9, GOT_objFreeObject($gp)
/* 0584 */ jalr   $t9
/* 0588 */ nop
/* 058C */ lw     $gp, 0x40($sp)
.L590:
/* 0590 */ lw     $t4, GOT_D_8008C950($gp)
/* 0594 */ lh     $t2, 0x2C($s0)
/* 0598 */ lw     $t5, GOT_D_8008C950($gp)
/* 059C */ lbu    $t4, 0x0($t4)
/* 05A0 */ addu   $t3, $t2, $t4
/* 05A4 */ sh     $t3, 0x2C($s0)
/* 05A8 */ lh     $t6, 0x2C($s0)
/* 05AC */ lbu    $t5, 0x0($t5)
/* 05B0 */ addiu  $t7, $t6, -0x50
/* 05B4 */ sltu   $at, $t7, $t5
/* 05B8 */ beql   $at, $zero, .L600
/* 05BC */ lw     $ra, 0x44($sp)
/* 05C0 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 05C4 */ sw     $zero, 0x10($sp)
/* 05C8 */ sw     $zero, 0x14($sp)
/* 05CC */ lw     $t8, 0x0($t8)
/* 05D0 */ sw     $zero, 0x18($sp)
/* 05D4 */ or     $a0, $s1, $zero
/* 05D8 */ lw     $t0, 0x0($t8)
/* 05DC */ addiu  $a1, $zero, 0x507
/* 05E0 */ addiu  $a2, $zero, 0x7F
/* 05E4 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 05E8 */ or     $a3, $zero, $zero
/* 05EC */ jalr   $t9
/* 05F0 */ nop
/* 05F4 */ lw     $gp, 0x40($sp)
/* 05F8 */ sw     $v0, 0x34($s0)
/* 05FC */ lw     $ra, 0x44($sp)
.L600:
/* 0600 */ lw     $s0, 0x38($sp)
/* 0604 */ lw     $s1, 0x3C($sp)
/* 0608 */ jr     $ra
/* 060C */ addiu  $sp, $sp, 0x90

# export 2
glabel SB_CannonBall_update
/* 0610 */ lui    $gp, 0x0
/* 0614 */ ori    $gp, $gp, 0x0
/* 0618 */ nop
/* 061C */ addiu  $sp, $sp, -0x40
/* 0620 */ sw     $s2, 0x30($sp)
/* 0624 */ or     $s2, $a0, $zero
/* 0628 */ sw     $ra, 0x3C($sp)
/* 062C */ sw     $gp, 0x38($sp)
/* 0630 */ sw     $s3, 0x34($sp)
/* 0634 */ sw     $s1, 0x2C($sp)
/* 0638 */ sw     $s0, 0x28($sp)
/* 063C */ lw     $s3, 0xB8($s2)
/* 0640 */ lb     $v0, 0x39($s3)
/* 0644 */ beql   $v0, $zero, .L684
/* 0648 */ lw     $t9, 0x54($s2)
/* 064C */ lw     $t6, GOT_D_8008C950($gp)
/* 0650 */ lbu    $t6, 0x0($t6)
/* 0654 */ subu   $t7, $v0, $t6
/* 0658 */ sb     $t7, 0x39($s3)
/* 065C */ lb     $t8, 0x39($s3)
/* 0660 */ bgtzl  $t8, .L838
/* 0664 */ lw     $ra, 0x3C($sp)
/* 0668 */ lw     $t9, GOT_objFreeObject($gp)
/* 066C */ or     $a0, $s2, $zero
/* 0670 */ jalr   $t9
/* 0674 */ nop
/* 0678 */ b      .L834
/* 067C */ lw     $gp, 0x38($sp)
/* 0680 */ lw     $t9, 0x54($s2)
.L684:
/* 0684 */ lw     $v1, 0x48($t9)
/* 0688 */ beql   $v1, $zero, .L838
/* 068C */ lw     $ra, 0x3C($sp)
/* 0690 */ lh     $t0, 0x46($v1)
/* 0694 */ addiu  $at, $zero, 0x119
/* 0698 */ beql   $t0, $at, .L838
/* 069C */ lw     $ra, 0x3C($sp)
/* 06A0 */ bnel   $v0, $zero, .L838
/* 06A4 */ lw     $ra, 0x3C($sp)
/* 06A8 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 06AC */ sw     $zero, 0x10($sp)
/* 06B0 */ sw     $zero, 0x14($sp)
/* 06B4 */ lw     $t1, 0x0($t1)
/* 06B8 */ sw     $zero, 0x18($sp)
/* 06BC */ or     $a0, $zero, $zero
/* 06C0 */ lw     $t2, 0x0($t1)
/* 06C4 */ addiu  $a1, $zero, 0x95
/* 06C8 */ addiu  $a2, $zero, 0x7F
/* 06CC */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 06D0 */ or     $a3, $zero, $zero
/* 06D4 */ jalr   $t9
/* 06D8 */ nop
/* 06DC */ lw     $v0, 0x54($s2)
/* 06E0 */ lw     $gp, 0x38($sp)
/* 06E4 */ addiu  $t5, $zero, -0x1
/* 06E8 */ lh     $t3, 0x58($v0)
/* 06EC */ lw     $s1, GOT_gDLL_partfx($gp)
/* 06F0 */ or     $a0, $s2, $zero
/* 06F4 */ andi   $t4, $t3, 0xFFFE
/* 06F8 */ sh     $t4, 0x58($v0)
/* 06FC */ lw     $t6, 0x0($s1)
/* 0700 */ sw     $zero, 0x14($sp)
/* 0704 */ sw     $t5, 0x10($sp)
/* 0708 */ lw     $t7, 0x0($t6)
/* 070C */ addiu  $a1, $zero, 0xA8
/* 0710 */ or     $a2, $zero, $zero
/* 0714 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 0718 */ addiu  $a3, $zero, 0x1
/* 071C */ jalr   $t9
/* 0720 */ nop
/* 0724 */ lw     $t0, 0x0($s1)
/* 0728 */ addiu  $t8, $zero, -0x1
/* 072C */ sw     $t8, 0x10($sp)
/* 0730 */ sw     $zero, 0x14($sp)
/* 0734 */ lw     $t1, 0x0($t0)
/* 0738 */ lw     $gp, 0x38($sp)
/* 073C */ or     $a0, $s2, $zero
/* 0740 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 0744 */ addiu  $a1, $zero, 0xA8
/* 0748 */ or     $a2, $zero, $zero
/* 074C */ jalr   $t9
/* 0750 */ addiu  $a3, $zero, 0x1
/* 0754 */ lw     $t3, 0x0($s1)
/* 0758 */ addiu  $t2, $zero, -0x1
/* 075C */ sw     $t2, 0x10($sp)
/* 0760 */ sw     $zero, 0x14($sp)
/* 0764 */ lw     $t4, 0x0($t3)
/* 0768 */ lw     $gp, 0x38($sp)
/* 076C */ or     $a0, $s2, $zero
/* 0770 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 0774 */ addiu  $a1, $zero, 0xA8
/* 0778 */ or     $a2, $zero, $zero
/* 077C */ jalr   $t9
/* 0780 */ addiu  $a3, $zero, 0x1
/* 0784 */ lw     $t6, 0x0($s1)
/* 0788 */ addiu  $t5, $zero, -0x1
/* 078C */ sw     $t5, 0x10($sp)
/* 0790 */ sw     $zero, 0x14($sp)
/* 0794 */ lw     $t7, 0x0($t6)
/* 0798 */ lw     $gp, 0x38($sp)
/* 079C */ or     $a0, $s2, $zero
/* 07A0 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 07A4 */ addiu  $a1, $zero, 0xA8
/* 07A8 */ or     $a2, $zero, $zero
/* 07AC */ jalr   $t9
/* 07B0 */ addiu  $a3, $zero, 0x1
/* 07B4 */ lw     $gp, 0x38($sp)
/* 07B8 */ addiu  $s0, $zero, 0x28
.L7BC:
/* 07BC */ lw     $t0, 0x0($s1)
/* 07C0 */ addiu  $t8, $zero, -0x1
/* 07C4 */ sw     $t8, 0x10($sp)
/* 07C8 */ sw     $zero, 0x14($sp)
/* 07CC */ lw     $t1, 0x0($t0)
/* 07D0 */ or     $a0, $s2, $zero
/* 07D4 */ addiu  $a1, $zero, 0xA9
/* 07D8 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 07DC */ or     $a2, $zero, $zero
/* 07E0 */ addiu  $a3, $zero, 0x1
/* 07E4 */ jalr   $t9
/* 07E8 */ nop
/* 07EC */ addiu  $s0, $s0, -0x1
/* 07F0 */ bnez   $s0, .L7BC
/* 07F4 */ lw     $gp, 0x38($sp)
/* 07F8 */ addiu  $t2, $zero, 0x64
/* 07FC */ sb     $t2, 0x39($s3)
/* 0800 */ addiu  $t3, $zero, 0x19
/* 0804 */ sb     $t3, 0x36($s2)
/* 0808 */ lw     $a0, 0x34($s3)
/* 080C */ beql   $a0, $zero, .L834
/* 0810 */ sw     $zero, 0x34($s3)
/* 0814 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0818 */ lw     $t4, 0x0($t4)
/* 081C */ lw     $t5, 0x0($t4)
/* 0820 */ lw     $t9, 0x1C($t5)  # gDLL_amsfx[6]
/* 0824 */ jalr   $t9
/* 0828 */ nop
/* 082C */ lw     $gp, 0x38($sp)
/* 0830 */ sw     $zero, 0x34($s3)
.L834:
/* 0834 */ lw     $ra, 0x3C($sp)
.L838:
/* 0838 */ lw     $s0, 0x28($sp)
/* 083C */ lw     $s1, 0x2C($sp)
/* 0840 */ lw     $s2, 0x30($sp)
/* 0844 */ lw     $s3, 0x34($sp)
/* 0848 */ jr     $ra
/* 084C */ addiu  $sp, $sp, 0x40

# export 3
glabel SB_CannonBall_print
/* 0850 */ lui    $gp, 0x0
/* 0854 */ ori    $gp, $gp, 0x0
/* 0858 */ nop
/* 085C */ addiu  $sp, $sp, -0x28
/* 0860 */ sw     $ra, 0x24($sp)
/* 0864 */ sw     $gp, 0x20($sp)
/* 0868 */ lb     $t6, 0x3F($sp)
/* 086C */ lw     $t7, 0x38($sp)
/* 0870 */ lui    $at, 0x3F80
/* 0874 */ beql   $t6, $zero, .L898
/* 0878 */ lw     $ra, 0x24($sp)
/* 087C */ lw     $t9, GOT_objDrawModel($gp)
/* 0880 */ mtc1   $at, $f18
/* 0884 */ sw     $t7, 0x10($sp)
/* 0888 */ jalr   $t9
/* 088C */ swc1   $f18, 0x14($sp)
/* 0890 */ lw     $gp, 0x20($sp)
/* 0894 */ lw     $ra, 0x24($sp)
.L898:
/* 0898 */ addiu  $sp, $sp, 0x28
/* 089C */ jr     $ra
/* 08A0 */ nop

# export 4
glabel SB_CannonBall_free
/* 08A4 */ lui    $gp, 0x0
/* 08A8 */ ori    $gp, $gp, 0x0
/* 08AC */ nop
/* 08B0 */ addiu  $sp, $sp, -0x28
/* 08B4 */ sw     $ra, 0x1C($sp)
/* 08B8 */ sw     $gp, 0x18($sp)
/* 08BC */ sw     $a1, 0x2C($sp)
/* 08C0 */ lw     $t7, GOT_gDLL_modgfx($gp)
/* 08C4 */ lw     $t6, 0xB8($a0)
/* 08C8 */ sw     $a0, 0x28($sp)
/* 08CC */ lw     $t7, 0x0($t7)
/* 08D0 */ sw     $t6, 0x24($sp)
/* 08D4 */ lw     $t8, 0x0($t7)
/* 08D8 */ lw     $t9, 0x18($t8)  # gDLL_modgfx[5]
/* 08DC */ jalr   $t9
/* 08E0 */ nop
/* 08E4 */ lw     $gp, 0x18($sp)
/* 08E8 */ lw     $a0, 0x28($sp)
/* 08EC */ lw     $t0, GOT_gDLL_expgfx($gp)
/* 08F0 */ lw     $t0, 0x0($t0)
/* 08F4 */ lw     $t1, 0x0($t0)
/* 08F8 */ lw     $t9, 0x18($t1)  # gDLL_expgfx[5]
/* 08FC */ jalr   $t9
/* 0900 */ nop
/* 0904 */ lw     $t2, 0x2C($sp)
/* 0908 */ lw     $gp, 0x18($sp)
/* 090C */ lw     $t3, 0x24($sp)
/* 0910 */ bnel   $t2, $zero, .L940
/* 0914 */ lw     $ra, 0x1C($sp)
/* 0918 */ lw     $a0, 0x4($t3)
/* 091C */ beql   $a0, $zero, .L940
/* 0920 */ lw     $ra, 0x1C($sp)
/* 0924 */ lw     $t9, GOT_objFreeObject($gp)
/* 0928 */ jalr   $t9
/* 092C */ nop
/* 0930 */ lw     $t4, 0x24($sp)
/* 0934 */ lw     $gp, 0x18($sp)
/* 0938 */ sw     $zero, 0x4($t4)
/* 093C */ lw     $ra, 0x1C($sp)
.L940:
/* 0940 */ addiu  $sp, $sp, 0x28
/* 0944 */ jr     $ra
/* 0948 */ nop

# export 5
glabel SB_CannonBall_getModelFlags
/* 094C */ sw     $a0, 0x0($sp)
/* 0950 */ or     $v0, $zero, $zero
/* 0954 */ jr     $ra
/* 0958 */ nop

# export 6
glabel SB_CannonBall_getStateSize
/* 095C */ sw     $a0, 0x0($sp)
/* 0960 */ sw     $a1, 0x4($sp)
/* 0964 */ addiu  $v0, $zero, 0x3C
/* 0968 */ jr     $ra
/* 096C */ nop

dll_rodata
ro_0:
    .word 0x3C4CCCCD  # 0.0125f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
