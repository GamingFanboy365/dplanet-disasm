.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* libultra audio: opens a compact sequence. */
glabel n_alCSeqNew
    /* 7B630 8007AA30 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 7B634 8007AA34 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7B638 8007AA38 AFA40028 */  sw         $a0, 0x28($sp)
    /* 7B63C 8007AA3C AFA5002C */  sw         $a1, 0x2C($sp)
    /* 7B640 8007AA40 8FAE002C */  lw         $t6, 0x2C($sp)
    /* 7B644 8007AA44 8FAF0028 */  lw         $t7, 0x28($sp)
    /* 7B648 8007AA48 ADEE0000 */  sw         $t6, 0x0($t7)
    /* 7B64C 8007AA4C 8FB80028 */  lw         $t8, 0x28($sp)
    /* 7B650 8007AA50 AF000004 */  sw         $zero, 0x4($t8)
    /* 7B654 8007AA54 8FB90028 */  lw         $t9, 0x28($sp)
    /* 7B658 8007AA58 AF200010 */  sw         $zero, 0x10($t9)
    /* 7B65C 8007AA5C 8FA80028 */  lw         $t0, 0x28($sp)
    /* 7B660 8007AA60 AD00000C */  sw         $zero, 0xC($t0)
    /* 7B664 8007AA64 8FAA0028 */  lw         $t2, 0x28($sp)
    /* 7B668 8007AA68 24090001 */  addiu      $t1, $zero, 0x1
    /* 7B66C 8007AA6C AD490014 */  sw         $t1, 0x14($t2)
    /* 7B670 8007AA70 AFA00024 */  sw         $zero, 0x24($sp)
  .L8007AA74:
    /* 7B674 8007AA74 8FAB0028 */  lw         $t3, 0x28($sp)
    /* 7B678 8007AA78 8FAC0024 */  lw         $t4, 0x24($sp)
    /* 7B67C 8007AA7C 016C6821 */  addu       $t5, $t3, $t4
    /* 7B680 8007AA80 A1A000A8 */  sb         $zero, 0xA8($t5)
    /* 7B684 8007AA84 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 7B688 8007AA88 8FAE0028 */  lw         $t6, 0x28($sp)
    /* 7B68C 8007AA8C 000FC080 */  sll        $t8, $t7, 2
    /* 7B690 8007AA90 01D8C821 */  addu       $t9, $t6, $t8
    /* 7B694 8007AA94 AF200058 */  sw         $zero, 0x58($t9)
    /* 7B698 8007AA98 8FA80028 */  lw         $t0, 0x28($sp)
    /* 7B69C 8007AA9C 8FA90024 */  lw         $t1, 0x24($sp)
    /* 7B6A0 8007AAA0 01095021 */  addu       $t2, $t0, $t1
    /* 7B6A4 8007AAA4 A1400098 */  sb         $zero, 0x98($t2)
    /* 7B6A8 8007AAA8 8FAB0028 */  lw         $t3, 0x28($sp)
    /* 7B6AC 8007AAAC 8FAD0024 */  lw         $t5, 0x24($sp)
    /* 7B6B0 8007AAB0 8D6C0000 */  lw         $t4, 0x0($t3)
    /* 7B6B4 8007AAB4 000D7880 */  sll        $t7, $t5, 2
    /* 7B6B8 8007AAB8 018F7021 */  addu       $t6, $t4, $t7
    /* 7B6BC 8007AABC 8DD80000 */  lw         $t8, 0x0($t6)
    /* 7B6C0 8007AAC0 AFB80020 */  sw         $t8, 0x20($sp)
    /* 7B6C4 8007AAC4 8FB90020 */  lw         $t9, 0x20($sp)
    /* 7B6C8 8007AAC8 1320001B */  beqz       $t9, .L8007AB38
    /* 7B6CC 8007AACC 00000000 */   nop
    /* 7B6D0 8007AAD0 8FA80024 */  lw         $t0, 0x24($sp)
    /* 7B6D4 8007AAD4 24090001 */  addiu      $t1, $zero, 0x1
    /* 7B6D8 8007AAD8 01095004 */  sllv       $t2, $t1, $t0
    /* 7B6DC 8007AADC AFAA001C */  sw         $t2, 0x1C($sp)
    /* 7B6E0 8007AAE0 8FAB0028 */  lw         $t3, 0x28($sp)
    /* 7B6E4 8007AAE4 8FAC001C */  lw         $t4, 0x1C($sp)
    /* 7B6E8 8007AAE8 8D6D0004 */  lw         $t5, 0x4($t3)
    /* 7B6EC 8007AAEC 01AC7825 */  or         $t7, $t5, $t4
    /* 7B6F0 8007AAF0 AD6F0004 */  sw         $t7, 0x4($t3)
    /* 7B6F4 8007AAF4 8FA80024 */  lw         $t0, 0x24($sp)
    /* 7B6F8 8007AAF8 8FAE002C */  lw         $t6, 0x2C($sp)
    /* 7B6FC 8007AAFC 8FB80020 */  lw         $t8, 0x20($sp)
    /* 7B700 8007AB00 8FA90028 */  lw         $t1, 0x28($sp)
    /* 7B704 8007AB04 00085080 */  sll        $t2, $t0, 2
    /* 7B708 8007AB08 01D8C821 */  addu       $t9, $t6, $t8
    /* 7B70C 8007AB0C 012A6821 */  addu       $t5, $t1, $t2
    /* 7B710 8007AB10 ADB90018 */  sw         $t9, 0x18($t5)
    /* 7B714 8007AB14 8FA40028 */  lw         $a0, 0x28($sp)
    /* 7B718 8007AB18 0C01EE13 */  jal        __n_alCSeqGetDelta
    /* 7B71C 8007AB1C 8FA50024 */   lw        $a1, 0x24($sp)
    /* 7B720 8007AB20 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 7B724 8007AB24 8FAC0028 */  lw         $t4, 0x28($sp)
    /* 7B728 8007AB28 000F5880 */  sll        $t3, $t7, 2
    /* 7B72C 8007AB2C 018B7021 */  addu       $t6, $t4, $t3
    /* 7B730 8007AB30 10000006 */  b          .L8007AB4C
    /* 7B734 8007AB34 ADC200B8 */   sw        $v0, 0xB8($t6)
  .L8007AB38:
    /* 7B738 8007AB38 8FA80024 */  lw         $t0, 0x24($sp)
    /* 7B73C 8007AB3C 8FB80028 */  lw         $t8, 0x28($sp)
    /* 7B740 8007AB40 00084880 */  sll        $t1, $t0, 2
    /* 7B744 8007AB44 03095021 */  addu       $t2, $t8, $t1
    /* 7B748 8007AB48 AD400018 */  sw         $zero, 0x18($t2)
  .L8007AB4C:
    /* 7B74C 8007AB4C 8FB90024 */  lw         $t9, 0x24($sp)
    /* 7B750 8007AB50 272D0001 */  addiu      $t5, $t9, 0x1
    /* 7B754 8007AB54 2DA10010 */  sltiu      $at, $t5, 0x10
    /* 7B758 8007AB58 1420FFC6 */  bnez       $at, .L8007AA74
    /* 7B75C 8007AB5C AFAD0024 */   sw        $t5, 0x24($sp)
    /* 7B760 8007AB60 8FAF0028 */  lw         $t7, 0x28($sp)
    /* 7B764 8007AB64 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 7B768 8007AB68 44812000 */  mtc1       $at, $f4
    /* 7B76C 8007AB6C 8DEC0000 */  lw         $t4, 0x0($t7)
    /* 7B770 8007AB70 8D8B0040 */  lw         $t3, 0x40($t4)
    /* 7B774 8007AB74 448B3000 */  mtc1       $t3, $f6
    /* 7B778 8007AB78 05610005 */  bgez       $t3, .L8007AB90
    /* 7B77C 8007AB7C 46803220 */   cvt.s.w   $f8, $f6
    /* 7B780 8007AB80 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 7B784 8007AB84 44815000 */  mtc1       $at, $f10
    /* 7B788 8007AB88 00000000 */  nop
    /* 7B78C 8007AB8C 460A4200 */  add.s      $f8, $f8, $f10
  .L8007AB90:
    /* 7B790 8007AB90 46082403 */  div.s      $f16, $f4, $f8
    /* 7B794 8007AB94 E5F00008 */  swc1       $f16, 0x8($t7)
    /* 7B798 8007AB98 10000001 */  b          .L8007ABA0
    /* 7B79C 8007AB9C 00000000 */   nop
  .L8007ABA0:
    /* 7B7A0 8007ABA0 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7B7A4 8007ABA4 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 7B7A8 8007ABA8 03E00008 */  jr         $ra
    /* 7B7AC 8007ABAC 00000000 */   nop
endlabel n_alCSeqNew

