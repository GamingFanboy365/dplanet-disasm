.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Creates the audio manager: loads the banks, allocates buffers, starts the audio thread. */
glabel amInit
    /* 12320 80011720 27BDFF88 */  addiu      $sp, $sp, -0x78
    /* 12324 80011724 AFBF002C */  sw         $ra, 0x2C($sp)
    /* 12328 80011728 AFB30028 */  sw         $s3, 0x28($sp)
    /* 1232C 8001172C AFB20024 */  sw         $s2, 0x24($sp)
    /* 12330 80011730 AFB10020 */  sw         $s1, 0x20($sp)
    /* 12334 80011734 AFB0001C */  sw         $s0, 0x1C($sp)
    /* 12338 80011738 AFA40078 */  sw         $a0, 0x78($sp)
    /* 1233C 8001173C AFA5007C */  sw         $a1, 0x7C($sp)
    /* 12340 80011740 0C00490C */  jal        mpegAudioInit
    /* 12344 80011744 AFA00044 */   sw        $zero, 0x44($sp)
    /* 12348 80011748 240E0048 */  addiu      $t6, $zero, 0x48
    /* 1234C 8001174C 240F0048 */  addiu      $t7, $zero, 0x48
    /* 12350 80011750 24180060 */  addiu      $t8, $zero, 0x60
    /* 12354 80011754 24190002 */  addiu      $t9, $zero, 0x2
    /* 12358 80011758 AFAF0050 */  sw         $t7, 0x50($sp)
    /* 1235C 8001175C AFAE0054 */  sw         $t6, 0x54($sp)
    /* 12360 80011760 AFB80058 */  sw         $t8, 0x58($sp)
    /* 12364 80011764 AFB9005C */  sw         $t9, 0x5C($sp)
    /* 12368 80011768 0C01F71C */  jal        osAiSetFrequency
    /* 1236C 8001176C 24045604 */   addiu     $a0, $zero, 0x5604
    /* 12370 80011770 3C088001 */  lui        $t0, %hi(amDmaNew)
    /* 12374 80011774 25082084 */  addiu      $t0, $t0, %lo(amDmaNew)
    /* 12378 80011778 AFA20068 */  sw         $v0, 0x68($sp)
    /* 1237C 8001177C AFA80060 */  sw         $t0, 0x60($sp)
    /* 12380 80011780 AFA00064 */  sw         $zero, 0x64($sp)
    /* 12384 80011784 27A40044 */  addiu      $a0, $sp, 0x44
    /* 12388 80011788 0C004986 */  jal        queueLoadFile
    /* 1238C 8001178C 00002825 */   or        $a1, $zero, $zero
    /* 12390 80011790 8FA90044 */  lw         $t1, 0x44($sp)
    /* 12394 80011794 3C12800B */  lui        $s2, %hi(D_800AB960)
    /* 12398 80011798 2652B960 */  addiu      $s2, $s2, %lo(D_800AB960)
    /* 1239C 8001179C 8D260060 */  lw         $a2, 0x60($t1)
    /* 123A0 800117A0 8D2A0064 */  lw         $t2, 0x64($t1)
    /* 123A4 800117A4 02402025 */  or         $a0, $s2, $zero
    /* 123A8 800117A8 24050001 */  addiu      $a1, $zero, 0x1
    /* 123AC 800117AC 0C0049B8 */  jal        queueReadFilePart
    /* 123B0 800117B0 01463823 */   subu      $a3, $t2, $a2
    /* 123B4 800117B4 8E4C0000 */  lw         $t4, 0x0($s2)
    /* 123B8 800117B8 8FAB0044 */  lw         $t3, 0x44($sp)
    /* 123BC 800117BC 240F0006 */  addiu      $t7, $zero, 0x6
    /* 123C0 800117C0 000C6880 */  sll        $t5, $t4, 2
    /* 123C4 800117C4 016D1021 */  addu       $v0, $t3, $t5
    /* 123C8 800117C8 8C50000C */  lw         $s0, 0xC($v0)
    /* 123CC 800117CC 8C4E0010 */  lw         $t6, 0x10($v0)
    /* 123D0 800117D0 A3AF006C */  sb         $t7, 0x6C($sp)
    /* 123D4 800117D4 2405000B */  addiu      $a1, $zero, 0xB
    /* 123D8 800117D8 01D08823 */  subu       $s1, $t6, $s0
    /* 123DC 800117DC 02202025 */  or         $a0, $s1, $zero
    /* 123E0 800117E0 0C005AAA */  jal        mmAlloc
    /* 123E4 800117E4 00003025 */   or        $a2, $zero, $zero
    /* 123E8 800117E8 00402025 */  or         $a0, $v0, $zero
    /* 123EC 800117EC 24050001 */  addiu      $a1, $zero, 0x1
    /* 123F0 800117F0 02003025 */  or         $a2, $s0, $zero
    /* 123F4 800117F4 02203825 */  or         $a3, $s1, $zero
    /* 123F8 800117F8 0C0049B8 */  jal        queueReadFilePart
    /* 123FC 800117FC AFA20070 */   sw        $v0, 0x70($sp)
    /* 12400 80011800 24180006 */  addiu      $t8, $zero, 0x6
    /* 12404 80011804 A3B8006D */  sb         $t8, 0x6D($sp)
    /* 12408 80011808 02202025 */  or         $a0, $s1, $zero
    /* 1240C 8001180C 2405000B */  addiu      $a1, $zero, 0xB
    /* 12410 80011810 0C005AAA */  jal        mmAlloc
    /* 12414 80011814 00003025 */   or        $a2, $zero, $zero
    /* 12418 80011818 00402025 */  or         $a0, $v0, $zero
    /* 1241C 8001181C 24050001 */  addiu      $a1, $zero, 0x1
    /* 12420 80011820 02003025 */  or         $a2, $s0, $zero
    /* 12424 80011824 02203825 */  or         $a3, $s1, $zero
    /* 12428 80011828 0C0049B8 */  jal        queueReadFilePart
    /* 1242C 8001182C AFA20074 */   sw        $v0, 0x74($sp)
    /* 12430 80011830 3C04800B */  lui        $a0, %hi(D_800AA948)
    /* 12434 80011834 2484A948 */  addiu      $a0, $a0, %lo(D_800AA948)
    /* 12438 80011838 0C018E68 */  jal        n_alInit
    /* 1243C 8001183C 27A50050 */   addiu     $a1, $sp, 0x50
    /* 12440 80011840 0C005CBA */  jal        mmFree
    /* 12444 80011844 8FA40070 */   lw        $a0, 0x70($sp)
    /* 12448 80011848 0C005CBA */  jal        mmFree
    /* 1244C 8001184C 8FA40074 */   lw        $a0, 0x74($sp)
    /* 12450 80011850 0C005CBA */  jal        mmFree
    /* 12454 80011854 8FA40044 */   lw        $a0, 0x44($sp)
    /* 12458 80011858 8FB90068 */  lw         $t9, 0x68($sp)
    /* 1245C 8001185C 3C08800C */  lui        $t0, %hi(D_800BCE28)
    /* 12460 80011860 8D08CE28 */  lw         $t0, %lo(D_800BCE28)($t0)
    /* 12464 80011864 44992000 */  mtc1       $t9, $f4
    /* 12468 80011868 3C014000 */  lui        $at, (0x40000000 >> 16)
    /* 1246C 8001186C 44814000 */  mtc1       $at, $f8
    /* 12470 80011870 468021A0 */  cvt.s.w    $f6, $f4
    /* 12474 80011874 44888000 */  mtc1       $t0, $f16
    /* 12478 80011878 3C03800B */  lui        $v1, %hi(D_800AB078)
    /* 1247C 8001187C 2463B078 */  addiu      $v1, $v1, %lo(D_800AB078)
    /* 12480 80011880 3C10800B */  lui        $s0, %hi(D_800AA998)
    /* 12484 80011884 468084A0 */  cvt.s.w    $f18, $f16
    /* 12488 80011888 46083282 */  mul.s      $f10, $f6, $f8
    /* 1248C 8001188C 240500B8 */  addiu      $a1, $zero, 0xB8
    /* 12490 80011890 2610A998 */  addiu      $s0, $s0, %lo(D_800AA998)
    /* 12494 80011894 00002025 */  or         $a0, $zero, $zero
    /* 12498 80011898 3C11800B */  lui        $s1, %hi(D_800AA9A0)
    /* 1249C 8001189C 46125003 */  div.s      $f0, $f10, $f18
    /* 124A0 800118A0 4600010D */  trunc.w.s  $f4, $f0
    /* 124A4 800118A4 440A2000 */  mfc1       $t2, $f4
    /* 124A8 800118A8 00000000 */  nop
    /* 124AC 800118AC 01401025 */  or         $v0, $t2, $zero
    /* 124B0 800118B0 44823000 */  mtc1       $v0, $f6
    /* 124B4 800118B4 AC6A0000 */  sw         $t2, 0x0($v1)
    /* 124B8 800118B8 46803220 */  cvt.s.w    $f8, $f6
    /* 124BC 800118BC 4600403C */  c.lt.s     $f8, $f0
    /* 124C0 800118C0 00000000 */  nop
    /* 124C4 800118C4 45000004 */  bc1f       .L800118D8
    /* 124C8 800118C8 00000000 */   nop
    /* 124CC 800118CC 244C0001 */  addiu      $t4, $v0, 0x1
    /* 124D0 800118D0 AC6C0000 */  sw         $t4, 0x0($v1)
    /* 124D4 800118D4 01801025 */  or         $v0, $t4, $zero
  .L800118D8:
    /* 124D8 800118D8 0045001A */  div        $zero, $v0, $a1
    /* 124DC 800118DC 00005812 */  mflo       $t3
    /* 124E0 800118E0 3C13800B */  lui        $s3, %hi(D_800AB080)
    /* 124E4 800118E4 2673B080 */  addiu      $s3, $s3, %lo(D_800AB080)
    /* 124E8 800118E8 01650019 */  multu      $t3, $a1
    /* 124EC 800118EC 2631A9A0 */  addiu      $s1, $s1, %lo(D_800AA9A0)
    /* 124F0 800118F0 14A00002 */  bnez       $a1, .L800118FC
    /* 124F4 800118F4 00000000 */   nop
    /* 124F8 800118F8 0007000D */  break      7
  .L800118FC:
    /* 124FC 800118FC 2401FFFF */  addiu      $at, $zero, -0x1
    /* 12500 80011900 14A10004 */  bne        $a1, $at, .L80011914
    /* 12504 80011904 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 12508 80011908 14410002 */  bne        $v0, $at, .L80011914
    /* 1250C 8001190C 00000000 */   nop
    /* 12510 80011910 0006000D */  break      6
  .L80011914:
    /* 12514 80011914 00006812 */  mflo       $t5
    /* 12518 80011918 25AE00B8 */  addiu      $t6, $t5, 0xB8
    /* 1251C 8001191C AC6E0000 */  sw         $t6, 0x0($v1)
    /* 12520 80011920 25CFFF48 */  addiu      $t7, $t6, -0xB8
    /* 12524 80011924 3C01800B */  lui        $at, %hi(D_800AB07C)
    /* 12528 80011928 AC2FB07C */  sw         $t7, %lo(D_800AB07C)($at)
    /* 1252C 8001192C 25D80050 */  addiu      $t8, $t6, 0x50
    /* 12530 80011930 AE780000 */  sw         $t8, 0x0($s3)
    /* 12534 80011934 3C01800B */  lui        $at, %hi(D_800AB084)
    /* 12538 80011938 01C01025 */  or         $v0, $t6, $zero
    /* 1253C 8001193C AC20B084 */  sw         $zero, %lo(D_800AB084)($at)
  .L80011940:
    /* 12540 80011940 24194000 */  addiu      $t9, $zero, 0x4000
    /* 12544 80011944 AFB90010 */  sw         $t9, 0x10($sp)
    /* 12548 80011948 00002025 */  or         $a0, $zero, $zero
    /* 1254C 8001194C 00002825 */  or         $a1, $zero, $zero
    /* 12550 80011950 8FA60064 */  lw         $a2, 0x64($sp)
    /* 12554 80011954 0C005EEA */  jal        mmAudioHeapReset
    /* 12558 80011958 24070001 */   addiu     $a3, $zero, 0x1
    /* 1255C 8001195C 26100004 */  addiu      $s0, $s0, 0x4
    /* 12560 80011960 0211082B */  sltu       $at, $s0, $s1
    /* 12564 80011964 1420FFF6 */  bnez       $at, .L80011940
    /* 12568 80011968 AE02FFFC */   sw        $v0, -0x4($s0)
    /* 1256C 8001196C 3C11800B */  lui        $s1, %hi(D_800AA9A0)
    /* 12570 80011970 3C10800B */  lui        $s0, %hi(D_800AA9AC)
    /* 12574 80011974 3C12800B */  lui        $s2, %hi(D_800AA9B2)
    /* 12578 80011978 2652A9B2 */  addiu      $s2, $s2, %lo(D_800AA9B2)
    /* 1257C 8001197C 2610A9AC */  addiu      $s0, $s0, %lo(D_800AA9AC)
    /* 12580 80011980 2631A9A0 */  addiu      $s1, $s1, %lo(D_800AA9A0)
  .L80011984:
    /* 12584 80011984 8E680000 */  lw         $t0, 0x0($s3)
    /* 12588 80011988 00002025 */  or         $a0, $zero, $zero
    /* 1258C 8001198C 00002825 */  or         $a1, $zero, $zero
    /* 12590 80011990 00084880 */  sll        $t1, $t0, 2
    /* 12594 80011994 AFA90010 */  sw         $t1, 0x10($sp)
    /* 12598 80011998 8FA60064 */  lw         $a2, 0x64($sp)
    /* 1259C 8001199C 0C005EEA */  jal        mmAudioHeapReset
    /* 125A0 800119A0 24070001 */   addiu     $a3, $zero, 0x1
    /* 125A4 800119A4 26100002 */  addiu      $s0, $s0, 0x2
    /* 125A8 800119A8 0212082B */  sltu       $at, $s0, $s2
    /* 125AC 800119AC 26310004 */  addiu      $s1, $s1, 0x4
    /* 125B0 800119B0 AE22FFFC */  sw         $v0, -0x4($s1)
    /* 125B4 800119B4 1420FFF3 */  bnez       $at, .L80011984
    /* 125B8 800119B8 A600FFFE */   sh        $zero, -0x2($s0)
    /* 125BC 800119BC 3C02800B */  lui        $v0, %hi(D_800AAA38)
    /* 125C0 800119C0 2442AA38 */  addiu      $v0, $v0, %lo(D_800AAA38)
    /* 125C4 800119C4 3C11800B */  lui        $s1, %hi(D_800AAA38)
    /* 125C8 800119C8 3C10800B */  lui        $s0, %hi(D_800AAA4C)
    /* 125CC 800119CC 3C12800B */  lui        $s2, %hi(D_800AB078)
    /* 125D0 800119D0 AC400004 */  sw         $zero, 0x4($v0)
    /* 125D4 800119D4 AC400000 */  sw         $zero, 0x0($v0)
    /* 125D8 800119D8 2652B078 */  addiu      $s2, $s2, %lo(D_800AB078)
    /* 125DC 800119DC 2610AA4C */  addiu      $s0, $s0, %lo(D_800AAA4C)
    /* 125E0 800119E0 2631AA38 */  addiu      $s1, $s1, %lo(D_800AAA38)
  .L800119E4:
    /* 125E4 800119E4 02002025 */  or         $a0, $s0, $zero
    /* 125E8 800119E8 0C018E98 */  jal        alLink
    /* 125EC 800119EC 02202825 */   or        $a1, $s1, $zero
    /* 125F0 800119F0 240A0800 */  addiu      $t2, $zero, 0x800
    /* 125F4 800119F4 AFAA0010 */  sw         $t2, 0x10($sp)
    /* 125F8 800119F8 00002025 */  or         $a0, $zero, $zero
    /* 125FC 800119FC 00002825 */  or         $a1, $zero, $zero
    /* 12600 80011A00 8FA60064 */  lw         $a2, 0x64($sp)
    /* 12604 80011A04 0C005EEA */  jal        mmAudioHeapReset
    /* 12608 80011A08 24070001 */   addiu     $a3, $zero, 0x1
    /* 1260C 80011A0C 26100014 */  addiu      $s0, $s0, 0x14
    /* 12610 80011A10 26310014 */  addiu      $s1, $s1, 0x14
    /* 12614 80011A14 1612FFF3 */  bne        $s0, $s2, .L800119E4
    /* 12618 80011A18 AE22FFFC */   sw        $v0, -0x4($s1)
    /* 1261C 80011A1C 240C0800 */  addiu      $t4, $zero, 0x800
    /* 12620 80011A20 AFAC0010 */  sw         $t4, 0x10($sp)
    /* 12624 80011A24 00002025 */  or         $a0, $zero, $zero
    /* 12628 80011A28 00002825 */  or         $a1, $zero, $zero
    /* 1262C 80011A2C 8FA60064 */  lw         $a2, 0x64($sp)
    /* 12630 80011A30 0C005EEA */  jal        mmAudioHeapReset
    /* 12634 80011A34 24070001 */   addiu     $a3, $zero, 0x1
    /* 12638 80011A38 8FAB0078 */  lw         $t3, 0x78($sp)
    /* 1263C 80011A3C AE220010 */  sw         $v0, 0x10($s1)
    /* 12640 80011A40 3C01800B */  lui        $at, %hi(D_800A8690)
    /* 12644 80011A44 3C04800B */  lui        $a0, %hi(D_800AA9D0)
    /* 12648 80011A48 3C05800B */  lui        $a1, %hi(D_800AAA08)
    /* 1264C 80011A4C 24A5AA08 */  addiu      $a1, $a1, %lo(D_800AAA08)
    /* 12650 80011A50 2484A9D0 */  addiu      $a0, $a0, %lo(D_800AA9D0)
    /* 12654 80011A54 24060008 */  addiu      $a2, $zero, 0x8
    /* 12658 80011A58 0C01F510 */  jal        osCreateMesgQueue
    /* 1265C 80011A5C AC2B8690 */   sw        $t3, %lo(D_800A8690)($at)
    /* 12660 80011A60 3C04800B */  lui        $a0, %hi(D_800AA9B8)
    /* 12664 80011A64 3C05800B */  lui        $a1, %hi(D_800AA9E8)
    /* 12668 80011A68 24A5A9E8 */  addiu      $a1, $a1, %lo(D_800AA9E8)
    /* 1266C 80011A6C 2484A9B8 */  addiu      $a0, $a0, %lo(D_800AA9B8)
    /* 12670 80011A70 0C01F510 */  jal        osCreateMesgQueue
    /* 12674 80011A74 24060008 */   addiu     $a2, $zero, 0x8
    /* 12678 80011A78 3C04800B */  lui        $a0, %hi(D_800AB808)
    /* 1267C 80011A7C 3C05800B */  lui        $a1, %hi(D_800AB820)
    /* 12680 80011A80 24A5B820 */  addiu      $a1, $a1, %lo(D_800AB820)
    /* 12684 80011A84 2484B808 */  addiu      $a0, $a0, %lo(D_800AB808)
    /* 12688 80011A88 0C01F510 */  jal        osCreateMesgQueue
    /* 1268C 80011A8C 24060050 */   addiu     $a2, $zero, 0x50
    /* 12690 80011A90 8FAE007C */  lw         $t6, 0x7C($sp)
    /* 12694 80011A94 3C0D800B */  lui        $t5, %hi(D_800AA948)
    /* 12698 80011A98 25ADA948 */  addiu      $t5, $t5, %lo(D_800AA948)
    /* 1269C 80011A9C 3C04800B */  lui        $a0, %hi(D_800A86A8)
    /* 126A0 80011AA0 3C068001 */  lui        $a2, %hi(amThreadMain)
    /* 126A4 80011AA4 24C61AFC */  addiu      $a2, $a2, %lo(amThreadMain)
    /* 126A8 80011AA8 248486A8 */  addiu      $a0, $a0, %lo(D_800A86A8)
    /* 126AC 80011AAC AFAD0010 */  sw         $t5, 0x10($sp)
    /* 126B0 80011AB0 24050004 */  addiu      $a1, $zero, 0x4
    /* 126B4 80011AB4 00003825 */  or         $a3, $zero, $zero
    /* 126B8 80011AB8 0C017A64 */  jal        osCreateThread
    /* 126BC 80011ABC AFAE0014 */   sw        $t6, 0x14($sp)
    /* 126C0 80011AC0 0C018EB8 */  jal        amSetSpeakers
    /* 126C4 80011AC4 24040004 */   addiu     $a0, $zero, 0x4
    /* 126C8 80011AC8 00002025 */  or         $a0, $zero, $zero
    /* 126CC 80011ACC 0C018EED */  jal        amSetBusMode
    /* 126D0 80011AD0 24050004 */   addiu     $a1, $zero, 0x4
    /* 126D4 80011AD4 24040001 */  addiu      $a0, $zero, 0x1
    /* 126D8 80011AD8 0C018EED */  jal        amSetBusMode
    /* 126DC 80011ADC 24050004 */   addiu     $a1, $zero, 0x4
    /* 126E0 80011AE0 8FBF002C */  lw         $ra, 0x2C($sp)
    /* 126E4 80011AE4 8FB0001C */  lw         $s0, 0x1C($sp)
    /* 126E8 80011AE8 8FB10020 */  lw         $s1, 0x20($sp)
    /* 126EC 80011AEC 8FB20024 */  lw         $s2, 0x24($sp)
    /* 126F0 80011AF0 8FB30028 */  lw         $s3, 0x28($sp)
    /* 126F4 80011AF4 03E00008 */  jr         $ra
    /* 126F8 80011AF8 27BD0078 */   addiu     $sp, $sp, 0x78
