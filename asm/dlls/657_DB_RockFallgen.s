# DLL 657 (id 0x81C0): DB_RockFallgen (objects: DB_RockFallgen)
# text 0x2E0, rodata 0x20, data 0x0, bss 0x10
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DB_RockFallgen_ctor
dll_dtor   DB_RockFallgen_dtor
dll_export DB_RockFallgen_setup  # 0
dll_export DB_RockFallgen_control  # 1
dll_export DB_RockFallgen_update  # 2
dll_export DB_RockFallgen_print  # 3
dll_export DB_RockFallgen_free  # 4
dll_export DB_RockFallgen_getModelFlags  # 5
dll_export DB_RockFallgen_getStateSize  # 6
dll_header_end

dll_got
got_import D_8008C950, 0x10
got_import func_800233F4, 0x14
got_import func_800155C4, 0x18
got_import func_800213EC, 0x1C
got_import func_80035000, 0x20
got_import func_80022338, 0x24
dll_gp_relocs
    .word DB_RockFallgen_setup
    .word DB_RockFallgen_control
    .word DB_RockFallgen_print
    .word DB_RockFallgen_free
dll_data_relocs
dll_got_end

dll_text

glabel DB_RockFallgen_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DB_RockFallgen_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DB_RockFallgen_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lbu    $t6, 0x1C($a1)
/* 002C */ lw     $v0, 0xB8($a0)
/* 0030 */ lw     $t1, GOT_bss($gp)
/* 0034 */ sll    $t7, $t6, 8
/* 0038 */ sh     $t7, 0x0($a0)
/* 003C */ sw     $zero, 0x0($v0)
/* 0040 */ lh     $t8, 0x18($a1)
/* 0044 */ addiu  $t1, $t1, %lo(bss_0)
/* 0048 */ sh     $t8, 0x6($v0)
/* 004C */ lh     $t9, 0x18($a1)
/* 0050 */ sh     $t9, 0x4($v0)
/* 0054 */ lbu    $t0, 0x1D($a1)
/* 0058 */ addu   $t2, $t0, $t1
/* 005C */ sb     $zero, 0x0($t2)
/* 0060 */ jr     $ra
/* 0064 */ nop

