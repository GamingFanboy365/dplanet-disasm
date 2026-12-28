# DLL 549 (id 0x8154): GP_ShrinePillar (objects: GP_ShrinePillar)
# text 0x560, rodata 0x60, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   GP_ShrinePillar_ctor
dll_dtor   GP_ShrinePillar_dtor
dll_export GP_ShrinePillar_setup  # 0
dll_export GP_ShrinePillar_control  # 1
dll_export GP_ShrinePillar_update  # 2
dll_export GP_ShrinePillar_print  # 3
dll_export GP_ShrinePillar_free  # 4
dll_export GP_ShrinePillar_getModelFlags  # 5
dll_export GP_ShrinePillar_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objFindTexture, 0x14
got_import func_80060B20, 0x18
got_import gDLL_animseq, 0x1C
got_import objDrawModel, 0x20
got_import bitTableSet, 0x24
got_import objGetHit, 0x28
got_import D_8008C958, 0x2C
got_import D_8008C950, 0x30
dll_gp_relocs
    .word GP_ShrinePillar_setup
    .word GP_ShrinePillar_control
    .word GP_ShrinePillar_print
    .word GP_ShrinePillar_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel GP_ShrinePillar_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel GP_ShrinePillar_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel GP_ShrinePillar_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x2C($sp)
/* 0034 */ sw     $a2, 0x30($sp)
/* 0038 */ or     $a3, $a0, $zero
/* 003C */ lw     $t6, 0x2C($sp)
/* 0040 */ addiu  $at, $zero, -0x1
/* 0044 */ lw     $v1, 0xB8($a3)
/* 0048 */ lh     $a2, 0x1A($t6)
/* 004C */ beql   $a2, $at, .L88
/* 0050 */ sb     $zero, 0x0($v1)
/* 0054 */ lw     $t9, GOT_bitTableGet($gp)
/* 0058 */ or     $a0, $a2, $zero
/* 005C */ sw     $v1, 0x20($sp)
/* 0060 */ jalr   $t9
/* 0064 */ sw     $a3, 0x28($sp)
/* 0068 */ lw     $gp, 0x18($sp)
/* 006C */ lw     $v1, 0x20($sp)
/* 0070 */ beqz   $v0, .L88
/* 0074 */ lw     $a3, 0x28($sp)
/* 0078 */ addiu  $t7, $zero, 0x6
/* 007C */ b      .L88
/* 0080 */ sb     $t7, 0x0($v1)
/* 0084 */ sb     $zero, 0x0($v1)
.L88:
/* 0088 */ addiu  $t8, $zero, 0x1
/* 008C */ sb     $t8, 0x1($v1)
/* 0090 */ lw     $t9, 0x2C($sp)
/* 0094 */ lw     $t2, GOT_text($gp)
/* 0098 */ or     $a0, $a3, $zero
/* 009C */ lbu    $t0, 0x1F($t9)
/* 00A0 */ addiu  $t2, $t2, %lo(GP_ShrinePillar_seqCallback)
/* 00A4 */ sw     $t2, 0xBC($a3)
/* 00A8 */ sll    $t1, $t0, 8
/* 00AC */ sh     $t1, 0x0($a3)
/* 00B0 */ lw     $t9, GOT_objFindTexture($gp)
/* 00B4 */ or     $a1, $zero, $zero
/* 00B8 */ or     $a2, $zero, $zero
/* 00BC */ jalr   $t9
/* 00C0 */ nop
/* 00C4 */ beqz   $v0, .LD0
/* 00C8 */ lw     $gp, 0x18($sp)
/* 00CC */ sw     $zero, 0x0($v0)
.LD0:
/* 00D0 */ lw     $ra, 0x1C($sp)
/* 00D4 */ addiu  $sp, $sp, 0x28
/* 00D8 */ jr     $ra
/* 00DC */ nop

