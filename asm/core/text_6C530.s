.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* libultra audio: creates an event queue. */
glabel n_alEvtqNew
    /* 6C530 8006B930 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 6C534 8006B934 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 6C538 8006B938 AFA40020 */  sw         $a0, 0x20($sp)
    /* 6C53C 8006B93C AFA50024 */  sw         $a1, 0x24($sp)
    /* 6C540 8006B940 AFA60028 */  sw         $a2, 0x28($sp)
    /* 6C544 8006B944 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 6C548 8006B948 ADC00010 */  sw         $zero, 0x10($t6)
    /* 6C54C 8006B94C 8FAF0020 */  lw         $t7, 0x20($sp)
    /* 6C550 8006B950 ADE00008 */  sw         $zero, 0x8($t7)
    /* 6C554 8006B954 8FB80020 */  lw         $t8, 0x20($sp)
    /* 6C558 8006B958 AF00000C */  sw         $zero, 0xC($t8)
    /* 6C55C 8006B95C 8FB90020 */  lw         $t9, 0x20($sp)
    /* 6C560 8006B960 AF200000 */  sw         $zero, 0x0($t9)
    /* 6C564 8006B964 8FA80020 */  lw         $t0, 0x20($sp)
    /* 6C568 8006B968 AD000004 */  sw         $zero, 0x4($t0)
    /* 6C56C 8006B96C 8FA90028 */  lw         $t1, 0x28($sp)
    /* 6C570 8006B970 AFA0001C */  sw         $zero, 0x1C($sp)
    /* 6C574 8006B974 1920000F */  blez       $t1, .L8006B9B4
    /* 6C578 8006B978 00000000 */   nop
  .L8006B97C:
    /* 6C57C 8006B97C 8FAA001C */  lw         $t2, 0x1C($sp)
    /* 6C580 8006B980 8FAC0024 */  lw         $t4, 0x24($sp)
    /* 6C584 8006B984 8FA50020 */  lw         $a1, 0x20($sp)
    /* 6C588 8006B988 000A58C0 */  sll        $t3, $t2, 3
    /* 6C58C 8006B98C 016A5823 */  subu       $t3, $t3, $t2
    /* 6C590 8006B990 000B5880 */  sll        $t3, $t3, 2
    /* 6C594 8006B994 0C018E98 */  jal        alLink
    /* 6C598 8006B998 016C2021 */   addu      $a0, $t3, $t4
    /* 6C59C 8006B99C 8FAD001C */  lw         $t5, 0x1C($sp)
    /* 6C5A0 8006B9A0 8FAF0028 */  lw         $t7, 0x28($sp)
    /* 6C5A4 8006B9A4 25AE0001 */  addiu      $t6, $t5, 0x1
    /* 6C5A8 8006B9A8 01CF082A */  slt        $at, $t6, $t7
    /* 6C5AC 8006B9AC 1420FFF3 */  bnez       $at, .L8006B97C
    /* 6C5B0 8006B9B0 AFAE001C */   sw        $t6, 0x1C($sp)
  .L8006B9B4:
    /* 6C5B4 8006B9B4 10000001 */  b          .L8006B9BC
    /* 6C5B8 8006B9B8 00000000 */   nop
  .L8006B9BC:
    /* 6C5BC 8006B9BC 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 6C5C0 8006B9C0 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 6C5C4 8006B9C4 03E00008 */  jr         $ra
    /* 6C5C8 8006B9C8 00000000 */   nop
endlabel n_alEvtqNew

/* libultra audio: takes the next event. */
glabel n_alEvtqNextEvent
    /* 6C5CC 8006B9CC 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 6C5D0 8006B9D0 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 6C5D4 8006B9D4 AFA40028 */  sw         $a0, 0x28($sp)
    /* 6C5D8 8006B9D8 AFA5002C */  sw         $a1, 0x2C($sp)
    /* 6C5DC 8006B9DC 0C01FA50 */  jal        osSetIntMask
    /* 6C5E0 8006B9E0 24040001 */   addiu     $a0, $zero, 0x1
    /* 6C5E4 8006B9E4 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 6C5E8 8006B9E8 8FAE0028 */  lw         $t6, 0x28($sp)
    /* 6C5EC 8006B9EC 8DCF0008 */  lw         $t7, 0x8($t6)
    /* 6C5F0 8006B9F0 AFAF0024 */  sw         $t7, 0x24($sp)
    /* 6C5F4 8006B9F4 8FB80024 */  lw         $t8, 0x24($sp)
    /* 6C5F8 8006B9F8 1300000F */  beqz       $t8, .L8006BA38
    /* 6C5FC 8006B9FC 00000000 */   nop
    /* 6C600 8006BA00 0C018EA5 */  jal        alUnlink
    /* 6C604 8006BA04 8FA40024 */   lw        $a0, 0x24($sp)
    /* 6C608 8006BA08 8FA40024 */  lw         $a0, 0x24($sp)
    /* 6C60C 8006BA0C 8FA5002C */  lw         $a1, 0x2C($sp)
    /* 6C610 8006BA10 24060010 */  addiu      $a2, $zero, 0x10
    /* 6C614 8006BA14 0C01F140 */  jal        bcopy
    /* 6C618 8006BA18 2484000C */   addiu     $a0, $a0, 0xC
    /* 6C61C 8006BA1C 8FA40024 */  lw         $a0, 0x24($sp)
    /* 6C620 8006BA20 0C018E98 */  jal        alLink
    /* 6C624 8006BA24 8FA50028 */   lw        $a1, 0x28($sp)
    /* 6C628 8006BA28 8FB90024 */  lw         $t9, 0x24($sp)
    /* 6C62C 8006BA2C 8F280008 */  lw         $t0, 0x8($t9)
    /* 6C630 8006BA30 10000005 */  b          .L8006BA48
    /* 6C634 8006BA34 AFA80020 */   sw        $t0, 0x20($sp)
  .L8006BA38:
    /* 6C638 8006BA38 8FAA002C */  lw         $t2, 0x2C($sp)
    /* 6C63C 8006BA3C 2409FFFF */  addiu      $t1, $zero, -0x1
    /* 6C640 8006BA40 A5490000 */  sh         $t1, 0x0($t2)
    /* 6C644 8006BA44 AFA00020 */  sw         $zero, 0x20($sp)
  .L8006BA48:
    /* 6C648 8006BA48 0C01FA50 */  jal        osSetIntMask
    /* 6C64C 8006BA4C 8FA4001C */   lw        $a0, 0x1C($sp)
    /* 6C650 8006BA50 10000003 */  b          .L8006BA60
    /* 6C654 8006BA54 8FA20020 */   lw        $v0, 0x20($sp)
    /* 6C658 8006BA58 10000001 */  b          .L8006BA60
    /* 6C65C 8006BA5C 00000000 */   nop
  .L8006BA60:
    /* 6C660 8006BA60 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 6C664 8006BA64 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 6C668 8006BA68 03E00008 */  jr         $ra
    /* 6C66C 8006BA6C 00000000 */   nop
