# DLL 6 (id 0x6): amsfx (sound effects: source file "game/amsfx.c")
# text 0x2630, rodata 0x4D0, data 0x10, bss 0x130
.include "dll.inc"

dll_header 21, 1, 1
dll_ctor   amsfx_ctor
dll_dtor   amsfx_dtor
dll_export amSfxUpdate  # 0
dll_export amSfxEmptyExport1  # 1
dll_export amSfxPlay  # 2
dll_export amSfxSetGroupVolume  # 3
dll_export amSfxSetVolume  # 4
dll_export amSfxSetSpeed  # 5
dll_export amSfxStop  # 6
dll_export amSfxStopObject  # 7
dll_export amSfxIsPlaying  # 8
dll_export amSfxFindObjects  # 9
dll_export amSfxClearResultsExport10  # 10
dll_export amSfxGetDef  # 11
dll_export amSfxFlushCache  # 12
dll_export amSfxPlayRaw  # 13
dll_export amSfxPlayFromTrigger  # 14
dll_export amSfxControl  # 15
dll_export amSfxFreeObject  # 16
dll_export amSfxDoppler  # 17
dll_export amSfxUpdateWater  # 18
dll_export amSfxSetWaterMute  # 19
dll_export amSfxSetPitch  # 20
dll_header_end

dll_got
got_import sndpInit, 0x10
got_import queueLoadFile, 0x14
got_import mmAlloc, 0x18
got_import queueReadFilePart, 0x1C
got_import romFileAddress, 0x20
got_import alBnkfNew, 0x24
got_import mmFree, 0x28
got_import acacheInit, 0x2C
got_import bzero, 0x30
got_import mpegGetState, 0x34
got_import sndpGetState, 0x38
got_func   amSfxGetDef, 0x3C
got_import mpegPlayTrack, 0x40
got_import func_80067650, 0x44
got_import sndpAllocate, 0x48
got_import bcopy, 0x4C
got_import sndpSetGroupVolume, 0x50
got_import sndpSetParam, 0x54
got_import objGetWorldPosition, 0x58
got_import acacheFetch, 0x5C
got_import acacheFlush, 0x60
got_func   amSfxPlay, 0x64
got_import camGetForSound, 0x68
got_import camCalcWorldPlace, 0x6C
got_import sqrtf, 0x70
got_func   amSfxSetSpeed, 0x74
got_func   amSfxStop, 0x78
got_func   amSfxSetVolume, 0x7C
got_import objGetPlayer, 0x80
got_import trackGetMapAt, 0x84
got_import camGetView, 0x88
got_import vec3fDistance, 0x8C
got_import func_80044A20, 0x90
got_import func_8006758C, 0x94
got_import sndpStop, 0x98
got_import func_800676A4, 0x9C
got_import arctan2f, 0xA0
got_import sins, 0xA4
got_import coss, 0xA8
got_import sins2, 0xAC
got_import coss2, 0xB0
dll_gp_relocs
    .word amsfx_ctor
    .word amsfx_dtor
    .word amSfxUpdate
    .word amSfxPlay
    .word amSfxSetGroupVolume
    .word amSfxSetVolume
    .word amSfxSetSpeed
    .word amSfxStop
    .word amSfxStopObject
    .word amSfxIsPlaying
    .word amSfxFindObjects
    .word amSfxGetDef
    .word amSfxFlushCache
    .word amSfxPlayRaw
    .word amSfxPlayFromTrigger
    .word amSfxControl
    .word amSfxFreeObject
    .word amSfxSetPitch
    .word amSfxDoppler
    .word amSfxUpdateWater
    .word amSfxSetWaterMute
    .word amSfxFindWater
    .word amSfxNewHandle
    .word amSfxFreeHandle
    .word amSfxUpdate3d
    .word amSfxGetOffset
    .word amSfxCalcVolume
    .word amSfxCalcPan
dll_data_relocs
dll_got_end

dll_text

glabel amsfx_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x50
/* 0010 */ sw     $ra, 0x24($sp)
/* 0014 */ sw     $gp, 0x20($sp)
/* 0018 */ sw     $a0, 0x50($sp)
/* 001C */ lw     $at, GOT_bss($gp)
/* 0020 */ addiu  $t9, $zero, 0x1
/* 0024 */ sh     $t9, 0x40($sp)
/* 0028 */ sw     $zero, %lo(bss_14)($at)
/* 002C */ lw     $at, GOT_bss($gp)
/* 0030 */ lw     $t9, GOT_sndpInit($gp)
/* 0034 */ addiu  $t6, $zero, 0x96
/* 0038 */ sw     $zero, %lo(bss_18)($at)
/* 003C */ lw     $at, GOT_bss($gp)
/* 0040 */ addiu  $t7, $zero, 0x20
/* 0044 */ addiu  $t8, $zero, 0x20
/* 0048 */ sb     $zero, %lo(bss_1C)($at)
/* 004C */ lw     $at, GOT_bss($gp)
/* 0050 */ sw     $zero, 0x4C($sp)
/* 0054 */ sw     $t6, 0x34($sp)
/* 0058 */ sb     $zero, %lo(bss_1D)($at)
/* 005C */ lw     $at, GOT_bss($gp)
/* 0060 */ sw     $t7, 0x30($sp)
/* 0064 */ sw     $t8, 0x38($sp)
/* 0068 */ addiu  $a0, $sp, 0x30
/* 006C */ jalr   $t9
/* 0070 */ sb     $zero, %lo(bss_1E)($at)
/* 0074 */ lw     $gp, 0x20($sp)
/* 0078 */ addiu  $a0, $sp, 0x4C
/* 007C */ addiu  $a1, $zero, 0x2
/* 0080 */ lw     $t9, GOT_queueLoadFile($gp)
/* 0084 */ jalr   $t9
/* 0088 */ nop
/* 008C */ lw     $t0, 0x4C($sp)
/* 0090 */ lw     $gp, 0x20($sp)
/* 0094 */ addiu  $a1, $zero, 0xD
/* 0098 */ lw     $v0, 0x0($t0)
/* 009C */ lw     $t1, 0x4($t0)
/* 00A0 */ subu   $a3, $t1, $v0
/* 00A4 */ beqz   $a3, .L124
/* 00A8 */ or     $a0, $a3, $zero
/* 00AC */ lw     $t9, GOT_mmAlloc($gp)
/* 00B0 */ or     $a2, $zero, $zero
/* 00B4 */ sw     $v0, 0x48($sp)
/* 00B8 */ jalr   $t9
/* 00BC */ sw     $a3, 0x44($sp)
/* 00C0 */ lw     $gp, 0x20($sp)
/* 00C4 */ lw     $a3, 0x44($sp)
/* 00C8 */ or     $a0, $v0, $zero
/* 00CC */ lw     $v1, GOT_bss($gp)
/* 00D0 */ addiu  $a1, $zero, 0x3
/* 00D4 */ lw     $a2, 0x48($sp)
/* 00D8 */ addiu  $v1, $v1, %lo(bss_0)
/* 00DC */ sw     $v0, 0x0($v1)
/* 00E0 */ lw     $t9, GOT_queueReadFilePart($gp)
/* 00E4 */ jalr   $t9
/* 00E8 */ nop
/* 00EC */ lw     $gp, 0x20($sp)
/* 00F0 */ lw     $t2, 0x4C($sp)
/* 00F4 */ addiu  $a0, $zero, 0x3
/* 00F8 */ lw     $t9, GOT_romFileAddress($gp)
/* 00FC */ lw     $a1, 0x4($t2)
/* 0100 */ jalr   $t9
/* 0104 */ nop
/* 0108 */ lw     $gp, 0x20($sp)
/* 010C */ or     $a1, $v0, $zero
/* 0110 */ lw     $t9, GOT_alBnkfNew($gp)
/* 0114 */ lw     $a0, GOT_bss($gp)
/* 0118 */ jalr   $t9
/* 011C */ lw     $a0, %lo(bss_0)($a0)
/* 0120 */ lw     $gp, 0x20($sp)
.L124:
/* 0124 */ lw     $t9, GOT_mmFree($gp)
/* 0128 */ lw     $a0, 0x4C($sp)
/* 012C */ jalr   $t9
/* 0130 */ nop
/* 0134 */ lw     $gp, 0x20($sp)
/* 0138 */ addiu  $a0, $zero, 0x1
/* 013C */ addiu  $a1, $zero, 0x40
/* 0140 */ lw     $t9, GOT_acacheInit($gp)
/* 0144 */ addiu  $a2, $zero, 0xE
/* 0148 */ addiu  $a3, $zero, 0x40
/* 014C */ jalr   $t9
/* 0150 */ sw     $zero, 0x10($sp)
/* 0154 */ lw     $gp, 0x20($sp)
/* 0158 */ addiu  $a0, $sp, 0x4C
/* 015C */ or     $a1, $zero, $zero
/* 0160 */ lw     $t9, GOT_queueLoadFile($gp)
/* 0164 */ lw     $at, GOT_bss($gp)
/* 0168 */ jalr   $t9
/* 016C */ sw     $v0, %lo(bss_128)($at)
/* 0170 */ lw     $gp, 0x20($sp)
/* 0174 */ lw     $t3, 0x4C($sp)
/* 0178 */ lw     $t5, 0x4C($sp)
/* 017C */ lw     $v1, GOT_bss($gp)
/* 0180 */ lw     $t4, 0x0($t3)
/* 0184 */ addiu  $at, $zero, 0xE
/* 0188 */ addiu  $v1, $v1, %lo(bss_C)
/* 018C */ sw     $t4, 0x0($v1)
/* 0190 */ lw     $t6, 0x4($t5)
/* 0194 */ lw     $v0, GOT_bss($gp)
/* 0198 */ lw     $a0, 0x4C($sp)
/* 019C */ subu   $t8, $t6, $t4
/* 01A0 */ divu   $zero, $t8, $at
/* 01A4 */ addiu  $v0, $v0, %lo(bss_10)
/* 01A8 */ sw     $t8, 0x0($v0)
/* 01AC */ mflo   $t0
/* 01B0 */ sw     $t0, 0x0($v0)
/* 01B4 */ lw     $t9, GOT_mmFree($gp)
/* 01B8 */ jalr   $t9
/* 01BC */ nop
/* 01C0 */ lw     $gp, 0x20($sp)
/* 01C4 */ addiu  $t1, $zero, 0x41
/* 01C8 */ sll    $a0, $t1, 5
/* 01CC */ lw     $v0, GOT_bss($gp)
/* 01D0 */ sw     $a0, 0x44($sp)
/* 01D4 */ addiu  $a1, $zero, 0xD
/* 01D8 */ addiu  $v0, $v0, %lo(bss_8)
/* 01DC */ sw     $t1, 0x0($v0)
/* 01E0 */ lw     $t9, GOT_mmAlloc($gp)
/* 01E4 */ or     $a2, $zero, $zero
/* 01E8 */ jalr   $t9
/* 01EC */ nop
/* 01F0 */ lw     $gp, 0x20($sp)
/* 01F4 */ lw     $a1, 0x44($sp)
/* 01F8 */ or     $a0, $v0, $zero
/* 01FC */ lw     $v1, GOT_bss($gp)
/* 0200 */ addiu  $v1, $v1, %lo(bss_4)
/* 0204 */ sw     $v0, 0x0($v1)
/* 0208 */ lw     $t9, GOT_bzero($gp)
/* 020C */ jalr   $t9
/* 0210 */ nop
/* 0214 */ lw     $gp, 0x20($sp)
/* 0218 */ lw     $ra, 0x24($sp)
/* 021C */ lw     $at, GOT_bss($gp)
/* 0220 */ sw     $zero, %lo(bss_8)($at)
/* 0224 */ jr     $ra
/* 0228 */ addiu  $sp, $sp, 0x50

glabel amsfx_dtor
/* 022C */ lui    $gp, 0x0
/* 0230 */ ori    $gp, $gp, 0x0
/* 0234 */ nop
/* 0238 */ addiu  $sp, $sp, -0x28
/* 023C */ sw     $ra, 0x24($sp)
/* 0240 */ sw     $gp, 0x20($sp)
/* 0244 */ sw     $s2, 0x1C($sp)
/* 0248 */ sw     $s1, 0x18($sp)
/* 024C */ sw     $s0, 0x14($sp)
/* 0250 */ sw     $a0, 0x28($sp)
/* 0254 */ lw     $at, GOT_bss($gp)
/* 0258 */ lw     $v0, GOT_bss($gp)
/* 025C */ addiu  $s1, $zero, 0x1
/* 0260 */ sw     $zero, %lo(bss_14)($at)
/* 0264 */ lw     $at, GOT_bss($gp)
/* 0268 */ lw     $v0, %lo(bss_8)($v0)
/* 026C */ sw     $zero, %lo(bss_18)($at)
/* 0270 */ lw     $at, GOT_bss($gp)
/* 0274 */ addiu  $v0, $v0, 0x1
/* 0278 */ sb     $zero, %lo(bss_1C)($at)
/* 027C */ lw     $at, GOT_bss($gp)
/* 0280 */ sb     $zero, %lo(bss_1D)($at)
/* 0284 */ lw     $at, GOT_bss($gp)
/* 0288 */ sb     $zero, %lo(bss_1E)($at)
/* 028C */ slti   $at, $v0, 0x2
/* 0290 */ bnez   $at, .L2EC
/* 0294 */ nop
/* 0298 */ lw     $s2, GOT_bss($gp)
/* 029C */ addiu  $s0, $zero, 0x20
/* 02A0 */ addiu  $s2, $s2, %lo(bss_4)
.L2A4:
/* 02A4 */ lw     $t6, 0x0($s2)
/* 02A8 */ addu   $t7, $t6, $s0
/* 02AC */ lw     $t8, 0x1C($t7)
/* 02B0 */ beql   $t8, $zero, .L2E0
/* 02B4 */ addiu  $s1, $s1, 0x1
/* 02B8 */ lw     $t9, GOT_text($gp)
/* 02BC */ or     $a0, $s1, $zero
/* 02C0 */ addiu  $t9, $t9, %lo(amSfxFreeHandle)
/* 02C4 */ jalr   $t9
/* 02C8 */ nop
/* 02CC */ lw     $gp, 0x20($sp)
/* 02D0 */ lw     $v0, GOT_bss($gp)
/* 02D4 */ lw     $v0, %lo(bss_8)($v0)
/* 02D8 */ addiu  $v0, $v0, 0x1
/* 02DC */ addiu  $s1, $s1, 0x1
.L2E0:
/* 02E0 */ slt    $at, $s1, $v0
/* 02E4 */ bnez   $at, .L2A4
/* 02E8 */ addiu  $s0, $s0, 0x20
.L2EC:
/* 02EC */ lw     $s2, GOT_bss($gp)
/* 02F0 */ lw     $t9, GOT_mmFree($gp)
/* 02F4 */ addiu  $s2, $s2, %lo(bss_4)
/* 02F8 */ jalr   $t9
/* 02FC */ lw     $a0, 0x0($s2)
/* 0300 */ lw     $gp, 0x20($sp)
/* 0304 */ lw     $t9, GOT_mmFree($gp)
/* 0308 */ lw     $at, GOT_bss($gp)
/* 030C */ lw     $a0, GOT_bss($gp)
/* 0310 */ sw     $zero, %lo(bss_8)($at)
/* 0314 */ jalr   $t9
/* 0318 */ lw     $a0, %lo(bss_0)($a0)
/* 031C */ lw     $gp, 0x20($sp)
/* 0320 */ lw     $ra, 0x24($sp)
/* 0324 */ lw     $s0, 0x14($sp)
/* 0328 */ lw     $s1, 0x18($sp)
/* 032C */ lw     $s2, 0x1C($sp)
/* 0330 */ jr     $ra
/* 0334 */ addiu  $sp, $sp, 0x28

# Per frame: distance and panning, frees finished sounds.
# export 0
glabel amSfxUpdate
/* 0338 */ lui    $gp, 0x0
/* 033C */ ori    $gp, $gp, 0x0
/* 0340 */ nop
/* 0344 */ addiu  $sp, $sp, -0x38
/* 0348 */ sw     $ra, 0x34($sp)
/* 034C */ sw     $gp, 0x30($sp)
/* 0350 */ sw     $s5, 0x2C($sp)
/* 0354 */ sw     $s4, 0x28($sp)
/* 0358 */ sw     $s3, 0x24($sp)
/* 035C */ sw     $s2, 0x20($sp)
/* 0360 */ sw     $s1, 0x1C($sp)
/* 0364 */ sw     $s0, 0x18($sp)
/* 0368 */ lw     $t9, GOT_text($gp)
/* 036C */ addiu  $t9, $t9, %lo(amSfxUpdate3d)
/* 0370 */ jalr   $t9
/* 0374 */ nop
/* 0378 */ lw     $gp, 0x30($sp)
/* 037C */ addiu  $s1, $zero, 0x1
/* 0380 */ addiu  $s0, $zero, 0x20
/* 0384 */ lw     $s5, GOT_bss($gp)
/* 0388 */ addiu  $s5, $s5, %lo(bss_8)
/* 038C */ lw     $t6, 0x0($s5)
/* 0390 */ addiu  $t7, $t6, 0x1
/* 0394 */ slti   $at, $t7, 0x2
/* 0398 */ bnel   $at, $zero, .L460
/* 039C */ lw     $ra, 0x34($sp)
/* 03A0 */ lw     $s2, GOT_bss($gp)
/* 03A4 */ addiu  $s4, $zero, -0x2
/* 03A8 */ addiu  $s3, $zero, -0x1
/* 03AC */ addiu  $s2, $s2, %lo(bss_4)
/* 03B0 */ lw     $t8, 0x0($s2)
.L3B4:
/* 03B4 */ addu   $v0, $t8, $s0
/* 03B8 */ lw     $a0, 0x1C($v0)
/* 03BC */ beql   $a0, $zero, .L448
/* 03C0 */ lw     $t5, 0x0($s5)
/* 03C4 */ bne    $a0, $s3, .L3F8
/* 03C8 */ nop
/* 03CC */ lbu    $t9, 0x12($v0)
/* 03D0 */ andi   $t0, $t9, 0x80
/* 03D4 */ beql   $t0, $zero, .L448
/* 03D8 */ lw     $t5, 0x0($s5)
/* 03DC */ lw     $t9, GOT_text($gp)
/* 03E0 */ or     $a0, $s1, $zero
/* 03E4 */ addiu  $t9, $t9, %lo(amSfxFreeHandle)
/* 03E8 */ jalr   $t9
/* 03EC */ nop
/* 03F0 */ b      .L444
/* 03F4 */ lw     $gp, 0x30($sp)
.L3F8:
/* 03F8 */ bne    $a0, $s4, .L424
/* 03FC */ nop
/* 0400 */ lw     $t9, GOT_mpegGetState($gp)
/* 0404 */ jalr   $t9
/* 0408 */ nop
/* 040C */ bnez   $v0, .L444
/* 0410 */ lw     $gp, 0x30($sp)
/* 0414 */ lw     $t1, 0x0($s2)
/* 0418 */ addu   $t2, $t1, $s0
/* 041C */ b      .L444
/* 0420 */ sw     $s3, 0x1C($t2)
.L424:
/* 0424 */ lw     $t9, GOT_sndpGetState($gp)
/* 0428 */ jalr   $t9
/* 042C */ nop
/* 0430 */ bnez   $v0, .L444
/* 0434 */ lw     $gp, 0x30($sp)
/* 0438 */ lw     $t3, 0x0($s2)
/* 043C */ addu   $t4, $t3, $s0
/* 0440 */ sw     $s3, 0x1C($t4)
.L444:
/* 0444 */ lw     $t5, 0x0($s5)
.L448:
/* 0448 */ addiu  $s1, $s1, 0x1
/* 044C */ addiu  $s0, $s0, 0x20
/* 0450 */ slt    $at, $t5, $s1
/* 0454 */ beql   $at, $zero, .L3B4
/* 0458 */ lw     $t8, 0x0($s2)
/* 045C */ lw     $ra, 0x34($sp)
.L460:
/* 0460 */ lw     $s0, 0x18($sp)
/* 0464 */ lw     $s1, 0x1C($sp)
/* 0468 */ lw     $s2, 0x20($sp)
/* 046C */ lw     $s3, 0x24($sp)
/* 0470 */ lw     $s4, 0x28($sp)
/* 0474 */ lw     $s5, 0x2C($sp)
/* 0478 */ jr     $ra
/* 047C */ addiu  $sp, $sp, 0x38

