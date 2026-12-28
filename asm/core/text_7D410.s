.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel osInitialize
    /* 7D410 8007C810 27BDFFA8 */  addiu      $sp, $sp, -0x58
    /* 7D414 8007C814 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 7D418 8007C818 AFB00018 */  sw         $s0, 0x18($sp)
    /* 7D41C 8007C81C 0C020594 */  jal        __osGetSR
    /* 7D420 8007C820 AFA00050 */   sw        $zero, 0x50($sp)
    /* 7D424 8007C824 00408025 */  or         $s0, $v0, $zero
    /* 7D428 8007C828 3C012000 */  lui        $at, (0x20000000 >> 16)
    /* 7D42C 8007C82C 0C020590 */  jal        __osSetSR
    /* 7D430 8007C830 02012025 */   or        $a0, $s0, $at
    /* 7D434 8007C834 3C040100 */  lui        $a0, (0x1000800 >> 16)
    /* 7D438 8007C838 0C020598 */  jal        __osSetFpcCsr
    /* 7D43C 8007C83C 34840800 */   ori       $a0, $a0, (0x1000800 & 0xFFFF)
    /* 7D440 8007C840 3C041FC0 */  lui        $a0, (0x1FC007FC >> 16)
    /* 7D444 8007C844 348407FC */  ori        $a0, $a0, (0x1FC007FC & 0xFFFF)
    /* 7D448 8007C848 0C02059C */  jal        __osSiRawReadIo
    /* 7D44C 8007C84C 27A50054 */   addiu     $a1, $sp, 0x54
    /* 7D450 8007C850 10400007 */  beqz       $v0, .L8007C870
    /* 7D454 8007C854 00000000 */   nop
  .L8007C858:
    /* 7D458 8007C858 3C041FC0 */  lui        $a0, (0x1FC007FC >> 16)
    /* 7D45C 8007C85C 348407FC */  ori        $a0, $a0, (0x1FC007FC & 0xFFFF)
    /* 7D460 8007C860 0C02059C */  jal        __osSiRawReadIo
    /* 7D464 8007C864 27A50054 */   addiu     $a1, $sp, 0x54
    /* 7D468 8007C868 1440FFFB */  bnez       $v0, .L8007C858
    /* 7D46C 8007C86C 00000000 */   nop
  .L8007C870:
    /* 7D470 8007C870 8FA50054 */  lw         $a1, 0x54($sp)
    /* 7D474 8007C874 3C041FC0 */  lui        $a0, (0x1FC007FC >> 16)
    /* 7D478 8007C878 348407FC */  ori        $a0, $a0, (0x1FC007FC & 0xFFFF)
    /* 7D47C 8007C87C 34AE0008 */  ori        $t6, $a1, 0x8
    /* 7D480 8007C880 0C0205B0 */  jal        __osSiRawWriteIo
    /* 7D484 8007C884 01C02825 */   or        $a1, $t6, $zero
    /* 7D488 8007C888 10400009 */  beqz       $v0, .L8007C8B0
    /* 7D48C 8007C88C 00000000 */   nop
  .L8007C890:
    /* 7D490 8007C890 8FA50054 */  lw         $a1, 0x54($sp)
    /* 7D494 8007C894 3C041FC0 */  lui        $a0, (0x1FC007FC >> 16)
    /* 7D498 8007C898 348407FC */  ori        $a0, $a0, (0x1FC007FC & 0xFFFF)
    /* 7D49C 8007C89C 34AF0008 */  ori        $t7, $a1, 0x8
    /* 7D4A0 8007C8A0 0C0205B0 */  jal        __osSiRawWriteIo
    /* 7D4A4 8007C8A4 01E02825 */   or        $a1, $t7, $zero
    /* 7D4A8 8007C8A8 1440FFF9 */  bnez       $v0, .L8007C890
    /* 7D4AC 8007C8AC 00000000 */   nop
  .L8007C8B0:
    /* 7D4B0 8007C8B0 3C198008 */  lui        $t9, %hi(__osExceptionPreamble)
    /* 7D4B4 8007C8B4 27390090 */  addiu      $t9, $t9, %lo(__osExceptionPreamble)
    /* 7D4B8 8007C8B8 8F210000 */  lw         $at, 0x0($t9)
    /* 7D4BC 8007C8BC 3C188000 */  lui        $t8, %hi(D_80000000)
    /* 7D4C0 8007C8C0 3C0C8008 */  lui        $t4, %hi(__osExceptionPreamble)
    /* 7D4C4 8007C8C4 AF010000 */  sw         $at, %lo(D_80000000)($t8)
    /* 7D4C8 8007C8C8 8F2A0004 */  lw         $t2, 0x4($t9)
    /* 7D4CC 8007C8CC 258C0090 */  addiu      $t4, $t4, %lo(__osExceptionPreamble)
    /* 7D4D0 8007C8D0 3C0B8000 */  lui        $t3, (0x80000080 >> 16)
    /* 7D4D4 8007C8D4 AF0A0004 */  sw         $t2, %lo(D_80000004)($t8)
    /* 7D4D8 8007C8D8 8F210008 */  lw         $at, 0x8($t9)
    /* 7D4DC 8007C8DC 356B0080 */  ori        $t3, $t3, (0x80000080 & 0xFFFF)
    /* 7D4E0 8007C8E0 3C088008 */  lui        $t0, %hi(__osExceptionPreamble)
    /* 7D4E4 8007C8E4 AF010008 */  sw         $at, %lo(D_80000008)($t8)
    /* 7D4E8 8007C8E8 8F2A000C */  lw         $t2, 0xC($t9)
    /* 7D4EC 8007C8EC 25080090 */  addiu      $t0, $t0, %lo(__osExceptionPreamble)
    /* 7D4F0 8007C8F0 3C098000 */  lui        $t1, (0x80000100 >> 16)
    /* 7D4F4 8007C8F4 AF0A000C */  sw         $t2, %lo(D_8000000C)($t8)
    /* 7D4F8 8007C8F8 8D810000 */  lw         $at, 0x0($t4)
    /* 7D4FC 8007C8FC 35290100 */  ori        $t1, $t1, (0x80000100 & 0xFFFF)
    /* 7D500 8007C900 3C0D8008 */  lui        $t5, %hi(__osExceptionPreamble)
    /* 7D504 8007C904 AD610000 */  sw         $at, 0x0($t3)
    /* 7D508 8007C908 8D8F0004 */  lw         $t7, 0x4($t4)
    /* 7D50C 8007C90C 25AD0090 */  addiu      $t5, $t5, %lo(__osExceptionPreamble)
    /* 7D510 8007C910 3C0E8000 */  lui        $t6, (0x80000180 >> 16)
    /* 7D514 8007C914 AD6F0004 */  sw         $t7, 0x4($t3)
    /* 7D518 8007C918 8D810008 */  lw         $at, 0x8($t4)
    /* 7D51C 8007C91C 35CE0180 */  ori        $t6, $t6, (0x80000180 & 0xFFFF)
    /* 7D520 8007C920 3C048000 */  lui        $a0, (0x80000000 >> 16)
    /* 7D524 8007C924 AD610008 */  sw         $at, 0x8($t3)
    /* 7D528 8007C928 8D8F000C */  lw         $t7, 0xC($t4)
    /* 7D52C 8007C92C 24050190 */  addiu      $a1, $zero, 0x190
    /* 7D530 8007C930 AD6F000C */  sw         $t7, 0xC($t3)
    /* 7D534 8007C934 8D010000 */  lw         $at, 0x0($t0)
    /* 7D538 8007C938 AD210000 */  sw         $at, 0x0($t1)
    /* 7D53C 8007C93C 8D0A0004 */  lw         $t2, 0x4($t0)
    /* 7D540 8007C940 AD2A0004 */  sw         $t2, 0x4($t1)
    /* 7D544 8007C944 8D010008 */  lw         $at, 0x8($t0)
    /* 7D548 8007C948 AD210008 */  sw         $at, 0x8($t1)
    /* 7D54C 8007C94C 8D0A000C */  lw         $t2, 0xC($t0)
    /* 7D550 8007C950 AD2A000C */  sw         $t2, 0xC($t1)
    /* 7D554 8007C954 8DA10000 */  lw         $at, 0x0($t5)
    /* 7D558 8007C958 ADC10000 */  sw         $at, 0x0($t6)
    /* 7D55C 8007C95C 8DAF0004 */  lw         $t7, 0x4($t5)
    /* 7D560 8007C960 ADCF0004 */  sw         $t7, 0x4($t6)
    /* 7D564 8007C964 8DA10008 */  lw         $at, 0x8($t5)
    /* 7D568 8007C968 ADC10008 */  sw         $at, 0x8($t6)
    /* 7D56C 8007C96C 8DAF000C */  lw         $t7, 0xC($t5)
    /* 7D570 8007C970 0C0203BC */  jal        osWritebackDCache
    /* 7D574 8007C974 ADCF000C */   sw        $t7, 0xC($t6)
    /* 7D578 8007C978 3C048000 */  lui        $a0, (0x80000000 >> 16)
    /* 7D57C 8007C97C 0C01F420 */  jal        osInvalICache
    /* 7D580 8007C980 24050190 */   addiu     $a1, $zero, 0x190
    /* 7D584 8007C984 0C01F329 */  jal        __createSpeedParam
    /* 7D588 8007C988 00000000 */   nop
    /* 7D58C 8007C98C 0C0205C4 */  jal        osUnmapTLBAll
    /* 7D590 8007C990 00000000 */   nop
    /* 7D594 8007C994 0C0205D8 */  jal        osMapTLBRdb
    /* 7D598 8007C998 00000000 */   nop
    /* 7D59C 8007C99C 3C048009 */  lui        $a0, %hi(D_80096C40)
    /* 7D5A0 8007C9A0 3C058009 */  lui        $a1, %hi(D_80096C44)
    /* 7D5A4 8007C9A4 8CA56C44 */  lw         $a1, %lo(D_80096C44)($a1)
    /* 7D5A8 8007C9A8 8C846C40 */  lw         $a0, %lo(D_80096C40)($a0)
    /* 7D5AC 8007C9AC 24060000 */  addiu      $a2, $zero, 0x0
    /* 7D5B0 8007C9B0 0C01FB96 */  jal        __ll_mul
    /* 7D5B4 8007C9B4 24070003 */   addiu     $a3, $zero, 0x3
    /* 7D5B8 8007C9B8 AFA20020 */  sw         $v0, 0x20($sp)
    /* 7D5BC 8007C9BC AFA30024 */  sw         $v1, 0x24($sp)
    /* 7D5C0 8007C9C0 8FA50024 */  lw         $a1, 0x24($sp)
    /* 7D5C4 8007C9C4 8FA40020 */  lw         $a0, 0x20($sp)
    /* 7D5C8 8007C9C8 24060000 */  addiu      $a2, $zero, 0x0
    /* 7D5CC 8007C9CC 0C01FB56 */  jal        __ull_div
    /* 7D5D0 8007C9D0 24070004 */   addiu     $a3, $zero, 0x4
    /* 7D5D4 8007C9D4 3C198000 */  lui        $t9, %hi(osResetType)
    /* 7D5D8 8007C9D8 8F39030C */  lw         $t9, %lo(osResetType)($t9)
    /* 7D5DC 8007C9DC 3C018009 */  lui        $at, %hi(D_80096C40)
    /* 7D5E0 8007C9E0 AC226C40 */  sw         $v0, %lo(D_80096C40)($at)
    /* 7D5E4 8007C9E4 17200005 */  bnez       $t9, .L8007C9FC
    /* 7D5E8 8007C9E8 AC236C44 */   sw        $v1, %lo(D_80096C44)($at)
    /* 7D5EC 8007C9EC 3C048000 */  lui        $a0, %hi(osAppNMIBuffer)
    /* 7D5F0 8007C9F0 2484031C */  addiu      $a0, $a0, %lo(osAppNMIBuffer)
    /* 7D5F4 8007C9F4 0C01F3F8 */  jal        bzero
    /* 7D5F8 8007C9F8 24050040 */   addiu     $a1, $zero, 0x40
  .L8007C9FC:
    /* 7D5FC 8007C9FC 3C188000 */  lui        $t8, %hi(osTvType)
    /* 7D600 8007CA00 8F180300 */  lw         $t8, %lo(osTvType)($t8)
    /* 7D604 8007CA04 17000006 */  bnez       $t8, .L8007CA20
    /* 7D608 8007CA08 00000000 */   nop
    /* 7D60C 8007CA0C 3C0902F5 */  lui        $t1, (0x2F5B2D2 >> 16)
    /* 7D610 8007CA10 3529B2D2 */  ori        $t1, $t1, (0x2F5B2D2 & 0xFFFF)
    /* 7D614 8007CA14 3C018009 */  lui        $at, %hi(D_80096C48)
    /* 7D618 8007CA18 1000000F */  b          .L8007CA58
    /* 7D61C 8007CA1C AC296C48 */   sw        $t1, %lo(D_80096C48)($at)
  .L8007CA20:
    /* 7D620 8007CA20 3C088000 */  lui        $t0, %hi(osTvType)
    /* 7D624 8007CA24 8D080300 */  lw         $t0, %lo(osTvType)($t0)
    /* 7D628 8007CA28 24010002 */  addiu      $at, $zero, 0x2
    /* 7D62C 8007CA2C 15010006 */  bne        $t0, $at, .L8007CA48
    /* 7D630 8007CA30 00000000 */   nop
    /* 7D634 8007CA34 3C0A02E6 */  lui        $t2, (0x2E6025C >> 16)
    /* 7D638 8007CA38 354A025C */  ori        $t2, $t2, (0x2E6025C & 0xFFFF)
    /* 7D63C 8007CA3C 3C018009 */  lui        $at, %hi(D_80096C48)
    /* 7D640 8007CA40 10000005 */  b          .L8007CA58
    /* 7D644 8007CA44 AC2A6C48 */   sw        $t2, %lo(D_80096C48)($at)
  .L8007CA48:
    /* 7D648 8007CA48 3C0C02E6 */  lui        $t4, (0x2E6D354 >> 16)
    /* 7D64C 8007CA4C 358CD354 */  ori        $t4, $t4, (0x2E6D354 & 0xFFFF)
    /* 7D650 8007CA50 3C018009 */  lui        $at, %hi(D_80096C48)
    /* 7D654 8007CA54 AC2C6C48 */  sw         $t4, %lo(D_80096C48)($at)
  .L8007CA58:
    /* 7D658 8007CA58 0C0205F0 */  jal        __osGetCause
    /* 7D65C 8007CA5C 00000000 */   nop
    /* 7D660 8007CA60 304B1000 */  andi       $t3, $v0, 0x1000
    /* 7D664 8007CA64 11600003 */  beqz       $t3, .L8007CA74
    /* 7D668 8007CA68 00000000 */   nop
  .L8007CA6C:
    /* 7D66C 8007CA6C 1000FFFF */  b          .L8007CA6C
    /* 7D670 8007CA70 00000000 */   nop
  .L8007CA74:
    /* 7D674 8007CA74 240E0001 */  addiu      $t6, $zero, 0x1
    /* 7D678 8007CA78 3C0DA450 */  lui        $t5, %hi(AI_CONTROL_REG)
    /* 7D67C 8007CA7C ADAE0008 */  sw         $t6, %lo(AI_CONTROL_REG)($t5)
    /* 7D680 8007CA80 240F3FFF */  addiu      $t7, $zero, 0x3FFF
    /* 7D684 8007CA84 3C19A450 */  lui        $t9, %hi(AI_DACRATE_REG)
    /* 7D688 8007CA88 AF2F0010 */  sw         $t7, %lo(AI_DACRATE_REG)($t9)
    /* 7D68C 8007CA8C 2418000F */  addiu      $t8, $zero, 0xF
    /* 7D690 8007CA90 3C09A450 */  lui        $t1, %hi(AI_BITRATE_REG)
    /* 7D694 8007CA94 AD380014 */  sw         $t8, %lo(AI_BITRATE_REG)($t1)
    /* 7D698 8007CA98 3C08800D */  lui        $t0, %hi(D_800CD320)
    /* 7D69C 8007CA9C 8D08D320 */  lw         $t0, %lo(D_800CD320)($t0)
    /* 7D6A0 8007CAA0 15000079 */  bnez       $t0, .L8007CC88
    /* 7D6A4 8007CAA4 00000000 */   nop
    /* 7D6A8 8007CAA8 3C0ABFF0 */  lui        $t2, (0xBFF08004 >> 16)
    /* 7D6AC 8007CAAC 354A8004 */  ori        $t2, $t2, (0xBFF08004 & 0xFFFF)
    /* 7D6B0 8007CAB0 3C0CBFF0 */  lui        $t4, (0xBFF00000 >> 16)
    /* 7D6B4 8007CAB4 AFAA0038 */  sw         $t2, 0x38($sp)
    /* 7D6B8 8007CAB8 AFAC003C */  sw         $t4, 0x3C($sp)
    /* 7D6BC 8007CABC 3C0BBFF0 */  lui        $t3, %hi(D_BFF00000)
    /* 7D6C0 8007CAC0 8D6E0000 */  lw         $t6, %lo(D_BFF00000)($t3)
    /* 7D6C4 8007CAC4 3C014B4D */  lui        $at, (0x4B4D4300 >> 16)
    /* 7D6C8 8007CAC8 34214300 */  ori        $at, $at, (0x4B4D4300 & 0xFFFF)
    /* 7D6CC 8007CACC 15C1006E */  bne        $t6, $at, .L8007CC88
    /* 7D6D0 8007CAD0 00000000 */   nop
    /* 7D6D4 8007CAD4 3C0D8008 */  lui        $t5, %hi(D_800800A0)
    /* 7D6D8 8007CAD8 3C0F8000 */  lui        $t7, (0x80000180 >> 16)
    /* 7D6DC 8007CADC 25AD00A0 */  addiu      $t5, $t5, %lo(D_800800A0)
    /* 7D6E0 8007CAE0 35EF0180 */  ori        $t7, $t7, (0x80000180 & 0xFFFF)
    /* 7D6E4 8007CAE4 AFAD0048 */  sw         $t5, 0x48($sp)
    /* 7D6E8 8007CAE8 AFAF0044 */  sw         $t7, 0x44($sp)
    /* 7D6EC 8007CAEC 8DB90000 */  lw         $t9, 0x0($t5)
    /* 7D6F0 8007CAF0 01E0C021 */  addu       $t8, $t7, $zero
    /* 7D6F4 8007CAF4 3C048000 */  lui        $a0, (0x80000180 >> 16)
    /* 7D6F8 8007CAF8 AF190000 */  sw         $t9, 0x0($t8)
    /* 7D6FC 8007CAFC 8FAA0048 */  lw         $t2, 0x48($sp)
    /* 7D700 8007CB00 8FA90044 */  lw         $t1, 0x44($sp)
    /* 7D704 8007CB04 34840180 */  ori        $a0, $a0, (0x80000180 & 0xFFFF)
    /* 7D708 8007CB08 254C0004 */  addiu      $t4, $t2, 0x4
    /* 7D70C 8007CB0C 25280004 */  addiu      $t0, $t1, 0x4
    /* 7D710 8007CB10 AFA80044 */  sw         $t0, 0x44($sp)
    /* 7D714 8007CB14 AFAC0048 */  sw         $t4, 0x48($sp)
    /* 7D718 8007CB18 8D8B0000 */  lw         $t3, 0x0($t4)
    /* 7D71C 8007CB1C 24050024 */  addiu      $a1, $zero, 0x24
    /* 7D720 8007CB20 AD0B0000 */  sw         $t3, 0x0($t0)
    /* 7D724 8007CB24 8FAD0048 */  lw         $t5, 0x48($sp)
    /* 7D728 8007CB28 8FAE0044 */  lw         $t6, 0x44($sp)
    /* 7D72C 8007CB2C 25B90004 */  addiu      $t9, $t5, 0x4
    /* 7D730 8007CB30 25CF0004 */  addiu      $t7, $t6, 0x4
    /* 7D734 8007CB34 AFAF0044 */  sw         $t7, 0x44($sp)
    /* 7D738 8007CB38 AFB90048 */  sw         $t9, 0x48($sp)
    /* 7D73C 8007CB3C 8F380000 */  lw         $t8, 0x0($t9)
    /* 7D740 8007CB40 ADF80000 */  sw         $t8, 0x0($t7)
    /* 7D744 8007CB44 8FAC0048 */  lw         $t4, 0x48($sp)
    /* 7D748 8007CB48 8FA90044 */  lw         $t1, 0x44($sp)
    /* 7D74C 8007CB4C 258B0004 */  addiu      $t3, $t4, 0x4
    /* 7D750 8007CB50 252A0004 */  addiu      $t2, $t1, 0x4
    /* 7D754 8007CB54 AFAA0044 */  sw         $t2, 0x44($sp)
    /* 7D758 8007CB58 AFAB0048 */  sw         $t3, 0x48($sp)
    /* 7D75C 8007CB5C 25680008 */  addiu      $t0, $t3, 0x8
    /* 7D760 8007CB60 254E0008 */  addiu      $t6, $t2, 0x8
    /* 7D764 8007CB64 AFA80048 */  sw         $t0, 0x48($sp)
    /* 7D768 8007CB68 AFAE0044 */  sw         $t6, 0x44($sp)
    /* 7D76C 8007CB6C 8D6D0008 */  lw         $t5, 0x8($t3)
    /* 7D770 8007CB70 AD4D0008 */  sw         $t5, 0x8($t2)
    /* 7D774 8007CB74 8FAF0048 */  lw         $t7, 0x48($sp)
    /* 7D778 8007CB78 8FB90044 */  lw         $t9, 0x44($sp)
    /* 7D77C 8007CB7C 25E90004 */  addiu      $t1, $t7, 0x4
    /* 7D780 8007CB80 27380004 */  addiu      $t8, $t9, 0x4
    /* 7D784 8007CB84 AFB80044 */  sw         $t8, 0x44($sp)
    /* 7D788 8007CB88 AFA90048 */  sw         $t1, 0x48($sp)
    /* 7D78C 8007CB8C 8D2C0000 */  lw         $t4, 0x0($t1)
    /* 7D790 8007CB90 AF0C0000 */  sw         $t4, 0x0($t8)
    /* 7D794 8007CB94 8FAB0048 */  lw         $t3, 0x48($sp)
    /* 7D798 8007CB98 8FA80044 */  lw         $t0, 0x44($sp)
    /* 7D79C 8007CB9C 256D0004 */  addiu      $t5, $t3, 0x4
    /* 7D7A0 8007CBA0 250E0004 */  addiu      $t6, $t0, 0x4
    /* 7D7A4 8007CBA4 AFAE0044 */  sw         $t6, 0x44($sp)
    /* 7D7A8 8007CBA8 AFAD0048 */  sw         $t5, 0x48($sp)
    /* 7D7AC 8007CBAC 8DAA0000 */  lw         $t2, 0x0($t5)
    /* 7D7B0 8007CBB0 ADCA0000 */  sw         $t2, 0x0($t6)
    /* 7D7B4 8007CBB4 8FA90048 */  lw         $t1, 0x48($sp)
    /* 7D7B8 8007CBB8 8FB90044 */  lw         $t9, 0x44($sp)
    /* 7D7BC 8007CBBC 252C0004 */  addiu      $t4, $t1, 0x4
    /* 7D7C0 8007CBC0 272F0004 */  addiu      $t7, $t9, 0x4
    /* 7D7C4 8007CBC4 AFAF0044 */  sw         $t7, 0x44($sp)
    /* 7D7C8 8007CBC8 0C0203BC */  jal        osWritebackDCache
    /* 7D7CC 8007CBCC AFAC0048 */   sw        $t4, 0x48($sp)
    /* 7D7D0 8007CBD0 3C048000 */  lui        $a0, (0x80000180 >> 16)
    /* 7D7D4 8007CBD4 34840180 */  ori        $a0, $a0, (0x80000180 & 0xFFFF)
    /* 7D7D8 8007CBD8 0C01F420 */  jal        osInvalICache
    /* 7D7DC 8007CBDC 24050024 */   addiu     $a1, $zero, 0x24
    /* 7D7E0 8007CBE0 8FA80038 */  lw         $t0, 0x38($sp)
    /* 7D7E4 8007CBE4 24180001 */  addiu      $t8, $zero, 0x1
    /* 7D7E8 8007CBE8 3C01800D */  lui        $at, %hi(D_800CD320)
    /* 7D7EC 8007CBEC AC38D320 */  sw         $t8, %lo(D_800CD320)($at)
    /* 7D7F0 8007CBF0 8D0B0000 */  lw         $t3, 0x0($t0)
    /* 7D7F4 8007CBF4 316D0010 */  andi       $t5, $t3, 0x10
    /* 7D7F8 8007CBF8 15A00023 */  bnez       $t5, .L8007CC88
    /* 7D7FC 8007CBFC 00000000 */   nop
    /* 7D800 8007CC00 8FAA003C */  lw         $t2, 0x3C($sp)
    /* 7D804 8007CC04 3C01BFF0 */  lui        $at, (0xBFF00000 >> 16)
    /* 7D808 8007CC08 8D4E0004 */  lw         $t6, 0x4($t2)
    /* 7D80C 8007CC0C 11C10017 */  beq        $t6, $at, .L8007CC6C
    /* 7D810 8007CC10 AFAE0040 */   sw        $t6, 0x40($sp)
    /* 7D814 8007CC14 3C012000 */  lui        $at, (0x20000000 >> 16)
    /* 7D818 8007CC18 01C1C825 */  or         $t9, $t6, $at
    /* 7D81C 8007CC1C 240F0800 */  addiu      $t7, $zero, 0x800
    /* 7D820 8007CC20 3C09BFF0 */  lui        $t1, (0xBFF00000 >> 16)
    /* 7D824 8007CC24 AFB90030 */  sw         $t9, 0x30($sp)
    /* 7D828 8007CC28 AFAF002C */  sw         $t7, 0x2C($sp)
    /* 7D82C 8007CC2C AFA90034 */  sw         $t1, 0x34($sp)
  .L8007CC30:
    /* 7D830 8007CC30 8FAC0034 */  lw         $t4, 0x34($sp)
    /* 7D834 8007CC34 8FA80030 */  lw         $t0, 0x30($sp)
    /* 7D838 8007CC38 8D980000 */  lw         $t8, 0x0($t4)
    /* 7D83C 8007CC3C AD180000 */  sw         $t8, 0x0($t0)
    /* 7D840 8007CC40 8FB9002C */  lw         $t9, 0x2C($sp)
    /* 7D844 8007CC44 8FAA0034 */  lw         $t2, 0x34($sp)
    /* 7D848 8007CC48 8FAB0030 */  lw         $t3, 0x30($sp)
    /* 7D84C 8007CC4C 272FFFFF */  addiu      $t7, $t9, -0x1
    /* 7D850 8007CC50 AFAF002C */  sw         $t7, 0x2C($sp)
    /* 7D854 8007CC54 8FA9002C */  lw         $t1, 0x2C($sp)
    /* 7D858 8007CC58 254E0004 */  addiu      $t6, $t2, 0x4
    /* 7D85C 8007CC5C 256D0004 */  addiu      $t5, $t3, 0x4
    /* 7D860 8007CC60 AFAD0030 */  sw         $t5, 0x30($sp)
    /* 7D864 8007CC64 1520FFF2 */  bnez       $t1, .L8007CC30
    /* 7D868 8007CC68 AFAE0034 */   sw        $t6, 0x34($sp)
  .L8007CC6C:
    /* 7D86C 8007CC6C 8FAC0040 */  lw         $t4, 0x40($sp)
    /* 7D870 8007CC70 3C044B4D */  lui        $a0, (0x4B4D4300 >> 16)
    /* 7D874 8007CC74 34844300 */  ori        $a0, $a0, (0x4B4D4300 & 0xFFFF)
    /* 7D878 8007CC78 25980008 */  addiu      $t8, $t4, 0x8
    /* 7D87C 8007CC7C AFB8004C */  sw         $t8, 0x4C($sp)
    /* 7D880 8007CC80 0300F809 */  jalr       $t8
    /* 7D884 8007CC84 00002825 */   or        $a1, $zero, $zero
  .L8007CC88:
    /* 7D888 8007CC88 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 7D88C 8007CC8C 8FB00018 */  lw         $s0, 0x18($sp)
    /* 7D890 8007CC90 27BD0058 */  addiu      $sp, $sp, 0x58
    /* 7D894 8007CC94 03E00008 */  jr         $ra
    /* 7D898 8007CC98 00000000 */   nop
    /* 7D89C 8007CC9C 03E00008 */  jr         $ra
    /* 7D8A0 8007CCA0 00000000 */   nop
