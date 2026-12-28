# DLL 460 (id 0x80FB): CClevcontrol (objects: CClevcontrol)
# text 0x2D0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CClevcontrol_ctor
dll_dtor   CClevcontrol_dtor
dll_export CClevcontrol_setup  # 0
dll_export CClevcontrol_control  # 1
dll_export CClevcontrol_update  # 2
dll_export CClevcontrol_print  # 3
dll_export CClevcontrol_free  # 4
dll_export CClevcontrol_getModelFlags  # 5
dll_export CClevcontrol_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import func_80014670, 0x14
got_import gDLL_gameplay, 0x18
dll_gp_relocs
    .word CClevcontrol_setup
    .word CClevcontrol_control
dll_data_relocs
dll_got_end

dll_text

glabel CClevcontrol_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CClevcontrol_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CClevcontrol_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x2C($sp)
/* 003C */ sw     $a2, 0x30($sp)
/* 0040 */ lw     $t9, GOT_func_800147EC($gp)
/* 0044 */ lw     $t6, 0xB8($s0)
/* 0048 */ addiu  $a0, $zero, 0x2C5
/* 004C */ jalr   $t9
/* 0050 */ sw     $t6, 0x24($sp)
/* 0054 */ bnez   $v0, .L78
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ lw     $t9, GOT_func_80014670($gp)
/* 0060 */ addiu  $a0, $zero, 0x46E
/* 0064 */ addiu  $a1, $zero, 0x2
/* 0068 */ jalr   $t9
/* 006C */ nop
/* 0070 */ b      .L84
/* 0074 */ lw     $gp, 0x18($sp)
.L78:
/* 0078 */ lw     $t8, 0x24($sp)
/* 007C */ addiu  $t7, $zero, 0x1
/* 0080 */ sb     $t7, 0x0($t8)
.L84:
/* 0084 */ lw     $t9, GOT_func_800147EC($gp)
/* 0088 */ addiu  $a0, $zero, 0x393
/* 008C */ jalr   $t9
/* 0090 */ nop
/* 0094 */ beqz   $v0, .L104
/* 0098 */ lw     $gp, 0x18($sp)
/* 009C */ lw     $t9, GOT_func_800147EC($gp)
/* 00A0 */ addiu  $a0, $zero, 0x615
/* 00A4 */ jalr   $t9
/* 00A8 */ nop
/* 00AC */ bnez   $v0, .L104
/* 00B0 */ lw     $gp, 0x18($sp)
/* 00B4 */ lw     $t9, GOT_gDLL_gameplay($gp)
/* 00B8 */ lb     $a0, 0xAC($s0)
/* 00BC */ addiu  $a1, $zero, 0x5
/* 00C0 */ lw     $t9, 0x0($t9)
/* 00C4 */ addiu  $a2, $zero, 0x1
/* 00C8 */ lw     $t0, 0x0($t9)
/* 00CC */ lw     $t9, 0x50($t0)  # gDLL_gameplay[19]
/* 00D0 */ jalr   $t9
/* 00D4 */ nop
/* 00D8 */ lw     $gp, 0x18($sp)
/* 00DC */ lb     $a0, 0xAC($s0)
/* 00E0 */ addiu  $a1, $zero, 0xE
/* 00E4 */ lw     $t1, GOT_gDLL_gameplay($gp)
/* 00E8 */ addiu  $a2, $zero, 0x1
/* 00EC */ lw     $t1, 0x0($t1)
/* 00F0 */ lw     $t2, 0x0($t1)
/* 00F4 */ lw     $t9, 0x50($t2)  # gDLL_gameplay[19]
/* 00F8 */ jalr   $t9
/* 00FC */ nop
/* 0100 */ lw     $gp, 0x18($sp)
.L104:
/* 0104 */ lhu    $t3, 0xB0($s0)
/* 0108 */ ori    $t4, $t3, 0x2000
/* 010C */ sh     $t4, 0xB0($s0)
/* 0110 */ lw     $ra, 0x1C($sp)
/* 0114 */ lw     $s0, 0x14($sp)
/* 0118 */ jr     $ra
/* 011C */ addiu  $sp, $sp, 0x28

