# DLL 83 (id 0x53): trigscript02 (Trigger command 0x19 with n = 2: sets bits 0x3EB, 0x3EA of the SHswapstone; no placed trigger uses it)
# text 0x130, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 2, 1, 0
dll_ctor   trigscript02_ctor
dll_dtor   trigscript02_dtor
dll_export trigscript02SetBit3EB  # 0
dll_export trigscript02SetBit3EA  # 1
dll_header_end

dll_got
got_import bitTableSet, 0x10
dll_gp_relocs
    .word trigscript02SetBit3EB
    .word trigscript02SetBit3EA
dll_data_relocs
dll_got_end

dll_text

glabel trigscript02_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel trigscript02_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# run by Trigger command 0x19: game bit 0x3EB on when entered, off when left
# export 0
glabel trigscript02SetBit3EB
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $a2, 0x28($sp)
/* 002C */ sll    $t6, $a2, 24
/* 0030 */ sra    $a2, $t6, 24
/* 0034 */ sw     $ra, 0x1C($sp)
/* 0038 */ sw     $gp, 0x18($sp)
/* 003C */ sw     $a0, 0x20($sp)
/* 0040 */ sw     $a1, 0x24($sp)
/* 0044 */ sw     $a3, 0x2C($sp)
/* 0048 */ addiu  $at, $zero, 0x1
/* 004C */ bnel   $a2, $at, .L74
/* 0050 */ addiu  $at, $zero, -0x1
/* 0054 */ lw     $t9, GOT_bitTableSet($gp)
/* 0058 */ addiu  $a0, $zero, 0x3EB
/* 005C */ addiu  $a1, $zero, 0x1
/* 0060 */ jalr   $t9
/* 0064 */ nop
/* 0068 */ b      .L94
/* 006C */ lw     $gp, 0x18($sp)
/* 0070 */ addiu  $at, $zero, -0x1
.L74:
/* 0074 */ bnel   $a2, $at, .L98
/* 0078 */ lw     $ra, 0x1C($sp)
/* 007C */ lw     $t9, GOT_bitTableSet($gp)
/* 0080 */ addiu  $a0, $zero, 0x3EB
/* 0084 */ or     $a1, $zero, $zero
/* 0088 */ jalr   $t9
/* 008C */ nop
/* 0090 */ lw     $gp, 0x18($sp)
.L94:
/* 0094 */ lw     $ra, 0x1C($sp)
.L98:
/* 0098 */ addiu  $sp, $sp, 0x20
/* 009C */ jr     $ra
/* 00A0 */ nop

# run by Trigger command 0x19: game bit 0x3EA on when entered, off when left
# export 1
glabel trigscript02SetBit3EA
/* 00A4 */ lui    $gp, 0x0
/* 00A8 */ ori    $gp, $gp, 0x0
/* 00AC */ nop
/* 00B0 */ addiu  $sp, $sp, -0x20
/* 00B4 */ sw     $a2, 0x28($sp)
/* 00B8 */ sll    $t6, $a2, 24
/* 00BC */ sra    $a2, $t6, 24
/* 00C0 */ sw     $ra, 0x1C($sp)
/* 00C4 */ sw     $gp, 0x18($sp)
/* 00C8 */ sw     $a0, 0x20($sp)
/* 00CC */ sw     $a1, 0x24($sp)
/* 00D0 */ sw     $a3, 0x2C($sp)
/* 00D4 */ addiu  $at, $zero, 0x1
/* 00D8 */ bnel   $a2, $at, .L100
/* 00DC */ addiu  $at, $zero, -0x1
/* 00E0 */ lw     $t9, GOT_bitTableSet($gp)
/* 00E4 */ addiu  $a0, $zero, 0x3EA
/* 00E8 */ addiu  $a1, $zero, 0x1
/* 00EC */ jalr   $t9
/* 00F0 */ nop
/* 00F4 */ b      .L120
/* 00F8 */ lw     $gp, 0x18($sp)
/* 00FC */ addiu  $at, $zero, -0x1
.L100:
/* 0100 */ bnel   $a2, $at, .L124
/* 0104 */ lw     $ra, 0x1C($sp)
/* 0108 */ lw     $t9, GOT_bitTableSet($gp)
/* 010C */ addiu  $a0, $zero, 0x3EA
/* 0110 */ or     $a1, $zero, $zero
/* 0114 */ jalr   $t9
/* 0118 */ nop
/* 011C */ lw     $gp, 0x18($sp)
.L120:
/* 0120 */ lw     $ra, 0x1C($sp)
.L124:
/* 0124 */ addiu  $sp, $sp, 0x20
/* 0128 */ jr     $ra
/* 012C */ nop
