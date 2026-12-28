# DLL 605 (id 0x818C): WL_Worm (objects: WL_Worm)
# text 0x420, rodata 0x10, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   WL_Worm_ctor
dll_dtor   WL_Worm_dtor
dll_export WL_Worm_setup  # 0
dll_export WL_Worm_control  # 1
dll_export WL_Worm_update  # 2
dll_export WL_Worm_print  # 3
dll_export WL_Worm_free  # 4
dll_export WL_Worm_getModelFlags  # 5
dll_export WL_Worm_getStateSize  # 6
dll_header_end

dll_got
got_import objGetPlayer, 0x10
got_import vec3fDistanceXZ, 0x14
got_import D_8008C958, 0x18
got_import gDLL_partfx, 0x1C
got_import D_8008C950, 0x20
got_import gDLL_expgfx, 0x24
dll_gp_relocs
    .word WL_Worm_control
    .word WL_Worm_free
dll_data_relocs
dll_got_end

dll_text

glabel WL_Worm_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WL_Worm_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WL_Worm_setup
/* 0018 */ sw     $a2, 0x8($sp)
/* 001C */ sh     $zero, 0x0($a0)
/* 0020 */ lb     $t6, 0x18($a1)
/* 0024 */ lw     $v0, 0xB8($a0)
/* 0028 */ sll    $t7, $t6, 2
/* 002C */ mtc1   $t7, $f4
/* 0030 */ nop
/* 0034 */ cvt.s.w $f6, $f4
/* 0038 */ swc1   $f6, 0x0($v0)
/* 003C */ lh     $t8, 0x1A($a1)
/* 0040 */ sh     $t8, 0x4($v0)
/* 0044 */ lh     $t9, 0x1C($a1)
/* 0048 */ sh     $zero, 0xC($v0)
/* 004C */ sh     $t9, 0x8($v0)
/* 0050 */ lh     $v1, 0x8($v0)
/* 0054 */ bgtzl  $v1, .L68
/* 0058 */ sw     $zero, 0xDC($a0)
/* 005C */ b      .L68
/* 0060 */ sw     $v1, 0xDC($a0)
/* 0064 */ sw     $zero, 0xDC($a0)
.L68:
/* 0068 */ lwc1   $f8, 0xC($a0)
/* 006C */ swc1   $f8, 0x10($v0)
/* 0070 */ lwc1   $f10, 0x10($a0)
/* 0074 */ swc1   $f10, 0x14($v0)
/* 0078 */ lwc1   $f16, 0x14($a0)
/* 007C */ swc1   $f16, 0x18($v0)
/* 0080 */ jr     $ra
/* 0084 */ nop

