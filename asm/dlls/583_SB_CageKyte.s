# DLL 583 (id 0x8176): SB_CageKyte (objects: SB_CageKyte)
# text 0x3D0, rodata 0x0, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   SB_CageKyte_ctor
dll_dtor   SB_CageKyte_dtor
dll_export SB_CageKyte_setup  # 0
dll_export SB_CageKyte_control  # 1
dll_export SB_CageKyte_update  # 2
dll_export SB_CageKyte_print  # 3
dll_export SB_CageKyte_free  # 4
dll_export SB_CageKyte_getModelFlags  # 5
dll_export SB_CageKyte_getStateSize  # 6
dll_header_end

dll_got
got_import D_8008C950, 0x10
got_import objGetPlayer, 0x14
got_import vec3fDistance, 0x18
got_import mathRnd, 0x1C
got_import gDLL_amsfx, 0x20
got_import bitTableGet, 0x24
got_import objDrawModel, 0x28
dll_gp_relocs
    .word SB_CageKyte_setup
    .word SB_CageKyte_control
    .word SB_CageKyte_print
    .word SB_CageKyte_free
dll_data_relocs
dll_got_end

dll_text

glabel SB_CageKyte_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SB_CageKyte_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SB_CageKyte_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a1, 0x4($sp)
/* 0028 */ sw     $a2, 0x8($sp)
/* 002C */ lw     $t6, GOT_text($gp)
/* 0030 */ addiu  $t6, $t6, %lo(SB_CageKyte_seqCallback)
/* 0034 */ sw     $t6, 0xBC($a0)
/* 0038 */ jr     $ra
/* 003C */ nop

