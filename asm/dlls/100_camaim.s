# DLL 100 (id 0x64): camaim (turns with the player's aim, distance cut by walls; Sabre asks for it for spell aiming (state 58))
# text 0x480, rodata 0x0, data 0x10, bss 0x10
.include "dll.inc"

dll_header 4, 1, 1
dll_ctor   camaim_ctor
dll_dtor   camaim_dtor
dll_export camaimStart  # 0
dll_export camaimUpdate  # 1
dll_export camaimEmptyEnd  # 2
dll_export camaimEmptySetValues  # 3
dll_header_end

dll_got
got_import D_8008C950, 0x10
got_import sinCosF_A, 0x14
got_import sinCosF_B, 0x18
got_import geomBoxOfSpheres, 0x1C
got_import hitTrackCollect, 0x20
got_import hitTrackMoveSpheres, 0x24
got_import sqrtf, 0x28
dll_gp_relocs
    .word camaimStart
    .word camaimUpdate
    .word camaimMeasureDistance
dll_data_relocs
dll_got_end

dll_text

glabel camaim_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel camaim_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Measures the free distance.
# export 0
glabel camaimStart
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x24($sp)
/* 0034 */ sw     $a2, 0x28($sp)
/* 0038 */ lw     $t9, GOT_text($gp)
/* 003C */ lw     $a2, GOT_bss($gp)
/* 0040 */ lw     $a1, 0xA0($a0)
/* 0044 */ addiu  $t9, $t9, %lo(camaimMeasureDistance)
/* 0048 */ jalr   $t9
/* 004C */ addiu  $a2, $a2, %lo(bss_0)
/* 0050 */ lw     $gp, 0x18($sp)
/* 0054 */ lw     $ra, 0x1C($sp)
/* 0058 */ addiu  $sp, $sp, 0x20
/* 005C */ jr     $ra
/* 0060 */ nop

