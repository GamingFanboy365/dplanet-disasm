# DLL 277 (id 0x8044): iceblast (objects: iceblast)
# text 0x2F0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   iceblast_ctor
dll_dtor   iceblast_dtor
dll_export iceblast_setup  # 0
dll_export iceblast_control  # 1
dll_export iceblast_update  # 2
dll_export iceblast_print  # 3
dll_export iceblast_free  # 4
dll_export iceblast_getModelFlags  # 5
dll_export iceblast_getStateSize  # 6
dll_header_end

dll_got
got_import func_80026128, 0x10
got_import func_80023914, 0x14
got_import D_8008C958, 0x18
got_import func_80015DAC, 0x1C
got_import func_80035000, 0x20
dll_gp_relocs
    .word iceblast_setup
    .word iceblast_control
    .word iceblast_print
dll_data_relocs
dll_got_end

dll_text

glabel iceblast_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel iceblast_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel iceblast_setup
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
/* 005C */ addiu  $a1, $zero, 0x19
/* 0060 */ or     $a3, $zero, $zero
/* 0064 */ jalr   $t9
/* 0068 */ nop
/* 006C */ lw     $gp, 0x18($sp)
/* 0070 */ lw     $ra, 0x1C($sp)
/* 0074 */ addiu  $sp, $sp, 0x20
/* 0078 */ jr     $ra
/* 007C */ nop

# export 1
glabel iceblast_control
/* 0080 */ lui    $gp, 0x0
/* 0084 */ ori    $gp, $gp, 0x0
/* 0088 */ nop
/* 008C */ addiu  $sp, $sp, -0x48
/* 0090 */ sw     $s0, 0x14($sp)
/* 0094 */ or     $s0, $a0, $zero
/* 0098 */ sw     $ra, 0x1C($sp)
/* 009C */ sw     $gp, 0x18($sp)
/* 00A0 */ lw     $t9, GOT_func_80023914($gp)
/* 00A4 */ jalr   $t9
/* 00A8 */ nop
/* 00AC */ lw     $gp, 0x18($sp)
/* 00B0 */ or     $a3, $v0, $zero
/* 00B4 */ beqz   $v0, .L258
/* 00B8 */ lw     $a2, 0xB8($s0)
/* 00BC */ lw     $v1, 0xC8($v0)
/* 00C0 */ beql   $v1, $zero, .L25C
/* 00C4 */ lw     $ra, 0x1C($sp)
/* 00C8 */ lh     $t6, 0x4($v1)
/* 00CC */ lw     $v0, GOT_D_8008C958($gp)
/* 00D0 */ lui    $at, 0xC0A0
/* 00D4 */ sh     $t6, 0x4($s0)
/* 00D8 */ lh     $t7, 0x2($v1)
/* 00DC */ addiu  $t6, $zero, 0x1E
/* 00E0 */ sh     $t7, 0x2($s0)
/* 00E4 */ lh     $t8, 0x0($v1)
/* 00E8 */ sh     $t8, 0x0($s0)
/* 00EC */ lwc1   $f4, 0x0($v0)
/* 00F0 */ lh     $t9, 0x0($a2)
/* 00F4 */ trunc.w.s $f6, $f4
/* 00F8 */ mfc1   $t3, $f6
/* 00FC */ nop
/* 0100 */ subu   $t4, $t9, $t3
/* 0104 */ sh     $t4, 0x0($a2)
/* 0108 */ lh     $t5, 0x0($a2)
/* 010C */ bgtzl  $t5, .L208
/* 0110 */ lwc1   $f0, 0xC($s0)
/* 0114 */ mtc1   $zero, $f0
/* 0118 */ mtc1   $at, $f8
/* 011C */ sh     $t6, 0x0($a2)
/* 0120 */ lui    $at, 0x3F80
/* 0124 */ swc1   $f0, 0x24($s0)
/* 0128 */ swc1   $f0, 0x2C($s0)
/* 012C */ swc1   $f8, 0x28($s0)
/* 0130 */ mtc1   $at, $f10
/* 0134 */ swc1   $f0, 0x30($sp)
/* 0138 */ swc1   $f0, 0x34($sp)
/* 013C */ swc1   $f0, 0x38($sp)
/* 0140 */ swc1   $f10, 0x2C($sp)
/* 0144 */ lh     $t7, 0x4($v1)
/* 0148 */ lw     $t9, GOT_func_80015DAC($gp)
/* 014C */ addiu  $a0, $sp, 0x24
/* 0150 */ sh     $t7, 0x28($sp)
/* 0154 */ lh     $t8, 0x2($v1)
/* 0158 */ addiu  $a1, $s0, 0x24
/* 015C */ sh     $t8, 0x26($sp)
/* 0160 */ lh     $t0, 0x0($v1)
/* 0164 */ sw     $a3, 0x44($sp)
/* 0168 */ sw     $v1, 0x40($sp)
/* 016C */ jalr   $t9
/* 0170 */ sh     $t0, 0x24($sp)
/* 0174 */ lw     $v1, 0x40($sp)
/* 0178 */ lw     $gp, 0x18($sp)
/* 017C */ lw     $a0, 0x44($sp)
/* 0180 */ lwc1   $f16, 0x18($v1)
/* 0184 */ lw     $v0, GOT_D_8008C958($gp)
/* 0188 */ lwc1   $f6, 0x24($s0)
/* 018C */ swc1   $f16, 0xC($s0)
/* 0190 */ lwc1   $f18, 0x1C($v1)
/* 0194 */ lwc1   $f16, 0xC($s0)
/* 0198 */ addiu  $a1, $zero, -0x1
/* 019C */ swc1   $f18, 0x10($s0)
/* 01A0 */ lwc1   $f4, 0x20($v1)
/* 01A4 */ swc1   $f4, 0x14($s0)
/* 01A8 */ lwc1   $f8, 0x0($v0)
/* 01AC */ lwc1   $f4, 0x28($s0)
/* 01B0 */ mul.s  $f10, $f6, $f8
/* 01B4 */ add.s  $f18, $f16, $f10
/* 01B8 */ lwc1   $f16, 0x10($s0)
/* 01BC */ swc1   $f18, 0xC($s0)
/* 01C0 */ lwc1   $f6, 0x0($v0)
/* 01C4 */ lwc1   $f18, 0x2C($s0)
/* 01C8 */ mul.s  $f8, $f4, $f6
/* 01CC */ add.s  $f10, $f16, $f8
/* 01D0 */ lwc1   $f16, 0x14($s0)
/* 01D4 */ swc1   $f10, 0x10($s0)
/* 01D8 */ lwc1   $f4, 0x0($v0)
/* 01DC */ mul.s  $f6, $f18, $f4
/* 01E0 */ add.s  $f8, $f16, $f6
/* 01E4 */ swc1   $f8, 0x14($s0)
/* 01E8 */ lw     $t1, 0x68($a0)
/* 01EC */ lw     $t2, 0x0($t1)
/* 01F0 */ lw     $t9, 0x3C($t2)
/* 01F4 */ jalr   $t9
/* 01F8 */ nop
/* 01FC */ lw     $gp, 0x18($sp)
/* 0200 */ lw     $v0, GOT_D_8008C958($gp)
/* 0204 */ lwc1   $f0, 0xC($s0)
.L208:
/* 0208 */ lwc1   $f2, 0x10($s0)
/* 020C */ lwc1   $f12, 0x14($s0)
/* 0210 */ swc1   $f0, 0x80($s0)
/* 0214 */ swc1   $f2, 0x84($s0)
/* 0218 */ swc1   $f12, 0x88($s0)
/* 021C */ lwc1   $f18, 0x0($v0)
/* 0220 */ lwc1   $f10, 0x24($s0)
/* 0224 */ lwc1   $f6, 0x28($s0)
/* 0228 */ mul.s  $f4, $f10, $f18
/* 022C */ add.s  $f16, $f0, $f4
/* 0230 */ lwc1   $f4, 0x2C($s0)
/* 0234 */ swc1   $f16, 0xC($s0)
/* 0238 */ lwc1   $f8, 0x0($v0)
/* 023C */ mul.s  $f10, $f6, $f8
/* 0240 */ add.s  $f18, $f2, $f10
/* 0244 */ swc1   $f18, 0x10($s0)
/* 0248 */ lwc1   $f16, 0x0($v0)
/* 024C */ mul.s  $f6, $f4, $f16
/* 0250 */ add.s  $f8, $f12, $f6
/* 0254 */ swc1   $f8, 0x14($s0)
.L258:
/* 0258 */ lw     $ra, 0x1C($sp)
.L25C:
/* 025C */ lw     $s0, 0x14($sp)
/* 0260 */ addiu  $sp, $sp, 0x48
/* 0264 */ jr     $ra
/* 0268 */ nop

