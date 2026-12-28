# DLL 724 (id 0x8203): CCfireflyfind (objects: CCfireflyfind)
# text 0x390, rodata 0x30, data 0x0, bss 0x0
.include "dll.inc"

dll_header 11, 1, 0
dll_ctor   CCfireflyfind_ctor
dll_dtor   CCfireflyfind_dtor
dll_export CCfireflyfind_setup  # 0
dll_export CCfireflyfind_control  # 1
dll_export CCfireflyfind_update  # 2
dll_export CCfireflyfind_print  # 3
dll_export CCfireflyfind_free  # 4
dll_export CCfireflyfind_getModelFlags  # 5
dll_export CCfireflyfind_getStateSize  # 6
dll_export CCfireflyfind_kyteCommand  # 7
dll_export CCfireflyfind_emptyExport8  # 8
dll_export CCfireflyfind_kyteQuery  # 9
dll_export CCfireflyfind_getKyteTargetType  # 10
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import gDLL_walkgroups, 0x14
got_import objAddObjectType, 0x18
got_import bitTableSet, 0x1C
got_import objGetSidekick, 0x20
got_import gDLL_hud, 0x24
got_import objGetHit, 0x28
got_import gDLL_animseq, 0x2C
got_import objFreeObjectType, 0x30
dll_gp_relocs
    .word CCfireflyfind_setup
    .word CCfireflyfind_control
    .word CCfireflyfind_free
dll_data_relocs
dll_got_end

dll_text

glabel CCfireflyfind_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CCfireflyfind_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CCfireflyfind_setup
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
/* 0040 */ lw     $t9, GOT_bitTableGet($gp)
/* 0044 */ addiu  $a0, $zero, 0x3D3
/* 0048 */ lw     $t7, 0xB8($t6)
/* 004C */ jalr   $t9
/* 0050 */ sw     $t7, 0x24($sp)
/* 0054 */ beqz   $v0, .L68
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ lw     $t9, 0x24($sp)
/* 0060 */ addiu  $t8, $zero, 0x2
/* 0064 */ sb     $t8, 0x0($t9)
.L68:
/* 0068 */ lw     $t0, GOT_gDLL_walkgroups($gp)
/* 006C */ lw     $a0, 0x28($sp)
/* 0070 */ addiu  $a1, $zero, 0xAF
/* 0074 */ lw     $t0, 0x0($t0)
/* 0078 */ lw     $t1, 0x0($t0)
/* 007C */ lw     $t9, 0x34($t1)  # gDLL_walkgroups[12]
/* 0080 */ jalr   $t9
/* 0084 */ nop
/* 0088 */ lw     $t2, 0x24($sp)
/* 008C */ lw     $gp, 0x18($sp)
/* 0090 */ addiu  $a1, $zero, 0x30
/* 0094 */ sw     $v0, 0x4($t2)
/* 0098 */ lw     $t9, GOT_objAddObjectType($gp)
/* 009C */ lw     $a0, 0x28($sp)
/* 00A0 */ jalr   $t9
/* 00A4 */ nop
/* 00A8 */ lw     $gp, 0x18($sp)
/* 00AC */ lw     $ra, 0x1C($sp)
/* 00B0 */ addiu  $sp, $sp, 0x28
/* 00B4 */ jr     $ra
/* 00B8 */ nop

