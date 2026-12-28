.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel __ull_rshift
    /* 7F8F0 8007ECF0 AFA40000 */  sw         $a0, 0x0($sp)
    /* 7F8F4 8007ECF4 AFA50004 */  sw         $a1, 0x4($sp)
    /* 7F8F8 8007ECF8 AFA60008 */  sw         $a2, 0x8($sp)
    /* 7F8FC 8007ECFC AFA7000C */  sw         $a3, 0xC($sp)
    /* 7F900 8007ED00 DFAF0008 */  ld         $t7, 0x8($sp)
    /* 7F904 8007ED04 DFAE0000 */  ld         $t6, 0x0($sp)
    /* 7F908 8007ED08 01EE1016 */  dsrlv      $v0, $t6, $t7
    /* 7F90C 8007ED0C 0002183C */  dsll32     $v1, $v0, 0
    /* 7F910 8007ED10 0003183F */  dsra32     $v1, $v1, 0
    /* 7F914 8007ED14 03E00008 */  jr         $ra
    /* 7F918 8007ED18 0002103F */   dsra32    $v0, $v0, 0
endlabel __ull_rshift

glabel __ull_rem
    /* 7F91C 8007ED1C AFA40000 */  sw         $a0, 0x0($sp)
    /* 7F920 8007ED20 AFA50004 */  sw         $a1, 0x4($sp)
    /* 7F924 8007ED24 AFA60008 */  sw         $a2, 0x8($sp)
    /* 7F928 8007ED28 AFA7000C */  sw         $a3, 0xC($sp)
    /* 7F92C 8007ED2C DFAF0008 */  ld         $t7, 0x8($sp)
    /* 7F930 8007ED30 DFAE0000 */  ld         $t6, 0x0($sp)
    /* 7F934 8007ED34 01CF001F */  ddivu      $zero, $t6, $t7
    /* 7F938 8007ED38 15E00002 */  bnez       $t7, .L8007ED44
    /* 7F93C 8007ED3C 00000000 */   nop
    /* 7F940 8007ED40 0007000D */  break      7
  .L8007ED44:
    /* 7F944 8007ED44 00001010 */  mfhi       $v0
    /* 7F948 8007ED48 0002183C */  dsll32     $v1, $v0, 0
    /* 7F94C 8007ED4C 0003183F */  dsra32     $v1, $v1, 0
    /* 7F950 8007ED50 03E00008 */  jr         $ra
    /* 7F954 8007ED54 0002103F */   dsra32    $v0, $v0, 0
endlabel __ull_rem

glabel __ull_div
    /* 7F958 8007ED58 AFA40000 */  sw         $a0, 0x0($sp)
    /* 7F95C 8007ED5C AFA50004 */  sw         $a1, 0x4($sp)
    /* 7F960 8007ED60 AFA60008 */  sw         $a2, 0x8($sp)
    /* 7F964 8007ED64 AFA7000C */  sw         $a3, 0xC($sp)
    /* 7F968 8007ED68 DFAF0008 */  ld         $t7, 0x8($sp)
    /* 7F96C 8007ED6C DFAE0000 */  ld         $t6, 0x0($sp)
    /* 7F970 8007ED70 01CF001F */  ddivu      $zero, $t6, $t7
    /* 7F974 8007ED74 15E00002 */  bnez       $t7, .L8007ED80
    /* 7F978 8007ED78 00000000 */   nop
    /* 7F97C 8007ED7C 0007000D */  break      7
  .L8007ED80:
    /* 7F980 8007ED80 00001012 */  mflo       $v0
    /* 7F984 8007ED84 0002183C */  dsll32     $v1, $v0, 0
    /* 7F988 8007ED88 0003183F */  dsra32     $v1, $v1, 0
    /* 7F98C 8007ED8C 03E00008 */  jr         $ra
    /* 7F990 8007ED90 0002103F */   dsra32    $v0, $v0, 0
endlabel __ull_div

