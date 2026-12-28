# DLL 573 (id 0x816C): SB_Cloudrunner (objects: SB_Cloudrunner)
# text 0x15B0, rodata 0x40, data 0x10, bss 0x0
.include "dll.inc"

dll_header 12, 1, 1
dll_ctor   SB_Cloudrunner_ctor
dll_dtor   SB_Cloudrunner_dtor
dll_export SB_Cloudrunner_setup  # 0
dll_export SB_Cloudrunner_control  # 1
dll_export SB_Cloudrunner_update  # 2
dll_export SB_Cloudrunner_print  # 3
dll_export SB_Cloudrunner_free  # 4
dll_export SB_Cloudrunner_getModelFlags  # 5
dll_export SB_Cloudrunner_getStateSize  # 6
dll_export SB_Cloudrunner_getFlightPosition  # 7
dll_export SB_Cloudrunner_getBallEffect  # 8
dll_export SB_Cloudrunner_getField56  # 9
dll_export SB_Cloudrunner_getSpeed  # 10
dll_export SB_Cloudrunner_callShipExport8  # 11
dll_header_end

dll_got
got_import objSetOrder, 0x10
got_import objSetAnim, 0x14
got_import texLoad, 0x18
got_import dllLoad, 0x1C
got_import objGetPlayer, 0x20
got_import objFreeObject, 0x24
got_import objGetGroup, 0x28
got_import joyClampStickX, 0x2C
got_import joyClampStickY, 0x30
got_import objGetHit, 0x34
got_import mathRnd, 0x38
got_import gDLL_amsfx, 0x3C
got_import D_80092A70, 0x40
got_import D_80092A74, 0x44
got_import gDLL_partfx, 0x48
got_import D_8008C950, 0x4C
got_import D_8008C958, 0x50
got_import objAdvanceAnim, 0x54
got_import joyGetPressed, 0x58
got_import gDLL_dll23, 0x5C
got_import menuRequest, 0x60
got_import menuSetCanContinue, 0x64
got_import vec3fRotate, 0x68
got_import objNewPlacement, 0x6C
got_import objSetupObject, 0x70
got_import gDLL_minic, 0x74
got_import mathCosF, 0x78
got_import mathSinF, 0x7C
got_import gDLL_camcontrol, 0x80
got_import gDLL_animseq, 0x84
got_import objDrawModel, 0x88
got_import gDLL_expgfx, 0x8C
got_import texFreeTexture, 0x90
got_import dllFree, 0x94
got_import objSetCarrier, 0x98
dll_gp_relocs
    .word SB_Cloudrunner_setup
    .word SB_Cloudrunner_control
    .word SB_Cloudrunner_update
    .word SB_Cloudrunner_print
    .word SB_Cloudrunner_free
    .word SB_Cloudrunner_seatRider
    .word SB_Cloudrunner_seqCallback
    .word SB_Cloudrunner_callShipExport8
dll_data_relocs
dll_got_end

dll_text

glabel SB_Cloudrunner_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SB_Cloudrunner_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SB_Cloudrunner_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $s0, 0x14($sp)
/* 0034 */ sw     $a1, 0x24($sp)
/* 0038 */ sw     $a2, 0x28($sp)
/* 003C */ lw     $t9, GOT_objSetOrder($gp)
/* 0040 */ lw     $s0, 0xB8($a0)
/* 0044 */ sw     $a0, 0x20($sp)
/* 0048 */ jalr   $t9
/* 004C */ addiu  $a1, $zero, 0x5A
/* 0050 */ lw     $gp, 0x18($sp)
/* 0054 */ lw     $a0, 0x20($sp)
/* 0058 */ addiu  $t7, $zero, 0x64
/* 005C */ lw     $t6, GOT_text($gp)
/* 0060 */ lwc1   $f4, 0xC($a0)
/* 0064 */ lw     $at, GOT_ro($gp)
/* 0068 */ addiu  $t6, $t6, %lo(SB_Cloudrunner_seqCallback)
/* 006C */ sw     $t6, 0xBC($a0)
/* 0070 */ swc1   $f4, 0x38($s0)
/* 0074 */ lwc1   $f6, 0x10($a0)
/* 0078 */ addiu  $t8, $zero, 0x4000
/* 007C */ addiu  $a1, $zero, 0x5
/* 0080 */ swc1   $f6, 0x3C($s0)
/* 0084 */ lwc1   $f8, 0x14($a0)
/* 0088 */ sb     $t7, 0x50($s0)
/* 008C */ addiu  $a2, $zero, 0x0
/* 0090 */ swc1   $f8, 0x40($s0)
/* 0094 */ sh     $t8, 0x0($a0)
/* 0098 */ lwc1   $f10, %lo(ro_0)($at)
/* 009C */ or     $a3, $zero, $zero
/* 00A0 */ swc1   $f10, 0x8($a0)
/* 00A4 */ lw     $t9, GOT_objSetAnim($gp)
/* 00A8 */ jalr   $t9
/* 00AC */ nop
/* 00B0 */ lw     $gp, 0x18($sp)
/* 00B4 */ addiu  $a0, $zero, 0x156
/* 00B8 */ lw     $t9, GOT_texLoad($gp)
/* 00BC */ jalr   $t9
/* 00C0 */ nop
/* 00C4 */ lw     $gp, 0x18($sp)
/* 00C8 */ addiu  $a0, $zero, 0x47
/* 00CC */ lw     $t9, GOT_texLoad($gp)
/* 00D0 */ lw     $at, GOT_data($gp)
/* 00D4 */ jalr   $t9
/* 00D8 */ sw     $v0, %lo(data_0)($at)
/* 00DC */ lw     $gp, 0x18($sp)
/* 00E0 */ addiu  $t9, $zero, 0x7FFF
/* 00E4 */ addiu  $a0, $zero, 0x1021
/* 00E8 */ lw     $at, GOT_data($gp)
/* 00EC */ addiu  $a1, $zero, 0x1
/* 00F0 */ sw     $v0, %lo(data_4)($at)
/* 00F4 */ sh     $t9, 0x56($s0)
/* 00F8 */ lw     $t9, GOT_dllLoad($gp)
/* 00FC */ jalr   $t9
/* 0100 */ nop
/* 0104 */ lw     $gp, 0x18($sp)
/* 0108 */ sw     $v0, 0x8($s0)
/* 010C */ lw     $ra, 0x1C($sp)
/* 0110 */ lw     $s0, 0x14($sp)
/* 0114 */ addiu  $sp, $sp, 0x20
/* 0118 */ jr     $ra
/* 011C */ nop

