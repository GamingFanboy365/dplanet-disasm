# DLL 542 (id 0x814D): DIMWoodDoor (objects: DIMWoodDoor, DIMWoodDoor2)
# text 0x300, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DIMWoodDoor_ctor
dll_dtor   DIMWoodDoor_dtor
dll_export DIMWoodDoor_setup  # 0
dll_export DIMWoodDoor_control  # 1
dll_export DIMWoodDoor_update  # 2
dll_export DIMWoodDoor_print  # 3
dll_export DIMWoodDoor_free  # 4
dll_export DIMWoodDoor_getModelFlags  # 5
dll_export DIMWoodDoor_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import D_8008C950, 0x14
got_import func_80014670, 0x18
got_import gDLL_amsfx, 0x1C
got_import func_80023A18, 0x20
got_import func_80035000, 0x24
dll_gp_relocs
    .word DIMWoodDoor_setup
    .word DIMWoodDoor_control
    .word DIMWoodDoor_print
dll_data_relocs
dll_got_end

dll_text

glabel DIMWoodDoor_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIMWoodDoor_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIMWoodDoor_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ lb     $t6, 0x18($a1)
/* 0040 */ lhu    $t8, 0xB0($a2)
/* 0044 */ lw     $v1, 0xB8($a2)
/* 0048 */ sll    $t7, $t6, 8
/* 004C */ ori    $t9, $t8, 0x6000
/* 0050 */ sh     $t7, 0x0($a2)
/* 0054 */ sh     $t9, 0xB0($a2)
/* 0058 */ addiu  $t0, $zero, 0x3
/* 005C */ sb     $t0, 0x0($v1)
/* 0060 */ lw     $t9, GOT_func_800147EC($gp)
/* 0064 */ lh     $a0, 0x1E($a1)
/* 0068 */ sw     $a2, 0x28($sp)
/* 006C */ jalr   $t9
/* 0070 */ sw     $v1, 0x24($sp)
/* 0074 */ lw     $gp, 0x18($sp)
/* 0078 */ lw     $v1, 0x24($sp)
/* 007C */ beqz   $v0, .L9C
/* 0080 */ lw     $a2, 0x28($sp)
/* 0084 */ sb     $zero, 0x0($v1)
/* 0088 */ lw     $v0, 0x54($a2)
/* 008C */ lh     $t1, 0x58($v0)
/* 0090 */ andi   $t2, $t1, 0xFFFE
/* 0094 */ sh     $t2, 0x58($v0)
/* 0098 */ sb     $zero, 0x36($a2)
.L9C:
/* 009C */ lw     $ra, 0x1C($sp)
/* 00A0 */ addiu  $sp, $sp, 0x28
/* 00A4 */ jr     $ra
/* 00A8 */ nop

