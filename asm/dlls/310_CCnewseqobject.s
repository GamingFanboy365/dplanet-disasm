# DLL 310 (id 0x8065): CCnewseqobject (objects: CCnewseqobject, CCperchSwitch, NWseqobject)
# text 0x490, rodata 0x220, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CCnewseqobject_ctor
dll_dtor   CCnewseqobject_dtor
dll_export CCnewseqobject_setup  # 0
dll_export CCnewseqobject_control  # 1
dll_export CCnewseqobject_update  # 2
dll_export CCnewseqobject_print  # 3
dll_export CCnewseqobject_free  # 4
dll_export CCnewseqobject_getModelFlags  # 5
dll_export CCnewseqobject_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objAddObjectType, 0x14
got_import bitTableSet, 0x18
got_import gDLL_animseq, 0x1C
got_import objFreeObjectType, 0x20
dll_gp_relocs
    .word CCnewseqobject_setup
    .word CCnewseqobject_control
    .word CCnewseqobject_free
    .word CCnewseqobject_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel CCnewseqobject_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CCnewseqobject_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CCnewseqobject_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ lbu    $t6, 0x1C($a1)
/* 0040 */ lw     $t8, GOT_text($gp)
/* 0044 */ lw     $v1, 0xB8($a2)
/* 0048 */ sll    $t7, $t6, 8
/* 004C */ addiu  $t8, $t8, %lo(CCnewseqobject_seqCallback)
/* 0050 */ sh     $t7, 0x0($a2)
/* 0054 */ sw     $t8, 0xBC($a2)
/* 0058 */ lh     $t9, 0x20($a1)
/* 005C */ bltz   $t9, .LA4
/* 0060 */ nop
/* 0064 */ lh     $a0, 0x18($a1)
/* 0068 */ addiu  $at, $zero, -0x1
/* 006C */ beq    $a0, $at, .LA4
/* 0070 */ nop
/* 0074 */ lw     $t9, GOT_bitTableGet($gp)
/* 0078 */ sw     $v1, 0x24($sp)
/* 007C */ sw     $a2, 0x28($sp)
/* 0080 */ jalr   $t9
/* 0084 */ nop
/* 0088 */ lw     $gp, 0x18($sp)
/* 008C */ lw     $v1, 0x24($sp)
/* 0090 */ beqz   $v0, .LA4
/* 0094 */ lw     $a2, 0x28($sp)
/* 0098 */ lbu    $t0, 0x0($v1)
/* 009C */ ori    $t1, $t0, 0x1
/* 00A0 */ sb     $t1, 0x0($v1)
.LA4:
/* 00A4 */ lw     $t9, GOT_objAddObjectType($gp)
/* 00A8 */ or     $a0, $a2, $zero
/* 00AC */ addiu  $a1, $zero, 0x11
/* 00B0 */ jalr   $t9
/* 00B4 */ sw     $a2, 0x28($sp)
/* 00B8 */ lw     $a2, 0x28($sp)
/* 00BC */ lw     $gp, 0x18($sp)
/* 00C0 */ lhu    $t2, 0xB0($a2)
/* 00C4 */ ori    $t3, $t2, 0x6000
/* 00C8 */ sh     $t3, 0xB0($a2)
/* 00CC */ lw     $ra, 0x1C($sp)
/* 00D0 */ jr     $ra
/* 00D4 */ addiu  $sp, $sp, 0x28

