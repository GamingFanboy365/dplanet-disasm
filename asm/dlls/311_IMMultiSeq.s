# DLL 311 (id 0x8066): IMMultiSeq (objects: IMMultiSeq)
# text 0x480, rodata 0x30, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   IMMultiSeq_ctor
dll_dtor   IMMultiSeq_dtor
dll_export IMMultiSeq_setup  # 0
dll_export IMMultiSeq_control  # 1
dll_export IMMultiSeq_update  # 2
dll_export IMMultiSeq_print  # 3
dll_export IMMultiSeq_free  # 4
dll_export IMMultiSeq_getModelFlags  # 5
dll_export IMMultiSeq_getStateSize  # 6
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import bitTableGet, 0x14
got_import bitTableSet, 0x18
got_import gDLL_animseq, 0x1C
got_import objDrawModel, 0x20
got_import objFreeObjectType, 0x24
dll_gp_relocs
    .word IMMultiSeq_setup
    .word IMMultiSeq_control
    .word IMMultiSeq_print
    .word IMMultiSeq_free
    .word IMMultiSeq_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel IMMultiSeq_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel IMMultiSeq_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel IMMultiSeq_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x38
/* 0028 */ sw     $s3, 0x24($sp)
/* 002C */ or     $s3, $a1, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $s2, 0x20($sp)
/* 003C */ sw     $s1, 0x1C($sp)
/* 0040 */ sw     $s0, 0x18($sp)
/* 0044 */ sw     $a2, 0x40($sp)
/* 0048 */ lw     $t6, 0xB8($a0)
/* 004C */ lw     $t9, GOT_text($gp)
/* 0050 */ sw     $t6, 0x34($sp)
/* 0054 */ lbu    $t7, 0x28($s3)
/* 0058 */ lhu    $t0, 0xB0($a0)
/* 005C */ addiu  $t9, $t9, %lo(IMMultiSeq_seqCallback)
/* 0060 */ sll    $t8, $t7, 8
/* 0064 */ ori    $t1, $t0, 0x6000
/* 0068 */ sh     $t8, 0x0($a0)
/* 006C */ sw     $t9, 0xBC($a0)
/* 0070 */ sh     $t1, 0xB0($a0)
/* 0074 */ lbu    $t2, 0x2A($s3)
/* 0078 */ lw     $t4, 0x50($a0)
/* 007C */ sb     $t2, 0xAD($a0)
/* 0080 */ lb     $t3, 0xAD($a0)
/* 0084 */ lb     $t5, 0x5D($t4)
/* 0088 */ slt    $at, $t3, $t5
/* 008C */ bnez   $at, .L98
/* 0090 */ nop
/* 0094 */ sb     $zero, 0xAD($a0)
.L98:
/* 0098 */ lw     $t9, GOT_objAddObjectType($gp)
/* 009C */ addiu  $a1, $zero, 0x11
/* 00A0 */ jalr   $t9
/* 00A4 */ nop
/* 00A8 */ lw     $gp, 0x28($sp)
/* 00AC */ or     $s1, $zero, $zero
/* 00B0 */ or     $s0, $s3, $zero
/* 00B4 */ addiu  $s2, $zero, 0x4
.LB8:
/* 00B8 */ lw     $t9, GOT_bitTableGet($gp)
/* 00BC */ lh     $a0, 0x18($s0)
/* 00C0 */ jalr   $t9
/* 00C4 */ nop
/* 00C8 */ lbu    $t6, 0x30($s3)
/* 00CC */ addiu  $t7, $s1, 0x4
/* 00D0 */ lw     $gp, 0x28($sp)
/* 00D4 */ srav   $t8, $t6, $t7
/* 00D8 */ andi   $t9, $t8, 0x1
/* 00DC */ beql   $v0, $t9, .LF4
/* 00E0 */ lw     $t0, 0x34($sp)
/* 00E4 */ addiu  $s1, $s1, 0x1
/* 00E8 */ bne    $s1, $s2, .LB8
/* 00EC */ addiu  $s0, $s0, 0x2
/* 00F0 */ lw     $t0, 0x34($sp)
.LF4:
/* 00F4 */ sb     $s1, 0x0($t0)
/* 00F8 */ lw     $ra, 0x2C($sp)
/* 00FC */ lw     $s0, 0x18($sp)
/* 0100 */ lw     $s1, 0x1C($sp)
/* 0104 */ lw     $s2, 0x20($sp)
/* 0108 */ lw     $s3, 0x24($sp)
/* 010C */ jr     $ra
/* 0110 */ addiu  $sp, $sp, 0x38

