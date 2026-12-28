# DLL 762 (id 0x8229): DRSpecialLoader (objects: DRSpecialLoader)
# text 0x210, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DRSpecialLoader_ctor
dll_dtor   DRSpecialLoader_dtor
dll_export DRSpecialLoader_setup  # 0
dll_export DRSpecialLoader_control  # 1
dll_export DRSpecialLoader_update  # 2
dll_export DRSpecialLoader_print  # 3
dll_export DRSpecialLoader_free  # 4
dll_export DRSpecialLoader_getModelFlags  # 5
dll_export DRSpecialLoader_getStateSize  # 6
dll_header_end

dll_got
got_import func_80023914, 0x10
got_import gDLL_gameplay, 0x14
got_import func_800147EC, 0x18
got_import func_8001621C, 0x1C
got_import func_80014670, 0x20
got_import func_80035000, 0x24
dll_gp_relocs
    .word DRSpecialLoader_control
    .word DRSpecialLoader_print
dll_data_relocs
dll_got_end

dll_text

glabel DRSpecialLoader_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DRSpecialLoader_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DRSpecialLoader_setup
/* 0018 */ sw     $a0, 0x0($sp)
/* 001C */ sw     $a1, 0x4($sp)
/* 0020 */ sw     $a2, 0x8($sp)
/* 0024 */ jr     $ra
/* 0028 */ nop

# export 1
glabel DRSpecialLoader_control
/* 002C */ lui    $gp, 0x0
/* 0030 */ ori    $gp, $gp, 0x0
/* 0034 */ nop
/* 0038 */ addiu  $sp, $sp, -0x28
/* 003C */ sw     $ra, 0x1C($sp)
/* 0040 */ sw     $gp, 0x18($sp)
/* 0044 */ sw     $a0, 0x28($sp)
/* 0048 */ lw     $t9, GOT_func_80023914($gp)
/* 004C */ jalr   $t9
/* 0050 */ nop
/* 0054 */ sw     $v0, 0x24($sp)
/* 0058 */ lw     $t6, 0x68($v0)
/* 005C */ lw     $gp, 0x18($sp)
/* 0060 */ or     $a0, $v0, $zero
/* 0064 */ lw     $t7, 0x0($t6)
/* 0068 */ lw     $t9, 0x20($t7)
/* 006C */ jalr   $t9
/* 0070 */ nop
/* 0074 */ beqz   $v0, .LBC
/* 0078 */ lw     $gp, 0x18($sp)
/* 007C */ lh     $t8, 0x46($v0)
/* 0080 */ addiu  $at, $zero, 0x419
/* 0084 */ bne    $t8, $at, .LBC
/* 0088 */ nop
/* 008C */ lw     $t1, GOT_gDLL_gameplay($gp)
/* 0090 */ lw     $t0, 0x28($sp)
/* 0094 */ addiu  $a1, $zero, 0x9
/* 0098 */ lw     $t1, 0x0($t1)
/* 009C */ addiu  $a2, $zero, 0x1
/* 00A0 */ lb     $a0, 0xAC($t0)
/* 00A4 */ lw     $t2, 0x0($t1)
/* 00A8 */ lw     $t9, 0x50($t2)  # gDLL_gameplay[19]
/* 00AC */ jalr   $t9
/* 00B0 */ nop
/* 00B4 */ b      .L164
/* 00B8 */ lw     $gp, 0x18($sp)
.LBC:
/* 00BC */ lw     $t4, GOT_gDLL_gameplay($gp)
/* 00C0 */ lw     $t3, 0x28($sp)
/* 00C4 */ addiu  $a1, $zero, 0x9
/* 00C8 */ lw     $t4, 0x0($t4)
/* 00CC */ or     $a2, $zero, $zero
/* 00D0 */ lb     $a0, 0xAC($t3)
/* 00D4 */ lw     $t5, 0x0($t4)
/* 00D8 */ lw     $t9, 0x50($t5)  # gDLL_gameplay[19]
/* 00DC */ jalr   $t9
/* 00E0 */ nop
/* 00E4 */ lw     $gp, 0x18($sp)
/* 00E8 */ addiu  $a0, $zero, 0x7C8
/* 00EC */ lw     $t9, GOT_func_800147EC($gp)
/* 00F0 */ jalr   $t9
/* 00F4 */ nop
/* 00F8 */ bnez   $v0, .L164
/* 00FC */ lw     $gp, 0x18($sp)
/* 0100 */ lw     $t9, GOT_func_800147EC($gp)
/* 0104 */ addiu  $a0, $zero, 0x667
/* 0108 */ jalr   $t9
/* 010C */ nop
/* 0110 */ beqz   $v0, .L164
/* 0114 */ lw     $gp, 0x18($sp)
/* 0118 */ lw     $t9, GOT_func_8001621C($gp)
/* 011C */ lw     $a0, 0x24($sp)
/* 0120 */ lw     $a1, 0x28($sp)
/* 0124 */ addiu  $a0, $a0, 0x18
/* 0128 */ jalr   $t9
/* 012C */ addiu  $a1, $a1, 0x18
/* 0130 */ lui    $at, 0x42C8
/* 0134 */ mtc1   $at, $f4
/* 0138 */ lw     $gp, 0x18($sp)
/* 013C */ c.lt.s $f0, $f4
/* 0140 */ nop
/* 0144 */ bc1fl  .L168
/* 0148 */ lw     $ra, 0x1C($sp)
/* 014C */ lw     $t9, GOT_func_80014670($gp)
/* 0150 */ addiu  $a0, $zero, 0x7C7
/* 0154 */ addiu  $a1, $zero, 0x1
/* 0158 */ jalr   $t9
/* 015C */ nop
/* 0160 */ lw     $gp, 0x18($sp)
.L164:
/* 0164 */ lw     $ra, 0x1C($sp)
.L168:
/* 0168 */ addiu  $sp, $sp, 0x28
/* 016C */ jr     $ra
/* 0170 */ nop