/* libultra audio: next event of all tracks. */
glabel n_alCSeqNextEvent
    /* 7B7B0 8007ABB0 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 7B7B4 8007ABB4 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 7B7B8 8007ABB8 AFA40038 */  sw         $a0, 0x38($sp)
    /* 7B7BC 8007ABBC AFA5003C */  sw         $a1, 0x3C($sp)
    /* 7B7C0 8007ABC0 AFA60040 */  sw         $a2, 0x40($sp)
    /* 7B7C4 8007ABC4 AFB00018 */  sw         $s0, 0x18($sp)
    /* 7B7C8 8007ABC8 240EFFFF */  addiu      $t6, $zero, -0x1
    /* 7B7CC 8007ABCC AFAE0030 */  sw         $t6, 0x30($sp)
    /* 7B7D0 8007ABD0 8FAF0038 */  lw         $t7, 0x38($sp)
    /* 7B7D4 8007ABD4 8DF80010 */  lw         $t8, 0x10($t7)
    /* 7B7D8 8007ABD8 AFB80028 */  sw         $t8, 0x28($sp)
    /* 7B7DC 8007ABDC AFA00034 */  sw         $zero, 0x34($sp)
  .L8007ABE0:
    /* 7B7E0 8007ABE0 8FB90038 */  lw         $t9, 0x38($sp)
    /* 7B7E4 8007ABE4 8FA90034 */  lw         $t1, 0x34($sp)
    /* 7B7E8 8007ABE8 8F280004 */  lw         $t0, 0x4($t9)
    /* 7B7EC 8007ABEC 01285006 */  srlv       $t2, $t0, $t1
    /* 7B7F0 8007ABF0 314B0001 */  andi       $t3, $t2, 0x1
    /* 7B7F4 8007ABF4 1160001E */  beqz       $t3, .L8007AC70
    /* 7B7F8 8007ABF8 00000000 */   nop
    /* 7B7FC 8007ABFC 8FAC0038 */  lw         $t4, 0x38($sp)
    /* 7B800 8007AC00 8D8D0014 */  lw         $t5, 0x14($t4)
    /* 7B804 8007AC04 11A00009 */  beqz       $t5, .L8007AC2C
    /* 7B808 8007AC08 00000000 */   nop
    /* 7B80C 8007AC0C 8FAF0034 */  lw         $t7, 0x34($sp)
    /* 7B810 8007AC10 8FAE0038 */  lw         $t6, 0x38($sp)
    /* 7B814 8007AC14 8FA90028 */  lw         $t1, 0x28($sp)
    /* 7B818 8007AC18 000FC080 */  sll        $t8, $t7, 2
    /* 7B81C 8007AC1C 01D8C821 */  addu       $t9, $t6, $t8
    /* 7B820 8007AC20 8F2800B8 */  lw         $t0, 0xB8($t9)
    /* 7B824 8007AC24 01095023 */  subu       $t2, $t0, $t1
    /* 7B828 8007AC28 AF2A00B8 */  sw         $t2, 0xB8($t9)
  .L8007AC2C:
    /* 7B82C 8007AC2C 8FAC0034 */  lw         $t4, 0x34($sp)
    /* 7B830 8007AC30 8FAB0038 */  lw         $t3, 0x38($sp)
    /* 7B834 8007AC34 8FB80030 */  lw         $t8, 0x30($sp)
    /* 7B838 8007AC38 000C6880 */  sll        $t5, $t4, 2
    /* 7B83C 8007AC3C 016D7821 */  addu       $t7, $t3, $t5
    /* 7B840 8007AC40 8DEE00B8 */  lw         $t6, 0xB8($t7)
    /* 7B844 8007AC44 01D8082B */  sltu       $at, $t6, $t8
    /* 7B848 8007AC48 10200009 */  beqz       $at, .L8007AC70
    /* 7B84C 8007AC4C 00000000 */   nop
    /* 7B850 8007AC50 8FA90034 */  lw         $t1, 0x34($sp)
    /* 7B854 8007AC54 8FA80038 */  lw         $t0, 0x38($sp)
    /* 7B858 8007AC58 00095080 */  sll        $t2, $t1, 2
    /* 7B85C 8007AC5C 010AC821 */  addu       $t9, $t0, $t2
    /* 7B860 8007AC60 8F2C00B8 */  lw         $t4, 0xB8($t9)
    /* 7B864 8007AC64 AFAC0030 */  sw         $t4, 0x30($sp)
    /* 7B868 8007AC68 8FAB0034 */  lw         $t3, 0x34($sp)
    /* 7B86C 8007AC6C AFAB002C */  sw         $t3, 0x2C($sp)
  .L8007AC70:
    /* 7B870 8007AC70 8FAD0034 */  lw         $t5, 0x34($sp)
    /* 7B874 8007AC74 25AF0001 */  addiu      $t7, $t5, 0x1
    /* 7B878 8007AC78 2DE10010 */  sltiu      $at, $t7, 0x10
    /* 7B87C 8007AC7C 1420FFD8 */  bnez       $at, .L8007ABE0
    /* 7B880 8007AC80 AFAF0034 */   sw        $t7, 0x34($sp)
    /* 7B884 8007AC84 8FA40038 */  lw         $a0, 0x38($sp)
    /* 7B888 8007AC88 8FA5002C */  lw         $a1, 0x2C($sp)
    /* 7B88C 8007AC8C 8FA6003C */  lw         $a2, 0x3C($sp)
    /* 7B890 8007AC90 0C01EB4B */  jal        __n_alCSeqGetTrackEvent
    /* 7B894 8007AC94 8FA70040 */   lw        $a3, 0x40($sp)
    /* 7B898 8007AC98 8FAE0030 */  lw         $t6, 0x30($sp)
    /* 7B89C 8007AC9C 8FB8003C */  lw         $t8, 0x3C($sp)
    /* 7B8A0 8007ACA0 AF0E0004 */  sw         $t6, 0x4($t8)
    /* 7B8A4 8007ACA4 8FA90038 */  lw         $t1, 0x38($sp)
    /* 7B8A8 8007ACA8 8FAA0030 */  lw         $t2, 0x30($sp)
    /* 7B8AC 8007ACAC 8D28000C */  lw         $t0, 0xC($t1)
    /* 7B8B0 8007ACB0 010AC821 */  addu       $t9, $t0, $t2
    /* 7B8B4 8007ACB4 AD39000C */  sw         $t9, 0xC($t1)
    /* 7B8B8 8007ACB8 8FAC0030 */  lw         $t4, 0x30($sp)
    /* 7B8BC 8007ACBC 8FAB0038 */  lw         $t3, 0x38($sp)
    /* 7B8C0 8007ACC0 AD6C0010 */  sw         $t4, 0x10($t3)
    /* 7B8C4 8007ACC4 8FAD003C */  lw         $t5, 0x3C($sp)
    /* 7B8C8 8007ACC8 24010012 */  addiu      $at, $zero, 0x12
    /* 7B8CC 8007ACCC 85AF0000 */  lh         $t7, 0x0($t5)
    /* 7B8D0 8007ACD0 11E1000C */  beq        $t7, $at, .L8007AD04
    /* 7B8D4 8007ACD4 00000000 */   nop
    /* 7B8D8 8007ACD8 8FA40038 */  lw         $a0, 0x38($sp)
    /* 7B8DC 8007ACDC 0C01EE13 */  jal        __n_alCSeqGetDelta
    /* 7B8E0 8007ACE0 8FA5002C */   lw        $a1, 0x2C($sp)
    /* 7B8E4 8007ACE4 8FB8002C */  lw         $t8, 0x2C($sp)
    /* 7B8E8 8007ACE8 8FAE0038 */  lw         $t6, 0x38($sp)
    /* 7B8EC 8007ACEC 00408025 */  or         $s0, $v0, $zero
    /* 7B8F0 8007ACF0 00184080 */  sll        $t0, $t8, 2
    /* 7B8F4 8007ACF4 01C85021 */  addu       $t2, $t6, $t0
    /* 7B8F8 8007ACF8 8D5900B8 */  lw         $t9, 0xB8($t2)
    /* 7B8FC 8007ACFC 03304821 */  addu       $t1, $t9, $s0
    /* 7B900 8007AD00 AD4900B8 */  sw         $t1, 0xB8($t2)
  .L8007AD04:
    /* 7B904 8007AD04 8FAB0038 */  lw         $t3, 0x38($sp)
    /* 7B908 8007AD08 240C0001 */  addiu      $t4, $zero, 0x1
    /* 7B90C 8007AD0C AD6C0014 */  sw         $t4, 0x14($t3)
    /* 7B910 8007AD10 10000001 */  b          .L8007AD18
    /* 7B914 8007AD14 00000000 */   nop
  .L8007AD18:
    /* 7B918 8007AD18 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 7B91C 8007AD1C 8FB00018 */  lw         $s0, 0x18($sp)
    /* 7B920 8007AD20 27BD0038 */  addiu      $sp, $sp, 0x38
    /* 7B924 8007AD24 03E00008 */  jr         $ra
    /* 7B928 8007AD28 00000000 */   nop
endlabel n_alCSeqNextEvent

