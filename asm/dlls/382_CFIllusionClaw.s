# DLL 382 (id 0x80AD): CFIllusionClaw (objects: CFIllusionClaw)
# text 0x150, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CFIllusionClaw_ctor
dll_dtor   CFIllusionClaw_dtor
dll_export CFIllusionClaw_setup  # 0
dll_export CFIllusionClaw_control  # 1
dll_export CFIllusionClaw_update  # 2
dll_export CFIllusionClaw_print  # 3
dll_export CFIllusionClaw_free  # 4
dll_export CFIllusionClaw_getModelFlags  # 5
dll_export CFIllusionClaw_getStateSize  # 6
dll_header_end

dll_got
got_import func_80023914, 0x10
got_import D_8008C958, 0x14
got_import func_80024108, 0x18
got_import D_8008C950, 0x1C
dll_gp_relocs
    .word CFIllusionClaw_control
dll_data_relocs
dll_got_end

dll_text

glabel CFIllusionClaw_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFIllusionClaw_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFIllusionClaw_setup
/* 0018 */ sw     $a1, 0x4($sp)
/* 001C */ sw     $a2, 0x8($sp)
/* 0020 */ sb     $zero, 0x36($a0)
/* 0024 */ jr     $ra
/* 0028 */ nop

# export 1
glabel CFIllusionClaw_control
/* 002C */ lui    $gp, 0x0
/* 0030 */ ori    $gp, $gp, 0x0
/* 0034 */ nop
/* 0038 */ addiu  $sp, $sp, -0x28
/* 003C */ sw     $ra, 0x1C($sp)
/* 0040 */ sw     $gp, 0x18($sp)
/* 0044 */ sw     $a0, 0x28($sp)
/* 0048 */ lw     $t9, GOT_func_80023914($gp)
/* 004C */ jalr   $t9
/* 0050 */ nop
/* 0054 */ lw     $a0, 0x28($sp)
/* 0058 */ lui    $a1, 0x3C23
/* 005C */ lw     $gp, 0x18($sp)
/* 0060 */ lh     $t6, 0xA0($a0)
/* 0064 */ or     $t0, $v0, $zero
/* 0068 */ ori    $a1, $a1, 0xD70A
/* 006C */ bnez   $t6, .L94
/* 0070 */ or     $a3, $zero, $zero
/* 0074 */ lw     $t9, GOT_func_80024108($gp)
/* 0078 */ lw     $a2, GOT_D_8008C958($gp)
/* 007C */ sw     $v0, 0x20($sp)
/* 0080 */ jalr   $t9
/* 0084 */ lw     $a2, 0x0($a2)
/* 0088 */ lw     $gp, 0x18($sp)
/* 008C */ lw     $a0, 0x28($sp)
/* 0090 */ lw     $t0, 0x20($sp)
.L94:
/* 0094 */ lh     $t7, 0x0($t0)
/* 0098 */ lh     $v1, 0x0($a0)
/* 009C */ ori    $at, $zero, 0x8001
/* 00A0 */ andi   $t8, $t7, 0xFFFF
/* 00A4 */ subu   $v0, $v1, $t8
/* 00A8 */ slt    $at, $v0, $at
/* 00AC */ bnez   $at, .LBC
/* 00B0 */ lui    $at, 0xFFFF
/* 00B4 */ ori    $at, $at, 0x1
/* 00B8 */ addu   $v0, $v0, $at
.LBC:
/* 00BC */ slti   $at, $v0, -0x8000
/* 00C0 */ beqz   $at, .LCC
/* 00C4 */ ori    $at, $zero, 0xFFFF
/* 00C8 */ addu   $v0, $v0, $at
.LCC:
/* 00CC */ lw     $t9, GOT_D_8008C950($gp)
/* 00D0 */ lbu    $t9, 0x0($t9)
/* 00D4 */ multu  $v0, $t9
/* 00D8 */ mflo   $t1
/* 00DC */ sra    $t2, $t1, 3
/* 00E0 */ subu   $t3, $v1, $t2
/* 00E4 */ sh     $t3, 0x0($a0)
/* 00E8 */ lw     $ra, 0x1C($sp)
/* 00EC */ jr     $ra
/* 00F0 */ addiu  $sp, $sp, 0x28

# export 2
glabel CFIllusionClaw_update
/* 00F4 */ sw     $a0, 0x0($sp)
/* 00F8 */ jr     $ra
/* 00FC */ nop

# export 3
glabel CFIllusionClaw_print
/* 0100 */ sw     $a0, 0x0($sp)
/* 0104 */ sw     $a1, 0x4($sp)
/* 0108 */ sw     $a2, 0x8($sp)
/* 010C */ sw     $a3, 0xC($sp)
/* 0110 */ jr     $ra
/* 0114 */ nop

# export 4
glabel CFIllusionClaw_free
/* 0118 */ sw     $a0, 0x0($sp)
/* 011C */ sw     $a1, 0x4($sp)
/* 0120 */ jr     $ra
/* 0124 */ nop

# export 5
glabel CFIllusionClaw_getModelFlags
/* 0128 */ sw     $a0, 0x0($sp)
/* 012C */ or     $v0, $zero, $zero
/* 0130 */ jr     $ra
/* 0134 */ nop

# export 6
glabel CFIllusionClaw_getStateSize
/* 0138 */ sw     $a0, 0x0($sp)
/* 013C */ sw     $a1, 0x4($sp)
/* 0140 */ or     $v0, $zero, $zero
/* 0144 */ jr     $ra
/* 0148 */ nop
/* 014C */ nop