endlabel n_alEvtqNextEvent

/* libultra audio: puts an event into the queue by time. */
glabel n_alEvtqPostEvent
    /* 6C670 8006BA70 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 6C674 8006BA74 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 6C678 8006BA78 AFA40030 */  sw         $a0, 0x30($sp)
    /* 6C67C 8006BA7C AFA50034 */  sw         $a1, 0x34($sp)
    /* 6C680 8006BA80 AFA60038 */  sw         $a2, 0x38($sp)
    /* 6C684 8006BA84 AFA7003C */  sw         $a3, 0x3C($sp)
    /* 6C688 8006BA88 AFA00020 */  sw         $zero, 0x20($sp)
    /* 6C68C 8006BA8C 0C01FA50 */  jal        osSetIntMask
    /* 6C690 8006BA90 24040001 */   addiu     $a0, $zero, 0x1
    /* 6C694 8006BA94 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 6C698 8006BA98 8FAE0030 */  lw         $t6, 0x30($sp)
    /* 6C69C 8006BA9C 8DCF0000 */  lw         $t7, 0x0($t6)
    /* 6C6A0 8006BAA0 AFAF002C */  sw         $t7, 0x2C($sp)
    /* 6C6A4 8006BAA4 8FB8002C */  lw         $t8, 0x2C($sp)
    /* 6C6A8 8006BAA8 17000005 */  bnez       $t8, .L8006BAC0
    /* 6C6AC 8006BAAC 00000000 */   nop
    /* 6C6B0 8006BAB0 0C01FA50 */  jal        osSetIntMask
    /* 6C6B4 8006BAB4 8FA4001C */   lw        $a0, 0x1C($sp)
    /* 6C6B8 8006BAB8 10000055 */  b          .L8006BC10
    /* 6C6BC 8006BABC 00000000 */   nop
  .L8006BAC0:
    /* 6C6C0 8006BAC0 8FB9002C */  lw         $t9, 0x2C($sp)
    /* 6C6C4 8006BAC4 8F280000 */  lw         $t0, 0x0($t9)
    /* 6C6C8 8006BAC8 15000008 */  bnez       $t0, .L8006BAEC
    /* 6C6CC 8006BACC 00000000 */   nop
    /* 6C6D0 8006BAD0 8FA9003C */  lw         $t1, 0x3C($sp)
    /* 6C6D4 8006BAD4 15200005 */  bnez       $t1, .L8006BAEC
    /* 6C6D8 8006BAD8 00000000 */   nop
    /* 6C6DC 8006BADC 0C01FA50 */  jal        osSetIntMask
    /* 6C6E0 8006BAE0 8FA4001C */   lw        $a0, 0x1C($sp)
    /* 6C6E4 8006BAE4 1000004A */  b          .L8006BC10
    /* 6C6E8 8006BAE8 00000000 */   nop
  .L8006BAEC:
    /* 6C6EC 8006BAEC 0C018EA5 */  jal        alUnlink
    /* 6C6F0 8006BAF0 8FA4002C */   lw        $a0, 0x2C($sp)
    /* 6C6F4 8006BAF4 8FA5002C */  lw         $a1, 0x2C($sp)
    /* 6C6F8 8006BAF8 8FA40034 */  lw         $a0, 0x34($sp)
    /* 6C6FC 8006BAFC 24060010 */  addiu      $a2, $zero, 0x10
    /* 6C700 8006BB00 0C01F140 */  jal        bcopy
    /* 6C704 8006BB04 24A5000C */   addiu     $a1, $a1, 0xC
    /* 6C708 8006BB08 8FAA0038 */  lw         $t2, 0x38($sp)
    /* 6C70C 8006BB0C 3C017FFF */  lui        $at, (0x7FFFFFFF >> 16)
    /* 6C710 8006BB10 3421FFFF */  ori        $at, $at, (0x7FFFFFFF & 0xFFFF)
    /* 6C714 8006BB14 15410003 */  bne        $t2, $at, .L8006BB24
    /* 6C718 8006BB18 00000000 */   nop
    /* 6C71C 8006BB1C 240BFFFF */  addiu      $t3, $zero, -0x1
    /* 6C720 8006BB20 AFAB0020 */  sw         $t3, 0x20($sp)
  .L8006BB24:
    /* 6C724 8006BB24 8FAC0030 */  lw         $t4, 0x30($sp)
    /* 6C728 8006BB28 258D0008 */  addiu      $t5, $t4, 0x8
    /* 6C72C 8006BB2C 11A00034 */  beqz       $t5, .L8006BC00
    /* 6C730 8006BB30 AFAD0024 */   sw        $t5, 0x24($sp)
  .L8006BB34:
    /* 6C734 8006BB34 8FAE0024 */  lw         $t6, 0x24($sp)
    /* 6C738 8006BB38 8DCF0000 */  lw         $t7, 0x0($t6)
    /* 6C73C 8006BB3C 15E00011 */  bnez       $t7, .L8006BB84
    /* 6C740 8006BB40 00000000 */   nop
    /* 6C744 8006BB44 8FB80020 */  lw         $t8, 0x20($sp)
    /* 6C748 8006BB48 13000004 */  beqz       $t8, .L8006BB5C
    /* 6C74C 8006BB4C 00000000 */   nop
    /* 6C750 8006BB50 8FB9002C */  lw         $t9, 0x2C($sp)
    /* 6C754 8006BB54 10000004 */  b          .L8006BB68
    /* 6C758 8006BB58 AF200008 */   sw        $zero, 0x8($t9)
  .L8006BB5C:
    /* 6C75C 8006BB5C 8FA80038 */  lw         $t0, 0x38($sp)
    /* 6C760 8006BB60 8FA9002C */  lw         $t1, 0x2C($sp)
    /* 6C764 8006BB64 AD280008 */  sw         $t0, 0x8($t1)
  .L8006BB68:
    /* 6C768 8006BB68 8FA4002C */  lw         $a0, 0x2C($sp)
    /* 6C76C 8006BB6C 0C018E98 */  jal        alLink
    /* 6C770 8006BB70 8FA50024 */   lw        $a1, 0x24($sp)
    /* 6C774 8006BB74 10000022 */  b          .L8006BC00
    /* 6C778 8006BB78 00000000 */   nop
    /* 6C77C 8006BB7C 1000001C */  b          .L8006BBF0
    /* 6C780 8006BB80 00000000 */   nop
  .L8006BB84:
    /* 6C784 8006BB84 8FAA0024 */  lw         $t2, 0x24($sp)
    /* 6C788 8006BB88 8D4B0000 */  lw         $t3, 0x0($t2)
    /* 6C78C 8006BB8C AFAB0028 */  sw         $t3, 0x28($sp)
    /* 6C790 8006BB90 8FAD0028 */  lw         $t5, 0x28($sp)
    /* 6C794 8006BB94 8FAC0038 */  lw         $t4, 0x38($sp)
    /* 6C798 8006BB98 8DAE0008 */  lw         $t6, 0x8($t5)
    /* 6C79C 8006BB9C 018E082A */  slt        $at, $t4, $t6
    /* 6C7A0 8006BBA0 1020000E */  beqz       $at, .L8006BBDC
    /* 6C7A4 8006BBA4 00000000 */   nop
    /* 6C7A8 8006BBA8 8FAF0038 */  lw         $t7, 0x38($sp)
    /* 6C7AC 8006BBAC 8FB8002C */  lw         $t8, 0x2C($sp)
    /* 6C7B0 8006BBB0 AF0F0008 */  sw         $t7, 0x8($t8)
    /* 6C7B4 8006BBB4 8FB90028 */  lw         $t9, 0x28($sp)
    /* 6C7B8 8006BBB8 8FA90038 */  lw         $t1, 0x38($sp)
    /* 6C7BC 8006BBBC 8F280008 */  lw         $t0, 0x8($t9)
    /* 6C7C0 8006BBC0 01095023 */  subu       $t2, $t0, $t1
    /* 6C7C4 8006BBC4 AF2A0008 */  sw         $t2, 0x8($t9)
    /* 6C7C8 8006BBC8 8FA4002C */  lw         $a0, 0x2C($sp)
    /* 6C7CC 8006BBCC 0C018E98 */  jal        alLink
    /* 6C7D0 8006BBD0 8FA50024 */   lw        $a1, 0x24($sp)
    /* 6C7D4 8006BBD4 1000000A */  b          .L8006BC00
    /* 6C7D8 8006BBD8 00000000 */   nop
  .L8006BBDC:
    /* 6C7DC 8006BBDC 8FAD0028 */  lw         $t5, 0x28($sp)
    /* 6C7E0 8006BBE0 8FAB0038 */  lw         $t3, 0x38($sp)
    /* 6C7E4 8006BBE4 8DAC0008 */  lw         $t4, 0x8($t5)
    /* 6C7E8 8006BBE8 016C7023 */  subu       $t6, $t3, $t4
    /* 6C7EC 8006BBEC AFAE0038 */  sw         $t6, 0x38($sp)
  .L8006BBF0:
    /* 6C7F0 8006BBF0 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 6C7F4 8006BBF4 8DF80000 */  lw         $t8, 0x0($t7)
    /* 6C7F8 8006BBF8 1700FFCE */  bnez       $t8, .L8006BB34
    /* 6C7FC 8006BBFC AFB80024 */   sw        $t8, 0x24($sp)
  .L8006BC00:
    /* 6C800 8006BC00 0C01FA50 */  jal        osSetIntMask
    /* 6C804 8006BC04 8FA4001C */   lw        $a0, 0x1C($sp)
    /* 6C808 8006BC08 10000001 */  b          .L8006BC10
    /* 6C80C 8006BC0C 00000000 */   nop
  .L8006BC10:
    /* 6C810 8006BC10 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 6C814 8006BC14 27BD0030 */  addiu      $sp, $sp, 0x30
    /* 6C818 8006BC18 03E00008 */  jr         $ra
    /* 6C81C 8006BC1C 00000000 */   nop
