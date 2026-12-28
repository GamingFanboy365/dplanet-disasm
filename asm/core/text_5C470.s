.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Allocates the picture buffers for drawn shadows. */
glabel shadowPictureInit
    /* 5C470 8005B870 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 5C474 8005B874 AFB2001C */  sw         $s2, 0x1C($sp)
    /* 5C478 8005B878 AFB10018 */  sw         $s1, 0x18($sp)
    /* 5C47C 8005B87C 3C118009 */  lui        $s1, %hi(D_80092E98)
    /* 5C480 8005B880 3C128009 */  lui        $s2, %hi(D_80092E9C)
    /* 5C484 8005B884 26522E9C */  addiu      $s2, $s2, %lo(D_80092E9C)
    /* 5C488 8005B888 26312E98 */  addiu      $s1, $s1, %lo(D_80092E98)
    /* 5C48C 8005B88C AFBF0024 */  sw         $ra, 0x24($sp)
    /* 5C490 8005B890 AFB30020 */  sw         $s3, 0x20($sp)
    /* 5C494 8005B894 AFB00014 */  sw         $s0, 0x14($sp)
    /* 5C498 8005B898 8E2E0000 */  lw         $t6, 0x0($s1)
    /* 5C49C 8005B89C 8E4F0000 */  lw         $t7, 0x0($s2)
    /* 5C4A0 8005B8A0 24050018 */  addiu      $a1, $zero, 0x18
    /* 5C4A4 8005B8A4 00003025 */  or         $a2, $zero, $zero
    /* 5C4A8 8005B8A8 01CF0019 */  multu      $t6, $t7
    /* 5C4AC 8005B8AC 00002012 */  mflo       $a0
    /* 5C4B0 8005B8B0 0004C040 */  sll        $t8, $a0, 1
    /* 5C4B4 8005B8B4 0C005AAA */  jal        mmAlloc
    /* 5C4B8 8005B8B8 27040030 */   addiu     $a0, $t8, 0x30
    /* 5C4BC 8005B8BC 8E2A0000 */  lw         $t2, 0x0($s1)
    /* 5C4C0 8005B8C0 8E4B0000 */  lw         $t3, 0x0($s2)
    /* 5C4C4 8005B8C4 3C10800C */  lui        $s0, %hi(D_800BB540)
    /* 5C4C8 8005B8C8 2610B540 */  addiu      $s0, $s0, %lo(D_800BB540)
    /* 5C4CC 8005B8CC 014B0019 */  multu      $t2, $t3
    /* 5C4D0 8005B8D0 2413FFC0 */  addiu      $s3, $zero, -0x40
    /* 5C4D4 8005B8D4 2448003F */  addiu      $t0, $v0, 0x3F
    /* 5C4D8 8005B8D8 AE020000 */  sw         $v0, 0x0($s0)
    /* 5C4DC 8005B8DC 01134824 */  and        $t1, $t0, $s3
    /* 5C4E0 8005B8E0 AE090000 */  sw         $t1, 0x0($s0)
    /* 5C4E4 8005B8E4 24050018 */  addiu      $a1, $zero, 0x18
    /* 5C4E8 8005B8E8 00003025 */  or         $a2, $zero, $zero
    /* 5C4EC 8005B8EC 00002012 */  mflo       $a0
    /* 5C4F0 8005B8F0 00046040 */  sll        $t4, $a0, 1
    /* 5C4F4 8005B8F4 0C005AAA */  jal        mmAlloc
    /* 5C4F8 8005B8F8 25840030 */   addiu     $a0, $t4, 0x30
    /* 5C4FC 8005B8FC 8E380000 */  lw         $t8, 0x0($s1)
    /* 5C500 8005B900 8E590000 */  lw         $t9, 0x0($s2)
    /* 5C504 8005B904 244E003F */  addiu      $t6, $v0, 0x3F
    /* 5C508 8005B908 AE020004 */  sw         $v0, 0x4($s0)
    /* 5C50C 8005B90C 03190019 */  multu      $t8, $t9
    /* 5C510 8005B910 01D37824 */  and        $t7, $t6, $s3
    /* 5C514 8005B914 AE0F0004 */  sw         $t7, 0x4($s0)
    /* 5C518 8005B918 24050018 */  addiu      $a1, $zero, 0x18
    /* 5C51C 8005B91C 00003025 */  or         $a2, $zero, $zero
    /* 5C520 8005B920 00002012 */  mflo       $a0
    /* 5C524 8005B924 00044040 */  sll        $t0, $a0, 1
    /* 5C528 8005B928 0C005AAA */  jal        mmAlloc
    /* 5C52C 8005B92C 25040030 */   addiu     $a0, $t0, 0x30
    /* 5C530 8005B930 8E2C0000 */  lw         $t4, 0x0($s1)
    /* 5C534 8005B934 8E4D0000 */  lw         $t5, 0x0($s2)
    /* 5C538 8005B938 244A003F */  addiu      $t2, $v0, 0x3F
    /* 5C53C 8005B93C AE020008 */  sw         $v0, 0x8($s0)
    /* 5C540 8005B940 018D0019 */  multu      $t4, $t5
    /* 5C544 8005B944 01535824 */  and        $t3, $t2, $s3
    /* 5C548 8005B948 AE0B0008 */  sw         $t3, 0x8($s0)
    /* 5C54C 8005B94C 24050018 */  addiu      $a1, $zero, 0x18
    /* 5C550 8005B950 00003025 */  or         $a2, $zero, $zero
    /* 5C554 8005B954 00002012 */  mflo       $a0
    /* 5C558 8005B958 00047040 */  sll        $t6, $a0, 1
    /* 5C55C 8005B95C 0C005AAA */  jal        mmAlloc
    /* 5C560 8005B960 25C40030 */   addiu     $a0, $t6, 0x30
    /* 5C564 8005B964 8E280000 */  lw         $t0, 0x0($s1)
    /* 5C568 8005B968 8E490000 */  lw         $t1, 0x0($s2)
    /* 5C56C 8005B96C 2458003F */  addiu      $t8, $v0, 0x3F
    /* 5C570 8005B970 AE02000C */  sw         $v0, 0xC($s0)
    /* 5C574 8005B974 01090019 */  multu      $t0, $t1
    /* 5C578 8005B978 0313C824 */  and        $t9, $t8, $s3
    /* 5C57C 8005B97C AE19000C */  sw         $t9, 0xC($s0)
    /* 5C580 8005B980 24050018 */  addiu      $a1, $zero, 0x18
    /* 5C584 8005B984 00003025 */  or         $a2, $zero, $zero
    /* 5C588 8005B988 00002012 */  mflo       $a0
    /* 5C58C 8005B98C 00045040 */  sll        $t2, $a0, 1
    /* 5C590 8005B990 0C005AAA */  jal        mmAlloc
    /* 5C594 8005B994 01402025 */   or        $a0, $t2, $zero
    /* 5C598 8005B998 8E2B0000 */  lw         $t3, 0x0($s1)
    /* 5C59C 8005B99C 8E4C0000 */  lw         $t4, 0x0($s2)
    /* 5C5A0 8005B9A0 3C10800C */  lui        $s0, %hi(D_800BB560)
    /* 5C5A4 8005B9A4 2610B560 */  addiu      $s0, $s0, %lo(D_800BB560)
    /* 5C5A8 8005B9A8 016C0019 */  multu      $t3, $t4
    /* 5C5AC 8005B9AC AE020000 */  sw         $v0, 0x0($s0)
    /* 5C5B0 8005B9B0 24050018 */  addiu      $a1, $zero, 0x18
    /* 5C5B4 8005B9B4 00003025 */  or         $a2, $zero, $zero
    /* 5C5B8 8005B9B8 00002012 */  mflo       $a0
    /* 5C5BC 8005B9BC 00046840 */  sll        $t5, $a0, 1
    /* 5C5C0 8005B9C0 0C005AAA */  jal        mmAlloc
    /* 5C5C4 8005B9C4 01A02025 */   or        $a0, $t5, $zero
    /* 5C5C8 8005B9C8 8E2E0000 */  lw         $t6, 0x0($s1)
    /* 5C5CC 8005B9CC 8E4F0000 */  lw         $t7, 0x0($s2)
    /* 5C5D0 8005B9D0 AE020004 */  sw         $v0, 0x4($s0)
    /* 5C5D4 8005B9D4 24050018 */  addiu      $a1, $zero, 0x18
    /* 5C5D8 8005B9D8 01CF0019 */  multu      $t6, $t7
    /* 5C5DC 8005B9DC 00003025 */  or         $a2, $zero, $zero
    /* 5C5E0 8005B9E0 00002012 */  mflo       $a0
    /* 5C5E4 8005B9E4 0004C040 */  sll        $t8, $a0, 1
    /* 5C5E8 8005B9E8 0C005AAA */  jal        mmAlloc
    /* 5C5EC 8005B9EC 03002025 */   or        $a0, $t8, $zero
    /* 5C5F0 8005B9F0 8E390000 */  lw         $t9, 0x0($s1)
    /* 5C5F4 8005B9F4 8E480000 */  lw         $t0, 0x0($s2)
    /* 5C5F8 8005B9F8 AE020008 */  sw         $v0, 0x8($s0)
    /* 5C5FC 8005B9FC 24050018 */  addiu      $a1, $zero, 0x18
    /* 5C600 8005BA00 03280019 */  multu      $t9, $t0
    /* 5C604 8005BA04 00003025 */  or         $a2, $zero, $zero
    /* 5C608 8005BA08 00002012 */  mflo       $a0
    /* 5C60C 8005BA0C 00044840 */  sll        $t1, $a0, 1
    /* 5C610 8005BA10 0C005AAA */  jal        mmAlloc
    /* 5C614 8005BA14 01202025 */   or        $a0, $t1, $zero
    /* 5C618 8005BA18 8E2A0000 */  lw         $t2, 0x0($s1)
    /* 5C61C 8005BA1C 8E4B0000 */  lw         $t3, 0x0($s2)
    /* 5C620 8005BA20 AE02000C */  sw         $v0, 0xC($s0)
    /* 5C624 8005BA24 24050018 */  addiu      $a1, $zero, 0x18
    /* 5C628 8005BA28 014B0019 */  multu      $t2, $t3
    /* 5C62C 8005BA2C 00003025 */  or         $a2, $zero, $zero
    /* 5C630 8005BA30 00002012 */  mflo       $a0
    /* 5C634 8005BA34 00046043 */  sra        $t4, $a0, 1
    /* 5C638 8005BA38 0C005AAA */  jal        mmAlloc
    /* 5C63C 8005BA3C 01802025 */   or        $a0, $t4, $zero
    /* 5C640 8005BA40 8E2D0000 */  lw         $t5, 0x0($s1)
    /* 5C644 8005BA44 8E4E0000 */  lw         $t6, 0x0($s2)
    /* 5C648 8005BA48 3C13800C */  lui        $s3, %hi(D_800BB578)
    /* 5C64C 8005BA4C 2673B578 */  addiu      $s3, $s3, %lo(D_800BB578)
    /* 5C650 8005BA50 01AE0019 */  multu      $t5, $t6
    /* 5C654 8005BA54 AE620000 */  sw         $v0, 0x0($s3)
    /* 5C658 8005BA58 24050018 */  addiu      $a1, $zero, 0x18
    /* 5C65C 8005BA5C 00003025 */  or         $a2, $zero, $zero
    /* 5C660 8005BA60 00002012 */  mflo       $a0
    /* 5C664 8005BA64 00047843 */  sra        $t7, $a0, 1
    /* 5C668 8005BA68 0C005AAA */  jal        mmAlloc
    /* 5C66C 8005BA6C 01E02025 */   or        $a0, $t7, $zero
    /* 5C670 8005BA70 8E380000 */  lw         $t8, 0x0($s1)
    /* 5C674 8005BA74 8E590000 */  lw         $t9, 0x0($s2)
    /* 5C678 8005BA78 AE620004 */  sw         $v0, 0x4($s3)
    /* 5C67C 8005BA7C 24050018 */  addiu      $a1, $zero, 0x18
    /* 5C680 8005BA80 03190019 */  multu      $t8, $t9
    /* 5C684 8005BA84 00003025 */  or         $a2, $zero, $zero
    /* 5C688 8005BA88 00002012 */  mflo       $a0
    /* 5C68C 8005BA8C 00044043 */  sra        $t0, $a0, 1
    /* 5C690 8005BA90 0C005AAA */  jal        mmAlloc
    /* 5C694 8005BA94 01002025 */   or        $a0, $t0, $zero
    /* 5C698 8005BA98 8E290000 */  lw         $t1, 0x0($s1)
    /* 5C69C 8005BA9C 8E4A0000 */  lw         $t2, 0x0($s2)
    /* 5C6A0 8005BAA0 AE620008 */  sw         $v0, 0x8($s3)
    /* 5C6A4 8005BAA4 24050018 */  addiu      $a1, $zero, 0x18
    /* 5C6A8 8005BAA8 012A0019 */  multu      $t1, $t2
    /* 5C6AC 8005BAAC 00003025 */  or         $a2, $zero, $zero
    /* 5C6B0 8005BAB0 00002012 */  mflo       $a0
    /* 5C6B4 8005BAB4 00045843 */  sra        $t3, $a0, 1
    /* 5C6B8 8005BAB8 0C005AAA */  jal        mmAlloc
    /* 5C6BC 8005BABC 01602025 */   or        $a0, $t3, $zero
    /* 5C6C0 8005BAC0 8E2C0000 */  lw         $t4, 0x0($s1)
    /* 5C6C4 8005BAC4 8E4D0000 */  lw         $t5, 0x0($s2)
    /* 5C6C8 8005BAC8 AE62000C */  sw         $v0, 0xC($s3)
    /* 5C6CC 8005BACC 8E040000 */  lw         $a0, 0x0($s0)
    /* 5C6D0 8005BAD0 018D0019 */  multu      $t4, $t5
    /* 5C6D4 8005BAD4 00002812 */  mflo       $a1
    /* 5C6D8 8005BAD8 00057040 */  sll        $t6, $a1, 1
    /* 5C6DC 8005BADC 0C01F3F8 */  jal        bzero
    /* 5C6E0 8005BAE0 01C02825 */   or        $a1, $t6, $zero
    /* 5C6E4 8005BAE4 8E2F0000 */  lw         $t7, 0x0($s1)
    /* 5C6E8 8005BAE8 8E580000 */  lw         $t8, 0x0($s2)
    /* 5C6EC 8005BAEC 8E040004 */  lw         $a0, 0x4($s0)
    /* 5C6F0 8005BAF0 01F80019 */  multu      $t7, $t8
    /* 5C6F4 8005BAF4 00002812 */  mflo       $a1
    /* 5C6F8 8005BAF8 0005C840 */  sll        $t9, $a1, 1
    /* 5C6FC 8005BAFC 0C01F3F8 */  jal        bzero
    /* 5C700 8005BB00 03202825 */   or        $a1, $t9, $zero
    /* 5C704 8005BB04 8E280000 */  lw         $t0, 0x0($s1)
    /* 5C708 8005BB08 8E490000 */  lw         $t1, 0x0($s2)
    /* 5C70C 8005BB0C 8E040008 */  lw         $a0, 0x8($s0)
    /* 5C710 8005BB10 01090019 */  multu      $t0, $t1
    /* 5C714 8005BB14 00002812 */  mflo       $a1
    /* 5C718 8005BB18 00055040 */  sll        $t2, $a1, 1
    /* 5C71C 8005BB1C 0C01F3F8 */  jal        bzero
    /* 5C720 8005BB20 01402825 */   or        $a1, $t2, $zero
    /* 5C724 8005BB24 8E2B0000 */  lw         $t3, 0x0($s1)
    /* 5C728 8005BB28 8E4C0000 */  lw         $t4, 0x0($s2)
    /* 5C72C 8005BB2C 8E04000C */  lw         $a0, 0xC($s0)
    /* 5C730 8005BB30 016C0019 */  multu      $t3, $t4
    /* 5C734 8005BB34 00002812 */  mflo       $a1
    /* 5C738 8005BB38 00056840 */  sll        $t5, $a1, 1
    /* 5C73C 8005BB3C 0C01F3F8 */  jal        bzero
    /* 5C740 8005BB40 01A02825 */   or        $a1, $t5, $zero
    /* 5C744 8005BB44 8E2E0000 */  lw         $t6, 0x0($s1)
    /* 5C748 8005BB48 8E4F0000 */  lw         $t7, 0x0($s2)
    /* 5C74C 8005BB4C 8E640000 */  lw         $a0, 0x0($s3)
    /* 5C750 8005BB50 01CF0019 */  multu      $t6, $t7
    /* 5C754 8005BB54 00002812 */  mflo       $a1
    /* 5C758 8005BB58 0005C043 */  sra        $t8, $a1, 1
    /* 5C75C 8005BB5C 0C01F3F8 */  jal        bzero
    /* 5C760 8005BB60 03002825 */   or        $a1, $t8, $zero
    /* 5C764 8005BB64 8E390000 */  lw         $t9, 0x0($s1)
    /* 5C768 8005BB68 8E480000 */  lw         $t0, 0x0($s2)
    /* 5C76C 8005BB6C 8E640004 */  lw         $a0, 0x4($s3)
    /* 5C770 8005BB70 03280019 */  multu      $t9, $t0
    /* 5C774 8005BB74 00002812 */  mflo       $a1
    /* 5C778 8005BB78 00054843 */  sra        $t1, $a1, 1
    /* 5C77C 8005BB7C 0C01F3F8 */  jal        bzero
    /* 5C780 8005BB80 01202825 */   or        $a1, $t1, $zero
    /* 5C784 8005BB84 8E2A0000 */  lw         $t2, 0x0($s1)
    /* 5C788 8005BB88 8E4B0000 */  lw         $t3, 0x0($s2)
    /* 5C78C 8005BB8C 8E640008 */  lw         $a0, 0x8($s3)
    /* 5C790 8005BB90 014B0019 */  multu      $t2, $t3
    /* 5C794 8005BB94 00002812 */  mflo       $a1
    /* 5C798 8005BB98 00056043 */  sra        $t4, $a1, 1
    /* 5C79C 8005BB9C 0C01F3F8 */  jal        bzero
    /* 5C7A0 8005BBA0 01802825 */   or        $a1, $t4, $zero
    /* 5C7A4 8005BBA4 8E2D0000 */  lw         $t5, 0x0($s1)
    /* 5C7A8 8005BBA8 8E4E0000 */  lw         $t6, 0x0($s2)
    /* 5C7AC 8005BBAC 8E64000C */  lw         $a0, 0xC($s3)
    /* 5C7B0 8005BBB0 01AE0019 */  multu      $t5, $t6
    /* 5C7B4 8005BBB4 00002812 */  mflo       $a1
    /* 5C7B8 8005BBB8 00057843 */  sra        $t7, $a1, 1
    /* 5C7BC 8005BBBC 0C01F3F8 */  jal        bzero
    /* 5C7C0 8005BBC0 01E02825 */   or        $a1, $t7, $zero
    /* 5C7C4 8005BBC4 0C016EFC */  jal        shadowPictureSwapBuffers
    /* 5C7C8 8005BBC8 00002025 */   or        $a0, $zero, $zero
    /* 5C7CC 8005BBCC 0C016EFC */  jal        shadowPictureSwapBuffers
    /* 5C7D0 8005BBD0 24040001 */   addiu     $a0, $zero, 0x1
    /* 5C7D4 8005BBD4 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 5C7D8 8005BBD8 8FB00014 */  lw         $s0, 0x14($sp)
    /* 5C7DC 8005BBDC 8FB10018 */  lw         $s1, 0x18($sp)
    /* 5C7E0 8005BBE0 8FB2001C */  lw         $s2, 0x1C($sp)
    /* 5C7E4 8005BBE4 8FB30020 */  lw         $s3, 0x20($sp)
    /* 5C7E8 8005BBE8 03E00008 */  jr         $ra
    /* 5C7EC 8005BBEC 27BD0028 */   addiu     $sp, $sp, 0x28
