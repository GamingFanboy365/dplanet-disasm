# DLL 325 (id 0x8074): Trigger (objects: TriggerPoint, TriggerCylinder, TriggerPlane, TriggerArea, TriggerTime, TriggerButton, TriggerSetup, TriggerBits ... (9))
# text 0x2CF0, rodata 0x7E0, data 0x10, bss 0x10
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   Trigger_ctor
dll_dtor   Trigger_dtor
dll_export Trigger_setup  # 0
dll_export Trigger_control  # 1
dll_export Trigger_update  # 2
dll_export Trigger_print  # 3
dll_export Trigger_free  # 4
dll_export Trigger_getModelFlags  # 5
dll_export Trigger_getStateSize  # 6
dll_header_end

dll_got
got_import objAddToGroup, 0x10
got_import func_80023A00, 0x14
got_import bitTableGet, 0x18
got_import dllLoad, 0x1C
got_import objGetPlayer, 0x20
got_import func_8002394C, 0x24
got_import objFindNearestInGroup, 0x28
got_import gDLL_camcontrol, 0x2C
got_import D_8008C950, 0x30
got_import func_8001454C, 0x34
got_import objDelete, 0x38
got_import gDLL_amsfx, 0x3C
got_import dllFree, 0x40
got_import modelFreeInstance, 0x44
got_import objRemoveFromGroup, 0x48
got_import gDLL_gameplay, 0x4C
got_import objSendMessageInRange, 0x50
got_import gDLL_amseq, 0x54
got_import gDLL_amseq2, 0x58
got_import trackSetSky, 0x5C
got_import func_80041CA8, 0x60
got_import trackSetStars, 0x64
got_import gDLL_minic, 0x68
got_import gDLL_partfx_old, 0x6C
got_import footprintSetEnabled, 0x70
got_import func_8001EBD0, 0x74
got_import func_80041E24, 0x78
got_import envFxActionStart, 0x7C
got_import envLightFxStart, 0x80
got_import gDLL_animseq, 0x84
got_import objSetModelNo, 0x88
got_import bitTableSet, 0x8C
got_import func_80048498, 0x90
got_import func_80047374, 0x94
got_import func_800473BC, 0x98
got_import mapSetupGetList, 0x9C
got_import func_8003E960, 0xA0
got_import assetQueueAsync, 0xA4
got_import texFree, 0xA8
got_import modelLoadNow, 0xAC
got_import sqrtf, 0xB0
got_import gDLL_curves, 0xB4
got_import carrierFromWorld, 0xB8
got_import mtxfFromTransform, 0xBC
got_import mtxfTransformPoint, 0xC0
got_import sinCosF_A, 0xC4
got_import sinCosF_B, 0xC8
got_import objGetList, 0xCC
dll_gp_relocs
    .word Trigger_setup
    .word Trigger_control
    .word Trigger_free
    .word Trigger_runCommands
    .word Trigger_changeBit
    .word Trigger_toggleBitOfValue
    .word Trigger_loadTextures
    .word Trigger_freeTextures
    .word Trigger_initPoint
    .word Trigger_updatePoint
    .word Trigger_updateCylinder
    .word Trigger_initPlane
    .word Trigger_updatePlane
    .word Trigger_updateArea
    .word Trigger_isInArea
    .word Trigger_toLocal
    .word Trigger_runLinked
    .word Trigger_updateCurve
dll_data_relocs
dll_got_end

dll_text

glabel Trigger_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel Trigger_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel Trigger_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x48
/* 0028 */ sw     $s1, 0x18($sp)
/* 002C */ sw     $s0, 0x14($sp)
/* 0030 */ or     $s0, $a0, $zero
/* 0034 */ or     $s1, $a1, $zero
/* 0038 */ sw     $ra, 0x24($sp)
/* 003C */ sw     $gp, 0x20($sp)
/* 0040 */ sw     $s2, 0x1C($sp)
/* 0044 */ sw     $a2, 0x50($sp)
/* 0048 */ lw     $t9, GOT_objAddToGroup($gp)
/* 004C */ or     $a0, $s0, $zero
/* 0050 */ addiu  $a1, $zero, 0x2
/* 0054 */ jalr   $t9
/* 0058 */ nop
/* 005C */ lw     $gp, 0x20($sp)
/* 0060 */ or     $a0, $s0, $zero
/* 0064 */ addiu  $a1, $zero, 0x28
/* 0068 */ lw     $t9, GOT_func_80023A00($gp)
/* 006C */ jalr   $t9
/* 0070 */ nop
/* 0074 */ lh     $v0, 0x0($s1)
/* 0078 */ lw     $gp, 0x20($sp)
/* 007C */ lw     $s2, 0xB8($s0)
/* 0080 */ slti   $at, $v0, 0xF5
/* 0084 */ bnez   $at, .L9C
/* 0088 */ addiu  $at, $zero, 0x230
/* 008C */ beq    $v0, $at, .L128
/* 0090 */ nop
/* 0094 */ b      .L1AC
/* 0098 */ lh     $t2, 0x44($s1)
.L9C:
/* 009C */ slti   $at, $v0, 0x55
/* 00A0 */ bnez   $at, .LBC
/* 00A4 */ addiu  $t6, $v0, -0x4B
/* 00A8 */ addiu  $at, $zero, 0xF4
/* 00AC */ beq    $v0, $at, .L18C
/* 00B0 */ nop
/* 00B4 */ b      .L1AC
/* 00B8 */ lh     $t2, 0x44($s1)
.LBC:
/* 00BC */ sltiu  $at, $t6, 0xA
/* 00C0 */ beql   $at, $zero, .L1AC
/* 00C4 */ lh     $t2, 0x44($s1)
/* 00C8 */ lw     $at, GOT_ro($gp)
/* 00CC */ sll    $t6, $t6, 2
/* 00D0 */ addu   $at, $at, $t6
/* 00D4 */ lw     $t6, %lo(jtbl_680)($at)
/* 00D8 */ addu   $t6, $t6, $gp
/* 00DC */ jr     $t6
/* 00E0 */ nop
.LE4:
/* 00E4 */ lw     $t9, GOT_text($gp)
/* 00E8 */ or     $a0, $s0, $zero
/* 00EC */ or     $a1, $s1, $zero
/* 00F0 */ addiu  $t9, $t9, %lo(Trigger_initPoint)
/* 00F4 */ jalr   $t9
/* 00F8 */ nop
/* 00FC */ b      .L1A8
/* 0100 */ lw     $gp, 0x20($sp)
.L104:
/* 0104 */ lw     $t9, GOT_text($gp)
/* 0108 */ lh     $t7, 0x48($s1)
/* 010C */ or     $a0, $s0, $zero
/* 0110 */ addiu  $t9, $t9, %lo(Trigger_initPlane)
/* 0114 */ or     $a1, $s1, $zero
/* 0118 */ jalr   $t9
/* 011C */ sh     $t7, 0x5A($s2)
/* 0120 */ b      .L1A8
/* 0124 */ lw     $gp, 0x20($sp)
.L128:
/* 0128 */ lw     $t9, GOT_text($gp)
/* 012C */ or     $a0, $s0, $zero
/* 0130 */ or     $a1, $s1, $zero
/* 0134 */ addiu  $t9, $t9, %lo(Trigger_initCylinder)
/* 0138 */ jalr   $t9
/* 013C */ nop
/* 0140 */ b      .L1A8
/* 0144 */ lw     $gp, 0x20($sp)
.L148:
/* 0148 */ lw     $t9, GOT_text($gp)
/* 014C */ or     $a0, $s0, $zero
/* 0150 */ or     $a1, $s1, $zero
/* 0154 */ addiu  $t9, $t9, %lo(Trigger_initArea)
/* 0158 */ jalr   $t9
/* 015C */ nop
/* 0160 */ b      .L1A8
/* 0164 */ lw     $gp, 0x20($sp)
.L168:
/* 0168 */ lh     $t8, 0x48($s1)
/* 016C */ sh     $t8, 0x5A($s2)
/* 0170 */ lh     $t9, 0x4A($s1)
/* 0174 */ sh     $t9, 0x5C($s2)
/* 0178 */ lh     $t0, 0x4C($s1)
/* 017C */ sh     $t0, 0x5E($s2)
/* 0180 */ lh     $t1, 0x4E($s1)
/* 0184 */ b      .L1A8
/* 0188 */ sh     $t1, 0x60($s2)
.L18C:
/* 018C */ lw     $t9, GOT_text($gp)
/* 0190 */ or     $a0, $s0, $zero
/* 0194 */ or     $a1, $s1, $zero
/* 0198 */ addiu  $t9, $t9, %lo(Trigger_emptyInitCurve)
/* 019C */ jalr   $t9
/* 01A0 */ nop
/* 01A4 */ lw     $gp, 0x20($sp)
.L1A8:
/* 01A8 */ lh     $t2, 0x44($s1)
.L1AC:
/* 01AC */ sh     $t2, 0x58($s2)
/* 01B0 */ lw     $t9, GOT_bitTableGet($gp)
/* 01B4 */ lh     $a0, 0x58($s2)
/* 01B8 */ jalr   $t9
/* 01BC */ nop
/* 01C0 */ lw     $gp, 0x20($sp)
/* 01C4 */ or     $s0, $v0, $zero
/* 01C8 */ addiu  $a2, $s1, 0x18
/* 01CC */ or     $a3, $zero, $zero
/* 01D0 */ or     $v1, $s2, $zero
.L1D4:
/* 01D4 */ sw     $zero, 0x64($v1)
/* 01D8 */ sw     $zero, 0x84($v1)
/* 01DC */ lbu    $t3, 0x1($a2)
/* 01E0 */ addiu  $at, $zero, 0x19
/* 01E4 */ bnel   $t3, $at, .L23C
/* 01E8 */ addiu  $a3, $a3, 0x4
/* 01EC */ lbu    $s0, 0x2($a2)
/* 01F0 */ lw     $t4, 0x50($sp)
/* 01F4 */ addiu  $s0, $s0, 0x51
/* 01F8 */ slti   $at, $s0, 0x54
/* 01FC */ beql   $at, $zero, .L23C
/* 0200 */ addiu  $a3, $a3, 0x4
/* 0204 */ bnez   $t4, .L238
/* 0208 */ andi   $a0, $s0, 0xFFFF
/* 020C */ lw     $t9, GOT_dllLoad($gp)
/* 0210 */ or     $a1, $zero, $zero
/* 0214 */ sw     $v1, 0x2C($sp)
/* 0218 */ sw     $a2, 0x38($sp)
/* 021C */ jalr   $t9
/* 0220 */ sw     $a3, 0x30($sp)
/* 0224 */ lw     $v1, 0x2C($sp)
/* 0228 */ lw     $gp, 0x20($sp)
/* 022C */ lw     $a2, 0x38($sp)
/* 0230 */ lw     $a3, 0x30($sp)
/* 0234 */ sw     $v0, 0x84($v1)
.L238:
/* 0238 */ addiu  $a3, $a3, 0x4
.L23C:
/* 023C */ addiu  $at, $zero, 0x20
/* 0240 */ addiu  $v1, $v1, 0x4
/* 0244 */ bne    $a3, $at, .L1D4
/* 0248 */ addiu  $a2, $a2, 0x4
/* 024C */ addiu  $at, $zero, 0x1
/* 0250 */ bnel   $s0, $at, .L268
/* 0254 */ lbu    $t7, 0x0($s2)
/* 0258 */ lbu    $t5, 0x0($s2)
/* 025C */ ori    $t6, $t5, 0x4
/* 0260 */ sb     $t6, 0x0($s2)
/* 0264 */ lbu    $t7, 0x0($s2)
.L268:
/* 0268 */ ori    $t8, $t7, 0x40
/* 026C */ sb     $t8, 0x0($s2)
/* 0270 */ lw     $ra, 0x24($sp)
/* 0274 */ lw     $s0, 0x14($sp)
/* 0278 */ lw     $s1, 0x18($sp)
/* 027C */ lw     $s2, 0x1C($sp)
/* 0280 */ jr     $ra
/* 0284 */ addiu  $sp, $sp, 0x48

# export 1
glabel Trigger_control
/* 0288 */ lui    $gp, 0x0
/* 028C */ ori    $gp, $gp, 0x0
/* 0290 */ nop
/* 0294 */ addiu  $sp, $sp, -0x58
/* 0298 */ sw     $ra, 0x1C($sp)
/* 029C */ sw     $gp, 0x18($sp)
/* 02A0 */ lw     $t0, 0xB8($a0)
/* 02A4 */ lw     $t6, 0x4C($a0)
/* 02A8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 02AC */ lui    $at, 0x4348
/* 02B0 */ mtc1   $at, $f4
/* 02B4 */ sw     $a0, 0x58($sp)
/* 02B8 */ sw     $t0, 0x54($sp)
/* 02BC */ sw     $t6, 0x50($sp)
/* 02C0 */ jalr   $t9
/* 02C4 */ swc1   $f4, 0x30($sp)
/* 02C8 */ lw     $gp, 0x18($sp)
/* 02CC */ lw     $t0, 0x54($sp)
/* 02D0 */ beqz   $v0, .L304
/* 02D4 */ sw     $v0, 0x4C($sp)
/* 02D8 */ sw     $t0, 0x54($sp)
/* 02DC */ lw     $t8, 0x68($v0)
/* 02E0 */ or     $a0, $v0, $zero
/* 02E4 */ lw     $t9, 0x0($t8)
/* 02E8 */ lw     $t9, 0x20($t9)
/* 02EC */ jalr   $t9
/* 02F0 */ nop
/* 02F4 */ lw     $gp, 0x18($sp)
/* 02F8 */ beqz   $v0, .L304
/* 02FC */ lw     $t0, 0x54($sp)
/* 0300 */ sw     $v0, 0x4C($sp)
.L304:
/* 0304 */ lw     $t9, GOT_func_8002394C($gp)
/* 0308 */ sw     $t0, 0x54($sp)
/* 030C */ jalr   $t9
/* 0310 */ nop
/* 0314 */ lw     $t2, 0x4C($sp)
/* 0318 */ lw     $gp, 0x18($sp)
/* 031C */ lw     $t0, 0x54($sp)
/* 0320 */ bnel   $t2, $zero, .L334
/* 0324 */ lbu    $t3, 0x0($t0)
/* 0328 */ beql   $v0, $zero, .L7C8
/* 032C */ lw     $ra, 0x1C($sp)
/* 0330 */ lbu    $t3, 0x0($t0)
.L334:
/* 0334 */ lw     $a0, 0x58($sp)
/* 0338 */ lw     $a1, 0x4C($sp)
/* 033C */ andi   $t4, $t3, 0x4
/* 0340 */ beqz   $t4, .L380
/* 0344 */ lw     $t1, 0x50($sp)
/* 0348 */ lw     $t9, GOT_text($gp)
/* 034C */ addiu  $a2, $zero, 0x1
/* 0350 */ or     $a3, $zero, $zero
/* 0354 */ addiu  $t9, $t9, %lo(Trigger_runCommands)
/* 0358 */ jalr   $t9
/* 035C */ sw     $t0, 0x54($sp)
/* 0360 */ lw     $t0, 0x54($sp)
/* 0364 */ lw     $gp, 0x18($sp)
/* 0368 */ lbu    $t5, 0x0($t0)
/* 036C */ andi   $t7, $t5, 0xFFFB
/* 0370 */ ori    $t8, $t7, 0x1
/* 0374 */ sb     $t7, 0x0($t0)
/* 0378 */ b      .L7C4
/* 037C */ sb     $t8, 0x0($t0)
.L380:
/* 0380 */ lbu    $a0, 0x43($t1)
/* 0384 */ addiu  $a3, $zero, 0x1
/* 0388 */ lw     $a1, 0x58($sp)
/* 038C */ slti   $at, $a0, 0x3
/* 0390 */ bnez   $at, .L3CC
/* 0394 */ nop
/* 0398 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 039C */ addiu  $a2, $sp, 0x30
/* 03A0 */ sw     $a3, 0x34($sp)
/* 03A4 */ jalr   $t9
/* 03A8 */ sw     $t0, 0x54($sp)
/* 03AC */ lw     $gp, 0x18($sp)
/* 03B0 */ lw     $a3, 0x34($sp)
/* 03B4 */ lw     $t0, 0x54($sp)
/* 03B8 */ bnez   $v0, .L3C4
/* 03BC */ or     $a1, $v0, $zero
/* 03C0 */ or     $a3, $zero, $zero
.L3C4:
/* 03C4 */ b      .L444
/* 03C8 */ lw     $t1, 0x50($sp)
.L3CC:
/* 03CC */ beqz   $a0, .L3EC
/* 03D0 */ addiu  $at, $zero, 0x1
/* 03D4 */ beq    $a0, $at, .L400
/* 03D8 */ addiu  $at, $zero, 0x2
/* 03DC */ beq    $a0, $at, .L410
/* 03E0 */ nop
/* 03E4 */ b      .L444
/* 03E8 */ lw     $a1, 0x40($sp)
.L3EC:
/* 03EC */ lw     $t9, 0x4C($sp)
/* 03F0 */ bnez   $t9, .L444
/* 03F4 */ or     $a1, $t9, $zero
/* 03F8 */ b      .L444
/* 03FC */ or     $a3, $zero, $zero
.L400:
/* 0400 */ bnez   $v0, .L444
/* 0404 */ or     $a1, $v0, $zero
/* 0408 */ b      .L444
/* 040C */ or     $a3, $zero, $zero
.L410:
/* 0410 */ lw     $t2, GOT_gDLL_camcontrol($gp)
/* 0414 */ sw     $a3, 0x34($sp)
/* 0418 */ sw     $t0, 0x54($sp)
/* 041C */ lw     $t2, 0x0($t2)
/* 0420 */ lw     $t3, 0x0($t2)
/* 0424 */ lw     $t9, 0xC($t3)  # gDLL_camcontrol[2]
/* 0428 */ jalr   $t9
/* 042C */ nop
/* 0430 */ lw     $gp, 0x18($sp)
/* 0434 */ lw     $a3, 0x34($sp)
/* 0438 */ lw     $t0, 0x54($sp)
/* 043C */ or     $a1, $v0, $zero
/* 0440 */ lw     $t1, 0x50($sp)
.L444:
/* 0444 */ beql   $a3, $zero, .L554
/* 0448 */ lh     $v1, 0x0($t1)
/* 044C */ lbu    $t4, 0x0($t0)
/* 0450 */ andi   $t5, $t4, 0x40
/* 0454 */ beql   $t5, $zero, .L4E0
/* 0458 */ lwc1   $f16, 0x2C($t0)
/* 045C */ lbu    $v1, 0x43($t1)
/* 0460 */ addiu  $at, $zero, 0x1
/* 0464 */ beql   $v1, $zero, .L4B8
/* 0468 */ lwc1   $f6, 0x8C($a1)
/* 046C */ beq    $v1, $at, .L4B4
/* 0470 */ addiu  $at, $zero, 0x2
/* 0474 */ beql   $v1, $at, .L49C
/* 0478 */ lwc1   $f16, 0xC($a1)
/* 047C */ lwc1   $f6, 0x80($a1)
/* 0480 */ swc1   $f6, 0x20($t0)
/* 0484 */ lwc1   $f8, 0x84($a1)
/* 0488 */ swc1   $f8, 0x24($t0)
/* 048C */ lwc1   $f10, 0x88($a1)
/* 0490 */ b      .L4CC
/* 0494 */ swc1   $f10, 0x28($t0)
/* 0498 */ lwc1   $f16, 0xC($a1)
.L49C:
/* 049C */ swc1   $f16, 0x20($t0)
/* 04A0 */ lwc1   $f18, 0x10($a1)
/* 04A4 */ swc1   $f18, 0x24($t0)
/* 04A8 */ lwc1   $f4, 0x14($a1)
/* 04AC */ b      .L4CC
/* 04B0 */ swc1   $f4, 0x28($t0)
.L4B4:
/* 04B4 */ lwc1   $f6, 0x8C($a1)
.L4B8:
/* 04B8 */ swc1   $f6, 0x20($t0)
/* 04BC */ lwc1   $f8, 0x90($a1)
/* 04C0 */ swc1   $f8, 0x24($t0)
/* 04C4 */ lwc1   $f10, 0x94($a1)
/* 04C8 */ swc1   $f10, 0x28($t0)
.L4CC:
/* 04CC */ lbu    $t6, 0x0($t0)
/* 04D0 */ andi   $t7, $t6, 0xFFBF
/* 04D4 */ b      .L4F4
/* 04D8 */ sb     $t7, 0x0($t0)
/* 04DC */ lwc1   $f16, 0x2C($t0)
.L4E0:
/* 04E0 */ lwc1   $f18, 0x30($t0)
/* 04E4 */ lwc1   $f4, 0x34($t0)
/* 04E8 */ swc1   $f16, 0x20($t0)
/* 04EC */ swc1   $f18, 0x24($t0)
/* 04F0 */ swc1   $f4, 0x28($t0)
.L4F4:
/* 04F4 */ lbu    $v1, 0x43($t1)
/* 04F8 */ addiu  $at, $zero, 0x1
/* 04FC */ beql   $v1, $zero, .L520
/* 0500 */ lwc1   $f6, 0x18($a1)
/* 0504 */ beq    $v1, $at, .L51C
/* 0508 */ addiu  $at, $zero, 0x2
/* 050C */ beql   $v1, $at, .L53C
/* 0510 */ lwc1   $f16, 0xC($a1)
/* 0514 */ b      .L53C
/* 0518 */ lwc1   $f16, 0xC($a1)
.L51C:
/* 051C */ lwc1   $f6, 0x18($a1)
.L520:
/* 0520 */ swc1   $f6, 0x2C($t0)
/* 0524 */ lwc1   $f8, 0x1C($a1)
/* 0528 */ swc1   $f8, 0x30($t0)
/* 052C */ lwc1   $f10, 0x20($a1)
/* 0530 */ b      .L550
/* 0534 */ swc1   $f10, 0x34($t0)
/* 0538 */ lwc1   $f16, 0xC($a1)
.L53C:
/* 053C */ swc1   $f16, 0x2C($t0)
/* 0540 */ lwc1   $f18, 0x10($a1)
/* 0544 */ swc1   $f18, 0x30($t0)
/* 0548 */ lwc1   $f4, 0x14($a1)
/* 054C */ swc1   $f4, 0x34($t0)
.L550:
/* 0550 */ lh     $v1, 0x0($t1)
.L554:
/* 0554 */ slti   $at, $v1, 0xF5
/* 0558 */ bnez   $at, .L570
/* 055C */ addiu  $at, $zero, 0x230
/* 0560 */ beq    $v1, $at, .L5DC
/* 0564 */ nop
/* 0568 */ b      .L7C8
/* 056C */ lw     $ra, 0x1C($sp)
.L570:
/* 0570 */ slti   $at, $v1, 0x55
/* 0574 */ bnez   $at, .L590
/* 0578 */ addiu  $t8, $v1, -0x4B
/* 057C */ addiu  $at, $zero, 0xF4
/* 0580 */ beq    $v1, $at, .L7A4
/* 0584 */ nop
/* 0588 */ b      .L7C8
/* 058C */ lw     $ra, 0x1C($sp)
.L590:
/* 0590 */ sltiu  $at, $t8, 0xA
/* 0594 */ beql   $at, $zero, .L7C8
/* 0598 */ lw     $ra, 0x1C($sp)
/* 059C */ lw     $at, GOT_ro($gp)
/* 05A0 */ sll    $t8, $t8, 2
/* 05A4 */ addu   $at, $at, $t8
/* 05A8 */ lw     $t8, %lo(jtbl_6A8)($at)
/* 05AC */ addu   $t8, $t8, $gp
/* 05B0 */ jr     $t8
/* 05B4 */ nop
.L5B8:
/* 05B8 */ beql   $a3, $zero, .L7C8
/* 05BC */ lw     $ra, 0x1C($sp)
/* 05C0 */ lw     $t9, GOT_text($gp)
/* 05C4 */ lw     $a0, 0x58($sp)
/* 05C8 */ addiu  $t9, $t9, %lo(Trigger_updatePoint)
/* 05CC */ jalr   $t9
/* 05D0 */ nop
/* 05D4 */ b      .L7C4
/* 05D8 */ lw     $gp, 0x18($sp)
.L5DC:
/* 05DC */ beql   $a3, $zero, .L7C8
/* 05E0 */ lw     $ra, 0x1C($sp)
/* 05E4 */ lw     $t9, GOT_text($gp)
/* 05E8 */ lw     $a0, 0x58($sp)
/* 05EC */ addiu  $t9, $t9, %lo(Trigger_updateCylinder)
/* 05F0 */ jalr   $t9
/* 05F4 */ nop
/* 05F8 */ b      .L7C4
/* 05FC */ lw     $gp, 0x18($sp)
.L600:
/* 0600 */ lh     $a0, 0x5A($t0)
/* 0604 */ addiu  $a2, $zero, 0x1
/* 0608 */ bltz   $a0, .L63C
/* 060C */ nop
/* 0610 */ lw     $t9, GOT_bitTableGet($gp)
/* 0614 */ sw     $a1, 0x40($sp)
/* 0618 */ sw     $a2, 0x38($sp)
/* 061C */ jalr   $t9
/* 0620 */ sw     $a3, 0x34($sp)
/* 0624 */ lw     $gp, 0x18($sp)
/* 0628 */ lw     $a1, 0x40($sp)
/* 062C */ lw     $a2, 0x38($sp)
/* 0630 */ bnez   $v0, .L63C
/* 0634 */ lw     $a3, 0x34($sp)
/* 0638 */ or     $a2, $zero, $zero
.L63C:
/* 063C */ beql   $a2, $zero, .L7C8
/* 0640 */ lw     $ra, 0x1C($sp)
/* 0644 */ beql   $a3, $zero, .L7C8
/* 0648 */ lw     $ra, 0x1C($sp)
/* 064C */ lw     $t9, GOT_text($gp)
/* 0650 */ lw     $a0, 0x58($sp)
/* 0654 */ addiu  $t9, $t9, %lo(Trigger_updatePlane)
/* 0658 */ jalr   $t9
/* 065C */ nop
/* 0660 */ b      .L7C4
/* 0664 */ lw     $gp, 0x18($sp)
.L668:
/* 0668 */ lw     $t3, GOT_D_8008C950($gp)
/* 066C */ lw     $t2, 0xC($t0)
/* 0670 */ lbu    $t3, 0x0($t3)
/* 0674 */ addu   $t9, $t2, $t3
/* 0678 */ sw     $t9, 0xC($t0)
/* 067C */ lhu    $t5, 0x46($t1)
/* 0680 */ lw     $a0, 0x58($sp)
/* 0684 */ sltu   $at, $t9, $t5
/* 0688 */ bnel   $at, $zero, .L7C8
/* 068C */ lw     $ra, 0x1C($sp)
/* 0690 */ lw     $t9, GOT_text($gp)
/* 0694 */ or     $a1, $zero, $zero
/* 0698 */ addiu  $a2, $zero, 0x1
/* 069C */ addiu  $t9, $t9, %lo(Trigger_runCommands)
/* 06A0 */ jalr   $t9
/* 06A4 */ or     $a3, $zero, $zero
/* 06A8 */ b      .L7C4
/* 06AC */ lw     $gp, 0x18($sp)
.L6B0:
/* 06B0 */ beql   $a3, $zero, .L7C8
/* 06B4 */ lw     $ra, 0x1C($sp)
/* 06B8 */ lw     $t9, GOT_text($gp)
/* 06BC */ lw     $a0, 0x58($sp)
/* 06C0 */ addiu  $t9, $t9, %lo(Trigger_updateArea)
/* 06C4 */ jalr   $t9
/* 06C8 */ nop
/* 06CC */ b      .L7C4
/* 06D0 */ lw     $gp, 0x18($sp)
.L6D4:
/* 06D4 */ lw     $t9, GOT_text($gp)
/* 06D8 */ lw     $a0, 0x58($sp)
/* 06DC */ lw     $a1, 0x4C($sp)
/* 06E0 */ addiu  $t9, $t9, %lo(Trigger_runCommands)
/* 06E4 */ addiu  $a2, $zero, 0x1
/* 06E8 */ jalr   $t9
/* 06EC */ or     $a3, $zero, $zero
/* 06F0 */ lw     $gp, 0x18($sp)
/* 06F4 */ lw     $t9, GOT_func_8001454C($gp)
/* 06F8 */ jalr   $t9
/* 06FC */ nop
/* 0700 */ beqz   $v0, .L7C4
/* 0704 */ lw     $gp, 0x18($sp)
/* 0708 */ lw     $t9, GOT_objDelete($gp)
/* 070C */ lw     $a0, 0x58($sp)
/* 0710 */ jalr   $t9
/* 0714 */ nop
/* 0718 */ b      .L7C4
/* 071C */ lw     $gp, 0x18($sp)
.L720:
/* 0720 */ sll    $v1, $zero, 1
/* 0724 */ addiu  $a2, $zero, 0x1
/* 0728 */ addu   $a1, $t0, $v1
/* 072C */ lh     $a0, 0x5A($a1)
.L730:
/* 0730 */ bltzl  $a0, .L768
/* 0734 */ addiu  $v1, $v1, 0x2
/* 0738 */ lw     $t9, GOT_bitTableGet($gp)
/* 073C */ sw     $v1, 0x28($sp)
/* 0740 */ sw     $a1, 0x24($sp)
/* 0744 */ jalr   $t9
/* 0748 */ sw     $a2, 0x38($sp)
/* 074C */ lw     $gp, 0x18($sp)
/* 0750 */ lw     $v1, 0x28($sp)
/* 0754 */ lw     $a1, 0x24($sp)
/* 0758 */ bnez   $v0, .L764
/* 075C */ lw     $a2, 0x38($sp)
/* 0760 */ or     $a2, $zero, $zero
.L764:
/* 0764 */ addiu  $v1, $v1, 0x2
.L768:
/* 0768 */ slti   $at, $v1, 0x8
/* 076C */ beqz   $at, .L77C
/* 0770 */ addiu  $a1, $a1, 0x2
/* 0774 */ bnel   $a2, $zero, .L730
/* 0778 */ lh     $a0, 0x5A($a1)
.L77C:
/* 077C */ beqz   $a2, .L7C4
/* 0780 */ lw     $a0, 0x58($sp)
/* 0784 */ lw     $t9, GOT_text($gp)
/* 0788 */ lw     $a1, 0x4C($sp)
/* 078C */ addiu  $a2, $zero, 0x1
/* 0790 */ addiu  $t9, $t9, %lo(Trigger_runCommands)
/* 0794 */ jalr   $t9
/* 0798 */ or     $a3, $zero, $zero
/* 079C */ b      .L7C4
/* 07A0 */ lw     $gp, 0x18($sp)
.L7A4:
/* 07A4 */ beql   $a3, $zero, .L7C8
/* 07A8 */ lw     $ra, 0x1C($sp)
/* 07AC */ lw     $t9, GOT_text($gp)
/* 07B0 */ lw     $a0, 0x58($sp)
/* 07B4 */ addiu  $t9, $t9, %lo(Trigger_updateCurve)
/* 07B8 */ jalr   $t9
/* 07BC */ nop
/* 07C0 */ lw     $gp, 0x18($sp)
.L7C4:
/* 07C4 */ lw     $ra, 0x1C($sp)
.L7C8:
/* 07C8 */ addiu  $sp, $sp, 0x58
/* 07CC */ jr     $ra
/* 07D0 */ nop

