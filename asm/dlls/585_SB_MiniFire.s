# DLL 585 (id 0x8178): SB_MiniFire (objects: SB_MiniFire)
# text 0x520, rodata 0x10, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   SB_MiniFire_ctor
dll_dtor   SB_MiniFire_dtor
dll_export SB_MiniFire_setup  # 0
dll_export SB_MiniFire_control  # 1
dll_export SB_MiniFire_update  # 2
dll_export SB_MiniFire_print  # 3
dll_export SB_MiniFire_free  # 4
dll_export SB_MiniFire_getModelFlags  # 5
dll_export SB_MiniFire_getStateSize  # 6
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import dllLoad, 0x14
got_import dllFree, 0x18
got_import D_8008C958, 0x1C
got_import gDLL_partfx, 0x20
got_import D_8008C950, 0x24
got_import func_80022338, 0x28
got_import func_8003E9B4, 0x2C
got_import func_80035000, 0x30
got_import func_8003E9D0, 0x34
got_import gDLL_expgfx, 0x38
got_import gDLL_modgfx, 0x3C
dll_gp_relocs
    .word SB_MiniFire_setup
    .word SB_MiniFire_control
    .word SB_MiniFire_print
    .word SB_MiniFire_free
dll_data_relocs
dll_got_end

dll_text

