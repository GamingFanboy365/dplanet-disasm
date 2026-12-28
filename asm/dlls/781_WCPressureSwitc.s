# DLL 781 (id 0x823C): WCPressureSwitc (objects: WCPressureSwitc)
# text 0x7D0, rodata 0x50, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   WCPressureSwitc_ctor
dll_dtor   WCPressureSwitc_dtor
dll_export WCPressureSwitc_setup  # 0
dll_export WCPressureSwitc_control  # 1
dll_export WCPressureSwitc_update  # 2
dll_export WCPressureSwitc_print  # 3
dll_export WCPressureSwitc_free  # 4
dll_export WCPressureSwitc_getModelFlags  # 5
dll_export WCPressureSwitc_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objAddObjectType, 0x14
got_import diPrintf, 0x18
got_import gDLL_amsfx, 0x1C
got_import D_8008C958, 0x20
got_import bitTableSet, 0x24
got_import objFindTexture, 0x28
got_import objDrawModel, 0x2C
got_import objFreeObjectType, 0x30
dll_gp_relocs
    .word WCPressureSwitc_setup
    .word WCPressureSwitc_control
    .word WCPressureSwitc_print
    .word WCPressureSwitc_free
    .word WCPressureSwitc_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel WCPressureSwitc_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WCPressureSwitc_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WCPressureSwitc_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ lbu    $t6, 0x18($a1)
/* 0040 */ lhu    $t8, 0xB0($a2)
/* 0044 */ lw     $t2, 0x50($a2)
/* 0048 */ sll    $t7, $t6, 8
/* 004C */ ori    $t9, $t8, 0x6000
/* 0050 */ sh     $t7, 0x0($a2)
/* 0054 */ sh     $t9, 0xB0($a2)
/* 0058 */ lbu    $t0, 0x19($a1)
/* 005C */ lw     $a3, 0xB8($a2)
/* 0060 */ sb     $t0, 0xAD($a2)
/* 0064 */ lb     $t1, 0xAD($a2)
/* 0068 */ lb     $t3, 0x5D($t2)
/* 006C */ slt    $at, $t1, $t3
/* 0070 */ bnez   $at, .L7C
/* 0074 */ nop
/* 0078 */ sb     $zero, 0xAD($a2)
.L7C:
/* 007C */ lw     $t9, GOT_bitTableGet($gp)
/* 0080 */ lh     $a0, 0x1A($a1)
/* 0084 */ sw     $a3, 0x24($sp)
/* 0088 */ sw     $a2, 0x28($sp)
/* 008C */ jalr   $t9
/* 0090 */ sw     $a1, 0x2C($sp)
/* 0094 */ lw     $gp, 0x18($sp)
/* 0098 */ lw     $a1, 0x2C($sp)
/* 009C */ lw     $a2, 0x28($sp)
/* 00A0 */ beqz   $v0, .LE4
/* 00A4 */ lw     $a3, 0x24($sp)
/* 00A8 */ lbu    $t4, 0x1C($a1)
/* 00AC */ lwc1   $f4, 0xC($a1)
/* 00B0 */ lui    $at, 0x4F80
/* 00B4 */ mtc1   $t4, $f6
/* 00B8 */ bgez   $t4, .LCC
/* 00BC */ cvt.s.w $f8, $f6
/* 00C0 */ mtc1   $at, $f10
/* 00C4 */ nop
/* 00C8 */ add.s  $f8, $f8, $f10
.LCC:
/* 00CC */ sub.s  $f16, $f4, $f8
/* 00D0 */ addiu  $t5, $zero, 0x1E
/* 00D4 */ addiu  $t6, $zero, 0x2
/* 00D8 */ swc1   $f16, 0x10($a2)
/* 00DC */ sb     $t5, 0x4($a3)
/* 00E0 */ sb     $t6, 0x5($a3)
.LE4:
/* 00E4 */ lw     $t9, GOT_objAddObjectType($gp)
/* 00E8 */ or     $a0, $a2, $zero
/* 00EC */ addiu  $a1, $zero, 0x33
/* 00F0 */ sw     $a2, 0x28($sp)
/* 00F4 */ jalr   $t9
/* 00F8 */ sw     $a3, 0x24($sp)
/* 00FC */ lw     $a3, 0x24($sp)
/* 0100 */ lw     $gp, 0x18($sp)
/* 0104 */ lw     $a2, 0x28($sp)
/* 0108 */ addiu  $v1, $zero, 0x2
/* 010C */ addiu  $a0, $zero, 0xA
/* 0110 */ sw     $zero, 0xC($a3)
/* 0114 */ sw     $zero, 0x8($a3)
/* 0118 */ addiu  $v0, $a3, 0x8
.L11C:
/* 011C */ addiu  $v1, $v1, 0x4
/* 0120 */ sw     $zero, 0x8($v0)
/* 0124 */ sw     $zero, 0xC($v0)
/* 0128 */ sw     $zero, 0x10($v0)
/* 012C */ sw     $zero, 0x14($v0)
/* 0130 */ bne    $v1, $a0, .L11C
/* 0134 */ addiu  $v0, $v0, 0x10
/* 0138 */ lw     $t7, GOT_text($gp)
/* 013C */ addiu  $t7, $t7, %lo(WCPressureSwitc_seqCallback)
/* 0140 */ sw     $t7, 0xBC($a2)
/* 0144 */ lw     $ra, 0x1C($sp)
/* 0148 */ jr     $ra
/* 014C */ addiu  $sp, $sp, 0x28