# export 1
glabel DB_RockFallgen_control
/* 0068 */ lui    $gp, 0x0
/* 006C */ ori    $gp, $gp, 0x0
/* 0070 */ nop
/* 0074 */ addiu  $sp, $sp, -0x38
/* 0078 */ sw     $s0, 0x1C($sp)
/* 007C */ or     $s0, $a0, $zero
/* 0080 */ sw     $ra, 0x24($sp)
/* 0084 */ sw     $gp, 0x20($sp)
/* 0088 */ lw     $t0, 0xB8($s0)
/* 008C */ lw     $t7, GOT_D_8008C950($gp)
/* 0090 */ lh     $t6, 0x4($t0)
/* 0094 */ lbu    $t7, 0x0($t7)
/* 0098 */ subu   $t8, $t6, $t7
/* 009C */ sh     $t8, 0x4($t0)
/* 00A0 */ lh     $t9, 0x4($t0)
/* 00A4 */ bgtzl  $t9, .L1F0
/* 00A8 */ lw     $ra, 0x24($sp)
/* 00AC */ lw     $v1, 0x4C($s0)
/* 00B0 */ lw     $t2, GOT_bss($gp)
/* 00B4 */ addiu  $t4, $zero, 0x1
/* 00B8 */ lbu    $t1, 0x1D($v1)
/* 00BC */ addiu  $t2, $t2, %lo(bss_0)
/* 00C0 */ addiu  $a0, $zero, 0x24
/* 00C4 */ addu   $v0, $t1, $t2
/* 00C8 */ lbu    $t3, 0x0($v0)
/* 00CC */ bnel   $t3, $zero, .L1F0
/* 00D0 */ lw     $ra, 0x24($sp)
/* 00D4 */ sb     $t4, 0x0($v0)
/* 00D8 */ lw     $t9, GOT_func_800233F4($gp)
/* 00DC */ addiu  $a1, $zero, 0x2C8
/* 00E0 */ sw     $v1, 0x30($sp)
/* 00E4 */ jalr   $t9
/* 00E8 */ sw     $t0, 0x2C($sp)
/* 00EC */ lw     $gp, 0x20($sp)
/* 00F0 */ lw     $v1, 0x30($sp)
/* 00F4 */ sw     $v0, 0x34($sp)
/* 00F8 */ addiu  $a2, $zero, 0xFF
/* 00FC */ addiu  $t5, $zero, 0x9
/* 0100 */ addiu  $t6, $zero, 0x2
/* 0104 */ addiu  $t7, $zero, 0x1
/* 0108 */ sb     $t5, 0x2($v0)
/* 010C */ sb     $t6, 0x4($v0)
/* 0110 */ sb     $a2, 0x6($v0)
/* 0114 */ sb     $t7, 0x5($v0)
/* 0118 */ sb     $a2, 0x7($v0)
/* 011C */ lwc1   $f4, 0xC($s0)
/* 0120 */ or     $a0, $zero, $zero
/* 0124 */ addiu  $a1, $zero, 0x64
/* 0128 */ swc1   $f4, 0x8($v0)
/* 012C */ lwc1   $f6, 0x10($s0)
/* 0130 */ swc1   $f6, 0xC($v0)
/* 0134 */ lwc1   $f8, 0x14($s0)
/* 0138 */ swc1   $f8, 0x10($v0)
/* 013C */ lw     $t8, 0x14($v1)
/* 0140 */ sw     $t8, 0x14($v0)
/* 0144 */ lbu    $t9, 0x1C($v1)
/* 0148 */ sb     $t9, 0x18($v0)
/* 014C */ lbu    $t1, 0x1A($v1)
/* 0150 */ sh     $t1, 0x1A($v0)
/* 0154 */ lw     $t9, GOT_func_800155C4($gp)
/* 0158 */ jalr   $t9
/* 015C */ nop
/* 0160 */ lw     $v1, 0x30($sp)
/* 0164 */ mtc1   $v0, $f10
/* 0168 */ lui    $at, 0x42C8
/* 016C */ lbu    $t2, 0x1B($v1)
/* 0170 */ cvt.s.w $f16, $f10
/* 0174 */ mtc1   $at, $f18
/* 0178 */ mtc1   $t2, $f6
/* 017C */ lui    $at, 0x4F80
/* 0180 */ lw     $gp, 0x20($sp)
/* 0184 */ lw     $a0, 0x34($sp)
/* 0188 */ div.s  $f4, $f16, $f18
/* 018C */ bgez   $t2, .L1A0
/* 0190 */ cvt.s.w $f8, $f6
/* 0194 */ mtc1   $at, $f10
/* 0198 */ nop
/* 019C */ add.s  $f8, $f8, $f10
.L1A0:
/* 01A0 */ add.s  $f16, $f4, $f8
/* 01A4 */ addiu  $a1, $zero, 0x5
/* 01A8 */ addiu  $a2, $zero, -0x1
/* 01AC */ addiu  $a3, $zero, -0x1
/* 01B0 */ trunc.w.s $f18, $f16
/* 01B4 */ mfc1   $t4, $f18
/* 01B8 */ nop
/* 01BC */ sh     $t4, 0x1C($a0)
/* 01C0 */ lbu    $t5, 0x1D($v1)
/* 01C4 */ sh     $t5, 0x1E($a0)
/* 01C8 */ lw     $t9, GOT_func_800213EC($gp)
/* 01CC */ lw     $t6, 0x30($s0)
/* 01D0 */ jalr   $t9
/* 01D4 */ sw     $t6, 0x10($sp)
/* 01D8 */ lw     $t0, 0x2C($sp)
/* 01DC */ lw     $gp, 0x20($sp)
/* 01E0 */ lh     $t7, 0x6($t0)
/* 01E4 */ sw     $v0, 0x0($t0)
/* 01E8 */ sh     $t7, 0x4($t0)
/* 01EC */ lw     $ra, 0x24($sp)
.L1F0:
/* 01F0 */ lw     $s0, 0x1C($sp)
/* 01F4 */ addiu  $sp, $sp, 0x38
/* 01F8 */ jr     $ra
/* 01FC */ nop

