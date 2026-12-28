# DLL 606 (id 0x818D): WL_Wallpower (objects: WL_Wallpower)
# text 0x510, rodata 0x0, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   WL_Wallpower_ctor
dll_dtor   WL_Wallpower_dtor
dll_export WL_Wallpower_setup  # 0
dll_export WL_Wallpower_control  # 1
dll_export WL_Wallpower_update  # 2
dll_export WL_Wallpower_print  # 3
dll_export WL_Wallpower_free  # 4
dll_export WL_Wallpower_getModelFlags  # 5
dll_export WL_Wallpower_getStateSize  # 6
dll_header_end

dll_got
got_import dllLoad, 0x10
got_import func_80023914, 0x14
got_import sqrtf, 0x18
got_import D_8008C950, 0x1C
got_import gDLL_projgfx, 0x20
got_import gDLL_expgfx, 0x24
got_import dllFree, 0x28
dll_gp_relocs
    .word WL_Wallpower_setup
    .word WL_Wallpower_control
    .word WL_Wallpower_free
dll_data_relocs
dll_got_end

dll_text

glabel WL_Wallpower_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WL_Wallpower_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WL_Wallpower_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ lui    $at, 0x3E80
/* 0040 */ mtc1   $at, $f4
/* 0044 */ sh     $zero, 0x0($a2)
/* 0048 */ sh     $zero, 0x2($a2)
/* 004C */ sh     $zero, 0x4($a2)
/* 0050 */ swc1   $f4, 0x8($a2)
/* 0054 */ lb     $t6, 0x19($a1)
/* 0058 */ lw     $v1, 0xB8($a2)
/* 005C */ lui    $at, 0x3F80
/* 0060 */ mtc1   $t6, $f6
/* 0064 */ mtc1   $at, $f10
/* 0068 */ addiu  $t4, $zero, -0x190
/* 006C */ cvt.s.w $f0, $f6
/* 0070 */ addiu  $a0, $zero, 0x2010
/* 0074 */ add.s  $f8, $f0, $f0
/* 0078 */ swc1   $f8, 0x0($v1)
/* 007C */ lb     $t7, 0x18($a1)
/* 0080 */ sll    $t8, $t7, 8
/* 0084 */ sh     $t8, 0x4($v1)
/* 0088 */ lh     $t9, 0x1A($a1)
/* 008C */ lh     $t1, 0x4($v1)
/* 0090 */ sh     $t9, 0x6($v1)
/* 0094 */ lh     $t0, 0x1C($a1)
/* 0098 */ addiu  $a1, $zero, 0x1
/* 009C */ sh     $t0, 0x8($v1)
/* 00A0 */ sh     $t1, 0x0($a2)
/* 00A4 */ lh     $t2, 0x6($v1)
/* 00A8 */ sh     $t2, 0x4($a2)
/* 00AC */ lh     $t3, 0x8($v1)
/* 00B0 */ sh     $t3, 0x2($a2)
/* 00B4 */ sh     $t4, 0xA($v1)
/* 00B8 */ sh     $zero, 0xC($v1)
/* 00BC */ swc1   $f10, 0x8($a2)
/* 00C0 */ lw     $t9, GOT_dllLoad($gp)
/* 00C4 */ sw     $a2, 0x28($sp)
/* 00C8 */ sw     $v1, 0x24($sp)
/* 00CC */ jalr   $t9
/* 00D0 */ nop
/* 00D4 */ lw     $gp, 0x18($sp)
/* 00D8 */ addiu  $a0, $zero, 0x101D
/* 00DC */ addiu  $a1, $zero, 0x1
/* 00E0 */ lw     $t9, GOT_dllLoad($gp)
/* 00E4 */ lw     $at, GOT_data($gp)
/* 00E8 */ jalr   $t9
/* 00EC */ sw     $v0, %lo(data_4)($at)
/* 00F0 */ lw     $gp, 0x18($sp)
/* 00F4 */ lw     $v1, 0x24($sp)
/* 00F8 */ lw     $a2, 0x28($sp)
/* 00FC */ lw     $at, GOT_data($gp)
/* 0100 */ sw     $v0, %lo(data_8)($at)
/* 0104 */ lh     $a0, 0xA($v1)
/* 0108 */ bgtzl  $a0, .L11C
/* 010C */ sw     $zero, 0xDC($a2)
/* 0110 */ b      .L11C
/* 0114 */ sw     $a0, 0xDC($a2)
/* 0118 */ sw     $zero, 0xDC($a2)
.L11C:
/* 011C */ lw     $ra, 0x1C($sp)
/* 0120 */ addiu  $sp, $sp, 0x28
/* 0124 */ jr     $ra
/* 0128 */ nop