glabel __ll_lshift
    /* 7F994 8007ED94 AFA40000 */  sw         $a0, 0x0($sp)
    /* 7F998 8007ED98 AFA50004 */  sw         $a1, 0x4($sp)
    /* 7F99C 8007ED9C AFA60008 */  sw         $a2, 0x8($sp)
    /* 7F9A0 8007EDA0 AFA7000C */  sw         $a3, 0xC($sp)
    /* 7F9A4 8007EDA4 DFAF0008 */  ld         $t7, 0x8($sp)
    /* 7F9A8 8007EDA8 DFAE0000 */  ld         $t6, 0x0($sp)
    /* 7F9AC 8007EDAC 01EE1014 */  dsllv      $v0, $t6, $t7
    /* 7F9B0 8007EDB0 0002183C */  dsll32     $v1, $v0, 0
    /* 7F9B4 8007EDB4 0003183F */  dsra32     $v1, $v1, 0
    /* 7F9B8 8007EDB8 03E00008 */  jr         $ra
    /* 7F9BC 8007EDBC 0002103F */   dsra32    $v0, $v0, 0
endlabel __ll_lshift

glabel __ll_rem
    /* 7F9C0 8007EDC0 AFA40000 */  sw         $a0, 0x0($sp)
    /* 7F9C4 8007EDC4 AFA50004 */  sw         $a1, 0x4($sp)
    /* 7F9C8 8007EDC8 AFA60008 */  sw         $a2, 0x8($sp)
    /* 7F9CC 8007EDCC AFA7000C */  sw         $a3, 0xC($sp)
    /* 7F9D0 8007EDD0 DFAF0008 */  ld         $t7, 0x8($sp)
    /* 7F9D4 8007EDD4 DFAE0000 */  ld         $t6, 0x0($sp)
    /* 7F9D8 8007EDD8 01CF001F */  ddivu      $zero, $t6, $t7
    /* 7F9DC 8007EDDC 15E00002 */  bnez       $t7, .L8007EDE8
    /* 7F9E0 8007EDE0 00000000 */   nop
    /* 7F9E4 8007EDE4 0007000D */  break      7
  .L8007EDE8:
    /* 7F9E8 8007EDE8 00001010 */  mfhi       $v0
    /* 7F9EC 8007EDEC 0002183C */  dsll32     $v1, $v0, 0
    /* 7F9F0 8007EDF0 0003183F */  dsra32     $v1, $v1, 0
    /* 7F9F4 8007EDF4 03E00008 */  jr         $ra
    /* 7F9F8 8007EDF8 0002103F */   dsra32    $v0, $v0, 0
endlabel __ll_rem

glabel __ll_div
    /* 7F9FC 8007EDFC AFA40000 */  sw         $a0, 0x0($sp)
    /* 7FA00 8007EE00 AFA50004 */  sw         $a1, 0x4($sp)
    /* 7FA04 8007EE04 AFA60008 */  sw         $a2, 0x8($sp)
    /* 7FA08 8007EE08 AFA7000C */  sw         $a3, 0xC($sp)
    /* 7FA0C 8007EE0C DFAF0008 */  ld         $t7, 0x8($sp)
    /* 7FA10 8007EE10 DFAE0000 */  ld         $t6, 0x0($sp)
    /* 7FA14 8007EE14 01CF001E */  ddiv       $zero, $t6, $t7
    /* 7FA18 8007EE18 00000000 */  nop
    /* 7FA1C 8007EE1C 15E00002 */  bnez       $t7, .L8007EE28
    /* 7FA20 8007EE20 00000000 */   nop
    /* 7FA24 8007EE24 0007000D */  break      7
  .L8007EE28:
    /* 7FA28 8007EE28 6401FFFF */  daddiu     $at, $zero, -0x1
    /* 7FA2C 8007EE2C 15E10005 */  bne        $t7, $at, .L8007EE44
    /* 7FA30 8007EE30 64010001 */   daddiu    $at, $zero, 0x1
    /* 7FA34 8007EE34 00010FFC */  dsll32     $at, $at, 31
    /* 7FA38 8007EE38 15C10002 */  bne        $t6, $at, .L8007EE44
    /* 7FA3C 8007EE3C 00000000 */   nop
    /* 7FA40 8007EE40 0006000D */  break      6
  .L8007EE44:
    /* 7FA44 8007EE44 00001012 */  mflo       $v0
    /* 7FA48 8007EE48 0002183C */  dsll32     $v1, $v0, 0
    /* 7FA4C 8007EE4C 0003183F */  dsra32     $v1, $v1, 0
    /* 7FA50 8007EE50 03E00008 */  jr         $ra
    /* 7FA54 8007EE54 0002103F */   dsra32    $v0, $v0, 0
