# DLL 5 (id 0x5): amseq (music sequencer: "amSeqPlayEx")
# text 0x3470, rodata 0x5C0, data 0x10, bss 0x30
.include "dll.inc"

dll_header 36, 1, 1
dll_ctor   amseq_ctor
dll_dtor   amseq_dtor
dll_export amSeqPlay  # 0
dll_export amSeqStopObject  # 1
dll_export amSeqIsPlaying  # 2
dll_export amSeqSetListener  # 3
dll_export amSeqPlaySong  # 4
dll_export amSeqPlaySongEx  # 5
dll_export amSeqStop  # 6
dll_export amSeqGetSong  # 7
dll_export amSeqGetVolume  # 8
dll_export amSeqSetVolume  # 9
dll_export amSeqReturnZeroExport10  # 10
dll_export amSeqEmptyExport11  # 11
dll_export amSeqGetPlayerVolume  # 12
dll_export amSeqFadeTo  # 13
dll_export amSeqReturnZeroExport14  # 14
dll_export amSeqEmptyExport15  # 15
dll_export amSeqEmptyExport16  # 16
dll_export amSeqEmptyExport17  # 17
dll_export amSeqControl  # 18
dll_export amSeqEmptyExport19  # 19
dll_export amSeqEmptyExport20  # 20
dll_export amSeqEmptyExport21  # 21
dll_export amSeqEmptyExport22  # 22
dll_export amSeqEmptyExport23  # 23
dll_export amSeqEmptyExport24  # 24
dll_export amSeqEmptyExport25  # 25
dll_export amSeqReturnZeroExport26  # 26
dll_export amSeqEmptyExport27  # 27
dll_export amSeqEmptyExport28  # 28
dll_export amSeqEmptyExport29  # 29
dll_export amSeqReturnZeroExport30  # 30
dll_export amSeqReturnFullExport31  # 31
dll_export amSeqEmptyExport32  # 32
dll_export amSeqReturnZeroExport33  # 33
dll_export amSeqEmptyExport34  # 34
dll_export amSeqEmptyExport35  # 35
dll_header_end

dll_got
got_import mmAlloc, 0x10
got_import bzero, 0x14
got_import queueLoadFile, 0x18
got_import queueReadFilePart, 0x1C
got_import romFileAddress, 0x20
got_import alBnkfNew, 0x24
got_import mmFree, 0x28
got_import alSeqFileNew, 0x2C
got_import bcopy, 0x30
got_func   amSeqPlaySongEx, 0x34
got_import n_alSeqpStop, 0x38
got_import n_alSeqpSetVol, 0x3C
got_import amMusicIsOn, 0x40
got_import n_alCSPNew, 0x44
got_import n_alSeqpSetBank, 0x48
got_import n_alSeqpDelete, 0x4C
got_import n_alSeqpGetState, 0x50
got_import bitTableGet, 0x54
got_import n_alCSeqNew, 0x58
got_import n_alSeqpSetSeq, 0x5C
got_import n_alSeqpPlay, 0x60
got_import n_alSeqpSetTempo, 0x64
got_import n_alCSPSendControl6A, 0x68
got_import n_alCSPSendChlFade, 0x6C
got_import n_alCSPSendControl6C, 0x70
got_import D_8008C950, 0x74
got_func   amSeqGetSong, 0x78
got_import gDLL_gameplay, 0x7C
got_import camGetForSound, 0x80
got_import camCalcWorldPlace, 0x84
got_import sqrtf, 0x88
got_import D_800967A0, 0x8C
got_import D_8009699C, 0x90
got_import amDepthToCents, 0x94
got_import alCents2Ratio, 0x98
got_import sinCosF_A, 0x9C
dll_gp_relocs
    .word amseq_ctor
    .word amseq_dtor
    .word amSeqPlay
    .word amSeqStopObject
    .word amSeqIsPlaying
    .word amSeqPlaySong
    .word amSeqPlaySongEx
    .word amSeqStop
    .word amSeqGetSong
    .word amSeqGetVolume
    .word amSeqSetVolume
    .word amSeqGetPlayerVolume
    .word amSeqFadeTo
    .word amSeqControl
    .word amSeqSetListener
    .word amSeqNewPlayer
    .word amSeqFreePlayer
    .word amSeqStartQueued
    .word amSeqUpdatePlayer
    .word amSeqFindPlayer
    .word amSeqChoosePlayer
    .word amSeqRunAction
    .word amSeqUpdateObjects
    .word amSeqInitOscillator
    .word amSeqUpdateOscillator
    .word amSeqStopOscillator
dll_data_relocs
dll_got_end

dll_text

glabel amseq_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x50
/* 0010 */ sw     $ra, 0x24($sp)
/* 0014 */ sw     $gp, 0x20($sp)
/* 0018 */ sw     $a0, 0x50($sp)
/* 001C */ lw     $t9, GOT_mmAlloc($gp)
/* 0020 */ sw     $zero, 0x4C($sp)
/* 0024 */ addiu  $a0, $zero, 0x10
/* 0028 */ addiu  $a1, $zero, 0xC
/* 002C */ jalr   $t9
/* 0030 */ or     $a2, $zero, $zero
/* 0034 */ lw     $gp, 0x20($sp)
/* 0038 */ or     $a0, $v0, $zero
/* 003C */ addiu  $a1, $zero, 0x10
/* 0040 */ lw     $v1, GOT_bss($gp)
/* 0044 */ addiu  $v1, $v1, %lo(bss_0)
/* 0048 */ sw     $v0, 0x0($v1)
/* 004C */ lw     $t9, GOT_bzero($gp)
/* 0050 */ jalr   $t9
/* 0054 */ nop
/* 0058 */ lw     $gp, 0x20($sp)
/* 005C */ addiu  $a0, $zero, 0x8
/* 0060 */ addiu  $a1, $zero, 0xC
/* 0064 */ lw     $t9, GOT_mmAlloc($gp)
/* 0068 */ or     $a2, $zero, $zero
/* 006C */ jalr   $t9
/* 0070 */ nop
/* 0074 */ lw     $gp, 0x20($sp)
/* 0078 */ or     $a0, $v0, $zero
/* 007C */ addiu  $a1, $zero, 0x8
/* 0080 */ lw     $v1, GOT_bss($gp)
/* 0084 */ addiu  $v1, $v1, %lo(bss_4)
/* 0088 */ sw     $v0, 0x0($v1)
/* 008C */ lw     $t9, GOT_bzero($gp)
/* 0090 */ jalr   $t9
/* 0094 */ nop
/* 0098 */ lw     $gp, 0x20($sp)
/* 009C */ addiu  $a0, $sp, 0x4C
/* 00A0 */ addiu  $a1, $zero, 0x4
/* 00A4 */ lw     $t9, GOT_queueLoadFile($gp)
/* 00A8 */ jalr   $t9
/* 00AC */ nop
/* 00B0 */ lw     $t6, 0x4C($sp)
/* 00B4 */ lw     $gp, 0x20($sp)
/* 00B8 */ lw     $v0, 0x0($t6)
/* 00BC */ lw     $t7, 0x4($t6)
/* 00C0 */ subu   $a3, $t7, $v0
/* 00C4 */ beqz   $a3, .L158
/* 00C8 */ nop
/* 00CC */ lw     $t9, GOT_mmAlloc($gp)
/* 00D0 */ or     $a0, $a3, $zero
/* 00D4 */ addiu  $a1, $zero, 0xC
/* 00D8 */ or     $a2, $zero, $zero
/* 00DC */ sw     $v0, 0x44($sp)
/* 00E0 */ jalr   $t9
/* 00E4 */ sw     $a3, 0x48($sp)
/* 00E8 */ lw     $gp, 0x20($sp)
/* 00EC */ lw     $a3, 0x48($sp)
/* 00F0 */ addiu  $a1, $zero, 0x5
/* 00F4 */ lw     $v1, GOT_bss($gp)
/* 00F8 */ addiu  $v1, $v1, %lo(bss_4)
/* 00FC */ lw     $t8, 0x0($v1)
/* 0100 */ sw     $v0, 0x0($t8)
/* 0104 */ lw     $t9, 0x0($v1)
/* 0108 */ lw     $a2, 0x44($sp)
/* 010C */ lw     $a0, 0x0($t9)
/* 0110 */ lw     $t9, GOT_queueReadFilePart($gp)
/* 0114 */ jalr   $t9
/* 0118 */ nop
/* 011C */ lw     $gp, 0x20($sp)
/* 0120 */ lw     $t2, 0x4C($sp)
/* 0124 */ addiu  $a0, $zero, 0x5
/* 0128 */ lw     $t9, GOT_romFileAddress($gp)
/* 012C */ lw     $a1, 0x4($t2)
/* 0130 */ jalr   $t9
/* 0134 */ nop
/* 0138 */ lw     $gp, 0x20($sp)
/* 013C */ or     $a1, $v0, $zero
/* 0140 */ lw     $t3, GOT_bss($gp)
/* 0144 */ lw     $t9, GOT_alBnkfNew($gp)
/* 0148 */ lw     $t3, %lo(bss_4)($t3)
/* 014C */ jalr   $t9
/* 0150 */ lw     $a0, 0x0($t3)
/* 0154 */ lw     $gp, 0x20($sp)
.L158:
/* 0158 */ lw     $t9, GOT_mmFree($gp)
/* 015C */ lw     $a0, 0x4C($sp)
/* 0160 */ jalr   $t9
/* 0164 */ nop
/* 0168 */ lw     $gp, 0x20($sp)
/* 016C */ addiu  $a0, $sp, 0x4C
/* 0170 */ addiu  $a1, $zero, 0x6
/* 0174 */ lw     $t9, GOT_queueLoadFile($gp)
/* 0178 */ jalr   $t9
/* 017C */ nop
/* 0180 */ lw     $t4, 0x4C($sp)
/* 0184 */ lw     $gp, 0x20($sp)
/* 0188 */ lw     $v0, 0x0($t4)
/* 018C */ lw     $t5, 0x4($t4)
/* 0190 */ subu   $a3, $t5, $v0
/* 0194 */ beqz   $a3, .L228
/* 0198 */ nop
/* 019C */ lw     $t9, GOT_mmAlloc($gp)
/* 01A0 */ or     $a0, $a3, $zero
/* 01A4 */ addiu  $a1, $zero, 0xC
/* 01A8 */ or     $a2, $zero, $zero
/* 01AC */ sw     $v0, 0x44($sp)
/* 01B0 */ jalr   $t9
/* 01B4 */ sw     $a3, 0x48($sp)
/* 01B8 */ lw     $gp, 0x20($sp)
/* 01BC */ lw     $a3, 0x48($sp)
/* 01C0 */ addiu  $a1, $zero, 0x7
/* 01C4 */ lw     $t6, GOT_bss($gp)
/* 01C8 */ lw     $t7, GOT_bss($gp)
/* 01CC */ lw     $t6, %lo(bss_4)($t6)
/* 01D0 */ sw     $v0, 0x4($t6)
/* 01D4 */ lw     $t9, GOT_queueReadFilePart($gp)
/* 01D8 */ lw     $t7, %lo(bss_4)($t7)
/* 01DC */ lw     $a2, 0x44($sp)
/* 01E0 */ jalr   $t9
/* 01E4 */ lw     $a0, 0x4($t7)
/* 01E8 */ lw     $gp, 0x20($sp)
/* 01EC */ lw     $t8, 0x4C($sp)
/* 01F0 */ addiu  $a0, $zero, 0x7
/* 01F4 */ lw     $t9, GOT_romFileAddress($gp)
/* 01F8 */ lw     $a1, 0x4($t8)
/* 01FC */ jalr   $t9
/* 0200 */ nop
/* 0204 */ lw     $gp, 0x20($sp)
/* 0208 */ or     $a1, $v0, $zero
/* 020C */ lw     $t9, GOT_bss($gp)
/* 0210 */ lw     $t9, %lo(bss_4)($t9)
/* 0214 */ lw     $a0, 0x4($t9)
/* 0218 */ lw     $t9, GOT_alBnkfNew($gp)
/* 021C */ jalr   $t9
/* 0220 */ nop
/* 0224 */ lw     $gp, 0x20($sp)
.L228:
/* 0228 */ lw     $t9, GOT_mmFree($gp)
/* 022C */ lw     $a0, 0x4C($sp)
/* 0230 */ jalr   $t9
/* 0234 */ nop
/* 0238 */ lw     $gp, 0x20($sp)
/* 023C */ addiu  $a0, $sp, 0x4C
/* 0240 */ or     $a1, $zero, $zero
/* 0244 */ lw     $t9, GOT_queueLoadFile($gp)
/* 0248 */ jalr   $t9
/* 024C */ nop
/* 0250 */ lw     $t2, 0x4C($sp)
/* 0254 */ lw     $gp, 0x20($sp)
/* 0258 */ lw     $v0, 0x8($t2)
/* 025C */ lw     $t3, 0xC($t2)
/* 0260 */ beql   $t3, $v0, .L3A0
/* 0264 */ lw     $t7, 0x4C($sp)
/* 0268 */ lw     $t9, GOT_mmAlloc($gp)
/* 026C */ addiu  $a0, $zero, 0x4
/* 0270 */ addiu  $a1, $zero, 0xC
/* 0274 */ or     $a2, $zero, $zero
/* 0278 */ jalr   $t9
/* 027C */ sw     $v0, 0x44($sp)
/* 0280 */ lw     $gp, 0x20($sp)
/* 0284 */ or     $a0, $v0, $zero
/* 0288 */ addiu  $a1, $zero, 0x1
/* 028C */ lw     $v1, GOT_bss($gp)
/* 0290 */ lw     $a2, 0x44($sp)
/* 0294 */ addiu  $a3, $zero, 0x4
/* 0298 */ addiu  $v1, $v1, %lo(bss_8)
/* 029C */ sw     $v0, 0x0($v1)
/* 02A0 */ lw     $t9, GOT_queueReadFilePart($gp)
/* 02A4 */ jalr   $t9
/* 02A8 */ nop
/* 02AC */ lw     $gp, 0x20($sp)
/* 02B0 */ lw     $a1, GOT_bss($gp)
/* 02B4 */ lw     $t9, GOT_mmFree($gp)
/* 02B8 */ lw     $a0, %lo(bss_8)($a1)
/* 02BC */ lh     $a3, 0x2($a0)
/* 02C0 */ sll    $t4, $a3, 3
/* 02C4 */ addiu  $a3, $t4, 0x4
/* 02C8 */ jalr   $t9
/* 02CC */ sw     $a3, 0x48($sp)
/* 02D0 */ lw     $gp, 0x20($sp)
/* 02D4 */ lw     $a0, 0x48($sp)
/* 02D8 */ addiu  $a1, $zero, 0xC
/* 02DC */ lw     $t9, GOT_mmAlloc($gp)
/* 02E0 */ or     $a2, $zero, $zero
/* 02E4 */ jalr   $t9
/* 02E8 */ nop
/* 02EC */ lw     $gp, 0x20($sp)
/* 02F0 */ lw     $a3, 0x48($sp)
/* 02F4 */ or     $a0, $v0, $zero
/* 02F8 */ lw     $v1, GOT_bss($gp)
/* 02FC */ addiu  $a1, $zero, 0x1
/* 0300 */ lw     $a2, 0x44($sp)
/* 0304 */ addiu  $v1, $v1, %lo(bss_8)
/* 0308 */ sw     $v0, 0x0($v1)
/* 030C */ lw     $t9, GOT_queueReadFilePart($gp)
/* 0310 */ jalr   $t9
/* 0314 */ nop
/* 0318 */ lw     $gp, 0x20($sp)
/* 031C */ addiu  $a0, $zero, 0x1
/* 0320 */ lw     $a1, 0x44($sp)
/* 0324 */ lw     $t9, GOT_romFileAddress($gp)
/* 0328 */ jalr   $t9
/* 032C */ nop
/* 0330 */ lw     $gp, 0x20($sp)
/* 0334 */ or     $a1, $v0, $zero
/* 0338 */ lw     $t9, GOT_alSeqFileNew($gp)
/* 033C */ lw     $a0, GOT_bss($gp)
/* 0340 */ jalr   $t9
/* 0344 */ lw     $a0, %lo(bss_8)($a0)
/* 0348 */ lw     $gp, 0x20($sp)
/* 034C */ or     $t1, $zero, $zero
/* 0350 */ or     $v0, $zero, $zero
/* 0354 */ lw     $a1, GOT_bss($gp)
/* 0358 */ lw     $a1, %lo(bss_8)($a1)
/* 035C */ lh     $a2, 0x2($a1)
/* 0360 */ beqz   $a2, .L39C
.L364:
/* 0364 */ addu   $v1, $a1, $v0
/* 0368 */ lw     $a0, 0x8($v1)
/* 036C */ addiu  $t1, $t1, 0x1
/* 0370 */ andi   $t5, $a0, 0x1
/* 0374 */ beql   $t5, $zero, .L394
/* 0378 */ sltu   $at, $t1, $a2
/* 037C */ lw     $a1, GOT_bss($gp)
/* 0380 */ addiu  $t6, $a0, 0x1
/* 0384 */ sw     $t6, 0x8($v1)
/* 0388 */ lw     $a1, %lo(bss_8)($a1)
/* 038C */ lh     $a2, 0x2($a1)
/* 0390 */ sltu   $at, $t1, $a2
.L394:
/* 0394 */ bnez   $at, .L364
/* 0398 */ addiu  $v0, $v0, 0x8
.L39C:
/* 039C */ lw     $t7, 0x4C($sp)
.L3A0:
/* 03A0 */ lw     $v0, 0x4($t7)
/* 03A4 */ lw     $t8, 0x8($t7)
/* 03A8 */ beq    $t8, $v0, .L4F0
/* 03AC */ nop
/* 03B0 */ lw     $t9, GOT_mmAlloc($gp)
/* 03B4 */ addiu  $a0, $zero, 0x4
/* 03B8 */ addiu  $a1, $zero, 0xC
/* 03BC */ or     $a2, $zero, $zero
/* 03C0 */ or     $t1, $zero, $zero
/* 03C4 */ sw     $v0, 0x44($sp)
/* 03C8 */ jalr   $t9
/* 03CC */ sw     $zero, 0x40($sp)
/* 03D0 */ lw     $gp, 0x20($sp)
/* 03D4 */ or     $a0, $v0, $zero
/* 03D8 */ addiu  $a1, $zero, 0x1
/* 03DC */ lw     $v1, GOT_bss($gp)
/* 03E0 */ lw     $a2, 0x44($sp)
/* 03E4 */ addiu  $a3, $zero, 0x4
/* 03E8 */ addiu  $v1, $v1, %lo(bss_8)
/* 03EC */ sw     $v0, 0x4($v1)
/* 03F0 */ lw     $t9, GOT_queueReadFilePart($gp)
/* 03F4 */ jalr   $t9
/* 03F8 */ nop
/* 03FC */ lw     $gp, 0x20($sp)
/* 0400 */ lw     $a1, GOT_bss($gp)
/* 0404 */ lw     $a0, %lo(bss_C)($a1)
/* 0408 */ lh     $a3, 0x2($a0)
/* 040C */ sll    $t9, $a3, 3
/* 0410 */ addiu  $a3, $t9, 0x4
/* 0414 */ lw     $t9, GOT_mmFree($gp)
/* 0418 */ sw     $a3, 0x48($sp)
/* 041C */ jalr   $t9
/* 0420 */ nop
/* 0424 */ lw     $gp, 0x20($sp)
/* 0428 */ lw     $a0, 0x48($sp)
/* 042C */ addiu  $a1, $zero, 0xC
/* 0430 */ lw     $t9, GOT_mmAlloc($gp)
/* 0434 */ or     $a2, $zero, $zero
/* 0438 */ jalr   $t9
/* 043C */ nop
/* 0440 */ lw     $gp, 0x20($sp)
/* 0444 */ lw     $a3, 0x48($sp)
/* 0448 */ or     $a0, $v0, $zero
/* 044C */ lw     $v1, GOT_bss($gp)
/* 0450 */ addiu  $a1, $zero, 0x1
/* 0454 */ lw     $a2, 0x44($sp)
/* 0458 */ addiu  $v1, $v1, %lo(bss_8)
/* 045C */ sw     $v0, 0x4($v1)
/* 0460 */ lw     $t9, GOT_queueReadFilePart($gp)
/* 0464 */ jalr   $t9
/* 0468 */ nop
/* 046C */ lw     $gp, 0x20($sp)
/* 0470 */ addiu  $a0, $zero, 0x1
/* 0474 */ lw     $a1, 0x44($sp)
/* 0478 */ lw     $t9, GOT_romFileAddress($gp)
/* 047C */ jalr   $t9
/* 0480 */ nop
/* 0484 */ lw     $gp, 0x20($sp)
/* 0488 */ or     $a1, $v0, $zero
/* 048C */ lw     $t9, GOT_alSeqFileNew($gp)
/* 0490 */ lw     $a0, GOT_bss($gp)
/* 0494 */ jalr   $t9
/* 0498 */ lw     $a0, %lo(bss_C)($a0)
/* 049C */ lw     $gp, 0x20($sp)
/* 04A0 */ lw     $t1, 0x40($sp)
/* 04A4 */ or     $v0, $zero, $zero
/* 04A8 */ lw     $a1, GOT_bss($gp)
/* 04AC */ lw     $a1, %lo(bss_C)($a1)
/* 04B0 */ lh     $a2, 0x2($a1)
/* 04B4 */ beqz   $a2, .L4F0
.L4B8:
/* 04B8 */ addu   $v1, $a1, $v0
/* 04BC */ lw     $a0, 0x8($v1)
/* 04C0 */ addiu  $t1, $t1, 0x1
/* 04C4 */ andi   $t2, $a0, 0x1
/* 04C8 */ beql   $t2, $zero, .L4E8
/* 04CC */ sltu   $at, $t1, $a2
/* 04D0 */ lw     $a1, GOT_bss($gp)
/* 04D4 */ addiu  $t3, $a0, 0x1
/* 04D8 */ sw     $t3, 0x8($v1)
/* 04DC */ lw     $a1, %lo(bss_C)($a1)
/* 04E0 */ lh     $a2, 0x2($a1)
/* 04E4 */ sltu   $at, $t1, $a2
.L4E8:
/* 04E8 */ bnez   $at, .L4B8
/* 04EC */ addiu  $v0, $v0, 0x8
.L4F0:
/* 04F0 */ lw     $t9, GOT_mmFree($gp)
/* 04F4 */ lw     $a0, 0x4C($sp)
/* 04F8 */ jalr   $t9
/* 04FC */ nop
/* 0500 */ lw     $gp, 0x20($sp)
/* 0504 */ addiu  $a0, $zero, 0x580
/* 0508 */ addiu  $a1, $zero, 0xC
/* 050C */ lw     $t9, GOT_mmAlloc($gp)
/* 0510 */ or     $a2, $zero, $zero
/* 0514 */ jalr   $t9
/* 0518 */ nop
/* 051C */ lw     $gp, 0x20($sp)
/* 0520 */ addiu  $t5, $v0, 0x2C
/* 0524 */ addiu  $a0, $zero, 0x554
/* 0528 */ lw     $v1, GOT_bss($gp)
/* 052C */ lw     $t0, GOT_bss($gp)
/* 0530 */ addiu  $a1, $zero, 0x8
/* 0534 */ addiu  $v1, $v1, %lo(bss_14)
/* 0538 */ addiu  $t0, $t0, %lo(bss_10)
/* 053C */ sw     $v0, 0x0($t0)
/* 0540 */ sw     $v0, 0x0($v1)
/* 0544 */ sw     $t5, 0x0($v0)
/* 0548 */ lw     $v0, 0x0($t0)
/* 054C */ addiu  $v1, $zero, 0x84
/* 0550 */ addiu  $a2, $zero, 0x8
/* 0554 */ addiu  $t6, $v0, 0x58
/* 0558 */ sw     $t6, 0x2C($v0)
/* 055C */ lw     $v0, 0x0($t0)
/* 0560 */ addiu  $a3, $zero, 0x8
/* 0564 */ addiu  $t7, $v0, 0x84
/* 0568 */ sw     $t7, 0x58($v0)
.L56C:
/* 056C */ lw     $v0, 0x0($t0)
/* 0570 */ addu   $t8, $v1, $v0
/* 0574 */ addiu  $t9, $t8, 0x2C
/* 0578 */ addu   $t2, $v0, $v1
/* 057C */ sw     $t9, 0x0($t2)
/* 0580 */ lw     $v0, 0x0($t0)
/* 0584 */ addu   $t3, $v1, $v0
/* 0588 */ addiu  $t4, $t3, 0x58
/* 058C */ addu   $t5, $v0, $v1
/* 0590 */ sw     $t4, 0x2C($t5)
/* 0594 */ lw     $v0, 0x0($t0)
/* 0598 */ addu   $t6, $v1, $v0
/* 059C */ addiu  $t7, $t6, 0x84
/* 05A0 */ addu   $t8, $v0, $v1
/* 05A4 */ sw     $t7, 0x58($t8)
/* 05A8 */ lw     $v0, 0x0($t0)
/* 05AC */ addu   $t9, $v1, $v0
/* 05B0 */ addu   $t3, $v0, $v1
/* 05B4 */ addiu  $v1, $v1, 0xB0
/* 05B8 */ addiu  $t2, $t9, 0xB0
/* 05BC */ bne    $v1, $a0, .L56C
/* 05C0 */ sw     $t2, 0x84($t3)
/* 05C4 */ lw     $t4, 0x0($t0)
/* 05C8 */ lw     $t9, GOT_text($gp)
/* 05CC */ addiu  $t5, $zero, 0x64
/* 05D0 */ sw     $zero, 0x554($t4)
/* 05D4 */ addiu  $t9, $t9, %lo(amSeqNewPlayer)
/* 05D8 */ sw     $t5, 0x10($sp)
/* 05DC */ jalr   $t9
/* 05E0 */ or     $a0, $zero, $zero
/* 05E4 */ lw     $gp, 0x20($sp)
/* 05E8 */ addiu  $t7, $zero, 0x64
/* 05EC */ or     $a0, $zero, $zero
/* 05F0 */ lw     $t6, GOT_bss($gp)
/* 05F4 */ lw     $t9, GOT_text($gp)
/* 05F8 */ addiu  $a1, $zero, 0x8
/* 05FC */ lw     $t6, %lo(bss_0)($t6)
/* 0600 */ addiu  $t9, $t9, %lo(amSeqNewPlayer)
/* 0604 */ addiu  $a2, $zero, 0x8
/* 0608 */ sw     $v0, 0x0($t6)
/* 060C */ sw     $t7, 0x10($sp)
/* 0610 */ jalr   $t9
/* 0614 */ addiu  $a3, $zero, 0x8
/* 0618 */ lw     $gp, 0x20($sp)
/* 061C */ addiu  $t9, $zero, 0x78
/* 0620 */ addiu  $a0, $zero, 0x1
/* 0624 */ lw     $t8, GOT_bss($gp)
/* 0628 */ addiu  $a1, $zero, 0x10
/* 062C */ addiu  $a2, $zero, 0x20
/* 0630 */ lw     $t8, %lo(bss_0)($t8)
/* 0634 */ addiu  $a3, $zero, 0x20
/* 0638 */ sw     $v0, 0x4($t8)
/* 063C */ sw     $t9, 0x10($sp)
/* 0640 */ lw     $t9, GOT_text($gp)
/* 0644 */ addiu  $t9, $t9, %lo(amSeqNewPlayer)
/* 0648 */ jalr   $t9
/* 064C */ nop
/* 0650 */ lw     $gp, 0x20($sp)
/* 0654 */ addiu  $t3, $zero, 0x78
/* 0658 */ addiu  $a0, $zero, 0x1
/* 065C */ lw     $t2, GOT_bss($gp)
/* 0660 */ lw     $t9, GOT_text($gp)
/* 0664 */ addiu  $a1, $zero, 0x10
/* 0668 */ lw     $t2, %lo(bss_0)($t2)
/* 066C */ addiu  $t9, $t9, %lo(amSeqNewPlayer)
/* 0670 */ addiu  $a2, $zero, 0x20
/* 0674 */ sw     $v0, 0x8($t2)
/* 0678 */ sw     $t3, 0x10($sp)
/* 067C */ jalr   $t9
/* 0680 */ addiu  $a3, $zero, 0x20
/* 0684 */ lw     $gp, 0x20($sp)
/* 0688 */ addiu  $a0, $zero, 0x20
/* 068C */ addiu  $a1, $zero, 0xC
/* 0690 */ lw     $t4, GOT_bss($gp)
/* 0694 */ or     $a2, $zero, $zero
/* 0698 */ lw     $t4, %lo(bss_0)($t4)
/* 069C */ sw     $v0, 0xC($t4)
/* 06A0 */ lw     $t9, GOT_mmAlloc($gp)
/* 06A4 */ jalr   $t9
/* 06A8 */ nop
/* 06AC */ lw     $gp, 0x20($sp)
/* 06B0 */ addiu  $t5, $zero, 0x10
/* 06B4 */ sll    $a0, $t5, 3
/* 06B8 */ lw     $a3, GOT_bss($gp)
/* 06BC */ lw     $at, GOT_data($gp)
/* 06C0 */ addiu  $a1, $zero, 0xC
/* 06C4 */ addiu  $a3, $a3, %lo(bss_1C)
/* 06C8 */ sw     $v0, %lo(data_C)($at)
/* 06CC */ sw     $t5, 0x0($a3)
/* 06D0 */ lw     $t9, GOT_mmAlloc($gp)
/* 06D4 */ or     $a2, $zero, $zero
/* 06D8 */ jalr   $t9
/* 06DC */ nop
/* 06E0 */ lw     $gp, 0x20($sp)
/* 06E4 */ addiu  $t6, $zero, 0x10
/* 06E8 */ sll    $t8, $t6, 2
/* 06EC */ lw     $a3, GOT_bss($gp)
/* 06F0 */ lw     $a0, GOT_bss($gp)
/* 06F4 */ subu   $t8, $t8, $t6
/* 06F8 */ addiu  $a3, $a3, %lo(bss_1C)
/* 06FC */ lw     $v1, 0x0($a3)
/* 0700 */ addiu  $a0, $a0, %lo(bss_18)
/* 0704 */ sw     $v0, 0x0($a0)
/* 0708 */ beqz   $v1, .L734
/* 070C */ addiu  $v0, $zero, -0x1
.L710:
/* 0710 */ lw     $t7, 0x0($a0)
/* 0714 */ addiu  $t9, $v1, -0x1
/* 0718 */ sll    $t2, $t9, 3
/* 071C */ addu   $t3, $t7, $t2
/* 0720 */ sw     $v0, 0x0($t3)
/* 0724 */ lw     $t4, 0x0($a3)
/* 0728 */ addiu  $v1, $t4, -0x1
/* 072C */ bnez   $v1, .L710
/* 0730 */ sw     $v1, 0x0($a3)
.L734:
/* 0734 */ lw     $a3, GOT_bss($gp)
/* 0738 */ sll    $t8, $t8, 2
/* 073C */ subu   $t8, $t8, $t6
/* 0740 */ addiu  $a3, $a3, %lo(bss_24)
/* 0744 */ sw     $t6, 0x0($a3)
/* 0748 */ lw     $t9, GOT_mmAlloc($gp)
/* 074C */ sll    $a0, $t8, 2
/* 0750 */ addiu  $a1, $zero, 0xC
/* 0754 */ jalr   $t9
/* 0758 */ or     $a2, $zero, $zero
/* 075C */ lw     $gp, 0x20($sp)
/* 0760 */ addiu  $t5, $zero, 0x100
/* 0764 */ lw     $a3, GOT_bss($gp)
/* 0768 */ lw     $a0, GOT_bss($gp)
/* 076C */ addiu  $a3, $a3, %lo(bss_24)
/* 0770 */ lw     $v1, 0x0($a3)
/* 0774 */ addiu  $a0, $a0, %lo(bss_20)
/* 0778 */ sw     $v0, 0x0($a0)
/* 077C */ blez   $v1, .L7A8
/* 0780 */ addiu  $v0, $zero, 0x2C
.L784:
/* 0784 */ multu  $v1, $v0
/* 0788 */ lw     $t9, 0x0($a0)
/* 078C */ mflo   $t7
/* 0790 */ addu   $t2, $t9, $t7
/* 0794 */ sw     $zero, -0x2C($t2)
/* 0798 */ lw     $t3, 0x0($a3)
/* 079C */ addiu  $v1, $t3, -0x1
/* 07A0 */ bgtz   $v1, .L784
/* 07A4 */ sw     $v1, 0x0($a3)
.L7A8:
/* 07A8 */ andi   $v0, $t5, 0xFFFF
/* 07AC */ andi   $t6, $v0, 0xFFFF
/* 07B0 */ multu  $t6, $v0
/* 07B4 */ lw     $v1, GOT_bss($gp)
/* 07B8 */ lw     $a0, GOT_bss($gp)
/* 07BC */ lw     $at, GOT_bss($gp)
/* 07C0 */ addiu  $v1, $v1, %lo(bss_2A)
/* 07C4 */ addiu  $a0, $a0, %lo(bss_28)
/* 07C8 */ sh     $v0, 0x0($a0)
/* 07CC */ sh     $t5, 0x0($v1)
/* 07D0 */ lw     $ra, 0x24($sp)
/* 07D4 */ mflo   $t8
/* 07D8 */ sra    $t9, $t8, 8
/* 07DC */ sh     $t9, %lo(bss_2C)($at)
/* 07E0 */ jr     $ra
/* 07E4 */ addiu  $sp, $sp, 0x50

