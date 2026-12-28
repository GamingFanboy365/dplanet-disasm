# DLL 725 (id 0x8204): SC_flamegamefla (objects: SC_flamegamefla)
# text 0x400, rodata 0x0, data 0x20, bss 0x0
.include "dll.inc"

dll_header 11, 1, 1
dll_ctor   SC_flamegamefla_ctor
dll_dtor   SC_flamegamefla_dtor
dll_export SC_flamegamefla_setup  # 0
dll_export SC_flamegamefla_control  # 1
dll_export SC_flamegamefla_update  # 2
dll_export SC_flamegamefla_print  # 3
dll_export SC_flamegamefla_free  # 4
dll_export SC_flamegamefla_getModelFlags  # 5
dll_export SC_flamegamefla_getStateSize  # 6
dll_export SC_flamegamefla_kyteCommand  # 7
dll_export SC_flamegamefla_emptyExport8  # 8
dll_export SC_flamegamefla_kyteQuery  # 9
dll_export SC_flamegamefla_getKyteTargetType  # 10
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import objGetSidekick, 0x14
got_import bitTableGet, 0x18
got_import vec3fDistanceSquaredXZ, 0x1C
got_import gDLL_hud, 0x20
got_import bitTableSet, 0x24
got_import objFreeObject, 0x28
got_import objFreeObjectType, 0x2C
dll_gp_relocs
    .word SC_flamegamefla_setup
    .word SC_flamegamefla_control
    .word SC_flamegamefla_free
dll_data_relocs
dll_got_end

dll_text

glabel SC_flamegamefla_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SC_flamegamefla_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SC_flamegamefla_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a2, 0x30($sp)
/* 0034 */ or     $a3, $a1, $zero
/* 0038 */ lbu    $t6, 0x1F($a3)
/* 003C */ lw     $a2, 0xB8($a0)
/* 0040 */ addiu  $a1, $zero, 0x30
/* 0044 */ sll    $t7, $t6, 8
/* 0048 */ sh     $t7, 0x0($a0)
/* 004C */ lw     $t9, GOT_objAddObjectType($gp)
/* 0050 */ sw     $a3, 0x2C($sp)
/* 0054 */ sw     $a2, 0x24($sp)
/* 0058 */ jalr   $t9
/* 005C */ nop
/* 0060 */ lw     $gp, 0x18($sp)
/* 0064 */ lw     $a2, 0x24($sp)
/* 0068 */ lw     $a3, 0x2C($sp)
/* 006C */ lw     $t0, GOT_data($gp)
/* 0070 */ lw     $a1, GOT_data($gp)
/* 0074 */ lw     $a0, GOT_data($gp)
/* 0078 */ or     $v0, $zero, $zero
/* 007C */ sw     $zero, 0x4($a2)
/* 0080 */ addiu  $t0, $t0, %lo(data_8)
/* 0084 */ addiu  $a1, $a1, %lo(data_0)
/* 0088 */ addiu  $a0, $a0, %lo(data_10)
/* 008C */ sll    $v1, $v0, 1
.L90:
/* 0090 */ addu   $t9, $a0, $v1
/* 0094 */ lhu    $t1, 0x0($t9)
/* 0098 */ lhu    $t8, 0x1A($a3)
/* 009C */ addu   $t2, $a1, $v1
/* 00A0 */ bnel   $t8, $t1, .LC4
/* 00A4 */ addiu  $v0, $v0, 0x1
/* 00A8 */ lhu    $t3, 0x0($t2)
/* 00AC */ addu   $t4, $t0, $v1
/* 00B0 */ addiu  $v0, $zero, 0x5
/* 00B4 */ sh     $t3, 0xA($a2)
/* 00B8 */ lhu    $t5, 0x0($t4)
/* 00BC */ sh     $t5, 0xC($a2)
/* 00C0 */ addiu  $v0, $v0, 0x1
.LC4:
/* 00C4 */ slti   $at, $v0, 0x4
/* 00C8 */ bnel   $at, $zero, .L90
/* 00CC */ sll    $v1, $v0, 1
/* 00D0 */ lw     $ra, 0x1C($sp)
/* 00D4 */ addiu  $sp, $sp, 0x28
/* 00D8 */ jr     $ra
/* 00DC */ nop

