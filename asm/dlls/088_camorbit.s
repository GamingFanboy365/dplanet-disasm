# DLL 88 (id 0x58): camorbit (camera mode: circles the player with the C buttons and the D-pad; looks like a debug camera)
# text 0x390, rodata 0x0, data 0x0, bss 0x10
.include "dll.inc"

dll_header 4, 1, 0
dll_ctor   camorbit_ctor
dll_dtor   camorbit_dtor
dll_export camOrbitStart  # 0
dll_export camOrbitUpdate  # 1
dll_export camOrbitEnd  # 2
dll_export camOrbitEmptySetValues  # 3
dll_header_end

dll_got
got_import mmAlloc, 0x10
got_import joyGetButtons, 0x14
got_import joyGetPressed, 0x18
got_import gDLL_camcontrol, 0x1C
got_import D_8008C950, 0x20
got_import sinCosF_A, 0x24
got_import sinCosF_B, 0x28
got_import mmFree, 0x2C
dll_gp_relocs
    .word camOrbitStart
    .word camOrbitUpdate
    .word camOrbitEnd
dll_data_relocs
dll_got_end

dll_text

glabel camorbit_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel camorbit_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Allocates the record; distance 50.
# export 0
glabel camOrbitStart
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a0, 0x20($sp)
/* 0034 */ sw     $a1, 0x24($sp)
/* 0038 */ sw     $a2, 0x28($sp)
/* 003C */ lw     $t9, GOT_mmAlloc($gp)
/* 0040 */ addiu  $a0, $zero, 0x4
/* 0044 */ addiu  $a1, $zero, 0xF
/* 0048 */ jalr   $t9
/* 004C */ or     $a2, $zero, $zero
/* 0050 */ lw     $gp, 0x18($sp)
/* 0054 */ lui    $at, 0x4248
/* 0058 */ mtc1   $at, $f4
/* 005C */ lw     $v1, GOT_bss($gp)
/* 0060 */ addiu  $v1, $v1, %lo(bss_0)
/* 0064 */ sw     $v0, 0x0($v1)
/* 0068 */ swc1   $f4, 0x0($v0)
/* 006C */ lw     $ra, 0x1C($sp)
/* 0070 */ jr     $ra
/* 0074 */ addiu  $sp, $sp, 0x20