glabel amseq_dtor
/* 07E8 */ lui    $gp, 0x0
/* 07EC */ ori    $gp, $gp, 0x0
/* 07F0 */ nop
/* 07F4 */ addiu  $sp, $sp, -0x28
/* 07F8 */ sw     $ra, 0x24($sp)
/* 07FC */ sw     $gp, 0x20($sp)
/* 0800 */ sw     $s2, 0x1C($sp)
/* 0804 */ sw     $s1, 0x18($sp)
/* 0808 */ sw     $s0, 0x14($sp)
/* 080C */ sw     $a0, 0x28($sp)
/* 0810 */ lw     $a1, GOT_bss($gp)
/* 0814 */ or     $s0, $zero, $zero
/* 0818 */ lw     $a1, %lo(bss_4)($a1)
/* 081C */ addu   $t6, $a1, $s0
.L820:
/* 0820 */ lw     $a0, 0x0($t6)
/* 0824 */ beql   $a0, $zero, .L848
/* 0828 */ addiu  $s0, $s0, 0x4
/* 082C */ lw     $t9, GOT_mmFree($gp)
/* 0830 */ jalr   $t9
/* 0834 */ nop
/* 0838 */ lw     $gp, 0x20($sp)
/* 083C */ lw     $a1, GOT_bss($gp)
/* 0840 */ lw     $a1, %lo(bss_4)($a1)
/* 0844 */ addiu  $s0, $s0, 0x4
.L848:
/* 0848 */ slti   $at, $s0, 0x8
/* 084C */ bnel   $at, $zero, .L820
/* 0850 */ addu   $t6, $a1, $s0
/* 0854 */ lw     $t9, GOT_mmFree($gp)
/* 0858 */ or     $a0, $a1, $zero
/* 085C */ jalr   $t9
/* 0860 */ nop
/* 0864 */ lw     $gp, 0x20($sp)
/* 0868 */ lw     $s0, GOT_bss($gp)
/* 086C */ lw     $t9, GOT_mmFree($gp)
/* 0870 */ addiu  $s0, $s0, %lo(bss_8)
/* 0874 */ jalr   $t9
/* 0878 */ lw     $a0, 0x0($s0)
/* 087C */ lw     $gp, 0x20($sp)
/* 0880 */ lw     $a0, 0x4($s0)
/* 0884 */ lw     $t9, GOT_mmFree($gp)
/* 0888 */ jalr   $t9
/* 088C */ nop
/* 0890 */ lw     $gp, 0x20($sp)
/* 0894 */ lw     $t9, GOT_mmFree($gp)
/* 0898 */ lw     $a0, GOT_bss($gp)
/* 089C */ jalr   $t9
/* 08A0 */ lw     $a0, %lo(bss_10)($a0)
/* 08A4 */ lw     $gp, 0x20($sp)
/* 08A8 */ or     $s0, $zero, $zero
/* 08AC */ addiu  $s2, $zero, 0x10
/* 08B0 */ lw     $s1, GOT_bss($gp)
/* 08B4 */ addiu  $s1, $s1, %lo(bss_0)
.L8B8:
/* 08B8 */ lw     $t7, 0x0($s1)
/* 08BC */ lw     $t9, GOT_text($gp)
/* 08C0 */ addu   $t8, $t7, $s0
/* 08C4 */ addiu  $t9, $t9, %lo(amSeqFreePlayer)
/* 08C8 */ jalr   $t9
/* 08CC */ lw     $a0, 0x0($t8)
/* 08D0 */ addiu  $s0, $s0, 0x4
/* 08D4 */ bne    $s0, $s2, .L8B8
/* 08D8 */ lw     $gp, 0x20($sp)
/* 08DC */ lw     $t9, GOT_mmFree($gp)
/* 08E0 */ lw     $a0, 0x0($s1)
/* 08E4 */ jalr   $t9
/* 08E8 */ nop
/* 08EC */ lw     $gp, 0x20($sp)
/* 08F0 */ lw     $t9, GOT_mmFree($gp)
/* 08F4 */ lw     $a0, GOT_bss($gp)
/* 08F8 */ jalr   $t9
/* 08FC */ lw     $a0, %lo(bss_18)($a0)
/* 0900 */ lw     $gp, 0x20($sp)
/* 0904 */ lw     $t9, GOT_mmFree($gp)
/* 0908 */ lw     $a0, GOT_bss($gp)
/* 090C */ jalr   $t9
/* 0910 */ lw     $a0, %lo(bss_20)($a0)
/* 0914 */ lw     $gp, 0x20($sp)
/* 0918 */ lw     $ra, 0x24($sp)
/* 091C */ lw     $s0, 0x14($sp)
/* 0920 */ lw     $s1, 0x18($sp)
/* 0924 */ lw     $s2, 0x1C($sp)
/* 0928 */ jr     $ra
/* 092C */ addiu  $sp, $sp, 0x28

# Starts a music action of file 0xA for an object.
# export 0
glabel amSeqPlay
/* 0930 */ lui    $gp, 0x0
/* 0934 */ ori    $gp, $gp, 0x0
/* 0938 */ nop
/* 093C */ addiu  $sp, $sp, -0x30
/* 0940 */ sw     $s0, 0x14($sp)
/* 0944 */ or     $s0, $a0, $zero
/* 0948 */ sw     $ra, 0x1C($sp)
/* 094C */ sw     $gp, 0x18($sp)
/* 0950 */ sw     $a1, 0x34($sp)
/* 0954 */ sw     $a2, 0x38($sp)
/* 0958 */ sw     $a3, 0x3C($sp)
/* 095C */ lhu    $t6, 0x36($sp)
/* 0960 */ lhu    $t0, 0x36($sp)
/* 0964 */ addiu  $a1, $zero, 0xA
/* 0968 */ bnez   $t6, .L978
/* 096C */ sll    $a2, $t0, 5
/* 0970 */ b      .LAF8
/* 0974 */ addiu  $v0, $zero, -0x1
.L978:
/* 0978 */ lw     $t9, GOT_queueReadFilePart($gp)
/* 097C */ lw     $a0, GOT_data($gp)
/* 0980 */ addiu  $a2, $a2, -0x20
/* 0984 */ addiu  $a3, $zero, 0x20
/* 0988 */ sw     $t0, 0x24($sp)
/* 098C */ jalr   $t9
/* 0990 */ lw     $a0, %lo(data_C)($a0)
/* 0994 */ lw     $gp, 0x18($sp)
/* 0998 */ lw     $t0, 0x24($sp)
/* 099C */ or     $a1, $zero, $zero
/* 09A0 */ lw     $t2, GOT_data($gp)
/* 09A4 */ sll    $a2, $t0, 16
/* 09A8 */ beqz   $s0, .LAD4
/* 09AC */ addiu  $t2, $t2, %lo(data_C)
/* 09B0 */ lw     $v0, 0x0($t2)
/* 09B4 */ lhu    $t7, 0x18($v0)
/* 09B8 */ lhu    $t8, 0x1A($v0)
/* 09BC */ and    $v1, $t7, $t8
/* 09C0 */ beqz   $v1, .LAD4
/* 09C4 */ nop
/* 09C8 */ beqz   $v1, .LAF4
/* 09CC */ or     $t1, $v1, $zero
/* 09D0 */ lw     $a1, GOT_bss($gp)
/* 09D4 */ or     $v1, $zero, $zero
/* 09D8 */ addiu  $a1, $a1, %lo(bss_24)
/* 09DC */ lw     $a0, 0x0($a1)
/* 09E0 */ blez   $a0, .LA0C
/* 09E4 */ addiu  $t3, $a0, 0x1
/* 09E8 */ lw     $v0, GOT_bss($gp)
/* 09EC */ lw     $v0, %lo(bss_20)($v0)
.L9F0:
/* 09F0 */ lw     $t9, 0x0($v0)
/* 09F4 */ beq    $s0, $t9, .LA0C
/* 09F8 */ nop
/* 09FC */ addiu  $v1, $v1, 0x1
/* 0A00 */ slt    $at, $v1, $a0
/* 0A04 */ bnez   $at, .L9F0
/* 0A08 */ addiu  $v0, $v0, 0x2C
.LA0C:
/* 0A0C */ bne    $v1, $a0, .LAA4
/* 0A10 */ sll    $a3, $v1, 2
/* 0A14 */ lw     $t4, GOT_bss($gp)
/* 0A18 */ subu   $a3, $a3, $v1
/* 0A1C */ sw     $t3, 0x0($a1)
/* 0A20 */ sll    $a3, $a3, 2
/* 0A24 */ lw     $t4, %lo(bss_20)($t4)
/* 0A28 */ subu   $a3, $a3, $v1
/* 0A2C */ lw     $v1, GOT_bss($gp)
/* 0A30 */ sll    $a3, $a3, 2
/* 0A34 */ addu   $v0, $t4, $a3
/* 0A38 */ sh     $t0, 0x24($v0)
/* 0A3C */ addiu  $v1, $v1, %lo(bss_20)
/* 0A40 */ lw     $t5, 0x0($v1)
/* 0A44 */ addiu  $t7, $zero, -0x1
/* 0A48 */ addiu  $a2, $zero, 0x20
/* 0A4C */ addu   $t6, $t5, $a3
/* 0A50 */ sw     $s0, 0x0($t6)
/* 0A54 */ lw     $t8, 0x0($v1)
/* 0A58 */ addu   $t9, $t8, $a3
/* 0A5C */ sh     $t7, 0x28($t9)
/* 0A60 */ lw     $t3, 0x0($v1)
/* 0A64 */ addu   $v0, $t3, $a3
/* 0A68 */ lh     $t4, 0x28($v0)
/* 0A6C */ sh     $t4, 0x26($v0)
/* 0A70 */ lw     $t5, 0x0($v1)
/* 0A74 */ lw     $t9, GOT_bcopy($gp)
/* 0A78 */ sw     $t1, 0x28($sp)
/* 0A7C */ addu   $a1, $a3, $t5
/* 0A80 */ addiu  $a1, $a1, 0x4
/* 0A84 */ sw     $t0, 0x24($sp)
/* 0A88 */ jalr   $t9
/* 0A8C */ lw     $a0, 0x0($t2)
/* 0A90 */ lw     $gp, 0x18($sp)
/* 0A94 */ lw     $t0, 0x24($sp)
/* 0A98 */ lw     $t1, 0x28($sp)
/* 0A9C */ lw     $t2, GOT_data($gp)
/* 0AA0 */ addiu  $t2, $t2, %lo(data_C)
.LAA4:
/* 0AA4 */ ori    $at, $zero, 0xFFFF
/* 0AA8 */ beq    $t1, $at, .LAF4
/* 0AAC */ or     $a1, $zero, $zero
/* 0AB0 */ lw     $t9, GOT_text($gp)
/* 0AB4 */ sll    $a2, $t0, 16
/* 0AB8 */ sra    $t6, $a2, 16
/* 0ABC */ addiu  $t9, $t9, %lo(amSeqRunAction)
/* 0AC0 */ or     $a2, $t6, $zero
/* 0AC4 */ jalr   $t9
/* 0AC8 */ lw     $a0, 0x0($t2)
/* 0ACC */ b      .LAF8
/* 0AD0 */ lw     $gp, 0x18($sp)
.LAD4:
/* 0AD4 */ lw     $t9, GOT_text($gp)
/* 0AD8 */ sra    $t8, $a2, 16
/* 0ADC */ or     $a2, $t8, $zero
/* 0AE0 */ addiu  $t9, $t9, %lo(amSeqRunAction)
/* 0AE4 */ jalr   $t9
/* 0AE8 */ lw     $a0, 0x0($t2)
/* 0AEC */ b      .LAF8
/* 0AF0 */ lw     $gp, 0x18($sp)
.LAF4:
/* 0AF4 */ addiu  $v0, $zero, -0x1
.LAF8:
/* 0AF8 */ lw     $ra, 0x1C($sp)
/* 0AFC */ lw     $s0, 0x14($sp)
/* 0B00 */ addiu  $sp, $sp, 0x30
/* 0B04 */ jr     $ra
/* 0B08 */ nop

# Takes a music action of an object out of the list.
# export 1
glabel amSeqStopObject
/* 0B0C */ lui    $gp, 0x0
/* 0B10 */ ori    $gp, $gp, 0x0
/* 0B14 */ nop
/* 0B18 */ addiu  $sp, $sp, -0x20
/* 0B1C */ lw     $t0, GOT_bss($gp)
/* 0B20 */ sw     $s0, 0x14($sp)
/* 0B24 */ sw     $a2, 0x28($sp)
/* 0B28 */ or     $a2, $a0, $zero
/* 0B2C */ andi   $s0, $a1, 0xFFFF
/* 0B30 */ sw     $ra, 0x1C($sp)
/* 0B34 */ sw     $gp, 0x18($sp)
/* 0B38 */ sw     $a0, 0x20($sp)
/* 0B3C */ sw     $a1, 0x24($sp)
/* 0B40 */ sw     $a3, 0x2C($sp)
/* 0B44 */ addiu  $t0, $t0, %lo(bss_24)
/* 0B48 */ lw     $a3, 0x0($t0)
/* 0B4C */ blezl  $a3, .LBF0
/* 0B50 */ lw     $ra, 0x1C($sp)
/* 0B54 */ blez   $a3, .LB98
/* 0B58 */ or     $a0, $zero, $zero
/* 0B5C */ lw     $v0, GOT_bss($gp)
/* 0B60 */ ori    $a1, $zero, 0xFFFF
/* 0B64 */ lw     $v0, %lo(bss_20)($v0)
.LB68:
/* 0B68 */ lw     $t6, 0x0($v0)
/* 0B6C */ bnel   $a2, $t6, .LB8C
/* 0B70 */ addiu  $a0, $a0, 0x1
/* 0B74 */ beq    $a1, $s0, .LB98
/* 0B78 */ nop
/* 0B7C */ lh     $t7, 0x24($v0)
/* 0B80 */ beq    $s0, $t7, .LB98
/* 0B84 */ nop
/* 0B88 */ addiu  $a0, $a0, 0x1
.LB8C:
/* 0B8C */ slt    $at, $a0, $a3
/* 0B90 */ bnez   $at, .LB68
/* 0B94 */ addiu  $v0, $v0, 0x2C
.LB98:
/* 0B98 */ beq    $a0, $a3, .LBEC
/* 0B9C */ addiu  $t1, $zero, 0x2C
/* 0BA0 */ multu  $a0, $t1
/* 0BA4 */ lw     $v0, GOT_bss($gp)
/* 0BA8 */ addiu  $t2, $a3, -0x1
/* 0BAC */ lw     $v0, %lo(bss_20)($v0)
/* 0BB0 */ mflo   $v1
/* 0BB4 */ addu   $t8, $v0, $v1
/* 0BB8 */ lw     $t9, 0x0($t8)
/* 0BBC */ beql   $t9, $zero, .LBF0
/* 0BC0 */ lw     $ra, 0x1C($sp)
/* 0BC4 */ multu  $t2, $t1
/* 0BC8 */ sw     $t2, 0x0($t0)
/* 0BCC */ lw     $t9, GOT_bcopy($gp)
/* 0BD0 */ addu   $a1, $v1, $v0
/* 0BD4 */ or     $a2, $t1, $zero
/* 0BD8 */ mflo   $t4
/* 0BDC */ addu   $a0, $t4, $v0
/* 0BE0 */ jalr   $t9
/* 0BE4 */ nop
/* 0BE8 */ lw     $gp, 0x18($sp)
.LBEC:
/* 0BEC */ lw     $ra, 0x1C($sp)
.LBF0:
/* 0BF0 */ lw     $s0, 0x14($sp)
/* 0BF4 */ addiu  $sp, $sp, 0x20
/* 0BF8 */ jr     $ra
/* 0BFC */ nop

# Is this music action in the list for the object?
# export 2
glabel amSeqIsPlaying
/* 0C00 */ lui    $gp, 0x0
/* 0C04 */ ori    $gp, $gp, 0x0
/* 0C08 */ nop
/* 0C0C */ sw     $a1, 0x4($sp)
/* 0C10 */ andi   $a2, $a1, 0xFFFF
/* 0C14 */ lw     $v1, GOT_bss($gp)
/* 0C18 */ or     $v0, $zero, $zero
/* 0C1C */ lw     $v1, %lo(bss_24)($v1)
/* 0C20 */ blezl  $v1, .LC64
/* 0C24 */ or     $v0, $zero, $zero
/* 0C28 */ lw     $a1, GOT_bss($gp)
/* 0C2C */ lw     $a1, %lo(bss_20)($a1)
.LC30:
/* 0C30 */ lw     $t6, 0x0($a1)
/* 0C34 */ addiu  $v0, $v0, 0x1
/* 0C38 */ slt    $at, $v0, $v1
/* 0C3C */ bne    $a0, $t6, .LC58
/* 0C40 */ nop
/* 0C44 */ lh     $t7, 0x24($a1)
/* 0C48 */ bne    $a2, $t7, .LC58
/* 0C4C */ nop
/* 0C50 */ jr     $ra
/* 0C54 */ addiu  $v0, $zero, 0x1
.LC58:
/* 0C58 */ bnez   $at, .LC30
/* 0C5C */ addiu  $a1, $a1, 0x2C
/* 0C60 */ or     $v0, $zero, $zero
.LC64:
/* 0C64 */ jr     $ra
/* 0C68 */ nop