endlabel n_alEvtqPostEvent

/* libultra audio: removes all events of a kind. */
glabel n_alEvtqFlushType
    /* 6C820 8006BC20 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 6C824 8006BC24 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 6C828 8006BC28 AFA40030 */  sw         $a0, 0x30($sp)
    /* 6C82C 8006BC2C AFA50034 */  sw         $a1, 0x34($sp)
    /* 6C830 8006BC30 0C01FA50 */  jal        osSetIntMask
    /* 6C834 8006BC34 24040001 */   addiu     $a0, $zero, 0x1
    /* 6C838 8006BC38 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 6C83C 8006BC3C 8FAE0030 */  lw         $t6, 0x30($sp)
    /* 6C840 8006BC40 8DCF0008 */  lw         $t7, 0x8($t6)
    /* 6C844 8006BC44 AFAF002C */  sw         $t7, 0x2C($sp)
    /* 6C848 8006BC48 8FB8002C */  lw         $t8, 0x2C($sp)
    /* 6C84C 8006BC4C 13000020 */  beqz       $t8, .L8006BCD0
    /* 6C850 8006BC50 00000000 */   nop
  .L8006BC54:
    /* 6C854 8006BC54 8FB9002C */  lw         $t9, 0x2C($sp)
    /* 6C858 8006BC58 8F280000 */  lw         $t0, 0x0($t9)
    /* 6C85C 8006BC5C AFA80028 */  sw         $t0, 0x28($sp)
    /* 6C860 8006BC60 8FA9002C */  lw         $t1, 0x2C($sp)
    /* 6C864 8006BC64 AFA90024 */  sw         $t1, 0x24($sp)
    /* 6C868 8006BC68 8FAA0028 */  lw         $t2, 0x28($sp)
    /* 6C86C 8006BC6C AFAA0020 */  sw         $t2, 0x20($sp)
    /* 6C870 8006BC70 8FAB0024 */  lw         $t3, 0x24($sp)
    /* 6C874 8006BC74 87AD0036 */  lh         $t5, 0x36($sp)
    /* 6C878 8006BC78 856C000C */  lh         $t4, 0xC($t3)
    /* 6C87C 8006BC7C 158D000F */  bne        $t4, $t5, .L8006BCBC
    /* 6C880 8006BC80 00000000 */   nop
    /* 6C884 8006BC84 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 6C888 8006BC88 11C00007 */  beqz       $t6, .L8006BCA8
    /* 6C88C 8006BC8C 00000000 */   nop
    /* 6C890 8006BC90 8FAF0020 */  lw         $t7, 0x20($sp)
    /* 6C894 8006BC94 8FB90024 */  lw         $t9, 0x24($sp)
    /* 6C898 8006BC98 8DF80008 */  lw         $t8, 0x8($t7)
    /* 6C89C 8006BC9C 8F280008 */  lw         $t0, 0x8($t9)
    /* 6C8A0 8006BCA0 03084821 */  addu       $t1, $t8, $t0
    /* 6C8A4 8006BCA4 ADE90008 */  sw         $t1, 0x8($t7)
  .L8006BCA8:
    /* 6C8A8 8006BCA8 0C018EA5 */  jal        alUnlink
    /* 6C8AC 8006BCAC 8FA4002C */   lw        $a0, 0x2C($sp)
    /* 6C8B0 8006BCB0 8FA4002C */  lw         $a0, 0x2C($sp)
    /* 6C8B4 8006BCB4 0C018E98 */  jal        alLink
    /* 6C8B8 8006BCB8 8FA50030 */   lw        $a1, 0x30($sp)
  .L8006BCBC:
    /* 6C8BC 8006BCBC 8FAA0028 */  lw         $t2, 0x28($sp)
    /* 6C8C0 8006BCC0 AFAA002C */  sw         $t2, 0x2C($sp)
    /* 6C8C4 8006BCC4 8FAB002C */  lw         $t3, 0x2C($sp)
    /* 6C8C8 8006BCC8 1560FFE2 */  bnez       $t3, .L8006BC54
    /* 6C8CC 8006BCCC 00000000 */   nop
  .L8006BCD0:
    /* 6C8D0 8006BCD0 0C01FA50 */  jal        osSetIntMask
    /* 6C8D4 8006BCD4 8FA4001C */   lw        $a0, 0x1C($sp)
    /* 6C8D8 8006BCD8 10000001 */  b          .L8006BCE0
    /* 6C8DC 8006BCDC 00000000 */   nop
  .L8006BCE0:
    /* 6C8E0 8006BCE0 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 6C8E4 8006BCE4 27BD0030 */  addiu      $sp, $sp, 0x30
    /* 6C8E8 8006BCE8 03E00008 */  jr         $ra
    /* 6C8EC 8006BCEC 00000000 */   nop
