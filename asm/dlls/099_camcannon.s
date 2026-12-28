# DLL 99 (id 0x63): camcannon (60 behind and 80 above the object it is given; DIMCannon asks for it when the player works the cannon)
# text 0x1F0, rodata 0x0, data 0x0, bss 0x10
.include "dll.inc"

dll_header 4, 1, 0
dll_ctor   camcannon_ctor
dll_dtor   camcannon_dtor
dll_export camcannonStart  # 0
dll_export camcannonUpdate  # 1
dll_export camcannonEmptyEnd  # 2
dll_export camcannonEmptySetValues  # 3
dll_header_end

dll_got
got_import mmAlloc, 0x10
got_import sinCosF_A, 0x14
got_import sinCosF_B, 0x18
dll_gp_relocs
    .word camcannonStart
    .word camcannonUpdate
dll_data_relocs
dll_got_end

dll_text

glabel camcannon_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel camcannon_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Keeps the object to follow.
# export 0
glabel camcannonStart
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
/* 0040 */ addiu  $a0, $zero, 0x4
/* 0044 */ addiu  $a1, $zero, 0xF
/* 0048 */ jalr   $t9
/* 004C */ or     $a2, $zero, $zero
/* 0050 */ lw     $gp, 0x18($sp)
/* 0054 */ lw     $a0, 0x28($sp)
/* 0058 */ lw     $v1, GOT_bss($gp)
/* 005C */ addiu  $v1, $v1, %lo(bss_0)
/* 0060 */ beqz   $a0, .L74
/* 0064 */ sw     $v0, 0x0($v1)
/* 0068 */ lw     $t6, 0x0($a0)
/* 006C */ b      .L7C
/* 0070 */ sw     $t6, 0x0($v0)
.L74:
/* 0074 */ lw     $t8, 0x0($v1)
/* 0078 */ sw     $zero, 0x0($t8)
.L7C:
/* 007C */ lw     $t0, 0x20($sp)
/* 0080 */ addiu  $t9, $zero, 0xAF0
/* 0084 */ sh     $t9, 0x2($t0)
/* 0088 */ lw     $ra, 0x1C($sp)
/* 008C */ jr     $ra
/* 0090 */ addiu  $sp, $sp, 0x20

# Per frame: 60 units from the object, 80 up.
# export 1
glabel camcannonUpdate
/* 0094 */ lui    $gp, 0x0
/* 0098 */ ori    $gp, $gp, 0x0
/* 009C */ nop
/* 00A0 */ lw     $v1, GOT_bss($gp)
/* 00A4 */ addiu  $sp, $sp, -0x20
/* 00A8 */ sw     $ra, 0x1C($sp)
/* 00AC */ sw     $gp, 0x18($sp)
/* 00B0 */ or     $a1, $a0, $zero
/* 00B4 */ addiu  $v1, $v1, %lo(bss_0)
/* 00B8 */ lw     $t6, 0x0($v1)
/* 00BC */ lw     $a3, 0x0($t6)
/* 00C0 */ beql   $a3, $zero, .L1C0
/* 00C4 */ lw     $ra, 0x1C($sp)
/* 00C8 */ lh     $t7, 0x0($a3)
/* 00CC */ lh     $v0, 0x0($a1)
/* 00D0 */ lui    $at, 0x40A0
/* 00D4 */ negu   $t8, $t7
/* 00D8 */ subu   $a2, $t8, $v0
/* 00DC */ sll    $t9, $a2, 16
/* 00E0 */ sra    $a2, $t9, 16
/* 00E4 */ mtc1   $a2, $f4
/* 00E8 */ mtc1   $at, $f8
/* 00EC */ mtc1   $v0, $f16
/* 00F0 */ cvt.s.w $f6, $f4
/* 00F4 */ cvt.s.w $f18, $f16
/* 00F8 */ div.s  $f10, $f6, $f8
/* 00FC */ add.s  $f4, $f18, $f10
/* 0100 */ trunc.w.s $f6, $f4
/* 0104 */ mfc1   $t2, $f6
/* 0108 */ nop
/* 010C */ sh     $t2, 0x0($a1)
/* 0110 */ lw     $t3, 0x0($v1)
/* 0114 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0118 */ lw     $t4, 0x0($t3)
/* 011C */ lh     $a0, 0x0($t4)
/* 0120 */ jalr   $t9
/* 0124 */ sw     $a1, 0x20($sp)
/* 0128 */ lw     $gp, 0x18($sp)
/* 012C */ lui    $at, 0x4270
/* 0130 */ mtc1   $at, $f16
/* 0134 */ lw     $v1, GOT_bss($gp)
/* 0138 */ lw     $a1, 0x20($sp)
/* 013C */ mul.s  $f18, $f0, $f16
/* 0140 */ addiu  $v1, $v1, %lo(bss_0)
/* 0144 */ lw     $t5, 0x0($v1)
/* 0148 */ lui    $at, 0x42A0
/* 014C */ mtc1   $at, $f6
/* 0150 */ lw     $t6, 0x0($t5)
/* 0154 */ lwc1   $f8, 0xC($t6)
/* 0158 */ sub.s  $f10, $f8, $f18
/* 015C */ swc1   $f10, 0xC($a1)
/* 0160 */ lw     $t7, 0x0($v1)
/* 0164 */ lw     $t8, 0x0($t7)
/* 0168 */ lwc1   $f4, 0x10($t8)
/* 016C */ add.s  $f16, $f4, $f6
/* 0170 */ swc1   $f16, 0x10($a1)
/* 0174 */ lw     $t9, 0x0($v1)
/* 0178 */ lw     $t0, 0x0($t9)
/* 017C */ lw     $t9, GOT_sinCosF_B($gp)
/* 0180 */ lh     $a0, 0x0($t0)
/* 0184 */ jalr   $t9
/* 0188 */ nop
/* 018C */ lw     $gp, 0x18($sp)
/* 0190 */ lui    $at, 0x4270
/* 0194 */ mtc1   $at, $f18
/* 0198 */ lw     $v1, GOT_bss($gp)
/* 019C */ lw     $a1, 0x20($sp)
/* 01A0 */ mul.s  $f10, $f0, $f18
/* 01A4 */ addiu  $v1, $v1, %lo(bss_0)
/* 01A8 */ lw     $t1, 0x0($v1)
/* 01AC */ lw     $t2, 0x0($t1)
/* 01B0 */ lwc1   $f8, 0x14($t2)
/* 01B4 */ sub.s  $f4, $f8, $f10
/* 01B8 */ swc1   $f4, 0x14($a1)
/* 01BC */ lw     $ra, 0x1C($sp)
.L1C0:
/* 01C0 */ addiu  $sp, $sp, 0x20
/* 01C4 */ jr     $ra
/* 01C8 */ nop

# export 2: does nothing
# export 2
glabel camcannonEmptyEnd
/* 01CC */ sw     $a0, 0x0($sp)
/* 01D0 */ jr     $ra
/* 01D4 */ nop

# export 3 (values from camcontrolCallExport3): does nothing
# export 3
glabel camcannonEmptySetValues
/* 01D8 */ sw     $a0, 0x0($sp)
/* 01DC */ sw     $a1, 0x4($sp)
/* 01E0 */ jr     $ra
/* 01E4 */ nop
/* 01E8 */ nop
/* 01EC */ nop

dll_bss
bss_0: .space 0x10
