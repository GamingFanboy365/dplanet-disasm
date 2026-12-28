.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Mono, headphone or surround output of the sound options. */
glabel amSetSpeakers
    /* 646E0 80063AE0 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 646E4 80063AE4 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 646E8 80063AE8 AFA40028 */  sw         $a0, 0x28($sp)
    /* 646EC 80063AEC AFB00018 */  sw         $s0, 0x18($sp)
    /* 646F0 80063AF0 3C01800C */  lui        $at, %hi(D_800BFE82)
    /* 646F4 80063AF4 A020FE82 */  sb         $zero, %lo(D_800BFE82)($at)
    /* 646F8 80063AF8 3C01800C */  lui        $at, %hi(D_800BFE83)
    /* 646FC 80063AFC A020FE83 */  sb         $zero, %lo(D_800BFE83)($at)
    /* 64700 80063B00 3C01800C */  lui        $at, %hi(D_800BFE84)
    /* 64704 80063B04 A020FE84 */  sb         $zero, %lo(D_800BFE84)($at)
    /* 64708 80063B08 93B0002B */  lbu        $s0, 0x2B($sp)
    /* 6470C 80063B0C 24010001 */  addiu      $at, $zero, 0x1
    /* 64710 80063B10 12010009 */  beq        $s0, $at, .L80063B38
    /* 64714 80063B14 00000000 */   nop
    /* 64718 80063B18 24010003 */  addiu      $at, $zero, 0x3
    /* 6471C 80063B1C 1201000B */  beq        $s0, $at, .L80063B4C
    /* 64720 80063B20 00000000 */   nop
    /* 64724 80063B24 24010004 */  addiu      $at, $zero, 0x4
    /* 64728 80063B28 1201000D */  beq        $s0, $at, .L80063B60
    /* 6472C 80063B2C 00000000 */   nop
    /* 64730 80063B30 10000010 */  b          .L80063B74
    /* 64734 80063B34 00000000 */   nop
  .L80063B38:
    /* 64738 80063B38 240E0001 */  addiu      $t6, $zero, 0x1
    /* 6473C 80063B3C 3C01800C */  lui        $at, %hi(D_800BFE83)
    /* 64740 80063B40 A02EFE83 */  sb         $t6, %lo(D_800BFE83)($at)
    /* 64744 80063B44 1000000B */  b          .L80063B74
    /* 64748 80063B48 00000000 */   nop
  .L80063B4C:
    /* 6474C 80063B4C 240F0001 */  addiu      $t7, $zero, 0x1
    /* 64750 80063B50 3C01800C */  lui        $at, %hi(D_800BFE84)
    /* 64754 80063B54 A02FFE84 */  sb         $t7, %lo(D_800BFE84)($at)
    /* 64758 80063B58 10000006 */  b          .L80063B74
    /* 6475C 80063B5C 00000000 */   nop
  .L80063B60:
    /* 64760 80063B60 24180001 */  addiu      $t8, $zero, 0x1
    /* 64764 80063B64 3C01800C */  lui        $at, %hi(D_800BFE82)
    /* 64768 80063B68 A038FE82 */  sb         $t8, %lo(D_800BFE82)($at)
    /* 6476C 80063B6C 10000001 */  b          .L80063B74
    /* 64770 80063B70 00000000 */   nop
  .L80063B74:
    /* 64774 80063B74 AFA00024 */  sw         $zero, 0x24($sp)
  .L80063B78:
    /* 64778 80063B78 8FA40024 */  lw         $a0, 0x24($sp)
    /* 6477C 80063B7C 0C018EED */  jal        amSetBusMode
    /* 64780 80063B80 00002825 */   or        $a1, $zero, $zero
    /* 64784 80063B84 8FB90024 */  lw         $t9, 0x24($sp)
    /* 64788 80063B88 27280001 */  addiu      $t0, $t9, 0x1
    /* 6478C 80063B8C 29010002 */  slti       $at, $t0, 0x2
    /* 64790 80063B90 1420FFF9 */  bnez       $at, .L80063B78
    /* 64794 80063B94 AFA80024 */   sw        $t0, 0x24($sp)
    /* 64798 80063B98 10000001 */  b          .L80063BA0
    /* 6479C 80063B9C 00000000 */   nop
  .L80063BA0:
    /* 647A0 80063BA0 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 647A4 80063BA4 8FB00018 */  lw         $s0, 0x18($sp)
    /* 647A8 80063BA8 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 647AC 80063BAC 03E00008 */  jr         $ra
    /* 647B0 80063BB0 00000000 */   nop
