# DLL 7 (id 0x7): newday (day and night cycle, sky colours; the disc's listing gives newday, newfog, newcloud, newstars, newlfx in this order)
# text 0x6060, rodata 0x190, data 0x2B0, bss 0x60
.include "dll.inc"

dll_header 24, 1, 1
dll_ctor   newday_ctor
dll_dtor   newday_dtor
dll_export newdayStart  # 0
dll_export newdayReset  # 1
dll_export newdayUpdate  # 2
dll_export newdayDrawSun  # 3
dll_export newdayGetTime  # 4
dll_export newdayGetSpeed  # 5
dll_export newdaySetSpeed  # 6
dll_export newdayGetMoonDay  # 7
dll_export newdayIsNight  # 8
dll_export newdaySetTime  # 9
dll_export newdayIsLightBlending  # 10
dll_export newdaySplitTime  # 11
dll_export newdayIsCold  # 12
dll_export newdayDrawSky  # 13
dll_export newdayGetSkyColour  # 14
dll_export newdayGetSkyColours  # 15
dll_export newdaySetCycleFlags  # 16
dll_export newdayGetCycleFlags  # 17
dll_export newdaySetCycleEffects  # 18
dll_export newdaySetCycleLights  # 19
dll_export newdaySetCycleMusic  # 20
dll_export newdaySetDay  # 21
dll_export newdayGetDay  # 22
dll_export newdaySetGlareFogRange  # 23
dll_header_end

dll_got
got_import gDLL_gameplay, 0x10
got_import envFxActionStart, 0x14
got_import func_8001EBD0, 0x18
got_import lightFadeColour, 0x1C
got_import D_8008C958, 0x20
got_func   newdayIsNight, 0x24
got_import objGetPlayer, 0x28
got_import func_8001EBE0, 0x2C
got_import func_8003DB5C, 0x30
got_import texFree, 0x34
got_import func_8003CD7C, 0x38
got_import camGetView, 0x3C
got_import func_800013F0, 0x40
got_import sinCosF_B, 0x44
got_import dlSetGeometryMode, 0x48
got_import gDLL_newfog, 0x4C
got_import dlSetEnvColour, 0x50
got_import dlSetCombine, 0x54
got_import dlSetOtherMode, 0x58
got_import viGetSize, 0x5C
got_import D_80092A90, 0x60
got_import mmAlloc, 0x64
got_import mathRnd, 0x68
got_import mmFree, 0x6C
got_import gDLL_newday, 0x70
got_import func_800016A8, 0x74
got_import camSetFar, 0x78
got_import vec3fRotate, 0x7C
got_import func_80041E68, 0x80
got_import objDelete, 0x84
got_import camPushTransform, 0x88
got_import texSetup, 0x8C
got_import dlTriangles, 0x90
got_import dlSetPrimColour, 0x94
got_import sqrtf, 0x98
got_import curveEvalCatmullRom, 0x9C
got_import bitTableGet, 0xA0
got_import lightSetSky, 0xA4
got_import shadowSetLight, 0xA8
got_import gDLL_minic, 0xAC
got_import D_80090CAC, 0xB0
got_import objNewPlacement, 0xB4
got_import objCreate, 0xB8
got_import D_80092A70, 0xBC
got_import D_80092A74, 0xC0
got_import camProject, 0xC4
got_import camToScreen, 0xC8
got_import viReadDepth, 0xCC
got_import camGetDirectionFrom, 0xD0
got_import bitTableSet, 0xD4
got_import viIsOnScreen, 0xD8
got_import gDLL_partfx, 0xDC
got_import arctan2f, 0xE0
got_import dlSetFogColour, 0xE4
got_import bzero, 0xE8
got_import envLightFxStart, 0xEC
got_import gDLL_amseq2, 0xF0
dll_gp_relocs
    .word newdayStart
    .word newdayReset
    .word newdayUpdate
    .word newdayDrawSun
    .word newdayGetTime
    .word newdayGetSpeed
    .word newdaySetSpeed
    .word newdayGetMoonDay
    .word newdayIsNight
    .word newdaySetTime
    .word newdayIsLightBlending
    .word newdayIsCold
    .word newdayDrawSky
    .word newdayGetSkyColour
    .word newdayGetSkyColours
    .word newdayUpdateFade
    .word newdayCreate
    .word newdayFree
    .word newdayDrawSunMoon
    .word newdayUpdateLight
    .word newdayUpdateGlare
    .word newdaySetGlareFog
    .word newdayInitCycle
    .word newdayUpdateCycle
    .word newdaySetCycleFlags
    .word newdayGetCycleFlags
    .word newdaySetCycleEffects
    .word newdaySetCycleLights
    .word newdaySetCycleMusic
    .word newdaySetDay
    .word newdayGetDay
    .word newdaySetGlareFogRange
dll_data_relocs
dll_got_end

dll_text

glabel newday_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel newday_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Starts a sky record of ENVFXACT: day length, colours, sun and moon.
# export 0
glabel newdayStart
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a2, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x20($sp)
/* 003C */ sw     $a1, 0x24($sp)
/* 0040 */ sw     $a3, 0x2C($sp)
/* 0044 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 0048 */ lw     $t6, 0x0($t6)
/* 004C */ lw     $t7, 0x0($t6)
/* 0050 */ lw     $t9, 0x9C($t7)  # gDLL_gameplay[38]
/* 0054 */ jalr   $t9
/* 0058 */ nop
/* 005C */ lw     $gp, 0x18($sp)
/* 0060 */ beqz   $s0, .L8FC
/* 0064 */ lw     $t0, 0x20($sp)
/* 0068 */ lhu    $a0, 0x26($s0)
/* 006C */ slti   $at, $a0, 0x2
/* 0070 */ beql   $at, $zero, .L900
/* 0074 */ lw     $ra, 0x1C($sp)
/* 0078 */ lw     $a1, GOT_bss($gp)
/* 007C */ sll    $t8, $a0, 2
/* 0080 */ addiu  $a1, $a1, %lo(bss_30)
/* 0084 */ addu   $t1, $a1, $t8
/* 0088 */ lw     $v1, 0x0($t1)
/* 008C */ bnez   $v1, .L104
/* 0090 */ nop
/* 0094 */ lbu    $a0, 0x58($s0)
/* 0098 */ andi   $t2, $a0, 0x20
/* 009C */ bnez   $t2, .L8FC
/* 00A0 */ andi   $t3, $a0, 0x2
/* 00A4 */ beqz   $t3, .L8FC
/* 00A8 */ ori    $t4, $a0, 0x40
/* 00AC */ beqz   $t0, .LD8
/* 00B0 */ sb     $t4, 0x58($s0)
/* 00B4 */ lw     $t9, GOT_text($gp)
/* 00B8 */ or     $a0, $s0, $zero
/* 00BC */ lw     $a1, 0xC($t0)
/* 00C0 */ addiu  $t9, $t9, %lo(newdayCreate)
/* 00C4 */ lw     $a2, 0x10($t0)
/* 00C8 */ jalr   $t9
/* 00CC */ lw     $a3, 0x14($t0)
/* 00D0 */ b      .L8FC
/* 00D4 */ lw     $gp, 0x18($sp)
.LD8:
/* 00D8 */ mtc1   $zero, $f0
/* 00DC */ lw     $t9, GOT_text($gp)
/* 00E0 */ or     $a0, $s0, $zero
/* 00E4 */ mfc1   $a1, $f0
/* 00E8 */ addiu  $t9, $t9, %lo(newdayCreate)
/* 00EC */ mfc1   $a2, $f0
/* 00F0 */ mfc1   $a3, $f0
/* 00F4 */ jalr   $t9
/* 00F8 */ nop
/* 00FC */ b      .L8FC
/* 0100 */ lw     $gp, 0x18($sp)
.L104:
/* 0104 */ beql   $v1, $zero, .L900
/* 0108 */ lw     $ra, 0x1C($sp)
/* 010C */ lbu    $a0, 0x58($s0)
/* 0110 */ andi   $t5, $a0, 0x2
/* 0114 */ beqz   $t5, .L7D8
/* 0118 */ andi   $t4, $a0, 0x20
/* 011C */ lbu    $t6, 0x112($v1)
/* 0120 */ lw     $at, GOT_data($gp)
/* 0124 */ addiu  $a0, $zero, 0x1
/* 0128 */ ori    $t7, $t6, 0x40
/* 012C */ sb     $t7, 0x112($v1)
/* 0130 */ sw     $a0, %lo(data_4)($at)
/* 0134 */ lbu    $t9, 0x58($s0)
/* 0138 */ andi   $t8, $t9, 0x1
/* 013C */ beql   $t8, $zero, .L178
/* 0140 */ lhu    $t8, 0x4E($s0)
/* 0144 */ lhu    $t1, 0x26($s0)
/* 0148 */ lw     $at, GOT_data($gp)
/* 014C */ sll    $t2, $t1, 2
/* 0150 */ addu   $t3, $a1, $t2
/* 0154 */ lw     $t4, 0x0($t3)
/* 0158 */ lwc1   $f4, 0xC0($t4)
/* 015C */ swc1   $f4, %lo(data_8)($at)
/* 0160 */ lw     $a2, 0x0($a1)
/* 0164 */ lbu    $t5, 0x112($a2)
/* 0168 */ ori    $t6, $t5, 0x1
/* 016C */ b      .L1B4
/* 0170 */ sb     $t6, 0x112($a2)
/* 0174 */ lhu    $t8, 0x4E($s0)
.L178:
/* 0178 */ lhu    $t7, 0x50($s0)
/* 017C */ lw     $at, GOT_data($gp)
/* 0180 */ sll    $t1, $t8, 3
/* 0184 */ subu   $t1, $t1, $t8
/* 0188 */ sll    $t1, $t1, 5
/* 018C */ sll    $t9, $t7, 4
/* 0190 */ addu   $t1, $t1, $t8
/* 0194 */ subu   $t9, $t9, $t7
/* 0198 */ sll    $t9, $t9, 2
/* 019C */ sll    $t1, $t1, 4
/* 01A0 */ addu   $t2, $t9, $t1
/* 01A4 */ mtc1   $t2, $f6
/* 01A8 */ nop
/* 01AC */ cvt.s.w $f8, $f6
/* 01B0 */ swc1   $f8, %lo(data_8)($at)
.L1B4:
/* 01B4 */ lbu    $v1, 0x5D($s0)
/* 01B8 */ bnez   $v1, .L1D4
/* 01BC */ nop
/* 01C0 */ lw     $at, GOT_ro($gp)
/* 01C4 */ lw     $t3, 0x0($a1)
/* 01C8 */ lwc1   $f10, %lo(ro_0)($at)
/* 01CC */ b      .L224
/* 01D0 */ swc1   $f10, 0xC8($t3)
.L1D4:
/* 01D4 */ bne    $a0, $v1, .L1F0
/* 01D8 */ addiu  $at, $zero, 0x2
/* 01DC */ lui    $at, 0x3F80
/* 01E0 */ mtc1   $at, $f16
/* 01E4 */ lw     $t4, 0x0($a1)
/* 01E8 */ b      .L224
/* 01EC */ swc1   $f16, 0xC8($t4)
.L1F0:
/* 01F0 */ bnel   $v1, $at, .L210
/* 01F4 */ addiu  $at, $zero, 0x3
/* 01F8 */ lw     $at, GOT_ro($gp)
/* 01FC */ lw     $t5, 0x0($a1)
/* 0200 */ lwc1   $f18, %lo(ro_4)($at)
/* 0204 */ b      .L224
/* 0208 */ swc1   $f18, 0xC8($t5)
/* 020C */ addiu  $at, $zero, 0x3
.L210:
/* 0210 */ bne    $v1, $at, .L224
/* 0214 */ lui    $at, 0x3F40
/* 0218 */ mtc1   $at, $f4
/* 021C */ lw     $t6, 0x0($a1)
/* 0220 */ swc1   $f4, 0xC8($t6)
.L224:
/* 0224 */ lhu    $v1, 0x54($s0)
/* 0228 */ bnez   $v1, .L24C
/* 022C */ nop
/* 0230 */ lw     $a2, 0x0($a1)
/* 0234 */ lui    $at, 0x44FA
/* 0238 */ mtc1   $at, $f8
/* 023C */ lwc1   $f6, 0xC8($a2)
/* 0240 */ mul.s  $f10, $f6, $f8
/* 0244 */ b      .L2B8
/* 0248 */ swc1   $f10, 0x40($a2)
.L24C:
/* 024C */ bne    $a0, $v1, .L270
/* 0250 */ addiu  $at, $zero, 0x2
/* 0254 */ lw     $a2, 0x0($a1)
/* 0258 */ lw     $at, GOT_ro($gp)
/* 025C */ lwc1   $f16, 0xC8($a2)
/* 0260 */ lwc1   $f18, %lo(ro_8)($at)
/* 0264 */ mul.s  $f4, $f16, $f18
/* 0268 */ b      .L2B8
/* 026C */ swc1   $f4, 0x40($a2)
.L270:
/* 0270 */ bnel   $v1, $at, .L298
/* 0274 */ addiu  $at, $zero, 0x3
/* 0278 */ lw     $a2, 0x0($a1)
/* 027C */ lw     $at, GOT_ro($gp)
/* 0280 */ lwc1   $f6, 0xC8($a2)
/* 0284 */ lwc1   $f8, %lo(ro_C)($at)
/* 0288 */ mul.s  $f10, $f6, $f8
/* 028C */ b      .L2B8
/* 0290 */ swc1   $f10, 0x40($a2)
/* 0294 */ addiu  $at, $zero, 0x3
.L298:
/* 0298 */ bnel   $v1, $at, .L2BC
/* 029C */ lhu    $t7, 0x56($s0)
/* 02A0 */ lw     $a2, 0x0($a1)
/* 02A4 */ lw     $at, GOT_ro($gp)
/* 02A8 */ lwc1   $f16, 0xC8($a2)
/* 02AC */ lwc1   $f18, %lo(ro_10)($at)
/* 02B0 */ mul.s  $f4, $f16, $f18
/* 02B4 */ swc1   $f4, 0x40($a2)
.L2B8:
/* 02B8 */ lhu    $t7, 0x56($s0)
.L2BC:
/* 02BC */ lw     $t8, 0x0($a1)
/* 02C0 */ lw     $at, GOT_data($gp)
/* 02C4 */ sw     $t7, 0xE8($t8)
/* 02C8 */ lhu    $t9, 0x26($s0)
/* 02CC */ sll    $t1, $t9, 2
/* 02D0 */ addu   $t2, $a1, $t1
/* 02D4 */ lw     $t3, 0x0($t2)
/* 02D8 */ addiu  $t9, $zero, 0x168
/* 02DC */ lwc1   $f6, 0x40($t3)
/* 02E0 */ swc1   $f6, %lo(data_C)($at)
/* 02E4 */ lhu    $t5, 0x26($s0)
/* 02E8 */ lhu    $t4, 0x52($s0)
/* 02EC */ lui    $at, 0x4270
/* 02F0 */ sll    $t6, $t5, 2
/* 02F4 */ addu   $t7, $a1, $t6
/* 02F8 */ lw     $t8, 0x0($t7)
/* 02FC */ mtc1   $at, $f16
/* 0300 */ lw     $at, GOT_data($gp)
/* 0304 */ sw     $t4, 0xDC($t8)
/* 0308 */ lhu    $t1, 0x26($s0)
/* 030C */ sll    $t2, $t1, 2
/* 0310 */ addu   $t3, $a1, $t2
/* 0314 */ lw     $t5, 0x0($t3)
/* 0318 */ sw     $t9, 0xDC($t5)
/* 031C */ lhu    $t6, 0x26($s0)
/* 0320 */ sll    $t7, $t6, 2
/* 0324 */ addu   $t4, $a1, $t7
/* 0328 */ lw     $v1, 0x0($t4)
/* 032C */ lw     $t8, 0xDC($v1)
/* 0330 */ mtc1   $t8, $f8
/* 0334 */ nop
/* 0338 */ cvt.s.w $f10, $f8
/* 033C */ div.s  $f18, $f10, $f16
/* 0340 */ swc1   $f18, 0xC4($v1)
/* 0344 */ lhu    $t2, 0x26($s0)
/* 0348 */ lhu    $t1, 0x2A($s0)
/* 034C */ sll    $t3, $t2, 2
/* 0350 */ addu   $t9, $a1, $t3
/* 0354 */ lw     $t5, 0x0($t9)
/* 0358 */ sw     $t1, 0xCC($t5)
/* 035C */ lhu    $t7, 0x26($s0)
/* 0360 */ lhu    $t6, 0x2C($s0)
/* 0364 */ sll    $t4, $t7, 2
/* 0368 */ addu   $t8, $a1, $t4
/* 036C */ lw     $t2, 0x0($t8)
/* 0370 */ sw     $t6, 0xD0($t2)
/* 0374 */ lhu    $t3, 0x26($s0)
/* 0378 */ sll    $t9, $t3, 2
/* 037C */ addu   $t1, $a1, $t9
/* 0380 */ lw     $t5, 0x0($t1)
/* 0384 */ sw     $zero, 0xD8($t5)
/* 0388 */ lhu    $t7, 0x26($s0)
/* 038C */ sll    $t4, $t7, 2
/* 0390 */ addu   $t8, $a1, $t4
/* 0394 */ lw     $t6, 0x0($t8)
/* 0398 */ sw     $a0, 0xD4($t6)
/* 039C */ lh     $t2, 0x24($s0)
/* 03A0 */ addiu  $t3, $t2, -0x1
/* 03A4 */ sh     $t3, 0x4($v0)
/* 03A8 */ sw     $zero, %lo(data_10)($at)
/* 03AC */ lw     $at, GOT_data($gp)
/* 03B0 */ lw     $v0, GOT_data($gp)
/* 03B4 */ sw     $a0, %lo(data_60)($at)
/* 03B8 */ lw     $a2, 0x0($a1)
/* 03BC */ lw     $a0, GOT_data($gp)
/* 03C0 */ lw     $at, GOT_data($gp)
/* 03C4 */ lwc1   $f4, 0x44($a2)
/* 03C8 */ addiu  $v0, $v0, %lo(data_70)
/* 03CC */ addiu  $v1, $a2, 0x4
/* 03D0 */ addiu  $a0, $a0, %lo(data_C0)
/* 03D4 */ swc1   $f4, %lo(data_6C)($at)
.L3D8:
/* 03D8 */ lwc1   $f6, 0x44($v1)
/* 03DC */ addiu  $v0, $v0, 0x10
/* 03E0 */ addiu  $v1, $v1, 0x10
/* 03E4 */ swc1   $f6, -0x10($v0)
/* 03E8 */ lwc1   $f8, 0x38($v1)
/* 03EC */ swc1   $f8, -0xC($v0)
/* 03F0 */ lwc1   $f10, 0x3C($v1)
/* 03F4 */ swc1   $f10, -0x8($v0)
/* 03F8 */ lwc1   $f16, 0x40($v1)
/* 03FC */ bne    $v0, $a0, .L3D8
/* 0400 */ swc1   $f16, -0x4($v0)
/* 0404 */ lbu    $t9, 0xC($s0)
/* 0408 */ mtc1   $t9, $f18
/* 040C */ bgez   $t9, .L424
/* 0410 */ cvt.s.w $f4, $f18
/* 0414 */ lui    $at, 0x4F80
/* 0418 */ mtc1   $at, $f6
/* 041C */ nop
/* 0420 */ add.s  $f4, $f4, $f6
.L424:
/* 0424 */ swc1   $f4, 0x44($a2)
/* 0428 */ lbu    $t1, 0xC($s0)
/* 042C */ mtc1   $t1, $f8
/* 0430 */ bgez   $t1, .L448
/* 0434 */ cvt.s.w $f10, $f8
/* 0438 */ lui    $at, 0x4F80
/* 043C */ mtc1   $at, $f16
/* 0440 */ nop
/* 0444 */ add.s  $f10, $f10, $f16
.L448:
/* 0448 */ lw     $t5, 0x0($a1)
/* 044C */ swc1   $f10, 0x48($t5)
/* 0450 */ lbu    $t7, 0xD($s0)
/* 0454 */ mtc1   $t7, $f18
/* 0458 */ bgez   $t7, .L470
/* 045C */ cvt.s.w $f6, $f18
/* 0460 */ lui    $at, 0x4F80
/* 0464 */ mtc1   $at, $f4
/* 0468 */ nop
/* 046C */ add.s  $f6, $f6, $f4
.L470:
/* 0470 */ lw     $t4, 0x0($a1)
/* 0474 */ swc1   $f6, 0x4C($t4)
/* 0478 */ lbu    $t8, 0xE($s0)
/* 047C */ mtc1   $t8, $f8
/* 0480 */ bgez   $t8, .L498
/* 0484 */ cvt.s.w $f16, $f8
/* 0488 */ lui    $at, 0x4F80
/* 048C */ mtc1   $at, $f10
/* 0490 */ nop
/* 0494 */ add.s  $f16, $f16, $f10
.L498:
/* 0498 */ lw     $t6, 0x0($a1)
/* 049C */ swc1   $f16, 0x50($t6)
/* 04A0 */ lbu    $t2, 0xF($s0)
/* 04A4 */ mtc1   $t2, $f18
/* 04A8 */ bgez   $t2, .L4C0
/* 04AC */ cvt.s.w $f4, $f18
/* 04B0 */ lui    $at, 0x4F80
/* 04B4 */ mtc1   $at, $f6
/* 04B8 */ nop
/* 04BC */ add.s  $f4, $f4, $f6
.L4C0:
/* 04C0 */ lw     $t3, 0x0($a1)
/* 04C4 */ swc1   $f4, 0x54($t3)
/* 04C8 */ lbu    $t9, 0xC($s0)
/* 04CC */ mtc1   $t9, $f8
/* 04D0 */ bgez   $t9, .L4E8
/* 04D4 */ cvt.s.w $f10, $f8
/* 04D8 */ lui    $at, 0x4F80
/* 04DC */ mtc1   $at, $f16
/* 04E0 */ nop
/* 04E4 */ add.s  $f10, $f10, $f16
.L4E8:
/* 04E8 */ lw     $t1, 0x0($a1)
/* 04EC */ swc1   $f10, 0x58($t1)
/* 04F0 */ lbu    $t5, 0xC($s0)
/* 04F4 */ mtc1   $t5, $f18
/* 04F8 */ bgez   $t5, .L510
/* 04FC */ cvt.s.w $f6, $f18
/* 0500 */ lui    $at, 0x4F80
/* 0504 */ mtc1   $at, $f4
/* 0508 */ nop
/* 050C */ add.s  $f6, $f6, $f4
.L510:
/* 0510 */ lw     $t7, 0x0($a1)
/* 0514 */ swc1   $f6, 0x5C($t7)
/* 0518 */ lbu    $t4, 0x14($s0)
/* 051C */ mtc1   $t4, $f8
/* 0520 */ bgez   $t4, .L538
/* 0524 */ cvt.s.w $f16, $f8
/* 0528 */ lui    $at, 0x4F80
/* 052C */ mtc1   $at, $f10
/* 0530 */ nop
/* 0534 */ add.s  $f16, $f16, $f10
.L538:
/* 0538 */ lw     $t8, 0x0($a1)
/* 053C */ swc1   $f16, 0x60($t8)
/* 0540 */ lbu    $t6, 0x14($s0)
/* 0544 */ mtc1   $t6, $f18
/* 0548 */ bgez   $t6, .L560
/* 054C */ cvt.s.w $f4, $f18
/* 0550 */ lui    $at, 0x4F80
/* 0554 */ mtc1   $at, $f6
/* 0558 */ nop
/* 055C */ add.s  $f4, $f4, $f6
.L560:
/* 0560 */ lw     $t2, 0x0($a1)
/* 0564 */ swc1   $f4, 0x64($t2)
/* 0568 */ lbu    $t3, 0x15($s0)
/* 056C */ mtc1   $t3, $f8
/* 0570 */ bgez   $t3, .L588
/* 0574 */ cvt.s.w $f10, $f8
/* 0578 */ lui    $at, 0x4F80
/* 057C */ mtc1   $at, $f16
/* 0580 */ nop
/* 0584 */ add.s  $f10, $f10, $f16
.L588:
/* 0588 */ lw     $t9, 0x0($a1)
/* 058C */ swc1   $f10, 0x68($t9)
/* 0590 */ lbu    $t1, 0x16($s0)
/* 0594 */ mtc1   $t1, $f18
/* 0598 */ bgez   $t1, .L5B0
/* 059C */ cvt.s.w $f6, $f18
/* 05A0 */ lui    $at, 0x4F80
/* 05A4 */ mtc1   $at, $f4
/* 05A8 */ nop
/* 05AC */ add.s  $f6, $f6, $f4
.L5B0:
/* 05B0 */ lw     $t5, 0x0($a1)
/* 05B4 */ lui    $at, 0x4F80
/* 05B8 */ swc1   $f6, 0x6C($t5)
/* 05BC */ lbu    $t7, 0x17($s0)
/* 05C0 */ mtc1   $t7, $f8
/* 05C4 */ bgez   $t7, .L5D8
/* 05C8 */ cvt.s.w $f16, $f8
/* 05CC */ mtc1   $at, $f10
/* 05D0 */ nop
/* 05D4 */ add.s  $f16, $f16, $f10
.L5D8:
/* 05D8 */ lw     $t4, 0x0($a1)
/* 05DC */ lui    $at, 0x4F80
/* 05E0 */ swc1   $f16, 0x70($t4)
/* 05E4 */ lbu    $t8, 0x14($s0)
/* 05E8 */ mtc1   $t8, $f18
/* 05EC */ bgez   $t8, .L600
/* 05F0 */ cvt.s.w $f4, $f18
/* 05F4 */ mtc1   $at, $f6
/* 05F8 */ nop
/* 05FC */ add.s  $f4, $f4, $f6
.L600:
/* 0600 */ lw     $t6, 0x0($a1)
/* 0604 */ lui    $at, 0x4F80
/* 0608 */ swc1   $f4, 0x74($t6)
/* 060C */ lbu    $t2, 0x14($s0)
/* 0610 */ mtc1   $t2, $f8
/* 0614 */ bgez   $t2, .L628
/* 0618 */ cvt.s.w $f10, $f8
/* 061C */ mtc1   $at, $f16
/* 0620 */ nop
/* 0624 */ add.s  $f10, $f10, $f16
.L628:
/* 0628 */ lw     $t3, 0x0($a1)
/* 062C */ lui    $at, 0x4F80
/* 0630 */ swc1   $f10, 0x78($t3)
/* 0634 */ lbu    $t9, 0x1C($s0)
/* 0638 */ mtc1   $t9, $f18
/* 063C */ bgez   $t9, .L650
/* 0640 */ cvt.s.w $f6, $f18
/* 0644 */ mtc1   $at, $f4
/* 0648 */ nop
/* 064C */ add.s  $f6, $f6, $f4
.L650:
/* 0650 */ lw     $t1, 0x0($a1)
/* 0654 */ lui    $at, 0x4F80
/* 0658 */ swc1   $f6, 0x7C($t1)
/* 065C */ lbu    $t5, 0x1C($s0)
/* 0660 */ mtc1   $t5, $f8
/* 0664 */ bgez   $t5, .L678
/* 0668 */ cvt.s.w $f16, $f8
/* 066C */ mtc1   $at, $f10
/* 0670 */ nop
/* 0674 */ add.s  $f16, $f16, $f10
.L678:
/* 0678 */ lw     $t7, 0x0($a1)
/* 067C */ lui    $at, 0x4F80
/* 0680 */ swc1   $f16, 0x80($t7)
/* 0684 */ lbu    $t4, 0x1D($s0)
/* 0688 */ mtc1   $t4, $f18
/* 068C */ bgez   $t4, .L6A0
/* 0690 */ cvt.s.w $f4, $f18
/* 0694 */ mtc1   $at, $f6
/* 0698 */ nop
/* 069C */ add.s  $f4, $f4, $f6
.L6A0:
/* 06A0 */ lw     $t8, 0x0($a1)
/* 06A4 */ lui    $at, 0x4F80
/* 06A8 */ swc1   $f4, 0x84($t8)
/* 06AC */ lbu    $t6, 0x1E($s0)
/* 06B0 */ mtc1   $t6, $f8
/* 06B4 */ bgez   $t6, .L6C8
/* 06B8 */ cvt.s.w $f10, $f8
/* 06BC */ mtc1   $at, $f16
/* 06C0 */ nop
/* 06C4 */ add.s  $f10, $f10, $f16
.L6C8:
/* 06C8 */ lw     $t2, 0x0($a1)
/* 06CC */ lui    $at, 0x4F80
/* 06D0 */ swc1   $f10, 0x88($t2)
/* 06D4 */ lbu    $t3, 0x1F($s0)
/* 06D8 */ mtc1   $t3, $f18
/* 06DC */ bgez   $t3, .L6F0
/* 06E0 */ cvt.s.w $f6, $f18
/* 06E4 */ mtc1   $at, $f4
/* 06E8 */ nop
/* 06EC */ add.s  $f6, $f6, $f4
.L6F0:
/* 06F0 */ lw     $t9, 0x0($a1)
/* 06F4 */ lui    $at, 0x4F80
/* 06F8 */ swc1   $f6, 0x8C($t9)
/* 06FC */ lbu    $t1, 0x1C($s0)
/* 0700 */ mtc1   $t1, $f8
/* 0704 */ bgez   $t1, .L718
/* 0708 */ cvt.s.w $f16, $f8
/* 070C */ mtc1   $at, $f10
/* 0710 */ nop
/* 0714 */ add.s  $f16, $f16, $f10
.L718:
/* 0718 */ lw     $t5, 0x0($a1)
/* 071C */ lui    $at, 0x4F80
/* 0720 */ swc1   $f16, 0x90($t5)
/* 0724 */ lbu    $t7, 0x1C($s0)
/* 0728 */ mtc1   $t7, $f18
/* 072C */ bgez   $t7, .L740
/* 0730 */ cvt.s.w $f4, $f18
/* 0734 */ mtc1   $at, $f6
/* 0738 */ nop
/* 073C */ add.s  $f4, $f4, $f6
.L740:
/* 0740 */ lw     $t4, 0x0($a1)
/* 0744 */ swc1   $f4, 0x94($t4)
/* 0748 */ lhu    $t8, 0x2E($s0)
/* 074C */ lw     $t2, 0x0($a1)
/* 0750 */ addiu  $t6, $t8, 0x210
/* 0754 */ sw     $t6, 0xEC($t2)
/* 0758 */ lhu    $t3, 0x30($s0)
/* 075C */ lw     $t1, 0x0($a1)
/* 0760 */ addiu  $t9, $t3, 0x210
/* 0764 */ sw     $t9, 0xF0($t1)
/* 0768 */ lhu    $t5, 0x32($s0)
/* 076C */ lw     $t4, 0x0($a1)
/* 0770 */ addiu  $t7, $t5, 0x210
/* 0774 */ sw     $t7, 0xF4($t4)
/* 0778 */ lhu    $t8, 0x34($s0)
/* 077C */ lw     $t2, 0x0($a1)
/* 0780 */ addiu  $t6, $t8, 0x210
/* 0784 */ sw     $t6, 0xF8($t2)
/* 0788 */ lhu    $t3, 0x3E($s0)
/* 078C */ lw     $t1, 0x0($a1)
/* 0790 */ addiu  $t9, $t3, 0x210
/* 0794 */ sw     $t9, 0xFC($t1)
/* 0798 */ lhu    $t5, 0x40($s0)
/* 079C */ lw     $t4, 0x0($a1)
/* 07A0 */ addiu  $t7, $t5, 0x210
/* 07A4 */ sw     $t7, 0x100($t4)
/* 07A8 */ lhu    $t8, 0x42($s0)
/* 07AC */ lw     $t2, 0x0($a1)
/* 07B0 */ addiu  $t5, $zero, 0x1
/* 07B4 */ addiu  $t6, $t8, 0x210
/* 07B8 */ sw     $t6, 0x104($t2)
/* 07BC */ lhu    $t3, 0x44($s0)
/* 07C0 */ lw     $t1, 0x0($a1)
/* 07C4 */ addiu  $t9, $t3, 0x210
/* 07C8 */ sw     $t9, 0x108($t1)
/* 07CC */ lw     $t7, 0x0($a1)
/* 07D0 */ b      .L8FC
/* 07D4 */ sb     $t5, 0x114($t7)
.L7D8:
/* 07D8 */ beql   $t4, $zero, .L900
/* 07DC */ lw     $ra, 0x1C($sp)
/* 07E0 */ lbu    $t8, 0x112($v1)
/* 07E4 */ lw     $at, GOT_data($gp)
/* 07E8 */ addiu  $a0, $zero, 0x1
/* 07EC */ ori    $t6, $t8, 0x40
/* 07F0 */ sb     $t6, 0x112($v1)
/* 07F4 */ sw     $a0, %lo(data_4)($at)
/* 07F8 */ lui    $at, 0x3F80
/* 07FC */ mtc1   $at, $f8
/* 0800 */ lw     $t2, 0x0($a1)
/* 0804 */ lw     $at, GOT_ro($gp)
/* 0808 */ swc1   $f8, 0xC8($t2)
/* 080C */ lw     $a2, 0x0($a1)
/* 0810 */ lwc1   $f16, %lo(ro_14)($at)
/* 0814 */ lw     $at, GOT_data($gp)
/* 0818 */ lwc1   $f10, 0xC8($a2)
/* 081C */ mul.s  $f18, $f10, $f16
/* 0820 */ swc1   $f18, 0x40($a2)
/* 0824 */ lhu    $t3, 0x26($s0)
/* 0828 */ sll    $t9, $t3, 2
/* 082C */ addu   $t1, $a1, $t9
/* 0830 */ lw     $t5, 0x0($t1)
/* 0834 */ addiu  $t3, $zero, 0x168
/* 0838 */ lwc1   $f6, 0x40($t5)
/* 083C */ swc1   $f6, %lo(data_C)($at)
/* 0840 */ lhu    $t4, 0x26($s0)
/* 0844 */ lhu    $t7, 0x52($s0)
/* 0848 */ lui    $at, 0x4270
/* 084C */ sll    $t8, $t4, 2
/* 0850 */ addu   $t6, $a1, $t8
/* 0854 */ lw     $t2, 0x0($t6)
/* 0858 */ mtc1   $at, $f10
/* 085C */ sw     $t7, 0xDC($t2)
/* 0860 */ lhu    $t9, 0x26($s0)
/* 0864 */ sll    $t1, $t9, 2
/* 0868 */ addu   $t5, $a1, $t1
/* 086C */ lw     $t4, 0x0($t5)
/* 0870 */ sw     $t3, 0xDC($t4)
/* 0874 */ lhu    $t8, 0x26($s0)
/* 0878 */ sll    $t6, $t8, 2
/* 087C */ addu   $t7, $a1, $t6
/* 0880 */ lw     $v1, 0x0($t7)
/* 0884 */ lw     $t2, 0xDC($v1)
/* 0888 */ mtc1   $t2, $f4
/* 088C */ nop
/* 0890 */ cvt.s.w $f8, $f4
/* 0894 */ div.s  $f16, $f8, $f10
/* 0898 */ swc1   $f16, 0xC4($v1)
/* 089C */ lhu    $t9, 0x26($s0)
/* 08A0 */ sll    $t1, $t9, 2
/* 08A4 */ addu   $t5, $a1, $t1
/* 08A8 */ lw     $t3, 0x0($t5)
/* 08AC */ sw     $a0, 0xD8($t3)
/* 08B0 */ lhu    $t4, 0x26($s0)
/* 08B4 */ sll    $t8, $t4, 2
/* 08B8 */ addu   $t6, $a1, $t8
/* 08BC */ lw     $t7, 0x0($t6)
/* 08C0 */ sw     $zero, 0xD4($t7)
/* 08C4 */ lhu    $t9, 0x26($s0)
/* 08C8 */ lhu    $t2, 0x2A($s0)
/* 08CC */ sll    $t1, $t9, 2
/* 08D0 */ addu   $t5, $a1, $t1
/* 08D4 */ lw     $t3, 0x0($t5)
/* 08D8 */ sw     $t2, 0xCC($t3)
/* 08DC */ lhu    $t8, 0x26($s0)
/* 08E0 */ lhu    $t4, 0x2C($s0)
/* 08E4 */ sll    $t6, $t8, 2
/* 08E8 */ addu   $t7, $a1, $t6
/* 08EC */ lw     $t9, 0x0($t7)
/* 08F0 */ sw     $t4, 0xD0($t9)
/* 08F4 */ lw     $t1, 0x0($a1)
/* 08F8 */ sb     $zero, 0x114($t1)
.L8FC:
/* 08FC */ lw     $ra, 0x1C($sp)
.L900:
/* 0900 */ lw     $s0, 0x14($sp)
/* 0904 */ addiu  $sp, $sp, 0x20
/* 0908 */ jr     $ra
/* 090C */ nop

# Ends the sky and sets the light back to white.
# export 1
glabel newdayReset
/* 0910 */ lui    $gp, 0x0
/* 0914 */ ori    $gp, $gp, 0x0
/* 0918 */ nop
/* 091C */ addiu  $sp, $sp, -0x28
/* 0920 */ sw     $ra, 0x24($sp)
/* 0924 */ sw     $gp, 0x20($sp)
/* 0928 */ lw     $t6, GOT_bss($gp)
/* 092C */ lw     $t6, %lo(bss_30)($t6)
/* 0930 */ beqz   $t6, .L94C
/* 0934 */ nop
/* 0938 */ lw     $t9, GOT_text($gp)
/* 093C */ addiu  $t9, $t9, %lo(newdayFree)
/* 0940 */ jalr   $t9
/* 0944 */ nop
/* 0948 */ lw     $gp, 0x20($sp)
.L94C:
/* 094C */ lw     $t9, GOT_envFxActionStart($gp)
/* 0950 */ or     $a0, $zero, $zero
/* 0954 */ or     $a1, $zero, $zero
/* 0958 */ addiu  $a2, $zero, 0x4
/* 095C */ jalr   $t9
/* 0960 */ or     $a3, $zero, $zero
/* 0964 */ lw     $gp, 0x20($sp)
/* 0968 */ or     $a0, $zero, $zero
/* 096C */ lw     $t9, GOT_func_8001EBD0($gp)
/* 0970 */ jalr   $t9
/* 0974 */ nop
/* 0978 */ lw     $gp, 0x20($sp)
/* 097C */ addiu  $t7, $zero, -0x1
/* 0980 */ lw     $t9, GOT_text($gp)
/* 0984 */ lw     $at, GOT_data($gp)
/* 0988 */ addiu  $t9, $t9, %lo(newdayUpdateLight)
/* 098C */ jalr   $t9
/* 0990 */ sw     $t7, %lo(data_30)($at)
/* 0994 */ lw     $gp, 0x20($sp)
/* 0998 */ mtc1   $zero, $f0
/* 099C */ lui    $at, 0x3F80
/* 09A0 */ lw     $v0, GOT_data($gp)
/* 09A4 */ lw     $v1, GOT_data($gp)
/* 09A8 */ mtc1   $at, $f2
/* 09AC */ addiu  $v0, $v0, %lo(data_18)
/* 09B0 */ addiu  $v1, $v1, %lo(data_24)
/* 09B4 */ swc1   $f0, 0x0($v0)
/* 09B8 */ swc1   $f0, 0x8($v0)
/* 09BC */ swc1   $f0, 0x0($v1)
/* 09C0 */ swc1   $f0, 0x8($v1)
/* 09C4 */ swc1   $f2, 0x4($v0)
/* 09C8 */ swc1   $f2, 0x4($v1)
/* 09CC */ lw     $t9, GOT_lightFadeColour($gp)
/* 09D0 */ addiu  $a0, $zero, 0xFF
/* 09D4 */ addiu  $a1, $zero, 0xFF
/* 09D8 */ addiu  $a2, $zero, 0xFF
/* 09DC */ addiu  $a3, $zero, 0x1
/* 09E0 */ jalr   $t9
/* 09E4 */ sw     $zero, 0x10($sp)
/* 09E8 */ lw     $gp, 0x20($sp)
/* 09EC */ lw     $t9, GOT_text($gp)
/* 09F0 */ addiu  $t9, $t9, %lo(newdayInitCycle)
/* 09F4 */ jalr   $t9
/* 09F8 */ nop
/* 09FC */ lw     $gp, 0x20($sp)
/* 0A00 */ lw     $ra, 0x24($sp)
/* 0A04 */ addiu  $sp, $sp, 0x28
/* 0A08 */ jr     $ra
/* 0A0C */ nop

# Per frame: moves the time of day (86400 = one day) and all that follows from it.
# export 2
glabel newdayUpdate
/* 0A10 */ lui    $gp, 0x0
/* 0A14 */ ori    $gp, $gp, 0x0
/* 0A18 */ nop
/* 0A1C */ addiu  $sp, $sp, -0x38
/* 0A20 */ sw     $ra, 0x1C($sp)
/* 0A24 */ sw     $gp, 0x18($sp)
/* 0A28 */ sw     $a0, 0x38($sp)
/* 0A2C */ sw     $a1, 0x3C($sp)
/* 0A30 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 0A34 */ mtc1   $zero, $f4
/* 0A38 */ lw     $t6, 0x0($t6)
/* 0A3C */ swc1   $f4, 0x2C($sp)
/* 0A40 */ lw     $t7, 0x0($t6)
/* 0A44 */ lw     $t9, 0x9C($t7)  # gDLL_gameplay[38]
/* 0A48 */ jalr   $t9
/* 0A4C */ nop
/* 0A50 */ lw     $gp, 0x18($sp)
/* 0A54 */ sw     $v0, 0x28($sp)
/* 0A58 */ lw     $v1, GOT_bss($gp)
/* 0A5C */ lw     $at, GOT_data($gp)
/* 0A60 */ lw     $v1, %lo(bss_30)($v1)
/* 0A64 */ sb     $zero, %lo(data_C8)($at)
/* 0A68 */ beqz   $v1, .LC30
/* 0A6C */ nop
/* 0A70 */ lw     $t8, 0xDC($v1)
/* 0A74 */ beqz   $t8, .LAA0
/* 0A78 */ nop
/* 0A7C */ lw     $at, GOT_D_8008C958($gp)
/* 0A80 */ lwc1   $f6, 0xC4($v1)
/* 0A84 */ lwc1   $f16, 0xC0($v1)
/* 0A88 */ lwc1   $f8, 0x0($at)
/* 0A8C */ mul.s  $f10, $f6, $f8
/* 0A90 */ add.s  $f18, $f16, $f10
/* 0A94 */ swc1   $f18, 0xC0($v1)
/* 0A98 */ lw     $v1, GOT_bss($gp)
/* 0A9C */ lw     $v1, %lo(bss_30)($v1)
.LAA0:
/* 0AA0 */ lw     $at, GOT_ro($gp)
/* 0AA4 */ lwc1   $f0, 0xC0($v1)
/* 0AA8 */ lwc1   $f2, %lo(ro_18)($at)
/* 0AAC */ mov.s  $f12, $f0
/* 0AB0 */ c.le.s $f2, $f0
/* 0AB4 */ nop
/* 0AB8 */ bc1fl  .LAD4
/* 0ABC */ mtc1   $zero, $f6
/* 0AC0 */ sub.s  $f4, $f0, $f2
/* 0AC4 */ sub.s  $f12, $f12, $f2
/* 0AC8 */ b      .LAF4
/* 0ACC */ swc1   $f4, 0xC0($v1)
/* 0AD0 */ mtc1   $zero, $f6
.LAD4:
/* 0AD4 */ nop
/* 0AD8 */ c.lt.s $f12, $f6
/* 0ADC */ nop
/* 0AE0 */ bc1f   .LAF4
/* 0AE4 */ nop
/* 0AE8 */ add.s  $f8, $f0, $f2
/* 0AEC */ add.s  $f12, $f12, $f2
/* 0AF0 */ swc1   $f8, 0xC0($v1)
.LAF4:
/* 0AF4 */ lw     $t9, GOT_newdayIsNight($gp)
/* 0AF8 */ addiu  $a0, $sp, 0x2C
/* 0AFC */ swc1   $f12, 0x34($sp)
/* 0B00 */ jalr   $t9
/* 0B04 */ nop
/* 0B08 */ lw     $gp, 0x18($sp)
/* 0B0C */ beqz   $v0, .LB34
/* 0B10 */ lwc1   $f12, 0x34($sp)
/* 0B14 */ lw     $t0, GOT_data($gp)
/* 0B18 */ lw     $t0, %lo(data_1BC)($t0)
/* 0B1C */ bnez   $t0, .LB7C
/* 0B20 */ nop
/* 0B24 */ lw     $at, GOT_data($gp)
/* 0B28 */ addiu  $t1, $zero, 0x1
/* 0B2C */ b      .LB7C
/* 0B30 */ sw     $t1, %lo(data_1BC)($at)
.LB34:
/* 0B34 */ lw     $t2, GOT_data($gp)
/* 0B38 */ lw     $t2, %lo(data_1BC)($t2)
/* 0B3C */ beqz   $t2, .LB7C
/* 0B40 */ nop
/* 0B44 */ lw     $v1, GOT_bss($gp)
/* 0B48 */ lw     $v1, %lo(bss_30)($v1)
/* 0B4C */ lw     $t3, 0xE4($v1)
/* 0B50 */ addiu  $t4, $t3, 0x1
/* 0B54 */ sw     $t4, 0xE4($v1)
/* 0B58 */ lw     $v1, GOT_bss($gp)
/* 0B5C */ lw     $v1, %lo(bss_30)($v1)
/* 0B60 */ lw     $t5, 0xE4($v1)
/* 0B64 */ slti   $at, $t5, 0x1F
/* 0B68 */ bnez   $at, .LB74
/* 0B6C */ nop
/* 0B70 */ sw     $zero, 0xE4($v1)
.LB74:
/* 0B74 */ lw     $at, GOT_data($gp)
/* 0B78 */ sw     $zero, %lo(data_1BC)($at)
.LB7C:
/* 0B7C */ lw     $v1, GOT_bss($gp)
/* 0B80 */ lw     $v1, %lo(bss_30)($v1)
/* 0B84 */ lbu    $t6, 0x112($v1)
/* 0B88 */ andi   $t7, $t6, 0x40
/* 0B8C */ beqz   $t7, .LBB8
/* 0B90 */ nop
/* 0B94 */ lw     $t9, GOT_text($gp)
/* 0B98 */ swc1   $f12, 0x34($sp)
/* 0B9C */ addiu  $t9, $t9, %lo(newdayUpdateFade)
/* 0BA0 */ jalr   $t9
/* 0BA4 */ nop
/* 0BA8 */ lw     $gp, 0x18($sp)
/* 0BAC */ lwc1   $f12, 0x34($sp)
/* 0BB0 */ lw     $v1, GOT_bss($gp)
/* 0BB4 */ lw     $v1, %lo(bss_30)($v1)
.LBB8:
/* 0BB8 */ beqz   $v1, .LBF0
/* 0BBC */ nop
/* 0BC0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0BC4 */ lw     $at, GOT_data($gp)
/* 0BC8 */ jalr   $t9
/* 0BCC */ swc1   $f12, %lo(data_5C)($at)
/* 0BD0 */ beqz   $v0, .LC00
/* 0BD4 */ lw     $gp, 0x18($sp)
/* 0BD8 */ lw     $t9, GOT_bss($gp)
/* 0BDC */ lw     $t8, 0x28($sp)
/* 0BE0 */ lw     $t9, %lo(bss_30)($t9)
/* 0BE4 */ lwc1   $f16, 0xC0($t9)
/* 0BE8 */ b      .LC00
/* 0BEC */ swc1   $f16, 0x0($t8)
.LBF0:
/* 0BF0 */ lw     $at, GOT_ro($gp)
/* 0BF4 */ lwc1   $f10, %lo(ro_1C)($at)
/* 0BF8 */ lw     $at, GOT_data($gp)
/* 0BFC */ swc1   $f10, %lo(data_5C)($at)
.LC00:
/* 0C00 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0C04 */ jalr   $t9
/* 0C08 */ nop
/* 0C0C */ beqz   $v0, .LC30
/* 0C10 */ lw     $gp, 0x18($sp)
/* 0C14 */ lw     $v1, GOT_bss($gp)
/* 0C18 */ lw     $t0, 0x28($sp)
/* 0C1C */ lw     $v1, %lo(bss_30)($v1)
/* 0C20 */ beqz   $v1, .LC30
/* 0C24 */ nop
/* 0C28 */ lwc1   $f18, 0xC0($v1)
/* 0C2C */ swc1   $f18, 0x0($t0)
.LC30:
/* 0C30 */ lw     $t9, GOT_text($gp)
/* 0C34 */ lw     $at, GOT_data($gp)
/* 0C38 */ addiu  $t9, $t9, %lo(newdayUpdateCycle)
/* 0C3C */ jalr   $t9
/* 0C40 */ sb     $zero, %lo(data_58)($at)
/* 0C44 */ lw     $gp, 0x18($sp)
/* 0C48 */ lw     $ra, 0x1C($sp)
/* 0C4C */ addiu  $sp, $sp, 0x38
/* 0C50 */ jr     $ra
/* 0C54 */ nop

# Draws sun and moon if asked and then sets the light.
# export 3
glabel newdayDrawSun
/* 0C58 */ lui    $gp, 0x0
/* 0C5C */ ori    $gp, $gp, 0x0
/* 0C60 */ nop
/* 0C64 */ addiu  $sp, $sp, -0x20
/* 0C68 */ sw     $ra, 0x1C($sp)
/* 0C6C */ sw     $gp, 0x18($sp)
/* 0C70 */ sw     $a0, 0x20($sp)
/* 0C74 */ sw     $a1, 0x24($sp)
/* 0C78 */ sw     $a2, 0x28($sp)
/* 0C7C */ lw     $t9, GOT_func_8001EBE0($gp)
/* 0C80 */ jalr   $t9
/* 0C84 */ nop
/* 0C88 */ bnez   $v0, .LCB8
/* 0C8C */ lw     $gp, 0x18($sp)
/* 0C90 */ lbu    $t6, 0x2B($sp)
/* 0C94 */ beqz   $t6, .LCB8
/* 0C98 */ nop
/* 0C9C */ lw     $t9, GOT_text($gp)
/* 0CA0 */ lw     $a0, 0x20($sp)
/* 0CA4 */ lw     $a1, 0x24($sp)
/* 0CA8 */ addiu  $t9, $t9, %lo(newdayDrawSunMoon)
/* 0CAC */ jalr   $t9
/* 0CB0 */ nop
/* 0CB4 */ lw     $gp, 0x18($sp)
.LCB8:
/* 0CB8 */ lw     $t9, GOT_text($gp)
/* 0CBC */ addiu  $t9, $t9, %lo(newdayUpdateLight)
/* 0CC0 */ jalr   $t9
/* 0CC4 */ nop
/* 0CC8 */ lw     $gp, 0x18($sp)
/* 0CCC */ lw     $ra, 0x1C($sp)
/* 0CD0 */ addiu  $sp, $sp, 0x20
/* 0CD4 */ jr     $ra
/* 0CD8 */ nop

# Time of day.
# export 4
glabel newdayGetTime
/* 0CDC */ lui    $gp, 0x0
/* 0CE0 */ ori    $gp, $gp, 0x0
/* 0CE4 */ nop
/* 0CE8 */ lw     $v0, GOT_bss($gp)
/* 0CEC */ lw     $v0, %lo(bss_30)($v0)
/* 0CF0 */ beqz   $v0, .LD00
/* 0CF4 */ nop
/* 0CF8 */ lwc1   $f4, 0xC0($v0)
/* 0CFC */ swc1   $f4, 0x0($a0)
.LD00:
/* 0D00 */ jr     $ra
/* 0D04 */ nop

# Speed of the clock.
# export 5
glabel newdayGetSpeed
/* 0D08 */ lui    $gp, 0x0
/* 0D0C */ ori    $gp, $gp, 0x0
/* 0D10 */ nop
/* 0D14 */ lw     $v0, GOT_bss($gp)
/* 0D18 */ lw     $v0, %lo(bss_30)($v0)
/* 0D1C */ beql   $v0, $zero, .LD40
/* 0D20 */ mtc1   $zero, $f8
/* 0D24 */ lw     $t6, 0xDC($v0)
/* 0D28 */ mtc1   $t6, $f4
/* 0D2C */ nop
/* 0D30 */ cvt.s.w $f6, $f4
/* 0D34 */ jr     $ra
/* 0D38 */ swc1   $f6, 0x0($a0)
/* 0D3C */ mtc1   $zero, $f8
.LD40:
/* 0D40 */ nop
/* 0D44 */ swc1   $f8, 0x0($a0)
/* 0D48 */ jr     $ra
/* 0D4C */ nop

# Sets the speed of the clock.
# export 6
glabel newdaySetSpeed
/* 0D50 */ lui    $gp, 0x0
/* 0D54 */ ori    $gp, $gp, 0x0
/* 0D58 */ nop
/* 0D5C */ lw     $v1, GOT_bss($gp)
/* 0D60 */ addiu  $v1, $v1, %lo(bss_30)
/* 0D64 */ lw     $v0, 0x0($v1)
/* 0D68 */ beqz   $v0, .LDA4
/* 0D6C */ nop
/* 0D70 */ trunc.w.s $f4, $f12
/* 0D74 */ lui    $at, 0x4270
/* 0D78 */ mtc1   $at, $f10
/* 0D7C */ mfc1   $t7, $f4
/* 0D80 */ nop
/* 0D84 */ sw     $t7, 0xDC($v0)
/* 0D88 */ lw     $v0, 0x0($v1)
/* 0D8C */ lw     $t8, 0xDC($v0)
/* 0D90 */ mtc1   $t8, $f6
/* 0D94 */ nop
/* 0D98 */ cvt.s.w $f8, $f6
/* 0D9C */ div.s  $f16, $f8, $f10
/* 0DA0 */ swc1   $f16, 0xC4($v0)
.LDA4:
/* 0DA4 */ jr     $ra
/* 0DA8 */ nop

# gives the counter that goes up by 1 each morning; newdayDrawSunMoon fetches it, never uses it
# export 7
glabel newdayGetMoonDay
/* 0DAC */ lui    $gp, 0x0
/* 0DB0 */ ori    $gp, $gp, 0x0
/* 0DB4 */ nop
/* 0DB8 */ lw     $v0, GOT_bss($gp)
/* 0DBC */ lw     $v0, %lo(bss_30)($v0)
/* 0DC0 */ beql   $v0, $zero, .LDEC
/* 0DC4 */ sw     $zero, 0x0($a0)
/* 0DC8 */ lw     $t6, 0xE4($v0)
/* 0DCC */ mtc1   $t6, $f4
/* 0DD0 */ nop
/* 0DD4 */ cvt.s.w $f6, $f4
/* 0DD8 */ trunc.w.s $f8, $f6
/* 0DDC */ mfc1   $t8, $f8
/* 0DE0 */ jr     $ra
/* 0DE4 */ sw     $t8, 0x0($a0)
/* 0DE8 */ sw     $zero, 0x0($a0)
.LDEC:
/* 0DEC */ jr     $ra
/* 0DF0 */ nop

# Is it before 5:00 or after 21:00, and how far into this part of the day.
# export 8
glabel newdayIsNight
/* 0DF4 */ lui    $gp, 0x0
/* 0DF8 */ ori    $gp, $gp, 0x0
/* 0DFC */ nop
/* 0E00 */ lw     $t6, GOT_bss($gp)
/* 0E04 */ lw     $t6, %lo(bss_30)($t6)
/* 0E08 */ bnez   $t6, .LE20
/* 0E0C */ nop
/* 0E10 */ mtc1   $zero, $f4
/* 0E14 */ or     $v0, $zero, $zero
/* 0E18 */ jr     $ra
/* 0E1C */ swc1   $f4, 0x0($a0)
.LE20:
/* 0E20 */ lw     $at, GOT_ro($gp)
/* 0E24 */ lwc1   $f2, %lo(ro_20)($at)
/* 0E28 */ lw     $at, GOT_data($gp)
/* 0E2C */ lwc1   $f0, %lo(data_5C)($at)
/* 0E30 */ c.le.s $f2, $f0
/* 0E34 */ nop
/* 0E38 */ bc1tl  .LE5C
/* 0E3C */ c.le.s $f2, $f0
/* 0E40 */ lw     $at, GOT_ro($gp)
/* 0E44 */ lwc1   $f12, %lo(ro_24)($at)
/* 0E48 */ c.lt.s $f0, $f12
/* 0E4C */ nop
/* 0E50 */ bc1fl  .LE90
/* 0E54 */ sub.s  $f16, $f2, $f0
/* 0E58 */ c.le.s $f2, $f0
.LE5C:
/* 0E5C */ lw     $at, GOT_ro($gp)
/* 0E60 */ bc1f   .LE7C
/* 0E64 */ lwc1   $f12, %lo(ro_28)($at)
/* 0E68 */ sub.s  $f6, $f0, $f2
/* 0E6C */ addiu  $v0, $zero, 0x1
/* 0E70 */ add.s  $f8, $f6, $f12
/* 0E74 */ jr     $ra
/* 0E78 */ swc1   $f8, 0x0($a0)
.LE7C:
/* 0E7C */ sub.s  $f10, $f12, $f0
/* 0E80 */ swc1   $f10, 0x0($a0)
/* 0E84 */ jr     $ra
/* 0E88 */ addiu  $v0, $zero, 0x1
/* 0E8C */ sub.s  $f16, $f2, $f0
.LE90:
/* 0E90 */ or     $v0, $zero, $zero
/* 0E94 */ swc1   $f16, 0x0($a0)
/* 0E98 */ jr     $ra
/* 0E9C */ nop

# Sets the time of day, taken modulo one day.
# export 9
glabel newdaySetTime
/* 0EA0 */ lui    $gp, 0x0
/* 0EA4 */ ori    $gp, $gp, 0x0
/* 0EA8 */ nop
/* 0EAC */ lw     $at, GOT_ro($gp)
/* 0EB0 */ lwc1   $f2, %lo(ro_2C)($at)
/* 0EB4 */ c.le.s $f2, $f12
/* 0EB8 */ lw     $at, GOT_data($gp)
/* 0EBC */ addiu  $t6, $zero, 0x1
/* 0EC0 */ mov.s  $f0, $f12
/* 0EC4 */ bc1f   .LEF4
/* 0EC8 */ sb     $t6, %lo(data_58)($at)
/* 0ECC */ div.s  $f0, $f12, $f2
/* 0ED0 */ trunc.w.s $f4, $f0
/* 0ED4 */ mfc1   $t8, $f4
/* 0ED8 */ nop
/* 0EDC */ mtc1   $t8, $f6
/* 0EE0 */ nop
/* 0EE4 */ cvt.s.w $f8, $f6
/* 0EE8 */ sub.s  $f0, $f0, $f8
/* 0EEC */ mul.s  $f0, $f0, $f2
/* 0EF0 */ nop
.LEF4:
/* 0EF4 */ lw     $v0, GOT_bss($gp)
/* 0EF8 */ lw     $v0, %lo(bss_30)($v0)
/* 0EFC */ beqz   $v0, .LF0C
/* 0F00 */ nop
/* 0F04 */ b      .LF14
/* 0F08 */ swc1   $f0, 0xC0($v0)
.LF0C:
/* 0F0C */ lw     $at, GOT_data($gp)
/* 0F10 */ swc1   $f0, %lo(data_5C)($at)
.LF14:
/* 0F14 */ lw     $at, GOT_data($gp)
/* 0F18 */ swc1   $f0, %lo(data_8)($at)
/* 0F1C */ jr     $ra
/* 0F20 */ nop

# returns 1 from newdayStart until the light has faded over to the current sky record, then 0
# export 10
glabel newdayIsLightBlending
/* 0F24 */ lui    $gp, 0x0
/* 0F28 */ ori    $gp, $gp, 0x0
/* 0F2C */ nop
/* 0F30 */ lw     $v0, GOT_data($gp)
/* 0F34 */ lw     $v0, %lo(data_60)($v0)
/* 0F38 */ jr     $ra
/* 0F3C */ nop

# Splits a number of frames into hours, minutes and seconds (60 frames).
# export 11
glabel newdaySplitTime
/* 0F40 */ lui    $a0, 0x3
/* 0F44 */ ori    $a0, $a0, 0x4BC0
/* 0F48 */ addiu  $t0, $zero, 0xE10
/* 0F4C */ trunc.w.s $f4, $f12
/* 0F50 */ mfc1   $v0, $f4
/* 0F54 */ nop
/* 0F58 */ div    $zero, $v0, $a0
/* 0F5C */ mflo   $t7
/* 0F60 */ sh     $t7, 0x0($a1)
/* 0F64 */ lh     $t8, 0x0($a1)
/* 0F68 */ bnez   $a0, .LF74
/* 0F6C */ nop
/* 0F70 */ break  7
.LF74:
/* 0F74 */ addiu  $at, $zero, -0x1
/* 0F78 */ bne    $a0, $at, .LF8C
/* 0F7C */ lui    $at, 0x8000
/* 0F80 */ bne    $v0, $at, .LF8C
/* 0F84 */ nop
/* 0F88 */ break  6
.LF8C:
/* 0F8C */ multu  $t8, $a0
/* 0F90 */ mflo   $t9
/* 0F94 */ subu   $v1, $v0, $t9
/* 0F98 */ nop
/* 0F9C */ div    $zero, $v1, $t0
/* 0FA0 */ mflo   $t1
/* 0FA4 */ sh     $t1, 0x0($a2)
/* 0FA8 */ lh     $t2, 0x0($a2)
/* 0FAC */ bnez   $t0, .LFB8
/* 0FB0 */ nop
/* 0FB4 */ break  7
.LFB8:
/* 0FB8 */ addiu  $at, $zero, -0x1
/* 0FBC */ bne    $t0, $at, .LFD0
/* 0FC0 */ lui    $at, 0x8000
/* 0FC4 */ bne    $v1, $at, .LFD0
/* 0FC8 */ nop
/* 0FCC */ break  6
.LFD0:
/* 0FD0 */ multu  $t2, $t0
/* 0FD4 */ addiu  $at, $zero, 0x3C
/* 0FD8 */ mflo   $t3
/* 0FDC */ subu   $v1, $v1, $t3
/* 0FE0 */ nop
/* 0FE4 */ div    $zero, $v1, $at
/* 0FE8 */ mflo   $t4
/* 0FEC */ sh     $t4, 0x0($a3)
/* 0FF0 */ nop
/* 0FF4 */ jr     $ra
/* 0FF8 */ nop

# value 0x56 of the sky record; while it is set the player breathes out particle effect 0xC9
# export 12
glabel newdayIsCold
/* 0FFC */ lui    $gp, 0x0
/* 1000 */ ori    $gp, $gp, 0x0
/* 1004 */ nop
/* 1008 */ lw     $v1, GOT_bss($gp)
/* 100C */ or     $v0, $zero, $zero
/* 1010 */ lw     $v1, %lo(bss_30)($v1)
/* 1014 */ beqz   $v1, .L1024
/* 1018 */ nop
/* 101C */ jr     $ra
/* 1020 */ lw     $v0, 0xE8($v1)
.L1024:
/* 1024 */ jr     $ra
/* 1028 */ nop

# Draws the sky with colours between the 8 parts of the day.
# export 13
glabel newdayDrawSky
/* 102C */ lui    $gp, 0x0
/* 1030 */ ori    $gp, $gp, 0x0
/* 1034 */ nop
/* 1038 */ addiu  $sp, $sp, -0x68
/* 103C */ sw     $s1, 0x24($sp)
/* 1040 */ or     $s1, $a0, $zero
/* 1044 */ sw     $ra, 0x2C($sp)
/* 1048 */ sw     $gp, 0x28($sp)
/* 104C */ sw     $s0, 0x20($sp)
/* 1050 */ sw     $a1, 0x6C($sp)
/* 1054 */ lw     $t9, GOT_func_8003DB5C($gp)
/* 1058 */ sw     $zero, 0x44($sp)
/* 105C */ jalr   $t9
/* 1060 */ nop
/* 1064 */ lw     $gp, 0x28($sp)
/* 1068 */ mtc1   $zero, $f8
/* 106C */ mtc1   $zero, $f18
/* 1070 */ lw     $at, GOT_data($gp)
/* 1074 */ lwc1   $f4, %lo(data_5C)($at)
/* 1078 */ lw     $at, GOT_ro($gp)
/* 107C */ lwc1   $f6, %lo(ro_30)($at)
/* 1080 */ lui    $at, 0x3F80
/* 1084 */ mtc1   $at, $f10
/* 1088 */ div.s  $f0, $f4, $f6
/* 108C */ c.lt.s $f0, $f8
/* 1090 */ nop
/* 1094 */ bc1fl  .L10A8
/* 1098 */ c.lt.s $f10, $f0
/* 109C */ mtc1   $zero, $f0
/* 10A0 */ nop
/* 10A4 */ c.lt.s $f10, $f0
.L10A8:
/* 10A8 */ nop
/* 10AC */ bc1f   .L10BC
/* 10B0 */ lui    $at, 0x3F80
/* 10B4 */ mtc1   $at, $f0
/* 10B8 */ nop
.L10BC:
/* 10BC */ c.le.s $f18, $f0
/* 10C0 */ mtc1   $zero, $f16
/* 10C4 */ bc1f   .L10F4
/* 10C8 */ swc1   $f16, 0x30($sp)
/* 10CC */ lui    $at, 0x3E00
/* 10D0 */ mtc1   $at, $f2
/* 10D4 */ nop
/* 10D8 */ c.lt.s $f0, $f2
/* 10DC */ nop
/* 10E0 */ bc1fl  .L10F8
/* 10E4 */ lui    $at, 0x3E00
/* 10E8 */ div.s  $f4, $f0, $f2
/* 10EC */ b      .L1304
/* 10F0 */ swc1   $f4, 0x30($sp)
.L10F4:
/* 10F4 */ lui    $at, 0x3E00
.L10F8:
/* 10F8 */ mtc1   $at, $f2
/* 10FC */ lui    $at, 0x3E80
/* 1100 */ c.le.s $f2, $f0
/* 1104 */ nop
/* 1108 */ bc1fl  .L1144
/* 110C */ lui    $at, 0x3E80
/* 1110 */ mtc1   $at, $f12
/* 1114 */ nop
/* 1118 */ c.lt.s $f0, $f12
/* 111C */ nop
/* 1120 */ bc1fl  .L1144
/* 1124 */ lui    $at, 0x3E80
/* 1128 */ sub.s  $f6, $f0, $f2
/* 112C */ addiu  $t6, $zero, 0x1
/* 1130 */ sw     $t6, 0x44($sp)
/* 1134 */ div.s  $f8, $f6, $f2
/* 1138 */ b      .L1304
/* 113C */ swc1   $f8, 0x30($sp)
/* 1140 */ lui    $at, 0x3E80
.L1144:
/* 1144 */ mtc1   $at, $f12
/* 1148 */ lui    $at, 0x3EC0
/* 114C */ c.le.s $f12, $f0
/* 1150 */ nop
/* 1154 */ bc1fl  .L1190
/* 1158 */ lui    $at, 0x3EC0
/* 115C */ mtc1   $at, $f14
/* 1160 */ nop
/* 1164 */ c.lt.s $f0, $f14
/* 1168 */ nop
/* 116C */ bc1fl  .L1190
/* 1170 */ lui    $at, 0x3EC0
/* 1174 */ sub.s  $f10, $f0, $f12
/* 1178 */ addiu  $t7, $zero, 0x2
/* 117C */ sw     $t7, 0x44($sp)
/* 1180 */ div.s  $f16, $f10, $f2
/* 1184 */ b      .L1304
/* 1188 */ swc1   $f16, 0x30($sp)
/* 118C */ lui    $at, 0x3EC0
.L1190:
/* 1190 */ mtc1   $at, $f14
/* 1194 */ lui    $at, 0x3F00
/* 1198 */ c.le.s $f14, $f0
/* 119C */ nop
/* 11A0 */ bc1fl  .L11DC
/* 11A4 */ lui    $at, 0x3F00
/* 11A8 */ mtc1   $at, $f12
/* 11AC */ nop
/* 11B0 */ c.lt.s $f0, $f12
/* 11B4 */ nop
/* 11B8 */ bc1fl  .L11DC
/* 11BC */ lui    $at, 0x3F00
/* 11C0 */ sub.s  $f18, $f0, $f14
/* 11C4 */ addiu  $t8, $zero, 0x3
/* 11C8 */ sw     $t8, 0x44($sp)
/* 11CC */ div.s  $f4, $f18, $f2
/* 11D0 */ b      .L1304
/* 11D4 */ swc1   $f4, 0x30($sp)
/* 11D8 */ lui    $at, 0x3F00
.L11DC:
/* 11DC */ mtc1   $at, $f12
/* 11E0 */ lui    $at, 0x3F20
/* 11E4 */ c.le.s $f12, $f0
/* 11E8 */ nop
/* 11EC */ bc1fl  .L1228
/* 11F0 */ lui    $at, 0x3F20
/* 11F4 */ mtc1   $at, $f14
/* 11F8 */ nop
/* 11FC */ c.lt.s $f0, $f14
/* 1200 */ nop
/* 1204 */ bc1fl  .L1228
/* 1208 */ lui    $at, 0x3F20
/* 120C */ sub.s  $f6, $f0, $f12
/* 1210 */ addiu  $t9, $zero, 0x4
/* 1214 */ sw     $t9, 0x44($sp)
/* 1218 */ div.s  $f8, $f6, $f2
/* 121C */ b      .L1304
/* 1220 */ swc1   $f8, 0x30($sp)
/* 1224 */ lui    $at, 0x3F20
.L1228:
/* 1228 */ mtc1   $at, $f14
/* 122C */ lui    $at, 0x3F40
/* 1230 */ c.le.s $f14, $f0
/* 1234 */ nop
/* 1238 */ bc1fl  .L1274
/* 123C */ lui    $at, 0x3F40
/* 1240 */ mtc1   $at, $f12
/* 1244 */ nop
/* 1248 */ c.lt.s $f0, $f12
/* 124C */ nop
/* 1250 */ bc1fl  .L1274
/* 1254 */ lui    $at, 0x3F40
/* 1258 */ sub.s  $f10, $f0, $f14
/* 125C */ addiu  $t6, $zero, 0x5
/* 1260 */ sw     $t6, 0x44($sp)
/* 1264 */ div.s  $f16, $f10, $f2
/* 1268 */ b      .L1304
/* 126C */ swc1   $f16, 0x30($sp)
/* 1270 */ lui    $at, 0x3F40
.L1274:
/* 1274 */ mtc1   $at, $f12
/* 1278 */ lui    $at, 0x3F60
/* 127C */ c.le.s $f12, $f0
/* 1280 */ nop
/* 1284 */ bc1fl  .L12C0
/* 1288 */ lui    $at, 0x3F60
/* 128C */ mtc1   $at, $f14
/* 1290 */ nop
/* 1294 */ c.lt.s $f0, $f14
/* 1298 */ nop
/* 129C */ bc1fl  .L12C0
/* 12A0 */ lui    $at, 0x3F60
/* 12A4 */ sub.s  $f18, $f0, $f12
/* 12A8 */ addiu  $t7, $zero, 0x6
/* 12AC */ sw     $t7, 0x44($sp)
/* 12B0 */ div.s  $f4, $f18, $f2
/* 12B4 */ b      .L1304
/* 12B8 */ swc1   $f4, 0x30($sp)
/* 12BC */ lui    $at, 0x3F60
.L12C0:
/* 12C0 */ mtc1   $at, $f14
/* 12C4 */ lui    $at, 0x3F80
/* 12C8 */ c.le.s $f14, $f0
/* 12CC */ nop
/* 12D0 */ bc1f   .L1304
/* 12D4 */ nop
/* 12D8 */ mtc1   $at, $f6
/* 12DC */ nop
/* 12E0 */ c.le.s $f0, $f6
/* 12E4 */ nop
/* 12E8 */ bc1f   .L1304
/* 12EC */ nop
/* 12F0 */ sub.s  $f8, $f0, $f14
/* 12F4 */ addiu  $t8, $zero, 0x7
/* 12F8 */ sw     $t8, 0x44($sp)
/* 12FC */ div.s  $f10, $f8, $f2
/* 1300 */ swc1   $f10, 0x30($sp)
.L1304:
/* 1304 */ lw     $s0, GOT_bss($gp)
/* 1308 */ addiu  $s0, $s0, %lo(bss_30)
/* 130C */ lw     $v1, 0x0($s0)
/* 1310 */ beqz   $v1, .L17C0
/* 1314 */ nop
/* 1318 */ lw     $t6, GOT_data($gp)
/* 131C */ lw     $t9, 0x44($sp)
/* 1320 */ lw     $t6, %lo(data_30)($t6)
/* 1324 */ beq    $t9, $t6, .L17C0
/* 1328 */ nop
/* 132C */ lw     $t7, GOT_data($gp)
/* 1330 */ lbu    $t7, %lo(data_C8)($t7)
/* 1334 */ bnez   $t7, .L17C0
/* 1338 */ nop
/* 133C */ sw     $t9, 0x10C($v1)
/* 1340 */ lw     $v1, 0x0($s0)
/* 1344 */ lbu    $t8, 0x114($v1)
/* 1348 */ beql   $t8, $zero, .L1384
/* 134C */ lw     $a0, 0x18($v1)
/* 1350 */ lw     $t2, GOT_data($gp)
/* 1354 */ lw     $t6, 0x1C($v1)
/* 1358 */ lw     $at, GOT_data($gp)
/* 135C */ lh     $t2, %lo(data_1C4)($t2)
/* 1360 */ sw     $t6, 0x18($v1)
/* 1364 */ lw     $t7, 0x0($s0)
/* 1368 */ lw     $a0, 0x18($t7)
/* 136C */ lbu    $t9, 0x5($a0)
/* 1370 */ addiu  $t8, $t9, 0x1
/* 1374 */ sb     $t8, 0x5($a0)
/* 1378 */ b      .L13A4
/* 137C */ sh     $t2, %lo(data_1C0)($at)
/* 1380 */ lw     $a0, 0x18($v1)
.L1384:
/* 1384 */ beql   $a0, $zero, .L13A4
/* 1388 */ sw     $zero, 0x18($v1)
/* 138C */ lw     $t9, GOT_texFree($gp)
/* 1390 */ jalr   $t9
/* 1394 */ nop
/* 1398 */ lw     $gp, 0x28($sp)
/* 139C */ lw     $v1, 0x0($s0)
/* 13A0 */ sw     $zero, 0x18($v1)
.L13A4:
/* 13A4 */ lw     $v1, 0x0($s0)
/* 13A8 */ lw     $a0, 0x1C($v1)
/* 13AC */ beql   $a0, $zero, .L13CC
/* 13B0 */ sw     $zero, 0x1C($v1)
/* 13B4 */ lw     $t9, GOT_texFree($gp)
/* 13B8 */ jalr   $t9
/* 13BC */ nop
/* 13C0 */ lw     $gp, 0x28($sp)
/* 13C4 */ lw     $v1, 0x0($s0)
/* 13C8 */ sw     $zero, 0x1C($v1)
.L13CC:
/* 13CC */ lw     $v1, 0x0($s0)
/* 13D0 */ addiu  $a0, $zero, 0x1
/* 13D4 */ lw     $v0, 0x10C($v1)
/* 13D8 */ bnez   $v0, .L1454
/* 13DC */ nop
/* 13E0 */ lbu    $t6, 0x114($v1)
/* 13E4 */ addiu  $a0, $zero, 0x1
/* 13E8 */ beq    $a0, $t6, .L1420
/* 13EC */ nop
/* 13F0 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 13F4 */ lw     $a0, 0xEC($v1)
/* 13F8 */ jalr   $t9
/* 13FC */ nop
/* 1400 */ lw     $t7, 0x0($s0)
/* 1404 */ lw     $gp, 0x28($sp)
/* 1408 */ sw     $v0, 0x18($t7)
/* 140C */ lw     $v1, 0x0($s0)
/* 1410 */ lw     $at, GOT_data($gp)
/* 1414 */ lw     $t9, 0xEC($v1)
/* 1418 */ addiu  $t8, $t9, -0x210
/* 141C */ sh     $t8, %lo(data_1C0)($at)
.L1420:
/* 1420 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 1424 */ lw     $a0, 0xF0($v1)
/* 1428 */ jalr   $t9
/* 142C */ nop
/* 1430 */ lw     $t6, 0x0($s0)
/* 1434 */ lw     $gp, 0x28($sp)
/* 1438 */ sw     $v0, 0x1C($t6)
/* 143C */ lw     $v1, 0x0($s0)
/* 1440 */ lw     $t2, 0xF0($v1)
/* 1444 */ addiu  $t2, $t2, -0x210
/* 1448 */ sll    $t7, $t2, 16
/* 144C */ b      .L17A0
/* 1450 */ sra    $t2, $t7, 16
.L1454:
/* 1454 */ bne    $a0, $v0, .L14CC
/* 1458 */ addiu  $at, $zero, 0x2
/* 145C */ lbu    $t8, 0x114($v1)
/* 1460 */ beq    $a0, $t8, .L1498
/* 1464 */ nop
/* 1468 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 146C */ lw     $a0, 0xF0($v1)
/* 1470 */ jalr   $t9
/* 1474 */ nop
/* 1478 */ lw     $t6, 0x0($s0)
/* 147C */ lw     $gp, 0x28($sp)
/* 1480 */ sw     $v0, 0x18($t6)
/* 1484 */ lw     $v1, 0x0($s0)
/* 1488 */ lw     $at, GOT_data($gp)
/* 148C */ lw     $t7, 0xF0($v1)
/* 1490 */ addiu  $t9, $t7, -0x210
/* 1494 */ sh     $t9, %lo(data_1C0)($at)
.L1498:
/* 1498 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 149C */ lw     $a0, 0xF4($v1)
/* 14A0 */ jalr   $t9
/* 14A4 */ nop
/* 14A8 */ lw     $t8, 0x0($s0)
/* 14AC */ lw     $gp, 0x28($sp)
/* 14B0 */ sw     $v0, 0x1C($t8)
/* 14B4 */ lw     $v1, 0x0($s0)
/* 14B8 */ lw     $t2, 0xF4($v1)
/* 14BC */ addiu  $t2, $t2, -0x210
/* 14C0 */ sll    $t6, $t2, 16
/* 14C4 */ b      .L17A0
/* 14C8 */ sra    $t2, $t6, 16
.L14CC:
/* 14CC */ bnel   $v0, $at, .L1548
/* 14D0 */ addiu  $at, $zero, 0x3
/* 14D4 */ lbu    $t9, 0x114($v1)
/* 14D8 */ beq    $a0, $t9, .L1510
/* 14DC */ nop
/* 14E0 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 14E4 */ lw     $a0, 0xF4($v1)
/* 14E8 */ jalr   $t9
/* 14EC */ nop
/* 14F0 */ lw     $t8, 0x0($s0)
/* 14F4 */ lw     $gp, 0x28($sp)
/* 14F8 */ sw     $v0, 0x18($t8)
/* 14FC */ lw     $v1, 0x0($s0)
/* 1500 */ lw     $at, GOT_data($gp)
/* 1504 */ lw     $t6, 0xF4($v1)
/* 1508 */ addiu  $t7, $t6, -0x210
/* 150C */ sh     $t7, %lo(data_1C0)($at)
.L1510:
/* 1510 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 1514 */ lw     $a0, 0xF8($v1)
/* 1518 */ jalr   $t9
/* 151C */ nop
/* 1520 */ lw     $t9, 0x0($s0)
/* 1524 */ lw     $gp, 0x28($sp)
/* 1528 */ sw     $v0, 0x1C($t9)
/* 152C */ lw     $v1, 0x0($s0)
/* 1530 */ lw     $t2, 0xF8($v1)
/* 1534 */ addiu  $t2, $t2, -0x210
/* 1538 */ sll    $t8, $t2, 16
/* 153C */ b      .L17A0
/* 1540 */ sra    $t2, $t8, 16
/* 1544 */ addiu  $at, $zero, 0x3
.L1548:
/* 1548 */ bnel   $v0, $at, .L15C4
/* 154C */ addiu  $at, $zero, 0x4
/* 1550 */ lbu    $t7, 0x114($v1)
/* 1554 */ beq    $a0, $t7, .L158C
/* 1558 */ nop
/* 155C */ lw     $t9, GOT_func_8003CD7C($gp)
/* 1560 */ lw     $a0, 0xF8($v1)
/* 1564 */ jalr   $t9
/* 1568 */ nop
/* 156C */ lw     $t9, 0x0($s0)
/* 1570 */ lw     $gp, 0x28($sp)
/* 1574 */ sw     $v0, 0x18($t9)
/* 1578 */ lw     $v1, 0x0($s0)
/* 157C */ lw     $at, GOT_data($gp)
/* 1580 */ lw     $t8, 0xF8($v1)
/* 1584 */ addiu  $t6, $t8, -0x210
/* 1588 */ sh     $t6, %lo(data_1C0)($at)
.L158C:
/* 158C */ lw     $t9, GOT_func_8003CD7C($gp)
/* 1590 */ lw     $a0, 0xFC($v1)
/* 1594 */ jalr   $t9
/* 1598 */ nop
/* 159C */ lw     $t7, 0x0($s0)
/* 15A0 */ lw     $gp, 0x28($sp)
/* 15A4 */ sw     $v0, 0x1C($t7)
/* 15A8 */ lw     $v1, 0x0($s0)
/* 15AC */ lw     $t2, 0xFC($v1)
/* 15B0 */ addiu  $t2, $t2, -0x210
/* 15B4 */ sll    $t9, $t2, 16
/* 15B8 */ b      .L17A0
/* 15BC */ sra    $t2, $t9, 16
/* 15C0 */ addiu  $at, $zero, 0x4
.L15C4:
/* 15C4 */ bnel   $v0, $at, .L1640
/* 15C8 */ addiu  $at, $zero, 0x5
/* 15CC */ lbu    $t6, 0x114($v1)
/* 15D0 */ beq    $a0, $t6, .L1608
/* 15D4 */ nop
/* 15D8 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 15DC */ lw     $a0, 0xFC($v1)
/* 15E0 */ jalr   $t9
/* 15E4 */ nop
/* 15E8 */ lw     $t7, 0x0($s0)
/* 15EC */ lw     $gp, 0x28($sp)
/* 15F0 */ sw     $v0, 0x18($t7)
/* 15F4 */ lw     $v1, 0x0($s0)
/* 15F8 */ lw     $at, GOT_data($gp)
/* 15FC */ lw     $t9, 0xFC($v1)
/* 1600 */ addiu  $t8, $t9, -0x210
/* 1604 */ sh     $t8, %lo(data_1C0)($at)
.L1608:
/* 1608 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 160C */ lw     $a0, 0x100($v1)
/* 1610 */ jalr   $t9
/* 1614 */ nop
/* 1618 */ lw     $t6, 0x0($s0)
/* 161C */ lw     $gp, 0x28($sp)
/* 1620 */ sw     $v0, 0x1C($t6)
/* 1624 */ lw     $v1, 0x0($s0)
/* 1628 */ lw     $t2, 0x100($v1)
/* 162C */ addiu  $t2, $t2, -0x210
/* 1630 */ sll    $t7, $t2, 16
/* 1634 */ b      .L17A0
/* 1638 */ sra    $t2, $t7, 16
/* 163C */ addiu  $at, $zero, 0x5
.L1640:
/* 1640 */ bnel   $v0, $at, .L16BC
/* 1644 */ addiu  $at, $zero, 0x6
/* 1648 */ lbu    $t8, 0x114($v1)
/* 164C */ beq    $a0, $t8, .L1684
/* 1650 */ nop
/* 1654 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 1658 */ lw     $a0, 0x100($v1)
/* 165C */ jalr   $t9
/* 1660 */ nop
/* 1664 */ lw     $t6, 0x0($s0)
/* 1668 */ lw     $gp, 0x28($sp)
/* 166C */ sw     $v0, 0x18($t6)
/* 1670 */ lw     $v1, 0x0($s0)
/* 1674 */ lw     $at, GOT_data($gp)
/* 1678 */ lw     $t7, 0x100($v1)
/* 167C */ addiu  $t9, $t7, -0x210
/* 1680 */ sh     $t9, %lo(data_1C0)($at)
.L1684:
/* 1684 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 1688 */ lw     $a0, 0x104($v1)
/* 168C */ jalr   $t9
/* 1690 */ nop
/* 1694 */ lw     $t8, 0x0($s0)
/* 1698 */ lw     $gp, 0x28($sp)
/* 169C */ sw     $v0, 0x1C($t8)
/* 16A0 */ lw     $v1, 0x0($s0)
/* 16A4 */ lw     $t2, 0x104($v1)
/* 16A8 */ addiu  $t2, $t2, -0x210
/* 16AC */ sll    $t6, $t2, 16
/* 16B0 */ b      .L17A0
/* 16B4 */ sra    $t2, $t6, 16
/* 16B8 */ addiu  $at, $zero, 0x6
.L16BC:
/* 16BC */ bnel   $v0, $at, .L1738
/* 16C0 */ lbu    $t7, 0x114($v1)
/* 16C4 */ lbu    $t9, 0x114($v1)
/* 16C8 */ beq    $a0, $t9, .L1700
/* 16CC */ nop
/* 16D0 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 16D4 */ lw     $a0, 0x104($v1)
/* 16D8 */ jalr   $t9
/* 16DC */ nop
/* 16E0 */ lw     $t8, 0x0($s0)
/* 16E4 */ lw     $gp, 0x28($sp)
/* 16E8 */ sw     $v0, 0x18($t8)
/* 16EC */ lw     $v1, 0x0($s0)
/* 16F0 */ lw     $at, GOT_data($gp)
/* 16F4 */ lw     $t6, 0x104($v1)
/* 16F8 */ addiu  $t7, $t6, -0x210
/* 16FC */ sh     $t7, %lo(data_1C0)($at)
.L1700:
/* 1700 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 1704 */ lw     $a0, 0x108($v1)
/* 1708 */ jalr   $t9
/* 170C */ nop
/* 1710 */ lw     $t9, 0x0($s0)
/* 1714 */ lw     $gp, 0x28($sp)
/* 1718 */ sw     $v0, 0x1C($t9)
/* 171C */ lw     $v1, 0x0($s0)
/* 1720 */ lw     $t2, 0x108($v1)
/* 1724 */ addiu  $t2, $t2, -0x210
/* 1728 */ sll    $t8, $t2, 16
/* 172C */ b      .L17A0
/* 1730 */ sra    $t2, $t8, 16
/* 1734 */ lbu    $t7, 0x114($v1)
.L1738:
/* 1738 */ beq    $a0, $t7, .L1770
/* 173C */ nop
/* 1740 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 1744 */ lw     $a0, 0x108($v1)
/* 1748 */ jalr   $t9
/* 174C */ nop
/* 1750 */ lw     $t9, 0x0($s0)
/* 1754 */ lw     $gp, 0x28($sp)
/* 1758 */ sw     $v0, 0x18($t9)
/* 175C */ lw     $v1, 0x0($s0)
/* 1760 */ lw     $at, GOT_data($gp)
/* 1764 */ lw     $t8, 0x108($v1)
/* 1768 */ addiu  $t6, $t8, -0x210
/* 176C */ sh     $t6, %lo(data_1C0)($at)
.L1770:
/* 1770 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 1774 */ lw     $a0, 0xEC($v1)
/* 1778 */ jalr   $t9
/* 177C */ nop
/* 1780 */ lw     $t7, 0x0($s0)
/* 1784 */ lw     $gp, 0x28($sp)
/* 1788 */ sw     $v0, 0x1C($t7)
/* 178C */ lw     $v1, 0x0($s0)
/* 1790 */ lw     $t2, 0xEC($v1)
/* 1794 */ addiu  $t2, $t2, -0x210
/* 1798 */ sll    $t9, $t2, 16
/* 179C */ sra    $t2, $t9, 16
.L17A0:
/* 17A0 */ lbu    $v0, 0x114($v1)
/* 17A4 */ beqz   $v0, .L17B4
/* 17A8 */ addiu  $t6, $v0, -0x1
/* 17AC */ sb     $t6, 0x114($v1)
/* 17B0 */ lw     $v1, 0x0($s0)
.L17B4:
/* 17B4 */ lw     $at, GOT_data($gp)
/* 17B8 */ b      .L18FC
/* 17BC */ sh     $t2, %lo(data_1C4)($at)
.L17C0:
/* 17C0 */ lw     $t7, GOT_data($gp)
/* 17C4 */ lbu    $t7, %lo(data_C8)($t7)
/* 17C8 */ beql   $t7, $zero, .L1900
/* 17CC */ lw     $t9, 0x44($sp)
/* 17D0 */ lw     $a0, 0x1C($v1)
/* 17D4 */ beql   $a0, $zero, .L17F4
/* 17D8 */ lw     $a0, 0x18($v1)
/* 17DC */ lw     $t9, GOT_texFree($gp)
/* 17E0 */ jalr   $t9
/* 17E4 */ nop
/* 17E8 */ lw     $gp, 0x28($sp)
/* 17EC */ lw     $v1, 0x0($s0)
/* 17F0 */ lw     $a0, 0x18($v1)
.L17F4:
/* 17F4 */ beql   $a0, $zero, .L1814
/* 17F8 */ lw     $v0, 0x10C($v1)
/* 17FC */ lw     $t9, GOT_texFree($gp)
/* 1800 */ jalr   $t9
/* 1804 */ nop
/* 1808 */ lw     $gp, 0x28($sp)
/* 180C */ lw     $v1, 0x0($s0)
/* 1810 */ lw     $v0, 0x10C($v1)
.L1814:
/* 1814 */ slti   $at, $v0, 0x7
/* 1818 */ beqz   $at, .L18A0
/* 181C */ sll    $t9, $v0, 2
/* 1820 */ addu   $t8, $v1, $t9
/* 1824 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 1828 */ lw     $a0, 0xE8($t8)
/* 182C */ jalr   $t9
/* 1830 */ nop
/* 1834 */ lw     $t6, 0x0($s0)
/* 1838 */ lw     $gp, 0x28($sp)
/* 183C */ sw     $v0, 0x18($t6)
/* 1840 */ lw     $v1, 0x0($s0)
/* 1844 */ lw     $t7, 0x10C($v1)
/* 1848 */ sll    $t9, $t7, 2
/* 184C */ addu   $t8, $v1, $t9
/* 1850 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 1854 */ lw     $a0, 0xEC($t8)
/* 1858 */ jalr   $t9
/* 185C */ nop
/* 1860 */ lw     $t6, 0x0($s0)
/* 1864 */ lw     $gp, 0x28($sp)
/* 1868 */ sw     $v0, 0x1C($t6)
/* 186C */ lw     $v1, 0x0($s0)
/* 1870 */ lw     $at, GOT_data($gp)
/* 1874 */ lw     $t7, 0x10C($v1)
/* 1878 */ sll    $t9, $t7, 2
/* 187C */ addu   $a0, $v1, $t9
/* 1880 */ lw     $t8, 0xE8($a0)
/* 1884 */ addiu  $t6, $t8, -0x210
/* 1888 */ sh     $t6, %lo(data_1C0)($at)
/* 188C */ lw     $t2, 0xEC($a0)
/* 1890 */ lw     $at, GOT_data($gp)
/* 1894 */ addiu  $t9, $t2, -0x210
/* 1898 */ b      .L18FC
/* 189C */ sh     $t9, %lo(data_1C4)($at)
.L18A0:
/* 18A0 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 18A4 */ lw     $a0, 0xEC($v1)
/* 18A8 */ jalr   $t9
/* 18AC */ nop
/* 18B0 */ lw     $t8, 0x0($s0)
/* 18B4 */ lw     $gp, 0x28($sp)
/* 18B8 */ sw     $v0, 0x18($t8)
/* 18BC */ lw     $t9, GOT_func_8003CD7C($gp)
/* 18C0 */ lw     $t6, 0x0($s0)
/* 18C4 */ jalr   $t9
/* 18C8 */ lw     $a0, 0x108($t6)
/* 18CC */ lw     $t7, 0x0($s0)
/* 18D0 */ lw     $gp, 0x28($sp)
/* 18D4 */ sw     $v0, 0x1C($t7)
/* 18D8 */ lw     $v1, 0x0($s0)
/* 18DC */ lw     $at, GOT_data($gp)
/* 18E0 */ lw     $t9, 0x108($v1)
/* 18E4 */ addiu  $t8, $t9, -0x210
/* 18E8 */ sh     $t8, %lo(data_1C0)($at)
/* 18EC */ lw     $t2, 0xEC($v1)
/* 18F0 */ lw     $at, GOT_data($gp)
/* 18F4 */ addiu  $t7, $t2, -0x210
/* 18F8 */ sh     $t7, %lo(data_1C4)($at)
.L18FC:
/* 18FC */ lw     $t9, 0x44($sp)
.L1900:
/* 1900 */ lw     $at, GOT_data($gp)
/* 1904 */ lwc1   $f18, 0x30($sp)
/* 1908 */ lw     $t2, GOT_data($gp)
/* 190C */ sw     $t9, %lo(data_30)($at)
/* 1910 */ lui    $at, 0x3F80
/* 1914 */ mtc1   $at, $f16
/* 1918 */ lh     $t2, %lo(data_1C4)($t2)
/* 191C */ mtc1   $zero, $f8
/* 1920 */ c.lt.s $f16, $f18
/* 1924 */ sll    $t8, $t2, 2
/* 1928 */ bc1f   .L193C
/* 192C */ lui    $at, 0x3F80
/* 1930 */ mtc1   $at, $f4
/* 1934 */ nop
/* 1938 */ swc1   $f4, 0x30($sp)
.L193C:
/* 193C */ lwc1   $f6, 0x30($sp)
/* 1940 */ c.lt.s $f6, $f8
/* 1944 */ nop
/* 1948 */ bc1f   .L195C
/* 194C */ nop
/* 1950 */ mtc1   $zero, $f10
/* 1954 */ nop
/* 1958 */ swc1   $f10, 0x30($sp)
.L195C:
/* 195C */ lw     $t6, GOT_data($gp)
/* 1960 */ lw     $t3, GOT_data($gp)
/* 1964 */ subu   $t8, $t8, $t2
/* 1968 */ lh     $t6, %lo(data_1C0)($t6)
/* 196C */ addiu  $t3, $t3, %lo(data_CC)
/* 1970 */ sll    $t8, $t8, 1
/* 1974 */ sll    $t7, $t6, 2
/* 1978 */ subu   $t7, $t7, $t6
/* 197C */ sll    $t7, $t7, 1
/* 1980 */ addu   $a0, $t3, $t7
/* 1984 */ addu   $v0, $t3, $t8
/* 1988 */ lbu    $t9, 0x0($v0)
/* 198C */ lbu    $a1, 0x0($a0)
/* 1990 */ lwc1   $f4, 0x30($sp)
/* 1994 */ subu   $t8, $t9, $a1
/* 1998 */ mtc1   $t8, $f16
/* 199C */ mtc1   $a1, $f8
/* 19A0 */ cvt.s.w $f18, $f16
/* 19A4 */ cvt.s.w $f10, $f8
/* 19A8 */ mul.s  $f6, $f18, $f4
/* 19AC */ bgez   $a1, .L19C0
/* 19B0 */ lui    $at, 0x4F80
/* 19B4 */ mtc1   $at, $f16
/* 19B8 */ nop
/* 19BC */ add.s  $f10, $f10, $f16
.L19C0:
/* 19C0 */ add.s  $f18, $f6, $f10
/* 19C4 */ lw     $at, GOT_data($gp)
/* 19C8 */ trunc.w.s $f8, $f18
/* 19CC */ mfc1   $t7, $f8
/* 19D0 */ nop
/* 19D4 */ sw     $t7, %lo(data_4C)($at)
/* 19D8 */ lbu    $t9, 0x1($v0)
/* 19DC */ lbu    $a2, 0x1($a0)
/* 19E0 */ subu   $t8, $t9, $a2
/* 19E4 */ mtc1   $t8, $f16
/* 19E8 */ mtc1   $a2, $f18
/* 19EC */ cvt.s.w $f6, $f16
/* 19F0 */ cvt.s.w $f8, $f18
/* 19F4 */ mul.s  $f10, $f6, $f4
/* 19F8 */ bgez   $a2, .L1A0C
/* 19FC */ lui    $at, 0x4F80
/* 1A00 */ mtc1   $at, $f16
/* 1A04 */ nop
/* 1A08 */ add.s  $f8, $f8, $f16
.L1A0C:
/* 1A0C */ add.s  $f6, $f10, $f8
/* 1A10 */ lw     $at, GOT_data($gp)
/* 1A14 */ trunc.w.s $f18, $f6
/* 1A18 */ mfc1   $t7, $f18
/* 1A1C */ nop
/* 1A20 */ sw     $t7, %lo(data_50)($at)
/* 1A24 */ lbu    $t9, 0x2($v0)
/* 1A28 */ lbu    $a3, 0x2($a0)
/* 1A2C */ subu   $t8, $t9, $a3
/* 1A30 */ mtc1   $t8, $f16
/* 1A34 */ mtc1   $a3, $f6
/* 1A38 */ cvt.s.w $f10, $f16
/* 1A3C */ cvt.s.w $f18, $f6
/* 1A40 */ mul.s  $f8, $f10, $f4
/* 1A44 */ bgez   $a3, .L1A58
/* 1A48 */ lui    $at, 0x4F80
/* 1A4C */ mtc1   $at, $f16
/* 1A50 */ nop
/* 1A54 */ add.s  $f18, $f18, $f16
.L1A58:
/* 1A58 */ add.s  $f10, $f8, $f18
/* 1A5C */ lw     $at, GOT_data($gp)
/* 1A60 */ trunc.w.s $f6, $f10
/* 1A64 */ mfc1   $t7, $f6
/* 1A68 */ nop
/* 1A6C */ sw     $t7, %lo(data_54)($at)
/* 1A70 */ lbu    $t9, 0x3($v0)
/* 1A74 */ lbu    $t0, 0x3($a0)
/* 1A78 */ subu   $t8, $t9, $t0
/* 1A7C */ mtc1   $t8, $f16
/* 1A80 */ mtc1   $t0, $f10
/* 1A84 */ cvt.s.w $f8, $f16
/* 1A88 */ cvt.s.w $f6, $f10
/* 1A8C */ mul.s  $f18, $f8, $f4
/* 1A90 */ bgez   $t0, .L1AA4
/* 1A94 */ lui    $at, 0x4F80
/* 1A98 */ mtc1   $at, $f16
/* 1A9C */ nop
/* 1AA0 */ add.s  $f6, $f6, $f16
.L1AA4:
/* 1AA4 */ add.s  $f8, $f18, $f6
/* 1AA8 */ lw     $at, GOT_data($gp)
/* 1AAC */ trunc.w.s $f10, $f8
/* 1AB0 */ mfc1   $t7, $f10
/* 1AB4 */ nop
/* 1AB8 */ sw     $t7, %lo(data_40)($at)
/* 1ABC */ lbu    $t9, 0x4($v0)
/* 1AC0 */ lbu    $t1, 0x4($a0)
/* 1AC4 */ subu   $t8, $t9, $t1
/* 1AC8 */ mtc1   $t8, $f16
/* 1ACC */ mtc1   $t1, $f8
/* 1AD0 */ cvt.s.w $f18, $f16
/* 1AD4 */ cvt.s.w $f10, $f8
/* 1AD8 */ mul.s  $f6, $f18, $f4
/* 1ADC */ bgez   $t1, .L1AF0
/* 1AE0 */ lui    $at, 0x4F80
/* 1AE4 */ mtc1   $at, $f16
/* 1AE8 */ nop
/* 1AEC */ add.s  $f10, $f10, $f16
.L1AF0:
/* 1AF0 */ add.s  $f18, $f6, $f10
/* 1AF4 */ lw     $at, GOT_data($gp)
/* 1AF8 */ trunc.w.s $f8, $f18
/* 1AFC */ mfc1   $t7, $f8
/* 1B00 */ nop
/* 1B04 */ sw     $t7, %lo(data_44)($at)
/* 1B08 */ lw     $at, GOT_data($gp)
/* 1B0C */ sh     $t2, %lo(data_1C4)($at)
/* 1B10 */ lbu    $t9, 0x5($v0)
/* 1B14 */ lbu    $a1, 0x5($a0)
/* 1B18 */ subu   $t8, $t9, $a1
/* 1B1C */ mtc1   $t8, $f16
/* 1B20 */ mtc1   $a1, $f18
/* 1B24 */ cvt.s.w $f6, $f16
/* 1B28 */ cvt.s.w $f8, $f18
/* 1B2C */ mul.s  $f10, $f6, $f4
/* 1B30 */ bgez   $a1, .L1B44
/* 1B34 */ lui    $at, 0x4F80
/* 1B38 */ mtc1   $at, $f16
/* 1B3C */ nop
/* 1B40 */ add.s  $f8, $f8, $f16
.L1B44:
/* 1B44 */ add.s  $f6, $f10, $f8
/* 1B48 */ lw     $at, GOT_data($gp)
/* 1B4C */ trunc.w.s $f4, $f6
/* 1B50 */ mfc1   $t7, $f4
/* 1B54 */ bnez   $v1, .L1B90
/* 1B58 */ sw     $t7, %lo(data_48)($at)
/* 1B5C */ lw     $t9, GOT_func_8003CD7C($gp)
/* 1B60 */ addiu  $a0, $zero, 0x210
/* 1B64 */ jalr   $t9
/* 1B68 */ nop
/* 1B6C */ lw     $gp, 0x28($sp)
/* 1B70 */ sw     $v0, 0x3C($sp)
/* 1B74 */ addiu  $a0, $zero, 0x210
/* 1B78 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 1B7C */ jalr   $t9
/* 1B80 */ nop
/* 1B84 */ lw     $gp, 0x28($sp)
/* 1B88 */ b      .L1BA0
/* 1B8C */ sw     $v0, 0x38($sp)
.L1B90:
/* 1B90 */ lw     $t9, 0x18($v1)
/* 1B94 */ sw     $t9, 0x3C($sp)
/* 1B98 */ lw     $t8, 0x1C($v1)
/* 1B9C */ sw     $t8, 0x38($sp)
.L1BA0:
/* 1BA0 */ lw     $t9, GOT_camGetView($gp)
/* 1BA4 */ jalr   $t9
/* 1BA8 */ nop
/* 1BAC */ lw     $gp, 0x28($sp)
/* 1BB0 */ sw     $v0, 0x40($sp)
/* 1BB4 */ lw     $t9, GOT_func_800013F0($gp)
/* 1BB8 */ jalr   $t9
/* 1BBC */ nop
/* 1BC0 */ lw     $v0, 0x3C($sp)
/* 1BC4 */ lui    $at, 0x3F00
/* 1BC8 */ mtc1   $at, $f16
/* 1BCC */ lbu    $t7, 0x1B($v0)
/* 1BD0 */ lbu    $t6, 0x1($v0)
/* 1BD4 */ mul.s  $f10, $f0, $f16
/* 1BD8 */ andi   $t9, $t7, 0xF
/* 1BDC */ sll    $t8, $t9, 8
/* 1BE0 */ or     $t7, $t6, $t8
/* 1BE4 */ mtc1   $t7, $f18
/* 1BE8 */ lui    $at, 0x4334
/* 1BEC */ mtc1   $at, $f6
/* 1BF0 */ cvt.s.w $f12, $f18
/* 1BF4 */ lui    $at, 0x4040
/* 1BF8 */ mtc1   $at, $f18
/* 1BFC */ lw     $t9, 0x40($sp)
/* 1C00 */ lw     $gp, 0x28($sp)
/* 1C04 */ mul.s  $f8, $f12, $f10
/* 1C08 */ div.s  $f4, $f8, $f6
/* 1C0C */ mul.s  $f16, $f4, $f18
/* 1C10 */ swc1   $f16, 0x5C($sp)
/* 1C14 */ lh     $a0, 0x54($t9)
/* 1C18 */ lw     $t9, GOT_sinCosF_B($gp)
/* 1C1C */ swc1   $f12, 0x50($sp)
/* 1C20 */ negu   $a0, $a0
/* 1C24 */ sll    $t6, $a0, 16
/* 1C28 */ jalr   $t9
/* 1C2C */ sra    $a0, $t6, 16
/* 1C30 */ lwc1   $f10, 0x5C($sp)
/* 1C34 */ lw     $t7, 0x40($sp)
/* 1C38 */ lui    $at, 0x3F00
/* 1C3C */ mul.s  $f2, $f0, $f10
/* 1C40 */ lwc1   $f12, 0x50($sp)
/* 1C44 */ mtc1   $at, $f8
/* 1C48 */ lui    $at, 0x40C0
/* 1C4C */ mtc1   $at, $f4
/* 1C50 */ mul.s  $f6, $f12, $f8
/* 1C54 */ lui    $at, 0x4040
/* 1C58 */ swc1   $f2, 0x58($sp)
/* 1C5C */ lh     $t9, 0x52($t7)
/* 1C60 */ mtc1   $at, $f16
/* 1C64 */ lui    $at, 0x4700
/* 1C68 */ mtc1   $t9, $f10
/* 1C6C */ sub.s  $f18, $f6, $f4
/* 1C70 */ lw     $gp, 0x28($sp)
/* 1C74 */ cvt.s.w $f8, $f10
/* 1C78 */ mtc1   $at, $f10
/* 1C7C */ lui    $at, 0x4200
/* 1C80 */ mul.s  $f6, $f12, $f8
/* 1C84 */ nop
/* 1C88 */ mul.s  $f4, $f16, $f6
/* 1C8C */ mtc1   $at, $f6
/* 1C90 */ div.s  $f8, $f4, $f10
/* 1C94 */ sub.s  $f14, $f18, $f8
/* 1C98 */ add.s  $f16, $f14, $f2
/* 1C9C */ mul.s  $f4, $f16, $f6
/* 1CA0 */ swc1   $f4, 0x64($sp)
/* 1CA4 */ lw     $v0, 0x0($s1)
/* 1CA8 */ lui    $t6, 0xD900
/* 1CAC */ sw     $t6, 0x0($v0)
/* 1CB0 */ sw     $zero, 0x4($v0)
/* 1CB4 */ lw     $t9, GOT_dlSetGeometryMode($gp)
/* 1CB8 */ or     $a0, $s1, $zero
/* 1CBC */ jalr   $t9
/* 1CC0 */ nop
/* 1CC4 */ lui    $t2, 0x708
/* 1CC8 */ ori    $t2, $t2, 0x200
/* 1CCC */ lw     $gp, 0x28($sp)
/* 1CD0 */ lui    $t0, 0xFD10
/* 1CD4 */ lui    $t1, 0xF510
/* 1CD8 */ lui    $t3, 0xE600
/* 1CDC */ lui    $t4, 0xF300
/* 1CE0 */ lw     $v1, 0x0($s1)
/* 1CE4 */ lui    $t5, 0x73F
/* 1CE8 */ addiu  $t8, $v1, 0x8
/* 1CEC */ sw     $t8, 0x0($s1)
/* 1CF0 */ sw     $t0, 0x0($v1)
/* 1CF4 */ lw     $t7, 0x3C($sp)
/* 1CF8 */ addiu  $t9, $t7, 0x20
/* 1CFC */ sw     $t9, 0x4($v1)
/* 1D00 */ lw     $v1, 0x0($s1)
/* 1D04 */ addiu  $t6, $v1, 0x8
/* 1D08 */ sw     $t6, 0x0($s1)
/* 1D0C */ sw     $t2, 0x4($v1)
/* 1D10 */ sw     $t1, 0x0($v1)
/* 1D14 */ lw     $v1, 0x0($s1)
/* 1D18 */ addiu  $t8, $v1, 0x8
/* 1D1C */ sw     $t8, 0x0($s1)
/* 1D20 */ sw     $zero, 0x4($v1)
/* 1D24 */ sw     $t3, 0x0($v1)
/* 1D28 */ lw     $v1, 0x0($s1)
/* 1D2C */ ori    $t5, $t5, 0xF000
/* 1D30 */ lui    $ra, 0xE700
/* 1D34 */ addiu  $t7, $v1, 0x8
/* 1D38 */ sw     $t7, 0x0($s1)
/* 1D3C */ sw     $t5, 0x4($v1)
/* 1D40 */ sw     $t4, 0x0($v1)
/* 1D44 */ lw     $v1, 0x0($s1)
/* 1D48 */ lui    $t8, 0xF510
/* 1D4C */ ori    $t8, $t8, 0x200
/* 1D50 */ addiu  $t9, $v1, 0x8
/* 1D54 */ sw     $t9, 0x0($s1)
/* 1D58 */ sw     $zero, 0x4($v1)
/* 1D5C */ sw     $ra, 0x0($v1)
/* 1D60 */ lw     $v1, 0x0($s1)
/* 1D64 */ lui    $t7, 0x8
/* 1D68 */ ori    $t7, $t7, 0x200
/* 1D6C */ addiu  $t6, $v1, 0x8
/* 1D70 */ sw     $t6, 0x0($s1)
/* 1D74 */ sw     $t7, 0x4($v1)
/* 1D78 */ sw     $t8, 0x0($v1)
/* 1D7C */ lw     $v1, 0x0($s1)
/* 1D80 */ lui    $t6, 0xF200
/* 1D84 */ ori    $t8, $zero, 0xC3FC
/* 1D88 */ addiu  $t9, $v1, 0x8
/* 1D8C */ sw     $t9, 0x0($s1)
/* 1D90 */ sw     $t8, 0x4($v1)
/* 1D94 */ sw     $t6, 0x0($v1)
/* 1D98 */ lw     $v1, 0x0($s1)
/* 1D9C */ addiu  $t7, $v1, 0x8
/* 1DA0 */ sw     $t7, 0x0($s1)
/* 1DA4 */ sw     $t0, 0x0($v1)
/* 1DA8 */ lw     $t0, 0x38($sp)
/* 1DAC */ addiu  $t9, $t0, 0x20
/* 1DB0 */ sw     $t9, 0x4($v1)
/* 1DB4 */ lw     $v1, 0x0($s1)
/* 1DB8 */ addiu  $t6, $v1, 0x8
/* 1DBC */ sw     $t6, 0x0($s1)
/* 1DC0 */ lh     $t8, 0x18($t0)
/* 1DC4 */ sw     $t2, 0x4($v1)
/* 1DC8 */ sra    $t7, $t8, 3
/* 1DCC */ andi   $t9, $t7, 0x1FF
/* 1DD0 */ or     $t6, $t9, $t1
/* 1DD4 */ sw     $t6, 0x0($v1)
/* 1DD8 */ lw     $v1, 0x0($s1)
/* 1DDC */ addiu  $t8, $v1, 0x8
/* 1DE0 */ sw     $t8, 0x0($s1)
/* 1DE4 */ sw     $zero, 0x4($v1)
/* 1DE8 */ sw     $t3, 0x0($v1)
/* 1DEC */ lw     $v1, 0x0($s1)
/* 1DF0 */ addiu  $t7, $v1, 0x8
/* 1DF4 */ sw     $t7, 0x0($s1)
/* 1DF8 */ sw     $t5, 0x4($v1)
/* 1DFC */ sw     $t4, 0x0($v1)
/* 1E00 */ lw     $v1, 0x0($s1)
/* 1E04 */ addiu  $t9, $v1, 0x8
/* 1E08 */ sw     $t9, 0x0($s1)
/* 1E0C */ sw     $zero, 0x4($v1)
/* 1E10 */ sw     $ra, 0x0($v1)
/* 1E14 */ lw     $v1, 0x0($s1)
/* 1E18 */ lui    $at, 0xF510
/* 1E1C */ ori    $at, $at, 0x200
/* 1E20 */ addiu  $t6, $v1, 0x8
/* 1E24 */ sw     $t6, 0x0($s1)
/* 1E28 */ lw     $t8, 0x38($sp)
/* 1E2C */ lh     $t7, 0x18($t8)
/* 1E30 */ sra    $t9, $t7, 3
/* 1E34 */ andi   $t6, $t9, 0x1FF
/* 1E38 */ lui    $t7, 0x108
/* 1E3C */ ori    $t7, $t7, 0x200
/* 1E40 */ or     $t8, $t6, $at
/* 1E44 */ sw     $t8, 0x0($v1)
/* 1E48 */ sw     $t7, 0x4($v1)
/* 1E4C */ lw     $v1, 0x0($s1)
/* 1E50 */ lui    $t8, 0x100
/* 1E54 */ ori    $t8, $t8, 0xC3FC
/* 1E58 */ addiu  $t9, $v1, 0x8
/* 1E5C */ sw     $t9, 0x0($s1)
/* 1E60 */ lui    $t6, 0xF200
/* 1E64 */ sw     $t6, 0x0($v1)
/* 1E68 */ sw     $t8, 0x4($v1)
/* 1E6C */ lw     $t7, GOT_data($gp)
/* 1E70 */ lw     $t7, %lo(data_C0)($t7)
/* 1E74 */ beqz   $t7, .L1EBC
/* 1E78 */ nop
/* 1E7C */ lw     $t9, GOT_text($gp)
/* 1E80 */ or     $a0, $s1, $zero
/* 1E84 */ addiu  $t9, $t9, %lo(newdaySetGlareFog)
/* 1E88 */ jalr   $t9
/* 1E8C */ nop
/* 1E90 */ bnez   $v0, .L1EDC
/* 1E94 */ lw     $gp, 0x28($sp)
/* 1E98 */ lw     $t9, GOT_gDLL_newfog($gp)
/* 1E9C */ or     $a0, $s1, $zero
/* 1EA0 */ lw     $t9, 0x0($t9)
/* 1EA4 */ lw     $t6, 0x0($t9)
/* 1EA8 */ lw     $t9, 0x18($t6)  # gDLL_newfog[5]
/* 1EAC */ jalr   $t9
/* 1EB0 */ nop
/* 1EB4 */ b      .L1EDC
/* 1EB8 */ lw     $gp, 0x28($sp)
.L1EBC:
/* 1EBC */ lw     $t8, GOT_gDLL_newfog($gp)
/* 1EC0 */ or     $a0, $s1, $zero
/* 1EC4 */ lw     $t8, 0x0($t8)
/* 1EC8 */ lw     $t7, 0x0($t8)
/* 1ECC */ lw     $t9, 0x18($t7)  # gDLL_newfog[5]
/* 1ED0 */ jalr   $t9
/* 1ED4 */ nop
/* 1ED8 */ lw     $gp, 0x28($sp)
.L1EDC:
/* 1EDC */ lui    $at, 0x437F
/* 1EE0 */ mtc1   $at, $f10
/* 1EE4 */ lwc1   $f18, 0x30($sp)
/* 1EE8 */ or     $a0, $s1, $zero
/* 1EEC */ addiu  $a1, $zero, 0xFF
/* 1EF0 */ mul.s  $f8, $f10, $f18
/* 1EF4 */ addiu  $a2, $zero, 0xFF
/* 1EF8 */ addiu  $a3, $zero, 0xFF
/* 1EFC */ trunc.w.s $f16, $f8
/* 1F00 */ mfc1   $t8, $f16
/* 1F04 */ nop
/* 1F08 */ sll    $t7, $t8, 16
/* 1F0C */ sra    $t9, $t7, 16
/* 1F10 */ sw     $t9, 0x10($sp)
/* 1F14 */ lw     $t9, GOT_dlSetEnvColour($gp)
/* 1F18 */ jalr   $t9
/* 1F1C */ nop
/* 1F20 */ lw     $gp, 0x28($sp)
/* 1F24 */ lw     $v0, 0x0($s1)
/* 1F28 */ lui    $t6, 0xFC26
/* 1F2C */ lui    $t8, 0x100C
/* 1F30 */ ori    $t8, $t8, 0x923F
/* 1F34 */ ori    $t6, $t6, 0x2A6A
/* 1F38 */ sw     $t6, 0x0($v0)
/* 1F3C */ sw     $t8, 0x4($v0)
/* 1F40 */ lw     $t9, GOT_dlSetCombine($gp)
/* 1F44 */ or     $a0, $s1, $zero
/* 1F48 */ jalr   $t9
/* 1F4C */ nop
/* 1F50 */ lw     $gp, 0x28($sp)
/* 1F54 */ lw     $v0, 0x0($s1)
/* 1F58 */ lui    $t7, 0xEF10
/* 1F5C */ lui    $t9, 0xF0A
/* 1F60 */ ori    $t9, $t9, 0x4000
/* 1F64 */ ori    $t7, $t7, 0x2C00
/* 1F68 */ sw     $t7, 0x0($v0)
/* 1F6C */ sw     $t9, 0x4($v0)
/* 1F70 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 1F74 */ or     $a0, $s1, $zero
/* 1F78 */ jalr   $t9
/* 1F7C */ nop
/* 1F80 */ lw     $gp, 0x28($sp)
/* 1F84 */ lw     $t9, GOT_viGetSize($gp)
/* 1F88 */ jalr   $t9
/* 1F8C */ nop
/* 1F90 */ sra    $a0, $v0, 16
/* 1F94 */ andi   $t6, $a0, 0xFFFF
/* 1F98 */ sra    $t8, $t6, 1
/* 1F9C */ mtc1   $t8, $f6
/* 1FA0 */ lwc1   $f0, 0x58($sp)
/* 1FA4 */ lui    $at, 0x4480
/* 1FA8 */ cvt.s.w $f4, $f6
/* 1FAC */ mtc1   $at, $f10
/* 1FB0 */ or     $a0, $t6, $zero
/* 1FB4 */ sll    $t6, $v0, 2
/* 1FB8 */ lw     $gp, 0x28($sp)
/* 1FBC */ andi   $t8, $t6, 0xFFF
/* 1FC0 */ div.s  $f0, $f0, $f4
/* 1FC4 */ mul.s  $f0, $f0, $f10
/* 1FC8 */ nop
/* 1FCC */ lw     $v1, 0x0($s1)
/* 1FD0 */ lui    $at, 0xE400
/* 1FD4 */ sll    $t6, $a0, 2
/* 1FD8 */ addiu  $t7, $v1, 0x8
/* 1FDC */ sw     $t7, 0x0($s1)
/* 1FE0 */ sll    $t7, $t8, 12
/* 1FE4 */ or     $t9, $t7, $at
/* 1FE8 */ andi   $t8, $t6, 0xFFF
/* 1FEC */ or     $t7, $t9, $t8
/* 1FF0 */ sw     $t7, 0x0($v1)
/* 1FF4 */ sw     $zero, 0x4($v1)
/* 1FF8 */ lw     $v1, 0x0($s1)
/* 1FFC */ lui    $t9, 0xE100
/* 2000 */ trunc.w.s $f16, $f0
/* 2004 */ addiu  $t6, $v1, 0x8
/* 2008 */ sw     $t6, 0x0($s1)
/* 200C */ sw     $t9, 0x0($v1)
/* 2010 */ lwc1   $f18, 0x64($sp)
/* 2014 */ lui    $at, 0x400
/* 2018 */ trunc.w.s $f8, $f18
/* 201C */ mfc1   $t7, $f8
/* 2020 */ nop
/* 2024 */ andi   $t6, $t7, 0xFFFF
/* 2028 */ sw     $t6, 0x4($v1)
/* 202C */ lw     $v1, 0x0($s1)
/* 2030 */ mfc1   $t6, $f16
/* 2034 */ lui    $t8, 0xF100
/* 2038 */ addiu  $t9, $v1, 0x8
/* 203C */ sw     $t9, 0x0($s1)
/* 2040 */ sw     $t8, 0x0($v1)
/* 2044 */ negu   $t9, $t6
/* 2048 */ andi   $t8, $t9, 0xFFFF
/* 204C */ or     $t7, $t8, $at
/* 2050 */ sw     $t7, 0x4($v1)
/* 2054 */ lw     $t9, GOT_D_80092A90($gp)
/* 2058 */ addiu  $t6, $zero, 0x1
/* 205C */ lw     $t9, 0x0($t9)
/* 2060 */ sb     $t6, 0x28($t9)
/* 2064 */ lw     $t8, 0x0($s0)
/* 2068 */ lw     $t7, 0x3C($sp)
/* 206C */ bnez   $t8, .L20B0
/* 2070 */ nop
/* 2074 */ beql   $t7, $zero, .L2094
/* 2078 */ lw     $t6, 0x38($sp)
/* 207C */ lw     $t9, GOT_texFree($gp)
/* 2080 */ or     $a0, $t7, $zero
/* 2084 */ jalr   $t9
/* 2088 */ nop
/* 208C */ lw     $gp, 0x28($sp)
/* 2090 */ lw     $t6, 0x38($sp)
.L2094:
/* 2094 */ beqz   $t6, .L20B0
/* 2098 */ nop
/* 209C */ lw     $t9, GOT_texFree($gp)
/* 20A0 */ or     $a0, $t6, $zero
/* 20A4 */ jalr   $t9
/* 20A8 */ nop
/* 20AC */ lw     $gp, 0x28($sp)
.L20B0:
/* 20B0 */ lw     $t9, GOT_func_8003DB5C($gp)
/* 20B4 */ jalr   $t9
/* 20B8 */ nop
/* 20BC */ lw     $gp, 0x28($sp)
/* 20C0 */ lw     $ra, 0x2C($sp)
/* 20C4 */ lw     $s0, 0x20($sp)
/* 20C8 */ lw     $s1, 0x24($sp)
/* 20CC */ jr     $ra
/* 20D0 */ addiu  $sp, $sp, 0x68

# One colour of the current sky, or white.
# export 14
glabel newdayGetSkyColour
/* 20D4 */ lui    $gp, 0x0
/* 20D8 */ ori    $gp, $gp, 0x0
/* 20DC */ nop
/* 20E0 */ lw     $t6, GOT_bss($gp)
/* 20E4 */ addiu  $v0, $zero, 0xFF
/* 20E8 */ lw     $t6, %lo(bss_30)($t6)
/* 20EC */ beql   $t6, $zero, .L2120
/* 20F0 */ sb     $v0, 0x0($a0)
/* 20F4 */ lw     $t7, GOT_data($gp)
/* 20F8 */ lw     $t8, GOT_data($gp)
/* 20FC */ lw     $t9, GOT_data($gp)
/* 2100 */ lw     $t7, %lo(data_34)($t7)
/* 2104 */ sb     $t7, 0x0($a0)
/* 2108 */ lw     $t8, %lo(data_38)($t8)
/* 210C */ sb     $t8, 0x0($a1)
/* 2110 */ lw     $t9, %lo(data_3C)($t9)
/* 2114 */ jr     $ra
/* 2118 */ sb     $t9, 0x0($a2)
/* 211C */ sb     $v0, 0x0($a0)
.L2120:
/* 2120 */ sb     $v0, 0x0($a1)
/* 2124 */ sb     $v0, 0x0($a2)
/* 2128 */ jr     $ra
/* 212C */ nop

# Two colours of the current sky, or white.
# export 15
glabel newdayGetSkyColours
/* 2130 */ lui    $gp, 0x0
/* 2134 */ ori    $gp, $gp, 0x0
/* 2138 */ nop
/* 213C */ lw     $t6, GOT_bss($gp)
/* 2140 */ addiu  $v0, $zero, 0xFF
/* 2144 */ lw     $t6, %lo(bss_30)($t6)
/* 2148 */ beql   $t6, $zero, .L21A8
/* 214C */ sb     $v0, 0x0($a0)
/* 2150 */ lw     $t7, GOT_data($gp)
/* 2154 */ lw     $t8, GOT_data($gp)
/* 2158 */ lw     $t9, GOT_data($gp)
/* 215C */ lw     $t7, %lo(data_40)($t7)
/* 2160 */ lw     $t0, GOT_data($gp)
/* 2164 */ lw     $t1, GOT_data($gp)
/* 2168 */ sb     $t7, 0x0($a0)
/* 216C */ lw     $t8, %lo(data_44)($t8)
/* 2170 */ lw     $t3, GOT_data($gp)
/* 2174 */ sb     $t8, 0x0($a1)
/* 2178 */ lw     $t9, %lo(data_48)($t9)
/* 217C */ sb     $t9, 0x0($a2)
/* 2180 */ lw     $t0, %lo(data_4C)($t0)
/* 2184 */ sb     $t0, 0x0($a3)
/* 2188 */ lw     $t2, 0x10($sp)
/* 218C */ lw     $t1, %lo(data_50)($t1)
/* 2190 */ sb     $t1, 0x0($t2)
/* 2194 */ lw     $t4, 0x14($sp)
/* 2198 */ lw     $t3, %lo(data_54)($t3)
/* 219C */ jr     $ra
/* 21A0 */ sb     $t3, 0x0($t4)
/* 21A4 */ sb     $v0, 0x0($a0)
.L21A8:
/* 21A8 */ sb     $v0, 0x0($a1)
/* 21AC */ sb     $v0, 0x0($a2)
/* 21B0 */ sb     $v0, 0x0($a3)
/* 21B4 */ lw     $t5, 0x10($sp)
/* 21B8 */ sb     $v0, 0x0($t5)
/* 21BC */ lw     $t6, 0x14($sp)
/* 21C0 */ sb     $v0, 0x0($t6)
/* 21C4 */ jr     $ra
/* 21C8 */ nop

# Blends the time and the colours after a new sky record was started.
glabel newdayUpdateFade
/* 21CC */ lui    $gp, 0x0
/* 21D0 */ ori    $gp, $gp, 0x0
/* 21D4 */ nop
/* 21D8 */ lw     $a3, GOT_data($gp)
/* 21DC */ addiu  $sp, $sp, -0x20
/* 21E0 */ sw     $ra, 0x1C($sp)
/* 21E4 */ sw     $gp, 0x18($sp)
/* 21E8 */ addiu  $a3, $a3, %lo(data_4)
/* 21EC */ lw     $t6, 0x0($a3)
/* 21F0 */ beqz   $t6, .L2324
/* 21F4 */ nop
/* 21F8 */ lw     $a2, GOT_bss($gp)
/* 21FC */ lui    $at, 0x4120
/* 2200 */ mtc1   $at, $f8
/* 2204 */ addiu  $a2, $a2, %lo(bss_30)
/* 2208 */ lw     $a1, 0x0($a2)
/* 220C */ lui    $at, 0x42C8
/* 2210 */ mtc1   $at, $f10
/* 2214 */ lw     $t7, 0xCC($a1)
/* 2218 */ addiu  $t8, $zero, 0x1
/* 221C */ mtc1   $t7, $f4
/* 2220 */ nop
/* 2224 */ cvt.s.w $f6, $f4
/* 2228 */ mul.s  $f2, $f6, $f8
/* 222C */ c.lt.s $f2, $f10
/* 2230 */ nop
/* 2234 */ bc1fl  .L2270
/* 2238 */ lui    $at, 0x3F80
/* 223C */ lw     $a0, GOT_data($gp)
/* 2240 */ lw     $at, GOT_data($gp)
/* 2244 */ lw     $v1, GOT_data($gp)
/* 2248 */ addiu  $a0, $a0, %lo(data_8)
/* 224C */ sb     $t8, %lo(data_C8)($at)
/* 2250 */ lwc1   $f16, 0x0($a0)
/* 2254 */ lui    $at, 0x3F80
/* 2258 */ mtc1   $at, $f18
/* 225C */ addiu  $v1, $v1, %lo(data_0)
/* 2260 */ swc1   $f16, 0xC0($a1)
/* 2264 */ b      .L2320
/* 2268 */ swc1   $f18, 0x0($v1)
/* 226C */ lui    $at, 0x3F80
.L2270:
/* 2270 */ mtc1   $at, $f4
/* 2274 */ lw     $at, GOT_data($gp)
/* 2278 */ lw     $a0, GOT_data($gp)
/* 227C */ div.s  $f6, $f4, $f2
/* 2280 */ addiu  $a0, $a0, %lo(data_8)
/* 2284 */ swc1   $f6, %lo(data_1C8)($at)
/* 2288 */ lwc1   $f16, 0xC0($a1)
/* 228C */ lwc1   $f8, 0x0($a0)
/* 2290 */ lbu    $v0, 0x112($a1)
/* 2294 */ trunc.w.s $f18, $f16
/* 2298 */ mtc1   $zero, $f6
/* 229C */ andi   $t4, $v0, 0x1
/* 22A0 */ trunc.w.s $f10, $f8
/* 22A4 */ mfc1   $t2, $f18
/* 22A8 */ mfc1   $t0, $f10
/* 22AC */ nop
/* 22B0 */ subu   $t3, $t0, $t2
/* 22B4 */ mtc1   $t3, $f4
/* 22B8 */ beqz   $t4, .L22D0
/* 22BC */ cvt.s.w $f0, $f4
/* 22C0 */ xori   $t5, $v0, 0x1
/* 22C4 */ sb     $t5, 0x112($a1)
/* 22C8 */ mtc1   $zero, $f0
/* 22CC */ lw     $a1, 0x0($a2)
.L22D0:
/* 22D0 */ c.lt.s $f0, $f6
/* 22D4 */ nop
/* 22D8 */ bc1fl  .L22FC
/* 22DC */ div.s  $f4, $f0, $f2
/* 22E0 */ lw     $at, GOT_ro($gp)
/* 22E4 */ lwc1   $f10, 0xC0($a1)
/* 22E8 */ lwc1   $f18, 0x0($a0)
/* 22EC */ lwc1   $f8, %lo(ro_34)($at)
/* 22F0 */ sub.s  $f16, $f8, $f10
/* 22F4 */ add.s  $f0, $f16, $f18
/* 22F8 */ div.s  $f4, $f0, $f2
.L22FC:
/* 22FC */ lw     $at, GOT_bss($gp)
/* 2300 */ swc1   $f4, %lo(bss_28)($at)
/* 2304 */ lw     $at, GOT_data($gp)
/* 2308 */ lwc1   $f8, 0x40($a1)
/* 230C */ lwc1   $f6, %lo(data_C)($at)
/* 2310 */ lw     $at, GOT_bss($gp)
/* 2314 */ sub.s  $f10, $f6, $f8
/* 2318 */ div.s  $f16, $f10, $f2
/* 231C */ swc1   $f16, %lo(bss_2C)($at)
.L2320:
/* 2320 */ sw     $zero, 0x0($a3)
.L2324:
/* 2324 */ lw     $v0, GOT_D_8008C958($gp)
/* 2328 */ lw     $at, GOT_bss($gp)
/* 232C */ lw     $a2, GOT_bss($gp)
/* 2330 */ lwc1   $f4, 0x0($v0)
/* 2334 */ lwc1   $f18, %lo(bss_28)($at)
/* 2338 */ addiu  $a2, $a2, %lo(bss_30)
/* 233C */ lw     $a1, 0x0($a2)
/* 2340 */ mul.s  $f6, $f18, $f4
/* 2344 */ lw     $at, GOT_bss($gp)
/* 2348 */ lwc1   $f8, 0xC0($a1)
/* 234C */ lw     $v1, GOT_data($gp)
/* 2350 */ addiu  $v1, $v1, %lo(data_0)
/* 2354 */ add.s  $f10, $f8, $f6
/* 2358 */ swc1   $f10, 0xC0($a1)
/* 235C */ lwc1   $f18, 0x0($v0)
/* 2360 */ lwc1   $f16, %lo(bss_2C)($at)
/* 2364 */ lw     $a1, 0x0($a2)
/* 2368 */ lw     $at, GOT_data($gp)
/* 236C */ mul.s  $f4, $f16, $f18
/* 2370 */ lwc1   $f8, 0x40($a1)
/* 2374 */ add.s  $f6, $f8, $f4
/* 2378 */ swc1   $f6, 0x40($a1)
/* 237C */ lwc1   $f16, 0x0($v0)
/* 2380 */ lwc1   $f10, %lo(data_1C8)($at)
/* 2384 */ lwc1   $f8, 0x0($v1)
/* 2388 */ lui    $at, 0x3F80
/* 238C */ mul.s  $f18, $f10, $f16
/* 2390 */ mtc1   $at, $f10
/* 2394 */ add.s  $f4, $f8, $f18
/* 2398 */ swc1   $f4, 0x0($v1)
/* 239C */ lwc1   $f6, 0x0($v1)
/* 23A0 */ c.le.s $f10, $f6
/* 23A4 */ nop
/* 23A8 */ bc1fl  .L2458
/* 23AC */ lw     $ra, 0x1C($sp)
/* 23B0 */ lw     $a1, 0x0($a2)
/* 23B4 */ mtc1   $zero, $f16
/* 23B8 */ lw     $at, GOT_data($gp)
/* 23BC */ lbu    $t6, 0x112($a1)
/* 23C0 */ mtc1   $zero, $f8
/* 23C4 */ lw     $v0, GOT_data($gp)
/* 23C8 */ xori   $t7, $t6, 0x40
/* 23CC */ sb     $t7, 0x112($a1)
/* 23D0 */ swc1   $f16, %lo(data_1C8)($at)
/* 23D4 */ swc1   $f8, 0x0($v1)
/* 23D8 */ lw     $a1, 0x0($a2)
/* 23DC */ lw     $at, GOT_data($gp)
/* 23E0 */ lw     $a0, GOT_data($gp)
/* 23E4 */ lwc1   $f18, 0x44($a1)
/* 23E8 */ addiu  $v0, $v0, %lo(data_70)
/* 23EC */ addiu  $v1, $a1, 0x4
/* 23F0 */ addiu  $a0, $a0, %lo(data_C0)
/* 23F4 */ swc1   $f18, %lo(data_6C)($at)
.L23F8:
/* 23F8 */ lwc1   $f4, 0x44($v1)
/* 23FC */ addiu  $v0, $v0, 0x10
/* 2400 */ addiu  $v1, $v1, 0x10
/* 2404 */ swc1   $f4, -0x10($v0)
/* 2408 */ lwc1   $f6, 0x38($v1)
/* 240C */ swc1   $f6, -0xC($v0)
/* 2410 */ lwc1   $f10, 0x3C($v1)
/* 2414 */ swc1   $f10, -0x8($v0)
/* 2418 */ lwc1   $f16, 0x40($v1)
/* 241C */ bne    $v0, $a0, .L23F8
/* 2420 */ swc1   $f16, -0x4($v0)
/* 2424 */ lw     $t8, GOT_data($gp)
/* 2428 */ lw     $at, GOT_data($gp)
/* 242C */ lw     $t8, %lo(data_10)($t8)
/* 2430 */ sw     $t8, %lo(data_60)($at)
/* 2434 */ lw     $t9, 0xD8($a1)
/* 2438 */ beql   $t9, $zero, .L2458
/* 243C */ lw     $ra, 0x1C($sp)
/* 2440 */ lw     $t9, GOT_text($gp)
/* 2444 */ addiu  $t9, $t9, %lo(newdayFree)
/* 2448 */ jalr   $t9
/* 244C */ nop
/* 2450 */ lw     $gp, 0x18($sp)
/* 2454 */ lw     $ra, 0x1C($sp)
.L2458:
/* 2458 */ addiu  $sp, $sp, 0x20
/* 245C */ jr     $ra
/* 2460 */ nop

# Allocates the sky record and loads its textures.
glabel newdayCreate
/* 2464 */ lui    $gp, 0x0
/* 2468 */ ori    $gp, $gp, 0x0
/* 246C */ nop
/* 2470 */ addiu  $sp, $sp, -0xE8
/* 2474 */ sw     $s0, 0x14($sp)
/* 2478 */ lw     $s0, GOT_bss($gp)
/* 247C */ sw     $a3, 0xF4($sp)
/* 2480 */ or     $a3, $a0, $zero
/* 2484 */ sw     $ra, 0x1C($sp)
/* 2488 */ sw     $gp, 0x18($sp)
/* 248C */ sw     $a0, 0xE8($sp)
/* 2490 */ sw     $a1, 0xEC($sp)
/* 2494 */ sw     $a2, 0xF0($sp)
/* 2498 */ addiu  $s0, $s0, %lo(bss_30)
/* 249C */ lw     $t7, GOT_data($gp)
/* 24A0 */ addiu  $t6, $sp, 0x94
/* 24A4 */ addiu  $t7, $t7, %lo(data_1CC)
/* 24A8 */ addiu  $t2, $t7, 0x48
.L24AC:
/* 24AC */ lw     $at, 0x0($t7)
/* 24B0 */ addiu  $t7, $t7, 0xC
/* 24B4 */ addiu  $t6, $t6, 0xC
/* 24B8 */ sw     $at, -0xC($t6)
/* 24BC */ lw     $at, -0x8($t7)
/* 24C0 */ sw     $at, -0x8($t6)
/* 24C4 */ lw     $at, -0x4($t7)
/* 24C8 */ bne    $t7, $t2, .L24AC
/* 24CC */ sw     $at, -0x4($t6)
/* 24D0 */ lw     $t4, GOT_data($gp)
/* 24D4 */ addiu  $t3, $sp, 0x60
/* 24D8 */ addiu  $t4, $t4, %lo(data_214)
/* 24DC */ addiu  $t8, $t4, 0x30
.L24E0:
/* 24E0 */ lw     $at, 0x0($t4)
/* 24E4 */ addiu  $t4, $t4, 0xC
/* 24E8 */ addiu  $t3, $t3, 0xC
/* 24EC */ sw     $at, -0xC($t3)
/* 24F0 */ lw     $at, -0x8($t4)
/* 24F4 */ sw     $at, -0x8($t3)
/* 24F8 */ lw     $at, -0x4($t4)
/* 24FC */ bne    $t4, $t8, .L24E0
/* 2500 */ sw     $at, -0x4($t3)
/* 2504 */ lw     $t7, GOT_data($gp)
/* 2508 */ lhu    $at, 0x0($t4)
/* 250C */ addiu  $t2, $sp, 0x2C
/* 2510 */ addiu  $t7, $t7, %lo(data_248)
/* 2514 */ addiu  $t5, $t7, 0x30
/* 2518 */ sh     $at, 0x0($t3)
.L251C:
/* 251C */ lw     $at, 0x0($t7)
/* 2520 */ addiu  $t7, $t7, 0xC
/* 2524 */ addiu  $t2, $t2, 0xC
/* 2528 */ sw     $at, -0xC($t2)
/* 252C */ lw     $at, -0x8($t7)
/* 2530 */ sw     $at, -0x8($t2)
/* 2534 */ lw     $at, -0x4($t7)
/* 2538 */ bne    $t7, $t5, .L251C
/* 253C */ sw     $at, -0x4($t2)
/* 2540 */ lhu    $at, 0x0($t7)
/* 2544 */ addiu  $a0, $zero, 0x118
/* 2548 */ addiu  $a1, $zero, 0x17
/* 254C */ sh     $at, 0x0($t2)
/* 2550 */ sw     $zero, 0x0($s0)
/* 2554 */ lw     $t9, GOT_mmAlloc($gp)
/* 2558 */ sw     $a3, 0xE8($sp)
/* 255C */ or     $a2, $zero, $zero
/* 2560 */ jalr   $t9
/* 2564 */ nop
/* 2568 */ lw     $gp, 0x18($sp)
/* 256C */ lw     $a3, 0xE8($sp)
/* 2570 */ beqz   $v0, .L30E8
/* 2574 */ sw     $v0, 0x0($s0)
/* 2578 */ sw     $zero, 0x20($v0)
/* 257C */ lw     $t8, 0x0($s0)
/* 2580 */ lwc1   $f4, 0xEC($sp)
/* 2584 */ swc1   $f4, 0x2C($t8)
/* 2588 */ lw     $t4, 0x0($s0)
/* 258C */ lwc1   $f6, 0xF0($sp)
/* 2590 */ swc1   $f6, 0x30($t4)
/* 2594 */ lw     $t3, 0x0($s0)
/* 2598 */ lwc1   $f8, 0xF4($sp)
/* 259C */ swc1   $f8, 0x34($t3)
/* 25A0 */ lbu    $t9, 0x5D($a3)
/* 25A4 */ lw     $t6, 0x0($s0)
/* 25A8 */ sw     $t9, 0xE0($t6)
/* 25AC */ lw     $t7, 0x0($s0)
/* 25B0 */ lhu    $t5, 0x4E($a3)
/* 25B4 */ addiu  $t9, $zero, 0x168
/* 25B8 */ sb     $t5, 0x110($t7)
/* 25BC */ lw     $t8, 0x0($s0)
/* 25C0 */ lhu    $t2, 0x50($a3)
/* 25C4 */ sb     $t2, 0x111($t8)
/* 25C8 */ lw     $t3, 0x0($s0)
/* 25CC */ lhu    $t4, 0x52($a3)
/* 25D0 */ sw     $t4, 0xDC($t3)
/* 25D4 */ lw     $t6, 0x0($s0)
/* 25D8 */ sw     $t9, 0xDC($t6)
/* 25DC */ lw     $v1, 0x0($s0)
/* 25E0 */ lbu    $t2, 0x110($v1)
/* 25E4 */ lbu    $t5, 0x111($v1)
/* 25E8 */ sll    $t8, $t2, 3
/* 25EC */ subu   $t8, $t8, $t2
/* 25F0 */ sll    $t8, $t8, 5
/* 25F4 */ sll    $t7, $t5, 4
/* 25F8 */ addu   $t8, $t8, $t2
/* 25FC */ subu   $t7, $t7, $t5
/* 2600 */ sll    $t7, $t7, 2
/* 2604 */ sll    $t8, $t8, 4
/* 2608 */ addu   $t4, $t7, $t8
/* 260C */ mtc1   $t4, $f10
/* 2610 */ nop
/* 2614 */ cvt.s.w $f16, $f10
/* 2618 */ swc1   $f16, 0xC0($v1)
/* 261C */ lbu    $v0, 0x5D($a3)
/* 2620 */ bnel   $v0, $zero, .L2640
/* 2624 */ addiu  $at, $zero, 0x1
/* 2628 */ lw     $at, GOT_ro($gp)
/* 262C */ lw     $t3, 0x0($s0)
/* 2630 */ lwc1   $f18, %lo(ro_38)($at)
/* 2634 */ b      .L2694
/* 2638 */ swc1   $f18, 0xC8($t3)
/* 263C */ addiu  $at, $zero, 0x1
.L2640:
/* 2640 */ bne    $v0, $at, .L2658
/* 2644 */ lui    $at, 0x3F80
/* 2648 */ mtc1   $at, $f4
/* 264C */ lw     $t9, 0x0($s0)
/* 2650 */ b      .L2694
/* 2654 */ swc1   $f4, 0xC8($t9)
.L2658:
/* 2658 */ addiu  $at, $zero, 0x2
/* 265C */ bnel   $v0, $at, .L267C
/* 2660 */ addiu  $at, $zero, 0x3
/* 2664 */ lw     $at, GOT_ro($gp)
/* 2668 */ lw     $t6, 0x0($s0)
/* 266C */ lwc1   $f6, %lo(ro_3C)($at)
/* 2670 */ b      .L2694
/* 2674 */ swc1   $f6, 0xC8($t6)
/* 2678 */ addiu  $at, $zero, 0x3
.L267C:
/* 267C */ bnel   $v0, $at, .L2698
/* 2680 */ lhu    $v0, 0x54($a3)
/* 2684 */ lw     $at, GOT_ro($gp)
/* 2688 */ lw     $t5, 0x0($s0)
/* 268C */ lwc1   $f8, %lo(ro_40)($at)
/* 2690 */ swc1   $f8, 0xC8($t5)
.L2694:
/* 2694 */ lhu    $v0, 0x54($a3)
.L2698:
/* 2698 */ bnel   $v0, $zero, .L26C0
/* 269C */ addiu  $at, $zero, 0x1
/* 26A0 */ lw     $v1, 0x0($s0)
/* 26A4 */ lui    $at, 0x44FA
/* 26A8 */ mtc1   $at, $f16
/* 26AC */ lwc1   $f10, 0xC8($v1)
/* 26B0 */ mul.s  $f18, $f10, $f16
/* 26B4 */ b      .L2730
/* 26B8 */ swc1   $f18, 0x40($v1)
/* 26BC */ addiu  $at, $zero, 0x1
.L26C0:
/* 26C0 */ bnel   $v0, $at, .L26E8
/* 26C4 */ addiu  $at, $zero, 0x2
/* 26C8 */ lw     $v1, 0x0($s0)
/* 26CC */ lw     $at, GOT_ro($gp)
/* 26D0 */ lwc1   $f4, 0xC8($v1)
/* 26D4 */ lwc1   $f6, %lo(ro_44)($at)
/* 26D8 */ mul.s  $f8, $f4, $f6
/* 26DC */ b      .L2730
/* 26E0 */ swc1   $f8, 0x40($v1)
/* 26E4 */ addiu  $at, $zero, 0x2
.L26E8:
/* 26E8 */ bnel   $v0, $at, .L2710
/* 26EC */ addiu  $at, $zero, 0x3
/* 26F0 */ lw     $v1, 0x0($s0)
/* 26F4 */ lw     $at, GOT_ro($gp)
/* 26F8 */ lwc1   $f10, 0xC8($v1)
/* 26FC */ lwc1   $f16, %lo(ro_48)($at)
/* 2700 */ mul.s  $f18, $f10, $f16
/* 2704 */ b      .L2730
/* 2708 */ swc1   $f18, 0x40($v1)
/* 270C */ addiu  $at, $zero, 0x3
.L2710:
/* 2710 */ bnel   $v0, $at, .L2734
/* 2714 */ lw     $v1, 0x0($s0)
/* 2718 */ lw     $v1, 0x0($s0)
/* 271C */ lw     $at, GOT_ro($gp)
/* 2720 */ lwc1   $f4, 0xC8($v1)
/* 2724 */ lwc1   $f6, %lo(ro_4C)($at)
/* 2728 */ mul.s  $f8, $f4, $f6
/* 272C */ swc1   $f8, 0x40($v1)
.L2730:
/* 2730 */ lw     $v1, 0x0($s0)
.L2734:
/* 2734 */ lui    $at, 0x4270
/* 2738 */ mtc1   $at, $f18
/* 273C */ lw     $t2, 0xDC($v1)
/* 2740 */ or     $a0, $zero, $zero
/* 2744 */ addiu  $a1, $zero, 0x1C
/* 2748 */ mtc1   $t2, $f10
/* 274C */ nop
/* 2750 */ cvt.s.w $f16, $f10
/* 2754 */ div.s  $f4, $f16, $f18
/* 2758 */ swc1   $f4, 0xC4($v1)
/* 275C */ lw     $t8, 0x0($s0)
/* 2760 */ lbu    $t7, 0x58($a3)
/* 2764 */ sb     $t7, 0x112($t8)
/* 2768 */ lw     $t4, 0x0($s0)
/* 276C */ sw     $zero, 0xCC($t4)
/* 2770 */ lw     $t3, 0x0($s0)
/* 2774 */ sw     $zero, 0xD0($t3)
/* 2778 */ lw     $t9, GOT_mathRnd($gp)
/* 277C */ sw     $a3, 0xE8($sp)
/* 2780 */ jalr   $t9
/* 2784 */ nop
/* 2788 */ lw     $t9, 0x0($s0)
/* 278C */ lw     $a3, 0xE8($sp)
/* 2790 */ lw     $gp, 0x18($sp)
/* 2794 */ sw     $v0, 0xE4($t9)
/* 2798 */ lw     $t5, 0x0($s0)
/* 279C */ lhu    $t6, 0x56($a3)
/* 27A0 */ addiu  $a0, $zero, 0x100
/* 27A4 */ addiu  $a1, $zero, 0x13
/* 27A8 */ sw     $t6, 0xE8($t5)
/* 27AC */ lw     $t9, GOT_mmAlloc($gp)
/* 27B0 */ or     $a2, $zero, $zero
/* 27B4 */ jalr   $t9
/* 27B8 */ nop
/* 27BC */ lw     $t2, 0x0($s0)
/* 27C0 */ lw     $gp, 0x18($sp)
/* 27C4 */ addiu  $a0, $zero, 0x140
/* 27C8 */ sw     $v0, 0x0($t2)
/* 27CC */ lw     $t9, GOT_mmAlloc($gp)
/* 27D0 */ addiu  $a1, $zero, 0x13
/* 27D4 */ or     $a2, $zero, $zero
/* 27D8 */ jalr   $t9
/* 27DC */ nop
/* 27E0 */ lw     $t7, 0x0($s0)
/* 27E4 */ lw     $gp, 0x18($sp)
/* 27E8 */ lw     $a3, 0xE8($sp)
/* 27EC */ sw     $v0, 0x4($t7)
/* 27F0 */ addiu  $v0, $sp, 0x92
/* 27F4 */ or     $v1, $zero, $zero
/* 27F8 */ addiu  $a0, $sp, 0x60
/* 27FC */ addiu  $a2, $zero, 0x3E8
/* 2800 */ addiu  $a1, $zero, 0xFF
.L2804:
/* 2804 */ lh     $t8, 0x0($a0)
/* 2808 */ lw     $t3, 0x0($s0)
/* 280C */ addiu  $a0, $a0, 0xA
/* 2810 */ multu  $t8, $a2
/* 2814 */ lw     $t9, 0x4($t3)
/* 2818 */ sltu   $at, $a0, $v0
/* 281C */ addu   $t6, $t9, $v1
/* 2820 */ mflo   $t4
/* 2824 */ sh     $t4, 0x0($t6)
/* 2828 */ lh     $t5, -0x8($a0)
/* 282C */ lw     $t7, 0x0($s0)
/* 2830 */ multu  $t5, $a2
/* 2834 */ lw     $t8, 0x4($t7)
/* 2838 */ addu   $t3, $t8, $v1
/* 283C */ mflo   $t2
/* 2840 */ sh     $t2, 0x2($t3)
/* 2844 */ lw     $t4, 0x0($s0)
/* 2848 */ lh     $t9, -0x6($a0)
/* 284C */ lw     $t6, 0x4($t4)
/* 2850 */ addu   $t5, $t6, $v1
/* 2854 */ sh     $t9, 0x4($t5)
/* 2858 */ lw     $t8, 0x0($s0)
/* 285C */ lh     $t7, -0x4($a0)
/* 2860 */ lw     $t2, 0x4($t8)
/* 2864 */ addu   $t3, $t2, $v1
/* 2868 */ sh     $t7, 0x8($t3)
/* 286C */ lw     $t6, 0x0($s0)
/* 2870 */ lh     $t4, -0x2($a0)
/* 2874 */ lw     $t9, 0x4($t6)
/* 2878 */ addu   $t5, $t9, $v1
/* 287C */ sh     $t4, 0xA($t5)
/* 2880 */ lw     $t8, 0x0($s0)
/* 2884 */ lw     $t2, 0x4($t8)
/* 2888 */ addu   $t7, $t2, $v1
/* 288C */ sb     $a1, 0xC($t7)
/* 2890 */ lw     $t3, 0x0($s0)
/* 2894 */ lw     $t6, 0x4($t3)
/* 2898 */ addu   $t9, $t6, $v1
/* 289C */ sb     $a1, 0xD($t9)
/* 28A0 */ lw     $t4, 0x0($s0)
/* 28A4 */ lw     $t5, 0x4($t4)
/* 28A8 */ addu   $t8, $t5, $v1
/* 28AC */ sb     $a1, 0xE($t8)
/* 28B0 */ lw     $t2, 0x0($s0)
/* 28B4 */ lw     $t7, 0x4($t2)
/* 28B8 */ addu   $t3, $t7, $v1
/* 28BC */ sb     $a1, 0xF($t3)
/* 28C0 */ bnez   $at, .L2804
/* 28C4 */ addiu  $v1, $v1, 0x10
/* 28C8 */ addiu  $v1, $zero, 0x50
/* 28CC */ addiu  $v0, $sp, 0x2C
/* 28D0 */ addiu  $a0, $sp, 0x5E
.L28D4:
/* 28D4 */ lh     $t6, 0x0($v0)
/* 28D8 */ lw     $t4, 0x0($s0)
/* 28DC */ addiu  $v0, $v0, 0xA
/* 28E0 */ multu  $t6, $a2
/* 28E4 */ lw     $t5, 0x4($t4)
/* 28E8 */ sltu   $at, $v0, $a0
/* 28EC */ addu   $t8, $t5, $v1
/* 28F0 */ mflo   $t9
/* 28F4 */ sh     $t9, 0x0($t8)
/* 28F8 */ lh     $t2, -0x8($v0)
/* 28FC */ lw     $t3, 0x0($s0)
/* 2900 */ multu  $t2, $a2
/* 2904 */ lw     $t6, 0x4($t3)
/* 2908 */ addu   $t4, $t6, $v1
/* 290C */ mflo   $t7
/* 2910 */ sh     $t7, 0x2($t4)
/* 2914 */ lw     $t9, 0x0($s0)
/* 2918 */ lh     $t5, -0x6($v0)
/* 291C */ lw     $t8, 0x4($t9)
/* 2920 */ addu   $t2, $t8, $v1
/* 2924 */ sh     $t5, 0x4($t2)
/* 2928 */ lw     $t6, 0x0($s0)
/* 292C */ lh     $t3, -0x4($v0)
/* 2930 */ lw     $t7, 0x4($t6)
/* 2934 */ addu   $t4, $t7, $v1
/* 2938 */ sh     $t3, 0x8($t4)
/* 293C */ lw     $t8, 0x0($s0)
/* 2940 */ lh     $t9, -0x2($v0)
/* 2944 */ lw     $t5, 0x4($t8)
/* 2948 */ addu   $t2, $t5, $v1
/* 294C */ sh     $t9, 0xA($t2)
/* 2950 */ lw     $t6, 0x0($s0)
/* 2954 */ lw     $t7, 0x4($t6)
/* 2958 */ addu   $t3, $t7, $v1
/* 295C */ sb     $a1, 0xC($t3)
/* 2960 */ lw     $t4, 0x0($s0)
/* 2964 */ lw     $t8, 0x4($t4)
/* 2968 */ addu   $t5, $t8, $v1
/* 296C */ sb     $a1, 0xD($t5)
/* 2970 */ lw     $t9, 0x0($s0)
/* 2974 */ lw     $t2, 0x4($t9)
/* 2978 */ addu   $t6, $t2, $v1
/* 297C */ sb     $a1, 0xE($t6)
/* 2980 */ lw     $t7, 0x0($s0)
/* 2984 */ lw     $t3, 0x4($t7)
/* 2988 */ addu   $t4, $t3, $v1
/* 298C */ sb     $a1, 0xF($t4)
/* 2990 */ bnez   $at, .L28D4
/* 2994 */ addiu  $v1, $v1, 0x10
/* 2998 */ addiu  $v1, $zero, 0xA0
/* 299C */ addiu  $a0, $sp, 0x60
/* 29A0 */ addiu  $v0, $sp, 0x92
.L29A4:
/* 29A4 */ lh     $t8, 0x0($a0)
/* 29A8 */ lw     $t9, 0x0($s0)
/* 29AC */ addiu  $a0, $a0, 0xA
/* 29B0 */ multu  $t8, $a2
/* 29B4 */ lw     $t2, 0x4($t9)
/* 29B8 */ sltu   $at, $a0, $v0
/* 29BC */ addu   $t6, $t2, $v1
/* 29C0 */ mflo   $t5
/* 29C4 */ sh     $t5, 0x0($t6)
/* 29C8 */ lh     $t7, -0x8($a0)
/* 29CC */ lw     $t4, 0x0($s0)
/* 29D0 */ multu  $t7, $a2
/* 29D4 */ lw     $t8, 0x4($t4)
/* 29D8 */ addu   $t9, $t8, $v1
/* 29DC */ mflo   $t3
/* 29E0 */ sh     $t3, 0x2($t9)
/* 29E4 */ lw     $t5, 0x0($s0)
/* 29E8 */ lh     $t2, -0x6($a0)
/* 29EC */ lw     $t6, 0x4($t5)
/* 29F0 */ addu   $t7, $t6, $v1
/* 29F4 */ sh     $t2, 0x4($t7)
/* 29F8 */ lw     $t3, 0x0($s0)
/* 29FC */ lh     $t4, -0x4($a0)
/* 2A00 */ lw     $t9, 0x4($t3)
/* 2A04 */ sll    $t8, $t4, 1
/* 2A08 */ addu   $t5, $t9, $v1
/* 2A0C */ sh     $t8, 0x8($t5)
/* 2A10 */ lw     $t7, 0x0($s0)
/* 2A14 */ lh     $t6, -0x2($a0)
/* 2A18 */ lw     $t4, 0x4($t7)
/* 2A1C */ sll    $t2, $t6, 1
/* 2A20 */ addu   $t3, $t4, $v1
/* 2A24 */ sh     $t2, 0xA($t3)
/* 2A28 */ lw     $t9, 0x0($s0)
/* 2A2C */ lw     $t8, 0x4($t9)
/* 2A30 */ addu   $t5, $t8, $v1
/* 2A34 */ sb     $a1, 0xC($t5)
/* 2A38 */ lw     $t6, 0x0($s0)
/* 2A3C */ lw     $t7, 0x4($t6)
/* 2A40 */ addu   $t4, $t7, $v1
/* 2A44 */ sb     $a1, 0xD($t4)
/* 2A48 */ lw     $t2, 0x0($s0)
/* 2A4C */ lw     $t3, 0x4($t2)
/* 2A50 */ addu   $t9, $t3, $v1
/* 2A54 */ sb     $a1, 0xE($t9)
/* 2A58 */ lw     $t8, 0x0($s0)
/* 2A5C */ lw     $t5, 0x4($t8)
/* 2A60 */ addu   $t6, $t5, $v1
/* 2A64 */ sb     $a1, 0xF($t6)
/* 2A68 */ bnez   $at, .L29A4
/* 2A6C */ addiu  $v1, $v1, 0x10
/* 2A70 */ addiu  $v1, $zero, 0xF0
/* 2A74 */ addiu  $v0, $sp, 0x2C
/* 2A78 */ addiu  $a0, $sp, 0x5E
.L2A7C:
/* 2A7C */ lh     $t7, 0x0($v0)
/* 2A80 */ lw     $t2, 0x0($s0)
/* 2A84 */ addiu  $v0, $v0, 0xA
/* 2A88 */ multu  $t7, $a2
/* 2A8C */ lw     $t3, 0x4($t2)
/* 2A90 */ sltu   $at, $v0, $a0
/* 2A94 */ addu   $t9, $t3, $v1
/* 2A98 */ mflo   $t4
/* 2A9C */ sh     $t4, 0x0($t9)
/* 2AA0 */ lh     $t8, -0x8($v0)
/* 2AA4 */ lw     $t6, 0x0($s0)
/* 2AA8 */ multu  $t8, $a2
/* 2AAC */ lw     $t7, 0x4($t6)
/* 2AB0 */ addu   $t2, $t7, $v1
/* 2AB4 */ mflo   $t5
/* 2AB8 */ sh     $t5, 0x2($t2)
/* 2ABC */ lw     $t4, 0x0($s0)
/* 2AC0 */ lh     $t3, -0x6($v0)
/* 2AC4 */ lw     $t9, 0x4($t4)
/* 2AC8 */ addu   $t8, $t9, $v1
/* 2ACC */ sh     $t3, 0x4($t8)
/* 2AD0 */ lw     $t7, 0x0($s0)
/* 2AD4 */ lh     $t6, -0x4($v0)
/* 2AD8 */ lw     $t5, 0x4($t7)
/* 2ADC */ addu   $t2, $t5, $v1
/* 2AE0 */ sh     $t6, 0x8($t2)
/* 2AE4 */ lw     $t9, 0x0($s0)
/* 2AE8 */ lh     $t4, -0x2($v0)
/* 2AEC */ lw     $t3, 0x4($t9)
/* 2AF0 */ addu   $t8, $t3, $v1
/* 2AF4 */ sh     $t4, 0xA($t8)
/* 2AF8 */ lw     $t7, 0x0($s0)
/* 2AFC */ lw     $t5, 0x4($t7)
/* 2B00 */ addu   $t6, $t5, $v1
/* 2B04 */ sb     $a1, 0xC($t6)
/* 2B08 */ lw     $t2, 0x0($s0)
/* 2B0C */ lw     $t9, 0x4($t2)
/* 2B10 */ addu   $t3, $t9, $v1
/* 2B14 */ sb     $a1, 0xD($t3)
/* 2B18 */ lw     $t4, 0x0($s0)
/* 2B1C */ lw     $t8, 0x4($t4)
/* 2B20 */ addu   $t7, $t8, $v1
/* 2B24 */ sb     $a1, 0xE($t7)
/* 2B28 */ lw     $t5, 0x0($s0)
/* 2B2C */ lw     $t6, 0x4($t5)
/* 2B30 */ addu   $t2, $t6, $v1
/* 2B34 */ sb     $a1, 0xF($t2)
/* 2B38 */ bnez   $at, .L2A7C
/* 2B3C */ addiu  $v1, $v1, 0x10
/* 2B40 */ lw     $t9, 0x0($s0)
/* 2B44 */ or     $v0, $zero, $zero
/* 2B48 */ or     $v1, $zero, $zero
/* 2B4C */ addiu  $a0, $zero, 0x4
/* 2B50 */ sb     $zero, 0x114($t9)
.L2B54:
/* 2B54 */ lw     $t4, 0x0($s0)
/* 2B58 */ lh     $t3, 0x94($sp)
/* 2B5C */ addiu  $v0, $v0, 0x1
/* 2B60 */ lw     $t8, 0x0($t4)
/* 2B64 */ addu   $t7, $t8, $v1
/* 2B68 */ sb     $t3, 0x1($t7)
/* 2B6C */ lw     $t6, 0x0($s0)
/* 2B70 */ lh     $t5, 0x96($sp)
/* 2B74 */ lw     $t2, 0x0($t6)
/* 2B78 */ addu   $t9, $t2, $v1
/* 2B7C */ sb     $t5, 0x2($t9)
/* 2B80 */ lw     $t8, 0x0($s0)
/* 2B84 */ lh     $t4, 0x98($sp)
/* 2B88 */ lw     $t3, 0x0($t8)
/* 2B8C */ addu   $t7, $t3, $v1
/* 2B90 */ sb     $t4, 0x3($t7)
/* 2B94 */ lw     $t2, 0x0($s0)
/* 2B98 */ lh     $t6, 0xA6($sp)
/* 2B9C */ addiu  $v1, $v1, 0x10
/* 2BA0 */ lw     $t5, 0x0($t2)
/* 2BA4 */ addu   $t9, $t5, $v1
/* 2BA8 */ sb     $t6, 0x1($t9)
/* 2BAC */ lw     $t3, 0x0($s0)
/* 2BB0 */ lh     $t8, 0xA8($sp)
/* 2BB4 */ lw     $t4, 0x0($t3)
/* 2BB8 */ addu   $t7, $t4, $v1
/* 2BBC */ sb     $t8, 0x2($t7)
/* 2BC0 */ lw     $t5, 0x0($s0)
/* 2BC4 */ lh     $t2, 0xAA($sp)
/* 2BC8 */ lw     $t6, 0x0($t5)
/* 2BCC */ addu   $t9, $t6, $v1
/* 2BD0 */ sb     $t2, 0x3($t9)
/* 2BD4 */ lw     $t4, 0x0($s0)
/* 2BD8 */ lh     $t3, 0xB8($sp)
/* 2BDC */ addiu  $v1, $v1, 0x10
/* 2BE0 */ lw     $t8, 0x0($t4)
/* 2BE4 */ addu   $t7, $t8, $v1
/* 2BE8 */ sb     $t3, 0x1($t7)
/* 2BEC */ lw     $t6, 0x0($s0)
/* 2BF0 */ lh     $t5, 0xBA($sp)
/* 2BF4 */ lw     $t2, 0x0($t6)
/* 2BF8 */ addu   $t9, $t2, $v1
/* 2BFC */ sb     $t5, 0x2($t9)
/* 2C00 */ lw     $t8, 0x0($s0)
/* 2C04 */ lh     $t4, 0xBC($sp)
/* 2C08 */ lw     $t3, 0x0($t8)
/* 2C0C */ addu   $t7, $t3, $v1
/* 2C10 */ sb     $t4, 0x3($t7)
/* 2C14 */ lw     $t2, 0x0($s0)
/* 2C18 */ lh     $t6, 0xCA($sp)
/* 2C1C */ addiu  $v1, $v1, 0x10
/* 2C20 */ lw     $t5, 0x0($t2)
/* 2C24 */ addu   $t9, $t5, $v1
/* 2C28 */ sb     $t6, 0x1($t9)
/* 2C2C */ lw     $t3, 0x0($s0)
/* 2C30 */ lh     $t8, 0xCC($sp)
/* 2C34 */ lw     $t4, 0x0($t3)
/* 2C38 */ addu   $t7, $t4, $v1
/* 2C3C */ sb     $t8, 0x2($t7)
/* 2C40 */ lw     $t5, 0x0($s0)
/* 2C44 */ lh     $t2, 0xCE($sp)
/* 2C48 */ lw     $t6, 0x0($t5)
/* 2C4C */ addu   $t9, $t6, $v1
/* 2C50 */ addiu  $v1, $v1, 0x10
/* 2C54 */ bne    $v0, $a0, .L2B54
/* 2C58 */ sb     $t2, 0x3($t9)
/* 2C5C */ lbu    $t3, 0xC($a3)
/* 2C60 */ mtc1   $t3, $f6
/* 2C64 */ bgez   $t3, .L2C7C
/* 2C68 */ cvt.s.w $f8, $f6
/* 2C6C */ lui    $at, 0x4F80
/* 2C70 */ mtc1   $at, $f10
/* 2C74 */ nop
/* 2C78 */ add.s  $f8, $f8, $f10
.L2C7C:
/* 2C7C */ lw     $t4, 0x0($s0)
/* 2C80 */ swc1   $f8, 0x44($t4)
/* 2C84 */ lbu    $t8, 0xC($a3)
/* 2C88 */ mtc1   $t8, $f16
/* 2C8C */ bgez   $t8, .L2CA4
/* 2C90 */ cvt.s.w $f18, $f16
/* 2C94 */ lui    $at, 0x4F80
/* 2C98 */ mtc1   $at, $f4
/* 2C9C */ nop
/* 2CA0 */ add.s  $f18, $f18, $f4
.L2CA4:
/* 2CA4 */ lw     $t7, 0x0($s0)
/* 2CA8 */ swc1   $f18, 0x48($t7)
/* 2CAC */ lbu    $t5, 0xD($a3)
/* 2CB0 */ mtc1   $t5, $f6
/* 2CB4 */ bgez   $t5, .L2CCC
/* 2CB8 */ cvt.s.w $f10, $f6
/* 2CBC */ lui    $at, 0x4F80
/* 2CC0 */ mtc1   $at, $f8
/* 2CC4 */ nop
/* 2CC8 */ add.s  $f10, $f10, $f8
.L2CCC:
/* 2CCC */ lw     $t6, 0x0($s0)
/* 2CD0 */ swc1   $f10, 0x4C($t6)
/* 2CD4 */ lbu    $t2, 0xE($a3)
/* 2CD8 */ mtc1   $t2, $f16
/* 2CDC */ bgez   $t2, .L2CF4
/* 2CE0 */ cvt.s.w $f4, $f16
/* 2CE4 */ lui    $at, 0x4F80
/* 2CE8 */ mtc1   $at, $f18
/* 2CEC */ nop
/* 2CF0 */ add.s  $f4, $f4, $f18
.L2CF4:
/* 2CF4 */ lw     $t9, 0x0($s0)
/* 2CF8 */ swc1   $f4, 0x50($t9)
/* 2CFC */ lbu    $t3, 0xF($a3)
/* 2D00 */ mtc1   $t3, $f6
/* 2D04 */ bgez   $t3, .L2D1C
/* 2D08 */ cvt.s.w $f8, $f6
/* 2D0C */ lui    $at, 0x4F80
/* 2D10 */ mtc1   $at, $f10
/* 2D14 */ nop
/* 2D18 */ add.s  $f8, $f8, $f10
.L2D1C:
/* 2D1C */ lw     $t4, 0x0($s0)
/* 2D20 */ swc1   $f8, 0x54($t4)
/* 2D24 */ lbu    $t8, 0xC($a3)
/* 2D28 */ mtc1   $t8, $f16
/* 2D2C */ bgez   $t8, .L2D44
/* 2D30 */ cvt.s.w $f18, $f16
/* 2D34 */ lui    $at, 0x4F80
/* 2D38 */ mtc1   $at, $f4
/* 2D3C */ nop
/* 2D40 */ add.s  $f18, $f18, $f4
.L2D44:
/* 2D44 */ lw     $t7, 0x0($s0)
/* 2D48 */ swc1   $f18, 0x58($t7)
/* 2D4C */ lbu    $t5, 0xC($a3)
/* 2D50 */ mtc1   $t5, $f6
/* 2D54 */ bgez   $t5, .L2D6C
/* 2D58 */ cvt.s.w $f10, $f6
/* 2D5C */ lui    $at, 0x4F80
/* 2D60 */ mtc1   $at, $f8
/* 2D64 */ nop
/* 2D68 */ add.s  $f10, $f10, $f8
.L2D6C:
/* 2D6C */ lw     $t6, 0x0($s0)
/* 2D70 */ swc1   $f10, 0x5C($t6)
/* 2D74 */ lbu    $t2, 0x14($a3)
/* 2D78 */ mtc1   $t2, $f16
/* 2D7C */ bgez   $t2, .L2D94
/* 2D80 */ cvt.s.w $f4, $f16
/* 2D84 */ lui    $at, 0x4F80
/* 2D88 */ mtc1   $at, $f18
/* 2D8C */ nop
/* 2D90 */ add.s  $f4, $f4, $f18
.L2D94:
/* 2D94 */ lw     $t9, 0x0($s0)
/* 2D98 */ swc1   $f4, 0x60($t9)
/* 2D9C */ lbu    $t3, 0x14($a3)
/* 2DA0 */ mtc1   $t3, $f6
/* 2DA4 */ bgez   $t3, .L2DBC
/* 2DA8 */ cvt.s.w $f8, $f6
/* 2DAC */ lui    $at, 0x4F80
/* 2DB0 */ mtc1   $at, $f10
/* 2DB4 */ nop
/* 2DB8 */ add.s  $f8, $f8, $f10
.L2DBC:
/* 2DBC */ lw     $t4, 0x0($s0)
/* 2DC0 */ swc1   $f8, 0x64($t4)
/* 2DC4 */ lbu    $t8, 0x15($a3)
/* 2DC8 */ mtc1   $t8, $f16
/* 2DCC */ bgez   $t8, .L2DE4
/* 2DD0 */ cvt.s.w $f18, $f16
/* 2DD4 */ lui    $at, 0x4F80
/* 2DD8 */ mtc1   $at, $f4
/* 2DDC */ nop
/* 2DE0 */ add.s  $f18, $f18, $f4
.L2DE4:
/* 2DE4 */ lw     $t7, 0x0($s0)
/* 2DE8 */ swc1   $f18, 0x68($t7)
/* 2DEC */ lbu    $t5, 0x16($a3)
/* 2DF0 */ mtc1   $t5, $f6
/* 2DF4 */ bgez   $t5, .L2E0C
/* 2DF8 */ cvt.s.w $f10, $f6
/* 2DFC */ lui    $at, 0x4F80
/* 2E00 */ mtc1   $at, $f8
/* 2E04 */ nop
/* 2E08 */ add.s  $f10, $f10, $f8
.L2E0C:
/* 2E0C */ lw     $t6, 0x0($s0)
/* 2E10 */ swc1   $f10, 0x6C($t6)
/* 2E14 */ lbu    $t2, 0x17($a3)
/* 2E18 */ mtc1   $t2, $f16
/* 2E1C */ bgez   $t2, .L2E34
/* 2E20 */ cvt.s.w $f4, $f16
/* 2E24 */ lui    $at, 0x4F80
/* 2E28 */ mtc1   $at, $f18
/* 2E2C */ nop
/* 2E30 */ add.s  $f4, $f4, $f18
.L2E34:
/* 2E34 */ lw     $t9, 0x0($s0)
/* 2E38 */ swc1   $f4, 0x70($t9)
/* 2E3C */ lbu    $t3, 0x14($a3)
/* 2E40 */ mtc1   $t3, $f6
/* 2E44 */ bgez   $t3, .L2E5C
/* 2E48 */ cvt.s.w $f8, $f6
/* 2E4C */ lui    $at, 0x4F80
/* 2E50 */ mtc1   $at, $f10
/* 2E54 */ nop
/* 2E58 */ add.s  $f8, $f8, $f10
.L2E5C:
/* 2E5C */ lw     $t4, 0x0($s0)
/* 2E60 */ swc1   $f8, 0x74($t4)
/* 2E64 */ lbu    $t8, 0x14($a3)
/* 2E68 */ mtc1   $t8, $f16
/* 2E6C */ bgez   $t8, .L2E84
/* 2E70 */ cvt.s.w $f18, $f16
/* 2E74 */ lui    $at, 0x4F80
/* 2E78 */ mtc1   $at, $f4
/* 2E7C */ nop
/* 2E80 */ add.s  $f18, $f18, $f4
.L2E84:
/* 2E84 */ lw     $t7, 0x0($s0)
/* 2E88 */ swc1   $f18, 0x78($t7)
/* 2E8C */ lbu    $t5, 0x1C($a3)
/* 2E90 */ mtc1   $t5, $f6
/* 2E94 */ bgez   $t5, .L2EAC
/* 2E98 */ cvt.s.w $f10, $f6
/* 2E9C */ lui    $at, 0x4F80
/* 2EA0 */ mtc1   $at, $f8
/* 2EA4 */ nop
/* 2EA8 */ add.s  $f10, $f10, $f8
.L2EAC:
/* 2EAC */ lw     $t6, 0x0($s0)
/* 2EB0 */ swc1   $f10, 0x7C($t6)
/* 2EB4 */ lbu    $t2, 0x1C($a3)
/* 2EB8 */ mtc1   $t2, $f16
/* 2EBC */ bgez   $t2, .L2ED4
/* 2EC0 */ cvt.s.w $f4, $f16
/* 2EC4 */ lui    $at, 0x4F80
/* 2EC8 */ mtc1   $at, $f18
/* 2ECC */ nop
/* 2ED0 */ add.s  $f4, $f4, $f18
.L2ED4:
/* 2ED4 */ lw     $t9, 0x0($s0)
/* 2ED8 */ swc1   $f4, 0x80($t9)
/* 2EDC */ lbu    $t3, 0x1D($a3)
/* 2EE0 */ mtc1   $t3, $f6
/* 2EE4 */ bgez   $t3, .L2EFC
/* 2EE8 */ cvt.s.w $f8, $f6
/* 2EEC */ lui    $at, 0x4F80
/* 2EF0 */ mtc1   $at, $f10
/* 2EF4 */ nop
/* 2EF8 */ add.s  $f8, $f8, $f10
.L2EFC:
/* 2EFC */ lw     $t4, 0x0($s0)
/* 2F00 */ swc1   $f8, 0x84($t4)
/* 2F04 */ lbu    $t8, 0x1E($a3)
/* 2F08 */ mtc1   $t8, $f16
/* 2F0C */ bgez   $t8, .L2F24
/* 2F10 */ cvt.s.w $f18, $f16
/* 2F14 */ lui    $at, 0x4F80
/* 2F18 */ mtc1   $at, $f4
/* 2F1C */ nop
/* 2F20 */ add.s  $f18, $f18, $f4
.L2F24:
/* 2F24 */ lw     $t7, 0x0($s0)
/* 2F28 */ lui    $at, 0x4F80
/* 2F2C */ swc1   $f18, 0x88($t7)
/* 2F30 */ lbu    $t5, 0x1F($a3)
/* 2F34 */ mtc1   $t5, $f6
/* 2F38 */ bgez   $t5, .L2F4C
/* 2F3C */ cvt.s.w $f10, $f6
/* 2F40 */ mtc1   $at, $f8
/* 2F44 */ nop
/* 2F48 */ add.s  $f10, $f10, $f8
.L2F4C:
/* 2F4C */ lw     $t6, 0x0($s0)
/* 2F50 */ lui    $at, 0x4F80
/* 2F54 */ swc1   $f10, 0x8C($t6)
/* 2F58 */ lbu    $t2, 0x1C($a3)
/* 2F5C */ mtc1   $t2, $f16
/* 2F60 */ bgez   $t2, .L2F74
/* 2F64 */ cvt.s.w $f4, $f16
/* 2F68 */ mtc1   $at, $f18
/* 2F6C */ nop
/* 2F70 */ add.s  $f4, $f4, $f18
.L2F74:
/* 2F74 */ lw     $t9, 0x0($s0)
/* 2F78 */ lui    $at, 0x4F80
/* 2F7C */ swc1   $f4, 0x90($t9)
/* 2F80 */ lbu    $t3, 0x1C($a3)
/* 2F84 */ mtc1   $t3, $f6
/* 2F88 */ bgez   $t3, .L2F9C
/* 2F8C */ cvt.s.w $f8, $f6
/* 2F90 */ mtc1   $at, $f10
/* 2F94 */ nop
/* 2F98 */ add.s  $f8, $f8, $f10
.L2F9C:
/* 2F9C */ lw     $t4, 0x0($s0)
/* 2FA0 */ addiu  $a0, $zero, 0x20D
/* 2FA4 */ swc1   $f8, 0x94($t4)
/* 2FA8 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 2FAC */ sw     $a3, 0xE8($sp)
/* 2FB0 */ jalr   $t9
/* 2FB4 */ nop
/* 2FB8 */ lw     $t8, 0x0($s0)
/* 2FBC */ lw     $gp, 0x18($sp)
/* 2FC0 */ addiu  $a0, $zero, 0x20C
/* 2FC4 */ sw     $v0, 0x8($t8)
/* 2FC8 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 2FCC */ jalr   $t9
/* 2FD0 */ nop
/* 2FD4 */ lw     $t7, 0x0($s0)
/* 2FD8 */ lw     $gp, 0x18($sp)
/* 2FDC */ addiu  $a0, $zero, 0x20E
/* 2FE0 */ sw     $v0, 0xC($t7)
/* 2FE4 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 2FE8 */ jalr   $t9
/* 2FEC */ nop
/* 2FF0 */ lw     $t5, 0x0($s0)
/* 2FF4 */ lw     $gp, 0x18($sp)
/* 2FF8 */ addiu  $a0, $zero, 0x20F
/* 2FFC */ sw     $v0, 0x10($t5)
/* 3000 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 3004 */ jalr   $t9
/* 3008 */ nop
/* 300C */ lw     $t6, 0x0($s0)
/* 3010 */ lw     $a3, 0xE8($sp)
/* 3014 */ lw     $gp, 0x18($sp)
/* 3018 */ sw     $v0, 0x14($t6)
/* 301C */ lhu    $t2, 0x2E($a3)
/* 3020 */ lw     $t3, 0x0($s0)
/* 3024 */ addiu  $t9, $t2, 0x210
/* 3028 */ sw     $t9, 0xEC($t3)
/* 302C */ lhu    $t4, 0x30($a3)
/* 3030 */ lw     $t7, 0x0($s0)
/* 3034 */ addiu  $t8, $t4, 0x210
/* 3038 */ sw     $t8, 0xF0($t7)
/* 303C */ lhu    $t5, 0x32($a3)
/* 3040 */ lw     $t2, 0x0($s0)
/* 3044 */ addiu  $t6, $t5, 0x210
/* 3048 */ sw     $t6, 0xF4($t2)
/* 304C */ lhu    $t9, 0x34($a3)
/* 3050 */ lw     $t4, 0x0($s0)
/* 3054 */ addiu  $t3, $t9, 0x210
/* 3058 */ sw     $t3, 0xF8($t4)
/* 305C */ lhu    $t8, 0x3E($a3)
/* 3060 */ lw     $t5, 0x0($s0)
/* 3064 */ addiu  $t7, $t8, 0x210
/* 3068 */ sw     $t7, 0xFC($t5)
/* 306C */ lhu    $t6, 0x40($a3)
/* 3070 */ lw     $t9, 0x0($s0)
/* 3074 */ addiu  $t2, $t6, 0x210
/* 3078 */ sw     $t2, 0x100($t9)
/* 307C */ lhu    $t3, 0x42($a3)
/* 3080 */ lw     $t8, 0x0($s0)
/* 3084 */ addiu  $t4, $t3, 0x210
/* 3088 */ sw     $t4, 0x104($t8)
/* 308C */ lhu    $t7, 0x44($a3)
/* 3090 */ lw     $t6, 0x0($s0)
/* 3094 */ addiu  $t5, $t7, 0x210
/* 3098 */ sw     $t5, 0x108($t6)
/* 309C */ lw     $t9, GOT_func_8003CD7C($gp)
/* 30A0 */ lw     $t2, 0x0($s0)
/* 30A4 */ jalr   $t9
/* 30A8 */ lw     $a0, 0xEC($t2)
/* 30AC */ lw     $t9, 0x0($s0)
/* 30B0 */ lw     $gp, 0x18($sp)
/* 30B4 */ sw     $v0, 0x18($t9)
/* 30B8 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 30BC */ lw     $t3, 0x0($s0)
/* 30C0 */ jalr   $t9
/* 30C4 */ lw     $a0, 0xF0($t3)
/* 30C8 */ lw     $t4, 0x0($s0)
/* 30CC */ lw     $gp, 0x18($sp)
/* 30D0 */ addiu  $t7, $zero, -0x1
/* 30D4 */ sw     $v0, 0x1C($t4)
/* 30D8 */ lw     $t8, 0x0($s0)
/* 30DC */ lw     $at, GOT_data($gp)
/* 30E0 */ sw     $zero, 0x10C($t8)
/* 30E4 */ sw     $t7, %lo(data_30)($at)
.L30E8:
/* 30E8 */ lw     $ra, 0x1C($sp)
/* 30EC */ lw     $s0, 0x14($sp)
/* 30F0 */ addiu  $sp, $sp, 0xE8
/* 30F4 */ jr     $ra
/* 30F8 */ nop

# Frees the sky record and its textures.
glabel newdayFree
/* 30FC */ lui    $gp, 0x0
/* 3100 */ ori    $gp, $gp, 0x0
/* 3104 */ nop
/* 3108 */ addiu  $sp, $sp, -0x20
/* 310C */ sw     $ra, 0x1C($sp)
/* 3110 */ sw     $gp, 0x18($sp)
/* 3114 */ lw     $a0, GOT_bss($gp)
/* 3118 */ lw     $a0, %lo(bss_30)($a0)
/* 311C */ beql   $a0, $zero, .L3288
/* 3120 */ lw     $ra, 0x1C($sp)
/* 3124 */ beql   $a0, $zero, .L3288
/* 3128 */ lw     $ra, 0x1C($sp)
/* 312C */ lw     $a1, 0x8($a0)
/* 3130 */ beql   $a1, $zero, .L3158
/* 3134 */ lw     $a1, 0xC($a0)
/* 3138 */ lw     $t9, GOT_texFree($gp)
/* 313C */ or     $a0, $a1, $zero
/* 3140 */ jalr   $t9
/* 3144 */ nop
/* 3148 */ lw     $gp, 0x18($sp)
/* 314C */ lw     $a0, GOT_bss($gp)
/* 3150 */ lw     $a0, %lo(bss_30)($a0)
/* 3154 */ lw     $a1, 0xC($a0)
.L3158:
/* 3158 */ beql   $a1, $zero, .L3180
/* 315C */ lw     $a1, 0x10($a0)
/* 3160 */ lw     $t9, GOT_texFree($gp)
/* 3164 */ or     $a0, $a1, $zero
/* 3168 */ jalr   $t9
/* 316C */ nop
/* 3170 */ lw     $gp, 0x18($sp)
/* 3174 */ lw     $a0, GOT_bss($gp)
/* 3178 */ lw     $a0, %lo(bss_30)($a0)
/* 317C */ lw     $a1, 0x10($a0)
.L3180:
/* 3180 */ beql   $a1, $zero, .L31A8
/* 3184 */ lw     $a1, 0x14($a0)
/* 3188 */ lw     $t9, GOT_texFree($gp)
/* 318C */ or     $a0, $a1, $zero
/* 3190 */ jalr   $t9
/* 3194 */ nop
/* 3198 */ lw     $gp, 0x18($sp)
/* 319C */ lw     $a0, GOT_bss($gp)
/* 31A0 */ lw     $a0, %lo(bss_30)($a0)
/* 31A4 */ lw     $a1, 0x14($a0)
.L31A8:
/* 31A8 */ beql   $a1, $zero, .L31D0
/* 31AC */ lw     $a1, 0x18($a0)
/* 31B0 */ lw     $t9, GOT_texFree($gp)
/* 31B4 */ or     $a0, $a1, $zero
/* 31B8 */ jalr   $t9
/* 31BC */ nop
/* 31C0 */ lw     $gp, 0x18($sp)
/* 31C4 */ lw     $a0, GOT_bss($gp)
/* 31C8 */ lw     $a0, %lo(bss_30)($a0)
/* 31CC */ lw     $a1, 0x18($a0)
.L31D0:
/* 31D0 */ beql   $a1, $zero, .L31F8
/* 31D4 */ lw     $a1, 0x1C($a0)
/* 31D8 */ lw     $t9, GOT_texFree($gp)
/* 31DC */ or     $a0, $a1, $zero
/* 31E0 */ jalr   $t9
/* 31E4 */ nop
/* 31E8 */ lw     $gp, 0x18($sp)
/* 31EC */ lw     $a0, GOT_bss($gp)
/* 31F0 */ lw     $a0, %lo(bss_30)($a0)
/* 31F4 */ lw     $a1, 0x1C($a0)
.L31F8:
/* 31F8 */ beql   $a1, $zero, .L3220
/* 31FC */ lw     $a1, 0x0($a0)
/* 3200 */ lw     $t9, GOT_texFree($gp)
/* 3204 */ or     $a0, $a1, $zero
/* 3208 */ jalr   $t9
/* 320C */ nop
/* 3210 */ lw     $gp, 0x18($sp)
/* 3214 */ lw     $a0, GOT_bss($gp)
/* 3218 */ lw     $a0, %lo(bss_30)($a0)
/* 321C */ lw     $a1, 0x0($a0)
.L3220:
/* 3220 */ beql   $a1, $zero, .L3248
/* 3224 */ lw     $a1, 0x4($a0)
/* 3228 */ lw     $t9, GOT_mmFree($gp)
/* 322C */ or     $a0, $a1, $zero
/* 3230 */ jalr   $t9
/* 3234 */ nop
/* 3238 */ lw     $gp, 0x18($sp)
/* 323C */ lw     $a0, GOT_bss($gp)
/* 3240 */ lw     $a0, %lo(bss_30)($a0)
/* 3244 */ lw     $a1, 0x4($a0)
.L3248:
/* 3248 */ beqz   $a1, .L326C
/* 324C */ nop
/* 3250 */ lw     $t9, GOT_mmFree($gp)
/* 3254 */ or     $a0, $a1, $zero
/* 3258 */ jalr   $t9
/* 325C */ nop
/* 3260 */ lw     $gp, 0x18($sp)
/* 3264 */ lw     $a0, GOT_bss($gp)
/* 3268 */ lw     $a0, %lo(bss_30)($a0)
.L326C:
/* 326C */ lw     $t9, GOT_mmFree($gp)
/* 3270 */ jalr   $t9
/* 3274 */ nop
/* 3278 */ lw     $gp, 0x18($sp)
/* 327C */ lw     $at, GOT_bss($gp)
/* 3280 */ sw     $zero, %lo(bss_30)($at)
/* 3284 */ lw     $ra, 0x1C($sp)
.L3288:
/* 3288 */ addiu  $sp, $sp, 0x20
/* 328C */ jr     $ra
/* 3290 */ nop

# Moves sun and moon along the sky and draws them with their glow.
glabel newdayDrawSunMoon
/* 3294 */ lui    $gp, 0x0
/* 3298 */ ori    $gp, $gp, 0x0
/* 329C */ nop
/* 32A0 */ addiu  $sp, $sp, -0xF0
/* 32A4 */ sw     $s1, 0x2C($sp)
/* 32A8 */ or     $s1, $a0, $zero
/* 32AC */ sw     $ra, 0x34($sp)
/* 32B0 */ sw     $gp, 0x30($sp)
/* 32B4 */ sw     $s0, 0x28($sp)
/* 32B8 */ sw     $a1, 0xF4($sp)
/* 32BC */ lw     $t9, GOT_camGetView($gp)
/* 32C0 */ jalr   $t9
/* 32C4 */ nop
/* 32C8 */ lw     $gp, 0x30($sp)
/* 32CC */ lui    $at, 0x3F80
/* 32D0 */ mtc1   $at, $f0
/* 32D4 */ lw     $t7, GOT_data($gp)
/* 32D8 */ sw     $v0, 0xB4($sp)
/* 32DC */ addiu  $t6, $sp, 0x90
/* 32E0 */ addiu  $t7, $t7, %lo(data_27C)
/* 32E4 */ lw     $at, 0x0($t7)
/* 32E8 */ lw     $t0, 0x4($t7)
/* 32EC */ lw     $t2, GOT_data($gp)
/* 32F0 */ sw     $at, 0x0($t6)
/* 32F4 */ lw     $at, 0x8($t7)
/* 32F8 */ sw     $t0, 0x4($t6)
/* 32FC */ addiu  $t2, $t2, %lo(data_288)
/* 3300 */ sw     $at, 0x8($t6)
/* 3304 */ lw     $at, 0x0($t2)
/* 3308 */ addiu  $t1, $sp, 0x84
/* 330C */ lw     $t5, 0x4($t2)
/* 3310 */ sw     $at, 0x0($t1)
/* 3314 */ lw     $at, 0x8($t2)
/* 3318 */ sw     $t5, 0x4($t1)
/* 331C */ mtc1   $zero, $f16
/* 3320 */ sw     $at, 0x8($t1)
/* 3324 */ lw     $t9, GOT_gDLL_newday($gp)
/* 3328 */ sw     $zero, 0x68($sp)
/* 332C */ sh     $zero, 0xD4($sp)
/* 3330 */ lw     $t9, 0x0($t9)
/* 3334 */ sh     $zero, 0xD2($sp)
/* 3338 */ sh     $zero, 0xD0($sp)
/* 333C */ sh     $zero, 0xBC($sp)
/* 3340 */ sh     $zero, 0xBA($sp)
/* 3344 */ sh     $zero, 0xB8($sp)
/* 3348 */ swc1   $f0, 0xD8($sp)
/* 334C */ swc1   $f0, 0xC0($sp)
/* 3350 */ swc1   $f16, 0xDC($sp)
/* 3354 */ swc1   $f16, 0xE0($sp)
/* 3358 */ swc1   $f16, 0xE4($sp)
/* 335C */ swc1   $f16, 0xC4($sp)
/* 3360 */ swc1   $f16, 0xC8($sp)
/* 3364 */ swc1   $f16, 0xCC($sp)
/* 3368 */ lw     $t8, 0x0($t9)
/* 336C */ addiu  $a0, $sp, 0x68
/* 3370 */ lw     $t9, 0x20($t8)  # gDLL_newday[7]
/* 3374 */ jalr   $t9
/* 3378 */ nop
/* 337C */ lw     $t6, 0xB4($sp)
/* 3380 */ lw     $gp, 0x30($sp)
/* 3384 */ beql   $t6, $zero, .L4474
/* 3388 */ lw     $ra, 0x34($sp)
/* 338C */ lw     $s0, GOT_bss($gp)
/* 3390 */ addiu  $s0, $s0, %lo(bss_30)
/* 3394 */ lw     $t7, 0x0($s0)
/* 3398 */ beql   $t7, $zero, .L4474
/* 339C */ lw     $ra, 0x34($sp)
/* 33A0 */ lw     $t9, GOT_func_800016A8($gp)
/* 33A4 */ jalr   $t9
/* 33A8 */ nop
/* 33AC */ lw     $gp, 0x30($sp)
/* 33B0 */ swc1   $f0, 0xA0($sp)
/* 33B4 */ or     $a1, $zero, $zero
/* 33B8 */ lw     $t9, GOT_camSetFar($gp)
/* 33BC */ lw     $at, GOT_ro($gp)
/* 33C0 */ jalr   $t9
/* 33C4 */ lwc1   $f12, %lo(ro_50)($at)
/* 33C8 */ lw     $gp, 0x30($sp)
/* 33CC */ mtc1   $zero, $f16
/* 33D0 */ lw     $at, GOT_data($gp)
/* 33D4 */ lwc1   $f4, %lo(data_5C)($at)
/* 33D8 */ lw     $at, GOT_ro($gp)
/* 33DC */ lwc1   $f6, %lo(ro_54)($at)
/* 33E0 */ lui    $at, 0x4761
/* 33E4 */ mtc1   $at, $f8
/* 33E8 */ sub.s  $f12, $f4, $f6
/* 33EC */ div.s  $f2, $f12, $f8
/* 33F0 */ c.lt.s $f2, $f16
/* 33F4 */ nop
/* 33F8 */ bc1fl  .L340C
/* 33FC */ lui    $at, 0x3F80
/* 3400 */ b      .L342C
/* 3404 */ mov.s  $f2, $f16
/* 3408 */ lui    $at, 0x3F80
.L340C:
/* 340C */ mtc1   $at, $f10
/* 3410 */ lui    $at, 0x3F80
/* 3414 */ c.lt.s $f10, $f2
/* 3418 */ nop
/* 341C */ bc1f   .L342C
/* 3420 */ nop
/* 3424 */ mtc1   $at, $f2
/* 3428 */ nop
.L342C:
/* 342C */ lw     $at, GOT_ro($gp)
/* 3430 */ lwc1   $f14, %lo(ro_58)($at)
/* 3434 */ c.lt.s $f2, $f14
/* 3438 */ nop
/* 343C */ bc1f   .L3480
/* 3440 */ nop
/* 3444 */ c.lt.s $f2, $f16
/* 3448 */ nop
/* 344C */ bc1f   .L3460
/* 3450 */ nop
/* 3454 */ lw     $at, GOT_data($gp)
/* 3458 */ b      .L34FC
/* 345C */ sh     $zero, %lo(data_64)($at)
.L3460:
/* 3460 */ lw     $at, GOT_ro($gp)
/* 3464 */ lwc1   $f4, %lo(ro_5C)($at)
/* 3468 */ lw     $at, GOT_data($gp)
/* 346C */ mul.s  $f6, $f2, $f4
/* 3470 */ trunc.w.s $f8, $f6
/* 3474 */ mfc1   $t4, $f8
/* 3478 */ b      .L34FC
/* 347C */ sh     $t4, %lo(data_64)($at)
.L3480:
/* 3480 */ lw     $at, GOT_ro($gp)
/* 3484 */ lwc1   $f10, %lo(ro_60)($at)
/* 3488 */ lui    $at, 0x3F80
/* 348C */ c.lt.s $f10, $f2
/* 3490 */ nop
/* 3494 */ bc1f   .L34F0
/* 3498 */ nop
/* 349C */ mtc1   $at, $f4
/* 34A0 */ nop
/* 34A4 */ c.lt.s $f4, $f2
/* 34A8 */ nop
/* 34AC */ bc1f   .L34C0
/* 34B0 */ nop
/* 34B4 */ lw     $at, GOT_data($gp)
/* 34B8 */ b      .L34FC
/* 34BC */ sh     $zero, %lo(data_64)($at)
.L34C0:
/* 34C0 */ lw     $at, GOT_ro($gp)
/* 34C4 */ lwc1   $f6, %lo(ro_64)($at)
/* 34C8 */ lw     $at, GOT_ro($gp)
/* 34CC */ sub.s  $f8, $f2, $f6
/* 34D0 */ lwc1   $f4, %lo(ro_68)($at)
/* 34D4 */ lw     $at, GOT_data($gp)
/* 34D8 */ sub.s  $f10, $f14, $f8
/* 34DC */ mul.s  $f6, $f10, $f4
/* 34E0 */ trunc.w.s $f8, $f6
/* 34E4 */ mfc1   $t1, $f8
/* 34E8 */ b      .L34FC
/* 34EC */ sh     $t1, %lo(data_64)($at)
.L34F0:
/* 34F0 */ lw     $at, GOT_data($gp)
/* 34F4 */ addiu  $t2, $zero, 0xFF
/* 34F8 */ sh     $t2, %lo(data_64)($at)
.L34FC:
/* 34FC */ lw     $at, GOT_ro($gp)
/* 3500 */ lwc1   $f10, %lo(ro_6C)($at)
/* 3504 */ lui    $at, 0x46E1
/* 3508 */ mtc1   $at, $f4
/* 350C */ lui    $at, 0x3F80
/* 3510 */ mul.s  $f2, $f2, $f10
/* 3514 */ div.s  $f0, $f12, $f4
/* 3518 */ mtc1   $at, $f12
/* 351C */ c.lt.s $f0, $f16
/* 3520 */ nop
/* 3524 */ bc1fl  .L3534
/* 3528 */ c.lt.s $f12, $f0
/* 352C */ mov.s  $f0, $f16
/* 3530 */ c.lt.s $f12, $f0
.L3534:
/* 3534 */ nop
/* 3538 */ bc1f   .L3548
/* 353C */ nop
/* 3540 */ sub.s  $f6, $f0, $f12
/* 3544 */ sub.s  $f0, $f12, $f6
.L3548:
/* 3548 */ lw     $at, GOT_ro($gp)
/* 354C */ lwc1   $f18, 0x90($sp)
/* 3550 */ lwc1   $f16, 0x94($sp)
/* 3554 */ lwc1   $f14, %lo(ro_70)($at)
/* 3558 */ add.s  $f18, $f18, $f18
/* 355C */ lwc1   $f10, 0x98($sp)
/* 3560 */ mul.s  $f14, $f14, $f0
/* 3564 */ add.s  $f16, $f16, $f16
/* 3568 */ lw     $t5, 0x0($s0)
/* 356C */ lw     $t9, GOT_vec3fRotate($gp)
/* 3570 */ swc1   $f18, 0xA4($sp)
/* 3574 */ add.s  $f10, $f10, $f10
/* 3578 */ swc1   $f16, 0xA8($sp)
/* 357C */ addiu  $a0, $sp, 0xD0
/* 3580 */ trunc.w.s $f16, $f2
/* 3584 */ swc1   $f10, 0xAC($sp)
/* 3588 */ lwc1   $f10, 0x40($t5)
/* 358C */ sub.s  $f0, $f12, $f14
/* 3590 */ mfc1   $v0, $f16
/* 3594 */ swc1   $f10, 0x80($sp)
/* 3598 */ addiu  $a1, $sp, 0xA4
/* 359C */ sh     $v0, 0xD0($sp)
/* 35A0 */ sw     $v0, 0x4C($sp)
/* 35A4 */ jalr   $t9
/* 35A8 */ swc1   $f0, 0x74($sp)
/* 35AC */ lwc1   $f6, 0x80($sp)
/* 35B0 */ lw     $gp, 0x30($sp)
/* 35B4 */ lui    $at, 0x3F80
/* 35B8 */ trunc.w.s $f8, $f6
/* 35BC */ lw     $t9, GOT_vec3fRotate($gp)
/* 35C0 */ mtc1   $at, $f4
/* 35C4 */ sh     $zero, 0xD2($sp)
/* 35C8 */ mfc1   $v0, $f8
/* 35CC */ sh     $zero, 0xD0($sp)
/* 35D0 */ addiu  $a0, $sp, 0xD0
/* 35D4 */ addiu  $a1, $sp, 0xA4
/* 35D8 */ swc1   $f4, 0xD8($sp)
/* 35DC */ sh     $v0, 0xD4($sp)
/* 35E0 */ jalr   $t9
/* 35E4 */ sw     $v0, 0x48($sp)
/* 35E8 */ lw     $gp, 0x30($sp)
/* 35EC */ lwc1   $f10, 0xA4($sp)
/* 35F0 */ lwc1   $f8, 0xA4($sp)
/* 35F4 */ lw     $v0, GOT_data($gp)
/* 35F8 */ lwc1   $f4, 0xA8($sp)
/* 35FC */ lwc1   $f6, 0xAC($sp)
/* 3600 */ addiu  $v0, $v0, %lo(data_18)
/* 3604 */ swc1   $f10, 0x0($v0)
/* 3608 */ trunc.w.s $f10, $f8
/* 360C */ swc1   $f4, 0x4($v0)
/* 3610 */ swc1   $f6, 0x8($v0)
/* 3614 */ lw     $v1, 0xB4($sp)
/* 3618 */ mfc1   $t7, $f10
/* 361C */ lw     $at, GOT_ro($gp)
/* 3620 */ lwc1   $f8, 0x44($v1)
/* 3624 */ sll    $t0, $t7, 16
/* 3628 */ sra    $t4, $t0, 16
/* 362C */ mtc1   $t4, $f4
/* 3630 */ lwc1   $f0, 0x74($sp)
/* 3634 */ lui    $t4, 0x1
/* 3638 */ cvt.s.w $f6, $f4
/* 363C */ lwc1   $f4, 0xA8($sp)
/* 3640 */ add.s  $f10, $f6, $f8
/* 3644 */ trunc.w.s $f6, $f4
/* 3648 */ swc1   $f10, 0xDC($sp)
/* 364C */ lwc1   $f4, 0x48($v1)
/* 3650 */ mfc1   $t1, $f6
/* 3654 */ nop
/* 3658 */ sll    $t2, $t1, 16
/* 365C */ sra    $t5, $t2, 16
/* 3660 */ mtc1   $t5, $f8
/* 3664 */ nop
/* 3668 */ cvt.s.w $f10, $f8
/* 366C */ lwc1   $f8, 0xAC($sp)
/* 3670 */ add.s  $f6, $f10, $f4
/* 3674 */ trunc.w.s $f10, $f8
/* 3678 */ swc1   $f6, 0xE0($sp)
/* 367C */ lwc1   $f8, 0x4C($v1)
/* 3680 */ sh     $zero, 0xD4($sp)
/* 3684 */ mfc1   $t9, $f10
/* 3688 */ nop
/* 368C */ sll    $t6, $t9, 16
/* 3690 */ sra    $t7, $t6, 16
/* 3694 */ mtc1   $t7, $f4
/* 3698 */ lw     $t9, GOT_func_80041E68($gp)
/* 369C */ cvt.s.w $f6, $f4
/* 36A0 */ lwc1   $f4, %lo(ro_74)($at)
/* 36A4 */ mul.s  $f2, $f4, $f0
/* 36A8 */ add.s  $f10, $f6, $f8
/* 36AC */ swc1   $f10, 0xE4($sp)
/* 36B0 */ swc1   $f2, 0xD8($sp)
/* 36B4 */ lh     $t0, 0x0($v1)
/* 36B8 */ subu   $t3, $t4, $t0
/* 36BC */ sh     $t3, 0xD0($sp)
/* 36C0 */ lh     $t1, 0x2($v1)
/* 36C4 */ swc1   $f2, 0x44($sp)
/* 36C8 */ jalr   $t9
/* 36CC */ sh     $t1, 0xD2($sp)
/* 36D0 */ mtc1   $zero, $f16
/* 36D4 */ beqz   $v0, .L3700
/* 36D8 */ lw     $gp, 0x30($sp)
/* 36DC */ lw     $t9, GOT_text($gp)
/* 36E0 */ lwc1   $f12, 0xDC($sp)
/* 36E4 */ lwc1   $f14, 0xE0($sp)
/* 36E8 */ addiu  $t9, $t9, %lo(newdayUpdateGlare)
/* 36EC */ jalr   $t9
/* 36F0 */ lw     $a2, 0xE4($sp)
/* 36F4 */ mtc1   $zero, $f16
/* 36F8 */ b      .L372C
/* 36FC */ lw     $gp, 0x30($sp)
.L3700:
/* 3700 */ lw     $a0, GOT_data($gp)
/* 3704 */ lw     $a0, %lo(data_C0)($a0)
/* 3708 */ beqz   $a0, .L372C
/* 370C */ nop
/* 3710 */ lw     $t9, GOT_objDelete($gp)
/* 3714 */ jalr   $t9
/* 3718 */ nop
/* 371C */ lw     $gp, 0x30($sp)
/* 3720 */ mtc1   $zero, $f16
/* 3724 */ lw     $at, GOT_data($gp)
/* 3728 */ sw     $zero, %lo(data_C0)($at)
.L372C:
/* 372C */ lw     $at, GOT_data($gp)
/* 3730 */ lwc1   $f12, %lo(data_5C)($at)
/* 3734 */ lw     $at, GOT_ro($gp)
/* 3738 */ lwc1   $f6, %lo(ro_78)($at)
/* 373C */ c.le.s $f6, $f12
/* 3740 */ nop
/* 3744 */ bc1f   .L375C
/* 3748 */ nop
/* 374C */ lw     $at, GOT_ro($gp)
/* 3750 */ lwc1   $f8, %lo(ro_7C)($at)
/* 3754 */ b      .L3768
/* 3758 */ sub.s  $f12, $f12, $f8
.L375C:
/* 375C */ lw     $at, GOT_ro($gp)
/* 3760 */ lwc1   $f10, %lo(ro_80)($at)
/* 3764 */ add.s  $f12, $f12, $f10
.L3768:
/* 3768 */ lui    $at, 0x46E1
/* 376C */ mtc1   $at, $f4
/* 3770 */ nop
/* 3774 */ div.s  $f0, $f12, $f4
/* 3778 */ c.lt.s $f0, $f16
/* 377C */ mov.s  $f2, $f0
/* 3780 */ bc1fl  .L3794
/* 3784 */ lui    $at, 0x3F80
/* 3788 */ b      .L37B4
/* 378C */ mov.s  $f2, $f16
/* 3790 */ lui    $at, 0x3F80
.L3794:
/* 3794 */ mtc1   $at, $f6
/* 3798 */ lui    $at, 0x3F80
/* 379C */ c.lt.s $f6, $f0
/* 37A0 */ nop
/* 37A4 */ bc1f   .L37B4
/* 37A8 */ nop
/* 37AC */ mtc1   $at, $f2
/* 37B0 */ nop
.L37B4:
/* 37B4 */ lw     $at, GOT_ro($gp)
/* 37B8 */ lwc1   $f14, %lo(ro_84)($at)
/* 37BC */ c.lt.s $f2, $f14
/* 37C0 */ nop
/* 37C4 */ bc1f   .L3808
/* 37C8 */ nop
/* 37CC */ c.lt.s $f2, $f16
/* 37D0 */ nop
/* 37D4 */ bc1f   .L37E8
/* 37D8 */ nop
/* 37DC */ lw     $at, GOT_data($gp)
/* 37E0 */ b      .L387C
/* 37E4 */ sh     $zero, %lo(data_68)($at)
.L37E8:
/* 37E8 */ lw     $at, GOT_ro($gp)
/* 37EC */ lwc1   $f8, %lo(ro_88)($at)
/* 37F0 */ lw     $at, GOT_data($gp)
/* 37F4 */ mul.s  $f10, $f2, $f8
/* 37F8 */ trunc.w.s $f4, $f10
/* 37FC */ mfc1   $t5, $f4
/* 3800 */ b      .L387C
/* 3804 */ sh     $t5, %lo(data_68)($at)
.L3808:
/* 3808 */ lw     $at, GOT_ro($gp)
/* 380C */ lwc1   $f0, %lo(ro_8C)($at)
/* 3810 */ lui    $at, 0x3F80
/* 3814 */ c.lt.s $f0, $f2
/* 3818 */ nop
/* 381C */ bc1f   .L3870
/* 3820 */ nop
/* 3824 */ mtc1   $at, $f6
/* 3828 */ nop
/* 382C */ c.lt.s $f6, $f2
/* 3830 */ nop
/* 3834 */ bc1fl  .L384C
/* 3838 */ sub.s  $f8, $f2, $f0
/* 383C */ lw     $at, GOT_data($gp)
/* 3840 */ b      .L387C
/* 3844 */ sh     $zero, %lo(data_68)($at)
/* 3848 */ sub.s  $f8, $f2, $f0
.L384C:
/* 384C */ lw     $at, GOT_ro($gp)
/* 3850 */ sub.s  $f10, $f14, $f8
/* 3854 */ lwc1   $f4, %lo(ro_90)($at)
/* 3858 */ lw     $at, GOT_data($gp)
/* 385C */ mul.s  $f6, $f10, $f4
/* 3860 */ trunc.w.s $f8, $f6
/* 3864 */ mfc1   $t9, $f8
/* 3868 */ b      .L387C
/* 386C */ sh     $t9, %lo(data_68)($at)
.L3870:
/* 3870 */ lw     $at, GOT_data($gp)
/* 3874 */ addiu  $t6, $zero, 0xFF
/* 3878 */ sh     $t6, %lo(data_68)($at)
.L387C:
/* 387C */ lw     $at, GOT_ro($gp)
/* 3880 */ lwc1   $f10, %lo(ro_94)($at)
/* 3884 */ lui    $at, 0x4661
/* 3888 */ mtc1   $at, $f4
/* 388C */ mul.s  $f2, $f2, $f10
/* 3890 */ lui    $at, 0x3F80
/* 3894 */ div.s  $f18, $f12, $f4
/* 3898 */ c.lt.s $f18, $f16
/* 389C */ nop
/* 38A0 */ bc1fl  .L38B0
/* 38A4 */ mtc1   $at, $f16
/* 38A8 */ mov.s  $f18, $f16
/* 38AC */ mtc1   $at, $f16
.L38B0:
/* 38B0 */ nop
/* 38B4 */ c.lt.s $f16, $f18
/* 38B8 */ nop
/* 38BC */ bc1f   .L38CC
/* 38C0 */ nop
/* 38C4 */ sub.s  $f6, $f18, $f16
/* 38C8 */ sub.s  $f18, $f16, $f6
.L38CC:
/* 38CC */ lw     $at, GOT_ro($gp)
/* 38D0 */ lwc1   $f14, 0x84($sp)
/* 38D4 */ lwc1   $f12, 0x88($sp)
/* 38D8 */ lwc1   $f10, %lo(ro_98)($at)
/* 38DC */ add.s  $f14, $f14, $f14
/* 38E0 */ lwc1   $f8, 0x8C($sp)
/* 38E4 */ mul.s  $f10, $f10, $f18
/* 38E8 */ trunc.w.s $f6, $f2
/* 38EC */ lw     $t9, GOT_vec3fRotate($gp)
/* 38F0 */ swc1   $f14, 0xA4($sp)
/* 38F4 */ addiu  $a0, $sp, 0xB8
/* 38F8 */ add.s  $f12, $f12, $f12
/* 38FC */ mfc1   $v0, $f6
/* 3900 */ addiu  $a1, $sp, 0xA4
/* 3904 */ sub.s  $f18, $f16, $f10
/* 3908 */ swc1   $f12, 0xA8($sp)
/* 390C */ sh     $v0, 0xB8($sp)
/* 3910 */ add.s  $f8, $f8, $f8
/* 3914 */ sw     $v0, 0x40($sp)
/* 3918 */ swc1   $f18, 0x70($sp)
/* 391C */ jalr   $t9
/* 3920 */ swc1   $f8, 0xAC($sp)
/* 3924 */ lw     $gp, 0x30($sp)
/* 3928 */ lui    $at, 0x3F80
/* 392C */ mtc1   $at, $f4
/* 3930 */ lw     $t9, GOT_vec3fRotate($gp)
/* 3934 */ lw     $t4, 0x48($sp)
/* 3938 */ sh     $zero, 0xBA($sp)
/* 393C */ sh     $zero, 0xB8($sp)
/* 3940 */ addiu  $a0, $sp, 0xB8
/* 3944 */ addiu  $a1, $sp, 0xA4
/* 3948 */ swc1   $f4, 0xC0($sp)
/* 394C */ jalr   $t9
/* 3950 */ sh     $t4, 0xBC($sp)
/* 3954 */ lw     $gp, 0x30($sp)
/* 3958 */ lwc1   $f6, 0xA4($sp)
/* 395C */ lwc1   $f4, 0xA4($sp)
/* 3960 */ lw     $v1, GOT_data($gp)
/* 3964 */ lwc1   $f8, 0xA8($sp)
/* 3968 */ lwc1   $f10, 0xAC($sp)
/* 396C */ addiu  $v1, $v1, %lo(data_24)
/* 3970 */ swc1   $f6, 0x0($v1)
/* 3974 */ trunc.w.s $f6, $f4
/* 3978 */ swc1   $f8, 0x4($v1)
/* 397C */ swc1   $f10, 0x8($v1)
/* 3980 */ lw     $a0, 0xB4($sp)
/* 3984 */ mfc1   $t3, $f6
/* 3988 */ lw     $at, GOT_ro($gp)
/* 398C */ lwc1   $f4, 0x44($a0)
/* 3990 */ sll    $t1, $t3, 16
/* 3994 */ sra    $t2, $t1, 16
/* 3998 */ mtc1   $t2, $f8
/* 399C */ lwc1   $f14, 0x70($sp)
/* 39A0 */ lui    $t2, 0x1
/* 39A4 */ cvt.s.w $f10, $f8
/* 39A8 */ lwc1   $f8, 0xA8($sp)
/* 39AC */ addiu  $v1, $zero, 0xFF
/* 39B0 */ or     $v0, $zero, $zero
/* 39B4 */ add.s  $f6, $f10, $f4
/* 39B8 */ trunc.w.s $f10, $f8
/* 39BC */ swc1   $f6, 0xC4($sp)
/* 39C0 */ lwc1   $f8, 0x48($a0)
/* 39C4 */ mfc1   $t8, $f10
/* 39C8 */ nop
/* 39CC */ sll    $t9, $t8, 16
/* 39D0 */ sra    $t6, $t9, 16
/* 39D4 */ mtc1   $t6, $f4
/* 39D8 */ nop
/* 39DC */ cvt.s.w $f6, $f4
/* 39E0 */ lwc1   $f4, 0xAC($sp)
/* 39E4 */ add.s  $f10, $f6, $f8
/* 39E8 */ trunc.w.s $f6, $f4
/* 39EC */ swc1   $f10, 0xC8($sp)
/* 39F0 */ lwc1   $f4, 0x4C($a0)
/* 39F4 */ sh     $zero, 0xBC($sp)
/* 39F8 */ mfc1   $t4, $f6
/* 39FC */ nop
/* 3A00 */ sll    $t0, $t4, 16
/* 3A04 */ sra    $t3, $t0, 16
/* 3A08 */ mtc1   $t3, $f8
/* 3A0C */ nop
/* 3A10 */ cvt.s.w $f10, $f8
/* 3A14 */ lwc1   $f8, %lo(ro_9C)($at)
/* 3A18 */ add.s  $f6, $f10, $f4
/* 3A1C */ mul.s  $f10, $f8, $f14
/* 3A20 */ swc1   $f6, 0xCC($sp)
/* 3A24 */ swc1   $f10, 0xC0($sp)
/* 3A28 */ lh     $t1, 0x0($a0)
/* 3A2C */ subu   $t5, $t2, $t1
/* 3A30 */ sh     $t5, 0xB8($sp)
/* 3A34 */ lh     $t8, 0x2($a0)
/* 3A38 */ sh     $t8, 0xBA($sp)
.L3A3C:
/* 3A3C */ lw     $t9, 0x0($s0)
/* 3A40 */ lw     $t6, 0x4($t9)
/* 3A44 */ addu   $t7, $t6, $v0
/* 3A48 */ sb     $v1, 0xC($t7)
/* 3A4C */ lw     $t4, 0x0($s0)
/* 3A50 */ lw     $t0, 0x4($t4)
/* 3A54 */ addu   $t3, $t0, $v0
/* 3A58 */ sb     $v1, 0xD($t3)
/* 3A5C */ lw     $t2, 0x0($s0)
/* 3A60 */ lw     $t1, 0x4($t2)
/* 3A64 */ addu   $t5, $t1, $v0
/* 3A68 */ sb     $v1, 0xE($t5)
/* 3A6C */ lw     $t8, 0x0($s0)
/* 3A70 */ lw     $t9, 0x4($t8)
/* 3A74 */ addu   $t6, $t9, $v0
/* 3A78 */ addiu  $v0, $v0, 0x10
/* 3A7C */ slti   $at, $v0, 0x50
/* 3A80 */ bnez   $at, .L3A3C
/* 3A84 */ sb     $v1, 0xF($t6)
/* 3A88 */ addiu  $v0, $zero, 0x50
.L3A8C:
/* 3A8C */ lw     $t7, 0x0($s0)
/* 3A90 */ lw     $t4, 0x4($t7)
/* 3A94 */ addu   $t0, $t4, $v0
/* 3A98 */ sb     $v1, 0xC($t0)
/* 3A9C */ lw     $t3, 0x0($s0)
/* 3AA0 */ lw     $t2, 0x4($t3)
/* 3AA4 */ addu   $t1, $t2, $v0
/* 3AA8 */ sb     $v1, 0xD($t1)
/* 3AAC */ lw     $t5, 0x0($s0)
/* 3AB0 */ lw     $t8, 0x4($t5)
/* 3AB4 */ addu   $t9, $t8, $v0
/* 3AB8 */ sb     $v1, 0xE($t9)
/* 3ABC */ lw     $t6, 0x0($s0)
/* 3AC0 */ lw     $t7, 0x4($t6)
/* 3AC4 */ addu   $t4, $t7, $v0
/* 3AC8 */ addiu  $v0, $v0, 0x10
/* 3ACC */ slti   $at, $v0, 0xA0
/* 3AD0 */ bnez   $at, .L3A8C
/* 3AD4 */ sb     $v1, 0xF($t4)
/* 3AD8 */ lui    $at, 0x3F80
/* 3ADC */ mtc1   $at, $f4
/* 3AE0 */ lui    $at, 0x42C8
/* 3AE4 */ mtc1   $at, $f6
/* 3AE8 */ sub.s  $f12, $f4, $f14
/* 3AEC */ lui    $at, 0x431B
/* 3AF0 */ mtc1   $at, $f10
/* 3AF4 */ addiu  $a1, $zero, 0x1
/* 3AF8 */ mul.s  $f8, $f12, $f6
/* 3AFC */ addiu  $v0, $zero, 0xA0
/* 3B00 */ add.s  $f4, $f8, $f10
/* 3B04 */ cfc1   $t0, $31
/* 3B08 */ ctc1   $a1, $31
/* 3B0C */ nop
/* 3B10 */ cvt.w.s $f6, $f4
/* 3B14 */ cfc1   $a1, $31
/* 3B18 */ nop
/* 3B1C */ andi   $a1, $a1, 0x78
/* 3B20 */ beqz   $a1, .L3B6C
/* 3B24 */ lui    $at, 0x4F00
/* 3B28 */ mtc1   $at, $f6
/* 3B2C */ addiu  $a1, $zero, 0x1
/* 3B30 */ sub.s  $f6, $f4, $f6
/* 3B34 */ ctc1   $a1, $31
/* 3B38 */ nop
/* 3B3C */ cvt.w.s $f6, $f6
/* 3B40 */ cfc1   $a1, $31
/* 3B44 */ nop
/* 3B48 */ andi   $a1, $a1, 0x78
/* 3B4C */ bnez   $a1, .L3B64
/* 3B50 */ nop
/* 3B54 */ mfc1   $a1, $f6
/* 3B58 */ lui    $at, 0x8000
/* 3B5C */ b      .L3B7C
/* 3B60 */ or     $a1, $a1, $at
.L3B64:
/* 3B64 */ b      .L3B7C
/* 3B68 */ addiu  $a1, $zero, -0x1
.L3B6C:
/* 3B6C */ mfc1   $a1, $f6
/* 3B70 */ nop
/* 3B74 */ bltz   $a1, .L3B64
/* 3B78 */ nop
.L3B7C:
/* 3B7C */ lui    $at, 0x42D2
/* 3B80 */ mtc1   $at, $f2
/* 3B84 */ lui    $at, 0x4316
/* 3B88 */ ctc1   $t0, $31
/* 3B8C */ mtc1   $at, $f0
/* 3B90 */ nop
.L3B94:
/* 3B94 */ bnez   $v0, .L3BD0
/* 3B98 */ nop
/* 3B9C */ lw     $t3, 0x0($s0)
/* 3BA0 */ lw     $t2, 0x4($t3)
/* 3BA4 */ addu   $t1, $t2, $v0
/* 3BA8 */ sb     $v1, 0xC($t1)
/* 3BAC */ lw     $t5, 0x0($s0)
/* 3BB0 */ lw     $t8, 0x4($t5)
/* 3BB4 */ addu   $t9, $t8, $v0
/* 3BB8 */ sb     $v1, 0xD($t9)
/* 3BBC */ lw     $t6, 0x0($s0)
/* 3BC0 */ lw     $t7, 0x4($t6)
/* 3BC4 */ addu   $t4, $t7, $v0
/* 3BC8 */ b      .L3C88
/* 3BCC */ sb     $v1, 0xE($t4)
.L3BD0:
/* 3BD0 */ mul.s  $f8, $f12, $f0
/* 3BD4 */ lw     $t0, 0x0($s0)
/* 3BD8 */ addiu  $t6, $zero, 0x1
/* 3BDC */ lui    $at, 0x4F00
/* 3BE0 */ lw     $t3, 0x4($t0)
/* 3BE4 */ add.s  $f10, $f8, $f2
/* 3BE8 */ addu   $t2, $t3, $v0
/* 3BEC */ sb     $v1, 0xC($t2)
/* 3BF0 */ lw     $t1, 0x0($s0)
/* 3BF4 */ cfc1   $t9, $31
/* 3BF8 */ ctc1   $t6, $31
/* 3BFC */ lw     $t5, 0x4($t1)
/* 3C00 */ cvt.w.s $f4, $f10
/* 3C04 */ addu   $t8, $t5, $v0
/* 3C08 */ sb     $a1, 0xD($t8)
/* 3C0C */ cfc1   $t6, $31
/* 3C10 */ nop
/* 3C14 */ andi   $t6, $t6, 0x78
/* 3C18 */ beql   $t6, $zero, .L3C68
/* 3C1C */ mfc1   $t6, $f4
/* 3C20 */ mtc1   $at, $f4
/* 3C24 */ addiu  $t6, $zero, 0x1
/* 3C28 */ sub.s  $f4, $f10, $f4
/* 3C2C */ ctc1   $t6, $31
/* 3C30 */ nop
/* 3C34 */ cvt.w.s $f4, $f4
/* 3C38 */ cfc1   $t6, $31
/* 3C3C */ nop
/* 3C40 */ andi   $t6, $t6, 0x78
/* 3C44 */ bnez   $t6, .L3C5C
/* 3C48 */ nop
/* 3C4C */ mfc1   $t6, $f4
/* 3C50 */ lui    $at, 0x8000
/* 3C54 */ b      .L3C74
/* 3C58 */ or     $t6, $t6, $at
.L3C5C:
/* 3C5C */ b      .L3C74
/* 3C60 */ addiu  $t6, $zero, -0x1
/* 3C64 */ mfc1   $t6, $f4
.L3C68:
/* 3C68 */ nop
/* 3C6C */ bltz   $t6, .L3C5C
/* 3C70 */ nop
.L3C74:
/* 3C74 */ lw     $t7, 0x0($s0)
/* 3C78 */ ctc1   $t9, $31
/* 3C7C */ lw     $t4, 0x4($t7)
/* 3C80 */ addu   $t0, $t4, $v0
/* 3C84 */ sb     $t6, 0xE($t0)
.L3C88:
/* 3C88 */ lw     $t3, 0x0($s0)
/* 3C8C */ lw     $t2, 0x4($t3)
/* 3C90 */ addu   $t1, $t2, $v0
/* 3C94 */ addiu  $v0, $v0, 0x10
/* 3C98 */ slti   $at, $v0, 0xF0
/* 3C9C */ bnez   $at, .L3B94
/* 3CA0 */ sb     $v1, 0xF($t1)
/* 3CA4 */ lui    $at, 0x4248
/* 3CA8 */ mtc1   $at, $f6
/* 3CAC */ lui    $at, 0x434D
/* 3CB0 */ mtc1   $at, $f10
/* 3CB4 */ mul.s  $f8, $f12, $f6
/* 3CB8 */ addiu  $a0, $zero, 0x1
/* 3CBC */ lw     $t5, 0x0($s0)
/* 3CC0 */ lw     $t8, 0x4($t5)
/* 3CC4 */ add.s  $f4, $f8, $f10
/* 3CC8 */ sb     $v1, 0xFC($t8)
/* 3CCC */ cfc1   $t9, $31
/* 3CD0 */ ctc1   $a0, $31
/* 3CD4 */ nop
/* 3CD8 */ cvt.w.s $f6, $f4
/* 3CDC */ cfc1   $a0, $31
/* 3CE0 */ nop
/* 3CE4 */ andi   $a0, $a0, 0x78
/* 3CE8 */ beqz   $a0, .L3D34
/* 3CEC */ lui    $at, 0x4F00
/* 3CF0 */ mtc1   $at, $f6
/* 3CF4 */ addiu  $a0, $zero, 0x1
/* 3CF8 */ sub.s  $f6, $f4, $f6
/* 3CFC */ ctc1   $a0, $31
/* 3D00 */ nop
/* 3D04 */ cvt.w.s $f6, $f6
/* 3D08 */ cfc1   $a0, $31
/* 3D0C */ nop
/* 3D10 */ andi   $a0, $a0, 0x78
/* 3D14 */ bnez   $a0, .L3D2C
/* 3D18 */ nop
/* 3D1C */ mfc1   $a0, $f6
/* 3D20 */ lui    $at, 0x8000
/* 3D24 */ b      .L3D44
/* 3D28 */ or     $a0, $a0, $at
.L3D2C:
/* 3D2C */ b      .L3D44
/* 3D30 */ addiu  $a0, $zero, -0x1
.L3D34:
/* 3D34 */ mfc1   $a0, $f6
/* 3D38 */ nop
/* 3D3C */ bltz   $a0, .L3D2C
/* 3D40 */ nop
.L3D44:
/* 3D44 */ lw     $t7, 0x0($s0)
/* 3D48 */ addiu  $a2, $zero, 0x10
/* 3D4C */ sll    $v0, $a2, 4
/* 3D50 */ lw     $t4, 0x4($t7)
/* 3D54 */ ctc1   $t9, $31
/* 3D58 */ sb     $a0, 0xFD($t4)
/* 3D5C */ lw     $t6, 0x0($s0)
/* 3D60 */ lw     $t0, 0x4($t6)
/* 3D64 */ sb     $a1, 0xFE($t0)
/* 3D68 */ lw     $t3, 0x0($s0)
/* 3D6C */ lw     $t2, 0x4($t3)
/* 3D70 */ sb     $v1, 0xFF($t2)
/* 3D74 */ lw     $t1, 0x0($s0)
/* 3D78 */ lw     $t5, 0x4($t1)
/* 3D7C */ addu   $t8, $t5, $v0
/* 3D80 */ sb     $v1, 0xC($t8)
/* 3D84 */ lw     $t9, 0x0($s0)
/* 3D88 */ lw     $t7, 0x4($t9)
/* 3D8C */ addu   $t4, $t7, $v0
/* 3D90 */ sb     $a0, 0xD($t4)
/* 3D94 */ lw     $t6, 0x0($s0)
/* 3D98 */ lw     $t0, 0x4($t6)
/* 3D9C */ addu   $t3, $t0, $v0
/* 3DA0 */ sb     $a1, 0xE($t3)
/* 3DA4 */ lw     $t2, 0x0($s0)
/* 3DA8 */ lw     $t1, 0x4($t2)
/* 3DAC */ addu   $t5, $t1, $v0
/* 3DB0 */ sb     $v1, 0xF($t5)
/* 3DB4 */ lw     $t8, 0x0($s0)
/* 3DB8 */ lw     $t9, 0x4($t8)
/* 3DBC */ addu   $t7, $t9, $v0
/* 3DC0 */ sb     $v1, 0x1C($t7)
/* 3DC4 */ lw     $t4, 0x0($s0)
/* 3DC8 */ lw     $t6, 0x4($t4)
/* 3DCC */ addu   $t0, $t6, $v0
/* 3DD0 */ sb     $a0, 0x1D($t0)
/* 3DD4 */ lw     $t3, 0x0($s0)
/* 3DD8 */ lw     $t2, 0x4($t3)
/* 3DDC */ addu   $t1, $t2, $v0
/* 3DE0 */ sb     $a1, 0x1E($t1)
/* 3DE4 */ lw     $t5, 0x0($s0)
/* 3DE8 */ lw     $t8, 0x4($t5)
/* 3DEC */ addu   $t9, $t8, $v0
/* 3DF0 */ sb     $v1, 0x1F($t9)
/* 3DF4 */ lw     $t7, 0x0($s0)
/* 3DF8 */ lw     $t4, 0x4($t7)
/* 3DFC */ addu   $t6, $t4, $v0
/* 3E00 */ sb     $v1, 0x2C($t6)
/* 3E04 */ lw     $t0, 0x0($s0)
/* 3E08 */ lw     $t3, 0x4($t0)
/* 3E0C */ addu   $t2, $t3, $v0
/* 3E10 */ sb     $a0, 0x2D($t2)
/* 3E14 */ lw     $t1, 0x0($s0)
/* 3E18 */ lw     $t5, 0x4($t1)
/* 3E1C */ addu   $t8, $t5, $v0
/* 3E20 */ sb     $a1, 0x2E($t8)
/* 3E24 */ lw     $t9, 0x0($s0)
/* 3E28 */ lw     $t7, 0x4($t9)
/* 3E2C */ addu   $t4, $t7, $v0
/* 3E30 */ sb     $v1, 0x2F($t4)
/* 3E34 */ lw     $t6, 0x0($s0)
/* 3E38 */ lw     $t0, 0x4($t6)
/* 3E3C */ addu   $t3, $t0, $v0
/* 3E40 */ sb     $v1, 0x3C($t3)
/* 3E44 */ lw     $t2, 0x0($s0)
/* 3E48 */ lw     $t3, GOT_gDLL_newfog($gp)
/* 3E4C */ lw     $t1, 0x4($t2)
/* 3E50 */ addu   $t5, $t1, $v0
/* 3E54 */ sb     $a0, 0x3D($t5)
/* 3E58 */ lw     $t8, 0x0($s0)
/* 3E5C */ or     $a0, $s1, $zero
/* 3E60 */ lw     $t9, 0x4($t8)
/* 3E64 */ addu   $t7, $t9, $v0
/* 3E68 */ sb     $a1, 0x3E($t7)
/* 3E6C */ lw     $t4, 0x0($s0)
/* 3E70 */ lw     $t6, 0x4($t4)
/* 3E74 */ addu   $t0, $t6, $v0
/* 3E78 */ sb     $v1, 0x3F($t0)
/* 3E7C */ lw     $t3, 0x0($t3)
/* 3E80 */ lw     $t2, 0x0($t3)
/* 3E84 */ lw     $t9, 0x18($t2)  # gDLL_newfog[5]
/* 3E88 */ jalr   $t9
/* 3E8C */ nop
/* 3E90 */ lw     $gp, 0x30($sp)
/* 3E94 */ lw     $v0, 0x0($s1)
/* 3E98 */ lui    $t5, 0x20
/* 3E9C */ ori    $t5, $t5, 0x4
/* 3EA0 */ lui    $t1, 0xD900
/* 3EA4 */ sw     $t1, 0x0($v0)
/* 3EA8 */ sw     $t5, 0x4($v0)
/* 3EAC */ lw     $t9, GOT_dlSetGeometryMode($gp)
/* 3EB0 */ or     $a0, $s1, $zero
/* 3EB4 */ jalr   $t9
/* 3EB8 */ nop
/* 3EBC */ lw     $gp, 0x30($sp)
/* 3EC0 */ lw     $v0, 0x0($s1)
/* 3EC4 */ lui    $t8, 0xFC12
/* 3EC8 */ lui    $t7, 0xF017
/* 3ECC */ ori    $t7, $t7, 0xFE3F
/* 3ED0 */ ori    $t8, $t8, 0x186A
/* 3ED4 */ sw     $t8, 0x0($v0)
/* 3ED8 */ sw     $t7, 0x4($v0)
/* 3EDC */ lw     $t9, GOT_dlSetCombine($gp)
/* 3EE0 */ or     $a0, $s1, $zero
/* 3EE4 */ jalr   $t9
/* 3EE8 */ nop
/* 3EEC */ lw     $gp, 0x30($sp)
/* 3EF0 */ lw     $v0, 0x0($s1)
/* 3EF4 */ lui    $t4, 0xEF18
/* 3EF8 */ lui    $t6, 0x50
/* 3EFC */ ori    $t6, $t6, 0x4240
/* 3F00 */ ori    $t4, $t4, 0x2C80
/* 3F04 */ sw     $t4, 0x0($v0)
/* 3F08 */ sw     $t6, 0x4($v0)
/* 3F0C */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 3F10 */ or     $a0, $s1, $zero
/* 3F14 */ jalr   $t9
/* 3F18 */ nop
/* 3F1C */ lw     $gp, 0x30($sp)
/* 3F20 */ lwc1   $f8, 0x44($sp)
/* 3F24 */ or     $a0, $s1, $zero
/* 3F28 */ lw     $t0, GOT_data($gp)
/* 3F2C */ addiu  $a2, $sp, 0xD0
/* 3F30 */ lui    $a3, 0x3F80
/* 3F34 */ lh     $t0, %lo(data_64)($t0)
/* 3F38 */ blez   $t0, .L41B8
/* 3F3C */ nop
/* 3F40 */ lw     $v0, 0x0($s0)
/* 3F44 */ swc1   $f8, 0xD8($sp)
/* 3F48 */ lw     $t9, GOT_camPushTransform($gp)
/* 3F4C */ lw     $t3, 0x0($v0)
/* 3F50 */ mtc1   $zero, $f10
/* 3F54 */ lw     $a1, 0xF4($sp)
/* 3F58 */ sw     $t3, 0xEC($sp)
/* 3F5C */ lw     $t2, 0x4($v0)
/* 3F60 */ sw     $zero, 0x14($sp)
/* 3F64 */ swc1   $f10, 0x10($sp)
/* 3F68 */ jalr   $t9
/* 3F6C */ sw     $t2, 0xE8($sp)
/* 3F70 */ lw     $t9, 0x0($s0)
/* 3F74 */ lw     $gp, 0x30($sp)
/* 3F78 */ or     $a0, $s1, $zero
/* 3F7C */ lw     $a1, 0x8($t9)
/* 3F80 */ lw     $t9, GOT_texSetup($gp)
/* 3F84 */ sw     $zero, 0x18($sp)
/* 3F88 */ sw     $zero, 0x14($sp)
/* 3F8C */ sw     $zero, 0x10($sp)
/* 3F90 */ or     $a2, $zero, $zero
/* 3F94 */ jalr   $t9
/* 3F98 */ addiu  $a3, $zero, 0x3
/* 3F9C */ lw     $gp, 0x30($sp)
/* 3FA0 */ or     $a0, $s1, $zero
/* 3FA4 */ addiu  $a1, $zero, 0xFF
/* 3FA8 */ lw     $t1, GOT_data($gp)
/* 3FAC */ lw     $t9, GOT_dlSetEnvColour($gp)
/* 3FB0 */ addiu  $a2, $zero, 0xFF
/* 3FB4 */ lh     $t1, %lo(data_64)($t1)
/* 3FB8 */ addiu  $a3, $zero, 0xFF
/* 3FBC */ jalr   $t9
/* 3FC0 */ sw     $t1, 0x10($sp)
/* 3FC4 */ lw     $gp, 0x30($sp)
/* 3FC8 */ lw     $v0, 0x0($s1)
/* 3FCC */ lui    $t8, 0x100
/* 3FD0 */ ori    $t8, $t8, 0x500A
/* 3FD4 */ addiu  $t5, $v0, 0x8
/* 3FD8 */ sw     $t5, 0x0($s1)
/* 3FDC */ sw     $t8, 0x0($v0)
/* 3FE0 */ lw     $t7, 0xE8($sp)
/* 3FE4 */ lui    $at, 0x8000
/* 3FE8 */ addu   $t4, $t7, $at
/* 3FEC */ sw     $t4, 0x4($v0)
/* 3FF0 */ lw     $t9, GOT_dlTriangles($gp)
/* 3FF4 */ or     $a0, $s1, $zero
/* 3FF8 */ lw     $a1, 0xEC($sp)
/* 3FFC */ jalr   $t9
/* 4000 */ addiu  $a2, $zero, 0x4
/* 4004 */ lw     $gp, 0x30($sp)
/* 4008 */ lw     $v0, 0x0($s0)
/* 400C */ mtc1   $zero, $f6
/* 4010 */ lw     $at, GOT_ro($gp)
/* 4014 */ lw     $t9, GOT_camPushTransform($gp)
/* 4018 */ or     $a0, $s1, $zero
/* 401C */ lwc1   $f4, %lo(ro_A0)($at)
/* 4020 */ lw     $a1, 0xF4($sp)
/* 4024 */ addiu  $a2, $sp, 0xD0
/* 4028 */ swc1   $f4, 0xD8($sp)
/* 402C */ lw     $t6, 0x0($v0)
/* 4030 */ lui    $a3, 0x3F80
/* 4034 */ sw     $t6, 0xEC($sp)
/* 4038 */ lw     $t0, 0x4($v0)
/* 403C */ sw     $zero, 0x14($sp)
/* 4040 */ swc1   $f6, 0x10($sp)
/* 4044 */ addiu  $t3, $t0, 0x50
/* 4048 */ jalr   $t9
/* 404C */ sw     $t3, 0xE8($sp)
/* 4050 */ lw     $gp, 0x30($sp)
/* 4054 */ lw     $t2, 0x0($s0)
/* 4058 */ or     $a0, $s1, $zero
/* 405C */ lw     $t9, GOT_texSetup($gp)
/* 4060 */ lw     $a1, 0x14($t2)
/* 4064 */ sw     $zero, 0x18($sp)
/* 4068 */ sw     $zero, 0x14($sp)
/* 406C */ sw     $zero, 0x10($sp)
/* 4070 */ or     $a2, $zero, $zero
/* 4074 */ jalr   $t9
/* 4078 */ addiu  $a3, $zero, 0x3
/* 407C */ lh     $v0, 0x4E($sp)
/* 4080 */ lw     $gp, 0x30($sp)
/* 4084 */ sra    $t9, $v0, 6
/* 4088 */ sll    $t5, $t9, 16
/* 408C */ sll    $v1, $t9, 16
/* 4090 */ sra    $t8, $t5, 16
/* 4094 */ sra    $t1, $v1, 16
/* 4098 */ slti   $at, $t8, 0x100
/* 409C */ bnez   $at, .L40A8
/* 40A0 */ or     $v1, $t1, $zero
/* 40A4 */ addiu  $v1, $zero, 0xFF
.L40A8:
/* 40A8 */ mtc1   $v1, $f8
/* 40AC */ lui    $at, 0x4020
/* 40B0 */ mtc1   $at, $f4
/* 40B4 */ cvt.s.w $f10, $f8
/* 40B8 */ lui    $at, 0x4316
/* 40BC */ mtc1   $at, $f8
/* 40C0 */ addiu  $a2, $zero, 0x1
/* 40C4 */ lui    $at, 0x4F00
/* 40C8 */ or     $a0, $s1, $zero
/* 40CC */ div.s  $f6, $f10, $f4
/* 40D0 */ addiu  $a1, $zero, 0xFF
/* 40D4 */ andi   $a3, $v1, 0xFF
/* 40D8 */ add.s  $f10, $f6, $f8
/* 40DC */ cfc1   $t7, $31
/* 40E0 */ ctc1   $a2, $31
/* 40E4 */ nop
/* 40E8 */ cvt.w.s $f4, $f10
/* 40EC */ cfc1   $a2, $31
/* 40F0 */ nop
/* 40F4 */ andi   $a2, $a2, 0x78
/* 40F8 */ beql   $a2, $zero, .L4148
/* 40FC */ mfc1   $a2, $f4
/* 4100 */ mtc1   $at, $f4
/* 4104 */ addiu  $a2, $zero, 0x1
/* 4108 */ sub.s  $f4, $f10, $f4
/* 410C */ ctc1   $a2, $31
/* 4110 */ nop
/* 4114 */ cvt.w.s $f4, $f4
/* 4118 */ cfc1   $a2, $31
/* 411C */ nop
/* 4120 */ andi   $a2, $a2, 0x78
/* 4124 */ bnez   $a2, .L413C
/* 4128 */ nop
/* 412C */ mfc1   $a2, $f4
/* 4130 */ lui    $at, 0x8000
/* 4134 */ b      .L4154
/* 4138 */ or     $a2, $a2, $at
.L413C:
/* 413C */ b      .L4154
/* 4140 */ addiu  $a2, $zero, -0x1
/* 4144 */ mfc1   $a2, $f4
.L4148:
/* 4148 */ nop
/* 414C */ bltz   $a2, .L413C
/* 4150 */ nop
.L4154:
/* 4154 */ lw     $t6, GOT_data($gp)
/* 4158 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 415C */ ctc1   $t7, $31
/* 4160 */ lh     $t6, %lo(data_64)($t6)
/* 4164 */ andi   $t4, $a2, 0xFF
/* 4168 */ or     $a2, $t4, $zero
/* 416C */ jalr   $t9
/* 4170 */ sw     $t6, 0x10($sp)
/* 4174 */ lw     $gp, 0x30($sp)
/* 4178 */ lw     $v0, 0x0($s1)
/* 417C */ lui    $t3, 0x100
/* 4180 */ ori    $t3, $t3, 0x500A
/* 4184 */ addiu  $t0, $v0, 0x8
/* 4188 */ sw     $t0, 0x0($s1)
/* 418C */ sw     $t3, 0x0($v0)
/* 4190 */ lw     $t2, 0xE8($sp)
/* 4194 */ lui    $at, 0x8000
/* 4198 */ addu   $t9, $t2, $at
/* 419C */ sw     $t9, 0x4($v0)
/* 41A0 */ lw     $t9, GOT_dlTriangles($gp)
/* 41A4 */ or     $a0, $s1, $zero
/* 41A8 */ lw     $a1, 0xEC($sp)
/* 41AC */ jalr   $t9
/* 41B0 */ addiu  $a2, $zero, 0x4
/* 41B4 */ lw     $gp, 0x30($sp)
.L41B8:
/* 41B8 */ lw     $t1, GOT_gDLL_newfog($gp)
/* 41BC */ or     $a0, $s1, $zero
/* 41C0 */ lw     $t1, 0x0($t1)
/* 41C4 */ lw     $t5, 0x0($t1)
/* 41C8 */ lw     $t9, 0x18($t5)  # gDLL_newfog[5]
/* 41CC */ jalr   $t9
/* 41D0 */ nop
/* 41D4 */ lw     $gp, 0x30($sp)
/* 41D8 */ lw     $t8, GOT_data($gp)
/* 41DC */ lh     $t8, %lo(data_68)($t8)
/* 41E0 */ blez   $t8, .L4458
/* 41E4 */ nop
/* 41E8 */ lw     $at, GOT_ro($gp)
/* 41EC */ lwc1   $f8, 0x70($sp)
/* 41F0 */ lw     $v0, 0x0($s0)
/* 41F4 */ lwc1   $f6, %lo(ro_A4)($at)
/* 41F8 */ lw     $t9, GOT_camPushTransform($gp)
/* 41FC */ mtc1   $zero, $f4
/* 4200 */ mul.s  $f10, $f6, $f8
/* 4204 */ or     $a0, $s1, $zero
/* 4208 */ lw     $a1, 0xF4($sp)
/* 420C */ addiu  $a2, $sp, 0xB8
/* 4210 */ lui    $a3, 0x3F80
/* 4214 */ swc1   $f10, 0xC0($sp)
/* 4218 */ lw     $t7, 0x0($v0)
/* 421C */ sw     $t7, 0xEC($sp)
/* 4220 */ lw     $t4, 0x4($v0)
/* 4224 */ sw     $zero, 0x14($sp)
/* 4228 */ swc1   $f4, 0x10($sp)
/* 422C */ addiu  $t6, $t4, 0xA0
/* 4230 */ jalr   $t9
/* 4234 */ sw     $t6, 0xE8($sp)
/* 4238 */ lw     $gp, 0x30($sp)
/* 423C */ lw     $t0, 0x0($s0)
/* 4240 */ or     $a0, $s1, $zero
/* 4244 */ lw     $t9, GOT_texSetup($gp)
/* 4248 */ lw     $a1, 0x10($t0)
/* 424C */ sw     $zero, 0x18($sp)
/* 4250 */ sw     $zero, 0x14($sp)
/* 4254 */ sw     $zero, 0x10($sp)
/* 4258 */ or     $a2, $zero, $zero
/* 425C */ jalr   $t9
/* 4260 */ addiu  $a3, $zero, 0x3
/* 4264 */ lw     $gp, 0x30($sp)
/* 4268 */ or     $a0, $s1, $zero
/* 426C */ addiu  $a1, $zero, 0xFF
/* 4270 */ lw     $t3, GOT_data($gp)
/* 4274 */ lw     $t9, GOT_dlSetEnvColour($gp)
/* 4278 */ addiu  $a2, $zero, 0xFF
/* 427C */ lh     $t3, %lo(data_68)($t3)
/* 4280 */ addiu  $a3, $zero, 0xFF
/* 4284 */ jalr   $t9
/* 4288 */ sw     $t3, 0x10($sp)
/* 428C */ lw     $gp, 0x30($sp)
/* 4290 */ lw     $v0, 0x0($s1)
/* 4294 */ lui    $t1, 0x100
/* 4298 */ ori    $t1, $t1, 0x500A
/* 429C */ addiu  $t2, $v0, 0x8
/* 42A0 */ sw     $t2, 0x0($s1)
/* 42A4 */ sw     $t1, 0x0($v0)
/* 42A8 */ lw     $t5, 0xE8($sp)
/* 42AC */ lui    $at, 0x8000
/* 42B0 */ addu   $t9, $t5, $at
/* 42B4 */ sw     $t9, 0x4($v0)
/* 42B8 */ lw     $t9, GOT_dlTriangles($gp)
/* 42BC */ or     $a0, $s1, $zero
/* 42C0 */ lw     $a1, 0xEC($sp)
/* 42C4 */ jalr   $t9
/* 42C8 */ addiu  $a2, $zero, 0x4
/* 42CC */ lw     $gp, 0x30($sp)
/* 42D0 */ mtc1   $zero, $f8
/* 42D4 */ or     $a0, $s1, $zero
/* 42D8 */ lw     $at, GOT_ro($gp)
/* 42DC */ lw     $t9, GOT_camPushTransform($gp)
/* 42E0 */ lw     $a1, 0xF4($sp)
/* 42E4 */ lwc1   $f6, %lo(ro_A8)($at)
/* 42E8 */ addiu  $a2, $sp, 0xB8
/* 42EC */ lui    $a3, 0x3F80
/* 42F0 */ sw     $zero, 0x14($sp)
/* 42F4 */ swc1   $f8, 0x10($sp)
/* 42F8 */ jalr   $t9
/* 42FC */ swc1   $f6, 0xC0($sp)
/* 4300 */ lh     $v0, 0x42($sp)
/* 4304 */ lw     $gp, 0x30($sp)
/* 4308 */ or     $a0, $s1, $zero
/* 430C */ sra    $t8, $v0, 6
/* 4310 */ sll    $t4, $t8, 16
/* 4314 */ sll    $v1, $t8, 16
/* 4318 */ sra    $t6, $t4, 16
/* 431C */ sra    $t7, $v1, 16
/* 4320 */ slti   $at, $t6, 0x100
/* 4324 */ bnez   $at, .L4330
/* 4328 */ or     $v1, $t7, $zero
/* 432C */ addiu  $v1, $zero, 0xFF
.L4330:
/* 4330 */ lw     $t0, 0x0($s0)
/* 4334 */ lw     $t9, GOT_texSetup($gp)
/* 4338 */ or     $a2, $zero, $zero
/* 433C */ lw     $a1, 0x14($t0)
/* 4340 */ sh     $v1, 0x9E($sp)
/* 4344 */ sw     $zero, 0x18($sp)
/* 4348 */ sw     $zero, 0x14($sp)
/* 434C */ sw     $zero, 0x10($sp)
/* 4350 */ jalr   $t9
/* 4354 */ addiu  $a3, $zero, 0x3
/* 4358 */ lh     $v1, 0x9E($sp)
/* 435C */ addiu  $at, $zero, 0x5
/* 4360 */ addiu  $a3, $zero, 0x1
/* 4364 */ div    $zero, $v1, $at
/* 4368 */ mtc1   $v1, $f10
/* 436C */ lui    $at, 0x4020
/* 4370 */ mtc1   $at, $f6
/* 4374 */ cvt.s.w $f4, $f10
/* 4378 */ lui    $at, 0x4316
/* 437C */ mtc1   $at, $f10
/* 4380 */ mflo   $a2
/* 4384 */ addiu  $a2, $a2, 0xC8
/* 4388 */ andi   $t3, $a2, 0xFF
/* 438C */ div.s  $f8, $f4, $f6
/* 4390 */ lw     $gp, 0x30($sp)
/* 4394 */ or     $a2, $t3, $zero
/* 4398 */ lui    $at, 0x4F00
/* 439C */ or     $a0, $s1, $zero
/* 43A0 */ addiu  $a1, $zero, 0xFF
/* 43A4 */ add.s  $f4, $f8, $f10
/* 43A8 */ cfc1   $t2, $31
/* 43AC */ ctc1   $a3, $31
/* 43B0 */ nop
/* 43B4 */ cvt.w.s $f6, $f4
/* 43B8 */ cfc1   $a3, $31
/* 43BC */ nop
/* 43C0 */ andi   $a3, $a3, 0x78
/* 43C4 */ beql   $a3, $zero, .L4414
/* 43C8 */ mfc1   $a3, $f6
/* 43CC */ mtc1   $at, $f6
/* 43D0 */ addiu  $a3, $zero, 0x1
/* 43D4 */ sub.s  $f6, $f4, $f6
/* 43D8 */ ctc1   $a3, $31
/* 43DC */ nop
/* 43E0 */ cvt.w.s $f6, $f6
/* 43E4 */ cfc1   $a3, $31
/* 43E8 */ nop
/* 43EC */ andi   $a3, $a3, 0x78
/* 43F0 */ bnez   $a3, .L4408
/* 43F4 */ nop
/* 43F8 */ mfc1   $a3, $f6
/* 43FC */ lui    $at, 0x8000
/* 4400 */ b      .L4420
/* 4404 */ or     $a3, $a3, $at
.L4408:
/* 4408 */ b      .L4420
/* 440C */ addiu  $a3, $zero, -0x1
/* 4410 */ mfc1   $a3, $f6
.L4414:
/* 4414 */ nop
/* 4418 */ bltz   $a3, .L4408
/* 441C */ nop
.L4420:
/* 4420 */ lw     $t5, GOT_data($gp)
/* 4424 */ ctc1   $t2, $31
/* 4428 */ andi   $t1, $a3, 0xFF
/* 442C */ lh     $t5, %lo(data_68)($t5)
/* 4430 */ or     $a3, $t1, $zero
/* 4434 */ bgez   $t5, .L4444
/* 4438 */ sra    $t9, $t5, 1
/* 443C */ addiu  $at, $t5, 0x1
/* 4440 */ sra    $t9, $at, 1
.L4444:
/* 4444 */ sw     $t9, 0x10($sp)
/* 4448 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 444C */ jalr   $t9
/* 4450 */ nop
/* 4454 */ lw     $gp, 0x30($sp)
.L4458:
/* 4458 */ lw     $t9, GOT_camSetFar($gp)
/* 445C */ lwc1   $f12, 0xA0($sp)
/* 4460 */ or     $a1, $zero, $zero
/* 4464 */ jalr   $t9
/* 4468 */ nop
/* 446C */ lw     $gp, 0x30($sp)
/* 4470 */ lw     $ra, 0x34($sp)
.L4474:
/* 4474 */ lw     $s0, 0x28($sp)
/* 4478 */ lw     $s1, 0x2C($sp)
/* 447C */ jr     $ra
/* 4480 */ addiu  $sp, $sp, 0xF0

# Direction and colour of the main light from the place of sun or moon.
glabel newdayUpdateLight
/* 4484 */ lui    $gp, 0x0
/* 4488 */ ori    $gp, $gp, 0x0
/* 448C */ nop
/* 4490 */ addiu  $sp, $sp, -0x90
/* 4494 */ sw     $ra, 0x34($sp)
/* 4498 */ sw     $gp, 0x30($sp)
/* 449C */ lw     $t6, GOT_bss($gp)
/* 44A0 */ lw     $t6, %lo(bss_30)($t6)
/* 44A4 */ beql   $t6, $zero, .L5118
/* 44A8 */ lw     $ra, 0x34($sp)
/* 44AC */ lw     $v1, GOT_data($gp)
/* 44B0 */ addiu  $v1, $v1, %lo(data_18)
/* 44B4 */ lwc1   $f16, 0x0($v1)
/* 44B8 */ lwc1   $f0, 0x4($v1)
/* 44BC */ lwc1   $f2, 0x8($v1)
/* 44C0 */ mul.s  $f4, $f16, $f16
/* 44C4 */ nop
/* 44C8 */ mul.s  $f6, $f0, $f0
/* 44CC */ add.s  $f8, $f4, $f6
/* 44D0 */ mul.s  $f10, $f2, $f2
/* 44D4 */ mtc1   $zero, $f4
/* 44D8 */ add.s  $f12, $f10, $f8
/* 44DC */ c.eq.s $f12, $f4
/* 44E0 */ nop
/* 44E4 */ bc1t   .L4520
/* 44E8 */ nop
/* 44EC */ lw     $t9, GOT_sqrtf($gp)
/* 44F0 */ jalr   $t9
/* 44F4 */ nop
/* 44F8 */ lw     $gp, 0x30($sp)
/* 44FC */ mov.s  $f12, $f0
/* 4500 */ lw     $at, GOT_data($gp)
/* 4504 */ lw     $v1, GOT_data($gp)
/* 4508 */ lwc1   $f0, %lo(data_1C)($at)
/* 450C */ lwc1   $f2, %lo(data_20)($at)
/* 4510 */ lwc1   $f16, %lo(data_18)($at)
/* 4514 */ addiu  $v1, $v1, %lo(data_18)
/* 4518 */ b      .L452C
/* 451C */ swc1   $f0, 0x44($sp)
.L4520:
/* 4520 */ lui    $at, 0x3F80
/* 4524 */ mtc1   $at, $f12
/* 4528 */ nop
.L452C:
/* 452C */ div.s  $f10, $f16, $f12
/* 4530 */ lw     $v0, GOT_data($gp)
/* 4534 */ addiu  $v0, $v0, %lo(data_24)
/* 4538 */ lwc1   $f6, 0x0($v0)
/* 453C */ lwc1   $f14, 0x4($v0)
/* 4540 */ lwc1   $f18, 0x8($v0)
/* 4544 */ swc1   $f6, 0x3C($sp)
/* 4548 */ div.s  $f8, $f0, $f12
/* 454C */ swc1   $f10, 0x0($v1)
/* 4550 */ lwc1   $f10, 0x3C($sp)
/* 4554 */ div.s  $f4, $f2, $f12
/* 4558 */ swc1   $f8, 0x4($v1)
/* 455C */ mul.s  $f8, $f10, $f10
/* 4560 */ swc1   $f4, 0x8($v1)
/* 4564 */ mul.s  $f4, $f14, $f14
/* 4568 */ add.s  $f6, $f8, $f4
/* 456C */ mul.s  $f10, $f18, $f18
/* 4570 */ mtc1   $zero, $f8
/* 4574 */ add.s  $f12, $f10, $f6
/* 4578 */ c.eq.s $f12, $f8
/* 457C */ nop
/* 4580 */ bc1tl  .L45C0
/* 4584 */ lui    $at, 0x3F80
/* 4588 */ lw     $t9, GOT_sqrtf($gp)
/* 458C */ jalr   $t9
/* 4590 */ nop
/* 4594 */ lw     $gp, 0x30($sp)
/* 4598 */ mov.s  $f12, $f0
/* 459C */ lw     $at, GOT_data($gp)
/* 45A0 */ lwc1   $f4, %lo(data_24)($at)
/* 45A4 */ lwc1   $f18, %lo(data_2C)($at)
/* 45A8 */ lw     $at, GOT_data($gp)
/* 45AC */ swc1   $f4, 0x3C($sp)
/* 45B0 */ lwc1   $f14, %lo(data_28)($at)
/* 45B4 */ b      .L45C8
/* 45B8 */ addiu  $v0, $at, %lo(data_24)
/* 45BC */ lui    $at, 0x3F80
.L45C0:
/* 45C0 */ mtc1   $at, $f12
/* 45C4 */ nop
.L45C8:
/* 45C8 */ lwc1   $f10, 0x3C($sp)
/* 45CC */ div.s  $f8, $f14, $f12
/* 45D0 */ lw     $at, GOT_data($gp)
/* 45D4 */ div.s  $f4, $f18, $f12
/* 45D8 */ swc1   $f8, 0x4($v0)
/* 45DC */ mtc1   $zero, $f8
/* 45E0 */ div.s  $f6, $f10, $f12
/* 45E4 */ swc1   $f4, 0x8($v0)
/* 45E8 */ swc1   $f6, 0x0($v0)
/* 45EC */ lwc1   $f10, %lo(data_5C)($at)
/* 45F0 */ lw     $at, GOT_ro($gp)
/* 45F4 */ lwc1   $f6, %lo(ro_AC)($at)
/* 45F8 */ lui    $at, 0x3F80
/* 45FC */ mtc1   $at, $f2
/* 4600 */ div.s  $f0, $f10, $f6
/* 4604 */ c.lt.s $f0, $f8
/* 4608 */ nop
/* 460C */ bc1fl  .L4620
/* 4610 */ c.lt.s $f2, $f0
/* 4614 */ mtc1   $zero, $f0
/* 4618 */ nop
/* 461C */ c.lt.s $f2, $f0
.L4620:
/* 4620 */ nop
/* 4624 */ bc1f   .L4630
/* 4628 */ nop
/* 462C */ mov.s  $f0, $f2
.L4630:
/* 4630 */ lw     $t7, GOT_gDLL_newday($gp)
/* 4634 */ swc1   $f0, 0x8C($sp)
/* 4638 */ lw     $t7, 0x0($t7)
/* 463C */ lw     $t8, 0x0($t7)
/* 4640 */ lw     $t9, 0x2C($t8)  # gDLL_newday[10]
/* 4644 */ jalr   $t9
/* 4648 */ nop
/* 464C */ lw     $gp, 0x30($sp)
/* 4650 */ lwc1   $f0, 0x8C($sp)
/* 4654 */ bgez   $v0, .L4664
/* 4658 */ or     $a3, $v0, $zero
/* 465C */ b      .L4674
/* 4660 */ or     $a3, $zero, $zero
.L4664:
/* 4664 */ slti   $at, $v0, 0x5
/* 4668 */ bnel   $at, $zero, .L4678
/* 466C */ lui    $at, 0x3E80
/* 4670 */ addiu  $a3, $zero, 0x4
.L4674:
/* 4674 */ lui    $at, 0x3E80
.L4678:
/* 4678 */ mtc1   $at, $f2
/* 467C */ or     $a2, $zero, $zero
/* 4680 */ c.le.s $f0, $f2
/* 4684 */ nop
/* 4688 */ bc1fl  .L46A4
/* 468C */ lui    $at, 0x3F00
/* 4690 */ div.s  $f4, $f0, $f2
/* 4694 */ or     $v0, $zero, $zero
/* 4698 */ b      .L470C
/* 469C */ swc1   $f4, 0x88($sp)
/* 46A0 */ lui    $at, 0x3F00
.L46A4:
/* 46A4 */ mtc1   $at, $f12
/* 46A8 */ lui    $at, 0x3F40
/* 46AC */ c.le.s $f0, $f12
/* 46B0 */ nop
/* 46B4 */ bc1fl  .L46D4
/* 46B8 */ mtc1   $at, $f14
/* 46BC */ sub.s  $f10, $f0, $f2
/* 46C0 */ addiu  $v0, $zero, 0x1
/* 46C4 */ div.s  $f6, $f10, $f2
/* 46C8 */ b      .L470C
/* 46CC */ swc1   $f6, 0x88($sp)
/* 46D0 */ mtc1   $at, $f14
.L46D4:
/* 46D4 */ nop
/* 46D8 */ c.le.s $f0, $f14
/* 46DC */ nop
/* 46E0 */ bc1fl  .L4700
/* 46E4 */ sub.s  $f10, $f0, $f14
/* 46E8 */ sub.s  $f8, $f0, $f12
/* 46EC */ addiu  $v0, $zero, 0x2
/* 46F0 */ div.s  $f4, $f8, $f2
/* 46F4 */ b      .L470C
/* 46F8 */ swc1   $f4, 0x88($sp)
/* 46FC */ sub.s  $f10, $f0, $f14
.L4700:
/* 4700 */ addiu  $v0, $zero, 0x3
/* 4704 */ div.s  $f6, $f10, $f2
/* 4708 */ swc1   $f6, 0x88($sp)
.L470C:
/* 470C */ lw     $t2, GOT_bss($gp)
/* 4710 */ lw     $t9, GOT_curveEvalCatmullRom($gp)
/* 4714 */ sll    $v1, $v0, 2
/* 4718 */ lw     $t2, %lo(bss_30)($t2)
/* 471C */ sw     $v1, 0x4C($sp)
/* 4720 */ lw     $a1, 0x88($sp)
/* 4724 */ addu   $a0, $t2, $v1
/* 4728 */ addiu  $a0, $a0, 0x44
/* 472C */ jalr   $t9
/* 4730 */ sw     $a3, 0x54($sp)
/* 4734 */ lw     $gp, 0x30($sp)
/* 4738 */ trunc.w.s $f8, $f0
/* 473C */ lw     $t5, 0x4C($sp)
/* 4740 */ lw     $t4, GOT_bss($gp)
/* 4744 */ lw     $t9, GOT_curveEvalCatmullRom($gp)
/* 4748 */ mfc1   $t0, $f8
/* 474C */ lw     $t4, %lo(bss_30)($t4)
/* 4750 */ lw     $a1, 0x88($sp)
/* 4754 */ or     $a2, $zero, $zero
/* 4758 */ addu   $a0, $t4, $t5
/* 475C */ addiu  $a0, $a0, 0x60
/* 4760 */ jalr   $t9
/* 4764 */ sw     $t0, 0x70($sp)
/* 4768 */ lw     $gp, 0x30($sp)
/* 476C */ trunc.w.s $f4, $f0
/* 4770 */ lw     $t8, 0x4C($sp)
/* 4774 */ lw     $t7, GOT_bss($gp)
/* 4778 */ lw     $t9, GOT_curveEvalCatmullRom($gp)
/* 477C */ mfc1   $t1, $f4
/* 4780 */ lw     $t7, %lo(bss_30)($t7)
/* 4784 */ lw     $a1, 0x88($sp)
/* 4788 */ or     $a2, $zero, $zero
/* 478C */ addu   $a0, $t7, $t8
/* 4790 */ addiu  $a0, $a0, 0x7C
/* 4794 */ jalr   $t9
/* 4798 */ sw     $t1, 0x6C($sp)
/* 479C */ lw     $gp, 0x30($sp)
/* 47A0 */ trunc.w.s $f10, $f0
/* 47A4 */ lw     $a3, 0x54($sp)
/* 47A8 */ lw     $t2, GOT_data($gp)
/* 47AC */ mfc1   $a0, $f10
/* 47B0 */ lw     $t2, %lo(data_10)($t2)
/* 47B4 */ sw     $a0, 0x68($sp)
/* 47B8 */ beq    $a3, $t2, .L48DC
/* 47BC */ nop
/* 47C0 */ lw     $t4, GOT_data($gp)
/* 47C4 */ lw     $t3, 0x4C($sp)
/* 47C8 */ lw     $t9, GOT_curveEvalCatmullRom($gp)
/* 47CC */ addiu  $t4, $t4, %lo(data_6C)
/* 47D0 */ addu   $a0, $t3, $t4
/* 47D4 */ sw     $a0, 0x48($sp)
/* 47D8 */ lw     $a1, 0x88($sp)
/* 47DC */ jalr   $t9
/* 47E0 */ or     $a2, $zero, $zero
/* 47E4 */ trunc.w.s $f6, $f0
/* 47E8 */ lw     $gp, 0x30($sp)
/* 47EC */ lw     $a0, 0x48($sp)
/* 47F0 */ lw     $a1, 0x88($sp)
/* 47F4 */ lw     $t9, GOT_curveEvalCatmullRom($gp)
/* 47F8 */ mfc1   $t6, $f6
/* 47FC */ or     $a2, $zero, $zero
/* 4800 */ addiu  $a0, $a0, 0x1C
/* 4804 */ jalr   $t9
/* 4808 */ sw     $t6, 0x64($sp)
/* 480C */ trunc.w.s $f8, $f0
/* 4810 */ lw     $gp, 0x30($sp)
/* 4814 */ lw     $a0, 0x48($sp)
/* 4818 */ lw     $a1, 0x88($sp)
/* 481C */ lw     $t9, GOT_curveEvalCatmullRom($gp)
/* 4820 */ mfc1   $v1, $f8
/* 4824 */ or     $a2, $zero, $zero
/* 4828 */ addiu  $a0, $a0, 0x38
/* 482C */ jalr   $t9
/* 4830 */ sw     $v1, 0x60($sp)
/* 4834 */ lw     $a1, 0x64($sp)
/* 4838 */ lw     $t0, 0x70($sp)
/* 483C */ lw     $gp, 0x30($sp)
/* 4840 */ mtc1   $a1, $f4
/* 4844 */ subu   $t8, $t0, $a1
/* 4848 */ mtc1   $t8, $f6
/* 484C */ lw     $at, GOT_data($gp)
/* 4850 */ cvt.s.w $f10, $f4
/* 4854 */ lw     $v1, 0x60($sp)
/* 4858 */ lwc1   $f2, %lo(data_0)($at)
/* 485C */ lw     $t1, 0x6C($sp)
/* 4860 */ lw     $a0, 0x68($sp)
/* 4864 */ cvt.s.w $f8, $f6
/* 4868 */ subu   $t2, $t1, $v1
/* 486C */ mul.s  $f4, $f2, $f8
/* 4870 */ add.s  $f6, $f10, $f4
/* 4874 */ mtc1   $v1, $f10
/* 4878 */ trunc.w.s $f8, $f6
/* 487C */ mtc1   $t2, $f6
/* 4880 */ cvt.s.w $f4, $f10
/* 4884 */ mfc1   $t0, $f8
/* 4888 */ nop
/* 488C */ sw     $t0, 0x70($sp)
/* 4890 */ cvt.s.w $f8, $f6
/* 4894 */ mul.s  $f10, $f2, $f8
/* 4898 */ add.s  $f6, $f4, $f10
/* 489C */ trunc.w.s $f4, $f0
/* 48A0 */ trunc.w.s $f8, $f6
/* 48A4 */ mfc1   $v0, $f4
/* 48A8 */ mfc1   $t1, $f8
/* 48AC */ subu   $t5, $a0, $v0
/* 48B0 */ mtc1   $t5, $f8
/* 48B4 */ mtc1   $v0, $f10
/* 48B8 */ sw     $t1, 0x6C($sp)
/* 48BC */ cvt.s.w $f4, $f8
/* 48C0 */ cvt.s.w $f6, $f10
/* 48C4 */ mul.s  $f10, $f2, $f4
/* 48C8 */ add.s  $f8, $f6, $f10
/* 48CC */ trunc.w.s $f4, $f8
/* 48D0 */ mfc1   $a0, $f4
/* 48D4 */ nop
/* 48D8 */ sw     $a0, 0x68($sp)
.L48DC:
/* 48DC */ lw     $t9, GOT_bitTableGet($gp)
/* 48E0 */ addiu  $a0, $zero, 0x77A
/* 48E4 */ jalr   $t9
/* 48E8 */ nop
/* 48EC */ beqz   $v0, .L4968
/* 48F0 */ lw     $gp, 0x30($sp)
/* 48F4 */ lw     $t9, GOT_mathRnd($gp)
/* 48F8 */ or     $a0, $zero, $zero
/* 48FC */ addiu  $a1, $zero, 0x4B
/* 4900 */ jalr   $t9
/* 4904 */ nop
/* 4908 */ lw     $gp, 0x30($sp)
/* 490C */ lw     $t0, 0x70($sp)
/* 4910 */ or     $a0, $zero, $zero
/* 4914 */ lw     $t9, GOT_mathRnd($gp)
/* 4918 */ addu   $t0, $t0, $v0
/* 491C */ addiu  $t0, $t0, 0xB4
/* 4920 */ sw     $t0, 0x70($sp)
/* 4924 */ jalr   $t9
/* 4928 */ addiu  $a1, $zero, 0x4B
/* 492C */ lw     $gp, 0x30($sp)
/* 4930 */ lw     $t1, 0x6C($sp)
/* 4934 */ or     $a0, $zero, $zero
/* 4938 */ lw     $t9, GOT_mathRnd($gp)
/* 493C */ addu   $t1, $t1, $v0
/* 4940 */ addiu  $t1, $t1, 0x50
/* 4944 */ sw     $t1, 0x6C($sp)
/* 4948 */ jalr   $t9
/* 494C */ addiu  $a1, $zero, 0x4B
/* 4950 */ lw     $a0, 0x68($sp)
/* 4954 */ lw     $gp, 0x30($sp)
/* 4958 */ addu   $a0, $a0, $v0
/* 495C */ addiu  $a0, $a0, 0x50
/* 4960 */ b      .L49F0
/* 4964 */ sw     $a0, 0x68($sp)
.L4968:
/* 4968 */ lw     $t9, GOT_bitTableGet($gp)
/* 496C */ addiu  $a0, $zero, 0x77B
/* 4970 */ jalr   $t9
/* 4974 */ nop
/* 4978 */ beqz   $v0, .L49F0
/* 497C */ lw     $gp, 0x30($sp)
/* 4980 */ lw     $t9, GOT_mathRnd($gp)
/* 4984 */ or     $a0, $zero, $zero
/* 4988 */ addiu  $a1, $zero, 0x4B
/* 498C */ jalr   $t9
/* 4990 */ nop
/* 4994 */ lw     $gp, 0x30($sp)
/* 4998 */ lw     $t0, 0x70($sp)
/* 499C */ or     $a0, $zero, $zero
/* 49A0 */ lw     $t9, GOT_mathRnd($gp)
/* 49A4 */ addu   $t0, $t0, $v0
/* 49A8 */ addiu  $t0, $t0, 0xB4
/* 49AC */ sw     $t0, 0x70($sp)
/* 49B0 */ jalr   $t9
/* 49B4 */ addiu  $a1, $zero, 0x4B
/* 49B8 */ lw     $gp, 0x30($sp)
/* 49BC */ lw     $t1, 0x6C($sp)
/* 49C0 */ or     $a0, $zero, $zero
/* 49C4 */ lw     $t9, GOT_mathRnd($gp)
/* 49C8 */ addu   $t1, $t1, $v0
/* 49CC */ addiu  $t1, $t1, 0xB4
/* 49D0 */ sw     $t1, 0x6C($sp)
/* 49D4 */ jalr   $t9
/* 49D8 */ addiu  $a1, $zero, 0x4B
/* 49DC */ lw     $a0, 0x68($sp)
/* 49E0 */ lw     $gp, 0x30($sp)
/* 49E4 */ addu   $a0, $a0, $v0
/* 49E8 */ addiu  $a0, $a0, 0x50
/* 49EC */ sw     $a0, 0x68($sp)
.L49F0:
/* 49F0 */ lw     $t9, GOT_bitTableGet($gp)
/* 49F4 */ addiu  $a0, $zero, 0x77C
/* 49F8 */ jalr   $t9
/* 49FC */ nop
/* 4A00 */ beqz   $v0, .L4A78
/* 4A04 */ lw     $gp, 0x30($sp)
/* 4A08 */ lw     $t9, GOT_mathRnd($gp)
/* 4A0C */ or     $a0, $zero, $zero
/* 4A10 */ addiu  $a1, $zero, 0x4B
/* 4A14 */ jalr   $t9
/* 4A18 */ nop
/* 4A1C */ lw     $gp, 0x30($sp)
/* 4A20 */ lw     $t0, 0x70($sp)
/* 4A24 */ or     $a0, $zero, $zero
/* 4A28 */ lw     $t9, GOT_mathRnd($gp)
/* 4A2C */ addu   $t0, $t0, $v0
/* 4A30 */ addiu  $t0, $t0, 0x50
/* 4A34 */ sw     $t0, 0x70($sp)
/* 4A38 */ jalr   $t9
/* 4A3C */ addiu  $a1, $zero, 0x4B
/* 4A40 */ lw     $gp, 0x30($sp)
/* 4A44 */ lw     $t1, 0x6C($sp)
/* 4A48 */ or     $a0, $zero, $zero
/* 4A4C */ lw     $t9, GOT_mathRnd($gp)
/* 4A50 */ addu   $t1, $t1, $v0
/* 4A54 */ addiu  $t1, $t1, 0x50
/* 4A58 */ sw     $t1, 0x6C($sp)
/* 4A5C */ jalr   $t9
/* 4A60 */ addiu  $a1, $zero, 0x4B
/* 4A64 */ lw     $a0, 0x68($sp)
/* 4A68 */ lw     $gp, 0x30($sp)
/* 4A6C */ addu   $a0, $a0, $v0
/* 4A70 */ addiu  $a0, $a0, 0xB4
/* 4A74 */ sw     $a0, 0x68($sp)
.L4A78:
/* 4A78 */ lw     $t9, GOT_bitTableGet($gp)
/* 4A7C */ addiu  $a0, $zero, 0x77D
/* 4A80 */ jalr   $t9
/* 4A84 */ nop
/* 4A88 */ beqz   $v0, .L4B00
/* 4A8C */ lw     $gp, 0x30($sp)
/* 4A90 */ lw     $t9, GOT_mathRnd($gp)
/* 4A94 */ or     $a0, $zero, $zero
/* 4A98 */ addiu  $a1, $zero, 0x4B
/* 4A9C */ jalr   $t9
/* 4AA0 */ nop
/* 4AA4 */ lw     $gp, 0x30($sp)
/* 4AA8 */ lw     $t0, 0x70($sp)
/* 4AAC */ or     $a0, $zero, $zero
/* 4AB0 */ lw     $t9, GOT_mathRnd($gp)
/* 4AB4 */ addu   $t0, $t0, $v0
/* 4AB8 */ addiu  $t0, $t0, 0x50
/* 4ABC */ sw     $t0, 0x70($sp)
/* 4AC0 */ jalr   $t9
/* 4AC4 */ addiu  $a1, $zero, 0x4B
/* 4AC8 */ lw     $gp, 0x30($sp)
/* 4ACC */ lw     $t1, 0x6C($sp)
/* 4AD0 */ or     $a0, $zero, $zero
/* 4AD4 */ lw     $t9, GOT_mathRnd($gp)
/* 4AD8 */ addu   $t1, $t1, $v0
/* 4ADC */ addiu  $t1, $t1, 0xB4
/* 4AE0 */ sw     $t1, 0x6C($sp)
/* 4AE4 */ jalr   $t9
/* 4AE8 */ addiu  $a1, $zero, 0x4B
/* 4AEC */ lw     $a0, 0x68($sp)
/* 4AF0 */ lw     $gp, 0x30($sp)
/* 4AF4 */ addu   $a0, $a0, $v0
/* 4AF8 */ addiu  $a0, $a0, 0x50
/* 4AFC */ sw     $a0, 0x68($sp)
.L4B00:
/* 4B00 */ lw     $t0, 0x70($sp)
/* 4B04 */ lw     $a0, 0x68($sp)
/* 4B08 */ lw     $t1, 0x6C($sp)
/* 4B0C */ bgezl  $t0, .L4B1C
/* 4B10 */ slti   $at, $t0, 0x100
/* 4B14 */ or     $t0, $zero, $zero
/* 4B18 */ slti   $at, $t0, 0x100
.L4B1C:
/* 4B1C */ bnez   $at, .L4B28
/* 4B20 */ nop
/* 4B24 */ addiu  $t0, $zero, 0xFF
.L4B28:
/* 4B28 */ bgezl  $t1, .L4B38
/* 4B2C */ slti   $at, $t1, 0x100
/* 4B30 */ or     $t1, $zero, $zero
/* 4B34 */ slti   $at, $t1, 0x100
.L4B38:
/* 4B38 */ bnez   $at, .L4B44
/* 4B3C */ nop
/* 4B40 */ addiu  $t1, $zero, 0xFF
.L4B44:
/* 4B44 */ bgezl  $a0, .L4B54
/* 4B48 */ slti   $at, $a0, 0x100
/* 4B4C */ or     $a0, $zero, $zero
/* 4B50 */ slti   $at, $a0, 0x100
.L4B54:
/* 4B54 */ bnez   $at, .L4B60
/* 4B58 */ nop
/* 4B5C */ addiu  $a0, $zero, 0xFF
.L4B60:
/* 4B60 */ bgezl  $t0, .L4B70
/* 4B64 */ slti   $at, $t0, 0x100
/* 4B68 */ or     $t0, $zero, $zero
/* 4B6C */ slti   $at, $t0, 0x100
.L4B70:
/* 4B70 */ bnez   $at, .L4B80
/* 4B74 */ sw     $t0, 0x70($sp)
/* 4B78 */ addiu  $t0, $zero, 0xFF
/* 4B7C */ sw     $t0, 0x70($sp)
.L4B80:
/* 4B80 */ bgezl  $t1, .L4B90
/* 4B84 */ slti   $at, $t1, 0x100
/* 4B88 */ or     $t1, $zero, $zero
/* 4B8C */ slti   $at, $t1, 0x100
.L4B90:
/* 4B90 */ bnez   $at, .L4BA0
/* 4B94 */ sw     $t1, 0x6C($sp)
/* 4B98 */ addiu  $t1, $zero, 0xFF
/* 4B9C */ sw     $t1, 0x6C($sp)
.L4BA0:
/* 4BA0 */ bgezl  $a0, .L4BB0
/* 4BA4 */ slti   $at, $a0, 0x100
/* 4BA8 */ or     $a0, $zero, $zero
/* 4BAC */ slti   $at, $a0, 0x100
.L4BB0:
/* 4BB0 */ bnez   $at, .L4BC0
/* 4BB4 */ sw     $a0, 0x68($sp)
/* 4BB8 */ addiu  $a0, $zero, 0xFF
/* 4BBC */ sw     $a0, 0x68($sp)
.L4BC0:
/* 4BC0 */ lw     $t7, GOT_gDLL_newfog($gp)
/* 4BC4 */ addiu  $a0, $sp, 0x70
/* 4BC8 */ addiu  $a1, $sp, 0x6C
/* 4BCC */ lw     $t7, 0x0($t7)
/* 4BD0 */ addiu  $a2, $sp, 0x68
/* 4BD4 */ lw     $t8, 0x0($t7)
/* 4BD8 */ lw     $t9, 0x1C($t8)  # gDLL_newfog[6]
/* 4BDC */ jalr   $t9
/* 4BE0 */ nop
/* 4BE4 */ lw     $gp, 0x30($sp)
/* 4BE8 */ lw     $t0, 0x70($sp)
/* 4BEC */ lw     $t1, 0x6C($sp)
/* 4BF0 */ lw     $at, GOT_data($gp)
/* 4BF4 */ lw     $a0, 0x68($sp)
/* 4BF8 */ sw     $t0, %lo(data_34)($at)
/* 4BFC */ lw     $at, GOT_data($gp)
/* 4C00 */ sw     $t1, %lo(data_38)($at)
/* 4C04 */ lw     $at, GOT_data($gp)
/* 4C08 */ sw     $a0, %lo(data_3C)($at)
/* 4C0C */ lw     $at, GOT_data($gp)
/* 4C10 */ lwc1   $f0, %lo(data_5C)($at)
/* 4C14 */ lw     $at, GOT_ro($gp)
/* 4C18 */ lwc1   $f6, %lo(ro_B0)($at)
/* 4C1C */ c.le.s $f6, $f0
/* 4C20 */ nop
/* 4C24 */ bc1f   .L4DA4
/* 4C28 */ nop
/* 4C2C */ lw     $at, GOT_ro($gp)
/* 4C30 */ addiu  $t4, $zero, 0xFF
/* 4C34 */ addiu  $t5, $zero, 0x3C
/* 4C38 */ lwc1   $f10, %lo(ro_B4)($at)
/* 4C3C */ lui    $at, 0x4320
/* 4C40 */ addiu  $t6, $zero, -0x1E
/* 4C44 */ c.le.s $f0, $f10
/* 4C48 */ nop
/* 4C4C */ bc1f   .L4DA4
/* 4C50 */ nop
/* 4C54 */ lw     $v0, GOT_data($gp)
/* 4C58 */ mtc1   $at, $f8
/* 4C5C */ lui    $at, 0x41F0
/* 4C60 */ addiu  $v0, $v0, %lo(data_18)
/* 4C64 */ lwc1   $f14, 0x4($v0)
/* 4C68 */ mtc1   $at, $f4
/* 4C6C */ addiu  $a3, $zero, 0x1
/* 4C70 */ lui    $at, 0x4F00
/* 4C74 */ mul.s  $f6, $f14, $f4
/* 4C78 */ lwc1   $f12, 0x0($v0)
/* 4C7C */ lw     $a2, 0x8($v0)
/* 4C80 */ sub.s  $f10, $f8, $f6
/* 4C84 */ cfc1   $t2, $31
/* 4C88 */ ctc1   $a3, $31
/* 4C8C */ nop
/* 4C90 */ cvt.w.s $f4, $f10
/* 4C94 */ cfc1   $a3, $31
/* 4C98 */ nop
/* 4C9C */ andi   $a3, $a3, 0x78
/* 4CA0 */ beql   $a3, $zero, .L4CF0
/* 4CA4 */ mfc1   $a3, $f4
/* 4CA8 */ mtc1   $at, $f4
/* 4CAC */ addiu  $a3, $zero, 0x1
/* 4CB0 */ sub.s  $f4, $f10, $f4
/* 4CB4 */ ctc1   $a3, $31
/* 4CB8 */ nop
/* 4CBC */ cvt.w.s $f4, $f4
/* 4CC0 */ cfc1   $a3, $31
/* 4CC4 */ nop
/* 4CC8 */ andi   $a3, $a3, 0x78
/* 4CCC */ bnez   $a3, .L4CE4
/* 4CD0 */ nop
/* 4CD4 */ mfc1   $a3, $f4
/* 4CD8 */ lui    $at, 0x8000
/* 4CDC */ b      .L4CFC
/* 4CE0 */ or     $a3, $a3, $at
.L4CE4:
/* 4CE4 */ b      .L4CFC
/* 4CE8 */ addiu  $a3, $zero, -0x1
/* 4CEC */ mfc1   $a3, $f4
.L4CF0:
/* 4CF0 */ nop
/* 4CF4 */ bltz   $a3, .L4CE4
/* 4CF8 */ nop
.L4CFC:
/* 4CFC */ lw     $t9, GOT_lightSetSky($gp)
/* 4D00 */ ctc1   $t2, $31
/* 4D04 */ andi   $t3, $a3, 0xFF
/* 4D08 */ or     $a3, $t3, $zero
/* 4D0C */ sw     $t4, 0x10($sp)
/* 4D10 */ sw     $t5, 0x14($sp)
/* 4D14 */ sw     $t6, 0x18($sp)
/* 4D18 */ sw     $t0, 0x1C($sp)
/* 4D1C */ sw     $t1, 0x20($sp)
/* 4D20 */ sw     $a0, 0x24($sp)
/* 4D24 */ sw     $a0, 0x68($sp)
/* 4D28 */ sw     $t0, 0x70($sp)
/* 4D2C */ jalr   $t9
/* 4D30 */ sw     $t1, 0x6C($sp)
/* 4D34 */ lw     $gp, 0x30($sp)
/* 4D38 */ addiu  $a3, $zero, 0x64
/* 4D3C */ lw     $v0, GOT_data($gp)
/* 4D40 */ lw     $t9, GOT_shadowSetLight($gp)
/* 4D44 */ addiu  $v0, $v0, %lo(data_18)
/* 4D48 */ lwc1   $f12, 0x0($v0)
/* 4D4C */ lwc1   $f14, 0x4($v0)
/* 4D50 */ jalr   $t9
/* 4D54 */ lw     $a2, 0x8($v0)
/* 4D58 */ lw     $gp, 0x30($sp)
/* 4D5C */ addiu  $a3, $zero, 0x1
/* 4D60 */ lw     $t7, GOT_gDLL_minic($gp)
/* 4D64 */ lw     $v0, GOT_data($gp)
/* 4D68 */ lw     $t7, 0x0($t7)
/* 4D6C */ addiu  $v0, $v0, %lo(data_18)
/* 4D70 */ lwc1   $f12, 0x0($v0)
/* 4D74 */ lw     $t8, 0x0($t7)
/* 4D78 */ lwc1   $f14, 0x4($v0)
/* 4D7C */ lw     $a2, 0x8($v0)
/* 4D80 */ lw     $t9, 0x18($t8)  # gDLL_minic[5]
/* 4D84 */ jalr   $t9
/* 4D88 */ nop
/* 4D8C */ lw     $gp, 0x30($sp)
/* 4D90 */ lui    $at, 0x3F80
/* 4D94 */ mtc1   $at, $f8
/* 4D98 */ lw     $at, GOT_D_80090CAC($gp)
/* 4D9C */ b      .L5114
/* 4DA0 */ swc1   $f8, 0x0($at)
.L4DA4:
/* 4DA4 */ lw     $t2, GOT_data($gp)
/* 4DA8 */ lui    $at, 0x437F
/* 4DAC */ mtc1   $at, $f4
/* 4DB0 */ lh     $t2, %lo(data_68)($t2)
/* 4DB4 */ lui    $at, 0x3F80
/* 4DB8 */ mtc1   $at, $f8
/* 4DBC */ mtc1   $t2, $f6
/* 4DC0 */ lw     $at, GOT_D_80090CAC($gp)
/* 4DC4 */ addiu  $t7, $zero, -0x1E
/* 4DC8 */ cvt.s.w $f10, $f6
/* 4DCC */ addiu  $t4, $zero, 0xFF
/* 4DD0 */ addiu  $t5, $zero, 0x3C
/* 4DD4 */ addiu  $t6, $zero, -0x1E
/* 4DD8 */ div.s  $f0, $f10, $f4
/* 4DDC */ sub.s  $f6, $f8, $f0
/* 4DE0 */ swc1   $f6, 0x0($at)
/* 4DE4 */ lui    $at, 0x3F80
/* 4DE8 */ mtc1   $at, $f10
/* 4DEC */ lui    $at, 0x4320
/* 4DF0 */ c.eq.s $f0, $f10
/* 4DF4 */ nop
/* 4DF8 */ bc1t   .L4F8C
/* 4DFC */ nop
/* 4E00 */ lw     $v0, GOT_data($gp)
/* 4E04 */ lw     $v1, GOT_data($gp)
/* 4E08 */ lui    $at, 0x4320
/* 4E0C */ addiu  $v0, $v0, %lo(data_24)
/* 4E10 */ addiu  $v1, $v1, %lo(data_18)
/* 4E14 */ lwc1   $f16, 0x0($v1)
/* 4E18 */ lwc1   $f4, 0x0($v0)
/* 4E1C */ lwc1   $f18, 0x4($v1)
/* 4E20 */ lwc1   $f10, 0x4($v0)
/* 4E24 */ sub.s  $f8, $f4, $f16
/* 4E28 */ lwc1   $f2, 0x8($v1)
/* 4E2C */ addiu  $a3, $zero, 0x1
/* 4E30 */ sub.s  $f4, $f10, $f18
/* 4E34 */ mul.s  $f6, $f8, $f0
/* 4E38 */ add.s  $f12, $f6, $f16
/* 4E3C */ lwc1   $f6, 0x8($v0)
/* 4E40 */ mul.s  $f8, $f4, $f0
/* 4E44 */ sub.s  $f10, $f6, $f2
/* 4E48 */ mtc1   $at, $f6
/* 4E4C */ lui    $at, 0x41F0
/* 4E50 */ mul.s  $f4, $f10, $f0
/* 4E54 */ add.s  $f14, $f8, $f18
/* 4E58 */ mtc1   $at, $f10
/* 4E5C */ lui    $at, 0x4F00
/* 4E60 */ add.s  $f8, $f4, $f2
/* 4E64 */ mul.s  $f4, $f14, $f10
/* 4E68 */ swc1   $f8, 0x80($sp)
/* 4E6C */ mfc1   $a2, $f8
/* 4E70 */ sub.s  $f8, $f6, $f4
/* 4E74 */ cfc1   $t3, $31
/* 4E78 */ ctc1   $a3, $31
/* 4E7C */ nop
/* 4E80 */ cvt.w.s $f10, $f8
/* 4E84 */ cfc1   $a3, $31
/* 4E88 */ nop
/* 4E8C */ andi   $a3, $a3, 0x78
/* 4E90 */ beql   $a3, $zero, .L4EE0
/* 4E94 */ mfc1   $a3, $f10
/* 4E98 */ mtc1   $at, $f10
/* 4E9C */ addiu  $a3, $zero, 0x1
/* 4EA0 */ sub.s  $f10, $f8, $f10
/* 4EA4 */ ctc1   $a3, $31
/* 4EA8 */ nop
/* 4EAC */ cvt.w.s $f10, $f10
/* 4EB0 */ cfc1   $a3, $31
/* 4EB4 */ nop
/* 4EB8 */ andi   $a3, $a3, 0x78
/* 4EBC */ bnez   $a3, .L4ED4
/* 4EC0 */ nop
/* 4EC4 */ mfc1   $a3, $f10
/* 4EC8 */ lui    $at, 0x8000
/* 4ECC */ b      .L4EEC
/* 4ED0 */ or     $a3, $a3, $at
.L4ED4:
/* 4ED4 */ b      .L4EEC
/* 4ED8 */ addiu  $a3, $zero, -0x1
/* 4EDC */ mfc1   $a3, $f10
.L4EE0:
/* 4EE0 */ nop
/* 4EE4 */ bltz   $a3, .L4ED4
/* 4EE8 */ nop
.L4EEC:
/* 4EEC */ lw     $t9, GOT_lightSetSky($gp)
/* 4EF0 */ ctc1   $t3, $31
/* 4EF4 */ andi   $t4, $a3, 0xFF
/* 4EF8 */ addiu  $t5, $zero, 0xFF
/* 4EFC */ addiu  $t6, $zero, 0x3C
/* 4F00 */ sw     $t6, 0x14($sp)
/* 4F04 */ sw     $t5, 0x10($sp)
/* 4F08 */ or     $a3, $t4, $zero
/* 4F0C */ sw     $t7, 0x18($sp)
/* 4F10 */ sw     $t0, 0x1C($sp)
/* 4F14 */ sw     $t1, 0x20($sp)
/* 4F18 */ sw     $a0, 0x24($sp)
/* 4F1C */ sw     $a0, 0x68($sp)
/* 4F20 */ sw     $t0, 0x70($sp)
/* 4F24 */ sw     $t1, 0x6C($sp)
/* 4F28 */ swc1   $f12, 0x78($sp)
/* 4F2C */ jalr   $t9
/* 4F30 */ swc1   $f14, 0x7C($sp)
/* 4F34 */ lw     $gp, 0x30($sp)
/* 4F38 */ lwc1   $f12, 0x78($sp)
/* 4F3C */ lwc1   $f14, 0x7C($sp)
/* 4F40 */ lw     $t9, GOT_shadowSetLight($gp)
/* 4F44 */ lw     $a2, 0x80($sp)
/* 4F48 */ addiu  $a3, $zero, 0x64
/* 4F4C */ jalr   $t9
/* 4F50 */ nop
/* 4F54 */ lw     $gp, 0x30($sp)
/* 4F58 */ or     $a3, $zero, $zero
/* 4F5C */ lw     $t8, GOT_gDLL_minic($gp)
/* 4F60 */ lw     $at, GOT_data($gp)
/* 4F64 */ lw     $t8, 0x0($t8)
/* 4F68 */ lwc1   $f12, %lo(data_18)($at)
/* 4F6C */ lwc1   $f14, %lo(data_1C)($at)
/* 4F70 */ lw     $t9, 0x0($t8)
/* 4F74 */ lw     $a2, %lo(data_20)($at)
/* 4F78 */ lw     $t9, 0x18($t9)  # gDLL_minic[5]
/* 4F7C */ jalr   $t9
/* 4F80 */ nop
/* 4F84 */ b      .L50C4
/* 4F88 */ lw     $gp, 0x30($sp)
.L4F8C:
/* 4F8C */ lw     $v0, GOT_data($gp)
/* 4F90 */ mtc1   $at, $f6
/* 4F94 */ lui    $at, 0x41F0
/* 4F98 */ addiu  $v0, $v0, %lo(data_24)
/* 4F9C */ lwc1   $f14, 0x4($v0)
/* 4FA0 */ mtc1   $at, $f4
/* 4FA4 */ addiu  $a3, $zero, 0x1
/* 4FA8 */ lui    $at, 0x4F00
/* 4FAC */ mul.s  $f8, $f14, $f4
/* 4FB0 */ lwc1   $f12, 0x0($v0)
/* 4FB4 */ lw     $a2, 0x8($v0)
/* 4FB8 */ sub.s  $f10, $f6, $f8
/* 4FBC */ cfc1   $t2, $31
/* 4FC0 */ ctc1   $a3, $31
/* 4FC4 */ nop
/* 4FC8 */ cvt.w.s $f4, $f10
/* 4FCC */ cfc1   $a3, $31
/* 4FD0 */ nop
/* 4FD4 */ andi   $a3, $a3, 0x78
/* 4FD8 */ beql   $a3, $zero, .L5028
/* 4FDC */ mfc1   $a3, $f4
/* 4FE0 */ mtc1   $at, $f4
/* 4FE4 */ addiu  $a3, $zero, 0x1
/* 4FE8 */ sub.s  $f4, $f10, $f4
/* 4FEC */ ctc1   $a3, $31
/* 4FF0 */ nop
/* 4FF4 */ cvt.w.s $f4, $f4
/* 4FF8 */ cfc1   $a3, $31
/* 4FFC */ nop
/* 5000 */ andi   $a3, $a3, 0x78
/* 5004 */ bnez   $a3, .L501C
/* 5008 */ nop
/* 500C */ mfc1   $a3, $f4
/* 5010 */ lui    $at, 0x8000
/* 5014 */ b      .L5034
/* 5018 */ or     $a3, $a3, $at
.L501C:
/* 501C */ b      .L5034
/* 5020 */ addiu  $a3, $zero, -0x1
/* 5024 */ mfc1   $a3, $f4
.L5028:
/* 5028 */ nop
/* 502C */ bltz   $a3, .L501C
/* 5030 */ nop
.L5034:
/* 5034 */ lw     $t9, GOT_lightSetSky($gp)
/* 5038 */ ctc1   $t2, $31
/* 503C */ andi   $t3, $a3, 0xFF
/* 5040 */ or     $a3, $t3, $zero
/* 5044 */ sw     $t4, 0x10($sp)
/* 5048 */ sw     $t5, 0x14($sp)
/* 504C */ sw     $t6, 0x18($sp)
/* 5050 */ sw     $t0, 0x1C($sp)
/* 5054 */ sw     $t1, 0x20($sp)
/* 5058 */ sw     $a0, 0x24($sp)
/* 505C */ sw     $a0, 0x68($sp)
/* 5060 */ sw     $t0, 0x70($sp)
/* 5064 */ jalr   $t9
/* 5068 */ sw     $t1, 0x6C($sp)
/* 506C */ lw     $gp, 0x30($sp)
/* 5070 */ addiu  $a3, $zero, 0x64
/* 5074 */ lw     $v0, GOT_data($gp)
/* 5078 */ lw     $t9, GOT_shadowSetLight($gp)
/* 507C */ addiu  $v0, $v0, %lo(data_24)
/* 5080 */ lwc1   $f12, 0x0($v0)
/* 5084 */ lwc1   $f14, 0x4($v0)
/* 5088 */ jalr   $t9
/* 508C */ lw     $a2, 0x8($v0)
/* 5090 */ lw     $gp, 0x30($sp)
/* 5094 */ or     $a3, $zero, $zero
/* 5098 */ lw     $t7, GOT_gDLL_minic($gp)
/* 509C */ lw     $at, GOT_data($gp)
/* 50A0 */ lw     $t7, 0x0($t7)
/* 50A4 */ lwc1   $f12, %lo(data_24)($at)
/* 50A8 */ lwc1   $f14, %lo(data_28)($at)
/* 50AC */ lw     $t8, 0x0($t7)
/* 50B0 */ lw     $a2, %lo(data_2C)($at)
/* 50B4 */ lw     $t9, 0x18($t8)  # gDLL_minic[5]
/* 50B8 */ jalr   $t9
/* 50BC */ nop
/* 50C0 */ lw     $gp, 0x30($sp)
.L50C4:
/* 50C4 */ lw     $v0, GOT_D_80090CAC($gp)
/* 50C8 */ mtc1   $zero, $f6
/* 50CC */ lui    $at, 0x3F80
/* 50D0 */ lwc1   $f0, 0x0($v0)
/* 50D4 */ c.lt.s $f0, $f6
/* 50D8 */ nop
/* 50DC */ bc1fl  .L50F4
/* 50E0 */ mtc1   $at, $f10
/* 50E4 */ mtc1   $zero, $f8
/* 50E8 */ b      .L5114
/* 50EC */ swc1   $f8, 0x0($v0)
/* 50F0 */ mtc1   $at, $f10
.L50F4:
/* 50F4 */ lui    $at, 0x3F80
/* 50F8 */ c.lt.s $f10, $f0
/* 50FC */ nop
/* 5100 */ bc1fl  .L5118
/* 5104 */ lw     $ra, 0x34($sp)
/* 5108 */ mtc1   $at, $f4
/* 510C */ nop
/* 5110 */ swc1   $f4, 0x0($v0)
.L5114:
/* 5114 */ lw     $ra, 0x34($sp)
.L5118:
/* 5118 */ addiu  $sp, $sp, 0x90
/* 511C */ jr     $ra
/* 5120 */ nop

# Is the sun on the screen and not covered? Sets the strength of the glare.
glabel newdayUpdateGlare
/* 5124 */ lui    $gp, 0x0
/* 5128 */ ori    $gp, $gp, 0x0
/* 512C */ nop
/* 5130 */ addiu  $sp, $sp, -0xC8
/* 5134 */ sw     $ra, 0x24($sp)
/* 5138 */ sw     $gp, 0x20($sp)
/* 513C */ sw     $s0, 0x1C($sp)
/* 5140 */ swc1   $f12, 0xC8($sp)
/* 5144 */ swc1   $f14, 0xCC($sp)
/* 5148 */ sw     $a2, 0xD0($sp)
/* 514C */ lw     $t7, GOT_data($gp)
/* 5150 */ addiu  $t6, $sp, 0x50
/* 5154 */ addiu  $t7, $t7, %lo(data_294)
/* 5158 */ lw     $at, 0x0($t7)
/* 515C */ lw     $t2, 0x4($t7)
/* 5160 */ sw     $at, 0x0($t6)
/* 5164 */ lw     $at, 0x8($t7)
/* 5168 */ sw     $t2, 0x4($t6)
/* 516C */ sw     $at, 0x8($t6)
/* 5170 */ lw     $t9, GOT_camGetView($gp)
/* 5174 */ jalr   $t9
/* 5178 */ nop
/* 517C */ lw     $gp, 0x20($sp)
/* 5180 */ or     $s0, $v0, $zero
/* 5184 */ lw     $t9, GOT_objGetPlayer($gp)
/* 5188 */ jalr   $t9
/* 518C */ nop
/* 5190 */ lw     $gp, 0x20($sp)
/* 5194 */ mtc1   $zero, $f4
/* 5198 */ lw     $v1, GOT_data($gp)
/* 519C */ swc1   $f4, 0x34($sp)
/* 51A0 */ lw     $v1, %lo(data_C0)($v1)
/* 51A4 */ bnez   $v1, .L5278
/* 51A8 */ nop
/* 51AC */ lw     $t9, GOT_objNewPlacement($gp)
/* 51B0 */ addiu  $a0, $zero, 0x2C
/* 51B4 */ addiu  $a1, $zero, 0xD4
/* 51B8 */ jalr   $t9
/* 51BC */ sw     $v0, 0x48($sp)
/* 51C0 */ lw     $gp, 0x20($sp)
/* 51C4 */ lw     $t0, 0x48($sp)
/* 51C8 */ addiu  $v1, $zero, 0xFF
/* 51CC */ addiu  $t1, $zero, 0x1
/* 51D0 */ addiu  $t3, $zero, 0x2
/* 51D4 */ sb     $v1, 0x6($v0)
/* 51D8 */ sb     $v1, 0x7($v0)
/* 51DC */ sb     $t3, 0x4($v0)
/* 51E0 */ sb     $t1, 0x5($v0)
/* 51E4 */ lwc1   $f6, 0xC($s0)
/* 51E8 */ addiu  $t4, $zero, 0x7DC
/* 51EC */ addiu  $t5, $zero, -0x1
/* 51F0 */ swc1   $f6, 0x8($v0)
/* 51F4 */ lwc1   $f8, 0x10($s0)
/* 51F8 */ addiu  $t9, $zero, 0x53D
/* 51FC */ addiu  $t8, $zero, 0x1
/* 5200 */ swc1   $f8, 0xC($v0)
/* 5204 */ lwc1   $f10, 0x14($s0)
/* 5208 */ sh     $t4, 0x1E($v0)
/* 520C */ sh     $t5, 0x20($v0)
/* 5210 */ sb     $zero, 0x24($v0)
/* 5214 */ sb     $t1, 0x28($v0)
/* 5218 */ sb     $zero, 0x23($v0)
/* 521C */ sb     $zero, 0x22($v0)
/* 5220 */ sb     $zero, 0x25($v0)
/* 5224 */ sb     $zero, 0x26($v0)
/* 5228 */ sb     $zero, 0x27($v0)
/* 522C */ sb     $zero, 0x18($v0)
/* 5230 */ sb     $zero, 0x19($v0)
/* 5234 */ sh     $t9, 0x1A($v0)
/* 5238 */ sh     $t8, 0x1C($v0)
/* 523C */ swc1   $f10, 0x10($v0)
/* 5240 */ lw     $t9, GOT_objCreate($gp)
/* 5244 */ lw     $t6, 0x30($t0)
/* 5248 */ lb     $a2, 0xAC($t0)
/* 524C */ or     $a0, $v0, $zero
/* 5250 */ addiu  $a1, $zero, 0x5
/* 5254 */ addiu  $a3, $zero, -0x1
/* 5258 */ jalr   $t9
/* 525C */ sw     $t6, 0x10($sp)
/* 5260 */ lw     $gp, 0x20($sp)
/* 5264 */ or     $v1, $v0, $zero
/* 5268 */ lw     $a0, GOT_data($gp)
/* 526C */ addiu  $a0, $a0, %lo(data_C0)
/* 5270 */ beqz   $v0, .L56E4
/* 5274 */ sw     $v0, 0x0($a0)
.L5278:
/* 5278 */ beqz   $v1, .L56E4
/* 527C */ lwc1   $f14, 0xCC($sp)
/* 5280 */ lw     $at, GOT_D_80092A70($gp)
/* 5284 */ lwc1   $f18, 0xD0($sp)
/* 5288 */ lwc1   $f16, 0xC8($sp)
/* 528C */ lwc1   $f4, 0x0($at)
/* 5290 */ lw     $at, GOT_D_80092A74($gp)
/* 5294 */ lw     $t9, GOT_camProject($gp)
/* 5298 */ sub.s  $f12, $f16, $f4
/* 529C */ lwc1   $f6, 0x0($at)
/* 52A0 */ lui    $at, 0x3F80
/* 52A4 */ mtc1   $at, $f8
/* 52A8 */ sub.s  $f2, $f18, $f6
/* 52AC */ addiu  $t7, $sp, 0x78
/* 52B0 */ addiu  $t2, $sp, 0x74
/* 52B4 */ swc1   $f14, 0xC0($sp)
/* 52B8 */ mfc1   $a2, $f2
/* 52BC */ sh     $zero, 0xB0($sp)
/* 52C0 */ sh     $zero, 0xB4($sp)
/* 52C4 */ sh     $zero, 0xB2($sp)
/* 52C8 */ sw     $t2, 0x14($sp)
/* 52CC */ sw     $t7, 0x10($sp)
/* 52D0 */ swc1   $f2, 0x5C($sp)
/* 52D4 */ swc1   $f12, 0x64($sp)
/* 52D8 */ addiu  $a3, $sp, 0x7C
/* 52DC */ swc1   $f18, 0xC4($sp)
/* 52E0 */ swc1   $f16, 0xBC($sp)
/* 52E4 */ jalr   $t9
/* 52E8 */ swc1   $f8, 0xB8($sp)
/* 52EC */ lw     $gp, 0x20($sp)
/* 52F0 */ addiu  $t3, $sp, 0x90
/* 52F4 */ sw     $t3, 0x10($sp)
/* 52F8 */ lw     $t9, GOT_camToScreen($gp)
/* 52FC */ lwc1   $f12, 0x7C($sp)
/* 5300 */ lwc1   $f14, 0x78($sp)
/* 5304 */ lw     $a2, 0x74($sp)
/* 5308 */ addiu  $a3, $sp, 0x94
/* 530C */ jalr   $t9
/* 5310 */ sw     $zero, 0x14($sp)
/* 5314 */ lw     $a0, 0x94($sp)
/* 5318 */ lw     $gp, 0x20($sp)
/* 531C */ bltz   $a0, .L53AC
/* 5320 */ slti   $at, $a0, 0x141
/* 5324 */ beqz   $at, .L53AC
/* 5328 */ lw     $t4, 0x90($sp)
/* 532C */ bltz   $t4, .L53AC
/* 5330 */ slti   $at, $a0, 0xF1
/* 5334 */ beqz   $at, .L53AC
/* 5338 */ addiu  $v0, $a0, -0xA0
/* 533C */ multu  $v0, $v0
/* 5340 */ addiu  $v1, $t4, -0x78
/* 5344 */ mtc1   $zero, $f4
/* 5348 */ mflo   $t5
/* 534C */ nop
/* 5350 */ nop
/* 5354 */ multu  $v1, $v1
/* 5358 */ mflo   $t9
/* 535C */ addu   $t8, $t5, $t9
/* 5360 */ mtc1   $t8, $f10
/* 5364 */ nop
/* 5368 */ cvt.s.w $f12, $f10
/* 536C */ c.eq.s $f4, $f12
/* 5370 */ nop
/* 5374 */ bc1tl  .L53A0
/* 5378 */ mtc1   $zero, $f6
/* 537C */ lw     $t9, GOT_sqrtf($gp)
/* 5380 */ jalr   $t9
/* 5384 */ nop
/* 5388 */ lw     $gp, 0x20($sp)
/* 538C */ lw     $a0, 0x94($sp)
/* 5390 */ lw     $at, GOT_data($gp)
/* 5394 */ b      .L53BC
/* 5398 */ swc1   $f0, %lo(data_C4)($at)
/* 539C */ mtc1   $zero, $f6
.L53A0:
/* 53A0 */ lw     $at, GOT_data($gp)
/* 53A4 */ b      .L53BC
/* 53A8 */ swc1   $f6, %lo(data_C4)($at)
.L53AC:
/* 53AC */ lui    $at, 0x4348
/* 53B0 */ mtc1   $at, $f8
/* 53B4 */ lw     $at, GOT_data($gp)
/* 53B8 */ swc1   $f8, %lo(data_C4)($at)
.L53BC:
/* 53BC */ lw     $t9, GOT_viReadDepth($gp)
/* 53C0 */ lw     $a1, 0x90($sp)
/* 53C4 */ addiu  $a2, $zero, 0x3039
/* 53C8 */ jalr   $t9
/* 53CC */ nop
/* 53D0 */ lw     $gp, 0x20($sp)
/* 53D4 */ addiu  $t6, $sp, 0x6C
/* 53D8 */ addiu  $t7, $sp, 0x68
/* 53DC */ lw     $t9, GOT_camGetDirectionFrom($gp)
/* 53E0 */ sw     $v0, 0x88($sp)
/* 53E4 */ sw     $t7, 0x14($sp)
/* 53E8 */ sw     $t6, 0x10($sp)
/* 53EC */ lwc1   $f12, 0x64($sp)
/* 53F0 */ lwc1   $f14, 0xCC($sp)
/* 53F4 */ lw     $a2, 0x5C($sp)
/* 53F8 */ jalr   $t9
/* 53FC */ addiu  $a3, $sp, 0x70
/* 5400 */ lui    $at, 0x41A0
/* 5404 */ mtc1   $at, $f0
/* 5408 */ lwc1   $f4, 0x70($sp)
/* 540C */ lwc1   $f10, 0x64($sp)
/* 5410 */ lw     $gp, 0x20($sp)
/* 5414 */ mul.s  $f6, $f4, $f0
/* 5418 */ lwc1   $f4, 0xCC($sp)
/* 541C */ lw     $t9, GOT_camProject($gp)
/* 5420 */ addiu  $t2, $sp, 0x78
/* 5424 */ addiu  $t3, $sp, 0x74
/* 5428 */ sw     $t3, 0x14($sp)
/* 542C */ sw     $t2, 0x10($sp)
/* 5430 */ add.s  $f12, $f10, $f6
/* 5434 */ lwc1   $f10, 0x6C($sp)
/* 5438 */ addiu  $a3, $sp, 0x7C
/* 543C */ mul.s  $f6, $f10, $f0
/* 5440 */ lwc1   $f10, 0x5C($sp)
/* 5444 */ swc1   $f12, 0x64($sp)
/* 5448 */ add.s  $f14, $f4, $f6
/* 544C */ lwc1   $f4, 0x68($sp)
/* 5450 */ mul.s  $f6, $f4, $f0
/* 5454 */ add.s  $f4, $f10, $f6
/* 5458 */ mfc1   $a2, $f4
/* 545C */ jalr   $t9
/* 5460 */ swc1   $f4, 0x5C($sp)
/* 5464 */ lw     $gp, 0x20($sp)
/* 5468 */ addiu  $t4, $sp, 0x8C
/* 546C */ sw     $t4, 0x14($sp)
/* 5470 */ lw     $t9, GOT_camToScreen($gp)
/* 5474 */ lwc1   $f12, 0x7C($sp)
/* 5478 */ lwc1   $f14, 0x78($sp)
/* 547C */ lw     $a2, 0x74($sp)
/* 5480 */ or     $a3, $zero, $zero
/* 5484 */ jalr   $t9
/* 5488 */ sw     $zero, 0x10($sp)
/* 548C */ lw     $gp, 0x20($sp)
/* 5490 */ addiu  $a0, $zero, 0x7DC
/* 5494 */ or     $a1, $zero, $zero
/* 5498 */ lw     $t9, GOT_bitTableSet($gp)
/* 549C */ jalr   $t9
/* 54A0 */ nop
/* 54A4 */ lw     $gp, 0x20($sp)
/* 54A8 */ lw     $a0, 0x94($sp)
/* 54AC */ lw     $a1, 0x90($sp)
/* 54B0 */ lw     $t9, GOT_viIsOnScreen($gp)
/* 54B4 */ jalr   $t9
/* 54B8 */ nop
/* 54BC */ beqz   $v0, .L56E4
/* 54C0 */ lw     $gp, 0x20($sp)
/* 54C4 */ lw     $v0, 0x8C($sp)
/* 54C8 */ lw     $t5, 0x88($sp)
/* 54CC */ blez   $v0, .L56E4
/* 54D0 */ slt    $at, $v0, $t5
/* 54D4 */ beql   $at, $zero, .L56E8
/* 54D8 */ lw     $ra, 0x24($sp)
/* 54DC */ lw     $at, GOT_data($gp)
/* 54E0 */ mtc1   $zero, $f10
/* 54E4 */ lwc1   $f0, %lo(data_C4)($at)
/* 54E8 */ lui    $at, 0x4348
/* 54EC */ c.eq.s $f10, $f0
/* 54F0 */ nop
/* 54F4 */ bc1tl  .L5514
/* 54F8 */ mtc1   $zero, $f4
/* 54FC */ mtc1   $at, $f6
/* 5500 */ nop
/* 5504 */ div.s  $f8, $f0, $f6
/* 5508 */ b      .L551C
/* 550C */ swc1   $f8, 0x34($sp)
/* 5510 */ mtc1   $zero, $f4
.L5514:
/* 5514 */ nop
/* 5518 */ swc1   $f4, 0x34($sp)
.L551C:
/* 551C */ lw     $t9, GOT_objGetPlayer($gp)
/* 5520 */ jalr   $t9
/* 5524 */ nop
/* 5528 */ lw     $gp, 0x20($sp)
/* 552C */ addiu  $t9, $zero, -0x1
/* 5530 */ addiu  $t8, $sp, 0x34
/* 5534 */ lw     $t6, GOT_gDLL_partfx($gp)
/* 5538 */ sw     $t8, 0x14($sp)
/* 553C */ sw     $t9, 0x10($sp)
/* 5540 */ lw     $t6, 0x0($t6)
/* 5544 */ lui    $a3, 0x20
/* 5548 */ ori    $a3, $a3, 0x1
/* 554C */ lw     $t7, 0x0($t6)
/* 5550 */ or     $a0, $v0, $zero
/* 5554 */ addiu  $a1, $zero, 0x53C
/* 5558 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 555C */ addiu  $a2, $sp, 0xB0
/* 5560 */ jalr   $t9
/* 5564 */ nop
/* 5568 */ mtc1   $zero, $f0
/* 556C */ lui    $at, 0x447A
/* 5570 */ mtc1   $at, $f10
/* 5574 */ lui    $at, 0x3F80
/* 5578 */ mtc1   $at, $f6
/* 557C */ swc1   $f0, 0x50($sp)
/* 5580 */ swc1   $f0, 0x54($sp)
/* 5584 */ swc1   $f0, 0xA4($sp)
/* 5588 */ swc1   $f0, 0xA8($sp)
/* 558C */ swc1   $f0, 0xAC($sp)
/* 5590 */ swc1   $f10, 0x58($sp)
/* 5594 */ swc1   $f6, 0xA0($sp)
/* 5598 */ lh     $t2, 0x0($s0)
/* 559C */ lw     $gp, 0x20($sp)
/* 55A0 */ addiu  $a0, $sp, 0x98
/* 55A4 */ negu   $t3, $t2
/* 55A8 */ sh     $t3, 0x98($sp)
/* 55AC */ lh     $t4, 0x4($s0)
/* 55B0 */ lw     $t9, GOT_vec3fRotate($gp)
/* 55B4 */ addiu  $a1, $sp, 0x50
/* 55B8 */ sh     $t4, 0x9C($sp)
/* 55BC */ lh     $t5, 0x2($s0)
/* 55C0 */ jalr   $t9
/* 55C4 */ sh     $t5, 0x9A($sp)
/* 55C8 */ lwc1   $f8, 0x50($sp)
/* 55CC */ lwc1   $f4, 0xC($s0)
/* 55D0 */ lwc1   $f6, 0x54($sp)
/* 55D4 */ lw     $gp, 0x20($sp)
/* 55D8 */ add.s  $f10, $f8, $f4
/* 55DC */ lwc1   $f12, 0xC8($sp)
/* 55E0 */ lw     $v0, GOT_data($gp)
/* 55E4 */ swc1   $f10, 0x50($sp)
/* 55E8 */ lwc1   $f8, 0x10($s0)
/* 55EC */ addiu  $v0, $v0, %lo(data_C0)
/* 55F0 */ lw     $t8, 0x0($v0)
/* 55F4 */ add.s  $f4, $f6, $f8
/* 55F8 */ lwc1   $f6, 0x58($sp)
/* 55FC */ swc1   $f4, 0x54($sp)
/* 5600 */ lwc1   $f8, 0x14($s0)
/* 5604 */ add.s  $f4, $f6, $f8
/* 5608 */ swc1   $f4, 0x58($sp)
/* 560C */ swc1   $f10, 0xC($t8)
/* 5610 */ lw     $t6, 0x0($v0)
/* 5614 */ lwc1   $f6, 0x54($sp)
/* 5618 */ swc1   $f6, 0x10($t6)
/* 561C */ lw     $t7, 0x0($v0)
/* 5620 */ lwc1   $f8, 0x58($sp)
/* 5624 */ swc1   $f8, 0x14($t7)
/* 5628 */ lw     $v1, 0x0($v0)
/* 562C */ lwc1   $f10, 0xCC($sp)
/* 5630 */ lw     $t9, GOT_arctan2f($gp)
/* 5634 */ lwc1   $f6, 0x10($v1)
/* 5638 */ lwc1   $f4, 0xC($v1)
/* 563C */ sub.s  $f8, $f10, $f6
/* 5640 */ sub.s  $f12, $f12, $f4
/* 5644 */ swc1   $f8, 0xCC($sp)
/* 5648 */ lwc1   $f4, 0xD0($sp)
/* 564C */ lwc1   $f10, 0x14($v1)
/* 5650 */ swc1   $f12, 0xC8($sp)
/* 5654 */ sub.s  $f14, $f4, $f10
/* 5658 */ jalr   $t9
/* 565C */ swc1   $f14, 0xD0($sp)
/* 5660 */ mtc1   $v0, $f8
/* 5664 */ lw     $gp, 0x20($sp)
/* 5668 */ lwc1   $f12, 0xC8($sp)
/* 566C */ cvt.s.w $f4, $f8
/* 5670 */ lw     $t9, GOT_arctan2f($gp)
/* 5674 */ lwc1   $f14, 0xCC($sp)
/* 5678 */ jalr   $t9
/* 567C */ swc1   $f4, 0x40($sp)
/* 5680 */ mtc1   $v0, $f8
/* 5684 */ lwc1   $f10, 0x40($sp)
/* 5688 */ lw     $gp, 0x20($sp)
/* 568C */ cvt.s.w $f4, $f8
/* 5690 */ addiu  $a0, $zero, 0x7DC
/* 5694 */ lw     $t3, GOT_data($gp)
/* 5698 */ lw     $t9, GOT_data($gp)
/* 569C */ addiu  $a1, $zero, 0x1
/* 56A0 */ trunc.w.s $f6, $f10
/* 56A4 */ lw     $t3, %lo(data_C0)($t3)
/* 56A8 */ trunc.w.s $f10, $f4
/* 56AC */ mfc1   $t2, $f6
/* 56B0 */ mfc1   $t6, $f10
/* 56B4 */ sh     $t2, 0x0($t3)
/* 56B8 */ lw     $t9, %lo(data_C0)($t9)
/* 56BC */ lw     $t3, GOT_data($gp)
/* 56C0 */ negu   $t7, $t6
/* 56C4 */ sh     $t7, 0x2($t9)
/* 56C8 */ lh     $t2, 0x4($s0)
/* 56CC */ lw     $t3, %lo(data_C0)($t3)
/* 56D0 */ sh     $t2, 0x4($t3)
/* 56D4 */ lw     $t9, GOT_bitTableSet($gp)
/* 56D8 */ jalr   $t9
/* 56DC */ nop
/* 56E0 */ lw     $gp, 0x20($sp)
.L56E4:
/* 56E4 */ lw     $ra, 0x24($sp)
.L56E8:
/* 56E8 */ lw     $s0, 0x1C($sp)
/* 56EC */ addiu  $sp, $sp, 0xC8
/* 56F0 */ jr     $ra
/* 56F4 */ nop

# Fog colour from the strength of the glare.
glabel newdaySetGlareFog
/* 56F8 */ lui    $gp, 0x0
/* 56FC */ ori    $gp, $gp, 0x0
/* 5700 */ nop
/* 5704 */ addiu  $sp, $sp, -0x28
/* 5708 */ mtc1   $zero, $f2
/* 570C */ sw     $ra, 0x24($sp)
/* 5710 */ sw     $gp, 0x20($sp)
/* 5714 */ lw     $t6, GOT_data($gp)
/* 5718 */ lw     $at, GOT_data($gp)
/* 571C */ lbu    $t6, %lo(data_2A4)($t6)
/* 5720 */ addiu  $t7, $t6, 0x1
/* 5724 */ sb     $t7, %lo(data_2A4)($at)
/* 5728 */ lw     $at, GOT_data($gp)
/* 572C */ lwc1   $f4, %lo(data_C4)($at)
/* 5730 */ lui    $at, 0x4348
/* 5734 */ mtc1   $at, $f6
/* 5738 */ lui    $at, 0x437F
/* 573C */ div.s  $f0, $f4, $f6
/* 5740 */ c.lt.s $f0, $f2
/* 5744 */ nop
/* 5748 */ bc1fl  .L5758
/* 574C */ c.eq.s $f0, $f2
/* 5750 */ mov.s  $f0, $f2
/* 5754 */ c.eq.s $f0, $f2
.L5758:
/* 5758 */ nop
/* 575C */ bc1fl  .L5770
/* 5760 */ mtc1   $at, $f8
/* 5764 */ b      .L57B0
/* 5768 */ or     $v0, $zero, $zero
/* 576C */ mtc1   $at, $f8
.L5770:
/* 5770 */ addiu  $t2, $zero, 0xFF
/* 5774 */ addiu  $a1, $zero, 0xFF
/* 5778 */ mul.s  $f10, $f0, $f8
/* 577C */ addiu  $a2, $zero, 0xFF
/* 5780 */ addiu  $a3, $zero, 0xDC
/* 5784 */ trunc.w.s $f16, $f10
/* 5788 */ mfc1   $t9, $f16
/* 578C */ nop
/* 5790 */ sll    $t0, $t9, 16
/* 5794 */ lw     $t9, GOT_dlSetFogColour($gp)
/* 5798 */ sra    $t1, $t0, 16
/* 579C */ subu   $t3, $t2, $t1
/* 57A0 */ jalr   $t9
/* 57A4 */ sw     $t3, 0x10($sp)
/* 57A8 */ lw     $gp, 0x20($sp)
/* 57AC */ addiu  $v0, $zero, 0x1
.L57B0:
/* 57B0 */ lw     $ra, 0x24($sp)
/* 57B4 */ addiu  $sp, $sp, 0x28
/* 57B8 */ jr     $ra
/* 57BC */ nop

# Clears the day-cycle lists and reads the number of the day from game bit 0x2BA.
glabel newdayInitCycle
/* 57C0 */ lui    $gp, 0x0
/* 57C4 */ ori    $gp, $gp, 0x0
/* 57C8 */ nop
/* 57CC */ addiu  $sp, $sp, -0x20
/* 57D0 */ sw     $ra, 0x1C($sp)
/* 57D4 */ sw     $gp, 0x18($sp)
/* 57D8 */ lw     $t9, GOT_bzero($gp)
/* 57DC */ lw     $a0, GOT_bss($gp)
/* 57E0 */ addiu  $a1, $zero, 0x28
/* 57E4 */ jalr   $t9
/* 57E8 */ addiu  $a0, $a0, %lo(bss_0)
/* 57EC */ lw     $gp, 0x18($sp)
/* 57F0 */ addiu  $a0, $zero, 0x2BA
/* 57F4 */ lw     $t9, GOT_bitTableGet($gp)
/* 57F8 */ jalr   $t9
/* 57FC */ nop
/* 5800 */ lw     $gp, 0x18($sp)
/* 5804 */ lw     $ra, 0x1C($sp)
/* 5808 */ lw     $at, GOT_bss($gp)
/* 580C */ sb     $v0, %lo(bss_26)($at)
/* 5810 */ jr     $ra
/* 5814 */ addiu  $sp, $sp, 0x20

# At each change of day and night: starts the next effects, lights and music in steps.
glabel newdayUpdateCycle
/* 5818 */ lui    $gp, 0x0
/* 581C */ ori    $gp, $gp, 0x0
/* 5820 */ nop
/* 5824 */ addiu  $sp, $sp, -0x40
/* 5828 */ sw     $ra, 0x24($sp)
/* 582C */ sw     $gp, 0x20($sp)
/* 5830 */ sw     $s0, 0x1C($sp)
/* 5834 */ lw     $t9, GOT_func_8001EBE0($gp)
/* 5838 */ jalr   $t9
/* 583C */ nop
/* 5840 */ beqz   $v0, .L585C
/* 5844 */ lw     $gp, 0x20($sp)
/* 5848 */ lw     $s0, GOT_bss($gp)
/* 584C */ addiu  $s0, $s0, %lo(bss_0)
/* 5850 */ lbu    $t6, 0x27($s0)
/* 5854 */ ori    $t7, $t6, 0x10
/* 5858 */ sb     $t7, 0x27($s0)
.L585C:
/* 585C */ lw     $t8, GOT_gDLL_newday($gp)
/* 5860 */ lw     $s0, GOT_bss($gp)
/* 5864 */ addiu  $a0, $sp, 0x38
/* 5868 */ lw     $t8, 0x0($t8)
/* 586C */ addiu  $s0, $s0, %lo(bss_0)
/* 5870 */ lw     $t9, 0x0($t8)
/* 5874 */ lw     $t9, 0x24($t9)  # gDLL_newday[8]
/* 5878 */ jalr   $t9
/* 587C */ nop
/* 5880 */ lbu    $t0, 0x25($s0)
/* 5884 */ andi   $v1, $v0, 0xFF
/* 5888 */ lw     $gp, 0x20($sp)
/* 588C */ bne    $t0, $v1, .L58A4
/* 5890 */ sb     $v0, 0x3F($sp)
/* 5894 */ lbu    $t1, 0x27($s0)
/* 5898 */ andi   $t2, $t1, 0x10
/* 589C */ beql   $t2, $zero, .L58BC
/* 58A0 */ lb     $v0, 0x24($s0)
.L58A4:
/* 58A4 */ lbu    $t4, 0x27($s0)
/* 58A8 */ addiu  $t3, $zero, 0x3C
/* 58AC */ sb     $t3, 0x24($s0)
/* 58B0 */ andi   $t5, $t4, 0xFFEF
/* 58B4 */ sb     $t5, 0x27($s0)
/* 58B8 */ lb     $v0, 0x24($s0)
.L58BC:
/* 58BC */ blez   $v0, .L5D08
/* 58C0 */ addiu  $t6, $v0, -0x1
/* 58C4 */ bnez   $v1, .L5B60
/* 58C8 */ sb     $t6, 0x24($s0)
/* 58CC */ lb     $t7, 0x24($s0)
/* 58D0 */ addiu  $t8, $t7, -0x9
/* 58D4 */ sltiu  $at, $t8, 0x33
/* 58D8 */ beql   $at, $zero, .L5B64
/* 58DC */ lb     $t4, 0x24($s0)
/* 58E0 */ lw     $at, GOT_ro($gp)
/* 58E4 */ sll    $t8, $t8, 2
/* 58E8 */ addu   $at, $at, $t8
/* 58EC */ lw     $t8, %lo(jtbl_B8)($at)
/* 58F0 */ addu   $t8, $t8, $gp
/* 58F4 */ jr     $t8
/* 58F8 */ nop
.L58FC:
/* 58FC */ lbu    $t9, 0x26($s0)
/* 5900 */ lbu    $v0, 0x27($s0)
/* 5904 */ addiu  $t0, $t9, 0x1
/* 5908 */ andi   $t1, $t0, 0xFF
/* 590C */ slti   $at, $t1, 0x1C
/* 5910 */ bnez   $at, .L591C
/* 5914 */ sb     $t0, 0x26($s0)
/* 5918 */ sb     $zero, 0x26($s0)
.L591C:
/* 591C */ andi   $t2, $v0, 0x1
/* 5920 */ beqz   $t2, .L5968
/* 5924 */ nop
/* 5928 */ lw     $t9, GOT_func_8001EBE0($gp)
/* 592C */ jalr   $t9
/* 5930 */ nop
/* 5934 */ bnez   $v0, .L5968
/* 5938 */ lw     $gp, 0x20($sp)
/* 593C */ lbu    $t4, 0x26($s0)
/* 5940 */ lw     $t3, 0xC($s0)
/* 5944 */ lw     $t9, GOT_envFxActionStart($gp)
/* 5948 */ sll    $t5, $t4, 1
/* 594C */ addu   $t6, $t3, $t5
/* 5950 */ lhu    $a2, 0x0($t6)
/* 5954 */ or     $a0, $zero, $zero
/* 5958 */ or     $a1, $zero, $zero
/* 595C */ jalr   $t9
/* 5960 */ or     $a3, $zero, $zero
/* 5964 */ lw     $gp, 0x20($sp)
.L5968:
/* 5968 */ lw     $t9, GOT_bitTableSet($gp)
/* 596C */ addiu  $a0, $zero, 0x2BA
/* 5970 */ lbu    $a1, 0x26($s0)
/* 5974 */ jalr   $t9
/* 5978 */ nop
/* 597C */ b      .L5B60
/* 5980 */ lw     $gp, 0x20($sp)
.L5984:
/* 5984 */ lbu    $t7, 0x27($s0)
/* 5988 */ andi   $t8, $t7, 0x1
/* 598C */ beql   $t8, $zero, .L5B64
/* 5990 */ lb     $t4, 0x24($s0)
/* 5994 */ lbu    $t0, 0x26($s0)
/* 5998 */ lw     $t9, 0x4($s0)
/* 599C */ sll    $t1, $t0, 1
/* 59A0 */ addu   $t2, $t9, $t1
/* 59A4 */ lhu    $t4, 0x0($t2)
/* 59A8 */ beql   $t4, $zero, .L5B64
/* 59AC */ lb     $t4, 0x24($s0)
/* 59B0 */ lw     $t9, GOT_func_8001EBE0($gp)
/* 59B4 */ jalr   $t9
/* 59B8 */ nop
/* 59BC */ bnez   $v0, .L5B60
/* 59C0 */ lw     $gp, 0x20($sp)
/* 59C4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 59C8 */ jalr   $t9
/* 59CC */ nop
/* 59D0 */ lw     $gp, 0x20($sp)
/* 59D4 */ lbu    $t5, 0x26($s0)
/* 59D8 */ lw     $t3, 0x4($s0)
/* 59DC */ lw     $t9, GOT_envFxActionStart($gp)
/* 59E0 */ sll    $t6, $t5, 1
/* 59E4 */ addu   $t7, $t3, $t6
/* 59E8 */ lhu    $a2, 0x0($t7)
/* 59EC */ or     $a0, $v0, $zero
/* 59F0 */ or     $a1, $v0, $zero
/* 59F4 */ jalr   $t9
/* 59F8 */ or     $a3, $zero, $zero
/* 59FC */ b      .L5B60
/* 5A00 */ lw     $gp, 0x20($sp)
.L5A04:
/* 5A04 */ lbu    $t8, 0x27($s0)
/* 5A08 */ andi   $t0, $t8, 0x1
/* 5A0C */ beql   $t0, $zero, .L5B64
/* 5A10 */ lb     $t4, 0x24($s0)
/* 5A14 */ lw     $t9, GOT_func_8001EBE0($gp)
/* 5A18 */ jalr   $t9
/* 5A1C */ nop
/* 5A20 */ bnez   $v0, .L5B60
/* 5A24 */ lw     $gp, 0x20($sp)
/* 5A28 */ lbu    $t1, 0x26($s0)
/* 5A2C */ lw     $t9, 0x0($s0)
/* 5A30 */ or     $a0, $zero, $zero
/* 5A34 */ sll    $t2, $t1, 1
/* 5A38 */ addu   $t4, $t9, $t2
/* 5A3C */ lw     $t9, GOT_envFxActionStart($gp)
/* 5A40 */ lhu    $a2, 0x0($t4)
/* 5A44 */ or     $a1, $zero, $zero
/* 5A48 */ jalr   $t9
/* 5A4C */ or     $a3, $zero, $zero
/* 5A50 */ b      .L5B60
/* 5A54 */ lw     $gp, 0x20($sp)
.L5A58:
/* 5A58 */ lbu    $t5, 0x27($s0)
/* 5A5C */ andi   $t3, $t5, 0x1
/* 5A60 */ beql   $t3, $zero, .L5B64
/* 5A64 */ lb     $t4, 0x24($s0)
/* 5A68 */ lw     $t9, GOT_func_8001EBE0($gp)
/* 5A6C */ jalr   $t9
/* 5A70 */ nop
/* 5A74 */ bnez   $v0, .L5B60
/* 5A78 */ lw     $gp, 0x20($sp)
/* 5A7C */ lbu    $t7, 0x26($s0)
/* 5A80 */ lw     $t6, 0x8($s0)
/* 5A84 */ lw     $t9, GOT_envFxActionStart($gp)
/* 5A88 */ sll    $t8, $t7, 1
/* 5A8C */ addu   $t0, $t6, $t8
/* 5A90 */ lhu    $a2, 0x0($t0)
/* 5A94 */ or     $a0, $zero, $zero
/* 5A98 */ or     $a1, $zero, $zero
/* 5A9C */ jalr   $t9
/* 5AA0 */ or     $a3, $zero, $zero
/* 5AA4 */ b      .L5B60
/* 5AA8 */ lw     $gp, 0x20($sp)
.L5AAC:
/* 5AAC */ lbu    $t1, 0x27($s0)
/* 5AB0 */ andi   $t9, $t1, 0x2
/* 5AB4 */ beql   $t9, $zero, .L5B64
/* 5AB8 */ lb     $t4, 0x24($s0)
/* 5ABC */ lw     $t9, GOT_func_8001EBE0($gp)
/* 5AC0 */ jalr   $t9
/* 5AC4 */ nop
/* 5AC8 */ bnez   $v0, .L5B60
/* 5ACC */ lw     $gp, 0x20($sp)
/* 5AD0 */ lbu    $t4, 0x26($s0)
/* 5AD4 */ lw     $t2, 0x10($s0)
/* 5AD8 */ lw     $t9, GOT_envLightFxStart($gp)
/* 5ADC */ sll    $t5, $t4, 1
/* 5AE0 */ addu   $t3, $t2, $t5
/* 5AE4 */ lhu    $a2, 0x0($t3)
/* 5AE8 */ sw     $zero, 0x14($sp)
/* 5AEC */ sw     $zero, 0x10($sp)
/* 5AF0 */ or     $a0, $zero, $zero
/* 5AF4 */ or     $a1, $zero, $zero
/* 5AF8 */ jalr   $t9
/* 5AFC */ or     $a3, $zero, $zero
/* 5B00 */ b      .L5B60
/* 5B04 */ lw     $gp, 0x20($sp)
.L5B08:
/* 5B08 */ lbu    $t7, 0x27($s0)
/* 5B0C */ andi   $t6, $t7, 0x2
/* 5B10 */ beql   $t6, $zero, .L5B64
/* 5B14 */ lb     $t4, 0x24($s0)
/* 5B18 */ lw     $t9, GOT_func_8001EBE0($gp)
/* 5B1C */ jalr   $t9
/* 5B20 */ nop
/* 5B24 */ bnez   $v0, .L5B60
/* 5B28 */ lw     $gp, 0x20($sp)
/* 5B2C */ lbu    $t0, 0x26($s0)
/* 5B30 */ lw     $t8, 0x14($s0)
/* 5B34 */ or     $a0, $zero, $zero
/* 5B38 */ sll    $t1, $t0, 1
/* 5B3C */ addu   $t9, $t8, $t1
/* 5B40 */ lhu    $a2, 0x0($t9)
/* 5B44 */ lw     $t9, GOT_envLightFxStart($gp)
/* 5B48 */ sw     $zero, 0x14($sp)
/* 5B4C */ sw     $zero, 0x10($sp)
/* 5B50 */ or     $a1, $zero, $zero
/* 5B54 */ jalr   $t9
/* 5B58 */ or     $a3, $zero, $zero
/* 5B5C */ lw     $gp, 0x20($sp)
.L5B60:
/* 5B60 */ lb     $t4, 0x24($s0)
.L5B64:
/* 5B64 */ bgtzl  $t4, .L5D0C
/* 5B68 */ lbu    $t4, 0x3F($sp)
/* 5B6C */ lw     $t9, GOT_func_8001EBE0($gp)
/* 5B70 */ jalr   $t9
/* 5B74 */ nop
/* 5B78 */ bnez   $v0, .L5D04
/* 5B7C */ lw     $gp, 0x20($sp)
/* 5B80 */ lw     $t9, GOT_objGetPlayer($gp)
/* 5B84 */ jalr   $t9
/* 5B88 */ nop
/* 5B8C */ lbu    $t2, 0x3F($sp)
/* 5B90 */ lw     $gp, 0x20($sp)
/* 5B94 */ or     $a0, $v0, $zero
/* 5B98 */ beql   $t2, $zero, .L5C58
/* 5B9C */ lbu    $t2, 0x27($s0)
/* 5BA0 */ lbu    $t5, 0x27($s0)
/* 5BA4 */ andi   $t3, $t5, 0x4
/* 5BA8 */ beql   $t3, $zero, .L5C24
/* 5BAC */ lbu    $t1, 0x27($s0)
/* 5BB0 */ lhu    $a1, 0x1E($s0)
/* 5BB4 */ beql   $a1, $zero, .L5BF0
/* 5BB8 */ lhu    $a1, 0x22($s0)
/* 5BBC */ lw     $t7, GOT_gDLL_amseq2($gp)
/* 5BC0 */ sw     $zero, 0x10($sp)
/* 5BC4 */ sw     $v0, 0x34($sp)
/* 5BC8 */ lw     $t7, 0x0($t7)
/* 5BCC */ or     $a2, $zero, $zero
/* 5BD0 */ or     $a3, $zero, $zero
/* 5BD4 */ lw     $t6, 0x0($t7)
/* 5BD8 */ lw     $t9, 0x4($t6)  # gDLL_amseq2[0]
/* 5BDC */ jalr   $t9
/* 5BE0 */ nop
/* 5BE4 */ lw     $gp, 0x20($sp)
/* 5BE8 */ lw     $a0, 0x34($sp)
/* 5BEC */ lhu    $a1, 0x22($s0)
.L5BF0:
/* 5BF0 */ beql   $a1, $zero, .L5C24
/* 5BF4 */ lbu    $t1, 0x27($s0)
/* 5BF8 */ lw     $t0, GOT_gDLL_amseq2($gp)
/* 5BFC */ sw     $zero, 0x10($sp)
/* 5C00 */ or     $a2, $zero, $zero
/* 5C04 */ lw     $t0, 0x0($t0)
/* 5C08 */ or     $a3, $zero, $zero
/* 5C0C */ lw     $t8, 0x0($t0)
/* 5C10 */ lw     $t9, 0x4($t8)  # gDLL_amseq2[0]
/* 5C14 */ jalr   $t9
/* 5C18 */ nop
/* 5C1C */ lw     $gp, 0x20($sp)
/* 5C20 */ lbu    $t1, 0x27($s0)
.L5C24:
/* 5C24 */ or     $a0, $zero, $zero
/* 5C28 */ or     $a1, $zero, $zero
/* 5C2C */ andi   $t4, $t1, 0x8
/* 5C30 */ beqz   $t4, .L5D04
/* 5C34 */ or     $a3, $zero, $zero
/* 5C38 */ lw     $t9, GOT_envLightFxStart($gp)
/* 5C3C */ lhu    $a2, 0x1A($s0)
/* 5C40 */ sw     $zero, 0x10($sp)
/* 5C44 */ jalr   $t9
/* 5C48 */ sw     $zero, 0x14($sp)
/* 5C4C */ b      .L5D04
/* 5C50 */ lw     $gp, 0x20($sp)
/* 5C54 */ lbu    $t2, 0x27($s0)
.L5C58:
/* 5C58 */ andi   $t5, $t2, 0x4
/* 5C5C */ beql   $t5, $zero, .L5CD8
/* 5C60 */ lbu    $t8, 0x27($s0)
/* 5C64 */ lhu    $a1, 0x1C($s0)
/* 5C68 */ beql   $a1, $zero, .L5CA4
/* 5C6C */ lhu    $a1, 0x20($s0)
/* 5C70 */ lw     $t3, GOT_gDLL_amseq2($gp)
/* 5C74 */ sw     $zero, 0x10($sp)
/* 5C78 */ sw     $a0, 0x34($sp)
/* 5C7C */ lw     $t3, 0x0($t3)
/* 5C80 */ or     $a2, $zero, $zero
/* 5C84 */ or     $a3, $zero, $zero
/* 5C88 */ lw     $t7, 0x0($t3)
/* 5C8C */ lw     $t9, 0x4($t7)  # gDLL_amseq2[0]
/* 5C90 */ jalr   $t9
/* 5C94 */ nop
/* 5C98 */ lw     $gp, 0x20($sp)
/* 5C9C */ lw     $a0, 0x34($sp)
/* 5CA0 */ lhu    $a1, 0x20($s0)
.L5CA4:
/* 5CA4 */ beql   $a1, $zero, .L5CD8
/* 5CA8 */ lbu    $t8, 0x27($s0)
/* 5CAC */ lw     $t6, GOT_gDLL_amseq2($gp)
/* 5CB0 */ sw     $zero, 0x10($sp)
/* 5CB4 */ or     $a2, $zero, $zero
/* 5CB8 */ lw     $t6, 0x0($t6)
/* 5CBC */ or     $a3, $zero, $zero
/* 5CC0 */ lw     $t0, 0x0($t6)
/* 5CC4 */ lw     $t9, 0x4($t0)  # gDLL_amseq2[0]
/* 5CC8 */ jalr   $t9
/* 5CCC */ nop
/* 5CD0 */ lw     $gp, 0x20($sp)
/* 5CD4 */ lbu    $t8, 0x27($s0)
.L5CD8:
/* 5CD8 */ or     $a0, $zero, $zero
/* 5CDC */ or     $a1, $zero, $zero
/* 5CE0 */ andi   $t1, $t8, 0x8
/* 5CE4 */ beqz   $t1, .L5D04
/* 5CE8 */ or     $a3, $zero, $zero
/* 5CEC */ lw     $t9, GOT_envLightFxStart($gp)
/* 5CF0 */ lhu    $a2, 0x18($s0)
/* 5CF4 */ sw     $zero, 0x10($sp)
/* 5CF8 */ jalr   $t9
/* 5CFC */ sw     $zero, 0x14($sp)
/* 5D00 */ lw     $gp, 0x20($sp)
.L5D04:
/* 5D04 */ sb     $zero, 0x24($s0)
.L5D08:
/* 5D08 */ lbu    $t4, 0x3F($sp)
.L5D0C:
/* 5D0C */ sb     $t4, 0x25($s0)
/* 5D10 */ lw     $ra, 0x24($sp)
/* 5D14 */ lw     $s0, 0x1C($sp)
/* 5D18 */ jr     $ra
/* 5D1C */ addiu  $sp, $sp, 0x40

# Which of effects, lights and music the day cycle may change.
# export 16
glabel newdaySetCycleFlags
/* 5D20 */ lui    $gp, 0x0
/* 5D24 */ ori    $gp, $gp, 0x0
/* 5D28 */ nop
/* 5D2C */ lw     $v0, GOT_bss($gp)
/* 5D30 */ sw     $a0, 0x0($sp)
/* 5D34 */ andi   $t6, $a0, 0xFF
/* 5D38 */ or     $a0, $t6, $zero
/* 5D3C */ addiu  $v0, $v0, %lo(bss_0)
/* 5D40 */ lbu    $t7, 0x27($v0)
/* 5D44 */ andi   $t0, $a0, 0xF
/* 5D48 */ andi   $t8, $t7, 0xFFF0
/* 5D4C */ andi   $t9, $t8, 0xFF
/* 5D50 */ or     $t2, $t9, $t0
/* 5D54 */ sb     $t8, 0x27($v0)
/* 5D58 */ sb     $t2, 0x27($v0)
/* 5D5C */ ori    $t3, $t2, 0x10
/* 5D60 */ sb     $t3, 0x27($v0)
/* 5D64 */ jr     $ra
/* 5D68 */ nop

# Reads these four bits.
# export 17
glabel newdayGetCycleFlags
/* 5D6C */ lui    $gp, 0x0
/* 5D70 */ ori    $gp, $gp, 0x0
/* 5D74 */ nop
/* 5D78 */ lw     $v0, GOT_bss($gp)
/* 5D7C */ lbu    $v0, %lo(bss_27)($v0)
/* 5D80 */ andi   $t6, $v0, 0xF
/* 5D84 */ or     $v0, $t6, $zero
/* 5D88 */ jr     $ra
/* 5D8C */ nop

# Four lists with the effect numbers for the 28 days.
# export 18
glabel newdaySetCycleEffects
/* 5D90 */ lui    $gp, 0x0
/* 5D94 */ ori    $gp, $gp, 0x0
/* 5D98 */ nop
/* 5D9C */ lw     $v0, GOT_bss($gp)
/* 5DA0 */ addiu  $v0, $v0, %lo(bss_0)
/* 5DA4 */ sw     $a0, 0xC($v0)
/* 5DA8 */ sw     $a1, 0x0($v0)
/* 5DAC */ sw     $a2, 0x8($v0)
/* 5DB0 */ sw     $a3, 0x4($v0)
/* 5DB4 */ jr     $ra
/* 5DB8 */ nop

# Two lists of light effects for the 28 days and two single ones.
# export 19
glabel newdaySetCycleLights
/* 5DBC */ lui    $gp, 0x0
/* 5DC0 */ ori    $gp, $gp, 0x0
/* 5DC4 */ nop
/* 5DC8 */ lw     $v0, GOT_bss($gp)
/* 5DCC */ sw     $a2, 0x8($sp)
/* 5DD0 */ andi   $t6, $a2, 0xFFFF
/* 5DD4 */ sw     $a3, 0xC($sp)
/* 5DD8 */ andi   $t7, $a3, 0xFFFF
/* 5DDC */ or     $a3, $t7, $zero
/* 5DE0 */ or     $a2, $t6, $zero
/* 5DE4 */ addiu  $v0, $v0, %lo(bss_0)
/* 5DE8 */ sw     $a0, 0x10($v0)
/* 5DEC */ sw     $a1, 0x14($v0)
/* 5DF0 */ sh     $a2, 0x18($v0)
/* 5DF4 */ sh     $a3, 0x1A($v0)
/* 5DF8 */ jr     $ra
/* 5DFC */ nop

# Four music actions for day and night.
# export 20
glabel newdaySetCycleMusic
/* 5E00 */ lui    $gp, 0x0
/* 5E04 */ ori    $gp, $gp, 0x0
/* 5E08 */ nop
/* 5E0C */ lw     $v0, GOT_bss($gp)
/* 5E10 */ sw     $a0, 0x0($sp)
/* 5E14 */ andi   $t6, $a0, 0xFFFF
/* 5E18 */ sw     $a1, 0x4($sp)
/* 5E1C */ andi   $t7, $a1, 0xFFFF
/* 5E20 */ sw     $a2, 0x8($sp)
/* 5E24 */ andi   $t8, $a2, 0xFFFF
/* 5E28 */ sw     $a3, 0xC($sp)
/* 5E2C */ andi   $t9, $a3, 0xFFFF
/* 5E30 */ or     $a3, $t9, $zero
/* 5E34 */ or     $a2, $t8, $zero
/* 5E38 */ or     $a1, $t7, $zero
/* 5E3C */ or     $a0, $t6, $zero
/* 5E40 */ addiu  $v0, $v0, %lo(bss_0)
/* 5E44 */ sh     $a0, 0x1C($v0)
/* 5E48 */ sh     $a1, 0x1E($v0)
/* 5E4C */ sh     $a2, 0x20($v0)
/* 5E50 */ sh     $a3, 0x22($v0)
/* 5E54 */ jr     $ra
/* 5E58 */ nop

# Sets the number of the day (0 to 27) and game bit 0x2BA.
# export 21
glabel newdaySetDay
/* 5E5C */ lui    $gp, 0x0
/* 5E60 */ ori    $gp, $gp, 0x0
/* 5E64 */ nop
/* 5E68 */ addiu  $sp, $sp, -0x20
/* 5E6C */ sw     $ra, 0x1C($sp)
/* 5E70 */ sw     $gp, 0x18($sp)
/* 5E74 */ sw     $a0, 0x20($sp)
/* 5E78 */ andi   $a1, $a0, 0xFF
/* 5E7C */ slti   $at, $a1, 0x1C
/* 5E80 */ bnez   $at, .L5E8C
/* 5E84 */ nop
/* 5E88 */ or     $a1, $zero, $zero
.L5E8C:
/* 5E8C */ lw     $t9, GOT_bitTableSet($gp)
/* 5E90 */ lw     $at, GOT_bss($gp)
/* 5E94 */ addiu  $a0, $zero, 0x2BA
/* 5E98 */ jalr   $t9
/* 5E9C */ sb     $a1, %lo(bss_26)($at)
/* 5EA0 */ lw     $gp, 0x18($sp)
/* 5EA4 */ lw     $ra, 0x1C($sp)
/* 5EA8 */ addiu  $sp, $sp, 0x20
/* 5EAC */ jr     $ra
/* 5EB0 */ nop

# Number of the day.
# export 22
glabel newdayGetDay
/* 5EB4 */ lui    $gp, 0x0
/* 5EB8 */ ori    $gp, $gp, 0x0
/* 5EBC */ nop
/* 5EC0 */ lw     $v0, GOT_bss($gp)
/* 5EC4 */ lbu    $v0, %lo(bss_26)($v0)
/* 5EC8 */ jr     $ra
/* 5ECC */ nop

# Fog colour and fog range from the strength of the glare.
# export 23
glabel newdaySetGlareFogRange
/* 5ED0 */ lui    $gp, 0x0
/* 5ED4 */ ori    $gp, $gp, 0x0
/* 5ED8 */ nop
/* 5EDC */ addiu  $sp, $sp, -0x30
/* 5EE0 */ mtc1   $zero, $f2
/* 5EE4 */ sw     $ra, 0x24($sp)
/* 5EE8 */ sw     $gp, 0x20($sp)
/* 5EEC */ sw     $a0, 0x30($sp)
/* 5EF0 */ lw     $t6, GOT_data($gp)
/* 5EF4 */ lw     $at, GOT_data($gp)
/* 5EF8 */ lw     $a0, 0x30($sp)
/* 5EFC */ lbu    $t6, %lo(data_2A8)($t6)
/* 5F00 */ addiu  $a1, $zero, 0xFF
/* 5F04 */ addiu  $a2, $zero, 0xFF
/* 5F08 */ addiu  $t7, $t6, 0x1
/* 5F0C */ sb     $t7, %lo(data_2A8)($at)
/* 5F10 */ lw     $at, GOT_data($gp)
/* 5F14 */ addiu  $a3, $zero, 0xDC
/* 5F18 */ lwc1   $f4, %lo(data_C4)($at)
/* 5F1C */ lui    $at, 0x4348
/* 5F20 */ mtc1   $at, $f6
/* 5F24 */ nop
/* 5F28 */ div.s  $f0, $f4, $f6
/* 5F2C */ c.lt.s $f0, $f2
/* 5F30 */ nop
/* 5F34 */ bc1fl  .L5F44
/* 5F38 */ c.eq.s $f0, $f2
/* 5F3C */ mov.s  $f0, $f2
/* 5F40 */ c.eq.s $f0, $f2
.L5F44:
/* 5F44 */ nop
/* 5F48 */ bc1f   .L5F58
/* 5F4C */ nop
/* 5F50 */ b      .L6048
/* 5F54 */ or     $v0, $zero, $zero
.L5F58:
/* 5F58 */ lw     $t9, GOT_dlSetFogColour($gp)
/* 5F5C */ addiu  $t8, $zero, 0xFF
/* 5F60 */ sw     $t8, 0x10($sp)
/* 5F64 */ jalr   $t9
/* 5F68 */ swc1   $f0, 0x28($sp)
/* 5F6C */ lw     $gp, 0x20($sp)
/* 5F70 */ lw     $a3, 0x30($sp)
/* 5F74 */ lwc1   $f0, 0x28($sp)
/* 5F78 */ lw     $a1, 0x0($a3)
/* 5F7C */ lw     $at, GOT_ro($gp)
/* 5F80 */ lui    $t0, 0xDB08
/* 5F84 */ addiu  $t9, $a1, 0x8
/* 5F88 */ sw     $t9, 0x0($a3)
/* 5F8C */ sw     $t0, 0x0($a1)
/* 5F90 */ lwc1   $f8, %lo(ro_184)($at)
/* 5F94 */ lui    $t5, 0x1
/* 5F98 */ ori    $t5, $t5, 0xF400
/* 5F9C */ mul.s  $f10, $f0, $f8
/* 5FA0 */ lui    $t0, 0xFFFE
/* 5FA4 */ ori    $t0, $t0, 0xD400
/* 5FA8 */ or     $a0, $a1, $zero
/* 5FAC */ addiu  $v0, $zero, 0x1
/* 5FB0 */ trunc.w.s $f16, $f10
/* 5FB4 */ mfc1   $v1, $f16
/* 5FB8 */ nop
/* 5FBC */ sll    $t2, $v1, 16
/* 5FC0 */ sra    $t3, $t2, 16
/* 5FC4 */ sll    $t4, $t3, 1
/* 5FC8 */ subu   $a2, $t4, $t3
/* 5FCC */ addiu  $a2, $a2, 0x96
/* 5FD0 */ div    $zero, $t5, $a2
/* 5FD4 */ or     $v1, $t3, $zero
/* 5FD8 */ sll    $t9, $v1, 8
/* 5FDC */ subu   $t1, $t0, $t9
/* 5FE0 */ mflo   $t6
/* 5FE4 */ andi   $t7, $t6, 0xFFFF
/* 5FE8 */ bnez   $a2, .L5FF4
/* 5FEC */ nop
/* 5FF0 */ break  7
.L5FF4:
/* 5FF4 */ addiu  $at, $zero, -0x1
/* 5FF8 */ bne    $a2, $at, .L600C
/* 5FFC */ lui    $at, 0x8000
/* 6000 */ bne    $t5, $at, .L600C
/* 6004 */ nop
/* 6008 */ break  6
.L600C:
/* 600C */ div    $zero, $t1, $a2
/* 6010 */ mflo   $t2
/* 6014 */ andi   $t3, $t2, 0xFFFF
/* 6018 */ sll    $t8, $t7, 16
/* 601C */ or     $t4, $t8, $t3
/* 6020 */ sw     $t4, 0x4($a0)
/* 6024 */ bnez   $a2, .L6030
/* 6028 */ nop
/* 602C */ break  7
.L6030:
/* 6030 */ addiu  $at, $zero, -0x1
/* 6034 */ bne    $a2, $at, .L6048
/* 6038 */ lui    $at, 0x8000
/* 603C */ bne    $t1, $at, .L6048
/* 6040 */ nop
/* 6044 */ break  6
.L6048:
/* 6048 */ lw     $ra, 0x24($sp)
/* 604C */ addiu  $sp, $sp, 0x30
/* 6050 */ jr     $ra
/* 6054 */ nop
/* 6058 */ nop
/* 605C */ nop

dll_rodata
ro_0:
    .word 0x3F666666  # 0.9f
ro_4:
    .word 0x3F666666  # 0.9f
ro_8:
    .word 0x461C4000  # 10000f
ro_C:
    .word 0x463B8000  # 12000f
ro_10:
    .word 0x465AC000  # 14000f
ro_14:
    .word 0x461C4000  # 10000f
ro_18:
    .word 0x47A8C000  # 86400f
ro_1C:
    .word 0x4728C000  # 43200f
ro_20:
    .word 0x4793A800  # 75600f
ro_24:
    .word 0x468CA000  # 18000f
ro_28:
    .word 0x468CA000  # 18000f
ro_2C:
    .word 0x47A8C000  # 86400f
ro_30:
    .word 0x47A8C000  # 86400f
ro_34:
    .word 0x47A8C000  # 86400f
ro_38:
    .word 0x3F4CCCCD  # 0.8f
ro_3C:
    .word 0x3F4CCCCD  # 0.8f
ro_40:
    .word 0x3F0CCCCD  # 0.55f
ro_44:
    .word 0x461C4000  # 10000f
ro_48:
    .word 0x463B8000  # 12000f
ro_4C:
    .word 0x465AC000  # 14000f
ro_50:
    .word 0x466A6000  # 15000f
ro_54:
    .word 0x468CA000  # 18000f
ro_58:
    .word 0x3DCCCCCD  # 0.1f
ro_5C:
    .word 0x451F6000  # 2550f
ro_60:
    .word 0x3F666666  # 0.9f
ro_64:
    .word 0x3F666666  # 0.9f
ro_68:
    .word 0x451F6000  # 2550f
ro_6C:
    .word 0x46FF4800  # 32676f
ro_70:
    .word 0x3F0CCCCD  # 0.55f
ro_74:
    .word 0x3D4CCCCD  # 0.05f
ro_78:
    .word 0x4793A800  # 75600f
ro_7C:
    .word 0x4793A800  # 75600f
ro_80:
    .word 0x4628C000  # 10800f
ro_84:
    .word 0x3DCCCCCD  # 0.1f
ro_88:
    .word 0x451F6000  # 2550f
ro_8C:
    .word 0x3F666666  # 0.9f
ro_90:
    .word 0x451F6000  # 2550f
ro_94:
    .word 0x46FF4800  # 32676f
ro_98:
    .word 0x3F0CCCCD  # 0.55f
ro_9C:
    .word 0x3D4CCCCD  # 0.05f
ro_A0:
    .word 0x3DCCCCCD  # 0.1f
ro_A4:
    .word 0x3D23D70A  # 0.04f
ro_A8:
    .word 0x3DCCCCCD  # 0.1f
ro_AC:
    .word 0x47A8C000  # 86400f
ro_B0:
    .word 0x468CA000  # 18000f
ro_B4:
    .word 0x4793A800  # 75600f
jtbl_B8:
    .gpword .L5B08
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5AAC
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5A58
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5A04
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5984
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L5B60
    .gpword .L58FC
ro_184:
    .word 0x43B18000  # 355f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000  # 0f
data_4:
    .word 0x00000000
data_8:
    .word 0x00000000
data_C:
    .word 0x00000000  # 0f
data_10:
    .word 0x00000000
    .word 0x3DCCCCCD  # 0.1f
data_18:
    .word 0x00000000  # 0f
data_1C:
    .word 0x3F800000  # 1f
data_20:
    .word 0x00000000  # 0f
data_24:
    .word 0x00000000  # 0f
data_28:
    .word 0x3F800000  # 1f
data_2C:
    .word 0x00000000  # 0f
data_30:
    .word 0xFFFFFFFF
data_34:
    .word 0x000000FF
data_38:
    .word 0x000000FF
data_3C:
    .word 0x000000FF
data_40:
    .word 0x00000000
data_44:
    .word 0x00000000
data_48:
    .word 0x00000000
data_4C:
    .word 0x00000000
data_50:
    .word 0x00000000
data_54:
    .word 0x00000000
data_58:
    .word 0x00000000
data_5C:
    .word 0x4728C000  # 43200f
data_60:
    .word 0x00000000
data_64:
    .word 0x00000000
data_68:
    .word 0x00000000
data_6C:
    .word 0x425C0000  # 55f
data_70:
    .word 0x425C0000  # 55f
    .word 0x42C80000  # 100f
    .word 0x43520000  # 210f
    .word 0x42FA0000  # 125f
    .word 0x425C0000  # 55f
    .word 0x425C0000  # 55f
    .word 0x425C0000  # 55f
    .word 0x425C0000  # 55f
    .word 0x42700000  # 60f
    .word 0x43520000  # 210f
    .word 0x42F00000  # 120f
    .word 0x425C0000  # 55f
    .word 0x425C0000  # 55f
    .word 0x425C0000  # 55f
    .word 0x425C0000  # 55f
    .word 0x42700000  # 60f
    .word 0x435C0000  # 220f
    .word 0x43700000  # 240f
    .word 0x425C0000  # 55f
    .word 0x425C0000  # 55f
data_C0:
    .word 0x00000000
data_C4:
    .word 0x3F800000  # 1f
data_C8:
    .word 0x00000000
data_CC:
    .word 0x001DA400
    .word 0x00489B44
    .word 0x1D0C351C
    .word 0xFF8FBFFF
    .word 0x74BAFFDB
    .word 0xFFFFB0FF
    .word 0xFFFFFFE8
    .word 0xD3FF82FF
    .word 0xFF4FA3FF
    .word 0xB4FFFF6F
    .word 0xA7FFFFFF
    .word 0xA5F5B78C
    .word 0xFFCD00FF
    .word 0x9800FF81
    .word 0x24F26021
    .word 0x99356B68
    .word 0x26660B00
    .word 0x45070041  # 2160.02f
    .word 0xFFFFFFFF
    .word 0xFFFFCA00
    .word 0xFE4D0061
    .word 0xFF74C862
    .word 0x003B65E0
    .word 0x7F00532C
    .word 0xFEFE1300
    .word 0x6926FFFE
    .word 0x26CD2D3D
    .word 0xFFFD00A9
    .word 0x1339FEFE
    .word 0xFE0879D0
    .word 0xCE0000FF
    .word 0xA100FFFE
    .word 0xE25C833F
    .word 0xFFFF93B4
    .word 0x5B43FFFE
    .word 0xFED23882
    .word 0xFF00007A
    .word 0x11019800
    .word 0x95240057
    .word 0xFF48FF65
    .word 0x0665FFE6
    .word 0x83FFB02F
    .word 0xFE00003F
    .word 0x00005C8E
    .word 0xFF00005C
    .word 0x99C6FF00
    .word 0x25ACFFFF
    .word 0xFF3535FF
    .word 0x8080537A
    .word 0x6046C900
    .word 0xFE4D0061
    .word 0x1E4155C3
    .word 0xDBF41E41
    .word 0x55CBDB85
    .word 0x1E41556F
    .word 0x0C861E41
    .word 0x55318AD8
    .word 0x1E4155FF
    .word 0xD5511E41
    .word 0x55FF0C00
data_1BC:
    .word 0x00000000
data_1C0:
    .word 0x00000000
data_1C4:
    .word 0x00000000
data_1C8:
    .word 0x00000000  # 0f
data_1CC:
    .word 0x00000003
    .word 0x00020000
    .word 0x001F0000
    .word 0x0000000F
    .word 0x000F0003
    .word 0x00040002
    .word 0x00000000
    .word 0x001F0000
    .word 0x000F000F
    .word 0x00040001
    .word 0x0002001F
    .word 0x0000001F
    .word 0x001F000F
    .word 0x000F0001
    .word 0x00000002
    .word 0x001F001F
    .word 0x0000001F
    .word 0x000F000F
data_214:
    .word 0xFFEC0014
    .word 0x00000000
    .word 0x03E00014
    .word 0x00140000
    .word 0x03E003E0
    .word 0x00000000
    .word 0x000001E0
    .word 0x01E0FFEC
    .word 0xFFEC0000
    .word 0x00000000
    .word 0x0014FFEC
    .word 0x000003E0
    .word 0x00000000
data_248:
    .word 0xFFEC0014
    .word 0x00000000
    .word 0x07E00014
    .word 0x00140000
    .word 0x07E007E0
    .word 0x00000000
    .word 0x000003E0
    .word 0x03E0FFEC
    .word 0xFFEC0000
    .word 0x00000000
    .word 0x0014FFEC
    .word 0x000007E0
    .word 0x00000000
data_27C:
    .word 0x00000000
    .word 0x00000000
    .word 0x458FC000  # 4600f
data_288:
    .word 0x00000000
    .word 0x00000000
    .word 0x458FC000  # 4600f
data_294:
    .word 0x00000000
    .word 0x00000000
    .word 0x43480000  # 200f
    .word 0x00000000
data_2A4:
    .word 0x00000000
data_2A8:
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x26
bss_26: .space 0x1
bss_27: .space 0x1
bss_28: .space 0x4
bss_2C: .space 0x4
bss_30: .space 0x30
