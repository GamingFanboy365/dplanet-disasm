# DLL 343 (id 0x8086): CF_DoorLight (objects: CF_DoorLight, DR_LightPole)
# text 0x2A0, rodata 0x40, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CF_DoorLight_ctor
dll_dtor   CF_DoorLight_dtor
dll_export CF_DoorLight_setup  # 0
dll_export CF_DoorLight_control  # 1
dll_export CF_DoorLight_update  # 2
dll_export CF_DoorLight_print  # 3
dll_export CF_DoorLight_free  # 4
dll_export CF_DoorLight_getModelFlags  # 5
dll_export CF_DoorLight_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import func_800348A0, 0x14
got_import func_80014670, 0x18
dll_gp_relocs
    .word CF_DoorLight_setup
    .word CF_DoorLight_control
dll_data_relocs
dll_got_end

dll_text

glabel CF_DoorLight_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CF_DoorLight_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CF_DoorLight_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ lw     $v1, 0xB8($a2)
/* 0040 */ sw     $zero, 0x0($v1)
/* 0044 */ lb     $t6, 0x19($a1)
/* 0048 */ sll    $t7, $t6, 9
/* 004C */ sh     $t7, 0x0($a2)
/* 0050 */ lh     $t8, 0x1A($a1)
/* 0054 */ sll    $t9, $t8, 8
/* 0058 */ sw     $t9, 0x8($v1)
/* 005C */ lh     $t0, 0x1C($a1)
/* 0060 */ sb     $t0, 0x4($v1)
/* 0064 */ lb     $t1, 0x18($a1)
/* 0068 */ sll    $t2, $t1, 8
/* 006C */ sw     $t2, 0xC($v1)
/* 0070 */ lw     $t9, GOT_func_800147EC($gp)
/* 0074 */ lh     $a0, 0x1E($a1)
/* 0078 */ sw     $a2, 0x28($sp)
/* 007C */ jalr   $t9
/* 0080 */ sw     $v1, 0x24($sp)
/* 0084 */ lw     $v1, 0x24($sp)
/* 0088 */ andi   $a0, $v0, 0x1
/* 008C */ sll    $t3, $a0, 6
/* 0090 */ lbu    $t5, 0x14($v1)
/* 0094 */ andi   $t4, $t3, 0x40
/* 0098 */ lw     $gp, 0x18($sp)
/* 009C */ andi   $t6, $t5, 0xFFBF
/* 00A0 */ or     $t7, $t4, $t6
/* 00A4 */ lw     $a2, 0x28($sp)
/* 00A8 */ beqz   $a0, .LC4
/* 00AC */ sb     $t7, 0x14($v1)
/* 00B0 */ lw     $t8, 0x8($v1)
/* 00B4 */ andi   $t9, $t7, 0xFF
/* 00B8 */ ori    $t1, $t9, 0x20
/* 00BC */ sb     $t1, 0x14($v1)
/* 00C0 */ sw     $t8, 0x10($v1)
.LC4:
/* 00C4 */ lhu    $t2, 0xB0($a2)
/* 00C8 */ ori    $t5, $t2, 0x2000
/* 00CC */ sh     $t5, 0xB0($a2)
/* 00D0 */ ori    $t4, $t5, 0x4000
/* 00D4 */ sh     $t4, 0xB0($a2)
/* 00D8 */ lw     $ra, 0x1C($sp)
/* 00DC */ jr     $ra
/* 00E0 */ addiu  $sp, $sp, 0x28

