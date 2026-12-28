.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* effect share of a channel */
glabel n_alSeqpGetChlFXMix
    /* 67F20 80067320 30A500FF */  andi       $a1, $a1, 0xFF
    /* 67F24 80067324 8C8E0060 */  lw         $t6, 0x60($a0)
    /* 67F28 80067328 00057900 */  sll        $t7, $a1, 4
    /* 67F2C 8006732C 01E57823 */  subu       $t7, $t7, $a1
    /* 67F30 80067330 000F7880 */  sll        $t7, $t7, 2
    /* 67F34 80067334 01CFC021 */  addu       $t8, $t6, $t7
    /* 67F38 80067338 03E00008 */  jr         $ra
    /* 67F3C 8006733C 9302000A */   lbu       $v0, 0xA($t8)
endlabel n_alSeqpGetChlFXMix

/* nothing but a return */
glabel n_alSeqpEmpty7340
    /* 67F40 80067340 03E00008 */  jr         $ra
    /* 67F44 80067344 00000000 */   nop
    /* 67F48 80067348 03E00008 */  jr         $ra
    /* 67F4C 8006734C 00000000 */   nop
endlabel n_alSeqpEmpty7340

/* Allocates the buffers of the speech decoder and sets its volume. */
glabel mpegInit
    /* 67F50 80067350 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 67F54 80067354 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 67F58 80067358 AFA40020 */  sw         $a0, 0x20($sp)
    /* 67F5C 8006735C 3C04800C */  lui        $a0, %hi(D_800BFF00)
    /* 67F60 80067360 2484FF00 */  addiu      $a0, $a0, %lo(D_800BFF00)
    /* 67F64 80067364 0C01F3F8 */  jal        bzero
    /* 67F68 80067368 24050064 */   addiu     $a1, $zero, 0x64
    /* 67F6C 8006736C 240E0001 */  addiu      $t6, $zero, 0x1
    /* 67F70 80067370 AFAE0010 */  sw         $t6, 0x10($sp)
    /* 67F74 80067374 00002025 */  or         $a0, $zero, $zero
    /* 67F78 80067378 00002825 */  or         $a1, $zero, $zero
    /* 67F7C 8006737C 8FA60020 */  lw         $a2, 0x20($sp)
    /* 67F80 80067380 0C005EEA */  jal        mmAudioHeapReset
    /* 67F84 80067384 3407A410 */   ori       $a3, $zero, 0xA410
    /* 67F88 80067388 3C01800C */  lui        $at, %hi(D_800C01C0)
    /* 67F8C 8006738C AC2201C0 */  sw         $v0, %lo(D_800C01C0)($at)
    /* 67F90 80067390 240F0001 */  addiu      $t7, $zero, 0x1
    /* 67F94 80067394 AFAF0010 */  sw         $t7, 0x10($sp)
    /* 67F98 80067398 00002025 */  or         $a0, $zero, $zero
    /* 67F9C 8006739C 00002825 */  or         $a1, $zero, $zero
    /* 67FA0 800673A0 8FA60020 */  lw         $a2, 0x20($sp)
    /* 67FA4 800673A4 0C005EEA */  jal        mmAudioHeapReset
    /* 67FA8 800673A8 34078000 */   ori       $a3, $zero, 0x8000
    /* 67FAC 800673AC 3C01800C */  lui        $at, %hi(D_800C01C4)
    /* 67FB0 800673B0 AC2201C4 */  sw         $v0, %lo(D_800C01C4)($at)
    /* 67FB4 800673B4 0C01C8C9 */  jal        mpegInitTablesOnce
    /* 67FB8 800673B8 00000000 */   nop
    /* 67FBC 800673BC 24180050 */  addiu      $t8, $zero, 0x50
    /* 67FC0 800673C0 AFB80010 */  sw         $t8, 0x10($sp)
    /* 67FC4 800673C4 00002025 */  or         $a0, $zero, $zero
    /* 67FC8 800673C8 00002825 */  or         $a1, $zero, $zero
    /* 67FCC 800673CC 8FA60020 */  lw         $a2, 0x20($sp)
    /* 67FD0 800673D0 0C005EEA */  jal        mmAudioHeapReset
    /* 67FD4 800673D4 24070001 */   addiu     $a3, $zero, 0x1
    /* 67FD8 800673D8 3C01800C */  lui        $at, %hi(D_800BFF08)
    /* 67FDC 800673DC AC22FF08 */  sw         $v0, %lo(D_800BFF08)($at)
    /* 67FE0 800673E0 24190440 */  addiu      $t9, $zero, 0x440
    /* 67FE4 800673E4 AFB90010 */  sw         $t9, 0x10($sp)
    /* 67FE8 800673E8 00002025 */  or         $a0, $zero, $zero
    /* 67FEC 800673EC 00002825 */  or         $a1, $zero, $zero
    /* 67FF0 800673F0 8FA60020 */  lw         $a2, 0x20($sp)
    /* 67FF4 800673F4 0C005EEA */  jal        mmAudioHeapReset
    /* 67FF8 800673F8 24070001 */   addiu     $a3, $zero, 0x1
    /* 67FFC 800673FC 3C08800C */  lui        $t0, %hi(D_800BFF00)
    /* 68000 80067400 2508FF00 */  addiu      $t0, $t0, %lo(D_800BFF00)
    /* 68004 80067404 AD020044 */  sw         $v0, 0x44($t0)
    /* 68008 80067408 3C01800C */  lui        $at, %hi(D_800BFF50)
    /* 6800C 8006740C AC20FF50 */  sw         $zero, %lo(D_800BFF50)($at)
    /* 68010 80067410 24097FFF */  addiu      $t1, $zero, 0x7FFF
    /* 68014 80067414 3C01800C */  lui        $at, %hi(D_800BFF54)
    /* 68018 80067418 AC29FF54 */  sw         $t1, %lo(D_800BFF54)($at)
    /* 6801C 8006741C 3C01800C */  lui        $at, %hi(D_800BFF5C)
    /* 68020 80067420 240A0040 */  addiu      $t2, $zero, 0x40
    /* 68024 80067424 240B0040 */  addiu      $t3, $zero, 0x40
    /* 68028 80067428 A42BFF5C */  sh         $t3, %lo(D_800BFF5C)($at)
    /* 6802C 8006742C A42AFF5E */  sh         $t2, %lo(D_800BFF5E)($at)
    /* 68030 80067430 240C7FFF */  addiu      $t4, $zero, 0x7FFF
    /* 68034 80067434 3C01800C */  lui        $at, %hi(D_800BFF0E)
    /* 68038 80067438 A42CFF0E */  sh         $t4, %lo(D_800BFF0E)($at)
    /* 6803C 8006743C 240D0040 */  addiu      $t5, $zero, 0x40
    /* 68040 80067440 3C01800C */  lui        $at, %hi(D_800BFF0C)
    /* 68044 80067444 A42DFF0C */  sh         $t5, %lo(D_800BFF0C)($at)
    /* 68048 80067448 3C0E800C */  lui        $t6, %hi(D_800BFF0C)
    /* 6804C 8006744C 85CEFF0C */  lh         $t6, %lo(D_800BFF0C)($t6)
    /* 68050 80067450 3C188009 */  lui        $t8, %hi(D_80093970)
    /* 68054 80067454 3C19800C */  lui        $t9, %hi(D_800BFF0E)
    /* 68058 80067458 000E7840 */  sll        $t7, $t6, 1
    /* 6805C 8006745C 030FC021 */  addu       $t8, $t8, $t7
    /* 68060 80067460 87183970 */  lh         $t8, %lo(D_80093970)($t8)
    /* 68064 80067464 8739FF0E */  lh         $t9, %lo(D_800BFF0E)($t9)
    /* 68068 80067468 3C01800C */  lui        $at, %hi(D_800BFF10)
    /* 6806C 8006746C 03190019 */  multu      $t8, $t9
    /* 68070 80067470 00004012 */  mflo       $t0
    /* 68074 80067474 00084BC3 */  sra        $t1, $t0, 15
    /* 68078 80067478 A429FF10 */  sh         $t1, %lo(D_800BFF10)($at)
    /* 6807C 8006747C 3C0A800C */  lui        $t2, %hi(D_800BFF0C)
    /* 68080 80067480 854AFF0C */  lh         $t2, %lo(D_800BFF0C)($t2)
    /* 68084 80067484 3C0D8009 */  lui        $t5, %hi(D_80093A6E)
    /* 68088 80067488 3C0E800C */  lui        $t6, %hi(D_800BFF0E)
    /* 6808C 8006748C 000A5823 */  negu       $t3, $t2
    /* 68090 80067490 000B6040 */  sll        $t4, $t3, 1
    /* 68094 80067494 01AC6821 */  addu       $t5, $t5, $t4
    /* 68098 80067498 85AD3A6E */  lh         $t5, %lo(D_80093A6E)($t5)
    /* 6809C 8006749C 85CEFF0E */  lh         $t6, %lo(D_800BFF0E)($t6)
    /* 680A0 800674A0 3C01800C */  lui        $at, %hi(D_800BFF12)
    /* 680A4 800674A4 01AE0019 */  multu      $t5, $t6
    /* 680A8 800674A8 00007812 */  mflo       $t7
    /* 680AC 800674AC 000FC3C3 */  sra        $t8, $t7, 15
    /* 680B0 800674B0 A438FF12 */  sh         $t8, %lo(D_800BFF12)($at)
    /* 680B4 800674B4 24190001 */  addiu      $t9, $zero, 0x1
    /* 680B8 800674B8 3C01800C */  lui        $at, %hi(D_800BFF24)
    /* 680BC 800674BC A439FF24 */  sh         $t9, %lo(D_800BFF24)($at)
    /* 680C0 800674C0 24087FFC */  addiu      $t0, $zero, 0x7FFC
    /* 680C4 800674C4 3C01800C */  lui        $at, %hi(D_800BFF14)
    /* 680C8 800674C8 A428FF14 */  sh         $t0, %lo(D_800BFF14)($at)
    /* 680CC 800674CC 3C01800C */  lui        $at, %hi(D_800BFF16)
    /* 680D0 800674D0 A420FF16 */  sh         $zero, %lo(D_800BFF16)($at)
    /* 680D4 800674D4 3C048007 */  lui        $a0, %hi(mpegRead)
    /* 680D8 800674D8 0C01A098 */  jal        mpegSetReader
    /* 680DC 800674DC 24848278 */   addiu     $a0, $a0, %lo(mpegRead)
    /* 680E0 800674E0 10000001 */  b          .L800674E8
    /* 680E4 800674E4 00000000 */   nop
  .L800674E8:
    /* 680E8 800674E8 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 680EC 800674EC 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 680F0 800674F0 03E00008 */  jr         $ra
    /* 680F4 800674F4 00000000 */   nop
endlabel mpegInit

