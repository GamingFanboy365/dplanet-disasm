# DLL 754 (id 0x8221): DR_SupPortal (objects: DR_SupPortal)
# text 0x500, rodata 0x50, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DR_SupPortal_ctor
dll_dtor   DR_SupPortal_dtor
dll_export DR_SupPortal_setup  # 0
dll_export DR_SupPortal_control  # 1
dll_export DR_SupPortal_update  # 2
dll_export DR_SupPortal_print  # 3
dll_export DR_SupPortal_free  # 4
dll_export DR_SupPortal_getModelFlags  # 5
dll_export DR_SupPortal_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objGetPlayer, 0x14
got_import bitTableSet, 0x18
got_import gDLL_gameplay, 0x1C
got_import mapWarp, 0x20
got_import gDLL_animseq, 0x24
dll_gp_relocs
    .word DR_SupPortal_setup
    .word DR_SupPortal_control
    .word DR_SupPortal_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel DR_SupPortal_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DR_SupPortal_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DR_SupPortal_setup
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
/* 004C */ lh     $t8, 0x1C($a1)
/* 0050 */ sll    $t9, $t8, 8
/* 0054 */ sh     $t9, 0x2($a2)
/* 0058 */ lw     $t9, GOT_bitTableGet($gp)
/* 005C */ lh     $a0, 0x1E($a1)
/* 0060 */ sw     $a2, 0x28($sp)
/* 0064 */ sw     $a1, 0x2C($sp)
/* 0068 */ jalr   $t9
/* 006C */ sw     $v1, 0x24($sp)
/* 0070 */ lw     $gp, 0x18($sp)
/* 0074 */ lw     $v1, 0x24($sp)
/* 0078 */ lw     $a1, 0x2C($sp)
/* 007C */ beqz   $v0, .L9C
/* 0080 */ lw     $a2, 0x28($sp)
/* 0084 */ lh     $t0, 0x6($a2)
/* 0088 */ ori    $t1, $t0, 0x4000
/* 008C */ sh     $t1, 0x6($a2)
/* 0090 */ lbu    $t3, 0x4($v1)
/* 0094 */ ori    $t4, $t3, 0x10
/* 0098 */ sb     $t4, 0x4($v1)
.L9C:
/* 009C */ lw     $t9, GOT_bitTableGet($gp)
/* 00A0 */ lh     $a0, 0x20($a1)
/* 00A4 */ sw     $a2, 0x28($sp)
/* 00A8 */ jalr   $t9
/* 00AC */ sw     $v1, 0x24($sp)
/* 00B0 */ lw     $v1, 0x24($sp)
/* 00B4 */ sll    $t6, $v0, 5
/* 00B8 */ lw     $gp, 0x18($sp)
/* 00BC */ lbu    $t8, 0x4($v1)
/* 00C0 */ lw     $a2, 0x28($sp)
/* 00C4 */ andi   $t7, $t6, 0x20
/* 00C8 */ andi   $t9, $t8, 0xFFDF
/* 00CC */ or     $t0, $t7, $t9
/* 00D0 */ sb     $t0, 0x4($v1)
/* 00D4 */ lw     $t3, GOT_text($gp)
/* 00D8 */ lhu    $t1, 0xB0($a2)
/* 00DC */ addiu  $t3, $t3, %lo(DR_SupPortal_seqCallback)
/* 00E0 */ ori    $t2, $t1, 0x6000
/* 00E4 */ sh     $t2, 0xB0($a2)
/* 00E8 */ sw     $t3, 0xBC($a2)
/* 00EC */ lw     $ra, 0x1C($sp)
/* 00F0 */ jr     $ra
/* 00F4 */ addiu  $sp, $sp, 0x28

