# DLL 757 (id 0x8224): DR_CollapseTube (objects: DR_CollapseTube)
# text 0x470, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DR_CollapseTube_ctor
dll_dtor   DR_CollapseTube_dtor
dll_export DR_CollapseTube_setup  # 0
dll_export DR_CollapseTube_control  # 1
dll_export DR_CollapseTube_update  # 2
dll_export DR_CollapseTube_print  # 3
dll_export DR_CollapseTube_free  # 4
dll_export DR_CollapseTube_getModelFlags  # 5
dll_export DR_CollapseTube_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import gDLL_animseq, 0x14
got_import objSetAttack, 0x18
got_import bitTableSet, 0x1C
got_import objFindTexture, 0x20
got_import D_8008C950, 0x24
got_import mathRnd, 0x28
got_import objHitsOn, 0x2C
got_import camEnableShakeOffset, 0x30
got_import camSetShake, 0x34
dll_gp_relocs
    .word DR_CollapseTube_setup
    .word DR_CollapseTube_control
    .word DR_CollapseTube_animateTexture
    .word DR_CollapseTube_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel DR_CollapseTube_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DR_CollapseTube_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DR_CollapseTube_setup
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
/* 0040 */ lw     $v1, 0xB8($a2)
/* 0044 */ sll    $t7, $t6, 8
/* 0048 */ sh     $t7, 0x0($a2)
/* 004C */ lw     $t9, GOT_bitTableGet($gp)
/* 0050 */ lh     $a0, 0x1E($a1)
/* 0054 */ sw     $a2, 0x28($sp)
/* 0058 */ sw     $a1, 0x2C($sp)
/* 005C */ jalr   $t9
/* 0060 */ sw     $v1, 0x24($sp)
/* 0064 */ lw     $gp, 0x18($sp)
/* 0068 */ lw     $v1, 0x24($sp)
/* 006C */ lw     $a1, 0x2C($sp)
/* 0070 */ beqz   $v0, .L8C
/* 0074 */ lw     $a2, 0x28($sp)
/* 0078 */ addiu  $t8, $zero, 0x1
/* 007C */ sb     $t8, 0x0($v1)
/* 0080 */ lh     $t9, 0x1A($a1)
/* 0084 */ b      .L90
/* 0088 */ sw     $t9, 0x4($v1)
.L8C:
/* 008C */ sb     $zero, 0x0($v1)
.L90:
/* 0090 */ lhu    $t0, 0xB0($a2)
/* 0094 */ lw     $t2, GOT_text($gp)
/* 0098 */ ori    $t1, $t0, 0x6000
/* 009C */ addiu  $t2, $t2, %lo(DR_CollapseTube_seqCallback)
/* 00A0 */ sh     $t1, 0xB0($a2)
/* 00A4 */ sw     $t2, 0xBC($a2)
/* 00A8 */ lw     $ra, 0x1C($sp)
/* 00AC */ jr     $ra
/* 00B0 */ addiu  $sp, $sp, 0x28