endlabel amInit

/* Audio thread: one audio frame per retrace message. */
glabel amThreadMain
    /* 126FC 80011AFC 27BDFFB8 */  addiu      $sp, $sp, -0x48
    /* 12700 80011B00 AFB70030 */  sw         $s7, 0x30($sp)
    /* 12704 80011B04 3C17800B */  lui        $s7, %hi(D_800AA9B8)
    /* 12708 80011B08 26F7A9B8 */  addiu      $s7, $s7, %lo(D_800AA9B8)
    /* 1270C 80011B0C AFBF0034 */  sw         $ra, 0x34($sp)
    /* 12710 80011B10 AFB6002C */  sw         $s6, 0x2C($sp)
    /* 12714 80011B14 AFB50028 */  sw         $s5, 0x28($sp)
    /* 12718 80011B18 AFB40024 */  sw         $s4, 0x24($sp)
    /* 1271C 80011B1C AFB30020 */  sw         $s3, 0x20($sp)
    /* 12720 80011B20 AFB2001C */  sw         $s2, 0x1C($sp)
    /* 12724 80011B24 AFB10018 */  sw         $s1, 0x18($sp)
    /* 12728 80011B28 AFB00014 */  sw         $s0, 0x14($sp)
    /* 1272C 80011B2C AFA40048 */  sw         $a0, 0x48($sp)
    /* 12730 80011B30 3C04800B */  lui        $a0, %hi(D_800A8690)
    /* 12734 80011B34 3C05800B */  lui        $a1, %hi(D_800A8698)
    /* 12738 80011B38 AFA00044 */  sw         $zero, 0x44($sp)
    /* 1273C 80011B3C AFA00040 */  sw         $zero, 0x40($sp)
    /* 12740 80011B40 00008025 */  or         $s0, $zero, $zero
    /* 12744 80011B44 24A58698 */  addiu      $a1, $a1, %lo(D_800A8698)
    /* 12748 80011B48 8C848690 */  lw         $a0, %lo(D_800A8690)($a0)
    /* 1274C 80011B4C 02E03025 */  or         $a2, $s7, $zero
    /* 12750 80011B50 0C00EDB8 */  jal        osScAddClient
    /* 12754 80011B54 24070001 */   addiu     $a3, $zero, 0x1
    /* 12758 80011B58 3C15800B */  lui        $s5, %hi(D_800AA9D0)
    /* 1275C 80011B5C 26B5A9D0 */  addiu      $s5, $s5, %lo(D_800AA9D0)
    /* 12760 80011B60 27B60040 */  addiu      $s6, $sp, 0x40
    /* 12764 80011B64 2414000A */  addiu      $s4, $zero, 0xA
    /* 12768 80011B68 24130004 */  addiu      $s3, $zero, 0x4
    /* 1276C 80011B6C 24120001 */  addiu      $s2, $zero, 0x1
    /* 12770 80011B70 27B10044 */  addiu      $s1, $sp, 0x44
    /* 12774 80011B74 02E02025 */  or         $a0, $s7, $zero
  .L80011B78:
    /* 12778 80011B78 02202825 */  or         $a1, $s1, $zero
    /* 1277C 80011B7C 0C01F4C0 */  jal        osRecvMesg
    /* 12780 80011B80 02403025 */   or        $a2, $s2, $zero
    /* 12784 80011B84 8FAE0044 */  lw         $t6, 0x44($sp)
    /* 12788 80011B88 85C20000 */  lh         $v0, 0x0($t6)
    /* 1278C 80011B8C 10520007 */  beq        $v0, $s2, .L80011BAC
    /* 12790 80011B90 00000000 */   nop
    /* 12794 80011B94 10530010 */  beq        $v0, $s3, .L80011BD8
    /* 12798 80011B98 00000000 */   nop
    /* 1279C 80011B9C 5054000E */  beql       $v0, $s4, .L80011BD8
    /* 127A0 80011BA0 02408025 */   or        $s0, $s2, $zero
    /* 127A4 80011BA4 1000000C */  b          .L80011BD8
    /* 127A8 80011BA8 00000000 */   nop
  .L80011BAC:
    /* 127AC 80011BAC 0C00471C */  jal        amHandleFrame
    /* 127B0 80011BB0 00000000 */   nop
    /* 127B4 80011BB4 02A02025 */  or         $a0, $s5, $zero
    /* 127B8 80011BB8 02C02825 */  or         $a1, $s6, $zero
    /* 127BC 80011BBC 0C01F4C0 */  jal        osRecvMesg
    /* 127C0 80011BC0 02403025 */   or        $a2, $s2, $zero
    /* 127C4 80011BC4 0C0047B0 */  jal        amEmpty1EC0
    /* 127C8 80011BC8 00000000 */   nop
    /* 127CC 80011BCC 10000002 */  b          .L80011BD8
    /* 127D0 80011BD0 00000000 */   nop
    /* 127D4 80011BD4 02408025 */  or         $s0, $s2, $zero
  .L80011BD8:
    /* 127D8 80011BD8 5200FFE7 */  beql       $s0, $zero, .L80011B78
    /* 127DC 80011BDC 02E02025 */   or        $a0, $s7, $zero
    /* 127E0 80011BE0 3C04800B */  lui        $a0, %hi(D_800AA948)
    /* 127E4 80011BE4 0C018E83 */  jal        n_alClose
    /* 127E8 80011BE8 2484A948 */   addiu     $a0, $a0, %lo(D_800AA948)
    /* 127EC 80011BEC 8FBF0034 */  lw         $ra, 0x34($sp)
    /* 127F0 80011BF0 8FB00014 */  lw         $s0, 0x14($sp)
    /* 127F4 80011BF4 8FB10018 */  lw         $s1, 0x18($sp)
    /* 127F8 80011BF8 8FB2001C */  lw         $s2, 0x1C($sp)
    /* 127FC 80011BFC 8FB30020 */  lw         $s3, 0x20($sp)
    /* 12800 80011C00 8FB40024 */  lw         $s4, 0x24($sp)
    /* 12804 80011C04 8FB50028 */  lw         $s5, 0x28($sp)
    /* 12808 80011C08 8FB6002C */  lw         $s6, 0x2C($sp)
    /* 1280C 80011C0C 8FB70030 */  lw         $s7, 0x30($sp)
    /* 12810 80011C10 03E00008 */  jr         $ra
    /* 12814 80011C14 27BD0048 */   addiu     $sp, $sp, 0x48