/* Starts to decode a track at an address in the cartridge. */
glabel mpegStart
    /* 680F8 800674F8 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 680FC 800674FC AFBF0014 */  sw         $ra, 0x14($sp)
    /* 68100 80067500 AFA40018 */  sw         $a0, 0x18($sp)
    /* 68104 80067504 AFA5001C */  sw         $a1, 0x1C($sp)
    /* 68108 80067508 3C0E800C */  lui        $t6, %hi(D_800BFF4C)
    /* 6810C 8006750C 8DCEFF4C */  lw         $t6, %lo(D_800BFF4C)($t6)
    /* 68110 80067510 15C00003 */  bnez       $t6, .L80067520
    /* 68114 80067514 00000000 */   nop
    /* 68118 80067518 10000018 */  b          .L8006757C
    /* 6811C 8006751C 00000000 */   nop
  .L80067520:
    /* 68120 80067520 8FAF0018 */  lw         $t7, 0x18($sp)
    /* 68124 80067524 3C01800C */  lui        $at, %hi(D_800BFF00)
    /* 68128 80067528 AC2FFF00 */  sw         $t7, %lo(D_800BFF00)($at)
    /* 6812C 8006752C 8FB8001C */  lw         $t8, 0x1C($sp)
    /* 68130 80067530 3C01800C */  lui        $at, %hi(D_800BFF30)
    /* 68134 80067534 AC38FF30 */  sw         $t8, %lo(D_800BFF30)($at)
    /* 68138 80067538 3C01800C */  lui        $at, %hi(D_800BFF34)
    /* 6813C 8006753C AC20FF34 */  sw         $zero, %lo(D_800BFF34)($at)
    /* 68140 80067540 3C01800C */  lui        $at, %hi(D_800BFF58)
    /* 68144 80067544 AC20FF58 */  sw         $zero, %lo(D_800BFF58)($at)
    /* 68148 80067548 24197FFF */  addiu      $t9, $zero, 0x7FFF
    /* 6814C 8006754C 3C01800C */  lui        $at, %hi(D_800BFF54)
    /* 68150 80067550 AC39FF54 */  sw         $t9, %lo(D_800BFF54)($at)
    /* 68154 80067554 24080005 */  addiu      $t0, $zero, 0x5
    /* 68158 80067558 3C01800C */  lui        $at, %hi(D_800BFF60)
    /* 6815C 8006755C A028FF60 */  sb         $t0, %lo(D_800BFF60)($at)
    /* 68160 80067560 0C01A0DF */  jal        mpegReadAhead
    /* 68164 80067564 00000000 */   nop
    /* 68168 80067568 24090004 */  addiu      $t1, $zero, 0x4
    /* 6816C 8006756C 3C01800C */  lui        $at, %hi(D_800BFF50)
    /* 68170 80067570 AC29FF50 */  sw         $t1, %lo(D_800BFF50)($at)
    /* 68174 80067574 10000001 */  b          .L8006757C
    /* 68178 80067578 00000000 */   nop
  .L8006757C:
    /* 6817C 8006757C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 68180 80067580 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 68184 80067584 03E00008 */  jr         $ra
    /* 68188 80067588 00000000 */   nop
endlabel mpegStart

/* state 3 of the MP3 player */
glabel mpegStop
    /* 6818C 8006758C 240E0003 */  addiu      $t6, $zero, 0x3
    /* 68190 80067590 3C01800C */  lui        $at, %hi(D_800BFF50)
    /* 68194 80067594 AC2EFF50 */  sw         $t6, %lo(D_800BFF50)($at)
    /* 68198 80067598 03E00008 */  jr         $ra
    /* 6819C 8006759C 00000000 */   nop
    /* 681A0 800675A0 03E00008 */  jr         $ra
    /* 681A4 800675A4 00000000 */   nop
endlabel mpegStop

/* state 2 of the MP3 player */
glabel mpegPause
    /* 681A8 800675A8 240E0002 */  addiu      $t6, $zero, 0x2
    /* 681AC 800675AC 3C01800C */  lui        $at, %hi(D_800BFF50)
    /* 681B0 800675B0 AC2EFF50 */  sw         $t6, %lo(D_800BFF50)($at)
    /* 681B4 800675B4 03E00008 */  jr         $ra
    /* 681B8 800675B8 00000000 */   nop
    /* 681BC 800675BC 03E00008 */  jr         $ra
    /* 681C0 800675C0 00000000 */   nop
endlabel mpegPause

/* state 5 of the MP3 player */
glabel mpegResume
    /* 681C4 800675C4 240E0005 */  addiu      $t6, $zero, 0x5
    /* 681C8 800675C8 3C01800C */  lui        $at, %hi(D_800BFF60)
    /* 681CC 800675CC A02EFF60 */  sb         $t6, %lo(D_800BFF60)($at)
    /* 681D0 800675D0 240F0005 */  addiu      $t7, $zero, 0x5
    /* 681D4 800675D4 3C01800C */  lui        $at, %hi(D_800BFF50)
    /* 681D8 800675D8 AC2FFF50 */  sw         $t7, %lo(D_800BFF50)($at)
    /* 681DC 800675DC 03E00008 */  jr         $ra
    /* 681E0 800675E0 00000000 */   nop
    /* 681E4 800675E4 03E00008 */  jr         $ra
    /* 681E8 800675E8 00000000 */   nop
endlabel mpegResume

/* State of the speech player, or 0 if it is not active. */
glabel mpegGetState
    /* 681EC 800675EC 3C0E800C */  lui        $t6, %hi(D_800BFF50)
    /* 681F0 800675F0 8DCEFF50 */  lw         $t6, %lo(D_800BFF50)($t6)
    /* 681F4 800675F4 24010001 */  addiu      $at, $zero, 0x1
    /* 681F8 800675F8 11C1000A */  beq        $t6, $at, .L80067624
    /* 681FC 800675FC 00000000 */   nop
    /* 68200 80067600 24010004 */  addiu      $at, $zero, 0x4
    /* 68204 80067604 11C10007 */  beq        $t6, $at, .L80067624
    /* 68208 80067608 00000000 */   nop
    /* 6820C 8006760C 24010005 */  addiu      $at, $zero, 0x5
    /* 68210 80067610 11C10004 */  beq        $t6, $at, .L80067624
    /* 68214 80067614 00000000 */   nop
    /* 68218 80067618 24010002 */  addiu      $at, $zero, 0x2
    /* 6821C 8006761C 15C10006 */  bne        $t6, $at, .L80067638
    /* 68220 80067620 00000000 */   nop
  .L80067624:
    /* 68224 80067624 3C02800C */  lui        $v0, %hi(D_800BFF50)
    /* 68228 80067628 03E00008 */  jr         $ra
    /* 6822C 8006762C 8C42FF50 */   lw        $v0, %lo(D_800BFF50)($v0)
    /* 68230 80067630 10000003 */  b          .L80067640
    /* 68234 80067634 00000000 */   nop
  .L80067638:
    /* 68238 80067638 03E00008 */  jr         $ra
    /* 6823C 8006763C 00001025 */   or        $v0, $zero, $zero
  .L80067640:
    /* 68240 80067640 03E00008 */  jr         $ra
    /* 68244 80067644 00000000 */   nop
    /* 68248 80067648 03E00008 */  jr         $ra
    /* 6824C 8006764C 00000000 */   nop
endlabel mpegGetState

/* volume 0-0x7FFF and the time to reach it */
glabel mpegSetVolume
    /* 68250 80067650 04810004 */  bgez       $a0, .L80067664
    /* 68254 80067654 00000000 */   nop
    /* 68258 80067658 3C01800C */  lui        $at, %hi(D_800BFF54)
    /* 6825C 8006765C 1000000B */  b          .L8006768C
    /* 68260 80067660 AC20FF54 */   sw        $zero, %lo(D_800BFF54)($at)
  .L80067664:
    /* 68264 80067664 34018000 */  ori        $at, $zero, 0x8000
    /* 68268 80067668 0081082A */  slt        $at, $a0, $at
    /* 6826C 8006766C 14200005 */  bnez       $at, .L80067684
    /* 68270 80067670 00000000 */   nop
    /* 68274 80067674 240E7FFF */  addiu      $t6, $zero, 0x7FFF
    /* 68278 80067678 3C01800C */  lui        $at, %hi(D_800BFF54)
    /* 6827C 8006767C 10000003 */  b          .L8006768C
    /* 68280 80067680 AC2EFF54 */   sw        $t6, %lo(D_800BFF54)($at)
  .L80067684:
    /* 68284 80067684 3C01800C */  lui        $at, %hi(D_800BFF54)
    /* 68288 80067688 AC24FF54 */  sw         $a0, %lo(D_800BFF54)($at)
  .L8006768C:
    /* 6828C 8006768C 3C01800C */  lui        $at, %hi(D_800BFF58)
    /* 68290 80067690 AC25FF58 */  sw         $a1, %lo(D_800BFF58)($at)
    /* 68294 80067694 03E00008 */  jr         $ra
    /* 68298 80067698 00000000 */   nop
    /* 6829C 8006769C 03E00008 */  jr         $ra
    /* 682A0 800676A0 00000000 */   nop
endlabel mpegSetVolume

/* pan 0-127, at once when asked */
glabel mpegSetPan
    /* 682A4 800676A4 28810080 */  slti       $at, $a0, 0x80
    /* 682A8 800676A8 14200002 */  bnez       $at, .L800676B4
    /* 682AC 800676AC 00000000 */   nop
    /* 682B0 800676B0 2404007F */  addiu      $a0, $zero, 0x7F
  .L800676B4:
    /* 682B4 800676B4 04810002 */  bgez       $a0, .L800676C0
    /* 682B8 800676B8 00000000 */   nop
    /* 682BC 800676BC 00002025 */  or         $a0, $zero, $zero
  .L800676C0:
    /* 682C0 800676C0 3C01800C */  lui        $at, %hi(D_800BFF5E)
    /* 682C4 800676C4 A424FF5E */  sh         $a0, %lo(D_800BFF5E)($at)
    /* 682C8 800676C8 10A00005 */  beqz       $a1, .L800676E0
    /* 682CC 800676CC 00000000 */   nop
    /* 682D0 800676D0 3C0E800C */  lui        $t6, %hi(D_800BFF5E)
    /* 682D4 800676D4 85CEFF5E */  lh         $t6, %lo(D_800BFF5E)($t6)
    /* 682D8 800676D8 3C01800C */  lui        $at, %hi(D_800BFF5C)
    /* 682DC 800676DC A42EFF5C */  sh         $t6, %lo(D_800BFF5C)($at)
  .L800676E0:
    /* 682E0 800676E0 03E00008 */  jr         $ra
    /* 682E4 800676E4 00000000 */   nop
    /* 682E8 800676E8 03E00008 */  jr         $ra
    /* 682EC 800676EC 00000000 */   nop
endlabel mpegSetPan

