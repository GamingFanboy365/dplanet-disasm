# DLL 458 (id 0x80F9): CCkrazoaBits (objects: CCkrazoaBits)
# text 0x2C0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CCkrazoaBits_ctor
dll_dtor   CCkrazoaBits_dtor
dll_export CCkrazoaBits_setup  # 0
dll_export CCkrazoaBits_control  # 1
dll_export CCkrazoaBits_update  # 2
dll_export CCkrazoaBits_print  # 3
dll_export CCkrazoaBits_free  # 4
dll_export CCkrazoaBits_getModelFlags  # 5
dll_export CCkrazoaBits_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import func_80014930, 0x14
got_import func_80014670, 0x18
dll_gp_relocs
    .word CCkrazoaBits_setup
    .word CCkrazoaBits_control
dll_data_relocs
dll_got_end

dll_text

glabel CCkrazoaBits_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CCkrazoaBits_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CCkrazoaBits_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a0, 0x28($sp)
/* 0034 */ sw     $a1, 0x2C($sp)
/* 0038 */ sw     $a2, 0x30($sp)
/* 003C */ lw     $t6, 0x28($sp)
/* 0040 */ lw     $t9, GOT_func_800147EC($gp)
/* 0044 */ addiu  $a0, $zero, 0x234
/* 0048 */ lw     $t7, 0xB8($t6)
/* 004C */ jalr   $t9
/* 0050 */ sw     $t7, 0x24($sp)
/* 0054 */ lw     $t8, 0x24($sp)
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ addiu  $a0, $zero, 0x236
/* 0060 */ sb     $v0, 0x0($t8)
/* 0064 */ lw     $t9, GOT_func_800147EC($gp)
/* 0068 */ jalr   $t9
/* 006C */ nop
/* 0070 */ lw     $t9, 0x24($sp)
/* 0074 */ lw     $gp, 0x18($sp)
/* 0078 */ addiu  $a0, $zero, 0x237
/* 007C */ sb     $v0, 0x1($t9)
/* 0080 */ lw     $t9, GOT_func_800147EC($gp)
/* 0084 */ jalr   $t9
/* 0088 */ nop
/* 008C */ lw     $t0, 0x24($sp)
/* 0090 */ lw     $v1, 0x28($sp)
/* 0094 */ lw     $gp, 0x18($sp)
/* 0098 */ sb     $v0, 0x2($t0)
/* 009C */ lhu    $t1, 0xB0($v1)
/* 00A0 */ ori    $t2, $t1, 0x2000
/* 00A4 */ sh     $t2, 0xB0($v1)
/* 00A8 */ lw     $ra, 0x1C($sp)
/* 00AC */ jr     $ra
/* 00B0 */ addiu  $sp, $sp, 0x28

