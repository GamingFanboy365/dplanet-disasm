.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Handwritten function */

/* DKR 100%. */
glabel rzipInflateBlock
    /* 3B750 8003AB50 3C0B800B */  lui        $t3, %hi(D_800B4934)
    /* 3B754 8003AB54 8D6B4934 */  lw         $t3, %lo(D_800B4934)($t3)
    /* 3B758 8003AB58 3C01800B */  lui        $at, %hi(D_800B4938)
    /* 3B75C 8003AB5C AC204938 */  sw         $zero, %lo(D_800B4938)($at)
    /* 3B760 8003AB60 24080001 */  addiu      $t0, $zero, 0x1
    /* 3B764 8003AB64 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 3B768 8003AB68 3C0C8009 */  lui        $t4, %hi(D_800918B8)
    /* 3B76C 8003AB6C 3C0A800B */  lui        $t2, %hi(D_800B4930)
    /* 3B770 8003AB70 0168082B */  sltu       $at, $t3, $t0
    /* 3B774 8003AB74 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 3B778 8003AB78 AFB00018 */  sw         $s0, 0x18($sp)
    /* 3B77C 8003AB7C 8D8C18B8 */  lw         $t4, %lo(D_800918B8)($t4)
    /* 3B780 8003AB80 10200008 */  beqz       $at, .L8003ABA4
    /* 3B784 8003AB84 8D4A4930 */   lw        $t2, %lo(D_800B4930)($t2)
  .L8003AB88:
    /* 3B788 8003AB88 91820000 */  lbu        $v0, 0x0($t4)
    /* 3B78C 8003AB8C 258C0001 */  addiu      $t4, $t4, 0x1
    /* 3B790 8003AB90 01621004 */  sllv       $v0, $v0, $t3
    /* 3B794 8003AB94 256B0008 */  addiu      $t3, $t3, 0x8
    /* 3B798 8003AB98 0168082A */  slt        $at, $t3, $t0
    /* 3B79C 8003AB9C 1420FFFA */  bnez       $at, .L8003AB88
    /* 3B7A0 8003ABA0 01425025 */   or        $t2, $t2, $v0
  .L8003ABA4:
    /* 3B7A4 8003ABA4 31500001 */  andi       $s0, $t2, 0x1
    /* 3B7A8 8003ABA8 010A5006 */  srlv       $t2, $t2, $t0
    /* 3B7AC 8003ABAC 01685822 */  sub        $t3, $t3, $t0 /* handwritten instruction */
    /* 3B7B0 8003ABB0 24080002 */  addiu      $t0, $zero, 0x2
    /* 3B7B4 8003ABB4 0168082B */  sltu       $at, $t3, $t0
    /* 3B7B8 8003ABB8 10200008 */  beqz       $at, .L8003ABDC
    /* 3B7BC 8003ABBC 00000000 */   nop
  .L8003ABC0:
    /* 3B7C0 8003ABC0 91820000 */  lbu        $v0, 0x0($t4)
    /* 3B7C4 8003ABC4 258C0001 */  addiu      $t4, $t4, 0x1
    /* 3B7C8 8003ABC8 01621004 */  sllv       $v0, $v0, $t3
    /* 3B7CC 8003ABCC 256B0008 */  addiu      $t3, $t3, 0x8
    /* 3B7D0 8003ABD0 0168082A */  slt        $at, $t3, $t0
    /* 3B7D4 8003ABD4 1420FFFA */  bnez       $at, .L8003ABC0
    /* 3B7D8 8003ABD8 01425025 */   or        $t2, $t2, $v0
  .L8003ABDC:
    /* 3B7DC 8003ABDC 3C018009 */  lui        $at, %hi(D_800918B8)
    /* 3B7E0 8003ABE0 31490003 */  andi       $t1, $t2, 0x3
    /* 3B7E4 8003ABE4 AC2C18B8 */  sw         $t4, %lo(D_800918B8)($at)
    /* 3B7E8 8003ABE8 010A5006 */  srlv       $t2, $t2, $t0
    /* 3B7EC 8003ABEC 3C01800B */  lui        $at, %hi(D_800B4930)
    /* 3B7F0 8003ABF0 AC2A4930 */  sw         $t2, %lo(D_800B4930)($at)
    /* 3B7F4 8003ABF4 01685822 */  sub        $t3, $t3, $t0 /* handwritten instruction */
    /* 3B7F8 8003ABF8 3C01800B */  lui        $at, %hi(D_800B4934)
    /* 3B7FC 8003ABFC AC2B4934 */  sw         $t3, %lo(D_800B4934)($at)
    /* 3B800 8003AC00 24010002 */  addiu      $at, $zero, 0x2
    /* 3B804 8003AC04 1121000B */  beq        $t1, $at, .L8003AC34
    /* 3B808 8003AC08 24010001 */   addiu     $at, $zero, 0x1
    /* 3B80C 8003AC0C 11210005 */  beq        $t1, $at, .L8003AC24
    /* 3B810 8003AC10 00000000 */   nop
    /* 3B814 8003AC14 0C00EC71 */  jal        rzipInflateStored
    /* 3B818 8003AC18 00000000 */   nop
    /* 3B81C 8003AC1C 0800EB0F */  j          func_8003AC3C
    /* 3B820 8003AC20 00000000 */   nop
  .L8003AC24:
    /* 3B824 8003AC24 0C00EC1B */  jal        rzipInflateFixed
    /* 3B828 8003AC28 00000000 */   nop
    /* 3B82C 8003AC2C 0800EB0F */  j          func_8003AC3C
    /* 3B830 8003AC30 00000000 */   nop
  .L8003AC34:
    /* 3B834 8003AC34 0C00EB15 */  jal        rzipInflateDynamic
    /* 3B838 8003AC38 00000000 */   nop
  alabel func_8003AC3C
    /* 3B83C 8003AC3C 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 3B840 8003AC40 24020001 */  addiu      $v0, $zero, 0x1
    /* 3B844 8003AC44 00501022 */  sub        $v0, $v0, $s0 /* handwritten instruction */
    /* 3B848 8003AC48 8FB00018 */  lw         $s0, 0x18($sp)
    /* 3B84C 8003AC4C 03E00008 */  jr         $ra
    /* 3B850 8003AC50 27BD0020 */   addiu     $sp, $sp, 0x20
endlabel rzipInflateBlock

/* Handwritten function */

