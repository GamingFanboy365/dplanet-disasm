# DLL 442 (id 0x80E9): MMP_moonseedbus (objects: MMP_moonseedbus, MMP_moonseedvin)
# text 0x460, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   MMP_moonseedbus_ctor
dll_dtor   MMP_moonseedbus_dtor
dll_export MMP_moonseedbus_setup  # 0
dll_export MMP_moonseedbus_control  # 1
dll_export MMP_moonseedbus_update  # 2
dll_export MMP_moonseedbus_print  # 3
dll_export MMP_moonseedbus_free  # 4
dll_export MMP_moonseedbus_getModelFlags  # 5
dll_export MMP_moonseedbus_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import gDLL_animseq, 0x14
got_import objDrawModel, 0x18
got_import gDLL_partfx, 0x1C
got_import bitTableSet, 0x20
dll_gp_relocs
    .word MMP_moonseedbus_setup
    .word MMP_moonseedbus_control
    .word MMP_moonseedbus_print
    .word MMP_moonseedbus_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel MMP_moonseedbus_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel MMP_moonseedbus_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel MMP_moonseedbus_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a2, 0x30($sp)
/* 0034 */ lw     $v1, 0xB8($a0)
/* 0038 */ addiu  $t6, $zero, 0x1
/* 003C */ lw     $t9, GOT_text($gp)
/* 0040 */ sb     $t6, 0x1($v1)
/* 0044 */ lbu    $t7, 0x1F($a1)
/* 0048 */ lhu    $t0, 0xB0($a0)
/* 004C */ addiu  $t9, $t9, %lo(MMP_moonseedbus_seqCallback)
/* 0050 */ sll    $t8, $t7, 8
/* 0054 */ ori    $t1, $t0, 0x2000
/* 0058 */ sh     $t8, 0x0($a0)
/* 005C */ sw     $t9, 0xBC($a0)
/* 0060 */ sh     $t1, 0xB0($a0)
/* 0064 */ lbu    $t2, 0x21($a1)
/* 0068 */ lui    $at, 0x4F80
/* 006C */ mtc1   $t2, $f4
/* 0070 */ bgez   $t2, .L84
/* 0074 */ cvt.s.w $f6, $f4
/* 0078 */ mtc1   $at, $f8
/* 007C */ nop
/* 0080 */ add.s  $f6, $f6, $f8
.L84:
/* 0084 */ lui    $at, 0x3C80
/* 0088 */ mtc1   $at, $f10
/* 008C */ mtc1   $zero, $f18
/* 0090 */ lui    $at, 0x3F80
/* 0094 */ mul.s  $f16, $f6, $f10
/* 0098 */ swc1   $f16, 0x8($a0)
/* 009C */ lwc1   $f0, 0x8($a0)
/* 00A0 */ c.eq.s $f18, $f0
/* 00A4 */ nop
/* 00A8 */ bc1fl  .LC4
/* 00AC */ lw     $t3, 0x50($a0)
/* 00B0 */ mtc1   $at, $f4
/* 00B4 */ nop
/* 00B8 */ swc1   $f4, 0x8($a0)
/* 00BC */ lwc1   $f0, 0x8($a0)
/* 00C0 */ lw     $t3, 0x50($a0)
.LC4:
/* 00C4 */ addiu  $at, $zero, -0x1
/* 00C8 */ lwc1   $f8, 0x4($t3)
/* 00CC */ mul.s  $f6, $f0, $f8
/* 00D0 */ swc1   $f6, 0x8($a0)
/* 00D4 */ lh     $a2, 0x1A($a1)
/* 00D8 */ beql   $a2, $at, .L108
/* 00DC */ sb     $zero, 0x0($v1)
/* 00E0 */ lw     $t9, GOT_bitTableGet($gp)
/* 00E4 */ or     $a0, $a2, $zero
/* 00E8 */ sw     $v1, 0x24($sp)
/* 00EC */ jalr   $t9
/* 00F0 */ nop
/* 00F4 */ lw     $v1, 0x24($sp)
/* 00F8 */ lw     $gp, 0x18($sp)
/* 00FC */ b      .L108
/* 0100 */ sb     $v0, 0x0($v1)
/* 0104 */ sb     $zero, 0x0($v1)
.L108:
/* 0108 */ lw     $ra, 0x1C($sp)
/* 010C */ addiu  $sp, $sp, 0x28
/* 0110 */ jr     $ra
/* 0114 */ nop