# Per frame: turns with the aim angles of the player.
# export 1
glabel camaimUpdate
/* 0064 */ lui    $gp, 0x0
/* 0068 */ ori    $gp, $gp, 0x0
/* 006C */ nop
/* 0070 */ addiu  $sp, $sp, -0x50
/* 0074 */ sw     $s0, 0x14($sp)
/* 0078 */ or     $s0, $a0, $zero
/* 007C */ sw     $ra, 0x1C($sp)
/* 0080 */ sw     $gp, 0x18($sp)
/* 0084 */ lw     $at, GOT_bss($gp)
/* 0088 */ lbu    $t6, 0x11A($s0)
/* 008C */ lw     $a0, 0xA0($s0)
/* 0090 */ lwc1   $f12, %lo(bss_0)($at)
/* 0094 */ lw     $at, GOT_bss($gp)
/* 0098 */ ori    $t7, $t6, 0x2
/* 009C */ sb     $t7, 0x11A($s0)
/* 00A0 */ sw     $a0, 0x4C($sp)
/* 00A4 */ swc1   $f12, %lo(bss_4)($at)
/* 00A8 */ lw     $t8, 0x68($a0)
/* 00AC */ addiu  $a1, $sp, 0x2E
/* 00B0 */ addiu  $a2, $sp, 0x2C
/* 00B4 */ lw     $t9, 0x0($t8)
/* 00B8 */ lw     $t9, 0xFC($t9)
/* 00BC */ jalr   $t9
/* 00C0 */ nop
/* 00C4 */ lw     $a0, 0x4C($sp)
/* 00C8 */ lh     $t0, 0x2E($sp)
/* 00CC */ lh     $t5, 0x2C($sp)
/* 00D0 */ lh     $t2, 0x0($a0)
/* 00D4 */ sra    $t1, $t0, 1
/* 00D8 */ ori    $at, $zero, 0x8000
/* 00DC */ subu   $t3, $t1, $t2
/* 00E0 */ lw     $gp, 0x18($sp)
/* 00E4 */ addu   $t4, $t3, $at
/* 00E8 */ sra    $t6, $t5, 1
/* 00EC */ sh     $t4, 0x2E($sp)
/* 00F0 */ sh     $t6, 0x2C($sp)
/* 00F4 */ lwc1   $f4, 0xC($a0)
/* 00F8 */ lw     $at, GOT_data($gp)
/* 00FC */ sll    $t9, $t4, 16
/* 0100 */ swc1   $f4, 0x28($sp)
/* 0104 */ lwc1   $f6, 0x10($a0)
/* 0108 */ lwc1   $f8, %lo(data_0)($at)
/* 010C */ sra    $t0, $t9, 16
/* 0110 */ ori    $v1, $zero, 0x8001
/* 0114 */ add.s  $f10, $f6, $f8
/* 0118 */ swc1   $f10, 0x24($sp)
/* 011C */ lwc1   $f16, 0x14($a0)
/* 0120 */ swc1   $f16, 0x20($sp)
/* 0124 */ lh     $t7, 0x0($s0)
/* 0128 */ andi   $t8, $t7, 0xFFFF
/* 012C */ subu   $t1, $t0, $t8
/* 0130 */ sll    $t2, $t1, 16
/* 0134 */ sra    $t3, $t2, 16
/* 0138 */ slt    $at, $t3, $v1
/* 013C */ bnez   $at, .L154
/* 0140 */ sh     $t1, 0x2E($sp)
/* 0144 */ lui    $at, 0xFFFF
/* 0148 */ ori    $at, $at, 0x1
/* 014C */ addu   $t9, $t1, $at
/* 0150 */ sh     $t9, 0x2E($sp)
.L154:
/* 0154 */ lh     $v0, 0x2E($sp)
/* 0158 */ slti   $at, $v0, -0x8000
/* 015C */ beqz   $at, .L16C
/* 0160 */ ori    $at, $zero, 0xFFFF
/* 0164 */ addu   $t8, $v0, $at
/* 0168 */ sh     $t8, 0x2E($sp)
.L16C:
/* 016C */ lw     $a1, GOT_D_8008C950($gp)
/* 0170 */ lh     $t2, 0x2E($sp)
/* 0174 */ lh     $t6, 0x0($s0)
/* 0178 */ lbu    $t3, 0x0($a1)
/* 017C */ lh     $t9, 0x2($s0)
/* 0180 */ multu  $t2, $t3
/* 0184 */ andi   $t0, $t9, 0xFFFF
/* 0188 */ mflo   $t1
/* 018C */ sra    $t5, $t1, 3
/* 0190 */ addu   $t7, $t6, $t5
/* 0194 */ sh     $t7, 0x0($s0)
/* 0198 */ lh     $t4, 0x2C($sp)
/* 019C */ subu   $t8, $t4, $t0
/* 01A0 */ sll    $t2, $t8, 16
/* 01A4 */ sra    $t3, $t2, 16
/* 01A8 */ slt    $at, $t3, $v1
/* 01AC */ bnez   $at, .L1C4
/* 01B0 */ sh     $t8, 0x2C($sp)
/* 01B4 */ lui    $at, 0xFFFF
/* 01B8 */ ori    $at, $at, 0x1
/* 01BC */ addu   $t9, $t8, $at
/* 01C0 */ sh     $t9, 0x2C($sp)
.L1C4:
/* 01C4 */ lh     $v0, 0x2C($sp)
/* 01C8 */ slti   $at, $v0, -0x8000
/* 01CC */ beqz   $at, .L1DC
/* 01D0 */ ori    $at, $zero, 0xFFFF
/* 01D4 */ addu   $t0, $v0, $at
/* 01D8 */ sh     $t0, 0x2C($sp)
.L1DC:
/* 01DC */ lh     $t2, 0x2C($sp)
/* 01E0 */ lbu    $t3, 0x0($a1)
/* 01E4 */ lh     $t6, 0x2($s0)
/* 01E8 */ lh     $a0, 0x0($s0)
/* 01EC */ multu  $t2, $t3
/* 01F0 */ addiu  $a0, $a0, -0x4000
/* 01F4 */ sll    $t7, $a0, 16
/* 01F8 */ sra    $a0, $t7, 16
/* 01FC */ mflo   $t8
/* 0200 */ sra    $t1, $t8, 3
/* 0204 */ addu   $t5, $t6, $t1
/* 0208 */ sh     $t5, 0x2($s0)
/* 020C */ lw     $t9, GOT_sinCosF_A($gp)
/* 0210 */ jalr   $t9
/* 0214 */ nop
/* 0218 */ lw     $gp, 0x18($sp)
/* 021C */ swc1   $f0, 0x3C($sp)
/* 0220 */ lh     $a0, 0x0($s0)
/* 0224 */ lw     $t9, GOT_sinCosF_B($gp)
/* 0228 */ addiu  $a0, $a0, -0x4000
/* 022C */ sll    $t4, $a0, 16
/* 0230 */ jalr   $t9
/* 0234 */ sra    $a0, $t4, 16
/* 0238 */ lw     $gp, 0x18($sp)
/* 023C */ swc1   $f0, 0x38($sp)
/* 0240 */ lh     $a0, 0x2($s0)
/* 0244 */ lw     $t9, GOT_sinCosF_B($gp)
/* 0248 */ jalr   $t9
/* 024C */ nop
/* 0250 */ lw     $gp, 0x18($sp)
/* 0254 */ swc1   $f0, 0x34($sp)
/* 0258 */ lh     $a0, 0x2($s0)
/* 025C */ lw     $t9, GOT_sinCosF_A($gp)
/* 0260 */ jalr   $t9
/* 0264 */ nop
/* 0268 */ lw     $gp, 0x18($sp)
/* 026C */ lwc1   $f18, 0x34($sp)
/* 0270 */ lwc1   $f6, 0x38($sp)
/* 0274 */ lw     $at, GOT_bss($gp)
/* 0278 */ lwc1   $f4, 0x28($sp)
/* 027C */ lwc1   $f12, %lo(bss_4)($at)
/* 0280 */ mul.s  $f2, $f12, $f18
/* 0284 */ nop
/* 0288 */ mul.s  $f8, $f2, $f6
/* 028C */ add.s  $f10, $f4, $f8
/* 0290 */ mul.s  $f18, $f12, $f0
/* 0294 */ swc1   $f10, 0xC($s0)
/* 0298 */ lwc1   $f16, 0x24($sp)
/* 029C */ add.s  $f6, $f16, $f18
/* 02A0 */ swc1   $f6, 0x10($s0)
/* 02A4 */ lwc1   $f8, 0x3C($sp)
/* 02A8 */ lwc1   $f4, 0x20($sp)
/* 02AC */ mul.s  $f10, $f2, $f8
/* 02B0 */ add.s  $f16, $f4, $f10
/* 02B4 */ swc1   $f16, 0x14($s0)
/* 02B8 */ lw     $ra, 0x1C($sp)
/* 02BC */ lw     $s0, 0x14($sp)
/* 02C0 */ jr     $ra
/* 02C4 */ addiu  $sp, $sp, 0x50

