# DLL 23 (id 0x17): unk
# text 0xA0, rodata 0x0, data 0x0, bss 0x10
.include "dll.inc"

dll_header 8, 1, 0
dll_ctor   dll23_ctor
dll_dtor   dll23_dtor
dll_export dll23EmptyExport0  # 0
dll_export dll23EmptyExport1  # 1
dll_export dll23EmptyExport2  # 2
dll_export dll23ReturnZeroExport3  # 3
dll_export dll23EmptyExport4  # 4
dll_export dll23EmptyExport5  # 5
dll_export dll23SetUnusedValue  # 6
dll_export dll23EmptyExport7  # 7
dll_header_end

dll_got
dll_gp_relocs
    .word dll23SetUnusedValue
dll_data_relocs
dll_got_end

dll_text

glabel dll23_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel dll23_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# does nothing
# export 2
glabel dll23EmptyExport2
/* 0018 */ sw     $a0, 0x0($sp)
/* 001C */ jr     $ra
/* 0020 */ nop

# does nothing
# export 0
glabel dll23EmptyExport0
/* 0024 */ sw     $a0, 0x0($sp)
/* 0028 */ jr     $ra
/* 002C */ nop

# does nothing
# export 1
glabel dll23EmptyExport1
/* 0030 */ sw     $a0, 0x0($sp)
/* 0034 */ jr     $ra
/* 0038 */ nop

# returns 0
# export 3
glabel dll23ReturnZeroExport3
/* 003C */ sw     $a0, 0x0($sp)
/* 0040 */ or     $v0, $zero, $zero
/* 0044 */ jr     $ra
/* 0048 */ nop

# does nothing; SB_Cloudrunner and SB_ShipShadow still call it with (0, 100, 10) and (0, 30, 80)
# export 4
glabel dll23EmptyExport4
/* 004C */ sw     $a0, 0x0($sp)
/* 0050 */ sw     $a1, 0x4($sp)
/* 0054 */ sw     $a2, 0x8($sp)
/* 0058 */ jr     $ra
/* 005C */ nop

# does nothing
# export 5
glabel dll23EmptyExport5
/* 0060 */ sw     $a0, 0x0($sp)
/* 0064 */ jr     $ra
/* 0068 */ nop

# sets a variable to 3 that nothing reads
# export 6
glabel dll23SetUnusedValue
/* 006C */ lui    $gp, 0x0
/* 0070 */ ori    $gp, $gp, 0x0
/* 0074 */ nop
/* 0078 */ lw     $at, GOT_bss($gp)
/* 007C */ addiu  $t6, $zero, 0x3
/* 0080 */ sw     $t6, %lo(bss_0)($at)
/* 0084 */ jr     $ra
/* 0088 */ nop

# does nothing
# export 7
glabel dll23EmptyExport7
/* 008C */ sw     $a0, 0x0($sp)
/* 0090 */ jr     $ra
/* 0094 */ nop
/* 0098 */ nop
/* 009C */ nop

dll_bss
bss_0: .space 0x10
