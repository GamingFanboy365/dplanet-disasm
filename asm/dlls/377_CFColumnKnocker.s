# DLL 377 (id 0x80A8): CFColumnKnocker (objects: CFColumnKnocker)
# text 0x570, rodata 0x80, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CFColumnKnocker_ctor
dll_dtor   CFColumnKnocker_dtor
dll_export CFColumnKnocker_setup  # 0
dll_export CFColumnKnocker_control  # 1
dll_export CFColumnKnocker_update  # 2
dll_export CFColumnKnocker_print  # 3
dll_export CFColumnKnocker_free  # 4
dll_export CFColumnKnocker_getModelFlags  # 5
dll_export CFColumnKnocker_getStateSize  # 6
dll_header_end

dll_got
got_import objAllocMessages, 0x10
got_import bitTableGet, 0x14
got_import gDLL_animseq, 0x18
got_import objGetHit, 0x1C
got_import gDLL_partfx, 0x20
got_import bitTableSet, 0x24
got_import objDrawModel, 0x28
got_import gDLL_expgfx, 0x2C
got_import mathRnd, 0x30
dll_gp_relocs
    .word CFColumnKnocker_setup
    .word CFColumnKnocker_control
    .word CFColumnKnocker_update
    .word CFColumnKnocker_print
    .word CFColumnKnocker_free
    .word CFColumnKnocker_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel CFColumnKnocker_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFColumnKnocker_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFColumnKnocker_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ sw     $a1, 0x2C($sp)
/* 0040 */ lw     $t6, 0xB8($a2)
/* 0044 */ lw     $t7, GOT_text($gp)
/* 0048 */ or     $a0, $a2, $zero
/* 004C */ sw     $t6, 0x24($sp)
/* 0050 */ addiu  $t7, $t7, %lo(CFColumnKnocker_seqCallback)
/* 0054 */ sw     $t7, 0xBC($a2)
/* 0058 */ lw     $t9, GOT_objAllocMessages($gp)
/* 005C */ sw     $a2, 0x28($sp)
/* 0060 */ addiu  $a1, $zero, 0x2
/* 0064 */ jalr   $t9
/* 0068 */ nop
/* 006C */ lw     $v0, 0x2C($sp)
/* 0070 */ lw     $t9, 0x24($sp)
/* 0074 */ lw     $gp, 0x18($sp)
/* 0078 */ lh     $t8, 0x1E($v0)
/* 007C */ sh     $t8, 0x0($t9)
/* 0080 */ lw     $t9, GOT_bitTableGet($gp)
/* 0084 */ lh     $a0, 0x1E($v0)
/* 0088 */ jalr   $t9
/* 008C */ nop
/* 0090 */ lw     $a0, 0x24($sp)
/* 0094 */ lw     $a2, 0x28($sp)
/* 0098 */ lw     $gp, 0x18($sp)
/* 009C */ sh     $v0, 0x2($a0)
/* 00A0 */ sh     $zero, 0x4($a0)
/* 00A4 */ lw     $v1, 0x54($a2)
/* 00A8 */ lh     $t0, 0x58($v1)
/* 00AC */ ori    $t1, $t0, 0x1
/* 00B0 */ sh     $t1, 0x58($v1)
/* 00B4 */ lw     $ra, 0x1C($sp)
/* 00B8 */ jr     $ra
/* 00BC */ addiu  $sp, $sp, 0x28

