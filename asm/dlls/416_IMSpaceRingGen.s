# DLL 416 (id 0x80CF): IMSpaceRingGen (objects: IMSpaceRingGen)
# text 0x440, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   IMSpaceRingGen_ctor
dll_dtor   IMSpaceRingGen_dtor
dll_export IMSpaceRingGen_setup  # 0
dll_export IMSpaceRingGen_control  # 1
dll_export IMSpaceRingGen_update  # 2
dll_export IMSpaceRingGen_print  # 3
dll_export IMSpaceRingGen_free  # 4
dll_export IMSpaceRingGen_getModelFlags  # 5
dll_export IMSpaceRingGen_getStateSize  # 6
dll_header_end

dll_got
got_import func_80021150, 0x10
got_import D_8008C950, 0x14
got_import func_800233F4, 0x18
got_import func_800155C4, 0x1C
got_import func_800213EC, 0x20
got_import func_800239C0, 0x24
got_import func_80035000, 0x28
dll_gp_relocs
    .word IMSpaceRingGen_control
    .word IMSpaceRingGen_print
dll_data_relocs
dll_got_end

dll_text

glabel IMSpaceRingGen_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel IMSpaceRingGen_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel IMSpaceRingGen_setup
/* 0018 */ sw     $a1, 0x4($sp)
/* 001C */ sw     $a2, 0x8($sp)
/* 0020 */ sw     $zero, 0xDC($a0)
/* 0024 */ jr     $ra
/* 0028 */ nop