# export 2
glabel iceblast_update
/* 026C */ jr     $ra
/* 0270 */ nop

# export 3
glabel iceblast_print
/* 0274 */ lui    $gp, 0x0
/* 0278 */ ori    $gp, $gp, 0x0
/* 027C */ nop
/* 0280 */ addiu  $sp, $sp, -0x28
/* 0284 */ sw     $ra, 0x24($sp)
/* 0288 */ sw     $gp, 0x20($sp)
/* 028C */ lw     $t9, GOT_func_80035000($gp)
/* 0290 */ lw     $t6, 0x38($sp)
/* 0294 */ lui    $at, 0x3F80
/* 0298 */ mtc1   $at, $f18
/* 029C */ sw     $t6, 0x10($sp)
/* 02A0 */ jalr   $t9
/* 02A4 */ swc1   $f18, 0x14($sp)
/* 02A8 */ lw     $gp, 0x20($sp)
/* 02AC */ lw     $ra, 0x24($sp)
/* 02B0 */ addiu  $sp, $sp, 0x28
/* 02B4 */ jr     $ra
/* 02B8 */ nop

# export 4
glabel iceblast_free
/* 02BC */ sw     $a0, 0x0($sp)
/* 02C0 */ sw     $a1, 0x4($sp)
/* 02C4 */ jr     $ra
/* 02C8 */ nop

# export 5
glabel iceblast_getModelFlags
/* 02CC */ sw     $a0, 0x0($sp)
/* 02D0 */ or     $v0, $zero, $zero
/* 02D4 */ jr     $ra
/* 02D8 */ nop

# export 6
glabel iceblast_getStateSize
/* 02DC */ sw     $a0, 0x0($sp)
/* 02E0 */ sw     $a1, 0x4($sp)
/* 02E4 */ addiu  $v0, $zero, 0x4
/* 02E8 */ jr     $ra
/* 02EC */ nop
