# DLL 709 (id 0x81F4): KamColumn (objects: KamColumn)
# text 0x370, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   KamColumn_ctor
dll_dtor   KamColumn_dtor
dll_export KamColumn_setup  # 0
dll_export KamColumn_control  # 1
dll_export KamColumn_update  # 2
dll_export KamColumn_print  # 3
dll_export KamColumn_free  # 4
dll_export KamColumn_getModelFlags  # 5
dll_export KamColumn_getStateSize  # 6
dll_header_end

dll_got
got_import func_800323C4, 0x10
got_import func_800147EC, 0x14
got_import D_8008C950, 0x18
got_import func_800162F8, 0x1C
got_import gDLL_amsfx, 0x20
got_import func_80035000, 0x24
dll_gp_relocs
    .word KamColumn_setup
    .word KamColumn_control
    .word KamColumn_print
dll_data_relocs
dll_got_end

dll_text

glabel KamColumn_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel KamColumn_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel KamColumn_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lbu    $t6, 0x1A($a1)
/* 002C */ lw     $v0, 0xB8($a0)
/* 0030 */ addiu  $t8, $zero, -0x4000
/* 0034 */ sll    $t7, $t6, 8
/* 0038 */ sh     $t7, 0x0($a0)
/* 003C */ sh     $t8, 0x0($v0)
/* 0040 */ lwc1   $f4, 0x10($a0)
/* 0044 */ lui    $at, 0x4348
/* 0048 */ mtc1   $at, $f10
/* 004C */ trunc.w.s $f6, $f4
/* 0050 */ mfc1   $t0, $f6
/* 0054 */ nop
/* 0058 */ sh     $t0, 0x2($v0)
/* 005C */ lwc1   $f8, 0x10($a0)
/* 0060 */ sub.s  $f16, $f8, $f10
/* 0064 */ swc1   $f16, 0x10($a0)
/* 0068 */ jr     $ra
/* 006C */ nop