# export 1
glabel CCfireflyfind_control
/* 00BC */ lui    $gp, 0x0
/* 00C0 */ ori    $gp, $gp, 0x0
/* 00C4 */ nop
/* 00C8 */ addiu  $sp, $sp, -0x38
/* 00CC */ sw     $ra, 0x1C($sp)
/* 00D0 */ sw     $gp, 0x18($sp)
/* 00D4 */ sw     $a0, 0x38($sp)
/* 00D8 */ lw     $t6, 0x38($sp)
/* 00DC */ lw     $t9, GOT_bitTableGet($gp)
/* 00E0 */ addiu  $a0, $zero, 0x698
/* 00E4 */ lw     $t7, 0xB8($t6)
/* 00E8 */ jalr   $t9
/* 00EC */ sw     $t7, 0x34($sp)
/* 00F0 */ sltu   $a2, $zero, $v0
/* 00F4 */ beqz   $a2, .L114
/* 00F8 */ lw     $gp, 0x18($sp)
/* 00FC */ lw     $t9, GOT_bitTableGet($gp)
/* 0100 */ addiu  $a0, $zero, 0x145
/* 0104 */ jalr   $t9
/* 0108 */ nop
/* 010C */ lw     $gp, 0x18($sp)
/* 0110 */ sltu   $a2, $zero, $v0
.L114:
/* 0114 */ lw     $t9, GOT_bitTableGet($gp)
/* 0118 */ addiu  $a0, $zero, 0x46E
/* 011C */ sw     $a2, 0x24($sp)
/* 0120 */ jalr   $t9
/* 0124 */ nop
/* 0128 */ lw     $a2, 0x24($sp)
/* 012C */ lw     $gp, 0x18($sp)
/* 0130 */ addiu  $at, $zero, 0x64
/* 0134 */ beqz   $a2, .L170
/* 0138 */ nop
/* 013C */ addiu  $at, $zero, 0x64
/* 0140 */ beq    $v0, $at, .L194
/* 0144 */ addiu  $at, $zero, 0xAF
/* 0148 */ beql   $v0, $at, .L198
/* 014C */ lw     $t8, 0x34($sp)
/* 0150 */ lw     $t9, GOT_bitTableSet($gp)
/* 0154 */ addiu  $a0, $zero, 0x46E
/* 0158 */ addiu  $a1, $zero, 0x64
/* 015C */ jalr   $t9
/* 0160 */ sw     $a2, 0x24($sp)
/* 0164 */ lw     $gp, 0x18($sp)
/* 0168 */ b      .L194
/* 016C */ lw     $a2, 0x24($sp)
.L170:
/* 0170 */ bnel   $v0, $at, .L198
/* 0174 */ lw     $t8, 0x34($sp)
/* 0178 */ lw     $t9, GOT_bitTableSet($gp)
/* 017C */ addiu  $a0, $zero, 0x46E
/* 0180 */ addiu  $a1, $zero, 0x63
/* 0184 */ jalr   $t9
/* 0188 */ sw     $a2, 0x24($sp)
/* 018C */ lw     $gp, 0x18($sp)
/* 0190 */ lw     $a2, 0x24($sp)
.L194:
/* 0194 */ lw     $t8, 0x34($sp)
.L198:
/* 0198 */ addiu  $at, $zero, 0x1
/* 019C */ lbu    $v0, 0x0($t8)
/* 01A0 */ bnez   $v0, .L23C
/* 01A4 */ nop
/* 01A8 */ beqz   $a2, .L23C
/* 01AC */ nop
/* 01B0 */ lw     $t9, GOT_objGetSidekick($gp)
/* 01B4 */ jalr   $t9
/* 01B8 */ nop
/* 01BC */ beqz   $v0, .L298
/* 01C0 */ lw     $gp, 0x18($sp)
/* 01C4 */ lw     $t9, GOT_gDLL_hud($gp)
/* 01C8 */ sw     $v0, 0x30($sp)
/* 01CC */ addiu  $a0, $zero, 0x1
/* 01D0 */ lw     $t9, 0x0($t9)
/* 01D4 */ lw     $t0, 0x0($t9)
/* 01D8 */ lw     $t9, 0x20($t0)  # gDLL_hud[7]
/* 01DC */ jalr   $t9
/* 01E0 */ nop
/* 01E4 */ lw     $gp, 0x18($sp)
/* 01E8 */ beqz   $v0, .L218
/* 01EC */ lw     $a2, 0x30($sp)
/* 01F0 */ lw     $t9, GOT_bitTableSet($gp)
/* 01F4 */ addiu  $a0, $zero, 0x46E
/* 01F8 */ addiu  $a1, $zero, 0xAF
/* 01FC */ jalr   $t9
/* 0200 */ nop
/* 0204 */ lw     $t2, 0x34($sp)
/* 0208 */ lw     $gp, 0x18($sp)
/* 020C */ addiu  $t1, $zero, 0x1
/* 0210 */ b      .L298
/* 0214 */ sb     $t1, 0x0($t2)
.L218:
/* 0218 */ lw     $t3, 0x68($a2)
/* 021C */ or     $a0, $a2, $zero
/* 0220 */ addiu  $a1, $zero, 0x1
/* 0224 */ lw     $t4, 0x0($t3)
/* 0228 */ lw     $t9, 0x3C($t4)
/* 022C */ jalr   $t9
/* 0230 */ nop
/* 0234 */ b      .L298
/* 0238 */ lw     $gp, 0x18($sp)
.L23C:
/* 023C */ bne    $v0, $at, .L298
/* 0240 */ lw     $a0, 0x38($sp)
/* 0244 */ lw     $t9, GOT_objGetHit($gp)
/* 0248 */ or     $a1, $zero, $zero
/* 024C */ or     $a2, $zero, $zero
/* 0250 */ jalr   $t9
/* 0254 */ or     $a3, $zero, $zero
/* 0258 */ addiu  $at, $zero, 0x1A
/* 025C */ bne    $v0, $at, .L298
/* 0260 */ lw     $gp, 0x18($sp)
/* 0264 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 0268 */ or     $a0, $zero, $zero
/* 026C */ lw     $a1, 0x38($sp)
/* 0270 */ lw     $t5, 0x0($t5)
/* 0274 */ addiu  $a2, $zero, -0x1
/* 0278 */ lw     $t6, 0x0($t5)
/* 027C */ lw     $t9, 0x48($t6)  # gDLL_animseq[17]
/* 0280 */ jalr   $t9
/* 0284 */ nop
/* 0288 */ lw     $t8, 0x34($sp)
/* 028C */ lw     $gp, 0x18($sp)
/* 0290 */ addiu  $t7, $zero, 0x2
/* 0294 */ sb     $t7, 0x0($t8)
.L298:
/* 0298 */ lw     $ra, 0x1C($sp)
/* 029C */ addiu  $sp, $sp, 0x38
/* 02A0 */ jr     $ra
/* 02A4 */ nop

