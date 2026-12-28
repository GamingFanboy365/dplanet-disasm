# DLL 19 (id 0x13): instruments (debug read-out of numbers on screen; the options menu has an INSTRUMENTS switch)
# text 0x120, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 3, 1, 0
dll_ctor   instruments_ctor
dll_dtor   instruments_dtor
dll_export instrumentsUpdate  # 0
dll_export instrumentsControl  # 1
dll_export instrumentsDraw  # 2
dll_header_end

dll_got
got_import gDLL_hud, 0x10
got_import D_800A7D94, 0x14
got_import fontFormatNumber, 0x18
dll_gp_relocs
    .word instrumentsUpdate
    .word instrumentsControl
    .word instrumentsDraw
dll_data_relocs
dll_got_end

dll_text

glabel instruments_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel instruments_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Calls hudUpdateMenus.
# export 0
glabel instrumentsUpdate
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ lw     $t6, GOT_gDLL_hud($gp)
/* 0034 */ lw     $t6, 0x0($t6)
/* 0038 */ lw     $t7, 0x0($t6)
/* 003C */ lw     $t9, 0x4($t7)  # gDLL_hud[0]
/* 0040 */ jalr   $t9
/* 0044 */ nop
/* 0048 */ lw     $gp, 0x18($sp)
/* 004C */ lw     $ra, 0x1C($sp)
/* 0050 */ addiu  $sp, $sp, 0x20
/* 0054 */ jr     $ra
/* 0058 */ nop

# Calls hudControl.
# export 1
glabel instrumentsControl
/* 005C */ lui    $gp, 0x0
/* 0060 */ ori    $gp, $gp, 0x0
/* 0064 */ nop
/* 0068 */ addiu  $sp, $sp, -0x20
/* 006C */ sw     $ra, 0x1C($sp)
/* 0070 */ sw     $gp, 0x18($sp)
/* 0074 */ lw     $t6, GOT_gDLL_hud($gp)
/* 0078 */ lw     $t6, 0x0($t6)
/* 007C */ lw     $t7, 0x0($t6)
/* 0080 */ lw     $t9, 0x8($t7)  # gDLL_hud[1]
/* 0084 */ jalr   $t9
/* 0088 */ nop
/* 008C */ lw     $gp, 0x18($sp)
/* 0090 */ lw     $ra, 0x1C($sp)
/* 0094 */ addiu  $sp, $sp, 0x20
/* 0098 */ jr     $ra
/* 009C */ nop

# writes a number if a debug switch is on, then calls hudDraw
# export 2
glabel instrumentsDraw
/* 00A0 */ lui    $gp, 0x0
/* 00A4 */ ori    $gp, $gp, 0x0
/* 00A8 */ nop
/* 00AC */ addiu  $sp, $sp, -0x20
/* 00B0 */ sw     $ra, 0x1C($sp)
/* 00B4 */ sw     $gp, 0x18($sp)
/* 00B8 */ sw     $a0, 0x20($sp)
/* 00BC */ sw     $a1, 0x24($sp)
/* 00C0 */ sw     $a2, 0x28($sp)
/* 00C4 */ lw     $t6, GOT_D_800A7D94($gp)
/* 00C8 */ lb     $t6, 0x0($t6)
/* 00CC */ beqz   $t6, .LE8
/* 00D0 */ nop
/* 00D4 */ lw     $t9, GOT_fontFormatNumber($gp)
/* 00D8 */ lw     $a0, 0x20($sp)
/* 00DC */ jalr   $t9
/* 00E0 */ nop
/* 00E4 */ lw     $gp, 0x18($sp)
.LE8:
/* 00E8 */ lw     $t7, GOT_gDLL_hud($gp)
/* 00EC */ lw     $a0, 0x20($sp)
/* 00F0 */ lw     $a1, 0x24($sp)
/* 00F4 */ lw     $t7, 0x0($t7)
/* 00F8 */ lw     $a2, 0x28($sp)
/* 00FC */ lw     $t8, 0x0($t7)
/* 0100 */ lw     $t9, 0xC($t8)  # gDLL_hud[2]
/* 0104 */ jalr   $t9
/* 0108 */ nop
/* 010C */ lw     $gp, 0x18($sp)
/* 0110 */ lw     $ra, 0x1C($sp)
/* 0114 */ addiu  $sp, $sp, 0x20
/* 0118 */ jr     $ra
/* 011C */ nop