/* Adds the decoded speech to the audio command list, with volume and pan. */
glabel mpegPull
    /* 682F0 800676F0 27BDFF98 */  addiu      $sp, $sp, -0x68
    /* 682F4 800676F4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 682F8 800676F8 AFA40068 */  sw         $a0, 0x68($sp)
    /* 682FC 800676FC AFA5006C */  sw         $a1, 0x6C($sp)
    /* 68300 80067700 AFA0005C */  sw         $zero, 0x5C($sp)
    /* 68304 80067704 AFA00054 */  sw         $zero, 0x54($sp)
    /* 68308 80067708 240E04E0 */  addiu      $t6, $zero, 0x4E0
    /* 6830C 8006770C AFAE004C */  sw         $t6, 0x4C($sp)
    /* 68310 80067710 240F0650 */  addiu      $t7, $zero, 0x650
    /* 68314 80067714 AFAF0048 */  sw         $t7, 0x48($sp)
    /* 68318 80067718 3C18800C */  lui        $t8, %hi(D_800BFF5C)
    /* 6831C 8006771C 3C19800C */  lui        $t9, %hi(D_800BFF5E)
    /* 68320 80067720 8739FF5E */  lh         $t9, %lo(D_800BFF5E)($t9)
    /* 68324 80067724 8718FF5C */  lh         $t8, %lo(D_800BFF5C)($t8)
    /* 68328 80067728 13190024 */  beq        $t8, $t9, .L800677BC
    /* 6832C 8006772C 00000000 */   nop
    /* 68330 80067730 3C08800C */  lui        $t0, %hi(D_800BFF5E)
    /* 68334 80067734 3C09800C */  lui        $t1, %hi(D_800BFF5C)
    /* 68338 80067738 8529FF5C */  lh         $t1, %lo(D_800BFF5C)($t1)
    /* 6833C 8006773C 8508FF5E */  lh         $t0, %lo(D_800BFF5E)($t0)
    /* 68340 80067740 01095023 */  subu       $t2, $t0, $t1
    /* 68344 80067744 AFAA0060 */  sw         $t2, 0x60($sp)
    /* 68348 80067748 8FAB0060 */  lw         $t3, 0x60($sp)
    /* 6834C 8006774C 2961FFFE */  slti       $at, $t3, -0x2
    /* 68350 80067750 1420000B */  bnez       $at, .L80067780
    /* 68354 80067754 00000000 */   nop
    /* 68358 80067758 29610003 */  slti       $at, $t3, 0x3
    /* 6835C 8006775C 10200008 */  beqz       $at, .L80067780
    /* 68360 80067760 00000000 */   nop
    /* 68364 80067764 3C0C800C */  lui        $t4, %hi(D_800BFF5C)
    /* 68368 80067768 858CFF5C */  lh         $t4, %lo(D_800BFF5C)($t4)
    /* 6836C 8006776C 8FAD0060 */  lw         $t5, 0x60($sp)
    /* 68370 80067770 3C01800C */  lui        $at, %hi(D_800BFF5C)
    /* 68374 80067774 018D7021 */  addu       $t6, $t4, $t5
    /* 68378 80067778 10000010 */  b          .L800677BC
    /* 6837C 8006777C A42EFF5C */   sh        $t6, %lo(D_800BFF5C)($at)
  .L80067780:
    /* 68380 80067780 8FAF0060 */  lw         $t7, 0x60($sp)
    /* 68384 80067784 29E10003 */  slti       $at, $t7, 0x3
    /* 68388 80067788 14200007 */  bnez       $at, .L800677A8
    /* 6838C 8006778C 00000000 */   nop
    /* 68390 80067790 3C18800C */  lui        $t8, %hi(D_800BFF5C)
    /* 68394 80067794 8718FF5C */  lh         $t8, %lo(D_800BFF5C)($t8)
    /* 68398 80067798 3C01800C */  lui        $at, %hi(D_800BFF5C)
    /* 6839C 8006779C 27190002 */  addiu      $t9, $t8, 0x2
    /* 683A0 800677A0 10000006 */  b          .L800677BC
    /* 683A4 800677A4 A439FF5C */   sh        $t9, %lo(D_800BFF5C)($at)
  .L800677A8:
    /* 683A8 800677A8 3C08800C */  lui        $t0, %hi(D_800BFF5C)
    /* 683AC 800677AC 8508FF5C */  lh         $t0, %lo(D_800BFF5C)($t0)
    /* 683B0 800677B0 3C01800C */  lui        $at, %hi(D_800BFF5C)
    /* 683B4 800677B4 2509FFFE */  addiu      $t1, $t0, -0x2
    /* 683B8 800677B8 A429FF5C */  sh         $t1, %lo(D_800BFF5C)($at)
  .L800677BC:
    /* 683BC 800677BC 3C0A800C */  lui        $t2, %hi(D_800BFF50)
    /* 683C0 800677C0 8D4AFF50 */  lw         $t2, %lo(D_800BFF50)($t2)
    /* 683C4 800677C4 24010004 */  addiu      $at, $zero, 0x4
    /* 683C8 800677C8 15410033 */  bne        $t2, $at, .L80067898
    /* 683CC 800677CC 00000000 */   nop
    /* 683D0 800677D0 0C01A0DF */  jal        mpegReadAhead
    /* 683D4 800677D4 00000000 */   nop
    /* 683D8 800677D8 3C0B800C */  lui        $t3, %hi(D_800BFF60)
    /* 683DC 800677DC 916BFF60 */  lbu        $t3, %lo(D_800BFF60)($t3)
    /* 683E0 800677E0 15600028 */  bnez       $t3, .L80067884
    /* 683E4 800677E4 00000000 */   nop
    /* 683E8 800677E8 3C05800C */  lui        $a1, %hi(D_800BFF4C)
    /* 683EC 800677EC 3C06800C */  lui        $a2, %hi(D_800BFF30)
    /* 683F0 800677F0 8CC6FF30 */  lw         $a2, %lo(D_800BFF30)($a2)
    /* 683F4 800677F4 8CA5FF4C */  lw         $a1, %lo(D_800BFF4C)($a1)
    /* 683F8 800677F8 0C01C8E0 */  jal        mpegOpen
    /* 683FC 800677FC 00002025 */   or        $a0, $zero, $zero
    /* 68400 80067800 3C01800C */  lui        $at, %hi(D_800BFF04)
    /* 68404 80067804 AC22FF04 */  sw         $v0, %lo(D_800BFF04)($at)
    /* 68408 80067808 3C0C800C */  lui        $t4, %hi(D_800BFF04)
    /* 6840C 8006780C 8D8CFF04 */  lw         $t4, %lo(D_800BFF04)($t4)
    /* 68410 80067810 15800007 */  bnez       $t4, .L80067830
    /* 68414 80067814 00000000 */   nop
    /* 68418 80067818 3C01800C */  lui        $at, %hi(D_800BFF50)
    /* 6841C 8006781C AC20FF50 */  sw         $zero, %lo(D_800BFF50)($at)
    /* 68420 80067820 10000206 */  b          .L8006803C
    /* 68424 80067824 00001025 */   or        $v0, $zero, $zero
    /* 68428 80067828 10000014 */  b          .L8006787C
    /* 6842C 8006782C 00000000 */   nop
  .L80067830:
    /* 68430 80067830 240D0001 */  addiu      $t5, $zero, 0x1
    /* 68434 80067834 3C01800C */  lui        $at, %hi(D_800BFF50)
    /* 68438 80067838 AC2DFF50 */  sw         $t5, %lo(D_800BFF50)($at)
    /* 6843C 8006783C 240E0001 */  addiu      $t6, $zero, 0x1
    /* 68440 80067840 3C01800C */  lui        $at, %hi(D_800BFF24)
    /* 68444 80067844 A42EFF24 */  sh         $t6, %lo(D_800BFF24)($at)
    /* 68448 80067848 3C01800C */  lui        $at, %hi(D_800BFF38)
    /* 6844C 8006784C AC20FF38 */  sw         $zero, %lo(D_800BFF38)($at)
    /* 68450 80067850 3C01800C */  lui        $at, %hi(D_800BFF3C)
    /* 68454 80067854 AC20FF3C */  sw         $zero, %lo(D_800BFF3C)($at)
    /* 68458 80067858 3C01800C */  lui        $at, %hi(D_800BFF40)
    /* 6845C 8006785C AC20FF40 */  sw         $zero, %lo(D_800BFF40)($at)
    /* 68460 80067860 3C01800C */  lui        $at, %hi(D_800BFF48)
    /* 68464 80067864 AC20FF48 */  sw         $zero, %lo(D_800BFF48)($at)
    /* 68468 80067868 3C0F800C */  lui        $t7, %hi(D_800BFF00)
    /* 6846C 8006786C 25EFFF00 */  addiu      $t7, $t7, %lo(D_800BFF00)
    /* 68470 80067870 8DE40044 */  lw         $a0, 0x44($t7)
    /* 68474 80067874 0C01F3F8 */  jal        bzero
    /* 68478 80067878 24050440 */   addiu     $a1, $zero, 0x440
  .L8006787C:
    /* 6847C 8006787C 10000006 */  b          .L80067898
    /* 68480 80067880 00000000 */   nop
  .L80067884:
    /* 68484 80067884 3C18800C */  lui        $t8, %hi(D_800BFF60)
    /* 68488 80067888 9318FF60 */  lbu        $t8, %lo(D_800BFF60)($t8)
    /* 6848C 8006788C 3C01800C */  lui        $at, %hi(D_800BFF60)
    /* 68490 80067890 2719FFFF */  addiu      $t9, $t8, -0x1
    /* 68494 80067894 A039FF60 */  sb         $t9, %lo(D_800BFF60)($at)
  .L80067898:
    /* 68498 80067898 3C08800C */  lui        $t0, %hi(D_800BFF50)
    /* 6849C 8006789C 8D08FF50 */  lw         $t0, %lo(D_800BFF50)($t0)
    /* 684A0 800678A0 24010005 */  addiu      $at, $zero, 0x5
    /* 684A4 800678A4 15010010 */  bne        $t0, $at, .L800678E8
    /* 684A8 800678A8 00000000 */   nop
    /* 684AC 800678AC 0C01A0DF */  jal        mpegReadAhead
    /* 684B0 800678B0 00000000 */   nop
    /* 684B4 800678B4 3C09800C */  lui        $t1, %hi(D_800BFF60)
    /* 684B8 800678B8 9129FF60 */  lbu        $t1, %lo(D_800BFF60)($t1)
    /* 684BC 800678BC 15200005 */  bnez       $t1, .L800678D4
    /* 684C0 800678C0 00000000 */   nop
    /* 684C4 800678C4 240A0001 */  addiu      $t2, $zero, 0x1
    /* 684C8 800678C8 3C01800C */  lui        $at, %hi(D_800BFF50)
    /* 684CC 800678CC 10000006 */  b          .L800678E8
    /* 684D0 800678D0 AC2AFF50 */   sw        $t2, %lo(D_800BFF50)($at)
  .L800678D4:
    /* 684D4 800678D4 3C0B800C */  lui        $t3, %hi(D_800BFF60)
    /* 684D8 800678D8 916BFF60 */  lbu        $t3, %lo(D_800BFF60)($t3)
    /* 684DC 800678DC 3C01800C */  lui        $at, %hi(D_800BFF60)
    /* 684E0 800678E0 256CFFFF */  addiu      $t4, $t3, -0x1
    /* 684E4 800678E4 A02CFF60 */  sb         $t4, %lo(D_800BFF60)($at)
  .L800678E8:
    /* 684E8 800678E8 3C0D800C */  lui        $t5, %hi(D_800BFF50)
    /* 684EC 800678EC 8DADFF50 */  lw         $t5, %lo(D_800BFF50)($t5)
    /* 684F0 800678F0 24010001 */  addiu      $at, $zero, 0x1
    /* 684F4 800678F4 15A101CB */  bne        $t5, $at, .L80068024
    /* 684F8 800678F8 00000000 */   nop
    /* 684FC 800678FC 3C0F800C */  lui        $t7, %hi(D_800BFF40)
    /* 68500 80067900 8DEFFF40 */  lw         $t7, %lo(D_800BFF40)($t7)
    /* 68504 80067904 8FAE0068 */  lw         $t6, 0x68($sp)
    /* 68508 80067908 3C19800C */  lui        $t9, %hi(D_800BFF3C)
    /* 6850C 8006790C 8F39FF3C */  lw         $t9, %lo(D_800BFF3C)($t9)
    /* 68510 80067910 01CFC021 */  addu       $t8, $t6, $t7
    /* 68514 80067914 0338082A */  slt        $at, $t9, $t8
    /* 68518 80067918 10200066 */  beqz       $at, .L80067AB4
    /* 6851C 8006791C 00000000 */   nop
    /* 68520 80067920 3C08800C */  lui        $t0, %hi(D_800BFF3C)
    /* 68524 80067924 3C09800C */  lui        $t1, %hi(D_800BFF40)
    /* 68528 80067928 8D29FF40 */  lw         $t1, %lo(D_800BFF40)($t1)
    /* 6852C 8006792C 8D08FF3C */  lw         $t0, %lo(D_800BFF3C)($t0)
    /* 68530 80067930 3C01800C */  lui        $at, %hi(D_800BFF3C)
    /* 68534 80067934 01095023 */  subu       $t2, $t0, $t1
    /* 68538 80067938 AC2AFF3C */  sw         $t2, %lo(D_800BFF3C)($at)
    /* 6853C 8006793C 3C0B800C */  lui        $t3, %hi(D_800BFF3C)
    /* 68540 80067940 8D6BFF3C */  lw         $t3, %lo(D_800BFF3C)($t3)
    /* 68544 80067944 1160000F */  beqz       $t3, .L80067984
    /* 68548 80067948 00000000 */   nop
    /* 6854C 8006794C 3C0C800C */  lui        $t4, %hi(D_800BFF38)
    /* 68550 80067950 8D8CFF38 */  lw         $t4, %lo(D_800BFF38)($t4)
    /* 68554 80067954 1180000B */  beqz       $t4, .L80067984
    /* 68558 80067958 00000000 */   nop
    /* 6855C 8006795C 3C0D800C */  lui        $t5, %hi(D_800BFF40)
    /* 68560 80067960 8DADFF40 */  lw         $t5, %lo(D_800BFF40)($t5)
    /* 68564 80067964 3C0F800C */  lui        $t7, %hi(D_800BFF38)
    /* 68568 80067968 8DEFFF38 */  lw         $t7, %lo(D_800BFF38)($t7)
    /* 6856C 8006796C 000D7040 */  sll        $t6, $t5, 1
    /* 68570 80067970 01CFC021 */  addu       $t8, $t6, $t7
    /* 68574 80067974 AFB80054 */  sw         $t8, 0x54($sp)
    /* 68578 80067978 3C19800C */  lui        $t9, %hi(D_800BFF3C)
    /* 6857C 8006797C 8F39FF3C */  lw         $t9, %lo(D_800BFF3C)($t9)
    /* 68580 80067980 AFB90050 */  sw         $t9, 0x50($sp)
  .L80067984:
    /* 68584 80067984 3C01800C */  lui        $at, %hi(D_800BFF40)
    /* 68588 80067988 AC20FF40 */  sw         $zero, %lo(D_800BFF40)($at)
    /* 6858C 8006798C 3C01800C */  lui        $at, %hi(D_800BFF3C)
    /* 68590 80067990 AC20FF3C */  sw         $zero, %lo(D_800BFF3C)($at)
    /* 68594 80067994 3C04800C */  lui        $a0, %hi(D_800BFF04)
    /* 68598 80067998 8C84FF04 */  lw         $a0, %lo(D_800BFF04)($a0)
    /* 6859C 8006799C 27A50058 */  addiu      $a1, $sp, 0x58
    /* 685A0 800679A0 0C01C917 */  jal        mpegNextFrame
    /* 685A4 800679A4 27A6005C */   addiu     $a2, $sp, 0x5C
    /* 685A8 800679A8 10400042 */  beqz       $v0, .L80067AB4
    /* 685AC 800679AC 00000000 */   nop
    /* 685B0 800679B0 8FA80058 */  lw         $t0, 0x58($sp)
    /* 685B4 800679B4 3C01800C */  lui        $at, %hi(D_800BFF38)
    /* 685B8 800679B8 AC28FF38 */  sw         $t0, %lo(D_800BFF38)($at)
    /* 685BC 800679BC 8FA9005C */  lw         $t1, 0x5C($sp)
    /* 685C0 800679C0 AFA00064 */  sw         $zero, 0x64($sp)
    /* 685C4 800679C4 1920002C */  blez       $t1, .L80067A78
    /* 685C8 800679C8 00000000 */   nop
  .L800679CC:
    /* 685CC 800679CC 8FAA006C */  lw         $t2, 0x6C($sp)
    /* 685D0 800679D0 8D4B0000 */  lw         $t3, 0x0($t2)
    /* 685D4 800679D4 AFAB0044 */  sw         $t3, 0x44($sp)
    /* 685D8 800679D8 8D4C0000 */  lw         $t4, 0x0($t2)
    /* 685DC 800679DC 258D0008 */  addiu      $t5, $t4, 0x8
    /* 685E0 800679E0 AD4D0000 */  sw         $t5, 0x0($t2)
    /* 685E4 800679E4 8FAF0044 */  lw         $t7, 0x44($sp)
    /* 685E8 800679E8 3C0E0800 */  lui        $t6, (0x8000000 >> 16)
    /* 685EC 800679EC ADEE0000 */  sw         $t6, 0x0($t7)
    /* 685F0 800679F0 8FB80064 */  lw         $t8, 0x64($sp)
    /* 685F4 800679F4 3C04800C */  lui        $a0, %hi(D_800BFF44)
    /* 685F8 800679F8 0018C880 */  sll        $t9, $t8, 2
    /* 685FC 800679FC 00992021 */  addu       $a0, $a0, $t9
    /* 68600 80067A00 0C01F7A0 */  jal        osVirtualToPhysical
    /* 68604 80067A04 8C84FF44 */   lw        $a0, %lo(D_800BFF44)($a0)
    /* 68608 80067A08 8FA80044 */  lw         $t0, 0x44($sp)
    /* 6860C 80067A0C AD020004 */  sw         $v0, 0x4($t0)
    /* 68610 80067A10 8FA9006C */  lw         $t1, 0x6C($sp)
    /* 68614 80067A14 8D2B0000 */  lw         $t3, 0x0($t1)
    /* 68618 80067A18 AFAB0040 */  sw         $t3, 0x40($sp)
    /* 6861C 80067A1C 8D2C0000 */  lw         $t4, 0x0($t1)
    /* 68620 80067A20 258D0008 */  addiu      $t5, $t4, 0x8
    /* 68624 80067A24 AD2D0000 */  sw         $t5, 0x0($t1)
    /* 68628 80067A28 3C0A800C */  lui        $t2, %hi(D_800BFF48)
    /* 6862C 80067A2C 8D4AFF48 */  lw         $t2, %lo(D_800BFF48)($t2)
    /* 68630 80067A30 8FB80040 */  lw         $t8, 0x40($sp)
    /* 68634 80067A34 3C010700 */  lui        $at, (0x7000000 >> 16)
    /* 68638 80067A38 314EFFFF */  andi       $t6, $t2, 0xFFFF
    /* 6863C 80067A3C 01C17825 */  or         $t7, $t6, $at
    /* 68640 80067A40 AF0F0000 */  sw         $t7, 0x0($t8)
    /* 68644 80067A44 0C01F7A0 */  jal        osVirtualToPhysical
    /* 68648 80067A48 8FA40058 */   lw        $a0, 0x58($sp)
    /* 6864C 80067A4C 8FB90040 */  lw         $t9, 0x40($sp)
    /* 68650 80067A50 AF220004 */  sw         $v0, 0x4($t9)
    /* 68654 80067A54 8FA80058 */  lw         $t0, 0x58($sp)
    /* 68658 80067A58 250B0488 */  addiu      $t3, $t0, 0x488
    /* 6865C 80067A5C AFAB0058 */  sw         $t3, 0x58($sp)
    /* 68660 80067A60 8FAC0064 */  lw         $t4, 0x64($sp)
    /* 68664 80067A64 8FA9005C */  lw         $t1, 0x5C($sp)
    /* 68668 80067A68 258D0001 */  addiu      $t5, $t4, 0x1
    /* 6866C 80067A6C 01A9082A */  slt        $at, $t5, $t1
    /* 68670 80067A70 1420FFD6 */  bnez       $at, .L800679CC
    /* 68674 80067A74 AFAD0064 */   sw        $t5, 0x64($sp)
  .L80067A78:
    /* 68678 80067A78 3C0A800C */  lui        $t2, %hi(D_800BFF48)
    /* 6867C 80067A7C 8D4AFF48 */  lw         $t2, %lo(D_800BFF48)($t2)
    /* 68680 80067A80 3C01800C */  lui        $at, %hi(D_800BFF48)
    /* 68684 80067A84 254EFFDC */  addiu      $t6, $t2, -0x24
    /* 68688 80067A88 31CF001E */  andi       $t7, $t6, 0x1E
    /* 6868C 80067A8C AC2FFF48 */  sw         $t7, %lo(D_800BFF48)($at)
    /* 68690 80067A90 24180240 */  addiu      $t8, $zero, 0x240
    /* 68694 80067A94 3C01800C */  lui        $at, %hi(D_800BFF3C)
    /* 68698 80067A98 AC38FF3C */  sw         $t8, %lo(D_800BFF3C)($at)
    /* 6869C 80067A9C 8FB9005C */  lw         $t9, 0x5C($sp)
    /* 686A0 80067AA0 3C01800C */  lui        $at, %hi(D_800BFF61)
    /* 686A4 80067AA4 3B280002 */  xori       $t0, $t9, 0x2
    /* 686A8 80067AA8 2D080001 */  sltiu      $t0, $t0, 0x1
    /* 686AC 80067AAC 10000001 */  b          .L80067AB4
    /* 686B0 80067AB0 A028FF61 */   sb        $t0, %lo(D_800BFF61)($at)
  .L80067AB4:
    /* 686B4 80067AB4 0C01A0DF */  jal        mpegReadAhead
    /* 686B8 80067AB8 00000000 */   nop
    /* 686BC 80067ABC 3C0B800C */  lui        $t3, %hi(D_800BFF61)
    /* 686C0 80067AC0 916BFF61 */  lbu        $t3, %lo(D_800BFF61)($t3)
    /* 686C4 80067AC4 15600002 */  bnez       $t3, .L80067AD0
    /* 686C8 80067AC8 00000000 */   nop
    /* 686CC 80067ACC AFA0004C */  sw         $zero, 0x4C($sp)
  .L80067AD0:
    /* 686D0 80067AD0 8FAC0054 */  lw         $t4, 0x54($sp)
    /* 686D4 80067AD4 11800040 */  beqz       $t4, .L80067BD8
    /* 686D8 80067AD8 00000000 */   nop
    /* 686DC 80067ADC 8FAD006C */  lw         $t5, 0x6C($sp)
    /* 686E0 80067AE0 8DA90000 */  lw         $t1, 0x0($t5)
    /* 686E4 80067AE4 AFA9003C */  sw         $t1, 0x3C($sp)
    /* 686E8 80067AE8 8DAA0000 */  lw         $t2, 0x0($t5)
    /* 686EC 80067AEC 254E0008 */  addiu      $t6, $t2, 0x8
    /* 686F0 80067AF0 ADAE0000 */  sw         $t6, 0x0($t5)
    /* 686F4 80067AF4 8FAF0050 */  lw         $t7, 0x50($sp)
    /* 686F8 80067AF8 8FAC004C */  lw         $t4, 0x4C($sp)
    /* 686FC 80067AFC 8FAE003C */  lw         $t6, 0x3C($sp)
    /* 68700 80067B00 01EFC021 */  addu       $t8, $t7, $t7
    /* 68704 80067B04 33190FFF */  andi       $t9, $t8, 0xFFF
    /* 68708 80067B08 00194300 */  sll        $t0, $t9, 12
    /* 6870C 80067B0C 3C010400 */  lui        $at, (0x4000000 >> 16)
    /* 68710 80067B10 01015825 */  or         $t3, $t0, $at
    /* 68714 80067B14 31890FFF */  andi       $t1, $t4, 0xFFF
    /* 68718 80067B18 01695025 */  or         $t2, $t3, $t1
    /* 6871C 80067B1C ADCA0000 */  sw         $t2, 0x0($t6)
    /* 68720 80067B20 0C01F7A0 */  jal        osVirtualToPhysical
    /* 68724 80067B24 8FA40054 */   lw        $a0, 0x54($sp)
    /* 68728 80067B28 8FAD003C */  lw         $t5, 0x3C($sp)
    /* 6872C 80067B2C ADA20004 */  sw         $v0, 0x4($t5)
    /* 68730 80067B30 3C0F800C */  lui        $t7, %hi(D_800BFF61)
    /* 68734 80067B34 91EFFF61 */  lbu        $t7, %lo(D_800BFF61)($t7)
    /* 68738 80067B38 11E00019 */  beqz       $t7, .L80067BA0
    /* 6873C 80067B3C 00000000 */   nop
    /* 68740 80067B40 8FB80054 */  lw         $t8, 0x54($sp)
    /* 68744 80067B44 27190488 */  addiu      $t9, $t8, 0x488
    /* 68748 80067B48 AFB90054 */  sw         $t9, 0x54($sp)
    /* 6874C 80067B4C 8FA8006C */  lw         $t0, 0x6C($sp)
    /* 68750 80067B50 8D0C0000 */  lw         $t4, 0x0($t0)
    /* 68754 80067B54 AFAC0038 */  sw         $t4, 0x38($sp)
    /* 68758 80067B58 8D0B0000 */  lw         $t3, 0x0($t0)
    /* 6875C 80067B5C 25690008 */  addiu      $t1, $t3, 0x8
    /* 68760 80067B60 AD090000 */  sw         $t1, 0x0($t0)
    /* 68764 80067B64 8FAA0050 */  lw         $t2, 0x50($sp)
    /* 68768 80067B68 8FB90048 */  lw         $t9, 0x48($sp)
    /* 6876C 80067B6C 8FA90038 */  lw         $t1, 0x38($sp)
    /* 68770 80067B70 014A7021 */  addu       $t6, $t2, $t2
    /* 68774 80067B74 31CD0FFF */  andi       $t5, $t6, 0xFFF
    /* 68778 80067B78 000D7B00 */  sll        $t7, $t5, 12
    /* 6877C 80067B7C 3C010400 */  lui        $at, (0x4000000 >> 16)
    /* 68780 80067B80 01E1C025 */  or         $t8, $t7, $at
    /* 68784 80067B84 332C0FFF */  andi       $t4, $t9, 0xFFF
    /* 68788 80067B88 030C5825 */  or         $t3, $t8, $t4
    /* 6878C 80067B8C AD2B0000 */  sw         $t3, 0x0($t1)
    /* 68790 80067B90 0C01F7A0 */  jal        osVirtualToPhysical
    /* 68794 80067B94 8FA40054 */   lw        $a0, 0x54($sp)
    /* 68798 80067B98 8FA80038 */  lw         $t0, 0x38($sp)
    /* 6879C 80067B9C AD020004 */  sw         $v0, 0x4($t0)
  .L80067BA0:
    /* 687A0 80067BA0 8FAA0050 */  lw         $t2, 0x50($sp)
    /* 687A4 80067BA4 8FAD004C */  lw         $t5, 0x4C($sp)
    /* 687A8 80067BA8 014A7021 */  addu       $t6, $t2, $t2
    /* 687AC 80067BAC 01AE7821 */  addu       $t7, $t5, $t6
    /* 687B0 80067BB0 AFAF004C */  sw         $t7, 0x4C($sp)
    /* 687B4 80067BB4 8FB90050 */  lw         $t9, 0x50($sp)
    /* 687B8 80067BB8 8FAC0048 */  lw         $t4, 0x48($sp)
    /* 687BC 80067BBC 0339C021 */  addu       $t8, $t9, $t9
    /* 687C0 80067BC0 01985821 */  addu       $t3, $t4, $t8
    /* 687C4 80067BC4 AFAB0048 */  sw         $t3, 0x48($sp)
    /* 687C8 80067BC8 8FA90068 */  lw         $t1, 0x68($sp)
    /* 687CC 80067BCC 8FA80050 */  lw         $t0, 0x50($sp)
    /* 687D0 80067BD0 01285023 */  subu       $t2, $t1, $t0
    /* 687D4 80067BD4 AFAA0068 */  sw         $t2, 0x68($sp)
  .L80067BD8:
    /* 687D8 80067BD8 8FAD0068 */  lw         $t5, 0x68($sp)
    /* 687DC 80067BDC 19A00043 */  blez       $t5, .L80067CEC
    /* 687E0 80067BE0 00000000 */   nop
    /* 687E4 80067BE4 3C0E800C */  lui        $t6, %hi(D_800BFF38)
    /* 687E8 80067BE8 8DCEFF38 */  lw         $t6, %lo(D_800BFF38)($t6)
    /* 687EC 80067BEC 11C0003F */  beqz       $t6, .L80067CEC
    /* 687F0 80067BF0 00000000 */   nop
    /* 687F4 80067BF4 3C0F800C */  lui        $t7, %hi(D_800BFF40)
    /* 687F8 80067BF8 8DEFFF40 */  lw         $t7, %lo(D_800BFF40)($t7)
    /* 687FC 80067BFC 3C0C800C */  lui        $t4, %hi(D_800BFF38)
    /* 68800 80067C00 8D8CFF38 */  lw         $t4, %lo(D_800BFF38)($t4)
    /* 68804 80067C04 000FC840 */  sll        $t9, $t7, 1
    /* 68808 80067C08 032CC021 */  addu       $t8, $t9, $t4
    /* 6880C 80067C0C AFB80054 */  sw         $t8, 0x54($sp)
    /* 68810 80067C10 8FAB006C */  lw         $t3, 0x6C($sp)
    /* 68814 80067C14 8D690000 */  lw         $t1, 0x0($t3)
    /* 68818 80067C18 AFA90034 */  sw         $t1, 0x34($sp)
    /* 6881C 80067C1C 8D680000 */  lw         $t0, 0x0($t3)
    /* 68820 80067C20 250A0008 */  addiu      $t2, $t0, 0x8
    /* 68824 80067C24 AD6A0000 */  sw         $t2, 0x0($t3)
    /* 68828 80067C28 8FAD0068 */  lw         $t5, 0x68($sp)
    /* 6882C 80067C2C 8FB8004C */  lw         $t8, 0x4C($sp)
    /* 68830 80067C30 8FAA0034 */  lw         $t2, 0x34($sp)
    /* 68834 80067C34 01AD7021 */  addu       $t6, $t5, $t5
    /* 68838 80067C38 31CF0FFF */  andi       $t7, $t6, 0xFFF
    /* 6883C 80067C3C 000FCB00 */  sll        $t9, $t7, 12
    /* 68840 80067C40 3C010400 */  lui        $at, (0x4000000 >> 16)
    /* 68844 80067C44 03216025 */  or         $t4, $t9, $at
    /* 68848 80067C48 33090FFF */  andi       $t1, $t8, 0xFFF
    /* 6884C 80067C4C 01894025 */  or         $t0, $t4, $t1
    /* 68850 80067C50 AD480000 */  sw         $t0, 0x0($t2)
    /* 68854 80067C54 0C01F7A0 */  jal        osVirtualToPhysical
    /* 68858 80067C58 8FA40054 */   lw        $a0, 0x54($sp)
    /* 6885C 80067C5C 8FAB0034 */  lw         $t3, 0x34($sp)
    /* 68860 80067C60 AD620004 */  sw         $v0, 0x4($t3)
    /* 68864 80067C64 3C0D800C */  lui        $t5, %hi(D_800BFF61)
    /* 68868 80067C68 91ADFF61 */  lbu        $t5, %lo(D_800BFF61)($t5)
    /* 6886C 80067C6C 11A00019 */  beqz       $t5, .L80067CD4
    /* 68870 80067C70 00000000 */   nop
    /* 68874 80067C74 8FAE0054 */  lw         $t6, 0x54($sp)
    /* 68878 80067C78 25CF0488 */  addiu      $t7, $t6, 0x488
    /* 6887C 80067C7C AFAF0054 */  sw         $t7, 0x54($sp)
    /* 68880 80067C80 8FB9006C */  lw         $t9, 0x6C($sp)
    /* 68884 80067C84 8F380000 */  lw         $t8, 0x0($t9)
    /* 68888 80067C88 AFB80030 */  sw         $t8, 0x30($sp)
    /* 6888C 80067C8C 8F2C0000 */  lw         $t4, 0x0($t9)
    /* 68890 80067C90 25890008 */  addiu      $t1, $t4, 0x8
    /* 68894 80067C94 AF290000 */  sw         $t1, 0x0($t9)
    /* 68898 80067C98 8FA80068 */  lw         $t0, 0x68($sp)
    /* 6889C 80067C9C 8FAF0048 */  lw         $t7, 0x48($sp)
    /* 688A0 80067CA0 8FA90030 */  lw         $t1, 0x30($sp)
    /* 688A4 80067CA4 01085021 */  addu       $t2, $t0, $t0
    /* 688A8 80067CA8 314B0FFF */  andi       $t3, $t2, 0xFFF
    /* 688AC 80067CAC 000B6B00 */  sll        $t5, $t3, 12
    /* 688B0 80067CB0 3C010400 */  lui        $at, (0x4000000 >> 16)
    /* 688B4 80067CB4 01A17025 */  or         $t6, $t5, $at
    /* 688B8 80067CB8 31F80FFF */  andi       $t8, $t7, 0xFFF
    /* 688BC 80067CBC 01D86025 */  or         $t4, $t6, $t8
    /* 688C0 80067CC0 AD2C0000 */  sw         $t4, 0x0($t1)
    /* 688C4 80067CC4 0C01F7A0 */  jal        osVirtualToPhysical
    /* 688C8 80067CC8 8FA40054 */   lw        $a0, 0x54($sp)
    /* 688CC 80067CCC 8FB90030 */  lw         $t9, 0x30($sp)
    /* 688D0 80067CD0 AF220004 */  sw         $v0, 0x4($t9)
  .L80067CD4:
    /* 688D4 80067CD4 3C08800C */  lui        $t0, %hi(D_800BFF40)
    /* 688D8 80067CD8 8D08FF40 */  lw         $t0, %lo(D_800BFF40)($t0)
    /* 688DC 80067CDC 8FAA0068 */  lw         $t2, 0x68($sp)
    /* 688E0 80067CE0 3C01800C */  lui        $at, %hi(D_800BFF40)
    /* 688E4 80067CE4 010A5821 */  addu       $t3, $t0, $t2
    /* 688E8 80067CE8 AC2BFF40 */  sw         $t3, %lo(D_800BFF40)($at)
  .L80067CEC:
    /* 688EC 80067CEC 3C04800C */  lui        $a0, %hi(D_800BFF00)
    /* 688F0 80067CF0 0C01A013 */  jal        mpegUpdateVolume
    /* 688F4 80067CF4 2484FF00 */   addiu     $a0, $a0, %lo(D_800BFF00)
    /* 688F8 80067CF8 3C0D800C */  lui        $t5, %hi(D_800BFF61)
    /* 688FC 80067CFC 91ADFF61 */  lbu        $t5, %lo(D_800BFF61)($t5)
    /* 68900 80067D00 15A000C6 */  bnez       $t5, .L8006801C
    /* 68904 80067D04 00000000 */   nop
    /* 68908 80067D08 8FAF006C */  lw         $t7, 0x6C($sp)
    /* 6890C 80067D0C 8DEE0000 */  lw         $t6, 0x0($t7)
    /* 68910 80067D10 AFAE002C */  sw         $t6, 0x2C($sp)
    /* 68914 80067D14 8DF80000 */  lw         $t8, 0x0($t7)
    /* 68918 80067D18 270C0008 */  addiu      $t4, $t8, 0x8
    /* 6891C 80067D1C ADEC0000 */  sw         $t4, 0x0($t7)
    /* 68920 80067D20 8FB9002C */  lw         $t9, 0x2C($sp)
    /* 68924 80067D24 3C090200 */  lui        $t1, (0x20004E0 >> 16)
    /* 68928 80067D28 352904E0 */  ori        $t1, $t1, (0x20004E0 & 0xFFFF)
    /* 6892C 80067D2C AF290000 */  sw         $t1, 0x0($t9)
    /* 68930 80067D30 8FAA002C */  lw         $t2, 0x2C($sp)
    /* 68934 80067D34 240802E0 */  addiu      $t0, $zero, 0x2E0
    /* 68938 80067D38 AD480004 */  sw         $t0, 0x4($t2)
    /* 6893C 80067D3C 3C0B800C */  lui        $t3, %hi(D_800BFF24)
    /* 68940 80067D40 856BFF24 */  lh         $t3, %lo(D_800BFF24)($t3)
    /* 68944 80067D44 11600097 */  beqz       $t3, .L80067FA4
    /* 68948 80067D48 00000000 */   nop
    /* 6894C 80067D4C 3C01800C */  lui        $at, %hi(D_800BFF24)
    /* 68950 80067D50 A420FF24 */  sh         $zero, %lo(D_800BFF24)($at)
    /* 68954 80067D54 3C0D800C */  lui        $t5, %hi(D_800BFF0C)
    /* 68958 80067D58 85ADFF0C */  lh         $t5, %lo(D_800BFF0C)($t5)
    /* 6895C 80067D5C 3C188009 */  lui        $t8, %hi(D_80093970)
    /* 68960 80067D60 3C0C800C */  lui        $t4, %hi(D_800BFF0E)
    /* 68964 80067D64 000D7040 */  sll        $t6, $t5, 1
    /* 68968 80067D68 030EC021 */  addu       $t8, $t8, $t6
    /* 6896C 80067D6C 87183970 */  lh         $t8, %lo(D_80093970)($t8)
    /* 68970 80067D70 858CFF0E */  lh         $t4, %lo(D_800BFF0E)($t4)
    /* 68974 80067D74 3C01800C */  lui        $at, %hi(D_800BFF1C)
    /* 68978 80067D78 030C0019 */  multu      $t8, $t4
    /* 6897C 80067D7C 00007812 */  mflo       $t7
    /* 68980 80067D80 000F4BC3 */  sra        $t1, $t7, 15
    /* 68984 80067D84 A429FF1C */  sh         $t1, %lo(D_800BFF1C)($at)
    /* 68988 80067D88 3C19800C */  lui        $t9, %hi(D_800BFF10)
    /* 6898C 80067D8C 3C08800C */  lui        $t0, %hi(D_800BFF1C)
    /* 68990 80067D90 8508FF1C */  lh         $t0, %lo(D_800BFF1C)($t0)
    /* 68994 80067D94 8739FF10 */  lh         $t9, %lo(D_800BFF10)($t9)
    /* 68998 80067D98 3C07800C */  lui        $a3, %hi(D_800BFF00)
    /* 6899C 80067D9C 44883000 */  mtc1       $t0, $f6
    /* 689A0 80067DA0 44992000 */  mtc1       $t9, $f4
    /* 689A4 80067DA4 24E7FF00 */  addiu      $a3, $a3, %lo(D_800BFF00)
    /* 689A8 80067DA8 3C06800C */  lui        $a2, %hi(D_800BFF2C)
    /* 689AC 80067DAC 8CC6FF2C */  lw         $a2, %lo(D_800BFF2C)($a2)
    /* 689B0 80067DB0 24E70018 */  addiu      $a3, $a3, 0x18
    /* 689B4 80067DB4 468033A0 */  cvt.s.w    $f14, $f6
    /* 689B8 80067DB8 0C01B563 */  jal        _n_getRate
    /* 689BC 80067DBC 46802320 */   cvt.s.w   $f12, $f4
    /* 689C0 80067DC0 3C01800C */  lui        $at, %hi(D_800BFF1A)
    /* 689C4 80067DC4 A422FF1A */  sh         $v0, %lo(D_800BFF1A)($at)
    /* 689C8 80067DC8 3C0A800C */  lui        $t2, %hi(D_800BFF0C)
    /* 689CC 80067DCC 854AFF0C */  lh         $t2, %lo(D_800BFF0C)($t2)
    /* 689D0 80067DD0 3C0E8009 */  lui        $t6, %hi(D_80093A6E)
    /* 689D4 80067DD4 3C18800C */  lui        $t8, %hi(D_800BFF0E)
    /* 689D8 80067DD8 000A5823 */  negu       $t3, $t2
    /* 689DC 80067DDC 000B6840 */  sll        $t5, $t3, 1
    /* 689E0 80067DE0 01CD7021 */  addu       $t6, $t6, $t5
    /* 689E4 80067DE4 85CE3A6E */  lh         $t6, %lo(D_80093A6E)($t6)
    /* 689E8 80067DE8 8718FF0E */  lh         $t8, %lo(D_800BFF0E)($t8)
    /* 689EC 80067DEC 3C01800C */  lui        $at, %hi(D_800BFF22)
    /* 689F0 80067DF0 01D80019 */  multu      $t6, $t8
    /* 689F4 80067DF4 00006012 */  mflo       $t4
    /* 689F8 80067DF8 000C7BC3 */  sra        $t7, $t4, 15
    /* 689FC 80067DFC A42FFF22 */  sh         $t7, %lo(D_800BFF22)($at)
    /* 68A00 80067E00 3C09800C */  lui        $t1, %hi(D_800BFF12)
    /* 68A04 80067E04 3C19800C */  lui        $t9, %hi(D_800BFF22)
    /* 68A08 80067E08 8739FF22 */  lh         $t9, %lo(D_800BFF22)($t9)
    /* 68A0C 80067E0C 8529FF12 */  lh         $t1, %lo(D_800BFF12)($t1)
    /* 68A10 80067E10 3C07800C */  lui        $a3, %hi(D_800BFF00)
    /* 68A14 80067E14 44995000 */  mtc1       $t9, $f10
    /* 68A18 80067E18 44894000 */  mtc1       $t1, $f8
    /* 68A1C 80067E1C 24E7FF00 */  addiu      $a3, $a3, %lo(D_800BFF00)
    /* 68A20 80067E20 3C06800C */  lui        $a2, %hi(D_800BFF2C)
    /* 68A24 80067E24 8CC6FF2C */  lw         $a2, %lo(D_800BFF2C)($a2)
    /* 68A28 80067E28 24E7001E */  addiu      $a3, $a3, 0x1E
    /* 68A2C 80067E2C 468053A0 */  cvt.s.w    $f14, $f10
    /* 68A30 80067E30 0C01B563 */  jal        _n_getRate
    /* 68A34 80067E34 46804320 */   cvt.s.w   $f12, $f8
    /* 68A38 80067E38 3C01800C */  lui        $at, %hi(D_800BFF20)
    /* 68A3C 80067E3C A422FF20 */  sh         $v0, %lo(D_800BFF20)($at)
    /* 68A40 80067E40 8FA8006C */  lw         $t0, 0x6C($sp)
    /* 68A44 80067E44 8D0A0000 */  lw         $t2, 0x0($t0)
    /* 68A48 80067E48 AFAA0028 */  sw         $t2, 0x28($sp)
    /* 68A4C 80067E4C 8D0B0000 */  lw         $t3, 0x0($t0)
    /* 68A50 80067E50 256D0008 */  addiu      $t5, $t3, 0x8
    /* 68A54 80067E54 AD0D0000 */  sw         $t5, 0x0($t0)
    /* 68A58 80067E58 3C0E800C */  lui        $t6, %hi(D_800BFF10)
    /* 68A5C 80067E5C 85CEFF10 */  lh         $t6, %lo(D_800BFF10)($t6)
    /* 68A60 80067E60 8FAF0028 */  lw         $t7, 0x28($sp)
    /* 68A64 80067E64 3C010906 */  lui        $at, (0x9060000 >> 16)
    /* 68A68 80067E68 31D8FFFF */  andi       $t8, $t6, 0xFFFF
    /* 68A6C 80067E6C 03016025 */  or         $t4, $t8, $at
    /* 68A70 80067E70 ADEC0000 */  sw         $t4, 0x0($t7)
    /* 68A74 80067E74 3C09800C */  lui        $t1, %hi(D_800BFF14)
    /* 68A78 80067E78 8529FF14 */  lh         $t1, %lo(D_800BFF14)($t1)
    /* 68A7C 80067E7C 3C0B800C */  lui        $t3, %hi(D_800BFF16)
    /* 68A80 80067E80 856BFF16 */  lh         $t3, %lo(D_800BFF16)($t3)
    /* 68A84 80067E84 8FAE0028 */  lw         $t6, 0x28($sp)
    /* 68A88 80067E88 3139FFFF */  andi       $t9, $t1, 0xFFFF
    /* 68A8C 80067E8C 00195400 */  sll        $t2, $t9, 16
    /* 68A90 80067E90 316DFFFF */  andi       $t5, $t3, 0xFFFF
    /* 68A94 80067E94 014D4025 */  or         $t0, $t2, $t5
    /* 68A98 80067E98 ADC80004 */  sw         $t0, 0x4($t6)
    /* 68A9C 80067E9C 8FB8006C */  lw         $t8, 0x6C($sp)
    /* 68AA0 80067EA0 8F0C0000 */  lw         $t4, 0x0($t8)
    /* 68AA4 80067EA4 AFAC0024 */  sw         $t4, 0x24($sp)
    /* 68AA8 80067EA8 8F0F0000 */  lw         $t7, 0x0($t8)
    /* 68AAC 80067EAC 25E90008 */  addiu      $t1, $t7, 0x8
    /* 68AB0 80067EB0 AF090000 */  sw         $t1, 0x0($t8)
    /* 68AB4 80067EB4 3C19800C */  lui        $t9, %hi(D_800BFF22)
    /* 68AB8 80067EB8 8739FF22 */  lh         $t9, %lo(D_800BFF22)($t9)
    /* 68ABC 80067EBC 8FAD0024 */  lw         $t5, 0x24($sp)
    /* 68AC0 80067EC0 3C010904 */  lui        $at, (0x9040000 >> 16)
    /* 68AC4 80067EC4 332BFFFF */  andi       $t3, $t9, 0xFFFF
    /* 68AC8 80067EC8 01615025 */  or         $t2, $t3, $at
    /* 68ACC 80067ECC ADAA0000 */  sw         $t2, 0x0($t5)
    /* 68AD0 80067ED0 3C08800C */  lui        $t0, %hi(D_800BFF20)
    /* 68AD4 80067ED4 8508FF20 */  lh         $t0, %lo(D_800BFF20)($t0)
    /* 68AD8 80067ED8 3C0F800C */  lui        $t7, %hi(D_800BFF1E)
    /* 68ADC 80067EDC 95EFFF1E */  lhu        $t7, %lo(D_800BFF1E)($t7)
    /* 68AE0 80067EE0 8FB90024 */  lw         $t9, 0x24($sp)
    /* 68AE4 80067EE4 310EFFFF */  andi       $t6, $t0, 0xFFFF
    /* 68AE8 80067EE8 000E6400 */  sll        $t4, $t6, 16
    /* 68AEC 80067EEC 31E9FFFF */  andi       $t1, $t7, 0xFFFF
    /* 68AF0 80067EF0 0189C025 */  or         $t8, $t4, $t1
    /* 68AF4 80067EF4 AF380004 */  sw         $t8, 0x4($t9)
    /* 68AF8 80067EF8 8FAB006C */  lw         $t3, 0x6C($sp)
    /* 68AFC 80067EFC 8D6A0000 */  lw         $t2, 0x0($t3)
    /* 68B00 80067F00 AFAA0020 */  sw         $t2, 0x20($sp)
    /* 68B04 80067F04 8D6D0000 */  lw         $t5, 0x0($t3)
    /* 68B08 80067F08 25A80008 */  addiu      $t0, $t5, 0x8
    /* 68B0C 80067F0C AD680000 */  sw         $t0, 0x0($t3)
    /* 68B10 80067F10 3C0E800C */  lui        $t6, %hi(D_800BFF1C)
    /* 68B14 80067F14 85CEFF1C */  lh         $t6, %lo(D_800BFF1C)($t6)
    /* 68B18 80067F18 8FA90020 */  lw         $t1, 0x20($sp)
    /* 68B1C 80067F1C 3C010900 */  lui        $at, (0x9000000 >> 16)
    /* 68B20 80067F20 31CFFFFF */  andi       $t7, $t6, 0xFFFF
    /* 68B24 80067F24 01E16025 */  or         $t4, $t7, $at
    /* 68B28 80067F28 AD2C0000 */  sw         $t4, 0x0($t1)
    /* 68B2C 80067F2C 3C18800C */  lui        $t8, %hi(D_800BFF1A)
    /* 68B30 80067F30 8718FF1A */  lh         $t8, %lo(D_800BFF1A)($t8)
    /* 68B34 80067F34 3C0D800C */  lui        $t5, %hi(D_800BFF18)
    /* 68B38 80067F38 95ADFF18 */  lhu        $t5, %lo(D_800BFF18)($t5)
    /* 68B3C 80067F3C 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 68B40 80067F40 3319FFFF */  andi       $t9, $t8, 0xFFFF
    /* 68B44 80067F44 00195400 */  sll        $t2, $t9, 16
    /* 68B48 80067F48 31A8FFFF */  andi       $t0, $t5, 0xFFFF
    /* 68B4C 80067F4C 01485825 */  or         $t3, $t2, $t0
    /* 68B50 80067F50 ADCB0004 */  sw         $t3, 0x4($t6)
    /* 68B54 80067F54 8FAF006C */  lw         $t7, 0x6C($sp)
    /* 68B58 80067F58 8DEC0000 */  lw         $t4, 0x0($t7)
    /* 68B5C 80067F5C AFAC001C */  sw         $t4, 0x1C($sp)
    /* 68B60 80067F60 8DE90000 */  lw         $t1, 0x0($t7)
    /* 68B64 80067F64 25380008 */  addiu      $t8, $t1, 0x8
    /* 68B68 80067F68 ADF80000 */  sw         $t8, 0x0($t7)
    /* 68B6C 80067F6C 3C19800C */  lui        $t9, %hi(D_800BFF12)
    /* 68B70 80067F70 8739FF12 */  lh         $t9, %lo(D_800BFF12)($t9)
    /* 68B74 80067F74 8FA8001C */  lw         $t0, 0x1C($sp)
    /* 68B78 80067F78 3C010301 */  lui        $at, (0x3010000 >> 16)
    /* 68B7C 80067F7C 332DFFFF */  andi       $t5, $t9, 0xFFFF
    /* 68B80 80067F80 01A15025 */  or         $t2, $t5, $at
    /* 68B84 80067F84 AD0A0000 */  sw         $t2, 0x0($t0)
    /* 68B88 80067F88 3C04800C */  lui        $a0, %hi(D_800BFF08)
    /* 68B8C 80067F8C 0C01F7A0 */  jal        osVirtualToPhysical
    /* 68B90 80067F90 8C84FF08 */   lw        $a0, %lo(D_800BFF08)($a0)
    /* 68B94 80067F94 8FAB001C */  lw         $t3, 0x1C($sp)
    /* 68B98 80067F98 AD620004 */  sw         $v0, 0x4($t3)
    /* 68B9C 80067F9C 1000000F */  b          .L80067FDC
    /* 68BA0 80067FA0 00000000 */   nop
  .L80067FA4:
    /* 68BA4 80067FA4 8FAE006C */  lw         $t6, 0x6C($sp)
    /* 68BA8 80067FA8 8DCC0000 */  lw         $t4, 0x0($t6)
    /* 68BAC 80067FAC AFAC0018 */  sw         $t4, 0x18($sp)
    /* 68BB0 80067FB0 8DC90000 */  lw         $t1, 0x0($t6)
    /* 68BB4 80067FB4 25380008 */  addiu      $t8, $t1, 0x8
    /* 68BB8 80067FB8 ADD80000 */  sw         $t8, 0x0($t6)
    /* 68BBC 80067FBC 8FB90018 */  lw         $t9, 0x18($sp)
    /* 68BC0 80067FC0 3C0F0300 */  lui        $t7, (0x3000000 >> 16)
    /* 68BC4 80067FC4 AF2F0000 */  sw         $t7, 0x0($t9)
    /* 68BC8 80067FC8 3C04800C */  lui        $a0, %hi(D_800BFF08)
    /* 68BCC 80067FCC 0C01F7A0 */  jal        osVirtualToPhysical
    /* 68BD0 80067FD0 8C84FF08 */   lw        $a0, %lo(D_800BFF08)($a0)
    /* 68BD4 80067FD4 8FAD0018 */  lw         $t5, 0x18($sp)
    /* 68BD8 80067FD8 ADA20004 */  sw         $v0, 0x4($t5)
  .L80067FDC:
    /* 68BDC 80067FDC 3C0A800C */  lui        $t2, %hi(D_800BFF28)
    /* 68BE0 80067FE0 8D4AFF28 */  lw         $t2, %lo(D_800BFF28)($t2)
    /* 68BE4 80067FE4 3C01800C */  lui        $at, %hi(D_800BFF28)
    /* 68BE8 80067FE8 254800B8 */  addiu      $t0, $t2, 0xB8
    /* 68BEC 80067FEC AC28FF28 */  sw         $t0, %lo(D_800BFF28)($at)
    /* 68BF0 80067FF0 3C0B800C */  lui        $t3, %hi(D_800BFF28)
    /* 68BF4 80067FF4 3C0C800C */  lui        $t4, %hi(D_800BFF2C)
    /* 68BF8 80067FF8 8D8CFF2C */  lw         $t4, %lo(D_800BFF2C)($t4)
    /* 68BFC 80067FFC 8D6BFF28 */  lw         $t3, %lo(D_800BFF28)($t3)
    /* 68C00 80068000 018B082A */  slt        $at, $t4, $t3
    /* 68C04 80068004 10200005 */  beqz       $at, .L8006801C
    /* 68C08 80068008 00000000 */   nop
    /* 68C0C 8006800C 3C09800C */  lui        $t1, %hi(D_800BFF2C)
    /* 68C10 80068010 8D29FF2C */  lw         $t1, %lo(D_800BFF2C)($t1)
    /* 68C14 80068014 3C01800C */  lui        $at, %hi(D_800BFF28)
    /* 68C18 80068018 AC29FF28 */  sw         $t1, %lo(D_800BFF28)($at)
  .L8006801C:
    /* 68C1C 8006801C 10000003 */  b          .L8006802C
    /* 68C20 80068020 00000000 */   nop
  .L80068024:
    /* 68C24 80068024 10000005 */  b          .L8006803C
    /* 68C28 80068028 00001025 */   or        $v0, $zero, $zero
  .L8006802C:
    /* 68C2C 8006802C 10000003 */  b          .L8006803C
    /* 68C30 80068030 24020001 */   addiu     $v0, $zero, 0x1
    /* 68C34 80068034 10000001 */  b          .L8006803C
    /* 68C38 80068038 00000000 */   nop
  .L8006803C:
    /* 68C3C 8006803C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 68C40 80068040 27BD0068 */  addiu      $sp, $sp, 0x68
    /* 68C44 80068044 03E00008 */  jr         $ra
    /* 68C48 80068048 00000000 */   nop