# does nothing; still called by animseqDoAction
# export 1
glabel amSfxEmptyExport1
/* 0480 */ sw     $a0, 0x0($sp)
/* 0484 */ jr     $ra
/* 0488 */ nop

# Plays a sound of the table for an object with a volume; returns or stores a handle.
# export 2
glabel amSfxPlay
/* 048C */ lui    $gp, 0x0
/* 0490 */ ori    $gp, $gp, 0x0
/* 0494 */ nop
/* 0498 */ addiu  $sp, $sp, -0x68
/* 049C */ sw     $s0, 0x28($sp)
/* 04A0 */ lw     $s0, GOT_bss($gp)
/* 04A4 */ sw     $s1, 0x2C($sp)
/* 04A8 */ andi   $s1, $a1, 0xFFFF
/* 04AC */ sw     $ra, 0x34($sp)
/* 04B0 */ sw     $gp, 0x30($sp)
/* 04B4 */ sw     $a0, 0x68($sp)
/* 04B8 */ sw     $a1, 0x6C($sp)
/* 04BC */ sw     $a2, 0x70($sp)
/* 04C0 */ sw     $a3, 0x74($sp)
/* 04C4 */ addiu  $s0, $s0, %lo(bss_4)
/* 04C8 */ lw     $t6, 0x0($s0)
/* 04CC */ sb     $zero, 0x12($t6)
/* 04D0 */ lw     $t7, 0x0($s0)
/* 04D4 */ bnez   $s1, .L4E4
/* 04D8 */ sw     $zero, 0x1C($t7)
/* 04DC */ b      .L7D0
/* 04E0 */ or     $v0, $zero, $zero
.L4E4:
/* 04E4 */ lw     $t9, GOT_amSfxGetDef($gp)
/* 04E8 */ andi   $a0, $s1, 0xFFFF
/* 04EC */ addiu  $a1, $sp, 0x58
/* 04F0 */ jalr   $t9
/* 04F4 */ sh     $s1, 0x6E($sp)
/* 04F8 */ lhu    $t8, 0x58($sp)
/* 04FC */ lw     $gp, 0x30($sp)
/* 0500 */ lw     $v0, 0x74($sp)
/* 0504 */ andi   $t9, $t8, 0x7FFF
/* 0508 */ bnez   $t9, .L518
/* 050C */ nop
/* 0510 */ b      .L7D0
/* 0514 */ or     $v0, $zero, $zero
.L518:
/* 0518 */ beqz   $v0, .L528
/* 051C */ or     $s1, $zero, $zero
/* 0520 */ b      .L528
/* 0524 */ lw     $s1, 0x0($v0)
.L528:
/* 0528 */ lw     $t9, GOT_text($gp)
/* 052C */ or     $a0, $s1, $zero
/* 0530 */ lw     $a1, 0x78($sp)
/* 0534 */ addiu  $t9, $t9, %lo(amSfxNewHandle)
/* 0538 */ jalr   $t9
/* 053C */ lw     $a2, 0x7C($sp)
/* 0540 */ lw     $t3, 0x0($s0)
/* 0544 */ lhu    $t2, 0x6E($sp)
/* 0548 */ sll    $v1, $v0, 5
/* 054C */ lw     $a0, 0x68($sp)
/* 0550 */ lw     $gp, 0x30($sp)
/* 0554 */ addu   $t4, $t3, $v1
/* 0558 */ sh     $t2, 0xE($t4)
/* 055C */ lw     $t5, 0x0($s0)
/* 0560 */ addiu  $t7, $zero, 0x7F
/* 0564 */ or     $s1, $v0, $zero
/* 0568 */ addu   $t6, $t5, $v1
/* 056C */ sw     $a0, 0x18($t6)
/* 0570 */ lw     $t8, 0x0($s0)
/* 0574 */ addu   $t9, $t8, $v1
/* 0578 */ beqz   $a0, .L5F0
/* 057C */ sb     $t7, 0x17($t9)
/* 0580 */ lbu    $t3, 0x5F($sp)
/* 0584 */ addiu  $a1, $sp, 0x54
/* 0588 */ addiu  $a2, $sp, 0x50
/* 058C */ andi   $t2, $t3, 0x3
/* 0590 */ beql   $t2, $zero, .L5F4
/* 0594 */ lbu    $t3, 0x73($sp)
/* 0598 */ lw     $t9, GOT_text($gp)
/* 059C */ addiu  $t4, $sp, 0x46
/* 05A0 */ sw     $t4, 0x10($sp)
/* 05A4 */ addiu  $t9, $t9, %lo(amSfxGetOffset)
/* 05A8 */ jalr   $t9
/* 05AC */ addiu  $a3, $sp, 0x4C
/* 05B0 */ lw     $gp, 0x30($sp)
/* 05B4 */ addiu  $t5, $sp, 0x45
/* 05B8 */ sw     $t5, 0x10($sp)
/* 05BC */ lw     $t9, GOT_text($gp)
/* 05C0 */ lwc1   $f12, 0x54($sp)
/* 05C4 */ lwc1   $f14, 0x50($sp)
/* 05C8 */ addiu  $t9, $t9, %lo(amSfxCalcVolume)
/* 05CC */ lw     $a2, 0x4C($sp)
/* 05D0 */ jalr   $t9
/* 05D4 */ addiu  $a3, $sp, 0x58
/* 05D8 */ lw     $t8, 0x0($s0)
/* 05DC */ lb     $t6, 0x45($sp)
/* 05E0 */ sll    $t7, $s1, 5
/* 05E4 */ lw     $gp, 0x30($sp)
/* 05E8 */ addu   $t9, $t8, $t7
/* 05EC */ sb     $t6, 0x17($t9)
.L5F0:
/* 05F0 */ lbu    $t3, 0x73($sp)
.L5F4:
/* 05F4 */ lbu    $t2, 0x5A($sp)
/* 05F8 */ lw     $t8, 0x0($s0)
/* 05FC */ sll    $t1, $s1, 5
/* 0600 */ multu  $t3, $t2
/* 0604 */ addu   $t7, $t8, $t1
/* 0608 */ addiu  $a3, $zero, 0x40
/* 060C */ sll    $v1, $s1, 5
/* 0610 */ mflo   $t4
/* 0614 */ sra    $t5, $t4, 7
/* 0618 */ sb     $t5, 0x16($t7)
/* 061C */ lw     $t6, 0x0($s0)
/* 0620 */ addu   $v0, $t6, $t1
/* 0624 */ lb     $t9, 0x17($v0)
/* 0628 */ lb     $t3, 0x16($v0)
/* 062C */ multu  $t9, $t3
/* 0630 */ mflo   $t2
/* 0634 */ sra    $t5, $t2, 7
/* 0638 */ sb     $t5, 0x45($sp)
/* 063C */ sb     $t5, 0x13($v0)
/* 0640 */ lhu    $t0, 0x58($sp)
/* 0644 */ lbu    $t6, 0x5C($sp)
/* 0648 */ lb     $a2, 0x45($sp)
/* 064C */ andi   $t7, $t0, 0x8000
/* 0650 */ beqz   $t7, .L6B4
/* 0654 */ sll    $a1, $t0, 16
/* 0658 */ lw     $t9, 0x0($s0)
/* 065C */ addiu  $t6, $zero, -0x2
/* 0660 */ addu   $t3, $t9, $t1
/* 0664 */ sw     $t6, 0x1C($t3)
/* 0668 */ lhu    $a0, 0x58($sp)
/* 066C */ lw     $t9, GOT_mpegPlayTrack($gp)
/* 0670 */ sw     $t1, 0x3C($sp)
/* 0674 */ andi   $t2, $a0, 0x7FFF
/* 0678 */ jalr   $t9
/* 067C */ addiu  $a0, $t2, -0x1
/* 0680 */ lw     $gp, 0x30($sp)
/* 0684 */ lb     $a0, 0x45($sp)
/* 0688 */ or     $a1, $zero, $zero
/* 068C */ lw     $t9, GOT_func_80067650($gp)
/* 0690 */ sll    $t4, $a0, 8
/* 0694 */ or     $a0, $t4, $zero
/* 0698 */ jalr   $t9
/* 069C */ nop
/* 06A0 */ lw     $gp, 0x30($sp)
/* 06A4 */ lw     $t1, 0x3C($sp)
/* 06A8 */ lw     $a3, 0x0($s0)
/* 06AC */ b      .L760
/* 06B0 */ sll    $v1, $s1, 5
.L6B4:
/* 06B4 */ lw     $t8, GOT_bss($gp)
/* 06B8 */ mtc1   $t6, $f4
/* 06BC */ sra    $t5, $a1, 16
/* 06C0 */ lw     $t8, %lo(bss_0)($t8)
/* 06C4 */ sll    $t7, $a2, 8
/* 06C8 */ andi   $a2, $t7, 0xFFFF
/* 06CC */ or     $a1, $t5, $zero
/* 06D0 */ cvt.s.w $f6, $f4
/* 06D4 */ bgez   $t6, .L6EC
/* 06D8 */ lw     $a0, 0x4($t8)
/* 06DC */ lui    $at, 0x4F80
/* 06E0 */ mtc1   $at, $f8
/* 06E4 */ nop
/* 06E8 */ add.s  $f6, $f6, $f8
.L6EC:
/* 06EC */ lui    $at, 0x42C8
/* 06F0 */ mtc1   $at, $f10
/* 06F4 */ lbu    $t3, 0x5E($sp)
/* 06F8 */ lui    $at, 0x4F80
/* 06FC */ div.s  $f16, $f6, $f10
/* 0700 */ mtc1   $t3, $f18
/* 0704 */ addiu  $t8, $zero, 0x1
/* 0708 */ cvt.s.w $f4, $f18
/* 070C */ bgez   $t3, .L720
/* 0710 */ swc1   $f16, 0x10($sp)
/* 0714 */ mtc1   $at, $f8
/* 0718 */ nop
/* 071C */ add.s  $f4, $f4, $f8
.L720:
/* 0720 */ lw     $t5, 0x0($s0)
/* 0724 */ trunc.w.s $f6, $f4
/* 0728 */ sw     $t8, 0x18($sp)
/* 072C */ addu   $t7, $v1, $t5
/* 0730 */ addiu  $t9, $t7, 0x1C
/* 0734 */ sw     $t9, 0x1C($sp)
/* 0738 */ lw     $t9, GOT_sndpAllocate($gp)
/* 073C */ mfc1   $t4, $f6
/* 0740 */ sw     $v1, 0x38($sp)
/* 0744 */ sw     $t1, 0x3C($sp)
/* 0748 */ jalr   $t9
/* 074C */ sw     $t4, 0x14($sp)
/* 0750 */ lw     $gp, 0x30($sp)
/* 0754 */ lw     $v1, 0x38($sp)
/* 0758 */ lw     $t1, 0x3C($sp)
/* 075C */ lw     $a3, 0x0($s0)
.L760:
/* 0760 */ lw     $t9, GOT_bcopy($gp)
/* 0764 */ addiu  $a0, $sp, 0x58
/* 0768 */ addu   $a1, $v1, $a3
/* 076C */ addiu  $a2, $zero, 0xE
/* 0770 */ sw     $v1, 0x38($sp)
/* 0774 */ jalr   $t9
/* 0778 */ sw     $t1, 0x3C($sp)
/* 077C */ lw     $gp, 0x30($sp)
/* 0780 */ lw     $a3, 0x0($s0)
/* 0784 */ lw     $v1, 0x38($sp)
/* 0788 */ lw     $t9, GOT_bcopy($gp)
/* 078C */ addiu  $a2, $zero, 0x20
/* 0790 */ or     $a1, $a3, $zero
/* 0794 */ jalr   $t9
/* 0798 */ addu   $a0, $v1, $a3
/* 079C */ lw     $t6, 0x74($sp)
/* 07A0 */ lw     $gp, 0x30($sp)
/* 07A4 */ lw     $t1, 0x3C($sp)
/* 07A8 */ beql   $t6, $zero, .L7BC
/* 07AC */ lw     $t3, 0x0($s0)
/* 07B0 */ b      .L7CC
/* 07B4 */ sw     $s1, 0x0($t6)
/* 07B8 */ lw     $t3, 0x0($s0)
.L7BC:
/* 07BC */ addu   $v0, $t3, $t1
/* 07C0 */ lbu    $t2, 0x12($v0)
/* 07C4 */ ori    $t4, $t2, 0x80
/* 07C8 */ sb     $t4, 0x12($v0)
.L7CC:
/* 07CC */ or     $v0, $s1, $zero
.L7D0:
/* 07D0 */ lw     $ra, 0x34($sp)
/* 07D4 */ lw     $s0, 0x28($sp)
/* 07D8 */ lw     $s1, 0x2C($sp)
/* 07DC */ jr     $ra
/* 07E0 */ addiu  $sp, $sp, 0x68

# Volume of the sound group from the options.
# export 3
glabel amSfxSetGroupVolume
/* 07E4 */ lui    $gp, 0x0
/* 07E8 */ ori    $gp, $gp, 0x0
/* 07EC */ nop
/* 07F0 */ addiu  $sp, $sp, -0x28
/* 07F4 */ sw     $a0, 0x28($sp)
/* 07F8 */ andi   $t6, $a0, 0xFF
/* 07FC */ or     $a0, $t6, $zero
/* 0800 */ sw     $ra, 0x24($sp)
/* 0804 */ sw     $gp, 0x20($sp)
/* 0808 */ sw     $s2, 0x1C($sp)
/* 080C */ sw     $s1, 0x18($sp)
/* 0810 */ sw     $s0, 0x14($sp)
/* 0814 */ sll    $s1, $a0, 8
/* 0818 */ andi   $t7, $s1, 0xFFFF
/* 081C */ or     $s1, $t7, $zero
/* 0820 */ or     $s0, $zero, $zero
/* 0824 */ addiu  $s2, $zero, 0x1
.L828:
/* 0828 */ lw     $t9, GOT_sndpSetGroupVolume($gp)
/* 082C */ andi   $a0, $s0, 0xFF
/* 0830 */ andi   $a1, $s1, 0xFFFF
/* 0834 */ jalr   $t9
/* 0838 */ nop
/* 083C */ addiu  $s0, $s0, 0x1
/* 0840 */ bne    $s0, $s2, .L828
/* 0844 */ lw     $gp, 0x20($sp)
/* 0848 */ lw     $ra, 0x24($sp)
/* 084C */ lw     $s0, 0x14($sp)
/* 0850 */ lw     $s1, 0x18($sp)
/* 0854 */ lw     $s2, 0x1C($sp)
/* 0858 */ jr     $ra
/* 085C */ addiu  $sp, $sp, 0x28

# Volume of a playing sound.
# export 4
glabel amSfxSetVolume
/* 0860 */ lui    $gp, 0x0
/* 0864 */ ori    $gp, $gp, 0x0
/* 0868 */ nop
/* 086C */ addiu  $sp, $sp, -0x20
/* 0870 */ sw     $ra, 0x1C($sp)
/* 0874 */ sw     $gp, 0x18($sp)
/* 0878 */ sw     $a1, 0x24($sp)
/* 087C */ or     $a3, $a0, $zero
/* 0880 */ andi   $a2, $a1, 0xFF
/* 0884 */ lw     $t6, GOT_bss($gp)
/* 0888 */ lw     $t6, %lo(bss_8)($t6)
/* 088C */ sltu   $at, $t6, $a3
/* 0890 */ bnel   $at, $zero, .L948
/* 0894 */ lw     $ra, 0x1C($sp)
/* 0898 */ lw     $t0, GOT_bss($gp)
/* 089C */ sll    $a1, $a3, 5
/* 08A0 */ addiu  $t0, $t0, %lo(bss_4)
/* 08A4 */ lw     $t7, 0x0($t0)
/* 08A8 */ addu   $v0, $t7, $a1
/* 08AC */ lw     $a0, 0x1C($v0)
/* 08B0 */ beql   $a0, $zero, .L948
/* 08B4 */ lw     $ra, 0x1C($sp)
/* 08B8 */ lbu    $t8, 0x2($v0)
/* 08BC */ addiu  $at, $zero, -0x2
/* 08C0 */ multu  $t8, $a2
/* 08C4 */ mflo   $t9
/* 08C8 */ sra    $t1, $t9, 7
/* 08CC */ sb     $t1, 0x16($v0)
/* 08D0 */ lw     $t2, 0x0($t0)
/* 08D4 */ addu   $v0, $t2, $a1
/* 08D8 */ lb     $t3, 0x17($v0)
/* 08DC */ lb     $t4, 0x16($v0)
/* 08E0 */ lb     $t7, 0x13($v0)
/* 08E4 */ multu  $t3, $t4
/* 08E8 */ mflo   $a2
/* 08EC */ sra    $t5, $a2, 7
/* 08F0 */ andi   $t6, $t5, 0xFF
/* 08F4 */ beq    $t6, $t7, .L944
/* 08F8 */ or     $v1, $t6, $zero
/* 08FC */ bne    $a0, $at, .L920
/* 0900 */ sb     $t6, 0x13($v0)
/* 0904 */ lw     $t9, GOT_func_80067650($gp)
/* 0908 */ sll    $a0, $t6, 8
/* 090C */ or     $a1, $zero, $zero
/* 0910 */ jalr   $t9
/* 0914 */ nop
/* 0918 */ b      .L944
/* 091C */ lw     $gp, 0x18($sp)
.L920:
/* 0920 */ addiu  $at, $zero, -0x1
/* 0924 */ beql   $a0, $at, .L948
/* 0928 */ lw     $ra, 0x1C($sp)
/* 092C */ lw     $t9, GOT_sndpSetParam($gp)
/* 0930 */ addiu  $a1, $zero, 0x8
/* 0934 */ sll    $a2, $v1, 8
/* 0938 */ jalr   $t9
/* 093C */ nop
/* 0940 */ lw     $gp, 0x18($sp)
.L944:
/* 0944 */ lw     $ra, 0x1C($sp)
.L948:
/* 0948 */ addiu  $sp, $sp, 0x20
/* 094C */ jr     $ra
/* 0950 */ nop

