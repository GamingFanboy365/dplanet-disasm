# DLL 323 (id 0x8072): waterfallContro (objects: waterfallContro)
# text 0xE0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   waterfallContro_ctor
dll_dtor   waterfallContro_dtor
dll_export waterfallContro_setup  # 0
dll_export waterfallContro_control  # 1
dll_export waterfallContro_update  # 2
dll_export waterfallContro_print  # 3
dll_export waterfallContro_free  # 4
dll_export waterfallContro_getModelFlags  # 5
dll_export waterfallContro_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_amsfx, 0x10
dll_gp_relocs
    .word waterfallContro_control
dll_data_relocs
dll_got_end

dll_text

glabel waterfallContro_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel waterfallContro_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel waterfallContro_setup
/* 0018 */ sw     $a1, 0x4($sp)
/* 001C */ sw     $a2, 0x8($sp)
/* 0020 */ lhu    $t6, 0xB0($a0)
/* 0024 */ ori    $t7, $t6, 0x2000
/* 0028 */ sh     $t7, 0xB0($a0)
/* 002C */ jr     $ra
/* 0030 */ nop

# export 1
glabel waterfallContro_control
/* 0034 */ lui    $gp, 0x0
/* 0038 */ ori    $gp, $gp, 0x0
/* 003C */ nop
/* 0040 */ addiu  $sp, $sp, -0x20
/* 0044 */ sw     $ra, 0x1C($sp)
/* 0048 */ sw     $gp, 0x18($sp)
/* 004C */ sw     $a0, 0x20($sp)
/* 0050 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0054 */ lw     $t6, 0x0($t6)
/* 0058 */ lw     $t7, 0x0($t6)
/* 005C */ lw     $t9, 0x4C($t7)  # gDLL_amsfx[18]
/* 0060 */ jalr   $t9
/* 0064 */ nop
/* 0068 */ lw     $gp, 0x18($sp)
/* 006C */ lw     $ra, 0x1C($sp)
/* 0070 */ addiu  $sp, $sp, 0x20
/* 0074 */ jr     $ra
/* 0078 */ nop

# export 2
glabel waterfallContro_update
/* 007C */ sw     $a0, 0x0($sp)
/* 0080 */ jr     $ra
/* 0084 */ nop

# export 3
glabel waterfallContro_print
/* 0088 */ sw     $a0, 0x0($sp)
/* 008C */ sw     $a1, 0x4($sp)
/* 0090 */ sw     $a2, 0x8($sp)
/* 0094 */ sw     $a3, 0xC($sp)
/* 0098 */ jr     $ra
/* 009C */ nop

# export 4
glabel waterfallContro_free
/* 00A0 */ sw     $a0, 0x0($sp)
/* 00A4 */ sw     $a1, 0x4($sp)
/* 00A8 */ jr     $ra
/* 00AC */ nop

# export 5
glabel waterfallContro_getModelFlags
/* 00B0 */ sw     $a0, 0x0($sp)
/* 00B4 */ or     $v0, $zero, $zero
/* 00B8 */ jr     $ra
/* 00BC */ nop

# export 6
glabel waterfallContro_getStateSize
/* 00C0 */ sw     $a0, 0x0($sp)
/* 00C4 */ sw     $a1, 0x4($sp)
/* 00C8 */ or     $v0, $zero, $zero
/* 00CC */ jr     $ra
/* 00D0 */ nop
/* 00D4 */ nop
/* 00D8 */ nop
/* 00DC */ nop