# export 1
glabel MMP_moonseedbus_control
/* 0118 */ lui    $gp, 0x0
/* 011C */ ori    $gp, $gp, 0x0
/* 0120 */ nop
/* 0124 */ addiu  $sp, $sp, -0x30
/* 0128 */ sw     $ra, 0x1C($sp)
/* 012C */ sw     $gp, 0x18($sp)
/* 0130 */ or     $a3, $a0, $zero
/* 0134 */ lw     $v1, 0xB8($a3)
/* 0138 */ lw     $v0, 0x4C($a3)
/* 013C */ lbu    $t6, 0x1($v1)
/* 0140 */ andi   $t7, $t6, 0x1
/* 0144 */ beql   $t7, $zero, .L1F8
/* 0148 */ lw     $ra, 0x1C($sp)
/* 014C */ lh     $a1, 0x1C($v0)
/* 0150 */ addiu  $a2, $zero, -0x1
/* 0154 */ beqz   $a1, .L1B0
/* 0158 */ nop
/* 015C */ lbu    $t8, 0x0($v1)
/* 0160 */ beqz   $t8, .L1B0
/* 0164 */ nop
/* 0168 */ lw     $t9, GOT_gDLL_animseq($gp)
/* 016C */ lbu    $a2, 0x20($v0)
/* 0170 */ sw     $a3, 0x30($sp)
/* 0174 */ lw     $t9, 0x0($t9)
/* 0178 */ sw     $v1, 0x2C($sp)
/* 017C */ sw     $v0, 0x28($sp)
/* 0180 */ sw     $a2, 0x24($sp)
/* 0184 */ lw     $t0, 0x0($t9)
/* 0188 */ or     $a0, $a3, $zero
/* 018C */ lw     $t9, 0x54($t0)  # gDLL_animseq[20]
/* 0190 */ jalr   $t9
/* 0194 */ nop
/* 0198 */ lw     $gp, 0x18($sp)
/* 019C */ lw     $v0, 0x28($sp)
/* 01A0 */ lw     $v1, 0x2C($sp)
/* 01A4 */ lw     $a2, 0x24($sp)
/* 01A8 */ b      .L1B0
/* 01AC */ lw     $a3, 0x30($sp)
.L1B0:
/* 01B0 */ lb     $a0, 0x1E($v0)
/* 01B4 */ addiu  $at, $zero, -0x1
/* 01B8 */ beql   $a0, $at, .L1EC
/* 01BC */ lbu    $t3, 0x1($v1)
/* 01C0 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 01C4 */ sw     $v1, 0x2C($sp)
/* 01C8 */ or     $a1, $a3, $zero
/* 01CC */ lw     $t1, 0x0($t1)
/* 01D0 */ lw     $t2, 0x0($t1)
/* 01D4 */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 01D8 */ jalr   $t9
/* 01DC */ nop
/* 01E0 */ lw     $gp, 0x18($sp)
/* 01E4 */ lw     $v1, 0x2C($sp)
/* 01E8 */ lbu    $t3, 0x1($v1)
.L1EC:
/* 01EC */ andi   $t4, $t3, 0xFFFE
/* 01F0 */ sb     $t4, 0x1($v1)
/* 01F4 */ lw     $ra, 0x1C($sp)
.L1F8:
/* 01F8 */ addiu  $sp, $sp, 0x30
/* 01FC */ jr     $ra
/* 0200 */ nop

# export 2
glabel MMP_moonseedbus_update
/* 0204 */ sw     $a0, 0x0($sp)
/* 0208 */ jr     $ra
/* 020C */ nop

