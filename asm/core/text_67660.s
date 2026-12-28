.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* libultra audio: turns the offsets of a sequence file into addresses. */
glabel alSeqFileNew
    /* 67660 80066A60 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 67664 80066A64 AFA50004 */  sw         $a1, 0x4($sp)
    /* 67668 80066A68 AFA00000 */  sw         $zero, 0x0($sp)
    /* 6766C 80066A6C 848E0002 */  lh         $t6, 0x2($a0)
    /* 67670 80066A70 19C00010 */  blez       $t6, .L80066AB4
    /* 67674 80066A74 00000000 */   nop
  .L80066A78:
    /* 67678 80066A78 8FAF0000 */  lw         $t7, 0x0($sp)
    /* 6767C 80066A7C 8FA90004 */  lw         $t1, 0x4($sp)
    /* 67680 80066A80 000FC0C0 */  sll        $t8, $t7, 3
    /* 67684 80066A84 0098C821 */  addu       $t9, $a0, $t8
    /* 67688 80066A88 8F280004 */  lw         $t0, 0x4($t9)
    /* 6768C 80066A8C 00985821 */  addu       $t3, $a0, $t8
    /* 67690 80066A90 01095021 */  addu       $t2, $t0, $t1
    /* 67694 80066A94 AD6A0004 */  sw         $t2, 0x4($t3)
    /* 67698 80066A98 8FAC0000 */  lw         $t4, 0x0($sp)
    /* 6769C 80066A9C 258D0001 */  addiu      $t5, $t4, 0x1
    /* 676A0 80066AA0 AFAD0000 */  sw         $t5, 0x0($sp)
    /* 676A4 80066AA4 848E0002 */  lh         $t6, 0x2($a0)
    /* 676A8 80066AA8 01AE082A */  slt        $at, $t5, $t6
    /* 676AC 80066AAC 1420FFF2 */  bnez       $at, .L80066A78
    /* 676B0 80066AB0 00000000 */   nop
  .L80066AB4:
    /* 676B4 80066AB4 10000001 */  b          .L80066ABC
    /* 676B8 80066AB8 00000000 */   nop
  .L80066ABC:
    /* 676BC 80066ABC 03E00008 */  jr         $ra
    /* 676C0 80066AC0 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel alSeqFileNew

/* libultra audio: turns the offsets of a bank file (magic 0x4231) into addresses. */
glabel alBnkfNew
    /* 676C4 80066AC4 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 676C8 80066AC8 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 676CC 80066ACC AFA40028 */  sw         $a0, 0x28($sp)
    /* 676D0 80066AD0 AFA5002C */  sw         $a1, 0x2C($sp)
    /* 676D4 80066AD4 8FAE0028 */  lw         $t6, 0x28($sp)
    /* 676D8 80066AD8 AFAE0024 */  sw         $t6, 0x24($sp)
    /* 676DC 80066ADC 8FAF002C */  lw         $t7, 0x2C($sp)
    /* 676E0 80066AE0 AFAF0020 */  sw         $t7, 0x20($sp)
    /* 676E4 80066AE4 8FB80028 */  lw         $t8, 0x28($sp)
    /* 676E8 80066AE8 24014231 */  addiu      $at, $zero, 0x4231
    /* 676EC 80066AEC 87190000 */  lh         $t9, 0x0($t8)
    /* 676F0 80066AF0 13210003 */  beq        $t9, $at, .L80066B00
    /* 676F4 80066AF4 00000000 */   nop
    /* 676F8 80066AF8 10000027 */  b          .L80066B98
    /* 676FC 80066AFC 00000000 */   nop
  .L80066B00:
    /* 67700 80066B00 8FA80028 */  lw         $t0, 0x28($sp)
    /* 67704 80066B04 AFA0001C */  sw         $zero, 0x1C($sp)
    /* 67708 80066B08 85090002 */  lh         $t1, 0x2($t0)
    /* 6770C 80066B0C 19200020 */  blez       $t1, .L80066B90
    /* 67710 80066B10 00000000 */   nop
  .L80066B14:
    /* 67714 80066B14 8FAB001C */  lw         $t3, 0x1C($sp)
    /* 67718 80066B18 8FAA0028 */  lw         $t2, 0x28($sp)
    /* 6771C 80066B1C 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 67720 80066B20 000B6080 */  sll        $t4, $t3, 2
    /* 67724 80066B24 014C6821 */  addu       $t5, $t2, $t4
    /* 67728 80066B28 8DAE0004 */  lw         $t6, 0x4($t5)
    /* 6772C 80066B2C 01CFC021 */  addu       $t8, $t6, $t7
    /* 67730 80066B30 ADB80004 */  sw         $t8, 0x4($t5)
    /* 67734 80066B34 8FA8001C */  lw         $t0, 0x1C($sp)
    /* 67738 80066B38 8FB90028 */  lw         $t9, 0x28($sp)
    /* 6773C 80066B3C 00084880 */  sll        $t1, $t0, 2
    /* 67740 80066B40 03295821 */  addu       $t3, $t9, $t1
    /* 67744 80066B44 8D6A0004 */  lw         $t2, 0x4($t3)
    /* 67748 80066B48 11400009 */  beqz       $t2, .L80066B70
    /* 6774C 80066B4C 00000000 */   nop
    /* 67750 80066B50 8FAE001C */  lw         $t6, 0x1C($sp)
    /* 67754 80066B54 8FAC0028 */  lw         $t4, 0x28($sp)
    /* 67758 80066B58 8FA50024 */  lw         $a1, 0x24($sp)
    /* 6775C 80066B5C 000E7880 */  sll        $t7, $t6, 2
    /* 67760 80066B60 018FC021 */  addu       $t8, $t4, $t7
    /* 67764 80066B64 8F040004 */  lw         $a0, 0x4($t8)
    /* 67768 80066B68 0C019AEA */  jal        _bnkfPatchBank
    /* 6776C 80066B6C 8FA60020 */   lw        $a2, 0x20($sp)
  .L80066B70:
    /* 67770 80066B70 8FAD001C */  lw         $t5, 0x1C($sp)
    /* 67774 80066B74 8FB90028 */  lw         $t9, 0x28($sp)
    /* 67778 80066B78 25A80001 */  addiu      $t0, $t5, 0x1
    /* 6777C 80066B7C AFA8001C */  sw         $t0, 0x1C($sp)
    /* 67780 80066B80 87290002 */  lh         $t1, 0x2($t9)
    /* 67784 80066B84 0109082A */  slt        $at, $t0, $t1
    /* 67788 80066B88 1420FFE2 */  bnez       $at, .L80066B14
    /* 6778C 80066B8C 00000000 */   nop
  .L80066B90:
    /* 67790 80066B90 10000001 */  b          .L80066B98
    /* 67794 80066B94 00000000 */   nop
  .L80066B98:
    /* 67798 80066B98 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 6779C 80066B9C 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 677A0 80066BA0 03E00008 */  jr         $ra
    /* 677A4 80066BA4 00000000 */   nop