# export 2
glabel Trigger_update
/* 07D4 */ sw     $a0, 0x0($sp)
/* 07D8 */ jr     $ra
/* 07DC */ nop

# export 3
glabel Trigger_print
/* 07E0 */ sw     $a0, 0x0($sp)
/* 07E4 */ sw     $a1, 0x4($sp)
/* 07E8 */ sw     $a2, 0x8($sp)
/* 07EC */ sw     $a3, 0xC($sp)
/* 07F0 */ jr     $ra
/* 07F4 */ nop

# export 4
glabel Trigger_free
/* 07F8 */ lui    $gp, 0x0
/* 07FC */ ori    $gp, $gp, 0x0
/* 0800 */ nop
/* 0804 */ addiu  $sp, $sp, -0x38
/* 0808 */ sw     $ra, 0x2C($sp)
/* 080C */ sw     $gp, 0x28($sp)
/* 0810 */ sw     $s3, 0x24($sp)
/* 0814 */ sw     $s2, 0x20($sp)
/* 0818 */ sw     $s1, 0x1C($sp)
/* 081C */ sw     $s0, 0x18($sp)
/* 0820 */ sw     $a0, 0x38($sp)
/* 0824 */ sw     $a1, 0x3C($sp)
/* 0828 */ lw     $t6, 0x38($sp)
/* 082C */ or     $s1, $zero, $zero
/* 0830 */ lw     $s3, GOT_gDLL_amsfx($gp)
/* 0834 */ lw     $t7, 0x4C($t6)
/* 0838 */ sw     $t7, 0x34($sp)
/* 083C */ lw     $s2, 0xB8($t6)
.L840:
/* 0840 */ sll    $t8, $s1, 2
/* 0844 */ addu   $s0, $s2, $t8
/* 0848 */ lw     $a0, 0x64($s0)
/* 084C */ beql   $a0, $zero, .L870
/* 0850 */ lw     $a0, 0x84($s0)
/* 0854 */ lw     $t9, 0x0($s3)
/* 0858 */ lw     $t0, 0x0($t9)
/* 085C */ lw     $t9, 0x1C($t0)  # gDLL_amsfx[6]
/* 0860 */ jalr   $t9
/* 0864 */ nop
/* 0868 */ lw     $gp, 0x28($sp)
/* 086C */ lw     $a0, 0x84($s0)
.L870:
/* 0870 */ beql   $a0, $zero, .L88C
/* 0874 */ addiu  $s1, $s1, 0x1
/* 0878 */ lw     $t9, GOT_dllFree($gp)
/* 087C */ jalr   $t9
/* 0880 */ nop
/* 0884 */ lw     $gp, 0x28($sp)
/* 0888 */ addiu  $s1, $s1, 0x1
.L88C:
/* 088C */ andi   $t1, $s1, 0xFF
/* 0890 */ slti   $at, $t1, 0x8
/* 0894 */ or     $s1, $t1, $zero
/* 0898 */ sw     $zero, 0x64($s0)
/* 089C */ bnez   $at, .L840
/* 08A0 */ sw     $zero, 0x84($s0)
/* 08A4 */ lw     $t2, 0x34($sp)
/* 08A8 */ addiu  $at, $zero, 0x4B
/* 08AC */ lh     $v0, 0x0($t2)
/* 08B0 */ beq    $v0, $at, .L8C8
/* 08B4 */ addiu  $at, $zero, 0x4C
/* 08B8 */ beq    $v0, $at, .L914
/* 08BC */ addiu  $at, $zero, 0x4F
/* 08C0 */ bne    $v0, $at, .L95C
/* 08C4 */ nop
.L8C8:
/* 08C8 */ lw     $s0, GOT_data($gp)
/* 08CC */ addiu  $s0, $s0, %lo(data_0)
/* 08D0 */ lw     $a0, 0x0($s0)
/* 08D4 */ beqz   $a0, .L95C
/* 08D8 */ nop
/* 08DC */ lw     $v0, GOT_bss($gp)
/* 08E0 */ addiu  $v0, $v0, %lo(bss_0)
/* 08E4 */ lh     $t3, 0x0($v0)
/* 08E8 */ addiu  $t4, $t3, -0x1
/* 08EC */ sh     $t4, 0x0($v0)
/* 08F0 */ lh     $t5, 0x0($v0)
/* 08F4 */ bnez   $t5, .L95C
/* 08F8 */ nop
/* 08FC */ lw     $t9, GOT_modelFreeInstance($gp)
/* 0900 */ jalr   $t9
/* 0904 */ nop
/* 0908 */ lw     $gp, 0x28($sp)
/* 090C */ b      .L95C
/* 0910 */ sw     $zero, 0x0($s0)
.L914:
/* 0914 */ lw     $s0, GOT_data($gp)
/* 0918 */ addiu  $s0, $s0, %lo(data_4)
/* 091C */ lw     $a0, 0x0($s0)
/* 0920 */ beqz   $a0, .L95C
/* 0924 */ nop
/* 0928 */ lw     $v0, GOT_bss($gp)
/* 092C */ addiu  $v0, $v0, %lo(bss_2)
/* 0930 */ lh     $t7, 0x0($v0)
/* 0934 */ addiu  $t6, $t7, -0x1
/* 0938 */ sh     $t6, 0x0($v0)
/* 093C */ lh     $t8, 0x0($v0)
/* 0940 */ bnez   $t8, .L95C
/* 0944 */ nop
/* 0948 */ lw     $t9, GOT_modelFreeInstance($gp)
/* 094C */ jalr   $t9
/* 0950 */ nop
/* 0954 */ lw     $gp, 0x28($sp)
/* 0958 */ sw     $zero, 0x0($s0)
.L95C:
/* 095C */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 0960 */ lw     $a0, 0x38($sp)
/* 0964 */ addiu  $a1, $zero, 0x2
/* 0968 */ jalr   $t9
/* 096C */ nop
/* 0970 */ lw     $gp, 0x28($sp)
/* 0974 */ lw     $ra, 0x2C($sp)
/* 0978 */ lw     $s0, 0x18($sp)
/* 097C */ lw     $s1, 0x1C($sp)
/* 0980 */ lw     $s2, 0x20($sp)
/* 0984 */ lw     $s3, 0x24($sp)
/* 0988 */ jr     $ra
/* 098C */ addiu  $sp, $sp, 0x38

# export 5
glabel Trigger_getModelFlags
/* 0990 */ sw     $a0, 0x0($sp)
/* 0994 */ or     $v0, $zero, $zero
/* 0998 */ jr     $ra
/* 099C */ nop

# export 6
glabel Trigger_getStateSize
/* 09A0 */ sw     $a0, 0x0($sp)
/* 09A4 */ sw     $a1, 0x4($sp)
/* 09A8 */ addiu  $v0, $zero, 0xA4
/* 09AC */ jr     $ra
/* 09B0 */ nop

