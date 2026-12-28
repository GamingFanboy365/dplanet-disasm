# DLL 493 (id 0x811C): NWsfx (objects: NWsfx)
# text 0x280, rodata 0x0, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   NWsfx_ctor
dll_dtor   NWsfx_dtor
dll_export NWsfx_setup  # 0
dll_export NWsfx_control  # 1
dll_export NWsfx_update  # 2
dll_export NWsfx_print  # 3
dll_export NWsfx_free  # 4
dll_export NWsfx_getModelFlags  # 5
dll_export NWsfx_getStateSize  # 6
dll_header_end

dll_got
got_import D_8008C950, 0x10
got_import func_800155C4, 0x14
got_import func_800147EC, 0x18
got_import D_8008C9A4, 0x1C
got_import func_80035000, 0x20
dll_gp_relocs
    .word NWsfx_setup
    .word NWsfx_control
    .word NWsfx_print
dll_data_relocs
dll_got_end

dll_text

glabel NWsfx_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel NWsfx_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel NWsfx_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lw     $v0, 0xB8($a0)
/* 002C */ lh     $t6, 0x18($a1)
/* 0030 */ sh     $t6, 0x0($v0)
/* 0034 */ lbu    $v1, 0x1B($a1)
/* 0038 */ sll    $t7, $v1, 4
/* 003C */ subu   $t7, $t7, $v1
/* 0040 */ sll    $t8, $t7, 18
/* 0044 */ sra    $t9, $t8, 16
/* 0048 */ sh     $t9, 0xA($v0)
/* 004C */ sh     $t9, 0x8($v0)
/* 0050 */ lbu    $t0, 0x1A($a1)
/* 0054 */ bnel   $t0, $zero, .L78
/* 0058 */ sw     $zero, 0x4($v0)
/* 005C */ lw     $t1, GOT_data($gp)
/* 0060 */ addiu  $t2, $zero, 0x4
/* 0064 */ sb     $t2, 0xC($v0)
/* 0068 */ addiu  $t1, $t1, %lo(data_0)
/* 006C */ jr     $ra
/* 0070 */ sw     $t1, 0x4($v0)
/* 0074 */ sw     $zero, 0x4($v0)
.L78:
/* 0078 */ sb     $zero, 0xC($v0)
/* 007C */ jr     $ra
/* 0080 */ nop