# export 1
glabel WCPressureSwitc_control
/* 0150 */ lui    $gp, 0x0
/* 0154 */ ori    $gp, $gp, 0x0
/* 0158 */ nop
/* 015C */ addiu  $sp, $sp, -0x60
/* 0160 */ sw     $s0, 0x24($sp)
/* 0164 */ or     $s0, $a0, $zero
/* 0168 */ sw     $ra, 0x34($sp)
/* 016C */ sw     $gp, 0x30($sp)
/* 0170 */ sw     $s2, 0x2C($sp)
/* 0174 */ sw     $s1, 0x28($sp)
/* 0178 */ lw     $s1, 0x4C($s0)
/* 017C */ lw     $s2, 0xB8($s0)
/* 0180 */ lh     $a1, 0x20($s1)
/* 0184 */ blezl  $a1, .L1C4
/* 0188 */ lb     $t6, 0x4($s2)
/* 018C */ lw     $t9, GOT_bitTableGet($gp)
/* 0190 */ or     $a0, $a1, $zero
/* 0194 */ jalr   $t9
/* 0198 */ nop
/* 019C */ bnez   $v0, .L1C0
/* 01A0 */ lw     $gp, 0x30($sp)
/* 01A4 */ lw     $t9, GOT_diPrintf($gp)
/* 01A8 */ lw     $a0, GOT_ro($gp)
/* 01AC */ lh     $a1, 0x20($s1)
/* 01B0 */ jalr   $t9
/* 01B4 */ addiu  $a0, $a0, %lo(ro_34)
/* 01B8 */ b      .L49C
/* 01BC */ lw     $gp, 0x30($sp)
.L1C0:
/* 01C0 */ lb     $t6, 0x4($s2)
.L1C4:
/* 01C4 */ addiu  $t7, $t6, -0x1
/* 01C8 */ sb     $t7, 0x4($s2)
/* 01CC */ lb     $t8, 0x4($s2)
/* 01D0 */ bgezl  $t8, .L1E0
/* 01D4 */ lw     $v1, 0x58($s0)
/* 01D8 */ sb     $zero, 0x4($s2)
/* 01DC */ lw     $v1, 0x58($s0)
.L1E0:
/* 01E0 */ lb     $a0, 0x10F($v1)
/* 01E4 */ blez   $a0, .L278
/* 01E8 */ nop
/* 01EC */ blez   $a0, .L278
/* 01F0 */ or     $a2, $zero, $zero
/* 01F4 */ or     $v0, $zero, $zero
.L1F8:
/* 01F8 */ addu   $t9, $v1, $v0
/* 01FC */ lw     $a1, 0x100($t9)
/* 0200 */ lbu    $t0, 0x1D($s1)
/* 0204 */ lwc1   $f6, 0x10($s0)
/* 0208 */ lwc1   $f4, 0x10($a1)
/* 020C */ mtc1   $t0, $f8
/* 0210 */ lui    $at, 0x4F80
/* 0214 */ sub.s  $f0, $f4, $f6
/* 0218 */ bgez   $t0, .L22C
/* 021C */ cvt.s.w $f10, $f8
/* 0220 */ mtc1   $at, $f16
/* 0224 */ nop
/* 0228 */ add.s  $f10, $f10, $f16
.L22C:
/* 022C */ c.lt.s $f10, $f0
/* 0230 */ nop
/* 0234 */ bc1fl  .L26C
/* 0238 */ addiu  $a2, $a2, 0x1
/* 023C */ lw     $t9, GOT_text($gp)
/* 0240 */ or     $a0, $s0, $zero
/* 0244 */ sw     $v0, 0x38($sp)
/* 0248 */ addiu  $t9, $t9, %lo(WCPressureSwitc_addObject)
/* 024C */ jalr   $t9
/* 0250 */ sw     $a2, 0x4C($sp)
/* 0254 */ lw     $v1, 0x58($s0)
/* 0258 */ lw     $gp, 0x30($sp)
/* 025C */ lw     $v0, 0x38($sp)
/* 0260 */ lw     $a2, 0x4C($sp)
/* 0264 */ lb     $a0, 0x10F($v1)
/* 0268 */ addiu  $a2, $a2, 0x1
.L26C:
/* 026C */ slt    $at, $a2, $a0
/* 0270 */ bnez   $at, .L1F8
/* 0274 */ addiu  $v0, $v0, 0x4
.L278:
/* 0278 */ lw     $t9, GOT_text($gp)
/* 027C */ or     $a0, $s0, $zero
/* 0280 */ addiu  $t9, $t9, %lo(WCPressureSwitc_isPressed)
/* 0284 */ jalr   $t9
/* 0288 */ nop
/* 028C */ beqz   $v0, .L29C
/* 0290 */ lw     $gp, 0x30($sp)
/* 0294 */ addiu  $t1, $zero, 0x5
/* 0298 */ sb     $t1, 0x4($s2)
.L29C:
/* 029C */ lbu    $t2, 0x1C($s1)
/* 02A0 */ lwc1   $f18, 0xC($s1)
/* 02A4 */ lui    $at, 0x4F80
/* 02A8 */ mtc1   $t2, $f4
/* 02AC */ bgez   $t2, .L2C0
/* 02B0 */ cvt.s.w $f6, $f4
/* 02B4 */ mtc1   $at, $f8
/* 02B8 */ nop
/* 02BC */ add.s  $f6, $f6, $f8
.L2C0:
/* 02C0 */ lb     $v0, 0x5($s2)
/* 02C4 */ sub.s  $f0, $f18, $f6
/* 02C8 */ addiu  $at, $zero, 0x1
/* 02CC */ beql   $v0, $zero, .L2F8
/* 02D0 */ lb     $t3, 0x4($s2)
/* 02D4 */ beq    $v0, $at, .L414
/* 02D8 */ addiu  $at, $zero, 0x2
/* 02DC */ beq    $v0, $at, .L3B8
/* 02E0 */ addiu  $at, $zero, 0x3
/* 02E4 */ beq    $v0, $at, .L358
/* 02E8 */ nop
/* 02EC */ b      .L454
/* 02F0 */ nop
/* 02F4 */ lb     $t3, 0x4($s2)
.L2F8:
/* 02F8 */ beqz   $t3, .L454
/* 02FC */ nop
/* 0300 */ lwc1   $f16, 0x10($s0)
/* 0304 */ c.le.s $f0, $f16
/* 0308 */ nop
/* 030C */ bc1f   .L454
/* 0310 */ nop
/* 0314 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0318 */ sw     $zero, 0x10($sp)
/* 031C */ sw     $zero, 0x14($sp)
/* 0320 */ lw     $t4, 0x0($t4)
/* 0324 */ sw     $zero, 0x18($sp)
/* 0328 */ or     $a0, $s0, $zero
/* 032C */ lw     $t5, 0x0($t4)
/* 0330 */ addiu  $a1, $zero, 0x99A
/* 0334 */ addiu  $a2, $zero, 0x7F
/* 0338 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 033C */ or     $a3, $zero, $zero
/* 0340 */ jalr   $t9
/* 0344 */ nop
/* 0348 */ lw     $gp, 0x30($sp)
/* 034C */ addiu  $t6, $zero, 0x3
/* 0350 */ b      .L454
/* 0354 */ sb     $t6, 0x5($s2)
.L358:
/* 0358 */ lw     $at, GOT_ro($gp)
/* 035C */ lwc1   $f18, 0x10($s0)
/* 0360 */ lwc1   $f10, %lo(ro_44)($at)
/* 0364 */ lw     $at, GOT_D_8008C958($gp)
/* 0368 */ lwc1   $f4, 0x0($at)
/* 036C */ mul.s  $f8, $f10, $f4
/* 0370 */ sub.s  $f6, $f18, $f8
/* 0374 */ swc1   $f6, 0x10($s0)
/* 0378 */ lwc1   $f16, 0x10($s0)
/* 037C */ c.lt.s $f16, $f0
/* 0380 */ nop
/* 0384 */ bc1f   .L454
/* 0388 */ nop
/* 038C */ lw     $t9, GOT_bitTableSet($gp)
/* 0390 */ lh     $a0, 0x1A($s1)
/* 0394 */ swc1   $f0, 0x58($sp)
/* 0398 */ jalr   $t9
/* 039C */ addiu  $a1, $zero, 0x1
/* 03A0 */ lwc1   $f0, 0x58($sp)
/* 03A4 */ lw     $gp, 0x30($sp)
/* 03A8 */ addiu  $t7, $zero, 0x2
/* 03AC */ sb     $t7, 0x5($s2)
/* 03B0 */ b      .L454
/* 03B4 */ swc1   $f0, 0x10($s0)
.L3B8:
/* 03B8 */ lw     $t9, GOT_bitTableGet($gp)
/* 03BC */ lh     $a0, 0x1A($s1)
/* 03C0 */ jalr   $t9
/* 03C4 */ nop
/* 03C8 */ bnez   $v0, .L454
/* 03CC */ lw     $gp, 0x30($sp)
/* 03D0 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 03D4 */ sw     $zero, 0x10($sp)
/* 03D8 */ sw     $zero, 0x14($sp)
/* 03DC */ lw     $t8, 0x0($t8)
/* 03E0 */ sw     $zero, 0x18($sp)
/* 03E4 */ or     $a0, $s0, $zero
/* 03E8 */ lw     $t0, 0x0($t8)
/* 03EC */ addiu  $a1, $zero, 0x99A
/* 03F0 */ addiu  $a2, $zero, 0x7F
/* 03F4 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 03F8 */ or     $a3, $zero, $zero
/* 03FC */ jalr   $t9
/* 0400 */ nop
/* 0404 */ lw     $gp, 0x30($sp)
/* 0408 */ addiu  $t1, $zero, 0x1
/* 040C */ b      .L454
/* 0410 */ sb     $t1, 0x5($s2)
.L414:
/* 0414 */ lw     $at, GOT_ro($gp)
/* 0418 */ lwc1   $f8, 0x10($s0)
/* 041C */ lwc1   $f10, %lo(ro_48)($at)
/* 0420 */ lw     $at, GOT_D_8008C958($gp)
/* 0424 */ lwc1   $f4, 0x0($at)
/* 0428 */ mul.s  $f18, $f10, $f4
/* 042C */ add.s  $f6, $f8, $f18
/* 0430 */ swc1   $f6, 0x10($s0)
/* 0434 */ lwc1   $f16, 0x10($s0)
/* 0438 */ lwc1   $f0, 0xC($s1)
/* 043C */ c.lt.s $f0, $f16
/* 0440 */ nop
/* 0444 */ bc1f   .L454
/* 0448 */ nop
/* 044C */ swc1   $f0, 0x10($s0)
/* 0450 */ sb     $zero, 0x5($s2)
.L454:
/* 0454 */ lw     $t9, GOT_objFindTexture($gp)
/* 0458 */ or     $a0, $s0, $zero
/* 045C */ or     $a1, $zero, $zero
/* 0460 */ jalr   $t9
/* 0464 */ or     $a2, $zero, $zero
/* 0468 */ beqz   $v0, .L49C
/* 046C */ lw     $gp, 0x30($sp)
/* 0470 */ lb     $t2, 0x5($s2)
/* 0474 */ addiu  $at, $zero, 0x2
/* 0478 */ addiu  $t3, $zero, 0x1
/* 047C */ bnel   $t2, $at, .L490
/* 0480 */ sw     $zero, 0x0($v0)
/* 0484 */ b      .L490
/* 0488 */ sw     $t3, 0x0($v0)
/* 048C */ sw     $zero, 0x0($v0)
.L490:
/* 0490 */ lw     $t4, 0x0($v0)
/* 0494 */ sll    $t5, $t4, 8
/* 0498 */ sw     $t5, 0x0($v0)
.L49C:
/* 049C */ lw     $ra, 0x34($sp)
/* 04A0 */ lw     $s0, 0x24($sp)
/* 04A4 */ lw     $s1, 0x28($sp)
/* 04A8 */ lw     $s2, 0x2C($sp)
/* 04AC */ jr     $ra
/* 04B0 */ addiu  $sp, $sp, 0x60

