# DLL 103 (id 0x67): campit (waits 200 below the player and looks straight up; Sabre_stateFallInPit asks for it)
# text 0x200, rodata 0x10, data 0x0, bss 0x10
.include "dll.inc"

dll_header 4, 1, 0
dll_ctor   campit_ctor
dll_dtor   campit_dtor
dll_export campitStart  # 0
dll_export campitUpdate  # 1
dll_export campitEnd  # 2
dll_export campitEmptySetValues  # 3
dll_header_end

dll_got
got_import mmAlloc, 0x10
got_import D_8008C958, 0x14
got_import sinCosF_A, 0x18
got_import sinCosF_B, 0x1C
got_import mmFree, 0x20
dll_gp_relocs
    .word campitStart
    .word campitUpdate
    .word campitEnd
dll_data_relocs
dll_got_end

dll_text

glabel campit_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel campit_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Allocates the record; height 200 below the player.
# export 0
glabel campitStart
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a0, 0x20($sp)
/* 0034 */ sw     $a1, 0x24($sp)
/* 0038 */ sw     $a2, 0x28($sp)
/* 003C */ lw     $t9, GOT_mmAlloc($gp)
/* 0040 */ addiu  $a0, $zero, 0x8
/* 0044 */ addiu  $a1, $zero, 0xF
/* 0048 */ jalr   $t9
/* 004C */ or     $a2, $zero, $zero
/* 0050 */ lw     $gp, 0x18($sp)
/* 0054 */ lui    $at, 0x42C8
/* 0058 */ mtc1   $at, $f4
/* 005C */ lw     $v1, GOT_bss($gp)
/* 0060 */ lui    $at, 0x4348
/* 0064 */ mtc1   $at, $f8
/* 0068 */ addiu  $v1, $v1, %lo(bss_0)
/* 006C */ sw     $v0, 0x0($v1)
/* 0070 */ swc1   $f4, 0x0($v0)
/* 0074 */ lw     $t7, 0x20($sp)
/* 0078 */ lw     $t9, 0x0($v1)
/* 007C */ lw     $t8, 0xA0($t7)
/* 0080 */ lwc1   $f6, 0x10($t8)
/* 0084 */ sub.s  $f10, $f6, $f8
/* 0088 */ swc1   $f10, 0x4($t9)
/* 008C */ lw     $ra, 0x1C($sp)
/* 0090 */ jr     $ra
/* 0094 */ addiu  $sp, $sp, 0x20