endlabel amThreadMain

/* starts the audio thread */
glabel amStartThread
    /* 12818 80011C18 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 1281C 80011C1C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 12820 80011C20 3C0E8009 */  lui        $t6, %hi(D_8008C96C)
    /* 12824 80011C24 91CEC96C */  lbu        $t6, %lo(D_8008C96C)($t6)
    /* 12828 80011C28 3C04800B */  lui        $a0, %hi(D_800A86A8)
    /* 1282C 80011C2C 51C00004 */  beql       $t6, $zero, .L80011C40
    /* 12830 80011C30 8FBF0014 */   lw        $ra, 0x14($sp)
    /* 12834 80011C34 0C01F350 */  jal        osStartThread
    /* 12838 80011C38 248486A8 */   addiu     $a0, $a0, %lo(D_800A86A8)
    /* 1283C 80011C3C 8FBF0014 */  lw         $ra, 0x14($sp)
  .L80011C40:
    /* 12840 80011C40 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 12844 80011C44 03E00008 */  jr         $ra
    /* 12848 80011C48 00000000 */   nop
endlabel amStartThread

/* stops the audio thread */
glabel amStopThread
    /* 1284C 80011C4C 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 12850 80011C50 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 12854 80011C54 3C04800B */  lui        $a0, %hi(D_800A86A8)
    /* 12858 80011C58 0C01F770 */  jal        osStopThread
    /* 1285C 80011C5C 248486A8 */   addiu     $a0, $a0, %lo(D_800A86A8)
    /* 12860 80011C60 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 12864 80011C64 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 12868 80011C68 03E00008 */  jr         $ra
    /* 1286C 80011C6C 00000000 */   nop