/* libultra audio: reads an event of one track. */
glabel __n_alCSeqGetTrackEvent
    /* 7B92C 8007AD2C 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 7B930 8007AD30 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7B934 8007AD34 AFA40030 */  sw         $a0, 0x30($sp)
    /* 7B938 8007AD38 AFA50034 */  sw         $a1, 0x34($sp)
    /* 7B93C 8007AD3C AFA60038 */  sw         $a2, 0x38($sp)
    /* 7B940 8007AD40 AFA7003C */  sw         $a3, 0x3C($sp)
    /* 7B944 8007AD44 8FA40030 */  lw         $a0, 0x30($sp)
    /* 7B948 8007AD48 0C01ED96 */  jal        __n_alCSeqGetByte
    /* 7B94C 8007AD4C 8FA50034 */   lw        $a1, 0x34($sp)
    /* 7B950 8007AD50 A3A2002B */  sb         $v0, 0x2B($sp)
    /* 7B954 8007AD54 93AE002B */  lbu        $t6, 0x2B($sp)
    /* 7B958 8007AD58 240100FF */  addiu      $at, $zero, 0xFF
    /* 7B95C 8007AD5C 15C100B9 */  bne        $t6, $at, .L8007B044
    /* 7B960 8007AD60 00000000 */   nop
    /* 7B964 8007AD64 8FA40030 */  lw         $a0, 0x30($sp)
    /* 7B968 8007AD68 0C01ED96 */  jal        __n_alCSeqGetByte
    /* 7B96C 8007AD6C 8FA50034 */   lw        $a1, 0x34($sp)
    /* 7B970 8007AD70 A3A20023 */  sb         $v0, 0x23($sp)
    /* 7B974 8007AD74 93AF0023 */  lbu        $t7, 0x23($sp)
    /* 7B978 8007AD78 24010051 */  addiu      $at, $zero, 0x51
    /* 7B97C 8007AD7C 15E1001E */  bne        $t7, $at, .L8007ADF8
    /* 7B980 8007AD80 00000000 */   nop
    /* 7B984 8007AD84 8FB90038 */  lw         $t9, 0x38($sp)
    /* 7B988 8007AD88 24180003 */  addiu      $t8, $zero, 0x3
    /* 7B98C 8007AD8C A7380000 */  sh         $t8, 0x0($t9)
    /* 7B990 8007AD90 93A8002B */  lbu        $t0, 0x2B($sp)
    /* 7B994 8007AD94 8FA90038 */  lw         $t1, 0x38($sp)
    /* 7B998 8007AD98 A1280008 */  sb         $t0, 0x8($t1)
    /* 7B99C 8007AD9C 93AA0023 */  lbu        $t2, 0x23($sp)
    /* 7B9A0 8007ADA0 8FAB0038 */  lw         $t3, 0x38($sp)
    /* 7B9A4 8007ADA4 A16A0009 */  sb         $t2, 0x9($t3)
    /* 7B9A8 8007ADA8 8FA40030 */  lw         $a0, 0x30($sp)
    /* 7B9AC 8007ADAC 0C01ED96 */  jal        __n_alCSeqGetByte
    /* 7B9B0 8007ADB0 8FA50034 */   lw        $a1, 0x34($sp)
    /* 7B9B4 8007ADB4 8FAC0038 */  lw         $t4, 0x38($sp)
    /* 7B9B8 8007ADB8 A182000B */  sb         $v0, 0xB($t4)
    /* 7B9BC 8007ADBC 8FA40030 */  lw         $a0, 0x30($sp)
    /* 7B9C0 8007ADC0 0C01ED96 */  jal        __n_alCSeqGetByte
    /* 7B9C4 8007ADC4 8FA50034 */   lw        $a1, 0x34($sp)
    /* 7B9C8 8007ADC8 8FAD0038 */  lw         $t5, 0x38($sp)
    /* 7B9CC 8007ADCC A1A2000C */  sb         $v0, 0xC($t5)
    /* 7B9D0 8007ADD0 8FA40030 */  lw         $a0, 0x30($sp)
    /* 7B9D4 8007ADD4 0C01ED96 */  jal        __n_alCSeqGetByte
    /* 7B9D8 8007ADD8 8FA50034 */   lw        $a1, 0x34($sp)
    /* 7B9DC 8007ADDC 8FAE0038 */  lw         $t6, 0x38($sp)
    /* 7B9E0 8007ADE0 A1C2000D */  sb         $v0, 0xD($t6)
    /* 7B9E4 8007ADE4 8FAF0030 */  lw         $t7, 0x30($sp)
    /* 7B9E8 8007ADE8 8FB80034 */  lw         $t8, 0x34($sp)
    /* 7B9EC 8007ADEC 01F8C821 */  addu       $t9, $t7, $t8
    /* 7B9F0 8007ADF0 10000092 */  b          .L8007B03C
    /* 7B9F4 8007ADF4 A32000A8 */   sb        $zero, 0xA8($t9)
  .L8007ADF8:
    /* 7B9F8 8007ADF8 93A80023 */  lbu        $t0, 0x23($sp)
    /* 7B9FC 8007ADFC 2401002F */  addiu      $at, $zero, 0x2F
    /* 7BA00 8007AE00 15010017 */  bne        $t0, $at, .L8007AE60
    /* 7BA04 8007AE04 00000000 */   nop
    /* 7BA08 8007AE08 8FA90034 */  lw         $t1, 0x34($sp)
    /* 7BA0C 8007AE0C 240A0001 */  addiu      $t2, $zero, 0x1
    /* 7BA10 8007AE10 012A5804 */  sllv       $t3, $t2, $t1
    /* 7BA14 8007AE14 AFAB001C */  sw         $t3, 0x1C($sp)
    /* 7BA18 8007AE18 8FAC0030 */  lw         $t4, 0x30($sp)
    /* 7BA1C 8007AE1C 8FAE001C */  lw         $t6, 0x1C($sp)
    /* 7BA20 8007AE20 8D8D0004 */  lw         $t5, 0x4($t4)
    /* 7BA24 8007AE24 01AE7826 */  xor        $t7, $t5, $t6
    /* 7BA28 8007AE28 AD8F0004 */  sw         $t7, 0x4($t4)
    /* 7BA2C 8007AE2C 8FB80030 */  lw         $t8, 0x30($sp)
    /* 7BA30 8007AE30 8F190004 */  lw         $t9, 0x4($t8)
    /* 7BA34 8007AE34 13200005 */  beqz       $t9, .L8007AE4C
    /* 7BA38 8007AE38 00000000 */   nop
    /* 7BA3C 8007AE3C 8FAA0038 */  lw         $t2, 0x38($sp)
    /* 7BA40 8007AE40 24080012 */  addiu      $t0, $zero, 0x12
    /* 7BA44 8007AE44 10000004 */  b          .L8007AE58
    /* 7BA48 8007AE48 A5480000 */   sh        $t0, 0x0($t2)
  .L8007AE4C:
    /* 7BA4C 8007AE4C 8FAB0038 */  lw         $t3, 0x38($sp)
    /* 7BA50 8007AE50 24090004 */  addiu      $t1, $zero, 0x4
    /* 7BA54 8007AE54 A5690000 */  sh         $t1, 0x0($t3)
  .L8007AE58:
    /* 7BA58 8007AE58 10000078 */  b          .L8007B03C
    /* 7BA5C 8007AE5C 00000000 */   nop
  .L8007AE60:
    /* 7BA60 8007AE60 93AD0023 */  lbu        $t5, 0x23($sp)
    /* 7BA64 8007AE64 2401002E */  addiu      $at, $zero, 0x2E
    /* 7BA68 8007AE68 15A1001A */  bne        $t5, $at, .L8007AED4
    /* 7BA6C 8007AE6C 00000000 */   nop
    /* 7BA70 8007AE70 8FA40030 */  lw         $a0, 0x30($sp)
    /* 7BA74 8007AE74 0C01ED96 */  jal        __n_alCSeqGetByte
    /* 7BA78 8007AE78 8FA50034 */   lw        $a1, 0x34($sp)
    /* 7BA7C 8007AE7C A3A2002B */  sb         $v0, 0x2B($sp)
    /* 7BA80 8007AE80 93AE002B */  lbu        $t6, 0x2B($sp)
    /* 7BA84 8007AE84 8FAC0038 */  lw         $t4, 0x38($sp)
    /* 7BA88 8007AE88 000E7A00 */  sll        $t7, $t6, 8
    /* 7BA8C 8007AE8C AD8F000C */  sw         $t7, 0xC($t4)
    /* 7BA90 8007AE90 8FA40030 */  lw         $a0, 0x30($sp)
    /* 7BA94 8007AE94 0C01ED96 */  jal        __n_alCSeqGetByte
    /* 7BA98 8007AE98 8FA50034 */   lw        $a1, 0x34($sp)
    /* 7BA9C 8007AE9C A3A2002B */  sb         $v0, 0x2B($sp)
    /* 7BAA0 8007AEA0 8FB80038 */  lw         $t8, 0x38($sp)
    /* 7BAA4 8007AEA4 93A8002B */  lbu        $t0, 0x2B($sp)
    /* 7BAA8 8007AEA8 8F19000C */  lw         $t9, 0xC($t8)
    /* 7BAAC 8007AEAC 03285021 */  addu       $t2, $t9, $t0
    /* 7BAB0 8007AEB0 AF0A000C */  sw         $t2, 0xC($t8)
    /* 7BAB4 8007AEB4 8FA90030 */  lw         $t1, 0x30($sp)
    /* 7BAB8 8007AEB8 8FAB0034 */  lw         $t3, 0x34($sp)
    /* 7BABC 8007AEBC 012B6821 */  addu       $t5, $t1, $t3
    /* 7BAC0 8007AEC0 A1A000A8 */  sb         $zero, 0xA8($t5)
    /* 7BAC4 8007AEC4 8FAF0038 */  lw         $t7, 0x38($sp)
    /* 7BAC8 8007AEC8 240E0013 */  addiu      $t6, $zero, 0x13
    /* 7BACC 8007AECC 1000005B */  b          .L8007B03C
    /* 7BAD0 8007AED0 A5EE0000 */   sh        $t6, 0x0($t7)
  .L8007AED4:
    /* 7BAD4 8007AED4 93AC0023 */  lbu        $t4, 0x23($sp)
    /* 7BAD8 8007AED8 2401002D */  addiu      $at, $zero, 0x2D
    /* 7BADC 8007AEDC 15810057 */  bne        $t4, $at, .L8007B03C
    /* 7BAE0 8007AEE0 00000000 */   nop
    /* 7BAE4 8007AEE4 8FA80034 */  lw         $t0, 0x34($sp)
    /* 7BAE8 8007AEE8 8FB90030 */  lw         $t9, 0x30($sp)
    /* 7BAEC 8007AEEC 00085080 */  sll        $t2, $t0, 2
    /* 7BAF0 8007AEF0 032AC021 */  addu       $t8, $t9, $t2
    /* 7BAF4 8007AEF4 8F090018 */  lw         $t1, 0x18($t8)
    /* 7BAF8 8007AEF8 AFA90024 */  sw         $t1, 0x24($sp)
    /* 7BAFC 8007AEFC 8FAB0024 */  lw         $t3, 0x24($sp)
    /* 7BB00 8007AF00 916D0000 */  lbu        $t5, 0x0($t3)
    /* 7BB04 8007AF04 256E0001 */  addiu      $t6, $t3, 0x1
    /* 7BB08 8007AF08 AFAE0024 */  sw         $t6, 0x24($sp)
    /* 7BB0C 8007AF0C A3AD002A */  sb         $t5, 0x2A($sp)
    /* 7BB10 8007AF10 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 7BB14 8007AF14 91EC0000 */  lbu        $t4, 0x0($t7)
    /* 7BB18 8007AF18 A3AC0029 */  sb         $t4, 0x29($sp)
    /* 7BB1C 8007AF1C 93A80029 */  lbu        $t0, 0x29($sp)
    /* 7BB20 8007AF20 11000004 */  beqz       $t0, .L8007AF34
    /* 7BB24 8007AF24 00000000 */   nop
    /* 7BB28 8007AF28 8FB9003C */  lw         $t9, 0x3C($sp)
    /* 7BB2C 8007AF2C 1720000C */  bnez       $t9, .L8007AF60
    /* 7BB30 8007AF30 00000000 */   nop
  .L8007AF34:
    /* 7BB34 8007AF34 93AA002A */  lbu        $t2, 0x2A($sp)
    /* 7BB38 8007AF38 8FB80024 */  lw         $t8, 0x24($sp)
    /* 7BB3C 8007AF3C A30A0000 */  sb         $t2, 0x0($t8)
    /* 7BB40 8007AF40 8FAE0034 */  lw         $t6, 0x34($sp)
    /* 7BB44 8007AF44 8FA90024 */  lw         $t1, 0x24($sp)
    /* 7BB48 8007AF48 8FAB0030 */  lw         $t3, 0x30($sp)
    /* 7BB4C 8007AF4C 000E7880 */  sll        $t7, $t6, 2
    /* 7BB50 8007AF50 252D0005 */  addiu      $t5, $t1, 0x5
    /* 7BB54 8007AF54 016F6021 */  addu       $t4, $t3, $t7
    /* 7BB58 8007AF58 10000031 */  b          .L8007B020
    /* 7BB5C 8007AF5C AD8D0018 */   sw        $t5, 0x18($t4)
  .L8007AF60:
    /* 7BB60 8007AF60 93A80029 */  lbu        $t0, 0x29($sp)
    /* 7BB64 8007AF64 240100FF */  addiu      $at, $zero, 0xFF
    /* 7BB68 8007AF68 11010005 */  beq        $t0, $at, .L8007AF80
    /* 7BB6C 8007AF6C 00000000 */   nop
    /* 7BB70 8007AF70 93B90029 */  lbu        $t9, 0x29($sp)
    /* 7BB74 8007AF74 8FB80024 */  lw         $t8, 0x24($sp)
    /* 7BB78 8007AF78 272AFFFF */  addiu      $t2, $t9, -0x1
    /* 7BB7C 8007AF7C A30A0000 */  sb         $t2, 0x0($t8)
  .L8007AF80:
    /* 7BB80 8007AF80 8FA90024 */  lw         $t1, 0x24($sp)
    /* 7BB84 8007AF84 252E0001 */  addiu      $t6, $t1, 0x1
    /* 7BB88 8007AF88 AFAE0024 */  sw         $t6, 0x24($sp)
    /* 7BB8C 8007AF8C 8FAB0024 */  lw         $t3, 0x24($sp)
    /* 7BB90 8007AF90 916F0000 */  lbu        $t7, 0x0($t3)
    /* 7BB94 8007AF94 256C0001 */  addiu      $t4, $t3, 0x1
    /* 7BB98 8007AF98 AFAC0024 */  sw         $t4, 0x24($sp)
    /* 7BB9C 8007AF9C 000F6E00 */  sll        $t5, $t7, 24
    /* 7BBA0 8007AFA0 AFAD002C */  sw         $t5, 0x2C($sp)
    /* 7BBA4 8007AFA4 8FB90024 */  lw         $t9, 0x24($sp)
    /* 7BBA8 8007AFA8 8FA8002C */  lw         $t0, 0x2C($sp)
    /* 7BBAC 8007AFAC 932A0000 */  lbu        $t2, 0x0($t9)
    /* 7BBB0 8007AFB0 272E0001 */  addiu      $t6, $t9, 0x1
    /* 7BBB4 8007AFB4 AFAE0024 */  sw         $t6, 0x24($sp)
    /* 7BBB8 8007AFB8 000AC400 */  sll        $t8, $t2, 16
    /* 7BBBC 8007AFBC 01184821 */  addu       $t1, $t0, $t8
    /* 7BBC0 8007AFC0 AFA9002C */  sw         $t1, 0x2C($sp)
    /* 7BBC4 8007AFC4 8FAD0024 */  lw         $t5, 0x24($sp)
    /* 7BBC8 8007AFC8 8FAF002C */  lw         $t7, 0x2C($sp)
    /* 7BBCC 8007AFCC 91AB0000 */  lbu        $t3, 0x0($t5)
    /* 7BBD0 8007AFD0 25A80001 */  addiu      $t0, $t5, 0x1
    /* 7BBD4 8007AFD4 AFA80024 */  sw         $t0, 0x24($sp)
    /* 7BBD8 8007AFD8 000B6200 */  sll        $t4, $t3, 8
    /* 7BBDC 8007AFDC 01EC5021 */  addu       $t2, $t7, $t4
    /* 7BBE0 8007AFE0 AFAA002C */  sw         $t2, 0x2C($sp)
    /* 7BBE4 8007AFE4 8FA90024 */  lw         $t1, 0x24($sp)
    /* 7BBE8 8007AFE8 8FB8002C */  lw         $t8, 0x2C($sp)
    /* 7BBEC 8007AFEC 91390000 */  lbu        $t9, 0x0($t1)
    /* 7BBF0 8007AFF0 252B0001 */  addiu      $t3, $t1, 0x1
    /* 7BBF4 8007AFF4 AFAB0024 */  sw         $t3, 0x24($sp)
    /* 7BBF8 8007AFF8 03197021 */  addu       $t6, $t8, $t9
    /* 7BBFC 8007AFFC AFAE002C */  sw         $t6, 0x2C($sp)
    /* 7BC00 8007B000 8FA80034 */  lw         $t0, 0x34($sp)
    /* 7BC04 8007B004 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 7BC08 8007B008 8FAC002C */  lw         $t4, 0x2C($sp)
    /* 7BC0C 8007B00C 8FAD0030 */  lw         $t5, 0x30($sp)
    /* 7BC10 8007B010 0008C080 */  sll        $t8, $t0, 2
    /* 7BC14 8007B014 01EC5023 */  subu       $t2, $t7, $t4
    /* 7BC18 8007B018 01B8C821 */  addu       $t9, $t5, $t8
    /* 7BC1C 8007B01C AF2A0018 */  sw         $t2, 0x18($t9)
  .L8007B020:
    /* 7BC20 8007B020 8FAE0030 */  lw         $t6, 0x30($sp)
    /* 7BC24 8007B024 8FA90034 */  lw         $t1, 0x34($sp)
    /* 7BC28 8007B028 01C95821 */  addu       $t3, $t6, $t1
    /* 7BC2C 8007B02C A16000A8 */  sb         $zero, 0xA8($t3)
    /* 7BC30 8007B030 8FAC0038 */  lw         $t4, 0x38($sp)
    /* 7BC34 8007B034 240F0014 */  addiu      $t7, $zero, 0x14
    /* 7BC38 8007B038 A58F0000 */  sh         $t7, 0x0($t4)
  .L8007B03C:
    /* 7BC3C 8007B03C 10000040 */  b          .L8007B140
    /* 7BC40 8007B040 00000000 */   nop
  .L8007B044:
    /* 7BC44 8007B044 8FAD0038 */  lw         $t5, 0x38($sp)
    /* 7BC48 8007B048 24080001 */  addiu      $t0, $zero, 0x1
    /* 7BC4C 8007B04C A5A80000 */  sh         $t0, 0x0($t5)
    /* 7BC50 8007B050 93B8002B */  lbu        $t8, 0x2B($sp)
    /* 7BC54 8007B054 330A0080 */  andi       $t2, $t8, 0x80
    /* 7BC58 8007B058 11400013 */  beqz       $t2, .L8007B0A8
    /* 7BC5C 8007B05C 00000000 */   nop
    /* 7BC60 8007B060 93B9002B */  lbu        $t9, 0x2B($sp)
    /* 7BC64 8007B064 8FA90034 */  lw         $t1, 0x34($sp)
    /* 7BC68 8007B068 8FAF0038 */  lw         $t7, 0x38($sp)
    /* 7BC6C 8007B06C 332E00F0 */  andi       $t6, $t9, 0xF0
    /* 7BC70 8007B070 01C95825 */  or         $t3, $t6, $t1
    /* 7BC74 8007B074 A1EB0008 */  sb         $t3, 0x8($t7)
    /* 7BC78 8007B078 8FA40030 */  lw         $a0, 0x30($sp)
    /* 7BC7C 8007B07C 0C01ED96 */  jal        __n_alCSeqGetByte
    /* 7BC80 8007B080 8FA50034 */   lw        $a1, 0x34($sp)
    /* 7BC84 8007B084 8FAC0038 */  lw         $t4, 0x38($sp)
    /* 7BC88 8007B088 A1820009 */  sb         $v0, 0x9($t4)
    /* 7BC8C 8007B08C 8FA80038 */  lw         $t0, 0x38($sp)
    /* 7BC90 8007B090 8FB80030 */  lw         $t8, 0x30($sp)
    /* 7BC94 8007B094 8FAA0034 */  lw         $t2, 0x34($sp)
    /* 7BC98 8007B098 910D0008 */  lbu        $t5, 0x8($t0)
    /* 7BC9C 8007B09C 030AC821 */  addu       $t9, $t8, $t2
    /* 7BCA0 8007B0A0 1000000A */  b          .L8007B0CC
    /* 7BCA4 8007B0A4 A32D00A8 */   sb        $t5, 0xA8($t9)
  .L8007B0A8:
    /* 7BCA8 8007B0A8 8FAE0030 */  lw         $t6, 0x30($sp)
    /* 7BCAC 8007B0AC 8FA90034 */  lw         $t1, 0x34($sp)
    /* 7BCB0 8007B0B0 8FAC0038 */  lw         $t4, 0x38($sp)
    /* 7BCB4 8007B0B4 01C95821 */  addu       $t3, $t6, $t1
    /* 7BCB8 8007B0B8 916F00A8 */  lbu        $t7, 0xA8($t3)
    /* 7BCBC 8007B0BC A18F0008 */  sb         $t7, 0x8($t4)
    /* 7BCC0 8007B0C0 93A8002B */  lbu        $t0, 0x2B($sp)
    /* 7BCC4 8007B0C4 8FB80038 */  lw         $t8, 0x38($sp)
    /* 7BCC8 8007B0C8 A3080009 */  sb         $t0, 0x9($t8)
  .L8007B0CC:
    /* 7BCCC 8007B0CC 8FAA0038 */  lw         $t2, 0x38($sp)
    /* 7BCD0 8007B0D0 240100C0 */  addiu      $at, $zero, 0xC0
    /* 7BCD4 8007B0D4 914D0008 */  lbu        $t5, 0x8($t2)
    /* 7BCD8 8007B0D8 31B900F0 */  andi       $t9, $t5, 0xF0
    /* 7BCDC 8007B0DC 13210016 */  beq        $t9, $at, .L8007B138
    /* 7BCE0 8007B0E0 00000000 */   nop
    /* 7BCE4 8007B0E4 240100D0 */  addiu      $at, $zero, 0xD0
    /* 7BCE8 8007B0E8 13210013 */  beq        $t9, $at, .L8007B138
    /* 7BCEC 8007B0EC 00000000 */   nop
    /* 7BCF0 8007B0F0 8FA40030 */  lw         $a0, 0x30($sp)
    /* 7BCF4 8007B0F4 0C01ED96 */  jal        __n_alCSeqGetByte
    /* 7BCF8 8007B0F8 8FA50034 */   lw        $a1, 0x34($sp)
    /* 7BCFC 8007B0FC 8FAE0038 */  lw         $t6, 0x38($sp)
    /* 7BD00 8007B100 A1C2000A */  sb         $v0, 0xA($t6)
    /* 7BD04 8007B104 8FA90038 */  lw         $t1, 0x38($sp)
    /* 7BD08 8007B108 24010090 */  addiu      $at, $zero, 0x90
    /* 7BD0C 8007B10C 912B0008 */  lbu        $t3, 0x8($t1)
    /* 7BD10 8007B110 316F00F0 */  andi       $t7, $t3, 0xF0
    /* 7BD14 8007B114 15E10006 */  bne        $t7, $at, .L8007B130
    /* 7BD18 8007B118 00000000 */   nop
    /* 7BD1C 8007B11C 8FA40030 */  lw         $a0, 0x30($sp)
    /* 7BD20 8007B120 0C01EE13 */  jal        __n_alCSeqGetDelta
    /* 7BD24 8007B124 8FA50034 */   lw        $a1, 0x34($sp)
    /* 7BD28 8007B128 8FAC0038 */  lw         $t4, 0x38($sp)
    /* 7BD2C 8007B12C AD82000C */  sw         $v0, 0xC($t4)
  .L8007B130:
    /* 7BD30 8007B130 10000003 */  b          .L8007B140
    /* 7BD34 8007B134 00000000 */   nop
  .L8007B138:
    /* 7BD38 8007B138 8FA80038 */  lw         $t0, 0x38($sp)
    /* 7BD3C 8007B13C A100000A */  sb         $zero, 0xA($t0)
  .L8007B140:
    /* 7BD40 8007B140 10000003 */  b          .L8007B150
    /* 7BD44 8007B144 24020001 */   addiu     $v0, $zero, 0x1
    /* 7BD48 8007B148 10000001 */  b          .L8007B150
    /* 7BD4C 8007B14C 00000000 */   nop
  .L8007B150:
    /* 7BD50 8007B150 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7BD54 8007B154 27BD0030 */  addiu      $sp, $sp, 0x30
    /* 7BD58 8007B158 03E00008 */  jr         $ra
    /* 7BD5C 8007B15C 00000000 */   nop