endlabel __ll_div

glabel __ll_mul
    /* 7FA58 8007EE58 AFA40000 */  sw         $a0, 0x0($sp)
    /* 7FA5C 8007EE5C AFA50004 */  sw         $a1, 0x4($sp)
    /* 7FA60 8007EE60 AFA60008 */  sw         $a2, 0x8($sp)
    /* 7FA64 8007EE64 AFA7000C */  sw         $a3, 0xC($sp)
    /* 7FA68 8007EE68 DFAF0008 */  ld         $t7, 0x8($sp)
    /* 7FA6C 8007EE6C DFAE0000 */  ld         $t6, 0x0($sp)
    /* 7FA70 8007EE70 01CF001D */  dmultu     $t6, $t7
    /* 7FA74 8007EE74 00001012 */  mflo       $v0
    /* 7FA78 8007EE78 0002183C */  dsll32     $v1, $v0, 0
    /* 7FA7C 8007EE7C 0003183F */  dsra32     $v1, $v1, 0
    /* 7FA80 8007EE80 03E00008 */  jr         $ra
    /* 7FA84 8007EE84 0002103F */   dsra32    $v0, $v0, 0
endlabel __ll_mul

glabel __ull_divremi
    /* 7FA88 8007EE88 87AF0012 */  lh         $t7, 0x12($sp)
    /* 7FA8C 8007EE8C AFA60008 */  sw         $a2, 0x8($sp)
    /* 7FA90 8007EE90 AFA7000C */  sw         $a3, 0xC($sp)
    /* 7FA94 8007EE94 DFAE0008 */  ld         $t6, 0x8($sp)
    /* 7FA98 8007EE98 01E0C025 */  or         $t8, $t7, $zero
    /* 7FA9C 8007EE9C 0300C825 */  or         $t9, $t8, $zero
    /* 7FAA0 8007EEA0 01D9001F */  ddivu      $zero, $t6, $t9
    /* 7FAA4 8007EEA4 17200002 */  bnez       $t9, .L8007EEB0
    /* 7FAA8 8007EEA8 00000000 */   nop
    /* 7FAAC 8007EEAC 0007000D */  break      7
  .L8007EEB0:
    /* 7FAB0 8007EEB0 00004012 */  mflo       $t0
    /* 7FAB4 8007EEB4 FC880000 */  sd         $t0, 0x0($a0)
    /* 7FAB8 8007EEB8 87AA0012 */  lh         $t2, 0x12($sp)
    /* 7FABC 8007EEBC DFA90008 */  ld         $t1, 0x8($sp)
    /* 7FAC0 8007EEC0 01405825 */  or         $t3, $t2, $zero
    /* 7FAC4 8007EEC4 01606025 */  or         $t4, $t3, $zero
    /* 7FAC8 8007EEC8 012C001F */  ddivu      $zero, $t1, $t4
    /* 7FACC 8007EECC 15800002 */  bnez       $t4, .L8007EED8
    /* 7FAD0 8007EED0 00000000 */   nop
    /* 7FAD4 8007EED4 0007000D */  break      7
  .L8007EED8:
    /* 7FAD8 8007EED8 00006810 */  mfhi       $t5
    /* 7FADC 8007EEDC FCAD0000 */  sd         $t5, 0x0($a1)
    /* 7FAE0 8007EEE0 03E00008 */  jr         $ra
    /* 7FAE4 8007EEE4 00000000 */   nop
endlabel __ull_divremi

