# DLL 465 (id 0x8100): CCdockdoor1 (objects: CCdockdoor1, CCdockdoor2)
# text 0x130, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CCdockdoor1_ctor
dll_dtor   CCdockdoor1_dtor
dll_export CCdockdoor1_setup  # 0
dll_export CCdockdoor1_control  # 1
dll_export CCdockdoor1_update  # 2
dll_export CCdockdoor1_print  # 3
dll_export CCdockdoor1_free  # 4
dll_export CCdockdoor1_getModelFlags  # 5
dll_export CCdockdoor1_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import func_800267A4, 0x14
dll_gp_relocs
    .word CCdockdoor1_control
dll_data_relocs
dll_got_end

dll_text

glabel CCdockdoor1_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CCdockdoor1_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CCdockdoor1_setup
/* 0018 */ sw     $a2, 0x8($sp)
/* 001C */ lb     $t6, 0x18($a1)
/* 0020 */ lhu    $t8, 0xB0($a0)
/* 0024 */ sll    $t7, $t6, 8
/* 0028 */ ori    $t9, $t8, 0x6000
/* 002C */ sh     $t7, 0x0($a0)
/* 0030 */ sh     $t9, 0xB0($a0)
/* 0034 */ jr     $ra
/* 0038 */ nop

# export 1
glabel CCdockdoor1_control
/* 003C */ lui    $gp, 0x0
/* 0040 */ ori    $gp, $gp, 0x0
/* 0044 */ nop
/* 0048 */ addiu  $sp, $sp, -0x28
/* 004C */ sw     $ra, 0x1C($sp)
/* 0050 */ sw     $gp, 0x18($sp)
/* 0054 */ or     $a1, $a0, $zero
/* 0058 */ lw     $v0, 0x4C($a1)
/* 005C */ lw     $t9, GOT_func_800147EC($gp)
/* 0060 */ lw     $v1, 0xB8($a1)
/* 0064 */ lh     $a0, 0x1E($v0)
/* 0068 */ sw     $a1, 0x28($sp)
/* 006C */ jalr   $t9
/* 0070 */ sw     $v1, 0x24($sp)
/* 0074 */ lw     $v1, 0x24($sp)
/* 0078 */ lw     $gp, 0x18($sp)
/* 007C */ lw     $a1, 0x28($sp)
/* 0080 */ andi   $t6, $v0, 0xFF
/* 0084 */ addiu  $at, $zero, 0x1
/* 0088 */ bne    $t6, $at, .LBC
/* 008C */ sb     $v0, 0x0($v1)
/* 0090 */ lh     $t7, 0x6($a1)
/* 0094 */ lhu    $t9, 0xB0($a1)
/* 0098 */ or     $a0, $a1, $zero
/* 009C */ ori    $t8, $t7, 0x4000
/* 00A0 */ ori    $t0, $t9, 0x8000
/* 00A4 */ sh     $t8, 0x6($a1)
/* 00A8 */ sh     $t0, 0xB0($a1)
/* 00AC */ lw     $t9, GOT_func_800267A4($gp)
/* 00B0 */ jalr   $t9
/* 00B4 */ nop
/* 00B8 */ lw     $gp, 0x18($sp)
.LBC:
/* 00BC */ lw     $ra, 0x1C($sp)
/* 00C0 */ addiu  $sp, $sp, 0x28
/* 00C4 */ jr     $ra
/* 00C8 */ nop

# export 2
glabel CCdockdoor1_update
/* 00CC */ sw     $a0, 0x0($sp)
/* 00D0 */ jr     $ra
/* 00D4 */ nop

# export 3
glabel CCdockdoor1_print
/* 00D8 */ sw     $a0, 0x0($sp)
/* 00DC */ sw     $a1, 0x4($sp)
/* 00E0 */ sw     $a2, 0x8($sp)
/* 00E4 */ sw     $a3, 0xC($sp)
/* 00E8 */ jr     $ra
/* 00EC */ nop

# export 4
glabel CCdockdoor1_free
/* 00F0 */ sw     $a0, 0x0($sp)
/* 00F4 */ sw     $a1, 0x4($sp)
/* 00F8 */ jr     $ra
/* 00FC */ nop

# export 5
glabel CCdockdoor1_getModelFlags
/* 0100 */ sw     $a0, 0x0($sp)
/* 0104 */ or     $v0, $zero, $zero
/* 0108 */ jr     $ra
/* 010C */ nop

# export 6
glabel CCdockdoor1_getStateSize
/* 0110 */ sw     $a0, 0x0($sp)
/* 0114 */ sw     $a1, 0x4($sp)
/* 0118 */ addiu  $v0, $zero, 0x1
/* 011C */ jr     $ra
/* 0120 */ nop
/* 0124 */ nop
/* 0128 */ nop
/* 012C */ nop
