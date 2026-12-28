.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel __osViInit
    /* 804E0 8007F8E0 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 804E4 8007F8E4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 804E8 8007F8E8 3C048009 */  lui        $a0, %hi(D_80097E60)
    /* 804EC 8007F8EC 24847E60 */  addiu      $a0, $a0, %lo(D_80097E60)
    /* 804F0 8007F8F0 0C01F3F8 */  jal        bzero
    /* 804F4 8007F8F4 24050060 */   addiu     $a1, $zero, 0x60
    /* 804F8 8007F8F8 3C0E8009 */  lui        $t6, %hi(D_80097E60)
    /* 804FC 8007F8FC 25CE7E60 */  addiu      $t6, $t6, %lo(D_80097E60)
    /* 80500 8007F900 3C018009 */  lui        $at, %hi(__osViCurr)
    /* 80504 8007F904 AC2E7EC0 */  sw         $t6, %lo(__osViCurr)($at)
    /* 80508 8007F908 3C018009 */  lui        $at, %hi(__osViNext)
    /* 8050C 8007F90C 25CF0030 */  addiu      $t7, $t6, 0x30
    /* 80510 8007F910 AC2F7EC4 */  sw         $t7, %lo(__osViNext)($at)
    /* 80514 8007F914 24180001 */  addiu      $t8, $zero, 0x1
    /* 80518 8007F918 A5D80032 */  sh         $t8, 0x32($t6)
    /* 8051C 8007F91C 3C088009 */  lui        $t0, %hi(__osViCurr)
    /* 80520 8007F920 8D087EC0 */  lw         $t0, %lo(__osViCurr)($t0)
    /* 80524 8007F924 24190001 */  addiu      $t9, $zero, 0x1
    /* 80528 8007F928 3C0A8009 */  lui        $t2, %hi(__osViNext)
    /* 8052C 8007F92C A5190002 */  sh         $t9, 0x2($t0)
    /* 80530 8007F930 8D4A7EC4 */  lw         $t2, %lo(__osViNext)($t2)
    /* 80534 8007F934 3C098000 */  lui        $t1, (0x80000000 >> 16)
    /* 80538 8007F938 3C0C8009 */  lui        $t4, %hi(__osViCurr)
    /* 8053C 8007F93C AD490004 */  sw         $t1, 0x4($t2)
    /* 80540 8007F940 8D8C7EC0 */  lw         $t4, %lo(__osViCurr)($t4)
    /* 80544 8007F944 3C0B8000 */  lui        $t3, (0x80000000 >> 16)
    /* 80548 8007F948 3C0D8000 */  lui        $t5, %hi(osTvType)
    /* 8054C 8007F94C AD8B0004 */  sw         $t3, 0x4($t4)
    /* 80550 8007F950 8DAD0300 */  lw         $t5, %lo(osTvType)($t5)
    /* 80554 8007F954 15A00007 */  bnez       $t5, .L8007F974
    /* 80558 8007F958 00000000 */   nop
    /* 8055C 8007F95C 3C188009 */  lui        $t8, %hi(__osViNext)
    /* 80560 8007F960 8F187EC4 */  lw         $t8, %lo(__osViNext)($t8)
    /* 80564 8007F964 3C0F8009 */  lui        $t7, %hi(D_80097F90)
    /* 80568 8007F968 25EF7F90 */  addiu      $t7, $t7, %lo(D_80097F90)
    /* 8056C 8007F96C 10000011 */  b          .L8007F9B4
    /* 80570 8007F970 AF0F0008 */   sw        $t7, 0x8($t8)
  .L8007F974:
    /* 80574 8007F974 3C0E8000 */  lui        $t6, %hi(osTvType)
    /* 80578 8007F978 8DCE0300 */  lw         $t6, %lo(osTvType)($t6)
    /* 8057C 8007F97C 24010002 */  addiu      $at, $zero, 0x2
    /* 80580 8007F980 15C10007 */  bne        $t6, $at, .L8007F9A0
    /* 80584 8007F984 00000000 */   nop
    /* 80588 8007F988 3C088009 */  lui        $t0, %hi(__osViNext)
    /* 8058C 8007F98C 8D087EC4 */  lw         $t0, %lo(__osViNext)($t0)
    /* 80590 8007F990 3C198009 */  lui        $t9, %hi(D_80097FE0)
    /* 80594 8007F994 27397FE0 */  addiu      $t9, $t9, %lo(D_80097FE0)
    /* 80598 8007F998 10000006 */  b          .L8007F9B4
    /* 8059C 8007F99C AD190008 */   sw        $t9, 0x8($t0)
  .L8007F9A0:
    /* 805A0 8007F9A0 3C0A8009 */  lui        $t2, %hi(__osViNext)
    /* 805A4 8007F9A4 8D4A7EC4 */  lw         $t2, %lo(__osViNext)($t2)
    /* 805A8 8007F9A8 3C09800A */  lui        $t1, %hi(D_80098030)
    /* 805AC 8007F9AC 25298030 */  addiu      $t1, $t1, %lo(D_80098030)
    /* 805B0 8007F9B0 AD490008 */  sw         $t1, 0x8($t2)
  .L8007F9B4:
    /* 805B4 8007F9B4 3C0C8009 */  lui        $t4, %hi(__osViNext)
    /* 805B8 8007F9B8 8D8C7EC4 */  lw         $t4, %lo(__osViNext)($t4)
    /* 805BC 8007F9BC 240B0020 */  addiu      $t3, $zero, 0x20
    /* 805C0 8007F9C0 3C0D8009 */  lui        $t5, %hi(__osViNext)
    /* 805C4 8007F9C4 A58B0000 */  sh         $t3, 0x0($t4)
    /* 805C8 8007F9C8 8DAD7EC4 */  lw         $t5, %lo(__osViNext)($t5)
    /* 805CC 8007F9CC 3C0EA440 */  lui        $t6, %hi(VI_CURRENT_REG)
    /* 805D0 8007F9D0 8DAF0008 */  lw         $t7, 0x8($t5)
    /* 805D4 8007F9D4 8DF80004 */  lw         $t8, 0x4($t7)
    /* 805D8 8007F9D8 ADB8000C */  sw         $t8, 0xC($t5)
    /* 805DC 8007F9DC 8DD90010 */  lw         $t9, %lo(VI_CURRENT_REG)($t6)
    /* 805E0 8007F9E0 2F21000B */  sltiu      $at, $t9, 0xB
    /* 805E4 8007F9E4 14200006 */  bnez       $at, .L8007FA00
    /* 805E8 8007F9E8 00000000 */   nop
  .L8007F9EC:
    /* 805EC 8007F9EC 3C08A440 */  lui        $t0, %hi(VI_CURRENT_REG)
    /* 805F0 8007F9F0 8D090010 */  lw         $t1, %lo(VI_CURRENT_REG)($t0)
    /* 805F4 8007F9F4 2D21000B */  sltiu      $at, $t1, 0xB
    /* 805F8 8007F9F8 1020FFFC */  beqz       $at, .L8007F9EC
    /* 805FC 8007F9FC 00000000 */   nop
  .L8007FA00:
    /* 80600 8007FA00 3C0AA440 */  lui        $t2, %hi(VI_STATUS_REG)
    /* 80604 8007FA04 0C01FEB8 */  jal        __osViSwapContext
    /* 80608 8007FA08 AD400000 */   sw        $zero, %lo(VI_STATUS_REG)($t2)
    /* 8060C 8007FA0C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 80610 8007FA10 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 80614 8007FA14 03E00008 */  jr         $ra
    /* 80618 8007FA18 00000000 */   nop
endlabel __osViInit
    /* 8061C 8007FA1C 00000000 */  nop
