# DLL 295 (id 0x8056): SmallBasket (objects: SmallBasket, SmallCrate)
# text 0x2180, rodata 0x40, data 0x20, bss 0x10
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   SmallBasket_ctor
dll_dtor   SmallBasket_dtor
dll_export SmallBasket_setup  # 0
dll_export SmallBasket_control  # 1
dll_export SmallBasket_update  # 2
dll_export SmallBasket_print  # 3
dll_export SmallBasket_free  # 4
dll_export SmallBasket_getModelFlags  # 5
dll_export SmallBasket_getStateSize  # 6
dll_header_end

dll_got
got_import objHitsOff, 0x10
got_import objAddObjectType, 0x14
got_import dllLoad, 0x18
got_import mathRnd, 0x1C
got_import bitTableGet, 0x20
got_import objGetPlayer, 0x24
got_import gDLL_newday, 0x28
got_import gDLL_gameplay, 0x2C
got_import D_8008C958, 0x30
got_import objHitsOn, 0x34
got_import D_8008C950, 0x38
got_import joyGetPressed, 0x3C
got_import gDLL_amsfx, 0x40
got_import objSendMessage, 0x44
got_import vec3fRotate, 0x48
got_import objClearAttack, 0x4C
got_import objSetAttack, 0x50
got_import vec3fDistanceSquaredXZ, 0x54
got_import objDrawModel, 0x58
got_import gDLL_modgfx, 0x5C
got_import dllFree, 0x60
got_import gDLL_camcontrol, 0x64
got_import joyMaskButtons, 0x68
got_import geomBoxOfSpheres, 0x6C
got_import hitTrackCollect, 0x70
got_import hitTrackMoveSpheres, 0x74
got_import objNewPlacement, 0x78
got_import objSetupObject, 0x7C
got_import sqrtf, 0x80
got_import arctan2f, 0x84
got_import objGetHit, 0x88
dll_gp_relocs
    .word SmallBasket_setup
    .word SmallBasket_control
    .word SmallBasket_print
    .word SmallBasket_free
    .word SmallBasket_checkPickUp
    .word SmallBasket_collideThrown
    .word SmallBasket_dropContents
    .word SmallBasket_checkBroken
dll_data_relocs
dll_got_end

dll_text

glabel SmallBasket_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SmallBasket_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SmallBasket_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s2, 0x1C($sp)
/* 002C */ sw     $s1, 0x18($sp)
/* 0030 */ or     $s1, $a0, $zero
/* 0034 */ or     $s2, $a1, $zero
/* 0038 */ sw     $ra, 0x24($sp)
/* 003C */ sw     $gp, 0x20($sp)
/* 0040 */ sw     $s0, 0x14($sp)
/* 0044 */ sw     $a2, 0x30($sp)
/* 0048 */ addiu  $v0, $zero, 0x10
/* 004C */ lw     $t6, 0x54($s1)
/* 0050 */ lw     $s0, 0xB8($s1)
/* 0054 */ or     $a0, $s1, $zero
/* 0058 */ sw     $v0, 0x44($t6)
/* 005C */ lw     $t7, 0x54($s1)
/* 0060 */ sw     $v0, 0x40($t7)
/* 0064 */ lw     $t9, GOT_objHitsOff($gp)
/* 0068 */ jalr   $t9
/* 006C */ nop
/* 0070 */ lw     $gp, 0x20($sp)
/* 0074 */ or     $a0, $s1, $zero
/* 0078 */ addiu  $a1, $zero, 0x12
/* 007C */ lw     $t9, GOT_objAddObjectType($gp)
/* 0080 */ jalr   $t9
/* 0084 */ nop
/* 0088 */ lh     $v0, 0x1C($s2)
/* 008C */ lw     $gp, 0x20($sp)
/* 0090 */ bnez   $v0, .LA0
/* 0094 */ sll    $t8, $v0, 4
/* 0098 */ b      .LAC
/* 009C */ sw     $zero, 0x4($s0)
.LA0:
/* 00A0 */ subu   $t8, $t8, $v0
/* 00A4 */ sll    $t8, $t8, 2
/* 00A8 */ sw     $t8, 0x4($s0)
.LAC:
/* 00AC */ lw     $t9, GOT_dllLoad($gp)
/* 00B0 */ addiu  $a0, $zero, 0x1003
/* 00B4 */ addiu  $a1, $zero, 0x1
/* 00B8 */ jalr   $t9
/* 00BC */ nop
/* 00C0 */ lw     $gp, 0x20($sp)
/* 00C4 */ or     $a0, $zero, $zero
/* 00C8 */ addiu  $a1, $zero, 0x64
/* 00CC */ lw     $t9, GOT_mathRnd($gp)
/* 00D0 */ lw     $at, GOT_data($gp)
/* 00D4 */ jalr   $t9
/* 00D8 */ sw     $v0, %lo(data_0)($at)
/* 00DC */ lw     $gp, 0x20($sp)
/* 00E0 */ addiu  $t9, $v0, 0x12C
/* 00E4 */ sh     $t9, 0x14($s0)
/* 00E8 */ lh     $t0, 0x1A($s2)
/* 00EC */ addiu  $t6, $zero, 0x14
/* 00F0 */ addiu  $t7, $zero, 0x320
/* 00F4 */ sb     $t0, 0x26($s0)
/* 00F8 */ lb     $t1, 0x18($s2)
/* 00FC */ sll    $t2, $t1, 8
/* 0100 */ sh     $t2, 0x0($s1)
/* 0104 */ lh     $t3, 0x1E($s2)
/* 0108 */ sh     $t3, 0x1E($s0)
/* 010C */ lh     $t4, 0x20($s2)
/* 0110 */ sh     $t4, 0x12($s0)
/* 0114 */ lh     $t5, 0x12($s0)
/* 0118 */ bnel   $t5, $zero, .L128
/* 011C */ sh     $t7, 0x1A($s0)
/* 0120 */ sh     $t6, 0x12($s0)
/* 0124 */ sh     $t7, 0x1A($s0)
.L128:
/* 0128 */ lhu    $t8, 0xB0($s1)
/* 012C */ ori    $t9, $t8, 0x2000
/* 0130 */ sh     $t9, 0xB0($s1)
/* 0134 */ lb     $t0, 0x19($s2)
/* 0138 */ sb     $t0, 0x25($s0)
/* 013C */ lwc1   $f4, 0x10($s1)
/* 0140 */ lwc1   $f6, 0x14($s1)
/* 0144 */ swc1   $f4, 0x84($s1)
/* 0148 */ swc1   $f6, 0x80($s1)
/* 014C */ lw     $t9, GOT_bitTableGet($gp)
/* 0150 */ lh     $a0, 0x1E($s0)
/* 0154 */ jalr   $t9
/* 0158 */ nop
/* 015C */ beqz   $v0, .L180
/* 0160 */ lw     $gp, 0x20($sp)
/* 0164 */ addiu  $t1, $zero, 0x1
/* 0168 */ sw     $t1, 0x0($s0)
/* 016C */ lw     $t9, GOT_objHitsOff($gp)
/* 0170 */ or     $a0, $s1, $zero
/* 0174 */ jalr   $t9
/* 0178 */ nop
/* 017C */ lw     $gp, 0x20($sp)
.L180:
/* 0180 */ lh     $t2, 0x46($s1)
/* 0184 */ addiu  $at, $zero, 0x3CF
/* 0188 */ addiu  $t3, $zero, 0x6B6
/* 018C */ bne    $t2, $at, .L19C
/* 0190 */ addiu  $t4, $zero, 0x371
/* 0194 */ b      .L1A0
/* 0198 */ sh     $t3, 0x16($s0)
.L19C:
/* 019C */ sh     $t4, 0x16($s0)
.L1A0:
/* 01A0 */ lw     $ra, 0x24($sp)
/* 01A4 */ lw     $s0, 0x14($sp)
/* 01A8 */ lw     $s1, 0x18($sp)
/* 01AC */ lw     $s2, 0x1C($sp)
/* 01B0 */ jr     $ra
/* 01B4 */ addiu  $sp, $sp, 0x28