# export 1
glabel SB_Cloudrunner_control
/* 0120 */ lui    $gp, 0x0
/* 0124 */ ori    $gp, $gp, 0x0
/* 0128 */ nop
/* 012C */ addiu  $sp, $sp, -0xE8
/* 0130 */ sw     $s0, 0x28($sp)
/* 0134 */ or     $s0, $a0, $zero
/* 0138 */ sw     $ra, 0x34($sp)
/* 013C */ sw     $gp, 0x30($sp)
/* 0140 */ sw     $s1, 0x2C($sp)
/* 0144 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0148 */ lw     $s1, 0xB8($s0)
/* 014C */ jalr   $t9
/* 0150 */ nop
/* 0154 */ lb     $t7, 0xAD($s0)
/* 0158 */ lw     $t6, 0x7C($s0)
/* 015C */ lw     $gp, 0x30($sp)
/* 0160 */ sll    $t8, $t7, 2
/* 0164 */ addu   $t9, $t6, $t8
/* 0168 */ lw     $t2, 0x0($t9)
/* 016C */ or     $a0, $v0, $zero
/* 0170 */ sw     $t2, 0x4C($sp)
/* 0174 */ lb     $t3, 0x5A($s1)
/* 0178 */ beql   $t3, $zero, .L19C
/* 017C */ lw     $v0, 0x0($s1)
/* 0180 */ lw     $t9, GOT_objFreeObject($gp)
/* 0184 */ or     $a0, $s0, $zero
/* 0188 */ jalr   $t9
/* 018C */ nop
/* 0190 */ b      .LF00
/* 0194 */ lw     $gp, 0x30($sp)
/* 0198 */ lw     $v0, 0x0($s1)
.L19C:
/* 019C */ bnez   $v0, .L1D8
/* 01A0 */ nop
/* 01A4 */ lb     $t4, 0x54($s1)
/* 01A8 */ bnez   $t4, .L1D8
/* 01AC */ nop
/* 01B0 */ sw     $a0, 0x0($s1)
/* 01B4 */ lw     $t5, 0x68($a0)
/* 01B8 */ addiu  $a1, $zero, 0x3
/* 01BC */ addiu  $a2, $zero, 0x0
/* 01C0 */ lw     $t7, 0x0($t5)
/* 01C4 */ lw     $t9, 0x110($t7)
/* 01C8 */ jalr   $t9
/* 01CC */ nop
/* 01D0 */ lw     $gp, 0x30($sp)
/* 01D4 */ lw     $v0, 0x0($s1)
.L1D8:
/* 01D8 */ beql   $v0, $zero, .LF04
/* 01DC */ lw     $ra, 0x34($sp)
/* 01E0 */ lw     $t6, 0x4($s1)
/* 01E4 */ bnez   $t6, .L248
/* 01E8 */ nop
/* 01EC */ lw     $t9, GOT_objGetGroup($gp)
/* 01F0 */ addiu  $a0, $zero, 0x4
/* 01F4 */ addiu  $a1, $sp, 0xC8
/* 01F8 */ jalr   $t9
/* 01FC */ nop
/* 0200 */ lw     $t8, 0xC8($sp)
/* 0204 */ lw     $gp, 0x30($sp)
/* 0208 */ or     $v1, $zero, $zero
/* 020C */ blez   $t8, .L248
/* 0210 */ addiu  $a1, $zero, 0x8E
/* 0214 */ sll    $t2, $v1, 2
.L218:
/* 0218 */ addu   $t3, $v0, $t2
/* 021C */ lw     $a0, 0x0($t3)
/* 0220 */ lh     $t4, 0x46($a0)
/* 0224 */ bnel   $a1, $t4, .L238
/* 0228 */ lw     $t5, 0xC8($sp)
/* 022C */ sw     $a0, 0x4($s1)
/* 0230 */ lw     $v1, 0xC8($sp)
/* 0234 */ lw     $t5, 0xC8($sp)
.L238:
/* 0238 */ addiu  $v1, $v1, 0x1
/* 023C */ slt    $at, $v1, $t5
/* 0240 */ bnel   $at, $zero, .L218
/* 0244 */ sll    $t2, $v1, 2
.L248:
/* 0248 */ lw     $t9, GOT_joyClampStickX($gp)
/* 024C */ or     $a0, $zero, $zero
/* 0250 */ jalr   $t9
/* 0254 */ nop
/* 0258 */ lw     $gp, 0x30($sp)
/* 025C */ sw     $v0, 0xBC($sp)
/* 0260 */ or     $a0, $zero, $zero
/* 0264 */ lw     $t9, GOT_joyClampStickY($gp)
/* 0268 */ jalr   $t9
/* 026C */ nop
/* 0270 */ lw     $gp, 0x30($sp)
/* 0274 */ sw     $v0, 0xB8($sp)
/* 0278 */ or     $a0, $s0, $zero
/* 027C */ lw     $t9, GOT_objGetHit($gp)
/* 0280 */ addiu  $a1, $sp, 0xDC
/* 0284 */ or     $a2, $zero, $zero
/* 0288 */ jalr   $t9
/* 028C */ or     $a3, $zero, $zero
/* 0290 */ beqz   $v0, .L498
/* 0294 */ lw     $gp, 0x30($sp)
/* 0298 */ lb     $t7, 0x51($s1)
/* 029C */ bnel   $t7, $zero, .L49C
/* 02A0 */ sw     $zero, 0xDC($s0)
/* 02A4 */ lw     $t9, GOT_mathRnd($gp)
/* 02A8 */ or     $a0, $zero, $zero
/* 02AC */ addiu  $a1, $zero, 0x2
/* 02B0 */ jalr   $t9
/* 02B4 */ nop
/* 02B8 */ lw     $gp, 0x30($sp)
/* 02BC */ sw     $zero, 0x10($sp)
/* 02C0 */ sw     $zero, 0x14($sp)
/* 02C4 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 02C8 */ sw     $zero, 0x18($sp)
/* 02CC */ addiu  $a1, $v0, 0x253
/* 02D0 */ lw     $t6, 0x0($t6)
/* 02D4 */ andi   $t9, $a1, 0xFFFF
/* 02D8 */ or     $a1, $t9, $zero
/* 02DC */ lw     $t8, 0x0($t6)
/* 02E0 */ or     $a0, $s0, $zero
/* 02E4 */ addiu  $a2, $zero, 0x7F
/* 02E8 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 02EC */ or     $a3, $zero, $zero
/* 02F0 */ jalr   $t9
/* 02F4 */ nop
/* 02F8 */ lw     $gp, 0x30($sp)
/* 02FC */ addiu  $t1, $zero, 0x1F40
/* 0300 */ sh     $t1, 0x2($s0)
/* 0304 */ addiu  $t2, $zero, 0x1
/* 0308 */ sb     $t2, 0x51($s1)
/* 030C */ lw     $t3, 0x4C($sp)
/* 0310 */ lui    $at, 0x3F80
/* 0314 */ beql   $t3, $zero, .L49C
/* 0318 */ sw     $zero, 0xDC($s0)
/* 031C */ mtc1   $at, $f4
/* 0320 */ sh     $zero, 0x80($sp)
/* 0324 */ sh     $zero, 0x82($sp)
/* 0328 */ sh     $zero, 0x84($sp)
/* 032C */ swc1   $f4, 0x88($sp)
/* 0330 */ lw     $t4, 0x54($s0)
/* 0334 */ lw     $t6, 0x24($t3)
/* 0338 */ lw     $at, GOT_D_80092A70($gp)
/* 033C */ lb     $t5, 0x63($t4)
/* 0340 */ lwc1   $f8, 0x0($at)
/* 0344 */ sll    $t7, $t5, 4
/* 0348 */ addu   $v0, $t7, $t6
/* 034C */ lwc1   $f6, 0x4($v0)
/* 0350 */ lw     $at, GOT_D_80092A74($gp)
/* 0354 */ add.s  $f10, $f6, $f8
/* 0358 */ lwc1   $f8, 0x0($at)
/* 035C */ swc1   $f10, 0x8C($sp)
/* 0360 */ lwc1   $f4, 0x8($v0)
/* 0364 */ swc1   $f4, 0x90($sp)
/* 0368 */ lwc1   $f6, 0xC($v0)
/* 036C */ add.s  $f10, $f6, $f8
/* 0370 */ swc1   $f10, 0x94($sp)
/* 0374 */ lw     $t8, 0x54($s0)
/* 0378 */ lw     $v1, 0x6C($t8)
/* 037C */ beql   $v1, $zero, .L49C
/* 0380 */ sw     $zero, 0xDC($s0)
/* 0384 */ lh     $t9, 0x46($v1)
/* 0388 */ addiu  $at, $zero, 0x9A
/* 038C */ bnel   $t9, $at, .L49C
/* 0390 */ sw     $zero, 0xDC($s0)
/* 0394 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 0398 */ addiu  $t2, $zero, -0x1
/* 039C */ sw     $t2, 0x10($sp)
/* 03A0 */ lw     $t4, 0x0($t4)
/* 03A4 */ sw     $zero, 0x14($sp)
/* 03A8 */ lui    $a3, 0x20
/* 03AC */ lw     $t5, 0x0($t4)
/* 03B0 */ ori    $a3, $a3, 0x1
/* 03B4 */ or     $a0, $s0, $zero
/* 03B8 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 03BC */ addiu  $a1, $zero, 0xA8
/* 03C0 */ addiu  $a2, $sp, 0x80
/* 03C4 */ jalr   $t9
/* 03C8 */ nop
/* 03CC */ lw     $gp, 0x30($sp)
/* 03D0 */ addiu  $t3, $zero, -0x1
/* 03D4 */ sw     $t3, 0x10($sp)
/* 03D8 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 03DC */ sw     $zero, 0x14($sp)
/* 03E0 */ lui    $a3, 0x20
/* 03E4 */ lw     $t7, 0x0($t7)
/* 03E8 */ ori    $a3, $a3, 0x1
/* 03EC */ or     $a0, $s0, $zero
/* 03F0 */ lw     $t6, 0x0($t7)
/* 03F4 */ addiu  $a1, $zero, 0xA8
/* 03F8 */ addiu  $a2, $sp, 0x80
/* 03FC */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 0400 */ jalr   $t9
/* 0404 */ nop
/* 0408 */ lw     $gp, 0x30($sp)
/* 040C */ addiu  $t8, $zero, -0x1
/* 0410 */ sw     $t8, 0x10($sp)
/* 0414 */ lw     $t2, GOT_gDLL_partfx($gp)
/* 0418 */ sw     $zero, 0x14($sp)
/* 041C */ lui    $a3, 0x20
/* 0420 */ lw     $t2, 0x0($t2)
/* 0424 */ ori    $a3, $a3, 0x1
/* 0428 */ or     $a0, $s0, $zero
/* 042C */ lw     $t4, 0x0($t2)
/* 0430 */ addiu  $a1, $zero, 0xA8
/* 0434 */ addiu  $a2, $sp, 0x80
/* 0438 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 043C */ jalr   $t9
/* 0440 */ nop
/* 0444 */ lw     $gp, 0x30($sp)
/* 0448 */ addiu  $v1, $zero, 0xA
.L44C:
/* 044C */ lw     $t3, GOT_gDLL_partfx($gp)
/* 0450 */ addiu  $t5, $zero, -0x1
/* 0454 */ sw     $t5, 0x10($sp)
/* 0458 */ lw     $t3, 0x0($t3)
/* 045C */ sw     $zero, 0x14($sp)
/* 0460 */ sw     $v1, 0xCC($sp)
/* 0464 */ lw     $t7, 0x0($t3)
/* 0468 */ lui    $a3, 0x20
/* 046C */ ori    $a3, $a3, 0x1
/* 0470 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 0474 */ or     $a0, $s0, $zero
/* 0478 */ addiu  $a1, $zero, 0xA9
/* 047C */ jalr   $t9
/* 0480 */ addiu  $a2, $sp, 0x80
/* 0484 */ lw     $v1, 0xCC($sp)
/* 0488 */ lw     $gp, 0x30($sp)
/* 048C */ addiu  $v1, $v1, -0x1
/* 0490 */ bnez   $v1, .L44C
/* 0494 */ nop
.L498:
/* 0498 */ sw     $zero, 0xDC($s0)
.L49C:
/* 049C */ sb     $zero, 0xB3($sp)
/* 04A0 */ lb     $v1, 0x51($s1)
/* 04A4 */ lw     $t0, GOT_D_8008C950($gp)
/* 04A8 */ addiu  $t1, $zero, 0x1F40
/* 04AC */ sb     $v1, 0xB2($sp)
/* 04B0 */ lb     $t6, 0x50($s1)
/* 04B4 */ lbu    $t8, 0x0($t0)
/* 04B8 */ subu   $t2, $t6, $t8
/* 04BC */ sb     $t2, 0x50($s1)
/* 04C0 */ lb     $t4, 0x50($s1)
/* 04C4 */ bgezl  $t4, .L4D8
/* 04C8 */ sltiu  $at, $v1, 0x5
/* 04CC */ sb     $zero, 0x50($s1)
/* 04D0 */ lb     $v1, 0x51($s1)
/* 04D4 */ sltiu  $at, $v1, 0x5
.L4D8:
/* 04D8 */ beql   $at, $zero, .LA30
/* 04DC */ addiu  $at, $zero, 0x4
/* 04E0 */ lw     $at, GOT_ro($gp)
/* 04E4 */ sll    $t5, $v1, 2
/* 04E8 */ addu   $at, $at, $t5
/* 04EC */ lw     $t5, %lo(jtbl_4)($at)
/* 04F0 */ addu   $t5, $t5, $gp
/* 04F4 */ jr     $t5
/* 04F8 */ nop
.L4FC:
/* 04FC */ lw     $t7, 0xBC($sp)
/* 0500 */ lh     $t3, 0x18($s1)
/* 0504 */ sll    $t9, $t7, 3
/* 0508 */ subu   $t6, $t3, $t9
/* 050C */ sh     $t6, 0x18($s1)
/* 0510 */ lbu    $t8, 0x0($t0)
/* 0514 */ lh     $v1, 0x18($s1)
/* 0518 */ lh     $t7, 0x1A($s1)
/* 051C */ multu  $v1, $t8
/* 0520 */ mflo   $t2
/* 0524 */ sra    $t4, $t2, 5
/* 0528 */ subu   $t5, $v1, $t4
/* 052C */ sh     $t5, 0x18($s1)
/* 0530 */ lw     $t3, 0xBC($sp)
/* 0534 */ sll    $t9, $t3, 2
/* 0538 */ addu   $t9, $t9, $t3
/* 053C */ sll    $t9, $t9, 2
/* 0540 */ subu   $t6, $t7, $t9
/* 0544 */ sh     $t6, 0x1A($s1)
/* 0548 */ lh     $v0, 0x1A($s1)
/* 054C */ lbu    $t8, 0x0($t0)
/* 0550 */ addiu  $t3, $zero, 0x32C8
/* 0554 */ multu  $v0, $t8
/* 0558 */ mflo   $t2
/* 055C */ sra    $t4, $t2, 6
/* 0560 */ subu   $t5, $v0, $t4
/* 0564 */ sh     $t5, 0x1A($s1)
/* 0568 */ lh     $v0, 0x1A($s1)
/* 056C */ slti   $at, $v0, 0x32C9
/* 0570 */ bnel   $at, $zero, .L584
/* 0574 */ slti   $at, $v0, -0x32C8
/* 0578 */ b      .L590
/* 057C */ sh     $t3, 0x1A($s1)
/* 0580 */ slti   $at, $v0, -0x32C8
.L584:
/* 0584 */ beqz   $at, .L590
/* 0588 */ addiu  $t7, $zero, -0x32C8
/* 058C */ sh     $t7, 0x1A($s1)
.L590:
/* 0590 */ lh     $v0, 0x2($s0)
/* 0594 */ slti   $at, $v0, 0x1F41
/* 0598 */ bnel   $at, $zero, .L5B0
/* 059C */ slti   $at, $v0, -0x1F40
/* 05A0 */ sh     $t1, 0x2($s0)
/* 05A4 */ b      .L5C0
/* 05A8 */ lh     $v0, 0x2($s0)
/* 05AC */ slti   $at, $v0, -0x1F40
.L5B0:
/* 05B0 */ beqz   $at, .L5C0
/* 05B4 */ addiu  $t9, $zero, -0x1F40
/* 05B8 */ sh     $t9, 0x2($s0)
/* 05BC */ lh     $v0, 0x2($s0)
.L5C0:
/* 05C0 */ lw     $at, GOT_ro($gp)
/* 05C4 */ lh     $t6, 0x18($s1)
/* 05C8 */ lwc1   $f2, %lo(ro_18)($at)
/* 05CC */ addiu  $t8, $t6, 0x4000
/* 05D0 */ sh     $t8, 0x0($s0)
/* 05D4 */ lh     $t2, 0x1A($s1)
/* 05D8 */ lw     $at, GOT_ro($gp)
/* 05DC */ sh     $t2, 0x4($s0)
/* 05E0 */ lw     $t4, 0xB8($sp)
/* 05E4 */ sll    $t5, $t4, 4
/* 05E8 */ addu   $t5, $t5, $t4
/* 05EC */ subu   $t3, $v0, $t5
/* 05F0 */ sh     $t3, 0x2($s0)
/* 05F4 */ lh     $v0, 0x2($s0)
/* 05F8 */ lbu    $t7, 0x0($t0)
/* 05FC */ multu  $v0, $t7
/* 0600 */ mflo   $t9
/* 0604 */ sra    $t6, $t9, 6
/* 0608 */ subu   $t8, $v0, $t6
/* 060C */ sh     $t8, 0x2($s0)
/* 0610 */ sb     $zero, 0x7F($sp)
/* 0614 */ lh     $t2, 0x2($s0)
/* 0618 */ lwc1   $f8, %lo(ro_1C)($at)
/* 061C */ lw     $at, GOT_ro($gp)
/* 0620 */ mtc1   $t2, $f4
/* 0624 */ nop
/* 0628 */ cvt.s.w $f6, $f4
/* 062C */ lwc1   $f4, %lo(ro_20)($at)
/* 0630 */ mul.s  $f10, $f6, $f8
/* 0634 */ add.s  $f0, $f10, $f2
/* 0638 */ c.lt.s $f4, $f0
/* 063C */ nop
/* 0640 */ bc1fl  .L680
/* 0644 */ lh     $t5, 0xA0($s0)
/* 0648 */ lh     $t4, 0xA0($s0)
/* 064C */ addiu  $at, $zero, 0x5
/* 0650 */ or     $a0, $s0, $zero
/* 0654 */ beq    $t4, $at, .L6B0
/* 0658 */ addiu  $a1, $zero, 0x5
/* 065C */ lw     $t9, GOT_objSetAnim($gp)
/* 0660 */ addiu  $a2, $zero, 0x0
/* 0664 */ or     $a3, $zero, $zero
/* 0668 */ jalr   $t9
/* 066C */ swc1   $f0, 0x98($sp)
/* 0670 */ lw     $gp, 0x30($sp)
/* 0674 */ b      .L6B0
/* 0678 */ lwc1   $f0, 0x98($sp)
/* 067C */ lh     $t5, 0xA0($s0)
.L680:
/* 0680 */ addiu  $at, $zero, 0x100
/* 0684 */ mov.s  $f0, $f2
/* 0688 */ beq    $t5, $at, .L6B0
/* 068C */ or     $a0, $s0, $zero
/* 0690 */ lw     $t9, GOT_objSetAnim($gp)
/* 0694 */ addiu  $a1, $zero, 0x100
/* 0698 */ addiu  $a2, $zero, 0x0
/* 069C */ or     $a3, $zero, $zero
/* 06A0 */ jalr   $t9
/* 06A4 */ swc1   $f0, 0x98($sp)
/* 06A8 */ lw     $gp, 0x30($sp)
/* 06AC */ lwc1   $f0, 0x98($sp)
.L6B0:
/* 06B0 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 06B4 */ lw     $a2, GOT_D_8008C958($gp)
/* 06B8 */ mfc1   $a1, $f0
/* 06BC */ or     $a0, $s0, $zero
/* 06C0 */ addiu  $a3, $sp, 0x64
/* 06C4 */ jalr   $t9
/* 06C8 */ lw     $a2, 0x0($a2)
/* 06CC */ lwc1   $f6, 0x38($s1)
/* 06D0 */ lw     $gp, 0x30($sp)
/* 06D4 */ swc1   $f6, 0xC($s0)
/* 06D8 */ lwc1   $f8, 0x3C($s1)
/* 06DC */ swc1   $f8, 0x10($s0)
/* 06E0 */ lwc1   $f10, 0x40($s1)
/* 06E4 */ swc1   $f10, 0x14($s0)
/* 06E8 */ lb     $t3, 0x7F($sp)
/* 06EC */ beql   $t3, $zero, .L730
/* 06F0 */ lb     $t6, 0x50($s1)
/* 06F4 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 06F8 */ sw     $zero, 0x10($sp)
/* 06FC */ sw     $zero, 0x14($sp)
/* 0700 */ lw     $t7, 0x0($t7)
/* 0704 */ sw     $zero, 0x18($sp)
/* 0708 */ or     $a0, $s0, $zero
/* 070C */ lw     $t9, 0x0($t7)
/* 0710 */ addiu  $a1, $zero, 0xF7
/* 0714 */ addiu  $a2, $zero, 0x46
/* 0718 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 071C */ or     $a3, $zero, $zero
/* 0720 */ jalr   $t9
/* 0724 */ nop
/* 0728 */ lw     $gp, 0x30($sp)
/* 072C */ lb     $t6, 0x50($s1)
.L730:
/* 0730 */ bnel   $t6, $zero, .L768
/* 0734 */ lb     $v1, 0x51($s1)
/* 0738 */ lw     $t9, GOT_joyGetPressed($gp)
/* 073C */ or     $a0, $zero, $zero
/* 0740 */ jalr   $t9
/* 0744 */ nop
/* 0748 */ andi   $t8, $v0, 0x8000
/* 074C */ beqz   $t8, .L764
/* 0750 */ lw     $gp, 0x30($sp)
/* 0754 */ addiu  $t2, $zero, 0x1
/* 0758 */ sb     $t2, 0xB3($sp)
/* 075C */ addiu  $t4, $zero, 0x1E
/* 0760 */ sb     $t4, 0x50($s1)
.L764:
/* 0764 */ lb     $v1, 0x51($s1)
.L768:
/* 0768 */ b      .LA2C
/* 076C */ lw     $t0, GOT_D_8008C950($gp)
.L770:
/* 0770 */ lw     $t3, 0xBC($sp)
/* 0774 */ lh     $t5, 0x18($s1)
/* 0778 */ or     $a0, $s0, $zero
/* 077C */ sll    $t7, $t3, 3
/* 0780 */ subu   $t9, $t5, $t7
/* 0784 */ sh     $t9, 0x18($s1)
/* 0788 */ lbu    $t6, 0x0($t0)
/* 078C */ lh     $v1, 0x18($s1)
/* 0790 */ lh     $t3, 0x1A($s1)
/* 0794 */ multu  $v1, $t6
/* 0798 */ mflo   $t8
/* 079C */ sra    $t2, $t8, 5
/* 07A0 */ subu   $t4, $v1, $t2
/* 07A4 */ sh     $t4, 0x18($s1)
/* 07A8 */ lw     $t5, 0xBC($sp)
/* 07AC */ sll    $t7, $t5, 2
/* 07B0 */ addu   $t7, $t7, $t5
/* 07B4 */ sll    $t7, $t7, 2
/* 07B8 */ subu   $t9, $t3, $t7
/* 07BC */ sh     $t9, 0x1A($s1)
/* 07C0 */ lh     $v0, 0x1A($s1)
/* 07C4 */ lbu    $t6, 0x0($t0)
/* 07C8 */ addiu  $t5, $zero, 0x32C8
/* 07CC */ multu  $v0, $t6
/* 07D0 */ mflo   $t8
/* 07D4 */ sra    $t2, $t8, 6
/* 07D8 */ subu   $t4, $v0, $t2
/* 07DC */ sh     $t4, 0x1A($s1)
/* 07E0 */ lh     $v0, 0x1A($s1)
/* 07E4 */ slti   $at, $v0, 0x32C9
/* 07E8 */ bnel   $at, $zero, .L7FC
/* 07EC */ slti   $at, $v0, -0x32C8
/* 07F0 */ b      .L808
/* 07F4 */ sh     $t5, 0x1A($s1)
/* 07F8 */ slti   $at, $v0, -0x32C8
.L7FC:
/* 07FC */ beqz   $at, .L808
/* 0800 */ addiu  $t3, $zero, -0x32C8
/* 0804 */ sh     $t3, 0x1A($s1)
.L808:
/* 0808 */ lh     $v0, 0x2($s0)
/* 080C */ slti   $at, $v0, 0x1F41
/* 0810 */ bnel   $at, $zero, .L828
/* 0814 */ slti   $at, $v0, -0x1F40
/* 0818 */ sh     $t1, 0x2($s0)
/* 081C */ b      .L838
/* 0820 */ lh     $v0, 0x2($s0)
/* 0824 */ slti   $at, $v0, -0x1F40
.L828:
/* 0828 */ beqz   $at, .L838
/* 082C */ addiu  $t7, $zero, -0x1F40
/* 0830 */ sh     $t7, 0x2($s0)
/* 0834 */ lh     $v0, 0x2($s0)
.L838:
/* 0838 */ lh     $t9, 0x18($s1)
/* 083C */ addiu  $at, $zero, 0xF
/* 0840 */ addiu  $t6, $t9, 0x4000
/* 0844 */ sh     $t6, 0x0($s0)
/* 0848 */ lh     $t8, 0x1A($s1)
/* 084C */ sh     $t8, 0x4($s0)
/* 0850 */ lw     $t2, 0xB8($sp)
/* 0854 */ lh     $t8, 0xA0($s0)
/* 0858 */ sll    $t4, $t2, 4
/* 085C */ addu   $t4, $t4, $t2
/* 0860 */ subu   $t5, $v0, $t4
/* 0864 */ sh     $t5, 0x2($s0)
/* 0868 */ lh     $v0, 0x2($s0)
/* 086C */ lbu    $t3, 0x0($t0)
/* 0870 */ multu  $v0, $t3
/* 0874 */ mflo   $t7
/* 0878 */ sra    $t9, $t7, 6
/* 087C */ subu   $t6, $v0, $t9
/* 0880 */ beq    $t8, $at, .L8C8
/* 0884 */ sh     $t6, 0x2($s0)
/* 0888 */ lw     $t9, GOT_objSetAnim($gp)
/* 088C */ addiu  $a1, $zero, 0xF
/* 0890 */ addiu  $a2, $zero, 0x0
/* 0894 */ jalr   $t9
/* 0898 */ or     $a3, $zero, $zero
/* 089C */ lw     $gp, 0x30($sp)
/* 08A0 */ or     $a0, $zero, $zero
/* 08A4 */ addiu  $a1, $zero, 0x64
/* 08A8 */ lw     $t2, GOT_gDLL_dll23($gp)
/* 08AC */ addiu  $a2, $zero, 0xA
/* 08B0 */ lw     $t2, 0x0($t2)
/* 08B4 */ lw     $t4, 0x0($t2)
/* 08B8 */ lw     $t9, 0x14($t4)  # gDLL_dll23[4]
/* 08BC */ jalr   $t9
/* 08C0 */ nop
/* 08C4 */ lw     $gp, 0x30($sp)
.L8C8:
/* 08C8 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 08CC */ lw     $a2, GOT_D_8008C958($gp)
/* 08D0 */ lui    $a1, 0x3C23
/* 08D4 */ ori    $a1, $a1, 0xD70A
/* 08D8 */ or     $a0, $s0, $zero
/* 08DC */ or     $a3, $zero, $zero
/* 08E0 */ jalr   $t9
/* 08E4 */ lw     $a2, 0x0($a2)
/* 08E8 */ beqz   $v0, .L8F4
/* 08EC */ lw     $gp, 0x30($sp)
/* 08F0 */ sb     $zero, 0x51($s1)
.L8F4:
/* 08F4 */ addiu  $t5, $zero, 0x1
/* 08F8 */ sw     $t5, 0xDC($s0)
/* 08FC */ lb     $v1, 0x51($s1)
/* 0900 */ b      .LA2C
/* 0904 */ lw     $t0, GOT_D_8008C950($gp)
.L908:
/* 0908 */ addiu  $t3, $zero, 0x1
/* 090C */ sw     $t3, 0xDC($s0)
/* 0910 */ b      .LA2C
/* 0914 */ lb     $v1, 0x51($s1)
.L918:
/* 0918 */ addiu  $t7, $zero, 0x1
/* 091C */ sw     $t7, 0xDC($s0)
/* 0920 */ b      .LA2C
/* 0924 */ lb     $v1, 0x51($s1)
.L928:
/* 0928 */ lh     $t6, 0xA0($s0)
/* 092C */ addiu  $at, $zero, 0x5
/* 0930 */ or     $a0, $s0, $zero
/* 0934 */ beql   $t6, $at, .L95C
/* 0938 */ lb     $t8, 0x53($s1)
/* 093C */ lw     $t9, GOT_objSetAnim($gp)
/* 0940 */ addiu  $a1, $zero, 0x5
/* 0944 */ addiu  $a2, $zero, 0x0
/* 0948 */ jalr   $t9
/* 094C */ or     $a3, $zero, $zero
/* 0950 */ lw     $gp, 0x30($sp)
/* 0954 */ lw     $t0, GOT_D_8008C950($gp)
/* 0958 */ lb     $t8, 0x53($s1)
.L95C:
/* 095C */ bnel   $t8, $zero, .L9AC
/* 0960 */ lh     $t9, 0x2($s0)
/* 0964 */ lh     $t2, 0x58($s1)
/* 0968 */ slti   $at, $t2, 0x79
/* 096C */ bnel   $at, $zero, .L9AC
/* 0970 */ lh     $t9, 0x2($s0)
/* 0974 */ lw     $t9, GOT_menuRequest($gp)
/* 0978 */ addiu  $a0, $zero, 0x9
/* 097C */ jalr   $t9
/* 0980 */ nop
/* 0984 */ lw     $gp, 0x30($sp)
/* 0988 */ or     $a0, $zero, $zero
/* 098C */ lw     $t9, GOT_menuSetCanContinue($gp)
/* 0990 */ jalr   $t9
/* 0994 */ nop
/* 0998 */ lw     $gp, 0x30($sp)
/* 099C */ addiu  $t4, $zero, 0x1
/* 09A0 */ sb     $t4, 0x53($s1)
/* 09A4 */ lw     $t0, GOT_D_8008C950($gp)
/* 09A8 */ lh     $t9, 0x2($s0)
.L9AC:
/* 09AC */ lw     $at, GOT_ro($gp)
/* 09B0 */ lwc1   $f10, 0x28($s0)
/* 09B4 */ addiu  $t5, $t9, -0x3C0
/* 09B8 */ sh     $t5, 0x2($s0)
/* 09BC */ lh     $v0, 0x2($s0)
/* 09C0 */ lbu    $t3, 0x0($t0)
/* 09C4 */ addiu  $t2, $zero, 0x1
/* 09C8 */ multu  $v0, $t3
/* 09CC */ mflo   $t7
/* 09D0 */ sra    $t6, $t7, 5
/* 09D4 */ subu   $t8, $v0, $t6
/* 09D8 */ sh     $t8, 0x2($s0)
/* 09DC */ lwc1   $f4, %lo(ro_24)($at)
/* 09E0 */ lw     $at, GOT_D_8008C958($gp)
/* 09E4 */ lwc1   $f6, 0x0($at)
/* 09E8 */ lw     $at, GOT_ro($gp)
/* 09EC */ mul.s  $f8, $f4, $f6
/* 09F0 */ add.s  $f4, $f10, $f8
/* 09F4 */ swc1   $f4, 0x28($s0)
/* 09F8 */ lwc1   $f6, 0x28($s0)
/* 09FC */ lwc1   $f10, %lo(ro_28)($at)
/* 0A00 */ lw     $at, GOT_D_8008C958($gp)
/* 0A04 */ mul.s  $f8, $f6, $f10
/* 0A08 */ swc1   $f8, 0x28($s0)
/* 0A0C */ lwc1   $f4, 0x28($s0)
/* 0A10 */ lwc1   $f6, 0x0($at)
/* 0A14 */ lwc1   $f8, 0x10($s0)
/* 0A18 */ sw     $t2, 0xDC($s0)
/* 0A1C */ mul.s  $f10, $f4, $f6
/* 0A20 */ sub.s  $f4, $f8, $f10
/* 0A24 */ swc1   $f4, 0x10($s0)
/* 0A28 */ lb     $v1, 0x51($s1)
.LA2C:
/* 0A2C */ addiu  $at, $zero, 0x4
.LA30:
/* 0A30 */ beq    $v1, $at, .LAF0
/* 0A34 */ nop
/* 0A38 */ lh     $t4, 0x4($s0)
/* 0A3C */ lw     $v0, GOT_D_8008C958($gp)
/* 0A40 */ lw     $at, GOT_ro($gp)
/* 0A44 */ mtc1   $t4, $f6
/* 0A48 */ lwc1   $f10, 0x0($v0)
/* 0A4C */ lwc1   $f12, %lo(ro_2C)($at)
/* 0A50 */ cvt.s.w $f8, $f6
/* 0A54 */ lw     $at, GOT_ro($gp)
/* 0A58 */ lwc1   $f14, %lo(ro_30)($at)
/* 0A5C */ lui    $at, 0x4120
/* 0A60 */ mul.s  $f4, $f8, $f10
/* 0A64 */ lwc1   $f8, 0x48($s1)
/* 0A68 */ div.s  $f6, $f4, $f12
/* 0A6C */ add.s  $f10, $f8, $f6
/* 0A70 */ swc1   $f10, 0x48($s1)
/* 0A74 */ lh     $t9, 0x2($s0)
/* 0A78 */ lwc1   $f6, 0x0($v0)
/* 0A7C */ lwc1   $f0, 0x48($s1)
/* 0A80 */ mtc1   $t9, $f4
/* 0A84 */ nop
/* 0A88 */ cvt.s.w $f8, $f4
/* 0A8C */ mul.s  $f10, $f8, $f6
/* 0A90 */ lwc1   $f8, 0x44($s1)
/* 0A94 */ div.s  $f4, $f10, $f12
/* 0A98 */ mul.s  $f10, $f0, $f14
/* 0A9C */ add.s  $f6, $f8, $f4
/* 0AA0 */ swc1   $f6, 0x44($s1)
/* 0AA4 */ lwc1   $f8, 0x0($v0)
/* 0AA8 */ lwc1   $f2, 0x44($s1)
/* 0AAC */ mul.s  $f4, $f10, $f8
/* 0AB0 */ sub.s  $f6, $f0, $f4
/* 0AB4 */ mul.s  $f10, $f2, $f14
/* 0AB8 */ swc1   $f6, 0x48($s1)
/* 0ABC */ lwc1   $f8, 0x0($v0)
/* 0AC0 */ mul.s  $f4, $f10, $f8
/* 0AC4 */ mtc1   $at, $f8
/* 0AC8 */ sub.s  $f6, $f2, $f4
/* 0ACC */ swc1   $f6, 0x44($s1)
/* 0AD0 */ lwc1   $f10, 0x44($s1)
/* 0AD4 */ lh     $t8, 0x2($s0)
/* 0AD8 */ mul.s  $f4, $f10, $f8
/* 0ADC */ trunc.w.s $f6, $f4
/* 0AE0 */ mfc1   $t6, $f6
/* 0AE4 */ nop
/* 0AE8 */ subu   $t2, $t8, $t6
/* 0AEC */ sh     $t2, 0x2($s0)
.LAF0:
/* 0AF0 */ lw     $at, GOT_ro($gp)
/* 0AF4 */ lwc1   $f10, 0x44($s1)
/* 0AF8 */ lwc1   $f6, 0x3C($s1)
/* 0AFC */ lwc1   $f8, %lo(ro_34)($at)
/* 0B00 */ lw     $at, GOT_ro($gp)
/* 0B04 */ mul.s  $f4, $f10, $f8
/* 0B08 */ add.s  $f10, $f6, $f4
/* 0B0C */ swc1   $f10, 0x10($s0)
/* 0B10 */ lwc1   $f8, 0x48($s1)
/* 0B14 */ lwc1   $f6, %lo(ro_38)($at)
/* 0B18 */ lwc1   $f10, 0x40($s1)
/* 0B1C */ mul.s  $f4, $f8, $f6
/* 0B20 */ add.s  $f8, $f10, $f4
/* 0B24 */ swc1   $f8, 0x14($s0)
/* 0B28 */ lh     $t4, 0x58($s1)
/* 0B2C */ lbu    $t9, 0x0($t0)
/* 0B30 */ lb     $t7, 0x51($s1)
/* 0B34 */ addu   $t5, $t4, $t9
/* 0B38 */ sh     $t5, 0x58($s1)
/* 0B3C */ lb     $t3, 0xB2($sp)
/* 0B40 */ beql   $t3, $t7, .LB50
/* 0B44 */ lb     $t8, 0xB3($sp)
/* 0B48 */ sh     $zero, 0x58($s1)
/* 0B4C */ lb     $t8, 0xB3($sp)
.LB50:
/* 0B50 */ beqz   $t8, .LDD0
/* 0B54 */ nop
/* 0B58 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0B5C */ sw     $zero, 0x10($sp)
/* 0B60 */ sw     $zero, 0x14($sp)
/* 0B64 */ lw     $t6, 0x0($t6)
/* 0B68 */ sw     $zero, 0x18($sp)
/* 0B6C */ or     $a0, $s0, $zero
/* 0B70 */ lw     $t2, 0x0($t6)
/* 0B74 */ addiu  $a1, $zero, 0x17D
/* 0B78 */ addiu  $a2, $zero, 0x7F
/* 0B7C */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 0B80 */ or     $a3, $zero, $zero
/* 0B84 */ jalr   $t9
/* 0B88 */ nop
/* 0B8C */ mtc1   $zero, $f0
/* 0B90 */ lui    $at, 0x3F80
/* 0B94 */ mtc1   $at, $f6
/* 0B98 */ swc1   $f0, 0x8C($sp)
/* 0B9C */ swc1   $f0, 0x90($sp)
/* 0BA0 */ swc1   $f0, 0x94($sp)
/* 0BA4 */ swc1   $f6, 0x88($sp)
/* 0BA8 */ lh     $t4, 0x0($s0)
/* 0BAC */ lw     $gp, 0x30($sp)
/* 0BB0 */ lui    $at, 0x4218
/* 0BB4 */ sh     $t4, 0x80($sp)
/* 0BB8 */ lh     $t5, 0x2($s0)
/* 0BBC */ mtc1   $at, $f10
/* 0BC0 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0BC4 */ sh     $t5, 0x82($sp)
/* 0BC8 */ lh     $t3, 0x4($s0)
/* 0BCC */ lui    $at, 0xC2A0
/* 0BD0 */ mtc1   $at, $f4
/* 0BD4 */ addiu  $a0, $sp, 0x80
/* 0BD8 */ addiu  $a1, $sp, 0x50
/* 0BDC */ swc1   $f0, 0x50($sp)
/* 0BE0 */ swc1   $f10, 0x54($sp)
/* 0BE4 */ sh     $t3, 0x84($sp)
/* 0BE8 */ jalr   $t9
/* 0BEC */ swc1   $f4, 0x58($sp)
/* 0BF0 */ lw     $gp, 0x30($sp)
/* 0BF4 */ addiu  $a0, $zero, 0x18
/* 0BF8 */ addiu  $a1, $zero, 0x119
/* 0BFC */ lw     $t9, GOT_objNewPlacement($gp)
/* 0C00 */ jalr   $t9
/* 0C04 */ nop
/* 0C08 */ lw     $gp, 0x30($sp)
/* 0C0C */ addiu  $v1, $zero, 0xFF
/* 0C10 */ addiu  $t7, $zero, 0x2
/* 0C14 */ addiu  $t8, $zero, 0x1
/* 0C18 */ sb     $v1, 0x6($v0)
/* 0C1C */ sb     $v1, 0x7($v0)
/* 0C20 */ sb     $t7, 0x4($v0)
/* 0C24 */ sb     $t8, 0x5($v0)
/* 0C28 */ lwc1   $f6, 0xC($s0)
/* 0C2C */ lwc1   $f8, 0x50($sp)
/* 0C30 */ or     $a0, $v0, $zero
/* 0C34 */ addiu  $a1, $zero, 0x5
/* 0C38 */ add.s  $f10, $f8, $f6
/* 0C3C */ addiu  $a2, $zero, -0x1
/* 0C40 */ addiu  $a3, $zero, -0x1
/* 0C44 */ swc1   $f10, 0x8($v0)
/* 0C48 */ lwc1   $f8, 0x10($s0)
/* 0C4C */ lwc1   $f4, 0x54($sp)
/* 0C50 */ add.s  $f6, $f4, $f8
/* 0C54 */ swc1   $f6, 0xC($v0)
/* 0C58 */ lwc1   $f4, 0x14($s0)
/* 0C5C */ lwc1   $f10, 0x58($sp)
/* 0C60 */ add.s  $f8, $f10, $f4
/* 0C64 */ swc1   $f8, 0x10($v0)
/* 0C68 */ lw     $t9, GOT_objSetupObject($gp)
/* 0C6C */ sw     $zero, 0x10($sp)
/* 0C70 */ jalr   $t9
/* 0C74 */ nop
/* 0C78 */ lw     $gp, 0x30($sp)
/* 0C7C */ beqz   $v0, .LDD0
/* 0C80 */ sw     $v0, 0xE0($sp)
/* 0C84 */ lw     $v0, 0xBC($sp)
/* 0C88 */ lw     $t2, 0xB8($sp)
/* 0C8C */ bgez   $v0, .LC98
/* 0C90 */ negu   $t6, $v0
/* 0C94 */ or     $v0, $t6, $zero
.LC98:
/* 0C98 */ mtc1   $v0, $f10
/* 0C9C */ negu   $t9, $t2
/* 0CA0 */ bgez   $t2, .LCAC
/* 0CA4 */ cvt.s.w $f4, $f10
/* 0CA8 */ sw     $t9, 0xB8($sp)
.LCAC:
/* 0CAC */ lui    $at, 0x428C
/* 0CB0 */ mtc1   $at, $f2
/* 0CB4 */ mtc1   $zero, $f12
/* 0CB8 */ lui    $at, 0x3F80
/* 0CBC */ div.s  $f0, $f4, $f2
/* 0CC0 */ mtc1   $at, $f6
/* 0CC4 */ swc1   $f12, 0x8C($sp)
/* 0CC8 */ swc1   $f12, 0x90($sp)
/* 0CCC */ swc1   $f12, 0x94($sp)
/* 0CD0 */ swc1   $f6, 0x88($sp)
/* 0CD4 */ lh     $t4, 0x0($s0)
/* 0CD8 */ lui    $at, 0x4680
/* 0CDC */ lw     $t9, 0xB8($sp)
/* 0CE0 */ addiu  $t5, $t4, -0x4000
/* 0CE4 */ mtc1   $t5, $f8
/* 0CE8 */ addiu  $a0, $sp, 0x80
/* 0CEC */ addiu  $a1, $sp, 0x50
/* 0CF0 */ cvt.s.w $f6, $f8
/* 0CF4 */ mtc1   $at, $f8
/* 0CF8 */ lui    $at, 0xC180
/* 0CFC */ add.s  $f10, $f0, $f0
/* 0D00 */ mul.s  $f4, $f6, $f10
/* 0D04 */ add.s  $f6, $f4, $f8
/* 0D08 */ trunc.w.s $f10, $f6
/* 0D0C */ mtc1   $t9, $f6
/* 0D10 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0D14 */ mfc1   $t7, $f10
/* 0D18 */ cvt.s.w $f10, $f6
/* 0D1C */ sh     $t7, 0x80($sp)
/* 0D20 */ lh     $t8, 0x2($s0)
/* 0D24 */ sh     $zero, 0x84($sp)
/* 0D28 */ swc1   $f12, 0x50($sp)
/* 0D2C */ addiu  $t6, $t8, -0x190
/* 0D30 */ sra    $t2, $t6, 1
/* 0D34 */ mtc1   $t2, $f4
/* 0D38 */ swc1   $f12, 0x54($sp)
/* 0D3C */ cvt.s.w $f8, $f4
/* 0D40 */ div.s  $f4, $f10, $f2
/* 0D44 */ mul.s  $f6, $f8, $f4
/* 0D48 */ mtc1   $at, $f8
/* 0D4C */ nop
/* 0D50 */ swc1   $f8, 0x58($sp)
/* 0D54 */ trunc.w.s $f10, $f6
/* 0D58 */ mfc1   $t5, $f10
/* 0D5C */ jalr   $t9
/* 0D60 */ sh     $t5, 0x82($sp)
/* 0D64 */ lw     $a0, 0xE0($sp)
/* 0D68 */ lwc1   $f4, 0x50($sp)
/* 0D6C */ lw     $gp, 0x30($sp)
/* 0D70 */ addiu  $t3, $zero, 0xB4
/* 0D74 */ swc1   $f4, 0x24($a0)
/* 0D78 */ lwc1   $f6, 0x54($sp)
/* 0D7C */ lw     $t8, GOT_gDLL_partfx($gp)
/* 0D80 */ addiu  $t7, $zero, -0x1
/* 0D84 */ swc1   $f6, 0x28($a0)
/* 0D88 */ lwc1   $f10, 0x58($sp)
/* 0D8C */ sw     $t3, 0xDC($a0)
/* 0D90 */ sw     $s0, 0xE0($a0)
/* 0D94 */ sh     $zero, 0x4($a0)
/* 0D98 */ sh     $zero, 0x2($a0)
/* 0D9C */ sh     $zero, 0x0($a0)
/* 0DA0 */ swc1   $f10, 0x2C($a0)
/* 0DA4 */ lw     $t8, 0x0($t8)
/* 0DA8 */ sw     $zero, 0x14($sp)
/* 0DAC */ sw     $t7, 0x10($sp)
/* 0DB0 */ lw     $t6, 0x0($t8)
/* 0DB4 */ addiu  $a1, $zero, 0x66
/* 0DB8 */ or     $a2, $zero, $zero
/* 0DBC */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 0DC0 */ addiu  $a3, $zero, 0x2
/* 0DC4 */ jalr   $t9
/* 0DC8 */ nop
/* 0DCC */ lw     $gp, 0x30($sp)
.LDD0:
/* 0DD0 */ lw     $s0, GOT_gDLL_minic($gp)
/* 0DD4 */ lh     $a0, 0x56($s1)
/* 0DD8 */ lw     $t2, 0x0($s0)
/* 0DDC */ lw     $t4, 0x0($t2)
/* 0DE0 */ lw     $t9, 0x20($t4)  # gDLL_minic[7]
/* 0DE4 */ jalr   $t9
/* 0DE8 */ nop
/* 0DEC */ lw     $gp, 0x30($sp)
/* 0DF0 */ lh     $a0, 0x56($s1)
/* 0DF4 */ lw     $t9, GOT_mathCosF($gp)
/* 0DF8 */ jalr   $t9
/* 0DFC */ nop
/* 0E00 */ lw     $gp, 0x30($sp)
/* 0E04 */ swc1   $f0, 0xAC($sp)
/* 0E08 */ lh     $a0, 0x56($s1)
/* 0E0C */ lw     $t9, GOT_mathSinF($gp)
/* 0E10 */ jalr   $t9
/* 0E14 */ nop
/* 0E18 */ swc1   $f0, 0xA8($sp)
/* 0E1C */ lw     $t5, 0x4($s1)
/* 0E20 */ lw     $gp, 0x30($sp)
/* 0E24 */ beql   $t5, $zero, .LE54
/* 0E28 */ mtc1   $zero, $f8
/* 0E2C */ lh     $t3, 0x1A($s1)
/* 0E30 */ lui    $at, 0x447A
/* 0E34 */ mtc1   $at, $f6
/* 0E38 */ mtc1   $t3, $f8
/* 0E3C */ nop
/* 0E40 */ cvt.s.w $f4, $f8
/* 0E44 */ div.s  $f10, $f4, $f6
/* 0E48 */ b      .LE5C
/* 0E4C */ swc1   $f10, 0xA4($sp)
/* 0E50 */ mtc1   $zero, $f8
.LE54:
/* 0E54 */ nop
/* 0E58 */ swc1   $f8, 0xA4($sp)
.LE5C:
/* 0E5C */ lui    $at, 0x4140
/* 0E60 */ mtc1   $at, $f18
/* 0E64 */ lwc1   $f0, 0x4C($s1)
/* 0E68 */ lwc1   $f4, 0xA4($sp)
/* 0E6C */ lw     $at, GOT_D_8008C958($gp)
/* 0E70 */ sub.s  $f6, $f4, $f0
/* 0E74 */ lwc1   $f10, 0x0($at)
/* 0E78 */ lui    $at, 0x3D80
/* 0E7C */ mtc1   $at, $f4
/* 0E80 */ mul.s  $f8, $f6, $f10
/* 0E84 */ lw     $at, GOT_D_8008C958($gp)
/* 0E88 */ mul.s  $f6, $f8, $f4
/* 0E8C */ add.s  $f10, $f0, $f6
/* 0E90 */ swc1   $f10, 0x4C($s1)
/* 0E94 */ lwc1   $f8, 0xA8($sp)
/* 0E98 */ lwc1   $f0, 0x4C($s1)
/* 0E9C */ lwc1   $f6, 0xAC($sp)
/* 0EA0 */ mul.s  $f4, $f8, $f18
/* 0EA4 */ neg.s  $f16, $f0
/* 0EA8 */ swc1   $f18, 0x60($s1)
/* 0EAC */ mul.s  $f10, $f6, $f16
/* 0EB0 */ swc1   $f0, 0x5C($s1)
/* 0EB4 */ lwc1   $f2, 0x0($at)
/* 0EB8 */ lw     $t7, 0x0($s0)
/* 0EBC */ lui    $at, 0x4040
/* 0EC0 */ lw     $t8, 0x0($t7)
/* 0EC4 */ add.s  $f14, $f4, $f10
/* 0EC8 */ lw     $t9, 0x28($t8)  # gDLL_minic[9]
/* 0ECC */ neg.s  $f4, $f6
/* 0ED0 */ mul.s  $f10, $f4, $f18
/* 0ED4 */ mtc1   $at, $f4
/* 0ED8 */ mul.s  $f6, $f8, $f16
/* 0EDC */ mtc1   $at, $f8
/* 0EE0 */ add.s  $f12, $f10, $f6
/* 0EE4 */ mul.s  $f12, $f12, $f2
/* 0EE8 */ nop
/* 0EEC */ mul.s  $f14, $f14, $f2
/* 0EF0 */ div.s  $f12, $f12, $f4
/* 0EF4 */ jalr   $t9
/* 0EF8 */ div.s  $f14, $f14, $f8
/* 0EFC */ lw     $gp, 0x30($sp)
.LF00:
/* 0F00 */ lw     $ra, 0x34($sp)
.LF04:
/* 0F04 */ lw     $s0, 0x28($sp)
/* 0F08 */ lw     $s1, 0x2C($sp)
/* 0F0C */ jr     $ra
/* 0F10 */ addiu  $sp, $sp, 0xE8

