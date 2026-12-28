# DLL 691 (id 0x81E2): DB_FakeHorizon (objects: DB_FakeHorizon)
# text 0x240, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DB_FakeHorizon_ctor
dll_dtor   DB_FakeHorizon_dtor
dll_export DB_FakeHorizon_setup  # 0
dll_export DB_FakeHorizon_control  # 1
dll_export DB_FakeHorizon_update  # 2
dll_export DB_FakeHorizon_print  # 3
dll_export DB_FakeHorizon_free  # 4
dll_export DB_FakeHorizon_getModelFlags  # 5
dll_export DB_FakeHorizon_getStateSize  # 6
dll_header_end

dll_got
got_import camGetActive, 0x10
got_import mtxfFromScale, 0x14
got_import D_80092A70, 0x18
got_import D_80092A74, 0x1C
got_import objSetNextMatrix, 0x20
got_import objDrawModel, 0x24
dll_gp_relocs
    .word DB_FakeHorizon_print
dll_data_relocs
dll_got_end

dll_text

glabel DB_FakeHorizon_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DB_FakeHorizon_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DB_FakeHorizon_setup
/* 0018 */ sw     $a1, 0x4($sp)
/* 001C */ sw     $a2, 0x8($sp)
/* 0020 */ lb     $t7, 0xAD($a0)
/* 0024 */ lw     $t6, 0x7C($a0)
/* 0028 */ lw     $v0, 0xB8($a0)
/* 002C */ sll    $t8, $t7, 2
/* 0030 */ addu   $t9, $t6, $t8
/* 0034 */ lw     $v1, 0x0($t9)
/* 0038 */ or     $a3, $zero, $zero
/* 003C */ lw     $a1, 0x0($v1)
/* 0040 */ lh     $t0, 0x62($a1)
/* 0044 */ lw     $a2, 0x4($a1)
/* 0048 */ blezl  $t0, .L90
/* 004C */ lhu    $t6, 0xB0($a0)
.L50:
/* 0050 */ lbu    $t1, 0xF($a2)
/* 0054 */ bnel   $t1, $zero, .L80
/* 0058 */ addiu  $a3, $a3, 0x1
/* 005C */ lw     $t2, 0x28($v0)
/* 0060 */ sll    $t3, $t2, 2
/* 0064 */ addu   $t4, $v0, $t3
/* 0068 */ sw     $a3, 0x0($t4)
/* 006C */ lw     $t5, 0x28($v0)
/* 0070 */ addiu  $t7, $t5, 0x1
/* 0074 */ sw     $t7, 0x28($v0)
/* 0078 */ lh     $t0, 0x62($a1)
/* 007C */ addiu  $a3, $a3, 0x1
.L80:
/* 0080 */ slt    $at, $a3, $t0
/* 0084 */ bnez   $at, .L50
/* 0088 */ addiu  $a2, $a2, 0x10
/* 008C */ lhu    $t6, 0xB0($a0)
.L90:
/* 0090 */ ori    $t8, $t6, 0xA000
/* 0094 */ sh     $t8, 0xB0($a0)
/* 0098 */ jr     $ra
/* 009C */ nop

# export 1
glabel DB_FakeHorizon_control
/* 00A0 */ sw     $a0, 0x0($sp)
/* 00A4 */ jr     $ra
/* 00A8 */ nop

# export 2
glabel DB_FakeHorizon_update
/* 00AC */ sw     $a0, 0x0($sp)
/* 00B0 */ jr     $ra
/* 00B4 */ nop

