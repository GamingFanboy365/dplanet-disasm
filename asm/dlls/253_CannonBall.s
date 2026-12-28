# DLL 253 (id 0x802C): CannonBall (objects: CannonBall)
# text 0x390, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CannonBall_ctor
dll_dtor   CannonBall_dtor
dll_export CannonBall_setup  # 0
dll_export CannonBall_control  # 1
dll_export CannonBall_update  # 2
dll_export CannonBall_print  # 3
dll_export CannonBall_free  # 4
dll_export CannonBall_getModelFlags  # 5
dll_export CannonBall_getStateSize  # 6
dll_header_end

dll_got
got_import D_8008C958, 0x10
got_import D_8008C950, 0x14
got_import objFreeObject, 0x18
got_import objSetAttack, 0x1C
got_import gDLL_partfx, 0x20
got_import gDLL_amsfx, 0x24
got_import D_80092A70, 0x28
got_import D_80092A74, 0x2C
got_import objSendMessageToAll, 0x30
got_import objDrawModel, 0x34
got_import gDLL_expgfx, 0x38
dll_gp_relocs
    .word CannonBall_control
    .word CannonBall_print
    .word CannonBall_free
dll_data_relocs
dll_got_end

dll_text

glabel CannonBall_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CannonBall_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CannonBall_setup
/* 0018 */ sw     $a0, 0x0($sp)
/* 001C */ sw     $a1, 0x4($sp)
/* 0020 */ sw     $a2, 0x8($sp)
/* 0024 */ jr     $ra
/* 0028 */ nop