endlabel __n_alCSeqGetTrackEvent

/* returns the position of a sequence in ticks */
glabel n_alCSeqGetTicks
    /* 7BD60 8007B160 03E00008 */  jr         $ra
    /* 7BD64 8007B164 8C82000C */   lw        $v0, 0xC($a0)
endlabel n_alCSeqGetTicks

/* nothing but a return */
glabel n_alCSeqEmptyB168
    /* 7BD68 8007B168 03E00008 */  jr         $ra
    /* 7BD6C 8007B16C 00000000 */   nop
    /* 7BD70 8007B170 03E00008 */  jr         $ra
    /* 7BD74 8007B174 00000000 */   nop
endlabel n_alCSeqEmptyB168

/* libultra audio: goes to a stored place. */
glabel n_alCSeqSetLoc
    /* 7BD78 8007B178 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 7BD7C 8007B17C 8CAE0000 */  lw         $t6, 0x0($a1)
    /* 7BD80 8007B180 AC8E0004 */  sw         $t6, 0x4($a0)
    /* 7BD84 8007B184 8CAF0004 */  lw         $t7, 0x4($a1)
    /* 7BD88 8007B188 AC8F000C */  sw         $t7, 0xC($a0)
    /* 7BD8C 8007B18C 8CB80008 */  lw         $t8, 0x8($a1)
    /* 7BD90 8007B190 AC980010 */  sw         $t8, 0x10($a0)
    /* 7BD94 8007B194 AFA00004 */  sw         $zero, 0x4($sp)
  .L8007B198:
    /* 7BD98 8007B198 8FB90004 */  lw         $t9, 0x4($sp)
    /* 7BD9C 8007B19C 00194080 */  sll        $t0, $t9, 2
    /* 7BDA0 8007B1A0 00A84821 */  addu       $t1, $a1, $t0
    /* 7BDA4 8007B1A4 8D2A000C */  lw         $t2, 0xC($t1)
    /* 7BDA8 8007B1A8 00885821 */  addu       $t3, $a0, $t0
    /* 7BDAC 8007B1AC AD6A0018 */  sw         $t2, 0x18($t3)
    /* 7BDB0 8007B1B0 8FAC0004 */  lw         $t4, 0x4($sp)
    /* 7BDB4 8007B1B4 000C6880 */  sll        $t5, $t4, 2
    /* 7BDB8 8007B1B8 00AD7021 */  addu       $t6, $a1, $t5
    /* 7BDBC 8007B1BC 8DCF004C */  lw         $t7, 0x4C($t6)
    /* 7BDC0 8007B1C0 008DC021 */  addu       $t8, $a0, $t5
    /* 7BDC4 8007B1C4 AF0F0058 */  sw         $t7, 0x58($t8)
    /* 7BDC8 8007B1C8 8FB90004 */  lw         $t9, 0x4($sp)
    /* 7BDCC 8007B1CC 00B94821 */  addu       $t1, $a1, $t9
    /* 7BDD0 8007B1D0 9128008C */  lbu        $t0, 0x8C($t1)
    /* 7BDD4 8007B1D4 00995021 */  addu       $t2, $a0, $t9
    /* 7BDD8 8007B1D8 A1480098 */  sb         $t0, 0x98($t2)
    /* 7BDDC 8007B1DC 8FAB0004 */  lw         $t3, 0x4($sp)
    /* 7BDE0 8007B1E0 00AB6021 */  addu       $t4, $a1, $t3
    /* 7BDE4 8007B1E4 918E009C */  lbu        $t6, 0x9C($t4)
    /* 7BDE8 8007B1E8 008B6821 */  addu       $t5, $a0, $t3
    /* 7BDEC 8007B1EC A1AE00A8 */  sb         $t6, 0xA8($t5)
    /* 7BDF0 8007B1F0 8FAF0004 */  lw         $t7, 0x4($sp)
    /* 7BDF4 8007B1F4 000FC080 */  sll        $t8, $t7, 2
    /* 7BDF8 8007B1F8 00B84821 */  addu       $t1, $a1, $t8
    /* 7BDFC 8007B1FC 8D3900AC */  lw         $t9, 0xAC($t1)
    /* 7BE00 8007B200 00984021 */  addu       $t0, $a0, $t8
    /* 7BE04 8007B204 AD1900B8 */  sw         $t9, 0xB8($t0)
    /* 7BE08 8007B208 8FAA0004 */  lw         $t2, 0x4($sp)
    /* 7BE0C 8007B20C 254C0001 */  addiu      $t4, $t2, 0x1
    /* 7BE10 8007B210 29810010 */  slti       $at, $t4, 0x10
    /* 7BE14 8007B214 1420FFE0 */  bnez       $at, .L8007B198
    /* 7BE18 8007B218 AFAC0004 */   sw        $t4, 0x4($sp)
    /* 7BE1C 8007B21C 10000001 */  b          .L8007B224
    /* 7BE20 8007B220 00000000 */   nop
  .L8007B224:
    /* 7BE24 8007B224 03E00008 */  jr         $ra
    /* 7BE28 8007B228 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel n_alCSeqSetLoc

/* libultra audio: stores the present place. */
glabel n_alCSeqGetLoc
    /* 7BE2C 8007B22C 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 7BE30 8007B230 8C8E0004 */  lw         $t6, 0x4($a0)
    /* 7BE34 8007B234 ACAE0000 */  sw         $t6, 0x0($a1)
    /* 7BE38 8007B238 8C8F000C */  lw         $t7, 0xC($a0)
    /* 7BE3C 8007B23C ACAF0004 */  sw         $t7, 0x4($a1)
    /* 7BE40 8007B240 8C980010 */  lw         $t8, 0x10($a0)
    /* 7BE44 8007B244 ACB80008 */  sw         $t8, 0x8($a1)
    /* 7BE48 8007B248 AFA00004 */  sw         $zero, 0x4($sp)
  .L8007B24C:
    /* 7BE4C 8007B24C 8FB90004 */  lw         $t9, 0x4($sp)
    /* 7BE50 8007B250 00194080 */  sll        $t0, $t9, 2
    /* 7BE54 8007B254 00884821 */  addu       $t1, $a0, $t0
    /* 7BE58 8007B258 8D2A0018 */  lw         $t2, 0x18($t1)
    /* 7BE5C 8007B25C 00A85821 */  addu       $t3, $a1, $t0
    /* 7BE60 8007B260 AD6A000C */  sw         $t2, 0xC($t3)
    /* 7BE64 8007B264 8FAC0004 */  lw         $t4, 0x4($sp)
    /* 7BE68 8007B268 000C6880 */  sll        $t5, $t4, 2
    /* 7BE6C 8007B26C 008D7021 */  addu       $t6, $a0, $t5
    /* 7BE70 8007B270 8DCF0058 */  lw         $t7, 0x58($t6)
    /* 7BE74 8007B274 00ADC021 */  addu       $t8, $a1, $t5
    /* 7BE78 8007B278 AF0F004C */  sw         $t7, 0x4C($t8)
    /* 7BE7C 8007B27C 8FB90004 */  lw         $t9, 0x4($sp)
    /* 7BE80 8007B280 00994821 */  addu       $t1, $a0, $t9
    /* 7BE84 8007B284 91280098 */  lbu        $t0, 0x98($t1)
    /* 7BE88 8007B288 00B95021 */  addu       $t2, $a1, $t9
    /* 7BE8C 8007B28C A148008C */  sb         $t0, 0x8C($t2)
    /* 7BE90 8007B290 8FAB0004 */  lw         $t3, 0x4($sp)
    /* 7BE94 8007B294 008B6021 */  addu       $t4, $a0, $t3
    /* 7BE98 8007B298 918E00A8 */  lbu        $t6, 0xA8($t4)
    /* 7BE9C 8007B29C 00AB6821 */  addu       $t5, $a1, $t3
    /* 7BEA0 8007B2A0 A1AE009C */  sb         $t6, 0x9C($t5)
    /* 7BEA4 8007B2A4 8FAF0004 */  lw         $t7, 0x4($sp)
    /* 7BEA8 8007B2A8 000FC080 */  sll        $t8, $t7, 2
    /* 7BEAC 8007B2AC 00984821 */  addu       $t1, $a0, $t8
    /* 7BEB0 8007B2B0 8D3900B8 */  lw         $t9, 0xB8($t1)
    /* 7BEB4 8007B2B4 00B84021 */  addu       $t0, $a1, $t8
    /* 7BEB8 8007B2B8 AD1900AC */  sw         $t9, 0xAC($t0)
    /* 7BEBC 8007B2BC 8FAA0004 */  lw         $t2, 0x4($sp)
    /* 7BEC0 8007B2C0 254C0001 */  addiu      $t4, $t2, 0x1
    /* 7BEC4 8007B2C4 29810010 */  slti       $at, $t4, 0x10
    /* 7BEC8 8007B2C8 1420FFE0 */  bnez       $at, .L8007B24C
    /* 7BECC 8007B2CC AFAC0004 */   sw        $t4, 0x4($sp)
    /* 7BED0 8007B2D0 10000001 */  b          .L8007B2D8
    /* 7BED4 8007B2D4 00000000 */   nop
  .L8007B2D8:
    /* 7BED8 8007B2D8 03E00008 */  jr         $ra
    /* 7BEDC 8007B2DC 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel n_alCSeqGetLoc

/* plays a sequence forward to a tick and keeps its state as a marker */
glabel n_alCSeqNewMarker
    /* 7BEE0 8007B2E0 27BDFED8 */  addiu      $sp, $sp, -0x128
    /* 7BEE4 8007B2E4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7BEE8 8007B2E8 AFA40128 */  sw         $a0, 0x128($sp)
    /* 7BEEC 8007B2EC AFA5012C */  sw         $a1, 0x12C($sp)
    /* 7BEF0 8007B2F0 AFA60130 */  sw         $a2, 0x130($sp)
    /* 7BEF4 8007B2F4 8FAE0128 */  lw         $t6, 0x128($sp)
    /* 7BEF8 8007B2F8 27A40020 */  addiu      $a0, $sp, 0x20
    /* 7BEFC 8007B2FC 0C01EA8C */  jal        n_alCSeqNew
    /* 7BF00 8007B300 8DC50000 */   lw        $a1, 0x0($t6)
  .L8007B304:
    /* 7BF04 8007B304 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 7BF08 8007B308 8FB8012C */  lw         $t8, 0x12C($sp)
    /* 7BF0C 8007B30C AF0F0000 */  sw         $t7, 0x0($t8)
    /* 7BF10 8007B310 8FB9002C */  lw         $t9, 0x2C($sp)
    /* 7BF14 8007B314 8FA8012C */  lw         $t0, 0x12C($sp)
    /* 7BF18 8007B318 AD190004 */  sw         $t9, 0x4($t0)
    /* 7BF1C 8007B31C 8FA90030 */  lw         $t1, 0x30($sp)
    /* 7BF20 8007B320 8FAA012C */  lw         $t2, 0x12C($sp)
    /* 7BF24 8007B324 AD490008 */  sw         $t1, 0x8($t2)
    /* 7BF28 8007B328 AFA0001C */  sw         $zero, 0x1C($sp)
  .L8007B32C:
    /* 7BF2C 8007B32C 8FAB001C */  lw         $t3, 0x1C($sp)
    /* 7BF30 8007B330 8FAE012C */  lw         $t6, 0x12C($sp)
    /* 7BF34 8007B334 000B6080 */  sll        $t4, $t3, 2
    /* 7BF38 8007B338 03AC6821 */  addu       $t5, $sp, $t4
    /* 7BF3C 8007B33C 8DAD0038 */  lw         $t5, 0x38($t5)
    /* 7BF40 8007B340 01CC7821 */  addu       $t7, $t6, $t4
    /* 7BF44 8007B344 ADED000C */  sw         $t5, 0xC($t7)
    /* 7BF48 8007B348 8FB8001C */  lw         $t8, 0x1C($sp)
    /* 7BF4C 8007B34C 8FA9012C */  lw         $t1, 0x12C($sp)
    /* 7BF50 8007B350 0018C880 */  sll        $t9, $t8, 2
    /* 7BF54 8007B354 03B94021 */  addu       $t0, $sp, $t9
    /* 7BF58 8007B358 8D080078 */  lw         $t0, 0x78($t0)
    /* 7BF5C 8007B35C 01395021 */  addu       $t2, $t1, $t9
    /* 7BF60 8007B360 AD48004C */  sw         $t0, 0x4C($t2)
    /* 7BF64 8007B364 8FAB001C */  lw         $t3, 0x1C($sp)
    /* 7BF68 8007B368 8FAC012C */  lw         $t4, 0x12C($sp)
    /* 7BF6C 8007B36C 03AB7021 */  addu       $t6, $sp, $t3
    /* 7BF70 8007B370 91CE00B8 */  lbu        $t6, 0xB8($t6)
    /* 7BF74 8007B374 018B6821 */  addu       $t5, $t4, $t3
    /* 7BF78 8007B378 A1AE008C */  sb         $t6, 0x8C($t5)
    /* 7BF7C 8007B37C 8FAF001C */  lw         $t7, 0x1C($sp)
    /* 7BF80 8007B380 8FA9012C */  lw         $t1, 0x12C($sp)
    /* 7BF84 8007B384 03AFC021 */  addu       $t8, $sp, $t7
    /* 7BF88 8007B388 931800C8 */  lbu        $t8, 0xC8($t8)
    /* 7BF8C 8007B38C 012FC821 */  addu       $t9, $t1, $t7
    /* 7BF90 8007B390 A338009C */  sb         $t8, 0x9C($t9)
    /* 7BF94 8007B394 8FA8001C */  lw         $t0, 0x1C($sp)
    /* 7BF98 8007B398 8FAB012C */  lw         $t3, 0x12C($sp)
    /* 7BF9C 8007B39C 00085080 */  sll        $t2, $t0, 2
    /* 7BFA0 8007B3A0 03AA6021 */  addu       $t4, $sp, $t2
    /* 7BFA4 8007B3A4 8D8C00D8 */  lw         $t4, 0xD8($t4)
    /* 7BFA8 8007B3A8 016A7021 */  addu       $t6, $t3, $t2
    /* 7BFAC 8007B3AC ADCC00AC */  sw         $t4, 0xAC($t6)
    /* 7BFB0 8007B3B0 8FAD001C */  lw         $t5, 0x1C($sp)
    /* 7BFB4 8007B3B4 25A90001 */  addiu      $t1, $t5, 0x1
    /* 7BFB8 8007B3B8 29210010 */  slti       $at, $t1, 0x10
    /* 7BFBC 8007B3BC 1420FFDB */  bnez       $at, .L8007B32C
    /* 7BFC0 8007B3C0 AFA9001C */   sw        $t1, 0x1C($sp)
    /* 7BFC4 8007B3C4 27A40020 */  addiu      $a0, $sp, 0x20
    /* 7BFC8 8007B3C8 27A50118 */  addiu      $a1, $sp, 0x118
    /* 7BFCC 8007B3CC 0C01EAEC */  jal        n_alCSeqNextEvent
    /* 7BFD0 8007B3D0 00003025 */   or        $a2, $zero, $zero
    /* 7BFD4 8007B3D4 87AF0118 */  lh         $t7, 0x118($sp)
    /* 7BFD8 8007B3D8 24010004 */  addiu      $at, $zero, 0x4
    /* 7BFDC 8007B3DC 15E10003 */  bne        $t7, $at, .L8007B3EC
    /* 7BFE0 8007B3E0 00000000 */   nop
    /* 7BFE4 8007B3E4 10000006 */  b          .L8007B400
    /* 7BFE8 8007B3E8 00000000 */   nop
  .L8007B3EC:
    /* 7BFEC 8007B3EC 8FB8002C */  lw         $t8, 0x2C($sp)
    /* 7BFF0 8007B3F0 8FB90130 */  lw         $t9, 0x130($sp)
    /* 7BFF4 8007B3F4 0319082B */  sltu       $at, $t8, $t9
    /* 7BFF8 8007B3F8 1420FFC2 */  bnez       $at, .L8007B304
    /* 7BFFC 8007B3FC 00000000 */   nop
  .L8007B400:
    /* 7C000 8007B400 10000001 */  b          .L8007B408
    /* 7C004 8007B404 00000000 */   nop
  .L8007B408:
    /* 7C008 8007B408 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7C00C 8007B40C 27BD0128 */  addiu      $sp, $sp, 0x128
    /* 7C010 8007B410 03E00008 */  jr         $ra
    /* 7C014 8007B414 00000000 */   nop