# export 1
glabel WL_Worm_control
/* 0088 */ lui    $gp, 0x0
/* 008C */ ori    $gp, $gp, 0x0
/* 0090 */ nop
/* 0094 */ addiu  $sp, $sp, -0x60
/* 0098 */ sw     $s3, 0x2C($sp)
/* 009C */ or     $s3, $a0, $zero
/* 00A0 */ sw     $ra, 0x34($sp)
/* 00A4 */ sw     $gp, 0x30($sp)
/* 00A8 */ sw     $s2, 0x28($sp)
/* 00AC */ sw     $s1, 0x24($sp)
/* 00B0 */ sw     $s0, 0x20($sp)
/* 00B4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 00B8 */ lw     $s2, 0xB8($s3)
/* 00BC */ jalr   $t9
/* 00C0 */ nop
/* 00C4 */ lw     $gp, 0x30($sp)
/* 00C8 */ beqz   $v0, .L36C
/* 00CC */ or     $s0, $v0, $zero
/* 00D0 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 00D4 */ lw     $a1, 0x4C($s3)
/* 00D8 */ addiu  $a0, $v0, 0x18
/* 00DC */ jalr   $t9
/* 00E0 */ addiu  $a1, $a1, 0x8
/* 00E4 */ lui    $at, 0x43DC
/* 00E8 */ mtc1   $at, $f4
/* 00EC */ lw     $gp, 0x30($sp)
/* 00F0 */ c.lt.s $f4, $f0
/* 00F4 */ nop
/* 00F8 */ bc1fl  .L120
/* 00FC */ lwc1   $f16, 0x18($s0)
/* 0100 */ lwc1   $f6, 0x10($s2)
/* 0104 */ swc1   $f6, 0xC($s3)
/* 0108 */ lwc1   $f8, 0x14($s2)
/* 010C */ swc1   $f8, 0x10($s3)
/* 0110 */ lwc1   $f10, 0x18($s2)
/* 0114 */ b      .L36C
/* 0118 */ swc1   $f10, 0x14($s3)
/* 011C */ lwc1   $f16, 0x18($s0)
.L120:
/* 0120 */ lwc1   $f18, 0xC($s3)
/* 0124 */ mtc1   $zero, $f0
/* 0128 */ sub.s  $f4, $f16, $f18
/* 012C */ swc1   $f4, 0x48($sp)
/* 0130 */ lwc1   $f8, 0x10($s3)
/* 0134 */ lwc1   $f6, 0x1C($s0)
/* 0138 */ sub.s  $f10, $f6, $f8
/* 013C */ lwc1   $f6, 0x48($sp)
/* 0140 */ swc1   $f10, 0x4C($sp)
/* 0144 */ lwc1   $f18, 0x14($s3)
/* 0148 */ lwc1   $f16, 0x20($s0)
/* 014C */ c.lt.s $f0, $f6
/* 0150 */ sub.s  $f4, $f16, $f18
/* 0154 */ bc1t   .L16C
/* 0158 */ swc1   $f4, 0x50($sp)
/* 015C */ c.lt.s $f6, $f0
/* 0160 */ nop
/* 0164 */ bc1fl  .L19C
/* 0168 */ lwc1   $f12, 0x4C($sp)
.L16C:
/* 016C */ lw     $at, GOT_ro($gp)
/* 0170 */ lwc1   $f8, 0x48($sp)
/* 0174 */ lw     $v0, GOT_D_8008C958($gp)
/* 0178 */ lwc1   $f2, %lo(ro_0)($at)
/* 017C */ lwc1   $f4, 0xC($s3)
/* 0180 */ lwc1   $f16, 0x0($v0)
/* 0184 */ mul.s  $f10, $f8, $f2
/* 0188 */ nop
/* 018C */ mul.s  $f18, $f10, $f16
/* 0190 */ add.s  $f6, $f4, $f18
/* 0194 */ swc1   $f6, 0xC($s3)
/* 0198 */ lwc1   $f12, 0x4C($sp)
.L19C:
/* 019C */ lw     $at, GOT_ro($gp)
/* 01A0 */ lw     $v0, GOT_D_8008C958($gp)
/* 01A4 */ c.lt.s $f0, $f12
/* 01A8 */ lwc1   $f8, 0x4C($sp)
/* 01AC */ lwc1   $f2, %lo(ro_4)($at)
/* 01B0 */ bc1t   .L1C8
/* 01B4 */ nop
/* 01B8 */ c.lt.s $f12, $f0
/* 01BC */ nop
/* 01C0 */ bc1fl  .L1E4
/* 01C4 */ lwc1   $f12, 0x50($sp)
.L1C8:
/* 01C8 */ mul.s  $f10, $f8, $f2
/* 01CC */ lwc1   $f16, 0x0($v0)
/* 01D0 */ lwc1   $f18, 0x10($s3)
/* 01D4 */ mul.s  $f4, $f10, $f16
/* 01D8 */ add.s  $f6, $f18, $f4
/* 01DC */ swc1   $f6, 0x10($s3)
/* 01E0 */ lwc1   $f12, 0x50($sp)
.L1E4:
/* 01E4 */ lwc1   $f8, 0x50($sp)
/* 01E8 */ c.lt.s $f0, $f12
/* 01EC */ nop
/* 01F0 */ bc1t   .L208
/* 01F4 */ nop
/* 01F8 */ c.lt.s $f12, $f0
/* 01FC */ nop
/* 0200 */ bc1fl  .L224
/* 0204 */ lwc1   $f8, 0x48($sp)
.L208:
/* 0208 */ mul.s  $f10, $f8, $f2
/* 020C */ lwc1   $f16, 0x0($v0)
/* 0210 */ lwc1   $f4, 0x14($s3)
/* 0214 */ mul.s  $f18, $f10, $f16
/* 0218 */ add.s  $f6, $f4, $f18
/* 021C */ swc1   $f6, 0x14($s3)
/* 0220 */ lwc1   $f8, 0x48($sp)
.L224:
/* 0224 */ lwc1   $f0, 0x0($v0)
/* 0228 */ lwc1   $f4, 0x4C($sp)
/* 022C */ mul.s  $f10, $f8, $f2
/* 0230 */ lwc1   $f8, 0x50($sp)
/* 0234 */ mul.s  $f16, $f10, $f0
/* 0238 */ nop
/* 023C */ mul.s  $f18, $f4, $f2
/* 0240 */ swc1   $f16, 0x3C($sp)
/* 0244 */ mul.s  $f6, $f18, $f0
/* 0248 */ nop
/* 024C */ mul.s  $f10, $f8, $f2
/* 0250 */ swc1   $f6, 0x40($sp)
/* 0254 */ mul.s  $f16, $f10, $f0
/* 0258 */ swc1   $f16, 0x44($sp)
/* 025C */ lh     $v1, 0x8($s2)
/* 0260 */ bgez   $v1, .L27C
/* 0264 */ nop
/* 0268 */ bgez   $v1, .L348
/* 026C */ nop
/* 0270 */ lw     $t6, 0xDC($s3)
/* 0274 */ bgtz   $t6, .L348
/* 0278 */ nop
.L27C:
/* 027C */ bnez   $v1, .L288
/* 0280 */ addiu  $t7, $zero, 0x1
/* 0284 */ sh     $t7, 0xC($s2)
.L288:
/* 0288 */ lh     $t8, 0x0($s3)
/* 028C */ addiu  $t9, $t8, 0x12C
/* 0290 */ sh     $t9, 0x0($s3)
/* 0294 */ lh     $v1, 0x8($s2)
/* 0298 */ blez   $v1, .L300
/* 029C */ nop
/* 02A0 */ blez   $v1, .L33C
/* 02A4 */ or     $s0, $zero, $zero
/* 02A8 */ lw     $s1, GOT_gDLL_partfx($gp)
.L2AC:
/* 02AC */ lw     $t1, 0x0($s1)
/* 02B0 */ lh     $a1, 0x4($s2)
/* 02B4 */ addiu  $t0, $zero, -0x1
/* 02B8 */ sw     $t0, 0x10($sp)
/* 02BC */ sw     $zero, 0x14($sp)
/* 02C0 */ lw     $t2, 0x0($t1)
/* 02C4 */ or     $a0, $s3, $zero
/* 02C8 */ or     $a2, $zero, $zero
/* 02CC */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 02D0 */ addiu  $a3, $zero, 0x4
/* 02D4 */ jalr   $t9
/* 02D8 */ nop
/* 02DC */ lh     $v1, 0x8($s2)
/* 02E0 */ addiu  $s0, $s0, 0x1
/* 02E4 */ sll    $t3, $s0, 16
/* 02E8 */ sra    $s0, $t3, 16
/* 02EC */ slt    $at, $s0, $v1
/* 02F0 */ bnez   $at, .L2AC
/* 02F4 */ lw     $gp, 0x30($sp)
/* 02F8 */ b      .L340
/* 02FC */ negu   $t8, $v1
.L300:
/* 0300 */ lw     $s1, GOT_gDLL_partfx($gp)
/* 0304 */ lh     $a1, 0x4($s2)
/* 0308 */ addiu  $t5, $zero, -0x1
/* 030C */ lw     $t6, 0x0($s1)
/* 0310 */ sw     $t5, 0x10($sp)
/* 0314 */ sw     $zero, 0x14($sp)
/* 0318 */ lw     $t7, 0x0($t6)
/* 031C */ or     $a0, $s3, $zero
/* 0320 */ or     $a2, $zero, $zero
/* 0324 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 0328 */ addiu  $a3, $zero, 0x4
/* 032C */ jalr   $t9
/* 0330 */ nop
/* 0334 */ lw     $gp, 0x30($sp)
/* 0338 */ lh     $v1, 0x8($s2)
.L33C:
/* 033C */ negu   $t8, $v1
.L340:
/* 0340 */ b      .L36C
/* 0344 */ sw     $t8, 0xDC($s3)
.L348:
/* 0348 */ bgezl  $v1, .L370
/* 034C */ lw     $ra, 0x34($sp)
/* 0350 */ lw     $v0, 0xDC($s3)
/* 0354 */ blezl  $v0, .L370
/* 0358 */ lw     $ra, 0x34($sp)
/* 035C */ lw     $t0, GOT_D_8008C950($gp)
/* 0360 */ lbu    $t0, 0x0($t0)
/* 0364 */ subu   $t1, $v0, $t0
/* 0368 */ sw     $t1, 0xDC($s3)
.L36C:
/* 036C */ lw     $ra, 0x34($sp)
.L370:
/* 0370 */ lw     $s0, 0x20($sp)
/* 0374 */ lw     $s1, 0x24($sp)
/* 0378 */ lw     $s2, 0x28($sp)
/* 037C */ lw     $s3, 0x2C($sp)
/* 0380 */ jr     $ra
/* 0384 */ addiu  $sp, $sp, 0x60