# export 1
glabel KamColumn_control
/* 0070 */ lui    $gp, 0x0
/* 0074 */ ori    $gp, $gp, 0x0
/* 0078 */ nop
/* 007C */ addiu  $sp, $sp, -0x50
/* 0080 */ sw     $s0, 0x24($sp)
/* 0084 */ or     $s0, $a0, $zero
/* 0088 */ sw     $ra, 0x2C($sp)
/* 008C */ sw     $gp, 0x28($sp)
/* 0090 */ lw     $at, GOT_ro($gp)
/* 0094 */ lw     $t9, GOT_func_800323C4($gp)
/* 0098 */ or     $a0, $s0, $zero
/* 009C */ lwc1   $f4, %lo(ro_0)($at)
/* 00A0 */ addiu  $a1, $zero, 0x4D9
/* 00A4 */ addiu  $a2, $sp, 0x4C
/* 00A8 */ jalr   $t9
/* 00AC */ swc1   $f4, 0x4C($sp)
/* 00B0 */ lwc1   $f6, 0x18($s0)
/* 00B4 */ lwc1   $f8, 0x18($v0)
/* 00B8 */ lw     $gp, 0x28($sp)
/* 00BC */ lw     $v1, 0xB8($s0)
/* 00C0 */ c.lt.s $f6, $f8
/* 00C4 */ addiu  $a0, $zero, 0x7E3
/* 00C8 */ bc1f   .LD8
/* 00CC */ nop
/* 00D0 */ b      .LD8
/* 00D4 */ addiu  $a0, $zero, 0x7E4
.LD8:
/* 00D8 */ lw     $t9, GOT_func_800147EC($gp)
/* 00DC */ sw     $v1, 0x44($sp)
/* 00E0 */ jalr   $t9
/* 00E4 */ nop
/* 00E8 */ lw     $gp, 0x28($sp)
/* 00EC */ beqz   $v0, .L134
/* 00F0 */ lw     $v1, 0x44($sp)
/* 00F4 */ lw     $t7, GOT_D_8008C950($gp)
/* 00F8 */ lh     $t6, 0x0($v1)
/* 00FC */ addiu  $t0, $zero, 0x4000
/* 0100 */ lbu    $t7, 0x0($t7)
/* 0104 */ sll    $t8, $t7, 2
/* 0108 */ subu   $t8, $t8, $t7
/* 010C */ sll    $t8, $t8, 5
/* 0110 */ addu   $t9, $t6, $t8
/* 0114 */ sh     $t9, 0x0($v1)
/* 0118 */ lh     $a0, 0x0($v1)
/* 011C */ slti   $at, $a0, 0x4001
/* 0120 */ bnez   $at, .L168
/* 0124 */ nop
/* 0128 */ sh     $t0, 0x0($v1)
/* 012C */ b      .L168
/* 0130 */ lh     $a0, 0x0($v1)
.L134:
/* 0134 */ lw     $t2, GOT_D_8008C950($gp)
/* 0138 */ lh     $t1, 0x0($v1)
/* 013C */ addiu  $t5, $zero, -0x4000
/* 0140 */ lbu    $t2, 0x0($t2)
/* 0144 */ sll    $t3, $t2, 5
/* 0148 */ subu   $t4, $t1, $t3
/* 014C */ sh     $t4, 0x0($v1)
/* 0150 */ lh     $a0, 0x0($v1)
/* 0154 */ slti   $at, $a0, -0x4000
/* 0158 */ beqz   $at, .L168
/* 015C */ nop
/* 0160 */ sh     $t5, 0x0($v1)
/* 0164 */ lh     $a0, 0x0($v1)
.L168:
/* 0168 */ lw     $t9, GOT_func_800162F8($gp)
/* 016C */ lwc1   $f2, 0x10($s0)
/* 0170 */ sw     $v1, 0x44($sp)
/* 0174 */ jalr   $t9
/* 0178 */ swc1   $f2, 0x3C($sp)
/* 017C */ lui    $at, 0x3F00
/* 0180 */ mtc1   $at, $f12
/* 0184 */ lw     $v1, 0x44($sp)
/* 0188 */ lui    $at, 0x4348
/* 018C */ mul.s  $f10, $f0, $f12
/* 0190 */ lh     $t7, 0x2($v1)
/* 0194 */ mtc1   $at, $f18
/* 0198 */ lwc1   $f2, 0x3C($sp)
/* 019C */ mtc1   $t7, $f6
/* 01A0 */ lw     $gp, 0x28($sp)
/* 01A4 */ mtc1   $zero, $f14
/* 01A8 */ sub.s  $f16, $f10, $f12
/* 01AC */ cvt.s.w $f8, $f6
/* 01B0 */ mul.s  $f4, $f16, $f18
/* 01B4 */ add.s  $f10, $f4, $f8
/* 01B8 */ swc1   $f10, 0x10($s0)
/* 01BC */ lwc1   $f16, 0x10($s0)
/* 01C0 */ sub.s  $f2, $f16, $f2
/* 01C4 */ c.lt.s $f2, $f14
/* 01C8 */ nop
/* 01CC */ bc1fl  .L1DC
/* 01D0 */ c.eq.s $f2, $f14
/* 01D4 */ neg.s  $f2, $f2
/* 01D8 */ c.eq.s $f2, $f14
.L1DC:
/* 01DC */ nop
/* 01E0 */ bc1tl  .L28C
/* 01E4 */ lw     $a0, 0x4($v1)
/* 01E8 */ lw     $a0, 0x4($v1)
/* 01EC */ lui    $at, 0x41B8
/* 01F0 */ bnel   $a0, $zero, .L250
/* 01F4 */ mtc1   $at, $f8
/* 01F8 */ lui    $at, 0x41B8
/* 01FC */ mtc1   $at, $f18
/* 0200 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 0204 */ sw     $zero, 0x10($sp)
/* 0208 */ mul.s  $f6, $f2, $f18
/* 020C */ lw     $t9, 0x0($t9)
/* 0210 */ sw     $zero, 0x14($sp)
/* 0214 */ sw     $zero, 0x18($sp)
/* 0218 */ lw     $t0, 0x0($t9)
/* 021C */ or     $a0, $s0, $zero
/* 0220 */ addiu  $a1, $zero, 0x9A7
/* 0224 */ trunc.w.s $f4, $f6
/* 0228 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 022C */ addiu  $a3, $v1, 0x4
/* 0230 */ mfc1   $a2, $f4
/* 0234 */ nop
/* 0238 */ andi   $t8, $a2, 0xFF
/* 023C */ jalr   $t9
/* 0240 */ or     $a2, $t8, $zero
/* 0244 */ b      .L2BC
/* 0248 */ lw     $gp, 0x28($sp)
/* 024C */ mtc1   $at, $f8
.L250:
/* 0250 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0254 */ mul.s  $f10, $f2, $f8
/* 0258 */ lw     $t3, 0x0($t3)
/* 025C */ lw     $t4, 0x0($t3)
/* 0260 */ trunc.w.s $f16, $f10
/* 0264 */ lw     $t9, 0x14($t4)  # gDLL_amsfx[4]
/* 0268 */ mfc1   $a1, $f16
/* 026C */ nop
/* 0270 */ andi   $t1, $a1, 0xFF
/* 0274 */ jalr   $t9
/* 0278 */ or     $a1, $t1, $zero
/* 027C */ lw     $gp, 0x28($sp)
/* 0280 */ b      .L2C0
/* 0284 */ lw     $ra, 0x2C($sp)
/* 0288 */ lw     $a0, 0x4($v1)
.L28C:
/* 028C */ beql   $a0, $zero, .L2C0
/* 0290 */ lw     $ra, 0x2C($sp)
/* 0294 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 0298 */ sw     $v1, 0x44($sp)
/* 029C */ lw     $t5, 0x0($t5)
/* 02A0 */ lw     $t7, 0x0($t5)
/* 02A4 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 02A8 */ jalr   $t9
/* 02AC */ nop
/* 02B0 */ lw     $v1, 0x44($sp)
/* 02B4 */ lw     $gp, 0x28($sp)
/* 02B8 */ sw     $zero, 0x4($v1)
.L2BC:
/* 02BC */ lw     $ra, 0x2C($sp)
.L2C0:
/* 02C0 */ lw     $s0, 0x24($sp)
/* 02C4 */ addiu  $sp, $sp, 0x50
/* 02C8 */ jr     $ra
/* 02CC */ nop

