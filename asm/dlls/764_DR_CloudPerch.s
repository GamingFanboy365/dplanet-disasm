# DLL 764 (id 0x822B): DR_CloudPerch (objects: DR_CloudPerch)
# text 0x360, rodata 0x30, data 0x0, bss 0x0
.include "dll.inc"

dll_header 9, 1, 0
dll_ctor   DR_CloudPerch_ctor
dll_dtor   DR_CloudPerch_dtor
dll_export DR_CloudPerch_setup  # 0
dll_export DR_CloudPerch_control  # 1
dll_export DR_CloudPerch_update  # 2
dll_export DR_CloudPerch_print  # 3
dll_export DR_CloudPerch_free  # 4
dll_export DR_CloudPerch_getModelFlags  # 5
dll_export DR_CloudPerch_getStateSize  # 6
dll_export DR_CloudPerch_callCloudRunner  # 7
dll_export DR_CloudPerch_land  # 8
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import mathSinF, 0x14
got_import mathCosF, 0x18
got_import bitTableGet, 0x1C
got_import gDLL_gameplay, 0x20
got_import objFreeObjectType, 0x24
got_import bitTableSet, 0x28
got_import gDLL_animseq, 0x2C
dll_gp_relocs
    .word DR_CloudPerch_setup
    .word DR_CloudPerch_free
    .word DR_CloudPerch_land
    .word DR_CloudPerch_callCloudRunner
dll_data_relocs
dll_got_end

dll_text

glabel DR_CloudPerch_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DR_CloudPerch_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DR_CloudPerch_setup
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
/* 0040 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0044 */ or     $a0, $s0, $zero
/* 0048 */ addiu  $a1, $zero, 0x15
/* 004C */ jalr   $t9
/* 0050 */ nop
/* 0054 */ lw     $gp, 0x18($sp)
/* 0058 */ or     $a0, $s0, $zero
/* 005C */ addiu  $a1, $zero, 0x3B
/* 0060 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0064 */ jalr   $t9
/* 0068 */ nop
/* 006C */ lw     $t6, 0x2C($sp)
/* 0070 */ lw     $gp, 0x18($sp)
/* 0074 */ lw     $v0, 0xB8($s0)
/* 0078 */ lb     $t7, 0x18($t6)
/* 007C */ sll    $t8, $t7, 8
/* 0080 */ sh     $t8, 0x0($s0)
/* 0084 */ lw     $t9, GOT_mathSinF($gp)
/* 0088 */ lh     $a0, 0x0($s0)
/* 008C */ sw     $v0, 0x24($sp)
/* 0090 */ jalr   $t9
/* 0094 */ nop
/* 0098 */ lw     $v0, 0x24($sp)
/* 009C */ lw     $gp, 0x18($sp)
/* 00A0 */ mtc1   $zero, $f4
/* 00A4 */ swc1   $f0, 0x0($v0)
/* 00A8 */ swc1   $f4, 0x4($v0)
/* 00AC */ lw     $t9, GOT_mathCosF($gp)
/* 00B0 */ lh     $a0, 0x0($s0)
/* 00B4 */ jalr   $t9
/* 00B8 */ nop
/* 00BC */ lw     $v0, 0x24($sp)
/* 00C0 */ lw     $gp, 0x18($sp)
/* 00C4 */ addiu  $a0, $zero, 0x7A9
/* 00C8 */ swc1   $f0, 0x8($v0)
/* 00CC */ lwc1   $f8, 0xC($s0)
/* 00D0 */ lwc1   $f6, 0x0($v0)
/* 00D4 */ lwc1   $f18, 0x10($s0)
/* 00D8 */ lwc1   $f16, 0x4($v0)
/* 00DC */ mul.s  $f10, $f6, $f8
/* 00E0 */ lwc1   $f8, 0x14($s0)
/* 00E4 */ mul.s  $f4, $f16, $f18
/* 00E8 */ add.s  $f6, $f10, $f4
/* 00EC */ mul.s  $f16, $f8, $f0
/* 00F0 */ add.s  $f18, $f16, $f6
/* 00F4 */ neg.s  $f10, $f18
/* 00F8 */ swc1   $f10, 0xC($v0)
/* 00FC */ lhu    $t9, 0xB0($s0)
/* 0100 */ ori    $t0, $t9, 0xE000
/* 0104 */ sh     $t0, 0xB0($s0)
/* 0108 */ lw     $t9, GOT_bitTableGet($gp)
/* 010C */ jalr   $t9
/* 0110 */ nop
/* 0114 */ lw     $t1, 0x2C($sp)
/* 0118 */ lw     $gp, 0x18($sp)
/* 011C */ lb     $t2, 0x19($t1)
/* 0120 */ bnel   $v0, $t2, .L154
/* 0124 */ lw     $ra, 0x1C($sp)
/* 0128 */ lw     $t3, GOT_gDLL_gameplay($gp)
/* 012C */ lb     $a0, 0xAC($s0)
/* 0130 */ addiu  $a1, $zero, 0xC
/* 0134 */ lw     $t3, 0x0($t3)
/* 0138 */ addiu  $a2, $zero, 0x1
/* 013C */ lw     $t4, 0x0($t3)
/* 0140 */ lw     $t9, 0x50($t4)  # gDLL_gameplay[19]
/* 0144 */ jalr   $t9
/* 0148 */ nop
/* 014C */ lw     $gp, 0x18($sp)
/* 0150 */ lw     $ra, 0x1C($sp)
.L154:
/* 0154 */ lw     $s0, 0x14($sp)
/* 0158 */ addiu  $sp, $sp, 0x28
/* 015C */ jr     $ra
/* 0160 */ nop

