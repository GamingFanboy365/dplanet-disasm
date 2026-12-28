# DLL 312 (id 0x8067): NWMultiSeq (objects: NWMultiSeq)
# text 0x510, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   NWMultiSeq_ctor
dll_dtor   NWMultiSeq_dtor
dll_export NWMultiSeq_setup  # 0
dll_export NWMultiSeq_control  # 1
dll_export NWMultiSeq_update  # 2
dll_export NWMultiSeq_print  # 3
dll_export NWMultiSeq_free  # 4
dll_export NWMultiSeq_getModelFlags  # 5
dll_export NWMultiSeq_getStateSize  # 6
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import bitTableGet, 0x14
got_import bitTableSet, 0x18
got_import gDLL_animseq, 0x1C
got_import objDrawModel, 0x20
got_import objFreeObjectType, 0x24
dll_gp_relocs
    .word NWMultiSeq_setup
    .word NWMultiSeq_control
    .word NWMultiSeq_print
    .word NWMultiSeq_free
    .word NWMultiSeq_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel NWMultiSeq_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel NWMultiSeq_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel NWMultiSeq_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $ra, 0x2C($sp)
/* 002C */ sw     $gp, 0x28($sp)
/* 0030 */ sw     $s4, 0x24($sp)
/* 0034 */ sw     $s3, 0x20($sp)
/* 0038 */ sw     $s2, 0x1C($sp)
/* 003C */ sw     $s1, 0x18($sp)
/* 0040 */ sw     $s0, 0x14($sp)
/* 0044 */ sw     $a1, 0x34($sp)
/* 0048 */ sw     $a2, 0x38($sp)
/* 004C */ lw     $t6, 0x34($sp)
/* 0050 */ lw     $t9, GOT_text($gp)
/* 0054 */ lhu    $t0, 0xB0($a0)
/* 0058 */ lbu    $t7, 0x38($t6)
/* 005C */ addiu  $t9, $t9, %lo(NWMultiSeq_seqCallback)
/* 0060 */ ori    $t1, $t0, 0x6000
/* 0064 */ sll    $t8, $t7, 8
/* 0068 */ sh     $t8, 0x0($a0)
/* 006C */ sw     $t9, 0xBC($a0)
/* 0070 */ sh     $t1, 0xB0($a0)
/* 0074 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0078 */ lw     $s4, 0xB8($a0)
/* 007C */ addiu  $a1, $zero, 0x11
/* 0080 */ jalr   $t9
/* 0084 */ nop
/* 0088 */ lw     $gp, 0x28($sp)
/* 008C */ or     $s0, $zero, $zero
/* 0090 */ lw     $s1, 0x34($sp)
/* 0094 */ addiu  $s3, $zero, 0x8
/* 0098 */ addiu  $s2, $zero, -0x1
.L9C:
/* 009C */ lh     $a0, 0x18($s1)
/* 00A0 */ beql   $s2, $a0, .LCC
/* 00A4 */ slti   $at, $s0, 0x8
/* 00A8 */ lw     $t9, GOT_bitTableGet($gp)
/* 00AC */ jalr   $t9
/* 00B0 */ nop
/* 00B4 */ beqz   $v0, .LC8
/* 00B8 */ lw     $gp, 0x28($sp)
/* 00BC */ addiu  $s0, $s0, 0x1
/* 00C0 */ bne    $s0, $s3, .L9C
/* 00C4 */ addiu  $s1, $s1, 0x2
.LC8:
/* 00C8 */ slti   $at, $s0, 0x8
.LCC:
/* 00CC */ beql   $at, $zero, .LF0
/* 00D0 */ sb     $s0, 0x0($s4)
/* 00D4 */ lh     $t2, 0x18($s1)
/* 00D8 */ addiu  $t3, $zero, 0x8
/* 00DC */ bnel   $s2, $t2, .LF0
/* 00E0 */ sb     $s0, 0x0($s4)
/* 00E4 */ b      .LF0
/* 00E8 */ sb     $t3, 0x0($s4)
/* 00EC */ sb     $s0, 0x0($s4)
.LF0:
/* 00F0 */ lbu    $t4, 0x0($s4)
/* 00F4 */ lw     $t5, 0x34($sp)
/* 00F8 */ bnel   $s3, $t4, .L11C
/* 00FC */ lw     $ra, 0x2C($sp)
/* 0100 */ lbu    $t6, 0x39($t5)
/* 0104 */ addiu  $t8, $zero, 0x9
/* 0108 */ andi   $t7, $t6, 0x10
/* 010C */ beql   $t7, $zero, .L11C
/* 0110 */ lw     $ra, 0x2C($sp)
/* 0114 */ sb     $t8, 0x0($s4)
/* 0118 */ lw     $ra, 0x2C($sp)
.L11C:
/* 011C */ lw     $s0, 0x14($sp)
/* 0120 */ lw     $s1, 0x18($sp)
/* 0124 */ lw     $s2, 0x1C($sp)
/* 0128 */ lw     $s3, 0x20($sp)
/* 012C */ lw     $s4, 0x24($sp)
/* 0130 */ jr     $ra
/* 0134 */ addiu  $sp, $sp, 0x30