endlabel n_alEvtqFlushType

/* libultra audio: adds a player to the synthesizer. */
glabel n_alSynAddPlayer
    /* 6C8F0 8006BCF0 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 6C8F4 8006BCF4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 6C8F8 8006BCF8 AFA40020 */  sw         $a0, 0x20($sp)
    /* 6C8FC 8006BCFC 0C01FA50 */  jal        osSetIntMask
    /* 6C900 8006BD00 24040001 */   addiu     $a0, $zero, 0x1
    /* 6C904 8006BD04 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 6C908 8006BD08 3C0E8009 */  lui        $t6, %hi(D_800938B4)
    /* 6C90C 8006BD0C 8DCE38B4 */  lw         $t6, %lo(D_800938B4)($t6)
    /* 6C910 8006BD10 8FB80020 */  lw         $t8, 0x20($sp)
    /* 6C914 8006BD14 8DCF0020 */  lw         $t7, 0x20($t6)
    /* 6C918 8006BD18 AF0F0010 */  sw         $t7, 0x10($t8)
    /* 6C91C 8006BD1C 3C198009 */  lui        $t9, %hi(D_800938B4)
    /* 6C920 8006BD20 8F3938B4 */  lw         $t9, %lo(D_800938B4)($t9)
    /* 6C924 8006BD24 8FA90020 */  lw         $t1, 0x20($sp)
    /* 6C928 8006BD28 8F280000 */  lw         $t0, 0x0($t9)
    /* 6C92C 8006BD2C AD280000 */  sw         $t0, 0x0($t1)
    /* 6C930 8006BD30 3C0B8009 */  lui        $t3, %hi(D_800938B4)
    /* 6C934 8006BD34 8D6B38B4 */  lw         $t3, %lo(D_800938B4)($t3)
    /* 6C938 8006BD38 8FAA0020 */  lw         $t2, 0x20($sp)
    /* 6C93C 8006BD3C AD6A0000 */  sw         $t2, 0x0($t3)
    /* 6C940 8006BD40 0C01FA50 */  jal        osSetIntMask
    /* 6C944 8006BD44 8FA4001C */   lw        $a0, 0x1C($sp)
    /* 6C948 8006BD48 10000001 */  b          .L8006BD50
    /* 6C94C 8006BD4C 00000000 */   nop
  .L8006BD50:
    /* 6C950 8006BD50 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 6C954 8006BD54 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 6C958 8006BD58 03E00008 */  jr         $ra
    /* 6C95C 8006BD5C 00000000 */   nop
