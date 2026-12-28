# DLL 29 (id 0x1D): gameplay (game state, options, cheats, cinema flags: "gameplay.c")
# text 0x1C10, rodata 0x240, data 0x1F0, bss 0x1A60
.include "dll.inc"

dll_header 49, 1, 1
dll_ctor   gameplay_ctor
dll_dtor   gameplay_dtor
dll_export gameplayEraseSlot  # 0
dll_export gameplayNewGame  # 1
dll_export gameplayLoadSlot  # 2
dll_export gameplayCopySlot  # 3
dll_export gameplaySave  # 4
dll_export gameplayEmptyExport5  # 5
dll_export gameplaySavePoint  # 6
dll_export gameplayGoToSavePoint  # 7
dll_export gameplaySetRestartPoint  # 8
dll_export gameplayGoToRestartPoint  # 9
dll_export gameplayClearRestartPoint  # 10
dll_export gameplayHasRestartPoint  # 11
dll_export gameplaySaveOptions  # 12
dll_export gameplayLoadOptions  # 13
dll_export gameplayGetOptions  # 14
dll_export gameplayGetAct  # 15
dll_export gameplaySetAct  # 16
dll_export gameplaySetMapAlias  # 17
dll_export gameplayIsGroupOn  # 18
dll_export gameplaySetGroup  # 19
dll_export gameplayGetGroupBit  # 20
dll_export gameplayReadGroups  # 21
dll_export gameplayGetNewGroups  # 22
dll_export gameplayClearNewGroups  # 23
dll_export gameplayAddTimer  # 24
dll_export gameplayIsTimerDone  # 25
dll_export gameplayGetTimerLeft  # 26
dll_export gameplayUpdateTimers  # 27
dll_export gameplayGetPlayerNumber  # 28
dll_export gameplaySetPlayerNumber  # 29
dll_export gameplayGetPositions  # 30
dll_export gameplayGetPositionCount  # 31
dll_export gameplaySetPositionCount  # 32
dll_export gameplayGetState  # 33
dll_export gameplayGetPlayerStats  # 34
dll_export gameplayGetPlayerPosition  # 35
dll_export gameplayGetHelperStats  # 36
dll_export gameplayGetLightState  # 37
dll_export gameplayGetEnvironmentState  # 38
dll_export gameplayGetMusicState  # 39
dll_export gameplayGetFoodbag  # 40
dll_export gameplayGetSideFoodbag  # 41
dll_export gameplayGetPlayTime  # 42
dll_export gameplayIsCheatFound  # 43
dll_export gameplaySetCheatFound  # 44
dll_export gameplayIsCheatOn  # 45
dll_export gameplaySetCheat  # 46
dll_export gameplayIsCinemaFound  # 47
dll_export gameplaySetCinemaFound  # 48
dll_header_end

dll_got
got_import mmAlloc, 0x10
got_import mmFree, 0x14
got_func   gameplaySave, 0x18
got_import gDLL_gameplay, 0x1C
got_import bitTableSet, 0x20
got_func   gameplaySavePoint, 0x24
got_import gDLL_savegame, 0x28
got_import queueReadFilePart, 0x2C
got_func   gameplayGoToSavePoint, 0x30
got_import bcopy, 0x34
got_func   gameplayLoadSlot, 0x38
got_import bzero, 0x3C
got_import lightIsOverhead, 0x40
got_import mainUnpause, 0x44
got_import mainLoadMapAt, 0x48
got_import menuGetCurrent, 0x4C
got_import menuRequest, 0x50
got_import gDLL_screenfade, 0x54
got_import D_8008C958, 0x58
got_func   gameplayReadGroups, 0x5C
got_import bitTableGet, 0x60
dll_gp_relocs
    .word gameplay_ctor
    .word gameplay_dtor
    .word gameplayEraseSlot
    .word gameplayNewGame
    .word gameplayLoadSlot
    .word gameplayCopySlot
    .word gameplaySave
    .word gameplayLoadOptions
    .word gameplaySaveOptions
    .word gameplayGetOptions
    .word gameplaySavePoint
    .word gameplayGoToSavePoint
    .word gameplaySetRestartPoint
    .word gameplayGoToRestartPoint
    .word gameplayClearRestartPoint
    .word gameplayHasRestartPoint
    .word gameplayRestart
    .word gameplayGetState
    .word gameplayGetPlayerNumber
    .word gameplaySetPlayerNumber
    .word gameplayGetPlayerStats
    .word gameplayGetPlayerPosition
    .word gameplayGetHelperStats
    .word gameplayGetLightState
    .word gameplayGetEnvironmentState
    .word gameplayGetMusicState
    .word gameplayAddTimer
    .word gameplayIsTimerDone
    .word gameplayGetTimerLeft
    .word gameplayUpdateTimers
    .word gameplayGetPositionCount
    .word gameplaySetPositionCount
    .word gameplayGetPositions
    .word gameplayGetPlayTime
    .word gameplayClear
    .word gameplaySetMapAlias
    .word gameplaySetAct
    .word gameplayGetAct
    .word gameplayIsGroupOn
    .word gameplayGetGroupBit
    .word gameplayReadGroups
    .word gameplayGetNewGroups
    .word gameplayClearNewGroups
    .word gameplaySetGroup
    .word gameplayGetFoodbag
    .word gameplayGetSideFoodbag
    .word gameplayIsCheatFound
    .word gameplaySetCheatFound
    .word gameplayIsCheatOn
    .word gameplaySetCheat
    .word gameplayIsCinemaFound
    .word gameplaySetCinemaFound
dll_data_relocs
dll_got_end

dll_text

glabel gameplay_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x20
/* 0010 */ sw     $ra, 0x1C($sp)
/* 0014 */ sw     $gp, 0x18($sp)
/* 0018 */ sw     $a0, 0x20($sp)
/* 001C */ lw     $t9, GOT_mmAlloc($gp)
/* 0020 */ lui    $a1, 0xFFFF
/* 0024 */ ori    $a1, $a1, 0xFF
/* 0028 */ addiu  $a0, $zero, 0x1800
/* 002C */ jalr   $t9
/* 0030 */ or     $a2, $zero, $zero
/* 0034 */ lw     $gp, 0x18($sp)
/* 0038 */ lw     $t9, GOT_text($gp)
/* 003C */ lw     $at, GOT_bss($gp)
/* 0040 */ addiu  $t9, $t9, %lo(gameplayClear)
/* 0044 */ jalr   $t9
/* 0048 */ sw     $v0, %lo(bss_0)($at)
/* 004C */ lw     $gp, 0x18($sp)
/* 0050 */ lui    $a1, 0xFFFF
/* 0054 */ ori    $a1, $a1, 0xFF
/* 0058 */ lw     $t9, GOT_mmAlloc($gp)
/* 005C */ lw     $at, GOT_bss($gp)
/* 0060 */ addiu  $a0, $zero, 0x80
/* 0064 */ or     $a2, $zero, $zero
/* 0068 */ jalr   $t9
/* 006C */ sw     $zero, %lo(bss_4)($at)
/* 0070 */ lw     $gp, 0x18($sp)
/* 0074 */ addiu  $v1, $zero, -0x1
/* 0078 */ lw     $ra, 0x1C($sp)
/* 007C */ lw     $at, GOT_bss($gp)
/* 0080 */ sw     $v0, %lo(bss_8)($at)
/* 0084 */ lw     $at, GOT_bss($gp)
/* 0088 */ sb     $v1, %lo(bss_1A48)($at)
/* 008C */ lw     $at, GOT_bss($gp)
/* 0090 */ sw     $v1, %lo(bss_1A50)($at)
/* 0094 */ jr     $ra
/* 0098 */ addiu  $sp, $sp, 0x20

glabel gameplay_dtor
/* 009C */ lui    $gp, 0x0
/* 00A0 */ ori    $gp, $gp, 0x0
/* 00A4 */ nop
/* 00A8 */ addiu  $sp, $sp, -0x20
/* 00AC */ sw     $ra, 0x1C($sp)
/* 00B0 */ sw     $gp, 0x18($sp)
/* 00B4 */ sw     $a0, 0x20($sp)
/* 00B8 */ lw     $t9, GOT_mmFree($gp)
/* 00BC */ lw     $a0, GOT_bss($gp)
/* 00C0 */ jalr   $t9
/* 00C4 */ lw     $a0, %lo(bss_0)($a0)
/* 00C8 */ lw     $gp, 0x18($sp)
/* 00CC */ lw     $a0, GOT_bss($gp)
/* 00D0 */ lw     $a0, %lo(bss_4)($a0)
/* 00D4 */ beqz   $a0, .LEC
/* 00D8 */ nop
/* 00DC */ lw     $t9, GOT_mmFree($gp)
/* 00E0 */ jalr   $t9
/* 00E4 */ nop
/* 00E8 */ lw     $gp, 0x18($sp)
.LEC:
/* 00EC */ lw     $t9, GOT_mmFree($gp)
/* 00F0 */ lw     $a0, GOT_bss($gp)
/* 00F4 */ jalr   $t9
/* 00F8 */ lw     $a0, %lo(bss_8)($a0)
/* 00FC */ lw     $gp, 0x18($sp)
/* 0100 */ lw     $ra, 0x1C($sp)
/* 0104 */ addiu  $sp, $sp, 0x20
/* 0108 */ jr     $ra
/* 010C */ nop

# Clears the state, marks the slot as empty and saves it twice.
# export 0
glabel gameplayEraseSlot
/* 0110 */ lui    $gp, 0x0
/* 0114 */ ori    $gp, $gp, 0x0
/* 0118 */ nop
/* 011C */ addiu  $sp, $sp, -0x20
/* 0120 */ sw     $ra, 0x1C($sp)
/* 0124 */ sw     $gp, 0x18($sp)
/* 0128 */ sw     $a0, 0x20($sp)
/* 012C */ lw     $t9, GOT_text($gp)
/* 0130 */ addiu  $t9, $t9, %lo(gameplayClear)
/* 0134 */ jalr   $t9
/* 0138 */ nop
/* 013C */ lw     $gp, 0x18($sp)
/* 0140 */ lb     $t6, 0x23($sp)
/* 0144 */ addiu  $t7, $zero, 0x1
/* 0148 */ lw     $at, GOT_bss($gp)
/* 014C */ lw     $v0, GOT_bss($gp)
/* 0150 */ sb     $t6, %lo(bss_183C)($at)
/* 0154 */ lui    $at, 0xBF80
/* 0158 */ mtc1   $at, $f4
/* 015C */ addiu  $v0, $v0, %lo(bss_10)
/* 0160 */ sb     $t7, 0x2F6($v0)
/* 0164 */ swc1   $f4, 0x2FC($v0)
/* 0168 */ lw     $t9, GOT_gameplaySave($gp)
/* 016C */ jalr   $t9
/* 0170 */ nop
/* 0174 */ lw     $gp, 0x18($sp)
/* 0178 */ lw     $t9, GOT_gameplaySave($gp)
/* 017C */ jalr   $t9
/* 0180 */ nop
/* 0184 */ lw     $gp, 0x18($sp)
/* 0188 */ lw     $ra, 0x1C($sp)
/* 018C */ addiu  $sp, $sp, 0x20
/* 0190 */ jr     $ra
/* 0194 */ nop