# Pitch of a playing sound times the pitch of the table.
# export 5
glabel amSfxSetSpeed
/* 0954 */ lui    $gp, 0x0
/* 0958 */ ori    $gp, $gp, 0x0
/* 095C */ nop
/* 0960 */ addiu  $sp, $sp, -0x20
/* 0964 */ sw     $a1, 0x24($sp)
/* 0968 */ or     $a1, $a0, $zero
/* 096C */ sw     $ra, 0x1C($sp)
/* 0970 */ sw     $gp, 0x18($sp)
/* 0974 */ sw     $a0, 0x20($sp)
/* 0978 */ lw     $t6, GOT_bss($gp)
/* 097C */ lw     $t6, %lo(bss_8)($t6)
/* 0980 */ sltu   $at, $t6, $a1
/* 0984 */ bnel   $at, $zero, .LA10
/* 0988 */ lw     $ra, 0x1C($sp)
/* 098C */ lw     $t7, GOT_bss($gp)
/* 0990 */ sll    $t8, $a1, 5
/* 0994 */ lw     $t7, %lo(bss_4)($t7)
/* 0998 */ addu   $v0, $t7, $t8
/* 099C */ lw     $a0, 0x1C($v0)
/* 09A0 */ beql   $a0, $zero, .LA10
/* 09A4 */ lw     $ra, 0x1C($sp)
/* 09A8 */ lbu    $t9, 0x4($v0)
/* 09AC */ lui    $at, 0x4F80
/* 09B0 */ mtc1   $t9, $f4
/* 09B4 */ bgez   $t9, .L9C8
/* 09B8 */ cvt.s.w $f6, $f4
/* 09BC */ mtc1   $at, $f8
/* 09C0 */ nop
/* 09C4 */ add.s  $f6, $f6, $f8
.L9C8:
/* 09C8 */ lui    $at, 0x42C8
/* 09CC */ mtc1   $at, $f10
/* 09D0 */ lwc1   $f18, 0x24($sp)
/* 09D4 */ addiu  $at, $zero, -0x2
/* 09D8 */ div.s  $f16, $f6, $f10
/* 09DC */ mul.s  $f4, $f18, $f16
/* 09E0 */ beq    $a0, $at, .LA0C
/* 09E4 */ swc1   $f4, 0x24($sp)
/* 09E8 */ addiu  $at, $zero, -0x1
/* 09EC */ beql   $a0, $at, .LA10
/* 09F0 */ lw     $ra, 0x1C($sp)
/* 09F4 */ lw     $t9, GOT_sndpSetParam($gp)
/* 09F8 */ addiu  $a1, $zero, 0x10
/* 09FC */ lw     $a2, 0x24($sp)
/* 0A00 */ jalr   $t9
/* 0A04 */ nop
/* 0A08 */ lw     $gp, 0x18($sp)
.LA0C:
/* 0A0C */ lw     $ra, 0x1C($sp)
.LA10:
/* 0A10 */ addiu  $sp, $sp, 0x20
/* 0A14 */ jr     $ra
/* 0A18 */ nop

# Stops a sound by its handle.
# export 6
glabel amSfxStop
/* 0A1C */ lui    $gp, 0x0
/* 0A20 */ ori    $gp, $gp, 0x0
/* 0A24 */ nop
/* 0A28 */ addiu  $sp, $sp, -0x20
/* 0A2C */ sw     $ra, 0x1C($sp)
/* 0A30 */ sw     $gp, 0x18($sp)
/* 0A34 */ lw     $t6, GOT_bss($gp)
/* 0A38 */ lw     $t6, %lo(bss_8)($t6)
/* 0A3C */ sltu   $at, $t6, $a0
/* 0A40 */ bnel   $at, $zero, .LA60
/* 0A44 */ lw     $ra, 0x1C($sp)
/* 0A48 */ lw     $t9, GOT_text($gp)
/* 0A4C */ addiu  $t9, $t9, %lo(amSfxFreeHandle)
/* 0A50 */ jalr   $t9
/* 0A54 */ nop
/* 0A58 */ lw     $gp, 0x18($sp)
/* 0A5C */ lw     $ra, 0x1C($sp)
.LA60:
/* 0A60 */ addiu  $sp, $sp, 0x20
/* 0A64 */ jr     $ra
/* 0A68 */ nop

# Stops all sounds of an object.
# export 7
glabel amSfxStopObject
/* 0A6C */ lui    $gp, 0x0
/* 0A70 */ ori    $gp, $gp, 0x0
/* 0A74 */ nop
/* 0A78 */ addiu  $sp, $sp, -0x30
/* 0A7C */ sw     $s3, 0x24($sp)
/* 0A80 */ or     $s3, $a0, $zero
/* 0A84 */ sw     $ra, 0x2C($sp)
/* 0A88 */ sw     $gp, 0x28($sp)
/* 0A8C */ sw     $s2, 0x20($sp)
/* 0A90 */ sw     $s1, 0x1C($sp)
/* 0A94 */ sw     $s0, 0x18($sp)
/* 0A98 */ beql   $s3, $zero, .LB30
/* 0A9C */ lw     $ra, 0x2C($sp)
/* 0AA0 */ lw     $v1, GOT_bss($gp)
/* 0AA4 */ addiu  $s0, $zero, 0x1
/* 0AA8 */ lw     $v1, %lo(bss_8)($v1)
/* 0AAC */ addiu  $v1, $v1, 0x1
/* 0AB0 */ slti   $at, $v1, 0x2
/* 0AB4 */ bnel   $at, $zero, .LB30
/* 0AB8 */ lw     $ra, 0x2C($sp)
/* 0ABC */ lw     $s2, GOT_bss($gp)
/* 0AC0 */ addiu  $s1, $zero, 0x20
/* 0AC4 */ addiu  $s2, $s2, %lo(bss_4)
.LAC8:
/* 0AC8 */ lw     $t6, 0x0($s2)
/* 0ACC */ addu   $v0, $t6, $s1
/* 0AD0 */ lbu    $t7, 0x12($v0)
/* 0AD4 */ andi   $t8, $t7, 0x40
/* 0AD8 */ beql   $t8, $zero, .LB20
/* 0ADC */ addiu  $s0, $s0, 0x1
/* 0AE0 */ lw     $t9, 0x18($v0)
/* 0AE4 */ bnel   $s3, $t9, .LB20
/* 0AE8 */ addiu  $s0, $s0, 0x1
/* 0AEC */ lw     $t0, 0x1C($v0)
/* 0AF0 */ beql   $t0, $zero, .LB20
/* 0AF4 */ addiu  $s0, $s0, 0x1
/* 0AF8 */ lw     $t9, GOT_text($gp)
/* 0AFC */ or     $a0, $s0, $zero
/* 0B00 */ addiu  $t9, $t9, %lo(amSfxFreeHandle)
/* 0B04 */ jalr   $t9
/* 0B08 */ nop
/* 0B0C */ lw     $gp, 0x28($sp)
/* 0B10 */ lw     $v1, GOT_bss($gp)
/* 0B14 */ lw     $v1, %lo(bss_8)($v1)
/* 0B18 */ addiu  $v1, $v1, 0x1
/* 0B1C */ addiu  $s0, $s0, 0x1
.LB20:
/* 0B20 */ slt    $at, $s0, $v1
/* 0B24 */ bnez   $at, .LAC8
/* 0B28 */ addiu  $s1, $s1, 0x20
/* 0B2C */ lw     $ra, 0x2C($sp)
.LB30:
/* 0B30 */ lw     $s0, 0x18($sp)
/* 0B34 */ lw     $s1, 0x1C($sp)
/* 0B38 */ lw     $s2, 0x20($sp)
/* 0B3C */ lw     $s3, 0x24($sp)
/* 0B40 */ jr     $ra
/* 0B44 */ addiu  $sp, $sp, 0x30

# Is this handle a sound that still plays?
# export 8
glabel amSfxIsPlaying
/* 0B48 */ lui    $gp, 0x0
/* 0B4C */ ori    $gp, $gp, 0x0
/* 0B50 */ nop
/* 0B54 */ bnez   $a0, .LB64
/* 0B58 */ nop
/* 0B5C */ jr     $ra
/* 0B60 */ or     $v0, $zero, $zero
.LB64:
/* 0B64 */ lw     $t6, GOT_bss($gp)
/* 0B68 */ lw     $t6, %lo(bss_8)($t6)
/* 0B6C */ sltu   $at, $t6, $a0
/* 0B70 */ beqz   $at, .LB80
/* 0B74 */ nop
/* 0B78 */ jr     $ra
/* 0B7C */ or     $v0, $zero, $zero
.LB80:
/* 0B80 */ lw     $t7, GOT_bss($gp)
/* 0B84 */ sll    $t8, $a0, 5
/* 0B88 */ addiu  $at, $zero, -0x1
/* 0B8C */ lw     $t7, %lo(bss_4)($t7)
/* 0B90 */ addu   $t9, $t7, $t8
/* 0B94 */ lw     $v0, 0x1C($t9)
/* 0B98 */ beqz   $v0, .LBA8
/* 0B9C */ nop
/* 0BA0 */ bnel   $v0, $at, .LBB4
/* 0BA4 */ addiu  $v0, $zero, 0x1
.LBA8:
/* 0BA8 */ jr     $ra
/* 0BAC */ or     $v0, $zero, $zero
/* 0BB0 */ addiu  $v0, $zero, 0x1
.LBB4:
/* 0BB4 */ jr     $ra
/* 0BB8 */ nop

# Lists objects with sounds of at least a given volume within a distance.
# export 9
glabel amSfxFindObjects
/* 0BBC */ lui    $gp, 0x0
/* 0BC0 */ ori    $gp, $gp, 0x0
/* 0BC4 */ nop
/* 0BC8 */ addiu  $sp, $sp, -0x88
/* 0BCC */ sw     $s6, 0x34($sp)
/* 0BD0 */ sw     $s5, 0x30($sp)
/* 0BD4 */ sw     $s3, 0x28($sp)
/* 0BD8 */ or     $s3, $a1, $zero
/* 0BDC */ or     $s5, $a2, $zero
/* 0BE0 */ addiu  $s6, $zero, -0x1
/* 0BE4 */ sw     $ra, 0x44($sp)
/* 0BE8 */ sw     $fp, 0x40($sp)
/* 0BEC */ sw     $gp, 0x3C($sp)
/* 0BF0 */ sw     $s7, 0x38($sp)
/* 0BF4 */ sw     $s4, 0x2C($sp)
/* 0BF8 */ sw     $s2, 0x24($sp)
/* 0BFC */ sw     $s1, 0x20($sp)
/* 0C00 */ sw     $s0, 0x1C($sp)
/* 0C04 */ sdc1   $f20, 0x10($sp)
/* 0C08 */ sw     $a0, 0x88($sp)
/* 0C0C */ sw     $a3, 0x94($sp)
/* 0C10 */ beq    $s3, $s6, .LC28
/* 0C14 */ addiu  $s1, $zero, 0x20
/* 0C18 */ multu  $s3, $s3
/* 0C1C */ mflo   $s3
/* 0C20 */ nop
/* 0C24 */ nop
.LC28:
/* 0C28 */ lw     $a0, GOT_bss($gp)
/* 0C2C */ or     $s2, $zero, $zero
/* 0C30 */ lw     $a0, %lo(bss_8)($a0)
/* 0C34 */ addiu  $a0, $a0, 0x1
/* 0C38 */ slti   $at, $a0, 0x2
/* 0C3C */ bnel   $at, $zero, .LD98
/* 0C40 */ or     $v0, $s2, $zero
/* 0C44 */ lw     $s4, GOT_bss($gp)
/* 0C48 */ addiu  $fp, $zero, -0x1
/* 0C4C */ lw     $s7, 0x98($sp)
/* 0C50 */ addiu  $s4, $s4, %lo(bss_4)
/* 0C54 */ lw     $t6, 0x0($s4)
.LC58:
/* 0C58 */ addu   $v0, $t6, $s1
/* 0C5C */ lw     $v1, 0x1C($v0)
/* 0C60 */ beqz   $v1, .LC70
/* 0C64 */ nop
/* 0C68 */ bnel   $fp, $v1, .LC7C
/* 0C6C */ lw     $s0, 0x18($v0)
.LC70:
/* 0C70 */ b      .LD84
/* 0C74 */ sll    $v0, $a0, 5
/* 0C78 */ lw     $s0, 0x18($v0)
.LC7C:
/* 0C7C */ bnez   $s0, .LC8C
/* 0C80 */ nop
/* 0C84 */ b      .LD84
/* 0C88 */ sll    $v0, $a0, 5
.LC8C:
/* 0C8C */ beq    $s5, $s6, .LCAC
/* 0C90 */ nop
/* 0C94 */ lb     $t7, 0x16($v0)
/* 0C98 */ slt    $at, $t7, $s5
/* 0C9C */ beqz   $at, .LCAC
/* 0CA0 */ nop
/* 0CA4 */ b      .LD84
/* 0CA8 */ sll    $v0, $a0, 5
.LCAC:
/* 0CAC */ beq    $s3, $s6, .LD50
/* 0CB0 */ lw     $a0, 0x88($sp)
/* 0CB4 */ lw     $t9, GOT_objGetWorldPosition($gp)
/* 0CB8 */ mtc1   $s3, $f4
/* 0CBC */ addiu  $a1, $sp, 0x74
/* 0CC0 */ addiu  $a2, $sp, 0x70
/* 0CC4 */ addiu  $a3, $sp, 0x6C
/* 0CC8 */ jalr   $t9
/* 0CCC */ cvt.s.w $f20, $f4
/* 0CD0 */ lw     $gp, 0x3C($sp)
/* 0CD4 */ or     $a0, $s0, $zero
/* 0CD8 */ addiu  $a1, $sp, 0x68
/* 0CDC */ lw     $t9, GOT_objGetWorldPosition($gp)
/* 0CE0 */ addiu  $a2, $sp, 0x64
/* 0CE4 */ addiu  $a3, $sp, 0x60
/* 0CE8 */ jalr   $t9
/* 0CEC */ nop
/* 0CF0 */ lwc1   $f6, 0x74($sp)
/* 0CF4 */ lwc1   $f8, 0x68($sp)
/* 0CF8 */ lwc1   $f10, 0x70($sp)
/* 0CFC */ lwc1   $f16, 0x64($sp)
/* 0D00 */ sub.s  $f2, $f6, $f8
/* 0D04 */ lwc1   $f8, 0x6C($sp)
/* 0D08 */ lw     $gp, 0x3C($sp)
/* 0D0C */ sub.s  $f0, $f10, $f16
/* 0D10 */ mul.s  $f18, $f2, $f2
/* 0D14 */ lwc1   $f10, 0x60($sp)
/* 0D18 */ mul.s  $f4, $f0, $f0
/* 0D1C */ sub.s  $f16, $f8, $f10
/* 0D20 */ add.s  $f6, $f18, $f4
/* 0D24 */ mul.s  $f18, $f16, $f0
/* 0D28 */ add.s  $f4, $f6, $f18
/* 0D2C */ c.lt.s $f20, $f4
/* 0D30 */ nop
/* 0D34 */ bc1fl  .LD54
/* 0D38 */ lw     $t8, 0x0($s4)
/* 0D3C */ lw     $a0, GOT_bss($gp)
/* 0D40 */ lw     $a0, %lo(bss_8)($a0)
/* 0D44 */ addiu  $a0, $a0, 0x1
/* 0D48 */ b      .LD84
/* 0D4C */ sll    $v0, $a0, 5
.LD50:
/* 0D50 */ lw     $t8, 0x0($s4)
.LD54:
/* 0D54 */ lw     $t1, 0x94($sp)
/* 0D58 */ sll    $t2, $s2, 2
/* 0D5C */ addu   $t9, $t8, $s1
/* 0D60 */ lw     $t0, 0x18($t9)
/* 0D64 */ addiu  $s2, $s2, 0x1
/* 0D68 */ addu   $t3, $t1, $t2
/* 0D6C */ beq    $s2, $s7, .LD94
/* 0D70 */ sw     $t0, 0x0($t3)
/* 0D74 */ lw     $a0, GOT_bss($gp)
/* 0D78 */ lw     $a0, %lo(bss_8)($a0)
/* 0D7C */ addiu  $a0, $a0, 0x1
/* 0D80 */ sll    $v0, $a0, 5
.LD84:
/* 0D84 */ addiu  $s1, $s1, 0x20
/* 0D88 */ slt    $at, $s1, $v0
/* 0D8C */ bnel   $at, $zero, .LC58
/* 0D90 */ lw     $t6, 0x0($s4)
.LD94:
/* 0D94 */ or     $v0, $s2, $zero
.LD98:
/* 0D98 */ lw     $ra, 0x44($sp)
/* 0D9C */ ldc1   $f20, 0x10($sp)
/* 0DA0 */ lw     $s0, 0x1C($sp)
/* 0DA4 */ lw     $s1, 0x20($sp)
/* 0DA8 */ lw     $s2, 0x24($sp)
/* 0DAC */ lw     $s3, 0x28($sp)
/* 0DB0 */ lw     $s4, 0x2C($sp)
/* 0DB4 */ lw     $s5, 0x30($sp)
/* 0DB8 */ lw     $s6, 0x34($sp)
/* 0DBC */ lw     $s7, 0x38($sp)
/* 0DC0 */ lw     $fp, 0x40($sp)
/* 0DC4 */ jr     $ra
/* 0DC8 */ addiu  $sp, $sp, 0x88

# sets the two results to 0 and returns 0
# export 10
glabel amSfxClearResultsExport10
/* 0DCC */ sw     $a0, 0x0($sp)
/* 0DD0 */ sw     $a1, 0x4($sp)
/* 0DD4 */ sw     $zero, 0x0($a2)
/* 0DD8 */ sw     $zero, 0x0($a3)
/* 0DDC */ or     $v0, $zero, $zero
/* 0DE0 */ jr     $ra
/* 0DE4 */ nop