# export 1
glabel DR_CollapseTube_control
/* 00B4 */ lui    $gp, 0x0
/* 00B8 */ ori    $gp, $gp, 0x0
/* 00BC */ nop
/* 00C0 */ addiu  $sp, $sp, -0x30
/* 00C4 */ sw     $s0, 0x18($sp)
/* 00C8 */ or     $s0, $a0, $zero
/* 00CC */ sw     $ra, 0x24($sp)
/* 00D0 */ sw     $gp, 0x20($sp)
/* 00D4 */ sw     $s1, 0x1C($sp)
/* 00D8 */ lw     $t6, 0x4C($s0)
/* 00DC */ lw     $s1, 0xB8($s0)
/* 00E0 */ addiu  $at, $zero, 0x1
/* 00E4 */ sw     $t6, 0x28($sp)
/* 00E8 */ lbu    $v0, 0x0($s1)
/* 00EC */ beqz   $v0, .L10C
/* 00F0 */ nop
/* 00F4 */ beq    $v0, $at, .L150
/* 00F8 */ addiu  $at, $zero, 0x2
/* 00FC */ beq    $v0, $at, .L1AC
/* 0100 */ or     $a0, $s0, $zero
/* 0104 */ b      .L214
/* 0108 */ lw     $ra, 0x24($sp)
.L10C:
/* 010C */ lw     $t9, GOT_text($gp)
/* 0110 */ or     $a0, $s0, $zero
/* 0114 */ addiu  $a1, $zero, 0x1
/* 0118 */ addiu  $t9, $t9, %lo(DR_CollapseTube_animateTexture)
/* 011C */ jalr   $t9
/* 0120 */ or     $a2, $zero, $zero
/* 0124 */ lw     $gp, 0x20($sp)
/* 0128 */ lw     $t7, 0x28($sp)
/* 012C */ lw     $t9, GOT_bitTableGet($gp)
/* 0130 */ lh     $a0, 0x20($t7)
/* 0134 */ jalr   $t9
/* 0138 */ nop
/* 013C */ beqz   $v0, .L210
/* 0140 */ lw     $gp, 0x20($sp)
/* 0144 */ addiu  $t8, $zero, 0x2
/* 0148 */ b      .L210
/* 014C */ sb     $t8, 0x0($s1)
.L150:
/* 0150 */ lw     $a1, 0x4($s1)
/* 0154 */ beql   $a1, $zero, .L214
/* 0158 */ lw     $ra, 0x24($sp)
/* 015C */ lw     $t9, GOT_gDLL_animseq($gp)
/* 0160 */ or     $a0, $s0, $zero
/* 0164 */ lw     $t9, 0x0($t9)
/* 0168 */ lw     $t0, 0x0($t9)
/* 016C */ lw     $t9, 0x54($t0)  # gDLL_animseq[20]
/* 0170 */ jalr   $t9
/* 0174 */ nop
/* 0178 */ lw     $gp, 0x20($sp)
/* 017C */ or     $a0, $zero, $zero
/* 0180 */ or     $a1, $s0, $zero
/* 0184 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 0188 */ addiu  $a2, $zero, -0x1
/* 018C */ lw     $t1, 0x0($t1)
/* 0190 */ lw     $t2, 0x0($t1)
/* 0194 */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 0198 */ jalr   $t9
/* 019C */ nop
/* 01A0 */ lw     $gp, 0x20($sp)
/* 01A4 */ b      .L210
/* 01A8 */ sw     $zero, 0x4($s1)
.L1AC:
/* 01AC */ lw     $t9, GOT_objSetAttack($gp)
/* 01B0 */ addiu  $a1, $zero, 0xB
/* 01B4 */ addiu  $a2, $zero, 0x3
/* 01B8 */ jalr   $t9
/* 01BC */ or     $a3, $zero, $zero
/* 01C0 */ lw     $gp, 0x20($sp)
/* 01C4 */ or     $a0, $zero, $zero
/* 01C8 */ or     $a1, $s0, $zero
/* 01CC */ lw     $t3, GOT_gDLL_animseq($gp)
/* 01D0 */ addiu  $a2, $zero, -0x1
/* 01D4 */ lw     $t3, 0x0($t3)
/* 01D8 */ lw     $t4, 0x0($t3)
/* 01DC */ lw     $t9, 0x48($t4)  # gDLL_animseq[17]
/* 01E0 */ jalr   $t9
/* 01E4 */ nop
/* 01E8 */ lw     $gp, 0x20($sp)
/* 01EC */ lw     $t5, 0x28($sp)
/* 01F0 */ addiu  $a1, $zero, 0x1
/* 01F4 */ lw     $t9, GOT_bitTableSet($gp)
/* 01F8 */ lh     $a0, 0x1E($t5)
/* 01FC */ jalr   $t9
/* 0200 */ nop
/* 0204 */ lw     $gp, 0x20($sp)
/* 0208 */ addiu  $t6, $zero, 0x1
/* 020C */ sb     $t6, 0x0($s1)
.L210:
/* 0210 */ lw     $ra, 0x24($sp)
.L214:
/* 0214 */ lw     $s0, 0x18($sp)
/* 0218 */ lw     $s1, 0x1C($sp)
/* 021C */ jr     $ra
/* 0220 */ addiu  $sp, $sp, 0x30

# export 2
glabel DR_CollapseTube_update
/* 0224 */ sw     $a0, 0x0($sp)
/* 0228 */ jr     $ra
/* 022C */ nop