# Per frame: looks straight up or down with a fixed angle.
# export 1
glabel campitUpdate
/* 0098 */ lui    $gp, 0x0
/* 009C */ ori    $gp, $gp, 0x0
/* 00A0 */ nop
/* 00A4 */ lw     $a2, GOT_bss($gp)
/* 00A8 */ addiu  $sp, $sp, -0x28
/* 00AC */ lui    $at, 0x41A0
/* 00B0 */ mtc1   $at, $f0
/* 00B4 */ sw     $ra, 0x1C($sp)
/* 00B8 */ sw     $gp, 0x18($sp)
/* 00BC */ or     $a1, $a0, $zero
/* 00C0 */ addiu  $a2, $a2, %lo(bss_0)
/* 00C4 */ lw     $at, GOT_ro($gp)
/* 00C8 */ lw     $v0, 0x0($a2)
/* 00CC */ lw     $v1, 0xA0($a1)
/* 00D0 */ lwc1   $f4, %lo(ro_0)($at)
/* 00D4 */ lw     $at, GOT_D_8008C958($gp)
/* 00D8 */ lwc1   $f10, 0x0($v0)
/* 00DC */ lwc1   $f6, 0x0($at)
/* 00E0 */ mul.s  $f8, $f4, $f6
/* 00E4 */ sub.s  $f16, $f10, $f8
/* 00E8 */ swc1   $f16, 0x0($v0)
/* 00EC */ lw     $v0, 0x0($a2)
/* 00F0 */ lwc1   $f18, 0x0($v0)
/* 00F4 */ c.lt.s $f18, $f0
/* 00F8 */ nop
/* 00FC */ bc1f   .L108
/* 0100 */ nop
/* 0104 */ swc1   $f0, 0x0($v0)
.L108:
/* 0108 */ lw     $t9, GOT_sinCosF_A($gp)
/* 010C */ lh     $a0, 0x0($v1)
/* 0110 */ sw     $a1, 0x28($sp)
/* 0114 */ jalr   $t9
/* 0118 */ sw     $v1, 0x24($sp)
/* 011C */ lui    $at, 0x40A0
/* 0120 */ mtc1   $at, $f6
/* 0124 */ lw     $v1, 0x24($sp)
/* 0128 */ lw     $gp, 0x18($sp)
/* 012C */ mul.s  $f10, $f0, $f6
/* 0130 */ lwc1   $f4, 0xC($v1)
/* 0134 */ lw     $a1, 0x28($sp)
/* 0138 */ lw     $a2, GOT_bss($gp)
/* 013C */ addiu  $a2, $a2, %lo(bss_0)
/* 0140 */ sub.s  $f8, $f4, $f10
/* 0144 */ swc1   $f8, 0xC($a1)
/* 0148 */ lw     $t6, 0x0($a2)
/* 014C */ lwc1   $f16, 0x4($t6)
/* 0150 */ swc1   $f16, 0x10($a1)
/* 0154 */ lw     $t9, GOT_sinCosF_B($gp)
/* 0158 */ lh     $a0, 0x0($v1)
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ lui    $at, 0x40A0
/* 0168 */ mtc1   $at, $f6
/* 016C */ lw     $v1, 0x24($sp)
/* 0170 */ lw     $a1, 0x28($sp)
/* 0174 */ mul.s  $f4, $f0, $f6
/* 0178 */ lwc1   $f18, 0x14($v1)
/* 017C */ lw     $gp, 0x18($sp)
/* 0180 */ addiu  $t7, $zero, -0x4000
/* 0184 */ sh     $zero, 0x0($a1)
/* 0188 */ sh     $t7, 0x2($a1)
/* 018C */ sh     $zero, 0x4($a1)
/* 0190 */ sub.s  $f10, $f18, $f4
/* 0194 */ swc1   $f10, 0x14($a1)
/* 0198 */ lw     $ra, 0x1C($sp)
/* 019C */ jr     $ra
/* 01A0 */ addiu  $sp, $sp, 0x28

# Frees the record.
# export 2
glabel campitEnd
/* 01A4 */ lui    $gp, 0x0
/* 01A8 */ ori    $gp, $gp, 0x0
/* 01AC */ nop
/* 01B0 */ addiu  $sp, $sp, -0x20
/* 01B4 */ sw     $ra, 0x1C($sp)
/* 01B8 */ sw     $gp, 0x18($sp)
/* 01BC */ sw     $a0, 0x20($sp)
/* 01C0 */ lw     $t9, GOT_mmFree($gp)
/* 01C4 */ lw     $a0, GOT_bss($gp)
/* 01C8 */ jalr   $t9
/* 01CC */ lw     $a0, %lo(bss_0)($a0)
/* 01D0 */ lw     $gp, 0x18($sp)
/* 01D4 */ lw     $ra, 0x1C($sp)
/* 01D8 */ addiu  $sp, $sp, 0x20
/* 01DC */ jr     $ra
/* 01E0 */ nop

# export 3 (values from camcontrolCallExport3): does nothing
# export 3
glabel campitEmptySetValues
/* 01E4 */ sw     $a0, 0x0($sp)
/* 01E8 */ sw     $a1, 0x4($sp)
/* 01EC */ jr     $ra
/* 01F0 */ nop
/* 01F4 */ nop
/* 01F8 */ nop
/* 01FC */ nop

dll_rodata
ro_0:
    .word 0x3E4CCCCD  # 0.2f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x10
