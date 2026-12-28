# DLL 643 (id 0x81B2): DFP_DoorSwitch2 (objects: DFP_DoorSwitch2, DFP_DoorSwitch)
# text 0x9B0, rodata 0x10, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DFP_DoorSwitch2_ctor
dll_dtor   DFP_DoorSwitch2_dtor
dll_export DFP_DoorSwitch2_setup  # 0
dll_export DFP_DoorSwitch2_control  # 1
dll_export DFP_DoorSwitch2_update  # 2
dll_export DFP_DoorSwitch2_print  # 3
dll_export DFP_DoorSwitch2_free  # 4
dll_export DFP_DoorSwitch2_getModelFlags  # 5
dll_export DFP_DoorSwitch2_getStateSize  # 6
dll_header_end

dll_got
got_import dllLoad, 0x10
got_import bitTableGet, 0x14
got_import gDLL_gameplay, 0x18
got_import dllFree, 0x1C
got_import gDLL_expgfx, 0x20
got_import gDLL_amsfx, 0x24
got_import objGetPlayer, 0x28
got_import objFindTexture, 0x2C
got_import D_8008C958, 0x30
got_import gDLL_hud, 0x34
got_import vec3fDistance, 0x38
got_import gDLL_animseq, 0x3C
got_import bitTableSet, 0x40
dll_gp_relocs
    .word DFP_DoorSwitch2_setup
    .word DFP_DoorSwitch2_control
    .word DFP_DoorSwitch2_free
    .word DFP_DoorSwitch2_controlPulsing
    .word DFP_DoorSwitch2_controlItem
    .word DFP_DoorSwitch2_controlBit
dll_data_relocs
dll_got_end

dll_text

glabel DFP_DoorSwitch2_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFP_DoorSwitch2_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFP_DoorSwitch2_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a1, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x2C($sp)
/* 003C */ or     $a3, $a0, $zero
/* 0040 */ lb     $t6, 0x18($a2)
/* 0044 */ lw     $t8, GOT_text($gp)
/* 0048 */ lw     $v1, 0xB8($a3)
/* 004C */ lwc1   $f4, 0x10($a3)
/* 0050 */ sll    $t7, $t6, 8
/* 0054 */ addiu  $t8, $t8, %lo(DFP_DoorSwitch2_emptySeqCallback)
/* 0058 */ sh     $t7, 0x0($a3)
/* 005C */ sw     $t8, 0xBC($a3)
/* 0060 */ swc1   $f4, 0x0($v1)
/* 0064 */ lb     $t9, 0x19($a2)
/* 0068 */ addiu  $t2, $zero, 0x4
/* 006C */ addiu  $a0, $zero, 0x1003
/* 0070 */ sb     $t9, 0x13($v1)
/* 0074 */ lh     $t0, 0x1E($a2)
/* 0078 */ addiu  $a1, $zero, 0x1
/* 007C */ sh     $t0, 0xC($v1)
/* 0080 */ lh     $t1, 0x20($a2)
/* 0084 */ sh     $zero, 0x10($v1)
/* 0088 */ sb     $t2, 0x14($v1)
/* 008C */ sh     $t1, 0xE($v1)
/* 0090 */ lw     $t9, GOT_dllLoad($gp)
/* 0094 */ sw     $a3, 0x28($sp)
/* 0098 */ sw     $v1, 0x24($sp)
/* 009C */ jalr   $t9
/* 00A0 */ nop
/* 00A4 */ lw     $gp, 0x18($sp)
/* 00A8 */ lw     $v1, 0x24($sp)
/* 00AC */ lw     $a3, 0x28($sp)
/* 00B0 */ lw     $at, GOT_data($gp)
/* 00B4 */ lw     $t9, GOT_bitTableGet($gp)
/* 00B8 */ sw     $v0, %lo(data_4)($at)
/* 00BC */ lh     $a0, 0xC($v1)
/* 00C0 */ sw     $v1, 0x24($sp)
/* 00C4 */ jalr   $t9
/* 00C8 */ sw     $a3, 0x28($sp)
/* 00CC */ lw     $gp, 0x18($sp)
/* 00D0 */ lw     $v1, 0x24($sp)
/* 00D4 */ beqz   $v0, .LF8
/* 00D8 */ lw     $a3, 0x28($sp)
/* 00DC */ lwc1   $f6, 0x10($a3)
/* 00E0 */ lui    $at, 0x4206
/* 00E4 */ mtc1   $at, $f10
/* 00E8 */ swc1   $f6, 0x0($v1)
/* 00EC */ lwc1   $f8, 0x10($a3)
/* 00F0 */ sub.s  $f16, $f8, $f10
/* 00F4 */ swc1   $f16, 0x10($a3)
.LF8:
/* 00F8 */ lhu    $t3, 0xB0($a3)
/* 00FC */ ori    $t4, $t3, 0x6000
/* 0100 */ sh     $t4, 0xB0($a3)
/* 0104 */ lw     $ra, 0x1C($sp)
/* 0108 */ jr     $ra
/* 010C */ addiu  $sp, $sp, 0x28

