# DLL 450 (id 0x80F1): CCspellpage (objects: CCspellpage)
# text 0x270, rodata 0x0, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   CCspellpage_ctor
dll_dtor   CCspellpage_dtor
dll_export CCspellpage_setup  # 0
dll_export CCspellpage_control  # 1
dll_export CCspellpage_update  # 2
dll_export CCspellpage_print  # 3
dll_export CCspellpage_free  # 4
dll_export CCspellpage_getModelFlags  # 5
dll_export CCspellpage_getStateSize  # 6
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import objDrawModel, 0x14
got_import objFreeObjectType, 0x18
got_import bitTableSet, 0x1C
got_import D_8008C958, 0x20
got_import gDLL_hud, 0x24
dll_gp_relocs
    .word CCspellpage_setup
    .word CCspellpage_print
    .word CCspellpage_free
    .word CCspellpage_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel CCspellpage_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CCspellpage_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CCspellpage_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $a2, 0x28($sp)
/* 002C */ or     $a2, $a1, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x24($sp)
/* 003C */ lbu    $t6, 0x1A($a2)
/* 0040 */ lw     $t2, GOT_text($gp)
/* 0044 */ addiu  $a1, $zero, 0x5
/* 0048 */ sll    $t7, $t6, 8
/* 004C */ sh     $t7, 0x0($a0)
/* 0050 */ lbu    $t8, 0x19($a2)
/* 0054 */ addiu  $t2, $t2, %lo(CCspellpage_seqCallback)
/* 0058 */ sll    $t9, $t8, 8
/* 005C */ sh     $t9, 0x2($a0)
/* 0060 */ lbu    $t0, 0x18($a2)
/* 0064 */ sw     $t2, 0xBC($a0)
/* 0068 */ sll    $t1, $t0, 8
/* 006C */ sh     $t1, 0x4($a0)
/* 0070 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0074 */ jalr   $t9
/* 0078 */ nop
/* 007C */ lw     $gp, 0x18($sp)
/* 0080 */ lw     $ra, 0x1C($sp)
/* 0084 */ addiu  $sp, $sp, 0x20
/* 0088 */ jr     $ra
/* 008C */ nop

# export 1
glabel CCspellpage_control
/* 0090 */ sw     $a0, 0x0($sp)
/* 0094 */ jr     $ra
/* 0098 */ nop

# export 2
glabel CCspellpage_update
/* 009C */ sw     $a0, 0x0($sp)
/* 00A0 */ jr     $ra
/* 00A4 */ nop

# export 3
glabel CCspellpage_print
/* 00A8 */ lui    $gp, 0x0
/* 00AC */ ori    $gp, $gp, 0x0
/* 00B0 */ nop
/* 00B4 */ addiu  $sp, $sp, -0x28
/* 00B8 */ sw     $ra, 0x24($sp)
/* 00BC */ sw     $gp, 0x20($sp)
/* 00C0 */ lb     $t6, 0x3F($sp)
/* 00C4 */ lw     $t7, 0x38($sp)
/* 00C8 */ lui    $at, 0x3F80
/* 00CC */ beql   $t6, $zero, .LF0
/* 00D0 */ lw     $ra, 0x24($sp)
/* 00D4 */ lw     $t9, GOT_objDrawModel($gp)
/* 00D8 */ mtc1   $at, $f18
/* 00DC */ sw     $t7, 0x10($sp)
/* 00E0 */ jalr   $t9
/* 00E4 */ swc1   $f18, 0x14($sp)
/* 00E8 */ lw     $gp, 0x20($sp)
/* 00EC */ lw     $ra, 0x24($sp)
.LF0:
/* 00F0 */ addiu  $sp, $sp, 0x28
/* 00F4 */ jr     $ra
/* 00F8 */ nop

# export 4
glabel CCspellpage_free
/* 00FC */ lui    $gp, 0x0
/* 0100 */ ori    $gp, $gp, 0x0
/* 0104 */ nop
/* 0108 */ addiu  $sp, $sp, -0x20
/* 010C */ sw     $ra, 0x1C($sp)
/* 0110 */ sw     $gp, 0x18($sp)
/* 0114 */ sw     $a1, 0x24($sp)
/* 0118 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 011C */ addiu  $a1, $zero, 0x5
/* 0120 */ jalr   $t9
/* 0124 */ nop
/* 0128 */ lw     $gp, 0x18($sp)
/* 012C */ lw     $ra, 0x1C($sp)
/* 0130 */ addiu  $sp, $sp, 0x20
/* 0134 */ jr     $ra
/* 0138 */ nop

# export 5
glabel CCspellpage_getModelFlags
/* 013C */ sw     $a0, 0x0($sp)
/* 0140 */ or     $v0, $zero, $zero
/* 0144 */ jr     $ra
/* 0148 */ nop