endlabel n_alCSeqNewMarker

/* makes a marker at every type 0x13 event with a number in a range */
glabel n_alCSeqNewMarkers
    /* 7C018 8007B418 27BDFDE8 */  addiu      $sp, $sp, -0x218
    /* 7C01C 8007B41C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7C020 8007B420 AFA40218 */  sw         $a0, 0x218($sp)
    /* 7C024 8007B424 AFA5021C */  sw         $a1, 0x21C($sp)
    /* 7C028 8007B428 AFA60220 */  sw         $a2, 0x220($sp)
    /* 7C02C 8007B42C AFA70224 */  sw         $a3, 0x224($sp)
    /* 7C030 8007B430 8FAE0218 */  lw         $t6, 0x218($sp)
    /* 7C034 8007B434 27A40110 */  addiu      $a0, $sp, 0x110
    /* 7C038 8007B438 0C01EA8C */  jal        n_alCSeqNew
    /* 7C03C 8007B43C 8DC50000 */   lw        $a1, 0x0($t6)
    /* 7C040 8007B440 8FAF0220 */  lw         $t7, 0x220($sp)
    /* 7C044 8007B444 AFA00108 */  sw         $zero, 0x108($sp)
    /* 7C048 8007B448 11E00010 */  beqz       $t7, .L8007B48C
    /* 7C04C 8007B44C 00000000 */   nop
  .L8007B450:
    /* 7C050 8007B450 8FB90108 */  lw         $t9, 0x108($sp)
    /* 7C054 8007B454 8FB8021C */  lw         $t8, 0x21C($sp)
    /* 7C058 8007B458 00194100 */  sll        $t0, $t9, 4
    /* 7C05C 8007B45C 01194023 */  subu       $t0, $t0, $t9
    /* 7C060 8007B460 00084080 */  sll        $t0, $t0, 2
    /* 7C064 8007B464 01194023 */  subu       $t0, $t0, $t9
    /* 7C068 8007B468 00084080 */  sll        $t0, $t0, 2
    /* 7C06C 8007B46C 03084821 */  addu       $t1, $t8, $t0
    /* 7C070 8007B470 AD200004 */  sw         $zero, 0x4($t1)
    /* 7C074 8007B474 8FAA0108 */  lw         $t2, 0x108($sp)
    /* 7C078 8007B478 8FAC0220 */  lw         $t4, 0x220($sp)
    /* 7C07C 8007B47C 254B0001 */  addiu      $t3, $t2, 0x1
    /* 7C080 8007B480 016C082B */  sltu       $at, $t3, $t4
    /* 7C084 8007B484 1420FFF2 */  bnez       $at, .L8007B450
    /* 7C088 8007B488 AFAB0108 */   sw        $t3, 0x108($sp)
  .L8007B48C:
    /* 7C08C 8007B48C 8FAD0114 */  lw         $t5, 0x114($sp)
    /* 7C090 8007B490 AFAD001C */  sw         $t5, 0x1C($sp)
    /* 7C094 8007B494 8FAE011C */  lw         $t6, 0x11C($sp)
    /* 7C098 8007B498 AFAE0020 */  sw         $t6, 0x20($sp)
    /* 7C09C 8007B49C 8FAF0120 */  lw         $t7, 0x120($sp)
    /* 7C0A0 8007B4A0 AFAF0024 */  sw         $t7, 0x24($sp)
    /* 7C0A4 8007B4A4 AFA0010C */  sw         $zero, 0x10C($sp)
  .L8007B4A8:
    /* 7C0A8 8007B4A8 8FB9010C */  lw         $t9, 0x10C($sp)
    /* 7C0AC 8007B4AC 0019C080 */  sll        $t8, $t9, 2
    /* 7C0B0 8007B4B0 03B84021 */  addu       $t0, $sp, $t8
    /* 7C0B4 8007B4B4 8D080128 */  lw         $t0, 0x128($t0)
    /* 7C0B8 8007B4B8 03B84821 */  addu       $t1, $sp, $t8
    /* 7C0BC 8007B4BC AD280028 */  sw         $t0, 0x28($t1)
    /* 7C0C0 8007B4C0 8FAA010C */  lw         $t2, 0x10C($sp)
    /* 7C0C4 8007B4C4 000A5880 */  sll        $t3, $t2, 2
    /* 7C0C8 8007B4C8 03AB6021 */  addu       $t4, $sp, $t3
    /* 7C0CC 8007B4CC 8D8C0168 */  lw         $t4, 0x168($t4)
    /* 7C0D0 8007B4D0 03AB6821 */  addu       $t5, $sp, $t3
    /* 7C0D4 8007B4D4 ADAC0068 */  sw         $t4, 0x68($t5)
    /* 7C0D8 8007B4D8 8FAE010C */  lw         $t6, 0x10C($sp)
    /* 7C0DC 8007B4DC 03AE7821 */  addu       $t7, $sp, $t6
    /* 7C0E0 8007B4E0 91EF01A8 */  lbu        $t7, 0x1A8($t7)
    /* 7C0E4 8007B4E4 03AEC821 */  addu       $t9, $sp, $t6
    /* 7C0E8 8007B4E8 A32F00A8 */  sb         $t7, 0xA8($t9)
    /* 7C0EC 8007B4EC 8FA8010C */  lw         $t0, 0x10C($sp)
    /* 7C0F0 8007B4F0 03A8C021 */  addu       $t8, $sp, $t0
    /* 7C0F4 8007B4F4 931801B8 */  lbu        $t8, 0x1B8($t8)
    /* 7C0F8 8007B4F8 03A84821 */  addu       $t1, $sp, $t0
    /* 7C0FC 8007B4FC A13800B8 */  sb         $t8, 0xB8($t1)
    /* 7C100 8007B500 8FAA010C */  lw         $t2, 0x10C($sp)
    /* 7C104 8007B504 000A6080 */  sll        $t4, $t2, 2
    /* 7C108 8007B508 03AC5821 */  addu       $t3, $sp, $t4
    /* 7C10C 8007B50C 8D6B01C8 */  lw         $t3, 0x1C8($t3)
    /* 7C110 8007B510 03AC6821 */  addu       $t5, $sp, $t4
    /* 7C114 8007B514 ADAB00C8 */  sw         $t3, 0xC8($t5)
    /* 7C118 8007B518 8FAF010C */  lw         $t7, 0x10C($sp)
    /* 7C11C 8007B51C 25EE0001 */  addiu      $t6, $t7, 0x1
    /* 7C120 8007B520 29C10010 */  slti       $at, $t6, 0x10
    /* 7C124 8007B524 1420FFE0 */  bnez       $at, .L8007B4A8
    /* 7C128 8007B528 AFAE010C */   sw        $t6, 0x10C($sp)
    /* 7C12C 8007B52C 27A40110 */  addiu      $a0, $sp, 0x110
    /* 7C130 8007B530 27A50208 */  addiu      $a1, $sp, 0x208
    /* 7C134 8007B534 0C01EAEC */  jal        n_alCSeqNextEvent
    /* 7C138 8007B538 00003025 */   or        $a2, $zero, $zero
    /* 7C13C 8007B53C 87B90208 */  lh         $t9, 0x208($sp)
    /* 7C140 8007B540 24010013 */  addiu      $at, $zero, 0x13
    /* 7C144 8007B544 1721003A */  bne        $t9, $at, .L8007B630
    /* 7C148 8007B548 00000000 */   nop
    /* 7C14C 8007B54C 8FB80214 */  lw         $t8, 0x214($sp)
    /* 7C150 8007B550 8FA90224 */  lw         $t1, 0x224($sp)
    /* 7C154 8007B554 00184203 */  sra        $t0, $t8, 8
    /* 7C158 8007B558 0109082B */  sltu       $at, $t0, $t1
    /* 7C15C 8007B55C 14200034 */  bnez       $at, .L8007B630
    /* 7C160 8007B560 00000000 */   nop
    /* 7C164 8007B564 8FAA0220 */  lw         $t2, 0x220($sp)
    /* 7C168 8007B568 012A5821 */  addu       $t3, $t1, $t2
    /* 7C16C 8007B56C 010B082B */  sltu       $at, $t0, $t3
    /* 7C170 8007B570 1020002F */  beqz       $at, .L8007B630
    /* 7C174 8007B574 00000000 */   nop
    /* 7C178 8007B578 8FAC0214 */  lw         $t4, 0x214($sp)
    /* 7C17C 8007B57C 8FAF0224 */  lw         $t7, 0x224($sp)
    /* 7C180 8007B580 8FB8021C */  lw         $t8, 0x21C($sp)
    /* 7C184 8007B584 000C6A03 */  sra        $t5, $t4, 8
    /* 7C188 8007B588 01AF7023 */  subu       $t6, $t5, $t7
    /* 7C18C 8007B58C 000EC900 */  sll        $t9, $t6, 4
    /* 7C190 8007B590 032EC823 */  subu       $t9, $t9, $t6
    /* 7C194 8007B594 0019C880 */  sll        $t9, $t9, 2
    /* 7C198 8007B598 032EC823 */  subu       $t9, $t9, $t6
    /* 7C19C 8007B59C 0019C880 */  sll        $t9, $t9, 2
    /* 7C1A0 8007B5A0 03194821 */  addu       $t1, $t8, $t9
    /* 7C1A4 8007B5A4 8D2A0004 */  lw         $t2, 0x4($t1)
    /* 7C1A8 8007B5A8 15400021 */  bnez       $t2, .L8007B630
    /* 7C1AC 8007B5AC 00000000 */   nop
    /* 7C1B0 8007B5B0 8FA80214 */  lw         $t0, 0x214($sp)
    /* 7C1B4 8007B5B4 8FAC0224 */  lw         $t4, 0x224($sp)
    /* 7C1B8 8007B5B8 8FAE021C */  lw         $t6, 0x21C($sp)
    /* 7C1BC 8007B5BC 00085A03 */  sra        $t3, $t0, 8
    /* 7C1C0 8007B5C0 016C6823 */  subu       $t5, $t3, $t4
    /* 7C1C4 8007B5C4 000D7900 */  sll        $t7, $t5, 4
    /* 7C1C8 8007B5C8 01ED7823 */  subu       $t7, $t7, $t5
    /* 7C1CC 8007B5CC 000F7880 */  sll        $t7, $t7, 2
    /* 7C1D0 8007B5D0 01ED7823 */  subu       $t7, $t7, $t5
    /* 7C1D4 8007B5D4 000F7880 */  sll        $t7, $t7, 2
    /* 7C1D8 8007B5D8 27B9001C */  addiu      $t9, $sp, 0x1C
    /* 7C1DC 8007B5DC 272800E4 */  addiu      $t0, $t9, 0xE4
    /* 7C1E0 8007B5E0 01CFC021 */  addu       $t8, $t6, $t7
  .L8007B5E4:
    /* 7C1E4 8007B5E4 8F2A0000 */  lw         $t2, 0x0($t9)
    /* 7C1E8 8007B5E8 2739000C */  addiu      $t9, $t9, 0xC
    /* 7C1EC 8007B5EC 2718000C */  addiu      $t8, $t8, 0xC
    /* 7C1F0 8007B5F0 AF0AFFF4 */  sw         $t2, -0xC($t8)
    /* 7C1F4 8007B5F4 8F29FFF8 */  lw         $t1, -0x8($t9)
    /* 7C1F8 8007B5F8 AF09FFF8 */  sw         $t1, -0x8($t8)
    /* 7C1FC 8007B5FC 8F2AFFFC */  lw         $t2, -0x4($t9)
    /* 7C200 8007B600 1728FFF8 */  bne        $t9, $t0, .L8007B5E4
    /* 7C204 8007B604 AF0AFFFC */   sw        $t2, -0x4($t8)
    /* 7C208 8007B608 8F2A0000 */  lw         $t2, 0x0($t9)
    /* 7C20C 8007B60C AF0A0000 */  sw         $t2, 0x0($t8)
    /* 7C210 8007B610 8F290004 */  lw         $t1, 0x4($t9)
    /* 7C214 8007B614 AF090004 */  sw         $t1, 0x4($t8)
    /* 7C218 8007B618 8FAB0108 */  lw         $t3, 0x108($sp)
    /* 7C21C 8007B61C 256CFFFF */  addiu      $t4, $t3, -0x1
    /* 7C220 8007B620 1D800003 */  bgtz       $t4, .L8007B630
    /* 7C224 8007B624 AFAC0108 */   sw        $t4, 0x108($sp)
    /* 7C228 8007B628 10000007 */  b          .L8007B648
    /* 7C22C 8007B62C 00000000 */   nop
  .L8007B630:
    /* 7C230 8007B630 87AD0208 */  lh         $t5, 0x208($sp)
    /* 7C234 8007B634 24010004 */  addiu      $at, $zero, 0x4
    /* 7C238 8007B638 15A1FF94 */  bne        $t5, $at, .L8007B48C
    /* 7C23C 8007B63C 00000000 */   nop
    /* 7C240 8007B640 10000001 */  b          .L8007B648
    /* 7C244 8007B644 00000000 */   nop
  .L8007B648:
    /* 7C248 8007B648 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7C24C 8007B64C 27BD0218 */  addiu      $sp, $sp, 0x218
    /* 7C250 8007B650 03E00008 */  jr         $ra
    /* 7C254 8007B654 00000000 */   nop
