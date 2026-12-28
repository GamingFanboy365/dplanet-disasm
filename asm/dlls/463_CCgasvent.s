# DLL 463 (id 0x80FE): CCgasvent (objects: CCgasvent)
# text 0x2B0, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CCgasvent_ctor
dll_dtor   CCgasvent_dtor
dll_export CCgasvent_setup  # 0
dll_export CCgasvent_control  # 1
dll_export CCgasvent_update  # 2
dll_export CCgasvent_print  # 3
dll_export CCgasvent_free  # 4
dll_export CCgasvent_getModelFlags  # 5
dll_export CCgasvent_getStateSize  # 6
dll_header_end

dll_got
got_import objAddToGroup, 0x10
got_import objFindNearestInGroup, 0x14
got_import gDLL_amsfx, 0x18
got_import gDLL_partfx, 0x1C
got_import objRemoveFromGroup, 0x20
dll_gp_relocs
    .word CCgasvent_setup
    .word CCgasvent_control
    .word CCgasvent_free
dll_data_relocs
dll_got_end

dll_text

glabel CCgasvent_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CCgasvent_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CCgasvent_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x24($sp)
/* 0034 */ sw     $a2, 0x28($sp)
/* 0038 */ lw     $t9, GOT_objAddToGroup($gp)
/* 003C */ addiu  $a1, $zero, 0x40
/* 0040 */ sw     $a0, 0x20($sp)
/* 0044 */ jalr   $t9
/* 0048 */ nop
/* 004C */ lw     $a0, 0x20($sp)
/* 0050 */ lw     $gp, 0x18($sp)
/* 0054 */ lhu    $t6, 0xB0($a0)
/* 0058 */ ori    $t7, $t6, 0x2000
/* 005C */ sh     $t7, 0xB0($a0)
/* 0060 */ lw     $ra, 0x1C($sp)
/* 0064 */ jr     $ra
/* 0068 */ addiu  $sp, $sp, 0x20

# export 1
glabel CCgasvent_control
/* 006C */ lui    $gp, 0x0
/* 0070 */ ori    $gp, $gp, 0x0
/* 0074 */ nop
/* 0078 */ addiu  $sp, $sp, -0x40
/* 007C */ sw     $s0, 0x24($sp)
/* 0080 */ or     $s0, $a0, $zero
/* 0084 */ sw     $ra, 0x2C($sp)
/* 0088 */ sw     $gp, 0x28($sp)
/* 008C */ lw     $at, GOT_ro($gp)
/* 0090 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0094 */ lw     $v1, 0xB8($s0)
/* 0098 */ lwc1   $f4, %lo(ro_0)($at)
/* 009C */ addiu  $a0, $zero, 0x6
/* 00A0 */ or     $a1, $s0, $zero
/* 00A4 */ addiu  $a2, $sp, 0x38
/* 00A8 */ sw     $v1, 0x3C($sp)
/* 00AC */ jalr   $t9
/* 00B0 */ swc1   $f4, 0x38($sp)
/* 00B4 */ lui    $at, 0x4120
/* 00B8 */ mtc1   $at, $f8
/* 00BC */ lwc1   $f6, 0x38($sp)
/* 00C0 */ lw     $gp, 0x28($sp)
/* 00C4 */ lw     $v1, 0x3C($sp)
/* 00C8 */ c.lt.s $f6, $f8
/* 00CC */ nop
/* 00D0 */ bc1fl  .L150
/* 00D4 */ lw     $t1, 0x0($v1)
/* 00D8 */ lw     $v0, 0x0($v1)
/* 00DC */ beql   $v0, $zero, .L1D8
/* 00E0 */ lw     $ra, 0x2C($sp)
/* 00E4 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 00E8 */ sw     $v1, 0x3C($sp)
/* 00EC */ or     $a0, $v0, $zero
/* 00F0 */ lw     $t6, 0x0($t6)
/* 00F4 */ lw     $t7, 0x0($t6)
/* 00F8 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 00FC */ jalr   $t9
/* 0100 */ nop
/* 0104 */ lw     $gp, 0x28($sp)
/* 0108 */ lw     $v1, 0x3C($sp)
/* 010C */ or     $a0, $s0, $zero
/* 0110 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0114 */ sw     $zero, 0x0($v1)
/* 0118 */ sw     $zero, 0x18($sp)
/* 011C */ lw     $t8, 0x0($t8)
/* 0120 */ sw     $zero, 0x14($sp)
/* 0124 */ sw     $zero, 0x10($sp)
/* 0128 */ lw     $t0, 0x0($t8)
/* 012C */ addiu  $a1, $zero, 0xB96
/* 0130 */ addiu  $a2, $zero, 0x7F
/* 0134 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0138 */ or     $a3, $zero, $zero
/* 013C */ jalr   $t9
/* 0140 */ nop
/* 0144 */ b      .L1D4
/* 0148 */ lw     $gp, 0x28($sp)
/* 014C */ lw     $t1, 0x0($v1)
.L150:
/* 0150 */ bnez   $t1, .L19C
/* 0154 */ nop
/* 0158 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 015C */ sw     $zero, 0x10($sp)
/* 0160 */ sw     $zero, 0x14($sp)
/* 0164 */ lw     $t2, 0x0($t2)
/* 0168 */ sw     $zero, 0x18($sp)
/* 016C */ sw     $v1, 0x3C($sp)
/* 0170 */ lw     $t3, 0x0($t2)
/* 0174 */ or     $a0, $s0, $zero
/* 0178 */ addiu  $a1, $zero, 0xB95
/* 017C */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0180 */ addiu  $a2, $zero, 0x7F
/* 0184 */ or     $a3, $zero, $zero
/* 0188 */ jalr   $t9
/* 018C */ nop
/* 0190 */ lw     $v1, 0x3C($sp)
/* 0194 */ lw     $gp, 0x28($sp)
/* 0198 */ sw     $v0, 0x0($v1)
.L19C:
/* 019C */ lw     $t5, GOT_gDLL_partfx($gp)
/* 01A0 */ addiu  $t4, $zero, -0x1
/* 01A4 */ sw     $t4, 0x10($sp)
/* 01A8 */ lw     $t5, 0x0($t5)
/* 01AC */ sw     $zero, 0x14($sp)
/* 01B0 */ or     $a0, $s0, $zero
/* 01B4 */ lw     $t6, 0x0($t5)
/* 01B8 */ addiu  $a1, $zero, 0x3DF
/* 01BC */ or     $a2, $zero, $zero
/* 01C0 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 01C4 */ or     $a3, $zero, $zero
/* 01C8 */ jalr   $t9
/* 01CC */ nop
/* 01D0 */ lw     $gp, 0x28($sp)
.L1D4:
/* 01D4 */ lw     $ra, 0x2C($sp)
.L1D8:
/* 01D8 */ lw     $s0, 0x24($sp)
/* 01DC */ addiu  $sp, $sp, 0x40
/* 01E0 */ jr     $ra
/* 01E4 */ nop