# export 2
glabel SB_Cloudrunner_update
/* 0F14 */ lui    $gp, 0x0
/* 0F18 */ ori    $gp, $gp, 0x0
/* 0F1C */ nop
/* 0F20 */ addiu  $sp, $sp, -0x30
/* 0F24 */ sw     $ra, 0x24($sp)
/* 0F28 */ sw     $gp, 0x20($sp)
/* 0F2C */ sw     $a0, 0x30($sp)
/* 0F30 */ lw     $t6, 0x30($sp)
/* 0F34 */ lw     $t0, 0xB8($t6)
/* 0F38 */ lw     $a1, 0x0($t0)
/* 0F3C */ beqz   $a1, .LF7C
/* 0F40 */ nop
/* 0F44 */ lw     $t7, 0xC0($t6)
/* 0F48 */ bnez   $t7, .LF7C
/* 0F4C */ nop
/* 0F50 */ lw     $v0, 0x54($a1)
/* 0F54 */ addiu  $at, $zero, -0x2
/* 0F58 */ lh     $t8, 0x58($v0)
/* 0F5C */ and    $t9, $t8, $at
/* 0F60 */ sh     $t9, 0x58($v0)
/* 0F64 */ lw     $v1, 0x4($t0)
/* 0F68 */ beql   $v1, $zero, .L1020
/* 0F6C */ lw     $a1, 0x0($t0)
/* 0F70 */ lw     $t1, 0xDC($v1)
/* 0F74 */ b      .L101C
/* 0F78 */ sb     $t1, 0x52($t0)
.LF7C:
/* 0F7C */ beqz   $a1, .LFE0
/* 0F80 */ nop
/* 0F84 */ lw     $t2, GOT_gDLL_camcontrol($gp)
/* 0F88 */ sw     $t0, 0x2C($sp)
/* 0F8C */ lw     $a0, 0x30($sp)
/* 0F90 */ lw     $t2, 0x0($t2)
/* 0F94 */ or     $a1, $zero, $zero
/* 0F98 */ lw     $t3, 0x0($t2)
/* 0F9C */ lw     $t9, 0x28($t3)  # gDLL_camcontrol[9]
/* 0FA0 */ jalr   $t9
/* 0FA4 */ nop
/* 0FA8 */ lw     $gp, 0x20($sp)
/* 0FAC */ addiu  $a0, $zero, 0x5C
/* 0FB0 */ addiu  $a1, $zero, 0x1
/* 0FB4 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 0FB8 */ or     $a2, $zero, $zero
/* 0FBC */ addiu  $a3, $zero, 0x78
/* 0FC0 */ lw     $t4, 0x0($t4)
/* 0FC4 */ lw     $t5, 0x0($t4)
/* 0FC8 */ lw     $t9, 0x50($t5)  # gDLL_animseq[19]
/* 0FCC */ jalr   $t9
/* 0FD0 */ nop
/* 0FD4 */ lw     $gp, 0x20($sp)
/* 0FD8 */ b      .L101C
/* 0FDC */ lw     $t0, 0x2C($sp)
.LFE0:
/* 0FE0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0FE4 */ sw     $t0, 0x2C($sp)
/* 0FE8 */ jalr   $t9
/* 0FEC */ nop
/* 0FF0 */ lw     $gp, 0x20($sp)
/* 0FF4 */ or     $a0, $v0, $zero
/* 0FF8 */ or     $a1, $zero, $zero
/* 0FFC */ lw     $t6, GOT_gDLL_camcontrol($gp)
/* 1000 */ lw     $t6, 0x0($t6)
/* 1004 */ lw     $t7, 0x0($t6)
/* 1008 */ lw     $t9, 0x28($t7)  # gDLL_camcontrol[9]
/* 100C */ jalr   $t9
/* 1010 */ nop
/* 1014 */ lw     $gp, 0x20($sp)
/* 1018 */ lw     $t0, 0x2C($sp)
.L101C:
/* 101C */ lw     $a1, 0x0($t0)
.L1020:
/* 1020 */ beql   $a1, $zero, .L104C
/* 1024 */ lb     $t8, 0x52($t0)
/* 1028 */ lw     $t9, GOT_text($gp)
/* 102C */ lw     $a0, 0x30($sp)
/* 1030 */ sw     $t0, 0x2C($sp)
/* 1034 */ addiu  $t9, $t9, %lo(SB_Cloudrunner_seatRider)
/* 1038 */ jalr   $t9
/* 103C */ nop
/* 1040 */ lw     $gp, 0x20($sp)
/* 1044 */ lw     $t0, 0x2C($sp)
/* 1048 */ lb     $t8, 0x52($t0)
.L104C:
/* 104C */ addiu  $at, $zero, 0x7
/* 1050 */ beql   $t8, $at, .L10B0
/* 1054 */ lw     $ra, 0x24($sp)
/* 1058 */ lw     $t9, GOT_mathRnd($gp)
/* 105C */ or     $a0, $zero, $zero
/* 1060 */ addiu  $a1, $zero, 0x14
/* 1064 */ jalr   $t9
/* 1068 */ nop
/* 106C */ bnez   $v0, .L10AC
/* 1070 */ lw     $gp, 0x20($sp)
/* 1074 */ lw     $t2, GOT_gDLL_partfx($gp)
/* 1078 */ addiu  $t1, $zero, -0x1
/* 107C */ sw     $t1, 0x10($sp)
/* 1080 */ lw     $t2, 0x0($t2)
/* 1084 */ sw     $zero, 0x14($sp)
/* 1088 */ lw     $a0, 0x30($sp)
/* 108C */ lw     $t3, 0x0($t2)
/* 1090 */ addiu  $a1, $zero, 0x8A
/* 1094 */ or     $a2, $zero, $zero
/* 1098 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 109C */ or     $a3, $zero, $zero
/* 10A0 */ jalr   $t9
/* 10A4 */ nop
/* 10A8 */ lw     $gp, 0x20($sp)
.L10AC:
/* 10AC */ lw     $ra, 0x24($sp)
.L10B0:
/* 10B0 */ addiu  $sp, $sp, 0x30
/* 10B4 */ jr     $ra
/* 10B8 */ nop

