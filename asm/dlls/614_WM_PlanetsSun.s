# DLL 614 (id 0x8195): WM_PlanetsSun (objects: WM_PlanetsSun, WM_Planets)
# text 0x360, rodata 0x10, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   WM_PlanetsSun_ctor
dll_dtor   WM_PlanetsSun_dtor
dll_export WM_PlanetsSun_setup  # 0
dll_export WM_PlanetsSun_control  # 1
dll_export WM_PlanetsSun_update  # 2
dll_export WM_PlanetsSun_print  # 3
dll_export WM_PlanetsSun_free  # 4
dll_export WM_PlanetsSun_getModelFlags  # 5
dll_export WM_PlanetsSun_getStateSize  # 6
dll_header_end

dll_got
got_import func_800155C4, 0x10
got_import func_80023A18, 0x14
got_import func_80015DAC, 0x18
got_import D_8008C958, 0x1C
got_import func_80035000, 0x20
dll_gp_relocs
    .word WM_PlanetsSun_setup
    .word WM_PlanetsSun_control
    .word WM_PlanetsSun_print
dll_data_relocs
dll_got_end

dll_text

glabel WM_PlanetsSun_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WM_PlanetsSun_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WM_PlanetsSun_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s2, 0x1C($sp)
/* 002C */ sw     $s1, 0x18($sp)
/* 0030 */ or     $s1, $a0, $zero
/* 0034 */ or     $s2, $a1, $zero
/* 0038 */ sw     $ra, 0x24($sp)
/* 003C */ sw     $gp, 0x20($sp)
/* 0040 */ sw     $s0, 0x14($sp)
/* 0044 */ sw     $a2, 0x30($sp)
/* 0048 */ lb     $t7, 0x18($s2)
/* 004C */ lw     $t6, 0x50($s1)
/* 0050 */ lw     $at, GOT_ro($gp)
/* 0054 */ mtc1   $t7, $f10
/* 0058 */ lwc1   $f4, 0x4($t6)
/* 005C */ lwc1   $f6, %lo(ro_0)($at)
/* 0060 */ cvt.s.w $f16, $f10
/* 0064 */ lui    $at, 0x3F80
/* 0068 */ mul.s  $f8, $f4, $f6
/* 006C */ mtc1   $at, $f18
/* 0070 */ lw     $s0, 0xB8($s1)
/* 0074 */ add.s  $f4, $f16, $f18
/* 0078 */ mul.s  $f6, $f8, $f4
/* 007C */ swc1   $f6, 0x8($s1)
/* 0080 */ lh     $t8, 0x0($s2)
/* 0084 */ beql   $t8, $zero, .LB0
/* 0088 */ mtc1   $zero, $f8
/* 008C */ lb     $t9, 0x19($s2)
/* 0090 */ sll    $t0, $t9, 4
/* 0094 */ mtc1   $t0, $f10
/* 0098 */ nop
/* 009C */ cvt.s.w $f16, $f10
/* 00A0 */ neg.s  $f18, $f16
/* 00A4 */ b      .LB8
/* 00A8 */ swc1   $f18, 0xC($s0)
/* 00AC */ mtc1   $zero, $f8
.LB0:
/* 00B0 */ nop
/* 00B4 */ swc1   $f8, 0xC($s0)
.LB8:
/* 00B8 */ lw     $t9, GOT_func_800155C4($gp)
/* 00BC */ addiu  $a0, $zero, 0x64
/* 00C0 */ addiu  $a1, $zero, 0xC8
/* 00C4 */ jalr   $t9
/* 00C8 */ nop
/* 00CC */ lw     $gp, 0x20($sp)
/* 00D0 */ sh     $v0, 0x0($s0)
/* 00D4 */ addiu  $a0, $zero, 0xC8
/* 00D8 */ lw     $t9, GOT_func_800155C4($gp)
/* 00DC */ addiu  $a1, $zero, 0x190
/* 00E0 */ jalr   $t9
/* 00E4 */ nop
/* 00E8 */ lw     $gp, 0x20($sp)
/* 00EC */ sh     $v0, 0x2($s0)
/* 00F0 */ sh     $zero, 0x4($s0)
/* 00F4 */ lw     $t9, GOT_func_800155C4($gp)
/* 00F8 */ or     $a0, $zero, $zero
/* 00FC */ addiu  $a1, $zero, 0x960
/* 0100 */ jalr   $t9
/* 0104 */ nop
/* 0108 */ lw     $gp, 0x20($sp)
/* 010C */ sh     $v0, 0x8($s0)
/* 0110 */ lwc1   $f4, 0xC($s1)
/* 0114 */ or     $a0, $s1, $zero
/* 0118 */ swc1   $f4, 0x10($s0)
/* 011C */ lwc1   $f6, 0x10($s1)
/* 0120 */ swc1   $f6, 0x14($s0)
/* 0124 */ lwc1   $f10, 0x14($s1)
/* 0128 */ swc1   $f10, 0x18($s0)
/* 012C */ lw     $t9, GOT_func_80023A18($gp)
/* 0130 */ lh     $a1, 0x1A($s2)
/* 0134 */ jalr   $t9
/* 0138 */ nop
/* 013C */ lwc1   $f16, 0x10($s2)
/* 0140 */ lwc1   $f18, 0xC($s0)
/* 0144 */ lw     $gp, 0x20($sp)
/* 0148 */ add.s  $f8, $f16, $f18
/* 014C */ swc1   $f8, 0x14($s1)
/* 0150 */ lw     $ra, 0x24($sp)
/* 0154 */ lw     $s0, 0x14($sp)
/* 0158 */ lw     $s1, 0x18($sp)
/* 015C */ lw     $s2, 0x1C($sp)
/* 0160 */ jr     $ra
/* 0164 */ addiu  $sp, $sp, 0x28