endlabel amStopThread

/* Hands the last buffer to the DAC and sends the next audio task to the scheduler. */
glabel amHandleFrame
    /* 12870 80011C70 27BDFFC0 */  addiu      $sp, $sp, -0x40
    /* 12874 80011C74 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 12878 80011C78 AFB00018 */  sw         $s0, 0x18($sp)
    /* 1287C 80011C7C 0C004830 */  jal        amClearDma
    /* 12880 80011C80 00000000 */   nop
    /* 12884 80011C84 3C108009 */  lui        $s0, %hi(D_8008C8C4)
    /* 12888 80011C88 2610C8C4 */  addiu      $s0, $s0, %lo(D_8008C8C4)
    /* 1288C 80011C8C 8E0E0000 */  lw         $t6, 0x0($s0)
    /* 12890 80011C90 3C04800B */  lui        $a0, %hi(D_800AA9A0)
    /* 12894 80011C94 000E7880 */  sll        $t7, $t6, 2
    /* 12898 80011C98 008F2021 */  addu       $a0, $a0, $t7
    /* 1289C 80011C9C 0C01F7A0 */  jal        osVirtualToPhysical
    /* 128A0 80011CA0 8C84A9A0 */   lw        $a0, %lo(D_800AA9A0)($a0)
    /* 128A4 80011CA4 3C038009 */  lui        $v1, %hi(D_8008C8C8)
    /* 128A8 80011CA8 8C63C8C8 */  lw         $v1, %lo(D_8008C8C8)($v1)
    /* 128AC 80011CAC 3C05800B */  lui        $a1, %hi(D_800AA9AC)
    /* 128B0 80011CB0 AFA2002C */  sw         $v0, 0x2C($sp)
    /* 128B4 80011CB4 00035040 */  sll        $t2, $v1, 1
    /* 128B8 80011CB8 3C18A450 */  lui        $t8, %hi(AI_LEN_REG)
    /* 128BC 80011CBC 00AA2821 */  addu       $a1, $a1, $t2
    /* 128C0 80011CC0 8F190004 */  lw         $t9, %lo(AI_LEN_REG)($t8)
    /* 128C4 80011CC4 84A5A9AC */  lh         $a1, %lo(D_800AA9AC)($a1)
    /* 128C8 80011CC8 3C04800B */  lui        $a0, %hi(D_800AA9A0)
    /* 128CC 80011CCC 00034880 */  sll        $t1, $v1, 2
    /* 128D0 80011CD0 00892021 */  addu       $a0, $a0, $t1
    /* 128D4 80011CD4 00194082 */  srl        $t0, $t9, 2
    /* 128D8 80011CD8 00055880 */  sll        $t3, $a1, 2
    /* 128DC 80011CDC AFA80030 */  sw         $t0, 0x30($sp)
    /* 128E0 80011CE0 01602825 */  or         $a1, $t3, $zero
    /* 128E4 80011CE4 0C01F7C0 */  jal        osAiSetNextBuffer
    /* 128E8 80011CE8 8C84A9A0 */   lw        $a0, %lo(D_800AA9A0)($a0)
    /* 128EC 80011CEC 8FAC0030 */  lw         $t4, 0x30($sp)
    /* 128F0 80011CF0 3C05800B */  lui        $a1, %hi(D_800AA9AC)
    /* 128F4 80011CF4 24A5A9AC */  addiu      $a1, $a1, %lo(D_800AA9AC)
    /* 128F8 80011CF8 298100F9 */  slti       $at, $t4, 0xF9
    /* 128FC 80011CFC 1420000F */  bnez       $at, .L80011D3C
    /* 12900 80011D00 3C0C8009 */   lui       $t4, %hi(D_8008C8C0)
    /* 12904 80011D04 3C04800B */  lui        $a0, %hi(D_800AB084)
    /* 12908 80011D08 2484B084 */  addiu      $a0, $a0, %lo(D_800AB084)
    /* 1290C 80011D0C 8C8D0000 */  lw         $t5, 0x0($a0)
    /* 12910 80011D10 3C18800B */  lui        $t8, %hi(D_800AB07C)
    /* 12914 80011D14 24190002 */  addiu      $t9, $zero, 0x2
    /* 12918 80011D18 55A00009 */  bnel       $t5, $zero, .L80011D40
    /* 1291C 80011D1C 8E080000 */   lw        $t0, 0x0($s0)
    /* 12920 80011D20 8E0E0000 */  lw         $t6, 0x0($s0)
    /* 12924 80011D24 8F18B07C */  lw         $t8, %lo(D_800AB07C)($t8)
    /* 12928 80011D28 AC990000 */  sw         $t9, 0x0($a0)
    /* 1292C 80011D2C 000E7840 */  sll        $t7, $t6, 1
    /* 12930 80011D30 00AF1021 */  addu       $v0, $a1, $t7
    /* 12934 80011D34 1000000D */  b          .L80011D6C
    /* 12938 80011D38 A4580000 */   sh        $t8, 0x0($v0)
  .L80011D3C:
    /* 1293C 80011D3C 8E080000 */  lw         $t0, 0x0($s0)
  .L80011D40:
    /* 12940 80011D40 3C04800B */  lui        $a0, %hi(D_800AB084)
    /* 12944 80011D44 2484B084 */  addiu      $a0, $a0, %lo(D_800AB084)
    /* 12948 80011D48 8C830000 */  lw         $v1, 0x0($a0)
    /* 1294C 80011D4C 3C0A800B */  lui        $t2, %hi(D_800AB078)
    /* 12950 80011D50 8D4AB078 */  lw         $t2, %lo(D_800AB078)($t2)
    /* 12954 80011D54 00084840 */  sll        $t1, $t0, 1
    /* 12958 80011D58 00A91021 */  addu       $v0, $a1, $t1
    /* 1295C 80011D5C 10600003 */  beqz       $v1, .L80011D6C
    /* 12960 80011D60 A44A0000 */   sh        $t2, 0x0($v0)
    /* 12964 80011D64 246BFFFF */  addiu      $t3, $v1, -0x1
    /* 12968 80011D68 AC8B0000 */  sw         $t3, 0x0($a0)
  .L80011D6C:
    /* 1296C 80011D6C 8D8CC8C0 */  lw         $t4, %lo(D_8008C8C0)($t4)
    /* 12970 80011D70 3C04800B */  lui        $a0, %hi(D_800AA998)
    /* 12974 80011D74 27A50034 */  addiu      $a1, $sp, 0x34
    /* 12978 80011D78 000C6880 */  sll        $t5, $t4, 2
    /* 1297C 80011D7C 008D2021 */  addu       $a0, $a0, $t5
    /* 12980 80011D80 8C84A998 */  lw         $a0, %lo(D_800AA998)($a0)
    /* 12984 80011D84 8FA6002C */  lw         $a2, 0x2C($sp)
    /* 12988 80011D88 0C0190BD */  jal        n_alAudioFrame
    /* 1298C 80011D8C 84470000 */   lh        $a3, 0x0($v0)
    /* 12990 80011D90 3C05800B */  lui        $a1, %hi(D_800A88D8)
    /* 12994 80011D94 24A588D8 */  addiu      $a1, $a1, %lo(D_800A88D8)
    /* 12998 80011D98 24040002 */  addiu      $a0, $zero, 0x2
    /* 1299C 80011D9C 3C068009 */  lui        $a2, %hi(D_8008B090)
    /* 129A0 80011DA0 3C088009 */  lui        $t0, %hi(D_8008B160)
    /* 129A4 80011DA4 24C6B090 */  addiu      $a2, $a2, %lo(D_8008B090)
    /* 129A8 80011DA8 3C0F800B */  lui        $t7, %hi(D_800AA9D0)
    /* 129AC 80011DAC 2508B160 */  addiu      $t0, $t0, %lo(D_8008B160)
    /* 129B0 80011DB0 3C0A8009 */  lui        $t2, %hi(D_80089750)
    /* 129B4 80011DB4 3C0B800A */  lui        $t3, %hi(D_800A2E00)
    /* 129B8 80011DB8 240E0001 */  addiu      $t6, $zero, 0x1
    /* 129BC 80011DBC 25EFA9D0 */  addiu      $t7, $t7, %lo(D_800AA9D0)
    /* 129C0 80011DC0 2418FFFF */  addiu      $t8, $zero, -0x1
    /* 129C4 80011DC4 241900FF */  addiu      $t9, $zero, 0xFF
    /* 129C8 80011DC8 01064823 */  subu       $t1, $t0, $a2
    /* 129CC 80011DCC 254A9750 */  addiu      $t2, $t2, %lo(D_80089750)
    /* 129D0 80011DD0 256B2E00 */  addiu      $t3, $t3, %lo(D_800A2E00)
    /* 129D4 80011DD4 240C0800 */  addiu      $t4, $zero, 0x800
    /* 129D8 80011DD8 ACAE006C */  sw         $t6, 0x6C($a1)
    /* 129DC 80011DDC ACA40008 */  sw         $a0, 0x8($a1)
    /* 129E0 80011DE0 ACA00000 */  sw         $zero, 0x0($a1)
    /* 129E4 80011DE4 ACAF0050 */  sw         $t7, 0x50($a1)
    /* 129E8 80011DE8 ACA00054 */  sw         $zero, 0x54($a1)
    /* 129EC 80011DEC ACB80058 */  sw         $t8, 0x58($a1)
    /* 129F0 80011DF0 ACB90060 */  sw         $t9, 0x60($a1)
    /* 129F4 80011DF4 ACA0005C */  sw         $zero, 0x5C($a1)
    /* 129F8 80011DF8 ACA00064 */  sw         $zero, 0x64($a1)
    /* 129FC 80011DFC ACA40010 */  sw         $a0, 0x10($a1)
    /* 12A00 80011E00 ACA40014 */  sw         $a0, 0x14($a1)
    /* 12A04 80011E04 ACA60018 */  sw         $a2, 0x18($a1)
    /* 12A08 80011E08 ACA9001C */  sw         $t1, 0x1C($a1)
    /* 12A0C 80011E0C ACAA0020 */  sw         $t2, 0x20($a1)
    /* 12A10 80011E10 ACAB0028 */  sw         $t3, 0x28($a1)
    /* 12A14 80011E14 ACAC002C */  sw         $t4, 0x2C($a1)
    /* 12A18 80011E18 3C0D8009 */  lui        $t5, %hi(D_8008C8C0)
    /* 12A1C 80011E1C 8DADC8C0 */  lw         $t5, %lo(D_8008C8C0)($t5)
    /* 12A20 80011E20 3C03800B */  lui        $v1, %hi(D_800AA998)
    /* 12A24 80011E24 24080400 */  addiu      $t0, $zero, 0x400
    /* 12A28 80011E28 000D7080 */  sll        $t6, $t5, 2
    /* 12A2C 80011E2C 006E1821 */  addu       $v1, $v1, $t6
    /* 12A30 80011E30 8C63A998 */  lw         $v1, %lo(D_800AA998)($v1)
    /* 12A34 80011E34 ACA00048 */  sw         $zero, 0x48($a1)
    /* 12A38 80011E38 ACA8004C */  sw         $t0, 0x4C($a1)
    /* 12A3C 80011E3C 00437823 */  subu       $t7, $v0, $v1
    /* 12A40 80011E40 000FC0C3 */  sra        $t8, $t7, 3
    /* 12A44 80011E44 0018C8C0 */  sll        $t9, $t8, 3
    /* 12A48 80011E48 ACB90044 */  sw         $t9, 0x44($a1)
    /* 12A4C 80011E4C 0C01F7EC */  jal        osWritebackDCacheAll
    /* 12A50 80011E50 ACA30040 */   sw        $v1, 0x40($a1)
    /* 12A54 80011E54 3C04800B */  lui        $a0, %hi(D_800A8690)
    /* 12A58 80011E58 0C00EDF2 */  jal        osScGetAudioQueue
    /* 12A5C 80011E5C 8C848690 */   lw        $a0, %lo(D_800A8690)($a0)
    /* 12A60 80011E60 3C05800B */  lui        $a1, %hi(D_800A88D8)
    /* 12A64 80011E64 24A588D8 */  addiu      $a1, $a1, %lo(D_800A88D8)
    /* 12A68 80011E68 00402025 */  or         $a0, $v0, $zero
    /* 12A6C 80011E6C 0C01F46C */  jal        osSendMesg
    /* 12A70 80011E70 00003025 */   or        $a2, $zero, $zero
    /* 12A74 80011E74 3C048009 */  lui        $a0, %hi(D_8008C8C0)
    /* 12A78 80011E78 2484C8C0 */  addiu      $a0, $a0, %lo(D_8008C8C0)
    /* 12A7C 80011E7C 8C890000 */  lw         $t1, 0x0($a0)
    /* 12A80 80011E80 8E030000 */  lw         $v1, 0x0($s0)
    /* 12A84 80011E84 3C018009 */  lui        $at, %hi(D_8008C8C8)
    /* 12A88 80011E88 392A0001 */  xori       $t2, $t1, 0x1
    /* 12A8C 80011E8C AC8A0000 */  sw         $t2, 0x0($a0)
    /* 12A90 80011E90 AC23C8C8 */  sw         $v1, %lo(D_8008C8C8)($at)
    /* 12A94 80011E94 24010003 */  addiu      $at, $zero, 0x3
    /* 12A98 80011E98 246B0001 */  addiu      $t3, $v1, 0x1
    /* 12A9C 80011E9C 0161001A */  div        $zero, $t3, $at
    /* 12AA0 80011EA0 00006810 */  mfhi       $t5
    /* 12AA4 80011EA4 AE0B0000 */  sw         $t3, 0x0($s0)
    /* 12AA8 80011EA8 AE0D0000 */  sw         $t5, 0x0($s0)
    /* 12AAC 80011EAC 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 12AB0 80011EB0 8FB00018 */  lw         $s0, 0x18($sp)
    /* 12AB4 80011EB4 27BD0040 */  addiu      $sp, $sp, 0x40
    /* 12AB8 80011EB8 03E00008 */  jr         $ra
    /* 12ABC 80011EBC 00000000 */   nop
