# DLL 418 (id 0x80D1): DFriverflow (objects: DFriverflow)
# text 0x260, rodata 0x30, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DFriverflow_ctor
dll_dtor   DFriverflow_dtor
dll_export DFriverflow_setup  # 0
dll_export DFriverflow_control  # 1
dll_export DFriverflow_update  # 2
dll_export DFriverflow_print  # 3
dll_export DFriverflow_free  # 4
dll_export DFriverflow_getModelFlags  # 5
dll_export DFriverflow_getStateSize  # 6
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import bitTableGet, 0x14
got_import objFreeObjectType, 0x18
dll_gp_relocs
    .word DFriverflow_setup
    .word DFriverflow_control
    .word DFriverflow_free
dll_data_relocs
dll_got_end

dll_text

glabel DFriverflow_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFriverflow_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFriverflow_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $a2, 0x28($sp)
/* 002C */ or     $a2, $a1, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x24($sp)
/* 003C */ lh     $t6, 0x1C($a2)
/* 0040 */ bgtz   $t6, .L74
/* 0044 */ nop
/* 0048 */ lw     $t9, GOT_objAddObjectType($gp)
/* 004C */ addiu  $a1, $zero, 0x16
/* 0050 */ sw     $a0, 0x20($sp)
/* 0054 */ jalr   $t9
/* 0058 */ sw     $a2, 0x24($sp)
/* 005C */ lw     $a0, 0x20($sp)
/* 0060 */ lw     $gp, 0x18($sp)
/* 0064 */ lw     $a2, 0x24($sp)
/* 0068 */ lw     $v0, 0xB8($a0)
/* 006C */ addiu  $t7, $zero, 0x1
/* 0070 */ sb     $t7, 0x0($v0)
.L74:
/* 0074 */ lw     $at, GOT_ro($gp)
/* 0078 */ lbu    $t8, 0x18($a2)
/* 007C */ lw     $t0, 0x50($a0)
/* 0080 */ lwc1   $f0, %lo(ro_28)($at)
/* 0084 */ sll    $t9, $t8, 8
/* 0088 */ sh     $t9, 0x0($a0)
/* 008C */ lwc1   $f4, 0x4($t0)
/* 0090 */ lui    $at, 0x4F80
/* 0094 */ addiu  $t3, $zero, 0xFF
/* 0098 */ swc1   $f4, 0x8($a0)
/* 009C */ lbu    $t1, 0x19($a2)
/* 00A0 */ mtc1   $t1, $f6
/* 00A4 */ bgez   $t1, .LB8
/* 00A8 */ cvt.s.w $f8, $f6
/* 00AC */ mtc1   $at, $f10
/* 00B0 */ nop
/* 00B4 */ add.s  $f8, $f8, $f10
.LB8:
/* 00B8 */ lui    $at, 0x3B00
/* 00BC */ mtc1   $at, $f16
/* 00C0 */ lwc1   $f4, 0x8($a0)
/* 00C4 */ mul.s  $f18, $f8, $f16
/* 00C8 */ add.s  $f6, $f4, $f18
/* 00CC */ swc1   $f6, 0x8($a0)
/* 00D0 */ lwc1   $f10, 0x8($a0)
/* 00D4 */ c.lt.s $f10, $f0
/* 00D8 */ nop
/* 00DC */ bc1fl  .LEC
/* 00E0 */ lbu    $t2, 0x1A($a2)
/* 00E4 */ swc1   $f0, 0x8($a0)
/* 00E8 */ lbu    $t2, 0x1A($a2)
.LEC:
/* 00EC */ bnel   $t2, $zero, .LFC
/* 00F0 */ lw     $ra, 0x1C($sp)
/* 00F4 */ sb     $t3, 0x1A($a2)
/* 00F8 */ lw     $ra, 0x1C($sp)
.LFC:
/* 00FC */ addiu  $sp, $sp, 0x20
/* 0100 */ jr     $ra
/* 0104 */ nop