# export 1
glabel NWMultiSeq_control
/* 0138 */ lui    $gp, 0x0
/* 013C */ ori    $gp, $gp, 0x0
/* 0140 */ nop
/* 0144 */ addiu  $sp, $sp, -0x38
/* 0148 */ sw     $s0, 0x18($sp)
/* 014C */ or     $s0, $a0, $zero
/* 0150 */ sw     $ra, 0x2C($sp)
/* 0154 */ sw     $gp, 0x28($sp)
/* 0158 */ sw     $s3, 0x24($sp)
/* 015C */ sw     $s2, 0x20($sp)
/* 0160 */ sw     $s1, 0x1C($sp)
/* 0164 */ lw     $s2, 0xB8($s0)
/* 0168 */ lw     $a3, 0x4C($s0)
/* 016C */ lbu    $v1, 0x1($s2)
/* 0170 */ andi   $t6, $v1, 0x1
/* 0174 */ beql   $t6, $zero, .L1D4
/* 0178 */ lbu    $v0, 0x0($s2)
/* 017C */ lbu    $v0, 0x0($s2)
/* 0180 */ addiu  $s3, $zero, -0x1
/* 0184 */ sll    $t7, $v0, 1
/* 0188 */ addu   $t8, $a3, $t7
/* 018C */ lh     $a0, 0x18($t8)
/* 0190 */ beql   $s3, $a0, .L1C0
/* 0194 */ addiu  $at, $zero, -0x2
/* 0198 */ lw     $t9, GOT_bitTableSet($gp)
/* 019C */ addiu  $a1, $zero, 0x1
/* 01A0 */ sw     $a3, 0x30($sp)
/* 01A4 */ jalr   $t9
/* 01A8 */ nop
/* 01AC */ lw     $gp, 0x28($sp)
/* 01B0 */ lw     $a3, 0x30($sp)
/* 01B4 */ lbu    $v1, 0x1($s2)
/* 01B8 */ lbu    $v0, 0x0($s2)
/* 01BC */ addiu  $at, $zero, -0x2
.L1C0:
/* 01C0 */ and    $t9, $v1, $at
/* 01C4 */ addiu  $t0, $v0, 0x1
/* 01C8 */ sb     $t9, 0x1($s2)
/* 01CC */ sb     $t0, 0x0($s2)
/* 01D0 */ lbu    $v0, 0x0($s2)
.L1D4:
/* 01D4 */ addiu  $at, $zero, 0x8
/* 01D8 */ addiu  $s3, $zero, -0x1
/* 01DC */ beq    $v0, $at, .L2D4
/* 01E0 */ or     $a0, $v0, $zero
/* 01E4 */ addiu  $at, $zero, 0x9
/* 01E8 */ beq    $v0, $at, .L200
/* 01EC */ addiu  $at, $zero, 0xA
/* 01F0 */ beq    $v0, $at, .L2D4
/* 01F4 */ sll    $t5, $v0, 1
/* 01F8 */ b      .L25C
/* 01FC */ addu   $t6, $a3, $t5
.L200:
/* 0200 */ lw     $s1, GOT_gDLL_animseq($gp)
/* 0204 */ lh     $a1, 0x3C($a3)
/* 0208 */ sw     $a3, 0x30($sp)
/* 020C */ lw     $t1, 0x0($s1)
/* 0210 */ or     $a0, $s0, $zero
/* 0214 */ lw     $t2, 0x0($t1)
/* 0218 */ lw     $t9, 0x54($t2)  # gDLL_animseq[20]
/* 021C */ jalr   $t9
/* 0220 */ nop
/* 0224 */ lw     $t3, 0x0($s1)
/* 0228 */ lw     $a3, 0x30($sp)
/* 022C */ lw     $gp, 0x28($sp)
/* 0230 */ lw     $t4, 0x0($t3)
/* 0234 */ or     $a1, $s0, $zero
/* 0238 */ lbu    $a0, 0x3A($a3)
/* 023C */ lw     $t9, 0x48($t4)  # gDLL_animseq[17]
/* 0240 */ lbu    $a2, 0x3B($a3)
/* 0244 */ jalr   $t9
/* 0248 */ nop
/* 024C */ lw     $gp, 0x28($sp)
/* 0250 */ lw     $a3, 0x30($sp)
/* 0254 */ b      .L2D4
/* 0258 */ lbu    $a0, 0x0($s2)
.L25C:
/* 025C */ lh     $a0, 0x28($t6)
/* 0260 */ addiu  $t7, $zero, 0x8
/* 0264 */ bne    $s3, $a0, .L274
/* 0268 */ nop
/* 026C */ b      .L2D0
/* 0270 */ sb     $t7, 0x0($s2)
.L274:
/* 0274 */ lw     $t9, GOT_bitTableGet($gp)
/* 0278 */ sw     $a3, 0x30($sp)
/* 027C */ jalr   $t9
/* 0280 */ nop
/* 0284 */ lw     $gp, 0x28($sp)
/* 0288 */ beqz   $v0, .L2D0
/* 028C */ lw     $a3, 0x30($sp)
/* 0290 */ lbu    $t8, 0x0($s2)
/* 0294 */ addu   $t0, $a3, $t8
/* 0298 */ lb     $a0, 0x40($t0)
/* 029C */ beql   $s3, $a0, .L2D4
/* 02A0 */ lbu    $a0, 0x0($s2)
/* 02A4 */ lw     $s1, GOT_gDLL_animseq($gp)
/* 02A8 */ sw     $a3, 0x30($sp)
/* 02AC */ or     $a1, $s0, $zero
/* 02B0 */ lw     $t1, 0x0($s1)
/* 02B4 */ or     $a2, $s3, $zero
/* 02B8 */ lw     $t2, 0x0($t1)
/* 02BC */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 02C0 */ jalr   $t9
/* 02C4 */ nop
/* 02C8 */ lw     $gp, 0x28($sp)
/* 02CC */ lw     $a3, 0x30($sp)
.L2D0:
/* 02D0 */ lbu    $a0, 0x0($s2)
.L2D4:
/* 02D4 */ addiu  $v0, $a0, -0x1
/* 02D8 */ bltz   $v0, .L31C
/* 02DC */ sll    $s0, $v0, 1
/* 02E0 */ addu   $s1, $a3, $s0
.L2E4:
/* 02E4 */ lh     $a0, 0x18($s1)
/* 02E8 */ beql   $s3, $a0, .L320
/* 02EC */ lw     $ra, 0x2C($sp)
/* 02F0 */ lw     $t9, GOT_bitTableGet($gp)
/* 02F4 */ jalr   $t9
/* 02F8 */ nop
/* 02FC */ bnez   $v0, .L31C
/* 0300 */ lw     $gp, 0x28($sp)
/* 0304 */ lbu    $t3, 0x0($s2)
/* 0308 */ addiu  $s0, $s0, -0x2
/* 030C */ addiu  $s1, $s1, -0x2
/* 0310 */ addiu  $t4, $t3, -0x1
/* 0314 */ bgez   $s0, .L2E4
/* 0318 */ sb     $t4, 0x0($s2)
.L31C:
/* 031C */ lw     $ra, 0x2C($sp)
.L320:
/* 0320 */ lw     $s0, 0x18($sp)
/* 0324 */ lw     $s1, 0x1C($sp)
/* 0328 */ lw     $s2, 0x20($sp)
/* 032C */ lw     $s3, 0x24($sp)
/* 0330 */ jr     $ra
/* 0334 */ addiu  $sp, $sp, 0x38

