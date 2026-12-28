# DLL 509 (id 0x812C): SHwaterlily (objects: SHwaterlily)
# text 0x360, rodata 0x30, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   SHwaterlily_ctor
dll_dtor   SHwaterlily_dtor
dll_export SHwaterlily_setup  # 0
dll_export SHwaterlily_control  # 1
dll_export SHwaterlily_update  # 2
dll_export SHwaterlily_print  # 3
dll_export SHwaterlily_free  # 4
dll_export SHwaterlily_getModelFlags  # 5
dll_export SHwaterlily_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_curves, 0x10
got_import curveMoveAdvance, 0x14
got_import D_8008C958, 0x18
got_import objDrawModel, 0x1C
dll_gp_relocs
    .word SHwaterlily_setup
    .word SHwaterlily_control
    .word SHwaterlily_print
dll_data_relocs
dll_got_end

dll_text

glabel SHwaterlily_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SHwaterlily_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SHwaterlily_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x38
/* 0028 */ sw     $s0, 0x20($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $s1, 0x24($sp)
/* 003C */ sw     $a1, 0x3C($sp)
/* 0040 */ sw     $a2, 0x40($sp)
/* 0044 */ lw     $t7, 0x3C($sp)
/* 0048 */ addiu  $t6, $zero, 0x19
/* 004C */ sw     $t6, 0x34($sp)
/* 0050 */ lb     $t8, 0x19($t7)
/* 0054 */ addiu  $at, $zero, 0x1
/* 0058 */ lw     $s1, 0xB8($s0)
/* 005C */ bnel   $t8, $at, .LD0
/* 0060 */ lw     $t4, 0x3C($sp)
/* 0064 */ lw     $t0, GOT_gDLL_curves($gp)
/* 0068 */ addiu  $t9, $zero, -0x1
/* 006C */ sw     $t9, 0x10($sp)
/* 0070 */ lw     $t0, 0x0($t0)
/* 0074 */ or     $a0, $s1, $zero
/* 0078 */ or     $a1, $s0, $zero
/* 007C */ lw     $t1, 0x0($t0)
/* 0080 */ lui    $a2, 0x447A
/* 0084 */ addiu  $a3, $sp, 0x34
/* 0088 */ lw     $t9, 0x8C($t1)  # gDLL_curves[34]
/* 008C */ jalr   $t9
/* 0090 */ nop
/* 0094 */ lwc1   $f4, 0x68($s1)
/* 0098 */ lw     $gp, 0x28($sp)
/* 009C */ lui    $at, 0x4120
/* 00A0 */ swc1   $f4, 0xC($s0)
/* 00A4 */ lwc1   $f6, 0x70($s1)
/* 00A8 */ mtc1   $at, $f16
/* 00AC */ swc1   $f6, 0x14($s0)
/* 00B0 */ lw     $t2, 0x3C($sp)
/* 00B4 */ lh     $t3, 0x1A($t2)
/* 00B8 */ mtc1   $t3, $f8
/* 00BC */ nop
/* 00C0 */ cvt.s.w $f10, $f8
/* 00C4 */ div.s  $f18, $f10, $f16
/* 00C8 */ swc1   $f18, 0x108($s1)
/* 00CC */ lw     $t4, 0x3C($sp)
.LD0:
/* 00D0 */ lui    $at, 0x3FC0
/* 00D4 */ mtc1   $at, $f6
/* 00D8 */ lb     $t5, 0x18($t4)
/* 00DC */ sll    $t6, $t5, 8
/* 00E0 */ sh     $t6, 0x0($s0)
/* 00E4 */ lw     $t7, 0x3C($sp)
/* 00E8 */ lwc1   $f4, 0xC($t7)
/* 00EC */ sub.s  $f8, $f4, $f6
/* 00F0 */ swc1   $f8, 0x10($s0)
/* 00F4 */ lwc1   $f10, 0x10($s0)
/* 00F8 */ swc1   $f10, 0x10C($s1)
/* 00FC */ lw     $ra, 0x2C($sp)
/* 0100 */ lw     $s0, 0x20($sp)
/* 0104 */ lw     $s1, 0x24($sp)
/* 0108 */ jr     $ra
/* 010C */ addiu  $sp, $sp, 0x38

# export 1
glabel SHwaterlily_control
/* 0110 */ lui    $gp, 0x0
/* 0114 */ ori    $gp, $gp, 0x0
/* 0118 */ nop
/* 011C */ addiu  $sp, $sp, -0x30
/* 0120 */ sw     $ra, 0x1C($sp)
/* 0124 */ sw     $gp, 0x18($sp)
/* 0128 */ or     $a2, $a0, $zero
/* 012C */ lw     $v1, 0x4C($a2)
/* 0130 */ lw     $a3, 0xB8($a2)
/* 0134 */ addiu  $at, $zero, 0x1
/* 0138 */ lb     $t6, 0x19($v1)
/* 013C */ or     $a0, $a3, $zero
/* 0140 */ bnel   $t6, $at, .L1CC
/* 0144 */ mtc1   $zero, $f2
/* 0148 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 014C */ lw     $a1, 0x108($a3)
/* 0150 */ sw     $a3, 0x2C($sp)
/* 0154 */ sw     $a2, 0x30($sp)
/* 0158 */ jalr   $t9
/* 015C */ sw     $v1, 0x24($sp)
/* 0160 */ lw     $gp, 0x18($sp)
/* 0164 */ lw     $v1, 0x24($sp)
/* 0168 */ lw     $a2, 0x30($sp)
/* 016C */ bnez   $v0, .L180
/* 0170 */ lw     $a3, 0x2C($sp)
/* 0174 */ lw     $t7, 0x10($a3)
/* 0178 */ beql   $t7, $zero, .L1BC
/* 017C */ lwc1   $f4, 0x68($a3)
.L180:
/* 0180 */ lw     $t8, GOT_gDLL_curves($gp)
/* 0184 */ sw     $v1, 0x24($sp)
/* 0188 */ sw     $a2, 0x30($sp)
/* 018C */ lw     $t8, 0x0($t8)
/* 0190 */ sw     $a3, 0x2C($sp)
/* 0194 */ or     $a0, $a3, $zero
/* 0198 */ lw     $t9, 0x0($t8)
/* 019C */ lw     $t9, 0x90($t9)  # gDLL_curves[35]
/* 01A0 */ jalr   $t9
/* 01A4 */ nop
/* 01A8 */ lw     $gp, 0x18($sp)
/* 01AC */ lw     $v1, 0x24($sp)
/* 01B0 */ lw     $a2, 0x30($sp)
/* 01B4 */ lw     $a3, 0x2C($sp)
/* 01B8 */ lwc1   $f4, 0x68($a3)
.L1BC:
/* 01BC */ swc1   $f4, 0xC($a2)
/* 01C0 */ lwc1   $f6, 0x70($a3)
/* 01C4 */ swc1   $f6, 0x14($a2)
/* 01C8 */ mtc1   $zero, $f2
.L1CC:
/* 01CC */ lwc1   $f0, 0x110($a3)
/* 01D0 */ c.lt.s $f2, $f0
/* 01D4 */ nop
/* 01D8 */ bc1f   .L214
/* 01DC */ nop
/* 01E0 */ lw     $v0, GOT_D_8008C958($gp)
/* 01E4 */ lui    $at, 0xBE80
/* 01E8 */ lwc1   $f8, 0x0($v0)
/* 01EC */ sub.s  $f10, $f0, $f8
/* 01F0 */ swc1   $f10, 0x110($a3)
/* 01F4 */ lwc1   $f16, 0x110($a3)
/* 01F8 */ c.le.s $f16, $f2
/* 01FC */ nop
/* 0200 */ bc1f   .L214
/* 0204 */ nop
/* 0208 */ mtc1   $at, $f18
/* 020C */ nop
/* 0210 */ swc1   $f18, 0x28($a2)
.L214:
/* 0214 */ lw     $at, GOT_ro($gp)
/* 0218 */ lwc1   $f2, 0x10($a2)
/* 021C */ lwc1   $f4, 0xC($v1)
/* 0220 */ lwc1   $f14, %lo(ro_1C)($at)
/* 0224 */ lui    $at, 0x3E80
/* 0228 */ sub.s  $f0, $f4, $f2
/* 022C */ mtc1   $at, $f6
/* 0230 */ lw     $at, GOT_ro($gp)
/* 0234 */ lw     $v0, GOT_D_8008C958($gp)
/* 0238 */ mul.s  $f8, $f0, $f6
/* 023C */ lwc1   $f10, %lo(ro_20)($at)
/* 0240 */ lwc1   $f18, 0x0($v0)
/* 0244 */ lwc1   $f6, 0x28($a2)
/* 0248 */ lw     $at, GOT_ro($gp)
/* 024C */ mul.s  $f16, $f8, $f10
/* 0250 */ nop
/* 0254 */ mul.s  $f4, $f16, $f18
/* 0258 */ add.s  $f8, $f6, $f4
/* 025C */ swc1   $f8, 0x28($a2)
/* 0260 */ lwc1   $f16, 0x0($v0)
/* 0264 */ lwc1   $f10, %lo(ro_24)($at)
/* 0268 */ lwc1   $f6, 0x28($a2)
/* 026C */ lw     $at, GOT_ro($gp)
/* 0270 */ mul.s  $f18, $f10, $f16
/* 0274 */ sub.s  $f4, $f6, $f18
/* 0278 */ swc1   $f4, 0x28($a2)
/* 027C */ lwc1   $f8, 0x28($a2)
/* 0280 */ lwc1   $f10, %lo(ro_28)($at)
/* 0284 */ mul.s  $f16, $f8, $f10
/* 0288 */ swc1   $f16, 0x28($a2)
/* 028C */ lwc1   $f12, 0x28($a2)
/* 0290 */ c.lt.s $f14, $f12
/* 0294 */ nop
/* 0298 */ bc1f   .L2AC
/* 029C */ nop
/* 02A0 */ swc1   $f14, 0x28($a2)
/* 02A4 */ lwc1   $f12, 0x28($a2)
/* 02A8 */ lwc1   $f2, 0x10($a2)
.L2AC:
/* 02AC */ lwc1   $f6, 0x0($v0)
/* 02B0 */ mul.s  $f18, $f12, $f6
/* 02B4 */ add.s  $f4, $f2, $f18
/* 02B8 */ swc1   $f4, 0x10($a2)
/* 02BC */ lw     $ra, 0x1C($sp)
/* 02C0 */ jr     $ra
/* 02C4 */ addiu  $sp, $sp, 0x30

# export 2
glabel SHwaterlily_update
/* 02C8 */ sw     $a0, 0x0($sp)
/* 02CC */ jr     $ra
/* 02D0 */ nop

# export 3
glabel SHwaterlily_print
/* 02D4 */ lui    $gp, 0x0
/* 02D8 */ ori    $gp, $gp, 0x0
/* 02DC */ nop
/* 02E0 */ addiu  $sp, $sp, -0x28
/* 02E4 */ sw     $ra, 0x24($sp)
/* 02E8 */ sw     $gp, 0x20($sp)
/* 02EC */ lb     $t6, 0x3F($sp)
/* 02F0 */ lw     $t7, 0x38($sp)
/* 02F4 */ lui    $at, 0x3F80
/* 02F8 */ beql   $t6, $zero, .L31C
/* 02FC */ lw     $ra, 0x24($sp)
/* 0300 */ lw     $t9, GOT_objDrawModel($gp)
/* 0304 */ mtc1   $at, $f18
/* 0308 */ sw     $t7, 0x10($sp)
/* 030C */ jalr   $t9
/* 0310 */ swc1   $f18, 0x14($sp)
/* 0314 */ lw     $gp, 0x20($sp)
/* 0318 */ lw     $ra, 0x24($sp)
.L31C:
/* 031C */ addiu  $sp, $sp, 0x28
/* 0320 */ jr     $ra
/* 0324 */ nop

# export 4
glabel SHwaterlily_free
/* 0328 */ sw     $a0, 0x0($sp)
/* 032C */ sw     $a1, 0x4($sp)
/* 0330 */ jr     $ra
/* 0334 */ nop

# export 5
glabel SHwaterlily_getModelFlags
/* 0338 */ sw     $a0, 0x0($sp)
/* 033C */ or     $v0, $zero, $zero
/* 0340 */ jr     $ra
/* 0344 */ nop

# export 6
glabel SHwaterlily_getStateSize
/* 0348 */ sw     $a0, 0x0($sp)
/* 034C */ sw     $a1, 0x4($sp)
/* 0350 */ addiu  $v0, $zero, 0x118
/* 0354 */ jr     $ra
/* 0358 */ nop
/* 035C */ nop

dll_rodata
ro_0:
    .asciz "LILY ERROR: no node found\n"
    .balign 4
ro_1C:
    .word 0x3FB33333  # 1.4f
ro_20:
    .word 0x3DA3D70A  # 0.08f
ro_24:
    .word 0x3D4CCCCD  # 0.05f
ro_28:
    .asciz "?fff"
    .balign 4