endlabel amHandleFrame

/* empty; called every frame by amThreadMain */
glabel amEmpty1EC0
    /* 12AC0 80011EC0 03E00008 */  jr         $ra
    /* 12AC4 80011EC4 00000000 */   nop
endlabel amEmpty1EC0

/* DKR 72% (__amDMA). */
glabel amDmaCallback
    /* 12AC8 80011EC8 27BDFFB0 */  addiu      $sp, $sp, -0x50
    /* 12ACC 80011ECC 3C09800B */  lui        $t1, %hi(D_800AAA28)
    /* 12AD0 80011ED0 2529AA28 */  addiu      $t1, $t1, %lo(D_800AAA28)
    /* 12AD4 80011ED4 AFBF002C */  sw         $ra, 0x2C($sp)
    /* 12AD8 80011ED8 AFB00028 */  sw         $s0, 0x28($sp)
    /* 12ADC 80011EDC AFA60058 */  sw         $a2, 0x58($sp)
    /* 12AE0 80011EE0 00803825 */  or         $a3, $a0, $zero
    /* 12AE4 80011EE4 8D280004 */  lw         $t0, 0x4($t1)
    /* 12AE8 80011EE8 30EA0001 */  andi       $t2, $a3, 0x1
    /* 12AEC 80011EEC 00003025 */  or         $a2, $zero, $zero
    /* 12AF0 80011EF0 AFAA0040 */  sw         $t2, 0x40($sp)
    /* 12AF4 80011EF4 11000015 */  beqz       $t0, .L80011F4C
    /* 12AF8 80011EF8 01008025 */   or        $s0, $t0, $zero
    /* 12AFC 80011EFC 8E020008 */  lw         $v0, 0x8($s0)
  .L80011F00:
    /* 12B00 80011F00 00E57021 */  addu       $t6, $a3, $a1
    /* 12B04 80011F04 00E2082B */  sltu       $at, $a3, $v0
    /* 12B08 80011F08 14200010 */  bnez       $at, .L80011F4C
    /* 12B0C 80011F0C 24430800 */   addiu     $v1, $v0, 0x800
    /* 12B10 80011F10 006E082A */  slt        $at, $v1, $t6
    /* 12B14 80011F14 1420000A */  bnez       $at, .L80011F40
    /* 12B18 80011F18 02003025 */   or        $a2, $s0, $zero
    /* 12B1C 80011F1C 8E180010 */  lw         $t8, 0x10($s0)
    /* 12B20 80011F20 3C0F8009 */  lui        $t7, %hi(D_8008C8CC)
    /* 12B24 80011F24 8DEFC8CC */  lw         $t7, %lo(D_8008C8CC)($t7)
    /* 12B28 80011F28 0307C821 */  addu       $t9, $t8, $a3
    /* 12B2C 80011F2C 03222023 */  subu       $a0, $t9, $v0
    /* 12B30 80011F30 0C01F7A0 */  jal        osVirtualToPhysical
    /* 12B34 80011F34 AE0F000C */   sw        $t7, 0xC($s0)
    /* 12B38 80011F38 1000004E */  b          .L80012074
    /* 12B3C 80011F3C 8FBF002C */   lw        $ra, 0x2C($sp)
  .L80011F40:
    /* 12B40 80011F40 8E100000 */  lw         $s0, 0x0($s0)
    /* 12B44 80011F44 5600FFEE */  bnel       $s0, $zero, .L80011F00
    /* 12B48 80011F48 8E020008 */   lw        $v0, 0x8($s0)
  .L80011F4C:
    /* 12B4C 80011F4C 8D300008 */  lw         $s0, 0x8($t1)
    /* 12B50 80011F50 16000004 */  bnez       $s0, .L80011F64
    /* 12B54 80011F54 02002025 */   or        $a0, $s0, $zero
    /* 12B58 80011F58 14C00002 */  bnez       $a2, .L80011F64
    /* 12B5C 80011F5C 00000000 */   nop
    /* 12B60 80011F60 01003025 */  or         $a2, $t0, $zero
  .L80011F64:
    /* 12B64 80011F64 56000008 */  bnel       $s0, $zero, .L80011F88
    /* 12B68 80011F68 8E0B0000 */   lw        $t3, 0x0($s0)
    /* 12B6C 80011F6C 8CC40010 */  lw         $a0, 0x10($a2)
    /* 12B70 80011F70 0C01F7A0 */  jal        osVirtualToPhysical
    /* 12B74 80011F74 AFAA0030 */   sw        $t2, 0x30($sp)
    /* 12B78 80011F78 8FAA0030 */  lw         $t2, 0x30($sp)
    /* 12B7C 80011F7C 1000003C */  b          .L80012070
    /* 12B80 80011F80 004A1021 */   addu      $v0, $v0, $t2
    /* 12B84 80011F84 8E0B0000 */  lw         $t3, 0x0($s0)
  .L80011F88:
    /* 12B88 80011F88 AFA70050 */  sw         $a3, 0x50($sp)
    /* 12B8C 80011F8C AFA60048 */  sw         $a2, 0x48($sp)
    /* 12B90 80011F90 0C018EA5 */  jal        alUnlink
    /* 12B94 80011F94 AD2B0008 */   sw        $t3, 0x8($t1)
    /* 12B98 80011F98 8FA60048 */  lw         $a2, 0x48($sp)
    /* 12B9C 80011F9C 3C09800B */  lui        $t1, %hi(D_800AAA28)
    /* 12BA0 80011FA0 2529AA28 */  addiu      $t1, $t1, %lo(D_800AAA28)
    /* 12BA4 80011FA4 10C00007 */  beqz       $a2, .L80011FC4
    /* 12BA8 80011FA8 8FA70050 */   lw        $a3, 0x50($sp)
    /* 12BAC 80011FAC 02002025 */  or         $a0, $s0, $zero
    /* 12BB0 80011FB0 00C02825 */  or         $a1, $a2, $zero
    /* 12BB4 80011FB4 0C018E98 */  jal        alLink
    /* 12BB8 80011FB8 AFA70050 */   sw        $a3, 0x50($sp)
    /* 12BBC 80011FBC 1000000C */  b          .L80011FF0
    /* 12BC0 80011FC0 8FA70050 */   lw        $a3, 0x50($sp)
  .L80011FC4:
    /* 12BC4 80011FC4 8D280004 */  lw         $t0, 0x4($t1)
    /* 12BC8 80011FC8 51000007 */  beql       $t0, $zero, .L80011FE8
    /* 12BCC 80011FCC AD300004 */   sw        $s0, 0x4($t1)
    /* 12BD0 80011FD0 AD300004 */  sw         $s0, 0x4($t1)
    /* 12BD4 80011FD4 AE080000 */  sw         $t0, 0x0($s0)
    /* 12BD8 80011FD8 AE000004 */  sw         $zero, 0x4($s0)
    /* 12BDC 80011FDC 10000004 */  b          .L80011FF0
    /* 12BE0 80011FE0 AD100004 */   sw        $s0, 0x4($t0)
    /* 12BE4 80011FE4 AD300004 */  sw         $s0, 0x4($t1)
  .L80011FE8:
    /* 12BE8 80011FE8 AE000000 */  sw         $zero, 0x0($s0)
    /* 12BEC 80011FEC AE000004 */  sw         $zero, 0x4($s0)
  .L80011FF0:
    /* 12BF0 80011FF0 8FAC0040 */  lw         $t4, 0x40($sp)
    /* 12BF4 80011FF4 3C0D8009 */  lui        $t5, %hi(D_8008C8CC)
    /* 12BF8 80011FF8 3C088009 */  lui        $t0, %hi(D_8008C8D0)
    /* 12BFC 80011FFC 00EC3823 */  subu       $a3, $a3, $t4
    /* 12C00 80012000 AE070008 */  sw         $a3, 0x8($s0)
    /* 12C04 80012004 8DADC8CC */  lw         $t5, %lo(D_8008C8CC)($t5)
    /* 12C08 80012008 2508C8D0 */  addiu      $t0, $t0, %lo(D_8008C8D0)
    /* 12C0C 8001200C 8E030010 */  lw         $v1, 0x10($s0)
    /* 12C10 80012010 AE0D000C */  sw         $t5, 0xC($s0)
    /* 12C14 80012014 8D020000 */  lw         $v0, 0x0($t0)
    /* 12C18 80012018 3C0F800B */  lui        $t7, %hi(D_800AB088)
    /* 12C1C 8001201C 3C19800B */  lui        $t9, %hi(D_800AB808)
    /* 12C20 80012020 00027080 */  sll        $t6, $v0, 2
    /* 12C24 80012024 01C27023 */  subu       $t6, $t6, $v0
    /* 12C28 80012028 000E70C0 */  sll        $t6, $t6, 3
    /* 12C2C 8001202C 2739B808 */  addiu      $t9, $t9, %lo(D_800AB808)
    /* 12C30 80012030 25EFB088 */  addiu      $t7, $t7, %lo(D_800AB088)
    /* 12C34 80012034 24180800 */  addiu      $t8, $zero, 0x800
    /* 12C38 80012038 244B0001 */  addiu      $t3, $v0, 0x1
    /* 12C3C 8001203C AD0B0000 */  sw         $t3, 0x0($t0)
    /* 12C40 80012040 AFB80014 */  sw         $t8, 0x14($sp)
    /* 12C44 80012044 01CF2021 */  addu       $a0, $t6, $t7
    /* 12C48 80012048 AFB90018 */  sw         $t9, 0x18($sp)
    /* 12C4C 8001204C 24050001 */  addiu      $a1, $zero, 0x1
    /* 12C50 80012050 00003025 */  or         $a2, $zero, $zero
    /* 12C54 80012054 AFA30044 */  sw         $v1, 0x44($sp)
    /* 12C58 80012058 0C01F7F8 */  jal        osEPiStartDma
    /* 12C5C 8001205C AFA30010 */   sw        $v1, 0x10($sp)
    /* 12C60 80012060 0C01F7A0 */  jal        osVirtualToPhysical
    /* 12C64 80012064 8FA40044 */   lw        $a0, 0x44($sp)
    /* 12C68 80012068 8FAC0040 */  lw         $t4, 0x40($sp)
    /* 12C6C 8001206C 004C1021 */  addu       $v0, $v0, $t4
  .L80012070:
    /* 12C70 80012070 8FBF002C */  lw         $ra, 0x2C($sp)
  .L80012074:
    /* 12C74 80012074 8FB00028 */  lw         $s0, 0x28($sp)
    /* 12C78 80012078 27BD0050 */  addiu      $sp, $sp, 0x50
    /* 12C7C 8001207C 03E00008 */  jr         $ra
    /* 12C80 80012080 00000000 */   nop
