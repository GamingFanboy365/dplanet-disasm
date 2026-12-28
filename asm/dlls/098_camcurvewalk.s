# DLL 98 (id 0x62): camcurvewalk (13 units from the player, 20 high; Sabre_stateFollowCurve (state 39, curve type 0x1F) asks for it)
# text 0x200, rodata 0x0, data 0x0, bss 0x10
.include "dll.inc"

dll_header 4, 1, 0
dll_ctor   camcurvewalk_ctor
dll_dtor   camcurvewalk_dtor
dll_export camcurvewalkStart  # 0
dll_export camcurvewalkUpdate  # 1
dll_export camcurvewalkEnd  # 2
dll_export camcurvewalkEmptySetValues  # 3
dll_header_end

dll_got
got_import mmAlloc, 0x10
got_import sinCosF_A, 0x14
got_import sinCosF_B, 0x18
got_import camGetActive, 0x1C
got_import arctan2f, 0x20
got_import D_8008C950, 0x24
got_import mmFree, 0x28
dll_gp_relocs
    .word camcurvewalkStart
    .word camcurvewalkUpdate
    .word camcurvewalkEnd
dll_data_relocs
dll_got_end

dll_text

glabel camcurvewalk_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel camcurvewalk_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Allocates the record.
# export 0
glabel camcurvewalkStart
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a0, 0x20($sp)
/* 0034 */ sw     $a1, 0x24($sp)
/* 0038 */ sw     $a2, 0x28($sp)
/* 003C */ lw     $t9, GOT_mmAlloc($gp)
/* 0040 */ addiu  $a0, $zero, 0x8
/* 0044 */ addiu  $a1, $zero, 0xF
/* 0048 */ jalr   $t9
/* 004C */ or     $a2, $zero, $zero
/* 0050 */ lw     $gp, 0x18($sp)
/* 0054 */ lw     $ra, 0x1C($sp)
/* 0058 */ lw     $at, GOT_bss($gp)
/* 005C */ sw     $v0, %lo(bss_0)($at)
/* 0060 */ jr     $ra
/* 0064 */ addiu  $sp, $sp, 0x20