# export 1
glabel IMMultiSeq_control
/* 0114 */ lui    $gp, 0x0
/* 0118 */ ori    $gp, $gp, 0x0
/* 011C */ nop
/* 0120 */ addiu  $sp, $sp, -0x30
/* 0124 */ sw     $s1, 0x18($sp)
/* 0128 */ or     $s1, $a0, $zero
/* 012C */ sw     $ra, 0x2C($sp)
/* 0130 */ sw     $gp, 0x28($sp)
/* 0134 */ sw     $s4, 0x24($sp)
/* 0138 */ sw     $s3, 0x20($sp)
/* 013C */ sw     $s2, 0x1C($sp)
/* 0140 */ sw     $s0, 0x14($sp)
/* 0144 */ lw     $s2, 0xB8($s1)
/* 0148 */ lw     $s3, 0x4C($s1)
/* 014C */ lbu    $t6, 0x1($s2)
/* 0150 */ andi   $t7, $t6, 0x1
/* 0154 */ beql   $t7, $zero, .L1A8
/* 0158 */ lbu    $v0, 0x0($s2)
/* 015C */ lbu    $v0, 0x0($s2)
/* 0160 */ lbu    $t8, 0x30($s3)
/* 0164 */ addiu  $t9, $v0, 0x4
/* 0168 */ srav   $s0, $t8, $t9
/* 016C */ lw     $t9, GOT_bitTableSet($gp)
/* 0170 */ sll    $t2, $v0, 1
/* 0174 */ addu   $t3, $s3, $t2
/* 0178 */ andi   $t0, $s0, 0x1
/* 017C */ sltiu  $a1, $t0, 0x1
/* 0180 */ jalr   $t9
/* 0184 */ lh     $a0, 0x18($t3)
/* 0188 */ lbu    $t4, 0x1($s2)
/* 018C */ lbu    $t6, 0x0($s2)
/* 0190 */ lw     $gp, 0x28($sp)
/* 0194 */ andi   $t5, $t4, 0xFFFE
/* 0198 */ addiu  $t7, $t6, 0x1
/* 019C */ sb     $t5, 0x1($s2)
/* 01A0 */ sb     $t7, 0x0($s2)
/* 01A4 */ lbu    $v0, 0x0($s2)
.L1A8:
/* 01A8 */ addiu  $at, $zero, 0x4
/* 01AC */ bne    $v0, $at, .L1BC
/* 01B0 */ or     $v1, $v0, $zero
/* 01B4 */ b      .L23C
/* 01B8 */ addiu  $s4, $zero, -0x1
.L1BC:
/* 01BC */ sll    $t8, $v0, 1
/* 01C0 */ addu   $t9, $s3, $t8
/* 01C4 */ lh     $a0, 0x20($t9)
/* 01C8 */ addiu  $s4, $zero, -0x1
/* 01CC */ addiu  $t0, $zero, 0x4
/* 01D0 */ bnel   $s4, $a0, .L1E4
/* 01D4 */ lbu    $t1, 0x30($s3)
/* 01D8 */ b      .L238
/* 01DC */ sb     $t0, 0x0($s2)
/* 01E0 */ lbu    $t1, 0x30($s3)
.L1E4:
/* 01E4 */ lw     $t9, GOT_bitTableGet($gp)
/* 01E8 */ srav   $s0, $t1, $v1
/* 01EC */ andi   $t2, $s0, 0x1
/* 01F0 */ jalr   $t9
/* 01F4 */ sltiu  $s0, $t2, 0x1
/* 01F8 */ bne    $v0, $s0, .L238
/* 01FC */ lw     $gp, 0x28($sp)
/* 0200 */ lbu    $t4, 0x0($s2)
/* 0204 */ addu   $t5, $s3, $t4
/* 0208 */ lb     $a0, 0x2C($t5)
/* 020C */ beql   $s4, $a0, .L23C
/* 0210 */ lbu    $v1, 0x0($s2)
/* 0214 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 0218 */ or     $a1, $s1, $zero
/* 021C */ or     $a2, $s4, $zero
/* 0220 */ lw     $t6, 0x0($t6)
/* 0224 */ lw     $t7, 0x0($t6)
/* 0228 */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 022C */ jalr   $t9
/* 0230 */ nop
/* 0234 */ lw     $gp, 0x28($sp)
.L238:
/* 0238 */ lbu    $v1, 0x0($s2)
.L23C:
/* 023C */ addiu  $s0, $v1, -0x1
/* 0240 */ bltz   $s0, .L298
/* 0244 */ sll    $t8, $s0, 1
/* 0248 */ addu   $s1, $s3, $t8
.L24C:
/* 024C */ lh     $a0, 0x18($s1)
/* 0250 */ beql   $s4, $a0, .L29C
/* 0254 */ lw     $ra, 0x2C($sp)
/* 0258 */ lw     $t9, GOT_bitTableGet($gp)
/* 025C */ jalr   $t9
/* 0260 */ nop
/* 0264 */ lbu    $t0, 0x30($s3)
/* 0268 */ addiu  $t1, $s0, 0x4
/* 026C */ lw     $gp, 0x28($sp)
/* 0270 */ srav   $t2, $t0, $t1
/* 0274 */ andi   $t3, $t2, 0x1
/* 0278 */ bnel   $v0, $t3, .L29C
/* 027C */ lw     $ra, 0x2C($sp)
/* 0280 */ lbu    $t4, 0x0($s2)
/* 0284 */ addiu  $s0, $s0, -0x1
/* 0288 */ addiu  $s1, $s1, -0x2
/* 028C */ addiu  $t5, $t4, -0x1
/* 0290 */ bgez   $s0, .L24C
/* 0294 */ sb     $t5, 0x0($s2)
.L298:
/* 0298 */ lw     $ra, 0x2C($sp)
.L29C:
/* 029C */ lw     $s0, 0x14($sp)
/* 02A0 */ lw     $s1, 0x18($sp)
/* 02A4 */ lw     $s2, 0x1C($sp)
/* 02A8 */ lw     $s3, 0x20($sp)
/* 02AC */ lw     $s4, 0x24($sp)
/* 02B0 */ jr     $ra
/* 02B4 */ addiu  $sp, $sp, 0x30