/* DKR 100%. */
glabel rzipInflateDynamic
    /* 3B854 8003AC54 27BDFAC0 */  addiu      $sp, $sp, -0x540
    /* 3B858 8003AC58 AFB30028 */  sw         $s3, 0x28($sp)
    /* 3B85C 8003AC5C 3C13800B */  lui        $s3, %hi(D_800B4934)
    /* 3B860 8003AC60 8E734934 */  lw         $s3, %lo(D_800B4934)($s3)
    /* 3B864 8003AC64 AFB4002C */  sw         $s4, 0x2C($sp)
    /* 3B868 8003AC68 AFB20024 */  sw         $s2, 0x24($sp)
    /* 3B86C 8003AC6C 24080005 */  addiu      $t0, $zero, 0x5
    /* 3B870 8003AC70 3C148009 */  lui        $s4, %hi(D_800918B8)
    /* 3B874 8003AC74 3C12800B */  lui        $s2, %hi(D_800B4930)
    /* 3B878 8003AC78 0268082B */  sltu       $at, $s3, $t0
    /* 3B87C 8003AC7C AFBF0030 */  sw         $ra, 0x30($sp)
    /* 3B880 8003AC80 AFB10020 */  sw         $s1, 0x20($sp)
    /* 3B884 8003AC84 AFB0001C */  sw         $s0, 0x1C($sp)
    /* 3B888 8003AC88 8E9418B8 */  lw         $s4, %lo(D_800918B8)($s4)
    /* 3B88C 8003AC8C 10200008 */  beqz       $at, .L8003ACB0
    /* 3B890 8003AC90 8E524930 */   lw        $s2, %lo(D_800B4930)($s2)
  .L8003AC94:
    /* 3B894 8003AC94 92820000 */  lbu        $v0, 0x0($s4)
    /* 3B898 8003AC98 26940001 */  addiu      $s4, $s4, 0x1
    /* 3B89C 8003AC9C 02621004 */  sllv       $v0, $v0, $s3
    /* 3B8A0 8003ACA0 26730008 */  addiu      $s3, $s3, 0x8
    /* 3B8A4 8003ACA4 0268082A */  slt        $at, $s3, $t0
    /* 3B8A8 8003ACA8 1420FFFA */  bnez       $at, .L8003AC94
    /* 3B8AC 8003ACAC 02429025 */   or        $s2, $s2, $v0
  .L8003ACB0:
    /* 3B8B0 8003ACB0 02689822 */  sub        $s3, $s3, $t0 /* handwritten instruction */
    /* 3B8B4 8003ACB4 3251001F */  andi       $s1, $s2, 0x1F
    /* 3B8B8 8003ACB8 0268082B */  sltu       $at, $s3, $t0
    /* 3B8BC 8003ACBC 26310101 */  addiu      $s1, $s1, 0x101
    /* 3B8C0 8003ACC0 10200008 */  beqz       $at, .L8003ACE4
    /* 3B8C4 8003ACC4 01129006 */   srlv      $s2, $s2, $t0
  .L8003ACC8:
    /* 3B8C8 8003ACC8 92820000 */  lbu        $v0, 0x0($s4)
    /* 3B8CC 8003ACCC 26940001 */  addiu      $s4, $s4, 0x1
    /* 3B8D0 8003ACD0 02621004 */  sllv       $v0, $v0, $s3
    /* 3B8D4 8003ACD4 26730008 */  addiu      $s3, $s3, 0x8
    /* 3B8D8 8003ACD8 0268082A */  slt        $at, $s3, $t0
    /* 3B8DC 8003ACDC 1420FFFA */  bnez       $at, .L8003ACC8
    /* 3B8E0 8003ACE0 02429025 */   or        $s2, $s2, $v0
  .L8003ACE4:
    /* 3B8E4 8003ACE4 3250001F */  andi       $s0, $s2, 0x1F
    /* 3B8E8 8003ACE8 01129006 */  srlv       $s2, $s2, $t0
    /* 3B8EC 8003ACEC 02689822 */  sub        $s3, $s3, $t0 /* handwritten instruction */
    /* 3B8F0 8003ACF0 24080004 */  addiu      $t0, $zero, 0x4
    /* 3B8F4 8003ACF4 0268082B */  sltu       $at, $s3, $t0
    /* 3B8F8 8003ACF8 10200008 */  beqz       $at, .L8003AD1C
    /* 3B8FC 8003ACFC 26100001 */   addiu     $s0, $s0, 0x1
  .L8003AD00:
    /* 3B900 8003AD00 92820000 */  lbu        $v0, 0x0($s4)
    /* 3B904 8003AD04 26940001 */  addiu      $s4, $s4, 0x1
    /* 3B908 8003AD08 02621004 */  sllv       $v0, $v0, $s3
    /* 3B90C 8003AD0C 26730008 */  addiu      $s3, $s3, 0x8
    /* 3B910 8003AD10 0268082A */  slt        $at, $s3, $t0
    /* 3B914 8003AD14 1420FFFA */  bnez       $at, .L8003AD00
    /* 3B918 8003AD18 02429025 */   or        $s2, $s2, $v0
  .L8003AD1C:
    /* 3B91C 8003AD1C 324A000F */  andi       $t2, $s2, 0xF
    /* 3B920 8003AD20 254A0004 */  addiu      $t2, $t2, 0x4
    /* 3B924 8003AD24 3C19800A */  lui        $t9, %hi(D_80099F30)
    /* 3B928 8003AD28 01129006 */  srlv       $s2, $s2, $t0
    /* 3B92C 8003AD2C 02689822 */  sub        $s3, $s3, $t0 /* handwritten instruction */
    /* 3B930 8003AD30 000A4825 */  or         $t1, $zero, $t2
    /* 3B934 8003AD34 27399F30 */  addiu      $t9, $t9, %lo(D_80099F30)
    /* 3B938 8003AD38 11400019 */  beqz       $t2, .L8003ADA0
    /* 3B93C 8003AD3C 23AF0044 */   addi      $t7, $sp, 0x44 /* handwritten instruction */
  .L8003AD40:
    /* 3B940 8003AD40 24080003 */  addiu      $t0, $zero, 0x3
    /* 3B944 8003AD44 0268082B */  sltu       $at, $s3, $t0
    /* 3B948 8003AD48 50200009 */  beql       $at, $zero, .L8003AD70
    /* 3B94C 8003AD4C 93230000 */   lbu       $v1, 0x0($t9)
  .L8003AD50:
    /* 3B950 8003AD50 92820000 */  lbu        $v0, 0x0($s4)
    /* 3B954 8003AD54 26940001 */  addiu      $s4, $s4, 0x1
    /* 3B958 8003AD58 02621004 */  sllv       $v0, $v0, $s3
    /* 3B95C 8003AD5C 26730008 */  addiu      $s3, $s3, 0x8
    /* 3B960 8003AD60 0268082A */  slt        $at, $s3, $t0
    /* 3B964 8003AD64 1420FFFA */  bnez       $at, .L8003AD50
    /* 3B968 8003AD68 02429025 */   or        $s2, $s2, $v0
    /* 3B96C 8003AD6C 93230000 */  lbu        $v1, 0x0($t9)
  .L8003AD70:
    /* 3B970 8003AD70 32420007 */  andi       $v0, $s2, 0x7
    /* 3B974 8003AD74 254AFFFF */  addiu      $t2, $t2, -0x1
    /* 3B978 8003AD78 00031880 */  sll        $v1, $v1, 2
    /* 3B97C 8003AD7C 006F1821 */  addu       $v1, $v1, $t7
    /* 3B980 8003AD80 AC620000 */  sw         $v0, 0x0($v1)
    /* 3B984 8003AD84 01129006 */  srlv       $s2, $s2, $t0
    /* 3B988 8003AD88 02689822 */  sub        $s3, $s3, $t0 /* handwritten instruction */
    /* 3B98C 8003AD8C 1540FFEC */  bnez       $t2, .L8003AD40
    /* 3B990 8003AD90 27390001 */   addiu     $t9, $t9, 0x1
    /* 3B994 8003AD94 2D210013 */  sltiu      $at, $t1, 0x13
    /* 3B998 8003AD98 5020000A */  beql       $at, $zero, .L8003ADC4
    /* 3B99C 8003AD9C 240D0007 */   addiu     $t5, $zero, 0x7
  .L8003ADA0:
    /* 3B9A0 8003ADA0 93230000 */  lbu        $v1, 0x0($t9)
    /* 3B9A4 8003ADA4 25290001 */  addiu      $t1, $t1, 0x1
    /* 3B9A8 8003ADA8 29210013 */  slti       $at, $t1, 0x13
    /* 3B9AC 8003ADAC 00031880 */  sll        $v1, $v1, 2
    /* 3B9B0 8003ADB0 006F1821 */  addu       $v1, $v1, $t7
    /* 3B9B4 8003ADB4 AC600000 */  sw         $zero, 0x0($v1)
    /* 3B9B8 8003ADB8 1420FFF9 */  bnez       $at, .L8003ADA0
    /* 3B9BC 8003ADBC 27390001 */   addiu     $t9, $t9, 0x1
    /* 3B9C0 8003ADC0 240D0007 */  addiu      $t5, $zero, 0x7
  .L8003ADC4:
    /* 3B9C4 8003ADC4 23A80034 */  addi       $t0, $sp, 0x34 /* handwritten instruction */
    /* 3B9C8 8003ADC8 23A90038 */  addi       $t1, $sp, 0x38 /* handwritten instruction */
    /* 3B9CC 8003ADCC AFAD0038 */  sw         $t5, 0x38($sp)
    /* 3B9D0 8003ADD0 23A40044 */  addi       $a0, $sp, 0x44 /* handwritten instruction */
    /* 3B9D4 8003ADD4 24050013 */  addiu      $a1, $zero, 0x13
    /* 3B9D8 8003ADD8 24060013 */  addiu      $a2, $zero, 0x13
    /* 3B9DC 8003ADDC 24070000 */  addiu      $a3, $zero, 0x0
    /* 3B9E0 8003ADE0 AFA00010 */  sw         $zero, 0x10($sp)
    /* 3B9E4 8003ADE4 AFA80014 */  sw         $t0, 0x14($sp)
    /* 3B9E8 8003ADE8 0C00E94D */  jal        rzipHuftBuild
    /* 3B9EC 8003ADEC AFA90018 */   sw        $t1, 0x18($sp)
    /* 3B9F0 8003ADF0 23A90038 */  addi       $t1, $sp, 0x38 /* handwritten instruction */
    /* 3B9F4 8003ADF4 8D2D0000 */  lw         $t5, 0x0($t1)
    /* 3B9F8 8003ADF8 3C02800A */  lui        $v0, %hi(D_80099FFC)
    /* 3B9FC 8003ADFC 24429FFC */  addiu      $v0, $v0, %lo(D_80099FFC)
    /* 3BA00 8003AE00 000D1840 */  sll        $v1, $t5, 1
    /* 3BA04 8003AE04 23A80034 */  addi       $t0, $sp, 0x34 /* handwritten instruction */
    /* 3BA08 8003AE08 00431020 */  add        $v0, $v0, $v1 /* handwritten instruction */
    /* 3BA0C 8003AE0C 8D0E0000 */  lw         $t6, 0x0($t0)
    /* 3BA10 8003AE10 0230C820 */  add        $t9, $s1, $s0 /* handwritten instruction */
    /* 3BA14 8003AE14 84580000 */  lh         $t8, 0x0($v0)
    /* 3BA18 8003AE18 23AF0044 */  addi       $t7, $sp, 0x44 /* handwritten instruction */
    /* 3BA1C 8003AE1C 240A0000 */  addiu      $t2, $zero, 0x0
  alabel func_8003AE20
    /* 3BA20 8003AE20 1320005F */  beqz       $t9, .L8003AFA0
    /* 3BA24 8003AE24 026D082B */   sltu      $at, $s3, $t5
    /* 3BA28 8003AE28 50200009 */  beql       $at, $zero, .L8003AE50
    /* 3BA2C 8003AE2C 02581024 */   and       $v0, $s2, $t8
  .L8003AE30:
    /* 3BA30 8003AE30 92820000 */  lbu        $v0, 0x0($s4)
    /* 3BA34 8003AE34 26940001 */  addiu      $s4, $s4, 0x1
    /* 3BA38 8003AE38 02621004 */  sllv       $v0, $v0, $s3
    /* 3BA3C 8003AE3C 26730008 */  addiu      $s3, $s3, 0x8
    /* 3BA40 8003AE40 026D082A */  slt        $at, $s3, $t5
    /* 3BA44 8003AE44 1420FFFA */  bnez       $at, .L8003AE30
    /* 3BA48 8003AE48 02429025 */   or        $s2, $s2, $v0
    /* 3BA4C 8003AE4C 02581024 */  and        $v0, $s2, $t8
  .L8003AE50:
    /* 3BA50 8003AE50 000210C0 */  sll        $v0, $v0, 3
    /* 3BA54 8003AE54 01C24821 */  addu       $t1, $t6, $v0
    /* 3BA58 8003AE58 95280004 */  lhu        $t0, 0x4($t1)
    /* 3BA5C 8003AE5C 91220001 */  lbu        $v0, 0x1($t1)
    /* 3BA60 8003AE60 29010010 */  slti       $at, $t0, 0x10
    /* 3BA64 8003AE64 00529006 */  srlv       $s2, $s2, $v0
    /* 3BA68 8003AE68 1420001C */  bnez       $at, .L8003AEDC
    /* 3BA6C 8003AE6C 02629822 */   sub       $s3, $s3, $v0 /* handwritten instruction */
    /* 3BA70 8003AE70 24010010 */  addiu      $at, $zero, 0x10
    /* 3BA74 8003AE74 1101001E */  beq        $t0, $at, .L8003AEF0
    /* 3BA78 8003AE78 24010011 */   addiu     $at, $zero, 0x11
    /* 3BA7C 8003AE7C 51010033 */  beql       $t0, $at, .L8003AF4C
    /* 3BA80 8003AE80 24080003 */   addiu     $t0, $zero, 0x3
    /* 3BA84 8003AE84 24080007 */  addiu      $t0, $zero, 0x7
    /* 3BA88 8003AE88 0268082B */  sltu       $at, $s3, $t0
    /* 3BA8C 8003AE8C 50200009 */  beql       $at, $zero, .L8003AEB4
    /* 3BA90 8003AE90 3249007F */   andi      $t1, $s2, 0x7F
  .L8003AE94:
    /* 3BA94 8003AE94 92820000 */  lbu        $v0, 0x0($s4)
    /* 3BA98 8003AE98 26940001 */  addiu      $s4, $s4, 0x1
    /* 3BA9C 8003AE9C 02621004 */  sllv       $v0, $v0, $s3
    /* 3BAA0 8003AEA0 26730008 */  addiu      $s3, $s3, 0x8
    /* 3BAA4 8003AEA4 0268082A */  slt        $at, $s3, $t0
    /* 3BAA8 8003AEA8 1420FFFA */  bnez       $at, .L8003AE94
    /* 3BAAC 8003AEAC 02429025 */   or        $s2, $s2, $v0
    /* 3BAB0 8003AEB0 3249007F */  andi       $t1, $s2, 0x7F
  .L8003AEB4:
    /* 3BAB4 8003AEB4 2529000B */  addiu      $t1, $t1, 0xB
    /* 3BAB8 8003AEB8 01129006 */  srlv       $s2, $s2, $t0
    /* 3BABC 8003AEBC 02689822 */  sub        $s3, $s3, $t0 /* handwritten instruction */
    /* 3BAC0 8003AEC0 0329C823 */  subu       $t9, $t9, $t1
  .L8003AEC4:
    /* 3BAC4 8003AEC4 2529FFFF */  addiu      $t1, $t1, -0x1
    /* 3BAC8 8003AEC8 ADE00000 */  sw         $zero, 0x0($t7)
    /* 3BACC 8003AECC 1520FFFD */  bnez       $t1, .L8003AEC4
    /* 3BAD0 8003AED0 25EF0004 */   addiu     $t7, $t7, 0x4
    /* 3BAD4 8003AED4 0800EB88 */  j          func_8003AE20
    /* 3BAD8 8003AED8 240A0000 */   addiu     $t2, $zero, 0x0
  .L8003AEDC:
    /* 3BADC 8003AEDC ADE80000 */  sw         $t0, 0x0($t7)
    /* 3BAE0 8003AEE0 25EF0004 */  addiu      $t7, $t7, 0x4
    /* 3BAE4 8003AEE4 2739FFFF */  addiu      $t9, $t9, -0x1
    /* 3BAE8 8003AEE8 0800EB88 */  j          func_8003AE20
    /* 3BAEC 8003AEEC 00085025 */   or        $t2, $zero, $t0
  .L8003AEF0:
    /* 3BAF0 8003AEF0 24080002 */  addiu      $t0, $zero, 0x2
    /* 3BAF4 8003AEF4 0268082B */  sltu       $at, $s3, $t0
    /* 3BAF8 8003AEF8 50200009 */  beql       $at, $zero, .L8003AF20
    /* 3BAFC 8003AEFC 32490003 */   andi      $t1, $s2, 0x3
  .L8003AF00:
    /* 3BB00 8003AF00 92820000 */  lbu        $v0, 0x0($s4)
    /* 3BB04 8003AF04 26940001 */  addiu      $s4, $s4, 0x1
    /* 3BB08 8003AF08 02621004 */  sllv       $v0, $v0, $s3
    /* 3BB0C 8003AF0C 26730008 */  addiu      $s3, $s3, 0x8
    /* 3BB10 8003AF10 0268082A */  slt        $at, $s3, $t0
    /* 3BB14 8003AF14 1420FFFA */  bnez       $at, .L8003AF00
    /* 3BB18 8003AF18 02429025 */   or        $s2, $s2, $v0
    /* 3BB1C 8003AF1C 32490003 */  andi       $t1, $s2, 0x3
  .L8003AF20:
    /* 3BB20 8003AF20 21290003 */  addi       $t1, $t1, 0x3 /* handwritten instruction */
    /* 3BB24 8003AF24 01129006 */  srlv       $s2, $s2, $t0
    /* 3BB28 8003AF28 02689822 */  sub        $s3, $s3, $t0 /* handwritten instruction */
    /* 3BB2C 8003AF2C 0329C823 */  subu       $t9, $t9, $t1
  .L8003AF30:
    /* 3BB30 8003AF30 2529FFFF */  addiu      $t1, $t1, -0x1
    /* 3BB34 8003AF34 ADEA0000 */  sw         $t2, 0x0($t7)
    /* 3BB38 8003AF38 1520FFFD */  bnez       $t1, .L8003AF30
    /* 3BB3C 8003AF3C 25EF0004 */   addiu     $t7, $t7, 0x4
    /* 3BB40 8003AF40 0800EB88 */  j          func_8003AE20
    /* 3BB44 8003AF44 00000000 */   nop
    /* 3BB48 8003AF48 24080003 */  addiu      $t0, $zero, 0x3
  .L8003AF4C:
    /* 3BB4C 8003AF4C 0268082B */  sltu       $at, $s3, $t0
    /* 3BB50 8003AF50 50200009 */  beql       $at, $zero, .L8003AF78
    /* 3BB54 8003AF54 32490007 */   andi      $t1, $s2, 0x7
  .L8003AF58:
    /* 3BB58 8003AF58 92820000 */  lbu        $v0, 0x0($s4)
    /* 3BB5C 8003AF5C 26940001 */  addiu      $s4, $s4, 0x1
    /* 3BB60 8003AF60 02621004 */  sllv       $v0, $v0, $s3
    /* 3BB64 8003AF64 26730008 */  addiu      $s3, $s3, 0x8
    /* 3BB68 8003AF68 0268082A */  slt        $at, $s3, $t0
    /* 3BB6C 8003AF6C 1420FFFA */  bnez       $at, .L8003AF58
    /* 3BB70 8003AF70 02429025 */   or        $s2, $s2, $v0
    /* 3BB74 8003AF74 32490007 */  andi       $t1, $s2, 0x7
  .L8003AF78:
    /* 3BB78 8003AF78 21290003 */  addi       $t1, $t1, 0x3 /* handwritten instruction */
    /* 3BB7C 8003AF7C 01129006 */  srlv       $s2, $s2, $t0
    /* 3BB80 8003AF80 02689822 */  sub        $s3, $s3, $t0 /* handwritten instruction */
    /* 3BB84 8003AF84 0329C823 */  subu       $t9, $t9, $t1
  .L8003AF88:
    /* 3BB88 8003AF88 2529FFFF */  addiu      $t1, $t1, -0x1
    /* 3BB8C 8003AF8C ADE00000 */  sw         $zero, 0x0($t7)
    /* 3BB90 8003AF90 1520FFFD */  bnez       $t1, .L8003AF88
    /* 3BB94 8003AF94 25EF0004 */   addiu     $t7, $t7, 0x4
    /* 3BB98 8003AF98 0800EB88 */  j          func_8003AE20
    /* 3BB9C 8003AF9C 240A0000 */   addiu     $t2, $zero, 0x0
  .L8003AFA0:
    /* 3BBA0 8003AFA0 3C018009 */  lui        $at, %hi(D_800918B8)
    /* 3BBA4 8003AFA4 AC3418B8 */  sw         $s4, %lo(D_800918B8)($at)
    /* 3BBA8 8003AFA8 3C01800B */  lui        $at, %hi(D_800B4930)
    /* 3BBAC 8003AFAC 24080009 */  addiu      $t0, $zero, 0x9
    /* 3BBB0 8003AFB0 AC324930 */  sw         $s2, %lo(D_800B4930)($at)
    /* 3BBB4 8003AFB4 AFA80038 */  sw         $t0, 0x38($sp)
    /* 3BBB8 8003AFB8 3C02800A */  lui        $v0, %hi(D_80099F82)
    /* 3BBBC 8003AFBC 3C01800B */  lui        $at, %hi(D_800B4934)
    /* 3BBC0 8003AFC0 3C07800A */  lui        $a3, %hi(D_80099F44)
    /* 3BBC4 8003AFC4 24429F82 */  addiu      $v0, $v0, %lo(D_80099F82)
    /* 3BBC8 8003AFC8 23A30034 */  addi       $v1, $sp, 0x34 /* handwritten instruction */
    /* 3BBCC 8003AFCC 23A80038 */  addi       $t0, $sp, 0x38 /* handwritten instruction */
    /* 3BBD0 8003AFD0 AC334934 */  sw         $s3, %lo(D_800B4934)($at)
    /* 3BBD4 8003AFD4 23A40044 */  addi       $a0, $sp, 0x44 /* handwritten instruction */
    /* 3BBD8 8003AFD8 00112825 */  or         $a1, $zero, $s1
    /* 3BBDC 8003AFDC 24060101 */  addiu      $a2, $zero, 0x101
    /* 3BBE0 8003AFE0 24E79F44 */  addiu      $a3, $a3, %lo(D_80099F44)
    /* 3BBE4 8003AFE4 AFA20010 */  sw         $v0, 0x10($sp)
    /* 3BBE8 8003AFE8 AFA30014 */  sw         $v1, 0x14($sp)
    /* 3BBEC 8003AFEC 0C00E94D */  jal        rzipHuftBuild
    /* 3BBF0 8003AFF0 AFA80018 */   sw        $t0, 0x18($sp)
    /* 3BBF4 8003AFF4 23A40044 */  addi       $a0, $sp, 0x44 /* handwritten instruction */
    /* 3BBF8 8003AFF8 00111080 */  sll        $v0, $s1, 2
    /* 3BBFC 8003AFFC 24080006 */  addiu      $t0, $zero, 0x6
    /* 3BC00 8003B000 00822021 */  addu       $a0, $a0, $v0
    /* 3BC04 8003B004 AFA80040 */  sw         $t0, 0x40($sp)
    /* 3BC08 8003B008 3C02800A */  lui        $v0, %hi(D_80099FDE)
    /* 3BC0C 8003B00C 3C07800A */  lui        $a3, %hi(D_80099FA2)
    /* 3BC10 8003B010 24429FDE */  addiu      $v0, $v0, %lo(D_80099FDE)
    /* 3BC14 8003B014 23A3003C */  addi       $v1, $sp, 0x3C /* handwritten instruction */
    /* 3BC18 8003B018 23A80040 */  addi       $t0, $sp, 0x40 /* handwritten instruction */
    /* 3BC1C 8003B01C 00102825 */  or         $a1, $zero, $s0
    /* 3BC20 8003B020 24060000 */  addiu      $a2, $zero, 0x0
    /* 3BC24 8003B024 24E79FA2 */  addiu      $a3, $a3, %lo(D_80099FA2)
    /* 3BC28 8003B028 AFA20010 */  sw         $v0, 0x10($sp)
    /* 3BC2C 8003B02C AFA30014 */  sw         $v1, 0x14($sp)
    /* 3BC30 8003B030 0C00E94D */  jal        rzipHuftBuild
    /* 3BC34 8003B034 AFA80018 */   sw        $t0, 0x18($sp)
    /* 3BC38 8003B038 8FA40034 */  lw         $a0, 0x34($sp)
    /* 3BC3C 8003B03C 8FA5003C */  lw         $a1, 0x3C($sp)
    /* 3BC40 8003B040 8FA60038 */  lw         $a2, 0x38($sp)
    /* 3BC44 8003B044 0C00ECAE */  jal        rzipInflateCodes
    /* 3BC48 8003B048 8FA70040 */   lw        $a3, 0x40($sp)
    /* 3BC4C 8003B04C 8FBF0030 */  lw         $ra, 0x30($sp)
    /* 3BC50 8003B050 8FB4002C */  lw         $s4, 0x2C($sp)
    /* 3BC54 8003B054 8FB30028 */  lw         $s3, 0x28($sp)
    /* 3BC58 8003B058 8FB20024 */  lw         $s2, 0x24($sp)
    /* 3BC5C 8003B05C 8FB10020 */  lw         $s1, 0x20($sp)
    /* 3BC60 8003B060 8FB0001C */  lw         $s0, 0x1C($sp)
    /* 3BC64 8003B064 03E00008 */  jr         $ra
    /* 3BC68 8003B068 27BD0540 */   addiu     $sp, $sp, 0x540