endlabel mpegPull

/* Moves volume and pan of the speech to their targets. */
glabel mpegUpdateVolume
    /* 68C4C 8006804C 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 68C50 80068050 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 68C54 80068054 AFA40018 */  sw         $a0, 0x18($sp)
    /* 68C58 80068058 8FAE0018 */  lw         $t6, 0x18($sp)
    /* 68C5C 8006805C 85CF000E */  lh         $t7, 0xE($t6)
    /* 68C60 80068060 8DD80054 */  lw         $t8, 0x54($t6)
    /* 68C64 80068064 15F80005 */  bne        $t7, $t8, .L8006807C
    /* 68C68 80068068 00000000 */   nop
    /* 68C6C 8006806C 85D9000C */  lh         $t9, 0xC($t6)
    /* 68C70 80068070 85C8005C */  lh         $t0, 0x5C($t6)
    /* 68C74 80068074 13280074 */  beq        $t9, $t0, .L80068248
    /* 68C78 80068078 00000000 */   nop
  .L8006807C:
    /* 68C7C 8006807C 8FA90018 */  lw         $t1, 0x18($sp)
    /* 68C80 80068080 8D2A0028 */  lw         $t2, 0x28($t1)
    /* 68C84 80068084 8D2B002C */  lw         $t3, 0x2C($t1)
    /* 68C88 80068088 014B082A */  slt        $at, $t2, $t3
    /* 68C8C 8006808C 14200022 */  bnez       $at, .L80068118
    /* 68C90 80068090 00000000 */   nop
    /* 68C94 80068094 8FAC0018 */  lw         $t4, 0x18($sp)
    /* 68C98 80068098 3C188009 */  lui        $t8, %hi(D_80093970)
    /* 68C9C 8006809C 858D000C */  lh         $t5, 0xC($t4)
    /* 68CA0 800680A0 858E000E */  lh         $t6, 0xE($t4)
    /* 68CA4 800680A4 000D7840 */  sll        $t7, $t5, 1
    /* 68CA8 800680A8 030FC021 */  addu       $t8, $t8, $t7
    /* 68CAC 800680AC 87183970 */  lh         $t8, %lo(D_80093970)($t8)
    /* 68CB0 800680B0 030E0019 */  multu      $t8, $t6
    /* 68CB4 800680B4 0000C812 */  mflo       $t9
    /* 68CB8 800680B8 001943C3 */  sra        $t0, $t9, 15
    /* 68CBC 800680BC A588001C */  sh         $t0, 0x1C($t4)
    /* 68CC0 800680C0 8FA90018 */  lw         $t1, 0x18($sp)
    /* 68CC4 800680C4 3C0F8009 */  lui        $t7, %hi(D_80093A6E)
    /* 68CC8 800680C8 852A000C */  lh         $t2, 0xC($t1)
    /* 68CCC 800680CC 8538000E */  lh         $t8, 0xE($t1)
    /* 68CD0 800680D0 000A5823 */  negu       $t3, $t2
    /* 68CD4 800680D4 000B6840 */  sll        $t5, $t3, 1
    /* 68CD8 800680D8 01ED7821 */  addu       $t7, $t7, $t5
    /* 68CDC 800680DC 85EF3A6E */  lh         $t7, %lo(D_80093A6E)($t7)
    /* 68CE0 800680E0 01F80019 */  multu      $t7, $t8
    /* 68CE4 800680E4 00007012 */  mflo       $t6
    /* 68CE8 800680E8 000ECBC3 */  sra        $t9, $t6, 15
    /* 68CEC 800680EC A5390022 */  sh         $t9, 0x22($t1)
    /* 68CF0 800680F0 8FA80018 */  lw         $t0, 0x18($sp)
    /* 68CF4 800680F4 8D0C002C */  lw         $t4, 0x2C($t0)
    /* 68CF8 800680F8 AD0C0028 */  sw         $t4, 0x28($t0)
    /* 68CFC 800680FC 8FAA0018 */  lw         $t2, 0x18($sp)
    /* 68D00 80068100 854B001C */  lh         $t3, 0x1C($t2)
    /* 68D04 80068104 A54B0010 */  sh         $t3, 0x10($t2)
    /* 68D08 80068108 8FAD0018 */  lw         $t5, 0x18($sp)
    /* 68D0C 8006810C 85AF0022 */  lh         $t7, 0x22($t5)
    /* 68D10 80068110 10000011 */  b          .L80068158
    /* 68D14 80068114 A5AF0012 */   sh        $t7, 0x12($t5)
  .L80068118:
    /* 68D18 80068118 8FB80018 */  lw         $t8, 0x18($sp)
    /* 68D1C 8006811C 87040010 */  lh         $a0, 0x10($t8)
    /* 68D20 80068120 8F050028 */  lw         $a1, 0x28($t8)
    /* 68D24 80068124 8706001A */  lh         $a2, 0x1A($t8)
    /* 68D28 80068128 0C01B5E7 */  jal        _n_getVol
    /* 68D2C 8006812C 97070018 */   lhu       $a3, 0x18($t8)
    /* 68D30 80068130 8FAE0018 */  lw         $t6, 0x18($sp)
    /* 68D34 80068134 A5C20010 */  sh         $v0, 0x10($t6)
    /* 68D38 80068138 8FB90018 */  lw         $t9, 0x18($sp)
    /* 68D3C 8006813C 87240012 */  lh         $a0, 0x12($t9)
    /* 68D40 80068140 8F250028 */  lw         $a1, 0x28($t9)
    /* 68D44 80068144 87260020 */  lh         $a2, 0x20($t9)
    /* 68D48 80068148 0C01B5E7 */  jal        _n_getVol
    /* 68D4C 8006814C 9727001E */   lhu       $a3, 0x1E($t9)
    /* 68D50 80068150 8FA90018 */  lw         $t1, 0x18($sp)
    /* 68D54 80068154 A5220012 */  sh         $v0, 0x12($t1)
  .L80068158:
    /* 68D58 80068158 8FAC0018 */  lw         $t4, 0x18($sp)
    /* 68D5C 8006815C 85880010 */  lh         $t0, 0x10($t4)
    /* 68D60 80068160 15000004 */  bnez       $t0, .L80068174
    /* 68D64 80068164 00000000 */   nop
    /* 68D68 80068168 8FAA0018 */  lw         $t2, 0x18($sp)
    /* 68D6C 8006816C 240B0001 */  addiu      $t3, $zero, 0x1
    /* 68D70 80068170 A54B0010 */  sh         $t3, 0x10($t2)
  .L80068174:
    /* 68D74 80068174 8FAF0018 */  lw         $t7, 0x18($sp)
    /* 68D78 80068178 85ED0012 */  lh         $t5, 0x12($t7)
    /* 68D7C 8006817C 15A00004 */  bnez       $t5, .L80068190
    /* 68D80 80068180 00000000 */   nop
    /* 68D84 80068184 8FAE0018 */  lw         $t6, 0x18($sp)
    /* 68D88 80068188 24180001 */  addiu      $t8, $zero, 0x1
    /* 68D8C 8006818C A5D80012 */  sh         $t8, 0x12($t6)
  .L80068190:
    /* 68D90 80068190 8FB90018 */  lw         $t9, 0x18($sp)
    /* 68D94 80068194 8F290054 */  lw         $t1, 0x54($t9)
    /* 68D98 80068198 A729000E */  sh         $t1, 0xE($t9)
    /* 68D9C 8006819C 8FAC0018 */  lw         $t4, 0x18($sp)
    /* 68DA0 800681A0 8588000C */  lh         $t0, 0xC($t4)
    /* 68DA4 800681A4 858B005C */  lh         $t3, 0x5C($t4)
    /* 68DA8 800681A8 110B0016 */  beq        $t0, $t3, .L80068204
    /* 68DAC 800681AC 00000000 */   nop
    /* 68DB0 800681B0 3C0A800C */  lui        $t2, %hi(D_800BFE84)
    /* 68DB4 800681B4 914AFE84 */  lbu        $t2, %lo(D_800BFE84)($t2)
    /* 68DB8 800681B8 11400007 */  beqz       $t2, .L800681D8
    /* 68DBC 800681BC 00000000 */   nop
    /* 68DC0 800681C0 8FAF0018 */  lw         $t7, 0x18($sp)
    /* 68DC4 800681C4 85ED005C */  lh         $t5, 0x5C($t7)
    /* 68DC8 800681C8 000DC043 */  sra        $t8, $t5, 1
    /* 68DCC 800681CC 270E0020 */  addiu      $t6, $t8, 0x20
    /* 68DD0 800681D0 1000000C */  b          .L80068204
    /* 68DD4 800681D4 A5EE000C */   sh        $t6, 0xC($t7)
  .L800681D8:
    /* 68DD8 800681D8 3C09800C */  lui        $t1, %hi(D_800BFE83)
    /* 68DDC 800681DC 9129FE83 */  lbu        $t1, %lo(D_800BFE83)($t1)
    /* 68DE0 800681E0 11200005 */  beqz       $t1, .L800681F8
    /* 68DE4 800681E4 00000000 */   nop
    /* 68DE8 800681E8 8FAC0018 */  lw         $t4, 0x18($sp)
    /* 68DEC 800681EC 24190040 */  addiu      $t9, $zero, 0x40
    /* 68DF0 800681F0 10000004 */  b          .L80068204
    /* 68DF4 800681F4 A599000C */   sh        $t9, 0xC($t4)
  .L800681F8:
    /* 68DF8 800681F8 8FA80018 */  lw         $t0, 0x18($sp)
    /* 68DFC 800681FC 850B005C */  lh         $t3, 0x5C($t0)
    /* 68E00 80068200 A50B000C */  sh         $t3, 0xC($t0)
  .L80068204:
    /* 68E04 80068204 8FAA0018 */  lw         $t2, 0x18($sp)
    /* 68E08 80068208 AD400028 */  sw         $zero, 0x28($t2)
    /* 68E0C 8006820C 8FAD0018 */  lw         $t5, 0x18($sp)
    /* 68E10 80068210 240100B8 */  addiu      $at, $zero, 0xB8
    /* 68E14 80068214 8DB80058 */  lw         $t8, 0x58($t5)
    /* 68E18 80068218 270E00B7 */  addiu      $t6, $t8, 0xB7
    /* 68E1C 8006821C 01C1001B */  divu       $zero, $t6, $at
    /* 68E20 80068220 00007812 */  mflo       $t7
    /* 68E24 80068224 000F4880 */  sll        $t1, $t7, 2
    /* 68E28 80068228 012F4823 */  subu       $t1, $t1, $t7
    /* 68E2C 8006822C 000948C0 */  sll        $t1, $t1, 3
    /* 68E30 80068230 012F4823 */  subu       $t1, $t1, $t7
    /* 68E34 80068234 000948C0 */  sll        $t1, $t1, 3
    /* 68E38 80068238 ADA9002C */  sw         $t1, 0x2C($t5)
    /* 68E3C 8006823C 8FAC0018 */  lw         $t4, 0x18($sp)
    /* 68E40 80068240 24190001 */  addiu      $t9, $zero, 0x1
    /* 68E44 80068244 A5990024 */  sh         $t9, 0x24($t4)
  .L80068248:
    /* 68E48 80068248 10000001 */  b          .L80068250
    /* 68E4C 8006824C 00000000 */   nop
  .L80068250:
    /* 68E50 80068250 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 68E54 80068254 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 68E58 80068258 03E00008 */  jr         $ra
    /* 68E5C 8006825C 00000000 */   nop