# Fills in the start values of a new game and the player name.
# export 1
glabel gameplayNewGame
/* 0198 */ lui    $gp, 0x0
/* 019C */ ori    $gp, $gp, 0x0
/* 01A0 */ nop
/* 01A4 */ addiu  $sp, $sp, -0x70
/* 01A8 */ sw     $s0, 0x14($sp)
/* 01AC */ sll    $s0, $a0, 24
/* 01B0 */ sra    $t6, $s0, 24
/* 01B4 */ sw     $s2, 0x1C($sp)
/* 01B8 */ or     $s2, $a1, $zero
/* 01BC */ or     $s0, $t6, $zero
/* 01C0 */ sw     $ra, 0x2C($sp)
/* 01C4 */ sw     $gp, 0x28($sp)
/* 01C8 */ sw     $s4, 0x24($sp)
/* 01CC */ sw     $s3, 0x20($sp)
/* 01D0 */ sw     $s1, 0x18($sp)
/* 01D4 */ sw     $a0, 0x70($sp)
/* 01D8 */ lw     $t8, GOT_data($gp)
/* 01DC */ lw     $t9, GOT_text($gp)
/* 01E0 */ addiu  $t7, $sp, 0x54
/* 01E4 */ addiu  $t8, $t8, %lo(data_1E0)
/* 01E8 */ lw     $at, 0x0($t8)
/* 01EC */ lw     $t6, 0x4($t8)
/* 01F0 */ addiu  $t9, $t9, %lo(gameplayClear)
/* 01F4 */ sw     $at, 0x0($t7)
/* 01F8 */ lw     $at, 0x8($t8)
/* 01FC */ sw     $t6, 0x4($t7)
/* 0200 */ jalr   $t9
/* 0204 */ sw     $at, 0x8($t7)
/* 0208 */ lw     $gp, 0x28($sp)
/* 020C */ addiu  $t5, $zero, 0x1
/* 0210 */ addiu  $t3, $zero, 0x5
/* 0214 */ lw     $at, GOT_bss($gp)
/* 0218 */ lw     $t9, GOT_bss($gp)
/* 021C */ lw     $t4, GOT_bss($gp)
/* 0220 */ sb     $s0, %lo(bss_183C)($at)
/* 0224 */ lw     $at, GOT_bss($gp)
/* 0228 */ addiu  $v1, $t9, %lo(bss_10)
/* 022C */ or     $a2, $v1, $zero
/* 0230 */ sb     $t5, %lo(bss_307)($at)
/* 0234 */ lw     $at, GOT_ro($gp)
/* 0238 */ or     $a3, $v1, $zero
/* 023C */ or     $a1, $v1, $zero
/* 0240 */ or     $a0, $v1, $zero
/* 0244 */ addiu  $t2, $zero, 0x4
/* 0248 */ addiu  $t1, $zero, 0x19
/* 024C */ addiu  $t0, $zero, 0xC
/* 0250 */ addiu  $v0, $zero, -0x1
/* 0254 */ addiu  $t4, $t4, %lo(bss_20)
/* 0258 */ lwc1   $f0, %lo(ro_230)($at)
.L25C:
/* 025C */ sb     $t0, 0x1($a2)
/* 0260 */ sb     $t0, 0x2($a2)
/* 0264 */ sh     $t1, 0x6($a2)
/* 0268 */ sh     $zero, 0x4($a2)
/* 026C */ sb     $t2, 0x18($a3)
/* 0270 */ sb     $t3, 0x19($a3)
/* 0274 */ sh     $v0, 0x16F4($a1)
/* 0278 */ sh     $v0, 0x16F6($a1)
/* 027C */ sh     $v0, 0x16F8($a1)
/* 0280 */ sh     $v0, 0x16FA($a1)
/* 0284 */ sh     $v0, 0x16FC($a1)
/* 0288 */ sh     $v0, 0x16FE($a1)
/* 028C */ sh     $v0, 0x1700($a1)
/* 0290 */ sh     $v0, 0x1702($a1)
/* 0294 */ sh     $v0, 0x1706($a1)
/* 0298 */ swc1   $f0, 0x171C($a0)
/* 029C */ sh     $v0, 0x1720($a0)
/* 02A0 */ sh     $v0, 0x1722($a0)
/* 02A4 */ sh     $v0, 0x1724($a0)
/* 02A8 */ sh     $v0, 0x1726($a0)
/* 02AC */ sh     $v0, 0x1728($a0)
/* 02B0 */ sh     $v0, 0x172A($a0)
/* 02B4 */ sb     $v0, 0x1759($a0)
/* 02B8 */ sb     $v0, 0x175A($a0)
/* 02BC */ sb     $v0, 0x175B($a0)
/* 02C0 */ sb     $t5, 0x1758($a0)
/* 02C4 */ addiu  $v1, $v1, 0x8
/* 02C8 */ sltu   $at, $v1, $t4
/* 02CC */ addiu  $a2, $a2, 0xC
/* 02D0 */ addiu  $a3, $a3, 0x3
/* 02D4 */ addiu  $a1, $a1, 0x14
/* 02D8 */ addiu  $a0, $a0, 0x40
/* 02DC */ sh     $v0, 0x179A($v1)
/* 02E0 */ sh     $v0, 0x1798($v1)
/* 02E4 */ sh     $v0, 0x1796($v1)
/* 02E8 */ bnez   $at, .L25C
/* 02EC */ sh     $v0, 0x1794($v1)
/* 02F0 */ lw     $s0, GOT_data($gp)
/* 02F4 */ or     $s1, $zero, $zero
/* 02F8 */ addiu  $s4, $zero, 0x78
/* 02FC */ lw     $s3, GOT_gDLL_gameplay($gp)
/* 0300 */ addiu  $s0, $s0, %lo(data_0)
.L304:
/* 0304 */ lhu    $t7, 0x0($s0)
/* 0308 */ beql   $t7, $zero, .L334
/* 030C */ addiu  $s1, $s1, 0x1
/* 0310 */ lw     $t8, 0x0($s3)
/* 0314 */ or     $a0, $s1, $zero
/* 0318 */ addiu  $a1, $zero, 0x1
/* 031C */ lw     $t6, 0x0($t8)
/* 0320 */ lw     $t9, 0x44($t6)  # gDLL_gameplay[16]
/* 0324 */ jalr   $t9
/* 0328 */ nop
/* 032C */ lw     $gp, 0x28($sp)
/* 0330 */ addiu  $s1, $s1, 0x1
.L334:
/* 0334 */ bne    $s1, $s4, .L304
/* 0338 */ addiu  $s0, $s0, 0x2
/* 033C */ lw     $t9, GOT_bitTableSet($gp)
/* 0340 */ addiu  $a0, $zero, 0x4E5
/* 0344 */ addiu  $a1, $zero, 0x1
/* 0348 */ jalr   $t9
/* 034C */ nop
/* 0350 */ beqz   $s2, .L388
/* 0354 */ lw     $gp, 0x28($sp)
/* 0358 */ lbu    $v0, 0x0($s2)
/* 035C */ lw     $at, GOT_bss($gp)
/* 0360 */ lw     $v1, GOT_bss($gp)
/* 0364 */ addiu  $s2, $s2, 0x1
/* 0368 */ sb     $v0, %lo(bss_300)($at)
/* 036C */ beqz   $v0, .L388
/* 0370 */ addiu  $v1, $v1, %lo(bss_301)
.L374:
/* 0374 */ lbu    $v0, 0x0($s2)
/* 0378 */ addiu  $v1, $v1, 0x1
/* 037C */ addiu  $s2, $s2, 0x1
/* 0380 */ bnez   $v0, .L374
/* 0384 */ sb     $v0, -0x1($v1)
.L388:
/* 0388 */ lw     $t9, GOT_gameplaySavePoint($gp)
/* 038C */ addiu  $a0, $sp, 0x54
/* 0390 */ or     $a1, $zero, $zero
/* 0394 */ or     $a2, $zero, $zero
/* 0398 */ jalr   $t9
/* 039C */ or     $a3, $zero, $zero
/* 03A0 */ lw     $gp, 0x28($sp)
/* 03A4 */ lw     $t9, GOT_gameplaySave($gp)
/* 03A8 */ jalr   $t9
/* 03AC */ nop
/* 03B0 */ lw     $gp, 0x28($sp)
/* 03B4 */ lw     $t9, GOT_gameplaySave($gp)
/* 03B8 */ jalr   $t9
/* 03BC */ nop
/* 03C0 */ lw     $gp, 0x28($sp)
/* 03C4 */ lw     $ra, 0x2C($sp)
/* 03C8 */ lw     $s0, 0x14($sp)
/* 03CC */ lw     $s1, 0x18($sp)
/* 03D0 */ lw     $s2, 0x1C($sp)
/* 03D4 */ lw     $s3, 0x20($sp)
/* 03D8 */ lw     $s4, 0x24($sp)
/* 03DC */ jr     $ra
/* 03E0 */ addiu  $sp, $sp, 0x70

# Loads a slot; of the two copies takes the newer good one. Numbers from 4 come from file 0x3D.
# export 2
glabel gameplayLoadSlot
/* 03E4 */ lui    $gp, 0x0
/* 03E8 */ ori    $gp, $gp, 0x0
/* 03EC */ nop
/* 03F0 */ addiu  $sp, $sp, -0x30
/* 03F4 */ lw     $v0, GOT_bss($gp)
/* 03F8 */ sw     $ra, 0x1C($sp)
/* 03FC */ sw     $gp, 0x18($sp)
/* 0400 */ sw     $a0, 0x30($sp)
/* 0404 */ sw     $a1, 0x34($sp)
/* 0408 */ addiu  $v0, $v0, %lo(bss_183C)
/* 040C */ lb     $t6, 0x33($sp)
/* 0410 */ lb     $t7, 0x0($v0)
/* 0414 */ addiu  $v1, $zero, 0x1
/* 0418 */ slti   $at, $t6, 0x4
/* 041C */ beq    $t6, $t7, .L5D4
/* 0420 */ nop
/* 0424 */ beqz   $at, .L5A0
/* 0428 */ addiu  $a1, $zero, 0x3D
/* 042C */ sb     $t6, 0x0($v0)
/* 0430 */ lw     $t9, GOT_mmAlloc($gp)
/* 0434 */ lui    $a1, 0xFFFF
/* 0438 */ ori    $a1, $a1, 0xFF
/* 043C */ addiu  $a0, $zero, 0x1800
/* 0440 */ jalr   $t9
/* 0444 */ or     $a2, $zero, $zero
/* 0448 */ lw     $gp, 0x18($sp)
/* 044C */ sw     $v0, 0x28($sp)
/* 0450 */ lbu    $a1, 0x33($sp)
/* 0454 */ lw     $t8, GOT_gDLL_savegame($gp)
/* 0458 */ lw     $a0, GOT_bss($gp)
/* 045C */ addiu  $a2, $zero, 0x1800
/* 0460 */ lw     $t8, 0x0($t8)
/* 0464 */ addiu  $a3, $zero, 0x1
/* 0468 */ lw     $a0, %lo(bss_0)($a0)
/* 046C */ lw     $t9, 0x0($t8)
/* 0470 */ lw     $t9, 0x4($t9)  # gDLL_savegame[0]
/* 0474 */ jalr   $t9
/* 0478 */ nop
/* 047C */ lw     $gp, 0x18($sp)
/* 0480 */ sb     $v0, 0x2F($sp)
/* 0484 */ lb     $a1, 0x33($sp)
/* 0488 */ lw     $t1, GOT_gDLL_savegame($gp)
/* 048C */ lw     $a0, 0x28($sp)
/* 0490 */ addiu  $a1, $a1, 0x4
/* 0494 */ lw     $t1, 0x0($t1)
/* 0498 */ andi   $t0, $a1, 0xFF
/* 049C */ or     $a1, $t0, $zero
/* 04A0 */ lw     $t2, 0x0($t1)
/* 04A4 */ addiu  $a2, $zero, 0x1800
/* 04A8 */ addiu  $a3, $zero, 0x1
/* 04AC */ lw     $t9, 0x4($t2)  # gDLL_savegame[0]
/* 04B0 */ jalr   $t9
/* 04B4 */ nop
/* 04B8 */ lbu    $t3, 0x2F($sp)
/* 04BC */ lw     $gp, 0x18($sp)
/* 04C0 */ lw     $a1, 0x28($sp)
/* 04C4 */ bnez   $t3, .L51C
/* 04C8 */ andi   $t5, $v0, 0xFF
/* 04CC */ andi   $t4, $v0, 0xFF
/* 04D0 */ bnez   $t4, .L4F4
/* 04D4 */ nop
/* 04D8 */ lw     $t9, GOT_mmFree($gp)
/* 04DC */ or     $a0, $a1, $zero
/* 04E0 */ jalr   $t9
/* 04E4 */ nop
/* 04E8 */ lw     $gp, 0x18($sp)
/* 04EC */ b      .L5D4
/* 04F0 */ or     $v1, $zero, $zero
.L4F4:
/* 04F4 */ lw     $t9, GOT_mmFree($gp)
/* 04F8 */ lw     $a0, GOT_bss($gp)
/* 04FC */ jalr   $t9
/* 0500 */ lw     $a0, %lo(bss_0)($a0)
/* 0504 */ lw     $gp, 0x18($sp)
/* 0508 */ lw     $a1, 0x28($sp)
/* 050C */ addiu  $v1, $zero, 0x2
/* 0510 */ lw     $at, GOT_bss($gp)
/* 0514 */ b      .L5D4
/* 0518 */ sw     $a1, %lo(bss_0)($at)
.L51C:
/* 051C */ bnez   $t5, .L540
/* 0520 */ nop
/* 0524 */ lw     $t9, GOT_mmFree($gp)
/* 0528 */ or     $a0, $a1, $zero
/* 052C */ jalr   $t9
/* 0530 */ nop
/* 0534 */ lw     $gp, 0x18($sp)
/* 0538 */ b      .L5D4
/* 053C */ addiu  $v1, $zero, 0x2
.L540:
/* 0540 */ lw     $a0, GOT_bss($gp)
/* 0544 */ lwc1   $f4, 0x2FC($a1)
/* 0548 */ lw     $a0, %lo(bss_0)($a0)
/* 054C */ lwc1   $f6, 0x2FC($a0)
/* 0550 */ c.lt.s $f4, $f6
/* 0554 */ nop
/* 0558 */ bc1f   .L57C
/* 055C */ nop
/* 0560 */ lw     $t9, GOT_mmFree($gp)
/* 0564 */ or     $a0, $a1, $zero
/* 0568 */ jalr   $t9
/* 056C */ nop
/* 0570 */ lw     $gp, 0x18($sp)
/* 0574 */ b      .L5D4
/* 0578 */ addiu  $v1, $zero, 0x1
.L57C:
/* 057C */ lw     $t9, GOT_mmFree($gp)
/* 0580 */ jalr   $t9
/* 0584 */ nop
/* 0588 */ lw     $gp, 0x18($sp)
/* 058C */ lw     $a1, 0x28($sp)
/* 0590 */ addiu  $v1, $zero, 0x2
/* 0594 */ lw     $at, GOT_bss($gp)
/* 0598 */ b      .L5D4
/* 059C */ sw     $a1, %lo(bss_0)($at)
.L5A0:
/* 05A0 */ lb     $a2, 0x33($sp)
/* 05A4 */ lw     $t9, GOT_queueReadFilePart($gp)
/* 05A8 */ lw     $a0, GOT_bss($gp)
/* 05AC */ sll    $t7, $a2, 2
/* 05B0 */ subu   $t7, $t7, $a2
/* 05B4 */ sll    $t7, $t7, 11
/* 05B8 */ addiu  $a2, $t7, -0x6000
/* 05BC */ addiu  $a3, $zero, 0x1800
/* 05C0 */ jalr   $t9
/* 05C4 */ lw     $a0, %lo(bss_0)($a0)
/* 05C8 */ lw     $gp, 0x18($sp)
/* 05CC */ b      .L5D4
/* 05D0 */ addiu  $v1, $zero, 0x1
.L5D4:
/* 05D4 */ lbu    $t6, 0x37($sp)
/* 05D8 */ addiu  $a2, $zero, 0x17AC
/* 05DC */ beqz   $t6, .L600
/* 05E0 */ nop
/* 05E4 */ lw     $t9, GOT_gameplayGoToSavePoint($gp)
/* 05E8 */ sw     $v1, 0x24($sp)
/* 05EC */ jalr   $t9
/* 05F0 */ nop
/* 05F4 */ lw     $gp, 0x18($sp)
/* 05F8 */ b      .L624
/* 05FC */ lw     $v1, 0x24($sp)
.L600:
/* 0600 */ lw     $t9, GOT_bcopy($gp)
/* 0604 */ lw     $a0, GOT_bss($gp)
/* 0608 */ lw     $a1, GOT_bss($gp)
/* 060C */ sw     $v1, 0x24($sp)
/* 0610 */ lw     $a0, %lo(bss_0)($a0)
/* 0614 */ jalr   $t9
/* 0618 */ addiu  $a1, $a1, %lo(bss_10)
/* 061C */ lw     $gp, 0x18($sp)
/* 0620 */ lw     $v1, 0x24($sp)
.L624:
/* 0624 */ or     $v0, $v1, $zero
/* 0628 */ lw     $ra, 0x1C($sp)
/* 062C */ addiu  $sp, $sp, 0x30
/* 0630 */ jr     $ra
/* 0634 */ nop

