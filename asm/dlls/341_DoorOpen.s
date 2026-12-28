# DLL 341 (id 0x8084): DoorOpen (objects: DoorOpen)
# text 0x300, rodata 0x10, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DoorOpen_ctor
dll_dtor   DoorOpen_dtor
dll_export DoorOpen_setup  # 0
dll_export DoorOpen_control  # 1
dll_export DoorOpen_update  # 2
dll_export DoorOpen_print  # 3
dll_export DoorOpen_free  # 4
dll_export DoorOpen_getModelFlags  # 5
dll_export DoorOpen_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import dllLoad, 0x14
got_import gDLL_partfx, 0x18
got_import gDLL_expgfx, 0x1C
got_import gDLL_modgfx, 0x20
got_import dllFree, 0x24
dll_gp_relocs
    .word DoorOpen_setup
    .word DoorOpen_control
    .word DoorOpen_free
dll_data_relocs
dll_got_end

dll_text

glabel DoorOpen_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DoorOpen_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DoorOpen_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ lw     $t6, GOT_text($gp)
/* 0040 */ lw     $at, GOT_ro($gp)
/* 0044 */ lw     $v1, 0xB8($a2)
/* 0048 */ addiu  $t6, $t6, %lo(DoorOpen_seqCallback)
/* 004C */ sw     $t6, 0xBC($a2)
/* 0050 */ lh     $t7, 0x1C($a1)
/* 0054 */ lwc1   $f8, %lo(ro_0)($at)
/* 0058 */ mtc1   $t7, $f4
/* 005C */ nop
/* 0060 */ cvt.s.w $f6, $f4
/* 0064 */ mul.s  $f10, $f6, $f8
/* 0068 */ swc1   $f10, 0x0($v1)
/* 006C */ lb     $t8, 0x19($a1)
/* 0070 */ sh     $t8, 0x4($v1)
/* 0074 */ lb     $t9, 0x18($a1)
/* 0078 */ sll    $t0, $t9, 8
/* 007C */ sh     $t0, 0x0($a2)
/* 0080 */ lh     $t1, 0x1A($a1)
/* 0084 */ sll    $t2, $t1, 8
/* 0088 */ sh     $t2, 0x4($a2)
/* 008C */ lh     $t3, 0x20($a1)
/* 0090 */ sh     $t3, 0x6($v1)
/* 0094 */ lw     $t9, GOT_bitTableGet($gp)
/* 0098 */ lh     $a0, 0x6($v1)
/* 009C */ sw     $v1, 0x24($sp)
/* 00A0 */ jalr   $t9
/* 00A4 */ nop
/* 00A8 */ lw     $v1, 0x24($sp)
/* 00AC */ lw     $gp, 0x18($sp)
/* 00B0 */ addiu  $a0, $zero, 0x103A
/* 00B4 */ sb     $v0, 0xA($v1)
/* 00B8 */ lw     $t9, GOT_dllLoad($gp)
/* 00BC */ addiu  $a1, $zero, 0x1
/* 00C0 */ jalr   $t9
/* 00C4 */ nop
/* 00C8 */ lw     $gp, 0x18($sp)
/* 00CC */ lw     $ra, 0x1C($sp)
/* 00D0 */ lw     $at, GOT_data($gp)
/* 00D4 */ sw     $v0, %lo(data_0)($at)
/* 00D8 */ jr     $ra
/* 00DC */ addiu  $sp, $sp, 0x28

# export 1
glabel DoorOpen_control
/* 00E0 */ lui    $gp, 0x0
/* 00E4 */ ori    $gp, $gp, 0x0
/* 00E8 */ nop
/* 00EC */ addiu  $sp, $sp, -0x30
/* 00F0 */ sw     $ra, 0x24($sp)
/* 00F4 */ sw     $gp, 0x20($sp)
/* 00F8 */ sw     $a0, 0x30($sp)
/* 00FC */ lw     $t6, 0x30($sp)
/* 0100 */ addiu  $at, $zero, -0x1
/* 0104 */ lw     $v1, 0xB8($t6)
/* 0108 */ lh     $a1, 0x6($v1)
/* 010C */ beql   $a1, $at, .L13C
/* 0110 */ lb     $t7, 0xA($v1)
/* 0114 */ lw     $t9, GOT_bitTableGet($gp)
/* 0118 */ or     $a0, $a1, $zero
/* 011C */ sw     $v1, 0x2C($sp)
/* 0120 */ jalr   $t9
/* 0124 */ nop
/* 0128 */ lw     $gp, 0x20($sp)
/* 012C */ bnez   $v0, .L138
/* 0130 */ lw     $v1, 0x2C($sp)
/* 0134 */ sb     $zero, 0xA($v1)
.L138:
/* 0138 */ lb     $t7, 0xA($v1)
.L13C:
/* 013C */ bnel   $t7, $zero, .L1F8
/* 0140 */ lw     $ra, 0x24($sp)
/* 0144 */ lh     $a1, 0x6($v1)
/* 0148 */ addiu  $at, $zero, -0x1
/* 014C */ beql   $a1, $at, .L1F8
/* 0150 */ lw     $ra, 0x24($sp)
/* 0154 */ lw     $t9, GOT_bitTableGet($gp)
/* 0158 */ or     $a0, $a1, $zero
/* 015C */ sw     $v1, 0x2C($sp)
/* 0160 */ jalr   $t9
/* 0164 */ nop
/* 0168 */ lw     $gp, 0x20($sp)
/* 016C */ beqz   $v0, .L1F4
/* 0170 */ lw     $v1, 0x2C($sp)
/* 0174 */ lw     $t0, GOT_gDLL_partfx($gp)
/* 0178 */ addiu  $t8, $zero, 0x1
/* 017C */ sb     $t8, 0xA($v1)
/* 0180 */ lw     $t0, 0x0($t0)
/* 0184 */ addiu  $t9, $zero, -0x1
/* 0188 */ sw     $t9, 0x10($sp)
/* 018C */ sw     $v1, 0x2C($sp)
/* 0190 */ sw     $zero, 0x14($sp)
/* 0194 */ lw     $t1, 0x0($t0)
/* 0198 */ lw     $a0, 0x30($sp)
/* 019C */ addiu  $a1, $zero, 0x28A
/* 01A0 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 01A4 */ or     $a2, $zero, $zero
/* 01A8 */ addiu  $a3, $zero, 0x4
/* 01AC */ jalr   $t9
/* 01B0 */ nop
/* 01B4 */ lw     $gp, 0x20($sp)
/* 01B8 */ lw     $v1, 0x2C($sp)
/* 01BC */ addiu  $t2, $zero, -0x1
/* 01C0 */ lw     $t3, GOT_data($gp)
/* 01C4 */ lh     $a1, 0x4($v1)
/* 01C8 */ sw     $t2, 0x10($sp)
/* 01CC */ lw     $t3, %lo(data_0)($t3)
/* 01D0 */ sw     $v1, 0x14($sp)
/* 01D4 */ lw     $a0, 0x30($sp)
/* 01D8 */ lw     $t4, 0x0($t3)
/* 01DC */ or     $a2, $zero, $zero
/* 01E0 */ addiu  $a3, $zero, 0x4
/* 01E4 */ lw     $t9, 0x4($t4)
/* 01E8 */ jalr   $t9
/* 01EC */ nop
/* 01F0 */ lw     $gp, 0x20($sp)
.L1F4:
/* 01F4 */ lw     $ra, 0x24($sp)
.L1F8:
/* 01F8 */ addiu  $sp, $sp, 0x30
/* 01FC */ jr     $ra
/* 0200 */ nop