endlabel alBnkfNew

/* libultra audio: part of alBnkfNew. */
glabel _bnkfPatchBank
    /* 677A8 80066BA8 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 677AC 80066BAC AFBF0014 */  sw         $ra, 0x14($sp)
    /* 677B0 80066BB0 AFA40020 */  sw         $a0, 0x20($sp)
    /* 677B4 80066BB4 AFA50024 */  sw         $a1, 0x24($sp)
    /* 677B8 80066BB8 AFA60028 */  sw         $a2, 0x28($sp)
    /* 677BC 80066BBC 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 677C0 80066BC0 91CF0002 */  lbu        $t7, 0x2($t6)
    /* 677C4 80066BC4 11E00003 */  beqz       $t7, .L80066BD4
    /* 677C8 80066BC8 00000000 */   nop
    /* 677CC 80066BCC 10000038 */  b          .L80066CB0
    /* 677D0 80066BD0 00000000 */   nop
  .L80066BD4:
    /* 677D4 80066BD4 8FB90020 */  lw         $t9, 0x20($sp)
    /* 677D8 80066BD8 24180001 */  addiu      $t8, $zero, 0x1
    /* 677DC 80066BDC A3380002 */  sb         $t8, 0x2($t9)
    /* 677E0 80066BE0 8FA80020 */  lw         $t0, 0x20($sp)
    /* 677E4 80066BE4 8D090008 */  lw         $t1, 0x8($t0)
    /* 677E8 80066BE8 1120000B */  beqz       $t1, .L80066C18
    /* 677EC 80066BEC 00000000 */   nop
    /* 677F0 80066BF0 8FAA0020 */  lw         $t2, 0x20($sp)
    /* 677F4 80066BF4 8FAC0024 */  lw         $t4, 0x24($sp)
    /* 677F8 80066BF8 8D4B0008 */  lw         $t3, 0x8($t2)
    /* 677FC 80066BFC 016C6821 */  addu       $t5, $t3, $t4
    /* 67800 80066C00 AD4D0008 */  sw         $t5, 0x8($t2)
    /* 67804 80066C04 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 67808 80066C08 8FA50024 */  lw         $a1, 0x24($sp)
    /* 6780C 80066C0C 8FA60028 */  lw         $a2, 0x28($sp)
    /* 67810 80066C10 0C019B30 */  jal        _bnkfPatchInst
    /* 67814 80066C14 8DC40008 */   lw        $a0, 0x8($t6)
  .L80066C18:
    /* 67818 80066C18 8FAF0020 */  lw         $t7, 0x20($sp)
    /* 6781C 80066C1C AFA0001C */  sw         $zero, 0x1C($sp)
    /* 67820 80066C20 85F80000 */  lh         $t8, 0x0($t7)
    /* 67824 80066C24 1B000020 */  blez       $t8, .L80066CA8
    /* 67828 80066C28 00000000 */   nop
  .L80066C2C:
    /* 6782C 80066C2C 8FA8001C */  lw         $t0, 0x1C($sp)
    /* 67830 80066C30 8FB90020 */  lw         $t9, 0x20($sp)
    /* 67834 80066C34 8FAD0024 */  lw         $t5, 0x24($sp)
    /* 67838 80066C38 00084880 */  sll        $t1, $t0, 2
    /* 6783C 80066C3C 03295821 */  addu       $t3, $t9, $t1
    /* 67840 80066C40 8D6C000C */  lw         $t4, 0xC($t3)
    /* 67844 80066C44 018D5021 */  addu       $t2, $t4, $t5
    /* 67848 80066C48 AD6A000C */  sw         $t2, 0xC($t3)
    /* 6784C 80066C4C 8FAF001C */  lw         $t7, 0x1C($sp)
    /* 67850 80066C50 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 67854 80066C54 000FC080 */  sll        $t8, $t7, 2
    /* 67858 80066C58 01D84021 */  addu       $t0, $t6, $t8
    /* 6785C 80066C5C 8D19000C */  lw         $t9, 0xC($t0)
    /* 67860 80066C60 13200009 */  beqz       $t9, .L80066C88
    /* 67864 80066C64 00000000 */   nop
    /* 67868 80066C68 8FAC001C */  lw         $t4, 0x1C($sp)
    /* 6786C 80066C6C 8FA90020 */  lw         $t1, 0x20($sp)
    /* 67870 80066C70 8FA50024 */  lw         $a1, 0x24($sp)
    /* 67874 80066C74 000C6880 */  sll        $t5, $t4, 2
    /* 67878 80066C78 012D5021 */  addu       $t2, $t1, $t5
    /* 6787C 80066C7C 8D44000C */  lw         $a0, 0xC($t2)
    /* 67880 80066C80 0C019B30 */  jal        _bnkfPatchInst
    /* 67884 80066C84 8FA60028 */   lw        $a2, 0x28($sp)
  .L80066C88:
    /* 67888 80066C88 8FAB001C */  lw         $t3, 0x1C($sp)
    /* 6788C 80066C8C 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 67890 80066C90 256F0001 */  addiu      $t7, $t3, 0x1
    /* 67894 80066C94 AFAF001C */  sw         $t7, 0x1C($sp)
    /* 67898 80066C98 85D80000 */  lh         $t8, 0x0($t6)
    /* 6789C 80066C9C 01F8082A */  slt        $at, $t7, $t8
    /* 678A0 80066CA0 1420FFE2 */  bnez       $at, .L80066C2C
    /* 678A4 80066CA4 00000000 */   nop
  .L80066CA8:
    /* 678A8 80066CA8 10000001 */  b          .L80066CB0
    /* 678AC 80066CAC 00000000 */   nop
  .L80066CB0:
    /* 678B0 80066CB0 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 678B4 80066CB4 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 678B8 80066CB8 03E00008 */  jr         $ra
    /* 678BC 80066CBC 00000000 */   nop