# Loads one slot and saves it as another.
# export 3
glabel gameplayCopySlot
/* 0638 */ lui    $gp, 0x0
/* 063C */ ori    $gp, $gp, 0x0
/* 0640 */ nop
/* 0644 */ addiu  $sp, $sp, -0x20
/* 0648 */ sw     $a0, 0x20($sp)
/* 064C */ sll    $t6, $a0, 24
/* 0650 */ sra    $a0, $t6, 24
/* 0654 */ sw     $ra, 0x1C($sp)
/* 0658 */ sw     $gp, 0x18($sp)
/* 065C */ sw     $a1, 0x24($sp)
/* 0660 */ lw     $t9, GOT_gameplayLoadSlot($gp)
/* 0664 */ or     $a1, $zero, $zero
/* 0668 */ jalr   $t9
/* 066C */ nop
/* 0670 */ lw     $gp, 0x18($sp)
/* 0674 */ lb     $t8, 0x27($sp)
/* 0678 */ lw     $t9, GOT_gameplaySave($gp)
/* 067C */ lw     $at, GOT_bss($gp)
/* 0680 */ jalr   $t9
/* 0684 */ sb     $t8, %lo(bss_183C)($at)
/* 0688 */ lw     $gp, 0x18($sp)
/* 068C */ lw     $t9, GOT_gameplaySave($gp)
/* 0690 */ jalr   $t9
/* 0694 */ nop
/* 0698 */ lw     $gp, 0x18($sp)
/* 069C */ lw     $ra, 0x1C($sp)
/* 06A0 */ addiu  $sp, $sp, 0x20
/* 06A4 */ jr     $ra
/* 06A8 */ nop

# Saves the state to the flash, to the two copies in turn.
# export 4
glabel gameplaySave
/* 06AC */ lui    $gp, 0x0
/* 06B0 */ ori    $gp, $gp, 0x0
/* 06B4 */ nop
/* 06B8 */ addiu  $sp, $sp, -0x20
/* 06BC */ sw     $ra, 0x1C($sp)
/* 06C0 */ sw     $gp, 0x18($sp)
/* 06C4 */ lw     $t6, GOT_bss($gp)
/* 06C8 */ addiu  $at, $zero, -0x1
/* 06CC */ lb     $t6, %lo(bss_183C)($t6)
/* 06D0 */ beql   $t6, $at, .L790
/* 06D4 */ lw     $ra, 0x1C($sp)
/* 06D8 */ lw     $a0, GOT_bss($gp)
/* 06DC */ lw     $a1, GOT_bss($gp)
/* 06E0 */ addiu  $a2, $zero, 0x13D4
/* 06E4 */ addiu  $a0, $a0, %lo(bss_10)
/* 06E8 */ lbu    $t7, 0x2F8($a0)
/* 06EC */ addiu  $t8, $t7, 0x1
/* 06F0 */ sb     $t8, 0x2F8($a0)
/* 06F4 */ lw     $t9, GOT_bcopy($gp)
/* 06F8 */ lw     $a1, %lo(bss_0)($a1)
/* 06FC */ jalr   $t9
/* 0700 */ nop
/* 0704 */ lw     $gp, 0x18($sp)
/* 0708 */ addiu  $a2, $zero, 0x1800
/* 070C */ addiu  $a3, $zero, 0x1
/* 0710 */ lw     $a0, GOT_bss($gp)
/* 0714 */ lw     $t4, GOT_gDLL_savegame($gp)
/* 0718 */ lw     $t9, GOT_bss($gp)
/* 071C */ lw     $a0, %lo(bss_0)($a0)
/* 0720 */ lw     $t4, 0x0($t4)
/* 0724 */ lb     $t9, %lo(bss_183C)($t9)
/* 0728 */ lbu    $t0, 0x2F8($a0)
/* 072C */ lw     $t5, 0x0($t4)
/* 0730 */ bgez   $t0, .L744
/* 0734 */ andi   $t1, $t0, 0x1
/* 0738 */ beqz   $t1, .L744
/* 073C */ nop
/* 0740 */ addiu  $t1, $t1, -0x2
.L744:
/* 0744 */ sll    $t2, $t1, 2
/* 0748 */ addu   $a1, $t9, $t2
/* 074C */ lw     $t9, 0x8($t5)  # gDLL_savegame[1]
/* 0750 */ andi   $t3, $a1, 0xFF
/* 0754 */ or     $a1, $t3, $zero
/* 0758 */ jalr   $t9
/* 075C */ nop
/* 0760 */ lw     $gp, 0x18($sp)
/* 0764 */ lw     $a1, GOT_bss($gp)
/* 0768 */ lw     $a1, %lo(bss_4)($a1)
/* 076C */ beql   $a1, $zero, .L790
/* 0770 */ lw     $ra, 0x1C($sp)
/* 0774 */ lw     $t9, GOT_bcopy($gp)
/* 0778 */ lw     $a0, GOT_bss($gp)
/* 077C */ addiu  $a2, $zero, 0x15D4
/* 0780 */ jalr   $t9
/* 0784 */ addiu  $a0, $a0, %lo(bss_10)
/* 0788 */ lw     $gp, 0x18($sp)
/* 078C */ lw     $ra, 0x1C($sp)
.L790:
/* 0790 */ addiu  $sp, $sp, 0x20
/* 0794 */ jr     $ra
/* 0798 */ nop

# Loads the options; sets start values if they are not good.
# export 13
glabel gameplayLoadOptions
/* 079C */ lui    $gp, 0x0
/* 07A0 */ ori    $gp, $gp, 0x0
/* 07A4 */ nop
/* 07A8 */ lw     $v1, GOT_bss($gp)
/* 07AC */ addiu  $sp, $sp, -0x28
/* 07B0 */ sw     $ra, 0x1C($sp)
/* 07B4 */ sw     $gp, 0x18($sp)
/* 07B8 */ addiu  $v1, $v1, %lo(bss_8)
/* 07BC */ lw     $t6, GOT_gDLL_savegame($gp)
/* 07C0 */ addiu  $t0, $zero, 0x1
/* 07C4 */ sw     $t0, 0x24($sp)
/* 07C8 */ lw     $t6, 0x0($t6)
/* 07CC */ lw     $a0, 0x0($v1)
/* 07D0 */ addiu  $a1, $zero, 0x3
/* 07D4 */ lw     $t7, 0x0($t6)
/* 07D8 */ addiu  $a2, $zero, 0x80
/* 07DC */ or     $a3, $zero, $zero
/* 07E0 */ lw     $t9, 0x4($t7)  # gDLL_savegame[0]
/* 07E4 */ jalr   $t9
/* 07E8 */ nop
/* 07EC */ lw     $gp, 0x18($sp)
/* 07F0 */ lw     $t0, 0x24($sp)
/* 07F4 */ lw     $v1, GOT_bss($gp)
/* 07F8 */ bnez   $v0, .L840
/* 07FC */ addiu  $v1, $v1, %lo(bss_8)
/* 0800 */ lw     $t9, GOT_bzero($gp)
/* 0804 */ lw     $a0, 0x0($v1)
/* 0808 */ addiu  $a1, $zero, 0x80
/* 080C */ jalr   $t9
/* 0810 */ nop
/* 0814 */ lw     $gp, 0x18($sp)
/* 0818 */ addiu  $v0, $zero, 0x7F
/* 081C */ or     $t0, $zero, $zero
/* 0820 */ lw     $v1, GOT_bss($gp)
/* 0824 */ addiu  $v1, $v1, %lo(bss_8)
/* 0828 */ lw     $t8, 0x0($v1)
/* 082C */ sb     $v0, 0x8($t8)
/* 0830 */ lw     $t1, 0x0($v1)
/* 0834 */ sb     $v0, 0x9($t1)
/* 0838 */ lw     $t2, 0x0($v1)
/* 083C */ sb     $v0, 0xA($t2)
.L840:
/* 0840 */ lw     $t3, 0x0($v1)
/* 0844 */ addiu  $t4, $zero, -0x7
/* 0848 */ addiu  $t5, $zero, 0x7
/* 084C */ sb     $zero, 0x0($t3)
/* 0850 */ lw     $v0, 0x0($v1)
/* 0854 */ addiu  $t6, $zero, -0x7
/* 0858 */ addiu  $t7, $zero, 0x7
/* 085C */ lb     $a0, 0xB($v0)
/* 0860 */ slti   $at, $a0, -0x7
/* 0864 */ beql   $at, $zero, .L880
/* 0868 */ slti   $at, $a0, 0x8
/* 086C */ sb     $t4, 0xB($v0)
/* 0870 */ lw     $v0, GOT_bss($gp)
/* 0874 */ lw     $v0, %lo(bss_8)($v0)
/* 0878 */ lb     $a0, 0xB($v0)
/* 087C */ slti   $at, $a0, 0x8
.L880:
/* 0880 */ bnel   $at, $zero, .L898
/* 0884 */ lb     $v1, 0xC($v0)
/* 0888 */ sb     $t5, 0xB($v0)
/* 088C */ lw     $v0, GOT_bss($gp)
/* 0890 */ lw     $v0, %lo(bss_8)($v0)
/* 0894 */ lb     $v1, 0xC($v0)
.L898:
/* 0898 */ slti   $at, $v1, -0x7
/* 089C */ beql   $at, $zero, .L8B8
/* 08A0 */ slti   $at, $v1, 0x8
/* 08A4 */ sb     $t6, 0xC($v0)
/* 08A8 */ lw     $v0, GOT_bss($gp)
/* 08AC */ lw     $v0, %lo(bss_8)($v0)
/* 08B0 */ lb     $v1, 0xC($v0)
/* 08B4 */ slti   $at, $v1, 0x8
.L8B8:
/* 08B8 */ bnel   $at, $zero, .L8C8
/* 08BC */ or     $v0, $t0, $zero
/* 08C0 */ sb     $t7, 0xC($v0)
/* 08C4 */ or     $v0, $t0, $zero
.L8C8:
/* 08C8 */ lw     $ra, 0x1C($sp)
/* 08CC */ addiu  $sp, $sp, 0x28
/* 08D0 */ jr     $ra
/* 08D4 */ nop

# Saves the options.
# export 12
glabel gameplaySaveOptions
/* 08D8 */ lui    $gp, 0x0
/* 08DC */ ori    $gp, $gp, 0x0
/* 08E0 */ nop
/* 08E4 */ addiu  $sp, $sp, -0x20
/* 08E8 */ sw     $ra, 0x1C($sp)
/* 08EC */ sw     $gp, 0x18($sp)
/* 08F0 */ lw     $t6, GOT_gDLL_savegame($gp)
/* 08F4 */ lw     $a0, GOT_bss($gp)
/* 08F8 */ addiu  $a1, $zero, 0x3
/* 08FC */ lw     $t6, 0x0($t6)
/* 0900 */ addiu  $a2, $zero, 0x80
/* 0904 */ or     $a3, $zero, $zero
/* 0908 */ lw     $t7, 0x0($t6)
/* 090C */ lw     $a0, %lo(bss_8)($a0)
/* 0910 */ lw     $t9, 0x8($t7)  # gDLL_savegame[1]
/* 0914 */ jalr   $t9
/* 0918 */ nop
/* 091C */ lw     $gp, 0x18($sp)
/* 0920 */ lw     $ra, 0x1C($sp)
/* 0924 */ addiu  $sp, $sp, 0x20
/* 0928 */ jr     $ra
/* 092C */ nop

# Returns the options.
# export 14
glabel gameplayGetOptions
/* 0930 */ lui    $gp, 0x0
/* 0934 */ ori    $gp, $gp, 0x0
/* 0938 */ nop
/* 093C */ lw     $v0, GOT_bss($gp)
/* 0940 */ lw     $v0, %lo(bss_8)($v0)
/* 0944 */ jr     $ra
/* 0948 */ nop

# does nothing
# export 5
glabel gameplayEmptyExport5
/* 094C */ sw     $a0, 0x0($sp)
/* 0950 */ jr     $ra
/* 0954 */ nop

# Keeps position, angle and map of the player as the place to go on from.
# export 6
glabel gameplaySavePoint
/* 0958 */ lui    $gp, 0x0
/* 095C */ ori    $gp, $gp, 0x0
/* 0960 */ nop
/* 0964 */ addiu  $sp, $sp, -0x20
/* 0968 */ sw     $ra, 0x1C($sp)
/* 096C */ sw     $gp, 0x18($sp)
/* 0970 */ sw     $a0, 0x20($sp)
/* 0974 */ sw     $a1, 0x24($sp)
/* 0978 */ sw     $a3, 0x2C($sp)
/* 097C */ andi   $t6, $a2, 0x1
/* 0980 */ beqz   $t6, .L9B4
/* 0984 */ nop
/* 0988 */ lw     $t9, GOT_bcopy($gp)
/* 098C */ lw     $a0, GOT_bss($gp)
/* 0990 */ lw     $a1, GOT_bss($gp)
/* 0994 */ addiu  $a2, $zero, 0x15D4
/* 0998 */ addiu  $a0, $a0, %lo(bss_10)
/* 099C */ jalr   $t9
/* 09A0 */ lw     $a1, %lo(bss_0)($a1)
/* 09A4 */ lw     $gp, 0x18($sp)
/* 09A8 */ lw     $a0, GOT_bss($gp)
/* 09AC */ b      .LAAC
/* 09B0 */ addiu  $a0, $a0, %lo(bss_10)
.L9B4:
/* 09B4 */ lw     $t9, GOT_lightIsOverhead($gp)
/* 09B8 */ jalr   $t9
/* 09BC */ nop
/* 09C0 */ lw     $gp, 0x18($sp)
/* 09C4 */ beqz   $v0, .L9F8
/* 09C8 */ lw     $v1, 0x20($sp)
/* 09CC */ lw     $a0, GOT_bss($gp)
/* 09D0 */ addiu  $a0, $a0, %lo(bss_10)
/* 09D4 */ lbu    $t7, 0x2F7($a0)
/* 09D8 */ sll    $t8, $t7, 2
/* 09DC */ addu   $t8, $t8, $t7
/* 09E0 */ sll    $t8, $t8, 2
/* 09E4 */ addu   $v0, $a0, $t8
/* 09E8 */ lh     $t9, 0x1704($v0)
/* 09EC */ ori    $t0, $t9, 0x1
/* 09F0 */ b      .LA20
/* 09F4 */ sh     $t0, 0x1704($v0)
.L9F8:
/* 09F8 */ lw     $a0, GOT_bss($gp)
/* 09FC */ addiu  $a0, $a0, %lo(bss_10)
/* 0A00 */ lbu    $t1, 0x2F7($a0)
/* 0A04 */ sll    $t2, $t1, 2
/* 0A08 */ addu   $t2, $t2, $t1
/* 0A0C */ sll    $t2, $t2, 2
/* 0A10 */ addu   $v0, $a0, $t2
/* 0A14 */ lh     $t3, 0x1704($v0)
/* 0A18 */ andi   $t4, $t3, 0xFFFE
/* 0A1C */ sh     $t4, 0x1704($v0)
.LA20:
/* 0A20 */ lbu    $t5, 0x2F7($a0)
/* 0A24 */ lwc1   $f4, 0x0($v1)
/* 0A28 */ lw     $a1, GOT_bss($gp)
/* 0A2C */ sll    $t6, $t5, 4
/* 0A30 */ addu   $t7, $a0, $t6
/* 0A34 */ swc1   $f4, 0x16D4($t7)
/* 0A38 */ lbu    $t8, 0x2F7($a0)
/* 0A3C */ lwc1   $f6, 0x4($v1)
/* 0A40 */ addiu  $a2, $zero, 0x17AC
/* 0A44 */ sll    $t9, $t8, 4
/* 0A48 */ addu   $t0, $a0, $t9
/* 0A4C */ swc1   $f6, 0x16D8($t0)
/* 0A50 */ lbu    $t1, 0x2F7($a0)
/* 0A54 */ lwc1   $f8, 0x8($v1)
/* 0A58 */ sll    $t2, $t1, 4
/* 0A5C */ addu   $t3, $a0, $t2
/* 0A60 */ swc1   $f8, 0x16DC($t3)
/* 0A64 */ lbu    $t6, 0x2F7($a0)
/* 0A68 */ lh     $t4, 0x26($sp)
/* 0A6C */ sll    $t7, $t6, 4
/* 0A70 */ addu   $t8, $a0, $t7
/* 0A74 */ sra    $t5, $t4, 8
/* 0A78 */ sb     $t5, 0x16E0($t8)
/* 0A7C */ lbu    $t0, 0x2F7($a0)
/* 0A80 */ lw     $t9, 0x2C($sp)
/* 0A84 */ sll    $t1, $t0, 4
/* 0A88 */ addu   $t2, $a0, $t1
/* 0A8C */ sb     $t9, 0x16E1($t2)
/* 0A90 */ lw     $t9, GOT_bcopy($gp)
/* 0A94 */ lw     $a1, %lo(bss_0)($a1)
/* 0A98 */ jalr   $t9
/* 0A9C */ nop
/* 0AA0 */ lw     $gp, 0x18($sp)
/* 0AA4 */ lw     $a0, GOT_bss($gp)
/* 0AA8 */ addiu  $a0, $a0, %lo(bss_10)
.LAAC:
/* 0AAC */ lw     $a1, GOT_bss($gp)
/* 0AB0 */ lw     $a1, %lo(bss_4)($a1)
/* 0AB4 */ beql   $a1, $zero, .LAD4
/* 0AB8 */ lw     $ra, 0x1C($sp)
/* 0ABC */ lw     $t9, GOT_bcopy($gp)
/* 0AC0 */ addiu  $a2, $zero, 0x15D4
/* 0AC4 */ jalr   $t9
/* 0AC8 */ nop
/* 0ACC */ lw     $gp, 0x18($sp)
/* 0AD0 */ lw     $ra, 0x1C($sp)
.LAD4:
/* 0AD4 */ addiu  $sp, $sp, 0x20
/* 0AD8 */ jr     $ra
/* 0ADC */ nop