# export 3
glabel MMP_moonseedbus_print
/* 0210 */ lui    $gp, 0x0
/* 0214 */ ori    $gp, $gp, 0x0
/* 0218 */ nop
/* 021C */ addiu  $sp, $sp, -0x28
/* 0220 */ sw     $ra, 0x24($sp)
/* 0224 */ sw     $gp, 0x20($sp)
/* 0228 */ lb     $t6, 0x3F($sp)
/* 022C */ lw     $t7, 0x38($sp)
/* 0230 */ lui    $at, 0x3F80
/* 0234 */ beql   $t6, $zero, .L258
/* 0238 */ lw     $ra, 0x24($sp)
/* 023C */ lw     $t9, GOT_objDrawModel($gp)
/* 0240 */ mtc1   $at, $f18
/* 0244 */ sw     $t7, 0x10($sp)
/* 0248 */ jalr   $t9
/* 024C */ swc1   $f18, 0x14($sp)
/* 0250 */ lw     $gp, 0x20($sp)
/* 0254 */ lw     $ra, 0x24($sp)
.L258:
/* 0258 */ addiu  $sp, $sp, 0x28
/* 025C */ jr     $ra
/* 0260 */ nop

# export 4
glabel MMP_moonseedbus_free
/* 0264 */ sw     $a0, 0x0($sp)
/* 0268 */ sw     $a1, 0x4($sp)
/* 026C */ jr     $ra
/* 0270 */ nop

# export 5
glabel MMP_moonseedbus_getModelFlags
/* 0274 */ sw     $a0, 0x0($sp)
/* 0278 */ or     $v0, $zero, $zero
/* 027C */ jr     $ra
/* 0280 */ nop

# export 6
glabel MMP_moonseedbus_getStateSize
/* 0284 */ sw     $a0, 0x0($sp)
/* 0288 */ sw     $a1, 0x4($sp)
/* 028C */ addiu  $v0, $zero, 0x2
/* 0290 */ jr     $ra
/* 0294 */ nop