# export 3
glabel DB_FakeHorizon_print
/* 00B8 */ lui    $gp, 0x0
/* 00BC */ ori    $gp, $gp, 0x0
/* 00C0 */ nop
/* 00C4 */ addiu  $sp, $sp, -0x80
/* 00C8 */ sw     $s0, 0x1C($sp)
/* 00CC */ or     $s0, $a0, $zero
/* 00D0 */ sw     $ra, 0x24($sp)
/* 00D4 */ sw     $gp, 0x20($sp)
/* 00D8 */ sw     $a1, 0x84($sp)
/* 00DC */ sw     $a2, 0x88($sp)
/* 00E0 */ sw     $a3, 0x8C($sp)
/* 00E4 */ lb     $t6, 0x97($sp)
/* 00E8 */ beql   $t6, $zero, .L1F0
/* 00EC */ lw     $ra, 0x24($sp)
/* 00F0 */ lw     $t9, GOT_camGetActive($gp)
/* 00F4 */ lw     $t7, 0x4C($s0)
/* 00F8 */ jalr   $t9
/* 00FC */ sw     $t7, 0x34($sp)
/* 0100 */ lwc1   $f4, 0x10($v0)
/* 0104 */ lwc1   $f6, 0x10($s0)
/* 0108 */ mtc1   $zero, $f8
/* 010C */ lw     $gp, 0x20($sp)
/* 0110 */ sub.s  $f12, $f4, $f6
/* 0114 */ lw     $t8, 0x34($sp)
/* 0118 */ c.lt.s $f12, $f8
/* 011C */ nop
/* 0120 */ bc1tl  .L1F0
/* 0124 */ lw     $ra, 0x24($sp)
/* 0128 */ lh     $v0, 0x1A($t8)
/* 012C */ beql   $v0, $zero, .L1F0
/* 0130 */ lw     $ra, 0x24($sp)
/* 0134 */ mtc1   $v0, $f10
/* 0138 */ lwc1   $f0, 0x8($s0)
/* 013C */ lw     $t9, GOT_mtxfFromScale($gp)
/* 0140 */ cvt.s.w $f16, $f10
/* 0144 */ mfc1   $a1, $f0
/* 0148 */ mfc1   $a3, $f0
/* 014C */ addiu  $a0, $sp, 0x40
/* 0150 */ div.s  $f2, $f12, $f16
/* 0154 */ mul.s  $f18, $f0, $f2
/* 0158 */ mfc1   $a2, $f18
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ lw     $gp, 0x20($sp)
/* 0168 */ lwc1   $f4, 0xC($s0)
/* 016C */ addiu  $a0, $sp, 0x40
/* 0170 */ lw     $at, GOT_D_80092A70($gp)
/* 0174 */ lw     $t9, GOT_objSetNextMatrix($gp)
/* 0178 */ lwc1   $f6, 0x0($at)
/* 017C */ lw     $at, GOT_D_80092A74($gp)
/* 0180 */ sub.s  $f8, $f4, $f6
/* 0184 */ lwc1   $f18, 0x0($at)
/* 0188 */ swc1   $f8, 0x70($sp)
/* 018C */ lwc1   $f10, 0x10($s0)
/* 0190 */ swc1   $f10, 0x74($sp)
/* 0194 */ lwc1   $f16, 0x14($s0)
/* 0198 */ sub.s  $f4, $f16, $f18
/* 019C */ jalr   $t9
/* 01A0 */ swc1   $f4, 0x78($sp)
/* 01A4 */ lw     $t9, 0x90($sp)
/* 01A8 */ lw     $gp, 0x20($sp)
/* 01AC */ lui    $at, 0x3F80
/* 01B0 */ sw     $t9, 0x10($sp)
/* 01B4 */ lw     $t9, GOT_objDrawModel($gp)
/* 01B8 */ mtc1   $at, $f6
/* 01BC */ or     $a0, $s0, $zero
/* 01C0 */ lw     $a1, 0x84($sp)
/* 01C4 */ lw     $a2, 0x88($sp)
/* 01C8 */ lw     $a3, 0x8C($sp)
/* 01CC */ jalr   $t9
/* 01D0 */ swc1   $f6, 0x14($sp)
/* 01D4 */ lw     $gp, 0x20($sp)
/* 01D8 */ or     $a0, $zero, $zero
/* 01DC */ lw     $t9, GOT_objSetNextMatrix($gp)
/* 01E0 */ jalr   $t9
/* 01E4 */ nop
/* 01E8 */ lw     $gp, 0x20($sp)
/* 01EC */ lw     $ra, 0x24($sp)
.L1F0:
/* 01F0 */ lw     $s0, 0x1C($sp)
/* 01F4 */ addiu  $sp, $sp, 0x80
/* 01F8 */ jr     $ra
/* 01FC */ nop

# export 4
glabel DB_FakeHorizon_free
/* 0200 */ sw     $a0, 0x0($sp)
/* 0204 */ sw     $a1, 0x4($sp)
/* 0208 */ jr     $ra
/* 020C */ nop

# export 5
glabel DB_FakeHorizon_getModelFlags
/* 0210 */ sw     $a0, 0x0($sp)
/* 0214 */ or     $v0, $zero, $zero
/* 0218 */ jr     $ra
/* 021C */ nop

# export 6
glabel DB_FakeHorizon_getStateSize
/* 0220 */ sw     $a0, 0x0($sp)
/* 0224 */ sw     $a1, 0x4($sp)
/* 0228 */ addiu  $v0, $zero, 0x2C
/* 022C */ jr     $ra
/* 0230 */ nop
/* 0234 */ nop
/* 0238 */ nop
/* 023C */ nop

dll_rodata
ro_0:
    .asciz " Found Vertex With No Alpha %i "
    .balign 4
