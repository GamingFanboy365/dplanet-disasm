# DLL 378 (id 0x80A9): CFScalesGalleon (objects: CFScalesGalleon)
# text 0x1D0, rodata 0x0, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   CFScalesGalleon_ctor
dll_dtor   CFScalesGalleon_dtor
dll_export CFScalesGalleon_setup  # 0
dll_export CFScalesGalleon_control  # 1
dll_export CFScalesGalleon_update  # 2
dll_export CFScalesGalleon_print  # 3
dll_export CFScalesGalleon_free  # 4
dll_export CFScalesGalleon_getModelFlags  # 5
dll_export CFScalesGalleon_getStateSize  # 6
dll_header_end

dll_got
got_import D_8008C950, 0x10
dll_gp_relocs
    .word CFScalesGalleon_setup
    .word CFScalesGalleon_control
    .word CFScalesGalleon_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel CFScalesGalleon_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFScalesGalleon_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFScalesGalleon_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x10
/* 0028 */ sw     $a1, 0x14($sp)
/* 002C */ sw     $a2, 0x18($sp)
/* 0030 */ lw     $t7, GOT_data($gp)
/* 0034 */ addiu  $t6, $sp, 0x8
/* 0038 */ addiu  $t1, $zero, 0x1E
/* 003C */ addiu  $t7, $t7, %lo(data_0)
/* 0040 */ lw     $at, 0x0($t7)
/* 0044 */ lw     $t3, GOT_text($gp)
/* 0048 */ addiu  $t2, $zero, 0xFF
/* 004C */ sw     $at, 0x0($t6)
/* 0050 */ lhu    $at, 0x4($t7)
/* 0054 */ addiu  $t3, $t3, %lo(CFScalesGalleon_seqCallback)
/* 0058 */ sh     $at, 0x4($t6)
/* 005C */ lw     $v0, 0xB8($a0)
/* 0060 */ sw     $t1, 0x4($v0)
/* 0064 */ lhu    $t4, 0xB0($a0)
/* 0068 */ sb     $t2, 0x37($a0)
/* 006C */ sw     $t3, 0xBC($a0)
/* 0070 */ ori    $t5, $t4, 0x4000
/* 0074 */ sh     $t5, 0xB0($a0)
/* 0078 */ jr     $ra
/* 007C */ addiu  $sp, $sp, 0x10

# export 1
glabel CFScalesGalleon_control
/* 0080 */ lui    $gp, 0x0
/* 0084 */ ori    $gp, $gp, 0x0
/* 0088 */ nop
/* 008C */ lw     $v0, 0xB8($a0)
/* 0090 */ lw     $v1, 0x4($v0)
/* 0094 */ beqz   $v1, .LB4
/* 0098 */ nop
/* 009C */ lw     $t6, GOT_D_8008C950($gp)
/* 00A0 */ lbu    $t6, 0x0($t6)
/* 00A4 */ subu   $t7, $v1, $t6
/* 00A8 */ bgtz   $t7, .LB4
/* 00AC */ sw     $t7, 0x4($v0)
/* 00B0 */ sw     $zero, 0x4($v0)
.LB4:
/* 00B4 */ jr     $ra
/* 00B8 */ nop

# export 2
glabel CFScalesGalleon_update
/* 00BC */ lw     $v0, 0xB8($a0)
/* 00C0 */ lw     $v1, 0x4($v0)
/* 00C4 */ addiu  $v0, $zero, 0x1E
/* 00C8 */ beqz   $v1, .L110
/* 00CC */ subu   $t6, $v0, $v1
/* 00D0 */ sll    $t7, $t6, 8
/* 00D4 */ subu   $t7, $t7, $t6
/* 00D8 */ div    $zero, $t7, $v0
/* 00DC */ mflo   $t8
/* 00E0 */ sb     $t8, 0x36($a0)
/* 00E4 */ bnez   $v0, .LF0
/* 00E8 */ nop
/* 00EC */ break  7
.LF0:
/* 00F0 */ addiu  $at, $zero, -0x1
/* 00F4 */ bne    $v0, $at, .L108
/* 00F8 */ lui    $at, 0x8000
/* 00FC */ bne    $t7, $at, .L108
/* 0100 */ nop
/* 0104 */ break  6
.L108:
/* 0108 */ jr     $ra
/* 010C */ nop
.L110:
/* 0110 */ addiu  $t9, $zero, 0xFF
/* 0114 */ sb     $t9, 0x36($a0)
/* 0118 */ jr     $ra
/* 011C */ nop

# export 3
glabel CFScalesGalleon_print
/* 0120 */ sw     $a0, 0x0($sp)
/* 0124 */ sw     $a1, 0x4($sp)
/* 0128 */ sw     $a2, 0x8($sp)
/* 012C */ sw     $a3, 0xC($sp)
/* 0130 */ jr     $ra
/* 0134 */ nop

# export 4
glabel CFScalesGalleon_free
/* 0138 */ sw     $a0, 0x0($sp)
/* 013C */ sw     $a1, 0x4($sp)
/* 0140 */ jr     $ra
/* 0144 */ nop

# export 5
glabel CFScalesGalleon_getModelFlags
/* 0148 */ sw     $a0, 0x0($sp)
/* 014C */ or     $v0, $zero, $zero
/* 0150 */ jr     $ra
/* 0154 */ nop

# export 6
glabel CFScalesGalleon_getStateSize
/* 0158 */ sw     $a0, 0x0($sp)
/* 015C */ sw     $a1, 0x4($sp)
/* 0160 */ addiu  $v0, $zero, 0x8
/* 0164 */ jr     $ra
/* 0168 */ nop

# shows it at the first event and counts its timer down
glabel CFScalesGalleon_seqCallback
/* 016C */ lui    $gp, 0x0
/* 0170 */ ori    $gp, $gp, 0x0
/* 0174 */ nop
/* 0178 */ sw     $a1, 0x4($sp)
/* 017C */ lbu    $t6, 0x98($a2)
/* 0180 */ lw     $v0, 0xB8($a0)
/* 0184 */ addiu  $t7, $zero, 0xFF
/* 0188 */ beql   $t6, $zero, .L198
/* 018C */ lw     $v1, 0x4($v0)
/* 0190 */ sb     $t7, 0x36($a0)
/* 0194 */ lw     $v1, 0x4($v0)
.L198:
/* 0198 */ beql   $v1, $zero, .L1BC
/* 019C */ or     $v0, $zero, $zero
/* 01A0 */ lw     $t8, GOT_D_8008C950($gp)
/* 01A4 */ lbu    $t8, 0x0($t8)
/* 01A8 */ subu   $t9, $v1, $t8
/* 01AC */ bgtz   $t9, .L1B8
/* 01B0 */ sw     $t9, 0x4($v0)
/* 01B4 */ sw     $zero, 0x4($v0)
.L1B8:
/* 01B8 */ or     $v0, $zero, $zero
.L1BC:
/* 01BC */ jr     $ra
/* 01C0 */ nop
/* 01C4 */ nop
/* 01C8 */ nop
/* 01CC */ nop

dll_data
data_0:
    .word 0x033D0337
    .word 0x00960000
    .word 0x00000000
    .word 0x00000000