# export 3
glabel DR_CollapseTube_print
/* 0230 */ sw     $a0, 0x0($sp)
/* 0234 */ sw     $a1, 0x4($sp)
/* 0238 */ sw     $a2, 0x8($sp)
/* 023C */ sw     $a3, 0xC($sp)
/* 0240 */ jr     $ra
/* 0244 */ nop

# export 4
glabel DR_CollapseTube_free
/* 0248 */ sw     $a0, 0x0($sp)
/* 024C */ sw     $a1, 0x4($sp)
/* 0250 */ jr     $ra
/* 0254 */ nop

# export 5
glabel DR_CollapseTube_getModelFlags
/* 0258 */ sw     $a0, 0x0($sp)
/* 025C */ or     $v0, $zero, $zero
/* 0260 */ jr     $ra
/* 0264 */ nop

# export 6
glabel DR_CollapseTube_getStateSize
/* 0268 */ sw     $a0, 0x0($sp)
/* 026C */ sw     $a1, 0x4($sp)
/* 0270 */ addiu  $v0, $zero, 0x8
/* 0274 */ jr     $ra
/* 0278 */ nop

# moves the texture on, or lets it flicker at random
glabel DR_CollapseTube_animateTexture
/* 027C */ lui    $gp, 0x0
/* 0280 */ ori    $gp, $gp, 0x0
/* 0284 */ nop
/* 0288 */ addiu  $sp, $sp, -0x28
/* 028C */ sw     $ra, 0x1C($sp)
/* 0290 */ sw     $gp, 0x18($sp)
/* 0294 */ sw     $a2, 0x30($sp)
/* 0298 */ or     $a3, $a1, $zero
/* 029C */ lw     $t9, GOT_objFindTexture($gp)
/* 02A0 */ addiu  $a1, $a3, -0x1
/* 02A4 */ or     $a2, $zero, $zero
/* 02A8 */ jalr   $t9
/* 02AC */ nop
/* 02B0 */ lw     $gp, 0x18($sp)
/* 02B4 */ beqz   $v0, .L32C
/* 02B8 */ or     $a2, $v0, $zero
/* 02BC */ lw     $t6, 0x30($sp)
/* 02C0 */ bnez   $t6, .L2F0
/* 02C4 */ nop
/* 02C8 */ lw     $t8, GOT_D_8008C950($gp)
/* 02CC */ lw     $t7, 0x0($v0)
/* 02D0 */ lbu    $t8, 0x0($t8)
/* 02D4 */ sll    $t9, $t8, 4
/* 02D8 */ addu   $v1, $t7, $t9
/* 02DC */ slti   $at, $v1, 0x601
/* 02E0 */ bnel   $at, $zero, .L32C
/* 02E4 */ sw     $v1, 0x0($a2)
/* 02E8 */ b      .L328
/* 02EC */ addiu  $v1, $v1, -0x600
.L2F0:
/* 02F0 */ lw     $t9, GOT_mathRnd($gp)
/* 02F4 */ or     $a0, $zero, $zero
/* 02F8 */ addiu  $a1, $zero, 0x2
/* 02FC */ jalr   $t9
/* 0300 */ sw     $a2, 0x24($sp)
/* 0304 */ lw     $gp, 0x18($sp)
/* 0308 */ beqz   $v0, .L320
/* 030C */ lw     $a2, 0x24($sp)
/* 0310 */ addiu  $t0, $zero, 0x100
/* 0314 */ sw     $t0, 0x0($a2)
/* 0318 */ b      .L328
/* 031C */ lw     $v1, 0x20($sp)
.L320:
/* 0320 */ sw     $zero, 0x0($a2)
/* 0324 */ lw     $v1, 0x20($sp)
.L328:
/* 0328 */ sw     $v1, 0x0($a2)
.L32C:
/* 032C */ lw     $ra, 0x1C($sp)
/* 0330 */ addiu  $sp, $sp, 0x28
/* 0334 */ jr     $ra
/* 0338 */ nop

