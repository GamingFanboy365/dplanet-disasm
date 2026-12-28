# DLL 689 (id 0x81E0): DB_FlameSwitch (objects: DB_FlameSwitch)
# text 0x580, rodata 0x60, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DB_FlameSwitch_ctor
dll_dtor   DB_FlameSwitch_dtor
dll_export DB_FlameSwitch_setup  # 0
dll_export DB_FlameSwitch_control  # 1
dll_export DB_FlameSwitch_update  # 2
dll_export DB_FlameSwitch_print  # 3
dll_export DB_FlameSwitch_free  # 4
dll_export DB_FlameSwitch_getModelFlags  # 5
dll_export DB_FlameSwitch_getStateSize  # 6
dll_header_end

dll_got
got_import objFindTexture, 0x10
got_import objAddObjectType, 0x14
got_import bitTableGet, 0x18
got_import objHitsOn, 0x1C
got_import objGetHit, 0x20
got_import bitTableSet, 0x24
got_import objGetSidekick, 0x28
got_import objGetPlayer, 0x2C
got_import vec3fDistanceSquared, 0x30
got_import D_8008C950, 0x34
got_import objDrawModel, 0x38
got_import objFreeObjectType, 0x3C
dll_gp_relocs
    .word DB_FlameSwitch_setup
    .word DB_FlameSwitch_control
    .word DB_FlameSwitch_print
    .word DB_FlameSwitch_free
    .word DB_FlameSwitch_animateTexture
dll_data_relocs
dll_got_end

dll_text

glabel DB_FlameSwitch_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DB_FlameSwitch_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DB_FlameSwitch_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x2C($sp)
/* 003C */ sw     $a2, 0x30($sp)
/* 0040 */ lw     $t9, GOT_objFindTexture($gp)
/* 0044 */ lw     $t6, 0xB8($s0)
/* 0048 */ or     $a0, $s0, $zero
/* 004C */ or     $a1, $zero, $zero
/* 0050 */ or     $a2, $zero, $zero
/* 0054 */ jalr   $t9
/* 0058 */ sw     $t6, 0x20($sp)
/* 005C */ beqz   $v0, .L68
/* 0060 */ lw     $gp, 0x18($sp)
/* 0064 */ sw     $zero, 0x0($v0)
.L68:
/* 0068 */ lw     $t7, 0x2C($sp)
/* 006C */ or     $a0, $s0, $zero
/* 0070 */ addiu  $a1, $zero, 0x33
/* 0074 */ lb     $t8, 0x18($t7)
/* 0078 */ sll    $t9, $t8, 8
/* 007C */ sh     $t9, 0x0($s0)
/* 0080 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0084 */ jalr   $t9
/* 0088 */ nop
/* 008C */ lw     $t0, 0x30($sp)
/* 0090 */ lw     $gp, 0x18($sp)
/* 0094 */ bnez   $t0, .LD4
/* 0098 */ nop
/* 009C */ lw     $t9, GOT_bitTableGet($gp)
/* 00A0 */ addiu  $a0, $zero, 0x83E
/* 00A4 */ jalr   $t9
/* 00A8 */ nop
/* 00AC */ beqz   $v0, .LD4
/* 00B0 */ lw     $gp, 0x18($sp)
/* 00B4 */ lw     $t1, 0x2C($sp)
/* 00B8 */ lwc1   $f4, 0x10($s0)
/* 00BC */ lh     $t2, 0x1C($t1)
/* 00C0 */ mtc1   $t2, $f6
/* 00C4 */ nop
/* 00C8 */ cvt.s.w $f8, $f6
/* 00CC */ add.s  $f10, $f4, $f8
/* 00D0 */ swc1   $f10, 0x10($s0)
.LD4:
/* 00D4 */ lw     $t9, GOT_bitTableGet($gp)
/* 00D8 */ addiu  $a0, $zero, 0x83E
/* 00DC */ jalr   $t9
/* 00E0 */ nop
/* 00E4 */ lw     $v1, 0x20($sp)
/* 00E8 */ sltiu  $t4, $v0, 0x1
/* 00EC */ sll    $t5, $t4, 5
/* 00F0 */ lbu    $t7, 0x5($v1)
/* 00F4 */ lw     $gp, 0x18($sp)
/* 00F8 */ andi   $t6, $t5, 0x20
/* 00FC */ andi   $t8, $t7, 0xFFDF
/* 0100 */ or     $t9, $t6, $t8
/* 0104 */ sb     $t9, 0x5($v1)
/* 0108 */ lw     $t9, GOT_objHitsOn($gp)
/* 010C */ or     $a0, $s0, $zero
/* 0110 */ jalr   $t9
/* 0114 */ nop
/* 0118 */ lw     $gp, 0x18($sp)
/* 011C */ lw     $ra, 0x1C($sp)
/* 0120 */ lw     $s0, 0x14($sp)
/* 0124 */ addiu  $sp, $sp, 0x28
/* 0128 */ jr     $ra
/* 012C */ nop