# Goes back to the last save point.
# export 7
glabel gameplayGoToSavePoint
/* 0AE0 */ lui    $gp, 0x0
/* 0AE4 */ ori    $gp, $gp, 0x0
/* 0AE8 */ nop
/* 0AEC */ addiu  $sp, $sp, -0x20
/* 0AF0 */ sw     $ra, 0x1C($sp)
/* 0AF4 */ sw     $gp, 0x18($sp)
/* 0AF8 */ lw     $t9, GOT_bcopy($gp)
/* 0AFC */ lw     $a0, GOT_bss($gp)
/* 0B00 */ lw     $a1, GOT_bss($gp)
/* 0B04 */ addiu  $a2, $zero, 0x17AC
/* 0B08 */ lw     $a0, %lo(bss_0)($a0)
/* 0B0C */ jalr   $t9
/* 0B10 */ addiu  $a1, $a1, %lo(bss_10)
/* 0B14 */ lw     $gp, 0x18($sp)
/* 0B18 */ lw     $t9, GOT_text($gp)
/* 0B1C */ addiu  $t9, $t9, %lo(gameplayRestart)
/* 0B20 */ jalr   $t9
/* 0B24 */ nop
/* 0B28 */ lw     $gp, 0x18($sp)
/* 0B2C */ lw     $ra, 0x1C($sp)
/* 0B30 */ addiu  $sp, $sp, 0x20
/* 0B34 */ jr     $ra
/* 0B38 */ nop

# Keeps a copy of the state with position, angle and map.
# export 8
glabel gameplaySetRestartPoint
/* 0B3C */ lui    $gp, 0x0
/* 0B40 */ ori    $gp, $gp, 0x0
/* 0B44 */ nop
/* 0B48 */ addiu  $sp, $sp, -0x20
/* 0B4C */ lw     $v1, GOT_bss($gp)
/* 0B50 */ sw     $ra, 0x1C($sp)
/* 0B54 */ sw     $gp, 0x18($sp)
/* 0B58 */ sw     $a0, 0x20($sp)
/* 0B5C */ sw     $a1, 0x24($sp)
/* 0B60 */ sw     $a2, 0x28($sp)
/* 0B64 */ addiu  $v1, $v1, %lo(bss_4)
/* 0B68 */ lw     $a3, 0x0($v1)
/* 0B6C */ addiu  $a0, $zero, 0x17AC
/* 0B70 */ bnez   $a3, .LBA4
/* 0B74 */ nop
/* 0B78 */ lw     $t9, GOT_mmAlloc($gp)
/* 0B7C */ lui    $a1, 0xFFFF
/* 0B80 */ ori    $a1, $a1, 0xFF
/* 0B84 */ jalr   $t9
/* 0B88 */ or     $a2, $zero, $zero
/* 0B8C */ lw     $gp, 0x18($sp)
/* 0B90 */ or     $a3, $v0, $zero
/* 0B94 */ lw     $v1, GOT_bss($gp)
/* 0B98 */ addiu  $v1, $v1, %lo(bss_4)
/* 0B9C */ beqz   $v0, .LCAC
/* 0BA0 */ sw     $v0, 0x0($v1)
.LBA4:
/* 0BA4 */ lw     $t9, GOT_bcopy($gp)
/* 0BA8 */ lw     $a0, GOT_bss($gp)
/* 0BAC */ or     $a1, $a3, $zero
/* 0BB0 */ addiu  $a2, $zero, 0x17AC
/* 0BB4 */ jalr   $t9
/* 0BB8 */ addiu  $a0, $a0, %lo(bss_10)
/* 0BBC */ lw     $gp, 0x18($sp)
/* 0BC0 */ lw     $t9, GOT_lightIsOverhead($gp)
/* 0BC4 */ jalr   $t9
/* 0BC8 */ nop
/* 0BCC */ lw     $gp, 0x18($sp)
/* 0BD0 */ lw     $v1, GOT_bss($gp)
/* 0BD4 */ beqz   $v0, .LC04
/* 0BD8 */ addiu  $v1, $v1, %lo(bss_4)
/* 0BDC */ lw     $a3, 0x0($v1)
/* 0BE0 */ lbu    $t6, 0x2F7($a3)
/* 0BE4 */ sll    $t7, $t6, 2
/* 0BE8 */ addu   $t7, $t7, $t6
/* 0BEC */ sll    $t7, $t7, 2
/* 0BF0 */ addu   $v0, $a3, $t7
/* 0BF4 */ lh     $t8, 0x1704($v0)
/* 0BF8 */ ori    $t9, $t8, 0x1
/* 0BFC */ b      .LC28
/* 0C00 */ sh     $t9, 0x1704($v0)
.LC04:
/* 0C04 */ lw     $a3, 0x0($v1)
/* 0C08 */ lbu    $t0, 0x2F7($a3)
/* 0C0C */ sll    $t1, $t0, 2
/* 0C10 */ addu   $t1, $t1, $t0
/* 0C14 */ sll    $t1, $t1, 2
/* 0C18 */ addu   $v0, $a3, $t1
/* 0C1C */ lh     $t2, 0x1704($v0)
/* 0C20 */ andi   $t3, $t2, 0xFFFE
/* 0C24 */ sh     $t3, 0x1704($v0)
.LC28:
/* 0C28 */ lw     $a3, 0x0($v1)
/* 0C2C */ lw     $v0, 0x20($sp)
/* 0C30 */ lbu    $t4, 0x2F7($a3)
/* 0C34 */ lwc1   $f4, 0x0($v0)
/* 0C38 */ sll    $t5, $t4, 4
/* 0C3C */ addu   $t6, $a3, $t5
/* 0C40 */ swc1   $f4, 0x16D4($t6)
/* 0C44 */ lw     $a3, 0x0($v1)
/* 0C48 */ lwc1   $f6, 0x4($v0)
/* 0C4C */ lbu    $t7, 0x2F7($a3)
/* 0C50 */ sll    $t8, $t7, 4
/* 0C54 */ addu   $t9, $a3, $t8
/* 0C58 */ swc1   $f6, 0x16D8($t9)
/* 0C5C */ lw     $a3, 0x0($v1)
/* 0C60 */ lwc1   $f8, 0x8($v0)
/* 0C64 */ lbu    $t0, 0x2F7($a3)
/* 0C68 */ sll    $t1, $t0, 4
/* 0C6C */ addu   $t2, $a3, $t1
/* 0C70 */ swc1   $f8, 0x16DC($t2)
/* 0C74 */ lw     $a3, 0x0($v1)
/* 0C78 */ lh     $t3, 0x26($sp)
/* 0C7C */ lw     $t0, GOT_bss($gp)
/* 0C80 */ lbu    $t5, 0x2F7($a3)
/* 0C84 */ sra    $t4, $t3, 8
/* 0C88 */ sll    $t6, $t5, 4
/* 0C8C */ addu   $t7, $a3, $t6
/* 0C90 */ sb     $t4, 0x16E0($t7)
/* 0C94 */ lbu    $t0, %lo(bss_307)($t0)
/* 0C98 */ lw     $t9, 0x0($v1)
/* 0C9C */ lw     $t8, 0x28($sp)
/* 0CA0 */ sll    $t1, $t0, 4
/* 0CA4 */ addu   $t2, $t9, $t1
/* 0CA8 */ sb     $t8, 0x16E1($t2)
.LCAC:
/* 0CAC */ lw     $ra, 0x1C($sp)
/* 0CB0 */ addiu  $sp, $sp, 0x20
/* 0CB4 */ jr     $ra
/* 0CB8 */ nop

# Goes back to the restart point if there is one.
# export 9
glabel gameplayGoToRestartPoint
/* 0CBC */ lui    $gp, 0x0
/* 0CC0 */ ori    $gp, $gp, 0x0
/* 0CC4 */ nop
/* 0CC8 */ addiu  $sp, $sp, -0x20
/* 0CCC */ sw     $ra, 0x1C($sp)
/* 0CD0 */ sw     $gp, 0x18($sp)
/* 0CD4 */ lw     $a0, GOT_bss($gp)
/* 0CD8 */ lw     $a0, %lo(bss_4)($a0)
/* 0CDC */ beql   $a0, $zero, .LD14
/* 0CE0 */ lw     $ra, 0x1C($sp)
/* 0CE4 */ lw     $t9, GOT_bcopy($gp)
/* 0CE8 */ lw     $a1, GOT_bss($gp)
/* 0CEC */ addiu  $a2, $zero, 0x17AC
/* 0CF0 */ jalr   $t9
/* 0CF4 */ addiu  $a1, $a1, %lo(bss_10)
/* 0CF8 */ lw     $gp, 0x18($sp)
/* 0CFC */ lw     $t9, GOT_text($gp)
/* 0D00 */ addiu  $t9, $t9, %lo(gameplayRestart)
/* 0D04 */ jalr   $t9
/* 0D08 */ nop
/* 0D0C */ lw     $gp, 0x18($sp)
/* 0D10 */ lw     $ra, 0x1C($sp)
.LD14:
/* 0D14 */ addiu  $sp, $sp, 0x20
/* 0D18 */ jr     $ra
/* 0D1C */ nop

# Frees the restart point.
# export 10
glabel gameplayClearRestartPoint
/* 0D20 */ lui    $gp, 0x0
/* 0D24 */ ori    $gp, $gp, 0x0
/* 0D28 */ nop
/* 0D2C */ addiu  $sp, $sp, -0x20
/* 0D30 */ sw     $ra, 0x1C($sp)
/* 0D34 */ sw     $gp, 0x18($sp)
/* 0D38 */ lw     $a0, GOT_bss($gp)
/* 0D3C */ lw     $a0, %lo(bss_4)($a0)
/* 0D40 */ beql   $a0, $zero, .LD64
/* 0D44 */ lw     $ra, 0x1C($sp)
/* 0D48 */ lw     $t9, GOT_mmFree($gp)
/* 0D4C */ jalr   $t9
/* 0D50 */ nop
/* 0D54 */ lw     $gp, 0x18($sp)
/* 0D58 */ lw     $at, GOT_bss($gp)
/* 0D5C */ sw     $zero, %lo(bss_4)($at)
/* 0D60 */ lw     $ra, 0x1C($sp)
.LD64:
/* 0D64 */ addiu  $sp, $sp, 0x20
/* 0D68 */ jr     $ra
/* 0D6C */ nop

# Is there a restart point?
# export 11
glabel gameplayHasRestartPoint
/* 0D70 */ lui    $gp, 0x0
/* 0D74 */ ori    $gp, $gp, 0x0
/* 0D78 */ nop
/* 0D7C */ lw     $v0, GOT_bss($gp)
/* 0D80 */ lw     $v0, %lo(bss_4)($v0)
/* 0D84 */ sltu   $t6, $zero, $v0
/* 0D88 */ or     $v0, $t6, $zero
/* 0D8C */ jr     $ra
/* 0D90 */ nop

