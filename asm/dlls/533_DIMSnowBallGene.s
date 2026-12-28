# DLL 533 (id 0x8144): DIMSnowBallGene (objects: DIMSnowBallGene)
# text 0x250, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DIMSnowBallGene_ctor
dll_dtor   DIMSnowBallGene_dtor
dll_export DIMSnowBallGene_setup  # 0
dll_export DIMSnowBallGene_control  # 1
dll_export DIMSnowBallGene_update  # 2
dll_export DIMSnowBallGene_print  # 3
dll_export DIMSnowBallGene_free  # 4
dll_export DIMSnowBallGene_getModelFlags  # 5
dll_export DIMSnowBallGene_getStateSize  # 6
dll_header_end

dll_got
got_import D_8008C950, 0x10
got_import func_800233F4, 0x14
got_import func_800155C4, 0x18
got_import func_800213EC, 0x1C
got_import func_80035000, 0x20
dll_gp_relocs
    .word DIMSnowBallGene_control
    .word DIMSnowBallGene_print
dll_data_relocs
dll_got_end

dll_text

glabel DIMSnowBallGene_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIMSnowBallGene_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIMSnowBallGene_setup
/* 0018 */ sw     $a2, 0x8($sp)
/* 001C */ lbu    $t6, 0x1C($a1)
/* 0020 */ lw     $v0, 0xB8($a0)
/* 0024 */ sll    $t7, $t6, 8
/* 0028 */ sh     $t7, 0x0($a0)
/* 002C */ lh     $t8, 0x18($a1)
/* 0030 */ sh     $t8, 0x2($v0)
/* 0034 */ lh     $t9, 0x18($a1)
/* 0038 */ sh     $t9, 0x0($v0)
/* 003C */ lhu    $t0, 0xB0($a0)
/* 0040 */ ori    $t1, $t0, 0x6000
/* 0044 */ sh     $t1, 0xB0($a0)
/* 0048 */ jr     $ra
/* 004C */ nop

# export 1
glabel DIMSnowBallGene_control
/* 0050 */ lui    $gp, 0x0
/* 0054 */ ori    $gp, $gp, 0x0
/* 0058 */ nop
/* 005C */ addiu  $sp, $sp, -0x38
/* 0060 */ sw     $s0, 0x1C($sp)
/* 0064 */ or     $s0, $a0, $zero
/* 0068 */ sw     $ra, 0x24($sp)
/* 006C */ sw     $gp, 0x20($sp)
/* 0070 */ lw     $t0, 0xB8($s0)
/* 0074 */ lw     $t7, GOT_D_8008C950($gp)
/* 0078 */ addiu  $a0, $zero, 0x24
/* 007C */ lh     $t6, 0x0($t0)
/* 0080 */ lbu    $t7, 0x0($t7)
/* 0084 */ addiu  $a1, $zero, 0x196
/* 0088 */ subu   $t8, $t6, $t7
/* 008C */ sh     $t8, 0x0($t0)
/* 0090 */ lh     $t9, 0x0($t0)
/* 0094 */ bgtzl  $t9, .L1A4
/* 0098 */ lw     $ra, 0x24($sp)
/* 009C */ lw     $t9, GOT_func_800233F4($gp)
/* 00A0 */ lw     $v1, 0x4C($s0)
/* 00A4 */ sw     $t0, 0x2C($sp)
/* 00A8 */ jalr   $t9
/* 00AC */ sw     $v1, 0x30($sp)
/* 00B0 */ lw     $v1, 0x30($sp)
/* 00B4 */ sw     $v0, 0x34($sp)
/* 00B8 */ lw     $gp, 0x20($sp)
/* 00BC */ lbu    $t1, 0x4($v1)
/* 00C0 */ or     $a0, $zero, $zero
/* 00C4 */ addiu  $a1, $zero, 0x64
/* 00C8 */ sb     $t1, 0x4($v0)
/* 00CC */ lbu    $t2, 0x6($v1)
/* 00D0 */ sb     $t2, 0x6($v0)
/* 00D4 */ lbu    $t3, 0x5($v1)
/* 00D8 */ sb     $t3, 0x5($v0)
/* 00DC */ lbu    $t4, 0x7($v1)
/* 00E0 */ sb     $t4, 0x7($v0)
/* 00E4 */ lwc1   $f4, 0xC($s0)
/* 00E8 */ swc1   $f4, 0x8($v0)
/* 00EC */ lwc1   $f6, 0x10($s0)
/* 00F0 */ swc1   $f6, 0xC($v0)
/* 00F4 */ lwc1   $f8, 0x14($s0)
/* 00F8 */ swc1   $f8, 0x10($v0)
/* 00FC */ lw     $t5, 0x14($v1)
/* 0100 */ sw     $t5, 0x14($v0)
/* 0104 */ lbu    $t6, 0x1C($v1)
/* 0108 */ sb     $t6, 0x18($v0)
/* 010C */ lbu    $t7, 0x1A($v1)
/* 0110 */ sh     $t7, 0x1A($v0)
/* 0114 */ lw     $t9, GOT_func_800155C4($gp)
/* 0118 */ jalr   $t9
/* 011C */ nop
/* 0120 */ lw     $v1, 0x30($sp)
/* 0124 */ mtc1   $v0, $f10
/* 0128 */ lui    $at, 0x42C8
/* 012C */ lbu    $t8, 0x1B($v1)
/* 0130 */ cvt.s.w $f16, $f10
/* 0134 */ mtc1   $at, $f18
/* 0138 */ mtc1   $t8, $f6
/* 013C */ lui    $at, 0x4F80
/* 0140 */ lw     $gp, 0x20($sp)
/* 0144 */ lw     $a0, 0x34($sp)
/* 0148 */ div.s  $f4, $f16, $f18
/* 014C */ bgez   $t8, .L160
/* 0150 */ cvt.s.w $f8, $f6
/* 0154 */ mtc1   $at, $f10
/* 0158 */ nop
/* 015C */ add.s  $f8, $f8, $f10
.L160:
/* 0160 */ add.s  $f16, $f4, $f8
/* 0164 */ addiu  $a1, $zero, 0x5
/* 0168 */ addiu  $a3, $zero, -0x1
/* 016C */ trunc.w.s $f18, $f16
/* 0170 */ mfc1   $t1, $f18
/* 0174 */ nop
/* 0178 */ sh     $t1, 0x1C($a0)
/* 017C */ lw     $t9, GOT_func_800213EC($gp)
/* 0180 */ lb     $a2, 0xAC($s0)
/* 0184 */ sw     $zero, 0x10($sp)
/* 0188 */ jalr   $t9
/* 018C */ nop
/* 0190 */ lw     $t0, 0x2C($sp)
/* 0194 */ lw     $gp, 0x20($sp)
/* 0198 */ lh     $t2, 0x2($t0)
/* 019C */ sh     $t2, 0x0($t0)
/* 01A0 */ lw     $ra, 0x24($sp)
.L1A4:
/* 01A4 */ lw     $s0, 0x1C($sp)
/* 01A8 */ addiu  $sp, $sp, 0x38
/* 01AC */ jr     $ra
/* 01B0 */ nop