# export 2
glabel WCPressureSwitc_update
/* 04B4 */ sw     $a0, 0x0($sp)
/* 04B8 */ jr     $ra
/* 04BC */ nop

# export 3
glabel WCPressureSwitc_print
/* 04C0 */ lui    $gp, 0x0
/* 04C4 */ ori    $gp, $gp, 0x0
/* 04C8 */ nop
/* 04CC */ addiu  $sp, $sp, -0x28
/* 04D0 */ sw     $ra, 0x24($sp)
/* 04D4 */ sw     $gp, 0x20($sp)
/* 04D8 */ lb     $t6, 0x3F($sp)
/* 04DC */ lw     $t7, 0x38($sp)
/* 04E0 */ lui    $at, 0x3F80
/* 04E4 */ beql   $t6, $zero, .L508
/* 04E8 */ lw     $ra, 0x24($sp)
/* 04EC */ lw     $t9, GOT_objDrawModel($gp)
/* 04F0 */ mtc1   $at, $f18
/* 04F4 */ sw     $t7, 0x10($sp)
/* 04F8 */ jalr   $t9
/* 04FC */ swc1   $f18, 0x14($sp)
/* 0500 */ lw     $gp, 0x20($sp)
/* 0504 */ lw     $ra, 0x24($sp)
.L508:
/* 0508 */ addiu  $sp, $sp, 0x28
/* 050C */ jr     $ra
/* 0510 */ nop