# export 2
glabel IMMultiSeq_update
/* 02B8 */ sw     $a0, 0x0($sp)
/* 02BC */ jr     $ra
/* 02C0 */ nop

# export 3
glabel IMMultiSeq_print
/* 02C4 */ lui    $gp, 0x0
/* 02C8 */ ori    $gp, $gp, 0x0
/* 02CC */ nop
/* 02D0 */ addiu  $sp, $sp, -0x28
/* 02D4 */ sw     $ra, 0x24($sp)
/* 02D8 */ sw     $gp, 0x20($sp)
/* 02DC */ lb     $t6, 0x3F($sp)
/* 02E0 */ lw     $t7, 0x38($sp)
/* 02E4 */ lui    $at, 0x3F80
/* 02E8 */ beql   $t6, $zero, .L30C
/* 02EC */ lw     $ra, 0x24($sp)
/* 02F0 */ lw     $t9, GOT_objDrawModel($gp)
/* 02F4 */ mtc1   $at, $f18
/* 02F8 */ sw     $t7, 0x10($sp)
/* 02FC */ jalr   $t9
/* 0300 */ swc1   $f18, 0x14($sp)
/* 0304 */ lw     $gp, 0x20($sp)
/* 0308 */ lw     $ra, 0x24($sp)
.L30C:
/* 030C */ addiu  $sp, $sp, 0x28
/* 0310 */ jr     $ra
/* 0314 */ nop

# export 4
glabel IMMultiSeq_free
/* 0318 */ lui    $gp, 0x0
/* 031C */ ori    $gp, $gp, 0x0
/* 0320 */ nop
/* 0324 */ addiu  $sp, $sp, -0x20
/* 0328 */ sw     $ra, 0x1C($sp)
/* 032C */ sw     $gp, 0x18($sp)
/* 0330 */ sw     $a1, 0x24($sp)
/* 0334 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0338 */ addiu  $a1, $zero, 0x11
/* 033C */ jalr   $t9
/* 0340 */ nop
/* 0344 */ lw     $gp, 0x18($sp)
/* 0348 */ lw     $ra, 0x1C($sp)
/* 034C */ addiu  $sp, $sp, 0x20
/* 0350 */ jr     $ra
/* 0354 */ nop

# export 5
glabel IMMultiSeq_getModelFlags
/* 0358 */ sw     $a0, 0x0($sp)
/* 035C */ or     $v0, $zero, $zero
/* 0360 */ jr     $ra
/* 0364 */ nop