endlabel rzipInflateDynamic

/* Handwritten function */

/* DKR 100%. */
glabel rzipInflateFixed
    /* 3BC6C 8003B06C 27BDFAD0 */  addiu      $sp, $sp, -0x530
    /* 3BC70 8003B070 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 3BC74 8003B074 23AB0044 */  addi       $t3, $sp, 0x44 /* handwritten instruction */
    /* 3BC78 8003B078 24080024 */  addiu      $t0, $zero, 0x24
    /* 3BC7C 8003B07C 24090008 */  addiu      $t1, $zero, 0x8
  .L8003B080:
    /* 3BC80 8003B080 2508FFFF */  addiu      $t0, $t0, -0x1
    /* 3BC84 8003B084 AD690000 */  sw         $t1, 0x0($t3)
    /* 3BC88 8003B088 AD690004 */  sw         $t1, 0x4($t3)
    /* 3BC8C 8003B08C AD690008 */  sw         $t1, 0x8($t3)
    /* 3BC90 8003B090 AD69000C */  sw         $t1, 0xC($t3)
    /* 3BC94 8003B094 1500FFFA */  bnez       $t0, .L8003B080
    /* 3BC98 8003B098 256B0010 */   addiu     $t3, $t3, 0x10
    /* 3BC9C 8003B09C 2408001C */  addiu      $t0, $zero, 0x1C
    /* 3BCA0 8003B0A0 24090009 */  addiu      $t1, $zero, 0x9
  .L8003B0A4:
    /* 3BCA4 8003B0A4 2508FFFF */  addiu      $t0, $t0, -0x1
    /* 3BCA8 8003B0A8 AD690000 */  sw         $t1, 0x0($t3)
    /* 3BCAC 8003B0AC AD690004 */  sw         $t1, 0x4($t3)
    /* 3BCB0 8003B0B0 AD690008 */  sw         $t1, 0x8($t3)
    /* 3BCB4 8003B0B4 AD69000C */  sw         $t1, 0xC($t3)
    /* 3BCB8 8003B0B8 1500FFFA */  bnez       $t0, .L8003B0A4
    /* 3BCBC 8003B0BC 256B0010 */   addiu     $t3, $t3, 0x10
    /* 3BCC0 8003B0C0 24080006 */  addiu      $t0, $zero, 0x6
    /* 3BCC4 8003B0C4 24090007 */  addiu      $t1, $zero, 0x7
  .L8003B0C8:
    /* 3BCC8 8003B0C8 2508FFFF */  addiu      $t0, $t0, -0x1
    /* 3BCCC 8003B0CC AD690000 */  sw         $t1, 0x0($t3)
    /* 3BCD0 8003B0D0 AD690004 */  sw         $t1, 0x4($t3)
    /* 3BCD4 8003B0D4 AD690008 */  sw         $t1, 0x8($t3)
    /* 3BCD8 8003B0D8 AD69000C */  sw         $t1, 0xC($t3)
    /* 3BCDC 8003B0DC 1500FFFA */  bnez       $t0, .L8003B0C8
    /* 3BCE0 8003B0E0 256B0010 */   addiu     $t3, $t3, 0x10
    /* 3BCE4 8003B0E4 24090008 */  addiu      $t1, $zero, 0x8
    /* 3BCE8 8003B0E8 AD690000 */  sw         $t1, 0x0($t3)
    /* 3BCEC 8003B0EC AD690004 */  sw         $t1, 0x4($t3)
    /* 3BCF0 8003B0F0 AD690008 */  sw         $t1, 0x8($t3)
    /* 3BCF4 8003B0F4 AD69000C */  sw         $t1, 0xC($t3)
    /* 3BCF8 8003B0F8 AD690010 */  sw         $t1, 0x10($t3)
    /* 3BCFC 8003B0FC AD690014 */  sw         $t1, 0x14($t3)
    /* 3BD00 8003B100 AD690018 */  sw         $t1, 0x18($t3)
    /* 3BD04 8003B104 AD69001C */  sw         $t1, 0x1C($t3)
    /* 3BD08 8003B108 24080007 */  addiu      $t0, $zero, 0x7
    /* 3BD0C 8003B10C AFA80038 */  sw         $t0, 0x38($sp)
    /* 3BD10 8003B110 3C02800A */  lui        $v0, %hi(D_80099F82)
    /* 3BD14 8003B114 3C07800A */  lui        $a3, %hi(D_80099F44)
    /* 3BD18 8003B118 24429F82 */  addiu      $v0, $v0, %lo(D_80099F82)
    /* 3BD1C 8003B11C 23A30020 */  addi       $v1, $sp, 0x20 /* handwritten instruction */
    /* 3BD20 8003B120 23A80024 */  addi       $t0, $sp, 0x24 /* handwritten instruction */
    /* 3BD24 8003B124 23A40044 */  addi       $a0, $sp, 0x44 /* handwritten instruction */
    /* 3BD28 8003B128 24050120 */  addiu      $a1, $zero, 0x120
    /* 3BD2C 8003B12C 24060101 */  addiu      $a2, $zero, 0x101
    /* 3BD30 8003B130 24E79F44 */  addiu      $a3, $a3, %lo(D_80099F44)
    /* 3BD34 8003B134 AFA20010 */  sw         $v0, 0x10($sp)
    /* 3BD38 8003B138 AFA30014 */  sw         $v1, 0x14($sp)
    /* 3BD3C 8003B13C 0C00E94D */  jal        rzipHuftBuild
    /* 3BD40 8003B140 AFA80018 */   sw        $t0, 0x18($sp)
    /* 3BD44 8003B144 23AB0044 */  addi       $t3, $sp, 0x44 /* handwritten instruction */
    /* 3BD48 8003B148 2408000A */  addiu      $t0, $zero, 0xA
    /* 3BD4C 8003B14C 24090005 */  addiu      $t1, $zero, 0x5
  .L8003B150:
    /* 3BD50 8003B150 2508FFFF */  addiu      $t0, $t0, -0x1
    /* 3BD54 8003B154 AD690000 */  sw         $t1, 0x0($t3)
    /* 3BD58 8003B158 AD690004 */  sw         $t1, 0x4($t3)
    /* 3BD5C 8003B15C AD690008 */  sw         $t1, 0x8($t3)
    /* 3BD60 8003B160 1500FFFB */  bnez       $t0, .L8003B150
    /* 3BD64 8003B164 256B000C */   addiu     $t3, $t3, 0xC
    /* 3BD68 8003B168 3C02800A */  lui        $v0, %hi(D_80099FDE)
    /* 3BD6C 8003B16C 3C07800A */  lui        $a3, %hi(D_80099FA2)
    /* 3BD70 8003B170 24429FDE */  addiu      $v0, $v0, %lo(D_80099FDE)
    /* 3BD74 8003B174 23A30028 */  addi       $v1, $sp, 0x28 /* handwritten instruction */
    /* 3BD78 8003B178 23A8002C */  addi       $t0, $sp, 0x2C /* handwritten instruction */
    /* 3BD7C 8003B17C AFA90040 */  sw         $t1, 0x40($sp)
    /* 3BD80 8003B180 23A40044 */  addi       $a0, $sp, 0x44 /* handwritten instruction */
    /* 3BD84 8003B184 2405001E */  addiu      $a1, $zero, 0x1E
    /* 3BD88 8003B188 24060000 */  addiu      $a2, $zero, 0x0
    /* 3BD8C 8003B18C 24E79FA2 */  addiu      $a3, $a3, %lo(D_80099FA2)
    /* 3BD90 8003B190 AFA20010 */  sw         $v0, 0x10($sp)
    /* 3BD94 8003B194 AFA30014 */  sw         $v1, 0x14($sp)
    /* 3BD98 8003B198 0C00E94D */  jal        rzipHuftBuild
    /* 3BD9C 8003B19C AFA80018 */   sw        $t0, 0x18($sp)
    /* 3BDA0 8003B1A0 8FA40020 */  lw         $a0, 0x20($sp)
    /* 3BDA4 8003B1A4 8FA50028 */  lw         $a1, 0x28($sp)
    /* 3BDA8 8003B1A8 8FA60024 */  lw         $a2, 0x24($sp)
    /* 3BDAC 8003B1AC 0C00ECAE */  jal        rzipInflateCodes
    /* 3BDB0 8003B1B0 8FA7002C */   lw        $a3, 0x2C($sp)
    /* 3BDB4 8003B1B4 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 3BDB8 8003B1B8 27BD0530 */  addiu      $sp, $sp, 0x530
    /* 3BDBC 8003B1BC 03E00008 */  jr         $ra
    /* 3BDC0 8003B1C0 00000000 */   nop