# export 3
glabel SB_Cloudrunner_print
/* 10BC */ lui    $gp, 0x0
/* 10C0 */ ori    $gp, $gp, 0x0
/* 10C4 */ nop
/* 10C8 */ addiu  $sp, $sp, -0x28
/* 10CC */ sw     $ra, 0x24($sp)
/* 10D0 */ sw     $gp, 0x20($sp)
/* 10D4 */ lb     $t6, 0x3F($sp)
/* 10D8 */ lw     $t7, 0x38($sp)
/* 10DC */ lui    $at, 0x3F80
/* 10E0 */ beql   $t6, $zero, .L1104
/* 10E4 */ lw     $ra, 0x24($sp)
/* 10E8 */ lw     $t9, GOT_objDrawModel($gp)
/* 10EC */ mtc1   $at, $f18
/* 10F0 */ sw     $t7, 0x10($sp)
/* 10F4 */ jalr   $t9
/* 10F8 */ swc1   $f18, 0x14($sp)
/* 10FC */ lw     $gp, 0x20($sp)
/* 1100 */ lw     $ra, 0x24($sp)
.L1104:
/* 1104 */ addiu  $sp, $sp, 0x28
/* 1108 */ jr     $ra
/* 110C */ nop

# export 4
glabel SB_Cloudrunner_free
/* 1110 */ lui    $gp, 0x0
/* 1114 */ ori    $gp, $gp, 0x0
/* 1118 */ nop
/* 111C */ addiu  $sp, $sp, -0x28
/* 1120 */ sw     $ra, 0x1C($sp)
/* 1124 */ sw     $gp, 0x18($sp)
/* 1128 */ sw     $a1, 0x2C($sp)
/* 112C */ lw     $t7, GOT_gDLL_expgfx($gp)
/* 1130 */ lw     $t6, 0xB8($a0)
/* 1134 */ lw     $t7, 0x0($t7)
/* 1138 */ sw     $t6, 0x24($sp)
/* 113C */ lw     $t8, 0x0($t7)
/* 1140 */ lw     $t9, 0x18($t8)  # gDLL_expgfx[5]
/* 1144 */ jalr   $t9
/* 1148 */ nop
/* 114C */ lw     $gp, 0x18($sp)
/* 1150 */ lw     $a0, GOT_data($gp)
/* 1154 */ lw     $a0, %lo(data_0)($a0)
/* 1158 */ beqz   $a0, .L1170
/* 115C */ nop
/* 1160 */ lw     $t9, GOT_texFreeTexture($gp)
/* 1164 */ jalr   $t9
/* 1168 */ nop
/* 116C */ lw     $gp, 0x18($sp)
.L1170:
/* 1170 */ lw     $a0, GOT_data($gp)
/* 1174 */ lw     $a0, %lo(data_4)($a0)
/* 1178 */ beqz   $a0, .L1190
/* 117C */ nop
/* 1180 */ lw     $t9, GOT_texFreeTexture($gp)
/* 1184 */ jalr   $t9
/* 1188 */ nop
/* 118C */ lw     $gp, 0x18($sp)
.L1190:
/* 1190 */ lw     $t0, GOT_gDLL_minic($gp)
/* 1194 */ or     $a0, $zero, $zero
/* 1198 */ lw     $t0, 0x0($t0)
/* 119C */ lw     $t1, 0x0($t0)
/* 11A0 */ lw     $t9, 0x20($t1)  # gDLL_minic[7]
/* 11A4 */ jalr   $t9
/* 11A8 */ nop
/* 11AC */ lw     $gp, 0x18($sp)
/* 11B0 */ lui    $at, 0x4140
/* 11B4 */ mtc1   $at, $f12
/* 11B8 */ lw     $t2, GOT_gDLL_minic($gp)
/* 11BC */ mtc1   $zero, $f14
/* 11C0 */ lw     $t2, 0x0($t2)
/* 11C4 */ lw     $t3, 0x0($t2)
/* 11C8 */ lw     $t9, 0x28($t3)  # gDLL_minic[9]
/* 11CC */ jalr   $t9
/* 11D0 */ nop
/* 11D4 */ lw     $gp, 0x18($sp)
/* 11D8 */ lw     $t4, 0x24($sp)
/* 11DC */ lw     $t9, GOT_dllFree($gp)
/* 11E0 */ lw     $a0, 0x8($t4)
/* 11E4 */ jalr   $t9
/* 11E8 */ nop
/* 11EC */ lw     $gp, 0x18($sp)
/* 11F0 */ lw     $ra, 0x1C($sp)
/* 11F4 */ addiu  $sp, $sp, 0x28
/* 11F8 */ jr     $ra
/* 11FC */ nop

