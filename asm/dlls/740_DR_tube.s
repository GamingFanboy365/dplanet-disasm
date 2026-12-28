# DLL 740 (id 0x8213): DR_tube (objects: DR_tube)
# text 0x620, rodata 0x10, data 0x20, bss 0x10
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DR_tube_ctor
dll_dtor   DR_tube_dtor
dll_export DR_tube_setup  # 0
dll_export DR_tube_control  # 1
dll_export DR_tube_update  # 2
dll_export DR_tube_print  # 3
dll_export DR_tube_free  # 4
dll_export DR_tube_getModelFlags  # 5
dll_export DR_tube_getStateSize  # 6
dll_header_end

dll_got
got_import objFindTexture, 0x10
got_import bitTableGet, 0x14
got_import gDLL_amsfx, 0x18
got_import objSetAnim, 0x1C
got_import D_8008C958, 0x20
got_import objAdvanceAnim, 0x24
got_import bitTableSet, 0x28
got_import objDrawModel, 0x2C
got_import func_80060B20, 0x30
got_import D_8008C950, 0x34
dll_gp_relocs
    .word DR_tube_setup
    .word DR_tube_control
    .word DR_tube_print
    .word DR_tube_animateTextures
    .word DR_tube_scrollTexture
    .word DR_tube_resetTexture
    .word DR_tube_readBits
dll_data_relocs
dll_got_end

dll_text

glabel DR_tube_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DR_tube_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DR_tube_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x40
/* 0028 */ sw     $s2, 0x30($sp)
/* 002C */ sw     $s1, 0x2C($sp)
/* 0030 */ or     $s1, $a1, $zero
/* 0034 */ or     $s2, $a0, $zero
/* 0038 */ sw     $ra, 0x3C($sp)
/* 003C */ sw     $gp, 0x38($sp)
/* 0040 */ sw     $s3, 0x34($sp)
/* 0044 */ sw     $s0, 0x28($sp)
/* 0048 */ sw     $a2, 0x48($sp)
/* 004C */ lw     $s3, 0xB8($s2)
/* 0050 */ lb     $t7, 0x19($s1)
/* 0054 */ lw     $t6, GOT_data($gp)
/* 0058 */ lbu    $t0, 0x9($s3)
/* 005C */ sll    $t9, $t7, 4
/* 0060 */ addiu  $t6, $t6, %lo(data_0)
/* 0064 */ andi   $t1, $t0, 0xFF0F
/* 0068 */ or     $t2, $t9, $t1
/* 006C */ andi   $t3, $t2, 0xFF
/* 0070 */ srl    $t4, $t3, 4
/* 0074 */ lw     $t9, GOT_text($gp)
/* 0078 */ sll    $t5, $t4, 2
/* 007C */ subu   $t5, $t5, $t4
/* 0080 */ sll    $t5, $t5, 1
/* 0084 */ addu   $a0, $t5, $t6
/* 0088 */ addiu  $t9, $t9, %lo(DR_tube_readBits)
/* 008C */ sb     $t2, 0x9($s3)
/* 0090 */ jalr   $t9
/* 0094 */ sw     $a0, 0x0($s3)
/* 0098 */ lw     $gp, 0x38($sp)
/* 009C */ sb     $v0, 0x8($s3)
/* 00A0 */ lb     $t7, 0x18($s1)
/* 00A4 */ addiu  $s1, $zero, 0x3
/* 00A8 */ or     $s0, $zero, $zero
/* 00AC */ sll    $t8, $t7, 8
/* 00B0 */ sh     $t8, 0x0($s2)
.LB4:
/* 00B4 */ lw     $t9, GOT_objFindTexture($gp)
/* 00B8 */ or     $a0, $s2, $zero
/* 00BC */ or     $a1, $s0, $zero
/* 00C0 */ jalr   $t9
/* 00C4 */ or     $a2, $zero, $zero
/* 00C8 */ beqz   $v0, .LD4
/* 00CC */ lw     $gp, 0x38($sp)
/* 00D0 */ sw     $zero, 0x0($v0)
.LD4:
/* 00D4 */ addiu  $s0, $s0, 0x1
/* 00D8 */ bne    $s0, $s1, .LB4
/* 00DC */ nop
/* 00E0 */ lw     $t9, GOT_bitTableGet($gp)
/* 00E4 */ addiu  $a0, $zero, 0x5FF
/* 00E8 */ jalr   $t9
/* 00EC */ nop
/* 00F0 */ lw     $gp, 0x38($sp)
/* 00F4 */ andi   $t0, $v0, 0xFF
/* 00F8 */ lw     $v1, GOT_bss($gp)
/* 00FC */ addiu  $v1, $v1, %lo(bss_0)
/* 0100 */ beqz   $t0, .L140
/* 0104 */ sb     $v0, 0x0($v1)
/* 0108 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 010C */ sw     $zero, 0x10($sp)
/* 0110 */ sw     $zero, 0x14($sp)
/* 0114 */ lw     $t9, 0x0($t9)
/* 0118 */ sw     $zero, 0x18($sp)
/* 011C */ or     $a0, $s2, $zero
/* 0120 */ lw     $t1, 0x0($t9)
/* 0124 */ addiu  $a1, $zero, 0x8DC
/* 0128 */ addiu  $a2, $zero, 0x7F
/* 012C */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0130 */ addiu  $a3, $s3, 0x4
/* 0134 */ jalr   $t9
/* 0138 */ nop
/* 013C */ lw     $gp, 0x38($sp)
.L140:
/* 0140 */ lw     $ra, 0x3C($sp)
/* 0144 */ lw     $s0, 0x28($sp)
/* 0148 */ lw     $s1, 0x2C($sp)
/* 014C */ lw     $s2, 0x30($sp)
/* 0150 */ lw     $s3, 0x34($sp)
/* 0154 */ jr     $ra
/* 0158 */ addiu  $sp, $sp, 0x40