endlabel osInitialize

glabel __createSpeedParam
    /* 7D8A4 8007CCA4 240E0007 */  addiu      $t6, $zero, 0x7
    /* 7D8A8 8007CCA8 3C01800D */  lui        $at, %hi(D_800CD5A4)
    /* 7D8AC 8007CCAC A02ED5A4 */  sb         $t6, %lo(D_800CD5A4)($at)
    /* 7D8B0 8007CCB0 3C0FA460 */  lui        $t7, %hi(PI_BSD_DOM1_LAT_REG)
    /* 7D8B4 8007CCB4 8DF80014 */  lw         $t8, %lo(PI_BSD_DOM1_LAT_REG)($t7)
    /* 7D8B8 8007CCB8 3C01800D */  lui        $at, %hi(D_800CD5A5)
    /* 7D8BC 8007CCBC 3C19A460 */  lui        $t9, %hi(PI_BSD_DOM1_PWD_REG)
    /* 7D8C0 8007CCC0 A038D5A5 */  sb         $t8, %lo(D_800CD5A5)($at)
    /* 7D8C4 8007CCC4 8F280018 */  lw         $t0, %lo(PI_BSD_DOM1_PWD_REG)($t9)
    /* 7D8C8 8007CCC8 3C01800D */  lui        $at, %hi(D_800CD5A8)
    /* 7D8CC 8007CCCC 3C09A460 */  lui        $t1, %hi(PI_BSD_DOM1_PGS_REG)
    /* 7D8D0 8007CCD0 A028D5A8 */  sb         $t0, %lo(D_800CD5A8)($at)
    /* 7D8D4 8007CCD4 8D2A001C */  lw         $t2, %lo(PI_BSD_DOM1_PGS_REG)($t1)
    /* 7D8D8 8007CCD8 3C01800D */  lui        $at, %hi(D_800CD5A6)
    /* 7D8DC 8007CCDC 3C0BA460 */  lui        $t3, %hi(PI_BSD_DOM1_RLS_REG)
    /* 7D8E0 8007CCE0 A02AD5A6 */  sb         $t2, %lo(D_800CD5A6)($at)
    /* 7D8E4 8007CCE4 8D6C0020 */  lw         $t4, %lo(PI_BSD_DOM1_RLS_REG)($t3)
    /* 7D8E8 8007CCE8 3C01800D */  lui        $at, %hi(D_800CD5A7)
    /* 7D8EC 8007CCEC 240D0007 */  addiu      $t5, $zero, 0x7
    /* 7D8F0 8007CCF0 A02CD5A7 */  sb         $t4, %lo(D_800CD5A7)($at)
    /* 7D8F4 8007CCF4 3C01800D */  lui        $at, %hi(D_800CD61C)
    /* 7D8F8 8007CCF8 A02DD61C */  sb         $t5, %lo(D_800CD61C)($at)
    /* 7D8FC 8007CCFC 3C0EA460 */  lui        $t6, %hi(PI_BSD_DOM2_LAT_REG)
    /* 7D900 8007CD00 8DCF0024 */  lw         $t7, %lo(PI_BSD_DOM2_LAT_REG)($t6)
    /* 7D904 8007CD04 3C01800D */  lui        $at, %hi(D_800CD61D)
    /* 7D908 8007CD08 3C18A460 */  lui        $t8, %hi(PI_BSD_DOM2_LWD_REG)
    /* 7D90C 8007CD0C A02FD61D */  sb         $t7, %lo(D_800CD61D)($at)
    /* 7D910 8007CD10 8F190028 */  lw         $t9, %lo(PI_BSD_DOM2_LWD_REG)($t8)
    /* 7D914 8007CD14 3C01800D */  lui        $at, %hi(D_800CD620)
    /* 7D918 8007CD18 3C08A460 */  lui        $t0, %hi(PI_BSD_DOM2_PGS_REG)
    /* 7D91C 8007CD1C A039D620 */  sb         $t9, %lo(D_800CD620)($at)
    /* 7D920 8007CD20 8D09002C */  lw         $t1, %lo(PI_BSD_DOM2_PGS_REG)($t0)
    /* 7D924 8007CD24 3C01800D */  lui        $at, %hi(D_800CD61E)
    /* 7D928 8007CD28 3C0AA460 */  lui        $t2, %hi(PI_BSD_DOM2_RLS_REG)
    /* 7D92C 8007CD2C A029D61E */  sb         $t1, %lo(D_800CD61E)($at)
    /* 7D930 8007CD30 8D4B0030 */  lw         $t3, %lo(PI_BSD_DOM2_RLS_REG)($t2)
    /* 7D934 8007CD34 3C01800D */  lui        $at, %hi(D_800CD61F)
    /* 7D938 8007CD38 03E00008 */  jr         $ra
    /* 7D93C 8007CD3C A02BD61F */   sb        $t3, %lo(D_800CD61F)($at)
