# DLL 384 (id 0x80AF): CFPrisonCage (objects: CFPrisonCage, CFCageSwitch)
# text 0x440, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CFPrisonCage_ctor
dll_dtor   CFPrisonCage_dtor
dll_export CFPrisonCage_setup  # 0
dll_export CFPrisonCage_control  # 1
dll_export CFPrisonCage_update  # 2
dll_export CFPrisonCage_print  # 3
dll_export CFPrisonCage_free  # 4
dll_export CFPrisonCage_getModelFlags  # 5
dll_export CFPrisonCage_getStateSize  # 6
dll_header_end

dll_got
got_import objAllocMessages, 0x10
got_import bitTableGet, 0x14
got_import objSetAnim, 0x18
got_import gDLL_animseq, 0x1C
got_import objDrawModel, 0x20
got_import objPopMessage, 0x24
got_import bitTableSet, 0x28
got_import gDLL_hud, 0x2C
dll_gp_relocs
    .word CFPrisonCage_setup
    .word CFPrisonCage_control
    .word CFPrisonCage_print
    .word CFPrisonCage_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel CFPrisonCage_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFPrisonCage_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFPrisonCage_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ sw     $a2, 0x28($sp)
/* 0030 */ or     $a2, $a1, $zero
/* 0034 */ or     $s0, $a0, $zero
/* 0038 */ sw     $ra, 0x1C($sp)
/* 003C */ sw     $gp, 0x18($sp)
/* 0040 */ sw     $a1, 0x24($sp)
/* 0044 */ lw     $t9, GOT_objAllocMessages($gp)
/* 0048 */ or     $a0, $s0, $zero
/* 004C */ addiu  $a1, $zero, 0x1
/* 0050 */ jalr   $t9
/* 0054 */ sw     $a2, 0x24($sp)
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ lw     $a2, 0x24($sp)
/* 0060 */ lh     $t0, 0x46($s0)
/* 0064 */ lw     $t9, GOT_text($gp)
/* 0068 */ lbu    $t6, 0x1A($a2)
/* 006C */ addiu  $t8, $zero, 0x1
/* 0070 */ addiu  $at, $zero, 0x128
/* 0074 */ addiu  $t9, $t9, %lo(CFPrisonCage_seqCallback)
/* 0078 */ sll    $t7, $t6, 8
/* 007C */ sh     $t7, 0x0($s0)
/* 0080 */ sw     $t8, 0xDC($s0)
/* 0084 */ bne    $t0, $at, .LE4
/* 0088 */ sw     $t9, 0xBC($s0)
/* 008C */ lw     $t9, GOT_bitTableGet($gp)
/* 0090 */ lh     $a0, 0x18($a2)
/* 0094 */ jalr   $t9
/* 0098 */ nop
/* 009C */ beqz   $v0, .LC4
/* 00A0 */ lw     $gp, 0x18($sp)
/* 00A4 */ lw     $t9, GOT_objSetAnim($gp)
/* 00A8 */ or     $a0, $s0, $zero
/* 00AC */ addiu  $a1, $zero, 0x1
/* 00B0 */ addiu  $a2, $zero, 0x0
/* 00B4 */ jalr   $t9
/* 00B8 */ or     $a3, $zero, $zero
/* 00BC */ b      .L120
/* 00C0 */ lw     $gp, 0x18($sp)
.LC4:
/* 00C4 */ lw     $t9, GOT_objSetAnim($gp)
/* 00C8 */ or     $a0, $s0, $zero
/* 00CC */ or     $a1, $zero, $zero
/* 00D0 */ addiu  $a2, $zero, 0x0
/* 00D4 */ jalr   $t9
/* 00D8 */ or     $a3, $zero, $zero
/* 00DC */ b      .L120
/* 00E0 */ lw     $gp, 0x18($sp)
.LE4:
/* 00E4 */ lw     $t9, GOT_bitTableGet($gp)
/* 00E8 */ lh     $a0, 0x18($a2)
/* 00EC */ jalr   $t9
/* 00F0 */ nop
/* 00F4 */ beqz   $v0, .L120
/* 00F8 */ lw     $gp, 0x18($sp)
/* 00FC */ lw     $t1, GOT_gDLL_animseq($gp)
/* 0100 */ or     $a0, $s0, $zero
/* 0104 */ addiu  $a1, $zero, 0x3C
/* 0108 */ lw     $t1, 0x0($t1)
/* 010C */ lw     $t2, 0x0($t1)
/* 0110 */ lw     $t9, 0x54($t2)  # gDLL_animseq[20]
/* 0114 */ jalr   $t9
/* 0118 */ nop
/* 011C */ lw     $gp, 0x18($sp)
.L120:
/* 0120 */ lw     $ra, 0x1C($sp)
/* 0124 */ lw     $s0, 0x14($sp)
/* 0128 */ addiu  $sp, $sp, 0x20
/* 012C */ jr     $ra
/* 0130 */ nop