endlabel n_alCSeqNewMarkers

/* libultra audio: next byte of a track, also from a repeated block. */
glabel __n_alCSeqGetByte
    /* 7C258 8007B658 27BDFFF0 */  addiu      $sp, $sp, -0x10
    /* 7C25C 8007B65C 00857021 */  addu       $t6, $a0, $a1
    /* 7C260 8007B660 91CF0098 */  lbu        $t7, 0x98($t6)
    /* 7C264 8007B664 11E00013 */  beqz       $t7, .L8007B6B4
    /* 7C268 8007B668 00000000 */   nop
    /* 7C26C 8007B66C 0005C080 */  sll        $t8, $a1, 2
    /* 7C270 8007B670 0098C821 */  addu       $t9, $a0, $t8
    /* 7C274 8007B674 8F280058 */  lw         $t0, 0x58($t9)
    /* 7C278 8007B678 91090000 */  lbu        $t1, 0x0($t0)
    /* 7C27C 8007B67C A3A9000F */  sb         $t1, 0xF($sp)
    /* 7C280 8007B680 00055080 */  sll        $t2, $a1, 2
    /* 7C284 8007B684 008A5821 */  addu       $t3, $a0, $t2
    /* 7C288 8007B688 8D6C0058 */  lw         $t4, 0x58($t3)
    /* 7C28C 8007B68C 00057080 */  sll        $t6, $a1, 2
    /* 7C290 8007B690 008E7821 */  addu       $t7, $a0, $t6
    /* 7C294 8007B694 258D0001 */  addiu      $t5, $t4, 0x1
    /* 7C298 8007B698 ADED0058 */  sw         $t5, 0x58($t7)
    /* 7C29C 8007B69C 0085C021 */  addu       $t8, $a0, $a1
    /* 7C2A0 8007B6A0 93190098 */  lbu        $t9, 0x98($t8)
    /* 7C2A4 8007B6A4 00854821 */  addu       $t1, $a0, $a1
    /* 7C2A8 8007B6A8 2728FFFF */  addiu      $t0, $t9, -0x1
    /* 7C2AC 8007B6AC 10000061 */  b          .L8007B834
    /* 7C2B0 8007B6B0 A1280098 */   sb        $t0, 0x98($t1)
  .L8007B6B4:
    /* 7C2B4 8007B6B4 00055080 */  sll        $t2, $a1, 2
    /* 7C2B8 8007B6B8 008A5821 */  addu       $t3, $a0, $t2
    /* 7C2BC 8007B6BC 8D6C0018 */  lw         $t4, 0x18($t3)
    /* 7C2C0 8007B6C0 918E0000 */  lbu        $t6, 0x0($t4)
    /* 7C2C4 8007B6C4 A3AE000F */  sb         $t6, 0xF($sp)
    /* 7C2C8 8007B6C8 00056880 */  sll        $t5, $a1, 2
    /* 7C2CC 8007B6CC 008D7821 */  addu       $t7, $a0, $t5
    /* 7C2D0 8007B6D0 8DF80018 */  lw         $t8, 0x18($t7)
    /* 7C2D4 8007B6D4 00054080 */  sll        $t0, $a1, 2
    /* 7C2D8 8007B6D8 00884821 */  addu       $t1, $a0, $t0
    /* 7C2DC 8007B6DC 27190001 */  addiu      $t9, $t8, 0x1
    /* 7C2E0 8007B6E0 AD390018 */  sw         $t9, 0x18($t1)
    /* 7C2E4 8007B6E4 93AA000F */  lbu        $t2, 0xF($sp)
    /* 7C2E8 8007B6E8 240100FE */  addiu      $at, $zero, 0xFE
    /* 7C2EC 8007B6EC 15410051 */  bne        $t2, $at, .L8007B834
    /* 7C2F0 8007B6F0 00000000 */   nop
    /* 7C2F4 8007B6F4 00055880 */  sll        $t3, $a1, 2
    /* 7C2F8 8007B6F8 008B6021 */  addu       $t4, $a0, $t3
    /* 7C2FC 8007B6FC 8D8E0018 */  lw         $t6, 0x18($t4)
    /* 7C300 8007B700 91CD0000 */  lbu        $t5, 0x0($t6)
    /* 7C304 8007B704 A3AD000B */  sb         $t5, 0xB($sp)
    /* 7C308 8007B708 00057880 */  sll        $t7, $a1, 2
    /* 7C30C 8007B70C 008FC021 */  addu       $t8, $a0, $t7
    /* 7C310 8007B710 8F080018 */  lw         $t0, 0x18($t8)
    /* 7C314 8007B714 00054880 */  sll        $t1, $a1, 2
    /* 7C318 8007B718 00895021 */  addu       $t2, $a0, $t1
    /* 7C31C 8007B71C 25190001 */  addiu      $t9, $t0, 0x1
    /* 7C320 8007B720 AD590018 */  sw         $t9, 0x18($t2)
    /* 7C324 8007B724 93AB000B */  lbu        $t3, 0xB($sp)
    /* 7C328 8007B728 240100FE */  addiu      $at, $zero, 0xFE
    /* 7C32C 8007B72C 11610041 */  beq        $t3, $at, .L8007B834
    /* 7C330 8007B730 00000000 */   nop
    /* 7C334 8007B734 93AC000B */  lbu        $t4, 0xB($sp)
    /* 7C338 8007B738 A3AC000D */  sb         $t4, 0xD($sp)
    /* 7C33C 8007B73C 00057080 */  sll        $t6, $a1, 2
    /* 7C340 8007B740 008E6821 */  addu       $t5, $a0, $t6
    /* 7C344 8007B744 8DAF0018 */  lw         $t7, 0x18($t5)
    /* 7C348 8007B748 91F80000 */  lbu        $t8, 0x0($t7)
    /* 7C34C 8007B74C A3B8000E */  sb         $t8, 0xE($sp)
    /* 7C350 8007B750 00054080 */  sll        $t0, $a1, 2
    /* 7C354 8007B754 00884821 */  addu       $t1, $a0, $t0
    /* 7C358 8007B758 8D390018 */  lw         $t9, 0x18($t1)
    /* 7C35C 8007B75C 00055880 */  sll        $t3, $a1, 2
    /* 7C360 8007B760 008B6021 */  addu       $t4, $a0, $t3
    /* 7C364 8007B764 272A0001 */  addiu      $t2, $t9, 0x1
    /* 7C368 8007B768 AD8A0018 */  sw         $t2, 0x18($t4)
    /* 7C36C 8007B76C 00057080 */  sll        $t6, $a1, 2
    /* 7C370 8007B770 008E6821 */  addu       $t5, $a0, $t6
    /* 7C374 8007B774 8DAF0018 */  lw         $t7, 0x18($t5)
    /* 7C378 8007B778 91F80000 */  lbu        $t8, 0x0($t7)
    /* 7C37C 8007B77C A3B8000C */  sb         $t8, 0xC($sp)
    /* 7C380 8007B780 00054080 */  sll        $t0, $a1, 2
    /* 7C384 8007B784 00884821 */  addu       $t1, $a0, $t0
    /* 7C388 8007B788 8D390018 */  lw         $t9, 0x18($t1)
    /* 7C38C 8007B78C 00055080 */  sll        $t2, $a1, 2
    /* 7C390 8007B790 008A6021 */  addu       $t4, $a0, $t2
    /* 7C394 8007B794 272B0001 */  addiu      $t3, $t9, 0x1
    /* 7C398 8007B798 AD8B0018 */  sw         $t3, 0x18($t4)
    /* 7C39C 8007B79C 93AE000D */  lbu        $t6, 0xD($sp)
    /* 7C3A0 8007B7A0 AFAE0004 */  sw         $t6, 0x4($sp)
    /* 7C3A4 8007B7A4 8FAD0004 */  lw         $t5, 0x4($sp)
    /* 7C3A8 8007B7A8 000D7A00 */  sll        $t7, $t5, 8
    /* 7C3AC 8007B7AC AFAF0004 */  sw         $t7, 0x4($sp)
    /* 7C3B0 8007B7B0 8FB80004 */  lw         $t8, 0x4($sp)
    /* 7C3B4 8007B7B4 93A8000E */  lbu        $t0, 0xE($sp)
    /* 7C3B8 8007B7B8 03084821 */  addu       $t1, $t8, $t0
    /* 7C3BC 8007B7BC AFA90004 */  sw         $t1, 0x4($sp)
    /* 7C3C0 8007B7C0 0005C880 */  sll        $t9, $a1, 2
    /* 7C3C4 8007B7C4 00995021 */  addu       $t2, $a0, $t9
    /* 7C3C8 8007B7C8 8D4B0018 */  lw         $t3, 0x18($t2)
    /* 7C3CC 8007B7CC 8FAC0004 */  lw         $t4, 0x4($sp)
    /* 7C3D0 8007B7D0 00057880 */  sll        $t7, $a1, 2
    /* 7C3D4 8007B7D4 008FC021 */  addu       $t8, $a0, $t7
    /* 7C3D8 8007B7D8 016C7023 */  subu       $t6, $t3, $t4
    /* 7C3DC 8007B7DC 25CDFFFC */  addiu      $t5, $t6, -0x4
    /* 7C3E0 8007B7E0 AF0D0058 */  sw         $t5, 0x58($t8)
    /* 7C3E4 8007B7E4 93A8000C */  lbu        $t0, 0xC($sp)
    /* 7C3E8 8007B7E8 00854821 */  addu       $t1, $a0, $a1
    /* 7C3EC 8007B7EC A1280098 */  sb         $t0, 0x98($t1)
    /* 7C3F0 8007B7F0 0005C880 */  sll        $t9, $a1, 2
    /* 7C3F4 8007B7F4 00995021 */  addu       $t2, $a0, $t9
    /* 7C3F8 8007B7F8 8D4B0058 */  lw         $t3, 0x58($t2)
    /* 7C3FC 8007B7FC 916C0000 */  lbu        $t4, 0x0($t3)
    /* 7C400 8007B800 A3AC000F */  sb         $t4, 0xF($sp)
    /* 7C404 8007B804 00057080 */  sll        $t6, $a1, 2
    /* 7C408 8007B808 008E7821 */  addu       $t7, $a0, $t6
    /* 7C40C 8007B80C 8DED0058 */  lw         $t5, 0x58($t7)
    /* 7C410 8007B810 00054080 */  sll        $t0, $a1, 2
    /* 7C414 8007B814 00884821 */  addu       $t1, $a0, $t0
    /* 7C418 8007B818 25B80001 */  addiu      $t8, $t5, 0x1
    /* 7C41C 8007B81C AD380058 */  sw         $t8, 0x58($t1)
    /* 7C420 8007B820 0085C821 */  addu       $t9, $a0, $a1
    /* 7C424 8007B824 932A0098 */  lbu        $t2, 0x98($t9)
    /* 7C428 8007B828 00856021 */  addu       $t4, $a0, $a1
    /* 7C42C 8007B82C 254BFFFF */  addiu      $t3, $t2, -0x1
    /* 7C430 8007B830 A18B0098 */  sb         $t3, 0x98($t4)
  .L8007B834:
    /* 7C434 8007B834 10000003 */  b          .L8007B844
    /* 7C438 8007B838 93A2000F */   lbu       $v0, 0xF($sp)
    /* 7C43C 8007B83C 10000001 */  b          .L8007B844
    /* 7C440 8007B840 00000000 */   nop
  .L8007B844:
    /* 7C444 8007B844 03E00008 */  jr         $ra
    /* 7C448 8007B848 27BD0010 */   addiu     $sp, $sp, 0x10
