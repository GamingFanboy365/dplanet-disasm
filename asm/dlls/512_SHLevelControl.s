# DLL 512 (id 0x812F): SHLevelControl (objects: SHLevelControl)
# text 0x1C0, rodata 0x0, data 0x150, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   SHLevelControl_ctor
dll_dtor   SHLevelControl_dtor
dll_export SHLevelControl_setup  # 0
dll_export SHLevelControl_control  # 1
dll_export SHLevelControl_update  # 2
dll_export SHLevelControl_print  # 3
dll_export SHLevelControl_free  # 4
dll_export SHLevelControl_getModelFlags  # 5
dll_export SHLevelControl_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_newday, 0x10
dll_gp_relocs
    .word SHLevelControl_setup
    .word SHLevelControl_free
dll_data_relocs
dll_got_end

dll_text

glabel SHLevelControl_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SHLevelControl_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SHLevelControl_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $a1, 0x24($sp)
/* 002C */ or     $a1, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x20($sp)
/* 003C */ sw     $a2, 0x28($sp)
/* 0040 */ lhu    $t6, 0xB0($a1)
/* 0044 */ lw     $t8, GOT_gDLL_newday($gp)
/* 0048 */ addiu  $a0, $zero, 0x7
/* 004C */ ori    $t7, $t6, 0x6000
/* 0050 */ sh     $t7, 0xB0($a1)
/* 0054 */ lw     $t8, 0x0($t8)
/* 0058 */ lw     $t9, 0x0($t8)
/* 005C */ lw     $t9, 0x44($t9)  # gDLL_newday[16]
/* 0060 */ jalr   $t9
/* 0064 */ nop
/* 0068 */ lw     $gp, 0x18($sp)
/* 006C */ lw     $t0, GOT_gDLL_newday($gp)
/* 0070 */ lw     $a0, GOT_data($gp)
/* 0074 */ lw     $a1, GOT_data($gp)
/* 0078 */ lw     $t0, 0x0($t0)
/* 007C */ lw     $a2, GOT_data($gp)
/* 0080 */ lw     $a3, GOT_data($gp)
/* 0084 */ lw     $t1, 0x0($t0)
/* 0088 */ addiu  $a0, $a0, %lo(data_38)
/* 008C */ addiu  $a1, $a1, %lo(data_0)
/* 0090 */ lw     $t9, 0x4C($t1)  # gDLL_newday[18]
/* 0094 */ addiu  $a2, $a2, %lo(data_70)
/* 0098 */ addiu  $a3, $a3, %lo(data_A8)
/* 009C */ jalr   $t9
/* 00A0 */ nop
/* 00A4 */ lw     $gp, 0x18($sp)
/* 00A8 */ or     $a2, $zero, $zero
/* 00AC */ or     $a3, $zero, $zero
/* 00B0 */ lw     $t2, GOT_gDLL_newday($gp)
/* 00B4 */ lw     $a0, GOT_data($gp)
/* 00B8 */ lw     $a1, GOT_data($gp)
/* 00BC */ lw     $t2, 0x0($t2)
/* 00C0 */ addiu  $a0, $a0, %lo(data_E0)
/* 00C4 */ addiu  $a1, $a1, %lo(data_118)
/* 00C8 */ lw     $t3, 0x0($t2)
/* 00CC */ lw     $t9, 0x50($t3)  # gDLL_newday[19]
/* 00D0 */ jalr   $t9
/* 00D4 */ nop
/* 00D8 */ lw     $gp, 0x18($sp)
/* 00DC */ addiu  $a0, $zero, 0x1
/* 00E0 */ addiu  $a1, $zero, 0xF4
/* 00E4 */ lw     $t4, GOT_gDLL_newday($gp)
/* 00E8 */ or     $a2, $zero, $zero
/* 00EC */ or     $a3, $zero, $zero
/* 00F0 */ lw     $t4, 0x0($t4)
/* 00F4 */ lw     $t5, 0x0($t4)
/* 00F8 */ lw     $t9, 0x54($t5)  # gDLL_newday[20]
/* 00FC */ jalr   $t9
/* 0100 */ nop
/* 0104 */ lw     $gp, 0x18($sp)
/* 0108 */ lw     $ra, 0x1C($sp)
/* 010C */ addiu  $sp, $sp, 0x20
/* 0110 */ jr     $ra
/* 0114 */ nop

# export 1
glabel SHLevelControl_control
/* 0118 */ sw     $a0, 0x0($sp)
/* 011C */ jr     $ra
/* 0120 */ nop