# Plays a sequence with normal tempo and volume.
# export 4
glabel amSeqPlaySong
/* 0C6C */ lui    $gp, 0x0
/* 0C70 */ ori    $gp, $gp, 0x0
/* 0C74 */ nop
/* 0C78 */ addiu  $sp, $sp, -0x28
/* 0C7C */ sw     $a0, 0x28($sp)
/* 0C80 */ sw     $a1, 0x2C($sp)
/* 0C84 */ andi   $t6, $a0, 0xFF
/* 0C88 */ andi   $t7, $a1, 0xFF
/* 0C8C */ or     $a1, $t7, $zero
/* 0C90 */ or     $a0, $t6, $zero
/* 0C94 */ sw     $ra, 0x24($sp)
/* 0C98 */ sw     $gp, 0x20($sp)
/* 0C9C */ lw     $t9, GOT_amSeqPlaySongEx($gp)
/* 0CA0 */ ori    $t8, $zero, 0xFFFF
/* 0CA4 */ sw     $t8, 0x10($sp)
/* 0CA8 */ addiu  $a2, $zero, 0x64
/* 0CAC */ jalr   $t9
/* 0CB0 */ addiu  $a3, $zero, 0x7F
/* 0CB4 */ lw     $gp, 0x20($sp)
/* 0CB8 */ lw     $ra, 0x24($sp)
/* 0CBC */ addiu  $sp, $sp, 0x28
/* 0CC0 */ jr     $ra
/* 0CC4 */ nop

# Asks for a sequence on one of 4 players with tempo, volume and channels.
# export 5
glabel amSeqPlaySongEx
/* 0CC8 */ lui    $gp, 0x0
/* 0CCC */ ori    $gp, $gp, 0x0
/* 0CD0 */ nop
/* 0CD4 */ sll    $t8, $a2, 16
/* 0CD8 */ sra    $t9, $t8, 16
/* 0CDC */ sw     $a0, 0x0($sp)
/* 0CE0 */ andi   $t6, $a0, 0xFF
/* 0CE4 */ sw     $a1, 0x4($sp)
/* 0CE8 */ andi   $t7, $a1, 0xFF
/* 0CEC */ sw     $a2, 0x8($sp)
/* 0CF0 */ sw     $a3, 0xC($sp)
/* 0CF4 */ sll    $t1, $a3, 16
/* 0CF8 */ sra    $a3, $t1, 16
/* 0CFC */ or     $a2, $t9, $zero
/* 0D00 */ or     $a1, $t7, $zero
/* 0D04 */ or     $a0, $t6, $zero
/* 0D08 */ beqz   $a1, .LE0C
/* 0D0C */ slti   $at, $a0, 0x4
/* 0D10 */ beqz   $at, .LE0C
/* 0D14 */ nop
/* 0D18 */ lw     $t5, GOT_bss($gp)
/* 0D1C */ sra    $t3, $a0, 1
/* 0D20 */ sll    $t4, $t3, 2
/* 0D24 */ addiu  $t5, $t5, %lo(bss_8)
/* 0D28 */ addu   $t6, $t4, $t5
/* 0D2C */ lw     $t7, 0x0($t6)
/* 0D30 */ lh     $t8, 0x2($t7)
/* 0D34 */ slt    $at, $t8, $a1
/* 0D38 */ beqz   $at, .LD48
/* 0D3C */ nop
/* 0D40 */ jr     $ra
/* 0D44 */ sb     $zero, 0x0($zero)
.LD48:
/* 0D48 */ lw     $t0, GOT_bss($gp)
/* 0D4C */ sll    $v0, $a0, 2
/* 0D50 */ addiu  $t0, $t0, %lo(bss_0)
/* 0D54 */ lw     $t9, 0x0($t0)
/* 0D58 */ addu   $t1, $t9, $v0
/* 0D5C */ lw     $v1, 0x0($t1)
/* 0D60 */ lbu    $t2, 0x0($v1)
/* 0D64 */ andi   $t3, $t2, 0x2
/* 0D68 */ bnez   $t3, .LE0C
/* 0D6C */ nop
/* 0D70 */ lw     $t4, GOT_bss($gp)
/* 0D74 */ lhu    $t4, %lo(bss_2C)($t4)
/* 0D78 */ beqz   $t4, .LE0C
/* 0D7C */ nop
/* 0D80 */ sb     $a1, 0x1FC($v1)
/* 0D84 */ lw     $t5, 0x0($t0)
/* 0D88 */ sll    $t8, $a3, 4
/* 0D8C */ addu   $t6, $t5, $v0
/* 0D90 */ lw     $t7, 0x0($t6)
/* 0D94 */ sh     $a2, 0x1FE($t7)
/* 0D98 */ lw     $t9, 0x0($t0)
/* 0D9C */ addu   $t1, $t9, $v0
/* 0DA0 */ lw     $t2, 0x0($t1)
/* 0DA4 */ sh     $t8, 0x202($t2)
/* 0DA8 */ lw     $t4, 0x0($t0)
/* 0DAC */ lhu    $t3, 0x12($sp)
/* 0DB0 */ addu   $t5, $t4, $v0
/* 0DB4 */ lw     $t6, 0x0($t5)
/* 0DB8 */ sh     $t3, 0x200($t6)
/* 0DBC */ lw     $t7, 0x0($t0)
/* 0DC0 */ addu   $t9, $t7, $v0
/* 0DC4 */ lw     $t1, 0x0($t9)
/* 0DC8 */ sh     $zero, 0x204($t1)
/* 0DCC */ lw     $t8, 0x0($t0)
/* 0DD0 */ addu   $t2, $t8, $v0
/* 0DD4 */ lw     $t4, 0x0($t2)
/* 0DD8 */ sh     $zero, 0x206($t4)
/* 0DDC */ lw     $t5, 0x0($t0)
/* 0DE0 */ addu   $t3, $t5, $v0
/* 0DE4 */ lw     $t6, 0x0($t3)
/* 0DE8 */ sh     $zero, 0x208($t6)
/* 0DEC */ lw     $t7, 0x0($t0)
/* 0DF0 */ addu   $t9, $t7, $v0
/* 0DF4 */ lw     $t1, 0x0($t9)
/* 0DF8 */ sb     $zero, 0x20A($t1)
/* 0DFC */ lw     $t8, 0x0($t0)
/* 0E00 */ addu   $t2, $t8, $v0
/* 0E04 */ lw     $t4, 0x0($t2)
/* 0E08 */ sb     $zero, 0x20B($t4)
.LE0C:
/* 0E0C */ jr     $ra
/* 0E10 */ nop

# Stops one of the 4 music players at once.
# export 6
glabel amSeqStop
/* 0E14 */ lui    $gp, 0x0
/* 0E18 */ ori    $gp, $gp, 0x0
/* 0E1C */ nop
/* 0E20 */ addiu  $sp, $sp, -0x28
/* 0E24 */ sw     $ra, 0x1C($sp)
/* 0E28 */ sw     $gp, 0x18($sp)
/* 0E2C */ sw     $a0, 0x28($sp)
/* 0E30 */ andi   $a2, $a0, 0xFF
/* 0E34 */ slti   $at, $a2, 0x4
/* 0E38 */ beql   $at, $zero, .LED8
/* 0E3C */ lw     $ra, 0x1C($sp)
/* 0E40 */ lw     $a1, GOT_bss($gp)
/* 0E44 */ sll    $v1, $a2, 2
/* 0E48 */ addiu  $a1, $a1, %lo(bss_0)
/* 0E4C */ lw     $t6, 0x0($a1)
/* 0E50 */ addu   $t7, $t6, $v1
/* 0E54 */ lw     $v0, 0x0($t7)
/* 0E58 */ lbu    $a0, 0x0($v0)
/* 0E5C */ andi   $t8, $a0, 0x2
/* 0E60 */ bnel   $t8, $zero, .LED8
/* 0E64 */ lw     $ra, 0x1C($sp)
/* 0E68 */ andi   $t9, $a0, 0x1
/* 0E6C */ beql   $t9, $zero, .LED8
/* 0E70 */ lw     $ra, 0x1C($sp)
/* 0E74 */ lw     $t9, GOT_n_alSeqpStop($gp)
/* 0E78 */ addiu  $a0, $v0, 0x4
/* 0E7C */ sw     $v1, 0x24($sp)
/* 0E80 */ jalr   $t9
/* 0E84 */ nop
/* 0E88 */ lw     $gp, 0x18($sp)
/* 0E8C */ lw     $v1, 0x24($sp)
/* 0E90 */ addiu  $at, $zero, -0x2
/* 0E94 */ lw     $a1, GOT_bss($gp)
/* 0E98 */ addiu  $a1, $a1, %lo(bss_0)
/* 0E9C */ lw     $t0, 0x0($a1)
/* 0EA0 */ addu   $t1, $t0, $v1
/* 0EA4 */ lw     $t2, 0x0($t1)
/* 0EA8 */ sb     $zero, 0x1FC($t2)
/* 0EAC */ lw     $t3, 0x0($a1)
/* 0EB0 */ addu   $t4, $t3, $v1
/* 0EB4 */ lw     $t5, 0x0($t4)
/* 0EB8 */ sb     $zero, 0x18C($t5)
/* 0EBC */ lw     $t6, 0x0($a1)
/* 0EC0 */ addu   $t7, $t6, $v1
/* 0EC4 */ lw     $v0, 0x0($t7)
/* 0EC8 */ lbu    $t8, 0x0($v0)
/* 0ECC */ and    $t9, $t8, $at
/* 0ED0 */ sb     $t9, 0x0($v0)
/* 0ED4 */ lw     $ra, 0x1C($sp)
.LED8:
/* 0ED8 */ addiu  $sp, $sp, 0x28
/* 0EDC */ jr     $ra
/* 0EE0 */ nop

# Number of the sequence that plays or will play.
# export 7
glabel amSeqGetSong
/* 0EE4 */ lui    $gp, 0x0
/* 0EE8 */ ori    $gp, $gp, 0x0
/* 0EEC */ nop
/* 0EF0 */ sw     $a0, 0x0($sp)
/* 0EF4 */ andi   $t6, $a0, 0xFF
/* 0EF8 */ or     $a0, $t6, $zero
/* 0EFC */ slti   $at, $a0, 0x4
/* 0F00 */ bnez   $at, .LF10
/* 0F04 */ nop
/* 0F08 */ jr     $ra
/* 0F0C */ or     $v0, $zero, $zero
.LF10:
/* 0F10 */ lw     $t7, GOT_bss($gp)
/* 0F14 */ sll    $t8, $a0, 2
/* 0F18 */ lw     $t7, %lo(bss_0)($t7)
/* 0F1C */ addu   $t9, $t7, $t8
/* 0F20 */ lw     $v0, 0x0($t9)
/* 0F24 */ lbu    $v1, 0x1FC($v0)
/* 0F28 */ beql   $v1, $zero, .LF3C
/* 0F2C */ lbu    $v1, 0x18C($v0)
/* 0F30 */ jr     $ra
/* 0F34 */ or     $v0, $v1, $zero
/* 0F38 */ lbu    $v1, 0x18C($v0)
.LF3C:
/* 0F3C */ or     $v0, $zero, $zero
/* 0F40 */ beqz   $v1, .LF50
/* 0F44 */ nop
/* 0F48 */ jr     $ra
/* 0F4C */ or     $v0, $v1, $zero
.LF50:
/* 0F50 */ jr     $ra
/* 0F54 */ nop

# Music volume of the options.
# export 8
glabel amSeqGetVolume
/* 0F58 */ lui    $gp, 0x0
/* 0F5C */ ori    $gp, $gp, 0x0
/* 0F60 */ nop
/* 0F64 */ lw     $v0, GOT_bss($gp)
/* 0F68 */ lhu    $v0, %lo(bss_28)($v0)
/* 0F6C */ jr     $ra
/* 0F70 */ nop

# Sets the music volume of the options for the players.
# export 9
glabel amSeqSetVolume
/* 0F74 */ lui    $gp, 0x0
/* 0F78 */ ori    $gp, $gp, 0x0
/* 0F7C */ nop
/* 0F80 */ addiu  $sp, $sp, -0x20
/* 0F84 */ sw     $ra, 0x1C($sp)
/* 0F88 */ sw     $gp, 0x18($sp)
/* 0F8C */ or     $a2, $a0, $zero
/* 0F90 */ sltiu  $at, $a2, 0x101
/* 0F94 */ bnez   $at, .LFA0
/* 0F98 */ nop
/* 0F9C */ addiu  $a2, $zero, 0x100
.LFA0:
/* 0FA0 */ lw     $v1, GOT_bss($gp)
/* 0FA4 */ lw     $t7, GOT_bss($gp)
/* 0FA8 */ andi   $t6, $a2, 0xFFFF
/* 0FAC */ addiu  $v1, $v1, %lo(bss_28)
/* 0FB0 */ sh     $a2, 0x0($v1)
/* 0FB4 */ lhu    $t7, %lo(bss_2A)($t7)
/* 0FB8 */ lw     $a3, GOT_bss($gp)
/* 0FBC */ lw     $t0, GOT_bss($gp)
/* 0FC0 */ multu  $t6, $t7
/* 0FC4 */ addiu  $a3, $a3, %lo(bss_2C)
/* 0FC8 */ mflo   $t8
/* 0FCC */ sra    $t9, $t8, 8
/* 0FD0 */ sh     $t9, 0x0($a3)
/* 0FD4 */ lw     $t0, %lo(bss_0)($t0)
/* 0FD8 */ andi   $t3, $t9, 0xFFFF
/* 0FDC */ lw     $t9, GOT_n_alSeqpSetVol($gp)
/* 0FE0 */ lw     $v0, 0x0($t0)
/* 0FE4 */ lh     $t1, 0x190($v0)
/* 0FE8 */ addiu  $a0, $v0, 0x4
/* 0FEC */ sra    $t2, $t1, 4
/* 0FF0 */ multu  $t2, $t3
/* 0FF4 */ mflo   $a1
/* 0FF8 */ sll    $t4, $a1, 16
/* 0FFC */ jalr   $t9
/* 1000 */ sra    $a1, $t4, 16
/* 1004 */ lw     $gp, 0x18($sp)
/* 1008 */ lw     $t6, GOT_bss($gp)
/* 100C */ lw     $t9, GOT_bss($gp)
/* 1010 */ lw     $t6, %lo(bss_0)($t6)
/* 1014 */ lhu    $t9, %lo(bss_2C)($t9)
/* 1018 */ lw     $v0, 0x4($t6)
/* 101C */ lh     $t7, 0x190($v0)
/* 1020 */ addiu  $a0, $v0, 0x4
/* 1024 */ sra    $t8, $t7, 4
/* 1028 */ multu  $t8, $t9
/* 102C */ lw     $t9, GOT_n_alSeqpSetVol($gp)
/* 1030 */ mflo   $a1
/* 1034 */ sll    $t0, $a1, 16
/* 1038 */ jalr   $t9
/* 103C */ sra    $a1, $t0, 16
/* 1040 */ lw     $gp, 0x18($sp)
/* 1044 */ lw     $t2, GOT_bss($gp)
/* 1048 */ lw     $t5, GOT_bss($gp)
/* 104C */ lw     $t9, GOT_n_alSeqpSetVol($gp)
/* 1050 */ lw     $t2, %lo(bss_0)($t2)
/* 1054 */ lhu    $t5, %lo(bss_2C)($t5)
/* 1058 */ lw     $v0, 0x8($t2)
/* 105C */ lh     $t3, 0x190($v0)
/* 1060 */ addiu  $a0, $v0, 0x4
/* 1064 */ sra    $t4, $t3, 4
/* 1068 */ multu  $t4, $t5
/* 106C */ mflo   $a1
/* 1070 */ sll    $t6, $a1, 16
/* 1074 */ jalr   $t9
/* 1078 */ sra    $a1, $t6, 16
/* 107C */ lw     $gp, 0x18($sp)
/* 1080 */ lw     $ra, 0x1C($sp)
/* 1084 */ addiu  $sp, $sp, 0x20
/* 1088 */ jr     $ra
/* 108C */ nop

# returns 0
# export 10
glabel amSeqReturnZeroExport10
/* 1090 */ or     $v0, $zero, $zero
/* 1094 */ jr     $ra
/* 1098 */ nop

# does nothing
# export 11
glabel amSeqEmptyExport11
/* 109C */ sw     $a0, 0x0($sp)
/* 10A0 */ jr     $ra
/* 10A4 */ nop

# Volume of one player.
# export 12
glabel amSeqGetPlayerVolume
/* 10A8 */ lui    $gp, 0x0
/* 10AC */ ori    $gp, $gp, 0x0
/* 10B0 */ nop
/* 10B4 */ sw     $a0, 0x0($sp)
/* 10B8 */ andi   $t6, $a0, 0xFF
/* 10BC */ or     $a0, $t6, $zero
/* 10C0 */ slti   $at, $a0, 0x4
/* 10C4 */ bnez   $at, .L10D4
/* 10C8 */ nop
/* 10CC */ jr     $ra
/* 10D0 */ or     $v0, $zero, $zero
.L10D4:
/* 10D4 */ lw     $t7, GOT_bss($gp)
/* 10D8 */ sll    $t8, $a0, 2
/* 10DC */ lw     $t7, %lo(bss_0)($t7)
/* 10E0 */ addu   $t9, $t7, $t8
/* 10E4 */ lw     $t0, 0x0($t9)
/* 10E8 */ lh     $v0, 0x190($t0)
/* 10EC */ sra    $t1, $v0, 4
/* 10F0 */ andi   $v0, $t1, 0xFF
/* 10F4 */ jr     $ra
/* 10F8 */ nop

# Volume that a player moves to.
# export 13
glabel amSeqFadeTo
/* 10FC */ lui    $gp, 0x0
/* 1100 */ ori    $gp, $gp, 0x0
/* 1104 */ nop
/* 1108 */ sw     $a0, 0x0($sp)
/* 110C */ andi   $t6, $a0, 0xFF
/* 1110 */ sw     $a1, 0x4($sp)
/* 1114 */ andi   $t7, $a1, 0xFF
/* 1118 */ or     $a1, $t7, $zero
/* 111C */ or     $a0, $t6, $zero
/* 1120 */ slti   $at, $a0, 0x4
/* 1124 */ beqz   $at, .L1148
/* 1128 */ nop
/* 112C */ lw     $t9, GOT_bss($gp)
/* 1130 */ sll    $t0, $a0, 2
/* 1134 */ sll    $t8, $a1, 4
/* 1138 */ lw     $t9, %lo(bss_0)($t9)
/* 113C */ addu   $t1, $t9, $t0
/* 1140 */ lw     $t2, 0x0($t1)
/* 1144 */ sh     $t8, 0x202($t2)
.L1148:
/* 1148 */ jr     $ra
/* 114C */ nop

# returns 0
# export 14
glabel amSeqReturnZeroExport14
/* 1150 */ sw     $a0, 0x0($sp)
/* 1154 */ or     $v0, $zero, $zero
/* 1158 */ jr     $ra
/* 115C */ nop

# does nothing
# export 15
glabel amSeqEmptyExport15
/* 1160 */ sw     $a0, 0x0($sp)
/* 1164 */ sw     $a1, 0x4($sp)
/* 1168 */ jr     $ra
/* 116C */ nop

# does nothing
# export 16
glabel amSeqEmptyExport16
/* 1170 */ sw     $a0, 0x0($sp)
/* 1174 */ sw     $a1, 0x4($sp)
/* 1178 */ jr     $ra
/* 117C */ nop

# Per frame: starts, fades and mixes the 4 players.
# export 18
glabel amSeqControl
/* 1180 */ lui    $gp, 0x0
/* 1184 */ ori    $gp, $gp, 0x0
/* 1188 */ nop
/* 118C */ addiu  $sp, $sp, -0x28
/* 1190 */ sw     $ra, 0x24($sp)
/* 1194 */ sw     $gp, 0x20($sp)
/* 1198 */ sw     $s2, 0x1C($sp)
/* 119C */ sw     $s1, 0x18($sp)
/* 11A0 */ sw     $s0, 0x14($sp)
/* 11A4 */ lw     $t9, GOT_amMusicIsOn($gp)
/* 11A8 */ jalr   $t9
/* 11AC */ nop
/* 11B0 */ beqz   $v0, .L1210
/* 11B4 */ lw     $gp, 0x20($sp)
/* 11B8 */ or     $s0, $zero, $zero
/* 11BC */ addiu  $s2, $zero, 0x4
.L11C0:
/* 11C0 */ lw     $t9, GOT_text($gp)
/* 11C4 */ andi   $s1, $s0, 0xFF
/* 11C8 */ andi   $a0, $s1, 0xFF
/* 11CC */ addiu  $t9, $t9, %lo(amSeqStartQueued)
/* 11D0 */ jalr   $t9
/* 11D4 */ nop
/* 11D8 */ lw     $gp, 0x20($sp)
/* 11DC */ andi   $a0, $s1, 0xFF
/* 11E0 */ lw     $t9, GOT_text($gp)
/* 11E4 */ addiu  $t9, $t9, %lo(amSeqUpdatePlayer)
/* 11E8 */ jalr   $t9
/* 11EC */ nop
/* 11F0 */ addiu  $s0, $s0, 0x1
/* 11F4 */ bne    $s0, $s2, .L11C0
/* 11F8 */ lw     $gp, 0x20($sp)
/* 11FC */ lw     $t9, GOT_text($gp)
/* 1200 */ addiu  $t9, $t9, %lo(amSeqUpdateObjects)
/* 1204 */ jalr   $t9
/* 1208 */ nop
/* 120C */ lw     $gp, 0x20($sp)
.L1210:
/* 1210 */ lw     $ra, 0x24($sp)
/* 1214 */ lw     $s0, 0x14($sp)
/* 1218 */ lw     $s1, 0x18($sp)
/* 121C */ lw     $s2, 0x1C($sp)
/* 1220 */ jr     $ra
/* 1224 */ addiu  $sp, $sp, 0x28

# Object whose place decides which music actions are near; else the camera.
# export 3
glabel amSeqSetListener
/* 1228 */ lui    $gp, 0x0
/* 122C */ ori    $gp, $gp, 0x0
/* 1230 */ nop
/* 1234 */ lw     $at, GOT_data($gp)
/* 1238 */ sw     $a0, %lo(data_8)($at)
/* 123C */ jr     $ra
/* 1240 */ nop

# does nothing
# export 19
glabel amSeqEmptyExport19
/* 1244 */ sw     $a0, 0x0($sp)
/* 1248 */ jr     $ra
/* 124C */ nop

# does nothing
# export 20
glabel amSeqEmptyExport20
/* 1250 */ sw     $a0, 0x0($sp)
/* 1254 */ jr     $ra
/* 1258 */ nop

# does nothing
# export 21
glabel amSeqEmptyExport21
/* 125C */ sw     $a0, 0x0($sp)
/* 1260 */ jr     $ra
/* 1264 */ nop

# does nothing
# export 22
glabel amSeqEmptyExport22
/* 1268 */ sw     $a0, 0x0($sp)
/* 126C */ jr     $ra
/* 1270 */ nop

# does nothing
# export 23
glabel amSeqEmptyExport23
/* 1274 */ sw     $a0, 0x0($sp)
/* 1278 */ sw     $a1, 0x4($sp)
/* 127C */ jr     $ra
/* 1280 */ nop

# does nothing
# export 24
glabel amSeqEmptyExport24
/* 1284 */ sw     $a0, 0x0($sp)
/* 1288 */ sw     $a1, 0x4($sp)
/* 128C */ jr     $ra
/* 1290 */ nop

# does nothing
# export 25
glabel amSeqEmptyExport25
/* 1294 */ sw     $a0, 0x0($sp)
/* 1298 */ sw     $a1, 0x4($sp)
/* 129C */ jr     $ra
/* 12A0 */ nop

# returns 0
# export 26
glabel amSeqReturnZeroExport26
/* 12A4 */ sw     $a0, 0x0($sp)
/* 12A8 */ or     $v0, $zero, $zero
/* 12AC */ jr     $ra
/* 12B0 */ nop

# does nothing
# export 27
glabel amSeqEmptyExport27
/* 12B4 */ sw     $a0, 0x0($sp)
/* 12B8 */ sw     $a1, 0x4($sp)
/* 12BC */ jr     $ra
/* 12C0 */ nop

# does nothing
# export 28
glabel amSeqEmptyExport28
/* 12C4 */ sw     $a0, 0x0($sp)
/* 12C8 */ sw     $a1, 0x4($sp)
/* 12CC */ jr     $ra
/* 12D0 */ nop

# does nothing
# export 29
glabel amSeqEmptyExport29
/* 12D4 */ sw     $a0, 0x0($sp)
/* 12D8 */ sw     $a1, 0x4($sp)
/* 12DC */ jr     $ra
/* 12E0 */ nop

# returns 0, two arguments
# export 30
glabel amSeqReturnZeroExport30
/* 12E4 */ sw     $a0, 0x0($sp)
/* 12E8 */ sw     $a1, 0x4($sp)
/* 12EC */ or     $v0, $zero, $zero
/* 12F0 */ jr     $ra
/* 12F4 */ nop

# returns 0x7F, the full volume, two arguments
# export 31
glabel amSeqReturnFullExport31
/* 12F8 */ sw     $a0, 0x0($sp)
/* 12FC */ sw     $a1, 0x4($sp)
/* 1300 */ addiu  $v0, $zero, 0x7F
/* 1304 */ jr     $ra
/* 1308 */ nop

