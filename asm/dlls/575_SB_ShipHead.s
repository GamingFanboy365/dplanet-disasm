# DLL 575 (id 0x816E): SB_ShipHead (objects: SB_ShipHead)
# text 0xA90, rodata 0x20, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   SB_ShipHead_ctor
dll_dtor   SB_ShipHead_dtor
dll_export SB_ShipHead_setup  # 0
dll_export SB_ShipHead_control  # 1
dll_export SB_ShipHead_update  # 2
dll_export SB_ShipHead_print  # 3
dll_export SB_ShipHead_free  # 4
dll_export SB_ShipHead_getModelFlags  # 5
dll_export SB_ShipHead_getStateSize  # 6
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import objAllocMessages, 0x14
got_import objSetModelNo, 0x18
got_import D_8008C958, 0x1C
got_import objAdvanceAnim, 0x20
got_import objSetAnimProgress, 0x24
got_import objGetList, 0x28
got_import objPopMessage, 0x2C
got_import dllLoad, 0x30
got_import dllFree, 0x34
got_import objGetHit, 0x38
got_import gDLL_amsfx, 0x3C
got_import D_8008C950, 0x40
got_import objGetWorldPosition, 0x44
got_import objNewPlacement, 0x48
got_import objSetupObject, 0x4C
got_import objGetPlayer, 0x50
got_import sqrtf, 0x54
got_import mathRnd, 0x58
got_import objSetNextTint, 0x5C
got_import objDrawModel, 0x60
got_import objGetAttachPoint, 0x64
got_import gDLL_partfx, 0x68
got_import objFreeObjectType, 0x6C
dll_gp_relocs
    .word SB_ShipHead_setup
    .word SB_ShipHead_control
    .word SB_ShipHead_update
    .word SB_ShipHead_print
    .word SB_ShipHead_free
dll_data_relocs
dll_got_end

dll_text

glabel SB_ShipHead_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SB_ShipHead_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SB_ShipHead_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a0, 0x20($sp)
/* 0034 */ sw     $a1, 0x24($sp)
/* 0038 */ sw     $a2, 0x28($sp)
/* 003C */ lw     $t9, GOT_objAddObjectType($gp)
/* 0040 */ lw     $a0, 0x20($sp)
/* 0044 */ addiu  $a1, $zero, 0x4
/* 0048 */ jalr   $t9
/* 004C */ nop
/* 0050 */ lw     $gp, 0x18($sp)
/* 0054 */ lw     $a0, 0x20($sp)
/* 0058 */ addiu  $a1, $zero, 0xA
/* 005C */ lw     $t9, GOT_objAllocMessages($gp)
/* 0060 */ jalr   $t9
/* 0064 */ nop
/* 0068 */ lw     $gp, 0x18($sp)
/* 006C */ lw     $ra, 0x1C($sp)
/* 0070 */ addiu  $sp, $sp, 0x20
/* 0074 */ jr     $ra
/* 0078 */ nop

