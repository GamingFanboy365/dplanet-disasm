# DLL 595 (id 0x8182): WL_LaserTarget (objects: WL_LaserTarget)
# text 0x270, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   WL_LaserTarget_ctor
dll_dtor   WL_LaserTarget_dtor
dll_export WL_LaserTarget_setup  # 0
dll_export WL_LaserTarget_control  # 1
dll_export WL_LaserTarget_update  # 2
dll_export WL_LaserTarget_print  # 3
dll_export WL_LaserTarget_free  # 4
dll_export WL_LaserTarget_getModelFlags  # 5
dll_export WL_LaserTarget_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import func_80025F40, 0x14
got_import func_80023A18, 0x18
got_import func_80014670, 0x1C
got_import D_8008C950, 0x20
got_import func_80035000, 0x24
dll_gp_relocs
    .word WL_LaserTarget_setup
    .word WL_LaserTarget_control
    .word WL_LaserTarget_print
dll_data_relocs
dll_got_end

dll_text

glabel WL_LaserTarget_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WL_LaserTarget_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WL_LaserTarget_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a0, 0x28($sp)
/* 0034 */ sw     $a1, 0x2C($sp)
/* 0038 */ sw     $a2, 0x30($sp)
/* 003C */ lw     $t6, 0x28($sp)
/* 0040 */ lw     $t7, 0x2C($sp)
/* 0044 */ lw     $t9, GOT_func_800147EC($gp)
/* 0048 */ lw     $v1, 0xB8($t6)
/* 004C */ lh     $a0, 0x1E($t7)
/* 0050 */ jalr   $t9
/* 0054 */ sw     $v1, 0x24($sp)
/* 0058 */ lw     $t8, 0x28($sp)
/* 005C */ lw     $v1, 0x24($sp)
/* 0060 */ lw     $gp, 0x18($sp)
/* 0064 */ sb     $v0, 0xAD($t8)
/* 0068 */ lw     $t9, 0x2C($sp)
/* 006C */ lh     $t0, 0x1A($t9)
/* 0070 */ sb     $zero, 0x2($v1)
/* 0074 */ sh     $t0, 0x0($v1)
/* 0078 */ lw     $ra, 0x1C($sp)
/* 007C */ jr     $ra
/* 0080 */ addiu  $sp, $sp, 0x28