# export 1
glabel CCnewseqobject_control
/* 00D8 */ lui    $gp, 0x0
/* 00DC */ ori    $gp, $gp, 0x0
/* 00E0 */ nop
/* 00E4 */ addiu  $sp, $sp, -0x28
/* 00E8 */ sw     $ra, 0x1C($sp)
/* 00EC */ sw     $gp, 0x18($sp)
/* 00F0 */ sw     $s0, 0x14($sp)
/* 00F4 */ sw     $a0, 0x28($sp)
/* 00F8 */ lw     $t6, 0x28($sp)
/* 00FC */ lw     $t7, 0xB8($t6)
/* 0100 */ sw     $t7, 0x24($sp)
/* 0104 */ lbu    $v0, 0x0($t7)
/* 0108 */ lw     $s0, 0x4C($t6)
/* 010C */ andi   $t8, $v0, 0x1
/* 0110 */ beql   $t8, $zero, .L1CC
/* 0114 */ andi   $t8, $v0, 0x2
/* 0118 */ lbu    $v0, 0x1D($s0)
/* 011C */ andi   $t9, $v0, 0x1
/* 0120 */ beql   $t9, $zero, .L148
/* 0124 */ andi   $t0, $v0, 0x8
/* 0128 */ lw     $t9, GOT_bitTableSet($gp)
/* 012C */ lh     $a0, 0x1A($s0)
/* 0130 */ or     $a1, $zero, $zero
/* 0134 */ jalr   $t9
/* 0138 */ nop
/* 013C */ lw     $gp, 0x18($sp)
/* 0140 */ lbu    $v0, 0x1D($s0)
/* 0144 */ andi   $t0, $v0, 0x8
.L148:
/* 0148 */ beqz   $t0, .L168
/* 014C */ nop
/* 0150 */ lw     $t9, GOT_bitTableSet($gp)
/* 0154 */ lh     $a0, 0x18($s0)
/* 0158 */ addiu  $a1, $zero, 0x1
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ lw     $gp, 0x18($sp)
.L168:
/* 0168 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 016C */ lw     $a0, 0x28($sp)
/* 0170 */ lh     $a1, 0x20($s0)
/* 0174 */ lw     $t1, 0x0($t1)
/* 0178 */ lw     $t2, 0x0($t1)
/* 017C */ lw     $t9, 0x54($t2)  # gDLL_animseq[20]
/* 0180 */ jalr   $t9
/* 0184 */ nop
/* 0188 */ lw     $gp, 0x18($sp)
/* 018C */ lb     $a0, 0x1E($s0)
/* 0190 */ lw     $a1, 0x28($sp)
/* 0194 */ lw     $t3, GOT_gDLL_animseq($gp)
/* 0198 */ lhu    $a2, 0x22($s0)
/* 019C */ lw     $t3, 0x0($t3)
/* 01A0 */ lw     $t4, 0x0($t3)
/* 01A4 */ lw     $t9, 0x48($t4)  # gDLL_animseq[17]
/* 01A8 */ jalr   $t9
/* 01AC */ nop
/* 01B0 */ lw     $t5, 0x24($sp)
/* 01B4 */ lw     $gp, 0x18($sp)
/* 01B8 */ lbu    $t6, 0x0($t5)
/* 01BC */ andi   $t7, $t6, 0xFFFE
/* 01C0 */ b      .L2F8
/* 01C4 */ sb     $t7, 0x0($t5)
/* 01C8 */ andi   $t8, $v0, 0x2
.L1CC:
/* 01CC */ beql   $t8, $zero, .L23C
/* 01D0 */ lh     $a0, 0x1A($s0)
/* 01D4 */ lbu    $v0, 0x1D($s0)
/* 01D8 */ andi   $t0, $v0, 0x2
/* 01DC */ beql   $t0, $zero, .L204
/* 01E0 */ andi   $t1, $v0, 0x10
/* 01E4 */ lw     $t9, GOT_bitTableSet($gp)
/* 01E8 */ lh     $a0, 0x1A($s0)
/* 01EC */ or     $a1, $zero, $zero
/* 01F0 */ jalr   $t9
/* 01F4 */ nop
/* 01F8 */ lw     $gp, 0x18($sp)
/* 01FC */ lbu    $v0, 0x1D($s0)
/* 0200 */ andi   $t1, $v0, 0x10
.L204:
/* 0204 */ beql   $t1, $zero, .L228
/* 0208 */ lw     $t2, 0x24($sp)
/* 020C */ lw     $t9, GOT_bitTableSet($gp)
/* 0210 */ lh     $a0, 0x18($s0)
/* 0214 */ addiu  $a1, $zero, 0x1
/* 0218 */ jalr   $t9
/* 021C */ nop
/* 0220 */ lw     $gp, 0x18($sp)
/* 0224 */ lw     $t2, 0x24($sp)
.L228:
/* 0228 */ lbu    $t3, 0x0($t2)
/* 022C */ andi   $t4, $t3, 0xFFFD
/* 0230 */ b      .L2F8
/* 0234 */ sb     $t4, 0x0($t2)
/* 0238 */ lh     $a0, 0x1A($s0)
.L23C:
/* 023C */ addiu  $at, $zero, -0x1
/* 0240 */ beql   $a0, $at, .L260
/* 0244 */ lh     $a0, 0x18($s0)
/* 0248 */ lw     $t9, GOT_bitTableGet($gp)
/* 024C */ jalr   $t9
/* 0250 */ nop
/* 0254 */ beqz   $v0, .L2F8
/* 0258 */ lw     $gp, 0x18($sp)
/* 025C */ lh     $a0, 0x18($s0)
.L260:
/* 0260 */ addiu  $at, $zero, -0x1
/* 0264 */ beql   $a0, $at, .L284
/* 0268 */ lbu    $v0, 0x1D($s0)
/* 026C */ lw     $t9, GOT_bitTableGet($gp)
/* 0270 */ jalr   $t9
/* 0274 */ nop
/* 0278 */ bnez   $v0, .L2F8
/* 027C */ lw     $gp, 0x18($sp)
/* 0280 */ lbu    $v0, 0x1D($s0)
.L284:
/* 0284 */ andi   $t9, $v0, 0x4
/* 0288 */ beql   $t9, $zero, .L2B0
/* 028C */ andi   $t6, $v0, 0x20
/* 0290 */ lw     $t9, GOT_bitTableSet($gp)
/* 0294 */ lh     $a0, 0x1A($s0)
/* 0298 */ or     $a1, $zero, $zero
/* 029C */ jalr   $t9
/* 02A0 */ nop
/* 02A4 */ lw     $gp, 0x18($sp)
/* 02A8 */ lbu    $v0, 0x1D($s0)
/* 02AC */ andi   $t6, $v0, 0x20
.L2B0:
/* 02B0 */ beqz   $t6, .L2D0
/* 02B4 */ nop
/* 02B8 */ lw     $t9, GOT_bitTableSet($gp)
/* 02BC */ lh     $a0, 0x18($s0)
/* 02C0 */ addiu  $a1, $zero, 0x1
/* 02C4 */ jalr   $t9
/* 02C8 */ nop
/* 02CC */ lw     $gp, 0x18($sp)
.L2D0:
/* 02D0 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 02D4 */ lb     $a0, 0x1E($s0)
/* 02D8 */ lw     $a1, 0x28($sp)
/* 02DC */ lw     $t7, 0x0($t7)
/* 02E0 */ addiu  $a2, $zero, -0x1
/* 02E4 */ lw     $t5, 0x0($t7)
/* 02E8 */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 02EC */ jalr   $t9
/* 02F0 */ nop
/* 02F4 */ lw     $gp, 0x18($sp)
.L2F8:
/* 02F8 */ lw     $ra, 0x1C($sp)
/* 02FC */ lw     $s0, 0x14($sp)
/* 0300 */ addiu  $sp, $sp, 0x28
/* 0304 */ jr     $ra
/* 0308 */ nop