# Reads the 14 byte record of a sound through a cache, with default values.
# export 11
glabel amSfxGetDef
/* 0DE8 */ lui    $gp, 0x0
/* 0DEC */ ori    $gp, $gp, 0x0
/* 0DF0 */ nop
/* 0DF4 */ addiu  $sp, $sp, -0x20
/* 0DF8 */ sw     $ra, 0x1C($sp)
/* 0DFC */ sw     $gp, 0x18($sp)
/* 0E00 */ sw     $a0, 0x20($sp)
/* 0E04 */ andi   $a2, $a0, 0xFFFF
/* 0E08 */ or     $a3, $a1, $zero
/* 0E0C */ blez   $a2, .LE28
/* 0E10 */ nop
/* 0E14 */ lw     $t6, GOT_bss($gp)
/* 0E18 */ lw     $t6, %lo(bss_10)($t6)
/* 0E1C */ slt    $at, $t6, $a2
/* 0E20 */ beqz   $at, .LE48
/* 0E24 */ addiu  $a2, $a2, -0x1
.LE28:
/* 0E28 */ lw     $t9, GOT_bzero($gp)
/* 0E2C */ or     $a0, $a3, $zero
/* 0E30 */ addiu  $a1, $zero, 0xE
/* 0E34 */ jalr   $t9
/* 0E38 */ nop
/* 0E3C */ lw     $gp, 0x18($sp)
/* 0E40 */ b      .LED4
/* 0E44 */ or     $v0, $zero, $zero
.LE48:
/* 0E48 */ lw     $t9, GOT_acacheFetch($gp)
/* 0E4C */ lw     $a0, GOT_bss($gp)
/* 0E50 */ andi   $a1, $a2, 0xFFFF
/* 0E54 */ sw     $a3, 0x24($sp)
/* 0E58 */ jalr   $t9
/* 0E5C */ lw     $a0, %lo(bss_128)($a0)
/* 0E60 */ lw     $gp, 0x18($sp)
/* 0E64 */ lw     $a3, 0x24($sp)
/* 0E68 */ beqz   $v0, .LE90
/* 0E6C */ or     $a0, $v0, $zero
/* 0E70 */ lw     $t9, GOT_bcopy($gp)
/* 0E74 */ or     $a1, $a3, $zero
/* 0E78 */ addiu  $a2, $zero, 0xE
/* 0E7C */ jalr   $t9
/* 0E80 */ sw     $a3, 0x24($sp)
/* 0E84 */ lw     $gp, 0x18($sp)
/* 0E88 */ b      .LE98
/* 0E8C */ lw     $a3, 0x24($sp)
.LE90:
/* 0E90 */ b      .LED4
/* 0E94 */ or     $v0, $zero, $zero
.LE98:
/* 0E98 */ lbu    $t8, 0x2($a3)
/* 0E9C */ addiu  $t1, $zero, 0x64
/* 0EA0 */ addiu  $t3, $zero, 0x40
/* 0EA4 */ bnez   $t8, .LEB4
/* 0EA8 */ addiu  $v0, $zero, 0x1
/* 0EAC */ addiu  $t9, $zero, 0x3F
/* 0EB0 */ sb     $t9, 0x2($a3)
.LEB4:
/* 0EB4 */ lbu    $t0, 0x4($a3)
/* 0EB8 */ bnel   $t0, $zero, .LEC8
/* 0EBC */ lbu    $t2, 0x5($a3)
/* 0EC0 */ sb     $t1, 0x4($a3)
/* 0EC4 */ lbu    $t2, 0x5($a3)
.LEC8:
/* 0EC8 */ bnez   $t2, .LED4
/* 0ECC */ nop
/* 0ED0 */ sb     $t3, 0x5($a3)
.LED4:
/* 0ED4 */ lw     $ra, 0x1C($sp)
/* 0ED8 */ addiu  $sp, $sp, 0x20
/* 0EDC */ jr     $ra
/* 0EE0 */ nop

# Empties the cache of the sound table.
# export 12
glabel amSfxFlushCache
/* 0EE4 */ lui    $gp, 0x0
/* 0EE8 */ ori    $gp, $gp, 0x0
/* 0EEC */ nop
/* 0EF0 */ addiu  $sp, $sp, -0x20
/* 0EF4 */ sw     $ra, 0x1C($sp)
/* 0EF8 */ sw     $gp, 0x18($sp)
/* 0EFC */ sw     $a0, 0x20($sp)
/* 0F00 */ sw     $a1, 0x24($sp)
/* 0F04 */ lw     $t9, GOT_acacheFlush($gp)
/* 0F08 */ lw     $a0, GOT_bss($gp)
/* 0F0C */ jalr   $t9
/* 0F10 */ lw     $a0, %lo(bss_128)($a0)
/* 0F14 */ lw     $gp, 0x18($sp)
/* 0F18 */ addiu  $v0, $zero, 0x1
/* 0F1C */ lw     $ra, 0x1C($sp)
/* 0F20 */ addiu  $sp, $sp, 0x20
/* 0F24 */ jr     $ra
/* 0F28 */ nop

# Plays a sound of the bank by its own number, past the table.
# export 13
glabel amSfxPlayRaw
/* 0F2C */ lui    $gp, 0x0
/* 0F30 */ ori    $gp, $gp, 0x0
/* 0F34 */ nop
/* 0F38 */ addiu  $sp, $sp, -0x40
/* 0F3C */ sw     $a1, 0x44($sp)
/* 0F40 */ andi   $t6, $a1, 0xFFFF
/* 0F44 */ or     $a1, $t6, $zero
/* 0F48 */ sw     $ra, 0x2C($sp)
/* 0F4C */ sw     $gp, 0x28($sp)
/* 0F50 */ sw     $s0, 0x24($sp)
/* 0F54 */ sw     $a0, 0x40($sp)
/* 0F58 */ sw     $a2, 0x48($sp)
/* 0F5C */ beql   $a1, $zero, .L10C0
/* 0F60 */ lw     $ra, 0x2C($sp)
/* 0F64 */ lw     $t7, GOT_bss($gp)
/* 0F68 */ or     $t0, $a1, $zero
/* 0F6C */ lw     $t2, 0x48($sp)
/* 0F70 */ lw     $t7, %lo(bss_0)($t7)
/* 0F74 */ lw     $t8, 0x4($t7)
/* 0F78 */ lw     $t9, 0xC($t8)
/* 0F7C */ lh     $t1, 0xE($t9)
/* 0F80 */ slt    $at, $t1, $a1
/* 0F84 */ bnez   $at, .L10BC
/* 0F88 */ or     $a1, $a3, $zero
/* 0F8C */ bnez   $t2, .LF9C
/* 0F90 */ lw     $t3, 0x48($sp)
/* 0F94 */ b      .LFB8
/* 0F98 */ or     $s0, $zero, $zero
.LF9C:
/* 0F9C */ lw     $t4, GOT_bss($gp)
/* 0FA0 */ lw     $v0, 0x0($t3)
/* 0FA4 */ lw     $t4, %lo(bss_8)($t4)
/* 0FA8 */ or     $s0, $v0, $zero
/* 0FAC */ sltu   $at, $t4, $v0
/* 0FB0 */ bnel   $at, $zero, .L10C0
/* 0FB4 */ lw     $ra, 0x2C($sp)
.LFB8:
/* 0FB8 */ lw     $t9, GOT_text($gp)
/* 0FBC */ or     $a0, $s0, $zero
/* 0FC0 */ lw     $a2, 0x50($sp)
/* 0FC4 */ addiu  $t9, $t9, %lo(amSfxNewHandle)
/* 0FC8 */ jalr   $t9
/* 0FCC */ sw     $t0, 0x38($sp)
/* 0FD0 */ lw     $gp, 0x28($sp)
/* 0FD4 */ lw     $t0, 0x38($sp)
/* 0FD8 */ sll    $t8, $v0, 5
/* 0FDC */ lw     $t9, GOT_bss($gp)
/* 0FE0 */ lw     $t5, GOT_bss($gp)
/* 0FE4 */ lui    $at, 0x3F80
/* 0FE8 */ lw     $t9, %lo(bss_4)($t9)
/* 0FEC */ lw     $t5, %lo(bss_0)($t5)
/* 0FF0 */ mtc1   $at, $f4
/* 0FF4 */ addu   $t1, $t8, $t9
/* 0FF8 */ lw     $t9, GOT_sndpAllocate($gp)
/* 0FFC */ lw     $a0, 0x4($t5)
/* 1000 */ sll    $a1, $t0, 16
/* 1004 */ sra    $t6, $a1, 16
/* 1008 */ addiu  $t2, $t1, 0x1C
/* 100C */ addiu  $t7, $zero, 0x1
/* 1010 */ or     $s0, $v0, $zero
/* 1014 */ sw     $t7, 0x18($sp)
/* 1018 */ sw     $t2, 0x1C($sp)
/* 101C */ or     $a1, $t6, $zero
/* 1020 */ sw     $zero, 0x14($sp)
/* 1024 */ addiu  $a2, $zero, 0x4000
/* 1028 */ addiu  $a3, $zero, 0x40
/* 102C */ jalr   $t9
/* 1030 */ swc1   $f4, 0x10($sp)
/* 1034 */ lw     $gp, 0x28($sp)
/* 1038 */ lw     $t0, 0x38($sp)
/* 103C */ sll    $v1, $s0, 5
/* 1040 */ lw     $a3, GOT_bss($gp)
/* 1044 */ addiu  $t3, $zero, -0x1
/* 1048 */ subu   $t4, $t3, $t0
/* 104C */ addiu  $a3, $a3, %lo(bss_4)
/* 1050 */ lw     $t5, 0x0($a3)
/* 1054 */ sll    $t1, $s0, 5
/* 1058 */ addiu  $a2, $zero, 0x20
/* 105C */ addu   $t6, $t5, $v1
/* 1060 */ sh     $t4, 0xE($t6)
/* 1064 */ lw     $t8, 0x0($a3)
/* 1068 */ lw     $t7, 0x40($sp)
/* 106C */ addu   $t9, $t8, $v1
/* 1070 */ sw     $t7, 0x18($t9)
/* 1074 */ lw     $t9, GOT_bcopy($gp)
/* 1078 */ lw     $a1, 0x0($a3)
/* 107C */ sw     $v1, 0x34($sp)
/* 1080 */ jalr   $t9
/* 1084 */ addu   $a0, $t1, $a1
/* 1088 */ lw     $gp, 0x28($sp)
/* 108C */ lw     $v0, 0x48($sp)
/* 1090 */ lw     $v1, 0x34($sp)
/* 1094 */ lw     $a3, GOT_bss($gp)
/* 1098 */ beqz   $v0, .L10A8
/* 109C */ addiu  $a3, $a3, %lo(bss_4)
/* 10A0 */ b      .L10BC
/* 10A4 */ sw     $s0, 0x0($v0)
.L10A8:
/* 10A8 */ lw     $t2, 0x0($a3)
/* 10AC */ addu   $v0, $t2, $v1
/* 10B0 */ lbu    $t3, 0x12($v0)
/* 10B4 */ ori    $t5, $t3, 0x80
/* 10B8 */ sb     $t5, 0x12($v0)
.L10BC:
/* 10BC */ lw     $ra, 0x2C($sp)
.L10C0:
/* 10C0 */ lw     $s0, 0x24($sp)
/* 10C4 */ addiu  $sp, $sp, 0x40
/* 10C8 */ jr     $ra
/* 10CC */ nop

# amSfxPlay with volume 0x7F, at an object or not.
# export 14
glabel amSfxPlayFromTrigger
/* 10D0 */ lui    $gp, 0x0
/* 10D4 */ ori    $gp, $gp, 0x0
/* 10D8 */ nop
/* 10DC */ addiu  $sp, $sp, -0x30
/* 10E0 */ sw     $a1, 0x34($sp)
/* 10E4 */ andi   $t6, $a1, 0xFFFF
/* 10E8 */ or     $a1, $t6, $zero
/* 10EC */ sw     $ra, 0x2C($sp)
/* 10F0 */ sw     $gp, 0x28($sp)
/* 10F4 */ or     $a3, $a2, $zero
/* 10F8 */ beqz   $a3, .L1134
/* 10FC */ addiu  $a2, $zero, 0x7F
/* 1100 */ lw     $t9, GOT_ro($gp)
/* 1104 */ lw     $t7, GOT_ro($gp)
/* 1108 */ addiu  $t8, $zero, 0x2BD
/* 110C */ addiu  $t9, $t9, %lo(ro_234)
/* 1110 */ sw     $t9, 0x18($sp)
/* 1114 */ lw     $t9, GOT_amSfxPlay($gp)
/* 1118 */ addiu  $t7, $t7, %lo(ro_224)
/* 111C */ sw     $t7, 0x10($sp)
/* 1120 */ sw     $t8, 0x14($sp)
/* 1124 */ jalr   $t9
/* 1128 */ addiu  $a2, $zero, 0x7F
/* 112C */ b      .L1164
/* 1130 */ lw     $gp, 0x28($sp)
.L1134:
/* 1134 */ lw     $t0, GOT_ro($gp)
/* 1138 */ lw     $t2, GOT_ro($gp)
/* 113C */ lw     $t9, GOT_amSfxPlay($gp)
/* 1140 */ addiu  $t1, $zero, 0x2BE
/* 1144 */ addiu  $t0, $t0, %lo(ro_238)
/* 1148 */ addiu  $t2, $t2, %lo(ro_248)
/* 114C */ sw     $t2, 0x18($sp)
/* 1150 */ sw     $t0, 0x10($sp)
/* 1154 */ sw     $t1, 0x14($sp)
/* 1158 */ jalr   $t9
/* 115C */ or     $a3, $zero, $zero
/* 1160 */ lw     $gp, 0x28($sp)
.L1164:
/* 1164 */ lw     $ra, 0x2C($sp)
/* 1168 */ addiu  $sp, $sp, 0x30
/* 116C */ jr     $ra
/* 1170 */ nop

# "Software bug in object (controlfunc %d)"
# export 15
glabel amSfxControl
/* 1174 */ lui    $gp, 0x0
/* 1178 */ ori    $gp, $gp, 0x0
/* 117C */ nop
/* 1180 */ addiu  $sp, $sp, -0x30
/* 1184 */ sw     $a1, 0x34($sp)
/* 1188 */ sw     $a2, 0x38($sp)
/* 118C */ andi   $t6, $a1, 0xFFFF
/* 1190 */ andi   $t7, $a2, 0xFF
/* 1194 */ or     $a2, $t7, $zero
/* 1198 */ or     $a1, $t6, $zero
/* 119C */ sw     $ra, 0x2C($sp)
/* 11A0 */ sw     $gp, 0x28($sp)
/* 11A4 */ beqz   $a3, .L11DC
/* 11A8 */ addiu  $t2, $zero, 0x2C6
/* 11AC */ addiu  $t9, $zero, 0x2C5
/* 11B0 */ lw     $t8, GOT_ro($gp)
/* 11B4 */ lw     $t0, GOT_ro($gp)
/* 11B8 */ sw     $t9, 0x14($sp)
/* 11BC */ lw     $t9, GOT_amSfxPlay($gp)
/* 11C0 */ addiu  $t8, $t8, %lo(ro_24C)
/* 11C4 */ addiu  $t0, $t0, %lo(ro_25C)
/* 11C8 */ sw     $t0, 0x18($sp)
/* 11CC */ jalr   $t9
/* 11D0 */ sw     $t8, 0x10($sp)
/* 11D4 */ b      .L1208
/* 11D8 */ lw     $gp, 0x28($sp)
.L11DC:
/* 11DC */ lw     $t1, GOT_ro($gp)
/* 11E0 */ lw     $t3, GOT_ro($gp)
/* 11E4 */ lw     $t9, GOT_amSfxPlay($gp)
/* 11E8 */ addiu  $t1, $t1, %lo(ro_260)
/* 11EC */ addiu  $t3, $t3, %lo(ro_270)
/* 11F0 */ sw     $t3, 0x18($sp)
/* 11F4 */ sw     $t1, 0x10($sp)
/* 11F8 */ or     $a3, $zero, $zero
/* 11FC */ jalr   $t9
/* 1200 */ sw     $t2, 0x14($sp)
/* 1204 */ lw     $gp, 0x28($sp)
.L1208:
/* 1208 */ lw     $ra, 0x2C($sp)
/* 120C */ addiu  $sp, $sp, 0x30
/* 1210 */ jr     $ra
/* 1214 */ nop

# Frees all sound places of an object, also those kept for reuse.
# export 16
glabel amSfxFreeObject
/* 1218 */ lui    $gp, 0x0
/* 121C */ ori    $gp, $gp, 0x0
/* 1220 */ nop
/* 1224 */ addiu  $sp, $sp, -0x30
/* 1228 */ sw     $s2, 0x1C($sp)
/* 122C */ or     $s2, $a0, $zero
/* 1230 */ sw     $ra, 0x2C($sp)
/* 1234 */ sw     $gp, 0x28($sp)
/* 1238 */ sw     $s4, 0x24($sp)
/* 123C */ sw     $s3, 0x20($sp)
/* 1240 */ sw     $s1, 0x18($sp)
/* 1244 */ sw     $s0, 0x14($sp)
/* 1248 */ beql   $s2, $zero, .L1304
/* 124C */ lw     $ra, 0x2C($sp)
/* 1250 */ lw     $a0, GOT_bss($gp)
/* 1254 */ addiu  $s0, $zero, 0x1
/* 1258 */ lw     $a0, %lo(bss_8)($a0)
/* 125C */ addiu  $a0, $a0, 0x1
/* 1260 */ slti   $at, $a0, 0x2
/* 1264 */ bnel   $at, $zero, .L1304
/* 1268 */ lw     $ra, 0x2C($sp)
/* 126C */ lw     $s3, GOT_bss($gp)
/* 1270 */ addiu  $s1, $zero, 0x20
/* 1274 */ addiu  $s3, $s3, %lo(bss_4)
.L1278:
/* 1278 */ lw     $t6, 0x0($s3)
/* 127C */ addu   $v0, $t6, $s1
/* 1280 */ lbu    $v1, 0x12($v0)
/* 1284 */ andi   $t7, $v1, 0x40
/* 1288 */ beql   $t7, $zero, .L12F4
/* 128C */ addiu  $s0, $s0, 0x1
/* 1290 */ lw     $t8, 0x18($v0)
/* 1294 */ bnel   $s2, $t8, .L12F4
/* 1298 */ addiu  $s0, $s0, 0x1
/* 129C */ andi   $t9, $v1, 0x80
/* 12A0 */ bnez   $t9, .L12CC
/* 12A4 */ nop
/* 12A8 */ lw     $v1, 0x1C($v0)
/* 12AC */ beqz   $v1, .L12CC
/* 12B0 */ nop
/* 12B4 */ lw     $t9, GOT_text($gp)
/* 12B8 */ or     $a0, $s0, $zero
/* 12BC */ addiu  $t9, $t9, %lo(amSfxFreeHandle)
/* 12C0 */ jalr   $t9
/* 12C4 */ nop
/* 12C8 */ lw     $gp, 0x28($sp)
.L12CC:
/* 12CC */ lw     $t9, GOT_text($gp)
/* 12D0 */ or     $a0, $s0, $zero
/* 12D4 */ addiu  $t9, $t9, %lo(amSfxFreeHandle)
/* 12D8 */ jalr   $t9
/* 12DC */ nop
/* 12E0 */ lw     $gp, 0x28($sp)
/* 12E4 */ lw     $a0, GOT_bss($gp)
/* 12E8 */ lw     $a0, %lo(bss_8)($a0)
/* 12EC */ addiu  $a0, $a0, 0x1
/* 12F0 */ addiu  $s0, $s0, 0x1
.L12F4:
/* 12F4 */ slt    $at, $s0, $a0
/* 12F8 */ bnez   $at, .L1278
/* 12FC */ addiu  $s1, $s1, 0x20
/* 1300 */ lw     $ra, 0x2C($sp)
.L1304:
/* 1304 */ lw     $s0, 0x14($sp)
/* 1308 */ lw     $s1, 0x18($sp)
/* 130C */ lw     $s2, 0x1C($sp)
/* 1310 */ lw     $s3, 0x20($sp)
/* 1314 */ lw     $s4, 0x24($sp)
/* 1318 */ jr     $ra
/* 131C */ addiu  $sp, $sp, 0x30