# export 1
glabel DR_CloudPerch_control
/* 0164 */ sw     $a0, 0x0($sp)
/* 0168 */ jr     $ra
/* 016C */ nop

# export 2
glabel DR_CloudPerch_update
/* 0170 */ sw     $a0, 0x0($sp)
/* 0174 */ jr     $ra
/* 0178 */ nop

# export 3
glabel DR_CloudPerch_print
/* 017C */ sw     $a0, 0x0($sp)
/* 0180 */ sw     $a1, 0x4($sp)
/* 0184 */ sw     $a2, 0x8($sp)
/* 0188 */ sw     $a3, 0xC($sp)
/* 018C */ jr     $ra
/* 0190 */ nop

# export 4
glabel DR_CloudPerch_free
/* 0194 */ lui    $gp, 0x0
/* 0198 */ ori    $gp, $gp, 0x0
/* 019C */ nop
/* 01A0 */ addiu  $sp, $sp, -0x20
/* 01A4 */ sw     $ra, 0x1C($sp)
/* 01A8 */ sw     $gp, 0x18($sp)
/* 01AC */ sw     $a0, 0x20($sp)
/* 01B0 */ sw     $a1, 0x24($sp)
/* 01B4 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 01B8 */ lw     $a0, 0x20($sp)
/* 01BC */ addiu  $a1, $zero, 0x15
/* 01C0 */ jalr   $t9
/* 01C4 */ nop
/* 01C8 */ lw     $gp, 0x18($sp)
/* 01CC */ lw     $a0, 0x20($sp)
/* 01D0 */ addiu  $a1, $zero, 0x3B
/* 01D4 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 01D8 */ jalr   $t9
/* 01DC */ nop
/* 01E0 */ lw     $gp, 0x18($sp)
/* 01E4 */ lw     $ra, 0x1C($sp)
/* 01E8 */ addiu  $sp, $sp, 0x20
/* 01EC */ jr     $ra
/* 01F0 */ nop

# export 5
glabel DR_CloudPerch_getModelFlags
/* 01F4 */ sw     $a0, 0x0($sp)
/* 01F8 */ or     $v0, $zero, $zero
/* 01FC */ jr     $ra
/* 0200 */ nop

# export 6
glabel DR_CloudPerch_getStateSize
/* 0204 */ sw     $a0, 0x0($sp)
/* 0208 */ sw     $a1, 0x4($sp)
/* 020C */ addiu  $v0, $zero, 0x10
/* 0210 */ jr     $ra
/* 0214 */ nop