glabel SB_MiniFire_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SB_MiniFire_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SB_MiniFire_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x48
/* 0028 */ sw     $s0, 0x1C($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x24($sp)
/* 0034 */ sw     $gp, 0x20($sp)
/* 0038 */ sw     $a1, 0x4C($sp)
/* 003C */ sw     $a2, 0x50($sp)
/* 0040 */ addiu  $t6, $zero, 0xB4
/* 0044 */ sw     $t6, 0xDC($s0)
/* 0048 */ lw     $t9, GOT_mathRnd($gp)
/* 004C */ addiu  $a0, $zero, 0x14
/* 0050 */ addiu  $a1, $zero, 0x28
/* 0054 */ jalr   $t9
/* 0058 */ nop
/* 005C */ lw     $gp, 0x20($sp)
/* 0060 */ mtc1   $v0, $f4
/* 0064 */ addiu  $a0, $zero, 0x101D
/* 0068 */ lw     $at, GOT_ro($gp)
/* 006C */ cvt.s.w $f6, $f4
/* 0070 */ mtc1   $zero, $f4
/* 0074 */ lwc1   $f0, %lo(ro_0)($at)
/* 0078 */ lw     $at, GOT_ro($gp)
/* 007C */ addiu  $a1, $zero, 0x1
/* 0080 */ lwc1   $f8, %lo(ro_4)($at)
/* 0084 */ lw     $at, GOT_ro($gp)
/* 0088 */ swc1   $f4, 0x28($s0)
/* 008C */ mul.s  $f10, $f6, $f8
/* 0090 */ lwc1   $f8, 0x8($s0)
/* 0094 */ add.s  $f16, $f10, $f0
/* 0098 */ mul.s  $f10, $f8, $f0
/* 009C */ neg.s  $f18, $f16
/* 00A0 */ swc1   $f18, 0x24($s0)
/* 00A4 */ lwc1   $f6, %lo(ro_8)($at)
/* 00A8 */ swc1   $f10, 0x8($s0)
/* 00AC */ swc1   $f6, 0x2C($s0)
/* 00B0 */ lw     $t9, GOT_dllLoad($gp)
/* 00B4 */ jalr   $t9
/* 00B8 */ nop
/* 00BC */ addiu  $t7, $zero, -0x1
/* 00C0 */ lw     $gp, 0x20($sp)
/* 00C4 */ sw     $v0, 0x2C($sp)
/* 00C8 */ sw     $t7, 0x10($sp)
/* 00CC */ sw     $zero, 0x14($sp)
/* 00D0 */ lw     $t8, 0x0($v0)
/* 00D4 */ lw     $v1, GOT_data($gp)
/* 00D8 */ lui    $a3, 0x1
/* 00DC */ lw     $t9, 0x4($t8)
/* 00E0 */ addiu  $v1, $v1, %lo(data_0)
/* 00E4 */ lw     $a1, 0x0($v1)
/* 00E8 */ ori    $a3, $a3, 0x2
/* 00EC */ or     $a0, $s0, $zero
/* 00F0 */ jalr   $t9
/* 00F4 */ or     $a2, $zero, $zero
/* 00F8 */ lw     $gp, 0x20($sp)
/* 00FC */ addiu  $t3, $zero, 0x1
/* 0100 */ lw     $v1, GOT_data($gp)
/* 0104 */ addiu  $v1, $v1, %lo(data_0)
/* 0108 */ lw     $t0, 0x0($v1)
/* 010C */ addiu  $t1, $t0, 0x1
/* 0110 */ slti   $at, $t1, 0x4
/* 0114 */ bnez   $at, .L120
/* 0118 */ sw     $t1, 0x0($v1)
/* 011C */ sw     $t3, 0x0($v1)
.L120:
/* 0120 */ lw     $t9, GOT_dllFree($gp)
/* 0124 */ lw     $a0, 0x2C($sp)
/* 0128 */ jalr   $t9
/* 012C */ nop
/* 0130 */ lw     $gp, 0x20($sp)
/* 0134 */ lw     $ra, 0x24($sp)
/* 0138 */ lw     $s0, 0x1C($sp)
/* 013C */ addiu  $sp, $sp, 0x48
/* 0140 */ jr     $ra
/* 0144 */ nop

# export 1
glabel SB_MiniFire_control
/* 0148 */ lui    $gp, 0x0
/* 014C */ ori    $gp, $gp, 0x0
/* 0150 */ nop
/* 0154 */ addiu  $sp, $sp, -0x60
/* 0158 */ sw     $s0, 0x1C($sp)
/* 015C */ mtc1   $zero, $f0
/* 0160 */ or     $s0, $a0, $zero
/* 0164 */ sw     $ra, 0x24($sp)
/* 0168 */ sw     $gp, 0x20($sp)
/* 016C */ lw     $v0, GOT_D_8008C958($gp)
/* 0170 */ lwc1   $f4, 0x24($s0)
/* 0174 */ lwc1   $f6, 0x0($v0)
/* 0178 */ lwc1   $f10, 0xC($s0)
/* 017C */ lwc1   $f18, 0x28($s0)
/* 0180 */ mul.s  $f8, $f4, $f6
/* 0184 */ lui    $at, 0x3F80
/* 0188 */ addiu  $t1, $zero, -0x1
/* 018C */ add.s  $f16, $f10, $f8
/* 0190 */ lwc1   $f10, 0x10($s0)
/* 0194 */ swc1   $f16, 0xC($s0)
/* 0198 */ lwc1   $f4, 0x0($v0)
/* 019C */ lwc1   $f16, 0x2C($s0)
/* 01A0 */ mul.s  $f6, $f18, $f4
/* 01A4 */ add.s  $f8, $f10, $f6
/* 01A8 */ lwc1   $f10, 0x14($s0)
/* 01AC */ swc1   $f8, 0x10($s0)
/* 01B0 */ lwc1   $f18, 0x0($v0)
/* 01B4 */ mtc1   $at, $f8
/* 01B8 */ mul.s  $f4, $f16, $f18
/* 01BC */ add.s  $f6, $f10, $f4
/* 01C0 */ swc1   $f6, 0x14($s0)
/* 01C4 */ swc1   $f0, 0x3C($sp)
/* 01C8 */ swc1   $f0, 0x40($sp)
/* 01CC */ swc1   $f0, 0x44($sp)
/* 01D0 */ swc1   $f8, 0x38($sp)
/* 01D4 */ lw     $v1, 0xDC($s0)
/* 01D8 */ slti   $at, $v1, 0x3D
/* 01DC */ beqz   $at, .L22C
/* 01E0 */ nop
/* 01E4 */ mtc1   $v1, $f16
/* 01E8 */ lui    $at, 0x4270
/* 01EC */ mtc1   $at, $f0
/* 01F0 */ cvt.s.w $f18, $f16
/* 01F4 */ lui    $at, 0x437F
/* 01F8 */ mtc1   $at, $f16
/* 01FC */ div.s  $f10, $f18, $f0
/* 0200 */ swc1   $f10, 0x38($sp)
/* 0204 */ lw     $t6, 0xDC($s0)
/* 0208 */ mtc1   $t6, $f4
/* 020C */ nop
/* 0210 */ cvt.s.w $f6, $f4
/* 0214 */ div.s  $f8, $f6, $f0
/* 0218 */ mul.s  $f18, $f8, $f16
/* 021C */ trunc.w.s $f10, $f18
/* 0220 */ mfc1   $t0, $f10
/* 0224 */ nop
/* 0228 */ sb     $t0, 0x36($s0)
.L22C:
/* 022C */ lw     $t2, GOT_gDLL_partfx($gp)
/* 0230 */ sh     $zero, 0x34($sp)
/* 0234 */ sh     $zero, 0x32($sp)
/* 0238 */ lw     $t2, 0x0($t2)
/* 023C */ sh     $zero, 0x30($sp)
/* 0240 */ sw     $t1, 0x10($sp)
/* 0244 */ sw     $zero, 0x14($sp)
/* 0248 */ lw     $t3, 0x0($t2)
/* 024C */ or     $a0, $s0, $zero
/* 0250 */ addiu  $a1, $zero, 0xA0
/* 0254 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 0258 */ addiu  $a2, $sp, 0x30
/* 025C */ addiu  $a3, $zero, 0x1
/* 0260 */ jalr   $t9
/* 0264 */ nop
/* 0268 */ lwc1   $f4, 0xC($s0)
/* 026C */ lwc1   $f6, 0x80($s0)
/* 0270 */ lwc1   $f8, 0x10($s0)
/* 0274 */ lwc1   $f16, 0x84($s0)
/* 0278 */ lwc1   $f18, 0x14($s0)
/* 027C */ lwc1   $f10, 0x88($s0)
/* 0280 */ lui    $at, 0x4040
/* 0284 */ mtc1   $at, $f14
/* 0288 */ sub.s  $f0, $f4, $f6
/* 028C */ lw     $gp, 0x20($sp)
/* 0290 */ addiu  $t4, $zero, -0x1
/* 0294 */ sub.s  $f2, $f8, $f16
/* 0298 */ lw     $t5, GOT_gDLL_partfx($gp)
/* 029C */ sw     $t4, 0x10($sp)
/* 02A0 */ sub.s  $f12, $f18, $f10
/* 02A4 */ lw     $t5, 0x0($t5)
/* 02A8 */ sw     $zero, 0x14($sp)
/* 02AC */ div.s  $f4, $f0, $f14
/* 02B0 */ or     $a0, $s0, $zero
/* 02B4 */ addiu  $a1, $zero, 0xA0
/* 02B8 */ addiu  $a2, $sp, 0x30
/* 02BC */ addiu  $a3, $zero, 0x1
/* 02C0 */ div.s  $f6, $f2, $f14
/* 02C4 */ swc1   $f4, 0x3C($sp)
/* 02C8 */ div.s  $f8, $f12, $f14
/* 02CC */ swc1   $f6, 0x40($sp)
/* 02D0 */ swc1   $f8, 0x44($sp)
/* 02D4 */ lw     $t6, 0x0($t5)
/* 02D8 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 02DC */ jalr   $t9
/* 02E0 */ nop
/* 02E4 */ lw     $gp, 0x20($sp)
/* 02E8 */ lwc1   $f16, 0x3C($sp)
/* 02EC */ lwc1   $f10, 0x40($sp)
/* 02F0 */ lwc1   $f6, 0x44($sp)
/* 02F4 */ lw     $t8, GOT_gDLL_partfx($gp)
/* 02F8 */ add.s  $f18, $f16, $f16
/* 02FC */ addiu  $t7, $zero, -0x1
/* 0300 */ lw     $t8, 0x0($t8)
/* 0304 */ add.s  $f4, $f10, $f10
/* 0308 */ swc1   $f18, 0x3C($sp)
/* 030C */ sw     $t7, 0x10($sp)
/* 0310 */ add.s  $f8, $f6, $f6
/* 0314 */ swc1   $f4, 0x40($sp)
/* 0318 */ sw     $zero, 0x14($sp)
/* 031C */ or     $a0, $s0, $zero
/* 0320 */ swc1   $f8, 0x44($sp)
/* 0324 */ lw     $t0, 0x0($t8)
/* 0328 */ addiu  $a1, $zero, 0xA0
/* 032C */ addiu  $a2, $sp, 0x30
/* 0330 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 0334 */ addiu  $a3, $zero, 0x1
/* 0338 */ jalr   $t9
/* 033C */ nop
/* 0340 */ lw     $gp, 0x20($sp)
/* 0344 */ lh     $t1, 0x0($s0)
/* 0348 */ lh     $t5, 0x2($s0)
/* 034C */ lw     $v0, GOT_D_8008C950($gp)
/* 0350 */ lw     $t0, 0xDC($s0)
/* 0354 */ lbu    $t2, 0x0($v0)
/* 0358 */ sll    $t3, $t2, 3
/* 035C */ subu   $t3, $t3, $t2
/* 0360 */ sll    $t3, $t3, 3
/* 0364 */ subu   $t3, $t3, $t2
/* 0368 */ sll    $t3, $t3, 2
/* 036C */ addu   $t3, $t3, $t2
/* 0370 */ sll    $t3, $t3, 2
/* 0374 */ addu   $t4, $t1, $t3
/* 0378 */ sh     $t4, 0x0($s0)
/* 037C */ lbu    $t6, 0x0($v0)
/* 0380 */ sll    $t7, $t6, 2
/* 0384 */ addu   $t7, $t7, $t6
/* 0388 */ sll    $t7, $t7, 2
/* 038C */ subu   $t7, $t7, $t6
/* 0390 */ sll    $t7, $t7, 2
/* 0394 */ subu   $t7, $t7, $t6
/* 0398 */ sll    $t7, $t7, 2
/* 039C */ addu   $t8, $t5, $t7
/* 03A0 */ sh     $t8, 0x2($s0)
/* 03A4 */ lbu    $t9, 0x0($v0)
/* 03A8 */ subu   $t2, $t0, $t9
/* 03AC */ bgez   $t2, .L3C8
/* 03B0 */ sw     $t2, 0xDC($s0)
/* 03B4 */ lw     $t9, GOT_func_80022338($gp)
/* 03B8 */ or     $a0, $s0, $zero
/* 03BC */ jalr   $t9
/* 03C0 */ nop
/* 03C4 */ lw     $gp, 0x20($sp)
.L3C8:
/* 03C8 */ lw     $ra, 0x24($sp)
/* 03CC */ lw     $s0, 0x1C($sp)
/* 03D0 */ addiu  $sp, $sp, 0x60
/* 03D4 */ jr     $ra
/* 03D8 */ nop

# export 2
glabel SB_MiniFire_update
/* 03DC */ sw     $a0, 0x0($sp)
/* 03E0 */ jr     $ra
/* 03E4 */ nop

# export 3
glabel SB_MiniFire_print
/* 03E8 */ lui    $gp, 0x0
/* 03EC */ ori    $gp, $gp, 0x0
/* 03F0 */ nop
/* 03F4 */ addiu  $sp, $sp, -0x28
/* 03F8 */ sw     $ra, 0x24($sp)
/* 03FC */ sw     $gp, 0x20($sp)
/* 0400 */ sw     $a0, 0x28($sp)
/* 0404 */ sw     $a1, 0x2C($sp)
/* 0408 */ sw     $a2, 0x30($sp)
/* 040C */ sw     $a3, 0x34($sp)
/* 0410 */ lb     $t6, 0x3F($sp)
/* 0414 */ beql   $t6, $zero, .L478
/* 0418 */ lw     $ra, 0x24($sp)
/* 041C */ lw     $t9, GOT_func_8003E9B4($gp)
/* 0420 */ addiu  $a0, $zero, 0x8
/* 0424 */ jalr   $t9
/* 0428 */ nop
/* 042C */ lw     $gp, 0x20($sp)
/* 0430 */ lui    $at, 0x3F80
/* 0434 */ mtc1   $at, $f4
/* 0438 */ lw     $t9, GOT_func_80035000($gp)
/* 043C */ lw     $t7, 0x38($sp)
/* 0440 */ lw     $a0, 0x28($sp)
/* 0444 */ lw     $a1, 0x2C($sp)
/* 0448 */ lw     $a2, 0x30($sp)
/* 044C */ lw     $a3, 0x34($sp)
/* 0450 */ swc1   $f4, 0x14($sp)
/* 0454 */ jalr   $t9
/* 0458 */ sw     $t7, 0x10($sp)
/* 045C */ lw     $gp, 0x20($sp)
/* 0460 */ addiu  $a0, $zero, 0x8
/* 0464 */ lw     $t9, GOT_func_8003E9D0($gp)
/* 0468 */ jalr   $t9
/* 046C */ nop
/* 0470 */ lw     $gp, 0x20($sp)
/* 0474 */ lw     $ra, 0x24($sp)
.L478:
/* 0478 */ addiu  $sp, $sp, 0x28
/* 047C */ jr     $ra
/* 0480 */ nop

# export 4
glabel SB_MiniFire_free
/* 0484 */ lui    $gp, 0x0
/* 0488 */ ori    $gp, $gp, 0x0
/* 048C */ nop
/* 0490 */ addiu  $sp, $sp, -0x20
/* 0494 */ sw     $ra, 0x1C($sp)
/* 0498 */ sw     $gp, 0x18($sp)
/* 049C */ sw     $a0, 0x20($sp)
/* 04A0 */ sw     $a1, 0x24($sp)
/* 04A4 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 04A8 */ lw     $a0, 0x20($sp)
/* 04AC */ lw     $t6, 0x0($t6)
/* 04B0 */ lw     $t7, 0x0($t6)
/* 04B4 */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 04B8 */ jalr   $t9
/* 04BC */ nop
/* 04C0 */ lw     $gp, 0x18($sp)
/* 04C4 */ lw     $a0, 0x20($sp)
/* 04C8 */ lw     $t8, GOT_gDLL_modgfx($gp)
/* 04CC */ lw     $t8, 0x0($t8)
/* 04D0 */ lw     $t0, 0x0($t8)
/* 04D4 */ lw     $t9, 0x18($t0)  # gDLL_modgfx[5]
/* 04D8 */ jalr   $t9
/* 04DC */ nop
/* 04E0 */ lw     $gp, 0x18($sp)
/* 04E4 */ lw     $ra, 0x1C($sp)
/* 04E8 */ addiu  $sp, $sp, 0x20
/* 04EC */ jr     $ra
/* 04F0 */ nop

# export 5
glabel SB_MiniFire_getModelFlags
/* 04F4 */ sw     $a0, 0x0($sp)
/* 04F8 */ or     $v0, $zero, $zero
/* 04FC */ jr     $ra
/* 0500 */ nop

# export 6
glabel SB_MiniFire_getStateSize
/* 0504 */ sw     $a0, 0x0($sp)
/* 0508 */ sw     $a1, 0x4($sp)
/* 050C */ addiu  $v0, $zero, 0x2
/* 0510 */ jr     $ra
/* 0514 */ nop
/* 0518 */ nop
/* 051C */ nop

dll_rodata
ro_0:
    .word 0x3F4CCCCD  # 0.8f
ro_4:
    .word 0x3C23D70A  # 0.01f
ro_8:
    .word 0xBE99999A  # -0.3f
    .word 0x00000000

dll_data
data_0:
    .word 0x00000001
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
