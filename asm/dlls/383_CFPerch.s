# DLL 383 (id 0x80AE): CFPerch (objects: CFPerch)
# text 0x200, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CFPerch_ctor
dll_dtor   CFPerch_dtor
dll_export CFPerch_setup  # 0
dll_export CFPerch_control  # 1
dll_export CFPerch_update  # 2
dll_export CFPerch_print  # 3
dll_export CFPerch_free  # 4
dll_export CFPerch_getModelFlags  # 5
dll_export CFPerch_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import gDLL_animseq, 0x14
got_import objDrawModel, 0x18
got_import objSendMessageToAll, 0x1C
dll_gp_relocs
    .word CFPerch_setup
    .word CFPerch_control
    .word CFPerch_print
    .word CFPerch_free
    .word CFPerch_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel CFPerch_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFPerch_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFPerch_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a1, 0x4($sp)
/* 0028 */ sw     $a2, 0x8($sp)
/* 002C */ lw     $t7, GOT_text($gp)
/* 0030 */ addiu  $t6, $zero, 0x1
/* 0034 */ sw     $t6, 0xDC($a0)
/* 0038 */ addiu  $t7, $t7, %lo(CFPerch_seqCallback)
/* 003C */ sw     $t7, 0xBC($a0)
/* 0040 */ jr     $ra
/* 0044 */ nop

# export 1
glabel CFPerch_control
/* 0048 */ lui    $gp, 0x0
/* 004C */ ori    $gp, $gp, 0x0
/* 0050 */ nop
/* 0054 */ addiu  $sp, $sp, -0x20
/* 0058 */ sw     $ra, 0x1C($sp)
/* 005C */ sw     $gp, 0x18($sp)
/* 0060 */ sw     $a0, 0x20($sp)
/* 0064 */ lw     $t6, 0x20($sp)
/* 0068 */ lw     $t7, 0xDC($t6)
/* 006C */ beql   $t7, $zero, .LB8
/* 0070 */ lw     $t0, 0x20($sp)
/* 0074 */ lw     $t9, GOT_bitTableGet($gp)
/* 0078 */ addiu  $a0, $zero, 0x50
/* 007C */ jalr   $t9
/* 0080 */ nop
/* 0084 */ bnez   $v0, .LB4
/* 0088 */ lw     $gp, 0x18($sp)
/* 008C */ lw     $t8, GOT_gDLL_animseq($gp)
/* 0090 */ or     $a0, $zero, $zero
/* 0094 */ lw     $a1, 0x20($sp)
/* 0098 */ lw     $t8, 0x0($t8)
/* 009C */ addiu  $a2, $zero, -0x1
/* 00A0 */ lw     $t9, 0x0($t8)
/* 00A4 */ lw     $t9, 0x48($t9)  # gDLL_animseq[17]
/* 00A8 */ jalr   $t9
/* 00AC */ nop
/* 00B0 */ lw     $gp, 0x18($sp)
.LB4:
/* 00B4 */ lw     $t0, 0x20($sp)
.LB8:
/* 00B8 */ sw     $zero, 0xDC($t0)
/* 00BC */ lw     $ra, 0x1C($sp)
/* 00C0 */ jr     $ra
/* 00C4 */ addiu  $sp, $sp, 0x20

# export 2
glabel CFPerch_update
/* 00C8 */ sw     $a0, 0x0($sp)
/* 00CC */ jr     $ra
/* 00D0 */ nop