# export 2
glabel DIMSnowBallGene_update
/* 01B4 */ sw     $a0, 0x0($sp)
/* 01B8 */ jr     $ra
/* 01BC */ nop

# export 3
glabel DIMSnowBallGene_print
/* 01C0 */ lui    $gp, 0x0
/* 01C4 */ ori    $gp, $gp, 0x0
/* 01C8 */ nop
/* 01CC */ addiu  $sp, $sp, -0x28
/* 01D0 */ sw     $ra, 0x24($sp)
/* 01D4 */ sw     $gp, 0x20($sp)
/* 01D8 */ lb     $t6, 0x3F($sp)
/* 01DC */ lw     $t7, 0x38($sp)
/* 01E0 */ lui    $at, 0x3F80
/* 01E4 */ beql   $t6, $zero, .L208
/* 01E8 */ lw     $ra, 0x24($sp)
/* 01EC */ lw     $t9, GOT_func_80035000($gp)
/* 01F0 */ mtc1   $at, $f18
/* 01F4 */ sw     $t7, 0x10($sp)
/* 01F8 */ jalr   $t9
/* 01FC */ swc1   $f18, 0x14($sp)
/* 0200 */ lw     $gp, 0x20($sp)
/* 0204 */ lw     $ra, 0x24($sp)
.L208:
/* 0208 */ addiu  $sp, $sp, 0x28
/* 020C */ jr     $ra
/* 0210 */ nop

# export 4
glabel DIMSnowBallGene_free
/* 0214 */ sw     $a0, 0x0($sp)
/* 0218 */ sw     $a1, 0x4($sp)
/* 021C */ jr     $ra
/* 0220 */ nop

# export 5
glabel DIMSnowBallGene_getModelFlags
/* 0224 */ sw     $a0, 0x0($sp)
/* 0228 */ or     $v0, $zero, $zero
/* 022C */ jr     $ra
/* 0230 */ nop

# export 6
glabel DIMSnowBallGene_getStateSize
/* 0234 */ sw     $a0, 0x0($sp)
/* 0238 */ sw     $a1, 0x4($sp)
/* 023C */ addiu  $v0, $zero, 0x4
/* 0240 */ jr     $ra
/* 0244 */ nop
/* 0248 */ nop
/* 024C */ nop