endlabel amDmaCallback

/* DKR 79% (__amDmaNew). */
glabel amDmaNew
    /* 12C84 80012084 3C03800B */  lui        $v1, %hi(D_800AAA28)
    /* 12C88 80012088 2463AA28 */  addiu      $v1, $v1, %lo(D_800AAA28)
    /* 12C8C 8001208C 906E0000 */  lbu        $t6, 0x0($v1)
    /* 12C90 80012090 3C028001 */  lui        $v0, %hi(amDmaCallback)
    /* 12C94 80012094 3C0F800B */  lui        $t7, %hi(D_800AAA38)
    /* 12C98 80012098 15C00006 */  bnez       $t6, .L800120B4
    /* 12C9C 8001209C 24421EC8 */   addiu     $v0, $v0, %lo(amDmaCallback)
    /* 12CA0 800120A0 25EFAA38 */  addiu      $t7, $t7, %lo(D_800AAA38)
    /* 12CA4 800120A4 24180001 */  addiu      $t8, $zero, 0x1
    /* 12CA8 800120A8 AC600004 */  sw         $zero, 0x4($v1)
    /* 12CAC 800120AC AC6F0008 */  sw         $t7, 0x8($v1)
    /* 12CB0 800120B0 A0780000 */  sb         $t8, 0x0($v1)
  .L800120B4:
    /* 12CB4 800120B4 AC830000 */  sw         $v1, 0x0($a0)
    /* 12CB8 800120B8 03E00008 */  jr         $ra
    /* 12CBC 800120BC 00000000 */   nop
endlabel amDmaNew