# export 4
glabel WCPressureSwitc_free
/* 0514 */ lui    $gp, 0x0
/* 0518 */ ori    $gp, $gp, 0x0
/* 051C */ nop
/* 0520 */ addiu  $sp, $sp, -0x20
/* 0524 */ sw     $ra, 0x1C($sp)
/* 0528 */ sw     $gp, 0x18($sp)
/* 052C */ sw     $a1, 0x24($sp)
/* 0530 */ or     $a2, $a0, $zero
/* 0534 */ lw     $v0, 0xB8($a2)
/* 0538 */ lw     $a1, 0x0($v0)
/* 053C */ beqz   $a1, .L56C
/* 0540 */ nop
/* 0544 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0548 */ sw     $a2, 0x20($sp)
/* 054C */ or     $a0, $a1, $zero
/* 0550 */ lw     $t6, 0x0($t6)
/* 0554 */ lw     $t7, 0x0($t6)
/* 0558 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 055C */ jalr   $t9
/* 0560 */ nop
/* 0564 */ lw     $gp, 0x18($sp)
/* 0568 */ lw     $a2, 0x20($sp)
.L56C:
/* 056C */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0570 */ or     $a0, $a2, $zero
/* 0574 */ addiu  $a1, $zero, 0x33
/* 0578 */ jalr   $t9
/* 057C */ nop
/* 0580 */ lw     $gp, 0x18($sp)
/* 0584 */ lw     $ra, 0x1C($sp)
/* 0588 */ addiu  $sp, $sp, 0x20
/* 058C */ jr     $ra
/* 0590 */ nop

