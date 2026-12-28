# DLL 386 (id 0x80B1): CFWindSwitch (objects: CFWindSwitch, DR_Lever, DR_TrackLever)
# text 0x450, rodata 0x30, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CFWindSwitch_ctor
dll_dtor   CFWindSwitch_dtor
dll_export CFWindSwitch_setup  # 0
dll_export CFWindSwitch_control  # 1
dll_export CFWindSwitch_update  # 2
dll_export CFWindSwitch_print  # 3
dll_export CFWindSwitch_free  # 4
dll_export CFWindSwitch_getModelFlags  # 5
dll_export CFWindSwitch_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import gDLL_animseq, 0x14
got_import objGetHit, 0x18
got_import joyMaskButtons, 0x1C
got_import objDrawModel, 0x20
got_import bitTableSet, 0x24
dll_gp_relocs
    .word CFWindSwitch_setup
    .word CFWindSwitch_control
    .word CFWindSwitch_print
    .word CFWindSwitch_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel CFWindSwitch_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFWindSwitch_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFWindSwitch_setup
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
/* 0044 */ lw     $t9, 0xB8($a2)
/* 0048 */ sll    $t7, $t6, 8
/* 004C */ addiu  $t8, $t8, %lo(CFWindSwitch_seqCallback)
/* 0050 */ sh     $t7, 0x0($a2)
/* 0054 */ sw     $t8, 0xBC($a2)
/* 0058 */ sw     $t9, 0x24($sp)
/* 005C */ lw     $t9, GOT_bitTableGet($gp)
/* 0060 */ lh     $a0, 0x1E($a1)
/* 0064 */ sw     $a1, 0x2C($sp)
/* 0068 */ jalr   $t9
/* 006C */ nop
/* 0070 */ lw     $t0, 0x24($sp)
/* 0074 */ lw     $gp, 0x18($sp)
/* 0078 */ lw     $a1, 0x2C($sp)
/* 007C */ sb     $v0, 0x2($t0)
/* 0080 */ lw     $t9, GOT_bitTableGet($gp)
/* 0084 */ lh     $a0, 0x20($a1)
/* 0088 */ jalr   $t9
/* 008C */ nop
/* 0090 */ lw     $v1, 0x24($sp)
/* 0094 */ lw     $gp, 0x18($sp)
/* 0098 */ addiu  $t1, $zero, 0x2
/* 009C */ sb     $v0, 0x1($v1)
/* 00A0 */ sb     $t1, 0x0($v1)
/* 00A4 */ lw     $ra, 0x1C($sp)
/* 00A8 */ addiu  $sp, $sp, 0x28
/* 00AC */ jr     $ra
/* 00B0 */ nop