endlabel n_alSynAddPlayer

/* libultra audio: the same for the sound effect player. */
glabel n_alSynAddSndPlayer
    /* 6C960 8006BD60 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 6C964 8006BD64 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 6C968 8006BD68 AFA40020 */  sw         $a0, 0x20($sp)
    /* 6C96C 8006BD6C 0C01FA50 */  jal        osSetIntMask
    /* 6C970 8006BD70 24040001 */   addiu     $a0, $zero, 0x1
    /* 6C974 8006BD74 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 6C978 8006BD78 3C0E8009 */  lui        $t6, %hi(D_800938B4)
    /* 6C97C 8006BD7C 8DCE38B4 */  lw         $t6, %lo(D_800938B4)($t6)
    /* 6C980 8006BD80 8FB80020 */  lw         $t8, 0x20($sp)
    /* 6C984 8006BD84 8DCF0020 */  lw         $t7, 0x20($t6)
    /* 6C988 8006BD88 AF0F0010 */  sw         $t7, 0x10($t8)
    /* 6C98C 8006BD8C 3C198009 */  lui        $t9, %hi(D_800938B4)
    /* 6C990 8006BD90 8F3938B4 */  lw         $t9, %lo(D_800938B4)($t9)
    /* 6C994 8006BD94 8FA90020 */  lw         $t1, 0x20($sp)
    /* 6C998 8006BD98 8F280000 */  lw         $t0, 0x0($t9)
    /* 6C99C 8006BD9C AD280000 */  sw         $t0, 0x0($t1)
    /* 6C9A0 8006BDA0 3C0B8009 */  lui        $t3, %hi(D_800938B4)
    /* 6C9A4 8006BDA4 8D6B38B4 */  lw         $t3, %lo(D_800938B4)($t3)
    /* 6C9A8 8006BDA8 8FAA0020 */  lw         $t2, 0x20($sp)
    /* 6C9AC 8006BDAC AD6A0000 */  sw         $t2, 0x0($t3)
    /* 6C9B0 8006BDB0 0C01FA50 */  jal        osSetIntMask
    /* 6C9B4 8006BDB4 8FA4001C */   lw        $a0, 0x1C($sp)
    /* 6C9B8 8006BDB8 10000001 */  b          .L8006BDC0
    /* 6C9BC 8006BDBC 00000000 */   nop
  .L8006BDC0:
    /* 6C9C0 8006BDC0 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 6C9C4 8006BDC4 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 6C9C8 8006BDC8 03E00008 */  jr         $ra
    /* 6C9CC 8006BDCC 00000000 */   nop
endlabel n_alSynAddSndPlayer

/* libultra audio: the same for the sequence player. */
glabel n_alSynAddSeqPlayer
    /* 6C9D0 8006BDD0 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 6C9D4 8006BDD4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 6C9D8 8006BDD8 AFA40020 */  sw         $a0, 0x20($sp)
    /* 6C9DC 8006BDDC 0C01FA50 */  jal        osSetIntMask
    /* 6C9E0 8006BDE0 24040001 */   addiu     $a0, $zero, 0x1
    /* 6C9E4 8006BDE4 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 6C9E8 8006BDE8 3C0E8009 */  lui        $t6, %hi(D_800938B4)
    /* 6C9EC 8006BDEC 8DCE38B4 */  lw         $t6, %lo(D_800938B4)($t6)
    /* 6C9F0 8006BDF0 8FB80020 */  lw         $t8, 0x20($sp)
    /* 6C9F4 8006BDF4 8DCF0020 */  lw         $t7, 0x20($t6)
    /* 6C9F8 8006BDF8 AF0F0010 */  sw         $t7, 0x10($t8)
    /* 6C9FC 8006BDFC 3C198009 */  lui        $t9, %hi(D_800938B4)
    /* 6CA00 8006BE00 8F3938B4 */  lw         $t9, %lo(D_800938B4)($t9)
    /* 6CA04 8006BE04 8FA90020 */  lw         $t1, 0x20($sp)
    /* 6CA08 8006BE08 8F280000 */  lw         $t0, 0x0($t9)
    /* 6CA0C 8006BE0C AD280000 */  sw         $t0, 0x0($t1)
    /* 6CA10 8006BE10 3C0B8009 */  lui        $t3, %hi(D_800938B4)
    /* 6CA14 8006BE14 8D6B38B4 */  lw         $t3, %lo(D_800938B4)($t3)
    /* 6CA18 8006BE18 8FAA0020 */  lw         $t2, 0x20($sp)
    /* 6CA1C 8006BE1C AD6A0000 */  sw         $t2, 0x0($t3)
    /* 6CA20 8006BE20 0C01FA50 */  jal        osSetIntMask
    /* 6CA24 8006BE24 8FA4001C */   lw        $a0, 0x1C($sp)
    /* 6CA28 8006BE28 10000001 */  b          .L8006BE30
    /* 6CA2C 8006BE2C 00000000 */   nop
  .L8006BE30:
    /* 6CA30 8006BE30 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 6CA34 8006BE34 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 6CA38 8006BE38 03E00008 */  jr         $ra
    /* 6CA3C 8006BE3C 00000000 */   nop
endlabel n_alSynAddSeqPlayer