# export 1
glabel SmallBasket_control
/* 01B8 */ lui    $gp, 0x0
/* 01BC */ ori    $gp, $gp, 0x0
/* 01C0 */ nop
/* 01C4 */ addiu  $sp, $sp, -0x70
/* 01C8 */ sw     $s0, 0x28($sp)
/* 01CC */ or     $s0, $a0, $zero
/* 01D0 */ sw     $ra, 0x34($sp)
/* 01D4 */ sw     $gp, 0x30($sp)
/* 01D8 */ sw     $s1, 0x2C($sp)
/* 01DC */ lw     $t9, GOT_objGetPlayer($gp)
/* 01E0 */ jalr   $t9
/* 01E4 */ nop
/* 01E8 */ lw     $gp, 0x30($sp)
/* 01EC */ sw     $v0, 0x6C($sp)
/* 01F0 */ lui    $at, 0x3F80
/* 01F4 */ lw     $t7, GOT_gDLL_newday($gp)
/* 01F8 */ lw     $t6, 0x4C($s0)
/* 01FC */ mtc1   $at, $f4
/* 0200 */ lw     $t7, 0x0($t7)
/* 0204 */ sw     $t6, 0x68($sp)
/* 0208 */ swc1   $f4, 0x40($sp)
/* 020C */ lw     $t8, 0x0($t7)
/* 0210 */ addiu  $a0, $sp, 0x40
/* 0214 */ lw     $t9, 0x18($t8)  # gDLL_newday[5]
/* 0218 */ jalr   $t9
/* 021C */ nop
/* 0220 */ lw     $gp, 0x30($sp)
/* 0224 */ lw     $t0, 0x68($sp)
/* 0228 */ lw     $s1, 0xB8($s0)
/* 022C */ lw     $t1, GOT_gDLL_gameplay($gp)
/* 0230 */ lw     $a0, 0x14($t0)
/* 0234 */ lw     $t1, 0x0($t1)
/* 0238 */ lw     $t2, 0x0($t1)
/* 023C */ lw     $t9, 0x68($t2)  # gDLL_gameplay[25]
/* 0240 */ jalr   $t9
/* 0244 */ nop
/* 0248 */ beqz   $v0, .LBF8
/* 024C */ lw     $gp, 0x30($sp)
/* 0250 */ lw     $t3, 0x6C($sp)
/* 0254 */ addiu  $t6, $zero, 0x320
/* 0258 */ addiu  $t7, $zero, 0x1
/* 025C */ lw     $t4, 0xB8($t3)
/* 0260 */ or     $a0, $s0, $zero
/* 0264 */ sw     $t4, 0x44($sp)
/* 0268 */ lh     $t5, 0x1A($s1)
/* 026C */ bgtzl  $t5, .L2B8
/* 0270 */ lw     $v0, 0x0($s1)
/* 0274 */ sh     $t6, 0x1A($s1)
/* 0278 */ sh     $t7, 0x10($s1)
/* 027C */ sb     $zero, 0x23($s1)
/* 0280 */ lbu    $t8, 0xAF($s0)
/* 0284 */ lw     $t9, GOT_text($gp)
/* 0288 */ or     $a2, $s1, $zero
/* 028C */ ori    $t0, $t8, 0x8
/* 0290 */ sb     $t0, 0xAF($s0)
/* 0294 */ addiu  $t9, $t9, %lo(SmallBasket_dropContents)
/* 0298 */ jalr   $t9
/* 029C */ lw     $a1, 0x6C($sp)
/* 02A0 */ mtc1   $zero, $f6
/* 02A4 */ mtc1   $zero, $f8
/* 02A8 */ lw     $gp, 0x30($sp)
/* 02AC */ swc1   $f6, 0x24($s0)
/* 02B0 */ swc1   $f8, 0x2C($s0)
/* 02B4 */ lw     $v0, 0x0($s1)
.L2B8:
/* 02B8 */ beql   $v0, $zero, .L320
/* 02BC */ lh     $v0, 0x10($s1)
/* 02C0 */ lw     $at, GOT_D_8008C958($gp)
/* 02C4 */ lwc1   $f16, 0x40($sp)
/* 02C8 */ lwc1   $f10, 0x0($at)
/* 02CC */ mul.s  $f18, $f10, $f16
/* 02D0 */ trunc.w.s $f4, $f18
/* 02D4 */ mfc1   $t2, $f4
/* 02D8 */ nop
/* 02DC */ sll    $t9, $t2, 16
/* 02E0 */ sra    $t3, $t9, 16
/* 02E4 */ subu   $t4, $v0, $t3
/* 02E8 */ bgtz   $t4, .LBF8
/* 02EC */ sw     $t4, 0x0($s1)
/* 02F0 */ sw     $zero, 0x0($s1)
/* 02F4 */ sh     $zero, 0x10($s1)
/* 02F8 */ lw     $t9, GOT_objHitsOn($gp)
/* 02FC */ or     $a0, $s0, $zero
/* 0300 */ jalr   $t9
/* 0304 */ nop
/* 0308 */ lbu    $t6, 0xAF($s0)
/* 030C */ lw     $gp, 0x30($sp)
/* 0310 */ andi   $t7, $t6, 0xFFF7
/* 0314 */ b      .LBF8
/* 0318 */ sb     $t7, 0xAF($s0)
/* 031C */ lh     $v0, 0x10($s1)
.L320:
/* 0320 */ beql   $v0, $zero, .L400
/* 0324 */ lb     $v0, 0x23($s1)
/* 0328 */ lw     $t8, GOT_D_8008C950($gp)
/* 032C */ lbu    $t8, 0x0($t8)
/* 0330 */ subu   $t0, $v0, $t8
/* 0334 */ sh     $t0, 0x10($s1)
/* 0338 */ lh     $v0, 0x10($s1)
/* 033C */ bgtzl  $v0, .L3F4
/* 0340 */ slti   $at, $v0, 0x33
/* 0344 */ lw     $v0, 0x4($s1)
/* 0348 */ addiu  $t1, $zero, 0x1
/* 034C */ beql   $v0, $zero, .L360
/* 0350 */ sw     $t1, 0x0($s1)
/* 0354 */ b      .L364
/* 0358 */ sw     $v0, 0x0($s1)
/* 035C */ sw     $t1, 0x0($s1)
.L360:
/* 0360 */ lw     $v0, 0x4($s1)
.L364:
/* 0364 */ lw     $t9, GOT_gDLL_gameplay($gp)
/* 0368 */ mtc1   $v0, $f6
/* 036C */ lw     $t2, 0x68($sp)
/* 0370 */ lw     $t9, 0x0($t9)
/* 0374 */ cvt.s.w $f6, $f6
/* 0378 */ lw     $a0, 0x14($t2)
/* 037C */ lw     $t3, 0x0($t9)
/* 0380 */ lw     $t9, 0x64($t3)  # gDLL_gameplay[24]
/* 0384 */ mfc1   $a1, $f6
/* 0388 */ jalr   $t9
/* 038C */ nop
/* 0390 */ lw     $v0, 0x68($sp)
/* 0394 */ lw     $gp, 0x30($sp)
/* 0398 */ mtc1   $zero, $f0
/* 039C */ lwc1   $f8, 0x8($v0)
/* 03A0 */ or     $a0, $s0, $zero
/* 03A4 */ swc1   $f8, 0xC($s0)
/* 03A8 */ lwc1   $f10, 0xC($v0)
/* 03AC */ swc1   $f10, 0x10($s0)
/* 03B0 */ lwc1   $f16, 0x10($v0)
/* 03B4 */ swc1   $f16, 0x14($s0)
/* 03B8 */ lwc1   $f18, 0x8($v0)
/* 03BC */ swc1   $f18, 0x80($s0)
/* 03C0 */ lwc1   $f4, 0xC($v0)
/* 03C4 */ swc1   $f4, 0x84($s0)
/* 03C8 */ lwc1   $f6, 0x10($v0)
/* 03CC */ swc1   $f0, 0x24($s0)
/* 03D0 */ swc1   $f0, 0x28($s0)
/* 03D4 */ swc1   $f0, 0x2C($s0)
/* 03D8 */ swc1   $f6, 0x88($s0)
/* 03DC */ lw     $t9, GOT_objHitsOff($gp)
/* 03E0 */ jalr   $t9
/* 03E4 */ nop
/* 03E8 */ lw     $gp, 0x30($sp)
/* 03EC */ lh     $v0, 0x10($s1)
/* 03F0 */ slti   $at, $v0, 0x33
.L3F4:
/* 03F4 */ bnel   $at, $zero, .LBFC
/* 03F8 */ lw     $ra, 0x34($sp)
/* 03FC */ lb     $v0, 0x23($s1)
.L400:
/* 0400 */ addiu  $at, $zero, 0x1
/* 0404 */ beq    $v0, $at, .L758
/* 0408 */ nop
/* 040C */ lb     $t4, 0x21($s1)
/* 0410 */ bnez   $t4, .L490
/* 0414 */ nop
/* 0418 */ lw     $t9, GOT_text($gp)
/* 041C */ or     $a0, $s0, $zero
/* 0420 */ lw     $a1, 0x6C($sp)
/* 0424 */ addiu  $t9, $t9, %lo(SmallBasket_checkPickUp)
/* 0428 */ jalr   $t9
/* 042C */ or     $a2, $s1, $zero
/* 0430 */ lw     $gp, 0x30($sp)
/* 0434 */ sb     $v0, 0x21($s1)
/* 0438 */ lb     $t5, 0x21($s1)
/* 043C */ addiu  $t6, $zero, 0x1
/* 0440 */ beql   $t5, $zero, .L450
/* 0444 */ lw     $t7, 0xE0($s0)
/* 0448 */ sb     $t6, 0x22($s1)
/* 044C */ lw     $t7, 0xE0($s0)
.L450:
/* 0450 */ bnel   $t7, $zero, .L47C
/* 0454 */ lwc1   $f0, 0x14($s0)
/* 0458 */ lw     $t9, GOT_objHitsOn($gp)
/* 045C */ or     $a0, $s0, $zero
/* 0460 */ jalr   $t9
/* 0464 */ nop
/* 0468 */ lbu    $t8, 0xAF($s0)
/* 046C */ lw     $gp, 0x30($sp)
/* 0470 */ andi   $t0, $t8, 0xFFF7
/* 0474 */ sb     $t0, 0xAF($s0)
/* 0478 */ lwc1   $f0, 0x14($s0)
.L47C:
/* 047C */ lwc1   $f8, 0xC($s0)
/* 0480 */ swc1   $f0, 0x84($s0)
/* 0484 */ swc1   $f0, 0x88($s0)
/* 0488 */ b      .L99C
/* 048C */ swc1   $f8, 0x80($s0)
.L490:
/* 0490 */ lw     $t9, GOT_objHitsOff($gp)
/* 0494 */ or     $a0, $s0, $zero
/* 0498 */ jalr   $t9
/* 049C */ nop
/* 04A0 */ lwc1   $f10, 0xC($s0)
/* 04A4 */ lw     $t1, 0x54($s0)
/* 04A8 */ lw     $gp, 0x30($sp)
/* 04AC */ or     $a0, $zero, $zero
/* 04B0 */ swc1   $f10, 0x10($t1)
/* 04B4 */ lw     $t2, 0x54($s0)
/* 04B8 */ lwc1   $f16, 0x10($s0)
/* 04BC */ swc1   $f16, 0x14($t2)
/* 04C0 */ lw     $t3, 0x54($s0)
/* 04C4 */ lwc1   $f18, 0x14($s0)
/* 04C8 */ swc1   $f18, 0x18($t3)
/* 04CC */ lbu    $t9, 0xAF($s0)
/* 04D0 */ ori    $t4, $t9, 0x8
/* 04D4 */ sb     $t4, 0xAF($s0)
/* 04D8 */ lw     $t9, GOT_joyGetPressed($gp)
/* 04DC */ jalr   $t9
/* 04E0 */ nop
/* 04E4 */ andi   $t5, $v0, 0x8000
/* 04E8 */ beqz   $t5, .L550
/* 04EC */ lw     $gp, 0x30($sp)
/* 04F0 */ lw     $a0, 0x6C($sp)
/* 04F4 */ lw     $t7, 0x68($a0)
/* 04F8 */ lw     $t8, 0x0($t7)
/* 04FC */ lw     $t9, 0xC8($t8)
/* 0500 */ jalr   $t9
/* 0504 */ nop
/* 0508 */ beqz   $v0, .L518
/* 050C */ lw     $gp, 0x30($sp)
/* 0510 */ b      .L550
/* 0514 */ sb     $zero, 0x22($s1)
.L518:
/* 0518 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 051C */ sw     $zero, 0x10($sp)
/* 0520 */ sw     $zero, 0x14($sp)
/* 0524 */ lw     $t0, 0x0($t0)
/* 0528 */ sw     $zero, 0x18($sp)
/* 052C */ lw     $a0, 0x6C($sp)
/* 0530 */ lw     $t1, 0x0($t0)
/* 0534 */ addiu  $a1, $zero, 0x912
/* 0538 */ addiu  $a2, $zero, 0x7F
/* 053C */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0540 */ or     $a3, $zero, $zero
/* 0544 */ jalr   $t9
/* 0548 */ nop
/* 054C */ lw     $gp, 0x30($sp)
.L550:
/* 0550 */ lb     $t2, 0x22($s1)
/* 0554 */ lui    $a1, 0x10
/* 0558 */ ori    $a1, $a1, 0x10
/* 055C */ beqz   $t2, .L590
/* 0560 */ or     $a2, $s0, $zero
/* 0564 */ lh     $t3, 0xE($s1)
/* 0568 */ lh     $t5, 0xC($s1)
/* 056C */ sh     $zero, 0x10($s1)
/* 0570 */ sw     $zero, 0x0($s1)
/* 0574 */ lw     $t9, GOT_objSendMessage($gp)
/* 0578 */ sll    $t4, $t3, 16
/* 057C */ andi   $t6, $t5, 0xFFFF
/* 0580 */ or     $a3, $t4, $t6
/* 0584 */ jalr   $t9
/* 0588 */ lw     $a0, 0x6C($sp)
/* 058C */ lw     $gp, 0x30($sp)
.L590:
/* 0590 */ lw     $t7, 0xE0($s0)
/* 0594 */ addiu  $at, $zero, 0x1
/* 0598 */ addiu  $t8, $zero, 0x2
/* 059C */ bnel   $t7, $at, .L5AC
/* 05A0 */ lb     $v0, 0x21($s1)
/* 05A4 */ sb     $t8, 0x21($s1)
/* 05A8 */ lb     $v0, 0x21($s1)
.L5AC:
/* 05AC */ addiu  $at, $zero, 0x2
/* 05B0 */ bnel   $v0, $at, .L6E8
/* 05B4 */ addiu  $at, $zero, 0x2
/* 05B8 */ lw     $t0, 0xE0($s0)
/* 05BC */ lw     $t1, 0x6C($sp)
/* 05C0 */ bnel   $t0, $zero, .L6E8
/* 05C4 */ addiu  $at, $zero, 0x2
/* 05C8 */ lh     $t9, 0xA0($t1)
/* 05CC */ addiu  $at, $zero, 0x447
/* 05D0 */ addiu  $t2, $zero, 0x1
/* 05D4 */ beql   $t9, $at, .L6E8
/* 05D8 */ addiu  $at, $zero, 0x2
/* 05DC */ sb     $zero, 0x21($s1)
/* 05E0 */ sb     $t2, 0x23($s1)
/* 05E4 */ lw     $t3, 0x44($sp)
/* 05E8 */ lui    $at, 0x3F40
/* 05EC */ mtc1   $at, $f6
/* 05F0 */ lwc1   $f4, 0x290($t3)
/* 05F4 */ lw     $at, GOT_ro($gp)
/* 05F8 */ mtc1   $zero, $f0
/* 05FC */ mul.s  $f8, $f4, $f6
/* 0600 */ lwc1   $f10, %lo(ro_0)($at)
/* 0604 */ lui    $at, 0xBF40
/* 0608 */ mtc1   $at, $f4
/* 060C */ lw     $at, GOT_ro($gp)
/* 0610 */ addiu  $a0, $sp, 0x48
/* 0614 */ addiu  $a1, $s0, 0x24
/* 0618 */ add.s  $f16, $f8, $f10
/* 061C */ swc1   $f16, 0x28($s0)
/* 0620 */ lw     $t5, 0x44($sp)
/* 0624 */ lwc1   $f8, %lo(ro_4)($at)
/* 0628 */ lui    $at, 0x3F80
/* 062C */ lwc1   $f18, 0x290($t5)
/* 0630 */ mtc1   $at, $f16
/* 0634 */ mul.s  $f6, $f18, $f4
/* 0638 */ add.s  $f10, $f6, $f8
/* 063C */ swc1   $f10, 0x2C($s0)
/* 0640 */ lw     $t4, 0x6C($sp)
/* 0644 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0648 */ sh     $zero, 0x4C($sp)
/* 064C */ sh     $zero, 0x4A($sp)
/* 0650 */ swc1   $f0, 0x54($sp)
/* 0654 */ swc1   $f0, 0x58($sp)
/* 0658 */ swc1   $f0, 0x5C($sp)
/* 065C */ swc1   $f16, 0x50($sp)
/* 0660 */ lh     $t6, 0x0($t4)
/* 0664 */ jalr   $t9
/* 0668 */ sh     $t6, 0x48($sp)
/* 066C */ lw     $gp, 0x30($sp)
/* 0670 */ sw     $zero, 0x10($sp)
/* 0674 */ sw     $zero, 0x14($sp)
/* 0678 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 067C */ sw     $zero, 0x18($sp)
/* 0680 */ or     $a0, $s0, $zero
/* 0684 */ lw     $t7, 0x0($t7)
/* 0688 */ addiu  $a1, $zero, 0x637
/* 068C */ addiu  $a2, $zero, 0x43
/* 0690 */ lw     $t8, 0x0($t7)
/* 0694 */ or     $a3, $zero, $zero
/* 0698 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 069C */ jalr   $t9
/* 06A0 */ nop
/* 06A4 */ lw     $gp, 0x30($sp)
/* 06A8 */ sw     $zero, 0x10($sp)
/* 06AC */ sw     $zero, 0x14($sp)
/* 06B0 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 06B4 */ sw     $zero, 0x18($sp)
/* 06B8 */ or     $a0, $s0, $zero
/* 06BC */ lw     $t0, 0x0($t0)
/* 06C0 */ addiu  $a1, $zero, 0x634
/* 06C4 */ addiu  $a2, $zero, 0x61
/* 06C8 */ lw     $t1, 0x0($t0)
/* 06CC */ or     $a3, $zero, $zero
/* 06D0 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 06D4 */ jalr   $t9
/* 06D8 */ nop
/* 06DC */ b      .L99C
/* 06E0 */ lw     $gp, 0x30($sp)
/* 06E4 */ addiu  $at, $zero, 0x2
.L6E8:
/* 06E8 */ bne    $v0, $at, .L99C
/* 06EC */ nop
/* 06F0 */ lw     $t2, 0xE0($s0)
/* 06F4 */ addiu  $t3, $zero, 0x2
/* 06F8 */ bnez   $t2, .L99C
/* 06FC */ nop
/* 0700 */ mtc1   $zero, $f18
/* 0704 */ mtc1   $zero, $f4
/* 0708 */ mtc1   $zero, $f6
/* 070C */ sb     $zero, 0x21($s1)
/* 0710 */ sb     $t3, 0x23($s1)
/* 0714 */ swc1   $f18, 0x24($s0)
/* 0718 */ swc1   $f4, 0x28($s0)
/* 071C */ swc1   $f6, 0x2C($s0)
/* 0720 */ lw     $t9, GOT_objHitsOn($gp)
/* 0724 */ or     $a0, $s0, $zero
/* 0728 */ jalr   $t9
/* 072C */ nop
/* 0730 */ lbu    $t5, 0xAF($s0)
/* 0734 */ lw     $gp, 0x30($sp)
/* 0738 */ or     $a0, $s0, $zero
/* 073C */ andi   $t4, $t5, 0xFFF7
/* 0740 */ sb     $t4, 0xAF($s0)
/* 0744 */ lw     $t9, GOT_objClearAttack($gp)
/* 0748 */ jalr   $t9
/* 074C */ nop
/* 0750 */ b      .L99C
/* 0754 */ lw     $gp, 0x30($sp)
.L758:
/* 0758 */ beqz   $v0, .L99C
/* 075C */ nop
/* 0760 */ lw     $t7, GOT_D_8008C950($gp)
/* 0764 */ lh     $t6, 0x1A($s1)
/* 0768 */ addiu  $at, $zero, 0x1
/* 076C */ lbu    $t7, 0x0($t7)
/* 0770 */ or     $a0, $s0, $zero
/* 0774 */ subu   $t8, $t6, $t7
/* 0778 */ bne    $v0, $at, .L7E4
/* 077C */ sh     $t8, 0x1A($s1)
/* 0780 */ lw     $t9, GOT_objSetAttack($gp)
/* 0784 */ addiu  $a1, $zero, 0xF
/* 0788 */ addiu  $a2, $zero, 0x1
/* 078C */ jalr   $t9
/* 0790 */ or     $a3, $zero, $zero
/* 0794 */ lui    $at, 0xC120
/* 0798 */ mtc1   $at, $f8
/* 079C */ lwc1   $f0, 0x28($s0)
/* 07A0 */ lw     $gp, 0x30($sp)
/* 07A4 */ c.lt.s $f8, $f0
/* 07A8 */ nop
/* 07AC */ bc1f   .L7D0
/* 07B0 */ nop
/* 07B4 */ lw     $at, GOT_ro($gp)
/* 07B8 */ lwc1   $f10, %lo(ro_8)($at)
/* 07BC */ lw     $at, GOT_D_8008C958($gp)
/* 07C0 */ lwc1   $f16, 0x0($at)
/* 07C4 */ mul.s  $f18, $f10, $f16
/* 07C8 */ add.s  $f4, $f0, $f18
/* 07CC */ swc1   $f4, 0x28($s0)
.L7D0:
/* 07D0 */ lw     $t9, GOT_objHitsOn($gp)
/* 07D4 */ or     $a0, $s0, $zero
/* 07D8 */ jalr   $t9
/* 07DC */ nop
/* 07E0 */ lw     $gp, 0x30($sp)
.L7E4:
/* 07E4 */ lw     $v0, GOT_D_8008C958($gp)
/* 07E8 */ lwc1   $f6, 0x24($s0)
/* 07EC */ lwc1   $f16, 0xC($s0)
/* 07F0 */ lwc1   $f8, 0x0($v0)
/* 07F4 */ lwc1   $f4, 0x28($s0)
/* 07F8 */ lw     $t9, GOT_text($gp)
/* 07FC */ mul.s  $f10, $f6, $f8
/* 0800 */ or     $a0, $s0, $zero
/* 0804 */ addiu  $t9, $t9, %lo(SmallBasket_collideThrown)
/* 0808 */ add.s  $f18, $f16, $f10
/* 080C */ lwc1   $f16, 0x10($s0)
/* 0810 */ swc1   $f18, 0xC($s0)
/* 0814 */ lwc1   $f6, 0x0($v0)
/* 0818 */ lwc1   $f18, 0x2C($s0)
/* 081C */ mul.s  $f8, $f4, $f6
/* 0820 */ add.s  $f10, $f16, $f8
/* 0824 */ lwc1   $f16, 0x14($s0)
/* 0828 */ swc1   $f10, 0x10($s0)
/* 082C */ lwc1   $f4, 0x0($v0)
/* 0830 */ mul.s  $f6, $f18, $f4
/* 0834 */ add.s  $f8, $f16, $f6
/* 0838 */ jalr   $t9
/* 083C */ swc1   $f8, 0x14($s0)
/* 0840 */ lw     $t0, 0x54($s0)
/* 0844 */ lw     $gp, 0x30($sp)
/* 0848 */ lb     $v1, 0x9D($t0)
/* 084C */ beqz   $v1, .L930
/* 0850 */ nop
/* 0854 */ lb     $t1, 0x23($s1)
/* 0858 */ addiu  $at, $zero, 0x1
/* 085C */ bne    $t1, $at, .L930
/* 0860 */ nop
/* 0864 */ lw     $t2, GOT_data($gp)
/* 0868 */ addiu  $t9, $zero, -0x1
/* 086C */ sw     $t9, 0x10($sp)
/* 0870 */ lw     $t2, %lo(data_0)($t2)
/* 0874 */ sw     $zero, 0x14($sp)
/* 0878 */ or     $a0, $s0, $zero
/* 087C */ lw     $t3, 0x0($t2)
/* 0880 */ addiu  $a1, $zero, 0x1
/* 0884 */ or     $a2, $zero, $zero
/* 0888 */ lw     $t9, 0x4($t3)
/* 088C */ addiu  $a3, $zero, 0x2
/* 0890 */ jalr   $t9
/* 0894 */ nop
/* 0898 */ lw     $gp, 0x30($sp)
/* 089C */ lhu    $a1, 0x16($s1)
/* 08A0 */ sw     $zero, 0x18($sp)
/* 08A4 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 08A8 */ sw     $zero, 0x14($sp)
/* 08AC */ sw     $zero, 0x10($sp)
/* 08B0 */ lw     $t5, 0x0($t5)
/* 08B4 */ or     $a0, $s0, $zero
/* 08B8 */ addiu  $a2, $zero, 0x7F
/* 08BC */ lw     $t4, 0x0($t5)
/* 08C0 */ or     $a3, $zero, $zero
/* 08C4 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 08C8 */ jalr   $t9
/* 08CC */ nop
/* 08D0 */ lw     $gp, 0x30($sp)
/* 08D4 */ addiu  $t6, $zero, 0x32
/* 08D8 */ sh     $t6, 0x10($s1)
/* 08DC */ sb     $zero, 0x23($s1)
/* 08E0 */ lbu    $t7, 0xAF($s0)
/* 08E4 */ lw     $t9, GOT_text($gp)
/* 08E8 */ or     $a0, $s0, $zero
/* 08EC */ ori    $t8, $t7, 0x8
/* 08F0 */ sb     $t8, 0xAF($s0)
/* 08F4 */ addiu  $t9, $t9, %lo(SmallBasket_dropContents)
/* 08F8 */ lw     $a1, 0x6C($sp)
/* 08FC */ jalr   $t9
/* 0900 */ or     $a2, $s1, $zero
/* 0904 */ lw     $gp, 0x30($sp)
/* 0908 */ mtc1   $zero, $f10
/* 090C */ mtc1   $zero, $f18
/* 0910 */ or     $a0, $s0, $zero
/* 0914 */ swc1   $f10, 0x24($s0)
/* 0918 */ swc1   $f18, 0x2C($s0)
/* 091C */ lw     $t9, GOT_objClearAttack($gp)
/* 0920 */ jalr   $t9
/* 0924 */ nop
/* 0928 */ b      .L99C
/* 092C */ lw     $gp, 0x30($sp)
.L930:
/* 0930 */ beqz   $v1, .L99C
/* 0934 */ nop
/* 0938 */ lb     $t0, 0x23($s1)
/* 093C */ addiu  $at, $zero, 0x2
/* 0940 */ bne    $t0, $at, .L99C
/* 0944 */ nop
/* 0948 */ mtc1   $zero, $f4
/* 094C */ mtc1   $zero, $f16
/* 0950 */ addiu  $t1, $zero, 0x1F4
/* 0954 */ swc1   $f4, 0x24($s0)
/* 0958 */ swc1   $f16, 0x2C($s0)
/* 095C */ sh     $t1, 0x10($s1)
/* 0960 */ sb     $zero, 0x23($s1)
/* 0964 */ sw     $zero, 0xE0($s0)
/* 0968 */ lw     $t9, GOT_objHitsOn($gp)
/* 096C */ or     $a0, $s0, $zero
/* 0970 */ jalr   $t9
/* 0974 */ nop
/* 0978 */ lbu    $t2, 0xAF($s0)
/* 097C */ lw     $gp, 0x30($sp)
/* 0980 */ or     $a0, $s0, $zero
/* 0984 */ andi   $t3, $t2, 0xFFF7
/* 0988 */ sb     $t3, 0xAF($s0)
/* 098C */ lw     $t9, GOT_objClearAttack($gp)
/* 0990 */ jalr   $t9
/* 0994 */ nop
/* 0998 */ lw     $gp, 0x30($sp)
.L99C:
/* 099C */ lw     $t4, GOT_D_8008C950($gp)
/* 09A0 */ lh     $t5, 0x14($s1)
/* 09A4 */ lb     $t6, 0x21($s1)
/* 09A8 */ lbu    $t4, 0x0($t4)
/* 09AC */ subu   $t9, $t5, $t4
/* 09B0 */ beqz   $t6, .LA4C
/* 09B4 */ sh     $t9, 0x14($s1)
/* 09B8 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 09BC */ lw     $a1, 0x68($sp)
/* 09C0 */ addiu  $a0, $s0, 0x18
/* 09C4 */ jalr   $t9
/* 09C8 */ addiu  $a1, $a1, 0x8
/* 09CC */ lh     $v0, 0x12($s1)
/* 09D0 */ lw     $gp, 0x30($sp)
/* 09D4 */ multu  $v0, $v0
/* 09D8 */ mflo   $t7
/* 09DC */ mtc1   $t7, $f6
/* 09E0 */ nop
/* 09E4 */ cvt.s.w $f8, $f6
/* 09E8 */ c.le.s $f8, $f0
/* 09EC */ nop
/* 09F0 */ bc1fl  .LA6C
/* 09F4 */ lh     $t2, 0x14($s1)
/* 09F8 */ mtc1   $zero, $f0
/* 09FC */ addiu  $t8, $zero, 0x1F4
/* 0A00 */ or     $a0, $s0, $zero
/* 0A04 */ swc1   $f0, 0x24($s0)
/* 0A08 */ swc1   $f0, 0x2C($s0)
/* 0A0C */ sh     $t8, 0x10($s1)
/* 0A10 */ sb     $zero, 0x23($s1)
/* 0A14 */ sw     $zero, 0xE0($s0)
/* 0A18 */ lw     $t9, GOT_objHitsOn($gp)
/* 0A1C */ jalr   $t9
/* 0A20 */ nop
/* 0A24 */ lbu    $t0, 0xAF($s0)
/* 0A28 */ lw     $gp, 0x30($sp)
/* 0A2C */ or     $a0, $s0, $zero
/* 0A30 */ andi   $t1, $t0, 0xFFF7
/* 0A34 */ sb     $t1, 0xAF($s0)
/* 0A38 */ lw     $t9, GOT_objClearAttack($gp)
/* 0A3C */ jalr   $t9
/* 0A40 */ nop
/* 0A44 */ b      .LA68
/* 0A48 */ lw     $gp, 0x30($sp)
.LA4C:
/* 0A4C */ lw     $t9, GOT_text($gp)
/* 0A50 */ or     $a0, $s0, $zero
/* 0A54 */ lw     $a1, 0x6C($sp)
/* 0A58 */ addiu  $t9, $t9, %lo(SmallBasket_checkBroken)
/* 0A5C */ jalr   $t9
/* 0A60 */ or     $a2, $s1, $zero
/* 0A64 */ lw     $gp, 0x30($sp)
.LA68:
/* 0A68 */ lh     $t2, 0x14($s1)
.LA6C:
/* 0A6C */ bgtzl  $t2, .LBFC
/* 0A70 */ lw     $ra, 0x34($sp)
/* 0A74 */ lb     $t3, 0x21($s1)
/* 0A78 */ beql   $t3, $zero, .LBFC
/* 0A7C */ lw     $ra, 0x34($sp)
/* 0A80 */ lbu    $v1, 0x25($s1)
/* 0A84 */ addiu  $at, $zero, 0x5
/* 0A88 */ beq    $v1, $at, .LA98
/* 0A8C */ addiu  $at, $zero, 0x6
/* 0A90 */ bnel   $v1, $at, .LAFC
/* 0A94 */ addiu  $at, $zero, 0x1
.LA98:
/* 0A98 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 0A9C */ sw     $zero, 0x10($sp)
/* 0AA0 */ sw     $zero, 0x14($sp)
/* 0AA4 */ lw     $t5, 0x0($t5)
/* 0AA8 */ sw     $zero, 0x18($sp)
/* 0AAC */ or     $a0, $zero, $zero
/* 0AB0 */ lw     $t4, 0x0($t5)
/* 0AB4 */ addiu  $a1, $zero, 0x64D
/* 0AB8 */ addiu  $a2, $zero, 0x39
/* 0ABC */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0AC0 */ or     $a3, $zero, $zero
/* 0AC4 */ jalr   $t9
/* 0AC8 */ nop
/* 0ACC */ lw     $gp, 0x30($sp)
/* 0AD0 */ or     $a0, $zero, $zero
/* 0AD4 */ addiu  $a1, $zero, 0x64
/* 0AD8 */ lw     $t9, GOT_mathRnd($gp)
/* 0ADC */ jalr   $t9
/* 0AE0 */ nop
/* 0AE4 */ lw     $gp, 0x30($sp)
/* 0AE8 */ addiu  $t6, $v0, 0x12C
/* 0AEC */ sh     $t6, 0x14($s1)
/* 0AF0 */ b      .LB78
/* 0AF4 */ lbu    $v1, 0x25($s1)
/* 0AF8 */ addiu  $at, $zero, 0x1
.LAFC:
/* 0AFC */ beq    $v1, $at, .LB1C
/* 0B00 */ addiu  $at, $zero, 0x2
/* 0B04 */ beq    $v1, $at, .LB1C
/* 0B08 */ addiu  $at, $zero, 0x3
/* 0B0C */ beq    $v1, $at, .LB1C
/* 0B10 */ addiu  $at, $zero, 0x4
/* 0B14 */ bne    $v1, $at, .LB78
/* 0B18 */ nop
.LB1C:
/* 0B1C */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0B20 */ sw     $zero, 0x10($sp)
/* 0B24 */ sw     $zero, 0x14($sp)
/* 0B28 */ lw     $t7, 0x0($t7)
/* 0B2C */ sw     $zero, 0x18($sp)
/* 0B30 */ or     $a0, $zero, $zero
/* 0B34 */ lw     $t8, 0x0($t7)
/* 0B38 */ addiu  $a1, $zero, 0x64C
/* 0B3C */ addiu  $a2, $zero, 0x39
/* 0B40 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0B44 */ or     $a3, $zero, $zero
/* 0B48 */ jalr   $t9
/* 0B4C */ nop
/* 0B50 */ lw     $gp, 0x30($sp)
/* 0B54 */ or     $a0, $zero, $zero
/* 0B58 */ addiu  $a1, $zero, 0x64
/* 0B5C */ lw     $t9, GOT_mathRnd($gp)
/* 0B60 */ jalr   $t9
/* 0B64 */ nop
/* 0B68 */ lw     $gp, 0x30($sp)
/* 0B6C */ addiu  $t0, $v0, 0x12C
/* 0B70 */ sh     $t0, 0x14($s1)
/* 0B74 */ lbu    $v1, 0x25($s1)
.LB78:
/* 0B78 */ bnel   $v1, $zero, .LBFC
/* 0B7C */ lw     $ra, 0x34($sp)
/* 0B80 */ lw     $t9, GOT_mathRnd($gp)
/* 0B84 */ or     $a0, $zero, $zero
/* 0B88 */ addiu  $a1, $zero, 0x2
/* 0B8C */ jalr   $t9
/* 0B90 */ nop
/* 0B94 */ lw     $gp, 0x30($sp)
/* 0B98 */ sw     $zero, 0x10($sp)
/* 0B9C */ sw     $zero, 0x14($sp)
/* 0BA0 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0BA4 */ sw     $zero, 0x18($sp)
/* 0BA8 */ addiu  $a1, $v0, 0x6B7
/* 0BAC */ lw     $t2, 0x0($t2)
/* 0BB0 */ andi   $t1, $a1, 0xFFFF
/* 0BB4 */ or     $a1, $t1, $zero
/* 0BB8 */ lw     $t3, 0x0($t2)
/* 0BBC */ or     $a0, $zero, $zero
/* 0BC0 */ addiu  $a2, $zero, 0x39
/* 0BC4 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0BC8 */ or     $a3, $zero, $zero
/* 0BCC */ jalr   $t9
/* 0BD0 */ nop
/* 0BD4 */ lw     $gp, 0x30($sp)
/* 0BD8 */ or     $a0, $zero, $zero
/* 0BDC */ addiu  $a1, $zero, 0x64
/* 0BE0 */ lw     $t9, GOT_mathRnd($gp)
/* 0BE4 */ jalr   $t9
/* 0BE8 */ nop
/* 0BEC */ lw     $gp, 0x30($sp)
/* 0BF0 */ addiu  $t5, $v0, 0x12C
/* 0BF4 */ sh     $t5, 0x14($s1)
.LBF8:
/* 0BF8 */ lw     $ra, 0x34($sp)
.LBFC:
/* 0BFC */ lw     $s0, 0x28($sp)
/* 0C00 */ lw     $s1, 0x2C($sp)
/* 0C04 */ jr     $ra
/* 0C08 */ addiu  $sp, $sp, 0x70