# export 5
glabel WCPressureSwitc_getModelFlags
/* 0594 */ lw     $v0, 0x4C($a0)
/* 0598 */ lw     $t6, 0x50($a0)
/* 059C */ lbu    $v1, 0x19($v0)
/* 05A0 */ lb     $t7, 0x5D($t6)
/* 05A4 */ slt    $at, $v1, $t7
/* 05A8 */ bnel   $at, $zero, .L5B8
/* 05AC */ sll    $v0, $v1, 11
/* 05B0 */ or     $v1, $zero, $zero
/* 05B4 */ sll    $v0, $v1, 11
.L5B8:
/* 05B8 */ ori    $t8, $v0, 0x400
/* 05BC */ or     $v0, $t8, $zero
/* 05C0 */ jr     $ra
/* 05C4 */ nop

# export 6
glabel WCPressureSwitc_getStateSize
/* 05C8 */ sw     $a0, 0x0($sp)
/* 05CC */ sw     $a1, 0x4($sp)
/* 05D0 */ addiu  $v0, $zero, 0x80
/* 05D4 */ jr     $ra
/* 05D8 */ nop

# same code as WCTemplePressur_addObject: remembers an object standing on the plate and its place
glabel WCPressureSwitc_addObject
/* 05DC */ lw     $v0, 0xB8($a0)
/* 05E0 */ or     $v1, $zero, $zero
/* 05E4 */ lw     $t6, 0x8($v0)
/* 05E8 */ beql   $t6, $zero, .L620
/* 05EC */ sll    $t1, $v1, 2
/* 05F0 */ addiu  $v1, $v1, 0x1
.L5F4:
/* 05F4 */ andi   $t7, $v1, 0xFF
/* 05F8 */ sll    $t8, $t7, 2
/* 05FC */ addu   $t9, $v0, $t8
/* 0600 */ lw     $t0, 0x8($t9)
/* 0604 */ or     $v1, $t7, $zero
/* 0608 */ addiu  $a0, $zero, 0x9
/* 060C */ bnel   $t0, $zero, .L5F4
/* 0610 */ addiu  $v1, $v1, 0x1
/* 0614 */ beql   $a0, $t7, .L5F4
/* 0618 */ addiu  $v1, $v1, 0x1
/* 061C */ sll    $t1, $v1, 2
.L620:
/* 0620 */ addu   $t2, $v0, $t1
/* 0624 */ sw     $a1, 0x8($t2)
/* 0628 */ lwc1   $f4, 0xC($a1)
/* 062C */ sll    $t3, $v1, 3
/* 0630 */ addu   $a0, $v0, $t3
/* 0634 */ swc1   $f4, 0x30($a0)
/* 0638 */ lwc1   $f6, 0x14($a1)
/* 063C */ swc1   $f6, 0x34($a0)
/* 0640 */ jr     $ra
/* 0644 */ nop