# runs up to eight commands by enter (1), leave (-1), inside (2) or outside (-2) and their flags
glabel Trigger_runCommands
/* 09B4 */ lui    $gp, 0x0
/* 09B8 */ ori    $gp, $gp, 0x0
/* 09BC */ nop
/* 09C0 */ addiu  $sp, $sp, -0x78
/* 09C4 */ sw     $s3, 0x28($sp)
/* 09C8 */ sll    $s3, $a2, 24
/* 09CC */ sra    $t6, $s3, 24
/* 09D0 */ sw     $s1, 0x20($sp)
/* 09D4 */ or     $s1, $a0, $zero
/* 09D8 */ or     $s3, $t6, $zero
/* 09DC */ sw     $ra, 0x34($sp)
/* 09E0 */ sw     $gp, 0x30($sp)
/* 09E4 */ sw     $s4, 0x2C($sp)
/* 09E8 */ sw     $s2, 0x24($sp)
/* 09EC */ sw     $s0, 0x1C($sp)
/* 09F0 */ sw     $a1, 0x7C($sp)
/* 09F4 */ sw     $a2, 0x80($sp)
/* 09F8 */ sw     $a3, 0x84($sp)
/* 09FC */ lw     $t7, 0xB8($s1)
/* 0A00 */ or     $s4, $zero, $zero
/* 0A04 */ lw     $s2, GOT_gDLL_gameplay($gp)
/* 0A08 */ sw     $t7, 0x70($sp)
/* 0A0C */ lw     $t8, 0x4C($s1)
/* 0A10 */ sw     $t8, 0x74($sp)
/* 0A14 */ addiu  $s0, $t8, 0x18
.LA18:
/* 0A18 */ lbu    $a0, 0x1($s0)
/* 0A1C */ beql   $a0, $zero, .L16DC
/* 0A20 */ addiu  $s4, $s4, 0x1
/* 0A24 */ lw     $t9, 0x70($sp)
/* 0A28 */ lbu    $v1, 0x0($t9)
/* 0A2C */ andi   $t0, $v1, 0x4
/* 0A30 */ beql   $t0, $zero, .LA4C
/* 0A34 */ lbu    $v0, 0x0($s0)
/* 0A38 */ lbu    $t1, 0x0($s0)
/* 0A3C */ andi   $t2, $t1, 0x20
/* 0A40 */ beql   $t2, $zero, .L16DC
/* 0A44 */ addiu  $s4, $s4, 0x1
/* 0A48 */ lbu    $v0, 0x0($s0)
.LA4C:
/* 0A4C */ addiu  $at, $zero, 0x1
/* 0A50 */ andi   $t3, $v0, 0x10
/* 0A54 */ bnez   $t3, .LAB4
/* 0A58 */ andi   $t0, $v0, 0x1
/* 0A5C */ bne    $s3, $at, .LA84
/* 0A60 */ andi   $t4, $v0, 0x1
/* 0A64 */ beqz   $t4, .L16D8
/* 0A68 */ andi   $t5, $v1, 0x1
/* 0A6C */ beqz   $t5, .LAD8
/* 0A70 */ andi   $t6, $v0, 0x4
/* 0A74 */ bnel   $t6, $zero, .LADC
/* 0A78 */ addiu  $t2, $a0, -0x1
/* 0A7C */ b      .L16DC
/* 0A80 */ addiu  $s4, $s4, 0x1
.LA84:
/* 0A84 */ addiu  $at, $zero, -0x1
/* 0A88 */ bne    $s3, $at, .L16D8
/* 0A8C */ andi   $t7, $v0, 0x2
/* 0A90 */ beqz   $t7, .L16D8
/* 0A94 */ andi   $t8, $v1, 0x2
/* 0A98 */ beql   $t8, $zero, .LADC
/* 0A9C */ addiu  $t2, $a0, -0x1
/* 0AA0 */ andi   $t9, $v0, 0x8
/* 0AA4 */ bnel   $t9, $zero, .LADC
/* 0AA8 */ addiu  $t2, $a0, -0x1
/* 0AAC */ b      .L16DC
/* 0AB0 */ addiu  $s4, $s4, 0x1
.LAB4:
/* 0AB4 */ beqz   $t0, .LACC
/* 0AB8 */ andi   $t1, $v0, 0x2
/* 0ABC */ bgezl  $s3, .LADC
/* 0AC0 */ addiu  $t2, $a0, -0x1
/* 0AC4 */ b      .L16DC
/* 0AC8 */ addiu  $s4, $s4, 0x1
.LACC:
/* 0ACC */ beql   $t1, $zero, .LADC
/* 0AD0 */ addiu  $t2, $a0, -0x1
/* 0AD4 */ bgtz   $s3, .L16D8
.LAD8:
/* 0AD8 */ addiu  $t2, $a0, -0x1
.LADC:
/* 0ADC */ sltiu  $at, $t2, 0x26
/* 0AE0 */ beql   $at, $zero, .L16DC
/* 0AE4 */ addiu  $s4, $s4, 0x1
/* 0AE8 */ lw     $at, GOT_ro($gp)
/* 0AEC */ sll    $t2, $t2, 2
/* 0AF0 */ addu   $at, $at, $t2
/* 0AF4 */ lw     $t2, %lo(jtbl_6D0)($at)
/* 0AF8 */ addu   $t2, $t2, $gp
/* 0AFC */ jr     $t2
/* 0B00 */ nop
.LB04:
/* 0B04 */ lbu    $t3, 0x2($s0)
/* 0B08 */ sltiu  $at, $t3, 0xB
/* 0B0C */ beql   $at, $zero, .L16DC
/* 0B10 */ addiu  $s4, $s4, 0x1
/* 0B14 */ lw     $at, GOT_ro($gp)
/* 0B18 */ sll    $t3, $t3, 2
/* 0B1C */ addu   $at, $at, $t3
/* 0B20 */ lw     $t3, %lo(jtbl_768)($at)
/* 0B24 */ addu   $t3, $t3, $gp
/* 0B28 */ jr     $t3
/* 0B2C */ nop
.LB30:
/* 0B30 */ addiu  $at, $zero, 0x1
/* 0B34 */ bne    $s3, $at, .LB44
/* 0B38 */ addiu  $a0, $zero, 0x365
/* 0B3C */ b      .LB48
/* 0B40 */ addiu  $v0, $zero, 0x80
.LB44:
/* 0B44 */ addiu  $v0, $zero, 0x81
.LB48:
/* 0B48 */ lw     $t9, GOT_objSendMessageInRange($gp)
/* 0B4C */ lui    $a1, 0x45BB
/* 0B50 */ ori    $a1, $a1, 0x8000
/* 0B54 */ or     $a2, $zero, $zero
/* 0B58 */ or     $a3, $s1, $zero
/* 0B5C */ sw     $v0, 0x10($sp)
/* 0B60 */ sw     $zero, 0x14($sp)
/* 0B64 */ jalr   $t9
/* 0B68 */ sw     $v0, 0x50($sp)
/* 0B6C */ lw     $gp, 0x30($sp)
/* 0B70 */ lw     $v0, 0x50($sp)
/* 0B74 */ lui    $a1, 0x45BB
/* 0B78 */ lw     $t9, GOT_objSendMessageInRange($gp)
/* 0B7C */ ori    $a1, $a1, 0x8000
/* 0B80 */ addiu  $a0, $zero, 0x4CA
/* 0B84 */ or     $a2, $zero, $zero
/* 0B88 */ or     $a3, $s1, $zero
/* 0B8C */ sw     $zero, 0x14($sp)
/* 0B90 */ jalr   $t9
/* 0B94 */ sw     $v0, 0x10($sp)
/* 0B98 */ lw     $gp, 0x30($sp)
/* 0B9C */ b      .L16DC
/* 0BA0 */ addiu  $s4, $s4, 0x1
.LBA4:
/* 0BA4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0BA8 */ jalr   $t9
/* 0BAC */ nop
/* 0BB0 */ lw     $gp, 0x30($sp)
/* 0BB4 */ beqz   $v0, .L16D8
/* 0BB8 */ or     $a0, $v0, $zero
/* 0BBC */ lw     $t4, 0x68($v0)
/* 0BC0 */ addiu  $a1, $zero, 0x9
/* 0BC4 */ addiu  $a2, $zero, 0x0
/* 0BC8 */ lw     $t5, 0x0($t4)
/* 0BCC */ lw     $t9, 0x110($t5)
/* 0BD0 */ jalr   $t9
/* 0BD4 */ nop
/* 0BD8 */ lw     $gp, 0x30($sp)
/* 0BDC */ b      .L16DC
/* 0BE0 */ addiu  $s4, $s4, 0x1
.LBE4:
/* 0BE4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0BE8 */ jalr   $t9
/* 0BEC */ nop
/* 0BF0 */ lw     $gp, 0x30($sp)
/* 0BF4 */ beqz   $v0, .L16D8
/* 0BF8 */ or     $a0, $v0, $zero
/* 0BFC */ lw     $t6, 0x68($v0)
/* 0C00 */ addiu  $a1, $zero, 0xA
/* 0C04 */ addiu  $a2, $zero, 0x0
/* 0C08 */ lw     $t7, 0x0($t6)
/* 0C0C */ lw     $t9, 0x110($t7)
/* 0C10 */ jalr   $t9
/* 0C14 */ nop
/* 0C18 */ lw     $gp, 0x30($sp)
/* 0C1C */ b      .L16DC
/* 0C20 */ addiu  $s4, $s4, 0x1
.LC24:
/* 0C24 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0C28 */ jalr   $t9
/* 0C2C */ nop
/* 0C30 */ lw     $gp, 0x30($sp)
/* 0C34 */ beqz   $v0, .L16D8
/* 0C38 */ or     $a0, $v0, $zero
/* 0C3C */ lw     $t8, 0x68($v0)
/* 0C40 */ addiu  $a1, $zero, 0xB
/* 0C44 */ addiu  $a2, $zero, 0x0
/* 0C48 */ lw     $t0, 0x0($t8)
/* 0C4C */ lw     $t9, 0x110($t0)
/* 0C50 */ jalr   $t9
/* 0C54 */ nop
/* 0C58 */ lw     $gp, 0x30($sp)
/* 0C5C */ b      .L16DC
/* 0C60 */ addiu  $s4, $s4, 0x1
.LC64:
/* 0C64 */ bgez   $s3, .LCEC
/* 0C68 */ nop
/* 0C6C */ lw     $t5, GOT_gDLL_amseq($gp)
/* 0C70 */ lbu    $t2, 0x2($s0)
/* 0C74 */ lbu    $t1, 0x3($s0)
/* 0C78 */ lw     $t5, 0x0($t5)
/* 0C7C */ sll    $t3, $t2, 8
/* 0C80 */ or     $a1, $t1, $t3
/* 0C84 */ lw     $t6, 0x0($t5)
/* 0C88 */ andi   $t4, $a1, 0xFFFF
/* 0C8C */ or     $a1, $t4, $zero
/* 0C90 */ lw     $t9, 0xC($t6)  # gDLL_amseq[2]
/* 0C94 */ or     $a0, $s1, $zero
/* 0C98 */ jalr   $t9
/* 0C9C */ nop
/* 0CA0 */ beqz   $v0, .LCEC
/* 0CA4 */ lw     $gp, 0x30($sp)
/* 0CA8 */ lw     $t1, GOT_gDLL_amseq2($gp)
/* 0CAC */ lbu    $t7, 0x3($s0)
/* 0CB0 */ lbu    $t8, 0x2($s0)
/* 0CB4 */ lw     $t1, 0x0($t1)
/* 0CB8 */ sw     $zero, 0x10($sp)
/* 0CBC */ sll    $t0, $t8, 8
/* 0CC0 */ lw     $t3, 0x0($t1)
/* 0CC4 */ or     $a1, $t7, $t0
/* 0CC8 */ andi   $t2, $a1, 0xFFFF
/* 0CCC */ lw     $t9, 0x8($t3)  # gDLL_amseq2[1]
/* 0CD0 */ or     $a1, $t2, $zero
/* 0CD4 */ or     $a0, $s1, $zero
/* 0CD8 */ or     $a2, $zero, $zero
/* 0CDC */ jalr   $t9
/* 0CE0 */ or     $a3, $zero, $zero
/* 0CE4 */ b      .L16D8
/* 0CE8 */ lw     $gp, 0x30($sp)
.LCEC:
/* 0CEC */ lw     $t7, GOT_gDLL_amseq2($gp)
/* 0CF0 */ lbu    $t4, 0x3($s0)
/* 0CF4 */ lbu    $t5, 0x2($s0)
/* 0CF8 */ lw     $t7, 0x0($t7)
/* 0CFC */ sw     $zero, 0x10($sp)
/* 0D00 */ sll    $t6, $t5, 8
/* 0D04 */ lw     $t0, 0x0($t7)
/* 0D08 */ or     $a1, $t4, $t6
/* 0D0C */ andi   $t8, $a1, 0xFFFF
/* 0D10 */ lw     $t9, 0x4($t0)  # gDLL_amseq2[0]
/* 0D14 */ or     $a1, $t8, $zero
/* 0D18 */ or     $a0, $s1, $zero
/* 0D1C */ or     $a2, $zero, $zero
/* 0D20 */ jalr   $t9
/* 0D24 */ or     $a3, $zero, $zero
/* 0D28 */ b      .L16D8
/* 0D2C */ lw     $gp, 0x30($sp)
.LD30:
/* 0D30 */ bltz   $s3, .LD80
/* 0D34 */ lw     $t0, 0x70($sp)
/* 0D38 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0D3C */ lbu    $t1, 0x2($s0)
/* 0D40 */ lbu    $t2, 0x3($s0)
/* 0D44 */ lw     $t8, 0x0($t8)
/* 0D48 */ lw     $t4, 0x70($sp)
/* 0D4C */ sll    $t3, $t1, 8
/* 0D50 */ lw     $t7, 0x0($t8)
/* 0D54 */ sll    $t6, $s4, 2
/* 0D58 */ or     $a1, $t2, $t3
/* 0D5C */ lw     $t9, 0x3C($t7)  # gDLL_amsfx[14]
/* 0D60 */ andi   $t5, $a1, 0xFFFF
/* 0D64 */ addu   $a2, $t4, $t6
/* 0D68 */ addiu  $a2, $a2, 0x64
/* 0D6C */ or     $a1, $t5, $zero
/* 0D70 */ jalr   $t9
/* 0D74 */ or     $a0, $s1, $zero
/* 0D78 */ b      .L16D8
/* 0D7C */ lw     $gp, 0x30($sp)
.LD80:
/* 0D80 */ sll    $t1, $s4, 2
/* 0D84 */ addu   $v0, $t0, $t1
/* 0D88 */ lw     $a0, 0x64($v0)
/* 0D8C */ beql   $a0, $zero, .L16DC
/* 0D90 */ addiu  $s4, $s4, 0x1
/* 0D94 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0D98 */ sw     $v0, 0x3C($sp)
/* 0D9C */ lw     $t2, 0x0($t2)
/* 0DA0 */ lw     $t3, 0x0($t2)
/* 0DA4 */ lw     $t9, 0x1C($t3)  # gDLL_amsfx[6]
/* 0DA8 */ jalr   $t9
/* 0DAC */ nop
/* 0DB0 */ lw     $v0, 0x3C($sp)
/* 0DB4 */ lw     $gp, 0x30($sp)
/* 0DB8 */ b      .L16D8
/* 0DBC */ sw     $zero, 0x64($v0)
.LDC0:
/* 0DC0 */ lw     $t5, GOT_gDLL_camcontrol($gp)
/* 0DC4 */ lbu    $a0, 0x2($s0)
/* 0DC8 */ lbu    $a1, 0x3($s0)
/* 0DCC */ lw     $t5, 0x0($t5)
/* 0DD0 */ lw     $t4, 0x0($t5)
/* 0DD4 */ lw     $t9, 0x24($t4)  # gDLL_camcontrol[8]
/* 0DD8 */ jalr   $t9
/* 0DDC */ nop
/* 0DE0 */ b      .L16D8
/* 0DE4 */ lw     $gp, 0x30($sp)
.LDE8:
/* 0DE8 */ lbu    $t6, 0x2($s0)
/* 0DEC */ sltiu  $at, $t6, 0x8
/* 0DF0 */ beql   $at, $zero, .L16DC
/* 0DF4 */ addiu  $s4, $s4, 0x1
/* 0DF8 */ lw     $at, GOT_ro($gp)
/* 0DFC */ sll    $t6, $t6, 2
/* 0E00 */ addu   $at, $at, $t6
/* 0E04 */ lw     $t6, %lo(jtbl_794)($at)
/* 0E08 */ addu   $t6, $t6, $gp
/* 0E0C */ jr     $t6
/* 0E10 */ nop
.LE14:
/* 0E14 */ lbu    $a0, 0x3($s0)
/* 0E18 */ addiu  $t8, $zero, 0x1
/* 0E1C */ slti   $at, $a0, 0x2
/* 0E20 */ bnez   $at, .LE30
/* 0E24 */ nop
/* 0E28 */ sb     $t8, 0x3($s0)
/* 0E2C */ andi   $a0, $t8, 0xFF
.LE30:
/* 0E30 */ lw     $t9, GOT_trackSetSky($gp)
/* 0E34 */ jalr   $t9
/* 0E38 */ nop
/* 0E3C */ lbu    $t7, 0x3($s0)
/* 0E40 */ lw     $gp, 0x30($sp)
/* 0E44 */ beql   $t7, $zero, .L16DC
/* 0E48 */ addiu  $s4, $s4, 0x1
/* 0E4C */ b      .L16DC
/* 0E50 */ addiu  $s4, $s4, 0x1
.LE54:
/* 0E54 */ lbu    $a0, 0x3($s0)
/* 0E58 */ addiu  $t0, $zero, 0x1
/* 0E5C */ slti   $at, $a0, 0x2
/* 0E60 */ bnez   $at, .LE70
/* 0E64 */ nop
/* 0E68 */ sb     $t0, 0x3($s0)
/* 0E6C */ andi   $a0, $t0, 0xFF
.LE70:
/* 0E70 */ lw     $t9, GOT_func_80041CA8($gp)
/* 0E74 */ jalr   $t9
/* 0E78 */ nop
/* 0E7C */ lbu    $t1, 0x3($s0)
/* 0E80 */ lw     $gp, 0x30($sp)
/* 0E84 */ beql   $t1, $zero, .L16DC
/* 0E88 */ addiu  $s4, $s4, 0x1
/* 0E8C */ b      .L16DC
/* 0E90 */ addiu  $s4, $s4, 0x1
.LE94:
/* 0E94 */ lbu    $a0, 0x3($s0)
/* 0E98 */ addiu  $t2, $zero, 0x1
/* 0E9C */ slti   $at, $a0, 0x2
/* 0EA0 */ bnez   $at, .LEB0
/* 0EA4 */ nop
/* 0EA8 */ sb     $t2, 0x3($s0)
/* 0EAC */ andi   $a0, $t2, 0xFF
.LEB0:
/* 0EB0 */ lw     $t9, GOT_trackSetStars($gp)
/* 0EB4 */ jalr   $t9
/* 0EB8 */ nop
/* 0EBC */ lbu    $t3, 0x3($s0)
/* 0EC0 */ lw     $gp, 0x30($sp)
/* 0EC4 */ beql   $t3, $zero, .L16DC
/* 0EC8 */ addiu  $s4, $s4, 0x1
/* 0ECC */ b      .L16DC
/* 0ED0 */ addiu  $s4, $s4, 0x1
.LED4:
/* 0ED4 */ lbu    $a0, 0x3($s0)
/* 0ED8 */ addiu  $t5, $zero, 0x1
/* 0EDC */ slti   $at, $a0, 0x2
/* 0EE0 */ bnez   $at, .LEF0
/* 0EE4 */ nop
/* 0EE8 */ sb     $t5, 0x3($s0)
/* 0EEC */ andi   $a0, $t5, 0xFF
.LEF0:
/* 0EF0 */ lw     $t4, GOT_gDLL_minic($gp)
/* 0EF4 */ lw     $t4, 0x0($t4)
/* 0EF8 */ lw     $t9, 0x0($t4)
/* 0EFC */ lw     $t9, 0x1C($t9)  # gDLL_minic[6]
/* 0F00 */ jalr   $t9
/* 0F04 */ nop
/* 0F08 */ lbu    $t6, 0x3($s0)
/* 0F0C */ lw     $gp, 0x30($sp)
/* 0F10 */ beql   $t6, $zero, .L16DC
/* 0F14 */ addiu  $s4, $s4, 0x1
/* 0F18 */ b      .L16DC
/* 0F1C */ addiu  $s4, $s4, 0x1
.LF20:
/* 0F20 */ lw     $t8, GOT_gDLL_partfx_old($gp)
/* 0F24 */ lbu    $a0, 0x3($s0)
/* 0F28 */ lw     $t8, 0x0($t8)
/* 0F2C */ lw     $t7, 0x0($t8)
/* 0F30 */ lw     $t9, 0xC($t7)  # gDLL_partfx_old[2]
/* 0F34 */ jalr   $t9
/* 0F38 */ nop
/* 0F3C */ lbu    $t0, 0x3($s0)
/* 0F40 */ lw     $gp, 0x30($sp)
/* 0F44 */ beql   $t0, $zero, .L16DC
/* 0F48 */ addiu  $s4, $s4, 0x1
/* 0F4C */ b      .L16DC
/* 0F50 */ addiu  $s4, $s4, 0x1
.LF54:
/* 0F54 */ lw     $t9, GOT_footprintSetEnabled($gp)
/* 0F58 */ lbu    $a0, 0x3($s0)
/* 0F5C */ jalr   $t9
/* 0F60 */ nop
/* 0F64 */ b      .L16D8
/* 0F68 */ lw     $gp, 0x30($sp)
.LF6C:
/* 0F6C */ lbu    $t1, 0x3($s0)
/* 0F70 */ blez   $t1, .LF90
/* 0F74 */ nop
/* 0F78 */ lw     $t9, GOT_func_8001EBD0($gp)
/* 0F7C */ addiu  $a0, $zero, 0x1
/* 0F80 */ jalr   $t9
/* 0F84 */ nop
/* 0F88 */ b      .L16D8
/* 0F8C */ lw     $gp, 0x30($sp)
.LF90:
/* 0F90 */ lw     $t9, GOT_func_8001EBD0($gp)
/* 0F94 */ or     $a0, $zero, $zero
/* 0F98 */ jalr   $t9
/* 0F9C */ nop
/* 0FA0 */ b      .L16D8
/* 0FA4 */ lw     $gp, 0x30($sp)
.LFA8:
/* 0FA8 */ lbu    $t2, 0x3($s0)
/* 0FAC */ blez   $t2, .LFCC
/* 0FB0 */ nop
/* 0FB4 */ lw     $t9, GOT_func_80041E24($gp)
/* 0FB8 */ addiu  $a0, $zero, 0x1
/* 0FBC */ jalr   $t9
/* 0FC0 */ nop
/* 0FC4 */ b      .L16D8
/* 0FC8 */ lw     $gp, 0x30($sp)
.LFCC:
/* 0FCC */ lw     $t9, GOT_func_80041E24($gp)
/* 0FD0 */ or     $a0, $zero, $zero
/* 0FD4 */ jalr   $t9
/* 0FD8 */ nop
/* 0FDC */ b      .L16D8
/* 0FE0 */ lw     $gp, 0x30($sp)
.LFE4:
/* 0FE4 */ lw     $t3, 0x70($sp)
/* 0FE8 */ mtc1   $zero, $f4
/* 0FEC */ lw     $t5, 0x84($sp)
/* 0FF0 */ lwc1   $f6, 0x4($t3)
/* 0FF4 */ c.eq.s $f4, $f6
/* 0FF8 */ nop
/* 0FFC */ bc1tl  .L16DC
/* 1000 */ addiu  $s4, $s4, 0x1
/* 1004 */ beqz   $t5, .L16D8
/* 1008 */ lw     $t4, 0x74($sp)
/* 100C */ lh     $t6, 0x0($t4)
/* 1010 */ addiu  $at, $zero, 0x4C
/* 1014 */ bnel   $t6, $at, .L16DC
/* 1018 */ addiu  $s4, $s4, 0x1
/* 101C */ b      .L16DC
/* 1020 */ addiu  $s4, $s4, 0x1
.L1024:
/* 1024 */ lbu    $t7, 0x2($s0)
/* 1028 */ lbu    $t8, 0x3($s0)
/* 102C */ or     $a0, $s1, $zero
/* 1030 */ sll    $t9, $t7, 8
/* 1034 */ or     $a2, $t8, $t9
/* 1038 */ lw     $t9, GOT_envFxActionStart($gp)
/* 103C */ andi   $t0, $a2, 0xFFFF
/* 1040 */ or     $a2, $t0, $zero
/* 1044 */ lw     $a1, 0x7C($sp)
/* 1048 */ jalr   $t9
/* 104C */ lw     $a3, 0x84($sp)
/* 1050 */ b      .L16D8
/* 1054 */ lw     $gp, 0x30($sp)
.L1058:
/* 1058 */ lbu    $t2, 0x2($s0)
/* 105C */ lbu    $t1, 0x3($s0)
/* 1060 */ lw     $t9, GOT_envLightFxStart($gp)
/* 1064 */ sll    $t3, $t2, 8
/* 1068 */ lw     $t6, 0x84($sp)
/* 106C */ sll    $a3, $s3, 24
/* 1070 */ or     $a2, $t1, $t3
/* 1074 */ andi   $t5, $a2, 0xFFFF
/* 1078 */ sra    $t4, $a3, 24
/* 107C */ or     $a3, $t4, $zero
/* 1080 */ or     $a2, $t5, $zero
/* 1084 */ sw     $zero, 0x14($sp)
/* 1088 */ or     $a0, $s1, $zero
/* 108C */ lw     $a1, 0x7C($sp)
/* 1090 */ jalr   $t9
/* 1094 */ sw     $t6, 0x10($sp)
/* 1098 */ b      .L16D8
/* 109C */ lw     $gp, 0x30($sp)
.L10A0:
/* 10A0 */ lbu    $v0, 0x2($s0)
/* 10A4 */ addiu  $at, $zero, 0x1
/* 10A8 */ beqz   $v0, .L10C8
/* 10AC */ nop
/* 10B0 */ beq    $v0, $at, .L10F0
/* 10B4 */ addiu  $at, $zero, 0x2
/* 10B8 */ beq    $v0, $at, .L1118
/* 10BC */ addiu  $at, $zero, 0x3
/* 10C0 */ bnel   $v0, $at, .L16DC
/* 10C4 */ addiu  $s4, $s4, 0x1
.L10C8:
/* 10C8 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 10CC */ lbu    $a0, 0x3($s0)
/* 10D0 */ or     $a1, $zero, $zero
/* 10D4 */ lw     $t7, 0x0($t7)
/* 10D8 */ lw     $t8, 0x0($t7)
/* 10DC */ lw     $t9, 0x8($t8)  # gDLL_animseq[1]
/* 10E0 */ jalr   $t9
/* 10E4 */ nop
/* 10E8 */ b      .L16D8
/* 10EC */ lw     $gp, 0x30($sp)
.L10F0:
/* 10F0 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 10F4 */ lbu    $a0, 0x3($s0)
/* 10F8 */ addiu  $a1, $zero, 0x1
/* 10FC */ lw     $t0, 0x0($t0)
/* 1100 */ lw     $t2, 0x0($t0)
/* 1104 */ lw     $t9, 0xC($t2)  # gDLL_animseq[2]
/* 1108 */ jalr   $t9
/* 110C */ nop
/* 1110 */ b      .L16D8
/* 1114 */ lw     $gp, 0x30($sp)
.L1118:
/* 1118 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 111C */ lbu    $a0, 0x3($s0)
/* 1120 */ or     $a1, $zero, $zero
/* 1124 */ lw     $t1, 0x0($t1)
/* 1128 */ lw     $t3, 0x0($t1)
/* 112C */ lw     $t9, 0xC($t3)  # gDLL_animseq[2]
/* 1130 */ jalr   $t9
/* 1134 */ nop
/* 1138 */ b      .L16D8
/* 113C */ lw     $gp, 0x30($sp)
.L1140:
/* 1140 */ lbu    $t4, 0x2($s0)
/* 1144 */ lbu    $t5, 0x3($s0)
/* 1148 */ lw     $t9, GOT_text($gp)
/* 114C */ sll    $t6, $t4, 8
/* 1150 */ sll    $a2, $s3, 24
/* 1154 */ or     $a0, $t5, $t6
/* 1158 */ andi   $t7, $a0, 0xFFFF
/* 115C */ sra    $t8, $a2, 24
/* 1160 */ addiu  $t9, $t9, %lo(Trigger_runLinked)
/* 1164 */ or     $a2, $t8, $zero
/* 1168 */ or     $a0, $t7, $zero
/* 116C */ lw     $a1, 0x7C($sp)
/* 1170 */ jalr   $t9
/* 1174 */ lw     $a3, 0x84($sp)
/* 1178 */ b      .L16D8
/* 117C */ lw     $gp, 0x30($sp)
.L1180:
/* 1180 */ lw     $t9, GOT_objGetPlayer($gp)
/* 1184 */ jalr   $t9
/* 1188 */ nop
/* 118C */ lw     $gp, 0x30($sp)
/* 1190 */ or     $a0, $v0, $zero
/* 1194 */ lbu    $a1, 0x2($s0)
/* 1198 */ lw     $t9, GOT_objSetModelNo($gp)
/* 119C */ jalr   $t9
/* 11A0 */ nop
/* 11A4 */ b      .L16D8
/* 11A8 */ lw     $gp, 0x30($sp)
.L11AC:
/* 11AC */ lw     $t9, GOT_text($gp)
/* 11B0 */ lbu    $a0, 0x2($s0)
/* 11B4 */ lbu    $a1, 0x3($s0)
/* 11B8 */ addiu  $t9, $t9, %lo(Trigger_emptyCommand15)
/* 11BC */ jalr   $t9
/* 11C0 */ nop
/* 11C4 */ b      .L16D8
/* 11C8 */ lw     $gp, 0x30($sp)
.L11CC:
/* 11CC */ lbu    $t2, 0x2($s0)
/* 11D0 */ lbu    $t0, 0x3($s0)
/* 11D4 */ lw     $t9, GOT_text($gp)
/* 11D8 */ sll    $t1, $t2, 8
/* 11DC */ or     $a0, $t0, $t1
/* 11E0 */ andi   $t3, $a0, 0xFFFF
/* 11E4 */ addiu  $t9, $t9, %lo(Trigger_changeBit)
/* 11E8 */ jalr   $t9
/* 11EC */ or     $a0, $t3, $zero
/* 11F0 */ b      .L16D8
/* 11F4 */ lw     $gp, 0x30($sp)
.L11F8:
/* 11F8 */ lbu    $t4, 0x2($s0)
/* 11FC */ lbu    $t9, 0x3($s0)
/* 1200 */ sll    $t5, $t4, 8
/* 1204 */ or     $a0, $t9, $t5
/* 1208 */ lw     $t9, GOT_text($gp)
/* 120C */ andi   $t6, $a0, 0xFFFF
/* 1210 */ or     $a0, $t6, $zero
/* 1214 */ addiu  $t9, $t9, %lo(Trigger_toggleBitOfValue)
/* 1218 */ jalr   $t9
/* 121C */ nop
/* 1220 */ b      .L16D8
/* 1224 */ lw     $gp, 0x30($sp)
.L1228:
/* 1228 */ lw     $t0, 0x0($s2)
/* 122C */ lbu    $t8, 0x2($s0)
/* 1230 */ lbu    $t7, 0x3($s0)
/* 1234 */ lw     $t1, 0x0($t0)
/* 1238 */ sll    $t2, $t8, 8
/* 123C */ lb     $a0, 0xAC($s1)
/* 1240 */ lw     $t9, 0x50($t1)  # gDLL_gameplay[19]
/* 1244 */ addiu  $a2, $zero, 0x1
/* 1248 */ or     $a1, $t7, $t2
/* 124C */ jalr   $t9
/* 1250 */ nop
/* 1254 */ b      .L16D8
/* 1258 */ lw     $gp, 0x30($sp)
.L125C:
/* 125C */ lw     $t6, 0x0($s2)
/* 1260 */ lbu    $t4, 0x2($s0)
/* 1264 */ lbu    $t3, 0x3($s0)
/* 1268 */ lw     $t8, 0x0($t6)
/* 126C */ sll    $t5, $t4, 8
/* 1270 */ lb     $a0, 0xAC($s1)
/* 1274 */ lw     $t9, 0x50($t8)  # gDLL_gameplay[19]
/* 1278 */ or     $a2, $zero, $zero
/* 127C */ or     $a1, $t3, $t5
/* 1280 */ jalr   $t9
/* 1284 */ nop
/* 1288 */ b      .L16D8
/* 128C */ lw     $gp, 0x30($sp)
.L1290:
/* 1290 */ lbu    $t2, 0x2($s0)
/* 1294 */ lbu    $t7, 0x3($s0)
/* 1298 */ lw     $t1, 0x0($s2)
/* 129C */ sll    $t0, $t2, 8
/* 12A0 */ lb     $a0, 0xAC($s1)
/* 12A4 */ or     $a1, $t7, $t0
/* 12A8 */ sw     $a1, 0x64($sp)
/* 12AC */ lw     $t4, 0x0($t1)
/* 12B0 */ lw     $t9, 0x4C($t4)  # gDLL_gameplay[18]
/* 12B4 */ jalr   $t9
/* 12B8 */ nop
/* 12BC */ lw     $t3, 0x0($s2)
/* 12C0 */ lw     $gp, 0x30($sp)
/* 12C4 */ lw     $a1, 0x64($sp)
/* 12C8 */ lw     $t5, 0x0($t3)
/* 12CC */ lb     $a0, 0xAC($s1)
/* 12D0 */ xori   $a2, $v0, 0x1
/* 12D4 */ lw     $t9, 0x50($t5)  # gDLL_gameplay[19]
/* 12D8 */ jalr   $t9
/* 12DC */ nop
/* 12E0 */ b      .L16D8
/* 12E4 */ lw     $gp, 0x30($sp)
.L12E8:
/* 12E8 */ lbu    $t8, 0x2($s0)
/* 12EC */ lbu    $t6, 0x3($s0)
/* 12F0 */ lw     $t9, GOT_text($gp)
/* 12F4 */ sll    $t2, $t8, 8
/* 12F8 */ or     $a0, $t6, $t2
/* 12FC */ andi   $t7, $a0, 0xFFFF
/* 1300 */ addiu  $t9, $t9, %lo(Trigger_loadTextures)
/* 1304 */ jalr   $t9
/* 1308 */ or     $a0, $t7, $zero
/* 130C */ b      .L16D8
/* 1310 */ lw     $gp, 0x30($sp)
.L1314:
/* 1314 */ lbu    $t1, 0x2($s0)
/* 1318 */ lbu    $t0, 0x3($s0)
/* 131C */ lw     $t9, GOT_text($gp)
/* 1320 */ sll    $t4, $t1, 8
/* 1324 */ or     $a0, $t0, $t4
/* 1328 */ andi   $t3, $a0, 0xFFFF
/* 132C */ addiu  $t9, $t9, %lo(Trigger_freeTextures)
/* 1330 */ jalr   $t9
/* 1334 */ or     $a0, $t3, $zero
/* 1338 */ b      .L16D8
/* 133C */ lw     $gp, 0x30($sp)
.L1340:
/* 1340 */ lw     $t6, 0x0($s2)
/* 1344 */ lbu    $t9, 0x2($s0)
/* 1348 */ lbu    $t5, 0x3($s0)
/* 134C */ lw     $t2, 0x0($t6)
/* 1350 */ sll    $t8, $t9, 8
/* 1354 */ lb     $a0, 0xAC($s1)
/* 1358 */ lw     $t9, 0x44($t2)  # gDLL_gameplay[16]
/* 135C */ or     $a1, $t5, $t8
/* 1360 */ jalr   $t9
/* 1364 */ nop
/* 1368 */ b      .L16D8
/* 136C */ lw     $gp, 0x30($sp)
.L1370:
/* 1370 */ lw     $t7, 0x70($sp)
/* 1374 */ sll    $t1, $s4, 2
/* 1378 */ or     $a0, $s1, $zero
/* 137C */ addu   $t0, $t7, $t1
/* 1380 */ lw     $v0, 0x84($t0)
/* 1384 */ lw     $a1, 0x7C($sp)
/* 1388 */ beql   $v0, $zero, .L16DC
/* 138C */ addiu  $s4, $s4, 0x1
/* 1390 */ lbu    $t5, 0x3($s0)
/* 1394 */ lw     $t3, 0x0($v0)
/* 1398 */ sll    $a2, $s3, 24
/* 139C */ sll    $t8, $t5, 2
/* 13A0 */ addu   $t6, $t3, $t8
/* 13A4 */ lw     $t9, 0x4($t6)
/* 13A8 */ sra    $t4, $a2, 24
/* 13AC */ or     $a2, $t4, $zero
/* 13B0 */ jalr   $t9
/* 13B4 */ lw     $a3, 0x84($sp)
/* 13B8 */ b      .L16D8
/* 13BC */ lw     $gp, 0x30($sp)
.L13C0:
/* 13C0 */ lw     $t2, 0x0($s2)
/* 13C4 */ lbu    $a0, 0x3($s0)
/* 13C8 */ lbu    $a1, 0x2($s0)
/* 13CC */ lw     $t7, 0x0($t2)
/* 13D0 */ addiu  $a2, $zero, 0x1
/* 13D4 */ lw     $t9, 0x50($t7)  # gDLL_gameplay[19]
/* 13D8 */ jalr   $t9
/* 13DC */ nop
/* 13E0 */ b      .L16D8
/* 13E4 */ lw     $gp, 0x30($sp)
.L13E8:
/* 13E8 */ lw     $t1, 0x0($s2)
/* 13EC */ lbu    $a0, 0x3($s0)
/* 13F0 */ lbu    $a1, 0x2($s0)
/* 13F4 */ lw     $t0, 0x0($t1)
/* 13F8 */ or     $a2, $zero, $zero
/* 13FC */ lw     $t9, 0x50($t0)  # gDLL_gameplay[19]
/* 1400 */ jalr   $t9
/* 1404 */ nop
/* 1408 */ b      .L16D8
/* 140C */ lw     $gp, 0x30($sp)
.L1410:
/* 1410 */ lbu    $t5, 0x2($s0)
/* 1414 */ lw     $t9, GOT_bitTableSet($gp)
/* 1418 */ lbu    $t4, 0x3($s0)
/* 141C */ sll    $t3, $t5, 8
/* 1420 */ addiu  $a0, $zero, 0x46E
/* 1424 */ jalr   $t9
/* 1428 */ or     $a1, $t4, $t3
/* 142C */ b      .L16D8
/* 1430 */ lw     $gp, 0x30($sp)
.L1434:
/* 1434 */ lbu    $t6, 0x2($s0)
/* 1438 */ lw     $t9, GOT_bitTableSet($gp)
/* 143C */ lbu    $t8, 0x3($s0)
/* 1440 */ sll    $t2, $t6, 8
/* 1444 */ addiu  $a0, $zero, 0x488
/* 1448 */ jalr   $t9
/* 144C */ or     $a1, $t8, $t2
/* 1450 */ b      .L16D8
/* 1454 */ lw     $gp, 0x30($sp)
.L1458:
/* 1458 */ lw     $t7, 0x0($s2)
/* 145C */ lbu    $a0, 0x3($s0)
/* 1460 */ lbu    $a1, 0x2($s0)
/* 1464 */ lw     $t1, 0x0($t7)
/* 1468 */ lw     $t9, 0x44($t1)  # gDLL_gameplay[16]
/* 146C */ jalr   $t9
/* 1470 */ nop
/* 1474 */ b      .L16D8
/* 1478 */ lw     $gp, 0x30($sp)
.L147C:
/* 147C */ lbu    $t5, 0x2($s0)
/* 1480 */ lw     $t9, GOT_bitTableSet($gp)
/* 1484 */ lbu    $t0, 0x3($s0)
/* 1488 */ sll    $t4, $t5, 8
/* 148C */ addiu  $a0, $zero, 0x4E2
/* 1490 */ jalr   $t9
/* 1494 */ or     $a1, $t0, $t4
/* 1498 */ b      .L16D8
/* 149C */ lw     $gp, 0x30($sp)
.L14A0:
/* 14A0 */ lw     $t9, GOT_func_80048498($gp)
/* 14A4 */ addiu  $t3, $s1, 0xC
/* 14A8 */ sw     $t3, 0x3C($sp)
/* 14AC */ jalr   $t9
/* 14B0 */ nop
/* 14B4 */ lw     $t7, 0x0($s2)
/* 14B8 */ lh     $a1, 0x0($s1)
/* 14BC */ lw     $gp, 0x30($sp)
/* 14C0 */ lw     $t1, 0x0($t7)
/* 14C4 */ sra    $t6, $a1, 8
/* 14C8 */ sll    $t8, $t6, 16
/* 14CC */ lw     $t9, 0x1C($t1)  # gDLL_gameplay[6]
/* 14D0 */ sra    $a1, $t8, 16
/* 14D4 */ lw     $a0, 0x3C($sp)
/* 14D8 */ lbu    $a2, 0x3($s0)
/* 14DC */ jalr   $t9
/* 14E0 */ or     $a3, $v0, $zero
/* 14E4 */ b      .L16D8
/* 14E8 */ lw     $gp, 0x30($sp)
.L14EC:
/* 14EC */ lbu    $t5, 0x2($s0)
/* 14F0 */ bnez   $t5, .L150C
/* 14F4 */ nop
/* 14F8 */ lw     $t9, GOT_func_80047374($gp)
/* 14FC */ jalr   $t9
/* 1500 */ nop
/* 1504 */ b      .L16D8
/* 1508 */ lw     $gp, 0x30($sp)
.L150C:
/* 150C */ lw     $t9, GOT_func_800473BC($gp)
/* 1510 */ jalr   $t9
/* 1514 */ nop
/* 1518 */ b      .L16D8
/* 151C */ lw     $gp, 0x30($sp)
.L1520:
/* 1520 */ lbu    $v0, 0x2($s0)
/* 1524 */ addiu  $at, $zero, 0x1
/* 1528 */ beqz   $v0, .L1548
/* 152C */ nop
/* 1530 */ beq    $v0, $at, .L1588
/* 1534 */ addiu  $at, $zero, 0x2
/* 1538 */ beql   $v0, $at, .L15A8
/* 153C */ lw     $t2, 0x0($s2)
/* 1540 */ b      .L16DC
/* 1544 */ addiu  $s4, $s4, 0x1
.L1548:
/* 1548 */ lw     $t9, GOT_func_80048498($gp)
/* 154C */ addiu  $t0, $s1, 0xC
/* 1550 */ sw     $t0, 0x3C($sp)
/* 1554 */ jalr   $t9
/* 1558 */ nop
/* 155C */ lw     $t4, 0x0($s2)
/* 1560 */ lw     $gp, 0x30($sp)
/* 1564 */ lw     $a0, 0x3C($sp)
/* 1568 */ lw     $t3, 0x0($t4)
/* 156C */ lh     $a1, 0x0($s1)
/* 1570 */ or     $a2, $v0, $zero
/* 1574 */ lw     $t9, 0x24($t3)  # gDLL_gameplay[8]
/* 1578 */ jalr   $t9
/* 157C */ nop
/* 1580 */ b      .L16D8
/* 1584 */ lw     $gp, 0x30($sp)
.L1588:
/* 1588 */ lw     $t6, 0x0($s2)
/* 158C */ lw     $t8, 0x0($t6)
/* 1590 */ lw     $t9, 0x2C($t8)  # gDLL_gameplay[10]
/* 1594 */ jalr   $t9
/* 1598 */ nop
/* 159C */ b      .L16D8
/* 15A0 */ lw     $gp, 0x30($sp)
/* 15A4 */ lw     $t2, 0x0($s2)
.L15A8:
/* 15A8 */ lw     $t7, 0x0($t2)
/* 15AC */ lw     $t9, 0x28($t7)  # gDLL_gameplay[9]
/* 15B0 */ jalr   $t9
/* 15B4 */ nop
/* 15B8 */ b      .L16D8
/* 15BC */ lw     $gp, 0x30($sp)
.L15C0:
/* 15C0 */ lw     $t9, GOT_func_8002394C($gp)
/* 15C4 */ jalr   $t9
/* 15C8 */ nop
/* 15CC */ lw     $gp, 0x30($sp)
/* 15D0 */ beqz   $v0, .L16D8
/* 15D4 */ or     $a3, $v0, $zero
/* 15D8 */ lbu    $v0, 0x2($s0)
/* 15DC */ addiu  $at, $zero, 0x1
/* 15E0 */ beql   $v0, $zero, .L1604
/* 15E4 */ lw     $t1, 0x68($a3)
/* 15E8 */ beq    $v0, $at, .L1620
/* 15EC */ addiu  $at, $zero, 0x2
/* 15F0 */ beq    $v0, $at, .L1648
/* 15F4 */ addiu  $a0, $zero, 0x34
/* 15F8 */ b      .L16DC
/* 15FC */ addiu  $s4, $s4, 0x1
/* 1600 */ lw     $t1, 0x68($a3)
.L1604:
/* 1604 */ or     $a0, $a3, $zero
/* 1608 */ lw     $t5, 0x0($t1)
/* 160C */ lw     $t9, 0x60($t5)
/* 1610 */ jalr   $t9
/* 1614 */ nop
/* 1618 */ b      .L16D8
/* 161C */ lw     $gp, 0x30($sp)
.L1620:
/* 1620 */ lw     $t9, GOT_func_8002394C($gp)
/* 1624 */ jalr   $t9
/* 1628 */ nop
/* 162C */ lw     $gp, 0x30($sp)
/* 1630 */ or     $a0, $v0, $zero
/* 1634 */ lw     $t9, GOT_objDelete($gp)
/* 1638 */ jalr   $t9
/* 163C */ nop
/* 1640 */ b      .L16D8
/* 1644 */ lw     $gp, 0x30($sp)
.L1648:
/* 1648 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 164C */ or     $a1, $a3, $zero
/* 1650 */ or     $a2, $zero, $zero
/* 1654 */ jalr   $t9
/* 1658 */ sw     $a3, 0x58($sp)
/* 165C */ lw     $gp, 0x30($sp)
/* 1660 */ lw     $a3, 0x58($sp)
/* 1664 */ bnez   $v0, .L1690
/* 1668 */ or     $a1, $v0, $zero
/* 166C */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 1670 */ addiu  $a0, $zero, 0x33
/* 1674 */ or     $a1, $a3, $zero
/* 1678 */ or     $a2, $zero, $zero
/* 167C */ jalr   $t9
/* 1680 */ sw     $a3, 0x58($sp)
/* 1684 */ lw     $gp, 0x30($sp)
/* 1688 */ lw     $a3, 0x58($sp)
/* 168C */ or     $a1, $v0, $zero
.L1690:
/* 1690 */ beql   $v0, $zero, .L16DC
/* 1694 */ addiu  $s4, $s4, 0x1
/* 1698 */ lw     $t0, 0x68($a3)
/* 169C */ or     $a0, $a3, $zero
/* 16A0 */ lw     $t4, 0x0($t0)
/* 16A4 */ lw     $t9, 0x5C($t4)
/* 16A8 */ jalr   $t9
/* 16AC */ nop
/* 16B0 */ b      .L16D8
/* 16B4 */ lw     $gp, 0x30($sp)
.L16B8:
/* 16B8 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 16BC */ lbu    $a0, 0x2($s0)
/* 16C0 */ lw     $t3, 0x0($t3)
/* 16C4 */ lw     $t6, 0x0($t3)
/* 16C8 */ lw     $t9, 0x50($t6)  # gDLL_amsfx[19]
/* 16CC */ jalr   $t9
/* 16D0 */ nop
/* 16D4 */ lw     $gp, 0x30($sp)
.L16D8:
/* 16D8 */ addiu  $s4, $s4, 0x1
.L16DC:
/* 16DC */ andi   $t8, $s4, 0xFF
/* 16E0 */ slti   $at, $t8, 0x8
/* 16E4 */ or     $s4, $t8, $zero
/* 16E8 */ bnez   $at, .LA18
/* 16EC */ addiu  $s0, $s0, 0x4
/* 16F0 */ blez   $s3, .L1720
/* 16F4 */ lw     $v0, 0x70($sp)
/* 16F8 */ lbu    $t2, 0x0($v0)
/* 16FC */ lh     $a0, 0x58($v0)
/* 1700 */ addiu  $a1, $zero, 0x1
/* 1704 */ ori    $t7, $t2, 0x1
/* 1708 */ sb     $t7, 0x0($v0)
/* 170C */ lw     $t9, GOT_bitTableSet($gp)
/* 1710 */ jalr   $t9
/* 1714 */ nop
/* 1718 */ b      .L1734
/* 171C */ lw     $gp, 0x30($sp)
.L1720:
/* 1720 */ bgez   $s3, .L1734
/* 1724 */ lw     $v0, 0x70($sp)
/* 1728 */ lbu    $t1, 0x0($v0)
/* 172C */ ori    $t5, $t1, 0x2
/* 1730 */ sb     $t5, 0x0($v0)
.L1734:
/* 1734 */ lw     $ra, 0x34($sp)
/* 1738 */ lw     $s0, 0x1C($sp)
/* 173C */ lw     $s1, 0x20($sp)
/* 1740 */ lw     $s2, 0x24($sp)
/* 1744 */ lw     $s3, 0x28($sp)
/* 1748 */ lw     $s4, 0x2C($sp)
/* 174C */ jr     $ra
/* 1750 */ addiu  $sp, $sp, 0x78

