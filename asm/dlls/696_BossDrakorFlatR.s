# DLL 696 (id 0x81E7): BossDrakorFlatR (objects: BossDrakorFlatR)
# text 0x430, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   BossDrakorFlatR_ctor
dll_dtor   BossDrakorFlatR_dtor
dll_export BossDrakorFlatR_setup  # 0
dll_export BossDrakorFlatR_control  # 1
dll_export BossDrakorFlatR_update  # 2
dll_export BossDrakorFlatR_print  # 3
dll_export BossDrakorFlatR_free  # 4
dll_export BossDrakorFlatR_getModelFlags  # 5
dll_export BossDrakorFlatR_getStateSize  # 6
dll_header_end

dll_got
got_import objGetList, 0x10
got_import sinCosF_A, 0x14
got_import sinCosF_B, 0x18
got_import D_8008C958, 0x1C
got_import objSetAttack, 0x20
dll_gp_relocs
    .word BossDrakorFlatR_setup
    .word BossDrakorFlatR_control
dll_data_relocs
dll_got_end

dll_text

glabel BossDrakorFlatR_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel BossDrakorFlatR_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel BossDrakorFlatR_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lui    $at, 0x42C8
/* 0028 */ mtc1   $at, $f0
/* 002C */ sw     $a1, 0x4($sp)
/* 0030 */ sw     $a2, 0x8($sp)
/* 0034 */ lhu    $t6, 0xB0($a0)
/* 0038 */ lw     $v0, 0xB8($a0)
/* 003C */ lw     $t3, GOT_text($gp)
/* 0040 */ ori    $t7, $t6, 0x6000
/* 0044 */ sh     $t7, 0xB0($a0)
/* 0048 */ swc1   $f0, 0x18($v0)
/* 004C */ swc1   $f0, 0x20($v0)
/* 0050 */ lhu    $t8, 0xB0($a0)
/* 0054 */ lwc1   $f4, 0xC($a0)
/* 0058 */ addiu  $t3, $t3, %lo(BossDrakorFlatR_seqCallback)
/* 005C */ ori    $t9, $t8, 0x6000
/* 0060 */ sh     $t9, 0xB0($a0)
/* 0064 */ swc1   $f4, 0x24($v0)
/* 0068 */ lwc1   $f6, 0x10($a0)
/* 006C */ swc1   $f6, 0x28($v0)
/* 0070 */ lwc1   $f8, 0x14($a0)
/* 0074 */ swc1   $f8, 0x2C($v0)
/* 0078 */ lh     $t0, 0x0($a0)
/* 007C */ sh     $t0, 0x30($v0)
/* 0080 */ lh     $t1, 0x2($a0)
/* 0084 */ sh     $t1, 0x32($v0)
/* 0088 */ lh     $t2, 0x4($a0)
/* 008C */ sh     $t2, 0x34($v0)
/* 0090 */ sw     $t3, 0xBC($a0)
/* 0094 */ jr     $ra
/* 0098 */ nop