# export 2
glabel DRSpecialLoader_update
/* 0174 */ sw     $a0, 0x0($sp)
/* 0178 */ jr     $ra
/* 017C */ nop

# export 3
glabel DRSpecialLoader_print
/* 0180 */ lui    $gp, 0x0
/* 0184 */ ori    $gp, $gp, 0x0
/* 0188 */ nop
/* 018C */ addiu  $sp, $sp, -0x28
/* 0190 */ sw     $ra, 0x24($sp)
/* 0194 */ sw     $gp, 0x20($sp)
/* 0198 */ lb     $t6, 0x3F($sp)
/* 019C */ lw     $t7, 0x38($sp)
/* 01A0 */ lui    $at, 0x3F80
/* 01A4 */ beql   $t6, $zero, .L1C8
/* 01A8 */ lw     $ra, 0x24($sp)
/* 01AC */ lw     $t9, GOT_func_80035000($gp)
/* 01B0 */ mtc1   $at, $f18
/* 01B4 */ sw     $t7, 0x10($sp)
/* 01B8 */ jalr   $t9
/* 01BC */ swc1   $f18, 0x14($sp)
/* 01C0 */ lw     $gp, 0x20($sp)
/* 01C4 */ lw     $ra, 0x24($sp)
.L1C8:
/* 01C8 */ addiu  $sp, $sp, 0x28
/* 01CC */ jr     $ra
/* 01D0 */ nop

# export 4
glabel DRSpecialLoader_free
/* 01D4 */ sw     $a0, 0x0($sp)
/* 01D8 */ sw     $a1, 0x4($sp)
/* 01DC */ jr     $ra
/* 01E0 */ nop

# export 5
glabel DRSpecialLoader_getModelFlags
/* 01E4 */ sw     $a0, 0x0($sp)
/* 01E8 */ or     $v0, $zero, $zero
/* 01EC */ jr     $ra
/* 01F0 */ nop

# export 6
glabel DRSpecialLoader_getStateSize
/* 01F4 */ sw     $a0, 0x0($sp)
/* 01F8 */ sw     $a1, 0x4($sp)
/* 01FC */ addiu  $v0, $zero, 0x4
/* 0200 */ jr     $ra
/* 0204 */ nop
/* 0208 */ nop
/* 020C */ nop