/* DKR 78% (__clearAudioDMA). */
glabel amClearDma
    /* 12CC0 800120C0 27BDFFB8 */  addiu      $sp, $sp, -0x48
    /* 12CC4 800120C4 AFB40028 */  sw         $s4, 0x28($sp)
    /* 12CC8 800120C8 3C148009 */  lui        $s4, %hi(D_8008C8D0)
    /* 12CCC 800120CC 2694C8D0 */  addiu      $s4, $s4, %lo(D_8008C8D0)
    /* 12CD0 800120D0 AFBF002C */  sw         $ra, 0x2C($sp)
    /* 12CD4 800120D4 AFB30024 */  sw         $s3, 0x24($sp)
    /* 12CD8 800120D8 AFB20020 */  sw         $s2, 0x20($sp)
    /* 12CDC 800120DC AFB1001C */  sw         $s1, 0x1C($sp)
    /* 12CE0 800120E0 AFB00018 */  sw         $s0, 0x18($sp)
    /* 12CE4 800120E4 8E8E0000 */  lw         $t6, 0x0($s4)
    /* 12CE8 800120E8 AFA00040 */  sw         $zero, 0x40($sp)
    /* 12CEC 800120EC 00008025 */  or         $s0, $zero, $zero
    /* 12CF0 800120F0 11C0000C */  beqz       $t6, .L80012124
    /* 12CF4 800120F4 27B20040 */   addiu     $s2, $sp, 0x40
    /* 12CF8 800120F8 3C11800B */  lui        $s1, %hi(D_800AB808)
    /* 12CFC 800120FC 2631B808 */  addiu      $s1, $s1, %lo(D_800AB808)
    /* 12D00 80012100 02202025 */  or         $a0, $s1, $zero
  .L80012104:
    /* 12D04 80012104 02402825 */  or         $a1, $s2, $zero
    /* 12D08 80012108 0C01F4C0 */  jal        osRecvMesg
    /* 12D0C 8001210C 00003025 */   or        $a2, $zero, $zero
    /* 12D10 80012110 8E8F0000 */  lw         $t7, 0x0($s4)
    /* 12D14 80012114 26100001 */  addiu      $s0, $s0, 0x1
    /* 12D18 80012118 020F082B */  sltu       $at, $s0, $t7
    /* 12D1C 8001211C 5420FFF9 */  bnel       $at, $zero, .L80012104
    /* 12D20 80012120 02202025 */   or        $a0, $s1, $zero
  .L80012124:
    /* 12D24 80012124 3C12800B */  lui        $s2, %hi(D_800AAA28)
    /* 12D28 80012128 2652AA28 */  addiu      $s2, $s2, %lo(D_800AAA28)
    /* 12D2C 8001212C 8E500004 */  lw         $s0, 0x4($s2)
    /* 12D30 80012130 3C138009 */  lui        $s3, %hi(D_8008C8CC)
    /* 12D34 80012134 2673C8CC */  addiu      $s3, $s3, %lo(D_8008C8CC)
    /* 12D38 80012138 1200001A */  beqz       $s0, .L800121A4
    /* 12D3C 8001213C 00000000 */   nop
  .L80012140:
    /* 12D40 80012140 8E19000C */  lw         $t9, 0xC($s0)
    /* 12D44 80012144 8E780000 */  lw         $t8, 0x0($s3)
    /* 12D48 80012148 8E020000 */  lw         $v0, 0x0($s0)
    /* 12D4C 8001214C 27280001 */  addiu      $t0, $t9, 0x1
    /* 12D50 80012150 0118082B */  sltu       $at, $t0, $t8
    /* 12D54 80012154 10200011 */  beqz       $at, .L8001219C
    /* 12D58 80012158 00408825 */   or        $s1, $v0, $zero
    /* 12D5C 8001215C 8E490004 */  lw         $t1, 0x4($s2)
    /* 12D60 80012160 16090002 */  bne        $s0, $t1, .L8001216C
    /* 12D64 80012164 00000000 */   nop
    /* 12D68 80012168 AE420004 */  sw         $v0, 0x4($s2)
  .L8001216C:
    /* 12D6C 8001216C 0C018EA5 */  jal        alUnlink
    /* 12D70 80012170 02002025 */   or        $a0, $s0, $zero
    /* 12D74 80012174 8E450008 */  lw         $a1, 0x8($s2)
    /* 12D78 80012178 50A00006 */  beql       $a1, $zero, .L80012194
    /* 12D7C 8001217C AE500008 */   sw        $s0, 0x8($s2)
    /* 12D80 80012180 0C018E98 */  jal        alLink
    /* 12D84 80012184 02002025 */   or        $a0, $s0, $zero
    /* 12D88 80012188 10000004 */  b          .L8001219C
    /* 12D8C 8001218C 00000000 */   nop
    /* 12D90 80012190 AE500008 */  sw         $s0, 0x8($s2)
  .L80012194:
    /* 12D94 80012194 AE000000 */  sw         $zero, 0x0($s0)
    /* 12D98 80012198 AE000004 */  sw         $zero, 0x4($s0)
  .L8001219C:
    /* 12D9C 8001219C 1620FFE8 */  bnez       $s1, .L80012140
    /* 12DA0 800121A0 02208025 */   or        $s0, $s1, $zero
  .L800121A4:
    /* 12DA4 800121A4 3C138009 */  lui        $s3, %hi(D_8008C8CC)
    /* 12DA8 800121A8 2673C8CC */  addiu      $s3, $s3, %lo(D_8008C8CC)
    /* 12DAC 800121AC 8E6A0000 */  lw         $t2, 0x0($s3)
    /* 12DB0 800121B0 AE800000 */  sw         $zero, 0x0($s4)
    /* 12DB4 800121B4 254B0001 */  addiu      $t3, $t2, 0x1
    /* 12DB8 800121B8 AE6B0000 */  sw         $t3, 0x0($s3)
    /* 12DBC 800121BC 8FBF002C */  lw         $ra, 0x2C($sp)
    /* 12DC0 800121C0 8FB00018 */  lw         $s0, 0x18($sp)
    /* 12DC4 800121C4 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 12DC8 800121C8 8FB20020 */  lw         $s2, 0x20($sp)
    /* 12DCC 800121CC 8FB30024 */  lw         $s3, 0x24($sp)
    /* 12DD0 800121D0 8FB40028 */  lw         $s4, 0x28($sp)
    /* 12DD4 800121D4 03E00008 */  jr         $ra
    /* 12DD8 800121D8 27BD0048 */   addiu     $sp, $sp, 0x48
endlabel amClearDma

/* Once per frame: runs amseq and amsfx. */
glabel amControl
    /* 12DDC 800121DC 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 12DE0 800121E0 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 12DE4 800121E4 3C0E8009 */  lui        $t6, %hi(gDLL_amseq2)
    /* 12DE8 800121E8 8DCEC9A0 */  lw         $t6, %lo(gDLL_amseq2)($t6)
    /* 12DEC 800121EC 8DCF0000 */  lw         $t7, 0x0($t6)
    /* 12DF0 800121F0 8DF9004C */  lw         $t9, 0x4C($t7)
    /* 12DF4 800121F4 0320F809 */  jalr       $t9
    /* 12DF8 800121F8 00000000 */   nop
    /* 12DFC 800121FC 3C188009 */  lui        $t8, %hi(gDLL_amsfx)
    /* 12E00 80012200 8F18C9A4 */  lw         $t8, %lo(gDLL_amsfx)($t8)
    /* 12E04 80012204 8F080000 */  lw         $t0, 0x0($t8)
    /* 12E08 80012208 8D190004 */  lw         $t9, 0x4($t0)
    /* 12E0C 8001220C 0320F809 */  jalr       $t9
    /* 12E10 80012210 00000000 */   nop
    /* 12E14 80012214 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 12E18 80012218 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 12E1C 8001221C 03E00008 */  jr         $ra
    /* 12E20 80012220 00000000 */   nop
endlabel amControl

/* empty; called by gameInit */
glabel amEmpty2224
    /* 12E24 80012224 AFA40000 */  sw         $a0, 0x0($sp)
    /* 12E28 80012228 03E00008 */  jr         $ra
    /* 12E2C 8001222C 00000000 */   nop
endlabel amEmpty2224

