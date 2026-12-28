# DLL 500 (id 0x8123): SHVineDoor (objects: SHVineDoor)
# text 0x3E0, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   SHVineDoor_ctor
dll_dtor   SHVineDoor_dtor
dll_export SHVineDoor_setup  # 0
dll_export SHVineDoor_control  # 1
dll_export SHVineDoor_update  # 2
dll_export SHVineDoor_print  # 3
dll_export SHVineDoor_free  # 4
dll_export SHVineDoor_getModelFlags  # 5
dll_export SHVineDoor_getStateSize  # 6
dll_header_end

dll_got
got_import sinCosF_A, 0x10
got_import sinCosF_B, 0x14
got_import objGetPlayer, 0x18
got_import vec3fDistanceSquaredXZ, 0x1C
got_import D_8008C958, 0x20
got_import objAdvanceAnim, 0x24
got_import camGetActive, 0x28
got_import bitTableGet, 0x2C
got_import bitTableSet, 0x30
dll_gp_relocs
    .word SHVineDoor_setup
    .word SHVineDoor_control
    .word SHVineDoor_toggleSideBit
dll_data_relocs
dll_got_end

dll_text

glabel SHVineDoor_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SHVineDoor_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SHVineDoor_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ lb     $t6, 0x18($a1)
/* 0040 */ lhu    $t8, 0xB0($a2)
/* 0044 */ lw     $v0, 0xB8($a2)
/* 0048 */ sll    $t7, $t6, 8
/* 004C */ ori    $t9, $t8, 0x6000
/* 0050 */ sh     $t7, 0x0($a2)
/* 0054 */ sh     $t9, 0xB0($a2)
/* 0058 */ lw     $t9, GOT_sinCosF_A($gp)
/* 005C */ lh     $a0, 0x0($a2)
/* 0060 */ sw     $a2, 0x28($sp)
/* 0064 */ jalr   $t9
/* 0068 */ sw     $v0, 0x24($sp)
/* 006C */ lw     $v0, 0x24($sp)
/* 0070 */ lw     $gp, 0x18($sp)
/* 0074 */ lw     $a2, 0x28($sp)
/* 0078 */ swc1   $f0, 0x4($v0)
/* 007C */ lw     $t9, GOT_sinCosF_B($gp)
/* 0080 */ lh     $a0, 0x0($a2)
/* 0084 */ jalr   $t9
/* 0088 */ nop
/* 008C */ lw     $v0, 0x24($sp)
/* 0090 */ lw     $a2, 0x28($sp)
/* 0094 */ lw     $gp, 0x18($sp)
/* 0098 */ swc1   $f0, 0x8($v0)
/* 009C */ lwc1   $f4, 0x4($v0)
/* 00A0 */ lwc1   $f6, 0xC($a2)
/* 00A4 */ lwc1   $f10, 0x14($a2)
/* 00A8 */ mul.s  $f8, $f4, $f6
/* 00AC */ nop
/* 00B0 */ mul.s  $f16, $f0, $f10
/* 00B4 */ add.s  $f18, $f8, $f16
/* 00B8 */ neg.s  $f4, $f18
/* 00BC */ swc1   $f4, 0xC($v0)
/* 00C0 */ lw     $ra, 0x1C($sp)
/* 00C4 */ jr     $ra
/* 00C8 */ addiu  $sp, $sp, 0x28

