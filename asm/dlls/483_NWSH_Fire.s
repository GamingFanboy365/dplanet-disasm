# DLL 483 (id 0x8112): NWSH_Fire (objects: NWSH_Fire)
# text 0x470, rodata 0x20, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   NWSH_Fire_ctor
dll_dtor   NWSH_Fire_dtor
dll_export NWSH_Fire_setup  # 0
dll_export NWSH_Fire_control  # 1
dll_export NWSH_Fire_update  # 2
dll_export NWSH_Fire_print  # 3
dll_export NWSH_Fire_free  # 4
dll_export NWSH_Fire_getModelFlags  # 5
dll_export NWSH_Fire_getStateSize  # 6
dll_header_end

dll_got
got_import func_80023914, 0x10
got_import func_80060B20, 0x14
got_import sqrtf, 0x18
got_import gDLL_partfx, 0x1C
got_import dllLoad, 0x20
got_import dllFree, 0x24
got_import D_8008C950, 0x28
got_import gDLL_expgfx, 0x2C
dll_gp_relocs
    .word NWSH_Fire_setup
    .word NWSH_Fire_control
    .word NWSH_Fire_free
dll_data_relocs
dll_got_end

dll_text

glabel NWSH_Fire_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel NWSH_Fire_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel NWSH_Fire_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ sh     $zero, 0x0($a0)
/* 002C */ lb     $t6, 0x18($a1)
/* 0030 */ lw     $v0, 0xB8($a0)
/* 0034 */ lw     $at, GOT_ro($gp)
/* 0038 */ sll    $t7, $t6, 2
/* 003C */ mtc1   $t7, $f4
/* 0040 */ nop
/* 0044 */ cvt.s.w $f6, $f4
/* 0048 */ swc1   $f6, 0x0($v0)
/* 004C */ lb     $t8, 0x19($a1)
/* 0050 */ sh     $t8, 0x4($v0)
/* 0054 */ lh     $t9, 0x1A($a1)
/* 0058 */ sh     $t9, 0x6($v0)
/* 005C */ lh     $t0, 0x1C($a1)
/* 0060 */ sh     $t0, 0x8($v0)
/* 0064 */ lwc1   $f8, %lo(ro_18)($at)
/* 0068 */ swc1   $f8, 0x8($a0)
/* 006C */ lh     $v1, 0x8($v0)
/* 0070 */ lh     $t1, 0x1E($a1)
/* 0074 */ sh     $zero, 0xE($v0)
/* 0078 */ bgtz   $v1, .L88
/* 007C */ sh     $t1, 0xC($v0)
/* 0080 */ jr     $ra
/* 0084 */ sw     $v1, 0xDC($a0)
.L88:
/* 0088 */ sw     $zero, 0xDC($a0)
/* 008C */ jr     $ra
/* 0090 */ nop