# called by the CloudRunner: stores the perch number in 0x7A9, plays sequence 1
# export 8
glabel DR_CloudPerch_land
/* 0218 */ lui    $gp, 0x0
/* 021C */ ori    $gp, $gp, 0x0
/* 0220 */ nop
/* 0224 */ addiu  $sp, $sp, -0x20
/* 0228 */ sw     $ra, 0x1C($sp)
/* 022C */ sw     $gp, 0x18($sp)
/* 0230 */ sw     $a0, 0x20($sp)
/* 0234 */ lw     $t6, 0x20($sp)
/* 0238 */ lw     $t9, GOT_bitTableSet($gp)
/* 023C */ addiu  $a0, $zero, 0x7A9
/* 0240 */ lw     $v0, 0x4C($t6)
/* 0244 */ jalr   $t9
/* 0248 */ lb     $a1, 0x19($v0)
/* 024C */ lw     $gp, 0x18($sp)
/* 0250 */ addiu  $a0, $zero, 0x1
/* 0254 */ lw     $a1, 0x20($sp)
/* 0258 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 025C */ addiu  $a2, $zero, -0x1
/* 0260 */ lw     $t7, 0x0($t7)
/* 0264 */ lw     $t8, 0x0($t7)
/* 0268 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 026C */ jalr   $t9
/* 0270 */ nop
/* 0274 */ lw     $gp, 0x18($sp)
/* 0278 */ or     $v0, $zero, $zero
/* 027C */ lw     $ra, 0x1C($sp)
/* 0280 */ addiu  $sp, $sp, 0x20
/* 0284 */ jr     $ra
/* 0288 */ nop

# if its bit is set: loads the CloudRunner's object group and plays sequence 2
# export 7
glabel DR_CloudPerch_callCloudRunner
/* 028C */ lui    $gp, 0x0
/* 0290 */ ori    $gp, $gp, 0x0
/* 0294 */ nop
/* 0298 */ addiu  $sp, $sp, -0x28
/* 029C */ sw     $ra, 0x1C($sp)
/* 02A0 */ sw     $gp, 0x18($sp)
/* 02A4 */ sw     $a0, 0x28($sp)
/* 02A8 */ lw     $t6, 0x28($sp)
/* 02AC */ lw     $t9, GOT_bitTableGet($gp)
/* 02B0 */ lw     $v1, 0x4C($t6)
/* 02B4 */ lh     $a0, 0x1E($v1)
/* 02B8 */ jalr   $t9
/* 02BC */ sw     $v1, 0x24($sp)
/* 02C0 */ lw     $gp, 0x18($sp)
/* 02C4 */ bnez   $v0, .L2D4
/* 02C8 */ lw     $v1, 0x24($sp)
/* 02CC */ b      .L344
/* 02D0 */ or     $v0, $zero, $zero
.L2D4:
/* 02D4 */ lw     $t9, GOT_bitTableSet($gp)
/* 02D8 */ addiu  $a0, $zero, 0x7A9
/* 02DC */ lb     $a1, 0x19($v1)
/* 02E0 */ jalr   $t9
/* 02E4 */ nop
/* 02E8 */ lw     $gp, 0x18($sp)
/* 02EC */ lw     $t7, 0x28($sp)
/* 02F0 */ addiu  $a1, $zero, 0xC
/* 02F4 */ lw     $t8, GOT_gDLL_gameplay($gp)
/* 02F8 */ addiu  $a2, $zero, 0x1
/* 02FC */ lb     $a0, 0xAC($t7)
/* 0300 */ lw     $t8, 0x0($t8)
/* 0304 */ lw     $t9, 0x0($t8)
/* 0308 */ lw     $t9, 0x50($t9)  # gDLL_gameplay[19]
/* 030C */ jalr   $t9
/* 0310 */ nop
/* 0314 */ lw     $gp, 0x18($sp)
/* 0318 */ addiu  $a0, $zero, 0x2
/* 031C */ lw     $a1, 0x28($sp)
/* 0320 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 0324 */ addiu  $a2, $zero, -0x1
/* 0328 */ lw     $t0, 0x0($t0)
/* 032C */ lw     $t1, 0x0($t0)
/* 0330 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 0334 */ jalr   $t9
/* 0338 */ nop
/* 033C */ lw     $gp, 0x18($sp)
/* 0340 */ addiu  $v0, $zero, 0x1
.L344:
/* 0344 */ lw     $ra, 0x1C($sp)
/* 0348 */ addiu  $sp, $sp, 0x28
/* 034C */ jr     $ra
/* 0350 */ nop
/* 0354 */ nop
/* 0358 */ nop
/* 035C */ nop

dll_rodata
ro_0:
    .asciz " Playing Sequence for Calling Dino "
    .balign 4
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