# export 2
glabel SmallBasket_update
/* 0C0C */ sw     $a0, 0x0($sp)
/* 0C10 */ jr     $ra
/* 0C14 */ nop

# export 3
glabel SmallBasket_print
/* 0C18 */ lui    $gp, 0x0
/* 0C1C */ ori    $gp, $gp, 0x0
/* 0C20 */ nop
/* 0C24 */ addiu  $sp, $sp, -0x30
/* 0C28 */ sw     $ra, 0x24($sp)
/* 0C2C */ sw     $gp, 0x20($sp)
/* 0C30 */ sw     $a0, 0x30($sp)
/* 0C34 */ sw     $a1, 0x34($sp)
/* 0C38 */ sw     $a2, 0x38($sp)
/* 0C3C */ sw     $a3, 0x3C($sp)
/* 0C40 */ lw     $t6, 0x30($sp)
/* 0C44 */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 0C48 */ lw     $v0, 0x4C($t6)
/* 0C4C */ lw     $v1, 0xB8($t6)
/* 0C50 */ lw     $t7, 0x0($t7)
/* 0C54 */ lw     $a0, 0x14($v0)
/* 0C58 */ sw     $v1, 0x2C($sp)
/* 0C5C */ lw     $t8, 0x0($t7)
/* 0C60 */ lw     $t9, 0x68($t8)  # gDLL_gameplay[25]
/* 0C64 */ jalr   $t9
/* 0C68 */ nop
/* 0C6C */ lw     $gp, 0x20($sp)
/* 0C70 */ lw     $v1, 0x2C($sp)
/* 0C74 */ beqz   $v0, .LCF4
/* 0C78 */ lw     $a0, 0x30($sp)
/* 0C7C */ lh     $v0, 0x10($v1)
/* 0C80 */ beqz   $v0, .LC90
/* 0C84 */ slti   $at, $v0, 0x33
/* 0C88 */ bnel   $at, $zero, .LCF8
/* 0C8C */ lw     $ra, 0x24($sp)
.LC90:
/* 0C90 */ lw     $t0, 0x0($v1)
/* 0C94 */ bnel   $t0, $zero, .LCF8
/* 0C98 */ lw     $ra, 0x24($sp)
/* 0C9C */ lw     $t1, 0xE0($a0)
/* 0CA0 */ lb     $t2, 0x47($sp)
/* 0CA4 */ addiu  $at, $zero, -0x1
/* 0CA8 */ beqz   $t1, .LCC0
/* 0CAC */ lb     $t3, 0x47($sp)
/* 0CB0 */ beq    $t2, $at, .LCC8
/* 0CB4 */ nop
/* 0CB8 */ b      .LCF8
/* 0CBC */ lw     $ra, 0x24($sp)
.LCC0:
/* 0CC0 */ beql   $t3, $zero, .LCF8
/* 0CC4 */ lw     $ra, 0x24($sp)
.LCC8:
/* 0CC8 */ lw     $t9, GOT_objDrawModel($gp)
/* 0CCC */ lui    $at, 0x3F80
/* 0CD0 */ mtc1   $at, $f4
/* 0CD4 */ lw     $t4, 0x40($sp)
/* 0CD8 */ lw     $a1, 0x34($sp)
/* 0CDC */ lw     $a2, 0x38($sp)
/* 0CE0 */ lw     $a3, 0x3C($sp)
/* 0CE4 */ sw     $t4, 0x10($sp)
/* 0CE8 */ jalr   $t9
/* 0CEC */ swc1   $f4, 0x14($sp)
/* 0CF0 */ lw     $gp, 0x20($sp)
.LCF4:
/* 0CF4 */ lw     $ra, 0x24($sp)
.LCF8:
/* 0CF8 */ addiu  $sp, $sp, 0x30
/* 0CFC */ jr     $ra
/* 0D00 */ nop