# export 1
glabel WL_LaserTarget_control
/* 0084 */ lui    $gp, 0x0
/* 0088 */ ori    $gp, $gp, 0x0
/* 008C */ nop
/* 0090 */ addiu  $sp, $sp, -0x28
/* 0094 */ sw     $ra, 0x24($sp)
/* 0098 */ sw     $gp, 0x20($sp)
/* 009C */ sw     $s1, 0x1C($sp)
/* 00A0 */ sw     $s0, 0x18($sp)
/* 00A4 */ lw     $t9, GOT_func_80025F40($gp)
/* 00A8 */ lw     $s0, 0x4C($a0)
/* 00AC */ lw     $s1, 0xB8($a0)
/* 00B0 */ sw     $a0, 0x28($sp)
/* 00B4 */ or     $a1, $zero, $zero
/* 00B8 */ or     $a2, $zero, $zero
/* 00BC */ jalr   $t9
/* 00C0 */ or     $a3, $zero, $zero
/* 00C4 */ beqz   $v0, .LDC
/* 00C8 */ lw     $gp, 0x20($sp)
/* 00CC */ addiu  $t6, $zero, 0x1
/* 00D0 */ sb     $t6, 0x2($s1)
/* 00D4 */ lh     $t7, 0x1A($s0)
/* 00D8 */ sh     $t7, 0x0($s1)
.LDC:
/* 00DC */ lh     $v0, 0x0($s1)
/* 00E0 */ bgtz   $v0, .L1B0
/* 00E4 */ nop
/* 00E8 */ lbu    $t8, 0x2($s1)
/* 00EC */ beqz   $t8, .L1B0
/* 00F0 */ nop
/* 00F4 */ lw     $t9, GOT_func_800147EC($gp)
/* 00F8 */ lh     $a0, 0x1E($s0)
/* 00FC */ jalr   $t9
/* 0100 */ nop
/* 0104 */ beqz   $v0, .L158
/* 0108 */ lw     $gp, 0x20($sp)
/* 010C */ lw     $t9, GOT_func_80023A18($gp)
/* 0110 */ lw     $a0, 0x28($sp)
/* 0114 */ or     $a1, $zero, $zero
/* 0118 */ jalr   $t9
/* 011C */ nop
/* 0120 */ lw     $gp, 0x20($sp)
/* 0124 */ lh     $a0, 0x1E($s0)
/* 0128 */ or     $a1, $zero, $zero
/* 012C */ lw     $t9, GOT_func_80014670($gp)
/* 0130 */ jalr   $t9
/* 0134 */ nop
/* 0138 */ lw     $gp, 0x20($sp)
/* 013C */ lh     $a0, 0x20($s0)
/* 0140 */ or     $a1, $zero, $zero
/* 0144 */ lw     $t9, GOT_func_80014670($gp)
/* 0148 */ jalr   $t9
/* 014C */ nop
/* 0150 */ b      .L1A0
/* 0154 */ lw     $gp, 0x20($sp)
.L158:
/* 0158 */ lw     $t9, GOT_func_80023A18($gp)
/* 015C */ lw     $a0, 0x28($sp)
/* 0160 */ addiu  $a1, $zero, 0x1
/* 0164 */ jalr   $t9
/* 0168 */ nop
/* 016C */ lw     $gp, 0x20($sp)
/* 0170 */ lh     $a0, 0x1E($s0)
/* 0174 */ addiu  $a1, $zero, 0x1
/* 0178 */ lw     $t9, GOT_func_80014670($gp)
/* 017C */ jalr   $t9
/* 0180 */ nop
/* 0184 */ lw     $gp, 0x20($sp)
/* 0188 */ lh     $a0, 0x20($s0)
/* 018C */ addiu  $a1, $zero, 0x1
/* 0190 */ lw     $t9, GOT_func_80014670($gp)
/* 0194 */ jalr   $t9
/* 0198 */ nop
/* 019C */ lw     $gp, 0x20($sp)
.L1A0:
/* 01A0 */ sb     $zero, 0x2($s1)
/* 01A4 */ lh     $t9, 0x1A($s0)
/* 01A8 */ b      .L1C8
/* 01AC */ sh     $t9, 0x0($s1)
.L1B0:
/* 01B0 */ blezl  $v0, .L1CC
/* 01B4 */ lw     $ra, 0x24($sp)
/* 01B8 */ lw     $t0, GOT_D_8008C950($gp)
/* 01BC */ lbu    $t0, 0x0($t0)
/* 01C0 */ subu   $t1, $v0, $t0
/* 01C4 */ sh     $t1, 0x0($s1)
.L1C8:
/* 01C8 */ lw     $ra, 0x24($sp)
.L1CC:
/* 01CC */ lw     $s0, 0x18($sp)
/* 01D0 */ lw     $s1, 0x1C($sp)
/* 01D4 */ jr     $ra
/* 01D8 */ addiu  $sp, $sp, 0x28

# export 2
glabel WL_LaserTarget_update
/* 01DC */ sw     $a0, 0x0($sp)
/* 01E0 */ jr     $ra
/* 01E4 */ nop

# export 3
glabel WL_LaserTarget_print
/* 01E8 */ lui    $gp, 0x0
/* 01EC */ ori    $gp, $gp, 0x0
/* 01F0 */ nop
/* 01F4 */ addiu  $sp, $sp, -0x28
/* 01F8 */ sw     $ra, 0x24($sp)
/* 01FC */ sw     $gp, 0x20($sp)
/* 0200 */ lb     $t6, 0x3F($sp)
/* 0204 */ lw     $t7, 0x38($sp)
/* 0208 */ lui    $at, 0x3F80
/* 020C */ beql   $t6, $zero, .L230
/* 0210 */ lw     $ra, 0x24($sp)
/* 0214 */ lw     $t9, GOT_func_80035000($gp)
/* 0218 */ mtc1   $at, $f18
/* 021C */ sw     $t7, 0x10($sp)
/* 0220 */ jalr   $t9
/* 0224 */ swc1   $f18, 0x14($sp)
/* 0228 */ lw     $gp, 0x20($sp)
/* 022C */ lw     $ra, 0x24($sp)
.L230:
/* 0230 */ addiu  $sp, $sp, 0x28
/* 0234 */ jr     $ra
/* 0238 */ nop

# export 4
glabel WL_LaserTarget_free
/* 023C */ sw     $a0, 0x0($sp)
/* 0240 */ sw     $a1, 0x4($sp)
/* 0244 */ jr     $ra
/* 0248 */ nop

# export 5
glabel WL_LaserTarget_getModelFlags
/* 024C */ sw     $a0, 0x0($sp)
/* 0250 */ or     $v0, $zero, $zero
/* 0254 */ jr     $ra
/* 0258 */ nop

# export 6
glabel WL_LaserTarget_getStateSize
/* 025C */ sw     $a0, 0x0($sp)
/* 0260 */ sw     $a1, 0x4($sp)
/* 0264 */ addiu  $v0, $zero, 0x4
/* 0268 */ jr     $ra
/* 026C */ nop
