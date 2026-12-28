# DLL 736 (id 0x820F): DR_FireBall (objects: DR_FireBall)
# text 0x570, rodata 0x0, data 0x0, bss 0x10
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DR_FireBall_ctor
dll_dtor   DR_FireBall_dtor
dll_export DR_FireBall_setup  # 0
dll_export DR_FireBall_control  # 1
dll_export DR_FireBall_update  # 2
dll_export DR_FireBall_print  # 3
dll_export DR_FireBall_free  # 4
dll_export DR_FireBall_getModelFlags  # 5
dll_export DR_FireBall_getStateSize  # 6
dll_header_end

dll_got
got_import D_8008C958, 0x10
got_import arctan2f, 0x14
got_import hitReturnZeroB5A4, 0x18
got_import dllLoad, 0x1C
got_import dllFree, 0x20
got_import gDLL_amsfx, 0x24
got_import objFreeObject, 0x28
got_import D_8008C950, 0x2C
got_import gDLL_partfx, 0x30
got_import gDLL_modgfx, 0x34
got_import gDLL_expgfx, 0x38
dll_gp_relocs
    .word DR_FireBall_control
    .word DR_FireBall_update
    .word DR_FireBall_free
dll_data_relocs
dll_got_end

dll_text

glabel DR_FireBall_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DR_FireBall_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DR_FireBall_setup
/* 0018 */ sw     $a1, 0x4($sp)
/* 001C */ sw     $a2, 0x8($sp)
/* 0020 */ lw     $v1, 0x54($a0)
/* 0024 */ lw     $v0, 0xB8($a0)
/* 0028 */ lh     $t6, 0x58($v1)
/* 002C */ andi   $t7, $t6, 0xFFFE
/* 0030 */ sh     $t7, 0x58($v1)
/* 0034 */ sw     $zero, 0x4($v0)
/* 0038 */ sh     $zero, 0x2C($v0)
/* 003C */ jr     $ra
/* 0040 */ nop

