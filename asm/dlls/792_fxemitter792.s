# DLL 792 (id 0x8247): fxemitter792 (invisible, effect DLL 0x104E and particles 0x545-0x547 every frame; no object definition uses this DLL)
# text 0x370, rodata 0x0, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   fxemitter792_ctor
dll_dtor   fxemitter792_dtor
dll_export fxemitter792_setup  # 0
dll_export fxemitter792_control  # 1
dll_export fxemitter792_update  # 2
dll_export fxemitter792_print  # 3
dll_export fxemitter792_free  # 4
dll_export fxemitter792_getModelFlags  # 5
dll_export fxemitter792_getStateSize  # 6
dll_header_end

dll_got
got_import dllLoad, 0x10
got_import gDLL_partfx, 0x14
got_import mathRnd, 0x18
got_import gDLL_expgfx, 0x1C
got_import gDLL_modgfx, 0x20
got_import dllFree, 0x24
dll_gp_relocs
    .word fxemitter792_setup
    .word fxemitter792_control
    .word fxemitter792_free
dll_data_relocs
dll_got_end

dll_text

glabel fxemitter792_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel fxemitter792_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel fxemitter792_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x1C($sp)
/* 002C */ sw     $a2, 0x30($sp)
/* 0030 */ or     $a2, $a1, $zero
/* 0034 */ or     $s0, $a0, $zero
/* 0038 */ sw     $ra, 0x24($sp)
/* 003C */ sw     $gp, 0x20($sp)
/* 0040 */ sw     $a1, 0x2C($sp)
/* 0044 */ lw     $v0, 0xB8($s0)
/* 0048 */ lh     $t6, 0x1E($a2)
/* 004C */ addiu  $a0, $zero, 0x104E
/* 0050 */ addiu  $a1, $zero, 0x1
/* 0054 */ sh     $t6, 0x0($v0)
/* 0058 */ lhu    $t7, 0xB0($s0)
/* 005C */ ori    $t8, $t7, 0x2000
/* 0060 */ sh     $t8, 0xB0($s0)
/* 0064 */ lw     $t9, GOT_dllLoad($gp)
/* 0068 */ jalr   $t9
/* 006C */ nop
/* 0070 */ lw     $gp, 0x20($sp)
/* 0074 */ addiu  $t9, $zero, -0x1
/* 0078 */ sw     $t9, 0x10($sp)
/* 007C */ lw     $t0, GOT_gDLL_partfx($gp)
/* 0080 */ lw     $at, GOT_data($gp)
/* 0084 */ sw     $zero, 0x14($sp)
/* 0088 */ lw     $t0, 0x0($t0)
/* 008C */ sw     $v0, %lo(data_0)($at)
/* 0090 */ or     $a0, $s0, $zero
/* 0094 */ lw     $t1, 0x0($t0)
/* 0098 */ addiu  $a1, $zero, 0x545
/* 009C */ or     $a2, $zero, $zero
/* 00A0 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 00A4 */ addiu  $a3, $zero, 0x802
/* 00A8 */ jalr   $t9
/* 00AC */ nop
/* 00B0 */ lw     $gp, 0x20($sp)
/* 00B4 */ addiu  $t2, $zero, -0x1
/* 00B8 */ sw     $t2, 0x10($sp)
/* 00BC */ lw     $t3, GOT_gDLL_partfx($gp)
/* 00C0 */ sw     $zero, 0x14($sp)
/* 00C4 */ or     $a0, $s0, $zero
/* 00C8 */ lw     $t3, 0x0($t3)
/* 00CC */ addiu  $a1, $zero, 0x545
/* 00D0 */ or     $a2, $zero, $zero
/* 00D4 */ lw     $t4, 0x0($t3)
/* 00D8 */ addiu  $a3, $zero, 0x802
/* 00DC */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 00E0 */ jalr   $t9
/* 00E4 */ nop
/* 00E8 */ lw     $gp, 0x20($sp)
/* 00EC */ addiu  $t5, $zero, -0x1
/* 00F0 */ sw     $t5, 0x10($sp)
/* 00F4 */ lw     $t6, GOT_gDLL_partfx($gp)
/* 00F8 */ sw     $zero, 0x14($sp)
/* 00FC */ or     $a0, $s0, $zero
/* 0100 */ lw     $t6, 0x0($t6)
/* 0104 */ addiu  $a1, $zero, 0x545
/* 0108 */ or     $a2, $zero, $zero
/* 010C */ lw     $t7, 0x0($t6)
/* 0110 */ addiu  $a3, $zero, 0x802
/* 0114 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 0118 */ jalr   $t9
/* 011C */ nop
/* 0120 */ lw     $gp, 0x20($sp)
/* 0124 */ addiu  $t8, $zero, -0x1
/* 0128 */ sw     $t8, 0x10($sp)
/* 012C */ lw     $t0, GOT_gDLL_partfx($gp)
/* 0130 */ sw     $zero, 0x14($sp)
/* 0134 */ or     $a0, $s0, $zero
/* 0138 */ lw     $t0, 0x0($t0)
/* 013C */ addiu  $a1, $zero, 0x546
/* 0140 */ or     $a2, $zero, $zero
/* 0144 */ lw     $t1, 0x0($t0)
/* 0148 */ addiu  $a3, $zero, 0x802
/* 014C */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lw     $gp, 0x20($sp)
/* 015C */ lw     $ra, 0x24($sp)
/* 0160 */ lw     $s0, 0x1C($sp)
/* 0164 */ addiu  $sp, $sp, 0x28
/* 0168 */ jr     $ra
/* 016C */ nop

