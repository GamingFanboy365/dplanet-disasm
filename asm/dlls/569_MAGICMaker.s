# DLL 569 (id 0x8168): MAGICMaker (objects: MAGICMaker)
# text 0x340, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   MAGICMaker_ctor
dll_dtor   MAGICMaker_dtor
dll_export MAGICMaker_setup  # 0
dll_export MAGICMaker_control  # 1
dll_export MAGICMaker_update  # 2
dll_export MAGICMaker_print  # 3
dll_export MAGICMaker_free  # 4
dll_export MAGICMaker_getModelFlags  # 5
dll_export MAGICMaker_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import func_80014670, 0x14
got_import func_80023914, 0x18
got_import func_800311E4, 0x1C
got_import func_800233F4, 0x20
got_import func_800155C4, 0x24
got_import func_800213EC, 0x28
got_import func_80035000, 0x2C
dll_gp_relocs
    .word MAGICMaker_control
    .word MAGICMaker_print
dll_data_relocs
dll_got_end

dll_text

glabel MAGICMaker_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel MAGICMaker_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel MAGICMaker_setup
/* 0018 */ sw     $a0, 0x0($sp)
/* 001C */ sw     $a1, 0x4($sp)
/* 0020 */ sw     $a2, 0x8($sp)
/* 0024 */ jr     $ra
/* 0028 */ nop