# does nothing, three arguments
# export 32
glabel amSeqEmptyExport32
/* 130C */ sw     $a0, 0x0($sp)
/* 1310 */ sw     $a1, 0x4($sp)
/* 1314 */ sw     $a2, 0x8($sp)
/* 1318 */ jr     $ra
/* 131C */ nop

# returns 0, two arguments
# export 33
glabel amSeqReturnZeroExport33
/* 1320 */ sw     $a0, 0x0($sp)
/* 1324 */ sw     $a1, 0x4($sp)
/* 1328 */ or     $v0, $zero, $zero
/* 132C */ jr     $ra
/* 1330 */ nop

# does nothing, three arguments
# export 34
glabel amSeqEmptyExport34
/* 1334 */ sw     $a0, 0x0($sp)
/* 1338 */ sw     $a1, 0x4($sp)
/* 133C */ sw     $a2, 0x8($sp)
/* 1340 */ jr     $ra
/* 1344 */ nop

# does nothing, three arguments
# export 35
glabel amSeqEmptyExport35
/* 1348 */ sw     $a0, 0x0($sp)
/* 134C */ sw     $a1, 0x4($sp)
/* 1350 */ sw     $a2, 0x8($sp)
/* 1354 */ jr     $ra
/* 1358 */ nop

# Allocates one sequence player with its oscillators.
glabel amSeqNewPlayer
/* 135C */ lui    $gp, 0x0
/* 1360 */ ori    $gp, $gp, 0x0
/* 1364 */ nop
/* 1368 */ addiu  $sp, $sp, -0x50
/* 136C */ sw     $ra, 0x1C($sp)
/* 1370 */ sw     $gp, 0x18($sp)
/* 1374 */ sw     $s0, 0x14($sp)
/* 1378 */ sw     $a0, 0x50($sp)
/* 137C */ sw     $a1, 0x54($sp)
/* 1380 */ sw     $a2, 0x58($sp)
/* 1384 */ sw     $a3, 0x5C($sp)
/* 1388 */ lw     $t9, GOT_mmAlloc($gp)
/* 138C */ addiu  $a0, $zero, 0x24C
/* 1390 */ addiu  $a1, $zero, 0xC
/* 1394 */ jalr   $t9
/* 1398 */ or     $a2, $zero, $zero
/* 139C */ lw     $gp, 0x18($sp)
/* 13A0 */ or     $s0, $v0, $zero
/* 13A4 */ or     $a0, $v0, $zero
/* 13A8 */ lw     $t9, GOT_bzero($gp)
/* 13AC */ addiu  $a1, $zero, 0x24C
/* 13B0 */ jalr   $t9
/* 13B4 */ nop
/* 13B8 */ lw     $gp, 0x18($sp)
/* 13BC */ lw     $t9, 0x54($sp)
/* 13C0 */ lw     $t6, 0x58($sp)
/* 13C4 */ lw     $t0, GOT_text($gp)
/* 13C8 */ lw     $t1, GOT_text($gp)
/* 13CC */ lw     $t2, GOT_text($gp)
/* 13D0 */ sb     $t9, 0x34($sp)
/* 13D4 */ lw     $t9, GOT_n_alCSPNew($gp)
/* 13D8 */ lw     $t7, 0x60($sp)
/* 13DC */ lw     $t8, 0x5C($sp)
/* 13E0 */ addiu  $a0, $s0, 0x4
/* 13E4 */ addiu  $t0, $t0, %lo(amSeqInitOscillator)
/* 13E8 */ addiu  $t1, $t1, %lo(amSeqUpdateOscillator)
/* 13EC */ addiu  $t2, $t2, %lo(amSeqStopOscillator)
/* 13F0 */ sw     $zero, 0x38($sp)
/* 13F4 */ sw     $t0, 0x3C($sp)
/* 13F8 */ sw     $t1, 0x40($sp)
/* 13FC */ sw     $t2, 0x44($sp)
/* 1400 */ sw     $a0, 0x24($sp)
/* 1404 */ addiu  $a1, $sp, 0x2C
/* 1408 */ sw     $t6, 0x2C($sp)
/* 140C */ sw     $t7, 0x30($sp)
/* 1410 */ jalr   $t9
/* 1414 */ sb     $t8, 0x48($sp)
/* 1418 */ lw     $gp, 0x18($sp)
/* 141C */ lw     $t4, 0x50($sp)
/* 1420 */ lw     $a0, 0x24($sp)
/* 1424 */ lw     $t3, GOT_bss($gp)
/* 1428 */ sll    $t5, $t4, 2
/* 142C */ lw     $t9, GOT_n_alSeqpSetBank($gp)
/* 1430 */ lw     $t3, %lo(bss_4)($t3)
/* 1434 */ addu   $t6, $t3, $t5
/* 1438 */ lw     $t7, 0x0($t6)
/* 143C */ jalr   $t9
/* 1440 */ lw     $a1, 0x4($t7)
/* 1444 */ lbu    $t9, 0x38($s0)
/* 1448 */ lw     $gp, 0x18($sp)
/* 144C */ ori    $t8, $zero, 0xFFFF
/* 1450 */ sw     $zero, 0x188($s0)
/* 1454 */ sb     $zero, 0x18C($s0)
/* 1458 */ sh     $t8, 0x34($s0)
/* 145C */ blez   $t9, .L1488
/* 1460 */ or     $v0, $zero, $zero
/* 1464 */ or     $v1, $s0, $zero
/* 1468 */ addiu  $a0, $zero, 0x7F
/* 146C */ sh     $a0, 0x19C($v1)
.L1470:
/* 1470 */ lbu    $t0, 0x38($s0)
/* 1474 */ addiu  $v0, $v0, 0x1
/* 1478 */ addiu  $v1, $v1, 0x2
/* 147C */ slt    $at, $v0, $t0
/* 1480 */ bnel   $at, $zero, .L1470
/* 1484 */ sh     $a0, 0x19C($v1)
.L1488:
/* 1488 */ or     $v0, $s0, $zero
/* 148C */ lw     $ra, 0x1C($sp)
/* 1490 */ lw     $s0, 0x14($sp)
/* 1494 */ addiu  $sp, $sp, 0x50
/* 1498 */ jr     $ra
/* 149C */ nop

# Frees a sequence player.
glabel amSeqFreePlayer
/* 14A0 */ lui    $gp, 0x0
/* 14A4 */ ori    $gp, $gp, 0x0
/* 14A8 */ nop
/* 14AC */ addiu  $sp, $sp, -0x20
/* 14B0 */ sw     $ra, 0x1C($sp)
/* 14B4 */ sw     $gp, 0x18($sp)
/* 14B8 */ sw     $a0, 0x20($sp)
/* 14BC */ lw     $t9, GOT_n_alSeqpDelete($gp)
/* 14C0 */ lw     $a0, 0x20($sp)
/* 14C4 */ jalr   $t9
/* 14C8 */ addiu  $a0, $a0, 0x4
/* 14CC */ lw     $t6, 0x20($sp)
/* 14D0 */ lw     $gp, 0x18($sp)
/* 14D4 */ lw     $a0, 0x188($t6)
/* 14D8 */ beqz   $a0, .L14F0
/* 14DC */ nop
/* 14E0 */ lw     $t9, GOT_mmFree($gp)
/* 14E4 */ jalr   $t9
/* 14E8 */ nop
/* 14EC */ lw     $gp, 0x18($sp)
.L14F0:
/* 14F0 */ lw     $t9, GOT_mmFree($gp)
/* 14F4 */ lw     $a0, 0x20($sp)
/* 14F8 */ jalr   $t9
/* 14FC */ nop
/* 1500 */ lw     $gp, 0x18($sp)
/* 1504 */ lw     $ra, 0x1C($sp)
/* 1508 */ addiu  $sp, $sp, 0x20
/* 150C */ jr     $ra
/* 1510 */ nop

# Loads the waiting sequence from the music file and starts it.
glabel amSeqStartQueued
/* 1514 */ lui    $gp, 0x0
/* 1518 */ ori    $gp, $gp, 0x0
/* 151C */ nop
/* 1520 */ addiu  $sp, $sp, -0x88
/* 1524 */ sw     $s1, 0x20($sp)
/* 1528 */ andi   $s1, $a0, 0xFF
/* 152C */ sw     $ra, 0x3C($sp)
/* 1530 */ sw     $gp, 0x38($sp)
/* 1534 */ sw     $s6, 0x34($sp)
/* 1538 */ sw     $s5, 0x30($sp)
/* 153C */ sw     $s4, 0x2C($sp)
/* 1540 */ sw     $s3, 0x28($sp)
/* 1544 */ sw     $s2, 0x24($sp)
/* 1548 */ sw     $s0, 0x1C($sp)
/* 154C */ sw     $a0, 0x88($sp)
/* 1550 */ lw     $t6, GOT_bss($gp)
/* 1554 */ sll    $t7, $s1, 2
/* 1558 */ lw     $t6, %lo(bss_0)($t6)
/* 155C */ addu   $t8, $t6, $t7
/* 1560 */ lw     $s4, 0x0($t8)
/* 1564 */ lbu    $t9, 0x1FC($s4)
/* 1568 */ beql   $t9, $zero, .L1900
/* 156C */ lw     $ra, 0x3C($sp)
/* 1570 */ lw     $t9, GOT_n_alSeqpGetState($gp)
/* 1574 */ addiu  $s6, $s4, 0x4
/* 1578 */ or     $a0, $s6, $zero
/* 157C */ jalr   $t9
/* 1580 */ nop
/* 1584 */ beqz   $v0, .L15B4
/* 1588 */ lw     $gp, 0x38($sp)
/* 158C */ lw     $t9, GOT_n_alSeqpStop($gp)
/* 1590 */ or     $a0, $s6, $zero
/* 1594 */ jalr   $t9
/* 1598 */ nop
/* 159C */ lbu    $t0, 0x0($s4)
/* 15A0 */ lw     $gp, 0x38($sp)
/* 15A4 */ sb     $zero, 0x18C($s4)
/* 15A8 */ andi   $t1, $t0, 0xFFFE
/* 15AC */ b      .L18FC
/* 15B0 */ sb     $t1, 0x0($s4)
.L15B4:
/* 15B4 */ addiu  $at, $zero, 0x2
/* 15B8 */ beq    $s1, $at, .L15CC
/* 15BC */ or     $s0, $s1, $zero
/* 15C0 */ addiu  $at, $zero, 0x3
/* 15C4 */ bnel   $s1, $at, .L15FC
/* 15C8 */ lbu    $t4, 0x1FC($s4)
.L15CC:
/* 15CC */ lw     $t9, GOT_bitTableGet($gp)
/* 15D0 */ addiu  $a0, $zero, 0x549
/* 15D4 */ jalr   $t9
/* 15D8 */ nop
/* 15DC */ beqz   $v0, .L15F8
/* 15E0 */ lw     $gp, 0x38($sp)
/* 15E4 */ lbu    $t2, 0x0($s4)
/* 15E8 */ sb     $zero, 0x18C($s4)
/* 15EC */ andi   $t3, $t2, 0xFFFE
/* 15F0 */ b      .L18FC
/* 15F4 */ sb     $t3, 0x0($s4)
.L15F8:
/* 15F8 */ lbu    $t4, 0x1FC($s4)
.L15FC:
/* 15FC */ slti   $at, $s0, 0x2
/* 1600 */ sb     $zero, 0x1FC($s4)
/* 1604 */ bnez   $at, .L1614
/* 1608 */ sb     $t4, 0x18C($s4)
/* 160C */ b      .L1618
/* 1610 */ addiu  $s0, $zero, 0x1
.L1614:
/* 1614 */ or     $s0, $zero, $zero
.L1618:
/* 1618 */ lw     $t9, GOT_romFileAddress($gp)
/* 161C */ lbu    $s2, 0x18C($s4)
/* 1620 */ addiu  $a0, $zero, 0x1
/* 1624 */ or     $a1, $zero, $zero
/* 1628 */ jalr   $t9
/* 162C */ addiu  $s2, $s2, -0x1
/* 1630 */ lw     $gp, 0x38($sp)
/* 1634 */ sll    $t5, $s0, 2
/* 1638 */ sll    $s3, $s2, 3
/* 163C */ lw     $t6, GOT_bss($gp)
/* 1640 */ lw     $a0, 0x188($s4)
/* 1644 */ addiu  $t6, $t6, %lo(bss_8)
/* 1648 */ addu   $s1, $t5, $t6
/* 164C */ lw     $t7, 0x0($s1)
/* 1650 */ addu   $v1, $t7, $s3
/* 1654 */ lw     $t8, 0x4($v1)
/* 1658 */ beqz   $a0, .L1678
/* 165C */ subu   $s5, $t8, $v0
/* 1660 */ lw     $t9, GOT_mmFree($gp)
/* 1664 */ jalr   $t9
/* 1668 */ nop
/* 166C */ lw     $t9, 0x0($s1)
/* 1670 */ lw     $gp, 0x38($sp)
/* 1674 */ addu   $v1, $t9, $s3
.L1678:
/* 1678 */ lw     $t9, GOT_mmAlloc($gp)
/* 167C */ lw     $a0, 0x8($v1)
/* 1680 */ addiu  $a1, $zero, 0xC
/* 1684 */ jalr   $t9
/* 1688 */ or     $a2, $zero, $zero
/* 168C */ lw     $gp, 0x38($sp)
/* 1690 */ beqz   $v0, .L18FC
/* 1694 */ sw     $v0, 0x188($s4)
/* 1698 */ lw     $t0, 0x0($s1)
/* 169C */ lw     $t9, GOT_queueReadFilePart($gp)
/* 16A0 */ or     $a0, $v0, $zero
/* 16A4 */ addu   $t1, $t0, $s3
/* 16A8 */ lw     $a3, 0x8($t1)
/* 16AC */ addiu  $a1, $zero, 0x1
/* 16B0 */ jalr   $t9
/* 16B4 */ or     $a2, $s5, $zero
/* 16B8 */ lw     $gp, 0x38($sp)
/* 16BC */ addiu  $s0, $s4, 0x90
/* 16C0 */ or     $a0, $s0, $zero
/* 16C4 */ lw     $t9, GOT_n_alCSeqNew($gp)
/* 16C8 */ lw     $a1, 0x188($s4)
/* 16CC */ jalr   $t9
/* 16D0 */ nop
/* 16D4 */ lw     $gp, 0x38($sp)
/* 16D8 */ or     $a0, $s6, $zero
/* 16DC */ or     $a1, $s0, $zero
/* 16E0 */ lw     $t9, GOT_n_alSeqpSetSeq($gp)
/* 16E4 */ jalr   $t9
/* 16E8 */ nop
/* 16EC */ lw     $gp, 0x38($sp)
/* 16F0 */ or     $a0, $s6, $zero
/* 16F4 */ lw     $t9, GOT_n_alSeqpPlay($gp)
/* 16F8 */ jalr   $t9
/* 16FC */ nop
/* 1700 */ lh     $t2, 0x1FE($s4)
/* 1704 */ lw     $gp, 0x38($sp)
/* 1708 */ sh     $t2, 0x18E($s4)
/* 170C */ lh     $v0, 0x18E($s4)
/* 1710 */ beql   $v0, $zero, .L1758
/* 1714 */ lbu    $t4, 0x20A($s4)
/* 1718 */ mtc1   $v0, $f6
/* 171C */ lui    $at, 0x3F80
/* 1720 */ mtc1   $at, $f4
/* 1724 */ cvt.s.w $f8, $f6
/* 1728 */ lw     $at, GOT_ro($gp)
/* 172C */ lw     $t9, GOT_n_alSeqpSetTempo($gp)
/* 1730 */ or     $a0, $s6, $zero
/* 1734 */ lwc1   $f16, %lo(ro_550)($at)
/* 1738 */ div.s  $f10, $f4, $f8
/* 173C */ mul.s  $f18, $f10, $f16
/* 1740 */ trunc.w.s $f6, $f18
/* 1744 */ mfc1   $a1, $f6
/* 1748 */ jalr   $t9
/* 174C */ nop
/* 1750 */ lw     $gp, 0x38($sp)
/* 1754 */ lbu    $t4, 0x20A($s4)
.L1758:
/* 1758 */ lbu    $t5, 0x20B($s4)
/* 175C */ andi   $t6, $t4, 0xFF
/* 1760 */ sb     $t4, 0x19A($s4)
/* 1764 */ beqz   $t6, .L177C
/* 1768 */ sb     $t5, 0x19B($s4)
/* 176C */ lh     $t7, 0x202($s4)
/* 1770 */ sh     $zero, 0x190($s4)
/* 1774 */ b      .L1788
/* 1778 */ sh     $t7, 0x202($s4)
.L177C:
/* 177C */ lh     $v0, 0x202($s4)
/* 1780 */ sh     $v0, 0x202($s4)
/* 1784 */ sh     $v0, 0x190($s4)
.L1788:
/* 1788 */ lw     $t0, GOT_bss($gp)
/* 178C */ lh     $t8, 0x190($s4)
/* 1790 */ or     $a0, $s6, $zero
/* 1794 */ lhu    $t0, %lo(bss_2C)($t0)
/* 1798 */ sra    $t9, $t8, 4
/* 179C */ multu  $t9, $t0
/* 17A0 */ lw     $t9, GOT_n_alSeqpSetVol($gp)
/* 17A4 */ mflo   $a1
/* 17A8 */ sll    $t1, $a1, 16
/* 17AC */ jalr   $t9
/* 17B0 */ sra    $a1, $t1, 16
/* 17B4 */ lw     $gp, 0x38($sp)
/* 17B8 */ lhu    $t4, 0x200($s4)
/* 17BC */ lhu    $t5, 0x204($s4)
/* 17C0 */ lhu    $t6, 0x206($s4)
/* 17C4 */ lhu    $t7, 0x208($s4)
/* 17C8 */ lbu    $a1, 0x38($s4)
/* 17CC */ addiu  $t9, $sp, 0x64
/* 17D0 */ sh     $t4, 0x192($s4)
/* 17D4 */ sh     $t4, 0x34($s4)
/* 17D8 */ sh     $t5, 0x194($s4)
/* 17DC */ sh     $t6, 0x196($s4)
/* 17E0 */ sh     $t7, 0x198($s4)
/* 17E4 */ sw     $t9, 0x14($sp)
/* 17E8 */ lw     $t9, GOT_text($gp)
/* 17EC */ andi   $t8, $t5, 0xFFFF
/* 17F0 */ sw     $t8, 0x10($sp)
/* 17F4 */ addiu  $t9, $t9, %lo(amSeqSetChannels)
/* 17F8 */ or     $a0, $zero, $zero
/* 17FC */ andi   $a2, $t6, 0xFFFF
/* 1800 */ jalr   $t9
/* 1804 */ andi   $a3, $t7, 0xFFFF
/* 1808 */ lbu    $v1, 0x38($s4)
/* 180C */ lw     $gp, 0x38($sp)
/* 1810 */ or     $s2, $zero, $zero
/* 1814 */ blez   $v1, .L18F0
/* 1818 */ addiu  $s5, $zero, 0x1
/* 181C */ addiu  $s3, $sp, 0x64
.L1820:
/* 1820 */ lb     $v0, 0x0($s3)
/* 1824 */ addiu  $at, $zero, -0x3
/* 1828 */ sll    $t1, $s2, 1
/* 182C */ beq    $v0, $at, .L188C
/* 1830 */ addu   $s1, $s4, $t1
/* 1834 */ addiu  $at, $zero, -0x2
/* 1838 */ beq    $v0, $at, .L18D8
/* 183C */ sll    $t0, $s2, 1
/* 1840 */ addiu  $at, $zero, -0x1
/* 1844 */ bne    $v0, $at, .L1894
/* 1848 */ addu   $s1, $s4, $t0
/* 184C */ lw     $t9, GOT_n_alCSPSendControl6A($gp)
/* 1850 */ andi   $s0, $s2, 0xFF
/* 1854 */ andi   $a1, $s0, 0xFF
/* 1858 */ jalr   $t9
/* 185C */ or     $a0, $s6, $zero
/* 1860 */ lw     $gp, 0x38($sp)
/* 1864 */ or     $a0, $s6, $zero
/* 1868 */ andi   $a1, $s0, 0xFF
/* 186C */ lw     $t9, GOT_n_alCSPSendChlFade($gp)
/* 1870 */ or     $a2, $zero, $zero
/* 1874 */ jalr   $t9
/* 1878 */ nop
/* 187C */ lw     $gp, 0x38($sp)
/* 1880 */ sh     $zero, 0x19C($s1)
/* 1884 */ b      .L18D8
/* 1888 */ lbu    $v1, 0x38($s4)
.L188C:
/* 188C */ lh     $t2, 0x19C($s1)
/* 1890 */ sb     $t2, 0x0($s3)
.L1894:
/* 1894 */ lw     $t9, GOT_n_alCSPSendControl6C($gp)
/* 1898 */ andi   $s0, $s2, 0xFF
/* 189C */ andi   $a1, $s0, 0xFF
/* 18A0 */ jalr   $t9
/* 18A4 */ or     $a0, $s6, $zero
/* 18A8 */ lw     $gp, 0x38($sp)
/* 18AC */ or     $a0, $s6, $zero
/* 18B0 */ andi   $a1, $s0, 0xFF
/* 18B4 */ lw     $t9, GOT_n_alCSPSendChlFade($gp)
/* 18B8 */ lbu    $a2, 0x0($s3)
/* 18BC */ jalr   $t9
/* 18C0 */ nop
/* 18C4 */ lb     $t3, 0x0($s3)
/* 18C8 */ lw     $gp, 0x38($sp)
/* 18CC */ sll    $t4, $t3, 4
/* 18D0 */ sh     $t4, 0x19C($s1)
/* 18D4 */ lbu    $v1, 0x38($s4)
.L18D8:
/* 18D8 */ addiu  $s2, $s2, 0x1
/* 18DC */ slt    $at, $s2, $v1
/* 18E0 */ sll    $t5, $s5, 1
/* 18E4 */ or     $s5, $t5, $zero
/* 18E8 */ bnez   $at, .L1820
/* 18EC */ addiu  $s3, $s3, 0x1
.L18F0:
/* 18F0 */ lbu    $t6, 0x0($s4)
/* 18F4 */ ori    $t7, $t6, 0x1
/* 18F8 */ sb     $t7, 0x0($s4)
.L18FC:
/* 18FC */ lw     $ra, 0x3C($sp)
.L1900:
/* 1900 */ lw     $s0, 0x1C($sp)
/* 1904 */ lw     $s1, 0x20($sp)
/* 1908 */ lw     $s2, 0x24($sp)
/* 190C */ lw     $s3, 0x28($sp)
/* 1910 */ lw     $s4, 0x2C($sp)
/* 1914 */ lw     $s5, 0x30($sp)
/* 1918 */ lw     $s6, 0x34($sp)
/* 191C */ jr     $ra
/* 1920 */ addiu  $sp, $sp, 0x88

