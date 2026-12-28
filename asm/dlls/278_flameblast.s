# DLL 278 (id 0x8045): flameblast (objects: flameblast)
# text 0x310, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   flameblast_ctor
dll_dtor   flameblast_dtor
dll_export flameblast_setup  # 0
dll_export flameblast_control  # 1
dll_export flameblast_update  # 2
dll_export flameblast_print  # 3
dll_export flameblast_free  # 4
dll_export flameblast_getModelFlags  # 5
dll_export flameblast_getStateSize  # 6
dll_header_end

dll_got
got_import func_80026128, 0x10
got_import func_8002394C, 0x14
got_import D_8008C9A4, 0x18
got_import D_8008C958, 0x1C
got_import func_80015DAC, 0x20
dll_gp_relocs
    .word flameblast_setup
    .word flameblast_control
    .word flameblast_free
dll_data_relocs
dll_got_end

dll_text

glabel flameblast_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel flameblast_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel flameblast_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a2, 0x28($sp)
/* 0034 */ lw     $v0, 0xB8($a0)
/* 0038 */ lh     $t6, 0x1A($a1)
/* 003C */ addiu  $a2, $zero, 0x1
/* 0040 */ sh     $t6, 0x0($v0)
/* 0044 */ lb     $t7, 0x19($a1)
/* 0048 */ beqz   $t7, .L58
/* 004C */ nop
/* 0050 */ b      .L58
/* 0054 */ addiu  $a2, $zero, 0x3
.L58:
/* 0058 */ lw     $t9, GOT_func_80026128($gp)
/* 005C */ addiu  $a1, $zero, 0x1A
/* 0060 */ or     $a3, $zero, $zero
/* 0064 */ jalr   $t9
/* 0068 */ nop
/* 006C */ lw     $gp, 0x18($sp)
/* 0070 */ lw     $ra, 0x1C($sp)
/* 0074 */ addiu  $sp, $sp, 0x20
/* 0078 */ jr     $ra
/* 007C */ nop