# export 1
glabel WL_Wallpower_control
/* 012C */ lui    $gp, 0x0
/* 0130 */ ori    $gp, $gp, 0x0
/* 0134 */ nop
/* 0138 */ addiu  $sp, $sp, -0x50
/* 013C */ sw     $s2, 0x30($sp)
/* 0140 */ or     $s2, $a0, $zero
/* 0144 */ sw     $ra, 0x3C($sp)
/* 0148 */ sw     $gp, 0x38($sp)
/* 014C */ sw     $s3, 0x34($sp)
/* 0150 */ sw     $s1, 0x2C($sp)
/* 0154 */ sw     $s0, 0x28($sp)
/* 0158 */ lw     $t9, GOT_func_80023914($gp)
/* 015C */ lw     $s3, 0xB8($s2)
/* 0160 */ jalr   $t9
/* 0164 */ nop
/* 0168 */ lw     $gp, 0x38($sp)
/* 016C */ beqz   $v0, .L404
/* 0170 */ or     $s0, $v0, $zero
/* 0174 */ lwc1   $f4, 0x18($s2)
/* 0178 */ lwc1   $f6, 0x18($v0)
/* 017C */ lw     $t9, GOT_sqrtf($gp)
/* 0180 */ sub.s  $f8, $f4, $f6
/* 0184 */ swc1   $f8, 0x40($sp)
/* 0188 */ lwc1   $f16, 0x1C($v0)
/* 018C */ lwc1   $f10, 0x1C($s2)
/* 0190 */ sub.s  $f18, $f10, $f16
/* 0194 */ lwc1   $f10, 0x40($sp)
/* 0198 */ swc1   $f18, 0x44($sp)
/* 019C */ lwc1   $f6, 0x20($v0)
/* 01A0 */ lwc1   $f4, 0x20($s2)
/* 01A4 */ mul.s  $f16, $f10, $f10
/* 01A8 */ lwc1   $f18, 0x44($sp)
/* 01AC */ sub.s  $f8, $f4, $f6
/* 01B0 */ mul.s  $f4, $f18, $f18
/* 01B4 */ swc1   $f8, 0x48($sp)
/* 01B8 */ lwc1   $f8, 0x48($sp)
/* 01BC */ mul.s  $f10, $f8, $f8
/* 01C0 */ add.s  $f6, $f16, $f4
/* 01C4 */ jalr   $t9
/* 01C8 */ add.s  $f12, $f10, $f6
/* 01CC */ lh     $v0, 0xA($s3)
/* 01D0 */ lw     $gp, 0x38($sp)
/* 01D4 */ bgezl  $v0, .L1F4
/* 01D8 */ lwc1   $f18, 0x18($s2)
/* 01DC */ bgez   $v0, .L3C4
/* 01E0 */ nop
/* 01E4 */ lw     $t6, 0xDC($s2)
/* 01E8 */ bgtz   $t6, .L3C4
/* 01EC */ nop
/* 01F0 */ lwc1   $f18, 0x18($s2)
.L1F4:
/* 01F4 */ lwc1   $f16, 0x18($s0)
/* 01F8 */ lw     $t9, GOT_sqrtf($gp)
/* 01FC */ sub.s  $f4, $f18, $f16
/* 0200 */ swc1   $f4, 0x40($sp)
/* 0204 */ lwc1   $f10, 0x20($s0)
/* 0208 */ lwc1   $f8, 0x20($s2)
/* 020C */ lwc1   $f4, 0x40($sp)
/* 0210 */ sub.s  $f6, $f8, $f10
/* 0214 */ swc1   $f6, 0x48($sp)
/* 0218 */ lwc1   $f18, 0x48($sp)
/* 021C */ mul.s  $f16, $f18, $f18
/* 0220 */ nop
/* 0224 */ mul.s  $f8, $f4, $f4
/* 0228 */ jalr   $t9
/* 022C */ add.s  $f12, $f16, $f8
/* 0230 */ lwc1   $f10, 0x0($s3)
/* 0234 */ lw     $gp, 0x38($sp)
/* 0238 */ c.le.s $f0, $f10
/* 023C */ nop
/* 0240 */ bc1fl  .L3B8
/* 0244 */ lh     $t0, 0xA($s3)
/* 0248 */ lh     $v0, 0xA($s3)
/* 024C */ addiu  $t1, $zero, -0x1
/* 0250 */ addiu  $t2, $zero, 0x10
/* 0254 */ blez   $v0, .L308
/* 0258 */ nop
/* 025C */ blez   $v0, .L2C0
/* 0260 */ or     $s0, $zero, $zero
/* 0264 */ lw     $s1, GOT_data($gp)
/* 0268 */ addiu  $s1, $s1, %lo(data_4)
.L26C:
/* 026C */ lw     $t9, 0x0($s1)
/* 0270 */ addiu  $t7, $zero, -0x1
/* 0274 */ addiu  $t8, $zero, 0x10
/* 0278 */ sw     $t8, 0x14($sp)
/* 027C */ sw     $t7, 0x10($sp)
/* 0280 */ sw     $zero, 0x18($sp)
/* 0284 */ lw     $t0, 0x0($t9)
/* 0288 */ or     $a0, $s2, $zero
/* 028C */ or     $a1, $zero, $zero
/* 0290 */ lw     $t9, 0x4($t0)
/* 0294 */ or     $a2, $zero, $zero
/* 0298 */ addiu  $a3, $zero, 0x4
/* 029C */ jalr   $t9
/* 02A0 */ nop
/* 02A4 */ lh     $t3, 0xA($s3)
/* 02A8 */ addiu  $s0, $s0, 0x1
/* 02AC */ sll    $t1, $s0, 16
/* 02B0 */ sra    $s0, $t1, 16
/* 02B4 */ slt    $at, $s0, $t3
/* 02B8 */ bnez   $at, .L26C
/* 02BC */ lw     $gp, 0x38($sp)
.L2C0:
/* 02C0 */ lw     $v1, GOT_data($gp)
/* 02C4 */ addiu  $t4, $zero, -0x1
/* 02C8 */ sw     $t4, 0x10($sp)
/* 02CC */ addiu  $v1, $v1, %lo(data_8)
/* 02D0 */ lw     $t5, 0x0($v1)
/* 02D4 */ sw     $zero, 0x14($sp)
/* 02D8 */ or     $a0, $s2, $zero
/* 02DC */ lw     $t6, 0x0($t5)
/* 02E0 */ addiu  $a1, $zero, 0x7
/* 02E4 */ or     $a2, $zero, $zero
/* 02E8 */ lw     $t9, 0x4($t6)
/* 02EC */ addiu  $a3, $zero, 0x1
/* 02F0 */ jalr   $t9
/* 02F4 */ nop
/* 02F8 */ lw     $gp, 0x38($sp)
/* 02FC */ addiu  $t7, $zero, 0x1E
/* 0300 */ b      .L3B4
/* 0304 */ sh     $t7, 0xC($s3)
.L308:
/* 0308 */ lw     $v0, GOT_data($gp)
/* 030C */ lw     $s1, GOT_data($gp)
/* 0310 */ sw     $t1, 0x10($sp)
/* 0314 */ addiu  $v0, $v0, %lo(data_0)
/* 0318 */ lh     $t8, 0x0($v0)
/* 031C */ addiu  $s1, $s1, %lo(data_4)
/* 0320 */ lw     $t3, 0x0($s1)
/* 0324 */ addiu  $t0, $t8, 0x1
/* 0328 */ sh     $t0, 0x0($v0)
/* 032C */ sw     $t2, 0x14($sp)
/* 0330 */ sw     $zero, 0x18($sp)
/* 0334 */ lw     $t4, 0x0($t3)
/* 0338 */ or     $a0, $s2, $zero
/* 033C */ or     $a1, $zero, $zero
/* 0340 */ lw     $t9, 0x4($t4)
/* 0344 */ or     $a2, $zero, $zero
/* 0348 */ addiu  $a3, $zero, 0x4
/* 034C */ jalr   $t9
/* 0350 */ nop
/* 0354 */ lw     $gp, 0x38($sp)
/* 0358 */ addiu  $a0, $zero, 0x101D
/* 035C */ addiu  $a1, $zero, 0x1
/* 0360 */ lw     $t9, GOT_dllLoad($gp)
/* 0364 */ jalr   $t9
/* 0368 */ nop
/* 036C */ lw     $gp, 0x38($sp)
/* 0370 */ addiu  $t5, $zero, -0x1
/* 0374 */ sw     $t5, 0x10($sp)
/* 0378 */ lw     $v1, GOT_data($gp)
/* 037C */ sw     $zero, 0x14($sp)
/* 0380 */ or     $a0, $s2, $zero
/* 0384 */ addiu  $v1, $v1, %lo(data_8)
/* 0388 */ sw     $v0, 0x0($v1)
/* 038C */ lw     $t7, 0x0($v0)
/* 0390 */ addiu  $a1, $zero, 0x7
/* 0394 */ or     $a2, $zero, $zero
/* 0398 */ lw     $t9, 0x4($t7)
/* 039C */ addiu  $a3, $zero, 0x1
/* 03A0 */ jalr   $t9
/* 03A4 */ nop
/* 03A8 */ lw     $gp, 0x38($sp)
/* 03AC */ addiu  $t8, $zero, 0x1E
/* 03B0 */ sh     $t8, 0xC($s3)
.L3B4:
/* 03B4 */ lh     $t0, 0xA($s3)
.L3B8:
/* 03B8 */ negu   $t1, $t0
/* 03BC */ b      .L3E8
/* 03C0 */ sw     $t1, 0xDC($s2)
.L3C4:
/* 03C4 */ bgezl  $v0, .L3EC
/* 03C8 */ lh     $v0, 0xC($s3)
/* 03CC */ lw     $v0, 0xDC($s2)
/* 03D0 */ blezl  $v0, .L3EC
/* 03D4 */ lh     $v0, 0xC($s3)
/* 03D8 */ lw     $t2, GOT_D_8008C950($gp)
/* 03DC */ lbu    $t2, 0x0($t2)
/* 03E0 */ subu   $t3, $v0, $t2
/* 03E4 */ sw     $t3, 0xDC($s2)
.L3E8:
/* 03E8 */ lh     $v0, 0xC($s3)
.L3EC:
/* 03EC */ blezl  $v0, .L408
/* 03F0 */ lw     $ra, 0x3C($sp)
/* 03F4 */ lw     $t4, GOT_D_8008C950($gp)
/* 03F8 */ lbu    $t4, 0x0($t4)
/* 03FC */ subu   $t5, $v0, $t4
/* 0400 */ sh     $t5, 0xC($s3)
.L404:
/* 0404 */ lw     $ra, 0x3C($sp)
.L408:
/* 0408 */ lw     $s0, 0x28($sp)
/* 040C */ lw     $s1, 0x2C($sp)
/* 0410 */ lw     $s2, 0x30($sp)
/* 0414 */ lw     $s3, 0x34($sp)
/* 0418 */ jr     $ra
/* 041C */ addiu  $sp, $sp, 0x50