# export 5
glabel SB_Cloudrunner_getModelFlags
/* 1200 */ sw     $a0, 0x0($sp)
/* 1204 */ addiu  $v0, $zero, 0x43
/* 1208 */ jr     $ra
/* 120C */ nop

# export 6
glabel SB_Cloudrunner_getStateSize
/* 1210 */ sw     $a0, 0x0($sp)
/* 1214 */ sw     $a1, 0x4($sp)
/* 1218 */ addiu  $v0, $zero, 0x64
/* 121C */ jr     $ra
/* 1220 */ nop

# makes itself the rider's parent, clears the rider's place and calls the player's export for the pose
glabel SB_Cloudrunner_seatRider
/* 1224 */ lui    $gp, 0x0
/* 1228 */ ori    $gp, $gp, 0x0
/* 122C */ nop
/* 1230 */ addiu  $sp, $sp, -0x20
/* 1234 */ sw     $ra, 0x1C($sp)
/* 1238 */ sw     $gp, 0x18($sp)
/* 123C */ sw     $a0, 0x20($sp)
/* 1240 */ or     $a3, $a1, $zero
/* 1244 */ lw     $t6, 0xC0($a3)
/* 1248 */ bnel   $t6, $zero, .L1290
/* 124C */ lw     $t8, 0x20($sp)
/* 1250 */ mtc1   $zero, $f0
/* 1254 */ lw     $at, GOT_ro($gp)
/* 1258 */ swc1   $f0, 0xC($a3)
/* 125C */ lwc1   $f4, %lo(ro_3C)($at)
/* 1260 */ sh     $zero, 0x0($a3)
/* 1264 */ sh     $zero, 0x2($a3)
/* 1268 */ sh     $zero, 0x4($a3)
/* 126C */ swc1   $f0, 0x14($a3)
/* 1270 */ swc1   $f0, 0x24($a3)
/* 1274 */ swc1   $f0, 0x28($a3)
/* 1278 */ swc1   $f0, 0x2C($a3)
/* 127C */ swc1   $f4, 0x10($a3)
/* 1280 */ lw     $t7, 0x20($sp)
/* 1284 */ lwc1   $f6, 0x98($t7)
/* 1288 */ swc1   $f6, 0x98($a3)
/* 128C */ lw     $t8, 0x20($sp)
.L1290:
/* 1290 */ lw     $t9, 0x68($a3)
/* 1294 */ mtc1   $zero, $f0
/* 1298 */ sw     $t8, 0x30($a3)
/* 129C */ lw     $t0, 0x0($t9)
/* 12A0 */ mfc1   $a2, $f0
/* 12A4 */ or     $a0, $a3, $zero
/* 12A8 */ lw     $t9, 0x110($t0)
/* 12AC */ addiu  $a1, $zero, 0x3
/* 12B0 */ jalr   $t9
/* 12B4 */ nop
/* 12B8 */ lw     $gp, 0x18($sp)
/* 12BC */ lw     $ra, 0x1C($sp)
/* 12C0 */ addiu  $sp, $sp, 0x20
/* 12C4 */ jr     $ra
/* 12C8 */ nop