endlabel amSetSpeakers

/* Output mode of one of the two mixing buses. */
glabel amSetBusMode
    /* 647B4 80063BB4 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 647B8 80063BB8 14A00004 */  bnez       $a1, .L80063BCC
    /* 647BC 80063BBC 00000000 */   nop
    /* 647C0 80063BC0 3C05800C */  lui        $a1, %hi(D_800BFE80)
    /* 647C4 80063BC4 00A42821 */  addu       $a1, $a1, $a0
    /* 647C8 80063BC8 90A5FE80 */  lbu        $a1, %lo(D_800BFE80)($a1)
  .L80063BCC:
    /* 647CC 80063BCC 3C01800C */  lui        $at, %hi(D_800BFE86)
    /* 647D0 80063BD0 00240821 */  addu       $at, $at, $a0
    /* 647D4 80063BD4 A020FE86 */  sb         $zero, %lo(D_800BFE86)($at)
    /* 647D8 80063BD8 3C01800C */  lui        $at, %hi(D_800BFE88)
    /* 647DC 80063BDC 00240821 */  addu       $at, $at, $a0
    /* 647E0 80063BE0 A020FE88 */  sb         $zero, %lo(D_800BFE88)($at)
    /* 647E4 80063BE4 00A03025 */  or         $a2, $a1, $zero
    /* 647E8 80063BE8 24010002 */  addiu      $at, $zero, 0x2
    /* 647EC 80063BEC 10C1000C */  beq        $a2, $at, .L80063C20
    /* 647F0 80063BF0 00000000 */   nop
    /* 647F4 80063BF4 24010003 */  addiu      $at, $zero, 0x3
    /* 647F8 80063BF8 10C10013 */  beq        $a2, $at, .L80063C48
    /* 647FC 80063BFC 00000000 */   nop
    /* 64800 80063C00 24010004 */  addiu      $at, $zero, 0x4
    /* 64804 80063C04 10C1001A */  beq        $a2, $at, .L80063C70
    /* 64808 80063C08 00000000 */   nop
    /* 6480C 80063C0C 24010005 */  addiu      $at, $zero, 0x5
    /* 64810 80063C10 10C10021 */  beq        $a2, $at, .L80063C98
    /* 64814 80063C14 00000000 */   nop
    /* 64818 80063C18 1000002D */  b          .L80063CD0
    /* 6481C 80063C1C 00000000 */   nop
  .L80063C20:
    /* 64820 80063C20 3C0E800C */  lui        $t6, %hi(D_800BFE82)
    /* 64824 80063C24 91CEFE82 */  lbu        $t6, %lo(D_800BFE82)($t6)
    /* 64828 80063C28 11C00005 */  beqz       $t6, .L80063C40
    /* 6482C 80063C2C 00000000 */   nop
    /* 64830 80063C30 3C01800C */  lui        $at, %hi(D_800BFE88)
    /* 64834 80063C34 00240821 */  addu       $at, $at, $a0
    /* 64838 80063C38 240F0001 */  addiu      $t7, $zero, 0x1
    /* 6483C 80063C3C A02FFE88 */  sb         $t7, %lo(D_800BFE88)($at)
  .L80063C40:
    /* 64840 80063C40 10000023 */  b          .L80063CD0
    /* 64844 80063C44 00000000 */   nop
  .L80063C48:
    /* 64848 80063C48 3C18800C */  lui        $t8, %hi(D_800BFE82)
    /* 6484C 80063C4C 9318FE82 */  lbu        $t8, %lo(D_800BFE82)($t8)
    /* 64850 80063C50 13000005 */  beqz       $t8, .L80063C68
    /* 64854 80063C54 00000000 */   nop
    /* 64858 80063C58 3C01800C */  lui        $at, %hi(D_800BFE86)
    /* 6485C 80063C5C 00240821 */  addu       $at, $at, $a0
    /* 64860 80063C60 24190001 */  addiu      $t9, $zero, 0x1
    /* 64864 80063C64 A039FE86 */  sb         $t9, %lo(D_800BFE86)($at)
  .L80063C68:
    /* 64868 80063C68 10000019 */  b          .L80063CD0
    /* 6486C 80063C6C 00000000 */   nop
  .L80063C70:
    /* 64870 80063C70 3C08800C */  lui        $t0, %hi(D_800BFE83)
    /* 64874 80063C74 9108FE83 */  lbu        $t0, %lo(D_800BFE83)($t0)
    /* 64878 80063C78 15000005 */  bnez       $t0, .L80063C90
    /* 6487C 80063C7C 00000000 */   nop
    /* 64880 80063C80 3C01800C */  lui        $at, %hi(D_800BFE86)
    /* 64884 80063C84 00240821 */  addu       $at, $at, $a0
    /* 64888 80063C88 24090001 */  addiu      $t1, $zero, 0x1
    /* 6488C 80063C8C A029FE86 */  sb         $t1, %lo(D_800BFE86)($at)
  .L80063C90:
    /* 64890 80063C90 1000000F */  b          .L80063CD0
    /* 64894 80063C94 00000000 */   nop
  .L80063C98:
    /* 64898 80063C98 3C0A800C */  lui        $t2, %hi(D_800BFE83)
    /* 6489C 80063C9C 914AFE83 */  lbu        $t2, %lo(D_800BFE83)($t2)
    /* 648A0 80063CA0 15400009 */  bnez       $t2, .L80063CC8
    /* 648A4 80063CA4 00000000 */   nop
    /* 648A8 80063CA8 3C01800C */  lui        $at, %hi(D_800BFE86)
    /* 648AC 80063CAC 00240821 */  addu       $at, $at, $a0
    /* 648B0 80063CB0 240B0001 */  addiu      $t3, $zero, 0x1
    /* 648B4 80063CB4 A02BFE86 */  sb         $t3, %lo(D_800BFE86)($at)
    /* 648B8 80063CB8 3C01800C */  lui        $at, %hi(D_800BFE88)
    /* 648BC 80063CBC 00240821 */  addu       $at, $at, $a0
    /* 648C0 80063CC0 240C0001 */  addiu      $t4, $zero, 0x1
    /* 648C4 80063CC4 A02CFE88 */  sb         $t4, %lo(D_800BFE88)($at)
  .L80063CC8:
    /* 648C8 80063CC8 10000001 */  b          .L80063CD0
    /* 648CC 80063CCC 00000000 */   nop
  .L80063CD0:
    /* 648D0 80063CD0 3C01800C */  lui        $at, %hi(D_800BFE80)
    /* 648D4 80063CD4 00240821 */  addu       $at, $at, $a0
    /* 648D8 80063CD8 A025FE80 */  sb         $a1, %lo(D_800BFE80)($at)
    /* 648DC 80063CDC 10000001 */  b          .L80063CE4
    /* 648E0 80063CE0 00000000 */   nop
  .L80063CE4:
    /* 648E4 80063CE4 03E00008 */  jr         $ra
    /* 648E8 80063CE8 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel amSetBusMode
    /* 648EC 80063CEC 00000000 */  nop