# export 2: does nothing
# export 2
glabel camaimEmptyEnd
/* 02C8 */ sw     $a0, 0x0($sp)
/* 02CC */ jr     $ra
/* 02D0 */ nop

# export 3 (values from camcontrolCallExport3): does nothing
# export 3
glabel camaimEmptySetValues
/* 02D4 */ sw     $a0, 0x0($sp)
/* 02D8 */ sw     $a1, 0x4($sp)
/* 02DC */ jr     $ra
/* 02E0 */ nop

# Free distance from the player, up to 60.
glabel camaimMeasureDistance
/* 02E4 */ lui    $gp, 0x0
/* 02E8 */ ori    $gp, $gp, 0x0
/* 02EC */ nop
/* 02F0 */ addiu  $sp, $sp, -0xD8
/* 02F4 */ sw     $s0, 0x1C($sp)
/* 02F8 */ or     $s0, $a1, $zero
/* 02FC */ sw     $ra, 0x24($sp)
/* 0300 */ sw     $gp, 0x20($sp)
/* 0304 */ sw     $a0, 0xD8($sp)
/* 0308 */ sw     $a2, 0xE0($sp)
/* 030C */ lw     $t9, GOT_sinCosF_A($gp)
/* 0310 */ lh     $a0, 0x0($s0)
/* 0314 */ jalr   $t9
/* 0318 */ nop
/* 031C */ lw     $gp, 0x20($sp)
/* 0320 */ swc1   $f0, 0xD4($sp)
/* 0324 */ lh     $a0, 0x0($s0)
/* 0328 */ lw     $t9, GOT_sinCosF_B($gp)
/* 032C */ jalr   $t9
/* 0330 */ nop
/* 0334 */ lui    $at, 0x4270
/* 0338 */ mtc1   $at, $f2
/* 033C */ lwc1   $f6, 0xD4($sp)
/* 0340 */ lwc1   $f4, 0x18($s0)
/* 0344 */ lui    $at, 0x4214
/* 0348 */ mul.s  $f8, $f6, $f2
/* 034C */ mtc1   $at, $f18
/* 0350 */ lw     $gp, 0x20($sp)
/* 0354 */ lui    $at, 0x4090
/* 0358 */ addiu  $t6, $zero, -0x1
/* 035C */ lw     $t9, GOT_geomBoxOfSpheres($gp)
/* 0360 */ addiu  $t7, $zero, 0x4
/* 0364 */ add.s  $f10, $f4, $f8
/* 0368 */ mul.s  $f8, $f0, $f2
/* 036C */ addiu  $t8, $zero, 0x1
/* 0370 */ addiu  $a0, $sp, 0x98
/* 0374 */ swc1   $f10, 0xB0($sp)
/* 0378 */ lwc1   $f16, 0x1C($s0)
/* 037C */ addiu  $a1, $sp, 0xBC
/* 0380 */ addiu  $a2, $sp, 0xB0
/* 0384 */ add.s  $f6, $f16, $f18
/* 0388 */ addiu  $a3, $sp, 0x6C
/* 038C */ swc1   $f6, 0xB4($sp)
/* 0390 */ lwc1   $f4, 0x20($s0)
/* 0394 */ lwc1   $f18, 0xB4($sp)
/* 0398 */ add.s  $f10, $f4, $f8
/* 039C */ mtc1   $at, $f4
/* 03A0 */ swc1   $f10, 0xB8($sp)
/* 03A4 */ lwc1   $f16, 0x18($s0)
/* 03A8 */ swc1   $f18, 0xC0($sp)
/* 03AC */ swc1   $f16, 0xBC($sp)
/* 03B0 */ lwc1   $f6, 0x20($s0)
/* 03B4 */ sb     $t6, 0x7C($sp)
/* 03B8 */ sb     $t7, 0x80($sp)
/* 03BC */ sw     $t8, 0x10($sp)
/* 03C0 */ swc1   $f4, 0x6C($sp)
/* 03C4 */ jalr   $t9
/* 03C8 */ swc1   $f6, 0xC4($sp)
/* 03CC */ lw     $gp, 0x20($sp)
/* 03D0 */ or     $a0, $s0, $zero
/* 03D4 */ addiu  $a1, $sp, 0x98
/* 03D8 */ lw     $t9, GOT_hitTrackCollect($gp)
/* 03DC */ addiu  $a2, $zero, 0x1
/* 03E0 */ jalr   $t9
/* 03E4 */ nop
/* 03E8 */ lw     $gp, 0x20($sp)
/* 03EC */ addiu  $t9, $sp, 0x2C
/* 03F0 */ sw     $t9, 0x10($sp)
/* 03F4 */ lw     $t9, GOT_hitTrackMoveSpheres($gp)
/* 03F8 */ or     $a0, $s0, $zero
/* 03FC */ addiu  $a1, $sp, 0xBC
/* 0400 */ addiu  $a2, $sp, 0xB0
/* 0404 */ addiu  $a3, $zero, 0x1
/* 0408 */ jalr   $t9
/* 040C */ sw     $zero, 0x14($sp)
/* 0410 */ beqz   $v0, .L458
/* 0414 */ lw     $gp, 0x20($sp)
/* 0418 */ lwc1   $f8, 0xB0($sp)
/* 041C */ lwc1   $f10, 0xBC($sp)
/* 0420 */ lwc1   $f16, 0xB8($sp)
/* 0424 */ lwc1   $f18, 0xC4($sp)
/* 0428 */ sub.s  $f0, $f8, $f10
/* 042C */ lw     $t9, GOT_sqrtf($gp)
/* 0430 */ sub.s  $f2, $f16, $f18
/* 0434 */ mul.s  $f6, $f0, $f0
/* 0438 */ nop
/* 043C */ mul.s  $f4, $f2, $f2
/* 0440 */ jalr   $t9
/* 0444 */ add.s  $f12, $f6, $f4
/* 0448 */ lw     $t0, 0xE0($sp)
/* 044C */ lw     $gp, 0x20($sp)
/* 0450 */ b      .L468
/* 0454 */ swc1   $f0, 0x0($t0)
.L458:
/* 0458 */ lui    $at, 0x4270
/* 045C */ mtc1   $at, $f8
/* 0460 */ lw     $t1, 0xE0($sp)
/* 0464 */ swc1   $f8, 0x0($t1)
.L468:
/* 0468 */ lw     $ra, 0x24($sp)
/* 046C */ lw     $s0, 0x1C($sp)
/* 0470 */ addiu  $sp, $sp, 0xD8
/* 0474 */ jr     $ra
/* 0478 */ nop
/* 047C */ nop

dll_data
data_0:
    .word 0x42140000  # 37f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x4
bss_4: .space 0xC