# export 1
glabel IMSpaceRingGen_control
/* 002C */ lui    $gp, 0x0
/* 0030 */ ori    $gp, $gp, 0x0
/* 0034 */ nop
/* 0038 */ addiu  $sp, $sp, -0x80
/* 003C */ sw     $s1, 0x24($sp)
/* 0040 */ or     $s1, $a0, $zero
/* 0044 */ sw     $ra, 0x44($sp)
/* 0048 */ sw     $gp, 0x40($sp)
/* 004C */ sw     $s7, 0x3C($sp)
/* 0050 */ sw     $s6, 0x38($sp)
/* 0054 */ sw     $s5, 0x34($sp)
/* 0058 */ sw     $s4, 0x30($sp)
/* 005C */ sw     $s3, 0x2C($sp)
/* 0060 */ sw     $s2, 0x28($sp)
/* 0064 */ sw     $s0, 0x20($sp)
/* 0068 */ lw     $s4, 0xB8($s1)
/* 006C */ lw     $s3, 0x4C($s1)
/* 0070 */ lw     $t6, 0x0($s4)
/* 0074 */ beqz   $t6, .L88
/* 0078 */ nop
/* 007C */ lw     $a0, 0x4($s4)
/* 0080 */ bnel   $a0, $zero, .L108
/* 0084 */ lw     $t2, 0x68($a0)
.L88:
/* 0088 */ lw     $t9, GOT_func_80021150($gp)
/* 008C */ addiu  $a0, $sp, 0x60
/* 0090 */ addiu  $a1, $sp, 0x5C
/* 0094 */ jalr   $t9
/* 0098 */ nop
/* 009C */ lw     $t7, 0x5C($sp)
/* 00A0 */ lw     $gp, 0x40($sp)
/* 00A4 */ addiu  $a2, $zero, 0x168
/* 00A8 */ blez   $t7, .L354
/* 00AC */ addiu  $a1, $zero, 0x164
/* 00B0 */ sw     $zero, 0x60($sp)
.LB4:
/* 00B4 */ lw     $t8, 0x60($sp)
/* 00B8 */ sll    $t9, $t8, 2
/* 00BC */ addu   $t0, $v0, $t9
/* 00C0 */ lw     $v1, 0x0($t0)
/* 00C4 */ lh     $a0, 0x46($v1)
/* 00C8 */ bne    $a1, $a0, .LD8
/* 00CC */ nop
/* 00D0 */ sw     $v1, 0x0($s4)
/* 00D4 */ lh     $a0, 0x46($v1)
.LD8:
/* 00D8 */ bnel   $a2, $a0, .LE8
/* 00DC */ lw     $v1, 0x60($sp)
/* 00E0 */ sw     $v1, 0x4($s4)
/* 00E4 */ lw     $v1, 0x60($sp)
.LE8:
/* 00E8 */ lw     $t1, 0x5C($sp)
/* 00EC */ addiu  $v1, $v1, 0x1
/* 00F0 */ slt    $at, $v1, $t1
/* 00F4 */ bnez   $at, .LB4
/* 00F8 */ sw     $v1, 0x60($sp)
/* 00FC */ b      .L358
/* 0100 */ lw     $ra, 0x44($sp)
/* 0104 */ lw     $t2, 0x68($a0)
.L108:
/* 0108 */ lw     $t3, 0x0($t2)
/* 010C */ lw     $t9, 0x24($t3)
/* 0110 */ jalr   $t9
/* 0114 */ nop
/* 0118 */ lw     $gp, 0x40($sp)
/* 011C */ andi   $t4, $v0, 0xFF
/* 0120 */ beqz   $t4, .L150
/* 0124 */ sb     $v0, 0x8($s4)
/* 0128 */ lw     $t6, GOT_D_8008C950($gp)
/* 012C */ lbu    $t5, 0x36($s1)
/* 0130 */ lbu    $t6, 0x0($t6)
/* 0134 */ sll    $t7, $t6, 3
/* 0138 */ addu   $v0, $t5, $t7
/* 013C */ slti   $at, $v0, 0x100
/* 0140 */ bnel   $at, $zero, .L174
/* 0144 */ lw     $t2, 0xDC($s1)
/* 0148 */ b      .L170
/* 014C */ addiu  $v0, $zero, 0xFF
.L150:
/* 0150 */ lw     $t0, GOT_D_8008C950($gp)
/* 0154 */ lbu    $t8, 0x36($s1)
/* 0158 */ lbu    $t0, 0x0($t0)
/* 015C */ sll    $t1, $t0, 3
/* 0160 */ subu   $v0, $t8, $t1
/* 0164 */ bgezl  $v0, .L174
/* 0168 */ lw     $t2, 0xDC($s1)
/* 016C */ or     $v0, $zero, $zero
.L170:
/* 0170 */ lw     $t2, 0xDC($s1)
.L174:
/* 0174 */ sb     $v0, 0x36($s1)
/* 0178 */ or     $s2, $zero, $zero
/* 017C */ bnez   $t2, .L2B4
/* 0180 */ addiu  $s7, $zero, 0xA
/* 0184 */ addiu  $s6, $zero, 0xFF
/* 0188 */ addiu  $s5, $zero, 0x1
.L18C:
/* 018C */ lw     $t9, GOT_func_800233F4($gp)
/* 0190 */ addiu  $a0, $zero, 0x24
/* 0194 */ addiu  $a1, $zero, 0x301
/* 0198 */ jalr   $t9
/* 019C */ nop
/* 01A0 */ lwc1   $f4, 0xC($s1)
/* 01A4 */ lw     $gp, 0x40($sp)
/* 01A8 */ or     $s0, $v0, $zero
/* 01AC */ swc1   $f4, 0x8($v0)
/* 01B0 */ lwc1   $f6, 0x10($s1)
/* 01B4 */ or     $a0, $zero, $zero
/* 01B8 */ ori    $a1, $zero, 0xFFFF
/* 01BC */ swc1   $f6, 0xC($v0)
/* 01C0 */ lwc1   $f8, 0x14($s1)
/* 01C4 */ swc1   $f8, 0x10($v0)
/* 01C8 */ lw     $t9, GOT_func_800155C4($gp)
/* 01CC */ jalr   $t9
/* 01D0 */ nop
/* 01D4 */ lw     $gp, 0x40($sp)
/* 01D8 */ sb     $v0, 0x18($s0)
/* 01DC */ addiu  $a0, $zero, 0xC8
/* 01E0 */ lw     $t9, GOT_func_800155C4($gp)
/* 01E4 */ addiu  $a1, $zero, 0x190
/* 01E8 */ jalr   $t9
/* 01EC */ nop
/* 01F0 */ lw     $gp, 0x40($sp)
/* 01F4 */ sh     $v0, 0x1A($s0)
/* 01F8 */ or     $a0, $zero, $zero
/* 01FC */ lw     $t9, GOT_func_800155C4($gp)
/* 0200 */ addiu  $a1, $zero, 0x1
/* 0204 */ jalr   $t9
/* 0208 */ nop
/* 020C */ bnez   $v0, .L220
/* 0210 */ lw     $gp, 0x40($sp)
/* 0214 */ lh     $t3, 0x1A($s0)
/* 0218 */ negu   $t9, $t3
/* 021C */ sh     $t9, 0x1A($s0)
.L220:
/* 0220 */ lw     $t9, GOT_func_800155C4($gp)
/* 0224 */ addiu  $a0, $zero, 0xC8
/* 0228 */ addiu  $a1, $zero, 0x190
/* 022C */ jalr   $t9
/* 0230 */ nop
/* 0234 */ lw     $gp, 0x40($sp)
/* 0238 */ sh     $v0, 0x1C($s0)
/* 023C */ or     $a0, $zero, $zero
/* 0240 */ lw     $t9, GOT_func_800155C4($gp)
/* 0244 */ addiu  $a1, $zero, 0x1
/* 0248 */ jalr   $t9
/* 024C */ nop
/* 0250 */ bnez   $v0, .L264
/* 0254 */ lw     $gp, 0x40($sp)
/* 0258 */ lh     $t4, 0x1C($s0)
/* 025C */ negu   $t6, $t4
/* 0260 */ sh     $t6, 0x1C($s0)
.L264:
/* 0264 */ lbu    $t5, 0x4($s3)
/* 0268 */ or     $a0, $s0, $zero
/* 026C */ addiu  $a1, $zero, 0x5
/* 0270 */ sb     $t5, 0x4($s0)
/* 0274 */ lbu    $t7, 0x6($s3)
/* 0278 */ sb     $s5, 0x5($s0)
/* 027C */ sb     $s6, 0x7($s0)
/* 0280 */ sb     $t7, 0x6($s0)
/* 0284 */ lw     $t9, GOT_func_800213EC($gp)
/* 0288 */ lw     $t0, 0x30($s1)
/* 028C */ lb     $a2, 0xAC($s1)
/* 0290 */ addiu  $a3, $zero, -0x1
/* 0294 */ jalr   $t9
/* 0298 */ sw     $t0, 0x10($sp)
/* 029C */ addiu  $s2, $s2, 0x1
/* 02A0 */ lw     $gp, 0x40($sp)
/* 02A4 */ bne    $s2, $s7, .L18C
/* 02A8 */ sw     $s1, 0xC4($v0)
/* 02AC */ addiu  $t8, $zero, 0x1
/* 02B0 */ sw     $t8, 0xDC($s1)
.L2B4:
/* 02B4 */ lw     $v0, 0x0($s4)
/* 02B8 */ lwc1   $f16, 0xC($s1)
/* 02BC */ lui    $at, 0x4110
/* 02C0 */ lwc1   $f10, 0xC($v0)
/* 02C4 */ mtc1   $at, $f4
/* 02C8 */ lwc1   $f18, 0x10($v0)
/* 02CC */ sub.s  $f0, $f10, $f16
/* 02D0 */ lwc1   $f8, 0x10($s1)
/* 02D4 */ lwc1   $f16, 0x14($s1)
/* 02D8 */ add.s  $f6, $f18, $f4
/* 02DC */ lwc1   $f10, 0x14($v0)
/* 02E0 */ lw     $t9, GOT_func_800239C0($gp)
/* 02E4 */ mfc1   $a1, $f0
/* 02E8 */ sub.s  $f2, $f6, $f8
/* 02EC */ or     $a0, $s1, $zero
/* 02F0 */ sub.s  $f12, $f10, $f16
/* 02F4 */ mfc1   $a2, $f2
/* 02F8 */ mfc1   $a3, $f12
/* 02FC */ jalr   $t9
/* 0300 */ nop
/* 0304 */ lw     $gp, 0x40($sp)
/* 0308 */ lh     $t1, 0x0($s1)
/* 030C */ lh     $t4, 0x2($s1)
/* 0310 */ lw     $t2, GOT_D_8008C950($gp)
/* 0314 */ lw     $t6, GOT_D_8008C950($gp)
/* 0318 */ lw     $t8, GOT_D_8008C950($gp)
/* 031C */ lbu    $t2, 0x0($t2)
/* 0320 */ lh     $t0, 0x4($s1)
/* 0324 */ sll    $t3, $t2, 8
/* 0328 */ addu   $t9, $t1, $t3
/* 032C */ sh     $t9, 0x0($s1)
/* 0330 */ lbu    $t6, 0x0($t6)
/* 0334 */ sll    $t5, $t6, 5
/* 0338 */ addu   $t7, $t4, $t5
/* 033C */ sh     $t7, 0x2($s1)
/* 0340 */ lbu    $t8, 0x0($t8)
/* 0344 */ sw     $zero, 0x30($s1)
/* 0348 */ sll    $t2, $t8, 6
/* 034C */ addu   $t1, $t0, $t2
/* 0350 */ sh     $t1, 0x4($s1)
.L354:
/* 0354 */ lw     $ra, 0x44($sp)
.L358:
/* 0358 */ lw     $s0, 0x20($sp)
/* 035C */ lw     $s1, 0x24($sp)
/* 0360 */ lw     $s2, 0x28($sp)
/* 0364 */ lw     $s3, 0x2C($sp)
/* 0368 */ lw     $s4, 0x30($sp)
/* 036C */ lw     $s5, 0x34($sp)
/* 0370 */ lw     $s6, 0x38($sp)
/* 0374 */ lw     $s7, 0x3C($sp)
/* 0378 */ jr     $ra
/* 037C */ addiu  $sp, $sp, 0x80