# export 1
glabel DB_FlameSwitch_control
/* 0130 */ lui    $gp, 0x0
/* 0134 */ ori    $gp, $gp, 0x0
/* 0138 */ nop
/* 013C */ addiu  $sp, $sp, -0x38
/* 0140 */ sw     $ra, 0x24($sp)
/* 0144 */ sw     $gp, 0x20($sp)
/* 0148 */ sw     $s0, 0x1C($sp)
/* 014C */ sw     $a0, 0x38($sp)
/* 0150 */ lw     $t6, 0x38($sp)
/* 0154 */ lw     $t7, 0x4C($t6)
/* 0158 */ sw     $t7, 0x30($sp)
/* 015C */ lw     $s0, 0xB8($t6)
/* 0160 */ lw     $v0, 0x4($s0)
/* 0164 */ sll    $t8, $v0, 10
/* 0168 */ srl    $t9, $t8, 31
/* 016C */ beqz   $t9, .L1A8
/* 0170 */ sll    $t8, $v0, 9
/* 0174 */ lw     $t9, GOT_bitTableGet($gp)
/* 0178 */ addiu  $a0, $zero, 0x83E
/* 017C */ jalr   $t9
/* 0180 */ nop
/* 0184 */ lbu    $t4, 0x5($s0)
/* 0188 */ sltiu  $t1, $v0, 0x1
/* 018C */ sll    $t2, $t1, 5
/* 0190 */ andi   $t3, $t2, 0x20
/* 0194 */ andi   $t5, $t4, 0xFFDF
/* 0198 */ or     $t7, $t3, $t5
/* 019C */ lw     $gp, 0x20($sp)
/* 01A0 */ b      .L378
/* 01A4 */ sb     $t7, 0x5($s0)
.L1A8:
/* 01A8 */ bltz   $t8, .L2D4
/* 01AC */ lw     $a0, 0x38($sp)
/* 01B0 */ lw     $t9, GOT_objGetHit($gp)
/* 01B4 */ or     $a1, $zero, $zero
/* 01B8 */ or     $a2, $zero, $zero
/* 01BC */ jalr   $t9
/* 01C0 */ or     $a3, $zero, $zero
/* 01C4 */ addiu  $at, $zero, 0x1A
/* 01C8 */ bne    $v0, $at, .L23C
/* 01CC */ lw     $gp, 0x20($sp)
/* 01D0 */ lw     $t9, 0x30($sp)
/* 01D4 */ addiu  $a1, $zero, 0x1
/* 01D8 */ lh     $a0, 0x1E($t9)
/* 01DC */ lw     $t9, GOT_bitTableSet($gp)
/* 01E0 */ jalr   $t9
/* 01E4 */ nop
/* 01E8 */ lw     $gp, 0x20($sp)
/* 01EC */ lw     $a0, 0x38($sp)
/* 01F0 */ or     $a1, $zero, $zero
/* 01F4 */ lw     $t9, GOT_objFindTexture($gp)
/* 01F8 */ or     $a2, $zero, $zero
/* 01FC */ jalr   $t9
/* 0200 */ nop
/* 0204 */ beqz   $v0, .L214
/* 0208 */ lw     $gp, 0x20($sp)
/* 020C */ addiu  $t0, $zero, 0x1
/* 0210 */ sw     $t0, 0x0($v0)
.L214:
/* 0214 */ lw     $t1, 0x30($sp)
/* 0218 */ lbu    $t3, 0x5($s0)
/* 021C */ addiu  $t9, $zero, 0x1
/* 0220 */ lb     $t2, 0x19($t1)
/* 0224 */ ori    $t6, $t3, 0x40
/* 0228 */ sb     $t6, 0x5($s0)
/* 022C */ ori    $t8, $t6, 0x80
/* 0230 */ sb     $t8, 0x5($s0)
/* 0234 */ sb     $t9, 0x4($s0)
/* 0238 */ sw     $t2, 0x0($s0)
.L23C:
/* 023C */ lw     $t9, GOT_objGetSidekick($gp)
/* 0240 */ jalr   $t9
/* 0244 */ nop
/* 0248 */ beqz   $v0, .L334
/* 024C */ lw     $gp, 0x20($sp)
/* 0250 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0254 */ sw     $v0, 0x2C($sp)
/* 0258 */ jalr   $t9
/* 025C */ nop
/* 0260 */ lw     $gp, 0x20($sp)
/* 0264 */ lw     $a0, 0x38($sp)
/* 0268 */ addiu  $a1, $v0, 0x18
/* 026C */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 0270 */ addiu  $a0, $a0, 0x18
/* 0274 */ jalr   $t9
/* 0278 */ nop
/* 027C */ lw     $t0, 0x30($sp)
/* 0280 */ lw     $gp, 0x20($sp)
/* 0284 */ lw     $a2, 0x2C($sp)
/* 0288 */ lh     $v0, 0x1C($t0)
/* 028C */ multu  $v0, $v0
/* 0290 */ mflo   $t1
/* 0294 */ mtc1   $t1, $f4
/* 0298 */ nop
/* 029C */ cvt.s.w $f6, $f4
/* 02A0 */ c.le.s $f0, $f6
/* 02A4 */ nop
/* 02A8 */ bc1fl  .L338
/* 02AC */ lb     $t4, 0x5($s0)
/* 02B0 */ lw     $t2, 0x68($a2)
/* 02B4 */ or     $a0, $a2, $zero
/* 02B8 */ addiu  $a1, $zero, 0x4
/* 02BC */ lw     $t4, 0x0($t2)
/* 02C0 */ lw     $t9, 0x3C($t4)
/* 02C4 */ jalr   $t9
/* 02C8 */ nop
/* 02CC */ b      .L334
/* 02D0 */ lw     $gp, 0x20($sp)
.L2D4:
/* 02D4 */ lw     $v0, 0x0($s0)
/* 02D8 */ beql   $v0, $zero, .L338
/* 02DC */ lb     $t4, 0x5($s0)
/* 02E0 */ lw     $v1, GOT_D_8008C950($gp)
/* 02E4 */ lbu    $v1, 0x0($v1)
/* 02E8 */ slt    $at, $v1, $v0
/* 02EC */ bnez   $at, .L330
/* 02F0 */ subu   $t1, $v0, $v1
/* 02F4 */ lw     $t9, GOT_objFindTexture($gp)
/* 02F8 */ lw     $a0, 0x38($sp)
/* 02FC */ or     $a1, $zero, $zero
/* 0300 */ jalr   $t9
/* 0304 */ or     $a2, $zero, $zero
/* 0308 */ beqz   $v0, .L318
/* 030C */ lw     $gp, 0x20($sp)
/* 0310 */ addiu  $t3, $zero, 0xFF
/* 0314 */ sw     $t3, 0x0($v0)
.L318:
/* 0318 */ lbu    $t5, 0x5($s0)
/* 031C */ andi   $t8, $t5, 0xFFBF
/* 0320 */ sb     $t8, 0x5($s0)
/* 0324 */ ori    $t0, $t8, 0x80
/* 0328 */ b      .L334
/* 032C */ sb     $t0, 0x5($s0)
.L330:
/* 0330 */ sw     $t1, 0x0($s0)
.L334:
/* 0334 */ lb     $t4, 0x5($s0)
.L338:
/* 0338 */ lw     $a0, 0x38($sp)
/* 033C */ bgezl  $t4, .L37C
/* 0340 */ lw     $ra, 0x24($sp)
/* 0344 */ addiu  $t9, $s0, 0x4
/* 0348 */ sw     $t9, 0x10($sp)
/* 034C */ lw     $t9, GOT_text($gp)
/* 0350 */ or     $a1, $zero, $zero
/* 0354 */ addiu  $a2, $zero, 0x1
/* 0358 */ addiu  $t9, $t9, %lo(DB_FlameSwitch_animateTexture)
/* 035C */ jalr   $t9
/* 0360 */ or     $a3, $zero, $zero
/* 0364 */ beqz   $v0, .L378
/* 0368 */ lw     $gp, 0x20($sp)
/* 036C */ lbu    $t3, 0x5($s0)
/* 0370 */ andi   $t5, $t3, 0xFF7F
/* 0374 */ sb     $t5, 0x5($s0)
.L378:
/* 0378 */ lw     $ra, 0x24($sp)
.L37C:
/* 037C */ lw     $s0, 0x1C($sp)
/* 0380 */ addiu  $sp, $sp, 0x38
/* 0384 */ jr     $ra
/* 0388 */ nop