# export 1
glabel CannonBall_control
/* 002C */ lui    $gp, 0x0
/* 0030 */ ori    $gp, $gp, 0x0
/* 0034 */ nop
/* 0038 */ addiu  $sp, $sp, -0x40
/* 003C */ sw     $s0, 0x24($sp)
/* 0040 */ or     $s0, $a0, $zero
/* 0044 */ sw     $ra, 0x2C($sp)
/* 0048 */ sw     $gp, 0x28($sp)
/* 004C */ lw     $t6, 0xB8($s0)
/* 0050 */ addiu  $at, $zero, 0x1
/* 0054 */ addiu  $t8, $zero, 0x8
/* 0058 */ sw     $t6, 0x34($sp)
/* 005C */ lw     $t7, 0xE0($s0)
/* 0060 */ bnel   $t7, $at, .LA8
/* 0064 */ lwc1   $f0, 0xC($s0)
/* 0068 */ lw     $t9, 0x54($s0)
/* 006C */ lw     $v0, GOT_D_8008C958($gp)
/* 0070 */ lw     $at, GOT_ro($gp)
/* 0074 */ sh     $t8, 0x50($t9)
/* 0078 */ lwc1   $f6, 0x0($v0)
/* 007C */ lwc1   $f4, %lo(ro_0)($at)
/* 0080 */ lwc1   $f10, 0x28($s0)
/* 0084 */ lw     $at, GOT_ro($gp)
/* 0088 */ mul.s  $f8, $f4, $f6
/* 008C */ sub.s  $f16, $f10, $f8
/* 0090 */ swc1   $f16, 0x28($s0)
/* 0094 */ lwc1   $f18, 0x28($s0)
/* 0098 */ lwc1   $f4, %lo(ro_4)($at)
/* 009C */ mul.s  $f6, $f18, $f4
/* 00A0 */ swc1   $f6, 0x28($s0)
/* 00A4 */ lwc1   $f0, 0xC($s0)
.LA8:
/* 00A8 */ lwc1   $f2, 0x10($s0)
/* 00AC */ lwc1   $f12, 0x14($s0)
/* 00B0 */ lw     $v0, GOT_D_8008C958($gp)
/* 00B4 */ swc1   $f0, 0x80($s0)
/* 00B8 */ swc1   $f2, 0x84($s0)
/* 00BC */ swc1   $f12, 0x88($s0)
/* 00C0 */ lwc1   $f10, 0x24($s0)
/* 00C4 */ lwc1   $f8, 0x0($v0)
/* 00C8 */ lwc1   $f4, 0x28($s0)
/* 00CC */ lw     $t1, GOT_D_8008C950($gp)
/* 00D0 */ mul.s  $f16, $f10, $f8
/* 00D4 */ lw     $t0, 0xDC($s0)
/* 00D8 */ add.s  $f18, $f0, $f16
/* 00DC */ lwc1   $f16, 0x2C($s0)
/* 00E0 */ swc1   $f18, 0xC($s0)
/* 00E4 */ lwc1   $f6, 0x0($v0)
/* 00E8 */ mul.s  $f10, $f4, $f6
/* 00EC */ add.s  $f8, $f2, $f10
/* 00F0 */ swc1   $f8, 0x10($s0)
/* 00F4 */ lwc1   $f18, 0x0($v0)
/* 00F8 */ mul.s  $f4, $f16, $f18
/* 00FC */ add.s  $f6, $f12, $f4
/* 0100 */ swc1   $f6, 0x14($s0)
/* 0104 */ lbu    $t1, 0x0($t1)
/* 0108 */ subu   $t2, $t0, $t1
/* 010C */ bgez   $t2, .L128
/* 0110 */ sw     $t2, 0xDC($s0)
/* 0114 */ lw     $t9, GOT_objFreeObject($gp)
/* 0118 */ or     $a0, $s0, $zero
/* 011C */ jalr   $t9
/* 0120 */ nop
/* 0124 */ lw     $gp, 0x28($sp)
.L128:
/* 0128 */ lw     $t4, 0x34($sp)
/* 012C */ or     $a0, $s0, $zero
/* 0130 */ lh     $t5, 0x0($t4)
/* 0134 */ slti   $at, $t5, 0x10
/* 0138 */ bnel   $at, $zero, .L15C
/* 013C */ lw     $t6, 0xE0($s0)
/* 0140 */ lw     $t9, GOT_objSetAttack($gp)
/* 0144 */ addiu  $a1, $zero, 0x5
/* 0148 */ addiu  $a2, $zero, 0x1
/* 014C */ jalr   $t9
/* 0150 */ or     $a3, $zero, $zero
/* 0154 */ lw     $gp, 0x28($sp)
/* 0158 */ lw     $t6, 0xE0($s0)
.L15C:
/* 015C */ addiu  $at, $zero, 0x1
/* 0160 */ bnel   $t6, $at, .L2A0
/* 0164 */ lw     $t1, 0x34($sp)
/* 0168 */ lw     $t7, 0x54($s0)
/* 016C */ lb     $t8, 0x9D($t7)
/* 0170 */ beql   $t8, $zero, .L2A0
/* 0174 */ lw     $t1, 0x34($sp)
/* 0178 */ lw     $t0, GOT_gDLL_partfx($gp)
/* 017C */ addiu  $t9, $zero, -0x1
/* 0180 */ sw     $t9, 0x10($sp)
/* 0184 */ lw     $t0, 0x0($t0)
/* 0188 */ sw     $zero, 0x14($sp)
/* 018C */ or     $a0, $s0, $zero
/* 0190 */ lw     $t1, 0x0($t0)
/* 0194 */ addiu  $a1, $zero, 0x6
/* 0198 */ or     $a2, $zero, $zero
/* 019C */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 01A0 */ addiu  $a3, $zero, 0x1
/* 01A4 */ jalr   $t9
/* 01A8 */ nop
/* 01AC */ lw     $gp, 0x28($sp)
/* 01B0 */ sw     $zero, 0x10($sp)
/* 01B4 */ sw     $zero, 0x14($sp)
/* 01B8 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 01BC */ sw     $zero, 0x18($sp)
/* 01C0 */ or     $a0, $zero, $zero
/* 01C4 */ lw     $t2, 0x0($t2)
/* 01C8 */ addiu  $a1, $zero, 0x95
/* 01CC */ addiu  $a2, $zero, 0x7F
/* 01D0 */ lw     $t3, 0x0($t2)
/* 01D4 */ or     $a3, $zero, $zero
/* 01D8 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 01DC */ jalr   $t9
/* 01E0 */ nop
/* 01E4 */ lw     $gp, 0x28($sp)
/* 01E8 */ or     $a0, $s0, $zero
/* 01EC */ lw     $t9, GOT_objFreeObject($gp)
/* 01F0 */ jalr   $t9
/* 01F4 */ nop
/* 01F8 */ lw     $t4, 0xE0($s0)
/* 01FC */ addiu  $at, $zero, 0x1
/* 0200 */ lw     $gp, 0x28($sp)
/* 0204 */ bnel   $t4, $at, .L2A0
/* 0208 */ lw     $t1, 0x34($sp)
/* 020C */ lw     $at, GOT_D_80092A70($gp)
/* 0210 */ lwc1   $f10, 0xC($s0)
/* 0214 */ lwc1   $f8, 0x0($at)
/* 0218 */ sub.s  $f16, $f10, $f8
/* 021C */ trunc.w.s $f18, $f16
/* 0220 */ mfc1   $v0, $f18
/* 0224 */ nop
/* 0228 */ slti   $at, $v0, 0x7FFF
/* 022C */ beqz   $at, .L29C
/* 0230 */ slti   $at, $v0, -0x7FFF
/* 0234 */ bnel   $at, $zero, .L2A0
/* 0238 */ lw     $t1, 0x34($sp)
/* 023C */ lw     $at, GOT_D_80092A74($gp)
/* 0240 */ lwc1   $f4, 0x14($s0)
/* 0244 */ lwc1   $f6, 0x0($at)
/* 0248 */ sub.s  $f10, $f4, $f6
/* 024C */ trunc.w.s $f8, $f10
/* 0250 */ mfc1   $v1, $f8
/* 0254 */ nop
/* 0258 */ slti   $at, $v1, 0x7FFF
/* 025C */ beqz   $at, .L29C
/* 0260 */ slti   $at, $v1, -0x7FFF
/* 0264 */ bnez   $at, .L29C
/* 0268 */ or     $t7, $v0, $zero
/* 026C */ lw     $t9, GOT_objSendMessageToAll($gp)
/* 0270 */ sll    $t8, $t7, 16
/* 0274 */ andi   $t0, $v1, 0xFFFF
/* 0278 */ or     $v0, $t8, $t0
/* 027C */ lui    $a3, 0xD
/* 0280 */ ori    $a3, $a3, 0x4
/* 0284 */ sw     $v0, 0x10($sp)
/* 0288 */ addiu  $a0, $zero, 0x1D
/* 028C */ or     $a1, $zero, $zero
/* 0290 */ jalr   $t9
/* 0294 */ or     $a2, $s0, $zero
/* 0298 */ lw     $gp, 0x28($sp)
.L29C:
/* 029C */ lw     $t1, 0x34($sp)
.L2A0:
/* 02A0 */ lw     $t3, GOT_D_8008C950($gp)
/* 02A4 */ lh     $t2, 0x0($t1)
/* 02A8 */ lbu    $t3, 0x0($t3)
/* 02AC */ addu   $t9, $t2, $t3
/* 02B0 */ sh     $t9, 0x0($t1)
/* 02B4 */ lw     $ra, 0x2C($sp)
/* 02B8 */ lw     $s0, 0x24($sp)
/* 02BC */ jr     $ra
/* 02C0 */ addiu  $sp, $sp, 0x40