endlabel shadowPictureInit

/* switches a shadow picture to its other buffer */
glabel shadowPictureSwapBuffers
    /* 5C7F0 8005BBF0 3C0E8009 */  lui        $t6, %hi(D_80092E90)
    /* 5C7F4 8005BBF4 25CE2E90 */  addiu      $t6, $t6, %lo(D_80092E90)
    /* 5C7F8 8005BBF8 00041080 */  sll        $v0, $a0, 2
    /* 5C7FC 8005BBFC 004E1821 */  addu       $v1, $v0, $t6
    /* 5C800 8005BC00 8C6F0000 */  lw         $t7, 0x0($v1)
    /* 5C804 8005BC04 000450C0 */  sll        $t2, $a0, 3
    /* 5C808 8005BC08 3C0C800C */  lui        $t4, %hi(D_800BB540)
    /* 5C80C 8005BC0C 39F80001 */  xori       $t8, $t7, 0x1
    /* 5C810 8005BC10 00184080 */  sll        $t0, $t8, 2
    /* 5C814 8005BC14 010A5821 */  addu       $t3, $t0, $t2
    /* 5C818 8005BC18 AC780000 */  sw         $t8, 0x0($v1)
    /* 5C81C 8005BC1C 018B6021 */  addu       $t4, $t4, $t3
    /* 5C820 8005BC20 8D8CB540 */  lw         $t4, %lo(D_800BB540)($t4)
    /* 5C824 8005BC24 3C01800C */  lui        $at, %hi(D_800BB550)
    /* 5C828 8005BC28 00220821 */  addu       $at, $at, $v0
    /* 5C82C 8005BC2C AC2CB550 */  sw         $t4, %lo(D_800BB550)($at)
    /* 5C830 8005BC30 03E00008 */  jr         $ra
    /* 5C834 8005BC34 00000000 */   nop
endlabel shadowPictureSwapBuffers

/* size while a shadow picture is drawn; lets viGetSize answer for it */
glabel shadowPictureGetSize
    /* 5C838 8005BC38 10800004 */  beqz       $a0, .L8005BC4C
    /* 5C83C 8005BC3C 3C028009 */   lui       $v0, %hi(D_80092EA0)
    /* 5C840 8005BC40 3C0E8009 */  lui        $t6, %hi(D_80092E98)
    /* 5C844 8005BC44 8DCE2E98 */  lw         $t6, %lo(D_80092E98)($t6)
    /* 5C848 8005BC48 AC8E0000 */  sw         $t6, 0x0($a0)
  .L8005BC4C:
    /* 5C84C 8005BC4C 8C422EA0 */  lw         $v0, %lo(D_80092EA0)($v0)
    /* 5C850 8005BC50 03E00008 */  jr         $ra
    /* 5C854 8005BC54 00000000 */   nop
endlabel shadowPictureGetSize