# export 1
glabel DR_SupPortal_control
/* 00F8 */ lui    $gp, 0x0
/* 00FC */ ori    $gp, $gp, 0x0
/* 0100 */ nop
/* 0104 */ addiu  $sp, $sp, -0x38
/* 0108 */ sw     $s1, 0x1C($sp)
/* 010C */ or     $s1, $a0, $zero
/* 0110 */ sw     $ra, 0x24($sp)
/* 0114 */ sw     $gp, 0x20($sp)
/* 0118 */ sw     $s0, 0x18($sp)
/* 011C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0120 */ jalr   $t9
/* 0124 */ nop
/* 0128 */ lw     $gp, 0x20($sp)
/* 012C */ sw     $v0, 0x34($sp)
/* 0130 */ lw     $t6, 0x4C($s1)
/* 0134 */ lw     $t9, GOT_bitTableGet($gp)
/* 0138 */ lw     $s0, 0xB8($s1)
/* 013C */ addiu  $a0, $zero, 0x783
/* 0140 */ jalr   $t9
/* 0144 */ sw     $t6, 0x2C($sp)
/* 0148 */ beqz   $v0, .L1D0
/* 014C */ lw     $gp, 0x20($sp)
/* 0150 */ lw     $t9, GOT_bitTableSet($gp)
/* 0154 */ addiu  $a0, $zero, 0x783
/* 0158 */ or     $a1, $zero, $zero
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ lw     $gp, 0x20($sp)
/* 0168 */ addiu  $a0, $zero, 0x34
/* 016C */ addiu  $a1, $zero, 0x4
/* 0170 */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 0174 */ addiu  $a2, $zero, 0x1
/* 0178 */ lw     $t7, 0x0($t7)
/* 017C */ lw     $t8, 0x0($t7)
/* 0180 */ lw     $t9, 0x50($t8)  # gDLL_gameplay[19]
/* 0184 */ jalr   $t9
/* 0188 */ nop
/* 018C */ lw     $gp, 0x20($sp)
/* 0190 */ lb     $a0, 0xAC($s1)
/* 0194 */ addiu  $a1, $zero, 0x6
/* 0198 */ lw     $t0, GOT_gDLL_gameplay($gp)
/* 019C */ or     $a2, $zero, $zero
/* 01A0 */ lw     $t0, 0x0($t0)
/* 01A4 */ lw     $t1, 0x0($t0)
/* 01A8 */ lw     $t9, 0x50($t1)  # gDLL_gameplay[19]
/* 01AC */ jalr   $t9
/* 01B0 */ nop
/* 01B4 */ lw     $gp, 0x20($sp)
/* 01B8 */ addiu  $a0, $zero, 0x58
/* 01BC */ addiu  $a1, $zero, 0x1
/* 01C0 */ lw     $t9, GOT_mapWarp($gp)
/* 01C4 */ jalr   $t9
/* 01C8 */ nop
/* 01CC */ lw     $gp, 0x20($sp)
.L1D0:
/* 01D0 */ lw     $v0, 0x4($s0)
/* 01D4 */ sll    $t3, $v0, 3
/* 01D8 */ bltz   $t3, .L340
/* 01DC */ sll    $t5, $v0, 2
/* 01E0 */ bgez   $t5, .L2F4
/* 01E4 */ sll    $t7, $v0, 1
/* 01E8 */ bgez   $t7, .L234
/* 01EC */ lw     $a3, 0x34($sp)
/* 01F0 */ lhu    $t8, 0xB0($a3)
/* 01F4 */ andi   $t0, $t8, 0x1000
/* 01F8 */ bnel   $t0, $zero, .L238
/* 01FC */ lbu    $t5, 0xAF($s1)
/* 0200 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 0204 */ or     $a0, $zero, $zero
/* 0208 */ or     $a1, $s1, $zero
/* 020C */ lw     $t1, 0x0($t1)
/* 0210 */ addiu  $a2, $zero, -0x1
/* 0214 */ lw     $t9, 0x0($t1)
/* 0218 */ lw     $t9, 0x48($t9)  # gDLL_animseq[17]
/* 021C */ jalr   $t9
/* 0220 */ nop
/* 0224 */ lbu    $t3, 0x4($s0)
/* 0228 */ lw     $gp, 0x20($sp)
/* 022C */ ori    $t4, $t3, 0x80
/* 0230 */ sb     $t4, 0x4($s0)
.L234:
/* 0234 */ lbu    $t5, 0xAF($s1)
.L238:
/* 0238 */ lw     $a3, 0x34($sp)
/* 023C */ andi   $t6, $t5, 0xFFF7
/* 0240 */ sb     $t6, 0xAF($s1)
/* 0244 */ lw     $v0, 0x4($s0)
/* 0248 */ srl    $t7, $v0, 31
/* 024C */ beqz   $t7, .L290
/* 0250 */ sll    $t6, $v0, 1
/* 0254 */ lh     $t8, 0x6($s1)
/* 0258 */ or     $a0, $a3, $zero
/* 025C */ addiu  $a1, $zero, -0x1
/* 0260 */ ori    $t0, $t8, 0x4000
/* 0264 */ sh     $t0, 0x6($s1)
/* 0268 */ lbu    $t9, 0x4($s0)
/* 026C */ ori    $t2, $t9, 0x10
/* 0270 */ sb     $t2, 0x4($s0)
/* 0274 */ lw     $t3, 0x68($a3)
/* 0278 */ lw     $t4, 0x0($t3)
/* 027C */ lw     $t9, 0xD0($t4)
/* 0280 */ jalr   $t9
/* 0284 */ nop
/* 0288 */ b      .L340
/* 028C */ lw     $gp, 0x20($sp)
.L290:
/* 0290 */ bltzl  $t6, .L344
/* 0294 */ lw     $ra, 0x24($sp)
/* 0298 */ lw     $t7, 0x68($a3)
/* 029C */ or     $a0, $a3, $zero
/* 02A0 */ lw     $t8, 0x0($t7)
/* 02A4 */ lw     $t9, 0xCC($t8)
/* 02A8 */ jalr   $t9
/* 02AC */ nop
/* 02B0 */ addiu  $at, $zero, 0x5BD
/* 02B4 */ bne    $v0, $at, .L340
/* 02B8 */ lw     $gp, 0x20($sp)
/* 02BC */ lw     $t0, GOT_gDLL_animseq($gp)
/* 02C0 */ or     $a0, $zero, $zero
/* 02C4 */ or     $a1, $s1, $zero
/* 02C8 */ lw     $t0, 0x0($t0)
/* 02CC */ addiu  $a2, $zero, -0x1
/* 02D0 */ lw     $t1, 0x0($t0)
/* 02D4 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 02D8 */ jalr   $t9
/* 02DC */ nop
/* 02E0 */ lbu    $t3, 0x4($s0)
/* 02E4 */ lw     $gp, 0x20($sp)
/* 02E8 */ ori    $t4, $t3, 0x40
/* 02EC */ b      .L340
/* 02F0 */ sb     $t4, 0x4($s0)
.L2F4:
/* 02F4 */ lw     $t9, GOT_bitTableGet($gp)
/* 02F8 */ lw     $t5, 0x2C($sp)
/* 02FC */ jalr   $t9
/* 0300 */ lh     $a0, 0x20($t5)
/* 0304 */ lbu    $t0, 0x4($s0)
/* 0308 */ sll    $t7, $v0, 5
/* 030C */ lw     $gp, 0x20($sp)
/* 0310 */ andi   $t8, $t7, 0x20
/* 0314 */ andi   $t1, $t0, 0xFFDF
/* 0318 */ or     $t9, $t8, $t1
/* 031C */ sb     $t9, 0x4($s0)
/* 0320 */ lw     $t9, GOT_bitTableGet($gp)
/* 0324 */ lw     $t2, 0x2C($sp)
/* 0328 */ jalr   $t9
/* 032C */ lh     $a0, 0x20($t2)
/* 0330 */ lbu    $t3, 0xAF($s1)
/* 0334 */ lw     $gp, 0x20($sp)
/* 0338 */ ori    $t4, $t3, 0x8
/* 033C */ sb     $t4, 0xAF($s1)
.L340:
/* 0340 */ lw     $ra, 0x24($sp)
.L344:
/* 0344 */ lw     $s0, 0x18($sp)
/* 0348 */ lw     $s1, 0x1C($sp)
/* 034C */ jr     $ra
/* 0350 */ addiu  $sp, $sp, 0x38