# command 15 does nothing
glabel Trigger_emptyCommand15
/* 1754 */ sw     $a0, 0x0($sp)
/* 1758 */ sw     $a1, 0x4($sp)
/* 175C */ jr     $ra
/* 1760 */ nop

# command 18: clears, sets or inverts a game bit
glabel Trigger_changeBit
/* 1764 */ lui    $gp, 0x0
/* 1768 */ ori    $gp, $gp, 0x0
/* 176C */ nop
/* 1770 */ addiu  $sp, $sp, -0x30
/* 1774 */ sw     $ra, 0x1C($sp)
/* 1778 */ sw     $gp, 0x18($sp)
/* 177C */ sw     $a0, 0x30($sp)
/* 1780 */ andi   $a2, $a0, 0xFFFF
/* 1784 */ lw     $t9, GOT_bitTableGet($gp)
/* 1788 */ andi   $a0, $a2, 0x3FFF
/* 178C */ srl    $t6, $a2, 14
/* 1790 */ sh     $t6, 0x32($sp)
/* 1794 */ jalr   $t9
/* 1798 */ sw     $a0, 0x24($sp)
/* 179C */ lhu    $v1, 0x32($sp)
/* 17A0 */ lw     $gp, 0x18($sp)
/* 17A4 */ lw     $a0, 0x24($sp)
/* 17A8 */ bnez   $v1, .L17B8
/* 17AC */ or     $a1, $v0, $zero
/* 17B0 */ b      .L17DC
/* 17B4 */ or     $a1, $zero, $zero
.L17B8:
/* 17B8 */ addiu  $at, $zero, 0x1
/* 17BC */ bnel   $v1, $at, .L17D0
/* 17C0 */ addiu  $at, $zero, 0x2
/* 17C4 */ b      .L17DC
/* 17C8 */ addiu  $a1, $zero, -0x1
/* 17CC */ addiu  $at, $zero, 0x2
.L17D0:
/* 17D0 */ bne    $v1, $at, .L17DC
/* 17D4 */ nop
/* 17D8 */ not    $a1, $v0
.L17DC:
/* 17DC */ lw     $t9, GOT_bitTableSet($gp)
/* 17E0 */ jalr   $t9
/* 17E4 */ nop
/* 17E8 */ lw     $gp, 0x18($sp)
/* 17EC */ lw     $ra, 0x1C($sp)
/* 17F0 */ addiu  $sp, $sp, 0x30
/* 17F4 */ jr     $ra
/* 17F8 */ nop