/* Turns the picture just drawn into the shadow texture and swaps the buffers. */
glabel shadowPictureFinish
    /* 5C858 8005BC58 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 5C85C 8005BC5C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 5C860 8005BC60 AFA40018 */  sw         $a0, 0x18($sp)
    /* 5C864 8005BC64 00C03825 */  or         $a3, $a2, $zero
    /* 5C868 8005BC68 10A0000E */  beqz       $a1, .L8005BCA4
    /* 5C86C 8005BC6C 00071080 */   sll       $v0, $a3, 2
    /* 5C870 8005BC70 00071080 */  sll        $v0, $a3, 2
    /* 5C874 8005BC74 3C04800C */  lui        $a0, %hi(D_800BB550)
    /* 5C878 8005BC78 3C05800C */  lui        $a1, %hi(D_800BB558)
    /* 5C87C 8005BC7C 3C06800C */  lui        $a2, %hi(D_800BB570)
    /* 5C880 8005BC80 00C23021 */  addu       $a2, $a2, $v0
    /* 5C884 8005BC84 00A22821 */  addu       $a1, $a1, $v0
    /* 5C888 8005BC88 00822021 */  addu       $a0, $a0, $v0
    /* 5C88C 8005BC8C 8C84B550 */  lw         $a0, %lo(D_800BB550)($a0)
    /* 5C890 8005BC90 8CA5B558 */  lw         $a1, %lo(D_800BB558)($a1)
    /* 5C894 8005BC94 0C014B70 */  jal        shadowSoftenPicture
    /* 5C898 8005BC98 8CC6B570 */   lw        $a2, %lo(D_800BB570)($a2)
    /* 5C89C 8005BC9C 10000009 */  b          .L8005BCC4
    /* 5C8A0 8005BCA0 8FAE0018 */   lw        $t6, 0x18($sp)
  .L8005BCA4:
    /* 5C8A4 8005BCA4 3C04800C */  lui        $a0, %hi(D_800BB550)
    /* 5C8A8 8005BCA8 3C05800C */  lui        $a1, %hi(D_800BB558)
    /* 5C8AC 8005BCAC 00A22821 */  addu       $a1, $a1, $v0
    /* 5C8B0 8005BCB0 00822021 */  addu       $a0, $a0, $v0
    /* 5C8B4 8005BCB4 8C84B550 */  lw         $a0, %lo(D_800BB550)($a0)
    /* 5C8B8 8005BCB8 0C014A70 */  jal        shadowPackPicture
    /* 5C8BC 8005BCBC 8CA5B558 */   lw        $a1, %lo(D_800BB558)($a1)
    /* 5C8C0 8005BCC0 8FAE0018 */  lw         $t6, 0x18($sp)
  .L8005BCC4:
    /* 5C8C4 8005BCC4 8DC20064 */  lw         $v0, 0x64($t6)
    /* 5C8C8 8005BCC8 804F0041 */  lb         $t7, 0x41($v0)
    /* 5C8CC 8005BCCC 39F80001 */  xori       $t8, $t7, 0x1
    /* 5C8D0 8005BCD0 A0580041 */  sb         $t8, 0x41($v0)
    /* 5C8D4 8005BCD4 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 5C8D8 8005BCD8 03E00008 */  jr         $ra
    /* 5C8DC 8005BCDC 27BD0018 */   addiu     $sp, $sp, 0x18
endlabel shadowPictureFinish