# export 1
glabel DFriverflow_control
/* 0108 */ lui    $gp, 0x0
/* 010C */ ori    $gp, $gp, 0x0
/* 0110 */ nop
/* 0114 */ addiu  $sp, $sp, -0x28
/* 0118 */ sw     $ra, 0x1C($sp)
/* 011C */ sw     $gp, 0x18($sp)
/* 0120 */ or     $a2, $a0, $zero
/* 0124 */ lw     $v0, 0x4C($a2)
/* 0128 */ lh     $a1, 0x1C($v0)
/* 012C */ blez   $a1, .L1B0
/* 0130 */ or     $a0, $a1, $zero
/* 0134 */ lw     $t9, GOT_bitTableGet($gp)
/* 0138 */ lw     $v1, 0xB8($a2)
/* 013C */ sw     $a2, 0x28($sp)
/* 0140 */ jalr   $t9
/* 0144 */ sw     $v1, 0x24($sp)
/* 0148 */ lw     $gp, 0x18($sp)
/* 014C */ lw     $v1, 0x24($sp)
/* 0150 */ beqz   $v0, .L184
/* 0154 */ lw     $a2, 0x28($sp)
/* 0158 */ lbu    $t6, 0x0($v1)
/* 015C */ beql   $t6, $zero, .L1B4
/* 0160 */ lw     $ra, 0x1C($sp)
/* 0164 */ sb     $zero, 0x0($v1)
/* 0168 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 016C */ or     $a0, $a2, $zero
/* 0170 */ addiu  $a1, $zero, 0x16
/* 0174 */ jalr   $t9
/* 0178 */ nop
/* 017C */ b      .L1B0
/* 0180 */ lw     $gp, 0x18($sp)
.L184:
/* 0184 */ lbu    $t7, 0x0($v1)
/* 0188 */ addiu  $t8, $zero, 0x1
/* 018C */ bnel   $t7, $zero, .L1B4
/* 0190 */ lw     $ra, 0x1C($sp)
/* 0194 */ sb     $t8, 0x0($v1)
/* 0198 */ lw     $t9, GOT_objAddObjectType($gp)
/* 019C */ or     $a0, $a2, $zero
/* 01A0 */ addiu  $a1, $zero, 0x16
/* 01A4 */ jalr   $t9
/* 01A8 */ nop
/* 01AC */ lw     $gp, 0x18($sp)
.L1B0:
/* 01B0 */ lw     $ra, 0x1C($sp)
.L1B4:
/* 01B4 */ addiu  $sp, $sp, 0x28
/* 01B8 */ jr     $ra
/* 01BC */ nop

# export 2
glabel DFriverflow_update
/* 01C0 */ sw     $a0, 0x0($sp)
/* 01C4 */ jr     $ra
/* 01C8 */ nop

# export 3
glabel DFriverflow_print
/* 01CC */ sw     $a0, 0x0($sp)
/* 01D0 */ sw     $a1, 0x4($sp)
/* 01D4 */ sw     $a2, 0x8($sp)
/* 01D8 */ sw     $a3, 0xC($sp)
/* 01DC */ jr     $ra
/* 01E0 */ nop

# export 4
glabel DFriverflow_free
/* 01E4 */ lui    $gp, 0x0
/* 01E8 */ ori    $gp, $gp, 0x0
/* 01EC */ nop
/* 01F0 */ addiu  $sp, $sp, -0x20
/* 01F4 */ sw     $ra, 0x1C($sp)
/* 01F8 */ sw     $gp, 0x18($sp)
/* 01FC */ sw     $a1, 0x24($sp)
/* 0200 */ lw     $v0, 0xB8($a0)
/* 0204 */ lbu    $t6, 0x0($v0)
/* 0208 */ beql   $t6, $zero, .L228
/* 020C */ lw     $ra, 0x1C($sp)
/* 0210 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0214 */ addiu  $a1, $zero, 0x16
/* 0218 */ jalr   $t9
/* 021C */ nop
/* 0220 */ lw     $gp, 0x18($sp)
/* 0224 */ lw     $ra, 0x1C($sp)
.L228:
/* 0228 */ addiu  $sp, $sp, 0x20
/* 022C */ jr     $ra
/* 0230 */ nop

# export 5
glabel DFriverflow_getModelFlags
/* 0234 */ sw     $a0, 0x0($sp)
/* 0238 */ or     $v0, $zero, $zero
/* 023C */ jr     $ra
/* 0240 */ nop

# export 6
glabel DFriverflow_getStateSize
/* 0244 */ sw     $a0, 0x0($sp)
/* 0248 */ sw     $a1, 0x4($sp)
/* 024C */ addiu  $v0, $zero, 0x1
/* 0250 */ jr     $ra
/* 0254 */ nop
/* 0258 */ nop
/* 025C */ nop

dll_rodata
ro_0:
    .asciz "tryint to deactivate the river flow\n"
    .balign 4
ro_28:
    .word 0x3C23D70A  # 0.01f
    .word 0x00000000
