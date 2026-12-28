.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* gameInit, then one tick after another for ever. */
glabel mainLoop
    /* 13D70 80013170 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 13D74 80013174 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 13D78 80013178 AFB10018 */  sw         $s1, 0x18($sp)
    /* 13D7C 8001317C AFB00014 */  sw         $s0, 0x14($sp)
    /* 13D80 80013180 AFA40020 */  sw         $a0, 0x20($sp)
    /* 13D84 80013184 0C005166 */  jal        mainWriteDevCart
    /* 13D88 80013188 00000000 */   nop
    /* 13D8C 8001318C 0C004C81 */  jal        gameInit
    /* 13D90 80013190 00000000 */   nop
    /* 13D94 80013194 3C118000 */  lui        $s1, %hi(osMemSize)
    /* 13D98 80013198 26310318 */  addiu      $s1, $s1, %lo(osMemSize)
    /* 13D9C 8001319C 3C100080 */  lui        $s0, (0x800000 >> 16)
  .L800131A0:
    /* 13DA0 800131A0 0C00516B */  jal        mainCheckDevCart
    /* 13DA4 800131A4 00000000 */   nop
    /* 13DA8 800131A8 8E2E0000 */  lw         $t6, 0x0($s1)
    /* 13DAC 800131AC 120E0005 */  beq        $s0, $t6, .L800131C4
    /* 13DB0 800131B0 00000000 */   nop
    /* 13DB4 800131B4 0C004EC1 */  jal        mainTickNoExpansion
    /* 13DB8 800131B8 00000000 */   nop
    /* 13DBC 800131BC 10000003 */  b          .L800131CC
    /* 13DC0 800131C0 00000000 */   nop
  .L800131C4:
    /* 13DC4 800131C4 0C004DED */  jal        mainGameTick
    /* 13DC8 800131C8 00000000 */   nop
  .L800131CC:
    /* 13DCC 800131CC 0C00044C */  jal        mainCountFrame
    /* 13DD0 800131D0 00000000 */   nop
    /* 13DD4 800131D4 1000FFF2 */  b          .L800131A0
    /* 13DD8 800131D8 00000000 */   nop
    /* 13DDC 800131DC 00000000 */  nop
    /* 13DE0 800131E0 00000000 */  nop
    /* 13DE4 800131E4 00000000 */  nop
    /* 13DE8 800131E8 00000000 */  nop
    /* 13DEC 800131EC 00000000 */  nop
    /* 13DF0 800131F0 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 13DF4 800131F4 8FB00014 */  lw         $s0, 0x14($sp)
    /* 13DF8 800131F8 8FB10018 */  lw         $s1, 0x18($sp)
    /* 13DFC 800131FC 03E00008 */  jr         $ra
    /* 13E00 80013200 27BD0020 */   addiu     $sp, $sp, 0x20
endlabel mainLoop

/* One-time set-up of every subsystem, then load the permanent engine DLLs. */
glabel gameInit
    /* 13E04 80013204 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 13E08 80013208 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 13E0C 8001320C 0C005A40 */  jal        mmInit
    /* 13E10 80013210 00000000 */   nop
    /* 13E14 80013214 0C00E8EC */  jal        rzipInit
    /* 13E18 80013218 00000000 */   nop
    /* 13E1C 8001321C 0C004938 */  jal        assetThreadInit
    /* 13E20 80013220 00000000 */   nop
    /* 13E24 80013224 3C028000 */  lui        $v0, %hi(osTvType)
    /* 13E28 80013228 8C420300 */  lw         $v0, %lo(osTvType)($v0)
    /* 13E2C 8001322C 3C04800B */  lui        $a0, %hi(D_800AE6B8)
    /* 13E30 80013230 2484E6B8 */  addiu      $a0, $a0, %lo(D_800AE6B8)
    /* 13E34 80013234 14400003 */  bnez       $v0, .L80013244
    /* 13E38 80013238 3C05800B */   lui       $a1, %hi(D_800B09C0)
    /* 13E3C 8001323C 10000007 */  b          .L8001325C
    /* 13E40 80013240 24020010 */   addiu     $v0, $zero, 0x10
  .L80013244:
    /* 13E44 80013244 24010002 */  addiu      $at, $zero, 0x2
    /* 13E48 80013248 54410004 */  bnel       $v0, $at, .L8001325C
    /* 13E4C 8001324C 24020002 */   addiu     $v0, $zero, 0x2
    /* 13E50 80013250 10000002 */  b          .L8001325C
    /* 13E54 80013254 2402001E */   addiu     $v0, $zero, 0x1E
    /* 13E58 80013258 24020002 */  addiu      $v0, $zero, 0x2
  .L8001325C:
    /* 13E5C 8001325C 240E0001 */  addiu      $t6, $zero, 0x1
    /* 13E60 80013260 AFAE0010 */  sw         $t6, 0x10($sp)
    /* 13E64 80013264 24A509C0 */  addiu      $a1, $a1, %lo(D_800B09C0)
    /* 13E68 80013268 2406000D */  addiu      $a2, $zero, 0xD
    /* 13E6C 8001326C 0C00ED6C */  jal        osCreateScheduler
    /* 13E70 80013270 304700FF */   andi      $a3, $v0, 0xFF
    /* 13E74 80013274 0C0187F1 */  jal        diInit
    /* 13E78 80013278 00000000 */   nop
    /* 13E7C 8001327C 0C00DC24 */  jal        fsInit
    /* 13E80 80013280 00000000 */   nop
    /* 13E84 80013284 3C04800B */  lui        $a0, %hi(D_800AE6B8)
    /* 13E88 80013288 0C00DFC7 */  jal        rcpInitGfxTask
    /* 13E8C 8001328C 2484E6B8 */   addiu     $a0, $a0, %lo(D_800AE6B8)
    /* 13E90 80013290 0C005113 */  jal        mainAllocDrawBuffers
    /* 13E94 80013294 00000000 */   nop
    /* 13E98 80013298 3C02800B */  lui        $v0, %hi(D_800B09C1)
    /* 13E9C 8001329C 300F00FF */  andi       $t7, $zero, 0xFF
    /* 13EA0 800132A0 244209C1 */  addiu      $v0, $v0, %lo(D_800B09C1)
    /* 13EA4 800132A4 000FC080 */  sll        $t8, $t7, 2
    /* 13EA8 800132A8 3C19800B */  lui        $t9, %hi(D_800AE678)
    /* 13EAC 800132AC A0400000 */  sb         $zero, 0x0($v0)
    /* 13EB0 800132B0 0338C821 */  addu       $t9, $t9, $t8
    /* 13EB4 800132B4 8F39E678 */  lw         $t9, %lo(D_800AE678)($t9)
    /* 13EB8 800132B8 3C01800B */  lui        $at, %hi(D_800AE680)
    /* 13EBC 800132BC 0C0040A1 */  jal        joyInitPads
    /* 13EC0 800132C0 AC39E680 */   sw        $t9, %lo(D_800AE680)($at)
    /* 13EC4 800132C4 3C018009 */  lui        $at, %hi(D_8008C948)
    /* 13EC8 800132C8 3C04800B */  lui        $a0, %hi(D_800AE6B8)
    /* 13ECC 800132CC A022C948 */  sb         $v0, %lo(D_8008C948)($at)
    /* 13ED0 800132D0 0C00411B */  jal        joyInit
    /* 13ED4 800132D4 2484E6B8 */   addiu     $a0, $a0, %lo(D_800AE6B8)
    /* 13ED8 800132D8 3C04800B */  lui        $a0, %hi(D_800AE6B8)
    /* 13EDC 800132DC 0C00DD08 */  jal        crashInit
    /* 13EE0 800132E0 2484E6B8 */   addiu     $a0, $a0, %lo(D_800AE6B8)
    /* 13EE4 800132E4 0C00F324 */  jal        texInit
    /* 13EE8 800132E8 00000000 */   nop
    /* 13EEC 800132EC 0C0107A1 */  jal        trackInit
    /* 13EF0 800132F0 00000000 */   nop
    /* 13EF4 800132F4 0C007340 */  jal        lightInit
    /* 13EF8 800132F8 00000000 */   nop
    /* 13EFC 800132FC 0C005F08 */  jal        modelInit
    /* 13F00 80013300 00000000 */   nop
    /* 13F04 80013304 0C002F10 */  jal        dllInit
    /* 13F08 80013308 00000000 */   nop
    /* 13F0C 8001330C 0C008154 */  jal        objInit
    /* 13F10 80013310 00000000 */   nop
    /* 13F14 80013314 0C0182A0 */  jal        diPrintfInit
    /* 13F18 80013318 00000000 */   nop
    /* 13F1C 8001331C 0C014CC0 */  jal        hitTrackInit
    /* 13F20 80013320 00000000 */   nop
    /* 13F24 80013324 0C01351C */  jal        shadowInit
    /* 13F28 80013328 00000000 */   nop
    /* 13F2C 8001332C 0C0171E0 */  jal        footprintInit
    /* 13F30 80013330 00000000 */   nop
    /* 13F34 80013334 0C0031A0 */  jal        fontLoadAll
    /* 13F38 80013338 00000000 */   nop
    /* 13F3C 8001333C 0C003CE0 */  jal        menuInit
    /* 13F40 80013340 00000000 */   nop
    /* 13F44 80013344 3C04800B */  lui        $a0, %hi(D_800AE6B8)
    /* 13F48 80013348 2484E6B8 */  addiu      $a0, $a0, %lo(D_800AE6B8)
    /* 13F4C 8001334C 0C0045C8 */  jal        amInit
    /* 13F50 80013350 2405000E */   addiu     $a1, $zero, 0xE
    /* 13F54 80013354 0C0119DB */  jal        mapInitWorld
    /* 13F58 80013358 00000000 */   nop
    /* 13F5C 8001335C 3C088000 */  lui        $t0, %hi(osMemSize)
    /* 13F60 80013360 8D080318 */  lw         $t0, %lo(osMemSize)($t0)
    /* 13F64 80013364 3C010080 */  lui        $at, (0x800000 >> 16)
    /* 13F68 80013368 11010022 */  beq        $t0, $at, .L800133F4
    /* 13F6C 8001336C 24040005 */   addiu     $a0, $zero, 0x5
    /* 13F70 80013370 0C002F81 */  jal        dllLoad
    /* 13F74 80013374 24050024 */   addiu     $a1, $zero, 0x24
    /* 13F78 80013378 3C038009 */  lui        $v1, %hi(gDLL_amseq)
    /* 13F7C 8001337C 2463C99C */  addiu      $v1, $v1, %lo(gDLL_amseq)
    /* 13F80 80013380 AC620000 */  sw         $v0, 0x0($v1)
    /* 13F84 80013384 3C018009 */  lui        $at, %hi(gDLL_amseq2)
    /* 13F88 80013388 AC22C9A0 */  sw         $v0, %lo(gDLL_amseq2)($at)
    /* 13F8C 8001338C 24040006 */  addiu      $a0, $zero, 0x6
    /* 13F90 80013390 0C002F81 */  jal        dllLoad
    /* 13F94 80013394 24050012 */   addiu     $a1, $zero, 0x12
    /* 13F98 80013398 3C018009 */  lui        $at, %hi(gDLL_amsfx)
    /* 13F9C 8001339C AC22C9A4 */  sw         $v0, %lo(gDLL_amsfx)($at)
    /* 13FA0 800133A0 24040015 */  addiu      $a0, $zero, 0x15
    /* 13FA4 800133A4 0C002F81 */  jal        dllLoad
    /* 13FA8 800133A8 24050005 */   addiu     $a1, $zero, 0x5
    /* 13FAC 800133AC 3C018009 */  lui        $at, %hi(gDLL_gametext)
    /* 13FB0 800133B0 AC22C9D0 */  sw         $v0, %lo(gDLL_gametext)($at)
    /* 13FB4 800133B4 2404001D */  addiu      $a0, $zero, 0x1D
    /* 13FB8 800133B8 0C002F81 */  jal        dllLoad
    /* 13FBC 800133BC 2405002F */   addiu     $a1, $zero, 0x2F
    /* 13FC0 800133C0 3C018009 */  lui        $at, %hi(gDLL_gameplay)
    /* 13FC4 800133C4 AC22C9F4 */  sw         $v0, %lo(gDLL_gameplay)($at)
    /* 13FC8 800133C8 2404001F */  addiu      $a0, $zero, 0x1F
    /* 13FCC 800133CC 0C002F81 */  jal        dllLoad
    /* 13FD0 800133D0 24050002 */   addiu     $a1, $zero, 0x2
    /* 13FD4 800133D4 3C018009 */  lui        $at, %hi(gDLL_savegame)
    /* 13FD8 800133D8 AC22CA00 */  sw         $v0, %lo(gDLL_savegame)($at)
    /* 13FDC 800133DC 2404001C */  addiu      $a0, $zero, 0x1C
    /* 13FE0 800133E0 0C002F81 */  jal        dllLoad
    /* 13FE4 800133E4 24050004 */   addiu     $a1, $zero, 0x4
    /* 13FE8 800133E8 3C018009 */  lui        $at, %hi(gDLL_screenfade)
    /* 13FEC 800133EC 100000C8 */  b          .L80013710
    /* 13FF0 800133F0 AC22C974 */   sw        $v0, %lo(gDLL_screenfade)($at)
  .L800133F4:
    /* 13FF4 800133F4 24040001 */  addiu      $a0, $zero, 0x1
    /* 13FF8 800133F8 0C002F81 */  jal        dllLoad
    /* 13FFC 800133FC 2405000F */   addiu     $a1, $zero, 0xF
    /* 14000 80013400 3C018009 */  lui        $at, %hi(gDLL_hud)
    /* 14004 80013404 AC22C994 */  sw         $v0, %lo(gDLL_hud)($at)
    /* 14008 80013408 24040002 */  addiu      $a0, $zero, 0x2
    /* 1400C 8001340C 0C002F81 */  jal        dllLoad
    /* 14010 80013410 24050017 */   addiu     $a1, $zero, 0x17
    /* 14014 80013414 3C018009 */  lui        $at, %hi(gDLL_camcontrol)
    /* 14018 80013418 AC22C978 */  sw         $v0, %lo(gDLL_camcontrol)($at)
    /* 1401C 8001341C 24040017 */  addiu      $a0, $zero, 0x17
    /* 14020 80013420 0C002F81 */  jal        dllLoad
    /* 14024 80013424 24050008 */   addiu     $a1, $zero, 0x8
    /* 14028 80013428 3C018009 */  lui        $at, %hi(gDLL_dll23)
    /* 1402C 8001342C AC22C9D8 */  sw         $v0, %lo(gDLL_dll23)($at)
    /* 14030 80013430 24040012 */  addiu      $a0, $zero, 0x12
    /* 14034 80013434 0C002F81 */  jal        dllLoad
    /* 14038 80013438 24050016 */   addiu     $a1, $zero, 0x16
    /* 1403C 8001343C 3C018009 */  lui        $at, %hi(gDLL_objfsa)
    /* 14040 80013440 AC22C9C8 */  sw         $v0, %lo(gDLL_objfsa)($at)
    /* 14044 80013444 24040003 */  addiu      $a0, $zero, 0x3
    /* 14048 80013448 0C002F81 */  jal        dllLoad
    /* 1404C 8001344C 2405001D */   addiu     $a1, $zero, 0x1D
    /* 14050 80013450 3C018009 */  lui        $at, %hi(gDLL_animseq)
    /* 14054 80013454 AC22C97C */  sw         $v0, %lo(gDLL_animseq)($at)
    /* 14058 80013458 2404001C */  addiu      $a0, $zero, 0x1C
    /* 1405C 8001345C 0C002F81 */  jal        dllLoad
    /* 14060 80013460 24050004 */   addiu     $a1, $zero, 0x4
    /* 14064 80013464 3C018009 */  lui        $at, %hi(gDLL_screenfade)
    /* 14068 80013468 AC22C974 */  sw         $v0, %lo(gDLL_screenfade)($at)
    /* 1406C 8001346C 24040019 */  addiu      $a0, $zero, 0x19
    /* 14070 80013470 0C002F81 */  jal        dllLoad
    /* 14074 80013474 2405000E */   addiu     $a1, $zero, 0xE
    /* 14078 80013478 3C018009 */  lui        $at, %hi(gDLL_walkgroups)
    /* 1407C 8001347C AC22C9E0 */  sw         $v0, %lo(gDLL_walkgroups)($at)
    /* 14080 80013480 24040007 */  addiu      $a0, $zero, 0x7
    /* 14084 80013484 0C002F81 */  jal        dllLoad
    /* 14088 80013488 2405000F */   addiu     $a1, $zero, 0xF
    /* 1408C 8001348C 3C018009 */  lui        $at, %hi(gDLL_newday)
    /* 14090 80013490 AC22C980 */  sw         $v0, %lo(gDLL_newday)($at)
    /* 14094 80013494 24040008 */  addiu      $a0, $zero, 0x8
    /* 14098 80013498 0C002F81 */  jal        dllLoad
    /* 1409C 8001349C 2405000C */   addiu     $a1, $zero, 0xC
    /* 140A0 800134A0 3C018009 */  lui        $at, %hi(gDLL_newfog)
    /* 140A4 800134A4 AC22C984 */  sw         $v0, %lo(gDLL_newfog)($at)
    /* 140A8 800134A8 24040009 */  addiu      $a0, $zero, 0x9
    /* 140AC 800134AC 0C002F81 */  jal        dllLoad
    /* 140B0 800134B0 24050008 */   addiu     $a1, $zero, 0x8
    /* 140B4 800134B4 3C018009 */  lui        $at, %hi(gDLL_newclouds)
    /* 140B8 800134B8 AC22C988 */  sw         $v0, %lo(gDLL_newclouds)($at)
    /* 140BC 800134BC 2404000A */  addiu      $a0, $zero, 0xA
    /* 140C0 800134C0 0C002F81 */  jal        dllLoad
    /* 140C4 800134C4 24050003 */   addiu     $a1, $zero, 0x3
    /* 140C8 800134C8 3C018009 */  lui        $at, %hi(gDLL_newstars)
    /* 140CC 800134CC AC22C98C */  sw         $v0, %lo(gDLL_newstars)($at)
    /* 140D0 800134D0 2404000C */  addiu      $a0, $zero, 0xC
    /* 140D4 800134D4 0C002F81 */  jal        dllLoad
    /* 140D8 800134D8 2405000A */   addiu     $a1, $zero, 0xA
    /* 140DC 800134DC 3C018009 */  lui        $at, %hi(gDLL_minic)
    /* 140E0 800134E0 AC22C990 */  sw         $v0, %lo(gDLL_minic)($at)
    /* 140E4 800134E4 24040004 */  addiu      $a0, $zero, 0x4
    /* 140E8 800134E8 0C002F81 */  jal        dllLoad
    /* 140EC 800134EC 2405000D */   addiu     $a1, $zero, 0xD
    /* 140F0 800134F0 3C018009 */  lui        $at, %hi(gDLL_race)
    /* 140F4 800134F4 AC22C998 */  sw         $v0, %lo(gDLL_race)($at)
    /* 140F8 800134F8 24040005 */  addiu      $a0, $zero, 0x5
    /* 140FC 800134FC 0C002F81 */  jal        dllLoad
    /* 14100 80013500 24050024 */   addiu     $a1, $zero, 0x24
    /* 14104 80013504 3C038009 */  lui        $v1, %hi(gDLL_amseq)
    /* 14108 80013508 2463C99C */  addiu      $v1, $v1, %lo(gDLL_amseq)
    /* 1410C 8001350C AC620000 */  sw         $v0, 0x0($v1)
    /* 14110 80013510 3C018009 */  lui        $at, %hi(gDLL_amseq2)
    /* 14114 80013514 AC22C9A0 */  sw         $v0, %lo(gDLL_amseq2)($at)
    /* 14118 80013518 24040006 */  addiu      $a0, $zero, 0x6
    /* 1411C 8001351C 0C002F81 */  jal        dllLoad
    /* 14120 80013520 24050012 */   addiu     $a1, $zero, 0x12
    /* 14124 80013524 3C018009 */  lui        $at, %hi(gDLL_amsfx)
    /* 14128 80013528 AC22C9A4 */  sw         $v0, %lo(gDLL_amsfx)($at)
    /* 1412C 8001352C 2404000B */  addiu      $a0, $zero, 0xB
    /* 14130 80013530 0C002F81 */  jal        dllLoad
    /* 14134 80013534 24050007 */   addiu     $a1, $zero, 0x7
    /* 14138 80013538 3C018009 */  lui        $at, %hi(gDLL_newlfx)
    /* 1413C 8001353C AC22C9A8 */  sw         $v0, %lo(gDLL_newlfx)($at)
    /* 14140 80013540 2404000D */  addiu      $a0, $zero, 0xD
    /* 14144 80013544 0C002F81 */  jal        dllLoad
    /* 14148 80013548 2405000A */   addiu     $a1, $zero, 0xA
    /* 1414C 8001354C 3C018009 */  lui        $at, %hi(gDLL_expgfx)
    /* 14150 80013550 AC22C9B4 */  sw         $v0, %lo(gDLL_expgfx)($at)
    /* 14154 80013554 2404000E */  addiu      $a0, $zero, 0xE
    /* 14158 80013558 0C002F81 */  jal        dllLoad
    /* 1415C 8001355C 2405000C */   addiu     $a1, $zero, 0xC
    /* 14160 80013560 3C018009 */  lui        $at, %hi(gDLL_modgfx)
    /* 14164 80013564 AC22C9B8 */  sw         $v0, %lo(gDLL_modgfx)($at)
    /* 14168 80013568 2404000F */  addiu      $a0, $zero, 0xF
    /* 1416C 8001356C 0C002F81 */  jal        dllLoad
    /* 14170 80013570 24050008 */   addiu     $a1, $zero, 0x8
    /* 14174 80013574 3C018009 */  lui        $at, %hi(gDLL_projgfx)
    /* 14178 80013578 AC22C9BC */  sw         $v0, %lo(gDLL_projgfx)($at)
    /* 1417C 8001357C 24040010 */  addiu      $a0, $zero, 0x10
    /* 14180 80013580 0C002F81 */  jal        dllLoad
    /* 14184 80013584 24050003 */   addiu     $a1, $zero, 0x3
    /* 14188 80013588 3C018009 */  lui        $at, %hi(gDLL_partfx_old)
    /* 1418C 8001358C AC22C9C0 */  sw         $v0, %lo(gDLL_partfx_old)($at)
    /* 14190 80013590 24040011 */  addiu      $a0, $zero, 0x11
    /* 14194 80013594 0C002F81 */  jal        dllLoad
    /* 14198 80013598 24050002 */   addiu     $a1, $zero, 0x2
    /* 1419C 8001359C 3C018009 */  lui        $at, %hi(gDLL_partfx)
    /* 141A0 800135A0 AC22C9C4 */  sw         $v0, %lo(gDLL_partfx)($at)
    /* 141A4 800135A4 24040014 */  addiu      $a0, $zero, 0x14
    /* 141A8 800135A8 0C002F81 */  jal        dllLoad
    /* 141AC 800135AC 24050003 */   addiu     $a1, $zero, 0x3
    /* 141B0 800135B0 3C018009 */  lui        $at, %hi(gDLL_screen)
    /* 141B4 800135B4 AC22C9CC */  sw         $v0, %lo(gDLL_screen)($at)
    /* 141B8 800135B8 24040015 */  addiu      $a0, $zero, 0x15
    /* 141BC 800135BC 0C002F81 */  jal        dllLoad
    /* 141C0 800135C0 24050005 */   addiu     $a1, $zero, 0x5
    /* 141C4 800135C4 3C018009 */  lui        $at, %hi(gDLL_gametext)
    /* 141C8 800135C8 AC22C9D0 */  sw         $v0, %lo(gDLL_gametext)($at)
    /* 141CC 800135CC 24040016 */  addiu      $a0, $zero, 0x16
    /* 141D0 800135D0 0C002F81 */  jal        dllLoad
    /* 141D4 800135D4 24050007 */   addiu     $a1, $zero, 0x7
    /* 141D8 800135D8 3C018009 */  lui        $at, %hi(gDLL_subtitles)
    /* 141DC 800135DC AC22C9D4 */  sw         $v0, %lo(gDLL_subtitles)($at)
    /* 141E0 800135E0 24040018 */  addiu      $a0, $zero, 0x18
    /* 141E4 800135E4 0C002F81 */  jal        dllLoad
    /* 141E8 800135E8 24050007 */   addiu     $a1, $zero, 0x7
    /* 141EC 800135EC 3C018009 */  lui        $at, %hi(gDLL_waterfx)
    /* 141F0 800135F0 AC22C9DC */  sw         $v0, %lo(gDLL_waterfx)($at)
    /* 141F4 800135F4 2404001A */  addiu      $a0, $zero, 0x1A
    /* 141F8 800135F8 0C002F81 */  jal        dllLoad
    /* 141FC 800135FC 24050026 */   addiu     $a1, $zero, 0x26
    /* 14200 80013600 3C018009 */  lui        $at, %hi(gDLL_curves)
    /* 14204 80013604 AC22C9E4 */  sw         $v0, %lo(gDLL_curves)($at)
    /* 14208 80013608 2404004A */  addiu      $a0, $zero, 0x4A
    /* 1420C 8001360C 0C002F81 */  jal        dllLoad
    /* 14210 80013610 24050007 */   addiu     $a1, $zero, 0x7
    /* 14214 80013614 3C018009 */  lui        $at, %hi(gDLL_picmenu)
    /* 14218 80013618 AC22C9E8 */  sw         $v0, %lo(gDLL_picmenu)($at)
    /* 1421C 8001361C 2404001B */  addiu      $a0, $zero, 0x1B
    /* 14220 80013620 0C002F81 */  jal        dllLoad
    /* 14224 80013624 24050009 */   addiu     $a1, $zero, 0x9
    /* 14228 80013628 3C018009 */  lui        $at, %hi(gDLL_objcollide)
    /* 1422C 8001362C AC22C9F0 */  sw         $v0, %lo(gDLL_objcollide)($at)
    /* 14230 80013630 2404001D */  addiu      $a0, $zero, 0x1D
    /* 14234 80013634 0C002F81 */  jal        dllLoad
    /* 14238 80013638 24050024 */   addiu     $a1, $zero, 0x24
    /* 1423C 8001363C 3C018009 */  lui        $at, %hi(gDLL_gameplay)
    /* 14240 80013640 AC22C9F4 */  sw         $v0, %lo(gDLL_gameplay)($at)
    /* 14244 80013644 24040038 */  addiu      $a0, $zero, 0x38
    /* 14248 80013648 0C002F81 */  jal        dllLoad
    /* 1424C 8001364C 2405000A */   addiu     $a1, $zero, 0xA
    /* 14250 80013650 3C018009 */  lui        $at, %hi(gDLL_foodbag)
    /* 14254 80013654 AC22C9F8 */  sw         $v0, %lo(gDLL_foodbag)($at)
    /* 14258 80013658 2404001E */  addiu      $a0, $zero, 0x1E
    /* 1425C 8001365C 0C002F81 */  jal        dllLoad
    /* 14260 80013660 24050006 */   addiu     $a1, $zero, 0x6
    /* 14264 80013664 3C018009 */  lui        $at, %hi(gDLL_tasktext)
    /* 14268 80013668 AC22C9FC */  sw         $v0, %lo(gDLL_tasktext)($at)
    /* 1426C 8001366C 2404001F */  addiu      $a0, $zero, 0x1F
    /* 14270 80013670 0C002F81 */  jal        dllLoad
    /* 14274 80013674 24050002 */   addiu     $a1, $zero, 0x2
    /* 14278 80013678 3C018009 */  lui        $at, %hi(gDLL_savegame)
    /* 1427C 8001367C AC22CA00 */  sw         $v0, %lo(gDLL_savegame)($at)
    /* 14280 80013680 24040020 */  addiu      $a0, $zero, 0x20
    /* 14284 80013684 0C002F81 */  jal        dllLoad
    /* 14288 80013688 24050006 */   addiu     $a1, $zero, 0x6
    /* 1428C 8001368C 3C018009 */  lui        $at, %hi(gDLL_partpoints)
    /* 14290 80013690 AC22CA08 */  sw         $v0, %lo(gDLL_partpoints)($at)
    /* 14294 80013694 24040021 */  addiu      $a0, $zero, 0x21
    /* 14298 80013698 0C002F81 */  jal        dllLoad
    /* 1429C 8001369C 24050016 */   addiu     $a1, $zero, 0x16
    /* 142A0 800136A0 3C018009 */  lui        $at, %hi(gDLL_baddiecontrol)
    /* 142A4 800136A4 AC22CA0C */  sw         $v0, %lo(gDLL_baddiecontrol)($at)
    /* 142A8 800136A8 2404003B */  addiu      $a0, $zero, 0x3B
    /* 142AC 800136AC 0C002F81 */  jal        dllLoad
    /* 142B0 800136B0 24050002 */   addiu     $a1, $zero, 0x2
    /* 142B4 800136B4 3C018009 */  lui        $at, %hi(gDLL_minimap)
    /* 142B8 800136B8 AC22CA10 */  sw         $v0, %lo(gDLL_minimap)($at)
    /* 142BC 800136BC 24040036 */  addiu      $a0, $zero, 0x36
    /* 142C0 800136C0 0C002F81 */  jal        dllLoad
    /* 142C4 800136C4 2405000C */   addiu     $a1, $zero, 0xC
    /* 142C8 800136C8 3C018009 */  lui        $at, %hi(gDLL_carryable)
    /* 142CC 800136CC AC22CA14 */  sw         $v0, %lo(gDLL_carryable)($at)
    /* 142D0 800136D0 24040039 */  addiu      $a0, $zero, 0x39
    /* 142D4 800136D4 0C002F81 */  jal        dllLoad
    /* 142D8 800136D8 24050004 */   addiu     $a1, $zero, 0x4
    /* 142DC 800136DC 3C018009 */  lui        $at, %hi(gDLL_flicker)
    /* 142E0 800136E0 AC22C9AC */  sw         $v0, %lo(gDLL_flicker)($at)
    /* 142E4 800136E4 2404003A */  addiu      $a0, $zero, 0x3A
    /* 142E8 800136E8 0C002F81 */  jal        dllLoad
    /* 142EC 800136EC 24050002 */   addiu     $a1, $zero, 0x2
    /* 142F0 800136F0 3C0B8009 */  lui        $t3, %hi(gDLL_tasktext)
    /* 142F4 800136F4 8D6BC9FC */  lw         $t3, %lo(gDLL_tasktext)($t3)
    /* 142F8 800136F8 3C018009 */  lui        $at, %hi(gDLL_lightramp)
    /* 142FC 800136FC AC22C9B0 */  sw         $v0, %lo(gDLL_lightramp)($at)
    /* 14300 80013700 8D6C0000 */  lw         $t4, 0x0($t3)
    /* 14304 80013704 8D990004 */  lw         $t9, 0x4($t4)
    /* 14308 80013708 0320F809 */  jalr       $t9
    /* 1430C 8001370C 00000000 */   nop
  .L80013710:
    /* 14310 80013710 0C005185 */  jal        bitTableInit
    /* 14314 80013714 00000000 */   nop
    /* 14318 80013718 240D0001 */  addiu      $t5, $zero, 0x1
    /* 1431C 8001371C 3C018009 */  lui        $at, %hi(D_8008C96C)
    /* 14320 80013720 0C004706 */  jal        amStartThread
    /* 14324 80013724 A02DC96C */   sb        $t5, %lo(D_8008C96C)($at)
    /* 14328 80013728 0C004889 */  jal        amEmpty2224
    /* 1432C 8001372C 00002025 */   or        $a0, $zero, $zero
    /* 14330 80013730 3C05800B */  lui        $a1, %hi(D_800AE680)
    /* 14334 80013734 24A5E680 */  addiu      $a1, $a1, %lo(D_800AE680)
    /* 14338 80013738 8CA20000 */  lw         $v0, 0x0($a1)
    /* 1433C 8001373C 3C0FE900 */  lui        $t7, (0xE9000000 >> 16)
    /* 14340 80013740 244E0008 */  addiu      $t6, $v0, 0x8
    /* 14344 80013744 ACAE0000 */  sw         $t6, 0x0($a1)
    /* 14348 80013748 AC400004 */  sw         $zero, 0x4($v0)
    /* 1434C 8001374C AC4F0000 */  sw         $t7, 0x0($v0)
    /* 14350 80013750 8CA20000 */  lw         $v0, 0x0($a1)
    /* 14354 80013754 3C08DF00 */  lui        $t0, (0xDF000000 >> 16)
    /* 14358 80013758 24580008 */  addiu      $t8, $v0, 0x8
    /* 1435C 8001375C ACB80000 */  sw         $t8, 0x0($a1)
    /* 14360 80013760 AC400004 */  sw         $zero, 0x4($v0)
    /* 14364 80013764 AC480000 */  sw         $t0, 0x0($v0)
    /* 14368 80013768 0C018CAC */  jal        diRcpTraceInit
    /* 1436C 8001376C 00000000 */   nop
    /* 14370 80013770 0C003D01 */  jal        menuRequest
    /* 14374 80013774 24040002 */   addiu     $a0, $zero, 0x2
    /* 14378 80013778 3C098000 */  lui        $t1, %hi(osMemSize)
    /* 1437C 8001377C 8D290318 */  lw         $t1, %lo(osMemSize)($t1)
    /* 14380 80013780 3C010080 */  lui        $at, (0x800000 >> 16)
    /* 14384 80013784 15210003 */  bne        $t1, $at, .L80013794
    /* 14388 80013788 00000000 */   nop
    /* 1438C 8001378C 0C00501D */  jal        mainChangeMap
    /* 14390 80013790 00000000 */   nop
  .L80013794:
    /* 14394 80013794 0C010748 */  jal        trackSetDepthBuffer
    /* 14398 80013798 00002025 */   or        $a0, $zero, $zero
    /* 1439C 8001379C 0C01071B */  jal        trackSetSky
    /* 143A0 800137A0 00002025 */   or        $a0, $zero, $zero
    /* 143A4 800137A4 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 143A8 800137A8 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 143AC 800137AC 03E00008 */  jr         $ra
    /* 143B0 800137B0 00000000 */   nop