/* libultra audio: gives a virtual voice a hardware voice. */
glabel n_alSynAllocVoice
    /* 6CA40 8006BE40 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 6CA44 8006BE44 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 6CA48 8006BE48 AFA40028 */  sw         $a0, 0x28($sp)
    /* 6CA4C 8006BE4C AFA5002C */  sw         $a1, 0x2C($sp)
    /* 6CA50 8006BE50 AFA00024 */  sw         $zero, 0x24($sp)
    /* 6CA54 8006BE54 8FAE002C */  lw         $t6, 0x2C($sp)
    /* 6CA58 8006BE58 8FB80028 */  lw         $t8, 0x28($sp)
    /* 6CA5C 8006BE5C 85CF0000 */  lh         $t7, 0x0($t6)
    /* 6CA60 8006BE60 A70F0016 */  sh         $t7, 0x16($t8)
    /* 6CA64 8006BE64 8FB9002C */  lw         $t9, 0x2C($sp)
    /* 6CA68 8006BE68 8FA90028 */  lw         $t1, 0x28($sp)
    /* 6CA6C 8006BE6C 93280004 */  lbu        $t0, 0x4($t9)
    /* 6CA70 8006BE70 A528001A */  sh         $t0, 0x1A($t1)
    /* 6CA74 8006BE74 8FAA0028 */  lw         $t2, 0x28($sp)
    /* 6CA78 8006BE78 AD40000C */  sw         $zero, 0xC($t2)
    /* 6CA7C 8006BE7C 8FAB002C */  lw         $t3, 0x2C($sp)
    /* 6CA80 8006BE80 8FAD0028 */  lw         $t5, 0x28($sp)
    /* 6CA84 8006BE84 856C0002 */  lh         $t4, 0x2($t3)
    /* 6CA88 8006BE88 A5AC0018 */  sh         $t4, 0x18($t5)
    /* 6CA8C 8006BE8C 8FAE0028 */  lw         $t6, 0x28($sp)
    /* 6CA90 8006BE90 A5C00014 */  sh         $zero, 0x14($t6)
    /* 6CA94 8006BE94 8FAF0028 */  lw         $t7, 0x28($sp)
    /* 6CA98 8006BE98 ADE00008 */  sw         $zero, 0x8($t7)
    /* 6CA9C 8006BE9C 8FB8002C */  lw         $t8, 0x2C($sp)
    /* 6CAA0 8006BEA0 27A40024 */  addiu      $a0, $sp, 0x24
    /* 6CAA4 8006BEA4 0C01B005 */  jal        _n_allocatePVoice
    /* 6CAA8 8006BEA8 87050000 */   lh        $a1, 0x0($t8)
    /* 6CAAC 8006BEAC AFA2001C */  sw         $v0, 0x1C($sp)
    /* 6CAB0 8006BEB0 8FB90024 */  lw         $t9, 0x24($sp)
    /* 6CAB4 8006BEB4 1320004E */  beqz       $t9, .L8006BFF0
    /* 6CAB8 8006BEB8 00000000 */   nop
    /* 6CABC 8006BEBC 8FA8001C */  lw         $t0, 0x1C($sp)
    /* 6CAC0 8006BEC0 11000043 */  beqz       $t0, .L8006BFD0
    /* 6CAC4 8006BEC4 00000000 */   nop
    /* 6CAC8 8006BEC8 8FAA0024 */  lw         $t2, 0x24($sp)
    /* 6CACC 8006BECC 24090228 */  addiu      $t1, $zero, 0x228
    /* 6CAD0 8006BED0 AD490088 */  sw         $t1, 0x88($t2)
    /* 6CAD4 8006BED4 8FAB0024 */  lw         $t3, 0x24($sp)
    /* 6CAD8 8006BED8 8D6C0008 */  lw         $t4, 0x8($t3)
    /* 6CADC 8006BEDC AD800008 */  sw         $zero, 0x8($t4)
    /* 6CAE0 8006BEE0 8FAD0028 */  lw         $t5, 0x28($sp)
    /* 6CAE4 8006BEE4 8FAE0024 */  lw         $t6, 0x24($sp)
    /* 6CAE8 8006BEE8 ADCD0008 */  sw         $t5, 0x8($t6)
    /* 6CAEC 8006BEEC 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 6CAF0 8006BEF0 8FB80028 */  lw         $t8, 0x28($sp)
    /* 6CAF4 8006BEF4 AF0F0008 */  sw         $t7, 0x8($t8)
    /* 6CAF8 8006BEF8 0C019145 */  jal        __n_allocParam
    /* 6CAFC 8006BEFC 00000000 */   nop
    /* 6CB00 8006BF00 AFA20020 */  sw         $v0, 0x20($sp)
    /* 6CB04 8006BF04 8FB90020 */  lw         $t9, 0x20($sp)
    /* 6CB08 8006BF08 13200015 */  beqz       $t9, .L8006BF60
    /* 6CB0C 8006BF0C 00000000 */   nop
    /* 6CB10 8006BF10 3C088009 */  lui        $t0, %hi(D_800938B4)
    /* 6CB14 8006BF14 8D0838B4 */  lw         $t0, %lo(D_800938B4)($t0)
    /* 6CB18 8006BF18 8FAA0020 */  lw         $t2, 0x20($sp)
    /* 6CB1C 8006BF1C 8D09001C */  lw         $t1, 0x1C($t0)
    /* 6CB20 8006BF20 AD490004 */  sw         $t1, 0x4($t2)
    /* 6CB24 8006BF24 8FAC0020 */  lw         $t4, 0x20($sp)
    /* 6CB28 8006BF28 240B000B */  addiu      $t3, $zero, 0xB
    /* 6CB2C 8006BF2C A58B0008 */  sh         $t3, 0x8($t4)
    /* 6CB30 8006BF30 8FAD0020 */  lw         $t5, 0x20($sp)
    /* 6CB34 8006BF34 ADA0000C */  sw         $zero, 0xC($t5)
    /* 6CB38 8006BF38 8FAF0020 */  lw         $t7, 0x20($sp)
    /* 6CB3C 8006BF3C 240E0170 */  addiu      $t6, $zero, 0x170
    /* 6CB40 8006BF40 ADEE0010 */  sw         $t6, 0x10($t7)
    /* 6CB44 8006BF44 8FB80028 */  lw         $t8, 0x28($sp)
    /* 6CB48 8006BF48 24050003 */  addiu      $a1, $zero, 0x3
    /* 6CB4C 8006BF4C 8FA60020 */  lw         $a2, 0x20($sp)
    /* 6CB50 8006BF50 0C01B459 */  jal        n_alEnvmixerParam
    /* 6CB54 8006BF54 8F040008 */   lw        $a0, 0x8($t8)
    /* 6CB58 8006BF58 10000001 */  b          .L8006BF60
    /* 6CB5C 8006BF5C 00000000 */   nop
  .L8006BF60:
    /* 6CB60 8006BF60 0C019145 */  jal        __n_allocParam
    /* 6CB64 8006BF64 00000000 */   nop
    /* 6CB68 8006BF68 AFA20020 */  sw         $v0, 0x20($sp)
    /* 6CB6C 8006BF6C 8FB90020 */  lw         $t9, 0x20($sp)
    /* 6CB70 8006BF70 13200015 */  beqz       $t9, .L8006BFC8
    /* 6CB74 8006BF74 00000000 */   nop
    /* 6CB78 8006BF78 3C088009 */  lui        $t0, %hi(D_800938B4)
    /* 6CB7C 8006BF7C 8D0838B4 */  lw         $t0, %lo(D_800938B4)($t0)
    /* 6CB80 8006BF80 8FAA0024 */  lw         $t2, 0x24($sp)
    /* 6CB84 8006BF84 8FAD0020 */  lw         $t5, 0x20($sp)
    /* 6CB88 8006BF88 8D09001C */  lw         $t1, 0x1C($t0)
    /* 6CB8C 8006BF8C 8D4B0088 */  lw         $t3, 0x88($t2)
    /* 6CB90 8006BF90 012B6021 */  addu       $t4, $t1, $t3
    /* 6CB94 8006BF94 ADAC0004 */  sw         $t4, 0x4($t5)
    /* 6CB98 8006BF98 8FAF0020 */  lw         $t7, 0x20($sp)
    /* 6CB9C 8006BF9C 240E000F */  addiu      $t6, $zero, 0xF
    /* 6CBA0 8006BFA0 A5EE0008 */  sh         $t6, 0x8($t7)
    /* 6CBA4 8006BFA4 8FB80020 */  lw         $t8, 0x20($sp)
    /* 6CBA8 8006BFA8 AF000000 */  sw         $zero, 0x0($t8)
    /* 6CBAC 8006BFAC 8FB90028 */  lw         $t9, 0x28($sp)
    /* 6CBB0 8006BFB0 24050003 */  addiu      $a1, $zero, 0x3
    /* 6CBB4 8006BFB4 8FA60020 */  lw         $a2, 0x20($sp)
    /* 6CBB8 8006BFB8 0C01B459 */  jal        n_alEnvmixerParam
    /* 6CBBC 8006BFBC 8F240008 */   lw        $a0, 0x8($t9)
    /* 6CBC0 8006BFC0 10000001 */  b          .L8006BFC8
    /* 6CBC4 8006BFC4 00000000 */   nop
  .L8006BFC8:
    /* 6CBC8 8006BFC8 10000009 */  b          .L8006BFF0
    /* 6CBCC 8006BFCC 00000000 */   nop
  .L8006BFD0:
    /* 6CBD0 8006BFD0 8FA80024 */  lw         $t0, 0x24($sp)
    /* 6CBD4 8006BFD4 AD000088 */  sw         $zero, 0x88($t0)
    /* 6CBD8 8006BFD8 8FAA0028 */  lw         $t2, 0x28($sp)
    /* 6CBDC 8006BFDC 8FA90024 */  lw         $t1, 0x24($sp)
    /* 6CBE0 8006BFE0 AD2A0008 */  sw         $t2, 0x8($t1)
    /* 6CBE4 8006BFE4 8FAB0024 */  lw         $t3, 0x24($sp)
    /* 6CBE8 8006BFE8 8FAC0028 */  lw         $t4, 0x28($sp)
    /* 6CBEC 8006BFEC AD8B0008 */  sw         $t3, 0x8($t4)
  .L8006BFF0:
    /* 6CBF0 8006BFF0 8FA20024 */  lw         $v0, 0x24($sp)
    /* 6CBF4 8006BFF4 10000003 */  b          .L8006C004
    /* 6CBF8 8006BFF8 0002102B */   sltu      $v0, $zero, $v0
    /* 6CBFC 8006BFFC 10000001 */  b          .L8006C004
    /* 6CC00 8006C000 00000000 */   nop
  .L8006C004:
    /* 6CC04 8006C004 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 6CC08 8006C008 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 6CC0C 8006C00C 03E00008 */  jr         $ra
    /* 6CC10 8006C010 00000000 */   nop