# export 2
glabel CCnewseqobject_update
/* 030C */ sw     $a0, 0x0($sp)
/* 0310 */ jr     $ra
/* 0314 */ nop

# export 3
glabel CCnewseqobject_print
/* 0318 */ sw     $a0, 0x0($sp)
/* 031C */ sw     $a1, 0x4($sp)
/* 0320 */ sw     $a2, 0x8($sp)
/* 0324 */ sw     $a3, 0xC($sp)
/* 0328 */ jr     $ra
/* 032C */ nop

# export 4
glabel CCnewseqobject_free
/* 0330 */ lui    $gp, 0x0
/* 0334 */ ori    $gp, $gp, 0x0
/* 0338 */ nop
/* 033C */ addiu  $sp, $sp, -0x20
/* 0340 */ sw     $ra, 0x1C($sp)
/* 0344 */ sw     $gp, 0x18($sp)
/* 0348 */ sw     $a1, 0x24($sp)
/* 034C */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0350 */ addiu  $a1, $zero, 0x11
/* 0354 */ jalr   $t9
/* 0358 */ nop
/* 035C */ lw     $gp, 0x18($sp)
/* 0360 */ lw     $ra, 0x1C($sp)
/* 0364 */ addiu  $sp, $sp, 0x20
/* 0368 */ jr     $ra
/* 036C */ nop

# export 5
glabel CCnewseqobject_getModelFlags
/* 0370 */ sw     $a0, 0x0($sp)
/* 0374 */ or     $v0, $zero, $zero
/* 0378 */ jr     $ra
/* 037C */ nop

# export 6
glabel CCnewseqobject_getStateSize
/* 0380 */ sw     $a0, 0x0($sp)
/* 0384 */ sw     $a1, 0x4($sp)
/* 0388 */ addiu  $v0, $zero, 0x1
/* 038C */ jr     $ra
/* 0390 */ nop

