# DLL 582 (id 0x8175): SB_SeqDoor (objects: SB_SeqDoor, SB_SeqDoor2, SB_DeckDoor3)
# text 0x120, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   SB_SeqDoor_ctor
dll_dtor   SB_SeqDoor_dtor
dll_export SB_SeqDoor_setup  # 0
dll_export SB_SeqDoor_control  # 1
dll_export SB_SeqDoor_update  # 2
dll_export SB_SeqDoor_print  # 3
dll_export SB_SeqDoor_free  # 4
dll_export SB_SeqDoor_getModelFlags  # 5
dll_export SB_SeqDoor_getStateSize  # 6
dll_header_end

dll_got
got_import objDrawModel, 0x10
dll_gp_relocs
    .word SB_SeqDoor_setup
    .word SB_SeqDoor_print
dll_data_relocs
dll_got_end

dll_text

glabel SB_SeqDoor_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SB_SeqDoor_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SB_SeqDoor_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lw     $t6, GOT_text($gp)
/* 002C */ addiu  $t6, $t6, %lo(SB_SeqDoor_seqCallback)
/* 0030 */ sw     $t6, 0xBC($a0)
/* 0034 */ lb     $t7, 0x18($a1)
/* 0038 */ sll    $t8, $t7, 8
/* 003C */ sh     $t8, 0x0($a0)
/* 0040 */ lb     $t9, 0x19($a1)
/* 0044 */ sltu   $t0, $zero, $t9
/* 0048 */ sb     $t0, 0xAD($a0)
/* 004C */ jr     $ra
/* 0050 */ nop

# export 1
glabel SB_SeqDoor_control
/* 0054 */ lbu    $t6, 0xAF($a0)
/* 0058 */ ori    $t7, $t6, 0x10
/* 005C */ sb     $t7, 0xAF($a0)
/* 0060 */ jr     $ra
/* 0064 */ nop

# export 2
glabel SB_SeqDoor_update
/* 0068 */ sw     $a0, 0x0($sp)
/* 006C */ jr     $ra
/* 0070 */ nop

# export 3
glabel SB_SeqDoor_print
/* 0074 */ lui    $gp, 0x0
/* 0078 */ ori    $gp, $gp, 0x0
/* 007C */ nop
/* 0080 */ addiu  $sp, $sp, -0x28
/* 0084 */ sw     $ra, 0x24($sp)
/* 0088 */ sw     $gp, 0x20($sp)
/* 008C */ lb     $t6, 0x3F($sp)
/* 0090 */ lw     $t7, 0x38($sp)
/* 0094 */ lui    $at, 0x3F80
/* 0098 */ beql   $t6, $zero, .LBC
/* 009C */ lw     $ra, 0x24($sp)
/* 00A0 */ lw     $t9, GOT_objDrawModel($gp)
/* 00A4 */ mtc1   $at, $f18
/* 00A8 */ sw     $t7, 0x10($sp)
/* 00AC */ jalr   $t9
/* 00B0 */ swc1   $f18, 0x14($sp)
/* 00B4 */ lw     $gp, 0x20($sp)
/* 00B8 */ lw     $ra, 0x24($sp)
.LBC:
/* 00BC */ addiu  $sp, $sp, 0x28
/* 00C0 */ jr     $ra
/* 00C4 */ nop

# export 4
glabel SB_SeqDoor_free
/* 00C8 */ sw     $a0, 0x0($sp)
/* 00CC */ sw     $a1, 0x4($sp)
/* 00D0 */ jr     $ra
/* 00D4 */ nop

# export 5
glabel SB_SeqDoor_getModelFlags
/* 00D8 */ sw     $a0, 0x0($sp)
/* 00DC */ or     $v0, $zero, $zero
/* 00E0 */ jr     $ra
/* 00E4 */ nop

# export 6
glabel SB_SeqDoor_getStateSize
/* 00E8 */ sw     $a0, 0x0($sp)
/* 00EC */ sw     $a1, 0x4($sp)
/* 00F0 */ or     $v0, $zero, $zero
/* 00F4 */ jr     $ra
/* 00F8 */ nop

# sequence callback; leaves bit 0 of the flags to itself, does nothing else
glabel SB_SeqDoor_seqCallback
/* 00FC */ sw     $a0, 0x0($sp)
/* 0100 */ sw     $a1, 0x4($sp)
/* 0104 */ sw     $a3, 0xC($sp)
/* 0108 */ addiu  $t6, $zero, -0x2
/* 010C */ sh     $t6, 0x7A($a2)
/* 0110 */ sb     $zero, 0x62($a2)
/* 0114 */ or     $v0, $zero, $zero
/* 0118 */ jr     $ra
/* 011C */ nop
