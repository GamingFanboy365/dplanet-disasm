# DLL 584 (id 0x8177): SB_Debris (objects: SB_Debris)
# text 0x540, rodata 0x10, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   SB_Debris_ctor
dll_dtor   SB_Debris_dtor
dll_export SB_Debris_setup  # 0
dll_export SB_Debris_control  # 1
dll_export SB_Debris_update  # 2
dll_export SB_Debris_print  # 3
dll_export SB_Debris_free  # 4
dll_export SB_Debris_getModelFlags  # 5
dll_export SB_Debris_getStateSize  # 6
dll_header_end

dll_got
got_import func_800155C4, 0x10
got_import func_80015DAC, 0x14
got_import D_8008C958, 0x18
got_import D_8008C9C4, 0x1C
got_import D_8008C950, 0x20
got_import func_80022338, 0x24
got_import func_8003E9B4, 0x28
got_import func_80035000, 0x2C
got_import func_8003E9D0, 0x30
got_import D_8008C9B4, 0x34
dll_gp_relocs
    .word SB_Debris_setup
    .word SB_Debris_control
    .word SB_Debris_print
    .word SB_Debris_free
dll_data_relocs
dll_got_end

dll_text

glabel SB_Debris_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SB_Debris_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SB_Debris_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x50
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x54($sp)
/* 003C */ sw     $a2, 0x58($sp)
/* 0040 */ lw     $t7, GOT_data($gp)
/* 0044 */ addiu  $t6, $sp, 0x2C
/* 0048 */ addiu  $a0, $zero, 0x3
/* 004C */ addiu  $t7, $t7, %lo(data_0)
/* 0050 */ lw     $at, 0x0($t7)
/* 0054 */ lw     $t0, 0x4($t7)
/* 0058 */ addiu  $a1, $zero, 0x5
/* 005C */ sw     $at, 0x0($t6)
/* 0060 */ lw     $at, 0x8($t7)
/* 0064 */ sw     $t0, 0x4($t6)
/* 0068 */ sw     $at, 0x8($t6)
/* 006C */ lw     $t9, GOT_func_800155C4($gp)
/* 0070 */ lw     $t1, 0xB8($s0)
/* 0074 */ jalr   $t9
/* 0078 */ sw     $t1, 0x28($sp)
/* 007C */ mtc1   $v0, $f6
/* 0080 */ lwc1   $f4, 0x2C($sp)
/* 0084 */ lw     $gp, 0x18($sp)
/* 0088 */ cvt.s.w $f8, $f6
/* 008C */ addiu  $t2, $zero, 0x4B
/* 0090 */ lui    $at, 0x4296
/* 0094 */ mtc1   $at, $f16
/* 0098 */ mtc1   $zero, $f0
/* 009C */ lui    $at, 0x3F80
/* 00A0 */ mul.s  $f10, $f4, $f8
/* 00A4 */ mtc1   $at, $f18
/* 00A8 */ addiu  $a0, $zero, -0x2EE0
/* 00AC */ addiu  $a1, $zero, 0x2EE0
/* 00B0 */ swc1   $f10, 0x2C($sp)
/* 00B4 */ sw     $t2, 0xDC($s0)
/* 00B8 */ lw     $t3, 0x28($sp)
/* 00BC */ swc1   $f16, 0x0($t3)
/* 00C0 */ lw     $t9, GOT_func_800155C4($gp)
/* 00C4 */ sh     $zero, 0x3C($sp)
/* 00C8 */ swc1   $f0, 0x44($sp)
/* 00CC */ swc1   $f0, 0x48($sp)
/* 00D0 */ swc1   $f0, 0x4C($sp)
/* 00D4 */ jalr   $t9
/* 00D8 */ swc1   $f18, 0x40($sp)
/* 00DC */ lw     $gp, 0x18($sp)
/* 00E0 */ sh     $v0, 0x3A($sp)
/* 00E4 */ or     $a0, $zero, $zero
/* 00E8 */ lw     $t9, GOT_func_800155C4($gp)
/* 00EC */ ori    $a1, $zero, 0xFFFE
/* 00F0 */ jalr   $t9
/* 00F4 */ nop
/* 00F8 */ lw     $gp, 0x18($sp)
/* 00FC */ sh     $v0, 0x38($sp)
/* 0100 */ addiu  $a0, $sp, 0x38
/* 0104 */ lw     $t9, GOT_func_80015DAC($gp)
/* 0108 */ addiu  $a1, $sp, 0x2C
/* 010C */ jalr   $t9
/* 0110 */ nop
/* 0114 */ lwc1   $f6, 0x2C($sp)
/* 0118 */ lw     $gp, 0x18($sp)
/* 011C */ or     $a0, $zero, $zero
/* 0120 */ swc1   $f6, 0x24($s0)
/* 0124 */ lwc1   $f4, 0x30($sp)
/* 0128 */ addiu  $a1, $zero, 0x1
/* 012C */ swc1   $f4, 0x28($s0)
/* 0130 */ lwc1   $f8, 0x34($sp)
/* 0134 */ swc1   $f8, 0x2C($s0)
/* 0138 */ lw     $t9, GOT_func_800155C4($gp)
/* 013C */ jalr   $t9
/* 0140 */ nop
/* 0144 */ lui    $at, 0x40A0
/* 0148 */ mtc1   $at, $f16
/* 014C */ lwc1   $f10, 0x8($s0)
/* 0150 */ lw     $gp, 0x18($sp)
/* 0154 */ sb     $v0, 0xAD($s0)
/* 0158 */ mul.s  $f18, $f10, $f16
/* 015C */ swc1   $f18, 0x8($s0)
/* 0160 */ lw     $ra, 0x1C($sp)
/* 0164 */ lw     $s0, 0x14($sp)
/* 0168 */ jr     $ra
/* 016C */ addiu  $sp, $sp, 0x50

