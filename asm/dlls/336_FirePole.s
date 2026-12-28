# DLL 336 (id 0x807F): FirePole (objects: FirePole)
# text 0x250, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   FirePole_ctor
dll_dtor   FirePole_dtor
dll_export FirePole_setup  # 0
dll_export FirePole_control  # 1
dll_export FirePole_update  # 2
dll_export FirePole_print  # 3
dll_export FirePole_free  # 4
dll_export FirePole_getModelFlags  # 5
dll_export FirePole_getStateSize  # 6
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import dllLoad, 0x14
got_import dllFree, 0x18
got_import objDrawModel, 0x1C
got_import gDLL_modgfx, 0x20
got_import gDLL_expgfx, 0x24
got_import objFreeObjectType, 0x28
dll_gp_relocs
    .word FirePole_setup
    .word FirePole_print
    .word FirePole_free
dll_data_relocs
dll_got_end

dll_text

glabel FirePole_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel FirePole_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel FirePole_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x50
/* 0028 */ sw     $s0, 0x1C($sp)
/* 002C */ sw     $a2, 0x58($sp)
/* 0030 */ or     $a2, $a1, $zero
/* 0034 */ or     $s0, $a0, $zero
/* 0038 */ sw     $ra, 0x24($sp)
/* 003C */ sw     $gp, 0x20($sp)
/* 0040 */ sw     $a1, 0x54($sp)
/* 0044 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0048 */ lh     $t6, 0x0($a2)
/* 004C */ sw     $a2, 0x54($sp)
/* 0050 */ or     $a0, $s0, $zero
/* 0054 */ addiu  $a1, $zero, 0x37
/* 0058 */ jalr   $t9
/* 005C */ sw     $t6, 0x4C($sp)
/* 0060 */ lw     $t7, 0x4C($sp)
/* 0064 */ addiu  $at, $zero, 0x8A
/* 0068 */ lw     $gp, 0x20($sp)
/* 006C */ bne    $t7, $at, .L128
/* 0070 */ lw     $a2, 0x54($sp)
/* 0074 */ lb     $t8, 0x18($a2)
/* 0078 */ sh     $zero, 0x2($s0)
/* 007C */ addiu  $a0, $zero, 0x1011
/* 0080 */ sll    $t9, $t8, 8
/* 0084 */ sh     $t9, 0x0($s0)
/* 0088 */ lh     $t0, 0x1C($a2)
/* 008C */ sh     $t0, 0x4($s0)
/* 0090 */ lh     $v0, 0x1A($a2)
/* 0094 */ blez   $v0, .LB8
/* 0098 */ nop
/* 009C */ mtc1   $v0, $f4
/* 00A0 */ lui    $at, 0x3900
/* 00A4 */ mtc1   $at, $f8
/* 00A8 */ cvt.s.w $f6, $f4
/* 00AC */ mul.s  $f10, $f6, $f8
/* 00B0 */ b      .LC4
/* 00B4 */ swc1   $f10, 0x8($s0)
.LB8:
/* 00B8 */ lw     $at, GOT_ro($gp)
/* 00BC */ lwc1   $f16, %lo(ro_0)($at)
/* 00C0 */ swc1   $f16, 0x8($s0)
.LC4:
/* 00C4 */ lw     $t9, GOT_dllLoad($gp)
/* 00C8 */ lui    $at, 0x4000
/* 00CC */ mtc1   $at, $f18
/* 00D0 */ addiu  $a1, $zero, 0x1
/* 00D4 */ jalr   $t9
/* 00D8 */ swc1   $f18, 0x40($sp)
/* 00DC */ addiu  $t1, $zero, -0x1
/* 00E0 */ sw     $v0, 0x48($sp)
/* 00E4 */ sw     $t1, 0x10($sp)
/* 00E8 */ sw     $zero, 0x14($sp)
/* 00EC */ lw     $t2, 0x0($v0)
/* 00F0 */ lui    $a3, 0x1
/* 00F4 */ lw     $gp, 0x20($sp)
/* 00F8 */ lw     $t9, 0x4($t2)
/* 00FC */ ori    $a3, $a3, 0x4
/* 0100 */ or     $a0, $s0, $zero
/* 0104 */ or     $a1, $zero, $zero
/* 0108 */ jalr   $t9
/* 010C */ addiu  $a2, $sp, 0x30
/* 0110 */ lw     $gp, 0x20($sp)
/* 0114 */ lw     $a0, 0x48($sp)
/* 0118 */ lw     $t9, GOT_dllFree($gp)
/* 011C */ jalr   $t9
/* 0120 */ nop
/* 0124 */ lw     $gp, 0x20($sp)
.L128:
/* 0128 */ lw     $ra, 0x24($sp)
/* 012C */ lw     $s0, 0x1C($sp)
/* 0130 */ addiu  $sp, $sp, 0x50
/* 0134 */ jr     $ra
/* 0138 */ nop