# command 33: flips one binary digit of a game bit's value
glabel Trigger_toggleBitOfValue
/* 17FC */ lui    $gp, 0x0
/* 1800 */ ori    $gp, $gp, 0x0
/* 1804 */ nop
/* 1808 */ addiu  $sp, $sp, -0x30
/* 180C */ sw     $ra, 0x1C($sp)
/* 1810 */ sw     $gp, 0x18($sp)
/* 1814 */ sw     $a0, 0x30($sp)
/* 1818 */ andi   $a2, $a0, 0xFFFF
/* 181C */ lw     $t9, GOT_bitTableGet($gp)
/* 1820 */ andi   $a0, $a2, 0x1FFF
/* 1824 */ srl    $t6, $a2, 13
/* 1828 */ sh     $t6, 0x32($sp)
/* 182C */ jalr   $t9
/* 1830 */ sw     $a0, 0x24($sp)
/* 1834 */ lw     $gp, 0x18($sp)
/* 1838 */ lhu    $a2, 0x32($sp)
/* 183C */ addiu  $t7, $zero, 0x1
/* 1840 */ lw     $t9, GOT_bitTableSet($gp)
/* 1844 */ sllv   $t8, $t7, $a2
/* 1848 */ lw     $a0, 0x24($sp)
/* 184C */ jalr   $t9
/* 1850 */ xor    $a1, $v0, $t8
/* 1854 */ lw     $gp, 0x18($sp)
/* 1858 */ lw     $ra, 0x1C($sp)
/* 185C */ addiu  $sp, $sp, 0x30
/* 1860 */ jr     $ra
/* 1864 */ nop

# command 21: queues the textures of a list that are not loaded yet
glabel Trigger_loadTextures
/* 1868 */ lui    $gp, 0x0
/* 186C */ ori    $gp, $gp, 0x0
/* 1870 */ nop
/* 1874 */ addiu  $sp, $sp, -0x38
/* 1878 */ sw     $ra, 0x34($sp)
/* 187C */ sw     $gp, 0x30($sp)
/* 1880 */ sw     $s1, 0x2C($sp)
/* 1884 */ sw     $s0, 0x28($sp)
/* 1888 */ sw     $a0, 0x38($sp)
/* 188C */ andi   $a1, $a0, 0xFFFF
/* 1890 */ lw     $t9, GOT_mapSetupGetList($gp)
/* 1894 */ addiu  $a0, $a1, 0x2
/* 1898 */ jalr   $t9
/* 189C */ nop
/* 18A0 */ beqz   $v0, .L190C
/* 18A4 */ lw     $gp, 0x30($sp)
/* 18A8 */ lw     $t6, 0x0($v0)
/* 18AC */ addiu  $s1, $zero, -0x1
/* 18B0 */ or     $s0, $v0, $zero
/* 18B4 */ beq    $s1, $t6, .L190C
/* 18B8 */ or     $a0, $t6, $zero
.L18BC:
/* 18BC */ lw     $t9, GOT_func_8003E960($gp)
/* 18C0 */ jalr   $t9
/* 18C4 */ nop
/* 18C8 */ bnez   $v0, .L18FC
/* 18CC */ lw     $gp, 0x30($sp)
/* 18D0 */ lw     $t9, GOT_assetQueueAsync($gp)
/* 18D4 */ lw     $a3, 0x0($s0)
/* 18D8 */ sw     $zero, 0x1C($sp)
/* 18DC */ sw     $zero, 0x18($sp)
/* 18E0 */ sw     $zero, 0x14($sp)
/* 18E4 */ sw     $zero, 0x10($sp)
/* 18E8 */ addiu  $a0, $zero, 0x32
/* 18EC */ addiu  $a1, $zero, 0x3
/* 18F0 */ jalr   $t9
/* 18F4 */ or     $a2, $zero, $zero
/* 18F8 */ lw     $gp, 0x30($sp)
.L18FC:
/* 18FC */ lw     $a0, 0x4($s0)
/* 1900 */ addiu  $s0, $s0, 0x4
/* 1904 */ bne    $s1, $a0, .L18BC
/* 1908 */ nop
.L190C:
/* 190C */ lw     $ra, 0x34($sp)
/* 1910 */ lw     $s0, 0x28($sp)
/* 1914 */ lw     $s1, 0x2C($sp)
/* 1918 */ jr     $ra
/* 191C */ addiu  $sp, $sp, 0x38

# command 22: frees the loaded textures of a list
glabel Trigger_freeTextures
/* 1920 */ lui    $gp, 0x0
/* 1924 */ ori    $gp, $gp, 0x0
/* 1928 */ nop
/* 192C */ addiu  $sp, $sp, -0x28
/* 1930 */ sw     $ra, 0x24($sp)
/* 1934 */ sw     $gp, 0x20($sp)
/* 1938 */ sw     $s1, 0x1C($sp)
/* 193C */ sw     $s0, 0x18($sp)
/* 1940 */ sw     $a0, 0x28($sp)
/* 1944 */ andi   $a1, $a0, 0xFFFF
/* 1948 */ lw     $t9, GOT_mapSetupGetList($gp)
/* 194C */ addiu  $a0, $a1, 0x2
/* 1950 */ jalr   $t9
/* 1954 */ nop
/* 1958 */ beqz   $v0, .L19AC
/* 195C */ lw     $gp, 0x20($sp)
/* 1960 */ lw     $t6, 0x0($v0)
/* 1964 */ addiu  $s1, $zero, -0x1
/* 1968 */ or     $s0, $v0, $zero
/* 196C */ beq    $s1, $t6, .L19AC
/* 1970 */ or     $a0, $t6, $zero
.L1974:
/* 1974 */ lw     $t9, GOT_func_8003E960($gp)
/* 1978 */ jalr   $t9
/* 197C */ nop
/* 1980 */ lw     $gp, 0x20($sp)
/* 1984 */ beqz   $v0, .L199C
/* 1988 */ or     $a0, $v0, $zero
/* 198C */ lw     $t9, GOT_texFree($gp)
/* 1990 */ jalr   $t9
/* 1994 */ nop
/* 1998 */ lw     $gp, 0x20($sp)
.L199C:
/* 199C */ lw     $a0, 0x4($s0)
/* 19A0 */ addiu  $s0, $s0, 0x4
/* 19A4 */ bne    $s1, $a0, .L1974
/* 19A8 */ nop
.L19AC:
/* 19AC */ lw     $ra, 0x24($sp)
/* 19B0 */ lw     $s0, 0x18($sp)
/* 19B4 */ lw     $s1, 0x1C($sp)
/* 19B8 */ jr     $ra
/* 19BC */ addiu  $sp, $sp, 0x28

# TriggerPoint: radius, and a model to show it
glabel Trigger_initPoint
/* 19C0 */ lui    $gp, 0x0
/* 19C4 */ ori    $gp, $gp, 0x0
/* 19C8 */ nop
/* 19CC */ lw     $t0, GOT_data($gp)
/* 19D0 */ addiu  $sp, $sp, -0x48
/* 19D4 */ sw     $ra, 0x1C($sp)
/* 19D8 */ sw     $gp, 0x18($sp)
/* 19DC */ or     $a2, $a0, $zero
/* 19E0 */ or     $a3, $a1, $zero
/* 19E4 */ addiu  $t0, $t0, %lo(data_0)
/* 19E8 */ lw     $t6, 0x0($t0)
/* 19EC */ addiu  $a0, $zero, 0x55
/* 19F0 */ bnez   $t6, .L1A38
/* 19F4 */ nop
/* 19F8 */ lw     $t9, GOT_modelLoadNow($gp)
/* 19FC */ or     $a1, $zero, $zero
/* 1A00 */ sw     $a2, 0x48($sp)
/* 1A04 */ jalr   $t9
/* 1A08 */ sw     $a3, 0x4C($sp)
/* 1A0C */ lw     $gp, 0x18($sp)
/* 1A10 */ addiu  $t7, $zero, 0x1
/* 1A14 */ lw     $a2, 0x48($sp)
/* 1A18 */ lw     $v1, GOT_bss($gp)
/* 1A1C */ lw     $t0, GOT_data($gp)
/* 1A20 */ lw     $a3, 0x4C($sp)
/* 1A24 */ addiu  $v1, $v1, %lo(bss_0)
/* 1A28 */ addiu  $t0, $t0, %lo(data_0)
/* 1A2C */ sw     $v0, 0x0($t0)
/* 1A30 */ b      .L1A4C
/* 1A34 */ sh     $t7, 0x0($v1)
.L1A38:
/* 1A38 */ lw     $v1, GOT_bss($gp)
/* 1A3C */ addiu  $v1, $v1, %lo(bss_0)
/* 1A40 */ lh     $t8, 0x0($v1)
/* 1A44 */ addiu  $t9, $t8, 0x1
/* 1A48 */ sh     $t9, 0x0($v1)
.L1A4C:
/* 1A4C */ lbu    $t1, 0x3A($a3)
/* 1A50 */ lw     $v1, 0xB8($a2)
/* 1A54 */ sll    $t2, $t1, 1
/* 1A58 */ mtc1   $t2, $f4
/* 1A5C */ nop
/* 1A60 */ cvt.s.w $f16, $f4
/* 1A64 */ mul.s  $f6, $f16, $f16
/* 1A68 */ swc1   $f6, 0x4($v1)
/* 1A6C */ sh     $zero, 0x4($a2)
/* 1A70 */ sh     $zero, 0x2($a2)
/* 1A74 */ lbu    $t3, 0x3D($a3)
/* 1A78 */ sll    $t4, $t3, 8
/* 1A7C */ sh     $t4, 0x0($a2)
/* 1A80 */ lw     $a0, 0x0($t0)
/* 1A84 */ lw     $t9, GOT_sqrtf($gp)
/* 1A88 */ lw     $a1, 0x0($a0)
/* 1A8C */ lw     $v0, 0x4($a1)
/* 1A90 */ lh     $t5, 0x10($v0)
/* 1A94 */ lh     $t6, 0x12($v0)
/* 1A98 */ lh     $t7, 0x14($v0)
/* 1A9C */ mtc1   $t5, $f8
/* 1AA0 */ mtc1   $t6, $f10
/* 1AA4 */ mtc1   $t7, $f18
/* 1AA8 */ cvt.s.w $f0, $f8
/* 1AAC */ swc1   $f16, 0x24($sp)
/* 1AB0 */ sw     $a2, 0x48($sp)
/* 1AB4 */ addiu  $v0, $v0, 0x10
/* 1AB8 */ cvt.s.w $f2, $f10
/* 1ABC */ mul.s  $f4, $f0, $f0
/* 1AC0 */ nop
/* 1AC4 */ mul.s  $f6, $f2, $f2
/* 1AC8 */ cvt.s.w $f14, $f18
/* 1ACC */ add.s  $f8, $f4, $f6
/* 1AD0 */ mul.s  $f10, $f14, $f14
/* 1AD4 */ jalr   $t9
/* 1AD8 */ add.s  $f12, $f8, $f10
/* 1ADC */ lwc1   $f16, 0x24($sp)
/* 1AE0 */ lw     $a2, 0x48($sp)
/* 1AE4 */ lw     $gp, 0x18($sp)
/* 1AE8 */ div.s  $f18, $f16, $f0
/* 1AEC */ swc1   $f18, 0x8($a2)
/* 1AF0 */ lw     $ra, 0x1C($sp)
/* 1AF4 */ jr     $ra
/* 1AF8 */ addiu  $sp, $sp, 0x48

# TriggerPoint: target within the radius of the point or of a curve, now and last frame
glabel Trigger_updatePoint
/* 1AFC */ lui    $gp, 0x0
/* 1B00 */ ori    $gp, $gp, 0x0
/* 1B04 */ nop
/* 1B08 */ addiu  $sp, $sp, -0x68
/* 1B0C */ sw     $s0, 0x2C($sp)
/* 1B10 */ or     $s0, $a0, $zero
/* 1B14 */ sw     $ra, 0x34($sp)
/* 1B18 */ sw     $gp, 0x30($sp)
/* 1B1C */ sdc1   $f20, 0x20($sp)
/* 1B20 */ sw     $a1, 0x6C($sp)
/* 1B24 */ lw     $v0, 0xB8($s0)
/* 1B28 */ lwc1   $f14, 0x18($s0)
/* 1B2C */ lwc1   $f16, 0x1C($s0)
/* 1B30 */ lwc1   $f4, 0x20($v0)
/* 1B34 */ lwc1   $f6, 0x24($v0)
/* 1B38 */ lwc1   $f18, 0x20($s0)
/* 1B3C */ sub.s  $f0, $f4, $f14
/* 1B40 */ lwc1   $f8, 0x28($v0)
/* 1B44 */ lw     $v1, 0x4C($s0)
/* 1B48 */ sub.s  $f2, $f6, $f16
/* 1B4C */ mul.s  $f10, $f0, $f0
/* 1B50 */ addiu  $t1, $s0, 0xC
/* 1B54 */ sub.s  $f12, $f8, $f18
/* 1B58 */ mul.s  $f4, $f2, $f2
/* 1B5C */ addiu  $t0, $s0, 0x14
/* 1B60 */ mul.s  $f8, $f12, $f12
/* 1B64 */ add.s  $f6, $f10, $f4
/* 1B68 */ add.s  $f10, $f6, $f8
/* 1B6C */ swc1   $f10, 0x5C($sp)
/* 1B70 */ lh     $t6, 0x38($v1)
/* 1B74 */ addiu  $v1, $s0, 0x10
/* 1B78 */ blez   $t6, .L1C30
/* 1B7C */ sw     $t6, 0x38($sp)
/* 1B80 */ lwc1   $f4, 0x34($v0)
/* 1B84 */ lw     $a2, 0x2C($v0)
/* 1B88 */ lw     $a3, 0x30($v0)
/* 1B8C */ lw     $t8, GOT_gDLL_curves($gp)
/* 1B90 */ sw     $t1, 0x44($sp)
/* 1B94 */ sw     $t0, 0x3C($sp)
/* 1B98 */ lw     $t8, 0x0($t8)
/* 1B9C */ sw     $v1, 0x40($sp)
/* 1BA0 */ sw     $v0, 0x60($sp)
/* 1BA4 */ sw     $t0, 0x1C($sp)
/* 1BA8 */ sw     $v1, 0x18($sp)
/* 1BAC */ sw     $t1, 0x14($sp)
/* 1BB0 */ swc1   $f4, 0x10($sp)
/* 1BB4 */ lw     $t9, 0x0($t8)
/* 1BB8 */ addiu  $a0, $zero, 0x7
/* 1BBC */ or     $a1, $t6, $zero
/* 1BC0 */ lw     $t9, 0x20($t9)  # gDLL_curves[7]
/* 1BC4 */ jalr   $t9
/* 1BC8 */ nop
/* 1BCC */ mtc1   $zero, $f6
/* 1BD0 */ lw     $gp, 0x30($sp)
/* 1BD4 */ lw     $v0, 0x60($sp)
/* 1BD8 */ c.lt.s $f0, $f6
/* 1BDC */ lw     $v1, 0x40($sp)
/* 1BE0 */ lw     $t0, 0x3C($sp)
/* 1BE4 */ mov.s  $f20, $f0
/* 1BE8 */ bc1f   .L1BF4
/* 1BEC */ lw     $a3, 0x44($sp)
/* 1BF0 */ neg.s  $f20, $f0
.L1BF4:
/* 1BF4 */ lw     $a0, 0x30($s0)
/* 1BF8 */ beql   $a0, $zero, .L1C60
/* 1BFC */ lwc1   $f0, 0x4($v0)
/* 1C00 */ lw     $t9, GOT_carrierFromWorld($gp)
/* 1C04 */ lwc1   $f12, 0x18($s0)
/* 1C08 */ lwc1   $f14, 0x1C($s0)
/* 1C0C */ lw     $a2, 0x20($s0)
/* 1C10 */ sw     $v0, 0x60($sp)
/* 1C14 */ sw     $a0, 0x18($sp)
/* 1C18 */ sw     $t0, 0x14($sp)
/* 1C1C */ jalr   $t9
/* 1C20 */ sw     $v1, 0x10($sp)
/* 1C24 */ lw     $gp, 0x30($sp)
/* 1C28 */ b      .L1C5C
/* 1C2C */ lw     $v0, 0x60($sp)
.L1C30:
/* 1C30 */ lwc1   $f8, 0x2C($v0)
/* 1C34 */ lwc1   $f10, 0x30($v0)
/* 1C38 */ lwc1   $f4, 0x34($v0)
/* 1C3C */ sub.s  $f0, $f8, $f14
/* 1C40 */ sub.s  $f2, $f10, $f16
/* 1C44 */ mul.s  $f6, $f0, $f0
/* 1C48 */ sub.s  $f12, $f4, $f18
/* 1C4C */ mul.s  $f8, $f2, $f2
/* 1C50 */ add.s  $f10, $f6, $f8
/* 1C54 */ mul.s  $f4, $f12, $f12
/* 1C58 */ add.s  $f20, $f10, $f4
.L1C5C:
/* 1C5C */ lwc1   $f0, 0x4($v0)
.L1C60:
/* 1C60 */ trunc.w.s $f10, $f20
/* 1C64 */ c.lt.s $f20, $f0
/* 1C68 */ nop
/* 1C6C */ bc1fl  .L1C9C
/* 1C70 */ lwc1   $f8, 0x5C($sp)
/* 1C74 */ lwc1   $f6, 0x5C($sp)
/* 1C78 */ c.lt.s $f6, $f0
/* 1C7C */ nop
/* 1C80 */ bc1f   .L1C90
/* 1C84 */ nop
/* 1C88 */ b      .L1CB8
/* 1C8C */ addiu  $a2, $zero, 0x2
.L1C90:
/* 1C90 */ b      .L1CB8
/* 1C94 */ addiu  $a2, $zero, 0x1
/* 1C98 */ lwc1   $f8, 0x5C($sp)
.L1C9C:
/* 1C9C */ addiu  $a2, $zero, -0x2
/* 1CA0 */ c.lt.s $f8, $f0
/* 1CA4 */ nop
/* 1CA8 */ bc1f   .L1CB8
/* 1CAC */ nop
/* 1CB0 */ b      .L1CB8
/* 1CB4 */ addiu  $a2, $zero, -0x1
.L1CB8:
/* 1CB8 */ lw     $t9, GOT_text($gp)
/* 1CBC */ mfc1   $a3, $f10
/* 1CC0 */ or     $a0, $s0, $zero
/* 1CC4 */ addiu  $t9, $t9, %lo(Trigger_runCommands)
/* 1CC8 */ jalr   $t9
/* 1CCC */ lw     $a1, 0x6C($sp)
/* 1CD0 */ lw     $gp, 0x30($sp)
/* 1CD4 */ lw     $ra, 0x34($sp)
/* 1CD8 */ ldc1   $f20, 0x20($sp)
/* 1CDC */ lw     $s0, 0x2C($sp)
/* 1CE0 */ jr     $ra
/* 1CE4 */ addiu  $sp, $sp, 0x68