endlabel _bnkfPatchBank

/* libultra audio: part of alBnkfNew. */
glabel _bnkfPatchInst
    /* 678C0 80066CC0 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 678C4 80066CC4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 678C8 80066CC8 AFA40020 */  sw         $a0, 0x20($sp)
    /* 678CC 80066CCC AFA50024 */  sw         $a1, 0x24($sp)
    /* 678D0 80066CD0 AFA60028 */  sw         $a2, 0x28($sp)
    /* 678D4 80066CD4 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 678D8 80066CD8 91CF0003 */  lbu        $t7, 0x3($t6)
    /* 678DC 80066CDC 11E00003 */  beqz       $t7, .L80066CEC
    /* 678E0 80066CE0 00000000 */   nop
    /* 678E4 80066CE4 10000023 */  b          .L80066D74
    /* 678E8 80066CE8 00000000 */   nop
  .L80066CEC:
    /* 678EC 80066CEC 8FB90020 */  lw         $t9, 0x20($sp)
    /* 678F0 80066CF0 24180001 */  addiu      $t8, $zero, 0x1
    /* 678F4 80066CF4 A3380003 */  sb         $t8, 0x3($t9)
    /* 678F8 80066CF8 8FA80020 */  lw         $t0, 0x20($sp)
    /* 678FC 80066CFC AFA0001C */  sw         $zero, 0x1C($sp)
    /* 67900 80066D00 8509000E */  lh         $t1, 0xE($t0)
    /* 67904 80066D04 19200019 */  blez       $t1, .L80066D6C
    /* 67908 80066D08 00000000 */   nop
  .L80066D0C:
    /* 6790C 80066D0C 8FAB001C */  lw         $t3, 0x1C($sp)
    /* 67910 80066D10 8FAA0020 */  lw         $t2, 0x20($sp)
    /* 67914 80066D14 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 67918 80066D18 000B6080 */  sll        $t4, $t3, 2
    /* 6791C 80066D1C 014C6821 */  addu       $t5, $t2, $t4
    /* 67920 80066D20 8DAE0010 */  lw         $t6, 0x10($t5)
    /* 67924 80066D24 01CFC021 */  addu       $t8, $t6, $t7
    /* 67928 80066D28 ADB80010 */  sw         $t8, 0x10($t5)
    /* 6792C 80066D2C 8FA8001C */  lw         $t0, 0x1C($sp)
    /* 67930 80066D30 8FB90020 */  lw         $t9, 0x20($sp)
    /* 67934 80066D34 8FA50024 */  lw         $a1, 0x24($sp)
    /* 67938 80066D38 00084880 */  sll        $t1, $t0, 2
    /* 6793C 80066D3C 03295821 */  addu       $t3, $t9, $t1
    /* 67940 80066D40 8D640010 */  lw         $a0, 0x10($t3)
    /* 67944 80066D44 0C019B61 */  jal        _bnkfPatchSound
    /* 67948 80066D48 8FA60028 */   lw        $a2, 0x28($sp)
    /* 6794C 80066D4C 8FAA001C */  lw         $t2, 0x1C($sp)
    /* 67950 80066D50 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 67954 80066D54 254C0001 */  addiu      $t4, $t2, 0x1
    /* 67958 80066D58 AFAC001C */  sw         $t4, 0x1C($sp)
    /* 6795C 80066D5C 85CF000E */  lh         $t7, 0xE($t6)
    /* 67960 80066D60 018F082A */  slt        $at, $t4, $t7
    /* 67964 80066D64 1420FFE9 */  bnez       $at, .L80066D0C
    /* 67968 80066D68 00000000 */   nop
  .L80066D6C:
    /* 6796C 80066D6C 10000001 */  b          .L80066D74
    /* 67970 80066D70 00000000 */   nop
  .L80066D74:
    /* 67974 80066D74 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 67978 80066D78 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 6797C 80066D7C 03E00008 */  jr         $ra
    /* 67980 80066D80 00000000 */   nop
