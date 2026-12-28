# DLL 546 (id 0x8151): DIMBikeDoor (objects: DIMBikeDoor)
# text 0x140, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DIMBikeDoor_ctor
dll_dtor   DIMBikeDoor_dtor
dll_export DIMBikeDoor_setup  # 0
dll_export DIMBikeDoor_control  # 1
dll_export DIMBikeDoor_update  # 2
dll_export DIMBikeDoor_print  # 3
dll_export DIMBikeDoor_free  # 4
dll_export DIMBikeDoor_getModelFlags  # 5
dll_export DIMBikeDoor_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import func_80035000, 0x14
dll_gp_relocs
    .word DIMBikeDoor_setup
    .word DIMBikeDoor_print
dll_data_relocs
dll_got_end

dll_text

glabel DIMBikeDoor_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIMBikeDoor_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIMBikeDoor_setup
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
/* 0040 */ lw     $t6, 0x24($sp)
/* 0044 */ lw     $t9, GOT_func_800147EC($gp)
/* 0048 */ lh     $a0, 0x1E($t6)
/* 004C */ jalr   $t9
/* 0050 */ sw     $a2, 0x20($sp)
/* 0054 */ lw     $gp, 0x18($sp)
/* 0058 */ beqz   $v0, .L80
/* 005C */ lw     $a2, 0x20($sp)
/* 0060 */ lw     $t7, 0x24($sp)
/* 0064 */ addiu  $at, $zero, 0x2D
/* 0068 */ lh     $t8, 0x1A($t7)
/* 006C */ sll    $t9, $t8, 13
/* 0070 */ div    $zero, $t9, $at
/* 0074 */ mflo   $t0
/* 0078 */ sh     $t0, 0x2($a2)
/* 007C */ nop
.L80:
/* 0080 */ lhu    $t1, 0xB0($a2)
/* 0084 */ ori    $t2, $t1, 0xE000
/* 0088 */ sh     $t2, 0xB0($a2)
/* 008C */ lw     $ra, 0x1C($sp)
/* 0090 */ jr     $ra
/* 0094 */ addiu  $sp, $sp, 0x20

# export 1
glabel DIMBikeDoor_control
/* 0098 */ sw     $a0, 0x0($sp)
/* 009C */ jr     $ra
/* 00A0 */ nop

# export 2
glabel DIMBikeDoor_update
/* 00A4 */ sw     $a0, 0x0($sp)
/* 00A8 */ jr     $ra
/* 00AC */ nop

# export 3
glabel DIMBikeDoor_print
/* 00B0 */ lui    $gp, 0x0
/* 00B4 */ ori    $gp, $gp, 0x0
/* 00B8 */ nop
/* 00BC */ addiu  $sp, $sp, -0x28
/* 00C0 */ sw     $ra, 0x24($sp)
/* 00C4 */ sw     $gp, 0x20($sp)
/* 00C8 */ lb     $t6, 0x3F($sp)
/* 00CC */ lw     $t7, 0x38($sp)
/* 00D0 */ lui    $at, 0x3F80
/* 00D4 */ beql   $t6, $zero, .LF8
/* 00D8 */ lw     $ra, 0x24($sp)
/* 00DC */ lw     $t9, GOT_func_80035000($gp)
/* 00E0 */ mtc1   $at, $f18
/* 00E4 */ sw     $t7, 0x10($sp)
/* 00E8 */ jalr   $t9
/* 00EC */ swc1   $f18, 0x14($sp)
/* 00F0 */ lw     $gp, 0x20($sp)
/* 00F4 */ lw     $ra, 0x24($sp)
.LF8:
/* 00F8 */ addiu  $sp, $sp, 0x28
/* 00FC */ jr     $ra
/* 0100 */ nop

# export 4
glabel DIMBikeDoor_free
/* 0104 */ sw     $a0, 0x0($sp)
/* 0108 */ sw     $a1, 0x4($sp)
/* 010C */ jr     $ra
/* 0110 */ nop

# export 5
glabel DIMBikeDoor_getModelFlags
/* 0114 */ sw     $a0, 0x0($sp)
/* 0118 */ or     $v0, $zero, $zero
/* 011C */ jr     $ra
/* 0120 */ nop

# export 6
glabel DIMBikeDoor_getStateSize
/* 0124 */ sw     $a0, 0x0($sp)
/* 0128 */ sw     $a1, 0x4($sp)
/* 012C */ or     $v0, $zero, $zero
/* 0130 */ jr     $ra
/* 0134 */ nop
/* 0138 */ nop
/* 013C */ nop

dll_rodata
ro_0:
    .asciz "id %d angle %d\n"
    .balign 4