# named by its own warning
# export 20
glabel amSfxSetPitch
/* 1320 */ lui    $gp, 0x0
/* 1324 */ ori    $gp, $gp, 0x0
/* 1328 */ nop
/* 132C */ addiu  $sp, $sp, -0x50
/* 1330 */ sw     $ra, 0x2C($sp)
/* 1334 */ sw     $gp, 0x28($sp)
/* 1338 */ sw     $a0, 0x50($sp)
/* 133C */ sw     $a1, 0x54($sp)
/* 1340 */ sw     $a2, 0x58($sp)
/* 1344 */ sw     $a3, 0x5C($sp)
/* 1348 */ lw     $t9, GOT_camGetForSound($gp)
/* 134C */ jalr   $t9
/* 1350 */ nop
/* 1354 */ lw     $gp, 0x28($sp)
/* 1358 */ or     $a0, $v0, $zero
/* 135C */ sw     $v0, 0x30($sp)
/* 1360 */ lw     $t9, GOT_camCalcWorldPlace($gp)
/* 1364 */ jalr   $t9
/* 1368 */ nop
/* 136C */ lw     $v1, 0x30($sp)
/* 1370 */ lw     $v0, 0x50($sp)
/* 1374 */ lw     $gp, 0x28($sp)
/* 1378 */ lwc1   $f4, 0x4C($v1)
/* 137C */ lwc1   $f16, 0x44($v1)
/* 1380 */ lwc1   $f18, 0x48($v1)
/* 1384 */ swc1   $f4, 0x38($sp)
/* 1388 */ lwc1   $f6, 0x18($v0)
/* 138C */ lwc1   $f8, 0x1C($v0)
/* 1390 */ lwc1   $f4, 0x38($sp)
/* 1394 */ sub.s  $f2, $f6, $f16
/* 1398 */ lwc1   $f10, 0x20($v0)
/* 139C */ lw     $t9, GOT_sqrtf($gp)
/* 13A0 */ sub.s  $f0, $f8, $f18
/* 13A4 */ mul.s  $f6, $f2, $f2
/* 13A8 */ sub.s  $f14, $f10, $f4
/* 13AC */ mul.s  $f8, $f0, $f0
/* 13B0 */ add.s  $f10, $f6, $f8
/* 13B4 */ mul.s  $f4, $f14, $f14
/* 13B8 */ jalr   $t9
/* 13BC */ add.s  $f12, $f10, $f4
/* 13C0 */ lwc1   $f16, 0x60($sp)
/* 13C4 */ lw     $gp, 0x28($sp)
/* 13C8 */ lwc1   $f14, 0x5C($sp)
/* 13CC */ c.lt.s $f16, $f0
/* 13D0 */ lw     $a3, 0x64($sp)
/* 13D4 */ bc1fl  .L13E8
/* 13D8 */ c.le.s $f0, $f14
/* 13DC */ b      .L1440
/* 13E0 */ or     $v1, $zero, $zero
/* 13E4 */ c.le.s $f0, $f14
.L13E8:
/* 13E8 */ nop
/* 13EC */ bc1fl  .L1400
/* 13F0 */ sub.s  $f2, $f0, $f14
/* 13F4 */ b      .L1440
/* 13F8 */ addiu  $v1, $zero, 0x7F
/* 13FC */ sub.s  $f2, $f0, $f14
.L1400:
/* 1400 */ lui    $at, 0x42FE
/* 1404 */ mtc1   $at, $f6
/* 1408 */ sub.s  $f12, $f16, $f14
/* 140C */ sub.s  $f2, $f12, $f2
/* 1410 */ mul.s  $f8, $f2, $f6
/* 1414 */ div.s  $f2, $f8, $f12
/* 1418 */ trunc.w.s $f10, $f2
/* 141C */ mfc1   $v1, $f10
/* 1420 */ nop
/* 1424 */ slti   $at, $v1, 0x80
/* 1428 */ bnez   $at, .L1434
/* 142C */ nop
/* 1430 */ addiu  $v1, $zero, 0x7F
.L1434:
/* 1434 */ bgez   $v1, .L1440
/* 1438 */ nop
/* 143C */ or     $v1, $zero, $zero
.L1440:
/* 1440 */ blezl  $v1, .L14B0
/* 1444 */ lw     $a3, 0x64($sp)
/* 1448 */ lw     $t7, 0x0($a3)
/* 144C */ lw     $a0, 0x50($sp)
/* 1450 */ lhu    $a1, 0x56($sp)
/* 1454 */ bnez   $t7, .L14AC
/* 1458 */ andi   $a2, $v1, 0xFF
/* 145C */ addiu  $t9, $zero, 0x37B
/* 1460 */ lw     $t8, GOT_ro($gp)
/* 1464 */ lw     $t0, GOT_ro($gp)
/* 1468 */ sw     $t9, 0x14($sp)
/* 146C */ lw     $t9, GOT_amSfxPlay($gp)
/* 1470 */ addiu  $t8, $t8, %lo(ro_33C)
/* 1474 */ addiu  $t0, $t0, %lo(ro_34C)
/* 1478 */ sw     $t0, 0x18($sp)
/* 147C */ sw     $t8, 0x10($sp)
/* 1480 */ jalr   $t9
/* 1484 */ sw     $v1, 0x34($sp)
/* 1488 */ lw     $gp, 0x28($sp)
/* 148C */ lw     $t1, 0x64($sp)
/* 1490 */ lw     $a1, 0x58($sp)
/* 1494 */ lw     $t9, GOT_amSfxSetSpeed($gp)
/* 1498 */ lw     $a0, 0x0($t1)
/* 149C */ jalr   $t9
/* 14A0 */ nop
/* 14A4 */ lw     $gp, 0x28($sp)
/* 14A8 */ lw     $v1, 0x34($sp)
.L14AC:
/* 14AC */ lw     $a3, 0x64($sp)
.L14B0:
/* 14B0 */ lw     $a0, 0x0($a3)
/* 14B4 */ beql   $a0, $zero, .L14F8
/* 14B8 */ lw     $ra, 0x2C($sp)
/* 14BC */ bnez   $v1, .L14E0
/* 14C0 */ nop
/* 14C4 */ lw     $t9, GOT_amSfxStop($gp)
/* 14C8 */ jalr   $t9
/* 14CC */ nop
/* 14D0 */ lw     $t2, 0x64($sp)
/* 14D4 */ lw     $gp, 0x28($sp)
/* 14D8 */ b      .L14F4
/* 14DC */ sw     $zero, 0x0($t2)
.L14E0:
/* 14E0 */ lw     $t9, GOT_amSfxSetVolume($gp)
/* 14E4 */ andi   $a1, $v1, 0xFF
/* 14E8 */ jalr   $t9
/* 14EC */ nop
/* 14F0 */ lw     $gp, 0x28($sp)
.L14F4:
/* 14F4 */ lw     $ra, 0x2C($sp)
.L14F8:
/* 14F8 */ addiu  $sp, $sp, 0x50
/* 14FC */ jr     $ra
/* 1500 */ nop

# Pitch from the change of the distance between two objects.
# export 17
glabel amSfxDoppler
/* 1504 */ lui    $gp, 0x0
/* 1508 */ ori    $gp, $gp, 0x0
/* 150C */ nop
/* 1510 */ addiu  $sp, $sp, -0x48
/* 1514 */ sw     $a3, 0x54($sp)
/* 1518 */ or     $a3, $a0, $zero
/* 151C */ sw     $ra, 0x1C($sp)
/* 1520 */ sw     $gp, 0x18($sp)
/* 1524 */ sw     $a0, 0x48($sp)
/* 1528 */ beql   $a3, $zero, .L16D4
/* 152C */ lw     $ra, 0x1C($sp)
/* 1530 */ lwc1   $f4, 0xC($a2)
/* 1534 */ lwc1   $f6, 0xC($a1)
/* 1538 */ lwc1   $f8, 0x10($a2)
/* 153C */ lwc1   $f10, 0x10($a1)
/* 1540 */ sub.s  $f0, $f4, $f6
/* 1544 */ lwc1   $f6, 0x14($a1)
/* 1548 */ lwc1   $f4, 0x14($a2)
/* 154C */ sub.s  $f2, $f8, $f10
/* 1550 */ lwc1   $f10, 0x80($a1)
/* 1554 */ lwc1   $f8, 0x80($a2)
/* 1558 */ sub.s  $f14, $f4, $f6
/* 155C */ lwc1   $f6, 0x84($a1)
/* 1560 */ lwc1   $f4, 0x84($a2)
/* 1564 */ sub.s  $f16, $f8, $f10
/* 1568 */ lwc1   $f10, 0x88($a1)
/* 156C */ lwc1   $f8, 0x88($a2)
/* 1570 */ sub.s  $f18, $f4, $f6
/* 1574 */ mul.s  $f6, $f0, $f0
/* 1578 */ lw     $t9, GOT_sqrtf($gp)
/* 157C */ sub.s  $f4, $f8, $f10
/* 1580 */ mul.s  $f8, $f2, $f2
/* 1584 */ swc1   $f18, 0x24($sp)
/* 1588 */ swc1   $f16, 0x28($sp)
/* 158C */ swc1   $f4, 0x20($sp)
/* 1590 */ mul.s  $f4, $f14, $f14
/* 1594 */ sw     $a3, 0x48($sp)
/* 1598 */ add.s  $f10, $f6, $f8
/* 159C */ jalr   $t9
/* 15A0 */ add.s  $f12, $f10, $f4
/* 15A4 */ lwc1   $f16, 0x28($sp)
/* 15A8 */ lwc1   $f18, 0x24($sp)
/* 15AC */ lwc1   $f2, 0x20($sp)
/* 15B0 */ mul.s  $f6, $f16, $f16
/* 15B4 */ lw     $gp, 0x18($sp)
/* 15B8 */ swc1   $f0, 0x3C($sp)
/* 15BC */ mul.s  $f8, $f18, $f18
/* 15C0 */ lw     $t9, GOT_sqrtf($gp)
/* 15C4 */ mul.s  $f4, $f2, $f2
/* 15C8 */ add.s  $f10, $f6, $f8
/* 15CC */ jalr   $t9
/* 15D0 */ add.s  $f12, $f10, $f4
/* 15D4 */ lwc1   $f6, 0x3C($sp)
/* 15D8 */ lwc1   $f10, 0x54($sp)
/* 15DC */ lw     $gp, 0x18($sp)
/* 15E0 */ sub.s  $f8, $f0, $f6
/* 15E4 */ lw     $a3, 0x48($sp)
/* 15E8 */ lw     $at, GOT_ro($gp)
/* 15EC */ div.s  $f4, $f8, $f10
/* 15F0 */ lwc1   $f12, %lo(ro_4C0)($at)
/* 15F4 */ lui    $at, 0x3F80
/* 15F8 */ mtc1   $at, $f6
/* 15FC */ nop
/* 1600 */ add.s  $f2, $f4, $f6
/* 1604 */ c.lt.s $f2, $f12
/* 1608 */ nop
/* 160C */ bc1f   .L161C
/* 1610 */ nop
/* 1614 */ b      .L163C
/* 1618 */ swc1   $f12, 0x40($sp)
.L161C:
/* 161C */ lw     $at, GOT_ro($gp)
/* 1620 */ swc1   $f2, 0x40($sp)
/* 1624 */ lwc1   $f0, %lo(ro_4C4)($at)
/* 1628 */ c.lt.s $f0, $f2
/* 162C */ nop
/* 1630 */ bc1f   .L163C
/* 1634 */ nop
/* 1638 */ swc1   $f0, 0x40($sp)
.L163C:
/* 163C */ lw     $t6, GOT_bss($gp)
/* 1640 */ lw     $t6, %lo(bss_8)($t6)
/* 1644 */ slt    $at, $t6, $a3
/* 1648 */ bnel   $at, $zero, .L16D4
/* 164C */ lw     $ra, 0x1C($sp)
/* 1650 */ lw     $t7, GOT_bss($gp)
/* 1654 */ sll    $t8, $a3, 5
/* 1658 */ lw     $t7, %lo(bss_4)($t7)
/* 165C */ addu   $v0, $t7, $t8
/* 1660 */ lw     $a0, 0x1C($v0)
/* 1664 */ beql   $a0, $zero, .L16D4
/* 1668 */ lw     $ra, 0x1C($sp)
/* 166C */ lbu    $t9, 0x4($v0)
/* 1670 */ lui    $at, 0x4F80
/* 1674 */ mtc1   $t9, $f8
/* 1678 */ bgez   $t9, .L168C
/* 167C */ cvt.s.w $f10, $f8
/* 1680 */ mtc1   $at, $f4
/* 1684 */ nop
/* 1688 */ add.s  $f10, $f10, $f4
.L168C:
/* 168C */ lui    $at, 0x42C8
/* 1690 */ mtc1   $at, $f6
/* 1694 */ lwc1   $f4, 0x40($sp)
/* 1698 */ addiu  $at, $zero, -0x2
/* 169C */ div.s  $f8, $f10, $f6
/* 16A0 */ mul.s  $f10, $f4, $f8
/* 16A4 */ beq    $a0, $at, .L16D0
/* 16A8 */ swc1   $f10, 0x40($sp)
/* 16AC */ addiu  $at, $zero, -0x1
/* 16B0 */ beql   $a0, $at, .L16D4
/* 16B4 */ lw     $ra, 0x1C($sp)
/* 16B8 */ lw     $t9, GOT_sndpSetParam($gp)
/* 16BC */ addiu  $a1, $zero, 0x10
/* 16C0 */ lw     $a2, 0x40($sp)
/* 16C4 */ jalr   $t9
/* 16C8 */ nop
/* 16CC */ lw     $gp, 0x18($sp)
.L16D0:
/* 16D0 */ lw     $ra, 0x1C($sp)
.L16D4:
/* 16D4 */ addiu  $sp, $sp, 0x48
/* 16D8 */ jr     $ra
/* 16DC */ nop

