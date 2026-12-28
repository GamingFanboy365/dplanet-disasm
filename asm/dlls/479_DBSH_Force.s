# DLL 479 (id 0x810E): DBSH_Force (objects: DBSH_Force)
# text 0x390, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DBSH_Force_ctor
dll_dtor   DBSH_Force_dtor
dll_export DBSH_Force_setup  # 0
dll_export DBSH_Force_control  # 1
dll_export DBSH_Force_update  # 2
dll_export DBSH_Force_print  # 3
dll_export DBSH_Force_free  # 4
dll_export DBSH_Force_getModelFlags  # 5
dll_export DBSH_Force_getStateSize  # 6
dll_header_end

dll_got
got_import dllLoad, 0x10
got_import func_80023914, 0x14
got_import func_800147EC, 0x18
got_import func_800160E0, 0x1C
got_import func_8001621C, 0x20
got_import func_80060B20, 0x24
got_import func_800233F4, 0x28
got_import func_800213EC, 0x2C
got_import func_80035000, 0x30
got_import dllFree, 0x34
dll_gp_relocs
    .word DBSH_Force_setup
    .word DBSH_Force_control
    .word DBSH_Force_print
    .word DBSH_Force_free
dll_data_relocs
dll_got_end

dll_text

glabel DBSH_Force_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBSH_Force_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBSH_Force_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a2, 0x30($sp)
/* 0034 */ lui    $at, 0x3E80
/* 0038 */ mtc1   $at, $f4
/* 003C */ lw     $v1, 0xB8($a0)
/* 0040 */ swc1   $f4, 0x8($a0)
/* 0044 */ lh     $t6, 0x1E($a1)
/* 0048 */ sh     $zero, 0xE($v1)
/* 004C */ sh     $t6, 0xC($v1)
/* 0050 */ lh     $v0, 0x1A($a1)
/* 0054 */ blez   $v0, .L6C
/* 0058 */ sra    $t7, $v0, 7
/* 005C */ mtc1   $t7, $f6
/* 0060 */ nop
/* 0064 */ cvt.s.w $f8, $f6
/* 0068 */ swc1   $f8, 0x8($v1)
.L6C:
/* 006C */ lwc1   $f10, 0x8($v1)
/* 0070 */ sw     $zero, 0x0($v1)
/* 0074 */ addiu  $a0, $zero, 0x1030
/* 0078 */ swc1   $f10, 0x4($v1)
/* 007C */ lw     $t9, GOT_dllLoad($gp)
/* 0080 */ sw     $v1, 0x24($sp)
/* 0084 */ addiu  $a1, $zero, 0x1
/* 0088 */ jalr   $t9
/* 008C */ nop
/* 0090 */ lw     $v1, 0x24($sp)
/* 0094 */ lw     $gp, 0x18($sp)
/* 0098 */ sw     $v0, 0x0($v1)
/* 009C */ lw     $ra, 0x1C($sp)
/* 00A0 */ jr     $ra
/* 00A4 */ addiu  $sp, $sp, 0x28