# export 1
glabel WM_PlanetsSun_control
/* 0168 */ lui    $gp, 0x0
/* 016C */ ori    $gp, $gp, 0x0
/* 0170 */ nop
/* 0174 */ addiu  $sp, $sp, -0x48
/* 0178 */ mtc1   $zero, $f0
/* 017C */ sw     $ra, 0x1C($sp)
/* 0180 */ sw     $gp, 0x18($sp)
/* 0184 */ addiu  $a1, $sp, 0x20
/* 0188 */ or     $a2, $a0, $zero
/* 018C */ lw     $t6, GOT_data($gp)
/* 0190 */ lw     $v0, 0xB8($a2)
/* 0194 */ addiu  $a0, $sp, 0x2C
/* 0198 */ addiu  $t6, $t6, %lo(data_0)
/* 019C */ lw     $at, 0x0($t6)
/* 01A0 */ sw     $at, 0x0($a1)
/* 01A4 */ lw     $t9, 0x4($t6)
/* 01A8 */ sw     $t9, 0x4($a1)
/* 01AC */ lw     $at, 0x8($t6)
/* 01B0 */ sw     $at, 0x8($a1)
/* 01B4 */ lwc1   $f4, 0xC($v0)
/* 01B8 */ lui    $at, 0x3F80
/* 01BC */ mtc1   $at, $f6
/* 01C0 */ swc1   $f4, 0x28($sp)
/* 01C4 */ lh     $t0, 0x4($v0)
/* 01C8 */ lh     $t1, 0x0($v0)
/* 01CC */ addu   $t2, $t0, $t1
/* 01D0 */ sh     $t2, 0x4($v0)
/* 01D4 */ lw     $t9, GOT_func_80015DAC($gp)
/* 01D8 */ swc1   $f0, 0x38($sp)
/* 01DC */ swc1   $f0, 0x3C($sp)
/* 01E0 */ swc1   $f0, 0x40($sp)
/* 01E4 */ sh     $zero, 0x30($sp)
/* 01E8 */ sh     $zero, 0x2E($sp)
/* 01EC */ swc1   $f6, 0x34($sp)
/* 01F0 */ lh     $t3, 0x4($v0)
/* 01F4 */ sw     $a2, 0x48($sp)
/* 01F8 */ sw     $v0, 0x44($sp)
/* 01FC */ jalr   $t9
/* 0200 */ sh     $t3, 0x2C($sp)
/* 0204 */ mtc1   $zero, $f0
/* 0208 */ lui    $at, 0x3F80
/* 020C */ lw     $gp, 0x18($sp)
/* 0210 */ mtc1   $at, $f8
/* 0214 */ lw     $v0, 0x44($sp)
/* 0218 */ lw     $t9, GOT_func_80015DAC($gp)
/* 021C */ sh     $zero, 0x30($sp)
/* 0220 */ swc1   $f0, 0x38($sp)
/* 0224 */ swc1   $f0, 0x3C($sp)
/* 0228 */ swc1   $f0, 0x40($sp)
/* 022C */ swc1   $f8, 0x34($sp)
/* 0230 */ lh     $t4, 0x8($v0)
/* 0234 */ sh     $zero, 0x2C($sp)
/* 0238 */ addiu  $a0, $sp, 0x2C
/* 023C */ addiu  $a1, $sp, 0x20
/* 0240 */ jalr   $t9
/* 0244 */ sh     $t4, 0x2E($sp)
/* 0248 */ lw     $v0, 0x44($sp)
/* 024C */ lwc1   $f16, 0x20($sp)
/* 0250 */ lw     $a2, 0x48($sp)
/* 0254 */ lwc1   $f10, 0x10($v0)
/* 0258 */ lw     $gp, 0x18($sp)
/* 025C */ lh     $t1, 0x0($a2)
/* 0260 */ add.s  $f18, $f10, $f16
/* 0264 */ lw     $at, GOT_D_8008C958($gp)
/* 0268 */ swc1   $f18, 0xC($a2)
/* 026C */ lwc1   $f6, 0x24($sp)
/* 0270 */ lwc1   $f4, 0x14($v0)
/* 0274 */ add.s  $f8, $f4, $f6
/* 0278 */ swc1   $f8, 0x10($a2)
/* 027C */ lwc1   $f16, 0x28($sp)
/* 0280 */ lwc1   $f10, 0x18($v0)
/* 0284 */ add.s  $f18, $f10, $f16
/* 0288 */ swc1   $f18, 0x14($a2)
/* 028C */ lwc1   $f4, 0x0($at)
/* 0290 */ lh     $t5, 0x2($v0)
/* 0294 */ trunc.w.s $f6, $f4
/* 0298 */ mfc1   $t7, $f6
/* 029C */ nop
/* 02A0 */ sll    $t6, $t7, 16
/* 02A4 */ sra    $t9, $t6, 16
/* 02A8 */ multu  $t5, $t9
/* 02AC */ mflo   $t0
/* 02B0 */ addu   $t2, $t1, $t0
/* 02B4 */ sh     $t2, 0x0($a2)
/* 02B8 */ lw     $ra, 0x1C($sp)
/* 02BC */ jr     $ra
/* 02C0 */ addiu  $sp, $sp, 0x48

# export 2
glabel WM_PlanetsSun_update
/* 02C4 */ sw     $a0, 0x0($sp)
/* 02C8 */ jr     $ra
/* 02CC */ nop

# export 3
glabel WM_PlanetsSun_print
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
/* 02FC */ lw     $t9, GOT_func_80035000($gp)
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
glabel WM_PlanetsSun_free
/* 0324 */ sw     $a0, 0x0($sp)
/* 0328 */ sw     $a1, 0x4($sp)
/* 032C */ jr     $ra
/* 0330 */ nop

# export 5
glabel WM_PlanetsSun_getModelFlags
/* 0334 */ sw     $a0, 0x0($sp)
/* 0338 */ or     $v0, $zero, $zero
/* 033C */ jr     $ra
/* 0340 */ nop

# export 6
glabel WM_PlanetsSun_getStateSize
/* 0344 */ sw     $a0, 0x0($sp)
/* 0348 */ sw     $a1, 0x4($sp)
/* 034C */ addiu  $v0, $zero, 0x1C
/* 0350 */ jr     $ra
/* 0354 */ nop
/* 0358 */ nop
/* 035C */ nop

dll_rodata
ro_0:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