# export 1
glabel SC_flamegamefla_control
/* 00E0 */ lui    $gp, 0x0
/* 00E4 */ ori    $gp, $gp, 0x0
/* 00E8 */ nop
/* 00EC */ addiu  $sp, $sp, -0x30
/* 00F0 */ sw     $ra, 0x24($sp)
/* 00F4 */ sw     $gp, 0x20($sp)
/* 00F8 */ sw     $s1, 0x1C($sp)
/* 00FC */ sw     $s0, 0x18($sp)
/* 0100 */ lw     $t9, GOT_objGetSidekick($gp)
/* 0104 */ lw     $t6, 0x4C($a0)
/* 0108 */ lw     $s0, 0xB8($a0)
/* 010C */ sw     $a0, 0x30($sp)
/* 0110 */ jalr   $t9
/* 0114 */ sw     $t6, 0x28($sp)
/* 0118 */ lbu    $t7, 0x8($s0)
/* 011C */ lw     $gp, 0x20($sp)
/* 0120 */ or     $s1, $v0, $zero
/* 0124 */ andi   $t8, $t7, 0x2
/* 0128 */ beql   $t8, $zero, .L21C
/* 012C */ lbu    $t3, 0x8($s0)
/* 0130 */ lw     $t9, GOT_bitTableGet($gp)
/* 0134 */ lh     $a0, 0xA($s0)
/* 0138 */ jalr   $t9
/* 013C */ nop
/* 0140 */ beqz   $v0, .L218
/* 0144 */ lw     $gp, 0x20($sp)
/* 0148 */ beqz   $s1, .L1D0
/* 014C */ nop
/* 0150 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 0154 */ lw     $a1, 0x30($sp)
/* 0158 */ addiu  $a0, $s1, 0x18
/* 015C */ jalr   $t9
/* 0160 */ addiu  $a1, $a1, 0x18
/* 0164 */ lw     $t9, 0x28($sp)
/* 0168 */ lw     $gp, 0x20($sp)
/* 016C */ lbu    $v0, 0x18($t9)
/* 0170 */ multu  $v0, $v0
/* 0174 */ mflo   $t0
/* 0178 */ mtc1   $t0, $f4
/* 017C */ nop
/* 0180 */ cvt.s.w $f6, $f4
/* 0184 */ c.le.s $f0, $f6
/* 0188 */ nop
/* 018C */ bc1fl  .L1C8
/* 0190 */ lbu    $t5, 0x8($s0)
/* 0194 */ lbu    $t1, 0x8($s0)
/* 0198 */ or     $a0, $s1, $zero
/* 019C */ addiu  $a1, $zero, 0x4
/* 01A0 */ ori    $t2, $t1, 0x1
/* 01A4 */ sb     $t2, 0x8($s0)
/* 01A8 */ lw     $t3, 0x68($s1)
/* 01AC */ lw     $t4, 0x0($t3)
/* 01B0 */ lw     $t9, 0x3C($t4)
/* 01B4 */ jalr   $t9
/* 01B8 */ nop
/* 01BC */ b      .L1D0
/* 01C0 */ lw     $gp, 0x20($sp)
/* 01C4 */ lbu    $t5, 0x8($s0)
.L1C8:
/* 01C8 */ andi   $t6, $t5, 0xFFFE
/* 01CC */ sb     $t6, 0x8($s0)
.L1D0:
/* 01D0 */ lw     $t7, GOT_gDLL_hud($gp)
/* 01D4 */ addiu  $a0, $zero, 0x4
/* 01D8 */ lw     $t7, 0x0($t7)
/* 01DC */ lw     $t8, 0x0($t7)
/* 01E0 */ lw     $t9, 0x20($t8)  # gDLL_hud[7]
/* 01E4 */ jalr   $t9
/* 01E8 */ nop
/* 01EC */ beqz   $v0, .L218
/* 01F0 */ lw     $gp, 0x20($sp)
/* 01F4 */ lw     $t9, GOT_bitTableSet($gp)
/* 01F8 */ lw     $t0, 0x28($sp)
/* 01FC */ addiu  $a0, $zero, 0x46E
/* 0200 */ jalr   $t9
/* 0204 */ lhu    $a1, 0x1A($t0)
/* 0208 */ lbu    $t1, 0x8($s0)
/* 020C */ lw     $gp, 0x20($sp)
/* 0210 */ ori    $t2, $t1, 0x4
/* 0214 */ sb     $t2, 0x8($s0)
.L218:
/* 0218 */ lbu    $t3, 0x8($s0)
.L21C:
/* 021C */ andi   $t4, $t3, 0x8
/* 0220 */ beql   $t4, $zero, .L294
/* 0224 */ lw     $ra, 0x24($sp)
/* 0228 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 022C */ lw     $a1, 0x30($sp)
/* 0230 */ addiu  $a0, $s1, 0x18
/* 0234 */ jalr   $t9
/* 0238 */ addiu  $a1, $a1, 0x18
/* 023C */ lui    $at, 0x43C8
/* 0240 */ mtc1   $at, $f8
/* 0244 */ lw     $gp, 0x20($sp)
/* 0248 */ c.le.s $f0, $f8
/* 024C */ nop
/* 0250 */ bc1fl  .L294
/* 0254 */ lw     $ra, 0x24($sp)
/* 0258 */ lw     $t9, GOT_bitTableSet($gp)
/* 025C */ lh     $a0, 0xC($s0)
/* 0260 */ addiu  $a1, $zero, 0x1
/* 0264 */ jalr   $t9
/* 0268 */ nop
/* 026C */ lbu    $t5, 0x8($s0)
/* 0270 */ lw     $gp, 0x20($sp)
/* 0274 */ andi   $t6, $t5, 0xFFF7
/* 0278 */ sb     $t6, 0x8($s0)
/* 027C */ lw     $t9, GOT_objFreeObject($gp)
/* 0280 */ lw     $a0, 0x30($sp)
/* 0284 */ jalr   $t9
/* 0288 */ nop
/* 028C */ lw     $gp, 0x20($sp)
/* 0290 */ lw     $ra, 0x24($sp)
.L294:
/* 0294 */ lw     $s0, 0x18($sp)
/* 0298 */ lw     $s1, 0x1C($sp)
/* 029C */ jr     $ra
/* 02A0 */ addiu  $sp, $sp, 0x30