# export 1
glabel SHVineDoor_control
/* 00CC */ lui    $gp, 0x0
/* 00D0 */ ori    $gp, $gp, 0x0
/* 00D4 */ nop
/* 00D8 */ addiu  $sp, $sp, -0x30
/* 00DC */ sw     $ra, 0x1C($sp)
/* 00E0 */ sw     $gp, 0x18($sp)
/* 00E4 */ sw     $s0, 0x14($sp)
/* 00E8 */ sw     $a0, 0x30($sp)
/* 00EC */ lw     $t9, GOT_objGetPlayer($gp)
/* 00F0 */ lw     $t6, 0x30($sp)
/* 00F4 */ jalr   $t9
/* 00F8 */ lw     $s0, 0xB8($t6)
/* 00FC */ lbu    $v1, 0x11($s0)
/* 0100 */ lw     $t7, 0x30($sp)
/* 0104 */ lw     $gp, 0x18($sp)
/* 0108 */ or     $a2, $v0, $zero
/* 010C */ beqz   $v1, .L138
/* 0110 */ lw     $a3, 0x4C($t7)
/* 0114 */ addiu  $at, $zero, 0x1
/* 0118 */ beq    $v1, $at, .L1A0
/* 011C */ addiu  $at, $zero, 0x2
/* 0120 */ beq    $v1, $at, .L1D4
/* 0124 */ addiu  $at, $zero, 0x3
/* 0128 */ beql   $v1, $at, .L220
/* 012C */ lbu    $t1, 0x10($s0)
/* 0130 */ b      .L230
/* 0134 */ nop
.L138:
/* 0138 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 013C */ lw     $a0, 0x30($sp)
/* 0140 */ addiu  $a1, $a2, 0x18
/* 0144 */ sw     $a3, 0x24($sp)
/* 0148 */ jalr   $t9
/* 014C */ addiu  $a0, $a0, 0x18
/* 0150 */ lw     $gp, 0x18($sp)
/* 0154 */ lw     $a3, 0x24($sp)
/* 0158 */ addiu  $t8, $zero, 0x3
/* 015C */ lw     $at, GOT_ro($gp)
/* 0160 */ or     $a0, $s0, $zero
/* 0164 */ lwc1   $f4, %lo(ro_0)($at)
/* 0168 */ c.lt.s $f0, $f4
/* 016C */ nop
/* 0170 */ bc1f   .L230
/* 0174 */ nop
/* 0178 */ lw     $at, GOT_ro($gp)
/* 017C */ lw     $t9, GOT_text($gp)
/* 0180 */ or     $a1, $a3, $zero
/* 0184 */ lwc1   $f6, %lo(ro_4)($at)
/* 0188 */ addiu  $t9, $t9, %lo(SHVineDoor_toggleSideBit)
/* 018C */ sb     $t8, 0x11($s0)
/* 0190 */ jalr   $t9
/* 0194 */ swc1   $f6, 0x0($s0)
/* 0198 */ b      .L230
/* 019C */ lw     $gp, 0x18($sp)
.L1A0:
/* 01A0 */ lbu    $t9, 0x10($s0)
/* 01A4 */ or     $a0, $s0, $zero
/* 01A8 */ or     $a1, $a3, $zero
/* 01AC */ beqz   $t9, .L230
/* 01B0 */ nop
/* 01B4 */ lw     $t9, GOT_text($gp)
/* 01B8 */ mtc1   $zero, $f8
/* 01BC */ sb     $zero, 0x11($s0)
/* 01C0 */ addiu  $t9, $t9, %lo(SHVineDoor_toggleSideBit)
/* 01C4 */ jalr   $t9
/* 01C8 */ swc1   $f8, 0x0($s0)
/* 01CC */ b      .L230
/* 01D0 */ lw     $gp, 0x18($sp)
.L1D4:
/* 01D4 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 01D8 */ lw     $a0, 0x30($sp)
/* 01DC */ addiu  $a1, $a2, 0x18
/* 01E0 */ jalr   $t9
/* 01E4 */ addiu  $a0, $a0, 0x18
/* 01E8 */ lw     $gp, 0x18($sp)
/* 01EC */ lw     $at, GOT_ro($gp)
/* 01F0 */ lwc1   $f10, %lo(ro_8)($at)
/* 01F4 */ c.lt.s $f10, $f0
/* 01F8 */ nop
/* 01FC */ bc1f   .L230
/* 0200 */ nop
/* 0204 */ lw     $at, GOT_ro($gp)
/* 0208 */ addiu  $t0, $zero, 0x1
/* 020C */ lwc1   $f16, %lo(ro_C)($at)
/* 0210 */ sb     $t0, 0x11($s0)
/* 0214 */ b      .L230
/* 0218 */ swc1   $f16, 0x0($s0)
/* 021C */ lbu    $t1, 0x10($s0)
.L220:
/* 0220 */ addiu  $t2, $zero, 0x2
/* 0224 */ beqz   $t1, .L230
/* 0228 */ nop
/* 022C */ sb     $t2, 0x11($s0)
.L230:
/* 0230 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0234 */ lw     $a2, GOT_D_8008C958($gp)
/* 0238 */ lw     $a0, 0x30($sp)
/* 023C */ lw     $a1, 0x0($s0)
/* 0240 */ or     $a3, $zero, $zero
/* 0244 */ jalr   $t9
/* 0248 */ lw     $a2, 0x0($a2)
/* 024C */ lw     $gp, 0x18($sp)
/* 0250 */ sb     $v0, 0x10($s0)
/* 0254 */ lw     $ra, 0x1C($sp)
/* 0258 */ lw     $s0, 0x14($sp)
/* 025C */ addiu  $sp, $sp, 0x30
/* 0260 */ jr     $ra
/* 0264 */ nop

# export 2
glabel SHVineDoor_update
/* 0268 */ sw     $a0, 0x0($sp)
/* 026C */ jr     $ra
/* 0270 */ nop

# export 3
glabel SHVineDoor_print
/* 0274 */ sw     $a0, 0x0($sp)
/* 0278 */ sw     $a1, 0x4($sp)
/* 027C */ sw     $a2, 0x8($sp)
/* 0280 */ sw     $a3, 0xC($sp)
/* 0284 */ jr     $ra
/* 0288 */ nop

# export 4
glabel SHVineDoor_free
/* 028C */ sw     $a0, 0x0($sp)
/* 0290 */ sw     $a1, 0x4($sp)
/* 0294 */ jr     $ra
/* 0298 */ nop

