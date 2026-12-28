# DLL 741 (id 0x8214): DR_CageControl (objects: DR_CageControl)
# text 0x3F0, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DR_CageControl_ctor
dll_dtor   DR_CageControl_dtor
dll_export DR_CageControl_setup  # 0
dll_export DR_CageControl_control  # 1
dll_export DR_CageControl_update  # 2
dll_export DR_CageControl_print  # 3
dll_export DR_CageControl_free  # 4
dll_export DR_CageControl_getModelFlags  # 5
dll_export DR_CageControl_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import gDLL_animseq, 0x14
got_import objDrawModel, 0x18
got_import gDLL_amsfx, 0x1C
dll_gp_relocs
    .word DR_CageControl_setup
    .word DR_CageControl_control
    .word DR_CageControl_print
    .word DR_CageControl_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel DR_CageControl_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DR_CageControl_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DR_CageControl_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ lw     $t6, GOT_text($gp)
/* 0040 */ lw     $v1, 0xB8($a2)
/* 0044 */ addiu  $t6, $t6, %lo(DR_CageControl_seqCallback)
/* 0048 */ sw     $t6, 0xBC($a2)
/* 004C */ lw     $t9, GOT_bitTableGet($gp)
/* 0050 */ lh     $a0, 0x1E($a1)
/* 0054 */ sw     $v1, 0x24($sp)
/* 0058 */ jalr   $t9
/* 005C */ nop
/* 0060 */ lw     $gp, 0x18($sp)
/* 0064 */ beqz   $v0, .L78
/* 0068 */ lw     $v1, 0x24($sp)
/* 006C */ addiu  $t7, $zero, 0x1
/* 0070 */ b      .L7C
/* 0074 */ sw     $t7, 0x4($v1)
.L78:
/* 0078 */ sw     $zero, 0x4($v1)
.L7C:
/* 007C */ lw     $ra, 0x1C($sp)
/* 0080 */ addiu  $sp, $sp, 0x28
/* 0084 */ jr     $ra
/* 0088 */ nop

# export 1
glabel DR_CageControl_control
/* 008C */ lui    $gp, 0x0
/* 0090 */ ori    $gp, $gp, 0x0
/* 0094 */ nop
/* 0098 */ addiu  $sp, $sp, -0x28
/* 009C */ sw     $ra, 0x1C($sp)
/* 00A0 */ sw     $gp, 0x18($sp)
/* 00A4 */ or     $a1, $a0, $zero
/* 00A8 */ lw     $v1, 0xB8($a1)
/* 00AC */ lw     $v0, 0x4C($a1)
/* 00B0 */ lw     $t6, 0x4($v1)
/* 00B4 */ bnez   $t6, .L110
/* 00B8 */ nop
/* 00BC */ lw     $t9, GOT_bitTableGet($gp)
/* 00C0 */ lh     $a0, 0x1E($v0)
/* 00C4 */ sw     $a1, 0x28($sp)
/* 00C8 */ jalr   $t9
/* 00CC */ sw     $v1, 0x20($sp)
/* 00D0 */ lw     $gp, 0x18($sp)
/* 00D4 */ lw     $v1, 0x20($sp)
/* 00D8 */ beqz   $v0, .L110
/* 00DC */ lw     $a1, 0x28($sp)
/* 00E0 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 00E4 */ addiu  $t7, $zero, 0x1
/* 00E8 */ sw     $t7, 0x4($v1)
/* 00EC */ lw     $t8, 0x0($t8)
/* 00F0 */ addiu  $a0, $zero, 0x2
/* 00F4 */ addiu  $a2, $zero, -0x1
/* 00F8 */ lw     $t9, 0x0($t8)
/* 00FC */ lw     $t9, 0x48($t9)  # gDLL_animseq[17]
/* 0100 */ jalr   $t9
/* 0104 */ nop
/* 0108 */ b      .L134
/* 010C */ lw     $gp, 0x18($sp)
.L110:
/* 0110 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 0114 */ lw     $a0, 0x4($v1)
/* 0118 */ addiu  $a2, $zero, -0x1
/* 011C */ lw     $t0, 0x0($t0)
/* 0120 */ lw     $t1, 0x0($t0)
/* 0124 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 0128 */ jalr   $t9
/* 012C */ nop
/* 0130 */ lw     $gp, 0x18($sp)
.L134:
/* 0134 */ lw     $ra, 0x1C($sp)
/* 0138 */ addiu  $sp, $sp, 0x28
/* 013C */ jr     $ra
/* 0140 */ nop

# export 2
glabel DR_CageControl_update
/* 0144 */ sw     $a0, 0x0($sp)
/* 0148 */ jr     $ra
/* 014C */ nop