# Event 1 sets the done bit, event 2 bursts with 40 particles.
glabel MMP_moonseedbus_seqCallback
/* 0298 */ lui    $gp, 0x0
/* 029C */ ori    $gp, $gp, 0x0
/* 02A0 */ nop
/* 02A4 */ addiu  $sp, $sp, -0x48
/* 02A8 */ sw     $s4, 0x2C($sp)
/* 02AC */ sw     $s3, 0x28($sp)
/* 02B0 */ or     $s3, $a0, $zero
/* 02B4 */ or     $s4, $a2, $zero
/* 02B8 */ sw     $ra, 0x44($sp)
/* 02BC */ sw     $fp, 0x40($sp)
/* 02C0 */ sw     $gp, 0x3C($sp)
/* 02C4 */ sw     $s7, 0x38($sp)
/* 02C8 */ sw     $s6, 0x34($sp)
/* 02CC */ sw     $s5, 0x30($sp)
/* 02D0 */ sw     $s2, 0x24($sp)
/* 02D4 */ sw     $s1, 0x20($sp)
/* 02D8 */ sw     $s0, 0x1C($sp)
/* 02DC */ sw     $a1, 0x4C($sp)
/* 02E0 */ sw     $a3, 0x54($sp)
/* 02E4 */ lw     $s6, 0xB8($s3)
/* 02E8 */ lw     $s7, 0x4C($s3)
/* 02EC */ lbu    $t6, 0x0($s6)
/* 02F0 */ bnel   $t6, $zero, .L31C
/* 02F4 */ lbu    $v1, 0x98($s4)
/* 02F8 */ lw     $t9, GOT_bitTableGet($gp)
/* 02FC */ lh     $a0, 0x18($s7)
/* 0300 */ jalr   $t9
/* 0304 */ nop
/* 0308 */ beqz   $v0, .L318
/* 030C */ lw     $gp, 0x3C($sp)
/* 0310 */ addiu  $t7, $zero, 0x2
/* 0314 */ sb     $t7, 0x0($s6)
.L318:
/* 0318 */ lbu    $v1, 0x98($s4)
.L31C:
/* 031C */ or     $s5, $s4, $zero
/* 0320 */ addiu  $fp, $zero, 0x1
/* 0324 */ blez   $v1, .L414
/* 0328 */ addiu  $s2, $zero, 0x28
/* 032C */ lw     $s1, GOT_gDLL_partfx($gp)
/* 0330 */ lbu    $v0, 0x8E($s5)
.L334:
/* 0334 */ addiu  $at, $zero, 0x2
/* 0338 */ addiu  $t8, $zero, 0x1
/* 033C */ beql   $v0, $fp, .L358
/* 0340 */ sb     $t8, 0x0($s6)
/* 0344 */ beql   $v0, $at, .L38C
/* 0348 */ lw     $t0, 0x0($s1)
/* 034C */ b      .L404
/* 0350 */ addu   $v0, $v1, $s4
/* 0354 */ sb     $t8, 0x0($s6)
.L358:
/* 0358 */ lh     $a0, 0x1A($s7)
/* 035C */ addiu  $at, $zero, -0x1
/* 0360 */ beql   $a0, $at, .L380
/* 0364 */ lbu    $v1, 0x98($s4)
/* 0368 */ lw     $t9, GOT_bitTableSet($gp)
/* 036C */ addiu  $a1, $zero, 0x1
/* 0370 */ jalr   $t9
/* 0374 */ nop
/* 0378 */ lw     $gp, 0x3C($sp)
/* 037C */ lbu    $v1, 0x98($s4)
.L380:
/* 0380 */ b      .L404
/* 0384 */ addu   $v0, $v1, $s4
/* 0388 */ lw     $t0, 0x0($s1)
.L38C:
/* 038C */ addiu  $t9, $zero, -0x1
/* 0390 */ sw     $t9, 0x10($sp)
/* 0394 */ sw     $zero, 0x14($sp)
/* 0398 */ lw     $t1, 0x0($t0)
/* 039C */ or     $a0, $s3, $zero
/* 03A0 */ addiu  $a1, $zero, 0x70B
/* 03A4 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 03A8 */ or     $a2, $zero, $zero
/* 03AC */ addiu  $a3, $zero, 0x2
/* 03B0 */ jalr   $t9
/* 03B4 */ nop
/* 03B8 */ lw     $gp, 0x3C($sp)
/* 03BC */ or     $s0, $zero, $zero
.L3C0:
/* 03C0 */ lw     $t3, 0x0($s1)
/* 03C4 */ addiu  $t2, $zero, -0x1
/* 03C8 */ sw     $t2, 0x10($sp)
/* 03CC */ sw     $zero, 0x14($sp)
/* 03D0 */ lw     $t4, 0x0($t3)
/* 03D4 */ or     $a0, $s3, $zero
/* 03D8 */ addiu  $a1, $zero, 0x70C
/* 03DC */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 03E0 */ or     $a2, $zero, $zero
/* 03E4 */ addiu  $a3, $zero, 0x2
/* 03E8 */ jalr   $t9
/* 03EC */ nop
/* 03F0 */ addiu  $s0, $s0, 0x1
/* 03F4 */ bne    $s0, $s2, .L3C0
/* 03F8 */ lw     $gp, 0x3C($sp)
/* 03FC */ lbu    $v1, 0x98($s4)
/* 0400 */ addu   $v0, $v1, $s4
.L404:
/* 0404 */ addiu  $s5, $s5, 0x1
/* 0408 */ sltu   $at, $s5, $v0
/* 040C */ bnel   $at, $zero, .L334
/* 0410 */ lbu    $v0, 0x8E($s5)
.L414:
/* 0414 */ lbu    $v0, 0x0($s6)
/* 0418 */ lw     $s0, 0x1C($sp)
/* 041C */ lw     $s1, 0x20($sp)
/* 0420 */ xori   $t5, $v0, 0x2
/* 0424 */ sltiu  $t5, $t5, 0x1
/* 0428 */ sltiu  $v0, $t5, 0x1
/* 042C */ lw     $ra, 0x44($sp)
/* 0430 */ lw     $s2, 0x24($sp)
/* 0434 */ lw     $s3, 0x28($sp)
/* 0438 */ lw     $s4, 0x2C($sp)
/* 043C */ lw     $s5, 0x30($sp)
/* 0440 */ lw     $s6, 0x34($sp)
/* 0444 */ lw     $s7, 0x38($sp)
/* 0448 */ lw     $fp, 0x40($sp)
/* 044C */ jr     $ra
/* 0450 */ addiu  $sp, $sp, 0x48
/* 0454 */ nop
/* 0458 */ nop
/* 045C */ nop