# export 1
glabel SB_CageKyte_control
/* 0040 */ lui    $gp, 0x0
/* 0044 */ ori    $gp, $gp, 0x0
/* 0048 */ nop
/* 004C */ addiu  $sp, $sp, -0x68
/* 0050 */ sw     $s0, 0x28($sp)
/* 0054 */ or     $s0, $a0, $zero
/* 0058 */ sw     $ra, 0x34($sp)
/* 005C */ sw     $gp, 0x30($sp)
/* 0060 */ sw     $s1, 0x2C($sp)
/* 0064 */ lw     $t6, GOT_data($gp)
/* 0068 */ lw     $t7, GOT_data($gp)
/* 006C */ lw     $t6, %lo(data_0)($t6)
/* 0070 */ lw     $t7, %lo(data_4)($t7)
/* 0074 */ sw     $t6, 0x4C($sp)
/* 0078 */ sw     $t7, 0x48($sp)
/* 007C */ lw     $v0, 0xDC($s0)
/* 0080 */ lw     $s1, 0xB8($s0)
/* 0084 */ blez   $v0, .L90
/* 0088 */ addiu  $t8, $v0, -0x1
/* 008C */ sw     $t8, 0xDC($s0)
.L90:
/* 0090 */ lbu    $t9, 0xAF($s0)
/* 0094 */ lw     $t1, 0x30($s0)
/* 0098 */ addiu  $at, $zero, 0x7
/* 009C */ ori    $t0, $t9, 0x8
/* 00A0 */ sb     $t0, 0xAF($s0)
/* 00A4 */ lw     $v0, 0xDC($t1)
/* 00A8 */ bnel   $v0, $at, .L1A4
/* 00AC */ slti   $at, $v0, 0x9
/* 00B0 */ lw     $t3, GOT_D_8008C950($gp)
/* 00B4 */ lh     $t2, 0x4($s1)
/* 00B8 */ lbu    $t3, 0x0($t3)
/* 00BC */ subu   $t4, $t2, $t3
/* 00C0 */ sh     $t4, 0x4($s1)
/* 00C4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 00C8 */ jalr   $t9
/* 00CC */ nop
/* 00D0 */ lw     $gp, 0x30($sp)
/* 00D4 */ addiu  $a0, $s0, 0x18
/* 00D8 */ addiu  $a1, $v0, 0x18
/* 00DC */ lw     $t9, GOT_vec3fDistance($gp)
/* 00E0 */ jalr   $t9
/* 00E4 */ nop
/* 00E8 */ lui    $at, 0x438C
/* 00EC */ mtc1   $at, $f4
/* 00F0 */ lw     $gp, 0x30($sp)
/* 00F4 */ c.lt.s $f0, $f4
/* 00F8 */ nop
/* 00FC */ bc1fl  .L25C
/* 0100 */ lw     $ra, 0x34($sp)
/* 0104 */ lh     $t5, 0x4($s1)
/* 0108 */ bgtzl  $t5, .L25C
/* 010C */ lw     $ra, 0x34($sp)
/* 0110 */ lw     $t9, GOT_mathRnd($gp)
/* 0114 */ or     $a0, $zero, $zero
/* 0118 */ addiu  $a1, $zero, 0xA
/* 011C */ jalr   $t9
/* 0120 */ nop
/* 0124 */ slti   $at, $v0, 0x8
/* 0128 */ beqz   $at, .L138
/* 012C */ lw     $gp, 0x30($sp)
/* 0130 */ b      .L13C
/* 0134 */ or     $v0, $zero, $zero
.L138:
/* 0138 */ addiu  $v0, $zero, 0x1
.L13C:
/* 013C */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 0140 */ sll    $t6, $v0, 1
/* 0144 */ addiu  $t7, $sp, 0x4C
/* 0148 */ addu   $t8, $t6, $t7
/* 014C */ lhu    $a1, 0x0($t8)
/* 0150 */ lw     $t9, 0x0($t9)
/* 0154 */ sw     $zero, 0x18($sp)
/* 0158 */ sw     $zero, 0x14($sp)
/* 015C */ sw     $zero, 0x10($sp)
/* 0160 */ lw     $t0, 0x0($t9)
/* 0164 */ or     $a0, $s0, $zero
/* 0168 */ addiu  $a2, $zero, 0x7F
/* 016C */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0170 */ or     $a3, $zero, $zero
/* 0174 */ jalr   $t9
/* 0178 */ nop
/* 017C */ lw     $gp, 0x30($sp)
/* 0180 */ addiu  $a0, $zero, 0x190
/* 0184 */ addiu  $a1, $zero, 0x258
/* 0188 */ lw     $t9, GOT_mathRnd($gp)
/* 018C */ jalr   $t9
/* 0190 */ nop
/* 0194 */ lw     $gp, 0x30($sp)
/* 0198 */ b      .L258
/* 019C */ sh     $v0, 0x4($s1)
/* 01A0 */ slti   $at, $v0, 0x9
.L1A4:
/* 01A4 */ bnel   $at, $zero, .L25C
/* 01A8 */ lw     $ra, 0x34($sp)
/* 01AC */ lbu    $t1, 0xAF($s0)
/* 01B0 */ andi   $t3, $t1, 0xFFF7
/* 01B4 */ andi   $t4, $t3, 0x1
/* 01B8 */ beqz   $t4, .L1F8
/* 01BC */ sb     $t3, 0xAF($s0)
/* 01C0 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 01C4 */ sw     $zero, 0x10($sp)
/* 01C8 */ sw     $zero, 0x14($sp)
/* 01CC */ lw     $t5, 0x0($t5)
/* 01D0 */ sw     $zero, 0x18($sp)
/* 01D4 */ or     $a0, $s0, $zero
/* 01D8 */ lw     $t6, 0x0($t5)
/* 01DC */ addiu  $a1, $zero, 0x287
/* 01E0 */ addiu  $a2, $zero, 0x7F
/* 01E4 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 01E8 */ or     $a3, $s1, $zero
/* 01EC */ jalr   $t9
/* 01F0 */ nop
/* 01F4 */ lw     $gp, 0x30($sp)
.L1F8:
/* 01F8 */ lw     $t7, 0x0($s1)
/* 01FC */ beql   $t7, $zero, .L25C
/* 0200 */ lw     $ra, 0x34($sp)
/* 0204 */ lbu    $t8, 0xAF($s0)
/* 0208 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 020C */ ori    $t0, $t8, 0x8
/* 0210 */ sb     $t0, 0xAF($s0)
/* 0214 */ lw     $t1, 0x0($t1)
/* 0218 */ lw     $a0, 0x0($s1)
/* 021C */ lw     $t2, 0x0($t1)
/* 0220 */ lw     $t9, 0x24($t2)  # gDLL_amsfx[8]
/* 0224 */ jalr   $t9
/* 0228 */ nop
/* 022C */ bnez   $v0, .L258
/* 0230 */ lw     $gp, 0x30($sp)
/* 0234 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0238 */ lw     $a0, 0x0($s1)
/* 023C */ lw     $t3, 0x0($t3)
/* 0240 */ lw     $t4, 0x0($t3)
/* 0244 */ lw     $t9, 0x1C($t4)  # gDLL_amsfx[6]
/* 0248 */ jalr   $t9
/* 024C */ nop
/* 0250 */ lw     $gp, 0x30($sp)
/* 0254 */ sw     $zero, 0x0($s1)
.L258:
/* 0258 */ lw     $ra, 0x34($sp)
.L25C:
/* 025C */ lw     $s0, 0x28($sp)
/* 0260 */ lw     $s1, 0x2C($sp)
/* 0264 */ jr     $ra
/* 0268 */ addiu  $sp, $sp, 0x68

# export 2
glabel SB_CageKyte_update
/* 026C */ sw     $a0, 0x0($sp)
/* 0270 */ jr     $ra
/* 0274 */ nop