# export 2
glabel DoorOpen_update
/* 0204 */ sw     $a0, 0x0($sp)
/* 0208 */ jr     $ra
/* 020C */ nop

# export 3
glabel DoorOpen_print
/* 0210 */ sw     $a0, 0x0($sp)
/* 0214 */ sw     $a1, 0x4($sp)
/* 0218 */ sw     $a2, 0x8($sp)
/* 021C */ sw     $a3, 0xC($sp)
/* 0220 */ jr     $ra
/* 0224 */ nop

# export 4
glabel DoorOpen_free
/* 0228 */ lui    $gp, 0x0
/* 022C */ ori    $gp, $gp, 0x0
/* 0230 */ nop
/* 0234 */ addiu  $sp, $sp, -0x20
/* 0238 */ sw     $ra, 0x1C($sp)
/* 023C */ sw     $gp, 0x18($sp)
/* 0240 */ sw     $a0, 0x20($sp)
/* 0244 */ sw     $a1, 0x24($sp)
/* 0248 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 024C */ lw     $a0, 0x20($sp)
/* 0250 */ lw     $t6, 0x0($t6)
/* 0254 */ lw     $t7, 0x0($t6)
/* 0258 */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 025C */ jalr   $t9
/* 0260 */ nop
/* 0264 */ lw     $gp, 0x18($sp)
/* 0268 */ lw     $a0, 0x20($sp)
/* 026C */ lw     $t8, GOT_gDLL_modgfx($gp)
/* 0270 */ lw     $t8, 0x0($t8)
/* 0274 */ lw     $t0, 0x0($t8)
/* 0278 */ lw     $t9, 0x18($t0)  # gDLL_modgfx[5]
/* 027C */ jalr   $t9
/* 0280 */ nop
/* 0284 */ lw     $gp, 0x18($sp)
/* 0288 */ lw     $t9, GOT_dllFree($gp)
/* 028C */ lw     $a0, GOT_data($gp)
/* 0290 */ jalr   $t9
/* 0294 */ lw     $a0, %lo(data_0)($a0)
/* 0298 */ lw     $gp, 0x18($sp)
/* 029C */ lw     $ra, 0x1C($sp)
/* 02A0 */ addiu  $sp, $sp, 0x20
/* 02A4 */ jr     $ra
/* 02A8 */ nop

# export 5
glabel DoorOpen_getModelFlags
/* 02AC */ sw     $a0, 0x0($sp)
/* 02B0 */ or     $v0, $zero, $zero
/* 02B4 */ jr     $ra
/* 02B8 */ nop

# export 6
glabel DoorOpen_getStateSize
/* 02BC */ sw     $a0, 0x0($sp)
/* 02C0 */ sw     $a1, 0x4($sp)
/* 02C4 */ addiu  $v0, $zero, 0xC
/* 02C8 */ jr     $ra
/* 02CC */ nop

# clears sequence command 1, does nothing else
glabel DoorOpen_seqCallback
/* 02D0 */ sw     $a0, 0x0($sp)
/* 02D4 */ sw     $a1, 0x4($sp)
/* 02D8 */ sw     $a3, 0xC($sp)
/* 02DC */ lbu    $t6, 0x8D($a2)
/* 02E0 */ addiu  $at, $zero, 0x1
/* 02E4 */ or     $v0, $zero, $zero
/* 02E8 */ bne    $t6, $at, .L2F4
/* 02EC */ nop
/* 02F0 */ sb     $zero, 0x8D($a2)
.L2F4:
/* 02F4 */ jr     $ra
/* 02F8 */ nop
/* 02FC */ nop

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