endlabel mpegUpdateVolume

/* stores the function that reads the MP3 data */
glabel mpegSetReader
    /* 68E60 80068260 3C01800C */  lui        $at, %hi(D_800BFF4C)
    /* 68E64 80068264 AC24FF4C */  sw         $a0, %lo(D_800BFF4C)($at)
    /* 68E68 80068268 03E00008 */  jr         $ra
    /* 68E6C 8006826C 00000000 */   nop
    /* 68E70 80068270 03E00008 */  jr         $ra
    /* 68E74 80068274 00000000 */   nop
endlabel mpegSetReader

/* Read function of the decoder: loads the next bytes of the track. */
glabel mpegRead
    /* 68E78 80068278 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 68E7C 8006827C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 68E80 80068280 AFA40020 */  sw         $a0, 0x20($sp)
    /* 68E84 80068284 AFA50024 */  sw         $a1, 0x24($sp)
    /* 68E88 80068288 AFA60028 */  sw         $a2, 0x28($sp)
    /* 68E8C 8006828C AFA7002C */  sw         $a3, 0x2C($sp)
    /* 68E90 80068290 8FAE002C */  lw         $t6, 0x2C($sp)
    /* 68E94 80068294 2401FFFF */  addiu      $at, $zero, -0x1
    /* 68E98 80068298 11C10004 */  beq        $t6, $at, .L800682AC
    /* 68E9C 8006829C 00000000 */   nop
    /* 68EA0 800682A0 8FAF002C */  lw         $t7, 0x2C($sp)
    /* 68EA4 800682A4 3C01800C */  lui        $at, %hi(D_800BFF34)
    /* 68EA8 800682A8 AC2FFF34 */  sw         $t7, %lo(D_800BFF34)($at)
  .L800682AC:
    /* 68EAC 800682AC 3C18800C */  lui        $t8, %hi(D_800BFF34)
    /* 68EB0 800682B0 8F18FF34 */  lw         $t8, %lo(D_800BFF34)($t8)
    /* 68EB4 800682B4 8FB90028 */  lw         $t9, 0x28($sp)
    /* 68EB8 800682B8 3C09800C */  lui        $t1, %hi(D_800BFF30)
    /* 68EBC 800682BC 8D29FF30 */  lw         $t1, %lo(D_800BFF30)($t1)
    /* 68EC0 800682C0 03194021 */  addu       $t0, $t8, $t9
    /* 68EC4 800682C4 0128082A */  slt        $at, $t1, $t0
    /* 68EC8 800682C8 10200007 */  beqz       $at, .L800682E8
    /* 68ECC 800682CC 00000000 */   nop
    /* 68ED0 800682D0 3C0A800C */  lui        $t2, %hi(D_800BFF30)
    /* 68ED4 800682D4 3C0B800C */  lui        $t3, %hi(D_800BFF34)
    /* 68ED8 800682D8 8D6BFF34 */  lw         $t3, %lo(D_800BFF34)($t3)
    /* 68EDC 800682DC 8D4AFF30 */  lw         $t2, %lo(D_800BFF30)($t2)
    /* 68EE0 800682E0 014B6023 */  subu       $t4, $t2, $t3
    /* 68EE4 800682E4 AFAC0028 */  sw         $t4, 0x28($sp)
  .L800682E8:
    /* 68EE8 800682E8 3C0D8009 */  lui        $t5, %hi(D_800938B4)
    /* 68EEC 800682EC 8DAD38B4 */  lw         $t5, %lo(D_800938B4)($t5)
    /* 68EF0 800682F0 27A4001C */  addiu      $a0, $sp, 0x1C
    /* 68EF4 800682F4 8DB90024 */  lw         $t9, 0x24($t5)
    /* 68EF8 800682F8 0320F809 */  jalr       $t9
    /* 68EFC 800682FC 00000000 */   nop
    /* 68F00 80068300 AFA20018 */  sw         $v0, 0x18($sp)
    /* 68F04 80068304 8FB90018 */  lw         $t9, 0x18($sp)
    /* 68F08 80068308 3C0E800C */  lui        $t6, %hi(D_800BFF00)
    /* 68F0C 8006830C 3C0F800C */  lui        $t7, %hi(D_800BFF34)
    /* 68F10 80068310 8DEFFF34 */  lw         $t7, %lo(D_800BFF34)($t7)
    /* 68F14 80068314 8DCEFF00 */  lw         $t6, %lo(D_800BFF00)($t6)
    /* 68F18 80068318 8FA50028 */  lw         $a1, 0x28($sp)
    /* 68F1C 8006831C 00003025 */  or         $a2, $zero, $zero
    /* 68F20 80068320 0320F809 */  jalr       $t9
    /* 68F24 80068324 01CF2021 */   addu      $a0, $t6, $t7
    /* 68F28 80068328 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 68F2C 8006832C 0041C021 */  addu       $t8, $v0, $at
    /* 68F30 80068330 AFB8001C */  sw         $t8, 0x1C($sp)
    /* 68F34 80068334 8FA4001C */  lw         $a0, 0x1C($sp)
    /* 68F38 80068338 8FA50024 */  lw         $a1, 0x24($sp)
    /* 68F3C 8006833C 0C01F140 */  jal        bcopy
    /* 68F40 80068340 8FA60028 */   lw        $a2, 0x28($sp)
    /* 68F44 80068344 3C08800C */  lui        $t0, %hi(D_800BFF34)
    /* 68F48 80068348 8D08FF34 */  lw         $t0, %lo(D_800BFF34)($t0)
    /* 68F4C 8006834C 8FA90028 */  lw         $t1, 0x28($sp)
    /* 68F50 80068350 3C01800C */  lui        $at, %hi(D_800BFF34)
    /* 68F54 80068354 01095021 */  addu       $t2, $t0, $t1
    /* 68F58 80068358 AC2AFF34 */  sw         $t2, %lo(D_800BFF34)($at)
    /* 68F5C 8006835C 10000003 */  b          .L8006836C
    /* 68F60 80068360 8FA20028 */   lw        $v0, 0x28($sp)
    /* 68F64 80068364 10000001 */  b          .L8006836C
    /* 68F68 80068368 00000000 */   nop
  .L8006836C:
    /* 68F6C 8006836C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 68F70 80068370 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 68F74 80068374 03E00008 */  jr         $ra
    /* 68F78 80068378 00000000 */   nop