endlabel gameInit

/* One frame of the game; brackets its work with diRcpTrace("main/main.c", line). */
glabel mainGameTick
    /* 143B4 800137B4 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 143B8 800137B8 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 143BC 800137BC AFB00018 */  sw         $s0, 0x18($sp)
    /* 143C0 800137C0 24040000 */  addiu      $a0, $zero, 0x0
    /* 143C4 800137C4 0C01F83C */  jal        osSetTime
    /* 143C8 800137C8 24050000 */   addiu     $a1, $zero, 0x0
    /* 143CC 800137CC 0C018CC0 */  jal        diRcpTraceSwap
    /* 143D0 800137D0 00000000 */   nop
    /* 143D4 800137D4 3C08800B */  lui        $t0, %hi(D_800B09C1)
    /* 143D8 800137D8 250809C1 */  addiu      $t0, $t0, %lo(D_800B09C1)
    /* 143DC 800137DC 910E0000 */  lbu        $t6, 0x0($t0)
    /* 143E0 800137E0 3C10800B */  lui        $s0, %hi(D_800AE680)
    /* 143E4 800137E4 3C04800B */  lui        $a0, %hi(D_800AE678)
    /* 143E8 800137E8 000E7880 */  sll        $t7, $t6, 2
    /* 143EC 800137EC 2610E680 */  addiu      $s0, $s0, %lo(D_800AE680)
    /* 143F0 800137F0 008F2021 */  addu       $a0, $a0, $t7
    /* 143F4 800137F4 8C84E678 */  lw         $a0, %lo(D_800AE678)($a0)
    /* 143F8 800137F8 8E050000 */  lw         $a1, 0x0($s0)
    /* 143FC 800137FC 0C00DDE0 */  jal        rcpSendGfxTask
    /* 14400 80013800 00003025 */   or        $a2, $zero, $zero
    /* 14404 80013804 3C08800B */  lui        $t0, %hi(D_800B09C1)
    /* 14408 80013808 250809C1 */  addiu      $t0, $t0, %lo(D_800B09C1)
    /* 1440C 8001380C 91180000 */  lbu        $t8, 0x0($t0)
    /* 14410 80013810 3C0A800B */  lui        $t2, %hi(D_800AE678)
    /* 14414 80013814 3C0B800B */  lui        $t3, %hi(D_800AE688)
    /* 14418 80013818 3B190001 */  xori       $t9, $t8, 0x1
    /* 1441C 8001381C 332300FF */  andi       $v1, $t9, 0xFF
    /* 14420 80013820 00034880 */  sll        $t1, $v1, 2
    /* 14424 80013824 A1190000 */  sb         $t9, 0x0($t0)
    /* 14428 80013828 01495021 */  addu       $t2, $t2, $t1
    /* 1442C 8001382C 8D4AE678 */  lw         $t2, %lo(D_800AE678)($t2)
    /* 14430 80013830 01695821 */  addu       $t3, $t3, $t1
    /* 14434 80013834 3C0C800B */  lui        $t4, %hi(D_800AE698)
    /* 14438 80013838 AE0A0000 */  sw         $t2, 0x0($s0)
    /* 1443C 8001383C 8D6BE688 */  lw         $t3, %lo(D_800AE688)($t3)
    /* 14440 80013840 01896021 */  addu       $t4, $t4, $t1
    /* 14444 80013844 8D8CE698 */  lw         $t4, %lo(D_800AE698)($t4)
    /* 14448 80013848 3C01800B */  lui        $at, %hi(D_800AE690)
    /* 1444C 8001384C 3C0D800B */  lui        $t5, %hi(D_800AE6A8)
    /* 14450 80013850 01A96821 */  addu       $t5, $t5, $t1
    /* 14454 80013854 AC2BE690 */  sw         $t3, %lo(D_800AE690)($at)
    /* 14458 80013858 8DADE6A8 */  lw         $t5, %lo(D_800AE6A8)($t5)
    /* 1445C 8001385C 3C01800B */  lui        $at, %hi(D_800AE6A0)
    /* 14460 80013860 AC2CE6A0 */  sw         $t4, %lo(D_800AE6A0)($at)
    /* 14464 80013864 3C01800B */  lui        $at, %hi(D_800AE6B0)
    /* 14468 80013868 3C06800A */  lui        $a2, %hi(D_80099130)
    /* 1446C 8001386C AC2DE6B0 */  sw         $t5, %lo(D_800AE6B0)($at)
    /* 14470 80013870 8E040000 */  lw         $a0, 0x0($s0)
    /* 14474 80013874 24C69130 */  addiu      $a2, $a2, %lo(D_80099130)
    /* 14478 80013878 00002825 */  or         $a1, $zero, $zero
    /* 1447C 8001387C 0C018CCC */  jal        diRcpTrace
    /* 14480 80013880 2407028E */   addiu     $a3, $zero, 0x28E
    /* 14484 80013884 02002025 */  or         $a0, $s0, $zero
    /* 14488 80013888 00002825 */  or         $a1, $zero, $zero
    /* 1448C 8001388C 0C00F314 */  jal        dlSetSegment
    /* 14490 80013890 3C068000 */   lui       $a2, (0x80000000 >> 16)
    /* 14494 80013894 3C06800C */  lui        $a2, %hi(D_800BCCAC)
    /* 14498 80013898 8CC6CCAC */  lw         $a2, %lo(D_800BCCAC)($a2)
    /* 1449C 8001389C 02002025 */  or         $a0, $s0, $zero
    /* 144A0 800138A0 0C00F314 */  jal        dlSetSegment
    /* 144A4 800138A4 24050001 */   addiu     $a1, $zero, 0x1
    /* 144A8 800138A8 3C06800C */  lui        $a2, %hi(D_800BCCB4)
    /* 144AC 800138AC 8CC6CCB4 */  lw         $a2, %lo(D_800BCCB4)($a2)
    /* 144B0 800138B0 02002025 */  or         $a0, $s0, $zero
    /* 144B4 800138B4 0C00F314 */  jal        dlSetSegment
    /* 144B8 800138B8 24050002 */   addiu     $a1, $zero, 0x2
    /* 144BC 800138BC 3C058009 */  lui        $a1, %hi(D_8008C950)
    /* 144C0 800138C0 90A5C950 */  lbu        $a1, %lo(D_8008C950)($a1)
    /* 144C4 800138C4 0C00FA7C */  jal        pictureEffectRun
    /* 144C8 800138C8 02002025 */   or        $a0, $s0, $zero
    /* 144CC 800138CC 0C0103F4 */  jal        dlResetTexture
    /* 144D0 800138D0 00000000 */   nop
    /* 144D4 800138D4 0C00F6D7 */  jal        texResetState
    /* 144D8 800138D8 00000000 */   nop
    /* 144DC 800138DC 3C048009 */  lui        $a0, %hi(D_80092A90)
    /* 144E0 800138E0 8C842A90 */  lw         $a0, %lo(D_80092A90)($a0)
    /* 144E4 800138E4 908E0028 */  lbu        $t6, 0x28($a0)
    /* 144E8 800138E8 51C00009 */  beql       $t6, $zero, .L80013910
    /* 144EC 800138EC 8E020000 */   lw        $v0, 0x0($s0)
    /* 144F0 800138F0 A0800028 */  sb         $zero, 0x28($a0)
    /* 144F4 800138F4 8E020000 */  lw         $v0, 0x0($s0)
    /* 144F8 800138F8 3C18E700 */  lui        $t8, (0xE7000000 >> 16)
    /* 144FC 800138FC 244F0008 */  addiu      $t7, $v0, 0x8
    /* 14500 80013900 AE0F0000 */  sw         $t7, 0x0($s0)
    /* 14504 80013904 AC400004 */  sw         $zero, 0x4($v0)
    /* 14508 80013908 AC580000 */  sw         $t8, 0x0($v0)
    /* 1450C 8001390C 8E020000 */  lw         $v0, 0x0($s0)
  .L80013910:
    /* 14510 80013910 3C09FE00 */  lui        $t1, (0xFE000000 >> 16)
    /* 14514 80013914 3C0A0200 */  lui        $t2, (0x2000000 >> 16)
    /* 14518 80013918 24590008 */  addiu      $t9, $v0, 0x8
    /* 1451C 8001391C AE190000 */  sw         $t9, 0x0($s0)
    /* 14520 80013920 AC4A0004 */  sw         $t2, 0x4($v0)
    /* 14524 80013924 AC490000 */  sw         $t1, 0x0($v0)
    /* 14528 80013928 0C00DFB2 */  jal        rcpResetState
    /* 1452C 8001392C 02002025 */   or        $a0, $s0, $zero
    /* 14530 80013930 24030002 */  addiu      $v1, $zero, 0x2
    /* 14534 80013934 0C010757 */  jal        trackUsesDepthBuffer
    /* 14538 80013938 A3A30027 */   sb        $v1, 0x27($sp)
    /* 1453C 8001393C 14400003 */  bnez       $v0, .L8001394C
    /* 14540 80013940 93A30027 */   lbu       $v1, 0x27($sp)
    /* 14544 80013944 10000006 */  b          .L80013960
    /* 14548 80013948 00001825 */   or        $v1, $zero, $zero
  .L8001394C:
    /* 1454C 8001394C 0C01075D */  jal        trackHasSky
    /* 14550 80013950 A3A30027 */   sb        $v1, 0x27($sp)
    /* 14554 80013954 14400002 */  bnez       $v0, .L80013960
    /* 14558 80013958 93A30027 */   lbu       $v1, 0x27($sp)
    /* 1455C 8001395C 24030003 */  addiu      $v1, $zero, 0x3
  .L80013960:
    /* 14560 80013960 3C05800B */  lui        $a1, %hi(D_800AE690)
    /* 14564 80013964 24A5E690 */  addiu      $a1, $a1, %lo(D_800AE690)
    /* 14568 80013968 02002025 */  or         $a0, $s0, $zero
    /* 1456C 8001396C 0C00DE85 */  jal        rcpClearBuffers
    /* 14570 80013970 00603025 */   or        $a2, $v1, $zero
    /* 14574 80013974 0C001C5E */  jal        voxAgeCache
    /* 14578 80013978 00000000 */   nop
    /* 1457C 8001397C 0C004F60 */  jal        mainRunFrame
    /* 14580 80013980 00000000 */   nop
    /* 14584 80013984 0C004877 */  jal        amControl
    /* 14588 80013988 00000000 */   nop
    /* 1458C 8001398C 3C0B8009 */  lui        $t3, %hi(gDLL_screenfade)
    /* 14590 80013990 8D6BC974 */  lw         $t3, %lo(gDLL_screenfade)($t3)
    /* 14594 80013994 3C05800B */  lui        $a1, %hi(D_800AE690)
    /* 14598 80013998 3C06800B */  lui        $a2, %hi(D_800AE6A0)
    /* 1459C 8001399C 8D6C0000 */  lw         $t4, 0x0($t3)
    /* 145A0 800139A0 24C6E6A0 */  addiu      $a2, $a2, %lo(D_800AE6A0)
    /* 145A4 800139A4 24A5E690 */  addiu      $a1, $a1, %lo(D_800AE690)
    /* 145A8 800139A8 8D990004 */  lw         $t9, 0x4($t4)
    /* 145AC 800139AC 02002025 */  or         $a0, $s0, $zero
    /* 145B0 800139B0 0320F809 */  jalr       $t9
    /* 145B4 800139B4 00000000 */   nop
    /* 145B8 800139B8 3C0D8009 */  lui        $t5, %hi(gDLL_subtitles)
    /* 145BC 800139BC 8DADC9D4 */  lw         $t5, %lo(gDLL_subtitles)($t5)
    /* 145C0 800139C0 02002025 */  or         $a0, $s0, $zero
    /* 145C4 800139C4 8DAE0000 */  lw         $t6, 0x0($t5)
    /* 145C8 800139C8 8DD9001C */  lw         $t9, 0x1C($t6)
    /* 145CC 800139CC 0320F809 */  jalr       $t9
    /* 145D0 800139D0 00000000 */   nop
    /* 145D4 800139D4 0C000F2F */  jal        camUpdate
    /* 145D8 800139D8 00000000 */   nop
    /* 145DC 800139DC 0C004A79 */  jal        assetTick
    /* 145E0 800139E0 00000000 */   nop
    /* 145E4 800139E4 0C0182E5 */  jal        diPrintfFlush
    /* 145E8 800139E8 02002025 */   or        $a0, $s0, $zero
    /* 145EC 800139EC 8E020000 */  lw         $v0, 0x0($s0)
    /* 145F0 800139F0 3C18E900 */  lui        $t8, (0xE9000000 >> 16)
    /* 145F4 800139F4 244F0008 */  addiu      $t7, $v0, 0x8
    /* 145F8 800139F8 AE0F0000 */  sw         $t7, 0x0($s0)
    /* 145FC 800139FC AC400004 */  sw         $zero, 0x4($v0)
    /* 14600 80013A00 AC580000 */  sw         $t8, 0x0($v0)
    /* 14604 80013A04 8E020000 */  lw         $v0, 0x0($s0)
    /* 14608 80013A08 3C0ADF00 */  lui        $t2, (0xDF000000 >> 16)
    /* 1460C 80013A0C 24490008 */  addiu      $t1, $v0, 0x8
    /* 14610 80013A10 AE090000 */  sw         $t1, 0x0($s0)
    /* 14614 80013A14 AC400004 */  sw         $zero, 0x4($v0)
    /* 14618 80013A18 AC4A0000 */  sw         $t2, 0x0($v0)
    /* 1461C 80013A1C 0C00DE49 */  jal        rcpWaitGfxTask
    /* 14620 80013A20 00000000 */   nop
    /* 14624 80013A24 0C0082EE */  jal        objFreeQueued
    /* 14628 80013A28 00000000 */   nop
    /* 1462C 80013A2C 0C005CD1 */  jal        mmTick
    /* 14630 80013A30 00000000 */   nop
    /* 14634 80013A34 3C0B800B */  lui        $t3, %hi(D_800B09C2)
    /* 14638 80013A38 816B09C2 */  lb         $t3, %lo(D_800B09C2)($t3)
    /* 1463C 80013A3C 15600003 */  bnez       $t3, .L80013A4C
    /* 14640 80013A40 00000000 */   nop
    /* 14644 80013A44 0C00068F */  jal        camUpdateOverride
    /* 14648 80013A48 00000000 */   nop
  .L80013A4C:
    /* 1464C 80013A4C 0C017684 */  jal        viSwap
    /* 14650 80013A50 00002025 */   or        $a0, $zero, $zero
    /* 14654 80013A54 3C048009 */  lui        $a0, %hi(D_8008C950)
    /* 14658 80013A58 304300FF */  andi       $v1, $v0, 0xFF
    /* 1465C 80013A5C 2484C950 */  addiu      $a0, $a0, %lo(D_8008C950)
    /* 14660 80013A60 28610007 */  slti       $at, $v1, 0x7
    /* 14664 80013A64 14200004 */  bnez       $at, .L80013A78
    /* 14668 80013A68 A0820000 */   sb        $v0, 0x0($a0)
    /* 1466C 80013A6C 240C0006 */  addiu      $t4, $zero, 0x6
    /* 14670 80013A70 A08C0000 */  sb         $t4, 0x0($a0)
    /* 14674 80013A74 318300FF */  andi       $v1, $t4, 0xFF
  .L80013A78:
    /* 14678 80013A78 44832000 */  mtc1       $v1, $f4
    /* 1467C 80013A7C 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 14680 80013A80 44811000 */  mtc1       $at, $f2
    /* 14684 80013A84 3C028009 */  lui        $v0, %hi(D_8008C958)
    /* 14688 80013A88 3C048009 */  lui        $a0, %hi(D_8008C95C)
    /* 1468C 80013A8C 2484C95C */  addiu      $a0, $a0, %lo(D_8008C95C)
    /* 14690 80013A90 2442C958 */  addiu      $v0, $v0, %lo(D_8008C958)
    /* 14694 80013A94 04610005 */  bgez       $v1, .L80013AAC
    /* 14698 80013A98 468021A0 */   cvt.s.w   $f6, $f4
    /* 1469C 80013A9C 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 146A0 80013AA0 44814000 */  mtc1       $at, $f8
    /* 146A4 80013AA4 00000000 */  nop
    /* 146A8 80013AA8 46083180 */  add.s      $f6, $f6, $f8
  .L80013AAC:
    /* 146AC 80013AAC E4460000 */  swc1       $f6, 0x0($v0)
    /* 146B0 80013AB0 C4400000 */  lwc1       $f0, 0x0($v0)
    /* 146B4 80013AB4 3C018009 */  lui        $at, %hi(D_8008C960)
    /* 146B8 80013AB8 46001283 */  div.s      $f10, $f2, $f0
    /* 146BC 80013ABC E42AC960 */  swc1       $f10, %lo(D_8008C960)($at)
    /* 146C0 80013AC0 3C018009 */  lui        $at, %hi(D_8008C954)
    /* 146C4 80013AC4 A023C954 */  sb         $v1, %lo(D_8008C954)($at)
    /* 146C8 80013AC8 E4800000 */  swc1       $f0, 0x0($a0)
    /* 146CC 80013ACC C4900000 */  lwc1       $f16, 0x0($a0)
    /* 146D0 80013AD0 3C018009 */  lui        $at, %hi(D_8008C964)
    /* 146D4 80013AD4 46101483 */  div.s      $f18, $f2, $f16
    /* 146D8 80013AD8 0C00501D */  jal        mainChangeMap
    /* 146DC 80013ADC E432C964 */   swc1      $f18, %lo(D_8008C964)($at)
    /* 146E0 80013AE0 3C04800A */  lui        $a0, %hi(D_8009913C)
    /* 146E4 80013AE4 2484913C */  addiu      $a0, $a0, %lo(D_8009913C)
    /* 146E8 80013AE8 0C018C4B */  jal        diRecordStep
    /* 146EC 80013AEC 2405037C */   addiu     $a1, $zero, 0x37C
    /* 146F0 80013AF0 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 146F4 80013AF4 8FB00018 */  lw         $s0, 0x18($sp)
    /* 146F8 80013AF8 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 146FC 80013AFC 03E00008 */  jr         $ra
    /* 14700 80013B00 00000000 */   nop