# export 1
glabel CFPrisonCage_control
/* 0134 */ lui    $gp, 0x0
/* 0138 */ ori    $gp, $gp, 0x0
/* 013C */ nop
/* 0140 */ addiu  $sp, $sp, -0x20
/* 0144 */ sw     $ra, 0x1C($sp)
/* 0148 */ sw     $gp, 0x18($sp)
/* 014C */ or     $a1, $a0, $zero
/* 0150 */ lw     $t6, 0xDC($a1)
/* 0154 */ beql   $t6, $zero, .L1B8
/* 0158 */ lw     $ra, 0x1C($sp)
/* 015C */ lh     $v0, 0x46($a1)
/* 0160 */ addiu  $at, $zero, 0x127
/* 0164 */ addiu  $a0, $zero, 0x1
/* 0168 */ beq    $v0, $at, .L180
/* 016C */ addiu  $at, $zero, 0x128
/* 0170 */ beq    $v0, $at, .L188
/* 0174 */ nop
/* 0178 */ b      .L188
/* 017C */ nop
.L180:
/* 0180 */ b      .L188
/* 0184 */ or     $a0, $zero, $zero
.L188:
/* 0188 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 018C */ sw     $a1, 0x20($sp)
/* 0190 */ addiu  $a2, $zero, -0x1
/* 0194 */ lw     $t7, 0x0($t7)
/* 0198 */ lw     $t8, 0x0($t7)
/* 019C */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 01A0 */ jalr   $t9
/* 01A4 */ nop
/* 01A8 */ lw     $a1, 0x20($sp)
/* 01AC */ lw     $gp, 0x18($sp)
/* 01B0 */ sw     $zero, 0xDC($a1)
/* 01B4 */ lw     $ra, 0x1C($sp)
.L1B8:
/* 01B8 */ addiu  $sp, $sp, 0x20
/* 01BC */ jr     $ra
/* 01C0 */ nop

# export 2
glabel CFPrisonCage_update
/* 01C4 */ sw     $a0, 0x0($sp)
/* 01C8 */ jr     $ra
/* 01CC */ nop

# export 3
glabel CFPrisonCage_print
/* 01D0 */ lui    $gp, 0x0
/* 01D4 */ ori    $gp, $gp, 0x0
/* 01D8 */ nop
/* 01DC */ addiu  $sp, $sp, -0x28
/* 01E0 */ sw     $ra, 0x24($sp)
/* 01E4 */ sw     $gp, 0x20($sp)
/* 01E8 */ lb     $t6, 0x3F($sp)
/* 01EC */ lw     $t7, 0x38($sp)
/* 01F0 */ lui    $at, 0x3F80
/* 01F4 */ beql   $t6, $zero, .L218
/* 01F8 */ lw     $ra, 0x24($sp)
/* 01FC */ lw     $t9, GOT_objDrawModel($gp)
/* 0200 */ mtc1   $at, $f18
/* 0204 */ sw     $t7, 0x10($sp)
/* 0208 */ jalr   $t9
/* 020C */ swc1   $f18, 0x14($sp)
/* 0210 */ lw     $gp, 0x20($sp)
/* 0214 */ lw     $ra, 0x24($sp)
.L218:
/* 0218 */ addiu  $sp, $sp, 0x28
/* 021C */ jr     $ra
/* 0220 */ nop