# event 0 clears a bit, event 1 sets one; marks the sequence as played
glabel CCnewseqobject_seqCallback
/* 0394 */ lui    $gp, 0x0
/* 0398 */ ori    $gp, $gp, 0x0
/* 039C */ nop
/* 03A0 */ addiu  $sp, $sp, -0x38
/* 03A4 */ sw     $s1, 0x1C($sp)
/* 03A8 */ or     $s1, $a2, $zero
/* 03AC */ sw     $ra, 0x2C($sp)
/* 03B0 */ sw     $gp, 0x28($sp)
/* 03B4 */ sw     $s3, 0x24($sp)
/* 03B8 */ sw     $s2, 0x20($sp)
/* 03BC */ sw     $s0, 0x18($sp)
/* 03C0 */ sw     $a1, 0x3C($sp)
/* 03C4 */ sw     $a3, 0x44($sp)
/* 03C8 */ lw     $t6, 0xB8($a0)
/* 03CC */ lw     $s2, 0x4C($a0)
/* 03D0 */ or     $s0, $s1, $zero
/* 03D4 */ sw     $t6, 0x30($sp)
/* 03D8 */ lbu    $v1, 0x98($s1)
/* 03DC */ addiu  $s3, $zero, 0x1
/* 03E0 */ blezl  $v1, .L45C
/* 03E4 */ lw     $t7, 0x30($sp)
/* 03E8 */ lbu    $v0, 0x8E($s0)
.L3EC:
/* 03EC */ beqz   $v0, .L404
/* 03F0 */ nop
/* 03F4 */ beq    $v0, $s3, .L428
/* 03F8 */ nop
/* 03FC */ b      .L448
/* 0400 */ addu   $v0, $v1, $s1
.L404:
/* 0404 */ lw     $t9, GOT_bitTableSet($gp)
/* 0408 */ lh     $a0, 0x1A($s2)
/* 040C */ or     $a1, $zero, $zero
/* 0410 */ jalr   $t9
/* 0414 */ nop
/* 0418 */ lbu    $v1, 0x98($s1)
/* 041C */ lw     $gp, 0x28($sp)
/* 0420 */ b      .L448
/* 0424 */ addu   $v0, $v1, $s1
.L428:
/* 0428 */ lw     $t9, GOT_bitTableSet($gp)
/* 042C */ lh     $a0, 0x18($s2)
/* 0430 */ addiu  $a1, $zero, 0x1
/* 0434 */ jalr   $t9
/* 0438 */ nop
/* 043C */ lbu    $v1, 0x98($s1)
/* 0440 */ lw     $gp, 0x28($sp)
/* 0444 */ addu   $v0, $v1, $s1
.L448:
/* 0448 */ addiu  $s0, $s0, 0x1
/* 044C */ sltu   $at, $s0, $v0
/* 0450 */ bnel   $at, $zero, .L3EC
/* 0454 */ lbu    $v0, 0x8E($s0)
/* 0458 */ lw     $t7, 0x30($sp)
.L45C:
/* 045C */ or     $v0, $zero, $zero
/* 0460 */ lbu    $t8, 0x0($t7)
/* 0464 */ ori    $t9, $t8, 0x2
/* 0468 */ sb     $t9, 0x0($t7)
/* 046C */ lw     $ra, 0x2C($sp)
/* 0470 */ lw     $s0, 0x18($sp)
/* 0474 */ lw     $s1, 0x1C($sp)
/* 0478 */ lw     $s2, 0x20($sp)
/* 047C */ lw     $s3, 0x24($sp)
/* 0480 */ jr     $ra
/* 0484 */ addiu  $sp, $sp, 0x38
/* 0488 */ nop
/* 048C */ nop

dll_rodata
ro_0:
    .asciz "newseqobj %d: Need Bit %d, Used Bit %d\n"
    .balign 4
    .asciz "newseqobj %d: need bit clear before preempting sequence\n"
    .balign 4
    .asciz "newseqobj %d: used bit set before preempting sequence\n"
    .balign 4
    .asciz "newseqobj %d: about to prempt the sequence - objs %d\n"
    .balign 4
    .asciz "newseqobj %d: need bit clear after sequence\n"
    .balign 4
    .asciz "newseqobj %d: used bit set after sequence\n"
    .balign 4
    .asciz "newseqobj %d: need bit clear before sequence\n"
    .balign 4
    .asciz "newseqobj %d: used bit set before sequence\n"
    .balign 4
    .asciz "newseqobj %d: about to start the sequence\n"
    .balign 4
    .asciz "newseqobj %d: need bit clear during sequence\n"
    .balign 4
    .asciz "newseqobj %d: used bit set during sequence\n"
    .balign 4
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