# export 2
glabel KamColumn_update
/* 02D0 */ sw     $a0, 0x0($sp)
/* 02D4 */ jr     $ra
/* 02D8 */ nop

# export 3
glabel KamColumn_print
/* 02DC */ lui    $gp, 0x0
/* 02E0 */ ori    $gp, $gp, 0x0
/* 02E4 */ nop
/* 02E8 */ addiu  $sp, $sp, -0x28
/* 02EC */ sw     $ra, 0x24($sp)
/* 02F0 */ sw     $gp, 0x20($sp)
/* 02F4 */ lb     $t6, 0x3F($sp)
/* 02F8 */ lw     $t7, 0x38($sp)
/* 02FC */ lui    $at, 0x3F80
/* 0300 */ beql   $t6, $zero, .L324
/* 0304 */ lw     $ra, 0x24($sp)
/* 0308 */ lw     $t9, GOT_func_80035000($gp)
/* 030C */ mtc1   $at, $f18
/* 0310 */ sw     $t7, 0x10($sp)
/* 0314 */ jalr   $t9
/* 0318 */ swc1   $f18, 0x14($sp)
/* 031C */ lw     $gp, 0x20($sp)
/* 0320 */ lw     $ra, 0x24($sp)
.L324:
/* 0324 */ addiu  $sp, $sp, 0x28
/* 0328 */ jr     $ra
/* 032C */ nop

# export 4
glabel KamColumn_free
/* 0330 */ sw     $a0, 0x0($sp)
/* 0334 */ sw     $a1, 0x4($sp)
/* 0338 */ jr     $ra
/* 033C */ nop

# export 5
glabel KamColumn_getModelFlags
/* 0340 */ sw     $a0, 0x0($sp)
/* 0344 */ or     $v0, $zero, $zero
/* 0348 */ jr     $ra
/* 034C */ nop

# export 6
glabel KamColumn_getStateSize
/* 0350 */ sw     $a0, 0x0($sp)
/* 0354 */ sw     $a1, 0x4($sp)
/* 0358 */ addiu  $v0, $zero, 0x8
/* 035C */ jr     $ra
/* 0360 */ nop
/* 0364 */ nop
/* 0368 */ nop
/* 036C */ nop

dll_rodata
ro_0:
    .word 0x4B189680  # 1e+07f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