# export 1
glabel DFP_DoorSwitch2_control
/* 0110 */ lui    $gp, 0x0
/* 0114 */ ori    $gp, $gp, 0x0
/* 0118 */ nop
/* 011C */ addiu  $sp, $sp, -0x28
/* 0120 */ sw     $ra, 0x1C($sp)
/* 0124 */ sw     $gp, 0x18($sp)
/* 0128 */ or     $a1, $a0, $zero
/* 012C */ lw     $t6, 0xB8($a1)
/* 0130 */ lw     $t9, GOT_gDLL_gameplay($gp)
/* 0134 */ sw     $t6, 0x24($sp)
/* 0138 */ lbu    $t7, 0xAF($a1)
/* 013C */ lb     $a0, 0xAC($a1)
/* 0140 */ ori    $t8, $t7, 0x8
/* 0144 */ sb     $t8, 0xAF($a1)
/* 0148 */ lw     $t9, 0x0($t9)
/* 014C */ sw     $a1, 0x28($sp)
/* 0150 */ lw     $t0, 0x0($t9)
/* 0154 */ lw     $t9, 0x40($t0)  # gDLL_gameplay[15]
/* 0158 */ jalr   $t9
/* 015C */ nop
/* 0160 */ addiu  $a0, $zero, 0x1
/* 0164 */ lw     $gp, 0x18($sp)
/* 0168 */ beq    $a0, $v0, .L194
/* 016C */ lw     $a1, 0x28($sp)
/* 0170 */ addiu  $at, $zero, 0x2
/* 0174 */ beq    $v0, $at, .L1A4
/* 0178 */ addiu  $at, $zero, 0x3
/* 017C */ beq    $v0, $at, .L1B4
/* 0180 */ nop
/* 0184 */ lw     $at, GOT_data($gp)
/* 0188 */ addiu  $t1, $zero, 0x2E8
/* 018C */ b      .L1C0
/* 0190 */ sw     $t1, %lo(data_0)($at)
.L194:
/* 0194 */ lw     $at, GOT_data($gp)
/* 0198 */ addiu  $t2, $zero, 0x2E8
/* 019C */ b      .L1C0
/* 01A0 */ sw     $t2, %lo(data_0)($at)
.L1A4:
/* 01A4 */ lw     $at, GOT_data($gp)
/* 01A8 */ addiu  $t3, $zero, 0x83A
/* 01AC */ b      .L1C0
/* 01B0 */ sw     $t3, %lo(data_0)($at)
.L1B4:
/* 01B4 */ lw     $at, GOT_data($gp)
/* 01B8 */ addiu  $t4, $zero, 0x7BD
/* 01BC */ sw     $t4, %lo(data_0)($at)
.L1C0:
/* 01C0 */ lh     $v0, 0x46($a1)
/* 01C4 */ addiu  $at, $zero, 0x42D
/* 01C8 */ bnel   $v0, $at, .L1F0
/* 01CC */ addiu  $at, $zero, 0x491
/* 01D0 */ lw     $t9, GOT_text($gp)
/* 01D4 */ or     $a0, $a1, $zero
/* 01D8 */ addiu  $t9, $t9, %lo(DFP_DoorSwitch2_controlPulsing)
/* 01DC */ jalr   $t9
/* 01E0 */ nop
/* 01E4 */ b      .L238
/* 01E8 */ lw     $gp, 0x18($sp)
/* 01EC */ addiu  $at, $zero, 0x491
.L1F0:
/* 01F0 */ bne    $v0, $at, .L238
/* 01F4 */ lw     $t5, 0x24($sp)
/* 01F8 */ lbu    $t6, 0x13($t5)
/* 01FC */ bne    $a0, $t6, .L220
/* 0200 */ nop
/* 0204 */ lw     $t9, GOT_text($gp)
/* 0208 */ or     $a0, $a1, $zero
/* 020C */ addiu  $t9, $t9, %lo(DFP_DoorSwitch2_controlBit)
/* 0210 */ jalr   $t9
/* 0214 */ nop
/* 0218 */ b      .L238
/* 021C */ lw     $gp, 0x18($sp)
.L220:
/* 0220 */ lw     $t9, GOT_text($gp)
/* 0224 */ or     $a0, $a1, $zero
/* 0228 */ addiu  $t9, $t9, %lo(DFP_DoorSwitch2_controlItem)
/* 022C */ jalr   $t9
/* 0230 */ nop
/* 0234 */ lw     $gp, 0x18($sp)
.L238:
/* 0238 */ lw     $ra, 0x1C($sp)
/* 023C */ addiu  $sp, $sp, 0x28
/* 0240 */ jr     $ra
/* 0244 */ nop

