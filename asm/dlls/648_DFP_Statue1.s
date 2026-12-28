# DLL 648 (id 0x81B7): DFP_Statue1 (objects: DFP_Statue1)
# text 0x410, rodata 0x0, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DFP_Statue1_ctor
dll_dtor   DFP_Statue1_dtor
dll_export DFP_Statue1_setup  # 0
dll_export DFP_Statue1_control  # 1
dll_export DFP_Statue1_update  # 2
dll_export DFP_Statue1_print  # 3
dll_export DFP_Statue1_free  # 4
dll_export DFP_Statue1_getModelFlags  # 5
dll_export DFP_Statue1_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import gDLL_animseq, 0x14
got_import bitTableSet, 0x18
dll_gp_relocs
    .word DFP_Statue1_setup
    .word DFP_Statue1_control
    .word DFP_Statue1_update
    .word DFP_Statue1_updateSequences
    .word DFP_Statue1_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel DFP_Statue1_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFP_Statue1_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFP_Statue1_setup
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
/* 0040 */ lw     $t8, GOT_text($gp)
/* 0044 */ lw     $v1, 0xB8($a2)
/* 0048 */ sll    $t7, $t6, 8
/* 004C */ addiu  $t8, $t8, %lo(DFP_Statue1_seqCallback)
/* 0050 */ sh     $t7, 0x0($a2)
/* 0054 */ sw     $t8, 0xBC($a2)
/* 0058 */ lb     $t9, 0x19($a1)
/* 005C */ sb     $t9, 0x5($v1)
/* 0060 */ lh     $t0, 0x1E($a1)
/* 0064 */ sh     $t0, 0x0($v1)
/* 0068 */ lh     $t1, 0x20($a1)
/* 006C */ sh     $t1, 0x2($v1)
/* 0070 */ lw     $t9, GOT_bitTableGet($gp)
/* 0074 */ lh     $a0, 0x2($v1)
/* 0078 */ sw     $a2, 0x28($sp)
/* 007C */ jalr   $t9
/* 0080 */ sw     $v1, 0x24($sp)
/* 0084 */ lw     $gp, 0x18($sp)
/* 0088 */ lw     $v1, 0x24($sp)
/* 008C */ beqz   $v0, .L9C
/* 0090 */ lw     $a2, 0x28($sp)
/* 0094 */ addiu  $t2, $zero, 0x1
/* 0098 */ sb     $t2, 0x4($v1)
.L9C:
/* 009C */ lhu    $t3, 0xB0($a2)
/* 00A0 */ ori    $t4, $t3, 0x4000
/* 00A4 */ sh     $t4, 0xB0($a2)
/* 00A8 */ lw     $ra, 0x1C($sp)
/* 00AC */ jr     $ra
/* 00B0 */ addiu  $sp, $sp, 0x28

# export 1
glabel DFP_Statue1_control
/* 00B4 */ lui    $gp, 0x0
/* 00B8 */ ori    $gp, $gp, 0x0
/* 00BC */ nop
/* 00C0 */ addiu  $sp, $sp, -0x20
/* 00C4 */ sw     $ra, 0x1C($sp)
/* 00C8 */ sw     $gp, 0x18($sp)
/* 00CC */ lw     $t9, GOT_text($gp)
/* 00D0 */ addiu  $t9, $t9, %lo(DFP_Statue1_updateSequences)
/* 00D4 */ jalr   $t9
/* 00D8 */ nop
/* 00DC */ lw     $gp, 0x18($sp)
/* 00E0 */ lw     $ra, 0x1C($sp)
/* 00E4 */ addiu  $sp, $sp, 0x20
/* 00E8 */ jr     $ra
/* 00EC */ nop

