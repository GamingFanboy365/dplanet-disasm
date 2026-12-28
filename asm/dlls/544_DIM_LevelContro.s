# DLL 544 (id 0x814F): DIM_LevelContro (objects: DIM_LevelContro)
# text 0x2F0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DIM_LevelContro_ctor
dll_dtor   DIM_LevelContro_dtor
dll_export DIM_LevelContro_setup  # 0
dll_export DIM_LevelContro_control  # 1
dll_export DIM_LevelContro_update  # 2
dll_export DIM_LevelContro_print  # 3
dll_export DIM_LevelContro_free  # 4
dll_export DIM_LevelContro_getModelFlags  # 5
dll_export DIM_LevelContro_getStateSize  # 6
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import func_80014670, 0x14
got_import func_800147EC, 0x18
got_import gDLL_gameplay, 0x1C
got_import gDLL_amsfx, 0x20
got_import func_80035000, 0x24
dll_gp_relocs
    .word DIM_LevelContro_setup
    .word DIM_LevelContro_control
    .word DIM_LevelContro_print
dll_data_relocs
dll_got_end

dll_text

glabel DIM_LevelContro_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIM_LevelContro_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIM_LevelContro_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x24($sp)
/* 003C */ sw     $a2, 0x28($sp)
/* 0040 */ lw     $t9, GOT_mathRnd($gp)
/* 0044 */ or     $a0, $zero, $zero
/* 0048 */ addiu  $a1, $zero, 0xB
/* 004C */ jalr   $t9
/* 0050 */ nop
/* 0054 */ lw     $v1, 0xB8($s0)
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ addiu  $a0, $zero, 0x46D
/* 0060 */ sb     $zero, 0x0($v1)
/* 0064 */ lw     $t9, GOT_func_80014670($gp)
/* 0068 */ andi   $a1, $v0, 0xFF
/* 006C */ jalr   $t9
/* 0070 */ nop
/* 0074 */ lw     $gp, 0x18($sp)
/* 0078 */ addiu  $a0, $zero, 0x42C
/* 007C */ lw     $t9, GOT_func_800147EC($gp)
/* 0080 */ jalr   $t9
/* 0084 */ nop
/* 0088 */ beqz   $v0, .LB8
/* 008C */ lw     $gp, 0x18($sp)
/* 0090 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 0094 */ lb     $a0, 0xAC($s0)
/* 0098 */ addiu  $a1, $zero, 0x2
/* 009C */ lw     $t6, 0x0($t6)
/* 00A0 */ lw     $t7, 0x0($t6)
/* 00A4 */ lw     $t9, 0x44($t7)  # gDLL_gameplay[16]
/* 00A8 */ jalr   $t9
/* 00AC */ nop
/* 00B0 */ b      .LDC
/* 00B4 */ lw     $gp, 0x18($sp)
.LB8:
/* 00B8 */ lw     $t8, GOT_gDLL_gameplay($gp)
/* 00BC */ lb     $a0, 0xAC($s0)
/* 00C0 */ addiu  $a1, $zero, 0x1
/* 00C4 */ lw     $t8, 0x0($t8)
/* 00C8 */ lw     $t0, 0x0($t8)
/* 00CC */ lw     $t9, 0x44($t0)  # gDLL_gameplay[16]
/* 00D0 */ jalr   $t9
/* 00D4 */ nop
/* 00D8 */ lw     $gp, 0x18($sp)
.LDC:
/* 00DC */ lhu    $t1, 0xB0($s0)
/* 00E0 */ ori    $t2, $t1, 0x6000
/* 00E4 */ sh     $t2, 0xB0($s0)
/* 00E8 */ lw     $ra, 0x1C($sp)
/* 00EC */ lw     $s0, 0x14($sp)
/* 00F0 */ jr     $ra
/* 00F4 */ addiu  $sp, $sp, 0x20