# export 2
glabel DR_SupPortal_update
/* 0354 */ sw     $a0, 0x0($sp)
/* 0358 */ jr     $ra
/* 035C */ nop

# export 3
glabel DR_SupPortal_print
/* 0360 */ sw     $a0, 0x0($sp)
/* 0364 */ sw     $a1, 0x4($sp)
/* 0368 */ sw     $a2, 0x8($sp)
/* 036C */ sw     $a3, 0xC($sp)
/* 0370 */ jr     $ra
/* 0374 */ nop

# export 4
glabel DR_SupPortal_free
/* 0378 */ sw     $a0, 0x0($sp)
/* 037C */ sw     $a1, 0x4($sp)
/* 0380 */ jr     $ra
/* 0384 */ nop

# export 5
glabel DR_SupPortal_getModelFlags
/* 0388 */ sw     $a0, 0x0($sp)
/* 038C */ or     $v0, $zero, $zero
/* 0390 */ jr     $ra
/* 0394 */ nop

# export 6
glabel DR_SupPortal_getStateSize
/* 0398 */ sw     $a0, 0x0($sp)
/* 039C */ sw     $a1, 0x4($sp)
/* 03A0 */ addiu  $v0, $zero, 0x8
/* 03A4 */ jr     $ra
/* 03A8 */ nop