# export 2
glabel SHLevelControl_update
/* 0124 */ sw     $a0, 0x0($sp)
/* 0128 */ jr     $ra
/* 012C */ nop

# export 3
glabel SHLevelControl_print
/* 0130 */ sw     $a0, 0x0($sp)
/* 0134 */ sw     $a1, 0x4($sp)
/* 0138 */ sw     $a2, 0x8($sp)
/* 013C */ sw     $a3, 0xC($sp)
/* 0140 */ jr     $ra
/* 0144 */ nop

# export 4
glabel SHLevelControl_free
/* 0148 */ lui    $gp, 0x0
/* 014C */ ori    $gp, $gp, 0x0
/* 0150 */ nop
/* 0154 */ addiu  $sp, $sp, -0x20
/* 0158 */ sw     $ra, 0x1C($sp)
/* 015C */ sw     $gp, 0x18($sp)
/* 0160 */ sw     $a0, 0x20($sp)
/* 0164 */ sw     $a1, 0x24($sp)
/* 0168 */ lw     $t6, GOT_gDLL_newday($gp)
/* 016C */ or     $a0, $zero, $zero
/* 0170 */ lw     $t6, 0x0($t6)
/* 0174 */ lw     $t7, 0x0($t6)
/* 0178 */ lw     $t9, 0x44($t7)  # gDLL_newday[16]
/* 017C */ jalr   $t9
/* 0180 */ nop
/* 0184 */ lw     $gp, 0x18($sp)
/* 0188 */ lw     $ra, 0x1C($sp)
/* 018C */ addiu  $sp, $sp, 0x20
/* 0190 */ jr     $ra
/* 0194 */ nop

# export 5
glabel SHLevelControl_getModelFlags
/* 0198 */ sw     $a0, 0x0($sp)
/* 019C */ or     $v0, $zero, $zero
/* 01A0 */ jr     $ra
/* 01A4 */ nop

# export 6
glabel SHLevelControl_getStateSize
/* 01A8 */ sw     $a0, 0x0($sp)
/* 01AC */ sw     $a1, 0x4($sp)
/* 01B0 */ or     $v0, $zero, $zero
/* 01B4 */ jr     $ra
/* 01B8 */ nop
/* 01BC */ nop

dll_data
data_0:
    .word 0x00610061
    .word 0x00610061
    .word 0x01B601B9
    .word 0x01BC01BC
    .word 0x01B60061
    .word 0x00610061
    .word 0x00610061
    .word 0x01B901BF
    .word 0x01BF01BF
    .word 0x01B60061
    .word 0x00610061
    .word 0x00610061
    .word 0x01B60061
    .word 0x00610061
data_38:
    .word 0x005F005F
    .word 0x005F005F
    .word 0x01B501B8
    .word 0x01BB01BB
    .word 0x01B5005F
    .word 0x005F005F
    .word 0x005F005F
    .word 0x005F01BE
    .word 0x01BE01BE
    .word 0x01B5005F
    .word 0x005F005F
    .word 0x005F005F
    .word 0x005F005F
    .word 0x005F005F
data_70:
    .word 0x00600060
    .word 0x00600060
    .word 0x01B701BA
    .word 0x01BD01BD
    .word 0x01B70060
    .word 0x00600060
    .word 0x00600060
    .word 0x01BA01C0
    .word 0x01C001C0
    .word 0x01B70060
    .word 0x00600060
    .word 0x00600060
    .word 0x01B70060
    .word 0x00600060
data_A8:
    .word 0x01C301C3
    .word 0x01C301C3
    .word 0x01C301C3
    .word 0x01C301A8
    .word 0x01C301C3
    .word 0x01C301C3
    .word 0x01C301C3
    .word 0x01C301C3
    .word 0x01A801A8
    .word 0x01C301C3
    .word 0x01C301C3
    .word 0x01C301C3
    .word 0x01C301C3
    .word 0x01C301C3
data_E0:
    .word 0x01910191
    .word 0x01910191
    .word 0x01910191
    .word 0x01910191
    .word 0x01910191
    .word 0x01910191
    .word 0x01910191
    .word 0x01910191
    .word 0x01910191
    .word 0x01910191
    .word 0x01910191
    .word 0x01910191
    .word 0x01910191
    .word 0x01910191
data_118:
    .word 0x01920192
    .word 0x01920192
    .word 0x01920192
    .word 0x01920192
    .word 0x01920192
    .word 0x01920192
    .word 0x01920192
    .word 0x01920192
    .word 0x01920192
    .word 0x01920192
    .word 0x01920192
    .word 0x01920192
    .word 0x01920192
    .word 0x01920192