# export 3
glabel SB_CageKyte_print
/* 0278 */ lui    $gp, 0x0
/* 027C */ ori    $gp, $gp, 0x0
/* 0280 */ nop
/* 0284 */ addiu  $sp, $sp, -0x28
/* 0288 */ sw     $ra, 0x24($sp)
/* 028C */ sw     $gp, 0x20($sp)
/* 0290 */ sw     $a0, 0x28($sp)
/* 0294 */ sw     $a1, 0x2C($sp)
/* 0298 */ sw     $a2, 0x30($sp)
/* 029C */ sw     $a3, 0x34($sp)
/* 02A0 */ lb     $t6, 0x3F($sp)
/* 02A4 */ beql   $t6, $zero, .L300
/* 02A8 */ lw     $ra, 0x24($sp)
/* 02AC */ lw     $t9, GOT_bitTableGet($gp)
/* 02B0 */ addiu  $a0, $zero, 0xD0
/* 02B4 */ jalr   $t9
/* 02B8 */ nop
/* 02BC */ lw     $gp, 0x20($sp)
/* 02C0 */ bnez   $v0, .L2FC
/* 02C4 */ lw     $a0, 0x28($sp)
/* 02C8 */ lw     $t7, 0xDC($a0)
/* 02CC */ lw     $a1, 0x2C($sp)
/* 02D0 */ lw     $a2, 0x30($sp)
/* 02D4 */ bnez   $t7, .L2FC
/* 02D8 */ lw     $t8, 0x38($sp)
/* 02DC */ lw     $t9, GOT_objDrawModel($gp)
/* 02E0 */ lui    $at, 0x3F80
/* 02E4 */ mtc1   $at, $f4
/* 02E8 */ lw     $a3, 0x34($sp)
/* 02EC */ sw     $t8, 0x10($sp)
/* 02F0 */ jalr   $t9
/* 02F4 */ swc1   $f4, 0x14($sp)
/* 02F8 */ lw     $gp, 0x20($sp)
.L2FC:
/* 02FC */ lw     $ra, 0x24($sp)
.L300:
/* 0300 */ addiu  $sp, $sp, 0x28
/* 0304 */ jr     $ra
/* 0308 */ nop

# export 4
glabel SB_CageKyte_free
/* 030C */ lui    $gp, 0x0
/* 0310 */ ori    $gp, $gp, 0x0
/* 0314 */ nop
/* 0318 */ addiu  $sp, $sp, -0x20
/* 031C */ sw     $ra, 0x1C($sp)
/* 0320 */ sw     $gp, 0x18($sp)
/* 0324 */ sw     $a1, 0x24($sp)
/* 0328 */ lw     $v0, 0xB8($a0)
/* 032C */ lw     $a1, 0x0($v0)
/* 0330 */ beql   $a1, $zero, .L35C
/* 0334 */ lw     $ra, 0x1C($sp)
/* 0338 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 033C */ or     $a0, $a1, $zero
/* 0340 */ lw     $t6, 0x0($t6)
/* 0344 */ lw     $t7, 0x0($t6)
/* 0348 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 034C */ jalr   $t9
/* 0350 */ nop
/* 0354 */ lw     $gp, 0x18($sp)
/* 0358 */ lw     $ra, 0x1C($sp)
.L35C:
/* 035C */ addiu  $sp, $sp, 0x20
/* 0360 */ jr     $ra
/* 0364 */ nop

# export 5
glabel SB_CageKyte_getModelFlags
/* 0368 */ sw     $a0, 0x0($sp)
/* 036C */ addiu  $v0, $zero, 0x1
/* 0370 */ jr     $ra
/* 0374 */ nop

# export 6
glabel SB_CageKyte_getStateSize
/* 0378 */ sw     $a0, 0x0($sp)
/* 037C */ sw     $a1, 0x4($sp)
/* 0380 */ addiu  $v0, $zero, 0x8
/* 0384 */ jr     $ra
/* 0388 */ nop

# sequence callback; counts a timer down, cannot be activated
glabel SB_CageKyte_seqCallback
/* 038C */ sw     $a1, 0x4($sp)
/* 0390 */ sw     $a3, 0xC($sp)
/* 0394 */ lw     $v0, 0xDC($a0)
/* 0398 */ blez   $v0, .L3A4
/* 039C */ addiu  $t6, $v0, -0x1
/* 03A0 */ sw     $t6, 0xDC($a0)
.L3A4:
/* 03A4 */ lbu    $t7, 0xAF($a0)
/* 03A8 */ addiu  $t9, $zero, -0x2
/* 03AC */ or     $v0, $zero, $zero
/* 03B0 */ ori    $t8, $t7, 0x8
/* 03B4 */ sb     $t8, 0xAF($a0)
/* 03B8 */ sh     $t9, 0x7A($a2)
/* 03BC */ sb     $zero, 0x62($a2)
/* 03C0 */ jr     $ra
/* 03C4 */ nop
/* 03C8 */ nop
/* 03CC */ nop

dll_data
data_0:
    .word 0x02840285
data_4:
    .word 0x00660067
    .word 0x00000000
    .word 0x00000000