/* Draws an object from the side of the light into a small picture. */
glabel shadowPictureDraw
    /* 5C8E0 8005BCE0 27BDFF30 */  addiu      $sp, $sp, -0xD0
    /* 5C8E4 8005BCE4 AFB10020 */  sw         $s1, 0x20($sp)
    /* 5C8E8 8005BCE8 AFB0001C */  sw         $s0, 0x1C($sp)
    /* 5C8EC 8005BCEC AFA500D4 */  sw         $a1, 0xD4($sp)
    /* 5C8F0 8005BCF0 00802825 */  or         $a1, $a0, $zero
    /* 5C8F4 8005BCF4 8FB000F0 */  lw         $s0, 0xF0($sp)
    /* 5C8F8 8005BCF8 00C08825 */  or         $s1, $a2, $zero
    /* 5C8FC 8005BCFC AFBF0024 */  sw         $ra, 0x24($sp)
    /* 5C900 8005BD00 AFA400D0 */  sw         $a0, 0xD0($sp)
    /* 5C904 8005BD04 AFA700DC */  sw         $a3, 0xDC($sp)
    /* 5C908 8005BD08 8FAE00DC */  lw         $t6, 0xDC($sp)
    /* 5C90C 8005BD0C 24180001 */  addiu      $t8, $zero, 0x1
    /* 5C910 8005BD10 3C018009 */  lui        $at, %hi(D_80092EA0)
    /* 5C914 8005BD14 8DCF0000 */  lw         $t7, 0x0($t6)
    /* 5C918 8005BD18 AC382EA0 */  sw         $t8, %lo(D_80092EA0)($at)
    /* 5C91C 8005BD1C 001010C0 */  sll        $v0, $s0, 3
    /* 5C920 8005BD20 AFAF0084 */  sw         $t7, 0x84($sp)
    /* 5C924 8005BD24 8CA90064 */  lw         $t1, 0x64($a1)
    /* 5C928 8005BD28 3C0E800C */  lui        $t6, %hi(D_800BB560)
    /* 5C92C 8005BD2C 3C01800C */  lui        $at, %hi(D_800BB558)
    /* 5C930 8005BD30 812A0041 */  lb         $t2, 0x41($t1)
    /* 5C934 8005BD34 00101880 */  sll        $v1, $s0, 2
    /* 5C938 8005BD38 00230821 */  addu       $at, $at, $v1
    /* 5C93C 8005BD3C 394B0001 */  xori       $t3, $t2, 0x1
    /* 5C940 8005BD40 000B6080 */  sll        $t4, $t3, 2
    /* 5C944 8005BD44 01826821 */  addu       $t5, $t4, $v0
    /* 5C948 8005BD48 01CD7021 */  addu       $t6, $t6, $t5
    /* 5C94C 8005BD4C 8DCEB560 */  lw         $t6, %lo(D_800BB560)($t6)
    /* 5C950 8005BD50 3C0B800C */  lui        $t3, %hi(D_800BB578)
    /* 5C954 8005BD54 24040001 */  addiu      $a0, $zero, 0x1
    /* 5C958 8005BD58 AC2EB558 */  sw         $t6, %lo(D_800BB558)($at)
    /* 5C95C 8005BD5C 8CAF0064 */  lw         $t7, 0x64($a1)
    /* 5C960 8005BD60 3C01800C */  lui        $at, %hi(D_800BB570)
    /* 5C964 8005BD64 00230821 */  addu       $at, $at, $v1
    /* 5C968 8005BD68 81F80041 */  lb         $t8, 0x41($t7)
    /* 5C96C 8005BD6C AFA500D0 */  sw         $a1, 0xD0($sp)
    /* 5C970 8005BD70 AFA30038 */  sw         $v1, 0x38($sp)
    /* 5C974 8005BD74 3B190001 */  xori       $t9, $t8, 0x1
    /* 5C978 8005BD78 00194880 */  sll        $t1, $t9, 2
    /* 5C97C 8005BD7C 01225021 */  addu       $t2, $t1, $v0
    /* 5C980 8005BD80 016A5821 */  addu       $t3, $t3, $t2
    /* 5C984 8005BD84 8D6BB578 */  lw         $t3, %lo(D_800BB578)($t3)
    /* 5C988 8005BD88 0C0006C6 */  jal        camSetActive
    /* 5C98C 8005BD8C AC2BB570 */   sw        $t3, %lo(D_800BB570)($at)
    /* 5C990 8005BD90 0C000E00 */  jal        camGetView
    /* 5C994 8005BD94 00000000 */   nop
    /* 5C998 8005BD98 0C0004FC */  jal        camGetFov
    /* 5C99C 8005BD9C 00408025 */   or        $s0, $v0, $zero
    /* 5C9A0 8005BDA0 3C01428C */  lui        $at, (0x428C0000 >> 16)
    /* 5C9A4 8005BDA4 44816000 */  mtc1       $at, $f12
    /* 5C9A8 8005BDA8 0C000500 */  jal        camSetFov
    /* 5C9AC 8005BDAC E7A00088 */   swc1      $f0, 0x88($sp)
    /* 5C9B0 8005BDB0 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 5C9B4 8005BDB4 44816000 */  mtc1       $at, $f12
    /* 5C9B8 8005BDB8 0C000548 */  jal        camSetAspect
    /* 5C9BC 8005BDBC 00000000 */   nop
    /* 5C9C0 8005BDC0 C604000C */  lwc1       $f4, 0xC($s0)
    /* 5C9C4 8005BDC4 8FAF00E8 */  lw         $t7, 0xE8($sp)
    /* 5C9C8 8005BDC8 E7A400C4 */  swc1       $f4, 0xC4($sp)
    /* 5C9CC 8005BDCC C6060010 */  lwc1       $f6, 0x10($s0)
    /* 5C9D0 8005BDD0 E7A600C0 */  swc1       $f6, 0xC0($sp)
    /* 5C9D4 8005BDD4 C6080014 */  lwc1       $f8, 0x14($s0)
    /* 5C9D8 8005BDD8 E7A800BC */  swc1       $f8, 0xBC($sp)
    /* 5C9DC 8005BDDC 860C0002 */  lh         $t4, 0x2($s0)
    /* 5C9E0 8005BDE0 AFAC00B0 */  sw         $t4, 0xB0($sp)
    /* 5C9E4 8005BDE4 860D0000 */  lh         $t5, 0x0($s0)
    /* 5C9E8 8005BDE8 AFAD00AC */  sw         $t5, 0xAC($sp)
    /* 5C9EC 8005BDEC 860E0004 */  lh         $t6, 0x4($s0)
    /* 5C9F0 8005BDF0 11E00071 */  beqz       $t7, .L8005BFB8
    /* 5C9F4 8005BDF4 AFAE00A8 */   sw        $t6, 0xA8($sp)
    /* 5C9F8 8005BDF8 0C0006C6 */  jal        camSetActive
    /* 5C9FC 8005BDFC 00002025 */   or        $a0, $zero, $zero
    /* 5CA00 8005BE00 0C000E00 */  jal        camGetView
    /* 5CA04 8005BE04 00000000 */   nop
    /* 5CA08 8005BE08 8FA300D0 */  lw         $v1, 0xD0($sp)
    /* 5CA0C 8005BE0C C44A0044 */  lwc1       $f10, 0x44($v0)
    /* 5CA10 8005BE10 C4460048 */  lwc1       $f6, 0x48($v0)
    /* 5CA14 8005BE14 C4640018 */  lwc1       $f4, 0x18($v1)
    /* 5CA18 8005BE18 C468001C */  lwc1       $f8, 0x1C($v1)
    /* 5CA1C 8005BE1C 46045001 */  sub.s      $f0, $f10, $f4
    /* 5CA20 8005BE20 C44A004C */  lwc1       $f10, 0x4C($v0)
    /* 5CA24 8005BE24 C4640020 */  lwc1       $f4, 0x20($v1)
    /* 5CA28 8005BE28 46083081 */  sub.s      $f2, $f6, $f8
    /* 5CA2C 8005BE2C 46000402 */  mul.s      $f16, $f0, $f0
    /* 5CA30 8005BE30 E7A00098 */  swc1       $f0, 0x98($sp)
    /* 5CA34 8005BE34 46045381 */  sub.s      $f14, $f10, $f4
    /* 5CA38 8005BE38 E7A2009C */  swc1       $f2, 0x9C($sp)
    /* 5CA3C 8005BE3C 460E7482 */  mul.s      $f18, $f14, $f14
    /* 5CA40 8005BE40 E7AE00A0 */  swc1       $f14, 0xA0($sp)
    /* 5CA44 8005BE44 E7B00034 */  swc1       $f16, 0x34($sp)
    /* 5CA48 8005BE48 46021182 */  mul.s      $f6, $f2, $f2
    /* 5CA4C 8005BE4C E7B20030 */  swc1       $f18, 0x30($sp)
    /* 5CA50 8005BE50 46068200 */  add.s      $f8, $f16, $f6
    /* 5CA54 8005BE54 0C01F3F4 */  jal        sqrtf
    /* 5CA58 8005BE58 46124300 */   add.s     $f12, $f8, $f18
    /* 5CA5C 8005BE5C 44805000 */  mtc1       $zero, $f10
    /* 5CA60 8005BE60 C7B00034 */  lwc1       $f16, 0x34($sp)
    /* 5CA64 8005BE64 C7B20030 */  lwc1       $f18, 0x30($sp)
    /* 5CA68 8005BE68 4600503C */  c.lt.s     $f10, $f0
    /* 5CA6C 8005BE6C 3C014170 */  lui        $at, (0x41700000 >> 16)
    /* 5CA70 8005BE70 45020011 */  bc1fl      .L8005BEB8
    /* 5CA74 8005BE74 C7AC0098 */   lwc1      $f12, 0x98($sp)
    /* 5CA78 8005BE78 44812000 */  mtc1       $at, $f4
    /* 5CA7C 8005BE7C C7AC0098 */  lwc1       $f12, 0x98($sp)
    /* 5CA80 8005BE80 C7A6009C */  lwc1       $f6, 0x9C($sp)
    /* 5CA84 8005BE84 46002083 */  div.s      $f2, $f4, $f0
    /* 5CA88 8005BE88 C7AE00A0 */  lwc1       $f14, 0xA0($sp)
    /* 5CA8C 8005BE8C 46026302 */  mul.s      $f12, $f12, $f2
    /* 5CA90 8005BE90 00000000 */  nop
    /* 5CA94 8005BE94 46023202 */  mul.s      $f8, $f6, $f2
    /* 5CA98 8005BE98 00000000 */  nop
    /* 5CA9C 8005BE9C 46027382 */  mul.s      $f14, $f14, $f2
    /* 5CAA0 8005BEA0 E7AC0098 */  swc1       $f12, 0x98($sp)
    /* 5CAA4 8005BEA4 460C6402 */  mul.s      $f16, $f12, $f12
    /* 5CAA8 8005BEA8 E7A8009C */  swc1       $f8, 0x9C($sp)
    /* 5CAAC 8005BEAC 460E7482 */  mul.s      $f18, $f14, $f14
    /* 5CAB0 8005BEB0 E7AE00A0 */  swc1       $f14, 0xA0($sp)
    /* 5CAB4 8005BEB4 C7AC0098 */  lwc1       $f12, 0x98($sp)
  .L8005BEB8:
    /* 5CAB8 8005BEB8 C7AE00A0 */  lwc1       $f14, 0xA0($sp)
    /* 5CABC 8005BEBC E7B00034 */  swc1       $f16, 0x34($sp)
    /* 5CAC0 8005BEC0 0C005838 */  jal        arctan2f
    /* 5CAC4 8005BEC4 E7B20030 */   swc1      $f18, 0x30($sp)
    /* 5CAC8 8005BEC8 C7B00034 */  lwc1       $f16, 0x34($sp)
    /* 5CACC 8005BECC C7B20030 */  lwc1       $f18, 0x30($sp)
    /* 5CAD0 8005BED0 34188000 */  ori        $t8, $zero, 0x8000
    /* 5CAD4 8005BED4 0302C823 */  subu       $t9, $t8, $v0
    /* 5CAD8 8005BED8 A6190000 */  sh         $t9, 0x0($s0)
    /* 5CADC 8005BEDC 0C01F3F4 */  jal        sqrtf
    /* 5CAE0 8005BEE0 46128300 */   add.s     $f12, $f16, $f18
    /* 5CAE4 8005BEE4 C7AC009C */  lwc1       $f12, 0x9C($sp)
    /* 5CAE8 8005BEE8 0C005838 */  jal        arctan2f
    /* 5CAEC 8005BEEC 46000386 */   mov.s     $f14, $f0
    /* 5CAF0 8005BEF0 A6020002 */  sh         $v0, 0x2($s0)
    /* 5CAF4 8005BEF4 86090002 */  lh         $t1, 0x2($s0)
    /* 5CAF8 8005BEF8 3C01420C */  lui        $at, (0x420C0000 >> 16)
    /* 5CAFC 8005BEFC 44816000 */  mtc1       $at, $f12
    /* 5CB00 8005BF00 44895000 */  mtc1       $t1, $f10
    /* 5CB04 8005BF04 3C014348 */  lui        $at, (0x43480000 >> 16)
    /* 5CB08 8005BF08 44813000 */  mtc1       $at, $f6
    /* 5CB0C 8005BF0C 46805120 */  cvt.s.w    $f4, $f10
    /* 5CB10 8005BF10 3C0142C8 */  lui        $at, (0x42C80000 >> 16)
    /* 5CB14 8005BF14 8FA200D0 */  lw         $v0, 0xD0($sp)
    /* 5CB18 8005BF18 46062003 */  div.s      $f0, $f4, $f6
    /* 5CB1C 8005BF1C 460C003C */  c.lt.s     $f0, $f12
    /* 5CB20 8005BF20 00000000 */  nop
    /* 5CB24 8005BF24 45020004 */  bc1fl      .L8005BF38
    /* 5CB28 8005BF28 44811000 */   mtc1      $at, $f2
    /* 5CB2C 8005BF2C 10000008 */  b          .L8005BF50
    /* 5CB30 8005BF30 46006006 */   mov.s     $f0, $f12
    /* 5CB34 8005BF34 44811000 */  mtc1       $at, $f2
  .L8005BF38:
    /* 5CB38 8005BF38 00000000 */  nop
    /* 5CB3C 8005BF3C 4600103C */  c.lt.s     $f2, $f0
    /* 5CB40 8005BF40 00000000 */  nop
    /* 5CB44 8005BF44 45020003 */  bc1fl      .L8005BF54
    /* 5CB48 8005BF48 A6000002 */   sh        $zero, 0x2($s0)
    /* 5CB4C 8005BF4C 46001006 */  mov.s      $f0, $f2
  .L8005BF50:
    /* 5CB50 8005BF50 A6000002 */  sh         $zero, 0x2($s0)
  .L8005BF54:
    /* 5CB54 8005BF54 C7AA0098 */  lwc1       $f10, 0x98($sp)
    /* 5CB58 8005BF58 C448000C */  lwc1       $f8, 0xC($v0)
    /* 5CB5C 8005BF5C 24040001 */  addiu      $a0, $zero, 0x1
    /* 5CB60 8005BF60 460A4100 */  add.s      $f4, $f8, $f10
    /* 5CB64 8005BF64 E604000C */  swc1       $f4, 0xC($s0)
    /* 5CB68 8005BF68 C7A800EC */  lwc1       $f8, 0xEC($sp)
    /* 5CB6C 8005BF6C C4460010 */  lwc1       $f6, 0x10($v0)
    /* 5CB70 8005BF70 46083280 */  add.s      $f10, $f6, $f8
    /* 5CB74 8005BF74 E60A0010 */  swc1       $f10, 0x10($s0)
    /* 5CB78 8005BF78 C7A600A0 */  lwc1       $f6, 0xA0($sp)
    /* 5CB7C 8005BF7C C4440014 */  lwc1       $f4, 0x14($v0)
    /* 5CB80 8005BF80 46062200 */  add.s      $f8, $f4, $f6
    /* 5CB84 8005BF84 E6080014 */  swc1       $f8, 0x14($s0)
    /* 5CB88 8005BF88 0C0006C6 */  jal        camSetActive
    /* 5CB8C 8005BF8C E7A000B4 */   swc1      $f0, 0xB4($sp)
    /* 5CB90 8005BF90 C7A000B4 */  lwc1       $f0, 0xB4($sp)
    /* 5CB94 8005BF94 3C01C19C */  lui        $at, (0xC19C0000 >> 16)
    /* 5CB98 8005BF98 44816000 */  mtc1       $at, $f12
    /* 5CB9C 8005BF9C 3C01419C */  lui        $at, (0x419C0000 >> 16)
    /* 5CBA0 8005BFA0 44817000 */  mtc1       $at, $f14
    /* 5CBA4 8005BFA4 44070000 */  mfc1       $a3, $f0
    /* 5CBA8 8005BFA8 0C000530 */  jal        camSetOrtho
    /* 5CBAC 8005BFAC 24060000 */   addiu     $a2, $zero, 0x0
    /* 5CBB0 8005BFB0 10000083 */  b          .L8005C1C0
    /* 5CBB4 8005BFB4 8FAA00D0 */   lw        $t2, 0xD0($sp)
  .L8005BFB8:
    /* 5CBB8 8005BFB8 A6000002 */  sh         $zero, 0x2($s0)
    /* 5CBBC 8005BFBC 8FAA00D0 */  lw         $t2, 0xD0($sp)
    /* 5CBC0 8005BFC0 8D420064 */  lw         $v0, 0x64($t2)
    /* 5CBC4 8005BFC4 C4400014 */  lwc1       $f0, 0x14($v0)
    /* 5CBC8 8005BFC8 E7A00098 */  swc1       $f0, 0x98($sp)
    /* 5CBCC 8005BFCC C4420018 */  lwc1       $f2, 0x18($v0)
    /* 5CBD0 8005BFD0 46000487 */  neg.s      $f18, $f0
    /* 5CBD4 8005BFD4 E7A2009C */  swc1       $f2, 0x9C($sp)
    /* 5CBD8 8005BFD8 C450001C */  lwc1       $f16, 0x1C($v0)
    /* 5CBDC 8005BFDC 46001287 */  neg.s      $f10, $f2
    /* 5CBE0 8005BFE0 E7B2008C */  swc1       $f18, 0x8C($sp)
    /* 5CBE4 8005BFE4 46008387 */  neg.s      $f14, $f16
    /* 5CBE8 8005BFE8 E7AA0090 */  swc1       $f10, 0x90($sp)
    /* 5CBEC 8005BFEC E7AE0094 */  swc1       $f14, 0x94($sp)
    /* 5CBF0 8005BFF0 46009307 */  neg.s      $f12, $f18
    /* 5CBF4 8005BFF4 0C005838 */  jal        arctan2f
    /* 5CBF8 8005BFF8 E7B000A0 */   swc1      $f16, 0xA0($sp)
    /* 5CBFC 8005BFFC C7B2008C */  lwc1       $f18, 0x8C($sp)
    /* 5CC00 8005C000 C7AE0094 */  lwc1       $f14, 0x94($sp)
    /* 5CC04 8005C004 3C018009 */  lui        $at, %hi(D_80092EAC)
    /* 5CC08 8005C008 46129482 */  mul.s      $f18, $f18, $f18
    /* 5CC0C 8005C00C AC222EAC */  sw         $v0, %lo(D_80092EAC)($at)
    /* 5CC10 8005C010 460E7382 */  mul.s      $f14, $f14, $f14
    /* 5CC14 8005C014 0C01F3F4 */  jal        sqrtf
    /* 5CC18 8005C018 460E9300 */   add.s     $f12, $f18, $f14
    /* 5CC1C 8005C01C 4600010D */  trunc.w.s  $f4, $f0
    /* 5CC20 8005C020 3C018009 */  lui        $at, %hi(D_80092EB0)
    /* 5CC24 8005C024 C7AE0090 */  lwc1       $f14, 0x90($sp)
    /* 5CC28 8005C028 44032000 */  mfc1       $v1, $f4
    /* 5CC2C 8005C02C 00000000 */  nop
    /* 5CC30 8005C030 44833000 */  mtc1       $v1, $f6
    /* 5CC34 8005C034 AC232EB0 */  sw         $v1, %lo(D_80092EB0)($at)
    /* 5CC38 8005C038 0C005838 */  jal        arctan2f
    /* 5CC3C 8005C03C 46803320 */   cvt.s.w   $f12, $f6
    /* 5CC40 8005C040 8FA400D0 */  lw         $a0, 0xD0($sp)
    /* 5CC44 8005C044 2443C038 */  addiu      $v1, $v0, -0x3FC8
    /* 5CC48 8005C048 A6030002 */  sh         $v1, 0x2($s0)
    /* 5CC4C 8005C04C 3C018009 */  lui        $at, %hi(D_80092EB0)
    /* 5CC50 8005C050 AC232EB0 */  sw         $v1, %lo(D_80092EB0)($at)
    /* 5CC54 8005C054 8C8C0064 */  lw         $t4, 0x64($a0)
    /* 5CC58 8005C058 3C098009 */  lui        $t1, %hi(D_80092EAC)
    /* 5CC5C 8005C05C 8D8D0030 */  lw         $t5, 0x30($t4)
    /* 5CC60 8005C060 31AE0200 */  andi       $t6, $t5, 0x200
    /* 5CC64 8005C064 11C00006 */  beqz       $t6, .L8005C080
    /* 5CC68 8005C068 00000000 */   nop
    /* 5CC6C 8005C06C 848F0000 */  lh         $t7, 0x0($a0)
    /* 5CC70 8005C070 3C180001 */  lui        $t8, (0x10000 >> 16)
    /* 5CC74 8005C074 030FC823 */  subu       $t9, $t8, $t7
    /* 5CC78 8005C078 10000003 */  b          .L8005C088
    /* 5CC7C 8005C07C A6190000 */   sh        $t9, 0x0($s0)
  .L8005C080:
    /* 5CC80 8005C080 8D292EAC */  lw         $t1, %lo(D_80092EAC)($t1)
    /* 5CC84 8005C084 A6090000 */  sh         $t1, 0x0($s0)
  .L8005C088:
    /* 5CC88 8005C088 C7A80098 */  lwc1       $f8, 0x98($sp)
    /* 5CC8C 8005C08C C7A0009C */  lwc1       $f0, 0x9C($sp)
    /* 5CC90 8005C090 46084282 */  mul.s      $f10, $f8, $f8
    /* 5CC94 8005C094 C7A800A0 */  lwc1       $f8, 0xA0($sp)
    /* 5CC98 8005C098 46000102 */  mul.s      $f4, $f0, $f0
    /* 5CC9C 8005C09C 46045180 */  add.s      $f6, $f10, $f4
    /* 5CCA0 8005C0A0 46084282 */  mul.s      $f10, $f8, $f8
    /* 5CCA4 8005C0A4 0C01F3F4 */  jal        sqrtf
    /* 5CCA8 8005C0A8 460A3300 */   add.s     $f12, $f6, $f10
    /* 5CCAC 8005C0AC 44802000 */  mtc1       $zero, $f4
    /* 5CCB0 8005C0B0 3C01420C */  lui        $at, (0x420C0000 >> 16)
    /* 5CCB4 8005C0B4 3C074270 */  lui        $a3, (0x42700000 >> 16)
    /* 5CCB8 8005C0B8 4600203C */  c.lt.s     $f4, $f0
    /* 5CCBC 8005C0BC 3C06C1E8 */  lui        $a2, (0xC1E80000 >> 16)
    /* 5CCC0 8005C0C0 4502000F */  bc1fl      .L8005C100
    /* 5CCC4 8005C0C4 8FAA00D0 */   lw        $t2, 0xD0($sp)
    /* 5CCC8 8005C0C8 44816000 */  mtc1       $at, $f12
    /* 5CCCC 8005C0CC C7A80098 */  lwc1       $f8, 0x98($sp)
    /* 5CCD0 8005C0D0 C7AE009C */  lwc1       $f14, 0x9C($sp)
    /* 5CCD4 8005C0D4 46006083 */  div.s      $f2, $f12, $f0
    /* 5CCD8 8005C0D8 C7AA00A0 */  lwc1       $f10, 0xA0($sp)
    /* 5CCDC 8005C0DC 46024182 */  mul.s      $f6, $f8, $f2
    /* 5CCE0 8005C0E0 00000000 */  nop
    /* 5CCE4 8005C0E4 46027382 */  mul.s      $f14, $f14, $f2
    /* 5CCE8 8005C0E8 00000000 */  nop
    /* 5CCEC 8005C0EC 46025102 */  mul.s      $f4, $f10, $f2
    /* 5CCF0 8005C0F0 E7A60098 */  swc1       $f6, 0x98($sp)
    /* 5CCF4 8005C0F4 E7AE009C */  swc1       $f14, 0x9C($sp)
    /* 5CCF8 8005C0F8 E7A400A0 */  swc1       $f4, 0xA0($sp)
    /* 5CCFC 8005C0FC 8FAA00D0 */  lw         $t2, 0xD0($sp)
  .L8005C100:
    /* 5CD00 8005C100 C7AE009C */  lwc1       $f14, 0x9C($sp)
    /* 5CD04 8005C104 3C0141A0 */  lui        $at, (0x41A00000 >> 16)
    /* 5CD08 8005C108 8D4B0064 */  lw         $t3, 0x64($t2)
    /* 5CD0C 8005C10C 8D6C0030 */  lw         $t4, 0x30($t3)
    /* 5CD10 8005C110 318D0800 */  andi       $t5, $t4, 0x800
    /* 5CD14 8005C114 51A00006 */  beql       $t5, $zero, .L8005C130
    /* 5CD18 8005C118 44813000 */   mtc1      $at, $f6
    /* 5CD1C 8005C11C 3C014348 */  lui        $at, (0x43480000 >> 16)
    /* 5CD20 8005C120 44814000 */  mtc1       $at, $f8
    /* 5CD24 8005C124 10000004 */  b          .L8005C138
    /* 5CD28 8005C128 46087380 */   add.s     $f14, $f14, $f8
    /* 5CD2C 8005C12C 44813000 */  mtc1       $at, $f6
  .L8005C130:
    /* 5CD30 8005C130 00000000 */  nop
    /* 5CD34 8005C134 46067380 */  add.s      $f14, $f14, $f6
  .L8005C138:
    /* 5CD38 8005C138 AE000040 */  sw         $zero, 0x40($s0)
    /* 5CD3C 8005C13C 8FAE00D0 */  lw         $t6, 0xD0($sp)
    /* 5CD40 8005C140 C7A40098 */  lwc1       $f4, 0x98($sp)
    /* 5CD44 8005C144 2401018F */  addiu      $at, $zero, 0x18F
    /* 5CD48 8005C148 C5CA000C */  lwc1       $f10, 0xC($t6)
    /* 5CD4C 8005C14C 46045200 */  add.s      $f8, $f10, $f4
    /* 5CD50 8005C150 E608000C */  swc1       $f8, 0xC($s0)
    /* 5CD54 8005C154 8FB800D0 */  lw         $t8, 0xD0($sp)
    /* 5CD58 8005C158 C7060010 */  lwc1       $f6, 0x10($t8)
    /* 5CD5C 8005C15C 460E3280 */  add.s      $f10, $f6, $f14
    /* 5CD60 8005C160 E60A0010 */  swc1       $f10, 0x10($s0)
    /* 5CD64 8005C164 8FAF00D0 */  lw         $t7, 0xD0($sp)
    /* 5CD68 8005C168 C7A800A0 */  lwc1       $f8, 0xA0($sp)
    /* 5CD6C 8005C16C C5E40014 */  lwc1       $f4, 0x14($t7)
    /* 5CD70 8005C170 46082180 */  add.s      $f6, $f4, $f8
    /* 5CD74 8005C174 E6060014 */  swc1       $f6, 0x14($s0)
    /* 5CD78 8005C178 8FB900D0 */  lw         $t9, 0xD0($sp)
    /* 5CD7C 8005C17C 87290046 */  lh         $t1, 0x46($t9)
    /* 5CD80 8005C180 15210008 */  bne        $t1, $at, .L8005C1A4
    /* 5CD84 8005C184 3C01C25C */   lui       $at, (0xC25C0000 >> 16)
    /* 5CD88 8005C188 44816000 */  mtc1       $at, $f12
    /* 5CD8C 8005C18C 3C01425C */  lui        $at, (0x425C0000 >> 16)
    /* 5CD90 8005C190 44817000 */  mtc1       $at, $f14
    /* 5CD94 8005C194 0C000530 */  jal        camSetOrtho
    /* 5CD98 8005C198 3C06C248 */   lui       $a2, (0xC2480000 >> 16)
    /* 5CD9C 8005C19C 10000008 */  b          .L8005C1C0
    /* 5CDA0 8005C1A0 8FAA00D0 */   lw        $t2, 0xD0($sp)
  .L8005C1A4:
    /* 5CDA4 8005C1A4 3C01C1D0 */  lui        $at, (0xC1D00000 >> 16)
    /* 5CDA8 8005C1A8 44816000 */  mtc1       $at, $f12
    /* 5CDAC 8005C1AC 3C0141D0 */  lui        $at, (0x41D00000 >> 16)
    /* 5CDB0 8005C1B0 44817000 */  mtc1       $at, $f14
    /* 5CDB4 8005C1B4 0C000530 */  jal        camSetOrtho
    /* 5CDB8 8005C1B8 3C0741B8 */   lui       $a3, (0x41B80000 >> 16)
    /* 5CDBC 8005C1BC 8FAA00D0 */  lw         $t2, 0xD0($sp)
  .L8005C1C0:
    /* 5CDC0 8005C1C0 8D4B0030 */  lw         $t3, 0x30($t2)
    /* 5CDC4 8005C1C4 1160000A */  beqz       $t3, .L8005C1F0
    /* 5CDC8 8005C1C8 3C018009 */   lui       $at, %hi(D_80092A70)
    /* 5CDCC 8005C1CC C4242A70 */  lwc1       $f4, %lo(D_80092A70)($at)
    /* 5CDD0 8005C1D0 C60A000C */  lwc1       $f10, 0xC($s0)
    /* 5CDD4 8005C1D4 3C018009 */  lui        $at, %hi(D_80092A74)
    /* 5CDD8 8005C1D8 C6060014 */  lwc1       $f6, 0x14($s0)
    /* 5CDDC 8005C1DC 46045200 */  add.s      $f8, $f10, $f4
    /* 5CDE0 8005C1E0 E608000C */  swc1       $f8, 0xC($s0)
    /* 5CDE4 8005C1E4 C42A2A74 */  lwc1       $f10, %lo(D_80092A74)($at)
    /* 5CDE8 8005C1E8 460A3100 */  add.s      $f4, $f6, $f10
    /* 5CDEC 8005C1EC E6040014 */  swc1       $f4, 0x14($s0)
  .L8005C1F0:
    /* 5CDF0 8005C1F0 0C0004F8 */  jal        camShakeOffsetIsOn
    /* 5CDF4 8005C1F4 00000000 */   nop
    /* 5CDF8 8005C1F8 10400003 */  beqz       $v0, .L8005C208
    /* 5CDFC 8005C1FC AFA200A4 */   sw        $v0, 0xA4($sp)
    /* 5CE00 8005C200 0C0004F4 */  jal        camDisableShakeOffset
    /* 5CE04 8005C204 00000000 */   nop
  .L8005C208:
    /* 5CE08 8005C208 02202025 */  or         $a0, $s1, $zero
    /* 5CE0C 8005C20C 0C000868 */  jal        camApply
    /* 5CE10 8005C210 27A50084 */   addiu     $a1, $sp, 0x84
    /* 5CE14 8005C214 8FAC00A4 */  lw         $t4, 0xA4($sp)
    /* 5CE18 8005C218 51800004 */  beql       $t4, $zero, .L8005C22C
    /* 5CE1C 8005C21C 3C014080 */   lui       $at, (0x40800000 >> 16)
    /* 5CE20 8005C220 0C0004EF */  jal        camEnableShakeOffset
    /* 5CE24 8005C224 00000000 */   nop
    /* 5CE28 8005C228 3C014080 */  lui        $at, (0x40800000 >> 16)
  .L8005C22C:
    /* 5CE2C 8005C22C 44810000 */  mtc1       $at, $f0
    /* 5CE30 8005C230 02202025 */  or         $a0, $s1, $zero
    /* 5CE34 8005C234 8E220000 */  lw         $v0, 0x0($s1)
    /* 5CE38 8005C238 3C0EED00 */  lui        $t6, (0xED000000 >> 16)
    /* 5CE3C 8005C23C 3C188009 */  lui        $t8, %hi(D_80092E98)
    /* 5CE40 8005C240 244D0008 */  addiu      $t5, $v0, 0x8
    /* 5CE44 8005C244 AE2D0000 */  sw         $t5, 0x0($s1)
    /* 5CE48 8005C248 AC4E0000 */  sw         $t6, 0x0($v0)
    /* 5CE4C 8005C24C 8F182E98 */  lw         $t8, %lo(D_80092E98)($t8)
    /* 5CE50 8005C250 3C0B8009 */  lui        $t3, %hi(D_80092E9C)
    /* 5CE54 8005C254 8D6B2E9C */  lw         $t3, %lo(D_80092E9C)($t3)
    /* 5CE58 8005C258 44984000 */  mtc1       $t8, $f8
    /* 5CE5C 8005C25C 24050001 */  addiu      $a1, $zero, 0x1
    /* 5CE60 8005C260 468041A0 */  cvt.s.w    $f6, $f8
    /* 5CE64 8005C264 448B4000 */  mtc1       $t3, $f8
    /* 5CE68 8005C268 46003282 */  mul.s      $f10, $f6, $f0
    /* 5CE6C 8005C26C 468041A0 */  cvt.s.w    $f6, $f8
    /* 5CE70 8005C270 4600510D */  trunc.w.s  $f4, $f10
    /* 5CE74 8005C274 46003282 */  mul.s      $f10, $f6, $f0
    /* 5CE78 8005C278 44192000 */  mfc1       $t9, $f4
    /* 5CE7C 8005C27C 00000000 */  nop
    /* 5CE80 8005C280 33290FFF */  andi       $t1, $t9, 0xFFF
    /* 5CE84 8005C284 4600510D */  trunc.w.s  $f4, $f10
    /* 5CE88 8005C288 00095300 */  sll        $t2, $t1, 12
    /* 5CE8C 8005C28C 440D2000 */  mfc1       $t5, $f4
    /* 5CE90 8005C290 00000000 */  nop
    /* 5CE94 8005C294 31AE0FFF */  andi       $t6, $t5, 0xFFF
    /* 5CE98 8005C298 014EC025 */  or         $t8, $t2, $t6
    /* 5CE9C 8005C29C AC580004 */  sw         $t8, 0x4($v0)
    /* 5CEA0 8005C2A0 8FAF0038 */  lw         $t7, 0x38($sp)
    /* 5CEA4 8005C2A4 3C19800C */  lui        $t9, %hi(D_800BB550)
    /* 5CEA8 8005C2A8 2739B550 */  addiu      $t9, $t9, %lo(D_800BB550)
    /* 5CEAC 8005C2AC 01F93821 */  addu       $a3, $t7, $t9
    /* 5CEB0 8005C2B0 8CE60000 */  lw         $a2, 0x0($a3)
    /* 5CEB4 8005C2B4 0C00F314 */  jal        dlSetSegment
    /* 5CEB8 8005C2B8 AFA70034 */   sw        $a3, 0x34($sp)
    /* 5CEBC 8005C2BC 8FA70034 */  lw         $a3, 0x34($sp)
    /* 5CEC0 8005C2C0 02202025 */  or         $a0, $s1, $zero
    /* 5CEC4 8005C2C4 24050004 */  addiu      $a1, $zero, 0x4
    /* 5CEC8 8005C2C8 8CE60000 */  lw         $a2, 0x0($a3)
    /* 5CECC 8005C2CC 0C00F314 */  jal        dlSetSegment
    /* 5CED0 8005C2D0 24C6FD80 */   addiu     $a2, $a2, -0x280
    /* 5CED4 8005C2D4 8E220000 */  lw         $v0, 0x0($s1)
    /* 5CED8 8005C2D8 3C09EF30 */  lui        $t1, (0xEF302C00 >> 16)
    /* 5CEDC 8005C2DC 3C0B0F0A */  lui        $t3, (0xF0A4000 >> 16)
    /* 5CEE0 8005C2E0 356B4000 */  ori        $t3, $t3, (0xF0A4000 & 0xFFFF)
    /* 5CEE4 8005C2E4 35292C00 */  ori        $t1, $t1, (0xEF302C00 & 0xFFFF)
    /* 5CEE8 8005C2E8 AC490000 */  sw         $t1, 0x0($v0)
    /* 5CEEC 8005C2EC AC4B0004 */  sw         $t3, 0x4($v0)
    /* 5CEF0 8005C2F0 0C010446 */  jal        dlSetOtherMode
    /* 5CEF4 8005C2F4 02202025 */   or        $a0, $s1, $zero
    /* 5CEF8 8005C2F8 24070003 */  addiu      $a3, $zero, 0x3
    /* 5CEFC 8005C2FC 3408FFFD */  ori        $t0, $zero, 0xFFFD
    /* 5CF00 8005C300 8E220000 */  lw         $v0, 0x0($s1)
    /* 5CF04 8005C304 3C0DDB04 */  lui        $t5, (0xDB040004 >> 16)
    /* 5CF08 8005C308 35AD0004 */  ori        $t5, $t5, (0xDB040004 & 0xFFFF)
    /* 5CF0C 8005C30C 244C0008 */  addiu      $t4, $v0, 0x8
    /* 5CF10 8005C310 AE2C0000 */  sw         $t4, 0x0($s1)
    /* 5CF14 8005C314 AC470004 */  sw         $a3, 0x4($v0)
    /* 5CF18 8005C318 AC4D0000 */  sw         $t5, 0x0($v0)
    /* 5CF1C 8005C31C 8E220000 */  lw         $v0, 0x0($s1)
    /* 5CF20 8005C320 3C0EDB04 */  lui        $t6, (0xDB04000C >> 16)
    /* 5CF24 8005C324 35CE000C */  ori        $t6, $t6, (0xDB04000C & 0xFFFF)
    /* 5CF28 8005C328 244A0008 */  addiu      $t2, $v0, 0x8
    /* 5CF2C 8005C32C AE2A0000 */  sw         $t2, 0x0($s1)
    /* 5CF30 8005C330 AC470004 */  sw         $a3, 0x4($v0)
    /* 5CF34 8005C334 AC4E0000 */  sw         $t6, 0x0($v0)
    /* 5CF38 8005C338 8E220000 */  lw         $v0, 0x0($s1)
    /* 5CF3C 8005C33C 3C0FDB04 */  lui        $t7, (0xDB040014 >> 16)
    /* 5CF40 8005C340 35EF0014 */  ori        $t7, $t7, (0xDB040014 & 0xFFFF)
    /* 5CF44 8005C344 24580008 */  addiu      $t8, $v0, 0x8
    /* 5CF48 8005C348 AE380000 */  sw         $t8, 0x0($s1)
    /* 5CF4C 8005C34C AC480004 */  sw         $t0, 0x4($v0)
    /* 5CF50 8005C350 AC4F0000 */  sw         $t7, 0x0($v0)
    /* 5CF54 8005C354 8E220000 */  lw         $v0, 0x0($s1)
    /* 5CF58 8005C358 3C09DB04 */  lui        $t1, (0xDB04001C >> 16)
    /* 5CF5C 8005C35C 3529001C */  ori        $t1, $t1, (0xDB04001C & 0xFFFF)
    /* 5CF60 8005C360 24590008 */  addiu      $t9, $v0, 0x8
    /* 5CF64 8005C364 AE390000 */  sw         $t9, 0x0($s1)
    /* 5CF68 8005C368 AC480004 */  sw         $t0, 0x4($v0)
    /* 5CF6C 8005C36C AC490000 */  sw         $t1, 0x0($v0)
    /* 5CF70 8005C370 8FAB00E8 */  lw         $t3, 0xE8($sp)
    /* 5CF74 8005C374 1160001D */  beqz       $t3, .L8005C3EC
    /* 5CF78 8005C378 3C038009 */   lui       $v1, %hi(D_80092A90)
    /* 5CF7C 8005C37C 8C632A90 */  lw         $v1, %lo(D_80092A90)($v1)
    /* 5CF80 8005C380 02202025 */  or         $a0, $s1, $zero
    /* 5CF84 8005C384 906C0028 */  lbu        $t4, 0x28($v1)
    /* 5CF88 8005C388 51800009 */  beql       $t4, $zero, .L8005C3B0
    /* 5CF8C 8005C38C 8E220000 */   lw        $v0, 0x0($s1)
    /* 5CF90 8005C390 A0600028 */  sb         $zero, 0x28($v1)
    /* 5CF94 8005C394 8E220000 */  lw         $v0, 0x0($s1)
    /* 5CF98 8005C398 3C0AE700 */  lui        $t2, (0xE7000000 >> 16)
    /* 5CF9C 8005C39C 244D0008 */  addiu      $t5, $v0, 0x8
    /* 5CFA0 8005C3A0 AE2D0000 */  sw         $t5, 0x0($s1)
    /* 5CFA4 8005C3A4 AC400004 */  sw         $zero, 0x4($v0)
    /* 5CFA8 8005C3A8 AC4A0000 */  sw         $t2, 0x0($v0)
    /* 5CFAC 8005C3AC 8E220000 */  lw         $v0, 0x0($s1)
  .L8005C3B0:
    /* 5CFB0 8005C3B0 3C188009 */  lui        $t8, %hi(D_80092E98)
    /* 5CFB4 8005C3B4 3C01FF10 */  lui        $at, (0xFF100000 >> 16)
    /* 5CFB8 8005C3B8 244E0008 */  addiu      $t6, $v0, 0x8
    /* 5CFBC 8005C3BC AE2E0000 */  sw         $t6, 0x0($s1)
    /* 5CFC0 8005C3C0 8F182E98 */  lw         $t8, %lo(D_80092E98)($t8)
    /* 5CFC4 8005C3C4 3C0B0100 */  lui        $t3, (0x1000000 >> 16)
    /* 5CFC8 8005C3C8 AC4B0004 */  sw         $t3, 0x4($v0)
    /* 5CFCC 8005C3CC 270FFFFF */  addiu      $t7, $t8, -0x1
    /* 5CFD0 8005C3D0 31F90FFF */  andi       $t9, $t7, 0xFFF
    /* 5CFD4 8005C3D4 03214825 */  or         $t1, $t9, $at
    /* 5CFD8 8005C3D8 AC490000 */  sw         $t1, 0x0($v0)
    /* 5CFDC 8005C3DC 0C0105CA */  jal        dlSetFillColour
    /* 5CFE0 8005C3E0 00002825 */   or        $a1, $zero, $zero
    /* 5CFE4 8005C3E4 10000023 */  b          .L8005C474
    /* 5CFE8 8005C3E8 8E220000 */   lw        $v0, 0x0($s1)
  .L8005C3EC:
    /* 5CFEC 8005C3EC 3C038009 */  lui        $v1, %hi(D_80092A90)
    /* 5CFF0 8005C3F0 8C632A90 */  lw         $v1, %lo(D_80092A90)($v1)
    /* 5CFF4 8005C3F4 02202025 */  or         $a0, $s1, $zero
    /* 5CFF8 8005C3F8 906C0028 */  lbu        $t4, 0x28($v1)
    /* 5CFFC 8005C3FC 51800009 */  beql       $t4, $zero, .L8005C424
    /* 5D000 8005C400 8E220000 */   lw        $v0, 0x0($s1)
    /* 5D004 8005C404 A0600028 */  sb         $zero, 0x28($v1)
    /* 5D008 8005C408 8E220000 */  lw         $v0, 0x0($s1)
    /* 5D00C 8005C40C 3C0AE700 */  lui        $t2, (0xE7000000 >> 16)
    /* 5D010 8005C410 244D0008 */  addiu      $t5, $v0, 0x8
    /* 5D014 8005C414 AE2D0000 */  sw         $t5, 0x0($s1)
    /* 5D018 8005C418 AC400004 */  sw         $zero, 0x4($v0)
    /* 5D01C 8005C41C AC4A0000 */  sw         $t2, 0x0($v0)
    /* 5D020 8005C420 8E220000 */  lw         $v0, 0x0($s1)
  .L8005C424:
    /* 5D024 8005C424 3C188009 */  lui        $t8, %hi(D_80092E98)
    /* 5D028 8005C428 3C01FF88 */  lui        $at, (0xFF880000 >> 16)
    /* 5D02C 8005C42C 244E0008 */  addiu      $t6, $v0, 0x8
    /* 5D030 8005C430 AE2E0000 */  sw         $t6, 0x0($s1)
    /* 5D034 8005C434 8F182E98 */  lw         $t8, %lo(D_80092E98)($t8)
    /* 5D038 8005C438 3C0B0100 */  lui        $t3, (0x1000000 >> 16)
    /* 5D03C 8005C43C AC4B0004 */  sw         $t3, 0x4($v0)
    /* 5D040 8005C440 270FFFFF */  addiu      $t7, $t8, -0x1
    /* 5D044 8005C444 31F90FFF */  andi       $t9, $t7, 0xFFF
    /* 5D048 8005C448 03214825 */  or         $t1, $t9, $at
    /* 5D04C 8005C44C AC490000 */  sw         $t1, 0x0($v0)
    /* 5D050 8005C450 0C0105CA */  jal        dlSetFillColour
    /* 5D054 8005C454 2405FFFF */   addiu     $a1, $zero, -0x1
    /* 5D058 8005C458 8E220000 */  lw         $v0, 0x0($s1)
    /* 5D05C 8005C45C 3C0DD700 */  lui        $t5, (0xD7000000 >> 16)
    /* 5D060 8005C460 244C0008 */  addiu      $t4, $v0, 0x8
    /* 5D064 8005C464 AE2C0000 */  sw         $t4, 0x0($s1)
    /* 5D068 8005C468 AC400004 */  sw         $zero, 0x4($v0)
    /* 5D06C 8005C46C AC4D0000 */  sw         $t5, 0x0($v0)
    /* 5D070 8005C470 8E220000 */  lw         $v0, 0x0($s1)
  .L8005C474:
    /* 5D074 8005C474 3C0E8009 */  lui        $t6, %hi(D_80092E98)
    /* 5D078 8005C478 3C0B8009 */  lui        $t3, %hi(D_80092E9C)
    /* 5D07C 8005C47C 244A0008 */  addiu      $t2, $v0, 0x8
    /* 5D080 8005C480 AE2A0000 */  sw         $t2, 0x0($s1)
    /* 5D084 8005C484 8DCE2E98 */  lw         $t6, %lo(D_80092E98)($t6)
    /* 5D088 8005C488 8D6B2E9C */  lw         $t3, %lo(D_80092E9C)($t3)
    /* 5D08C 8005C48C 3C01F600 */  lui        $at, (0xF6000000 >> 16)
    /* 5D090 8005C490 25D8FFFF */  addiu      $t8, $t6, -0x1
    /* 5D094 8005C494 330F03FF */  andi       $t7, $t8, 0x3FF
    /* 5D098 8005C498 256CFFFF */  addiu      $t4, $t3, -0x1
    /* 5D09C 8005C49C 318D03FF */  andi       $t5, $t4, 0x3FF
    /* 5D0A0 8005C4A0 000FCB80 */  sll        $t9, $t7, 14
    /* 5D0A4 8005C4A4 03214825 */  or         $t1, $t9, $at
    /* 5D0A8 8005C4A8 000D5080 */  sll        $t2, $t5, 2
    /* 5D0AC 8005C4AC 012A7025 */  or         $t6, $t1, $t2
    /* 5D0B0 8005C4B0 AC4E0000 */  sw         $t6, 0x0($v0)
    /* 5D0B4 8005C4B4 AC400004 */  sw         $zero, 0x4($v0)
    /* 5D0B8 8005C4B8 3C0F8009 */  lui        $t7, %hi(D_80092A90)
    /* 5D0BC 8005C4BC 8DEF2A90 */  lw         $t7, %lo(D_80092A90)($t7)
    /* 5D0C0 8005C4C0 24180001 */  addiu      $t8, $zero, 0x1
    /* 5D0C4 8005C4C4 A1F80028 */  sb         $t8, 0x28($t7)
    /* 5D0C8 8005C4C8 8FB900E8 */  lw         $t9, 0xE8($sp)
    /* 5D0CC 8005C4CC 5720001B */  bnel       $t9, $zero, .L8005C53C
    /* 5D0D0 8005C4D0 8FAE00E4 */   lw        $t6, 0xE4($sp)
    /* 5D0D4 8005C4D4 8E220000 */  lw         $v0, 0x0($s1)
    /* 5D0D8 8005C4D8 3C0BFCFF */  lui        $t3, (0xFCFFFFFF >> 16)
    /* 5D0DC 8005C4DC 3C0CFFFD */  lui        $t4, (0xFFFDF6FB >> 16)
    /* 5D0E0 8005C4E0 358CF6FB */  ori        $t4, $t4, (0xFFFDF6FB & 0xFFFF)
    /* 5D0E4 8005C4E4 356BFFFF */  ori        $t3, $t3, (0xFCFFFFFF & 0xFFFF)
    /* 5D0E8 8005C4E8 AC4B0000 */  sw         $t3, 0x0($v0)
    /* 5D0EC 8005C4EC AC4C0004 */  sw         $t4, 0x4($v0)
    /* 5D0F0 8005C4F0 0C010410 */  jal        dlSetCombine
    /* 5D0F4 8005C4F4 02202025 */   or        $a0, $s1, $zero
    /* 5D0F8 8005C4F8 8E220000 */  lw         $v0, 0x0($s1)
    /* 5D0FC 8005C4FC 3C0DEF00 */  lui        $t5, (0xEF002CF0 >> 16)
    /* 5D100 8005C500 3C090F0A */  lui        $t1, (0xF0A4000 >> 16)
    /* 5D104 8005C504 35294000 */  ori        $t1, $t1, (0xF0A4000 & 0xFFFF)
    /* 5D108 8005C508 35AD2CF0 */  ori        $t5, $t5, (0xEF002CF0 & 0xFFFF)
    /* 5D10C 8005C50C AC4D0000 */  sw         $t5, 0x0($v0)
    /* 5D110 8005C510 AC490004 */  sw         $t1, 0x4($v0)
    /* 5D114 8005C514 0C010446 */  jal        dlSetOtherMode
    /* 5D118 8005C518 02202025 */   or        $a0, $s1, $zero
    /* 5D11C 8005C51C 240A007D */  addiu      $t2, $zero, 0x7D
    /* 5D120 8005C520 AFAA0010 */  sw         $t2, 0x10($sp)
    /* 5D124 8005C524 02202025 */  or         $a0, $s1, $zero
    /* 5D128 8005C528 00002825 */  or         $a1, $zero, $zero
    /* 5D12C 8005C52C 00003025 */  or         $a2, $zero, $zero
    /* 5D130 8005C530 0C0104CA */  jal        dlSetPrimColour
    /* 5D134 8005C534 240700FF */   addiu     $a3, $zero, 0xFF
    /* 5D138 8005C538 8FAE00E4 */  lw         $t6, 0xE4($sp)
  .L8005C53C:
    /* 5D13C 8005C53C 8FB800E8 */  lw         $t8, 0xE8($sp)
    /* 5D140 8005C540 8FA400D0 */  lw         $a0, 0xD0($sp)
    /* 5D144 8005C544 02202825 */  or         $a1, $s1, $zero
    /* 5D148 8005C548 27A60084 */  addiu      $a2, $sp, 0x84
    /* 5D14C 8005C54C 8FA700E0 */  lw         $a3, 0xE0($sp)
    /* 5D150 8005C550 AFAE0010 */  sw         $t6, 0x10($sp)
    /* 5D154 8005C554 0C00D674 */  jal        objDrawModelAgain
    /* 5D158 8005C558 AFB80014 */   sw        $t8, 0x14($sp)
    /* 5D15C 8005C55C 8E220000 */  lw         $v0, 0x0($s1)
    /* 5D160 8005C560 3C19D700 */  lui        $t9, (0xD7001802 >> 16)
    /* 5D164 8005C564 37391802 */  ori        $t9, $t9, (0xD7001802 & 0xFFFF)
    /* 5D168 8005C568 244F0008 */  addiu      $t7, $v0, 0x8
    /* 5D16C 8005C56C AE2F0000 */  sw         $t7, 0x0($s1)
    /* 5D170 8005C570 240BFFFF */  addiu      $t3, $zero, -0x1
    /* 5D174 8005C574 AC4B0004 */  sw         $t3, 0x4($v0)
    /* 5D178 8005C578 AC590000 */  sw         $t9, 0x0($v0)
    /* 5D17C 8005C57C C7A800C4 */  lwc1       $f8, 0xC4($sp)
    /* 5D180 8005C580 3C018009 */  lui        $at, %hi(D_80092EA0)
    /* 5D184 8005C584 AC202EA0 */  sw         $zero, %lo(D_80092EA0)($at)
    /* 5D188 8005C588 E608000C */  swc1       $f8, 0xC($s0)
    /* 5D18C 8005C58C C7A600C0 */  lwc1       $f6, 0xC0($sp)
    /* 5D190 8005C590 E6060010 */  swc1       $f6, 0x10($s0)
    /* 5D194 8005C594 C7AA00BC */  lwc1       $f10, 0xBC($sp)
    /* 5D198 8005C598 E60A0014 */  swc1       $f10, 0x14($s0)
    /* 5D19C 8005C59C 8FAC00B0 */  lw         $t4, 0xB0($sp)
    /* 5D1A0 8005C5A0 A60C0002 */  sh         $t4, 0x2($s0)
    /* 5D1A4 8005C5A4 8FAD00AC */  lw         $t5, 0xAC($sp)
    /* 5D1A8 8005C5A8 A60D0000 */  sh         $t5, 0x0($s0)
    /* 5D1AC 8005C5AC 8FA900A8 */  lw         $t1, 0xA8($sp)
    /* 5D1B0 8005C5B0 0C010782 */  jal        trackIsHighRes
    /* 5D1B4 8005C5B4 A6090004 */   sh        $t1, 0x4($s0)
    /* 5D1B8 8005C5B8 10400016 */  beqz       $v0, .L8005C614
    /* 5D1BC 8005C5BC 00000000 */   nop
    /* 5D1C0 8005C5C0 0C0006C6 */  jal        camSetActive
    /* 5D1C4 8005C5C4 00002025 */   or        $a0, $zero, $zero
    /* 5D1C8 8005C5C8 0C000500 */  jal        camSetFov
    /* 5D1CC 8005C5CC C7AC0088 */   lwc1      $f12, 0x88($sp)
    /* 5D1D0 8005C5D0 0C01076F */  jal        trackIsWidescreen
    /* 5D1D4 8005C5D4 00000000 */   nop
    /* 5D1D8 8005C5D8 10400007 */  beqz       $v0, .L8005C5F8
    /* 5D1DC 8005C5DC 3C01800A */   lui       $at, %hi(D_8009ACB0)
    /* 5D1E0 8005C5E0 3C014010 */  lui        $at, (0x40100000 >> 16)
    /* 5D1E4 8005C5E4 44816000 */  mtc1       $at, $f12
    /* 5D1E8 8005C5E8 0C000548 */  jal        camSetAspect
    /* 5D1EC 8005C5EC 00000000 */   nop
    /* 5D1F0 8005C5F0 10000004 */  b          .L8005C604
    /* 5D1F4 8005C5F4 02202025 */   or        $a0, $s1, $zero
  .L8005C5F8:
    /* 5D1F8 8005C5F8 0C000548 */  jal        camSetAspect
    /* 5D1FC 8005C5FC C42CACB0 */   lwc1      $f12, %lo(D_8009ACB0)($at)
    /* 5D200 8005C600 02202025 */  or         $a0, $s1, $zero
  .L8005C604:
    /* 5D204 8005C604 0C000868 */  jal        camApply
    /* 5D208 8005C608 27A50084 */   addiu     $a1, $sp, 0x84
    /* 5D20C 8005C60C 1000001B */  b          .L8005C67C
    /* 5D210 8005C610 00000000 */   nop
  .L8005C614:
    /* 5D214 8005C614 0C01076F */  jal        trackIsWidescreen
    /* 5D218 8005C618 00000000 */   nop
    /* 5D21C 8005C61C 1040000D */  beqz       $v0, .L8005C654
    /* 5D220 8005C620 00000000 */   nop
    /* 5D224 8005C624 0C0006C6 */  jal        camSetActive
    /* 5D228 8005C628 00002025 */   or        $a0, $zero, $zero
    /* 5D22C 8005C62C 0C000500 */  jal        camSetFov
    /* 5D230 8005C630 C7AC0088 */   lwc1      $f12, 0x88($sp)
    /* 5D234 8005C634 3C01800A */  lui        $at, %hi(D_8009ACB4)
    /* 5D238 8005C638 0C000548 */  jal        camSetAspect
    /* 5D23C 8005C63C C42CACB4 */   lwc1      $f12, %lo(D_8009ACB4)($at)
    /* 5D240 8005C640 02202025 */  or         $a0, $s1, $zero
    /* 5D244 8005C644 0C000868 */  jal        camApply
    /* 5D248 8005C648 27A50084 */   addiu     $a1, $sp, 0x84
    /* 5D24C 8005C64C 1000000B */  b          .L8005C67C
    /* 5D250 8005C650 00000000 */   nop
  .L8005C654:
    /* 5D254 8005C654 0C0006C6 */  jal        camSetActive
    /* 5D258 8005C658 00002025 */   or        $a0, $zero, $zero
    /* 5D25C 8005C65C 0C000500 */  jal        camSetFov
    /* 5D260 8005C660 C7AC0088 */   lwc1      $f12, 0x88($sp)
    /* 5D264 8005C664 3C01800C */  lui        $at, %hi(D_800BCE30)
    /* 5D268 8005C668 0C000548 */  jal        camSetAspect
    /* 5D26C 8005C66C C42CCE30 */   lwc1      $f12, %lo(D_800BCE30)($at)
    /* 5D270 8005C670 02202025 */  or         $a0, $s1, $zero
    /* 5D274 8005C674 0C000868 */  jal        camApply
    /* 5D278 8005C678 27A50084 */   addiu     $a1, $sp, 0x84
  .L8005C67C:
    /* 5D27C 8005C67C 3C10800C */  lui        $s0, %hi(D_800BCCAC)
    /* 5D280 8005C680 2610CCAC */  addiu      $s0, $s0, %lo(D_800BCCAC)
    /* 5D284 8005C684 8E060000 */  lw         $a2, 0x0($s0)
    /* 5D288 8005C688 02202025 */  or         $a0, $s1, $zero
    /* 5D28C 8005C68C 0C00F314 */  jal        dlSetSegment
    /* 5D290 8005C690 24050001 */   addiu     $a1, $zero, 0x1
    /* 5D294 8005C694 8E060000 */  lw         $a2, 0x0($s0)
    /* 5D298 8005C698 02202025 */  or         $a0, $s1, $zero
    /* 5D29C 8005C69C 24050004 */  addiu      $a1, $zero, 0x4
    /* 5D2A0 8005C6A0 0C00F314 */  jal        dlSetSegment
    /* 5D2A4 8005C6A4 24C6FB00 */   addiu     $a2, $a2, -0x500
    /* 5D2A8 8005C6A8 3C038009 */  lui        $v1, %hi(D_80092A90)
    /* 5D2AC 8005C6AC 8C632A90 */  lw         $v1, %lo(D_80092A90)($v1)
    /* 5D2B0 8005C6B0 906A0028 */  lbu        $t2, 0x28($v1)
    /* 5D2B4 8005C6B4 51400009 */  beql       $t2, $zero, .L8005C6DC
    /* 5D2B8 8005C6B8 8E220000 */   lw        $v0, 0x0($s1)
    /* 5D2BC 8005C6BC A0600028 */  sb         $zero, 0x28($v1)
    /* 5D2C0 8005C6C0 8E220000 */  lw         $v0, 0x0($s1)
    /* 5D2C4 8005C6C4 3C18E700 */  lui        $t8, (0xE7000000 >> 16)
    /* 5D2C8 8005C6C8 244E0008 */  addiu      $t6, $v0, 0x8
    /* 5D2CC 8005C6CC AE2E0000 */  sw         $t6, 0x0($s1)
    /* 5D2D0 8005C6D0 AC400004 */  sw         $zero, 0x4($v0)
    /* 5D2D4 8005C6D4 AC580000 */  sw         $t8, 0x0($v0)
    /* 5D2D8 8005C6D8 8E220000 */  lw         $v0, 0x0($s1)
  .L8005C6DC:
    /* 5D2DC 8005C6DC 244F0008 */  addiu      $t7, $v0, 0x8
    /* 5D2E0 8005C6E0 AE2F0000 */  sw         $t7, 0x0($s1)
    /* 5D2E4 8005C6E4 0C0175B2 */  jal        viGetSize
    /* 5D2E8 8005C6E8 00408025 */   or        $s0, $v0, $zero
    /* 5D2EC 8005C6EC 244BFFFF */  addiu      $t3, $v0, -0x1
    /* 5D2F0 8005C6F0 316C0FFF */  andi       $t4, $t3, 0xFFF
    /* 5D2F4 8005C6F4 3C01FF10 */  lui        $at, (0xFF100000 >> 16)
    /* 5D2F8 8005C6F8 01816825 */  or         $t5, $t4, $at
    /* 5D2FC 8005C6FC 3C090100 */  lui        $t1, (0x1000000 >> 16)
    /* 5D300 8005C700 AE090004 */  sw         $t1, 0x4($s0)
    /* 5D304 8005C704 AE0D0000 */  sw         $t5, 0x0($s0)
    /* 5D308 8005C708 8FA400D0 */  lw         $a0, 0xD0($sp)
    /* 5D30C 8005C70C 8FA500E8 */  lw         $a1, 0xE8($sp)
    /* 5D310 8005C710 0C016F16 */  jal        shadowPictureFinish
    /* 5D314 8005C714 8FA600F0 */   lw        $a2, 0xF0($sp)
    /* 5D318 8005C718 0C016EFC */  jal        shadowPictureSwapBuffers
    /* 5D31C 8005C71C 8FA400F0 */   lw        $a0, 0xF0($sp)
    /* 5D320 8005C720 8FAA0084 */  lw         $t2, 0x84($sp)
    /* 5D324 8005C724 8FAE00DC */  lw         $t6, 0xDC($sp)
    /* 5D328 8005C728 ADCA0000 */  sw         $t2, 0x0($t6)
    /* 5D32C 8005C72C 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 5D330 8005C730 8FB0001C */  lw         $s0, 0x1C($sp)
    /* 5D334 8005C734 8FB10020 */  lw         $s1, 0x20($sp)
    /* 5D338 8005C738 03E00008 */  jr         $ra
    /* 5D33C 8005C73C 27BD00D0 */   addiu     $sp, $sp, 0xD0