# export 1
glabel GP_ShrinePillar_control
/* 00E0 */ lui    $gp, 0x0
/* 00E4 */ ori    $gp, $gp, 0x0
/* 00E8 */ nop
/* 00EC */ addiu  $sp, $sp, -0x30
/* 00F0 */ sw     $ra, 0x1C($sp)
/* 00F4 */ sw     $gp, 0x18($sp)
/* 00F8 */ or     $a1, $a0, $zero
/* 00FC */ lw     $t6, 0xB8($a1)
/* 0100 */ lw     $t9, GOT_func_80060B20($gp)
/* 0104 */ lw     $a0, GOT_ro($gp)
/* 0108 */ sw     $t6, 0x2C($sp)
/* 010C */ lw     $t7, 0x4C($a1)
/* 0110 */ sw     $a1, 0x30($sp)
/* 0114 */ addiu  $a0, $a0, %lo(ro_0)
/* 0118 */ jalr   $t9
/* 011C */ sw     $t7, 0x28($sp)
/* 0120 */ lw     $t8, 0x2C($sp)
/* 0124 */ lw     $gp, 0x18($sp)
/* 0128 */ lw     $v0, 0x28($sp)
/* 012C */ lbu    $t9, 0x1($t8)
/* 0130 */ beql   $t9, $zero, .L1C4
/* 0134 */ lw     $ra, 0x1C($sp)
/* 0138 */ lh     $a1, 0x1C($v0)
/* 013C */ addiu  $a2, $zero, -0x1
/* 0140 */ beqz   $a1, .L188
/* 0144 */ nop
/* 0148 */ lbu    $t0, 0x0($t8)
/* 014C */ beqz   $t0, .L188
/* 0150 */ nop
/* 0154 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 0158 */ lbu    $a2, 0x20($v0)
/* 015C */ lw     $a0, 0x30($sp)
/* 0160 */ lw     $t1, 0x0($t1)
/* 0164 */ sw     $a2, 0x24($sp)
/* 0168 */ lw     $t2, 0x0($t1)
/* 016C */ lw     $t9, 0x54($t2)  # gDLL_animseq[20]
/* 0170 */ jalr   $t9
/* 0174 */ nop
/* 0178 */ lw     $gp, 0x18($sp)
/* 017C */ lw     $a2, 0x24($sp)
/* 0180 */ b      .L188
/* 0184 */ lw     $v0, 0x28($sp)
.L188:
/* 0188 */ lb     $a0, 0x1E($v0)
/* 018C */ addiu  $at, $zero, -0x1
/* 0190 */ beql   $a0, $at, .L1BC
/* 0194 */ lw     $t5, 0x2C($sp)
/* 0198 */ lw     $t3, GOT_gDLL_animseq($gp)
/* 019C */ lw     $a1, 0x30($sp)
/* 01A0 */ lw     $t3, 0x0($t3)
/* 01A4 */ lw     $t4, 0x0($t3)
/* 01A8 */ lw     $t9, 0x48($t4)  # gDLL_animseq[17]
/* 01AC */ jalr   $t9
/* 01B0 */ nop
/* 01B4 */ lw     $gp, 0x18($sp)
/* 01B8 */ lw     $t5, 0x2C($sp)
.L1BC:
/* 01BC */ sb     $zero, 0x1($t5)
/* 01C0 */ lw     $ra, 0x1C($sp)
.L1C4:
/* 01C4 */ addiu  $sp, $sp, 0x30
/* 01C8 */ jr     $ra
/* 01CC */ nop

# export 2
glabel GP_ShrinePillar_update
/* 01D0 */ sw     $a0, 0x0($sp)
/* 01D4 */ jr     $ra
/* 01D8 */ nop

# export 3
glabel GP_ShrinePillar_print
/* 01DC */ lui    $gp, 0x0
/* 01E0 */ ori    $gp, $gp, 0x0
/* 01E4 */ nop
/* 01E8 */ addiu  $sp, $sp, -0x28
/* 01EC */ sw     $ra, 0x24($sp)
/* 01F0 */ sw     $gp, 0x20($sp)
/* 01F4 */ lb     $t6, 0x3F($sp)
/* 01F8 */ lw     $t7, 0x38($sp)
/* 01FC */ lui    $at, 0x3F80
/* 0200 */ beql   $t6, $zero, .L224
/* 0204 */ lw     $ra, 0x24($sp)
/* 0208 */ lw     $t9, GOT_objDrawModel($gp)
/* 020C */ mtc1   $at, $f18
/* 0210 */ sw     $t7, 0x10($sp)
/* 0214 */ jalr   $t9
/* 0218 */ swc1   $f18, 0x14($sp)
/* 021C */ lw     $gp, 0x20($sp)
/* 0220 */ lw     $ra, 0x24($sp)
.L224:
/* 0224 */ addiu  $sp, $sp, 0x28
/* 0228 */ jr     $ra
/* 022C */ nop