endlabel rzipInflateFixed

/* Handwritten function */

/* DKR 72%. */
glabel rzipInflateStored
    /* 3BDC4 8003B1C4 3C0D800B */  lui        $t5, %hi(D_800B4934)
    /* 3BDC8 8003B1C8 8DAD4934 */  lw         $t5, %lo(D_800B4934)($t5)
    /* 3BDCC 8003B1CC 3C0C800B */  lui        $t4, %hi(D_800B4930)
    /* 3BDD0 8003B1D0 8D8C4930 */  lw         $t4, %lo(D_800B4930)($t4)
    /* 3BDD4 8003B1D4 31A80007 */  andi       $t0, $t5, 0x7
    /* 3BDD8 8003B1D8 01A86822 */  sub        $t5, $t5, $t0 /* handwritten instruction */
    /* 3BDDC 8003B1DC 010C6006 */  srlv       $t4, $t4, $t0
    /* 3BDE0 8003B1E0 24080010 */  addiu      $t0, $zero, 0x10
    /* 3BDE4 8003B1E4 3C0F8009 */  lui        $t7, %hi(D_800918B8)
    /* 3BDE8 8003B1E8 3C0E8009 */  lui        $t6, %hi(D_800918BC)
    /* 3BDEC 8003B1EC 01A8082B */  sltu       $at, $t5, $t0
    /* 3BDF0 8003B1F0 8DEF18B8 */  lw         $t7, %lo(D_800918B8)($t7)
    /* 3BDF4 8003B1F4 10200008 */  beqz       $at, .L8003B218
    /* 3BDF8 8003B1F8 8DCE18BC */   lw        $t6, %lo(D_800918BC)($t6)
  .L8003B1FC:
    /* 3BDFC 8003B1FC 91E20000 */  lbu        $v0, 0x0($t7)
    /* 3BE00 8003B200 25EF0001 */  addiu      $t7, $t7, 0x1
    /* 3BE04 8003B204 01A21004 */  sllv       $v0, $v0, $t5
    /* 3BE08 8003B208 25AD0008 */  addiu      $t5, $t5, 0x8
    /* 3BE0C 8003B20C 01A8082A */  slt        $at, $t5, $t0
    /* 3BE10 8003B210 1420FFFA */  bnez       $at, .L8003B1FC
    /* 3BE14 8003B214 01826025 */   or        $t4, $t4, $v0
  .L8003B218:
    /* 3BE18 8003B218 01A86822 */  sub        $t5, $t5, $t0 /* handwritten instruction */
    /* 3BE1C 8003B21C 3189FFFF */  andi       $t1, $t4, 0xFFFF
    /* 3BE20 8003B220 01A8082B */  sltu       $at, $t5, $t0
    /* 3BE24 8003B224 10200008 */  beqz       $at, .L8003B248
    /* 3BE28 8003B228 010C6006 */   srlv      $t4, $t4, $t0
  .L8003B22C:
    /* 3BE2C 8003B22C 91E20000 */  lbu        $v0, 0x0($t7)
    /* 3BE30 8003B230 25EF0001 */  addiu      $t7, $t7, 0x1
    /* 3BE34 8003B234 01A21004 */  sllv       $v0, $v0, $t5
    /* 3BE38 8003B238 25AD0008 */  addiu      $t5, $t5, 0x8
    /* 3BE3C 8003B23C 01A8082A */  slt        $at, $t5, $t0
    /* 3BE40 8003B240 1420FFFA */  bnez       $at, .L8003B22C
    /* 3BE44 8003B244 01826025 */   or        $t4, $t4, $v0
  .L8003B248:
    /* 3BE48 8003B248 010C6006 */  srlv       $t4, $t4, $t0
    /* 3BE4C 8003B24C 01A86822 */  sub        $t5, $t5, $t0 /* handwritten instruction */
    /* 3BE50 8003B250 240B0008 */  addiu      $t3, $zero, 0x8
  .L8003B254:
    /* 3BE54 8003B254 01AB082B */  sltu       $at, $t5, $t3
    /* 3BE58 8003B258 50200009 */  beql       $at, $zero, .L8003B280
    /* 3BE5C 8003B25C A1CC0000 */   sb        $t4, 0x0($t6)
  .L8003B260:
    /* 3BE60 8003B260 91E20000 */  lbu        $v0, 0x0($t7)
    /* 3BE64 8003B264 25EF0001 */  addiu      $t7, $t7, 0x1
    /* 3BE68 8003B268 01A21004 */  sllv       $v0, $v0, $t5
    /* 3BE6C 8003B26C 25AD0008 */  addiu      $t5, $t5, 0x8
    /* 3BE70 8003B270 01AB082A */  slt        $at, $t5, $t3
    /* 3BE74 8003B274 1420FFFA */  bnez       $at, .L8003B260
    /* 3BE78 8003B278 01826025 */   or        $t4, $t4, $v0
    /* 3BE7C 8003B27C A1CC0000 */  sb         $t4, 0x0($t6)
  .L8003B280:
    /* 3BE80 8003B280 2129FFFF */  addi       $t1, $t1, -0x1 /* handwritten instruction */
    /* 3BE84 8003B284 016C6006 */  srlv       $t4, $t4, $t3
    /* 3BE88 8003B288 01AB6822 */  sub        $t5, $t5, $t3 /* handwritten instruction */
    /* 3BE8C 8003B28C 1520FFF1 */  bnez       $t1, .L8003B254
    /* 3BE90 8003B290 21CE0001 */   addi      $t6, $t6, 0x1 /* handwritten instruction */
    /* 3BE94 8003B294 3C018009 */  lui        $at, %hi(D_800918B8)
    /* 3BE98 8003B298 AC2F18B8 */  sw         $t7, %lo(D_800918B8)($at)
    /* 3BE9C 8003B29C 3C018009 */  lui        $at, %hi(D_800918BC)
    /* 3BEA0 8003B2A0 AC2E18BC */  sw         $t6, %lo(D_800918BC)($at)
    /* 3BEA4 8003B2A4 3C01800B */  lui        $at, %hi(D_800B4930)
    /* 3BEA8 8003B2A8 AC2C4930 */  sw         $t4, %lo(D_800B4930)($at)
    /* 3BEAC 8003B2AC 3C01800B */  lui        $at, %hi(D_800B4934)
    /* 3BEB0 8003B2B0 03E00008 */  jr         $ra
    /* 3BEB4 8003B2B4 AC2D4934 */   sw        $t5, %lo(D_800B4934)($at)
