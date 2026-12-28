# DLL 446 (id 0x80ED): MMP_gyservent (objects: MMP_gyservent)
# text 0x240, rodata 0x0, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   MMP_gyservent_ctor
dll_dtor   MMP_gyservent_dtor
dll_export MMP_gyservent_setup  # 0
dll_export MMP_gyservent_control  # 1
dll_export MMP_gyservent_update  # 2
dll_export MMP_gyservent_print  # 3
dll_export MMP_gyservent_free  # 4
dll_export MMP_gyservent_getModelFlags  # 5
dll_export MMP_gyservent_getStateSize  # 6
dll_header_end

dll_got
got_import func_800155C4, 0x10
got_import func_800147EC, 0x14
got_import D_8008C950, 0x18
got_import D_8008C9A4, 0x1C
got_import D_8008C9C4, 0x20
dll_gp_relocs
    .word MMP_gyservent_setup
    .word MMP_gyservent_control
dll_data_relocs
dll_got_end

dll_text

glabel MMP_gyservent_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel MMP_gyservent_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel MMP_gyservent_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $a2, 0x28($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x20($sp)
/* 003C */ sw     $a1, 0x24($sp)
/* 0040 */ lhu    $t6, 0xB0($a2)
/* 0044 */ sb     $zero, 0x36($a2)
/* 0048 */ addiu  $a0, $zero, 0xA
/* 004C */ ori    $t7, $t6, 0x6000
/* 0050 */ sh     $t7, 0xB0($a2)
/* 0054 */ lw     $t9, GOT_func_800155C4($gp)
/* 0058 */ sw     $a2, 0x20($sp)
/* 005C */ addiu  $a1, $zero, 0xC8
/* 0060 */ jalr   $t9
/* 0064 */ nop
/* 0068 */ lw     $a2, 0x20($sp)
/* 006C */ lw     $gp, 0x18($sp)
/* 0070 */ sw     $v0, 0xDC($a2)
/* 0074 */ lw     $ra, 0x1C($sp)
/* 0078 */ jr     $ra
/* 007C */ addiu  $sp, $sp, 0x20

# export 1
glabel MMP_gyservent_control
/* 0080 */ lui    $gp, 0x0
/* 0084 */ ori    $gp, $gp, 0x0
/* 0088 */ nop
/* 008C */ addiu  $sp, $sp, -0x30
/* 0090 */ sw     $s0, 0x24($sp)
/* 0094 */ or     $s0, $a0, $zero
/* 0098 */ sw     $ra, 0x2C($sp)
/* 009C */ sw     $gp, 0x28($sp)
/* 00A0 */ lw     $t9, GOT_func_800147EC($gp)
/* 00A4 */ lw     $v0, 0x4C($s0)
/* 00A8 */ jalr   $t9
/* 00AC */ lh     $a0, 0x1E($v0)
/* 00B0 */ bnez   $v0, .L1C8
/* 00B4 */ lw     $gp, 0x28($sp)
/* 00B8 */ lw     $t7, GOT_D_8008C950($gp)
/* 00BC */ lw     $t6, 0xDC($s0)
/* 00C0 */ lbu    $t7, 0x0($t7)
/* 00C4 */ subu   $t9, $t6, $t7
/* 00C8 */ bgez   $t9, .L168
/* 00CC */ sw     $t9, 0xDC($s0)
/* 00D0 */ lw     $t9, GOT_func_800155C4($gp)
/* 00D4 */ addiu  $a0, $zero, 0x46
/* 00D8 */ addiu  $a1, $zero, 0xF0
/* 00DC */ jalr   $t9
/* 00E0 */ nop
/* 00E4 */ lw     $gp, 0x28($sp)
/* 00E8 */ sw     $v0, 0xDC($s0)
/* 00EC */ addiu  $a0, $zero, 0x1E
/* 00F0 */ lw     $t9, GOT_func_800155C4($gp)
/* 00F4 */ addiu  $a1, $zero, 0x3C
/* 00F8 */ jalr   $t9
/* 00FC */ nop
/* 0100 */ lw     $gp, 0x28($sp)
/* 0104 */ sw     $v0, 0xE0($s0)
/* 0108 */ or     $a0, $zero, $zero
/* 010C */ lw     $t9, GOT_func_800155C4($gp)
/* 0110 */ addiu  $a1, $zero, 0x1
/* 0114 */ jalr   $t9
/* 0118 */ nop
/* 011C */ lw     $gp, 0x28($sp)
/* 0120 */ sll    $t0, $v0, 1
/* 0124 */ or     $a0, $s0, $zero
/* 0128 */ lw     $t1, GOT_data($gp)
/* 012C */ lw     $t3, GOT_D_8008C9A4($gp)
/* 0130 */ addiu  $a2, $zero, 0x7F
/* 0134 */ addiu  $t1, $t1, %lo(data_0)
/* 0138 */ addu   $t2, $t0, $t1
/* 013C */ lhu    $a1, 0x0($t2)
/* 0140 */ lw     $t3, 0x0($t3)
/* 0144 */ sw     $zero, 0x18($sp)
/* 0148 */ sw     $zero, 0x14($sp)
/* 014C */ sw     $zero, 0x10($sp)
/* 0150 */ lw     $t4, 0x0($t3)
/* 0154 */ or     $a3, $zero, $zero
/* 0158 */ lw     $t9, 0xC($t4)  # D_8008C9A4[2]
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ lw     $gp, 0x28($sp)
.L168:
/* 0168 */ lw     $v0, 0xE0($s0)
/* 016C */ beql   $v0, $zero, .L1CC
/* 0170 */ lw     $ra, 0x2C($sp)
/* 0174 */ lw     $t5, GOT_D_8008C950($gp)
/* 0178 */ lbu    $t5, 0x0($t5)
/* 017C */ subu   $t6, $v0, $t5
/* 0180 */ bgtz   $t6, .L190
/* 0184 */ sw     $t6, 0xE0($s0)
/* 0188 */ b      .L1C8
/* 018C */ sw     $zero, 0xE0($s0)
.L190:
/* 0190 */ lw     $t0, GOT_D_8008C9C4($gp)
/* 0194 */ addiu  $t8, $zero, -0x1
/* 0198 */ sw     $t8, 0x10($sp)
/* 019C */ lw     $t0, 0x0($t0)
/* 01A0 */ sw     $zero, 0x14($sp)
/* 01A4 */ or     $a0, $s0, $zero
/* 01A8 */ lw     $t1, 0x0($t0)
/* 01AC */ addiu  $a1, $zero, 0x724
/* 01B0 */ or     $a2, $zero, $zero
/* 01B4 */ lw     $t9, 0x8($t1)  # D_8008C9C4[1]
/* 01B8 */ addiu  $a3, $zero, 0x2
/* 01BC */ jalr   $t9
/* 01C0 */ nop
/* 01C4 */ lw     $gp, 0x28($sp)
.L1C8:
/* 01C8 */ lw     $ra, 0x2C($sp)
.L1CC:
/* 01CC */ lw     $s0, 0x24($sp)
/* 01D0 */ addiu  $sp, $sp, 0x30
/* 01D4 */ jr     $ra
/* 01D8 */ nop

# export 2
glabel MMP_gyservent_update
/* 01DC */ sw     $a0, 0x0($sp)
/* 01E0 */ jr     $ra
/* 01E4 */ nop

# export 3
glabel MMP_gyservent_print
/* 01E8 */ sw     $a0, 0x0($sp)
/* 01EC */ sw     $a1, 0x4($sp)
/* 01F0 */ sw     $a2, 0x8($sp)
/* 01F4 */ sw     $a3, 0xC($sp)
/* 01F8 */ jr     $ra
/* 01FC */ nop

# export 4
glabel MMP_gyservent_free
/* 0200 */ sw     $a0, 0x0($sp)
/* 0204 */ sw     $a1, 0x4($sp)
/* 0208 */ jr     $ra
/* 020C */ nop

# export 5
glabel MMP_gyservent_getModelFlags
/* 0210 */ sw     $a0, 0x0($sp)
/* 0214 */ or     $v0, $zero, $zero
/* 0218 */ jr     $ra
/* 021C */ nop

# export 6
glabel MMP_gyservent_getStateSize
/* 0220 */ sw     $a0, 0x0($sp)
/* 0224 */ sw     $a1, 0x4($sp)
/* 0228 */ or     $v0, $zero, $zero
/* 022C */ jr     $ra
/* 0230 */ nop
/* 0234 */ nop
/* 0238 */ nop
/* 023C */ nop

dll_data
data_0:
    .word 0x0AC50AC6
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