# export 1
glabel fxemitter792_control
/* 0170 */ lui    $gp, 0x0
/* 0174 */ ori    $gp, $gp, 0x0
/* 0178 */ nop
/* 017C */ addiu  $sp, $sp, -0x28
/* 0180 */ sw     $ra, 0x24($sp)
/* 0184 */ sw     $gp, 0x20($sp)
/* 0188 */ sw     $a0, 0x28($sp)
/* 018C */ lw     $t9, GOT_mathRnd($gp)
/* 0190 */ or     $a0, $zero, $zero
/* 0194 */ addiu  $a1, $zero, 0x2
/* 0198 */ jalr   $t9
/* 019C */ nop
/* 01A0 */ bnez   $v0, .L1E0
/* 01A4 */ lw     $gp, 0x20($sp)
/* 01A8 */ lw     $t7, GOT_data($gp)
/* 01AC */ addiu  $t6, $zero, -0x1
/* 01B0 */ sw     $t6, 0x10($sp)
/* 01B4 */ lw     $t7, %lo(data_0)($t7)
/* 01B8 */ sw     $zero, 0x14($sp)
/* 01BC */ lw     $a0, 0x28($sp)
/* 01C0 */ lw     $t8, 0x0($t7)
/* 01C4 */ addiu  $a1, $zero, 0x1
/* 01C8 */ or     $a2, $zero, $zero
/* 01CC */ lw     $t9, 0x4($t8)
/* 01D0 */ addiu  $a3, $zero, 0x4
/* 01D4 */ jalr   $t9
/* 01D8 */ nop
/* 01DC */ lw     $gp, 0x20($sp)
.L1E0:
/* 01E0 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 01E4 */ addiu  $t0, $zero, -0x1
/* 01E8 */ sw     $t0, 0x10($sp)
/* 01EC */ lw     $t1, 0x0($t1)
/* 01F0 */ sw     $zero, 0x14($sp)
/* 01F4 */ lw     $a0, 0x28($sp)
/* 01F8 */ lw     $t2, 0x0($t1)
/* 01FC */ addiu  $a1, $zero, 0x547
/* 0200 */ or     $a2, $zero, $zero
/* 0204 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0208 */ addiu  $a3, $zero, 0x4
/* 020C */ jalr   $t9
/* 0210 */ nop
/* 0214 */ lw     $gp, 0x20($sp)
/* 0218 */ addiu  $t3, $zero, -0x1
/* 021C */ sw     $t3, 0x10($sp)
/* 0220 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 0224 */ sw     $zero, 0x14($sp)
/* 0228 */ lw     $a0, 0x28($sp)
/* 022C */ lw     $t4, 0x0($t4)
/* 0230 */ addiu  $a1, $zero, 0x547
/* 0234 */ or     $a2, $zero, $zero
/* 0238 */ lw     $t5, 0x0($t4)
/* 023C */ addiu  $a3, $zero, 0x4
/* 0240 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 0244 */ jalr   $t9
/* 0248 */ nop
/* 024C */ lw     $gp, 0x20($sp)
/* 0250 */ addiu  $t6, $zero, -0x1
/* 0254 */ sw     $t6, 0x10($sp)
/* 0258 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 025C */ sw     $zero, 0x14($sp)
/* 0260 */ lw     $a0, 0x28($sp)
/* 0264 */ lw     $t7, 0x0($t7)
/* 0268 */ addiu  $a1, $zero, 0x547
/* 026C */ or     $a2, $zero, $zero
/* 0270 */ lw     $t8, 0x0($t7)
/* 0274 */ addiu  $a3, $zero, 0x4
/* 0278 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 027C */ jalr   $t9
/* 0280 */ nop
/* 0284 */ lw     $gp, 0x20($sp)
/* 0288 */ lw     $ra, 0x24($sp)
/* 028C */ addiu  $sp, $sp, 0x28
/* 0290 */ jr     $ra
/* 0294 */ nop