endlabel rzipInflateStored

/* Handwritten function */

/* DKR 100%. */
glabel rzipInflateCodes
    /* 3BEB8 8003B2B8 27BDFFF0 */  addiu      $sp, $sp, -0x10
    /* 3BEBC 8003B2BC 3C0B800A */  lui        $t3, %hi(D_80099FFC)
    /* 3BEC0 8003B2C0 AFB20008 */  sw         $s2, 0x8($sp)
    /* 3BEC4 8003B2C4 AFB10004 */  sw         $s1, 0x4($sp)
    /* 3BEC8 8003B2C8 AFB00000 */  sw         $s0, 0x0($sp)
    /* 3BECC 8003B2CC 256B9FFC */  addiu      $t3, $t3, %lo(D_80099FFC)
    /* 3BED0 8003B2D0 00061040 */  sll        $v0, $a2, 1
    /* 3BED4 8003B2D4 00074040 */  sll        $t0, $a3, 1
    /* 3BED8 8003B2D8 3C128009 */  lui        $s2, %hi(D_800918B8)
    /* 3BEDC 8003B2DC 3C118009 */  lui        $s1, %hi(D_800918BC)
    /* 3BEE0 8003B2E0 3C19800B */  lui        $t9, %hi(D_800B4930)
    /* 3BEE4 8003B2E4 3C10800B */  lui        $s0, %hi(D_800B4934)
    /* 3BEE8 8003B2E8 01621821 */  addu       $v1, $t3, $v0
    /* 3BEEC 8003B2EC 01684821 */  addu       $t1, $t3, $t0
    /* 3BEF0 8003B2F0 8E5218B8 */  lw         $s2, %lo(D_800918B8)($s2)
    /* 3BEF4 8003B2F4 8E3118BC */  lw         $s1, %lo(D_800918BC)($s1)
    /* 3BEF8 8003B2F8 8F394930 */  lw         $t9, %lo(D_800B4930)($t9)
    /* 3BEFC 8003B2FC 8E104934 */  lw         $s0, %lo(D_800B4934)($s0)
    /* 3BF00 8003B300 946D0000 */  lhu        $t5, 0x0($v1)
    /* 3BF04 8003B304 952C0000 */  lhu        $t4, 0x0($t1)
  alabel func_8003B308
    /* 3BF08 8003B308 0206082B */  sltu       $at, $s0, $a2
  .L8003B30C:
    /* 3BF0C 8003B30C 50200009 */  beql       $at, $zero, .L8003B334
    /* 3BF10 8003B310 032D1024 */   and       $v0, $t9, $t5
  .L8003B314:
    /* 3BF14 8003B314 92420000 */  lbu        $v0, 0x0($s2)
    /* 3BF18 8003B318 26520001 */  addiu      $s2, $s2, 0x1
    /* 3BF1C 8003B31C 02021004 */  sllv       $v0, $v0, $s0
    /* 3BF20 8003B320 26100008 */  addiu      $s0, $s0, 0x8
    /* 3BF24 8003B324 0206082A */  slt        $at, $s0, $a2
    /* 3BF28 8003B328 1420FFFA */  bnez       $at, .L8003B314
    /* 3BF2C 8003B32C 0322C825 */   or        $t9, $t9, $v0
    /* 3BF30 8003B330 032D1024 */  and        $v0, $t9, $t5
  .L8003B334:
    /* 3BF34 8003B334 000210C0 */  sll        $v0, $v0, 3
    /* 3BF38 8003B338 00827821 */  addu       $t7, $a0, $v0
    /* 3BF3C 8003B33C 91F80000 */  lbu        $t8, 0x0($t7)
    /* 3BF40 8003B340 2B010011 */  slti       $at, $t8, 0x11
    /* 3BF44 8003B344 5420001A */  bnel       $at, $zero, .L8003B3B0
    /* 3BF48 8003B348 91E20001 */   lbu       $v0, 0x1($t7)
    /* 3BF4C 8003B34C 81E30001 */  lb         $v1, 0x1($t7)
  .L8003B350:
    /* 3BF50 8003B350 2318FFF0 */  addi       $t8, $t8, -0x10 /* handwritten instruction */
    /* 3BF54 8003B354 02038022 */  sub        $s0, $s0, $v1 /* handwritten instruction */
    /* 3BF58 8003B358 0218082B */  sltu       $at, $s0, $t8
    /* 3BF5C 8003B35C 10200008 */  beqz       $at, .L8003B380
    /* 3BF60 8003B360 0079C806 */   srlv      $t9, $t9, $v1
  .L8003B364:
    /* 3BF64 8003B364 92420000 */  lbu        $v0, 0x0($s2)
    /* 3BF68 8003B368 26520001 */  addiu      $s2, $s2, 0x1
    /* 3BF6C 8003B36C 02021004 */  sllv       $v0, $v0, $s0
    /* 3BF70 8003B370 26100008 */  addiu      $s0, $s0, 0x8
    /* 3BF74 8003B374 0218082A */  slt        $at, $s0, $t8
    /* 3BF78 8003B378 1420FFFA */  bnez       $at, .L8003B364
    /* 3BF7C 8003B37C 0322C825 */   or        $t9, $t9, $v0
  .L8003B380:
    /* 3BF80 8003B380 00181040 */  sll        $v0, $t8, 1
    /* 3BF84 8003B384 004B1021 */  addu       $v0, $v0, $t3
    /* 3BF88 8003B388 94490000 */  lhu        $t1, 0x0($v0)
    /* 3BF8C 8003B38C 8DE80004 */  lw         $t0, 0x4($t7)
    /* 3BF90 8003B390 01394824 */  and        $t1, $t1, $t9
    /* 3BF94 8003B394 000948C0 */  sll        $t1, $t1, 3
    /* 3BF98 8003B398 01097820 */  add        $t7, $t0, $t1 /* handwritten instruction */
    /* 3BF9C 8003B39C 91F80000 */  lbu        $t8, 0x0($t7)
    /* 3BFA0 8003B3A0 2F010011 */  sltiu      $at, $t8, 0x11
    /* 3BFA4 8003B3A4 5020FFEA */  beql       $at, $zero, .L8003B350
    /* 3BFA8 8003B3A8 81E30001 */   lb        $v1, 0x1($t7)
    /* 3BFAC 8003B3AC 91E20001 */  lbu        $v0, 0x1($t7)
  .L8003B3B0:
    /* 3BFB0 8003B3B0 24010010 */  addiu      $at, $zero, 0x10
    /* 3BFB4 8003B3B4 0059C806 */  srlv       $t9, $t9, $v0
    /* 3BFB8 8003B3B8 17010005 */  bne        $t8, $at, .L8003B3D0
    /* 3BFBC 8003B3BC 02028022 */   sub       $s0, $s0, $v0 /* handwritten instruction */
    /* 3BFC0 8003B3C0 95E20004 */  lhu        $v0, 0x4($t7)
    /* 3BFC4 8003B3C4 26310001 */  addiu      $s1, $s1, 0x1
    /* 3BFC8 8003B3C8 0800ECC2 */  j          func_8003B308
    /* 3BFCC 8003B3CC A222FFFF */   sb        $v0, -0x1($s1)
  .L8003B3D0:
    /* 3BFD0 8003B3D0 2401000F */  addiu      $at, $zero, 0xF
    /* 3BFD4 8003B3D4 13010068 */  beq        $t8, $at, .L8003B578
    /* 3BFD8 8003B3D8 0218082B */   sltu      $at, $s0, $t8
    /* 3BFDC 8003B3DC 50200009 */  beql       $at, $zero, .L8003B404
    /* 3BFE0 8003B3E0 00181040 */   sll       $v0, $t8, 1
  .L8003B3E4:
    /* 3BFE4 8003B3E4 92420000 */  lbu        $v0, 0x0($s2)
    /* 3BFE8 8003B3E8 26520001 */  addiu      $s2, $s2, 0x1
    /* 3BFEC 8003B3EC 02021004 */  sllv       $v0, $v0, $s0
    /* 3BFF0 8003B3F0 26100008 */  addiu      $s0, $s0, 0x8
    /* 3BFF4 8003B3F4 0218082A */  slt        $at, $s0, $t8
    /* 3BFF8 8003B3F8 1420FFFA */  bnez       $at, .L8003B3E4
    /* 3BFFC 8003B3FC 0322C825 */   or        $t9, $t9, $v0
    /* 3C000 8003B400 00181040 */  sll        $v0, $t8, 1
  .L8003B404:
    /* 3C004 8003B404 004B1021 */  addu       $v0, $v0, $t3
    /* 3C008 8003B408 94490000 */  lhu        $t1, 0x0($v0)
    /* 3C00C 8003B40C 95E80004 */  lhu        $t0, 0x4($t7)
    /* 3C010 8003B410 02188022 */  sub        $s0, $s0, $t8 /* handwritten instruction */
    /* 3C014 8003B414 0207082B */  sltu       $at, $s0, $a3
    /* 3C018 8003B418 01394824 */  and        $t1, $t1, $t9
    /* 3C01C 8003B41C 0319C806 */  srlv       $t9, $t9, $t8
    /* 3C020 8003B420 10200008 */  beqz       $at, .L8003B444
    /* 3C024 8003B424 01097021 */   addu      $t6, $t0, $t1
  .L8003B428:
    /* 3C028 8003B428 92420000 */  lbu        $v0, 0x0($s2)
    /* 3C02C 8003B42C 26520001 */  addiu      $s2, $s2, 0x1
    /* 3C030 8003B430 02021004 */  sllv       $v0, $v0, $s0
    /* 3C034 8003B434 26100008 */  addiu      $s0, $s0, 0x8
    /* 3C038 8003B438 0207082A */  slt        $at, $s0, $a3
    /* 3C03C 8003B43C 1420FFFA */  bnez       $at, .L8003B428
    /* 3C040 8003B440 0322C825 */   or        $t9, $t9, $v0
  .L8003B444:
    /* 3C044 8003B444 01991024 */  and        $v0, $t4, $t9
    /* 3C048 8003B448 000210C0 */  sll        $v0, $v0, 3
    /* 3C04C 8003B44C 00A27821 */  addu       $t7, $a1, $v0
    /* 3C050 8003B450 91F80000 */  lbu        $t8, 0x0($t7)
    /* 3C054 8003B454 2B010011 */  slti       $at, $t8, 0x11
    /* 3C058 8003B458 5420001A */  bnel       $at, $zero, .L8003B4C4
    /* 3C05C 8003B45C 91E20001 */   lbu       $v0, 0x1($t7)
    /* 3C060 8003B460 91E80001 */  lbu        $t0, 0x1($t7)
  .L8003B464:
    /* 3C064 8003B464 2318FFF0 */  addi       $t8, $t8, -0x10 /* handwritten instruction */
    /* 3C068 8003B468 02088022 */  sub        $s0, $s0, $t0 /* handwritten instruction */
    /* 3C06C 8003B46C 0218082B */  sltu       $at, $s0, $t8
    /* 3C070 8003B470 10200008 */  beqz       $at, .L8003B494
    /* 3C074 8003B474 0119C806 */   srlv      $t9, $t9, $t0
  .L8003B478:
    /* 3C078 8003B478 92420000 */  lbu        $v0, 0x0($s2)
    /* 3C07C 8003B47C 26520001 */  addiu      $s2, $s2, 0x1
    /* 3C080 8003B480 02021004 */  sllv       $v0, $v0, $s0
    /* 3C084 8003B484 26100008 */  addiu      $s0, $s0, 0x8
    /* 3C088 8003B488 0218082A */  slt        $at, $s0, $t8
    /* 3C08C 8003B48C 1420FFFA */  bnez       $at, .L8003B478
    /* 3C090 8003B490 0322C825 */   or        $t9, $t9, $v0
  .L8003B494:
    /* 3C094 8003B494 00181040 */  sll        $v0, $t8, 1
    /* 3C098 8003B498 004B1021 */  addu       $v0, $v0, $t3
    /* 3C09C 8003B49C 94490000 */  lhu        $t1, 0x0($v0)
    /* 3C0A0 8003B4A0 8DE80004 */  lw         $t0, 0x4($t7)
    /* 3C0A4 8003B4A4 01394824 */  and        $t1, $t1, $t9
    /* 3C0A8 8003B4A8 000948C0 */  sll        $t1, $t1, 3
    /* 3C0AC 8003B4AC 01097821 */  addu       $t7, $t0, $t1
    /* 3C0B0 8003B4B0 91F80000 */  lbu        $t8, 0x0($t7)
    /* 3C0B4 8003B4B4 2F010011 */  sltiu      $at, $t8, 0x11
    /* 3C0B8 8003B4B8 5020FFEA */  beql       $at, $zero, .L8003B464
    /* 3C0BC 8003B4BC 91E80001 */   lbu       $t0, 0x1($t7)
    /* 3C0C0 8003B4C0 91E20001 */  lbu        $v0, 0x1($t7)
  .L8003B4C4:
    /* 3C0C4 8003B4C4 02028022 */  sub        $s0, $s0, $v0 /* handwritten instruction */
    /* 3C0C8 8003B4C8 0218082B */  sltu       $at, $s0, $t8
    /* 3C0CC 8003B4CC 10200008 */  beqz       $at, .L8003B4F0
    /* 3C0D0 8003B4D0 0059C806 */   srlv      $t9, $t9, $v0
  .L8003B4D4:
    /* 3C0D4 8003B4D4 92420000 */  lbu        $v0, 0x0($s2)
    /* 3C0D8 8003B4D8 26520001 */  addiu      $s2, $s2, 0x1
    /* 3C0DC 8003B4DC 02021004 */  sllv       $v0, $v0, $s0
    /* 3C0E0 8003B4E0 26100008 */  addiu      $s0, $s0, 0x8
    /* 3C0E4 8003B4E4 0218082A */  slt        $at, $s0, $t8
    /* 3C0E8 8003B4E8 1420FFFA */  bnez       $at, .L8003B4D4
    /* 3C0EC 8003B4EC 0322C825 */   or        $t9, $t9, $v0
  .L8003B4F0:
    /* 3C0F0 8003B4F0 00181040 */  sll        $v0, $t8, 1
    /* 3C0F4 8003B4F4 004B1021 */  addu       $v0, $v0, $t3
    /* 3C0F8 8003B4F8 94490000 */  lhu        $t1, 0x0($v0)
    /* 3C0FC 8003B4FC 95E30004 */  lhu        $v1, 0x4($t7)
    /* 3C100 8003B500 31C20003 */  andi       $v0, $t6, 0x3
    /* 3C104 8003B504 01394824 */  and        $t1, $t1, $t9
    /* 3C108 8003B508 02234022 */  sub        $t0, $s1, $v1 /* handwritten instruction */
    /* 3C10C 8003B50C 01094022 */  sub        $t0, $t0, $t1 /* handwritten instruction */
    /* 3C110 8003B510 0319C806 */  srlv       $t9, $t9, $t8
    /* 3C114 8003B514 1040000A */  beqz       $v0, .L8003B540
    /* 3C118 8003B518 02188022 */   sub       $s0, $s0, $t8 /* handwritten instruction */
    /* 3C11C 8003B51C 01C27022 */  sub        $t6, $t6, $v0 /* handwritten instruction */
  .L8003B520:
    /* 3C120 8003B520 910A0000 */  lbu        $t2, 0x0($t0)
    /* 3C124 8003B524 2042FFFF */  addi       $v0, $v0, -0x1 /* handwritten instruction */
    /* 3C128 8003B528 21080001 */  addi       $t0, $t0, 0x1 /* handwritten instruction */
    /* 3C12C 8003B52C 22310001 */  addi       $s1, $s1, 0x1 /* handwritten instruction */
    /* 3C130 8003B530 1440FFFB */  bnez       $v0, .L8003B520
    /* 3C134 8003B534 A22AFFFF */   sb        $t2, -0x1($s1)
    /* 3C138 8003B538 51C0FF74 */  beql       $t6, $zero, .L8003B30C
    /* 3C13C 8003B53C 0206082B */   sltu      $at, $s0, $a2
  .L8003B540:
    /* 3C140 8003B540 91020000 */  lbu        $v0, 0x0($t0)
    /* 3C144 8003B544 25CEFFFC */  addiu      $t6, $t6, -0x4
    /* 3C148 8003B548 25080004 */  addiu      $t0, $t0, 0x4
    /* 3C14C 8003B54C A2220000 */  sb         $v0, 0x0($s1)
    /* 3C150 8003B550 9103FFFD */  lbu        $v1, -0x3($t0)
    /* 3C154 8003B554 26310004 */  addiu      $s1, $s1, 0x4
    /* 3C158 8003B558 A223FFFD */  sb         $v1, -0x3($s1)
    /* 3C15C 8003B55C 9109FFFE */  lbu        $t1, -0x2($t0)
    /* 3C160 8003B560 A229FFFE */  sb         $t1, -0x2($s1)
    /* 3C164 8003B564 910AFFFF */  lbu        $t2, -0x1($t0)
    /* 3C168 8003B568 15C0FFF5 */  bnez       $t6, .L8003B540
    /* 3C16C 8003B56C A22AFFFF */   sb        $t2, -0x1($s1)
    /* 3C170 8003B570 0800ECC2 */  j          func_8003B308
    /* 3C174 8003B574 00000000 */   nop
  .L8003B578:
    /* 3C178 8003B578 3C018009 */  lui        $at, %hi(D_800918B8)
    /* 3C17C 8003B57C AC3218B8 */  sw         $s2, %lo(D_800918B8)($at)
    /* 3C180 8003B580 3C018009 */  lui        $at, %hi(D_800918BC)
    /* 3C184 8003B584 AC3118BC */  sw         $s1, %lo(D_800918BC)($at)
    /* 3C188 8003B588 3C01800B */  lui        $at, %hi(D_800B4930)
    /* 3C18C 8003B58C AC394930 */  sw         $t9, %lo(D_800B4930)($at)
    /* 3C190 8003B590 3C01800B */  lui        $at, %hi(D_800B4934)
    /* 3C194 8003B594 AC304934 */  sw         $s0, %lo(D_800B4934)($at)
    /* 3C198 8003B598 8FB20008 */  lw         $s2, 0x8($sp)
    /* 3C19C 8003B59C 8FB10004 */  lw         $s1, 0x4($sp)
    /* 3C1A0 8003B5A0 8FB00000 */  lw         $s0, 0x0($sp)
    /* 3C1A4 8003B5A4 03E00008 */  jr         $ra
    /* 3C1A8 8003B5A8 27BD0010 */   addiu     $sp, $sp, 0x10
endlabel rzipInflateCodes
    /* 3C1AC 8003B5AC 00000000 */  nop