# export 1
glabel NWSH_Fire_control
/* 0094 */ lui    $gp, 0x0
/* 0098 */ ori    $gp, $gp, 0x0
/* 009C */ nop
/* 00A0 */ addiu  $sp, $sp, -0x48
/* 00A4 */ sw     $s3, 0x2C($sp)
/* 00A8 */ or     $s3, $a0, $zero
/* 00AC */ sw     $ra, 0x34($sp)
/* 00B0 */ sw     $gp, 0x30($sp)
/* 00B4 */ sw     $s2, 0x28($sp)
/* 00B8 */ sw     $s1, 0x24($sp)
/* 00BC */ sw     $s0, 0x20($sp)
/* 00C0 */ lw     $t9, GOT_func_80023914($gp)
/* 00C4 */ lw     $s1, 0xB8($s3)
/* 00C8 */ jalr   $t9
/* 00CC */ nop
/* 00D0 */ lw     $gp, 0x30($sp)
/* 00D4 */ beqz   $v0, .L3B8
/* 00D8 */ or     $s0, $v0, $zero
/* 00DC */ lw     $t9, GOT_func_80060B20($gp)
/* 00E0 */ lw     $a0, GOT_ro($gp)
/* 00E4 */ lh     $a1, 0x8($s1)
/* 00E8 */ lh     $a2, 0x4($s1)
/* 00EC */ jalr   $t9
/* 00F0 */ addiu  $a0, $a0, %lo(ro_0)
/* 00F4 */ lh     $v1, 0x8($s1)
/* 00F8 */ lw     $gp, 0x30($sp)
/* 00FC */ bgezl  $v1, .L11C
/* 0100 */ lwc1   $f4, 0x18($s3)
/* 0104 */ bgez   $v1, .L394
/* 0108 */ nop
/* 010C */ lw     $t6, 0xDC($s3)
/* 0110 */ bgtz   $t6, .L394
/* 0114 */ nop
/* 0118 */ lwc1   $f4, 0x18($s3)
.L11C:
/* 011C */ lwc1   $f6, 0x18($s0)
/* 0120 */ addiu  $t8, $zero, 0x1
/* 0124 */ sub.s  $f8, $f4, $f6
/* 0128 */ swc1   $f8, 0x38($sp)
/* 012C */ lwc1   $f16, 0x1C($s0)
/* 0130 */ lwc1   $f10, 0x1C($s3)
/* 0134 */ sub.s  $f18, $f10, $f16
/* 0138 */ swc1   $f18, 0x3C($sp)
/* 013C */ lwc1   $f6, 0x20($s0)
/* 0140 */ lwc1   $f4, 0x20($s3)
/* 0144 */ sub.s  $f8, $f4, $f6
/* 0148 */ swc1   $f8, 0x40($sp)
/* 014C */ lh     $t7, 0x8($s1)
/* 0150 */ bnel   $t7, $zero, .L160
/* 0154 */ lwc1   $f0, 0x38($sp)
/* 0158 */ sh     $t8, 0xE($s1)
/* 015C */ lwc1   $f0, 0x38($sp)
.L160:
/* 0160 */ lwc1   $f2, 0x3C($sp)
/* 0164 */ lwc1   $f14, 0x40($sp)
/* 0168 */ mul.s  $f10, $f0, $f0
/* 016C */ lw     $t9, GOT_sqrtf($gp)
/* 0170 */ mul.s  $f16, $f2, $f2
/* 0174 */ add.s  $f18, $f10, $f16
/* 0178 */ mul.s  $f4, $f14, $f14
/* 017C */ jalr   $t9
/* 0180 */ add.s  $f12, $f4, $f18
/* 0184 */ lwc1   $f2, 0x0($s1)
/* 0188 */ lw     $gp, 0x30($sp)
/* 018C */ c.le.s $f0, $f2
/* 0190 */ nop
/* 0194 */ bc1tl  .L1B8
/* 0198 */ lh     $v0, 0x4($s1)
/* 019C */ mtc1   $zero, $f6
/* 01A0 */ nop
/* 01A4 */ c.eq.s $f6, $f2
/* 01A8 */ nop
/* 01AC */ bc1fl  .L388
/* 01B0 */ lh     $t2, 0x8($s1)
/* 01B4 */ lh     $v0, 0x4($s1)
.L1B8:
/* 01B8 */ addiu  $at, $zero, 0x1
/* 01BC */ bnez   $v0, .L26C
/* 01C0 */ nop
/* 01C4 */ lh     $v1, 0x8($s1)
/* 01C8 */ blez   $v1, .L230
/* 01CC */ nop
/* 01D0 */ blez   $v1, .L384
/* 01D4 */ or     $s0, $zero, $zero
.L1D8:
/* 01D8 */ lw     $t0, GOT_gDLL_partfx($gp)
/* 01DC */ lh     $a1, 0x6($s1)
/* 01E0 */ addiu  $t9, $zero, -0x1
/* 01E4 */ lw     $t0, 0x0($t0)
/* 01E8 */ sw     $t9, 0x10($sp)
/* 01EC */ sw     $zero, 0x14($sp)
/* 01F0 */ lw     $t1, 0x0($t0)
/* 01F4 */ or     $a0, $s3, $zero
/* 01F8 */ or     $a2, $zero, $zero
/* 01FC */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 0200 */ or     $a3, $zero, $zero
/* 0204 */ jalr   $t9
/* 0208 */ nop
/* 020C */ lh     $t4, 0x8($s1)
/* 0210 */ addiu  $s0, $s0, 0x1
/* 0214 */ sll    $t2, $s0, 16
/* 0218 */ sra    $s0, $t2, 16
/* 021C */ slt    $at, $s0, $t4
/* 0220 */ bnez   $at, .L1D8
/* 0224 */ lw     $gp, 0x30($sp)
/* 0228 */ b      .L388
/* 022C */ lh     $t2, 0x8($s1)
.L230:
/* 0230 */ lw     $t6, GOT_gDLL_partfx($gp)
/* 0234 */ lh     $a1, 0x6($s1)
/* 0238 */ addiu  $t5, $zero, -0x1
/* 023C */ lw     $t6, 0x0($t6)
/* 0240 */ sw     $t5, 0x10($sp)
/* 0244 */ sw     $zero, 0x14($sp)
/* 0248 */ lw     $t7, 0x0($t6)
/* 024C */ or     $a0, $s3, $zero
/* 0250 */ or     $a2, $zero, $zero
/* 0254 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 0258 */ or     $a3, $zero, $zero
/* 025C */ jalr   $t9
/* 0260 */ nop
/* 0264 */ b      .L384
/* 0268 */ lw     $gp, 0x30($sp)
.L26C:
/* 026C */ bnel   $v0, $at, .L388
/* 0270 */ lh     $t2, 0x8($s1)
/* 0274 */ lw     $a1, GOT_data($gp)
/* 0278 */ lw     $at, GOT_data($gp)
/* 027C */ lh     $a1, %lo(data_4)($a1)
/* 0280 */ addiu  $a1, $a1, 0x1
/* 0284 */ sll    $t8, $a1, 16
/* 0288 */ sra    $t0, $t8, 16
/* 028C */ sh     $t0, %lo(data_4)($at)
/* 0290 */ slti   $at, $t0, 0x4
/* 0294 */ bnel   $at, $zero, .L2A8
/* 0298 */ lh     $a0, 0x6($s1)
/* 029C */ lw     $at, GOT_data($gp)
/* 02A0 */ sh     $zero, %lo(data_4)($at)
/* 02A4 */ lh     $a0, 0x6($s1)
.L2A8:
/* 02A8 */ lw     $t9, GOT_dllLoad($gp)
/* 02AC */ addiu  $a1, $zero, 0x1
/* 02B0 */ addiu  $a0, $a0, 0x1000
/* 02B4 */ andi   $t1, $a0, 0xFFFF
/* 02B8 */ jalr   $t9
/* 02BC */ or     $a0, $t1, $zero
/* 02C0 */ lh     $v1, 0x8($s1)
/* 02C4 */ lw     $gp, 0x30($sp)
/* 02C8 */ or     $s2, $v0, $zero
/* 02CC */ blez   $v1, .L32C
/* 02D0 */ addiu  $t0, $zero, -0x1
/* 02D4 */ blez   $v1, .L370
/* 02D8 */ or     $s0, $zero, $zero
.L2DC:
/* 02DC */ addiu  $t2, $zero, -0x1
/* 02E0 */ sw     $t2, 0x10($sp)
/* 02E4 */ sw     $zero, 0x14($sp)
/* 02E8 */ lw     $t3, 0x0($s2)
/* 02EC */ lw     $a1, GOT_data($gp)
/* 02F0 */ or     $a0, $s3, $zero
/* 02F4 */ lw     $t9, 0x4($t3)
/* 02F8 */ or     $a2, $zero, $zero
/* 02FC */ addiu  $a3, $zero, 0x1
/* 0300 */ jalr   $t9
/* 0304 */ lh     $a1, %lo(data_4)($a1)
/* 0308 */ lh     $t6, 0x8($s1)
/* 030C */ addiu  $s0, $s0, 0x1
/* 0310 */ sll    $t4, $s0, 16
/* 0314 */ sra    $s0, $t4, 16
/* 0318 */ slt    $at, $s0, $t6
/* 031C */ bnez   $at, .L2DC
/* 0320 */ lw     $gp, 0x30($sp)
/* 0324 */ b      .L370
/* 0328 */ nop
.L32C:
/* 032C */ lw     $v0, GOT_data($gp)
/* 0330 */ lw     $a1, GOT_data($gp)
/* 0334 */ sw     $t0, 0x10($sp)
/* 0338 */ addiu  $v0, $v0, %lo(data_0)
/* 033C */ lh     $t7, 0x0($v0)
/* 0340 */ lh     $a1, %lo(data_4)($a1)
/* 0344 */ sw     $zero, 0x14($sp)
/* 0348 */ addiu  $t8, $t7, 0x1
/* 034C */ sh     $t8, 0x0($v0)
/* 0350 */ lw     $t1, 0x0($s2)
/* 0354 */ or     $a0, $s3, $zero
/* 0358 */ or     $a2, $zero, $zero
/* 035C */ lw     $t9, 0x4($t1)
/* 0360 */ addiu  $a3, $zero, 0x1
/* 0364 */ jalr   $t9
/* 0368 */ nop
/* 036C */ lw     $gp, 0x30($sp)
.L370:
/* 0370 */ lw     $t9, GOT_dllFree($gp)
/* 0374 */ or     $a0, $s2, $zero
/* 0378 */ jalr   $t9
/* 037C */ nop
/* 0380 */ lw     $gp, 0x30($sp)
.L384:
/* 0384 */ lh     $t2, 0x8($s1)
.L388:
/* 0388 */ negu   $t3, $t2
/* 038C */ b      .L3B8
/* 0390 */ sw     $t3, 0xDC($s3)
.L394:
/* 0394 */ bgezl  $v1, .L3BC
/* 0398 */ lw     $ra, 0x34($sp)
/* 039C */ lw     $v0, 0xDC($s3)
/* 03A0 */ blezl  $v0, .L3BC
/* 03A4 */ lw     $ra, 0x34($sp)
/* 03A8 */ lw     $t4, GOT_D_8008C950($gp)
/* 03AC */ lbu    $t4, 0x0($t4)
/* 03B0 */ subu   $t5, $v0, $t4
/* 03B4 */ sw     $t5, 0xDC($s3)
.L3B8:
/* 03B8 */ lw     $ra, 0x34($sp)
.L3BC:
/* 03BC */ lw     $s0, 0x20($sp)
/* 03C0 */ lw     $s1, 0x24($sp)
/* 03C4 */ lw     $s2, 0x28($sp)
/* 03C8 */ lw     $s3, 0x2C($sp)
/* 03CC */ jr     $ra
/* 03D0 */ addiu  $sp, $sp, 0x48