# export 3
glabel DR_CageControl_print
/* 0150 */ lui    $gp, 0x0
/* 0154 */ ori    $gp, $gp, 0x0
/* 0158 */ nop
/* 015C */ addiu  $sp, $sp, -0x28
/* 0160 */ sw     $ra, 0x24($sp)
/* 0164 */ sw     $gp, 0x20($sp)
/* 0168 */ lb     $t6, 0x3F($sp)
/* 016C */ lw     $t7, 0x38($sp)
/* 0170 */ lui    $at, 0x3F80
/* 0174 */ beql   $t6, $zero, .L198
/* 0178 */ lw     $ra, 0x24($sp)
/* 017C */ lw     $t9, GOT_objDrawModel($gp)
/* 0180 */ mtc1   $at, $f18
/* 0184 */ sw     $t7, 0x10($sp)
/* 0188 */ jalr   $t9
/* 018C */ swc1   $f18, 0x14($sp)
/* 0190 */ lw     $gp, 0x20($sp)
/* 0194 */ lw     $ra, 0x24($sp)
.L198:
/* 0198 */ addiu  $sp, $sp, 0x28
/* 019C */ jr     $ra
/* 01A0 */ nop

# export 4
glabel DR_CageControl_free
/* 01A4 */ sw     $a0, 0x0($sp)
/* 01A8 */ sw     $a1, 0x4($sp)
/* 01AC */ jr     $ra
/* 01B0 */ nop

# export 5
glabel DR_CageControl_getModelFlags
/* 01B4 */ sw     $a0, 0x0($sp)
/* 01B8 */ or     $v0, $zero, $zero
/* 01BC */ jr     $ra
/* 01C0 */ nop

# export 6
glabel DR_CageControl_getStateSize
/* 01C4 */ sw     $a0, 0x0($sp)
/* 01C8 */ sw     $a1, 0x4($sp)
/* 01CC */ addiu  $v0, $zero, 0x4
/* 01D0 */ jr     $ra
/* 01D4 */ nop