endlabel _bnkfPatchInst

/* libultra audio: part of alBnkfNew. */
glabel _bnkfPatchSound
    /* 67984 80066D84 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 67988 80066D88 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 6798C 80066D8C AFA40018 */  sw         $a0, 0x18($sp)
    /* 67990 80066D90 AFA5001C */  sw         $a1, 0x1C($sp)
    /* 67994 80066D94 AFA60020 */  sw         $a2, 0x20($sp)
    /* 67998 80066D98 8FAE0018 */  lw         $t6, 0x18($sp)
    /* 6799C 80066D9C 91CF000E */  lbu        $t7, 0xE($t6)
    /* 679A0 80066DA0 11E00003 */  beqz       $t7, .L80066DB0
    /* 679A4 80066DA4 00000000 */   nop
    /* 679A8 80066DA8 1000001A */  b          .L80066E14
    /* 679AC 80066DAC 00000000 */   nop
  .L80066DB0:
    /* 679B0 80066DB0 8FB90018 */  lw         $t9, 0x18($sp)
    /* 679B4 80066DB4 24180001 */  addiu      $t8, $zero, 0x1
    /* 679B8 80066DB8 A338000E */  sb         $t8, 0xE($t9)
    /* 679BC 80066DBC 8FA80018 */  lw         $t0, 0x18($sp)
    /* 679C0 80066DC0 8FAA001C */  lw         $t2, 0x1C($sp)
    /* 679C4 80066DC4 8D090000 */  lw         $t1, 0x0($t0)
    /* 679C8 80066DC8 012A5821 */  addu       $t3, $t1, $t2
    /* 679CC 80066DCC AD0B0000 */  sw         $t3, 0x0($t0)
    /* 679D0 80066DD0 8FAC0018 */  lw         $t4, 0x18($sp)
    /* 679D4 80066DD4 8FAE001C */  lw         $t6, 0x1C($sp)
    /* 679D8 80066DD8 8D8D0004 */  lw         $t5, 0x4($t4)
    /* 679DC 80066DDC 01AE7821 */  addu       $t7, $t5, $t6
    /* 679E0 80066DE0 AD8F0004 */  sw         $t7, 0x4($t4)
    /* 679E4 80066DE4 8FB80018 */  lw         $t8, 0x18($sp)
    /* 679E8 80066DE8 8FA9001C */  lw         $t1, 0x1C($sp)
    /* 679EC 80066DEC 8F190008 */  lw         $t9, 0x8($t8)
    /* 679F0 80066DF0 03295021 */  addu       $t2, $t9, $t1
    /* 679F4 80066DF4 AF0A0008 */  sw         $t2, 0x8($t8)
    /* 679F8 80066DF8 8FAB0018 */  lw         $t3, 0x18($sp)
    /* 679FC 80066DFC 8FA5001C */  lw         $a1, 0x1C($sp)
    /* 67A00 80066E00 8FA60020 */  lw         $a2, 0x20($sp)
    /* 67A04 80066E04 0C019B89 */  jal        _bnkfPatchWaveTable
    /* 67A08 80066E08 8D640008 */   lw        $a0, 0x8($t3)
    /* 67A0C 80066E0C 10000001 */  b          .L80066E14
    /* 67A10 80066E10 00000000 */   nop
  .L80066E14:
    /* 67A14 80066E14 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 67A18 80066E18 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 67A1C 80066E1C 03E00008 */  jr         $ra
    /* 67A20 80066E20 00000000 */   nop
