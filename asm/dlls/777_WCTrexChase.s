# DLL 777 (id 0x8238): WCTrexChase (objects: WCTrexChase)
# text 0xD0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   WCTrexChase_ctor
dll_dtor   WCTrexChase_dtor
dll_export WCTrexChase_setup  # 0
dll_export WCTrexChase_control  # 1
dll_export WCTrexChase_update  # 2
dll_export WCTrexChase_print  # 3
dll_export WCTrexChase_free  # 4
dll_export WCTrexChase_getModelFlags  # 5
dll_export WCTrexChase_getStateSize  # 6
dll_header_end

dll_got
got_import func_80035000, 0x10
dll_gp_relocs
    .word WCTrexChase_print
dll_data_relocs
dll_got_end

dll_text

glabel WCTrexChase_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WCTrexChase_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WCTrexChase_setup
/* 0018 */ sw     $a0, 0x0($sp)
/* 001C */ sw     $a1, 0x4($sp)
/* 0020 */ sw     $a2, 0x8($sp)
/* 0024 */ jr     $ra
/* 0028 */ nop

# export 1
glabel WCTrexChase_control
/* 002C */ sw     $a0, 0x0($sp)
/* 0030 */ jr     $ra
/* 0034 */ nop

# export 2
glabel WCTrexChase_update
/* 0038 */ sw     $a0, 0x0($sp)
/* 003C */ jr     $ra
/* 0040 */ nop

# export 3
glabel WCTrexChase_print
/* 0044 */ lui    $gp, 0x0
/* 0048 */ ori    $gp, $gp, 0x0
/* 004C */ nop
/* 0050 */ addiu  $sp, $sp, -0x28
/* 0054 */ sw     $ra, 0x24($sp)
/* 0058 */ sw     $gp, 0x20($sp)
/* 005C */ lb     $t6, 0x3F($sp)
/* 0060 */ lw     $t7, 0x38($sp)
/* 0064 */ lui    $at, 0x3F80
/* 0068 */ beql   $t6, $zero, .L8C
/* 006C */ lw     $ra, 0x24($sp)
/* 0070 */ lw     $t9, GOT_func_80035000($gp)
/* 0074 */ mtc1   $at, $f18
/* 0078 */ sw     $t7, 0x10($sp)
/* 007C */ jalr   $t9
/* 0080 */ swc1   $f18, 0x14($sp)
/* 0084 */ lw     $gp, 0x20($sp)
/* 0088 */ lw     $ra, 0x24($sp)
.L8C:
/* 008C */ addiu  $sp, $sp, 0x28
/* 0090 */ jr     $ra
/* 0094 */ nop

# export 4
glabel WCTrexChase_free
/* 0098 */ sw     $a0, 0x0($sp)
/* 009C */ sw     $a1, 0x4($sp)
/* 00A0 */ jr     $ra
/* 00A4 */ nop

# export 5
glabel WCTrexChase_getModelFlags
/* 00A8 */ sw     $a0, 0x0($sp)
/* 00AC */ or     $v0, $zero, $zero
/* 00B0 */ jr     $ra
/* 00B4 */ nop

# export 6
glabel WCTrexChase_getStateSize
/* 00B8 */ sw     $a0, 0x0($sp)
/* 00BC */ sw     $a1, 0x4($sp)
/* 00C0 */ or     $v0, $zero, $zero
/* 00C4 */ jr     $ra
/* 00C8 */ nop
/* 00CC */ nop