# Volume of two endless sounds from a list of sources of the current map.
# export 18
glabel amSfxUpdateWater
/* 16E0 */ lui    $gp, 0x0
/* 16E4 */ ori    $gp, $gp, 0x0
/* 16E8 */ nop
/* 16EC */ addiu  $sp, $sp, -0x60
/* 16F0 */ sw     $ra, 0x3C($sp)
/* 16F4 */ sw     $gp, 0x38($sp)
/* 16F8 */ sw     $s1, 0x34($sp)
/* 16FC */ sw     $s0, 0x30($sp)
/* 1700 */ sdc1   $f20, 0x28($sp)
/* 1704 */ lw     $t9, GOT_objGetPlayer($gp)
/* 1708 */ jalr   $t9
/* 170C */ nop
/* 1710 */ lw     $gp, 0x38($sp)
/* 1714 */ lwc1   $f12, 0xC($v0)
/* 1718 */ lwc1   $f14, 0x14($v0)
/* 171C */ lw     $t9, GOT_trackGetMapAt($gp)
/* 1720 */ jalr   $t9
/* 1724 */ nop
/* 1728 */ lw     $gp, 0x38($sp)
/* 172C */ andi   $t7, $v0, 0xFF
/* 1730 */ andi   $s0, $v0, 0xFF
/* 1734 */ lw     $s1, GOT_bss($gp)
/* 1738 */ addiu  $s1, $s1, %lo(bss_1C)
/* 173C */ lbu    $t6, 0x0($s1)
/* 1740 */ bne    $t6, $t7, .L175C
/* 1744 */ nop
/* 1748 */ lw     $t8, GOT_bss($gp)
/* 174C */ lbu    $t8, %lo(bss_1E)($t8)
/* 1750 */ andi   $t9, $t8, 0x10
/* 1754 */ beqz   $t9, .L1788
/* 1758 */ nop
.L175C:
/* 175C */ lw     $t9, GOT_text($gp)
/* 1760 */ addiu  $t9, $t9, %lo(amSfxFindWater)
/* 1764 */ jalr   $t9
/* 1768 */ nop
/* 176C */ lw     $gp, 0x38($sp)
/* 1770 */ sb     $s0, 0x0($s1)
/* 1774 */ lw     $v1, GOT_bss($gp)
/* 1778 */ addiu  $v1, $v1, %lo(bss_1E)
/* 177C */ lbu    $t2, 0x0($v1)
/* 1780 */ andi   $t3, $t2, 0xFFEF
/* 1784 */ sb     $t3, 0x0($v1)
.L1788:
/* 1788 */ lw     $t4, GOT_bss($gp)
/* 178C */ lbu    $t4, %lo(bss_1D)($t4)
/* 1790 */ beql   $t4, $zero, .L1BFC
/* 1794 */ lw     $ra, 0x3C($sp)
/* 1798 */ lw     $t9, GOT_camGetView($gp)
/* 179C */ jalr   $t9
/* 17A0 */ nop
/* 17A4 */ lw     $gp, 0x38($sp)
/* 17A8 */ or     $t1, $zero, $zero
/* 17AC */ or     $t0, $zero, $zero
/* 17B0 */ lw     $t5, GOT_bss($gp)
/* 17B4 */ or     $v1, $zero, $zero
/* 17B8 */ addiu  $a0, $v0, 0xC
/* 17BC */ lbu    $t5, %lo(bss_1D)($t5)
/* 17C0 */ lui    $at, 0x42FE
/* 17C4 */ addiu  $s1, $zero, 0x7F
/* 17C8 */ blez   $t5, .L19B8
/* 17CC */ nop
/* 17D0 */ lw     $s0, GOT_bss($gp)
/* 17D4 */ mtc1   $at, $f20
/* 17D8 */ sw     $a0, 0x40($sp)
/* 17DC */ addiu  $s0, $s0, %lo(bss_28)
.L17E0:
/* 17E0 */ lw     $t9, GOT_vec3fDistance($gp)
/* 17E4 */ lw     $a0, 0x40($sp)
/* 17E8 */ or     $a1, $s0, $zero
/* 17EC */ sw     $v1, 0x58($sp)
/* 17F0 */ sw     $t0, 0x50($sp)
/* 17F4 */ jalr   $t9
/* 17F8 */ sw     $t1, 0x4C($sp)
/* 17FC */ lhu    $t6, 0xC($s0)
/* 1800 */ lw     $gp, 0x38($sp)
/* 1804 */ lw     $v1, 0x58($sp)
/* 1808 */ mtc1   $t6, $f4
/* 180C */ lw     $t0, 0x50($sp)
/* 1810 */ lw     $t1, 0x4C($sp)
/* 1814 */ bgez   $t6, .L182C
/* 1818 */ cvt.s.w $f2, $f4
/* 181C */ lui    $at, 0x4F80
/* 1820 */ mtc1   $at, $f6
/* 1824 */ nop
/* 1828 */ add.s  $f2, $f2, $f6
.L182C:
/* 182C */ c.lt.s $f0, $f2
/* 1830 */ nop
/* 1834 */ bc1fl  .L18D8
/* 1838 */ lhu    $t3, 0xE($s0)
/* 183C */ div.s  $f8, $f0, $f2
/* 1840 */ addiu  $t8, $zero, 0x1
/* 1844 */ lui    $at, 0x4F00
/* 1848 */ mul.s  $f10, $f8, $f20
/* 184C */ cfc1   $t7, $31
/* 1850 */ ctc1   $t8, $31
/* 1854 */ nop
/* 1858 */ cvt.w.s $f16, $f10
/* 185C */ cfc1   $t8, $31
/* 1860 */ nop
/* 1864 */ andi   $t8, $t8, 0x78
/* 1868 */ beql   $t8, $zero, .L18B8
/* 186C */ mfc1   $t8, $f16
/* 1870 */ mtc1   $at, $f16
/* 1874 */ addiu  $t8, $zero, 0x1
/* 1878 */ sub.s  $f16, $f10, $f16
/* 187C */ ctc1   $t8, $31
/* 1880 */ nop
/* 1884 */ cvt.w.s $f16, $f16
/* 1888 */ cfc1   $t8, $31
/* 188C */ nop
/* 1890 */ andi   $t8, $t8, 0x78
/* 1894 */ bnez   $t8, .L18AC
/* 1898 */ nop
/* 189C */ mfc1   $t8, $f16
/* 18A0 */ lui    $at, 0x8000
/* 18A4 */ b      .L18C4
/* 18A8 */ or     $t8, $t8, $at
.L18AC:
/* 18AC */ b      .L18C4
/* 18B0 */ addiu  $t8, $zero, -0x1
/* 18B4 */ mfc1   $t8, $f16
.L18B8:
/* 18B8 */ nop
/* 18BC */ bltz   $t8, .L18AC
/* 18C0 */ nop
.L18C4:
/* 18C4 */ andi   $t9, $t8, 0xFF
/* 18C8 */ ctc1   $t7, $31
/* 18CC */ subu   $t2, $s1, $t9
/* 18D0 */ addu   $t0, $t0, $t2
/* 18D4 */ lhu    $t3, 0xE($s0)
.L18D8:
/* 18D8 */ lui    $at, 0x4F80
/* 18DC */ mtc1   $t3, $f18
/* 18E0 */ bgez   $t3, .L18F4
/* 18E4 */ cvt.s.w $f2, $f18
/* 18E8 */ mtc1   $at, $f4
/* 18EC */ nop
/* 18F0 */ add.s  $f2, $f2, $f4
.L18F4:
/* 18F4 */ c.lt.s $f0, $f2
/* 18F8 */ nop
/* 18FC */ bc1f   .L199C
/* 1900 */ nop
/* 1904 */ div.s  $f6, $f0, $f2
/* 1908 */ addiu  $t5, $zero, 0x1
/* 190C */ lui    $at, 0x4F00
/* 1910 */ mul.s  $f8, $f6, $f20
/* 1914 */ cfc1   $t4, $31
/* 1918 */ ctc1   $t5, $31
/* 191C */ nop
/* 1920 */ cvt.w.s $f10, $f8
/* 1924 */ cfc1   $t5, $31
/* 1928 */ nop
/* 192C */ andi   $t5, $t5, 0x78
/* 1930 */ beql   $t5, $zero, .L1980
/* 1934 */ mfc1   $t5, $f10
/* 1938 */ mtc1   $at, $f10
/* 193C */ addiu  $t5, $zero, 0x1
/* 1940 */ sub.s  $f10, $f8, $f10
/* 1944 */ ctc1   $t5, $31
/* 1948 */ nop
/* 194C */ cvt.w.s $f10, $f10
/* 1950 */ cfc1   $t5, $31
/* 1954 */ nop
/* 1958 */ andi   $t5, $t5, 0x78
/* 195C */ bnez   $t5, .L1974
/* 1960 */ nop
/* 1964 */ mfc1   $t5, $f10
/* 1968 */ lui    $at, 0x8000
/* 196C */ b      .L198C
/* 1970 */ or     $t5, $t5, $at
.L1974:
/* 1974 */ b      .L198C
/* 1978 */ addiu  $t5, $zero, -0x1
/* 197C */ mfc1   $t5, $f10
.L1980:
/* 1980 */ nop
/* 1984 */ bltz   $t5, .L1974
/* 1988 */ nop
.L198C:
/* 198C */ andi   $t6, $t5, 0xFF
/* 1990 */ ctc1   $t4, $31
/* 1994 */ subu   $t7, $s1, $t6
/* 1998 */ addu   $t1, $t1, $t7
.L199C:
/* 199C */ lw     $t8, GOT_bss($gp)
/* 19A0 */ addiu  $v1, $v1, 0x1
/* 19A4 */ addiu  $s0, $s0, 0x10
/* 19A8 */ lbu    $t8, %lo(bss_1D)($t8)
/* 19AC */ slt    $at, $v1, $t8
/* 19B0 */ bnez   $at, .L17E0
/* 19B4 */ nop
.L19B8:
/* 19B8 */ lw     $v0, GOT_bss($gp)
/* 19BC */ srl    $t2, $t1, 1
/* 19C0 */ srl    $t4, $t0, 1
/* 19C4 */ lbu    $v0, %lo(bss_1E)($v0)
/* 19C8 */ andi   $t9, $v0, 0x1
/* 19CC */ beqz   $t9, .L19D8
/* 19D0 */ andi   $t3, $v0, 0x2
/* 19D4 */ or     $t1, $t2, $zero
.L19D8:
/* 19D8 */ beqz   $t3, .L19E4
/* 19DC */ andi   $t5, $v0, 0x4
/* 19E0 */ or     $t0, $t4, $zero
.L19E4:
/* 19E4 */ beqz   $t5, .L19F4
/* 19E8 */ andi   $t7, $v0, 0x8
/* 19EC */ srl    $t6, $t1, 1
/* 19F0 */ or     $t1, $t6, $zero
.L19F4:
/* 19F4 */ beqz   $t7, .L1A04
/* 19F8 */ sltiu  $at, $t1, 0x80
/* 19FC */ srl    $t8, $t0, 1
/* 1A00 */ or     $t0, $t8, $zero
.L1A04:
/* 1A04 */ bnel   $at, $zero, .L1A14
/* 1A08 */ sltiu  $at, $t0, 0x80
/* 1A0C */ addiu  $t1, $zero, 0x7F
/* 1A10 */ sltiu  $at, $t0, 0x80
.L1A14:
/* 1A14 */ bnez   $at, .L1A20
/* 1A18 */ nop
/* 1A1C */ addiu  $t0, $zero, 0x7F
.L1A20:
/* 1A20 */ bnez   $t0, .L1A5C
/* 1A24 */ nop
/* 1A28 */ lw     $s1, GOT_bss($gp)
/* 1A2C */ addiu  $s1, $s1, %lo(bss_18)
/* 1A30 */ lw     $a0, 0x0($s1)
/* 1A34 */ beqz   $a0, .L1A5C
/* 1A38 */ nop
/* 1A3C */ lw     $t9, GOT_amSfxStop($gp)
/* 1A40 */ sw     $t1, 0x4C($sp)
/* 1A44 */ jalr   $t9
/* 1A48 */ nop
/* 1A4C */ lw     $gp, 0x38($sp)
/* 1A50 */ lw     $t1, 0x4C($sp)
/* 1A54 */ b      .L1B18
/* 1A58 */ sw     $zero, 0x0($s1)
.L1A5C:
/* 1A5C */ lw     $s1, GOT_bss($gp)
/* 1A60 */ beqz   $t0, .L1B18
/* 1A64 */ addiu  $s1, $s1, %lo(bss_18)
/* 1A68 */ lw     $a0, 0x0($s1)
/* 1A6C */ addiu  $t9, $zero, 0x1
/* 1A70 */ andi   $a2, $t9, 0xFF
/* 1A74 */ bnez   $a0, .L1AD4
/* 1A78 */ addiu  $a1, $zero, 0x986
/* 1A7C */ lw     $s0, GOT_bss($gp)
/* 1A80 */ lw     $t2, GOT_ro($gp)
/* 1A84 */ lw     $t4, GOT_ro($gp)
/* 1A88 */ addiu  $s0, $s0, %lo(bss_1F)
/* 1A8C */ sb     $t9, 0x0($s0)
/* 1A90 */ lw     $t9, GOT_amSfxPlay($gp)
/* 1A94 */ addiu  $t3, $zero, 0x3F8
/* 1A98 */ addiu  $t2, $t2, %lo(ro_3B8)
/* 1A9C */ addiu  $t4, $t4, %lo(ro_3C8)
/* 1AA0 */ sw     $t4, 0x18($sp)
/* 1AA4 */ sw     $t2, 0x10($sp)
/* 1AA8 */ sw     $t3, 0x14($sp)
/* 1AAC */ or     $a0, $zero, $zero
/* 1AB0 */ or     $a3, $s1, $zero
/* 1AB4 */ sw     $t0, 0x50($sp)
/* 1AB8 */ jalr   $t9
/* 1ABC */ sw     $t1, 0x4C($sp)
/* 1AC0 */ lw     $gp, 0x38($sp)
/* 1AC4 */ lw     $t0, 0x50($sp)
/* 1AC8 */ lw     $t1, 0x4C($sp)
/* 1ACC */ lw     $a0, GOT_bss($gp)
/* 1AD0 */ lw     $a0, %lo(bss_18)($a0)
.L1AD4:
/* 1AD4 */ lw     $s0, GOT_bss($gp)
/* 1AD8 */ addiu  $s0, $s0, %lo(bss_1F)
/* 1ADC */ lbu    $v0, 0x0($s0)
/* 1AE0 */ sltu   $at, $t0, $v0
/* 1AE4 */ beqz   $at, .L1AF8
/* 1AE8 */ addiu  $t6, $v0, 0x1
/* 1AEC */ addiu  $t5, $v0, -0x1
/* 1AF0 */ b      .L1AFC
/* 1AF4 */ sb     $t5, 0x0($s0)
.L1AF8:
/* 1AF8 */ sb     $t6, 0x0($s0)
.L1AFC:
/* 1AFC */ lw     $t9, GOT_amSfxSetVolume($gp)
/* 1B00 */ lbu    $a1, 0x0($s0)
/* 1B04 */ sw     $t1, 0x4C($sp)
/* 1B08 */ jalr   $t9
/* 1B0C */ nop
/* 1B10 */ lw     $gp, 0x38($sp)
/* 1B14 */ lw     $t1, 0x4C($sp)
.L1B18:
/* 1B18 */ bnez   $t1, .L1B4C
/* 1B1C */ nop
/* 1B20 */ lw     $s1, GOT_bss($gp)
/* 1B24 */ addiu  $s1, $s1, %lo(bss_14)
/* 1B28 */ lw     $a0, 0x0($s1)
/* 1B2C */ beqz   $a0, .L1B4C
/* 1B30 */ nop
/* 1B34 */ lw     $t9, GOT_amSfxStop($gp)
/* 1B38 */ jalr   $t9
/* 1B3C */ nop
/* 1B40 */ lw     $gp, 0x38($sp)
/* 1B44 */ b      .L1BF8
/* 1B48 */ sw     $zero, 0x0($s1)
.L1B4C:
/* 1B4C */ lw     $s1, GOT_bss($gp)
/* 1B50 */ beqz   $t1, .L1BF8
/* 1B54 */ addiu  $s1, $s1, %lo(bss_14)
/* 1B58 */ lw     $a0, 0x0($s1)
/* 1B5C */ addiu  $t7, $zero, 0x1
/* 1B60 */ andi   $a2, $t7, 0xFF
/* 1B64 */ bnez   $a0, .L1BBC
/* 1B68 */ addiu  $a1, $zero, 0x987
/* 1B6C */ lw     $s0, GOT_bss($gp)
/* 1B70 */ addiu  $t9, $zero, 0x40C
/* 1B74 */ lw     $t8, GOT_ro($gp)
/* 1B78 */ addiu  $s0, $s0, %lo(bss_20)
/* 1B7C */ lw     $t2, GOT_ro($gp)
/* 1B80 */ sb     $t7, 0x0($s0)
/* 1B84 */ sw     $t9, 0x14($sp)
/* 1B88 */ lw     $t9, GOT_amSfxPlay($gp)
/* 1B8C */ addiu  $t8, $t8, %lo(ro_3CC)
/* 1B90 */ addiu  $t2, $t2, %lo(ro_3DC)
/* 1B94 */ sw     $t2, 0x18($sp)
/* 1B98 */ sw     $t8, 0x10($sp)
/* 1B9C */ or     $a0, $zero, $zero
/* 1BA0 */ or     $a3, $s1, $zero
/* 1BA4 */ jalr   $t9
/* 1BA8 */ sw     $t1, 0x4C($sp)
/* 1BAC */ lw     $gp, 0x38($sp)
/* 1BB0 */ lw     $t1, 0x4C($sp)
/* 1BB4 */ lw     $a0, GOT_bss($gp)
/* 1BB8 */ lw     $a0, %lo(bss_14)($a0)
.L1BBC:
/* 1BBC */ lw     $s0, GOT_bss($gp)
/* 1BC0 */ addiu  $s0, $s0, %lo(bss_20)
/* 1BC4 */ lbu    $v0, 0x0($s0)
/* 1BC8 */ sltu   $at, $t1, $v0
/* 1BCC */ beqz   $at, .L1BE0
/* 1BD0 */ addiu  $t4, $v0, 0x1
/* 1BD4 */ addiu  $t3, $v0, -0x1
/* 1BD8 */ b      .L1BE4
/* 1BDC */ sb     $t3, 0x0($s0)
.L1BE0:
/* 1BE0 */ sb     $t4, 0x0($s0)
.L1BE4:
/* 1BE4 */ lw     $t9, GOT_amSfxSetVolume($gp)
/* 1BE8 */ lbu    $a1, 0x0($s0)
/* 1BEC */ jalr   $t9
/* 1BF0 */ nop
/* 1BF4 */ lw     $gp, 0x38($sp)
.L1BF8:
/* 1BF8 */ lw     $ra, 0x3C($sp)
.L1BFC:
/* 1BFC */ ldc1   $f20, 0x28($sp)
/* 1C00 */ lw     $s0, 0x30($sp)
/* 1C04 */ lw     $s1, 0x34($sp)
/* 1C08 */ jr     $ra
/* 1C0C */ addiu  $sp, $sp, 0x60

# Four bits that halve the volumes of these two sounds.
# export 19
glabel amSfxSetWaterMute
/* 1C10 */ lui    $gp, 0x0
/* 1C14 */ ori    $gp, $gp, 0x0
/* 1C18 */ nop
/* 1C1C */ sw     $a0, 0x0($sp)
/* 1C20 */ andi   $t6, $a0, 0xFF
/* 1C24 */ or     $a0, $t6, $zero
/* 1C28 */ lw     $at, GOT_bss($gp)
/* 1C2C */ sb     $a0, %lo(bss_1E)($at)
/* 1C30 */ jr     $ra
/* 1C34 */ nop

# Lists up to 16 sources of the endless sounds in the map files.
glabel amSfxFindWater
/* 1C38 */ lui    $gp, 0x0
/* 1C3C */ ori    $gp, $gp, 0x0
/* 1C40 */ nop
/* 1C44 */ addiu  $sp, $sp, -0x38
/* 1C48 */ sw     $ra, 0x1C($sp)
/* 1C4C */ sw     $gp, 0x18($sp)
/* 1C50 */ lw     $t9, GOT_objGetPlayer($gp)
/* 1C54 */ jalr   $t9
/* 1C58 */ nop
/* 1C5C */ lw     $gp, 0x18($sp)
/* 1C60 */ bnez   $v0, .L1C70
/* 1C64 */ or     $v1, $v0, $zero
/* 1C68 */ b      .L1D48
/* 1C6C */ addiu  $v0, $zero, 0x1
.L1C70:
/* 1C70 */ lw     $t9, GOT_func_80044A20($gp)
/* 1C74 */ lwc1   $f12, 0xC($v1)
/* 1C78 */ lwc1   $f14, 0x14($v1)
/* 1C7C */ jalr   $t9
/* 1C80 */ addiu  $a2, $sp, 0x28
/* 1C84 */ lw     $gp, 0x18($sp)
/* 1C88 */ bnez   $v0, .L1C98
/* 1C8C */ or     $v1, $v0, $zero
/* 1C90 */ b      .L1D48
/* 1C94 */ addiu  $v0, $zero, 0x1
.L1C98:
/* 1C98 */ lw     $a2, GOT_bss($gp)
/* 1C9C */ lw     $t6, 0x28($sp)
/* 1CA0 */ or     $a1, $zero, $zero
/* 1CA4 */ addiu  $a2, $a2, %lo(bss_1D)
/* 1CA8 */ blez   $t6, .L1D44
/* 1CAC */ sb     $zero, 0x0($a2)
/* 1CB0 */ andi   $a0, $zero, 0xFF
/* 1CB4 */ slti   $at, $a0, 0x10
/* 1CB8 */ beql   $at, $zero, .L1D48
/* 1CBC */ or     $v0, $zero, $zero
/* 1CC0 */ lw     $t0, GOT_bss($gp)
/* 1CC4 */ addiu  $a3, $zero, 0x377
/* 1CC8 */ addiu  $t0, $t0, %lo(bss_28)
/* 1CCC */ lh     $t7, 0x0($v1)
.L1CD0:
/* 1CD0 */ bnel   $a3, $t7, .L1D1C
/* 1CD4 */ lbu    $v0, 0x2($v1)
/* 1CD8 */ lwc1   $f4, 0x8($v1)
/* 1CDC */ sll    $t8, $a0, 4
/* 1CE0 */ addu   $v0, $t0, $t8
/* 1CE4 */ swc1   $f4, 0x0($v0)
/* 1CE8 */ lwc1   $f6, 0xC($v1)
/* 1CEC */ addiu  $t4, $a0, 0x1
/* 1CF0 */ swc1   $f6, 0x4($v0)
/* 1CF4 */ lwc1   $f8, 0x10($v1)
/* 1CF8 */ swc1   $f8, 0x8($v0)
/* 1CFC */ lbu    $t9, 0x21($v1)
/* 1D00 */ sll    $t1, $t9, 4
/* 1D04 */ sh     $t1, 0xC($v0)
/* 1D08 */ lbu    $t2, 0x22($v1)
/* 1D0C */ sb     $t4, 0x0($a2)
/* 1D10 */ sll    $t3, $t2, 4
/* 1D14 */ sh     $t3, 0xE($v0)
/* 1D18 */ lbu    $v0, 0x2($v1)
.L1D1C:
/* 1D1C */ lw     $t6, 0x28($sp)
/* 1D20 */ sll    $t5, $v0, 2
/* 1D24 */ addu   $a1, $a1, $t5
/* 1D28 */ slt    $at, $a1, $t6
/* 1D2C */ beqz   $at, .L1D44
/* 1D30 */ addu   $v1, $v1, $t5
/* 1D34 */ lbu    $a0, 0x0($a2)
/* 1D38 */ slti   $at, $a0, 0x10
/* 1D3C */ bnel   $at, $zero, .L1CD0
/* 1D40 */ lh     $t7, 0x0($v1)
.L1D44:
/* 1D44 */ or     $v0, $zero, $zero
.L1D48:
/* 1D48 */ lw     $ra, 0x1C($sp)
/* 1D4C */ addiu  $sp, $sp, 0x38
/* 1D50 */ jr     $ra
/* 1D54 */ nop