# Loads the map at the saved position and uncovers the screen.
glabel gameplayRestart
/* 0D94 */ lui    $gp, 0x0
/* 0D98 */ ori    $gp, $gp, 0x0
/* 0D9C */ nop
/* 0DA0 */ addiu  $sp, $sp, -0x20
/* 0DA4 */ sw     $ra, 0x1C($sp)
/* 0DA8 */ sw     $gp, 0x18($sp)
/* 0DAC */ addiu  $v0, $zero, -0x1
/* 0DB0 */ lw     $at, GOT_bss($gp)
/* 0DB4 */ lw     $t9, GOT_bzero($gp)
/* 0DB8 */ lw     $a0, GOT_bss($gp)
/* 0DBC */ sb     $v0, %lo(bss_1A48)($at)
/* 0DC0 */ lw     $at, GOT_bss($gp)
/* 0DC4 */ addiu  $a1, $zero, 0x80
/* 0DC8 */ addiu  $a0, $a0, %lo(bss_17BC)
/* 0DCC */ jalr   $t9
/* 0DD0 */ sw     $v0, %lo(bss_1A50)($at)
/* 0DD4 */ lw     $gp, 0x18($sp)
/* 0DD8 */ lw     $t9, GOT_mainUnpause($gp)
/* 0DDC */ jalr   $t9
/* 0DE0 */ nop
/* 0DE4 */ lw     $gp, 0x18($sp)
/* 0DE8 */ lw     $v1, GOT_bss($gp)
/* 0DEC */ lw     $t9, GOT_mainLoadMapAt($gp)
/* 0DF0 */ addiu  $v1, $v1, %lo(bss_10)
/* 0DF4 */ lbu    $t6, 0x2F7($v1)
/* 0DF8 */ sll    $t7, $t6, 4
/* 0DFC */ addu   $v0, $v1, $t7
/* 0E00 */ lwc1   $f12, 0x16D4($v0)
/* 0E04 */ lwc1   $f14, 0x16D8($v0)
/* 0E08 */ jalr   $t9
/* 0E0C */ lw     $a2, 0x16DC($v0)
/* 0E10 */ lw     $gp, 0x18($sp)
/* 0E14 */ lw     $t9, GOT_menuGetCurrent($gp)
/* 0E18 */ jalr   $t9
/* 0E1C */ nop
/* 0E20 */ addiu  $at, $zero, 0x4
/* 0E24 */ beq    $v0, $at, .LE40
/* 0E28 */ lw     $gp, 0x18($sp)
/* 0E2C */ lw     $t9, GOT_menuRequest($gp)
/* 0E30 */ addiu  $a0, $zero, 0x1
/* 0E34 */ jalr   $t9
/* 0E38 */ nop
/* 0E3C */ lw     $gp, 0x18($sp)
.LE40:
/* 0E40 */ lw     $t8, GOT_gDLL_screenfade($gp)
/* 0E44 */ addiu  $a0, $zero, 0x28
/* 0E48 */ addiu  $a1, $zero, 0x1
/* 0E4C */ lw     $t8, 0x0($t8)
/* 0E50 */ lw     $t9, 0x0($t8)
/* 0E54 */ lw     $t9, 0xC($t9)  # gDLL_screenfade[2]
/* 0E58 */ jalr   $t9
/* 0E5C */ nop
/* 0E60 */ lw     $gp, 0x18($sp)
/* 0E64 */ lw     $ra, 0x1C($sp)
/* 0E68 */ addiu  $sp, $sp, 0x20
/* 0E6C */ jr     $ra
/* 0E70 */ nop

# Returns the saved state.
# export 33
glabel gameplayGetState
/* 0E74 */ lui    $gp, 0x0
/* 0E78 */ ori    $gp, $gp, 0x0
/* 0E7C */ nop
/* 0E80 */ lw     $v0, GOT_bss($gp)
/* 0E84 */ addiu  $v0, $v0, %lo(bss_10)
/* 0E88 */ jr     $ra
/* 0E8C */ nop

# Returns which of the two players is played.
# export 28
glabel gameplayGetPlayerNumber
/* 0E90 */ lui    $gp, 0x0
/* 0E94 */ ori    $gp, $gp, 0x0
/* 0E98 */ nop
/* 0E9C */ lw     $v0, GOT_bss($gp)
/* 0EA0 */ lbu    $v0, %lo(bss_307)($v0)
/* 0EA4 */ jr     $ra
/* 0EA8 */ nop

# Sets which of the two players is played.
# export 29
glabel gameplaySetPlayerNumber
/* 0EAC */ lui    $gp, 0x0
/* 0EB0 */ ori    $gp, $gp, 0x0
/* 0EB4 */ nop
/* 0EB8 */ sw     $a0, 0x0($sp)
/* 0EBC */ andi   $t6, $a0, 0xFF
/* 0EC0 */ or     $a0, $t6, $zero
/* 0EC4 */ lw     $at, GOT_bss($gp)
/* 0EC8 */ sb     $a0, %lo(bss_307)($at)
/* 0ECC */ jr     $ra
/* 0ED0 */ nop

# Record of 12 bytes for the player played (life and magic).
# export 34
glabel gameplayGetPlayerStats
/* 0ED4 */ lui    $gp, 0x0
/* 0ED8 */ ori    $gp, $gp, 0x0
/* 0EDC */ nop
/* 0EE0 */ lw     $v1, GOT_bss($gp)
/* 0EE4 */ addiu  $v1, $v1, %lo(bss_10)
/* 0EE8 */ lbu    $t6, 0x2F7($v1)
/* 0EEC */ sll    $t7, $t6, 2
/* 0EF0 */ subu   $t7, $t7, $t6
/* 0EF4 */ sll    $t7, $t7, 2
/* 0EF8 */ addu   $v0, $v1, $t7
/* 0EFC */ jr     $ra
/* 0F00 */ nop

# Saved position of the player played.
# export 35
glabel gameplayGetPlayerPosition
/* 0F04 */ lui    $gp, 0x0
/* 0F08 */ ori    $gp, $gp, 0x0
/* 0F0C */ nop
/* 0F10 */ lw     $v1, GOT_bss($gp)
/* 0F14 */ addiu  $v1, $v1, %lo(bss_10)
/* 0F18 */ lbu    $t6, 0x2F7($v1)
/* 0F1C */ sll    $t7, $t6, 4
/* 0F20 */ addu   $v0, $v1, $t7
/* 0F24 */ addiu  $v0, $v0, 0x16D4
/* 0F28 */ jr     $ra
/* 0F2C */ nop

# Record of 3 bytes for Tricky or Kyte.
# export 36
glabel gameplayGetHelperStats
/* 0F30 */ lui    $gp, 0x0
/* 0F34 */ ori    $gp, $gp, 0x0
/* 0F38 */ nop
/* 0F3C */ lw     $v1, GOT_bss($gp)
/* 0F40 */ addiu  $v1, $v1, %lo(bss_10)
/* 0F44 */ lbu    $t6, 0x2F7($v1)
/* 0F48 */ sll    $t7, $t6, 2
/* 0F4C */ subu   $t7, $t7, $t6
/* 0F50 */ addu   $v0, $v1, $t7
/* 0F54 */ addiu  $v0, $v0, 0x18
/* 0F58 */ jr     $ra
/* 0F5C */ nop

# Saved numbers of light effects.
# export 37
glabel gameplayGetLightState
/* 0F60 */ lui    $gp, 0x0
/* 0F64 */ ori    $gp, $gp, 0x0
/* 0F68 */ nop
/* 0F6C */ lw     $a0, GOT_bss($gp)
/* 0F70 */ addiu  $a0, $a0, %lo(bss_10)
/* 0F74 */ lbu    $v1, 0x2F7($a0)
/* 0F78 */ slti   $at, $v1, 0x2
/* 0F7C */ bnez   $at, .LF90
/* 0F80 */ sll    $t6, $v1, 2
/* 0F84 */ lw     $v0, GOT_bss($gp)
/* 0F88 */ jr     $ra
/* 0F8C */ addiu  $v0, $v0, %lo(bss_1704)
.LF90:
/* 0F90 */ addu   $t6, $t6, $v1
/* 0F94 */ sll    $t6, $t6, 2
/* 0F98 */ addu   $v0, $a0, $t6
/* 0F9C */ addiu  $v0, $v0, 0x16F4
/* 0FA0 */ jr     $ra
/* 0FA4 */ nop

# Saved numbers of day, fog, cloud and weather effects.
# export 38
glabel gameplayGetEnvironmentState
/* 0FA8 */ lui    $gp, 0x0
/* 0FAC */ ori    $gp, $gp, 0x0
/* 0FB0 */ nop
/* 0FB4 */ lw     $a0, GOT_bss($gp)
/* 0FB8 */ addiu  $a0, $a0, %lo(bss_10)
/* 0FBC */ lbu    $v1, 0x2F7($a0)
/* 0FC0 */ slti   $at, $v1, 0x2
/* 0FC4 */ bnez   $at, .LFD8
/* 0FC8 */ sll    $t6, $v1, 6
/* 0FCC */ lw     $v0, GOT_bss($gp)
/* 0FD0 */ jr     $ra
/* 0FD4 */ addiu  $v0, $v0, %lo(bss_172C)
.LFD8:
/* 0FD8 */ addu   $v0, $a0, $t6
/* 0FDC */ addiu  $v0, $v0, 0x171C
/* 0FE0 */ jr     $ra
/* 0FE4 */ nop

# Saved numbers of music effects.
# export 39
glabel gameplayGetMusicState
/* 0FE8 */ lui    $gp, 0x0
/* 0FEC */ ori    $gp, $gp, 0x0
/* 0FF0 */ nop
/* 0FF4 */ lw     $v1, GOT_bss($gp)
/* 0FF8 */ addiu  $v1, $v1, %lo(bss_10)
/* 0FFC */ lbu    $t6, 0x2F7($v1)
/* 1000 */ sll    $t7, $t6, 3
/* 1004 */ addu   $v0, $v1, $t7
/* 1008 */ addiu  $v0, $v0, 0x179C
/* 100C */ jr     $ra
/* 1010 */ nop

# Stores the time at which an object comes back.
# export 24
glabel gameplayAddTimer
/* 1014 */ lui    $gp, 0x0
/* 1018 */ ori    $gp, $gp, 0x0
/* 101C */ nop
/* 1020 */ lw     $a2, GOT_bss($gp)
/* 1024 */ mtc1   $a1, $f12
/* 1028 */ addiu  $a2, $a2, %lo(bss_10)
/* 102C */ lh     $v0, 0x302($a2)
/* 1030 */ addiu  $at, $zero, 0x100
/* 1034 */ beq    $v0, $at, .L1094
/* 1038 */ lui    $at, 0x41A0
/* 103C */ mtc1   $at, $f4
/* 1040 */ lwc1   $f6, 0x2FC($a2)
/* 1044 */ or     $v1, $zero, $zero
/* 1048 */ mul.s  $f12, $f12, $f4
/* 104C */ addiu  $t8, $v0, 0x1
/* 1050 */ blez   $v0, .L107C
/* 1054 */ add.s  $f12, $f12, $f6
/* 1058 */ lw     $a1, GOT_bss($gp)
/* 105C */ addiu  $a1, $a1, %lo(bss_10)
.L1060:
/* 1060 */ lw     $t6, 0xAD4($a1)
/* 1064 */ beql   $a0, $t6, .L1080
/* 1068 */ sll    $t7, $v1, 3
/* 106C */ addiu  $v1, $v1, 0x1
/* 1070 */ slt    $at, $v1, $v0
/* 1074 */ bnez   $at, .L1060
/* 1078 */ addiu  $a1, $a1, 0x8
.L107C:
/* 107C */ sll    $t7, $v1, 3
.L1080:
/* 1080 */ bne    $v1, $v0, .L108C
/* 1084 */ addu   $a1, $a2, $t7
/* 1088 */ sh     $t8, 0x302($a2)
.L108C:
/* 108C */ sw     $a0, 0xAD4($a1)
/* 1090 */ swc1   $f12, 0xAD8($a1)
.L1094:
/* 1094 */ jr     $ra
/* 1098 */ nop

# Is there no timer for this object?
# export 25
glabel gameplayIsTimerDone
/* 109C */ lui    $gp, 0x0
/* 10A0 */ ori    $gp, $gp, 0x0
/* 10A4 */ nop
/* 10A8 */ lw     $v1, GOT_bss($gp)
/* 10AC */ or     $v0, $zero, $zero
/* 10B0 */ lh     $v1, %lo(bss_312)($v1)
/* 10B4 */ blezl  $v1, .L10EC
/* 10B8 */ addiu  $v0, $zero, 0x1
/* 10BC */ lw     $a1, GOT_bss($gp)
/* 10C0 */ addiu  $a1, $a1, %lo(bss_10)
.L10C4:
/* 10C4 */ lw     $t6, 0xAD4($a1)
/* 10C8 */ addiu  $v0, $v0, 0x1
/* 10CC */ slt    $at, $v0, $v1
/* 10D0 */ bne    $a0, $t6, .L10E0
/* 10D4 */ nop
/* 10D8 */ jr     $ra
/* 10DC */ or     $v0, $zero, $zero
.L10E0:
/* 10E0 */ bnez   $at, .L10C4
/* 10E4 */ addiu  $a1, $a1, 0x8
/* 10E8 */ addiu  $v0, $zero, 0x1
.L10EC:
/* 10EC */ jr     $ra
/* 10F0 */ nop

# Time left until an object comes back.
# export 26
glabel gameplayGetTimerLeft
/* 10F4 */ lui    $gp, 0x0
/* 10F8 */ ori    $gp, $gp, 0x0
/* 10FC */ nop
/* 1100 */ lw     $a2, GOT_bss($gp)
/* 1104 */ addiu  $a2, $a2, %lo(bss_10)
/* 1108 */ lh     $v1, 0x302($a2)
/* 110C */ or     $v0, $zero, $zero
/* 1110 */ blezl  $v1, .L1150
/* 1114 */ mtc1   $zero, $f0
/* 1118 */ lw     $a1, GOT_bss($gp)
/* 111C */ addiu  $a1, $a1, %lo(bss_10)
.L1120:
/* 1120 */ lw     $t6, 0xAD4($a1)
/* 1124 */ addiu  $v0, $v0, 0x1
/* 1128 */ slt    $at, $v0, $v1
/* 112C */ bne    $a0, $t6, .L1144
/* 1130 */ nop
/* 1134 */ lwc1   $f4, 0xAD8($a1)
/* 1138 */ lwc1   $f6, 0x2FC($a2)
/* 113C */ jr     $ra
/* 1140 */ sub.s  $f0, $f4, $f6
.L1144:
/* 1144 */ bnez   $at, .L1120
/* 1148 */ addiu  $a1, $a1, 0x8
/* 114C */ mtc1   $zero, $f0
.L1150:
/* 1150 */ nop
/* 1154 */ jr     $ra
/* 1158 */ nop

