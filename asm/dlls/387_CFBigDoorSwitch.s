# DLL 387 (id 0x80B2): CFBigDoorSwitch (objects: CFBigDoorSwitch)
# text 0x2F0, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CFBigDoorSwitch_ctor
dll_dtor   CFBigDoorSwitch_dtor
dll_export CFBigDoorSwitch_setup  # 0
dll_export CFBigDoorSwitch_control  # 1
dll_export CFBigDoorSwitch_update  # 2
dll_export CFBigDoorSwitch_print  # 3
dll_export CFBigDoorSwitch_free  # 4
dll_export CFBigDoorSwitch_getModelFlags  # 5
dll_export CFBigDoorSwitch_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import func_80025F40, 0x14
got_import gDLL_animseq, 0x18
got_import func_80014670, 0x1C
got_import func_80035000, 0x20
dll_gp_relocs
    .word CFBigDoorSwitch_setup
    .word CFBigDoorSwitch_control
    .word CFBigDoorSwitch_print
dll_data_relocs
dll_got_end

dll_text

glabel CFBigDoorSwitch_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFBigDoorSwitch_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFBigDoorSwitch_setup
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
/* 0040 */ lw     $v0, 0x54($a2)
/* 0044 */ sll    $t7, $t6, 8
/* 0048 */ beqz   $v0, .L5C
/* 004C */ sh     $t7, 0x0($a2)
/* 0050 */ lh     $t8, 0x58($v0)
/* 0054 */ ori    $t9, $t8, 0x1
/* 0058 */ sh     $t9, 0x58($v0)
.L5C:
/* 005C */ lw     $t0, 0xB8($a2)
/* 0060 */ lw     $t9, GOT_func_800147EC($gp)
/* 0064 */ sw     $t0, 0x24($sp)
/* 0068 */ lh     $a0, 0x1E($a1)
/* 006C */ jalr   $t9
/* 0070 */ sw     $a1, 0x2C($sp)
/* 0074 */ lw     $t1, 0x24($sp)
/* 0078 */ lw     $gp, 0x18($sp)
/* 007C */ lw     $a1, 0x2C($sp)
/* 0080 */ sb     $v0, 0x2($t1)
/* 0084 */ lw     $t9, GOT_func_800147EC($gp)
/* 0088 */ lh     $a0, 0x20($a1)
/* 008C */ jalr   $t9
/* 0090 */ nop
/* 0094 */ lw     $v1, 0x24($sp)
/* 0098 */ lw     $gp, 0x18($sp)
/* 009C */ addiu  $t2, $zero, 0x1
/* 00A0 */ sb     $v0, 0x0($v1)
/* 00A4 */ sb     $t2, 0x1($v1)
/* 00A8 */ lw     $ra, 0x1C($sp)
/* 00AC */ addiu  $sp, $sp, 0x28
/* 00B0 */ jr     $ra
/* 00B4 */ nop