# export 4
glabel SmallBasket_free
/* 0D04 */ lui    $gp, 0x0
/* 0D08 */ ori    $gp, $gp, 0x0
/* 0D0C */ nop
/* 0D10 */ addiu  $sp, $sp, -0x28
/* 0D14 */ sw     $ra, 0x1C($sp)
/* 0D18 */ sw     $gp, 0x18($sp)
/* 0D1C */ sw     $a1, 0x2C($sp)
/* 0D20 */ lw     $t7, GOT_gDLL_modgfx($gp)
/* 0D24 */ lw     $t6, 0xB8($a0)
/* 0D28 */ lw     $t7, 0x0($t7)
/* 0D2C */ sw     $t6, 0x24($sp)
/* 0D30 */ lw     $t8, 0x0($t7)
/* 0D34 */ lw     $t9, 0x18($t8)  # gDLL_modgfx[5]
/* 0D38 */ jalr   $t9
/* 0D3C */ nop
/* 0D40 */ lw     $gp, 0x18($sp)
/* 0D44 */ lw     $t9, GOT_dllFree($gp)
/* 0D48 */ lw     $a0, GOT_data($gp)
/* 0D4C */ jalr   $t9
/* 0D50 */ lw     $a0, %lo(data_0)($a0)
/* 0D54 */ lw     $t0, 0x24($sp)
/* 0D58 */ lw     $gp, 0x18($sp)
/* 0D5C */ lw     $a0, 0x8($t0)
/* 0D60 */ beql   $a0, $zero, .LD90
/* 0D64 */ lw     $ra, 0x1C($sp)
/* 0D68 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0D6C */ lw     $t1, 0x0($t1)
/* 0D70 */ lw     $t2, 0x0($t1)
/* 0D74 */ lw     $t9, 0x1C($t2)  # gDLL_amsfx[6]
/* 0D78 */ jalr   $t9
/* 0D7C */ nop
/* 0D80 */ lw     $t3, 0x24($sp)
/* 0D84 */ lw     $gp, 0x18($sp)
/* 0D88 */ sw     $zero, 0x8($t3)
/* 0D8C */ lw     $ra, 0x1C($sp)
.LD90:
/* 0D90 */ addiu  $sp, $sp, 0x28
/* 0D94 */ jr     $ra
/* 0D98 */ nop

# export 5
glabel SmallBasket_getModelFlags
/* 0D9C */ sw     $a0, 0x0($sp)
/* 0DA0 */ or     $v0, $zero, $zero
/* 0DA4 */ jr     $ra
/* 0DA8 */ nop

# export 6
glabel SmallBasket_getStateSize
/* 0DAC */ sw     $a0, 0x0($sp)
/* 0DB0 */ sw     $a1, 0x4($sp)
/* 0DB4 */ addiu  $v0, $zero, 0x28
/* 0DB8 */ jr     $ra
/* 0DBC */ nop

# A pressed at it: hides the button from others, hits off, returns 1
glabel SmallBasket_checkPickUp
/* 0DC0 */ lui    $gp, 0x0
/* 0DC4 */ ori    $gp, $gp, 0x0
/* 0DC8 */ nop
/* 0DCC */ addiu  $sp, $sp, -0x20
/* 0DD0 */ sw     $ra, 0x1C($sp)
/* 0DD4 */ sw     $gp, 0x18($sp)
/* 0DD8 */ sw     $a0, 0x20($sp)
/* 0DDC */ sw     $a1, 0x24($sp)
/* 0DE0 */ sw     $a2, 0x28($sp)
/* 0DE4 */ lw     $t6, GOT_gDLL_camcontrol($gp)
/* 0DE8 */ lw     $t6, 0x0($t6)
/* 0DEC */ lw     $t7, 0x0($t6)
/* 0DF0 */ lw     $t9, 0x3C($t7)  # gDLL_camcontrol[14]
/* 0DF4 */ jalr   $t9
/* 0DF8 */ nop
/* 0DFC */ lw     $a2, 0x20($sp)
/* 0E00 */ lw     $gp, 0x18($sp)
/* 0E04 */ or     $v1, $zero, $zero
/* 0E08 */ lbu    $t8, 0xAF($a2)
/* 0E0C */ andi   $t0, $t8, 0x1
/* 0E10 */ beql   $t0, $zero, .LE68
/* 0E14 */ or     $v0, $v1, $zero
/* 0E18 */ lw     $t1, 0xE0($a2)
/* 0E1C */ bnel   $t1, $zero, .LE68
/* 0E20 */ or     $v0, $v1, $zero
/* 0E24 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 0E28 */ or     $a0, $zero, $zero
/* 0E2C */ ori    $a1, $zero, 0x8000
/* 0E30 */ jalr   $t9
/* 0E34 */ nop
/* 0E38 */ lw     $v0, 0x28($sp)
/* 0E3C */ lw     $gp, 0x18($sp)
/* 0E40 */ lw     $a0, 0x20($sp)
/* 0E44 */ addiu  $t2, $zero, -0x8000
/* 0E48 */ sh     $t2, 0xC($v0)
/* 0E4C */ sh     $zero, 0xE($v0)
/* 0E50 */ lw     $t9, GOT_objHitsOff($gp)
/* 0E54 */ jalr   $t9
/* 0E58 */ nop
/* 0E5C */ lw     $gp, 0x18($sp)
/* 0E60 */ addiu  $v1, $zero, 0x1
/* 0E64 */ or     $v0, $v1, $zero
.LE68:
/* 0E68 */ lw     $ra, 0x1C($sp)
/* 0E6C */ addiu  $sp, $sp, 0x20
/* 0E70 */ jr     $ra
/* 0E74 */ nop

# sphere test from the last place; stops at the wall and returns 1
glabel SmallBasket_collideThrown
/* 0E78 */ lui    $gp, 0x0
/* 0E7C */ ori    $gp, $gp, 0x0
/* 0E80 */ nop
/* 0E84 */ addiu  $sp, $sp, -0x128
/* 0E88 */ sw     $s0, 0x1C($sp)
/* 0E8C */ or     $s0, $a0, $zero
/* 0E90 */ sw     $ra, 0x24($sp)
/* 0E94 */ sw     $gp, 0x20($sp)
/* 0E98 */ lw     $v1, 0x54($s0)
/* 0E9C */ lw     $v0, 0x40($v1)
/* 0EA0 */ srl    $t6, $v0, 4
/* 0EA4 */ beqz   $t6, .LF1C
/* 0EA8 */ nop
/* 0EAC */ lb     $t7, 0x61($v1)
/* 0EB0 */ addiu  $a0, $sp, 0x44
/* 0EB4 */ addiu  $a1, $sp, 0xC8
/* 0EB8 */ bnez   $t7, .LF1C
/* 0EBC */ addiu  $a2, $sp, 0xF8
/* 0EC0 */ lwc1   $f4, 0xC($s0)
/* 0EC4 */ addiu  $t9, $zero, -0x1
/* 0EC8 */ addiu  $t1, $zero, 0x3
/* 0ECC */ swc1   $f4, 0xF8($sp)
/* 0ED0 */ lwc1   $f6, 0x10($s0)
/* 0ED4 */ addiu  $a3, $sp, 0x9C
/* 0ED8 */ swc1   $f6, 0xFC($sp)
/* 0EDC */ lwc1   $f8, 0x14($s0)
/* 0EE0 */ swc1   $f8, 0x100($sp)
/* 0EE4 */ lwc1   $f10, 0x80($s0)
/* 0EE8 */ swc1   $f10, 0xC8($sp)
/* 0EEC */ lwc1   $f16, 0x84($s0)
/* 0EF0 */ swc1   $f16, 0xCC($sp)
/* 0EF4 */ lwc1   $f18, 0x88($s0)
/* 0EF8 */ swc1   $f18, 0xD0($sp)
/* 0EFC */ lh     $t8, 0x52($v1)
/* 0F00 */ sb     $t9, 0xAC($sp)
/* 0F04 */ sb     $t1, 0xB0($sp)
/* 0F08 */ mtc1   $t8, $f4
/* 0F0C */ nop
/* 0F10 */ cvt.s.w $f6, $f4
/* 0F14 */ b      .LF24
/* 0F18 */ swc1   $f6, 0x9C($sp)
.LF1C:
/* 0F1C */ b      .L10F0
/* 0F20 */ or     $v0, $zero, $zero
.LF24:
/* 0F24 */ lw     $t9, GOT_geomBoxOfSpheres($gp)
/* 0F28 */ addiu  $t2, $zero, 0x1
/* 0F2C */ sw     $t2, 0x10($sp)
/* 0F30 */ jalr   $t9
/* 0F34 */ sw     $v1, 0x40($sp)
/* 0F38 */ lw     $gp, 0x20($sp)
/* 0F3C */ lw     $v1, 0x40($sp)
/* 0F40 */ or     $a0, $s0, $zero
/* 0F44 */ lw     $t9, GOT_hitTrackCollect($gp)
/* 0F48 */ addiu  $a1, $sp, 0x44
/* 0F4C */ lbu    $a2, 0xA1($v1)
/* 0F50 */ jalr   $t9
/* 0F54 */ nop
/* 0F58 */ lw     $gp, 0x20($sp)
/* 0F5C */ addiu  $t0, $sp, 0x5C
/* 0F60 */ sw     $t0, 0x10($sp)
/* 0F64 */ lw     $t9, GOT_hitTrackMoveSpheres($gp)
/* 0F68 */ or     $a0, $s0, $zero
/* 0F6C */ addiu  $a1, $sp, 0xC8
/* 0F70 */ addiu  $a2, $sp, 0xF8
/* 0F74 */ addiu  $a3, $zero, 0x1
/* 0F78 */ jalr   $t9
/* 0F7C */ sw     $zero, 0x14($sp)
/* 0F80 */ andi   $a0, $v0, 0xFF
/* 0F84 */ lw     $gp, 0x20($sp)
/* 0F88 */ lw     $v1, 0x40($sp)
/* 0F8C */ beqz   $a0, .L10EC
/* 0F90 */ addiu  $t0, $sp, 0x5C
/* 0F94 */ andi   $t3, $a0, 0x1
/* 0F98 */ beqz   $t3, .LFA8
/* 0F9C */ or     $v0, $a0, $zero
/* 0FA0 */ b      .LFCC
/* 0FA4 */ or     $a0, $zero, $zero
.LFA8:
/* 0FA8 */ andi   $t4, $v0, 0x2
/* 0FAC */ beqz   $t4, .LFBC
/* 0FB0 */ andi   $t5, $v0, 0x4
/* 0FB4 */ b      .LFCC
/* 0FB8 */ addiu  $a0, $zero, 0x1
.LFBC:
/* 0FBC */ beqz   $t5, .LFCC
/* 0FC0 */ addiu  $a0, $zero, 0x3
/* 0FC4 */ b      .LFCC
/* 0FC8 */ addiu  $a0, $zero, 0x2
.LFCC:
/* 0FCC */ addu   $t6, $t0, $a0
/* 0FD0 */ lb     $t7, 0x50($t6)
/* 0FD4 */ sll    $t8, $a0, 2
/* 0FD8 */ subu   $t8, $t8, $a0
/* 0FDC */ sll    $t9, $t8, 2
/* 0FE0 */ addiu  $t1, $sp, 0xF8
/* 0FE4 */ addu   $a1, $t9, $t1
/* 0FE8 */ sb     $t7, 0x9C($v1)
/* 0FEC */ lwc1   $f8, 0x0($a1)
/* 0FF0 */ sll    $t2, $a0, 4
/* 0FF4 */ lw     $a2, GOT_bss($gp)
/* 0FF8 */ swc1   $f8, 0x34($v1)
/* 0FFC */ lwc1   $f10, 0x4($a1)
/* 1000 */ addu   $v0, $t0, $t2
/* 1004 */ sll    $t3, $a0, 2
/* 1008 */ swc1   $f10, 0x38($v1)
/* 100C */ lwc1   $f16, 0x8($a1)
/* 1010 */ addu   $t4, $t0, $t3
/* 1014 */ addiu  $a2, $a2, %lo(bss_0)
/* 1018 */ swc1   $f16, 0x3C($v1)
/* 101C */ lw     $t5, 0x58($t4)
/* 1020 */ lwc1   $f18, 0x0($v0)
/* 1024 */ lwc1   $f4, 0x4($v0)
/* 1028 */ lwc1   $f6, 0x8($v0)
/* 102C */ lwc1   $f8, 0xC($v0)
/* 1030 */ swc1   $f18, 0x0($a2)
/* 1034 */ swc1   $f4, 0x4($a2)
/* 1038 */ swc1   $f6, 0x8($a2)
/* 103C */ beqz   $t5, .L1098
/* 1040 */ swc1   $f8, 0xC($a2)
/* 1044 */ lb     $t6, 0x9D($v1)
/* 1048 */ lwc1   $f10, 0x34($v1)
/* 104C */ mtc1   $zero, $f0
/* 1050 */ ori    $t7, $t6, 0x2
/* 1054 */ sb     $t7, 0x9D($v1)
/* 1058 */ swc1   $f10, 0xC($s0)
/* 105C */ lwc1   $f16, 0x38($v1)
/* 1060 */ lwc1   $f4, 0x80($s0)
/* 1064 */ addiu  $v0, $zero, 0x1
/* 1068 */ swc1   $f16, 0x10($s0)
/* 106C */ lwc1   $f18, 0x3C($v1)
/* 1070 */ swc1   $f18, 0x14($s0)
/* 1074 */ swc1   $f4, 0x10($v1)
/* 1078 */ lwc1   $f6, 0x84($s0)
/* 107C */ swc1   $f6, 0x14($v1)
/* 1080 */ lwc1   $f8, 0x88($s0)
/* 1084 */ swc1   $f8, 0x18($v1)
/* 1088 */ swc1   $f0, 0x24($s0)
/* 108C */ swc1   $f0, 0x28($s0)
/* 1090 */ b      .L10F0
/* 1094 */ swc1   $f0, 0x2C($s0)
.L1098:
/* 1098 */ lb     $t8, 0x9D($v1)
/* 109C */ lwc1   $f10, 0x34($v1)
/* 10A0 */ mtc1   $zero, $f0
/* 10A4 */ ori    $t9, $t8, 0x1
/* 10A8 */ sb     $t9, 0x9D($v1)
/* 10AC */ swc1   $f10, 0xC($s0)
/* 10B0 */ lwc1   $f16, 0x38($v1)
/* 10B4 */ lwc1   $f4, 0x80($s0)
/* 10B8 */ addiu  $v0, $zero, 0x1
/* 10BC */ swc1   $f16, 0x10($s0)
/* 10C0 */ lwc1   $f18, 0x3C($v1)
/* 10C4 */ swc1   $f18, 0x14($s0)
/* 10C8 */ swc1   $f4, 0x10($v1)
/* 10CC */ lwc1   $f6, 0x84($s0)
/* 10D0 */ swc1   $f6, 0x14($v1)
/* 10D4 */ lwc1   $f8, 0x88($s0)
/* 10D8 */ swc1   $f8, 0x18($v1)
/* 10DC */ swc1   $f0, 0x24($s0)
/* 10E0 */ swc1   $f0, 0x28($s0)
/* 10E4 */ b      .L10F0
/* 10E8 */ swc1   $f0, 0x2C($s0)
.L10EC:
/* 10EC */ or     $v0, $zero, $zero
.L10F0:
/* 10F0 */ lw     $ra, 0x24($sp)
/* 10F4 */ lw     $s0, 0x1C($sp)
/* 10F8 */ addiu  $sp, $sp, 0x128
/* 10FC */ jr     $ra
/* 1100 */ nop