# command 1 sets its bit; bit 0x783 warps the player to 0x58
glabel DR_SupPortal_seqCallback
/* 03AC */ lui    $gp, 0x0
/* 03B0 */ ori    $gp, $gp, 0x0
/* 03B4 */ nop
/* 03B8 */ addiu  $sp, $sp, -0x30
/* 03BC */ sw     $s3, 0x20($sp)
/* 03C0 */ or     $s3, $a2, $zero
/* 03C4 */ sw     $ra, 0x2C($sp)
/* 03C8 */ sw     $gp, 0x28($sp)
/* 03CC */ sw     $s4, 0x24($sp)
/* 03D0 */ sw     $s2, 0x1C($sp)
/* 03D4 */ sw     $s1, 0x18($sp)
/* 03D8 */ sw     $s0, 0x14($sp)
/* 03DC */ sw     $a0, 0x30($sp)
/* 03E0 */ sw     $a1, 0x34($sp)
/* 03E4 */ sw     $a3, 0x3C($sp)
/* 03E8 */ lbu    $v0, 0x98($s3)
/* 03EC */ lw     $t6, 0x30($sp)
/* 03F0 */ or     $s1, $zero, $zero
/* 03F4 */ blez   $v0, .L43C
/* 03F8 */ lw     $s4, 0x4C($t6)
/* 03FC */ or     $s0, $s3, $zero
/* 0400 */ addiu  $s2, $zero, 0x1
.L404:
/* 0404 */ lbu    $t7, 0x8E($s0)
/* 0408 */ bnel   $s2, $t7, .L430
/* 040C */ addiu  $s1, $s1, 0x1
/* 0410 */ lw     $t9, GOT_bitTableSet($gp)
/* 0414 */ lh     $a0, 0x1E($s4)
/* 0418 */ addiu  $a1, $zero, 0x1
/* 041C */ jalr   $t9
/* 0420 */ nop
/* 0424 */ lw     $gp, 0x28($sp)
/* 0428 */ lbu    $v0, 0x98($s3)
/* 042C */ addiu  $s1, $s1, 0x1
.L430:
/* 0430 */ slt    $at, $s1, $v0
/* 0434 */ bnez   $at, .L404
/* 0438 */ addiu  $s0, $s0, 0x1
.L43C:
/* 043C */ lw     $t9, GOT_bitTableGet($gp)
/* 0440 */ addiu  $a0, $zero, 0x783
/* 0444 */ jalr   $t9
/* 0448 */ nop
/* 044C */ beqz   $v0, .L4D4
/* 0450 */ lw     $gp, 0x28($sp)
/* 0454 */ lw     $t9, GOT_bitTableSet($gp)
/* 0458 */ addiu  $a0, $zero, 0x783
/* 045C */ or     $a1, $zero, $zero
/* 0460 */ jalr   $t9
/* 0464 */ nop
/* 0468 */ lw     $gp, 0x28($sp)
/* 046C */ addiu  $a0, $zero, 0x34
/* 0470 */ addiu  $a1, $zero, 0x4
/* 0474 */ lw     $s0, GOT_gDLL_gameplay($gp)
/* 0478 */ addiu  $a2, $zero, 0x1
/* 047C */ lw     $t8, 0x0($s0)
/* 0480 */ lw     $t9, 0x0($t8)
/* 0484 */ lw     $t9, 0x50($t9)  # gDLL_gameplay[19]
/* 0488 */ jalr   $t9
/* 048C */ nop
/* 0490 */ lw     $t1, 0x0($s0)
/* 0494 */ lw     $t0, 0x30($sp)
/* 0498 */ lw     $gp, 0x28($sp)
/* 049C */ lw     $t2, 0x0($t1)
/* 04A0 */ addiu  $a1, $zero, 0x6
/* 04A4 */ or     $a2, $zero, $zero
/* 04A8 */ lw     $t9, 0x50($t2)  # gDLL_gameplay[19]
/* 04AC */ lb     $a0, 0xAC($t0)
/* 04B0 */ jalr   $t9
/* 04B4 */ nop
/* 04B8 */ lw     $gp, 0x28($sp)
/* 04BC */ addiu  $a0, $zero, 0x58
/* 04C0 */ addiu  $a1, $zero, 0x1
/* 04C4 */ lw     $t9, GOT_mapWarp($gp)
/* 04C8 */ jalr   $t9
/* 04CC */ nop
/* 04D0 */ lw     $gp, 0x28($sp)
.L4D4:
/* 04D4 */ or     $v0, $zero, $zero
/* 04D8 */ lw     $ra, 0x2C($sp)
/* 04DC */ lw     $s0, 0x14($sp)
/* 04E0 */ lw     $s1, 0x18($sp)
/* 04E4 */ lw     $s2, 0x1C($sp)
/* 04E8 */ lw     $s3, 0x20($sp)
/* 04EC */ lw     $s4, 0x24($sp)
/* 04F0 */ jr     $ra
/* 04F4 */ addiu  $sp, $sp, 0x30
/* 04F8 */ nop
/* 04FC */ nop

dll_rodata
ro_0:
    .asciz " DOING WARP YEAH HAA "
    .balign 4
    .asciz " Start Seq"
    .balign 4
    .asciz " Wait bit %i %i "
    .balign 4
    .asciz " DOING WARP YEAH HAA "
    .balign 4