# sequence callback; event 1 moves the player over to the ship, event 2 starts the wind
glabel SB_Cloudrunner_seqCallback
/* 12CC */ lui    $gp, 0x0
/* 12D0 */ ori    $gp, $gp, 0x0
/* 12D4 */ nop
/* 12D8 */ addiu  $sp, $sp, -0x50
/* 12DC */ sw     $s6, 0x3C($sp)
/* 12E0 */ sw     $s3, 0x30($sp)
/* 12E4 */ or     $s3, $a0, $zero
/* 12E8 */ or     $s6, $a2, $zero
/* 12EC */ sw     $ra, 0x4C($sp)
/* 12F0 */ sw     $fp, 0x48($sp)
/* 12F4 */ sw     $gp, 0x44($sp)
/* 12F8 */ sw     $s7, 0x40($sp)
/* 12FC */ sw     $s5, 0x38($sp)
/* 1300 */ sw     $s4, 0x34($sp)
/* 1304 */ sw     $s2, 0x2C($sp)
/* 1308 */ sw     $s1, 0x28($sp)
/* 130C */ sw     $s0, 0x24($sp)
/* 1310 */ sdc1   $f22, 0x18($sp)
/* 1314 */ sdc1   $f20, 0x10($sp)
/* 1318 */ sw     $a1, 0x54($sp)
/* 131C */ sw     $a3, 0x5C($sp)
/* 1320 */ lw     $t9, GOT_objGetPlayer($gp)
/* 1324 */ lw     $s0, 0xB8($s3)
/* 1328 */ jalr   $t9
/* 132C */ nop
/* 1330 */ lw     $gp, 0x44($sp)
/* 1334 */ or     $s1, $v0, $zero
/* 1338 */ or     $s2, $zero, $zero
/* 133C */ lw     $t6, GOT_text($gp)
/* 1340 */ lui    $at, 0x4140
/* 1344 */ addiu  $fp, $zero, 0x2
/* 1348 */ addiu  $t6, $t6, %lo(SB_Cloudrunner_seqMoveCallback)
/* 134C */ sw     $t6, 0xF4($s6)
/* 1350 */ lwc1   $f4, 0xC($s3)
/* 1354 */ addiu  $s4, $zero, 0x1
/* 1358 */ swc1   $f4, 0x38($s0)
/* 135C */ lwc1   $f6, 0x10($s3)
/* 1360 */ swc1   $f6, 0x3C($s0)
/* 1364 */ lwc1   $f8, 0x14($s3)
/* 1368 */ swc1   $f8, 0x40($s0)
/* 136C */ lh     $t7, 0x0($s3)
/* 1370 */ addiu  $t8, $t7, -0x4000
/* 1374 */ sh     $t8, 0x18($s0)
/* 1378 */ lh     $t9, 0x4($s3)
/* 137C */ or     $s3, $s6, $zero
/* 1380 */ sh     $t9, 0x1A($s0)
/* 1384 */ lbu    $v1, 0x98($s6)
/* 1388 */ blezl  $v1, .L1480
/* 138C */ sb     $zero, 0x62($s6)
/* 1390 */ mtc1   $at, $f22
/* 1394 */ mtc1   $zero, $f20
/* 1398 */ lw     $s7, GOT_gDLL_animseq($gp)
/* 139C */ lw     $s5, GOT_gDLL_minic($gp)
.L13A0:
/* 13A0 */ lbu    $v0, 0x8E($s3)
/* 13A4 */ bne    $s4, $v0, .L1424
/* 13A8 */ nop
/* 13AC */ sw     $zero, 0x0($s0)
/* 13B0 */ sb     $s4, 0x54($s0)
/* 13B4 */ lw     $t9, GOT_objSetCarrier($gp)
/* 13B8 */ or     $a0, $s1, $zero
/* 13BC */ lw     $a1, 0x4($s0)
/* 13C0 */ jalr   $t9
/* 13C4 */ or     $a2, $zero, $zero
/* 13C8 */ lw     $t0, 0x68($s1)
/* 13CC */ mfc1   $a2, $f20
/* 13D0 */ lw     $gp, 0x44($sp)
/* 13D4 */ lw     $t1, 0x0($t0)
/* 13D8 */ or     $a0, $s1, $zero
/* 13DC */ addiu  $a1, $zero, 0x5
/* 13E0 */ lw     $t9, 0x110($t1)
/* 13E4 */ jalr   $t9
/* 13E8 */ nop
/* 13EC */ lw     $t2, 0x0($s7)
/* 13F0 */ lw     $gp, 0x44($sp)
/* 13F4 */ addiu  $a0, $zero, -0x1
/* 13F8 */ lw     $t3, 0x0($t2)
/* 13FC */ or     $a1, $s4, $zero
/* 1400 */ or     $a2, $zero, $zero
/* 1404 */ lw     $t9, 0x50($t3)  # gDLL_animseq[19]
/* 1408 */ addiu  $a3, $zero, 0x78
/* 140C */ jalr   $t9
/* 1410 */ nop
/* 1414 */ lw     $gp, 0x44($sp)
/* 1418 */ sb     $s4, 0x5A($s0)
/* 141C */ b      .L146C
/* 1420 */ lbu    $v1, 0x98($s6)
.L1424:
/* 1424 */ bnel   $fp, $v0, .L1470
/* 1428 */ addiu  $s2, $s2, 0x1
/* 142C */ lw     $t4, 0x0($s5)
/* 1430 */ mov.s  $f12, $f22
/* 1434 */ mov.s  $f14, $f20
/* 1438 */ lw     $t5, 0x0($t4)
/* 143C */ lw     $t9, 0x28($t5)  # gDLL_minic[9]
/* 1440 */ jalr   $t9
/* 1444 */ nop
/* 1448 */ lw     $t6, 0x0($s5)
/* 144C */ lw     $gp, 0x44($sp)
/* 1450 */ or     $a0, $zero, $zero
/* 1454 */ lw     $t7, 0x0($t6)
/* 1458 */ lw     $t9, 0x20($t7)  # gDLL_minic[7]
/* 145C */ jalr   $t9
/* 1460 */ nop
/* 1464 */ lw     $gp, 0x44($sp)
/* 1468 */ lbu    $v1, 0x98($s6)
.L146C:
/* 146C */ addiu  $s2, $s2, 0x1
.L1470:
/* 1470 */ slt    $at, $s2, $v1
/* 1474 */ bnez   $at, .L13A0
/* 1478 */ addiu  $s3, $s3, 0x1
/* 147C */ sb     $zero, 0x62($s6)
.L1480:
/* 1480 */ or     $v0, $zero, $zero
/* 1484 */ lw     $ra, 0x4C($sp)
/* 1488 */ ldc1   $f20, 0x10($sp)
/* 148C */ ldc1   $f22, 0x18($sp)
/* 1490 */ lw     $s0, 0x24($sp)
/* 1494 */ lw     $s1, 0x28($sp)
/* 1498 */ lw     $s2, 0x2C($sp)
/* 149C */ lw     $s3, 0x30($sp)
/* 14A0 */ lw     $s4, 0x34($sp)
/* 14A4 */ lw     $s5, 0x38($sp)
/* 14A8 */ lw     $s6, 0x3C($sp)
/* 14AC */ lw     $s7, 0x40($sp)
/* 14B0 */ lw     $fp, 0x48($sp)
/* 14B4 */ jr     $ra
/* 14B8 */ addiu  $sp, $sp, 0x50