# export 1
glabel SB_ShipHead_control
/* 007C */ lui    $gp, 0x0
/* 0080 */ ori    $gp, $gp, 0x0
/* 0084 */ nop
/* 0088 */ addiu  $sp, $sp, -0x98
/* 008C */ sw     $s0, 0x24($sp)
/* 0090 */ or     $s0, $a0, $zero
/* 0094 */ sw     $ra, 0x2C($sp)
/* 0098 */ sw     $gp, 0x28($sp)
/* 009C */ sb     $zero, 0x3B($sp)
/* 00A0 */ lw     $v0, 0x30($s0)
/* 00A4 */ beql   $v0, $zero, .L760
/* 00A8 */ lw     $ra, 0x2C($sp)
/* 00AC */ lw     $t6, 0xDC($v0)
/* 00B0 */ addiu  $at, $zero, 0x139
/* 00B4 */ sw     $t6, 0x58($sp)
/* 00B8 */ lh     $t7, 0x46($v0)
/* 00BC */ bnel   $t7, $at, .L154
/* 00C0 */ lw     $t2, 0xB8($s0)
/* 00C4 */ lb     $t8, 0xAD($s0)
/* 00C8 */ addiu  $at, $zero, 0x1
/* 00CC */ beql   $t8, $at, .LF0
/* 00D0 */ lw     $v0, 0x54($s0)
/* 00D4 */ lw     $t9, GOT_objSetModelNo($gp)
/* 00D8 */ or     $a0, $s0, $zero
/* 00DC */ addiu  $a1, $zero, 0x1
/* 00E0 */ jalr   $t9
/* 00E4 */ nop
/* 00E8 */ lw     $gp, 0x28($sp)
/* 00EC */ lw     $v0, 0x54($s0)
.LF0:
/* 00F0 */ addiu  $at, $zero, 0xA
/* 00F4 */ lui    $a1, 0x3BA3
/* 00F8 */ lh     $t9, 0x58($v0)
/* 00FC */ ori    $a1, $a1, 0xD70A
/* 0100 */ or     $a0, $s0, $zero
/* 0104 */ andi   $t0, $t9, 0xFFFE
/* 0108 */ sh     $t0, 0x58($v0)
/* 010C */ lw     $t1, 0x58($sp)
/* 0110 */ beq    $t1, $at, .L134
/* 0114 */ nop
/* 0118 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 011C */ lw     $a2, GOT_D_8008C958($gp)
/* 0120 */ or     $a3, $zero, $zero
/* 0124 */ jalr   $t9
/* 0128 */ lw     $a2, 0x0($a2)
/* 012C */ b      .L75C
/* 0130 */ lw     $gp, 0x28($sp)
.L134:
/* 0134 */ lw     $t9, GOT_objSetAnimProgress($gp)
/* 0138 */ or     $a0, $s0, $zero
/* 013C */ addiu  $a1, $zero, 0x0
/* 0140 */ jalr   $t9
/* 0144 */ nop
/* 0148 */ b      .L75C
/* 014C */ lw     $gp, 0x28($sp)
/* 0150 */ lw     $t2, 0xB8($s0)
.L154:
/* 0154 */ sw     $v0, 0x8C($sp)
/* 0158 */ sw     $t2, 0x48($sp)
/* 015C */ lw     $t4, 0x0($t2)
/* 0160 */ bnez   $t4, .L1CC
/* 0164 */ nop
/* 0168 */ lw     $t9, GOT_objGetList($gp)
/* 016C */ addiu  $a0, $sp, 0x60
/* 0170 */ addiu  $a1, $sp, 0x5C
/* 0174 */ jalr   $t9
/* 0178 */ sw     $v0, 0x8C($sp)
/* 017C */ lw     $v1, 0x60($sp)
/* 0180 */ lw     $t5, 0x5C($sp)
/* 0184 */ lw     $gp, 0x28($sp)
/* 0188 */ lw     $a2, 0x48($sp)
/* 018C */ slt    $at, $v1, $t5
/* 0190 */ beqz   $at, .L1CC
/* 0194 */ addiu  $a1, $zero, 0x8C
/* 0198 */ sll    $t6, $v1, 2
.L19C:
/* 019C */ addu   $t7, $v0, $t6
/* 01A0 */ lw     $a0, 0x0($t7)
/* 01A4 */ lh     $t8, 0x46($a0)
/* 01A8 */ bnel   $a1, $t8, .L1BC
/* 01AC */ lw     $t9, 0x5C($sp)
/* 01B0 */ sw     $a0, 0x0($a2)
/* 01B4 */ lw     $v1, 0x5C($sp)
/* 01B8 */ lw     $t9, 0x5C($sp)
.L1BC:
/* 01BC */ addiu  $v1, $v1, 0x1
/* 01C0 */ slt    $at, $v1, $t9
/* 01C4 */ bnel   $at, $zero, .L19C
/* 01C8 */ sll    $t6, $v1, 2
.L1CC:
/* 01CC */ lw     $t9, GOT_objPopMessage($gp)
/* 01D0 */ or     $a0, $s0, $zero
/* 01D4 */ addiu  $a1, $sp, 0x44
/* 01D8 */ addiu  $a2, $sp, 0x54
/* 01DC */ jalr   $t9
/* 01E0 */ addiu  $a3, $sp, 0x40
/* 01E4 */ beqz   $v0, .L2A0
/* 01E8 */ lw     $gp, 0x28($sp)
/* 01EC */ lw     $v0, 0x44($sp)
/* 01F0 */ lui    $at, 0x13
/* 01F4 */ ori    $at, $at, 0x1
/* 01F8 */ beq    $v0, $at, .L224
/* 01FC */ lui    $at, 0x13
/* 0200 */ ori    $at, $at, 0x2
/* 0204 */ beq    $v0, $at, .L294
/* 0208 */ addiu  $t3, $zero, 0x1
/* 020C */ lui    $at, 0x13
/* 0210 */ ori    $at, $at, 0x3
/* 0214 */ beq    $v0, $at, .L29C
/* 0218 */ addiu  $t4, $zero, 0x2
/* 021C */ b      .L2A4
/* 0220 */ lw     $t5, 0xE0($s0)
.L224:
/* 0224 */ lw     $t9, GOT_dllLoad($gp)
/* 0228 */ addiu  $a0, $zero, 0x2008
/* 022C */ addiu  $a1, $zero, 0x1
/* 0230 */ jalr   $t9
/* 0234 */ nop
/* 0238 */ addiu  $t0, $zero, -0x1
/* 023C */ addiu  $t1, $zero, 0x8
/* 0240 */ sw     $v0, 0x3C($sp)
/* 0244 */ sw     $t1, 0x14($sp)
/* 0248 */ sw     $t0, 0x10($sp)
/* 024C */ sw     $zero, 0x18($sp)
/* 0250 */ lw     $t2, 0x0($v0)
/* 0254 */ lw     $gp, 0x28($sp)
/* 0258 */ or     $a0, $s0, $zero
/* 025C */ lw     $t9, 0x4($t2)
/* 0260 */ or     $a1, $zero, $zero
/* 0264 */ or     $a2, $zero, $zero
/* 0268 */ jalr   $t9
/* 026C */ addiu  $a3, $zero, 0x1
/* 0270 */ lw     $a0, 0x3C($sp)
/* 0274 */ lw     $gp, 0x28($sp)
/* 0278 */ beql   $a0, $zero, .L2A4
/* 027C */ lw     $t5, 0xE0($s0)
/* 0280 */ lw     $t9, GOT_dllFree($gp)
/* 0284 */ jalr   $t9
/* 0288 */ nop
/* 028C */ b      .L2A0
/* 0290 */ lw     $gp, 0x28($sp)
.L294:
/* 0294 */ b      .L2A0
/* 0298 */ sb     $t3, 0x3B($sp)
.L29C:
/* 029C */ sb     $t4, 0x3B($sp)
.L2A0:
/* 02A0 */ lw     $t5, 0xE0($s0)
.L2A4:
/* 02A4 */ lw     $v1, 0x58($sp)
/* 02A8 */ addiu  $at, $zero, 0x3
/* 02AC */ bgtzl  $t5, .L36C
/* 02B0 */ lw     $v0, 0xE0($s0)
/* 02B4 */ beq    $v1, $at, .L2D0
/* 02B8 */ or     $a0, $s0, $zero
/* 02BC */ addiu  $at, $zero, 0x4
/* 02C0 */ beq    $v1, $at, .L2D0
/* 02C4 */ addiu  $at, $zero, 0x5
/* 02C8 */ bnel   $v1, $at, .L36C
/* 02CC */ lw     $v0, 0xE0($s0)
.L2D0:
/* 02D0 */ lw     $t9, GOT_objGetHit($gp)
/* 02D4 */ addiu  $a1, $sp, 0x4C
/* 02D8 */ or     $a2, $zero, $zero
/* 02DC */ jalr   $t9
/* 02E0 */ or     $a3, $zero, $zero
/* 02E4 */ beqz   $v0, .L368
/* 02E8 */ lw     $gp, 0x28($sp)
/* 02EC */ lw     $t6, 0x4C($sp)
/* 02F0 */ addiu  $at, $zero, 0x114
/* 02F4 */ lw     $t0, 0x48($sp)
/* 02F8 */ lh     $t7, 0x46($t6)
/* 02FC */ beql   $t7, $at, .L36C
/* 0300 */ lw     $v0, 0xE0($s0)
/* 0304 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0308 */ addiu  $t8, $zero, 0xFF
/* 030C */ sh     $t8, 0x4($t0)
/* 0310 */ lw     $t1, 0x0($t1)
/* 0314 */ sw     $zero, 0x18($sp)
/* 0318 */ sw     $zero, 0x14($sp)
/* 031C */ sw     $zero, 0x10($sp)
/* 0320 */ lw     $t2, 0x0($t1)
/* 0324 */ or     $a0, $zero, $zero
/* 0328 */ addiu  $a1, $zero, 0x179
/* 032C */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 0330 */ addiu  $a2, $zero, 0x7F
/* 0334 */ or     $a3, $zero, $zero
/* 0338 */ jalr   $t9
/* 033C */ nop
/* 0340 */ lw     $a0, 0x8C($sp)
/* 0344 */ lw     $gp, 0x28($sp)
/* 0348 */ lw     $t4, 0x68($a0)
/* 034C */ lw     $t5, 0x0($t4)
/* 0350 */ lw     $t9, 0x20($t5)
/* 0354 */ jalr   $t9
/* 0358 */ nop
/* 035C */ lw     $gp, 0x28($sp)
/* 0360 */ addiu  $t6, $zero, 0x12C
/* 0364 */ sw     $t6, 0xE0($s0)
.L368:
/* 0368 */ lw     $v0, 0xE0($s0)
.L36C:
/* 036C */ lw     $v1, 0x58($sp)
/* 0370 */ blez   $v0, .L388
/* 0374 */ slti   $at, $v1, 0x8
/* 0378 */ lw     $t7, GOT_D_8008C950($gp)
/* 037C */ lbu    $t7, 0x0($t7)
/* 0380 */ subu   $t8, $v0, $t7
/* 0384 */ sw     $t8, 0xE0($s0)
.L388:
/* 0388 */ bnel   $at, $zero, .L3B0
/* 038C */ addiu  $at, $zero, 0x8
/* 0390 */ lw     $t9, GOT_objSetModelNo($gp)
/* 0394 */ or     $a0, $s0, $zero
/* 0398 */ addiu  $a1, $zero, 0x1
/* 039C */ jalr   $t9
/* 03A0 */ nop
/* 03A4 */ lw     $gp, 0x28($sp)
/* 03A8 */ lw     $v1, 0x58($sp)
/* 03AC */ addiu  $at, $zero, 0x8
.L3B0:
/* 03B0 */ bnel   $v1, $at, .L3D4
/* 03B4 */ addiu  $at, $zero, 0x5
/* 03B8 */ lw     $t0, 0xDC($s0)
/* 03BC */ addiu  $t1, $t0, 0x1
/* 03C0 */ slti   $at, $t1, 0xB
/* 03C4 */ bnez   $at, .L3D0
/* 03C8 */ sw     $t1, 0xDC($s0)
/* 03CC */ sw     $zero, 0xDC($s0)
.L3D0:
/* 03D0 */ addiu  $at, $zero, 0x5
.L3D4:
/* 03D4 */ bnel   $v1, $at, .L5E4
/* 03D8 */ lbu    $t4, 0x3B($sp)
/* 03DC */ lw     $t3, GOT_data($gp)
/* 03E0 */ addiu  $at, $zero, 0x5
/* 03E4 */ lw     $t3, %lo(data_0)($t3)
/* 03E8 */ beql   $t3, $at, .L5E4
/* 03EC */ lbu    $t4, 0x3B($sp)
/* 03F0 */ lw     $t5, GOT_D_8008C950($gp)
/* 03F4 */ lw     $t4, 0xDC($s0)
/* 03F8 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 03FC */ lbu    $t5, 0x0($t5)
/* 0400 */ or     $a0, $zero, $zero
/* 0404 */ addiu  $a1, $zero, 0x17A
/* 0408 */ addu   $t9, $t4, $t5
/* 040C */ sw     $t9, 0xDC($s0)
/* 0410 */ lw     $t6, 0x0($t6)
/* 0414 */ sw     $zero, 0x18($sp)
/* 0418 */ sw     $zero, 0x14($sp)
/* 041C */ sw     $zero, 0x10($sp)
/* 0420 */ lw     $t7, 0x0($t6)
/* 0424 */ addiu  $a2, $zero, 0x7F
/* 0428 */ or     $a3, $zero, $zero
/* 042C */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0430 */ jalr   $t9
/* 0434 */ nop
/* 0438 */ lui    $at, 0x4248
/* 043C */ mtc1   $at, $f6
/* 0440 */ lwc1   $f4, 0x10($s0)
/* 0444 */ lui    $at, 0x4396
/* 0448 */ lwc1   $f10, 0x14($s0)
/* 044C */ add.s  $f8, $f4, $f6
/* 0450 */ mtc1   $at, $f4
/* 0454 */ lw     $gp, 0x28($sp)
/* 0458 */ or     $a0, $s0, $zero
/* 045C */ sub.s  $f6, $f10, $f4
/* 0460 */ swc1   $f8, 0x10($s0)
/* 0464 */ addiu  $a1, $sp, 0x84
/* 0468 */ addiu  $a2, $sp, 0x80
/* 046C */ swc1   $f6, 0x14($s0)
/* 0470 */ lw     $t9, GOT_objGetWorldPosition($gp)
/* 0474 */ addiu  $a3, $sp, 0x7C
/* 0478 */ jalr   $t9
/* 047C */ nop
/* 0480 */ lui    $at, 0x4248
/* 0484 */ mtc1   $at, $f10
/* 0488 */ lwc1   $f8, 0x10($s0)
/* 048C */ lui    $at, 0x4396
/* 0490 */ lwc1   $f6, 0x14($s0)
/* 0494 */ sub.s  $f4, $f8, $f10
/* 0498 */ mtc1   $at, $f8
/* 049C */ lw     $gp, 0x28($sp)
/* 04A0 */ addiu  $a0, $zero, 0x18
/* 04A4 */ add.s  $f10, $f6, $f8
/* 04A8 */ swc1   $f4, 0x10($s0)
/* 04AC */ addiu  $a1, $zero, 0x114
/* 04B0 */ swc1   $f10, 0x14($s0)
/* 04B4 */ lw     $t9, GOT_objNewPlacement($gp)
/* 04B8 */ jalr   $t9
/* 04BC */ nop
/* 04C0 */ lw     $gp, 0x28($sp)
/* 04C4 */ addiu  $v1, $zero, 0xFF
/* 04C8 */ addiu  $t8, $zero, 0x2
/* 04CC */ addiu  $t0, $zero, 0x1
/* 04D0 */ sb     $v1, 0x6($v0)
/* 04D4 */ sb     $v1, 0x7($v0)
/* 04D8 */ sb     $t8, 0x4($v0)
/* 04DC */ sb     $t0, 0x5($v0)
/* 04E0 */ lwc1   $f4, 0x84($sp)
/* 04E4 */ or     $a0, $v0, $zero
/* 04E8 */ addiu  $a1, $zero, 0x5
/* 04EC */ swc1   $f4, 0x8($v0)
/* 04F0 */ lwc1   $f6, 0x80($sp)
/* 04F4 */ addiu  $a2, $zero, -0x1
/* 04F8 */ addiu  $a3, $zero, -0x1
/* 04FC */ swc1   $f6, 0xC($v0)
/* 0500 */ lwc1   $f8, 0x7C($sp)
/* 0504 */ swc1   $f8, 0x10($v0)
/* 0508 */ lw     $t9, GOT_objSetupObject($gp)
/* 050C */ sw     $zero, 0x10($sp)
/* 0510 */ jalr   $t9
/* 0514 */ nop
/* 0518 */ lw     $gp, 0x28($sp)
/* 051C */ sw     $v0, 0x90($sp)
/* 0520 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0524 */ jalr   $t9
/* 0528 */ nop
/* 052C */ lw     $v1, 0x90($sp)
/* 0530 */ lwc1   $f10, 0x18($v0)
/* 0534 */ lui    $at, 0x41F0
/* 0538 */ lwc1   $f4, 0xC($v1)
/* 053C */ mtc1   $at, $f8
/* 0540 */ lwc1   $f6, 0x1C($v0)
/* 0544 */ sub.s  $f14, $f10, $f4
/* 0548 */ lwc1   $f4, 0x10($v1)
/* 054C */ lw     $gp, 0x28($sp)
/* 0550 */ sub.s  $f10, $f6, $f8
/* 0554 */ lwc1   $f6, 0x20($v0)
/* 0558 */ lwc1   $f8, 0x14($v1)
/* 055C */ lw     $t9, GOT_sqrtf($gp)
/* 0560 */ sub.s  $f16, $f10, $f4
/* 0564 */ mul.s  $f10, $f14, $f14
/* 0568 */ swc1   $f14, 0x78($sp)
/* 056C */ sub.s  $f18, $f6, $f8
/* 0570 */ mul.s  $f4, $f16, $f16
/* 0574 */ swc1   $f16, 0x74($sp)
/* 0578 */ mul.s  $f8, $f18, $f18
/* 057C */ swc1   $f18, 0x70($sp)
/* 0580 */ add.s  $f6, $f10, $f4
/* 0584 */ jalr   $t9
/* 0588 */ add.s  $f12, $f6, $f8
/* 058C */ lui    $at, 0x41F0
/* 0590 */ mtc1   $at, $f10
/* 0594 */ lwc1   $f14, 0x78($sp)
/* 0598 */ lwc1   $f16, 0x74($sp)
/* 059C */ div.s  $f2, $f10, $f0
/* 05A0 */ lwc1   $f18, 0x70($sp)
/* 05A4 */ lw     $v1, 0x90($sp)
/* 05A8 */ lw     $gp, 0x28($sp)
/* 05AC */ addiu  $t1, $zero, 0x78
/* 05B0 */ sw     $t1, 0xDC($v1)
/* 05B4 */ mul.s  $f4, $f14, $f2
/* 05B8 */ nop
/* 05BC */ mul.s  $f6, $f16, $f2
/* 05C0 */ nop
/* 05C4 */ mul.s  $f8, $f18, $f2
/* 05C8 */ swc1   $f4, 0x24($v1)
/* 05CC */ swc1   $f6, 0x28($v1)
/* 05D0 */ swc1   $f8, 0x2C($v1)
/* 05D4 */ lw     $t2, 0x48($sp)
/* 05D8 */ lw     $t3, 0x0($t2)
/* 05DC */ sw     $t3, 0xE0($v1)
/* 05E0 */ lbu    $t4, 0x3B($sp)
.L5E4:
/* 05E4 */ addiu  $at, $zero, 0x1
/* 05E8 */ bne    $t4, $at, .L72C
/* 05EC */ nop
/* 05F0 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 05F4 */ sw     $zero, 0x10($sp)
/* 05F8 */ sw     $zero, 0x14($sp)
/* 05FC */ lw     $t5, 0x0($t5)
/* 0600 */ sw     $zero, 0x18($sp)
/* 0604 */ or     $a0, $zero, $zero
/* 0608 */ lw     $t6, 0x0($t5)
/* 060C */ addiu  $a1, $zero, 0x17A
/* 0610 */ addiu  $a2, $zero, 0x2B
/* 0614 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 0618 */ or     $a3, $zero, $zero
/* 061C */ jalr   $t9
/* 0620 */ nop
/* 0624 */ lw     $gp, 0x28($sp)
/* 0628 */ lw     $t9, GOT_objGetPlayer($gp)
/* 062C */ jalr   $t9
/* 0630 */ nop
/* 0634 */ lw     $gp, 0x28($sp)
/* 0638 */ sw     $v0, 0x88($sp)
/* 063C */ addiu  $a0, $zero, 0x18
/* 0640 */ lw     $t9, GOT_objNewPlacement($gp)
/* 0644 */ addiu  $a1, $zero, 0x138
/* 0648 */ jalr   $t9
/* 064C */ nop
/* 0650 */ lw     $t7, 0x88($sp)
/* 0654 */ sw     $v0, 0x94($sp)
/* 0658 */ lui    $at, 0x42C8
/* 065C */ mtc1   $at, $f4
/* 0660 */ lwc1   $f10, 0x18($t7)
/* 0664 */ lw     $gp, 0x28($sp)
/* 0668 */ addiu  $a0, $zero, -0x6
/* 066C */ add.s  $f6, $f10, $f4
/* 0670 */ addiu  $a1, $zero, 0x6
/* 0674 */ swc1   $f6, 0x8($v0)
/* 0678 */ lw     $t9, GOT_mathRnd($gp)
/* 067C */ jalr   $t9
/* 0680 */ nop
/* 0684 */ mtc1   $v0, $f8
/* 0688 */ lw     $t8, 0x88($sp)
/* 068C */ lui    $at, 0x4248
/* 0690 */ cvt.s.w $f10, $f8
/* 0694 */ lwc1   $f4, 0x1C($t8)
/* 0698 */ mtc1   $at, $f8
/* 069C */ lw     $t0, 0x94($sp)
/* 06A0 */ lw     $gp, 0x28($sp)
/* 06A4 */ addiu  $a0, $zero, -0x6
/* 06A8 */ add.s  $f6, $f10, $f4
/* 06AC */ addiu  $a1, $zero, 0x6
/* 06B0 */ add.s  $f10, $f6, $f8
/* 06B4 */ swc1   $f10, 0xC($t0)
/* 06B8 */ lw     $t9, GOT_mathRnd($gp)
/* 06BC */ jalr   $t9
/* 06C0 */ nop
/* 06C4 */ mtc1   $v0, $f4
/* 06C8 */ lw     $t1, 0x88($sp)
/* 06CC */ lui    $at, 0x4234
/* 06D0 */ cvt.s.w $f6, $f4
/* 06D4 */ lwc1   $f8, 0x20($t1)
/* 06D8 */ mtc1   $at, $f4
/* 06DC */ lw     $a0, 0x94($sp)
/* 06E0 */ lw     $gp, 0x28($sp)
/* 06E4 */ addiu  $t2, $zero, 0x2
/* 06E8 */ add.s  $f10, $f6, $f8
/* 06EC */ addiu  $t3, $zero, 0x1
/* 06F0 */ addiu  $t4, $zero, 0xFF
/* 06F4 */ addiu  $t5, $zero, 0xFF
/* 06F8 */ add.s  $f6, $f10, $f4
/* 06FC */ sb     $t2, 0x4($a0)
/* 0700 */ sb     $t3, 0x5($a0)
/* 0704 */ sb     $t4, 0x6($a0)
/* 0708 */ swc1   $f6, 0x10($a0)
/* 070C */ sb     $t5, 0x7($a0)
/* 0710 */ lw     $t9, GOT_objSetupObject($gp)
/* 0714 */ sw     $zero, 0x10($sp)
/* 0718 */ addiu  $a1, $zero, 0x5
/* 071C */ addiu  $a2, $zero, -0x1
/* 0720 */ jalr   $t9
/* 0724 */ addiu  $a3, $zero, -0x1
/* 0728 */ lw     $gp, 0x28($sp)
.L72C:
/* 072C */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0730 */ lw     $a2, GOT_D_8008C958($gp)
/* 0734 */ lui    $a1, 0x3BA3
/* 0738 */ ori    $a1, $a1, 0xD70A
/* 073C */ or     $a0, $s0, $zero
/* 0740 */ or     $a3, $zero, $zero
/* 0744 */ jalr   $t9
/* 0748 */ lw     $a2, 0x0($a2)
/* 074C */ lw     $gp, 0x28($sp)
/* 0750 */ lw     $t6, 0x58($sp)
/* 0754 */ lw     $at, GOT_data($gp)
/* 0758 */ sw     $t6, %lo(data_0)($at)
.L75C:
/* 075C */ lw     $ra, 0x2C($sp)
.L760:
/* 0760 */ lw     $s0, 0x24($sp)
/* 0764 */ addiu  $sp, $sp, 0x98
/* 0768 */ jr     $ra
/* 076C */ nop