# export 1
glabel NWsfx_control
/* 0084 */ lui    $gp, 0x0
/* 0088 */ ori    $gp, $gp, 0x0
/* 008C */ nop
/* 0090 */ addiu  $sp, $sp, -0x38
/* 0094 */ sw     $ra, 0x2C($sp)
/* 0098 */ sw     $gp, 0x28($sp)
/* 009C */ sw     $a0, 0x38($sp)
/* 00A0 */ lw     $t6, 0x38($sp)
/* 00A4 */ lw     $v1, 0xB8($t6)
/* 00A8 */ lw     $t7, 0x4($v1)
/* 00AC */ beql   $t7, $zero, .L1DC
/* 00B0 */ lw     $ra, 0x2C($sp)
/* 00B4 */ lw     $t9, GOT_D_8008C950($gp)
/* 00B8 */ lh     $t8, 0xA($v1)
/* 00BC */ lbu    $t9, 0x0($t9)
/* 00C0 */ subu   $t0, $t8, $t9
/* 00C4 */ sh     $t0, 0xA($v1)
/* 00C8 */ lh     $t1, 0xA($v1)
/* 00CC */ bgezl  $t1, .L1DC
/* 00D0 */ lw     $ra, 0x2C($sp)
/* 00D4 */ lh     $a1, 0x8($v1)
/* 00D8 */ or     $a0, $zero, $zero
/* 00DC */ sh     $a1, 0xA($v1)
/* 00E0 */ lw     $t9, GOT_func_800155C4($gp)
/* 00E4 */ sw     $v1, 0x34($sp)
/* 00E8 */ jalr   $t9
/* 00EC */ nop
/* 00F0 */ lw     $v1, 0x34($sp)
/* 00F4 */ lw     $gp, 0x28($sp)
/* 00F8 */ addiu  $at, $zero, -0x1
/* 00FC */ lh     $t2, 0xA($v1)
/* 0100 */ lh     $a0, 0x0($v1)
/* 0104 */ addu   $t3, $t2, $v0
/* 0108 */ beq    $a0, $at, .L12C
/* 010C */ sh     $t3, 0xA($v1)
/* 0110 */ lw     $t9, GOT_func_800147EC($gp)
/* 0114 */ sw     $v1, 0x34($sp)
/* 0118 */ jalr   $t9
/* 011C */ nop
/* 0120 */ lw     $gp, 0x28($sp)
/* 0124 */ bnez   $v0, .L1D8
/* 0128 */ lw     $v1, 0x34($sp)
.L12C:
/* 012C */ lbu    $v0, 0xC($v1)
/* 0130 */ bnez   $v0, .L178
/* 0134 */ nop
/* 0138 */ lw     $t4, 0x4($v1)
/* 013C */ lw     $t5, GOT_D_8008C9A4($gp)
/* 0140 */ lw     $a0, 0x38($sp)
/* 0144 */ lhu    $a1, 0x0($t4)
/* 0148 */ lw     $t5, 0x0($t5)
/* 014C */ sw     $zero, 0x18($sp)
/* 0150 */ sw     $zero, 0x14($sp)
/* 0154 */ sw     $zero, 0x10($sp)
/* 0158 */ lw     $t6, 0x0($t5)
/* 015C */ addiu  $a2, $zero, 0x7F
/* 0160 */ or     $a3, $zero, $zero
/* 0164 */ lw     $t9, 0xC($t6)  # D_8008C9A4[2]
/* 0168 */ jalr   $t9
/* 016C */ nop
/* 0170 */ b      .L1D8
/* 0174 */ lw     $gp, 0x28($sp)
.L178:
/* 0178 */ lw     $t9, GOT_func_800155C4($gp)
/* 017C */ or     $a0, $zero, $zero
/* 0180 */ addiu  $a1, $v0, -0x1
/* 0184 */ jalr   $t9
/* 0188 */ sw     $v1, 0x34($sp)
/* 018C */ lw     $v1, 0x34($sp)
/* 0190 */ lw     $gp, 0x28($sp)
/* 0194 */ sll    $t8, $v0, 1
/* 0198 */ lw     $t7, 0x4($v1)
/* 019C */ lw     $t1, GOT_D_8008C9A4($gp)
/* 01A0 */ lw     $a0, 0x38($sp)
/* 01A4 */ addu   $t0, $t7, $t8
/* 01A8 */ lhu    $a1, 0x0($t0)
/* 01AC */ lw     $t1, 0x0($t1)
/* 01B0 */ sw     $zero, 0x18($sp)
/* 01B4 */ sw     $zero, 0x14($sp)
/* 01B8 */ sw     $zero, 0x10($sp)
/* 01BC */ lw     $t2, 0x0($t1)
/* 01C0 */ addiu  $a2, $zero, 0x7F
/* 01C4 */ or     $a3, $zero, $zero
/* 01C8 */ lw     $t9, 0xC($t2)  # D_8008C9A4[2]
/* 01CC */ jalr   $t9
/* 01D0 */ nop
/* 01D4 */ lw     $gp, 0x28($sp)
.L1D8:
/* 01D8 */ lw     $ra, 0x2C($sp)
.L1DC:
/* 01DC */ addiu  $sp, $sp, 0x38
/* 01E0 */ jr     $ra
/* 01E4 */ nop

# export 2
glabel NWsfx_update
/* 01E8 */ sw     $a0, 0x0($sp)
/* 01EC */ jr     $ra
/* 01F0 */ nop

# export 3
glabel NWsfx_print
/* 01F4 */ lui    $gp, 0x0
/* 01F8 */ ori    $gp, $gp, 0x0
/* 01FC */ nop
/* 0200 */ addiu  $sp, $sp, -0x28
/* 0204 */ sw     $ra, 0x24($sp)
/* 0208 */ sw     $gp, 0x20($sp)
/* 020C */ lb     $t6, 0x3F($sp)
/* 0210 */ lw     $t7, 0x38($sp)
/* 0214 */ lui    $at, 0x3F80
/* 0218 */ beql   $t6, $zero, .L23C
/* 021C */ lw     $ra, 0x24($sp)
/* 0220 */ lw     $t9, GOT_func_80035000($gp)
/* 0224 */ mtc1   $at, $f18
/* 0228 */ sw     $t7, 0x10($sp)
/* 022C */ jalr   $t9
/* 0230 */ swc1   $f18, 0x14($sp)
/* 0234 */ lw     $gp, 0x20($sp)
/* 0238 */ lw     $ra, 0x24($sp)
.L23C:
/* 023C */ addiu  $sp, $sp, 0x28
/* 0240 */ jr     $ra
/* 0244 */ nop

# export 4
glabel NWsfx_free
/* 0248 */ sw     $a0, 0x0($sp)
/* 024C */ sw     $a1, 0x4($sp)
/* 0250 */ jr     $ra
/* 0254 */ nop

# export 5
glabel NWsfx_getModelFlags
/* 0258 */ sw     $a0, 0x0($sp)
/* 025C */ or     $v0, $zero, $zero
/* 0260 */ jr     $ra
/* 0264 */ nop

# export 6
glabel NWsfx_getStateSize
/* 0268 */ sw     $a0, 0x0($sp)
/* 026C */ sw     $a1, 0x4($sp)
/* 0270 */ addiu  $v0, $zero, 0x10
/* 0274 */ jr     $ra
/* 0278 */ nop
/* 027C */ nop

dll_data
data_0:
    .word 0x01570158
    .word 0x015A015B
    .word 0x00000000
    .word 0x00000000