# export 1
glabel DBSH_Force_control
/* 00A8 */ lui    $gp, 0x0
/* 00AC */ ori    $gp, $gp, 0x0
/* 00B0 */ nop
/* 00B4 */ addiu  $sp, $sp, -0x48
/* 00B8 */ sw     $s0, 0x1C($sp)
/* 00BC */ or     $s0, $a0, $zero
/* 00C0 */ sw     $ra, 0x2C($sp)
/* 00C4 */ sw     $gp, 0x28($sp)
/* 00C8 */ sw     $s2, 0x24($sp)
/* 00CC */ sw     $s1, 0x20($sp)
/* 00D0 */ lw     $t9, GOT_func_80023914($gp)
/* 00D4 */ lw     $s1, 0xB8($s0)
/* 00D8 */ jalr   $t9
/* 00DC */ nop
/* 00E0 */ lh     $a0, 0xC($s1)
/* 00E4 */ addiu  $at, $zero, -0x1
/* 00E8 */ lw     $gp, 0x28($sp)
/* 00EC */ beq    $a0, $at, .L108
/* 00F0 */ or     $s2, $v0, $zero
/* 00F4 */ lw     $t9, GOT_func_800147EC($gp)
/* 00F8 */ jalr   $t9
/* 00FC */ nop
/* 0100 */ beqz   $v0, .L2B8
/* 0104 */ lw     $gp, 0x28($sp)
.L108:
/* 0108 */ lh     $t6, 0xE($s1)
/* 010C */ sb     $t6, 0x37($sp)
/* 0110 */ lwc1   $f0, 0xC($s0)
/* 0114 */ lwc1   $f4, 0x10($s0)
/* 0118 */ lwc1   $f2, 0x14($s0)
/* 011C */ swc1   $f0, 0x18($s0)
/* 0120 */ swc1   $f4, 0x1C($s0)
/* 0124 */ swc1   $f2, 0x20($s0)
/* 0128 */ lw     $t9, GOT_func_800160E0($gp)
/* 012C */ lwc1   $f8, 0x14($s2)
/* 0130 */ lwc1   $f6, 0xC($s2)
/* 0134 */ sub.s  $f14, $f8, $f2
/* 0138 */ jalr   $t9
/* 013C */ sub.s  $f12, $f6, $f0
/* 0140 */ lw     $gp, 0x28($sp)
/* 0144 */ addiu  $t9, $v0, -0x7FA4
/* 0148 */ sh     $t9, 0x0($s0)
/* 014C */ lw     $t9, GOT_func_8001621C($gp)
/* 0150 */ addiu  $a0, $s0, 0x18
/* 0154 */ addiu  $a1, $s2, 0x18
/* 0158 */ jalr   $t9
/* 015C */ nop
/* 0160 */ lwc1   $f10, 0x8($s1)
/* 0164 */ lw     $gp, 0x28($sp)
/* 0168 */ mov.s  $f2, $f0
/* 016C */ c.lt.s $f0, $f10
/* 0170 */ addiu  $t0, $zero, 0x1
/* 0174 */ bc1f   .L184
/* 0178 */ nop
/* 017C */ b      .L1A4
/* 0180 */ sh     $t0, 0xE($s1)
.L184:
/* 0184 */ lw     $t9, GOT_func_80060B20($gp)
/* 0188 */ lw     $a0, GOT_ro($gp)
/* 018C */ swc1   $f2, 0x40($sp)
/* 0190 */ jalr   $t9
/* 0194 */ addiu  $a0, $a0, %lo(ro_0)
/* 0198 */ lw     $gp, 0x28($sp)
/* 019C */ lwc1   $f2, 0x40($sp)
/* 01A0 */ sh     $zero, 0xE($s1)
.L1A4:
/* 01A4 */ lh     $v0, 0xE($s1)
/* 01A8 */ lbu    $t1, 0x37($sp)
/* 01AC */ bnel   $v0, $zero, .L2BC
/* 01B0 */ lw     $ra, 0x2C($sp)
/* 01B4 */ beql   $t1, $v0, .L2BC
/* 01B8 */ lw     $ra, 0x2C($sp)
/* 01BC */ lwc1   $f16, 0xC($s2)
/* 01C0 */ lwc1   $f18, 0xC($s0)
/* 01C4 */ lwc1   $f6, 0x14($s2)
/* 01C8 */ lwc1   $f8, 0x14($s0)
/* 01CC */ sub.s  $f4, $f16, $f18
/* 01D0 */ lui    $at, 0x4120
/* 01D4 */ mtc1   $at, $f16
/* 01D8 */ sub.s  $f10, $f6, $f8
/* 01DC */ addiu  $t2, $zero, -0x1
/* 01E0 */ sw     $t2, 0x10($sp)
/* 01E4 */ div.s  $f0, $f4, $f2
/* 01E8 */ sw     $zero, 0x14($sp)
/* 01EC */ or     $a0, $s2, $zero
/* 01F0 */ or     $a1, $zero, $zero
/* 01F4 */ or     $a2, $zero, $zero
/* 01F8 */ addiu  $a3, $zero, 0x2
/* 01FC */ div.s  $f12, $f10, $f2
/* 0200 */ add.s  $f2, $f2, $f16
/* 0204 */ mul.s  $f0, $f0, $f2
/* 0208 */ swc1   $f0, 0x3C($sp)
/* 020C */ mul.s  $f12, $f12, $f2
/* 0210 */ swc1   $f12, 0x38($sp)
/* 0214 */ lw     $t3, 0x0($s1)
/* 0218 */ lw     $t4, 0x0($t3)
/* 021C */ lw     $t9, 0x4($t4)
/* 0220 */ jalr   $t9
/* 0224 */ nop
/* 0228 */ lw     $gp, 0x28($sp)
/* 022C */ addiu  $a0, $zero, 0x20
/* 0230 */ addiu  $a1, $zero, 0x66
/* 0234 */ lw     $t9, GOT_func_800233F4($gp)
/* 0238 */ jalr   $t9
/* 023C */ nop
/* 0240 */ lw     $gp, 0x28($sp)
/* 0244 */ lwc1   $f0, 0x3C($sp)
/* 0248 */ lwc1   $f12, 0x38($sp)
/* 024C */ addiu  $t5, $zero, 0x10
/* 0250 */ addiu  $t6, $zero, 0xA
/* 0254 */ addiu  $t7, $zero, 0x7
/* 0258 */ sb     $t5, 0x19($v0)
/* 025C */ sb     $t6, 0x18($v0)
/* 0260 */ sb     $t7, 0x1A($v0)
/* 0264 */ lwc1   $f18, 0xC($s0)
/* 0268 */ lui    $at, 0x4120
/* 026C */ mtc1   $at, $f8
/* 0270 */ add.s  $f4, $f18, $f0
/* 0274 */ or     $a0, $v0, $zero
/* 0278 */ addiu  $a1, $zero, 0x5
/* 027C */ addiu  $a2, $zero, -0x1
/* 0280 */ swc1   $f4, 0x8($v0)
/* 0284 */ lwc1   $f6, 0x10($s2)
/* 0288 */ addiu  $a3, $zero, -0x1
/* 028C */ add.s  $f10, $f6, $f8
/* 0290 */ swc1   $f10, 0xC($v0)
/* 0294 */ lwc1   $f16, 0x14($s0)
/* 0298 */ add.s  $f18, $f16, $f12
/* 029C */ swc1   $f18, 0x10($v0)
/* 02A0 */ lw     $t9, GOT_func_800213EC($gp)
/* 02A4 */ sw     $zero, 0x10($sp)
/* 02A8 */ jalr   $t9
/* 02AC */ nop
/* 02B0 */ lw     $gp, 0x28($sp)
/* 02B4 */ sw     $s2, 0xDC($v0)
.L2B8:
/* 02B8 */ lw     $ra, 0x2C($sp)
.L2BC:
/* 02BC */ lw     $s0, 0x1C($sp)
/* 02C0 */ lw     $s1, 0x20($sp)
/* 02C4 */ lw     $s2, 0x24($sp)
/* 02C8 */ jr     $ra
/* 02CC */ addiu  $sp, $sp, 0x48