endlabel __createSpeedParam

glabel osStartThread
    /* 7D940 8007CD40 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 7D944 8007CD44 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 7D948 8007CD48 AFA40028 */  sw         $a0, 0x28($sp)
    /* 7D94C 8007CD4C AFB10018 */  sw         $s1, 0x18($sp)
    /* 7D950 8007CD50 0C01FE90 */  jal        __osDisableInt
    /* 7D954 8007CD54 AFB00014 */   sw        $s0, 0x14($sp)
    /* 7D958 8007CD58 8FAE0028 */  lw         $t6, 0x28($sp)
    /* 7D95C 8007CD5C 24010001 */  addiu      $at, $zero, 0x1
    /* 7D960 8007CD60 00408025 */  or         $s0, $v0, $zero
    /* 7D964 8007CD64 95D10010 */  lhu        $s1, 0x10($t6)
    /* 7D968 8007CD68 1221000C */  beq        $s1, $at, .L8007CD9C
    /* 7D96C 8007CD6C 24010008 */   addiu     $at, $zero, 0x8
    /* 7D970 8007CD70 1621002A */  bne        $s1, $at, .L8007CE1C
    /* 7D974 8007CD74 00000000 */   nop
    /* 7D978 8007CD78 8FB80028 */  lw         $t8, 0x28($sp)
    /* 7D97C 8007CD7C 240F0002 */  addiu      $t7, $zero, 0x2
    /* 7D980 8007CD80 3C048009 */  lui        $a0, %hi(D_80097ED8)
    /* 7D984 8007CD84 A70F0010 */  sh         $t7, 0x10($t8)
    /* 7D988 8007CD88 8FA50028 */  lw         $a1, 0x28($sp)
    /* 7D98C 8007CD8C 0C020307 */  jal        __osEnqueueThread
    /* 7D990 8007CD90 24847ED8 */   addiu     $a0, $a0, %lo(D_80097ED8)
    /* 7D994 8007CD94 10000021 */  b          .L8007CE1C
    /* 7D998 8007CD98 00000000 */   nop
  .L8007CD9C:
    /* 7D99C 8007CD9C 8FB90028 */  lw         $t9, 0x28($sp)
    /* 7D9A0 8007CDA0 8F280008 */  lw         $t0, 0x8($t9)
    /* 7D9A4 8007CDA4 11000005 */  beqz       $t0, .L8007CDBC
    /* 7D9A8 8007CDA8 00000000 */   nop
    /* 7D9AC 8007CDAC 3C098009 */  lui        $t1, %hi(D_80097ED8)
    /* 7D9B0 8007CDB0 25297ED8 */  addiu      $t1, $t1, %lo(D_80097ED8)
    /* 7D9B4 8007CDB4 1509000A */  bne        $t0, $t1, .L8007CDE0
    /* 7D9B8 8007CDB8 00000000 */   nop
  .L8007CDBC:
    /* 7D9BC 8007CDBC 8FAB0028 */  lw         $t3, 0x28($sp)
    /* 7D9C0 8007CDC0 240A0002 */  addiu      $t2, $zero, 0x2
    /* 7D9C4 8007CDC4 3C048009 */  lui        $a0, %hi(D_80097ED8)
    /* 7D9C8 8007CDC8 A56A0010 */  sh         $t2, 0x10($t3)
    /* 7D9CC 8007CDCC 8FA50028 */  lw         $a1, 0x28($sp)
    /* 7D9D0 8007CDD0 0C020307 */  jal        __osEnqueueThread
    /* 7D9D4 8007CDD4 24847ED8 */   addiu     $a0, $a0, %lo(D_80097ED8)
    /* 7D9D8 8007CDD8 10000010 */  b          .L8007CE1C
    /* 7D9DC 8007CDDC 00000000 */   nop
  .L8007CDE0:
    /* 7D9E0 8007CDE0 8FAD0028 */  lw         $t5, 0x28($sp)
    /* 7D9E4 8007CDE4 240C0008 */  addiu      $t4, $zero, 0x8
    /* 7D9E8 8007CDE8 A5AC0010 */  sh         $t4, 0x10($t5)
    /* 7D9EC 8007CDEC 8FAE0028 */  lw         $t6, 0x28($sp)
    /* 7D9F0 8007CDF0 8DC40008 */  lw         $a0, 0x8($t6)
    /* 7D9F4 8007CDF4 0C020307 */  jal        __osEnqueueThread
    /* 7D9F8 8007CDF8 01C02825 */   or        $a1, $t6, $zero
    /* 7D9FC 8007CDFC 8FAF0028 */  lw         $t7, 0x28($sp)
    /* 7DA00 8007CE00 0C020319 */  jal        __osPopThread
    /* 7DA04 8007CE04 8DE40008 */   lw        $a0, 0x8($t7)
    /* 7DA08 8007CE08 00408825 */  or         $s1, $v0, $zero
    /* 7DA0C 8007CE0C 3C048009 */  lui        $a0, %hi(D_80097ED8)
    /* 7DA10 8007CE10 24847ED8 */  addiu      $a0, $a0, %lo(D_80097ED8)
    /* 7DA14 8007CE14 0C020307 */  jal        __osEnqueueThread
    /* 7DA18 8007CE18 02202825 */   or        $a1, $s1, $zero
  .L8007CE1C:
    /* 7DA1C 8007CE1C 3C188009 */  lui        $t8, %hi(D_80097EE0)
    /* 7DA20 8007CE20 8F187EE0 */  lw         $t8, %lo(D_80097EE0)($t8)
    /* 7DA24 8007CE24 17000005 */  bnez       $t8, .L8007CE3C
    /* 7DA28 8007CE28 00000000 */   nop
    /* 7DA2C 8007CE2C 0C02031D */  jal        __osDispatchThread
    /* 7DA30 8007CE30 00000000 */   nop
    /* 7DA34 8007CE34 1000000F */  b          .L8007CE74
    /* 7DA38 8007CE38 00000000 */   nop
  .L8007CE3C:
    /* 7DA3C 8007CE3C 3C198009 */  lui        $t9, %hi(D_80097EE0)
    /* 7DA40 8007CE40 3C098009 */  lui        $t1, %hi(D_80097ED8)
    /* 7DA44 8007CE44 8D297ED8 */  lw         $t1, %lo(D_80097ED8)($t1)
    /* 7DA48 8007CE48 8F397EE0 */  lw         $t9, %lo(D_80097EE0)($t9)
    /* 7DA4C 8007CE4C 8D2A0004 */  lw         $t2, 0x4($t1)
    /* 7DA50 8007CE50 8F280004 */  lw         $t0, 0x4($t9)
    /* 7DA54 8007CE54 010A082A */  slt        $at, $t0, $t2
    /* 7DA58 8007CE58 10200006 */  beqz       $at, .L8007CE74
    /* 7DA5C 8007CE5C 00000000 */   nop
    /* 7DA60 8007CE60 240B0002 */  addiu      $t3, $zero, 0x2
    /* 7DA64 8007CE64 3C048009 */  lui        $a0, %hi(D_80097ED8)
    /* 7DA68 8007CE68 A72B0010 */  sh         $t3, 0x10($t9)
    /* 7DA6C 8007CE6C 0C0202C7 */  jal        __osEnqueueAndYield
    /* 7DA70 8007CE70 24847ED8 */   addiu     $a0, $a0, %lo(D_80097ED8)
  .L8007CE74:
    /* 7DA74 8007CE74 0C01FEAC */  jal        __osRestoreInt
    /* 7DA78 8007CE78 02002025 */   or        $a0, $s0, $zero
    /* 7DA7C 8007CE7C 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 7DA80 8007CE80 8FB00014 */  lw         $s0, 0x14($sp)
    /* 7DA84 8007CE84 8FB10018 */  lw         $s1, 0x18($sp)
    /* 7DA88 8007CE88 03E00008 */  jr         $ra
    /* 7DA8C 8007CE8C 27BD0028 */   addiu     $sp, $sp, 0x28
