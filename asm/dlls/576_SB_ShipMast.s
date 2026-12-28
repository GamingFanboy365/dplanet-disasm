# DLL 576 (id 0x816F): SB_ShipMast (objects: SB_ShipMast)
# text 0x230, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   SB_ShipMast_ctor
dll_dtor   SB_ShipMast_dtor
dll_export SB_ShipMast_setup  # 0
dll_export SB_ShipMast_control  # 1
dll_export SB_ShipMast_update  # 2
dll_export SB_ShipMast_print  # 3
dll_export SB_ShipMast_free  # 4
dll_export SB_ShipMast_getModelFlags  # 5
dll_export SB_ShipMast_getStateSize  # 6
dll_header_end

dll_got
got_import func_80023D30, 0x10
got_import D_8008C950, 0x14
got_import func_80024108, 0x18
got_import func_80035000, 0x1C
dll_gp_relocs
    .word SB_ShipMast_control
    .word SB_ShipMast_print
dll_data_relocs
dll_got_end

dll_text

glabel SB_ShipMast_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SB_ShipMast_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SB_ShipMast_setup
/* 0018 */ sw     $a0, 0x0($sp)
/* 001C */ sw     $a1, 0x4($sp)
/* 0020 */ sw     $a2, 0x8($sp)
/* 0024 */ jr     $ra
/* 0028 */ nop

# export 1
glabel SB_ShipMast_control
/* 002C */ lui    $gp, 0x0
/* 0030 */ ori    $gp, $gp, 0x0
/* 0034 */ nop
/* 0038 */ addiu  $sp, $sp, -0x28
/* 003C */ sw     $ra, 0x1C($sp)
/* 0040 */ sw     $gp, 0x18($sp)
/* 0044 */ lw     $v0, 0x30($a0)
/* 0048 */ beql   $v0, $zero, .L184
/* 004C */ lw     $ra, 0x1C($sp)
/* 0050 */ lh     $t6, 0x46($v0)
/* 0054 */ addiu  $at, $zero, 0x139
/* 0058 */ lw     $v1, 0xDC($v0)
/* 005C */ bne    $t6, $at, .L108
/* 0060 */ slti   $at, $v1, 0xA
/* 0064 */ bnez   $at, .LCC
/* 0068 */ slti   $at, $v1, 0xD
/* 006C */ beql   $at, $zero, .LD0
/* 0070 */ lh     $t8, 0xA0($a0)
/* 0074 */ lh     $t7, 0xA0($a0)
/* 0078 */ or     $a1, $zero, $zero
/* 007C */ addiu  $a2, $zero, 0x0
/* 0080 */ beql   $t7, $zero, .LAC
/* 0084 */ slti   $at, $v1, 0xC
/* 0088 */ lw     $t9, GOT_func_80023D30($gp)
/* 008C */ or     $a3, $zero, $zero
/* 0090 */ sw     $v1, 0x24($sp)
/* 0094 */ jalr   $t9
/* 0098 */ sw     $a0, 0x28($sp)
/* 009C */ lw     $gp, 0x18($sp)
/* 00A0 */ lw     $v1, 0x24($sp)
/* 00A4 */ lw     $a0, 0x28($sp)
/* 00A8 */ slti   $at, $v1, 0xC
.LAC:
/* 00AC */ bnez   $at, .LC0
/* 00B0 */ nop
/* 00B4 */ lw     $at, GOT_ro($gp)
/* 00B8 */ b      .L140
/* 00BC */ lwc1   $f0, %lo(ro_0)($at)
.LC0:
/* 00C0 */ lw     $at, GOT_ro($gp)
/* 00C4 */ b      .L140
/* 00C8 */ lwc1   $f0, %lo(ro_4)($at)
.LCC:
/* 00CC */ lh     $t8, 0xA0($a0)
.LD0:
/* 00D0 */ addiu  $at, $zero, 0x1
/* 00D4 */ addiu  $a1, $zero, 0x1
/* 00D8 */ beq    $t8, $at, .LFC
/* 00DC */ nop
/* 00E0 */ lw     $t9, GOT_func_80023D30($gp)
/* 00E4 */ addiu  $a2, $zero, 0x0
/* 00E8 */ or     $a3, $zero, $zero
/* 00EC */ jalr   $t9
/* 00F0 */ sw     $a0, 0x28($sp)
/* 00F4 */ lw     $gp, 0x18($sp)
/* 00F8 */ lw     $a0, 0x28($sp)
.LFC:
/* 00FC */ lw     $at, GOT_ro($gp)
/* 0100 */ b      .L140
/* 0104 */ lwc1   $f0, %lo(ro_8)($at)
.L108:
/* 0108 */ lh     $t9, 0xA0($a0)
/* 010C */ addiu  $at, $zero, 0x1
/* 0110 */ addiu  $a1, $zero, 0x1
/* 0114 */ beq    $t9, $at, .L138
/* 0118 */ nop
/* 011C */ lw     $t9, GOT_func_80023D30($gp)
/* 0120 */ addiu  $a2, $zero, 0x0
/* 0124 */ or     $a3, $zero, $zero
/* 0128 */ jalr   $t9
/* 012C */ sw     $a0, 0x28($sp)
/* 0130 */ lw     $gp, 0x18($sp)
/* 0134 */ lw     $a0, 0x28($sp)
.L138:
/* 0138 */ lw     $at, GOT_ro($gp)
/* 013C */ lwc1   $f0, %lo(ro_C)($at)
.L140:
/* 0140 */ lw     $t0, GOT_D_8008C950($gp)
/* 0144 */ mfc1   $a1, $f0
/* 0148 */ lui    $at, 0x4F80
/* 014C */ lbu    $t0, 0x0($t0)
/* 0150 */ mtc1   $t0, $f4
/* 0154 */ bgez   $t0, .L168
/* 0158 */ cvt.s.w $f4, $f4
/* 015C */ mtc1   $at, $f6
/* 0160 */ nop
/* 0164 */ add.s  $f4, $f4, $f6
.L168:
/* 0168 */ lw     $t9, GOT_func_80024108($gp)
/* 016C */ mfc1   $a2, $f4
/* 0170 */ or     $a3, $zero, $zero
/* 0174 */ jalr   $t9
/* 0178 */ nop
/* 017C */ lw     $gp, 0x18($sp)
/* 0180 */ lw     $ra, 0x1C($sp)
.L184:
/* 0184 */ addiu  $sp, $sp, 0x28
/* 0188 */ jr     $ra
/* 018C */ nop