endlabel _bnkfPatchSound

/* libultra audio: part of alBnkfNew. */
glabel _bnkfPatchWaveTable
    /* 67A24 80066E24 908E0009 */  lbu        $t6, 0x9($a0)
    /* 67A28 80066E28 11C00003 */  beqz       $t6, .L80066E38
    /* 67A2C 80066E2C 00000000 */   nop
    /* 67A30 80066E30 03E00008 */  jr         $ra
    /* 67A34 80066E34 00000000 */   nop
  .L80066E38:
    /* 67A38 80066E38 240F0001 */  addiu      $t7, $zero, 0x1
    /* 67A3C 80066E3C A08F0009 */  sb         $t7, 0x9($a0)
    /* 67A40 80066E40 8C980000 */  lw         $t8, 0x0($a0)
    /* 67A44 80066E44 0306C821 */  addu       $t9, $t8, $a2
    /* 67A48 80066E48 AC990000 */  sw         $t9, 0x0($a0)
    /* 67A4C 80066E4C 90880008 */  lbu        $t0, 0x8($a0)
    /* 67A50 80066E50 1500000C */  bnez       $t0, .L80066E84
    /* 67A54 80066E54 00000000 */   nop
    /* 67A58 80066E58 8C890010 */  lw         $t1, 0x10($a0)
    /* 67A5C 80066E5C 01255021 */  addu       $t2, $t1, $a1
    /* 67A60 80066E60 AC8A0010 */  sw         $t2, 0x10($a0)
    /* 67A64 80066E64 8C8B000C */  lw         $t3, 0xC($a0)
    /* 67A68 80066E68 11600004 */  beqz       $t3, .L80066E7C
    /* 67A6C 80066E6C 00000000 */   nop
    /* 67A70 80066E70 8C8C000C */  lw         $t4, 0xC($a0)
    /* 67A74 80066E74 01856821 */  addu       $t5, $t4, $a1
    /* 67A78 80066E78 AC8D000C */  sw         $t5, 0xC($a0)
  .L80066E7C:
    /* 67A7C 80066E7C 1000000B */  b          .L80066EAC
    /* 67A80 80066E80 00000000 */   nop
  .L80066E84:
    /* 67A84 80066E84 908E0008 */  lbu        $t6, 0x8($a0)
    /* 67A88 80066E88 24010001 */  addiu      $at, $zero, 0x1
    /* 67A8C 80066E8C 15C10007 */  bne        $t6, $at, .L80066EAC
    /* 67A90 80066E90 00000000 */   nop
    /* 67A94 80066E94 8C8F000C */  lw         $t7, 0xC($a0)
    /* 67A98 80066E98 11E00004 */  beqz       $t7, .L80066EAC
    /* 67A9C 80066E9C 00000000 */   nop
    /* 67AA0 80066EA0 8C98000C */  lw         $t8, 0xC($a0)
    /* 67AA4 80066EA4 0305C821 */  addu       $t9, $t8, $a1
    /* 67AA8 80066EA8 AC99000C */  sw         $t9, 0xC($a0)
  .L80066EAC:
    /* 67AAC 80066EAC 03E00008 */  jr         $ra
    /* 67AB0 80066EB0 00000000 */   nop
    /* 67AB4 80066EB4 03E00008 */  jr         $ra
    /* 67AB8 80066EB8 00000000 */   nop
endlabel _bnkfPatchWaveTable
    /* 67ABC 80066EBC 00000000 */  nop