# export 1
glabel CFWindSwitch_control
/* 00B4 */ lui    $gp, 0x0
/* 00B8 */ ori    $gp, $gp, 0x0
/* 00BC */ nop
/* 00C0 */ addiu  $sp, $sp, -0x38
/* 00C4 */ sw     $s1, 0x1C($sp)
/* 00C8 */ or     $s1, $a0, $zero
/* 00CC */ sw     $ra, 0x24($sp)
/* 00D0 */ sw     $gp, 0x20($sp)
/* 00D4 */ sw     $s0, 0x18($sp)
/* 00D8 */ sw     $zero, 0x2C($sp)
/* 00DC */ lw     $s0, 0xB8($s1)
/* 00E0 */ lw     $v1, 0x4C($s1)
/* 00E4 */ lbu    $v0, 0x0($s0)
/* 00E8 */ andi   $t6, $v0, 0x1
/* 00EC */ beqz   $t6, .LFC
/* 00F0 */ andi   $t7, $v0, 0xFFFE
/* 00F4 */ b      .L2E4
/* 00F8 */ sb     $t7, 0x0($s0)
.LFC:
/* 00FC */ lw     $t9, GOT_bitTableGet($gp)
/* 0100 */ lh     $a0, 0x20($v1)
/* 0104 */ sw     $v1, 0x30($sp)
/* 0108 */ jalr   $t9
/* 010C */ nop
/* 0110 */ lbu    $v1, 0x1($s0)
/* 0114 */ lw     $gp, 0x20($sp)
/* 0118 */ beq    $v0, $v1, .L19C
/* 011C */ xori   $t8, $v1, 0x1
/* 0120 */ sb     $t8, 0x1($s0)
/* 0124 */ lw     $t9, 0x30($sp)
/* 0128 */ lh     $a0, 0x1E($t9)
/* 012C */ lw     $t9, GOT_bitTableGet($gp)
/* 0130 */ jalr   $t9
/* 0134 */ nop
/* 0138 */ beqz   $v0, .L168
/* 013C */ lw     $gp, 0x20($sp)
/* 0140 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 0144 */ lw     $t0, 0x30($sp)
/* 0148 */ or     $a0, $s1, $zero
/* 014C */ lw     $t1, 0x0($t1)
/* 0150 */ lh     $a1, 0x1A($t0)
/* 0154 */ lw     $t2, 0x0($t1)
/* 0158 */ lw     $t9, 0x54($t2)  # gDLL_animseq[20]
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ lw     $gp, 0x20($sp)
.L168:
/* 0168 */ lw     $t3, GOT_gDLL_animseq($gp)
/* 016C */ lbu    $a0, 0x1($s0)
/* 0170 */ or     $a1, $s1, $zero
/* 0174 */ lw     $t3, 0x0($t3)
/* 0178 */ addiu  $a2, $zero, 0x1
/* 017C */ lw     $t4, 0x0($t3)
/* 0180 */ lw     $t9, 0x48($t4)  # gDLL_animseq[17]
/* 0184 */ jalr   $t9
/* 0188 */ nop
/* 018C */ lbu    $t5, 0x0($s0)
/* 0190 */ lw     $gp, 0x20($sp)
/* 0194 */ ori    $t6, $t5, 0x1
/* 0198 */ sb     $t6, 0x0($s0)
.L19C:
/* 019C */ lbu    $t7, 0xAF($s1)
/* 01A0 */ or     $a0, $s1, $zero
/* 01A4 */ andi   $t0, $t7, 0xFFF7
/* 01A8 */ andi   $t1, $t0, 0x10
/* 01AC */ bnez   $t1, .L1D0
/* 01B0 */ sb     $t0, 0xAF($s1)
/* 01B4 */ lw     $t9, GOT_objGetHit($gp)
/* 01B8 */ or     $a1, $zero, $zero
/* 01BC */ or     $a2, $zero, $zero
/* 01C0 */ jalr   $t9
/* 01C4 */ or     $a3, $zero, $zero
/* 01C8 */ lw     $gp, 0x20($sp)
/* 01CC */ sw     $v0, 0x2C($sp)
.L1D0:
/* 01D0 */ lw     $v1, 0x2C($sp)
/* 01D4 */ addiu  $at, $zero, 0xF
/* 01D8 */ beql   $v1, $at, .L1F4
/* 01DC */ lbu    $t4, 0x1($s0)
/* 01E0 */ lbu    $t2, 0xAF($s1)
/* 01E4 */ andi   $t3, $t2, 0x1
/* 01E8 */ beql   $t3, $zero, .L27C
/* 01EC */ lbu    $t2, 0x0($s0)
/* 01F0 */ lbu    $t4, 0x1($s0)
.L1F4:
/* 01F4 */ xori   $t9, $t4, 0x1
/* 01F8 */ beqz   $v1, .L22C
/* 01FC */ sb     $t9, 0x1($s0)
/* 0200 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 0204 */ andi   $a0, $t9, 0xFF
/* 0208 */ or     $a1, $s1, $zero
/* 020C */ lw     $t5, 0x0($t5)
/* 0210 */ addiu  $a2, $zero, 0x1
/* 0214 */ lw     $t6, 0x0($t5)
/* 0218 */ lw     $t9, 0x48($t6)  # gDLL_animseq[17]
/* 021C */ jalr   $t9
/* 0220 */ nop
/* 0224 */ b      .L254
/* 0228 */ lw     $gp, 0x20($sp)
.L22C:
/* 022C */ lw     $t7, GOT_gDLL_animseq($gp)
/* 0230 */ lbu    $a0, 0x1($s0)
/* 0234 */ or     $a1, $s1, $zero
/* 0238 */ lw     $t7, 0x0($t7)
/* 023C */ addiu  $a2, $zero, -0x1
/* 0240 */ lw     $t8, 0x0($t7)
/* 0244 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 0248 */ jalr   $t9
/* 024C */ nop
/* 0250 */ lw     $gp, 0x20($sp)
.L254:
/* 0254 */ lbu    $t0, 0x0($s0)
/* 0258 */ or     $a0, $zero, $zero
/* 025C */ ori    $a1, $zero, 0x8000
/* 0260 */ ori    $t1, $t0, 0x1
/* 0264 */ sb     $t1, 0x0($s0)
/* 0268 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 026C */ jalr   $t9
/* 0270 */ nop
/* 0274 */ lw     $gp, 0x20($sp)
/* 0278 */ lbu    $t2, 0x0($s0)
.L27C:
/* 027C */ andi   $t3, $t2, 0x2
/* 0280 */ beql   $t3, $zero, .L2E8
/* 0284 */ lw     $ra, 0x24($sp)
/* 0288 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 028C */ lw     $t4, 0x30($sp)
/* 0290 */ or     $a0, $s1, $zero
/* 0294 */ lw     $t5, 0x0($t5)
/* 0298 */ lh     $a1, 0x1A($t4)
/* 029C */ lw     $t6, 0x0($t5)
/* 02A0 */ lw     $t9, 0x54($t6)  # gDLL_animseq[20]
/* 02A4 */ jalr   $t9
/* 02A8 */ nop
/* 02AC */ lw     $gp, 0x20($sp)
/* 02B0 */ lbu    $a0, 0x1($s0)
/* 02B4 */ or     $a1, $s1, $zero
/* 02B8 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 02BC */ addiu  $a2, $zero, 0x1
/* 02C0 */ lw     $t7, 0x0($t7)
/* 02C4 */ lw     $t8, 0x0($t7)
/* 02C8 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 02CC */ jalr   $t9
/* 02D0 */ nop
/* 02D4 */ lbu    $t0, 0x0($s0)
/* 02D8 */ lw     $gp, 0x20($sp)
/* 02DC */ andi   $t1, $t0, 0xFFFD
/* 02E0 */ sb     $t1, 0x0($s0)
.L2E4:
/* 02E4 */ lw     $ra, 0x24($sp)
.L2E8:
/* 02E8 */ lw     $s0, 0x18($sp)
/* 02EC */ lw     $s1, 0x1C($sp)
/* 02F0 */ jr     $ra
/* 02F4 */ addiu  $sp, $sp, 0x38