# set as 0xF4 of the sequence; takes over position and turn for flying on
glabel SB_Cloudrunner_seqMoveCallback
/* 14BC */ sw     $a1, 0x4($sp)
/* 14C0 */ sw     $a2, 0x8($sp)
/* 14C4 */ lw     $v0, 0xB8($a0)
/* 14C8 */ lwc1   $f4, 0xC($a0)
/* 14CC */ swc1   $f4, 0x38($v0)
/* 14D0 */ lwc1   $f6, 0x10($a0)
/* 14D4 */ swc1   $f6, 0x3C($v0)
/* 14D8 */ lwc1   $f8, 0x14($a0)
/* 14DC */ swc1   $f8, 0x40($v0)
/* 14E0 */ lh     $t6, 0x0($a0)
/* 14E4 */ addiu  $t7, $t6, -0x4000
/* 14E8 */ sh     $t7, 0x18($v0)
/* 14EC */ lh     $t8, 0x4($a0)
/* 14F0 */ sh     $t8, 0x1A($v0)
/* 14F4 */ jr     $ra
/* 14F8 */ nop

# export 7; gives the position 0x38-0x40, which the Galleon follows
# export 7
glabel SB_Cloudrunner_getFlightPosition
/* 14FC */ lw     $v0, 0xB8($a0)
/* 1500 */ lwc1   $f4, 0x38($v0)
/* 1504 */ swc1   $f4, 0x0($a1)
/* 1508 */ lwc1   $f6, 0x3C($v0)
/* 150C */ swc1   $f6, 0x0($a2)
/* 1510 */ lwc1   $f8, 0x40($v0)
/* 1514 */ swc1   $f8, 0x0($a3)
/* 1518 */ jr     $ra
/* 151C */ nop