# export 2
glabel DFP_DoorSwitch2_update
/* 0248 */ sw     $a0, 0x0($sp)
/* 024C */ jr     $ra
/* 0250 */ nop

# export 3
glabel DFP_DoorSwitch2_print
/* 0254 */ sw     $a0, 0x0($sp)
/* 0258 */ sw     $a1, 0x4($sp)
/* 025C */ sw     $a2, 0x8($sp)
/* 0260 */ sw     $a3, 0xC($sp)
/* 0264 */ jr     $ra
/* 0268 */ nop

# export 4
glabel DFP_DoorSwitch2_free
/* 026C */ lui    $gp, 0x0
/* 0270 */ ori    $gp, $gp, 0x0
/* 0274 */ nop
/* 0278 */ addiu  $sp, $sp, -0x28
/* 027C */ sw     $ra, 0x1C($sp)
/* 0280 */ sw     $gp, 0x18($sp)
/* 0284 */ sw     $a1, 0x2C($sp)
/* 0288 */ or     $a2, $a0, $zero
/* 028C */ lw     $a1, GOT_data($gp)
/* 0290 */ lw     $v0, 0xB8($a2)
/* 0294 */ lw     $a1, %lo(data_4)($a1)
/* 0298 */ beqz   $a1, .L2C0
/* 029C */ nop
/* 02A0 */ lw     $t9, GOT_dllFree($gp)
/* 02A4 */ or     $a0, $a1, $zero
/* 02A8 */ sw     $v0, 0x24($sp)
/* 02AC */ jalr   $t9
/* 02B0 */ sw     $a2, 0x28($sp)
/* 02B4 */ lw     $gp, 0x18($sp)
/* 02B8 */ lw     $v0, 0x24($sp)
/* 02BC */ lw     $a2, 0x28($sp)
.L2C0:
/* 02C0 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 02C4 */ sw     $v0, 0x24($sp)
/* 02C8 */ or     $a0, $a2, $zero
/* 02CC */ lw     $t6, 0x0($t6)
/* 02D0 */ lw     $t7, 0x0($t6)
/* 02D4 */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 02D8 */ jalr   $t9
/* 02DC */ nop
/* 02E0 */ lw     $v0, 0x24($sp)
/* 02E4 */ lw     $gp, 0x18($sp)
/* 02E8 */ lw     $a0, 0x4($v0)
/* 02EC */ beql   $a0, $zero, .L320
/* 02F0 */ lw     $a0, 0x8($v0)
/* 02F4 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 02F8 */ sw     $v0, 0x24($sp)
/* 02FC */ lw     $t8, 0x0($t8)
/* 0300 */ lw     $t0, 0x0($t8)
/* 0304 */ lw     $t9, 0x1C($t0)  # gDLL_amsfx[6]
/* 0308 */ jalr   $t9
/* 030C */ nop
/* 0310 */ lw     $v0, 0x24($sp)
/* 0314 */ lw     $gp, 0x18($sp)
/* 0318 */ sw     $zero, 0x4($v0)
/* 031C */ lw     $a0, 0x8($v0)
.L320:
/* 0320 */ beql   $a0, $zero, .L354
/* 0324 */ lw     $ra, 0x1C($sp)
/* 0328 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 032C */ sw     $v0, 0x24($sp)
/* 0330 */ lw     $t1, 0x0($t1)
/* 0334 */ lw     $t2, 0x0($t1)
/* 0338 */ lw     $t9, 0x1C($t2)  # gDLL_amsfx[6]
/* 033C */ jalr   $t9
/* 0340 */ nop
/* 0344 */ lw     $v0, 0x24($sp)
/* 0348 */ lw     $gp, 0x18($sp)
/* 034C */ sw     $zero, 0x8($v0)
/* 0350 */ lw     $ra, 0x1C($sp)
.L354:
/* 0354 */ addiu  $sp, $sp, 0x28
/* 0358 */ jr     $ra
/* 035C */ nop

# export 5
glabel DFP_DoorSwitch2_getModelFlags
/* 0360 */ sw     $a0, 0x0($sp)
/* 0364 */ or     $v0, $zero, $zero
/* 0368 */ jr     $ra
/* 036C */ nop