# export 3
glabel CFPerch_print
/* 00D4 */ lui    $gp, 0x0
/* 00D8 */ ori    $gp, $gp, 0x0
/* 00DC */ nop
/* 00E0 */ addiu  $sp, $sp, -0x28
/* 00E4 */ sw     $ra, 0x24($sp)
/* 00E8 */ sw     $gp, 0x20($sp)
/* 00EC */ lb     $t6, 0x3F($sp)
/* 00F0 */ lw     $t7, 0x38($sp)
/* 00F4 */ lui    $at, 0x3F80
/* 00F8 */ beql   $t6, $zero, .L11C
/* 00FC */ lw     $ra, 0x24($sp)
/* 0100 */ lw     $t9, GOT_objDrawModel($gp)
/* 0104 */ mtc1   $at, $f18
/* 0108 */ sw     $t7, 0x10($sp)
/* 010C */ jalr   $t9
/* 0110 */ swc1   $f18, 0x14($sp)
/* 0114 */ lw     $gp, 0x20($sp)
/* 0118 */ lw     $ra, 0x24($sp)
.L11C:
/* 011C */ addiu  $sp, $sp, 0x28
/* 0120 */ jr     $ra
/* 0124 */ nop

# export 4
glabel CFPerch_free
/* 0128 */ lui    $gp, 0x0
/* 012C */ ori    $gp, $gp, 0x0
/* 0130 */ nop
/* 0134 */ addiu  $sp, $sp, -0x28
/* 0138 */ sw     $ra, 0x24($sp)
/* 013C */ sw     $gp, 0x20($sp)
/* 0140 */ sw     $a1, 0x2C($sp)
/* 0144 */ or     $a2, $a0, $zero
/* 0148 */ lw     $t9, GOT_objSendMessageToAll($gp)
/* 014C */ lui    $a3, 0x4
/* 0150 */ ori    $a3, $a3, 0x1
/* 0154 */ addiu  $a0, $zero, 0x41
/* 0158 */ or     $a1, $zero, $zero
/* 015C */ jalr   $t9
/* 0160 */ sw     $zero, 0x10($sp)
/* 0164 */ lw     $gp, 0x20($sp)
/* 0168 */ lw     $ra, 0x24($sp)
/* 016C */ addiu  $sp, $sp, 0x28
/* 0170 */ jr     $ra
/* 0174 */ nop

# export 5
glabel CFPerch_getModelFlags
/* 0178 */ sw     $a0, 0x0($sp)
/* 017C */ or     $v0, $zero, $zero
/* 0180 */ jr     $ra
/* 0184 */ nop

# export 6
glabel CFPerch_getStateSize
/* 0188 */ sw     $a0, 0x0($sp)
/* 018C */ sw     $a1, 0x4($sp)
/* 0190 */ or     $v0, $zero, $zero
/* 0194 */ jr     $ra
/* 0198 */ nop

# ends the sequence when bit 0x4D is set
glabel CFPerch_seqCallback
/* 019C */ lui    $gp, 0x0
/* 01A0 */ ori    $gp, $gp, 0x0
/* 01A4 */ nop
/* 01A8 */ addiu  $sp, $sp, -0x20
/* 01AC */ sw     $ra, 0x1C($sp)
/* 01B0 */ sw     $gp, 0x18($sp)
/* 01B4 */ sw     $a0, 0x20($sp)
/* 01B8 */ sw     $a1, 0x24($sp)
/* 01BC */ sw     $a2, 0x28($sp)
/* 01C0 */ sw     $a3, 0x2C($sp)
/* 01C4 */ lw     $t9, GOT_bitTableGet($gp)
/* 01C8 */ addiu  $a0, $zero, 0x4D
/* 01CC */ jalr   $t9
/* 01D0 */ nop
/* 01D4 */ beqz   $v0, .L1E8
/* 01D8 */ lw     $gp, 0x18($sp)
/* 01DC */ lw     $t7, 0x28($sp)
/* 01E0 */ addiu  $t6, $zero, 0x4
/* 01E4 */ sb     $t6, 0x9D($t7)
.L1E8:
/* 01E8 */ or     $v0, $zero, $zero
/* 01EC */ lw     $ra, 0x1C($sp)
/* 01F0 */ addiu  $sp, $sp, 0x20
/* 01F4 */ jr     $ra
/* 01F8 */ nop
/* 01FC */ nop