# export 2
glabel NWMultiSeq_update
/* 0338 */ sw     $a0, 0x0($sp)
/* 033C */ jr     $ra
/* 0340 */ nop

# export 3
glabel NWMultiSeq_print
/* 0344 */ lui    $gp, 0x0
/* 0348 */ ori    $gp, $gp, 0x0
/* 034C */ nop
/* 0350 */ addiu  $sp, $sp, -0x28
/* 0354 */ sw     $ra, 0x24($sp)
/* 0358 */ sw     $gp, 0x20($sp)
/* 035C */ lb     $t6, 0x3F($sp)
/* 0360 */ lw     $t7, 0x38($sp)
/* 0364 */ lui    $at, 0x3F80
/* 0368 */ beql   $t6, $zero, .L38C
/* 036C */ lw     $ra, 0x24($sp)
/* 0370 */ lw     $t9, GOT_objDrawModel($gp)
/* 0374 */ mtc1   $at, $f18
/* 0378 */ sw     $t7, 0x10($sp)
/* 037C */ jalr   $t9
/* 0380 */ swc1   $f18, 0x14($sp)
/* 0384 */ lw     $gp, 0x20($sp)
/* 0388 */ lw     $ra, 0x24($sp)
.L38C:
/* 038C */ addiu  $sp, $sp, 0x28
/* 0390 */ jr     $ra
/* 0394 */ nop