# export 6
glabel DFP_DoorSwitch2_getStateSize
/* 0370 */ sw     $a0, 0x0($sp)
/* 0374 */ sw     $a1, 0x4($sp)
/* 0378 */ addiu  $v0, $zero, 0x18
/* 037C */ jr     $ra
/* 0380 */ nop

# object 0x42D: pulses and hums, sinks 33.5 and sets its bit after the item was used
glabel DFP_DoorSwitch2_controlPulsing
/* 0384 */ lui    $gp, 0x0
/* 0388 */ ori    $gp, $gp, 0x0
/* 038C */ nop
/* 0390 */ addiu  $sp, $sp, -0x48
/* 0394 */ sw     $s1, 0x2C($sp)
/* 0398 */ or     $s1, $a0, $zero
/* 039C */ sw     $ra, 0x34($sp)
/* 03A0 */ sw     $gp, 0x30($sp)
/* 03A4 */ sw     $s0, 0x28($sp)
/* 03A8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 03AC */ lw     $s0, 0xB8($s1)
/* 03B0 */ addiu  $t6, $zero, 0x1
/* 03B4 */ jalr   $t9
/* 03B8 */ sh     $t6, 0x42($sp)
/* 03BC */ lw     $gp, 0x30($sp)
/* 03C0 */ beqz   $v0, .L6C8
/* 03C4 */ sw     $v0, 0x38($sp)
/* 03C8 */ lh     $a0, 0xE($s0)
/* 03CC */ addiu  $at, $zero, -0x1
/* 03D0 */ beq    $a0, $at, .L3EC
/* 03D4 */ nop
/* 03D8 */ lw     $t9, GOT_bitTableGet($gp)
/* 03DC */ jalr   $t9
/* 03E0 */ nop
/* 03E4 */ lw     $gp, 0x30($sp)
/* 03E8 */ sh     $v0, 0x42($sp)
.L3EC:
/* 03EC */ lw     $t9, GOT_bitTableGet($gp)
/* 03F0 */ lh     $a0, 0xC($s0)
/* 03F4 */ jalr   $t9
/* 03F8 */ nop
/* 03FC */ sll    $t7, $v0, 16
/* 0400 */ sra    $t8, $t7, 16
/* 0404 */ bnez   $t8, .L6C8
/* 0408 */ lw     $gp, 0x30($sp)
/* 040C */ lh     $t9, 0x42($sp)
/* 0410 */ beql   $t9, $zero, .L6CC
/* 0414 */ lw     $ra, 0x34($sp)
/* 0418 */ lbu    $t0, 0xAF($s1)
/* 041C */ andi   $t1, $t0, 0xFFF7
/* 0420 */ sb     $t1, 0xAF($s1)
/* 0424 */ lw     $t2, 0x4($s0)
/* 0428 */ bnez   $t2, .L468
/* 042C */ nop
/* 0430 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0434 */ sw     $zero, 0x10($sp)
/* 0438 */ sw     $zero, 0x14($sp)
/* 043C */ lw     $t3, 0x0($t3)
/* 0440 */ sw     $zero, 0x18($sp)
/* 0444 */ or     $a0, $s1, $zero
/* 0448 */ lw     $t4, 0x0($t3)
/* 044C */ addiu  $a1, $zero, 0x99D
/* 0450 */ addiu  $a2, $zero, 0x7F
/* 0454 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0458 */ addiu  $a3, $s0, 0x4
/* 045C */ jalr   $t9
/* 0460 */ nop
/* 0464 */ lw     $gp, 0x30($sp)
.L468:
/* 0468 */ lw     $t9, GOT_objFindTexture($gp)
/* 046C */ or     $a0, $s1, $zero
/* 0470 */ or     $a1, $zero, $zero
/* 0474 */ jalr   $t9
/* 0478 */ or     $a2, $zero, $zero
/* 047C */ beqz   $v0, .L4F8
/* 0480 */ lw     $gp, 0x30($sp)
/* 0484 */ lw     $at, GOT_D_8008C958($gp)
/* 0488 */ lb     $a0, 0x14($s0)
/* 048C */ lh     $t5, 0x10($s0)
/* 0490 */ lwc1   $f4, 0x0($at)
/* 0494 */ addiu  $t3, $zero, 0xFF
/* 0498 */ negu   $t4, $a0
/* 049C */ trunc.w.s $f6, $f4
/* 04A0 */ mfc1   $t7, $f6
/* 04A4 */ nop
/* 04A8 */ sll    $t8, $t7, 16
/* 04AC */ sra    $t0, $t8, 16
/* 04B0 */ multu  $a0, $t0
/* 04B4 */ mflo   $t1
/* 04B8 */ addu   $t2, $t5, $t1
/* 04BC */ sh     $t2, 0x10($s0)
/* 04C0 */ lh     $v1, 0x10($s0)
/* 04C4 */ slti   $at, $v1, 0x100
/* 04C8 */ bnez   $at, .L4E0
/* 04CC */ nop
/* 04D0 */ sh     $t3, 0x10($s0)
/* 04D4 */ lh     $v1, 0x10($s0)
/* 04D8 */ b      .L4F4
/* 04DC */ sb     $t4, 0x14($s0)
.L4E0:
/* 04E0 */ bgez   $v1, .L4F4
/* 04E4 */ negu   $t9, $a0
/* 04E8 */ sh     $zero, 0x10($s0)
/* 04EC */ lh     $v1, 0x10($s0)
/* 04F0 */ sb     $t9, 0x14($s0)
.L4F4:
/* 04F4 */ sw     $v1, 0x0($v0)
.L4F8:
/* 04F8 */ lw     $t6, GOT_gDLL_hud($gp)
/* 04FC */ lw     $a0, GOT_data($gp)
/* 0500 */ lw     $t6, 0x0($t6)
/* 0504 */ lw     $a0, %lo(data_0)($a0)
/* 0508 */ lw     $t7, 0x0($t6)
/* 050C */ lw     $t9, 0x20($t7)  # gDLL_hud[7]
/* 0510 */ jalr   $t9
/* 0514 */ nop
/* 0518 */ beqz   $v0, .L584
/* 051C */ lw     $gp, 0x30($sp)
/* 0520 */ lw     $t9, GOT_vec3fDistance($gp)
/* 0524 */ lw     $a1, 0x38($sp)
/* 0528 */ addiu  $a0, $s1, 0x18
/* 052C */ jalr   $t9
/* 0530 */ addiu  $a1, $a1, 0x18
/* 0534 */ lui    $at, 0x42C8
/* 0538 */ mtc1   $at, $f8
/* 053C */ lw     $gp, 0x30($sp)
/* 0540 */ c.lt.s $f0, $f8
/* 0544 */ nop
/* 0548 */ bc1fl  .L588
/* 054C */ lbu    $t1, 0x12($s0)
/* 0550 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 0554 */ or     $a0, $zero, $zero
/* 0558 */ or     $a1, $s1, $zero
/* 055C */ lw     $t8, 0x0($t8)
/* 0560 */ addiu  $a2, $zero, -0x1
/* 0564 */ lw     $t0, 0x0($t8)
/* 0568 */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 056C */ jalr   $t9
/* 0570 */ nop
/* 0574 */ lw     $gp, 0x30($sp)
/* 0578 */ addiu  $t5, $zero, 0x1
/* 057C */ b      .L6C8
/* 0580 */ sb     $t5, 0x12($s0)
.L584:
/* 0584 */ lbu    $t1, 0x12($s0)
.L588:
/* 0588 */ lui    $at, 0x4206
/* 058C */ beql   $t1, $zero, .L6CC
/* 0590 */ lw     $ra, 0x34($sp)
/* 0594 */ lwc1   $f10, 0x0($s0)
/* 0598 */ mtc1   $at, $f16
/* 059C */ lwc1   $f0, 0x10($s1)
/* 05A0 */ sub.s  $f18, $f10, $f16
/* 05A4 */ c.lt.s $f18, $f0
/* 05A8 */ nop
/* 05AC */ bc1fl  .L6CC
/* 05B0 */ lw     $ra, 0x34($sp)
/* 05B4 */ lw     $t2, 0x8($s0)
/* 05B8 */ bnez   $t2, .L5FC
/* 05BC */ nop
/* 05C0 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 05C4 */ sw     $zero, 0x10($sp)
/* 05C8 */ sw     $zero, 0x14($sp)
/* 05CC */ lw     $t3, 0x0($t3)
/* 05D0 */ sw     $zero, 0x18($sp)
/* 05D4 */ or     $a0, $s1, $zero
/* 05D8 */ lw     $t4, 0x0($t3)
/* 05DC */ addiu  $a1, $zero, 0x99C
/* 05E0 */ addiu  $a2, $zero, 0x7F
/* 05E4 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 05E8 */ addiu  $a3, $s0, 0x8
/* 05EC */ jalr   $t9
/* 05F0 */ nop
/* 05F4 */ lw     $gp, 0x30($sp)
/* 05F8 */ lwc1   $f0, 0x10($s1)
.L5FC:
/* 05FC */ lw     $at, GOT_ro($gp)
/* 0600 */ lwc1   $f4, %lo(ro_0)($at)
/* 0604 */ lw     $at, GOT_D_8008C958($gp)
/* 0608 */ lwc1   $f6, 0x0($at)
/* 060C */ lui    $at, 0x4206
/* 0610 */ mtc1   $at, $f18
/* 0614 */ mul.s  $f8, $f4, $f6
/* 0618 */ sub.s  $f10, $f0, $f8
/* 061C */ swc1   $f10, 0x10($s1)
/* 0620 */ lwc1   $f16, 0x0($s0)
/* 0624 */ lwc1   $f4, 0x10($s1)
/* 0628 */ sub.s  $f2, $f16, $f18
/* 062C */ c.le.s $f4, $f2
/* 0630 */ nop
/* 0634 */ bc1fl  .L6CC
/* 0638 */ lw     $ra, 0x34($sp)
/* 063C */ swc1   $f2, 0x10($s1)
/* 0640 */ lw     $t9, GOT_bitTableGet($gp)
/* 0644 */ lh     $a0, 0xC($s0)
/* 0648 */ jalr   $t9
/* 064C */ nop
/* 0650 */ bnez   $v0, .L670
/* 0654 */ lw     $gp, 0x30($sp)
/* 0658 */ lw     $t9, GOT_bitTableSet($gp)
/* 065C */ lh     $a0, 0xC($s0)
/* 0660 */ addiu  $a1, $zero, 0x1
/* 0664 */ jalr   $t9
/* 0668 */ nop
/* 066C */ lw     $gp, 0x30($sp)
.L670:
/* 0670 */ lw     $a0, 0x4($s0)
/* 0674 */ beql   $a0, $zero, .L6A0
/* 0678 */ lw     $a0, 0x8($s0)
/* 067C */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0680 */ lw     $t6, 0x0($t6)
/* 0684 */ lw     $t7, 0x0($t6)
/* 0688 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 068C */ jalr   $t9
/* 0690 */ nop
/* 0694 */ lw     $gp, 0x30($sp)
/* 0698 */ sw     $zero, 0x4($s0)
/* 069C */ lw     $a0, 0x8($s0)
.L6A0:
/* 06A0 */ beql   $a0, $zero, .L6CC
/* 06A4 */ lw     $ra, 0x34($sp)
/* 06A8 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 06AC */ lw     $t8, 0x0($t8)
/* 06B0 */ lw     $t0, 0x0($t8)
/* 06B4 */ lw     $t9, 0x1C($t0)  # gDLL_amsfx[6]
/* 06B8 */ jalr   $t9
/* 06BC */ nop
/* 06C0 */ lw     $gp, 0x30($sp)
/* 06C4 */ sw     $zero, 0x8($s0)
.L6C8:
/* 06C8 */ lw     $ra, 0x34($sp)
.L6CC:
/* 06CC */ lw     $s0, 0x28($sp)
/* 06D0 */ lw     $s1, 0x2C($sp)
/* 06D4 */ jr     $ra
/* 06D8 */ addiu  $sp, $sp, 0x48