# export 2
glabel WL_Worm_update
/* 0388 */ sw     $a0, 0x0($sp)
/* 038C */ jr     $ra
/* 0390 */ nop

# export 3
glabel WL_Worm_print
/* 0394 */ sw     $a0, 0x0($sp)
/* 0398 */ sw     $a1, 0x4($sp)
/* 039C */ sw     $a2, 0x8($sp)
/* 03A0 */ sw     $a3, 0xC($sp)
/* 03A4 */ jr     $ra
/* 03A8 */ nop

# export 4
glabel WL_Worm_free
/* 03AC */ lui    $gp, 0x0
/* 03B0 */ ori    $gp, $gp, 0x0
/* 03B4 */ nop
/* 03B8 */ addiu  $sp, $sp, -0x20
/* 03BC */ sw     $ra, 0x1C($sp)
/* 03C0 */ sw     $gp, 0x18($sp)
/* 03C4 */ sw     $a1, 0x24($sp)
/* 03C8 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 03CC */ lw     $t6, 0x0($t6)
/* 03D0 */ lw     $t7, 0x0($t6)
/* 03D4 */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 03D8 */ jalr   $t9
/* 03DC */ nop
/* 03E0 */ lw     $gp, 0x18($sp)
/* 03E4 */ lw     $ra, 0x1C($sp)
/* 03E8 */ addiu  $sp, $sp, 0x20
/* 03EC */ jr     $ra
/* 03F0 */ nop

# export 5
glabel WL_Worm_getModelFlags
/* 03F4 */ sw     $a0, 0x0($sp)
/* 03F8 */ or     $v0, $zero, $zero
/* 03FC */ jr     $ra
/* 0400 */ nop

# export 6
glabel WL_Worm_getStateSize
/* 0404 */ sw     $a0, 0x0($sp)
/* 0408 */ sw     $a1, 0x4($sp)
/* 040C */ addiu  $v0, $zero, 0x1C
/* 0410 */ jr     $ra
/* 0414 */ nop
/* 0418 */ nop
/* 041C */ nop

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
ro_4:
    .word 0x3C23D70A  # 0.01f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