endlabel mpegRead

/* Asks for the next 1024 bytes of the track. */
glabel mpegReadAhead
    /* 68F7C 8006837C 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 68F80 80068380 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 68F84 80068384 3C0E8009 */  lui        $t6, %hi(D_800938B4)
    /* 68F88 80068388 8DCE38B4 */  lw         $t6, %lo(D_800938B4)($t6)
    /* 68F8C 8006838C 27A4001C */  addiu      $a0, $sp, 0x1C
    /* 68F90 80068390 8DD90024 */  lw         $t9, 0x24($t6)
    /* 68F94 80068394 0320F809 */  jalr       $t9
    /* 68F98 80068398 00000000 */   nop
    /* 68F9C 8006839C AFA20018 */  sw         $v0, 0x18($sp)
    /* 68FA0 800683A0 8FB90018 */  lw         $t9, 0x18($sp)
    /* 68FA4 800683A4 3C0F800C */  lui        $t7, %hi(D_800BFF00)
    /* 68FA8 800683A8 3C18800C */  lui        $t8, %hi(D_800BFF34)
    /* 68FAC 800683AC 8F18FF34 */  lw         $t8, %lo(D_800BFF34)($t8)
    /* 68FB0 800683B0 8DEFFF00 */  lw         $t7, %lo(D_800BFF00)($t7)
    /* 68FB4 800683B4 24050400 */  addiu      $a1, $zero, 0x400
    /* 68FB8 800683B8 00003025 */  or         $a2, $zero, $zero
    /* 68FBC 800683BC 0320F809 */  jalr       $t9
    /* 68FC0 800683C0 01F82021 */   addu      $a0, $t7, $t8
    /* 68FC4 800683C4 10000001 */  b          .L800683CC
    /* 68FC8 800683C8 00000000 */   nop
  .L800683CC:
    /* 68FCC 800683CC 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 68FD0 800683D0 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 68FD4 800683D4 03E00008 */  jr         $ra
    /* 68FD8 800683D8 00000000 */   nop
endlabel mpegReadAhead
    /* 68FDC 800683DC 00000000 */  nop