endlabel __n_alCSeqGetByte

/* libultra audio: time value of variable length. */
glabel __n_alCSeqGetDelta
    /* 7C44C 8007B84C 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 7C450 8007B850 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7C454 8007B854 AFA40020 */  sw         $a0, 0x20($sp)
    /* 7C458 8007B858 AFA50024 */  sw         $a1, 0x24($sp)
    /* 7C45C 8007B85C 8FA40020 */  lw         $a0, 0x20($sp)
    /* 7C460 8007B860 0C01ED96 */  jal        __n_alCSeqGetByte
    /* 7C464 8007B864 8FA50024 */   lw        $a1, 0x24($sp)
    /* 7C468 8007B868 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 7C46C 8007B86C 8FAE001C */  lw         $t6, 0x1C($sp)
    /* 7C470 8007B870 31CF0080 */  andi       $t7, $t6, 0x80
    /* 7C474 8007B874 11E00012 */  beqz       $t7, .L8007B8C0
    /* 7C478 8007B878 00000000 */   nop
    /* 7C47C 8007B87C 8FB8001C */  lw         $t8, 0x1C($sp)
    /* 7C480 8007B880 3319007F */  andi       $t9, $t8, 0x7F
    /* 7C484 8007B884 AFB9001C */  sw         $t9, 0x1C($sp)
  .L8007B888:
    /* 7C488 8007B888 8FA40020 */  lw         $a0, 0x20($sp)
    /* 7C48C 8007B88C 0C01ED96 */  jal        __n_alCSeqGetByte
    /* 7C490 8007B890 8FA50024 */   lw        $a1, 0x24($sp)
    /* 7C494 8007B894 AFA20018 */  sw         $v0, 0x18($sp)
    /* 7C498 8007B898 8FA8001C */  lw         $t0, 0x1C($sp)
    /* 7C49C 8007B89C 8FAA0018 */  lw         $t2, 0x18($sp)
    /* 7C4A0 8007B8A0 000849C0 */  sll        $t1, $t0, 7
    /* 7C4A4 8007B8A4 314B007F */  andi       $t3, $t2, 0x7F
    /* 7C4A8 8007B8A8 012B6021 */  addu       $t4, $t1, $t3
    /* 7C4AC 8007B8AC AFAC001C */  sw         $t4, 0x1C($sp)
    /* 7C4B0 8007B8B0 8FAD0018 */  lw         $t5, 0x18($sp)
    /* 7C4B4 8007B8B4 31AE0080 */  andi       $t6, $t5, 0x80
    /* 7C4B8 8007B8B8 15C0FFF3 */  bnez       $t6, .L8007B888
    /* 7C4BC 8007B8BC 00000000 */   nop
  .L8007B8C0:
    /* 7C4C0 8007B8C0 10000003 */  b          .L8007B8D0
    /* 7C4C4 8007B8C4 8FA2001C */   lw        $v0, 0x1C($sp)
    /* 7C4C8 8007B8C8 10000001 */  b          .L8007B8D0
    /* 7C4CC 8007B8CC 00000000 */   nop
  .L8007B8D0:
    /* 7C4D0 8007B8D0 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7C4D4 8007B8D4 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 7C4D8 8007B8D8 03E00008 */  jr         $ra
    /* 7C4DC 8007B8DC 00000000 */   nop