# sequence callback: attack on, command 1 shakes the camera
glabel DR_CollapseTube_seqCallback
/* 033C */ lui    $gp, 0x0
/* 0340 */ ori    $gp, $gp, 0x0
/* 0344 */ nop
/* 0348 */ addiu  $sp, $sp, -0x38
/* 034C */ sw     $s4, 0x2C($sp)
/* 0350 */ sw     $s3, 0x28($sp)
/* 0354 */ or     $s3, $a2, $zero
/* 0358 */ or     $s4, $a0, $zero
/* 035C */ sw     $ra, 0x34($sp)
/* 0360 */ sw     $gp, 0x30($sp)
/* 0364 */ sw     $s2, 0x24($sp)
/* 0368 */ sw     $s1, 0x20($sp)
/* 036C */ sw     $s0, 0x1C($sp)
/* 0370 */ sdc1   $f20, 0x10($sp)
/* 0374 */ sw     $a1, 0x3C($sp)
/* 0378 */ lw     $t9, GOT_objHitsOn($gp)
/* 037C */ or     $a0, $s4, $zero
/* 0380 */ jalr   $t9
/* 0384 */ nop
/* 0388 */ lw     $gp, 0x30($sp)
/* 038C */ or     $a0, $s4, $zero
/* 0390 */ addiu  $a1, $zero, 0xB
/* 0394 */ lw     $t9, GOT_objSetAttack($gp)
/* 0398 */ addiu  $a2, $zero, 0x3
/* 039C */ or     $a3, $zero, $zero
/* 03A0 */ jalr   $t9
/* 03A4 */ nop
/* 03A8 */ lw     $t6, 0x54($s4)
/* 03AC */ lw     $gp, 0x30($sp)
/* 03B0 */ addiu  $v1, $zero, 0xF0
/* 03B4 */ sw     $v1, 0x40($t6)
/* 03B8 */ lw     $t7, 0x54($s4)
/* 03BC */ or     $s0, $zero, $zero
/* 03C0 */ or     $s1, $s3, $zero
/* 03C4 */ sw     $v1, 0x44($t7)
/* 03C8 */ lbu    $v0, 0x98($s3)
/* 03CC */ lui    $at, 0x4040
/* 03D0 */ blez   $v0, .L424
/* 03D4 */ nop
/* 03D8 */ mtc1   $at, $f20
/* 03DC */ addiu  $s2, $zero, 0x1
.L3E0:
/* 03E0 */ lbu    $t8, 0x8E($s1)
/* 03E4 */ bnel   $s2, $t8, .L418
/* 03E8 */ addiu  $s0, $s0, 0x1
/* 03EC */ lw     $t9, GOT_camEnableShakeOffset($gp)
/* 03F0 */ jalr   $t9
/* 03F4 */ nop
/* 03F8 */ lw     $gp, 0x30($sp)
/* 03FC */ mov.s  $f12, $f20
/* 0400 */ lw     $t9, GOT_camSetShake($gp)
/* 0404 */ jalr   $t9
/* 0408 */ nop
/* 040C */ lw     $gp, 0x30($sp)
/* 0410 */ lbu    $v0, 0x98($s3)
/* 0414 */ addiu  $s0, $s0, 0x1
.L418:
/* 0418 */ slt    $at, $s0, $v0
/* 041C */ bnez   $at, .L3E0
/* 0420 */ addiu  $s1, $s1, 0x1
.L424:
/* 0424 */ lw     $t9, GOT_text($gp)
/* 0428 */ or     $a0, $s4, $zero
/* 042C */ addiu  $a1, $zero, 0x1
/* 0430 */ addiu  $t9, $t9, %lo(DR_CollapseTube_animateTexture)
/* 0434 */ jalr   $t9
/* 0438 */ addiu  $a2, $zero, 0x1
/* 043C */ lw     $gp, 0x30($sp)
/* 0440 */ or     $v0, $zero, $zero
/* 0444 */ lw     $ra, 0x34($sp)
/* 0448 */ ldc1   $f20, 0x10($sp)
/* 044C */ lw     $s0, 0x1C($sp)
/* 0450 */ lw     $s1, 0x20($sp)
/* 0454 */ lw     $s2, 0x24($sp)
/* 0458 */ lw     $s3, 0x28($sp)
/* 045C */ lw     $s4, 0x2C($sp)
/* 0460 */ jr     $ra
/* 0464 */ addiu  $sp, $sp, 0x38
/* 0468 */ nop
/* 046C */ nop

dll_rodata
ro_0:
    .asciz " FIRING SEQUENCE MY MAN "
    .balign 4
    .word 0x00000000