# export 5
glabel SHVineDoor_getModelFlags
/* 029C */ sw     $a0, 0x0($sp)
/* 02A0 */ or     $v0, $zero, $zero
/* 02A4 */ jr     $ra
/* 02A8 */ nop

# export 6
glabel SHVineDoor_getStateSize
/* 02AC */ sw     $a0, 0x0($sp)
/* 02B0 */ sw     $a1, 0x4($sp)
/* 02B4 */ addiu  $v0, $zero, 0x14
/* 02B8 */ jr     $ra
/* 02BC */ nop

# On opening and when shut: toggles the bit for the side of the door the camera is on.
glabel SHVineDoor_toggleSideBit
/* 02C0 */ lui    $gp, 0x0
/* 02C4 */ ori    $gp, $gp, 0x0
/* 02C8 */ nop
/* 02CC */ addiu  $sp, $sp, -0x20
/* 02D0 */ sw     $ra, 0x1C($sp)
/* 02D4 */ sw     $gp, 0x18($sp)
/* 02D8 */ or     $a2, $a1, $zero
/* 02DC */ lw     $t9, GOT_camGetActive($gp)
/* 02E0 */ sw     $a0, 0x20($sp)
/* 02E4 */ sw     $a2, 0x24($sp)
/* 02E8 */ jalr   $t9
/* 02EC */ nop
/* 02F0 */ lw     $a0, 0x20($sp)
/* 02F4 */ lwc1   $f6, 0xC($v0)
/* 02F8 */ lwc1   $f16, 0x14($v0)
/* 02FC */ lwc1   $f4, 0x4($a0)
/* 0300 */ lwc1   $f10, 0x8($a0)
/* 0304 */ lw     $gp, 0x18($sp)
/* 0308 */ mul.s  $f8, $f4, $f6
/* 030C */ lwc1   $f6, 0xC($a0)
/* 0310 */ lw     $a2, 0x24($sp)
/* 0314 */ mul.s  $f18, $f10, $f16
/* 0318 */ mtc1   $zero, $f10
/* 031C */ add.s  $f4, $f8, $f18
/* 0320 */ add.s  $f0, $f4, $f6
/* 0324 */ c.lt.s $f0, $f10
/* 0328 */ nop
/* 032C */ bc1fl  .L384
/* 0330 */ lh     $a0, 0x20($a2)
/* 0334 */ lh     $a0, 0x1E($a2)
/* 0338 */ addiu  $at, $zero, -0x1
/* 033C */ beql   $a0, $at, .L3D4
/* 0340 */ lw     $ra, 0x1C($sp)
/* 0344 */ lw     $t9, GOT_bitTableGet($gp)
/* 0348 */ sw     $a2, 0x24($sp)
/* 034C */ jalr   $t9
/* 0350 */ nop
/* 0354 */ lw     $a2, 0x24($sp)
/* 0358 */ lw     $gp, 0x18($sp)
/* 035C */ lh     $t7, 0x1A($a2)
/* 0360 */ lw     $t9, GOT_bitTableSet($gp)
/* 0364 */ lh     $a0, 0x1E($a2)
/* 0368 */ xor    $a1, $v0, $t7
/* 036C */ andi   $t8, $a1, 0xFF
/* 0370 */ jalr   $t9
/* 0374 */ or     $a1, $t8, $zero
/* 0378 */ b      .L3D0
/* 037C */ lw     $gp, 0x18($sp)
/* 0380 */ lh     $a0, 0x20($a2)
.L384:
/* 0384 */ addiu  $at, $zero, -0x1
/* 0388 */ beql   $a0, $at, .L3D4
/* 038C */ lw     $ra, 0x1C($sp)
/* 0390 */ lw     $t9, GOT_bitTableGet($gp)
/* 0394 */ sw     $a2, 0x24($sp)
/* 0398 */ jalr   $t9
/* 039C */ nop
/* 03A0 */ lw     $a2, 0x24($sp)
/* 03A4 */ lw     $gp, 0x18($sp)
/* 03A8 */ or     $t9, $v0, $zero
/* 03AC */ lh     $t0, 0x1C($a2)
/* 03B0 */ lh     $a0, 0x20($a2)
/* 03B4 */ xor    $a1, $t9, $t0
/* 03B8 */ lw     $t9, GOT_bitTableSet($gp)
/* 03BC */ andi   $t1, $a1, 0xFF
/* 03C0 */ or     $a1, $t1, $zero
/* 03C4 */ jalr   $t9
/* 03C8 */ nop
/* 03CC */ lw     $gp, 0x18($sp)
.L3D0:
/* 03D0 */ lw     $ra, 0x1C($sp)
.L3D4:
/* 03D4 */ addiu  $sp, $sp, 0x20
/* 03D8 */ jr     $ra
/* 03DC */ nop

dll_rodata
ro_0:
    .word 0x45992000  # 4900f
ro_4:
    .word 0x3C75C28F  # 0.015f
ro_8:
    .word 0x45FD2000  # 8100f
ro_C:
    .word 0xBC75C28F  # -0.015f