# Fades volume, tempo and channels of one player.
glabel amSeqUpdatePlayer
/* 1924 */ lui    $gp, 0x0
/* 1928 */ ori    $gp, $gp, 0x0
/* 192C */ nop
/* 1930 */ addiu  $sp, $sp, -0x40
/* 1934 */ sw     $ra, 0x3C($sp)
/* 1938 */ sw     $gp, 0x38($sp)
/* 193C */ sw     $s7, 0x34($sp)
/* 1940 */ sw     $s6, 0x30($sp)
/* 1944 */ sw     $s5, 0x2C($sp)
/* 1948 */ sw     $s4, 0x28($sp)
/* 194C */ sw     $s3, 0x24($sp)
/* 1950 */ sw     $s2, 0x20($sp)
/* 1954 */ sw     $s1, 0x1C($sp)
/* 1958 */ sw     $s0, 0x18($sp)
/* 195C */ sw     $a0, 0x40($sp)
/* 1960 */ andi   $a1, $a0, 0xFF
/* 1964 */ lw     $t6, GOT_bss($gp)
/* 1968 */ sll    $t7, $a1, 2
/* 196C */ lw     $t9, GOT_n_alSeqpGetState($gp)
/* 1970 */ lw     $t6, %lo(bss_0)($t6)
/* 1974 */ addu   $t8, $t6, $t7
/* 1978 */ lw     $s1, 0x0($t8)
/* 197C */ addiu  $s5, $s1, 0x4
/* 1980 */ jalr   $t9
/* 1984 */ or     $a0, $s5, $zero
/* 1988 */ addiu  $at, $zero, 0x1
/* 198C */ bne    $v0, $at, .L1BDC
/* 1990 */ lw     $gp, 0x38($sp)
/* 1994 */ lbu    $t9, 0x1FC($s1)
/* 1998 */ bnel   $t9, $zero, .L1A98
/* 199C */ lhu    $t5, 0x198($s1)
/* 19A0 */ lh     $v1, 0x190($s1)
/* 19A4 */ lh     $v0, 0x202($s1)
/* 19A8 */ beql   $v1, $v0, .L1A98
/* 19AC */ lhu    $t5, 0x198($s1)
/* 19B0 */ lbu    $a0, 0x19A($s1)
/* 19B4 */ slt    $at, $v1, $v0
/* 19B8 */ bnez   $a0, .L19E4
/* 19BC */ nop
/* 19C0 */ bnez   $v0, .L19DC
/* 19C4 */ sh     $v0, 0x190($s1)
/* 19C8 */ lw     $t9, GOT_n_alSeqpStop($gp)
/* 19CC */ or     $a0, $s5, $zero
/* 19D0 */ jalr   $t9
/* 19D4 */ nop
/* 19D8 */ lw     $gp, 0x38($sp)
.L19DC:
/* 19DC */ b      .L1A64
/* 19E0 */ nop
.L19E4:
/* 19E4 */ beqz   $at, .L1A1C
/* 19E8 */ nop
/* 19EC */ lw     $s6, GOT_D_8008C950($gp)
/* 19F0 */ lbu    $t0, 0x0($s6)
/* 19F4 */ multu  $a0, $t0
/* 19F8 */ mflo   $t1
/* 19FC */ addu   $t2, $v1, $t1
/* 1A00 */ sh     $t2, 0x190($s1)
/* 1A04 */ lh     $t3, 0x190($s1)
/* 1A08 */ slt    $at, $v0, $t3
/* 1A0C */ beqz   $at, .L1A64
/* 1A10 */ nop
/* 1A14 */ b      .L1A64
/* 1A18 */ sh     $v0, 0x190($s1)
.L1A1C:
/* 1A1C */ lw     $s6, GOT_D_8008C950($gp)
/* 1A20 */ lbu    $t4, 0x19B($s1)
/* 1A24 */ lbu    $t5, 0x0($s6)
/* 1A28 */ multu  $t4, $t5
/* 1A2C */ mflo   $t6
/* 1A30 */ subu   $t7, $v1, $t6
/* 1A34 */ sh     $t7, 0x190($s1)
/* 1A38 */ lh     $t8, 0x190($s1)
/* 1A3C */ slt    $at, $v0, $t8
/* 1A40 */ bnez   $at, .L1A64
/* 1A44 */ nop
/* 1A48 */ bnez   $v0, .L1A64
/* 1A4C */ sh     $v0, 0x190($s1)
/* 1A50 */ lw     $t9, GOT_n_alSeqpStop($gp)
/* 1A54 */ or     $a0, $s5, $zero
/* 1A58 */ jalr   $t9
/* 1A5C */ nop
/* 1A60 */ lw     $gp, 0x38($sp)
.L1A64:
/* 1A64 */ lw     $t1, GOT_bss($gp)
/* 1A68 */ lh     $t9, 0x190($s1)
/* 1A6C */ or     $a0, $s5, $zero
/* 1A70 */ lhu    $t1, %lo(bss_2C)($t1)
/* 1A74 */ sra    $t0, $t9, 4
/* 1A78 */ lw     $t9, GOT_n_alSeqpSetVol($gp)
/* 1A7C */ multu  $t0, $t1
/* 1A80 */ mflo   $a1
/* 1A84 */ sll    $t2, $a1, 16
/* 1A88 */ jalr   $t9
/* 1A8C */ sra    $a1, $t2, 16
/* 1A90 */ lw     $gp, 0x38($sp)
/* 1A94 */ lhu    $t5, 0x198($s1)
.L1A98:
/* 1A98 */ lhu    $t4, 0x196($s1)
/* 1A9C */ lw     $s6, GOT_D_8008C950($gp)
/* 1AA0 */ not    $t6, $t5
/* 1AA4 */ and    $s7, $t4, $t6
/* 1AA8 */ beql   $s7, $zero, .L1BE0
/* 1AAC */ lw     $ra, 0x3C($sp)
/* 1AB0 */ lbu    $v0, 0x38($s1)
/* 1AB4 */ or     $s3, $zero, $zero
/* 1AB8 */ addiu  $s2, $zero, 0x1
/* 1ABC */ blez   $v0, .L1BDC
.L1AC0:
/* 1AC0 */ and    $t7, $s7, $s2
/* 1AC4 */ beql   $t7, $zero, .L1BCC
/* 1AC8 */ addiu  $s3, $s3, 0x1
/* 1ACC */ lhu    $t9, 0x194($s1)
/* 1AD0 */ sll    $t8, $s3, 1
/* 1AD4 */ addu   $s4, $s1, $t8
/* 1AD8 */ and    $t0, $t9, $s2
/* 1ADC */ beqz   $t0, .L1B44
/* 1AE0 */ lh     $s0, 0x19C($s4)
/* 1AE4 */ lw     $t9, GOT_n_alCSPSendControl6C($gp)
/* 1AE8 */ or     $a0, $s5, $zero
/* 1AEC */ andi   $a1, $s3, 0xFF
/* 1AF0 */ jalr   $t9
/* 1AF4 */ nop
/* 1AF8 */ lhu    $t1, 0x192($s1)
/* 1AFC */ lw     $gp, 0x38($sp)
/* 1B00 */ lbu    $t5, 0x19A($s1)
/* 1B04 */ or     $t3, $t1, $s2
/* 1B08 */ sh     $t3, 0x192($s1)
/* 1B0C */ sh     $t3, 0x34($s1)
/* 1B10 */ lbu    $t4, 0x0($s6)
/* 1B14 */ multu  $t5, $t4
/* 1B18 */ mflo   $t6
/* 1B1C */ addu   $s0, $s0, $t6
/* 1B20 */ slti   $at, $s0, 0x7F0
/* 1B24 */ bnel   $at, $zero, .L1BA0
/* 1B28 */ sra    $a2, $s0, 4
/* 1B2C */ lhu    $t7, 0x196($s1)
/* 1B30 */ not    $t8, $s2
/* 1B34 */ addiu  $s0, $zero, 0x7F0
/* 1B38 */ and    $t9, $t7, $t8
/* 1B3C */ b      .L1B9C
/* 1B40 */ sh     $t9, 0x196($s1)
.L1B44:
/* 1B44 */ lbu    $t0, 0x19B($s1)
/* 1B48 */ lbu    $t1, 0x0($s6)
/* 1B4C */ multu  $t0, $t1
/* 1B50 */ mflo   $t2
/* 1B54 */ subu   $s0, $s0, $t2
/* 1B58 */ bgtzl  $s0, .L1BA0
/* 1B5C */ sra    $a2, $s0, 4
/* 1B60 */ lhu    $t3, 0x196($s1)
/* 1B64 */ not    $t5, $s2
/* 1B68 */ or     $s0, $zero, $zero
/* 1B6C */ and    $t4, $t3, $t5
/* 1B70 */ sh     $t4, 0x196($s1)
/* 1B74 */ lw     $t9, GOT_n_alCSPSendControl6A($gp)
/* 1B78 */ or     $a0, $s5, $zero
/* 1B7C */ andi   $a1, $s3, 0xFF
/* 1B80 */ jalr   $t9
/* 1B84 */ nop
/* 1B88 */ lhu    $t6, 0x192($s1)
/* 1B8C */ lw     $gp, 0x38($sp)
/* 1B90 */ or     $t8, $t6, $s2
/* 1B94 */ sh     $t8, 0x192($s1)
/* 1B98 */ sh     $t8, 0x34($s1)
.L1B9C:
/* 1B9C */ sra    $a2, $s0, 4
.L1BA0:
/* 1BA0 */ andi   $t9, $a2, 0xFF
/* 1BA4 */ sh     $s0, 0x19C($s4)
/* 1BA8 */ or     $a2, $t9, $zero
/* 1BAC */ lw     $t9, GOT_n_alCSPSendChlFade($gp)
/* 1BB0 */ or     $a0, $s5, $zero
/* 1BB4 */ andi   $a1, $s3, 0xFF
/* 1BB8 */ jalr   $t9
/* 1BBC */ nop
/* 1BC0 */ lw     $gp, 0x38($sp)
/* 1BC4 */ lbu    $v0, 0x38($s1)
/* 1BC8 */ addiu  $s3, $s3, 0x1
.L1BCC:
/* 1BCC */ slt    $at, $s3, $v0
/* 1BD0 */ sll    $t0, $s2, 1
/* 1BD4 */ bnez   $at, .L1AC0
/* 1BD8 */ or     $s2, $t0, $zero
.L1BDC:
/* 1BDC */ lw     $ra, 0x3C($sp)
.L1BE0:
/* 1BE0 */ lw     $s0, 0x18($sp)
/* 1BE4 */ lw     $s1, 0x1C($sp)
/* 1BE8 */ lw     $s2, 0x20($sp)
/* 1BEC */ lw     $s3, 0x24($sp)
/* 1BF0 */ lw     $s4, 0x28($sp)
/* 1BF4 */ lw     $s5, 0x2C($sp)
/* 1BF8 */ lw     $s6, 0x30($sp)
/* 1BFC */ lw     $s7, 0x34($sp)
/* 1C00 */ jr     $ra
/* 1C04 */ addiu  $sp, $sp, 0x40

# Is the sequence already on one of the two players of its kind?
glabel amSeqFindPlayer
/* 1C08 */ lui    $gp, 0x0
/* 1C0C */ ori    $gp, $gp, 0x0
/* 1C10 */ nop
/* 1C14 */ addiu  $sp, $sp, -0x20
/* 1C18 */ sw     $a0, 0x20($sp)
/* 1C1C */ andi   $t6, $a0, 0xFF
/* 1C20 */ or     $a0, $t6, $zero
/* 1C24 */ sw     $ra, 0x1C($sp)
/* 1C28 */ sw     $gp, 0x18($sp)
/* 1C2C */ sw     $a1, 0x24($sp)
/* 1C30 */ sw     $a2, 0x28($sp)
/* 1C34 */ sw     $a3, 0x2C($sp)
/* 1C38 */ beqz   $a0, .L1C60
/* 1C3C */ addiu  $at, $zero, 0x1
/* 1C40 */ beq    $a0, $at, .L1C60
/* 1C44 */ addiu  $at, $zero, 0x2
/* 1C48 */ beq    $a0, $at, .L1CD4
/* 1C4C */ addiu  $at, $zero, 0x3
/* 1C50 */ beq    $a0, $at, .L1CD4
/* 1C54 */ nop
/* 1C58 */ b      .L1D50
/* 1C5C */ or     $v0, $zero, $zero
.L1C60:
/* 1C60 */ lw     $t9, GOT_amSeqGetSong($gp)
/* 1C64 */ or     $a0, $zero, $zero
/* 1C68 */ jalr   $t9
/* 1C6C */ nop
/* 1C70 */ lw     $t7, 0x24($sp)
/* 1C74 */ lw     $gp, 0x18($sp)
/* 1C78 */ lw     $t8, 0x28($sp)
/* 1C7C */ bne    $t7, $v0, .L1C98
/* 1C80 */ addiu  $t9, $zero, 0x1
/* 1C84 */ sb     $zero, 0x0($t8)
/* 1C88 */ lw     $t0, 0x2C($sp)
/* 1C8C */ addiu  $v0, $zero, 0x1
/* 1C90 */ b      .L1D50
/* 1C94 */ sb     $t9, 0x0($t0)
.L1C98:
/* 1C98 */ lw     $t9, GOT_amSeqGetSong($gp)
/* 1C9C */ addiu  $a0, $zero, 0x1
/* 1CA0 */ jalr   $t9
/* 1CA4 */ nop
/* 1CA8 */ lw     $t1, 0x24($sp)
/* 1CAC */ lw     $gp, 0x18($sp)
/* 1CB0 */ lw     $t3, 0x28($sp)
/* 1CB4 */ bne    $t1, $v0, .L1D4C
/* 1CB8 */ addiu  $t4, $zero, -0x1
/* 1CBC */ addiu  $t2, $zero, 0x1
/* 1CC0 */ sb     $t2, 0x0($t3)
/* 1CC4 */ lw     $t5, 0x2C($sp)
/* 1CC8 */ addiu  $v0, $zero, 0x1
/* 1CCC */ b      .L1D50
/* 1CD0 */ sb     $t4, 0x0($t5)
.L1CD4:
/* 1CD4 */ lw     $t9, GOT_amSeqGetSong($gp)
/* 1CD8 */ addiu  $a0, $zero, 0x2
/* 1CDC */ jalr   $t9
/* 1CE0 */ nop
/* 1CE4 */ lw     $t6, 0x24($sp)
/* 1CE8 */ lw     $gp, 0x18($sp)
/* 1CEC */ lw     $t8, 0x28($sp)
/* 1CF0 */ bne    $t6, $v0, .L1D10
/* 1CF4 */ addiu  $t9, $zero, 0x3
/* 1CF8 */ addiu  $t7, $zero, 0x2
/* 1CFC */ sb     $t7, 0x0($t8)
/* 1D00 */ lw     $t0, 0x2C($sp)
/* 1D04 */ addiu  $v0, $zero, 0x1
/* 1D08 */ b      .L1D50
/* 1D0C */ sb     $t9, 0x0($t0)
.L1D10:
/* 1D10 */ lw     $t9, GOT_amSeqGetSong($gp)
/* 1D14 */ addiu  $a0, $zero, 0x3
/* 1D18 */ jalr   $t9
/* 1D1C */ nop
/* 1D20 */ lw     $t1, 0x24($sp)
/* 1D24 */ lw     $gp, 0x18($sp)
/* 1D28 */ lw     $t3, 0x28($sp)
/* 1D2C */ bne    $t1, $v0, .L1D4C
/* 1D30 */ addiu  $t4, $zero, -0x1
/* 1D34 */ addiu  $t2, $zero, 0x3
/* 1D38 */ sb     $t2, 0x0($t3)
/* 1D3C */ lw     $t5, 0x2C($sp)
/* 1D40 */ addiu  $v0, $zero, 0x1
/* 1D44 */ b      .L1D50
/* 1D48 */ sb     $t4, 0x0($t5)
.L1D4C:
/* 1D4C */ or     $v0, $zero, $zero
.L1D50:
/* 1D50 */ lw     $ra, 0x1C($sp)
/* 1D54 */ addiu  $sp, $sp, 0x20
/* 1D58 */ jr     $ra
/* 1D5C */ nop

# Chooses between the two players of a kind.
glabel amSeqChoosePlayer
/* 1D60 */ lui    $gp, 0x0
/* 1D64 */ ori    $gp, $gp, 0x0
/* 1D68 */ nop
/* 1D6C */ sw     $a0, 0x0($sp)
/* 1D70 */ andi   $t6, $a0, 0xFF
/* 1D74 */ sw     $a3, 0xC($sp)
/* 1D78 */ andi   $t7, $a3, 0xFF
/* 1D7C */ or     $a3, $t7, $zero
/* 1D80 */ or     $a0, $t6, $zero
/* 1D84 */ beqz   $a0, .L1DB0
/* 1D88 */ addiu  $v1, $zero, 0x1
/* 1D8C */ beq    $a0, $v1, .L1DF4
/* 1D90 */ addiu  $at, $zero, 0x2
/* 1D94 */ beq    $a0, $at, .L1E14
/* 1D98 */ nop
/* 1D9C */ addiu  $v1, $zero, 0x3
/* 1DA0 */ beq    $a0, $v1, .L1E58
/* 1DA4 */ nop
/* 1DA8 */ b      .L1E7C
/* 1DAC */ addiu  $t5, $zero, -0x1
.L1DB0:
/* 1DB0 */ bnez   $a3, .L1DD0
/* 1DB4 */ nop
/* 1DB8 */ lw     $v0, GOT_data($gp)
/* 1DBC */ addiu  $v1, $zero, 0x1
/* 1DC0 */ addiu  $v0, $v0, %lo(data_0)
/* 1DC4 */ lbu    $t8, 0x0($v0)
/* 1DC8 */ subu   $t9, $v1, $t8
/* 1DCC */ sb     $t9, 0x0($v0)
.L1DD0:
/* 1DD0 */ lw     $v0, GOT_data($gp)
/* 1DD4 */ addiu  $v1, $zero, 0x1
/* 1DD8 */ addiu  $v0, $v0, %lo(data_0)
/* 1DDC */ lbu    $t0, 0x0($v0)
/* 1DE0 */ sb     $t0, 0x0($a1)
/* 1DE4 */ lbu    $t1, 0x0($v0)
/* 1DE8 */ subu   $t2, $v1, $t1
/* 1DEC */ jr     $ra
/* 1DF0 */ sb     $t2, 0x0($a2)
.L1DF4:
/* 1DF4 */ lw     $v0, GOT_data($gp)
/* 1DF8 */ addiu  $t5, $zero, -0x1
/* 1DFC */ addiu  $v0, $v0, %lo(data_0)
/* 1E00 */ lbu    $t3, 0x0($v0)
/* 1E04 */ subu   $t4, $v1, $t3
/* 1E08 */ sb     $t4, 0x0($a1)
/* 1E0C */ jr     $ra
/* 1E10 */ sb     $t5, 0x0($a2)
.L1E14:
/* 1E14 */ bnez   $a3, .L1E30
/* 1E18 */ nop
/* 1E1C */ lw     $v0, GOT_data($gp)
/* 1E20 */ addiu  $v0, $v0, %lo(data_4)
/* 1E24 */ lbu    $t6, 0x0($v0)
/* 1E28 */ subu   $t7, $v1, $t6
/* 1E2C */ sb     $t7, 0x0($v0)
.L1E30:
/* 1E30 */ lw     $v0, GOT_data($gp)
/* 1E34 */ addiu  $v1, $zero, 0x3
/* 1E38 */ addiu  $v0, $v0, %lo(data_4)
/* 1E3C */ lbu    $t8, 0x0($v0)
/* 1E40 */ addiu  $t9, $t8, 0x2
/* 1E44 */ sb     $t9, 0x0($a1)
/* 1E48 */ lbu    $t0, 0x0($v0)
/* 1E4C */ subu   $t1, $v1, $t0
/* 1E50 */ jr     $ra
/* 1E54 */ sb     $t1, 0x0($a2)
.L1E58:
/* 1E58 */ lw     $v0, GOT_data($gp)
/* 1E5C */ addiu  $t4, $zero, -0x1
/* 1E60 */ addiu  $v0, $v0, %lo(data_4)
/* 1E64 */ lbu    $t2, 0x0($v0)
/* 1E68 */ subu   $t3, $v1, $t2
/* 1E6C */ sb     $t3, 0x0($a1)
/* 1E70 */ jr     $ra
/* 1E74 */ sb     $t4, 0x0($a2)
/* 1E78 */ addiu  $t5, $zero, -0x1
.L1E7C:
/* 1E7C */ sb     $t5, 0x0($a1)
/* 1E80 */ sb     $zero, 0x0($a2)
/* 1E84 */ jr     $ra
/* 1E88 */ nop