# export 2
glabel DFP_Statue1_update
/* 00F0 */ lui    $gp, 0x0
/* 00F4 */ ori    $gp, $gp, 0x0
/* 00F8 */ nop
/* 00FC */ lw     $v0, GOT_data($gp)
/* 0100 */ sw     $a0, 0x0($sp)
/* 0104 */ addiu  $v0, $v0, %lo(data_0)
/* 0108 */ lh     $t6, 0x0($v0)
/* 010C */ addiu  $at, $zero, 0x4
/* 0110 */ bne    $t6, $at, .L11C
/* 0114 */ nop
/* 0118 */ sh     $zero, 0x0($v0)
.L11C:
/* 011C */ jr     $ra
/* 0120 */ nop

# export 3
glabel DFP_Statue1_print
/* 0124 */ sw     $a0, 0x0($sp)
/* 0128 */ sw     $a1, 0x4($sp)
/* 012C */ sw     $a2, 0x8($sp)
/* 0130 */ sw     $a3, 0xC($sp)
/* 0134 */ jr     $ra
/* 0138 */ nop

# export 4
glabel DFP_Statue1_free
/* 013C */ sw     $a0, 0x0($sp)
/* 0140 */ sw     $a1, 0x4($sp)
/* 0144 */ jr     $ra
/* 0148 */ nop

# export 5
glabel DFP_Statue1_getModelFlags
/* 014C */ sw     $a0, 0x0($sp)
/* 0150 */ or     $v0, $zero, $zero
/* 0154 */ jr     $ra
/* 0158 */ nop

# export 6
glabel DFP_Statue1_getStateSize
/* 015C */ sw     $a0, 0x0($sp)
/* 0160 */ sw     $a1, 0x4($sp)
/* 0164 */ addiu  $v0, $zero, 0x6
/* 0168 */ jr     $ra
/* 016C */ nop