# export 2
glabel SC_flamegamefla_update
/* 02A4 */ sw     $a0, 0x0($sp)
/* 02A8 */ jr     $ra
/* 02AC */ nop

# export 3
glabel SC_flamegamefla_print
/* 02B0 */ sw     $a1, 0x4($sp)
/* 02B4 */ sw     $a2, 0x8($sp)
/* 02B8 */ sw     $a3, 0xC($sp)
/* 02BC */ lw     $v0, 0xB8($a0)
/* 02C0 */ addiu  $at, $zero, -0x3
/* 02C4 */ lbu    $t6, 0x8($v0)
/* 02C8 */ and    $t7, $t6, $at
/* 02CC */ sb     $t7, 0x8($v0)
/* 02D0 */ lb     $t8, 0x17($sp)
/* 02D4 */ beqz   $t8, .L2E8
/* 02D8 */ nop
/* 02DC */ andi   $t9, $t7, 0xFF
/* 02E0 */ ori    $t0, $t9, 0x2
/* 02E4 */ sb     $t0, 0x8($v0)
.L2E8:
/* 02E8 */ jr     $ra
/* 02EC */ nop

# export 4
glabel SC_flamegamefla_free
/* 02F0 */ lui    $gp, 0x0
/* 02F4 */ ori    $gp, $gp, 0x0
/* 02F8 */ nop
/* 02FC */ addiu  $sp, $sp, -0x20
/* 0300 */ sw     $ra, 0x1C($sp)
/* 0304 */ sw     $gp, 0x18($sp)
/* 0308 */ sw     $a1, 0x24($sp)
/* 030C */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0310 */ addiu  $a1, $zero, 0x30
/* 0314 */ jalr   $t9
/* 0318 */ nop
/* 031C */ lw     $gp, 0x18($sp)
/* 0320 */ lw     $ra, 0x1C($sp)
/* 0324 */ addiu  $sp, $sp, 0x20
/* 0328 */ jr     $ra
/* 032C */ nop