endlabel __n_alCSeqGetDelta

/* Posts parameter 17 (echo count) for a voice. */
glabel n_alSynSetVoiceMix
    /* 7C4E0 8007B8E0 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 7C4E4 8007B8E4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7C4E8 8007B8E8 AFA40020 */  sw         $a0, 0x20($sp)
    /* 7C4EC 8007B8EC AFA50024 */  sw         $a1, 0x24($sp)
    /* 7C4F0 8007B8F0 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 7C4F4 8007B8F4 8DCF0008 */  lw         $t7, 0x8($t6)
    /* 7C4F8 8007B8F8 11E0001F */  beqz       $t7, .L8007B978
    /* 7C4FC 8007B8FC 00000000 */   nop
    /* 7C500 8007B900 0C019145 */  jal        __n_allocParam
    /* 7C504 8007B904 00000000 */   nop
    /* 7C508 8007B908 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 7C50C 8007B90C 8FB8001C */  lw         $t8, 0x1C($sp)
    /* 7C510 8007B910 17000003 */  bnez       $t8, .L8007B920
    /* 7C514 8007B914 00000000 */   nop
    /* 7C518 8007B918 10000019 */  b          .L8007B980
    /* 7C51C 8007B91C 00000000 */   nop
  .L8007B920:
    /* 7C520 8007B920 8FA90020 */  lw         $t1, 0x20($sp)
    /* 7C524 8007B924 3C198009 */  lui        $t9, %hi(D_800938B4)
    /* 7C528 8007B928 8F3938B4 */  lw         $t9, %lo(D_800938B4)($t9)
    /* 7C52C 8007B92C 8D2A0008 */  lw         $t2, 0x8($t1)
    /* 7C530 8007B930 8FAD001C */  lw         $t5, 0x1C($sp)
    /* 7C534 8007B934 8F28001C */  lw         $t0, 0x1C($t9)
    /* 7C538 8007B938 8D4B0088 */  lw         $t3, 0x88($t2)
    /* 7C53C 8007B93C 010B6021 */  addu       $t4, $t0, $t3
    /* 7C540 8007B940 ADAC0004 */  sw         $t4, 0x4($t5)
    /* 7C544 8007B944 8FAF001C */  lw         $t7, 0x1C($sp)
    /* 7C548 8007B948 240E0011 */  addiu      $t6, $zero, 0x11
    /* 7C54C 8007B94C A5EE0008 */  sh         $t6, 0x8($t7)
    /* 7C550 8007B950 93B80027 */  lbu        $t8, 0x27($sp)
    /* 7C554 8007B954 8FB9001C */  lw         $t9, 0x1C($sp)
    /* 7C558 8007B958 AF38000C */  sw         $t8, 0xC($t9)
    /* 7C55C 8007B95C 8FA9001C */  lw         $t1, 0x1C($sp)
    /* 7C560 8007B960 AD200000 */  sw         $zero, 0x0($t1)
    /* 7C564 8007B964 8FAA0020 */  lw         $t2, 0x20($sp)
    /* 7C568 8007B968 24050003 */  addiu      $a1, $zero, 0x3
    /* 7C56C 8007B96C 8FA6001C */  lw         $a2, 0x1C($sp)
    /* 7C570 8007B970 0C01B459 */  jal        n_alEnvmixerParam
    /* 7C574 8007B974 8D440008 */   lw        $a0, 0x8($t2)
  .L8007B978:
    /* 7C578 8007B978 10000001 */  b          .L8007B980
    /* 7C57C 8007B97C 00000000 */   nop
  .L8007B980:
    /* 7C580 8007B980 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7C584 8007B984 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 7C588 8007B988 03E00008 */  jr         $ra
    /* 7C58C 8007B98C 00000000 */   nop
endlabel n_alSynSetVoiceMix

/* libultra audio: time to the next event of all tracks. */
glabel n_alCSeqNextDelta
    /* 7C590 8007B990 27BDFFF0 */  addiu      $sp, $sp, -0x10
    /* 7C594 8007B994 240EFFFF */  addiu      $t6, $zero, -0x1
    /* 7C598 8007B998 AFAE0008 */  sw         $t6, 0x8($sp)
    /* 7C59C 8007B99C 8C8F0010 */  lw         $t7, 0x10($a0)
    /* 7C5A0 8007B9A0 AFAF0004 */  sw         $t7, 0x4($sp)
    /* 7C5A4 8007B9A4 8C980004 */  lw         $t8, 0x4($a0)
    /* 7C5A8 8007B9A8 17000003 */  bnez       $t8, .L8007B9B8
    /* 7C5AC 8007B9AC 00000000 */   nop
    /* 7C5B0 8007B9B0 1000002C */  b          .L8007BA64
    /* 7C5B4 8007B9B4 00001025 */   or        $v0, $zero, $zero
  .L8007B9B8:
    /* 7C5B8 8007B9B8 AFA0000C */  sw         $zero, 0xC($sp)
  .L8007B9BC:
    /* 7C5BC 8007B9BC 8C990004 */  lw         $t9, 0x4($a0)
    /* 7C5C0 8007B9C0 8FA8000C */  lw         $t0, 0xC($sp)
    /* 7C5C4 8007B9C4 01194806 */  srlv       $t1, $t9, $t0
    /* 7C5C8 8007B9C8 312A0001 */  andi       $t2, $t1, 0x1
    /* 7C5CC 8007B9CC 11400019 */  beqz       $t2, .L8007BA34
    /* 7C5D0 8007B9D0 00000000 */   nop
    /* 7C5D4 8007B9D4 8C8B0014 */  lw         $t3, 0x14($a0)
    /* 7C5D8 8007B9D8 11600009 */  beqz       $t3, .L8007BA00
    /* 7C5DC 8007B9DC 00000000 */   nop
    /* 7C5E0 8007B9E0 8FAC000C */  lw         $t4, 0xC($sp)
    /* 7C5E4 8007B9E4 8FB80004 */  lw         $t8, 0x4($sp)
    /* 7C5E8 8007B9E8 000C6880 */  sll        $t5, $t4, 2
    /* 7C5EC 8007B9EC 008D7021 */  addu       $t6, $a0, $t5
    /* 7C5F0 8007B9F0 8DCF00B8 */  lw         $t7, 0xB8($t6)
    /* 7C5F4 8007B9F4 008D4021 */  addu       $t0, $a0, $t5
    /* 7C5F8 8007B9F8 01F8C823 */  subu       $t9, $t7, $t8
    /* 7C5FC 8007B9FC AD1900B8 */  sw         $t9, 0xB8($t0)
  .L8007BA00:
    /* 7C600 8007BA00 8FA9000C */  lw         $t1, 0xC($sp)
    /* 7C604 8007BA04 8FAE0008 */  lw         $t6, 0x8($sp)
    /* 7C608 8007BA08 00095080 */  sll        $t2, $t1, 2
    /* 7C60C 8007BA0C 008A5821 */  addu       $t3, $a0, $t2
    /* 7C610 8007BA10 8D6C00B8 */  lw         $t4, 0xB8($t3)
    /* 7C614 8007BA14 018E082B */  sltu       $at, $t4, $t6
    /* 7C618 8007BA18 10200006 */  beqz       $at, .L8007BA34
    /* 7C61C 8007BA1C 00000000 */   nop
    /* 7C620 8007BA20 8FAF000C */  lw         $t7, 0xC($sp)
    /* 7C624 8007BA24 000FC080 */  sll        $t8, $t7, 2
    /* 7C628 8007BA28 00986821 */  addu       $t5, $a0, $t8
    /* 7C62C 8007BA2C 8DB900B8 */  lw         $t9, 0xB8($t5)
    /* 7C630 8007BA30 AFB90008 */  sw         $t9, 0x8($sp)
  .L8007BA34:
    /* 7C634 8007BA34 8FA8000C */  lw         $t0, 0xC($sp)
    /* 7C638 8007BA38 25090001 */  addiu      $t1, $t0, 0x1
    /* 7C63C 8007BA3C 2D210010 */  sltiu      $at, $t1, 0x10
    /* 7C640 8007BA40 1420FFDE */  bnez       $at, .L8007B9BC
    /* 7C644 8007BA44 AFA9000C */   sw        $t1, 0xC($sp)
    /* 7C648 8007BA48 AC800014 */  sw         $zero, 0x14($a0)
    /* 7C64C 8007BA4C 8FAA0008 */  lw         $t2, 0x8($sp)
    /* 7C650 8007BA50 ACAA0000 */  sw         $t2, 0x0($a1)
    /* 7C654 8007BA54 10000003 */  b          .L8007BA64
    /* 7C658 8007BA58 24020001 */   addiu     $v0, $zero, 0x1
    /* 7C65C 8007BA5C 10000001 */  b          .L8007BA64
    /* 7C660 8007BA60 00000000 */   nop
  .L8007BA64:
    /* 7C664 8007BA64 03E00008 */  jr         $ra
    /* 7C668 8007BA68 27BD0010 */   addiu     $sp, $sp, 0x10
endlabel n_alCSeqNextDelta
    /* 7C66C 8007BA6C 00000000 */  nop