# TriggerCylinder: square of the radius
glabel Trigger_initCylinder
/* 1CE8 */ lbu    $t6, 0x3A($a1)
/* 1CEC */ lw     $v0, 0xB8($a0)
/* 1CF0 */ sll    $t7, $t6, 1
/* 1CF4 */ mtc1   $t7, $f4
/* 1CF8 */ nop
/* 1CFC */ cvt.s.w $f6, $f4
/* 1D00 */ swc1   $f6, 0x4($v0)
/* 1D04 */ lwc1   $f0, 0x4($v0)
/* 1D08 */ mul.s  $f8, $f0, $f0
/* 1D0C */ swc1   $f8, 0x4($v0)
/* 1D10 */ jr     $ra
/* 1D14 */ nop

# TriggerCylinder: distance on the ground and height, now and last frame
glabel Trigger_updateCylinder
/* 1D18 */ lui    $gp, 0x0
/* 1D1C */ ori    $gp, $gp, 0x0
/* 1D20 */ nop
/* 1D24 */ addiu  $sp, $sp, -0x48
/* 1D28 */ sw     $ra, 0x1C($sp)
/* 1D2C */ sw     $gp, 0x18($sp)
/* 1D30 */ lw     $v1, 0x4C($a0)
/* 1D34 */ lw     $v0, 0xB8($a0)
/* 1D38 */ lbu    $t6, 0x3B($v1)
/* 1D3C */ sll    $t7, $t6, 1
/* 1D40 */ mtc1   $t7, $f4
/* 1D44 */ nop
/* 1D48 */ cvt.s.w $f6, $f4
/* 1D4C */ swc1   $f6, 0x24($sp)
/* 1D50 */ lwc1   $f2, 0x18($a0)
/* 1D54 */ lwc1   $f8, 0x20($v0)
/* 1D58 */ lwc1   $f16, 0x20($a0)
/* 1D5C */ lwc1   $f4, 0x28($v0)
/* 1D60 */ sub.s  $f0, $f8, $f2
/* 1D64 */ lwc1   $f12, 0x1C($a0)
/* 1D68 */ lwc1   $f10, 0x24($v0)
/* 1D6C */ sub.s  $f14, $f4, $f16
/* 1D70 */ mul.s  $f6, $f0, $f0
/* 1D74 */ sub.s  $f18, $f10, $f12
/* 1D78 */ mul.s  $f8, $f14, $f14
/* 1D7C */ add.s  $f10, $f6, $f8
/* 1D80 */ swc1   $f10, 0x3C($sp)
/* 1D84 */ lwc1   $f6, 0x30($v0)
/* 1D88 */ lwc1   $f4, 0x2C($v0)
/* 1D8C */ sub.s  $f8, $f6, $f12
/* 1D90 */ sub.s  $f0, $f4, $f2
/* 1D94 */ swc1   $f8, 0x30($sp)
/* 1D98 */ lwc1   $f4, 0x34($v0)
/* 1D9C */ mul.s  $f6, $f0, $f0
/* 1DA0 */ sub.s  $f14, $f4, $f16
/* 1DA4 */ lwc1   $f4, 0x30($sp)
/* 1DA8 */ mul.s  $f8, $f14, $f14
/* 1DAC */ add.s  $f12, $f6, $f8
/* 1DB0 */ lwc1   $f8, 0x24($sp)
/* 1DB4 */ lwc1   $f6, 0x30($sp)
/* 1DB8 */ c.eq.s $f12, $f10
/* 1DBC */ nop
/* 1DC0 */ bc1fl  .L1DD4
/* 1DC4 */ lwc1   $f2, 0x4($v0)
/* 1DC8 */ c.eq.s $f18, $f4
/* 1DCC */ nop
/* 1DD0 */ lwc1   $f2, 0x4($v0)
.L1DD4:
/* 1DD4 */ c.lt.s $f12, $f2
/* 1DD8 */ nop
/* 1DDC */ bc1fl  .L1E68
/* 1DE0 */ lwc1   $f6, 0x3C($sp)
/* 1DE4 */ mtc1   $zero, $f14
/* 1DE8 */ lwc1   $f0, 0x30($sp)
/* 1DEC */ lwc1   $f10, 0x3C($sp)
/* 1DF0 */ c.lt.s $f6, $f14
/* 1DF4 */ nop
/* 1DF8 */ bc1f   .L1E08
/* 1DFC */ nop
/* 1E00 */ b      .L1E08
/* 1E04 */ neg.s  $f0, $f6
.L1E08:
/* 1E08 */ c.lt.s $f0, $f8
/* 1E0C */ nop
/* 1E10 */ bc1fl  .L1E68
/* 1E14 */ lwc1   $f6, 0x3C($sp)
/* 1E18 */ c.lt.s $f10, $f2
/* 1E1C */ lwc1   $f4, 0x24($sp)
/* 1E20 */ bc1f   .L1E5C
/* 1E24 */ nop
/* 1E28 */ c.lt.s $f18, $f14
/* 1E2C */ nop
/* 1E30 */ bc1fl  .L1E44
/* 1E34 */ mov.s  $f0, $f18
/* 1E38 */ b      .L1E44
/* 1E3C */ neg.s  $f0, $f18
/* 1E40 */ mov.s  $f0, $f18
.L1E44:
/* 1E44 */ c.lt.s $f0, $f4
/* 1E48 */ nop
/* 1E4C */ bc1f   .L1E5C
/* 1E50 */ nop
/* 1E54 */ b      .L1EB4
/* 1E58 */ addiu  $a2, $zero, 0x2
.L1E5C:
/* 1E5C */ b      .L1EB4
/* 1E60 */ addiu  $a2, $zero, 0x1
/* 1E64 */ lwc1   $f6, 0x3C($sp)
.L1E68:
/* 1E68 */ mtc1   $zero, $f14
/* 1E6C */ lwc1   $f8, 0x24($sp)
/* 1E70 */ c.lt.s $f6, $f2
/* 1E74 */ addiu  $a2, $zero, -0x2
/* 1E78 */ bc1f   .L1EB4
/* 1E7C */ nop
/* 1E80 */ c.lt.s $f18, $f14
/* 1E84 */ nop
/* 1E88 */ bc1fl  .L1E9C
/* 1E8C */ mov.s  $f0, $f18
/* 1E90 */ b      .L1E9C
/* 1E94 */ neg.s  $f0, $f18
/* 1E98 */ mov.s  $f0, $f18
.L1E9C:
/* 1E9C */ c.lt.s $f0, $f8
/* 1EA0 */ nop
/* 1EA4 */ bc1f   .L1EB4
/* 1EA8 */ nop
/* 1EAC */ b      .L1EB4
/* 1EB0 */ addiu  $a2, $zero, -0x1
.L1EB4:
/* 1EB4 */ trunc.w.s $f10, $f12
/* 1EB8 */ lw     $t9, GOT_text($gp)
/* 1EBC */ mfc1   $a3, $f10
/* 1EC0 */ addiu  $t9, $t9, %lo(Trigger_runCommands)
/* 1EC4 */ jalr   $t9
/* 1EC8 */ nop
/* 1ECC */ lw     $gp, 0x18($sp)
/* 1ED0 */ lw     $ra, 0x1C($sp)
/* 1ED4 */ addiu  $sp, $sp, 0x48
/* 1ED8 */ jr     $ra
/* 1EDC */ nop

# TriggerPlane: plane and bounding box from angles and size
glabel Trigger_initPlane
/* 1EE0 */ lui    $gp, 0x0
/* 1EE4 */ ori    $gp, $gp, 0x0
/* 1EE8 */ nop
/* 1EEC */ addiu  $sp, $sp, -0xD0
/* 1EF0 */ sw     $s0, 0x24($sp)
/* 1EF4 */ or     $s0, $a0, $zero
/* 1EF8 */ sw     $ra, 0x2C($sp)
/* 1EFC */ sw     $gp, 0x28($sp)
/* 1F00 */ or     $a2, $a1, $zero
/* 1F04 */ lw     $t6, GOT_data($gp)
/* 1F08 */ lw     $t6, %lo(data_4)($t6)
/* 1F0C */ bnez   $t6, .L1F4C
/* 1F10 */ nop
/* 1F14 */ lw     $t9, GOT_modelLoadNow($gp)
/* 1F18 */ addiu  $a0, $zero, 0x4E
/* 1F1C */ or     $a1, $zero, $zero
/* 1F20 */ jalr   $t9
/* 1F24 */ sw     $a2, 0xD4($sp)
/* 1F28 */ lw     $gp, 0x28($sp)
/* 1F2C */ addiu  $t7, $zero, 0x1
/* 1F30 */ lw     $a2, 0xD4($sp)
/* 1F34 */ lw     $v1, GOT_bss($gp)
/* 1F38 */ lw     $at, GOT_data($gp)
/* 1F3C */ addiu  $v1, $v1, %lo(bss_2)
/* 1F40 */ sw     $v0, %lo(data_4)($at)
/* 1F44 */ b      .L1F60
/* 1F48 */ sh     $t7, 0x0($v1)
.L1F4C:
/* 1F4C */ lw     $v1, GOT_bss($gp)
/* 1F50 */ addiu  $v1, $v1, %lo(bss_2)
/* 1F54 */ lh     $t8, 0x0($v1)
/* 1F58 */ addiu  $t9, $t8, 0x1
/* 1F5C */ sh     $t9, 0x0($v1)
.L1F60:
/* 1F60 */ lbu    $t2, 0x3D($a2)
/* 1F64 */ mtc1   $zero, $f2
/* 1F68 */ lw     $t0, 0xB8($s0)
/* 1F6C */ sll    $t3, $t2, 10
/* 1F70 */ sh     $t3, 0x0($s0)
/* 1F74 */ lbu    $t4, 0x3E($a2)
/* 1F78 */ lui    $at, 0x4F80
/* 1F7C */ sll    $t5, $t4, 8
/* 1F80 */ sh     $t5, 0x2($s0)
/* 1F84 */ lbu    $t6, 0x3A($a2)
/* 1F88 */ mtc1   $t6, $f4
/* 1F8C */ bgez   $t6, .L1FA0
/* 1F90 */ cvt.s.w $f6, $f4
/* 1F94 */ mtc1   $at, $f8
/* 1F98 */ nop
/* 1F9C */ add.s  $f6, $f6, $f8
.L1FA0:
/* 1FA0 */ lui    $at, 0x3D80
/* 1FA4 */ mtc1   $at, $f10
/* 1FA8 */ lw     $t7, 0x50($s0)
/* 1FAC */ lh     $t8, 0x0($s0)
/* 1FB0 */ mul.s  $f0, $f6, $f10
/* 1FB4 */ lwc1   $f16, 0x4($t7)
/* 1FB8 */ lui    $at, 0x3F80
/* 1FBC */ mtc1   $at, $f4
/* 1FC0 */ addiu  $a0, $sp, 0x68
/* 1FC4 */ addiu  $a1, $sp, 0xA8
/* 1FC8 */ mul.s  $f18, $f16, $f0
/* 1FCC */ swc1   $f18, 0x8($s0)
/* 1FD0 */ sh     $t8, 0xA8($sp)
/* 1FD4 */ lh     $t9, 0x2($s0)
/* 1FD8 */ sh     $t9, 0xAA($sp)
/* 1FDC */ lh     $t1, 0x4($s0)
/* 1FE0 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 1FE4 */ swc1   $f2, 0xB4($sp)
/* 1FE8 */ swc1   $f2, 0xB8($sp)
/* 1FEC */ swc1   $f2, 0xBC($sp)
/* 1FF0 */ sw     $t0, 0xCC($sp)
/* 1FF4 */ swc1   $f4, 0xB0($sp)
/* 1FF8 */ jalr   $t9
/* 1FFC */ sh     $t1, 0xAC($sp)
/* 2000 */ lw     $gp, 0x28($sp)
/* 2004 */ mtc1   $zero, $f2
/* 2008 */ addiu  $t2, $sp, 0x64
/* 200C */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 2010 */ addiu  $t3, $sp, 0x60
/* 2014 */ addiu  $t4, $sp, 0x5C
/* 2018 */ mfc1   $a1, $f2
/* 201C */ mfc1   $a2, $f2
/* 2020 */ sw     $t4, 0x18($sp)
/* 2024 */ sw     $t3, 0x14($sp)
/* 2028 */ sw     $t2, 0x10($sp)
/* 202C */ addiu  $a0, $sp, 0x68
/* 2030 */ jalr   $t9
/* 2034 */ lui    $a3, 0x3F80
/* 2038 */ lw     $t0, 0xCC($sp)
/* 203C */ lwc1   $f8, 0x64($sp)
/* 2040 */ lw     $gp, 0x28($sp)
/* 2044 */ swc1   $f8, 0x10($t0)
/* 2048 */ lwc1   $f6, 0x60($sp)
/* 204C */ lw     $v1, GOT_data($gp)
/* 2050 */ swc1   $f6, 0x14($t0)
/* 2054 */ lwc1   $f10, 0x5C($sp)
/* 2058 */ swc1   $f10, 0x18($t0)
/* 205C */ lwc1   $f18, 0x64($sp)
/* 2060 */ lwc1   $f16, 0x18($s0)
/* 2064 */ lwc1   $f6, 0x60($sp)
/* 2068 */ lwc1   $f8, 0x1C($s0)
/* 206C */ mul.s  $f4, $f16, $f18
/* 2070 */ lwc1   $f18, 0x20($s0)
/* 2074 */ mul.s  $f10, $f8, $f6
/* 2078 */ lwc1   $f8, 0x5C($sp)
/* 207C */ mul.s  $f6, $f18, $f8
/* 2080 */ add.s  $f16, $f4, $f10
/* 2084 */ add.s  $f4, $f16, $f6
/* 2088 */ neg.s  $f10, $f4
/* 208C */ swc1   $f10, 0x1C($t0)
/* 2090 */ lw     $v1, %lo(data_4)($v1)
/* 2094 */ lw     $a0, 0x0($v1)
/* 2098 */ addiu  $v1, $zero, 0x1
/* 209C */ lw     $v0, 0x4($a0)
/* 20A0 */ lh     $t5, 0x10($v0)
/* 20A4 */ addiu  $v0, $v0, 0x10
/* 20A8 */ mtc1   $t5, $f18
/* 20AC */ nop
/* 20B0 */ cvt.s.w $f8, $f18
/* 20B4 */ swc1   $f8, 0x40($sp)
/* 20B8 */ lwc1   $f16, 0x40($sp)
/* 20BC */ swc1   $f16, 0x50($sp)
/* 20C0 */ lh     $t6, 0x2($v0)
/* 20C4 */ mtc1   $t6, $f6
/* 20C8 */ nop
/* 20CC */ cvt.s.w $f4, $f6
/* 20D0 */ swc1   $f4, 0x44($sp)
/* 20D4 */ lwc1   $f10, 0x44($sp)
/* 20D8 */ swc1   $f10, 0x48($sp)
/* 20DC */ lh     $t7, 0x4($v0)
/* 20E0 */ mtc1   $t7, $f18
/* 20E4 */ addiu  $t7, $sp, 0x50
/* 20E8 */ cvt.s.w $f8, $f18
/* 20EC */ swc1   $f8, 0x3C($sp)
/* 20F0 */ lwc1   $f16, 0x3C($sp)
/* 20F4 */ swc1   $f16, 0x4C($sp)
/* 20F8 */ lh     $t8, 0x62($a0)
/* 20FC */ slti   $at, $t8, 0x2
/* 2100 */ bnez   $at, .L2210
/* 2104 */ addiu  $t8, $sp, 0x48
/* 2108 */ lh     $t9, 0x0($v0)
.L210C:
/* 210C */ lwc1   $f4, 0x50($sp)
/* 2110 */ mtc1   $t9, $f6
/* 2114 */ nop
/* 2118 */ cvt.s.w $f0, $f6
/* 211C */ c.lt.s $f0, $f4
/* 2120 */ nop
/* 2124 */ bc1fl  .L2144
/* 2128 */ lwc1   $f18, 0x40($sp)
/* 212C */ swc1   $f0, 0x50($sp)
/* 2130 */ lh     $t1, 0x0($v0)
/* 2134 */ mtc1   $t1, $f10
/* 2138 */ nop
/* 213C */ cvt.s.w $f0, $f10
/* 2140 */ lwc1   $f18, 0x40($sp)
.L2144:
/* 2144 */ c.lt.s $f18, $f0
/* 2148 */ nop
/* 214C */ bc1fl  .L215C
/* 2150 */ lh     $t2, 0x2($v0)
/* 2154 */ swc1   $f0, 0x40($sp)
/* 2158 */ lh     $t2, 0x2($v0)
.L215C:
/* 215C */ lwc1   $f16, 0x48($sp)
/* 2160 */ mtc1   $t2, $f8
/* 2164 */ nop
/* 2168 */ cvt.s.w $f0, $f8
/* 216C */ c.lt.s $f0, $f16
/* 2170 */ nop
/* 2174 */ bc1fl  .L2194
/* 2178 */ lwc1   $f4, 0x44($sp)
/* 217C */ swc1   $f0, 0x48($sp)
/* 2180 */ lh     $t3, 0x2($v0)
/* 2184 */ mtc1   $t3, $f6
/* 2188 */ nop
/* 218C */ cvt.s.w $f0, $f6
/* 2190 */ lwc1   $f4, 0x44($sp)
.L2194:
/* 2194 */ c.lt.s $f4, $f0
/* 2198 */ nop
/* 219C */ bc1fl  .L21AC
/* 21A0 */ lh     $t4, 0x4($v0)
/* 21A4 */ swc1   $f0, 0x44($sp)
/* 21A8 */ lh     $t4, 0x4($v0)
.L21AC:
/* 21AC */ lwc1   $f18, 0x4C($sp)
/* 21B0 */ mtc1   $t4, $f10
/* 21B4 */ nop
/* 21B8 */ cvt.s.w $f0, $f10
/* 21BC */ c.lt.s $f0, $f18
/* 21C0 */ nop
/* 21C4 */ bc1fl  .L21E4
/* 21C8 */ lwc1   $f16, 0x3C($sp)
/* 21CC */ swc1   $f0, 0x4C($sp)
/* 21D0 */ lh     $t5, 0x4($v0)
/* 21D4 */ mtc1   $t5, $f8
/* 21D8 */ nop
/* 21DC */ cvt.s.w $f0, $f8
/* 21E0 */ lwc1   $f16, 0x3C($sp)
.L21E4:
/* 21E4 */ c.lt.s $f16, $f0
/* 21E8 */ nop
/* 21EC */ bc1fl  .L21FC
/* 21F0 */ lh     $t6, 0x62($a0)
/* 21F4 */ swc1   $f0, 0x3C($sp)
/* 21F8 */ lh     $t6, 0x62($a0)
.L21FC:
/* 21FC */ addiu  $v1, $v1, 0x1
/* 2200 */ addiu  $v0, $v0, 0x10
/* 2204 */ slt    $at, $v1, $t6
/* 2208 */ bnel   $at, $zero, .L210C
/* 220C */ lh     $t9, 0x0($v0)
.L2210:
/* 2210 */ addiu  $t9, $sp, 0x4C
/* 2214 */ lwc1   $f2, 0x50($sp)
/* 2218 */ lwc1   $f12, 0x48($sp)
/* 221C */ lwc1   $f14, 0x4C($sp)
/* 2220 */ sw     $t9, 0x18($sp)
/* 2224 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 2228 */ mfc1   $a1, $f2
/* 222C */ mfc1   $a2, $f12
/* 2230 */ mfc1   $a3, $f14
/* 2234 */ addiu  $a0, $sp, 0x68
/* 2238 */ sw     $t7, 0x10($sp)
/* 223C */ sw     $t8, 0x14($sp)
/* 2240 */ jalr   $t9
/* 2244 */ sw     $t0, 0xCC($sp)
/* 2248 */ lw     $gp, 0x28($sp)
/* 224C */ lwc1   $f2, 0x44($sp)
/* 2250 */ lwc1   $f12, 0x3C($sp)
/* 2254 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 2258 */ addiu  $t1, $sp, 0x40
/* 225C */ addiu  $t2, $sp, 0x44
/* 2260 */ addiu  $t3, $sp, 0x3C
/* 2264 */ mfc1   $a2, $f2
/* 2268 */ mfc1   $a3, $f12
/* 226C */ sw     $t3, 0x18($sp)
/* 2270 */ sw     $t2, 0x14($sp)
/* 2274 */ sw     $t1, 0x10($sp)
/* 2278 */ addiu  $a0, $sp, 0x68
/* 227C */ jalr   $t9
/* 2280 */ lw     $a1, 0x40($sp)
/* 2284 */ lwc1   $f2, 0x50($sp)
/* 2288 */ lwc1   $f12, 0x40($sp)
/* 228C */ lw     $gp, 0x28($sp)
/* 2290 */ lw     $t0, 0xCC($sp)
/* 2294 */ c.lt.s $f12, $f2
/* 2298 */ nop
/* 229C */ bc1fl  .L22B0
/* 22A0 */ lwc1   $f2, 0x44($sp)
/* 22A4 */ swc1   $f12, 0x50($sp)
/* 22A8 */ swc1   $f2, 0x40($sp)
/* 22AC */ lwc1   $f2, 0x44($sp)
.L22B0:
/* 22B0 */ lwc1   $f12, 0x48($sp)
/* 22B4 */ c.lt.s $f2, $f12
/* 22B8 */ nop
/* 22BC */ bc1fl  .L22D0
/* 22C0 */ lwc1   $f12, 0x3C($sp)
/* 22C4 */ swc1   $f12, 0x44($sp)
/* 22C8 */ swc1   $f2, 0x48($sp)
/* 22CC */ lwc1   $f12, 0x3C($sp)
.L22D0:
/* 22D0 */ lwc1   $f14, 0x4C($sp)
/* 22D4 */ c.lt.s $f12, $f14
/* 22D8 */ nop
/* 22DC */ bc1fl  .L22F0
/* 22E0 */ lwc1   $f6, 0x8($s0)
/* 22E4 */ swc1   $f14, 0x3C($sp)
/* 22E8 */ swc1   $f12, 0x4C($sp)
/* 22EC */ lwc1   $f6, 0x8($s0)
.L22F0:
/* 22F0 */ lwc1   $f4, 0x50($sp)
/* 22F4 */ lwc1   $f18, 0x18($s0)
/* 22F8 */ lui    $at, 0x4311
/* 22FC */ mul.s  $f10, $f6, $f4
/* 2300 */ add.s  $f8, $f18, $f10
/* 2304 */ swc1   $f8, 0x38($t0)
/* 2308 */ lwc1   $f16, 0x8($s0)
/* 230C */ lwc1   $f6, 0x48($sp)
/* 2310 */ lwc1   $f18, 0x1C($s0)
/* 2314 */ mul.s  $f4, $f16, $f6
/* 2318 */ add.s  $f10, $f18, $f4
/* 231C */ swc1   $f10, 0x3C($t0)
/* 2320 */ lwc1   $f8, 0x8($s0)
/* 2324 */ lwc1   $f16, 0x4C($sp)
/* 2328 */ lwc1   $f18, 0x20($s0)
/* 232C */ mul.s  $f6, $f8, $f16
/* 2330 */ add.s  $f4, $f18, $f6
/* 2334 */ swc1   $f4, 0x40($t0)
/* 2338 */ lwc1   $f10, 0x8($s0)
/* 233C */ lwc1   $f8, 0x40($sp)
/* 2340 */ lwc1   $f18, 0x18($s0)
/* 2344 */ mul.s  $f16, $f10, $f8
/* 2348 */ add.s  $f6, $f18, $f16
/* 234C */ swc1   $f6, 0x44($t0)
/* 2350 */ lwc1   $f4, 0x8($s0)
/* 2354 */ lwc1   $f10, 0x44($sp)
/* 2358 */ lwc1   $f18, 0x1C($s0)
/* 235C */ mul.s  $f8, $f4, $f10
/* 2360 */ add.s  $f16, $f18, $f8
/* 2364 */ swc1   $f16, 0x48($t0)
/* 2368 */ lwc1   $f6, 0x8($s0)
/* 236C */ lwc1   $f4, 0x3C($sp)
/* 2370 */ lwc1   $f18, 0x20($s0)
/* 2374 */ mul.s  $f10, $f6, $f4
/* 2378 */ mtc1   $at, $f6
/* 237C */ add.s  $f8, $f18, $f10
/* 2380 */ swc1   $f8, 0x4C($t0)
/* 2384 */ lwc1   $f16, 0x8($s0)
/* 2388 */ mul.s  $f0, $f16, $f6
/* 238C */ nop
/* 2390 */ mul.s  $f4, $f0, $f0
/* 2394 */ swc1   $f4, 0x4($t0)
/* 2398 */ lw     $ra, 0x2C($sp)
/* 239C */ lw     $s0, 0x24($sp)
/* 23A0 */ jr     $ra
/* 23A4 */ addiu  $sp, $sp, 0xD0