# export 2
glabel IMSpaceRingGen_update
/* 0380 */ sw     $a0, 0x0($sp)
/* 0384 */ jr     $ra
/* 0388 */ nop

# export 3
glabel IMSpaceRingGen_print
/* 038C */ lui    $gp, 0x0
/* 0390 */ ori    $gp, $gp, 0x0
/* 0394 */ nop
/* 0398 */ addiu  $sp, $sp, -0x28
/* 039C */ sw     $ra, 0x24($sp)
/* 03A0 */ sw     $gp, 0x20($sp)
/* 03A4 */ lb     $t6, 0x3F($sp)
/* 03A8 */ lw     $v0, 0xB8($a0)
/* 03AC */ beql   $t6, $zero, .L3F4
/* 03B0 */ lw     $ra, 0x24($sp)
/* 03B4 */ lbu    $t7, 0x8($v0)
/* 03B8 */ bnel   $t7, $zero, .L3D0
/* 03BC */ lw     $t9, 0x38($sp)
/* 03C0 */ lbu    $t8, 0x36($a0)
/* 03C4 */ beql   $t8, $zero, .L3F4
/* 03C8 */ lw     $ra, 0x24($sp)
/* 03CC */ lw     $t9, 0x38($sp)
.L3D0:
/* 03D0 */ lui    $at, 0x3F80
/* 03D4 */ mtc1   $at, $f4
/* 03D8 */ sw     $t9, 0x10($sp)
/* 03DC */ lw     $t9, GOT_func_80035000($gp)
/* 03E0 */ swc1   $f4, 0x14($sp)
/* 03E4 */ jalr   $t9
/* 03E8 */ nop
/* 03EC */ lw     $gp, 0x20($sp)
/* 03F0 */ lw     $ra, 0x24($sp)
.L3F4:
/* 03F4 */ addiu  $sp, $sp, 0x28
/* 03F8 */ jr     $ra
/* 03FC */ nop

# export 4
glabel IMSpaceRingGen_free
/* 0400 */ sw     $a0, 0x0($sp)
/* 0404 */ sw     $a1, 0x4($sp)
/* 0408 */ jr     $ra
/* 040C */ nop

# export 5
glabel IMSpaceRingGen_getModelFlags
/* 0410 */ sw     $a0, 0x0($sp)
/* 0414 */ or     $v0, $zero, $zero
/* 0418 */ jr     $ra
/* 041C */ nop

# export 6
glabel IMSpaceRingGen_getStateSize
/* 0420 */ sw     $a0, 0x0($sp)
/* 0424 */ sw     $a1, 0x4($sp)
/* 0428 */ addiu  $v0, $zero, 0xC
/* 042C */ jr     $ra
/* 0430 */ nop
/* 0434 */ nop
/* 0438 */ nop
/* 043C */ nop