# export 1
glabel DR_tube_control
/* 015C */ lui    $gp, 0x0
/* 0160 */ ori    $gp, $gp, 0x0
/* 0164 */ nop
/* 0168 */ addiu  $sp, $sp, -0x48
/* 016C */ sw     $s1, 0x2C($sp)
/* 0170 */ or     $s1, $a0, $zero
/* 0174 */ sw     $ra, 0x34($sp)
/* 0178 */ sw     $gp, 0x30($sp)
/* 017C */ sw     $s0, 0x28($sp)
/* 0180 */ lw     $t6, GOT_bss($gp)
/* 0184 */ lw     $s0, 0xB8($s1)
/* 0188 */ lbu    $t6, %lo(bss_0)($t6)
/* 018C */ beql   $t6, $zero, .L204
/* 0190 */ lbu    $t8, 0x8($s0)
/* 0194 */ lh     $t7, 0xA0($s1)
/* 0198 */ or     $a0, $s1, $zero
/* 019C */ beqz   $t7, .L1BC
/* 01A0 */ nop
/* 01A4 */ lw     $t9, GOT_objSetAnim($gp)
/* 01A8 */ or     $a1, $zero, $zero
/* 01AC */ addiu  $a2, $zero, 0x0
/* 01B0 */ jalr   $t9
/* 01B4 */ or     $a3, $zero, $zero
/* 01B8 */ lw     $gp, 0x30($sp)
.L1BC:
/* 01BC */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 01C0 */ lw     $a2, GOT_D_8008C958($gp)
/* 01C4 */ lui    $a1, 0x3C23
/* 01C8 */ ori    $a1, $a1, 0xD70A
/* 01CC */ or     $a0, $s1, $zero
/* 01D0 */ or     $a3, $zero, $zero
/* 01D4 */ jalr   $t9
/* 01D8 */ lw     $a2, 0x0($a2)
/* 01DC */ lw     $gp, 0x30($sp)
/* 01E0 */ or     $a0, $s1, $zero
/* 01E4 */ addiu  $a1, $zero, 0x7
/* 01E8 */ lw     $t9, GOT_text($gp)
/* 01EC */ addiu  $t9, $t9, %lo(DR_tube_animateTextures)
/* 01F0 */ jalr   $t9
/* 01F4 */ nop
/* 01F8 */ b      .L288
/* 01FC */ lw     $gp, 0x30($sp)
/* 0200 */ lbu    $t8, 0x8($s0)
.L204:
/* 0204 */ beqz   $t8, .L250
/* 0208 */ nop
/* 020C */ lw     $t9, 0x4($s0)
/* 0210 */ bnez   $t9, .L250
/* 0214 */ nop
/* 0218 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 021C */ sw     $zero, 0x10($sp)
/* 0220 */ sw     $zero, 0x14($sp)
/* 0224 */ lw     $t0, 0x0($t0)
/* 0228 */ sw     $zero, 0x18($sp)
/* 022C */ or     $a0, $s1, $zero
/* 0230 */ lw     $t1, 0x0($t0)
/* 0234 */ addiu  $a1, $zero, 0x8DB
/* 0238 */ addiu  $a2, $zero, 0x7F
/* 023C */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0240 */ addiu  $a3, $s0, 0x4
/* 0244 */ jalr   $t9
/* 0248 */ nop
/* 024C */ lw     $gp, 0x30($sp)
.L250:
/* 0250 */ lw     $t9, GOT_text($gp)
/* 0254 */ lw     $a0, 0x0($s0)
/* 0258 */ addiu  $t9, $t9, %lo(DR_tube_readBits)
/* 025C */ jalr   $t9
/* 0260 */ nop
/* 0264 */ lw     $gp, 0x30($sp)
/* 0268 */ sb     $v0, 0x8($s0)
/* 026C */ or     $a0, $s1, $zero
/* 0270 */ lw     $t9, GOT_text($gp)
/* 0274 */ andi   $a1, $v0, 0xFF
/* 0278 */ addiu  $t9, $t9, %lo(DR_tube_animateTextures)
/* 027C */ jalr   $t9
/* 0280 */ nop
/* 0284 */ lw     $gp, 0x30($sp)
.L288:
/* 0288 */ lbu    $t2, 0x9($s0)
/* 028C */ srl    $t3, $t2, 4
/* 0290 */ bnel   $t3, $zero, .L354
/* 0294 */ lw     $ra, 0x34($sp)
/* 0298 */ lw     $t4, GOT_bss($gp)
/* 029C */ lbu    $t4, %lo(bss_0)($t4)
/* 02A0 */ bnel   $t4, $zero, .L354
/* 02A4 */ lw     $ra, 0x34($sp)
/* 02A8 */ lw     $t9, GOT_text($gp)
/* 02AC */ lw     $a0, GOT_data($gp)
/* 02B0 */ addiu  $t9, $t9, %lo(DR_tube_readBits)
/* 02B4 */ jalr   $t9
/* 02B8 */ addiu  $a0, $a0, %lo(data_14)
/* 02BC */ slti   $at, $v0, 0x7
/* 02C0 */ bnez   $at, .L350
/* 02C4 */ lw     $gp, 0x30($sp)
/* 02C8 */ lw     $t9, GOT_bitTableSet($gp)
/* 02CC */ addiu  $t5, $s0, 0x4
/* 02D0 */ sw     $t5, 0x3C($sp)
/* 02D4 */ addiu  $a0, $zero, 0x5FF
/* 02D8 */ jalr   $t9
/* 02DC */ addiu  $a1, $zero, 0x1
/* 02E0 */ lw     $gp, 0x30($sp)
/* 02E4 */ addiu  $t6, $zero, 0x1
/* 02E8 */ lw     $at, GOT_bss($gp)
/* 02EC */ sb     $t6, %lo(bss_0)($at)
/* 02F0 */ lw     $a0, 0x4($s0)
/* 02F4 */ beqz   $a0, .L318
/* 02F8 */ nop
/* 02FC */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0300 */ lw     $t7, 0x0($t7)
/* 0304 */ lw     $t8, 0x0($t7)
/* 0308 */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 030C */ jalr   $t9
/* 0310 */ nop
/* 0314 */ lw     $gp, 0x30($sp)
.L318:
/* 0318 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 031C */ sw     $zero, 0x10($sp)
/* 0320 */ sw     $zero, 0x14($sp)
/* 0324 */ lw     $t0, 0x0($t0)
/* 0328 */ sw     $zero, 0x18($sp)
/* 032C */ or     $a0, $s1, $zero
/* 0330 */ lw     $t1, 0x0($t0)
/* 0334 */ addiu  $a1, $zero, 0x8DC
/* 0338 */ addiu  $a2, $zero, 0x7F
/* 033C */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0340 */ lw     $a3, 0x3C($sp)
/* 0344 */ jalr   $t9
/* 0348 */ nop
/* 034C */ lw     $gp, 0x30($sp)
.L350:
/* 0350 */ lw     $ra, 0x34($sp)
.L354:
/* 0354 */ lw     $s0, 0x28($sp)
/* 0358 */ lw     $s1, 0x2C($sp)
/* 035C */ jr     $ra
/* 0360 */ addiu  $sp, $sp, 0x48