# export 1
glabel CFColumnKnocker_control
/* 00C0 */ lui    $gp, 0x0
/* 00C4 */ ori    $gp, $gp, 0x0
/* 00C8 */ nop
/* 00CC */ addiu  $sp, $sp, -0x28
/* 00D0 */ sw     $ra, 0x1C($sp)
/* 00D4 */ sw     $gp, 0x18($sp)
/* 00D8 */ or     $a3, $a0, $zero
/* 00DC */ lw     $v0, 0xB8($a3)
/* 00E0 */ lhu    $t6, 0x2($v0)
/* 00E4 */ sltiu  $at, $t6, 0x5
/* 00E8 */ beql   $at, $zero, .L1E0
/* 00EC */ lw     $ra, 0x1C($sp)
/* 00F0 */ lw     $at, GOT_ro($gp)
/* 00F4 */ sll    $t6, $t6, 2
/* 00F8 */ addu   $at, $at, $t6
/* 00FC */ lw     $t6, %lo(jtbl_6C)($at)
/* 0100 */ addu   $t6, $t6, $gp
/* 0104 */ jr     $t6
/* 0108 */ nop
.L10C:
/* 010C */ lw     $t8, GOT_gDLL_animseq($gp)
/* 0110 */ addiu  $t7, $zero, 0x3
/* 0114 */ sh     $t7, 0x2($v0)
/* 0118 */ lw     $t8, 0x0($t8)
/* 011C */ or     $a0, $zero, $zero
/* 0120 */ or     $a1, $a3, $zero
/* 0124 */ lw     $t9, 0x0($t8)
/* 0128 */ addiu  $a2, $zero, -0x1
/* 012C */ lw     $t9, 0x48($t9)  # gDLL_animseq[17]
/* 0130 */ jalr   $t9
/* 0134 */ nop
/* 0138 */ b      .L1DC
/* 013C */ lw     $gp, 0x18($sp)
.L140:
/* 0140 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 0144 */ sw     $v0, 0x24($sp)
/* 0148 */ sw     $a3, 0x28($sp)
/* 014C */ lw     $t0, 0x0($t0)
/* 0150 */ or     $a0, $a3, $zero
/* 0154 */ addiu  $a1, $zero, 0xA0
/* 0158 */ lw     $t1, 0x0($t0)
/* 015C */ lw     $t9, 0x54($t1)  # gDLL_animseq[20]
/* 0160 */ jalr   $t9
/* 0164 */ nop
/* 0168 */ lw     $gp, 0x18($sp)
/* 016C */ lw     $a1, 0x28($sp)
/* 0170 */ or     $a0, $zero, $zero
/* 0174 */ lw     $t2, GOT_gDLL_animseq($gp)
/* 0178 */ addiu  $a2, $zero, -0x1
/* 017C */ lw     $t2, 0x0($t2)
/* 0180 */ lw     $t3, 0x0($t2)
/* 0184 */ lw     $t9, 0x48($t3)  # gDLL_animseq[17]
/* 0188 */ jalr   $t9
/* 018C */ nop
/* 0190 */ lw     $v0, 0x24($sp)
/* 0194 */ lw     $gp, 0x18($sp)
/* 0198 */ addiu  $t4, $zero, 0x3
/* 019C */ b      .L1DC
/* 01A0 */ sh     $t4, 0x2($v0)
.L1A4:
/* 01A4 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 01A8 */ sw     $v0, 0x24($sp)
/* 01AC */ addiu  $a0, $zero, 0x1
/* 01B0 */ lw     $t5, 0x0($t5)
/* 01B4 */ or     $a1, $a3, $zero
/* 01B8 */ addiu  $a2, $zero, -0x1
/* 01BC */ lw     $t6, 0x0($t5)
/* 01C0 */ lw     $t9, 0x48($t6)  # gDLL_animseq[17]
/* 01C4 */ jalr   $t9
/* 01C8 */ nop
/* 01CC */ lw     $v0, 0x24($sp)
/* 01D0 */ lw     $gp, 0x18($sp)
/* 01D4 */ addiu  $t7, $zero, 0x4
/* 01D8 */ sh     $t7, 0x2($v0)
.L1DC:
/* 01DC */ lw     $ra, 0x1C($sp)
.L1E0:
/* 01E0 */ addiu  $sp, $sp, 0x28
/* 01E4 */ jr     $ra
/* 01E8 */ nop