# Carries out a music action: sequence, volumes, channels, reverb.
glabel amSeqRunAction
/* 1E8C */ lui    $gp, 0x0
/* 1E90 */ ori    $gp, $gp, 0x0
/* 1E94 */ nop
/* 1E98 */ addiu  $sp, $sp, -0x88
/* 1E9C */ sw     $s2, 0x28($sp)
/* 1EA0 */ sll    $s2, $a2, 16
/* 1EA4 */ sra    $t6, $s2, 16
/* 1EA8 */ sw     $s7, 0x3C($sp)
/* 1EAC */ or     $s7, $a0, $zero
/* 1EB0 */ or     $s2, $t6, $zero
/* 1EB4 */ sw     $ra, 0x44($sp)
/* 1EB8 */ sw     $gp, 0x40($sp)
/* 1EBC */ sw     $s6, 0x38($sp)
/* 1EC0 */ sw     $s5, 0x34($sp)
/* 1EC4 */ sw     $s4, 0x30($sp)
/* 1EC8 */ sw     $s3, 0x2C($sp)
/* 1ECC */ sw     $s1, 0x24($sp)
/* 1ED0 */ sw     $s0, 0x20($sp)
/* 1ED4 */ sw     $a1, 0x8C($sp)
/* 1ED8 */ sw     $a2, 0x90($sp)
/* 1EDC */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 1EE0 */ lw     $t7, 0x0($t7)
/* 1EE4 */ lw     $t8, 0x0($t7)
/* 1EE8 */ lw     $t9, 0xA0($t8)  # gDLL_gameplay[39]
/* 1EEC */ jalr   $t9
/* 1EF0 */ nop
/* 1EF4 */ addiu  $t0, $zero, -0x1
/* 1EF8 */ addiu  $t1, $zero, -0x1
/* 1EFC */ sb     $t0, 0x83($sp)
/* 1F00 */ sb     $t1, 0x82($sp)
/* 1F04 */ lbu    $t2, 0x11($s7)
/* 1F08 */ lw     $gp, 0x40($sp)
/* 1F0C */ or     $v1, $v0, $zero
/* 1F10 */ beqz   $t2, .L25E8
/* 1F14 */ addiu  $s0, $sp, 0x83
/* 1F18 */ lbu    $v0, 0x10($s7)
/* 1F1C */ lw     $t9, GOT_text($gp)
/* 1F20 */ addiu  $s1, $sp, 0x82
/* 1F24 */ sll    $t3, $v0, 1
/* 1F28 */ addu   $t4, $v1, $t3
/* 1F2C */ sh     $s2, 0x0($t4)
/* 1F30 */ addiu  $t9, $t9, %lo(amSeqFindPlayer)
/* 1F34 */ lbu    $a1, 0x11($s7)
/* 1F38 */ lbu    $a0, 0x10($s7)
/* 1F3C */ or     $a3, $s1, $zero
/* 1F40 */ jalr   $t9
/* 1F44 */ or     $a2, $s0, $zero
/* 1F48 */ lhu    $v1, 0x1A($s7)
/* 1F4C */ lhu    $t5, 0x16($s7)
/* 1F50 */ lw     $gp, 0x40($sp)
/* 1F54 */ beqz   $v0, .L1F64
/* 1F58 */ and    $s6, $v1, $t5
/* 1F5C */ beqz   $s6, .L22EC
/* 1F60 */ nop
.L1F64:
/* 1F64 */ bnez   $s6, .L1F90
/* 1F68 */ lb     $t6, 0x83($sp)
/* 1F6C */ lw     $t9, GOT_text($gp)
/* 1F70 */ lbu    $a0, 0x10($s7)
/* 1F74 */ or     $a1, $s0, $zero
/* 1F78 */ addiu  $t9, $t9, %lo(amSeqChoosePlayer)
/* 1F7C */ or     $a2, $s1, $zero
/* 1F80 */ jalr   $t9
/* 1F84 */ andi   $a3, $v1, 0xFF
/* 1F88 */ b      .L1FC0
/* 1F8C */ lw     $gp, 0x40($sp)
.L1F90:
/* 1F90 */ addiu  $at, $zero, -0x1
/* 1F94 */ bne    $t6, $at, .L1FB8
/* 1F98 */ or     $a1, $s0, $zero
/* 1F9C */ lw     $t9, GOT_text($gp)
/* 1FA0 */ lbu    $a0, 0x10($s7)
/* 1FA4 */ or     $a2, $s1, $zero
/* 1FA8 */ addiu  $t9, $t9, %lo(amSeqChoosePlayer)
/* 1FAC */ jalr   $t9
/* 1FB0 */ andi   $a3, $v1, 0xFF
/* 1FB4 */ lw     $gp, 0x40($sp)
.L1FB8:
/* 1FB8 */ addiu  $t7, $zero, -0x1
/* 1FBC */ sb     $t7, 0x82($sp)
.L1FC0:
/* 1FC0 */ lw     $v1, GOT_bss($gp)
/* 1FC4 */ lb     $t9, 0x83($sp)
/* 1FC8 */ lbu    $t2, 0x11($s7)
/* 1FCC */ addiu  $v1, $v1, %lo(bss_0)
/* 1FD0 */ lw     $t8, 0x0($v1)
/* 1FD4 */ sll    $t0, $t9, 2
/* 1FD8 */ addiu  $a0, $zero, 0x6
/* 1FDC */ addu   $t1, $t8, $t0
/* 1FE0 */ lw     $s1, 0x0($t1)
/* 1FE4 */ sb     $t2, 0x1FC($s1)
/* 1FE8 */ lbu    $t3, 0x12($s7)
/* 1FEC */ lhu    $t0, 0x206($s1)
/* 1FF0 */ lhu    $t9, 0x204($s1)
/* 1FF4 */ sll    $t4, $t3, 4
/* 1FF8 */ sh     $t4, 0x202($s1)
/* 1FFC */ lbu    $t5, 0x13($s7)
/* 2000 */ lhu    $t2, 0x208($s1)
/* 2004 */ sh     $t5, 0x1FE($s1)
/* 2008 */ lhu    $t7, 0x1A($s7)
/* 200C */ lhu    $t6, 0x18($s7)
/* 2010 */ or     $s6, $t6, $t7
/* 2014 */ not    $v0, $s6
/* 2018 */ and    $t7, $t0, $v0
/* 201C */ and    $t4, $t9, $v0
/* 2020 */ and    $t0, $t2, $v0
/* 2024 */ sh     $t4, 0x204($s1)
/* 2028 */ sh     $t7, 0x206($s1)
/* 202C */ sh     $t0, 0x208($s1)
/* 2030 */ lhu    $t5, 0x16($s7)
/* 2034 */ or     $t6, $t4, $t5
/* 2038 */ sh     $t6, 0x204($s1)
/* 203C */ lhu    $t9, 0x18($s7)
/* 2040 */ ori    $t4, $zero, 0xFFFF
/* 2044 */ or     $t8, $t7, $t9
/* 2048 */ sh     $t8, 0x206($s1)
/* 204C */ lhu    $t1, 0x1A($s7)
/* 2050 */ sh     $t4, 0x200($s1)
/* 2054 */ or     $t2, $t0, $t1
/* 2058 */ sh     $t2, 0x208($s1)
/* 205C */ lhu    $t7, 0x16($s7)
/* 2060 */ lhu    $t5, 0x1A($s7)
/* 2064 */ not    $t9, $t7
/* 2068 */ and    $t6, $t4, $t5
/* 206C */ and    $t8, $t6, $t9
/* 2070 */ sh     $t8, 0x200($s1)
/* 2074 */ lbu    $v0, 0x15($s7)
/* 2078 */ beql   $v0, $zero, .L21F0
/* 207C */ sb     $zero, 0x20A($s1)
/* 2080 */ multu  $v0, $a0
/* 2084 */ lbu    $t0, 0x12($s7)
/* 2088 */ addiu  $t4, $zero, 0x1
/* 208C */ lui    $at, 0x4F00
/* 2090 */ sll    $t1, $t0, 4
/* 2094 */ mtc1   $t1, $f4
/* 2098 */ nop
/* 209C */ cvt.s.w $f6, $f4
/* 20A0 */ mflo   $t2
/* 20A4 */ mtc1   $t2, $f8
/* 20A8 */ nop
/* 20AC */ cvt.s.w $f10, $f8
/* 20B0 */ div.s  $f16, $f6, $f10
/* 20B4 */ cfc1   $t3, $31
/* 20B8 */ ctc1   $t4, $31
/* 20BC */ nop
/* 20C0 */ cvt.w.s $f18, $f16
/* 20C4 */ cfc1   $t4, $31
/* 20C8 */ nop
/* 20CC */ andi   $t4, $t4, 0x78
/* 20D0 */ beql   $t4, $zero, .L2120
/* 20D4 */ mfc1   $t4, $f18
/* 20D8 */ mtc1   $at, $f18
/* 20DC */ addiu  $t4, $zero, 0x1
/* 20E0 */ sub.s  $f18, $f16, $f18
/* 20E4 */ ctc1   $t4, $31
/* 20E8 */ nop
/* 20EC */ cvt.w.s $f18, $f18
/* 20F0 */ cfc1   $t4, $31
/* 20F4 */ nop
/* 20F8 */ andi   $t4, $t4, 0x78
/* 20FC */ bnez   $t4, .L2114
/* 2100 */ nop
/* 2104 */ mfc1   $t4, $f18
/* 2108 */ lui    $at, 0x8000
/* 210C */ b      .L212C
/* 2110 */ or     $t4, $t4, $at
.L2114:
/* 2114 */ b      .L212C
/* 2118 */ addiu  $t4, $zero, -0x1
/* 211C */ mfc1   $t4, $f18
.L2120:
/* 2120 */ nop
/* 2124 */ bltz   $t4, .L2114
/* 2128 */ nop
.L212C:
/* 212C */ sb     $t4, 0x20A($s1)
/* 2130 */ lbu    $t6, 0x15($s7)
/* 2134 */ lbu    $t5, 0x12($s7)
/* 2138 */ ctc1   $t3, $31
/* 213C */ multu  $t6, $a0
/* 2140 */ sll    $t7, $t5, 4
/* 2144 */ mtc1   $t7, $f4
/* 2148 */ addiu  $t0, $zero, 0x1
/* 214C */ lui    $at, 0x4F00
/* 2150 */ cvt.s.w $f8, $f4
/* 2154 */ mflo   $t9
/* 2158 */ mtc1   $t9, $f6
/* 215C */ nop
/* 2160 */ cvt.s.w $f10, $f6
/* 2164 */ div.s  $f16, $f8, $f10
/* 2168 */ cfc1   $t8, $31
/* 216C */ ctc1   $t0, $31
/* 2170 */ nop
/* 2174 */ cvt.w.s $f18, $f16
/* 2178 */ cfc1   $t0, $31
/* 217C */ nop
/* 2180 */ andi   $t0, $t0, 0x78
/* 2184 */ beql   $t0, $zero, .L21D4
/* 2188 */ mfc1   $t0, $f18
/* 218C */ mtc1   $at, $f18
/* 2190 */ addiu  $t0, $zero, 0x1
/* 2194 */ sub.s  $f18, $f16, $f18
/* 2198 */ ctc1   $t0, $31
/* 219C */ nop
/* 21A0 */ cvt.w.s $f18, $f18
/* 21A4 */ cfc1   $t0, $31
/* 21A8 */ nop
/* 21AC */ andi   $t0, $t0, 0x78
/* 21B0 */ bnez   $t0, .L21C8
/* 21B4 */ nop
/* 21B8 */ mfc1   $t0, $f18
/* 21BC */ lui    $at, 0x8000
/* 21C0 */ b      .L21E0
/* 21C4 */ or     $t0, $t0, $at
.L21C8:
/* 21C8 */ b      .L21E0
/* 21CC */ addiu  $t0, $zero, -0x1
/* 21D0 */ mfc1   $t0, $f18
.L21D4:
/* 21D4 */ nop
/* 21D8 */ bltz   $t0, .L21C8
/* 21DC */ nop
.L21E0:
/* 21E0 */ ctc1   $t8, $31
/* 21E4 */ b      .L21F4
/* 21E8 */ sb     $t0, 0x20B($s1)
/* 21EC */ sb     $zero, 0x20A($s1)
.L21F0:
/* 21F0 */ sb     $zero, 0x20B($s1)
.L21F4:
/* 21F4 */ lb     $t1, 0x82($sp)
/* 21F8 */ addiu  $at, $zero, -0x1
/* 21FC */ beql   $t1, $at, .L26A4
/* 2200 */ lb     $v0, 0x83($sp)
/* 2204 */ lw     $t2, 0x0($v1)
/* 2208 */ sll    $t3, $t1, 2
/* 220C */ sll    $t6, $t1, 2
/* 2210 */ addu   $t4, $t2, $t3
/* 2214 */ lw     $t5, 0x0($t4)
/* 2218 */ sll    $t2, $t1, 2
/* 221C */ sb     $zero, 0x18C($t5)
/* 2220 */ lw     $t7, 0x0($v1)
/* 2224 */ addu   $t9, $t7, $t6
/* 2228 */ lw     $t8, 0x0($t9)
/* 222C */ sh     $zero, 0x202($t8)
/* 2230 */ lw     $t0, 0x0($v1)
/* 2234 */ addu   $t3, $t0, $t2
/* 2238 */ lw     $v0, 0x0($t3)
/* 223C */ lbu    $t4, 0x19B($v0)
/* 2240 */ bnel   $t4, $zero, .L26A4
/* 2244 */ lb     $v0, 0x83($sp)
/* 2248 */ lh     $t5, 0x190($v0)
/* 224C */ lui    $at, 0x40C0
/* 2250 */ mtc1   $at, $f8
/* 2254 */ mtc1   $t5, $f4
/* 2258 */ addiu  $t6, $zero, 0x1
/* 225C */ lui    $at, 0x4F00
/* 2260 */ cvt.s.w $f6, $f4
/* 2264 */ div.s  $f10, $f6, $f8
/* 2268 */ cfc1   $t7, $31
/* 226C */ ctc1   $t6, $31
/* 2270 */ nop
/* 2274 */ cvt.w.s $f16, $f10
/* 2278 */ cfc1   $t6, $31
/* 227C */ nop
/* 2280 */ andi   $t6, $t6, 0x78
/* 2284 */ beql   $t6, $zero, .L22D4
/* 2288 */ mfc1   $t6, $f16
/* 228C */ mtc1   $at, $f16
/* 2290 */ addiu  $t6, $zero, 0x1
/* 2294 */ sub.s  $f16, $f10, $f16
/* 2298 */ ctc1   $t6, $31
/* 229C */ nop
/* 22A0 */ cvt.w.s $f16, $f16
/* 22A4 */ cfc1   $t6, $31
/* 22A8 */ nop
/* 22AC */ andi   $t6, $t6, 0x78
/* 22B0 */ bnez   $t6, .L22C8
/* 22B4 */ nop
/* 22B8 */ mfc1   $t6, $f16
/* 22BC */ lui    $at, 0x8000
/* 22C0 */ b      .L22E0
/* 22C4 */ or     $t6, $t6, $at
.L22C8:
/* 22C8 */ b      .L22E0
/* 22CC */ addiu  $t6, $zero, -0x1
/* 22D0 */ mfc1   $t6, $f16
.L22D4:
/* 22D4 */ nop
/* 22D8 */ bltz   $t6, .L22C8
/* 22DC */ nop
.L22E0:
/* 22E0 */ ctc1   $t7, $31
/* 22E4 */ b      .L26A0
/* 22E8 */ sb     $t6, 0x19B($v0)
.L22EC:
/* 22EC */ lw     $v1, GOT_bss($gp)
/* 22F0 */ lb     $t8, 0x83($sp)
/* 22F4 */ lbu    $t2, 0x12($s7)
/* 22F8 */ addiu  $v1, $v1, %lo(bss_0)
/* 22FC */ lw     $t9, 0x0($v1)
/* 2300 */ sll    $t1, $t8, 2
/* 2304 */ sll    $t3, $t2, 4
/* 2308 */ addu   $t0, $t9, $t1
/* 230C */ lw     $s1, 0x0($t0)
/* 2310 */ or     $a0, $zero, $zero
/* 2314 */ sh     $t3, 0x202($s1)
/* 2318 */ lbu    $t4, 0x13($s7)
/* 231C */ lhu    $t9, 0x196($s1)
/* 2320 */ lhu    $t6, 0x194($s1)
/* 2324 */ sh     $t4, 0x1FE($s1)
/* 2328 */ lhu    $t7, 0x1A($s7)
/* 232C */ lhu    $t5, 0x18($s7)
/* 2330 */ lhu    $t0, 0x198($s1)
/* 2334 */ lbu    $a1, 0x38($s1)
/* 2338 */ or     $s6, $t5, $t7
/* 233C */ not    $v0, $s6
/* 2340 */ and    $t7, $t9, $v0
/* 2344 */ and    $t3, $t6, $v0
/* 2348 */ and    $t9, $t0, $v0
/* 234C */ sh     $t3, 0x194($s1)
/* 2350 */ sh     $t7, 0x196($s1)
/* 2354 */ sh     $t9, 0x198($s1)
/* 2358 */ lhu    $t4, 0x16($s7)
/* 235C */ or     $t5, $t3, $t4
/* 2360 */ sh     $t5, 0x194($s1)
/* 2364 */ lhu    $t6, 0x18($s7)
/* 2368 */ addiu  $t3, $sp, 0x64
/* 236C */ or     $t8, $t7, $t6
/* 2370 */ sh     $t8, 0x196($s1)
/* 2374 */ lhu    $t1, 0x1A($s7)
/* 2378 */ or     $t0, $t9, $t1
/* 237C */ lw     $t9, GOT_text($gp)
/* 2380 */ sh     $t0, 0x198($s1)
/* 2384 */ lhu    $t2, 0x16($s7)
/* 2388 */ lhu    $a3, 0x1A($s7)
/* 238C */ lhu    $a2, 0x18($s7)
/* 2390 */ addiu  $t9, $t9, %lo(amSeqSetChannels)
/* 2394 */ sw     $t3, 0x14($sp)
/* 2398 */ jalr   $t9
/* 239C */ sw     $t2, 0x10($sp)
/* 23A0 */ lbu    $v1, 0x38($s1)
/* 23A4 */ lw     $gp, 0x40($sp)
/* 23A8 */ or     $s4, $zero, $zero
/* 23AC */ blez   $v1, .L2474
/* 23B0 */ addiu  $s6, $zero, 0x1
/* 23B4 */ addiu  $s2, $sp, 0x64
.L23B8:
/* 23B8 */ lb     $v0, 0x0($s2)
/* 23BC */ addiu  $at, $zero, -0x3
/* 23C0 */ lb     $t5, 0x8F($sp)
/* 23C4 */ beq    $v0, $at, .L240C
/* 23C8 */ addiu  $s0, $s1, 0x4
/* 23CC */ addiu  $at, $zero, -0x2
/* 23D0 */ beq    $v0, $at, .L245C
/* 23D4 */ addiu  $s0, $s1, 0x4
/* 23D8 */ sll    $t4, $s4, 1
/* 23DC */ addiu  $at, $zero, -0x1
/* 23E0 */ bne    $v0, $at, .L2418
/* 23E4 */ addu   $s5, $s1, $t4
/* 23E8 */ lw     $t9, GOT_n_alCSPSendControl6A($gp)
/* 23EC */ or     $a0, $s0, $zero
/* 23F0 */ andi   $a1, $s4, 0xFF
/* 23F4 */ jalr   $t9
/* 23F8 */ nop
/* 23FC */ lw     $gp, 0x40($sp)
/* 2400 */ sh     $zero, 0x19C($s5)
/* 2404 */ b      .L245C
/* 2408 */ lbu    $v1, 0x38($s1)
.L240C:
/* 240C */ sll    $t7, $s4, 1
/* 2410 */ sb     $t5, 0x0($s2)
/* 2414 */ addu   $s5, $s1, $t7
.L2418:
/* 2418 */ lw     $t9, GOT_n_alCSPSendControl6C($gp)
/* 241C */ andi   $s3, $s4, 0xFF
/* 2420 */ andi   $a1, $s3, 0xFF
/* 2424 */ jalr   $t9
/* 2428 */ or     $a0, $s0, $zero
/* 242C */ lw     $gp, 0x40($sp)
/* 2430 */ or     $a0, $s0, $zero
/* 2434 */ andi   $a1, $s3, 0xFF
/* 2438 */ lw     $t9, GOT_n_alCSPSendChlFade($gp)
/* 243C */ lbu    $a2, 0x0($s2)
/* 2440 */ jalr   $t9
/* 2444 */ nop
/* 2448 */ lb     $t6, 0x0($s2)
/* 244C */ lw     $gp, 0x40($sp)
/* 2450 */ sll    $t8, $t6, 4
/* 2454 */ sh     $t8, 0x19C($s5)
/* 2458 */ lbu    $v1, 0x38($s1)
.L245C:
/* 245C */ addiu  $s4, $s4, 0x1
/* 2460 */ slt    $at, $s4, $v1
/* 2464 */ sll    $t9, $s6, 1
/* 2468 */ or     $s6, $t9, $zero
/* 246C */ bnez   $at, .L23B8
/* 2470 */ addiu  $s2, $s2, 0x1
.L2474:
/* 2474 */ lbu    $v0, 0x15($s7)
/* 2478 */ addiu  $a0, $zero, 0x6
/* 247C */ beql   $v0, $zero, .L25E0
/* 2480 */ sb     $zero, 0x19A($s1)
/* 2484 */ multu  $v0, $a0
/* 2488 */ lh     $t1, 0x190($s1)
/* 248C */ addiu  $t3, $zero, 0x1
/* 2490 */ lui    $at, 0x4F00
/* 2494 */ mtc1   $t1, $f18
/* 2498 */ nop
/* 249C */ cvt.s.w $f0, $f18
/* 24A0 */ mflo   $t0
/* 24A4 */ mtc1   $t0, $f4
/* 24A8 */ nop
/* 24AC */ cvt.s.w $f6, $f4
/* 24B0 */ div.s  $f8, $f0, $f6
/* 24B4 */ cfc1   $t2, $31
/* 24B8 */ ctc1   $t3, $31
/* 24BC */ nop
/* 24C0 */ cvt.w.s $f10, $f8
/* 24C4 */ cfc1   $t3, $31
/* 24C8 */ nop
/* 24CC */ andi   $t3, $t3, 0x78
/* 24D0 */ beql   $t3, $zero, .L2520
/* 24D4 */ mfc1   $t3, $f10
/* 24D8 */ mtc1   $at, $f10
/* 24DC */ addiu  $t3, $zero, 0x1
/* 24E0 */ sub.s  $f10, $f8, $f10
/* 24E4 */ ctc1   $t3, $31
/* 24E8 */ nop
/* 24EC */ cvt.w.s $f10, $f10
/* 24F0 */ cfc1   $t3, $31
/* 24F4 */ nop
/* 24F8 */ andi   $t3, $t3, 0x78
/* 24FC */ bnez   $t3, .L2514
/* 2500 */ nop
/* 2504 */ mfc1   $t3, $f10
/* 2508 */ lui    $at, 0x8000
/* 250C */ b      .L252C
/* 2510 */ or     $t3, $t3, $at
.L2514:
/* 2514 */ b      .L252C
/* 2518 */ addiu  $t3, $zero, -0x1
/* 251C */ mfc1   $t3, $f10
.L2520:
/* 2520 */ nop
/* 2524 */ bltz   $t3, .L2514
/* 2528 */ nop
.L252C:
/* 252C */ sb     $t3, 0x19A($s1)
/* 2530 */ lbu    $t4, 0x15($s7)
/* 2534 */ ctc1   $t2, $31
/* 2538 */ addiu  $t6, $zero, 0x1
/* 253C */ multu  $t4, $a0
/* 2540 */ lui    $at, 0x4F00
/* 2544 */ mflo   $t5
/* 2548 */ mtc1   $t5, $f16
/* 254C */ nop
/* 2550 */ cvt.s.w $f18, $f16
/* 2554 */ div.s  $f4, $f0, $f18
/* 2558 */ cfc1   $t7, $31
/* 255C */ ctc1   $t6, $31
/* 2560 */ nop
/* 2564 */ cvt.w.s $f6, $f4
/* 2568 */ cfc1   $t6, $31
/* 256C */ nop
/* 2570 */ andi   $t6, $t6, 0x78
/* 2574 */ beql   $t6, $zero, .L25C4
/* 2578 */ mfc1   $t6, $f6
/* 257C */ mtc1   $at, $f6
/* 2580 */ addiu  $t6, $zero, 0x1
/* 2584 */ sub.s  $f6, $f4, $f6
/* 2588 */ ctc1   $t6, $31
/* 258C */ nop
/* 2590 */ cvt.w.s $f6, $f6
/* 2594 */ cfc1   $t6, $31
/* 2598 */ nop
/* 259C */ andi   $t6, $t6, 0x78
/* 25A0 */ bnez   $t6, .L25B8
/* 25A4 */ nop
/* 25A8 */ mfc1   $t6, $f6
/* 25AC */ lui    $at, 0x8000
/* 25B0 */ b      .L25D0
/* 25B4 */ or     $t6, $t6, $at
.L25B8:
/* 25B8 */ b      .L25D0
/* 25BC */ addiu  $t6, $zero, -0x1
/* 25C0 */ mfc1   $t6, $f6
.L25C4:
/* 25C4 */ nop
/* 25C8 */ bltz   $t6, .L25B8
/* 25CC */ nop
.L25D0:
/* 25D0 */ ctc1   $t7, $31
/* 25D4 */ b      .L26A0
/* 25D8 */ sb     $t6, 0x19B($s1)
/* 25DC */ sb     $zero, 0x19A($s1)
.L25E0:
/* 25E0 */ b      .L26A0
/* 25E4 */ sb     $zero, 0x19B($s1)
.L25E8:
/* 25E8 */ lbu    $v0, 0x10($s7)
/* 25EC */ addiu  $v1, $zero, 0x1
/* 25F0 */ beqz   $v0, .L2618
/* 25F4 */ nop
/* 25F8 */ beq    $v0, $v1, .L2628
/* 25FC */ addiu  $at, $zero, 0x2
/* 2600 */ beq    $v0, $at, .L263C
/* 2604 */ addiu  $v1, $zero, 0x3
/* 2608 */ beq    $v0, $v1, .L2650
/* 260C */ nop
/* 2610 */ b      .L2660
/* 2614 */ nop
.L2618:
/* 2618 */ lw     $t8, GOT_data($gp)
/* 261C */ lbu    $t8, %lo(data_0)($t8)
/* 2620 */ b      .L2660
/* 2624 */ sb     $t8, 0x83($sp)
.L2628:
/* 2628 */ lw     $t9, GOT_data($gp)
/* 262C */ lbu    $t9, %lo(data_0)($t9)
/* 2630 */ subu   $t1, $v1, $t9
/* 2634 */ b      .L2660
/* 2638 */ sb     $t1, 0x83($sp)
.L263C:
/* 263C */ lw     $t0, GOT_data($gp)
/* 2640 */ lbu    $t0, %lo(data_4)($t0)
/* 2644 */ addiu  $t2, $t0, 0x2
/* 2648 */ b      .L2660
/* 264C */ sb     $t2, 0x83($sp)
.L2650:
/* 2650 */ lw     $t3, GOT_data($gp)
/* 2654 */ lbu    $t3, %lo(data_4)($t3)
/* 2658 */ subu   $t4, $v1, $t3
/* 265C */ sb     $t4, 0x83($sp)
.L2660:
/* 2660 */ lw     $v1, GOT_bss($gp)
/* 2664 */ lb     $t7, 0x83($sp)
/* 2668 */ addiu  $v1, $v1, %lo(bss_0)
/* 266C */ lw     $t5, 0x0($v1)
/* 2670 */ sll    $t6, $t7, 2
/* 2674 */ addu   $t8, $t5, $t6
/* 2678 */ lw     $s1, 0x0($t8)
/* 267C */ lbu    $t9, 0x0($s1)
/* 2680 */ sb     $zero, 0x18C($s1)
/* 2684 */ addiu  $a0, $s1, 0x4
/* 2688 */ andi   $t1, $t9, 0xFFFE
/* 268C */ sb     $t1, 0x0($s1)
/* 2690 */ lw     $t9, GOT_n_alSeqpStop($gp)
/* 2694 */ jalr   $t9
/* 2698 */ nop
/* 269C */ lw     $gp, 0x40($sp)
.L26A0:
/* 26A0 */ lb     $v0, 0x83($sp)
.L26A4:
/* 26A4 */ lw     $ra, 0x44($sp)
/* 26A8 */ lw     $s0, 0x20($sp)
/* 26AC */ lw     $s1, 0x24($sp)
/* 26B0 */ lw     $s2, 0x28($sp)
/* 26B4 */ lw     $s3, 0x2C($sp)
/* 26B8 */ lw     $s4, 0x30($sp)
/* 26BC */ lw     $s5, 0x34($sp)
/* 26C0 */ lw     $s6, 0x38($sp)
/* 26C4 */ lw     $s7, 0x3C($sp)
/* 26C8 */ jr     $ra
/* 26CC */ addiu  $sp, $sp, 0x88