# export 1
glabel MAGICMaker_control
/* 002C */ lui    $gp, 0x0
/* 0030 */ ori    $gp, $gp, 0x0
/* 0034 */ nop
/* 0038 */ addiu  $sp, $sp, -0x58
/* 003C */ sw     $ra, 0x24($sp)
/* 0040 */ sw     $gp, 0x20($sp)
/* 0044 */ sw     $a0, 0x58($sp)
/* 0048 */ lw     $t9, GOT_func_800147EC($gp)
/* 004C */ addiu  $a0, $zero, 0x26B
/* 0050 */ jalr   $t9
/* 0054 */ nop
/* 0058 */ beqz   $v0, .L290
/* 005C */ lw     $gp, 0x20($sp)
/* 0060 */ lw     $t9, GOT_func_80014670($gp)
/* 0064 */ addiu  $a0, $zero, 0x26B
/* 0068 */ or     $a1, $zero, $zero
/* 006C */ jalr   $t9
/* 0070 */ nop
/* 0074 */ lw     $gp, 0x20($sp)
/* 0078 */ lw     $t9, GOT_func_80023914($gp)
/* 007C */ jalr   $t9
/* 0080 */ nop
/* 0084 */ lw     $t6, 0x68($v0)
/* 0088 */ lw     $gp, 0x20($sp)
/* 008C */ or     $a0, $v0, $zero
/* 0090 */ lw     $t7, 0x0($t6)
/* 0094 */ lw     $t9, 0x44($t7)
/* 0098 */ jalr   $t9
/* 009C */ nop
/* 00A0 */ slti   $at, $v0, 0xA
/* 00A4 */ beqz   $at, .L290
/* 00A8 */ lw     $gp, 0x20($sp)
/* 00AC */ lw     $t9, GOT_func_800311E4($gp)
/* 00B0 */ addiu  $a0, $zero, 0x5
/* 00B4 */ addiu  $a1, $sp, 0x44
/* 00B8 */ jalr   $t9
/* 00BC */ nop
/* 00C0 */ lw     $t8, 0x44($sp)
/* 00C4 */ lw     $gp, 0x20($sp)
/* 00C8 */ or     $a1, $zero, $zero
/* 00CC */ blez   $t8, .L18C
/* 00D0 */ or     $a2, $zero, $zero
/* 00D4 */ andi   $v1, $t8, 0x3
/* 00D8 */ beqz   $v1, .L118
/* 00DC */ or     $t0, $v1, $zero
/* 00E0 */ sll    $t1, $zero, 2
/* 00E4 */ addu   $a0, $v0, $t1
/* 00E8 */ addiu  $a3, $zero, 0x49
.LEC:
/* 00EC */ lw     $v1, 0x0($a0)
/* 00F0 */ addiu  $a2, $a2, 0x1
/* 00F4 */ lh     $t2, 0x46($v1)
/* 00F8 */ bne    $a3, $t2, .L104
/* 00FC */ nop
/* 0100 */ addiu  $a1, $a1, 0x1
.L104:
/* 0104 */ bne    $t0, $a2, .LEC
/* 0108 */ addiu  $a0, $a0, 0x4
/* 010C */ lw     $t3, 0x44($sp)
/* 0110 */ beql   $a2, $t3, .L190
/* 0114 */ slti   $at, $a1, 0x5
.L118:
/* 0118 */ lw     $t4, 0x44($sp)
/* 011C */ sll    $t6, $a2, 2
/* 0120 */ addu   $a0, $v0, $t6
/* 0124 */ sll    $t5, $t4, 2
/* 0128 */ addu   $t0, $t5, $v0
/* 012C */ addiu  $a3, $zero, 0x49
/* 0130 */ lw     $v1, 0x0($a0)
.L134:
/* 0134 */ lh     $t7, 0x46($v1)
/* 0138 */ bnel   $a3, $t7, .L148
/* 013C */ lw     $v1, 0x4($a0)
/* 0140 */ addiu  $a1, $a1, 0x1
/* 0144 */ lw     $v1, 0x4($a0)
.L148:
/* 0148 */ lh     $t9, 0x46($v1)
/* 014C */ bnel   $a3, $t9, .L15C
/* 0150 */ lw     $v1, 0x8($a0)
/* 0154 */ addiu  $a1, $a1, 0x1
/* 0158 */ lw     $v1, 0x8($a0)
.L15C:
/* 015C */ lh     $t8, 0x46($v1)
/* 0160 */ bnel   $a3, $t8, .L170
/* 0164 */ lw     $v1, 0xC($a0)
/* 0168 */ addiu  $a1, $a1, 0x1
/* 016C */ lw     $v1, 0xC($a0)
.L170:
/* 0170 */ addiu  $a0, $a0, 0x10
/* 0174 */ lh     $t1, 0x46($v1)
/* 0178 */ bne    $a3, $t1, .L184
/* 017C */ nop
/* 0180 */ addiu  $a1, $a1, 0x1
.L184:
/* 0184 */ bnel   $a0, $t0, .L134
/* 0188 */ lw     $v1, 0x0($a0)
.L18C:
/* 018C */ slti   $at, $a1, 0x5
.L190:
/* 0190 */ beql   $at, $zero, .L294
/* 0194 */ lw     $ra, 0x24($sp)
/* 0198 */ lw     $t9, GOT_func_800233F4($gp)
/* 019C */ addiu  $a0, $zero, 0x30
/* 01A0 */ addiu  $a1, $zero, 0x49
/* 01A4 */ jalr   $t9
/* 01A8 */ nop
/* 01AC */ lw     $gp, 0x20($sp)
/* 01B0 */ sw     $v0, 0x54($sp)
/* 01B4 */ addiu  $v1, $zero, -0x1
/* 01B8 */ addiu  $t2, $zero, 0x14
/* 01BC */ sb     $t2, 0x1A($v0)
/* 01C0 */ sh     $v1, 0x2C($v0)
/* 01C4 */ sh     $v1, 0x1C($v0)
/* 01C8 */ lw     $t9, GOT_func_800155C4($gp)
/* 01CC */ addiu  $a0, $zero, -0x12C
/* 01D0 */ addiu  $a1, $zero, 0x12C
/* 01D4 */ jalr   $t9
/* 01D8 */ nop
/* 01DC */ mtc1   $v0, $f4
/* 01E0 */ lw     $a2, 0x58($sp)
/* 01E4 */ lw     $v1, 0x54($sp)
/* 01E8 */ cvt.s.w $f6, $f4
/* 01EC */ lwc1   $f8, 0xC($a2)
/* 01F0 */ lw     $gp, 0x20($sp)
/* 01F4 */ addiu  $a0, $zero, -0x12C
/* 01F8 */ addiu  $a1, $zero, 0x12C
/* 01FC */ add.s  $f10, $f6, $f8
/* 0200 */ swc1   $f10, 0x8($v1)
/* 0204 */ lwc1   $f16, 0x10($a2)
/* 0208 */ swc1   $f16, 0xC($v1)
/* 020C */ lw     $t9, GOT_func_800155C4($gp)
/* 0210 */ jalr   $t9
/* 0214 */ nop
/* 0218 */ mtc1   $v0, $f18
/* 021C */ lw     $v1, 0x58($sp)
/* 0220 */ lw     $a0, 0x54($sp)
/* 0224 */ cvt.s.w $f4, $f18
/* 0228 */ lwc1   $f6, 0x14($v1)
/* 022C */ lw     $gp, 0x20($sp)
/* 0230 */ addiu  $t3, $zero, -0x1
/* 0234 */ sh     $t3, 0x24($a0)
/* 0238 */ addiu  $a1, $zero, 0x5
/* 023C */ add.s  $f8, $f4, $f6
/* 0240 */ addiu  $a3, $zero, -0x1
/* 0244 */ swc1   $f8, 0x10($a0)
/* 0248 */ lw     $t9, GOT_func_800213EC($gp)
/* 024C */ lw     $t4, 0x30($v1)
/* 0250 */ lb     $a2, 0xAC($v1)
/* 0254 */ jalr   $t9
/* 0258 */ sw     $t4, 0x10($sp)
/* 025C */ lw     $gp, 0x20($sp)
/* 0260 */ beqz   $v0, .L290
/* 0264 */ or     $a0, $v0, $zero
/* 0268 */ lw     $t5, 0x68($v0)
/* 026C */ mtc1   $zero, $f0
/* 0270 */ lui    $a2, 0xBF40
/* 0274 */ lw     $t6, 0x0($t5)
/* 0278 */ mfc1   $a1, $f0
/* 027C */ mfc1   $a3, $f0
/* 0280 */ lw     $t9, 0x2C($t6)
/* 0284 */ jalr   $t9
/* 0288 */ nop
/* 028C */ lw     $gp, 0x20($sp)
.L290:
/* 0290 */ lw     $ra, 0x24($sp)
.L294:
/* 0294 */ addiu  $sp, $sp, 0x58
/* 0298 */ jr     $ra
/* 029C */ nop