# object 0x491: sinks 33.5 and sets its bit after the item was used
glabel DFP_DoorSwitch2_controlItem
/* 06DC */ lui    $gp, 0x0
/* 06E0 */ ori    $gp, $gp, 0x0
/* 06E4 */ nop
/* 06E8 */ addiu  $sp, $sp, -0x20
/* 06EC */ sw     $ra, 0x1C($sp)
/* 06F0 */ sw     $gp, 0x18($sp)
/* 06F4 */ sw     $s0, 0x14($sp)
/* 06F8 */ or     $a1, $a0, $zero
/* 06FC */ lw     $s0, 0xB8($a1)
/* 0700 */ lw     $t9, GOT_bitTableGet($gp)
/* 0704 */ lh     $a0, 0xC($s0)
/* 0708 */ jalr   $t9
/* 070C */ sw     $a1, 0x20($sp)
/* 0710 */ sll    $t6, $v0, 16
/* 0714 */ sra    $t7, $t6, 16
/* 0718 */ lw     $gp, 0x18($sp)
/* 071C */ bnez   $t7, .L838
/* 0720 */ lw     $a1, 0x20($sp)
/* 0724 */ lwc1   $f4, 0x0($s0)
/* 0728 */ lwc1   $f6, 0x10($a1)
/* 072C */ c.eq.s $f4, $f6
/* 0730 */ nop
/* 0734 */ bc1fl  .L7A0
/* 0738 */ lbu    $t3, 0x12($s0)
/* 073C */ lw     $t8, GOT_gDLL_hud($gp)
/* 0740 */ sw     $a1, 0x20($sp)
/* 0744 */ lw     $a0, GOT_data($gp)
/* 0748 */ lw     $t8, 0x0($t8)
/* 074C */ lw     $a0, %lo(data_0)($a0)
/* 0750 */ lw     $t9, 0x0($t8)
/* 0754 */ lw     $t9, 0x20($t9)  # gDLL_hud[7]
/* 0758 */ jalr   $t9
/* 075C */ nop
/* 0760 */ lw     $gp, 0x18($sp)
/* 0764 */ beqz   $v0, .L79C
/* 0768 */ lw     $a1, 0x20($sp)
/* 076C */ lw     $t0, GOT_gDLL_animseq($gp)
/* 0770 */ or     $a0, $zero, $zero
/* 0774 */ addiu  $a2, $zero, -0x1
/* 0778 */ lw     $t0, 0x0($t0)
/* 077C */ lw     $t1, 0x0($t0)
/* 0780 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 0784 */ jalr   $t9
/* 0788 */ nop
/* 078C */ lw     $gp, 0x18($sp)
/* 0790 */ addiu  $t2, $zero, 0x1
/* 0794 */ b      .L838
/* 0798 */ sb     $t2, 0x12($s0)
.L79C:
/* 079C */ lbu    $t3, 0x12($s0)
.L7A0:
/* 07A0 */ lui    $at, 0x4206
/* 07A4 */ beql   $t3, $zero, .L83C
/* 07A8 */ lw     $ra, 0x1C($sp)
/* 07AC */ mtc1   $at, $f12
/* 07B0 */ lwc1   $f8, 0x0($s0)
/* 07B4 */ lwc1   $f0, 0x10($a1)
/* 07B8 */ sub.s  $f10, $f8, $f12
/* 07BC */ c.lt.s $f10, $f0
/* 07C0 */ nop
/* 07C4 */ bc1fl  .L83C
/* 07C8 */ lw     $ra, 0x1C($sp)
/* 07CC */ lw     $at, GOT_ro($gp)
/* 07D0 */ lwc1   $f16, %lo(ro_4)($at)
/* 07D4 */ lw     $at, GOT_D_8008C958($gp)
/* 07D8 */ lwc1   $f18, 0x0($at)
/* 07DC */ mul.s  $f4, $f16, $f18
/* 07E0 */ sub.s  $f6, $f0, $f4
/* 07E4 */ swc1   $f6, 0x10($a1)
/* 07E8 */ lwc1   $f8, 0x0($s0)
/* 07EC */ lwc1   $f10, 0x10($a1)
/* 07F0 */ sub.s  $f2, $f8, $f12
/* 07F4 */ c.le.s $f10, $f2
/* 07F8 */ nop
/* 07FC */ bc1fl  .L83C
/* 0800 */ lw     $ra, 0x1C($sp)
/* 0804 */ swc1   $f2, 0x10($a1)
/* 0808 */ lw     $t9, GOT_bitTableGet($gp)
/* 080C */ lh     $a0, 0xC($s0)
/* 0810 */ jalr   $t9
/* 0814 */ nop
/* 0818 */ bnez   $v0, .L838
/* 081C */ lw     $gp, 0x18($sp)
/* 0820 */ lw     $t9, GOT_bitTableSet($gp)
/* 0824 */ lh     $a0, 0xC($s0)
/* 0828 */ addiu  $a1, $zero, 0x1
/* 082C */ jalr   $t9
/* 0830 */ nop
/* 0834 */ lw     $gp, 0x18($sp)
.L838:
/* 0838 */ lw     $ra, 0x1C($sp)
.L83C:
/* 083C */ lw     $s0, 0x14($sp)
/* 0840 */ addiu  $sp, $sp, 0x20
/* 0844 */ jr     $ra
/* 0848 */ nop