endlabel mainGameTick

/* The tick used without the 8 MB Expansion Pak: only menu, fade and loading. */
glabel mainTickNoExpansion
    /* 14704 80013B04 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 14708 80013B08 AFB00018 */  sw         $s0, 0x18($sp)
    /* 1470C 80013B0C 3C10800B */  lui        $s0, %hi(D_800AE680)
    /* 14710 80013B10 3C07800B */  lui        $a3, %hi(D_800B09C1)
    /* 14714 80013B14 24E709C1 */  addiu      $a3, $a3, %lo(D_800B09C1)
    /* 14718 80013B18 2610E680 */  addiu      $s0, $s0, %lo(D_800AE680)
    /* 1471C 80013B1C AFBF001C */  sw         $ra, 0x1C($sp)
    /* 14720 80013B20 90EE0000 */  lbu        $t6, 0x0($a3)
    /* 14724 80013B24 3C04800B */  lui        $a0, %hi(D_800AE678)
    /* 14728 80013B28 8E050000 */  lw         $a1, 0x0($s0)
    /* 1472C 80013B2C 000E7880 */  sll        $t7, $t6, 2
    /* 14730 80013B30 008F2021 */  addu       $a0, $a0, $t7
    /* 14734 80013B34 8C84E678 */  lw         $a0, %lo(D_800AE678)($a0)
    /* 14738 80013B38 0C00DDE0 */  jal        rcpSendGfxTask
    /* 1473C 80013B3C 00003025 */   or        $a2, $zero, $zero
    /* 14740 80013B40 3C07800B */  lui        $a3, %hi(D_800B09C1)
    /* 14744 80013B44 24E709C1 */  addiu      $a3, $a3, %lo(D_800B09C1)
    /* 14748 80013B48 90F80000 */  lbu        $t8, 0x0($a3)
    /* 1474C 80013B4C 3C09800B */  lui        $t1, %hi(D_800AE678)
    /* 14750 80013B50 3C0A800B */  lui        $t2, %hi(D_800AE688)
    /* 14754 80013B54 3B190001 */  xori       $t9, $t8, 0x1
    /* 14758 80013B58 332300FF */  andi       $v1, $t9, 0xFF
    /* 1475C 80013B5C 00034080 */  sll        $t0, $v1, 2
    /* 14760 80013B60 A0F90000 */  sb         $t9, 0x0($a3)
    /* 14764 80013B64 01284821 */  addu       $t1, $t1, $t0
    /* 14768 80013B68 8D29E678 */  lw         $t1, %lo(D_800AE678)($t1)
    /* 1476C 80013B6C 01485021 */  addu       $t2, $t2, $t0
    /* 14770 80013B70 3C0B800B */  lui        $t3, %hi(D_800AE698)
    /* 14774 80013B74 AE090000 */  sw         $t1, 0x0($s0)
    /* 14778 80013B78 8D4AE688 */  lw         $t2, %lo(D_800AE688)($t2)
    /* 1477C 80013B7C 01685821 */  addu       $t3, $t3, $t0
    /* 14780 80013B80 8D6BE698 */  lw         $t3, %lo(D_800AE698)($t3)
    /* 14784 80013B84 3C01800B */  lui        $at, %hi(D_800AE690)
    /* 14788 80013B88 3C0C800B */  lui        $t4, %hi(D_800AE6A8)
    /* 1478C 80013B8C AC2AE690 */  sw         $t2, %lo(D_800AE690)($at)
    /* 14790 80013B90 3C01800B */  lui        $at, %hi(D_800AE6A0)
    /* 14794 80013B94 01886021 */  addu       $t4, $t4, $t0
    /* 14798 80013B98 8D8CE6A8 */  lw         $t4, %lo(D_800AE6A8)($t4)
    /* 1479C 80013B9C AC2BE6A0 */  sw         $t3, %lo(D_800AE6A0)($at)
    /* 147A0 80013BA0 3C01800B */  lui        $at, %hi(D_800AE6B0)
    /* 147A4 80013BA4 02002025 */  or         $a0, $s0, $zero
    /* 147A8 80013BA8 00002825 */  or         $a1, $zero, $zero
    /* 147AC 80013BAC 3C068000 */  lui        $a2, (0x80000000 >> 16)
    /* 147B0 80013BB0 0C00F314 */  jal        dlSetSegment
    /* 147B4 80013BB4 AC2CE6B0 */   sw        $t4, %lo(D_800AE6B0)($at)
    /* 147B8 80013BB8 3C06800C */  lui        $a2, %hi(D_800BCCAC)
    /* 147BC 80013BBC 8CC6CCAC */  lw         $a2, %lo(D_800BCCAC)($a2)
    /* 147C0 80013BC0 02002025 */  or         $a0, $s0, $zero
    /* 147C4 80013BC4 0C00F314 */  jal        dlSetSegment
    /* 147C8 80013BC8 24050001 */   addiu     $a1, $zero, 0x1
    /* 147CC 80013BCC 3C06800C */  lui        $a2, %hi(D_800BCCB4)
    /* 147D0 80013BD0 8CC6CCB4 */  lw         $a2, %lo(D_800BCCB4)($a2)
    /* 147D4 80013BD4 02002025 */  or         $a0, $s0, $zero
    /* 147D8 80013BD8 0C00F314 */  jal        dlSetSegment
    /* 147DC 80013BDC 24050002 */   addiu     $a1, $zero, 0x2
    /* 147E0 80013BE0 0C0103F4 */  jal        dlResetTexture
    /* 147E4 80013BE4 00000000 */   nop
    /* 147E8 80013BE8 0C00F6D7 */  jal        texResetState
    /* 147EC 80013BEC 00000000 */   nop
    /* 147F0 80013BF0 3C048009 */  lui        $a0, %hi(D_80092A90)
    /* 147F4 80013BF4 8C842A90 */  lw         $a0, %lo(D_80092A90)($a0)
    /* 147F8 80013BF8 908D0028 */  lbu        $t5, 0x28($a0)
    /* 147FC 80013BFC 51A00009 */  beql       $t5, $zero, .L80013C24
    /* 14800 80013C00 8E020000 */   lw        $v0, 0x0($s0)
    /* 14804 80013C04 A0800028 */  sb         $zero, 0x28($a0)
    /* 14808 80013C08 8E020000 */  lw         $v0, 0x0($s0)
    /* 1480C 80013C0C 3C0FE700 */  lui        $t7, (0xE7000000 >> 16)
    /* 14810 80013C10 244E0008 */  addiu      $t6, $v0, 0x8
    /* 14814 80013C14 AE0E0000 */  sw         $t6, 0x0($s0)
    /* 14818 80013C18 AC400004 */  sw         $zero, 0x4($v0)
    /* 1481C 80013C1C AC4F0000 */  sw         $t7, 0x0($v0)
    /* 14820 80013C20 8E020000 */  lw         $v0, 0x0($s0)
  .L80013C24:
    /* 14824 80013C24 3C19FE00 */  lui        $t9, (0xFE000000 >> 16)
    /* 14828 80013C28 3C080200 */  lui        $t0, (0x2000000 >> 16)
    /* 1482C 80013C2C 24580008 */  addiu      $t8, $v0, 0x8
    /* 14830 80013C30 AE180000 */  sw         $t8, 0x0($s0)
    /* 14834 80013C34 AC480004 */  sw         $t0, 0x4($v0)
    /* 14838 80013C38 AC590000 */  sw         $t9, 0x0($v0)
    /* 1483C 80013C3C 0C00DFB2 */  jal        rcpResetState
    /* 14840 80013C40 02002025 */   or        $a0, $s0, $zero
    /* 14844 80013C44 0C003D5D */  jal        menuControl
    /* 14848 80013C48 00000000 */   nop
    /* 1484C 80013C4C 3C05800B */  lui        $a1, %hi(D_800AE690)
    /* 14850 80013C50 3C06800B */  lui        $a2, %hi(D_800AE6A0)
    /* 14854 80013C54 3C07800B */  lui        $a3, %hi(D_800AE6B0)
    /* 14858 80013C58 24E7E6B0 */  addiu      $a3, $a3, %lo(D_800AE6B0)
    /* 1485C 80013C5C 24C6E6A0 */  addiu      $a2, $a2, %lo(D_800AE6A0)
    /* 14860 80013C60 24A5E690 */  addiu      $a1, $a1, %lo(D_800AE690)
    /* 14864 80013C64 0C003D81 */  jal        menuDraw
    /* 14868 80013C68 02002025 */   or        $a0, $s0, $zero
    /* 1486C 80013C6C 0C004A79 */  jal        assetTick
    /* 14870 80013C70 00000000 */   nop
    /* 14874 80013C74 3C098009 */  lui        $t1, %hi(gDLL_screenfade)
    /* 14878 80013C78 8D29C974 */  lw         $t1, %lo(gDLL_screenfade)($t1)
    /* 1487C 80013C7C 3C05800B */  lui        $a1, %hi(D_800AE690)
    /* 14880 80013C80 3C06800B */  lui        $a2, %hi(D_800AE6A0)
    /* 14884 80013C84 8D2A0000 */  lw         $t2, 0x0($t1)
    /* 14888 80013C88 24C6E6A0 */  addiu      $a2, $a2, %lo(D_800AE6A0)
    /* 1488C 80013C8C 24A5E690 */  addiu      $a1, $a1, %lo(D_800AE690)
    /* 14890 80013C90 8D590004 */  lw         $t9, 0x4($t2)
    /* 14894 80013C94 02002025 */  or         $a0, $s0, $zero
    /* 14898 80013C98 0320F809 */  jalr       $t9
    /* 1489C 80013C9C 00000000 */   nop
    /* 148A0 80013CA0 8E020000 */  lw         $v0, 0x0($s0)
    /* 148A4 80013CA4 3C0CE900 */  lui        $t4, (0xE9000000 >> 16)
    /* 148A8 80013CA8 244B0008 */  addiu      $t3, $v0, 0x8
    /* 148AC 80013CAC AE0B0000 */  sw         $t3, 0x0($s0)
    /* 148B0 80013CB0 AC400004 */  sw         $zero, 0x4($v0)
    /* 148B4 80013CB4 AC4C0000 */  sw         $t4, 0x0($v0)
    /* 148B8 80013CB8 8E020000 */  lw         $v0, 0x0($s0)
    /* 148BC 80013CBC 3C0EDF00 */  lui        $t6, (0xDF000000 >> 16)
    /* 148C0 80013CC0 244D0008 */  addiu      $t5, $v0, 0x8
    /* 148C4 80013CC4 AE0D0000 */  sw         $t5, 0x0($s0)
    /* 148C8 80013CC8 AC400004 */  sw         $zero, 0x4($v0)
    /* 148CC 80013CCC AC4E0000 */  sw         $t6, 0x0($v0)
    /* 148D0 80013CD0 0C00DE49 */  jal        rcpWaitGfxTask
    /* 148D4 80013CD4 00000000 */   nop
    /* 148D8 80013CD8 0C005CD1 */  jal        mmTick
    /* 148DC 80013CDC 00000000 */   nop
    /* 148E0 80013CE0 0C017684 */  jal        viSwap
    /* 148E4 80013CE4 00002025 */   or        $a0, $zero, $zero
    /* 148E8 80013CE8 3C048009 */  lui        $a0, %hi(D_8008C950)
    /* 148EC 80013CEC 304300FF */  andi       $v1, $v0, 0xFF
    /* 148F0 80013CF0 2484C950 */  addiu      $a0, $a0, %lo(D_8008C950)
    /* 148F4 80013CF4 28610007 */  slti       $at, $v1, 0x7
    /* 148F8 80013CF8 14200004 */  bnez       $at, .L80013D0C
    /* 148FC 80013CFC A0820000 */   sb        $v0, 0x0($a0)
    /* 14900 80013D00 240F0006 */  addiu      $t7, $zero, 0x6
    /* 14904 80013D04 A08F0000 */  sb         $t7, 0x0($a0)
    /* 14908 80013D08 31E300FF */  andi       $v1, $t7, 0xFF
  .L80013D0C:
    /* 1490C 80013D0C 44832000 */  mtc1       $v1, $f4
    /* 14910 80013D10 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 14914 80013D14 44811000 */  mtc1       $at, $f2
    /* 14918 80013D18 3C028009 */  lui        $v0, %hi(D_8008C958)
    /* 1491C 80013D1C 3C048009 */  lui        $a0, %hi(D_8008C95C)
    /* 14920 80013D20 2484C95C */  addiu      $a0, $a0, %lo(D_8008C95C)
    /* 14924 80013D24 2442C958 */  addiu      $v0, $v0, %lo(D_8008C958)
    /* 14928 80013D28 04610005 */  bgez       $v1, .L80013D40
    /* 1492C 80013D2C 468021A0 */   cvt.s.w   $f6, $f4
    /* 14930 80013D30 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 14934 80013D34 44814000 */  mtc1       $at, $f8
    /* 14938 80013D38 00000000 */  nop
    /* 1493C 80013D3C 46083180 */  add.s      $f6, $f6, $f8
  .L80013D40:
    /* 14940 80013D40 E4460000 */  swc1       $f6, 0x0($v0)
    /* 14944 80013D44 C4400000 */  lwc1       $f0, 0x0($v0)
    /* 14948 80013D48 3C018009 */  lui        $at, %hi(D_8008C960)
    /* 1494C 80013D4C 46001283 */  div.s      $f10, $f2, $f0
    /* 14950 80013D50 E42AC960 */  swc1       $f10, %lo(D_8008C960)($at)
    /* 14954 80013D54 3C018009 */  lui        $at, %hi(D_8008C954)
    /* 14958 80013D58 A023C954 */  sb         $v1, %lo(D_8008C954)($at)
    /* 1495C 80013D5C E4800000 */  swc1       $f0, 0x0($a0)
    /* 14960 80013D60 C4900000 */  lwc1       $f16, 0x0($a0)
    /* 14964 80013D64 3C018009 */  lui        $at, %hi(D_8008C964)
    /* 14968 80013D68 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 1496C 80013D6C 46101483 */  div.s      $f18, $f2, $f16
    /* 14970 80013D70 E432C964 */  swc1       $f18, %lo(D_8008C964)($at)
    /* 14974 80013D74 8FB00018 */  lw         $s0, 0x18($sp)
    /* 14978 80013D78 03E00008 */  jr         $ra
    /* 1497C 80013D7C 27BD0020 */   addiu     $sp, $sp, 0x20