# starts sequence 0 on its bit; after all four are done, sequence 1 brings them back
glabel DFP_Statue1_updateSequences
/* 0170 */ lui    $gp, 0x0
/* 0174 */ ori    $gp, $gp, 0x0
/* 0178 */ nop
/* 017C */ addiu  $sp, $sp, -0x20
/* 0180 */ sw     $ra, 0x1C($sp)
/* 0184 */ sw     $gp, 0x18($sp)
/* 0188 */ sw     $s0, 0x14($sp)
/* 018C */ sw     $a0, 0x20($sp)
/* 0190 */ lw     $t6, 0x20($sp)
/* 0194 */ lw     $t9, GOT_bitTableGet($gp)
/* 0198 */ lw     $s0, 0xB8($t6)
/* 019C */ jalr   $t9
/* 01A0 */ lh     $a0, 0x2($s0)
/* 01A4 */ lbu    $t7, 0x4($s0)
/* 01A8 */ lw     $gp, 0x18($sp)
/* 01AC */ sll    $t8, $v0, 16
/* 01B0 */ bnez   $t7, .L20C
/* 01B4 */ nop
/* 01B8 */ sra    $t9, $t8, 16
/* 01BC */ beqz   $t9, .L20C
/* 01C0 */ nop
/* 01C4 */ lw     $t9, GOT_bitTableGet($gp)
/* 01C8 */ addiu  $a0, $zero, 0x671
/* 01CC */ jalr   $t9
/* 01D0 */ nop
/* 01D4 */ beqz   $v0, .L20C
/* 01D8 */ lw     $gp, 0x18($sp)
/* 01DC */ lw     $t0, GOT_gDLL_animseq($gp)
/* 01E0 */ or     $a0, $zero, $zero
/* 01E4 */ lw     $a1, 0x20($sp)
/* 01E8 */ lw     $t0, 0x0($t0)
/* 01EC */ addiu  $a2, $zero, -0x1
/* 01F0 */ lw     $t1, 0x0($t0)
/* 01F4 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 01F8 */ jalr   $t9
/* 01FC */ nop
/* 0200 */ lw     $gp, 0x18($sp)
/* 0204 */ addiu  $t2, $zero, 0x1
/* 0208 */ sb     $t2, 0x4($s0)
.L20C:
/* 020C */ lw     $t3, GOT_data($gp)
/* 0210 */ lbu    $t3, %lo(data_4)($t3)
/* 0214 */ beql   $t3, $zero, .L2B0
/* 0218 */ lw     $ra, 0x1C($sp)
/* 021C */ lbu    $t4, 0x4($s0)
/* 0220 */ beql   $t4, $zero, .L2B0
/* 0224 */ lw     $ra, 0x1C($sp)
/* 0228 */ lw     $t9, GOT_bitTableGet($gp)
/* 022C */ addiu  $a0, $zero, 0x671
/* 0230 */ jalr   $t9
/* 0234 */ nop
/* 0238 */ beqz   $v0, .L2AC
/* 023C */ lw     $gp, 0x18($sp)
/* 0240 */ lw     $t9, GOT_bitTableSet($gp)
/* 0244 */ lh     $a0, 0x2($s0)
/* 0248 */ or     $a1, $zero, $zero
/* 024C */ jalr   $t9
/* 0250 */ nop
/* 0254 */ lw     $gp, 0x18($sp)
/* 0258 */ addiu  $a0, $zero, 0x1
/* 025C */ lw     $a1, 0x20($sp)
/* 0260 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 0264 */ addiu  $a2, $zero, -0x1
/* 0268 */ lw     $t5, 0x0($t5)
/* 026C */ lw     $t6, 0x0($t5)
/* 0270 */ lw     $t9, 0x48($t6)  # gDLL_animseq[17]
/* 0274 */ jalr   $t9
/* 0278 */ nop
/* 027C */ lw     $gp, 0x18($sp)
/* 0280 */ sb     $zero, 0x4($s0)
/* 0284 */ lw     $v1, GOT_data($gp)
/* 0288 */ addiu  $v1, $v1, %lo(data_0)
/* 028C */ lh     $t7, 0x0($v1)
/* 0290 */ addiu  $t8, $t7, -0x1
/* 0294 */ sh     $t8, 0x0($v1)
/* 0298 */ lh     $t0, 0x0($v1)
/* 029C */ bnel   $t0, $zero, .L2B0
/* 02A0 */ lw     $ra, 0x1C($sp)
/* 02A4 */ lw     $at, GOT_data($gp)
/* 02A8 */ sb     $zero, %lo(data_4)($at)
.L2AC:
/* 02AC */ lw     $ra, 0x1C($sp)
.L2B0:
/* 02B0 */ lw     $s0, 0x14($sp)
/* 02B4 */ addiu  $sp, $sp, 0x20
/* 02B8 */ jr     $ra
/* 02BC */ nop