# sequence callback: winch sounds while its bit is on, 4 ends when the cage is done
glabel DR_CageControl_seqCallback
/* 01D8 */ lui    $gp, 0x0
/* 01DC */ ori    $gp, $gp, 0x0
/* 01E0 */ nop
/* 01E4 */ addiu  $sp, $sp, -0x38
/* 01E8 */ sw     $a1, 0x3C($sp)
/* 01EC */ or     $a1, $a0, $zero
/* 01F0 */ sw     $ra, 0x34($sp)
/* 01F4 */ sw     $gp, 0x30($sp)
/* 01F8 */ sw     $s1, 0x2C($sp)
/* 01FC */ sw     $s0, 0x28($sp)
/* 0200 */ sw     $a0, 0x38($sp)
/* 0204 */ sw     $a2, 0x40($sp)
/* 0208 */ lw     $s0, 0xB8($a1)
/* 020C */ lw     $s1, 0x4C($a1)
/* 0210 */ lw     $v1, 0x4($s0)
/* 0214 */ sltiu  $t6, $v1, 0x1
/* 0218 */ beqz   $t6, .L3B0
/* 021C */ or     $v1, $t6, $zero
/* 0220 */ lw     $t9, GOT_bitTableGet($gp)
/* 0224 */ lh     $a0, 0x1E($s1)
/* 0228 */ sw     $a1, 0x38($sp)
/* 022C */ jalr   $t9
/* 0230 */ nop
/* 0234 */ beqz   $v0, .L270
/* 0238 */ lw     $gp, 0x30($sp)
/* 023C */ lw     $a0, 0x0($s0)
/* 0240 */ beqz   $a0, .L268
/* 0244 */ nop
/* 0248 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 024C */ lw     $t7, 0x0($t7)
/* 0250 */ lw     $t8, 0x0($t7)
/* 0254 */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 0258 */ jalr   $t9
/* 025C */ nop
/* 0260 */ lw     $gp, 0x30($sp)
/* 0264 */ sw     $zero, 0x0($s0)
.L268:
/* 0268 */ b      .L3D4
/* 026C */ addiu  $v0, $zero, 0x4
.L270:
/* 0270 */ lw     $t9, GOT_bitTableGet($gp)
/* 0274 */ lh     $a0, 0x20($s1)
/* 0278 */ jalr   $t9
/* 027C */ nop
/* 0280 */ lw     $t0, 0x8($s0)
/* 0284 */ lw     $gp, 0x30($sp)
/* 0288 */ srl    $t1, $t0, 31
/* 028C */ beq    $v0, $t1, .L37C
/* 0290 */ nop
/* 0294 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0298 */ sw     $zero, 0x10($sp)
/* 029C */ sw     $zero, 0x14($sp)
/* 02A0 */ lw     $t2, 0x0($t2)
/* 02A4 */ sw     $zero, 0x18($sp)
/* 02A8 */ lw     $a0, 0x38($sp)
/* 02AC */ lw     $t3, 0x0($t2)
/* 02B0 */ addiu  $a1, $zero, 0x86A
/* 02B4 */ addiu  $a2, $zero, 0x7F
/* 02B8 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 02BC */ or     $a3, $zero, $zero
/* 02C0 */ jalr   $t9
/* 02C4 */ nop
/* 02C8 */ lw     $gp, 0x30($sp)
/* 02CC */ sw     $zero, 0x10($sp)
/* 02D0 */ sw     $zero, 0x14($sp)
/* 02D4 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 02D8 */ sw     $zero, 0x18($sp)
/* 02DC */ lw     $a0, 0x38($sp)
/* 02E0 */ lw     $t4, 0x0($t4)
/* 02E4 */ addiu  $a1, $zero, 0x808
/* 02E8 */ addiu  $a2, $zero, 0x7F
/* 02EC */ lw     $t5, 0x0($t4)
/* 02F0 */ or     $a3, $zero, $zero
/* 02F4 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 02F8 */ jalr   $t9
/* 02FC */ nop
/* 0300 */ lw     $gp, 0x30($sp)
/* 0304 */ lh     $a0, 0x20($s1)
/* 0308 */ lw     $t9, GOT_bitTableGet($gp)
/* 030C */ jalr   $t9
/* 0310 */ nop
/* 0314 */ beqz   $v0, .L358
/* 0318 */ lw     $gp, 0x30($sp)
/* 031C */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0320 */ sw     $zero, 0x10($sp)
/* 0324 */ sw     $zero, 0x14($sp)
/* 0328 */ lw     $t6, 0x0($t6)
/* 032C */ sw     $zero, 0x18($sp)
/* 0330 */ lw     $a0, 0x38($sp)
/* 0334 */ lw     $t7, 0x0($t6)
/* 0338 */ addiu  $a1, $zero, 0x809
/* 033C */ addiu  $a2, $zero, 0x7F
/* 0340 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0344 */ or     $a3, $s0, $zero
/* 0348 */ jalr   $t9
/* 034C */ nop
/* 0350 */ b      .L37C
/* 0354 */ lw     $gp, 0x30($sp)
.L358:
/* 0358 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 035C */ lw     $a0, 0x0($s0)
/* 0360 */ lw     $t8, 0x0($t8)
/* 0364 */ lw     $t0, 0x0($t8)
/* 0368 */ lw     $t9, 0x1C($t0)  # gDLL_amsfx[6]
/* 036C */ jalr   $t9
/* 0370 */ nop
/* 0374 */ lw     $gp, 0x30($sp)
/* 0378 */ sw     $zero, 0x0($s0)
.L37C:
/* 037C */ lw     $t9, GOT_bitTableGet($gp)
/* 0380 */ lh     $a0, 0x20($s1)
/* 0384 */ jalr   $t9
/* 0388 */ nop
/* 038C */ lbu    $t4, 0x8($s0)
/* 0390 */ lw     $v1, 0x4($s0)
/* 0394 */ sll    $t3, $v0, 7
/* 0398 */ andi   $t5, $t4, 0xFF7F
/* 039C */ or     $t6, $t3, $t5
/* 03A0 */ lw     $gp, 0x30($sp)
/* 03A4 */ sltiu  $t7, $v1, 0x1
/* 03A8 */ or     $v1, $t7, $zero
/* 03AC */ sb     $t6, 0x8($s0)
.L3B0:
/* 03B0 */ beqz   $v1, .L3D4
/* 03B4 */ or     $v0, $v1, $zero
/* 03B8 */ lw     $t9, GOT_bitTableGet($gp)
/* 03BC */ lh     $a0, 0x20($s1)
/* 03C0 */ jalr   $t9
/* 03C4 */ nop
/* 03C8 */ sltiu  $t8, $v0, 0x1
/* 03CC */ or     $v0, $t8, $zero
/* 03D0 */ lw     $gp, 0x30($sp)
.L3D4:
/* 03D4 */ lw     $ra, 0x34($sp)
/* 03D8 */ lw     $s0, 0x28($sp)
/* 03DC */ lw     $s1, 0x2C($sp)
/* 03E0 */ jr     $ra
/* 03E4 */ addiu  $sp, $sp, 0x38
/* 03E8 */ nop
/* 03EC */ nop

dll_rodata
ro_0:
    .asciz " FIRING COLLAPSING SEQUENCE "
    .balign 4