# same code as WCTemplePressur_isPressed: does a remembered object still stand in its place? forgets the others
glabel WCPressureSwitc_isPressed
/* 0648 */ lw     $v0, 0xB8($a0)
/* 064C */ or     $v1, $zero, $zero
/* 0650 */ or     $a1, $zero, $zero
.L654:
/* 0654 */ sll    $t6, $a1, 2
/* 0658 */ addu   $a0, $v0, $t6
/* 065C */ lw     $a2, 0x8($a0)
/* 0660 */ sll    $t7, $a1, 3
/* 0664 */ addu   $a3, $v0, $t7
/* 0668 */ beql   $a2, $zero, .L6B0
/* 066C */ addiu  $a1, $a1, 0x1
/* 0670 */ lwc1   $f4, 0x30($a3)
/* 0674 */ lwc1   $f6, 0xC($a2)
/* 0678 */ c.eq.s $f4, $f6
/* 067C */ nop
/* 0680 */ bc1fl  .L6AC
/* 0684 */ sw     $zero, 0x8($a0)
/* 0688 */ lwc1   $f8, 0x34($a3)
/* 068C */ lwc1   $f10, 0x14($a2)
/* 0690 */ c.eq.s $f8, $f10
/* 0694 */ nop
/* 0698 */ bc1fl  .L6AC
/* 069C */ sw     $zero, 0x8($a0)
/* 06A0 */ b      .L6AC
/* 06A4 */ addiu  $v1, $zero, 0x1
/* 06A8 */ sw     $zero, 0x8($a0)
.L6AC:
/* 06AC */ addiu  $a1, $a1, 0x1
.L6B0:
/* 06B0 */ andi   $t8, $a1, 0xFF
/* 06B4 */ slti   $at, $t8, 0xA
/* 06B8 */ bnez   $at, .L654
/* 06BC */ or     $a1, $t8, $zero
/* 06C0 */ or     $v0, $v1, $zero
/* 06C4 */ jr     $ra
/* 06C8 */ nop