endlabel n_alSynAllocVoice

/* libultra audio: finds a free hardware voice or steals one. */
glabel _n_allocatePVoice
    /* 6CC14 8006C014 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 6CC18 8006C018 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 6CC1C 8006C01C AFA40028 */  sw         $a0, 0x28($sp)
    /* 6CC20 8006C020 AFA5002C */  sw         $a1, 0x2C($sp)
    /* 6CC24 8006C024 AFA0001C */  sw         $zero, 0x1C($sp)
    /* 6CC28 8006C028 3C0E8009 */  lui        $t6, %hi(D_800938B4)
    /* 6CC2C 8006C02C 8DCE38B4 */  lw         $t6, %lo(D_800938B4)($t6)
    /* 6CC30 8006C030 8DCF0014 */  lw         $t7, 0x14($t6)
    /* 6CC34 8006C034 11E0000D */  beqz       $t7, .L8006C06C
    /* 6CC38 8006C038 AFAF0024 */   sw        $t7, 0x24($sp)
    /* 6CC3C 8006C03C 8FB80024 */  lw         $t8, 0x24($sp)
    /* 6CC40 8006C040 8FB90028 */  lw         $t9, 0x28($sp)
    /* 6CC44 8006C044 AF380000 */  sw         $t8, 0x0($t9)
    /* 6CC48 8006C048 0C018EA5 */  jal        alUnlink
    /* 6CC4C 8006C04C 8FA40024 */   lw        $a0, 0x24($sp)
    /* 6CC50 8006C050 3C058009 */  lui        $a1, %hi(D_800938B4)
    /* 6CC54 8006C054 8CA538B4 */  lw         $a1, %lo(D_800938B4)($a1)
    /* 6CC58 8006C058 8FA40024 */  lw         $a0, 0x24($sp)
    /* 6CC5C 8006C05C 0C018E98 */  jal        alLink
    /* 6CC60 8006C060 24A5000C */   addiu     $a1, $a1, 0xC
    /* 6CC64 8006C064 10000030 */  b          .L8006C128
    /* 6CC68 8006C068 00000000 */   nop
  .L8006C06C:
    /* 6CC6C 8006C06C 3C088009 */  lui        $t0, %hi(D_800938B4)
    /* 6CC70 8006C070 8D0838B4 */  lw         $t0, %lo(D_800938B4)($t0)
    /* 6CC74 8006C074 8D090004 */  lw         $t1, 0x4($t0)
    /* 6CC78 8006C078 1120000D */  beqz       $t1, .L8006C0B0
    /* 6CC7C 8006C07C AFA90024 */   sw        $t1, 0x24($sp)
    /* 6CC80 8006C080 8FAA0024 */  lw         $t2, 0x24($sp)
    /* 6CC84 8006C084 8FAB0028 */  lw         $t3, 0x28($sp)
    /* 6CC88 8006C088 AD6A0000 */  sw         $t2, 0x0($t3)
    /* 6CC8C 8006C08C 0C018EA5 */  jal        alUnlink
    /* 6CC90 8006C090 8FA40024 */   lw        $a0, 0x24($sp)
    /* 6CC94 8006C094 3C058009 */  lui        $a1, %hi(D_800938B4)
    /* 6CC98 8006C098 8CA538B4 */  lw         $a1, %lo(D_800938B4)($a1)
    /* 6CC9C 8006C09C 8FA40024 */  lw         $a0, 0x24($sp)
    /* 6CCA0 8006C0A0 0C018E98 */  jal        alLink
    /* 6CCA4 8006C0A4 24A5000C */   addiu     $a1, $a1, 0xC
    /* 6CCA8 8006C0A8 1000001F */  b          .L8006C128
    /* 6CCAC 8006C0AC 00000000 */   nop
  .L8006C0B0:
    /* 6CCB0 8006C0B0 3C0C8009 */  lui        $t4, %hi(D_800938B4)
    /* 6CCB4 8006C0B4 8D8C38B4 */  lw         $t4, %lo(D_800938B4)($t4)
    /* 6CCB8 8006C0B8 8D8D000C */  lw         $t5, 0xC($t4)
    /* 6CCBC 8006C0BC 11A0001A */  beqz       $t5, .L8006C128
    /* 6CCC0 8006C0C0 AFAD0024 */   sw        $t5, 0x24($sp)
  .L8006C0C4:
    /* 6CCC4 8006C0C4 8FAE0024 */  lw         $t6, 0x24($sp)
    /* 6CCC8 8006C0C8 AFAE0020 */  sw         $t6, 0x20($sp)
    /* 6CCCC 8006C0CC 8FAF0020 */  lw         $t7, 0x20($sp)
    /* 6CCD0 8006C0D0 87A8002E */  lh         $t0, 0x2E($sp)
    /* 6CCD4 8006C0D4 8DF80008 */  lw         $t8, 0x8($t7)
    /* 6CCD8 8006C0D8 87190016 */  lh         $t9, 0x16($t8)
    /* 6CCDC 8006C0DC 0119082A */  slt        $at, $t0, $t9
    /* 6CCE0 8006C0E0 1420000D */  bnez       $at, .L8006C118
    /* 6CCE4 8006C0E4 00000000 */   nop
    /* 6CCE8 8006C0E8 8DE90088 */  lw         $t1, 0x88($t7)
    /* 6CCEC 8006C0EC 1520000A */  bnez       $t1, .L8006C118
    /* 6CCF0 8006C0F0 00000000 */   nop
    /* 6CCF4 8006C0F4 8FAA0020 */  lw         $t2, 0x20($sp)
    /* 6CCF8 8006C0F8 8FAB0028 */  lw         $t3, 0x28($sp)
    /* 6CCFC 8006C0FC AD6A0000 */  sw         $t2, 0x0($t3)
    /* 6CD00 8006C100 8FAC0020 */  lw         $t4, 0x20($sp)
    /* 6CD04 8006C104 8D8D0008 */  lw         $t5, 0x8($t4)
    /* 6CD08 8006C108 85AE0016 */  lh         $t6, 0x16($t5)
    /* 6CD0C 8006C10C A7AE002E */  sh         $t6, 0x2E($sp)
    /* 6CD10 8006C110 24180001 */  addiu      $t8, $zero, 0x1
    /* 6CD14 8006C114 AFB8001C */  sw         $t8, 0x1C($sp)
  .L8006C118:
    /* 6CD18 8006C118 8FB90024 */  lw         $t9, 0x24($sp)
    /* 6CD1C 8006C11C 8F280000 */  lw         $t0, 0x0($t9)
    /* 6CD20 8006C120 1500FFE8 */  bnez       $t0, .L8006C0C4
    /* 6CD24 8006C124 AFA80024 */   sw        $t0, 0x24($sp)
  .L8006C128:
    /* 6CD28 8006C128 10000003 */  b          .L8006C138
    /* 6CD2C 8006C12C 8FA2001C */   lw        $v0, 0x1C($sp)
    /* 6CD30 8006C130 10000001 */  b          .L8006C138
    /* 6CD34 8006C134 00000000 */   nop
  .L8006C138:
    /* 6CD38 8006C138 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 6CD3C 8006C13C 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 6CD40 8006C140 03E00008 */  jr         $ra
    /* 6CD44 8006C144 00000000 */   nop
endlabel _n_allocatePVoice
    /* 6CD48 8006C148 00000000 */  nop
    /* 6CD4C 8006C14C 00000000 */  nop
