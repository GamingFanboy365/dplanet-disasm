# DLL 514 (id 0x8131): SHswaplift (objects: SHswaplift)
# text 0x220, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   SHswaplift_ctor
dll_dtor   SHswaplift_dtor
dll_export SHswaplift_setup  # 0
dll_export SHswaplift_control  # 1
dll_export SHswaplift_update  # 2
dll_export SHswaplift_print  # 3
dll_export SHswaplift_free  # 4
dll_export SHswaplift_getModelFlags  # 5
dll_export SHswaplift_getStateSize  # 6
dll_header_end

dll_got
got_import func_80044810, 0x10
got_import func_80014670, 0x14
got_import func_8001125C, 0x18
got_import func_80035000, 0x1C
dll_gp_relocs
    .word SHswaplift_setup
    .word SHswaplift_control
    .word SHswaplift_print
dll_data_relocs
dll_got_end

dll_text

glabel SHswaplift_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SHswaplift_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SHswaplift_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a2, 0x28($sp)
/* 0034 */ lb     $t6, 0x18($a1)
/* 0038 */ lwc1   $f12, 0xC($a0)
/* 003C */ lwc1   $f14, 0x14($a0)
/* 0040 */ sll    $t7, $t6, 8
/* 0044 */ sh     $t7, 0x0($a0)
/* 0048 */ lw     $t9, GOT_func_80044810($gp)
/* 004C */ sw     $a0, 0x20($sp)
/* 0050 */ jalr   $t9
/* 0054 */ nop
/* 0058 */ addiu  $v1, $zero, 0xE
/* 005C */ lw     $gp, 0x18($sp)
/* 0060 */ bne    $v0, $v1, .L6C
/* 0064 */ lw     $a0, 0x20($sp)
/* 0068 */ sw     $v1, 0xDC($a0)
.L6C:
/* 006C */ lw     $ra, 0x1C($sp)
/* 0070 */ addiu  $sp, $sp, 0x20
/* 0074 */ jr     $ra
/* 0078 */ nop

# export 1
glabel SHswaplift_control
/* 007C */ lui    $gp, 0x0
/* 0080 */ ori    $gp, $gp, 0x0
/* 0084 */ nop
/* 0088 */ addiu  $sp, $sp, -0x20
/* 008C */ sw     $s0, 0x14($sp)
/* 0090 */ or     $s0, $a0, $zero
/* 0094 */ sw     $ra, 0x1C($sp)
/* 0098 */ sw     $gp, 0x18($sp)
/* 009C */ lw     $a2, 0x58($s0)
/* 00A0 */ or     $a3, $zero, $zero
/* 00A4 */ lb     $v0, 0x10F($a2)
/* 00A8 */ blez   $v0, .LE8
/* 00AC */ nop
/* 00B0 */ blez   $v0, .LE8
/* 00B4 */ or     $v1, $zero, $zero
/* 00B8 */ or     $a0, $a2, $zero
/* 00BC */ addiu  $a2, $zero, 0x1
/* 00C0 */ sll    $a1, $v0, 2
.LC4:
/* 00C4 */ lw     $v0, 0x100($a0)
/* 00C8 */ addiu  $v1, $v1, 0x4
/* 00CC */ slt    $at, $v1, $a1
/* 00D0 */ lh     $t6, 0x44($v0)
/* 00D4 */ bne    $a2, $t6, .LE0
/* 00D8 */ nop
/* 00DC */ or     $a3, $a2, $zero
.LE0:
/* 00E0 */ bnez   $at, .LC4
/* 00E4 */ addiu  $a0, $a0, 0x4
.LE8:
/* 00E8 */ beql   $a3, $zero, .L16C
/* 00EC */ lbu    $t2, 0xAF($s0)
/* 00F0 */ lbu    $t7, 0xAF($s0)
/* 00F4 */ andi   $t8, $t7, 0xFFF7
/* 00F8 */ andi   $t9, $t8, 0xFF
/* 00FC */ andi   $t0, $t9, 0x1
/* 0100 */ beqz   $t0, .L174
/* 0104 */ sb     $t8, 0xAF($s0)
/* 0108 */ lw     $t1, 0xDC($s0)
/* 010C */ addiu  $at, $zero, 0xE
/* 0110 */ bne    $t1, $at, .L134
/* 0114 */ nop
/* 0118 */ lw     $t9, GOT_func_80014670($gp)
/* 011C */ addiu  $a0, $zero, 0x3EB
/* 0120 */ addiu  $a1, $zero, 0x1
/* 0124 */ jalr   $t9
/* 0128 */ nop
/* 012C */ b      .L14C
/* 0130 */ lw     $gp, 0x18($sp)
.L134:
/* 0134 */ lw     $t9, GOT_func_80014670($gp)
/* 0138 */ addiu  $a0, $zero, 0x886
/* 013C */ addiu  $a1, $zero, 0x1
/* 0140 */ jalr   $t9
/* 0144 */ nop
/* 0148 */ lw     $gp, 0x18($sp)
.L14C:
/* 014C */ lw     $t9, GOT_func_8001125C($gp)
/* 0150 */ or     $a0, $zero, $zero
/* 0154 */ ori    $a1, $zero, 0x8000
/* 0158 */ jalr   $t9
/* 015C */ nop
/* 0160 */ b      .L174
/* 0164 */ lw     $gp, 0x18($sp)
/* 0168 */ lbu    $t2, 0xAF($s0)
.L16C:
/* 016C */ ori    $t3, $t2, 0x8
/* 0170 */ sb     $t3, 0xAF($s0)
.L174:
/* 0174 */ lw     $ra, 0x1C($sp)
/* 0178 */ lw     $s0, 0x14($sp)
/* 017C */ addiu  $sp, $sp, 0x20
/* 0180 */ jr     $ra
/* 0184 */ nop