# export 1
glabel SB_Debris_control
/* 0170 */ lui    $gp, 0x0
/* 0174 */ ori    $gp, $gp, 0x0
/* 0178 */ nop
/* 017C */ addiu  $sp, $sp, -0x58
/* 0180 */ sw     $s0, 0x1C($sp)
/* 0184 */ mtc1   $zero, $f0
/* 0188 */ or     $s0, $a0, $zero
/* 018C */ sw     $ra, 0x24($sp)
/* 0190 */ sw     $gp, 0x20($sp)
/* 0194 */ lw     $v0, GOT_D_8008C958($gp)
/* 0198 */ lui    $at, 0x3F80
/* 019C */ mtc1   $at, $f4
/* 01A0 */ swc1   $f0, 0x3C($sp)
/* 01A4 */ swc1   $f0, 0x40($sp)
/* 01A8 */ swc1   $f0, 0x44($sp)
/* 01AC */ sh     $zero, 0x34($sp)
/* 01B0 */ sh     $zero, 0x32($sp)
/* 01B4 */ sh     $zero, 0x30($sp)
/* 01B8 */ swc1   $f4, 0x38($sp)
/* 01BC */ lwc1   $f6, 0x24($s0)
/* 01C0 */ lwc1   $f8, 0x0($v0)
/* 01C4 */ lwc1   $f16, 0xC($s0)
/* 01C8 */ lwc1   $f4, 0x28($s0)
/* 01CC */ mul.s  $f10, $f6, $f8
/* 01D0 */ lw     $t7, GOT_D_8008C9C4($gp)
/* 01D4 */ addiu  $t6, $zero, -0x1
/* 01D8 */ or     $a0, $s0, $zero
/* 01DC */ addiu  $a1, $zero, 0x9F
/* 01E0 */ or     $a2, $zero, $zero
/* 01E4 */ addiu  $a3, $zero, 0x1
/* 01E8 */ add.s  $f18, $f16, $f10
/* 01EC */ lwc1   $f16, 0x10($s0)
/* 01F0 */ swc1   $f18, 0xC($s0)
/* 01F4 */ lwc1   $f6, 0x0($v0)
/* 01F8 */ lwc1   $f18, 0x2C($s0)
/* 01FC */ mul.s  $f8, $f4, $f6
/* 0200 */ add.s  $f10, $f16, $f8
/* 0204 */ lwc1   $f16, 0x14($s0)
/* 0208 */ swc1   $f10, 0x10($s0)
/* 020C */ lwc1   $f4, 0x0($v0)
/* 0210 */ mul.s  $f6, $f18, $f4
/* 0214 */ add.s  $f8, $f16, $f6
/* 0218 */ swc1   $f8, 0x14($s0)
/* 021C */ lw     $t7, 0x0($t7)
/* 0220 */ sw     $zero, 0x14($sp)
/* 0224 */ sw     $t6, 0x10($sp)
/* 0228 */ lw     $t8, 0x0($t7)
/* 022C */ lw     $t9, 0x8($t8)  # D_8008C9C4[1]
/* 0230 */ jalr   $t9
/* 0234 */ nop
/* 0238 */ lwc1   $f10, 0xC($s0)
/* 023C */ lwc1   $f18, 0x80($s0)
/* 0240 */ lwc1   $f4, 0x10($s0)
/* 0244 */ lwc1   $f16, 0x84($s0)
/* 0248 */ lwc1   $f6, 0x14($s0)
/* 024C */ lwc1   $f8, 0x88($s0)
/* 0250 */ lui    $at, 0x4040
/* 0254 */ mtc1   $at, $f14
/* 0258 */ sub.s  $f0, $f10, $f18
/* 025C */ lw     $gp, 0x20($sp)
/* 0260 */ addiu  $t0, $zero, -0x1
/* 0264 */ sub.s  $f2, $f4, $f16
/* 0268 */ lw     $t1, GOT_D_8008C9C4($gp)
/* 026C */ sw     $t0, 0x10($sp)
/* 0270 */ sub.s  $f12, $f6, $f8
/* 0274 */ lw     $t1, 0x0($t1)
/* 0278 */ sw     $zero, 0x14($sp)
/* 027C */ div.s  $f10, $f0, $f14
/* 0280 */ or     $a0, $s0, $zero
/* 0284 */ addiu  $a1, $zero, 0x9F
/* 0288 */ addiu  $a2, $sp, 0x30
/* 028C */ addiu  $a3, $zero, 0x1
/* 0290 */ div.s  $f18, $f2, $f14
/* 0294 */ swc1   $f10, 0x3C($sp)
/* 0298 */ div.s  $f4, $f12, $f14
/* 029C */ swc1   $f18, 0x40($sp)
/* 02A0 */ swc1   $f4, 0x44($sp)
/* 02A4 */ lw     $t2, 0x0($t1)
/* 02A8 */ lw     $t9, 0x8($t2)  # D_8008C9C4[1]
/* 02AC */ jalr   $t9
/* 02B0 */ nop
/* 02B4 */ lw     $gp, 0x20($sp)
/* 02B8 */ lwc1   $f16, 0x3C($sp)
/* 02BC */ lwc1   $f8, 0x40($sp)
/* 02C0 */ lwc1   $f18, 0x44($sp)
/* 02C4 */ lw     $t4, GOT_D_8008C9C4($gp)
/* 02C8 */ add.s  $f6, $f16, $f16
/* 02CC */ addiu  $t3, $zero, -0x1
/* 02D0 */ lw     $t4, 0x0($t4)
/* 02D4 */ add.s  $f10, $f8, $f8
/* 02D8 */ swc1   $f6, 0x3C($sp)
/* 02DC */ sw     $t3, 0x10($sp)
/* 02E0 */ add.s  $f4, $f18, $f18
/* 02E4 */ swc1   $f10, 0x40($sp)
/* 02E8 */ sw     $zero, 0x14($sp)
/* 02EC */ or     $a0, $s0, $zero
/* 02F0 */ swc1   $f4, 0x44($sp)
/* 02F4 */ lw     $t5, 0x0($t4)
/* 02F8 */ addiu  $a1, $zero, 0x9F
/* 02FC */ addiu  $a2, $sp, 0x30
/* 0300 */ lw     $t9, 0x8($t5)  # D_8008C9C4[1]
/* 0304 */ addiu  $a3, $zero, 0x1
/* 0308 */ jalr   $t9
/* 030C */ nop
/* 0310 */ lw     $gp, 0x20($sp)
/* 0314 */ lh     $t6, 0x0($s0)
/* 0318 */ lh     $t1, 0x2($s0)
/* 031C */ lw     $v0, GOT_D_8008C950($gp)
/* 0320 */ lw     $at, GOT_ro($gp)
/* 0324 */ lwc1   $f16, 0x28($s0)
/* 0328 */ lbu    $t7, 0x0($v0)
/* 032C */ lw     $t5, 0xDC($s0)
/* 0330 */ sll    $t8, $t7, 3
/* 0334 */ subu   $t8, $t8, $t7
/* 0338 */ sll    $t8, $t8, 3
/* 033C */ subu   $t8, $t8, $t7
/* 0340 */ sll    $t8, $t8, 2
/* 0344 */ addu   $t8, $t8, $t7
/* 0348 */ sll    $t8, $t8, 2
/* 034C */ addu   $t0, $t6, $t8
/* 0350 */ sh     $t0, 0x0($s0)
/* 0354 */ lbu    $t2, 0x0($v0)
/* 0358 */ sll    $t3, $t2, 2
/* 035C */ addu   $t3, $t3, $t2
/* 0360 */ sll    $t3, $t3, 2
/* 0364 */ subu   $t3, $t3, $t2
/* 0368 */ sll    $t3, $t3, 2
/* 036C */ subu   $t3, $t3, $t2
/* 0370 */ sll    $t3, $t3, 2
/* 0374 */ addu   $t4, $t1, $t3
/* 0378 */ sh     $t4, 0x2($s0)
/* 037C */ lwc1   $f6, %lo(ro_0)($at)
/* 0380 */ sub.s  $f8, $f16, $f6
/* 0384 */ swc1   $f8, 0x28($s0)
/* 0388 */ lbu    $t9, 0x0($v0)
/* 038C */ subu   $t7, $t5, $t9
/* 0390 */ bgez   $t7, .L3AC
/* 0394 */ sw     $t7, 0xDC($s0)
/* 0398 */ lw     $t9, GOT_func_80022338($gp)
/* 039C */ or     $a0, $s0, $zero
/* 03A0 */ jalr   $t9
/* 03A4 */ nop
/* 03A8 */ lw     $gp, 0x20($sp)
.L3AC:
/* 03AC */ lw     $ra, 0x24($sp)
/* 03B0 */ lw     $s0, 0x1C($sp)
/* 03B4 */ addiu  $sp, $sp, 0x58
/* 03B8 */ jr     $ra
/* 03BC */ nop