# export 2
glabel DBSH_Force_update
/* 02D0 */ sw     $a0, 0x0($sp)
/* 02D4 */ jr     $ra
/* 02D8 */ nop

# export 3
glabel DBSH_Force_print
/* 02DC */ lui    $gp, 0x0
/* 02E0 */ ori    $gp, $gp, 0x0
/* 02E4 */ nop
/* 02E8 */ addiu  $sp, $sp, -0x28
/* 02EC */ sw     $ra, 0x24($sp)
/* 02F0 */ sw     $gp, 0x20($sp)
/* 02F4 */ lw     $t9, GOT_func_80035000($gp)
/* 02F8 */ lw     $t6, 0x38($sp)
/* 02FC */ lui    $at, 0x3F80
/* 0300 */ mtc1   $at, $f18
/* 0304 */ sw     $t6, 0x10($sp)
/* 0308 */ jalr   $t9
/* 030C */ swc1   $f18, 0x14($sp)
/* 0310 */ lw     $gp, 0x20($sp)
/* 0314 */ lw     $ra, 0x24($sp)
/* 0318 */ addiu  $sp, $sp, 0x28
/* 031C */ jr     $ra
/* 0320 */ nop

# export 4
glabel DBSH_Force_free
/* 0324 */ lui    $gp, 0x0
/* 0328 */ ori    $gp, $gp, 0x0
/* 032C */ nop
/* 0330 */ addiu  $sp, $sp, -0x20
/* 0334 */ sw     $a1, 0x24($sp)
/* 0338 */ or     $a1, $a0, $zero
/* 033C */ sw     $ra, 0x1C($sp)
/* 0340 */ sw     $gp, 0x18($sp)
/* 0344 */ sw     $a0, 0x20($sp)
/* 0348 */ lw     $t9, GOT_dllFree($gp)
/* 034C */ lw     $v0, 0xB8($a1)
/* 0350 */ jalr   $t9
/* 0354 */ lw     $a0, 0x0($v0)
/* 0358 */ lw     $gp, 0x18($sp)
/* 035C */ lw     $ra, 0x1C($sp)
/* 0360 */ addiu  $sp, $sp, 0x20
/* 0364 */ jr     $ra
/* 0368 */ nop

# export 5
glabel DBSH_Force_getModelFlags
/* 036C */ sw     $a0, 0x0($sp)
/* 0370 */ or     $v0, $zero, $zero
/* 0374 */ jr     $ra
/* 0378 */ nop

# export 6
glabel DBSH_Force_getStateSize
/* 037C */ sw     $a0, 0x0($sp)
/* 0380 */ sw     $a1, 0x4($sp)
/* 0384 */ addiu  $v0, $zero, 0x10
/* 0388 */ jr     $ra
/* 038C */ nop

dll_rodata
ro_0:
    .asciz "\tOUT\n"
    .balign 4
    .word 0x00000000
    .word 0x00000000