# export 1
glabel CCkrazoaBits_control
/* 00B4 */ lui    $gp, 0x0
/* 00B8 */ ori    $gp, $gp, 0x0
/* 00BC */ nop
/* 00C0 */ addiu  $sp, $sp, -0x20
/* 00C4 */ sw     $ra, 0x1C($sp)
/* 00C8 */ sw     $gp, 0x18($sp)
/* 00CC */ sw     $s0, 0x14($sp)
/* 00D0 */ lw     $s0, 0xB8($a0)
/* 00D4 */ lbu    $t6, 0x0($s0)
/* 00D8 */ bnel   $t6, $zero, .L130
/* 00DC */ lbu    $t8, 0x1($s0)
/* 00E0 */ lw     $t9, GOT_func_800147EC($gp)
/* 00E4 */ addiu  $a0, $zero, 0x234
/* 00E8 */ jalr   $t9
/* 00EC */ nop
/* 00F0 */ beqz   $v0, .L12C
/* 00F4 */ lw     $gp, 0x18($sp)
/* 00F8 */ addiu  $t7, $zero, 0x1
/* 00FC */ sb     $t7, 0x0($s0)
/* 0100 */ lw     $t9, GOT_func_80014930($gp)
/* 0104 */ addiu  $a0, $zero, 0x23B
/* 0108 */ jalr   $t9
/* 010C */ nop
/* 0110 */ lw     $gp, 0x18($sp)
/* 0114 */ addiu  $a0, $zero, 0x23C
/* 0118 */ addiu  $a1, $zero, 0x1
/* 011C */ lw     $t9, GOT_func_80014670($gp)
/* 0120 */ jalr   $t9
/* 0124 */ nop
/* 0128 */ lw     $gp, 0x18($sp)
.L12C:
/* 012C */ lbu    $t8, 0x1($s0)
.L130:
/* 0130 */ bnel   $t8, $zero, .L1A0
/* 0134 */ lbu    $t9, 0x2($s0)
/* 0138 */ lw     $t9, GOT_func_800147EC($gp)
/* 013C */ addiu  $a0, $zero, 0x236
/* 0140 */ jalr   $t9
/* 0144 */ nop
/* 0148 */ beqz   $v0, .L19C
/* 014C */ lw     $gp, 0x18($sp)
/* 0150 */ addiu  $a1, $zero, 0x1
/* 0154 */ sb     $a1, 0x1($s0)
/* 0158 */ sb     $a1, 0x4($s0)
/* 015C */ lw     $t9, GOT_func_80014670($gp)
/* 0160 */ addiu  $a0, $zero, 0x23C
/* 0164 */ jalr   $t9
/* 0168 */ nop
/* 016C */ lw     $gp, 0x18($sp)
/* 0170 */ addiu  $a0, $zero, 0x23B
/* 0174 */ lw     $t9, GOT_func_80014930($gp)
/* 0178 */ jalr   $t9
/* 017C */ nop
/* 0180 */ lw     $gp, 0x18($sp)
/* 0184 */ addiu  $a0, $zero, 0x23C
/* 0188 */ addiu  $a1, $zero, 0x1
/* 018C */ lw     $t9, GOT_func_80014670($gp)
/* 0190 */ jalr   $t9
/* 0194 */ nop
/* 0198 */ lw     $gp, 0x18($sp)
.L19C:
/* 019C */ lbu    $t9, 0x2($s0)
.L1A0:
/* 01A0 */ bnel   $t9, $zero, .L1F8
/* 01A4 */ lbu    $t1, 0x4($s0)
/* 01A8 */ lw     $t9, GOT_func_800147EC($gp)
/* 01AC */ addiu  $a0, $zero, 0x237
/* 01B0 */ jalr   $t9
/* 01B4 */ nop
/* 01B8 */ beqz   $v0, .L1F4
/* 01BC */ lw     $gp, 0x18($sp)
/* 01C0 */ addiu  $t0, $zero, 0x1
/* 01C4 */ sb     $t0, 0x2($s0)
/* 01C8 */ lw     $t9, GOT_func_80014930($gp)
/* 01CC */ addiu  $a0, $zero, 0x23B
/* 01D0 */ jalr   $t9
/* 01D4 */ nop
/* 01D8 */ lw     $gp, 0x18($sp)
/* 01DC */ addiu  $a0, $zero, 0x23C
/* 01E0 */ addiu  $a1, $zero, 0x1
/* 01E4 */ lw     $t9, GOT_func_80014670($gp)
/* 01E8 */ jalr   $t9
/* 01EC */ nop
/* 01F0 */ lw     $gp, 0x18($sp)
.L1F4:
/* 01F4 */ lbu    $t1, 0x4($s0)
.L1F8:
/* 01F8 */ beql   $t1, $zero, .L250
/* 01FC */ lw     $ra, 0x1C($sp)
/* 0200 */ lw     $t9, GOT_func_800147EC($gp)
/* 0204 */ addiu  $a0, $zero, 0x13F
/* 0208 */ jalr   $t9
/* 020C */ nop
/* 0210 */ beqz   $v0, .L24C
/* 0214 */ lw     $gp, 0x18($sp)
/* 0218 */ lw     $t9, GOT_func_800147EC($gp)
/* 021C */ addiu  $a0, $zero, 0x140
/* 0220 */ jalr   $t9
/* 0224 */ nop
/* 0228 */ beqz   $v0, .L24C
/* 022C */ lw     $gp, 0x18($sp)
/* 0230 */ sb     $zero, 0x4($s0)
/* 0234 */ lw     $t9, GOT_func_80014670($gp)
/* 0238 */ addiu  $a0, $zero, 0x23C
/* 023C */ or     $a1, $zero, $zero
/* 0240 */ jalr   $t9
/* 0244 */ nop
/* 0248 */ lw     $gp, 0x18($sp)
.L24C:
/* 024C */ lw     $ra, 0x1C($sp)
.L250:
/* 0250 */ lw     $s0, 0x14($sp)
/* 0254 */ addiu  $sp, $sp, 0x20
/* 0258 */ jr     $ra
/* 025C */ nop

# export 2
glabel CCkrazoaBits_update
/* 0260 */ sw     $a0, 0x0($sp)
/* 0264 */ jr     $ra
/* 0268 */ nop

# export 3
glabel CCkrazoaBits_print
/* 026C */ sw     $a0, 0x0($sp)
/* 0270 */ sw     $a1, 0x4($sp)
/* 0274 */ sw     $a2, 0x8($sp)
/* 0278 */ sw     $a3, 0xC($sp)
/* 027C */ jr     $ra
/* 0280 */ nop

# export 4
glabel CCkrazoaBits_free
/* 0284 */ sw     $a0, 0x0($sp)
/* 0288 */ sw     $a1, 0x4($sp)
/* 028C */ jr     $ra
/* 0290 */ nop

# export 5
glabel CCkrazoaBits_getModelFlags
/* 0294 */ sw     $a0, 0x0($sp)
/* 0298 */ or     $v0, $zero, $zero
/* 029C */ jr     $ra
/* 02A0 */ nop

# export 6
glabel CCkrazoaBits_getStateSize
/* 02A4 */ sw     $a0, 0x0($sp)
/* 02A8 */ sw     $a1, 0x4($sp)
/* 02AC */ addiu  $v0, $zero, 0x5
/* 02B0 */ jr     $ra
/* 02B4 */ nop
/* 02B8 */ nop
/* 02BC */ nop