# export 1
glabel CF_DoorLight_control
/* 00E4 */ lui    $gp, 0x0
/* 00E8 */ ori    $gp, $gp, 0x0
/* 00EC */ nop
/* 00F0 */ addiu  $sp, $sp, -0x30
/* 00F4 */ sw     $ra, 0x1C($sp)
/* 00F8 */ sw     $gp, 0x18($sp)
/* 00FC */ or     $a3, $a0, $zero
/* 0100 */ lw     $t6, 0x4C($a3)
/* 0104 */ lw     $v1, 0xB8($a3)
/* 0108 */ sw     $t6, 0x24($sp)
/* 010C */ lw     $t7, 0x14($v1)
/* 0110 */ sll    $t9, $t7, 2
/* 0114 */ bltzl  $t9, .L164
/* 0118 */ lw     $t7, 0x14($v1)
/* 011C */ lw     $t9, GOT_func_800147EC($gp)
/* 0120 */ lh     $a0, 0x20($t6)
/* 0124 */ sw     $a3, 0x30($sp)
/* 0128 */ jalr   $t9
/* 012C */ sw     $v1, 0x2C($sp)
/* 0130 */ lw     $gp, 0x18($sp)
/* 0134 */ lw     $v1, 0x2C($sp)
/* 0138 */ beqz   $v0, .L160
/* 013C */ lw     $a3, 0x30($sp)
/* 0140 */ lw     $t1, 0x14($v1)
/* 0144 */ sll    $t3, $t1, 1
/* 0148 */ bltzl  $t3, .L164
/* 014C */ lw     $t7, 0x14($v1)
/* 0150 */ lbu    $t5, 0x14($v1)
/* 0154 */ sw     $zero, 0x10($v1)
/* 0158 */ ori    $t6, $t5, 0x20
/* 015C */ sb     $t6, 0x14($v1)
.L160:
/* 0160 */ lw     $t7, 0x14($v1)
.L164:
/* 0164 */ or     $a0, $a3, $zero
/* 0168 */ sll    $t8, $t7, 2
/* 016C */ srl    $t9, $t8, 31
/* 0170 */ beql   $t9, $zero, .L234
/* 0174 */ lw     $ra, 0x1C($sp)
/* 0178 */ lw     $t9, GOT_func_800348A0($gp)
/* 017C */ lw     $a1, 0x0($v1)
/* 0180 */ sw     $v1, 0x2C($sp)
/* 0184 */ jalr   $t9
/* 0188 */ or     $a2, $zero, $zero
/* 018C */ lw     $gp, 0x18($sp)
/* 0190 */ lw     $v1, 0x2C($sp)
/* 0194 */ beqz   $v0, .L230
/* 0198 */ or     $a2, $v0, $zero
/* 019C */ lw     $t0, 0x10($v1)
/* 01A0 */ lbu    $t1, 0x4($v1)
/* 01A4 */ addu   $v0, $t0, $t1
/* 01A8 */ bgez   $v0, .L1BC
/* 01AC */ sw     $v0, 0x10($v1)
/* 01B0 */ sw     $zero, 0x10($v1)
/* 01B4 */ b      .L22C
/* 01B8 */ or     $v0, $zero, $zero
.L1BC:
/* 01BC */ lw     $t3, 0x8($v1)
/* 01C0 */ lw     $t4, 0x24($sp)
/* 01C4 */ slt    $at, $t3, $v0
/* 01C8 */ beql   $at, $zero, .L230
/* 01CC */ sw     $v0, 0x0($a2)
/* 01D0 */ lh     $a0, 0x1E($t4)
/* 01D4 */ addiu  $at, $zero, -0x1
/* 01D8 */ beql   $a0, $at, .L228
/* 01DC */ lw     $v0, 0xC($v1)
/* 01E0 */ lw     $t9, GOT_func_80014670($gp)
/* 01E4 */ addiu  $a1, $zero, 0x1
/* 01E8 */ sw     $v1, 0x2C($sp)
/* 01EC */ jalr   $t9
/* 01F0 */ sw     $a2, 0x28($sp)
/* 01F4 */ lw     $v1, 0x2C($sp)
/* 01F8 */ lw     $gp, 0x18($sp)
/* 01FC */ lw     $a2, 0x28($sp)
/* 0200 */ lbu    $t5, 0x14($v1)
/* 0204 */ lw     $v0, 0x8($v1)
/* 0208 */ andi   $t7, $t5, 0xFFDF
/* 020C */ andi   $t8, $t7, 0xBF
/* 0210 */ ori    $t9, $t8, 0x40
/* 0214 */ sb     $t7, 0x14($v1)
/* 0218 */ sb     $t9, 0x14($v1)
/* 021C */ b      .L22C
/* 0220 */ sw     $v0, 0x10($v1)
/* 0224 */ lw     $v0, 0xC($v1)
.L228:
/* 0228 */ sw     $v0, 0x10($v1)
.L22C:
/* 022C */ sw     $v0, 0x0($a2)
.L230:
/* 0230 */ lw     $ra, 0x1C($sp)
.L234:
/* 0234 */ addiu  $sp, $sp, 0x30
/* 0238 */ jr     $ra
/* 023C */ nop

# export 2
glabel CF_DoorLight_update
/* 0240 */ sw     $a0, 0x0($sp)
/* 0244 */ jr     $ra
/* 0248 */ nop

# export 3
glabel CF_DoorLight_print
/* 024C */ sw     $a0, 0x0($sp)
/* 0250 */ sw     $a1, 0x4($sp)
/* 0254 */ sw     $a2, 0x8($sp)
/* 0258 */ sw     $a3, 0xC($sp)
/* 025C */ jr     $ra
/* 0260 */ nop

# export 4
glabel CF_DoorLight_free
/* 0264 */ sw     $a0, 0x0($sp)
/* 0268 */ sw     $a1, 0x4($sp)
/* 026C */ jr     $ra
/* 0270 */ nop

# export 5
glabel CF_DoorLight_getModelFlags
/* 0274 */ sw     $a0, 0x0($sp)
/* 0278 */ or     $v0, $zero, $zero
/* 027C */ jr     $ra
/* 0280 */ nop

# export 6
glabel CF_DoorLight_getStateSize
/* 0284 */ sw     $a0, 0x0($sp)
/* 0288 */ sw     $a1, 0x4($sp)
/* 028C */ addiu  $v0, $zero, 0x18
/* 0290 */ jr     $ra
/* 0294 */ nop
/* 0298 */ nop
/* 029C */ nop

dll_rodata
ro_0:
    .asciz " TFRAME ANIMATOR: no speed give \n"
    .balign 4
    .asciz " Set bit %i "
    .balign 4
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