# export 2
glabel DB_FlameSwitch_update
/* 038C */ sw     $a0, 0x0($sp)
/* 0390 */ jr     $ra
/* 0394 */ nop

# export 3
glabel DB_FlameSwitch_print
/* 0398 */ lui    $gp, 0x0
/* 039C */ ori    $gp, $gp, 0x0
/* 03A0 */ nop
/* 03A4 */ addiu  $sp, $sp, -0x28
/* 03A8 */ sw     $ra, 0x24($sp)
/* 03AC */ sw     $gp, 0x20($sp)
/* 03B0 */ lb     $t6, 0x3F($sp)
/* 03B4 */ lw     $v0, 0xB8($a0)
/* 03B8 */ beql   $t6, $zero, .L3F8
/* 03BC */ lw     $ra, 0x24($sp)
/* 03C0 */ lw     $t7, 0x4($v0)
/* 03C4 */ lw     $t0, 0x38($sp)
/* 03C8 */ lui    $at, 0x3F80
/* 03CC */ sll    $t8, $t7, 10
/* 03D0 */ srl    $t9, $t8, 31
/* 03D4 */ bnel   $t9, $zero, .L3F8
/* 03D8 */ lw     $ra, 0x24($sp)
/* 03DC */ lw     $t9, GOT_objDrawModel($gp)
/* 03E0 */ mtc1   $at, $f18
/* 03E4 */ sw     $t0, 0x10($sp)
/* 03E8 */ jalr   $t9
/* 03EC */ swc1   $f18, 0x14($sp)
/* 03F0 */ lw     $gp, 0x20($sp)
/* 03F4 */ lw     $ra, 0x24($sp)
.L3F8:
/* 03F8 */ addiu  $sp, $sp, 0x28
/* 03FC */ jr     $ra
/* 0400 */ nop

