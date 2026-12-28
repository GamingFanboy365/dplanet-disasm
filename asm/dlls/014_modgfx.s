# DLL 14 (id 0xE): modgfx (model effects, driven by DLLs 104-185: "modgfx dll")
# text 0x6FD0, rodata 0xB0, data 0x30, bss 0xB30
.include "dll.inc"

dll_header 22, 1, 1
dll_ctor   modgfx_ctor
dll_dtor   modgfx_dtor
dll_export modgfxReset  # 0
dll_export modgfxCreate  # 1
dll_export modgfxUpdate  # 2
dll_export modgfxFreeAll  # 3
dll_export modgfxFreeObject  # 4
dll_export modgfxReleaseObject  # 5
dll_export modgfxDraw  # 6
dll_export modgfxFinish  # 7
dll_export modgfxCountGroup  # 8
dll_export modgfxSetObjectValue  # 9
dll_export modgfxFinishObject  # 10
dll_export modgfxCheckObjects  # 11
dll_export modgfxBegin  # 12
dll_export modgfxBeginSteps  # 13
dll_export modgfxAddStep  # 14
dll_export modgfxNextPhase  # 15
dll_export modgfxSetPhase  # 16
dll_export modgfxSetPhaseTime  # 17
dll_export modgfxSetPhaseTimes  # 18
dll_export modgfxCreateShared  # 19
dll_export modgfxAddFlags  # 20
dll_export modgfxGetLast  # 21
dll_header_end

dll_got
got_import mmAlloc, 0x10
got_import texLoad, 0x14
got_import D_8008C504, 0x18
got_import envFxOffFlag, 0x1C
got_import D_8008C958, 0x20
got_import gDLL_partfx, 0x24
got_import vec3fRotate, 0x28
got_import objNewPlacement, 0x2C
got_import objSetupObject, 0x30
got_import objFreeObject, 0x34
got_import objGetList, 0x38
got_import queueReadFilePart, 0x3C
got_import gDLL_newlfx, 0x40
got_import sqrtf, 0x44
got_import envLightFxStart, 0x48
got_import mathRnd, 0x4C
got_import gDLL_amsfx, 0x50
got_import dllLoad, 0x54
got_import dllFree, 0x58
got_import D_8008C950, 0x5C
got_import mmFree, 0x60
got_import texFreeTexture, 0x64
got_import lightGetAmbient, 0x68
got_import camGetView, 0x6C
got_import carrierSlotToWorld, 0x70
got_import D_80092A70, 0x74
got_import D_80092A74, 0x78
got_import arctan2f, 0x7C
got_import camPushTransform, 0x80
got_import dlSetGeometryMode, 0x84
got_import dlSetPrimColour, 0x88
got_import dlSetEnvColour, 0x8C
got_import dlSetCombine, 0x90
got_import texSetup, 0x94
got_import dlSetOtherMode, 0x98
got_import dlTriangles, 0x9C
got_import texResetState, 0xA0
got_import objGetCount, 0xA4
got_import objGet, 0xA8
got_import vec3sRotateRpy, 0xAC
got_import D_80092C3C, 0xB0
got_import D_800BB198, 0xB4
got_import bzero, 0xB8
got_import bcopy, 0xBC
got_func   modgfxCreate, 0xC0
dll_gp_relocs
    .word modgfx_ctor
    .word modgfx_dtor
    .word modgfxReset
    .word modgfxCreate
    .word modgfxUpdate
    .word modgfxFreeAll
    .word modgfxFreeObject
    .word modgfxReleaseObject
    .word modgfxDraw
    .word modgfxFinish
    .word modgfxCountGroup
    .word modgfxSetObjectValue
    .word modgfxFinishObject
    .word modgfxCheckObjects
    .word modgfxFindFree
    .word modgfxFree
    .word modgfxRotatePoints
    .word modgfxStepScale
    .word modgfxStepOpacity
    .word modgfxStepObjectOpacity
    .word modgfxStepLight
    .word modgfxStepMove
    .word modgfxStepAccelerate
    .word modgfxStepSpin
    .word modgfxStepColour
    .word modgfxKeepPoints
    .word modgfxStepScroll
    .word modgfxStepNewLight
    .word modgfxBegin
    .word modgfxBeginSteps
    .word modgfxAddStep
    .word modgfxNextPhase
    .word modgfxSetPhase
    .word modgfxSetPhaseTime
    .word modgfxSetPhaseTimes
    .word modgfxCreateShared
    .word modgfxAddFlags
    .word modgfxGetLast
dll_data_relocs
dll_got_end

dll_text

glabel modgfx_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ lw     $v1, GOT_bss($gp)
/* 0014 */ lw     $v0, GOT_bss($gp)
/* 0018 */ addiu  $v1, $v1, %lo(bss_0)
/* 001C */ addiu  $v0, $v0, %lo(bss_7C0)
.L20:
/* 0020 */ addiu  $v1, $v1, 0x10
/* 0024 */ sw     $zero, -0x10($v1)
/* 0028 */ sw     $zero, -0xC($v1)
/* 002C */ sw     $zero, -0x8($v1)
/* 0030 */ bne    $v1, $v0, .L20
/* 0034 */ sw     $zero, -0x4($v1)
/* 0038 */ jr     $ra
/* 003C */ nop

glabel modgfx_dtor
/* 0040 */ lui    $gp, 0x0
/* 0044 */ ori    $gp, $gp, 0x0
/* 0048 */ nop
/* 004C */ addiu  $sp, $sp, -0x20
/* 0050 */ sw     $ra, 0x1C($sp)
/* 0054 */ sw     $gp, 0x18($sp)
/* 0058 */ sw     $a0, 0x20($sp)
/* 005C */ lw     $t9, GOT_text($gp)
/* 0060 */ or     $a0, $zero, $zero
/* 0064 */ addiu  $a1, $zero, 0x1
/* 0068 */ addiu  $t9, $t9, %lo(modgfxFree)
/* 006C */ jalr   $t9
/* 0070 */ nop
/* 0074 */ lw     $gp, 0x18($sp)
/* 0078 */ lw     $ra, 0x1C($sp)
/* 007C */ addiu  $sp, $sp, 0x20
/* 0080 */ jr     $ra
/* 0084 */ nop

# Clears the list of effects.
# export 0
glabel modgfxReset
/* 0088 */ lui    $gp, 0x0
/* 008C */ ori    $gp, $gp, 0x0
/* 0090 */ nop
/* 0094 */ addiu  $sp, $sp, -0x20
/* 0098 */ sw     $ra, 0x1C($sp)
/* 009C */ sw     $gp, 0x18($sp)
/* 00A0 */ lw     $t9, GOT_text($gp)
/* 00A4 */ or     $a0, $zero, $zero
/* 00A8 */ addiu  $a1, $zero, 0x1
/* 00AC */ addiu  $t9, $t9, %lo(modgfxFree)
/* 00B0 */ jalr   $t9
/* 00B4 */ nop
/* 00B8 */ lw     $gp, 0x18($sp)
/* 00BC */ lw     $v0, GOT_bss($gp)
/* 00C0 */ lw     $v1, GOT_bss($gp)
/* 00C4 */ addiu  $v0, $v0, %lo(bss_0)
/* 00C8 */ addiu  $v1, $v1, %lo(bss_7C0)
.LCC:
/* 00CC */ addiu  $v0, $v0, 0x10
/* 00D0 */ sw     $zero, -0x10($v0)
/* 00D4 */ sw     $zero, -0xC($v0)
/* 00D8 */ sw     $zero, -0x8($v0)
/* 00DC */ bne    $v0, $v1, .LCC
/* 00E0 */ sw     $zero, -0x4($v0)
/* 00E4 */ lw     $ra, 0x1C($sp)
/* 00E8 */ addiu  $sp, $sp, 0x20
/* 00EC */ jr     $ra
/* 00F0 */ nop

# Copies points and triangles of an effect and adds it to the list of 496.
# export 1
glabel modgfxCreate
/* 00F4 */ lui    $gp, 0x0
/* 00F8 */ ori    $gp, $gp, 0x0
/* 00FC */ nop
/* 0100 */ addiu  $sp, $sp, -0x58
/* 0104 */ sw     $s2, 0x1C($sp)
/* 0108 */ sw     $s0, 0x14($sp)
/* 010C */ or     $s0, $a0, $zero
/* 0110 */ or     $s2, $a2, $zero
/* 0114 */ sw     $ra, 0x24($sp)
/* 0118 */ sw     $gp, 0x20($sp)
/* 011C */ sw     $s1, 0x18($sp)
/* 0120 */ sw     $a1, 0x5C($sp)
/* 0124 */ sw     $a3, 0x64($sp)
/* 0128 */ lw     $t9, GOT_text($gp)
/* 012C */ sw     $zero, 0x28($sp)
/* 0130 */ addiu  $t9, $t9, %lo(modgfxFindFree)
/* 0134 */ jalr   $t9
/* 0138 */ nop
/* 013C */ addiu  $at, $zero, -0x1
/* 0140 */ lw     $gp, 0x20($sp)
/* 0144 */ lw     $ra, 0x28($sp)
/* 0148 */ bne    $v0, $at, .L158
/* 014C */ or     $v1, $v0, $zero
/* 0150 */ b      .LC78
/* 0154 */ or     $v0, $zero, $zero
.L158:
/* 0158 */ lw     $t6, 0x54($s0)
/* 015C */ or     $a3, $zero, $zero
/* 0160 */ addiu  $a0, $zero, 0x140
/* 0164 */ andi   $t7, $t6, 0x800
/* 0168 */ bnez   $t7, .L198
/* 016C */ addiu  $a1, $zero, 0x15
/* 0170 */ lw     $t2, 0x68($sp)
/* 0174 */ addiu  $v0, $zero, 0x3
/* 0178 */ multu  $t2, $v0
/* 017C */ mflo   $a3
/* 0180 */ sll    $t8, $a3, 4
/* 0184 */ nop
/* 0188 */ multu  $s2, $v0
/* 018C */ mflo   $t9
/* 0190 */ sll    $t6, $t9, 4
/* 0194 */ addu   $a3, $t8, $t6
.L198:
/* 0198 */ lw     $t8, GOT_bss($gp)
/* 019C */ sll    $t7, $v1, 2
/* 01A0 */ addiu  $a3, $a3, 0x100
/* 01A4 */ addiu  $t8, $t8, %lo(bss_0)
/* 01A8 */ addu   $s1, $t7, $t8
/* 01AC */ sw     $zero, 0x0($s1)
/* 01B0 */ lw     $t9, GOT_mmAlloc($gp)
/* 01B4 */ sw     $ra, 0x28($sp)
/* 01B8 */ sw     $a3, 0x54($sp)
/* 01BC */ jalr   $t9
/* 01C0 */ or     $a2, $zero, $zero
/* 01C4 */ lw     $gp, 0x20($sp)
/* 01C8 */ sw     $v0, 0x0($s1)
/* 01CC */ lw     $a0, 0x54($sp)
/* 01D0 */ lw     $t9, GOT_mmAlloc($gp)
/* 01D4 */ addiu  $a1, $zero, 0x15
/* 01D8 */ or     $a2, $zero, $zero
/* 01DC */ jalr   $t9
/* 01E0 */ nop
/* 01E4 */ lw     $gp, 0x20($sp)
/* 01E8 */ lw     $t2, 0x68($sp)
/* 01EC */ lw     $t5, 0x64($sp)
/* 01F0 */ lw     $ra, 0x28($sp)
/* 01F4 */ beqz   $v0, .L208
/* 01F8 */ or     $v1, $v0, $zero
/* 01FC */ lw     $a3, 0x0($s1)
/* 0200 */ bnel   $a3, $zero, .L230
/* 0204 */ sw     $v0, 0x12C($a3)
.L208:
/* 0208 */ lw     $t9, GOT_text($gp)
/* 020C */ or     $a0, $zero, $zero
/* 0210 */ or     $a1, $zero, $zero
/* 0214 */ addiu  $t9, $t9, %lo(modgfxFree)
/* 0218 */ jalr   $t9
/* 021C */ nop
/* 0220 */ lw     $gp, 0x20($sp)
/* 0224 */ b      .LC78
/* 0228 */ addiu  $v0, $zero, -0x1
/* 022C */ sw     $v0, 0x12C($a3)
.L230:
/* 0230 */ lw     $t9, 0x54($s0)
/* 0234 */ or     $t1, $zero, $zero
/* 0238 */ addiu  $t4, $zero, 0xC
/* 023C */ andi   $t6, $t9, 0x800
/* 0240 */ bnez   $t6, .L298
/* 0244 */ lui    $a2, 0x800
/* 0248 */ lw     $t7, 0x0($s1)
/* 024C */ sll    $a0, $t2, 4
/* 0250 */ addu   $v1, $v0, $a0
/* 0254 */ sw     $v0, 0x84($t7)
/* 0258 */ lw     $t8, 0x0($s1)
/* 025C */ sll    $a1, $s2, 4
/* 0260 */ sw     $v1, 0x88($t8)
/* 0264 */ lw     $t9, 0x0($s1)
/* 0268 */ addu   $v1, $v1, $a0
/* 026C */ sw     $v1, 0x8C($t9)
/* 0270 */ lw     $t6, 0x0($s1)
/* 0274 */ addu   $v1, $v1, $a0
/* 0278 */ sw     $v1, 0x78($t6)
/* 027C */ lw     $t7, 0x0($s1)
/* 0280 */ addu   $v1, $v1, $a1
/* 0284 */ sw     $v1, 0x7C($t7)
/* 0288 */ lw     $t8, 0x0($s1)
/* 028C */ addu   $v1, $v1, $a1
/* 0290 */ sw     $v1, 0x80($t8)
/* 0294 */ addu   $v1, $v1, $a1
.L298:
/* 0298 */ lw     $t9, 0x0($s1)
/* 029C */ sw     $v1, 0x90($t9)
/* 02A0 */ lw     $t6, 0x0($s1)
/* 02A4 */ addiu  $v1, $v1, 0x80
/* 02A8 */ sw     $v1, 0x94($t6)
/* 02AC */ lw     $v0, 0x40($s0)
/* 02B0 */ lw     $t3, 0x6C($sp)
/* 02B4 */ beql   $v0, $zero, .L2F4
/* 02B8 */ or     $a3, $t2, $zero
/* 02BC */ div    $zero, $t2, $v0
/* 02C0 */ mflo   $a3
/* 02C4 */ bnez   $v0, .L2D0
/* 02C8 */ nop
/* 02CC */ break  7
.L2D0:
/* 02D0 */ addiu  $at, $zero, -0x1
/* 02D4 */ bne    $v0, $at, .L2E8
/* 02D8 */ lui    $at, 0x8000
/* 02DC */ bne    $t2, $at, .L2E8
/* 02E0 */ nop
/* 02E4 */ break  6
.L2E8:
/* 02E8 */ b      .L2F8
/* 02EC */ lw     $v0, 0x54($s0)
/* 02F0 */ or     $a3, $t2, $zero
.L2F4:
/* 02F4 */ lw     $v0, 0x54($s0)
.L2F8:
/* 02F8 */ andi   $t7, $v0, 0x800
/* 02FC */ bnez   $t7, .L43C
/* 0300 */ or     $v0, $t7, $zero
/* 0304 */ lw     $t8, 0x0($s1)
.L308:
/* 0308 */ or     $t0, $zero, $zero
/* 030C */ or     $a0, $zero, $zero
/* 0310 */ addu   $t9, $t8, $t1
/* 0314 */ lw     $v1, 0x84($t9)
/* 0318 */ blez   $t2, .L424
/* 031C */ or     $a1, $zero, $zero
/* 0320 */ andi   $v0, $t2, 0x1
/* 0324 */ beql   $v0, $zero, .L384
/* 0328 */ sll    $t9, $t0, 1
/* 032C */ lw     $a1, 0x54($s0)
/* 0330 */ or     $v0, $t3, $zero
/* 0334 */ and    $t6, $a1, $a2
/* 0338 */ beql   $t6, $zero, .L350
/* 033C */ lh     $t7, 0x0($v0)
/* 0340 */ bnel   $a3, $zero, .L350
/* 0344 */ lh     $t7, 0x0($v0)
/* 0348 */ lw     $a0, 0x3C($s0)
/* 034C */ lh     $t7, 0x0($v0)
.L350:
/* 0350 */ addiu  $a1, $zero, 0x1
/* 0354 */ addiu  $t0, $zero, 0x3
/* 0358 */ subu   $t8, $t7, $a0
/* 035C */ sb     $t8, 0x1($v1)
/* 0360 */ lh     $t9, 0x2($v0)
/* 0364 */ addiu  $v1, $v1, 0x10
/* 0368 */ subu   $t6, $t9, $a0
/* 036C */ sb     $t6, -0xE($v1)
/* 0370 */ lh     $t7, 0x4($v0)
/* 0374 */ subu   $t8, $t7, $a0
/* 0378 */ beq    $a1, $t2, .L424
/* 037C */ sb     $t8, -0xD($v1)
/* 0380 */ sll    $t9, $t0, 1
.L384:
/* 0384 */ addu   $v0, $t3, $t9
.L388:
/* 0388 */ lw     $t6, 0x54($s0)
/* 038C */ and    $t7, $t6, $a2
/* 0390 */ beql   $t7, $zero, .L3A8
/* 0394 */ lh     $t8, 0x0($v0)
/* 0398 */ bnel   $a1, $a3, .L3A8
/* 039C */ lh     $t8, 0x0($v0)
/* 03A0 */ lw     $a0, 0x3C($s0)
/* 03A4 */ lh     $t8, 0x0($v0)
.L3A8:
/* 03A8 */ addiu  $v0, $v0, 0x6
/* 03AC */ addiu  $v1, $v1, 0x10
/* 03B0 */ subu   $t9, $t8, $a0
/* 03B4 */ sb     $t9, -0xF($v1)
/* 03B8 */ lh     $t6, -0x4($v0)
/* 03BC */ subu   $t7, $t6, $a0
/* 03C0 */ sb     $t7, -0xE($v1)
/* 03C4 */ lh     $t8, -0x2($v0)
/* 03C8 */ subu   $t9, $t8, $a0
/* 03CC */ sb     $t9, -0xD($v1)
/* 03D0 */ lw     $t6, 0x54($s0)
/* 03D4 */ addiu  $t8, $a1, 0x1
/* 03D8 */ and    $t7, $t6, $a2
/* 03DC */ beql   $t7, $zero, .L3F4
/* 03E0 */ lh     $t9, 0x0($v0)
/* 03E4 */ bnel   $t8, $a3, .L3F4
/* 03E8 */ lh     $t9, 0x0($v0)
/* 03EC */ lw     $a0, 0x3C($s0)
/* 03F0 */ lh     $t9, 0x0($v0)
.L3F4:
/* 03F4 */ addiu  $a1, $a1, 0x2
/* 03F8 */ addiu  $v0, $v0, 0x6
/* 03FC */ subu   $t6, $t9, $a0
/* 0400 */ sb     $t6, 0x1($v1)
/* 0404 */ lh     $t7, -0x4($v0)
/* 0408 */ addiu  $v1, $v1, 0x10
/* 040C */ subu   $t8, $t7, $a0
/* 0410 */ sb     $t8, -0xE($v1)
/* 0414 */ lh     $t9, -0x2($v0)
/* 0418 */ subu   $t6, $t9, $a0
/* 041C */ bne    $a1, $t2, .L388
/* 0420 */ sb     $t6, -0xD($v1)
.L424:
/* 0424 */ addiu  $t1, $t1, 0x4
/* 0428 */ bnel   $t1, $t4, .L308
/* 042C */ lw     $t8, 0x0($s1)
/* 0430 */ lw     $v0, 0x54($s0)
/* 0434 */ andi   $t7, $v0, 0x800
/* 0438 */ or     $v0, $t7, $zero
.L43C:
/* 043C */ bnez   $v0, .L568
/* 0440 */ lw     $a3, 0x0($s1)
/* 0444 */ or     $t1, $zero, $zero
/* 0448 */ addiu  $t0, $zero, 0xC
/* 044C */ addiu  $a0, $zero, 0xFF
/* 0450 */ addu   $t8, $a3, $t1
.L454:
/* 0454 */ lw     $v0, 0x78($t8)
/* 0458 */ or     $a2, $zero, $zero
/* 045C */ blez   $s2, .L55C
/* 0460 */ or     $a1, $zero, $zero
/* 0464 */ andi   $v1, $s2, 0x1
/* 0468 */ beql   $v1, $zero, .L4C4
/* 046C */ sll    $t8, $a2, 1
/* 0470 */ lh     $t9, 0x0($t5)
/* 0474 */ addiu  $a1, $zero, 0x1
/* 0478 */ addiu  $v0, $v0, 0x10
/* 047C */ sh     $t9, -0x10($v0)
/* 0480 */ lh     $t6, 0x2($t5)
/* 0484 */ addiu  $a2, $zero, 0x5
/* 0488 */ sh     $t6, -0xE($v0)
/* 048C */ lh     $t7, 0x4($t5)
/* 0490 */ sh     $t7, -0xC($v0)
/* 0494 */ lh     $t8, 0x6($t5)
/* 0498 */ sll    $t9, $t8, 5
/* 049C */ sh     $t9, -0x8($v0)
/* 04A0 */ lh     $t6, 0x8($t5)
/* 04A4 */ sb     $a0, -0x1($v0)
/* 04A8 */ sb     $a0, -0x2($v0)
/* 04AC */ sll    $t7, $t6, 5
/* 04B0 */ sh     $t7, -0x6($v0)
/* 04B4 */ sb     $a0, -0x3($v0)
/* 04B8 */ beq    $a1, $s2, .L558
/* 04BC */ sb     $a0, -0x4($v0)
/* 04C0 */ sll    $t8, $a2, 1
.L4C4:
/* 04C4 */ addu   $v1, $t5, $t8
.L4C8:
/* 04C8 */ lh     $t9, 0x0($v1)
/* 04CC */ addiu  $a1, $a1, 0x2
/* 04D0 */ addiu  $v0, $v0, 0x20
/* 04D4 */ sh     $t9, -0x20($v0)
/* 04D8 */ lh     $t6, 0x2($v1)
/* 04DC */ addiu  $v1, $v1, 0x14
/* 04E0 */ sh     $t6, -0x1E($v0)
/* 04E4 */ lh     $t7, -0x10($v1)
/* 04E8 */ sh     $t7, -0x1C($v0)
/* 04EC */ lh     $t8, -0xE($v1)
/* 04F0 */ sll    $t9, $t8, 5
/* 04F4 */ sh     $t9, -0x18($v0)
/* 04F8 */ lh     $t6, -0xC($v1)
/* 04FC */ sb     $a0, -0x14($v0)
/* 0500 */ sb     $a0, -0x13($v0)
/* 0504 */ sll    $t7, $t6, 5
/* 0508 */ sh     $t7, -0x16($v0)
/* 050C */ sb     $a0, -0x12($v0)
/* 0510 */ sb     $a0, -0x11($v0)
/* 0514 */ lh     $t8, -0xA($v1)
/* 0518 */ sh     $t8, -0x10($v0)
/* 051C */ lh     $t9, -0x8($v1)
/* 0520 */ sh     $t9, -0xE($v0)
/* 0524 */ lh     $t6, -0x6($v1)
/* 0528 */ sh     $t6, -0xC($v0)
/* 052C */ lh     $t7, -0x4($v1)
/* 0530 */ sll    $t8, $t7, 5
/* 0534 */ sh     $t8, -0x8($v0)
/* 0538 */ lh     $t9, -0x2($v1)
/* 053C */ sb     $a0, -0x1($v0)
/* 0540 */ sb     $a0, -0x2($v0)
/* 0544 */ sll    $t6, $t9, 5
/* 0548 */ sh     $t6, -0x6($v0)
/* 054C */ sb     $a0, -0x3($v0)
/* 0550 */ bne    $a1, $s2, .L4C8
/* 0554 */ sb     $a0, -0x4($v0)
.L558:
/* 0558 */ lw     $a3, 0x0($s1)
.L55C:
/* 055C */ addiu  $t1, $t1, 0x4
/* 0560 */ bnel   $t1, $t0, .L454
/* 0564 */ addu   $t8, $a3, $t1
.L568:
/* 0568 */ lb     $t7, 0x5D($s0)
/* 056C */ or     $v0, $zero, $zero
/* 0570 */ or     $v1, $s0, $zero
/* 0574 */ sb     $t7, 0x139($a3)
/* 0578 */ lw     $t8, 0x0($s1)
/* 057C */ sw     $zero, 0x114($t8)
/* 0580 */ lw     $t9, 0x0($s1)
/* 0584 */ sw     $zero, 0x118($t9)
/* 0588 */ lw     $t6, 0x0($s1)
/* 058C */ sw     $zero, 0x11C($t6)
/* 0590 */ lw     $t7, 0x0($s1)
/* 0594 */ sw     $zero, 0xA0($t7)
/* 0598 */ lw     $t8, 0x0($s1)
/* 059C */ addiu  $t7, $zero, -0x1
/* 05A0 */ sb     $zero, 0x13A($t8)
/* 05A4 */ lw     $t9, 0x0($s1)
/* 05A8 */ sb     $zero, 0x13D($t9)
/* 05AC */ lw     $t6, 0x0($s1)
/* 05B0 */ sh     $zero, 0x110($t6)
/* 05B4 */ lw     $t8, 0x0($s1)
/* 05B8 */ sh     $t7, 0x10E($t8)
/* 05BC */ lw     $t9, 0x0($s1)
/* 05C0 */ sb     $zero, 0x13C($t9)
.L5C4:
/* 05C4 */ lw     $t7, 0x0($s1)
/* 05C8 */ lh     $t6, 0x46($v1)
/* 05CC */ addiu  $v1, $v1, 0x2
/* 05D0 */ addu   $t8, $t7, $v0
/* 05D4 */ addiu  $v0, $v0, 0x2
/* 05D8 */ slti   $at, $v0, 0xE
/* 05DC */ bnez   $at, .L5C4
/* 05E0 */ sh     $t6, 0xEE($t8)
/* 05E4 */ lw     $t9, 0x0($s1)
/* 05E8 */ addiu  $a1, $zero, 0x15
/* 05EC */ or     $a2, $zero, $zero
/* 05F0 */ sw     $zero, 0x9C($t9)
/* 05F4 */ lw     $t7, 0x0($s1)
/* 05F8 */ lw     $t9, GOT_mmAlloc($gp)
/* 05FC */ lb     $a0, 0x139($t7)
/* 0600 */ sw     $ra, 0x28($sp)
/* 0604 */ sll    $t6, $a0, 2
/* 0608 */ subu   $t6, $t6, $a0
/* 060C */ jalr   $t9
/* 0610 */ sll    $a0, $t6, 3
/* 0614 */ lw     $t8, 0x0($s1)
/* 0618 */ lw     $gp, 0x20($sp)
/* 061C */ lw     $t2, 0x68($sp)
/* 0620 */ lw     $ra, 0x28($sp)
/* 0624 */ sw     $v0, 0x9C($t8)
/* 0628 */ lw     $a3, 0x0($s1)
/* 062C */ lw     $t9, 0x9C($a3)
/* 0630 */ bnel   $t9, $zero, .L660
/* 0634 */ sw     $zero, 0x8($a3)
/* 0638 */ lw     $t9, GOT_text($gp)
/* 063C */ or     $a0, $zero, $zero
/* 0640 */ or     $a1, $zero, $zero
/* 0644 */ addiu  $t9, $t9, %lo(modgfxFree)
/* 0648 */ jalr   $t9
/* 064C */ nop
/* 0650 */ lw     $gp, 0x20($sp)
/* 0654 */ b      .LC78
/* 0658 */ addiu  $v0, $zero, -0x1
/* 065C */ sw     $zero, 0x8($a3)
.L660:
/* 0660 */ lw     $a3, 0x0($s1)
/* 0664 */ lui    $t3, 0xF7FF
/* 0668 */ ori    $t3, $t3, 0xF180
/* 066C */ lb     $a2, 0x139($a3)
/* 0670 */ or     $t0, $zero, $zero
/* 0674 */ blezl  $a2, .L6C8
/* 0678 */ lui    $t3, 0xF7FF
/* 067C */ sll    $a1, $a2, 2
/* 0680 */ subu   $a1, $a1, $a2
/* 0684 */ sll    $a1, $a1, 3
/* 0688 */ or     $a0, $zero, $zero
/* 068C */ lw     $v0, 0x0($s0)
.L690:
/* 0690 */ lw     $t7, 0x0($v0)
/* 0694 */ addiu  $a0, $a0, 0x18
/* 0698 */ slt    $at, $a0, $a1
/* 069C */ and    $t6, $t7, $t3
/* 06A0 */ bnez   $t6, .L6B8
/* 06A4 */ nop
/* 06A8 */ lh     $v1, 0x14($v0)
/* 06AC */ beqz   $v1, .L6B8
/* 06B0 */ nop
/* 06B4 */ addu   $ra, $ra, $v1
.L6B8:
/* 06B8 */ bnez   $at, .L690
/* 06BC */ addiu  $v0, $v0, 0x18
/* 06C0 */ or     $t0, $zero, $zero
/* 06C4 */ lui    $t3, 0xF7FF
.L6C8:
/* 06C8 */ beqz   $ra, .L70C
/* 06CC */ ori    $t3, $t3, 0xF180
/* 06D0 */ lw     $t9, GOT_mmAlloc($gp)
/* 06D4 */ sll    $a0, $ra, 1
/* 06D8 */ addiu  $a1, $zero, 0x15
/* 06DC */ or     $a2, $zero, $zero
/* 06E0 */ jalr   $t9
/* 06E4 */ sw     $t0, 0x50($sp)
/* 06E8 */ lw     $t8, 0x0($s1)
/* 06EC */ lw     $gp, 0x20($sp)
/* 06F0 */ lw     $t0, 0x50($sp)
/* 06F4 */ lw     $t2, 0x68($sp)
/* 06F8 */ sw     $v0, 0x8($t8)
/* 06FC */ lw     $a3, 0x0($s1)
/* 0700 */ lui    $t3, 0xF7FF
/* 0704 */ ori    $t3, $t3, 0xF180
/* 0708 */ lb     $a2, 0x139($a3)
.L70C:
/* 070C */ blez   $a2, .L8B4
/* 0710 */ lw     $t1, 0x8($a3)
/* 0714 */ or     $a0, $zero, $zero
/* 0718 */ addiu  $a2, $zero, 0xC
/* 071C */ lw     $t9, 0x0($s0)
.L720:
/* 0720 */ lw     $t8, 0x9C($a3)
/* 0724 */ addu   $t7, $t9, $a0
/* 0728 */ lbu    $t6, 0x16($t7)
/* 072C */ addu   $t9, $t8, $a0
/* 0730 */ sb     $t6, 0x16($t9)
/* 0734 */ lw     $t7, 0x0($s0)
/* 0738 */ lw     $t9, 0x0($s1)
/* 073C */ addu   $t8, $t7, $a0
/* 0740 */ lw     $t7, 0x9C($t9)
/* 0744 */ lh     $t6, 0x14($t8)
/* 0748 */ addu   $t8, $t7, $a0
/* 074C */ sh     $t6, 0x14($t8)
/* 0750 */ lw     $t9, 0x0($s1)
/* 0754 */ lw     $t7, 0x9C($t9)
/* 0758 */ addu   $t6, $t7, $a0
/* 075C */ sw     $zero, 0x10($t6)
/* 0760 */ lw     $t8, 0x0($s0)
/* 0764 */ lw     $t6, 0x0($s1)
/* 0768 */ addu   $t9, $t8, $a0
/* 076C */ lw     $t8, 0x9C($t6)
/* 0770 */ lw     $t7, 0x0($t9)
/* 0774 */ addu   $t9, $t8, $a0
/* 0778 */ sw     $t7, 0x0($t9)
/* 077C */ lw     $t6, 0x0($s1)
/* 0780 */ lw     $t8, 0x9C($t6)
/* 0784 */ addu   $v1, $t8, $a0
/* 0788 */ lw     $t7, 0x0($v1)
/* 078C */ and    $t9, $t7, $t3
/* 0790 */ bnel   $t9, $zero, .L850
/* 0794 */ or     $a1, $zero, $zero
/* 0798 */ lh     $t6, 0x14($v1)
/* 079C */ beql   $t6, $zero, .L850
/* 07A0 */ or     $a1, $zero, $zero
/* 07A4 */ sw     $zero, 0x10($v1)
/* 07A8 */ lw     $t8, 0x0($s1)
/* 07AC */ lw     $t7, 0x9C($t8)
/* 07B0 */ addu   $t9, $t7, $a0
/* 07B4 */ sw     $t1, 0x10($t9)
/* 07B8 */ lw     $t6, 0x0($s1)
/* 07BC */ lw     $t8, 0x9C($t6)
/* 07C0 */ addu   $v1, $t8, $a0
/* 07C4 */ lh     $v0, 0x14($v1)
/* 07C8 */ lw     $t9, 0x10($v1)
/* 07CC */ sll    $t7, $v0, 1
/* 07D0 */ bnez   $t9, .L7FC
/* 07D4 */ addu   $t1, $t1, $t7
/* 07D8 */ lw     $t9, GOT_text($gp)
/* 07DC */ or     $a0, $zero, $zero
/* 07E0 */ or     $a1, $zero, $zero
/* 07E4 */ addiu  $t9, $t9, %lo(modgfxFree)
/* 07E8 */ jalr   $t9
/* 07EC */ nop
/* 07F0 */ lw     $gp, 0x20($sp)
/* 07F4 */ b      .LC78
/* 07F8 */ addiu  $v0, $zero, -0x1
.L7FC:
/* 07FC */ blez   $v0, .L84C
/* 0800 */ or     $a1, $zero, $zero
/* 0804 */ or     $v0, $zero, $zero
/* 0808 */ lw     $t6, 0x0($s0)
.L80C:
/* 080C */ addiu  $a1, $a1, 0x1
/* 0810 */ addu   $t8, $t6, $a0
/* 0814 */ lw     $t7, 0x10($t8)
/* 0818 */ lw     $t8, 0x10($v1)
/* 081C */ addu   $t9, $t7, $v0
/* 0820 */ lh     $t6, 0x0($t9)
/* 0824 */ addu   $t7, $t8, $v0
/* 0828 */ addiu  $v0, $v0, 0x2
/* 082C */ sh     $t6, 0x0($t7)
/* 0830 */ lw     $t9, 0x0($s1)
/* 0834 */ lw     $t8, 0x9C($t9)
/* 0838 */ addu   $v1, $t8, $a0
/* 083C */ lh     $t6, 0x14($v1)
/* 0840 */ slt    $at, $a1, $t6
/* 0844 */ bnel   $at, $zero, .L80C
/* 0848 */ lw     $t6, 0x0($s0)
.L84C:
/* 084C */ or     $a1, $zero, $zero
.L850:
/* 0850 */ or     $v0, $zero, $zero
.L854:
/* 0854 */ lw     $t7, 0x0($s0)
/* 0858 */ sll    $t9, $t0, 2
/* 085C */ subu   $t9, $t9, $t0
/* 0860 */ sll    $t9, $t9, 3
/* 0864 */ addu   $t8, $t7, $t9
/* 0868 */ lw     $t7, 0x0($s1)
/* 086C */ addu   $t6, $t8, $v0
/* 0870 */ sll    $t8, $t0, 2
/* 0874 */ lw     $t9, 0x9C($t7)
/* 0878 */ subu   $t8, $t8, $t0
/* 087C */ lwc1   $f4, 0x4($t6)
/* 0880 */ sll    $t8, $t8, 3
/* 0884 */ addu   $t6, $t9, $t8
/* 0888 */ addu   $t7, $t6, $v0
/* 088C */ addiu  $v0, $v0, 0x4
/* 0890 */ bne    $v0, $a2, .L854
/* 0894 */ swc1   $f4, 0x4($t7)
/* 0898 */ lw     $a3, 0x0($s1)
/* 089C */ addiu  $t0, $t0, 0x1
/* 08A0 */ addiu  $a0, $a0, 0x18
/* 08A4 */ lb     $t9, 0x139($a3)
/* 08A8 */ slt    $at, $t0, $t9
/* 08AC */ bnel   $at, $zero, .L720
/* 08B0 */ lw     $t9, 0x0($s0)
.L8B4:
/* 08B4 */ addiu  $t8, $zero, -0x1
/* 08B8 */ sh     $t8, 0xFC($a3)
/* 08BC */ lw     $a3, 0x0($s1)
/* 08C0 */ mtc1   $zero, $f0
/* 08C4 */ lh     $t6, 0xFC($a3)
/* 08C8 */ sll    $t7, $t6, 1
/* 08CC */ addu   $t9, $a3, $t7
/* 08D0 */ lh     $t8, 0xEE($t9)
/* 08D4 */ sh     $t8, 0xFE($a3)
/* 08D8 */ lw     $t7, 0x0($s1)
/* 08DC */ lw     $t6, 0x54($s0)
/* 08E0 */ sw     $t6, 0xA4($t7)
/* 08E4 */ lw     $t9, 0x0($s1)
/* 08E8 */ lwc1   $f6, 0x2C($s0)
/* 08EC */ swc1   $f6, 0x60($t9)
/* 08F0 */ lw     $t8, 0x0($s1)
/* 08F4 */ lwc1   $f8, 0x30($s0)
/* 08F8 */ swc1   $f8, 0x64($t8)
/* 08FC */ lw     $t6, 0x0($s1)
/* 0900 */ lwc1   $f10, 0x34($s0)
/* 0904 */ swc1   $f10, 0x68($t6)
/* 0908 */ lw     $t7, 0x0($s1)
/* 090C */ lwc1   $f16, 0x38($s0)
/* 0910 */ swc1   $f16, 0xD4($t7)
/* 0914 */ lw     $a3, 0x0($s1)
/* 0918 */ lw     $t9, 0xA4($a3)
/* 091C */ andi   $t8, $t9, 0x1
/* 0920 */ beql   $t8, $zero, .L950
/* 0924 */ swc1   $f0, 0x24($a3)
/* 0928 */ lwc1   $f18, 0x2C($s0)
/* 092C */ swc1   $f18, 0x18($a3)
/* 0930 */ lw     $t6, 0x0($s1)
/* 0934 */ lwc1   $f4, 0x30($s0)
/* 0938 */ swc1   $f4, 0x1C($t6)
/* 093C */ lw     $t7, 0x0($s1)
/* 0940 */ lwc1   $f6, 0x34($s0)
/* 0944 */ swc1   $f6, 0x20($t7)
/* 0948 */ lw     $a3, 0x0($s1)
/* 094C */ swc1   $f0, 0x24($a3)
.L950:
/* 0950 */ lw     $t9, 0x0($s1)
/* 0954 */ lui    $at, 0x3F80
/* 0958 */ mtc1   $at, $f2
/* 095C */ swc1   $f0, 0x28($t9)
/* 0960 */ lw     $t8, 0x0($s1)
/* 0964 */ lw     $v1, GOT_data($gp)
/* 0968 */ swc1   $f0, 0x2C($t8)
/* 096C */ lw     $t6, 0x0($s1)
/* 0970 */ addiu  $v1, $v1, %lo(data_4)
/* 0974 */ swc1   $f2, 0x30($t6)
/* 0978 */ lw     $t7, 0x0($s1)
/* 097C */ swc1   $f2, 0x34($t7)
/* 0980 */ lw     $t9, 0x0($s1)
/* 0984 */ swc1   $f2, 0x38($t9)
/* 0988 */ lw     $t8, 0x0($s1)
/* 098C */ swc1   $f0, 0x40($t8)
/* 0990 */ lw     $t6, 0x0($s1)
/* 0994 */ swc1   $f0, 0x44($t6)
/* 0998 */ lw     $t7, 0x0($s1)
/* 099C */ swc1   $f0, 0x3C($t7)
/* 09A0 */ lw     $t9, 0x0($s1)
/* 09A4 */ swc1   $f2, 0x50($t9)
/* 09A8 */ lw     $t8, 0x0($s1)
/* 09AC */ swc1   $f2, 0x48($t8)
/* 09B0 */ lw     $t6, 0x0($s1)
/* 09B4 */ swc1   $f2, 0x4C($t6)
/* 09B8 */ lw     $t7, 0x0($s1)
/* 09BC */ swc1   $f0, 0x5C($t7)
/* 09C0 */ lw     $t9, 0x0($s1)
/* 09C4 */ swc1   $f0, 0x54($t9)
/* 09C8 */ lw     $t8, 0x0($s1)
/* 09CC */ swc1   $f0, 0x58($t8)
/* 09D0 */ lw     $t6, 0x0($s1)
/* 09D4 */ sh     $zero, 0x106($t6)
/* 09D8 */ lw     $t7, 0x0($s1)
/* 09DC */ sh     $zero, 0x108($t7)
/* 09E0 */ lw     $t9, 0x0($s1)
/* 09E4 */ sh     $zero, 0x10A($t9)
/* 09E8 */ lw     $t8, 0x0($s1)
/* 09EC */ sh     $zero, 0x120($t8)
/* 09F0 */ lw     $t6, 0x0($s1)
/* 09F4 */ sh     $zero, 0x122($t6)
/* 09F8 */ lw     $t7, 0x0($s1)
/* 09FC */ sh     $zero, 0x124($t7)
/* 0A00 */ lw     $t9, 0x0($s1)
/* 0A04 */ swc1   $f0, 0xAC($t9)
/* 0A08 */ lw     $t8, 0x0($s1)
/* 0A0C */ swc1   $f0, 0xB0($t8)
/* 0A10 */ lw     $t6, 0x0($s1)
/* 0A14 */ swc1   $f0, 0xB4($t6)
/* 0A18 */ lw     $t7, 0x0($s1)
/* 0A1C */ swc1   $f0, 0xB8($t7)
/* 0A20 */ lw     $t9, 0x0($s1)
/* 0A24 */ swc1   $f0, 0xBC($t9)
/* 0A28 */ lw     $t8, 0x0($s1)
/* 0A2C */ swc1   $f0, 0xC0($t8)
/* 0A30 */ lw     $t6, 0x0($s1)
/* 0A34 */ swc1   $f0, 0xC4($t6)
/* 0A38 */ lw     $t7, 0x0($s1)
/* 0A3C */ swc1   $f0, 0xC8($t7)
/* 0A40 */ lw     $t9, 0x0($s1)
/* 0A44 */ swc1   $f0, 0xCC($t9)
/* 0A48 */ lw     $t8, 0x0($s1)
/* 0A4C */ swc1   $f0, 0xD0($t8)
/* 0A50 */ lw     $t6, 0x0($s1)
/* 0A54 */ lwc1   $f8, 0x20($s0)
/* 0A58 */ swc1   $f8, 0x6C($t6)
/* 0A5C */ lw     $t7, 0x0($s1)
/* 0A60 */ lwc1   $f10, 0x24($s0)
/* 0A64 */ swc1   $f10, 0x70($t7)
/* 0A68 */ lw     $t9, 0x0($s1)
/* 0A6C */ lwc1   $f16, 0x28($s0)
/* 0A70 */ swc1   $f16, 0x74($t9)
/* 0A74 */ lh     $t8, 0x0($v1)
/* 0A78 */ addiu  $t6, $t8, 0x1
/* 0A7C */ sh     $t6, 0x0($v1)
/* 0A80 */ lh     $v0, 0x0($v1)
/* 0A84 */ slti   $at, $v0, 0x4E21
/* 0A88 */ bnel   $at, $zero, .LA9C
/* 0A8C */ lw     $t7, 0x0($s1)
/* 0A90 */ sh     $zero, 0x0($v1)
/* 0A94 */ lh     $v0, 0x0($v1)
/* 0A98 */ lw     $t7, 0x0($s1)
.LA9C:
/* 0A9C */ lw     $t9, GOT_data($gp)
/* 0AA0 */ sh     $v0, 0x10C($t7)
/* 0AA4 */ lw     $t8, 0x0($s1)
/* 0AA8 */ lbu    $t9, %lo(data_8)($t9)
/* 0AAC */ sb     $t9, 0x126($t8)
/* 0AB0 */ lw     $t6, 0x0($s1)
/* 0AB4 */ sh     $s2, 0xEA($t6)
/* 0AB8 */ lw     $t7, 0x0($s1)
/* 0ABC */ sh     $t2, 0xEC($t7)
/* 0AC0 */ lw     $t8, 0x0($s1)
/* 0AC4 */ lw     $t9, 0x4($s0)
/* 0AC8 */ sw     $t9, 0x4($t8)
/* 0ACC */ lw     $t6, 0x0($s1)
/* 0AD0 */ sw     $zero, 0x0($t6)
/* 0AD4 */ lw     $t9, 0x0($s1)
/* 0AD8 */ lb     $t7, 0x5C($s0)
/* 0ADC */ sb     $t7, 0x135($t9)
/* 0AE0 */ lw     $t6, 0x0($s1)
/* 0AE4 */ lw     $t8, 0x40($s0)
/* 0AE8 */ sb     $t8, 0x136($t6)
/* 0AEC */ lw     $t9, 0x0($s1)
/* 0AF0 */ lw     $t7, 0x3C($s0)
/* 0AF4 */ sb     $t7, 0x137($t9)
/* 0AF8 */ lw     $t6, 0x0($s1)
/* 0AFC */ lbu    $t8, 0x59($s0)
/* 0B00 */ sb     $t8, 0x138($t6)
/* 0B04 */ lw     $t7, 0x0($s1)
/* 0B08 */ sh     $zero, 0xE6($t7)
/* 0B0C */ lw     $t9, 0x0($s1)
/* 0B10 */ sb     $zero, 0x130($t9)
/* 0B14 */ lw     $t8, 0x0($s1)
/* 0B18 */ sb     $zero, 0x13B($t8)
/* 0B1C */ lw     $t6, 0x0($s1)
/* 0B20 */ lw     $v0, 0x74($sp)
/* 0B24 */ sb     $zero, 0x13E($t6)
/* 0B28 */ lw     $t7, 0x0($s1)
/* 0B2C */ sw     $zero, 0x98($t7)
/* 0B30 */ lw     $t9, 0x0($s1)
/* 0B34 */ beqz   $v0, .LB54
/* 0B38 */ sb     $zero, 0x13F($t9)
/* 0B3C */ lw     $t8, 0x0($s1)
/* 0B40 */ addiu  $t6, $zero, 0x1
/* 0B44 */ sw     $v0, 0x98($t8)
/* 0B48 */ lw     $t7, 0x0($s1)
/* 0B4C */ b      .LB80
/* 0B50 */ sb     $t6, 0x13F($t7)
.LB54:
/* 0B54 */ lw     $a0, 0x70($sp)
/* 0B58 */ beql   $a0, $zero, .LB84
/* 0B5C */ lw     $t6, 0x54($s0)
/* 0B60 */ lw     $t9, GOT_texLoad($gp)
/* 0B64 */ jalr   $t9
/* 0B68 */ nop
/* 0B6C */ lw     $t9, 0x0($s1)
/* 0B70 */ lw     $gp, 0x20($sp)
/* 0B74 */ sw     $v0, 0x98($t9)
/* 0B78 */ lw     $t8, 0x0($s1)
/* 0B7C */ sb     $zero, 0x13F($t8)
.LB80:
/* 0B80 */ lw     $t6, 0x54($s0)
.LB84:
/* 0B84 */ lui    $at, 0x4
/* 0B88 */ and    $t7, $t6, $at
/* 0B8C */ beql   $t7, $zero, .LBB4
/* 0B90 */ lbu    $t9, 0x5B($s0)
/* 0B94 */ lw     $t9, GOT_text($gp)
/* 0B98 */ or     $a0, $s1, $zero
/* 0B9C */ addiu  $a1, $zero, 0x1
/* 0BA0 */ addiu  $t9, $t9, %lo(modgfxRotatePoints)
/* 0BA4 */ jalr   $t9
/* 0BA8 */ nop
/* 0BAC */ lw     $gp, 0x20($sp)
/* 0BB0 */ lbu    $t9, 0x5B($s0)
.LBB4:
/* 0BB4 */ lw     $t8, 0x0($s1)
/* 0BB8 */ sb     $t9, 0x132($t8)
/* 0BBC */ lw     $a3, 0x0($s1)
/* 0BC0 */ addiu  $t9, $zero, 0xFF
/* 0BC4 */ lbu    $v0, 0x132($a3)
/* 0BC8 */ beql   $v0, $zero, .LC10
/* 0BCC */ sb     $zero, 0x133($a3)
/* 0BD0 */ addiu  $t6, $zero, 0x3C
/* 0BD4 */ div    $zero, $t6, $v0
/* 0BD8 */ mflo   $t7
/* 0BDC */ sb     $t7, 0x133($a3)
/* 0BE0 */ bnez   $v0, .LBEC
/* 0BE4 */ nop
/* 0BE8 */ break  7
.LBEC:
/* 0BEC */ addiu  $at, $zero, -0x1
/* 0BF0 */ bne    $v0, $at, .LC04
/* 0BF4 */ lui    $at, 0x8000
/* 0BF8 */ bne    $t6, $at, .LC04
/* 0BFC */ nop
/* 0C00 */ break  6
.LC04:
/* 0C04 */ b      .LC14
/* 0C08 */ lw     $a3, 0x0($s1)
/* 0C0C */ sb     $zero, 0x133($a3)
.LC10:
/* 0C10 */ lw     $a3, 0x0($s1)
.LC14:
/* 0C14 */ lbu    $v0, 0x133($a3)
/* 0C18 */ beql   $v0, $zero, .LC5C
/* 0C1C */ sb     $zero, 0x134($a3)
/* 0C20 */ div    $zero, $t9, $v0
/* 0C24 */ mflo   $t8
/* 0C28 */ sb     $t8, 0x134($a3)
/* 0C2C */ bnez   $v0, .LC38
/* 0C30 */ nop
/* 0C34 */ break  7
.LC38:
/* 0C38 */ addiu  $at, $zero, -0x1
/* 0C3C */ bne    $v0, $at, .LC50
/* 0C40 */ lui    $at, 0x8000
/* 0C44 */ bne    $t9, $at, .LC50
/* 0C48 */ nop
/* 0C4C */ break  6
.LC50:
/* 0C50 */ b      .LC60
/* 0C54 */ lw     $t6, 0x0($s1)
/* 0C58 */ sb     $zero, 0x134($a3)
.LC5C:
/* 0C5C */ lw     $t6, 0x0($s1)
.LC60:
/* 0C60 */ sb     $zero, 0x131($t6)
/* 0C64 */ lw     $t9, 0x0($s1)
/* 0C68 */ lh     $t7, 0x44($s0)
/* 0C6C */ sw     $t7, 0xA8($t9)
/* 0C70 */ lw     $t8, 0x0($s1)
/* 0C74 */ lh     $v0, 0x10C($t8)
.LC78:
/* 0C78 */ lw     $ra, 0x24($sp)
/* 0C7C */ lw     $s0, 0x14($sp)
/* 0C80 */ lw     $s1, 0x18($sp)
/* 0C84 */ lw     $s2, 0x1C($sp)
/* 0C88 */ jr     $ra
/* 0C8C */ addiu  $sp, $sp, 0x58

# Per frame: runs the steps of all effects.
# export 2
glabel modgfxUpdate
/* 0C90 */ lui    $gp, 0x0
/* 0C94 */ ori    $gp, $gp, 0x0
/* 0C98 */ nop
/* 0C9C */ addiu  $sp, $sp, -0x110
/* 0CA0 */ sw     $ra, 0x64($sp)
/* 0CA4 */ sw     $fp, 0x60($sp)
/* 0CA8 */ sw     $gp, 0x5C($sp)
/* 0CAC */ sw     $s7, 0x58($sp)
/* 0CB0 */ sw     $s6, 0x54($sp)
/* 0CB4 */ sw     $s5, 0x50($sp)
/* 0CB8 */ sw     $s4, 0x4C($sp)
/* 0CBC */ sw     $s3, 0x48($sp)
/* 0CC0 */ sw     $s2, 0x44($sp)
/* 0CC4 */ sw     $s1, 0x40($sp)
/* 0CC8 */ sw     $s0, 0x3C($sp)
/* 0CCC */ sdc1   $f24, 0x30($sp)
/* 0CD0 */ sdc1   $f22, 0x28($sp)
/* 0CD4 */ sdc1   $f20, 0x20($sp)
/* 0CD8 */ sw     $a0, 0x110($sp)
/* 0CDC */ sw     $a1, 0x114($sp)
/* 0CE0 */ sw     $a2, 0x118($sp)
/* 0CE4 */ lw     $t9, GOT_envFxOffFlag($gp)
/* 0CE8 */ lw     $at, GOT_D_8008C504($gp)
/* 0CEC */ addiu  $t6, $zero, 0x2
/* 0CF0 */ sw     $zero, 0x104($sp)
/* 0CF4 */ or     $fp, $zero, $zero
/* 0CF8 */ addiu  $a0, $zero, -0x1
/* 0CFC */ jalr   $t9
/* 0D00 */ sb     $t6, 0x0($at)
/* 0D04 */ addiu  $at, $zero, 0x1
/* 0D08 */ beq    $v0, $at, .L21B4
/* 0D0C */ lw     $gp, 0x5C($sp)
/* 0D10 */ lw     $at, GOT_D_8008C958($gp)
/* 0D14 */ lw     $s6, GOT_bss($gp)
/* 0D18 */ mtc1   $zero, $f20
/* 0D1C */ lwc1   $f4, 0x0($at)
/* 0D20 */ lw     $at, GOT_data($gp)
/* 0D24 */ or     $s4, $zero, $zero
/* 0D28 */ lw     $s7, GOT_gDLL_partfx($gp)
/* 0D2C */ swc1   $f4, %lo(data_C)($at)
/* 0D30 */ lw     $at, GOT_ro($gp)
/* 0D34 */ addiu  $s6, $s6, %lo(bss_0)
/* 0D38 */ lwc1   $f24, %lo(ro_54)($at)
/* 0D3C */ lui    $at, 0x3F80
/* 0D40 */ mtc1   $at, $f22
/* 0D44 */ nop
.LD48:
/* 0D48 */ lw     $s1, 0x0($s6)
.LD4C:
/* 0D4C */ sw     $zero, 0xEC($sp)
/* 0D50 */ beql   $s1, $zero, .L2194
/* 0D54 */ lw     $t1, 0xEC($sp)
/* 0D58 */ lh     $t7, 0x10C($s1)
/* 0D5C */ addiu  $at, $zero, -0x1
/* 0D60 */ beql   $t7, $at, .L2194
/* 0D64 */ lw     $t1, 0xEC($sp)
/* 0D68 */ sw     $s4, 0x108($sp)
/* 0D6C */ sw     $zero, 0xFC($sp)
/* 0D70 */ sb     $zero, 0x13E($s1)
/* 0D74 */ lw     $s1, 0x0($s6)
/* 0D78 */ addiu  $t6, $zero, 0x1
/* 0D7C */ lh     $t8, 0xFE($s1)
/* 0D80 */ bltzl  $t8, .LD9C
/* 0D84 */ lh     $t1, 0xFC($s1)
/* 0D88 */ lh     $t9, 0xFC($s1)
/* 0D8C */ addiu  $at, $zero, -0x1
/* 0D90 */ bnel   $t9, $at, .LE0C
/* 0D94 */ lbu    $v1, 0x13C($s1)
/* 0D98 */ lh     $t1, 0xFC($s1)
.LD9C:
/* 0D9C */ addiu  $t2, $t1, 0x1
/* 0DA0 */ sh     $t2, 0xFC($s1)
/* 0DA4 */ lw     $s1, 0x0($s6)
/* 0DA8 */ lh     $v0, 0xFC($s1)
/* 0DAC */ slti   $at, $v0, 0x7
/* 0DB0 */ bnez   $at, .LDD8
/* 0DB4 */ sll    $t3, $v0, 1
/* 0DB8 */ lw     $t9, GOT_text($gp)
/* 0DBC */ lh     $a0, 0x10C($s1)
/* 0DC0 */ or     $a1, $zero, $zero
/* 0DC4 */ addiu  $t9, $t9, %lo(modgfxFree)
/* 0DC8 */ jalr   $t9
/* 0DCC */ nop
/* 0DD0 */ b      .L219C
/* 0DD4 */ lw     $gp, 0x5C($sp)
.LDD8:
/* 0DD8 */ addu   $t4, $s1, $t3
/* 0DDC */ lh     $t5, 0xEE($t4)
/* 0DE0 */ lw     $t9, GOT_text($gp)
/* 0DE4 */ or     $a1, $zero, $zero
/* 0DE8 */ sh     $t5, 0xFE($s1)
/* 0DEC */ addiu  $t9, $t9, %lo(modgfxKeepPoints)
/* 0DF0 */ sw     $t6, 0xFC($sp)
/* 0DF4 */ jalr   $t9
/* 0DF8 */ lw     $a0, 0x0($s6)
/* 0DFC */ lw     $gp, 0x5C($sp)
/* 0E00 */ b      .LE84
/* 0E04 */ lw     $s1, 0x0($s6)
/* 0E08 */ lbu    $v1, 0x13C($s1)
.LE0C:
/* 0E0C */ addiu  $t2, $zero, 0x1
/* 0E10 */ beql   $v1, $zero, .LE88
/* 0E14 */ lw     $t4, 0x104($sp)
/* 0E18 */ sh     $v1, 0xFC($s1)
/* 0E1C */ lw     $t7, 0x0($s6)
/* 0E20 */ sb     $zero, 0x13C($t7)
/* 0E24 */ lw     $s1, 0x0($s6)
/* 0E28 */ lh     $v0, 0xFC($s1)
/* 0E2C */ slti   $at, $v0, 0x7
/* 0E30 */ bnez   $at, .LE58
/* 0E34 */ sll    $t8, $v0, 1
/* 0E38 */ lw     $t9, GOT_text($gp)
/* 0E3C */ lh     $a0, 0x10C($s1)
/* 0E40 */ or     $a1, $zero, $zero
/* 0E44 */ addiu  $t9, $t9, %lo(modgfxFree)
/* 0E48 */ jalr   $t9
/* 0E4C */ nop
/* 0E50 */ b      .L219C
/* 0E54 */ lw     $gp, 0x5C($sp)
.LE58:
/* 0E58 */ addu   $t9, $s1, $t8
/* 0E5C */ lh     $t1, 0xEE($t9)
/* 0E60 */ lw     $t9, GOT_text($gp)
/* 0E64 */ or     $a1, $zero, $zero
/* 0E68 */ sh     $t1, 0xFE($s1)
/* 0E6C */ addiu  $t9, $t9, %lo(modgfxKeepPoints)
/* 0E70 */ sw     $t2, 0xFC($sp)
/* 0E74 */ jalr   $t9
/* 0E78 */ lw     $a0, 0x0($s6)
/* 0E7C */ lw     $gp, 0x5C($sp)
/* 0E80 */ lw     $s1, 0x0($s6)
.LE84:
/* 0E84 */ lw     $t4, 0x104($sp)
.LE88:
/* 0E88 */ lw     $t9, GOT_text($gp)
/* 0E8C */ sw     $zero, 0xF8($sp)
/* 0E90 */ sw     $zero, 0xF4($sp)
/* 0E94 */ sll    $t5, $t4, 2
/* 0E98 */ lw     $t3, 0x9C($s1)
/* 0E9C */ subu   $t5, $t5, $t4
/* 0EA0 */ sll    $t5, $t5, 3
/* 0EA4 */ addiu  $t9, $t9, %lo(modgfxCopyPoints)
/* 0EA8 */ sw     $zero, 0xF0($sp)
/* 0EAC */ sw     $zero, 0x104($sp)
/* 0EB0 */ or     $a0, $s1, $zero
/* 0EB4 */ lw     $a2, 0xFC($sp)
/* 0EB8 */ jalr   $t9
/* 0EBC */ addu   $a1, $t3, $t5
/* 0EC0 */ lw     $t6, 0x0($s6)
/* 0EC4 */ lw     $gp, 0x5C($sp)
/* 0EC8 */ or     $s5, $zero, $zero
/* 0ECC */ lb     $t7, 0x139($t6)
/* 0ED0 */ blezl  $t7, .L2170
/* 0ED4 */ lw     $t3, 0xF0($sp)
/* 0ED8 */ lw     $s1, 0x0($s6)
.LEDC:
/* 0EDC */ lw     $t8, 0x9C($s1)
/* 0EE0 */ lh     $v0, 0xFC($s1)
/* 0EE4 */ addu   $s3, $t8, $s5
/* 0EE8 */ lbu    $t9, 0x16($s3)
/* 0EEC */ bnel   $t9, $v0, .L2138
/* 0EF0 */ lw     $t7, 0x108($sp)
/* 0EF4 */ lw     $v1, 0x0($s3)
/* 0EF8 */ andi   $t1, $v1, 0x1000
/* 0EFC */ beqz   $t1, .LF50
/* 0F00 */ andi   $t7, $v1, 0x2000
/* 0F04 */ lwc1   $f6, 0x4($s3)
/* 0F08 */ c.lt.s $f20, $f6
/* 0F0C */ nop
/* 0F10 */ bc1f   .LF50
/* 0F14 */ nop
/* 0F18 */ blez   $v0, .LF50
/* 0F1C */ nop
/* 0F20 */ lh     $t2, 0x14($s3)
/* 0F24 */ addiu  $t5, $zero, -0x1
/* 0F28 */ sh     $t2, 0xFC($s1)
/* 0F2C */ lw     $t4, 0x0($s6)
/* 0F30 */ lw     $t3, 0x9C($t4)
/* 0F34 */ addu   $s3, $t3, $s5
/* 0F38 */ lwc1   $f8, 0x4($s3)
/* 0F3C */ sub.s  $f10, $f8, $f22
/* 0F40 */ swc1   $f10, 0x4($s3)
/* 0F44 */ lw     $t6, 0x0($s6)
/* 0F48 */ b      .L216C
/* 0F4C */ sh     $t5, 0xFE($t6)
.LF50:
/* 0F50 */ beqz   $t7, .LFD0
/* 0F54 */ sll    $t6, $v1, 3
/* 0F58 */ lbu    $t8, 0x13A($s1)
/* 0F5C */ beqz   $t8, .LFA4
/* 0F60 */ nop
/* 0F64 */ sb     $zero, 0x13A($s1)
/* 0F68 */ lw     $t9, 0x0($s6)
/* 0F6C */ addiu  $t4, $zero, 0x20
/* 0F70 */ addiu  $t7, $zero, -0x1
/* 0F74 */ lw     $t1, 0x9C($t9)
/* 0F78 */ addiu  $t9, $zero, 0x1
/* 0F7C */ addu   $t2, $t1, $s5
/* 0F80 */ sw     $zero, 0x0($t2)
/* 0F84 */ lw     $t3, 0x0($s6)
/* 0F88 */ lw     $t5, 0x9C($t3)
/* 0F8C */ addu   $t6, $t5, $s5
/* 0F90 */ sw     $t4, 0x0($t6)
/* 0F94 */ lw     $t8, 0x0($s6)
/* 0F98 */ sh     $t7, 0xFE($t8)
/* 0F9C */ b      .L216C
/* 0FA0 */ sw     $t9, 0xEC($sp)
.LFA4:
/* 0FA4 */ blez   $v0, .LFD0
/* 0FA8 */ addiu  $t1, $zero, 0x1
/* 0FAC */ sw     $t1, 0xF0($sp)
/* 0FB0 */ lh     $t2, 0x14($s3)
/* 0FB4 */ addiu  $t3, $zero, -0x1
/* 0FB8 */ addiu  $t4, $zero, 0x1
/* 0FBC */ sh     $t2, 0xFC($s1)
/* 0FC0 */ lw     $t5, 0x0($s6)
/* 0FC4 */ sh     $t3, 0xFE($t5)
/* 0FC8 */ b      .L216C
/* 0FCC */ sw     $t4, 0xEC($sp)
.LFD0:
/* 0FD0 */ bgez   $t6, .L1384
/* 0FD4 */ addiu  $a0, $sp, 0xB4
/* 0FD8 */ lwc1   $f16, 0x60($s1)
/* 0FDC */ swc1   $f16, 0xD8($sp)
/* 0FE0 */ lwc1   $f18, 0x64($s1)
/* 0FE4 */ swc1   $f18, 0xDC($sp)
/* 0FE8 */ lwc1   $f4, 0x68($s1)
/* 0FEC */ swc1   $f20, 0xC0($sp)
/* 0FF0 */ swc1   $f20, 0xC4($sp)
/* 0FF4 */ swc1   $f20, 0xC8($sp)
/* 0FF8 */ swc1   $f22, 0xBC($sp)
/* 0FFC */ swc1   $f4, 0xE0($sp)
/* 1000 */ lw     $t7, 0xA4($s1)
/* 1004 */ andi   $t8, $t7, 0x1
/* 1008 */ bnel   $t8, $zero, .L1024
/* 100C */ lh     $t2, 0xC($s1)
/* 1010 */ lw     $t9, 0x4($s1)
/* 1014 */ lh     $t1, 0x0($t9)
/* 1018 */ b      .L1028
/* 101C */ sh     $t1, 0xB4($sp)
/* 1020 */ lh     $t2, 0xC($s1)
.L1024:
/* 1024 */ sh     $t2, 0xB4($sp)
.L1028:
/* 1028 */ lw     $t9, GOT_vec3fRotate($gp)
/* 102C */ sh     $zero, 0xB6($sp)
/* 1030 */ sh     $zero, 0xB8($sp)
/* 1034 */ jalr   $t9
/* 1038 */ addiu  $a1, $sp, 0xD8
/* 103C */ lw     $s1, 0x0($s6)
/* 1040 */ lw     $gp, 0x5C($sp)
/* 1044 */ lw     $a0, 0x0($s1)
/* 1048 */ bnez   $a0, .L1160
/* 104C */ nop
/* 1050 */ lw     $t3, 0xA4($s1)
/* 1054 */ lwc1   $f18, 0xD8($sp)
/* 1058 */ andi   $t5, $t3, 0x1
/* 105C */ bnel   $t5, $zero, .L10A8
/* 1060 */ lwc1   $f16, 0x18($s1)
/* 1064 */ lw     $t4, 0x4($s1)
/* 1068 */ lwc1   $f8, 0xD8($sp)
/* 106C */ lwc1   $f18, 0xDC($sp)
/* 1070 */ lwc1   $f6, 0x18($t4)
/* 1074 */ add.s  $f10, $f6, $f8
/* 1078 */ lwc1   $f8, 0xE0($sp)
/* 107C */ swc1   $f10, 0xD8($sp)
/* 1080 */ lw     $t6, 0x4($s1)
/* 1084 */ lwc1   $f16, 0x1C($t6)
/* 1088 */ add.s  $f4, $f16, $f18
/* 108C */ swc1   $f4, 0xDC($sp)
/* 1090 */ lw     $t7, 0x4($s1)
/* 1094 */ lwc1   $f6, 0x20($t7)
/* 1098 */ add.s  $f10, $f6, $f8
/* 109C */ b      .L10D0
/* 10A0 */ swc1   $f10, 0xE0($sp)
/* 10A4 */ lwc1   $f16, 0x18($s1)
.L10A8:
/* 10A8 */ lwc1   $f8, 0xDC($sp)
/* 10AC */ add.s  $f4, $f16, $f18
/* 10B0 */ lwc1   $f18, 0xE0($sp)
/* 10B4 */ swc1   $f4, 0xD8($sp)
/* 10B8 */ lwc1   $f6, 0x1C($s1)
/* 10BC */ add.s  $f10, $f6, $f8
/* 10C0 */ swc1   $f10, 0xDC($sp)
/* 10C4 */ lwc1   $f16, 0x20($s1)
/* 10C8 */ add.s  $f4, $f16, $f18
/* 10CC */ swc1   $f4, 0xE0($sp)
.L10D0:
/* 10D0 */ lw     $t9, GOT_objNewPlacement($gp)
/* 10D4 */ addiu  $a0, $zero, 0x20
/* 10D8 */ addiu  $a1, $zero, 0x66
/* 10DC */ jalr   $t9
/* 10E0 */ nop
/* 10E4 */ lw     $gp, 0x5C($sp)
/* 10E8 */ addiu  $t8, $zero, 0x10
/* 10EC */ addiu  $t9, $zero, 0xA
/* 10F0 */ addiu  $t1, $zero, 0x1
/* 10F4 */ sb     $t8, 0x19($v0)
/* 10F8 */ sb     $t9, 0x18($v0)
/* 10FC */ sb     $t1, 0x1A($v0)
/* 1100 */ lwc1   $f6, 0xD8($sp)
/* 1104 */ or     $a0, $v0, $zero
/* 1108 */ addiu  $a1, $zero, 0x5
/* 110C */ swc1   $f6, 0x8($v0)
/* 1110 */ lwc1   $f8, 0xDC($sp)
/* 1114 */ addiu  $a2, $zero, -0x1
/* 1118 */ addiu  $a3, $zero, -0x1
/* 111C */ swc1   $f8, 0xC($v0)
/* 1120 */ lwc1   $f10, 0xE0($sp)
/* 1124 */ swc1   $f10, 0x10($v0)
/* 1128 */ lw     $t9, GOT_objSetupObject($gp)
/* 112C */ sw     $zero, 0x10($sp)
/* 1130 */ jalr   $t9
/* 1134 */ nop
/* 1138 */ lw     $t2, 0x0($s6)
/* 113C */ lw     $gp, 0x5C($sp)
/* 1140 */ addiu  $t3, $zero, 0x1
/* 1144 */ sw     $v0, 0x0($t2)
/* 1148 */ lw     $t5, 0x0($s6)
/* 114C */ lw     $t4, 0x0($t5)
/* 1150 */ sw     $t3, 0xE0($t4)
/* 1154 */ lw     $s1, 0x0($s6)
/* 1158 */ b      .L121C
/* 115C */ lw     $a0, 0x0($s1)
.L1160:
/* 1160 */ beqz   $a0, .L121C
/* 1164 */ nop
/* 1168 */ lw     $t6, 0xA4($s1)
/* 116C */ lwc1   $f8, 0xD8($sp)
/* 1170 */ andi   $t7, $t6, 0x1
/* 1174 */ bnel   $t7, $zero, .L11C0
/* 1178 */ lwc1   $f6, 0x18($s1)
/* 117C */ lw     $t8, 0x4($s1)
/* 1180 */ lwc1   $f18, 0xD8($sp)
/* 1184 */ lwc1   $f8, 0xDC($sp)
/* 1188 */ lwc1   $f16, 0x18($t8)
/* 118C */ add.s  $f4, $f16, $f18
/* 1190 */ lwc1   $f18, 0xE0($sp)
/* 1194 */ swc1   $f4, 0xD8($sp)
/* 1198 */ lw     $t9, 0x4($s1)
/* 119C */ lwc1   $f6, 0x1C($t9)
/* 11A0 */ add.s  $f10, $f6, $f8
/* 11A4 */ swc1   $f10, 0xDC($sp)
/* 11A8 */ lw     $t1, 0x4($s1)
/* 11AC */ lwc1   $f16, 0x20($t1)
/* 11B0 */ add.s  $f4, $f16, $f18
/* 11B4 */ b      .L11E8
/* 11B8 */ swc1   $f4, 0xE0($sp)
/* 11BC */ lwc1   $f6, 0x18($s1)
.L11C0:
/* 11C0 */ lwc1   $f18, 0xDC($sp)
/* 11C4 */ add.s  $f10, $f6, $f8
/* 11C8 */ lwc1   $f8, 0xE0($sp)
/* 11CC */ swc1   $f10, 0xD8($sp)
/* 11D0 */ lwc1   $f16, 0x1C($s1)
/* 11D4 */ add.s  $f4, $f16, $f18
/* 11D8 */ swc1   $f4, 0xDC($sp)
/* 11DC */ lwc1   $f6, 0x20($s1)
/* 11E0 */ add.s  $f10, $f6, $f8
/* 11E4 */ swc1   $f10, 0xE0($sp)
.L11E8:
/* 11E8 */ lwc1   $f16, 0xD8($sp)
/* 11EC */ lw     $t2, 0x0($s1)
/* 11F0 */ swc1   $f16, 0x18($t2)
/* 11F4 */ lw     $t5, 0x0($s6)
/* 11F8 */ lwc1   $f18, 0xDC($sp)
/* 11FC */ lw     $t3, 0x0($t5)
/* 1200 */ swc1   $f18, 0x1C($t3)
/* 1204 */ lw     $t4, 0x0($s6)
/* 1208 */ lwc1   $f4, 0xE0($sp)
/* 120C */ lw     $t6, 0x0($t4)
/* 1210 */ swc1   $f4, 0x20($t6)
/* 1214 */ lw     $s1, 0x0($s6)
/* 1218 */ lw     $a0, 0x0($s1)
.L121C:
/* 121C */ beqz   $a0, .L1384
/* 1220 */ nop
/* 1224 */ lw     $t7, 0x54($a0)
/* 1228 */ lw     $v0, 0x48($t7)
/* 122C */ beqz   $v0, .L1384
/* 1230 */ nop
/* 1234 */ lw     $t9, 0x9C($s1)
/* 1238 */ lh     $t8, 0x44($v0)
/* 123C */ addu   $t1, $t9, $s5
/* 1240 */ lwc1   $f6, 0x4($t1)
/* 1244 */ trunc.w.s $f8, $f6
/* 1248 */ mfc1   $t5, $f8
/* 124C */ nop
/* 1250 */ bne    $t8, $t5, .L1384
/* 1254 */ nop
/* 1258 */ lw     $t9, GOT_objFreeObject($gp)
/* 125C */ jalr   $t9
/* 1260 */ nop
/* 1264 */ lw     $t3, 0x0($s6)
/* 1268 */ lw     $gp, 0x5C($sp)
/* 126C */ lui    $at, 0x1000
/* 1270 */ sw     $zero, 0x0($t3)
/* 1274 */ lw     $t4, 0x0($s6)
/* 1278 */ lw     $t6, 0x9C($t4)
/* 127C */ addu   $s3, $t6, $s5
/* 1280 */ lw     $t7, 0x0($s3)
/* 1284 */ xor    $t9, $t7, $at
/* 1288 */ sw     $t9, 0x0($s3)
/* 128C */ lw     $s1, 0x0($s6)
/* 1290 */ lw     $t1, 0x9C($s1)
/* 1294 */ addu   $s3, $t1, $s5
/* 1298 */ lwc1   $f0, 0xC($s3)
/* 129C */ c.le.s $f20, $f0
/* 12A0 */ nop
/* 12A4 */ bc1fl  .L12FC
/* 12A8 */ cfc1   $t6, $31
/* 12AC */ lw     $a0, 0x4($s1)
/* 12B0 */ addiu  $t8, $zero, -0x1
/* 12B4 */ beql   $a0, $zero, .L12FC
/* 12B8 */ cfc1   $t6, $31
/* 12BC */ lw     $t5, 0x0($s7)
/* 12C0 */ sw     $t8, 0x10($sp)
/* 12C4 */ sw     $zero, 0x14($sp)
/* 12C8 */ lw     $t3, 0x0($t5)
/* 12CC */ trunc.w.s $f10, $f0
/* 12D0 */ lui    $a3, 0x20
/* 12D4 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 12D8 */ ori    $a3, $a3, 0x1
/* 12DC */ mfc1   $a1, $f10
/* 12E0 */ jalr   $t9
/* 12E4 */ addiu  $a2, $sp, 0xCC
/* 12E8 */ lw     $s1, 0x0($s6)
/* 12EC */ lw     $gp, 0x5C($sp)
/* 12F0 */ lw     $t4, 0x9C($s1)
/* 12F4 */ addu   $s3, $t4, $s5
/* 12F8 */ cfc1   $t6, $31
.L12FC:
/* 12FC */ addiu  $t7, $zero, 0x1
/* 1300 */ ctc1   $t7, $31
/* 1304 */ lwc1   $f16, 0x8($s3)
/* 1308 */ lui    $at, 0x4F00
/* 130C */ cvt.w.s $f18, $f16
/* 1310 */ cfc1   $t7, $31
/* 1314 */ nop
/* 1318 */ andi   $t7, $t7, 0x78
/* 131C */ beql   $t7, $zero, .L136C
/* 1320 */ mfc1   $t7, $f18
/* 1324 */ mtc1   $at, $f18
/* 1328 */ addiu  $t7, $zero, 0x1
/* 132C */ sub.s  $f18, $f16, $f18
/* 1330 */ ctc1   $t7, $31
/* 1334 */ nop
/* 1338 */ cvt.w.s $f18, $f18
/* 133C */ cfc1   $t7, $31
/* 1340 */ nop
/* 1344 */ andi   $t7, $t7, 0x78
/* 1348 */ bnez   $t7, .L1360
/* 134C */ nop
/* 1350 */ mfc1   $t7, $f18
/* 1354 */ lui    $at, 0x8000
/* 1358 */ b      .L1378
/* 135C */ or     $t7, $t7, $at
.L1360:
/* 1360 */ b      .L1378
/* 1364 */ addiu  $t7, $zero, -0x1
/* 1368 */ mfc1   $t7, $f18
.L136C:
/* 136C */ nop
/* 1370 */ bltz   $t7, .L1360
/* 1374 */ nop
.L1378:
/* 1378 */ ctc1   $t6, $31
/* 137C */ b      .L216C
/* 1380 */ sb     $t7, 0x13C($s1)
.L1384:
/* 1384 */ lw     $t9, GOT_objGetList($gp)
/* 1388 */ addiu  $a0, $sp, 0x94
/* 138C */ addiu  $a1, $sp, 0x98
/* 1390 */ jalr   $t9
/* 1394 */ nop
/* 1398 */ lw     $s1, 0x0($s6)
/* 139C */ lui    $at, 0x2000
/* 13A0 */ lw     $gp, 0x5C($sp)
/* 13A4 */ lw     $s0, 0x9C($s1)
/* 13A8 */ or     $t0, $v0, $zero
/* 13AC */ addu   $s3, $s0, $s5
/* 13B0 */ lw     $v1, 0x0($s3)
/* 13B4 */ and    $a0, $v1, $at
/* 13B8 */ beqz   $a0, .L172C
/* 13BC */ nop
/* 13C0 */ lw     $t1, 0x4($s1)
/* 13C4 */ beqz   $t1, .L172C
/* 13C8 */ nop
/* 13CC */ lh     $t2, 0x14($s3)
/* 13D0 */ beqz   $t2, .L172C
/* 13D4 */ nop
/* 13D8 */ lh     $t8, 0x10E($s1)
/* 13DC */ addiu  $at, $zero, -0x1
/* 13E0 */ bnel   $t8, $at, .L1404
/* 13E4 */ lwc1   $f8, 0x60($s1)
/* 13E8 */ lwc1   $f4, 0xC($s3)
/* 13EC */ trunc.w.s $f6, $f4
/* 13F0 */ mfc1   $t3, $f6
/* 13F4 */ nop
/* 13F8 */ sh     $t3, 0x10E($s1)
/* 13FC */ lw     $s1, 0x0($s6)
/* 1400 */ lwc1   $f8, 0x60($s1)
.L1404:
/* 1404 */ swc1   $f8, 0xD8($sp)
/* 1408 */ lwc1   $f10, 0x64($s1)
/* 140C */ swc1   $f10, 0xDC($sp)
/* 1410 */ lwc1   $f16, 0x68($s1)
/* 1414 */ swc1   $f16, 0xE0($sp)
/* 1418 */ lw     $t9, 0xA4($s1)
/* 141C */ andi   $t4, $t9, 0x1
/* 1420 */ bnel   $t4, $zero, .L146C
/* 1424 */ lwc1   $f8, 0x18($s1)
/* 1428 */ lw     $t6, 0x4($s1)
/* 142C */ lwc1   $f4, 0xD8($sp)
/* 1430 */ lwc1   $f10, 0xDC($sp)
/* 1434 */ lwc1   $f18, 0x18($t6)
/* 1438 */ add.s  $f6, $f18, $f4
/* 143C */ lwc1   $f4, 0xE0($sp)
/* 1440 */ swc1   $f6, 0xD8($sp)
/* 1444 */ lw     $t7, 0x4($s1)
/* 1448 */ lwc1   $f8, 0x1C($t7)
/* 144C */ add.s  $f16, $f8, $f10
/* 1450 */ swc1   $f16, 0xDC($sp)
/* 1454 */ lw     $t1, 0x4($s1)
/* 1458 */ lwc1   $f18, 0x20($t1)
/* 145C */ add.s  $f6, $f18, $f4
/* 1460 */ b      .L1480
/* 1464 */ swc1   $f6, 0xE0($sp)
/* 1468 */ lwc1   $f8, 0x18($s1)
.L146C:
/* 146C */ swc1   $f8, 0xD8($sp)
/* 1470 */ lwc1   $f10, 0x1C($s1)
/* 1474 */ swc1   $f10, 0xDC($sp)
/* 1478 */ lwc1   $f16, 0x20($s1)
/* 147C */ swc1   $f16, 0xE0($sp)
.L1480:
/* 1480 */ lw     $s0, 0x9C($s1)
/* 1484 */ lw     $v1, 0x94($sp)
/* 1488 */ lw     $t5, 0x98($sp)
/* 148C */ addu   $s3, $s0, $s5
/* 1490 */ lwc1   $f0, 0x4($s3)
/* 1494 */ slt    $at, $v1, $t5
/* 1498 */ c.eq.s $f24, $f0
/* 149C */ nop
/* 14A0 */ bc1f   .L1578
/* 14A4 */ nop
/* 14A8 */ lw     $t2, 0xA0($s1)
/* 14AC */ bnez   $t2, .L1578
/* 14B0 */ nop
/* 14B4 */ lw     $t9, GOT_mmAlloc($gp)
/* 14B8 */ addiu  $a0, $zero, 0x28
/* 14BC */ addiu  $a1, $zero, 0x12
/* 14C0 */ jalr   $t9
/* 14C4 */ or     $a2, $zero, $zero
/* 14C8 */ lw     $t8, 0x0($s6)
/* 14CC */ lw     $gp, 0x5C($sp)
/* 14D0 */ addiu  $a1, $zero, 0xC
/* 14D4 */ sw     $v0, 0xA0($t8)
/* 14D8 */ lw     $s1, 0x0($s6)
/* 14DC */ lw     $t9, GOT_queueReadFilePart($gp)
/* 14E0 */ addiu  $a3, $zero, 0x28
/* 14E4 */ lw     $t5, 0x9C($s1)
/* 14E8 */ lw     $a0, 0xA0($s1)
/* 14EC */ addu   $t3, $t5, $s5
/* 14F0 */ lwc1   $f18, 0x8($t3)
/* 14F4 */ trunc.w.s $f4, $f18
/* 14F8 */ mfc1   $a2, $f4
/* 14FC */ nop
/* 1500 */ sll    $t4, $a2, 16
/* 1504 */ sra    $t6, $t4, 16
/* 1508 */ sll    $t7, $t6, 2
/* 150C */ addu   $t7, $t7, $t6
/* 1510 */ jalr   $t9
/* 1514 */ sll    $a2, $t7, 3
/* 1518 */ lw     $s1, 0x0($s6)
/* 151C */ lw     $gp, 0x5C($sp)
/* 1520 */ lw     $a2, 0xA0($s1)
/* 1524 */ beql   $a2, $zero, .L1564
/* 1528 */ addiu  $t8, $zero, 0x1
/* 152C */ lw     $t1, GOT_gDLL_newlfx($gp)
/* 1530 */ lw     $a0, 0x4($s1)
/* 1534 */ sw     $zero, 0x14($sp)
/* 1538 */ lw     $t1, 0x0($t1)
/* 153C */ sw     $zero, 0x10($sp)
/* 1540 */ or     $a3, $zero, $zero
/* 1544 */ lw     $t2, 0x0($t1)
/* 1548 */ or     $a1, $a0, $zero
/* 154C */ lw     $t9, 0x4($t2)  # gDLL_newlfx[0]
/* 1550 */ jalr   $t9
/* 1554 */ nop
/* 1558 */ lw     $gp, 0x5C($sp)
/* 155C */ lw     $s1, 0x0($s6)
/* 1560 */ addiu  $t8, $zero, 0x1
.L1564:
/* 1564 */ sb     $t8, 0x13D($s1)
/* 1568 */ lw     $s1, 0x0($s6)
/* 156C */ lw     $s0, 0x9C($s1)
/* 1570 */ b      .L1724
/* 1574 */ addu   $s3, $s0, $s5
.L1578:
/* 1578 */ beqz   $at, .L1724
/* 157C */ or     $fp, $v1, $zero
/* 1580 */ trunc.w.s $f6, $f0
/* 1584 */ sll    $a0, $v1, 2
/* 1588 */ addu   $v1, $v0, $a0
/* 158C */ mfc1   $a1, $f6
/* 1590 */ nop
/* 1594 */ sll    $t4, $a1, 24
/* 1598 */ sra    $a1, $t4, 24
.L159C:
/* 159C */ lw     $t7, 0x0($v1)
/* 15A0 */ lh     $t1, 0x44($t7)
/* 15A4 */ bne    $t1, $a1, .L1710
/* 15A8 */ addu   $s2, $t0, $a0
/* 15AC */ lw     $t2, 0x0($s2)
/* 15B0 */ lwc1   $f10, 0xD8($sp)
/* 15B4 */ lwc1   $f4, 0xDC($sp)
/* 15B8 */ lwc1   $f8, 0x18($t2)
/* 15BC */ sub.s  $f16, $f8, $f10
/* 15C0 */ lwc1   $f10, 0xE0($sp)
/* 15C4 */ swc1   $f16, 0x9C($sp)
/* 15C8 */ lw     $t9, 0x0($s2)
/* 15CC */ lwc1   $f18, 0x1C($t9)
/* 15D0 */ lw     $t9, GOT_sqrtf($gp)
/* 15D4 */ sub.s  $f6, $f18, $f4
/* 15D8 */ lwc1   $f18, 0x9C($sp)
/* 15DC */ swc1   $f6, 0xA0($sp)
/* 15E0 */ lw     $t8, 0x0($s2)
/* 15E4 */ mul.s  $f4, $f18, $f18
/* 15E8 */ lwc1   $f6, 0xA0($sp)
/* 15EC */ lwc1   $f8, 0x20($t8)
/* 15F0 */ sub.s  $f16, $f8, $f10
/* 15F4 */ mul.s  $f8, $f6, $f6
/* 15F8 */ swc1   $f16, 0xA4($sp)
/* 15FC */ lwc1   $f16, 0xA4($sp)
/* 1600 */ mul.s  $f18, $f16, $f16
/* 1604 */ add.s  $f10, $f4, $f8
/* 1608 */ jalr   $t9
/* 160C */ add.s  $f12, $f18, $f10
/* 1610 */ lw     $s1, 0x0($s6)
/* 1614 */ lw     $gp, 0x5C($sp)
/* 1618 */ lbu    $v0, 0x13D($s1)
/* 161C */ bnel   $v0, $zero, .L169C
/* 1620 */ lw     $s0, 0x9C($s1)
/* 1624 */ lw     $t5, 0x9C($s1)
/* 1628 */ addu   $s3, $t5, $s5
/* 162C */ lh     $t3, 0x14($s3)
/* 1630 */ mtc1   $t3, $f6
/* 1634 */ nop
/* 1638 */ cvt.s.w $f4, $f6
/* 163C */ c.lt.s $f0, $f4
/* 1640 */ nop
/* 1644 */ bc1fl  .L169C
/* 1648 */ lw     $s0, 0x9C($s1)
/* 164C */ lwc1   $f8, 0x8($s3)
/* 1650 */ lw     $t9, GOT_envLightFxStart($gp)
/* 1654 */ lw     $a0, 0x4($s1)
/* 1658 */ trunc.w.s $f16, $f8
/* 165C */ lw     $a1, 0x0($s2)
/* 1660 */ sw     $zero, 0x14($sp)
/* 1664 */ sw     $zero, 0x10($sp)
/* 1668 */ mfc1   $t7, $f16
/* 166C */ or     $a3, $zero, $zero
/* 1670 */ jalr   $t9
/* 1674 */ andi   $a2, $t7, 0xFFFF
/* 1678 */ lw     $t9, 0x0($s6)
/* 167C */ lw     $gp, 0x5C($sp)
/* 1680 */ addiu  $t2, $zero, 0x1
/* 1684 */ sb     $t2, 0x13D($t9)
/* 1688 */ lw     $s1, 0x0($s6)
/* 168C */ lw     $s0, 0x9C($s1)
/* 1690 */ b      .L1724
/* 1694 */ addu   $s3, $s0, $s5
/* 1698 */ lw     $s0, 0x9C($s1)
.L169C:
/* 169C */ addiu  $at, $zero, 0x1
/* 16A0 */ bne    $v0, $at, .L1724
/* 16A4 */ addu   $s3, $s0, $s5
/* 16A8 */ lh     $t8, 0x14($s3)
/* 16AC */ mtc1   $t8, $f18
/* 16B0 */ nop
/* 16B4 */ cvt.s.w $f10, $f18
/* 16B8 */ c.lt.s $f10, $f0
/* 16BC */ nop
/* 16C0 */ bc1f   .L1724
/* 16C4 */ nop
/* 16C8 */ lwc1   $f6, 0xC($s3)
/* 16CC */ lw     $t9, GOT_envLightFxStart($gp)
/* 16D0 */ lw     $a0, 0x4($s1)
/* 16D4 */ trunc.w.s $f4, $f6
/* 16D8 */ lw     $a1, 0x0($s2)
/* 16DC */ sw     $zero, 0x14($sp)
/* 16E0 */ sw     $zero, 0x10($sp)
/* 16E4 */ mfc1   $t4, $f4
/* 16E8 */ or     $a3, $zero, $zero
/* 16EC */ jalr   $t9
/* 16F0 */ andi   $a2, $t4, 0xFFFF
/* 16F4 */ lw     $t7, 0x0($s6)
/* 16F8 */ lw     $gp, 0x5C($sp)
/* 16FC */ sb     $zero, 0x13D($t7)
/* 1700 */ lw     $s1, 0x0($s6)
/* 1704 */ lw     $s0, 0x9C($s1)
/* 1708 */ b      .L1724
/* 170C */ addu   $s3, $s0, $s5
.L1710:
/* 1710 */ lw     $t1, 0x98($sp)
/* 1714 */ addiu  $fp, $fp, 0x1
/* 1718 */ addiu  $a0, $a0, 0x4
/* 171C */ bne    $fp, $t1, .L159C
/* 1720 */ addiu  $v1, $v1, 0x4
.L1724:
/* 1724 */ b      .L17AC
/* 1728 */ lw     $v1, 0x0($s3)
.L172C:
/* 172C */ beql   $a0, $zero, .L17B0
/* 1730 */ andi   $t8, $v1, 0x2
/* 1734 */ lw     $a0, 0x4($s1)
/* 1738 */ beql   $a0, $zero, .L17B0
/* 173C */ andi   $t8, $v1, 0x2
/* 1740 */ lh     $t2, 0x14($s3)
/* 1744 */ sll    $t9, $fp, 2
/* 1748 */ bnel   $t2, $zero, .L17B0
/* 174C */ andi   $t8, $v1, 0x2
/* 1750 */ lwc1   $f8, 0xC($s3)
/* 1754 */ addu   $t8, $t0, $t9
/* 1758 */ lw     $t9, GOT_envLightFxStart($gp)
/* 175C */ trunc.w.s $f16, $f8
/* 1760 */ lw     $a1, 0x0($t8)
/* 1764 */ sw     $zero, 0x14($sp)
/* 1768 */ sw     $zero, 0x10($sp)
/* 176C */ mfc1   $t4, $f16
/* 1770 */ or     $a3, $zero, $zero
/* 1774 */ jalr   $t9
/* 1778 */ andi   $a2, $t4, 0xFFFF
/* 177C */ lw     $t7, 0x0($s6)
/* 1780 */ lui    $at, 0x2000
/* 1784 */ lw     $gp, 0x5C($sp)
/* 1788 */ lw     $t1, 0x9C($t7)
/* 178C */ addu   $s3, $t1, $s5
/* 1790 */ lw     $t2, 0x0($s3)
/* 1794 */ xor    $t9, $t2, $at
/* 1798 */ sw     $t9, 0x0($s3)
/* 179C */ lw     $s1, 0x0($s6)
/* 17A0 */ lw     $s0, 0x9C($s1)
/* 17A4 */ addu   $s3, $s0, $s5
/* 17A8 */ lw     $v1, 0x0($s3)
.L17AC:
/* 17AC */ andi   $t8, $v1, 0x2
.L17B0:
/* 17B0 */ beqz   $t8, .L17F0
/* 17B4 */ or     $a0, $s1, $zero
/* 17B8 */ lw     $t9, GOT_text($gp)
/* 17BC */ addu   $a1, $s0, $s5
/* 17C0 */ lw     $a2, 0xFC($sp)
/* 17C4 */ addiu  $t9, $t9, %lo(modgfxStepScale)
/* 17C8 */ jalr   $t9
/* 17CC */ lbu    $a3, 0xFB($sp)
/* 17D0 */ lw     $t5, 0xF8($sp)
/* 17D4 */ lw     $s1, 0x0($s6)
/* 17D8 */ lw     $gp, 0x5C($sp)
/* 17DC */ addiu  $t3, $t5, 0x1
/* 17E0 */ sw     $t3, 0xF8($sp)
/* 17E4 */ lw     $s0, 0x9C($s1)
/* 17E8 */ addu   $s3, $s0, $s5
/* 17EC */ lw     $v1, 0x0($s3)
.L17F0:
/* 17F0 */ andi   $t4, $v1, 0x4
/* 17F4 */ beqz   $t4, .L1834
/* 17F8 */ or     $a0, $s1, $zero
/* 17FC */ lw     $t9, GOT_text($gp)
/* 1800 */ addu   $a1, $s0, $s5
/* 1804 */ lw     $a2, 0xFC($sp)
/* 1808 */ addiu  $t9, $t9, %lo(modgfxStepOpacity)
/* 180C */ jalr   $t9
/* 1810 */ lbu    $a3, 0xF7($sp)
/* 1814 */ lw     $t6, 0xF4($sp)
/* 1818 */ lw     $s1, 0x0($s6)
/* 181C */ lw     $gp, 0x5C($sp)
/* 1820 */ addiu  $t7, $t6, 0x1
/* 1824 */ sw     $t7, 0xF4($sp)
/* 1828 */ lw     $s0, 0x9C($s1)
/* 182C */ addu   $s3, $s0, $s5
/* 1830 */ lw     $v1, 0x0($s3)
.L1834:
/* 1834 */ andi   $t1, $v1, 0x8
/* 1838 */ beqz   $t1, .L186C
/* 183C */ or     $a0, $s1, $zero
/* 1840 */ lw     $t9, GOT_text($gp)
/* 1844 */ addu   $a1, $s0, $s5
/* 1848 */ lw     $a2, 0xFC($sp)
/* 184C */ addiu  $t9, $t9, %lo(modgfxStepColour)
/* 1850 */ jalr   $t9
/* 1854 */ or     $a3, $zero, $zero
/* 1858 */ lw     $s1, 0x0($s6)
/* 185C */ lw     $gp, 0x5C($sp)
/* 1860 */ lw     $s0, 0x9C($s1)
/* 1864 */ addu   $s3, $s0, $s5
/* 1868 */ lw     $v1, 0x0($s3)
.L186C:
/* 186C */ andi   $t2, $v1, 0x100
/* 1870 */ beqz   $t2, .L18A4
/* 1874 */ or     $a0, $s1, $zero
/* 1878 */ lw     $t9, GOT_text($gp)
/* 187C */ addu   $a1, $s0, $s5
/* 1880 */ lw     $a2, 0xFC($sp)
/* 1884 */ addiu  $t9, $t9, %lo(modgfxStepSpin)
/* 1888 */ jalr   $t9
/* 188C */ or     $a3, $zero, $zero
/* 1890 */ lw     $s1, 0x0($s6)
/* 1894 */ lw     $gp, 0x5C($sp)
/* 1898 */ lw     $s0, 0x9C($s1)
/* 189C */ addu   $s3, $s0, $s5
/* 18A0 */ lw     $v1, 0x0($s3)
.L18A4:
/* 18A4 */ andi   $t9, $v1, 0x80
/* 18A8 */ beqz   $t9, .L18DC
/* 18AC */ or     $a0, $s1, $zero
/* 18B0 */ lw     $t9, GOT_text($gp)
/* 18B4 */ addu   $a1, $s0, $s5
/* 18B8 */ lw     $a2, 0xFC($sp)
/* 18BC */ addiu  $t9, $t9, %lo(modgfxStepRotate)
/* 18C0 */ jalr   $t9
/* 18C4 */ or     $a3, $zero, $zero
/* 18C8 */ lw     $s1, 0x0($s6)
/* 18CC */ lw     $gp, 0x5C($sp)
/* 18D0 */ lw     $s0, 0x9C($s1)
/* 18D4 */ addu   $s3, $s0, $s5
/* 18D8 */ lw     $v1, 0x0($s3)
.L18DC:
/* 18DC */ sll    $t8, $v1, 4
/* 18E0 */ bgezl  $t8, .L1954
/* 18E4 */ andi   $t7, $v1, 0x4000
/* 18E8 */ lw     $t9, GOT_mathRnd($gp)
/* 18EC */ or     $a0, $zero, $zero
/* 18F0 */ ori    $a1, $zero, 0xFFFF
/* 18F4 */ jalr   $t9
/* 18F8 */ nop
/* 18FC */ mtc1   $v0, $f18
/* 1900 */ lw     $t5, 0x0($s6)
/* 1904 */ lw     $gp, 0x5C($sp)
/* 1908 */ cvt.s.w $f10, $f18
/* 190C */ lw     $t3, 0x9C($t5)
/* 1910 */ lw     $t9, GOT_text($gp)
/* 1914 */ or     $a3, $zero, $zero
/* 1918 */ addu   $t4, $t3, $s5
/* 191C */ addiu  $t9, $t9, %lo(modgfxStepRotate)
/* 1920 */ swc1   $f10, 0xC($t4)
/* 1924 */ lw     $s1, 0x0($s6)
/* 1928 */ lw     $a2, 0xFC($sp)
/* 192C */ lw     $t6, 0x9C($s1)
/* 1930 */ or     $a0, $s1, $zero
/* 1934 */ jalr   $t9
/* 1938 */ addu   $a1, $t6, $s5
/* 193C */ lw     $s1, 0x0($s6)
/* 1940 */ lw     $gp, 0x5C($sp)
/* 1944 */ lw     $s0, 0x9C($s1)
/* 1948 */ addu   $s3, $s0, $s5
/* 194C */ lw     $v1, 0x0($s3)
/* 1950 */ andi   $t7, $v1, 0x4000
.L1954:
/* 1954 */ beqz   $t7, .L1988
/* 1958 */ or     $a0, $s1, $zero
/* 195C */ lw     $t9, GOT_text($gp)
/* 1960 */ addu   $a1, $s0, $s5
/* 1964 */ lw     $a2, 0xFC($sp)
/* 1968 */ addiu  $t9, $t9, %lo(modgfxStepScroll)
/* 196C */ jalr   $t9
/* 1970 */ or     $a3, $zero, $zero
/* 1974 */ lw     $s1, 0x0($s6)
/* 1978 */ lw     $gp, 0x5C($sp)
/* 197C */ lw     $s0, 0x9C($s1)
/* 1980 */ addu   $s3, $s0, $s5
/* 1984 */ lw     $v1, 0x0($s3)
.L1988:
/* 1988 */ sll    $t1, $v1, 15
/* 198C */ bgez   $t1, .L19E4
/* 1990 */ lw     $t2, 0xFC($sp)
/* 1994 */ beql   $t2, $zero, .L19E8
/* 1998 */ sll    $t5, $v1, 14
/* 199C */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 19A0 */ lw     $a0, 0x4($s1)
/* 19A4 */ lhu    $a1, 0x14($s3)
/* 19A8 */ lw     $t9, 0x0($t9)
/* 19AC */ sw     $zero, 0x18($sp)
/* 19B0 */ sw     $zero, 0x14($sp)
/* 19B4 */ sw     $zero, 0x10($sp)
/* 19B8 */ lw     $t8, 0x0($t9)
/* 19BC */ addiu  $a2, $zero, 0x7F
/* 19C0 */ or     $a3, $zero, $zero
/* 19C4 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 19C8 */ jalr   $t9
/* 19CC */ nop
/* 19D0 */ lw     $s1, 0x0($s6)
/* 19D4 */ lw     $gp, 0x5C($sp)
/* 19D8 */ lw     $s0, 0x9C($s1)
/* 19DC */ addu   $s3, $s0, $s5
/* 19E0 */ lw     $v1, 0x0($s3)
.L19E4:
/* 19E4 */ sll    $t5, $v1, 14
.L19E8:
/* 19E8 */ bgez   $t5, .L1ABC
/* 19EC */ lw     $t3, 0xFC($sp)
/* 19F0 */ beql   $t3, $zero, .L1AC0
/* 19F4 */ lui    $at, 0x4228
/* 19F8 */ lwc1   $f6, 0x4($s3)
/* 19FC */ trunc.w.s $f4, $f6
/* 1A00 */ mfc1   $t6, $f4
/* 1A04 */ nop
/* 1A08 */ sll    $t7, $t6, 2
/* 1A0C */ addu   $v0, $s1, $t7
/* 1A10 */ lw     $a0, 0x114($v0)
/* 1A14 */ bnez   $a0, .L1A68
/* 1A18 */ nop
/* 1A1C */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 1A20 */ lw     $a0, 0x4($s1)
/* 1A24 */ lhu    $a1, 0x14($s3)
/* 1A28 */ lw     $t1, 0x0($t1)
/* 1A2C */ sw     $zero, 0x18($sp)
/* 1A30 */ sw     $zero, 0x14($sp)
/* 1A34 */ sw     $zero, 0x10($sp)
/* 1A38 */ lw     $t2, 0x0($t1)
/* 1A3C */ addiu  $a2, $zero, 0x7F
/* 1A40 */ addiu  $a3, $v0, 0x114
/* 1A44 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 1A48 */ jalr   $t9
/* 1A4C */ nop
/* 1A50 */ lw     $s1, 0x0($s6)
/* 1A54 */ lw     $gp, 0x5C($sp)
/* 1A58 */ lw     $s0, 0x9C($s1)
/* 1A5C */ addu   $s3, $s0, $s5
/* 1A60 */ b      .L1ABC
/* 1A64 */ lw     $v1, 0x0($s3)
.L1A68:
/* 1A68 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 1A6C */ lw     $t8, 0x0($t8)
/* 1A70 */ lw     $t5, 0x0($t8)
/* 1A74 */ lw     $t9, 0x1C($t5)  # gDLL_amsfx[6]
/* 1A78 */ jalr   $t9
/* 1A7C */ nop
/* 1A80 */ lw     $s1, 0x0($s6)
/* 1A84 */ lw     $gp, 0x5C($sp)
/* 1A88 */ lw     $t3, 0x9C($s1)
/* 1A8C */ addu   $t4, $t3, $s5
/* 1A90 */ lwc1   $f8, 0x4($t4)
/* 1A94 */ trunc.w.s $f16, $f8
/* 1A98 */ mfc1   $t7, $f16
/* 1A9C */ nop
/* 1AA0 */ sll    $t1, $t7, 2
/* 1AA4 */ addu   $t2, $s1, $t1
/* 1AA8 */ sw     $zero, 0x114($t2)
/* 1AAC */ lw     $s1, 0x0($s6)
/* 1AB0 */ lw     $s0, 0x9C($s1)
/* 1AB4 */ addu   $s3, $s0, $s5
/* 1AB8 */ lw     $v1, 0x0($s3)
.L1ABC:
/* 1ABC */ lui    $at, 0x4228
.L1AC0:
/* 1AC0 */ ori    $at, $at, 0x8000
/* 1AC4 */ and    $t8, $v1, $at
/* 1AC8 */ beqz   $t8, .L1AFC
/* 1ACC */ or     $a0, $s1, $zero
/* 1AD0 */ lw     $t9, GOT_text($gp)
/* 1AD4 */ addu   $a1, $s0, $s5
/* 1AD8 */ lh     $a2, 0x14($s3)
/* 1ADC */ addiu  $t9, $t9, %lo(modgfxStepNewLight)
/* 1AE0 */ jalr   $t9
/* 1AE4 */ lw     $a3, 0xFC($sp)
/* 1AE8 */ lw     $s1, 0x0($s6)
/* 1AEC */ lw     $gp, 0x5C($sp)
/* 1AF0 */ lw     $s0, 0x9C($s1)
/* 1AF4 */ addu   $s3, $s0, $s5
/* 1AF8 */ lw     $v1, 0x0($s3)
.L1AFC:
/* 1AFC */ sll    $t5, $v1, 11
/* 1B00 */ bgez   $t5, .L1B34
/* 1B04 */ or     $a0, $s1, $zero
/* 1B08 */ lw     $t9, GOT_text($gp)
/* 1B0C */ addu   $a1, $s0, $s5
/* 1B10 */ lw     $a2, 0xFC($sp)
/* 1B14 */ addiu  $t9, $t9, %lo(modgfxStepObjectOpacity)
/* 1B18 */ jalr   $t9
/* 1B1C */ or     $a3, $zero, $zero
/* 1B20 */ lw     $s1, 0x0($s6)
/* 1B24 */ lw     $gp, 0x5C($sp)
/* 1B28 */ lw     $s0, 0x9C($s1)
/* 1B2C */ addu   $s3, $s0, $s5
/* 1B30 */ lw     $v1, 0x0($s3)
.L1B34:
/* 1B34 */ sll    $t9, $v1, 9
/* 1B38 */ bgez   $t9, .L1B6C
/* 1B3C */ or     $a0, $s1, $zero
/* 1B40 */ lw     $t9, GOT_text($gp)
/* 1B44 */ addu   $a1, $s0, $s5
/* 1B48 */ lw     $a2, 0xFC($sp)
/* 1B4C */ addiu  $t9, $t9, %lo(modgfxStepMove)
/* 1B50 */ jalr   $t9
/* 1B54 */ or     $a3, $zero, $zero
/* 1B58 */ lw     $s1, 0x0($s6)
/* 1B5C */ lw     $gp, 0x5C($sp)
/* 1B60 */ lw     $s0, 0x9C($s1)
/* 1B64 */ addu   $s3, $s0, $s5
/* 1B68 */ lw     $v1, 0x0($s3)
.L1B6C:
/* 1B6C */ sll    $t3, $v1, 0
/* 1B70 */ bgez   $t3, .L1BA4
/* 1B74 */ or     $a0, $s1, $zero
/* 1B78 */ lw     $t9, GOT_text($gp)
/* 1B7C */ addu   $a1, $s0, $s5
/* 1B80 */ lw     $a2, 0xFC($sp)
/* 1B84 */ addiu  $t9, $t9, %lo(modgfxStepAccelerate)
/* 1B88 */ jalr   $t9
/* 1B8C */ or     $a3, $zero, $zero
/* 1B90 */ lw     $s1, 0x0($s6)
/* 1B94 */ lw     $gp, 0x5C($sp)
/* 1B98 */ lw     $t4, 0x9C($s1)
/* 1B9C */ addu   $s3, $t4, $s5
/* 1BA0 */ lw     $v1, 0x0($s3)
.L1BA4:
/* 1BA4 */ sll    $t6, $v1, 8
/* 1BA8 */ bgez   $t6, .L1F00
/* 1BAC */ sll    $t7, $v1, 7
/* 1BB0 */ bgezl  $t7, .L1CF8
/* 1BB4 */ lwc1   $f0, 0x8($s3)
/* 1BB8 */ lwc1   $f18, 0x8($s3)
/* 1BBC */ c.eq.s $f20, $f18
/* 1BC0 */ nop
/* 1BC4 */ bc1fl  .L1CF8
/* 1BC8 */ lwc1   $f0, 0x8($s3)
/* 1BCC */ lwc1   $f10, 0x4($s3)
/* 1BD0 */ or     $s0, $zero, $zero
/* 1BD4 */ lw     $t8, 0x108($sp)
/* 1BD8 */ trunc.w.s $f6, $f10
/* 1BDC */ mfc1   $t2, $f6
/* 1BE0 */ nop
/* 1BE4 */ blezl  $t2, .L1F04
/* 1BE8 */ lw     $t2, 0x9C($s1)
/* 1BEC */ lw     $t9, GOT_bss($gp)
/* 1BF0 */ sll    $t5, $t8, 2
/* 1BF4 */ addiu  $t9, $t9, %lo(bss_0)
/* 1BF8 */ addu   $s3, $t5, $t9
/* 1BFC */ lw     $t3, 0x0($s6)
.L1C00:
/* 1C00 */ lw     $t9, GOT_mathRnd($gp)
/* 1C04 */ or     $a0, $zero, $zero
/* 1C08 */ lw     $t4, 0x9C($t3)
/* 1C0C */ addu   $t6, $t4, $s5
/* 1C10 */ lwc1   $f4, 0xC($t6)
/* 1C14 */ trunc.w.s $f8, $f4
/* 1C18 */ mfc1   $a1, $f8
/* 1C1C */ jalr   $t9
/* 1C20 */ nop
/* 1C24 */ bnez   $v0, .L1CC0
/* 1C28 */ lw     $gp, 0x5C($sp)
/* 1C2C */ lw     $s1, 0x0($s6)
/* 1C30 */ addiu  $t9, $zero, -0x1
/* 1C34 */ lw     $t1, 0xA4($s1)
/* 1C38 */ andi   $t2, $t1, 0x1
/* 1C3C */ beqz   $t2, .L1C84
/* 1C40 */ addiu  $t1, $zero, -0x1
/* 1C44 */ lw     $t8, 0x9C($s1)
/* 1C48 */ lw     $t3, 0x0($s7)
/* 1C4C */ lw     $a0, 0x4($s1)
/* 1C50 */ addu   $t5, $t8, $s5
/* 1C54 */ lh     $a1, 0x14($t5)
/* 1C58 */ sw     $zero, 0x14($sp)
/* 1C5C */ sw     $t9, 0x10($sp)
/* 1C60 */ lw     $t4, 0x0($t3)
/* 1C64 */ lui    $a3, 0x1
/* 1C68 */ ori    $a3, $a3, 0x1
/* 1C6C */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 1C70 */ or     $a2, $zero, $zero
/* 1C74 */ jalr   $t9
/* 1C78 */ nop
/* 1C7C */ b      .L1CC0
/* 1C80 */ lw     $gp, 0x5C($sp)
.L1C84:
/* 1C84 */ lw     $t6, 0x9C($s1)
/* 1C88 */ lw     $t2, 0x0($s7)
/* 1C8C */ lw     $a0, 0x4($s1)
/* 1C90 */ addu   $t7, $t6, $s5
/* 1C94 */ lh     $a1, 0x14($t7)
/* 1C98 */ sw     $zero, 0x14($sp)
/* 1C9C */ sw     $t1, 0x10($sp)
/* 1CA0 */ lw     $t8, 0x0($t2)
/* 1CA4 */ lui    $a3, 0x1
/* 1CA8 */ ori    $a3, $a3, 0x1
/* 1CAC */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 1CB0 */ or     $a2, $zero, $zero
/* 1CB4 */ jalr   $t9
/* 1CB8 */ nop
/* 1CBC */ lw     $gp, 0x5C($sp)
.L1CC0:
/* 1CC0 */ lw     $t5, 0x0($s3)
/* 1CC4 */ addiu  $s0, $s0, 0x1
/* 1CC8 */ lw     $t3, 0x9C($t5)
/* 1CCC */ addu   $t4, $t3, $s5
/* 1CD0 */ lwc1   $f16, 0x4($t4)
/* 1CD4 */ trunc.w.s $f18, $f16
/* 1CD8 */ mfc1   $t7, $f18
/* 1CDC */ nop
/* 1CE0 */ slt    $at, $s0, $t7
/* 1CE4 */ bnel   $at, $zero, .L1C00
/* 1CE8 */ lw     $t3, 0x0($s6)
/* 1CEC */ b      .L1F00
/* 1CF0 */ lw     $s1, 0x0($s6)
/* 1CF4 */ lwc1   $f0, 0x8($s3)
.L1CF8:
/* 1CF8 */ c.eq.s $f20, $f0
/* 1CFC */ nop
/* 1D00 */ bc1fl  .L1DF4
/* 1D04 */ c.eq.s $f22, $f0
/* 1D08 */ lwc1   $f10, 0x4($s3)
/* 1D0C */ or     $s0, $zero, $zero
/* 1D10 */ lw     $t8, 0x108($sp)
/* 1D14 */ trunc.w.s $f6, $f10
/* 1D18 */ mfc1   $t2, $f6
/* 1D1C */ nop
/* 1D20 */ blezl  $t2, .L1F04
/* 1D24 */ lw     $t2, 0x9C($s1)
/* 1D28 */ lw     $t5, GOT_bss($gp)
/* 1D2C */ sll    $t9, $t8, 2
/* 1D30 */ addiu  $t5, $t5, %lo(bss_0)
/* 1D34 */ addu   $s3, $t9, $t5
/* 1D38 */ lw     $s1, 0x0($s6)
.L1D3C:
/* 1D3C */ addiu  $t1, $zero, -0x1
/* 1D40 */ addiu  $t5, $zero, -0x1
/* 1D44 */ lw     $t3, 0x9C($s1)
/* 1D48 */ lw     $t6, 0xA4($s1)
/* 1D4C */ lw     $a0, 0x4($s1)
/* 1D50 */ addu   $t4, $t3, $s5
/* 1D54 */ andi   $t7, $t6, 0x1
/* 1D58 */ beqz   $t7, .L1D90
/* 1D5C */ lh     $a1, 0x14($t4)
/* 1D60 */ lw     $t2, 0x0($s7)
/* 1D64 */ sw     $t1, 0x10($sp)
/* 1D68 */ sw     $zero, 0x14($sp)
/* 1D6C */ lw     $t8, 0x0($t2)
/* 1D70 */ lui    $a3, 0x1
/* 1D74 */ ori    $a3, $a3, 0x2
/* 1D78 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 1D7C */ addiu  $a2, $s1, 0xC
/* 1D80 */ jalr   $t9
/* 1D84 */ nop
/* 1D88 */ b      .L1DBC
/* 1D8C */ lw     $gp, 0x5C($sp)
.L1D90:
/* 1D90 */ lw     $t3, 0x0($s7)
/* 1D94 */ sw     $t5, 0x10($sp)
/* 1D98 */ sw     $zero, 0x14($sp)
/* 1D9C */ lw     $t4, 0x0($t3)
/* 1DA0 */ lui    $a3, 0x1
/* 1DA4 */ ori    $a3, $a3, 0x2
/* 1DA8 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 1DAC */ or     $a2, $zero, $zero
/* 1DB0 */ jalr   $t9
/* 1DB4 */ nop
/* 1DB8 */ lw     $gp, 0x5C($sp)
.L1DBC:
/* 1DBC */ lw     $t6, 0x0($s3)
/* 1DC0 */ addiu  $s0, $s0, 0x1
/* 1DC4 */ lw     $t7, 0x9C($t6)
/* 1DC8 */ addu   $t1, $t7, $s5
/* 1DCC */ lwc1   $f4, 0x4($t1)
/* 1DD0 */ trunc.w.s $f8, $f4
/* 1DD4 */ mfc1   $t8, $f8
/* 1DD8 */ nop
/* 1DDC */ slt    $at, $s0, $t8
/* 1DE0 */ bnel   $at, $zero, .L1D3C
/* 1DE4 */ lw     $s1, 0x0($s6)
/* 1DE8 */ b      .L1F00
/* 1DEC */ lw     $s1, 0x0($s6)
/* 1DF0 */ c.eq.s $f22, $f0
.L1DF4:
/* 1DF4 */ nop
/* 1DF8 */ bc1fl  .L1F04
/* 1DFC */ lw     $t2, 0x9C($s1)
/* 1E00 */ lw     $t5, 0xA4($s1)
/* 1E04 */ andi   $t3, $t5, 0x1
/* 1E08 */ bnel   $t3, $zero, .L1EA0
/* 1E0C */ lwc1   $f6, 0x60($s1)
/* 1E10 */ lw     $t4, 0x4($s1)
/* 1E14 */ lwc1   $f16, 0x60($s1)
/* 1E18 */ lwc1   $f18, 0x18($t4)
/* 1E1C */ add.s  $f10, $f16, $f18
/* 1E20 */ swc1   $f10, 0xD8($sp)
/* 1E24 */ lw     $t9, 0x4($s1)
/* 1E28 */ lwc1   $f6, 0x64($s1)
/* 1E2C */ lwc1   $f4, 0x1C($t9)
/* 1E30 */ add.s  $f8, $f6, $f4
/* 1E34 */ swc1   $f8, 0xDC($sp)
/* 1E38 */ lw     $t6, 0x4($s1)
/* 1E3C */ lwc1   $f16, 0x68($s1)
/* 1E40 */ lwc1   $f18, 0x20($t6)
/* 1E44 */ add.s  $f10, $f16, $f18
/* 1E48 */ swc1   $f10, 0xE0($sp)
/* 1E4C */ lw     $a0, 0x4($s1)
/* 1E50 */ beql   $a0, $zero, .L1F04
/* 1E54 */ lw     $t2, 0x9C($s1)
/* 1E58 */ lw     $t7, 0x9C($s1)
/* 1E5C */ lw     $t8, 0x0($s7)
/* 1E60 */ addiu  $t2, $zero, -0x1
/* 1E64 */ addu   $t1, $t7, $s5
/* 1E68 */ lh     $a1, 0x14($t1)
/* 1E6C */ sw     $zero, 0x14($sp)
/* 1E70 */ sw     $t2, 0x10($sp)
/* 1E74 */ lw     $t5, 0x0($t8)
/* 1E78 */ lui    $a3, 0x1
/* 1E7C */ ori    $a3, $a3, 0x1
/* 1E80 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 1E84 */ addiu  $a2, $sp, 0xCC
/* 1E88 */ jalr   $t9
/* 1E8C */ nop
/* 1E90 */ lw     $gp, 0x5C($sp)
/* 1E94 */ b      .L1F00
/* 1E98 */ lw     $s1, 0x0($s6)
/* 1E9C */ lwc1   $f6, 0x60($s1)
.L1EA0:
/* 1EA0 */ swc1   $f6, 0xD8($sp)
/* 1EA4 */ lwc1   $f4, 0x64($s1)
/* 1EA8 */ swc1   $f4, 0xDC($sp)
/* 1EAC */ lwc1   $f8, 0x68($s1)
/* 1EB0 */ swc1   $f8, 0xE0($sp)
/* 1EB4 */ lw     $a0, 0x4($s1)
/* 1EB8 */ beql   $a0, $zero, .L1F04
/* 1EBC */ lw     $t2, 0x9C($s1)
/* 1EC0 */ lw     $t3, 0x9C($s1)
/* 1EC4 */ lw     $t7, 0x0($s7)
/* 1EC8 */ addiu  $t6, $zero, -0x1
/* 1ECC */ addu   $t4, $t3, $s5
/* 1ED0 */ lh     $a1, 0x14($t4)
/* 1ED4 */ sw     $zero, 0x14($sp)
/* 1ED8 */ sw     $t6, 0x10($sp)
/* 1EDC */ lw     $t1, 0x0($t7)
/* 1EE0 */ lui    $a3, 0x1
/* 1EE4 */ ori    $a3, $a3, 0x1
/* 1EE8 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 1EEC */ addiu  $a2, $sp, 0xCC
/* 1EF0 */ jalr   $t9
/* 1EF4 */ nop
/* 1EF8 */ lw     $gp, 0x5C($sp)
/* 1EFC */ lw     $s1, 0x0($s6)
.L1F00:
/* 1F00 */ lw     $t2, 0x9C($s1)
.L1F04:
/* 1F04 */ addiu  $a1, $zero, 0x1
/* 1F08 */ addu   $s3, $t2, $s5
/* 1F0C */ lw     $t8, 0x0($s3)
/* 1F10 */ sll    $t5, $t8, 5
/* 1F14 */ bgezl  $t5, .L2138
/* 1F18 */ lw     $t7, 0x108($sp)
/* 1F1C */ lh     $a0, 0x14($s3)
/* 1F20 */ lw     $t9, GOT_dllLoad($gp)
/* 1F24 */ or     $s0, $zero, $zero
/* 1F28 */ addiu  $a0, $a0, 0x1000
/* 1F2C */ andi   $t3, $a0, 0xFFFF
/* 1F30 */ jalr   $t9
/* 1F34 */ or     $a0, $t3, $zero
/* 1F38 */ lw     $t4, 0x0($s6)
/* 1F3C */ lw     $gp, 0x5C($sp)
/* 1F40 */ or     $s2, $v0, $zero
/* 1F44 */ lw     $t6, 0x9C($t4)
/* 1F48 */ addu   $s3, $t6, $s5
/* 1F4C */ lw     $t7, 0x0($s3)
/* 1F50 */ sll    $t1, $t7, 7
/* 1F54 */ bgezl  $t1, .L2054
/* 1F58 */ lwc1   $f4, 0x4($s3)
/* 1F5C */ lwc1   $f16, 0x4($s3)
/* 1F60 */ lw     $t8, 0x108($sp)
/* 1F64 */ trunc.w.s $f18, $f16
/* 1F68 */ mfc1   $t2, $f18
/* 1F6C */ nop
/* 1F70 */ blez   $t2, .L2120
/* 1F74 */ nop
/* 1F78 */ lw     $t3, GOT_bss($gp)
/* 1F7C */ sll    $t5, $t8, 2
/* 1F80 */ addiu  $t3, $t3, %lo(bss_0)
/* 1F84 */ addu   $s3, $t5, $t3
.L1F88:
/* 1F88 */ lw     $t9, GOT_mathRnd($gp)
/* 1F8C */ or     $a0, $zero, $zero
/* 1F90 */ addiu  $a1, $zero, 0x5
/* 1F94 */ jalr   $t9
/* 1F98 */ nop
/* 1F9C */ bnez   $v0, .L201C
/* 1FA0 */ lw     $gp, 0x5C($sp)
/* 1FA4 */ lw     $s1, 0x0($s6)
/* 1FA8 */ addiu  $t7, $zero, -0x1
/* 1FAC */ addiu  $t2, $zero, -0x1
/* 1FB0 */ lw     $t4, 0xA4($s1)
/* 1FB4 */ andi   $t6, $t4, 0x1
/* 1FB8 */ beql   $t6, $zero, .L1FF4
/* 1FBC */ lw     $a0, 0x4($s1)
/* 1FC0 */ sw     $t7, 0x10($sp)
/* 1FC4 */ sw     $zero, 0x14($sp)
/* 1FC8 */ lw     $t1, 0x0($s2)
/* 1FCC */ or     $a0, $zero, $zero
/* 1FD0 */ or     $a1, $zero, $zero
/* 1FD4 */ lw     $t9, 0x4($t1)
/* 1FD8 */ addiu  $a2, $s1, 0xC
/* 1FDC */ addiu  $a3, $zero, 0x1
/* 1FE0 */ jalr   $t9
/* 1FE4 */ nop
/* 1FE8 */ b      .L201C
/* 1FEC */ lw     $gp, 0x5C($sp)
/* 1FF0 */ lw     $a0, 0x4($s1)
.L1FF4:
/* 1FF4 */ sw     $zero, 0x14($sp)
/* 1FF8 */ sw     $t2, 0x10($sp)
/* 1FFC */ lw     $t8, 0x0($s2)
/* 2000 */ or     $a1, $zero, $zero
/* 2004 */ or     $a2, $zero, $zero
/* 2008 */ lw     $t9, 0x4($t8)
/* 200C */ addiu  $a3, $zero, 0x1
/* 2010 */ jalr   $t9
/* 2014 */ nop
/* 2018 */ lw     $gp, 0x5C($sp)
.L201C:
/* 201C */ lw     $t5, 0x0($s3)
/* 2020 */ addiu  $s0, $s0, 0x1
/* 2024 */ lw     $t3, 0x9C($t5)
/* 2028 */ addu   $t4, $t3, $s5
/* 202C */ lwc1   $f10, 0x4($t4)
/* 2030 */ trunc.w.s $f6, $f10
/* 2034 */ mfc1   $t7, $f6
/* 2038 */ nop
/* 203C */ slt    $at, $s0, $t7
/* 2040 */ bnez   $at, .L1F88
/* 2044 */ nop
/* 2048 */ b      .L2120
/* 204C */ nop
/* 2050 */ lwc1   $f4, 0x4($s3)
.L2054:
/* 2054 */ lw     $t8, 0x108($sp)
/* 2058 */ trunc.w.s $f8, $f4
/* 205C */ mfc1   $t2, $f8
/* 2060 */ nop
/* 2064 */ blez   $t2, .L2120
/* 2068 */ nop
/* 206C */ lw     $t5, GOT_bss($gp)
/* 2070 */ sll    $t9, $t8, 2
/* 2074 */ addiu  $t5, $t5, %lo(bss_0)
/* 2078 */ addu   $s3, $t9, $t5
/* 207C */ lw     $s1, 0x0($s6)
.L2080:
/* 2080 */ addiu  $t6, $zero, -0x1
/* 2084 */ addiu  $t1, $zero, -0x1
/* 2088 */ lw     $t3, 0xA4($s1)
/* 208C */ andi   $t4, $t3, 0x1
/* 2090 */ beql   $t4, $zero, .L20CC
/* 2094 */ lw     $a0, 0x4($s1)
/* 2098 */ sw     $t6, 0x10($sp)
/* 209C */ sw     $zero, 0x14($sp)
/* 20A0 */ lw     $t7, 0x0($s2)
/* 20A4 */ or     $a0, $zero, $zero
/* 20A8 */ or     $a1, $zero, $zero
/* 20AC */ lw     $t9, 0x4($t7)
/* 20B0 */ addiu  $a2, $s1, 0xC
/* 20B4 */ addiu  $a3, $zero, 0x1
/* 20B8 */ jalr   $t9
/* 20BC */ nop
/* 20C0 */ b      .L20F4
/* 20C4 */ lw     $gp, 0x5C($sp)
/* 20C8 */ lw     $a0, 0x4($s1)
.L20CC:
/* 20CC */ sw     $zero, 0x14($sp)
/* 20D0 */ sw     $t1, 0x10($sp)
/* 20D4 */ lw     $t2, 0x0($s2)
/* 20D8 */ or     $a1, $zero, $zero
/* 20DC */ or     $a2, $zero, $zero
/* 20E0 */ lw     $t9, 0x4($t2)
/* 20E4 */ addiu  $a3, $zero, 0x1
/* 20E8 */ jalr   $t9
/* 20EC */ nop
/* 20F0 */ lw     $gp, 0x5C($sp)
.L20F4:
/* 20F4 */ lw     $t8, 0x0($s3)
/* 20F8 */ addiu  $s0, $s0, 0x1
/* 20FC */ lw     $t5, 0x9C($t8)
/* 2100 */ addu   $t3, $t5, $s5
/* 2104 */ lwc1   $f16, 0x4($t3)
/* 2108 */ trunc.w.s $f18, $f16
/* 210C */ mfc1   $t6, $f18
/* 2110 */ nop
/* 2114 */ slt    $at, $s0, $t6
/* 2118 */ bnel   $at, $zero, .L2080
/* 211C */ lw     $s1, 0x0($s6)
.L2120:
/* 2120 */ lw     $t9, GOT_dllFree($gp)
/* 2124 */ or     $a0, $s2, $zero
/* 2128 */ jalr   $t9
/* 212C */ nop
/* 2130 */ lw     $gp, 0x5C($sp)
/* 2134 */ lw     $t7, 0x108($sp)
.L2138:
/* 2138 */ lw     $t2, GOT_bss($gp)
/* 213C */ lw     $v0, 0x104($sp)
/* 2140 */ sll    $t1, $t7, 2
/* 2144 */ addiu  $t2, $t2, %lo(bss_0)
/* 2148 */ addiu  $v0, $v0, 0x1
/* 214C */ sw     $v0, 0x104($sp)
/* 2150 */ addu   $t9, $t1, $t2
/* 2154 */ lw     $t8, 0x0($t9)
/* 2158 */ addiu  $s5, $s5, 0x18
/* 215C */ lb     $t5, 0x139($t8)
/* 2160 */ slt    $at, $v0, $t5
/* 2164 */ bnel   $at, $zero, .LEDC
/* 2168 */ lw     $s1, 0x0($s6)
.L216C:
/* 216C */ lw     $t3, 0xF0($sp)
.L2170:
/* 2170 */ bnel   $t3, $zero, .L2194
/* 2174 */ lw     $t1, 0xEC($sp)
/* 2178 */ lw     $s1, 0x0($s6)
/* 217C */ lw     $t6, GOT_D_8008C950($gp)
/* 2180 */ lh     $t4, 0xFE($s1)
/* 2184 */ lbu    $t6, 0x0($t6)
/* 2188 */ subu   $t7, $t4, $t6
/* 218C */ sh     $t7, 0xFE($s1)
/* 2190 */ lw     $t1, 0xEC($sp)
.L2194:
/* 2194 */ bnel   $t1, $zero, .LD4C
/* 2198 */ lw     $s1, 0x0($s6)
.L219C:
/* 219C */ addiu  $s4, $s4, 0x1
/* 21A0 */ addiu  $at, $zero, 0x1F0
/* 21A4 */ bne    $s4, $at, .LD48
/* 21A8 */ addiu  $s6, $s6, 0x4
/* 21AC */ lw     $at, GOT_D_8008C504($gp)
/* 21B0 */ sb     $zero, 0x0($at)
.L21B4:
/* 21B4 */ lw     $ra, 0x64($sp)
/* 21B8 */ ldc1   $f20, 0x20($sp)
/* 21BC */ ldc1   $f22, 0x28($sp)
/* 21C0 */ ldc1   $f24, 0x30($sp)
/* 21C4 */ lw     $s0, 0x3C($sp)
/* 21C8 */ lw     $s1, 0x40($sp)
/* 21CC */ lw     $s2, 0x44($sp)
/* 21D0 */ lw     $s3, 0x48($sp)
/* 21D4 */ lw     $s4, 0x4C($sp)
/* 21D8 */ lw     $s5, 0x50($sp)
/* 21DC */ lw     $s6, 0x54($sp)
/* 21E0 */ lw     $s7, 0x58($sp)
/* 21E4 */ lw     $fp, 0x60($sp)
/* 21E8 */ jr     $ra
/* 21EC */ addiu  $sp, $sp, 0x110

# Ends all effects.
# export 3
glabel modgfxFreeAll
/* 21F0 */ lui    $gp, 0x0
/* 21F4 */ ori    $gp, $gp, 0x0
/* 21F8 */ nop
/* 21FC */ addiu  $sp, $sp, -0x20
/* 2200 */ sw     $ra, 0x1C($sp)
/* 2204 */ sw     $gp, 0x18($sp)
/* 2208 */ lw     $t9, GOT_text($gp)
/* 220C */ or     $a0, $zero, $zero
/* 2210 */ addiu  $a1, $zero, 0x1
/* 2214 */ addiu  $t9, $t9, %lo(modgfxFree)
/* 2218 */ jalr   $t9
/* 221C */ nop
/* 2220 */ lw     $gp, 0x18($sp)
/* 2224 */ lw     $ra, 0x1C($sp)
/* 2228 */ addiu  $sp, $sp, 0x20
/* 222C */ jr     $ra
/* 2230 */ nop

# Ends all effects of an object.
# export 4
glabel modgfxFreeObject
/* 2234 */ lui    $gp, 0x0
/* 2238 */ ori    $gp, $gp, 0x0
/* 223C */ nop
/* 2240 */ addiu  $sp, $sp, -0x78
/* 2244 */ sw     $s2, 0x28($sp)
/* 2248 */ or     $s2, $a0, $zero
/* 224C */ sw     $ra, 0x44($sp)
/* 2250 */ sw     $gp, 0x40($sp)
/* 2254 */ sw     $s7, 0x3C($sp)
/* 2258 */ sw     $s6, 0x38($sp)
/* 225C */ sw     $s5, 0x34($sp)
/* 2260 */ sw     $s4, 0x30($sp)
/* 2264 */ sw     $s3, 0x2C($sp)
/* 2268 */ sw     $s1, 0x24($sp)
/* 226C */ sw     $s0, 0x20($sp)
/* 2270 */ lw     $s1, GOT_bss($gp)
/* 2274 */ lw     $s7, GOT_bss($gp)
/* 2278 */ addiu  $s6, $zero, -0x1
/* 227C */ lw     $s5, GOT_gDLL_newlfx($gp)
/* 2280 */ addiu  $s4, $sp, 0x5C
/* 2284 */ addiu  $s3, $zero, 0x2
/* 2288 */ addiu  $s1, $s1, %lo(bss_0)
/* 228C */ addiu  $s7, $s7, %lo(bss_7C0)
/* 2290 */ lw     $s0, 0x0($s1)
.L2294:
/* 2294 */ beql   $s0, $zero, .L2440
/* 2298 */ addiu  $s1, $s1, 0x4
/* 229C */ lw     $t6, 0x4($s0)
/* 22A0 */ bnel   $s2, $t6, .L2440
/* 22A4 */ addiu  $s1, $s1, 0x4
/* 22A8 */ lw     $v0, 0xA0($s0)
/* 22AC */ beql   $v0, $zero, .L2338
/* 22B0 */ lh     $v0, 0x10E($s0)
/* 22B4 */ sb     $s3, 0x12($v0)
/* 22B8 */ lw     $t7, 0x0($s1)
/* 22BC */ or     $a3, $zero, $zero
/* 22C0 */ lw     $t8, 0xA0($t7)
/* 22C4 */ sh     $zero, 0xE($t8)
/* 22C8 */ lw     $t9, 0x0($s1)
/* 22CC */ lw     $t0, 0xA0($t9)
/* 22D0 */ sb     $zero, 0x1B($t0)
/* 22D4 */ lw     $s0, 0x0($s1)
/* 22D8 */ lw     $t1, 0x4($s0)
/* 22DC */ lw     $t3, 0xA0($s0)
/* 22E0 */ lbu    $t2, 0xD6($t1)
/* 22E4 */ sh     $t2, 0x10($t3)
/* 22E8 */ lw     $s0, 0x0($s1)
/* 22EC */ lw     $t4, 0x0($s5)
/* 22F0 */ lw     $a0, 0x4($s0)
/* 22F4 */ lw     $a2, 0xA0($s0)
/* 22F8 */ sw     $s4, 0x14($sp)
/* 22FC */ sw     $zero, 0x10($sp)
/* 2300 */ lw     $t5, 0x0($t4)
/* 2304 */ or     $a1, $a0, $zero
/* 2308 */ lw     $t9, 0x4($t5)  # gDLL_newlfx[0]
/* 230C */ jalr   $t9
/* 2310 */ nop
/* 2314 */ lw     $gp, 0x40($sp)
/* 2318 */ lw     $t6, 0x0($s1)
/* 231C */ lw     $t9, GOT_mmFree($gp)
/* 2320 */ lw     $a0, 0xA0($t6)
/* 2324 */ jalr   $t9
/* 2328 */ nop
/* 232C */ lw     $gp, 0x40($sp)
/* 2330 */ lw     $s0, 0x0($s1)
/* 2334 */ lh     $v0, 0x10E($s0)
.L2338:
/* 2338 */ or     $a1, $zero, $zero
/* 233C */ or     $a3, $zero, $zero
/* 2340 */ beq    $s6, $v0, .L2364
/* 2344 */ andi   $a2, $v0, 0xFFFF
/* 2348 */ lw     $t9, GOT_envLightFxStart($gp)
/* 234C */ lw     $a0, 0x4($s0)
/* 2350 */ sw     $zero, 0x14($sp)
/* 2354 */ jalr   $t9
/* 2358 */ sw     $zero, 0x10($sp)
/* 235C */ lw     $gp, 0x40($sp)
/* 2360 */ lw     $s0, 0x0($s1)
.L2364:
/* 2364 */ lw     $a0, 0x0($s0)
/* 2368 */ beqz   $a0, .L2384
/* 236C */ nop
/* 2370 */ lw     $t9, GOT_objFreeObject($gp)
/* 2374 */ jalr   $t9
/* 2378 */ nop
/* 237C */ lw     $gp, 0x40($sp)
/* 2380 */ lw     $s0, 0x0($s1)
.L2384:
/* 2384 */ lw     $t9, GOT_mmFree($gp)
/* 2388 */ lw     $a0, 0x12C($s0)
/* 238C */ jalr   $t9
/* 2390 */ nop
/* 2394 */ lw     $t7, 0x0($s1)
/* 2398 */ lw     $gp, 0x40($sp)
/* 239C */ sw     $zero, 0x12C($t7)
/* 23A0 */ lw     $s0, 0x0($s1)
/* 23A4 */ lbu    $v0, 0x13F($s0)
/* 23A8 */ bnez   $v0, .L23D4
/* 23AC */ nop
/* 23B0 */ lw     $a0, 0x98($s0)
/* 23B4 */ beqz   $a0, .L23D4
/* 23B8 */ nop
/* 23BC */ lw     $t9, GOT_texFreeTexture($gp)
/* 23C0 */ jalr   $t9
/* 23C4 */ nop
/* 23C8 */ lw     $s0, 0x0($s1)
/* 23CC */ lw     $gp, 0x40($sp)
/* 23D0 */ lbu    $v0, 0x13F($s0)
.L23D4:
/* 23D4 */ bnel   $v0, $zero, .L23E8
/* 23D8 */ lw     $a0, 0x8($s0)
/* 23DC */ sw     $zero, 0x98($s0)
/* 23E0 */ lw     $s0, 0x0($s1)
/* 23E4 */ lw     $a0, 0x8($s0)
.L23E8:
/* 23E8 */ beql   $a0, $zero, .L2408
/* 23EC */ lw     $a0, 0x9C($s0)
/* 23F0 */ lw     $t9, GOT_mmFree($gp)
/* 23F4 */ jalr   $t9
/* 23F8 */ nop
/* 23FC */ lw     $gp, 0x40($sp)
/* 2400 */ lw     $s0, 0x0($s1)
/* 2404 */ lw     $a0, 0x9C($s0)
.L2408:
/* 2408 */ beqz   $a0, .L2424
/* 240C */ nop
/* 2410 */ lw     $t9, GOT_mmFree($gp)
/* 2414 */ jalr   $t9
/* 2418 */ nop
/* 241C */ lw     $gp, 0x40($sp)
/* 2420 */ lw     $s0, 0x0($s1)
.L2424:
/* 2424 */ lw     $t9, GOT_mmFree($gp)
/* 2428 */ or     $a0, $s0, $zero
/* 242C */ jalr   $t9
/* 2430 */ nop
/* 2434 */ lw     $gp, 0x40($sp)
/* 2438 */ sw     $zero, 0x0($s1)
/* 243C */ addiu  $s1, $s1, 0x4
.L2440:
/* 2440 */ bnel   $s1, $s7, .L2294
/* 2444 */ lw     $s0, 0x0($s1)
/* 2448 */ lw     $ra, 0x44($sp)
/* 244C */ lw     $s0, 0x20($sp)
/* 2450 */ lw     $s1, 0x24($sp)
/* 2454 */ lw     $s2, 0x28($sp)
/* 2458 */ lw     $s3, 0x2C($sp)
/* 245C */ lw     $s4, 0x30($sp)
/* 2460 */ lw     $s5, 0x34($sp)
/* 2464 */ lw     $s6, 0x38($sp)
/* 2468 */ lw     $s7, 0x3C($sp)
/* 246C */ jr     $ra
/* 2470 */ addiu  $sp, $sp, 0x78

# Effects of an object stay where they are, or end if they must.
# export 5
glabel modgfxReleaseObject
/* 2474 */ lui    $gp, 0x0
/* 2478 */ ori    $gp, $gp, 0x0
/* 247C */ nop
/* 2480 */ addiu  $sp, $sp, -0x38
/* 2484 */ sw     $s3, 0x24($sp)
/* 2488 */ or     $s3, $a0, $zero
/* 248C */ sw     $ra, 0x34($sp)
/* 2490 */ sw     $gp, 0x30($sp)
/* 2494 */ sw     $s5, 0x2C($sp)
/* 2498 */ sw     $s4, 0x28($sp)
/* 249C */ sw     $s2, 0x20($sp)
/* 24A0 */ sw     $s1, 0x1C($sp)
/* 24A4 */ sw     $s0, 0x18($sp)
/* 24A8 */ lw     $s0, GOT_bss($gp)
/* 24AC */ lw     $s5, GOT_bss($gp)
/* 24B0 */ lui    $s4, 0x1
/* 24B4 */ lui    $s2, 0x20
/* 24B8 */ addiu  $s0, $s0, %lo(bss_0)
/* 24BC */ addiu  $s5, $s5, %lo(bss_7C0)
/* 24C0 */ lw     $v0, 0x0($s0)
.L24C4:
/* 24C4 */ beql   $v0, $zero, .L25EC
/* 24C8 */ addiu  $s0, $s0, 0x4
/* 24CC */ lw     $a0, 0x4($v0)
/* 24D0 */ bnel   $s3, $a0, .L25EC
/* 24D4 */ addiu  $s0, $s0, 0x4
/* 24D8 */ lw     $t6, 0xA4($v0)
/* 24DC */ and    $t7, $t6, $s4
/* 24E0 */ beql   $t7, $zero, .L250C
/* 24E4 */ lwc1   $f4, 0x18($a0)
/* 24E8 */ lw     $t9, GOT_text($gp)
/* 24EC */ lh     $a0, 0x10C($v0)
/* 24F0 */ or     $a1, $zero, $zero
/* 24F4 */ addiu  $t9, $t9, %lo(modgfxFree)
/* 24F8 */ jalr   $t9
/* 24FC */ nop
/* 2500 */ b      .L25E8
/* 2504 */ lw     $gp, 0x30($sp)
/* 2508 */ lwc1   $f4, 0x18($a0)
.L250C:
/* 250C */ swc1   $f4, 0x18($v0)
/* 2510 */ lw     $v0, 0x0($s0)
/* 2514 */ lw     $t8, 0x4($v0)
/* 2518 */ lwc1   $f6, 0x1C($t8)
/* 251C */ swc1   $f6, 0x1C($v0)
/* 2520 */ lw     $v0, 0x0($s0)
/* 2524 */ lw     $t9, 0x4($v0)
/* 2528 */ lwc1   $f8, 0x20($t9)
/* 252C */ swc1   $f8, 0x20($v0)
/* 2530 */ lw     $v0, 0x0($s0)
/* 2534 */ lw     $t0, 0x4($v0)
/* 2538 */ lwc1   $f10, 0x8($t0)
/* 253C */ swc1   $f10, 0x14($v0)
/* 2540 */ lw     $v0, 0x0($s0)
/* 2544 */ lw     $t1, 0x4($v0)
/* 2548 */ lh     $t2, 0x4($t1)
/* 254C */ sh     $t2, 0x10($v0)
/* 2550 */ lw     $v0, 0x0($s0)
/* 2554 */ lw     $t3, 0x4($v0)
/* 2558 */ lh     $t4, 0x2($t3)
/* 255C */ sh     $t4, 0xE($v0)
/* 2560 */ lw     $v0, 0x0($s0)
/* 2564 */ lw     $t5, 0x4($v0)
/* 2568 */ lh     $t6, 0x0($t5)
/* 256C */ sh     $t6, 0xC($v0)
/* 2570 */ lw     $v0, 0x0($s0)
/* 2574 */ lw     $v1, 0xA4($v0)
/* 2578 */ andi   $t7, $v1, 0x2
/* 257C */ beql   $t7, $zero, .L25D4
/* 2580 */ and    $t1, $v1, $s2
/* 2584 */ lw     $t8, 0x4($v0)
/* 2588 */ lwc1   $f16, 0x6C($v0)
/* 258C */ lwc1   $f18, 0x24($t8)
/* 2590 */ add.s  $f4, $f16, $f18
/* 2594 */ swc1   $f4, 0x6C($v0)
/* 2598 */ lw     $v0, 0x0($s0)
/* 259C */ lw     $t9, 0x4($v0)
/* 25A0 */ lwc1   $f6, 0x70($v0)
/* 25A4 */ lwc1   $f8, 0x28($t9)
/* 25A8 */ add.s  $f10, $f6, $f8
/* 25AC */ swc1   $f10, 0x70($v0)
/* 25B0 */ lw     $v0, 0x0($s0)
/* 25B4 */ lw     $t0, 0x4($v0)
/* 25B8 */ lwc1   $f16, 0x74($v0)
/* 25BC */ lwc1   $f18, 0x2C($t0)
/* 25C0 */ add.s  $f4, $f16, $f18
/* 25C4 */ swc1   $f4, 0x74($v0)
/* 25C8 */ lw     $v0, 0x0($s0)
/* 25CC */ lw     $v1, 0xA4($v0)
/* 25D0 */ and    $t1, $v1, $s2
.L25D4:
/* 25D4 */ bnez   $t1, .L25E4
/* 25D8 */ or     $t2, $v1, $s2
/* 25DC */ sw     $t2, 0xA4($v0)
/* 25E0 */ lw     $v0, 0x0($s0)
.L25E4:
/* 25E4 */ sw     $zero, 0x4($v0)
.L25E8:
/* 25E8 */ addiu  $s0, $s0, 0x4
.L25EC:
/* 25EC */ bnel   $s0, $s5, .L24C4
/* 25F0 */ lw     $v0, 0x0($s0)
/* 25F4 */ lw     $ra, 0x34($sp)
/* 25F8 */ lw     $s0, 0x18($sp)
/* 25FC */ lw     $s1, 0x1C($sp)
/* 2600 */ lw     $s2, 0x20($sp)
/* 2604 */ lw     $s3, 0x24($sp)
/* 2608 */ lw     $s4, 0x28($sp)
/* 260C */ lw     $s5, 0x2C($sp)
/* 2610 */ jr     $ra
/* 2614 */ addiu  $sp, $sp, 0x38

# Draws all effects, or those of one object.
# export 6
glabel modgfxDraw
/* 2618 */ lui    $gp, 0x0
/* 261C */ ori    $gp, $gp, 0x0
/* 2620 */ nop
/* 2624 */ addiu  $sp, $sp, -0x2D0
/* 2628 */ sw     $s2, 0x34($sp)
/* 262C */ or     $s2, $a0, $zero
/* 2630 */ sw     $ra, 0x54($sp)
/* 2634 */ sw     $fp, 0x50($sp)
/* 2638 */ sw     $gp, 0x4C($sp)
/* 263C */ sw     $s7, 0x48($sp)
/* 2640 */ sw     $s6, 0x44($sp)
/* 2644 */ sw     $s5, 0x40($sp)
/* 2648 */ sw     $s4, 0x3C($sp)
/* 264C */ sw     $s3, 0x38($sp)
/* 2650 */ sw     $s1, 0x30($sp)
/* 2654 */ sw     $s0, 0x2C($sp)
/* 2658 */ sdc1   $f20, 0x20($sp)
/* 265C */ sw     $a1, 0x2D4($sp)
/* 2660 */ sw     $a2, 0x2D8($sp)
/* 2664 */ sw     $a3, 0x2DC($sp)
/* 2668 */ lw     $t7, GOT_data($gp)
/* 266C */ sw     $zero, 0x2C0($sp)
/* 2670 */ sw     $zero, 0x2B8($sp)
/* 2674 */ sb     $zero, 0x257($sp)
/* 2678 */ sb     $zero, 0x256($sp)
/* 267C */ sb     $zero, 0x255($sp)
/* 2680 */ sb     $zero, 0x254($sp)
/* 2684 */ addiu  $t7, $t7, %lo(data_14)
/* 2688 */ lw     $at, 0x0($t7)
/* 268C */ addiu  $t6, $sp, 0x234
/* 2690 */ lw     $t4, 0x4($t7)
/* 2694 */ sw     $at, 0x0($t6)
/* 2698 */ lw     $at, 0x8($t7)
/* 269C */ sw     $t4, 0x4($t6)
/* 26A0 */ lw     $t4, 0xC($t7)
/* 26A4 */ sw     $at, 0x8($t6)
/* 26A8 */ lhu    $at, 0x10($t7)
/* 26AC */ sw     $t4, 0xC($t6)
/* 26B0 */ addiu  $a0, $sp, 0x233
/* 26B4 */ sh     $at, 0x10($t6)
/* 26B8 */ lw     $t9, GOT_lightGetAmbient($gp)
/* 26BC */ addiu  $a1, $sp, 0x232
/* 26C0 */ addiu  $a2, $sp, 0x231
/* 26C4 */ jalr   $t9
/* 26C8 */ nop
/* 26CC */ lw     $gp, 0x4C($sp)
/* 26D0 */ addiu  $a0, $zero, -0x1
/* 26D4 */ lw     $t9, GOT_envFxOffFlag($gp)
/* 26D8 */ jalr   $t9
/* 26DC */ nop
/* 26E0 */ addiu  $at, $zero, 0x1
/* 26E4 */ bne    $v0, $at, .L26F4
/* 26E8 */ lw     $gp, 0x4C($sp)
/* 26EC */ b      .L4820
/* 26F0 */ addiu  $v0, $zero, 0x1
.L26F4:
/* 26F4 */ lw     $t9, GOT_camGetView($gp)
/* 26F8 */ jalr   $t9
/* 26FC */ nop
/* 2700 */ lw     $gp, 0x4C($sp)
/* 2704 */ mtc1   $zero, $f20
/* 2708 */ sw     $v0, 0x258($sp)
/* 270C */ lw     $s5, GOT_bss($gp)
/* 2710 */ or     $s4, $zero, $zero
/* 2714 */ lui    $fp, 0x700
/* 2718 */ addiu  $s5, $s5, %lo(bss_0)
.L271C:
/* 271C */ lw     $s1, 0x0($s5)
/* 2720 */ beql   $s1, $zero, .L4810
/* 2724 */ addiu  $s4, $s4, 0x1
/* 2728 */ lh     $t5, 0x10C($s1)
/* 272C */ addiu  $at, $zero, -0x1
/* 2730 */ beql   $t5, $at, .L4810
/* 2734 */ addiu  $s4, $s4, 0x1
/* 2738 */ lbu    $t9, 0x2DF($sp)
/* 273C */ lbu    $t7, 0x2DF($sp)
/* 2740 */ beqz   $t9, .L2758
/* 2744 */ nop
/* 2748 */ lw     $t8, 0xA4($s1)
/* 274C */ andi   $t6, $t8, 0x2000
/* 2750 */ beql   $t6, $zero, .L4810
/* 2754 */ addiu  $s4, $s4, 0x1
.L2758:
/* 2758 */ beqz   $t7, .L276C
/* 275C */ lw     $t4, 0x2E0($sp)
/* 2760 */ lw     $t5, 0x4($s1)
/* 2764 */ bnel   $t4, $t5, .L4810
/* 2768 */ addiu  $s4, $s4, 0x1
.L276C:
/* 276C */ lbu    $t9, 0x2DF($sp)
/* 2770 */ lw     $v1, 0xA4($s1)
/* 2774 */ or     $s0, $zero, $zero
/* 2778 */ bnez   $t9, .L2784
/* 277C */ andi   $t8, $v1, 0x2000
/* 2780 */ bnez   $t8, .L480C
.L2784:
/* 2784 */ andi   $t6, $v1, 0x800
/* 2788 */ beqz   $t6, .L279C
/* 278C */ or     $s3, $zero, $zero
/* 2790 */ sb     $zero, 0x13E($s1)
/* 2794 */ lw     $s1, 0x0($s5)
/* 2798 */ lw     $v1, 0xA4($s1)
.L279C:
/* 279C */ sw     $s4, 0x2CC($sp)
/* 27A0 */ lbu    $t7, 0x130($s1)
/* 27A4 */ sll    $t5, $v1, 13
/* 27A8 */ sll    $t4, $t7, 2
/* 27AC */ addu   $v0, $s1, $t4
/* 27B0 */ bgez   $t5, .L27E4
/* 27B4 */ lw     $s7, 0x78($v0)
/* 27B8 */ lw     $t9, GOT_text($gp)
/* 27BC */ or     $a0, $s1, $zero
/* 27C0 */ or     $a1, $zero, $zero
/* 27C4 */ addiu  $t9, $t9, %lo(modgfxRotatePoints)
/* 27C8 */ jalr   $t9
/* 27CC */ nop
/* 27D0 */ lw     $s1, 0x0($s5)
/* 27D4 */ lw     $gp, 0x4C($sp)
/* 27D8 */ lbu    $t9, 0x130($s1)
/* 27DC */ sll    $t8, $t9, 2
/* 27E0 */ addu   $v0, $s1, $t8
.L27E4:
/* 27E4 */ lw     $s6, 0x84($v0)
/* 27E8 */ lui    $at, 0x3F80
/* 27EC */ mtc1   $at, $f4
/* 27F0 */ swc1   $f20, 0x29C($sp)
/* 27F4 */ swc1   $f20, 0x2A0($sp)
/* 27F8 */ swc1   $f20, 0x2A4($sp)
/* 27FC */ sh     $zero, 0x294($sp)
/* 2800 */ sh     $zero, 0x292($sp)
/* 2804 */ swc1   $f4, 0x298($sp)
/* 2808 */ lwc1   $f6, 0x60($s1)
/* 280C */ swc1   $f6, 0x284($sp)
/* 2810 */ lwc1   $f8, 0x64($s1)
/* 2814 */ lwc1   $f16, 0x284($sp)
/* 2818 */ swc1   $f8, 0x288($sp)
/* 281C */ lwc1   $f10, 0x68($s1)
/* 2820 */ lwc1   $f18, 0x288($sp)
/* 2824 */ swc1   $f10, 0x28C($sp)
/* 2828 */ lw     $v1, 0xA4($s1)
/* 282C */ andi   $t6, $v1, 0x4
/* 2830 */ beqz   $t6, .L2858
/* 2834 */ or     $v1, $t6, $zero
/* 2838 */ add.s  $f4, $f16, $f18
/* 283C */ lwc1   $f6, 0x28C($sp)
/* 2840 */ add.s  $f8, $f6, $f4
/* 2844 */ c.eq.s $f20, $f8
/* 2848 */ nop
/* 284C */ bc1f   .L2858
/* 2850 */ nop
/* 2854 */ addiu  $s0, $zero, 0x1
.L2858:
/* 2858 */ beql   $v1, $zero, .L28B4
/* 285C */ swc1   $f20, 0x25C($sp)
/* 2860 */ bnel   $s0, $zero, .L28B4
/* 2864 */ swc1   $f20, 0x25C($sp)
/* 2868 */ lw     $v0, 0x4($s1)
/* 286C */ beql   $v0, $zero, .L28B4
/* 2870 */ swc1   $f20, 0x25C($sp)
/* 2874 */ lh     $t7, 0x0($v0)
/* 2878 */ addiu  $a0, $sp, 0x290
/* 287C */ addiu  $a1, $sp, 0x284
/* 2880 */ sh     $t7, 0x290($sp)
/* 2884 */ lw     $t4, 0x4($s1)
/* 2888 */ lh     $t5, 0x2($t4)
/* 288C */ sh     $t5, 0x292($sp)
/* 2890 */ lw     $t9, 0x4($s1)
/* 2894 */ lh     $t8, 0x4($t9)
/* 2898 */ lw     $t9, GOT_vec3fRotate($gp)
/* 289C */ sh     $t8, 0x294($sp)
/* 28A0 */ jalr   $t9
/* 28A4 */ nop
/* 28A8 */ lw     $gp, 0x4C($sp)
/* 28AC */ lw     $s1, 0x0($s5)
/* 28B0 */ swc1   $f20, 0x25C($sp)
.L28B4:
/* 28B4 */ swc1   $f20, 0x260($sp)
/* 28B8 */ swc1   $f20, 0x264($sp)
/* 28BC */ lw     $t6, 0xA4($s1)
/* 28C0 */ andi   $t7, $t6, 0x1
/* 28C4 */ bnez   $t7, .L2930
/* 28C8 */ nop
/* 28CC */ lw     $v0, 0x4($s1)
/* 28D0 */ beql   $v0, $zero, .L2900
/* 28D4 */ lwc1   $f6, 0x18($s1)
/* 28D8 */ lwc1   $f10, 0x18($v0)
/* 28DC */ swc1   $f10, 0x25C($sp)
/* 28E0 */ lw     $t4, 0x4($s1)
/* 28E4 */ lwc1   $f16, 0x1C($t4)
/* 28E8 */ swc1   $f16, 0x260($sp)
/* 28EC */ lw     $t5, 0x4($s1)
/* 28F0 */ lwc1   $f18, 0x20($t5)
/* 28F4 */ b      .L2930
/* 28F8 */ swc1   $f18, 0x264($sp)
/* 28FC */ lwc1   $f6, 0x18($s1)
.L2900:
/* 2900 */ lw     $t9, GOT_carrierSlotToWorld($gp)
/* 2904 */ addiu  $a0, $s1, 0x18
/* 2908 */ swc1   $f6, 0x25C($sp)
/* 290C */ lwc1   $f4, 0x1C($s1)
/* 2910 */ addiu  $a1, $sp, 0x25C
/* 2914 */ swc1   $f4, 0x260($sp)
/* 2918 */ lwc1   $f8, 0x20($s1)
/* 291C */ swc1   $f8, 0x264($sp)
/* 2920 */ jalr   $t9
/* 2924 */ lb     $a2, 0x135($s1)
/* 2928 */ lw     $gp, 0x4C($sp)
/* 292C */ lw     $s1, 0x0($s5)
.L2930:
/* 2930 */ lw     $at, GOT_ro($gp)
/* 2934 */ lwc1   $f16, 0x25C($sp)
/* 2938 */ lwc1   $f10, %lo(ro_58)($at)
/* 293C */ c.lt.s $f10, $f16
/* 2940 */ nop
/* 2944 */ bc1t   .L2964
/* 2948 */ nop
/* 294C */ lw     $at, GOT_ro($gp)
/* 2950 */ lwc1   $f18, %lo(ro_5C)($at)
/* 2954 */ c.lt.s $f16, $f18
/* 2958 */ nop
/* 295C */ bc1f   .L2974
/* 2960 */ nop
.L2964:
/* 2964 */ lw     $at, GOT_D_80092A70($gp)
/* 2968 */ lwc1   $f6, 0x0($at)
/* 296C */ neg.s  $f4, $f6
/* 2970 */ swc1   $f4, 0x25C($sp)
.L2974:
/* 2974 */ lw     $at, GOT_ro($gp)
/* 2978 */ lwc1   $f10, 0x260($sp)
/* 297C */ lwc1   $f8, %lo(ro_60)($at)
/* 2980 */ c.lt.s $f8, $f10
/* 2984 */ nop
/* 2988 */ bc1tl  .L29AC
/* 298C */ swc1   $f20, 0x260($sp)
/* 2990 */ lw     $at, GOT_ro($gp)
/* 2994 */ lwc1   $f16, %lo(ro_64)($at)
/* 2998 */ c.lt.s $f10, $f16
/* 299C */ nop
/* 29A0 */ bc1f   .L29AC
/* 29A4 */ nop
/* 29A8 */ swc1   $f20, 0x260($sp)
.L29AC:
/* 29AC */ lw     $at, GOT_ro($gp)
/* 29B0 */ lwc1   $f6, 0x264($sp)
/* 29B4 */ lwc1   $f18, %lo(ro_68)($at)
/* 29B8 */ c.lt.s $f18, $f6
/* 29BC */ nop
/* 29C0 */ bc1t   .L29E0
/* 29C4 */ nop
/* 29C8 */ lw     $at, GOT_ro($gp)
/* 29CC */ lwc1   $f4, %lo(ro_6C)($at)
/* 29D0 */ c.lt.s $f6, $f4
/* 29D4 */ nop
/* 29D8 */ bc1fl  .L29F4
/* 29DC */ lwc1   $f16, 0x284($sp)
.L29E0:
/* 29E0 */ lw     $at, GOT_D_80092A74($gp)
/* 29E4 */ lwc1   $f8, 0x0($at)
/* 29E8 */ neg.s  $f10, $f8
/* 29EC */ swc1   $f10, 0x264($sp)
/* 29F0 */ lwc1   $f16, 0x284($sp)
.L29F4:
/* 29F4 */ lwc1   $f18, 0x25C($sp)
/* 29F8 */ lwc1   $f4, 0x288($sp)
/* 29FC */ lwc1   $f8, 0x260($sp)
/* 2A00 */ add.s  $f6, $f16, $f18
/* 2A04 */ lwc1   $f18, 0x264($sp)
/* 2A08 */ lwc1   $f16, 0x28C($sp)
/* 2A0C */ add.s  $f10, $f4, $f8
/* 2A10 */ swc1   $f6, 0x29C($sp)
/* 2A14 */ add.s  $f6, $f16, $f18
/* 2A18 */ swc1   $f10, 0x2A0($sp)
/* 2A1C */ swc1   $f6, 0x2A4($sp)
/* 2A20 */ lw     $t9, 0xA4($s1)
/* 2A24 */ sll    $t8, $t9, 9
/* 2A28 */ bgez   $t8, .L2A74
/* 2A2C */ nop
/* 2A30 */ lw     $t9, GOT_mathRnd($gp)
/* 2A34 */ addiu  $a0, $zero, 0x1
/* 2A38 */ addiu  $a1, $zero, 0xA
/* 2A3C */ jalr   $t9
/* 2A40 */ nop
/* 2A44 */ lw     $s1, 0x0($s5)
/* 2A48 */ lui    $at, 0x3F00
/* 2A4C */ mtc1   $at, $f8
/* 2A50 */ lwc1   $f4, 0xD4($s1)
/* 2A54 */ mtc1   $v0, $f10
/* 2A58 */ lw     $gp, 0x4C($sp)
/* 2A5C */ mul.s  $f0, $f4, $f8
/* 2A60 */ cvt.s.w $f16, $f10
/* 2A64 */ div.s  $f18, $f0, $f16
/* 2A68 */ add.s  $f6, $f18, $f0
/* 2A6C */ b      .L2A88
/* 2A70 */ swc1   $f6, 0x298($sp)
.L2A74:
/* 2A74 */ lw     $at, GOT_ro($gp)
/* 2A78 */ lwc1   $f4, 0xD4($s1)
/* 2A7C */ lwc1   $f8, %lo(ro_70)($at)
/* 2A80 */ mul.s  $f10, $f4, $f8
/* 2A84 */ swc1   $f10, 0x298($sp)
.L2A88:
/* 2A88 */ lw     $t6, 0xA4($s1)
/* 2A8C */ sll    $t7, $t6, 12
/* 2A90 */ bgez   $t7, .L2AC0
/* 2A94 */ nop
/* 2A98 */ lw     $t4, 0x4($s1)
/* 2A9C */ lh     $t5, 0x4($t4)
/* 2AA0 */ sh     $t5, 0x294($sp)
/* 2AA4 */ lw     $t9, 0x4($s1)
/* 2AA8 */ lh     $t8, 0x2($t9)
/* 2AAC */ sh     $t8, 0x292($sp)
/* 2AB0 */ lw     $t6, 0x4($s1)
/* 2AB4 */ lh     $t7, 0x0($t6)
/* 2AB8 */ b      .L2B64
/* 2ABC */ sh     $t7, 0x290($sp)
.L2AC0:
/* 2AC0 */ beqz   $s0, .L2B10
/* 2AC4 */ nop
/* 2AC8 */ lw     $v0, 0x4($s1)
/* 2ACC */ beqz   $v0, .L2B10
/* 2AD0 */ nop
/* 2AD4 */ lh     $t4, 0x4($v0)
/* 2AD8 */ lh     $t5, 0x106($s1)
/* 2ADC */ addu   $t9, $t4, $t5
/* 2AE0 */ sh     $t9, 0x294($sp)
/* 2AE4 */ lw     $t8, 0x4($s1)
/* 2AE8 */ lh     $t7, 0x108($s1)
/* 2AEC */ lh     $t6, 0x2($t8)
/* 2AF0 */ addu   $t4, $t6, $t7
/* 2AF4 */ sh     $t4, 0x292($sp)
/* 2AF8 */ lw     $t5, 0x4($s1)
/* 2AFC */ lh     $t8, 0x10A($s1)
/* 2B00 */ lh     $t9, 0x0($t5)
/* 2B04 */ addu   $t6, $t9, $t8
/* 2B08 */ b      .L2B64
/* 2B0C */ sh     $t6, 0x290($sp)
.L2B10:
/* 2B10 */ beql   $s0, $zero, .L2B50
/* 2B14 */ lh     $t9, 0x106($s1)
/* 2B18 */ lh     $t7, 0x10($s1)
/* 2B1C */ lh     $t4, 0x106($s1)
/* 2B20 */ addu   $t5, $t7, $t4
/* 2B24 */ sh     $t5, 0x294($sp)
/* 2B28 */ lh     $t8, 0x108($s1)
/* 2B2C */ lh     $t9, 0xE($s1)
/* 2B30 */ addu   $t6, $t9, $t8
/* 2B34 */ sh     $t6, 0x292($sp)
/* 2B38 */ lh     $t4, 0x10A($s1)
/* 2B3C */ lh     $t7, 0xC($s1)
/* 2B40 */ addu   $t5, $t7, $t4
/* 2B44 */ b      .L2B64
/* 2B48 */ sh     $t5, 0x290($sp)
/* 2B4C */ lh     $t9, 0x106($s1)
.L2B50:
/* 2B50 */ sh     $t9, 0x294($sp)
/* 2B54 */ lh     $t8, 0x108($s1)
/* 2B58 */ sh     $t8, 0x292($sp)
/* 2B5C */ lh     $t6, 0x10A($s1)
/* 2B60 */ sh     $t6, 0x290($sp)
.L2B64:
/* 2B64 */ lw     $t7, 0xA4($s1)
/* 2B68 */ andi   $t4, $t7, 0x1000
/* 2B6C */ beqz   $t4, .L2C4C
/* 2B70 */ nop
/* 2B74 */ lw     $t5, 0x4($s1)
/* 2B78 */ lw     $v0, 0x258($sp)
/* 2B7C */ lui    $at, 0xBF80
/* 2B80 */ beqz   $t5, .L2C4C
/* 2B84 */ nop
/* 2B88 */ mtc1   $at, $f16
/* 2B8C */ swc1   $f20, 0x278($sp)
/* 2B90 */ swc1   $f20, 0x27C($sp)
/* 2B94 */ swc1   $f16, 0x280($sp)
/* 2B98 */ lw     $t9, 0x4($s1)
/* 2B9C */ lwc1   $f18, 0x44($v0)
/* 2BA0 */ lwc1   $f6, 0x18($t9)
/* 2BA4 */ swc1   $f20, 0x270($sp)
/* 2BA8 */ lw     $t9, GOT_sqrtf($gp)
/* 2BAC */ sub.s  $f4, $f18, $f6
/* 2BB0 */ swc1   $f4, 0x26C($sp)
/* 2BB4 */ lw     $t8, 0x4($s1)
/* 2BB8 */ lwc1   $f8, 0x4C($v0)
/* 2BBC */ lwc1   $f4, 0x26C($sp)
/* 2BC0 */ lwc1   $f10, 0x20($t8)
/* 2BC4 */ sub.s  $f16, $f8, $f10
/* 2BC8 */ swc1   $f16, 0x274($sp)
/* 2BCC */ lwc1   $f18, 0x274($sp)
/* 2BD0 */ mul.s  $f6, $f18, $f18
/* 2BD4 */ nop
/* 2BD8 */ mul.s  $f8, $f4, $f4
/* 2BDC */ jalr   $t9
/* 2BE0 */ add.s  $f12, $f6, $f8
/* 2BE4 */ mtc1   $zero, $f10
/* 2BE8 */ lw     $gp, 0x4C($sp)
/* 2BEC */ lwc1   $f16, 0x26C($sp)
/* 2BF0 */ c.eq.s $f0, $f10
/* 2BF4 */ nop
/* 2BF8 */ bc1t   .L2C14
/* 2BFC */ nop
/* 2C00 */ lwc1   $f4, 0x274($sp)
/* 2C04 */ div.s  $f18, $f16, $f0
/* 2C08 */ div.s  $f6, $f4, $f0
/* 2C0C */ swc1   $f18, 0x26C($sp)
/* 2C10 */ swc1   $f6, 0x274($sp)
.L2C14:
/* 2C14 */ lw     $t9, GOT_arctan2f($gp)
/* 2C18 */ lwc1   $f12, 0x26C($sp)
/* 2C1C */ lwc1   $f14, 0x274($sp)
/* 2C20 */ jalr   $t9
/* 2C24 */ nop
/* 2C28 */ mtc1   $v0, $f8
/* 2C2C */ lh     $t6, 0x290($sp)
/* 2C30 */ lw     $gp, 0x4C($sp)
/* 2C34 */ cvt.s.w $f10, $f8
/* 2C38 */ trunc.w.s $f16, $f10
/* 2C3C */ mfc1   $t9, $f16
/* 2C40 */ nop
/* 2C44 */ addu   $t8, $t6, $t9
/* 2C48 */ sh     $t8, 0x290($sp)
.L2C4C:
/* 2C4C */ lw     $t9, GOT_camPushTransform($gp)
/* 2C50 */ mtc1   $zero, $f18
/* 2C54 */ or     $a0, $s2, $zero
/* 2C58 */ lw     $a1, 0x2D4($sp)
/* 2C5C */ addiu  $a2, $sp, 0x290
/* 2C60 */ lui    $a3, 0x3F80
/* 2C64 */ sw     $zero, 0x14($sp)
/* 2C68 */ jalr   $t9
/* 2C6C */ swc1   $f18, 0x10($sp)
/* 2C70 */ lw     $s1, 0x0($s5)
/* 2C74 */ lw     $gp, 0x4C($sp)
/* 2C78 */ lw     $v1, 0x98($s1)
/* 2C7C */ beql   $v1, $zero, .L2D2C
/* 2C80 */ lw     $v1, 0x98($s1)
/* 2C84 */ lw     $t7, 0x14($v1)
/* 2C88 */ beql   $t7, $zero, .L2D2C
/* 2C8C */ lw     $v1, 0x98($s1)
/* 2C90 */ lbu    $t4, 0x132($s1)
/* 2C94 */ beql   $t4, $zero, .L2D2C
/* 2C98 */ lw     $v1, 0x98($s1)
/* 2C9C */ lbu    $t5, 0x133($s1)
/* 2CA0 */ addiu  $t6, $t5, -0x1
/* 2CA4 */ sb     $t6, 0x133($s1)
/* 2CA8 */ lw     $s1, 0x0($s5)
/* 2CAC */ lbu    $t9, 0x133($s1)
/* 2CB0 */ bgtzl  $t9, .L2D2C
/* 2CB4 */ lw     $v1, 0x98($s1)
/* 2CB8 */ lbu    $t8, 0x132($s1)
/* 2CBC */ addiu  $t7, $zero, 0x3C
/* 2CC0 */ div    $zero, $t7, $t8
/* 2CC4 */ mflo   $t4
/* 2CC8 */ sb     $t4, 0x133($s1)
/* 2CCC */ lw     $s1, 0x0($s5)
/* 2CD0 */ bnez   $t8, .L2CDC
/* 2CD4 */ nop
/* 2CD8 */ break  7
.L2CDC:
/* 2CDC */ addiu  $at, $zero, -0x1
/* 2CE0 */ bne    $t8, $at, .L2CF4
/* 2CE4 */ lui    $at, 0x8000
/* 2CE8 */ bne    $t7, $at, .L2CF4
/* 2CEC */ nop
/* 2CF0 */ break  6
.L2CF4:
/* 2CF4 */ lbu    $t5, 0x131($s1)
/* 2CF8 */ addiu  $t6, $t5, 0x1
/* 2CFC */ sb     $t6, 0x131($s1)
/* 2D00 */ lw     $s1, 0x0($s5)
/* 2D04 */ lw     $t7, 0x98($s1)
/* 2D08 */ lbu    $t9, 0x131($s1)
/* 2D0C */ lhu    $t8, 0xC($t7)
/* 2D10 */ sra    $t4, $t8, 8
/* 2D14 */ slt    $at, $t9, $t4
/* 2D18 */ bnel   $at, $zero, .L2D2C
/* 2D1C */ lw     $v1, 0x98($s1)
/* 2D20 */ sb     $zero, 0x131($s1)
/* 2D24 */ lw     $s1, 0x0($s5)
/* 2D28 */ lw     $v1, 0x98($s1)
.L2D2C:
/* 2D2C */ lui    $t7, 0xD900
/* 2D30 */ beql   $v1, $zero, .L2D48
/* 2D34 */ lw     $v0, 0x0($s2)
/* 2D38 */ lbu    $t5, 0x2($v1)
/* 2D3C */ andi   $t6, $t5, 0xF
/* 2D40 */ sw     $t6, 0x2C0($sp)
/* 2D44 */ lw     $v0, 0x0($s2)
.L2D48:
/* 2D48 */ lui    $t8, 0x20
/* 2D4C */ ori    $t8, $t8, 0x5
/* 2D50 */ sw     $t8, 0x4($v0)
/* 2D54 */ sw     $t7, 0x0($v0)
/* 2D58 */ lw     $t9, GOT_dlSetGeometryMode($gp)
/* 2D5C */ or     $a0, $s2, $zero
/* 2D60 */ jalr   $t9
/* 2D64 */ nop
/* 2D68 */ lw     $s1, 0x0($s5)
/* 2D6C */ lw     $gp, 0x4C($sp)
/* 2D70 */ or     $a0, $s2, $zero
/* 2D74 */ lw     $v1, 0xA4($s1)
/* 2D78 */ lbu    $a1, 0x233($sp)
/* 2D7C */ lbu    $a2, 0x232($sp)
/* 2D80 */ sll    $t9, $v1, 3
/* 2D84 */ bgezl  $t9, .L2DAC
/* 2D88 */ lw     $v0, 0x4($s1)
/* 2D8C */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 2D90 */ addiu  $t4, $zero, 0xFF
/* 2D94 */ sw     $t4, 0x10($sp)
/* 2D98 */ jalr   $t9
/* 2D9C */ lbu    $a3, 0x231($sp)
/* 2DA0 */ b      .L2E04
/* 2DA4 */ lw     $gp, 0x4C($sp)
/* 2DA8 */ lw     $v0, 0x4($s1)
.L2DAC:
/* 2DAC */ andi   $t5, $v1, 0x4000
/* 2DB0 */ or     $a0, $s2, $zero
/* 2DB4 */ beqz   $v0, .L2DE8
/* 2DB8 */ addiu  $a1, $zero, 0xFF
/* 2DBC */ beqz   $t5, .L2DE8
/* 2DC0 */ addiu  $a2, $zero, 0xFF
/* 2DC4 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 2DC8 */ lbu    $t6, 0x37($v0)
/* 2DCC */ or     $a0, $s2, $zero
/* 2DD0 */ addiu  $a1, $zero, 0xFF
/* 2DD4 */ addiu  $a3, $zero, 0xFF
/* 2DD8 */ jalr   $t9
/* 2DDC */ sw     $t6, 0x10($sp)
/* 2DE0 */ b      .L2E04
/* 2DE4 */ lw     $gp, 0x4C($sp)
.L2DE8:
/* 2DE8 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 2DEC */ addiu  $t7, $zero, 0xFF
/* 2DF0 */ sw     $t7, 0x10($sp)
/* 2DF4 */ addiu  $a2, $zero, 0xFF
/* 2DF8 */ jalr   $t9
/* 2DFC */ addiu  $a3, $zero, 0xFF
/* 2E00 */ lw     $gp, 0x4C($sp)
.L2E04:
/* 2E04 */ lw     $s1, 0x0($s5)
/* 2E08 */ lw     $v1, 0x98($s1)
/* 2E0C */ beql   $v1, $zero, .L2F6C
/* 2E10 */ lw     $v1, 0xA4($s1)
/* 2E14 */ lh     $a0, 0x18($v1)
/* 2E18 */ sra    $t8, $a0, 3
/* 2E1C */ sw     $t8, 0x2B8($sp)
/* 2E20 */ lbu    $a1, 0x131($s1)
/* 2E24 */ addiu  $v0, $a1, 0x1
/* 2E28 */ sb     $v0, 0x257($sp)
/* 2E2C */ sb     $a1, 0x256($sp)
/* 2E30 */ lhu    $t4, 0xC($v1)
/* 2E34 */ andi   $t9, $v0, 0xFF
/* 2E38 */ sra    $t5, $t4, 8
/* 2E3C */ slt    $at, $t9, $t5
/* 2E40 */ bnel   $at, $zero, .L2E50
/* 2E44 */ slti   $at, $a0, 0x801
/* 2E48 */ sb     $zero, 0x257($sp)
/* 2E4C */ slti   $at, $a0, 0x801
.L2E50:
/* 2E50 */ bnel   $at, $zero, .L2E8C
/* 2E54 */ lw     $t9, 0xA4($s1)
/* 2E58 */ lw     $v1, 0xA4($s1)
/* 2E5C */ lui    $at, 0x100
/* 2E60 */ sll    $t6, $v1, 7
/* 2E64 */ bgez   $t6, .L2E88
/* 2E68 */ xor    $t7, $v1, $at
/* 2E6C */ sw     $t7, 0xA4($s1)
/* 2E70 */ lw     $s1, 0x0($s5)
/* 2E74 */ lui    $at, 0x400
/* 2E78 */ lw     $t8, 0xA4($s1)
/* 2E7C */ or     $t4, $t8, $at
/* 2E80 */ sw     $t4, 0xA4($s1)
/* 2E84 */ lw     $s1, 0x0($s5)
.L2E88:
/* 2E88 */ lw     $t9, 0xA4($s1)
.L2E8C:
/* 2E8C */ lui    $at, 0x500
/* 2E90 */ and    $t5, $t9, $at
/* 2E94 */ beql   $t5, $zero, .L2F6C
/* 2E98 */ lw     $v1, 0xA4($s1)
/* 2E9C */ lw     $v1, 0x98($s1)
/* 2EA0 */ addiu  $at, $zero, 0x8
/* 2EA4 */ addiu  $t9, $zero, 0x3
/* 2EA8 */ lbu    $a0, 0x0($v1)
/* 2EAC */ beq    $a0, $at, .L2F00
/* 2EB0 */ addiu  $at, $zero, 0x10
/* 2EB4 */ beq    $a0, $at, .L2EF8
/* 2EB8 */ addiu  $t4, $zero, 0x4
/* 2EBC */ addiu  $at, $zero, 0x20
/* 2EC0 */ beq    $a0, $at, .L2EF0
/* 2EC4 */ addiu  $t8, $zero, 0x5
/* 2EC8 */ addiu  $at, $zero, 0x40
/* 2ECC */ beq    $a0, $at, .L2EE8
/* 2ED0 */ addiu  $t7, $zero, 0x6
/* 2ED4 */ addiu  $at, $zero, 0x80
/* 2ED8 */ bne    $a0, $at, .L2F04
/* 2EDC */ addiu  $t6, $zero, 0x7
/* 2EE0 */ b      .L2F04
/* 2EE4 */ sb     $t6, 0x254($sp)
.L2EE8:
/* 2EE8 */ b      .L2F04
/* 2EEC */ sb     $t7, 0x254($sp)
.L2EF0:
/* 2EF0 */ b      .L2F04
/* 2EF4 */ sb     $t8, 0x254($sp)
.L2EF8:
/* 2EF8 */ b      .L2F04
/* 2EFC */ sb     $t4, 0x254($sp)
.L2F00:
/* 2F00 */ sb     $t9, 0x254($sp)
.L2F04:
/* 2F04 */ lbu    $a0, 0x1($v1)
/* 2F08 */ addiu  $at, $zero, 0x8
/* 2F0C */ addiu  $t4, $zero, 0x3
/* 2F10 */ beq    $a0, $at, .L2F64
/* 2F14 */ addiu  $at, $zero, 0x10
/* 2F18 */ beq    $a0, $at, .L2F5C
/* 2F1C */ addiu  $t8, $zero, 0x4
/* 2F20 */ addiu  $at, $zero, 0x20
/* 2F24 */ beq    $a0, $at, .L2F54
/* 2F28 */ addiu  $t7, $zero, 0x5
/* 2F2C */ addiu  $at, $zero, 0x40
/* 2F30 */ beq    $a0, $at, .L2F4C
/* 2F34 */ addiu  $t6, $zero, 0x6
/* 2F38 */ addiu  $at, $zero, 0x80
/* 2F3C */ bne    $a0, $at, .L2F68
/* 2F40 */ addiu  $t5, $zero, 0x7
/* 2F44 */ b      .L2F68
/* 2F48 */ sb     $t5, 0x255($sp)
.L2F4C:
/* 2F4C */ b      .L2F68
/* 2F50 */ sb     $t6, 0x255($sp)
.L2F54:
/* 2F54 */ b      .L2F68
/* 2F58 */ sb     $t7, 0x255($sp)
.L2F5C:
/* 2F5C */ b      .L2F68
/* 2F60 */ sb     $t8, 0x255($sp)
.L2F64:
/* 2F64 */ sb     $t4, 0x255($sp)
.L2F68:
/* 2F68 */ lw     $v1, 0xA4($s1)
.L2F6C:
/* 2F6C */ sll    $t9, $v1, 7
/* 2F70 */ bgez   $t9, .L3A9C
/* 2F74 */ sll    $t8, $v1, 6
/* 2F78 */ lbu    $t5, 0x13E($s1)
/* 2F7C */ andi   $t6, $v1, 0x400
/* 2F80 */ lbu    $a1, 0x257($sp)
/* 2F84 */ bnez   $t5, .L2F94
/* 2F88 */ lw     $s0, 0x2C0($sp)
/* 2F8C */ beqz   $t6, .L3A9C
/* 2F90 */ nop
.L2F94:
/* 2F94 */ lw     $v1, 0x98($s1)
/* 2F98 */ blez   $a1, .L2FD8
/* 2F9C */ or     $v0, $zero, $zero
/* 2FA0 */ andi   $a2, $a1, 0x3
/* 2FA4 */ beqz   $a2, .L2FC0
/* 2FA8 */ or     $a0, $a2, $zero
.L2FAC:
/* 2FAC */ addiu  $v0, $v0, 0x1
/* 2FB0 */ bne    $a0, $v0, .L2FAC
/* 2FB4 */ lw     $v1, 0x14($v1)
/* 2FB8 */ beql   $v0, $a1, .L2FDC
/* 2FBC */ lbu    $t7, 0x134($s1)
.L2FC0:
/* 2FC0 */ lw     $v1, 0x14($v1)
/* 2FC4 */ addiu  $v0, $v0, 0x4
/* 2FC8 */ lw     $v1, 0x14($v1)
/* 2FCC */ lw     $v1, 0x14($v1)
/* 2FD0 */ bne    $v0, $a1, .L2FC0
/* 2FD4 */ lw     $v1, 0x14($v1)
.L2FD8:
/* 2FD8 */ lbu    $t7, 0x134($s1)
.L2FDC:
/* 2FDC */ lbu    $t8, 0x133($s1)
/* 2FE0 */ addiu  $t9, $zero, 0xFF
/* 2FE4 */ sw     $v1, 0x248($sp)
/* 2FE8 */ multu  $t7, $t8
/* 2FEC */ or     $a0, $s2, $zero
/* 2FF0 */ addiu  $a1, $zero, 0xFF
/* 2FF4 */ addiu  $a2, $zero, 0xFF
/* 2FF8 */ addiu  $a3, $zero, 0xFF
/* 2FFC */ mflo   $t4
/* 3000 */ subu   $t5, $t9, $t4
/* 3004 */ lw     $t9, GOT_dlSetEnvColour($gp)
/* 3008 */ sw     $t5, 0x10($sp)
/* 300C */ jalr   $t9
/* 3010 */ nop
/* 3014 */ lw     $gp, 0x4C($sp)
/* 3018 */ lw     $v0, 0x0($s2)
/* 301C */ lui    $t6, 0xFC26
/* 3020 */ lui    $t7, 0x1F10
/* 3024 */ ori    $t7, $t7, 0x93FF
/* 3028 */ ori    $t6, $t6, 0x2A04
/* 302C */ sw     $t6, 0x0($v0)
/* 3030 */ sw     $t7, 0x4($v0)
/* 3034 */ lw     $t9, GOT_dlSetCombine($gp)
/* 3038 */ or     $a0, $s2, $zero
/* 303C */ jalr   $t9
/* 3040 */ nop
/* 3044 */ sltiu  $at, $s0, 0x7
/* 3048 */ lw     $gp, 0x4C($sp)
/* 304C */ beqz   $at, .L3A90
/* 3050 */ lw     $v1, 0x248($sp)
/* 3054 */ lw     $at, GOT_ro($gp)
/* 3058 */ sll    $t8, $s0, 2
/* 305C */ addu   $at, $at, $t8
/* 3060 */ lw     $t8, %lo(jtbl_74)($at)
/* 3064 */ addu   $t8, $t8, $gp
/* 3068 */ jr     $t8
/* 306C */ nop
.L3070:
/* 3070 */ lw     $v0, 0x0($s2)
/* 3074 */ lui    $t4, 0xFD18
/* 3078 */ addiu  $t5, $v1, 0x20
/* 307C */ addiu  $t9, $v0, 0x8
/* 3080 */ sw     $t9, 0x0($s2)
/* 3084 */ sw     $t5, 0x4($v0)
/* 3088 */ sw     $t4, 0x0($v0)
/* 308C */ lw     $v0, 0x0($s2)
/* 3090 */ lui    $at, 0xF518
/* 3094 */ addiu  $t6, $v0, 0x8
/* 3098 */ sw     $t6, 0x0($s2)
/* 309C */ lw     $t1, 0x2B8($sp)
/* 30A0 */ andi   $t7, $t1, 0x1FF
/* 30A4 */ or     $t8, $t7, $at
/* 30A8 */ sw     $t8, 0x0($v0)
/* 30AC */ lbu    $a0, 0x255($sp)
/* 30B0 */ lbu    $a2, 0x254($sp)
/* 30B4 */ or     $t1, $t7, $zero
/* 30B8 */ andi   $t9, $a0, 0xF
/* 30BC */ sll    $a0, $t9, 14
/* 30C0 */ andi   $t5, $a2, 0xF
/* 30C4 */ sll    $a2, $t5, 4
/* 30C8 */ or     $t7, $a0, $fp
/* 30CC */ or     $t8, $t7, $a2
/* 30D0 */ sw     $t8, 0x4($v0)
/* 30D4 */ lw     $t0, 0x0($s2)
/* 30D8 */ lui    $t4, 0xE600
/* 30DC */ addiu  $t9, $t0, 0x8
/* 30E0 */ sw     $t9, 0x0($s2)
/* 30E4 */ sw     $zero, 0x4($t0)
/* 30E8 */ sw     $t4, 0x0($t0)
/* 30EC */ lw     $t2, 0x0($s2)
/* 30F0 */ lui    $t7, 0xF300
/* 30F4 */ lui    $at, 0x100
/* 30F8 */ addiu  $t6, $t2, 0x8
/* 30FC */ sw     $t6, 0x0($s2)
/* 3100 */ sw     $t7, 0x0($t2)
/* 3104 */ lbu    $t9, 0x1($v1)
/* 3108 */ lbu    $t8, 0x0($v1)
/* 310C */ or     $t5, $a0, $at
/* 3110 */ or     $t3, $t5, $a2
/* 3114 */ multu  $t8, $t9
/* 3118 */ addiu  $a0, $zero, 0x7FF
/* 311C */ mflo   $a1
/* 3120 */ addiu  $a1, $a1, -0x1
/* 3124 */ slti   $at, $a1, 0x7FF
/* 3128 */ beqz   $at, .L3138
/* 312C */ nop
/* 3130 */ b      .L3138
/* 3134 */ or     $a0, $a1, $zero
.L3138:
/* 3138 */ andi   $t4, $a0, 0xFFF
/* 313C */ sll    $t5, $t4, 12
/* 3140 */ or     $t6, $t5, $fp
/* 3144 */ sw     $t6, 0x4($t2)
/* 3148 */ lw     $v0, 0x0($s2)
/* 314C */ lui    $t8, 0xE700
/* 3150 */ addiu  $t7, $v0, 0x8
/* 3154 */ sw     $t7, 0x0($s2)
/* 3158 */ sw     $zero, 0x4($v0)
/* 315C */ sw     $t8, 0x0($v0)
/* 3160 */ lw     $a2, 0x0($s2)
/* 3164 */ lui    $at, 0xF518
/* 3168 */ addiu  $t9, $a2, 0x8
/* 316C */ sw     $t9, 0x0($s2)
/* 3170 */ lbu    $t4, 0x0($v1)
/* 3174 */ sw     $t3, 0x4($a2)
/* 3178 */ sll    $t5, $t4, 1
/* 317C */ addiu  $t6, $t5, 0x7
/* 3180 */ sra    $t7, $t6, 3
/* 3184 */ andi   $t8, $t7, 0x1FF
/* 3188 */ sll    $t9, $t8, 9
/* 318C */ or     $t4, $t9, $at
/* 3190 */ or     $t5, $t4, $t1
/* 3194 */ sw     $t5, 0x0($a2)
/* 3198 */ lw     $a3, 0x0($s2)
/* 319C */ lui    $t7, 0xF200
/* 31A0 */ lui    $at, 0x100
/* 31A4 */ addiu  $t6, $a3, 0x8
/* 31A8 */ sw     $t6, 0x0($s2)
/* 31AC */ sw     $t7, 0x0($a3)
/* 31B0 */ lbu    $t8, 0x0($v1)
/* 31B4 */ addiu  $t9, $t8, -0x1
/* 31B8 */ lbu    $t8, 0x1($v1)
/* 31BC */ sll    $t4, $t9, 2
/* 31C0 */ andi   $t5, $t4, 0xFFF
/* 31C4 */ sll    $t6, $t5, 12
/* 31C8 */ addiu  $t9, $t8, -0x1
/* 31CC */ sll    $t4, $t9, 2
/* 31D0 */ andi   $t5, $t4, 0xFFF
/* 31D4 */ or     $t7, $t6, $at
/* 31D8 */ or     $t6, $t7, $t5
/* 31DC */ sw     $t6, 0x4($a3)
/* 31E0 */ b      .L3A94
/* 31E4 */ lw     $s1, 0x0($s5)
.L31E8:
/* 31E8 */ lw     $v0, 0x0($s2)
/* 31EC */ lui    $t9, 0xFD10
/* 31F0 */ addiu  $t4, $v1, 0x20
/* 31F4 */ addiu  $t8, $v0, 0x8
/* 31F8 */ sw     $t8, 0x0($s2)
/* 31FC */ sw     $t4, 0x4($v0)
/* 3200 */ sw     $t9, 0x0($v0)
/* 3204 */ lw     $v0, 0x0($s2)
/* 3208 */ lui    $at, 0xF510
/* 320C */ addiu  $t7, $v0, 0x8
/* 3210 */ sw     $t7, 0x0($s2)
/* 3214 */ lw     $t1, 0x2B8($sp)
/* 3218 */ andi   $t5, $t1, 0x1FF
/* 321C */ or     $t6, $t5, $at
/* 3220 */ sw     $t6, 0x0($v0)
/* 3224 */ lbu    $a0, 0x255($sp)
/* 3228 */ lbu    $a2, 0x254($sp)
/* 322C */ or     $t1, $t5, $zero
/* 3230 */ andi   $t8, $a0, 0xF
/* 3234 */ sll    $a0, $t8, 14
/* 3238 */ andi   $t4, $a2, 0xF
/* 323C */ sll    $a2, $t4, 4
/* 3240 */ or     $t5, $a0, $fp
/* 3244 */ or     $t6, $t5, $a2
/* 3248 */ sw     $t6, 0x4($v0)
/* 324C */ lw     $t0, 0x0($s2)
/* 3250 */ lui    $t9, 0xE600
/* 3254 */ addiu  $t8, $t0, 0x8
/* 3258 */ sw     $t8, 0x0($s2)
/* 325C */ sw     $zero, 0x4($t0)
/* 3260 */ sw     $t9, 0x0($t0)
/* 3264 */ lw     $t2, 0x0($s2)
/* 3268 */ lui    $t5, 0xF300
/* 326C */ lui    $at, 0x100
/* 3270 */ addiu  $t7, $t2, 0x8
/* 3274 */ sw     $t7, 0x0($s2)
/* 3278 */ sw     $t5, 0x0($t2)
/* 327C */ lbu    $t8, 0x1($v1)
/* 3280 */ lbu    $t6, 0x0($v1)
/* 3284 */ or     $t4, $a0, $at
/* 3288 */ or     $t3, $t4, $a2
/* 328C */ multu  $t6, $t8
/* 3290 */ addiu  $a0, $zero, 0x7FF
/* 3294 */ mflo   $a1
/* 3298 */ addiu  $a1, $a1, -0x1
/* 329C */ slti   $at, $a1, 0x7FF
/* 32A0 */ beqz   $at, .L32B0
/* 32A4 */ nop
/* 32A8 */ b      .L32B0
/* 32AC */ or     $a0, $a1, $zero
.L32B0:
/* 32B0 */ andi   $t9, $a0, 0xFFF
/* 32B4 */ sll    $t4, $t9, 12
/* 32B8 */ or     $t7, $t4, $fp
/* 32BC */ sw     $t7, 0x4($t2)
/* 32C0 */ lw     $v0, 0x0($s2)
/* 32C4 */ lui    $t6, 0xE700
/* 32C8 */ addiu  $t5, $v0, 0x8
/* 32CC */ sw     $t5, 0x0($s2)
/* 32D0 */ sw     $zero, 0x4($v0)
/* 32D4 */ sw     $t6, 0x0($v0)
/* 32D8 */ lw     $a2, 0x0($s2)
/* 32DC */ lui    $at, 0xF510
/* 32E0 */ addiu  $t8, $a2, 0x8
/* 32E4 */ sw     $t8, 0x0($s2)
/* 32E8 */ lbu    $t9, 0x0($v1)
/* 32EC */ sw     $t3, 0x4($a2)
/* 32F0 */ sll    $t4, $t9, 1
/* 32F4 */ addiu  $t7, $t4, 0x7
/* 32F8 */ sra    $t5, $t7, 3
/* 32FC */ andi   $t6, $t5, 0x1FF
/* 3300 */ sll    $t8, $t6, 9
/* 3304 */ or     $t9, $t8, $at
/* 3308 */ or     $t4, $t9, $t1
/* 330C */ sw     $t4, 0x0($a2)
/* 3310 */ lw     $a3, 0x0($s2)
/* 3314 */ lui    $t5, 0xF200
/* 3318 */ lui    $at, 0x100
/* 331C */ addiu  $t7, $a3, 0x8
/* 3320 */ sw     $t7, 0x0($s2)
/* 3324 */ sw     $t5, 0x0($a3)
/* 3328 */ lbu    $t6, 0x0($v1)
/* 332C */ addiu  $t8, $t6, -0x1
/* 3330 */ lbu    $t6, 0x1($v1)
/* 3334 */ sll    $t9, $t8, 2
/* 3338 */ andi   $t4, $t9, 0xFFF
/* 333C */ sll    $t7, $t4, 12
/* 3340 */ addiu  $t8, $t6, -0x1
/* 3344 */ sll    $t9, $t8, 2
/* 3348 */ andi   $t4, $t9, 0xFFF
/* 334C */ or     $t5, $t7, $at
/* 3350 */ or     $t7, $t5, $t4
/* 3354 */ sw     $t7, 0x4($a3)
/* 3358 */ b      .L3A94
/* 335C */ lw     $s1, 0x0($s5)
.L3360:
/* 3360 */ lw     $v0, 0x0($s2)
/* 3364 */ lui    $t8, 0xFD90
/* 3368 */ addiu  $t9, $v1, 0x20
/* 336C */ addiu  $t6, $v0, 0x8
/* 3370 */ sw     $t6, 0x0($s2)
/* 3374 */ sw     $t9, 0x4($v0)
/* 3378 */ sw     $t8, 0x0($v0)
/* 337C */ lw     $v0, 0x0($s2)
/* 3380 */ lui    $at, 0xF590
/* 3384 */ addiu  $t5, $v0, 0x8
/* 3388 */ sw     $t5, 0x0($s2)
/* 338C */ lw     $t1, 0x2B8($sp)
/* 3390 */ andi   $t4, $t1, 0x1FF
/* 3394 */ or     $t7, $t4, $at
/* 3398 */ sw     $t7, 0x0($v0)
/* 339C */ lbu    $a0, 0x255($sp)
/* 33A0 */ lbu    $a2, 0x254($sp)
/* 33A4 */ or     $t1, $t4, $zero
/* 33A8 */ andi   $t6, $a0, 0xF
/* 33AC */ sll    $a0, $t6, 14
/* 33B0 */ andi   $t9, $a2, 0xF
/* 33B4 */ sll    $a2, $t9, 4
/* 33B8 */ or     $t4, $a0, $fp
/* 33BC */ or     $t7, $t4, $a2
/* 33C0 */ sw     $t7, 0x4($v0)
/* 33C4 */ lw     $t0, 0x0($s2)
/* 33C8 */ lui    $t8, 0xE600
/* 33CC */ addiu  $t6, $t0, 0x8
/* 33D0 */ sw     $t6, 0x0($s2)
/* 33D4 */ sw     $zero, 0x4($t0)
/* 33D8 */ sw     $t8, 0x0($t0)
/* 33DC */ lw     $t2, 0x0($s2)
/* 33E0 */ lui    $t4, 0xF300
/* 33E4 */ lui    $at, 0x100
/* 33E8 */ addiu  $t5, $t2, 0x8
/* 33EC */ sw     $t5, 0x0($s2)
/* 33F0 */ sw     $t4, 0x0($t2)
/* 33F4 */ lbu    $t6, 0x1($v1)
/* 33F8 */ lbu    $t7, 0x0($v1)
/* 33FC */ or     $t9, $a0, $at
/* 3400 */ or     $t3, $t9, $a2
/* 3404 */ multu  $t7, $t6
/* 3408 */ addiu  $a0, $zero, 0x7FF
/* 340C */ mflo   $a1
/* 3410 */ addiu  $a1, $a1, 0x1
/* 3414 */ sra    $t8, $a1, 1
/* 3418 */ addiu  $a1, $t8, -0x1
/* 341C */ slti   $at, $a1, 0x7FF
/* 3420 */ beqz   $at, .L3430
/* 3424 */ nop
/* 3428 */ b      .L3430
/* 342C */ or     $a0, $a1, $zero
.L3430:
/* 3430 */ andi   $t9, $a0, 0xFFF
/* 3434 */ sll    $t5, $t9, 12
/* 3438 */ or     $t4, $t5, $fp
/* 343C */ sw     $t4, 0x4($t2)
/* 3440 */ lw     $v0, 0x0($s2)
/* 3444 */ lui    $t6, 0xE700
/* 3448 */ addiu  $t7, $v0, 0x8
/* 344C */ sw     $t7, 0x0($s2)
/* 3450 */ sw     $zero, 0x4($v0)
/* 3454 */ sw     $t6, 0x0($v0)
/* 3458 */ lw     $a2, 0x0($s2)
/* 345C */ lui    $at, 0xF588
/* 3460 */ addiu  $t8, $a2, 0x8
/* 3464 */ sw     $t8, 0x0($s2)
/* 3468 */ lbu    $t9, 0x0($v1)
/* 346C */ sw     $t3, 0x4($a2)
/* 3470 */ addiu  $t5, $t9, 0x7
/* 3474 */ sra    $t4, $t5, 3
/* 3478 */ andi   $t7, $t4, 0x1FF
/* 347C */ sll    $t6, $t7, 9
/* 3480 */ or     $t8, $t6, $at
/* 3484 */ or     $t9, $t8, $t1
/* 3488 */ sw     $t9, 0x0($a2)
/* 348C */ lw     $a3, 0x0($s2)
/* 3490 */ lui    $t4, 0xF200
/* 3494 */ lui    $at, 0x100
/* 3498 */ addiu  $t5, $a3, 0x8
/* 349C */ sw     $t5, 0x0($s2)
/* 34A0 */ sw     $t4, 0x0($a3)
/* 34A4 */ lbu    $t7, 0x0($v1)
/* 34A8 */ addiu  $t6, $t7, -0x1
/* 34AC */ lbu    $t7, 0x1($v1)
/* 34B0 */ sll    $t8, $t6, 2
/* 34B4 */ andi   $t9, $t8, 0xFFF
/* 34B8 */ sll    $t5, $t9, 12
/* 34BC */ addiu  $t6, $t7, -0x1
/* 34C0 */ sll    $t8, $t6, 2
/* 34C4 */ andi   $t9, $t8, 0xFFF
/* 34C8 */ or     $t4, $t5, $at
/* 34CC */ or     $t5, $t4, $t9
/* 34D0 */ sw     $t5, 0x4($a3)
/* 34D4 */ b      .L3A94
/* 34D8 */ lw     $s1, 0x0($s5)
.L34DC:
/* 34DC */ lw     $v0, 0x0($s2)
/* 34E0 */ lui    $t6, 0xFD90
/* 34E4 */ addiu  $t8, $v1, 0x20
/* 34E8 */ addiu  $t7, $v0, 0x8
/* 34EC */ sw     $t7, 0x0($s2)
/* 34F0 */ sw     $t8, 0x4($v0)
/* 34F4 */ sw     $t6, 0x0($v0)
/* 34F8 */ lw     $v0, 0x0($s2)
/* 34FC */ lui    $at, 0xF590
/* 3500 */ addiu  $t4, $v0, 0x8
/* 3504 */ sw     $t4, 0x0($s2)
/* 3508 */ lw     $t1, 0x2B8($sp)
/* 350C */ andi   $t9, $t1, 0x1FF
/* 3510 */ or     $t5, $t9, $at
/* 3514 */ sw     $t5, 0x0($v0)
/* 3518 */ lbu    $a0, 0x255($sp)
/* 351C */ lbu    $a2, 0x254($sp)
/* 3520 */ or     $t1, $t9, $zero
/* 3524 */ andi   $t7, $a0, 0xF
/* 3528 */ sll    $a0, $t7, 14
/* 352C */ andi   $t8, $a2, 0xF
/* 3530 */ sll    $a2, $t8, 4
/* 3534 */ or     $t9, $a0, $fp
/* 3538 */ or     $t5, $t9, $a2
/* 353C */ sw     $t5, 0x4($v0)
/* 3540 */ lw     $t0, 0x0($s2)
/* 3544 */ lui    $t6, 0xE600
/* 3548 */ addiu  $t7, $t0, 0x8
/* 354C */ sw     $t7, 0x0($s2)
/* 3550 */ sw     $zero, 0x4($t0)
/* 3554 */ sw     $t6, 0x0($t0)
/* 3558 */ lw     $t2, 0x0($s2)
/* 355C */ lui    $t9, 0xF300
/* 3560 */ lui    $at, 0x100
/* 3564 */ addiu  $t4, $t2, 0x8
/* 3568 */ sw     $t4, 0x0($s2)
/* 356C */ sw     $t9, 0x0($t2)
/* 3570 */ lbu    $t7, 0x1($v1)
/* 3574 */ lbu    $t5, 0x0($v1)
/* 3578 */ or     $t8, $a0, $at
/* 357C */ or     $t3, $t8, $a2
/* 3580 */ multu  $t5, $t7
/* 3584 */ addiu  $a0, $zero, 0x7FF
/* 3588 */ mflo   $a1
/* 358C */ addiu  $a1, $a1, 0x3
/* 3590 */ sra    $t6, $a1, 2
/* 3594 */ addiu  $a1, $t6, -0x1
/* 3598 */ slti   $at, $a1, 0x7FF
/* 359C */ beqz   $at, .L35AC
/* 35A0 */ nop
/* 35A4 */ b      .L35AC
/* 35A8 */ or     $a0, $a1, $zero
.L35AC:
/* 35AC */ andi   $t8, $a0, 0xFFF
/* 35B0 */ sll    $t4, $t8, 12
/* 35B4 */ or     $t9, $t4, $fp
/* 35B8 */ sw     $t9, 0x4($t2)
/* 35BC */ lw     $v0, 0x0($s2)
/* 35C0 */ lui    $t7, 0xE700
/* 35C4 */ addiu  $t5, $v0, 0x8
/* 35C8 */ sw     $t5, 0x0($s2)
/* 35CC */ sw     $zero, 0x4($v0)
/* 35D0 */ sw     $t7, 0x0($v0)
/* 35D4 */ lw     $a2, 0x0($s2)
/* 35D8 */ lui    $at, 0xF580
/* 35DC */ or     $t8, $t1, $at
/* 35E0 */ addiu  $t6, $a2, 0x8
/* 35E4 */ sw     $t6, 0x0($s2)
/* 35E8 */ sw     $t3, 0x4($a2)
/* 35EC */ sw     $t8, 0x0($a2)
/* 35F0 */ lw     $a3, 0x0($s2)
/* 35F4 */ lui    $t9, 0xF200
/* 35F8 */ lui    $at, 0x100
/* 35FC */ addiu  $t4, $a3, 0x8
/* 3600 */ sw     $t4, 0x0($s2)
/* 3604 */ sw     $t9, 0x0($a3)
/* 3608 */ lbu    $t5, 0x0($v1)
/* 360C */ addiu  $t7, $t5, -0x1
/* 3610 */ lbu    $t5, 0x1($v1)
/* 3614 */ sll    $t6, $t7, 2
/* 3618 */ andi   $t8, $t6, 0xFFF
/* 361C */ sll    $t4, $t8, 12
/* 3620 */ addiu  $t7, $t5, -0x1
/* 3624 */ sll    $t6, $t7, 2
/* 3628 */ andi   $t8, $t6, 0xFFF
/* 362C */ or     $t9, $t4, $at
/* 3630 */ or     $t4, $t9, $t8
/* 3634 */ sw     $t4, 0x4($a3)
/* 3638 */ b      .L3A94
/* 363C */ lw     $s1, 0x0($s5)
.L3640:
/* 3640 */ lw     $v0, 0x0($s2)
/* 3644 */ lui    $t7, 0xFD70
/* 3648 */ addiu  $t6, $v1, 0x20
/* 364C */ addiu  $t5, $v0, 0x8
/* 3650 */ sw     $t5, 0x0($s2)
/* 3654 */ sw     $t6, 0x4($v0)
/* 3658 */ sw     $t7, 0x0($v0)
/* 365C */ lw     $v0, 0x0($s2)
/* 3660 */ lui    $at, 0xF570
/* 3664 */ addiu  $t9, $v0, 0x8
/* 3668 */ sw     $t9, 0x0($s2)
/* 366C */ lw     $t1, 0x2B8($sp)
/* 3670 */ andi   $t8, $t1, 0x1FF
/* 3674 */ or     $t4, $t8, $at
/* 3678 */ sw     $t4, 0x0($v0)
/* 367C */ lbu    $a0, 0x255($sp)
/* 3680 */ lbu    $a2, 0x254($sp)
/* 3684 */ or     $t1, $t8, $zero
/* 3688 */ andi   $t5, $a0, 0xF
/* 368C */ sll    $a0, $t5, 14
/* 3690 */ andi   $t6, $a2, 0xF
/* 3694 */ sll    $a2, $t6, 4
/* 3698 */ or     $t8, $a0, $fp
/* 369C */ or     $t4, $t8, $a2
/* 36A0 */ sw     $t4, 0x4($v0)
/* 36A4 */ lw     $t0, 0x0($s2)
/* 36A8 */ lui    $t7, 0xE600
/* 36AC */ addiu  $t5, $t0, 0x8
/* 36B0 */ sw     $t5, 0x0($s2)
/* 36B4 */ sw     $zero, 0x4($t0)
/* 36B8 */ sw     $t7, 0x0($t0)
/* 36BC */ lw     $t2, 0x0($s2)
/* 36C0 */ lui    $t8, 0xF300
/* 36C4 */ lui    $at, 0x100
/* 36C8 */ addiu  $t9, $t2, 0x8
/* 36CC */ sw     $t9, 0x0($s2)
/* 36D0 */ sw     $t8, 0x0($t2)
/* 36D4 */ lbu    $t5, 0x1($v1)
/* 36D8 */ lbu    $t4, 0x0($v1)
/* 36DC */ or     $t6, $a0, $at
/* 36E0 */ or     $t3, $t6, $a2
/* 36E4 */ multu  $t4, $t5
/* 36E8 */ addiu  $a0, $zero, 0x7FF
/* 36EC */ mflo   $a1
/* 36F0 */ addiu  $a1, $a1, -0x1
/* 36F4 */ slti   $at, $a1, 0x7FF
/* 36F8 */ beqz   $at, .L3708
/* 36FC */ nop
/* 3700 */ b      .L3708
/* 3704 */ or     $a0, $a1, $zero
.L3708:
/* 3708 */ andi   $t7, $a0, 0xFFF
/* 370C */ sll    $t6, $t7, 12
/* 3710 */ or     $t9, $t6, $fp
/* 3714 */ sw     $t9, 0x4($t2)
/* 3718 */ lw     $v0, 0x0($s2)
/* 371C */ lui    $t4, 0xE700
/* 3720 */ addiu  $t8, $v0, 0x8
/* 3724 */ sw     $t8, 0x0($s2)
/* 3728 */ sw     $zero, 0x4($v0)
/* 372C */ sw     $t4, 0x0($v0)
/* 3730 */ lw     $a2, 0x0($s2)
/* 3734 */ lui    $at, 0xF570
/* 3738 */ addiu  $t5, $a2, 0x8
/* 373C */ sw     $t5, 0x0($s2)
/* 3740 */ lbu    $t7, 0x0($v1)
/* 3744 */ sw     $t3, 0x4($a2)
/* 3748 */ sll    $t6, $t7, 1
/* 374C */ addiu  $t9, $t6, 0x7
/* 3750 */ sra    $t8, $t9, 3
/* 3754 */ andi   $t4, $t8, 0x1FF
/* 3758 */ sll    $t5, $t4, 9
/* 375C */ or     $t7, $t5, $at
/* 3760 */ or     $t6, $t7, $t1
/* 3764 */ sw     $t6, 0x0($a2)
/* 3768 */ lw     $a3, 0x0($s2)
/* 376C */ lui    $t8, 0xF200
/* 3770 */ lui    $at, 0x100
/* 3774 */ addiu  $t9, $a3, 0x8
/* 3778 */ sw     $t9, 0x0($s2)
/* 377C */ sw     $t8, 0x0($a3)
/* 3780 */ lbu    $t4, 0x0($v1)
/* 3784 */ addiu  $t5, $t4, -0x1
/* 3788 */ lbu    $t4, 0x1($v1)
/* 378C */ sll    $t7, $t5, 2
/* 3790 */ andi   $t6, $t7, 0xFFF
/* 3794 */ sll    $t9, $t6, 12
/* 3798 */ addiu  $t5, $t4, -0x1
/* 379C */ sll    $t7, $t5, 2
/* 37A0 */ andi   $t6, $t7, 0xFFF
/* 37A4 */ or     $t8, $t9, $at
/* 37A8 */ or     $t9, $t8, $t6
/* 37AC */ sw     $t9, 0x4($a3)
/* 37B0 */ b      .L3A94
/* 37B4 */ lw     $s1, 0x0($s5)
.L37B8:
/* 37B8 */ lw     $v0, 0x0($s2)
/* 37BC */ lui    $t5, 0xFD70
/* 37C0 */ addiu  $t7, $v1, 0x20
/* 37C4 */ addiu  $t4, $v0, 0x8
/* 37C8 */ sw     $t4, 0x0($s2)
/* 37CC */ sw     $t7, 0x4($v0)
/* 37D0 */ sw     $t5, 0x0($v0)
/* 37D4 */ lw     $v0, 0x0($s2)
/* 37D8 */ lui    $at, 0xF570
/* 37DC */ addiu  $t8, $v0, 0x8
/* 37E0 */ sw     $t8, 0x0($s2)
/* 37E4 */ lw     $t1, 0x2B8($sp)
/* 37E8 */ andi   $t6, $t1, 0x1FF
/* 37EC */ or     $t9, $t6, $at
/* 37F0 */ sw     $t9, 0x0($v0)
/* 37F4 */ lbu    $a0, 0x255($sp)
/* 37F8 */ lbu    $a2, 0x254($sp)
/* 37FC */ or     $t1, $t6, $zero
/* 3800 */ andi   $t4, $a0, 0xF
/* 3804 */ sll    $a0, $t4, 14
/* 3808 */ andi   $t7, $a2, 0xF
/* 380C */ sll    $a2, $t7, 4
/* 3810 */ or     $t6, $a0, $fp
/* 3814 */ or     $t9, $t6, $a2
/* 3818 */ sw     $t9, 0x4($v0)
/* 381C */ lw     $t0, 0x0($s2)
/* 3820 */ lui    $t5, 0xE600
/* 3824 */ addiu  $t4, $t0, 0x8
/* 3828 */ sw     $t4, 0x0($s2)
/* 382C */ sw     $zero, 0x4($t0)
/* 3830 */ sw     $t5, 0x0($t0)
/* 3834 */ lw     $t2, 0x0($s2)
/* 3838 */ lui    $t6, 0xF300
/* 383C */ lui    $at, 0x100
/* 3840 */ addiu  $t8, $t2, 0x8
/* 3844 */ sw     $t8, 0x0($s2)
/* 3848 */ sw     $t6, 0x0($t2)
/* 384C */ lbu    $t4, 0x1($v1)
/* 3850 */ lbu    $t9, 0x0($v1)
/* 3854 */ or     $t7, $a0, $at
/* 3858 */ or     $t3, $t7, $a2
/* 385C */ multu  $t9, $t4
/* 3860 */ addiu  $a0, $zero, 0x7FF
/* 3864 */ mflo   $a1
/* 3868 */ addiu  $a1, $a1, 0x1
/* 386C */ sra    $t5, $a1, 1
/* 3870 */ addiu  $a1, $t5, -0x1
/* 3874 */ slti   $at, $a1, 0x7FF
/* 3878 */ beqz   $at, .L3888
/* 387C */ nop
/* 3880 */ b      .L3888
/* 3884 */ or     $a0, $a1, $zero
.L3888:
/* 3888 */ andi   $t7, $a0, 0xFFF
/* 388C */ sll    $t8, $t7, 12
/* 3890 */ or     $t6, $t8, $fp
/* 3894 */ sw     $t6, 0x4($t2)
/* 3898 */ lw     $v0, 0x0($s2)
/* 389C */ lui    $t4, 0xE700
/* 38A0 */ addiu  $t9, $v0, 0x8
/* 38A4 */ sw     $t9, 0x0($s2)
/* 38A8 */ sw     $zero, 0x4($v0)
/* 38AC */ sw     $t4, 0x0($v0)
/* 38B0 */ lw     $a2, 0x0($s2)
/* 38B4 */ lui    $at, 0xF568
/* 38B8 */ addiu  $t5, $a2, 0x8
/* 38BC */ sw     $t5, 0x0($s2)
/* 38C0 */ lbu    $t7, 0x0($v1)
/* 38C4 */ sw     $t3, 0x4($a2)
/* 38C8 */ addiu  $t8, $t7, 0x7
/* 38CC */ sra    $t6, $t8, 3
/* 38D0 */ andi   $t9, $t6, 0x1FF
/* 38D4 */ sll    $t4, $t9, 9
/* 38D8 */ or     $t5, $t4, $at
/* 38DC */ or     $t7, $t5, $t1
/* 38E0 */ sw     $t7, 0x0($a2)
/* 38E4 */ lw     $a3, 0x0($s2)
/* 38E8 */ lui    $t6, 0xF200
/* 38EC */ lui    $at, 0x100
/* 38F0 */ addiu  $t8, $a3, 0x8
/* 38F4 */ sw     $t8, 0x0($s2)
/* 38F8 */ sw     $t6, 0x0($a3)
/* 38FC */ lbu    $t9, 0x0($v1)
/* 3900 */ addiu  $t4, $t9, -0x1
/* 3904 */ lbu    $t9, 0x1($v1)
/* 3908 */ sll    $t5, $t4, 2
/* 390C */ andi   $t7, $t5, 0xFFF
/* 3910 */ sll    $t8, $t7, 12
/* 3914 */ addiu  $t4, $t9, -0x1
/* 3918 */ sll    $t5, $t4, 2
/* 391C */ andi   $t7, $t5, 0xFFF
/* 3920 */ or     $t6, $t8, $at
/* 3924 */ or     $t8, $t6, $t7
/* 3928 */ sw     $t8, 0x4($a3)
/* 392C */ b      .L3A94
/* 3930 */ lw     $s1, 0x0($s5)
.L3934:
/* 3934 */ lw     $v0, 0x0($s2)
/* 3938 */ lui    $t4, 0xFD70
/* 393C */ addiu  $t5, $v1, 0x20
/* 3940 */ addiu  $t9, $v0, 0x8
/* 3944 */ sw     $t9, 0x0($s2)
/* 3948 */ sw     $t5, 0x4($v0)
/* 394C */ sw     $t4, 0x0($v0)
/* 3950 */ lw     $v0, 0x0($s2)
/* 3954 */ lui    $at, 0xF570
/* 3958 */ addiu  $t6, $v0, 0x8
/* 395C */ sw     $t6, 0x0($s2)
/* 3960 */ lw     $t1, 0x2B8($sp)
/* 3964 */ andi   $t7, $t1, 0x1FF
/* 3968 */ or     $t8, $t7, $at
/* 396C */ sw     $t8, 0x0($v0)
/* 3970 */ lbu    $a0, 0x255($sp)
/* 3974 */ lbu    $a2, 0x254($sp)
/* 3978 */ or     $t1, $t7, $zero
/* 397C */ andi   $t9, $a0, 0xF
/* 3980 */ sll    $a0, $t9, 14
/* 3984 */ andi   $t5, $a2, 0xF
/* 3988 */ sll    $a2, $t5, 4
/* 398C */ or     $t7, $a0, $fp
/* 3990 */ or     $t8, $t7, $a2
/* 3994 */ sw     $t8, 0x4($v0)
/* 3998 */ lw     $t0, 0x0($s2)
/* 399C */ lui    $t4, 0xE600
/* 39A0 */ addiu  $t9, $t0, 0x8
/* 39A4 */ sw     $t9, 0x0($s2)
/* 39A8 */ sw     $zero, 0x4($t0)
/* 39AC */ sw     $t4, 0x0($t0)
/* 39B0 */ lw     $t2, 0x0($s2)
/* 39B4 */ lui    $t7, 0xF300
/* 39B8 */ lui    $at, 0x100
/* 39BC */ addiu  $t6, $t2, 0x8
/* 39C0 */ sw     $t6, 0x0($s2)
/* 39C4 */ sw     $t7, 0x0($t2)
/* 39C8 */ lbu    $t9, 0x1($v1)
/* 39CC */ lbu    $t8, 0x0($v1)
/* 39D0 */ or     $t5, $a0, $at
/* 39D4 */ or     $t3, $t5, $a2
/* 39D8 */ multu  $t8, $t9
/* 39DC */ addiu  $a0, $zero, 0x7FF
/* 39E0 */ mflo   $a1
/* 39E4 */ addiu  $a1, $a1, 0x3
/* 39E8 */ sra    $t4, $a1, 2
/* 39EC */ addiu  $a1, $t4, -0x1
/* 39F0 */ slti   $at, $a1, 0x7FF
/* 39F4 */ beqz   $at, .L3A04
/* 39F8 */ nop
/* 39FC */ b      .L3A04
/* 3A00 */ or     $a0, $a1, $zero
.L3A04:
/* 3A04 */ andi   $t5, $a0, 0xFFF
/* 3A08 */ sll    $t6, $t5, 12
/* 3A0C */ or     $t7, $t6, $fp
/* 3A10 */ sw     $t7, 0x4($t2)
/* 3A14 */ lw     $v0, 0x0($s2)
/* 3A18 */ lui    $t9, 0xE700
/* 3A1C */ addiu  $t8, $v0, 0x8
/* 3A20 */ sw     $t8, 0x0($s2)
/* 3A24 */ sw     $zero, 0x4($v0)
/* 3A28 */ sw     $t9, 0x0($v0)
/* 3A2C */ lw     $a2, 0x0($s2)
/* 3A30 */ lui    $at, 0xF560
/* 3A34 */ or     $t5, $t1, $at
/* 3A38 */ addiu  $t4, $a2, 0x8
/* 3A3C */ sw     $t4, 0x0($s2)
/* 3A40 */ sw     $t3, 0x4($a2)
/* 3A44 */ sw     $t5, 0x0($a2)
/* 3A48 */ lw     $a3, 0x0($s2)
/* 3A4C */ lui    $t7, 0xF200
/* 3A50 */ lui    $at, 0x100
/* 3A54 */ addiu  $t6, $a3, 0x8
/* 3A58 */ sw     $t6, 0x0($s2)
/* 3A5C */ sw     $t7, 0x0($a3)
/* 3A60 */ lbu    $t8, 0x0($v1)
/* 3A64 */ addiu  $t9, $t8, -0x1
/* 3A68 */ lbu    $t8, 0x1($v1)
/* 3A6C */ sll    $t4, $t9, 2
/* 3A70 */ andi   $t5, $t4, 0xFFF
/* 3A74 */ sll    $t6, $t5, 12
/* 3A78 */ addiu  $t9, $t8, -0x1
/* 3A7C */ sll    $t4, $t9, 2
/* 3A80 */ andi   $t5, $t4, 0xFFF
/* 3A84 */ or     $t7, $t6, $at
/* 3A88 */ or     $t6, $t7, $t5
/* 3A8C */ sw     $t6, 0x4($a3)
.L3A90:
/* 3A90 */ lw     $s1, 0x0($s5)
.L3A94:
/* 3A94 */ b      .L3B1C
/* 3A98 */ lw     $v1, 0xA4($s1)
.L3A9C:
/* 3A9C */ bgez   $t8, .L3AE0
/* 3AA0 */ sll    $t7, $v1, 5
/* 3AA4 */ lw     $v0, 0x0($s2)
/* 3AA8 */ lui    $t9, 0xFC62
/* 3AAC */ lui    $t4, 0xFF0F
/* 3AB0 */ ori    $t4, $t4, 0xFFFF
/* 3AB4 */ ori    $t9, $t9, 0x6803
/* 3AB8 */ sw     $t9, 0x0($v0)
/* 3ABC */ sw     $t4, 0x4($v0)
/* 3AC0 */ lw     $t9, GOT_dlSetCombine($gp)
/* 3AC4 */ or     $a0, $s2, $zero
/* 3AC8 */ jalr   $t9
/* 3ACC */ nop
/* 3AD0 */ lw     $s1, 0x0($s5)
/* 3AD4 */ lw     $gp, 0x4C($sp)
/* 3AD8 */ b      .L3B1C
/* 3ADC */ lw     $v1, 0xA4($s1)
.L3AE0:
/* 3AE0 */ bgez   $t7, .L3B1C
/* 3AE4 */ lui    $t5, 0xFC12
/* 3AE8 */ lw     $v0, 0x0($s2)
/* 3AEC */ lui    $t6, 0xFF0F
/* 3AF0 */ ori    $t6, $t6, 0xFFFF
/* 3AF4 */ ori    $t5, $t5, 0x1803
/* 3AF8 */ sw     $t5, 0x0($v0)
/* 3AFC */ sw     $t6, 0x4($v0)
/* 3B00 */ lw     $t9, GOT_dlSetCombine($gp)
/* 3B04 */ or     $a0, $s2, $zero
/* 3B08 */ jalr   $t9
/* 3B0C */ nop
/* 3B10 */ lw     $s1, 0x0($s5)
/* 3B14 */ lw     $gp, 0x4C($sp)
/* 3B18 */ lw     $v1, 0xA4($s1)
.L3B1C:
/* 3B1C */ lui    $at, 0x500
/* 3B20 */ and    $t8, $v1, $at
/* 3B24 */ beqz   $t8, .L452C
/* 3B28 */ nop
/* 3B2C */ lbu    $t9, 0x13E($s1)
/* 3B30 */ andi   $t4, $v1, 0x400
/* 3B34 */ lbu    $a0, 0x256($sp)
/* 3B38 */ bnez   $t9, .L3B48
/* 3B3C */ lw     $s0, 0x2C0($sp)
/* 3B40 */ beqz   $t4, .L452C
/* 3B44 */ nop
.L3B48:
/* 3B48 */ lw     $a1, 0x98($s1)
/* 3B4C */ blez   $a0, .L3B90
/* 3B50 */ or     $v0, $zero, $zero
/* 3B54 */ andi   $a2, $a0, 0x3
/* 3B58 */ beqz   $a2, .L3B78
/* 3B5C */ or     $v1, $a2, $zero
/* 3B60 */ or     $v1, $a2, $zero
.L3B64:
/* 3B64 */ addiu  $v0, $v0, 0x1
/* 3B68 */ bne    $v1, $v0, .L3B64
/* 3B6C */ lw     $a1, 0x14($a1)
/* 3B70 */ beql   $v0, $a0, .L3B94
/* 3B74 */ sltiu  $at, $s0, 0x7
.L3B78:
/* 3B78 */ lw     $a1, 0x14($a1)
/* 3B7C */ addiu  $v0, $v0, 0x4
/* 3B80 */ lw     $a1, 0x14($a1)
/* 3B84 */ lw     $a1, 0x14($a1)
/* 3B88 */ bne    $v0, $a0, .L3B78
/* 3B8C */ lw     $a1, 0x14($a1)
.L3B90:
/* 3B90 */ sltiu  $at, $s0, 0x7
.L3B94:
/* 3B94 */ beqz   $at, .L4500
/* 3B98 */ or     $a0, $s2, $zero
/* 3B9C */ lw     $at, GOT_ro($gp)
/* 3BA0 */ sll    $t7, $s0, 2
/* 3BA4 */ addu   $at, $at, $t7
/* 3BA8 */ lw     $t7, %lo(jtbl_90)($at)
/* 3BAC */ addu   $t7, $t7, $gp
/* 3BB0 */ jr     $t7
/* 3BB4 */ nop
.L3BB8:
/* 3BB8 */ lw     $v0, 0x0($s2)
/* 3BBC */ lui    $t6, 0xFD18
/* 3BC0 */ addiu  $t8, $a1, 0x20
/* 3BC4 */ addiu  $t5, $v0, 0x8
/* 3BC8 */ sw     $t5, 0x0($s2)
/* 3BCC */ sw     $t8, 0x4($v0)
/* 3BD0 */ sw     $t6, 0x0($v0)
/* 3BD4 */ lw     $v0, 0x0($s2)
/* 3BD8 */ lui    $t4, 0xF518
/* 3BDC */ addiu  $t9, $v0, 0x8
/* 3BE0 */ sw     $t9, 0x0($s2)
/* 3BE4 */ sw     $t4, 0x0($v0)
/* 3BE8 */ lbu    $a0, 0x255($sp)
/* 3BEC */ lbu    $a2, 0x254($sp)
/* 3BF0 */ andi   $t7, $a0, 0xF
/* 3BF4 */ sll    $a0, $t7, 14
/* 3BF8 */ andi   $t6, $a2, 0xF
/* 3BFC */ sll    $a2, $t6, 4
/* 3C00 */ or     $t9, $a0, $fp
/* 3C04 */ or     $t4, $t9, $a2
/* 3C08 */ sw     $t4, 0x4($v0)
/* 3C0C */ lw     $t0, 0x0($s2)
/* 3C10 */ lui    $t5, 0xE600
/* 3C14 */ addiu  $t7, $t0, 0x8
/* 3C18 */ sw     $t7, 0x0($s2)
/* 3C1C */ sw     $zero, 0x4($t0)
/* 3C20 */ sw     $t5, 0x0($t0)
/* 3C24 */ lw     $v0, 0x0($s2)
/* 3C28 */ lui    $t8, 0xF300
/* 3C2C */ or     $t2, $a0, $a2
/* 3C30 */ addiu  $t6, $v0, 0x8
/* 3C34 */ sw     $t6, 0x0($s2)
/* 3C38 */ sw     $t8, 0x0($v0)
/* 3C3C */ lbu    $t4, 0x1($a1)
/* 3C40 */ lbu    $t9, 0x0($a1)
/* 3C44 */ or     $t1, $v0, $zero
/* 3C48 */ addiu  $a0, $zero, 0x7FF
/* 3C4C */ multu  $t9, $t4
/* 3C50 */ mflo   $v0
/* 3C54 */ addiu  $v0, $v0, -0x1
/* 3C58 */ slti   $at, $v0, 0x7FF
/* 3C5C */ beqz   $at, .L3C6C
/* 3C60 */ nop
/* 3C64 */ b      .L3C6C
/* 3C68 */ or     $a0, $v0, $zero
.L3C6C:
/* 3C6C */ andi   $t7, $a0, 0xFFF
/* 3C70 */ sll    $t5, $t7, 12
/* 3C74 */ or     $t6, $t5, $fp
/* 3C78 */ sw     $t6, 0x4($t1)
/* 3C7C */ lw     $v0, 0x0($s2)
/* 3C80 */ lui    $t9, 0xE700
/* 3C84 */ addiu  $t8, $v0, 0x8
/* 3C88 */ sw     $t8, 0x0($s2)
/* 3C8C */ sw     $zero, 0x4($v0)
/* 3C90 */ sw     $t9, 0x0($v0)
/* 3C94 */ lw     $a2, 0x0($s2)
/* 3C98 */ lui    $at, 0xF518
/* 3C9C */ addiu  $t4, $a2, 0x8
/* 3CA0 */ sw     $t4, 0x0($s2)
/* 3CA4 */ lbu    $t7, 0x0($a1)
/* 3CA8 */ sw     $t2, 0x4($a2)
/* 3CAC */ sll    $t5, $t7, 1
/* 3CB0 */ addiu  $t6, $t5, 0x7
/* 3CB4 */ sra    $t8, $t6, 3
/* 3CB8 */ andi   $t9, $t8, 0x1FF
/* 3CBC */ sll    $t4, $t9, 9
/* 3CC0 */ or     $t7, $t4, $at
/* 3CC4 */ sw     $t7, 0x0($a2)
/* 3CC8 */ lw     $a3, 0x0($s2)
/* 3CCC */ lui    $t6, 0xF200
/* 3CD0 */ addiu  $t5, $a3, 0x8
/* 3CD4 */ sw     $t5, 0x0($s2)
/* 3CD8 */ sw     $t6, 0x0($a3)
/* 3CDC */ lbu    $t8, 0x0($a1)
/* 3CE0 */ lbu    $t6, 0x1($a1)
/* 3CE4 */ addiu  $t9, $t8, -0x1
/* 3CE8 */ sll    $t4, $t9, 2
/* 3CEC */ andi   $t7, $t4, 0xFFF
/* 3CF0 */ addiu  $t8, $t6, -0x1
/* 3CF4 */ sll    $t9, $t8, 2
/* 3CF8 */ andi   $t4, $t9, 0xFFF
/* 3CFC */ sll    $t5, $t7, 12
/* 3D00 */ or     $t7, $t5, $t4
/* 3D04 */ sw     $t7, 0x4($a3)
/* 3D08 */ b      .L452C
/* 3D0C */ lw     $s1, 0x0($s5)
.L3D10:
/* 3D10 */ lw     $v0, 0x0($s2)
/* 3D14 */ lui    $t8, 0xFD10
/* 3D18 */ addiu  $t9, $a1, 0x20
/* 3D1C */ addiu  $t6, $v0, 0x8
/* 3D20 */ sw     $t6, 0x0($s2)
/* 3D24 */ sw     $t9, 0x4($v0)
/* 3D28 */ sw     $t8, 0x0($v0)
/* 3D2C */ lw     $v0, 0x0($s2)
/* 3D30 */ lui    $t4, 0xF510
/* 3D34 */ addiu  $t5, $v0, 0x8
/* 3D38 */ sw     $t5, 0x0($s2)
/* 3D3C */ sw     $t4, 0x0($v0)
/* 3D40 */ lbu    $a0, 0x255($sp)
/* 3D44 */ lbu    $a2, 0x254($sp)
/* 3D48 */ andi   $t7, $a0, 0xF
/* 3D4C */ sll    $a0, $t7, 14
/* 3D50 */ andi   $t8, $a2, 0xF
/* 3D54 */ sll    $a2, $t8, 4
/* 3D58 */ or     $t5, $a0, $fp
/* 3D5C */ or     $t4, $t5, $a2
/* 3D60 */ sw     $t4, 0x4($v0)
/* 3D64 */ lw     $t0, 0x0($s2)
/* 3D68 */ lui    $t6, 0xE600
/* 3D6C */ addiu  $t7, $t0, 0x8
/* 3D70 */ sw     $t7, 0x0($s2)
/* 3D74 */ sw     $zero, 0x4($t0)
/* 3D78 */ sw     $t6, 0x0($t0)
/* 3D7C */ lw     $v0, 0x0($s2)
/* 3D80 */ lui    $t9, 0xF300
/* 3D84 */ or     $t2, $a0, $a2
/* 3D88 */ addiu  $t8, $v0, 0x8
/* 3D8C */ sw     $t8, 0x0($s2)
/* 3D90 */ sw     $t9, 0x0($v0)
/* 3D94 */ lbu    $t4, 0x1($a1)
/* 3D98 */ lbu    $t5, 0x0($a1)
/* 3D9C */ or     $t1, $v0, $zero
/* 3DA0 */ addiu  $a0, $zero, 0x7FF
/* 3DA4 */ multu  $t5, $t4
/* 3DA8 */ mflo   $v0
/* 3DAC */ addiu  $v0, $v0, -0x1
/* 3DB0 */ slti   $at, $v0, 0x7FF
/* 3DB4 */ beqz   $at, .L3DC4
/* 3DB8 */ nop
/* 3DBC */ b      .L3DC4
/* 3DC0 */ or     $a0, $v0, $zero
.L3DC4:
/* 3DC4 */ andi   $t7, $a0, 0xFFF
/* 3DC8 */ sll    $t6, $t7, 12
/* 3DCC */ or     $t8, $t6, $fp
/* 3DD0 */ sw     $t8, 0x4($t1)
/* 3DD4 */ lw     $v0, 0x0($s2)
/* 3DD8 */ lui    $t5, 0xE700
/* 3DDC */ addiu  $t9, $v0, 0x8
/* 3DE0 */ sw     $t9, 0x0($s2)
/* 3DE4 */ sw     $zero, 0x4($v0)
/* 3DE8 */ sw     $t5, 0x0($v0)
/* 3DEC */ lw     $a2, 0x0($s2)
/* 3DF0 */ lui    $at, 0xF510
/* 3DF4 */ addiu  $t4, $a2, 0x8
/* 3DF8 */ sw     $t4, 0x0($s2)
/* 3DFC */ lbu    $t7, 0x0($a1)
/* 3E00 */ sw     $t2, 0x4($a2)
/* 3E04 */ sll    $t6, $t7, 1
/* 3E08 */ addiu  $t8, $t6, 0x7
/* 3E0C */ sra    $t9, $t8, 3
/* 3E10 */ andi   $t5, $t9, 0x1FF
/* 3E14 */ sll    $t4, $t5, 9
/* 3E18 */ or     $t7, $t4, $at
/* 3E1C */ sw     $t7, 0x0($a2)
/* 3E20 */ lw     $a3, 0x0($s2)
/* 3E24 */ lui    $t8, 0xF200
/* 3E28 */ addiu  $t6, $a3, 0x8
/* 3E2C */ sw     $t6, 0x0($s2)
/* 3E30 */ sw     $t8, 0x0($a3)
/* 3E34 */ lbu    $t9, 0x0($a1)
/* 3E38 */ lbu    $t8, 0x1($a1)
/* 3E3C */ addiu  $t5, $t9, -0x1
/* 3E40 */ sll    $t4, $t5, 2
/* 3E44 */ andi   $t7, $t4, 0xFFF
/* 3E48 */ addiu  $t9, $t8, -0x1
/* 3E4C */ sll    $t5, $t9, 2
/* 3E50 */ andi   $t4, $t5, 0xFFF
/* 3E54 */ sll    $t6, $t7, 12
/* 3E58 */ or     $t7, $t6, $t4
/* 3E5C */ sw     $t7, 0x4($a3)
/* 3E60 */ b      .L452C
/* 3E64 */ lw     $s1, 0x0($s5)
.L3E68:
/* 3E68 */ lw     $v0, 0x0($s2)
/* 3E6C */ lui    $t9, 0xFD90
/* 3E70 */ addiu  $t5, $a1, 0x20
/* 3E74 */ addiu  $t8, $v0, 0x8
/* 3E78 */ sw     $t8, 0x0($s2)
/* 3E7C */ sw     $t5, 0x4($v0)
/* 3E80 */ sw     $t9, 0x0($v0)
/* 3E84 */ lw     $v0, 0x0($s2)
/* 3E88 */ lui    $t4, 0xF590
/* 3E8C */ addiu  $t6, $v0, 0x8
/* 3E90 */ sw     $t6, 0x0($s2)
/* 3E94 */ sw     $t4, 0x0($v0)
/* 3E98 */ lbu    $a0, 0x255($sp)
/* 3E9C */ lbu    $a2, 0x254($sp)
/* 3EA0 */ andi   $t7, $a0, 0xF
/* 3EA4 */ sll    $a0, $t7, 14
/* 3EA8 */ andi   $t9, $a2, 0xF
/* 3EAC */ sll    $a2, $t9, 4
/* 3EB0 */ or     $t6, $a0, $fp
/* 3EB4 */ or     $t4, $t6, $a2
/* 3EB8 */ sw     $t4, 0x4($v0)
/* 3EBC */ lw     $t0, 0x0($s2)
/* 3EC0 */ lui    $t8, 0xE600
/* 3EC4 */ addiu  $t7, $t0, 0x8
/* 3EC8 */ sw     $t7, 0x0($s2)
/* 3ECC */ sw     $zero, 0x4($t0)
/* 3ED0 */ sw     $t8, 0x0($t0)
/* 3ED4 */ lw     $v0, 0x0($s2)
/* 3ED8 */ lui    $t5, 0xF300
/* 3EDC */ or     $t2, $a0, $a2
/* 3EE0 */ addiu  $t9, $v0, 0x8
/* 3EE4 */ sw     $t9, 0x0($s2)
/* 3EE8 */ sw     $t5, 0x0($v0)
/* 3EEC */ lbu    $t4, 0x1($a1)
/* 3EF0 */ lbu    $t6, 0x0($a1)
/* 3EF4 */ or     $t1, $v0, $zero
/* 3EF8 */ addiu  $a0, $zero, 0x7FF
/* 3EFC */ multu  $t6, $t4
/* 3F00 */ mflo   $v0
/* 3F04 */ addiu  $v0, $v0, 0x1
/* 3F08 */ sra    $t7, $v0, 1
/* 3F0C */ addiu  $v0, $t7, -0x1
/* 3F10 */ slti   $at, $v0, 0x7FF
/* 3F14 */ beqz   $at, .L3F24
/* 3F18 */ nop
/* 3F1C */ b      .L3F24
/* 3F20 */ or     $a0, $v0, $zero
.L3F24:
/* 3F24 */ andi   $t8, $a0, 0xFFF
/* 3F28 */ sll    $t9, $t8, 12
/* 3F2C */ or     $t5, $t9, $fp
/* 3F30 */ sw     $t5, 0x4($t1)
/* 3F34 */ lw     $v0, 0x0($s2)
/* 3F38 */ lui    $t4, 0xE700
/* 3F3C */ addiu  $t6, $v0, 0x8
/* 3F40 */ sw     $t6, 0x0($s2)
/* 3F44 */ sw     $zero, 0x4($v0)
/* 3F48 */ sw     $t4, 0x0($v0)
/* 3F4C */ lw     $a2, 0x0($s2)
/* 3F50 */ lui    $at, 0xF588
/* 3F54 */ addiu  $t7, $a2, 0x8
/* 3F58 */ sw     $t7, 0x0($s2)
/* 3F5C */ lbu    $t8, 0x0($a1)
/* 3F60 */ sw     $t2, 0x4($a2)
/* 3F64 */ addiu  $t9, $t8, 0x7
/* 3F68 */ sra    $t5, $t9, 3
/* 3F6C */ andi   $t6, $t5, 0x1FF
/* 3F70 */ sll    $t4, $t6, 9
/* 3F74 */ or     $t7, $t4, $at
/* 3F78 */ sw     $t7, 0x0($a2)
/* 3F7C */ lw     $a3, 0x0($s2)
/* 3F80 */ lui    $t9, 0xF200
/* 3F84 */ addiu  $t8, $a3, 0x8
/* 3F88 */ sw     $t8, 0x0($s2)
/* 3F8C */ sw     $t9, 0x0($a3)
/* 3F90 */ lbu    $t5, 0x0($a1)
/* 3F94 */ lbu    $t9, 0x1($a1)
/* 3F98 */ addiu  $t6, $t5, -0x1
/* 3F9C */ sll    $t4, $t6, 2
/* 3FA0 */ andi   $t7, $t4, 0xFFF
/* 3FA4 */ addiu  $t5, $t9, -0x1
/* 3FA8 */ sll    $t6, $t5, 2
/* 3FAC */ andi   $t4, $t6, 0xFFF
/* 3FB0 */ sll    $t8, $t7, 12
/* 3FB4 */ or     $t7, $t8, $t4
/* 3FB8 */ sw     $t7, 0x4($a3)
/* 3FBC */ b      .L452C
/* 3FC0 */ lw     $s1, 0x0($s5)
.L3FC4:
/* 3FC4 */ lw     $v0, 0x0($s2)
/* 3FC8 */ lui    $t5, 0xFD90
/* 3FCC */ addiu  $t6, $a1, 0x20
/* 3FD0 */ addiu  $t9, $v0, 0x8
/* 3FD4 */ sw     $t9, 0x0($s2)
/* 3FD8 */ sw     $t6, 0x4($v0)
/* 3FDC */ sw     $t5, 0x0($v0)
/* 3FE0 */ lw     $v0, 0x0($s2)
/* 3FE4 */ lui    $t4, 0xF590
/* 3FE8 */ addiu  $t8, $v0, 0x8
/* 3FEC */ sw     $t8, 0x0($s2)
/* 3FF0 */ sw     $t4, 0x0($v0)
/* 3FF4 */ lbu    $a0, 0x255($sp)
/* 3FF8 */ lbu    $a2, 0x254($sp)
/* 3FFC */ andi   $t7, $a0, 0xF
/* 4000 */ sll    $a0, $t7, 14
/* 4004 */ andi   $t5, $a2, 0xF
/* 4008 */ sll    $a2, $t5, 4
/* 400C */ or     $t8, $a0, $fp
/* 4010 */ or     $t4, $t8, $a2
/* 4014 */ sw     $t4, 0x4($v0)
/* 4018 */ lw     $t0, 0x0($s2)
/* 401C */ lui    $t9, 0xE600
/* 4020 */ addiu  $t7, $t0, 0x8
/* 4024 */ sw     $t7, 0x0($s2)
/* 4028 */ sw     $zero, 0x4($t0)
/* 402C */ sw     $t9, 0x0($t0)
/* 4030 */ lw     $v0, 0x0($s2)
/* 4034 */ lui    $t6, 0xF300
/* 4038 */ or     $t2, $a0, $a2
/* 403C */ addiu  $t5, $v0, 0x8
/* 4040 */ sw     $t5, 0x0($s2)
/* 4044 */ sw     $t6, 0x0($v0)
/* 4048 */ lbu    $t4, 0x1($a1)
/* 404C */ lbu    $t8, 0x0($a1)
/* 4050 */ or     $t1, $v0, $zero
/* 4054 */ addiu  $a0, $zero, 0x7FF
/* 4058 */ multu  $t8, $t4
/* 405C */ mflo   $v0
/* 4060 */ addiu  $v0, $v0, 0x3
/* 4064 */ sra    $t7, $v0, 2
/* 4068 */ addiu  $v0, $t7, -0x1
/* 406C */ slti   $at, $v0, 0x7FF
/* 4070 */ beqz   $at, .L4080
/* 4074 */ nop
/* 4078 */ b      .L4080
/* 407C */ or     $a0, $v0, $zero
.L4080:
/* 4080 */ andi   $t9, $a0, 0xFFF
/* 4084 */ sll    $t5, $t9, 12
/* 4088 */ or     $t6, $t5, $fp
/* 408C */ sw     $t6, 0x4($t1)
/* 4090 */ lw     $v0, 0x0($s2)
/* 4094 */ lui    $t4, 0xE700
/* 4098 */ addiu  $t8, $v0, 0x8
/* 409C */ sw     $t8, 0x0($s2)
/* 40A0 */ sw     $zero, 0x4($v0)
/* 40A4 */ sw     $t4, 0x0($v0)
/* 40A8 */ lw     $a2, 0x0($s2)
/* 40AC */ lui    $t9, 0xF580
/* 40B0 */ addiu  $t7, $a2, 0x8
/* 40B4 */ sw     $t7, 0x0($s2)
/* 40B8 */ sw     $t2, 0x4($a2)
/* 40BC */ sw     $t9, 0x0($a2)
/* 40C0 */ lw     $a3, 0x0($s2)
/* 40C4 */ lui    $t6, 0xF200
/* 40C8 */ addiu  $t5, $a3, 0x8
/* 40CC */ sw     $t5, 0x0($s2)
/* 40D0 */ sw     $t6, 0x0($a3)
/* 40D4 */ lbu    $t8, 0x0($a1)
/* 40D8 */ lbu    $t6, 0x1($a1)
/* 40DC */ addiu  $t4, $t8, -0x1
/* 40E0 */ sll    $t7, $t4, 2
/* 40E4 */ andi   $t9, $t7, 0xFFF
/* 40E8 */ addiu  $t8, $t6, -0x1
/* 40EC */ sll    $t4, $t8, 2
/* 40F0 */ andi   $t7, $t4, 0xFFF
/* 40F4 */ sll    $t5, $t9, 12
/* 40F8 */ or     $t9, $t5, $t7
/* 40FC */ sw     $t9, 0x4($a3)
/* 4100 */ b      .L452C
/* 4104 */ lw     $s1, 0x0($s5)
.L4108:
/* 4108 */ lw     $v0, 0x0($s2)
/* 410C */ lui    $t8, 0xFD70
/* 4110 */ addiu  $t4, $a1, 0x20
/* 4114 */ addiu  $t6, $v0, 0x8
/* 4118 */ sw     $t6, 0x0($s2)
/* 411C */ sw     $t4, 0x4($v0)
/* 4120 */ sw     $t8, 0x0($v0)
/* 4124 */ lw     $v0, 0x0($s2)
/* 4128 */ lui    $t7, 0xF570
/* 412C */ addiu  $t5, $v0, 0x8
/* 4130 */ sw     $t5, 0x0($s2)
/* 4134 */ sw     $t7, 0x0($v0)
/* 4138 */ lbu    $a0, 0x255($sp)
/* 413C */ lbu    $a2, 0x254($sp)
/* 4140 */ andi   $t9, $a0, 0xF
/* 4144 */ sll    $a0, $t9, 14
/* 4148 */ andi   $t8, $a2, 0xF
/* 414C */ sll    $a2, $t8, 4
/* 4150 */ or     $t5, $a0, $fp
/* 4154 */ or     $t7, $t5, $a2
/* 4158 */ sw     $t7, 0x4($v0)
/* 415C */ lw     $t0, 0x0($s2)
/* 4160 */ lui    $t6, 0xE600
/* 4164 */ addiu  $t9, $t0, 0x8
/* 4168 */ sw     $t9, 0x0($s2)
/* 416C */ sw     $zero, 0x4($t0)
/* 4170 */ sw     $t6, 0x0($t0)
/* 4174 */ lw     $v0, 0x0($s2)
/* 4178 */ lui    $t4, 0xF300
/* 417C */ or     $t2, $a0, $a2
/* 4180 */ addiu  $t8, $v0, 0x8
/* 4184 */ sw     $t8, 0x0($s2)
/* 4188 */ sw     $t4, 0x0($v0)
/* 418C */ lbu    $t7, 0x1($a1)
/* 4190 */ lbu    $t5, 0x0($a1)
/* 4194 */ or     $t1, $v0, $zero
/* 4198 */ addiu  $a0, $zero, 0x7FF
/* 419C */ multu  $t5, $t7
/* 41A0 */ mflo   $v0
/* 41A4 */ addiu  $v0, $v0, -0x1
/* 41A8 */ slti   $at, $v0, 0x7FF
/* 41AC */ beqz   $at, .L41BC
/* 41B0 */ nop
/* 41B4 */ b      .L41BC
/* 41B8 */ or     $a0, $v0, $zero
.L41BC:
/* 41BC */ andi   $t9, $a0, 0xFFF
/* 41C0 */ sll    $t6, $t9, 12
/* 41C4 */ or     $t8, $t6, $fp
/* 41C8 */ sw     $t8, 0x4($t1)
/* 41CC */ lw     $v0, 0x0($s2)
/* 41D0 */ lui    $t5, 0xE700
/* 41D4 */ addiu  $t4, $v0, 0x8
/* 41D8 */ sw     $t4, 0x0($s2)
/* 41DC */ sw     $zero, 0x4($v0)
/* 41E0 */ sw     $t5, 0x0($v0)
/* 41E4 */ lw     $a2, 0x0($s2)
/* 41E8 */ lui    $at, 0xF570
/* 41EC */ addiu  $t7, $a2, 0x8
/* 41F0 */ sw     $t7, 0x0($s2)
/* 41F4 */ lbu    $t9, 0x0($a1)
/* 41F8 */ sw     $t2, 0x4($a2)
/* 41FC */ sll    $t6, $t9, 1
/* 4200 */ addiu  $t8, $t6, 0x7
/* 4204 */ sra    $t4, $t8, 3
/* 4208 */ andi   $t5, $t4, 0x1FF
/* 420C */ sll    $t7, $t5, 9
/* 4210 */ or     $t9, $t7, $at
/* 4214 */ sw     $t9, 0x0($a2)
/* 4218 */ lw     $a3, 0x0($s2)
/* 421C */ lui    $t8, 0xF200
/* 4220 */ addiu  $t6, $a3, 0x8
/* 4224 */ sw     $t6, 0x0($s2)
/* 4228 */ sw     $t8, 0x0($a3)
/* 422C */ lbu    $t4, 0x0($a1)
/* 4230 */ lbu    $t8, 0x1($a1)
/* 4234 */ addiu  $t5, $t4, -0x1
/* 4238 */ sll    $t7, $t5, 2
/* 423C */ andi   $t9, $t7, 0xFFF
/* 4240 */ addiu  $t4, $t8, -0x1
/* 4244 */ sll    $t5, $t4, 2
/* 4248 */ andi   $t7, $t5, 0xFFF
/* 424C */ sll    $t6, $t9, 12
/* 4250 */ or     $t9, $t6, $t7
/* 4254 */ sw     $t9, 0x4($a3)
/* 4258 */ b      .L452C
/* 425C */ lw     $s1, 0x0($s5)
.L4260:
/* 4260 */ lw     $v0, 0x0($s2)
/* 4264 */ lui    $t4, 0xFD70
/* 4268 */ addiu  $t5, $a1, 0x20
/* 426C */ addiu  $t8, $v0, 0x8
/* 4270 */ sw     $t8, 0x0($s2)
/* 4274 */ sw     $t5, 0x4($v0)
/* 4278 */ sw     $t4, 0x0($v0)
/* 427C */ lw     $v0, 0x0($s2)
/* 4280 */ lui    $t7, 0xF570
/* 4284 */ addiu  $t6, $v0, 0x8
/* 4288 */ sw     $t6, 0x0($s2)
/* 428C */ sw     $t7, 0x0($v0)
/* 4290 */ lbu    $a0, 0x255($sp)
/* 4294 */ lbu    $a2, 0x254($sp)
/* 4298 */ andi   $t9, $a0, 0xF
/* 429C */ sll    $a0, $t9, 14
/* 42A0 */ andi   $t4, $a2, 0xF
/* 42A4 */ sll    $a2, $t4, 4
/* 42A8 */ or     $t6, $a0, $fp
/* 42AC */ or     $t7, $t6, $a2
/* 42B0 */ sw     $t7, 0x4($v0)
/* 42B4 */ lw     $t0, 0x0($s2)
/* 42B8 */ lui    $t8, 0xE600
/* 42BC */ addiu  $t9, $t0, 0x8
/* 42C0 */ sw     $t9, 0x0($s2)
/* 42C4 */ sw     $zero, 0x4($t0)
/* 42C8 */ sw     $t8, 0x0($t0)
/* 42CC */ lw     $v0, 0x0($s2)
/* 42D0 */ lui    $t5, 0xF300
/* 42D4 */ or     $t2, $a0, $a2
/* 42D8 */ addiu  $t4, $v0, 0x8
/* 42DC */ sw     $t4, 0x0($s2)
/* 42E0 */ sw     $t5, 0x0($v0)
/* 42E4 */ lbu    $t7, 0x1($a1)
/* 42E8 */ lbu    $t6, 0x0($a1)
/* 42EC */ or     $t1, $v0, $zero
/* 42F0 */ addiu  $a0, $zero, 0x7FF
/* 42F4 */ multu  $t6, $t7
/* 42F8 */ mflo   $v0
/* 42FC */ addiu  $v0, $v0, 0x1
/* 4300 */ sra    $t9, $v0, 1
/* 4304 */ addiu  $v0, $t9, -0x1
/* 4308 */ slti   $at, $v0, 0x7FF
/* 430C */ beqz   $at, .L431C
/* 4310 */ nop
/* 4314 */ b      .L431C
/* 4318 */ or     $a0, $v0, $zero
.L431C:
/* 431C */ andi   $t8, $a0, 0xFFF
/* 4320 */ sll    $t4, $t8, 12
/* 4324 */ or     $t5, $t4, $fp
/* 4328 */ sw     $t5, 0x4($t1)
/* 432C */ lw     $v0, 0x0($s2)
/* 4330 */ lui    $t7, 0xE700
/* 4334 */ addiu  $t6, $v0, 0x8
/* 4338 */ sw     $t6, 0x0($s2)
/* 433C */ sw     $zero, 0x4($v0)
/* 4340 */ sw     $t7, 0x0($v0)
/* 4344 */ lw     $a2, 0x0($s2)
/* 4348 */ lui    $at, 0xF568
/* 434C */ addiu  $t9, $a2, 0x8
/* 4350 */ sw     $t9, 0x0($s2)
/* 4354 */ lbu    $t8, 0x0($a1)
/* 4358 */ sw     $t2, 0x4($a2)
/* 435C */ addiu  $t4, $t8, 0x7
/* 4360 */ sra    $t5, $t4, 3
/* 4364 */ andi   $t6, $t5, 0x1FF
/* 4368 */ sll    $t7, $t6, 9
/* 436C */ or     $t9, $t7, $at
/* 4370 */ sw     $t9, 0x0($a2)
/* 4374 */ lw     $a3, 0x0($s2)
/* 4378 */ lui    $t4, 0xF200
/* 437C */ addiu  $t8, $a3, 0x8
/* 4380 */ sw     $t8, 0x0($s2)
/* 4384 */ sw     $t4, 0x0($a3)
/* 4388 */ lbu    $t5, 0x0($a1)
/* 438C */ lbu    $t4, 0x1($a1)
/* 4390 */ addiu  $t6, $t5, -0x1
/* 4394 */ sll    $t7, $t6, 2
/* 4398 */ andi   $t9, $t7, 0xFFF
/* 439C */ addiu  $t5, $t4, -0x1
/* 43A0 */ sll    $t6, $t5, 2
/* 43A4 */ andi   $t7, $t6, 0xFFF
/* 43A8 */ sll    $t8, $t9, 12
/* 43AC */ or     $t9, $t8, $t7
/* 43B0 */ sw     $t9, 0x4($a3)
/* 43B4 */ b      .L452C
/* 43B8 */ lw     $s1, 0x0($s5)
.L43BC:
/* 43BC */ lw     $v0, 0x0($s2)
/* 43C0 */ lui    $t5, 0xFD70
/* 43C4 */ addiu  $t6, $a1, 0x20
/* 43C8 */ addiu  $t4, $v0, 0x8
/* 43CC */ sw     $t4, 0x0($s2)
/* 43D0 */ sw     $t6, 0x4($v0)
/* 43D4 */ sw     $t5, 0x0($v0)
/* 43D8 */ lw     $v0, 0x0($s2)
/* 43DC */ lui    $t7, 0xF570
/* 43E0 */ addiu  $t8, $v0, 0x8
/* 43E4 */ sw     $t8, 0x0($s2)
/* 43E8 */ sw     $t7, 0x0($v0)
/* 43EC */ lbu    $a0, 0x255($sp)
/* 43F0 */ lbu    $a2, 0x254($sp)
/* 43F4 */ andi   $t9, $a0, 0xF
/* 43F8 */ sll    $a0, $t9, 14
/* 43FC */ andi   $t5, $a2, 0xF
/* 4400 */ sll    $a2, $t5, 4
/* 4404 */ or     $t8, $a0, $fp
/* 4408 */ or     $t7, $t8, $a2
/* 440C */ sw     $t7, 0x4($v0)
/* 4410 */ lw     $t0, 0x0($s2)
/* 4414 */ lui    $t4, 0xE600
/* 4418 */ addiu  $t9, $t0, 0x8
/* 441C */ sw     $t9, 0x0($s2)
/* 4420 */ sw     $zero, 0x4($t0)
/* 4424 */ sw     $t4, 0x0($t0)
/* 4428 */ lw     $v0, 0x0($s2)
/* 442C */ lui    $t6, 0xF300
/* 4430 */ or     $t2, $a0, $a2
/* 4434 */ addiu  $t5, $v0, 0x8
/* 4438 */ sw     $t5, 0x0($s2)
/* 443C */ sw     $t6, 0x0($v0)
/* 4440 */ lbu    $t7, 0x1($a1)
/* 4444 */ lbu    $t8, 0x0($a1)
/* 4448 */ or     $t1, $v0, $zero
/* 444C */ addiu  $a0, $zero, 0x7FF
/* 4450 */ multu  $t8, $t7
/* 4454 */ mflo   $v0
/* 4458 */ addiu  $v0, $v0, 0x3
/* 445C */ sra    $t9, $v0, 2
/* 4460 */ addiu  $v0, $t9, -0x1
/* 4464 */ slti   $at, $v0, 0x7FF
/* 4468 */ beqz   $at, .L4478
/* 446C */ nop
/* 4470 */ b      .L4478
/* 4474 */ or     $a0, $v0, $zero
.L4478:
/* 4478 */ andi   $t4, $a0, 0xFFF
/* 447C */ sll    $t5, $t4, 12
/* 4480 */ or     $t6, $t5, $fp
/* 4484 */ sw     $t6, 0x4($t1)
/* 4488 */ lw     $v0, 0x0($s2)
/* 448C */ lui    $t7, 0xE700
/* 4490 */ addiu  $t8, $v0, 0x8
/* 4494 */ sw     $t8, 0x0($s2)
/* 4498 */ sw     $zero, 0x4($v0)
/* 449C */ sw     $t7, 0x0($v0)
/* 44A0 */ lw     $a2, 0x0($s2)
/* 44A4 */ lui    $t4, 0xF560
/* 44A8 */ addiu  $t9, $a2, 0x8
/* 44AC */ sw     $t9, 0x0($s2)
/* 44B0 */ sw     $t2, 0x4($a2)
/* 44B4 */ sw     $t4, 0x0($a2)
/* 44B8 */ lw     $a3, 0x0($s2)
/* 44BC */ lui    $t6, 0xF200
/* 44C0 */ addiu  $t5, $a3, 0x8
/* 44C4 */ sw     $t5, 0x0($s2)
/* 44C8 */ sw     $t6, 0x0($a3)
/* 44CC */ lbu    $t8, 0x0($a1)
/* 44D0 */ lbu    $t6, 0x1($a1)
/* 44D4 */ addiu  $t7, $t8, -0x1
/* 44D8 */ sll    $t9, $t7, 2
/* 44DC */ andi   $t4, $t9, 0xFFF
/* 44E0 */ addiu  $t8, $t6, -0x1
/* 44E4 */ sll    $t7, $t8, 2
/* 44E8 */ andi   $t9, $t7, 0xFFF
/* 44EC */ sll    $t5, $t4, 12
/* 44F0 */ or     $t4, $t5, $t9
/* 44F4 */ sw     $t4, 0x4($a3)
/* 44F8 */ b      .L452C
/* 44FC */ lw     $s1, 0x0($s5)
.L4500:
/* 4500 */ lw     $t9, GOT_texSetup($gp)
/* 4504 */ addiu  $t6, $zero, 0x1
/* 4508 */ sw     $t6, 0x18($sp)
/* 450C */ or     $a2, $zero, $zero
/* 4510 */ or     $a3, $zero, $zero
/* 4514 */ sw     $zero, 0x10($sp)
/* 4518 */ jalr   $t9
/* 451C */ sw     $zero, 0x14($sp)
/* 4520 */ lw     $gp, 0x4C($sp)
/* 4524 */ addiu  $s3, $zero, 0x1
/* 4528 */ lw     $s1, 0x0($s5)
.L452C:
/* 452C */ bnel   $s3, $zero, .L4674
/* 4530 */ lbu    $t7, 0x13E($s1)
/* 4534 */ lw     $v1, 0xA4($s1)
/* 4538 */ lui    $t7, 0xEF18
/* 453C */ ori    $t7, $t7, 0x2C80
/* 4540 */ andi   $t8, $v1, 0x100
/* 4544 */ beqz   $t8, .L457C
/* 4548 */ andi   $v0, $v1, 0x10
/* 454C */ lw     $v0, 0x0($s2)
/* 4550 */ lui    $t5, 0x10
/* 4554 */ ori    $t5, $t5, 0x45D8
/* 4558 */ sw     $t5, 0x4($v0)
/* 455C */ sw     $t7, 0x0($v0)
/* 4560 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 4564 */ or     $a0, $s2, $zero
/* 4568 */ jalr   $t9
/* 456C */ nop
/* 4570 */ lw     $gp, 0x4C($sp)
/* 4574 */ b      .L4670
/* 4578 */ lw     $s1, 0x0($s5)
.L457C:
/* 457C */ beqz   $v0, .L45C0
/* 4580 */ andi   $t9, $v1, 0x80
/* 4584 */ beqz   $t9, .L45C0
/* 4588 */ lui    $t4, 0xEF18
/* 458C */ lw     $v0, 0x0($s2)
/* 4590 */ lui    $t6, 0x10
/* 4594 */ ori    $t6, $t6, 0x41C8
/* 4598 */ ori    $t4, $t4, 0x2C80
/* 459C */ sw     $t4, 0x0($v0)
/* 45A0 */ sw     $t6, 0x4($v0)
/* 45A4 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 45A8 */ or     $a0, $s2, $zero
/* 45AC */ jalr   $t9
/* 45B0 */ nop
/* 45B4 */ lw     $gp, 0x4C($sp)
/* 45B8 */ b      .L4670
/* 45BC */ lw     $s1, 0x0($s5)
.L45C0:
/* 45C0 */ andi   $t8, $v1, 0x80
/* 45C4 */ beqz   $t8, .L4600
/* 45C8 */ lui    $t7, 0xEF18
/* 45CC */ lw     $v0, 0x0($s2)
/* 45D0 */ lui    $t5, 0x10
/* 45D4 */ ori    $t5, $t5, 0x49D8
/* 45D8 */ ori    $t7, $t7, 0x2C80
/* 45DC */ sw     $t7, 0x0($v0)
/* 45E0 */ sw     $t5, 0x4($v0)
/* 45E4 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 45E8 */ or     $a0, $s2, $zero
/* 45EC */ jalr   $t9
/* 45F0 */ nop
/* 45F4 */ lw     $gp, 0x4C($sp)
/* 45F8 */ b      .L4670
/* 45FC */ lw     $s1, 0x0($s5)
.L4600:
/* 4600 */ beqz   $v0, .L4640
/* 4604 */ lui    $t6, 0xEF18
/* 4608 */ lw     $v0, 0x0($s2)
/* 460C */ lui    $t9, 0xEF18
/* 4610 */ lui    $t4, 0x10
/* 4614 */ ori    $t4, $t4, 0x4340
/* 4618 */ ori    $t9, $t9, 0x2C80
/* 461C */ sw     $t9, 0x0($v0)
/* 4620 */ sw     $t4, 0x4($v0)
/* 4624 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 4628 */ or     $a0, $s2, $zero
/* 462C */ jalr   $t9
/* 4630 */ nop
/* 4634 */ lw     $gp, 0x4C($sp)
/* 4638 */ b      .L4670
/* 463C */ lw     $s1, 0x0($s5)
.L4640:
/* 4640 */ lw     $v0, 0x0($s2)
/* 4644 */ lui    $t8, 0x10
/* 4648 */ ori    $t8, $t8, 0x4B50
/* 464C */ ori    $t6, $t6, 0x2C80
/* 4650 */ sw     $t6, 0x0($v0)
/* 4654 */ sw     $t8, 0x4($v0)
/* 4658 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 465C */ or     $a0, $s2, $zero
/* 4660 */ jalr   $t9
/* 4664 */ nop
/* 4668 */ lw     $gp, 0x4C($sp)
/* 466C */ lw     $s1, 0x0($s5)
.L4670:
/* 4670 */ lbu    $t7, 0x13E($s1)
.L4674:
/* 4674 */ bnel   $t7, $zero, .L4690
/* 4678 */ lbu    $t4, 0x136($s1)
/* 467C */ lw     $t5, 0xA4($s1)
/* 4680 */ andi   $t9, $t5, 0x400
/* 4684 */ beqz   $t9, .L47E8
/* 4688 */ nop
/* 468C */ lbu    $t4, 0x136($s1)
.L4690:
/* 4690 */ or     $s0, $zero, $zero
/* 4694 */ lw     $t6, 0x2CC($sp)
/* 4698 */ blez   $t4, .L47E8
/* 469C */ nop
/* 46A0 */ lw     $t7, GOT_bss($gp)
/* 46A4 */ sll    $t8, $t6, 2
/* 46A8 */ addiu  $t7, $t7, %lo(bss_0)
/* 46AC */ addu   $s3, $t8, $t7
/* 46B0 */ lw     $v0, 0x0($s2)
.L46B4:
/* 46B4 */ lui    $at, 0x100
/* 46B8 */ addiu  $t5, $v0, 0x8
/* 46BC */ sw     $t5, 0x0($s2)
/* 46C0 */ lw     $t9, 0x0($s5)
/* 46C4 */ or     $v1, $v0, $zero
/* 46C8 */ lbu    $a0, 0x138($t9)
/* 46CC */ andi   $t4, $a0, 0x7F
/* 46D0 */ sll    $t6, $t4, 1
/* 46D4 */ or     $t8, $t6, $at
/* 46D8 */ andi   $t7, $a0, 0xFF
/* 46DC */ sll    $t5, $t7, 12
/* 46E0 */ lui    $at, 0x8000
/* 46E4 */ addu   $t4, $s7, $at
/* 46E8 */ or     $t9, $t8, $t5
/* 46EC */ sw     $t9, 0x0($v0)
/* 46F0 */ sw     $t4, 0x4($v0)
/* 46F4 */ lw     $s1, 0x0($s5)
/* 46F8 */ lui    $at, 0x800
/* 46FC */ lw     $t6, 0xA4($s1)
/* 4700 */ and    $t7, $t6, $at
/* 4704 */ beqz   $t7, .L475C
/* 4708 */ nop
/* 470C */ lh     $t8, 0xEC($s1)
/* 4710 */ lbu    $t5, 0x136($s1)
/* 4714 */ lw     $t9, GOT_dlTriangles($gp)
/* 4718 */ or     $a0, $s2, $zero
/* 471C */ div    $zero, $t8, $t5
/* 4720 */ mflo   $a2
/* 4724 */ or     $a1, $s6, $zero
/* 4728 */ bnez   $t5, .L4734
/* 472C */ nop
/* 4730 */ break  7
.L4734:
/* 4734 */ addiu  $at, $zero, -0x1
/* 4738 */ bne    $t5, $at, .L474C
/* 473C */ lui    $at, 0x8000
/* 4740 */ bne    $t8, $at, .L474C
/* 4744 */ nop
/* 4748 */ break  6
.L474C:
/* 474C */ jalr   $t9
/* 4750 */ nop
/* 4754 */ b      .L4774
/* 4758 */ lw     $gp, 0x4C($sp)
.L475C:
/* 475C */ lw     $t9, GOT_dlTriangles($gp)
/* 4760 */ or     $a0, $s2, $zero
/* 4764 */ or     $a1, $s6, $zero
/* 4768 */ jalr   $t9
/* 476C */ lh     $a2, 0xEC($s1)
/* 4770 */ lw     $gp, 0x4C($sp)
.L4774:
/* 4774 */ lw     $s1, 0x0($s5)
/* 4778 */ lui    $at, 0x800
/* 477C */ lbu    $t9, 0x137($s1)
/* 4780 */ lw     $t6, 0xA4($s1)
/* 4784 */ sll    $t4, $t9, 4
/* 4788 */ and    $t7, $t6, $at
/* 478C */ beqz   $t7, .L47D0
/* 4790 */ addu   $s7, $s7, $t4
/* 4794 */ lh     $t8, 0xEC($s1)
/* 4798 */ lbu    $t5, 0x136($s1)
/* 479C */ div    $zero, $t8, $t5
/* 47A0 */ mflo   $t9
/* 47A4 */ sll    $t4, $t9, 4
/* 47A8 */ addu   $s6, $s6, $t4
/* 47AC */ bnez   $t5, .L47B8
/* 47B0 */ nop
/* 47B4 */ break  7
.L47B8:
/* 47B8 */ addiu  $at, $zero, -0x1
/* 47BC */ bne    $t5, $at, .L47D0
/* 47C0 */ lui    $at, 0x8000
/* 47C4 */ bne    $t8, $at, .L47D0
/* 47C8 */ nop
/* 47CC */ break  6
.L47D0:
/* 47D0 */ lw     $t6, 0x0($s3)
/* 47D4 */ addiu  $s0, $s0, 0x1
/* 47D8 */ lbu    $t7, 0x136($t6)
/* 47DC */ slt    $at, $s0, $t7
/* 47E0 */ bnel   $at, $zero, .L46B4
/* 47E4 */ lw     $v0, 0x0($s2)
.L47E8:
/* 47E8 */ lw     $t9, GOT_texResetState($gp)
/* 47EC */ jalr   $t9
/* 47F0 */ nop
/* 47F4 */ lw     $s1, 0x0($s5)
/* 47F8 */ addiu  $t5, $zero, 0x1
/* 47FC */ lw     $gp, 0x4C($sp)
/* 4800 */ lbu    $t8, 0x130($s1)
/* 4804 */ subu   $t9, $t5, $t8
/* 4808 */ sb     $t9, 0x130($s1)
.L480C:
/* 480C */ addiu  $s4, $s4, 0x1
.L4810:
/* 4810 */ addiu  $at, $zero, 0x1F0
/* 4814 */ bne    $s4, $at, .L271C
/* 4818 */ addiu  $s5, $s5, 0x4
/* 481C */ or     $v0, $zero, $zero
.L4820:
/* 4820 */ lw     $ra, 0x54($sp)
/* 4824 */ ldc1   $f20, 0x20($sp)
/* 4828 */ lw     $s0, 0x2C($sp)
/* 482C */ lw     $s1, 0x30($sp)
/* 4830 */ lw     $s2, 0x34($sp)
/* 4834 */ lw     $s3, 0x38($sp)
/* 4838 */ lw     $s4, 0x3C($sp)
/* 483C */ lw     $s5, 0x40($sp)
/* 4840 */ lw     $s6, 0x44($sp)
/* 4844 */ lw     $s7, 0x48($sp)
/* 4848 */ lw     $fp, 0x50($sp)
/* 484C */ jr     $ra
/* 4850 */ addiu  $sp, $sp, 0x2D0

# Tells the effect with a number to end.
# export 7
glabel modgfxFinish
/* 4854 */ lui    $gp, 0x0
/* 4858 */ ori    $gp, $gp, 0x0
/* 485C */ nop
/* 4860 */ lw     $v1, GOT_bss($gp)
/* 4864 */ lw     $a2, GOT_bss($gp)
/* 4868 */ addiu  $a1, $zero, 0x1
/* 486C */ addiu  $v1, $v1, %lo(bss_0)
/* 4870 */ addiu  $a2, $a2, %lo(bss_7C0)
/* 4874 */ lw     $v0, 0x0($v1)
.L4878:
/* 4878 */ beql   $v0, $zero, .L4898
/* 487C */ lw     $v0, 0x4($v1)
/* 4880 */ lh     $t6, 0x10C($v0)
/* 4884 */ lh     $t7, 0x0($a0)
/* 4888 */ bnel   $t6, $t7, .L4898
/* 488C */ lw     $v0, 0x4($v1)
/* 4890 */ sb     $a1, 0x13A($v0)
/* 4894 */ lw     $v0, 0x4($v1)
.L4898:
/* 4898 */ beql   $v0, $zero, .L48B8
/* 489C */ lw     $v0, 0x8($v1)
/* 48A0 */ lh     $t8, 0x10C($v0)
/* 48A4 */ lh     $t9, 0x0($a0)
/* 48A8 */ bnel   $t8, $t9, .L48B8
/* 48AC */ lw     $v0, 0x8($v1)
/* 48B0 */ sb     $a1, 0x13A($v0)
/* 48B4 */ lw     $v0, 0x8($v1)
.L48B8:
/* 48B8 */ beql   $v0, $zero, .L48D8
/* 48BC */ lw     $v0, 0xC($v1)
/* 48C0 */ lh     $t0, 0x10C($v0)
/* 48C4 */ lh     $t1, 0x0($a0)
/* 48C8 */ bnel   $t0, $t1, .L48D8
/* 48CC */ lw     $v0, 0xC($v1)
/* 48D0 */ sb     $a1, 0x13A($v0)
/* 48D4 */ lw     $v0, 0xC($v1)
.L48D8:
/* 48D8 */ addiu  $v1, $v1, 0x10
/* 48DC */ beqz   $v0, .L48F8
/* 48E0 */ nop
/* 48E4 */ lh     $t2, 0x10C($v0)
/* 48E8 */ lh     $t3, 0x0($a0)
/* 48EC */ bne    $t2, $t3, .L48F8
/* 48F0 */ nop
/* 48F4 */ sb     $a1, 0x13A($v0)
.L48F8:
/* 48F8 */ bnel   $v1, $a2, .L4878
/* 48FC */ lw     $v0, 0x0($v1)
/* 4900 */ addiu  $t4, $zero, -0x1
/* 4904 */ sh     $t4, 0x0($a0)
/* 4908 */ jr     $ra
/* 490C */ nop

# adds 1 to a number that modgfxCreate stores in each new effect; nothing reads it
# export 8
glabel modgfxCountGroup
/* 4910 */ lui    $gp, 0x0
/* 4914 */ ori    $gp, $gp, 0x0
/* 4918 */ nop
/* 491C */ lw     $v0, GOT_data($gp)
/* 4920 */ addiu  $v0, $v0, %lo(data_8)
/* 4924 */ lbu    $t6, 0x0($v0)
/* 4928 */ addiu  $t7, $t6, 0x1
/* 492C */ sb     $t7, 0x0($v0)
/* 4930 */ jr     $ra
/* 4934 */ nop

# Sets a byte in all effects of an object.
# export 9
glabel modgfxSetObjectValue
/* 4938 */ lui    $gp, 0x0
/* 493C */ ori    $gp, $gp, 0x0
/* 4940 */ nop
/* 4944 */ sw     $a1, 0x4($sp)
/* 4948 */ andi   $t6, $a1, 0xFF
/* 494C */ or     $a1, $t6, $zero
/* 4950 */ lw     $v1, GOT_bss($gp)
/* 4954 */ lw     $a2, GOT_bss($gp)
/* 4958 */ addiu  $v1, $v1, %lo(bss_0)
/* 495C */ addiu  $a2, $a2, %lo(bss_7C0)
/* 4960 */ lw     $v0, 0x0($v1)
.L4964:
/* 4964 */ beql   $v0, $zero, .L4980
/* 4968 */ lw     $v0, 0x4($v1)
/* 496C */ lw     $t7, 0x4($v0)
/* 4970 */ bnel   $a0, $t7, .L4980
/* 4974 */ lw     $v0, 0x4($v1)
/* 4978 */ sb     $a1, 0x13B($v0)
/* 497C */ lw     $v0, 0x4($v1)
.L4980:
/* 4980 */ beql   $v0, $zero, .L499C
/* 4984 */ lw     $v0, 0x8($v1)
/* 4988 */ lw     $t8, 0x4($v0)
/* 498C */ bnel   $a0, $t8, .L499C
/* 4990 */ lw     $v0, 0x8($v1)
/* 4994 */ sb     $a1, 0x13B($v0)
/* 4998 */ lw     $v0, 0x8($v1)
.L499C:
/* 499C */ beql   $v0, $zero, .L49B8
/* 49A0 */ lw     $v0, 0xC($v1)
/* 49A4 */ lw     $t9, 0x4($v0)
/* 49A8 */ bnel   $a0, $t9, .L49B8
/* 49AC */ lw     $v0, 0xC($v1)
/* 49B0 */ sb     $a1, 0x13B($v0)
/* 49B4 */ lw     $v0, 0xC($v1)
.L49B8:
/* 49B8 */ addiu  $v1, $v1, 0x10
/* 49BC */ beqz   $v0, .L49D4
/* 49C0 */ nop
/* 49C4 */ lw     $t0, 0x4($v0)
/* 49C8 */ bne    $a0, $t0, .L49D4
/* 49CC */ nop
/* 49D0 */ sb     $a1, 0x13B($v0)
.L49D4:
/* 49D4 */ bnel   $v1, $a2, .L4964
/* 49D8 */ lw     $v0, 0x0($v1)
/* 49DC */ jr     $ra
/* 49E0 */ nop

# Tells the effects of an object to end.
# export 10
glabel modgfxFinishObject
/* 49E4 */ lui    $gp, 0x0
/* 49E8 */ ori    $gp, $gp, 0x0
/* 49EC */ nop
/* 49F0 */ lw     $v1, GOT_bss($gp)
/* 49F4 */ lw     $a2, GOT_bss($gp)
/* 49F8 */ addiu  $a1, $zero, 0x1
/* 49FC */ addiu  $v1, $v1, %lo(bss_0)
/* 4A00 */ addiu  $a2, $a2, %lo(bss_7C0)
/* 4A04 */ lw     $v0, 0x0($v1)
.L4A08:
/* 4A08 */ beql   $v0, $zero, .L4A24
/* 4A0C */ lw     $v0, 0x4($v1)
/* 4A10 */ lw     $t6, 0x4($v0)
/* 4A14 */ bnel   $a0, $t6, .L4A24
/* 4A18 */ lw     $v0, 0x4($v1)
/* 4A1C */ sb     $a1, 0x13A($v0)
/* 4A20 */ lw     $v0, 0x4($v1)
.L4A24:
/* 4A24 */ beql   $v0, $zero, .L4A40
/* 4A28 */ lw     $v0, 0x8($v1)
/* 4A2C */ lw     $t7, 0x4($v0)
/* 4A30 */ bnel   $a0, $t7, .L4A40
/* 4A34 */ lw     $v0, 0x8($v1)
/* 4A38 */ sb     $a1, 0x13A($v0)
/* 4A3C */ lw     $v0, 0x8($v1)
.L4A40:
/* 4A40 */ beql   $v0, $zero, .L4A5C
/* 4A44 */ lw     $v0, 0xC($v1)
/* 4A48 */ lw     $t8, 0x4($v0)
/* 4A4C */ bnel   $a0, $t8, .L4A5C
/* 4A50 */ lw     $v0, 0xC($v1)
/* 4A54 */ sb     $a1, 0x13A($v0)
/* 4A58 */ lw     $v0, 0xC($v1)
.L4A5C:
/* 4A5C */ addiu  $v1, $v1, 0x10
/* 4A60 */ beqz   $v0, .L4A78
/* 4A64 */ nop
/* 4A68 */ lw     $t9, 0x4($v0)
/* 4A6C */ bne    $a0, $t9, .L4A78
/* 4A70 */ nop
/* 4A74 */ sb     $a1, 0x13A($v0)
.L4A78:
/* 4A78 */ bnel   $v1, $a2, .L4A08
/* 4A7C */ lw     $v0, 0x0($v1)
/* 4A80 */ jr     $ra
/* 4A84 */ nop

# Ends effects whose object does not exist any more.
# export 11
glabel modgfxCheckObjects
/* 4A88 */ lui    $gp, 0x0
/* 4A8C */ ori    $gp, $gp, 0x0
/* 4A90 */ nop
/* 4A94 */ addiu  $sp, $sp, -0x40
/* 4A98 */ sw     $s5, 0x2C($sp)
/* 4A9C */ or     $s5, $a0, $zero
/* 4AA0 */ sw     $ra, 0x3C($sp)
/* 4AA4 */ sw     $gp, 0x38($sp)
/* 4AA8 */ sw     $s7, 0x34($sp)
/* 4AAC */ sw     $s6, 0x30($sp)
/* 4AB0 */ sw     $s4, 0x28($sp)
/* 4AB4 */ sw     $s3, 0x24($sp)
/* 4AB8 */ sw     $s2, 0x20($sp)
/* 4ABC */ sw     $s1, 0x1C($sp)
/* 4AC0 */ sw     $s0, 0x18($sp)
/* 4AC4 */ lw     $t9, GOT_objGetCount($gp)
/* 4AC8 */ jalr   $t9
/* 4ACC */ nop
/* 4AD0 */ lw     $gp, 0x38($sp)
/* 4AD4 */ or     $s4, $v0, $zero
/* 4AD8 */ addiu  $s6, $zero, 0x1
/* 4ADC */ lw     $s2, GOT_bss($gp)
/* 4AE0 */ lw     $s7, GOT_bss($gp)
/* 4AE4 */ addiu  $s2, $s2, %lo(bss_0)
/* 4AE8 */ addiu  $s7, $s7, %lo(bss_7C0)
/* 4AEC */ lw     $v1, 0x0($s2)
.L4AF0:
/* 4AF0 */ beql   $v1, $zero, .L4B70
/* 4AF4 */ addiu  $s2, $s2, 0x4
/* 4AF8 */ lw     $t6, 0x4($v1)
/* 4AFC */ or     $s0, $zero, $zero
/* 4B00 */ beql   $t6, $zero, .L4B70
/* 4B04 */ addiu  $s2, $s2, 0x4
/* 4B08 */ blez   $s4, .L4B50
/* 4B0C */ addiu  $s1, $zero, 0x1
.L4B10:
/* 4B10 */ lw     $t9, GOT_objGet($gp)
/* 4B14 */ or     $a0, $s0, $zero
/* 4B18 */ jalr   $t9
/* 4B1C */ nop
/* 4B20 */ lw     $v1, 0x0($s2)
/* 4B24 */ addiu  $s0, $s0, 0x1
/* 4B28 */ lw     $gp, 0x38($sp)
/* 4B2C */ lw     $t7, 0x4($v1)
/* 4B30 */ slt    $at, $s0, $s4
/* 4B34 */ bne    $v0, $t7, .L4B40
/* 4B38 */ nop
/* 4B3C */ or     $s1, $zero, $zero
.L4B40:
/* 4B40 */ beqz   $at, .L4B50
/* 4B44 */ nop
/* 4B48 */ bnez   $s1, .L4B10
/* 4B4C */ nop
.L4B50:
/* 4B50 */ bnez   $s1, .L4B6C
/* 4B54 */ addiu  $s0, $s0, -0x1
/* 4B58 */ addu   $t8, $s5, $s0
/* 4B5C */ lb     $t9, 0x0($t8)
/* 4B60 */ beql   $t9, $zero, .L4B70
/* 4B64 */ addiu  $s2, $s2, 0x4
/* 4B68 */ sb     $s6, 0x13E($v1)
.L4B6C:
/* 4B6C */ addiu  $s2, $s2, 0x4
.L4B70:
/* 4B70 */ bnel   $s2, $s7, .L4AF0
/* 4B74 */ lw     $v1, 0x0($s2)
/* 4B78 */ lw     $ra, 0x3C($sp)
/* 4B7C */ lw     $s0, 0x18($sp)
/* 4B80 */ lw     $s1, 0x1C($sp)
/* 4B84 */ lw     $s2, 0x20($sp)
/* 4B88 */ lw     $s3, 0x24($sp)
/* 4B8C */ lw     $s4, 0x28($sp)
/* 4B90 */ lw     $s5, 0x2C($sp)
/* 4B94 */ lw     $s6, 0x30($sp)
/* 4B98 */ lw     $s7, 0x34($sp)
/* 4B9C */ jr     $ra
/* 4BA0 */ addiu  $sp, $sp, 0x40

# First free place in the list, or -1.
glabel modgfxFindFree
/* 4BA4 */ lui    $gp, 0x0
/* 4BA8 */ ori    $gp, $gp, 0x0
/* 4BAC */ nop
/* 4BB0 */ lw     $t7, GOT_bss($gp)
/* 4BB4 */ sll    $t6, $zero, 2
/* 4BB8 */ or     $v1, $zero, $zero
/* 4BBC */ addiu  $t7, $t7, %lo(bss_0)
/* 4BC0 */ or     $v0, $zero, $zero
/* 4BC4 */ addu   $a0, $t6, $t7
/* 4BC8 */ lw     $t8, 0x0($a0)
.L4BCC:
/* 4BCC */ addiu  $v1, $v1, 0x1
/* 4BD0 */ slti   $at, $v1, 0x1F0
/* 4BD4 */ bnez   $t8, .L4BE0
/* 4BD8 */ nop
/* 4BDC */ addiu  $v0, $zero, 0x1
.L4BE0:
/* 4BE0 */ beqz   $at, .L4BF0
/* 4BE4 */ addiu  $a0, $a0, 0x4
/* 4BE8 */ beql   $v0, $zero, .L4BCC
/* 4BEC */ lw     $t8, 0x0($a0)
.L4BF0:
/* 4BF0 */ bnez   $v0, .L4C00
/* 4BF4 */ addiu  $v1, $v1, -0x1
/* 4BF8 */ jr     $ra
/* 4BFC */ addiu  $v0, $zero, -0x1
.L4C00:
/* 4C00 */ or     $v0, $v1, $zero
/* 4C04 */ jr     $ra
/* 4C08 */ nop

# Ends an effect by its number, or all.
glabel modgfxFree
/* 4C0C */ lui    $gp, 0x0
/* 4C10 */ ori    $gp, $gp, 0x0
/* 4C14 */ nop
/* 4C18 */ addiu  $sp, $sp, -0x78
/* 4C1C */ sw     $s2, 0x24($sp)
/* 4C20 */ sll    $s2, $a0, 16
/* 4C24 */ sra    $t6, $s2, 16
/* 4C28 */ sw     $s3, 0x28($sp)
/* 4C2C */ or     $s3, $a1, $zero
/* 4C30 */ or     $s2, $t6, $zero
/* 4C34 */ sw     $ra, 0x44($sp)
/* 4C38 */ sw     $fp, 0x40($sp)
/* 4C3C */ sw     $gp, 0x3C($sp)
/* 4C40 */ sw     $s7, 0x38($sp)
/* 4C44 */ sw     $s6, 0x34($sp)
/* 4C48 */ sw     $s5, 0x30($sp)
/* 4C4C */ sw     $s4, 0x2C($sp)
/* 4C50 */ sw     $s1, 0x20($sp)
/* 4C54 */ sw     $s0, 0x1C($sp)
/* 4C58 */ sw     $a0, 0x78($sp)
/* 4C5C */ lw     $s1, GOT_bss($gp)
/* 4C60 */ lw     $fp, GOT_bss($gp)
/* 4C64 */ addiu  $s7, $zero, -0x1
/* 4C68 */ lw     $s6, GOT_gDLL_newlfx($gp)
/* 4C6C */ addiu  $s5, $sp, 0x5C
/* 4C70 */ addiu  $s4, $zero, 0x2
/* 4C74 */ addiu  $s1, $s1, %lo(bss_0)
/* 4C78 */ addiu  $fp, $fp, %lo(bss_7C0)
/* 4C7C */ lw     $s0, 0x0($s1)
.L4C80:
/* 4C80 */ beql   $s0, $zero, .L4E20
/* 4C84 */ addiu  $s1, $s1, 0x4
/* 4C88 */ lh     $t7, 0x10C($s0)
/* 4C8C */ beql   $s2, $t7, .L4CA0
/* 4C90 */ lw     $v0, 0xA0($s0)
/* 4C94 */ beql   $s3, $zero, .L4E20
/* 4C98 */ addiu  $s1, $s1, 0x4
/* 4C9C */ lw     $v0, 0xA0($s0)
.L4CA0:
/* 4CA0 */ beql   $v0, $zero, .L4D18
/* 4CA4 */ lh     $v0, 0x10E($s0)
/* 4CA8 */ sb     $s4, 0x12($v0)
/* 4CAC */ lw     $t8, 0x0($s1)
/* 4CB0 */ or     $a3, $zero, $zero
/* 4CB4 */ lw     $t9, 0xA0($t8)
/* 4CB8 */ sh     $zero, 0xE($t9)
/* 4CBC */ lw     $t0, 0x0($s1)
/* 4CC0 */ lw     $t1, 0xA0($t0)
/* 4CC4 */ sb     $zero, 0x1B($t1)
/* 4CC8 */ lw     $s0, 0x0($s1)
/* 4CCC */ lw     $t2, 0x0($s6)
/* 4CD0 */ lw     $a0, 0x4($s0)
/* 4CD4 */ lw     $a2, 0xA0($s0)
/* 4CD8 */ sw     $s5, 0x14($sp)
/* 4CDC */ sw     $zero, 0x10($sp)
/* 4CE0 */ lw     $t3, 0x0($t2)
/* 4CE4 */ or     $a1, $a0, $zero
/* 4CE8 */ lw     $t9, 0x4($t3)  # gDLL_newlfx[0]
/* 4CEC */ jalr   $t9
/* 4CF0 */ nop
/* 4CF4 */ lw     $gp, 0x3C($sp)
/* 4CF8 */ lw     $t4, 0x0($s1)
/* 4CFC */ lw     $t9, GOT_mmFree($gp)
/* 4D00 */ lw     $a0, 0xA0($t4)
/* 4D04 */ jalr   $t9
/* 4D08 */ nop
/* 4D0C */ lw     $gp, 0x3C($sp)
/* 4D10 */ lw     $s0, 0x0($s1)
/* 4D14 */ lh     $v0, 0x10E($s0)
.L4D18:
/* 4D18 */ or     $a1, $zero, $zero
/* 4D1C */ or     $a3, $zero, $zero
/* 4D20 */ beq    $s7, $v0, .L4D44
/* 4D24 */ andi   $a2, $v0, 0xFFFF
/* 4D28 */ lw     $t9, GOT_envLightFxStart($gp)
/* 4D2C */ lw     $a0, 0x4($s0)
/* 4D30 */ sw     $zero, 0x14($sp)
/* 4D34 */ jalr   $t9
/* 4D38 */ sw     $zero, 0x10($sp)
/* 4D3C */ lw     $gp, 0x3C($sp)
/* 4D40 */ lw     $s0, 0x0($s1)
.L4D44:
/* 4D44 */ lw     $a0, 0x0($s0)
/* 4D48 */ beqz   $a0, .L4D64
/* 4D4C */ nop
/* 4D50 */ lw     $t9, GOT_objFreeObject($gp)
/* 4D54 */ jalr   $t9
/* 4D58 */ nop
/* 4D5C */ lw     $gp, 0x3C($sp)
/* 4D60 */ lw     $s0, 0x0($s1)
.L4D64:
/* 4D64 */ lw     $t9, GOT_mmFree($gp)
/* 4D68 */ lw     $a0, 0x12C($s0)
/* 4D6C */ jalr   $t9
/* 4D70 */ nop
/* 4D74 */ lw     $t5, 0x0($s1)
/* 4D78 */ lw     $gp, 0x3C($sp)
/* 4D7C */ sw     $zero, 0x12C($t5)
/* 4D80 */ lw     $s0, 0x0($s1)
/* 4D84 */ lbu    $v0, 0x13F($s0)
/* 4D88 */ bnez   $v0, .L4DB4
/* 4D8C */ nop
/* 4D90 */ lw     $a0, 0x98($s0)
/* 4D94 */ beqz   $a0, .L4DB4
/* 4D98 */ nop
/* 4D9C */ lw     $t9, GOT_texFreeTexture($gp)
/* 4DA0 */ jalr   $t9
/* 4DA4 */ nop
/* 4DA8 */ lw     $s0, 0x0($s1)
/* 4DAC */ lw     $gp, 0x3C($sp)
/* 4DB0 */ lbu    $v0, 0x13F($s0)
.L4DB4:
/* 4DB4 */ bnel   $v0, $zero, .L4DC8
/* 4DB8 */ lw     $a0, 0x8($s0)
/* 4DBC */ sw     $zero, 0x98($s0)
/* 4DC0 */ lw     $s0, 0x0($s1)
/* 4DC4 */ lw     $a0, 0x8($s0)
.L4DC8:
/* 4DC8 */ beql   $a0, $zero, .L4DE8
/* 4DCC */ lw     $a0, 0x9C($s0)
/* 4DD0 */ lw     $t9, GOT_mmFree($gp)
/* 4DD4 */ jalr   $t9
/* 4DD8 */ nop
/* 4DDC */ lw     $gp, 0x3C($sp)
/* 4DE0 */ lw     $s0, 0x0($s1)
/* 4DE4 */ lw     $a0, 0x9C($s0)
.L4DE8:
/* 4DE8 */ beqz   $a0, .L4E04
/* 4DEC */ nop
/* 4DF0 */ lw     $t9, GOT_mmFree($gp)
/* 4DF4 */ jalr   $t9
/* 4DF8 */ nop
/* 4DFC */ lw     $gp, 0x3C($sp)
/* 4E00 */ lw     $s0, 0x0($s1)
.L4E04:
/* 4E04 */ lw     $t9, GOT_mmFree($gp)
/* 4E08 */ or     $a0, $s0, $zero
/* 4E0C */ jalr   $t9
/* 4E10 */ nop
/* 4E14 */ lw     $gp, 0x3C($sp)
/* 4E18 */ sw     $zero, 0x0($s1)
/* 4E1C */ addiu  $s1, $s1, 0x4
.L4E20:
/* 4E20 */ bnel   $s1, $fp, .L4C80
/* 4E24 */ lw     $s0, 0x0($s1)
/* 4E28 */ lw     $ra, 0x44($sp)
/* 4E2C */ lw     $s0, 0x1C($sp)
/* 4E30 */ lw     $s1, 0x20($sp)
/* 4E34 */ lw     $s2, 0x24($sp)
/* 4E38 */ lw     $s3, 0x28($sp)
/* 4E3C */ lw     $s4, 0x2C($sp)
/* 4E40 */ lw     $s5, 0x30($sp)
/* 4E44 */ lw     $s6, 0x34($sp)
/* 4E48 */ lw     $s7, 0x38($sp)
/* 4E4C */ lw     $fp, 0x40($sp)
/* 4E50 */ jr     $ra
/* 4E54 */ addiu  $sp, $sp, 0x78

# Copies the original points to the ones that are drawn.
glabel modgfxCopyPoints
/* 4E58 */ sw     $a1, 0x4($sp)
/* 4E5C */ sw     $a2, 0x8($sp)
/* 4E60 */ lbu    $t6, 0x130($a0)
/* 4E64 */ lh     $t9, 0xEA($a0)
/* 4E68 */ lw     $v1, 0x80($a0)
/* 4E6C */ sll    $t7, $t6, 2
/* 4E70 */ addu   $t8, $a0, $t7
/* 4E74 */ lw     $v0, 0x78($t8)
/* 4E78 */ blez   $t9, .L4ED4
/* 4E7C */ or     $a1, $zero, $zero
/* 4E80 */ lh     $t0, 0x0($v1)
.L4E84:
/* 4E84 */ addiu  $a1, $a1, 0x1
/* 4E88 */ addiu  $v0, $v0, 0x10
/* 4E8C */ sh     $t0, -0x10($v0)
/* 4E90 */ lh     $t1, 0x2($v1)
/* 4E94 */ addiu  $v1, $v1, 0x10
/* 4E98 */ sh     $t1, -0xE($v0)
/* 4E9C */ lh     $t2, -0xC($v1)
/* 4EA0 */ sh     $t2, -0xC($v0)
/* 4EA4 */ lbu    $t3, -0x4($v1)
/* 4EA8 */ sb     $t3, -0x4($v0)
/* 4EAC */ lbu    $t4, -0x3($v1)
/* 4EB0 */ sb     $t4, -0x3($v0)
/* 4EB4 */ lbu    $t5, -0x2($v1)
/* 4EB8 */ sb     $t5, -0x2($v0)
/* 4EBC */ lbu    $t6, -0x1($v1)
/* 4EC0 */ sb     $t6, -0x1($v0)
/* 4EC4 */ lh     $t7, 0xEA($a0)
/* 4EC8 */ slt    $at, $a1, $t7
/* 4ECC */ bnel   $at, $zero, .L4E84
/* 4ED0 */ lh     $t0, 0x0($v1)
.L4ED4:
/* 4ED4 */ jr     $ra
/* 4ED8 */ nop

# Turns the points with the object.
glabel modgfxRotatePoints
/* 4EDC */ lui    $gp, 0x0
/* 4EE0 */ ori    $gp, $gp, 0x0
/* 4EE4 */ nop
/* 4EE8 */ addiu  $sp, $sp, -0x58
/* 4EEC */ sw     $s3, 0x24($sp)
/* 4EF0 */ sw     $a1, 0x5C($sp)
/* 4EF4 */ andi   $t6, $a1, 0xFF
/* 4EF8 */ mtc1   $zero, $f0
/* 4EFC */ or     $a1, $t6, $zero
/* 4F00 */ or     $s3, $a0, $zero
/* 4F04 */ sw     $ra, 0x2C($sp)
/* 4F08 */ sw     $gp, 0x28($sp)
/* 4F0C */ sw     $s2, 0x20($sp)
/* 4F10 */ sw     $s1, 0x1C($sp)
/* 4F14 */ sw     $s0, 0x18($sp)
/* 4F18 */ lbu    $t7, 0x130($s3)
/* 4F1C */ lui    $at, 0x3F80
/* 4F20 */ mtc1   $at, $f4
/* 4F24 */ sll    $t8, $t7, 2
/* 4F28 */ addu   $t9, $s3, $t8
/* 4F2C */ lw     $s1, 0x78($t9)
/* 4F30 */ swc1   $f0, 0x44($sp)
/* 4F34 */ swc1   $f0, 0x48($sp)
/* 4F38 */ swc1   $f0, 0x4C($sp)
/* 4F3C */ sh     $zero, 0x38($sp)
/* 4F40 */ sh     $zero, 0x3A($sp)
/* 4F44 */ sh     $zero, 0x3C($sp)
/* 4F48 */ swc1   $f4, 0x40($sp)
/* 4F4C */ lw     $t0, 0x4($s3)
/* 4F50 */ addiu  $s2, $sp, 0x38
/* 4F54 */ beql   $t0, $zero, .L4F8C
/* 4F58 */ lh     $t7, 0xEA($s3)
/* 4F5C */ bnel   $a1, $zero, .L4F80
/* 4F60 */ lw     $t5, 0x4($s3)
/* 4F64 */ lw     $t1, 0x4($s3)
/* 4F68 */ lh     $t3, 0x110($s3)
/* 4F6C */ lh     $t2, 0x0($t1)
/* 4F70 */ subu   $t4, $t2, $t3
/* 4F74 */ b      .L4F88
/* 4F78 */ sh     $t4, 0x3C($sp)
/* 4F7C */ lw     $t5, 0x4($s3)
.L4F80:
/* 4F80 */ lh     $t6, 0x0($t5)
/* 4F84 */ sh     $t6, 0x3C($sp)
.L4F88:
/* 4F88 */ lh     $t7, 0xEA($s3)
.L4F8C:
/* 4F8C */ or     $s0, $zero, $zero
/* 4F90 */ blezl  $t7, .L4FC8
/* 4F94 */ lw     $v0, 0x4($s3)
.L4F98:
/* 4F98 */ lw     $t9, GOT_vec3sRotateRpy($gp)
/* 4F9C */ or     $a0, $s2, $zero
/* 4FA0 */ or     $a1, $s1, $zero
/* 4FA4 */ jalr   $t9
/* 4FA8 */ nop
/* 4FAC */ lh     $t8, 0xEA($s3)
/* 4FB0 */ addiu  $s0, $s0, 0x1
/* 4FB4 */ lw     $gp, 0x28($sp)
/* 4FB8 */ slt    $at, $s0, $t8
/* 4FBC */ bnez   $at, .L4F98
/* 4FC0 */ addiu  $s1, $s1, 0x10
/* 4FC4 */ lw     $v0, 0x4($s3)
.L4FC8:
/* 4FC8 */ beql   $v0, $zero, .L4FDC
/* 4FCC */ lw     $ra, 0x2C($sp)
/* 4FD0 */ lh     $t9, 0x0($v0)
/* 4FD4 */ sh     $t9, 0x110($s3)
/* 4FD8 */ lw     $ra, 0x2C($sp)
.L4FDC:
/* 4FDC */ lw     $s0, 0x18($sp)
/* 4FE0 */ lw     $s1, 0x1C($sp)
/* 4FE4 */ lw     $s2, 0x20($sp)
/* 4FE8 */ lw     $s3, 0x24($sp)
/* 4FEC */ jr     $ra
/* 4FF0 */ addiu  $sp, $sp, 0x58

# Step: scales points over a time.
glabel modgfxStepScale
/* 4FF4 */ lui    $gp, 0x0
/* 4FF8 */ ori    $gp, $gp, 0x0
/* 4FFC */ nop
/* 5000 */ sw     $a3, 0xC($sp)
/* 5004 */ andi   $t6, $a3, 0xFF
/* 5008 */ or     $a3, $t6, $zero
/* 500C */ addiu  $at, $zero, 0x1
/* 5010 */ bnel   $a2, $at, .L51E8
/* 5014 */ sll    $t1, $a3, 1
/* 5018 */ lh     $v0, 0xFE($a0)
/* 501C */ lwc1   $f0, 0x4($a1)
/* 5020 */ lwc1   $f2, 0x8($a1)
/* 5024 */ beqz   $v0, .L5098
/* 5028 */ lwc1   $f12, 0xC($a1)
/* 502C */ sll    $t7, $a3, 1
/* 5030 */ sll    $t8, $t7, 2
/* 5034 */ subu   $t8, $t8, $t7
/* 5038 */ mtc1   $v0, $f8
/* 503C */ sll    $t8, $t8, 2
/* 5040 */ addu   $t0, $a0, $t8
/* 5044 */ lwc1   $f4, 0x30($t0)
/* 5048 */ cvt.s.w $f10, $f8
/* 504C */ lwc1   $f18, 0x34($t0)
/* 5050 */ sub.s  $f6, $f0, $f4
/* 5054 */ sub.s  $f4, $f2, $f18
/* 5058 */ div.s  $f16, $f6, $f10
/* 505C */ swc1   $f16, 0x3C($t0)
/* 5060 */ lh     $t9, 0xFE($a0)
/* 5064 */ lwc1   $f16, 0x38($t0)
/* 5068 */ mtc1   $t9, $f8
/* 506C */ sub.s  $f18, $f12, $f16
/* 5070 */ cvt.s.w $f6, $f8
/* 5074 */ div.s  $f10, $f4, $f6
/* 5078 */ swc1   $f10, 0x40($t0)
/* 507C */ lh     $t1, 0xFE($a0)
/* 5080 */ mtc1   $t1, $f8
/* 5084 */ nop
/* 5088 */ cvt.s.w $f4, $f8
/* 508C */ div.s  $f6, $f18, $f4
/* 5090 */ b      .L51E4
/* 5094 */ swc1   $f6, 0x44($t0)
.L5098:
/* 5098 */ lbu    $t2, 0x130($a0)
/* 509C */ lh     $t5, 0x14($a1)
/* 50A0 */ lw     $v1, 0x80($a0)
/* 50A4 */ sll    $t3, $t2, 2
/* 50A8 */ addu   $t4, $a0, $t3
/* 50AC */ lw     $v0, 0x78($t4)
/* 50B0 */ blez   $t5, .L5384
/* 50B4 */ or     $a2, $zero, $zero
/* 50B8 */ or     $a0, $zero, $zero
/* 50BC */ lw     $t6, 0x10($a1)
.L50C0:
/* 50C0 */ addiu  $a2, $a2, 0x1
/* 50C4 */ addu   $t7, $t6, $a0
/* 50C8 */ lh     $t8, 0x0($t7)
/* 50CC */ sll    $t9, $t8, 4
/* 50D0 */ addu   $a3, $v1, $t9
/* 50D4 */ lh     $t1, 0x0($a3)
/* 50D8 */ mtc1   $t1, $f10
/* 50DC */ nop
/* 50E0 */ cvt.s.w $f16, $f10
/* 50E4 */ mul.s  $f8, $f16, $f0
/* 50E8 */ trunc.w.s $f18, $f8
/* 50EC */ mfc1   $t3, $f18
/* 50F0 */ nop
/* 50F4 */ sh     $t3, 0x0($a3)
/* 50F8 */ lw     $t4, 0x10($a1)
/* 50FC */ addu   $t5, $t4, $a0
/* 5100 */ lh     $t6, 0x0($t5)
/* 5104 */ sll    $t7, $t6, 4
/* 5108 */ addu   $a3, $v1, $t7
/* 510C */ lh     $t8, 0x2($a3)
/* 5110 */ mtc1   $t8, $f4
/* 5114 */ nop
/* 5118 */ cvt.s.w $f6, $f4
/* 511C */ mul.s  $f10, $f6, $f2
/* 5120 */ trunc.w.s $f16, $f10
/* 5124 */ mfc1   $t1, $f16
/* 5128 */ nop
/* 512C */ sh     $t1, 0x2($a3)
/* 5130 */ lw     $t2, 0x10($a1)
/* 5134 */ addu   $t3, $t2, $a0
/* 5138 */ lh     $t4, 0x0($t3)
/* 513C */ sll    $t5, $t4, 4
/* 5140 */ addu   $a3, $v1, $t5
/* 5144 */ lh     $t6, 0x4($a3)
/* 5148 */ mtc1   $t6, $f8
/* 514C */ nop
/* 5150 */ cvt.s.w $f18, $f8
/* 5154 */ mul.s  $f4, $f18, $f12
/* 5158 */ trunc.w.s $f6, $f4
/* 515C */ mfc1   $t8, $f6
/* 5160 */ nop
/* 5164 */ sh     $t8, 0x4($a3)
/* 5168 */ lw     $t9, 0x10($a1)
/* 516C */ addu   $t1, $t9, $a0
/* 5170 */ lh     $a3, 0x0($t1)
/* 5174 */ sll    $t2, $a3, 4
/* 5178 */ addu   $t3, $v1, $t2
/* 517C */ lh     $t4, 0x0($t3)
/* 5180 */ addu   $t5, $v0, $t2
/* 5184 */ sh     $t4, 0x0($t5)
/* 5188 */ lw     $t6, 0x10($a1)
/* 518C */ addu   $t7, $t6, $a0
/* 5190 */ lh     $a3, 0x0($t7)
/* 5194 */ sll    $t8, $a3, 4
/* 5198 */ addu   $t9, $v1, $t8
/* 519C */ lh     $t1, 0x2($t9)
/* 51A0 */ addu   $t2, $v0, $t8
/* 51A4 */ sh     $t1, 0x2($t2)
/* 51A8 */ lw     $t3, 0x10($a1)
/* 51AC */ addu   $t4, $t3, $a0
/* 51B0 */ lh     $a3, 0x0($t4)
/* 51B4 */ addiu  $a0, $a0, 0x2
/* 51B8 */ sll    $t5, $a3, 4
/* 51BC */ addu   $t6, $v1, $t5
/* 51C0 */ lh     $t7, 0x4($t6)
/* 51C4 */ addu   $t8, $v0, $t5
/* 51C8 */ sh     $t7, 0x4($t8)
/* 51CC */ lh     $t9, 0x14($a1)
/* 51D0 */ slt    $at, $a2, $t9
/* 51D4 */ bnel   $at, $zero, .L50C0
/* 51D8 */ lw     $t6, 0x10($a1)
/* 51DC */ jr     $ra
/* 51E0 */ nop
.L51E4:
/* 51E4 */ sll    $t1, $a3, 1
.L51E8:
/* 51E8 */ lw     $a2, GOT_data($gp)
/* 51EC */ sll    $t2, $t1, 2
/* 51F0 */ subu   $t2, $t2, $t1
/* 51F4 */ sll    $t2, $t2, 2
/* 51F8 */ addu   $t0, $a0, $t2
/* 51FC */ addiu  $a2, $a2, %lo(data_C)
/* 5200 */ lwc1   $f16, 0x0($a2)
/* 5204 */ lwc1   $f10, 0x3C($t0)
/* 5208 */ lwc1   $f18, 0x30($t0)
/* 520C */ lwc1   $f6, 0x40($t0)
/* 5210 */ mul.s  $f8, $f10, $f16
/* 5214 */ lui    $at, 0x3F80
/* 5218 */ add.s  $f4, $f18, $f8
/* 521C */ lwc1   $f18, 0x34($t0)
/* 5220 */ swc1   $f4, 0x30($t0)
/* 5224 */ lwc1   $f10, 0x0($a2)
/* 5228 */ lwc1   $f4, 0x44($t0)
/* 522C */ mul.s  $f16, $f6, $f10
/* 5230 */ add.s  $f8, $f18, $f16
/* 5234 */ lwc1   $f18, 0x38($t0)
/* 5238 */ swc1   $f8, 0x34($t0)
/* 523C */ lwc1   $f6, 0x0($a2)
/* 5240 */ or     $a2, $zero, $zero
/* 5244 */ mul.s  $f10, $f4, $f6
/* 5248 */ add.s  $f16, $f18, $f10
/* 524C */ swc1   $f16, 0x38($t0)
/* 5250 */ lbu    $t3, 0x130($a0)
/* 5254 */ lh     $t6, 0x14($a1)
/* 5258 */ lw     $v1, 0x80($a0)
/* 525C */ sll    $t4, $t3, 2
/* 5260 */ addu   $t5, $a0, $t4
/* 5264 */ blez   $t6, .L5384
/* 5268 */ lw     $v0, 0x78($t5)
/* 526C */ mtc1   $at, $f2
/* 5270 */ nop
/* 5274 */ lwc1   $f0, 0x30($t0)
.L5278:
/* 5278 */ c.eq.s $f2, $f0
/* 527C */ nop
/* 5280 */ bc1tl  .L52CC
/* 5284 */ lwc1   $f0, 0x34($t0)
/* 5288 */ lw     $t7, 0x10($a1)
/* 528C */ sll    $t8, $a2, 1
/* 5290 */ addu   $t9, $t7, $t8
/* 5294 */ lh     $a3, 0x0($t9)
/* 5298 */ sll    $t1, $a3, 4
/* 529C */ addu   $t2, $v1, $t1
/* 52A0 */ lh     $t3, 0x0($t2)
/* 52A4 */ addu   $t6, $v0, $t1
/* 52A8 */ mtc1   $t3, $f8
/* 52AC */ nop
/* 52B0 */ cvt.s.w $f4, $f8
/* 52B4 */ mul.s  $f6, $f0, $f4
/* 52B8 */ trunc.w.s $f18, $f6
/* 52BC */ mfc1   $t5, $f18
/* 52C0 */ nop
/* 52C4 */ sh     $t5, 0x0($t6)
/* 52C8 */ lwc1   $f0, 0x34($t0)
.L52CC:
/* 52CC */ c.eq.s $f2, $f0
/* 52D0 */ nop
/* 52D4 */ bc1tl  .L5320
/* 52D8 */ lwc1   $f0, 0x38($t0)
/* 52DC */ lw     $t7, 0x10($a1)
/* 52E0 */ sll    $t8, $a2, 1
/* 52E4 */ addu   $t9, $t7, $t8
/* 52E8 */ lh     $a3, 0x0($t9)
/* 52EC */ sll    $t1, $a3, 4
/* 52F0 */ addu   $t2, $v1, $t1
/* 52F4 */ lh     $t3, 0x2($t2)
/* 52F8 */ addu   $t6, $v0, $t1
/* 52FC */ mtc1   $t3, $f10
/* 5300 */ nop
/* 5304 */ cvt.s.w $f16, $f10
/* 5308 */ mul.s  $f8, $f0, $f16
/* 530C */ trunc.w.s $f4, $f8
/* 5310 */ mfc1   $t5, $f4
/* 5314 */ nop
/* 5318 */ sh     $t5, 0x2($t6)
/* 531C */ lwc1   $f0, 0x38($t0)
.L5320:
/* 5320 */ c.eq.s $f2, $f0
/* 5324 */ nop
/* 5328 */ bc1tl  .L5374
/* 532C */ lh     $t7, 0x14($a1)
/* 5330 */ lw     $t7, 0x10($a1)
/* 5334 */ sll    $t8, $a2, 1
/* 5338 */ addu   $t9, $t7, $t8
/* 533C */ lh     $a3, 0x0($t9)
/* 5340 */ sll    $t1, $a3, 4
/* 5344 */ addu   $t2, $v1, $t1
/* 5348 */ lh     $t3, 0x4($t2)
/* 534C */ addu   $t6, $v0, $t1
/* 5350 */ mtc1   $t3, $f6
/* 5354 */ nop
/* 5358 */ cvt.s.w $f18, $f6
/* 535C */ mul.s  $f10, $f0, $f18
/* 5360 */ trunc.w.s $f16, $f10
/* 5364 */ mfc1   $t5, $f16
/* 5368 */ nop
/* 536C */ sh     $t5, 0x4($t6)
/* 5370 */ lh     $t7, 0x14($a1)
.L5374:
/* 5374 */ addiu  $a2, $a2, 0x1
/* 5378 */ slt    $at, $a2, $t7
/* 537C */ bnel   $at, $zero, .L5278
/* 5380 */ lwc1   $f0, 0x30($t0)
.L5384:
/* 5384 */ jr     $ra
/* 5388 */ nop

# Step: fades points over a time.
glabel modgfxStepOpacity
/* 538C */ lui    $gp, 0x0
/* 5390 */ ori    $gp, $gp, 0x0
/* 5394 */ nop
/* 5398 */ sw     $a3, 0xC($sp)
/* 539C */ andi   $t6, $a3, 0xFF
/* 53A0 */ or     $a3, $t6, $zero
/* 53A4 */ lbu    $t7, 0x130($a0)
/* 53A8 */ addiu  $at, $zero, 0x1
/* 53AC */ lw     $v1, 0x80($a0)
/* 53B0 */ sll    $t8, $t7, 2
/* 53B4 */ addu   $t9, $a0, $t8
/* 53B8 */ bne    $a2, $at, .L5548
/* 53BC */ lw     $v0, 0x78($t9)
/* 53C0 */ lh     $a2, 0xFE($a0)
/* 53C4 */ lwc1   $f0, 0x4($a1)
/* 53C8 */ beql   $a2, $zero, .L5458
/* 53CC */ lh     $t4, 0x14($a1)
/* 53D0 */ lw     $t3, 0x10($a1)
/* 53D4 */ mtc1   $a2, $f16
/* 53D8 */ sll    $t2, $a3, 3
/* 53DC */ lh     $t4, 0x0($t3)
/* 53E0 */ addu   $t0, $a0, $t2
/* 53E4 */ lui    $at, 0x4F80
/* 53E8 */ sll    $t5, $t4, 4
/* 53EC */ addu   $t6, $v1, $t5
/* 53F0 */ lbu    $t7, 0xF($t6)
/* 53F4 */ cvt.s.w $f18, $f16
/* 53F8 */ mtc1   $t7, $f4
/* 53FC */ bgez   $t7, .L5410
/* 5400 */ cvt.s.w $f6, $f4
/* 5404 */ mtc1   $at, $f8
/* 5408 */ nop
/* 540C */ add.s  $f6, $f6, $f8
.L5410:
/* 5410 */ sub.s  $f10, $f0, $f6
/* 5414 */ lui    $at, 0x4F80
/* 5418 */ div.s  $f4, $f10, $f18
/* 541C */ swc1   $f4, 0xAC($t0)
/* 5420 */ lw     $t8, 0x10($a1)
/* 5424 */ lh     $t9, 0x0($t8)
/* 5428 */ sll    $t1, $t9, 4
/* 542C */ addu   $t2, $v1, $t1
/* 5430 */ lbu    $t3, 0xF($t2)
/* 5434 */ mtc1   $t3, $f8
/* 5438 */ bgez   $t3, .L544C
/* 543C */ cvt.s.w $f6, $f8
/* 5440 */ mtc1   $at, $f16
/* 5444 */ nop
/* 5448 */ add.s  $f6, $f6, $f16
.L544C:
/* 544C */ b      .L5548
/* 5450 */ swc1   $f6, 0xB0($t0)
/* 5454 */ lh     $t4, 0x14($a1)
.L5458:
/* 5458 */ or     $a0, $zero, $zero
/* 545C */ addiu  $t0, $zero, 0x1
/* 5460 */ blez   $t4, .L5698
/* 5464 */ nop
/* 5468 */ cfc1   $t5, $31
/* 546C */ ctc1   $t0, $31
/* 5470 */ or     $a2, $zero, $zero
/* 5474 */ lui    $at, 0x4F00
/* 5478 */ cvt.w.s $f10, $f0
/* 547C */ cfc1   $t0, $31
/* 5480 */ nop
/* 5484 */ andi   $t0, $t0, 0x78
/* 5488 */ beql   $t0, $zero, .L54D8
/* 548C */ mfc1   $t0, $f10
/* 5490 */ mtc1   $at, $f10
/* 5494 */ addiu  $t0, $zero, 0x1
/* 5498 */ sub.s  $f10, $f0, $f10
/* 549C */ ctc1   $t0, $31
/* 54A0 */ nop
/* 54A4 */ cvt.w.s $f10, $f10
/* 54A8 */ cfc1   $t0, $31
/* 54AC */ nop
/* 54B0 */ andi   $t0, $t0, 0x78
/* 54B4 */ bnez   $t0, .L54CC
/* 54B8 */ nop
/* 54BC */ mfc1   $t0, $f10
/* 54C0 */ lui    $at, 0x8000
/* 54C4 */ b      .L54E4
/* 54C8 */ or     $t0, $t0, $at
.L54CC:
/* 54CC */ b      .L54E4
/* 54D0 */ addiu  $t0, $zero, -0x1
/* 54D4 */ mfc1   $t0, $f10
.L54D8:
/* 54D8 */ nop
/* 54DC */ bltz   $t0, .L54CC
/* 54E0 */ nop
.L54E4:
/* 54E4 */ ctc1   $t5, $31
/* 54E8 */ nop
/* 54EC */ nop
/* 54F0 */ lw     $t6, 0x10($a1)
.L54F4:
/* 54F4 */ addiu  $a0, $a0, 0x1
/* 54F8 */ addu   $t7, $t6, $a2
/* 54FC */ lh     $t8, 0x0($t7)
/* 5500 */ sll    $t9, $t8, 4
/* 5504 */ addu   $t1, $v1, $t9
/* 5508 */ sb     $t0, 0xF($t1)
/* 550C */ lw     $t2, 0x10($a1)
/* 5510 */ addu   $t3, $t2, $a2
/* 5514 */ lh     $a3, 0x0($t3)
/* 5518 */ addiu  $a2, $a2, 0x2
/* 551C */ sll    $t4, $a3, 4
/* 5520 */ addu   $t5, $v1, $t4
/* 5524 */ lbu    $t6, 0xF($t5)
/* 5528 */ addu   $t7, $v0, $t4
/* 552C */ sb     $t6, 0xF($t7)
/* 5530 */ lh     $t8, 0x14($a1)
/* 5534 */ slt    $at, $a0, $t8
/* 5538 */ bnel   $at, $zero, .L54F4
/* 553C */ lw     $t6, 0x10($a1)
/* 5540 */ jr     $ra
/* 5544 */ nop
.L5548:
/* 5548 */ lw     $at, GOT_data($gp)
/* 554C */ sll    $t9, $a3, 1
/* 5550 */ sll    $t1, $t9, 2
/* 5554 */ addu   $t0, $a0, $t1
/* 5558 */ lwc1   $f18, 0xAC($t0)
/* 555C */ lwc1   $f4, %lo(data_C)($at)
/* 5560 */ lwc1   $f16, 0xB0($t0)
/* 5564 */ mtc1   $zero, $f2
/* 5568 */ mul.s  $f8, $f18, $f4
/* 556C */ lui    $at, 0x437F
/* 5570 */ or     $a2, $zero, $zero
/* 5574 */ add.s  $f6, $f16, $f8
/* 5578 */ swc1   $f6, 0xB0($t0)
/* 557C */ lwc1   $f0, 0xB0($t0)
/* 5580 */ c.lt.s $f0, $f2
/* 5584 */ nop
/* 5588 */ bc1fl  .L559C
/* 558C */ mtc1   $at, $f2
/* 5590 */ b      .L55B4
/* 5594 */ swc1   $f2, 0xB0($t0)
/* 5598 */ mtc1   $at, $f2
.L559C:
/* 559C */ nop
/* 55A0 */ c.lt.s $f2, $f0
/* 55A4 */ nop
/* 55A8 */ bc1fl  .L55B8
/* 55AC */ lh     $t2, 0x14($a1)
/* 55B0 */ swc1   $f2, 0xB0($t0)
.L55B4:
/* 55B4 */ lh     $t2, 0x14($a1)
.L55B8:
/* 55B8 */ or     $a0, $zero, $zero
/* 55BC */ blez   $t2, .L5698
/* 55C0 */ nop
/* 55C4 */ cfc1   $t3, $31
.L55C8:
/* 55C8 */ addiu  $t4, $zero, 0x1
/* 55CC */ ctc1   $t4, $31
/* 55D0 */ lwc1   $f10, 0xB0($t0)
/* 55D4 */ lui    $at, 0x4F00
/* 55D8 */ cvt.w.s $f18, $f10
/* 55DC */ cfc1   $t4, $31
/* 55E0 */ nop
/* 55E4 */ andi   $t4, $t4, 0x78
/* 55E8 */ beql   $t4, $zero, .L5638
/* 55EC */ mfc1   $t4, $f18
/* 55F0 */ mtc1   $at, $f18
/* 55F4 */ addiu  $t4, $zero, 0x1
/* 55F8 */ sub.s  $f18, $f10, $f18
/* 55FC */ ctc1   $t4, $31
/* 5600 */ nop
/* 5604 */ cvt.w.s $f18, $f18
/* 5608 */ cfc1   $t4, $31
/* 560C */ nop
/* 5610 */ andi   $t4, $t4, 0x78
/* 5614 */ bnez   $t4, .L562C
/* 5618 */ nop
/* 561C */ mfc1   $t4, $f18
/* 5620 */ lui    $at, 0x8000
/* 5624 */ b      .L5644
/* 5628 */ or     $t4, $t4, $at
.L562C:
/* 562C */ b      .L5644
/* 5630 */ addiu  $t4, $zero, -0x1
/* 5634 */ mfc1   $t4, $f18
.L5638:
/* 5638 */ nop
/* 563C */ bltz   $t4, .L562C
/* 5640 */ nop
.L5644:
/* 5644 */ lw     $t5, 0x10($a1)
/* 5648 */ ctc1   $t3, $31
/* 564C */ addiu  $a0, $a0, 0x1
/* 5650 */ addu   $t6, $t5, $a2
/* 5654 */ lh     $t7, 0x0($t6)
/* 5658 */ sll    $t8, $t7, 4
/* 565C */ addu   $t9, $v0, $t8
/* 5660 */ sb     $t4, 0xF($t9)
/* 5664 */ lw     $t1, 0x10($a1)
/* 5668 */ addu   $t2, $t1, $a2
/* 566C */ lh     $a3, 0x0($t2)
/* 5670 */ addiu  $a2, $a2, 0x2
/* 5674 */ sll    $t3, $a3, 4
/* 5678 */ addu   $t5, $v0, $t3
/* 567C */ lbu    $t6, 0xF($t5)
/* 5680 */ addu   $t7, $v1, $t3
/* 5684 */ sb     $t6, 0xF($t7)
/* 5688 */ lh     $t8, 0x14($a1)
/* 568C */ slt    $at, $a0, $t8
/* 5690 */ bnel   $at, $zero, .L55C8
/* 5694 */ cfc1   $t3, $31
.L5698:
/* 5698 */ jr     $ra
/* 569C */ nop

# Step: fades the object over a time.
glabel modgfxStepObjectOpacity
/* 56A0 */ lui    $gp, 0x0
/* 56A4 */ ori    $gp, $gp, 0x0
/* 56A8 */ nop
/* 56AC */ sw     $a3, 0xC($sp)
/* 56B0 */ addiu  $at, $zero, 0x1
/* 56B4 */ bne    $a2, $at, .L5764
/* 56B8 */ addiu  $t1, $zero, 0x1
/* 56BC */ lh     $v0, 0xFE($a0)
/* 56C0 */ beql   $v0, $zero, .L5730
/* 56C4 */ lw     $t8, 0x4($a0)
/* 56C8 */ lw     $v1, 0x4($a0)
/* 56CC */ mtc1   $v0, $f18
/* 56D0 */ lwc1   $f4, 0x4($a1)
/* 56D4 */ lbu    $t6, 0x36($v1)
/* 56D8 */ lui    $at, 0x4F80
/* 56DC */ mtc1   $t6, $f6
/* 56E0 */ bgez   $t6, .L56F4
/* 56E4 */ cvt.s.w $f8, $f6
/* 56E8 */ mtc1   $at, $f10
/* 56EC */ nop
/* 56F0 */ add.s  $f8, $f8, $f10
.L56F4:
/* 56F4 */ cvt.s.w $f6, $f18
/* 56F8 */ lui    $at, 0x4F80
/* 56FC */ sub.s  $f16, $f4, $f8
/* 5700 */ div.s  $f10, $f16, $f6
/* 5704 */ swc1   $f10, 0xBC($a0)
/* 5708 */ lbu    $t7, 0x36($v1)
/* 570C */ mtc1   $t7, $f4
/* 5710 */ bgez   $t7, .L5724
/* 5714 */ cvt.s.w $f8, $f4
/* 5718 */ mtc1   $at, $f18
/* 571C */ nop
/* 5720 */ add.s  $f8, $f8, $f18
.L5724:
/* 5724 */ b      .L5764
/* 5728 */ swc1   $f8, 0xC0($a0)
/* 572C */ lw     $t8, 0x4($a0)
.L5730:
/* 5730 */ mtc1   $zero, $f12
/* 5734 */ lwc1   $f16, 0x4($a1)
/* 5738 */ lbu    $t9, 0x36($t8)
/* 573C */ lui    $at, 0x4F80
/* 5740 */ mtc1   $t9, $f6
/* 5744 */ bgez   $t9, .L5758
/* 5748 */ cvt.s.w $f10, $f6
/* 574C */ mtc1   $at, $f4
/* 5750 */ nop
/* 5754 */ add.s  $f10, $f10, $f4
.L5758:
/* 5758 */ sub.s  $f18, $f16, $f10
/* 575C */ swc1   $f12, 0xC0($a0)
/* 5760 */ swc1   $f18, 0xBC($a0)
.L5764:
/* 5764 */ lwc1   $f8, 0xC0($a0)
/* 5768 */ lwc1   $f6, 0xBC($a0)
/* 576C */ lui    $at, 0x437F
/* 5770 */ mtc1   $at, $f2
/* 5774 */ add.s  $f4, $f8, $f6
/* 5778 */ mtc1   $zero, $f12
/* 577C */ lui    $at, 0x4F00
/* 5780 */ swc1   $f4, 0xC0($a0)
/* 5784 */ lwc1   $f0, 0xC0($a0)
/* 5788 */ c.lt.s $f2, $f0
/* 578C */ nop
/* 5790 */ bc1fl  .L57A8
/* 5794 */ c.lt.s $f0, $f12
/* 5798 */ swc1   $f2, 0xC0($a0)
/* 579C */ b      .L57BC
/* 57A0 */ lwc1   $f0, 0xC0($a0)
/* 57A4 */ c.lt.s $f0, $f12
.L57A8:
/* 57A8 */ nop
/* 57AC */ bc1fl  .L57C0
/* 57B0 */ cfc1   $t0, $31
/* 57B4 */ swc1   $f12, 0xC0($a0)
/* 57B8 */ lwc1   $f0, 0xC0($a0)
.L57BC:
/* 57BC */ cfc1   $t0, $31
.L57C0:
/* 57C0 */ ctc1   $t1, $31
/* 57C4 */ nop
/* 57C8 */ cvt.w.s $f16, $f0
/* 57CC */ cfc1   $t1, $31
/* 57D0 */ nop
/* 57D4 */ andi   $t1, $t1, 0x78
/* 57D8 */ beql   $t1, $zero, .L5828
/* 57DC */ mfc1   $t1, $f16
/* 57E0 */ mtc1   $at, $f16
/* 57E4 */ addiu  $t1, $zero, 0x1
/* 57E8 */ sub.s  $f16, $f0, $f16
/* 57EC */ ctc1   $t1, $31
/* 57F0 */ nop
/* 57F4 */ cvt.w.s $f16, $f16
/* 57F8 */ cfc1   $t1, $31
/* 57FC */ nop
/* 5800 */ andi   $t1, $t1, 0x78
/* 5804 */ bnez   $t1, .L581C
/* 5808 */ nop
/* 580C */ mfc1   $t1, $f16
/* 5810 */ lui    $at, 0x8000
/* 5814 */ b      .L5834
/* 5818 */ or     $t1, $t1, $at
.L581C:
/* 581C */ b      .L5834
/* 5820 */ addiu  $t1, $zero, -0x1
/* 5824 */ mfc1   $t1, $f16
.L5828:
/* 5828 */ nop
/* 582C */ bltz   $t1, .L581C
/* 5830 */ nop
.L5834:
/* 5834 */ lw     $t2, 0x4($a0)
/* 5838 */ ctc1   $t0, $31
/* 583C */ sb     $t1, 0x36($t2)
/* 5840 */ nop
/* 5844 */ jr     $ra
/* 5848 */ nop

# Step: turns the effect over a time.
glabel modgfxStepRotate
/* 584C */ sw     $a3, 0xC($sp)
/* 5850 */ or     $a3, $a0, $zero
/* 5854 */ sw     $a0, 0x0($sp)
/* 5858 */ addiu  $at, $zero, 0x1
/* 585C */ bnel   $a2, $at, .L5980
/* 5860 */ lh     $t4, 0x106($a3)
/* 5864 */ lwc1   $f4, 0x4($a1)
/* 5868 */ lwc1   $f8, 0x8($a1)
/* 586C */ lwc1   $f16, 0xC($a1)
/* 5870 */ trunc.w.s $f6, $f4
/* 5874 */ lh     $a2, 0xFE($a3)
/* 5878 */ trunc.w.s $f10, $f8
/* 587C */ mfc1   $v0, $f6
/* 5880 */ trunc.w.s $f18, $f16
/* 5884 */ mfc1   $v1, $f10
/* 5888 */ sll    $t7, $v0, 16
/* 588C */ sra    $t8, $t7, 16
/* 5890 */ mfc1   $a0, $f18
/* 5894 */ sll    $t0, $v1, 16
/* 5898 */ sra    $t1, $t0, 16
/* 589C */ sll    $t3, $a0, 16
/* 58A0 */ sra    $t4, $t3, 16
/* 58A4 */ or     $v0, $t8, $zero
/* 58A8 */ or     $v1, $t1, $zero
/* 58AC */ beqz   $a2, .L5964
/* 58B0 */ or     $a0, $t4, $zero
/* 58B4 */ lh     $t5, 0x106($a3)
/* 58B8 */ lh     $t1, 0x10A($a3)
/* 58BC */ subu   $t6, $t8, $t5
/* 58C0 */ div    $zero, $t6, $a2
/* 58C4 */ lh     $t8, 0x108($a3)
/* 58C8 */ mflo   $t7
/* 58CC */ subu   $t2, $a0, $t1
/* 58D0 */ subu   $t9, $v1, $t8
/* 58D4 */ div    $zero, $t9, $a2
/* 58D8 */ mflo   $t0
/* 58DC */ sh     $t7, 0x100($a3)
/* 58E0 */ bnez   $a2, .L58EC
/* 58E4 */ nop
/* 58E8 */ break  7
.L58EC:
/* 58EC */ addiu  $at, $zero, -0x1
/* 58F0 */ bne    $a2, $at, .L5904
/* 58F4 */ lui    $at, 0x8000
/* 58F8 */ bne    $t6, $at, .L5904
/* 58FC */ nop
/* 5900 */ break  6
.L5904:
/* 5904 */ div    $zero, $t2, $a2
/* 5908 */ bnez   $a2, .L5914
/* 590C */ nop
/* 5910 */ break  7
.L5914:
/* 5914 */ addiu  $at, $zero, -0x1
/* 5918 */ bne    $a2, $at, .L592C
/* 591C */ lui    $at, 0x8000
/* 5920 */ bne    $t9, $at, .L592C
/* 5924 */ nop
/* 5928 */ break  6
.L592C:
/* 592C */ mflo   $t3
/* 5930 */ sh     $t0, 0x102($a3)
/* 5934 */ bnez   $a2, .L5940
/* 5938 */ nop
/* 593C */ break  7
.L5940:
/* 5940 */ addiu  $at, $zero, -0x1
/* 5944 */ bne    $a2, $at, .L5958
/* 5948 */ lui    $at, 0x8000
/* 594C */ bne    $t2, $at, .L5958
/* 5950 */ nop
/* 5954 */ break  6
.L5958:
/* 5958 */ sh     $t3, 0x104($a3)
/* 595C */ b      .L5980
/* 5960 */ lh     $t4, 0x106($a3)
.L5964:
/* 5964 */ sh     $v0, 0x106($a3)
/* 5968 */ sh     $zero, 0x100($a3)
/* 596C */ sh     $v1, 0x108($a3)
/* 5970 */ sh     $zero, 0x102($a3)
/* 5974 */ sh     $a0, 0x10A($a3)
/* 5978 */ sh     $zero, 0x104($a3)
/* 597C */ lh     $t4, 0x106($a3)
.L5980:
/* 5980 */ lh     $t5, 0x100($a3)
/* 5984 */ lh     $t7, 0x108($a3)
/* 5988 */ lh     $t8, 0x102($a3)
/* 598C */ lh     $t0, 0x10A($a3)
/* 5990 */ lh     $t1, 0x104($a3)
/* 5994 */ addu   $t6, $t4, $t5
/* 5998 */ addu   $t9, $t7, $t8
/* 599C */ addu   $t2, $t0, $t1
/* 59A0 */ sh     $t6, 0x106($a3)
/* 59A4 */ sh     $t9, 0x108($a3)
/* 59A8 */ sh     $t2, 0x10A($a3)
/* 59AC */ jr     $ra
/* 59B0 */ nop

# Step: changes the colour of the light over a time.
glabel modgfxStepLight
/* 59B4 */ lui    $gp, 0x0
/* 59B8 */ ori    $gp, $gp, 0x0
/* 59BC */ nop
/* 59C0 */ addiu  $sp, $sp, -0x50
/* 59C4 */ sw     $a3, 0x5C($sp)
/* 59C8 */ or     $a3, $a0, $zero
/* 59CC */ sw     $ra, 0x1C($sp)
/* 59D0 */ sw     $gp, 0x18($sp)
/* 59D4 */ sw     $a0, 0x50($sp)
/* 59D8 */ addiu  $at, $zero, 0x1
/* 59DC */ bnel   $a2, $at, .L5A38
/* 59E0 */ lh     $t9, 0xFC($a3)
/* 59E4 */ lw     $v0, 0xA0($a3)
/* 59E8 */ mtc1   $zero, $f18
/* 59EC */ lw     $at, GOT_data($gp)
/* 59F0 */ lh     $t6, 0x4($v0)
/* 59F4 */ sh     $t6, 0x120($a3)
/* 59F8 */ lh     $t7, 0x6($v0)
/* 59FC */ sh     $t7, 0x122($a3)
/* 5A00 */ lh     $t8, 0x8($v0)
/* 5A04 */ sh     $t8, 0x124($a3)
/* 5A08 */ swc1   $f18, %lo(data_10)($at)
/* 5A0C */ lh     $v1, 0xFE($a3)
/* 5A10 */ beql   $v1, $zero, .L5A38
/* 5A14 */ lh     $t9, 0xFC($a3)
/* 5A18 */ mtc1   $v1, $f6
/* 5A1C */ lui    $at, 0x3F80
/* 5A20 */ mtc1   $at, $f4
/* 5A24 */ cvt.s.w $f8, $f6
/* 5A28 */ lw     $at, GOT_data($gp)
/* 5A2C */ div.s  $f10, $f4, $f8
/* 5A30 */ swc1   $f10, %lo(data_10)($at)
/* 5A34 */ lh     $t9, 0xFC($a3)
.L5A38:
/* 5A38 */ mtc1   $zero, $f18
/* 5A3C */ lui    $at, 0x3F80
/* 5A40 */ sll    $t0, $t9, 1
/* 5A44 */ addu   $t1, $a3, $t0
/* 5A48 */ lh     $v0, 0xEE($t1)
/* 5A4C */ bnel   $v0, $zero, .L5A64
/* 5A50 */ lh     $t2, 0xFE($a3)
/* 5A54 */ mtc1   $at, $f14
/* 5A58 */ b      .L5A88
/* 5A5C */ lh     $t3, 0x120($a3)
/* 5A60 */ lh     $t2, 0xFE($a3)
.L5A64:
/* 5A64 */ mtc1   $v0, $f8
/* 5A68 */ lui    $at, 0x3F80
/* 5A6C */ mtc1   $t2, $f6
/* 5A70 */ cvt.s.w $f10, $f8
/* 5A74 */ mtc1   $at, $f8
/* 5A78 */ cvt.s.w $f4, $f6
/* 5A7C */ div.s  $f6, $f4, $f10
/* 5A80 */ sub.s  $f14, $f8, $f6
/* 5A84 */ lh     $t3, 0x120($a3)
.L5A88:
/* 5A88 */ lwc1   $f10, 0x4($a1)
/* 5A8C */ lw     $t6, 0xA0($a3)
/* 5A90 */ mtc1   $t3, $f4
/* 5A94 */ lw     $at, GOT_D_80092C3C($gp)
/* 5A98 */ cvt.s.w $f0, $f4
/* 5A9C */ sub.s  $f8, $f10, $f0
/* 5AA0 */ mul.s  $f6, $f8, $f14
/* 5AA4 */ add.s  $f4, $f6, $f0
/* 5AA8 */ trunc.w.s $f10, $f4
/* 5AAC */ mfc1   $t5, $f10
/* 5AB0 */ nop
/* 5AB4 */ sh     $t5, 0x4($t6)
/* 5AB8 */ lh     $t7, 0x122($a3)
/* 5ABC */ lwc1   $f6, 0x8($a1)
/* 5AC0 */ lw     $t0, 0xA0($a3)
/* 5AC4 */ mtc1   $t7, $f8
/* 5AC8 */ nop
/* 5ACC */ cvt.s.w $f2, $f8
/* 5AD0 */ sub.s  $f4, $f6, $f2
/* 5AD4 */ mul.s  $f10, $f4, $f14
/* 5AD8 */ add.s  $f8, $f10, $f2
/* 5ADC */ trunc.w.s $f6, $f8
/* 5AE0 */ mfc1   $t9, $f6
/* 5AE4 */ nop
/* 5AE8 */ sh     $t9, 0x6($t0)
/* 5AEC */ lh     $t1, 0x124($a3)
/* 5AF0 */ lwc1   $f10, 0xC($a1)
/* 5AF4 */ lw     $t4, 0xA0($a3)
/* 5AF8 */ mtc1   $t1, $f4
/* 5AFC */ nop
/* 5B00 */ cvt.s.w $f12, $f4
/* 5B04 */ sub.s  $f8, $f10, $f12
/* 5B08 */ mul.s  $f6, $f8, $f14
/* 5B0C */ add.s  $f4, $f6, $f12
/* 5B10 */ trunc.w.s $f10, $f4
/* 5B14 */ mfc1   $t3, $f10
/* 5B18 */ nop
/* 5B1C */ sh     $t3, 0x8($t4)
/* 5B20 */ lwc1   $f16, 0x0($at)
/* 5B24 */ lui    $at, 0x3F80
/* 5B28 */ c.lt.s $f18, $f16
/* 5B2C */ nop
/* 5B30 */ bc1fl  .L5CD4
/* 5B34 */ lui    $at, 0x4000
/* 5B38 */ mtc1   $at, $f8
/* 5B3C */ nop
/* 5B40 */ c.le.s $f16, $f8
/* 5B44 */ nop
/* 5B48 */ bc1fl  .L5CD4
/* 5B4C */ lui    $at, 0x4000
/* 5B50 */ lw     $t5, 0xA4($a3)
/* 5B54 */ andi   $t6, $t5, 0x4
/* 5B58 */ beql   $t6, $zero, .L5C40
/* 5B5C */ lw     $t4, 0xA0($a3)
/* 5B60 */ lw     $t7, 0xA0($a3)
/* 5B64 */ lui    $at, 0x3F80
/* 5B68 */ addiu  $a0, $sp, 0x28
/* 5B6C */ lh     $t8, 0x4($t7)
/* 5B70 */ addiu  $a1, $sp, 0x40
/* 5B74 */ mtc1   $t8, $f6
/* 5B78 */ nop
/* 5B7C */ cvt.s.w $f4, $f6
/* 5B80 */ swc1   $f4, 0x40($sp)
/* 5B84 */ lw     $t9, 0xA0($a3)
/* 5B88 */ lh     $t0, 0x6($t9)
/* 5B8C */ lw     $t9, GOT_vec3fRotate($gp)
/* 5B90 */ mtc1   $t0, $f10
/* 5B94 */ nop
/* 5B98 */ cvt.s.w $f8, $f10
/* 5B9C */ mtc1   $at, $f10
/* 5BA0 */ swc1   $f8, 0x44($sp)
/* 5BA4 */ lw     $t1, 0xA0($a3)
/* 5BA8 */ lh     $t2, 0x8($t1)
/* 5BAC */ swc1   $f18, 0x34($sp)
/* 5BB0 */ swc1   $f18, 0x38($sp)
/* 5BB4 */ mtc1   $t2, $f6
/* 5BB8 */ swc1   $f18, 0x3C($sp)
/* 5BBC */ sh     $zero, 0x2C($sp)
/* 5BC0 */ cvt.s.w $f4, $f6
/* 5BC4 */ sh     $zero, 0x2A($sp)
/* 5BC8 */ swc1   $f10, 0x30($sp)
/* 5BCC */ swc1   $f4, 0x48($sp)
/* 5BD0 */ lw     $t3, 0x4($a3)
/* 5BD4 */ lh     $t4, 0x0($t3)
/* 5BD8 */ sw     $a3, 0x50($sp)
/* 5BDC */ jalr   $t9
/* 5BE0 */ sh     $t4, 0x28($sp)
/* 5BE4 */ lwc1   $f8, 0x40($sp)
/* 5BE8 */ lw     $a3, 0x50($sp)
/* 5BEC */ lw     $gp, 0x18($sp)
/* 5BF0 */ trunc.w.s $f6, $f8
/* 5BF4 */ lw     $t7, 0xA0($a3)
/* 5BF8 */ lw     $at, GOT_D_80092C3C($gp)
/* 5BFC */ mfc1   $t6, $f6
/* 5C00 */ nop
/* 5C04 */ sh     $t6, 0x4($t7)
/* 5C08 */ lwc1   $f4, 0x44($sp)
/* 5C0C */ lw     $t0, 0xA0($a3)
/* 5C10 */ trunc.w.s $f10, $f4
/* 5C14 */ mfc1   $t9, $f10
/* 5C18 */ nop
/* 5C1C */ sh     $t9, 0x6($t0)
/* 5C20 */ lwc1   $f8, 0x48($sp)
/* 5C24 */ lw     $t3, 0xA0($a3)
/* 5C28 */ trunc.w.s $f6, $f8
/* 5C2C */ mfc1   $t2, $f6
/* 5C30 */ nop
/* 5C34 */ sh     $t2, 0x8($t3)
/* 5C38 */ lwc1   $f16, 0x0($at)
/* 5C3C */ lw     $t4, 0xA0($a3)
.L5C40:
/* 5C40 */ lw     $t6, 0x4($a3)
/* 5C44 */ lw     $v0, GOT_D_800BB198($gp)
/* 5C48 */ lh     $t5, 0x4($t4)
/* 5C4C */ lwc1   $f8, 0x18($t6)
/* 5C50 */ lw     $at, GOT_data($gp)
/* 5C54 */ mtc1   $t5, $f4
/* 5C58 */ nop
/* 5C5C */ cvt.s.w $f10, $f4
/* 5C60 */ add.s  $f6, $f10, $f8
/* 5C64 */ swc1   $f6, 0x0($v0)
/* 5C68 */ lw     $t7, 0xA0($a3)
/* 5C6C */ lw     $t9, 0x4($a3)
/* 5C70 */ lh     $t8, 0x6($t7)
/* 5C74 */ lwc1   $f8, 0x1C($t9)
/* 5C78 */ mtc1   $t8, $f4
/* 5C7C */ nop
/* 5C80 */ cvt.s.w $f10, $f4
/* 5C84 */ add.s  $f6, $f10, $f8
/* 5C88 */ swc1   $f6, 0x4($v0)
/* 5C8C */ lw     $t0, 0xA0($a3)
/* 5C90 */ lw     $t2, 0x4($a3)
/* 5C94 */ lh     $t1, 0x8($t0)
/* 5C98 */ lwc1   $f8, 0x20($t2)
/* 5C9C */ mtc1   $t1, $f4
/* 5CA0 */ nop
/* 5CA4 */ cvt.s.w $f10, $f4
/* 5CA8 */ add.s  $f6, $f10, $f8
/* 5CAC */ swc1   $f6, 0x8($v0)
/* 5CB0 */ lwc1   $f4, %lo(data_10)($at)
/* 5CB4 */ lw     $at, GOT_data($gp)
/* 5CB8 */ lwc1   $f10, %lo(data_C)($at)
/* 5CBC */ lw     $at, GOT_D_80092C3C($gp)
/* 5CC0 */ mul.s  $f8, $f4, $f10
/* 5CC4 */ sub.s  $f6, $f16, $f8
/* 5CC8 */ b      .L5E40
/* 5CCC */ swc1   $f6, 0x0($at)
/* 5CD0 */ lui    $at, 0x4000
.L5CD4:
/* 5CD4 */ mtc1   $at, $f4
/* 5CD8 */ nop
/* 5CDC */ c.eq.s $f4, $f16
/* 5CE0 */ nop
/* 5CE4 */ bc1fl  .L5E44
/* 5CE8 */ lw     $ra, 0x1C($sp)
/* 5CEC */ lw     $t3, 0xA4($a3)
/* 5CF0 */ andi   $t4, $t3, 0x4
/* 5CF4 */ beql   $t4, $zero, .L5DD4
/* 5CF8 */ lw     $t2, 0xA0($a3)
/* 5CFC */ lw     $t5, 0xA0($a3)
/* 5D00 */ lui    $at, 0x3F80
/* 5D04 */ addiu  $a0, $sp, 0x28
/* 5D08 */ lh     $t6, 0x4($t5)
/* 5D0C */ addiu  $a1, $sp, 0x40
/* 5D10 */ mtc1   $t6, $f10
/* 5D14 */ nop
/* 5D18 */ cvt.s.w $f8, $f10
/* 5D1C */ swc1   $f8, 0x40($sp)
/* 5D20 */ lw     $t7, 0xA0($a3)
/* 5D24 */ lh     $t8, 0x6($t7)
/* 5D28 */ mtc1   $t8, $f6
/* 5D2C */ nop
/* 5D30 */ cvt.s.w $f4, $f6
/* 5D34 */ mtc1   $at, $f6
/* 5D38 */ swc1   $f4, 0x44($sp)
/* 5D3C */ lw     $t9, 0xA0($a3)
/* 5D40 */ lh     $t0, 0x8($t9)
/* 5D44 */ swc1   $f18, 0x34($sp)
/* 5D48 */ swc1   $f18, 0x38($sp)
/* 5D4C */ mtc1   $t0, $f10
/* 5D50 */ swc1   $f18, 0x3C($sp)
/* 5D54 */ sh     $zero, 0x2C($sp)
/* 5D58 */ cvt.s.w $f8, $f10
/* 5D5C */ sh     $zero, 0x2A($sp)
/* 5D60 */ swc1   $f6, 0x30($sp)
/* 5D64 */ lw     $t9, GOT_vec3fRotate($gp)
/* 5D68 */ swc1   $f8, 0x48($sp)
/* 5D6C */ lw     $t1, 0x4($a3)
/* 5D70 */ lh     $t2, 0x0($t1)
/* 5D74 */ sw     $a3, 0x50($sp)
/* 5D78 */ jalr   $t9
/* 5D7C */ sh     $t2, 0x28($sp)
/* 5D80 */ lwc1   $f4, 0x40($sp)
/* 5D84 */ lw     $a3, 0x50($sp)
/* 5D88 */ lw     $gp, 0x18($sp)
/* 5D8C */ trunc.w.s $f10, $f4
/* 5D90 */ lw     $t5, 0xA0($a3)
/* 5D94 */ mfc1   $t4, $f10
/* 5D98 */ nop
/* 5D9C */ sh     $t4, 0x4($t5)
/* 5DA0 */ lwc1   $f8, 0x44($sp)
/* 5DA4 */ lw     $t8, 0xA0($a3)
/* 5DA8 */ trunc.w.s $f6, $f8
/* 5DAC */ mfc1   $t7, $f6
/* 5DB0 */ nop
/* 5DB4 */ sh     $t7, 0x6($t8)
/* 5DB8 */ lwc1   $f4, 0x48($sp)
/* 5DBC */ lw     $t1, 0xA0($a3)
/* 5DC0 */ trunc.w.s $f10, $f4
/* 5DC4 */ mfc1   $t0, $f10
/* 5DC8 */ nop
/* 5DCC */ sh     $t0, 0x8($t1)
/* 5DD0 */ lw     $t2, 0xA0($a3)
.L5DD4:
/* 5DD4 */ lw     $t4, 0x4($a3)
/* 5DD8 */ lw     $v0, GOT_D_800BB198($gp)
/* 5DDC */ lh     $t3, 0x4($t2)
/* 5DE0 */ lwc1   $f4, 0x18($t4)
/* 5DE4 */ mtc1   $t3, $f8
/* 5DE8 */ nop
/* 5DEC */ cvt.s.w $f6, $f8
/* 5DF0 */ add.s  $f10, $f6, $f4
/* 5DF4 */ swc1   $f10, 0x0($v0)
/* 5DF8 */ lw     $t5, 0xA0($a3)
/* 5DFC */ lw     $t7, 0x4($a3)
/* 5E00 */ lh     $t6, 0x6($t5)
/* 5E04 */ lwc1   $f4, 0x1C($t7)
/* 5E08 */ mtc1   $t6, $f8
/* 5E0C */ nop
/* 5E10 */ cvt.s.w $f6, $f8
/* 5E14 */ add.s  $f10, $f6, $f4
/* 5E18 */ swc1   $f10, 0x4($v0)
/* 5E1C */ lw     $t8, 0xA0($a3)
/* 5E20 */ lw     $t0, 0x4($a3)
/* 5E24 */ lh     $t9, 0x8($t8)
/* 5E28 */ lwc1   $f4, 0x20($t0)
/* 5E2C */ mtc1   $t9, $f8
/* 5E30 */ nop
/* 5E34 */ cvt.s.w $f6, $f8
/* 5E38 */ add.s  $f10, $f6, $f4
/* 5E3C */ swc1   $f10, 0x8($v0)
.L5E40:
/* 5E40 */ lw     $ra, 0x1C($sp)
.L5E44:
/* 5E44 */ addiu  $sp, $sp, 0x50
/* 5E48 */ jr     $ra
/* 5E4C */ nop

# Step: moves the effect over a time.
glabel modgfxStepMove
/* 5E50 */ lui    $gp, 0x0
/* 5E54 */ ori    $gp, $gp, 0x0
/* 5E58 */ nop
/* 5E5C */ addiu  $sp, $sp, -0x40
/* 5E60 */ sw     $s0, 0x14($sp)
/* 5E64 */ sw     $a3, 0x4C($sp)
/* 5E68 */ or     $a3, $a0, $zero
/* 5E6C */ or     $s0, $a1, $zero
/* 5E70 */ sw     $ra, 0x1C($sp)
/* 5E74 */ sw     $gp, 0x18($sp)
/* 5E78 */ sw     $a0, 0x40($sp)
/* 5E7C */ addiu  $at, $zero, 0x1
/* 5E80 */ bne    $a2, $at, .L5F98
/* 5E84 */ nop
/* 5E88 */ lh     $t6, 0xFC($a3)
/* 5E8C */ sll    $t7, $t6, 1
/* 5E90 */ addu   $t8, $a3, $t7
/* 5E94 */ lh     $t9, 0xEE($t8)
/* 5E98 */ bnel   $t9, $zero, .L5F34
/* 5E9C */ lh     $t8, 0xFE($a3)
/* 5EA0 */ lw     $v0, 0xA4($a3)
/* 5EA4 */ andi   $t0, $v0, 0x4
/* 5EA8 */ bnez   $t0, .L5EB8
/* 5EAC */ sll    $t1, $v0, 12
/* 5EB0 */ bgezl  $t1, .L5F18
/* 5EB4 */ lwc1   $f6, 0x4($s0)
.L5EB8:
/* 5EB8 */ mtc1   $zero, $f0
/* 5EBC */ lui    $at, 0x3F80
/* 5EC0 */ mtc1   $at, $f4
/* 5EC4 */ swc1   $f0, 0x34($sp)
/* 5EC8 */ swc1   $f0, 0x38($sp)
/* 5ECC */ swc1   $f0, 0x3C($sp)
/* 5ED0 */ swc1   $f4, 0x30($sp)
/* 5ED4 */ lw     $t2, 0x4($a3)
/* 5ED8 */ lw     $t9, GOT_vec3fRotate($gp)
/* 5EDC */ addiu  $a0, $sp, 0x28
/* 5EE0 */ lh     $t3, 0x0($t2)
/* 5EE4 */ addiu  $a1, $s0, 0x4
/* 5EE8 */ sh     $t3, 0x28($sp)
/* 5EEC */ lw     $t4, 0x4($a3)
/* 5EF0 */ lh     $t5, 0x0($t4)
/* 5EF4 */ sh     $t5, 0x2A($sp)
/* 5EF8 */ lw     $t6, 0x4($a3)
/* 5EFC */ lh     $t7, 0x0($t6)
/* 5F00 */ sw     $a3, 0x40($sp)
/* 5F04 */ jalr   $t9
/* 5F08 */ sh     $t7, 0x2C($sp)
/* 5F0C */ lw     $gp, 0x18($sp)
/* 5F10 */ lw     $a3, 0x40($sp)
/* 5F14 */ lwc1   $f6, 0x4($s0)
.L5F18:
/* 5F18 */ swc1   $f6, 0x24($a3)
/* 5F1C */ lwc1   $f8, 0x8($s0)
/* 5F20 */ swc1   $f8, 0x28($a3)
/* 5F24 */ lwc1   $f10, 0xC($s0)
/* 5F28 */ b      .L5F64
/* 5F2C */ swc1   $f10, 0x2C($a3)
/* 5F30 */ lh     $t8, 0xFE($a3)
.L5F34:
/* 5F34 */ lwc1   $f18, 0x4($s0)
/* 5F38 */ mtc1   $t8, $f16
/* 5F3C */ nop
/* 5F40 */ cvt.s.w $f0, $f16
/* 5F44 */ div.s  $f4, $f18, $f0
/* 5F48 */ swc1   $f4, 0x24($a3)
/* 5F4C */ lwc1   $f6, 0x8($s0)
/* 5F50 */ div.s  $f8, $f6, $f0
/* 5F54 */ swc1   $f8, 0x28($a3)
/* 5F58 */ lwc1   $f10, 0xC($s0)
/* 5F5C */ div.s  $f16, $f10, $f0
/* 5F60 */ swc1   $f16, 0x2C($a3)
.L5F64:
/* 5F64 */ lwc1   $f18, 0x60($a3)
/* 5F68 */ lwc1   $f4, 0x24($a3)
/* 5F6C */ lwc1   $f8, 0x64($a3)
/* 5F70 */ lwc1   $f10, 0x28($a3)
/* 5F74 */ add.s  $f6, $f18, $f4
/* 5F78 */ lwc1   $f4, 0x2C($a3)
/* 5F7C */ lwc1   $f18, 0x68($a3)
/* 5F80 */ add.s  $f16, $f8, $f10
/* 5F84 */ swc1   $f6, 0x60($a3)
/* 5F88 */ add.s  $f6, $f18, $f4
/* 5F8C */ swc1   $f16, 0x64($a3)
/* 5F90 */ b      .L5FE8
/* 5F94 */ swc1   $f6, 0x68($a3)
.L5F98:
/* 5F98 */ lw     $v0, GOT_data($gp)
/* 5F9C */ lwc1   $f8, 0x24($a3)
/* 5FA0 */ lwc1   $f18, 0x60($a3)
/* 5FA4 */ addiu  $v0, $v0, %lo(data_C)
/* 5FA8 */ lwc1   $f10, 0x0($v0)
/* 5FAC */ lwc1   $f6, 0x28($a3)
/* 5FB0 */ mul.s  $f16, $f8, $f10
/* 5FB4 */ add.s  $f4, $f18, $f16
/* 5FB8 */ lwc1   $f18, 0x64($a3)
/* 5FBC */ swc1   $f4, 0x60($a3)
/* 5FC0 */ lwc1   $f8, 0x0($v0)
/* 5FC4 */ lwc1   $f4, 0x2C($a3)
/* 5FC8 */ mul.s  $f10, $f6, $f8
/* 5FCC */ add.s  $f16, $f18, $f10
/* 5FD0 */ lwc1   $f18, 0x68($a3)
/* 5FD4 */ swc1   $f16, 0x64($a3)
/* 5FD8 */ lwc1   $f6, 0x0($v0)
/* 5FDC */ mul.s  $f8, $f4, $f6
/* 5FE0 */ add.s  $f10, $f18, $f8
/* 5FE4 */ swc1   $f10, 0x68($a3)
.L5FE8:
/* 5FE8 */ lw     $ra, 0x1C($sp)
/* 5FEC */ lw     $s0, 0x14($sp)
/* 5FF0 */ addiu  $sp, $sp, 0x40
/* 5FF4 */ jr     $ra
/* 5FF8 */ nop

# Step: adds to the speed.
glabel modgfxStepAccelerate
/* 5FFC */ lui    $gp, 0x0
/* 6000 */ ori    $gp, $gp, 0x0
/* 6004 */ nop
/* 6008 */ lw     $v0, GOT_data($gp)
/* 600C */ sw     $a2, 0x8($sp)
/* 6010 */ sw     $a3, 0xC($sp)
/* 6014 */ addiu  $v0, $v0, %lo(data_C)
/* 6018 */ lwc1   $f4, 0x4($a1)
/* 601C */ lwc1   $f6, 0x0($v0)
/* 6020 */ lwc1   $f10, 0x24($a0)
/* 6024 */ mul.s  $f8, $f4, $f6
/* 6028 */ add.s  $f16, $f10, $f8
/* 602C */ lwc1   $f10, 0x28($a0)
/* 6030 */ swc1   $f16, 0x24($a0)
/* 6034 */ lwc1   $f4, 0x0($v0)
/* 6038 */ lwc1   $f18, 0x8($a1)
/* 603C */ mul.s  $f6, $f18, $f4
/* 6040 */ add.s  $f8, $f10, $f6
/* 6044 */ lwc1   $f10, 0x2C($a0)
/* 6048 */ swc1   $f8, 0x28($a0)
/* 604C */ lwc1   $f18, 0x0($v0)
/* 6050 */ lwc1   $f16, 0xC($a1)
/* 6054 */ mul.s  $f4, $f16, $f18
/* 6058 */ add.s  $f6, $f10, $f4
/* 605C */ swc1   $f6, 0x2C($a0)
/* 6060 */ jr     $ra
/* 6064 */ nop

# Step: adds to the turning angles each frame.
glabel modgfxStepSpin
/* 6068 */ lui    $gp, 0x0
/* 606C */ ori    $gp, $gp, 0x0
/* 6070 */ nop
/* 6074 */ lw     $v0, GOT_data($gp)
/* 6078 */ sw     $a2, 0x8($sp)
/* 607C */ sw     $a3, 0xC($sp)
/* 6080 */ addiu  $v0, $v0, %lo(data_C)
/* 6084 */ lwc1   $f4, 0x4($a1)
/* 6088 */ lwc1   $f6, 0x0($v0)
/* 608C */ lh     $t0, 0x106($a0)
/* 6090 */ lh     $t6, 0x108($a0)
/* 6094 */ mul.s  $f8, $f4, $f6
/* 6098 */ lh     $t2, 0x10A($a0)
/* 609C */ trunc.w.s $f10, $f8
/* 60A0 */ mfc1   $t9, $f10
/* 60A4 */ nop
/* 60A8 */ addu   $t1, $t0, $t9
/* 60AC */ sh     $t1, 0x106($a0)
/* 60B0 */ lwc1   $f18, 0x0($v0)
/* 60B4 */ lwc1   $f16, 0x8($a1)
/* 60B8 */ mul.s  $f4, $f16, $f18
/* 60BC */ trunc.w.s $f6, $f4
/* 60C0 */ mfc1   $t5, $f6
/* 60C4 */ nop
/* 60C8 */ addu   $t7, $t6, $t5
/* 60CC */ sh     $t7, 0x108($a0)
/* 60D0 */ lwc1   $f10, 0x0($v0)
/* 60D4 */ lwc1   $f8, 0xC($a1)
/* 60D8 */ mul.s  $f16, $f8, $f10
/* 60DC */ trunc.w.s $f18, $f16
/* 60E0 */ mfc1   $t0, $f18
/* 60E4 */ nop
/* 60E8 */ sll    $t9, $t0, 16
/* 60EC */ sra    $t1, $t9, 16
/* 60F0 */ addu   $t3, $t2, $t1
/* 60F4 */ sh     $t3, 0x10A($a0)
/* 60F8 */ jr     $ra
/* 60FC */ nop

# Step: changes the colour of points over a time.
glabel modgfxStepColour
/* 6100 */ lui    $gp, 0x0
/* 6104 */ ori    $gp, $gp, 0x0
/* 6108 */ nop
/* 610C */ sw     $a3, 0xC($sp)
/* 6110 */ lbu    $t6, 0x130($a0)
/* 6114 */ addiu  $at, $zero, 0x1
/* 6118 */ sll    $t7, $t6, 2
/* 611C */ addu   $t8, $a0, $t7
/* 6120 */ bne    $a2, $at, .L62B4
/* 6124 */ lw     $v0, 0x78($t8)
/* 6128 */ lh     $v1, 0xFE($a0)
/* 612C */ lwc1   $f0, 0x4($a1)
/* 6130 */ lwc1   $f2, 0x8($a1)
/* 6134 */ beqz   $v1, .L6298
/* 6138 */ lwc1   $f12, 0xC($a1)
/* 613C */ lw     $t9, 0x10($a1)
/* 6140 */ lui    $at, 0x4F80
/* 6144 */ lh     $t0, 0x0($t9)
/* 6148 */ sll    $t1, $t0, 4
/* 614C */ addu   $t2, $v0, $t1
/* 6150 */ lbu    $t3, 0xC($t2)
/* 6154 */ mtc1   $t3, $f4
/* 6158 */ bgez   $t3, .L616C
/* 615C */ cvt.s.w $f6, $f4
/* 6160 */ mtc1   $at, $f8
/* 6164 */ nop
/* 6168 */ add.s  $f6, $f6, $f8
.L616C:
/* 616C */ swc1   $f6, 0xBC($a0)
/* 6170 */ lw     $t4, 0x10($a1)
/* 6174 */ lui    $at, 0x4F80
/* 6178 */ lh     $t5, 0x0($t4)
/* 617C */ sll    $t6, $t5, 4
/* 6180 */ addu   $t7, $v0, $t6
/* 6184 */ lbu    $t8, 0xD($t7)
/* 6188 */ mtc1   $t8, $f10
/* 618C */ bgez   $t8, .L61A0
/* 6190 */ cvt.s.w $f16, $f10
/* 6194 */ mtc1   $at, $f18
/* 6198 */ nop
/* 619C */ add.s  $f16, $f16, $f18
.L61A0:
/* 61A0 */ swc1   $f16, 0xC0($a0)
/* 61A4 */ lw     $t9, 0x10($a1)
/* 61A8 */ lui    $at, 0x4F80
/* 61AC */ lh     $t0, 0x0($t9)
/* 61B0 */ sll    $t1, $t0, 4
/* 61B4 */ addu   $t2, $v0, $t1
/* 61B8 */ lbu    $t3, 0xE($t2)
/* 61BC */ mtc1   $t3, $f4
/* 61C0 */ bgez   $t3, .L61D4
/* 61C4 */ cvt.s.w $f8, $f4
/* 61C8 */ mtc1   $at, $f6
/* 61CC */ nop
/* 61D0 */ add.s  $f8, $f8, $f6
.L61D4:
/* 61D4 */ swc1   $f8, 0xC4($a0)
/* 61D8 */ lw     $t4, 0x10($a1)
/* 61DC */ mtc1   $v1, $f10
/* 61E0 */ lui    $at, 0x4F80
/* 61E4 */ lh     $t5, 0x0($t4)
/* 61E8 */ cvt.s.w $f14, $f10
/* 61EC */ sll    $t6, $t5, 4
/* 61F0 */ addu   $t7, $v0, $t6
/* 61F4 */ lbu    $t8, 0xC($t7)
/* 61F8 */ mtc1   $t8, $f18
/* 61FC */ bgez   $t8, .L6210
/* 6200 */ cvt.s.w $f16, $f18
/* 6204 */ mtc1   $at, $f4
/* 6208 */ nop
/* 620C */ add.s  $f16, $f16, $f4
.L6210:
/* 6210 */ sub.s  $f6, $f0, $f16
/* 6214 */ lui    $at, 0x4F80
/* 6218 */ div.s  $f8, $f6, $f14
/* 621C */ swc1   $f8, 0xC8($a0)
/* 6220 */ lw     $t9, 0x10($a1)
/* 6224 */ lh     $t0, 0x0($t9)
/* 6228 */ sll    $t1, $t0, 4
/* 622C */ addu   $t2, $v0, $t1
/* 6230 */ lbu    $t3, 0xD($t2)
/* 6234 */ mtc1   $t3, $f10
/* 6238 */ bgez   $t3, .L624C
/* 623C */ cvt.s.w $f18, $f10
/* 6240 */ mtc1   $at, $f4
/* 6244 */ nop
/* 6248 */ add.s  $f18, $f18, $f4
.L624C:
/* 624C */ sub.s  $f16, $f2, $f18
/* 6250 */ lui    $at, 0x4F80
/* 6254 */ div.s  $f6, $f16, $f14
/* 6258 */ swc1   $f6, 0xCC($a0)
/* 625C */ lw     $t4, 0x10($a1)
/* 6260 */ lh     $t5, 0x0($t4)
/* 6264 */ sll    $t6, $t5, 4
/* 6268 */ addu   $t7, $v0, $t6
/* 626C */ lbu    $t8, 0xE($t7)
/* 6270 */ mtc1   $t8, $f8
/* 6274 */ bgez   $t8, .L6288
/* 6278 */ cvt.s.w $f10, $f8
/* 627C */ mtc1   $at, $f4
/* 6280 */ nop
/* 6284 */ add.s  $f10, $f10, $f4
.L6288:
/* 6288 */ sub.s  $f18, $f12, $f10
/* 628C */ div.s  $f16, $f18, $f14
/* 6290 */ b      .L62B4
/* 6294 */ swc1   $f16, 0xD0($a0)
.L6298:
/* 6298 */ mtc1   $zero, $f14
/* 629C */ swc1   $f0, 0xBC($a0)
/* 62A0 */ swc1   $f2, 0xC0($a0)
/* 62A4 */ swc1   $f12, 0xC4($a0)
/* 62A8 */ swc1   $f14, 0xC8($a0)
/* 62AC */ swc1   $f14, 0xCC($a0)
/* 62B0 */ swc1   $f14, 0xD0($a0)
.L62B4:
/* 62B4 */ lwc1   $f6, 0xBC($a0)
/* 62B8 */ lwc1   $f8, 0xC8($a0)
/* 62BC */ mtc1   $zero, $f14
/* 62C0 */ lwc1   $f10, 0xC0($a0)
/* 62C4 */ add.s  $f4, $f6, $f8
/* 62C8 */ lwc1   $f18, 0xCC($a0)
/* 62CC */ lwc1   $f8, 0xD0($a0)
/* 62D0 */ lwc1   $f6, 0xC4($a0)
/* 62D4 */ swc1   $f4, 0xBC($a0)
/* 62D8 */ lwc1   $f0, 0xBC($a0)
/* 62DC */ add.s  $f16, $f10, $f18
/* 62E0 */ lui    $at, 0x437F
/* 62E4 */ or     $a2, $zero, $zero
/* 62E8 */ c.lt.s $f0, $f14
/* 62EC */ swc1   $f16, 0xC0($a0)
/* 62F0 */ add.s  $f4, $f6, $f8
/* 62F4 */ bc1f   .L630C
/* 62F8 */ swc1   $f4, 0xC4($a0)
/* 62FC */ lui    $at, 0x437F
/* 6300 */ mtc1   $at, $f2
/* 6304 */ b      .L6328
/* 6308 */ swc1   $f14, 0xBC($a0)
.L630C:
/* 630C */ mtc1   $at, $f2
/* 6310 */ nop
/* 6314 */ c.lt.s $f2, $f0
/* 6318 */ nop
/* 631C */ bc1fl  .L632C
/* 6320 */ lwc1   $f0, 0xC0($a0)
/* 6324 */ swc1   $f2, 0xBC($a0)
.L6328:
/* 6328 */ lwc1   $f0, 0xC0($a0)
.L632C:
/* 632C */ c.lt.s $f0, $f14
/* 6330 */ nop
/* 6334 */ bc1fl  .L6348
/* 6338 */ c.lt.s $f2, $f0
/* 633C */ b      .L6358
/* 6340 */ swc1   $f14, 0xC0($a0)
/* 6344 */ c.lt.s $f2, $f0
.L6348:
/* 6348 */ nop
/* 634C */ bc1fl  .L635C
/* 6350 */ lwc1   $f0, 0xC4($a0)
/* 6354 */ swc1   $f2, 0xC0($a0)
.L6358:
/* 6358 */ lwc1   $f0, 0xC4($a0)
.L635C:
/* 635C */ c.lt.s $f0, $f14
/* 6360 */ nop
/* 6364 */ bc1fl  .L6378
/* 6368 */ c.lt.s $f2, $f0
/* 636C */ b      .L6388
/* 6370 */ swc1   $f14, 0xC4($a0)
/* 6374 */ c.lt.s $f2, $f0
.L6378:
/* 6378 */ nop
/* 637C */ bc1fl  .L638C
/* 6380 */ lh     $t9, 0x14($a1)
/* 6384 */ swc1   $f2, 0xC4($a0)
.L6388:
/* 6388 */ lh     $t9, 0x14($a1)
.L638C:
/* 638C */ or     $v1, $zero, $zero
/* 6390 */ blez   $t9, .L641C
/* 6394 */ nop
/* 6398 */ lwc1   $f10, 0xBC($a0)
.L639C:
/* 639C */ lw     $t4, 0x10($a1)
/* 63A0 */ addiu  $v1, $v1, 0x1
/* 63A4 */ trunc.w.s $f18, $f10
/* 63A8 */ addu   $t5, $t4, $a2
/* 63AC */ lh     $t6, 0x0($t5)
/* 63B0 */ mfc1   $t1, $f18
/* 63B4 */ sll    $t7, $t6, 4
/* 63B8 */ addu   $t8, $v0, $t7
/* 63BC */ sb     $t1, 0xC($t8)
/* 63C0 */ lwc1   $f16, 0xC0($a0)
/* 63C4 */ lw     $t4, 0x10($a1)
/* 63C8 */ trunc.w.s $f6, $f16
/* 63CC */ addu   $t5, $t4, $a2
/* 63D0 */ lh     $t6, 0x0($t5)
/* 63D4 */ mfc1   $t2, $f6
/* 63D8 */ sll    $t7, $t6, 4
/* 63DC */ addu   $t3, $v0, $t7
/* 63E0 */ sb     $t2, 0xD($t3)
/* 63E4 */ lwc1   $f8, 0xC4($a0)
/* 63E8 */ lw     $t4, 0x10($a1)
/* 63EC */ trunc.w.s $f4, $f8
/* 63F0 */ addu   $t5, $t4, $a2
/* 63F4 */ lh     $t6, 0x0($t5)
/* 63F8 */ addiu  $a2, $a2, 0x2
/* 63FC */ mfc1   $t9, $f4
/* 6400 */ sll    $t7, $t6, 4
/* 6404 */ addu   $t2, $v0, $t7
/* 6408 */ sb     $t9, 0xE($t2)
/* 640C */ lh     $t3, 0x14($a1)
/* 6410 */ slt    $at, $v1, $t3
/* 6414 */ bnel   $at, $zero, .L639C
/* 6418 */ lwc1   $f10, 0xBC($a0)
.L641C:
/* 641C */ jr     $ra
/* 6420 */ nop

# The points as they are now become the original points; scales are reset.
glabel modgfxKeepPoints
/* 6424 */ lui    $gp, 0x0
/* 6428 */ ori    $gp, $gp, 0x0
/* 642C */ nop
/* 6430 */ sw     $a1, 0x4($sp)
/* 6434 */ lbu    $t6, 0x130($a0)
/* 6438 */ lh     $t0, 0xEA($a0)
/* 643C */ lw     $v1, 0x80($a0)
/* 6440 */ sll    $t7, $t6, 2
/* 6444 */ negu   $t8, $t7
/* 6448 */ addu   $t9, $a0, $t8
/* 644C */ lw     $v0, 0x7C($t9)
/* 6450 */ blez   $t0, .L64AC
/* 6454 */ or     $a1, $zero, $zero
/* 6458 */ lh     $t1, 0x0($v0)
.L645C:
/* 645C */ addiu  $a1, $a1, 0x1
/* 6460 */ addiu  $v1, $v1, 0x10
/* 6464 */ sh     $t1, -0x10($v1)
/* 6468 */ lh     $t2, 0x2($v0)
/* 646C */ addiu  $v0, $v0, 0x10
/* 6470 */ sh     $t2, -0xE($v1)
/* 6474 */ lh     $t3, -0xC($v0)
/* 6478 */ sh     $t3, -0xC($v1)
/* 647C */ lbu    $t4, -0x4($v0)
/* 6480 */ sb     $t4, -0x4($v1)
/* 6484 */ lbu    $t5, -0x3($v0)
/* 6488 */ sb     $t5, -0x3($v1)
/* 648C */ lbu    $t6, -0x2($v0)
/* 6490 */ sb     $t6, -0x2($v1)
/* 6494 */ lbu    $t7, -0x1($v0)
/* 6498 */ sb     $t7, -0x1($v1)
/* 649C */ lh     $t8, 0xEA($a0)
/* 64A0 */ slt    $at, $a1, $t8
/* 64A4 */ bnel   $at, $zero, .L645C
/* 64A8 */ lh     $t1, 0x0($v0)
.L64AC:
/* 64AC */ mtc1   $zero, $f18
/* 64B0 */ lui    $at, 0x3F80
/* 64B4 */ mtc1   $at, $f16
/* 64B8 */ swc1   $f18, 0x3C($a0)
/* 64BC */ swc1   $f18, 0x40($a0)
/* 64C0 */ swc1   $f16, 0x30($a0)
/* 64C4 */ swc1   $f16, 0x34($a0)
/* 64C8 */ swc1   $f16, 0x38($a0)
/* 64CC */ swc1   $f18, 0x44($a0)
/* 64D0 */ swc1   $f16, 0x48($a0)
/* 64D4 */ swc1   $f16, 0x4C($a0)
/* 64D8 */ swc1   $f16, 0x50($a0)
/* 64DC */ swc1   $f18, 0x54($a0)
/* 64E0 */ swc1   $f18, 0x58($a0)
/* 64E4 */ swc1   $f18, 0x5C($a0)
/* 64E8 */ jr     $ra
/* 64EC */ nop

# Step: moves the texture coordinates and wraps them at the texture size.
glabel modgfxStepScroll
/* 64F0 */ lui    $gp, 0x0
/* 64F4 */ ori    $gp, $gp, 0x0
/* 64F8 */ nop
/* 64FC */ addiu  $sp, $sp, -0x58
/* 6500 */ lui    $at, 0x4200
/* 6504 */ mtc1   $at, $f18
/* 6508 */ sw     $s5, 0x1C($sp)
/* 650C */ sw     $s4, 0x18($sp)
/* 6510 */ sw     $s3, 0x14($sp)
/* 6514 */ sw     $s2, 0x10($sp)
/* 6518 */ sw     $s1, 0xC($sp)
/* 651C */ sw     $s0, 0x8($sp)
/* 6520 */ sw     $a2, 0x60($sp)
/* 6524 */ sw     $a3, 0x64($sp)
/* 6528 */ lw     $at, GOT_data($gp)
/* 652C */ lwc1   $f0, 0x4($a1)
/* 6530 */ lwc1   $f14, 0x8($a1)
/* 6534 */ lwc1   $f2, %lo(data_C)($at)
/* 6538 */ lbu    $t8, 0x130($a0)
/* 653C */ or     $t0, $zero, $zero
/* 6540 */ mul.s  $f4, $f0, $f2
/* 6544 */ sw     $t8, 0x24($sp)
/* 6548 */ sll    $t6, $t8, 2
/* 654C */ addu   $t7, $a0, $t6
/* 6550 */ sll    $t8, $t8, 2
/* 6554 */ lw     $t9, 0x98($a0)
/* 6558 */ lw     $v0, 0x78($t7)
/* 655C */ trunc.w.s $f6, $f4
/* 6560 */ negu   $t6, $t8
/* 6564 */ addu   $t7, $a0, $t6
/* 6568 */ lw     $a2, 0x7C($t7)
/* 656C */ mfc1   $t4, $f6
/* 6570 */ sw     $t9, 0x24($sp)
/* 6574 */ lbu    $t2, 0x0($t9)
/* 6578 */ mtc1   $t4, $f8
/* 657C */ lbu    $t3, 0x1($t9)
/* 6580 */ lh     $v1, 0xEA($a0)
/* 6584 */ cvt.s.w $f10, $f8
/* 6588 */ sll    $t6, $t2, 6
/* 658C */ sll    $t7, $t3, 6
/* 6590 */ or     $t2, $t6, $zero
/* 6594 */ or     $t3, $t7, $zero
/* 6598 */ or     $t1, $zero, $zero
/* 659C */ sub.s  $f4, $f0, $f10
/* 65A0 */ or     $a3, $zero, $zero
/* 65A4 */ mul.s  $f12, $f4, $f18
/* 65A8 */ nop
/* 65AC */ mul.s  $f6, $f14, $f2
/* 65B0 */ trunc.w.s $f8, $f6
/* 65B4 */ mfc1   $t5, $f8
/* 65B8 */ nop
/* 65BC */ mtc1   $t5, $f10
/* 65C0 */ nop
/* 65C4 */ cvt.s.w $f4, $f10
/* 65C8 */ sub.s  $f6, $f14, $f4
/* 65CC */ mul.s  $f16, $f6, $f18
/* 65D0 */ blez   $v1, .L66C0
/* 65D4 */ nop
/* 65D8 */ trunc.w.s $f8, $f12
/* 65DC */ sll    $s0, $t4, 5
/* 65E0 */ negu   $s2, $t6
/* 65E4 */ trunc.w.s $f10, $f16
/* 65E8 */ mfc1   $s1, $f8
/* 65EC */ sll    $s3, $t5, 5
/* 65F0 */ negu   $s5, $t7
/* 65F4 */ mfc1   $s4, $f10
/* 65F8 */ nop
.L65FC:
/* 65FC */ lh     $t8, 0x8($a2)
/* 6600 */ sh     $t8, 0x8($v0)
/* 6604 */ lh     $t9, 0x8($v0)
/* 6608 */ lh     $t7, 0xA($a2)
/* 660C */ addu   $t6, $t9, $s0
/* 6610 */ addu   $t8, $t6, $s1
/* 6614 */ sh     $t8, 0x8($v0)
/* 6618 */ lh     $a1, 0x8($v0)
/* 661C */ sh     $t7, 0xA($v0)
/* 6620 */ slt    $at, $t2, $a1
/* 6624 */ beql   $at, $zero, .L663C
/* 6628 */ slt    $at, $a1, $s2
/* 662C */ addiu  $t0, $t0, 0x1
/* 6630 */ andi   $t7, $t0, 0xFF
/* 6634 */ or     $t0, $t7, $zero
/* 6638 */ slt    $at, $a1, $s2
.L663C:
/* 663C */ beql   $at, $zero, .L6654
/* 6640 */ lh     $t6, 0xA($v0)
/* 6644 */ addiu  $t0, $t0, 0x1
/* 6648 */ andi   $t9, $t0, 0xFF
/* 664C */ or     $t0, $t9, $zero
/* 6650 */ lh     $t6, 0xA($v0)
.L6654:
/* 6654 */ addu   $t8, $t6, $s3
/* 6658 */ addu   $t7, $t8, $s4
/* 665C */ sh     $t7, 0xA($v0)
/* 6660 */ lh     $a1, 0xA($v0)
/* 6664 */ slt    $at, $t3, $a1
/* 6668 */ beql   $at, $zero, .L6680
/* 666C */ slt    $at, $a1, $s5
/* 6670 */ addiu  $t1, $t1, 0x1
/* 6674 */ andi   $t9, $t1, 0xFF
/* 6678 */ or     $t1, $t9, $zero
/* 667C */ slt    $at, $a1, $s5
.L6680:
/* 6680 */ beql   $at, $zero, .L6698
/* 6684 */ lh     $v1, 0xEA($a0)
/* 6688 */ addiu  $t1, $t1, 0x1
/* 668C */ andi   $t6, $t1, 0xFF
/* 6690 */ or     $t1, $t6, $zero
/* 6694 */ lh     $v1, 0xEA($a0)
.L6698:
/* 6698 */ addiu  $a3, $a3, 0x1
/* 669C */ addiu  $v0, $v0, 0x10
/* 66A0 */ slt    $at, $a3, $v1
/* 66A4 */ bnez   $at, .L65FC
/* 66A8 */ addiu  $a2, $a2, 0x10
/* 66AC */ lbu    $t8, 0x130($a0)
/* 66B0 */ or     $a3, $zero, $zero
/* 66B4 */ sll    $t7, $t8, 2
/* 66B8 */ addu   $t9, $a0, $t7
/* 66BC */ lw     $v0, 0x78($t9)
.L66C0:
/* 66C0 */ blez   $v1, .L6738
/* 66C4 */ or     $a2, $t0, $zero
/* 66C8 */ or     $t4, $t1, $zero
.L66CC:
/* 66CC */ bne    $v1, $a2, .L66FC
/* 66D0 */ addiu  $a3, $a3, 0x1
/* 66D4 */ lh     $a1, 0x8($v0)
/* 66D8 */ slt    $at, $t2, $a1
/* 66DC */ beqz   $at, .L66F4
/* 66E0 */ addu   $t8, $a1, $t2
/* 66E4 */ subu   $t6, $a1, $t2
/* 66E8 */ sh     $t6, 0x8($v0)
/* 66EC */ b      .L66FC
/* 66F0 */ lh     $v1, 0xEA($a0)
.L66F4:
/* 66F4 */ sh     $t8, 0x8($v0)
/* 66F8 */ lh     $v1, 0xEA($a0)
.L66FC:
/* 66FC */ bnel   $v1, $t4, .L6730
/* 6700 */ slt    $at, $a3, $v1
/* 6704 */ lh     $a1, 0xA($v0)
/* 6708 */ slt    $at, $t3, $a1
/* 670C */ beqz   $at, .L6720
/* 6710 */ subu   $t7, $a1, $t3
/* 6714 */ sh     $t7, 0xA($v0)
/* 6718 */ b      .L672C
/* 671C */ lh     $v1, 0xEA($a0)
.L6720:
/* 6720 */ addu   $t9, $a1, $t3
/* 6724 */ sh     $t9, 0xA($v0)
/* 6728 */ lh     $v1, 0xEA($a0)
.L672C:
/* 672C */ slt    $at, $a3, $v1
.L6730:
/* 6730 */ bnez   $at, .L66CC
/* 6734 */ addiu  $v0, $v0, 0x10
.L6738:
/* 6738 */ lw     $s0, 0x8($sp)
/* 673C */ lw     $s1, 0xC($sp)
/* 6740 */ lw     $s2, 0x10($sp)
/* 6744 */ lw     $s3, 0x14($sp)
/* 6748 */ lw     $s4, 0x18($sp)
/* 674C */ lw     $s5, 0x1C($sp)
/* 6750 */ jr     $ra
/* 6754 */ addiu  $sp, $sp, 0x58

# Step: starts or ends the light of an effect.
glabel modgfxStepNewLight
/* 6758 */ lui    $gp, 0x0
/* 675C */ ori    $gp, $gp, 0x0
/* 6760 */ nop
/* 6764 */ addiu  $sp, $sp, -0x50
/* 6768 */ sw     $s0, 0x20($sp)
/* 676C */ or     $s0, $a0, $zero
/* 6770 */ sw     $ra, 0x2C($sp)
/* 6774 */ sw     $gp, 0x28($sp)
/* 6778 */ sw     $s1, 0x24($sp)
/* 677C */ sw     $a1, 0x54($sp)
/* 6780 */ sw     $a3, 0x5C($sp)
/* 6784 */ lw     $v0, 0x4($s0)
/* 6788 */ addiu  $at, $zero, 0x1
/* 678C */ beql   $v0, $zero, .L6BD8
/* 6790 */ lw     $ra, 0x2C($sp)
/* 6794 */ bne    $a2, $at, .L69A4
/* 6798 */ or     $s1, $v0, $zero
/* 679C */ lw     $t6, 0x5C($sp)
/* 67A0 */ lw     $t7, 0x54($sp)
/* 67A4 */ beql   $t6, $zero, .L69A8
/* 67A8 */ lw     $t1, 0x54($sp)
/* 67AC */ lw     $t8, 0x0($t7)
/* 67B0 */ andi   $t9, $t8, 0x8000
/* 67B4 */ beql   $t9, $zero, .L69A8
/* 67B8 */ lw     $t1, 0x54($sp)
/* 67BC */ sw     $zero, 0xA0($s0)
/* 67C0 */ lw     $t9, GOT_mmAlloc($gp)
/* 67C4 */ addiu  $a0, $zero, 0x28
/* 67C8 */ addiu  $a1, $zero, 0x12
/* 67CC */ jalr   $t9
/* 67D0 */ or     $a2, $zero, $zero
/* 67D4 */ lw     $gp, 0x28($sp)
/* 67D8 */ beqz   $v0, .L6BD4
/* 67DC */ sw     $v0, 0xA0($s0)
/* 67E0 */ lw     $v1, 0x54($sp)
/* 67E4 */ addiu  $t2, $zero, 0x19
/* 67E8 */ lw     $t0, 0x0($v1)
/* 67EC */ sll    $t1, $t0, 6
/* 67F0 */ bgezl  $t1, .L6804
/* 67F4 */ lw     $t5, 0xA0($s0)
/* 67F8 */ b      .L680C
/* 67FC */ sb     $t2, 0x12($v0)
/* 6800 */ lw     $t5, 0xA0($s0)
.L6804:
/* 6804 */ addiu  $t4, $zero, 0x1D
/* 6808 */ sb     $t4, 0x12($t5)
.L680C:
/* 680C */ lw     $t6, 0xA0($s0)
/* 6810 */ sb     $zero, 0x13($t6)
/* 6814 */ lw     $t7, 0xA0($s0)
/* 6818 */ sh     $zero, 0xE($t7)
/* 681C */ lw     $t8, 0xA0($s0)
/* 6820 */ sb     $zero, 0x15($t8)
/* 6824 */ lw     $t9, 0xA0($s0)
/* 6828 */ sb     $zero, 0x16($t9)
/* 682C */ lw     $t0, 0xA0($s0)
/* 6830 */ sb     $zero, 0x17($t0)
/* 6834 */ lwc1   $f4, 0x4($v1)
/* 6838 */ lw     $t5, 0xA0($s0)
/* 683C */ trunc.w.s $f6, $f4
/* 6840 */ mfc1   $t4, $f6
/* 6844 */ nop
/* 6848 */ sb     $t4, 0x18($t5)
/* 684C */ lwc1   $f8, 0x8($v1)
/* 6850 */ lw     $t0, 0xA0($s0)
/* 6854 */ trunc.w.s $f10, $f8
/* 6858 */ mfc1   $t9, $f10
/* 685C */ nop
/* 6860 */ sb     $t9, 0x19($t0)
/* 6864 */ lwc1   $f16, 0xC($v1)
/* 6868 */ lw     $t5, 0xA0($s0)
/* 686C */ trunc.w.s $f18, $f16
/* 6870 */ mfc1   $t4, $f18
/* 6874 */ nop
/* 6878 */ sb     $t4, 0x1A($t5)
/* 687C */ lbu    $v0, 0xD6($s1)
/* 6880 */ bnel   $v0, $zero, .L689C
/* 6884 */ lw     $t8, 0xA0($s0)
/* 6888 */ lw     $t7, 0xA0($s0)
/* 688C */ ori    $t6, $zero, 0xFFFE
/* 6890 */ b      .L68A0
/* 6894 */ sh     $t6, 0x10($t7)
/* 6898 */ lw     $t8, 0xA0($s0)
.L689C:
/* 689C */ sh     $v0, 0x10($t8)
.L68A0:
/* 68A0 */ lw     $t9, 0xA0($s0)
/* 68A4 */ addiu  $t0, $zero, 0x1
/* 68A8 */ addiu  $t7, $zero, 0x51
/* 68AC */ sb     $zero, 0x1B($t9)
/* 68B0 */ lw     $t1, 0xA0($s0)
/* 68B4 */ addiu  $t9, $zero, -0x15
/* 68B8 */ or     $a0, $s1, $zero
/* 68BC */ sb     $t0, 0x1C($t1)
/* 68C0 */ lw     $t2, 0xA0($s0)
/* 68C4 */ addiu  $t1, $zero, 0xFF
/* 68C8 */ or     $a1, $s1, $zero
/* 68CC */ sh     $zero, 0x0($t2)
/* 68D0 */ lw     $t3, 0xA0($s0)
/* 68D4 */ or     $a3, $zero, $zero
/* 68D8 */ sh     $zero, 0x2($t3)
/* 68DC */ lw     $t4, 0xA0($s0)
/* 68E0 */ addiu  $t3, $zero, 0x32
/* 68E4 */ sh     $zero, 0x4($t4)
/* 68E8 */ lw     $t5, 0xA0($s0)
/* 68EC */ sh     $zero, 0x6($t5)
/* 68F0 */ lw     $t6, 0xA0($s0)
/* 68F4 */ addiu  $t5, $zero, 0x8
/* 68F8 */ sh     $zero, 0x8($t6)
/* 68FC */ lw     $t8, 0xA0($s0)
/* 6900 */ sh     $t7, 0xA($t8)
/* 6904 */ lw     $t0, 0xA0($s0)
/* 6908 */ addiu  $t7, $zero, 0xC
/* 690C */ sh     $t9, 0xC($t0)
/* 6910 */ lw     $t2, 0xA0($s0)
/* 6914 */ addiu  $t9, $zero, 0x4
/* 6918 */ sb     $t1, 0x1D($t2)
/* 691C */ lw     $t4, 0xA0($s0)
/* 6920 */ addiu  $t2, $sp, 0x34
/* 6924 */ sb     $t3, 0x1E($t4)
/* 6928 */ lw     $t6, 0xA0($s0)
/* 692C */ lw     $t3, GOT_gDLL_newlfx($gp)
/* 6930 */ sb     $t5, 0x22($t6)
/* 6934 */ lw     $t8, 0xA0($s0)
/* 6938 */ sb     $t7, 0x1F($t8)
/* 693C */ lw     $t0, 0xA0($s0)
/* 6940 */ sb     $t9, 0x20($t0)
/* 6944 */ lw     $t1, 0xA0($s0)
/* 6948 */ sb     $zero, 0x21($t1)
/* 694C */ lw     $t3, 0x0($t3)
/* 6950 */ lw     $a2, 0xA0($s0)
/* 6954 */ sw     $t2, 0x14($sp)
/* 6958 */ sw     $zero, 0x10($sp)
/* 695C */ lw     $t4, 0x0($t3)
/* 6960 */ lw     $t9, 0x4($t4)  # gDLL_newlfx[0]
/* 6964 */ jalr   $t9
/* 6968 */ nop
/* 696C */ lw     $t5, 0xA0($s0)
/* 6970 */ lw     $gp, 0x28($sp)
/* 6974 */ lui    $at, 0x3F80
/* 6978 */ lhu    $t6, 0x10($t5)
/* 697C */ sb     $t6, 0xD6($s1)
/* 6980 */ lw     $t7, 0x54($sp)
/* 6984 */ lw     $t8, 0x0($t7)
/* 6988 */ sll    $t0, $t8, 6
/* 698C */ bgezl  $t0, .L6BD8
/* 6990 */ lw     $ra, 0x2C($sp)
/* 6994 */ mtc1   $at, $f4
/* 6998 */ lw     $at, GOT_D_80092C3C($gp)
/* 699C */ b      .L6BD4
/* 69A0 */ swc1   $f4, 0x0($at)
.L69A4:
/* 69A4 */ lw     $t1, 0x54($sp)
.L69A8:
/* 69A8 */ lw     $v0, 0x0($t1)
/* 69AC */ sll    $t2, $v0, 12
/* 69B0 */ bgez   $t2, .L6A74
/* 69B4 */ sll    $t7, $v0, 1
/* 69B8 */ lw     $t3, 0xA0($s0)
/* 69BC */ or     $a0, $s0, $zero
/* 69C0 */ beql   $t3, $zero, .L6BD8
/* 69C4 */ lw     $ra, 0x2C($sp)
/* 69C8 */ lw     $t9, GOT_text($gp)
/* 69CC */ lw     $a1, 0x54($sp)
/* 69D0 */ lw     $a2, 0x5C($sp)
/* 69D4 */ addiu  $t9, $t9, %lo(modgfxStepLight)
/* 69D8 */ jalr   $t9
/* 69DC */ or     $a3, $zero, $zero
/* 69E0 */ lw     $t4, 0xA0($s0)
/* 69E4 */ lw     $gp, 0x28($sp)
/* 69E8 */ addiu  $t9, $zero, 0x1
/* 69EC */ sb     $zero, 0x1B($t4)
/* 69F0 */ lw     $t5, 0xA0($s0)
/* 69F4 */ lw     $t0, GOT_gDLL_newlfx($gp)
/* 69F8 */ addiu  $t6, $zero, 0x8
/* 69FC */ sb     $t9, 0x12($t5)
/* 6A00 */ lw     $t7, 0xA0($s0)
/* 6A04 */ addiu  $t8, $sp, 0x34
/* 6A08 */ or     $a0, $s1, $zero
/* 6A0C */ sb     $t6, 0x13($t7)
/* 6A10 */ lw     $t0, 0x0($t0)
/* 6A14 */ lw     $a2, 0xA0($s0)
/* 6A18 */ sw     $t8, 0x14($sp)
/* 6A1C */ sw     $zero, 0x10($sp)
/* 6A20 */ lw     $t1, 0x0($t0)
/* 6A24 */ or     $a1, $s1, $zero
/* 6A28 */ or     $a3, $zero, $zero
/* 6A2C */ lw     $t9, 0x4($t1)  # gDLL_newlfx[0]
/* 6A30 */ jalr   $t9
/* 6A34 */ nop
/* 6A38 */ lw     $v0, 0xA0($s0)
/* 6A3C */ lw     $gp, 0x28($sp)
/* 6A40 */ lui    $at, 0x4000
/* 6A44 */ lbu    $t2, 0x13($v0)
/* 6A48 */ xori   $t3, $t2, 0x8
/* 6A4C */ sb     $t3, 0x13($v0)
/* 6A50 */ lw     $t4, 0x54($sp)
/* 6A54 */ lw     $t5, 0x0($t4)
/* 6A58 */ sll    $t6, $t5, 6
/* 6A5C */ bgezl  $t6, .L6BD8
/* 6A60 */ lw     $ra, 0x2C($sp)
/* 6A64 */ mtc1   $at, $f6
/* 6A68 */ lw     $at, GOT_D_80092C3C($gp)
/* 6A6C */ b      .L6BD4
/* 6A70 */ swc1   $f6, 0x0($at)
.L6A74:
/* 6A74 */ bgez   $t7, .L6B14
/* 6A78 */ nop
/* 6A7C */ lw     $t8, 0xA0($s0)
/* 6A80 */ or     $a0, $s0, $zero
/* 6A84 */ beql   $t8, $zero, .L6BD8
/* 6A88 */ lw     $ra, 0x2C($sp)
/* 6A8C */ lw     $t9, GOT_text($gp)
/* 6A90 */ lw     $a1, 0x54($sp)
/* 6A94 */ lw     $a2, 0x5C($sp)
/* 6A98 */ addiu  $t9, $t9, %lo(modgfxStepLight)
/* 6A9C */ jalr   $t9
/* 6AA0 */ or     $a3, $zero, $zero
/* 6AA4 */ lw     $t0, 0xA0($s0)
/* 6AA8 */ lw     $gp, 0x28($sp)
/* 6AAC */ addiu  $t1, $zero, 0x1
/* 6AB0 */ sb     $zero, 0x1B($t0)
/* 6AB4 */ lw     $t9, 0xA0($s0)
/* 6AB8 */ lw     $t5, GOT_gDLL_newlfx($gp)
/* 6ABC */ addiu  $t2, $zero, 0x8
/* 6AC0 */ sb     $t1, 0x12($t9)
/* 6AC4 */ lw     $t3, 0xA0($s0)
/* 6AC8 */ addiu  $t4, $sp, 0x34
/* 6ACC */ or     $a0, $s1, $zero
/* 6AD0 */ sb     $t2, 0x13($t3)
/* 6AD4 */ lw     $t5, 0x0($t5)
/* 6AD8 */ lw     $a2, 0xA0($s0)
/* 6ADC */ sw     $t4, 0x14($sp)
/* 6AE0 */ sw     $zero, 0x10($sp)
/* 6AE4 */ lw     $t6, 0x0($t5)
/* 6AE8 */ or     $a1, $s1, $zero
/* 6AEC */ or     $a3, $zero, $zero
/* 6AF0 */ lw     $t9, 0x4($t6)  # gDLL_newlfx[0]
/* 6AF4 */ jalr   $t9
/* 6AF8 */ nop
/* 6AFC */ lw     $v0, 0xA0($s0)
/* 6B00 */ lw     $gp, 0x28($sp)
/* 6B04 */ lbu    $t7, 0x13($v0)
/* 6B08 */ xori   $t8, $t7, 0x8
/* 6B0C */ b      .L6BD4
/* 6B10 */ sb     $t8, 0x13($v0)
.L6B14:
/* 6B14 */ bnez   $a2, .L6BD4
/* 6B18 */ lw     $t0, 0x5C($sp)
/* 6B1C */ beqz   $t0, .L6BD4
/* 6B20 */ andi   $t1, $v0, 0x8000
/* 6B24 */ beql   $t1, $zero, .L6BD8
/* 6B28 */ lw     $ra, 0x2C($sp)
/* 6B2C */ lw     $v0, 0xA0($s0)
/* 6B30 */ addiu  $t2, $zero, 0x2
/* 6B34 */ beql   $v0, $zero, .L6BD8
/* 6B38 */ lw     $ra, 0x2C($sp)
/* 6B3C */ sb     $t2, 0x12($v0)
/* 6B40 */ lw     $t3, 0xA0($s0)
/* 6B44 */ lw     $t7, GOT_gDLL_newlfx($gp)
/* 6B48 */ addiu  $t9, $sp, 0x34
/* 6B4C */ sh     $zero, 0xE($t3)
/* 6B50 */ lw     $t4, 0xA0($s0)
/* 6B54 */ or     $a0, $s1, $zero
/* 6B58 */ or     $a1, $s1, $zero
/* 6B5C */ sb     $zero, 0x1B($t4)
/* 6B60 */ lw     $t6, 0xA0($s0)
/* 6B64 */ lbu    $t5, 0xD6($s1)
/* 6B68 */ or     $a3, $zero, $zero
/* 6B6C */ sh     $t5, 0x10($t6)
/* 6B70 */ lw     $t7, 0x0($t7)
/* 6B74 */ lw     $a2, 0xA0($s0)
/* 6B78 */ sw     $t9, 0x14($sp)
/* 6B7C */ sw     $zero, 0x10($sp)
/* 6B80 */ lw     $t8, 0x0($t7)
/* 6B84 */ lw     $t9, 0x4($t8)  # gDLL_newlfx[0]
/* 6B88 */ jalr   $t9
/* 6B8C */ nop
/* 6B90 */ lw     $gp, 0x28($sp)
/* 6B94 */ lw     $a0, 0xA0($s0)
/* 6B98 */ lw     $t9, GOT_mmFree($gp)
/* 6B9C */ jalr   $t9
/* 6BA0 */ nop
/* 6BA4 */ lw     $gp, 0x28($sp)
/* 6BA8 */ sw     $zero, 0xA0($s0)
/* 6BAC */ lw     $t0, 0x54($sp)
/* 6BB0 */ lw     $t1, 0x0($t0)
/* 6BB4 */ sll    $t2, $t1, 6
/* 6BB8 */ bgezl  $t2, .L6BD8
/* 6BBC */ lw     $ra, 0x2C($sp)
/* 6BC0 */ mtc1   $zero, $f0
/* 6BC4 */ lw     $at, GOT_D_80092C3C($gp)
/* 6BC8 */ swc1   $f0, 0x0($at)
/* 6BCC */ lw     $at, GOT_D_800BB198($gp)
/* 6BD0 */ swc1   $f0, 0x0($at)
.L6BD4:
/* 6BD4 */ lw     $ra, 0x2C($sp)
.L6BD8:
/* 6BD8 */ lw     $s0, 0x20($sp)
/* 6BDC */ lw     $s1, 0x24($sp)
/* 6BE0 */ jr     $ra
/* 6BE4 */ addiu  $sp, $sp, 0x50

# Clears the shared record and sets object, sizes and position.
# export 12
glabel modgfxBegin
/* 6BE8 */ lui    $gp, 0x0
/* 6BEC */ ori    $gp, $gp, 0x0
/* 6BF0 */ nop
/* 6BF4 */ addiu  $sp, $sp, -0x20
/* 6BF8 */ sw     $a0, 0x20($sp)
/* 6BFC */ lw     $a0, GOT_bss($gp)
/* 6C00 */ sw     $ra, 0x1C($sp)
/* 6C04 */ sw     $gp, 0x18($sp)
/* 6C08 */ sw     $a1, 0x24($sp)
/* 6C0C */ sw     $a2, 0x28($sp)
/* 6C10 */ sw     $a3, 0x2C($sp)
/* 6C14 */ addiu  $a0, $a0, %lo(bss_AD0)
/* 6C18 */ lw     $t9, GOT_bzero($gp)
/* 6C1C */ addiu  $a1, $zero, 0x60
/* 6C20 */ jalr   $t9
/* 6C24 */ nop
/* 6C28 */ lw     $gp, 0x18($sp)
/* 6C2C */ mtc1   $zero, $f0
/* 6C30 */ lbu    $v0, 0x27($sp)
/* 6C34 */ lw     $a0, GOT_bss($gp)
/* 6C38 */ lui    $at, 0x3F80
/* 6C3C */ lw     $t6, 0x20($sp)
/* 6C40 */ addiu  $a0, $a0, %lo(bss_AD0)
/* 6C44 */ mtc1   $at, $f4
/* 6C48 */ lw     $t7, 0x2C($sp)
/* 6C4C */ lw     $t8, 0x30($sp)
/* 6C50 */ lbu    $t9, 0x2B($sp)
/* 6C54 */ sb     $zero, 0x5A($a0)
/* 6C58 */ sb     $zero, 0x5B($a0)
/* 6C5C */ sb     $v0, 0x58($a0)
/* 6C60 */ sh     $v0, 0x44($a0)
/* 6C64 */ swc1   $f0, 0x2C($a0)
/* 6C68 */ swc1   $f0, 0x30($a0)
/* 6C6C */ swc1   $f0, 0x34($a0)
/* 6C70 */ swc1   $f0, 0x20($a0)
/* 6C74 */ swc1   $f0, 0x24($a0)
/* 6C78 */ swc1   $f0, 0x28($a0)
/* 6C7C */ sw     $t6, 0x4($a0)
/* 6C80 */ swc1   $f4, 0x38($a0)
/* 6C84 */ sw     $t7, 0x40($a0)
/* 6C88 */ sw     $t8, 0x3C($a0)
/* 6C8C */ sb     $t9, 0x59($a0)
/* 6C90 */ lw     $ra, 0x1C($sp)
/* 6C94 */ addiu  $sp, $sp, 0x20
/* 6C98 */ jr     $ra
/* 6C9C */ nop

# Sets the step list of the shared record to its start.
# export 13
glabel modgfxBeginSteps
/* 6CA0 */ lui    $gp, 0x0
/* 6CA4 */ ori    $gp, $gp, 0x0
/* 6CA8 */ nop
/* 6CAC */ lw     $v0, GOT_bss($gp)
/* 6CB0 */ addiu  $v0, $v0, %lo(bss_AC0)
/* 6CB4 */ lw     $t6, GOT_bss($gp)
/* 6CB8 */ lw     $at, GOT_bss($gp)
/* 6CBC */ addiu  $t6, $t6, %lo(bss_7C0)
/* 6CC0 */ sw     $t6, 0x0($v0)
/* 6CC4 */ sw     $t6, %lo(bss_AC4)($at)
/* 6CC8 */ lw     $at, GOT_bss($gp)
/* 6CCC */ sh     $zero, %lo(bss_AC8)($at)
/* 6CD0 */ jr     $ra
/* 6CD4 */ nop

# Adds a step with type, three numbers and a list of points.
# export 14
glabel modgfxAddStep
/* 6CD8 */ lui    $gp, 0x0
/* 6CDC */ ori    $gp, $gp, 0x0
/* 6CE0 */ nop
/* 6CE4 */ lw     $v0, GOT_bss($gp)
/* 6CE8 */ mtc1   $a1, $f12
/* 6CEC */ mtc1   $a2, $f14
/* 6CF0 */ sw     $a3, 0xC($sp)
/* 6CF4 */ addiu  $v0, $v0, %lo(bss_AC4)
/* 6CF8 */ lw     $t6, GOT_bss($gp)
/* 6CFC */ lw     $t7, 0x0($v0)
/* 6D00 */ lh     $t6, %lo(bss_AC8)($t6)
/* 6D04 */ sb     $t6, 0x16($t7)
/* 6D08 */ lw     $t9, 0x0($v0)
/* 6D0C */ lh     $t8, 0x12($sp)
/* 6D10 */ sh     $t8, 0x14($t9)
/* 6D14 */ lw     $t1, 0x0($v0)
/* 6D18 */ lw     $t0, 0x14($sp)
/* 6D1C */ sw     $t0, 0x10($t1)
/* 6D20 */ lw     $t2, 0x0($v0)
/* 6D24 */ sw     $a0, 0x0($t2)
/* 6D28 */ lw     $t3, 0x0($v0)
/* 6D2C */ swc1   $f12, 0x4($t3)
/* 6D30 */ lw     $t4, 0x0($v0)
/* 6D34 */ swc1   $f14, 0x8($t4)
/* 6D38 */ lw     $t5, 0x0($v0)
/* 6D3C */ lwc1   $f4, 0xC($sp)
/* 6D40 */ swc1   $f4, 0xC($t5)
/* 6D44 */ lw     $t6, 0x0($v0)
/* 6D48 */ addiu  $t7, $t6, 0x18
/* 6D4C */ sw     $t7, 0x0($v0)
/* 6D50 */ jr     $ra
/* 6D54 */ nop

# Steps that follow belong to the next phase.
# export 15
glabel modgfxNextPhase
/* 6D58 */ lui    $gp, 0x0
/* 6D5C */ ori    $gp, $gp, 0x0
/* 6D60 */ nop
/* 6D64 */ lw     $v0, GOT_bss($gp)
/* 6D68 */ addiu  $v0, $v0, %lo(bss_AC8)
/* 6D6C */ lh     $t6, 0x0($v0)
/* 6D70 */ addiu  $t7, $t6, 0x1
/* 6D74 */ sh     $t7, 0x0($v0)
/* 6D78 */ jr     $ra
/* 6D7C */ nop

# Steps that follow belong to this phase.
# export 16
glabel modgfxSetPhase
/* 6D80 */ lui    $gp, 0x0
/* 6D84 */ ori    $gp, $gp, 0x0
/* 6D88 */ nop
/* 6D8C */ sw     $a0, 0x0($sp)
/* 6D90 */ sll    $t6, $a0, 16
/* 6D94 */ sra    $a0, $t6, 16
/* 6D98 */ lw     $at, GOT_bss($gp)
/* 6D9C */ sh     $a0, %lo(bss_AC8)($at)
/* 6DA0 */ jr     $ra
/* 6DA4 */ nop

# Length of the current phase.
# export 17
glabel modgfxSetPhaseTime
/* 6DA8 */ lui    $gp, 0x0
/* 6DAC */ ori    $gp, $gp, 0x0
/* 6DB0 */ nop
/* 6DB4 */ sw     $a0, 0x0($sp)
/* 6DB8 */ sll    $t6, $a0, 16
/* 6DBC */ sra    $a0, $t6, 16
/* 6DC0 */ lw     $t8, GOT_bss($gp)
/* 6DC4 */ lw     $t0, GOT_bss($gp)
/* 6DC8 */ lh     $t8, %lo(bss_AC8)($t8)
/* 6DCC */ addiu  $t0, $t0, %lo(bss_AD0)
/* 6DD0 */ sll    $t9, $t8, 1
/* 6DD4 */ addu   $t1, $t9, $t0
/* 6DD8 */ sh     $a0, 0x46($t1)
/* 6DDC */ jr     $ra
/* 6DE0 */ nop

# Copies the lengths of all 7 phases.
# export 18
glabel modgfxSetPhaseTimes
/* 6DE4 */ lui    $gp, 0x0
/* 6DE8 */ ori    $gp, $gp, 0x0
/* 6DEC */ nop
/* 6DF0 */ addiu  $sp, $sp, -0x20
/* 6DF4 */ sw     $ra, 0x1C($sp)
/* 6DF8 */ sw     $gp, 0x18($sp)
/* 6DFC */ lw     $t9, GOT_bcopy($gp)
/* 6E00 */ lw     $a1, GOT_bss($gp)
/* 6E04 */ addiu  $a2, $zero, 0xE
/* 6E08 */ jalr   $t9
/* 6E0C */ addiu  $a1, $a1, %lo(bss_B16)
/* 6E10 */ lw     $gp, 0x18($sp)
/* 6E14 */ lw     $ra, 0x1C($sp)
/* 6E18 */ addiu  $sp, $sp, 0x20
/* 6E1C */ jr     $ra
/* 6E20 */ nop

# Creates an effect from the shared record.
# export 19
glabel modgfxCreateShared
/* 6E24 */ lui    $gp, 0x0
/* 6E28 */ ori    $gp, $gp, 0x0
/* 6E2C */ nop
/* 6E30 */ addiu  $sp, $sp, -0x30
/* 6E34 */ sw     $s0, 0x24($sp)
/* 6E38 */ lw     $s0, GOT_bss($gp)
/* 6E3C */ sw     $ra, 0x2C($sp)
/* 6E40 */ sw     $gp, 0x28($sp)
/* 6E44 */ sw     $a1, 0x34($sp)
/* 6E48 */ sw     $a3, 0x3C($sp)
/* 6E4C */ addiu  $s0, $s0, %lo(bss_AD0)
/* 6E50 */ lw     $t6, GOT_bss($gp)
/* 6E54 */ lw     $t7, GOT_bss($gp)
/* 6E58 */ lw     $t8, GOT_bss($gp)
/* 6E5C */ addiu  $t6, $t6, %lo(bss_7C0)
/* 6E60 */ sw     $t6, 0x0($s0)
/* 6E64 */ lw     $t7, %lo(bss_AC4)($t7)
/* 6E68 */ lw     $t8, %lo(bss_AC0)($t8)
/* 6E6C */ addiu  $at, $zero, 0x18
/* 6E70 */ lw     $t1, 0x48($sp)
/* 6E74 */ subu   $t9, $t7, $t8
/* 6E78 */ div    $zero, $t9, $at
/* 6E7C */ mflo   $t0
/* 6E80 */ sb     $t0, 0x5D($s0)
/* 6E84 */ bnez   $t1, .L6EAC
/* 6E88 */ or     $a1, $zero, $zero
/* 6E8C */ lw     $t2, 0x44($sp)
/* 6E90 */ bnel   $t2, $zero, .L6EB0
/* 6E94 */ lw     $t5, 0x54($s0)
/* 6E98 */ lw     $t3, 0x54($s0)
/* 6E9C */ lui    $at, 0x200
/* 6EA0 */ or     $t4, $t3, $at
/* 6EA4 */ b      .L6EBC
/* 6EA8 */ sw     $t4, 0x54($s0)
.L6EAC:
/* 6EAC */ lw     $t5, 0x54($s0)
.L6EB0:
/* 6EB0 */ lui    $at, 0x400
/* 6EB4 */ or     $t6, $t5, $at
/* 6EB8 */ sw     $t6, 0x54($s0)
.L6EBC:
/* 6EBC */ lw     $t7, 0x54($s0)
/* 6EC0 */ andi   $t8, $t7, 0x1
/* 6EC4 */ beql   $t8, $zero, .L6F40
/* 6EC8 */ lw     $t9, 0x40($sp)
/* 6ECC */ lw     $v0, 0x4($s0)
/* 6ED0 */ beql   $v0, $zero, .L6F10
/* 6ED4 */ lwc1   $f10, 0x2C($s0)
/* 6ED8 */ lwc1   $f4, 0x2C($s0)
/* 6EDC */ lwc1   $f6, 0x18($v0)
/* 6EE0 */ lwc1   $f10, 0x30($s0)
/* 6EE4 */ add.s  $f8, $f4, $f6
/* 6EE8 */ lwc1   $f4, 0x34($s0)
/* 6EEC */ swc1   $f8, 0x2C($s0)
/* 6EF0 */ lwc1   $f16, 0x1C($v0)
/* 6EF4 */ add.s  $f18, $f10, $f16
/* 6EF8 */ swc1   $f18, 0x30($s0)
/* 6EFC */ lwc1   $f6, 0x20($v0)
/* 6F00 */ add.s  $f8, $f4, $f6
/* 6F04 */ b      .L6F3C
/* 6F08 */ swc1   $f8, 0x34($s0)
/* 6F0C */ lwc1   $f10, 0x2C($s0)
.L6F10:
/* 6F10 */ lwc1   $f16, 0xC($a0)
/* 6F14 */ lwc1   $f4, 0x30($s0)
/* 6F18 */ add.s  $f18, $f10, $f16
/* 6F1C */ lwc1   $f10, 0x34($s0)
/* 6F20 */ swc1   $f18, 0x2C($s0)
/* 6F24 */ lwc1   $f6, 0x10($a0)
/* 6F28 */ add.s  $f8, $f4, $f6
/* 6F2C */ swc1   $f8, 0x30($s0)
/* 6F30 */ lwc1   $f16, 0x14($a0)
/* 6F34 */ add.s  $f18, $f10, $f16
/* 6F38 */ swc1   $f18, 0x34($s0)
.L6F3C:
/* 6F3C */ lw     $t9, 0x40($sp)
.L6F40:
/* 6F40 */ lw     $t0, 0x3C($sp)
/* 6F44 */ lw     $t1, 0x44($sp)
/* 6F48 */ sw     $t9, 0x10($sp)
/* 6F4C */ lw     $t9, GOT_modgfxCreate($gp)
/* 6F50 */ lw     $t2, 0x48($sp)
/* 6F54 */ or     $a0, $s0, $zero
/* 6F58 */ lw     $a3, 0x34($sp)
/* 6F5C */ sw     $t0, 0x14($sp)
/* 6F60 */ sw     $t1, 0x18($sp)
/* 6F64 */ jalr   $t9
/* 6F68 */ sw     $t2, 0x1C($sp)
/* 6F6C */ lw     $gp, 0x28($sp)
/* 6F70 */ lw     $ra, 0x2C($sp)
/* 6F74 */ lw     $at, GOT_data($gp)
/* 6F78 */ sh     $v0, %lo(data_2C)($at)
/* 6F7C */ lw     $s0, 0x24($sp)
/* 6F80 */ jr     $ra
/* 6F84 */ addiu  $sp, $sp, 0x30

# Sets bits in the flags of the shared record.
# export 20
glabel modgfxAddFlags
/* 6F88 */ lui    $gp, 0x0
/* 6F8C */ ori    $gp, $gp, 0x0
/* 6F90 */ nop
/* 6F94 */ lw     $v0, GOT_bss($gp)
/* 6F98 */ addiu  $v0, $v0, %lo(bss_AD0)
/* 6F9C */ lw     $t6, 0x54($v0)
/* 6FA0 */ or     $t7, $t6, $a0
/* 6FA4 */ sw     $t7, 0x54($v0)
/* 6FA8 */ jr     $ra
/* 6FAC */ nop

# Number of the effect that was created last.
# export 21
glabel modgfxGetLast
/* 6FB0 */ lui    $gp, 0x0
/* 6FB4 */ ori    $gp, $gp, 0x0
/* 6FB8 */ nop
/* 6FBC */ lw     $v0, GOT_data($gp)
/* 6FC0 */ lh     $v0, %lo(data_2C)($v0)
/* 6FC4 */ jr     $ra
/* 6FC8 */ nop
/* 6FCC */ nop

dll_rodata
ro_0:
    .asciz "warning in modgfx dll no spare memory available\n"
    .balign 4
    .asciz "\t modgfx x %f\n"
    .balign 4
    .asciz "\t modgfx z %f\n"
    .balign 4
ro_54:
    .word 0x4479C000  # 999f
ro_58:
    .word 0x477FFE00  # 65534f
ro_5C:
    .word 0xC77FFE00  # -65534f
ro_60:
    .word 0x477FFE00  # 65534f
ro_64:
    .word 0xC77FFE00  # -65534f
ro_68:
    .word 0x477FFE00  # 65534f
ro_6C:
    .word 0xC77FFE00  # -65534f
ro_70:
    .word 0x3C23D70A  # 0.01f
jtbl_74:
    .gpword .L3070
    .gpword .L31E8
    .gpword .L3360
    .gpword .L34DC
    .gpword .L3640
    .gpword .L37B8
    .gpword .L3934
jtbl_90:
    .gpword .L3BB8
    .gpword .L3D10
    .gpword .L3E68
    .gpword .L3FC4
    .gpword .L4108
    .gpword .L4260
    .gpword .L43BC
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
data_8:
    .word 0x00000000
data_C:
    .word 0x00000000  # 0f
data_10:
    .word 0x00000000  # 0f
data_14:
    .word 0x00030002
    .word 0x04010400
    .word 0x03020301
    .word 0x03000200
    .word 0x02010000
    .word 0x00000000
data_2C:
    .word 0x00000000

dll_bss
bss_0: .space 0x7C0
bss_7C0: .space 0x300
bss_AC0: .space 0x4
bss_AC4: .space 0x4
bss_AC8: .space 0x8
bss_AD0: .space 0x46
bss_B16: .space 0x1A