# export 6
glabel IMMultiSeq_getStateSize
/* 0368 */ sw     $a0, 0x0($sp)
/* 036C */ sw     $a1, 0x4($sp)
/* 0370 */ addiu  $v0, $zero, 0x2
/* 0374 */ jr     $ra
/* 0378 */ nop

# stops the running sequence as soon as the bit of the next one has its value
glabel IMMultiSeq_seqCallback
/* 037C */ lui    $gp, 0x0
/* 0380 */ ori    $gp, $gp, 0x0
/* 0384 */ nop
/* 0388 */ addiu  $sp, $sp, -0x30
/* 038C */ sw     $a1, 0x34($sp)
/* 0390 */ or     $a1, $a0, $zero
/* 0394 */ sw     $ra, 0x1C($sp)
/* 0398 */ sw     $gp, 0x18($sp)
/* 039C */ sw     $a0, 0x30($sp)
/* 03A0 */ sw     $a3, 0x3C($sp)
/* 03A4 */ addiu  $t0, $zero, -0x1
/* 03A8 */ lh     $t6, 0x7C($a2)
/* 03AC */ lw     $a3, 0xB8($a1)
/* 03B0 */ lw     $v1, 0x4C($a1)
/* 03B4 */ sb     $zero, 0x62($a2)
/* 03B8 */ sh     $t6, 0x7A($a2)
/* 03BC */ lh     $t7, 0xB4($a1)
/* 03C0 */ bnel   $t0, $t7, .L3D4
/* 03C4 */ lbu    $a0, 0x0($a3)
/* 03C8 */ b      .L46C
/* 03CC */ or     $v0, $zero, $zero
/* 03D0 */ lbu    $a0, 0x0($a3)
.L3D4:
/* 03D4 */ addiu  $at, $zero, 0x4
/* 03D8 */ beq    $a0, $at, .L45C
/* 03DC */ addiu  $v0, $a0, 0x1
/* 03E0 */ slti   $at, $v0, 0x4
/* 03E4 */ beqz   $at, .L45C
/* 03E8 */ sll    $t8, $v0, 1
/* 03EC */ addu   $t9, $v1, $t8
/* 03F0 */ lh     $a0, 0x20($t9)
/* 03F4 */ beql   $t0, $a0, .L460
/* 03F8 */ lbu    $t8, 0x1($a3)
/* 03FC */ lbu    $t1, 0x30($v1)
/* 0400 */ lw     $t9, GOT_bitTableGet($gp)
/* 0404 */ sw     $a3, 0x28($sp)
/* 0408 */ srav   $t2, $t1, $v0
/* 040C */ andi   $t3, $t2, 0x1
/* 0410 */ sltiu  $t4, $t3, 0x1
/* 0414 */ sw     $t4, 0x20($sp)
/* 0418 */ jalr   $t9
/* 041C */ sw     $a1, 0x30($sp)
/* 0420 */ lw     $t5, 0x20($sp)
/* 0424 */ lw     $gp, 0x18($sp)
/* 0428 */ lw     $a1, 0x30($sp)
/* 042C */ bne    $v0, $t5, .L45C
/* 0430 */ lw     $a3, 0x28($sp)
/* 0434 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 0438 */ lh     $a0, 0xB4($a1)
/* 043C */ sw     $a3, 0x28($sp)
/* 0440 */ lw     $t6, 0x0($t6)
/* 0444 */ lw     $t7, 0x0($t6)
/* 0448 */ lw     $t9, 0x4C($t7)  # gDLL_animseq[18]
/* 044C */ jalr   $t9
/* 0450 */ nop
/* 0454 */ lw     $gp, 0x18($sp)
/* 0458 */ lw     $a3, 0x28($sp)
.L45C:
/* 045C */ lbu    $t8, 0x1($a3)
.L460:
/* 0460 */ or     $v0, $zero, $zero
/* 0464 */ ori    $t1, $t8, 0x1
/* 0468 */ sb     $t1, 0x1($a3)
.L46C:
/* 046C */ lw     $ra, 0x1C($sp)
/* 0470 */ addiu  $sp, $sp, 0x30
/* 0474 */ jr     $ra
/* 0478 */ nop
/* 047C */ nop

dll_rodata
ro_0:
    .asciz "SEQOBJ.c: modelno out of range romdefno=%d\n"
    .balign 4
    .word 0x00000000