# export 4
glabel DB_FlameSwitch_free
/* 0404 */ lui    $gp, 0x0
/* 0408 */ ori    $gp, $gp, 0x0
/* 040C */ nop
/* 0410 */ addiu  $sp, $sp, -0x20
/* 0414 */ sw     $ra, 0x1C($sp)
/* 0418 */ sw     $gp, 0x18($sp)
/* 041C */ sw     $a1, 0x24($sp)
/* 0420 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0424 */ addiu  $a1, $zero, 0x33
/* 0428 */ jalr   $t9
/* 042C */ nop
/* 0430 */ lw     $gp, 0x18($sp)
/* 0434 */ lw     $ra, 0x1C($sp)
/* 0438 */ addiu  $sp, $sp, 0x20
/* 043C */ jr     $ra
/* 0440 */ nop

# export 5
glabel DB_FlameSwitch_getModelFlags
/* 0444 */ sw     $a0, 0x0($sp)
/* 0448 */ or     $v0, $zero, $zero
/* 044C */ jr     $ra
/* 0450 */ nop

# export 6
glabel DB_FlameSwitch_getStateSize
/* 0454 */ sw     $a0, 0x0($sp)
/* 0458 */ sw     $a1, 0x4($sp)
/* 045C */ addiu  $v0, $zero, 0x8
/* 0460 */ jr     $ra
/* 0464 */ nop