# export 4
glabel CFPrisonCage_free
/* 0224 */ sw     $a0, 0x0($sp)
/* 0228 */ sw     $a1, 0x4($sp)
/* 022C */ jr     $ra
/* 0230 */ nop

# export 5
glabel CFPrisonCage_getModelFlags
/* 0234 */ lh     $t6, 0x46($a0)
/* 0238 */ addiu  $at, $zero, 0x128
/* 023C */ or     $v0, $zero, $zero
/* 0240 */ bne    $t6, $at, .L250
/* 0244 */ nop
/* 0248 */ jr     $ra
/* 024C */ addiu  $v0, $zero, 0x8
.L250:
/* 0250 */ jr     $ra
/* 0254 */ nop

# export 6
glabel CFPrisonCage_getStateSize
/* 0258 */ sw     $a0, 0x0($sp)
/* 025C */ sw     $a1, 0x4($sp)
/* 0260 */ or     $v0, $zero, $zero
/* 0264 */ jr     $ra
/* 0268 */ nop

# opens with item 0x44 (or message 0xA0005) and stays open by its bit
glabel CFPrisonCage_seqCallback
/* 026C */ lui    $gp, 0x0
/* 0270 */ ori    $gp, $gp, 0x0
/* 0274 */ nop
/* 0278 */ addiu  $sp, $sp, -0x48
/* 027C */ sw     $s1, 0x1C($sp)
/* 0280 */ sw     $s0, 0x18($sp)
/* 0284 */ or     $s0, $a2, $zero
/* 0288 */ or     $s1, $a0, $zero
/* 028C */ sw     $ra, 0x34($sp)
/* 0290 */ sw     $gp, 0x30($sp)
/* 0294 */ sw     $s5, 0x2C($sp)
/* 0298 */ sw     $s4, 0x28($sp)
/* 029C */ sw     $s3, 0x24($sp)
/* 02A0 */ sw     $s2, 0x20($sp)
/* 02A4 */ sw     $a1, 0x4C($sp)
/* 02A8 */ sw     $a3, 0x54($sp)
/* 02AC */ lw     $t9, GOT_bitTableGet($gp)
/* 02B0 */ sw     $zero, 0x38($sp)
/* 02B4 */ lw     $s2, 0x4C($s1)
/* 02B8 */ jalr   $t9
/* 02BC */ lh     $a0, 0x18($s2)
/* 02C0 */ beqz   $v0, .L2E8
/* 02C4 */ lw     $gp, 0x30($sp)
/* 02C8 */ lbu    $t6, 0xAF($s1)
/* 02CC */ or     $v0, $zero, $zero
/* 02D0 */ ori    $t7, $t6, 0x8
/* 02D4 */ sb     $t7, 0xAF($s1)
/* 02D8 */ lbu    $t8, 0x9D($s0)
/* 02DC */ ori    $t9, $t8, 0x4
/* 02E0 */ b      .L414
/* 02E4 */ sb     $t9, 0x9D($s0)
.L2E8:
/* 02E8 */ lh     $t0, 0x46($s1)
/* 02EC */ addiu  $at, $zero, 0x127
/* 02F0 */ addiu  $s3, $sp, 0x40
/* 02F4 */ bne    $t0, $at, .L304
/* 02F8 */ addiu  $s4, $sp, 0x3C
/* 02FC */ b      .L414
/* 0300 */ or     $v0, $zero, $zero
.L304:
/* 0304 */ lw     $t9, GOT_objPopMessage($gp)
/* 0308 */ addiu  $s5, $sp, 0x38
/* 030C */ or     $a3, $s5, $zero
/* 0310 */ or     $a0, $s1, $zero
/* 0314 */ or     $a1, $s3, $zero
/* 0318 */ jalr   $t9
/* 031C */ or     $a2, $s4, $zero
/* 0320 */ beqz   $v0, .L374
/* 0324 */ lw     $gp, 0x30($sp)
/* 0328 */ lui    $s0, 0xA
/* 032C */ ori    $s0, $s0, 0x5
.L330:
/* 0330 */ lw     $t1, 0x40($sp)
/* 0334 */ bne    $t1, $s0, .L354
/* 0338 */ nop
/* 033C */ lw     $t9, GOT_bitTableSet($gp)
/* 0340 */ lh     $a0, 0x18($s2)
/* 0344 */ addiu  $a1, $zero, 0x1
/* 0348 */ jalr   $t9
/* 034C */ nop
/* 0350 */ lw     $gp, 0x30($sp)
.L354:
/* 0354 */ lw     $t9, GOT_objPopMessage($gp)
/* 0358 */ or     $a0, $s1, $zero
/* 035C */ or     $a1, $s3, $zero
/* 0360 */ or     $a2, $s4, $zero
/* 0364 */ jalr   $t9
/* 0368 */ or     $a3, $s5, $zero
/* 036C */ bnez   $v0, .L330
/* 0370 */ lw     $gp, 0x30($sp)
.L374:
/* 0374 */ lw     $t9, GOT_bitTableGet($gp)
/* 0378 */ addiu  $a0, $zero, 0x44
/* 037C */ jalr   $t9
/* 0380 */ nop
/* 0384 */ beqz   $v0, .L39C
/* 0388 */ lw     $gp, 0x30($sp)
/* 038C */ lbu    $t2, 0xAF($s1)
/* 0390 */ andi   $t3, $t2, 0xFFEF
/* 0394 */ b      .L3A8
/* 0398 */ sb     $t3, 0xAF($s1)
.L39C:
/* 039C */ lbu    $t4, 0xAF($s1)
/* 03A0 */ ori    $t5, $t4, 0x10
/* 03A4 */ sb     $t5, 0xAF($s1)
.L3A8:
/* 03A8 */ lbu    $t6, 0xAF($s1)
/* 03AC */ andi   $t7, $t6, 0x1
/* 03B0 */ beql   $t7, $zero, .L414
/* 03B4 */ or     $v0, $zero, $zero
/* 03B8 */ lw     $t8, GOT_gDLL_hud($gp)
/* 03BC */ addiu  $a0, $zero, 0x44
/* 03C0 */ lw     $t8, 0x0($t8)
/* 03C4 */ lw     $t9, 0x0($t8)
/* 03C8 */ lw     $t9, 0x20($t9)  # gDLL_hud[7]
/* 03CC */ jalr   $t9
/* 03D0 */ nop
/* 03D4 */ beqz   $v0, .L410
/* 03D8 */ lw     $gp, 0x30($sp)
/* 03DC */ lbu    $t0, 0xAF($s1)
/* 03E0 */ lw     $t2, GOT_gDLL_animseq($gp)
/* 03E4 */ or     $a0, $zero, $zero
/* 03E8 */ ori    $t1, $t0, 0x8
/* 03EC */ sb     $t1, 0xAF($s1)
/* 03F0 */ lw     $t2, 0x0($t2)
/* 03F4 */ or     $a1, $s1, $zero
/* 03F8 */ addiu  $a2, $zero, -0x1
/* 03FC */ lw     $t3, 0x0($t2)
/* 0400 */ lw     $t9, 0x48($t3)  # gDLL_animseq[17]
/* 0404 */ jalr   $t9
/* 0408 */ nop
/* 040C */ lw     $gp, 0x30($sp)
.L410:
/* 0410 */ or     $v0, $zero, $zero
.L414:
/* 0414 */ lw     $ra, 0x34($sp)
/* 0418 */ lw     $s0, 0x18($sp)
/* 041C */ lw     $s1, 0x1C($sp)
/* 0420 */ lw     $s2, 0x20($sp)
/* 0424 */ lw     $s3, 0x24($sp)
/* 0428 */ lw     $s4, 0x28($sp)
/* 042C */ lw     $s5, 0x2C($sp)
/* 0430 */ jr     $ra
/* 0434 */ addiu  $sp, $sp, 0x48
/* 0438 */ nop
/* 043C */ nop
