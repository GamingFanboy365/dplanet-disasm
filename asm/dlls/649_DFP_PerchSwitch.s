# DLL 649 (id 0x81B8): DFP_PerchSwitch (objects: DFP_PerchSwitch)
# text 0x260, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DFP_PerchSwitch_ctor
dll_dtor   DFP_PerchSwitch_dtor
dll_export DFP_PerchSwitch_setup  # 0
dll_export DFP_PerchSwitch_control  # 1
dll_export DFP_PerchSwitch_update  # 2
dll_export DFP_PerchSwitch_print  # 3
dll_export DFP_PerchSwitch_free  # 4
dll_export DFP_PerchSwitch_getModelFlags  # 5
dll_export DFP_PerchSwitch_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objGetHit, 0x14
got_import gDLL_animseq, 0x18
got_import gDLL_amsfx, 0x1C
got_import bitTableSet, 0x20
dll_gp_relocs
    .word DFP_PerchSwitch_setup
    .word DFP_PerchSwitch_control
dll_data_relocs
dll_got_end

dll_text

glabel DFP_PerchSwitch_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFP_PerchSwitch_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFP_PerchSwitch_setup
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
/* 0060 */ lw     $t9, GOT_bitTableGet($gp)
/* 0064 */ sw     $t0, 0x24($sp)
/* 0068 */ lh     $a0, 0x1E($a1)
/* 006C */ sw     $a2, 0x28($sp)
/* 0070 */ jalr   $t9
/* 0074 */ sw     $a1, 0x2C($sp)
/* 0078 */ lw     $t1, 0x24($sp)
/* 007C */ lw     $gp, 0x18($sp)
/* 0080 */ lw     $a1, 0x2C($sp)
/* 0084 */ sb     $v0, 0x1($t1)
/* 0088 */ lw     $t9, GOT_bitTableGet($gp)
/* 008C */ lh     $a0, 0x20($a1)
/* 0090 */ jalr   $t9
/* 0094 */ nop
/* 0098 */ lw     $t2, 0x24($sp)
/* 009C */ lw     $gp, 0x18($sp)
/* 00A0 */ lw     $a2, 0x28($sp)
/* 00A4 */ sb     $v0, 0x0($t2)
/* 00A8 */ lw     $t3, GOT_text($gp)
/* 00AC */ lhu    $t4, 0xB0($a2)
/* 00B0 */ addiu  $t3, $t3, %lo(DFP_PerchSwitch_seqCallback)
/* 00B4 */ ori    $t5, $t4, 0x6000
/* 00B8 */ sw     $t3, 0xBC($a2)
/* 00BC */ sh     $t5, 0xB0($a2)
/* 00C0 */ lw     $ra, 0x1C($sp)
/* 00C4 */ jr     $ra
/* 00C8 */ addiu  $sp, $sp, 0x28