# TriggerPlane: side of the plane now and last frame; crossing must lie in the box
glabel Trigger_updatePlane
/* 23A8 */ lui    $gp, 0x0
/* 23AC */ ori    $gp, $gp, 0x0
/* 23B0 */ nop
/* 23B4 */ addiu  $sp, $sp, -0x88
/* 23B8 */ mtc1   $zero, $f2
/* 23BC */ sw     $ra, 0x1C($sp)
/* 23C0 */ sw     $gp, 0x18($sp)
/* 23C4 */ lw     $v0, 0xB8($a0)
/* 23C8 */ addiu  $at, $zero, 0x1
/* 23CC */ lwc1   $f4, 0x20($v0)
/* 23D0 */ lwc1   $f18, 0x10($v0)
/* 23D4 */ swc1   $f4, 0x54($sp)
/* 23D8 */ lwc1   $f8, 0x24($v0)
/* 23DC */ lwc1   $f12, 0x14($v0)
/* 23E0 */ swc1   $f8, 0x4C($sp)
/* 23E4 */ lwc1   $f6, 0x4C($sp)
/* 23E8 */ mul.s  $f10, $f12, $f6
/* 23EC */ swc1   $f10, 0x48($sp)
/* 23F0 */ lwc1   $f4, 0x28($v0)
/* 23F4 */ lwc1   $f14, 0x18($v0)
/* 23F8 */ lwc1   $f10, 0x54($sp)
/* 23FC */ swc1   $f4, 0x40($sp)
/* 2400 */ lwc1   $f8, 0x40($sp)
/* 2404 */ mul.s  $f6, $f14, $f8
/* 2408 */ lwc1   $f8, 0x48($sp)
/* 240C */ mul.s  $f4, $f18, $f10
/* 2410 */ swc1   $f6, 0x3C($sp)
/* 2414 */ lwc1   $f10, 0x3C($sp)
/* 2418 */ lwc1   $f16, 0x1C($v0)
/* 241C */ add.s  $f6, $f4, $f8
/* 2420 */ lwc1   $f8, 0x2C($v0)
/* 2424 */ add.s  $f4, $f6, $f10
/* 2428 */ swc1   $f8, 0x34($sp)
/* 242C */ lwc1   $f6, 0x30($v0)
/* 2430 */ add.s  $f0, $f4, $f16
/* 2434 */ lwc1   $f4, 0x34($sp)
/* 2438 */ swc1   $f6, 0x30($sp)
/* 243C */ lwc1   $f10, 0x34($v0)
/* 2440 */ mul.s  $f8, $f18, $f4
/* 2444 */ lwc1   $f6, 0x30($sp)
/* 2448 */ swc1   $f10, 0x2C($sp)
/* 244C */ mul.s  $f10, $f12, $f6
/* 2450 */ lwc1   $f6, 0x2C($sp)
/* 2454 */ add.s  $f4, $f8, $f10
/* 2458 */ mul.s  $f8, $f14, $f6
/* 245C */ add.s  $f10, $f4, $f8
/* 2460 */ add.s  $f6, $f10, $f16
/* 2464 */ c.lt.s $f6, $f2
/* 2468 */ swc1   $f6, 0x7C($sp)
/* 246C */ bc1fl  .L2498
/* 2470 */ c.lt.s $f0, $f2
/* 2474 */ c.lt.s $f0, $f2
/* 2478 */ nop
/* 247C */ bc1f   .L248C
/* 2480 */ nop
/* 2484 */ b      .L24AC
/* 2488 */ addiu  $a2, $zero, 0x2
.L248C:
/* 248C */ b      .L24AC
/* 2490 */ addiu  $a2, $zero, 0x1
/* 2494 */ c.lt.s $f0, $f2
.L2498:
/* 2498 */ addiu  $a2, $zero, -0x2
/* 249C */ bc1f   .L24AC
/* 24A0 */ nop
/* 24A4 */ b      .L24AC
/* 24A8 */ addiu  $a2, $zero, -0x1
.L24AC:
/* 24AC */ swc1   $f12, 0x50($sp)
/* 24B0 */ swc1   $f14, 0x44($sp)
/* 24B4 */ beq    $a2, $at, .L24D4
/* 24B8 */ swc1   $f16, 0x38($sp)
/* 24BC */ addiu  $at, $zero, -0x1
/* 24C0 */ bnel   $a2, $at, .L2600
/* 24C4 */ lw     $ra, 0x1C($sp)
/* 24C8 */ swc1   $f12, 0x50($sp)
/* 24CC */ swc1   $f14, 0x44($sp)
/* 24D0 */ swc1   $f16, 0x38($sp)
.L24D4:
/* 24D4 */ lwc1   $f4, 0x34($sp)
/* 24D8 */ lwc1   $f8, 0x54($sp)
/* 24DC */ lwc1   $f10, 0x30($sp)
/* 24E0 */ lwc1   $f6, 0x4C($sp)
/* 24E4 */ sub.s  $f0, $f4, $f8
/* 24E8 */ lwc1   $f4, 0x2C($sp)
/* 24EC */ swc1   $f6, 0x20($sp)
/* 24F0 */ sub.s  $f12, $f10, $f6
/* 24F4 */ lwc1   $f10, 0x40($sp)
/* 24F8 */ lwc1   $f6, 0x48($sp)
/* 24FC */ sub.s  $f14, $f4, $f10
/* 2500 */ swc1   $f10, 0x24($sp)
/* 2504 */ lwc1   $f10, 0x50($sp)
/* 2508 */ neg.s  $f4, $f18
/* 250C */ mul.s  $f4, $f4, $f8
/* 2510 */ sub.s  $f4, $f4, $f6
/* 2514 */ lwc1   $f6, 0x3C($sp)
/* 2518 */ sub.s  $f4, $f4, $f6
/* 251C */ lwc1   $f6, 0x38($sp)
/* 2520 */ sub.s  $f4, $f4, $f6
/* 2524 */ mul.s  $f6, $f18, $f0
/* 2528 */ nop
/* 252C */ mul.s  $f10, $f10, $f12
/* 2530 */ add.s  $f6, $f6, $f10
/* 2534 */ lwc1   $f10, 0x44($sp)
/* 2538 */ mul.s  $f10, $f10, $f14
/* 253C */ add.s  $f6, $f6, $f10
/* 2540 */ div.s  $f2, $f4, $f6
/* 2544 */ lwc1   $f4, 0x20($sp)
/* 2548 */ mul.s  $f10, $f2, $f0
/* 254C */ nop
/* 2550 */ mul.s  $f6, $f2, $f12
/* 2554 */ add.s  $f16, $f8, $f10
/* 2558 */ mul.s  $f10, $f2, $f14
/* 255C */ lwc1   $f8, 0x24($sp)
/* 2560 */ add.s  $f0, $f4, $f6
/* 2564 */ lwc1   $f4, 0x38($v0)
/* 2568 */ c.le.s $f4, $f16
/* 256C */ add.s  $f18, $f8, $f10
/* 2570 */ bc1f   .L25FC
/* 2574 */ nop
/* 2578 */ lwc1   $f6, 0x44($v0)
/* 257C */ c.le.s $f16, $f6
/* 2580 */ nop
/* 2584 */ bc1fl  .L2600
/* 2588 */ lw     $ra, 0x1C($sp)
/* 258C */ lwc1   $f8, 0x3C($v0)
/* 2590 */ c.le.s $f8, $f0
/* 2594 */ nop
/* 2598 */ bc1fl  .L2600
/* 259C */ lw     $ra, 0x1C($sp)
/* 25A0 */ lwc1   $f10, 0x48($v0)
/* 25A4 */ c.le.s $f0, $f10
/* 25A8 */ nop
/* 25AC */ bc1fl  .L2600
/* 25B0 */ lw     $ra, 0x1C($sp)
/* 25B4 */ lwc1   $f4, 0x40($v0)
/* 25B8 */ c.le.s $f4, $f18
/* 25BC */ nop
/* 25C0 */ bc1fl  .L2600
/* 25C4 */ lw     $ra, 0x1C($sp)
/* 25C8 */ lwc1   $f6, 0x4C($v0)
/* 25CC */ lwc1   $f8, 0x7C($sp)
/* 25D0 */ c.le.s $f18, $f6
/* 25D4 */ nop
/* 25D8 */ bc1fl  .L2600
/* 25DC */ lw     $ra, 0x1C($sp)
/* 25E0 */ trunc.w.s $f10, $f8
/* 25E4 */ lw     $t9, GOT_text($gp)
/* 25E8 */ mfc1   $a3, $f10
/* 25EC */ addiu  $t9, $t9, %lo(Trigger_runCommands)
/* 25F0 */ jalr   $t9
/* 25F4 */ nop
/* 25F8 */ lw     $gp, 0x18($sp)
.L25FC:
/* 25FC */ lw     $ra, 0x1C($sp)
.L2600:
/* 2600 */ addiu  $sp, $sp, 0x88
/* 2604 */ jr     $ra
/* 2608 */ nop

# TriggerArea: two angles from the placement
glabel Trigger_initArea
/* 260C */ lbu    $t6, 0x3D($a1)
/* 2610 */ sll    $t7, $t6, 8
/* 2614 */ sh     $t7, 0x0($a0)
/* 2618 */ lbu    $t8, 0x3E($a1)
/* 261C */ sh     $zero, 0x4($a0)
/* 2620 */ sll    $t9, $t8, 8
/* 2624 */ sh     $t9, 0x2($a0)
/* 2628 */ jr     $ra
/* 262C */ nop

# TriggerArea: target inside the box now and last frame
glabel Trigger_updateArea
/* 2630 */ lui    $gp, 0x0
/* 2634 */ ori    $gp, $gp, 0x0
/* 2638 */ nop
/* 263C */ addiu  $sp, $sp, -0x28
/* 2640 */ sw     $ra, 0x1C($sp)
/* 2644 */ sw     $gp, 0x18($sp)
/* 2648 */ sw     $a1, 0x2C($sp)
/* 264C */ lw     $t9, GOT_text($gp)
/* 2650 */ lw     $v1, 0xB8($a0)
/* 2654 */ sw     $a0, 0x28($sp)
/* 2658 */ addiu  $t9, $t9, %lo(Trigger_isInArea)
/* 265C */ addiu  $a1, $v1, 0x2C
/* 2660 */ jalr   $t9
/* 2664 */ sw     $v1, 0x24($sp)
/* 2668 */ lw     $gp, 0x18($sp)
/* 266C */ lw     $v1, 0x24($sp)
/* 2670 */ lw     $a0, 0x28($sp)
/* 2674 */ lw     $t9, GOT_text($gp)
/* 2678 */ sw     $v0, 0x20($sp)
/* 267C */ addiu  $a1, $v1, 0x20
/* 2680 */ addiu  $t9, $t9, %lo(Trigger_isInArea)
/* 2684 */ jalr   $t9
/* 2688 */ nop
/* 268C */ lw     $t6, 0x20($sp)
/* 2690 */ lw     $gp, 0x18($sp)
/* 2694 */ lw     $a0, 0x28($sp)
/* 2698 */ beqz   $t6, .L26E8
/* 269C */ nop
/* 26A0 */ bnez   $v0, .L26C8
/* 26A4 */ nop
/* 26A8 */ lw     $t9, GOT_text($gp)
/* 26AC */ lw     $a1, 0x2C($sp)
/* 26B0 */ addiu  $a2, $zero, 0x1
/* 26B4 */ addiu  $t9, $t9, %lo(Trigger_runCommands)
/* 26B8 */ jalr   $t9
/* 26BC */ or     $a3, $zero, $zero
/* 26C0 */ b      .L272C
/* 26C4 */ lw     $gp, 0x18($sp)
.L26C8:
/* 26C8 */ lw     $t9, GOT_text($gp)
/* 26CC */ lw     $a1, 0x2C($sp)
/* 26D0 */ addiu  $a2, $zero, 0x2
/* 26D4 */ addiu  $t9, $t9, %lo(Trigger_runCommands)
/* 26D8 */ jalr   $t9
/* 26DC */ or     $a3, $zero, $zero
/* 26E0 */ b      .L272C
/* 26E4 */ lw     $gp, 0x18($sp)
.L26E8:
/* 26E8 */ beqz   $v0, .L2710
/* 26EC */ nop
/* 26F0 */ lw     $t9, GOT_text($gp)
/* 26F4 */ lw     $a1, 0x2C($sp)
/* 26F8 */ addiu  $a2, $zero, -0x1
/* 26FC */ addiu  $t9, $t9, %lo(Trigger_runCommands)
/* 2700 */ jalr   $t9
/* 2704 */ or     $a3, $zero, $zero
/* 2708 */ b      .L272C
/* 270C */ lw     $gp, 0x18($sp)
.L2710:
/* 2710 */ lw     $t9, GOT_text($gp)
/* 2714 */ lw     $a1, 0x2C($sp)
/* 2718 */ addiu  $a2, $zero, -0x2
/* 271C */ addiu  $t9, $t9, %lo(Trigger_runCommands)
/* 2720 */ jalr   $t9
/* 2724 */ or     $a3, $zero, $zero
/* 2728 */ lw     $gp, 0x18($sp)
.L272C:
/* 272C */ lw     $ra, 0x1C($sp)
/* 2730 */ addiu  $sp, $sp, 0x28
/* 2734 */ jr     $ra
/* 2738 */ nop

# is a point inside the turned box?
glabel Trigger_isInArea
/* 273C */ lui    $gp, 0x0
/* 2740 */ ori    $gp, $gp, 0x0
/* 2744 */ nop
/* 2748 */ addiu  $sp, $sp, -0x30
/* 274C */ sw     $ra, 0x1C($sp)
/* 2750 */ sw     $gp, 0x18($sp)
/* 2754 */ sw     $a1, 0x34($sp)
/* 2758 */ lw     $t6, 0x34($sp)
/* 275C */ lw     $v0, 0x4C($a0)
/* 2760 */ lw     $t9, GOT_text($gp)
/* 2764 */ lwc1   $f4, 0x0($t6)
/* 2768 */ addiu  $a1, $sp, 0x2C
/* 276C */ addiu  $t9, $t9, %lo(Trigger_toLocal)
/* 2770 */ swc1   $f4, 0x2C($sp)
/* 2774 */ lwc1   $f6, 0x4($t6)
/* 2778 */ addiu  $a2, $sp, 0x28
/* 277C */ addiu  $a3, $sp, 0x24
/* 2780 */ swc1   $f6, 0x28($sp)
/* 2784 */ lwc1   $f8, 0x8($t6)
/* 2788 */ sw     $v0, 0x20($sp)
/* 278C */ jalr   $t9
/* 2790 */ swc1   $f8, 0x24($sp)
/* 2794 */ mtc1   $zero, $f0
/* 2798 */ lwc1   $f2, 0x2C($sp)
/* 279C */ lw     $gp, 0x18($sp)
/* 27A0 */ lw     $v0, 0x20($sp)
/* 27A4 */ c.lt.s $f2, $f0
/* 27A8 */ nop
/* 27AC */ bc1fl  .L27C0
/* 27B0 */ lwc1   $f2, 0x28($sp)
/* 27B4 */ neg.s  $f2, $f2
/* 27B8 */ swc1   $f2, 0x2C($sp)
/* 27BC */ lwc1   $f2, 0x28($sp)
.L27C0:
/* 27C0 */ c.lt.s $f2, $f0
/* 27C4 */ nop
/* 27C8 */ bc1fl  .L27DC
/* 27CC */ lwc1   $f2, 0x24($sp)
/* 27D0 */ neg.s  $f2, $f2
/* 27D4 */ swc1   $f2, 0x28($sp)
/* 27D8 */ lwc1   $f2, 0x24($sp)
.L27DC:
/* 27DC */ c.lt.s $f2, $f0
/* 27E0 */ nop
/* 27E4 */ bc1fl  .L27F8
/* 27E8 */ lbu    $t7, 0x3A($v0)
/* 27EC */ neg.s  $f2, $f2
/* 27F0 */ swc1   $f2, 0x24($sp)
/* 27F4 */ lbu    $t7, 0x3A($v0)
.L27F8:
/* 27F8 */ lwc1   $f18, 0x2C($sp)
/* 27FC */ lw     $ra, 0x1C($sp)
/* 2800 */ sll    $t8, $t7, 1
/* 2804 */ mtc1   $t8, $f10
/* 2808 */ nop
/* 280C */ cvt.s.w $f16, $f10
/* 2810 */ c.le.s $f18, $f16
/* 2814 */ nop
/* 2818 */ bc1fl  .L287C
/* 281C */ or     $v0, $zero, $zero
/* 2820 */ lbu    $t9, 0x3B($v0)
/* 2824 */ lwc1   $f8, 0x28($sp)
/* 2828 */ sll    $t0, $t9, 1
/* 282C */ mtc1   $t0, $f4
/* 2830 */ nop
/* 2834 */ cvt.s.w $f6, $f4
/* 2838 */ c.le.s $f8, $f6
/* 283C */ nop
/* 2840 */ bc1fl  .L287C
/* 2844 */ or     $v0, $zero, $zero
/* 2848 */ lbu    $t1, 0x3C($v0)
/* 284C */ lwc1   $f18, 0x24($sp)
/* 2850 */ sll    $t2, $t1, 1
/* 2854 */ mtc1   $t2, $f10
/* 2858 */ nop
/* 285C */ cvt.s.w $f16, $f10
/* 2860 */ c.le.s $f18, $f16
/* 2864 */ nop
/* 2868 */ bc1fl  .L287C
/* 286C */ or     $v0, $zero, $zero
/* 2870 */ b      .L287C
/* 2874 */ addiu  $v0, $zero, 0x1
/* 2878 */ or     $v0, $zero, $zero
.L287C:
/* 287C */ jr     $ra
/* 2880 */ addiu  $sp, $sp, 0x30