# Finds a free sound place, or frees the one that is reused.
glabel amSfxNewHandle
/* 1D58 */ lui    $gp, 0x0
/* 1D5C */ ori    $gp, $gp, 0x0
/* 1D60 */ nop
/* 1D64 */ addiu  $sp, $sp, -0x20
/* 1D68 */ sw     $a2, 0x28($sp)
/* 1D6C */ or     $a2, $a0, $zero
/* 1D70 */ sw     $ra, 0x1C($sp)
/* 1D74 */ sw     $gp, 0x18($sp)
/* 1D78 */ sw     $a0, 0x20($sp)
/* 1D7C */ sw     $a1, 0x24($sp)
/* 1D80 */ bnez   $a2, .L1DF8
/* 1D84 */ nop
/* 1D88 */ lw     $a1, GOT_bss($gp)
/* 1D8C */ addiu  $v1, $zero, 0x1
/* 1D90 */ addiu  $a1, $a1, %lo(bss_8)
/* 1D94 */ lw     $a0, 0x0($a1)
/* 1D98 */ addiu  $a0, $a0, 0x1
/* 1D9C */ slti   $at, $a0, 0x2
/* 1DA0 */ bnez   $at, .L1DD4
/* 1DA4 */ nop
/* 1DA8 */ lw     $v0, GOT_bss($gp)
/* 1DAC */ lw     $v0, %lo(bss_4)($v0)
/* 1DB0 */ addiu  $v0, $v0, 0x20
.L1DB4:
/* 1DB4 */ lbu    $t6, 0x12($v0)
/* 1DB8 */ andi   $t7, $t6, 0x40
/* 1DBC */ beqz   $t7, .L1DD4
/* 1DC0 */ nop
/* 1DC4 */ addiu  $v1, $v1, 0x1
/* 1DC8 */ slt    $at, $v1, $a0
/* 1DCC */ bnez   $at, .L1DB4
/* 1DD0 */ addiu  $v0, $v0, 0x20
.L1DD4:
/* 1DD4 */ bne    $v1, $a0, .L1DF0
/* 1DD8 */ addiu  $at, $zero, 0x40
/* 1DDC */ bne    $a0, $at, .L1DF0
/* 1DE0 */ sw     $a0, 0x0($a1)
/* 1DE4 */ addiu  $t8, $a0, -0x1
/* 1DE8 */ sw     $t8, 0x0($a1)
/* 1DEC */ addiu  $v1, $zero, 0x1
.L1DF0:
/* 1DF0 */ b      .L1E14
/* 1DF4 */ or     $a2, $v1, $zero
.L1DF8:
/* 1DF8 */ lw     $a1, GOT_bss($gp)
/* 1DFC */ addiu  $a1, $a1, %lo(bss_8)
/* 1E00 */ lw     $t9, 0x0($a1)
/* 1E04 */ sltu   $at, $t9, $a2
/* 1E08 */ beqz   $at, .L1E14
/* 1E0C */ nop
/* 1E10 */ or     $a2, $zero, $zero
.L1E14:
/* 1E14 */ lw     $t1, GOT_bss($gp)
/* 1E18 */ lw     $t9, GOT_bzero($gp)
/* 1E1C */ sll    $t0, $a2, 5
/* 1E20 */ lw     $t1, %lo(bss_4)($t1)
/* 1E24 */ addiu  $a1, $zero, 0x20
/* 1E28 */ sw     $a2, 0x20($sp)
/* 1E2C */ jalr   $t9
/* 1E30 */ addu   $a0, $t0, $t1
/* 1E34 */ lw     $gp, 0x18($sp)
/* 1E38 */ lw     $v0, 0x20($sp)
/* 1E3C */ lw     $t2, GOT_bss($gp)
/* 1E40 */ sll    $t3, $v0, 5
/* 1E44 */ lw     $t2, %lo(bss_4)($t2)
/* 1E48 */ addu   $v1, $t2, $t3
/* 1E4C */ lbu    $t4, 0x12($v1)
/* 1E50 */ ori    $t5, $t4, 0x40
/* 1E54 */ sb     $t5, 0x12($v1)
/* 1E58 */ lw     $ra, 0x1C($sp)
/* 1E5C */ jr     $ra
/* 1E60 */ addiu  $sp, $sp, 0x20

# Stops a sound and frees its place.
glabel amSfxFreeHandle
/* 1E64 */ lui    $gp, 0x0
/* 1E68 */ ori    $gp, $gp, 0x0
/* 1E6C */ nop
/* 1E70 */ addiu  $sp, $sp, -0x30
/* 1E74 */ sw     $ra, 0x1C($sp)
/* 1E78 */ sw     $gp, 0x18($sp)
/* 1E7C */ bnez   $a0, .L1E8C
/* 1E80 */ nop
/* 1E84 */ b      .L1F68
/* 1E88 */ or     $v0, $zero, $zero
.L1E8C:
/* 1E8C */ lw     $a2, GOT_bss($gp)
/* 1E90 */ sll    $a1, $a0, 5
/* 1E94 */ addiu  $a2, $a2, %lo(bss_4)
/* 1E98 */ lw     $v0, 0x0($a2)
/* 1E9C */ addu   $v1, $v0, $a1
/* 1EA0 */ lbu    $t6, 0x12($v1)
/* 1EA4 */ andi   $t7, $t6, 0x40
/* 1EA8 */ bnel   $t7, $zero, .L1EBC
/* 1EAC */ lw     $a0, 0x1C($v1)
/* 1EB0 */ b      .L1F68
/* 1EB4 */ or     $v0, $zero, $zero
/* 1EB8 */ lw     $a0, 0x1C($v1)
.L1EBC:
/* 1EBC */ addiu  $at, $zero, -0x1
/* 1EC0 */ beql   $a0, $zero, .L1F4C
/* 1EC4 */ sw     $zero, 0x1C($v1)
/* 1EC8 */ beql   $a0, $at, .L1F4C
/* 1ECC */ sw     $zero, 0x1C($v1)
/* 1ED0 */ lw     $t8, 0x1C($v0)
/* 1ED4 */ addiu  $at, $zero, -0x2
/* 1ED8 */ bne    $a0, $t8, .L1EEC
/* 1EDC */ nop
/* 1EE0 */ sb     $zero, 0x12($v0)
/* 1EE4 */ lw     $t9, 0x0($a2)
/* 1EE8 */ sw     $zero, 0x1C($t9)
.L1EEC:
/* 1EEC */ bne    $a0, $at, .L1F20
/* 1EF0 */ nop
/* 1EF4 */ lw     $t9, GOT_func_8006758C($gp)
/* 1EF8 */ sw     $a1, 0x24($sp)
/* 1EFC */ jalr   $t9
/* 1F00 */ nop
/* 1F04 */ lw     $gp, 0x18($sp)
/* 1F08 */ lw     $a1, 0x24($sp)
/* 1F0C */ lw     $a2, GOT_bss($gp)
/* 1F10 */ addiu  $a2, $a2, %lo(bss_4)
/* 1F14 */ lw     $t0, 0x0($a2)
/* 1F18 */ b      .L1F48
/* 1F1C */ addu   $v1, $t0, $a1
.L1F20:
/* 1F20 */ lw     $t9, GOT_sndpStop($gp)
/* 1F24 */ sw     $a1, 0x24($sp)
/* 1F28 */ jalr   $t9
/* 1F2C */ nop
/* 1F30 */ lw     $gp, 0x18($sp)
/* 1F34 */ lw     $a1, 0x24($sp)
/* 1F38 */ lw     $a2, GOT_bss($gp)
/* 1F3C */ addiu  $a2, $a2, %lo(bss_4)
/* 1F40 */ lw     $t1, 0x0($a2)
/* 1F44 */ addu   $v1, $t1, $a1
.L1F48:
/* 1F48 */ sw     $zero, 0x1C($v1)
.L1F4C:
/* 1F4C */ lw     $t2, 0x0($a2)
/* 1F50 */ or     $v0, $zero, $zero
/* 1F54 */ addu   $t3, $t2, $a1
/* 1F58 */ sw     $zero, 0x18($t3)
/* 1F5C */ lw     $t4, 0x0($a2)
/* 1F60 */ addu   $t5, $t4, $a1
/* 1F64 */ sb     $zero, 0x12($t5)
.L1F68:
/* 1F68 */ lw     $ra, 0x1C($sp)
/* 1F6C */ addiu  $sp, $sp, 0x30
/* 1F70 */ jr     $ra
/* 1F74 */ nop

# Volume, panning and reverb of all sounds that belong to an object.
glabel amSfxUpdate3d
/* 1F78 */ lui    $gp, 0x0
/* 1F7C */ ori    $gp, $gp, 0x0
/* 1F80 */ nop
/* 1F84 */ addiu  $sp, $sp, -0x78
/* 1F88 */ sw     $ra, 0x44($sp)
/* 1F8C */ sw     $fp, 0x40($sp)
/* 1F90 */ sw     $gp, 0x3C($sp)
/* 1F94 */ sw     $s7, 0x38($sp)
/* 1F98 */ sw     $s6, 0x34($sp)
/* 1F9C */ sw     $s5, 0x30($sp)
/* 1FA0 */ sw     $s4, 0x2C($sp)
/* 1FA4 */ sw     $s3, 0x28($sp)
/* 1FA8 */ sw     $s2, 0x24($sp)
/* 1FAC */ sw     $s1, 0x20($sp)
/* 1FB0 */ sw     $s0, 0x1C($sp)
/* 1FB4 */ lw     $v1, GOT_bss($gp)
/* 1FB8 */ addiu  $s2, $zero, 0x1
/* 1FBC */ addiu  $s1, $zero, 0x20
/* 1FC0 */ lw     $v1, %lo(bss_8)($v1)
/* 1FC4 */ addiu  $fp, $sp, 0x5D
/* 1FC8 */ addiu  $s7, $sp, 0x5F
/* 1FCC */ addiu  $v1, $v1, 0x1
/* 1FD0 */ slti   $at, $v1, 0x2
/* 1FD4 */ bnez   $at, .L2210
/* 1FD8 */ addiu  $s6, $sp, 0x5A
/* 1FDC */ lw     $s3, GOT_bss($gp)
/* 1FE0 */ addiu  $s5, $zero, -0x1
/* 1FE4 */ addiu  $s4, $zero, -0x2
/* 1FE8 */ addiu  $s3, $s3, %lo(bss_4)
.L1FEC:
/* 1FEC */ lw     $t6, 0x0($s3)
/* 1FF0 */ addu   $v0, $t6, $s1
/* 1FF4 */ lw     $a0, 0x18($v0)
/* 1FF8 */ beql   $a0, $zero, .L2204
/* 1FFC */ addiu  $s2, $s2, 0x1
/* 2000 */ lw     $s0, 0x1C($v0)
/* 2004 */ beql   $s0, $zero, .L2204
/* 2008 */ addiu  $s2, $s2, 0x1
/* 200C */ beql   $s0, $s5, .L2204
/* 2010 */ addiu  $s2, $s2, 0x1
/* 2014 */ lbu    $t7, 0x7($v0)
/* 2018 */ addiu  $a1, $sp, 0x6C
/* 201C */ andi   $t8, $t7, 0x3
/* 2020 */ beql   $t8, $zero, .L2204
/* 2024 */ addiu  $s2, $s2, 0x1
/* 2028 */ lw     $t9, GOT_text($gp)
/* 202C */ addiu  $a2, $sp, 0x68
/* 2030 */ addiu  $a3, $sp, 0x64
/* 2034 */ addiu  $t9, $t9, %lo(amSfxGetOffset)
/* 2038 */ jalr   $t9
/* 203C */ sw     $s6, 0x10($sp)
/* 2040 */ lw     $t0, 0x0($s3)
/* 2044 */ lw     $gp, 0x3C($sp)
/* 2048 */ sll    $t9, $s2, 5
/* 204C */ addu   $a3, $t9, $t0
/* 2050 */ lw     $t9, GOT_text($gp)
/* 2054 */ lwc1   $f12, 0x6C($sp)
/* 2058 */ lwc1   $f14, 0x68($sp)
/* 205C */ addiu  $t9, $t9, %lo(amSfxCalcVolume)
/* 2060 */ lw     $a2, 0x64($sp)
/* 2064 */ jalr   $t9
/* 2068 */ sw     $s7, 0x10($sp)
/* 206C */ lw     $gp, 0x3C($sp)
/* 2070 */ lwc1   $f12, 0x6C($sp)
/* 2074 */ lwc1   $f14, 0x64($sp)
/* 2078 */ lw     $t9, GOT_text($gp)
/* 207C */ lhu    $a2, 0x5A($sp)
/* 2080 */ addiu  $a3, $sp, 0x5E
/* 2084 */ addiu  $t9, $t9, %lo(amSfxCalcPan)
/* 2088 */ jalr   $t9
/* 208C */ sw     $fp, 0x10($sp)
/* 2090 */ lw     $t2, 0x0($s3)
/* 2094 */ lb     $t1, 0x5F($sp)
/* 2098 */ lw     $gp, 0x3C($sp)
/* 209C */ addu   $t3, $t2, $s1
/* 20A0 */ sb     $t1, 0x17($t3)
/* 20A4 */ lw     $t4, 0x0($s3)
/* 20A8 */ lb     $t5, 0x5E($sp)
/* 20AC */ addu   $v0, $t4, $s1
/* 20B0 */ lb     $t6, 0x14($v0)
/* 20B4 */ beql   $t5, $t6, .L210C
/* 20B8 */ lb     $t9, 0x17($v0)
/* 20BC */ bne    $s0, $s4, .L20E8
/* 20C0 */ sb     $t5, 0x14($v0)
/* 20C4 */ lw     $t9, GOT_func_800676A4($gp)
/* 20C8 */ lb     $a0, 0x5E($sp)
/* 20CC */ or     $a1, $zero, $zero
/* 20D0 */ jalr   $t9
/* 20D4 */ nop
/* 20D8 */ lw     $t7, 0x0($s3)
/* 20DC */ lw     $gp, 0x3C($sp)
/* 20E0 */ b      .L2108
/* 20E4 */ addu   $v0, $t7, $s1
.L20E8:
/* 20E8 */ lw     $t9, GOT_sndpSetParam($gp)
/* 20EC */ or     $a0, $s0, $zero
/* 20F0 */ addiu  $a1, $zero, 0x4
/* 20F4 */ jalr   $t9
/* 20F8 */ lb     $a2, 0x5E($sp)
/* 20FC */ lw     $t8, 0x0($s3)
/* 2100 */ lw     $gp, 0x3C($sp)
/* 2104 */ addu   $v0, $t8, $s1
.L2108:
/* 2108 */ lb     $t9, 0x17($v0)
.L210C:
/* 210C */ lb     $t0, 0x16($v0)
/* 2110 */ multu  $t9, $t0
/* 2114 */ mflo   $t2
/* 2118 */ sra    $t1, $t2, 7
/* 211C */ sb     $t1, 0x5F($sp)
/* 2120 */ lbu    $v1, 0x3($v0)
/* 2124 */ sll    $t3, $t1, 24
/* 2128 */ sra    $t4, $t3, 24
/* 212C */ slt    $at, $t4, $v1
/* 2130 */ beql   $at, $zero, .L2140
/* 2134 */ lb     $t6, 0x5F($sp)
/* 2138 */ sb     $v1, 0x5F($sp)
/* 213C */ lb     $t6, 0x5F($sp)
.L2140:
/* 2140 */ lb     $t5, 0x13($v0)
/* 2144 */ beql   $t6, $t5, .L21AC
/* 2148 */ lb     $t2, 0x5D($sp)
/* 214C */ bne    $s0, $s4, .L217C
/* 2150 */ sb     $t6, 0x13($v0)
/* 2154 */ lb     $a0, 0x5F($sp)
/* 2158 */ lw     $t9, GOT_func_80067650($gp)
/* 215C */ or     $a1, $zero, $zero
/* 2160 */ sll    $t7, $a0, 8
/* 2164 */ jalr   $t9
/* 2168 */ or     $a0, $t7, $zero
/* 216C */ lw     $t8, 0x0($s3)
/* 2170 */ lw     $gp, 0x3C($sp)
/* 2174 */ b      .L21A8
/* 2178 */ addu   $v0, $t8, $s1
.L217C:
/* 217C */ lb     $a2, 0x5F($sp)
/* 2180 */ or     $a0, $s0, $zero
/* 2184 */ addiu  $a1, $zero, 0x8
/* 2188 */ sll    $t9, $a2, 8
/* 218C */ or     $a2, $t9, $zero
/* 2190 */ lw     $t9, GOT_sndpSetParam($gp)
/* 2194 */ jalr   $t9
/* 2198 */ nop
/* 219C */ lw     $t0, 0x0($s3)
/* 21A0 */ lw     $gp, 0x3C($sp)
/* 21A4 */ addu   $v0, $t0, $s1
.L21A8:
/* 21A8 */ lb     $t2, 0x5D($sp)
.L21AC:
/* 21AC */ addiu  $t1, $zero, -0x80
/* 21B0 */ blezl  $t2, .L21C4
/* 21B4 */ sb     $t1, 0x5D($sp)
/* 21B8 */ b      .L21C4
/* 21BC */ sb     $zero, 0x5D($sp)
/* 21C0 */ sb     $t1, 0x5D($sp)
.L21C4:
/* 21C4 */ lb     $t3, 0x5D($sp)
/* 21C8 */ lb     $t4, 0x15($v0)
/* 21CC */ beq    $t3, $t4, .L21F4
/* 21D0 */ nop
/* 21D4 */ beq    $s0, $s4, .L21F4
/* 21D8 */ sb     $t3, 0x15($v0)
/* 21DC */ lw     $t9, GOT_sndpSetParam($gp)
/* 21E0 */ or     $a0, $s0, $zero
/* 21E4 */ addiu  $a1, $zero, 0x100
/* 21E8 */ jalr   $t9
/* 21EC */ lb     $a2, 0x5D($sp)
/* 21F0 */ lw     $gp, 0x3C($sp)
.L21F4:
/* 21F4 */ lw     $v1, GOT_bss($gp)
/* 21F8 */ lw     $v1, %lo(bss_8)($v1)
/* 21FC */ addiu  $v1, $v1, 0x1
/* 2200 */ addiu  $s2, $s2, 0x1
.L2204:
/* 2204 */ slt    $at, $s2, $v1
/* 2208 */ bnez   $at, .L1FEC
/* 220C */ addiu  $s1, $s1, 0x20
.L2210:
/* 2210 */ lw     $ra, 0x44($sp)
/* 2214 */ lw     $s0, 0x1C($sp)
/* 2218 */ lw     $s1, 0x20($sp)
/* 221C */ lw     $s2, 0x24($sp)
/* 2220 */ lw     $s3, 0x28($sp)
/* 2224 */ lw     $s4, 0x2C($sp)
/* 2228 */ lw     $s5, 0x30($sp)
/* 222C */ lw     $s6, 0x34($sp)
/* 2230 */ lw     $s7, 0x38($sp)
/* 2234 */ lw     $fp, 0x40($sp)
/* 2238 */ jr     $ra
/* 223C */ addiu  $sp, $sp, 0x78