# export 1
glabel DIMWoodDoor_control
/* 00AC */ lui    $gp, 0x0
/* 00B0 */ ori    $gp, $gp, 0x0
/* 00B4 */ nop
/* 00B8 */ addiu  $sp, $sp, -0x40
/* 00BC */ sw     $s0, 0x24($sp)
/* 00C0 */ or     $s0, $a0, $zero
/* 00C4 */ sw     $ra, 0x2C($sp)
/* 00C8 */ sw     $gp, 0x28($sp)
/* 00CC */ lw     $t1, 0xB8($s0)
/* 00D0 */ lw     $t4, 0x4C($s0)
/* 00D4 */ lb     $t3, 0x0($t1)
/* 00D8 */ bgtzl  $t3, .L11C
/* 00DC */ lw     $v0, 0x58($s0)
/* 00E0 */ lw     $t7, GOT_D_8008C950($gp)
/* 00E4 */ lbu    $t6, 0x36($s0)
/* 00E8 */ lbu    $t7, 0x0($t7)
/* 00EC */ sll    $t8, $t7, 4
/* 00F0 */ subu   $v1, $t6, $t8
/* 00F4 */ bgezl  $v1, .L104
/* 00F8 */ lw     $v0, 0x54($s0)
/* 00FC */ or     $v1, $zero, $zero
/* 0100 */ lw     $v0, 0x54($s0)
.L104:
/* 0104 */ lh     $t9, 0x58($v0)
/* 0108 */ andi   $t5, $t9, 0xFFFE
/* 010C */ sh     $t5, 0x58($v0)
/* 0110 */ b      .L254
/* 0114 */ sb     $v1, 0x36($s0)
/* 0118 */ lw     $v0, 0x58($s0)
.L11C:
/* 011C */ or     $t2, $zero, $zero
/* 0120 */ or     $v1, $zero, $zero
/* 0124 */ lb     $a2, 0x10F($v0)
/* 0128 */ addiu  $t0, $zero, 0x1D6
/* 012C */ addiu  $a3, $zero, 0x18F
/* 0130 */ blez   $a2, .L168
/* 0134 */ or     $a0, $v0, $zero
.L138:
/* 0138 */ lw     $v0, 0x100($a0)
/* 013C */ addiu  $v1, $v1, 0x1
/* 0140 */ slt    $at, $v1, $a2
/* 0144 */ lh     $a1, 0x46($v0)
/* 0148 */ beq    $a3, $a1, .L158
/* 014C */ nop
/* 0150 */ bne    $t0, $a1, .L160
/* 0154 */ nop
.L158:
/* 0158 */ b      .L168
/* 015C */ addiu  $t2, $zero, 0x1
.L160:
/* 0160 */ bnez   $at, .L138
/* 0164 */ addiu  $a0, $a0, 0x4
.L168:
/* 0168 */ beqz   $t2, .L254
/* 016C */ addiu  $t7, $t3, -0x1
/* 0170 */ sb     $t7, 0x0($t1)
/* 0174 */ lb     $t6, 0x0($t1)
/* 0178 */ bgtz   $t6, .L1D8
/* 017C */ nop
/* 0180 */ lw     $t9, GOT_func_80014670($gp)
/* 0184 */ lh     $a0, 0x1E($t4)
/* 0188 */ sw     $t1, 0x34($sp)
/* 018C */ jalr   $t9
/* 0190 */ addiu  $a1, $zero, 0x1
/* 0194 */ lw     $gp, 0x28($sp)
/* 0198 */ sw     $zero, 0x10($sp)
/* 019C */ sw     $zero, 0x14($sp)
/* 01A0 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 01A4 */ sw     $zero, 0x18($sp)
/* 01A8 */ or     $a0, $s0, $zero
/* 01AC */ lw     $t8, 0x0($t8)
/* 01B0 */ addiu  $a1, $zero, 0x388
/* 01B4 */ addiu  $a2, $zero, 0x7F
/* 01B8 */ lw     $t9, 0x0($t8)
/* 01BC */ or     $a3, $zero, $zero
/* 01C0 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 01C4 */ jalr   $t9
/* 01C8 */ nop
/* 01CC */ lw     $gp, 0x28($sp)
/* 01D0 */ b      .L218
/* 01D4 */ lw     $t1, 0x34($sp)
.L1D8:
/* 01D8 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 01DC */ sw     $zero, 0x10($sp)
/* 01E0 */ sw     $zero, 0x14($sp)
/* 01E4 */ lw     $t5, 0x0($t5)
/* 01E8 */ sw     $zero, 0x18($sp)
/* 01EC */ sw     $t1, 0x34($sp)
/* 01F0 */ lw     $t7, 0x0($t5)
/* 01F4 */ or     $a0, $s0, $zero
/* 01F8 */ addiu  $a1, $zero, 0x387
/* 01FC */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0200 */ addiu  $a2, $zero, 0x7F
/* 0204 */ or     $a3, $zero, $zero
/* 0208 */ jalr   $t9
/* 020C */ nop
/* 0210 */ lw     $gp, 0x28($sp)
/* 0214 */ lw     $t1, 0x34($sp)
.L218:
/* 0218 */ lb     $t6, 0x0($t1)
/* 021C */ addiu  $t8, $zero, 0x3
/* 0220 */ subu   $a1, $t8, $t6
/* 0224 */ slti   $at, $a1, 0x3
/* 0228 */ bnel   $at, $zero, .L238
/* 022C */ lb     $t5, 0xAD($s0)
/* 0230 */ addiu  $a1, $zero, 0x2
/* 0234 */ lb     $t5, 0xAD($s0)
.L238:
/* 0238 */ beql   $a1, $t5, .L258
/* 023C */ lw     $ra, 0x2C($sp)
/* 0240 */ lw     $t9, GOT_func_80023A18($gp)
/* 0244 */ or     $a0, $s0, $zero
/* 0248 */ jalr   $t9
/* 024C */ nop
/* 0250 */ lw     $gp, 0x28($sp)
.L254:
/* 0254 */ lw     $ra, 0x2C($sp)
.L258:
/* 0258 */ lw     $s0, 0x24($sp)
/* 025C */ addiu  $sp, $sp, 0x40
/* 0260 */ jr     $ra
/* 0264 */ nop

# export 2
glabel DIMWoodDoor_update
/* 0268 */ sw     $a0, 0x0($sp)
/* 026C */ jr     $ra
/* 0270 */ nop

# export 3
glabel DIMWoodDoor_print
/* 0274 */ lui    $gp, 0x0
/* 0278 */ ori    $gp, $gp, 0x0
/* 027C */ nop
/* 0280 */ addiu  $sp, $sp, -0x28
/* 0284 */ sw     $ra, 0x24($sp)
/* 0288 */ sw     $gp, 0x20($sp)
/* 028C */ lb     $t6, 0x3F($sp)
/* 0290 */ lw     $t7, 0x38($sp)
/* 0294 */ lui    $at, 0x3F80
/* 0298 */ beql   $t6, $zero, .L2BC
/* 029C */ lw     $ra, 0x24($sp)
/* 02A0 */ lw     $t9, GOT_func_80035000($gp)
/* 02A4 */ mtc1   $at, $f18
/* 02A8 */ sw     $t7, 0x10($sp)
/* 02AC */ jalr   $t9
/* 02B0 */ swc1   $f18, 0x14($sp)
/* 02B4 */ lw     $gp, 0x20($sp)
/* 02B8 */ lw     $ra, 0x24($sp)
.L2BC:
/* 02BC */ addiu  $sp, $sp, 0x28
/* 02C0 */ jr     $ra
/* 02C4 */ nop

# export 4
glabel DIMWoodDoor_free
/* 02C8 */ sw     $a0, 0x0($sp)
/* 02CC */ sw     $a1, 0x4($sp)
/* 02D0 */ jr     $ra
/* 02D4 */ nop

# export 5
glabel DIMWoodDoor_getModelFlags
/* 02D8 */ sw     $a0, 0x0($sp)
/* 02DC */ or     $v0, $zero, $zero
/* 02E0 */ jr     $ra
/* 02E4 */ nop

# export 6
glabel DIMWoodDoor_getStateSize
/* 02E8 */ sw     $a0, 0x0($sp)
/* 02EC */ sw     $a1, 0x4($sp)
/* 02F0 */ addiu  $v0, $zero, 0x1
/* 02F4 */ jr     $ra
/* 02F8 */ nop
/* 02FC */ nop