# export 8; returns the effect DLL 0x1021, which the CloudBall starts
# export 8
glabel SB_Cloudrunner_getBallEffect
/* 1520 */ lw     $v1, 0xB8($a0)
/* 1524 */ lw     $v0, 0x8($v1)
/* 1528 */ jr     $ra
/* 152C */ nop

# export 9; returns 0x56 (0x7FFF at the start), an angle that the CloudBall compares
# export 9
glabel SB_Cloudrunner_getField56
/* 1530 */ lw     $v1, 0xB8($a0)
/* 1534 */ lh     $v0, 0x56($v1)
/* 1538 */ jr     $ra
/* 153C */ nop

# export 10; gives 0x5C and 0x60, by which the balls are shifted
# export 10
glabel SB_Cloudrunner_getSpeed
/* 1540 */ lw     $v0, 0xB8($a0)
/* 1544 */ lwc1   $f4, 0x5C($v0)
/* 1548 */ swc1   $f4, 0x0($a1)
/* 154C */ lwc1   $f6, 0x60($v0)
/* 1550 */ swc1   $f6, 0x0($a2)
/* 1554 */ jr     $ra
/* 1558 */ nop

# export 11; calls export 8 of the Galleon and returns the number of hits
# export 11
glabel SB_Cloudrunner_callShipExport8
/* 155C */ lui    $gp, 0x0
/* 1560 */ ori    $gp, $gp, 0x0
/* 1564 */ nop
/* 1568 */ addiu  $sp, $sp, -0x20
/* 156C */ sw     $ra, 0x1C($sp)
/* 1570 */ sw     $gp, 0x18($sp)
/* 1574 */ or     $a1, $a0, $zero
/* 1578 */ lw     $v0, 0xB8($a1)
/* 157C */ lw     $a0, 0x4($v0)
/* 1580 */ lw     $t6, 0x68($a0)
/* 1584 */ lw     $t7, 0x0($t6)
/* 1588 */ lw     $t9, 0x24($t7)
/* 158C */ jalr   $t9
/* 1590 */ nop
/* 1594 */ lw     $gp, 0x18($sp)
/* 1598 */ lw     $ra, 0x1C($sp)
/* 159C */ addiu  $sp, $sp, 0x20
/* 15A0 */ jr     $ra
/* 15A4 */ nop
/* 15A8 */ nop
/* 15AC */ nop

dll_rodata
ro_0:
    .word 0x3D1BA5E3  # 0.038f
jtbl_4:
    .gpword .L4FC
    .gpword .L770
    .gpword .L908
    .gpword .L918
    .gpword .L928
ro_18:
    .word 0x3C75C28F  # 0.015f
ro_1C:
    .word 0x364CCCCD  # 3.05176e-06f
ro_20:
    .word 0x3C54FDF4  # 0.013f
ro_24:
    .word 0x3E19999A  # 0.15f
ro_28:
    .word 0x3F733333  # 0.95f
ro_2C:
    .word 0x45C71000  # 6370f
ro_30:
    .word 0x3C23D70A  # 0.01f
ro_34:
    .word 0x3F4CCCCD  # 0.8f
ro_38:
    .word 0x40266666  # 2.6f
ro_3C:
    .word 0xC13CAC08  # -11.792f

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