# export 2
glabel DR_tube_update
/* 0364 */ sw     $a0, 0x0($sp)
/* 0368 */ jr     $ra
/* 036C */ nop

# export 3
glabel DR_tube_print
/* 0370 */ lui    $gp, 0x0
/* 0374 */ ori    $gp, $gp, 0x0
/* 0378 */ nop
/* 037C */ addiu  $sp, $sp, -0x28
/* 0380 */ sw     $ra, 0x24($sp)
/* 0384 */ sw     $gp, 0x20($sp)
/* 0388 */ lb     $t6, 0x3F($sp)
/* 038C */ lw     $t7, 0x38($sp)
/* 0390 */ lui    $at, 0x3F80
/* 0394 */ beql   $t6, $zero, .L3B8
/* 0398 */ lw     $ra, 0x24($sp)
/* 039C */ lw     $t9, GOT_objDrawModel($gp)
/* 03A0 */ mtc1   $at, $f18
/* 03A4 */ sw     $t7, 0x10($sp)
/* 03A8 */ jalr   $t9
/* 03AC */ swc1   $f18, 0x14($sp)
/* 03B0 */ lw     $gp, 0x20($sp)
/* 03B4 */ lw     $ra, 0x24($sp)
.L3B8:
/* 03B8 */ addiu  $sp, $sp, 0x28
/* 03BC */ jr     $ra
/* 03C0 */ nop