# export 1
glabel CClevcontrol_control
/* 0120 */ lui    $gp, 0x0
/* 0124 */ ori    $gp, $gp, 0x0
/* 0128 */ nop
/* 012C */ addiu  $sp, $sp, -0x28
/* 0130 */ sw     $s0, 0x18($sp)
/* 0134 */ or     $s0, $a0, $zero
/* 0138 */ sw     $ra, 0x24($sp)
/* 013C */ sw     $gp, 0x20($sp)
/* 0140 */ sw     $s1, 0x1C($sp)
/* 0144 */ lw     $s1, 0xB8($s0)
/* 0148 */ lbu    $t6, 0x0($s1)
/* 014C */ bnel   $t6, $zero, .L260
/* 0150 */ lw     $ra, 0x24($sp)
/* 0154 */ lbu    $t7, 0x1($s1)
/* 0158 */ beqz   $t7, .L204
/* 015C */ nop
/* 0160 */ lw     $t9, GOT_func_800147EC($gp)
/* 0164 */ addiu  $a0, $zero, 0x2C5
/* 0168 */ jalr   $t9
/* 016C */ nop
/* 0170 */ beqz   $v0, .L1AC
/* 0174 */ lw     $gp, 0x20($sp)
/* 0178 */ lw     $t8, GOT_gDLL_gameplay($gp)
/* 017C */ lb     $a0, 0xAC($s0)
/* 0180 */ addiu  $a1, $zero, 0xD
/* 0184 */ lw     $t8, 0x0($t8)
/* 0188 */ or     $a2, $zero, $zero
/* 018C */ lw     $t9, 0x0($t8)
/* 0190 */ lw     $t9, 0x50($t9)  # gDLL_gameplay[19]
/* 0194 */ jalr   $t9
/* 0198 */ nop
/* 019C */ lw     $gp, 0x20($sp)
/* 01A0 */ addiu  $t0, $zero, 0x1
/* 01A4 */ b      .L25C
/* 01A8 */ sb     $t0, 0x0($s1)
.L1AC:
/* 01AC */ lw     $t1, GOT_gDLL_gameplay($gp)
/* 01B0 */ lb     $a0, 0xAC($s0)
/* 01B4 */ addiu  $a1, $zero, 0x4
/* 01B8 */ lw     $t1, 0x0($t1)
/* 01BC */ lw     $t2, 0x0($t1)
/* 01C0 */ lw     $t9, 0x4C($t2)  # gDLL_gameplay[18]
/* 01C4 */ jalr   $t9
/* 01C8 */ nop
/* 01CC */ bnez   $v0, .L25C
/* 01D0 */ lw     $gp, 0x20($sp)
/* 01D4 */ lw     $t3, GOT_gDLL_gameplay($gp)
/* 01D8 */ lb     $a0, 0xAC($s0)
/* 01DC */ addiu  $a1, $zero, 0xD
/* 01E0 */ lw     $t3, 0x0($t3)
/* 01E4 */ or     $a2, $zero, $zero
/* 01E8 */ lw     $t4, 0x0($t3)
/* 01EC */ lw     $t9, 0x50($t4)  # gDLL_gameplay[19]
/* 01F0 */ jalr   $t9
/* 01F4 */ nop
/* 01F8 */ lw     $gp, 0x20($sp)
/* 01FC */ b      .L25C
/* 0200 */ sb     $zero, 0x1($s1)
.L204:
/* 0204 */ lw     $t5, GOT_gDLL_gameplay($gp)
/* 0208 */ lb     $a0, 0xAC($s0)
/* 020C */ addiu  $a1, $zero, 0x4
/* 0210 */ lw     $t5, 0x0($t5)
/* 0214 */ lw     $t6, 0x0($t5)
/* 0218 */ lw     $t9, 0x4C($t6)  # gDLL_gameplay[18]
/* 021C */ jalr   $t9
/* 0220 */ nop
/* 0224 */ beqz   $v0, .L25C
/* 0228 */ lw     $gp, 0x20($sp)
/* 022C */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 0230 */ lb     $a0, 0xAC($s0)
/* 0234 */ addiu  $a1, $zero, 0xD
/* 0238 */ lw     $t7, 0x0($t7)
/* 023C */ addiu  $a2, $zero, 0x1
/* 0240 */ lw     $t8, 0x0($t7)
/* 0244 */ lw     $t9, 0x50($t8)  # gDLL_gameplay[19]
/* 0248 */ jalr   $t9
/* 024C */ nop
/* 0250 */ lw     $gp, 0x20($sp)
/* 0254 */ addiu  $t0, $zero, 0x1
/* 0258 */ sb     $t0, 0x1($s1)
.L25C:
/* 025C */ lw     $ra, 0x24($sp)
.L260:
/* 0260 */ lw     $s0, 0x18($sp)
/* 0264 */ lw     $s1, 0x1C($sp)
/* 0268 */ jr     $ra
/* 026C */ addiu  $sp, $sp, 0x28

# export 2
glabel CClevcontrol_update
/* 0270 */ sw     $a0, 0x0($sp)
/* 0274 */ jr     $ra
/* 0278 */ nop

# export 3
glabel CClevcontrol_print
/* 027C */ sw     $a0, 0x0($sp)
/* 0280 */ sw     $a1, 0x4($sp)
/* 0284 */ sw     $a2, 0x8($sp)
/* 0288 */ sw     $a3, 0xC($sp)
/* 028C */ jr     $ra
/* 0290 */ nop

# export 4
glabel CClevcontrol_free
/* 0294 */ sw     $a0, 0x0($sp)
/* 0298 */ sw     $a1, 0x4($sp)
/* 029C */ jr     $ra
/* 02A0 */ nop

# export 5
glabel CClevcontrol_getModelFlags
/* 02A4 */ sw     $a0, 0x0($sp)
/* 02A8 */ or     $v0, $zero, $zero
/* 02AC */ jr     $ra
/* 02B0 */ nop

# export 6
glabel CClevcontrol_getStateSize
/* 02B4 */ sw     $a0, 0x0($sp)
/* 02B8 */ sw     $a1, 0x4($sp)
/* 02BC */ addiu  $v0, $zero, 0x2
/* 02C0 */ jr     $ra
/* 02C4 */ nop
/* 02C8 */ nop
/* 02CC */ nop