endlabel shadowPictureDraw

/* the two buffers of a shadow picture by number and turn */
glabel shadowPictureGetBuffers
    /* 5D340 8005C740 00077040 */  sll        $t6, $a3, 1
    /* 5D344 8005C744 008E1021 */  addu       $v0, $a0, $t6
    /* 5D348 8005C748 00027880 */  sll        $t7, $v0, 2
    /* 5D34C 8005C74C 3C18800C */  lui        $t8, %hi(D_800BB560)
    /* 5D350 8005C750 030FC021 */  addu       $t8, $t8, $t7
    /* 5D354 8005C754 8F18B560 */  lw         $t8, %lo(D_800BB560)($t8)
    /* 5D358 8005C758 3C19800C */  lui        $t9, %hi(D_800BB578)
    /* 5D35C 8005C75C 032FC821 */  addu       $t9, $t9, $t7
    /* 5D360 8005C760 ACB80000 */  sw         $t8, 0x0($a1)
    /* 5D364 8005C764 8F39B578 */  lw         $t9, %lo(D_800BB578)($t9)
    /* 5D368 8005C768 ACD90000 */  sw         $t9, 0x0($a2)
    /* 5D36C 8005C76C 03E00008 */  jr         $ra
    /* 5D370 8005C770 00000000 */   nop
endlabel shadowPictureGetBuffers
    /* 5D374 8005C774 00000000 */  nop
    /* 5D378 8005C778 00000000 */  nop
    /* 5D37C 8005C77C 00000000 */  nop