endlabel osStartThread

glabel osSetThreadPri
    /* 7DA90 8007CE90 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 7DA94 8007CE94 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 7DA98 8007CE98 AFA40028 */  sw         $a0, 0x28($sp)
    /* 7DA9C 8007CE9C AFA5002C */  sw         $a1, 0x2C($sp)
    /* 7DAA0 8007CEA0 0C01FE90 */  jal        __osDisableInt
    /* 7DAA4 8007CEA4 AFB00018 */   sw        $s0, 0x18($sp)
    /* 7DAA8 8007CEA8 8FAE0028 */  lw         $t6, 0x28($sp)
    /* 7DAAC 8007CEAC 00408025 */  or         $s0, $v0, $zero
    /* 7DAB0 8007CEB0 15C00004 */  bnez       $t6, .L8007CEC4
    /* 7DAB4 8007CEB4 00000000 */   nop
    /* 7DAB8 8007CEB8 3C0F8009 */  lui        $t7, %hi(D_80097EE0)
    /* 7DABC 8007CEBC 8DEF7EE0 */  lw         $t7, %lo(D_80097EE0)($t7)
    /* 7DAC0 8007CEC0 AFAF0028 */  sw         $t7, 0x28($sp)
  .L8007CEC4:
    /* 7DAC4 8007CEC4 8FB80028 */  lw         $t8, 0x28($sp)
    /* 7DAC8 8007CEC8 8FA8002C */  lw         $t0, 0x2C($sp)
    /* 7DACC 8007CECC 8F190004 */  lw         $t9, 0x4($t8)
    /* 7DAD0 8007CED0 13280020 */  beq        $t9, $t0, .L8007CF54
    /* 7DAD4 8007CED4 00000000 */   nop
    /* 7DAD8 8007CED8 AF080004 */  sw         $t0, 0x4($t8)
    /* 7DADC 8007CEDC 3C0A8009 */  lui        $t2, %hi(D_80097EE0)
    /* 7DAE0 8007CEE0 8D4A7EE0 */  lw         $t2, %lo(D_80097EE0)($t2)
    /* 7DAE4 8007CEE4 8FA90028 */  lw         $t1, 0x28($sp)
    /* 7DAE8 8007CEE8 112A000C */  beq        $t1, $t2, .L8007CF1C
    /* 7DAEC 8007CEEC 00000000 */   nop
    /* 7DAF0 8007CEF0 952B0010 */  lhu        $t3, 0x10($t1)
    /* 7DAF4 8007CEF4 24010001 */  addiu      $at, $zero, 0x1
    /* 7DAF8 8007CEF8 11610008 */  beq        $t3, $at, .L8007CF1C
    /* 7DAFC 8007CEFC 00000000 */   nop
    /* 7DB00 8007CF00 8D240008 */  lw         $a0, 0x8($t1)
    /* 7DB04 8007CF04 0C020014 */  jal        __osDequeueThread
    /* 7DB08 8007CF08 01202825 */   or        $a1, $t1, $zero
    /* 7DB0C 8007CF0C 8FAC0028 */  lw         $t4, 0x28($sp)
    /* 7DB10 8007CF10 8D840008 */  lw         $a0, 0x8($t4)
    /* 7DB14 8007CF14 0C020307 */  jal        __osEnqueueThread
    /* 7DB18 8007CF18 01802825 */   or        $a1, $t4, $zero
  .L8007CF1C:
    /* 7DB1C 8007CF1C 3C0D8009 */  lui        $t5, %hi(D_80097EE0)
    /* 7DB20 8007CF20 3C0F8009 */  lui        $t7, %hi(D_80097ED8)
    /* 7DB24 8007CF24 8DEF7ED8 */  lw         $t7, %lo(D_80097ED8)($t7)
    /* 7DB28 8007CF28 8DAD7EE0 */  lw         $t5, %lo(D_80097EE0)($t5)
    /* 7DB2C 8007CF2C 8DF90004 */  lw         $t9, 0x4($t7)
    /* 7DB30 8007CF30 8DAE0004 */  lw         $t6, 0x4($t5)
    /* 7DB34 8007CF34 01D9082A */  slt        $at, $t6, $t9
    /* 7DB38 8007CF38 10200006 */  beqz       $at, .L8007CF54
    /* 7DB3C 8007CF3C 00000000 */   nop
    /* 7DB40 8007CF40 24080002 */  addiu      $t0, $zero, 0x2
    /* 7DB44 8007CF44 3C048009 */  lui        $a0, %hi(D_80097ED8)
    /* 7DB48 8007CF48 A5A80010 */  sh         $t0, 0x10($t5)
    /* 7DB4C 8007CF4C 0C0202C7 */  jal        __osEnqueueAndYield
    /* 7DB50 8007CF50 24847ED8 */   addiu     $a0, $a0, %lo(D_80097ED8)
  .L8007CF54:
    /* 7DB54 8007CF54 0C01FEAC */  jal        __osRestoreInt
    /* 7DB58 8007CF58 02002025 */   or        $a0, $s0, $zero
    /* 7DB5C 8007CF5C 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 7DB60 8007CF60 8FB00018 */  lw         $s0, 0x18($sp)
    /* 7DB64 8007CF64 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 7DB68 8007CF68 03E00008 */  jr         $ra
    /* 7DB6C 8007CF6C 00000000 */   nop