# export 2
glabel MAGICMaker_update
/* 02A0 */ sw     $a0, 0x0($sp)
/* 02A4 */ jr     $ra
/* 02A8 */ nop

# export 3
glabel MAGICMaker_print
/* 02AC */ lui    $gp, 0x0
/* 02B0 */ ori    $gp, $gp, 0x0
/* 02B4 */ nop
/* 02B8 */ addiu  $sp, $sp, -0x28
/* 02BC */ sw     $ra, 0x24($sp)
/* 02C0 */ sw     $gp, 0x20($sp)
/* 02C4 */ lb     $t6, 0x3F($sp)
/* 02C8 */ lw     $t7, 0x38($sp)
/* 02CC */ lui    $at, 0x3F80
/* 02D0 */ beql   $t6, $zero, .L2F4
/* 02D4 */ lw     $ra, 0x24($sp)
/* 02D8 */ lw     $t9, GOT_func_80035000($gp)
/* 02DC */ mtc1   $at, $f18
/* 02E0 */ sw     $t7, 0x10($sp)
/* 02E4 */ jalr   $t9
/* 02E8 */ swc1   $f18, 0x14($sp)
/* 02EC */ lw     $gp, 0x20($sp)
/* 02F0 */ lw     $ra, 0x24($sp)
.L2F4:
/* 02F4 */ addiu  $sp, $sp, 0x28
/* 02F8 */ jr     $ra
/* 02FC */ nop

# export 4
glabel MAGICMaker_free
/* 0300 */ sw     $a0, 0x0($sp)
/* 0304 */ sw     $a1, 0x4($sp)
/* 0308 */ jr     $ra
/* 030C */ nop

# export 5
glabel MAGICMaker_getModelFlags
/* 0310 */ sw     $a0, 0x0($sp)
/* 0314 */ or     $v0, $zero, $zero
/* 0318 */ jr     $ra
/* 031C */ nop

# export 6
glabel MAGICMaker_getStateSize
/* 0320 */ sw     $a0, 0x0($sp)
/* 0324 */ sw     $a1, 0x4($sp)
/* 0328 */ or     $v0, $zero, $zero
/* 032C */ jr     $ra
/* 0330 */ nop
/* 0334 */ nop
/* 0338 */ nop
/* 033C */ nop