# export 1
glabel DR_FireBall_control
/* 0044 */ lui    $gp, 0x0
/* 0048 */ ori    $gp, $gp, 0x0
/* 004C */ nop
/* 0050 */ addiu  $sp, $sp, -0x70
/* 0054 */ sw     $s0, 0x38($sp)
/* 0058 */ or     $s0, $a0, $zero
/* 005C */ sw     $ra, 0x44($sp)
/* 0060 */ sw     $gp, 0x40($sp)
/* 0064 */ sw     $s1, 0x3C($sp)
/* 0068 */ lw     $v0, GOT_D_8008C958($gp)
/* 006C */ mtc1   $zero, $f4
/* 0070 */ sb     $zero, 0x62($sp)
/* 0074 */ swc1   $f4, 0x64($sp)
/* 0078 */ lwc1   $f0, 0xC($s0)
/* 007C */ lwc1   $f2, 0x10($s0)
/* 0080 */ lwc1   $f16, 0x14($s0)
/* 0084 */ swc1   $f0, 0x80($s0)
/* 0088 */ swc1   $f2, 0x84($s0)
/* 008C */ swc1   $f16, 0x88($s0)
/* 0090 */ lwc1   $f8, 0x0($v0)
/* 0094 */ lwc1   $f6, 0x24($s0)
/* 0098 */ lwc1   $f4, 0x28($s0)
/* 009C */ lw     $s1, 0xB8($s0)
/* 00A0 */ mul.s  $f10, $f6, $f8
/* 00A4 */ add.s  $f18, $f0, $f10
/* 00A8 */ swc1   $f18, 0xC($s0)
/* 00AC */ lwc1   $f6, 0x0($v0)
/* 00B0 */ lwc1   $f18, 0x2C($s0)
/* 00B4 */ mul.s  $f8, $f4, $f6
/* 00B8 */ add.s  $f10, $f2, $f8
/* 00BC */ swc1   $f10, 0x10($s0)
/* 00C0 */ lwc1   $f4, 0x0($v0)
/* 00C4 */ lwc1   $f10, 0xC($s0)
/* 00C8 */ mul.s  $f6, $f18, $f4
/* 00CC */ lwc1   $f18, 0x80($s0)
/* 00D0 */ sub.s  $f12, $f10, $f18
/* 00D4 */ add.s  $f8, $f16, $f6
/* 00D8 */ lwc1   $f6, 0x88($s0)
/* 00DC */ swc1   $f8, 0x14($s0)
/* 00E0 */ lw     $t9, GOT_arctan2f($gp)
/* 00E4 */ lwc1   $f4, 0x14($s0)
/* 00E8 */ jalr   $t9
/* 00EC */ sub.s  $f14, $f4, $f6
/* 00F0 */ lw     $gp, 0x40($sp)
/* 00F4 */ sh     $v0, 0x0($s0)
/* 00F8 */ lh     $t6, 0x0($s0)
/* 00FC */ ori    $at, $zero, 0x8000
/* 0100 */ lwc1   $f8, 0x10($s0)
/* 0104 */ addu   $t7, $t6, $at
/* 0108 */ sh     $t7, 0x0($s0)
/* 010C */ lw     $t9, GOT_arctan2f($gp)
/* 0110 */ lwc1   $f10, 0x84($s0)
/* 0114 */ lwc1   $f18, 0x80($s0)
/* 0118 */ lwc1   $f4, 0xC($s0)
/* 011C */ sub.s  $f12, $f8, $f10
/* 0120 */ jalr   $t9
/* 0124 */ sub.s  $f14, $f18, $f4
/* 0128 */ lw     $gp, 0x40($sp)
/* 012C */ sh     $v0, 0x2($s0)
/* 0130 */ lh     $t8, 0x2C($s1)
/* 0134 */ or     $v1, $zero, $zero
/* 0138 */ addiu  $v0, $zero, 0x10
/* 013C */ slti   $at, $t8, 0x10
/* 0140 */ bnez   $at, .L260
/* 0144 */ addiu  $t1, $zero, 0x1
/* 0148 */ lw     $t0, 0x54($s0)
/* 014C */ addiu  $t9, $zero, 0x5
/* 0150 */ addiu  $t5, $s0, 0x80
/* 0154 */ sb     $t9, 0x5F($t0)
/* 0158 */ lw     $t2, 0x54($s0)
/* 015C */ addiu  $t9, $sp, 0x62
/* 0160 */ addiu  $t6, $s0, 0xC
/* 0164 */ sb     $t1, 0x60($t2)
/* 0168 */ lw     $t3, 0x54($s0)
/* 016C */ addiu  $t7, $sp, 0x64
/* 0170 */ addiu  $t8, $sp, 0x63
/* 0174 */ sw     $v0, 0x40($t3)
/* 0178 */ lw     $t4, 0x54($s0)
/* 017C */ or     $a0, $s0, $zero
/* 0180 */ addiu  $a2, $zero, 0x1
/* 0184 */ sw     $v0, 0x44($t4)
/* 0188 */ lw     $a1, 0x54($s0)
/* 018C */ sw     $t9, 0x20($sp)
/* 0190 */ lw     $t9, GOT_hitReturnZeroB5A4($gp)
/* 0194 */ sw     $zero, 0x28($sp)
/* 0198 */ sw     $zero, 0x24($sp)
/* 019C */ sw     $t8, 0x1C($sp)
/* 01A0 */ sw     $t7, 0x18($sp)
/* 01A4 */ sw     $t6, 0x14($sp)
/* 01A8 */ sw     $t5, 0x10($sp)
/* 01AC */ jalr   $t9
/* 01B0 */ addiu  $a3, $sp, 0x68
/* 01B4 */ lb     $t1, 0x33($s1)
/* 01B8 */ lw     $gp, 0x40($sp)
/* 01BC */ or     $v1, $v0, $zero
/* 01C0 */ bltzl  $t1, .L250
/* 01C4 */ lw     $v0, 0x54($s0)
/* 01C8 */ lw     $t9, GOT_dllLoad($gp)
/* 01CC */ addiu  $a0, $zero, 0x1035
/* 01D0 */ addiu  $a1, $zero, 0x1
/* 01D4 */ jalr   $t9
/* 01D8 */ sw     $v0, 0x6C($sp)
/* 01DC */ lw     $gp, 0x40($sp)
/* 01E0 */ lw     $v1, 0x6C($sp)
/* 01E4 */ beqz   $v0, .L224
/* 01E8 */ sw     $v0, 0x5C($sp)
/* 01EC */ addiu  $t2, $zero, -0x1
/* 01F0 */ sw     $t2, 0x10($sp)
/* 01F4 */ sw     $zero, 0x14($sp)
/* 01F8 */ sw     $v1, 0x6C($sp)
/* 01FC */ lw     $t4, 0x0($v0)
/* 0200 */ lui    $a3, 0x1
/* 0204 */ ori    $a3, $a3, 0x404
/* 0208 */ lw     $t9, 0x4($t4)
/* 020C */ or     $a0, $s0, $zero
/* 0210 */ or     $a1, $zero, $zero
/* 0214 */ jalr   $t9
/* 0218 */ or     $a2, $zero, $zero
/* 021C */ lw     $gp, 0x40($sp)
/* 0220 */ lw     $v1, 0x6C($sp)
.L224:
/* 0224 */ lw     $t9, GOT_dllFree($gp)
/* 0228 */ lw     $a0, 0x5C($sp)
/* 022C */ sw     $v1, 0x6C($sp)
/* 0230 */ jalr   $t9
/* 0234 */ nop
/* 0238 */ lbu    $t6, 0x33($s1)
/* 023C */ lw     $gp, 0x40($sp)
/* 0240 */ lw     $v1, 0x6C($sp)
/* 0244 */ ori    $t7, $t6, 0x80
/* 0248 */ sb     $t7, 0x33($s1)
/* 024C */ lw     $v0, 0x54($s0)
.L250:
/* 0250 */ lh     $t8, 0x58($v0)
/* 0254 */ ori    $t0, $t8, 0x1
/* 0258 */ b      .L270
/* 025C */ sh     $t0, 0x58($v0)
.L260:
/* 0260 */ lw     $v0, 0x54($s0)
/* 0264 */ lh     $t1, 0x58($v0)
/* 0268 */ andi   $t2, $t1, 0xFFFE
/* 026C */ sh     $t2, 0x58($v0)
.L270:
/* 0270 */ lh     $v0, 0x2C($s1)
/* 0274 */ lw     $t3, 0xDC($s0)
/* 0278 */ slt    $at, $t3, $v0
/* 027C */ beqz   $at, .L288
/* 0280 */ nop
/* 0284 */ addiu  $v1, $zero, 0x1
.L288:
/* 0288 */ beqz   $v1, .L2E0
/* 028C */ nop
/* 0290 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0294 */ sw     $zero, 0x10($sp)
/* 0298 */ sw     $zero, 0x14($sp)
/* 029C */ lw     $t4, 0x0($t4)
/* 02A0 */ sw     $zero, 0x18($sp)
/* 02A4 */ or     $a0, $zero, $zero
/* 02A8 */ lw     $t9, 0x0($t4)
/* 02AC */ addiu  $a1, $zero, 0x95
/* 02B0 */ addiu  $a2, $zero, 0x7F
/* 02B4 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 02B8 */ or     $a3, $zero, $zero
/* 02BC */ jalr   $t9
/* 02C0 */ nop
/* 02C4 */ lw     $gp, 0x40($sp)
/* 02C8 */ or     $a0, $s0, $zero
/* 02CC */ lw     $t9, GOT_objFreeObject($gp)
/* 02D0 */ jalr   $t9
/* 02D4 */ nop
/* 02D8 */ lw     $gp, 0x40($sp)
/* 02DC */ lh     $v0, 0x2C($s1)
.L2E0:
/* 02E0 */ lw     $t5, GOT_D_8008C950($gp)
/* 02E4 */ lbu    $t5, 0x0($t5)
/* 02E8 */ addu   $t6, $v0, $t5
/* 02EC */ sh     $t6, 0x2C($s1)
/* 02F0 */ lw     $ra, 0x44($sp)
/* 02F4 */ lw     $s0, 0x38($sp)
/* 02F8 */ lw     $s1, 0x3C($sp)
/* 02FC */ jr     $ra
/* 0300 */ addiu  $sp, $sp, 0x70