# export 2
glabel CFWindSwitch_update
/* 02F8 */ sw     $a0, 0x0($sp)
/* 02FC */ jr     $ra
/* 0300 */ nop

# export 3
glabel CFWindSwitch_print
/* 0304 */ lui    $gp, 0x0
/* 0308 */ ori    $gp, $gp, 0x0
/* 030C */ nop
/* 0310 */ addiu  $sp, $sp, -0x28
/* 0314 */ sw     $ra, 0x24($sp)
/* 0318 */ sw     $gp, 0x20($sp)
/* 031C */ lb     $t6, 0x3F($sp)
/* 0320 */ lw     $t7, 0x38($sp)
/* 0324 */ lui    $at, 0x3F80
/* 0328 */ beql   $t6, $zero, .L34C
/* 032C */ lw     $ra, 0x24($sp)
/* 0330 */ lw     $t9, GOT_objDrawModel($gp)
/* 0334 */ mtc1   $at, $f18
/* 0338 */ sw     $t7, 0x10($sp)
/* 033C */ jalr   $t9
/* 0340 */ swc1   $f18, 0x14($sp)
/* 0344 */ lw     $gp, 0x20($sp)
/* 0348 */ lw     $ra, 0x24($sp)
.L34C:
/* 034C */ addiu  $sp, $sp, 0x28
/* 0350 */ jr     $ra
/* 0354 */ nop