# Compares the distances to all objects with music and starts the right actions.
glabel amSeqUpdateObjects
/* 26D0 */ lui    $gp, 0x0
/* 26D4 */ ori    $gp, $gp, 0x0
/* 26D8 */ nop
/* 26DC */ addiu  $sp, $sp, -0xB0
/* 26E0 */ lw     $v1, GOT_data($gp)
/* 26E4 */ sw     $ra, 0x4C($sp)
/* 26E8 */ sw     $gp, 0x48($sp)
/* 26EC */ sw     $s6, 0x44($sp)
/* 26F0 */ sw     $s5, 0x40($sp)
/* 26F4 */ sw     $s4, 0x3C($sp)
/* 26F8 */ sw     $s3, 0x38($sp)
/* 26FC */ sw     $s2, 0x34($sp)
/* 2700 */ sw     $s1, 0x30($sp)
/* 2704 */ sw     $s0, 0x2C($sp)
/* 2708 */ sdc1   $f24, 0x20($sp)
/* 270C */ sdc1   $f22, 0x18($sp)
/* 2710 */ sdc1   $f20, 0x10($sp)
/* 2714 */ addiu  $v1, $v1, %lo(data_8)
/* 2718 */ lw     $v0, 0x0($v1)
/* 271C */ beql   $v0, $zero, .L275C
/* 2720 */ lwc1   $f20, 0x8C($sp)
/* 2724 */ lhu    $t6, 0xB0($v0)
/* 2728 */ andi   $t7, $t6, 0x40
/* 272C */ beql   $t7, $zero, .L2744
/* 2730 */ lwc1   $f20, 0x18($v0)
/* 2734 */ sw     $zero, 0x0($v1)
/* 2738 */ b      .L2758
/* 273C */ or     $v0, $zero, $zero
/* 2740 */ lwc1   $f20, 0x18($v0)
.L2744:
/* 2744 */ lwc1   $f22, 0x1C($v0)
/* 2748 */ lwc1   $f24, 0x20($v0)
/* 274C */ swc1   $f20, 0x8C($sp)
/* 2750 */ swc1   $f22, 0x88($sp)
/* 2754 */ swc1   $f24, 0x84($sp)
.L2758:
/* 2758 */ lwc1   $f20, 0x8C($sp)
.L275C:
/* 275C */ lwc1   $f22, 0x88($sp)
/* 2760 */ bnez   $v0, .L279C
/* 2764 */ lwc1   $f24, 0x84($sp)
/* 2768 */ lw     $t9, GOT_camGetForSound($gp)
/* 276C */ jalr   $t9
/* 2770 */ nop
/* 2774 */ lw     $gp, 0x48($sp)
/* 2778 */ or     $s0, $v0, $zero
/* 277C */ or     $a0, $v0, $zero
/* 2780 */ lw     $t9, GOT_camCalcWorldPlace($gp)
/* 2784 */ jalr   $t9
/* 2788 */ nop
/* 278C */ lw     $gp, 0x48($sp)
/* 2790 */ lwc1   $f20, 0x44($s0)
/* 2794 */ lwc1   $f22, 0x48($s0)
/* 2798 */ lwc1   $f24, 0x4C($s0)
.L279C:
/* 279C */ addiu  $v0, $sp, 0x78
/* 27A0 */ addiu  $s4, $zero, -0x1
/* 27A4 */ addiu  $v1, $sp, 0x7C
.L27A8:
/* 27A8 */ addiu  $v0, $v0, 0x1
/* 27AC */ sltu   $at, $v0, $v1
/* 27B0 */ bnez   $at, .L27A8
/* 27B4 */ sb     $s4, -0x1($v0)
/* 27B8 */ addiu  $a3, $sp, 0x70
/* 27BC */ addiu  $v0, $sp, 0x64
/* 27C0 */ addiu  $a0, $sp, 0x70
/* 27C4 */ ori    $v1, $zero, 0xFFFF
.L27C8:
/* 27C8 */ addiu  $v0, $v0, 0x4
/* 27CC */ sltu   $at, $v0, $a0
/* 27D0 */ addiu  $a3, $a3, 0x1
/* 27D4 */ sb     $s4, -0x1($a3)
/* 27D8 */ bnez   $at, .L27C8
/* 27DC */ sw     $v1, -0x4($v0)
/* 27E0 */ lw     $s1, GOT_bss($gp)
/* 27E4 */ or     $s0, $zero, $zero
/* 27E8 */ addiu  $s1, $s1, %lo(bss_24)
/* 27EC */ lw     $v1, 0x0($s1)
/* 27F0 */ blez   $v1, .L287C
/* 27F4 */ nop
/* 27F8 */ lw     $s2, GOT_bss($gp)
/* 27FC */ addiu  $s3, $zero, 0x2C
/* 2800 */ addiu  $s2, $s2, %lo(bss_20)
.L2804:
/* 2804 */ multu  $s0, $s3
/* 2808 */ lw     $t8, 0x0($s2)
/* 280C */ mflo   $t0
/* 2810 */ addu   $a3, $t8, $t0
/* 2814 */ lw     $v0, 0x0($a3)
/* 2818 */ lhu    $t9, 0xB0($v0)
/* 281C */ andi   $t1, $t9, 0x40
/* 2820 */ beql   $t1, $zero, .L286C
/* 2824 */ addiu  $s0, $s0, 0x1
/* 2828 */ sw     $zero, 0x0($a3)
/* 282C */ lw     $t2, 0x0($s1)
/* 2830 */ lw     $v0, 0x0($s2)
/* 2834 */ or     $a2, $s3, $zero
/* 2838 */ addiu  $t3, $t2, -0x1
/* 283C */ multu  $t3, $s3
/* 2840 */ sw     $t3, 0x0($s1)
/* 2844 */ lw     $t9, GOT_bcopy($gp)
/* 2848 */ or     $s0, $zero, $zero
/* 284C */ addu   $a1, $t0, $v0
/* 2850 */ mflo   $t5
/* 2854 */ addu   $a0, $t5, $v0
/* 2858 */ jalr   $t9
/* 285C */ nop
/* 2860 */ lw     $gp, 0x48($sp)
/* 2864 */ lw     $v1, 0x0($s1)
/* 2868 */ addiu  $s0, $s0, 0x1
.L286C:
/* 286C */ slt    $at, $s0, $v1
/* 2870 */ bnez   $at, .L2804
/* 2874 */ nop
/* 2878 */ or     $s0, $zero, $zero
.L287C:
/* 287C */ lw     $s2, GOT_bss($gp)
/* 2880 */ addiu  $s3, $zero, 0x2C
/* 2884 */ blez   $v1, .L29BC
/* 2888 */ addiu  $s2, $s2, %lo(bss_20)
/* 288C */ mtc1   $zero, $f16
/* 2890 */ or     $t0, $zero, $zero
/* 2894 */ addiu  $s6, $zero, 0x2
/* 2898 */ addiu  $s5, $sp, 0x64
/* 289C */ lw     $t6, 0x0($s2)
.L28A0:
/* 28A0 */ addu   $a3, $t6, $t0
/* 28A4 */ lh     $t7, 0x26($a3)
/* 28A8 */ sh     $t7, 0x28($a3)
/* 28AC */ lw     $t8, 0x0($s2)
/* 28B0 */ addu   $a3, $t8, $t0
/* 28B4 */ lw     $v0, 0x0($a3)
/* 28B8 */ lw     $v1, 0x4C($v0)
/* 28BC */ beql   $v1, $zero, .L28F8
/* 28C0 */ lwc1   $f10, 0xC($v0)
/* 28C4 */ lh     $t9, 0x0($v1)
/* 28C8 */ addiu  $at, $zero, 0x4B
/* 28CC */ bnel   $t9, $at, .L28F8
/* 28D0 */ lwc1   $f10, 0xC($v0)
/* 28D4 */ lw     $v1, 0xB8($v0)
/* 28D8 */ lwc1   $f4, 0x2C($v1)
/* 28DC */ lwc1   $f6, 0x30($v1)
/* 28E0 */ lwc1   $f8, 0x34($v1)
/* 28E4 */ sub.s  $f0, $f4, $f20
/* 28E8 */ sub.s  $f2, $f6, $f22
/* 28EC */ b      .L290C
/* 28F0 */ sub.s  $f14, $f8, $f24
/* 28F4 */ lwc1   $f10, 0xC($v0)
.L28F8:
/* 28F8 */ lwc1   $f18, 0x10($v0)
/* 28FC */ lwc1   $f4, 0x14($v0)
/* 2900 */ sub.s  $f0, $f10, $f20
/* 2904 */ sub.s  $f2, $f18, $f22
/* 2908 */ sub.s  $f14, $f4, $f24
.L290C:
/* 290C */ lbu    $v0, 0x7($a3)
/* 2910 */ addiu  $at, $zero, 0x1
/* 2914 */ bne    $v0, $at, .L2924
/* 2918 */ nop
/* 291C */ b      .L2934
/* 2920 */ mov.s  $f2, $f16
.L2924:
/* 2924 */ bne    $s6, $v0, .L2934
/* 2928 */ nop
/* 292C */ mov.s  $f14, $f16
/* 2930 */ mov.s  $f0, $f16
.L2934:
/* 2934 */ mul.s  $f6, $f0, $f0
/* 2938 */ lw     $t9, GOT_sqrtf($gp)
/* 293C */ sw     $t0, 0x5C($sp)
/* 2940 */ mul.s  $f8, $f2, $f2
/* 2944 */ add.s  $f10, $f6, $f8
/* 2948 */ mul.s  $f18, $f14, $f14
/* 294C */ jalr   $t9
/* 2950 */ add.s  $f12, $f10, $f18
/* 2954 */ lw     $t0, 0x5C($sp)
/* 2958 */ lw     $t1, 0x0($s2)
/* 295C */ trunc.w.s $f4, $f0
/* 2960 */ mtc1   $zero, $f16
/* 2964 */ addu   $a3, $t1, $t0
/* 2968 */ lb     $v1, 0x14($a3)
/* 296C */ mfc1   $v0, $f4
/* 2970 */ addiu  $t5, $sp, 0x70
/* 2974 */ sll    $t3, $v1, 2
/* 2978 */ addu   $a0, $s5, $t3
/* 297C */ lw     $t4, 0x0($a0)
/* 2980 */ lw     $gp, 0x48($sp)
/* 2984 */ addu   $t6, $v1, $t5
/* 2988 */ slt    $at, $v0, $t4
/* 298C */ beql   $at, $zero, .L29A0
/* 2990 */ sh     $v0, 0x26($a3)
/* 2994 */ sb     $s0, 0x0($t6)
/* 2998 */ sw     $v0, 0x0($a0)
/* 299C */ sh     $v0, 0x26($a3)
.L29A0:
/* 29A0 */ lw     $t7, 0x0($s1)
/* 29A4 */ addiu  $s0, $s0, 0x1
/* 29A8 */ addiu  $t0, $t0, 0x2C
/* 29AC */ slt    $at, $s0, $t7
/* 29B0 */ bnel   $at, $zero, .L28A0
/* 29B4 */ lw     $t6, 0x0($s2)
/* 29B8 */ or     $s0, $zero, $zero
.L29BC:
/* 29BC */ lui    $at, 0x42FE
/* 29C0 */ mtc1   $at, $f12
/* 29C4 */ addiu  $s5, $sp, 0x64
/* 29C8 */ addiu  $s6, $zero, 0x2
/* 29CC */ addiu  $a3, $sp, 0x70
/* 29D0 */ addiu  $s1, $zero, 0x3
.L29D4:
/* 29D4 */ lb     $a1, 0x0($a3)
/* 29D8 */ sll    $a2, $s4, 16
/* 29DC */ beql   $s4, $a1, .L2AA4
/* 29E0 */ addiu  $s0, $s0, 0x1
/* 29E4 */ multu  $a1, $s3
/* 29E8 */ lw     $t9, 0x0($s2)
/* 29EC */ sll    $t1, $s0, 2
/* 29F0 */ addu   $t2, $s5, $t1
/* 29F4 */ lw     $v0, 0x0($t2)
/* 29F8 */ mflo   $t8
/* 29FC */ addu   $a0, $t8, $t9
/* 2A00 */ lhu    $v1, 0x8($a0)
/* 2A04 */ addiu  $a0, $a0, 0x4
/* 2A08 */ slt    $at, $v0, $v1
/* 2A0C */ beql   $at, $zero, .L2A20
/* 2A10 */ lhu    $a1, 0x6($a0)
/* 2A14 */ b      .L2A68
/* 2A18 */ mov.s  $f2, $f12
/* 2A1C */ lhu    $a1, 0x6($a0)
.L2A20:
/* 2A20 */ subu   $t3, $v0, $v1
/* 2A24 */ slt    $at, $a1, $v0
/* 2A28 */ bnez   $at, .L2AA0
/* 2A2C */ subu   $t4, $a1, $v1
/* 2A30 */ mtc1   $t3, $f6
/* 2A34 */ mtc1   $t4, $f8
/* 2A38 */ lbu    $t5, 0x2($a0)
/* 2A3C */ cvt.s.w $f0, $f6
/* 2A40 */ lui    $at, 0x3F80
/* 2A44 */ mtc1   $at, $f18
/* 2A48 */ cvt.s.w $f10, $f8
/* 2A4C */ bne    $s6, $t5, .L2A5C
/* 2A50 */ div.s  $f0, $f0, $f10
/* 2A54 */ mul.s  $f0, $f0, $f0
/* 2A58 */ nop
.L2A5C:
/* 2A5C */ sub.s  $f0, $f18, $f0
/* 2A60 */ mul.s  $f2, $f12, $f0
/* 2A64 */ nop
.L2A68:
/* 2A68 */ trunc.w.s $f4, $f2
/* 2A6C */ sra    $t9, $a2, 16
/* 2A70 */ or     $a2, $t9, $zero
/* 2A74 */ lw     $t9, GOT_text($gp)
/* 2A78 */ mfc1   $a1, $f4
/* 2A7C */ sw     $a3, 0x60($sp)
/* 2A80 */ addiu  $t9, $t9, %lo(amSeqRunAction)
/* 2A84 */ sll    $t7, $a1, 24
/* 2A88 */ jalr   $t9
/* 2A8C */ sra    $a1, $t7, 24
/* 2A90 */ lui    $at, 0x42FE
/* 2A94 */ mtc1   $at, $f12
/* 2A98 */ lw     $gp, 0x48($sp)
/* 2A9C */ lw     $a3, 0x60($sp)
.L2AA0:
/* 2AA0 */ addiu  $s0, $s0, 0x1
.L2AA4:
/* 2AA4 */ bne    $s0, $s1, .L29D4
/* 2AA8 */ addiu  $a3, $a3, 0x1
/* 2AAC */ lw     $ra, 0x4C($sp)
/* 2AB0 */ ldc1   $f20, 0x10($sp)
/* 2AB4 */ ldc1   $f22, 0x18($sp)
/* 2AB8 */ ldc1   $f24, 0x20($sp)
/* 2ABC */ lw     $s0, 0x2C($sp)
/* 2AC0 */ lw     $s1, 0x30($sp)
/* 2AC4 */ lw     $s2, 0x34($sp)
/* 2AC8 */ lw     $s3, 0x38($sp)
/* 2ACC */ lw     $s4, 0x3C($sp)
/* 2AD0 */ lw     $s5, 0x40($sp)
/* 2AD4 */ lw     $s6, 0x44($sp)
/* 2AD8 */ jr     $ra
/* 2ADC */ addiu  $sp, $sp, 0xB0

# Volume of each channel from three bit masks.
glabel amSeqSetChannels
/* 2AE0 */ addiu  $sp, $sp, -0x10
/* 2AE4 */ sw     $s0, 0x4($sp)
/* 2AE8 */ sw     $a1, 0x14($sp)
/* 2AEC */ sw     $a2, 0x18($sp)
/* 2AF0 */ sw     $a3, 0x1C($sp)
/* 2AF4 */ andi   $t6, $a1, 0xFF
/* 2AF8 */ andi   $t7, $a2, 0xFFFF
/* 2AFC */ andi   $t8, $a3, 0xFFFF
/* 2B00 */ or     $a3, $t8, $zero
/* 2B04 */ or     $a2, $t7, $zero
/* 2B08 */ or     $a1, $t6, $zero
/* 2B0C */ andi   $s0, $a0, 0xFF
/* 2B10 */ sw     $s2, 0xC($sp)
/* 2B14 */ sw     $s1, 0x8($sp)
/* 2B18 */ sw     $a0, 0x10($sp)
/* 2B1C */ or     $v0, $zero, $zero
/* 2B20 */ addiu  $v1, $zero, 0x1
/* 2B24 */ blez   $a1, .L2C30
/* 2B28 */ or     $t0, $a1, $zero
/* 2B2C */ or     $a1, $a3, $zero
/* 2B30 */ or     $t1, $a2, $a3
/* 2B34 */ lw     $a3, 0x24($sp)
/* 2B38 */ or     $a0, $a2, $zero
/* 2B3C */ addiu  $s2, $zero, -0x1
/* 2B40 */ addiu  $s1, $zero, -0x2
/* 2B44 */ addiu  $t5, $zero, -0x3
/* 2B48 */ addiu  $t4, $zero, 0x7F
/* 2B4C */ lhu    $t2, 0x22($sp)
.L2B50:
/* 2B50 */ and    $t9, $t1, $v1
/* 2B54 */ bnez   $t9, .L2B78
/* 2B58 */ or     $a2, $v1, $zero
/* 2B5C */ beqz   $s0, .L2B70
/* 2B60 */ addu   $v1, $a3, $v0
/* 2B64 */ addu   $v1, $a3, $v0
/* 2B68 */ b      .L2C08
/* 2B6C */ sb     $t4, 0x0($v1)
.L2B70:
/* 2B70 */ b      .L2C08
/* 2B74 */ sb     $s1, 0x0($v1)
.L2B78:
/* 2B78 */ and    $v1, $a0, $a2
/* 2B7C */ beqz   $v1, .L2BA8
/* 2B80 */ and    $t6, $a1, $a2
/* 2B84 */ beql   $t6, $zero, .L2BAC
/* 2B88 */ and    $t7, $a1, $a2
/* 2B8C */ beqz   $s0, .L2BA0
/* 2B90 */ addu   $v1, $a3, $v0
/* 2B94 */ addu   $v1, $a3, $v0
/* 2B98 */ b      .L2C08
/* 2B9C */ sb     $zero, 0x0($v1)
.L2BA0:
/* 2BA0 */ b      .L2C08
/* 2BA4 */ sb     $t5, 0x0($v1)
.L2BA8:
/* 2BA8 */ and    $t7, $a1, $a2
.L2BAC:
/* 2BAC */ beqz   $t7, .L2BD0
/* 2BB0 */ and    $t8, $t2, $a2
/* 2BB4 */ beqz   $t8, .L2BC8
/* 2BB8 */ addu   $v1, $a3, $v0
/* 2BBC */ addu   $v1, $a3, $v0
/* 2BC0 */ b      .L2C08
/* 2BC4 */ sb     $t4, 0x0($v1)
.L2BC8:
/* 2BC8 */ b      .L2C08
/* 2BCC */ sb     $s2, 0x0($v1)
.L2BD0:
/* 2BD0 */ beql   $v1, $zero, .L2C04
/* 2BD4 */ addu   $v1, $a3, $v0
/* 2BD8 */ and    $t9, $t2, $a2
/* 2BDC */ beqz   $t9, .L2BF8
/* 2BE0 */ addu   $v1, $a3, $v0
/* 2BE4 */ beqz   $s0, .L2BF8
/* 2BE8 */ nop
/* 2BEC */ addu   $v1, $a3, $v0
/* 2BF0 */ b      .L2C08
/* 2BF4 */ sb     $zero, 0x0($v1)
.L2BF8:
/* 2BF8 */ b      .L2C08
/* 2BFC */ sb     $s1, 0x0($v1)
/* 2C00 */ addu   $v1, $a3, $v0
.L2C04:
/* 2C04 */ sb     $s1, 0x0($v1)
.L2C08:
/* 2C08 */ lb     $t3, 0x0($v1)
/* 2C0C */ addiu  $v0, $v0, 0x1
/* 2C10 */ andi   $t6, $v0, 0xFFFF
/* 2C14 */ beq    $t3, $t5, .L2C1C
/* 2C18 */ or     $v0, $t6, $zero
.L2C1C:
/* 2C1C */ sll    $v1, $a2, 1
/* 2C20 */ andi   $t7, $v1, 0xFFFF
/* 2C24 */ slt    $at, $t6, $t0
/* 2C28 */ bnez   $at, .L2B50
/* 2C2C */ or     $v1, $t7, $zero
.L2C30:
/* 2C30 */ lw     $s0, 0x4($sp)
/* 2C34 */ lw     $s1, 0x8($sp)
/* 2C38 */ lw     $s2, 0xC($sp)
/* 2C3C */ jr     $ra
/* 2C40 */ addiu  $sp, $sp, 0x10

# libultra: start of a tremolo or vibrato oscillator.
glabel amSeqInitOscillator
/* 2C44 */ lui    $gp, 0x0
/* 2C48 */ ori    $gp, $gp, 0x0
/* 2C4C */ nop
/* 2C50 */ addiu  $sp, $sp, -0x38
/* 2C54 */ sw     $a2, 0x40($sp)
/* 2C58 */ sw     $a3, 0x44($sp)
/* 2C5C */ andi   $t6, $a2, 0xFF
/* 2C60 */ andi   $t7, $a3, 0xFF
/* 2C64 */ or     $a3, $t7, $zero
/* 2C68 */ or     $a2, $t6, $zero
/* 2C6C */ sw     $ra, 0x1C($sp)
/* 2C70 */ sw     $gp, 0x18($sp)
/* 2C74 */ sw     $a0, 0x38($sp)
/* 2C78 */ sw     $a1, 0x3C($sp)
/* 2C7C */ slti   $at, $a3, 0x64
/* 2C80 */ bnez   $at, .L2C8C
/* 2C84 */ lbu    $t0, 0x4F($sp)
/* 2C88 */ addiu  $a3, $zero, 0x63
.L2C8C:
/* 2C8C */ slti   $at, $t0, 0x80
/* 2C90 */ bnez   $at, .L2C9C
/* 2C94 */ lbu    $v1, 0x53($sp)
/* 2C98 */ addiu  $t0, $zero, 0x7F
.L2C9C:
/* 2C9C */ slti   $at, $v1, 0x80
/* 2CA0 */ bnez   $at, .L2CAC
/* 2CA4 */ sll    $t4, $a3, 2
/* 2CA8 */ addiu  $v1, $zero, 0x7F
.L2CAC:
/* 2CAC */ lw     $a0, GOT_bss($gp)
/* 2CB0 */ lui    $at, 0x3F80
/* 2CB4 */ lw     $a0, %lo(bss_14)($a0)
/* 2CB8 */ bnez   $a0, .L2CC8
/* 2CBC */ nop
/* 2CC0 */ b      .L3028
/* 2CC4 */ or     $v0, $zero, $zero
.L2CC8:
/* 2CC8 */ bnez   $v1, .L2CE8
/* 2CCC */ or     $v0, $a0, $zero
/* 2CD0 */ mtc1   $zero, $f12
/* 2CD4 */ lui    $at, 0x3F80
/* 2CD8 */ mtc1   $at, $f18
/* 2CDC */ swc1   $f12, 0x1C($a0)
/* 2CE0 */ b      .L2D24
/* 2CE4 */ swc1   $f18, 0x18($a0)
.L2CE8:
/* 2CE8 */ mtc1   $zero, $f12
/* 2CEC */ lw     $t9, GOT_D_800967A0($gp)
/* 2CF0 */ sll    $t8, $v1, 2
/* 2CF4 */ swc1   $f12, 0x18($v0)
/* 2CF8 */ addu   $t1, $t8, $t9
/* 2CFC */ lw     $t2, 0x0($t1)
/* 2D00 */ mtc1   $at, $f6
/* 2D04 */ addiu  $at, $zero, 0x3E80
/* 2D08 */ div    $zero, $t2, $at
/* 2D0C */ mflo   $t3
/* 2D10 */ mtc1   $t3, $f8
/* 2D14 */ nop
/* 2D18 */ cvt.s.w $f10, $f8
/* 2D1C */ div.s  $f16, $f6, $f10
/* 2D20 */ swc1   $f16, 0x1C($v0)
.L2D24:
/* 2D24 */ lw     $t5, GOT_D_8009699C($gp)
/* 2D28 */ lw     $at, GOT_ro($gp)
/* 2D2C */ sb     $a2, 0x4($v0)
/* 2D30 */ sh     $zero, 0x14($v0)
/* 2D34 */ addu   $a1, $t4, $t5
/* 2D38 */ lwc1   $f4, 0x0($a1)
/* 2D3C */ lwc1   $f18, %lo(ro_554)($at)
/* 2D40 */ lui    $at, 0x467A
/* 2D44 */ mtc1   $at, $f6
/* 2D48 */ div.s  $f8, $f18, $f4
/* 2D4C */ addiu  $t7, $zero, 0x1
/* 2D50 */ lui    $at, 0x4F00
/* 2D54 */ addiu  $t8, $zero, 0x3E80
/* 2D58 */ or     $v1, $a2, $zero
/* 2D5C */ andi   $t1, $a2, 0x80
/* 2D60 */ addiu  $a0, $zero, 0x1
/* 2D64 */ div.s  $f10, $f8, $f6
/* 2D68 */ cfc1   $t6, $31
/* 2D6C */ ctc1   $t7, $31
/* 2D70 */ nop
/* 2D74 */ cvt.w.s $f16, $f10
/* 2D78 */ cfc1   $t7, $31
/* 2D7C */ nop
/* 2D80 */ andi   $t7, $t7, 0x78
/* 2D84 */ beql   $t7, $zero, .L2DD4
/* 2D88 */ mfc1   $t7, $f16
/* 2D8C */ mtc1   $at, $f16
/* 2D90 */ addiu  $t7, $zero, 0x1
/* 2D94 */ sub.s  $f16, $f10, $f16
/* 2D98 */ ctc1   $t7, $31
/* 2D9C */ nop
/* 2DA0 */ cvt.w.s $f16, $f16
/* 2DA4 */ cfc1   $t7, $31
/* 2DA8 */ nop
/* 2DAC */ andi   $t7, $t7, 0x78
/* 2DB0 */ bnez   $t7, .L2DC8
/* 2DB4 */ nop
/* 2DB8 */ mfc1   $t7, $f16
/* 2DBC */ lui    $at, 0x8000
/* 2DC0 */ b      .L2DE0
/* 2DC4 */ or     $t7, $t7, $at
.L2DC8:
/* 2DC8 */ b      .L2DE0
/* 2DCC */ addiu  $t7, $zero, -0x1
/* 2DD0 */ mfc1   $t7, $f16
.L2DD4:
/* 2DD4 */ nop
/* 2DD8 */ bltz   $t7, .L2DC8
/* 2DDC */ nop
.L2DE0:
/* 2DE0 */ sh     $t7, 0x16($v0)
/* 2DE4 */ sw     $t8, 0x8($v0)
/* 2DE8 */ lbu    $t9, 0x4B($sp)
/* 2DEC */ ctc1   $t6, $31
/* 2DF0 */ lui    $at, 0x4F80
/* 2DF4 */ mtc1   $t9, $f18
/* 2DF8 */ bgez   $t9, .L2E0C
/* 2DFC */ cvt.s.w $f0, $f18
/* 2E00 */ mtc1   $at, $f4
/* 2E04 */ nop
/* 2E08 */ add.s  $f0, $f0, $f4
.L2E0C:
/* 2E0C */ beqz   $t1, .L2ECC
/* 2E10 */ mov.s  $f2, $f0
/* 2E14 */ cfc1   $t2, $31
/* 2E18 */ ctc1   $a0, $31
/* 2E1C */ lui    $at, 0x4F00
/* 2E20 */ cvt.w.s $f8, $f0
/* 2E24 */ cfc1   $a0, $31
/* 2E28 */ nop
/* 2E2C */ andi   $a0, $a0, 0x78
/* 2E30 */ beql   $a0, $zero, .L2E80
/* 2E34 */ mfc1   $a0, $f8
/* 2E38 */ mtc1   $at, $f8
/* 2E3C */ addiu  $a0, $zero, 0x1
/* 2E40 */ sub.s  $f8, $f0, $f8
/* 2E44 */ ctc1   $a0, $31
/* 2E48 */ nop
/* 2E4C */ cvt.w.s $f8, $f8
/* 2E50 */ cfc1   $a0, $31
/* 2E54 */ nop
/* 2E58 */ andi   $a0, $a0, 0x78
/* 2E5C */ bnez   $a0, .L2E74
/* 2E60 */ nop
/* 2E64 */ mfc1   $a0, $f8
/* 2E68 */ lui    $at, 0x8000
/* 2E6C */ b      .L2E8C
/* 2E70 */ or     $a0, $a0, $at
.L2E74:
/* 2E74 */ b      .L2E8C
/* 2E78 */ addiu  $a0, $zero, -0x1
/* 2E7C */ mfc1   $a0, $f8
.L2E80:
/* 2E80 */ nop
/* 2E84 */ bltz   $a0, .L2E74
/* 2E88 */ nop
.L2E8C:
/* 2E8C */ lw     $t9, GOT_amDepthToCents($gp)
/* 2E90 */ ctc1   $t2, $31
/* 2E94 */ andi   $t3, $a0, 0xFF
/* 2E98 */ or     $a0, $t3, $zero
/* 2E9C */ sw     $v0, 0x34($sp)
/* 2EA0 */ sw     $v1, 0x24($sp)
/* 2EA4 */ sw     $a1, 0x2C($sp)
/* 2EA8 */ jalr   $t9
/* 2EAC */ sb     $t0, 0x4F($sp)
/* 2EB0 */ mtc1   $zero, $f12
/* 2EB4 */ lw     $gp, 0x18($sp)
/* 2EB8 */ lw     $v0, 0x34($sp)
/* 2EBC */ lw     $v1, 0x24($sp)
/* 2EC0 */ lw     $a1, 0x2C($sp)
/* 2EC4 */ lbu    $t0, 0x4F($sp)
/* 2EC8 */ mov.s  $f2, $f0
.L2ECC:
/* 2ECC */ or     $a2, $v1, $zero
/* 2ED0 */ addiu  $a0, $zero, -0x81
/* 2ED4 */ andi   $v1, $a2, 0x7F
/* 2ED8 */ and    $t5, $v1, $a0
/* 2EDC */ addiu  $t6, $t5, -0x2
/* 2EE0 */ sltiu  $at, $t6, 0xC
/* 2EE4 */ beqz   $at, .L2F88
/* 2EE8 */ or     $a2, $v1, $zero
/* 2EEC */ lw     $at, GOT_ro($gp)
/* 2EF0 */ sll    $t6, $t6, 2
/* 2EF4 */ addu   $at, $at, $t6
/* 2EF8 */ lw     $t6, %lo(jtbl_558)($at)
/* 2EFC */ addu   $t6, $t6, $gp
/* 2F00 */ jr     $t6
/* 2F04 */ nop
.L2F08:
/* 2F08 */ addiu  $at, $zero, 0x2
/* 2F0C */ bne    $v1, $at, .L2F20
/* 2F10 */ swc1   $f2, 0xC($v0)
/* 2F14 */ neg.s  $f6, $f2
/* 2F18 */ b      .L2F24
/* 2F1C */ swc1   $f6, 0x10($v0)
.L2F20:
/* 2F20 */ swc1   $f12, 0x10($v0)
.L2F24:
/* 2F24 */ lw     $at, GOT_ro($gp)
/* 2F28 */ lwc1   $f16, 0x0($a1)
/* 2F2C */ lwc1   $f10, %lo(ro_588)($at)
/* 2F30 */ div.s  $f18, $f10, $f16
/* 2F34 */ trunc.w.s $f4, $f18
/* 2F38 */ mfc1   $t8, $f4
/* 2F3C */ b      .L2F90
/* 2F40 */ sw     $t8, 0x8($v0)
.L2F44:
/* 2F44 */ swc1   $f12, 0x10($v0)
/* 2F48 */ b      .L2F90
/* 2F4C */ swc1   $f2, 0xC($v0)
.L2F50:
/* 2F50 */ lui    $at, 0x3F00
/* 2F54 */ mtc1   $at, $f8
/* 2F58 */ nop
/* 2F5C */ mul.s  $f0, $f2, $f8
/* 2F60 */ swc1   $f0, 0x10($v0)
/* 2F64 */ b      .L2F90
/* 2F68 */ swc1   $f0, 0xC($v0)
.L2F6C:
/* 2F6C */ lui    $at, 0x4000
/* 2F70 */ mtc1   $at, $f10
/* 2F74 */ neg.s  $f6, $f2
/* 2F78 */ mul.s  $f16, $f2, $f10
/* 2F7C */ swc1   $f6, 0x10($v0)
/* 2F80 */ b      .L2F90
/* 2F84 */ swc1   $f16, 0xC($v0)
.L2F88:
/* 2F88 */ b      .L3028
/* 2F8C */ or     $v0, $zero, $zero
.L2F90:
/* 2F90 */ lbu    $t9, 0x4($v0)
/* 2F94 */ lui    $at, 0x42FE
/* 2F98 */ andi   $t1, $t9, 0x80
/* 2F9C */ beql   $t1, $zero, .L2FE0
/* 2FA0 */ lwc1   $f8, 0x10($v0)
/* 2FA4 */ lwc1   $f18, 0x10($v0)
/* 2FA8 */ lw     $t9, GOT_alCents2Ratio($gp)
/* 2FAC */ sb     $t0, 0x4F($sp)
/* 2FB0 */ trunc.w.s $f4, $f18
/* 2FB4 */ sw     $v0, 0x34($sp)
/* 2FB8 */ mfc1   $a0, $f4
/* 2FBC */ jalr   $t9
/* 2FC0 */ nop
/* 2FC4 */ lw     $t3, 0x3C($sp)
/* 2FC8 */ lw     $gp, 0x18($sp)
/* 2FCC */ lw     $v0, 0x34($sp)
/* 2FD0 */ lbu    $t0, 0x4F($sp)
/* 2FD4 */ b      .L2FF0
/* 2FD8 */ swc1   $f0, 0x0($t3)
/* 2FDC */ lwc1   $f8, 0x10($v0)
.L2FE0:
/* 2FE0 */ mtc1   $at, $f6
/* 2FE4 */ lw     $t4, 0x3C($sp)
/* 2FE8 */ add.s  $f10, $f8, $f6
/* 2FEC */ swc1   $f10, 0x0($t4)
.L2FF0:
/* 2FF0 */ lw     $t5, 0x38($sp)
/* 2FF4 */ lw     $t6, GOT_bss($gp)
/* 2FF8 */ lw     $at, GOT_bss($gp)
/* 2FFC */ sw     $v0, 0x0($t5)
/* 3000 */ lw     $t6, %lo(bss_14)($t6)
/* 3004 */ addiu  $v0, $zero, 0x3E80
/* 3008 */ lw     $t7, 0x0($t6)
/* 300C */ beqz   $t0, .L3028
/* 3010 */ sw     $t7, %lo(bss_14)($at)
/* 3014 */ lw     $t9, GOT_D_800967A0($gp)
/* 3018 */ sll    $t8, $t0, 2
/* 301C */ addu   $t1, $t8, $t9
/* 3020 */ b      .L3028
/* 3024 */ lw     $v0, 0x0($t1)
.L3028:
/* 3028 */ lw     $ra, 0x1C($sp)
/* 302C */ addiu  $sp, $sp, 0x38
/* 3030 */ jr     $ra
/* 3034 */ nop