# command 1 stores the places of the objects on it, 2 puts it back and clears its bit
glabel WCPressureSwitc_seqCallback
/* 06CC */ lui    $gp, 0x0
/* 06D0 */ ori    $gp, $gp, 0x0
/* 06D4 */ nop
/* 06D8 */ addiu  $sp, $sp, -0x20
/* 06DC */ sw     $s0, 0x14($sp)
/* 06E0 */ or     $s0, $a0, $zero
/* 06E4 */ sw     $ra, 0x1C($sp)
/* 06E8 */ sw     $gp, 0x18($sp)
/* 06EC */ sw     $a1, 0x24($sp)
/* 06F0 */ sw     $a3, 0x2C($sp)
/* 06F4 */ lbu    $v1, 0x8D($a2)
/* 06F8 */ addiu  $at, $zero, 0x1
/* 06FC */ lw     $a3, 0xB8($s0)
/* 0700 */ bne    $v1, $at, .L758
/* 0704 */ lw     $v0, 0x4C($s0)
/* 0708 */ or     $v1, $zero, $zero
.L70C:
/* 070C */ sll    $t6, $v1, 2
/* 0710 */ addu   $a0, $a3, $t6
/* 0714 */ lw     $a1, 0x8($a0)
/* 0718 */ beql   $a1, $zero, .L740
/* 071C */ addiu  $v1, $v1, 0x1
/* 0720 */ lwc1   $f4, 0xC($a1)
/* 0724 */ sll    $t7, $v1, 3
/* 0728 */ addu   $v0, $a3, $t7
/* 072C */ swc1   $f4, 0x30($v0)
/* 0730 */ lw     $t8, 0x8($a0)
/* 0734 */ lwc1   $f6, 0x14($t8)
/* 0738 */ swc1   $f6, 0x34($v0)
/* 073C */ addiu  $v1, $v1, 0x1
.L740:
/* 0740 */ andi   $t9, $v1, 0xFF
/* 0744 */ slti   $at, $t9, 0xA
/* 0748 */ bnez   $at, .L70C
/* 074C */ or     $v1, $t9, $zero
/* 0750 */ b      .L7B4
/* 0754 */ sb     $zero, 0x8D($a2)
.L758:
/* 0758 */ addiu  $at, $zero, 0x2
/* 075C */ bne    $v1, $at, .L7B4
/* 0760 */ or     $v1, $zero, $zero
.L764:
/* 0764 */ addiu  $v1, $v1, 0x1
/* 0768 */ andi   $t0, $v1, 0xFF
/* 076C */ slti   $at, $t0, 0xA
/* 0770 */ bnez   $at, .L764
/* 0774 */ or     $v1, $t0, $zero
/* 0778 */ lwc1   $f8, 0x8($v0)
/* 077C */ or     $a1, $zero, $zero
/* 0780 */ swc1   $f8, 0x14($s0)
/* 0784 */ lwc1   $f10, 0xC($v0)
/* 0788 */ swc1   $f10, 0x10($s0)
/* 078C */ lwc1   $f16, 0x10($v0)
/* 0790 */ swc1   $f16, 0x14($s0)
/* 0794 */ lw     $t9, GOT_bitTableSet($gp)
/* 0798 */ lh     $a0, 0x1A($v0)
/* 079C */ sw     $a2, 0x28($sp)
/* 07A0 */ jalr   $t9
/* 07A4 */ nop
/* 07A8 */ lw     $a2, 0x28($sp)
/* 07AC */ lw     $gp, 0x18($sp)
/* 07B0 */ sb     $zero, 0x8D($a2)
.L7B4:
/* 07B4 */ or     $v0, $zero, $zero
/* 07B8 */ lw     $ra, 0x1C($sp)
/* 07BC */ lw     $s0, 0x14($sp)
/* 07C0 */ addiu  $sp, $sp, 0x20
/* 07C4 */ jr     $ra
/* 07C8 */ nop
/* 07CC */ nop

dll_rodata
ro_0:
    .asciz "PRESSURESWITCH.c: modelno out of range romdefno=%d\n"
    .balign 4
ro_34:
    .asciz " Avitvate %i "
    .balign 4
ro_44:
    .word 0x3D4CCCCD  # 0.05f
ro_48:
    .word 0x3D4CCCCD  # 0.05f
    .word 0x00000000
