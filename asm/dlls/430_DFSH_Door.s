# DLL 430 (id 0x80DD): DFSH_Door (objects: DFSH_Door2Speci, DFSH_Door3Speci, DFSH_Door4Speci)
# text 0x300, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DFSH_Door_ctor
dll_dtor   DFSH_Door_dtor
dll_export DFSH_Door_setup  # 0
dll_export DFSH_Door_control  # 1
dll_export DFSH_Door_update  # 2
dll_export DFSH_Door_print  # 3
dll_export DFSH_Door_free  # 4
dll_export DFSH_Door_getModelFlags  # 5
dll_export DFSH_Door_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objFindTexture, 0x14
got_import objDrawModel, 0x18
got_import D_8008C950, 0x1C
got_import sinCosF_B, 0x20
dll_gp_relocs
    .word DFSH_Door_setup
    .word DFSH_Door_print
    .word DFSH_Door_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel DFSH_Door_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFSH_Door_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFSH_Door_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a2, 0x30($sp)
/* 0034 */ or     $a3, $a0, $zero
/* 0038 */ lw     $t6, GOT_text($gp)
/* 003C */ lw     $v1, 0xB8($a3)
/* 0040 */ addiu  $t6, $t6, %lo(DFSH_Door_seqCallback)
/* 0044 */ sw     $t6, 0xBC($a3)
/* 0048 */ lw     $t9, GOT_bitTableGet($gp)
/* 004C */ lh     $a0, 0x22($a1)
/* 0050 */ sw     $a3, 0x28($sp)
/* 0054 */ jalr   $t9
/* 0058 */ sw     $v1, 0x24($sp)
/* 005C */ lw     $gp, 0x18($sp)
/* 0060 */ lw     $v1, 0x24($sp)
/* 0064 */ beqz   $v0, .L78
/* 0068 */ lw     $a3, 0x28($sp)
/* 006C */ addiu  $t7, $zero, 0x2
/* 0070 */ b      .L7C
/* 0074 */ sb     $t7, 0x3($v1)
.L78:
/* 0078 */ sb     $zero, 0x3($v1)
.L7C:
/* 007C */ lw     $t9, GOT_objFindTexture($gp)
/* 0080 */ or     $a0, $a3, $zero
/* 0084 */ or     $a1, $zero, $zero
/* 0088 */ or     $a2, $zero, $zero
/* 008C */ jalr   $t9
/* 0090 */ sw     $v1, 0x24($sp)
/* 0094 */ lw     $gp, 0x18($sp)
/* 0098 */ beqz   $v0, .LC0
/* 009C */ lw     $v1, 0x24($sp)
/* 00A0 */ lbu    $t8, 0x3($v1)
/* 00A4 */ addiu  $at, $zero, 0x2
/* 00A8 */ bnel   $t8, $at, .LC0
/* 00AC */ sw     $zero, 0x0($v0)
/* 00B0 */ addiu  $t9, $zero, 0x1
/* 00B4 */ b      .LC0
/* 00B8 */ sw     $t9, 0x0($v0)
/* 00BC */ sw     $zero, 0x0($v0)
.LC0:
/* 00C0 */ sh     $zero, 0x0($v1)
/* 00C4 */ lw     $ra, 0x1C($sp)
/* 00C8 */ addiu  $sp, $sp, 0x28
/* 00CC */ jr     $ra
/* 00D0 */ nop

# export 1
glabel DFSH_Door_control
/* 00D4 */ sw     $a0, 0x0($sp)
/* 00D8 */ jr     $ra
/* 00DC */ nop

# export 2
glabel DFSH_Door_update
/* 00E0 */ sw     $a0, 0x0($sp)
/* 00E4 */ jr     $ra
/* 00E8 */ nop

# export 3
glabel DFSH_Door_print
/* 00EC */ lui    $gp, 0x0
/* 00F0 */ ori    $gp, $gp, 0x0
/* 00F4 */ nop
/* 00F8 */ addiu  $sp, $sp, -0x28
/* 00FC */ sw     $ra, 0x24($sp)
/* 0100 */ sw     $gp, 0x20($sp)
/* 0104 */ lb     $t6, 0x3F($sp)
/* 0108 */ lw     $t7, 0x38($sp)
/* 010C */ lui    $at, 0x3F80
/* 0110 */ beql   $t6, $zero, .L134
/* 0114 */ lw     $ra, 0x24($sp)
/* 0118 */ lw     $t9, GOT_objDrawModel($gp)
/* 011C */ mtc1   $at, $f18
/* 0120 */ sw     $t7, 0x10($sp)
/* 0124 */ jalr   $t9
/* 0128 */ swc1   $f18, 0x14($sp)
/* 012C */ lw     $gp, 0x20($sp)
/* 0130 */ lw     $ra, 0x24($sp)
.L134:
/* 0134 */ addiu  $sp, $sp, 0x28
/* 0138 */ jr     $ra
/* 013C */ nop

# export 4
glabel DFSH_Door_free
/* 0140 */ sw     $a0, 0x0($sp)
/* 0144 */ sw     $a1, 0x4($sp)
/* 0148 */ jr     $ra
/* 014C */ nop

# export 5
glabel DFSH_Door_getModelFlags
/* 0150 */ sw     $a0, 0x0($sp)
/* 0154 */ or     $v0, $zero, $zero
/* 0158 */ jr     $ra
/* 015C */ nop

# export 6
glabel DFSH_Door_getStateSize
/* 0160 */ sw     $a0, 0x0($sp)
/* 0164 */ sw     $a1, 0x4($sp)
/* 0168 */ addiu  $v0, $zero, 0x6
/* 016C */ jr     $ra
/* 0170 */ nop