endlabel mainTickNoExpansion

/* Game logic and drawing of one frame: camera, menu, objects, track. */
glabel mainRunFrame
    /* 14980 80013D80 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 14984 80013D84 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 14988 80013D88 00002025 */  or         $a0, $zero, $zero
    /* 1498C 80013D8C 0C004497 */  jal        joyMaskButtons
    /* 14990 80013D90 24050900 */   addiu     $a1, $zero, 0x900
    /* 14994 80013D94 3C0E8009 */  lui        $t6, %hi(gDLL_camcontrol)
    /* 14998 80013D98 8DCEC978 */  lw         $t6, %lo(gDLL_camcontrol)($t6)
    /* 1499C 80013D9C 8DCF0000 */  lw         $t7, 0x0($t6)
    /* 149A0 80013DA0 8DF90050 */  lw         $t9, 0x50($t7)
    /* 149A4 80013DA4 0320F809 */  jalr       $t9
    /* 149A8 80013DA8 00000000 */   nop
    /* 149AC 80013DAC 3C188009 */  lui        $t8, %hi(gDLL_subtitles)
    /* 149B0 80013DB0 8F18C9D4 */  lw         $t8, %lo(gDLL_subtitles)($t8)
    /* 149B4 80013DB4 8F080000 */  lw         $t0, 0x0($t8)
    /* 149B8 80013DB8 8D190018 */  lw         $t9, 0x18($t0)
    /* 149BC 80013DBC 0320F809 */  jalr       $t9
    /* 149C0 80013DC0 00000000 */   nop
    /* 149C4 80013DC4 0C003D5D */  jal        menuControl
    /* 149C8 80013DC8 00000000 */   nop
    /* 149CC 80013DCC 54400076 */  bnel       $v0, $zero, .L80013FA8
    /* 149D0 80013DD0 8FBF001C */   lw        $ra, 0x1C($sp)
    /* 149D4 80013DD4 0C004354 */  jal        joyGetPressed
    /* 149D8 80013DD8 00002025 */   or        $a0, $zero, $zero
    /* 149DC 80013DDC 3C03800B */  lui        $v1, %hi(D_800B09C2)
    /* 149E0 80013DE0 806309C2 */  lb         $v1, %lo(D_800B09C2)($v1)
    /* 149E4 80013DE4 AFA20024 */  sw         $v0, 0x24($sp)
    /* 149E8 80013DE8 10600005 */  beqz       $v1, .L80013E00
    /* 149EC 80013DEC 3C04800B */   lui       $a0, %hi(D_800AE680)
    /* 149F0 80013DF0 0C00E370 */  jal        rcpDrawBackdrop
    /* 149F4 80013DF4 2484E680 */   addiu     $a0, $a0, %lo(D_800AE680)
    /* 149F8 80013DF8 3C03800B */  lui        $v1, %hi(D_800B09C2)
    /* 149FC 80013DFC 806309C2 */  lb         $v1, %lo(D_800B09C2)($v1)
  .L80013E00:
    /* 14A00 80013E00 14600026 */  bnez       $v1, .L80013E9C
    /* 14A04 80013E04 00000000 */   nop
    /* 14A08 80013E08 0C0081DE */  jal        objUpdateAll
    /* 14A0C 80013E0C 00000000 */   nop
    /* 14A10 80013E10 0C01085D */  jal        trackUpdateScenery
    /* 14A14 80013E14 00002025 */   or        $a0, $zero, $zero
    /* 14A18 80013E18 0C00068B */  jal        camOverrideIsOn
    /* 14A1C 80013E1C 00000000 */   nop
    /* 14A20 80013E20 14400016 */  bnez       $v0, .L80013E7C
    /* 14A24 80013E24 3C098009 */   lui       $t1, %hi(D_8008C94C)
    /* 14A28 80013E28 8129C94C */  lb         $t1, %lo(D_8008C94C)($t1)
    /* 14A2C 80013E2C 15200013 */  bnez       $t1, .L80013E7C
    /* 14A30 80013E30 00000000 */   nop
    /* 14A34 80013E34 0C0050FF */  jal        mainPauseIsBlocked
    /* 14A38 80013E38 00000000 */   nop
    /* 14A3C 80013E3C 1440000F */  bnez       $v0, .L80013E7C
    /* 14A40 80013E40 8FAA0024 */   lw        $t2, 0x24($sp)
    /* 14A44 80013E44 314B1000 */  andi       $t3, $t2, 0x1000
    /* 14A48 80013E48 1160000C */  beqz       $t3, .L80013E7C
    /* 14A4C 80013E4C 00000000 */   nop
    /* 14A50 80013E50 0C0051FB */  jal        bitTableGet
    /* 14A54 80013E54 2404044F */   addiu     $a0, $zero, 0x44F
    /* 14A58 80013E58 14400008 */  bnez       $v0, .L80013E7C
    /* 14A5C 80013E5C 240C0001 */   addiu     $t4, $zero, 0x1
    /* 14A60 80013E60 3C01800B */  lui        $at, %hi(D_800B09C2)
    /* 14A64 80013E64 A02C09C2 */  sb         $t4, %lo(D_800B09C2)($at)
    /* 14A68 80013E68 00002025 */  or         $a0, $zero, $zero
    /* 14A6C 80013E6C 0C004497 */  jal        joyMaskButtons
    /* 14A70 80013E70 24051000 */   addiu     $a1, $zero, 0x1000
    /* 14A74 80013E74 0C003D01 */  jal        menuRequest
    /* 14A78 80013E78 24040008 */   addiu     $a0, $zero, 0x8
  .L80013E7C:
    /* 14A7C 80013E7C 3C0D8009 */  lui        $t5, %hi(gDLL_gameplay)
    /* 14A80 80013E80 8DADC9F4 */  lw         $t5, %lo(gDLL_gameplay)($t5)
    /* 14A84 80013E84 8DAE0000 */  lw         $t6, 0x0($t5)
    /* 14A88 80013E88 8DD90070 */  lw         $t9, 0x70($t6)
    /* 14A8C 80013E8C 0320F809 */  jalr       $t9
    /* 14A90 80013E90 00000000 */   nop
    /* 14A94 80013E94 10000003 */  b          .L80013EA4
    /* 14A98 80013E98 00000000 */   nop
  .L80013E9C:
    /* 14A9C 80013E9C 0C008292 */  jal        objTickMorphs
    /* 14AA0 80013EA0 00000000 */   nop
  .L80013EA4:
    /* 14AA4 80013EA4 3C0F800B */  lui        $t7, %hi(D_800B09C2)
    /* 14AA8 80013EA8 81EF09C2 */  lb         $t7, %lo(D_800B09C2)($t7)
    /* 14AAC 80013EAC 15E00003 */  bnez       $t7, .L80013EBC
    /* 14AB0 80013EB0 00000000 */   nop
    /* 14AB4 80013EB4 0C005328 */  jal        playerTrailRecord
    /* 14AB8 80013EB8 00000000 */   nop
  .L80013EBC:
    /* 14ABC 80013EBC 0C003D71 */  jal        menuUpdate
    /* 14AC0 80013EC0 00000000 */   nop
    /* 14AC4 80013EC4 0C01647B */  jal        hitLinesRebuild
    /* 14AC8 80013EC8 00000000 */   nop
    /* 14ACC 80013ECC 0C01299F */  jal        trackUpdateViewpoints
    /* 14AD0 80013ED0 00000000 */   nop
    /* 14AD4 80013ED4 0C011AF2 */  jal        trackUpdateLoaded
    /* 14AD8 80013ED8 00000000 */   nop
    /* 14ADC 80013EDC 0C008437 */  jal        objApplyHeldParents
    /* 14AE0 80013EE0 00000000 */   nop
    /* 14AE4 80013EE4 3C188009 */  lui        $t8, %hi(gDLL_race)
    /* 14AE8 80013EE8 8F18C998 */  lw         $t8, %lo(gDLL_race)($t8)
    /* 14AEC 80013EEC 8F080000 */  lw         $t0, 0x0($t8)
    /* 14AF0 80013EF0 8D19003C */  lw         $t9, 0x3C($t0)
    /* 14AF4 80013EF4 0320F809 */  jalr       $t9
    /* 14AF8 80013EF8 00000000 */   nop
    /* 14AFC 80013EFC 3C09800B */  lui        $t1, %hi(D_800B09C2)
    /* 14B00 80013F00 812909C2 */  lb         $t1, %lo(D_800B09C2)($t1)
    /* 14B04 80013F04 3C06800B */  lui        $a2, %hi(D_800AE6A0)
    /* 14B08 80013F08 24C6E6A0 */  addiu      $a2, $a2, %lo(D_800AE6A0)
    /* 14B0C 80013F0C 15200009 */  bnez       $t1, .L80013F34
    /* 14B10 80013F10 3C07800B */   lui       $a3, %hi(D_800AE6B0)
    /* 14B14 80013F14 24E7E6B0 */  addiu      $a3, $a3, %lo(D_800AE6B0)
    /* 14B18 80013F18 3C04800B */  lui        $a0, %hi(D_800AE680)
    /* 14B1C 80013F1C 3C05800B */  lui        $a1, %hi(D_800AE690)
    /* 14B20 80013F20 24A5E690 */  addiu      $a1, $a1, %lo(D_800AE690)
    /* 14B24 80013F24 2484E680 */  addiu      $a0, $a0, %lo(D_800AE680)
    /* 14B28 80013F28 AFA70014 */  sw         $a3, 0x14($sp)
    /* 14B2C 80013F2C 0C010897 */  jal        trackDrawStart
    /* 14B30 80013F30 AFA60010 */   sw        $a2, 0x10($sp)
  .L80013F34:
    /* 14B34 80013F34 3C0A8009 */  lui        $t2, %hi(gDLL_screen)
    /* 14B38 80013F38 8D4AC9CC */  lw         $t2, %lo(gDLL_screen)($t2)
    /* 14B3C 80013F3C 3C04800B */  lui        $a0, %hi(D_800AE680)
    /* 14B40 80013F40 2484E680 */  addiu      $a0, $a0, %lo(D_800AE680)
    /* 14B44 80013F44 8D4B0000 */  lw         $t3, 0x0($t2)
    /* 14B48 80013F48 8D79000C */  lw         $t9, 0xC($t3)
    /* 14B4C 80013F4C 0320F809 */  jalr       $t9
    /* 14B50 80013F50 00000000 */   nop
    /* 14B54 80013F54 3C04800B */  lui        $a0, %hi(D_800AE680)
    /* 14B58 80013F58 3C05800B */  lui        $a1, %hi(D_800AE690)
    /* 14B5C 80013F5C 3C06800B */  lui        $a2, %hi(D_800AE6A0)
    /* 14B60 80013F60 3C07800B */  lui        $a3, %hi(D_800AE6B0)
    /* 14B64 80013F64 24E7E6B0 */  addiu      $a3, $a3, %lo(D_800AE6B0)
    /* 14B68 80013F68 24C6E6A0 */  addiu      $a2, $a2, %lo(D_800AE6A0)
    /* 14B6C 80013F6C 24A5E690 */  addiu      $a1, $a1, %lo(D_800AE690)
    /* 14B70 80013F70 0C003D81 */  jal        menuDraw
    /* 14B74 80013F74 2484E680 */   addiu     $a0, $a0, %lo(D_800AE680)
    /* 14B78 80013F78 3C028009 */  lui        $v0, %hi(D_8008C94C)
    /* 14B7C 80013F7C 2442C94C */  addiu      $v0, $v0, %lo(D_8008C94C)
    /* 14B80 80013F80 3C0D8009 */  lui        $t5, %hi(D_8008C950)
    /* 14B84 80013F84 91ADC950 */  lbu        $t5, %lo(D_8008C950)($t5)
    /* 14B88 80013F88 804C0000 */  lb         $t4, 0x0($v0)
    /* 14B8C 80013F8C 018D7023 */  subu       $t6, $t4, $t5
    /* 14B90 80013F90 A04E0000 */  sb         $t6, 0x0($v0)
    /* 14B94 80013F94 804F0000 */  lb         $t7, 0x0($v0)
    /* 14B98 80013F98 05E30003 */  bgezl      $t7, .L80013FA8
    /* 14B9C 80013F9C 8FBF001C */   lw        $ra, 0x1C($sp)
    /* 14BA0 80013FA0 A0400000 */  sb         $zero, 0x0($v0)
    /* 14BA4 80013FA4 8FBF001C */  lw         $ra, 0x1C($sp)
  .L80013FA8:
    /* 14BA8 80013FA8 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 14BAC 80013FAC 03E00008 */  jr         $ra
    /* 14BB0 80013FB0 00000000 */   nop
endlabel mainRunFrame