# export 2
glabel SB_ShipMast_update
/* 0190 */ sw     $a0, 0x0($sp)
/* 0194 */ jr     $ra
/* 0198 */ nop

# export 3
glabel SB_ShipMast_print
/* 019C */ lui    $gp, 0x0
/* 01A0 */ ori    $gp, $gp, 0x0
/* 01A4 */ nop
/* 01A8 */ addiu  $sp, $sp, -0x28
/* 01AC */ sw     $ra, 0x24($sp)
/* 01B0 */ sw     $gp, 0x20($sp)
/* 01B4 */ lb     $t6, 0x3F($sp)
/* 01B8 */ lw     $t7, 0x38($sp)
/* 01BC */ lui    $at, 0x3F80
/* 01C0 */ beql   $t6, $zero, .L1E4
/* 01C4 */ lw     $ra, 0x24($sp)
/* 01C8 */ lw     $t9, GOT_func_80035000($gp)
/* 01CC */ mtc1   $at, $f18
/* 01D0 */ sw     $t7, 0x10($sp)
/* 01D4 */ jalr   $t9
/* 01D8 */ swc1   $f18, 0x14($sp)
/* 01DC */ lw     $gp, 0x20($sp)
/* 01E0 */ lw     $ra, 0x24($sp)
.L1E4:
/* 01E4 */ addiu  $sp, $sp, 0x28
/* 01E8 */ jr     $ra
/* 01EC */ nop

# export 4
glabel SB_ShipMast_free
/* 01F0 */ sw     $a0, 0x0($sp)
/* 01F4 */ sw     $a1, 0x4($sp)
/* 01F8 */ jr     $ra
/* 01FC */ nop

# export 5
glabel SB_ShipMast_getModelFlags
/* 0200 */ sw     $a0, 0x0($sp)
/* 0204 */ or     $v0, $zero, $zero
/* 0208 */ jr     $ra
/* 020C */ nop

# export 6
glabel SB_ShipMast_getStateSize
/* 0210 */ sw     $a0, 0x0($sp)
/* 0214 */ sw     $a1, 0x4($sp)
/* 0218 */ or     $v0, $zero, $zero
/* 021C */ jr     $ra
/* 0220 */ nop
/* 0224 */ nop
/* 0228 */ nop
/* 022C */ nop

dll_rodata
ro_0:
    .word 0xBB449BA6  # -0.003f
ro_4:
    .word 0x3B449BA6  # 0.003f
ro_8:
    .word 0x3CF5C28F  # 0.03f
ro_C:
    .word 0x3CF5C28F  # 0.03f