# export 1
glabel BossDrakorFlatR_control
/* 009C */ lui    $gp, 0x0
/* 00A0 */ ori    $gp, $gp, 0x0
/* 00A4 */ nop
/* 00A8 */ addiu  $sp, $sp, -0x40
/* 00AC */ sw     $s1, 0x1C($sp)
/* 00B0 */ or     $s1, $a0, $zero
/* 00B4 */ sw     $ra, 0x24($sp)
/* 00B8 */ sw     $gp, 0x20($sp)
/* 00BC */ sw     $s0, 0x18($sp)
/* 00C0 */ lw     $s0, 0xB8($s1)
/* 00C4 */ lb     $t6, 0x36($s0)
/* 00C8 */ andi   $t7, $t6, 0x1
/* 00CC */ bnel   $t7, $zero, .L2FC
/* 00D0 */ lw     $ra, 0x24($sp)
/* 00D4 */ lw     $t8, 0x0($s0)
/* 00D8 */ bnel   $t8, $zero, .L154
/* 00DC */ lh     $t8, 0x4($s0)
/* 00E0 */ lw     $t9, GOT_objGetList($gp)
/* 00E4 */ addiu  $a0, $sp, 0x34
/* 00E8 */ addiu  $a1, $sp, 0x30
/* 00EC */ jalr   $t9
/* 00F0 */ nop
/* 00F4 */ lw     $v1, 0x34($sp)
/* 00F8 */ lw     $t9, 0x30($sp)
/* 00FC */ lw     $gp, 0x20($sp)
/* 0100 */ addiu  $a0, $zero, 0x366
/* 0104 */ slt    $at, $v1, $t9
/* 0108 */ beql   $at, $zero, .L154
/* 010C */ lh     $t8, 0x4($s0)
.L110:
/* 0110 */ lw     $t0, 0x34($sp)
/* 0114 */ sll    $t1, $t0, 2
/* 0118 */ addu   $t2, $v0, $t1
/* 011C */ lw     $v1, 0x0($t2)
/* 0120 */ lh     $t3, 0x46($v1)
/* 0124 */ bnel   $a0, $t3, .L13C
/* 0128 */ lw     $v1, 0x34($sp)
/* 012C */ sw     $v1, 0x0($s0)
/* 0130 */ lw     $t4, 0x30($sp)
/* 0134 */ sw     $t4, 0x34($sp)
/* 0138 */ lw     $v1, 0x34($sp)
.L13C:
/* 013C */ lw     $t5, 0x30($sp)
/* 0140 */ addiu  $v1, $v1, 0x1
/* 0144 */ slt    $at, $v1, $t5
/* 0148 */ bnez   $at, .L110
/* 014C */ sw     $v1, 0x34($sp)
/* 0150 */ lh     $t8, 0x4($s0)
.L154:
/* 0154 */ lh     $t6, 0x1E($s0)
/* 0158 */ lh     $t0, 0x1C($s0)
/* 015C */ addiu  $t9, $t8, -0x5B
/* 0160 */ sh     $t9, 0x4($s0)
/* 0164 */ lh     $t2, 0x4($s0)
/* 0168 */ addiu  $t7, $t6, 0xB6
/* 016C */ addiu  $t1, $t0, 0x2D8
/* 0170 */ sh     $t7, 0x1E($s0)
/* 0174 */ sh     $t1, 0x1C($s0)
/* 0178 */ sh     $t2, 0x0($s1)
/* 017C */ lw     $t9, GOT_sinCosF_A($gp)
/* 0180 */ lh     $a0, 0x1E($s0)
/* 0184 */ jalr   $t9
/* 0188 */ nop
/* 018C */ lui    $at, 0x3F80
/* 0190 */ mtc1   $at, $f4
/* 0194 */ lui    $at, 0x3F00
/* 0198 */ mtc1   $at, $f8
/* 019C */ add.s  $f6, $f0, $f4
/* 01A0 */ lw     $gp, 0x20($sp)
/* 01A4 */ lh     $a0, 0x4($s0)
/* 01A8 */ mul.s  $f10, $f6, $f8
/* 01AC */ swc1   $f10, 0x8($s0)
/* 01B0 */ lw     $t9, GOT_sinCosF_A($gp)
/* 01B4 */ jalr   $t9
/* 01B8 */ nop
/* 01BC */ lui    $at, 0x4391
/* 01C0 */ mtc1   $at, $f18
/* 01C4 */ lwc1   $f16, 0x8($s0)
/* 01C8 */ lui    $at, 0x4302
/* 01CC */ mtc1   $at, $f6
/* 01D0 */ mul.s  $f4, $f16, $f18
/* 01D4 */ lw     $t3, 0x0($s0)
/* 01D8 */ lw     $gp, 0x20($sp)
/* 01DC */ lh     $a0, 0x1C($s0)
/* 01E0 */ lwc1   $f16, 0xC($t3)
/* 01E4 */ add.s  $f8, $f6, $f4
/* 01E8 */ mul.s  $f10, $f0, $f8
/* 01EC */ add.s  $f18, $f10, $f16
/* 01F0 */ swc1   $f18, 0xC($s0)
/* 01F4 */ lw     $t9, GOT_sinCosF_A($gp)
/* 01F8 */ jalr   $t9
/* 01FC */ nop
/* 0200 */ lwc1   $f6, 0x20($s0)
/* 0204 */ lwc1   $f8, 0x8($s0)
/* 0208 */ lw     $t4, 0x0($s0)
/* 020C */ mul.s  $f4, $f0, $f6
/* 0210 */ lw     $gp, 0x20($sp)
/* 0214 */ lwc1   $f16, 0x10($t4)
/* 0218 */ lh     $a0, 0x4($s0)
/* 021C */ mul.s  $f10, $f4, $f8
/* 0220 */ add.s  $f18, $f10, $f16
/* 0224 */ swc1   $f18, 0x10($s0)
/* 0228 */ lw     $t9, GOT_sinCosF_B($gp)
/* 022C */ jalr   $t9
/* 0230 */ nop
/* 0234 */ lui    $at, 0x4391
/* 0238 */ mtc1   $at, $f4
/* 023C */ lwc1   $f6, 0x8($s0)
/* 0240 */ lui    $at, 0x4302
/* 0244 */ mtc1   $at, $f10
/* 0248 */ mul.s  $f8, $f6, $f4
/* 024C */ lw     $t5, 0x0($s0)
/* 0250 */ lw     $gp, 0x20($sp)
/* 0254 */ or     $a0, $s1, $zero
/* 0258 */ lwc1   $f6, 0x14($t5)
/* 025C */ lw     $v0, GOT_D_8008C958($gp)
/* 0260 */ addiu  $a1, $zero, 0xA
/* 0264 */ add.s  $f16, $f10, $f8
/* 0268 */ lwc1   $f10, 0xC($s0)
/* 026C */ addiu  $a2, $zero, 0x1
/* 0270 */ or     $a3, $zero, $zero
/* 0274 */ mul.s  $f18, $f0, $f16
/* 0278 */ lwc1   $f16, 0x18($s0)
/* 027C */ add.s  $f4, $f18, $f6
/* 0280 */ swc1   $f4, 0x14($s0)
/* 0284 */ lwc1   $f2, 0xC($s1)
/* 0288 */ lwc1   $f6, 0x0($v0)
/* 028C */ lwc1   $f12, 0x10($s1)
/* 0290 */ sub.s  $f8, $f10, $f2
/* 0294 */ lwc1   $f14, 0x14($s1)
/* 0298 */ div.s  $f18, $f8, $f16
/* 029C */ mul.s  $f4, $f18, $f6
/* 02A0 */ add.s  $f10, $f2, $f4
/* 02A4 */ swc1   $f10, 0xC($s1)
/* 02A8 */ lwc1   $f8, 0x10($s0)
/* 02AC */ lwc1   $f18, 0x18($s0)
/* 02B0 */ lwc1   $f4, 0x0($v0)
/* 02B4 */ sub.s  $f16, $f8, $f12
/* 02B8 */ div.s  $f6, $f16, $f18
/* 02BC */ mul.s  $f10, $f6, $f4
/* 02C0 */ add.s  $f8, $f12, $f10
/* 02C4 */ swc1   $f8, 0x10($s1)
/* 02C8 */ lwc1   $f16, 0x14($s0)
/* 02CC */ lwc1   $f6, 0x18($s0)
/* 02D0 */ lwc1   $f10, 0x0($v0)
/* 02D4 */ sub.s  $f18, $f16, $f14
/* 02D8 */ div.s  $f4, $f18, $f6
/* 02DC */ mul.s  $f8, $f4, $f10
/* 02E0 */ add.s  $f16, $f14, $f8
/* 02E4 */ swc1   $f16, 0x14($s1)
/* 02E8 */ lw     $t9, GOT_objSetAttack($gp)
/* 02EC */ jalr   $t9
/* 02F0 */ nop
/* 02F4 */ lw     $gp, 0x20($sp)
/* 02F8 */ lw     $ra, 0x24($sp)
.L2FC:
/* 02FC */ lw     $s0, 0x18($sp)
/* 0300 */ lw     $s1, 0x1C($sp)
/* 0304 */ jr     $ra
/* 0308 */ addiu  $sp, $sp, 0x40