# export 2
glabel SB_ShipHead_update
/* 0770 */ lui    $gp, 0x0
/* 0774 */ ori    $gp, $gp, 0x0
/* 0778 */ nop
/* 077C */ lw     $v0, 0xB8($a0)
/* 0780 */ lh     $v1, 0x4($v0)
/* 0784 */ blez   $v1, .L7B4
/* 0788 */ nop
/* 078C */ lw     $t6, GOT_D_8008C950($gp)
/* 0790 */ lbu    $t6, 0x0($t6)
/* 0794 */ sll    $t7, $t6, 2
/* 0798 */ subu   $t7, $t7, $t6
/* 079C */ subu   $t8, $v1, $t7
/* 07A0 */ sh     $t8, 0x4($v0)
/* 07A4 */ lh     $t9, 0x4($v0)
/* 07A8 */ bgez   $t9, .L7B4
/* 07AC */ nop
/* 07B0 */ sh     $zero, 0x4($v0)
.L7B4:
/* 07B4 */ jr     $ra
/* 07B8 */ nop

# export 3
glabel SB_ShipHead_print
/* 07BC */ lui    $gp, 0x0
/* 07C0 */ ori    $gp, $gp, 0x0
/* 07C4 */ nop
/* 07C8 */ addiu  $sp, $sp, -0x50
/* 07CC */ sw     $ra, 0x24($sp)
/* 07D0 */ sw     $gp, 0x20($sp)
/* 07D4 */ sw     $a0, 0x50($sp)
/* 07D8 */ sw     $a1, 0x54($sp)
/* 07DC */ sw     $a2, 0x58($sp)
/* 07E0 */ sw     $a3, 0x5C($sp)
/* 07E4 */ lb     $t6, 0x67($sp)
/* 07E8 */ lw     $t7, 0x50($sp)
/* 07EC */ beql   $t6, $zero, .LA1C
/* 07F0 */ lw     $ra, 0x24($sp)
/* 07F4 */ lw     $v0, 0xB8($t7)
/* 07F8 */ addiu  $t8, $zero, 0xFF
/* 07FC */ addiu  $a0, $zero, 0xFF
/* 0800 */ lh     $v1, 0x4($v0)
/* 0804 */ beqz   $v1, .L82C
/* 0808 */ subu   $a1, $t8, $v1
/* 080C */ sll    $t9, $a1, 16
/* 0810 */ sra    $a1, $t9, 16
/* 0814 */ lw     $t9, GOT_objSetNextTint($gp)
/* 0818 */ sll    $a2, $a1, 16
/* 081C */ sra    $t1, $a2, 16
/* 0820 */ jalr   $t9
/* 0824 */ or     $a2, $t1, $zero
/* 0828 */ lw     $gp, 0x20($sp)
.L82C:
/* 082C */ lw     $t9, GOT_objDrawModel($gp)
/* 0830 */ lui    $at, 0x3F80
/* 0834 */ mtc1   $at, $f4
/* 0838 */ lw     $t2, 0x60($sp)
/* 083C */ lw     $a0, 0x50($sp)
/* 0840 */ lw     $a1, 0x54($sp)
/* 0844 */ lw     $a2, 0x58($sp)
/* 0848 */ lw     $a3, 0x5C($sp)
/* 084C */ sw     $t2, 0x10($sp)
/* 0850 */ jalr   $t9
/* 0854 */ swc1   $f4, 0x14($sp)
/* 0858 */ lw     $t3, 0x50($sp)
/* 085C */ lw     $gp, 0x20($sp)
/* 0860 */ lw     $a0, 0x30($t3)
/* 0864 */ beql   $a0, $zero, .LA1C
/* 0868 */ lw     $ra, 0x24($sp)
/* 086C */ lh     $t4, 0x46($a0)
/* 0870 */ addiu  $at, $zero, 0x8E
/* 0874 */ bnel   $t4, $at, .LA1C
/* 0878 */ lw     $ra, 0x24($sp)
/* 087C */ lw     $t5, 0x68($a0)
/* 0880 */ lw     $t6, 0x0($t5)
/* 0884 */ lw     $t9, 0x2C($t6)
/* 0888 */ jalr   $t9
/* 088C */ nop
/* 0890 */ beqz   $v0, .LA18
/* 0894 */ lw     $gp, 0x20($sp)
/* 0898 */ addiu  $at, $zero, 0x2
/* 089C */ beq    $v0, $at, .LA18
/* 08A0 */ addiu  $a1, $zero, 0x2
/* 08A4 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 08A8 */ lui    $at, 0x3F80
/* 08AC */ mtc1   $at, $f6
/* 08B0 */ addiu  $t7, $sp, 0x4C
/* 08B4 */ sh     $zero, 0x38($sp)
/* 08B8 */ sh     $zero, 0x3C($sp)
/* 08BC */ sh     $zero, 0x3A($sp)
/* 08C0 */ sw     $t7, 0x10($sp)
/* 08C4 */ lw     $a0, 0x50($sp)
/* 08C8 */ addiu  $a2, $sp, 0x44
/* 08CC */ addiu  $a3, $sp, 0x48
/* 08D0 */ sw     $zero, 0x14($sp)
/* 08D4 */ jalr   $t9
/* 08D8 */ swc1   $f6, 0x40($sp)
/* 08DC */ bnez   $v0, .LA18
/* 08E0 */ lw     $gp, 0x20($sp)
/* 08E4 */ lw     $t9, GOT_mathRnd($gp)
/* 08E8 */ or     $a0, $zero, $zero
/* 08EC */ addiu  $a1, $zero, 0x3
/* 08F0 */ jalr   $t9
/* 08F4 */ nop
/* 08F8 */ bnez   $v0, .L93C
/* 08FC */ lw     $gp, 0x20($sp)
/* 0900 */ lw     $t0, GOT_gDLL_partfx($gp)
/* 0904 */ addiu  $t8, $zero, -0x1
/* 0908 */ sw     $t8, 0x10($sp)
/* 090C */ lw     $t0, 0x0($t0)
/* 0910 */ sw     $zero, 0x14($sp)
/* 0914 */ lui    $a3, 0x20
/* 0918 */ lw     $t1, 0x0($t0)
/* 091C */ ori    $a3, $a3, 0x1
/* 0920 */ lw     $a0, 0x50($sp)
/* 0924 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 0928 */ addiu  $a1, $zero, 0xA3
/* 092C */ addiu  $a2, $sp, 0x38
/* 0930 */ jalr   $t9
/* 0934 */ nop
/* 0938 */ lw     $gp, 0x20($sp)
.L93C:
/* 093C */ lw     $t9, GOT_mathRnd($gp)
/* 0940 */ or     $a0, $zero, $zero
/* 0944 */ addiu  $a1, $zero, 0x3
/* 0948 */ jalr   $t9
/* 094C */ nop
/* 0950 */ bnez   $v0, .L994
/* 0954 */ lw     $gp, 0x20($sp)
/* 0958 */ lw     $t3, GOT_gDLL_partfx($gp)
/* 095C */ addiu  $t2, $zero, -0x1
/* 0960 */ sw     $t2, 0x10($sp)
/* 0964 */ lw     $t3, 0x0($t3)
/* 0968 */ sw     $zero, 0x14($sp)
/* 096C */ lui    $a3, 0x20
/* 0970 */ lw     $t4, 0x0($t3)
/* 0974 */ ori    $a3, $a3, 0x1
/* 0978 */ lw     $a0, 0x50($sp)
/* 097C */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 0980 */ addiu  $a1, $zero, 0xA6
/* 0984 */ addiu  $a2, $sp, 0x38
/* 0988 */ jalr   $t9
/* 098C */ nop
/* 0990 */ lw     $gp, 0x20($sp)
.L994:
/* 0994 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 0998 */ addiu  $t5, $sp, 0x4C
/* 099C */ sw     $t5, 0x10($sp)
/* 09A0 */ lw     $a0, 0x50($sp)
/* 09A4 */ addiu  $a1, $zero, 0x8
/* 09A8 */ addiu  $a2, $sp, 0x44
/* 09AC */ addiu  $a3, $sp, 0x48
/* 09B0 */ jalr   $t9
/* 09B4 */ sw     $zero, 0x14($sp)
/* 09B8 */ bnez   $v0, .LA18
/* 09BC */ lw     $gp, 0x20($sp)
/* 09C0 */ lw     $t9, GOT_mathRnd($gp)
/* 09C4 */ or     $a0, $zero, $zero
/* 09C8 */ addiu  $a1, $zero, 0x6
/* 09CC */ jalr   $t9
/* 09D0 */ nop
/* 09D4 */ bnez   $v0, .LA18
/* 09D8 */ lw     $gp, 0x20($sp)
/* 09DC */ lw     $t7, GOT_gDLL_partfx($gp)
/* 09E0 */ addiu  $t6, $zero, -0x1
/* 09E4 */ sw     $t6, 0x10($sp)
/* 09E8 */ lw     $t7, 0x0($t7)
/* 09EC */ sw     $zero, 0x14($sp)
/* 09F0 */ lui    $a3, 0x20
/* 09F4 */ lw     $t8, 0x0($t7)
/* 09F8 */ ori    $a3, $a3, 0x1
/* 09FC */ lw     $a0, 0x50($sp)
/* 0A00 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0A04 */ addiu  $a1, $zero, 0xA4
/* 0A08 */ addiu  $a2, $sp, 0x38
/* 0A0C */ jalr   $t9
/* 0A10 */ nop
/* 0A14 */ lw     $gp, 0x20($sp)
.LA18:
/* 0A18 */ lw     $ra, 0x24($sp)
.LA1C:
/* 0A1C */ addiu  $sp, $sp, 0x50
/* 0A20 */ jr     $ra
/* 0A24 */ nop