# export 2
glabel CFColumnKnocker_update
/* 01EC */ lui    $gp, 0x0
/* 01F0 */ ori    $gp, $gp, 0x0
/* 01F4 */ nop
/* 01F8 */ addiu  $sp, $sp, -0x40
/* 01FC */ sw     $s0, 0x20($sp)
/* 0200 */ or     $s0, $a0, $zero
/* 0204 */ sw     $ra, 0x2C($sp)
/* 0208 */ sw     $gp, 0x28($sp)
/* 020C */ sw     $s1, 0x24($sp)
/* 0210 */ lw     $t9, GOT_objGetHit($gp)
/* 0214 */ lw     $s1, 0xB8($s0)
/* 0218 */ or     $a0, $s0, $zero
/* 021C */ or     $a1, $zero, $zero
/* 0220 */ or     $a2, $zero, $zero
/* 0224 */ jalr   $t9
/* 0228 */ or     $a3, $zero, $zero
/* 022C */ sw     $v0, 0x38($sp)
/* 0230 */ lw     $t6, 0x4C($s0)
/* 0234 */ addiu  $at, $zero, 0x3
/* 0238 */ lw     $gp, 0x28($sp)
/* 023C */ sw     $t6, 0x34($sp)
/* 0240 */ lh     $t7, 0x2($s1)
/* 0244 */ beq    $t7, $at, .L3B0
/* 0248 */ addiu  $at, $zero, 0xF
/* 024C */ bne    $v0, $at, .L328
/* 0250 */ addiu  $t8, $zero, 0x6
/* 0254 */ sh     $t8, 0x4($s1)
/* 0258 */ lui    $at, 0x4248
/* 025C */ mtc1   $at, $f6
/* 0260 */ lwc1   $f4, 0x10($s0)
/* 0264 */ lw     $t0, GOT_gDLL_partfx($gp)
/* 0268 */ addiu  $t9, $zero, -0x1
/* 026C */ sub.s  $f8, $f4, $f6
/* 0270 */ or     $a0, $s0, $zero
/* 0274 */ addiu  $a1, $zero, 0x359
/* 0278 */ or     $a2, $zero, $zero
/* 027C */ swc1   $f8, 0x10($s0)
/* 0280 */ lw     $t0, 0x0($t0)
/* 0284 */ sw     $zero, 0x14($sp)
/* 0288 */ sw     $t9, 0x10($sp)
/* 028C */ lw     $t1, 0x0($t0)
/* 0290 */ or     $a3, $zero, $zero
/* 0294 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 0298 */ jalr   $t9
/* 029C */ nop
/* 02A0 */ lw     $gp, 0x28($sp)
/* 02A4 */ addiu  $t2, $zero, -0x1
/* 02A8 */ sw     $t2, 0x10($sp)
/* 02AC */ lw     $t3, GOT_gDLL_partfx($gp)
/* 02B0 */ sw     $zero, 0x14($sp)
/* 02B4 */ or     $a0, $s0, $zero
/* 02B8 */ lw     $t3, 0x0($t3)
/* 02BC */ addiu  $a1, $zero, 0x359
/* 02C0 */ or     $a2, $zero, $zero
/* 02C4 */ lw     $t4, 0x0($t3)
/* 02C8 */ or     $a3, $zero, $zero
/* 02CC */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 02D0 */ jalr   $t9
/* 02D4 */ nop
/* 02D8 */ lw     $gp, 0x28($sp)
/* 02DC */ addiu  $t5, $zero, -0x1
/* 02E0 */ sw     $t5, 0x10($sp)
/* 02E4 */ lw     $t6, GOT_gDLL_partfx($gp)
/* 02E8 */ sw     $zero, 0x14($sp)
/* 02EC */ or     $a0, $s0, $zero
/* 02F0 */ lw     $t6, 0x0($t6)
/* 02F4 */ addiu  $a1, $zero, 0x359
/* 02F8 */ or     $a2, $zero, $zero
/* 02FC */ lw     $t7, 0x0($t6)
/* 0300 */ or     $a3, $zero, $zero
/* 0304 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 0308 */ jalr   $t9
/* 030C */ nop
/* 0310 */ lui    $at, 0x4248
/* 0314 */ mtc1   $at, $f16
/* 0318 */ lwc1   $f10, 0x10($s0)
/* 031C */ lw     $gp, 0x28($sp)
/* 0320 */ add.s  $f18, $f10, $f16
/* 0324 */ swc1   $f18, 0x10($s0)
.L328:
/* 0328 */ lw     $t8, 0x38($sp)
/* 032C */ addiu  $at, $zero, 0x5
/* 0330 */ bnel   $t8, $at, .L3B4
/* 0334 */ lw     $ra, 0x2C($sp)
/* 0338 */ lw     $t9, GOT_bitTableGet($gp)
/* 033C */ lw     $t0, 0x34($sp)
/* 0340 */ jalr   $t9
/* 0344 */ lh     $a0, 0x1E($t0)
/* 0348 */ bnez   $v0, .L3B0
/* 034C */ lw     $gp, 0x28($sp)
/* 0350 */ lw     $t3, GOT_gDLL_partfx($gp)
/* 0354 */ addiu  $t1, $zero, 0x7D0
/* 0358 */ sh     $t1, 0x4($s1)
/* 035C */ lw     $t3, 0x0($t3)
/* 0360 */ addiu  $t2, $zero, -0x1
/* 0364 */ sw     $t2, 0x10($sp)
/* 0368 */ sw     $zero, 0x14($sp)
/* 036C */ lw     $t4, 0x0($t3)
/* 0370 */ or     $a0, $s0, $zero
/* 0374 */ addiu  $a1, $zero, 0x359
/* 0378 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 037C */ or     $a2, $zero, $zero
/* 0380 */ or     $a3, $zero, $zero
/* 0384 */ jalr   $t9
/* 0388 */ nop
/* 038C */ lw     $gp, 0x28($sp)
/* 0390 */ addiu  $t5, $zero, 0x2
/* 0394 */ sh     $t5, 0x2($s1)
/* 0398 */ lw     $t9, GOT_bitTableSet($gp)
/* 039C */ lw     $t6, 0x34($sp)
/* 03A0 */ addiu  $a1, $zero, 0x1
/* 03A4 */ jalr   $t9
/* 03A8 */ lh     $a0, 0x1E($t6)
/* 03AC */ lw     $gp, 0x28($sp)
.L3B0:
/* 03B0 */ lw     $ra, 0x2C($sp)
.L3B4:
/* 03B4 */ lw     $s0, 0x20($sp)
/* 03B8 */ lw     $s1, 0x24($sp)
/* 03BC */ jr     $ra
/* 03C0 */ addiu  $sp, $sp, 0x40