# export 2
glabel BossDrakorFlatR_update
/* 030C */ sw     $a0, 0x0($sp)
/* 0310 */ jr     $ra
/* 0314 */ nop

# export 3
glabel BossDrakorFlatR_print
/* 0318 */ sw     $a0, 0x0($sp)
/* 031C */ sw     $a1, 0x4($sp)
/* 0320 */ sw     $a2, 0x8($sp)
/* 0324 */ sw     $a3, 0xC($sp)
/* 0328 */ jr     $ra
/* 032C */ nop

# export 4
glabel BossDrakorFlatR_free
/* 0330 */ sw     $a0, 0x0($sp)
/* 0334 */ sw     $a1, 0x4($sp)
/* 0338 */ jr     $ra
/* 033C */ nop

# export 5
glabel BossDrakorFlatR_getModelFlags
/* 0340 */ sw     $a0, 0x0($sp)
/* 0344 */ or     $v0, $zero, $zero
/* 0348 */ jr     $ra
/* 034C */ nop

# export 6
glabel BossDrakorFlatR_getStateSize
/* 0350 */ sw     $a0, 0x0($sp)
/* 0354 */ sw     $a1, 0x4($sp)
/* 0358 */ addiu  $v0, $zero, 0x38
/* 035C */ jr     $ra
/* 0360 */ nop