# creates what is inside: scorpion, scarabs or food; type 7 decides by the player's life
glabel SmallBasket_dropContents
/* 1104 */ lui    $gp, 0x0
/* 1108 */ ori    $gp, $gp, 0x0
/* 110C */ nop
/* 1110 */ addiu  $sp, $sp, -0xC8
/* 1114 */ sw     $s2, 0x54($sp)
/* 1118 */ lw     $s2, GOT_bss($gp)
/* 111C */ sw     $s3, 0x58($sp)
/* 1120 */ sw     $s1, 0x50($sp)
/* 1124 */ or     $s1, $a0, $zero
/* 1128 */ or     $s3, $a1, $zero
/* 112C */ sw     $ra, 0x74($sp)
/* 1130 */ sw     $fp, 0x70($sp)
/* 1134 */ sw     $gp, 0x6C($sp)
/* 1138 */ sw     $s7, 0x68($sp)
/* 113C */ sw     $s6, 0x64($sp)
/* 1140 */ sw     $s5, 0x60($sp)
/* 1144 */ sw     $s4, 0x5C($sp)
/* 1148 */ sw     $s0, 0x4C($sp)
/* 114C */ sdc1   $f30, 0x40($sp)
/* 1150 */ sdc1   $f28, 0x38($sp)
/* 1154 */ sdc1   $f26, 0x30($sp)
/* 1158 */ sdc1   $f24, 0x28($sp)
/* 115C */ sdc1   $f22, 0x20($sp)
/* 1160 */ sdc1   $f20, 0x18($sp)
/* 1164 */ sw     $a2, 0xD0($sp)
/* 1168 */ addiu  $s2, $s2, %lo(bss_0)
/* 116C */ lui    $at, 0x3E80
/* 1170 */ mtc1   $at, $f6
/* 1174 */ lwc1   $f4, 0x4($s2)
/* 1178 */ or     $fp, $zero, $zero
/* 117C */ lw     $t6, 0xD0($sp)
/* 1180 */ c.lt.s $f4, $f6
/* 1184 */ lw     $t2, 0xD0($sp)
/* 1188 */ bc1fl  .L1198
/* 118C */ lbu    $v0, 0x25($t6)
/* 1190 */ addiu  $fp, $zero, 0x1
/* 1194 */ lbu    $v0, 0x25($t6)
.L1198:
/* 1198 */ addiu  $at, $zero, 0x7
/* 119C */ bne    $v0, $at, .L132C
/* 11A0 */ sll    $s0, $v0, 16
/* 11A4 */ lw     $t7, 0x68($s3)
/* 11A8 */ or     $a0, $s3, $zero
/* 11AC */ lw     $t8, 0x0($t7)
/* 11B0 */ lw     $t9, 0x6C($t8)
/* 11B4 */ jalr   $t9
/* 11B8 */ nop
/* 11BC */ lw     $t0, 0x68($s3)
/* 11C0 */ mtc1   $v0, $f8
/* 11C4 */ lw     $gp, 0x6C($sp)
/* 11C8 */ lw     $t1, 0x0($t0)
/* 11CC */ or     $a0, $s3, $zero
/* 11D0 */ cvt.s.w $f20, $f8
/* 11D4 */ lw     $t9, 0x70($t1)
/* 11D8 */ jalr   $t9
/* 11DC */ nop
/* 11E0 */ mtc1   $v0, $f10
/* 11E4 */ lui    $at, 0x4248
/* 11E8 */ mtc1   $at, $f14
/* 11EC */ cvt.s.w $f0, $f10
/* 11F0 */ lui    $at, 0x42C8
/* 11F4 */ mtc1   $at, $f18
/* 11F8 */ lw     $gp, 0x6C($sp)
/* 11FC */ lui    $at, 0x4296
/* 1200 */ div.s  $f16, $f20, $f0
/* 1204 */ mov.s  $f22, $f0
/* 1208 */ mul.s  $f2, $f16, $f18
/* 120C */ c.le.s $f2, $f14
/* 1210 */ mov.s  $f12, $f2
/* 1214 */ bc1fl  .L126C
/* 1218 */ mtc1   $at, $f10
/* 121C */ lui    $at, 0x3E80
/* 1220 */ mtc1   $at, $f4
/* 1224 */ addiu  $s0, $zero, 0x6
/* 1228 */ mul.s  $f6, $f0, $f4
/* 122C */ trunc.w.s $f8, $f6
/* 1230 */ mfc1   $v0, $f8
/* 1234 */ nop
/* 1238 */ sll    $t3, $v0, 16
/* 123C */ sra    $a1, $t3, 16
/* 1240 */ bgtz   $a1, .L124C
/* 1244 */ nop
/* 1248 */ addiu  $a1, $zero, 0x1
.L124C:
/* 124C */ lw     $t9, GOT_mathRnd($gp)
/* 1250 */ addiu  $a0, $zero, 0x1
/* 1254 */ jalr   $t9
/* 1258 */ nop
/* 125C */ lw     $gp, 0x6C($sp)
/* 1260 */ b      .L133C
/* 1264 */ sw     $v0, 0xA0($sp)
/* 1268 */ mtc1   $at, $f10
.L126C:
/* 126C */ nop
/* 1270 */ c.le.s $f2, $f10
/* 1274 */ nop
/* 1278 */ bc1f   .L1324
/* 127C */ nop
/* 1280 */ sub.s  $f16, $f12, $f14
/* 1284 */ lw     $t9, GOT_mathRnd($gp)
/* 1288 */ or     $a0, $zero, $zero
/* 128C */ trunc.w.s $f18, $f16
/* 1290 */ mfc1   $a1, $f18
/* 1294 */ nop
/* 1298 */ sll    $t6, $a1, 16
/* 129C */ jalr   $t9
/* 12A0 */ sra    $a1, $t6, 16
/* 12A4 */ slti   $at, $v0, 0x7
/* 12A8 */ beqz   $at, .L1304
/* 12AC */ lw     $gp, 0x6C($sp)
/* 12B0 */ lui    $at, 0x3E80
/* 12B4 */ mtc1   $at, $f4
/* 12B8 */ addiu  $s0, $zero, 0x6
/* 12BC */ addiu  $t9, $zero, 0x1
/* 12C0 */ mul.s  $f6, $f22, $f4
/* 12C4 */ trunc.w.s $f8, $f6
/* 12C8 */ mfc1   $v0, $f8
/* 12CC */ nop
/* 12D0 */ sll    $t0, $v0, 16
/* 12D4 */ sra    $t1, $t0, 16
/* 12D8 */ bgtz   $t1, .L12E4
/* 12DC */ sw     $t1, 0xA0($sp)
/* 12E0 */ sw     $t9, 0xA0($sp)
.L12E4:
/* 12E4 */ lw     $t9, GOT_mathRnd($gp)
/* 12E8 */ addiu  $a0, $zero, 0x1
/* 12EC */ lw     $a1, 0xA0($sp)
/* 12F0 */ jalr   $t9
/* 12F4 */ nop
/* 12F8 */ lw     $gp, 0x6C($sp)
/* 12FC */ b      .L133C
/* 1300 */ sw     $v0, 0xA0($sp)
.L1304:
/* 1304 */ lw     $t9, GOT_mathRnd($gp)
/* 1308 */ addiu  $s0, $zero, 0x1
/* 130C */ addiu  $a0, $zero, 0x1
/* 1310 */ jalr   $t9
/* 1314 */ addiu  $a1, $zero, 0x4
/* 1318 */ lw     $gp, 0x6C($sp)
/* 131C */ b      .L133C
/* 1320 */ sw     $v0, 0xA0($sp)
.L1324:
/* 1324 */ b      .L1FDC
/* 1328 */ addiu  $v0, $zero, 0x1
.L132C:
/* 132C */ lbu    $t3, 0x26($t2)
/* 1330 */ sra    $t4, $s0, 16
/* 1334 */ or     $s0, $t4, $zero
/* 1338 */ sw     $t3, 0xA0($sp)
.L133C:
/* 133C */ lw     $t5, 0xA0($sp)
/* 1340 */ lui    $at, 0x4080
/* 1344 */ ori    $s7, $zero, 0xFFFF
/* 1348 */ beqz   $t5, .L1FD8
/* 134C */ lui    $s6, 0xFFFF
/* 1350 */ mtc1   $at, $f28
/* 1354 */ lw     $at, GOT_ro($gp)
/* 1358 */ mtc1   $zero, $f30
/* 135C */ mtc1   $zero, $f22
/* 1360 */ lwc1   $f26, %lo(ro_C)($at)
/* 1364 */ lui    $at, 0x4040
/* 1368 */ mtc1   $at, $f24
/* 136C */ lui    $at, 0x3F80
/* 1370 */ mtc1   $at, $f20
/* 1374 */ sw     $s0, 0x7C($sp)
/* 1378 */ ori    $s6, $s6, 0x1
/* 137C */ ori    $s5, $zero, 0x8001
/* 1380 */ addiu  $s4, $sp, 0xA4
/* 1384 */ lw     $t6, 0xA0($sp)
.L1388:
/* 1388 */ lw     $t8, 0x7C($sp)
/* 138C */ addiu  $t7, $t6, -0x1
/* 1390 */ sltiu  $at, $t8, 0x7
/* 1394 */ beqz   $at, .L1FCC
/* 1398 */ sw     $t7, 0xA0($sp)
/* 139C */ lw     $at, GOT_ro($gp)
/* 13A0 */ sll    $t8, $t8, 2
/* 13A4 */ addu   $at, $at, $t8
/* 13A8 */ lw     $t8, %lo(jtbl_10)($at)
/* 13AC */ addu   $t8, $t8, $gp
/* 13B0 */ jr     $t8
/* 13B4 */ nop
.L13B8:
/* 13B8 */ lw     $t9, GOT_objNewPlacement($gp)
/* 13BC */ addiu  $a0, $zero, 0x24
/* 13C0 */ addiu  $a1, $zero, 0x3E2
/* 13C4 */ jalr   $t9
/* 13C8 */ nop
/* 13CC */ lw     $gp, 0x6C($sp)
/* 13D0 */ or     $s0, $v0, $zero
/* 13D4 */ addiu  $a0, $zero, -0x7F
/* 13D8 */ lw     $t9, GOT_mathRnd($gp)
/* 13DC */ addiu  $a1, $zero, 0x7E
/* 13E0 */ jalr   $t9
/* 13E4 */ nop
/* 13E8 */ lw     $gp, 0x6C($sp)
/* 13EC */ sb     $v0, 0x18($s0)
/* 13F0 */ addiu  $a0, $zero, -0xA
/* 13F4 */ lw     $t9, GOT_mathRnd($gp)
/* 13F8 */ addiu  $a1, $zero, 0xA
/* 13FC */ jalr   $t9
/* 1400 */ nop
/* 1404 */ mtc1   $v0, $f10
/* 1408 */ lwc1   $f18, 0xC($s1)
/* 140C */ lw     $gp, 0x6C($sp)
/* 1410 */ cvt.s.w $f16, $f10
/* 1414 */ addiu  $a0, $zero, -0xA
/* 1418 */ addiu  $a1, $zero, 0xA
/* 141C */ add.s  $f4, $f16, $f18
/* 1420 */ swc1   $f4, 0x8($s0)
/* 1424 */ lwc1   $f6, 0x10($s1)
/* 1428 */ swc1   $f6, 0xC($s0)
/* 142C */ lw     $t9, GOT_mathRnd($gp)
/* 1430 */ jalr   $t9
/* 1434 */ nop
/* 1438 */ mtc1   $v0, $f8
/* 143C */ lwc1   $f16, 0x14($s1)
/* 1440 */ lw     $gp, 0x6C($sp)
/* 1444 */ cvt.s.w $f10, $f8
/* 1448 */ addiu  $t0, $zero, 0x31
/* 144C */ addiu  $t1, $zero, 0x4
/* 1450 */ sh     $t0, 0x1A($s0)
/* 1454 */ sb     $t1, 0x19($s0)
/* 1458 */ or     $a0, $s0, $zero
/* 145C */ add.s  $f18, $f10, $f16
/* 1460 */ addiu  $a1, $zero, 0x5
/* 1464 */ addiu  $a3, $zero, -0x1
/* 1468 */ swc1   $f18, 0x10($s0)
/* 146C */ lw     $t9, 0x30($s1)
/* 1470 */ lb     $a2, 0xAC($s1)
/* 1474 */ sw     $t9, 0x10($sp)
/* 1478 */ lw     $t9, GOT_objSetupObject($gp)
/* 147C */ jalr   $t9
/* 1480 */ nop
/* 1484 */ b      .L1FCC
/* 1488 */ lw     $gp, 0x6C($sp)
.L148C:
/* 148C */ lw     $t9, GOT_objNewPlacement($gp)
/* 1490 */ addiu  $a0, $zero, 0x24
/* 1494 */ addiu  $a1, $zero, 0x3D3
/* 1498 */ jalr   $t9
/* 149C */ nop
/* 14A0 */ lwc1   $f4, 0xC($s1)
/* 14A4 */ lw     $gp, 0x6C($sp)
/* 14A8 */ addiu  $t2, $zero, 0x190
/* 14AC */ swc1   $f4, 0x8($v0)
/* 14B0 */ lwc1   $f6, 0x10($s1)
/* 14B4 */ or     $a0, $v0, $zero
/* 14B8 */ addiu  $a1, $zero, 0x5
/* 14BC */ swc1   $f6, 0xC($v0)
/* 14C0 */ lwc1   $f8, 0x14($s1)
/* 14C4 */ sh     $t2, 0x1A($v0)
/* 14C8 */ addiu  $a3, $zero, -0x1
/* 14CC */ swc1   $f8, 0x10($v0)
/* 14D0 */ lw     $t9, GOT_objSetupObject($gp)
/* 14D4 */ lw     $t3, 0x30($s1)
/* 14D8 */ lb     $a2, 0xAC($s1)
/* 14DC */ jalr   $t9
/* 14E0 */ sw     $t3, 0x10($sp)
/* 14E4 */ lw     $gp, 0x6C($sp)
/* 14E8 */ beqz   $fp, .L1518
/* 14EC */ or     $s0, $v0, $zero
/* 14F0 */ lwc1   $f10, 0x0($s2)
/* 14F4 */ mul.s  $f16, $f10, $f24
/* 14F8 */ swc1   $f16, 0x24($v0)
/* 14FC */ lwc1   $f18, 0x4($s2)
/* 1500 */ mul.s  $f4, $f18, $f28
/* 1504 */ swc1   $f4, 0x28($v0)
/* 1508 */ lwc1   $f6, 0x8($s2)
/* 150C */ mul.s  $f8, $f6, $f24
/* 1510 */ b      .L1538
/* 1514 */ swc1   $f8, 0x2C($v0)
.L1518:
/* 1518 */ lwc1   $f10, 0xC($s1)
/* 151C */ lwc1   $f16, 0xC($s3)
/* 1520 */ sub.s  $f18, $f10, $f16
/* 1524 */ swc1   $f18, 0x24($v0)
/* 1528 */ lwc1   $f6, 0x14($s3)
/* 152C */ lwc1   $f4, 0x14($s1)
/* 1530 */ sub.s  $f8, $f4, $f6
/* 1534 */ swc1   $f8, 0x2C($v0)
.L1538:
/* 1538 */ lwc1   $f0, 0x24($v0)
/* 153C */ lwc1   $f2, 0x2C($v0)
/* 1540 */ mul.s  $f10, $f0, $f0
/* 1544 */ nop
/* 1548 */ mul.s  $f16, $f2, $f2
/* 154C */ add.s  $f12, $f10, $f16
/* 1550 */ c.eq.s $f12, $f30
/* 1554 */ nop
/* 1558 */ bc1t   .L1588
/* 155C */ nop
/* 1560 */ lw     $t9, GOT_sqrtf($gp)
/* 1564 */ jalr   $t9
/* 1568 */ nop
/* 156C */ lwc1   $f18, 0x24($s0)
/* 1570 */ lwc1   $f6, 0x2C($s0)
/* 1574 */ lw     $gp, 0x6C($sp)
/* 1578 */ div.s  $f4, $f18, $f0
/* 157C */ div.s  $f8, $f6, $f0
/* 1580 */ swc1   $f4, 0x24($s0)
/* 1584 */ swc1   $f8, 0x2C($s0)
.L1588:
/* 1588 */ lw     $t9, GOT_mathRnd($gp)
/* 158C */ or     $a0, $zero, $zero
/* 1590 */ addiu  $a1, $zero, 0x19
/* 1594 */ jalr   $t9
/* 1598 */ nop
/* 159C */ mtc1   $v0, $f16
/* 15A0 */ lwc1   $f10, 0x24($s0)
/* 15A4 */ lw     $gp, 0x6C($sp)
/* 15A8 */ cvt.s.w $f18, $f16
/* 15AC */ or     $a0, $zero, $zero
/* 15B0 */ addiu  $a1, $zero, 0x19
/* 15B4 */ mul.s  $f4, $f26, $f18
/* 15B8 */ sub.s  $f6, $f20, $f4
/* 15BC */ mul.s  $f8, $f10, $f6
/* 15C0 */ swc1   $f8, 0x24($s0)
/* 15C4 */ lw     $t9, GOT_mathRnd($gp)
/* 15C8 */ jalr   $t9
/* 15CC */ nop
/* 15D0 */ mtc1   $v0, $f18
/* 15D4 */ lwc1   $f16, 0x2C($s0)
/* 15D8 */ lw     $gp, 0x6C($sp)
/* 15DC */ cvt.s.w $f4, $f18
/* 15E0 */ addiu  $a0, $zero, -0x2710
/* 15E4 */ lw     $at, GOT_ro($gp)
/* 15E8 */ addiu  $a1, $zero, 0x2710
/* 15EC */ mul.s  $f10, $f26, $f4
/* 15F0 */ sub.s  $f6, $f20, $f10
/* 15F4 */ mul.s  $f8, $f16, $f6
/* 15F8 */ swc1   $f8, 0x2C($s0)
/* 15FC */ lwc1   $f18, %lo(ro_2C)($at)
/* 1600 */ swc1   $f18, 0x28($s0)
/* 1604 */ lw     $t9, GOT_mathRnd($gp)
/* 1608 */ swc1   $f22, 0xB0($sp)
/* 160C */ swc1   $f22, 0xB4($sp)
/* 1610 */ swc1   $f22, 0xB8($sp)
/* 1614 */ swc1   $f20, 0xAC($sp)
/* 1618 */ sh     $zero, 0xA8($sp)
/* 161C */ jalr   $t9
/* 1620 */ sh     $zero, 0xA6($sp)
/* 1624 */ lw     $gp, 0x6C($sp)
/* 1628 */ sh     $v0, 0xA4($sp)
/* 162C */ or     $a0, $s4, $zero
/* 1630 */ lw     $t9, GOT_vec3fRotate($gp)
/* 1634 */ addiu  $a1, $s0, 0x24
/* 1638 */ jalr   $t9
/* 163C */ nop
/* 1640 */ lw     $gp, 0x6C($sp)
/* 1644 */ lwc1   $f14, 0x2C($s0)
/* 1648 */ lwc1   $f12, 0x24($s0)
/* 164C */ lw     $t9, GOT_arctan2f($gp)
/* 1650 */ neg.s  $f14, $f14
/* 1654 */ jalr   $t9
/* 1658 */ nop
/* 165C */ lh     $t4, 0x0($s0)
/* 1660 */ andi   $t7, $v0, 0xFFFF
/* 1664 */ lw     $gp, 0x6C($sp)
/* 1668 */ subu   $v1, $t4, $t7
/* 166C */ slt    $at, $v1, $s5
/* 1670 */ bnel   $at, $zero, .L1680
/* 1674 */ slti   $at, $v1, -0x8000
/* 1678 */ addu   $v1, $v1, $s6
/* 167C */ slti   $at, $v1, -0x8000
.L1680:
/* 1680 */ beqz   $at, .L168C
/* 1684 */ nop
/* 1688 */ addu   $v1, $v1, $s7
.L168C:
/* 168C */ b      .L1FCC
/* 1690 */ sh     $v1, 0x0($s0)
.L1694:
/* 1694 */ lw     $t9, GOT_objNewPlacement($gp)
/* 1698 */ addiu  $a0, $zero, 0x24
/* 169C */ addiu  $a1, $zero, 0x3D4
/* 16A0 */ jalr   $t9
/* 16A4 */ nop
/* 16A8 */ lw     $gp, 0x6C($sp)
/* 16AC */ or     $s0, $v0, $zero
/* 16B0 */ addiu  $a0, $zero, -0x7F
/* 16B4 */ lw     $t9, GOT_mathRnd($gp)
/* 16B8 */ addiu  $a1, $zero, 0x7E
/* 16BC */ jalr   $t9
/* 16C0 */ nop
/* 16C4 */ lw     $gp, 0x6C($sp)
/* 16C8 */ sb     $v0, 0x18($s0)
/* 16CC */ lwc1   $f4, 0xC($s1)
/* 16D0 */ addiu  $t8, $zero, 0x190
/* 16D4 */ or     $a0, $s0, $zero
/* 16D8 */ swc1   $f4, 0x8($s0)
/* 16DC */ lwc1   $f10, 0x10($s1)
/* 16E0 */ addiu  $a1, $zero, 0x5
/* 16E4 */ addiu  $a3, $zero, -0x1
/* 16E8 */ swc1   $f10, 0xC($s0)
/* 16EC */ lwc1   $f16, 0x14($s1)
/* 16F0 */ sh     $t8, 0x1A($s0)
/* 16F4 */ swc1   $f16, 0x10($s0)
/* 16F8 */ lw     $t9, GOT_objSetupObject($gp)
/* 16FC */ lw     $t0, 0x30($s1)
/* 1700 */ lb     $a2, 0xAC($s1)
/* 1704 */ jalr   $t9
/* 1708 */ sw     $t0, 0x10($sp)
/* 170C */ lw     $gp, 0x6C($sp)
/* 1710 */ beqz   $fp, .L1740
/* 1714 */ or     $s0, $v0, $zero
/* 1718 */ lwc1   $f6, 0x0($s2)
/* 171C */ mul.s  $f8, $f6, $f24
/* 1720 */ swc1   $f8, 0x24($v0)
/* 1724 */ lwc1   $f18, 0x4($s2)
/* 1728 */ mul.s  $f4, $f18, $f28
/* 172C */ swc1   $f4, 0x28($v0)
/* 1730 */ lwc1   $f10, 0x8($s2)
/* 1734 */ mul.s  $f16, $f10, $f24
/* 1738 */ b      .L1760
/* 173C */ swc1   $f16, 0x2C($v0)
.L1740:
/* 1740 */ lwc1   $f6, 0xC($s1)
/* 1744 */ lwc1   $f8, 0xC($s3)
/* 1748 */ sub.s  $f18, $f6, $f8
/* 174C */ swc1   $f18, 0x24($v0)
/* 1750 */ lwc1   $f10, 0x14($s3)
/* 1754 */ lwc1   $f4, 0x14($s1)
/* 1758 */ sub.s  $f16, $f4, $f10
/* 175C */ swc1   $f16, 0x2C($v0)
.L1760:
/* 1760 */ lwc1   $f0, 0x24($v0)
/* 1764 */ lwc1   $f2, 0x2C($v0)
/* 1768 */ mul.s  $f6, $f0, $f0
/* 176C */ nop
/* 1770 */ mul.s  $f8, $f2, $f2
/* 1774 */ add.s  $f12, $f6, $f8
/* 1778 */ c.eq.s $f12, $f30
/* 177C */ nop
/* 1780 */ bc1t   .L17B0
/* 1784 */ nop
/* 1788 */ lw     $t9, GOT_sqrtf($gp)
/* 178C */ jalr   $t9
/* 1790 */ nop
/* 1794 */ lwc1   $f18, 0x24($s0)
/* 1798 */ lwc1   $f10, 0x2C($s0)
/* 179C */ lw     $gp, 0x6C($sp)
/* 17A0 */ div.s  $f4, $f18, $f0
/* 17A4 */ div.s  $f16, $f10, $f0
/* 17A8 */ swc1   $f4, 0x24($s0)
/* 17AC */ swc1   $f16, 0x2C($s0)
.L17B0:
/* 17B0 */ lw     $t9, GOT_mathRnd($gp)
/* 17B4 */ or     $a0, $zero, $zero
/* 17B8 */ addiu  $a1, $zero, 0x19
/* 17BC */ jalr   $t9
/* 17C0 */ nop
/* 17C4 */ mtc1   $v0, $f8
/* 17C8 */ lwc1   $f6, 0x24($s0)
/* 17CC */ lw     $gp, 0x6C($sp)
/* 17D0 */ cvt.s.w $f18, $f8
/* 17D4 */ or     $a0, $zero, $zero
/* 17D8 */ addiu  $a1, $zero, 0x19
/* 17DC */ mul.s  $f4, $f26, $f18
/* 17E0 */ sub.s  $f10, $f20, $f4
/* 17E4 */ mul.s  $f16, $f6, $f10
/* 17E8 */ swc1   $f16, 0x24($s0)
/* 17EC */ lw     $t9, GOT_mathRnd($gp)
/* 17F0 */ jalr   $t9
/* 17F4 */ nop
/* 17F8 */ mtc1   $v0, $f18
/* 17FC */ lwc1   $f8, 0x2C($s0)
/* 1800 */ lw     $gp, 0x6C($sp)
/* 1804 */ cvt.s.w $f4, $f18
/* 1808 */ addiu  $a0, $zero, -0x2710
/* 180C */ lw     $at, GOT_ro($gp)
/* 1810 */ addiu  $a1, $zero, 0x2710
/* 1814 */ mul.s  $f6, $f26, $f4
/* 1818 */ sub.s  $f10, $f20, $f6
/* 181C */ mul.s  $f16, $f8, $f10
/* 1820 */ swc1   $f16, 0x2C($s0)
/* 1824 */ lwc1   $f18, %lo(ro_30)($at)
/* 1828 */ swc1   $f18, 0x28($s0)
/* 182C */ lw     $t9, GOT_mathRnd($gp)
/* 1830 */ swc1   $f22, 0xB0($sp)
/* 1834 */ swc1   $f22, 0xB4($sp)
/* 1838 */ swc1   $f22, 0xB8($sp)
/* 183C */ swc1   $f20, 0xAC($sp)
/* 1840 */ sh     $zero, 0xA8($sp)
/* 1844 */ jalr   $t9
/* 1848 */ sh     $zero, 0xA6($sp)
/* 184C */ lw     $gp, 0x6C($sp)
/* 1850 */ sh     $v0, 0xA4($sp)
/* 1854 */ or     $a0, $s4, $zero
/* 1858 */ lw     $t9, GOT_vec3fRotate($gp)
/* 185C */ addiu  $a1, $s0, 0x24
/* 1860 */ jalr   $t9
/* 1864 */ nop
/* 1868 */ lw     $gp, 0x6C($sp)
/* 186C */ lwc1   $f14, 0x2C($s0)
/* 1870 */ lwc1   $f12, 0x24($s0)
/* 1874 */ lw     $t9, GOT_arctan2f($gp)
/* 1878 */ neg.s  $f14, $f14
/* 187C */ jalr   $t9
/* 1880 */ nop
/* 1884 */ lh     $t1, 0x0($s0)
/* 1888 */ sll    $t9, $v0, 16
/* 188C */ sra    $t2, $t9, 16
/* 1890 */ andi   $t3, $t2, 0xFFFF
/* 1894 */ subu   $v1, $t1, $t3
/* 1898 */ slt    $at, $v1, $s5
/* 189C */ bnez   $at, .L18A8
/* 18A0 */ lw     $gp, 0x6C($sp)
/* 18A4 */ addu   $v1, $v1, $s6
.L18A8:
/* 18A8 */ slti   $at, $v1, -0x8000
/* 18AC */ beqz   $at, .L18B8
/* 18B0 */ nop
/* 18B4 */ addu   $v1, $v1, $s7
.L18B8:
/* 18B8 */ b      .L1FCC
/* 18BC */ sh     $v1, 0x0($s0)
.L18C0:
/* 18C0 */ lw     $t9, GOT_objNewPlacement($gp)
/* 18C4 */ addiu  $a0, $zero, 0x24
/* 18C8 */ addiu  $a1, $zero, 0x3D5
/* 18CC */ jalr   $t9
/* 18D0 */ nop
/* 18D4 */ lw     $gp, 0x6C($sp)
/* 18D8 */ or     $s0, $v0, $zero
/* 18DC */ addiu  $a0, $zero, -0x7F
/* 18E0 */ lw     $t9, GOT_mathRnd($gp)
/* 18E4 */ addiu  $a1, $zero, 0x7E
/* 18E8 */ jalr   $t9
/* 18EC */ nop
/* 18F0 */ lw     $gp, 0x6C($sp)
/* 18F4 */ sb     $v0, 0x18($s0)
/* 18F8 */ lwc1   $f4, 0xC($s1)
/* 18FC */ addiu  $t5, $zero, 0x7D0
/* 1900 */ or     $a0, $s0, $zero
/* 1904 */ swc1   $f4, 0x8($s0)
/* 1908 */ lwc1   $f6, 0x10($s1)
/* 190C */ addiu  $a1, $zero, 0x5
/* 1910 */ addiu  $a3, $zero, -0x1
/* 1914 */ swc1   $f6, 0xC($s0)
/* 1918 */ lwc1   $f8, 0x14($s1)
/* 191C */ sh     $t5, 0x1A($s0)
/* 1920 */ swc1   $f8, 0x10($s0)
/* 1924 */ lw     $t9, GOT_objSetupObject($gp)
/* 1928 */ lw     $t6, 0x30($s1)
/* 192C */ lb     $a2, 0xAC($s1)
/* 1930 */ jalr   $t9
/* 1934 */ sw     $t6, 0x10($sp)
/* 1938 */ lw     $gp, 0x6C($sp)
/* 193C */ beqz   $fp, .L196C
/* 1940 */ or     $s0, $v0, $zero
/* 1944 */ lwc1   $f10, 0x0($s2)
/* 1948 */ mul.s  $f16, $f10, $f24
/* 194C */ swc1   $f16, 0x24($v0)
/* 1950 */ lwc1   $f18, 0x4($s2)
/* 1954 */ mul.s  $f4, $f18, $f28
/* 1958 */ swc1   $f4, 0x28($v0)
/* 195C */ lwc1   $f6, 0x8($s2)
/* 1960 */ mul.s  $f8, $f6, $f24
/* 1964 */ b      .L198C
/* 1968 */ swc1   $f8, 0x2C($v0)
.L196C:
/* 196C */ lwc1   $f10, 0xC($s1)
/* 1970 */ lwc1   $f16, 0xC($s3)
/* 1974 */ sub.s  $f18, $f10, $f16
/* 1978 */ swc1   $f18, 0x24($v0)
/* 197C */ lwc1   $f6, 0x14($s3)
/* 1980 */ lwc1   $f4, 0x14($s1)
/* 1984 */ sub.s  $f8, $f4, $f6
/* 1988 */ swc1   $f8, 0x2C($v0)
.L198C:
/* 198C */ lwc1   $f0, 0x24($v0)
/* 1990 */ lwc1   $f2, 0x2C($v0)
/* 1994 */ mul.s  $f10, $f0, $f0
/* 1998 */ nop
/* 199C */ mul.s  $f16, $f2, $f2
/* 19A0 */ add.s  $f12, $f10, $f16
/* 19A4 */ c.eq.s $f12, $f30
/* 19A8 */ nop
/* 19AC */ bc1t   .L19DC
/* 19B0 */ nop
/* 19B4 */ lw     $t9, GOT_sqrtf($gp)
/* 19B8 */ jalr   $t9
/* 19BC */ nop
/* 19C0 */ lwc1   $f18, 0x24($s0)
/* 19C4 */ lwc1   $f6, 0x2C($s0)
/* 19C8 */ lw     $gp, 0x6C($sp)
/* 19CC */ div.s  $f4, $f18, $f0
/* 19D0 */ div.s  $f8, $f6, $f0
/* 19D4 */ swc1   $f4, 0x24($s0)
/* 19D8 */ swc1   $f8, 0x2C($s0)
.L19DC:
/* 19DC */ lw     $t9, GOT_mathRnd($gp)
/* 19E0 */ or     $a0, $zero, $zero
/* 19E4 */ addiu  $a1, $zero, 0x19
/* 19E8 */ jalr   $t9
/* 19EC */ nop
/* 19F0 */ mtc1   $v0, $f16
/* 19F4 */ lwc1   $f10, 0x24($s0)
/* 19F8 */ lw     $gp, 0x6C($sp)
/* 19FC */ cvt.s.w $f18, $f16
/* 1A00 */ or     $a0, $zero, $zero
/* 1A04 */ addiu  $a1, $zero, 0x19
/* 1A08 */ mul.s  $f4, $f26, $f18
/* 1A0C */ sub.s  $f6, $f20, $f4
/* 1A10 */ mul.s  $f8, $f10, $f6
/* 1A14 */ swc1   $f8, 0x24($s0)
/* 1A18 */ lw     $t9, GOT_mathRnd($gp)
/* 1A1C */ jalr   $t9
/* 1A20 */ nop
/* 1A24 */ mtc1   $v0, $f18
/* 1A28 */ lwc1   $f16, 0x2C($s0)
/* 1A2C */ lw     $gp, 0x6C($sp)
/* 1A30 */ cvt.s.w $f4, $f18
/* 1A34 */ addiu  $a0, $zero, -0x2710
/* 1A38 */ lw     $at, GOT_ro($gp)
/* 1A3C */ addiu  $a1, $zero, 0x2710
/* 1A40 */ mul.s  $f10, $f26, $f4
/* 1A44 */ sub.s  $f6, $f20, $f10
/* 1A48 */ mul.s  $f8, $f16, $f6
/* 1A4C */ swc1   $f8, 0x2C($s0)
/* 1A50 */ lwc1   $f18, %lo(ro_34)($at)
/* 1A54 */ swc1   $f18, 0x28($s0)
/* 1A58 */ lw     $t9, GOT_mathRnd($gp)
/* 1A5C */ swc1   $f22, 0xB0($sp)
/* 1A60 */ swc1   $f22, 0xB4($sp)
/* 1A64 */ swc1   $f22, 0xB8($sp)
/* 1A68 */ swc1   $f20, 0xAC($sp)
/* 1A6C */ sh     $zero, 0xA8($sp)
/* 1A70 */ jalr   $t9
/* 1A74 */ sh     $zero, 0xA6($sp)
/* 1A78 */ lw     $gp, 0x6C($sp)
/* 1A7C */ sh     $v0, 0xA4($sp)
/* 1A80 */ or     $a0, $s4, $zero
/* 1A84 */ lw     $t9, GOT_vec3fRotate($gp)
/* 1A88 */ addiu  $a1, $s0, 0x24
/* 1A8C */ jalr   $t9
/* 1A90 */ nop
/* 1A94 */ lw     $gp, 0x6C($sp)
/* 1A98 */ lwc1   $f14, 0x2C($s0)
/* 1A9C */ lwc1   $f12, 0x24($s0)
/* 1AA0 */ lw     $t9, GOT_arctan2f($gp)
/* 1AA4 */ neg.s  $f14, $f14
/* 1AA8 */ jalr   $t9
/* 1AAC */ nop
/* 1AB0 */ lh     $t4, 0x0($s0)
/* 1AB4 */ andi   $t0, $v0, 0xFFFF
/* 1AB8 */ lw     $gp, 0x6C($sp)
/* 1ABC */ subu   $v1, $t4, $t0
/* 1AC0 */ slt    $at, $v1, $s5
/* 1AC4 */ bnel   $at, $zero, .L1AD4
/* 1AC8 */ slti   $at, $v1, -0x8000
/* 1ACC */ addu   $v1, $v1, $s6
/* 1AD0 */ slti   $at, $v1, -0x8000
.L1AD4:
/* 1AD4 */ beqz   $at, .L1AE0
/* 1AD8 */ nop
/* 1ADC */ addu   $v1, $v1, $s7
.L1AE0:
/* 1AE0 */ b      .L1FCC
/* 1AE4 */ sh     $v1, 0x0($s0)
.L1AE8:
/* 1AE8 */ lw     $t9, GOT_objNewPlacement($gp)
/* 1AEC */ addiu  $a0, $zero, 0x24
/* 1AF0 */ addiu  $a1, $zero, 0x3D6
/* 1AF4 */ jalr   $t9
/* 1AF8 */ nop
/* 1AFC */ lw     $gp, 0x6C($sp)
/* 1B00 */ or     $s0, $v0, $zero
/* 1B04 */ addiu  $a0, $zero, -0x7F
/* 1B08 */ lw     $t9, GOT_mathRnd($gp)
/* 1B0C */ addiu  $a1, $zero, 0x7E
/* 1B10 */ jalr   $t9
/* 1B14 */ nop
/* 1B18 */ lw     $gp, 0x6C($sp)
/* 1B1C */ sb     $v0, 0x18($s0)
/* 1B20 */ lwc1   $f4, 0xC($s1)
/* 1B24 */ addiu  $t9, $zero, 0x320
/* 1B28 */ or     $a0, $s0, $zero
/* 1B2C */ swc1   $f4, 0x8($s0)
/* 1B30 */ lwc1   $f10, 0x10($s1)
/* 1B34 */ addiu  $a1, $zero, 0x5
/* 1B38 */ addiu  $a3, $zero, -0x1
/* 1B3C */ swc1   $f10, 0xC($s0)
/* 1B40 */ lwc1   $f16, 0x14($s1)
/* 1B44 */ sh     $t9, 0x1A($s0)
/* 1B48 */ swc1   $f16, 0x10($s0)
/* 1B4C */ lw     $t9, GOT_objSetupObject($gp)
/* 1B50 */ lw     $t2, 0x30($s1)
/* 1B54 */ lb     $a2, 0xAC($s1)
/* 1B58 */ jalr   $t9
/* 1B5C */ sw     $t2, 0x10($sp)
/* 1B60 */ lw     $gp, 0x6C($sp)
/* 1B64 */ beqz   $fp, .L1B94
/* 1B68 */ or     $s0, $v0, $zero
/* 1B6C */ lwc1   $f6, 0x0($s2)
/* 1B70 */ mul.s  $f8, $f6, $f24
/* 1B74 */ swc1   $f8, 0x24($v0)
/* 1B78 */ lwc1   $f18, 0x4($s2)
/* 1B7C */ mul.s  $f4, $f18, $f28
/* 1B80 */ swc1   $f4, 0x28($v0)
/* 1B84 */ lwc1   $f10, 0x8($s2)
/* 1B88 */ mul.s  $f16, $f10, $f24
/* 1B8C */ b      .L1BB4
/* 1B90 */ swc1   $f16, 0x2C($v0)
.L1B94:
/* 1B94 */ lwc1   $f6, 0xC($s1)
/* 1B98 */ lwc1   $f8, 0xC($s3)
/* 1B9C */ sub.s  $f18, $f6, $f8
/* 1BA0 */ swc1   $f18, 0x24($v0)
/* 1BA4 */ lwc1   $f10, 0x14($s3)
/* 1BA8 */ lwc1   $f4, 0x14($s1)
/* 1BAC */ sub.s  $f16, $f4, $f10
/* 1BB0 */ swc1   $f16, 0x2C($v0)
.L1BB4:
/* 1BB4 */ lwc1   $f0, 0x24($v0)
/* 1BB8 */ lwc1   $f2, 0x2C($v0)
/* 1BBC */ mul.s  $f6, $f0, $f0
/* 1BC0 */ nop
/* 1BC4 */ mul.s  $f8, $f2, $f2
/* 1BC8 */ add.s  $f12, $f6, $f8
/* 1BCC */ c.eq.s $f12, $f30
/* 1BD0 */ nop
/* 1BD4 */ bc1t   .L1C04
/* 1BD8 */ nop
/* 1BDC */ lw     $t9, GOT_sqrtf($gp)
/* 1BE0 */ jalr   $t9
/* 1BE4 */ nop
/* 1BE8 */ lwc1   $f18, 0x24($s0)
/* 1BEC */ lwc1   $f10, 0x2C($s0)
/* 1BF0 */ lw     $gp, 0x6C($sp)
/* 1BF4 */ div.s  $f4, $f18, $f0
/* 1BF8 */ div.s  $f16, $f10, $f0
/* 1BFC */ swc1   $f4, 0x24($s0)
/* 1C00 */ swc1   $f16, 0x2C($s0)
.L1C04:
/* 1C04 */ lw     $t9, GOT_mathRnd($gp)
/* 1C08 */ or     $a0, $zero, $zero
/* 1C0C */ addiu  $a1, $zero, 0x19
/* 1C10 */ jalr   $t9
/* 1C14 */ nop
/* 1C18 */ mtc1   $v0, $f8
/* 1C1C */ lwc1   $f6, 0x24($s0)
/* 1C20 */ lw     $gp, 0x6C($sp)
/* 1C24 */ cvt.s.w $f18, $f8
/* 1C28 */ or     $a0, $zero, $zero
/* 1C2C */ addiu  $a1, $zero, 0x19
/* 1C30 */ mul.s  $f4, $f26, $f18
/* 1C34 */ sub.s  $f10, $f20, $f4
/* 1C38 */ mul.s  $f16, $f6, $f10
/* 1C3C */ swc1   $f16, 0x24($s0)
/* 1C40 */ lw     $t9, GOT_mathRnd($gp)
/* 1C44 */ jalr   $t9
/* 1C48 */ nop
/* 1C4C */ mtc1   $v0, $f18
/* 1C50 */ lwc1   $f8, 0x2C($s0)
/* 1C54 */ lw     $gp, 0x6C($sp)
/* 1C58 */ cvt.s.w $f4, $f18
/* 1C5C */ addiu  $a0, $zero, -0x2710
/* 1C60 */ lw     $at, GOT_ro($gp)
/* 1C64 */ addiu  $a1, $zero, 0x2710
/* 1C68 */ mul.s  $f6, $f26, $f4
/* 1C6C */ sub.s  $f10, $f20, $f6
/* 1C70 */ mul.s  $f16, $f8, $f10
/* 1C74 */ swc1   $f16, 0x2C($s0)
/* 1C78 */ lwc1   $f18, %lo(ro_38)($at)
/* 1C7C */ swc1   $f18, 0x28($s0)
/* 1C80 */ lw     $t9, GOT_mathRnd($gp)
/* 1C84 */ swc1   $f22, 0xB0($sp)
/* 1C88 */ swc1   $f22, 0xB4($sp)
/* 1C8C */ swc1   $f22, 0xB8($sp)
/* 1C90 */ swc1   $f20, 0xAC($sp)
/* 1C94 */ sh     $zero, 0xA8($sp)
/* 1C98 */ jalr   $t9
/* 1C9C */ sh     $zero, 0xA6($sp)
/* 1CA0 */ lw     $gp, 0x6C($sp)
/* 1CA4 */ sh     $v0, 0xA4($sp)
/* 1CA8 */ or     $a0, $s4, $zero
/* 1CAC */ lw     $t9, GOT_vec3fRotate($gp)
/* 1CB0 */ addiu  $a1, $s0, 0x24
/* 1CB4 */ jalr   $t9
/* 1CB8 */ nop
/* 1CBC */ lw     $gp, 0x6C($sp)
/* 1CC0 */ lwc1   $f14, 0x2C($s0)
/* 1CC4 */ lwc1   $f12, 0x24($s0)
/* 1CC8 */ lw     $t9, GOT_arctan2f($gp)
/* 1CCC */ neg.s  $f14, $f14
/* 1CD0 */ jalr   $t9
/* 1CD4 */ nop
/* 1CD8 */ lh     $t1, 0x0($s0)
/* 1CDC */ andi   $t6, $v0, 0xFFFF
/* 1CE0 */ lw     $gp, 0x6C($sp)
/* 1CE4 */ subu   $v1, $t1, $t6
/* 1CE8 */ slt    $at, $v1, $s5
/* 1CEC */ bnel   $at, $zero, .L1CFC
/* 1CF0 */ slti   $at, $v1, -0x8000
/* 1CF4 */ addu   $v1, $v1, $s6
/* 1CF8 */ slti   $at, $v1, -0x8000
.L1CFC:
/* 1CFC */ beqz   $at, .L1D08
/* 1D00 */ nop
/* 1D04 */ addu   $v1, $v1, $s7
.L1D08:
/* 1D08 */ b      .L1FCC
/* 1D0C */ sh     $v1, 0x0($s0)
.L1D10:
/* 1D10 */ lw     $t7, 0xD0($sp)
/* 1D14 */ addiu  $at, $zero, 0x5
/* 1D18 */ lbu    $t8, 0x25($t7)
/* 1D1C */ bne    $t8, $at, .L1D44
/* 1D20 */ nop
/* 1D24 */ lw     $t9, GOT_objNewPlacement($gp)
/* 1D28 */ addiu  $a0, $zero, 0x30
/* 1D2C */ addiu  $a1, $zero, 0xB
/* 1D30 */ jalr   $t9
/* 1D34 */ nop
/* 1D38 */ lw     $gp, 0x6C($sp)
/* 1D3C */ b      .L1D60
/* 1D40 */ or     $s0, $v0, $zero
.L1D44:
/* 1D44 */ lw     $t9, GOT_objNewPlacement($gp)
/* 1D48 */ addiu  $a0, $zero, 0x30
/* 1D4C */ addiu  $a1, $zero, 0x3CD
/* 1D50 */ jalr   $t9
/* 1D54 */ nop
/* 1D58 */ lw     $gp, 0x6C($sp)
/* 1D5C */ or     $s0, $v0, $zero
.L1D60:
/* 1D60 */ addiu  $v1, $zero, -0x1
/* 1D64 */ addiu  $t4, $zero, 0x14
/* 1D68 */ sb     $t4, 0x1A($v0)
/* 1D6C */ sh     $v1, 0x2C($v0)
/* 1D70 */ sh     $v1, 0x1C($v0)
/* 1D74 */ lw     $t0, 0xD0($sp)
/* 1D78 */ lb     $t9, 0x23($t0)
/* 1D7C */ beql   $t9, $zero, .L1DF8
/* 1D80 */ lwc1   $f18, 0xC($s1)
/* 1D84 */ lw     $t9, GOT_mathRnd($gp)
/* 1D88 */ addiu  $a0, $zero, -0xF
/* 1D8C */ addiu  $a1, $zero, 0xF
/* 1D90 */ jalr   $t9
/* 1D94 */ nop
/* 1D98 */ mtc1   $v0, $f4
/* 1D9C */ lwc1   $f8, 0xC($s1)
/* 1DA0 */ lw     $gp, 0x6C($sp)
/* 1DA4 */ cvt.s.w $f6, $f4
/* 1DA8 */ lui    $at, 0x4170
/* 1DAC */ mtc1   $at, $f18
/* 1DB0 */ addiu  $a0, $zero, -0xF
/* 1DB4 */ addiu  $a1, $zero, 0xF
/* 1DB8 */ add.s  $f10, $f6, $f8
/* 1DBC */ swc1   $f10, 0x8($s0)
/* 1DC0 */ lwc1   $f16, 0x10($s1)
/* 1DC4 */ add.s  $f4, $f16, $f18
/* 1DC8 */ swc1   $f4, 0xC($s0)
/* 1DCC */ lw     $t9, GOT_mathRnd($gp)
/* 1DD0 */ jalr   $t9
/* 1DD4 */ nop
/* 1DD8 */ mtc1   $v0, $f6
/* 1DDC */ lwc1   $f10, 0x14($s1)
/* 1DE0 */ lw     $gp, 0x6C($sp)
/* 1DE4 */ cvt.s.w $f8, $f6
/* 1DE8 */ add.s  $f16, $f8, $f10
/* 1DEC */ b      .L1E18
/* 1DF0 */ swc1   $f16, 0x10($s0)
/* 1DF4 */ lwc1   $f18, 0xC($s1)
.L1DF8:
/* 1DF8 */ lui    $at, 0x40A0
/* 1DFC */ mtc1   $at, $f6
/* 1E00 */ swc1   $f18, 0x8($v0)
/* 1E04 */ lwc1   $f4, 0x10($s1)
/* 1E08 */ add.s  $f8, $f4, $f6
/* 1E0C */ swc1   $f8, 0xC($v0)
/* 1E10 */ lwc1   $f10, 0x14($s1)
/* 1E14 */ swc1   $f10, 0x10($v0)
.L1E18:
/* 1E18 */ addiu  $t2, $zero, -0x1
/* 1E1C */ sh     $t2, 0x24($s0)
/* 1E20 */ lw     $t9, GOT_objSetupObject($gp)
/* 1E24 */ lw     $t3, 0x30($s1)
/* 1E28 */ lb     $a2, 0xAC($s1)
/* 1E2C */ or     $a0, $s0, $zero
/* 1E30 */ addiu  $a1, $zero, 0x5
/* 1E34 */ addiu  $a3, $zero, -0x1
/* 1E38 */ jalr   $t9
/* 1E3C */ sw     $t3, 0x10($sp)
/* 1E40 */ lw     $gp, 0x6C($sp)
/* 1E44 */ beqz   $fp, .L1E70
/* 1E48 */ or     $s0, $v0, $zero
/* 1E4C */ lwc1   $f16, 0x0($s2)
/* 1E50 */ mul.s  $f18, $f16, $f24
/* 1E54 */ swc1   $f18, 0x24($v0)
/* 1E58 */ lwc1   $f4, 0x4($s2)
/* 1E5C */ mul.s  $f6, $f4, $f28
/* 1E60 */ swc1   $f6, 0x28($v0)
/* 1E64 */ lwc1   $f8, 0x8($s2)
/* 1E68 */ mul.s  $f10, $f8, $f24
/* 1E6C */ swc1   $f10, 0x2C($v0)
.L1E70:
/* 1E70 */ lwc1   $f0, 0x24($v0)
/* 1E74 */ lwc1   $f2, 0x2C($v0)
/* 1E78 */ mul.s  $f16, $f0, $f0
/* 1E7C */ nop
/* 1E80 */ mul.s  $f18, $f2, $f2
/* 1E84 */ add.s  $f12, $f16, $f18
/* 1E88 */ c.eq.s $f12, $f30
/* 1E8C */ nop
/* 1E90 */ bc1t   .L1EC4
/* 1E94 */ nop
/* 1E98 */ lw     $t9, GOT_sqrtf($gp)
/* 1E9C */ jalr   $t9
/* 1EA0 */ nop
/* 1EA4 */ add.s  $f2, $f0, $f0
/* 1EA8 */ lwc1   $f4, 0x24($s0)
/* 1EAC */ lwc1   $f8, 0x2C($s0)
/* 1EB0 */ lw     $gp, 0x6C($sp)
/* 1EB4 */ div.s  $f6, $f4, $f2
/* 1EB8 */ div.s  $f10, $f8, $f2
/* 1EBC */ swc1   $f6, 0x24($s0)
/* 1EC0 */ swc1   $f10, 0x2C($s0)
.L1EC4:
/* 1EC4 */ lw     $t9, GOT_mathRnd($gp)
/* 1EC8 */ or     $a0, $zero, $zero
/* 1ECC */ addiu  $a1, $zero, 0x19
/* 1ED0 */ jalr   $t9
/* 1ED4 */ nop
/* 1ED8 */ mtc1   $v0, $f18
/* 1EDC */ lwc1   $f16, 0x24($s0)
/* 1EE0 */ lw     $gp, 0x6C($sp)
/* 1EE4 */ cvt.s.w $f4, $f18
/* 1EE8 */ or     $a0, $zero, $zero
/* 1EEC */ addiu  $a1, $zero, 0x19
/* 1EF0 */ mul.s  $f6, $f26, $f4
/* 1EF4 */ sub.s  $f8, $f20, $f6
/* 1EF8 */ mul.s  $f10, $f16, $f8
/* 1EFC */ swc1   $f10, 0x24($s0)
/* 1F00 */ lw     $t9, GOT_mathRnd($gp)
/* 1F04 */ jalr   $t9
/* 1F08 */ nop
/* 1F0C */ mtc1   $v0, $f4
/* 1F10 */ lwc1   $f18, 0x2C($s0)
/* 1F14 */ lw     $gp, 0x6C($sp)
/* 1F18 */ cvt.s.w $f6, $f4
/* 1F1C */ addiu  $a0, $zero, -0x2710
/* 1F20 */ lw     $at, GOT_ro($gp)
/* 1F24 */ addiu  $a1, $zero, 0x2710
/* 1F28 */ mul.s  $f16, $f26, $f6
/* 1F2C */ sub.s  $f8, $f20, $f16
/* 1F30 */ mul.s  $f10, $f18, $f8
/* 1F34 */ swc1   $f10, 0x2C($s0)
/* 1F38 */ lwc1   $f4, %lo(ro_3C)($at)
/* 1F3C */ swc1   $f4, 0x28($s0)
/* 1F40 */ lw     $t9, GOT_mathRnd($gp)
/* 1F44 */ swc1   $f22, 0xB0($sp)
/* 1F48 */ swc1   $f22, 0xB4($sp)
/* 1F4C */ swc1   $f22, 0xB8($sp)
/* 1F50 */ swc1   $f20, 0xAC($sp)
/* 1F54 */ sh     $zero, 0xA8($sp)
/* 1F58 */ jalr   $t9
/* 1F5C */ sh     $zero, 0xA6($sp)
/* 1F60 */ lw     $gp, 0x6C($sp)
/* 1F64 */ sh     $v0, 0xA4($sp)
/* 1F68 */ or     $a0, $s4, $zero
/* 1F6C */ lw     $t9, GOT_vec3fRotate($gp)
/* 1F70 */ addiu  $a1, $s0, 0x24
/* 1F74 */ jalr   $t9
/* 1F78 */ nop
/* 1F7C */ lw     $gp, 0x6C($sp)
/* 1F80 */ lwc1   $f14, 0x2C($s0)
/* 1F84 */ lwc1   $f12, 0x24($s0)
/* 1F88 */ lw     $t9, GOT_arctan2f($gp)
/* 1F8C */ neg.s  $f14, $f14
/* 1F90 */ jalr   $t9
/* 1F94 */ nop
/* 1F98 */ lh     $t5, 0x0($s0)
/* 1F9C */ andi   $t7, $v0, 0xFFFF
/* 1FA0 */ lw     $gp, 0x6C($sp)
/* 1FA4 */ subu   $v1, $t5, $t7
/* 1FA8 */ slt    $at, $v1, $s5
/* 1FAC */ bnel   $at, $zero, .L1FBC
/* 1FB0 */ slti   $at, $v1, -0x8000
/* 1FB4 */ addu   $v1, $v1, $s6
/* 1FB8 */ slti   $at, $v1, -0x8000
.L1FBC:
/* 1FBC */ beql   $at, $zero, .L1FCC
/* 1FC0 */ sh     $v1, 0x0($s0)
/* 1FC4 */ addu   $v1, $v1, $s7
/* 1FC8 */ sh     $v1, 0x0($s0)
.L1FCC:
/* 1FCC */ lw     $t8, 0xA0($sp)
/* 1FD0 */ bnel   $t8, $zero, .L1388
/* 1FD4 */ lw     $t6, 0xA0($sp)
.L1FD8:
/* 1FD8 */ addiu  $v0, $zero, 0x1
.L1FDC:
/* 1FDC */ lw     $ra, 0x74($sp)
/* 1FE0 */ ldc1   $f20, 0x18($sp)
/* 1FE4 */ ldc1   $f22, 0x20($sp)
/* 1FE8 */ ldc1   $f24, 0x28($sp)
/* 1FEC */ ldc1   $f26, 0x30($sp)
/* 1FF0 */ ldc1   $f28, 0x38($sp)
/* 1FF4 */ ldc1   $f30, 0x40($sp)
/* 1FF8 */ lw     $s0, 0x4C($sp)
/* 1FFC */ lw     $s1, 0x50($sp)
/* 2000 */ lw     $s2, 0x54($sp)
/* 2004 */ lw     $s3, 0x58($sp)
/* 2008 */ lw     $s4, 0x5C($sp)
/* 200C */ lw     $s5, 0x60($sp)
/* 2010 */ lw     $s6, 0x64($sp)
/* 2014 */ lw     $s7, 0x68($sp)
/* 2018 */ lw     $fp, 0x70($sp)
/* 201C */ jr     $ra
/* 2020 */ addiu  $sp, $sp, 0xC8