# Distance from the object to the camera on each axis, and the camera angle.
glabel amSfxGetOffset
/* 2240 */ lui    $gp, 0x0
/* 2244 */ ori    $gp, $gp, 0x0
/* 2248 */ nop
/* 224C */ addiu  $sp, $sp, -0x30
/* 2250 */ sw     $ra, 0x1C($sp)
/* 2254 */ sw     $gp, 0x18($sp)
/* 2258 */ sw     $a1, 0x34($sp)
/* 225C */ sw     $a2, 0x38($sp)
/* 2260 */ sw     $a3, 0x3C($sp)
/* 2264 */ lw     $t9, GOT_objGetWorldPosition($gp)
/* 2268 */ addiu  $a1, $sp, 0x28
/* 226C */ addiu  $a2, $sp, 0x24
/* 2270 */ jalr   $t9
/* 2274 */ addiu  $a3, $sp, 0x20
/* 2278 */ lw     $gp, 0x18($sp)
/* 227C */ lw     $t9, GOT_camGetForSound($gp)
/* 2280 */ jalr   $t9
/* 2284 */ nop
/* 2288 */ lw     $gp, 0x18($sp)
/* 228C */ or     $a0, $v0, $zero
/* 2290 */ sw     $v0, 0x2C($sp)
/* 2294 */ lw     $t9, GOT_camCalcWorldPlace($gp)
/* 2298 */ jalr   $t9
/* 229C */ nop
/* 22A0 */ lw     $v1, 0x2C($sp)
/* 22A4 */ lwc1   $f6, 0x28($sp)
/* 22A8 */ lw     $t6, 0x34($sp)
/* 22AC */ lwc1   $f4, 0x44($v1)
/* 22B0 */ lw     $gp, 0x18($sp)
/* 22B4 */ sub.s  $f8, $f4, $f6
/* 22B8 */ swc1   $f8, 0x0($t6)
/* 22BC */ lwc1   $f16, 0x24($sp)
/* 22C0 */ lwc1   $f10, 0x48($v1)
/* 22C4 */ lw     $t7, 0x38($sp)
/* 22C8 */ sub.s  $f18, $f10, $f16
/* 22CC */ swc1   $f18, 0x0($t7)
/* 22D0 */ lwc1   $f6, 0x20($sp)
/* 22D4 */ lwc1   $f4, 0x4C($v1)
/* 22D8 */ lw     $t8, 0x3C($sp)
/* 22DC */ sub.s  $f8, $f4, $f6
/* 22E0 */ swc1   $f8, 0x0($t8)
/* 22E4 */ lw     $t0, 0x40($sp)
/* 22E8 */ lh     $t9, 0x0($v1)
/* 22EC */ sh     $t9, 0x0($t0)
/* 22F0 */ lw     $ra, 0x1C($sp)
/* 22F4 */ jr     $ra
/* 22F8 */ addiu  $sp, $sp, 0x30

# Volume from the distance and the near and far limit.
glabel amSfxCalcVolume
/* 22FC */ lui    $gp, 0x0
/* 2300 */ ori    $gp, $gp, 0x0
/* 2304 */ nop
/* 2308 */ addiu  $sp, $sp, -0x20
/* 230C */ sw     $ra, 0x1C($sp)
/* 2310 */ sw     $gp, 0x18($sp)
/* 2314 */ swc1   $f12, 0x20($sp)
/* 2318 */ sw     $a2, 0x28($sp)
/* 231C */ sw     $a3, 0x2C($sp)
/* 2320 */ lwc1   $f4, 0x20($sp)
/* 2324 */ lwc1   $f16, 0x28($sp)
/* 2328 */ lw     $t9, GOT_sqrtf($gp)
/* 232C */ mul.s  $f6, $f4, $f4
/* 2330 */ nop
/* 2334 */ mul.s  $f8, $f14, $f14
/* 2338 */ add.s  $f10, $f6, $f8
/* 233C */ mul.s  $f18, $f16, $f16
/* 2340 */ jalr   $t9
/* 2344 */ add.s  $f12, $f10, $f18
/* 2348 */ lw     $a0, 0x2C($sp)
/* 234C */ lw     $gp, 0x18($sp)
/* 2350 */ lui    $at, 0x4F80
/* 2354 */ lhu    $v0, 0xA($a0)
/* 2358 */ lw     $t7, 0x30($sp)
/* 235C */ mtc1   $v0, $f4
/* 2360 */ bgez   $v0, .L2374
/* 2364 */ cvt.s.w $f2, $f4
/* 2368 */ mtc1   $at, $f6
/* 236C */ nop
/* 2370 */ add.s  $f2, $f2, $f6
.L2374:
/* 2374 */ c.lt.s $f0, $f2
/* 2378 */ addiu  $t6, $zero, 0x7F
/* 237C */ bc1fl  .L2390
/* 2380 */ lhu    $v1, 0xC($a0)
/* 2384 */ b      .L2428
/* 2388 */ sb     $t6, 0x0($t7)
/* 238C */ lhu    $v1, 0xC($a0)
.L2390:
/* 2390 */ lui    $at, 0x4F80
/* 2394 */ lw     $t8, 0x30($sp)
/* 2398 */ mtc1   $v1, $f8
/* 239C */ bgez   $v1, .L23B0
/* 23A0 */ cvt.s.w $f16, $f8
/* 23A4 */ mtc1   $at, $f10
/* 23A8 */ nop
/* 23AC */ add.s  $f16, $f16, $f10
.L23B0:
/* 23B0 */ c.lt.s $f16, $f0
/* 23B4 */ nop
/* 23B8 */ bc1fl  .L23CC
/* 23BC */ subu   $t9, $v1, $v0
/* 23C0 */ b      .L2428
/* 23C4 */ sb     $zero, 0x0($t8)
/* 23C8 */ subu   $t9, $v1, $v0
.L23CC:
/* 23CC */ mtc1   $t9, $f18
/* 23D0 */ mtc1   $zero, $f4
/* 23D4 */ sub.s  $f14, $f0, $f2
/* 23D8 */ lw     $t4, 0x30($sp)
/* 23DC */ cvt.s.w $f12, $f18
/* 23E0 */ c.eq.s $f12, $f4
/* 23E4 */ nop
/* 23E8 */ bc1tl  .L2424
/* 23EC */ addiu  $t3, $zero, 0x7F
/* 23F0 */ div.s  $f14, $f14, $f12
/* 23F4 */ lui    $at, 0x3F80
/* 23F8 */ mtc1   $at, $f6
/* 23FC */ lui    $at, 0x42FE
/* 2400 */ mtc1   $at, $f8
/* 2404 */ lw     $t2, 0x30($sp)
/* 2408 */ sub.s  $f14, $f6, $f14
/* 240C */ mul.s  $f10, $f8, $f14
/* 2410 */ trunc.w.s $f16, $f10
/* 2414 */ mfc1   $t1, $f16
/* 2418 */ b      .L2428
/* 241C */ sb     $t1, 0x0($t2)
/* 2420 */ addiu  $t3, $zero, 0x7F
.L2424:
/* 2424 */ sb     $t3, 0x0($t4)
.L2428:
/* 2428 */ lw     $ra, 0x1C($sp)
/* 242C */ addiu  $sp, $sp, 0x20
/* 2430 */ jr     $ra
/* 2434 */ nop

# Left-right and front-back position from the angle to the camera.
glabel amSfxCalcPan
/* 2438 */ lui    $gp, 0x0
/* 243C */ ori    $gp, $gp, 0x0
/* 2440 */ nop
/* 2444 */ addiu  $sp, $sp, -0x38
/* 2448 */ sw     $ra, 0x1C($sp)
/* 244C */ sw     $gp, 0x18($sp)
/* 2450 */ swc1   $f12, 0x38($sp)
/* 2454 */ sw     $a2, 0x40($sp)
/* 2458 */ sw     $a3, 0x44($sp)
/* 245C */ lwc1   $f4, 0x38($sp)
/* 2460 */ lw     $t9, GOT_sqrtf($gp)
/* 2464 */ swc1   $f14, 0x3C($sp)
/* 2468 */ mul.s  $f6, $f4, $f4
/* 246C */ nop
/* 2470 */ mul.s  $f8, $f14, $f14
/* 2474 */ jalr   $t9
/* 2478 */ add.s  $f12, $f6, $f8
/* 247C */ lw     $gp, 0x18($sp)
/* 2480 */ lwc1   $f14, 0x3C($sp)
/* 2484 */ swc1   $f0, 0x34($sp)
/* 2488 */ lw     $t9, GOT_arctan2f($gp)
/* 248C */ lwc1   $f12, 0x38($sp)
/* 2490 */ jalr   $t9
/* 2494 */ nop
/* 2498 */ lw     $t6, 0x40($sp)
/* 249C */ negu   $t7, $v0
/* 24A0 */ addiu  $at, $zero, -0x8000
/* 24A4 */ subu   $a0, $t6, $t7
/* 24A8 */ addu   $a0, $a0, $at
/* 24AC */ ori    $at, $zero, 0x8001
/* 24B0 */ slt    $at, $a0, $at
/* 24B4 */ lw     $gp, 0x18($sp)
/* 24B8 */ bnez   $at, .L24CC
/* 24BC */ or     $v1, $a0, $zero
/* 24C0 */ lui    $at, 0xFFFF
/* 24C4 */ ori    $at, $at, 0x1
/* 24C8 */ addu   $v1, $a0, $at
.L24CC:
/* 24CC */ slti   $at, $v1, -0x8000
/* 24D0 */ beqz   $at, .L24E0
/* 24D4 */ lwc1   $f16, 0x34($sp)
/* 24D8 */ ori    $at, $zero, 0xFFFF
/* 24DC */ addu   $v1, $v1, $at
.L24E0:
/* 24E0 */ lui    $at, 0x42C8
/* 24E4 */ mtc1   $at, $f10
/* 24E8 */ sll    $a0, $v1, 16
/* 24EC */ c.le.s $f16, $f10
/* 24F0 */ nop
/* 24F4 */ bc1f   .L25A8
/* 24F8 */ nop
/* 24FC */ lw     $t9, GOT_sins($gp)
/* 2500 */ sll    $a0, $v1, 16
/* 2504 */ sra    $t8, $a0, 16
/* 2508 */ or     $a0, $t8, $zero
/* 250C */ jalr   $t9
/* 2510 */ sw     $t8, 0x24($sp)
/* 2514 */ lw     $gp, 0x18($sp)
/* 2518 */ lwc1   $f18, 0x34($sp)
/* 251C */ lw     $a0, 0x24($sp)
/* 2520 */ lw     $at, GOT_ro($gp)
/* 2524 */ lwc1   $f4, %lo(ro_4C8)($at)
/* 2528 */ mul.s  $f0, $f18, $f4
/* 252C */ bgez   $v0, .L253C
/* 2530 */ sra    $t9, $v0, 10
/* 2534 */ addiu  $at, $v0, 0x3FF
/* 2538 */ sra    $t9, $at, 10
.L253C:
/* 253C */ mtc1   $t9, $f6
/* 2540 */ lw     $t9, GOT_coss($gp)
/* 2544 */ swc1   $f0, 0x20($sp)
/* 2548 */ cvt.s.w $f8, $f6
/* 254C */ mul.s  $f10, $f8, $f0
/* 2550 */ neg.s  $f16, $f10
/* 2554 */ trunc.w.s $f18, $f16
/* 2558 */ mfc1   $t1, $f18
/* 255C */ jalr   $t9
/* 2560 */ sb     $t1, 0x2B($sp)
/* 2564 */ lwc1   $f0, 0x20($sp)
/* 2568 */ lw     $gp, 0x18($sp)
/* 256C */ bgez   $v0, .L257C
/* 2570 */ sra    $t2, $v0, 10
/* 2574 */ addiu  $at, $v0, 0x3FF
/* 2578 */ sra    $t2, $at, 10
.L257C:
/* 257C */ mtc1   $t2, $f4
/* 2580 */ nop
/* 2584 */ cvt.s.w $f6, $f4
/* 2588 */ mul.s  $f8, $f6, $f0
/* 258C */ neg.s  $f10, $f8
/* 2590 */ trunc.w.s $f16, $f10
/* 2594 */ mfc1   $v1, $f16
/* 2598 */ nop
/* 259C */ sll    $t4, $v1, 24
/* 25A0 */ b      .L2604
/* 25A4 */ sra    $v1, $t4, 24
.L25A8:
/* 25A8 */ lw     $t9, GOT_sins2($gp)
/* 25AC */ sra    $t6, $a0, 16
/* 25B0 */ or     $a0, $t6, $zero
/* 25B4 */ jalr   $t9
/* 25B8 */ sw     $t6, 0x24($sp)
/* 25BC */ lw     $gp, 0x18($sp)
/* 25C0 */ negu   $t7, $v0
/* 25C4 */ lw     $a0, 0x24($sp)
/* 25C8 */ lw     $t9, GOT_coss2($gp)
/* 25CC */ bgez   $t7, .L25DC
/* 25D0 */ sra    $t8, $t7, 10
/* 25D4 */ addiu  $at, $t7, 0x3FF
/* 25D8 */ sra    $t8, $at, 10
.L25DC:
/* 25DC */ jalr   $t9
/* 25E0 */ sb     $t8, 0x2B($sp)
/* 25E4 */ negu   $v1, $v0
/* 25E8 */ lw     $gp, 0x18($sp)
/* 25EC */ bgez   $v1, .L25FC
/* 25F0 */ sra    $t9, $v1, 10
/* 25F4 */ addiu  $at, $v1, 0x3FF
/* 25F8 */ sra    $t9, $at, 10
.L25FC:
/* 25FC */ sll    $t0, $t9, 24
/* 2600 */ sra    $v1, $t0, 24
.L2604:
/* 2604 */ lb     $t4, 0x2B($sp)
/* 2608 */ lw     $t6, 0x44($sp)
/* 260C */ negu   $t3, $v1
/* 2610 */ addiu  $t5, $t4, 0x40
/* 2614 */ sb     $t5, 0x0($t6)
/* 2618 */ lw     $t7, 0x48($sp)
/* 261C */ sb     $t3, 0x0($t7)
/* 2620 */ lw     $ra, 0x1C($sp)
/* 2624 */ jr     $ra
/* 2628 */ addiu  $sp, $sp, 0x38
/* 262C */ nop

dll_rodata
ro_0:
    .asciz "AMSFX: Error sound effects bank missing!\n"
    .balign 4
    .asciz "amSfxPlayEx failed\n"
    .balign 4
    .asciz "amSfxSetVol: Warning,sound handle '%d' out of range.\n"
    .balign 4
    .asciz "amSfxSetVol: Warning,invalid handle '%d'.\n"
    .balign 4
    .asciz "amSfxSetPitch: Warning,sound handle '%d' out of range.\n"
    .balign 4
    .asciz "amSfxSetPitch: Warning,invalid handle '%d'.\n"
    .balign 4
    .asciz "amSfxStop: Warning,sound handle '%d' out of range.\n"
    .balign 4
    .asciz "amSfxIsPlaying: Warning,sound handle '%d' out of range.\n"
    .balign 4
    .asciz "amSfxGetDefault: Warning,sound effect value '%d' out of range.\n"
    .balign 4
    .asciz "amSndPlayEx: Warning,sound '%d' out of range.\n"
    .balign 4
    .asciz "amSndPlayEx: Warning,sound handle '%d' out of range.\n"
    .balign 4
ro_224:
    .asciz "game/amsfx.c"
    .balign 4
ro_234:
    .word 0x00000000
ro_238:
    .asciz "game/amsfx.c"
    .balign 4
ro_248:
    .word 0x00000000
ro_24C:
    .asciz "game/amsfx.c"
    .balign 4
ro_25C:
    .word 0x00000000
ro_260:
    .asciz "game/amsfx.c"
    .balign 4
ro_270:
    .word 0x00000000
    .asciz "AMSFX: Software bug in object (controlfunc %d)\n"
    .balign 4
    .asciz "       amSfxStop is required to release effect %d.\n"
    .balign 4
    .asciz "AMSFX: Software bug in object (controlfunc %d)\n"
    .balign 4
    .asciz "       amSfxStop is required to stop effect %d.\n"
    .balign 4
ro_33C:
    .asciz "game/amsfx.c"
    .balign 4
ro_34C:
    .word 0x00000000
    .asciz "amSfxSetPitch: Warning,sound handle '%d' out of range.\n"
    .balign 4
    .asciz "amSfxSetPitch: Warning,invalid handle '%d'.\n"
    .balign 4
ro_3B8:
    .asciz "game/amsfx.c"
    .balign 4
ro_3C8:
    .word 0x00000000
ro_3CC:
    .asciz "game/amsfx.c"
    .balign 4
ro_3DC:
    .word 0x00000000
    .asciz "AMSFX: Maximum sfx handles allocated,%d (from %s:%d)\n"
    .balign 4
    .asciz "AMSFX: allocSfxHandle handle out of range, %d\n"
    .balign 4
    .asciz "AMSFX: freeSfxHandle invalid handle, %d\n"
    .balign 4
    .asciz "AMSFX: freeSfxHandle not used, %d\n"
    .balign 4
    .asciz "AMSFX: Warning min/max range identical\n"
    .balign 4
ro_4C0:
    .word 0x3DCCCCCD  # 0.1f
ro_4C4:
    .word 0x3FF33333  # 1.9f
ro_4C8:
    .word 0x3C23D70A  # 0.01f
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x4
bss_4: .space 0x4
bss_8: .space 0x4
bss_C: .space 0x4
bss_10: .space 0x4
bss_14: .space 0x4
bss_18: .space 0x4
bss_1C: .space 0x1
bss_1D: .space 0x1
bss_1E: .space 0x1
bss_1F: .space 0x1
bss_20: .space 0x8
bss_28: .space 0x100
bss_128: .space 0x8