# export 2
glabel SB_Debris_update
/* 03C0 */ sw     $a0, 0x0($sp)
/* 03C4 */ jr     $ra
/* 03C8 */ nop

# export 3
glabel SB_Debris_print
/* 03CC */ lui    $gp, 0x0
/* 03D0 */ ori    $gp, $gp, 0x0
/* 03D4 */ nop
/* 03D8 */ addiu  $sp, $sp, -0x28
/* 03DC */ sw     $s0, 0x1C($sp)
/* 03E0 */ or     $s0, $a0, $zero
/* 03E4 */ sw     $ra, 0x24($sp)
/* 03E8 */ sw     $gp, 0x20($sp)
/* 03EC */ sw     $a1, 0x2C($sp)
/* 03F0 */ sw     $a2, 0x30($sp)
/* 03F4 */ sw     $a3, 0x34($sp)
/* 03F8 */ lw     $t6, 0xDC($s0)
/* 03FC */ lui    $at, 0x437F
/* 0400 */ mtc1   $at, $f8
/* 0404 */ mtc1   $t6, $f4
/* 0408 */ lw     $v1, 0xB8($s0)
/* 040C */ cvt.s.w $f6, $f4
/* 0410 */ lwc1   $f16, 0x0($v1)
/* 0414 */ mul.s  $f10, $f6, $f8
/* 0418 */ div.s  $f18, $f10, $f16
/* 041C */ trunc.w.s $f4, $f18
/* 0420 */ mfc1   $v0, $f4
/* 0424 */ nop
/* 0428 */ sll    $t8, $v0, 16
/* 042C */ sra    $t9, $t8, 16
/* 0430 */ bgez   $t9, .L440
/* 0434 */ or     $v0, $t9, $zero
/* 0438 */ b      .L450
/* 043C */ or     $v0, $zero, $zero
.L440:
/* 0440 */ slti   $at, $v0, 0x100
/* 0444 */ bnel   $at, $zero, .L454
/* 0448 */ sb     $v0, 0x37($s0)
/* 044C */ addiu  $v0, $zero, 0xFF
.L450:
/* 0450 */ sb     $v0, 0x37($s0)
.L454:
/* 0454 */ sb     $v0, 0x36($s0)
/* 0458 */ lb     $t0, 0x3F($sp)
/* 045C */ beql   $t0, $zero, .L4C0
/* 0460 */ lw     $ra, 0x24($sp)
/* 0464 */ lw     $t9, GOT_func_8003E9B4($gp)
/* 0468 */ addiu  $a0, $zero, 0x8
/* 046C */ jalr   $t9
/* 0470 */ nop
/* 0474 */ lw     $gp, 0x20($sp)
/* 0478 */ lui    $at, 0x3F80
/* 047C */ mtc1   $at, $f6
/* 0480 */ lw     $t9, GOT_func_80035000($gp)
/* 0484 */ lw     $t1, 0x38($sp)
/* 0488 */ or     $a0, $s0, $zero
/* 048C */ lw     $a1, 0x2C($sp)
/* 0490 */ lw     $a2, 0x30($sp)
/* 0494 */ lw     $a3, 0x34($sp)
/* 0498 */ swc1   $f6, 0x14($sp)
/* 049C */ jalr   $t9
/* 04A0 */ sw     $t1, 0x10($sp)
/* 04A4 */ lw     $gp, 0x20($sp)
/* 04A8 */ addiu  $a0, $zero, 0x8
/* 04AC */ lw     $t9, GOT_func_8003E9D0($gp)
/* 04B0 */ jalr   $t9
/* 04B4 */ nop
/* 04B8 */ lw     $gp, 0x20($sp)
/* 04BC */ lw     $ra, 0x24($sp)
.L4C0:
/* 04C0 */ lw     $s0, 0x1C($sp)
/* 04C4 */ addiu  $sp, $sp, 0x28
/* 04C8 */ jr     $ra
/* 04CC */ nop