endlabel osSetThreadPri
    /* 7DB70 8007CF70 00000000 */  nop
    /* 7DB74 8007CF74 00000000 */  nop
    /* 7DB78 8007CF78 00000000 */  nop
    /* 7DB7C 8007CF7C 00000000 */  nop
    /* 7DB80 8007CF80 00000000 */  nop
    /* 7DB84 8007CF84 00000000 */  nop
    /* 7DB88 8007CF88 00000000 */  nop
    /* 7DB8C 8007CF8C 00000000 */  nop
    /* 7DB90 8007CF90 00000000 */  nop
    /* 7DB94 8007CF94 00000000 */  nop
    /* 7DB98 8007CF98 00000000 */  nop
    /* 7DB9C 8007CF9C 00000000 */  nop
    /* 7DBA0 8007CFA0 00000000 */  nop
    /* 7DBA4 8007CFA4 00000000 */  nop
    /* 7DBA8 8007CFA8 00000000 */  nop
    /* 7DBAC 8007CFAC 00000000 */  nop
    /* 7DBB0 8007CFB0 00000000 */  nop
    /* 7DBB4 8007CFB4 00000000 */  nop
    /* 7DBB8 8007CFB8 00000000 */  nop
    /* 7DBBC 8007CFBC 00000000 */  nop
    /* 7DBC0 8007CFC0 00000000 */  nop
    /* 7DBC4 8007CFC4 00000000 */  nop
    /* 7DBC8 8007CFC8 00000000 */  nop
    /* 7DBCC 8007CFCC 00000000 */  nop