# Per frame: the C buttons turn and the D-pad changes the distance (20 to 2000).
# export 1
glabel camOrbitUpdate
/* 0078 */ lui    $gp, 0x0
/* 007C */ ori    $gp, $gp, 0x0
/* 0080 */ nop
/* 0084 */ addiu  $sp, $sp, -0x58
/* 0088 */ sw     $s0, 0x24($sp)
/* 008C */ or     $s0, $a0, $zero
/* 0090 */ sw     $ra, 0x2C($sp)
/* 0094 */ sw     $gp, 0x28($sp)
/* 0098 */ lw     $t9, GOT_joyGetButtons($gp)
/* 009C */ lw     $t6, 0xA0($s0)
/* 00A0 */ or     $a0, $zero, $zero
/* 00A4 */ jalr   $t9
/* 00A8 */ sw     $t6, 0x30($sp)
/* 00AC */ lw     $gp, 0x28($sp)
/* 00B0 */ sh     $v0, 0x56($sp)
/* 00B4 */ or     $a0, $zero, $zero
/* 00B8 */ lw     $t9, GOT_joyGetPressed($gp)
/* 00BC */ jalr   $t9
/* 00C0 */ nop
/* 00C4 */ andi   $t7, $v0, 0x20
/* 00C8 */ beqz   $t7, .L110
/* 00CC */ lw     $gp, 0x28($sp)
/* 00D0 */ lw     $t9, GOT_gDLL_camcontrol($gp)
/* 00D4 */ addiu  $t8, $zero, 0xFF
/* 00D8 */ sw     $t8, 0x18($sp)
/* 00DC */ lw     $t9, 0x0($t9)
/* 00E0 */ sw     $zero, 0x10($sp)
/* 00E4 */ sw     $zero, 0x14($sp)
/* 00E8 */ lw     $t0, 0x0($t9)
/* 00EC */ addiu  $a0, $zero, 0x54
/* 00F0 */ or     $a1, $zero, $zero
/* 00F4 */ lw     $t9, 0x1C($t0)  # gDLL_camcontrol[6]
/* 00F8 */ addiu  $a2, $zero, 0x1
/* 00FC */ or     $a3, $zero, $zero
/* 0100 */ jalr   $t9
/* 0104 */ nop
/* 0108 */ b      .L32C
/* 010C */ lw     $gp, 0x28($sp)
.L110:
/* 0110 */ lhu    $a0, 0x56($sp)
/* 0114 */ or     $v1, $zero, $zero
/* 0118 */ andi   $t1, $a0, 0x800
/* 011C */ beqz   $t1, .L144
/* 0120 */ andi   $t3, $a0, 0x1
/* 0124 */ lw     $a3, GOT_bss($gp)
/* 0128 */ lui    $at, 0x4100
/* 012C */ mtc1   $at, $f6
/* 0130 */ addiu  $a3, $a3, %lo(bss_0)
/* 0134 */ lw     $v0, 0x0($a3)
/* 0138 */ lwc1   $f4, 0x0($v0)
/* 013C */ sub.s  $f8, $f4, $f6
/* 0140 */ swc1   $f8, 0x0($v0)
.L144:
/* 0144 */ lw     $a3, GOT_bss($gp)
/* 0148 */ andi   $t2, $a0, 0x400
/* 014C */ beqz   $t2, .L16C
/* 0150 */ addiu  $a3, $a3, %lo(bss_0)
/* 0154 */ lw     $v0, 0x0($a3)
/* 0158 */ lui    $at, 0x4100
/* 015C */ mtc1   $at, $f18
/* 0160 */ lwc1   $f10, 0x0($v0)
/* 0164 */ add.s  $f4, $f10, $f18
/* 0168 */ swc1   $f4, 0x0($v0)
.L16C:
/* 016C */ lw     $v0, 0x0($a3)
/* 0170 */ lui    $at, 0x41A0
/* 0174 */ mtc1   $at, $f0
/* 0178 */ lwc1   $f12, 0x0($v0)
/* 017C */ lui    $at, 0x44FA
/* 0180 */ andi   $t6, $a0, 0x2
/* 0184 */ c.lt.s $f12, $f0
/* 0188 */ andi   $t9, $a0, 0x8
/* 018C */ bc1fl  .L1A4
/* 0190 */ mtc1   $at, $f0
/* 0194 */ swc1   $f0, 0x0($v0)
/* 0198 */ lw     $v0, 0x0($a3)
/* 019C */ lwc1   $f12, 0x0($v0)
/* 01A0 */ mtc1   $at, $f0
.L1A4:
/* 01A4 */ nop
/* 01A8 */ c.lt.s $f0, $f12
/* 01AC */ nop
/* 01B0 */ bc1f   .L1BC
/* 01B4 */ nop
/* 01B8 */ swc1   $f0, 0x0($v0)
.L1BC:
/* 01BC */ beqz   $t3, .L1E4
/* 01C0 */ or     $v0, $zero, $zero
/* 01C4 */ lw     $a1, GOT_D_8008C950($gp)
/* 01C8 */ addiu  $a2, $zero, 0x5A
/* 01CC */ lbu    $t4, 0x0($a1)
/* 01D0 */ multu  $t4, $a2
/* 01D4 */ mflo   $v0
/* 01D8 */ negu   $v0, $v0
/* 01DC */ andi   $t5, $v0, 0xFFFF
/* 01E0 */ or     $v0, $t5, $zero
.L1E4:
/* 01E4 */ lw     $a1, GOT_D_8008C950($gp)
/* 01E8 */ beqz   $t6, .L208
/* 01EC */ addiu  $a2, $zero, 0x5A
/* 01F0 */ lbu    $t7, 0x0($a1)
/* 01F4 */ multu  $t7, $a2
/* 01F8 */ mflo   $t8
/* 01FC */ addu   $v0, $v0, $t8
/* 0200 */ andi   $t0, $v0, 0xFFFF
/* 0204 */ or     $v0, $t0, $zero
.L208:
/* 0208 */ beqz   $t9, .L224
/* 020C */ andi   $t3, $a0, 0x4
/* 0210 */ lbu    $t1, 0x0($a1)
/* 0214 */ multu  $t1, $a2
/* 0218 */ mflo   $v1
/* 021C */ andi   $t2, $v1, 0xFFFF
/* 0220 */ or     $v1, $t2, $zero
.L224:
/* 0224 */ beql   $t3, $zero, .L248
/* 0228 */ lh     $t7, 0x0($s0)
/* 022C */ lbu    $t4, 0x0($a1)
/* 0230 */ multu  $t4, $a2
/* 0234 */ mflo   $t5
/* 0238 */ subu   $v1, $v1, $t5
/* 023C */ andi   $t6, $v1, 0xFFFF
/* 0240 */ or     $v1, $t6, $zero
/* 0244 */ lh     $t7, 0x0($s0)
.L248:
/* 0248 */ lh     $t0, 0x2($s0)
/* 024C */ addu   $t8, $t7, $v0
/* 0250 */ sh     $t8, 0x0($s0)
/* 0254 */ lh     $a0, 0x0($s0)
/* 0258 */ addu   $t9, $t0, $v1
/* 025C */ sh     $t9, 0x2($s0)
/* 0260 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0264 */ addiu  $a0, $a0, -0x4000
/* 0268 */ sll    $t1, $a0, 16
/* 026C */ jalr   $t9
/* 0270 */ sra    $a0, $t1, 16
/* 0274 */ lw     $gp, 0x28($sp)
/* 0278 */ swc1   $f0, 0x40($sp)
/* 027C */ lh     $a0, 0x0($s0)
/* 0280 */ lw     $t9, GOT_sinCosF_B($gp)
/* 0284 */ addiu  $a0, $a0, -0x4000
/* 0288 */ sll    $t3, $a0, 16
/* 028C */ jalr   $t9
/* 0290 */ sra    $a0, $t3, 16
/* 0294 */ lw     $gp, 0x28($sp)
/* 0298 */ swc1   $f0, 0x3C($sp)
/* 029C */ lh     $a0, 0x2($s0)
/* 02A0 */ lw     $t9, GOT_sinCosF_B($gp)
/* 02A4 */ jalr   $t9
/* 02A8 */ nop
/* 02AC */ lw     $gp, 0x28($sp)
/* 02B0 */ swc1   $f0, 0x38($sp)
/* 02B4 */ lh     $a0, 0x2($s0)
/* 02B8 */ lw     $t9, GOT_sinCosF_A($gp)
/* 02BC */ jalr   $t9
/* 02C0 */ nop
/* 02C4 */ lw     $gp, 0x28($sp)
/* 02C8 */ lwc1   $f6, 0x38($sp)
/* 02CC */ lwc1   $f8, 0x3C($sp)
/* 02D0 */ lw     $t5, GOT_bss($gp)
/* 02D4 */ lw     $v0, 0x30($sp)
/* 02D8 */ lwc1   $f10, 0x40($sp)
/* 02DC */ lw     $t5, %lo(bss_0)($t5)
/* 02E0 */ lwc1   $f18, 0x18($v0)
/* 02E4 */ lui    $at, 0x41A0
/* 02E8 */ lwc1   $f12, 0x0($t5)
/* 02EC */ mul.s  $f16, $f12, $f0
/* 02F0 */ nop
/* 02F4 */ mul.s  $f2, $f12, $f6
/* 02F8 */ nop
/* 02FC */ mul.s  $f14, $f2, $f8
/* 0300 */ mtc1   $at, $f8
/* 0304 */ mul.s  $f2, $f2, $f10
/* 0308 */ add.s  $f4, $f18, $f14
/* 030C */ swc1   $f4, 0xC($s0)
/* 0310 */ lwc1   $f6, 0x1C($v0)
/* 0314 */ add.s  $f10, $f6, $f8
/* 0318 */ add.s  $f18, $f10, $f16
/* 031C */ swc1   $f18, 0x10($s0)
/* 0320 */ lwc1   $f4, 0x20($v0)
/* 0324 */ add.s  $f6, $f4, $f2
/* 0328 */ swc1   $f6, 0x14($s0)
.L32C:
/* 032C */ lw     $ra, 0x2C($sp)
/* 0330 */ lw     $s0, 0x24($sp)
/* 0334 */ addiu  $sp, $sp, 0x58
/* 0338 */ jr     $ra
/* 033C */ nop

# Frees the record.
# export 2
glabel camOrbitEnd
/* 0340 */ lui    $gp, 0x0
/* 0344 */ ori    $gp, $gp, 0x0
/* 0348 */ nop
/* 034C */ addiu  $sp, $sp, -0x20
/* 0350 */ sw     $ra, 0x1C($sp)
/* 0354 */ sw     $gp, 0x18($sp)
/* 0358 */ sw     $a0, 0x20($sp)
/* 035C */ lw     $t9, GOT_mmFree($gp)
/* 0360 */ lw     $a0, GOT_bss($gp)
/* 0364 */ jalr   $t9
/* 0368 */ lw     $a0, %lo(bss_0)($a0)
/* 036C */ lw     $gp, 0x18($sp)
/* 0370 */ lw     $ra, 0x1C($sp)
/* 0374 */ addiu  $sp, $sp, 0x20
/* 0378 */ jr     $ra
/* 037C */ nop

# export 3 (values from camcontrolCallExport3): does nothing
# export 3
glabel camOrbitEmptySetValues
/* 0380 */ sw     $a0, 0x0($sp)
/* 0384 */ sw     $a1, 0x4($sp)
/* 0388 */ jr     $ra
/* 038C */ nop

dll_bss
bss_0: .space 0x10