/* Sets the screen, stops music and texts and starts map 1. */
glabel mainReturnToTitle
    /* 14BB4 80013FB4 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 14BB8 80013FB8 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 14BBC 80013FBC 2404000E */  addiu      $a0, $zero, 0xE
    /* 14BC0 80013FC0 00002825 */  or         $a1, $zero, $zero
    /* 14BC4 80013FC4 0C017504 */  jal        viInit
    /* 14BC8 80013FC8 00003025 */   or        $a2, $zero, $zero
    /* 14BCC 80013FCC 0C010748 */  jal        trackSetDepthBuffer
    /* 14BD0 80013FD0 00002025 */   or        $a0, $zero, $zero
    /* 14BD4 80013FD4 0C01071B */  jal        trackSetSky
    /* 14BD8 80013FD8 00002025 */   or        $a0, $zero, $zero
    /* 14BDC 80013FDC 3C0E8009 */  lui        $t6, %hi(gDLL_amseq)
    /* 14BE0 80013FE0 8DCEC99C */  lw         $t6, %lo(gDLL_amseq)($t6)
    /* 14BE4 80013FE4 24040003 */  addiu      $a0, $zero, 0x3
    /* 14BE8 80013FE8 8DCF0000 */  lw         $t7, 0x0($t6)
    /* 14BEC 80013FEC 8DF9001C */  lw         $t9, 0x1C($t7)
    /* 14BF0 80013FF0 0320F809 */  jalr       $t9
    /* 14BF4 80013FF4 00000000 */   nop
    /* 14BF8 80013FF8 3C188009 */  lui        $t8, %hi(gDLL_amseq)
    /* 14BFC 80013FFC 8F18C99C */  lw         $t8, %lo(gDLL_amseq)($t8)
    /* 14C00 80014000 00002025 */  or         $a0, $zero, $zero
    /* 14C04 80014004 8F080000 */  lw         $t0, 0x0($t8)
    /* 14C08 80014008 8D19001C */  lw         $t9, 0x1C($t0)
    /* 14C0C 8001400C 0320F809 */  jalr       $t9
    /* 14C10 80014010 00000000 */   nop
    /* 14C14 80014014 3C098009 */  lui        $t1, %hi(gDLL_amseq)
    /* 14C18 80014018 8D29C99C */  lw         $t1, %lo(gDLL_amseq)($t1)
    /* 14C1C 8001401C 24040001 */  addiu      $a0, $zero, 0x1
    /* 14C20 80014020 8D2A0000 */  lw         $t2, 0x0($t1)
    /* 14C24 80014024 8D59001C */  lw         $t9, 0x1C($t2)
    /* 14C28 80014028 0320F809 */  jalr       $t9
    /* 14C2C 8001402C 00000000 */   nop
    /* 14C30 80014030 3C0B8009 */  lui        $t3, %hi(gDLL_subtitles)
    /* 14C34 80014034 8D6BC9D4 */  lw         $t3, %lo(gDLL_subtitles)($t3)
    /* 14C38 80014038 8D6C0000 */  lw         $t4, 0x0($t3)
    /* 14C3C 8001403C 8D990014 */  lw         $t9, 0x14($t4)
    /* 14C40 80014040 0320F809 */  jalr       $t9
    /* 14C44 80014044 00000000 */   nop
    /* 14C48 80014048 0C00510B */  jal        mainUnpause
    /* 14C4C 8001404C 00000000 */   nop
    /* 14C50 80014050 24040001 */  addiu      $a0, $zero, 0x1
    /* 14C54 80014054 00002825 */  or         $a1, $zero, $zero
    /* 14C58 80014058 24060001 */  addiu      $a2, $zero, 0x1
    /* 14C5C 8001405C 0C005069 */  jal        mainStartMap
    /* 14C60 80014060 2407FFFF */   addiu     $a3, $zero, -0x1
    /* 14C64 80014064 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 14C68 80014068 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 14C6C 8001406C 03E00008 */  jr         $ra
    /* 14C70 80014070 00000000 */   nop
endlabel mainReturnToTitle

/* If a map change was asked for: throws the old map away, loads the new one, opens the next menu. */
glabel mainChangeMap
    /* 14C74 80014074 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 14C78 80014078 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 14C7C 8001407C 3C0E800B */  lui        $t6, %hi(D_800B09C0)
    /* 14C80 80014080 81CE09C0 */  lb         $t6, %lo(D_800B09C0)($t6)
    /* 14C84 80014084 51C00044 */  beql       $t6, $zero, .L80014198
    /* 14C88 80014088 8FBF0014 */   lw        $ra, 0x14($sp)
    /* 14C8C 8001408C 0C005C95 */  jal        mmFreeTimer
    /* 14C90 80014090 00002025 */   or        $a0, $zero, $zero
    /* 14C94 80014094 3C0F8009 */  lui        $t7, %hi(D_8008CA30)
    /* 14C98 80014098 91EFCA30 */  lbu        $t7, %lo(D_8008CA30)($t7)
    /* 14C9C 8001409C 00002025 */  or         $a0, $zero, $zero
    /* 14CA0 800140A0 00002825 */  or         $a1, $zero, $zero
    /* 14CA4 800140A4 11E0001C */  beqz       $t7, .L80014118
    /* 14CA8 800140A8 00000000 */   nop
    /* 14CAC 800140AC 0C00DE63 */  jal        rcpSetClearColour
    /* 14CB0 800140B0 00003025 */   or        $a2, $zero, $zero
    /* 14CB4 800140B4 0C019A29 */  jal        sndpStopAllLooped
    /* 14CB8 800140B8 00000000 */   nop
    /* 14CBC 800140BC 0C01212A */  jal        trackFreeAll
    /* 14CC0 800140C0 00000000 */   nop
    /* 14CC4 800140C4 3C18800B */  lui        $t8, %hi(D_800B09C1)
    /* 14CC8 800140C8 931809C1 */  lbu        $t8, %lo(D_800B09C1)($t8)
    /* 14CCC 800140CC 3C08800B */  lui        $t0, %hi(D_800AE678)
    /* 14CD0 800140D0 3C03800B */  lui        $v1, %hi(D_800AE680)
    /* 14CD4 800140D4 0018C880 */  sll        $t9, $t8, 2
    /* 14CD8 800140D8 01194021 */  addu       $t0, $t0, $t9
    /* 14CDC 800140DC 8D08E678 */  lw         $t0, %lo(D_800AE678)($t0)
    /* 14CE0 800140E0 2463E680 */  addiu      $v1, $v1, %lo(D_800AE680)
    /* 14CE4 800140E4 AC680000 */  sw         $t0, 0x0($v1)
    /* 14CE8 800140E8 8C620000 */  lw         $v0, 0x0($v1)
    /* 14CEC 800140EC 3C0AE900 */  lui        $t2, (0xE9000000 >> 16)
    /* 14CF0 800140F0 24490008 */  addiu      $t1, $v0, 0x8
    /* 14CF4 800140F4 AC690000 */  sw         $t1, 0x0($v1)
    /* 14CF8 800140F8 AC400004 */  sw         $zero, 0x4($v0)
    /* 14CFC 800140FC AC4A0000 */  sw         $t2, 0x0($v0)
    /* 14D00 80014100 8C620000 */  lw         $v0, 0x0($v1)
    /* 14D04 80014104 3C0CDF00 */  lui        $t4, (0xDF000000 >> 16)
    /* 14D08 80014108 244B0008 */  addiu      $t3, $v0, 0x8
    /* 14D0C 8001410C AC6B0000 */  sw         $t3, 0x0($v1)
    /* 14D10 80014110 AC400004 */  sw         $zero, 0x4($v0)
    /* 14D14 80014114 AC4C0000 */  sw         $t4, 0x0($v0)
  .L80014118:
    /* 14D18 80014118 3C01800B */  lui        $at, %hi(D_800B09C0)
    /* 14D1C 8001411C A02009C0 */  sb         $zero, %lo(D_800B09C0)($at)
    /* 14D20 80014120 0C005C95 */  jal        mmFreeTimer
    /* 14D24 80014124 00002025 */   or        $a0, $zero, $zero
    /* 14D28 80014128 0C000488 */  jal        camReset
    /* 14D2C 8001412C 00000000 */   nop
    /* 14D30 80014130 3C048009 */  lui        $a0, %hi(D_8008C968)
    /* 14D34 80014134 8C84C968 */  lw         $a0, %lo(D_8008C968)($a0)
    /* 14D38 80014138 04800006 */  bltz       $a0, .L80014154
    /* 14D3C 8001413C 00000000 */   nop
    /* 14D40 80014140 0C003D01 */  jal        menuRequest
    /* 14D44 80014144 00000000 */   nop
    /* 14D48 80014148 240DFFFF */  addiu      $t5, $zero, -0x1
    /* 14D4C 8001414C 3C018009 */  lui        $at, %hi(D_8008C968)
    /* 14D50 80014150 AC2DC968 */  sw         $t5, %lo(D_8008C968)($at)
  .L80014154:
    /* 14D54 80014154 0C011DCF */  jal        trackStart
    /* 14D58 80014158 00000000 */   nop
    /* 14D5C 8001415C 3C028009 */  lui        $v0, %hi(gDLL_dll23)
    /* 14D60 80014160 8C42C9D8 */  lw         $v0, %lo(gDLL_dll23)($v0)
    /* 14D64 80014164 10400006 */  beqz       $v0, .L80014180
    /* 14D68 80014168 00000000 */   nop
    /* 14D6C 8001416C 8C4E0000 */  lw         $t6, 0x0($v0)
    /* 14D70 80014170 24040001 */  addiu      $a0, $zero, 0x1
    /* 14D74 80014174 8DD9000C */  lw         $t9, 0xC($t6)
    /* 14D78 80014178 0320F809 */  jalr       $t9
    /* 14D7C 8001417C 00000000 */   nop
  .L80014180:
    /* 14D80 80014180 0C005C95 */  jal        mmFreeTimer
    /* 14D84 80014184 24040002 */   addiu     $a0, $zero, 0x2
    /* 14D88 80014188 240F0001 */  addiu      $t7, $zero, 0x1
    /* 14D8C 8001418C 3C018009 */  lui        $at, %hi(D_8008CA30)
    /* 14D90 80014190 A02FCA30 */  sb         $t7, %lo(D_8008CA30)($at)
    /* 14D94 80014194 8FBF0014 */  lw         $ra, 0x14($sp)
  .L80014198:
    /* 14D98 80014198 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 14D9C 8001419C 03E00008 */  jr         $ra
    /* 14DA0 800141A0 00000000 */   nop
endlabel mainChangeMap

/* Asks for a change to a map and layer, at the place in the save game, with the menu to open afterwards. */
glabel mainStartMap
    /* 14DA4 800141A4 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 14DA8 800141A8 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 14DAC 800141AC AFA40028 */  sw         $a0, 0x28($sp)
    /* 14DB0 800141B0 AFA5002C */  sw         $a1, 0x2C($sp)
    /* 14DB4 800141B4 AFA60030 */  sw         $a2, 0x30($sp)
    /* 14DB8 800141B8 AFA70034 */  sw         $a3, 0x34($sp)
    /* 14DBC 800141BC 0C005103 */  jal        mainBlockPause
    /* 14DC0 800141C0 00002025 */   or        $a0, $zero, $zero
    /* 14DC4 800141C4 8FAE0030 */  lw         $t6, 0x30($sp)
    /* 14DC8 800141C8 05C10002 */  bgez       $t6, .L800141D4
    /* 14DCC 800141CC 00000000 */   nop
    /* 14DD0 800141D0 AFA00030 */  sw         $zero, 0x30($sp)
  .L800141D4:
    /* 14DD4 800141D4 0C00531C */  jal        playerTrailClear
    /* 14DD8 800141D8 00000000 */   nop
    /* 14DDC 800141DC 3C0F8009 */  lui        $t7, %hi(gDLL_tasktext)
    /* 14DE0 800141E0 8DEFC9FC */  lw         $t7, %lo(gDLL_tasktext)($t7)
    /* 14DE4 800141E4 8DF80000 */  lw         $t8, 0x0($t7)
    /* 14DE8 800141E8 8F190004 */  lw         $t9, 0x4($t8)
    /* 14DEC 800141EC 0320F809 */  jalr       $t9
    /* 14DF0 800141F0 00000000 */   nop
    /* 14DF4 800141F4 3C088009 */  lui        $t0, %hi(gDLL_gameplay)
    /* 14DF8 800141F8 8D08C9F4 */  lw         $t0, %lo(gDLL_gameplay)($t0)
    /* 14DFC 800141FC 93A40033 */  lbu        $a0, 0x33($sp)
    /* 14E00 80014200 8D090000 */  lw         $t1, 0x0($t0)
    /* 14E04 80014204 8D390078 */  lw         $t9, 0x78($t1)
    /* 14E08 80014208 0320F809 */  jalr       $t9
    /* 14E0C 8001420C 00000000 */   nop
    /* 14E10 80014210 3C0A8009 */  lui        $t2, %hi(gDLL_gameplay)
    /* 14E14 80014214 8D4AC9F4 */  lw         $t2, %lo(gDLL_gameplay)($t2)
    /* 14E18 80014218 8D4B0000 */  lw         $t3, 0x0($t2)
    /* 14E1C 8001421C 8D790090 */  lw         $t9, 0x90($t3)
    /* 14E20 80014220 0320F809 */  jalr       $t9
    /* 14E24 80014224 00000000 */   nop
    /* 14E28 80014228 244C0008 */  addiu      $t4, $v0, 0x8
    /* 14E2C 8001422C 244D000D */  addiu      $t5, $v0, 0xD
    /* 14E30 80014230 AFA20024 */  sw         $v0, 0x24($sp)
    /* 14E34 80014234 AFAD0014 */  sw         $t5, 0x14($sp)
    /* 14E38 80014238 AFAC0010 */  sw         $t4, 0x10($sp)
    /* 14E3C 8001423C 8FA40028 */  lw         $a0, 0x28($sp)
    /* 14E40 80014240 8FA5002C */  lw         $a1, 0x2C($sp)
    /* 14E44 80014244 00403025 */  or         $a2, $v0, $zero
    /* 14E48 80014248 0C012015 */  jal        mapFindStart
    /* 14E4C 8001424C 24470004 */   addiu     $a3, $v0, 0x4
    /* 14E50 80014250 3C0E8009 */  lui        $t6, %hi(gDLL_gameplay)
    /* 14E54 80014254 8DCEC9F4 */  lw         $t6, %lo(gDLL_gameplay)($t6)
    /* 14E58 80014258 8FA40024 */  lw         $a0, 0x24($sp)
    /* 14E5C 8001425C 00002825 */  or         $a1, $zero, $zero
    /* 14E60 80014260 8DCF0000 */  lw         $t7, 0x0($t6)
    /* 14E64 80014264 00003025 */  or         $a2, $zero, $zero
    /* 14E68 80014268 8087000D */  lb         $a3, 0xD($a0)
    /* 14E6C 8001426C 8DF9001C */  lw         $t9, 0x1C($t7)
    /* 14E70 80014270 0320F809 */  jalr       $t9
    /* 14E74 80014274 00000000 */   nop
    /* 14E78 80014278 8FA80034 */  lw         $t0, 0x34($sp)
    /* 14E7C 8001427C 24180001 */  addiu      $t8, $zero, 0x1
    /* 14E80 80014280 3C01800B */  lui        $at, %hi(D_800B09C0)
    /* 14E84 80014284 A03809C0 */  sb         $t8, %lo(D_800B09C0)($at)
    /* 14E88 80014288 3C018009 */  lui        $at, %hi(D_8008C968)
    /* 14E8C 8001428C AC28C968 */  sw         $t0, %lo(D_8008C968)($at)
    /* 14E90 80014290 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 14E94 80014294 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 14E98 80014298 03E00008 */  jr         $ra
    /* 14E9C 8001429C 00000000 */   nop
endlabel mainStartMap

/* Reads the map type at a position, clears the player trail and asks for a map change. */
glabel mainLoadMapAt
    /* 14EA0 800142A0 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 14EA4 800142A4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 14EA8 800142A8 E7AC0018 */  swc1       $f12, 0x18($sp)
    /* 14EAC 800142AC E7AE001C */  swc1       $f14, 0x1C($sp)
    /* 14EB0 800142B0 AFA60020 */  sw         $a2, 0x20($sp)
    /* 14EB4 800142B4 0C005103 */  jal        mainBlockPause
    /* 14EB8 800142B8 00002025 */   or        $a0, $zero, $zero
    /* 14EBC 800142BC C7AC0018 */  lwc1       $f12, 0x18($sp)
    /* 14EC0 800142C0 C7AE001C */  lwc1       $f14, 0x1C($sp)
    /* 14EC4 800142C4 0C0120EF */  jal        mapReadType
    /* 14EC8 800142C8 8FA60020 */   lw        $a2, 0x20($sp)
    /* 14ECC 800142CC 0C00531C */  jal        playerTrailClear
    /* 14ED0 800142D0 00000000 */   nop
    /* 14ED4 800142D4 240E0001 */  addiu      $t6, $zero, 0x1
    /* 14ED8 800142D8 3C01800B */  lui        $at, %hi(D_800B09C0)
    /* 14EDC 800142DC A02E09C0 */  sb         $t6, %lo(D_800B09C0)($at)
    /* 14EE0 800142E0 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 14EE4 800142E4 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 14EE8 800142E8 03E00008 */  jr         $ra
    /* 14EEC 800142EC 00000000 */   nop
endlabel mainLoadMapAt

/* Sets map, player and position, saves them and starts. */
glabel mainStartNewGame
    /* 14EF0 800142F0 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 14EF4 800142F4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 14EF8 800142F8 AFA60030 */  sw         $a2, 0x30($sp)
    /* 14EFC 800142FC AFA70034 */  sw         $a3, 0x34($sp)
    /* 14F00 80014300 C7A40030 */  lwc1       $f4, 0x30($sp)
    /* 14F04 80014304 E7AC001C */  swc1       $f12, 0x1C($sp)
    /* 14F08 80014308 E7AE0020 */  swc1       $f14, 0x20($sp)
    /* 14F0C 8001430C 00002025 */  or         $a0, $zero, $zero
    /* 14F10 80014310 0C005103 */  jal        mainBlockPause
    /* 14F14 80014314 E7A40024 */   swc1      $f4, 0x24($sp)
    /* 14F18 80014318 3C0E8009 */  lui        $t6, %hi(gDLL_gameplay)
    /* 14F1C 8001431C 8DCEC9F4 */  lw         $t6, %lo(gDLL_gameplay)($t6)
    /* 14F20 80014320 2404FFFF */  addiu      $a0, $zero, -0x1
    /* 14F24 80014324 00002825 */  or         $a1, $zero, $zero
    /* 14F28 80014328 8DCF0000 */  lw         $t7, 0x0($t6)
    /* 14F2C 8001432C 8DF90008 */  lw         $t9, 0x8($t7)
    /* 14F30 80014330 0320F809 */  jalr       $t9
    /* 14F34 80014334 00000000 */   nop
    /* 14F38 80014338 3C188009 */  lui        $t8, %hi(gDLL_gameplay)
    /* 14F3C 8001433C 8F18C9F4 */  lw         $t8, %lo(gDLL_gameplay)($t8)
    /* 14F40 80014340 93A40037 */  lbu        $a0, 0x37($sp)
    /* 14F44 80014344 8F080000 */  lw         $t0, 0x0($t8)
    /* 14F48 80014348 8D190078 */  lw         $t9, 0x78($t0)
    /* 14F4C 8001434C 0320F809 */  jalr       $t9
    /* 14F50 80014350 00000000 */   nop
    /* 14F54 80014354 3C098009 */  lui        $t1, %hi(gDLL_gameplay)
    /* 14F58 80014358 8D29C9F4 */  lw         $t1, %lo(gDLL_gameplay)($t1)
    /* 14F5C 8001435C 27A4001C */  addiu      $a0, $sp, 0x1C
    /* 14F60 80014360 00002825 */  or         $a1, $zero, $zero
    /* 14F64 80014364 8D2A0000 */  lw         $t2, 0x0($t1)
    /* 14F68 80014368 00003025 */  or         $a2, $zero, $zero
    /* 14F6C 8001436C 00003825 */  or         $a3, $zero, $zero
    /* 14F70 80014370 8D59001C */  lw         $t9, 0x1C($t2)
    /* 14F74 80014374 0320F809 */  jalr       $t9
    /* 14F78 80014378 00000000 */   nop
    /* 14F7C 8001437C 3C0B8009 */  lui        $t3, %hi(gDLL_gameplay)
    /* 14F80 80014380 8D6BC9F4 */  lw         $t3, %lo(gDLL_gameplay)($t3)
    /* 14F84 80014384 8D6C0000 */  lw         $t4, 0x0($t3)
    /* 14F88 80014388 8D990020 */  lw         $t9, 0x20($t4)
    /* 14F8C 8001438C 0320F809 */  jalr       $t9
    /* 14F90 80014390 00000000 */   nop
    /* 14F94 80014394 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 14F98 80014398 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 14F9C 8001439C 03E00008 */  jr         $ra
    /* 14FA0 800143A0 00000000 */   nop
endlabel mainStartNewGame