# libultra: next value of a tremolo or vibrato oscillator.
glabel amSeqUpdateOscillator
/* 3038 */ lui    $gp, 0x0
/* 303C */ ori    $gp, $gp, 0x0
/* 3040 */ nop
/* 3044 */ addiu  $sp, $sp, -0x30
/* 3048 */ sw     $ra, 0x1C($sp)
/* 304C */ sw     $gp, 0x18($sp)
/* 3050 */ sw     $a1, 0x34($sp)
/* 3054 */ or     $a2, $a0, $zero
/* 3058 */ lbu    $t6, 0x4($a2)
/* 305C */ addiu  $at, $zero, -0x81
/* 3060 */ and    $t7, $t6, $at
/* 3064 */ slti   $at, $t7, 0x6
/* 3068 */ bnel   $at, $zero, .L30DC
/* 306C */ lwc1   $f0, 0x1C($a2)
/* 3070 */ lhu    $t8, 0x14($a2)
/* 3074 */ lhu    $v1, 0x16($a2)
/* 3078 */ addiu  $t9, $t8, 0x1
/* 307C */ andi   $v0, $t9, 0xFFFF
/* 3080 */ slt    $at, $v0, $v1
/* 3084 */ bnez   $at, .L3098
/* 3088 */ sh     $t9, 0x14($a2)
/* 308C */ sh     $zero, 0x14($a2)
/* 3090 */ andi   $v0, $zero, 0xFFFF
/* 3094 */ lhu    $v1, 0x16($a2)
.L3098:
/* 3098 */ mtc1   $v0, $f4
/* 309C */ mtc1   $v1, $f10
/* 30A0 */ bgez   $v0, .L30B8
/* 30A4 */ cvt.s.w $f6, $f4
/* 30A8 */ lui    $at, 0x4F80
/* 30AC */ mtc1   $at, $f8
/* 30B0 */ nop
/* 30B4 */ add.s  $f6, $f6, $f8
.L30B8:
/* 30B8 */ bgez   $v1, .L30D0
/* 30BC */ cvt.s.w $f18, $f10
/* 30C0 */ lui    $at, 0x4F80
/* 30C4 */ mtc1   $at, $f4
/* 30C8 */ nop
/* 30CC */ add.s  $f18, $f18, $f4
.L30D0:
/* 30D0 */ div.s  $f2, $f6, $f18
/* 30D4 */ swc1   $f2, 0x28($sp)
/* 30D8 */ lwc1   $f0, 0x1C($a2)
.L30DC:
/* 30DC */ mtc1   $zero, $f8
/* 30E0 */ lwc1   $f2, 0x28($sp)
/* 30E4 */ c.eq.s $f8, $f0
/* 30E8 */ nop
/* 30EC */ bc1tl  .L312C
/* 30F0 */ lui    $at, 0x3F80
/* 30F4 */ lwc1   $f10, 0x18($a2)
/* 30F8 */ lui    $at, 0x3F80
/* 30FC */ mtc1   $at, $f14
/* 3100 */ add.s  $f4, $f10, $f0
/* 3104 */ swc1   $f4, 0x18($a2)
/* 3108 */ lwc1   $f6, 0x18($a2)
/* 310C */ c.le.s $f14, $f6
/* 3110 */ nop
/* 3114 */ bc1fl  .L312C
/* 3118 */ lui    $at, 0x3F80
/* 311C */ mtc1   $zero, $f18
/* 3120 */ swc1   $f14, 0x18($a2)
/* 3124 */ swc1   $f18, 0x1C($a2)
/* 3128 */ lui    $at, 0x3F80
.L312C:
/* 312C */ mtc1   $at, $f14
/* 3130 */ lwc1   $f0, 0x18($a2)
/* 3134 */ lbu    $v0, 0x4($a2)
/* 3138 */ addiu  $at, $zero, -0x81
/* 313C */ c.eq.s $f14, $f0
/* 3140 */ and    $v1, $v0, $at
/* 3144 */ addiu  $t0, $v1, -0x2
/* 3148 */ lwc1   $f12, 0xC($a2)
/* 314C */ bc1t   .L315C
/* 3150 */ sltiu  $at, $t0, 0xC
/* 3154 */ mul.s  $f12, $f12, $f0
/* 3158 */ nop
.L315C:
/* 315C */ beql   $at, $zero, .L33DC
/* 3160 */ andi   $t0, $v0, 0x80
/* 3164 */ lw     $at, GOT_ro($gp)
/* 3168 */ sll    $t0, $t0, 2
/* 316C */ addu   $at, $at, $t0
/* 3170 */ lw     $t0, %lo(jtbl_58C)($at)
/* 3174 */ addu   $t0, $t0, $gp
/* 3178 */ jr     $t0
/* 317C */ nop
.L3180:
/* 3180 */ lhu    $v1, 0x14($a2)
/* 3184 */ beqz   $v1, .L3194
/* 3188 */ xori   $t1, $v1, 0x1
/* 318C */ b      .L3198
/* 3190 */ mov.s  $f2, $f12
.L3194:
/* 3194 */ lwc1   $f2, 0x10($a2)
.L3198:
/* 3198 */ sh     $t1, 0x14($a2)
/* 319C */ b      .L33D8
/* 31A0 */ lbu    $v0, 0x4($a2)
.L31A4:
/* 31A4 */ lui    $at, 0x3E80
/* 31A8 */ mtc1   $at, $f16
/* 31AC */ lui    $at, 0x3F40
/* 31B0 */ c.lt.s $f2, $f16
/* 31B4 */ nop
/* 31B8 */ bc1fl  .L31E4
/* 31BC */ mtc1   $at, $f0
/* 31C0 */ lui    $at, 0x4080
/* 31C4 */ mtc1   $at, $f8
/* 31C8 */ nop
/* 31CC */ mul.s  $f10, $f8, $f12
/* 31D0 */ nop
/* 31D4 */ mul.s  $f2, $f2, $f10
/* 31D8 */ b      .L3230
/* 31DC */ nop
/* 31E0 */ mtc1   $at, $f0
.L31E4:
/* 31E4 */ lui    $at, 0x4080
/* 31E8 */ c.le.s $f0, $f2
/* 31EC */ nop
/* 31F0 */ bc1fl  .L321C
/* 31F4 */ mtc1   $at, $f18
/* 31F8 */ lui    $at, 0x4080
/* 31FC */ mtc1   $at, $f4
/* 3200 */ sub.s  $f2, $f2, $f0
/* 3204 */ mul.s  $f6, $f4, $f12
/* 3208 */ nop
/* 320C */ mul.s  $f2, $f2, $f6
/* 3210 */ b      .L3230
/* 3214 */ sub.s  $f2, $f2, $f12
/* 3218 */ mtc1   $at, $f18
.L321C:
/* 321C */ sub.s  $f2, $f2, $f16
/* 3220 */ mul.s  $f8, $f18, $f12
/* 3224 */ nop
/* 3228 */ mul.s  $f2, $f2, $f8
/* 322C */ sub.s  $f2, $f12, $f2
.L3230:
/* 3230 */ lwc1   $f10, 0x10($a2)
/* 3234 */ b      .L33D8
/* 3238 */ add.s  $f2, $f2, $f10
.L323C:
/* 323C */ lui    $at, 0x4780
/* 3240 */ mtc1   $at, $f4
/* 3244 */ lw     $t9, GOT_sinCosF_A($gp)
/* 3248 */ sw     $a2, 0x30($sp)
/* 324C */ mul.s  $f6, $f2, $f4
/* 3250 */ swc1   $f12, 0x2C($sp)
/* 3254 */ trunc.w.s $f18, $f6
/* 3258 */ mfc1   $a0, $f18
/* 325C */ nop
/* 3260 */ sll    $t3, $a0, 16
/* 3264 */ jalr   $t9
/* 3268 */ sra    $a0, $t3, 16
/* 326C */ lwc1   $f12, 0x2C($sp)
/* 3270 */ lw     $a2, 0x30($sp)
/* 3274 */ lw     $gp, 0x18($sp)
/* 3278 */ mul.s  $f8, $f0, $f12
/* 327C */ lwc1   $f10, 0x10($a2)
/* 3280 */ lbu    $v0, 0x4($a2)
/* 3284 */ b      .L33D8
/* 3288 */ add.s  $f2, $f8, $f10
.L328C:
/* 328C */ mul.s  $f2, $f2, $f12
/* 3290 */ lwc1   $f4, 0x10($a2)
/* 3294 */ b      .L33D8
/* 3298 */ add.s  $f2, $f2, $f4
.L329C:
/* 329C */ lhu    $t5, 0x14($a2)
/* 32A0 */ lui    $at, 0x3E80
/* 32A4 */ mtc1   $at, $f16
/* 32A8 */ mtc1   $t5, $f6
/* 32AC */ lui    $at, 0x4F80
/* 32B0 */ bgez   $t5, .L32C4
/* 32B4 */ cvt.s.w $f18, $f6
/* 32B8 */ mtc1   $at, $f8
/* 32BC */ nop
/* 32C0 */ add.s  $f18, $f18, $f8
.L32C4:
/* 32C4 */ lhu    $t6, 0x16($a2)
/* 32C8 */ lui    $at, 0x4F80
/* 32CC */ mtc1   $t6, $f10
/* 32D0 */ bgez   $t6, .L32E4
/* 32D4 */ cvt.s.w $f4, $f10
/* 32D8 */ mtc1   $at, $f6
/* 32DC */ nop
/* 32E0 */ add.s  $f4, $f4, $f6
.L32E4:
/* 32E4 */ c.lt.s $f2, $f16
/* 32E8 */ lui    $at, 0x3F40
/* 32EC */ div.s  $f14, $f18, $f4
/* 32F0 */ bc1fl  .L331C
/* 32F4 */ mtc1   $at, $f0
/* 32F8 */ lui    $at, 0x4080
/* 32FC */ mtc1   $at, $f8
/* 3300 */ nop
/* 3304 */ mul.s  $f10, $f8, $f12
/* 3308 */ nop
/* 330C */ mul.s  $f2, $f2, $f10
/* 3310 */ b      .L3368
/* 3314 */ nop
/* 3318 */ mtc1   $at, $f0
.L331C:
/* 331C */ lui    $at, 0x4080
/* 3320 */ c.le.s $f0, $f2
/* 3324 */ nop
/* 3328 */ bc1fl  .L3354
/* 332C */ mtc1   $at, $f4
/* 3330 */ lui    $at, 0x4080
/* 3334 */ mtc1   $at, $f6
/* 3338 */ sub.s  $f2, $f2, $f0
/* 333C */ mul.s  $f18, $f6, $f12
/* 3340 */ nop
/* 3344 */ mul.s  $f2, $f2, $f18
/* 3348 */ b      .L3368
/* 334C */ sub.s  $f2, $f2, $f12
/* 3350 */ mtc1   $at, $f4
.L3354:
/* 3354 */ sub.s  $f2, $f2, $f16
/* 3358 */ mul.s  $f8, $f4, $f12
/* 335C */ nop
/* 3360 */ mul.s  $f2, $f2, $f8
/* 3364 */ sub.s  $f2, $f12, $f2
.L3368:
/* 3368 */ lui    $at, 0x4780
/* 336C */ mtc1   $at, $f18
/* 3370 */ lwc1   $f10, 0x10($a2)
/* 3374 */ lw     $t9, GOT_sinCosF_A($gp)
/* 3378 */ mul.s  $f4, $f14, $f18
/* 337C */ add.s  $f6, $f10, $f2
/* 3380 */ swc1   $f12, 0x2C($sp)
/* 3384 */ sw     $a2, 0x30($sp)
/* 3388 */ swc1   $f6, 0x24($sp)
/* 338C */ trunc.w.s $f8, $f4
/* 3390 */ mfc1   $a0, $f8
/* 3394 */ nop
/* 3398 */ sll    $t8, $a0, 16
/* 339C */ jalr   $t9
/* 33A0 */ sra    $a0, $t8, 16
/* 33A4 */ lwc1   $f12, 0x2C($sp)
/* 33A8 */ lw     $a2, 0x30($sp)
/* 33AC */ lwc1   $f18, 0x24($sp)
/* 33B0 */ mul.s  $f10, $f0, $f12
/* 33B4 */ lwc1   $f6, 0x10($a2)
/* 33B8 */ lui    $at, 0x3F00
/* 33BC */ mtc1   $at, $f4
/* 33C0 */ lw     $gp, 0x18($sp)
/* 33C4 */ lbu    $v0, 0x4($a2)
/* 33C8 */ add.s  $f2, $f10, $f6
/* 33CC */ add.s  $f2, $f2, $f18
/* 33D0 */ mul.s  $f2, $f2, $f4
/* 33D4 */ nop
.L33D8:
/* 33D8 */ andi   $t0, $v0, 0x80
.L33DC:
/* 33DC */ beqz   $t0, .L3410
/* 33E0 */ lui    $at, 0x42FE
/* 33E4 */ trunc.w.s $f8, $f2
/* 33E8 */ lw     $t9, GOT_alCents2Ratio($gp)
/* 33EC */ sw     $a2, 0x30($sp)
/* 33F0 */ mfc1   $a0, $f8
/* 33F4 */ jalr   $t9
/* 33F8 */ nop
/* 33FC */ lw     $t2, 0x34($sp)
/* 3400 */ lw     $gp, 0x18($sp)
/* 3404 */ lw     $a2, 0x30($sp)
/* 3408 */ b      .L3420
/* 340C */ swc1   $f0, 0x0($t2)
.L3410:
/* 3410 */ mtc1   $at, $f10
/* 3414 */ lw     $t3, 0x34($sp)
/* 3418 */ add.s  $f6, $f2, $f10
/* 341C */ swc1   $f6, 0x0($t3)
.L3420:
/* 3420 */ lw     $v0, 0x8($a2)
/* 3424 */ lw     $ra, 0x1C($sp)
/* 3428 */ addiu  $sp, $sp, 0x30
/* 342C */ jr     $ra
/* 3430 */ nop

# libultra: gives an oscillator back to the free list.
glabel amSeqStopOscillator
/* 3434 */ lui    $gp, 0x0
/* 3438 */ ori    $gp, $gp, 0x0
/* 343C */ nop
/* 3440 */ lw     $v0, GOT_bss($gp)
/* 3444 */ addiu  $v0, $v0, %lo(bss_14)
/* 3448 */ lw     $t6, 0x0($v0)
/* 344C */ sw     $t6, 0x0($a0)
/* 3450 */ sw     $a0, 0x0($v0)
/* 3454 */ jr     $ra
/* 3458 */ nop

# does nothing
# export 17
glabel amSeqEmptyExport17
/* 345C */ sw     $a0, 0x0($sp)
/* 3460 */ jr     $ra
/* 3464 */ nop
/* 3468 */ nop
/* 346C */ nop

dll_rodata
ro_0:
    .asciz "music %08x,%d\n"
    .balign 4
    .asciz "object+fade\n"
    .balign 4
    .asciz "AUDIO: Maximum sequence handles reached.\n"
    .balign 4
    .asciz "registered %d,%08x\n"
    .balign 4
    .asciz "already registered %d,%08x\n"
    .balign 4
    .asciz "starting non-fade channels\n"
    .balign 4
    .asciz "starting static sequence\n"
    .balign 4
    .asciz "amSeqPlayEx: Warning, player value '%d' out of range.\n"
    .balign 4
    .asciz "amSeqPlayEx: Warning, sequence value '%d' out of range.\n"
    .balign 4
    .asciz "amSeqStop: Warning, player value '%d' out of range.\n"
    .balign 4
    .asciz "amSeqGetNo: Warning, player value '%d' out of range.\n"
    .balign 4
    .asciz "amSeqGetVolume: Warning, player value '%d' out of range.\n"
    .balign 4
    .asciz "amSeqSetVolume: Warning, player value '%d' out of range.\n"
    .balign 4
    .asciz "startSequencer %d\n"
    .balign 4
    .asciz "download sequence %d:%d\n"
    .balign 4
    .asciz "AUDIO: MIDI sequence buffer failed.\n"
    .balign 4
    .asciz "volumes %d,%d %d\n"
    .balign 4
    .asciz "start c:%04x f:%04x d:%04x mask:%04x\n"
    .balign 4
    .asciz "doaction %08x,%d\n"
    .balign 4
    .asciz "play %d on player %d\n"
    .balign 4
    .asciz "AMSEQ: player out of range\n"
    .balign 4
    .asciz "not already playing/cut set\n"
    .balign 4
    .asciz "cut %04x player %d otherplayer %d\n"
    .balign 4
    .asciz "c:%04x f:%04x d:%04x mask:%04x\n"
    .balign 4
    .asciz "fade out %d\n"
    .balign 4
    .asciz "already on player %d\n"
    .balign 4
    .asciz "already c:%04x f:%04x d:%04x mask:%04x\n"
    .balign 4
    .asciz "stop playing player %d\n"
    .balign 4
    .asciz "amSeq: focus object deleted %08x,%d\n"
    .balign 4
    .asciz "amSeq: seq object deleted\n"
    .balign 4
    .asciz "determineVols %d %04x %04x %04x\n"
    .balign 4
    .asciz "leave %d\n"
    .balign 4
    .asciz "mute %d [0]\n"
    .balign 4
    .asciz "same %d\n"
    .balign 4
    .asciz "change %d [%d]\n"
    .balign 4
    .asciz "amAudio: WARNING invalid osc rate, using default.\n"
    .balign 4
    .asciz "amAudio: WARNING invalid osc delay, using default.\n"
    .balign 4
    .asciz "amAudio: WARNING invalid osc rise time, using default.\n"
    .balign 4
    .asciz "amAudio: WARNING no free oscstates.\n"
    .balign 4
    .asciz "amAudio: unsupported vibrato/tremolo type, %d\n"
    .balign 4
ro_550:
    .word 0x4C64E1C0  # 6e+07f
ro_554:
    .word 0x49742400  # 1e+06f
jtbl_558:
    .gpword .L2F08
    .gpword .L2F08
    .gpword .L2F08
    .gpword .L2F08
    .gpword .L2F44
    .gpword .L2F50
    .gpword .L2F44
    .gpword .L2F50
    .gpword .L2F6C
    .gpword .L2F44
    .gpword .L2F44
    .gpword .L2F50
ro_588:
    .word 0x48F42400  # 500000f
jtbl_58C:
    .gpword .L3180
    .gpword .L3180
    .gpword .L3180
    .gpword .L3180
    .gpword .L31A4
    .gpword .L31A4
    .gpword .L323C
    .gpword .L323C
    .gpword .L328C
    .gpword .L328C
    .gpword .L329C
    .gpword .L329C
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
data_8:
    .word 0x00000000
data_C:
    .word 0x00000000

dll_bss
bss_0: .space 0x4
bss_4: .space 0x4
bss_8: .space 0x4
bss_C: .space 0x4
bss_10: .space 0x4
bss_14: .space 0x4
bss_18: .space 0x4
bss_1C: .space 0x4
bss_20: .space 0x4
bss_24: .space 0x4
bss_28: .space 0x2
bss_2A: .space 0x2
bss_2C: .space 0x4