# export 3
glabel CFColumnKnocker_print
/* 03C4 */ lui    $gp, 0x0
/* 03C8 */ ori    $gp, $gp, 0x0
/* 03CC */ nop
/* 03D0 */ addiu  $sp, $sp, -0x28
/* 03D4 */ sw     $ra, 0x24($sp)
/* 03D8 */ sw     $gp, 0x20($sp)
/* 03DC */ lb     $t6, 0x3F($sp)
/* 03E0 */ lw     $t7, 0x38($sp)
/* 03E4 */ lui    $at, 0x3F80
/* 03E8 */ beql   $t6, $zero, .L40C
/* 03EC */ lw     $ra, 0x24($sp)
/* 03F0 */ lw     $t9, GOT_objDrawModel($gp)
/* 03F4 */ mtc1   $at, $f18
/* 03F8 */ sw     $t7, 0x10($sp)
/* 03FC */ jalr   $t9
/* 0400 */ swc1   $f18, 0x14($sp)
/* 0404 */ lw     $gp, 0x20($sp)
/* 0408 */ lw     $ra, 0x24($sp)
.L40C:
/* 040C */ addiu  $sp, $sp, 0x28
/* 0410 */ jr     $ra
/* 0414 */ nop

# export 4
glabel CFColumnKnocker_free
/* 0418 */ lui    $gp, 0x0
/* 041C */ ori    $gp, $gp, 0x0
/* 0420 */ nop
/* 0424 */ addiu  $sp, $sp, -0x20
/* 0428 */ sw     $ra, 0x1C($sp)
/* 042C */ sw     $gp, 0x18($sp)
/* 0430 */ sw     $a1, 0x24($sp)
/* 0434 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 0438 */ lw     $t6, 0x0($t6)
/* 043C */ lw     $t7, 0x0($t6)
/* 0440 */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 0444 */ jalr   $t9
/* 0448 */ nop
/* 044C */ lw     $gp, 0x18($sp)
/* 0450 */ lw     $ra, 0x1C($sp)
/* 0454 */ addiu  $sp, $sp, 0x20
/* 0458 */ jr     $ra
/* 045C */ nop

# export 5
glabel CFColumnKnocker_getModelFlags
/* 0460 */ sw     $a0, 0x0($sp)
/* 0464 */ or     $v0, $zero, $zero
/* 0468 */ jr     $ra
/* 046C */ nop