# export 4
glabel CFWindSwitch_free
/* 0358 */ sw     $a0, 0x0($sp)
/* 035C */ sw     $a1, 0x4($sp)
/* 0360 */ jr     $ra
/* 0364 */ nop

# export 5
glabel CFWindSwitch_getModelFlags
/* 0368 */ sw     $a0, 0x0($sp)
/* 036C */ or     $v0, $zero, $zero
/* 0370 */ jr     $ra
/* 0374 */ nop

# export 6
glabel CFWindSwitch_getStateSize
/* 0378 */ sw     $a0, 0x0($sp)
/* 037C */ sw     $a1, 0x4($sp)
/* 0380 */ addiu  $v0, $zero, 0x3
/* 0384 */ jr     $ra
/* 0388 */ nop

# command 1 turns the bit of the switch over
glabel CFWindSwitch_seqCallback
/* 038C */ lui    $gp, 0x0
/* 0390 */ ori    $gp, $gp, 0x0
/* 0394 */ nop
/* 0398 */ addiu  $sp, $sp, -0x28
/* 039C */ sw     $ra, 0x1C($sp)
/* 03A0 */ sw     $gp, 0x18($sp)
/* 03A4 */ sw     $a1, 0x2C($sp)
/* 03A8 */ sw     $a3, 0x34($sp)
/* 03AC */ lbu    $t6, 0x8D($a2)
/* 03B0 */ addiu  $at, $zero, 0x1
/* 03B4 */ lw     $v1, 0xB8($a0)
/* 03B8 */ bne    $t6, $at, .L430
/* 03BC */ lw     $v0, 0x4C($a0)
/* 03C0 */ lbu    $t7, 0x0($v1)
/* 03C4 */ andi   $t8, $t7, 0x1
/* 03C8 */ beql   $t8, $zero, .L434
/* 03CC */ or     $v0, $zero, $zero
/* 03D0 */ lw     $t9, GOT_bitTableGet($gp)
/* 03D4 */ lh     $a0, 0x1E($v0)
/* 03D8 */ sw     $v1, 0x24($sp)
/* 03DC */ jalr   $t9
/* 03E0 */ sw     $v0, 0x20($sp)
/* 03E4 */ lw     $gp, 0x18($sp)
/* 03E8 */ beqz   $v0, .L430
/* 03EC */ lw     $v1, 0x24($sp)
/* 03F0 */ lw     $t9, 0x20($sp)
/* 03F4 */ lh     $a0, 0x20($t9)
/* 03F8 */ lw     $t9, GOT_bitTableGet($gp)
/* 03FC */ sw     $v1, 0x24($sp)
/* 0400 */ jalr   $t9
/* 0404 */ nop
/* 0408 */ lw     $v1, 0x24($sp)
/* 040C */ lw     $gp, 0x18($sp)
/* 0410 */ xori   $t0, $v0, 0x1
/* 0414 */ sb     $t0, 0x1($v1)
/* 0418 */ lw     $t9, GOT_bitTableSet($gp)
/* 041C */ lw     $t1, 0x20($sp)
/* 0420 */ andi   $a1, $t0, 0xFF
/* 0424 */ jalr   $t9
/* 0428 */ lh     $a0, 0x20($t1)
/* 042C */ lw     $gp, 0x18($sp)
.L430:
/* 0430 */ or     $v0, $zero, $zero
.L434:
/* 0434 */ lw     $ra, 0x1C($sp)
/* 0438 */ addiu  $sp, $sp, 0x28
/* 043C */ jr     $ra
/* 0440 */ nop
/* 0444 */ nop
/* 0448 */ nop
/* 044C */ nop

dll_rodata
ro_0:
    .asciz " Setting Wait Bit %i "
    .balign 4
    .asciz " Setting Wait Bit %i "
    .balign 4