# sequence callback; event 1 back to the saved place, 2 and 3 set and clear flag 1
glabel BossDrakorFlatR_seqCallback
/* 0364 */ sw     $a1, 0x4($sp)
/* 0368 */ sw     $a3, 0xC($sp)
/* 036C */ lbu    $a1, 0x98($a2)
/* 0370 */ lw     $v0, 0xB8($a0)
/* 0374 */ or     $v1, $zero, $zero
/* 0378 */ blez   $a1, .L424
/* 037C */ addiu  $t3, $zero, -0x2
/* 0380 */ addiu  $t2, $zero, 0x3
/* 0384 */ addiu  $t1, $zero, 0x2
/* 0388 */ addiu  $t0, $zero, 0x1
.L38C:
/* 038C */ addu   $t6, $a2, $v1
/* 0390 */ lbu    $a3, 0x8E($t6)
/* 0394 */ addiu  $v1, $v1, 0x1
/* 0398 */ beql   $a3, $t0, .L3BC
/* 039C */ lwc1   $f4, 0x24($v0)
/* 03A0 */ beql   $a3, $t1, .L3F4
/* 03A4 */ lb     $t4, 0x36($v0)
/* 03A8 */ beql   $a3, $t2, .L408
/* 03AC */ lb     $t6, 0x36($v0)
/* 03B0 */ b      .L418
/* 03B4 */ andi   $t8, $v1, 0xFF
/* 03B8 */ lwc1   $f4, 0x24($v0)
.L3BC:
/* 03BC */ swc1   $f4, 0xC($a0)
/* 03C0 */ lwc1   $f6, 0x28($v0)
/* 03C4 */ swc1   $f6, 0x10($a0)
/* 03C8 */ lwc1   $f8, 0x2C($v0)
/* 03CC */ swc1   $f8, 0x14($a0)
/* 03D0 */ lh     $t7, 0x30($v0)
/* 03D4 */ sh     $t7, 0x0($a0)
/* 03D8 */ lh     $t8, 0x32($v0)
/* 03DC */ sh     $t8, 0x2($a0)
/* 03E0 */ lh     $t9, 0x34($v0)
/* 03E4 */ sh     $t9, 0x4($a0)
/* 03E8 */ b      .L414
/* 03EC */ lbu    $a1, 0x98($a2)
/* 03F0 */ lb     $t4, 0x36($v0)
.L3F4:
/* 03F4 */ ori    $t5, $t4, 0x1
/* 03F8 */ sb     $t5, 0x36($v0)
/* 03FC */ b      .L414
/* 0400 */ lbu    $a1, 0x98($a2)
/* 0404 */ lb     $t6, 0x36($v0)
.L408:
/* 0408 */ and    $t7, $t6, $t3
/* 040C */ sb     $t7, 0x36($v0)
/* 0410 */ lbu    $a1, 0x98($a2)
.L414:
/* 0414 */ andi   $t8, $v1, 0xFF
.L418:
/* 0418 */ slt    $at, $t8, $a1
/* 041C */ bnez   $at, .L38C
/* 0420 */ or     $v1, $t8, $zero
.L424:
/* 0424 */ or     $v0, $zero, $zero
/* 0428 */ jr     $ra
/* 042C */ nop