# Fades the symbol in when the bit is set, then lets it pulse.
glabel DFSH_Door_seqCallback
/* 0174 */ lui    $gp, 0x0
/* 0178 */ ori    $gp, $gp, 0x0
/* 017C */ nop
/* 0180 */ addiu  $sp, $sp, -0x30
/* 0184 */ sw     $ra, 0x1C($sp)
/* 0188 */ sw     $gp, 0x18($sp)
/* 018C */ sw     $a1, 0x34($sp)
/* 0190 */ sw     $a2, 0x38($sp)
/* 0194 */ sw     $a3, 0x3C($sp)
/* 0198 */ lw     $a3, 0xB8($a0)
/* 019C */ lw     $v1, 0x4C($a0)
/* 01A0 */ addiu  $at, $zero, 0x1
/* 01A4 */ lbu    $v0, 0x3($a3)
/* 01A8 */ beqz   $v0, .L1C8
/* 01AC */ nop
/* 01B0 */ beq    $v0, $at, .L1F4
/* 01B4 */ addiu  $at, $zero, 0x2
/* 01B8 */ beq    $v0, $at, .L248
/* 01BC */ nop
/* 01C0 */ b      .L248
/* 01C4 */ nop
.L1C8:
/* 01C8 */ lw     $t9, GOT_bitTableGet($gp)
/* 01CC */ lh     $a0, 0x22($v1)
/* 01D0 */ sw     $a3, 0x24($sp)
/* 01D4 */ jalr   $t9
/* 01D8 */ nop
/* 01DC */ lw     $gp, 0x18($sp)
/* 01E0 */ beqz   $v0, .L2E0
/* 01E4 */ lw     $a3, 0x24($sp)
/* 01E8 */ addiu  $t6, $zero, 0x1
/* 01EC */ b      .L2E0
/* 01F0 */ sb     $t6, 0x3($a3)
.L1F4:
/* 01F4 */ lw     $t9, GOT_objFindTexture($gp)
/* 01F8 */ or     $a1, $zero, $zero
/* 01FC */ or     $a2, $zero, $zero
/* 0200 */ jalr   $t9
/* 0204 */ sw     $a3, 0x24($sp)
/* 0208 */ lw     $gp, 0x18($sp)
/* 020C */ beqz   $v0, .L2E0
/* 0210 */ lw     $a3, 0x24($sp)
/* 0214 */ lw     $t8, GOT_D_8008C950($gp)
/* 0218 */ lw     $t7, 0x0($v0)
/* 021C */ addiu  $t0, $zero, 0x2
/* 0220 */ lbu    $t8, 0x0($t8)
/* 0224 */ sll    $t9, $t8, 4
/* 0228 */ addu   $v1, $t7, $t9
/* 022C */ slti   $at, $v1, 0x101
/* 0230 */ bnez   $at, .L240
/* 0234 */ nop
/* 0238 */ addiu  $v1, $zero, 0x100
/* 023C */ sb     $t0, 0x3($a3)
.L240:
/* 0240 */ b      .L2E0
/* 0244 */ sw     $v1, 0x0($v0)
.L248:
/* 0248 */ lw     $t9, GOT_objFindTexture($gp)
/* 024C */ or     $a1, $zero, $zero
/* 0250 */ or     $a2, $zero, $zero
/* 0254 */ jalr   $t9
/* 0258 */ sw     $a3, 0x24($sp)
/* 025C */ lw     $gp, 0x18($sp)
/* 0260 */ beqz   $v0, .L2E0
/* 0264 */ lw     $a3, 0x24($sp)
/* 0268 */ lw     $t2, GOT_D_8008C950($gp)
/* 026C */ lhu    $t1, 0x0($a3)
/* 0270 */ lbu    $t2, 0x0($t2)
/* 0274 */ sll    $t3, $t2, 2
/* 0278 */ subu   $t3, $t3, $t2
/* 027C */ sll    $t3, $t3, 3
/* 0280 */ addu   $t3, $t3, $t2
/* 0284 */ sll    $t3, $t3, 5
/* 0288 */ addu   $t4, $t1, $t3
/* 028C */ sh     $t4, 0x0($a3)
/* 0290 */ lw     $t9, GOT_sinCosF_B($gp)
/* 0294 */ lh     $a0, 0x0($a3)
/* 0298 */ sw     $v0, 0x2C($sp)
/* 029C */ jalr   $t9
/* 02A0 */ nop
/* 02A4 */ lui    $at, 0x3F80
/* 02A8 */ mtc1   $at, $f4
/* 02AC */ lui    $at, 0x4248
/* 02B0 */ mtc1   $at, $f8
/* 02B4 */ sub.s  $f6, $f4, $f0
/* 02B8 */ lui    $at, 0x4380
/* 02BC */ mtc1   $at, $f16
/* 02C0 */ lw     $v1, 0x2C($sp)
/* 02C4 */ mul.s  $f10, $f6, $f8
/* 02C8 */ lw     $gp, 0x18($sp)
/* 02CC */ sub.s  $f18, $f16, $f10
/* 02D0 */ trunc.w.s $f4, $f18
/* 02D4 */ mfc1   $t6, $f4
/* 02D8 */ nop
/* 02DC */ sw     $t6, 0x0($v1)
.L2E0:
/* 02E0 */ or     $v0, $zero, $zero
/* 02E4 */ lw     $ra, 0x1C($sp)
/* 02E8 */ addiu  $sp, $sp, 0x30
/* 02EC */ jr     $ra
/* 02F0 */ nop
/* 02F4 */ nop
/* 02F8 */ nop
/* 02FC */ nop
