# DLL 23 (id 0x17): empty23 (engine slot between subtitles and waterfx; gameInit loads it, mainChangeMap calls export 2, but every function is empty)
# text 0xA0, rodata 0x0, data 0x0, bss 0x10
.include "dll.inc"

dll_header 8, 1, 0
dll_ctor   empty23_ctor
dll_dtor   empty23_dtor
dll_export empty23EmptyExport0  # 0
dll_export empty23EmptyExport1  # 1
dll_export empty23EmptyExport2  # 2
dll_export empty23ReturnZeroExport3  # 3
dll_export empty23EmptyExport4  # 4
dll_export empty23EmptyExport5  # 5
dll_export empty23SetUnusedValue  # 6
dll_export empty23EmptyExport7  # 7
dll_header_end

dll_got
dll_gp_relocs
    .word empty23SetUnusedValue
dll_data_relocs
dll_got_end

dll_text

glabel empty23_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel empty23_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# does nothing
# export 2
glabel empty23EmptyExport2
/* 0018 */ sw     $a0, 0x0($sp)
/* 001C */ jr     $ra
/* 0020 */ nop

# does nothing
# export 0
glabel empty23EmptyExport0
/* 0024 */ sw     $a0, 0x0($sp)
/* 0028 */ jr     $ra
/* 002C */ nop

# does nothing
# export 1
glabel empty23EmptyExport1
/* 0030 */ sw     $a0, 0x0($sp)
/* 0034 */ jr     $ra
/* 0038 */ nop

# returns 0
# export 3
glabel empty23ReturnZeroExport3
/* 003C */ sw     $a0, 0x0($sp)
/* 0040 */ or     $v0, $zero, $zero
/* 0044 */ jr     $ra
/* 0048 */ nop

# does nothing; SB_Cloudrunner and SB_ShipShadow still call it with (0, 100, 10) and (0, 30, 80)
# export 4
glabel empty23EmptyExport4
/* 004C */ sw     $a0, 0x0($sp)
/* 0050 */ sw     $a1, 0x4($sp)
/* 0054 */ sw     $a2, 0x8($sp)
/* 0058 */ jr     $ra
/* 005C */ nop

# does nothing
# export 5
glabel empty23EmptyExport5
/* 0060 */ sw     $a0, 0x0($sp)
/* 0064 */ jr     $ra
/* 0068 */ nop

# sets a variable to 3 that nothing reads
# export 6
glabel empty23SetUnusedValue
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
glabel empty23EmptyExport7
/* 008C */ sw     $a0, 0x0($sp)
/* 0090 */ jr     $ra
/* 0094 */ nop
/* 0098 */ nop
/* 009C */ nop

dll_bss
bss_0: .space 0x10