# export 4
glabel SB_ShipHead_free
/* 0A28 */ lui    $gp, 0x0
/* 0A2C */ ori    $gp, $gp, 0x0
/* 0A30 */ nop
/* 0A34 */ addiu  $sp, $sp, -0x20
/* 0A38 */ sw     $ra, 0x1C($sp)
/* 0A3C */ sw     $gp, 0x18($sp)
/* 0A40 */ sw     $a1, 0x24($sp)
/* 0A44 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0A48 */ addiu  $a1, $zero, 0x4
/* 0A4C */ jalr   $t9
/* 0A50 */ nop
/* 0A54 */ lw     $gp, 0x18($sp)
/* 0A58 */ lw     $ra, 0x1C($sp)
/* 0A5C */ addiu  $sp, $sp, 0x20
/* 0A60 */ jr     $ra
/* 0A64 */ nop

# export 5
glabel SB_ShipHead_getModelFlags
/* 0A68 */ sw     $a0, 0x0($sp)
/* 0A6C */ addiu  $v0, $zero, 0x1
/* 0A70 */ jr     $ra
/* 0A74 */ nop

# export 6
glabel SB_ShipHead_getStateSize
/* 0A78 */ sw     $a0, 0x0($sp)
/* 0A7C */ sw     $a1, 0x4($sp)
/* 0A80 */ addiu  $v0, $zero, 0x8
/* 0A84 */ jr     $ra
/* 0A88 */ nop
/* 0A8C */ nop

dll_rodata
ro_0:
    .asciz "CASE3\n"
    .balign 4
    .asciz "CASE4\n"
    .balign 4
    .asciz "CASE5\n"
    .balign 4
    .asciz "CASE8\n"
    .balign 4

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