# on a hit: pieces, sound, drops the contents, away for 50 ticks
glabel SmallBasket_checkBroken
/* 2024 */ lui    $gp, 0x0
/* 2028 */ ori    $gp, $gp, 0x0
/* 202C */ nop
/* 2030 */ addiu  $sp, $sp, -0x38
/* 2034 */ sw     $s1, 0x2C($sp)
/* 2038 */ sw     $s0, 0x28($sp)
/* 203C */ or     $s0, $a0, $zero
/* 2040 */ or     $s1, $a2, $zero
/* 2044 */ sw     $ra, 0x34($sp)
/* 2048 */ sw     $gp, 0x30($sp)
/* 204C */ sw     $a1, 0x3C($sp)
/* 2050 */ lw     $t9, GOT_objGetHit($gp)
/* 2054 */ or     $a0, $s0, $zero
/* 2058 */ or     $a1, $zero, $zero
/* 205C */ or     $a2, $zero, $zero
/* 2060 */ jalr   $t9
/* 2064 */ or     $a3, $zero, $zero
/* 2068 */ beqz   $v0, .L2160
/* 206C */ lw     $gp, 0x30($sp)
/* 2070 */ lw     $a0, 0x8($s1)
/* 2074 */ beqz   $a0, .L209C
/* 2078 */ nop
/* 207C */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 2080 */ lw     $t6, 0x0($t6)
/* 2084 */ lw     $t7, 0x0($t6)
/* 2088 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 208C */ jalr   $t9
/* 2090 */ nop
/* 2094 */ lw     $gp, 0x30($sp)
/* 2098 */ sw     $zero, 0x8($s1)
.L209C:
/* 209C */ lw     $t0, GOT_data($gp)
/* 20A0 */ addiu  $t8, $zero, -0x1
/* 20A4 */ sw     $t8, 0x10($sp)
/* 20A8 */ lw     $t0, %lo(data_0)($t0)
/* 20AC */ sw     $zero, 0x14($sp)
/* 20B0 */ or     $a0, $s0, $zero
/* 20B4 */ lw     $t1, 0x0($t0)
/* 20B8 */ addiu  $a1, $zero, 0x1
/* 20BC */ or     $a2, $zero, $zero
/* 20C0 */ lw     $t9, 0x4($t1)
/* 20C4 */ addiu  $a3, $zero, 0x2
/* 20C8 */ jalr   $t9
/* 20CC */ nop
/* 20D0 */ lw     $gp, 0x30($sp)
/* 20D4 */ lhu    $a1, 0x16($s1)
/* 20D8 */ sw     $zero, 0x18($sp)
/* 20DC */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 20E0 */ sw     $zero, 0x14($sp)
/* 20E4 */ sw     $zero, 0x10($sp)
/* 20E8 */ lw     $t2, 0x0($t2)
/* 20EC */ or     $a0, $s0, $zero
/* 20F0 */ addiu  $a2, $zero, 0x7F
/* 20F4 */ lw     $t3, 0x0($t2)
/* 20F8 */ or     $a3, $zero, $zero
/* 20FC */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 2100 */ jalr   $t9
/* 2104 */ nop
/* 2108 */ lw     $gp, 0x30($sp)
/* 210C */ addiu  $t4, $zero, 0x32
/* 2110 */ sh     $t4, 0x10($s1)
/* 2114 */ lw     $t9, GOT_text($gp)
/* 2118 */ sb     $zero, 0x23($s1)
/* 211C */ lw     $a1, 0x3C($sp)
/* 2120 */ addiu  $t9, $t9, %lo(SmallBasket_dropContents)
/* 2124 */ or     $a0, $s0, $zero
/* 2128 */ jalr   $t9
/* 212C */ or     $a2, $s1, $zero
/* 2130 */ lw     $gp, 0x30($sp)
/* 2134 */ mtc1   $zero, $f0
/* 2138 */ lbu    $t5, 0xAF($s0)
/* 213C */ or     $a0, $s0, $zero
/* 2140 */ swc1   $f0, 0x24($s0)
/* 2144 */ ori    $t6, $t5, 0x8
/* 2148 */ sb     $t6, 0xAF($s0)
/* 214C */ swc1   $f0, 0x2C($s0)
/* 2150 */ lw     $t9, GOT_objClearAttack($gp)
/* 2154 */ jalr   $t9
/* 2158 */ nop
/* 215C */ lw     $gp, 0x30($sp)
.L2160:
/* 2160 */ lw     $ra, 0x34($sp)
/* 2164 */ lw     $s0, 0x28($sp)
/* 2168 */ lw     $s1, 0x2C($sp)
/* 216C */ jr     $ra
/* 2170 */ addiu  $sp, $sp, 0x38
/* 2174 */ nop
/* 2178 */ nop
/* 217C */ nop

dll_rodata
ro_0:
    .word 0x400CCCCD  # 2.2f
ro_4:
    .word 0xC00CCCCD  # -2.2f
ro_8:
    .word 0xBDF5C28F  # -0.12f
ro_C:
    .word 0x3C23D70A  # 0.01f
jtbl_10:
    .gpword .L13B8
    .gpword .L148C
    .gpword .L1694
    .gpword .L18C0
    .gpword .L1AE8
    .gpword .L1D10
    .gpword .L1D10
ro_2C:
    .word 0x400CCCCD  # 2.2f
ro_30:
    .word 0x400CCCCD  # 2.2f
ro_34:
    .word 0x400CCCCD  # 2.2f
ro_38:
    .word 0x400CCCCD  # 2.2f
ro_3C:
    .word 0x400CCCCD  # 2.2f

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x10