# export 4
glabel NWMultiSeq_free
/* 0398 */ lui    $gp, 0x0
/* 039C */ ori    $gp, $gp, 0x0
/* 03A0 */ nop
/* 03A4 */ addiu  $sp, $sp, -0x20
/* 03A8 */ sw     $ra, 0x1C($sp)
/* 03AC */ sw     $gp, 0x18($sp)
/* 03B0 */ sw     $a1, 0x24($sp)
/* 03B4 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 03B8 */ addiu  $a1, $zero, 0x11
/* 03BC */ jalr   $t9
/* 03C0 */ nop
/* 03C4 */ lw     $gp, 0x18($sp)
/* 03C8 */ lw     $ra, 0x1C($sp)
/* 03CC */ addiu  $sp, $sp, 0x20
/* 03D0 */ jr     $ra
/* 03D4 */ nop

# export 5
glabel NWMultiSeq_getModelFlags
/* 03D8 */ sw     $a0, 0x0($sp)
/* 03DC */ or     $v0, $zero, $zero
/* 03E0 */ jr     $ra
/* 03E4 */ nop

# export 6
glabel NWMultiSeq_getStateSize
/* 03E8 */ sw     $a0, 0x0($sp)
/* 03EC */ sw     $a1, 0x4($sp)
/* 03F0 */ addiu  $v0, $zero, 0x2
/* 03F4 */ jr     $ra
/* 03F8 */ nop