# Per frame: adds to the play time and drops timers that have run out.
# export 27
glabel gameplayUpdateTimers
/* 115C */ lui    $gp, 0x0
/* 1160 */ ori    $gp, $gp, 0x0
/* 1164 */ nop
/* 1168 */ lw     $a1, GOT_bss($gp)
/* 116C */ addiu  $a1, $a1, %lo(bss_10)
/* 1170 */ lw     $at, GOT_D_8008C958($gp)
/* 1174 */ lwc1   $f4, 0x2FC($a1)
/* 1178 */ lh     $v1, 0x302($a1)
/* 117C */ lwc1   $f6, 0x0($at)
/* 1180 */ add.s  $f8, $f4, $f6
/* 1184 */ blez   $v1, .L1214
/* 1188 */ swc1   $f8, 0x2FC($a1)
/* 118C */ lw     $v0, GOT_bss($gp)
/* 1190 */ addiu  $v0, $v0, %lo(bss_10)
/* 1194 */ lwc1   $f10, 0xAD8($v0)
.L1198:
/* 1198 */ lwc1   $f16, 0x2FC($a1)
/* 119C */ addiu  $t6, $v1, -0x1
/* 11A0 */ c.lt.s $f10, $f16
/* 11A4 */ nop
/* 11A8 */ bc1f   .L11F4
/* 11AC */ nop
/* 11B0 */ sh     $t6, 0x302($a1)
/* 11B4 */ lh     $t7, 0x302($a1)
/* 11B8 */ lw     $t5, GOT_bss($gp)
/* 11BC */ sll    $t8, $t7, 3
/* 11C0 */ addu   $t9, $a1, $t8
/* 11C4 */ lw     $t0, 0xAD4($t9)
/* 11C8 */ addiu  $t5, $t5, %lo(bss_10)
/* 11CC */ sw     $t0, 0xAD4($v0)
/* 11D0 */ lh     $t1, 0x302($a1)
/* 11D4 */ sll    $t2, $t1, 3
/* 11D8 */ addu   $t3, $a1, $t2
/* 11DC */ lwc1   $f18, 0xAD8($t3)
/* 11E0 */ swc1   $f18, 0xAD8($v0)
/* 11E4 */ lh     $v1, 0x302($a1)
/* 11E8 */ sll    $t4, $v1, 3
/* 11EC */ b      .L1208
/* 11F0 */ addu   $a0, $t4, $t5
.L11F4:
/* 11F4 */ lw     $t7, GOT_bss($gp)
/* 11F8 */ sll    $t6, $v1, 3
/* 11FC */ addiu  $v0, $v0, 0x8
/* 1200 */ addiu  $t7, $t7, %lo(bss_10)
/* 1204 */ addu   $a0, $t6, $t7
.L1208:
/* 1208 */ sltu   $at, $v0, $a0
/* 120C */ bnel   $at, $zero, .L1198
/* 1210 */ lwc1   $f10, 0xAD8($v0)
.L1214:
/* 1214 */ jr     $ra
/* 1218 */ nop

# Number of saved object positions.
# export 31
glabel gameplayGetPositionCount
/* 121C */ lui    $gp, 0x0
/* 1220 */ ori    $gp, $gp, 0x0
/* 1224 */ nop
/* 1228 */ lw     $v0, GOT_bss($gp)
/* 122C */ lh     $v0, %lo(bss_310)($v0)
/* 1230 */ jr     $ra
/* 1234 */ nop

# Sets the number of saved object positions.
# export 32
glabel gameplaySetPositionCount
/* 1238 */ lui    $gp, 0x0
/* 123C */ ori    $gp, $gp, 0x0
/* 1240 */ nop
/* 1244 */ lw     $at, GOT_bss($gp)
/* 1248 */ sh     $a0, %lo(bss_310)($at)
/* 124C */ jr     $ra
/* 1250 */ nop

# List of saved object positions.
# export 30
glabel gameplayGetPositions
/* 1254 */ lui    $gp, 0x0
/* 1258 */ ori    $gp, $gp, 0x0
/* 125C */ nop
/* 1260 */ lw     $v0, GOT_bss($gp)
/* 1264 */ addiu  $v0, $v0, %lo(bss_314)
/* 1268 */ jr     $ra
/* 126C */ nop

# Play time as a whole number.
# export 42
glabel gameplayGetPlayTime
/* 1270 */ lui    $gp, 0x0
/* 1274 */ ori    $gp, $gp, 0x0
/* 1278 */ nop
/* 127C */ lw     $at, GOT_bss($gp)
/* 1280 */ cfc1   $t6, $31
/* 1284 */ addiu  $v0, $zero, 0x1
/* 1288 */ ctc1   $v0, $31
/* 128C */ lwc1   $f4, %lo(bss_30C)($at)
/* 1290 */ lui    $at, 0x4F00
/* 1294 */ cvt.w.s $f6, $f4
/* 1298 */ cfc1   $v0, $31
/* 129C */ nop
/* 12A0 */ andi   $v0, $v0, 0x78
/* 12A4 */ beql   $v0, $zero, .L12F4
/* 12A8 */ mfc1   $v0, $f6
/* 12AC */ mtc1   $at, $f6
/* 12B0 */ addiu  $v0, $zero, 0x1
/* 12B4 */ sub.s  $f6, $f4, $f6
/* 12B8 */ ctc1   $v0, $31
/* 12BC */ nop
/* 12C0 */ cvt.w.s $f6, $f6
/* 12C4 */ cfc1   $v0, $31
/* 12C8 */ nop
/* 12CC */ andi   $v0, $v0, 0x78
/* 12D0 */ bnez   $v0, .L12E8
/* 12D4 */ nop
/* 12D8 */ mfc1   $v0, $f6
/* 12DC */ lui    $at, 0x8000
/* 12E0 */ b      .L1300
/* 12E4 */ or     $v0, $v0, $at
.L12E8:
/* 12E8 */ b      .L1300
/* 12EC */ addiu  $v0, $zero, -0x1
/* 12F0 */ mfc1   $v0, $f6
.L12F4:
/* 12F4 */ nop
/* 12F8 */ bltz   $v0, .L12E8
/* 12FC */ nop
.L1300:
/* 1300 */ ctc1   $t6, $31
/* 1304 */ nop
/* 1308 */ nop
/* 130C */ jr     $ra
/* 1310 */ nop

# Clears the state; no slot is chosen.
glabel gameplayClear
/* 1314 */ lui    $gp, 0x0
/* 1318 */ ori    $gp, $gp, 0x0
/* 131C */ nop
/* 1320 */ addiu  $sp, $sp, -0x20
/* 1324 */ sw     $ra, 0x1C($sp)
/* 1328 */ sw     $gp, 0x18($sp)
/* 132C */ lw     $t9, GOT_bzero($gp)
/* 1330 */ lw     $at, GOT_bss($gp)
/* 1334 */ lw     $a0, GOT_bss($gp)
/* 1338 */ addiu  $t6, $zero, -0x1
/* 133C */ addiu  $a1, $zero, 0x182C
/* 1340 */ sb     $t6, %lo(bss_183C)($at)
/* 1344 */ jalr   $t9
/* 1348 */ addiu  $a0, $a0, %lo(bss_10)
/* 134C */ lw     $gp, 0x18($sp)
/* 1350 */ addiu  $a1, $zero, 0x1800
/* 1354 */ lw     $t9, GOT_bzero($gp)
/* 1358 */ lw     $a0, GOT_bss($gp)
/* 135C */ jalr   $t9
/* 1360 */ lw     $a0, %lo(bss_0)($a0)
/* 1364 */ lw     $gp, 0x18($sp)
/* 1368 */ lw     $ra, 0x1C($sp)
/* 136C */ addiu  $sp, $sp, 0x20
/* 1370 */ jr     $ra
/* 1374 */ nop

# Sets which map a number from 0x50 stands for.
# export 17
glabel gameplaySetMapAlias
/* 1378 */ lui    $gp, 0x0
/* 137C */ ori    $gp, $gp, 0x0
/* 1380 */ nop
/* 1384 */ lw     $t6, GOT_bss($gp)
/* 1388 */ addiu  $t6, $t6, %lo(bss_1840)
/* 138C */ addu   $t7, $a1, $t6
/* 1390 */ sb     $a0, -0x50($t7)
/* 1394 */ jr     $ra
/* 1398 */ nop

# Sets the act of a map in its game bits.
# export 16
glabel gameplaySetAct
/* 139C */ lui    $gp, 0x0
/* 13A0 */ ori    $gp, $gp, 0x0
/* 13A4 */ nop
/* 13A8 */ addiu  $sp, $sp, -0x20
/* 13AC */ sw     $ra, 0x1C($sp)
/* 13B0 */ sw     $gp, 0x18($sp)
/* 13B4 */ sw     $a1, 0x24($sp)
/* 13B8 */ or     $a2, $a0, $zero
/* 13BC */ slti   $at, $a2, 0x50
/* 13C0 */ bnez   $at, .L13D8
/* 13C4 */ nop
/* 13C8 */ lw     $t6, GOT_bss($gp)
/* 13CC */ addiu  $t6, $t6, %lo(bss_1840)
/* 13D0 */ addu   $t7, $a2, $t6
/* 13D4 */ lbu    $a2, -0x50($t7)
.L13D8:
/* 13D8 */ lw     $t9, GOT_data($gp)
/* 13DC */ sll    $t8, $a2, 1
/* 13E0 */ lw     $a1, 0x24($sp)
/* 13E4 */ addiu  $t9, $t9, %lo(data_0)
/* 13E8 */ addu   $t0, $t8, $t9
/* 13EC */ lw     $t9, GOT_bitTableSet($gp)
/* 13F0 */ lhu    $a0, 0x0($t0)
/* 13F4 */ sw     $a2, 0x20($sp)
/* 13F8 */ jalr   $t9
/* 13FC */ nop
/* 1400 */ lw     $gp, 0x18($sp)
/* 1404 */ lw     $a0, 0x20($sp)
/* 1408 */ lw     $t1, 0x24($sp)
/* 140C */ lw     $v0, GOT_bss($gp)
/* 1410 */ addiu  $v0, $v0, %lo(bss_1A48)
/* 1414 */ sb     $a0, 0x0($v0)
/* 1418 */ sb     $t1, 0x1($v0)
/* 141C */ lw     $t9, GOT_gameplayReadGroups($gp)
/* 1420 */ jalr   $t9
/* 1424 */ nop
/* 1428 */ lw     $gp, 0x18($sp)
/* 142C */ lw     $ra, 0x1C($sp)
/* 1430 */ addiu  $sp, $sp, 0x20
/* 1434 */ jr     $ra
/* 1438 */ nop

# Act of a map.
# export 15
glabel gameplayGetAct
/* 143C */ lui    $gp, 0x0
/* 1440 */ ori    $gp, $gp, 0x0
/* 1444 */ nop
/* 1448 */ addiu  $sp, $sp, -0x20
/* 144C */ sw     $ra, 0x1C($sp)
/* 1450 */ sw     $gp, 0x18($sp)
/* 1454 */ slti   $at, $a0, 0x50
/* 1458 */ bnez   $at, .L1470
/* 145C */ nop
/* 1460 */ lw     $t6, GOT_bss($gp)
/* 1464 */ addiu  $t6, $t6, %lo(bss_1840)
/* 1468 */ addu   $t7, $a0, $t6
/* 146C */ lbu    $a0, -0x50($t7)
.L1470:
/* 1470 */ lw     $v1, GOT_bss($gp)
/* 1474 */ addiu  $v1, $v1, %lo(bss_1A48)
/* 1478 */ lb     $t8, 0x0($v1)
/* 147C */ beql   $a0, $t8, .L14E0
/* 1480 */ lbu    $v0, 0x1($v1)
/* 1484 */ bltz   $a0, .L14B4
/* 1488 */ sb     $a0, 0x0($v1)
/* 148C */ slti   $at, $a0, 0x78
/* 1490 */ beqz   $at, .L14B4
/* 1494 */ nop
/* 1498 */ lw     $t0, GOT_data($gp)
/* 149C */ sll    $t9, $a0, 1
/* 14A0 */ addiu  $t0, $t0, %lo(data_0)
/* 14A4 */ addu   $t1, $t9, $t0
/* 14A8 */ lhu    $v0, 0x0($t1)
/* 14AC */ bnez   $v0, .L14BC
/* 14B0 */ nop
.L14B4:
/* 14B4 */ b      .L14DC
/* 14B8 */ sb     $zero, 0x1($v1)
.L14BC:
/* 14BC */ lw     $t9, GOT_bitTableGet($gp)
/* 14C0 */ or     $a0, $v0, $zero
/* 14C4 */ jalr   $t9
/* 14C8 */ nop
/* 14CC */ lw     $gp, 0x18($sp)
/* 14D0 */ lw     $v1, GOT_bss($gp)
/* 14D4 */ addiu  $v1, $v1, %lo(bss_1A48)
/* 14D8 */ sb     $v0, 0x1($v1)
.L14DC:
/* 14DC */ lbu    $v0, 0x1($v1)
.L14E0:
/* 14E0 */ lw     $ra, 0x1C($sp)
/* 14E4 */ addiu  $sp, $sp, 0x20
/* 14E8 */ jr     $ra
/* 14EC */ nop

# Is an object group of a map switched on?
# export 18
glabel gameplayIsGroupOn
/* 14F0 */ lui    $gp, 0x0
/* 14F4 */ ori    $gp, $gp, 0x0
/* 14F8 */ nop
/* 14FC */ addiu  $sp, $sp, -0x20
/* 1500 */ sw     $ra, 0x1C($sp)
/* 1504 */ sw     $gp, 0x18($sp)
/* 1508 */ sw     $a1, 0x24($sp)
/* 150C */ or     $a2, $a0, $zero
/* 1510 */ slti   $at, $a2, 0x50
/* 1514 */ bnez   $at, .L152C
/* 1518 */ nop
/* 151C */ lw     $t6, GOT_bss($gp)
/* 1520 */ addiu  $t6, $t6, %lo(bss_1840)
/* 1524 */ addu   $t7, $a2, $t6
/* 1528 */ lbu    $a2, -0x50($t7)
.L152C:
/* 152C */ lw     $v1, GOT_bss($gp)
/* 1530 */ addiu  $v1, $v1, %lo(bss_1A50)
/* 1534 */ lw     $t8, 0x0($v1)
/* 1538 */ beql   $a2, $t8, .L1578
/* 153C */ lw     $t2, 0x4($v1)
/* 1540 */ lw     $t0, GOT_data($gp)
/* 1544 */ sll    $t9, $a2, 1
/* 1548 */ sw     $a2, 0x0($v1)
/* 154C */ addiu  $t0, $t0, %lo(data_F0)
/* 1550 */ addu   $t1, $t9, $t0
/* 1554 */ lw     $t9, GOT_bitTableGet($gp)
/* 1558 */ lhu    $a0, 0x0($t1)
/* 155C */ jalr   $t9
/* 1560 */ nop
/* 1564 */ lw     $gp, 0x18($sp)
/* 1568 */ lw     $v1, GOT_bss($gp)
/* 156C */ addiu  $v1, $v1, %lo(bss_1A50)
/* 1570 */ sw     $v0, 0x4($v1)
/* 1574 */ lw     $t2, 0x4($v1)
.L1578:
/* 1578 */ lw     $t3, 0x24($sp)
/* 157C */ lw     $ra, 0x1C($sp)
/* 1580 */ srav   $t4, $t2, $t3
/* 1584 */ andi   $v0, $t4, 0x1
/* 1588 */ jr     $ra
/* 158C */ addiu  $sp, $sp, 0x20