# export 2
glabel DB_RockFallgen_update
/* 0200 */ sw     $a0, 0x0($sp)
/* 0204 */ jr     $ra
/* 0208 */ nop

# export 3
glabel DB_RockFallgen_print
/* 020C */ lui    $gp, 0x0
/* 0210 */ ori    $gp, $gp, 0x0
/* 0214 */ nop
/* 0218 */ addiu  $sp, $sp, -0x28
/* 021C */ sw     $ra, 0x24($sp)
/* 0220 */ sw     $gp, 0x20($sp)
/* 0224 */ lb     $t6, 0x3F($sp)
/* 0228 */ lw     $t7, 0x38($sp)
/* 022C */ lui    $at, 0x3F80
/* 0230 */ beql   $t6, $zero, .L254
/* 0234 */ lw     $ra, 0x24($sp)
/* 0238 */ lw     $t9, GOT_func_80035000($gp)
/* 023C */ mtc1   $at, $f18
/* 0240 */ sw     $t7, 0x10($sp)
/* 0244 */ jalr   $t9
/* 0248 */ swc1   $f18, 0x14($sp)
/* 024C */ lw     $gp, 0x20($sp)
/* 0250 */ lw     $ra, 0x24($sp)
.L254:
/* 0254 */ addiu  $sp, $sp, 0x28
/* 0258 */ jr     $ra
/* 025C */ nop

# export 4
glabel DB_RockFallgen_free
/* 0260 */ lui    $gp, 0x0
/* 0264 */ ori    $gp, $gp, 0x0
/* 0268 */ nop
/* 026C */ addiu  $sp, $sp, -0x20
/* 0270 */ sw     $ra, 0x1C($sp)
/* 0274 */ sw     $gp, 0x18($sp)
/* 0278 */ lw     $v0, 0xB8($a0)
/* 027C */ lw     $a2, 0x0($v0)
/* 0280 */ beql   $a2, $zero, .L2A8
/* 0284 */ lw     $ra, 0x1C($sp)
/* 0288 */ bnel   $a1, $zero, .L2A8
/* 028C */ lw     $ra, 0x1C($sp)
/* 0290 */ lw     $t9, GOT_func_80022338($gp)
/* 0294 */ or     $a0, $a2, $zero
/* 0298 */ jalr   $t9
/* 029C */ nop
/* 02A0 */ lw     $gp, 0x18($sp)
/* 02A4 */ lw     $ra, 0x1C($sp)
.L2A8:
/* 02A8 */ addiu  $sp, $sp, 0x20
/* 02AC */ jr     $ra
/* 02B0 */ nop

# export 5
glabel DB_RockFallgen_getModelFlags
/* 02B4 */ sw     $a0, 0x0($sp)
/* 02B8 */ or     $v0, $zero, $zero
/* 02BC */ jr     $ra
/* 02C0 */ nop

# export 6
glabel DB_RockFallgen_getStateSize
/* 02C4 */ sw     $a0, 0x0($sp)
/* 02C8 */ sw     $a1, 0x4($sp)
/* 02CC */ addiu  $v0, $zero, 0x8
/* 02D0 */ jr     $ra
/* 02D4 */ nop
/* 02D8 */ nop
/* 02DC */ nop

dll_rodata
ro_0:
    .asciz " Rock Generator Loaded "
    .balign 4
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x10