# turns a world point into the axes of the trigger
glabel Trigger_toLocal
/* 2884 */ lui    $gp, 0x0
/* 2888 */ ori    $gp, $gp, 0x0
/* 288C */ nop
/* 2890 */ addiu  $sp, $sp, -0x30
/* 2894 */ sw     $s0, 0x14($sp)
/* 2898 */ or     $s0, $a0, $zero
/* 289C */ sw     $ra, 0x1C($sp)
/* 28A0 */ sw     $gp, 0x18($sp)
/* 28A4 */ sw     $a1, 0x34($sp)
/* 28A8 */ sw     $a2, 0x38($sp)
/* 28AC */ sw     $a3, 0x3C($sp)
/* 28B0 */ lh     $a0, 0x0($s0)
/* 28B4 */ lw     $t9, GOT_sinCosF_A($gp)
/* 28B8 */ negu   $a0, $a0
/* 28BC */ sll    $t6, $a0, 16
/* 28C0 */ jalr   $t9
/* 28C4 */ sra    $a0, $t6, 16
/* 28C8 */ lw     $gp, 0x18($sp)
/* 28CC */ swc1   $f0, 0x2C($sp)
/* 28D0 */ lh     $a0, 0x0($s0)
/* 28D4 */ lw     $t9, GOT_sinCosF_B($gp)
/* 28D8 */ negu   $a0, $a0
/* 28DC */ sll    $t8, $a0, 16
/* 28E0 */ jalr   $t9
/* 28E4 */ sra    $a0, $t8, 16
/* 28E8 */ lw     $gp, 0x18($sp)
/* 28EC */ swc1   $f0, 0x28($sp)
/* 28F0 */ lh     $a0, 0x2($s0)
/* 28F4 */ lw     $t9, GOT_sinCosF_A($gp)
/* 28F8 */ negu   $a0, $a0
/* 28FC */ sll    $t0, $a0, 16
/* 2900 */ jalr   $t9
/* 2904 */ sra    $a0, $t0, 16
/* 2908 */ lw     $gp, 0x18($sp)
/* 290C */ lh     $a0, 0x2($s0)
/* 2910 */ swc1   $f0, 0x24($sp)
/* 2914 */ lw     $t9, GOT_sinCosF_B($gp)
/* 2918 */ negu   $a0, $a0
/* 291C */ sll    $t2, $a0, 16
/* 2920 */ jalr   $t9
/* 2924 */ sra    $a0, $t2, 16
/* 2928 */ lw     $v0, 0x34($sp)
/* 292C */ lw     $v1, 0x38($sp)
/* 2930 */ lwc1   $f6, 0x18($s0)
/* 2934 */ lwc1   $f4, 0x0($v0)
/* 2938 */ lw     $a0, 0x3C($sp)
/* 293C */ lwc1   $f10, 0x1C($s0)
/* 2940 */ lwc1   $f8, 0x0($v1)
/* 2944 */ sub.s  $f2, $f4, $f6
/* 2948 */ lwc1   $f6, 0x20($s0)
/* 294C */ lwc1   $f4, 0x0($a0)
/* 2950 */ sub.s  $f16, $f8, $f10
/* 2954 */ lwc1   $f8, 0x28($sp)
/* 2958 */ lwc1   $f18, 0x2C($sp)
/* 295C */ sub.s  $f12, $f4, $f6
/* 2960 */ mul.s  $f10, $f2, $f8
/* 2964 */ lwc1   $f14, 0x24($sp)
/* 2968 */ lw     $gp, 0x18($sp)
/* 296C */ mul.s  $f4, $f12, $f18
/* 2970 */ sub.s  $f6, $f10, $f4
/* 2974 */ mul.s  $f8, $f2, $f18
/* 2978 */ swc1   $f6, 0x0($v0)
/* 297C */ lwc1   $f10, 0x28($sp)
/* 2980 */ mul.s  $f4, $f12, $f10
/* 2984 */ add.s  $f12, $f8, $f4
/* 2988 */ mul.s  $f6, $f16, $f0
/* 298C */ nop
/* 2990 */ mul.s  $f10, $f12, $f14
/* 2994 */ sub.s  $f8, $f6, $f10
/* 2998 */ mul.s  $f4, $f16, $f14
/* 299C */ nop
/* 29A0 */ mul.s  $f6, $f12, $f0
/* 29A4 */ swc1   $f8, 0x0($v1)
/* 29A8 */ add.s  $f10, $f4, $f6
/* 29AC */ swc1   $f10, 0x0($a0)
/* 29B0 */ lw     $ra, 0x1C($sp)
/* 29B4 */ lw     $s0, 0x14($sp)
/* 29B8 */ jr     $ra
/* 29BC */ addiu  $sp, $sp, 0x30

# command 12: runs the commands of all triggers with a given number
glabel Trigger_runLinked
/* 29C0 */ lui    $gp, 0x0
/* 29C4 */ ori    $gp, $gp, 0x0
/* 29C8 */ nop
/* 29CC */ addiu  $sp, $sp, -0x50
/* 29D0 */ sw     $s3, 0x24($sp)
/* 29D4 */ sll    $s3, $a2, 24
/* 29D8 */ sra    $t6, $s3, 24
/* 29DC */ sw     $s4, 0x28($sp)
/* 29E0 */ sw     $s2, 0x20($sp)
/* 29E4 */ sw     $s1, 0x1C($sp)
/* 29E8 */ andi   $s1, $a0, 0xFFFF
/* 29EC */ or     $s2, $a1, $zero
/* 29F0 */ or     $s4, $a3, $zero
/* 29F4 */ or     $s3, $t6, $zero
/* 29F8 */ sw     $ra, 0x34($sp)
/* 29FC */ sw     $gp, 0x30($sp)
/* 2A00 */ sw     $s5, 0x2C($sp)
/* 2A04 */ sw     $s0, 0x18($sp)
/* 2A08 */ sw     $a0, 0x50($sp)
/* 2A0C */ sw     $a2, 0x58($sp)
/* 2A10 */ lw     $t9, GOT_objGetList($gp)
/* 2A14 */ addiu  $a0, $sp, 0x40
/* 2A18 */ addiu  $a1, $sp, 0x3C
/* 2A1C */ jalr   $t9
/* 2A20 */ nop
/* 2A24 */ lw     $t7, 0x40($sp)
/* 2A28 */ lw     $t8, 0x3C($sp)
/* 2A2C */ lw     $gp, 0x30($sp)
/* 2A30 */ or     $s0, $v0, $zero
/* 2A34 */ slt    $at, $t7, $t8
/* 2A38 */ beqz   $at, .L2AEC
/* 2A3C */ addiu  $s5, $zero, 0x230
.L2A40:
/* 2A40 */ lw     $t9, 0x40($sp)
/* 2A44 */ sll    $t0, $t9, 2
/* 2A48 */ addu   $t1, $s0, $t0
/* 2A4C */ lw     $a0, 0x0($t1)
/* 2A50 */ lw     $v1, 0x4C($a0)
/* 2A54 */ beql   $v1, $zero, .L2AD8
/* 2A58 */ lw     $t5, 0x40($sp)
/* 2A5C */ lh     $v0, 0x0($v1)
/* 2A60 */ slti   $at, $v0, 0x55
/* 2A64 */ bnez   $at, .L2A7C
/* 2A68 */ addiu  $t2, $v0, -0x4B
/* 2A6C */ beql   $v0, $s5, .L2AA8
/* 2A70 */ lh     $t3, 0x38($v1)
/* 2A74 */ b      .L2AD8
/* 2A78 */ lw     $t5, 0x40($sp)
.L2A7C:
/* 2A7C */ sltiu  $at, $t2, 0xA
/* 2A80 */ beql   $at, $zero, .L2AD8
/* 2A84 */ lw     $t5, 0x40($sp)
/* 2A88 */ lw     $at, GOT_ro($gp)
/* 2A8C */ sll    $t2, $t2, 2
/* 2A90 */ addu   $at, $at, $t2
/* 2A94 */ lw     $t2, %lo(jtbl_7B4)($at)
/* 2A98 */ addu   $t2, $t2, $gp
/* 2A9C */ jr     $t2
/* 2AA0 */ nop
.L2AA4:
/* 2AA4 */ lh     $t3, 0x38($v1)
.L2AA8:
/* 2AA8 */ or     $a1, $s2, $zero
/* 2AAC */ sll    $a2, $s3, 24
/* 2AB0 */ bnel   $s1, $t3, .L2AD8
/* 2AB4 */ lw     $t5, 0x40($sp)
/* 2AB8 */ lw     $t9, GOT_text($gp)
/* 2ABC */ sra    $t4, $a2, 24
/* 2AC0 */ or     $a2, $t4, $zero
/* 2AC4 */ addiu  $t9, $t9, %lo(Trigger_runCommands)
/* 2AC8 */ jalr   $t9
/* 2ACC */ or     $a3, $s4, $zero
/* 2AD0 */ lw     $gp, 0x30($sp)
.L2AD4:
/* 2AD4 */ lw     $t5, 0x40($sp)
.L2AD8:
/* 2AD8 */ lw     $t7, 0x3C($sp)
/* 2ADC */ addiu  $t6, $t5, 0x1
/* 2AE0 */ slt    $at, $t6, $t7
/* 2AE4 */ bnez   $at, .L2A40
/* 2AE8 */ sw     $t6, 0x40($sp)
.L2AEC:
/* 2AEC */ lw     $ra, 0x34($sp)
/* 2AF0 */ lw     $s0, 0x18($sp)
/* 2AF4 */ lw     $s1, 0x1C($sp)
/* 2AF8 */ lw     $s2, 0x20($sp)
/* 2AFC */ lw     $s3, 0x24($sp)
/* 2B00 */ lw     $s4, 0x28($sp)
/* 2B04 */ lw     $s5, 0x2C($sp)
/* 2B08 */ jr     $ra
/* 2B0C */ addiu  $sp, $sp, 0x50

# TriggerCurve needs no start values
glabel Trigger_emptyInitCurve
/* 2B10 */ sw     $a0, 0x0($sp)
/* 2B14 */ sw     $a1, 0x4($sp)
/* 2B18 */ jr     $ra
/* 2B1C */ nop

# TriggerCurve: target inside the closed curve now and last frame
glabel Trigger_updateCurve
/* 2B20 */ lui    $gp, 0x0
/* 2B24 */ ori    $gp, $gp, 0x0
/* 2B28 */ nop
/* 2B2C */ addiu  $sp, $sp, -0x48
/* 2B30 */ sw     $s0, 0x1C($sp)
/* 2B34 */ or     $s0, $a0, $zero
/* 2B38 */ sw     $ra, 0x24($sp)
/* 2B3C */ sw     $gp, 0x20($sp)
/* 2B40 */ sw     $a1, 0x4C($sp)
/* 2B44 */ addiu  $t6, $zero, 0x17
/* 2B48 */ sw     $t6, 0x34($sp)
/* 2B4C */ lw     $v1, 0xB8($s0)
/* 2B50 */ lw     $v0, 0x4C($s0)
/* 2B54 */ lw     $t9, GOT_gDLL_curves($gp)
/* 2B58 */ addiu  $t7, $zero, 0x1
/* 2B5C */ lwc1   $f12, 0x2C($v1)
/* 2B60 */ lwc1   $f14, 0x30($v1)
/* 2B64 */ lw     $a2, 0x34($v1)
/* 2B68 */ sw     $t7, 0x10($sp)
/* 2B6C */ lh     $t8, 0x38($v0)
/* 2B70 */ lw     $t9, 0x0($t9)
/* 2B74 */ sw     $v1, 0x44($sp)
/* 2B78 */ sw     $t8, 0x14($sp)
/* 2B7C */ lw     $t0, 0x0($t9)
/* 2B80 */ addiu  $a3, $sp, 0x34
/* 2B84 */ lw     $t9, 0x14($t0)  # gDLL_curves[4]
/* 2B88 */ jalr   $t9
/* 2B8C */ nop
/* 2B90 */ lw     $gp, 0x20($sp)
/* 2B94 */ lw     $v1, 0x44($sp)
/* 2B98 */ sw     $v0, 0x30($sp)
/* 2B9C */ lw     $t2, GOT_gDLL_curves($gp)
/* 2BA0 */ addiu  $t1, $sp, 0x38
/* 2BA4 */ lw     $a3, 0x34($v1)
/* 2BA8 */ lw     $t2, 0x0($t2)
/* 2BAC */ lw     $a2, 0x30($v1)
/* 2BB0 */ lw     $a1, 0x2C($v1)
/* 2BB4 */ sw     $t1, 0x10($sp)
/* 2BB8 */ lw     $t3, 0x0($t2)
/* 2BBC */ or     $a0, $v0, $zero
/* 2BC0 */ lw     $t9, 0x4C($t3)  # gDLL_curves[18]
/* 2BC4 */ jalr   $t9
/* 2BC8 */ nop
/* 2BCC */ lw     $gp, 0x20($sp)
/* 2BD0 */ lw     $v1, 0x44($sp)
/* 2BD4 */ sw     $v0, 0x3C($sp)
/* 2BD8 */ lw     $t5, GOT_gDLL_curves($gp)
/* 2BDC */ addiu  $t4, $sp, 0x38
/* 2BE0 */ lw     $a3, 0x28($v1)
/* 2BE4 */ lw     $t5, 0x0($t5)
/* 2BE8 */ lw     $a2, 0x24($v1)
/* 2BEC */ lw     $a1, 0x20($v1)
/* 2BF0 */ sw     $t4, 0x10($sp)
/* 2BF4 */ lw     $t6, 0x0($t5)
/* 2BF8 */ lw     $a0, 0x30($sp)
/* 2BFC */ lw     $t9, 0x4C($t6)  # gDLL_curves[18]
/* 2C00 */ jalr   $t9
/* 2C04 */ nop
/* 2C08 */ lw     $t7, 0x3C($sp)
/* 2C0C */ lw     $gp, 0x20($sp)
/* 2C10 */ beqz   $t7, .L2C78
/* 2C14 */ nop
/* 2C18 */ bnez   $v0, .L2C50
/* 2C1C */ lwc1   $f8, 0x38($sp)
/* 2C20 */ lwc1   $f4, 0x38($sp)
/* 2C24 */ lw     $t9, GOT_text($gp)
/* 2C28 */ or     $a0, $s0, $zero
/* 2C2C */ trunc.w.s $f6, $f4
/* 2C30 */ addiu  $t9, $t9, %lo(Trigger_runCommands)
/* 2C34 */ lw     $a1, 0x4C($sp)
/* 2C38 */ addiu  $a2, $zero, 0x1
/* 2C3C */ mfc1   $a3, $f6
/* 2C40 */ jalr   $t9
/* 2C44 */ nop
/* 2C48 */ b      .L2CD4
/* 2C4C */ lw     $gp, 0x20($sp)
.L2C50:
/* 2C50 */ trunc.w.s $f10, $f8
/* 2C54 */ lw     $t9, GOT_text($gp)
/* 2C58 */ or     $a0, $s0, $zero
/* 2C5C */ lw     $a1, 0x4C($sp)
/* 2C60 */ mfc1   $a3, $f10
/* 2C64 */ addiu  $t9, $t9, %lo(Trigger_runCommands)
/* 2C68 */ jalr   $t9
/* 2C6C */ addiu  $a2, $zero, 0x2
/* 2C70 */ b      .L2CD4
/* 2C74 */ lw     $gp, 0x20($sp)
.L2C78:
/* 2C78 */ beqz   $v0, .L2CB0
/* 2C7C */ lwc1   $f4, 0x38($sp)
/* 2C80 */ lwc1   $f16, 0x38($sp)
/* 2C84 */ lw     $t9, GOT_text($gp)
/* 2C88 */ or     $a0, $s0, $zero
/* 2C8C */ trunc.w.s $f18, $f16
/* 2C90 */ addiu  $t9, $t9, %lo(Trigger_runCommands)
/* 2C94 */ lw     $a1, 0x4C($sp)
/* 2C98 */ addiu  $a2, $zero, -0x1
/* 2C9C */ mfc1   $a3, $f18
/* 2CA0 */ jalr   $t9
/* 2CA4 */ nop
/* 2CA8 */ b      .L2CD4
/* 2CAC */ lw     $gp, 0x20($sp)
.L2CB0:
/* 2CB0 */ trunc.w.s $f6, $f4
/* 2CB4 */ lw     $t9, GOT_text($gp)
/* 2CB8 */ or     $a0, $s0, $zero
/* 2CBC */ lw     $a1, 0x4C($sp)
/* 2CC0 */ mfc1   $a3, $f6
/* 2CC4 */ addiu  $t9, $t9, %lo(Trigger_runCommands)
/* 2CC8 */ jalr   $t9
/* 2CCC */ addiu  $a2, $zero, -0x2
/* 2CD0 */ lw     $gp, 0x20($sp)
.L2CD4:
/* 2CD4 */ lw     $ra, 0x24($sp)
/* 2CD8 */ lw     $s0, 0x1C($sp)
/* 2CDC */ addiu  $sp, $sp, 0x48
/* 2CE0 */ jr     $ra
/* 2CE4 */ nop
/* 2CE8 */ nop
/* 2CEC */ nop

dll_rodata
ro_0:
    .asciz "triggers: unknown trigger object %d.\n"
    .balign 4
    .asciz "TRIGGER: warning Script overflow\n"
    .balign 4
    .asciz "Trigger [%d], Gamplay Vulnerable"
    .balign 4
    .asciz "Trigger [%d], Music Action,       Action Num [%d] Free"
    .balign 4
    .asciz "Trigger [%d], Music Action,       Action Num [%d] Set"
    .balign 4
    .asciz "Trigger [%d], Sound FX,           Action Num [%d],Handle Num [%d]"
    .balign 4
    .asciz "Trigger [%d], Camera,             Action [%d], Camera Num [%d], PassDir [%d]"
    .balign 4
    .asciz "Trigger [%d], Track Sky On"
    .balign 4
    .asciz "Trigger [%d], Track Sky Off"
    .balign 4
    .asciz "Trigger [%d], Track AntiAlias On"
    .balign 4
    .asciz "Trigger [%d], Track AntiAlias Off"
    .balign 4
    .asciz "Trigger [%d], Track SkyObjects On"
    .balign 4
    .asciz "Trigger [%d], Track SkyObjects Off"
    .balign 4
    .asciz "Trigger [%d], Track Dome On"
    .balign 4
    .asciz "Trigger [%d], Track Dome Off"
    .balign 4
    .asciz "Trigger [%d], Track MrSheen On %d"
    .balign 4
    .asciz "Trigger [%d], Track MrSheen Off"
    .balign 4
    .asciz "Trigger [%d], Environment Effect, Action Num [%d], Range [%d]"
    .balign 4
    .asciz "Trigger [%d], Lighting,           Action      [%d], Range [%d], PassDir [%d]"
    .balign 4
    .asciz "Trigger [%d], Anim Sequence,      SequenceID [%d], Activate"
    .balign 4
    .asciz "Trigger [%d], Anim Sequence,      SequenceID [%d], Flag = 1"
    .balign 4
    .asciz "Trigger [%d], Anim Sequence,      SequenceID [%d], Flag = 0"
    .balign 4
    .asciz "Trigger [%d], Trigger,            Local ID   [%d]"
    .balign 4
    .asciz "Storyboard disabled, please remove trigger\n"
    .balign 4
    .asciz "Trigger [%d], LOD Model [%d]"
    .balign 4
    .asciz "Trigger [%d], Setup Point,        Level      [%d], SetupPoint [%d]"
    .balign 4
    .asciz "Trigger [%d], Bits\n"
    .balign 4
    .asciz "Trigger [%d], Object Load\n"
    .balign 4
    .asciz "Trigger [%d], Object Free\n"
    .balign 4
    .asciz "Trigger [%d], Object Toggle\n"
    .balign 4
    .asciz "Trigger [%d], Tex Load\n"
    .balign 4
    .asciz "Trigger [%d], Tex Free\n"
    .balign 4
    .asciz "TRIGGER: warning DLL not loaded\n"
    .balign 4
    .asciz "Script [%d], Subscript [%d]\n"
    .balign 4
    .asciz "Trigger [%d], Object Load\n"
    .balign 4
    .asciz "Trigger [%d], Object Free\n"
    .balign 4
    .asciz "Restart Set [%d]\n"
    .balign 4
    .asciz "Restart Clear [%d]\n"
    .balign 4
    .asciz "Restart Goto [%d]\n"
    .balign 4
    .asciz "killing sidekick\n"
    .balign 4
    .asciz "findobj %i \n"
    .balign 4
    .asciz "Trigger [%d], amSfxWaterFallsSetFlags,   Action [%d], PassDir [%d]"
    .balign 4
jtbl_680:
    .gpword .LE4
    .gpword .L104
    .gpword .L148
    .gpword .L1A8
    .gpword .L1A8
    .gpword .L1A8
    .gpword .L1A8
    .gpword .L1A8
    .gpword .L1A8
    .gpword .L168
jtbl_6A8:
    .gpword .L5B8
    .gpword .L600
    .gpword .L6B0
    .gpword .L668
    .gpword .L7C4
    .gpword .L6D4
    .gpword .L7C4
    .gpword .L7C4
    .gpword .L7C4
    .gpword .L720
jtbl_6D0:
    .gpword .LB04
    .gpword .L16D8
    .gpword .LC64
    .gpword .LD30
    .gpword .LFE4
    .gpword .LDC0
    .gpword .L16D8
    .gpword .LDE8
    .gpword .L16D8
    .gpword .L1024
    .gpword .L10A0
    .gpword .L1140
    .gpword .L1058
    .gpword .L16D8
    .gpword .L11AC
    .gpword .L1180
    .gpword .L147C
    .gpword .L11CC
    .gpword .L1228
    .gpword .L125C
    .gpword .L12E8
    .gpword .L1314
    .gpword .L16D8
    .gpword .L1340
    .gpword .L1370
    .gpword .L13C0
    .gpword .L13E8
    .gpword .L1410
    .gpword .L1434
    .gpword .L1458
    .gpword .L14A0
    .gpword .L14EC
    .gpword .L11F8
    .gpword .L1290
    .gpword .L1520
    .gpword .L16B8
    .gpword .L16B8
    .gpword .L15C0
jtbl_768:
    .gpword .L16D8
    .gpword .L16D8
    .gpword .L16D8
    .gpword .L16D8
    .gpword .L16D8
    .gpword .L16D8
    .gpword .L16D8
    .gpword .LB30
    .gpword .LBA4
    .gpword .LBE4
    .gpword .LC24
jtbl_794:
    .gpword .LE14
    .gpword .LE54
    .gpword .LE94
    .gpword .LED4
    .gpword .LF20
    .gpword .LF54
    .gpword .LF6C
    .gpword .LFA8
jtbl_7B4:
    .gpword .L2AA4
    .gpword .L2AA4
    .gpword .L2AA4
    .gpword .L2AA4
    .gpword .L2AA4
    .gpword .L2AA4
    .gpword .L2AD4
    .gpword .L2AD4
    .gpword .L2AD4
    .gpword .L2AA4
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x2
bss_2: .space 0xE