# export 4
glabel SB_Debris_free
/* 04D0 */ lui    $gp, 0x0
/* 04D4 */ ori    $gp, $gp, 0x0
/* 04D8 */ nop
/* 04DC */ addiu  $sp, $sp, -0x20
/* 04E0 */ sw     $ra, 0x1C($sp)
/* 04E4 */ sw     $gp, 0x18($sp)
/* 04E8 */ sw     $a1, 0x24($sp)
/* 04EC */ lw     $t6, GOT_D_8008C9B4($gp)
/* 04F0 */ lw     $t6, 0x0($t6)
/* 04F4 */ lw     $t7, 0x0($t6)
/* 04F8 */ lw     $t9, 0x18($t7)  # D_8008C9B4[5]
/* 04FC */ jalr   $t9
/* 0500 */ nop
/* 0504 */ lw     $gp, 0x18($sp)
/* 0508 */ lw     $ra, 0x1C($sp)
/* 050C */ addiu  $sp, $sp, 0x20
/* 0510 */ jr     $ra
/* 0514 */ nop

# export 5
glabel SB_Debris_getModelFlags
/* 0518 */ sw     $a0, 0x0($sp)
/* 051C */ or     $v0, $zero, $zero
/* 0520 */ jr     $ra
/* 0524 */ nop

# export 6
glabel SB_Debris_getStateSize
/* 0528 */ sw     $a0, 0x0($sp)
/* 052C */ sw     $a1, 0x4($sp)
/* 0530 */ addiu  $v0, $zero, 0x4
/* 0534 */ jr     $ra
/* 0538 */ nop
/* 053C */ nop

dll_rodata
ro_0:
    .word 0x3D4CCCCD  # 0.05f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x3FE66666  # 1.8f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