# export 4
glabel DR_tube_free
/* 03C4 */ sw     $a0, 0x0($sp)
/* 03C8 */ sw     $a1, 0x4($sp)
/* 03CC */ jr     $ra
/* 03D0 */ nop

# export 5
glabel DR_tube_getModelFlags
/* 03D4 */ sw     $a0, 0x0($sp)
/* 03D8 */ or     $v0, $zero, $zero
/* 03DC */ jr     $ra
/* 03E0 */ nop

# export 6
glabel DR_tube_getStateSize
/* 03E4 */ sw     $a0, 0x0($sp)
/* 03E8 */ sw     $a1, 0x4($sp)
/* 03EC */ addiu  $v0, $zero, 0xC
/* 03F0 */ jr     $ra
/* 03F4 */ nop

# for each of three bits: moves its texture on or resets it
glabel DR_tube_animateTextures
/* 03F8 */ lui    $gp, 0x0
/* 03FC */ ori    $gp, $gp, 0x0
/* 0400 */ nop
/* 0404 */ addiu  $sp, $sp, -0x30
/* 0408 */ sw     $s1, 0x1C($sp)
/* 040C */ sw     $a1, 0x34($sp)
/* 0410 */ andi   $t6, $a1, 0xFF
/* 0414 */ or     $a1, $t6, $zero
/* 0418 */ or     $s1, $a0, $zero
/* 041C */ sw     $ra, 0x2C($sp)
/* 0420 */ sw     $gp, 0x28($sp)
/* 0424 */ sw     $s3, 0x24($sp)
/* 0428 */ sw     $s2, 0x20($sp)
/* 042C */ sw     $s0, 0x18($sp)
/* 0430 */ beqz   $a1, .L49C
/* 0434 */ or     $s0, $zero, $zero
/* 0438 */ or     $s2, $a1, $zero
/* 043C */ addiu  $s3, $zero, 0x3
/* 0440 */ addiu  $t7, $zero, 0x1
.L444:
/* 0444 */ sllv   $t8, $t7, $s0
/* 0448 */ and    $t9, $s2, $t8
/* 044C */ beqz   $t9, .L474
/* 0450 */ nop
/* 0454 */ lw     $t9, GOT_text($gp)
/* 0458 */ or     $a0, $s1, $zero
/* 045C */ or     $a1, $s0, $zero
/* 0460 */ addiu  $t9, $t9, %lo(DR_tube_scrollTexture)
/* 0464 */ jalr   $t9
/* 0468 */ nop
/* 046C */ b      .L490
/* 0470 */ lw     $gp, 0x28($sp)
.L474:
/* 0474 */ lw     $t9, GOT_text($gp)
/* 0478 */ or     $a0, $s1, $zero
/* 047C */ or     $a1, $s0, $zero
/* 0480 */ addiu  $t9, $t9, %lo(DR_tube_resetTexture)
/* 0484 */ jalr   $t9
/* 0488 */ nop
/* 048C */ lw     $gp, 0x28($sp)
.L490:
/* 0490 */ addiu  $s0, $s0, 0x1
/* 0494 */ bnel   $s0, $s3, .L444
/* 0498 */ addiu  $t7, $zero, 0x1
.L49C:
/* 049C */ lw     $ra, 0x2C($sp)
/* 04A0 */ lw     $s0, 0x18($sp)
/* 04A4 */ lw     $s1, 0x1C($sp)
/* 04A8 */ lw     $s2, 0x20($sp)
/* 04AC */ lw     $s3, 0x24($sp)
/* 04B0 */ jr     $ra
/* 04B4 */ addiu  $sp, $sp, 0x30