# Number of the game bit with the object groups of a map.
# export 20
glabel gameplayGetGroupBit
/* 1590 */ lui    $gp, 0x0
/* 1594 */ ori    $gp, $gp, 0x0
/* 1598 */ nop
/* 159C */ lw     $t7, GOT_data($gp)
/* 15A0 */ sll    $t6, $a0, 1
/* 15A4 */ addiu  $t7, $t7, %lo(data_F0)
/* 15A8 */ addu   $t8, $t6, $t7
/* 15AC */ lhu    $v0, 0x0($t8)
/* 15B0 */ jr     $ra
/* 15B4 */ nop

# Copies the object groups of a map from its game bits.
# export 21
glabel gameplayReadGroups
/* 15B8 */ lui    $gp, 0x0
/* 15BC */ ori    $gp, $gp, 0x0
/* 15C0 */ nop
/* 15C4 */ addiu  $sp, $sp, -0x20
/* 15C8 */ sw     $ra, 0x1C($sp)
/* 15CC */ sw     $gp, 0x18($sp)
/* 15D0 */ or     $a1, $a0, $zero
/* 15D4 */ slti   $at, $a1, 0x50
/* 15D8 */ bnez   $at, .L15F0
/* 15DC */ nop
/* 15E0 */ lw     $t6, GOT_bss($gp)
/* 15E4 */ addiu  $t6, $t6, %lo(bss_1840)
/* 15E8 */ addu   $t7, $a1, $t6
/* 15EC */ lbu    $a1, -0x50($t7)
.L15F0:
/* 15F0 */ lw     $t9, GOT_data($gp)
/* 15F4 */ sll    $t8, $a1, 1
/* 15F8 */ addiu  $t9, $t9, %lo(data_F0)
/* 15FC */ addu   $t0, $t8, $t9
/* 1600 */ lw     $t9, GOT_bitTableGet($gp)
/* 1604 */ lhu    $a0, 0x0($t0)
/* 1608 */ sw     $a1, 0x20($sp)
/* 160C */ jalr   $t9
/* 1610 */ nop
/* 1614 */ lw     $gp, 0x18($sp)
/* 1618 */ lw     $a1, 0x20($sp)
/* 161C */ lw     $t2, GOT_bss($gp)
/* 1620 */ sll    $t1, $a1, 2
/* 1624 */ addiu  $t2, $t2, %lo(bss_1868)
/* 1628 */ addu   $t3, $t1, $t2
/* 162C */ sw     $v0, 0x0($t3)
/* 1630 */ lw     $ra, 0x1C($sp)
/* 1634 */ jr     $ra
/* 1638 */ addiu  $sp, $sp, 0x20

# Copy of the object groups of a map.
# export 22
glabel gameplayGetNewGroups
/* 163C */ lui    $gp, 0x0
/* 1640 */ ori    $gp, $gp, 0x0
/* 1644 */ nop
/* 1648 */ slti   $at, $a0, 0x50
/* 164C */ bnez   $at, .L1664
/* 1650 */ nop
/* 1654 */ lw     $t6, GOT_bss($gp)
/* 1658 */ addiu  $t6, $t6, %lo(bss_1840)
/* 165C */ addu   $t7, $a0, $t6
/* 1660 */ lbu    $a0, -0x50($t7)
.L1664:
/* 1664 */ lw     $t9, GOT_bss($gp)
/* 1668 */ sll    $t8, $a0, 2
/* 166C */ addiu  $t9, $t9, %lo(bss_1868)
/* 1670 */ addu   $t0, $t8, $t9
/* 1674 */ lw     $v0, 0x0($t0)
/* 1678 */ jr     $ra
/* 167C */ nop

# Clears that copy.
# export 23
glabel gameplayClearNewGroups
/* 1680 */ lui    $gp, 0x0
/* 1684 */ ori    $gp, $gp, 0x0
/* 1688 */ nop
/* 168C */ slti   $at, $a0, 0x50
/* 1690 */ bnez   $at, .L16A8
/* 1694 */ nop
/* 1698 */ lw     $t6, GOT_bss($gp)
/* 169C */ addiu  $t6, $t6, %lo(bss_1840)
/* 16A0 */ addu   $t7, $a0, $t6
/* 16A4 */ lbu    $a0, -0x50($t7)
.L16A8:
/* 16A8 */ lw     $t9, GOT_bss($gp)
/* 16AC */ sll    $t8, $a0, 2
/* 16B0 */ addiu  $t9, $t9, %lo(bss_1868)
/* 16B4 */ addu   $t0, $t8, $t9
/* 16B8 */ sw     $zero, 0x0($t0)
/* 16BC */ jr     $ra
/* 16C0 */ nop

# Switches an object group of a map on or off.
# export 19
glabel gameplaySetGroup
/* 16C4 */ lui    $gp, 0x0
/* 16C8 */ ori    $gp, $gp, 0x0
/* 16CC */ nop
/* 16D0 */ addiu  $sp, $sp, -0x38
/* 16D4 */ sw     $ra, 0x1C($sp)
/* 16D8 */ sw     $gp, 0x18($sp)
/* 16DC */ sw     $a0, 0x38($sp)
/* 16E0 */ sw     $a1, 0x3C($sp)
/* 16E4 */ lw     $t6, 0x38($sp)
/* 16E8 */ slti   $at, $t6, 0x50
/* 16EC */ bnel   $at, $zero, .L170C
/* 16F0 */ lw     $t1, 0x38($sp)
/* 16F4 */ lw     $t7, GOT_bss($gp)
/* 16F8 */ addiu  $t7, $t7, %lo(bss_1840)
/* 16FC */ addu   $t8, $t6, $t7
/* 1700 */ lbu    $t9, -0x50($t8)
/* 1704 */ sw     $t9, 0x38($sp)
/* 1708 */ lw     $t1, 0x38($sp)
.L170C:
/* 170C */ slti   $at, $t1, 0x78
/* 1710 */ beqz   $at, .L1738
/* 1714 */ nop
/* 1718 */ lw     $t3, GOT_data($gp)
/* 171C */ sll    $t2, $t1, 1
/* 1720 */ addiu  $at, $zero, -0x1
/* 1724 */ addiu  $t3, $t3, %lo(data_F0)
/* 1728 */ addu   $t0, $t2, $t3
/* 172C */ lhu    $a3, 0x0($t0)
/* 1730 */ bnez   $a3, .L1748
/* 1734 */ nop
.L1738:
/* 1738 */ bltzl  $a2, .L1968
/* 173C */ lw     $ra, 0x1C($sp)
/* 1740 */ b      .L1968
/* 1744 */ lw     $ra, 0x1C($sp)
.L1748:
/* 1748 */ bnel   $a2, $at, .L1758
/* 174C */ addiu  $at, $zero, -0x2
/* 1750 */ addiu  $a2, $zero, 0x1
/* 1754 */ addiu  $at, $zero, -0x2
.L1758:
/* 1758 */ bne    $a2, $at, .L1764
/* 175C */ nop
/* 1760 */ or     $a2, $zero, $zero
.L1764:
/* 1764 */ lw     $t9, GOT_bitTableGet($gp)
/* 1768 */ or     $a0, $a3, $zero
/* 176C */ sw     $a2, 0x40($sp)
/* 1770 */ jalr   $t9
/* 1774 */ sw     $t0, 0x28($sp)
/* 1778 */ lw     $t4, 0x40($sp)
/* 177C */ lw     $gp, 0x18($sp)
/* 1780 */ lw     $a0, 0x3C($sp)
/* 1784 */ lw     $t0, 0x28($sp)
/* 1788 */ beqz   $t4, .L17A0
/* 178C */ or     $v1, $v0, $zero
/* 1790 */ addiu  $t5, $zero, 0x1
/* 1794 */ sllv   $a2, $t5, $a0
/* 1798 */ b      .L17B0
/* 179C */ or     $a1, $v0, $a2
.L17A0:
/* 17A0 */ addiu  $t6, $zero, 0x1
/* 17A4 */ sllv   $a2, $t6, $a0
/* 17A8 */ not    $t7, $a2
/* 17AC */ and    $a1, $v0, $t7
.L17B0:
/* 17B0 */ lw     $t9, GOT_bitTableSet($gp)
/* 17B4 */ lhu    $a0, 0x0($t0)
/* 17B8 */ sw     $v1, 0x30($sp)
/* 17BC */ sw     $a1, 0x34($sp)
/* 17C0 */ sw     $a2, 0x20($sp)
/* 17C4 */ jalr   $t9
/* 17C8 */ sw     $t0, 0x28($sp)
/* 17CC */ lw     $gp, 0x18($sp)
/* 17D0 */ lw     $t9, 0x40($sp)
/* 17D4 */ lw     $a1, 0x34($sp)
/* 17D8 */ lw     $v0, GOT_bss($gp)
/* 17DC */ lw     $t8, 0x38($sp)
/* 17E0 */ lw     $v1, 0x30($sp)
/* 17E4 */ addiu  $v0, $v0, %lo(bss_1A50)
/* 17E8 */ lw     $a2, 0x20($sp)
/* 17EC */ lw     $t0, 0x28($sp)
/* 17F0 */ sw     $a1, 0x4($v0)
/* 17F4 */ beqz   $t9, .L18B0
/* 17F8 */ sw     $t8, 0x0($v0)
/* 17FC */ and    $t1, $a2, $v1
/* 1800 */ bnez   $t1, .L1964
/* 1804 */ or     $v1, $zero, $zero
/* 1808 */ lw     $a0, GOT_data($gp)
/* 180C */ lw     $a1, GOT_bss($gp)
/* 1810 */ lhu    $a3, 0x0($t0)
/* 1814 */ addiu  $t0, $zero, 0x78
/* 1818 */ addiu  $a0, $a0, %lo(data_F0)
/* 181C */ addiu  $a1, $a1, %lo(bss_1868)
.L1820:
/* 1820 */ lhu    $t2, 0x0($a0)
/* 1824 */ sll    $t3, $v1, 2
/* 1828 */ sll    $t7, $v1, 2
/* 182C */ bne    $t2, $a3, .L1840
/* 1830 */ addu   $v0, $a1, $t3
/* 1834 */ lw     $t4, 0x0($v0)
/* 1838 */ or     $t5, $t4, $a2
/* 183C */ sw     $t5, 0x0($v0)
.L1840:
/* 1840 */ lhu    $t6, 0x2($a0)
/* 1844 */ addu   $v0, $a1, $t7
/* 1848 */ sll    $t2, $v1, 2
/* 184C */ bnel   $t6, $a3, .L1864
/* 1850 */ lhu    $t1, 0x4($a0)
/* 1854 */ lw     $t8, 0x4($v0)
/* 1858 */ or     $t9, $t8, $a2
/* 185C */ sw     $t9, 0x4($v0)
/* 1860 */ lhu    $t1, 0x4($a0)
.L1864:
/* 1864 */ addu   $v0, $a1, $t2
/* 1868 */ sll    $t6, $v1, 2
/* 186C */ bnel   $t1, $a3, .L1884
/* 1870 */ lhu    $t5, 0x6($a0)
/* 1874 */ lw     $t3, 0x8($v0)
/* 1878 */ or     $t4, $t3, $a2
/* 187C */ sw     $t4, 0x8($v0)
/* 1880 */ lhu    $t5, 0x6($a0)
.L1884:
/* 1884 */ addiu  $v1, $v1, 0x4
/* 1888 */ addu   $v0, $a1, $t6
/* 188C */ bne    $t5, $a3, .L18A0
/* 1890 */ nop
/* 1894 */ lw     $t7, 0xC($v0)
/* 1898 */ or     $t8, $t7, $a2
/* 189C */ sw     $t8, 0xC($v0)
.L18A0:
/* 18A0 */ bne    $v1, $t0, .L1820
/* 18A4 */ addiu  $a0, $a0, 0x8
/* 18A8 */ b      .L1968
/* 18AC */ lw     $ra, 0x1C($sp)
.L18B0:
/* 18B0 */ lw     $a0, GOT_data($gp)
/* 18B4 */ lw     $a1, GOT_bss($gp)
/* 18B8 */ lhu    $a3, 0x0($t0)
/* 18BC */ addiu  $t0, $zero, 0x78
/* 18C0 */ or     $v1, $zero, $zero
/* 18C4 */ addiu  $a0, $a0, %lo(data_F0)
/* 18C8 */ addiu  $a1, $a1, %lo(bss_1868)
.L18CC:
/* 18CC */ lhu    $t9, 0x0($a0)
/* 18D0 */ sll    $t1, $v1, 2
/* 18D4 */ sll    $t6, $v1, 2
/* 18D8 */ bne    $t9, $a3, .L18F0
/* 18DC */ addu   $v0, $a1, $t1
/* 18E0 */ lw     $t2, 0x0($v0)
/* 18E4 */ not    $t3, $a2
/* 18E8 */ and    $t4, $t2, $t3
/* 18EC */ sw     $t4, 0x0($v0)
.L18F0:
/* 18F0 */ lhu    $t5, 0x2($a0)
/* 18F4 */ addu   $v0, $a1, $t6
/* 18F8 */ sll    $t2, $v1, 2
/* 18FC */ bnel   $t5, $a3, .L1918
/* 1900 */ lhu    $t1, 0x4($a0)
/* 1904 */ lw     $t7, 0x4($v0)
/* 1908 */ not    $t8, $a2
/* 190C */ and    $t9, $t7, $t8
/* 1910 */ sw     $t9, 0x4($v0)
/* 1914 */ lhu    $t1, 0x4($a0)
.L1918:
/* 1918 */ addu   $v0, $a1, $t2
/* 191C */ sll    $t7, $v1, 2
/* 1920 */ bnel   $t1, $a3, .L193C
/* 1924 */ lhu    $t6, 0x6($a0)
/* 1928 */ lw     $t3, 0x8($v0)
/* 192C */ not    $t4, $a2
/* 1930 */ and    $t5, $t3, $t4
/* 1934 */ sw     $t5, 0x8($v0)
/* 1938 */ lhu    $t6, 0x6($a0)
.L193C:
/* 193C */ addiu  $v1, $v1, 0x4
/* 1940 */ addu   $v0, $a1, $t7
/* 1944 */ bne    $t6, $a3, .L195C
/* 1948 */ nop
/* 194C */ lw     $t8, 0xC($v0)
/* 1950 */ not    $t9, $a2
/* 1954 */ and    $t1, $t8, $t9
/* 1958 */ sw     $t1, 0xC($v0)
.L195C:
/* 195C */ bne    $v1, $t0, .L18CC
/* 1960 */ addiu  $a0, $a0, 0x8
.L1964:
/* 1964 */ lw     $ra, 0x1C($sp)
.L1968:
/* 1968 */ addiu  $sp, $sp, 0x38
/* 196C */ jr     $ra
/* 1970 */ nop