# stops the running sequence as soon as the bit of the next one is set
glabel NWMultiSeq_seqCallback
/* 03FC */ lui    $gp, 0x0
/* 0400 */ ori    $gp, $gp, 0x0
/* 0404 */ nop
/* 0408 */ addiu  $sp, $sp, -0x28
/* 040C */ sw     $a1, 0x2C($sp)
/* 0410 */ or     $a1, $a0, $zero
/* 0414 */ sw     $ra, 0x1C($sp)
/* 0418 */ sw     $gp, 0x18($sp)
/* 041C */ sw     $a0, 0x28($sp)
/* 0420 */ sw     $a3, 0x34($sp)
/* 0424 */ addiu  $t1, $zero, -0x1
/* 0428 */ lh     $t6, 0x7C($a2)
/* 042C */ lw     $t0, 0xB8($a1)
/* 0430 */ lw     $a3, 0x4C($a1)
/* 0434 */ sb     $zero, 0x62($a2)
/* 0438 */ sh     $t6, 0x7A($a2)
/* 043C */ lh     $t7, 0xB4($a1)
/* 0440 */ bnel   $t1, $t7, .L454
/* 0444 */ lbu    $a2, 0x0($t0)
/* 0448 */ b      .L4F4
/* 044C */ or     $v0, $zero, $zero
/* 0450 */ lbu    $a2, 0x0($t0)
.L454:
/* 0454 */ addiu  $at, $zero, 0x8
/* 0458 */ beq    $a2, $at, .L4E4
/* 045C */ addiu  $at, $zero, 0x9
/* 0460 */ beq    $a2, $at, .L4E4
/* 0464 */ addiu  $v0, $a2, 0x1
/* 0468 */ slti   $at, $v0, 0x8
/* 046C */ beqz   $at, .L4E4
/* 0470 */ sll    $t8, $v0, 1
/* 0474 */ addu   $t9, $a3, $t8
/* 0478 */ lh     $a0, 0x28($t9)
/* 047C */ sll    $t2, $a2, 1
/* 0480 */ addu   $t3, $a3, $t2
/* 0484 */ beql   $t1, $a0, .L4E8
/* 0488 */ lbu    $t7, 0x1($t0)
/* 048C */ lh     $t4, 0x28($t3)
/* 0490 */ beql   $a0, $t4, .L4E8
/* 0494 */ lbu    $t7, 0x1($t0)
/* 0498 */ lw     $t9, GOT_bitTableGet($gp)
/* 049C */ sw     $a1, 0x28($sp)
/* 04A0 */ sw     $t0, 0x20($sp)
/* 04A4 */ jalr   $t9
/* 04A8 */ nop
/* 04AC */ lw     $gp, 0x18($sp)
/* 04B0 */ lw     $a1, 0x28($sp)
/* 04B4 */ beqz   $v0, .L4E4
/* 04B8 */ lw     $t0, 0x20($sp)
/* 04BC */ lw     $t5, GOT_gDLL_animseq($gp)
/* 04C0 */ lh     $a0, 0xB4($a1)
/* 04C4 */ sw     $t0, 0x20($sp)
/* 04C8 */ lw     $t5, 0x0($t5)
/* 04CC */ lw     $t6, 0x0($t5)
/* 04D0 */ lw     $t9, 0x4C($t6)  # gDLL_animseq[18]
/* 04D4 */ jalr   $t9
/* 04D8 */ nop
/* 04DC */ lw     $gp, 0x18($sp)
/* 04E0 */ lw     $t0, 0x20($sp)
.L4E4:
/* 04E4 */ lbu    $t7, 0x1($t0)
.L4E8:
/* 04E8 */ or     $v0, $zero, $zero
/* 04EC */ ori    $t8, $t7, 0x1
/* 04F0 */ sb     $t8, 0x1($t0)
.L4F4:
/* 04F4 */ lw     $ra, 0x1C($sp)
/* 04F8 */ addiu  $sp, $sp, 0x28
/* 04FC */ jr     $ra
/* 0500 */ nop
/* 0504 */ nop
/* 0508 */ nop
/* 050C */ nop

dll_rodata
ro_0:
    .asciz "prempting the sequence\n"
    .balign 4
    .word 0x00000000
    .word 0x00000000