/* Off stores and stops the four music players, on starts them again. */
glabel amSetMusicOn
    /* 12E30 80012230 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 12E34 80012234 AFA40028 */  sw         $a0, 0x28($sp)
    /* 12E38 80012238 308E00FF */  andi       $t6, $a0, 0xFF
    /* 12E3C 8001223C 3C028009 */  lui        $v0, %hi(D_8008C8D4)
    /* 12E40 80012240 2442C8D4 */  addiu      $v0, $v0, %lo(D_8008C8D4)
    /* 12E44 80012244 01C02025 */  or         $a0, $t6, $zero
    /* 12E48 80012248 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 12E4C 8001224C AFB20020 */  sw         $s2, 0x20($sp)
    /* 12E50 80012250 AFB1001C */  sw         $s1, 0x1C($sp)
    /* 12E54 80012254 AFB00018 */  sw         $s0, 0x18($sp)
    /* 12E58 80012258 904F0000 */  lbu        $t7, 0x0($v0)
    /* 12E5C 8001225C 309800FF */  andi       $t8, $a0, 0xFF
    /* 12E60 80012260 51E40034 */  beql       $t7, $a0, .L80012334
    /* 12E64 80012264 8FBF0024 */   lw        $ra, 0x24($sp)
    /* 12E68 80012268 13000017 */  beqz       $t8, .L800122C8
    /* 12E6C 8001226C A0440000 */   sb        $a0, 0x0($v0)
    /* 12E70 80012270 3C128009 */  lui        $s2, %hi(D_8008C8DC)
    /* 12E74 80012274 3C118009 */  lui        $s1, %hi(gDLL_amseq)
    /* 12E78 80012278 2631C99C */  addiu      $s1, $s1, %lo(gDLL_amseq)
    /* 12E7C 8001227C 2652C8DC */  addiu      $s2, $s2, %lo(D_8008C8DC)
    /* 12E80 80012280 00008025 */  or         $s0, $zero, $zero
  .L80012284:
    /* 12E84 80012284 0250C821 */  addu       $t9, $s2, $s0
    /* 12E88 80012288 93250000 */  lbu        $a1, 0x0($t9)
    /* 12E8C 8001228C 50A00008 */  beql       $a1, $zero, .L800122B0
    /* 12E90 80012290 26100001 */   addiu     $s0, $s0, 0x1
    /* 12E94 80012294 8E280000 */  lw         $t0, 0x0($s1)
    /* 12E98 80012298 320400FF */  andi       $a0, $s0, 0xFF
    /* 12E9C 8001229C 8D090000 */  lw         $t1, 0x0($t0)
    /* 12EA0 800122A0 8D390014 */  lw         $t9, 0x14($t1)
    /* 12EA4 800122A4 0320F809 */  jalr       $t9
    /* 12EA8 800122A8 00000000 */   nop
    /* 12EAC 800122AC 26100001 */  addiu      $s0, $s0, 0x1
  .L800122B0:
    /* 12EB0 800122B0 320A00FF */  andi       $t2, $s0, 0xFF
    /* 12EB4 800122B4 29410004 */  slti       $at, $t2, 0x4
    /* 12EB8 800122B8 1420FFF2 */  bnez       $at, .L80012284
    /* 12EBC 800122BC 01408025 */   or        $s0, $t2, $zero
    /* 12EC0 800122C0 1000001C */  b          .L80012334
    /* 12EC4 800122C4 8FBF0024 */   lw        $ra, 0x24($sp)
  .L800122C8:
    /* 12EC8 800122C8 3C128009 */  lui        $s2, %hi(D_8008C8DC)
    /* 12ECC 800122CC 3C118009 */  lui        $s1, %hi(gDLL_amseq)
    /* 12ED0 800122D0 2631C99C */  addiu      $s1, $s1, %lo(gDLL_amseq)
    /* 12ED4 800122D4 2652C8DC */  addiu      $s2, $s2, %lo(D_8008C8DC)
    /* 12ED8 800122D8 00008025 */  or         $s0, $zero, $zero
  .L800122DC:
    /* 12EDC 800122DC 8E2B0000 */  lw         $t3, 0x0($s1)
    /* 12EE0 800122E0 320400FF */  andi       $a0, $s0, 0xFF
    /* 12EE4 800122E4 8D6C0000 */  lw         $t4, 0x0($t3)
    /* 12EE8 800122E8 8D990020 */  lw         $t9, 0x20($t4)
    /* 12EEC 800122EC 0320F809 */  jalr       $t9
    /* 12EF0 800122F0 00000000 */   nop
    /* 12EF4 800122F4 02506821 */  addu       $t5, $s2, $s0
    /* 12EF8 800122F8 A1A20000 */  sb         $v0, 0x0($t5)
    /* 12EFC 800122FC 8E2E0000 */  lw         $t6, 0x0($s1)
    /* 12F00 80012300 320400FF */  andi       $a0, $s0, 0xFF
    /* 12F04 80012304 8DCF0000 */  lw         $t7, 0x0($t6)
    /* 12F08 80012308 8DF9001C */  lw         $t9, 0x1C($t7)
    /* 12F0C 8001230C 0320F809 */  jalr       $t9
    /* 12F10 80012310 00000000 */   nop
    /* 12F14 80012314 26100001 */  addiu      $s0, $s0, 0x1
    /* 12F18 80012318 321800FF */  andi       $t8, $s0, 0xFF
    /* 12F1C 8001231C 2B010004 */  slti       $at, $t8, 0x4
    /* 12F20 80012320 1420FFEE */  bnez       $at, .L800122DC
    /* 12F24 80012324 03008025 */   or        $s0, $t8, $zero
    /* 12F28 80012328 0C019A15 */  jal        sndpStopAll
    /* 12F2C 8001232C 00000000 */   nop
    /* 12F30 80012330 8FBF0024 */  lw         $ra, 0x24($sp)
  .L80012334:
    /* 12F34 80012334 8FB00018 */  lw         $s0, 0x18($sp)
    /* 12F38 80012338 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 12F3C 8001233C 8FB20020 */  lw         $s2, 0x20($sp)
    /* 12F40 80012340 03E00008 */  jr         $ra
    /* 12F44 80012344 27BD0028 */   addiu     $sp, $sp, 0x28
endlabel amSetMusicOn

/* returns the flag that music may play */
glabel amMusicIsOn
    /* 12F48 80012348 3C028009 */  lui        $v0, %hi(D_8008C8D4)
    /* 12F4C 8001234C 9042C8D4 */  lbu        $v0, %lo(D_8008C8D4)($v0)
    /* 12F50 80012350 03E00008 */  jr         $ra
    /* 12F54 80012354 00000000 */   nop
endlabel amMusicIsOn

/* calls 16 sequence player functions with zeros; never called, only links them in */
glabel amLinkUnused
    /* 12F58 80012358 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 12F5C 8001235C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 12F60 80012360 00002025 */  or         $a0, $zero, $zero
    /* 12F64 80012364 0C019AB1 */  jal        alBnkfNew
    /* 12F68 80012368 00002825 */   or        $a1, $zero, $zero
    /* 12F6C 8001236C 00002025 */  or         $a0, $zero, $zero
    /* 12F70 80012370 0C019A98 */  jal        alSeqFileNew
    /* 12F74 80012374 00002825 */   or        $a1, $zero, $zero
    /* 12F78 80012378 0C019BB0 */  jal        n_alSeqpDelete
    /* 12F7C 8001237C 00002025 */   or        $a0, $zero, $zero
    /* 12F80 80012380 0C019BBC */  jal        n_alSeqpPlay
    /* 12F84 80012384 00002025 */   or        $a0, $zero, $zero
    /* 12F88 80012388 0C019BD0 */  jal        n_alSeqpStop
    /* 12F8C 8001238C 00002025 */   or        $a0, $zero, $zero
    /* 12F90 80012390 00002025 */  or         $a0, $zero, $zero
    /* 12F94 80012394 0C019BE4 */  jal        n_alSeqpSetBank
    /* 12F98 80012398 00002825 */   or        $a1, $zero, $zero
    /* 12F9C 8001239C 00002025 */  or         $a0, $zero, $zero
    /* 12FA0 800123A0 0C019BF8 */  jal        n_alSeqpSetSeq
    /* 12FA4 800123A4 00002825 */   or        $a1, $zero, $zero
    /* 12FA8 800123A8 00002025 */  or         $a0, $zero, $zero
    /* 12FAC 800123AC 0C019C0C */  jal        n_alSeqpSetVol
    /* 12FB0 800123B0 00002825 */   or        $a1, $zero, $zero
    /* 12FB4 800123B4 0C019C20 */  jal        n_alSeqpGetTempo
    /* 12FB8 800123B8 00002025 */   or        $a0, $zero, $zero
    /* 12FBC 800123BC 00002025 */  or         $a0, $zero, $zero
    /* 12FC0 800123C0 0C019C34 */  jal        n_alSeqpSetTempo
    /* 12FC4 800123C4 00002825 */   or        $a1, $zero, $zero
    /* 12FC8 800123C8 0C019C58 */  jal        n_alSeqpGetState
    /* 12FCC 800123CC 00002025 */   or        $a0, $zero, $zero
    /* 12FD0 800123D0 00002025 */  or         $a0, $zero, $zero
    /* 12FD4 800123D4 0C019C60 */  jal        n_alSeqpGetChlPan
    /* 12FD8 800123D8 00002825 */   or        $a1, $zero, $zero
    /* 12FDC 800123DC 00002025 */  or         $a0, $zero, $zero
    /* 12FE0 800123E0 00002825 */  or         $a1, $zero, $zero
    /* 12FE4 800123E4 0C019C6C */  jal        n_alSeqpSetChlPan
    /* 12FE8 800123E8 00003025 */   or        $a2, $zero, $zero
    /* 12FEC 800123EC 00002025 */  or         $a0, $zero, $zero
    /* 12FF0 800123F0 0C019CA0 */  jal        n_alSeqpGetChlVol
    /* 12FF4 800123F4 00002825 */   or        $a1, $zero, $zero
    /* 12FF8 800123F8 00002025 */  or         $a0, $zero, $zero
    /* 12FFC 800123FC 00002825 */  or         $a1, $zero, $zero
    /* 13000 80012400 0C019CAC */  jal        n_alSeqpSetChlVol
    /* 13004 80012404 00003025 */   or        $a2, $zero, $zero
    /* 13008 80012408 00002025 */  or         $a0, $zero, $zero
    /* 1300C 8001240C 0C019CC8 */  jal        n_alSeqpGetChlFXMix
    /* 13010 80012410 00002825 */   or        $a1, $zero, $zero
    /* 13014 80012414 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 13018 80012418 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 1301C 8001241C 03E00008 */  jr         $ra
    /* 13020 80012420 00000000 */   nop
endlabel amLinkUnused
    /* 13024 80012424 00000000 */  nop
    /* 13028 80012428 00000000 */  nop
    /* 1302C 8001242C 00000000 */  nop