# Per frame: 13 units in front of the player, 20 up.
# export 1
glabel camcurvewalkUpdate
/* 0068 */ lui    $gp, 0x0
/* 006C */ ori    $gp, $gp, 0x0
/* 0070 */ nop
/* 0074 */ addiu  $sp, $sp, -0x28
/* 0078 */ sw     $s1, 0x1C($sp)
/* 007C */ or     $s1, $a0, $zero
/* 0080 */ sw     $ra, 0x24($sp)
/* 0084 */ sw     $gp, 0x20($sp)
/* 0088 */ sw     $s0, 0x18($sp)
/* 008C */ lw     $s0, 0xA0($s1)
/* 0090 */ beql   $s0, $zero, .L198
/* 0094 */ lw     $ra, 0x24($sp)
/* 0098 */ lw     $t9, GOT_sinCosF_A($gp)
/* 009C */ lh     $a0, 0x0($s0)
/* 00A0 */ jalr   $t9
/* 00A4 */ nop
/* 00A8 */ lui    $at, 0x4150
/* 00AC */ mtc1   $at, $f4
/* 00B0 */ lwc1   $f8, 0xC($s0)
/* 00B4 */ lw     $gp, 0x20($sp)
/* 00B8 */ mul.s  $f6, $f0, $f4
/* 00BC */ add.s  $f10, $f6, $f8
/* 00C0 */ swc1   $f10, 0xC($s1)
/* 00C4 */ lw     $t9, GOT_sinCosF_B($gp)
/* 00C8 */ lh     $a0, 0x0($s0)
/* 00CC */ jalr   $t9
/* 00D0 */ nop
/* 00D4 */ lui    $at, 0x4150
/* 00D8 */ mtc1   $at, $f16
/* 00DC */ lwc1   $f4, 0x14($s0)
/* 00E0 */ lw     $gp, 0x20($sp)
/* 00E4 */ mul.s  $f18, $f0, $f16
/* 00E8 */ lui    $at, 0x41A0
/* 00EC */ mtc1   $at, $f10
/* 00F0 */ add.s  $f6, $f18, $f4
/* 00F4 */ swc1   $f6, 0x14($s1)
/* 00F8 */ lwc1   $f8, 0x10($s0)
/* 00FC */ add.s  $f16, $f8, $f10
/* 0100 */ swc1   $f16, 0x10($s1)
/* 0104 */ lw     $t9, GOT_camGetActive($gp)
/* 0108 */ jalr   $t9
/* 010C */ nop
/* 0110 */ lw     $gp, 0x20($sp)
/* 0114 */ lwc1   $f18, 0xC($v0)
/* 0118 */ lwc1   $f4, 0xC($s0)
/* 011C */ lw     $t9, GOT_arctan2f($gp)
/* 0120 */ lwc1   $f6, 0x14($v0)
/* 0124 */ lwc1   $f8, 0x14($s0)
/* 0128 */ sub.s  $f12, $f18, $f4
/* 012C */ jalr   $t9
/* 0130 */ sub.s  $f14, $f6, $f8
/* 0134 */ lh     $a0, 0x0($s1)
/* 0138 */ negu   $t6, $v0
/* 013C */ ori    $at, $zero, 0x8000
/* 0140 */ andi   $t7, $a0, 0xFFFF
/* 0144 */ subu   $v1, $t6, $t7
/* 0148 */ addu   $v1, $v1, $at
/* 014C */ ori    $at, $zero, 0x8001
/* 0150 */ slt    $at, $v1, $at
/* 0154 */ bnez   $at, .L168
/* 0158 */ lw     $gp, 0x20($sp)
/* 015C */ lui    $at, 0xFFFF
/* 0160 */ ori    $at, $at, 0x1
/* 0164 */ addu   $v1, $v1, $at
.L168:
/* 0168 */ slti   $at, $v1, -0x8000
/* 016C */ beqz   $at, .L178
/* 0170 */ ori    $at, $zero, 0xFFFF
/* 0174 */ addu   $v1, $v1, $at
.L178:
/* 0178 */ lw     $t8, GOT_D_8008C950($gp)
/* 017C */ lbu    $t8, 0x0($t8)
/* 0180 */ multu  $v1, $t8
/* 0184 */ mflo   $t9
/* 0188 */ sra    $t0, $t9, 3
/* 018C */ addu   $t1, $a0, $t0
/* 0190 */ sh     $t1, 0x0($s1)
/* 0194 */ lw     $ra, 0x24($sp)
.L198:
/* 0198 */ lw     $s0, 0x18($sp)
/* 019C */ lw     $s1, 0x1C($sp)
/* 01A0 */ jr     $ra
/* 01A4 */ addiu  $sp, $sp, 0x28

# Frees the record.
# export 2
glabel camcurvewalkEnd
/* 01A8 */ lui    $gp, 0x0
/* 01AC */ ori    $gp, $gp, 0x0
/* 01B0 */ nop
/* 01B4 */ addiu  $sp, $sp, -0x20
/* 01B8 */ sw     $ra, 0x1C($sp)
/* 01BC */ sw     $gp, 0x18($sp)
/* 01C0 */ sw     $a0, 0x20($sp)
/* 01C4 */ lw     $t9, GOT_mmFree($gp)
/* 01C8 */ lw     $a0, GOT_bss($gp)
/* 01CC */ jalr   $t9
/* 01D0 */ lw     $a0, %lo(bss_0)($a0)
/* 01D4 */ lw     $gp, 0x18($sp)
/* 01D8 */ lw     $ra, 0x1C($sp)
/* 01DC */ addiu  $sp, $sp, 0x20
/* 01E0 */ jr     $ra
/* 01E4 */ nop

# export 3 (values from camcontrolCallExport3): does nothing
# export 3
glabel camcurvewalkEmptySetValues
/* 01E8 */ sw     $a0, 0x0($sp)
/* 01EC */ sw     $a1, 0x4($sp)
/* 01F0 */ jr     $ra
/* 01F4 */ nop
/* 01F8 */ nop
/* 01FC */ nop

dll_bss
bss_0: .space 0x10