# export 5
glabel SC_flamegamefla_getModelFlags
/* 0330 */ sw     $a0, 0x0($sp)
/* 0334 */ addiu  $v0, $zero, 0x1
/* 0338 */ jr     $ra
/* 033C */ nop

# export 6
glabel SC_flamegamefla_getStateSize
/* 0340 */ sw     $a0, 0x0($sp)
/* 0344 */ sw     $a1, 0x4($sp)
/* 0348 */ addiu  $v0, $zero, 0x10
/* 034C */ jr     $ra
/* 0350 */ nop

# 0: Kyte starts to flame it, 1: Kyte stops
# export 7
glabel SC_flamegamefla_kyteCommand
/* 0354 */ lw     $v0, 0xB8($a0)
/* 0358 */ bnez   $a1, .L37C
/* 035C */ or     $v1, $zero, $zero
/* 0360 */ lbu    $t6, 0x8($v0)
/* 0364 */ addiu  $v1, $zero, 0x1
/* 0368 */ andi   $t7, $t6, 0xFFFB
/* 036C */ andi   $t8, $t7, 0xFF
/* 0370 */ sb     $t7, 0x8($v0)
/* 0374 */ ori    $t9, $t8, 0x8
/* 0378 */ sb     $t9, 0x8($v0)
.L37C:
/* 037C */ addiu  $at, $zero, 0x1
/* 0380 */ bnel   $a1, $at, .L39C
/* 0384 */ or     $v0, $v1, $zero
/* 0388 */ lbu    $t0, 0x8($v0)
/* 038C */ addiu  $v1, $zero, 0x1
/* 0390 */ andi   $t1, $t0, 0xFFF7
/* 0394 */ sb     $t1, 0x8($v0)
/* 0398 */ or     $v0, $v1, $zero
.L39C:
/* 039C */ jr     $ra
/* 03A0 */ nop

# returns 0
# export 8
glabel SC_flamegamefla_emptyExport8
/* 03A4 */ sw     $a0, 0x0($sp)
/* 03A8 */ sw     $a1, 0x4($sp)
/* 03AC */ sw     $a2, 0x8($sp)
/* 03B0 */ or     $v0, $zero, $zero
/* 03B4 */ jr     $ra
/* 03B8 */ nop

# always 0
# export 9
glabel SC_flamegamefla_kyteQuery
/* 03BC */ sw     $a0, 0x0($sp)
/* 03C0 */ sw     $a1, 0x4($sp)
/* 03C4 */ sw     $a2, 0x8($sp)
/* 03C8 */ or     $v0, $zero, $zero
/* 03CC */ jr     $ra
/* 03D0 */ nop

# 2 (flaming) only while flag 4 is set, else no target
# export 10
glabel SC_flamegamefla_getKyteTargetType
/* 03D4 */ lw     $v0, 0xB8($a0)
/* 03D8 */ lbu    $t6, 0x8($v0)
/* 03DC */ or     $v0, $zero, $zero
/* 03E0 */ andi   $t7, $t6, 0x4
/* 03E4 */ beqz   $t7, .L3F4
/* 03E8 */ nop
/* 03EC */ jr     $ra
/* 03F0 */ addiu  $v0, $zero, 0x2
.L3F4:
/* 03F4 */ jr     $ra
/* 03F8 */ nop
/* 03FC */ nop

dll_data
data_0:
    .word 0x064D064E
    .word 0x064F0650
data_8:
    .word 0x07680769
    .word 0x076A076B
data_10:
    .word 0x00840085
    .word 0x00860087
    .word 0x00000000
    .word 0x00000000