# export 1
glabel flameblast_control
/* 0080 */ lui    $gp, 0x0
/* 0084 */ ori    $gp, $gp, 0x0
/* 0088 */ nop
/* 008C */ addiu  $sp, $sp, -0x50
/* 0090 */ sw     $s0, 0x24($sp)
/* 0094 */ or     $s0, $a0, $zero
/* 0098 */ sw     $ra, 0x2C($sp)
/* 009C */ sw     $gp, 0x28($sp)
/* 00A0 */ lw     $t9, GOT_func_8002394C($gp)
/* 00A4 */ jalr   $t9
/* 00A8 */ nop
/* 00AC */ lw     $gp, 0x28($sp)
/* 00B0 */ or     $v1, $v0, $zero
/* 00B4 */ beqz   $v0, .L260
/* 00B8 */ lw     $t0, 0xB8($s0)
/* 00BC */ lw     $t6, 0x4($t0)
/* 00C0 */ bnez   $t6, .L110
/* 00C4 */ nop
/* 00C8 */ lw     $t7, GOT_D_8008C9A4($gp)
/* 00CC */ sw     $zero, 0x10($sp)
/* 00D0 */ sw     $zero, 0x14($sp)
/* 00D4 */ lw     $t7, 0x0($t7)
/* 00D8 */ sw     $zero, 0x18($sp)
/* 00DC */ sw     $v0, 0x4C($sp)
/* 00E0 */ sw     $t0, 0x48($sp)
/* 00E4 */ lw     $t8, 0x0($t7)
/* 00E8 */ or     $a0, $s0, $zero
/* 00EC */ addiu  $a1, $zero, 0x304
/* 00F0 */ lw     $t9, 0xC($t8)  # D_8008C9A4[2]
/* 00F4 */ addiu  $a2, $zero, 0x7F
/* 00F8 */ addiu  $a3, $t0, 0x4
/* 00FC */ jalr   $t9
/* 0100 */ nop
/* 0104 */ lw     $gp, 0x28($sp)
/* 0108 */ lw     $v1, 0x4C($sp)
/* 010C */ lw     $t0, 0x48($sp)
.L110:
/* 0110 */ lw     $v0, GOT_D_8008C958($gp)
/* 0114 */ lh     $t1, 0x0($t0)
/* 0118 */ addiu  $t8, $zero, 0x1E
/* 011C */ lwc1   $f4, 0x0($v0)
/* 0120 */ lui    $at, 0xC000
/* 0124 */ trunc.w.s $f6, $f4
/* 0128 */ mfc1   $t5, $f6
/* 012C */ nop
/* 0130 */ subu   $t6, $t1, $t5
/* 0134 */ sh     $t6, 0x0($t0)
/* 0138 */ lh     $t7, 0x0($t0)
/* 013C */ bgtzl  $t7, .L210
/* 0140 */ lwc1   $f0, 0xC($s0)
/* 0144 */ mtc1   $zero, $f0
/* 0148 */ mtc1   $at, $f8
/* 014C */ sh     $t8, 0x0($t0)
/* 0150 */ lui    $at, 0x3F80
/* 0154 */ swc1   $f0, 0x24($s0)
/* 0158 */ swc1   $f0, 0x28($s0)
/* 015C */ swc1   $f8, 0x2C($s0)
/* 0160 */ mtc1   $at, $f10
/* 0164 */ swc1   $f0, 0x3C($sp)
/* 0168 */ swc1   $f0, 0x40($sp)
/* 016C */ swc1   $f0, 0x44($sp)
/* 0170 */ swc1   $f10, 0x38($sp)
/* 0174 */ lh     $t9, 0x4($v1)
/* 0178 */ addiu  $a0, $sp, 0x30
/* 017C */ addiu  $a1, $s0, 0x24
/* 0180 */ sh     $t9, 0x34($sp)
/* 0184 */ lh     $t2, 0x2($v1)
/* 0188 */ lw     $t9, GOT_func_80015DAC($gp)
/* 018C */ sh     $t2, 0x32($sp)
/* 0190 */ lh     $t3, 0x0($v1)
/* 0194 */ sw     $v1, 0x4C($sp)
/* 0198 */ jalr   $t9
/* 019C */ sh     $t3, 0x30($sp)
/* 01A0 */ lw     $v1, 0x4C($sp)
/* 01A4 */ lw     $gp, 0x28($sp)
/* 01A8 */ lwc1   $f6, 0x24($s0)
/* 01AC */ lwc1   $f16, 0xC($v1)
/* 01B0 */ lw     $v0, GOT_D_8008C958($gp)
/* 01B4 */ swc1   $f16, 0xC($s0)
/* 01B8 */ lwc1   $f18, 0x10($v1)
/* 01BC */ lwc1   $f16, 0xC($s0)
/* 01C0 */ swc1   $f18, 0x10($s0)
/* 01C4 */ lwc1   $f4, 0x14($v1)
/* 01C8 */ swc1   $f4, 0x14($s0)
/* 01CC */ lwc1   $f8, 0x0($v0)
/* 01D0 */ lwc1   $f4, 0x28($s0)
/* 01D4 */ mul.s  $f10, $f6, $f8
/* 01D8 */ add.s  $f18, $f16, $f10
/* 01DC */ lwc1   $f16, 0x10($s0)
/* 01E0 */ swc1   $f18, 0xC($s0)
/* 01E4 */ lwc1   $f6, 0x0($v0)
/* 01E8 */ lwc1   $f18, 0x2C($s0)
/* 01EC */ mul.s  $f8, $f4, $f6
/* 01F0 */ add.s  $f10, $f16, $f8
/* 01F4 */ lwc1   $f16, 0x14($s0)
/* 01F8 */ swc1   $f10, 0x10($s0)
/* 01FC */ lwc1   $f4, 0x0($v0)
/* 0200 */ mul.s  $f6, $f18, $f4
/* 0204 */ add.s  $f8, $f16, $f6
/* 0208 */ swc1   $f8, 0x14($s0)
/* 020C */ lwc1   $f0, 0xC($s0)
.L210:
/* 0210 */ lwc1   $f2, 0x10($s0)
/* 0214 */ lwc1   $f12, 0x14($s0)
/* 0218 */ swc1   $f0, 0x80($s0)
/* 021C */ swc1   $f2, 0x84($s0)
/* 0220 */ swc1   $f12, 0x88($s0)
/* 0224 */ lwc1   $f18, 0x0($v0)
/* 0228 */ lwc1   $f10, 0x24($s0)
/* 022C */ lwc1   $f6, 0x28($s0)
/* 0230 */ mul.s  $f4, $f10, $f18
/* 0234 */ add.s  $f16, $f0, $f4
/* 0238 */ lwc1   $f4, 0x2C($s0)
/* 023C */ swc1   $f16, 0xC($s0)
/* 0240 */ lwc1   $f8, 0x0($v0)
/* 0244 */ mul.s  $f10, $f6, $f8
/* 0248 */ add.s  $f18, $f2, $f10
/* 024C */ swc1   $f18, 0x10($s0)
/* 0250 */ lwc1   $f16, 0x0($v0)
/* 0254 */ mul.s  $f6, $f4, $f16
/* 0258 */ add.s  $f8, $f12, $f6
/* 025C */ swc1   $f8, 0x14($s0)
.L260:
/* 0260 */ lw     $ra, 0x2C($sp)
/* 0264 */ lw     $s0, 0x24($sp)
/* 0268 */ addiu  $sp, $sp, 0x50
/* 026C */ jr     $ra
/* 0270 */ nop