# export 1
glabel FirePole_control
/* 013C */ jr     $ra
/* 0140 */ nop

# export 2
glabel FirePole_update
/* 0144 */ sw     $a0, 0x0($sp)
/* 0148 */ jr     $ra
/* 014C */ nop

# export 3
glabel FirePole_print
/* 0150 */ lui    $gp, 0x0
/* 0154 */ ori    $gp, $gp, 0x0
/* 0158 */ nop
/* 015C */ addiu  $sp, $sp, -0x28
/* 0160 */ sw     $ra, 0x24($sp)
/* 0164 */ sw     $gp, 0x20($sp)
/* 0168 */ lb     $t6, 0x3F($sp)
/* 016C */ lw     $t7, 0x38($sp)
/* 0170 */ lui    $at, 0x3F80
/* 0174 */ beql   $t6, $zero, .L198
/* 0178 */ lw     $ra, 0x24($sp)
/* 017C */ lw     $t9, GOT_objDrawModel($gp)
/* 0180 */ mtc1   $at, $f18
/* 0184 */ sw     $t7, 0x10($sp)
/* 0188 */ jalr   $t9
/* 018C */ swc1   $f18, 0x14($sp)
/* 0190 */ lw     $gp, 0x20($sp)
/* 0194 */ lw     $ra, 0x24($sp)
.L198:
/* 0198 */ addiu  $sp, $sp, 0x28
/* 019C */ jr     $ra
/* 01A0 */ nop

# export 4
glabel FirePole_free
/* 01A4 */ lui    $gp, 0x0
/* 01A8 */ ori    $gp, $gp, 0x0
/* 01AC */ nop
/* 01B0 */ addiu  $sp, $sp, -0x20
/* 01B4 */ sw     $ra, 0x1C($sp)
/* 01B8 */ sw     $gp, 0x18($sp)
/* 01BC */ sw     $a0, 0x20($sp)
/* 01C0 */ sw     $a1, 0x24($sp)
/* 01C4 */ lw     $t6, GOT_gDLL_modgfx($gp)
/* 01C8 */ lw     $a0, 0x20($sp)
/* 01CC */ lw     $t6, 0x0($t6)
/* 01D0 */ lw     $t7, 0x0($t6)
/* 01D4 */ lw     $t9, 0x18($t7)  # gDLL_modgfx[5]
/* 01D8 */ jalr   $t9
/* 01DC */ nop
/* 01E0 */ lw     $gp, 0x18($sp)
/* 01E4 */ lw     $a0, 0x20($sp)
/* 01E8 */ lw     $t8, GOT_gDLL_expgfx($gp)
/* 01EC */ lw     $t8, 0x0($t8)
/* 01F0 */ lw     $t0, 0x0($t8)
/* 01F4 */ lw     $t9, 0x18($t0)  # gDLL_expgfx[5]
/* 01F8 */ jalr   $t9
/* 01FC */ nop
/* 0200 */ lw     $gp, 0x18($sp)
/* 0204 */ lw     $a0, 0x20($sp)
/* 0208 */ addiu  $a1, $zero, 0x37
/* 020C */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0210 */ jalr   $t9
/* 0214 */ nop
/* 0218 */ lw     $gp, 0x18($sp)
/* 021C */ lw     $ra, 0x1C($sp)
/* 0220 */ addiu  $sp, $sp, 0x20
/* 0224 */ jr     $ra
/* 0228 */ nop

# export 5
glabel FirePole_getModelFlags
/* 022C */ sw     $a0, 0x0($sp)
/* 0230 */ addiu  $v0, $zero, 0x1
/* 0234 */ jr     $ra
/* 0238 */ nop

# export 6
glabel FirePole_getStateSize
/* 023C */ sw     $a0, 0x0($sp)
/* 0240 */ sw     $a1, 0x4($sp)
/* 0244 */ or     $v0, $zero, $zero
/* 0248 */ jr     $ra
/* 024C */ nop

dll_rodata
ro_0:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