# export 2
glabel SHswaplift_update
/* 0188 */ sw     $a0, 0x0($sp)
/* 018C */ jr     $ra
/* 0190 */ nop

# export 3
glabel SHswaplift_print
/* 0194 */ lui    $gp, 0x0
/* 0198 */ ori    $gp, $gp, 0x0
/* 019C */ nop
/* 01A0 */ addiu  $sp, $sp, -0x28
/* 01A4 */ sw     $ra, 0x24($sp)
/* 01A8 */ sw     $gp, 0x20($sp)
/* 01AC */ lb     $t6, 0x3F($sp)
/* 01B0 */ lw     $t7, 0x38($sp)
/* 01B4 */ lui    $at, 0x3F80
/* 01B8 */ beql   $t6, $zero, .L1DC
/* 01BC */ lw     $ra, 0x24($sp)
/* 01C0 */ lw     $t9, GOT_func_80035000($gp)
/* 01C4 */ mtc1   $at, $f18
/* 01C8 */ sw     $t7, 0x10($sp)
/* 01CC */ jalr   $t9
/* 01D0 */ swc1   $f18, 0x14($sp)
/* 01D4 */ lw     $gp, 0x20($sp)
/* 01D8 */ lw     $ra, 0x24($sp)
.L1DC:
/* 01DC */ addiu  $sp, $sp, 0x28
/* 01E0 */ jr     $ra
/* 01E4 */ nop

# export 4
glabel SHswaplift_free
/* 01E8 */ sw     $a0, 0x0($sp)
/* 01EC */ sw     $a1, 0x4($sp)
/* 01F0 */ jr     $ra
/* 01F4 */ nop

# export 5
glabel SHswaplift_getModelFlags
/* 01F8 */ sw     $a0, 0x0($sp)
/* 01FC */ or     $v0, $zero, $zero
/* 0200 */ jr     $ra
/* 0204 */ nop

# export 6
glabel SHswaplift_getStateSize
/* 0208 */ sw     $a0, 0x0($sp)
/* 020C */ sw     $a1, 0x4($sp)
/* 0210 */ or     $v0, $zero, $zero
/* 0214 */ jr     $ra
/* 0218 */ nop
/* 021C */ nop