# export 2
glabel WL_Wallpower_update
/* 0420 */ sw     $a0, 0x0($sp)
/* 0424 */ jr     $ra
/* 0428 */ nop

# export 3
glabel WL_Wallpower_print
/* 042C */ sw     $a0, 0x0($sp)
/* 0430 */ sw     $a1, 0x4($sp)
/* 0434 */ sw     $a2, 0x8($sp)
/* 0438 */ sw     $a3, 0xC($sp)
/* 043C */ jr     $ra
/* 0440 */ nop

# export 4
glabel WL_Wallpower_free
/* 0444 */ lui    $gp, 0x0
/* 0448 */ ori    $gp, $gp, 0x0
/* 044C */ nop
/* 0450 */ addiu  $sp, $sp, -0x28
/* 0454 */ sw     $ra, 0x1C($sp)
/* 0458 */ sw     $gp, 0x18($sp)
/* 045C */ sw     $a1, 0x2C($sp)
/* 0460 */ lw     $t7, GOT_gDLL_projgfx($gp)
/* 0464 */ lw     $t6, 0xB8($a0)
/* 0468 */ sw     $a0, 0x28($sp)
/* 046C */ lw     $t7, 0x0($t7)
/* 0470 */ sw     $t6, 0x24($sp)
/* 0474 */ lw     $t8, 0x0($t7)
/* 0478 */ lw     $t9, 0x14($t8)  # gDLL_projgfx[4]
/* 047C */ jalr   $t9
/* 0480 */ nop
/* 0484 */ lw     $gp, 0x18($sp)
/* 0488 */ lw     $a0, 0x28($sp)
/* 048C */ lw     $t0, GOT_gDLL_expgfx($gp)
/* 0490 */ lw     $t0, 0x0($t0)
/* 0494 */ lw     $t1, 0x0($t0)
/* 0498 */ lw     $t9, 0x18($t1)  # gDLL_expgfx[5]
/* 049C */ jalr   $t9
/* 04A0 */ nop
/* 04A4 */ lw     $gp, 0x18($sp)
/* 04A8 */ lw     $t9, GOT_dllFree($gp)
/* 04AC */ lw     $a0, GOT_data($gp)
/* 04B0 */ jalr   $t9
/* 04B4 */ lw     $a0, %lo(data_4)($a0)
/* 04B8 */ lw     $gp, 0x18($sp)
/* 04BC */ lw     $t9, GOT_dllFree($gp)
/* 04C0 */ lw     $a0, GOT_data($gp)
/* 04C4 */ jalr   $t9
/* 04C8 */ lw     $a0, %lo(data_8)($a0)
/* 04CC */ lw     $gp, 0x18($sp)
/* 04D0 */ lw     $ra, 0x1C($sp)
/* 04D4 */ addiu  $sp, $sp, 0x28
/* 04D8 */ jr     $ra
/* 04DC */ nop

# export 5
glabel WL_Wallpower_getModelFlags
/* 04E0 */ sw     $a0, 0x0($sp)
/* 04E4 */ or     $v0, $zero, $zero
/* 04E8 */ jr     $ra
/* 04EC */ nop

# export 6
glabel WL_Wallpower_getStateSize
/* 04F0 */ sw     $a0, 0x0($sp)
/* 04F4 */ sw     $a1, 0x4($sp)
/* 04F8 */ addiu  $v0, $zero, 0x14
/* 04FC */ jr     $ra
/* 0500 */ nop
/* 0504 */ nop
/* 0508 */ nop
/* 050C */ nop

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
data_8:
    .word 0x00000000
    .word 0x00000000