# export 2
glabel CannonBall_update
/* 02C4 */ sw     $a0, 0x0($sp)
/* 02C8 */ jr     $ra
/* 02CC */ nop

# export 3
glabel CannonBall_print
/* 02D0 */ lui    $gp, 0x0
/* 02D4 */ ori    $gp, $gp, 0x0
/* 02D8 */ nop
/* 02DC */ addiu  $sp, $sp, -0x28
/* 02E0 */ sw     $ra, 0x24($sp)
/* 02E4 */ sw     $gp, 0x20($sp)
/* 02E8 */ lb     $t6, 0x3F($sp)
/* 02EC */ lw     $t7, 0x38($sp)
/* 02F0 */ lui    $at, 0x3F80
/* 02F4 */ beql   $t6, $zero, .L318
/* 02F8 */ lw     $ra, 0x24($sp)
/* 02FC */ lw     $t9, GOT_objDrawModel($gp)
/* 0300 */ mtc1   $at, $f18
/* 0304 */ sw     $t7, 0x10($sp)
/* 0308 */ jalr   $t9
/* 030C */ swc1   $f18, 0x14($sp)
/* 0310 */ lw     $gp, 0x20($sp)
/* 0314 */ lw     $ra, 0x24($sp)
.L318:
/* 0318 */ addiu  $sp, $sp, 0x28
/* 031C */ jr     $ra
/* 0320 */ nop

# export 4
glabel CannonBall_free
/* 0324 */ lui    $gp, 0x0
/* 0328 */ ori    $gp, $gp, 0x0
/* 032C */ nop
/* 0330 */ addiu  $sp, $sp, -0x20
/* 0334 */ sw     $ra, 0x1C($sp)
/* 0338 */ sw     $gp, 0x18($sp)
/* 033C */ sw     $a1, 0x24($sp)
/* 0340 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 0344 */ lw     $t6, 0x0($t6)
/* 0348 */ lw     $t7, 0x0($t6)
/* 034C */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 0350 */ jalr   $t9
/* 0354 */ nop
/* 0358 */ lw     $gp, 0x18($sp)
/* 035C */ lw     $ra, 0x1C($sp)
/* 0360 */ addiu  $sp, $sp, 0x20
/* 0364 */ jr     $ra
/* 0368 */ nop

# export 5
glabel CannonBall_getModelFlags
/* 036C */ sw     $a0, 0x0($sp)
/* 0370 */ or     $v0, $zero, $zero
/* 0374 */ jr     $ra
/* 0378 */ nop

# export 6
glabel CannonBall_getStateSize
/* 037C */ sw     $a0, 0x0($sp)
/* 0380 */ sw     $a1, 0x4($sp)
/* 0384 */ addiu  $v0, $zero, 0x2
/* 0388 */ jr     $ra
/* 038C */ nop

dll_rodata
ro_0:
    .word 0x3D8F5C29  # 0.07f
ro_4:
    .word 0x3F7851EC  # 0.97f
    .word 0x00000000
    .word 0x00000000