# export 2
glabel CCfireflyfind_update
/* 02A8 */ sw     $a0, 0x0($sp)
/* 02AC */ jr     $ra
/* 02B0 */ nop

# export 3
glabel CCfireflyfind_print
/* 02B4 */ sw     $a0, 0x0($sp)
/* 02B8 */ sw     $a1, 0x4($sp)
/* 02BC */ sw     $a2, 0x8($sp)
/* 02C0 */ sw     $a3, 0xC($sp)
/* 02C4 */ jr     $ra
/* 02C8 */ nop

# always 0
# export 7
glabel CCfireflyfind_kyteCommand
/* 02CC */ sw     $a0, 0x0($sp)
/* 02D0 */ sw     $a1, 0x4($sp)
/* 02D4 */ or     $v0, $zero, $zero
/* 02D8 */ jr     $ra
/* 02DC */ nop

# returns 0
# export 8
glabel CCfireflyfind_emptyExport8
/* 02E0 */ sw     $a0, 0x0($sp)
/* 02E4 */ sw     $a1, 0x4($sp)
/* 02E8 */ sw     $a2, 0x8($sp)
/* 02EC */ or     $v0, $zero, $zero
/* 02F0 */ jr     $ra
/* 02F4 */ nop

# export 4
glabel CCfireflyfind_free
/* 02F8 */ lui    $gp, 0x0
/* 02FC */ ori    $gp, $gp, 0x0
/* 0300 */ nop
/* 0304 */ addiu  $sp, $sp, -0x20
/* 0308 */ sw     $ra, 0x1C($sp)
/* 030C */ sw     $gp, 0x18($sp)
/* 0310 */ sw     $a1, 0x24($sp)
/* 0314 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0318 */ addiu  $a1, $zero, 0x30
/* 031C */ jalr   $t9
/* 0320 */ nop
/* 0324 */ lw     $gp, 0x18($sp)
/* 0328 */ lw     $ra, 0x1C($sp)
/* 032C */ addiu  $sp, $sp, 0x20
/* 0330 */ jr     $ra
/* 0334 */ nop

# export 5
glabel CCfireflyfind_getModelFlags
/* 0338 */ sw     $a0, 0x0($sp)
/* 033C */ or     $v0, $zero, $zero
/* 0340 */ jr     $ra
/* 0344 */ nop

# export 6
glabel CCfireflyfind_getStateSize
/* 0348 */ sw     $a0, 0x0($sp)
/* 034C */ sw     $a1, 0x4($sp)
/* 0350 */ addiu  $v0, $zero, 0x8
/* 0354 */ jr     $ra
/* 0358 */ nop

# always 0
# export 9
glabel CCfireflyfind_kyteQuery
/* 035C */ sw     $a0, 0x0($sp)
/* 0360 */ sw     $a1, 0x4($sp)
/* 0364 */ sw     $a2, 0x8($sp)
/* 0368 */ or     $v0, $zero, $zero
/* 036C */ jr     $ra
/* 0370 */ nop

# 1: target for the find command
# export 10
glabel CCfireflyfind_getKyteTargetType
/* 0374 */ sw     $a0, 0x0($sp)
/* 0378 */ addiu  $v0, $zero, 0x1
/* 037C */ jr     $ra
/* 0380 */ nop
/* 0384 */ nop
/* 0388 */ nop
/* 038C */ nop

dll_rodata
ro_0:
    .asciz "getting kyte in\n"
    .balign 4
    .asciz "getting kyte out\n"
    .balign 4
    .word 0x00000000
    .word 0x00000000
