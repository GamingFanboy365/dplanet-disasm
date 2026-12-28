# DLL 632 (id 0x81A7): VFP_coreplathol (objects: VFP_coreplathol, VFP_coreplat)
# text 0x1E0, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   VFP_coreplathol_ctor
dll_dtor   VFP_coreplathol_dtor
dll_export VFP_coreplathol_setup  # 0
dll_export VFP_coreplathol_control  # 1
dll_export VFP_coreplathol_update  # 2
dll_export VFP_coreplathol_print  # 3
dll_export VFP_coreplathol_free  # 4
dll_export VFP_coreplathol_getModelFlags  # 5
dll_export VFP_coreplathol_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objDrawModel, 0x14
got_import gDLL_expgfx, 0x18
dll_gp_relocs
    .word VFP_coreplathol_setup
    .word VFP_coreplathol_print
    .word VFP_coreplathol_free
dll_data_relocs
dll_got_end

dll_text

glabel VFP_coreplathol_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel VFP_coreplathol_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel VFP_coreplathol_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $a2, 0x28($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x20($sp)
/* 003C */ lb     $t6, 0x18($a1)
/* 0040 */ lw     $v0, 0xB8($a2)
/* 0044 */ lw     $t9, GOT_text($gp)
/* 0048 */ sll    $t7, $t6, 8
/* 004C */ sh     $t7, 0x0($a2)
/* 0050 */ lh     $t8, 0x20($a1)
/* 0054 */ addiu  $at, $zero, 0x3CB
/* 0058 */ addiu  $t9, $t9, %lo(VFP_coreplathol_emptySeqCallback)
/* 005C */ sh     $t8, 0x0($v0)
/* 0060 */ lh     $t0, 0x46($a2)
/* 0064 */ sw     $t9, 0xBC($a2)
/* 0068 */ bnel   $t0, $at, .LE4
/* 006C */ lhu    $t3, 0xB0($a2)
/* 0070 */ lw     $t9, GOT_bitTableGet($gp)
/* 0074 */ addiu  $a0, $zero, 0x4E9
/* 0078 */ sw     $a2, 0x20($sp)
/* 007C */ jalr   $t9
/* 0080 */ nop
/* 0084 */ lw     $gp, 0x18($sp)
/* 0088 */ beqz   $v0, .LA8
/* 008C */ lw     $a2, 0x20($sp)
/* 0090 */ lw     $t1, 0x50($a2)
/* 0094 */ lw     $at, GOT_ro($gp)
/* 0098 */ lwc1   $f4, 0x4($t1)
/* 009C */ lwc1   $f6, %lo(ro_0)($at)
/* 00A0 */ mul.s  $f8, $f4, $f6
/* 00A4 */ swc1   $f8, 0x8($a2)
.LA8:
/* 00A8 */ lw     $t9, GOT_bitTableGet($gp)
/* 00AC */ addiu  $a0, $zero, 0x63C
/* 00B0 */ sw     $a2, 0x20($sp)
/* 00B4 */ jalr   $t9
/* 00B8 */ nop
/* 00BC */ lw     $gp, 0x18($sp)
/* 00C0 */ beqz   $v0, .LE0
/* 00C4 */ lw     $a2, 0x20($sp)
/* 00C8 */ lw     $t2, 0x50($a2)
/* 00CC */ lw     $at, GOT_ro($gp)
/* 00D0 */ lwc1   $f10, 0x4($t2)
/* 00D4 */ lwc1   $f16, %lo(ro_4)($at)
/* 00D8 */ mul.s  $f18, $f10, $f16
/* 00DC */ swc1   $f18, 0x8($a2)
.LE0:
/* 00E0 */ lhu    $t3, 0xB0($a2)
.LE4:
/* 00E4 */ ori    $t4, $t3, 0x2000
/* 00E8 */ sh     $t4, 0xB0($a2)
/* 00EC */ lw     $ra, 0x1C($sp)
/* 00F0 */ jr     $ra
/* 00F4 */ addiu  $sp, $sp, 0x20

# export 1
glabel VFP_coreplathol_control
/* 00F8 */ sw     $a0, 0x0($sp)
/* 00FC */ jr     $ra
/* 0100 */ nop

# export 2
glabel VFP_coreplathol_update
/* 0104 */ sw     $a0, 0x0($sp)
/* 0108 */ jr     $ra
/* 010C */ nop

# export 3
glabel VFP_coreplathol_print
/* 0110 */ lui    $gp, 0x0
/* 0114 */ ori    $gp, $gp, 0x0
/* 0118 */ nop
/* 011C */ addiu  $sp, $sp, -0x28
/* 0120 */ sw     $ra, 0x24($sp)
/* 0124 */ sw     $gp, 0x20($sp)
/* 0128 */ lw     $t9, GOT_objDrawModel($gp)
/* 012C */ lw     $t6, 0x38($sp)
/* 0130 */ lui    $at, 0x3F80
/* 0134 */ mtc1   $at, $f18
/* 0138 */ sw     $t6, 0x10($sp)
/* 013C */ jalr   $t9
/* 0140 */ swc1   $f18, 0x14($sp)
/* 0144 */ lw     $gp, 0x20($sp)
/* 0148 */ lw     $ra, 0x24($sp)
/* 014C */ addiu  $sp, $sp, 0x28
/* 0150 */ jr     $ra
/* 0154 */ nop

# export 4
glabel VFP_coreplathol_free
/* 0158 */ lui    $gp, 0x0
/* 015C */ ori    $gp, $gp, 0x0
/* 0160 */ nop
/* 0164 */ addiu  $sp, $sp, -0x20
/* 0168 */ sw     $ra, 0x1C($sp)
/* 016C */ sw     $gp, 0x18($sp)
/* 0170 */ sw     $a1, 0x24($sp)
/* 0174 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 0178 */ lw     $t6, 0x0($t6)
/* 017C */ lw     $t7, 0x0($t6)
/* 0180 */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 0184 */ jalr   $t9
/* 0188 */ nop
/* 018C */ lw     $gp, 0x18($sp)
/* 0190 */ lw     $ra, 0x1C($sp)
/* 0194 */ addiu  $sp, $sp, 0x20
/* 0198 */ jr     $ra
/* 019C */ nop

# export 5
glabel VFP_coreplathol_getModelFlags
/* 01A0 */ sw     $a0, 0x0($sp)
/* 01A4 */ or     $v0, $zero, $zero
/* 01A8 */ jr     $ra
/* 01AC */ nop

# export 6
glabel VFP_coreplathol_getStateSize
/* 01B0 */ sw     $a0, 0x0($sp)
/* 01B4 */ sw     $a1, 0x4($sp)
/* 01B8 */ addiu  $v0, $zero, 0x4
/* 01BC */ jr     $ra
/* 01C0 */ nop

# same code as animseqReturnZeroExport15
glabel VFP_coreplathol_emptySeqCallback
/* 01C4 */ sw     $a0, 0x0($sp)
/* 01C8 */ sw     $a1, 0x4($sp)
/* 01CC */ sw     $a2, 0x8($sp)
/* 01D0 */ sw     $a3, 0xC($sp)
/* 01D4 */ or     $v0, $zero, $zero
/* 01D8 */ jr     $ra
/* 01DC */ nop

dll_rodata
ro_0:
    .word 0x3F333333  # 0.7f
ro_4:
    .word 0x3EE66666  # 0.45f
    .word 0x00000000
    .word 0x00000000