# export 6
glabel CCspellpage_getStateSize
/* 014C */ sw     $a0, 0x0($sp)
/* 0150 */ sw     $a1, 0x4($sp)
/* 0154 */ or     $v0, $zero, $zero
/* 0158 */ jr     $ra
/* 015C */ nop

# Event 1 sets bit 0x1D7 and shows hud item 0x1D for 100 ticks.
glabel CCspellpage_seqCallback
/* 0160 */ lui    $gp, 0x0
/* 0164 */ ori    $gp, $gp, 0x0
/* 0168 */ nop
/* 016C */ addiu  $sp, $sp, -0x38
/* 0170 */ sw     $s3, 0x2C($sp)
/* 0174 */ or     $s3, $a2, $zero
/* 0178 */ sw     $ra, 0x34($sp)
/* 017C */ sw     $gp, 0x30($sp)
/* 0180 */ sw     $s2, 0x28($sp)
/* 0184 */ sw     $s1, 0x24($sp)
/* 0188 */ sw     $s0, 0x20($sp)
/* 018C */ sdc1   $f20, 0x18($sp)
/* 0190 */ sw     $a0, 0x38($sp)
/* 0194 */ sw     $a1, 0x3C($sp)
/* 0198 */ sw     $a3, 0x44($sp)
/* 019C */ lbu    $v0, 0x98($s3)
/* 01A0 */ or     $s1, $zero, $zero
/* 01A4 */ or     $s0, $s3, $zero
/* 01A8 */ blez   $v0, .L1F4
/* 01AC */ lui    $at, 0x42C8
/* 01B0 */ mtc1   $at, $f20
/* 01B4 */ addiu  $s2, $zero, 0x1
.L1B8:
/* 01B8 */ lbu    $t6, 0x8E($s0)
/* 01BC */ addiu  $a0, $zero, 0x1D7
/* 01C0 */ bnel   $s2, $t6, .L1E8
/* 01C4 */ addiu  $s1, $s1, 0x1
/* 01C8 */ lw     $t9, GOT_bitTableSet($gp)
/* 01CC */ lw     $at, GOT_data($gp)
/* 01D0 */ addiu  $a1, $zero, 0x1
/* 01D4 */ jalr   $t9
/* 01D8 */ swc1   $f20, %lo(data_0)($at)
/* 01DC */ lw     $gp, 0x30($sp)
/* 01E0 */ lbu    $v0, 0x98($s3)
/* 01E4 */ addiu  $s1, $s1, 0x1
.L1E8:
/* 01E8 */ slt    $at, $s1, $v0
/* 01EC */ bnez   $at, .L1B8
/* 01F0 */ addiu  $s0, $s0, 0x1
.L1F4:
/* 01F4 */ lw     $at, GOT_data($gp)
/* 01F8 */ mtc1   $zero, $f6
/* 01FC */ lwc1   $f0, %lo(data_0)($at)
/* 0200 */ lw     $at, GOT_D_8008C958($gp)
/* 0204 */ lwc1   $f4, 0x0($at)
/* 0208 */ lw     $at, GOT_data($gp)
/* 020C */ sub.s  $f0, $f0, $f4
/* 0210 */ c.lt.s $f6, $f0
/* 0214 */ swc1   $f0, %lo(data_0)($at)
/* 0218 */ bc1fl  .L24C
/* 021C */ or     $v0, $zero, $zero
/* 0220 */ lw     $t7, GOT_gDLL_hud($gp)
/* 0224 */ addiu  $a0, $zero, 0x1D
/* 0228 */ addiu  $a1, $zero, 0x50
/* 022C */ lw     $t7, 0x0($t7)
/* 0230 */ addiu  $a2, $zero, 0x3C
/* 0234 */ lw     $t8, 0x0($t7)
/* 0238 */ lw     $t9, 0x34($t8)  # gDLL_hud[12]
/* 023C */ jalr   $t9
/* 0240 */ nop
/* 0244 */ lw     $gp, 0x30($sp)
/* 0248 */ or     $v0, $zero, $zero
.L24C:
/* 024C */ lw     $ra, 0x34($sp)
/* 0250 */ ldc1   $f20, 0x18($sp)
/* 0254 */ lw     $s0, 0x20($sp)
/* 0258 */ lw     $s1, 0x24($sp)
/* 025C */ lw     $s2, 0x28($sp)
/* 0260 */ lw     $s3, 0x2C($sp)
/* 0264 */ jr     $ra
/* 0268 */ addiu  $sp, $sp, 0x38
/* 026C */ nop

dll_data
data_0:
    .word 0x00000000  # 0f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