# object 0x491, type 1: as above, but started by a bit instead of an item
glabel DFP_DoorSwitch2_controlBit
/* 084C */ lui    $gp, 0x0
/* 0850 */ ori    $gp, $gp, 0x0
/* 0854 */ nop
/* 0858 */ addiu  $sp, $sp, -0x28
/* 085C */ sw     $ra, 0x1C($sp)
/* 0860 */ sw     $gp, 0x18($sp)
/* 0864 */ sw     $s0, 0x14($sp)
/* 0868 */ or     $a1, $a0, $zero
/* 086C */ lw     $s0, 0xB8($a1)
/* 0870 */ lw     $t9, GOT_bitTableGet($gp)
/* 0874 */ lh     $a0, 0xC($s0)
/* 0878 */ jalr   $t9
/* 087C */ sw     $a1, 0x28($sp)
/* 0880 */ lw     $gp, 0x18($sp)
/* 0884 */ sh     $v0, 0x22($sp)
/* 0888 */ lh     $a0, 0xE($s0)
/* 088C */ lw     $t9, GOT_bitTableGet($gp)
/* 0890 */ jalr   $t9
/* 0894 */ nop
/* 0898 */ lh     $t6, 0x22($sp)
/* 089C */ lw     $gp, 0x18($sp)
/* 08A0 */ lw     $a1, 0x28($sp)
/* 08A4 */ bnez   $t6, .L974
/* 08A8 */ sll    $t7, $v0, 16
/* 08AC */ sra    $t8, $t7, 16
/* 08B0 */ beql   $t8, $zero, .L978
/* 08B4 */ lw     $ra, 0x1C($sp)
/* 08B8 */ lwc1   $f4, 0x0($s0)
/* 08BC */ lwc1   $f6, 0x10($a1)
/* 08C0 */ lui    $at, 0x4206
/* 08C4 */ c.eq.s $f4, $f6
/* 08C8 */ nop
/* 08CC */ bc1fl  .L8E0
/* 08D0 */ lbu    $t0, 0x12($s0)
/* 08D4 */ addiu  $t9, $zero, 0x1
/* 08D8 */ sb     $t9, 0x12($s0)
/* 08DC */ lbu    $t0, 0x12($s0)
.L8E0:
/* 08E0 */ beql   $t0, $zero, .L978
/* 08E4 */ lw     $ra, 0x1C($sp)
/* 08E8 */ mtc1   $at, $f12
/* 08EC */ lwc1   $f8, 0x0($s0)
/* 08F0 */ lwc1   $f0, 0x10($a1)
/* 08F4 */ sub.s  $f10, $f8, $f12
/* 08F8 */ c.lt.s $f10, $f0
/* 08FC */ nop
/* 0900 */ bc1fl  .L978
/* 0904 */ lw     $ra, 0x1C($sp)
/* 0908 */ lw     $at, GOT_ro($gp)
/* 090C */ lwc1   $f16, %lo(ro_8)($at)
/* 0910 */ lw     $at, GOT_D_8008C958($gp)
/* 0914 */ lwc1   $f18, 0x0($at)
/* 0918 */ mul.s  $f4, $f16, $f18
/* 091C */ sub.s  $f6, $f0, $f4
/* 0920 */ swc1   $f6, 0x10($a1)
/* 0924 */ lwc1   $f8, 0x0($s0)
/* 0928 */ lwc1   $f10, 0x10($a1)
/* 092C */ sub.s  $f2, $f8, $f12
/* 0930 */ c.le.s $f10, $f2
/* 0934 */ nop
/* 0938 */ bc1fl  .L978
/* 093C */ lw     $ra, 0x1C($sp)
/* 0940 */ swc1   $f2, 0x10($a1)
/* 0944 */ lw     $t9, GOT_bitTableGet($gp)
/* 0948 */ lh     $a0, 0xC($s0)
/* 094C */ jalr   $t9
/* 0950 */ nop
/* 0954 */ bnez   $v0, .L974
/* 0958 */ lw     $gp, 0x18($sp)
/* 095C */ lw     $t9, GOT_bitTableSet($gp)
/* 0960 */ lh     $a0, 0xC($s0)
/* 0964 */ addiu  $a1, $zero, 0x1
/* 0968 */ jalr   $t9
/* 096C */ nop
/* 0970 */ lw     $gp, 0x18($sp)
.L974:
/* 0974 */ lw     $ra, 0x1C($sp)
.L978:
/* 0978 */ lw     $s0, 0x14($sp)
/* 097C */ addiu  $sp, $sp, 0x28
/* 0980 */ jr     $ra
/* 0984 */ nop

# same code as dll335_func_B48
glabel DFP_DoorSwitch2_emptySeqCallback
/* 0988 */ sw     $a0, 0x0($sp)
/* 098C */ sw     $a1, 0x4($sp)
/* 0990 */ sw     $a2, 0x8($sp)
/* 0994 */ sw     $a3, 0xC($sp)
/* 0998 */ or     $v0, $zero, $zero
/* 099C */ jr     $ra
/* 09A0 */ nop
/* 09A4 */ nop
/* 09A8 */ nop
/* 09AC */ nop

dll_rodata
ro_0:
    .word 0x3DCCCCCD  # 0.1f
ro_4:
    .word 0x3DCCCCCD  # 0.1f
ro_8:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
