# DLL 498 (id 0x8121): NWanimice (objects: NWanimice1, NWanimice2, NWanimice3)
# text 0x130, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   NWanimice_ctor
dll_dtor   NWanimice_dtor
dll_export NWanimice_setup  # 0
dll_export NWanimice_control  # 1
dll_export NWanimice_update  # 2
dll_export NWanimice_print  # 3
dll_export NWanimice_free  # 4
dll_export NWanimice_getModelFlags  # 5
dll_export NWanimice_getStateSize  # 6
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import objFreeObjectType, 0x14
dll_gp_relocs
    .word NWanimice_setup
    .word NWanimice_free
dll_data_relocs
dll_got_end

dll_text

glabel NWanimice_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel NWanimice_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel NWanimice_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x24($sp)
/* 0034 */ sw     $a2, 0x28($sp)
/* 0038 */ lw     $t6, GOT_text($gp)
/* 003C */ lhu    $t7, 0xB0($a0)
/* 0040 */ addiu  $a1, $zero, 0x3E
/* 0044 */ addiu  $t6, $t6, %lo(NWanimice_emptySeqCallback)
/* 0048 */ ori    $t8, $t7, 0x6000
/* 004C */ sw     $t6, 0xBC($a0)
/* 0050 */ sh     $t8, 0xB0($a0)
/* 0054 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0058 */ jalr   $t9
/* 005C */ nop
/* 0060 */ lw     $gp, 0x18($sp)
/* 0064 */ lw     $ra, 0x1C($sp)
/* 0068 */ addiu  $sp, $sp, 0x20
/* 006C */ jr     $ra
/* 0070 */ nop

# export 1
glabel NWanimice_control
/* 0074 */ sw     $a0, 0x0($sp)
/* 0078 */ jr     $ra
/* 007C */ nop

# export 2
glabel NWanimice_update
/* 0080 */ sw     $a0, 0x0($sp)
/* 0084 */ jr     $ra
/* 0088 */ nop

# export 3
glabel NWanimice_print
/* 008C */ sw     $a0, 0x0($sp)
/* 0090 */ sw     $a1, 0x4($sp)
/* 0094 */ sw     $a2, 0x8($sp)
/* 0098 */ sw     $a3, 0xC($sp)
/* 009C */ jr     $ra
/* 00A0 */ nop

# export 4
glabel NWanimice_free
/* 00A4 */ lui    $gp, 0x0
/* 00A8 */ ori    $gp, $gp, 0x0
/* 00AC */ nop
/* 00B0 */ addiu  $sp, $sp, -0x20
/* 00B4 */ sw     $ra, 0x1C($sp)
/* 00B8 */ sw     $gp, 0x18($sp)
/* 00BC */ sw     $a1, 0x24($sp)
/* 00C0 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 00C4 */ addiu  $a1, $zero, 0x3E
/* 00C8 */ jalr   $t9
/* 00CC */ nop
/* 00D0 */ lw     $gp, 0x18($sp)
/* 00D4 */ lw     $ra, 0x1C($sp)
/* 00D8 */ addiu  $sp, $sp, 0x20
/* 00DC */ jr     $ra
/* 00E0 */ nop

# export 5
glabel NWanimice_getModelFlags
/* 00E4 */ sw     $a0, 0x0($sp)
/* 00E8 */ or     $v0, $zero, $zero
/* 00EC */ jr     $ra
/* 00F0 */ nop

# export 6
glabel NWanimice_getStateSize
/* 00F4 */ sw     $a0, 0x0($sp)
/* 00F8 */ sw     $a1, 0x4($sp)
/* 00FC */ or     $v0, $zero, $zero
/* 0100 */ jr     $ra
/* 0104 */ nop

# same code as dll335_func_B48
glabel NWanimice_emptySeqCallback
/* 0108 */ sw     $a0, 0x0($sp)
/* 010C */ sw     $a1, 0x4($sp)
/* 0110 */ sw     $a2, 0x8($sp)
/* 0114 */ sw     $a3, 0xC($sp)
/* 0118 */ or     $v0, $zero, $zero
/* 011C */ jr     $ra
/* 0120 */ nop
/* 0124 */ nop
/* 0128 */ nop
/* 012C */ nop