# export 2
glabel NWSH_Fire_update
/* 03D4 */ sw     $a0, 0x0($sp)
/* 03D8 */ jr     $ra
/* 03DC */ nop

# export 3
glabel NWSH_Fire_print
/* 03E0 */ sw     $a0, 0x0($sp)
/* 03E4 */ sw     $a1, 0x4($sp)
/* 03E8 */ sw     $a2, 0x8($sp)
/* 03EC */ sw     $a3, 0xC($sp)
/* 03F0 */ jr     $ra
/* 03F4 */ nop

# export 4
glabel NWSH_Fire_free
/* 03F8 */ lui    $gp, 0x0
/* 03FC */ ori    $gp, $gp, 0x0
/* 0400 */ nop
/* 0404 */ addiu  $sp, $sp, -0x20
/* 0408 */ sw     $ra, 0x1C($sp)
/* 040C */ sw     $gp, 0x18($sp)
/* 0410 */ sw     $a1, 0x24($sp)
/* 0414 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 0418 */ lw     $t6, 0x0($t6)
/* 041C */ lw     $t7, 0x0($t6)
/* 0420 */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 0424 */ jalr   $t9
/* 0428 */ nop
/* 042C */ lw     $gp, 0x18($sp)
/* 0430 */ lw     $ra, 0x1C($sp)
/* 0434 */ addiu  $sp, $sp, 0x20
/* 0438 */ jr     $ra
/* 043C */ nop

# export 5
glabel NWSH_Fire_getModelFlags
/* 0440 */ sw     $a0, 0x0($sp)
/* 0444 */ or     $v0, $zero, $zero
/* 0448 */ jr     $ra
/* 044C */ nop

# export 6
glabel NWSH_Fire_getStateSize
/* 0450 */ sw     $a0, 0x0($sp)
/* 0454 */ sw     $a1, 0x4($sp)
/* 0458 */ addiu  $v0, $zero, 0x10
/* 045C */ jr     $ra
/* 0460 */ nop
/* 0464 */ nop
/* 0468 */ nop
/* 046C */ nop

dll_rodata
ro_0:
    .asciz "fx->rate %d class %d\n"
    .balign 4
ro_18:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