# Saved contents of the food bag of the player played.
# export 40
glabel gameplayGetFoodbag
/* 1974 */ lui    $gp, 0x0
/* 1978 */ ori    $gp, $gp, 0x0
/* 197C */ nop
/* 1980 */ lw     $v1, GOT_bss($gp)
/* 1984 */ addiu  $v1, $v1, %lo(bss_10)
/* 1988 */ lbu    $t6, 0x2F7($v1)
/* 198C */ sll    $t7, $t6, 2
/* 1990 */ subu   $t7, $t7, $t6
/* 1994 */ sll    $t7, $t7, 2
/* 1998 */ subu   $t7, $t7, $t6
/* 199C */ sll    $t7, $t7, 2
/* 19A0 */ addu   $t7, $t7, $t6
/* 19A4 */ sll    $t7, $t7, 2
/* 19A8 */ addu   $v0, $v1, $t7
/* 19AC */ addiu  $v0, $v0, 0x20
/* 19B0 */ jr     $ra
/* 19B4 */ nop

# Saved contents of the food bag for Tricky or Kyte.
# export 41
glabel gameplayGetSideFoodbag
/* 19B8 */ lui    $gp, 0x0
/* 19BC */ ori    $gp, $gp, 0x0
/* 19C0 */ nop
/* 19C4 */ lw     $v1, GOT_bss($gp)
/* 19C8 */ addiu  $v1, $v1, %lo(bss_10)
/* 19CC */ lbu    $t6, 0x2F7($v1)
/* 19D0 */ sll    $t7, $t6, 2
/* 19D4 */ subu   $t7, $t7, $t6
/* 19D8 */ sll    $t7, $t7, 2
/* 19DC */ subu   $t7, $t7, $t6
/* 19E0 */ sll    $t7, $t7, 2
/* 19E4 */ addu   $t7, $t7, $t6
/* 19E8 */ sll    $t7, $t7, 2
/* 19EC */ addu   $v0, $v1, $t7
/* 19F0 */ addiu  $v0, $v0, 0x188
/* 19F4 */ jr     $ra
/* 19F8 */ nop

# Is the cheat found?
# export 43
glabel gameplayIsCheatFound
/* 19FC */ lui    $gp, 0x0
/* 1A00 */ ori    $gp, $gp, 0x0
/* 1A04 */ nop
/* 1A08 */ sw     $a0, 0x0($sp)
/* 1A0C */ andi   $t6, $a0, 0xFF
/* 1A10 */ or     $a0, $t6, $zero
/* 1A14 */ slti   $at, $a0, 0x20
/* 1A18 */ bnez   $at, .L1A28
/* 1A1C */ or     $v1, $a0, $zero
/* 1A20 */ jr     $ra
/* 1A24 */ or     $v0, $zero, $zero
.L1A28:
/* 1A28 */ lw     $t7, GOT_bss($gp)
/* 1A2C */ addiu  $t9, $zero, 0x1
/* 1A30 */ sllv   $t0, $t9, $v1
/* 1A34 */ lw     $t7, %lo(bss_8)($t7)
/* 1A38 */ lw     $t8, 0x10($t7)
/* 1A3C */ and    $v0, $t8, $t0
/* 1A40 */ jr     $ra
/* 1A44 */ nop

# Marks the cheat as found.
# export 44
glabel gameplaySetCheatFound
/* 1A48 */ lui    $gp, 0x0
/* 1A4C */ ori    $gp, $gp, 0x0
/* 1A50 */ nop
/* 1A54 */ sw     $a0, 0x0($sp)
/* 1A58 */ andi   $t6, $a0, 0xFF
/* 1A5C */ or     $a0, $t6, $zero
/* 1A60 */ slti   $at, $a0, 0x20
/* 1A64 */ beqz   $at, .L1A88
/* 1A68 */ nop
/* 1A6C */ lw     $v1, GOT_bss($gp)
/* 1A70 */ addiu  $t8, $zero, 0x1
/* 1A74 */ sllv   $t9, $t8, $a0
/* 1A78 */ lw     $v1, %lo(bss_8)($v1)
/* 1A7C */ lw     $t7, 0x10($v1)
/* 1A80 */ or     $t0, $t7, $t9
/* 1A84 */ sw     $t0, 0x10($v1)
.L1A88:
/* 1A88 */ jr     $ra
/* 1A8C */ nop

# Is the cheat found and switched on?
# export 45
glabel gameplayIsCheatOn
/* 1A90 */ lui    $gp, 0x0
/* 1A94 */ ori    $gp, $gp, 0x0
/* 1A98 */ nop
/* 1A9C */ sw     $a0, 0x0($sp)
/* 1AA0 */ andi   $t6, $a0, 0xFF
/* 1AA4 */ or     $a0, $t6, $zero
/* 1AA8 */ slti   $at, $a0, 0x20
/* 1AAC */ bnez   $at, .L1ABC
/* 1AB0 */ or     $v1, $a0, $zero
/* 1AB4 */ jr     $ra
/* 1AB8 */ or     $v0, $zero, $zero
.L1ABC:
/* 1ABC */ lw     $a0, GOT_bss($gp)
/* 1AC0 */ addiu  $t7, $zero, 0x1
/* 1AC4 */ sllv   $a1, $t7, $v1
/* 1AC8 */ lw     $a0, %lo(bss_8)($a0)
/* 1ACC */ lw     $t8, 0x10($a0)
/* 1AD0 */ and    $v0, $t8, $a1
/* 1AD4 */ sltu   $t9, $zero, $v0
/* 1AD8 */ beqz   $t9, .L1AF0
/* 1ADC */ or     $v0, $t9, $zero
/* 1AE0 */ lw     $t0, 0x14($a0)
/* 1AE4 */ and    $v0, $t0, $a1
/* 1AE8 */ sltu   $t1, $zero, $v0
/* 1AEC */ or     $v0, $t1, $zero
.L1AF0:
/* 1AF0 */ jr     $ra
/* 1AF4 */ nop

# Switches a cheat on or off if it was found.
# export 46
glabel gameplaySetCheat
/* 1AF8 */ lui    $gp, 0x0
/* 1AFC */ ori    $gp, $gp, 0x0
/* 1B00 */ nop
/* 1B04 */ sw     $a0, 0x0($sp)
/* 1B08 */ andi   $t6, $a0, 0xFF
/* 1B0C */ or     $a0, $t6, $zero
/* 1B10 */ sw     $a1, 0x4($sp)
/* 1B14 */ andi   $a2, $a1, 0xFF
/* 1B18 */ slti   $at, $a0, 0x20
/* 1B1C */ beqz   $at, .L1B70
/* 1B20 */ nop
/* 1B24 */ lw     $v1, GOT_bss($gp)
/* 1B28 */ addiu  $t7, $zero, 0x1
/* 1B2C */ sllv   $a0, $t7, $a0
/* 1B30 */ lw     $v1, %lo(bss_8)($v1)
/* 1B34 */ or     $a1, $a0, $zero
/* 1B38 */ lw     $t8, 0x10($v1)
/* 1B3C */ and    $t9, $t8, $a0
/* 1B40 */ beqz   $t9, .L1B70
/* 1B44 */ nop
/* 1B48 */ beql   $a2, $zero, .L1B64
/* 1B4C */ lw     $t2, 0x14($v1)
/* 1B50 */ lw     $t0, 0x14($v1)
/* 1B54 */ or     $t1, $t0, $a1
/* 1B58 */ jr     $ra
/* 1B5C */ sw     $t1, 0x14($v1)
/* 1B60 */ lw     $t2, 0x14($v1)
.L1B64:
/* 1B64 */ not    $t3, $a0
/* 1B68 */ and    $t4, $t2, $t3
/* 1B6C */ sw     $t4, 0x14($v1)
.L1B70:
/* 1B70 */ jr     $ra
/* 1B74 */ nop

# bit n of the options field after found and active cheats; probably the CINEMA page; never called
# export 47
glabel gameplayIsCinemaFound
/* 1B78 */ lui    $gp, 0x0
/* 1B7C */ ori    $gp, $gp, 0x0
/* 1B80 */ nop
/* 1B84 */ sw     $a0, 0x0($sp)
/* 1B88 */ andi   $t6, $a0, 0xFF
/* 1B8C */ or     $a0, $t6, $zero
/* 1B90 */ slti   $at, $a0, 0x20
/* 1B94 */ bnez   $at, .L1BA4
/* 1B98 */ or     $v1, $a0, $zero
/* 1B9C */ jr     $ra
/* 1BA0 */ or     $v0, $zero, $zero
.L1BA4:
/* 1BA4 */ lw     $t7, GOT_bss($gp)
/* 1BA8 */ addiu  $t9, $zero, 0x1
/* 1BAC */ sllv   $t0, $t9, $v1
/* 1BB0 */ lw     $t7, %lo(bss_8)($t7)
/* 1BB4 */ lw     $t8, 0x18($t7)
/* 1BB8 */ and    $v0, $t8, $t0
/* 1BBC */ jr     $ra
/* 1BC0 */ nop

# sets bit n of the same field; probably for the CINEMA page; never called
# export 48
glabel gameplaySetCinemaFound
/* 1BC4 */ lui    $gp, 0x0
/* 1BC8 */ ori    $gp, $gp, 0x0
/* 1BCC */ nop
/* 1BD0 */ sw     $a0, 0x0($sp)
/* 1BD4 */ andi   $t6, $a0, 0xFF
/* 1BD8 */ or     $a0, $t6, $zero
/* 1BDC */ slti   $at, $a0, 0x20
/* 1BE0 */ beqz   $at, .L1C04
/* 1BE4 */ nop
/* 1BE8 */ lw     $v1, GOT_bss($gp)
/* 1BEC */ addiu  $t8, $zero, 0x1
/* 1BF0 */ sllv   $t9, $t8, $a0
/* 1BF4 */ lw     $v1, %lo(bss_8)($v1)
/* 1BF8 */ lw     $t7, 0x18($v1)
/* 1BFC */ or     $t0, $t7, $t9
/* 1C00 */ sw     $t0, 0x18($v1)
.L1C04:
/* 1C04 */ jr     $ra
/* 1C08 */ nop
/* 1C0C */ nop

dll_rodata
ro_0:
    .asciz "gplayLoadGame error: savegame and backup failed to load.\n"
    .balign 4
    .asciz "gplayLoadOptions error: saveoptions failed to load.\n"
    .balign 4
    .asciz " WARNING : Not Enough Memort for Restart Point "
    .balign 4
    .asciz "\nWARNING gplay : Restart Point Not Set \n"
    .balign 4
    .asciz "gameplay.c: gplayGetCurrentPlayerLactions: playerno overflow\n"
    .balign 4
    .asciz "gameplay.c: gplayGetCurrentPlayerEnvactions: playerno overflow\n"
    .balign 4
    .asciz "gplayAddTime: MAX_TIMESAVES reached\n"
    .balign 4
    .asciz "Error in gplaySetObjGroupStatus (mapno %d, groupno %d)\n"
    .balign 4
    .asciz "CHEAT OUT OF RANGE\n"
    .balign 4
    .asciz "CHEAT OUT OF RANGE\n"
    .balign 4
    .asciz "CHEAT OUT OF RANGE\n"
    .balign 4
    .asciz "CHEAT OUT OF RANGE\n"
    .balign 4
    .asciz "CINEMA OUT OF RANGE\n"
    .balign 4
    .asciz "CINEMA OUT OF RANGE\n"
    .balign 4
ro_230:
    .word 0x4727F800  # 43000f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x076E08EC
    .word 0x04FE00DF
    .word 0x00E000E1
    .word 0x00E100E2
    .word 0x00E300E4
    .word 0x00E500E6
    .word 0x00E700E8
    .word 0x00E900EA
    .word 0x00EB0492
    .word 0x000005D0
    .word 0x000000ED
    .word 0x00ED00ED
    .word 0x00F00000
    .word 0x022900EE
    .word 0x000000EF
    .word 0x00000000
    .word 0x000003EE
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x03490000
    .word 0x04920492
    .word 0x05470000
    .word 0x05D00000
    .word 0x076F0000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_F0:
    .word 0x03E003E0
    .word 0x05DB08ED
    .word 0x050007CE
    .word 0x04800452
    .word 0x0452047B
    .word 0x04AE0405
    .word 0x0458036A
    .word 0x04A6045A
    .word 0x047C0000
    .word 0x042E0493
    .word 0x000005D1
    .word 0x000003AD
    .word 0x03AD03AD
    .word 0x05170373
    .word 0x044303B7
    .word 0x04210000
    .word 0x00000000
    .word 0x00000397
    .word 0x00000000
    .word 0x00000473
    .word 0x00000000
    .word 0x000004A3
    .word 0x00000000
    .word 0x04930493
    .word 0x05480000
    .word 0x05D10601
    .word 0x05DC0000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x03E00000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_1E0:
    .word 0xC65D1568
    .word 0xC2A40000  # -82f
    .word 0xC67344B6
    .word 0x00000000

dll_bss
bss_0: .space 0x4
bss_4: .space 0x4
bss_8: .space 0x8
bss_10: .space 0x10
bss_20: .space 0x2E0
bss_300: .space 0x1
bss_301: .space 0x6
bss_307: .space 0x5
bss_30C: .space 0x4
bss_310: .space 0x2
bss_312: .space 0x2
bss_314: .space 0x13F0
bss_1704: .space 0x28
bss_172C: .space 0x90
bss_17BC: .space 0x80
bss_183C: .space 0x4
bss_1840: .space 0x28
bss_1868: .space 0x1E0
bss_1A48: .space 0x8
bss_1A50: .space 0x10