# export 2
glabel CCgasvent_update
/* 01E8 */ sw     $a0, 0x0($sp)
/* 01EC */ jr     $ra
/* 01F0 */ nop

# export 3
glabel CCgasvent_print
/* 01F4 */ sw     $a0, 0x0($sp)
/* 01F8 */ sw     $a1, 0x4($sp)
/* 01FC */ sw     $a2, 0x8($sp)
/* 0200 */ sw     $a3, 0xC($sp)
/* 0204 */ jr     $ra
/* 0208 */ nop

# export 4
glabel CCgasvent_free
/* 020C */ lui    $gp, 0x0
/* 0210 */ ori    $gp, $gp, 0x0
/* 0214 */ nop
/* 0218 */ addiu  $sp, $sp, -0x28
/* 021C */ sw     $ra, 0x1C($sp)
/* 0220 */ sw     $gp, 0x18($sp)
/* 0224 */ sw     $a1, 0x2C($sp)
/* 0228 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 022C */ lw     $t6, 0xB8($a0)
/* 0230 */ addiu  $a1, $zero, 0x40
/* 0234 */ jalr   $t9
/* 0238 */ sw     $t6, 0x24($sp)
/* 023C */ lw     $t7, 0x24($sp)
/* 0240 */ lw     $gp, 0x18($sp)
/* 0244 */ lw     $v0, 0x0($t7)
/* 0248 */ beql   $v0, $zero, .L274
/* 024C */ lw     $ra, 0x1C($sp)
/* 0250 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0254 */ or     $a0, $v0, $zero
/* 0258 */ lw     $t8, 0x0($t8)
/* 025C */ lw     $t9, 0x0($t8)
/* 0260 */ lw     $t9, 0x1C($t9)  # gDLL_amsfx[6]
/* 0264 */ jalr   $t9
/* 0268 */ nop
/* 026C */ lw     $gp, 0x18($sp)
/* 0270 */ lw     $ra, 0x1C($sp)
.L274:
/* 0274 */ addiu  $sp, $sp, 0x28
/* 0278 */ jr     $ra
/* 027C */ nop

# export 5
glabel CCgasvent_getModelFlags
/* 0280 */ sw     $a0, 0x0($sp)
/* 0284 */ or     $v0, $zero, $zero
/* 0288 */ jr     $ra
/* 028C */ nop

# export 6
glabel CCgasvent_getStateSize
/* 0290 */ sw     $a0, 0x0($sp)
/* 0294 */ sw     $a1, 0x4($sp)
/* 0298 */ addiu  $v0, $zero, 0x4
/* 029C */ jr     $ra
/* 02A0 */ nop
/* 02A4 */ nop
/* 02A8 */ nop
/* 02AC */ nop

dll_rodata
ro_0:
    .word 0x7F7FFFFF  # 3.40282e+38f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
