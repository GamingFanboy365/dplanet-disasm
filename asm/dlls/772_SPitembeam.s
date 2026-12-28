# DLL 772 (id 0x8233): SPitembeam (objects: SPitembeam)
# text 0x1D0, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   SPitembeam_ctor
dll_dtor   SPitembeam_dtor
dll_export SPitembeam_setup  # 0
dll_export SPitembeam_control  # 1
dll_export SPitembeam_update  # 2
dll_export SPitembeam_print  # 3
dll_export SPitembeam_free  # 4
dll_export SPitembeam_getModelFlags  # 5
dll_export SPitembeam_getStateSize  # 6
dll_header_end

dll_got
got_import objFindNearestInGroup, 0x10
got_import objFindTexture, 0x14
dll_gp_relocs
    .word SPitembeam_setup
    .word SPitembeam_control
dll_data_relocs
dll_got_end

dll_text

glabel SPitembeam_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SPitembeam_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SPitembeam_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a1, 0x2C($sp)
/* 002C */ or     $a1, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ sw     $a2, 0x30($sp)
/* 0040 */ lw     $at, GOT_ro($gp)
/* 0044 */ addiu  $a0, $zero, 0xA
/* 0048 */ addiu  $a2, $sp, 0x24
/* 004C */ lwc1   $f4, %lo(ro_0)($at)
/* 0050 */ swc1   $f4, 0x24($sp)
/* 0054 */ lhu    $t6, 0xB0($a1)
/* 0058 */ ori    $t7, $t6, 0x6000
/* 005C */ sh     $t7, 0xB0($a1)
/* 0060 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0064 */ sw     $a1, 0x28($sp)
/* 0068 */ jalr   $t9
/* 006C */ nop
/* 0070 */ lw     $a1, 0x28($sp)
/* 0074 */ lw     $gp, 0x18($sp)
/* 0078 */ sw     $v0, 0xDC($a1)
/* 007C */ lw     $ra, 0x1C($sp)
/* 0080 */ jr     $ra
/* 0084 */ addiu  $sp, $sp, 0x28

# export 1
glabel SPitembeam_control
/* 0088 */ lui    $gp, 0x0
/* 008C */ ori    $gp, $gp, 0x0
/* 0090 */ nop
/* 0094 */ addiu  $sp, $sp, -0x30
/* 0098 */ sw     $ra, 0x1C($sp)
/* 009C */ sw     $gp, 0x18($sp)
/* 00A0 */ or     $a3, $a0, $zero
/* 00A4 */ lw     $v1, 0x4C($a3)
/* 00A8 */ lw     $a0, 0xDC($a3)
/* 00AC */ lh     $a1, 0x1A($v1)
/* 00B0 */ sw     $a3, 0x30($sp)
/* 00B4 */ sw     $v1, 0x20($sp)
/* 00B8 */ sw     $a0, 0x24($sp)
/* 00BC */ lw     $t6, 0x68($a0)
/* 00C0 */ lw     $t7, 0x0($t6)
/* 00C4 */ lw     $t9, 0x28($t7)
/* 00C8 */ jalr   $t9
/* 00CC */ nop
/* 00D0 */ lw     $gp, 0x18($sp)
/* 00D4 */ lw     $v1, 0x20($sp)
/* 00D8 */ lw     $a0, 0x24($sp)
/* 00DC */ beqz   $v0, .L10C
/* 00E0 */ lw     $a3, 0x30($sp)
/* 00E4 */ lh     $a1, 0x1A($v1)
/* 00E8 */ sw     $a3, 0x30($sp)
/* 00EC */ lw     $t8, 0x68($a0)
/* 00F0 */ lw     $t0, 0x0($t8)
/* 00F4 */ lw     $t9, 0x2C($t0)
/* 00F8 */ jalr   $t9
/* 00FC */ nop
/* 0100 */ lw     $gp, 0x18($sp)
/* 0104 */ beqz   $v0, .L124
/* 0108 */ lw     $a3, 0x30($sp)
.L10C:
/* 010C */ lh     $t1, 0x6($a3)
/* 0110 */ lhu    $t3, 0xB0($a3)
/* 0114 */ ori    $t2, $t1, 0x4000
/* 0118 */ ori    $t4, $t3, 0x8000
/* 011C */ sh     $t2, 0x6($a3)
/* 0120 */ sh     $t4, 0xB0($a3)
.L124:
/* 0124 */ lw     $t9, GOT_objFindTexture($gp)
/* 0128 */ or     $a0, $a3, $zero
/* 012C */ or     $a1, $zero, $zero
/* 0130 */ jalr   $t9
/* 0134 */ or     $a2, $zero, $zero
/* 0138 */ beqz   $v0, .L160
/* 013C */ lw     $gp, 0x18($sp)
/* 0140 */ lh     $t5, 0x8($v0)
/* 0144 */ addiu  $t6, $t5, 0x8
/* 0148 */ sh     $t6, 0x8($v0)
/* 014C */ lh     $v1, 0x8($v0)
/* 0150 */ slti   $at, $v1, 0x401
/* 0154 */ bnez   $at, .L160
/* 0158 */ addiu  $t7, $v1, -0x400
/* 015C */ sh     $t7, 0x8($v0)
.L160:
/* 0160 */ lw     $ra, 0x1C($sp)
/* 0164 */ addiu  $sp, $sp, 0x30
/* 0168 */ jr     $ra
/* 016C */ nop

# export 2
glabel SPitembeam_update
/* 0170 */ sw     $a0, 0x0($sp)
/* 0174 */ jr     $ra
/* 0178 */ nop

# export 3
glabel SPitembeam_print
/* 017C */ sw     $a0, 0x0($sp)
/* 0180 */ sw     $a1, 0x4($sp)
/* 0184 */ sw     $a2, 0x8($sp)
/* 0188 */ sw     $a3, 0xC($sp)
/* 018C */ jr     $ra
/* 0190 */ nop

# export 4
glabel SPitembeam_free
/* 0194 */ sw     $a0, 0x0($sp)
/* 0198 */ sw     $a1, 0x4($sp)
/* 019C */ jr     $ra
/* 01A0 */ nop

# export 5
glabel SPitembeam_getModelFlags
/* 01A4 */ sw     $a0, 0x0($sp)
/* 01A8 */ or     $v0, $zero, $zero
/* 01AC */ jr     $ra
/* 01B0 */ nop

# export 6
glabel SPitembeam_getStateSize
/* 01B4 */ sw     $a0, 0x0($sp)
/* 01B8 */ sw     $a1, 0x4($sp)
/* 01BC */ or     $v0, $zero, $zero
/* 01C0 */ jr     $ra
/* 01C4 */ nop
/* 01C8 */ nop
/* 01CC */ nop

dll_rodata
ro_0:
    .word 0x461C4000  # 10000f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