# texture frame plus 16 per tick, wraps
glabel DR_tube_scrollTexture
/* 04B8 */ lui    $gp, 0x0
/* 04BC */ ori    $gp, $gp, 0x0
/* 04C0 */ nop
/* 04C4 */ addiu  $sp, $sp, -0x28
/* 04C8 */ sw     $ra, 0x1C($sp)
/* 04CC */ sw     $gp, 0x18($sp)
/* 04D0 */ sw     $a1, 0x2C($sp)
/* 04D4 */ lw     $t9, GOT_objFindTexture($gp)
/* 04D8 */ lw     $a1, 0x2C($sp)
/* 04DC */ or     $a2, $zero, $zero
/* 04E0 */ jalr   $t9
/* 04E4 */ nop
/* 04E8 */ beqz   $v0, .L538
/* 04EC */ lw     $gp, 0x18($sp)
/* 04F0 */ lw     $t9, GOT_func_80060B20($gp)
/* 04F4 */ lw     $a0, GOT_ro($gp)
/* 04F8 */ lw     $a1, 0x2C($sp)
/* 04FC */ sw     $v0, 0x24($sp)
/* 0500 */ jalr   $t9
/* 0504 */ addiu  $a0, $a0, %lo(ro_0)
/* 0508 */ lw     $gp, 0x18($sp)
/* 050C */ lw     $a2, 0x24($sp)
/* 0510 */ lw     $t7, GOT_D_8008C950($gp)
/* 0514 */ lw     $t6, 0x0($a2)
/* 0518 */ lbu    $t7, 0x0($t7)
/* 051C */ sll    $t8, $t7, 4
/* 0520 */ addu   $v1, $t6, $t8
/* 0524 */ slti   $at, $v1, 0x701
/* 0528 */ bnel   $at, $zero, .L538
/* 052C */ sw     $v1, 0x0($a2)
/* 0530 */ addiu  $v1, $v1, -0x600
/* 0534 */ sw     $v1, 0x0($a2)
.L538:
/* 0538 */ lw     $ra, 0x1C($sp)
/* 053C */ addiu  $sp, $sp, 0x28
/* 0540 */ jr     $ra
/* 0544 */ nop