# export 2
glabel fxemitter792_update
/* 0298 */ sw     $a0, 0x0($sp)
/* 029C */ jr     $ra
/* 02A0 */ nop

# export 3
glabel fxemitter792_print
/* 02A4 */ sw     $a0, 0x0($sp)
/* 02A8 */ sw     $a1, 0x4($sp)
/* 02AC */ sw     $a2, 0x8($sp)
/* 02B0 */ sw     $a3, 0xC($sp)
/* 02B4 */ jr     $ra
/* 02B8 */ nop

# export 4
glabel fxemitter792_free
/* 02BC */ lui    $gp, 0x0
/* 02C0 */ ori    $gp, $gp, 0x0
/* 02C4 */ nop
/* 02C8 */ addiu  $sp, $sp, -0x20
/* 02CC */ sw     $ra, 0x1C($sp)
/* 02D0 */ sw     $gp, 0x18($sp)
/* 02D4 */ sw     $a0, 0x20($sp)
/* 02D8 */ sw     $a1, 0x24($sp)
/* 02DC */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 02E0 */ lw     $a0, 0x20($sp)
/* 02E4 */ lw     $t6, 0x0($t6)
/* 02E8 */ lw     $t7, 0x0($t6)
/* 02EC */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 02F0 */ jalr   $t9
/* 02F4 */ nop
/* 02F8 */ lw     $gp, 0x18($sp)
/* 02FC */ lw     $a0, 0x20($sp)
/* 0300 */ lw     $t8, GOT_gDLL_modgfx($gp)
/* 0304 */ lw     $t8, 0x0($t8)
/* 0308 */ lw     $t0, 0x0($t8)
/* 030C */ lw     $t9, 0x14($t0)  # gDLL_modgfx[4]
/* 0310 */ jalr   $t9
/* 0314 */ nop
/* 0318 */ lw     $gp, 0x18($sp)
/* 031C */ lw     $t9, GOT_dllFree($gp)
/* 0320 */ lw     $a0, GOT_data($gp)
/* 0324 */ jalr   $t9
/* 0328 */ lw     $a0, %lo(data_0)($a0)
/* 032C */ lw     $gp, 0x18($sp)
/* 0330 */ lw     $ra, 0x1C($sp)
/* 0334 */ addiu  $sp, $sp, 0x20
/* 0338 */ jr     $ra
/* 033C */ nop

# export 5
glabel fxemitter792_getModelFlags
/* 0340 */ sw     $a0, 0x0($sp)
/* 0344 */ or     $v0, $zero, $zero
/* 0348 */ jr     $ra
/* 034C */ nop

# export 6
glabel fxemitter792_getStateSize
/* 0350 */ sw     $a0, 0x0($sp)
/* 0354 */ sw     $a1, 0x4($sp)
/* 0358 */ addiu  $v0, $zero, 0x2
/* 035C */ jr     $ra
/* 0360 */ nop
/* 0364 */ nop
/* 0368 */ nop
/* 036C */ nop

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
