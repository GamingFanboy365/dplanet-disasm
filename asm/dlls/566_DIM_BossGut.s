# DLL 566 (id 0x8165): DIM_BossGut (objects: DIM_BossGut)
# text 0x1C0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DIM_BossGut_ctor
dll_dtor   DIM_BossGut_dtor
dll_export DIM_BossGut_setup  # 0
dll_export DIM_BossGut_control  # 1
dll_export DIM_BossGut_update  # 2
dll_export DIM_BossGut_print  # 3
dll_export DIM_BossGut_free  # 4
dll_export DIM_BossGut_getModelFlags  # 5
dll_export DIM_BossGut_getStateSize  # 6
dll_header_end

dll_got
got_import objSetOrder, 0x10
got_import objSetAnim, 0x14
got_import D_8008C958, 0x18
got_import objAdvanceAnim, 0x1C
got_import objDrawModel, 0x20
dll_gp_relocs
    .word DIM_BossGut_setup
    .word DIM_BossGut_print
dll_data_relocs
dll_got_end

dll_text

glabel DIM_BossGut_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIM_BossGut_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIM_BossGut_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a0, 0x20($sp)
/* 0034 */ sw     $a1, 0x24($sp)
/* 0038 */ sw     $a2, 0x28($sp)
/* 003C */ lw     $t9, GOT_objSetOrder($gp)
/* 0040 */ lw     $a0, 0x20($sp)
/* 0044 */ addiu  $a1, $zero, 0x5A
/* 0048 */ jalr   $t9
/* 004C */ nop
/* 0050 */ lw     $gp, 0x18($sp)
/* 0054 */ lw     $a0, 0x20($sp)
/* 0058 */ or     $a1, $zero, $zero
/* 005C */ lw     $t6, GOT_text($gp)
/* 0060 */ addiu  $a2, $zero, 0x0
/* 0064 */ or     $a3, $zero, $zero
/* 0068 */ addiu  $t6, $t6, %lo(DIM_BossGut_seqCallback)
/* 006C */ sw     $t6, 0xBC($a0)
/* 0070 */ lw     $t9, GOT_objSetAnim($gp)
/* 0074 */ jalr   $t9
/* 0078 */ nop
/* 007C */ lw     $gp, 0x18($sp)
/* 0080 */ lui    $a1, 0x3BA3
/* 0084 */ ori    $a1, $a1, 0xD70A
/* 0088 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 008C */ lw     $a2, GOT_D_8008C958($gp)
/* 0090 */ lw     $a0, 0x20($sp)
/* 0094 */ or     $a3, $zero, $zero
/* 0098 */ jalr   $t9
/* 009C */ lw     $a2, 0x0($a2)
/* 00A0 */ lw     $gp, 0x18($sp)
/* 00A4 */ lw     $ra, 0x1C($sp)
/* 00A8 */ addiu  $sp, $sp, 0x20
/* 00AC */ jr     $ra
/* 00B0 */ nop

# export 1
glabel DIM_BossGut_control
/* 00B4 */ sw     $a0, 0x0($sp)
/* 00B8 */ jr     $ra
/* 00BC */ nop

# export 2
glabel DIM_BossGut_update
/* 00C0 */ sw     $a0, 0x0($sp)
/* 00C4 */ jr     $ra
/* 00C8 */ nop

# export 3
glabel DIM_BossGut_print
/* 00CC */ lui    $gp, 0x0
/* 00D0 */ ori    $gp, $gp, 0x0
/* 00D4 */ nop
/* 00D8 */ addiu  $sp, $sp, -0x28
/* 00DC */ sw     $ra, 0x24($sp)
/* 00E0 */ sw     $gp, 0x20($sp)
/* 00E4 */ sw     $a0, 0x28($sp)
/* 00E8 */ sw     $a1, 0x2C($sp)
/* 00EC */ sw     $a2, 0x30($sp)
/* 00F0 */ sw     $a3, 0x34($sp)
/* 00F4 */ lb     $t6, 0x3F($sp)
/* 00F8 */ lui    $a1, 0x3BA3
/* 00FC */ ori    $a1, $a1, 0xD70A
/* 0100 */ beqz   $t6, .L150
/* 0104 */ lw     $a0, 0x28($sp)
/* 0108 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 010C */ lw     $a2, GOT_D_8008C958($gp)
/* 0110 */ or     $a3, $zero, $zero
/* 0114 */ jalr   $t9
/* 0118 */ lw     $a2, 0x0($a2)
/* 011C */ lw     $gp, 0x20($sp)
/* 0120 */ lui    $at, 0x3F80
/* 0124 */ mtc1   $at, $f4
/* 0128 */ lw     $t9, GOT_objDrawModel($gp)
/* 012C */ lw     $t7, 0x38($sp)
/* 0130 */ lw     $a0, 0x28($sp)
/* 0134 */ lw     $a1, 0x2C($sp)
/* 0138 */ lw     $a2, 0x30($sp)
/* 013C */ lw     $a3, 0x34($sp)
/* 0140 */ swc1   $f4, 0x14($sp)
/* 0144 */ jalr   $t9
/* 0148 */ sw     $t7, 0x10($sp)
/* 014C */ lw     $gp, 0x20($sp)
.L150:
/* 0150 */ lw     $ra, 0x24($sp)
/* 0154 */ addiu  $sp, $sp, 0x28
/* 0158 */ jr     $ra
/* 015C */ nop

# export 4
glabel DIM_BossGut_free
/* 0160 */ sw     $a0, 0x0($sp)
/* 0164 */ sw     $a1, 0x4($sp)
/* 0168 */ jr     $ra
/* 016C */ nop

# export 5
glabel DIM_BossGut_getModelFlags
/* 0170 */ sw     $a0, 0x0($sp)
/* 0174 */ or     $v0, $zero, $zero
/* 0178 */ jr     $ra
/* 017C */ nop

# export 6
glabel DIM_BossGut_getStateSize
/* 0180 */ sw     $a0, 0x0($sp)
/* 0184 */ sw     $a1, 0x4($sp)
/* 0188 */ or     $v0, $zero, $zero
/* 018C */ jr     $ra
/* 0190 */ nop

# same code as GPSH_Colrise_seqCallback: Only sets two fields of the sequence.
glabel DIM_BossGut_seqCallback
/* 0194 */ sw     $a0, 0x0($sp)
/* 0198 */ sw     $a1, 0x4($sp)
/* 019C */ sw     $a3, 0xC($sp)
/* 01A0 */ addiu  $t6, $zero, -0x1
/* 01A4 */ sh     $t6, 0x7A($a2)
/* 01A8 */ sb     $zero, 0x62($a2)
/* 01AC */ or     $v0, $zero, $zero
/* 01B0 */ jr     $ra
/* 01B4 */ nop
/* 01B8 */ nop
/* 01BC */ nop