# sequence callback; events set or clear its bit + 5 and count finished statues up to 4
glabel DFP_Statue1_seqCallback
/* 02C0 */ lui    $gp, 0x0
/* 02C4 */ ori    $gp, $gp, 0x0
/* 02C8 */ nop
/* 02CC */ addiu  $sp, $sp, -0x40
/* 02D0 */ sw     $s4, 0x24($sp)
/* 02D4 */ or     $s4, $a2, $zero
/* 02D8 */ sw     $ra, 0x3C($sp)
/* 02DC */ sw     $fp, 0x38($sp)
/* 02E0 */ sw     $gp, 0x34($sp)
/* 02E4 */ sw     $s7, 0x30($sp)
/* 02E8 */ sw     $s6, 0x2C($sp)
/* 02EC */ sw     $s5, 0x28($sp)
/* 02F0 */ sw     $s3, 0x20($sp)
/* 02F4 */ sw     $s2, 0x1C($sp)
/* 02F8 */ sw     $s1, 0x18($sp)
/* 02FC */ sw     $s0, 0x14($sp)
/* 0300 */ sw     $a1, 0x44($sp)
/* 0304 */ sw     $a3, 0x4C($sp)
/* 0308 */ lbu    $t7, 0x98($s4)
/* 030C */ lw     $s3, 0xB8($a0)
/* 0310 */ addiu  $t6, $zero, -0x1
/* 0314 */ sh     $t6, 0x7A($s4)
/* 0318 */ sb     $zero, 0x62($s4)
/* 031C */ blez   $t7, .L3D0
/* 0320 */ or     $s1, $zero, $zero
/* 0324 */ lw     $fp, GOT_data($gp)
/* 0328 */ lw     $s2, GOT_data($gp)
/* 032C */ or     $s0, $s4, $zero
/* 0330 */ addiu  $s7, $zero, 0x4
/* 0334 */ addiu  $s6, $zero, 0x2
/* 0338 */ addiu  $s5, $zero, 0x1
/* 033C */ addiu  $fp, $fp, %lo(data_4)
/* 0340 */ addiu  $s2, $s2, %lo(data_0)
/* 0344 */ lbu    $v0, 0x8E($s0)
.L348:
/* 0348 */ beq    $v0, $s5, .L360
/* 034C */ nop
/* 0350 */ beq    $v0, $s6, .L37C
/* 0354 */ nop
/* 0358 */ b      .L3B8
/* 035C */ sb     $zero, 0x8E($s0)
.L360:
/* 0360 */ lw     $t9, GOT_bitTableSet($gp)
/* 0364 */ lh     $a0, 0x2($s3)
/* 0368 */ addiu  $a1, $zero, 0x1
/* 036C */ jalr   $t9
/* 0370 */ addiu  $a0, $a0, 0x5
/* 0374 */ b      .L3B4
/* 0378 */ lw     $gp, 0x34($sp)
.L37C:
/* 037C */ lw     $t9, GOT_bitTableSet($gp)
/* 0380 */ lh     $a0, 0x2($s3)
/* 0384 */ or     $a1, $zero, $zero
/* 0388 */ jalr   $t9
/* 038C */ addiu  $a0, $a0, 0x5
/* 0390 */ lh     $t8, 0x0($s2)
/* 0394 */ lw     $gp, 0x34($sp)
/* 0398 */ addiu  $t1, $zero, 0x1
/* 039C */ addiu  $t9, $t8, 0x1
/* 03A0 */ sh     $t9, 0x0($s2)
/* 03A4 */ lh     $t0, 0x0($s2)
/* 03A8 */ bnel   $s7, $t0, .L3B8
/* 03AC */ sb     $zero, 0x8E($s0)
/* 03B0 */ sb     $t1, 0x0($fp)
.L3B4:
/* 03B4 */ sb     $zero, 0x8E($s0)
.L3B8:
/* 03B8 */ lbu    $t2, 0x98($s4)
/* 03BC */ addiu  $s1, $s1, 0x1
/* 03C0 */ addiu  $s0, $s0, 0x1
/* 03C4 */ slt    $at, $s1, $t2
/* 03C8 */ bnel   $at, $zero, .L348
/* 03CC */ lbu    $v0, 0x8E($s0)
.L3D0:
/* 03D0 */ or     $v0, $zero, $zero
/* 03D4 */ lw     $ra, 0x3C($sp)
/* 03D8 */ lw     $s0, 0x14($sp)
/* 03DC */ lw     $s1, 0x18($sp)
/* 03E0 */ lw     $s2, 0x1C($sp)
/* 03E4 */ lw     $s3, 0x20($sp)
/* 03E8 */ lw     $s4, 0x24($sp)
/* 03EC */ lw     $s5, 0x28($sp)
/* 03F0 */ lw     $s6, 0x2C($sp)
/* 03F4 */ lw     $s7, 0x30($sp)
/* 03F8 */ lw     $fp, 0x38($sp)
/* 03FC */ jr     $ra
/* 0400 */ addiu  $sp, $sp, 0x40
/* 0404 */ nop
/* 0408 */ nop
/* 040C */ nop

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