# export 2
glabel DR_FireBall_update
/* 0304 */ lui    $gp, 0x0
/* 0308 */ ori    $gp, $gp, 0x0
/* 030C */ nop
/* 0310 */ addiu  $sp, $sp, -0x38
/* 0314 */ sw     $s1, 0x28($sp)
/* 0318 */ or     $s1, $a0, $zero
/* 031C */ sw     $ra, 0x34($sp)
/* 0320 */ sw     $gp, 0x30($sp)
/* 0324 */ sw     $s2, 0x2C($sp)
/* 0328 */ sw     $s0, 0x24($sp)
/* 032C */ lw     $t6, 0x54($s1)
/* 0330 */ addiu  $s0, $zero, 0x14
/* 0334 */ lw     $t7, 0x48($t6)
/* 0338 */ beql   $t7, $zero, .L474
/* 033C */ lw     $ra, 0x34($sp)
/* 0340 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0344 */ sw     $zero, 0x10($sp)
/* 0348 */ sw     $zero, 0x14($sp)
/* 034C */ lw     $t8, 0x0($t8)
/* 0350 */ sw     $zero, 0x18($sp)
/* 0354 */ or     $a0, $zero, $zero
/* 0358 */ lw     $t9, 0x0($t8)
/* 035C */ addiu  $a1, $zero, 0x95
/* 0360 */ addiu  $a2, $zero, 0x7F
/* 0364 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 0368 */ or     $a3, $zero, $zero
/* 036C */ jalr   $t9
/* 0370 */ nop
/* 0374 */ lw     $v0, 0x54($s1)
/* 0378 */ lw     $gp, 0x30($sp)
/* 037C */ addiu  $t2, $zero, -0x1
/* 0380 */ lh     $t0, 0x58($v0)
/* 0384 */ lw     $s2, GOT_gDLL_partfx($gp)
/* 0388 */ or     $a0, $s1, $zero
/* 038C */ andi   $t1, $t0, 0xFFFE
/* 0390 */ sh     $t1, 0x58($v0)
/* 0394 */ lw     $t3, 0x0($s2)
/* 0398 */ sw     $zero, 0x14($sp)
/* 039C */ sw     $t2, 0x10($sp)
/* 03A0 */ lw     $t4, 0x0($t3)
/* 03A4 */ addiu  $a1, $zero, 0xA7
/* 03A8 */ or     $a2, $zero, $zero
/* 03AC */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 03B0 */ addiu  $a3, $zero, 0x1
/* 03B4 */ jalr   $t9
/* 03B8 */ nop
/* 03BC */ lw     $t6, 0x0($s2)
/* 03C0 */ addiu  $t5, $zero, -0x1
/* 03C4 */ sw     $t5, 0x10($sp)
/* 03C8 */ sw     $zero, 0x14($sp)
/* 03CC */ lw     $t7, 0x0($t6)
/* 03D0 */ lw     $gp, 0x30($sp)
/* 03D4 */ or     $a0, $s1, $zero
/* 03D8 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 03DC */ addiu  $a1, $zero, 0xA7
/* 03E0 */ or     $a2, $zero, $zero
/* 03E4 */ jalr   $t9
/* 03E8 */ addiu  $a3, $zero, 0x1
/* 03EC */ lw     $t0, 0x0($s2)
/* 03F0 */ addiu  $t8, $zero, -0x1
/* 03F4 */ sw     $t8, 0x10($sp)
/* 03F8 */ sw     $zero, 0x14($sp)
/* 03FC */ lw     $t1, 0x0($t0)
/* 0400 */ lw     $gp, 0x30($sp)
/* 0404 */ or     $a0, $s1, $zero
/* 0408 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 040C */ addiu  $a1, $zero, 0xA7
/* 0410 */ or     $a2, $zero, $zero
/* 0414 */ jalr   $t9
/* 0418 */ addiu  $a3, $zero, 0x1
/* 041C */ lw     $gp, 0x30($sp)
.L420:
/* 0420 */ lw     $t3, 0x0($s2)
/* 0424 */ addiu  $t2, $zero, -0x1
/* 0428 */ sw     $t2, 0x10($sp)
/* 042C */ sw     $zero, 0x14($sp)
/* 0430 */ lw     $t4, 0x0($t3)
/* 0434 */ or     $a0, $s1, $zero
/* 0438 */ addiu  $a1, $zero, 0xAA
/* 043C */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 0440 */ or     $a2, $zero, $zero
/* 0444 */ addiu  $a3, $zero, 0x1
/* 0448 */ jalr   $t9
/* 044C */ nop
/* 0450 */ addiu  $s0, $s0, -0x1
/* 0454 */ bnez   $s0, .L420
/* 0458 */ lw     $gp, 0x30($sp)
/* 045C */ lw     $t9, GOT_objFreeObject($gp)
/* 0460 */ or     $a0, $s1, $zero
/* 0464 */ jalr   $t9
/* 0468 */ nop
/* 046C */ lw     $gp, 0x30($sp)
/* 0470 */ lw     $ra, 0x34($sp)
.L474:
/* 0474 */ lw     $s0, 0x24($sp)
/* 0478 */ lw     $s1, 0x28($sp)
/* 047C */ lw     $s2, 0x2C($sp)
/* 0480 */ jr     $ra
/* 0484 */ addiu  $sp, $sp, 0x38