# export 1
glabel CFBigDoorSwitch_control
/* 00B8 */ lui    $gp, 0x0
/* 00BC */ ori    $gp, $gp, 0x0
/* 00C0 */ nop
/* 00C4 */ addiu  $sp, $sp, -0x38
/* 00C8 */ sw     $s1, 0x18($sp)
/* 00CC */ or     $s1, $a0, $zero
/* 00D0 */ sw     $ra, 0x24($sp)
/* 00D4 */ sw     $gp, 0x20($sp)
/* 00D8 */ sw     $s2, 0x1C($sp)
/* 00DC */ sw     $s0, 0x14($sp)
/* 00E0 */ lw     $t9, GOT_func_80025F40($gp)
/* 00E4 */ lw     $s0, 0xB8($s1)
/* 00E8 */ lw     $s2, 0x4C($s1)
/* 00EC */ or     $a0, $s1, $zero
/* 00F0 */ addiu  $a1, $sp, 0x28
/* 00F4 */ or     $a2, $zero, $zero
/* 00F8 */ jalr   $t9
/* 00FC */ or     $a3, $zero, $zero
/* 0100 */ lbu    $t6, 0xAF($s1)
/* 0104 */ lw     $gp, 0x20($sp)
/* 0108 */ andi   $t7, $t6, 0x1
/* 010C */ beql   $t7, $zero, .L194
/* 0110 */ lbu    $t5, 0x1($s0)
/* 0114 */ lw     $t9, GOT_func_800147EC($gp)
/* 0118 */ lh     $a0, 0x1E($s2)
/* 011C */ jalr   $t9
/* 0120 */ nop
/* 0124 */ beqz   $v0, .L1F8
/* 0128 */ lw     $gp, 0x20($sp)
/* 012C */ lw     $t9, GOT_gDLL_animseq($gp)
/* 0130 */ lbu    $a0, 0x0($s0)
/* 0134 */ or     $a1, $s1, $zero
/* 0138 */ lw     $t9, 0x0($t9)
/* 013C */ xori   $t8, $a0, 0x1
/* 0140 */ or     $a0, $t8, $zero
/* 0144 */ lw     $t0, 0x0($t9)
/* 0148 */ addiu  $a2, $zero, -0x1
/* 014C */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lbu    $t1, 0x0($s0)
/* 015C */ lw     $gp, 0x20($sp)
/* 0160 */ xori   $t2, $t1, 0x1
/* 0164 */ sb     $t2, 0x0($s0)
/* 0168 */ lw     $t9, GOT_func_80014670($gp)
/* 016C */ lh     $a0, 0x20($s2)
/* 0170 */ andi   $a1, $t2, 0xFF
/* 0174 */ jalr   $t9
/* 0178 */ nop
/* 017C */ lbu    $t3, 0x1($s0)
/* 0180 */ lw     $gp, 0x20($sp)
/* 0184 */ andi   $t4, $t3, 0xFFFE
/* 0188 */ b      .L1F8
/* 018C */ sb     $t4, 0x1($s0)
/* 0190 */ lbu    $t5, 0x1($s0)
.L194:
/* 0194 */ andi   $t6, $t5, 0x1
/* 0198 */ beqz   $t6, .L1F8
/* 019C */ nop
/* 01A0 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 01A4 */ or     $a0, $s1, $zero
/* 01A8 */ lh     $a1, 0x1A($s2)
/* 01AC */ lw     $t7, 0x0($t7)
/* 01B0 */ lw     $t8, 0x0($t7)
/* 01B4 */ lw     $t9, 0x54($t8)  # gDLL_animseq[20]
/* 01B8 */ jalr   $t9
/* 01BC */ nop
/* 01C0 */ lw     $gp, 0x20($sp)
/* 01C4 */ lbu    $a0, 0x0($s0)
/* 01C8 */ or     $a1, $s1, $zero
/* 01CC */ lw     $t0, GOT_gDLL_animseq($gp)
/* 01D0 */ addiu  $a2, $zero, -0x1
/* 01D4 */ lw     $t0, 0x0($t0)
/* 01D8 */ lw     $t1, 0x0($t0)
/* 01DC */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 01E0 */ jalr   $t9
/* 01E4 */ nop
/* 01E8 */ lbu    $t2, 0x1($s0)
/* 01EC */ lw     $gp, 0x20($sp)
/* 01F0 */ andi   $t3, $t2, 0xFFFE
/* 01F4 */ sb     $t3, 0x1($s0)
.L1F8:
/* 01F8 */ lw     $t9, GOT_func_800147EC($gp)
/* 01FC */ lh     $a0, 0x20($s2)
/* 0200 */ jalr   $t9
/* 0204 */ nop
/* 0208 */ lbu    $t4, 0x0($s0)
/* 020C */ lw     $gp, 0x20($sp)
/* 0210 */ beql   $v0, $t4, .L240
/* 0214 */ lw     $ra, 0x24($sp)
/* 0218 */ lw     $t9, GOT_func_800147EC($gp)
/* 021C */ lh     $a0, 0x20($s2)
/* 0220 */ jalr   $t9
/* 0224 */ nop
/* 0228 */ lbu    $t5, 0x1($s0)
/* 022C */ lw     $gp, 0x20($sp)
/* 0230 */ sb     $v0, 0x0($s0)
/* 0234 */ ori    $t6, $t5, 0x1
/* 0238 */ sb     $t6, 0x1($s0)
/* 023C */ lw     $ra, 0x24($sp)
.L240:
/* 0240 */ lw     $s0, 0x14($sp)
/* 0244 */ lw     $s1, 0x18($sp)
/* 0248 */ lw     $s2, 0x1C($sp)
/* 024C */ jr     $ra
/* 0250 */ addiu  $sp, $sp, 0x38

# export 2
glabel CFBigDoorSwitch_update
/* 0254 */ sw     $a0, 0x0($sp)
/* 0258 */ jr     $ra
/* 025C */ nop

# export 3
glabel CFBigDoorSwitch_print
/* 0260 */ lui    $gp, 0x0
/* 0264 */ ori    $gp, $gp, 0x0
/* 0268 */ nop
/* 026C */ addiu  $sp, $sp, -0x28
/* 0270 */ sw     $ra, 0x24($sp)
/* 0274 */ sw     $gp, 0x20($sp)
/* 0278 */ lb     $t6, 0x3F($sp)
/* 027C */ lw     $t7, 0x38($sp)
/* 0280 */ lui    $at, 0x3F80
/* 0284 */ beql   $t6, $zero, .L2A8
/* 0288 */ lw     $ra, 0x24($sp)
/* 028C */ lw     $t9, GOT_func_80035000($gp)
/* 0290 */ mtc1   $at, $f18
/* 0294 */ sw     $t7, 0x10($sp)
/* 0298 */ jalr   $t9
/* 029C */ swc1   $f18, 0x14($sp)
/* 02A0 */ lw     $gp, 0x20($sp)
/* 02A4 */ lw     $ra, 0x24($sp)
.L2A8:
/* 02A8 */ addiu  $sp, $sp, 0x28
/* 02AC */ jr     $ra
/* 02B0 */ nop

# export 4
glabel CFBigDoorSwitch_free
/* 02B4 */ sw     $a0, 0x0($sp)
/* 02B8 */ sw     $a1, 0x4($sp)
/* 02BC */ jr     $ra
/* 02C0 */ nop

# export 5
glabel CFBigDoorSwitch_getModelFlags
/* 02C4 */ sw     $a0, 0x0($sp)
/* 02C8 */ or     $v0, $zero, $zero
/* 02CC */ jr     $ra
/* 02D0 */ nop

# export 6
glabel CFBigDoorSwitch_getStateSize
/* 02D4 */ sw     $a0, 0x0($sp)
/* 02D8 */ sw     $a1, 0x4($sp)
/* 02DC */ addiu  $v0, $zero, 0x3
/* 02E0 */ jr     $ra
/* 02E4 */ nop
/* 02E8 */ nop
/* 02EC */ nop

dll_rodata
ro_0:
    .asciz " Preempt %i "
    .balign 4