# export 2
glabel flameblast_update
/* 0274 */ jr     $ra
/* 0278 */ nop

# export 3
glabel flameblast_print
/* 027C */ sw     $a0, 0x0($sp)
/* 0280 */ sw     $a1, 0x4($sp)
/* 0284 */ sw     $a2, 0x8($sp)
/* 0288 */ sw     $a3, 0xC($sp)
/* 028C */ jr     $ra
/* 0290 */ nop

# export 4
glabel flameblast_free
/* 0294 */ lui    $gp, 0x0
/* 0298 */ ori    $gp, $gp, 0x0
/* 029C */ nop
/* 02A0 */ addiu  $sp, $sp, -0x20
/* 02A4 */ sw     $a1, 0x24($sp)
/* 02A8 */ or     $a1, $a0, $zero
/* 02AC */ sw     $ra, 0x1C($sp)
/* 02B0 */ sw     $gp, 0x18($sp)
/* 02B4 */ sw     $a0, 0x20($sp)
/* 02B8 */ lw     $t6, GOT_D_8008C9A4($gp)
/* 02BC */ lw     $v0, 0xB8($a1)
/* 02C0 */ lw     $t6, 0x0($t6)
/* 02C4 */ lw     $a0, 0x4($v0)
/* 02C8 */ lw     $t7, 0x0($t6)
/* 02CC */ lw     $t9, 0x1C($t7)  # D_8008C9A4[6]
/* 02D0 */ jalr   $t9
/* 02D4 */ nop
/* 02D8 */ lw     $gp, 0x18($sp)
/* 02DC */ lw     $ra, 0x1C($sp)
/* 02E0 */ addiu  $sp, $sp, 0x20
/* 02E4 */ jr     $ra
/* 02E8 */ nop

# export 5
glabel flameblast_getModelFlags
/* 02EC */ sw     $a0, 0x0($sp)
/* 02F0 */ or     $v0, $zero, $zero
/* 02F4 */ jr     $ra
/* 02F8 */ nop

# export 6
glabel flameblast_getStateSize
/* 02FC */ sw     $a0, 0x0($sp)
/* 0300 */ sw     $a1, 0x4($sp)
/* 0304 */ addiu  $v0, $zero, 0x8
/* 0308 */ jr     $ra
/* 030C */ nop