# export 4
glabel GP_ShrinePillar_free
/* 0230 */ sw     $a0, 0x0($sp)
/* 0234 */ sw     $a1, 0x4($sp)
/* 0238 */ jr     $ra
/* 023C */ nop

# export 5
glabel GP_ShrinePillar_getModelFlags
/* 0240 */ sw     $a0, 0x0($sp)
/* 0244 */ or     $v0, $zero, $zero
/* 0248 */ jr     $ra
/* 024C */ nop

# export 6
glabel GP_ShrinePillar_getStateSize
/* 0250 */ sw     $a0, 0x0($sp)
/* 0254 */ sw     $a1, 0x4($sp)
/* 0258 */ addiu  $v0, $zero, 0x8
/* 025C */ jr     $ra
/* 0260 */ nop

# set as the object's sequence callback; steps the pillar's state on game bits, sequence events and hits
glabel GP_ShrinePillar_seqCallback
/* 0264 */ lui    $gp, 0x0
/* 0268 */ ori    $gp, $gp, 0x0
/* 026C */ nop
/* 0270 */ addiu  $sp, $sp, -0x40
/* 0274 */ sw     $a3, 0x4C($sp)
/* 0278 */ or     $a3, $a2, $zero
/* 027C */ sw     $ra, 0x1C($sp)
/* 0280 */ sw     $gp, 0x18($sp)
/* 0284 */ sw     $s0, 0x14($sp)
/* 0288 */ sw     $a0, 0x40($sp)
/* 028C */ sw     $a1, 0x44($sp)
/* 0290 */ sw     $a2, 0x48($sp)
/* 0294 */ lw     $t6, 0x40($sp)
/* 0298 */ lw     $t9, GOT_func_80060B20($gp)
/* 029C */ lw     $a0, GOT_ro($gp)
/* 02A0 */ lw     $s0, 0xB8($t6)
/* 02A4 */ lw     $t0, 0x4C($t6)
/* 02A8 */ addiu  $a0, $a0, %lo(ro_28)
/* 02AC */ lbu    $a1, 0x0($s0)
/* 02B0 */ sw     $a3, 0x48($sp)
/* 02B4 */ jalr   $t9
/* 02B8 */ sw     $t0, 0x3C($sp)
/* 02BC */ lbu    $v1, 0x0($s0)
/* 02C0 */ lw     $gp, 0x18($sp)
/* 02C4 */ lw     $a0, 0x40($sp)
/* 02C8 */ sltiu  $at, $v1, 0x8
/* 02CC */ lw     $a3, 0x48($sp)
/* 02D0 */ beqz   $at, .L528
/* 02D4 */ lw     $t0, 0x3C($sp)
/* 02D8 */ lw     $at, GOT_ro($gp)
/* 02DC */ sll    $t7, $v1, 2
/* 02E0 */ addu   $at, $at, $t7
/* 02E4 */ lw     $t7, %lo(jtbl_38)($at)
/* 02E8 */ addu   $t7, $t7, $gp
/* 02EC */ jr     $t7
/* 02F0 */ nop
.L2F4:
/* 02F4 */ lw     $t9, GOT_bitTableGet($gp)
/* 02F8 */ lh     $a0, 0x18($t0)
/* 02FC */ jalr   $t9
/* 0300 */ nop
/* 0304 */ beqz   $v0, .L314
/* 0308 */ lw     $gp, 0x18($sp)
/* 030C */ addiu  $t8, $zero, 0x1
/* 0310 */ sb     $t8, 0x0($s0)
.L314:
/* 0314 */ b      .L528
/* 0318 */ lbu    $v1, 0x0($s0)
.L31C:
/* 031C */ lbu    $t9, 0x98($a3)
/* 0320 */ or     $v0, $zero, $zero
/* 0324 */ blezl  $t9, .L52C
/* 0328 */ addiu  $at, $zero, 0x1
/* 032C */ or     $v1, $a3, $zero
/* 0330 */ lbu    $t1, 0x8E($v1)
.L334:
/* 0334 */ addiu  $at, $zero, 0x1
/* 0338 */ addiu  $t2, $zero, 0x6
/* 033C */ bnel   $t1, $at, .L38C
/* 0340 */ lbu    $t3, 0x98($a3)
/* 0344 */ sb     $t2, 0x0($s0)
/* 0348 */ lh     $a0, 0x1A($t0)
/* 034C */ addiu  $at, $zero, -0x1
/* 0350 */ addiu  $a1, $zero, 0x1
/* 0354 */ beql   $a0, $at, .L38C
/* 0358 */ lbu    $t3, 0x98($a3)
/* 035C */ lw     $t9, GOT_bitTableSet($gp)
/* 0360 */ sw     $v0, 0x28($sp)
/* 0364 */ sw     $v1, 0x20($sp)
/* 0368 */ sw     $a3, 0x48($sp)
/* 036C */ jalr   $t9
/* 0370 */ sw     $t0, 0x3C($sp)
/* 0374 */ lw     $gp, 0x18($sp)
/* 0378 */ lw     $v0, 0x28($sp)
/* 037C */ lw     $v1, 0x20($sp)
/* 0380 */ lw     $a3, 0x48($sp)
/* 0384 */ lw     $t0, 0x3C($sp)
/* 0388 */ lbu    $t3, 0x98($a3)
.L38C:
/* 038C */ addiu  $v0, $v0, 0x1
/* 0390 */ addiu  $v1, $v1, 0x1
/* 0394 */ slt    $at, $v0, $t3
/* 0398 */ bnel   $at, $zero, .L334
/* 039C */ lbu    $t1, 0x8E($v1)
/* 03A0 */ b      .L528
/* 03A4 */ lbu    $v1, 0x0($s0)
.L3A8:
/* 03A8 */ lw     $t9, GOT_bitTableGet($gp)
/* 03AC */ lh     $a0, 0x22($t0)
/* 03B0 */ jalr   $t9
/* 03B4 */ nop
/* 03B8 */ beqz   $v0, .L3C8
/* 03BC */ lw     $gp, 0x18($sp)
/* 03C0 */ addiu  $t4, $zero, 0x7
/* 03C4 */ sb     $t4, 0x0($s0)
.L3C8:
/* 03C8 */ b      .L528
/* 03CC */ lbu    $v1, 0x0($s0)
.L3D0:
/* 03D0 */ lbu    $a0, 0x98($a3)
/* 03D4 */ or     $v0, $zero, $zero
/* 03D8 */ addiu  $a2, $zero, 0x2
/* 03DC */ blez   $a0, .L528
/* 03E0 */ addiu  $a1, $zero, 0x2
/* 03E4 */ or     $v1, $a3, $zero
.L3E8:
/* 03E8 */ lbu    $t5, 0x8E($v1)
/* 03EC */ addiu  $v0, $v0, 0x1
/* 03F0 */ bnel   $a1, $t5, .L404
/* 03F4 */ slt    $at, $v0, $a0
/* 03F8 */ sb     $a2, 0x0($s0)
/* 03FC */ lbu    $a0, 0x98($a3)
/* 0400 */ slt    $at, $v0, $a0
.L404:
/* 0404 */ bnez   $at, .L3E8
/* 0408 */ addiu  $v1, $v1, 0x1
/* 040C */ b      .L528
/* 0410 */ lbu    $v1, 0x0($s0)
.L414:
/* 0414 */ lw     $t9, GOT_objGetHit($gp)
/* 0418 */ or     $a1, $zero, $zero
/* 041C */ or     $a2, $zero, $zero
/* 0420 */ jalr   $t9
/* 0424 */ or     $a3, $zero, $zero
/* 0428 */ addiu  $at, $zero, 0x19
/* 042C */ bne    $v0, $at, .L43C
/* 0430 */ lw     $gp, 0x18($sp)
/* 0434 */ addiu  $t6, $zero, 0x4
/* 0438 */ sb     $t6, 0x0($s0)
.L43C:
/* 043C */ b      .L528
/* 0440 */ lbu    $v1, 0x0($s0)
.L444:
/* 0444 */ lw     $at, GOT_D_8008C958($gp)
/* 0448 */ lwc1   $f4, 0x4($s0)
/* 044C */ mtc1   $zero, $f10
/* 0450 */ lwc1   $f6, 0x0($at)
/* 0454 */ addiu  $t7, $zero, 0x5
/* 0458 */ sub.s  $f8, $f4, $f6
/* 045C */ swc1   $f8, 0x4($s0)
/* 0460 */ lwc1   $f16, 0x4($s0)
/* 0464 */ c.le.s $f16, $f10
/* 0468 */ nop
/* 046C */ bc1f   .L478
/* 0470 */ nop
/* 0474 */ sb     $t7, 0x0($s0)
.L478:
/* 0478 */ b      .L528
/* 047C */ lbu    $v1, 0x0($s0)
.L480:
/* 0480 */ lw     $t9, GOT_objFindTexture($gp)
/* 0484 */ or     $a1, $zero, $zero
/* 0488 */ or     $a2, $zero, $zero
/* 048C */ jalr   $t9
/* 0490 */ nop
/* 0494 */ beqz   $v0, .L4D4
/* 0498 */ lw     $gp, 0x18($sp)
/* 049C */ lw     $t9, GOT_D_8008C950($gp)
/* 04A0 */ lw     $t8, 0x0($v0)
/* 04A4 */ addiu  $t2, $zero, 0x3
/* 04A8 */ lbu    $t9, 0x0($t9)
/* 04AC */ sll    $t1, $t9, 3
/* 04B0 */ addu   $v1, $t8, $t1
/* 04B4 */ slti   $at, $v1, 0x101
/* 04B8 */ bnez   $at, .L4D0
/* 04BC */ lui    $at, 0x4448
/* 04C0 */ mtc1   $at, $f18
/* 04C4 */ addiu  $v1, $zero, 0x100
/* 04C8 */ sb     $t2, 0x0($s0)
/* 04CC */ swc1   $f18, 0x4($s0)
.L4D0:
/* 04D0 */ sw     $v1, 0x0($v0)
.L4D4:
/* 04D4 */ b      .L528
/* 04D8 */ lbu    $v1, 0x0($s0)
.L4DC:
/* 04DC */ lw     $t9, GOT_objFindTexture($gp)
/* 04E0 */ or     $a1, $zero, $zero
/* 04E4 */ or     $a2, $zero, $zero
/* 04E8 */ jalr   $t9
/* 04EC */ nop
/* 04F0 */ beqz   $v0, .L524
/* 04F4 */ lw     $gp, 0x18($sp)
/* 04F8 */ lw     $t4, GOT_D_8008C950($gp)
/* 04FC */ lw     $t3, 0x0($v0)
/* 0500 */ addiu  $a2, $zero, 0x2
/* 0504 */ lbu    $t4, 0x0($t4)
/* 0508 */ sll    $t5, $t4, 3
/* 050C */ subu   $v1, $t3, $t5
/* 0510 */ bgezl  $v1, .L524
/* 0514 */ sw     $v1, 0x0($v0)
/* 0518 */ or     $v1, $zero, $zero
/* 051C */ sb     $a2, 0x0($s0)
/* 0520 */ sw     $v1, 0x0($v0)
.L524:
/* 0524 */ lbu    $v1, 0x0($s0)
.L528:
/* 0528 */ addiu  $at, $zero, 0x1
.L52C:
/* 052C */ beq    $v1, $at, .L548
/* 0530 */ lw     $ra, 0x1C($sp)
/* 0534 */ addiu  $at, $zero, 0x7
/* 0538 */ beq    $v1, $at, .L548
/* 053C */ addiu  $at, $zero, 0x8
/* 0540 */ bne    $v1, $at, .L550
/* 0544 */ addiu  $v0, $zero, 0x1
.L548:
/* 0548 */ b      .L550
/* 054C */ or     $v0, $zero, $zero
.L550:
/* 0550 */ lw     $s0, 0x14($sp)
/* 0554 */ jr     $ra
/* 0558 */ addiu  $sp, $sp, 0x40
/* 055C */ nop

dll_rodata
ro_0:
    .asciz "control\n"
    .balign 4
    .asciz " PREMPT %i seqtime %i \n\n"
    .balign 4
ro_28:
    .asciz "override %d\n"
    .balign 4
jtbl_38:
    .gpword .L2F4
    .gpword .L31C
    .gpword .L414
    .gpword .L444
    .gpword .L480
    .gpword .L4DC
    .gpword .L3A8
    .gpword .L3D0
    .word 0x00000000
    .word 0x00000000