glabel __ll_mod
    /* 7FAE8 8007EEE8 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 7FAEC 8007EEEC AFA40008 */  sw         $a0, 0x8($sp)
    /* 7FAF0 8007EEF0 AFA5000C */  sw         $a1, 0xC($sp)
    /* 7FAF4 8007EEF4 AFA60010 */  sw         $a2, 0x10($sp)
    /* 7FAF8 8007EEF8 AFA70014 */  sw         $a3, 0x14($sp)
    /* 7FAFC 8007EEFC DFAF0010 */  ld         $t7, 0x10($sp)
    /* 7FB00 8007EF00 DFAE0008 */  ld         $t6, 0x8($sp)
    /* 7FB04 8007EF04 01CF001E */  ddiv       $zero, $t6, $t7
    /* 7FB08 8007EF08 00000000 */  nop
    /* 7FB0C 8007EF0C 15E00002 */  bnez       $t7, .L8007EF18
    /* 7FB10 8007EF10 00000000 */   nop
    /* 7FB14 8007EF14 0007000D */  break      7
  .L8007EF18:
    /* 7FB18 8007EF18 6401FFFF */  daddiu     $at, $zero, -0x1
    /* 7FB1C 8007EF1C 15E10005 */  bne        $t7, $at, .L8007EF34
    /* 7FB20 8007EF20 64010001 */   daddiu    $at, $zero, 0x1
    /* 7FB24 8007EF24 00010FFC */  dsll32     $at, $at, 31
    /* 7FB28 8007EF28 15C10002 */  bne        $t6, $at, .L8007EF34
    /* 7FB2C 8007EF2C 00000000 */   nop
    /* 7FB30 8007EF30 0006000D */  break      6
  .L8007EF34:
    /* 7FB34 8007EF34 0000C010 */  mfhi       $t8
    /* 7FB38 8007EF38 FFB80000 */  sd         $t8, 0x0($sp)
    /* 7FB3C 8007EF3C 07010003 */  bgez       $t8, .L8007EF4C
    /* 7FB40 8007EF40 00000000 */   nop
    /* 7FB44 8007EF44 1DE00007 */  bgtz       $t7, .L8007EF64
    /* 7FB48 8007EF48 00000000 */   nop
  .L8007EF4C:
    /* 7FB4C 8007EF4C DFB90000 */  ld         $t9, 0x0($sp)
    /* 7FB50 8007EF50 1B200008 */  blez       $t9, .L8007EF74
    /* 7FB54 8007EF54 00000000 */   nop
    /* 7FB58 8007EF58 DFA80010 */  ld         $t0, 0x10($sp)
    /* 7FB5C 8007EF5C 05010005 */  bgez       $t0, .L8007EF74
    /* 7FB60 8007EF60 00000000 */   nop
  .L8007EF64:
    /* 7FB64 8007EF64 DFA90000 */  ld         $t1, 0x0($sp)
    /* 7FB68 8007EF68 DFAA0010 */  ld         $t2, 0x10($sp)
    /* 7FB6C 8007EF6C 012A582D */  daddu      $t3, $t1, $t2
    /* 7FB70 8007EF70 FFAB0000 */  sd         $t3, 0x0($sp)
  .L8007EF74:
    /* 7FB74 8007EF74 8FA20000 */  lw         $v0, 0x0($sp)
    /* 7FB78 8007EF78 8FA30004 */  lw         $v1, 0x4($sp)
    /* 7FB7C 8007EF7C 03E00008 */  jr         $ra
    /* 7FB80 8007EF80 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel __ll_mod

glabel __ll_rshift
    /* 7FB84 8007EF84 AFA40000 */  sw         $a0, 0x0($sp)
    /* 7FB88 8007EF88 AFA50004 */  sw         $a1, 0x4($sp)
    /* 7FB8C 8007EF8C AFA60008 */  sw         $a2, 0x8($sp)
    /* 7FB90 8007EF90 AFA7000C */  sw         $a3, 0xC($sp)
    /* 7FB94 8007EF94 DFAF0008 */  ld         $t7, 0x8($sp)
    /* 7FB98 8007EF98 DFAE0000 */  ld         $t6, 0x0($sp)
    /* 7FB9C 8007EF9C 01EE1017 */  dsrav      $v0, $t6, $t7
    /* 7FBA0 8007EFA0 0002183C */  dsll32     $v1, $v0, 0
    /* 7FBA4 8007EFA4 0003183F */  dsra32     $v1, $v1, 0
    /* 7FBA8 8007EFA8 03E00008 */  jr         $ra
    /* 7FBAC 8007EFAC 0002103F */   dsra32    $v0, $v0, 0
endlabel __ll_rshift

/* Handwritten function */

glabel osGetCount
    /* 7FBB0 8007EFB0 40024800 */  mfc0       $v0, $9 /* handwritten instruction */
    /* 7FBB4 8007EFB4 03E00008 */  jr         $ra
    /* 7FBB8 8007EFB8 00000000 */   nop
endlabel osGetCount
    /* 7FBBC 8007EFBC 00000000 */  nop