# export 1
glabel DFP_PerchSwitch_control
/* 00CC */ lui    $gp, 0x0
/* 00D0 */ ori    $gp, $gp, 0x0
/* 00D4 */ nop
/* 00D8 */ addiu  $sp, $sp, -0x40
/* 00DC */ sw     $ra, 0x2C($sp)
/* 00E0 */ sw     $gp, 0x28($sp)
/* 00E4 */ lw     $t9, GOT_objGetHit($gp)
/* 00E8 */ lw     $t6, 0x4C($a0)
/* 00EC */ sw     $a0, 0x40($sp)
/* 00F0 */ addiu  $a1, $sp, 0x34
/* 00F4 */ or     $a2, $zero, $zero
/* 00F8 */ or     $a3, $zero, $zero
/* 00FC */ jalr   $t9
/* 0100 */ sw     $t6, 0x3C($sp)
/* 0104 */ addiu  $at, $zero, 0xF
/* 0108 */ beq    $v0, $at, .L128
/* 010C */ lw     $gp, 0x28($sp)
/* 0110 */ lw     $t9, GOT_bitTableGet($gp)
/* 0114 */ addiu  $a0, $zero, 0x8C7
/* 0118 */ jalr   $t9
/* 011C */ nop
/* 0120 */ beqz   $v0, .L1D8
/* 0124 */ lw     $gp, 0x28($sp)
.L128:
/* 0128 */ lw     $t9, GOT_bitTableGet($gp)
/* 012C */ lw     $t7, 0x3C($sp)
/* 0130 */ jalr   $t9
/* 0134 */ lh     $a0, 0x1E($t7)
/* 0138 */ bnez   $v0, .L1D8
/* 013C */ lw     $gp, 0x28($sp)
/* 0140 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 0144 */ or     $a0, $zero, $zero
/* 0148 */ lw     $a1, 0x40($sp)
/* 014C */ lw     $t8, 0x0($t8)
/* 0150 */ addiu  $a2, $zero, -0x1
/* 0154 */ lw     $t9, 0x0($t8)
/* 0158 */ lw     $t9, 0x48($t9)  # gDLL_animseq[17]
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ lw     $gp, 0x28($sp)
/* 0168 */ sw     $zero, 0x10($sp)
/* 016C */ sw     $zero, 0x14($sp)
/* 0170 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0174 */ sw     $zero, 0x18($sp)
/* 0178 */ lw     $a0, 0x40($sp)
/* 017C */ lw     $t0, 0x0($t0)
/* 0180 */ addiu  $a1, $zero, 0x99F
/* 0184 */ addiu  $a2, $zero, 0x7F
/* 0188 */ lw     $t1, 0x0($t0)
/* 018C */ or     $a3, $zero, $zero
/* 0190 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0194 */ jalr   $t9
/* 0198 */ nop
/* 019C */ lw     $gp, 0x28($sp)
/* 01A0 */ lw     $t2, 0x3C($sp)
/* 01A4 */ addiu  $a1, $zero, 0x1
/* 01A8 */ lw     $t9, GOT_bitTableSet($gp)
/* 01AC */ lh     $a0, 0x20($t2)
/* 01B0 */ jalr   $t9
/* 01B4 */ nop
/* 01B8 */ lw     $gp, 0x28($sp)
/* 01BC */ lw     $t3, 0x3C($sp)
/* 01C0 */ addiu  $a1, $zero, 0x1
/* 01C4 */ lw     $t9, GOT_bitTableSet($gp)
/* 01C8 */ lh     $a0, 0x1E($t3)
/* 01CC */ jalr   $t9
/* 01D0 */ nop
/* 01D4 */ lw     $gp, 0x28($sp)
.L1D8:
/* 01D8 */ lw     $ra, 0x2C($sp)
/* 01DC */ addiu  $sp, $sp, 0x40
/* 01E0 */ jr     $ra
/* 01E4 */ nop

# export 2
glabel DFP_PerchSwitch_update
/* 01E8 */ sw     $a0, 0x0($sp)
/* 01EC */ jr     $ra
/* 01F0 */ nop

# export 3
glabel DFP_PerchSwitch_print
/* 01F4 */ sw     $a0, 0x0($sp)
/* 01F8 */ sw     $a1, 0x4($sp)
/* 01FC */ sw     $a2, 0x8($sp)
/* 0200 */ sw     $a3, 0xC($sp)
/* 0204 */ jr     $ra
/* 0208 */ nop

# export 4
glabel DFP_PerchSwitch_free
/* 020C */ sw     $a0, 0x0($sp)
/* 0210 */ sw     $a1, 0x4($sp)
/* 0214 */ jr     $ra
/* 0218 */ nop

# export 5
glabel DFP_PerchSwitch_getModelFlags
/* 021C */ sw     $a0, 0x0($sp)
/* 0220 */ or     $v0, $zero, $zero
/* 0224 */ jr     $ra
/* 0228 */ nop

# export 6
glabel DFP_PerchSwitch_getStateSize
/* 022C */ sw     $a0, 0x0($sp)
/* 0230 */ sw     $a1, 0x4($sp)
/* 0234 */ addiu  $v0, $zero, 0x2
/* 0238 */ jr     $ra
/* 023C */ nop

# sequence callback; returns 0
glabel DFP_PerchSwitch_seqCallback
/* 0240 */ sw     $a0, 0x0($sp)
/* 0244 */ sw     $a1, 0x4($sp)
/* 0248 */ sw     $a2, 0x8($sp)
/* 024C */ sw     $a3, 0xC($sp)
/* 0250 */ or     $v0, $zero, $zero
/* 0254 */ jr     $ra
/* 0258 */ nop
/* 025C */ nop