# export 6
glabel CFColumnKnocker_getStateSize
/* 0470 */ sw     $a0, 0x0($sp)
/* 0474 */ sw     $a1, 0x4($sp)
/* 0478 */ addiu  $v0, $zero, 0x6
/* 047C */ jr     $ra
/* 0480 */ nop

# dust while its counter is over 100; stops the sequence when hit
glabel CFColumnKnocker_seqCallback
/* 0484 */ lui    $gp, 0x0
/* 0488 */ ori    $gp, $gp, 0x0
/* 048C */ nop
/* 0490 */ addiu  $sp, $sp, -0x30
/* 0494 */ sw     $ra, 0x24($sp)
/* 0498 */ sw     $gp, 0x20($sp)
/* 049C */ sw     $a0, 0x30($sp)
/* 04A0 */ sw     $a1, 0x34($sp)
/* 04A4 */ sw     $a2, 0x38($sp)
/* 04A8 */ lw     $t6, 0x30($sp)
/* 04AC */ lw     $v1, 0xB8($t6)
/* 04B0 */ lh     $t7, 0x4($v1)
/* 04B4 */ slti   $at, $t7, 0x65
/* 04B8 */ bnel   $at, $zero, .L524
/* 04BC */ lh     $v0, 0x4($v1)
/* 04C0 */ lw     $t9, GOT_mathRnd($gp)
/* 04C4 */ or     $a0, $zero, $zero
/* 04C8 */ addiu  $a1, $zero, 0xA
/* 04CC */ jalr   $t9
/* 04D0 */ sw     $v1, 0x2C($sp)
/* 04D4 */ lw     $gp, 0x20($sp)
/* 04D8 */ bnez   $v0, .L520
/* 04DC */ lw     $v1, 0x2C($sp)
/* 04E0 */ lw     $t9, GOT_gDLL_partfx($gp)
/* 04E4 */ addiu  $t8, $zero, -0x1
/* 04E8 */ sw     $t8, 0x10($sp)
/* 04EC */ lw     $t9, 0x0($t9)
/* 04F0 */ sw     $zero, 0x14($sp)
/* 04F4 */ sw     $v1, 0x2C($sp)
/* 04F8 */ lw     $t0, 0x0($t9)
/* 04FC */ lw     $a0, 0x30($sp)
/* 0500 */ addiu  $a1, $zero, 0x359
/* 0504 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 0508 */ or     $a2, $zero, $zero
/* 050C */ or     $a3, $zero, $zero
/* 0510 */ jalr   $t9
/* 0514 */ nop
/* 0518 */ lw     $gp, 0x20($sp)
/* 051C */ lw     $v1, 0x2C($sp)
.L520:
/* 0520 */ lh     $v0, 0x4($v1)
.L524:
/* 0524 */ blez   $v0, .L530
/* 0528 */ addiu  $t1, $v0, -0x1
/* 052C */ sh     $t1, 0x4($v1)
.L530:
/* 0530 */ lh     $t2, 0x2($v1)
/* 0534 */ addiu  $at, $zero, 0x2
/* 0538 */ lw     $ra, 0x24($sp)
/* 053C */ bnel   $t2, $at, .L550
/* 0540 */ lh     $t3, 0x4($v1)
/* 0544 */ b      .L568
/* 0548 */ addiu  $v0, $zero, 0x4
/* 054C */ lh     $t3, 0x4($v1)
.L550:
/* 0550 */ or     $v1, $zero, $zero
/* 0554 */ bnez   $t3, .L564
/* 0558 */ nop
/* 055C */ b      .L564
/* 0560 */ addiu  $v1, $zero, 0x1
.L564:
/* 0564 */ or     $v0, $v1, $zero
.L568:
/* 0568 */ jr     $ra
/* 056C */ addiu  $sp, $sp, 0x30

dll_rodata
ro_0:
    .asciz " used flag %i "
    .balign 4
    .asciz " Playing Big Sequence "
    .balign 4
    .asciz " Playing Prempty Sequence"
    .balign 4
    .asciz " Playing Small Sequence "
    .balign 4
    .asciz " Big Hit "
    .balign 4
jtbl_6C:
    .gpword .L1A4
    .gpword .L140
    .gpword .L10C
    .gpword .L1DC
    .gpword .L1DC