# export 3
glabel DR_FireBall_print
/* 0488 */ sw     $a0, 0x0($sp)
/* 048C */ sw     $a1, 0x4($sp)
/* 0490 */ sw     $a2, 0x8($sp)
/* 0494 */ sw     $a3, 0xC($sp)
/* 0498 */ jr     $ra
/* 049C */ nop

# export 4
glabel DR_FireBall_free
/* 04A0 */ lui    $gp, 0x0
/* 04A4 */ ori    $gp, $gp, 0x0
/* 04A8 */ nop
/* 04AC */ addiu  $sp, $sp, -0x28
/* 04B0 */ sw     $ra, 0x1C($sp)
/* 04B4 */ sw     $gp, 0x18($sp)
/* 04B8 */ sw     $a1, 0x2C($sp)
/* 04BC */ lw     $t7, GOT_gDLL_modgfx($gp)
/* 04C0 */ lw     $t6, 0xB8($a0)
/* 04C4 */ sw     $a0, 0x28($sp)
/* 04C8 */ lw     $t7, 0x0($t7)
/* 04CC */ sw     $t6, 0x24($sp)
/* 04D0 */ lw     $t8, 0x0($t7)
/* 04D4 */ lw     $t9, 0x18($t8)  # gDLL_modgfx[5]
/* 04D8 */ jalr   $t9
/* 04DC */ nop
/* 04E0 */ lw     $gp, 0x18($sp)
/* 04E4 */ lw     $a0, 0x28($sp)
/* 04E8 */ lw     $t0, GOT_gDLL_expgfx($gp)
/* 04EC */ lw     $t0, 0x0($t0)
/* 04F0 */ lw     $t1, 0x0($t0)
/* 04F4 */ lw     $t9, 0x18($t1)  # gDLL_expgfx[5]
/* 04F8 */ jalr   $t9
/* 04FC */ nop
/* 0500 */ lw     $t2, 0x2C($sp)
/* 0504 */ lw     $gp, 0x18($sp)
/* 0508 */ lw     $t3, 0x24($sp)
/* 050C */ bnel   $t2, $zero, .L53C
/* 0510 */ lw     $ra, 0x1C($sp)
/* 0514 */ lw     $a0, 0x4($t3)
/* 0518 */ beql   $a0, $zero, .L53C
/* 051C */ lw     $ra, 0x1C($sp)
/* 0520 */ lw     $t9, GOT_objFreeObject($gp)
/* 0524 */ jalr   $t9
/* 0528 */ nop
/* 052C */ lw     $t4, 0x24($sp)
/* 0530 */ lw     $gp, 0x18($sp)
/* 0534 */ sw     $zero, 0x4($t4)
/* 0538 */ lw     $ra, 0x1C($sp)
.L53C:
/* 053C */ addiu  $sp, $sp, 0x28
/* 0540 */ jr     $ra
/* 0544 */ nop

# export 5
glabel DR_FireBall_getModelFlags
/* 0548 */ sw     $a0, 0x0($sp)
/* 054C */ or     $v0, $zero, $zero
/* 0550 */ jr     $ra
/* 0554 */ nop

# export 6
glabel DR_FireBall_getStateSize
/* 0558 */ sw     $a0, 0x0($sp)
/* 055C */ sw     $a1, 0x4($sp)
/* 0560 */ addiu  $v0, $zero, 0x34
/* 0564 */ jr     $ra
/* 0568 */ nop
/* 056C */ nop

dll_bss
bss_0: .space 0x10