/* clears the map type and sets the change flag D_800B09C0 */
glabel mainRequestMapChange
    /* 14FA4 800143A4 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 14FA8 800143A8 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 14FAC 800143AC 0C01200D */  jal        mapClearType
    /* 14FB0 800143B0 00000000 */   nop
    /* 14FB4 800143B4 240E0001 */  addiu      $t6, $zero, 0x1
    /* 14FB8 800143B8 3C01800B */  lui        $at, %hi(D_800B09C0)
    /* 14FBC 800143BC A02E09C0 */  sb         $t6, %lo(D_800B09C0)($at)
    /* 14FC0 800143C0 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 14FC4 800143C4 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 14FC8 800143C8 03E00008 */  jr         $ra
    /* 14FCC 800143CC 00000000 */   nop
endlabel mainRequestMapChange

/* returns the display list end, its start through the pointer */
glabel mainGetDrawBuffer
    /* 14FD0 800143D0 3C0E800B */  lui        $t6, %hi(D_800B09C1)
    /* 14FD4 800143D4 91CE09C1 */  lbu        $t6, %lo(D_800B09C1)($t6)
    /* 14FD8 800143D8 3C18800B */  lui        $t8, %hi(D_800AE678)
    /* 14FDC 800143DC 3C02800B */  lui        $v0, %hi(D_800AE680)
    /* 14FE0 800143E0 000E7880 */  sll        $t7, $t6, 2
    /* 14FE4 800143E4 030FC021 */  addu       $t8, $t8, $t7
    /* 14FE8 800143E8 8F18E678 */  lw         $t8, %lo(D_800AE678)($t8)
    /* 14FEC 800143EC AC980000 */  sw         $t8, 0x0($a0)
    /* 14FF0 800143F0 8C42E680 */  lw         $v0, %lo(D_800AE680)($v0)
    /* 14FF4 800143F4 03E00008 */  jr         $ra
    /* 14FF8 800143F8 00000000 */   nop
endlabel mainGetDrawBuffer

/* returns the flag set by mainBlockPause */
glabel mainPauseIsBlocked
    /* 14FFC 800143FC 3C028009 */  lui        $v0, %hi(D_8008C940)
    /* 15000 80014400 8042C940 */  lb         $v0, %lo(D_8008C940)($v0)
    /* 15004 80014404 03E00008 */  jr         $ra
    /* 15008 80014408 00000000 */   nop
endlabel mainPauseIsBlocked

/* sets the flag that keeps the game from pausing */
glabel mainBlockPause
    /* 1500C 8001440C 3C018009 */  lui        $at, %hi(D_8008C940)
    /* 15010 80014410 A024C940 */  sb         $a0, %lo(D_8008C940)($at)
    /* 15014 80014414 03E00008 */  jr         $ra
    /* 15018 80014418 00000000 */   nop
endlabel mainBlockPause

/* returns the pause state */
glabel mainGetPauseState
    /* 1501C 8001441C 3C02800B */  lui        $v0, %hi(D_800B09C2)
    /* 15020 80014420 804209C2 */  lb         $v0, %lo(D_800B09C2)($v0)
    /* 15024 80014424 03E00008 */  jr         $ra
    /* 15028 80014428 00000000 */   nop
endlabel mainGetPauseState

/* pause state = 0 */
glabel mainUnpause
    /* 1502C 8001442C 3C01800B */  lui        $at, %hi(D_800B09C2)
    /* 15030 80014430 A02009C2 */  sb         $zero, %lo(D_800B09C2)($at)
    /* 15034 80014434 03E00008 */  jr         $ra
    /* 15038 80014438 00000000 */   nop
endlabel mainUnpause

/* sets the pause state; viSwap sets 2 after copying the picture */
glabel mainSetPauseState
    /* 1503C 8001443C 3C01800B */  lui        $at, %hi(D_800B09C2)
    /* 15040 80014440 A02409C2 */  sb         $a0, %lo(D_800B09C2)($at)
    /* 15044 80014444 03E00008 */  jr         $ra
    /* 15048 80014448 00000000 */   nop
endlabel mainSetPauseState

/* Allocates the double-buffered display list, matrix, vertex and triangle buffers. */
glabel mainAllocDrawBuffers
    /* 1504C 8001444C 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 15050 80014450 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 15054 80014454 3C040001 */  lui        $a0, (0x11940 >> 16)
    /* 15058 80014458 34841940 */  ori        $a0, $a0, (0x11940 & 0xFFFF)
    /* 1505C 8001445C 24050001 */  addiu      $a1, $zero, 0x1
    /* 15060 80014460 0C005AAA */  jal        mmAlloc
    /* 15064 80014464 00003025 */   or        $a2, $zero, $zero
    /* 15068 80014468 3C03800B */  lui        $v1, %hi(D_800AE678)
    /* 1506C 8001446C 34018CA0 */  ori        $at, $zero, 0x8CA0
    /* 15070 80014470 2463E678 */  addiu      $v1, $v1, %lo(D_800AE678)
    /* 15074 80014474 00417821 */  addu       $t7, $v0, $at
    /* 15078 80014478 3C040002 */  lui        $a0, (0x22600 >> 16)
    /* 1507C 8001447C AC620000 */  sw         $v0, 0x0($v1)
    /* 15080 80014480 AC6F0004 */  sw         $t7, 0x4($v1)
    /* 15084 80014484 34842600 */  ori        $a0, $a0, (0x22600 & 0xFFFF)
    /* 15088 80014488 24050001 */  addiu      $a1, $zero, 0x1
    /* 1508C 8001448C 0C005AAA */  jal        mmAlloc
    /* 15090 80014490 00003025 */   or        $a2, $zero, $zero
    /* 15094 80014494 3C010001 */  lui        $at, (0x11300 >> 16)
    /* 15098 80014498 3C03800B */  lui        $v1, %hi(D_800AE688)
    /* 1509C 8001449C 34211300 */  ori        $at, $at, (0x11300 & 0xFFFF)
    /* 150A0 800144A0 2463E688 */  addiu      $v1, $v1, %lo(D_800AE688)
    /* 150A4 800144A4 0041C821 */  addu       $t9, $v0, $at
    /* 150A8 800144A8 AC620000 */  sw         $v0, 0x0($v1)
    /* 150AC 800144AC AC790004 */  sw         $t9, 0x4($v1)
    /* 150B0 800144B0 24040640 */  addiu      $a0, $zero, 0x640
    /* 150B4 800144B4 24050001 */  addiu      $a1, $zero, 0x1
    /* 150B8 800144B8 0C005AAA */  jal        mmAlloc
    /* 150BC 800144BC 00003025 */   or        $a2, $zero, $zero
    /* 150C0 800144C0 3C03800B */  lui        $v1, %hi(D_800AE6A8)
    /* 150C4 800144C4 2463E6A8 */  addiu      $v1, $v1, %lo(D_800AE6A8)
    /* 150C8 800144C8 24490320 */  addiu      $t1, $v0, 0x320
    /* 150CC 800144CC AC620000 */  sw         $v0, 0x0($v1)
    /* 150D0 800144D0 AC690004 */  sw         $t1, 0x4($v1)
    /* 150D4 800144D4 24042580 */  addiu      $a0, $zero, 0x2580
    /* 150D8 800144D8 24050001 */  addiu      $a1, $zero, 0x1
    /* 150DC 800144DC 0C005AAA */  jal        mmAlloc
    /* 150E0 800144E0 00003025 */   or        $a2, $zero, $zero
    /* 150E4 800144E4 3C03800B */  lui        $v1, %hi(D_800AE698)
    /* 150E8 800144E8 2463E698 */  addiu      $v1, $v1, %lo(D_800AE698)
    /* 150EC 800144EC 244B12C0 */  addiu      $t3, $v0, 0x12C0
    /* 150F0 800144F0 AC620000 */  sw         $v0, 0x0($v1)
    /* 150F4 800144F4 AC6B0004 */  sw         $t3, 0x4($v1)
    /* 150F8 800144F8 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 150FC 800144FC 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 15100 80014500 03E00008 */  jr         $ra
    /* 15104 80014504 00000000 */   nop
endlabel mainAllocDrawBuffers

/* number of frames in which START does not pause */
glabel mainDelayPause
    /* 15108 80014508 AFA40000 */  sw         $a0, 0x0($sp)
    /* 1510C 8001450C 00047600 */  sll        $t6, $a0, 24
    /* 15110 80014510 000E2603 */  sra        $a0, $t6, 24
    /* 15114 80014514 3C018009 */  lui        $at, %hi(D_8008C94C)
    /* 15118 80014518 A024C94C */  sb         $a0, %lo(D_8008C94C)($at)
    /* 1511C 8001451C 03E00008 */  jr         $ra
    /* 15120 80014520 00000000 */   nop
endlabel mainDelayPause

/* true when no pad was found at start */
glabel mainNoController
    /* 15124 80014524 3C0E8009 */  lui        $t6, %hi(D_8008C948)
    /* 15128 80014528 81CEC948 */  lb         $t6, %lo(D_8008C948)($t6)
    /* 1512C 8001452C 2401FFFF */  addiu      $at, $zero, -0x1
    /* 15130 80014530 00001025 */  or         $v0, $zero, $zero
    /* 15134 80014534 15C10003 */  bne        $t6, $at, .L80014544
    /* 15138 80014538 00000000 */   nop
    /* 1513C 8001453C 03E00008 */  jr         $ra
    /* 15140 80014540 24020001 */   addiu     $v0, $zero, 0x1
  .L80014544:
    /* 15144 80014544 03E00008 */  jr         $ra
    /* 15148 80014548 00000000 */   nop
endlabel mainNoController

/* always 1; asked by Trigger_control */
glabel mainReturnOne
    /* 1514C 8001454C 24020001 */  addiu      $v0, $zero, 0x1
    /* 15150 80014550 03E00008 */  jr         $ra
    /* 15154 80014554 00000000 */   nop
endlabel mainReturnOne

/* calls osCont, osMotor and amDepthToCents with 0; never called, only links them in */
glabel mainLinkUnused
    /* 15158 80014558 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 1515C 8001455C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 15160 80014560 0C01F6F0 */  jal        osContStartQuery
    /* 15164 80014564 00002025 */   or        $a0, $zero, $zero
    /* 15168 80014568 0C01F711 */  jal        osContGetQuery
    /* 1516C 8001456C 00002025 */   or        $a0, $zero, $zero
    /* 15170 80014570 00002025 */  or         $a0, $zero, $zero
    /* 15174 80014574 00002825 */  or         $a1, $zero, $zero
    /* 15178 80014578 0C01F8E5 */  jal        osMotorInit
    /* 1517C 8001457C 00003025 */   or        $a2, $zero, $zero
    /* 15180 80014580 0C01A0F8 */  jal        amDepthToCents
    /* 15184 80014584 00002025 */   or        $a0, $zero, $zero
    /* 15188 80014588 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 1518C 8001458C 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 15190 80014590 03E00008 */  jr         $ra
    /* 15194 80014594 00000000 */   nop
endlabel mainLinkUnused

/* mainLoop writes 0x4040 to 0xBC000C02, a development cartridge register beside mainCheckDevCart's */
glabel mainWriteDevCart
    /* 15198 80014598 240E4040 */  addiu      $t6, $zero, 0x4040
    /* 1519C 8001459C 3C0FBC00 */  lui        $t7, %hi(D_BC000C02)
    /* 151A0 800145A0 A5EE0C02 */  sh         $t6, %lo(D_BC000C02)($t7)
    /* 151A4 800145A4 03E00008 */  jr         $ra
    /* 151A8 800145A8 00000000 */   nop
endlabel mainWriteDevCart

/* Reads the first words of the cartridge; if they do not say "LSFS" or "MPFS" it wipes RAM. */
glabel mainCheckDevCart
    /* 151AC 800145AC 3C0EBC00 */  lui        $t6, %hi(D_BC000000)
    /* 151B0 800145B0 85C20000 */  lh         $v0, %lo(D_BC000000)($t6)
    /* 151B4 800145B4 3C18BC00 */  lui        $t8, %hi(D_BC000002)
    /* 151B8 800145B8 87190002 */  lh         $t9, %lo(D_BC000002)($t8)
    /* 151BC 800145BC 3C014C53 */  lui        $at, (0x4C534653 >> 16)
    /* 151C0 800145C0 00027C00 */  sll        $t7, $v0, 16
    /* 151C4 800145C4 34214653 */  ori        $at, $at, (0x4C534653 & 0xFFFF)
    /* 151C8 800145C8 01F91025 */  or         $v0, $t7, $t9
    /* 151CC 800145CC 1041000B */  beq        $v0, $at, .L800145FC
    /* 151D0 800145D0 3C014D50 */   lui       $at, (0x4D504653 >> 16)
    /* 151D4 800145D4 34214653 */  ori        $at, $at, (0x4D504653 & 0xFFFF)
    /* 151D8 800145D8 10410008 */  beq        $v0, $at, .L800145FC
    /* 151DC 800145DC 3C038000 */   lui       $v1, (0x80000000 >> 16)
    /* 151E0 800145E0 3C028040 */  lui        $v0, %hi(D_803FFFE0)
  .L800145E4:
    /* 151E4 800145E4 2442FFE0 */  addiu      $v0, $v0, %lo(D_803FFFE0)
    /* 151E8 800145E8 AC400020 */  sw         $zero, 0x20($v0)
    /* 151EC 800145EC AC400018 */  sw         $zero, 0x18($v0)
    /* 151F0 800145F0 AC400010 */  sw         $zero, 0x10($v0)
    /* 151F4 800145F4 1443FFFB */  bne        $v0, $v1, .L800145E4
    /* 151F8 800145F8 AC400008 */   sw        $zero, 0x8($v0)
  .L800145FC:
    /* 151FC 800145FC 03E00008 */  jr         $ra
    /* 15200 80014600 00000000 */   nop
endlabel mainCheckDevCart

/* returns the address of the scheduler */
glabel mainGetScheduler
    /* 15204 80014604 3C02800B */  lui        $v0, %hi(D_800AE6B8)
    /* 15208 80014608 2442E6B8 */  addiu      $v0, $v0, %lo(D_800AE6B8)
    /* 1520C 8001460C 03E00008 */  jr         $ra
    /* 15210 80014610 00000000 */   nop
endlabel mainGetScheduler

/* Loads BITTABLE.bin (file 0x37), the list of named game bits. */
glabel bitTableInit
    /* 15214 80014614 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 15218 80014618 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 1521C 8001461C 3C04800B */  lui        $a0, %hi(D_800AE2A4)
    /* 15220 80014620 2484E2A4 */  addiu      $a0, $a0, %lo(D_800AE2A4)
    /* 15224 80014624 0C004986 */  jal        queueLoadFile
    /* 15228 80014628 24050037 */   addiu     $a1, $zero, 0x37
    /* 1522C 8001462C 0C00DCC4 */  jal        romFileSize
    /* 15230 80014630 24040037 */   addiu     $a0, $zero, 0x37
    /* 15234 80014634 3C0F8009 */  lui        $t7, %hi(gDLL_gameplay)
    /* 15238 80014638 8DEFC9F4 */  lw         $t7, %lo(gDLL_gameplay)($t7)
    /* 1523C 8001463C 00027043 */  sra        $t6, $v0, 1
    /* 15240 80014640 3C01800B */  lui        $at, %hi(D_800AE2A8)
    /* 15244 80014644 A42EE2A8 */  sh         $t6, %lo(D_800AE2A8)($at)
    /* 15248 80014648 8DF80000 */  lw         $t8, 0x0($t7)
    /* 1524C 8001464C 8F190088 */  lw         $t9, 0x88($t8)
    /* 15250 80014650 0320F809 */  jalr       $t9
    /* 15254 80014654 00000000 */   nop
    /* 15258 80014658 3C01800B */  lui        $at, %hi(D_800AE2A0)
    /* 1525C 8001465C AC22E2A0 */  sw         $v0, %lo(D_800AE2A0)($at)
    /* 15260 80014660 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 15264 80014664 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 15268 80014668 03E00008 */  jr         $ra
    /* 1526C 8001466C 00000000 */   nop
endlabel bitTableInit

