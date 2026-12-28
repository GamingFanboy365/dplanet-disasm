# DLL 72 (id 0x48): menu_picstrip (draws six textures (0x1EE-0x1F3, now all picture 0) as one strip; not in the menu table, never loaded)
# text 0x180, rodata 0x0, data 0x60, bss 0x0
.include "dll.inc"

dll_header 3, 1, 1
dll_ctor   menu_picstrip_ctor
dll_dtor   menu_picstrip_dtor
dll_export menuPicstripEmptyUpdate  # 0
dll_export menuPicstripEmptyExport1  # 1
dll_export menuPicstripDraw  # 2
dll_header_end

dll_got
got_import texLoad, 0x10
got_import texFreeTexture, 0x14
got_import texDrawRects, 0x18
dll_gp_relocs
    .word menu_picstrip_ctor
    .word menu_picstrip_dtor
    .word menuPicstripDraw
dll_data_relocs
dll_got_end

dll_text

glabel menu_picstrip_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x28
/* 0010 */ sw     $s2, 0x1C($sp)
/* 0014 */ addiu  $s2, $zero, -0x1
/* 0018 */ sw     $ra, 0x24($sp)
/* 001C */ sw     $gp, 0x20($sp)
/* 0020 */ sw     $s1, 0x18($sp)
/* 0024 */ sw     $s0, 0x14($sp)
/* 0028 */ sw     $a0, 0x28($sp)
/* 002C */ lw     $t6, GOT_data($gp)
/* 0030 */ or     $s1, $zero, $zero
/* 0034 */ lw     $t6, %lo(data_4)($t6)
/* 0038 */ beql   $s2, $t6, .L74
/* 003C */ lw     $ra, 0x24($sp)
/* 0040 */ lw     $s0, GOT_data($gp)
/* 0044 */ addiu  $s0, $s0, %lo(data_0)
.L48:
/* 0048 */ lw     $t9, GOT_texLoad($gp)
/* 004C */ addiu  $a0, $s1, 0x1EE
/* 0050 */ jalr   $t9
/* 0054 */ nop
/* 0058 */ lw     $t7, 0x10($s0)
/* 005C */ lw     $gp, 0x20($sp)
/* 0060 */ sw     $v0, 0x0($s0)
/* 0064 */ addiu  $s1, $s1, 0x1
/* 0068 */ bne    $s2, $t7, .L48
/* 006C */ addiu  $s0, $s0, 0xC
/* 0070 */ lw     $ra, 0x24($sp)
.L74:
/* 0074 */ lw     $s0, 0x14($sp)
/* 0078 */ lw     $s1, 0x18($sp)
/* 007C */ lw     $s2, 0x1C($sp)
/* 0080 */ jr     $ra
/* 0084 */ addiu  $sp, $sp, 0x28

glabel menu_picstrip_dtor
/* 0088 */ lui    $gp, 0x0
/* 008C */ ori    $gp, $gp, 0x0
/* 0090 */ nop
/* 0094 */ addiu  $sp, $sp, -0x28
/* 0098 */ sw     $s1, 0x1C($sp)
/* 009C */ addiu  $s1, $zero, -0x1
/* 00A0 */ sw     $ra, 0x24($sp)
/* 00A4 */ sw     $gp, 0x20($sp)
/* 00A8 */ sw     $s0, 0x18($sp)
/* 00AC */ sw     $a0, 0x28($sp)
/* 00B0 */ lw     $t6, GOT_data($gp)
/* 00B4 */ lw     $t6, %lo(data_4)($t6)
/* 00B8 */ beql   $s1, $t6, .LF0
/* 00BC */ lw     $ra, 0x24($sp)
/* 00C0 */ lw     $s0, GOT_data($gp)
/* 00C4 */ addiu  $s0, $s0, %lo(data_0)
.LC8:
/* 00C8 */ lw     $t9, GOT_texFreeTexture($gp)
/* 00CC */ lw     $a0, 0x0($s0)
/* 00D0 */ jalr   $t9
/* 00D4 */ nop
/* 00D8 */ lw     $t7, 0x10($s0)
/* 00DC */ lw     $gp, 0x20($sp)
/* 00E0 */ addiu  $s0, $s0, 0xC
/* 00E4 */ bne    $s1, $t7, .LC8
/* 00E8 */ nop
/* 00EC */ lw     $ra, 0x24($sp)
.LF0:
/* 00F0 */ lw     $s0, 0x18($sp)
/* 00F4 */ lw     $s1, 0x1C($sp)
/* 00F8 */ jr     $ra
/* 00FC */ addiu  $sp, $sp, 0x28

# export 0, called per frame: returns 0
# export 0
glabel menuPicstripEmptyUpdate
/* 0100 */ or     $v0, $zero, $zero
/* 0104 */ jr     $ra
/* 0108 */ nop

# does nothing
# export 1
glabel menuPicstripEmptyExport1
/* 010C */ jr     $ra
/* 0110 */ nop

# draws the list of textures from 0x1EE on as one picture at 160,160
# export 2
glabel menuPicstripDraw
/* 0114 */ lui    $gp, 0x0
/* 0118 */ ori    $gp, $gp, 0x0
/* 011C */ nop
/* 0120 */ addiu  $sp, $sp, -0x30
/* 0124 */ sw     $ra, 0x2C($sp)
/* 0128 */ sw     $gp, 0x28($sp)
/* 012C */ sw     $a1, 0x34($sp)
/* 0130 */ sw     $a2, 0x38($sp)
/* 0134 */ addiu  $t9, $zero, 0xFF
/* 0138 */ sw     $t9, 0x1C($sp)
/* 013C */ lw     $t9, GOT_texDrawRects($gp)
/* 0140 */ lw     $a1, GOT_data($gp)
/* 0144 */ addiu  $t6, $zero, 0xFF
/* 0148 */ addiu  $t7, $zero, 0xFF
/* 014C */ addiu  $t8, $zero, 0xFF
/* 0150 */ sw     $t8, 0x18($sp)
/* 0154 */ sw     $t7, 0x14($sp)
/* 0158 */ sw     $t6, 0x10($sp)
/* 015C */ addiu  $a2, $zero, 0xA0
/* 0160 */ addiu  $a3, $zero, 0xA0
/* 0164 */ jalr   $t9
/* 0168 */ addiu  $a1, $a1, %lo(data_0)
/* 016C */ lw     $gp, 0x28($sp)
/* 0170 */ lw     $ra, 0x2C($sp)
/* 0174 */ addiu  $sp, $sp, 0x30
/* 0178 */ jr     $ra
/* 017C */ nop

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
    .word 0xFFA3FFE0
    .word 0x00000000
    .word 0x00000000
    .word 0xFFC2FFE0
    .word 0x00000000
    .word 0x00000000
    .word 0xFFE1FFE0
    .word 0x00000000
    .word 0x00000000
    .word 0x0000FFE0
    .word 0x00000000
    .word 0x00000000
    .word 0x001FFFE0
    .word 0x00000000
    .word 0x00000000
    .word 0x003EFFE0
    .word 0x00000000
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