# texture frame to 0
glabel DR_tube_resetTexture
/* 0548 */ lui    $gp, 0x0
/* 054C */ ori    $gp, $gp, 0x0
/* 0550 */ nop
/* 0554 */ addiu  $sp, $sp, -0x20
/* 0558 */ sw     $ra, 0x1C($sp)
/* 055C */ sw     $gp, 0x18($sp)
/* 0560 */ lw     $t9, GOT_objFindTexture($gp)
/* 0564 */ or     $a2, $zero, $zero
/* 0568 */ jalr   $t9
/* 056C */ nop
/* 0570 */ beqz   $v0, .L57C
/* 0574 */ lw     $gp, 0x18($sp)
/* 0578 */ sw     $zero, 0x0($v0)
.L57C:
/* 057C */ lw     $ra, 0x1C($sp)
/* 0580 */ addiu  $sp, $sp, 0x20
/* 0584 */ jr     $ra
/* 0588 */ nop

# packs three game bits into one mask
glabel DR_tube_readBits
/* 058C */ lui    $gp, 0x0
/* 0590 */ ori    $gp, $gp, 0x0
/* 0594 */ nop
/* 0598 */ addiu  $sp, $sp, -0x30
/* 059C */ sw     $s2, 0x20($sp)
/* 05A0 */ or     $s2, $a0, $zero
/* 05A4 */ sw     $ra, 0x2C($sp)
/* 05A8 */ sw     $gp, 0x28($sp)
/* 05AC */ sw     $s3, 0x24($sp)
/* 05B0 */ sw     $s1, 0x1C($sp)
/* 05B4 */ sw     $s0, 0x18($sp)
/* 05B8 */ or     $s3, $zero, $zero
/* 05BC */ or     $s0, $zero, $zero
/* 05C0 */ or     $s1, $zero, $zero
.L5C4:
/* 05C4 */ lw     $t9, GOT_bitTableGet($gp)
/* 05C8 */ lh     $a0, 0x0($s2)
/* 05CC */ jalr   $t9
/* 05D0 */ nop
/* 05D4 */ sllv   $t6, $v0, $s1
/* 05D8 */ addiu  $s0, $s0, 0x1
/* 05DC */ andi   $s1, $s0, 0xFF
/* 05E0 */ or     $s3, $s3, $t6
/* 05E4 */ slti   $at, $s1, 0x3
/* 05E8 */ andi   $t7, $s3, 0xFF
/* 05EC */ or     $s0, $s1, $zero
/* 05F0 */ addiu  $s2, $s2, 0x2
/* 05F4 */ or     $s3, $t7, $zero
/* 05F8 */ bnez   $at, .L5C4
/* 05FC */ lw     $gp, 0x28($sp)
/* 0600 */ or     $v0, $t7, $zero
/* 0604 */ lw     $ra, 0x2C($sp)
/* 0608 */ lw     $s0, 0x18($sp)
/* 060C */ lw     $s1, 0x1C($sp)
/* 0610 */ lw     $s2, 0x20($sp)
/* 0614 */ lw     $s3, 0x24($sp)
/* 0618 */ jr     $ra
/* 061C */ addiu  $sp, $sp, 0x30

dll_rodata
ro_0:
    .asciz " Anim %i "
    .balign 4
    .word 0x00000000

dll_data
data_0:
    .word 0x05BF05C7
    .word 0x064405C0
    .word 0x05C80645
    .word 0x05C105C9
    .word 0x06460000
data_14:
    .word 0x06440645
    .word 0x06460000
    .word 0x00000000

dll_bss
bss_0: .space 0x10