/* Sets the value of game bit n: 1 to 32 bits in one of four stores. */
glabel bitTableSet
    /* 15270 80014670 27BDFFB8 */  addiu      $sp, $sp, -0x48
    /* 15274 80014674 AFB00018 */  sw         $s0, 0x18($sp)
    /* 15278 80014678 00A08025 */  or         $s0, $a1, $zero
    /* 1527C 8001467C AFBF001C */  sw         $ra, 0x1C($sp)
    /* 15280 80014680 24010095 */  addiu      $at, $zero, 0x95
    /* 15284 80014684 10810054 */  beq        $a0, $at, .L800147D8
    /* 15288 80014688 24010096 */   addiu     $at, $zero, 0x96
    /* 1528C 8001468C 10810052 */  beq        $a0, $at, .L800147D8
    /* 15290 80014690 2401FFFF */   addiu     $at, $zero, -0x1
    /* 15294 80014694 10810050 */  beq        $a0, $at, .L800147D8
    /* 15298 80014698 3C0E800B */   lui       $t6, %hi(D_800AE2A4)
    /* 1529C 8001469C 8DCEE2A4 */  lw         $t6, %lo(D_800AE2A4)($t6)
    /* 152A0 800146A0 00041880 */  sll        $v1, $a0, 2
    /* 152A4 800146A4 24010001 */  addiu      $at, $zero, 0x1
    /* 152A8 800146A8 01C34021 */  addu       $t0, $t6, $v1
    /* 152AC 800146AC 91090002 */  lbu        $t1, 0x2($t0)
    /* 152B0 800146B0 3C05800B */  lui        $a1, %hi(D_800AE2A0)
    /* 152B4 800146B4 3C188009 */  lui        $t8, %hi(gDLL_tasktext)
    /* 152B8 800146B8 00091183 */  sra        $v0, $t1, 6
    /* 152BC 800146BC 1040000B */  beqz       $v0, .L800146EC
    /* 152C0 800146C0 312F0020 */   andi      $t7, $t1, 0x20
    /* 152C4 800146C4 1041000C */  beq        $v0, $at, .L800146F8
    /* 152C8 800146C8 3C05800B */   lui       $a1, %hi(D_800AE2A0)
    /* 152CC 800146CC 24010002 */  addiu      $at, $zero, 0x2
    /* 152D0 800146D0 1041000C */  beq        $v0, $at, .L80014704
    /* 152D4 800146D4 3C05800B */   lui       $a1, %hi(D_800AE2A0)
    /* 152D8 800146D8 24010003 */  addiu      $at, $zero, 0x3
    /* 152DC 800146DC 1041000C */  beq        $v0, $at, .L80014710
    /* 152E0 800146E0 3C05800B */   lui       $a1, %hi(D_800AE2A0)
    /* 152E4 800146E4 1000000C */  b          .L80014718
    /* 152E8 800146E8 8FA50044 */   lw        $a1, 0x44($sp)
  .L800146EC:
    /* 152EC 800146EC 8CA5E2A0 */  lw         $a1, %lo(D_800AE2A0)($a1)
    /* 152F0 800146F0 10000009 */  b          .L80014718
    /* 152F4 800146F4 24A517AC */   addiu     $a1, $a1, 0x17AC
  .L800146F8:
    /* 152F8 800146F8 8CA5E2A0 */  lw         $a1, %lo(D_800AE2A0)($a1)
    /* 152FC 800146FC 10000006 */  b          .L80014718
    /* 15300 80014700 24A513D4 */   addiu     $a1, $a1, 0x13D4
  .L80014704:
    /* 15304 80014704 8CA5E2A0 */  lw         $a1, %lo(D_800AE2A0)($a1)
    /* 15308 80014708 10000003 */  b          .L80014718
    /* 1530C 8001470C 24A512D4 */   addiu     $a1, $a1, 0x12D4
  .L80014710:
    /* 15310 80014710 8CA5E2A0 */  lw         $a1, %lo(D_800AE2A0)($a1)
    /* 15314 80014714 24A515D4 */  addiu      $a1, $a1, 0x15D4
  .L80014718:
    /* 15318 80014718 51E00010 */  beql       $t7, $zero, .L8001475C
    /* 1531C 8001471C 95030000 */   lhu       $v1, 0x0($t0)
    /* 15320 80014720 8F18C9FC */  lw         $t8, %lo(gDLL_tasktext)($t8)
    /* 15324 80014724 91040003 */  lbu        $a0, 0x3($t0)
    /* 15328 80014728 AFA50044 */  sw         $a1, 0x44($sp)
    /* 1532C 8001472C AFA30020 */  sw         $v1, 0x20($sp)
    /* 15330 80014730 8F190000 */  lw         $t9, 0x0($t8)
    /* 15334 80014734 8F390008 */  lw         $t9, 0x8($t9)
    /* 15338 80014738 0320F809 */  jalr       $t9
    /* 1533C 8001473C 00000000 */   nop
    /* 15340 80014740 3C0A800B */  lui        $t2, %hi(D_800AE2A4)
    /* 15344 80014744 8D4AE2A4 */  lw         $t2, %lo(D_800AE2A4)($t2)
    /* 15348 80014748 8FA30020 */  lw         $v1, 0x20($sp)
    /* 1534C 8001474C 8FA50044 */  lw         $a1, 0x44($sp)
    /* 15350 80014750 01434021 */  addu       $t0, $t2, $v1
    /* 15354 80014754 91090002 */  lbu        $t1, 0x2($t0)
    /* 15358 80014758 95030000 */  lhu        $v1, 0x0($t0)
  .L8001475C:
    /* 1535C 8001475C 3127001F */  andi       $a3, $t1, 0x1F
    /* 15360 80014760 24E70001 */  addiu      $a3, $a3, 0x1
    /* 15364 80014764 00673021 */  addu       $a2, $v1, $a3
    /* 15368 80014768 0066082A */  slt        $at, $v1, $a2
    /* 1536C 8001476C 1020001A */  beqz       $at, .L800147D8
    /* 15370 80014770 24040001 */   addiu     $a0, $zero, 0x1
  .L80014774:
    /* 15374 80014774 00905824 */  and        $t3, $a0, $s0
    /* 15378 80014778 1160000A */  beqz       $t3, .L800147A4
    /* 1537C 8001477C 000350C3 */   sra       $t2, $v1, 3
    /* 15380 80014780 000360C3 */  sra        $t4, $v1, 3
    /* 15384 80014784 00AC1021 */  addu       $v0, $a1, $t4
    /* 15388 80014788 904D0000 */  lbu        $t5, 0x0($v0)
    /* 1538C 8001478C 306E0007 */  andi       $t6, $v1, 0x7
    /* 15390 80014790 240F0001 */  addiu      $t7, $zero, 0x1
    /* 15394 80014794 01CFC004 */  sllv       $t8, $t7, $t6
    /* 15398 80014798 01B8C825 */  or         $t9, $t5, $t8
    /* 1539C 8001479C 10000009 */  b          .L800147C4
    /* 153A0 800147A0 A0590000 */   sb        $t9, 0x0($v0)
  .L800147A4:
    /* 153A4 800147A4 00AA1021 */  addu       $v0, $a1, $t2
    /* 153A8 800147A8 904B0000 */  lbu        $t3, 0x0($v0)
    /* 153AC 800147AC 306C0007 */  andi       $t4, $v1, 0x7
    /* 153B0 800147B0 240F0001 */  addiu      $t7, $zero, 0x1
    /* 153B4 800147B4 018F7004 */  sllv       $t6, $t7, $t4
    /* 153B8 800147B8 01C06827 */  not        $t5, $t6
    /* 153BC 800147BC 016DC024 */  and        $t8, $t3, $t5
    /* 153C0 800147C0 A0580000 */  sb         $t8, 0x0($v0)
  .L800147C4:
    /* 153C4 800147C4 24630001 */  addiu      $v1, $v1, 0x1
    /* 153C8 800147C8 0066082A */  slt        $at, $v1, $a2
    /* 153CC 800147CC 0004C840 */  sll        $t9, $a0, 1
    /* 153D0 800147D0 1420FFE8 */  bnez       $at, .L80014774
    /* 153D4 800147D4 03202025 */   or        $a0, $t9, $zero
  .L800147D8:
    /* 153D8 800147D8 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 153DC 800147DC 8FB00018 */  lw         $s0, 0x18($sp)
    /* 153E0 800147E0 27BD0048 */  addiu      $sp, $sp, 0x48
    /* 153E4 800147E4 03E00008 */  jr         $ra
    /* 153E8 800147E8 00000000 */   nop
endlabel bitTableSet

/* Value of game bit n. */
glabel bitTableGet
    /* 153EC 800147EC 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 153F0 800147F0 24010095 */  addiu      $at, $zero, 0x95
    /* 153F4 800147F4 54810004 */  bnel       $a0, $at, .L80014808
    /* 153F8 800147F8 24010096 */   addiu     $at, $zero, 0x96
    /* 153FC 800147FC 1000004A */  b          .L80014928
    /* 15400 80014800 24020001 */   addiu     $v0, $zero, 0x1
    /* 15404 80014804 24010096 */  addiu      $at, $zero, 0x96
  .L80014808:
    /* 15408 80014808 54810004 */  bnel       $a0, $at, .L8001481C
    /* 1540C 8001480C 2401FFFF */   addiu     $at, $zero, -0x1
    /* 15410 80014810 10000045 */  b          .L80014928
    /* 15414 80014814 00001025 */   or        $v0, $zero, $zero
    /* 15418 80014818 2401FFFF */  addiu      $at, $zero, -0x1
  .L8001481C:
    /* 1541C 8001481C 14810003 */  bne        $a0, $at, .L8001482C
    /* 15420 80014820 00000000 */   nop
    /* 15424 80014824 10000040 */  b          .L80014928
    /* 15428 80014828 00001025 */   or        $v0, $zero, $zero
  .L8001482C:
    /* 1542C 8001482C 04800007 */  bltz       $a0, .L8001484C
    /* 15430 80014830 3C0E800B */   lui       $t6, %hi(D_800AE2A8)
    /* 15434 80014834 85CEE2A8 */  lh         $t6, %lo(D_800AE2A8)($t6)
    /* 15438 80014838 3C0F800B */  lui        $t7, %hi(D_800AE2A4)
    /* 1543C 8001483C 00003825 */  or         $a3, $zero, $zero
    /* 15440 80014840 008E082A */  slt        $at, $a0, $t6
    /* 15444 80014844 14200003 */  bnez       $at, .L80014854
    /* 15448 80014848 00000000 */   nop
  .L8001484C:
    /* 1544C 8001484C 10000036 */  b          .L80014928
    /* 15450 80014850 00001025 */   or        $v0, $zero, $zero
  .L80014854:
    /* 15454 80014854 8DEFE2A4 */  lw         $t7, %lo(D_800AE2A4)($t7)
    /* 15458 80014858 0004C080 */  sll        $t8, $a0, 2
    /* 1545C 8001485C 24010001 */  addiu      $at, $zero, 0x1
    /* 15460 80014860 01F81821 */  addu       $v1, $t7, $t8
    /* 15464 80014864 90650002 */  lbu        $a1, 0x2($v1)
    /* 15468 80014868 00051183 */  sra        $v0, $a1, 6
    /* 1546C 8001486C 10400009 */  beqz       $v0, .L80014894
    /* 15470 80014870 00000000 */   nop
    /* 15474 80014874 1041000B */  beq        $v0, $at, .L800148A4
    /* 15478 80014878 24010002 */   addiu     $at, $zero, 0x2
    /* 1547C 8001487C 1041000D */  beq        $v0, $at, .L800148B4
    /* 15480 80014880 24010003 */   addiu     $at, $zero, 0x3
    /* 15484 80014884 1041000F */  beq        $v0, $at, .L800148C4
    /* 15488 80014888 00000000 */   nop
    /* 1548C 8001488C 10000010 */  b          .L800148D0
    /* 15490 80014890 8FA20004 */   lw        $v0, 0x4($sp)
  .L80014894:
    /* 15494 80014894 3C02800B */  lui        $v0, %hi(D_800AE2A0)
    /* 15498 80014898 8C42E2A0 */  lw         $v0, %lo(D_800AE2A0)($v0)
    /* 1549C 8001489C 1000000C */  b          .L800148D0
    /* 154A0 800148A0 244217AC */   addiu     $v0, $v0, 0x17AC
  .L800148A4:
    /* 154A4 800148A4 3C02800B */  lui        $v0, %hi(D_800AE2A0)
    /* 154A8 800148A8 8C42E2A0 */  lw         $v0, %lo(D_800AE2A0)($v0)
    /* 154AC 800148AC 10000008 */  b          .L800148D0
    /* 154B0 800148B0 244213D4 */   addiu     $v0, $v0, 0x13D4
  .L800148B4:
    /* 154B4 800148B4 3C02800B */  lui        $v0, %hi(D_800AE2A0)
    /* 154B8 800148B8 8C42E2A0 */  lw         $v0, %lo(D_800AE2A0)($v0)
    /* 154BC 800148BC 10000004 */  b          .L800148D0
    /* 154C0 800148C0 244212D4 */   addiu     $v0, $v0, 0x12D4
  .L800148C4:
    /* 154C4 800148C4 3C02800B */  lui        $v0, %hi(D_800AE2A0)
    /* 154C8 800148C8 8C42E2A0 */  lw         $v0, %lo(D_800AE2A0)($v0)
    /* 154CC 800148CC 244215D4 */  addiu      $v0, $v0, 0x15D4
  .L800148D0:
    /* 154D0 800148D0 94690000 */  lhu        $t1, 0x0($v1)
    /* 154D4 800148D4 30A6001F */  andi       $a2, $a1, 0x1F
    /* 154D8 800148D8 24C60001 */  addiu      $a2, $a2, 0x1
    /* 154DC 800148DC 01265021 */  addu       $t2, $t1, $a2
    /* 154E0 800148E0 012A082A */  slt        $at, $t1, $t2
    /* 154E4 800148E4 1020000F */  beqz       $at, .L80014924
    /* 154E8 800148E8 24080001 */   addiu     $t0, $zero, 0x1
  .L800148EC:
    /* 154EC 800148EC 0009C8C3 */  sra        $t9, $t1, 3
    /* 154F0 800148F0 00595821 */  addu       $t3, $v0, $t9
    /* 154F4 800148F4 916C0000 */  lbu        $t4, 0x0($t3)
    /* 154F8 800148F8 312D0007 */  andi       $t5, $t1, 0x7
    /* 154FC 800148FC 240E0001 */  addiu      $t6, $zero, 0x1
    /* 15500 80014900 01AE7804 */  sllv       $t7, $t6, $t5
    /* 15504 80014904 018FC024 */  and        $t8, $t4, $t7
    /* 15508 80014908 13000002 */  beqz       $t8, .L80014914
    /* 1550C 8001490C 0008C840 */   sll       $t9, $t0, 1
    /* 15510 80014910 00E83825 */  or         $a3, $a3, $t0
  .L80014914:
    /* 15514 80014914 25290001 */  addiu      $t1, $t1, 0x1
    /* 15518 80014918 012A082A */  slt        $at, $t1, $t2
    /* 1551C 8001491C 1420FFF3 */  bnez       $at, .L800148EC
    /* 15520 80014920 03204025 */   or        $t0, $t9, $zero
  .L80014924:
    /* 15524 80014924 00E01025 */  or         $v0, $a3, $zero
  .L80014928:
    /* 15528 80014928 03E00008 */  jr         $ra
    /* 1552C 8001492C 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel bitTableGet

/* Adds 1 to a game bit value if it still fits. */
glabel bitTableIncrement
    /* 15530 80014930 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 15534 80014934 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 15538 80014938 00803025 */  or         $a2, $a0, $zero
    /* 1553C 8001493C 00C02025 */  or         $a0, $a2, $zero
    /* 15540 80014940 0C0051FB */  jal        bitTableGet
    /* 15544 80014944 AFA60020 */   sw        $a2, 0x20($sp)
    /* 15548 80014948 8FA60020 */  lw         $a2, 0x20($sp)
    /* 1554C 8001494C 3C0E800B */  lui        $t6, %hi(D_800AE2A4)
    /* 15550 80014950 8DCEE2A4 */  lw         $t6, %lo(D_800AE2A4)($t6)
    /* 15554 80014954 00067880 */  sll        $t7, $a2, 2
    /* 15558 80014958 240A0001 */  addiu      $t2, $zero, 0x1
    /* 1555C 8001495C 01CFC021 */  addu       $t8, $t6, $t7
    /* 15560 80014960 93190002 */  lbu        $t9, 0x2($t8)
    /* 15564 80014964 24430001 */  addiu      $v1, $v0, 0x1
    /* 15568 80014968 00602825 */  or         $a1, $v1, $zero
    /* 1556C 8001496C 3328001F */  andi       $t0, $t9, 0x1F
    /* 15570 80014970 25090001 */  addiu      $t1, $t0, 0x1
    /* 15574 80014974 012A2004 */  sllv       $a0, $t2, $t1
    /* 15578 80014978 0064082A */  slt        $at, $v1, $a0
    /* 1557C 8001497C 10200005 */  beqz       $at, .L80014994
    /* 15580 80014980 00C02025 */   or        $a0, $a2, $zero
    /* 15584 80014984 0C00519C */  jal        bitTableSet
    /* 15588 80014988 AFA5001C */   sw        $a1, 0x1C($sp)
    /* 1558C 8001498C 10000002 */  b          .L80014998
    /* 15590 80014990 8FA5001C */   lw        $a1, 0x1C($sp)
  .L80014994:
    /* 15594 80014994 2465FFFF */  addiu      $a1, $v1, -0x1
  .L80014998:
    /* 15598 80014998 00A01025 */  or         $v0, $a1, $zero
    /* 1559C 8001499C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 155A0 800149A0 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 155A4 800149A4 03E00008 */  jr         $ra
    /* 155A8 800149A8 00000000 */   nop
endlabel bitTableIncrement

/* Takes 1 off a game bit value if it is not 0. */
glabel bitTableDecrement
    /* 155AC 800149AC 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 155B0 800149B0 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 155B4 800149B4 AFA40020 */  sw         $a0, 0x20($sp)
    /* 155B8 800149B8 0C0051FB */  jal        bitTableGet
    /* 155BC 800149BC 8FA40020 */   lw        $a0, 0x20($sp)
    /* 155C0 800149C0 10400006 */  beqz       $v0, .L800149DC
    /* 155C4 800149C4 8FA40020 */   lw        $a0, 0x20($sp)
    /* 155C8 800149C8 2445FFFF */  addiu      $a1, $v0, -0x1
    /* 155CC 800149CC 0C00519C */  jal        bitTableSet
    /* 155D0 800149D0 AFA5001C */   sw        $a1, 0x1C($sp)
    /* 155D4 800149D4 10000002 */  b          .L800149E0
    /* 155D8 800149D8 8FA2001C */   lw        $v0, 0x1C($sp)
  .L800149DC:
    /* 155DC 800149DC 00001025 */  or         $v0, $zero, $zero
  .L800149E0:
    /* 155E0 800149E0 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 155E4 800149E4 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 155E8 800149E8 03E00008 */  jr         $ra
    /* 155EC 800149EC 00000000 */   nop
endlabel bitTableDecrement

/* Loads a menu DLL into one of three spare slots, for objects such as shops. Does not switch menus. */
glabel menuSet
    /* 155F0 800149F0 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 155F4 800149F4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 155F8 800149F8 00803025 */  or         $a2, $a0, $zero
    /* 155FC 800149FC 3C0E8009 */  lui        $t6, %hi(D_8008CA18)
    /* 15600 80014A00 8DCECA18 */  lw         $t6, %lo(D_8008CA18)($t6)
    /* 15604 80014A04 3C038009 */  lui        $v1, %hi(D_8008CA18)
    /* 15608 80014A08 00001025 */  or         $v0, $zero, $zero
    /* 1560C 80014A0C 10CE0009 */  beq        $a2, $t6, .L80014A34
    /* 15610 80014A10 2463CA18 */   addiu     $v1, $v1, %lo(D_8008CA18)
    /* 15614 80014A14 24420001 */  addiu      $v0, $v0, 0x1
  .L80014A18:
    /* 15618 80014A18 2C410003 */  sltiu      $at, $v0, 0x3
    /* 1561C 80014A1C 10200005 */  beqz       $at, .L80014A34
    /* 15620 80014A20 00027880 */   sll       $t7, $v0, 2
    /* 15624 80014A24 006FC021 */  addu       $t8, $v1, $t7
    /* 15628 80014A28 8F190000 */  lw         $t9, 0x0($t8)
    /* 1562C 80014A2C 54D9FFFA */  bnel       $a2, $t9, .L80014A18
    /* 15630 80014A30 24420001 */   addiu     $v0, $v0, 0x1
  .L80014A34:
    /* 15634 80014A34 24010003 */  addiu      $at, $zero, 0x3
    /* 15638 80014A38 14410003 */  bne        $v0, $at, .L80014A48
    /* 1563C 80014A3C 00024080 */   sll       $t0, $v0, 2
    /* 15640 80014A40 1000000B */  b          .L80014A70
    /* 15644 80014A44 00001025 */   or        $v0, $zero, $zero
  .L80014A48:
    /* 15648 80014A48 3C098009 */  lui        $t1, %hi(D_8008CA24)
    /* 1564C 80014A4C 2529CA24 */  addiu      $t1, $t1, %lo(D_8008CA24)
    /* 15650 80014A50 01091821 */  addu       $v1, $t0, $t1
    /* 15654 80014A54 AFA30018 */  sw         $v1, 0x18($sp)
    /* 15658 80014A58 30C4FFFF */  andi       $a0, $a2, 0xFFFF
    /* 1565C 80014A5C 0C002F81 */  jal        dllLoad
    /* 15660 80014A60 24050001 */   addiu     $a1, $zero, 0x1
    /* 15664 80014A64 8FA30018 */  lw         $v1, 0x18($sp)
    /* 15668 80014A68 AC620000 */  sw         $v0, 0x0($v1)
    /* 1566C 80014A6C 24020001 */  addiu      $v0, $zero, 0x1
  .L80014A70:
    /* 15670 80014A70 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 15674 80014A74 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 15678 80014A78 03E00008 */  jr         $ra
    /* 1567C 80014A7C 00000000 */   nop
endlabel menuSet

/* counterpart of menuSet: frees the DLL in the spare slot */
glabel menuUnset
    /* 15680 80014A80 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 15684 80014A84 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 15688 80014A88 3C0E8009 */  lui        $t6, %hi(D_8008CA18)
    /* 1568C 80014A8C 8DCECA18 */  lw         $t6, %lo(D_8008CA18)($t6)
    /* 15690 80014A90 3C038009 */  lui        $v1, %hi(D_8008CA18)
    /* 15694 80014A94 00001025 */  or         $v0, $zero, $zero
    /* 15698 80014A98 108E0009 */  beq        $a0, $t6, .L80014AC0
    /* 1569C 80014A9C 2463CA18 */   addiu     $v1, $v1, %lo(D_8008CA18)
    /* 156A0 80014AA0 24420001 */  addiu      $v0, $v0, 0x1
  .L80014AA4:
    /* 156A4 80014AA4 2C410003 */  sltiu      $at, $v0, 0x3
    /* 156A8 80014AA8 10200005 */  beqz       $at, .L80014AC0
    /* 156AC 80014AAC 00027880 */   sll       $t7, $v0, 2
    /* 156B0 80014AB0 006FC021 */  addu       $t8, $v1, $t7
    /* 156B4 80014AB4 8F190000 */  lw         $t9, 0x0($t8)
    /* 156B8 80014AB8 5499FFFA */  bnel       $a0, $t9, .L80014AA4
    /* 156BC 80014ABC 24420001 */   addiu     $v0, $v0, 0x1
  .L80014AC0:
    /* 156C0 80014AC0 24010003 */  addiu      $at, $zero, 0x3
    /* 156C4 80014AC4 14410003 */  bne        $v0, $at, .L80014AD4
    /* 156C8 80014AC8 00024080 */   sll       $t0, $v0, 2
    /* 156CC 80014ACC 1000000F */  b          .L80014B0C
    /* 156D0 80014AD0 00001025 */   or        $v0, $zero, $zero
  .L80014AD4:
    /* 156D4 80014AD4 3C098009 */  lui        $t1, %hi(D_8008CA24)
    /* 156D8 80014AD8 2529CA24 */  addiu      $t1, $t1, %lo(D_8008CA24)
    /* 156DC 80014ADC 01091821 */  addu       $v1, $t0, $t1
    /* 156E0 80014AE0 8C640000 */  lw         $a0, 0x0($v1)
    /* 156E4 80014AE4 14800003 */  bnez       $a0, .L80014AF4
    /* 156E8 80014AE8 00000000 */   nop
    /* 156EC 80014AEC 10000007 */  b          .L80014B0C
    /* 156F0 80014AF0 00001025 */   or        $v0, $zero, $zero
  .L80014AF4:
    /* 156F4 80014AF4 0C003096 */  jal        dllFree
    /* 156F8 80014AF8 AFA30018 */   sw        $v1, 0x18($sp)
    /* 156FC 80014AFC 10400002 */  beqz       $v0, .L80014B08
    /* 15700 80014B00 8FA30018 */   lw        $v1, 0x18($sp)
    /* 15704 80014B04 AC600000 */  sw         $zero, 0x0($v1)
  .L80014B08:
    /* 15708 80014B08 24020001 */  addiu      $v0, $zero, 0x1
  .L80014B0C:
    /* 1570C 80014B0C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 15710 80014B10 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 15714 80014B14 03E00008 */  jr         $ra
    /* 15718 80014B18 00000000 */   nop