# steps the texture frame by 6 per tick between two values; turns the direction and gives 1 at the end
glabel DB_FlameSwitch_animateTexture
/* 0468 */ lui    $gp, 0x0
/* 046C */ ori    $gp, $gp, 0x0
/* 0470 */ nop
/* 0474 */ addiu  $sp, $sp, -0x30
/* 0478 */ sw     $s0, 0x14($sp)
/* 047C */ or     $s0, $a2, $zero
/* 0480 */ sw     $ra, 0x1C($sp)
/* 0484 */ sw     $gp, 0x18($sp)
/* 0488 */ lw     $t9, GOT_objFindTexture($gp)
/* 048C */ or     $a2, $zero, $zero
/* 0490 */ sw     $a3, 0x3C($sp)
/* 0494 */ jalr   $t9
/* 0498 */ sw     $zero, 0x24($sp)
/* 049C */ lw     $gp, 0x18($sp)
/* 04A0 */ lw     $a3, 0x3C($sp)
/* 04A4 */ beqz   $v0, .L560
/* 04A8 */ lw     $t0, 0x24($sp)
/* 04AC */ lw     $a2, 0x40($sp)
/* 04B0 */ sll    $t7, $s0, 8
/* 04B4 */ sll    $t6, $a3, 8
/* 04B8 */ lb     $a1, 0x0($a2)
/* 04BC */ or     $s0, $t7, $zero
/* 04C0 */ or     $a3, $t6, $zero
/* 04C4 */ blez   $a1, .L518
/* 04C8 */ sll    $t2, $s0, 8
/* 04CC */ lw     $t8, GOT_D_8008C950($gp)
/* 04D0 */ lw     $v1, 0x0($v0)
/* 04D4 */ lbu    $t8, 0x0($t8)
/* 04D8 */ slt    $at, $t7, $v1
/* 04DC */ sll    $t9, $t8, 2
/* 04E0 */ subu   $t9, $t9, $t8
/* 04E4 */ sll    $t9, $t9, 1
/* 04E8 */ bnez   $at, .L504
/* 04EC */ addu   $a0, $v1, $t9
/* 04F0 */ slt    $at, $a0, $t7
/* 04F4 */ bnez   $at, .L504
/* 04F8 */ negu   $t1, $a1
/* 04FC */ sb     $t1, 0x0($a2)
/* 0500 */ addiu  $t0, $zero, 0x1
.L504:
/* 0504 */ slt    $at, $t2, $a0
/* 0508 */ beql   $at, $zero, .L560
/* 050C */ sw     $a0, 0x0($v0)
/* 0510 */ b      .L55C
/* 0514 */ or     $a0, $zero, $zero
.L518:
/* 0518 */ lw     $t3, GOT_D_8008C950($gp)
/* 051C */ lw     $v1, 0x0($v0)
/* 0520 */ lbu    $t3, 0x0($t3)
/* 0524 */ slt    $at, $v1, $a3
/* 0528 */ sll    $t4, $t3, 2
/* 052C */ subu   $t4, $t4, $t3
/* 0530 */ sll    $t4, $t4, 1
/* 0534 */ bnez   $at, .L550
/* 0538 */ subu   $a0, $v1, $t4
/* 053C */ slt    $at, $a3, $a0
/* 0540 */ bnez   $at, .L550
/* 0544 */ negu   $t5, $a1
/* 0548 */ sb     $t5, 0x0($a2)
/* 054C */ addiu  $t0, $zero, 0x1
.L550:
/* 0550 */ bgezl  $a0, .L560
/* 0554 */ sw     $a0, 0x0($v0)
/* 0558 */ sll    $a0, $s0, 8
.L55C:
/* 055C */ sw     $a0, 0x0($v0)
.L560:
/* 0560 */ or     $v0, $t0, $zero
/* 0564 */ lw     $ra, 0x1C($sp)
/* 0568 */ lw     $s0, 0x14($sp)
/* 056C */ addiu  $sp, $sp, 0x30
/* 0570 */ jr     $ra
/* 0574 */ nop
/* 0578 */ nop
/* 057C */ nop

dll_rodata
ro_0:
    .asciz " Tricky Has Hit Me AAAgh "
    .balign 4
    .asciz " Sending it backward %i \n"
    .balign 4
    .asciz " Frame %i  fract %i fr %i\n"
    .balign 4
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