# export 1
glabel DIM_LevelContro_control
/* 00F8 */ lui    $gp, 0x0
/* 00FC */ ori    $gp, $gp, 0x0
/* 0100 */ nop
/* 0104 */ addiu  $sp, $sp, -0x40
/* 0108 */ sw     $ra, 0x2C($sp)
/* 010C */ sw     $gp, 0x28($sp)
/* 0110 */ sw     $a0, 0x40($sp)
/* 0114 */ lw     $t6, 0x40($sp)
/* 0118 */ lw     $t9, GOT_func_800147EC($gp)
/* 011C */ addiu  $a0, $zero, 0x3E3
/* 0120 */ lw     $t7, 0xB8($t6)
/* 0124 */ jalr   $t9
/* 0128 */ sw     $t7, 0x38($sp)
/* 012C */ lw     $gp, 0x28($sp)
/* 0130 */ sltiu  $t8, $v0, 0x1
/* 0134 */ sw     $t8, 0x34($sp)
/* 0138 */ lw     $t9, GOT_func_800147EC($gp)
/* 013C */ addiu  $a0, $zero, 0x3E2
/* 0140 */ jalr   $t9
/* 0144 */ nop
/* 0148 */ lw     $t0, 0x38($sp)
/* 014C */ lw     $t9, 0x34($sp)
/* 0150 */ lw     $gp, 0x28($sp)
/* 0154 */ lbu    $t1, 0x0($t0)
/* 0158 */ and    $v1, $v0, $t9
/* 015C */ andi   $t2, $v1, 0xFF
/* 0160 */ beq    $t1, $t2, .L18C
/* 0164 */ andi   $a1, $v1, 0xFF
/* 0168 */ lw     $t9, GOT_func_80014670($gp)
/* 016C */ addiu  $a0, $zero, 0x3E8
/* 0170 */ sb     $a1, 0x3F($sp)
/* 0174 */ jalr   $t9
/* 0178 */ nop
/* 017C */ lbu    $a1, 0x3F($sp)
/* 0180 */ lw     $t3, 0x38($sp)
/* 0184 */ lw     $gp, 0x28($sp)
/* 0188 */ sb     $a1, 0x0($t3)
.L18C:
/* 018C */ lw     $t9, GOT_func_800147EC($gp)
/* 0190 */ addiu  $a0, $zero, 0x8A4
/* 0194 */ jalr   $t9
/* 0198 */ nop
/* 019C */ andi   $t4, $v0, 0xFF
/* 01A0 */ bnez   $t4, .L240
/* 01A4 */ lw     $gp, 0x28($sp)
/* 01A8 */ lw     $t9, GOT_func_800147EC($gp)
/* 01AC */ addiu  $a0, $zero, 0x89D
/* 01B0 */ jalr   $t9
/* 01B4 */ nop
/* 01B8 */ beqz   $v0, .L240
/* 01BC */ lw     $gp, 0x28($sp)
/* 01C0 */ lw     $t9, GOT_func_800147EC($gp)
/* 01C4 */ addiu  $a0, $zero, 0x89E
/* 01C8 */ jalr   $t9
/* 01CC */ nop
/* 01D0 */ beqz   $v0, .L240
/* 01D4 */ lw     $gp, 0x28($sp)
/* 01D8 */ lw     $t9, GOT_func_800147EC($gp)
/* 01DC */ addiu  $a0, $zero, 0x89F
/* 01E0 */ jalr   $t9
/* 01E4 */ nop
/* 01E8 */ beqz   $v0, .L240
/* 01EC */ lw     $gp, 0x28($sp)
/* 01F0 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 01F4 */ sw     $zero, 0x10($sp)
/* 01F8 */ sw     $zero, 0x14($sp)
/* 01FC */ lw     $t5, 0x0($t5)
/* 0200 */ sw     $zero, 0x18($sp)
/* 0204 */ lw     $a0, 0x40($sp)
/* 0208 */ lw     $t6, 0x0($t5)
/* 020C */ addiu  $a1, $zero, 0x798
/* 0210 */ addiu  $a2, $zero, 0x7F
/* 0214 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 0218 */ or     $a3, $zero, $zero
/* 021C */ jalr   $t9
/* 0220 */ nop
/* 0224 */ lw     $gp, 0x28($sp)
/* 0228 */ addiu  $a0, $zero, 0x8A4
/* 022C */ addiu  $a1, $zero, 0x1
/* 0230 */ lw     $t9, GOT_func_80014670($gp)
/* 0234 */ jalr   $t9
/* 0238 */ nop
/* 023C */ lw     $gp, 0x28($sp)
.L240:
/* 0240 */ lw     $ra, 0x2C($sp)
/* 0244 */ addiu  $sp, $sp, 0x40
/* 0248 */ jr     $ra
/* 024C */ nop

# export 2
glabel DIM_LevelContro_update
/* 0250 */ sw     $a0, 0x0($sp)
/* 0254 */ jr     $ra
/* 0258 */ nop

# export 3
glabel DIM_LevelContro_print
/* 025C */ lui    $gp, 0x0
/* 0260 */ ori    $gp, $gp, 0x0
/* 0264 */ nop
/* 0268 */ addiu  $sp, $sp, -0x28
/* 026C */ sw     $ra, 0x24($sp)
/* 0270 */ sw     $gp, 0x20($sp)
/* 0274 */ lb     $t6, 0x3F($sp)
/* 0278 */ lw     $t7, 0x38($sp)
/* 027C */ lui    $at, 0x3F80
/* 0280 */ beql   $t6, $zero, .L2A4
/* 0284 */ lw     $ra, 0x24($sp)
/* 0288 */ lw     $t9, GOT_func_80035000($gp)
/* 028C */ mtc1   $at, $f18
/* 0290 */ sw     $t7, 0x10($sp)
/* 0294 */ jalr   $t9
/* 0298 */ swc1   $f18, 0x14($sp)
/* 029C */ lw     $gp, 0x20($sp)
/* 02A0 */ lw     $ra, 0x24($sp)
.L2A4:
/* 02A4 */ addiu  $sp, $sp, 0x28
/* 02A8 */ jr     $ra
/* 02AC */ nop

# export 4
glabel DIM_LevelContro_free
/* 02B0 */ sw     $a0, 0x0($sp)
/* 02B4 */ sw     $a1, 0x4($sp)
/* 02B8 */ jr     $ra
/* 02BC */ nop

# export 5
glabel DIM_LevelContro_getModelFlags
/* 02C0 */ sw     $a0, 0x0($sp)
/* 02C4 */ or     $v0, $zero, $zero
/* 02C8 */ jr     $ra
/* 02CC */ nop

# export 6
glabel DIM_LevelContro_getStateSize
/* 02D0 */ sw     $a0, 0x0($sp)
/* 02D4 */ sw     $a1, 0x4($sp)
/* 02D8 */ addiu  $v0, $zero, 0x1
/* 02DC */ jr     $ra
/* 02E0 */ nop
/* 02E4 */ nop
/* 02E8 */ nop
/* 02EC */ nop