endlabel menuUnset

glabel loadMenuDlls
    /* 1571C 80014B1C 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 15720 80014B20 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 15724 80014B24 3C0E8009 */  lui        $t6, %hi(gDLL_wavepic)
    /* 15728 80014B28 8DCECA04 */  lw         $t6, %lo(gDLL_wavepic)($t6)
    /* 1572C 80014B2C 2404004B */  addiu      $a0, $zero, 0x4B
    /* 15730 80014B30 55C0000B */  bnel       $t6, $zero, .L80014B60
    /* 15734 80014B34 8FBF0014 */   lw        $ra, 0x14($sp)
    /* 15738 80014B38 0C002F81 */  jal        dllLoad
    /* 1573C 80014B3C 2405000A */   addiu     $a1, $zero, 0xA
    /* 15740 80014B40 3C018009 */  lui        $at, %hi(gDLL_cmdmenu)
    /* 15744 80014B44 AC22C9EC */  sw         $v0, %lo(gDLL_cmdmenu)($at)
    /* 15748 80014B48 2404004C */  addiu      $a0, $zero, 0x4C
    /* 1574C 80014B4C 0C002F81 */  jal        dllLoad
    /* 15750 80014B50 24050003 */   addiu     $a1, $zero, 0x3
    /* 15754 80014B54 3C018009 */  lui        $at, %hi(gDLL_wavepic)
    /* 15758 80014B58 AC22CA04 */  sw         $v0, %lo(gDLL_wavepic)($at)
    /* 1575C 80014B5C 8FBF0014 */  lw         $ra, 0x14($sp)
  .L80014B60:
    /* 15760 80014B60 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 15764 80014B64 03E00008 */  jr         $ra
    /* 15768 80014B68 00000000 */   nop
endlabel loadMenuDlls

/* Frees the DLLs that loadMenuDlls loaded. */
glabel freeMenuDlls
    /* 1576C 80014B6C 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 15770 80014B70 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 15774 80014B74 3C0E8009 */  lui        $t6, %hi(gDLL_wavepic)
    /* 15778 80014B78 8DCECA04 */  lw         $t6, %lo(gDLL_wavepic)($t6)
    /* 1577C 80014B7C 3C048009 */  lui        $a0, %hi(gDLL_cmdmenu)
    /* 15780 80014B80 51C0000B */  beql       $t6, $zero, .L80014BB0
    /* 15784 80014B84 8FBF0014 */   lw        $ra, 0x14($sp)
    /* 15788 80014B88 0C003096 */  jal        dllFree
    /* 1578C 80014B8C 8C84C9EC */   lw        $a0, %lo(gDLL_cmdmenu)($a0)
    /* 15790 80014B90 3C018009 */  lui        $at, %hi(gDLL_cmdmenu)
    /* 15794 80014B94 3C048009 */  lui        $a0, %hi(gDLL_wavepic)
    /* 15798 80014B98 AC20C9EC */  sw         $zero, %lo(gDLL_cmdmenu)($at)
    /* 1579C 80014B9C 0C003096 */  jal        dllFree
    /* 157A0 80014BA0 8C84CA04 */   lw        $a0, %lo(gDLL_wavepic)($a0)
    /* 157A4 80014BA4 3C018009 */  lui        $at, %hi(gDLL_wavepic)
    /* 157A8 80014BA8 AC20CA04 */  sw         $zero, %lo(gDLL_wavepic)($at)
    /* 157AC 80014BAC 8FBF0014 */  lw         $ra, 0x14($sp)
  .L80014BB0:
    /* 157B0 80014BB0 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 157B4 80014BB4 03E00008 */  jr         $ra
    /* 157B8 80014BB8 00000000 */   nop
endlabel freeMenuDlls

/* puts the new game stage back to the first */
glabel mainResetNewGameStage
    /* 157BC 80014BBC 3C01800B */  lui        $at, %hi(D_800B09C3)
    /* 157C0 80014BC0 A02009C3 */  sb         $zero, %lo(D_800B09C3)($at)
    /* 157C4 80014BC4 3C01800B */  lui        $at, %hi(D_800B09C4)
    /* 157C8 80014BC8 A02009C4 */  sb         $zero, %lo(D_800B09C4)($at)
    /* 157CC 80014BCC 03E00008 */  jr         $ra
    /* 157D0 80014BD0 00000000 */   nop
endlabel mainResetNewGameStage

/* next stage, started with mainStartNewGame */
glabel mainStartNextNewGameStage
    /* 157D4 80014BD4 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 157D8 80014BD8 3C02800B */  lui        $v0, %hi(D_800B09C3)
    /* 157DC 80014BDC 244209C3 */  addiu      $v0, $v0, %lo(D_800B09C3)
    /* 157E0 80014BE0 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 157E4 80014BE4 AFA60020 */  sw         $a2, 0x20($sp)
    /* 157E8 80014BE8 904E0000 */  lbu        $t6, 0x0($v0)
    /* 157EC 80014BEC 24190001 */  addiu      $t9, $zero, 0x1
    /* 157F0 80014BF0 25CF0001 */  addiu      $t7, $t6, 0x1
    /* 157F4 80014BF4 31F800FF */  andi       $t8, $t7, 0xFF
    /* 157F8 80014BF8 2B010005 */  slti       $at, $t8, 0x5
    /* 157FC 80014BFC 14200004 */  bnez       $at, .L80014C10
    /* 15800 80014C00 A04F0000 */   sb        $t7, 0x0($v0)
    /* 15804 80014C04 A0400000 */  sb         $zero, 0x0($v0)
    /* 15808 80014C08 3C01800B */  lui        $at, %hi(D_800B09C4)
    /* 1580C 80014C0C A03909C4 */  sb         $t9, %lo(D_800B09C4)($at)
  .L80014C10:
    /* 15810 80014C10 0C0050BC */  jal        mainStartNewGame
    /* 15814 80014C14 8FA60020 */   lw        $a2, 0x20($sp)
    /* 15818 80014C18 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 1581C 80014C1C 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 15820 80014C20 03E00008 */  jr         $ra
    /* 15824 80014C24 00000000 */   nop
endlabel mainStartNextNewGameStage

/* counts the new game stage up */
glabel mainNextNewGameStage
    /* 15828 80014C28 3C03800B */  lui        $v1, %hi(D_800B09C3)
    /* 1582C 80014C2C 906309C3 */  lbu        $v1, %lo(D_800B09C3)($v1)
    /* 15830 80014C30 24630001 */  addiu      $v1, $v1, 0x1
    /* 15834 80014C34 28610005 */  slti       $at, $v1, 0x5
    /* 15838 80014C38 54200003 */  bnel       $at, $zero, .L80014C48
    /* 1583C 80014C3C 00601025 */   or        $v0, $v1, $zero
    /* 15840 80014C40 00001825 */  or         $v1, $zero, $zero
    /* 15844 80014C44 00601025 */  or         $v0, $v1, $zero
  .L80014C48:
    /* 15848 80014C48 03E00008 */  jr         $ra
    /* 1584C 80014C4C 00000000 */   nop
endlabel mainNextNewGameStage

/* returns the new game stage AMLevelControl goes through */
glabel mainGetNewGameStage
    /* 15850 80014C50 3C02800B */  lui        $v0, %hi(D_800B09C3)
    /* 15854 80014C54 904209C3 */  lbu        $v0, %lo(D_800B09C3)($v0)
    /* 15858 80014C58 03E00008 */  jr         $ra
    /* 1585C 80014C5C 00000000 */   nop
endlabel mainGetNewGameStage

/* true after the fifth start place; the title page then draws picture 0xC5 */
glabel mainNewGameStagesDone
    /* 15860 80014C60 3C02800B */  lui        $v0, %hi(D_800B09C4)
    /* 15864 80014C64 904209C4 */  lbu        $v0, %lo(D_800B09C4)($v0)
    /* 15868 80014C68 03E00008 */  jr         $ra
    /* 1586C 80014C6C 00000000 */   nop
endlabel mainNewGameStagesDone

/* Clears the 60 stored player positions. */
glabel playerTrailClear
    /* 15870 80014C70 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 15874 80014C74 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 15878 80014C78 3C04800B */  lui        $a0, %hi(D_800AE2B0)
    /* 1587C 80014C7C 2484E2B0 */  addiu      $a0, $a0, %lo(D_800AE2B0)
    /* 15880 80014C80 0C01F3F8 */  jal        bzero
    /* 15884 80014C84 240503C0 */   addiu     $a1, $zero, 0x3C0
    /* 15888 80014C88 3C01800B */  lui        $at, %hi(D_800AE670)
    /* 1588C 80014C8C AC20E670 */  sw         $zero, %lo(D_800AE670)($at)
    /* 15890 80014C90 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 15894 80014C94 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 15898 80014C98 03E00008 */  jr         $ra
    /* 1589C 80014C9C 00000000 */   nop
endlabel playerTrailClear

/* Stores the player's position with the time in a ring of 60 entries. */
glabel playerTrailRecord
    /* 158A0 80014CA0 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 158A4 80014CA4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 158A8 80014CA8 0C008E45 */  jal        objGetPlayer
    /* 158AC 80014CAC 00000000 */   nop
    /* 158B0 80014CB0 3C04800B */  lui        $a0, %hi(D_800AE670)
    /* 158B4 80014CB4 3C05800B */  lui        $a1, %hi(D_800AE674)
    /* 158B8 80014CB8 24A5E674 */  addiu      $a1, $a1, %lo(D_800AE674)
    /* 158BC 80014CBC 2484E670 */  addiu      $a0, $a0, %lo(D_800AE670)
    /* 158C0 80014CC0 3C088009 */  lui        $t0, %hi(D_8008C950)
    /* 158C4 80014CC4 8C8E0000 */  lw         $t6, 0x0($a0)
    /* 158C8 80014CC8 9108C950 */  lbu        $t0, %lo(D_8008C950)($t0)
    /* 158CC 80014CCC 8CB90000 */  lw         $t9, 0x0($a1)
    /* 158D0 80014CD0 3C18800B */  lui        $t8, %hi(D_800AE2B0)
    /* 158D4 80014CD4 2718E2B0 */  addiu      $t8, $t8, %lo(D_800AE2B0)
    /* 158D8 80014CD8 000E7900 */  sll        $t7, $t6, 4
    /* 158DC 80014CDC 03284821 */  addu       $t1, $t9, $t0
    /* 158E0 80014CE0 01F81821 */  addu       $v1, $t7, $t8
    /* 158E4 80014CE4 1040000F */  beqz       $v0, .L80014D24
    /* 158E8 80014CE8 ACA90000 */   sw        $t1, 0x0($a1)
    /* 158EC 80014CEC C444000C */  lwc1       $f4, 0xC($v0)
    /* 158F0 80014CF0 E4640000 */  swc1       $f4, 0x0($v1)
    /* 158F4 80014CF4 C4460010 */  lwc1       $f6, 0x10($v0)
    /* 158F8 80014CF8 E4660004 */  swc1       $f6, 0x4($v1)
    /* 158FC 80014CFC C4480014 */  lwc1       $f8, 0x14($v0)
    /* 15900 80014D00 E4680008 */  swc1       $f8, 0x8($v1)
    /* 15904 80014D04 8CAA0000 */  lw         $t2, 0x0($a1)
    /* 15908 80014D08 AC6A000C */  sw         $t2, 0xC($v1)
    /* 1590C 80014D0C 8C8B0000 */  lw         $t3, 0x0($a0)
    /* 15910 80014D10 256C0001 */  addiu      $t4, $t3, 0x1
    /* 15914 80014D14 2981003C */  slti       $at, $t4, 0x3C
    /* 15918 80014D18 14200002 */  bnez       $at, .L80014D24
    /* 1591C 80014D1C AC8C0000 */   sw        $t4, 0x0($a0)
    /* 15920 80014D20 AC800000 */  sw         $zero, 0x0($a0)
  .L80014D24:
    /* 15924 80014D24 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 15928 80014D28 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 1592C 80014D2C 03E00008 */  jr         $ra
    /* 15930 80014D30 00000000 */   nop
endlabel playerTrailRecord

/* Where was the player n seconds ago? */
glabel playerTrailGet
    /* 15934 80014D34 3C08800B */  lui        $t0, %hi(D_800AE2B0)
    /* 15938 80014D38 2508E2B0 */  addiu      $t0, $t0, %lo(D_800AE2B0)
    /* 1593C 80014D3C AFA50004 */  sw         $a1, 0x4($sp)
    /* 15940 80014D40 3C0E800B */  lui        $t6, %hi(D_800AE674)
    /* 15944 80014D44 8DCEE674 */  lw         $t6, %lo(D_800AE674)($t6)
    /* 15948 80014D48 2403003C */  addiu      $v1, $zero, 0x3C
    /* 1594C 80014D4C 3C18800B */  lui        $t8, %hi(D_800AE670)
    /* 15950 80014D50 448E2000 */  mtc1       $t6, $f4
    /* 15954 80014D54 3C09800B */  lui        $t1, %hi(D_800AE660)
    /* 15958 80014D58 05C10005 */  bgez       $t6, .L80014D70
    /* 1595C 80014D5C 468021A0 */   cvt.s.w   $f6, $f4
    /* 15960 80014D60 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 15964 80014D64 44814000 */  mtc1       $at, $f8
    /* 15968 80014D68 00000000 */  nop
    /* 1596C 80014D6C 46083180 */  add.s      $f6, $f6, $f8
  .L80014D70:
    /* 15970 80014D70 3C014270 */  lui        $at, (0x42700000 >> 16)
    /* 15974 80014D74 44815000 */  mtc1       $at, $f10
    /* 15978 80014D78 24020001 */  addiu      $v0, $zero, 0x1
    /* 1597C 80014D7C 3C014F00 */  lui        $at, (0x4F000000 >> 16)
    /* 15980 80014D80 460A6402 */  mul.s      $f16, $f12, $f10
    /* 15984 80014D84 8FAA0004 */  lw         $t2, 0x4($sp)
    /* 15988 80014D88 46103481 */  sub.s      $f18, $f6, $f16
    /* 1598C 80014D8C 444FF800 */  cfc1       $t7, $31
    /* 15990 80014D90 44C2F800 */  ctc1       $v0, $31
    /* 15994 80014D94 00000000 */  nop
    /* 15998 80014D98 46009124 */  cvt.w.s    $f4, $f18
    /* 1599C 80014D9C 4442F800 */  cfc1       $v0, $31
    /* 159A0 80014DA0 00000000 */  nop
    /* 159A4 80014DA4 30420078 */  andi       $v0, $v0, 0x78
    /* 159A8 80014DA8 50400013 */  beql       $v0, $zero, .L80014DF8
    /* 159AC 80014DAC 44022000 */   mfc1      $v0, $f4
    /* 159B0 80014DB0 44812000 */  mtc1       $at, $f4
    /* 159B4 80014DB4 24020001 */  addiu      $v0, $zero, 0x1
    /* 159B8 80014DB8 46049101 */  sub.s      $f4, $f18, $f4
    /* 159BC 80014DBC 44C2F800 */  ctc1       $v0, $31
    /* 159C0 80014DC0 00000000 */  nop
    /* 159C4 80014DC4 46002124 */  cvt.w.s    $f4, $f4
    /* 159C8 80014DC8 4442F800 */  cfc1       $v0, $31
    /* 159CC 80014DCC 00000000 */  nop
    /* 159D0 80014DD0 30420078 */  andi       $v0, $v0, 0x78
    /* 159D4 80014DD4 14400005 */  bnez       $v0, .L80014DEC
    /* 159D8 80014DD8 00000000 */   nop
    /* 159DC 80014DDC 44022000 */  mfc1       $v0, $f4
    /* 159E0 80014DE0 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 159E4 80014DE4 10000007 */  b          .L80014E04
    /* 159E8 80014DE8 00411025 */   or        $v0, $v0, $at
  .L80014DEC:
    /* 159EC 80014DEC 10000005 */  b          .L80014E04
    /* 159F0 80014DF0 2402FFFF */   addiu     $v0, $zero, -0x1
    /* 159F4 80014DF4 44022000 */  mfc1       $v0, $f4
  .L80014DF8:
    /* 159F8 80014DF8 00000000 */  nop
    /* 159FC 80014DFC 0440FFFB */  bltz       $v0, .L80014DEC
    /* 15A00 80014E00 00000000 */   nop
  .L80014E04:
    /* 15A04 80014E04 8F18E670 */  lw         $t8, %lo(D_800AE670)($t8)
    /* 15A08 80014E08 44CFF800 */  ctc1       $t7, $31
    /* 15A0C 80014E0C 2529E660 */  addiu      $t1, $t1, %lo(D_800AE660)
    /* 15A10 80014E10 0018C900 */  sll        $t9, $t8, 4
    /* 15A14 80014E14 01192021 */  addu       $a0, $t0, $t9
    /* 15A18 80014E18 2484FFF0 */  addiu      $a0, $a0, -0x10
  .L80014E1C:
    /* 15A1C 80014E1C 0088082B */  sltu       $at, $a0, $t0
    /* 15A20 80014E20 10200002 */  beqz       $at, .L80014E2C
    /* 15A24 80014E24 00602825 */   or        $a1, $v1, $zero
    /* 15A28 80014E28 01202025 */  or         $a0, $t1, $zero
  .L80014E2C:
    /* 15A2C 80014E2C 10600006 */  beqz       $v1, .L80014E48
    /* 15A30 80014E30 2463FFFF */   addiu     $v1, $v1, -0x1
    /* 15A34 80014E34 8C85000C */  lw         $a1, 0xC($a0)
    /* 15A38 80014E38 10A00003 */  beqz       $a1, .L80014E48
    /* 15A3C 80014E3C 0045082B */   sltu      $at, $v0, $a1
    /* 15A40 80014E40 5420FFF6 */  bnel       $at, $zero, .L80014E1C
    /* 15A44 80014E44 2484FFF0 */   addiu     $a0, $a0, -0x10
  .L80014E48:
    /* 15A48 80014E48 C4880000 */  lwc1       $f8, 0x0($a0)
    /* 15A4C 80014E4C E5480000 */  swc1       $f8, 0x0($t2)
    /* 15A50 80014E50 C48A0004 */  lwc1       $f10, 0x4($a0)
    /* 15A54 80014E54 E4CA0000 */  swc1       $f10, 0x0($a2)
    /* 15A58 80014E58 C4860008 */  lwc1       $f6, 0x8($a0)
    /* 15A5C 80014E5C E4E60000 */  swc1       $f6, 0x0($a3)
    /* 15A60 80014E60 03E00008 */  jr         $ra
    /* 15A64 80014E64 00000000 */   nop
endlabel playerTrailGet
    /* 15A68 80014E68 00000000 */  nop
    /* 15A6C 80014E6C 00000000 */  nop
