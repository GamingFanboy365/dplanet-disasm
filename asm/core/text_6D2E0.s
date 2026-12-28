.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* libultra audio: cents to pitch ratio (1.00057779). */
glabel alCents2Ratio
    /* 6D2E0 8006C6E0 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 6D2E4 8006C6E4 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 6D2E8 8006C6E8 44812000 */  mtc1       $at, $f4
    /* 6D2EC 8006C6EC 00000000 */  nop
    /* 6D2F0 8006C6F0 E7A40000 */  swc1       $f4, 0x0($sp)
    /* 6D2F4 8006C6F4 04800005 */  bltz       $a0, .L8006C70C
    /* 6D2F8 8006C6F8 00000000 */   nop
    /* 6D2FC 8006C6FC 3C01800A */  lui        $at, %hi(D_8009BA90)
    /* 6D300 8006C700 C426BA90 */  lwc1       $f6, %lo(D_8009BA90)($at)
    /* 6D304 8006C704 10000005 */  b          .L8006C71C
    /* 6D308 8006C708 E7A60004 */   swc1      $f6, 0x4($sp)
  .L8006C70C:
    /* 6D30C 8006C70C 3C01800A */  lui        $at, %hi(D_8009BA94)
    /* 6D310 8006C710 C428BA94 */  lwc1       $f8, %lo(D_8009BA94)($at)
    /* 6D314 8006C714 E7A80004 */  swc1       $f8, 0x4($sp)
    /* 6D318 8006C718 00042023 */  negu       $a0, $a0
  .L8006C71C:
    /* 6D31C 8006C71C 1080000E */  beqz       $a0, .L8006C758
    /* 6D320 8006C720 00000000 */   nop
  .L8006C724:
    /* 6D324 8006C724 308E0001 */  andi       $t6, $a0, 0x1
    /* 6D328 8006C728 11C00005 */  beqz       $t6, .L8006C740
    /* 6D32C 8006C72C 00000000 */   nop
    /* 6D330 8006C730 C7AA0000 */  lwc1       $f10, 0x0($sp)
    /* 6D334 8006C734 C7B00004 */  lwc1       $f16, 0x4($sp)
    /* 6D338 8006C738 46105482 */  mul.s      $f18, $f10, $f16
    /* 6D33C 8006C73C E7B20000 */  swc1       $f18, 0x0($sp)
  .L8006C740:
    /* 6D340 8006C740 C7A40004 */  lwc1       $f4, 0x4($sp)
    /* 6D344 8006C744 46042182 */  mul.s      $f6, $f4, $f4
    /* 6D348 8006C748 E7A60004 */  swc1       $f6, 0x4($sp)
    /* 6D34C 8006C74C 00042043 */  sra        $a0, $a0, 1
    /* 6D350 8006C750 1480FFF4 */  bnez       $a0, .L8006C724
    /* 6D354 8006C754 00000000 */   nop
  .L8006C758:
    /* 6D358 8006C758 10000003 */  b          .L8006C768
    /* 6D35C 8006C75C C7A00000 */   lwc1      $f0, 0x0($sp)
    /* 6D360 8006C760 10000001 */  b          .L8006C768
    /* 6D364 8006C764 00000000 */   nop
  .L8006C768:
    /* 6D368 8006C768 03E00008 */  jr         $ra
    /* 6D36C 8006C76C 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel alCents2Ratio

/* libultra audio: takes a player off the synthesizer. */
glabel n_alSynRemovePlayer
    /* 6D370 8006C770 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 6D374 8006C774 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 6D378 8006C778 AFA40028 */  sw         $a0, 0x28($sp)
    /* 6D37C 8006C77C AFA00020 */  sw         $zero, 0x20($sp)
    /* 6D380 8006C780 3C0E8009 */  lui        $t6, %hi(D_800938B4)
    /* 6D384 8006C784 8DCE38B4 */  lw         $t6, %lo(D_800938B4)($t6)
    /* 6D388 8006C788 8DCF0000 */  lw         $t7, 0x0($t6)
    /* 6D38C 8006C78C 11E00026 */  beqz       $t7, .L8006C828
    /* 6D390 8006C790 00000000 */   nop
    /* 6D394 8006C794 0C01FA50 */  jal        osSetIntMask
    /* 6D398 8006C798 24040001 */   addiu     $a0, $zero, 0x1
    /* 6D39C 8006C79C AFA2001C */  sw         $v0, 0x1C($sp)
    /* 6D3A0 8006C7A0 3C188009 */  lui        $t8, %hi(D_800938B4)
    /* 6D3A4 8006C7A4 8F1838B4 */  lw         $t8, %lo(D_800938B4)($t8)
    /* 6D3A8 8006C7A8 8F190000 */  lw         $t9, 0x0($t8)
    /* 6D3AC 8006C7AC 1320001C */  beqz       $t9, .L8006C820
    /* 6D3B0 8006C7B0 AFB90024 */   sw        $t9, 0x24($sp)
  .L8006C7B4:
    /* 6D3B4 8006C7B4 8FA80024 */  lw         $t0, 0x24($sp)
    /* 6D3B8 8006C7B8 8FA90028 */  lw         $t1, 0x28($sp)
    /* 6D3BC 8006C7BC 15090012 */  bne        $t0, $t1, .L8006C808
    /* 6D3C0 8006C7C0 00000000 */   nop
    /* 6D3C4 8006C7C4 8FAA0020 */  lw         $t2, 0x20($sp)
    /* 6D3C8 8006C7C8 11400006 */  beqz       $t2, .L8006C7E4
    /* 6D3CC 8006C7CC 00000000 */   nop
    /* 6D3D0 8006C7D0 8FAB0024 */  lw         $t3, 0x24($sp)
    /* 6D3D4 8006C7D4 8FAD0020 */  lw         $t5, 0x20($sp)
    /* 6D3D8 8006C7D8 8D6C0000 */  lw         $t4, 0x0($t3)
    /* 6D3DC 8006C7DC 10000006 */  b          .L8006C7F8
    /* 6D3E0 8006C7E0 ADAC0000 */   sw        $t4, 0x0($t5)
  .L8006C7E4:
    /* 6D3E4 8006C7E4 8FAE0024 */  lw         $t6, 0x24($sp)
    /* 6D3E8 8006C7E8 3C188009 */  lui        $t8, %hi(D_800938B4)
    /* 6D3EC 8006C7EC 8F1838B4 */  lw         $t8, %lo(D_800938B4)($t8)
    /* 6D3F0 8006C7F0 8DCF0000 */  lw         $t7, 0x0($t6)
    /* 6D3F4 8006C7F4 AF0F0000 */  sw         $t7, 0x0($t8)
  .L8006C7F8:
    /* 6D3F8 8006C7F8 8FB90028 */  lw         $t9, 0x28($sp)
    /* 6D3FC 8006C7FC AF200000 */  sw         $zero, 0x0($t9)
    /* 6D400 8006C800 10000007 */  b          .L8006C820
    /* 6D404 8006C804 00000000 */   nop
  .L8006C808:
    /* 6D408 8006C808 8FA80024 */  lw         $t0, 0x24($sp)
    /* 6D40C 8006C80C AFA80020 */  sw         $t0, 0x20($sp)
    /* 6D410 8006C810 8FA90024 */  lw         $t1, 0x24($sp)
    /* 6D414 8006C814 8D2A0000 */  lw         $t2, 0x0($t1)
    /* 6D418 8006C818 1540FFE6 */  bnez       $t2, .L8006C7B4
    /* 6D41C 8006C81C AFAA0024 */   sw        $t2, 0x24($sp)
  .L8006C820:
    /* 6D420 8006C820 0C01FA50 */  jal        osSetIntMask
    /* 6D424 8006C824 8FA4001C */   lw        $a0, 0x1C($sp)
  .L8006C828:
    /* 6D428 8006C828 10000001 */  b          .L8006C830
    /* 6D42C 8006C82C 00000000 */   nop
  .L8006C830:
    /* 6D430 8006C830 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 6D434 8006C834 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 6D438 8006C838 03E00008 */  jr         $ra
    /* 6D43C 8006C83C 00000000 */   nop
endlabel n_alSynRemovePlayer

/* libultra audio: goes through a voice's parameter list and mixes it. */
glabel n_alEnvmixerPull
    /* 6D440 8006C840 27BDFFA8 */  addiu      $sp, $sp, -0x58
    /* 6D444 8006C844 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 6D448 8006C848 AFA40058 */  sw         $a0, 0x58($sp)
    /* 6D44C 8006C84C AFA5005C */  sw         $a1, 0x5C($sp)
    /* 6D450 8006C850 AFA60060 */  sw         $a2, 0x60($sp)
    /* 6D454 8006C854 8FAE0060 */  lw         $t6, 0x60($sp)
    /* 6D458 8006C858 AFAE0054 */  sw         $t6, 0x54($sp)
    /* 6D45C 8006C85C 8FAF0058 */  lw         $t7, 0x58($sp)
    /* 6D460 8006C860 AFAF0050 */  sw         $t7, 0x50($sp)
    /* 6D464 8006C864 8FB8005C */  lw         $t8, 0x5C($sp)
    /* 6D468 8006C868 AFB80044 */  sw         $t8, 0x44($sp)
    /* 6D46C 8006C86C A7A0003E */  sh         $zero, 0x3E($sp)
    /* 6D470 8006C870 241900B8 */  addiu      $t9, $zero, 0xB8
    /* 6D474 8006C874 AFB90030 */  sw         $t9, 0x30($sp)
    /* 6D478 8006C878 A7A0004E */  sh         $zero, 0x4E($sp)
    /* 6D47C 8006C87C 8FA80050 */  lw         $t0, 0x50($sp)
    /* 6D480 8006C880 8D09007C */  lw         $t1, 0x7C($t0)
    /* 6D484 8006C884 1120021E */  beqz       $t1, .L8006D100
    /* 6D488 8006C888 00000000 */   nop
  .L8006C88C:
    /* 6D48C 8006C88C 8FAA0044 */  lw         $t2, 0x44($sp)
    /* 6D490 8006C890 AFAA0048 */  sw         $t2, 0x48($sp)
    /* 6D494 8006C894 8FAB0050 */  lw         $t3, 0x50($sp)
    /* 6D498 8006C898 8D6C007C */  lw         $t4, 0x7C($t3)
    /* 6D49C 8006C89C 8D8D0004 */  lw         $t5, 0x4($t4)
    /* 6D4A0 8006C8A0 AFAD0044 */  sw         $t5, 0x44($sp)
    /* 6D4A4 8006C8A4 8FAE0044 */  lw         $t6, 0x44($sp)
    /* 6D4A8 8006C8A8 8FAF0048 */  lw         $t7, 0x48($sp)
    /* 6D4AC 8006C8AC 240100B8 */  addiu      $at, $zero, 0xB8
    /* 6D4B0 8006C8B0 01CFC023 */  subu       $t8, $t6, $t7
    /* 6D4B4 8006C8B4 271900B7 */  addiu      $t9, $t8, 0xB7
    /* 6D4B8 8006C8B8 0321001A */  div        $zero, $t9, $at
    /* 6D4BC 8006C8BC 00004012 */  mflo       $t0
    /* 6D4C0 8006C8C0 00084880 */  sll        $t1, $t0, 2
    /* 6D4C4 8006C8C4 01284823 */  subu       $t1, $t1, $t0
    /* 6D4C8 8006C8C8 000948C0 */  sll        $t1, $t1, 3
    /* 6D4CC 8006C8CC 01284823 */  subu       $t1, $t1, $t0
    /* 6D4D0 8006C8D0 000948C0 */  sll        $t1, $t1, 3
    /* 6D4D4 8006C8D4 AFA90040 */  sw         $t1, 0x40($sp)
    /* 6D4D8 8006C8D8 8FAA0040 */  lw         $t2, 0x40($sp)
    /* 6D4DC 8006C8DC 15400003 */  bnez       $t2, .L8006C8EC
    /* 6D4E0 8006C8E0 00000000 */   nop
    /* 6D4E4 8006C8E4 8FAB0048 */  lw         $t3, 0x48($sp)
    /* 6D4E8 8006C8E8 AFAB0044 */  sw         $t3, 0x44($sp)
  .L8006C8EC:
    /* 6D4EC 8006C8EC 8FAC0040 */  lw         $t4, 0x40($sp)
    /* 6D4F0 8006C8F0 8FAD0030 */  lw         $t5, 0x30($sp)
    /* 6D4F4 8006C8F4 01AC082A */  slt        $at, $t5, $t4
    /* 6D4F8 8006C8F8 10200003 */  beqz       $at, .L8006C908
    /* 6D4FC 8006C8FC 00000000 */   nop
    /* 6D500 8006C900 100001FF */  b          .L8006D100
    /* 6D504 8006C904 00000000 */   nop
  .L8006C908:
    /* 6D508 8006C908 8FAE0050 */  lw         $t6, 0x50($sp)
    /* 6D50C 8006C90C 8DCF007C */  lw         $t7, 0x7C($t6)
    /* 6D510 8006C910 95F80008 */  lhu        $t8, 0x8($t7)
    /* 6D514 8006C914 2F010011 */  sltiu      $at, $t8, 0x11
    /* 6D518 8006C918 102001CD */  beqz       $at, .L8006D050
    /* 6D51C 8006C91C 00000000 */   nop
    /* 6D520 8006C920 0018C080 */  sll        $t8, $t8, 2
    /* 6D524 8006C924 3C01800A */  lui        $at, %hi(jtbl_8009BAA0)
    /* 6D528 8006C928 00380821 */  addu       $at, $at, $t8
    /* 6D52C 8006C92C 8C38BAA0 */  lw         $t8, %lo(jtbl_8009BAA0)($at)
    /* 6D530 8006C930 03000008 */  jr         $t8
    /* 6D534 8006C934 00000000 */   nop
  jlabel .L8006C938
    /* 6D538 8006C938 8FB90050 */  lw         $t9, 0x50($sp)
    /* 6D53C 8006C93C 8F28007C */  lw         $t0, 0x7C($t9)
    /* 6D540 8006C940 AFA8002C */  sw         $t0, 0x2C($sp)
    /* 6D544 8006C944 8FA9002C */  lw         $t1, 0x2C($sp)
    /* 6D548 8006C948 852A000A */  lh         $t2, 0xA($t1)
    /* 6D54C 8006C94C 11400004 */  beqz       $t2, .L8006C960
    /* 6D550 8006C950 00000000 */   nop
    /* 6D554 8006C954 8FAC0050 */  lw         $t4, 0x50($sp)
    /* 6D558 8006C958 240B0001 */  addiu      $t3, $zero, 0x1
    /* 6D55C 8006C95C AD8B0048 */  sw         $t3, 0x48($t4)
  .L8006C960:
    /* 6D560 8006C960 8FAD002C */  lw         $t5, 0x2C($sp)
    /* 6D564 8006C964 8FA40050 */  lw         $a0, 0x50($sp)
    /* 6D568 8006C968 24050005 */  addiu      $a1, $zero, 0x5
    /* 6D56C 8006C96C 0C01DC0E */  jal        n_alLoadParam
    /* 6D570 8006C970 8DA60020 */   lw        $a2, 0x20($t5)
    /* 6D574 8006C974 8FAF0050 */  lw         $t7, 0x50($sp)
    /* 6D578 8006C978 240E0001 */  addiu      $t6, $zero, 0x1
    /* 6D57C 8006C97C ADEE0084 */  sw         $t6, 0x84($t7)
    /* 6D580 8006C980 8FB90050 */  lw         $t9, 0x50($sp)
    /* 6D584 8006C984 24180001 */  addiu      $t8, $zero, 0x1
    /* 6D588 8006C988 AF380078 */  sw         $t8, 0x78($t9)
    /* 6D58C 8006C98C 8FA80050 */  lw         $t0, 0x50($sp)
    /* 6D590 8006C990 AD000070 */  sw         $zero, 0x70($t0)
    /* 6D594 8006C994 8FA9002C */  lw         $t1, 0x2C($sp)
    /* 6D598 8006C998 240100B8 */  addiu      $at, $zero, 0xB8
    /* 6D59C 8006C99C 8FAE0050 */  lw         $t6, 0x50($sp)
    /* 6D5A0 8006C9A0 8D2A001C */  lw         $t2, 0x1C($t1)
    /* 6D5A4 8006C9A4 254B00B7 */  addiu      $t3, $t2, 0xB7
    /* 6D5A8 8006C9A8 0161001A */  div        $zero, $t3, $at
    /* 6D5AC 8006C9AC 00006012 */  mflo       $t4
    /* 6D5B0 8006C9B0 000C6880 */  sll        $t5, $t4, 2
    /* 6D5B4 8006C9B4 01AC6823 */  subu       $t5, $t5, $t4
    /* 6D5B8 8006C9B8 000D68C0 */  sll        $t5, $t5, 3
    /* 6D5BC 8006C9BC 01AC6823 */  subu       $t5, $t5, $t4
    /* 6D5C0 8006C9C0 000D68C0 */  sll        $t5, $t5, 3
    /* 6D5C4 8006C9C4 ADCD0074 */  sw         $t5, 0x74($t6)
    /* 6D5C8 8006C9C8 8FAF002C */  lw         $t7, 0x2C($sp)
    /* 6D5CC 8006C9CC 85F80010 */  lh         $t8, 0x10($t7)
    /* 6D5D0 8006C9D0 0318C821 */  addu       $t9, $t8, $t8
    /* 6D5D4 8006C9D4 07210003 */  bgez       $t9, .L8006C9E4
    /* 6D5D8 8006C9D8 00194043 */   sra       $t0, $t9, 1
    /* 6D5DC 8006C9DC 27210001 */  addiu      $at, $t9, 0x1
    /* 6D5E0 8006C9E0 00014043 */  sra        $t0, $at, 1
  .L8006C9E4:
    /* 6D5E4 8006C9E4 AFA80028 */  sw         $t0, 0x28($sp)
    /* 6D5E8 8006C9E8 8FA90028 */  lw         $t1, 0x28($sp)
    /* 6D5EC 8006C9EC 8FAA0050 */  lw         $t2, 0x50($sp)
    /* 6D5F0 8006C9F0 A549005A */  sh         $t1, 0x5A($t2)
    /* 6D5F4 8006C9F4 8FAB002C */  lw         $t3, 0x2C($sp)
    /* 6D5F8 8006C9F8 8FAD0050 */  lw         $t5, 0x50($sp)
    /* 6D5FC 8006C9FC 916C0012 */  lbu        $t4, 0x12($t3)
    /* 6D600 8006CA00 A5AC0058 */  sh         $t4, 0x58($t5)
    /* 6D604 8006CA04 8FAE002C */  lw         $t6, 0x2C($sp)
    /* 6D608 8006CA08 3C088009 */  lui        $t0, %hi(D_80093970)
    /* 6D60C 8006CA0C 8FAC0050 */  lw         $t4, 0x50($sp)
    /* 6D610 8006CA10 91CF0013 */  lbu        $t7, 0x13($t6)
    /* 6D614 8006CA14 31F8007F */  andi       $t8, $t7, 0x7F
    /* 6D618 8006CA18 0018C840 */  sll        $t9, $t8, 1
    /* 6D61C 8006CA1C 01194021 */  addu       $t0, $t0, $t9
    /* 6D620 8006CA20 85083970 */  lh         $t0, %lo(D_80093970)($t0)
    /* 6D624 8006CA24 000F51C3 */  sra        $t2, $t7, 7
    /* 6D628 8006CA28 3109FFFE */  andi       $t1, $t0, 0xFFFE
    /* 6D62C 8006CA2C 012A5825 */  or         $t3, $t1, $t2
    /* 6D630 8006CA30 A58B0060 */  sh         $t3, 0x60($t4)
    /* 6D634 8006CA34 3C0D800C */  lui        $t5, %hi(D_800BFE82)
    /* 6D638 8006CA38 91ADFE82 */  lbu        $t5, %lo(D_800BFE82)($t5)
    /* 6D63C 8006CA3C 15A00005 */  bnez       $t5, .L8006CA54
    /* 6D640 8006CA40 00000000 */   nop
    /* 6D644 8006CA44 8FAE0050 */  lw         $t6, 0x50($sp)
    /* 6D648 8006CA48 85D80060 */  lh         $t8, 0x60($t6)
    /* 6D64C 8006CA4C 3319FFFE */  andi       $t9, $t8, 0xFFFE
    /* 6D650 8006CA50 A5D90060 */  sh         $t9, 0x60($t6)
  .L8006CA54:
    /* 6D654 8006CA54 8FA8002C */  lw         $t0, 0x2C($sp)
    /* 6D658 8006CA58 3C0C8009 */  lui        $t4, %hi(D_80093A6E)
    /* 6D65C 8006CA5C 8FB80050 */  lw         $t8, 0x50($sp)
    /* 6D660 8006CA60 910F0013 */  lbu        $t7, 0x13($t0)
    /* 6D664 8006CA64 31E9007F */  andi       $t1, $t7, 0x7F
    /* 6D668 8006CA68 00095023 */  negu       $t2, $t1
    /* 6D66C 8006CA6C 000A5840 */  sll        $t3, $t2, 1
    /* 6D670 8006CA70 018B6021 */  addu       $t4, $t4, $t3
    /* 6D674 8006CA74 858C3A6E */  lh         $t4, %lo(D_80093A6E)($t4)
    /* 6D678 8006CA78 318DFFFE */  andi       $t5, $t4, 0xFFFE
    /* 6D67C 8006CA7C A70D0062 */  sh         $t5, 0x62($t8)
    /* 6D680 8006CA80 3C19800C */  lui        $t9, %hi(D_800BFE84)
    /* 6D684 8006CA84 9339FE84 */  lbu        $t9, %lo(D_800BFE84)($t9)
    /* 6D688 8006CA88 13200007 */  beqz       $t9, .L8006CAA8
    /* 6D68C 8006CA8C 00000000 */   nop
    /* 6D690 8006CA90 8FAE0050 */  lw         $t6, 0x50($sp)
    /* 6D694 8006CA94 85C80058 */  lh         $t0, 0x58($t6)
    /* 6D698 8006CA98 00087843 */  sra        $t7, $t0, 1
    /* 6D69C 8006CA9C 25E90020 */  addiu      $t1, $t7, 0x20
    /* 6D6A0 8006CAA0 10000008 */  b          .L8006CAC4
    /* 6D6A4 8006CAA4 A5C90058 */   sh        $t1, 0x58($t6)
  .L8006CAA8:
    /* 6D6A8 8006CAA8 3C0A800C */  lui        $t2, %hi(D_800BFE83)
    /* 6D6AC 8006CAAC 914AFE83 */  lbu        $t2, %lo(D_800BFE83)($t2)
    /* 6D6B0 8006CAB0 11400004 */  beqz       $t2, .L8006CAC4
    /* 6D6B4 8006CAB4 00000000 */   nop
    /* 6D6B8 8006CAB8 8FAC0050 */  lw         $t4, 0x50($sp)
    /* 6D6BC 8006CABC 240B0040 */  addiu      $t3, $zero, 0x40
    /* 6D6C0 8006CAC0 A58B0058 */  sh         $t3, 0x58($t4)
  .L8006CAC4:
    /* 6D6C4 8006CAC4 8FAD002C */  lw         $t5, 0x2C($sp)
    /* 6D6C8 8006CAC8 8DB8001C */  lw         $t8, 0x1C($t5)
    /* 6D6CC 8006CACC 13000008 */  beqz       $t8, .L8006CAF0
    /* 6D6D0 8006CAD0 00000000 */   nop
    /* 6D6D4 8006CAD4 8FA80050 */  lw         $t0, 0x50($sp)
    /* 6D6D8 8006CAD8 24190001 */  addiu      $t9, $zero, 0x1
    /* 6D6DC 8006CADC A519005C */  sh         $t9, 0x5C($t0)
    /* 6D6E0 8006CAE0 8FA90050 */  lw         $t1, 0x50($sp)
    /* 6D6E4 8006CAE4 240F0001 */  addiu      $t7, $zero, 0x1
    /* 6D6E8 8006CAE8 10000018 */  b          .L8006CB4C
    /* 6D6EC 8006CAEC A52F005E */   sh        $t7, 0x5E($t1)
  .L8006CAF0:
    /* 6D6F0 8006CAF0 8FAE0050 */  lw         $t6, 0x50($sp)
    /* 6D6F4 8006CAF4 3C0C8009 */  lui        $t4, %hi(D_80093970)
    /* 6D6F8 8006CAF8 85CA0058 */  lh         $t2, 0x58($t6)
    /* 6D6FC 8006CAFC 85CD005A */  lh         $t5, 0x5A($t6)
    /* 6D700 8006CB00 000A5840 */  sll        $t3, $t2, 1
    /* 6D704 8006CB04 018B6021 */  addu       $t4, $t4, $t3
    /* 6D708 8006CB08 858C3970 */  lh         $t4, %lo(D_80093970)($t4)
    /* 6D70C 8006CB0C 018D0019 */  multu      $t4, $t5
    /* 6D710 8006CB10 0000C012 */  mflo       $t8
    /* 6D714 8006CB14 0018CBC3 */  sra        $t9, $t8, 15
    /* 6D718 8006CB18 A5D9005C */  sh         $t9, 0x5C($t6)
    /* 6D71C 8006CB1C 8FA80050 */  lw         $t0, 0x50($sp)
    /* 6D720 8006CB20 3C0B8009 */  lui        $t3, %hi(D_80093A6E)
    /* 6D724 8006CB24 850F0058 */  lh         $t7, 0x58($t0)
    /* 6D728 8006CB28 850C005A */  lh         $t4, 0x5A($t0)
    /* 6D72C 8006CB2C 000F4823 */  negu       $t1, $t7
    /* 6D730 8006CB30 00095040 */  sll        $t2, $t1, 1
    /* 6D734 8006CB34 016A5821 */  addu       $t3, $t3, $t2
    /* 6D738 8006CB38 856B3A6E */  lh         $t3, %lo(D_80093A6E)($t3)
    /* 6D73C 8006CB3C 016C0019 */  multu      $t3, $t4
    /* 6D740 8006CB40 00006812 */  mflo       $t5
    /* 6D744 8006CB44 000DC3C3 */  sra        $t8, $t5, 15
    /* 6D748 8006CB48 A518005E */  sh         $t8, 0x5E($t0)
  .L8006CB4C:
    /* 6D74C 8006CB4C 8FB9002C */  lw         $t9, 0x2C($sp)
    /* 6D750 8006CB50 8FAE0050 */  lw         $t6, 0x50($sp)
    /* 6D754 8006CB54 C724000C */  lwc1       $f4, 0xC($t9)
    /* 6D758 8006CB58 E5C40044 */  swc1       $f4, 0x44($t6)
    /* 6D75C 8006CB5C 8FAF002C */  lw         $t7, 0x2C($sp)
    /* 6D760 8006CB60 8FAA0050 */  lw         $t2, 0x50($sp)
    /* 6D764 8006CB64 91E90015 */  lbu        $t1, 0x15($t7)
    /* 6D768 8006CB68 A5490092 */  sh         $t1, 0x92($t2)
    /* 6D76C 8006CB6C 8FAB002C */  lw         $t3, 0x2C($sp)
    /* 6D770 8006CB70 8FB80050 */  lw         $t8, 0x50($sp)
    /* 6D774 8006CB74 C5660018 */  lwc1       $f6, 0x18($t3)
    /* 6D778 8006CB78 4600320D */  trunc.w.s  $f8, $f6
    /* 6D77C 8006CB7C 440D4000 */  mfc1       $t5, $f8
    /* 6D780 8006CB80 00000000 */  nop
    /* 6D784 8006CB84 A70D0090 */  sh         $t5, 0x90($t8)
    /* 6D788 8006CB88 8FB90050 */  lw         $t9, 0x50($sp)
    /* 6D78C 8006CB8C 24080001 */  addiu      $t0, $zero, 0x1
    /* 6D790 8006CB90 AF2800B8 */  sw         $t0, 0xB8($t9)
    /* 6D794 8006CB94 8FAE002C */  lw         $t6, 0x2C($sp)
    /* 6D798 8006CB98 8FA90050 */  lw         $t1, 0x50($sp)
    /* 6D79C 8006CB9C 91CF0014 */  lbu        $t7, 0x14($t6)
    /* 6D7A0 8006CBA0 A12F008C */  sb         $t7, 0x8C($t1)
    /* 6D7A4 8006CBA4 1000013A */  b          .L8006D090
    /* 6D7A8 8006CBA8 00000000 */   nop
  jlabel .L8006CBAC
    /* 6D7AC 8006CBAC 8FAA0054 */  lw         $t2, 0x54($sp)
    /* 6D7B0 8006CBB0 8FA40050 */  lw         $a0, 0x50($sp)
    /* 6D7B4 8006CBB4 27A5004E */  addiu      $a1, $sp, 0x4E
    /* 6D7B8 8006CBB8 27A6003E */  addiu      $a2, $sp, 0x3E
    /* 6D7BC 8006CBBC 8FA70040 */  lw         $a3, 0x40($sp)
    /* 6D7C0 8006CBC0 0C01B4AA */  jal        _n_pullSubFrame
    /* 6D7C4 8006CBC4 AFAA0010 */   sw        $t2, 0x10($sp)
    /* 6D7C8 8006CBC8 AFA20054 */  sw         $v0, 0x54($sp)
    /* 6D7CC 8006CBCC 8FAB0050 */  lw         $t3, 0x50($sp)
    /* 6D7D0 8006CBD0 8D6C0070 */  lw         $t4, 0x70($t3)
    /* 6D7D4 8006CBD4 8D6D0074 */  lw         $t5, 0x74($t3)
    /* 6D7D8 8006CBD8 018D082A */  slt        $at, $t4, $t5
    /* 6D7DC 8006CBDC 14200022 */  bnez       $at, .L8006CC68
    /* 6D7E0 8006CBE0 00000000 */   nop
    /* 6D7E4 8006CBE4 8FB80050 */  lw         $t8, 0x50($sp)
    /* 6D7E8 8006CBE8 3C0E8009 */  lui        $t6, %hi(D_80093970)
    /* 6D7EC 8006CBEC 87080058 */  lh         $t0, 0x58($t8)
    /* 6D7F0 8006CBF0 870F005A */  lh         $t7, 0x5A($t8)
    /* 6D7F4 8006CBF4 0008C840 */  sll        $t9, $t0, 1
    /* 6D7F8 8006CBF8 01D97021 */  addu       $t6, $t6, $t9
    /* 6D7FC 8006CBFC 85CE3970 */  lh         $t6, %lo(D_80093970)($t6)
    /* 6D800 8006CC00 01CF0019 */  multu      $t6, $t7
    /* 6D804 8006CC04 00004812 */  mflo       $t1
    /* 6D808 8006CC08 000953C3 */  sra        $t2, $t1, 15
    /* 6D80C 8006CC0C A70A0068 */  sh         $t2, 0x68($t8)
    /* 6D810 8006CC10 8FAB0050 */  lw         $t3, 0x50($sp)
    /* 6D814 8006CC14 3C198009 */  lui        $t9, %hi(D_80093A6E)
    /* 6D818 8006CC18 856C0058 */  lh         $t4, 0x58($t3)
    /* 6D81C 8006CC1C 856E005A */  lh         $t6, 0x5A($t3)
    /* 6D820 8006CC20 000C6823 */  negu       $t5, $t4
    /* 6D824 8006CC24 000D4040 */  sll        $t0, $t5, 1
    /* 6D828 8006CC28 0328C821 */  addu       $t9, $t9, $t0
    /* 6D82C 8006CC2C 87393A6E */  lh         $t9, %lo(D_80093A6E)($t9)
    /* 6D830 8006CC30 032E0019 */  multu      $t9, $t6
    /* 6D834 8006CC34 00007812 */  mflo       $t7
    /* 6D838 8006CC38 000F4BC3 */  sra        $t1, $t7, 15
    /* 6D83C 8006CC3C A569006E */  sh         $t1, 0x6E($t3)
    /* 6D840 8006CC40 8FAA0050 */  lw         $t2, 0x50($sp)
    /* 6D844 8006CC44 8D580074 */  lw         $t8, 0x74($t2)
    /* 6D848 8006CC48 AD580070 */  sw         $t8, 0x70($t2)
    /* 6D84C 8006CC4C 8FAC0050 */  lw         $t4, 0x50($sp)
    /* 6D850 8006CC50 858D0068 */  lh         $t5, 0x68($t4)
    /* 6D854 8006CC54 A58D005C */  sh         $t5, 0x5C($t4)
    /* 6D858 8006CC58 8FA80050 */  lw         $t0, 0x50($sp)
    /* 6D85C 8006CC5C 8519006E */  lh         $t9, 0x6E($t0)
    /* 6D860 8006CC60 10000011 */  b          .L8006CCA8
    /* 6D864 8006CC64 A519005E */   sh        $t9, 0x5E($t0)
  .L8006CC68:
    /* 6D868 8006CC68 8FAE0050 */  lw         $t6, 0x50($sp)
    /* 6D86C 8006CC6C 85C4005C */  lh         $a0, 0x5C($t6)
    /* 6D870 8006CC70 8DC50070 */  lw         $a1, 0x70($t6)
    /* 6D874 8006CC74 85C60066 */  lh         $a2, 0x66($t6)
    /* 6D878 8006CC78 0C01B5E7 */  jal        _n_getVol
    /* 6D87C 8006CC7C 95C70064 */   lhu       $a3, 0x64($t6)
    /* 6D880 8006CC80 8FAF0050 */  lw         $t7, 0x50($sp)
    /* 6D884 8006CC84 A5E2005C */  sh         $v0, 0x5C($t7)
    /* 6D888 8006CC88 8FA90050 */  lw         $t1, 0x50($sp)
    /* 6D88C 8006CC8C 8524005E */  lh         $a0, 0x5E($t1)
    /* 6D890 8006CC90 8D250070 */  lw         $a1, 0x70($t1)
    /* 6D894 8006CC94 8526006C */  lh         $a2, 0x6C($t1)
    /* 6D898 8006CC98 0C01B5E7 */  jal        _n_getVol
    /* 6D89C 8006CC9C 9527006A */   lhu       $a3, 0x6A($t1)
    /* 6D8A0 8006CCA0 8FAB0050 */  lw         $t3, 0x50($sp)
    /* 6D8A4 8006CCA4 A562005E */  sh         $v0, 0x5E($t3)
  .L8006CCA8:
    /* 6D8A8 8006CCA8 8FB80050 */  lw         $t8, 0x50($sp)
    /* 6D8AC 8006CCAC 870A005C */  lh         $t2, 0x5C($t8)
    /* 6D8B0 8006CCB0 15400004 */  bnez       $t2, .L8006CCC4
    /* 6D8B4 8006CCB4 00000000 */   nop
    /* 6D8B8 8006CCB8 8FAC0050 */  lw         $t4, 0x50($sp)
    /* 6D8BC 8006CCBC 240D0001 */  addiu      $t5, $zero, 0x1
    /* 6D8C0 8006CCC0 A58D005C */  sh         $t5, 0x5C($t4)
  .L8006CCC4:
    /* 6D8C4 8006CCC4 8FB90050 */  lw         $t9, 0x50($sp)
    /* 6D8C8 8006CCC8 8728005E */  lh         $t0, 0x5E($t9)
    /* 6D8CC 8006CCCC 15000004 */  bnez       $t0, .L8006CCE0
    /* 6D8D0 8006CCD0 00000000 */   nop
    /* 6D8D4 8006CCD4 8FAF0050 */  lw         $t7, 0x50($sp)
    /* 6D8D8 8006CCD8 240E0001 */  addiu      $t6, $zero, 0x1
    /* 6D8DC 8006CCDC A5EE005E */  sh         $t6, 0x5E($t7)
  .L8006CCE0:
    /* 6D8E0 8006CCE0 8FA90050 */  lw         $t1, 0x50($sp)
    /* 6D8E4 8006CCE4 2401000C */  addiu      $at, $zero, 0xC
    /* 6D8E8 8006CCE8 8D2B007C */  lw         $t3, 0x7C($t1)
    /* 6D8EC 8006CCEC 85780008 */  lh         $t8, 0x8($t3)
    /* 6D8F0 8006CCF0 17010018 */  bne        $t8, $at, .L8006CD54
    /* 6D8F4 8006CCF4 00000000 */   nop
    /* 6D8F8 8006CCF8 3C0A800C */  lui        $t2, %hi(D_800BFE84)
    /* 6D8FC 8006CCFC 914AFE84 */  lbu        $t2, %lo(D_800BFE84)($t2)
    /* 6D900 8006CD00 11400008 */  beqz       $t2, .L8006CD24
    /* 6D904 8006CD04 00000000 */   nop
    /* 6D908 8006CD08 8FAD0050 */  lw         $t5, 0x50($sp)
    /* 6D90C 8006CD0C 8DAC007C */  lw         $t4, 0x7C($t5)
    /* 6D910 8006CD10 8599000E */  lh         $t9, 0xE($t4)
    /* 6D914 8006CD14 00194043 */  sra        $t0, $t9, 1
    /* 6D918 8006CD18 250E0020 */  addiu      $t6, $t0, 0x20
    /* 6D91C 8006CD1C 1000000D */  b          .L8006CD54
    /* 6D920 8006CD20 A5AE0058 */   sh        $t6, 0x58($t5)
  .L8006CD24:
    /* 6D924 8006CD24 3C0F800C */  lui        $t7, %hi(D_800BFE83)
    /* 6D928 8006CD28 91EFFE83 */  lbu        $t7, %lo(D_800BFE83)($t7)
    /* 6D92C 8006CD2C 11E00005 */  beqz       $t7, .L8006CD44
    /* 6D930 8006CD30 00000000 */   nop
    /* 6D934 8006CD34 8FAB0050 */  lw         $t3, 0x50($sp)
    /* 6D938 8006CD38 24090040 */  addiu      $t1, $zero, 0x40
    /* 6D93C 8006CD3C 10000005 */  b          .L8006CD54
    /* 6D940 8006CD40 A5690058 */   sh        $t1, 0x58($t3)
  .L8006CD44:
    /* 6D944 8006CD44 8FB80050 */  lw         $t8, 0x50($sp)
    /* 6D948 8006CD48 8F0A007C */  lw         $t2, 0x7C($t8)
    /* 6D94C 8006CD4C 8D4C000C */  lw         $t4, 0xC($t2)
    /* 6D950 8006CD50 A70C0058 */  sh         $t4, 0x58($t8)
  .L8006CD54:
    /* 6D954 8006CD54 8FB90050 */  lw         $t9, 0x50($sp)
    /* 6D958 8006CD58 2401000B */  addiu      $at, $zero, 0xB
    /* 6D95C 8006CD5C 8F28007C */  lw         $t0, 0x7C($t9)
    /* 6D960 8006CD60 850E0008 */  lh         $t6, 0x8($t0)
    /* 6D964 8006CD64 15C1001E */  bne        $t6, $at, .L8006CDE0
    /* 6D968 8006CD68 00000000 */   nop
    /* 6D96C 8006CD6C 8FAD0050 */  lw         $t5, 0x50($sp)
    /* 6D970 8006CD70 ADA00070 */  sw         $zero, 0x70($t5)
    /* 6D974 8006CD74 8FAF0050 */  lw         $t7, 0x50($sp)
    /* 6D978 8006CD78 8DE9007C */  lw         $t1, 0x7C($t7)
    /* 6D97C 8006CD7C 8D2B000C */  lw         $t3, 0xC($t1)
    /* 6D980 8006CD80 AFAB0038 */  sw         $t3, 0x38($sp)
    /* 6D984 8006CD84 8FAA0038 */  lw         $t2, 0x38($sp)
    /* 6D988 8006CD88 014A6021 */  addu       $t4, $t2, $t2
    /* 6D98C 8006CD8C 05810003 */  bgez       $t4, .L8006CD9C
    /* 6D990 8006CD90 000CC043 */   sra       $t8, $t4, 1
    /* 6D994 8006CD94 25810001 */  addiu      $at, $t4, 0x1
    /* 6D998 8006CD98 0001C043 */  sra        $t8, $at, 1
  .L8006CD9C:
    /* 6D99C 8006CD9C AFB80038 */  sw         $t8, 0x38($sp)
    /* 6D9A0 8006CDA0 8FB90038 */  lw         $t9, 0x38($sp)
    /* 6D9A4 8006CDA4 8FA80050 */  lw         $t0, 0x50($sp)
    /* 6D9A8 8006CDA8 A519005A */  sh         $t9, 0x5A($t0)
    /* 6D9AC 8006CDAC 8FAE0050 */  lw         $t6, 0x50($sp)
    /* 6D9B0 8006CDB0 240100B8 */  addiu      $at, $zero, 0xB8
    /* 6D9B4 8006CDB4 8DCD007C */  lw         $t5, 0x7C($t6)
    /* 6D9B8 8006CDB8 8DAF0010 */  lw         $t7, 0x10($t5)
    /* 6D9BC 8006CDBC 25E900B7 */  addiu      $t1, $t7, 0xB7
    /* 6D9C0 8006CDC0 0121001A */  div        $zero, $t1, $at
    /* 6D9C4 8006CDC4 00005812 */  mflo       $t3
    /* 6D9C8 8006CDC8 000B5080 */  sll        $t2, $t3, 2
    /* 6D9CC 8006CDCC 014B5023 */  subu       $t2, $t2, $t3
    /* 6D9D0 8006CDD0 000A50C0 */  sll        $t2, $t2, 3
    /* 6D9D4 8006CDD4 014B5023 */  subu       $t2, $t2, $t3
    /* 6D9D8 8006CDD8 000A50C0 */  sll        $t2, $t2, 3
    /* 6D9DC 8006CDDC ADCA0074 */  sw         $t2, 0x74($t6)
  .L8006CDE0:
    /* 6D9E0 8006CDE0 8FAC0050 */  lw         $t4, 0x50($sp)
    /* 6D9E4 8006CDE4 24010010 */  addiu      $at, $zero, 0x10
    /* 6D9E8 8006CDE8 8D98007C */  lw         $t8, 0x7C($t4)
    /* 6D9EC 8006CDEC 87190008 */  lh         $t9, 0x8($t8)
    /* 6D9F0 8006CDF0 1721003A */  bne        $t9, $at, .L8006CEDC
    /* 6D9F4 8006CDF4 00000000 */   nop
    /* 6D9F8 8006CDF8 8FA80050 */  lw         $t0, 0x50($sp)
    /* 6D9FC 8006CDFC 8D0A007C */  lw         $t2, 0x7C($t0)
    /* 6DA00 8006CE00 850D0060 */  lh         $t5, 0x60($t0)
    /* 6DA04 8006CE04 850F0062 */  lh         $t7, 0x62($t0)
    /* 6DA08 8006CE08 8D4E000C */  lw         $t6, 0xC($t2)
    /* 6DA0C 8006CE0C 01AF4826 */  xor        $t1, $t5, $t7
    /* 6DA10 8006CE10 25CC0001 */  addiu      $t4, $t6, 0x1
    /* 6DA14 8006CE14 000CC1C3 */  sra        $t8, $t4, 7
    /* 6DA18 8006CE18 312B0001 */  andi       $t3, $t1, 0x1
    /* 6DA1C 8006CE1C 0178C826 */  xor        $t9, $t3, $t8
    /* 6DA20 8006CE20 13200013 */  beqz       $t9, .L8006CE70
    /* 6DA24 8006CE24 00000000 */   nop
    /* 6DA28 8006CE28 3C0D800C */  lui        $t5, %hi(D_800BFE82)
    /* 6DA2C 8006CE2C 91ADFE82 */  lbu        $t5, %lo(D_800BFE82)($t5)
    /* 6DA30 8006CE30 11A0000F */  beqz       $t5, .L8006CE70
    /* 6DA34 8006CE34 00000000 */   nop
    /* 6DA38 8006CE38 8FAF0050 */  lw         $t7, 0x50($sp)
    /* 6DA3C 8006CE3C 85E90058 */  lh         $t1, 0x58($t7)
    /* 6DA40 8006CE40 29210041 */  slti       $at, $t1, 0x41
    /* 6DA44 8006CE44 14200006 */  bnez       $at, .L8006CE60
    /* 6DA48 8006CE48 00000000 */   nop
    /* 6DA4C 8006CE4C 8FA80050 */  lw         $t0, 0x50($sp)
    /* 6DA50 8006CE50 850A0060 */  lh         $t2, 0x60($t0)
    /* 6DA54 8006CE54 394E0001 */  xori       $t6, $t2, 0x1
    /* 6DA58 8006CE58 10000005 */  b          .L8006CE70
    /* 6DA5C 8006CE5C A50E0060 */   sh        $t6, 0x60($t0)
  .L8006CE60:
    /* 6DA60 8006CE60 8FAC0050 */  lw         $t4, 0x50($sp)
    /* 6DA64 8006CE64 858B0062 */  lh         $t3, 0x62($t4)
    /* 6DA68 8006CE68 39780001 */  xori       $t8, $t3, 0x1
    /* 6DA6C 8006CE6C A5980062 */  sh         $t8, 0x62($t4)
  .L8006CE70:
    /* 6DA70 8006CE70 8FB90050 */  lw         $t9, 0x50($sp)
    /* 6DA74 8006CE74 3C0E8009 */  lui        $t6, %hi(D_80093970)
    /* 6DA78 8006CE78 8F2D007C */  lw         $t5, 0x7C($t9)
    /* 6DA7C 8006CE7C 872B0060 */  lh         $t3, 0x60($t9)
    /* 6DA80 8006CE80 8DAF000C */  lw         $t7, 0xC($t5)
    /* 6DA84 8006CE84 31780001 */  andi       $t8, $t3, 0x1
    /* 6DA88 8006CE88 31E9007F */  andi       $t1, $t7, 0x7F
    /* 6DA8C 8006CE8C 00095040 */  sll        $t2, $t1, 1
    /* 6DA90 8006CE90 01CA7021 */  addu       $t6, $t6, $t2
    /* 6DA94 8006CE94 85CE3970 */  lh         $t6, %lo(D_80093970)($t6)
    /* 6DA98 8006CE98 31C8FFFE */  andi       $t0, $t6, 0xFFFE
    /* 6DA9C 8006CE9C 01186025 */  or         $t4, $t0, $t8
    /* 6DAA0 8006CEA0 A72C0060 */  sh         $t4, 0x60($t9)
    /* 6DAA4 8006CEA4 8FAD0050 */  lw         $t5, 0x50($sp)
    /* 6DAA8 8006CEA8 3C088009 */  lui        $t0, %hi(D_80093A6E)
    /* 6DAAC 8006CEAC 8DAF007C */  lw         $t7, 0x7C($t5)
    /* 6DAB0 8006CEB0 85AC0062 */  lh         $t4, 0x62($t5)
    /* 6DAB4 8006CEB4 8DE9000C */  lw         $t1, 0xC($t7)
    /* 6DAB8 8006CEB8 31990001 */  andi       $t9, $t4, 0x1
    /* 6DABC 8006CEBC 312A007F */  andi       $t2, $t1, 0x7F
    /* 6DAC0 8006CEC0 000A7023 */  negu       $t6, $t2
    /* 6DAC4 8006CEC4 000E5840 */  sll        $t3, $t6, 1
    /* 6DAC8 8006CEC8 010B4021 */  addu       $t0, $t0, $t3
    /* 6DACC 8006CECC 85083A6E */  lh         $t0, %lo(D_80093A6E)($t0)
    /* 6DAD0 8006CED0 3118FFFE */  andi       $t8, $t0, 0xFFFE
    /* 6DAD4 8006CED4 03197825 */  or         $t7, $t8, $t9
    /* 6DAD8 8006CED8 A5AF0062 */  sh         $t7, 0x62($t5)
  .L8006CEDC:
    /* 6DADC 8006CEDC 8FAA0050 */  lw         $t2, 0x50($sp)
    /* 6DAE0 8006CEE0 24090001 */  addiu      $t1, $zero, 0x1
    /* 6DAE4 8006CEE4 AD490078 */  sw         $t1, 0x78($t2)
    /* 6DAE8 8006CEE8 10000069 */  b          .L8006D090
    /* 6DAEC 8006CEEC 00000000 */   nop
  jlabel .L8006CEF0
    /* 6DAF0 8006CEF0 8FAE0050 */  lw         $t6, 0x50($sp)
    /* 6DAF4 8006CEF4 8DCB007C */  lw         $t3, 0x7C($t6)
    /* 6DAF8 8006CEF8 AFAB0024 */  sw         $t3, 0x24($sp)
    /* 6DAFC 8006CEFC 8FA80024 */  lw         $t0, 0x24($sp)
    /* 6DB00 8006CF00 850C000A */  lh         $t4, 0xA($t0)
    /* 6DB04 8006CF04 11800004 */  beqz       $t4, .L8006CF18
    /* 6DB08 8006CF08 00000000 */   nop
    /* 6DB0C 8006CF0C 8FB90050 */  lw         $t9, 0x50($sp)
    /* 6DB10 8006CF10 24180001 */  addiu      $t8, $zero, 0x1
    /* 6DB14 8006CF14 AF380048 */  sw         $t8, 0x48($t9)
  .L8006CF18:
    /* 6DB18 8006CF18 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 6DB1C 8006CF1C 8FA40050 */  lw         $a0, 0x50($sp)
    /* 6DB20 8006CF20 24050005 */  addiu      $a1, $zero, 0x5
    /* 6DB24 8006CF24 0C01DC0E */  jal        n_alLoadParam
    /* 6DB28 8006CF28 8DE6000C */   lw        $a2, 0xC($t7)
    /* 6DB2C 8006CF2C 8FA90050 */  lw         $t1, 0x50($sp)
    /* 6DB30 8006CF30 240D0001 */  addiu      $t5, $zero, 0x1
    /* 6DB34 8006CF34 AD2D0084 */  sw         $t5, 0x84($t1)
    /* 6DB38 8006CF38 10000055 */  b          .L8006D090
    /* 6DB3C 8006CF3C 00000000 */   nop
  jlabel .L8006CF40
    /* 6DB40 8006CF40 8FAA0054 */  lw         $t2, 0x54($sp)
    /* 6DB44 8006CF44 8FA40050 */  lw         $a0, 0x50($sp)
    /* 6DB48 8006CF48 27A5004E */  addiu      $a1, $sp, 0x4E
    /* 6DB4C 8006CF4C 27A6003E */  addiu      $a2, $sp, 0x3E
    /* 6DB50 8006CF50 8FA70040 */  lw         $a3, 0x40($sp)
    /* 6DB54 8006CF54 0C01B4AA */  jal        _n_pullSubFrame
    /* 6DB58 8006CF58 AFAA0010 */   sw        $t2, 0x10($sp)
    /* 6DB5C 8006CF5C AFA20054 */  sw         $v0, 0x54($sp)
    /* 6DB60 8006CF60 8FA40050 */  lw         $a0, 0x50($sp)
    /* 6DB64 8006CF64 24050004 */  addiu      $a1, $zero, 0x4
    /* 6DB68 8006CF68 0C01B459 */  jal        n_alEnvmixerParam
    /* 6DB6C 8006CF6C 00003025 */   or        $a2, $zero, $zero
    /* 6DB70 8006CF70 10000047 */  b          .L8006D090
    /* 6DB74 8006CF74 00000000 */   nop
  jlabel .L8006CF78
    /* 6DB78 8006CF78 8FAE0050 */  lw         $t6, 0x50($sp)
    /* 6DB7C 8006CF7C 8DCB007C */  lw         $t3, 0x7C($t6)
    /* 6DB80 8006CF80 AFAB0020 */  sw         $t3, 0x20($sp)
    /* 6DB84 8006CF84 8FA80020 */  lw         $t0, 0x20($sp)
    /* 6DB88 8006CF88 8D0C000C */  lw         $t4, 0xC($t0)
    /* 6DB8C 8006CF8C AD800088 */  sw         $zero, 0x88($t4)
    /* 6DB90 8006CF90 8FB80020 */  lw         $t8, 0x20($sp)
    /* 6DB94 8006CF94 0C019181 */  jal        __n_freePVoice
    /* 6DB98 8006CF98 8F04000C */   lw        $a0, 0xC($t8)
    /* 6DB9C 8006CF9C 1000003C */  b          .L8006D090
    /* 6DBA0 8006CFA0 00000000 */   nop
  jlabel .L8006CFA4
    /* 6DBA4 8006CFA4 8FB90054 */  lw         $t9, 0x54($sp)
    /* 6DBA8 8006CFA8 8FA40050 */  lw         $a0, 0x50($sp)
    /* 6DBAC 8006CFAC 27A5004E */  addiu      $a1, $sp, 0x4E
    /* 6DBB0 8006CFB0 27A6003E */  addiu      $a2, $sp, 0x3E
    /* 6DBB4 8006CFB4 8FA70040 */  lw         $a3, 0x40($sp)
    /* 6DBB8 8006CFB8 0C01B4AA */  jal        _n_pullSubFrame
    /* 6DBBC 8006CFBC AFB90010 */   sw        $t9, 0x10($sp)
    /* 6DBC0 8006CFC0 AFA20054 */  sw         $v0, 0x54($sp)
    /* 6DBC4 8006CFC4 8FAF0050 */  lw         $t7, 0x50($sp)
    /* 6DBC8 8006CFC8 8DED007C */  lw         $t5, 0x7C($t7)
    /* 6DBCC 8006CFCC C5AA000C */  lwc1       $f10, 0xC($t5)
    /* 6DBD0 8006CFD0 E5EA0044 */  swc1       $f10, 0x44($t7)
    /* 6DBD4 8006CFD4 1000002E */  b          .L8006D090
    /* 6DBD8 8006CFD8 00000000 */   nop
  jlabel .L8006CFDC
    /* 6DBDC 8006CFDC 8FA90054 */  lw         $t1, 0x54($sp)
    /* 6DBE0 8006CFE0 8FA40050 */  lw         $a0, 0x50($sp)
    /* 6DBE4 8006CFE4 27A5004E */  addiu      $a1, $sp, 0x4E
    /* 6DBE8 8006CFE8 27A6003E */  addiu      $a2, $sp, 0x3E
    /* 6DBEC 8006CFEC 8FA70040 */  lw         $a3, 0x40($sp)
    /* 6DBF0 8006CFF0 0C01B4AA */  jal        _n_pullSubFrame
    /* 6DBF4 8006CFF4 AFA90010 */   sw        $t1, 0x10($sp)
    /* 6DBF8 8006CFF8 AFA20054 */  sw         $v0, 0x54($sp)
    /* 6DBFC 8006CFFC 8FAE0050 */  lw         $t6, 0x50($sp)
    /* 6DC00 8006D000 240A0001 */  addiu      $t2, $zero, 0x1
    /* 6DC04 8006D004 ADCA0048 */  sw         $t2, 0x48($t6)
    /* 6DC08 8006D008 10000021 */  b          .L8006D090
    /* 6DC0C 8006D00C 00000000 */   nop
  jlabel .L8006D010
    /* 6DC10 8006D010 8FAB0054 */  lw         $t3, 0x54($sp)
    /* 6DC14 8006D014 8FA40050 */  lw         $a0, 0x50($sp)
    /* 6DC18 8006D018 27A5004E */  addiu      $a1, $sp, 0x4E
    /* 6DC1C 8006D01C 27A6003E */  addiu      $a2, $sp, 0x3E
    /* 6DC20 8006D020 8FA70040 */  lw         $a3, 0x40($sp)
    /* 6DC24 8006D024 0C01B4AA */  jal        _n_pullSubFrame
    /* 6DC28 8006D028 AFAB0010 */   sw        $t3, 0x10($sp)
    /* 6DC2C 8006D02C AFA20054 */  sw         $v0, 0x54($sp)
    /* 6DC30 8006D030 8FA80050 */  lw         $t0, 0x50($sp)
    /* 6DC34 8006D034 24050005 */  addiu      $a1, $zero, 0x5
    /* 6DC38 8006D038 8D0C007C */  lw         $t4, 0x7C($t0)
    /* 6DC3C 8006D03C 01002025 */  or         $a0, $t0, $zero
    /* 6DC40 8006D040 0C01DC0E */  jal        n_alLoadParam
    /* 6DC44 8006D044 8D86000C */   lw        $a2, 0xC($t4)
    /* 6DC48 8006D048 10000011 */  b          .L8006D090
    /* 6DC4C 8006D04C 00000000 */   nop
  jlabel .L8006D050
    /* 6DC50 8006D050 8FB80054 */  lw         $t8, 0x54($sp)
    /* 6DC54 8006D054 8FA40050 */  lw         $a0, 0x50($sp)
    /* 6DC58 8006D058 27A5004E */  addiu      $a1, $sp, 0x4E
    /* 6DC5C 8006D05C 27A6003E */  addiu      $a2, $sp, 0x3E
    /* 6DC60 8006D060 8FA70040 */  lw         $a3, 0x40($sp)
    /* 6DC64 8006D064 0C01B4AA */  jal        _n_pullSubFrame
    /* 6DC68 8006D068 AFB80010 */   sw        $t8, 0x10($sp)
    /* 6DC6C 8006D06C AFA20054 */  sw         $v0, 0x54($sp)
    /* 6DC70 8006D070 8FB90050 */  lw         $t9, 0x50($sp)
    /* 6DC74 8006D074 8F2D007C */  lw         $t5, 0x7C($t9)
    /* 6DC78 8006D078 03202025 */  or         $a0, $t9, $zero
    /* 6DC7C 8006D07C 85A50008 */  lh         $a1, 0x8($t5)
    /* 6DC80 8006D080 0C01B459 */  jal        n_alEnvmixerParam
    /* 6DC84 8006D084 8DA6000C */   lw        $a2, 0xC($t5)
    /* 6DC88 8006D088 10000001 */  b          .L8006D090
    /* 6DC8C 8006D08C 00000000 */   nop
  .L8006D090:
    /* 6DC90 8006D090 8FA90040 */  lw         $t1, 0x40($sp)
    /* 6DC94 8006D094 87AF003E */  lh         $t7, 0x3E($sp)
    /* 6DC98 8006D098 00095040 */  sll        $t2, $t1, 1
    /* 6DC9C 8006D09C 01EA7021 */  addu       $t6, $t7, $t2
    /* 6DCA0 8006D0A0 A7AE003E */  sh         $t6, 0x3E($sp)
    /* 6DCA4 8006D0A4 8FAB0030 */  lw         $t3, 0x30($sp)
    /* 6DCA8 8006D0A8 8FA80040 */  lw         $t0, 0x40($sp)
    /* 6DCAC 8006D0AC 01686023 */  subu       $t4, $t3, $t0
    /* 6DCB0 8006D0B0 AFAC0030 */  sw         $t4, 0x30($sp)
    /* 6DCB4 8006D0B4 8FB80050 */  lw         $t8, 0x50($sp)
    /* 6DCB8 8006D0B8 8F19007C */  lw         $t9, 0x7C($t8)
    /* 6DCBC 8006D0BC AFB90034 */  sw         $t9, 0x34($sp)
    /* 6DCC0 8006D0C0 8FAD0050 */  lw         $t5, 0x50($sp)
    /* 6DCC4 8006D0C4 8DA9007C */  lw         $t1, 0x7C($t5)
    /* 6DCC8 8006D0C8 8D2F0000 */  lw         $t7, 0x0($t1)
    /* 6DCCC 8006D0CC ADAF007C */  sw         $t7, 0x7C($t5)
    /* 6DCD0 8006D0D0 8FAA0050 */  lw         $t2, 0x50($sp)
    /* 6DCD4 8006D0D4 8D4E007C */  lw         $t6, 0x7C($t2)
    /* 6DCD8 8006D0D8 15C00003 */  bnez       $t6, .L8006D0E8
    /* 6DCDC 8006D0DC 00000000 */   nop
    /* 6DCE0 8006D0E0 8FAB0050 */  lw         $t3, 0x50($sp)
    /* 6DCE4 8006D0E4 AD600080 */  sw         $zero, 0x80($t3)
  .L8006D0E8:
    /* 6DCE8 8006D0E8 0C01915D */  jal        __n_freeParam
    /* 6DCEC 8006D0EC 8FA40034 */   lw        $a0, 0x34($sp)
    /* 6DCF0 8006D0F0 8FA80050 */  lw         $t0, 0x50($sp)
    /* 6DCF4 8006D0F4 8D0C007C */  lw         $t4, 0x7C($t0)
    /* 6DCF8 8006D0F8 1580FDE4 */  bnez       $t4, .L8006C88C
    /* 6DCFC 8006D0FC 00000000 */   nop
  .L8006D100:
    /* 6DD00 8006D100 8FB80054 */  lw         $t8, 0x54($sp)
    /* 6DD04 8006D104 8FA40050 */  lw         $a0, 0x50($sp)
    /* 6DD08 8006D108 27A5004E */  addiu      $a1, $sp, 0x4E
    /* 6DD0C 8006D10C 27A6003E */  addiu      $a2, $sp, 0x3E
    /* 6DD10 8006D110 8FA70030 */  lw         $a3, 0x30($sp)
    /* 6DD14 8006D114 0C01B4AA */  jal        _n_pullSubFrame
    /* 6DD18 8006D118 AFB80010 */   sw        $t8, 0x10($sp)
    /* 6DD1C 8006D11C AFA20054 */  sw         $v0, 0x54($sp)
    /* 6DD20 8006D120 8FB90050 */  lw         $t9, 0x50($sp)
    /* 6DD24 8006D124 8F290070 */  lw         $t1, 0x70($t9)
    /* 6DD28 8006D128 8F2F0074 */  lw         $t7, 0x74($t9)
    /* 6DD2C 8006D12C 01E9082A */  slt        $at, $t7, $t1
    /* 6DD30 8006D130 10200004 */  beqz       $at, .L8006D144
    /* 6DD34 8006D134 00000000 */   nop
    /* 6DD38 8006D138 8FAD0050 */  lw         $t5, 0x50($sp)
    /* 6DD3C 8006D13C 8DAA0074 */  lw         $t2, 0x74($t5)
    /* 6DD40 8006D140 ADAA0070 */  sw         $t2, 0x70($t5)
  .L8006D144:
    /* 6DD44 8006D144 10000003 */  b          .L8006D154
    /* 6DD48 8006D148 8FA20054 */   lw        $v0, 0x54($sp)
    /* 6DD4C 8006D14C 10000001 */  b          .L8006D154
    /* 6DD50 8006D150 00000000 */   nop
  .L8006D154:
    /* 6DD54 8006D154 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 6DD58 8006D158 27BD0058 */  addiu      $sp, $sp, 0x58
    /* 6DD5C 8006D15C 03E00008 */  jr         $ra
    /* 6DD60 8006D160 00000000 */   nop
endlabel n_alEnvmixerPull

/* libultra audio: adds an entry to a voice's parameter list. */
glabel n_alEnvmixerParam
    /* 6DD64 8006D164 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 6DD68 8006D168 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 6DD6C 8006D16C AFA40028 */  sw         $a0, 0x28($sp)
    /* 6DD70 8006D170 AFA5002C */  sw         $a1, 0x2C($sp)
    /* 6DD74 8006D174 AFA60030 */  sw         $a2, 0x30($sp)
    /* 6DD78 8006D178 AFB00018 */  sw         $s0, 0x18($sp)
    /* 6DD7C 8006D17C 8FAE0028 */  lw         $t6, 0x28($sp)
    /* 6DD80 8006D180 AFAE0024 */  sw         $t6, 0x24($sp)
    /* 6DD84 8006D184 8FB0002C */  lw         $s0, 0x2C($sp)
    /* 6DD88 8006D188 24010003 */  addiu      $at, $zero, 0x3
    /* 6DD8C 8006D18C 12010009 */  beq        $s0, $at, .L8006D1B4
    /* 6DD90 8006D190 00000000 */   nop
    /* 6DD94 8006D194 24010004 */  addiu      $at, $zero, 0x4
    /* 6DD98 8006D198 12010017 */  beq        $s0, $at, .L8006D1F8
    /* 6DD9C 8006D19C 00000000 */   nop
    /* 6DDA0 8006D1A0 24010009 */  addiu      $at, $zero, 0x9
    /* 6DDA4 8006D1A4 1201002C */  beq        $s0, $at, .L8006D258
    /* 6DDA8 8006D1A8 00000000 */   nop
    /* 6DDAC 8006D1AC 1000002F */  b          .L8006D26C
    /* 6DDB0 8006D1B0 00000000 */   nop
  .L8006D1B4:
    /* 6DDB4 8006D1B4 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 6DDB8 8006D1B8 8DF80080 */  lw         $t8, 0x80($t7)
    /* 6DDBC 8006D1BC 13000006 */  beqz       $t8, .L8006D1D8
    /* 6DDC0 8006D1C0 00000000 */   nop
    /* 6DDC4 8006D1C4 8FA80024 */  lw         $t0, 0x24($sp)
    /* 6DDC8 8006D1C8 8FB90030 */  lw         $t9, 0x30($sp)
    /* 6DDCC 8006D1CC 8D090080 */  lw         $t1, 0x80($t0)
    /* 6DDD0 8006D1D0 10000004 */  b          .L8006D1E4
    /* 6DDD4 8006D1D4 AD390000 */   sw        $t9, 0x0($t1)
  .L8006D1D8:
    /* 6DDD8 8006D1D8 8FAA0030 */  lw         $t2, 0x30($sp)
    /* 6DDDC 8006D1DC 8FAB0024 */  lw         $t3, 0x24($sp)
    /* 6DDE0 8006D1E0 AD6A007C */  sw         $t2, 0x7C($t3)
  .L8006D1E4:
    /* 6DDE4 8006D1E4 8FAC0030 */  lw         $t4, 0x30($sp)
    /* 6DDE8 8006D1E8 8FAD0024 */  lw         $t5, 0x24($sp)
    /* 6DDEC 8006D1EC ADAC0080 */  sw         $t4, 0x80($t5)
    /* 6DDF0 8006D1F0 10000024 */  b          .L8006D284
    /* 6DDF4 8006D1F4 00000000 */   nop
  .L8006D1F8:
    /* 6DDF8 8006D1F8 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 6DDFC 8006D1FC 240E0001 */  addiu      $t6, $zero, 0x1
    /* 6DE00 8006D200 ADEE0078 */  sw         $t6, 0x78($t7)
    /* 6DE04 8006D204 8FB80024 */  lw         $t8, 0x24($sp)
    /* 6DE08 8006D208 AF000084 */  sw         $zero, 0x84($t8)
    /* 6DE0C 8006D20C 8FB90024 */  lw         $t9, 0x24($sp)
    /* 6DE10 8006D210 24080001 */  addiu      $t0, $zero, 0x1
    /* 6DE14 8006D214 A728005A */  sh         $t0, 0x5A($t9)
    /* 6DE18 8006D218 8FA90024 */  lw         $t1, 0x24($sp)
    /* 6DE1C 8006D21C AD200074 */  sw         $zero, 0x74($t1)
    /* 6DE20 8006D220 44802000 */  mtc1       $zero, $f4
    /* 6DE24 8006D224 8FAA0024 */  lw         $t2, 0x24($sp)
    /* 6DE28 8006D228 E544004C */  swc1       $f4, 0x4C($t2)
    /* 6DE2C 8006D22C 8FAC0024 */  lw         $t4, 0x24($sp)
    /* 6DE30 8006D230 240B0001 */  addiu      $t3, $zero, 0x1
    /* 6DE34 8006D234 AD8B0050 */  sw         $t3, 0x50($t4)
    /* 6DE38 8006D238 8FAD0024 */  lw         $t5, 0x24($sp)
    /* 6DE3C 8006D23C ADA00048 */  sw         $zero, 0x48($t5)
    /* 6DE40 8006D240 8FA40024 */  lw         $a0, 0x24($sp)
    /* 6DE44 8006D244 24050004 */  addiu      $a1, $zero, 0x4
    /* 6DE48 8006D248 0C01DDF6 */  jal        n_alFilterParam
    /* 6DE4C 8006D24C 8FA60030 */   lw        $a2, 0x30($sp)
    /* 6DE50 8006D250 1000000C */  b          .L8006D284
    /* 6DE54 8006D254 00000000 */   nop
  .L8006D258:
    /* 6DE58 8006D258 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 6DE5C 8006D25C 240E0001 */  addiu      $t6, $zero, 0x1
    /* 6DE60 8006D260 ADEE0084 */  sw         $t6, 0x84($t7)
    /* 6DE64 8006D264 10000007 */  b          .L8006D284
    /* 6DE68 8006D268 00000000 */   nop
  .L8006D26C:
    /* 6DE6C 8006D26C 8FA40024 */  lw         $a0, 0x24($sp)
    /* 6DE70 8006D270 8FA5002C */  lw         $a1, 0x2C($sp)
    /* 6DE74 8006D274 0C01DDF6 */  jal        n_alFilterParam
    /* 6DE78 8006D278 8FA60030 */   lw        $a2, 0x30($sp)
    /* 6DE7C 8006D27C 10000001 */  b          .L8006D284
    /* 6DE80 8006D280 00000000 */   nop
  .L8006D284:
    /* 6DE84 8006D284 10000003 */  b          .L8006D294
    /* 6DE88 8006D288 00001025 */   or        $v0, $zero, $zero
    /* 6DE8C 8006D28C 10000001 */  b          .L8006D294
    /* 6DE90 8006D290 00000000 */   nop
  .L8006D294:
    /* 6DE94 8006D294 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 6DE98 8006D298 8FB00018 */  lw         $s0, 0x18($sp)
    /* 6DE9C 8006D29C 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 6DEA0 8006D2A0 03E00008 */  jr         $ra
    /* 6DEA4 8006D2A4 00000000 */   nop
endlabel n_alEnvmixerParam

/* libultra audio: mixes a part of a frame with the present envelope. */
glabel _n_pullSubFrame
    /* 6DEA8 8006D2A8 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 6DEAC 8006D2AC AFBF0014 */  sw         $ra, 0x14($sp)
    /* 6DEB0 8006D2B0 AFA40038 */  sw         $a0, 0x38($sp)
    /* 6DEB4 8006D2B4 AFA5003C */  sw         $a1, 0x3C($sp)
    /* 6DEB8 8006D2B8 AFA60040 */  sw         $a2, 0x40($sp)
    /* 6DEBC 8006D2BC AFA70044 */  sw         $a3, 0x44($sp)
    /* 6DEC0 8006D2C0 8FAE0048 */  lw         $t6, 0x48($sp)
    /* 6DEC4 8006D2C4 AFAE0034 */  sw         $t6, 0x34($sp)
    /* 6DEC8 8006D2C8 8FAF0038 */  lw         $t7, 0x38($sp)
    /* 6DECC 8006D2CC AFAF0030 */  sw         $t7, 0x30($sp)
    /* 6DED0 8006D2D0 8FB80030 */  lw         $t8, 0x30($sp)
    /* 6DED4 8006D2D4 24010001 */  addiu      $at, $zero, 0x1
    /* 6DED8 8006D2D8 8F190084 */  lw         $t9, 0x84($t8)
    /* 6DEDC 8006D2DC 17210004 */  bne        $t9, $at, .L8006D2F0
    /* 6DEE0 8006D2E0 00000000 */   nop
    /* 6DEE4 8006D2E4 8FA80044 */  lw         $t0, 0x44($sp)
    /* 6DEE8 8006D2E8 15000003 */  bnez       $t0, .L8006D2F8
    /* 6DEEC 8006D2EC 00000000 */   nop
  .L8006D2F0:
    /* 6DEF0 8006D2F0 100000A2 */  b          .L8006D57C
    /* 6DEF4 8006D2F4 8FA20034 */   lw        $v0, 0x34($sp)
  .L8006D2F8:
    /* 6DEF8 8006D2F8 8FA40030 */  lw         $a0, 0x30($sp)
    /* 6DEFC 8006D2FC 8FA5003C */  lw         $a1, 0x3C($sp)
    /* 6DF00 8006D300 8FA60044 */  lw         $a2, 0x44($sp)
    /* 6DF04 8006D304 0C01DD38 */  jal        n_alFilterPull
    /* 6DF08 8006D308 8FA70048 */   lw        $a3, 0x48($sp)
    /* 6DF0C 8006D30C AFA20034 */  sw         $v0, 0x34($sp)
    /* 6DF10 8006D310 8FA90030 */  lw         $t1, 0x30($sp)
    /* 6DF14 8006D314 8D2A0078 */  lw         $t2, 0x78($t1)
    /* 6DF18 8006D318 11400080 */  beqz       $t2, .L8006D51C
    /* 6DF1C 8006D31C 00000000 */   nop
    /* 6DF20 8006D320 8FAB0030 */  lw         $t3, 0x30($sp)
    /* 6DF24 8006D324 AD600078 */  sw         $zero, 0x78($t3)
    /* 6DF28 8006D328 8FAC0030 */  lw         $t4, 0x30($sp)
    /* 6DF2C 8006D32C 3C0F8009 */  lui        $t7, %hi(D_80093970)
    /* 6DF30 8006D330 858D0058 */  lh         $t5, 0x58($t4)
    /* 6DF34 8006D334 8598005A */  lh         $t8, 0x5A($t4)
    /* 6DF38 8006D338 000D7040 */  sll        $t6, $t5, 1
    /* 6DF3C 8006D33C 01EE7821 */  addu       $t7, $t7, $t6
    /* 6DF40 8006D340 85EF3970 */  lh         $t7, %lo(D_80093970)($t7)
    /* 6DF44 8006D344 01F80019 */  multu      $t7, $t8
    /* 6DF48 8006D348 0000C812 */  mflo       $t9
    /* 6DF4C 8006D34C 001943C3 */  sra        $t0, $t9, 15
    /* 6DF50 8006D350 A5880068 */  sh         $t0, 0x68($t4)
    /* 6DF54 8006D354 8FA90030 */  lw         $t1, 0x30($sp)
    /* 6DF58 8006D358 852A005C */  lh         $t2, 0x5C($t1)
    /* 6DF5C 8006D35C 852B0068 */  lh         $t3, 0x68($t1)
    /* 6DF60 8006D360 8D260074 */  lw         $a2, 0x74($t1)
    /* 6DF64 8006D364 448A2000 */  mtc1       $t2, $f4
    /* 6DF68 8006D368 448B3000 */  mtc1       $t3, $f6
    /* 6DF6C 8006D36C 25270064 */  addiu      $a3, $t1, 0x64
    /* 6DF70 8006D370 46802320 */  cvt.s.w    $f12, $f4
    /* 6DF74 8006D374 0C01B563 */  jal        _n_getRate
    /* 6DF78 8006D378 468033A0 */   cvt.s.w   $f14, $f6
    /* 6DF7C 8006D37C 8FAD0030 */  lw         $t5, 0x30($sp)
    /* 6DF80 8006D380 A5A20066 */  sh         $v0, 0x66($t5)
    /* 6DF84 8006D384 8FAE0030 */  lw         $t6, 0x30($sp)
    /* 6DF88 8006D388 3C088009 */  lui        $t0, %hi(D_80093A6E)
    /* 6DF8C 8006D38C 85CF0058 */  lh         $t7, 0x58($t6)
    /* 6DF90 8006D390 85CC005A */  lh         $t4, 0x5A($t6)
    /* 6DF94 8006D394 000FC023 */  negu       $t8, $t7
    /* 6DF98 8006D398 0018C840 */  sll        $t9, $t8, 1
    /* 6DF9C 8006D39C 01194021 */  addu       $t0, $t0, $t9
    /* 6DFA0 8006D3A0 85083A6E */  lh         $t0, %lo(D_80093A6E)($t0)
    /* 6DFA4 8006D3A4 010C0019 */  multu      $t0, $t4
    /* 6DFA8 8006D3A8 00005012 */  mflo       $t2
    /* 6DFAC 8006D3AC 000A5BC3 */  sra        $t3, $t2, 15
    /* 6DFB0 8006D3B0 A5CB006E */  sh         $t3, 0x6E($t6)
    /* 6DFB4 8006D3B4 8FA90030 */  lw         $t1, 0x30($sp)
    /* 6DFB8 8006D3B8 852D005E */  lh         $t5, 0x5E($t1)
    /* 6DFBC 8006D3BC 852F006E */  lh         $t7, 0x6E($t1)
    /* 6DFC0 8006D3C0 8D260074 */  lw         $a2, 0x74($t1)
    /* 6DFC4 8006D3C4 448D4000 */  mtc1       $t5, $f8
    /* 6DFC8 8006D3C8 448F5000 */  mtc1       $t7, $f10
    /* 6DFCC 8006D3CC 2527006A */  addiu      $a3, $t1, 0x6A
    /* 6DFD0 8006D3D0 46804320 */  cvt.s.w    $f12, $f8
    /* 6DFD4 8006D3D4 0C01B563 */  jal        _n_getRate
    /* 6DFD8 8006D3D8 468053A0 */   cvt.s.w   $f14, $f10
    /* 6DFDC 8006D3DC 8FB80030 */  lw         $t8, 0x30($sp)
    /* 6DFE0 8006D3E0 A702006C */  sh         $v0, 0x6C($t8)
    /* 6DFE4 8006D3E4 8FB90034 */  lw         $t9, 0x34($sp)
    /* 6DFE8 8006D3E8 27280008 */  addiu      $t0, $t9, 0x8
    /* 6DFEC 8006D3EC AFA80034 */  sw         $t0, 0x34($sp)
    /* 6DFF0 8006D3F0 AFB9002C */  sw         $t9, 0x2C($sp)
    /* 6DFF4 8006D3F4 8FAC0030 */  lw         $t4, 0x30($sp)
    /* 6DFF8 8006D3F8 8FAD002C */  lw         $t5, 0x2C($sp)
    /* 6DFFC 8006D3FC 3C010906 */  lui        $at, (0x9060000 >> 16)
    /* 6E000 8006D400 858A005C */  lh         $t2, 0x5C($t4)
    /* 6E004 8006D404 314BFFFF */  andi       $t3, $t2, 0xFFFF
    /* 6E008 8006D408 01617025 */  or         $t6, $t3, $at
    /* 6E00C 8006D40C ADAE0000 */  sw         $t6, 0x0($t5)
    /* 6E010 8006D410 8FAF0030 */  lw         $t7, 0x30($sp)
    /* 6E014 8006D414 8FAB002C */  lw         $t3, 0x2C($sp)
    /* 6E018 8006D418 85E90060 */  lh         $t1, 0x60($t7)
    /* 6E01C 8006D41C 85E80062 */  lh         $t0, 0x62($t7)
    /* 6E020 8006D420 3138FFFF */  andi       $t8, $t1, 0xFFFF
    /* 6E024 8006D424 0018CC00 */  sll        $t9, $t8, 16
    /* 6E028 8006D428 310CFFFF */  andi       $t4, $t0, 0xFFFF
    /* 6E02C 8006D42C 032C5025 */  or         $t2, $t9, $t4
    /* 6E030 8006D430 AD6A0004 */  sw         $t2, 0x4($t3)
    /* 6E034 8006D434 8FAE0034 */  lw         $t6, 0x34($sp)
    /* 6E038 8006D438 25CD0008 */  addiu      $t5, $t6, 0x8
    /* 6E03C 8006D43C AFAD0034 */  sw         $t5, 0x34($sp)
    /* 6E040 8006D440 AFAE0028 */  sw         $t6, 0x28($sp)
    /* 6E044 8006D444 8FA90030 */  lw         $t1, 0x30($sp)
    /* 6E048 8006D448 8FB90028 */  lw         $t9, 0x28($sp)
    /* 6E04C 8006D44C 3C010904 */  lui        $at, (0x9040000 >> 16)
    /* 6E050 8006D450 8538006E */  lh         $t8, 0x6E($t1)
    /* 6E054 8006D454 330FFFFF */  andi       $t7, $t8, 0xFFFF
    /* 6E058 8006D458 01E14025 */  or         $t0, $t7, $at
    /* 6E05C 8006D45C AF280000 */  sw         $t0, 0x0($t9)
    /* 6E060 8006D460 8FAC0030 */  lw         $t4, 0x30($sp)
    /* 6E064 8006D464 8FAF0028 */  lw         $t7, 0x28($sp)
    /* 6E068 8006D468 858A006C */  lh         $t2, 0x6C($t4)
    /* 6E06C 8006D46C 958D006A */  lhu        $t5, 0x6A($t4)
    /* 6E070 8006D470 314BFFFF */  andi       $t3, $t2, 0xFFFF
    /* 6E074 8006D474 000B7400 */  sll        $t6, $t3, 16
    /* 6E078 8006D478 31A9FFFF */  andi       $t1, $t5, 0xFFFF
    /* 6E07C 8006D47C 01C9C025 */  or         $t8, $t6, $t1
    /* 6E080 8006D480 ADF80004 */  sw         $t8, 0x4($t7)
    /* 6E084 8006D484 8FA80034 */  lw         $t0, 0x34($sp)
    /* 6E088 8006D488 25190008 */  addiu      $t9, $t0, 0x8
    /* 6E08C 8006D48C AFB90034 */  sw         $t9, 0x34($sp)
    /* 6E090 8006D490 AFA80024 */  sw         $t0, 0x24($sp)
    /* 6E094 8006D494 8FAA0030 */  lw         $t2, 0x30($sp)
    /* 6E098 8006D498 8FAE0024 */  lw         $t6, 0x24($sp)
    /* 6E09C 8006D49C 3C010900 */  lui        $at, (0x9000000 >> 16)
    /* 6E0A0 8006D4A0 854B0068 */  lh         $t3, 0x68($t2)
    /* 6E0A4 8006D4A4 316CFFFF */  andi       $t4, $t3, 0xFFFF
    /* 6E0A8 8006D4A8 01816825 */  or         $t5, $t4, $at
    /* 6E0AC 8006D4AC ADCD0000 */  sw         $t5, 0x0($t6)
    /* 6E0B0 8006D4B0 8FA90030 */  lw         $t1, 0x30($sp)
    /* 6E0B4 8006D4B4 8FAC0024 */  lw         $t4, 0x24($sp)
    /* 6E0B8 8006D4B8 85380066 */  lh         $t8, 0x66($t1)
    /* 6E0BC 8006D4BC 95390064 */  lhu        $t9, 0x64($t1)
    /* 6E0C0 8006D4C0 330FFFFF */  andi       $t7, $t8, 0xFFFF
    /* 6E0C4 8006D4C4 000F4400 */  sll        $t0, $t7, 16
    /* 6E0C8 8006D4C8 332AFFFF */  andi       $t2, $t9, 0xFFFF
    /* 6E0CC 8006D4CC 010A5825 */  or         $t3, $t0, $t2
    /* 6E0D0 8006D4D0 AD8B0004 */  sw         $t3, 0x4($t4)
    /* 6E0D4 8006D4D4 8FAD0034 */  lw         $t5, 0x34($sp)
    /* 6E0D8 8006D4D8 25AE0008 */  addiu      $t6, $t5, 0x8
    /* 6E0DC 8006D4DC AFAE0034 */  sw         $t6, 0x34($sp)
    /* 6E0E0 8006D4E0 AFAD0020 */  sw         $t5, 0x20($sp)
    /* 6E0E4 8006D4E4 8FB80030 */  lw         $t8, 0x30($sp)
    /* 6E0E8 8006D4E8 8FA80020 */  lw         $t0, 0x20($sp)
    /* 6E0EC 8006D4EC 3C010301 */  lui        $at, (0x3010000 >> 16)
    /* 6E0F0 8006D4F0 870F005E */  lh         $t7, 0x5E($t8)
    /* 6E0F4 8006D4F4 31E9FFFF */  andi       $t1, $t7, 0xFFFF
    /* 6E0F8 8006D4F8 0121C825 */  or         $t9, $t1, $at
    /* 6E0FC 8006D4FC AD190000 */  sw         $t9, 0x0($t0)
    /* 6E100 8006D500 8FAA0030 */  lw         $t2, 0x30($sp)
    /* 6E104 8006D504 0C01F7A0 */  jal        osVirtualToPhysical
    /* 6E108 8006D508 8D440054 */   lw        $a0, 0x54($t2)
    /* 6E10C 8006D50C 8FAB0020 */  lw         $t3, 0x20($sp)
    /* 6E110 8006D510 AD620004 */  sw         $v0, 0x4($t3)
    /* 6E114 8006D514 1000000D */  b          .L8006D54C
    /* 6E118 8006D518 00000000 */   nop
  .L8006D51C:
    /* 6E11C 8006D51C 8FAC0034 */  lw         $t4, 0x34($sp)
    /* 6E120 8006D520 258D0008 */  addiu      $t5, $t4, 0x8
    /* 6E124 8006D524 AFAD0034 */  sw         $t5, 0x34($sp)
    /* 6E128 8006D528 AFAC001C */  sw         $t4, 0x1C($sp)
    /* 6E12C 8006D52C 8FB8001C */  lw         $t8, 0x1C($sp)
    /* 6E130 8006D530 3C0E0300 */  lui        $t6, (0x3000000 >> 16)
    /* 6E134 8006D534 AF0E0000 */  sw         $t6, 0x0($t8)
    /* 6E138 8006D538 8FAF0030 */  lw         $t7, 0x30($sp)
    /* 6E13C 8006D53C 0C01F7A0 */  jal        osVirtualToPhysical
    /* 6E140 8006D540 8DE40054 */   lw        $a0, 0x54($t7)
    /* 6E144 8006D544 8FA9001C */  lw         $t1, 0x1C($sp)
    /* 6E148 8006D548 AD220004 */  sw         $v0, 0x4($t1)
  .L8006D54C:
    /* 6E14C 8006D54C 8FB9003C */  lw         $t9, 0x3C($sp)
    /* 6E150 8006D550 87280000 */  lh         $t0, 0x0($t9)
    /* 6E154 8006D554 250A0170 */  addiu      $t2, $t0, 0x170
    /* 6E158 8006D558 A72A0000 */  sh         $t2, 0x0($t9)
    /* 6E15C 8006D55C 8FAB0030 */  lw         $t3, 0x30($sp)
    /* 6E160 8006D560 8D6C0070 */  lw         $t4, 0x70($t3)
    /* 6E164 8006D564 258D00B8 */  addiu      $t5, $t4, 0xB8
    /* 6E168 8006D568 AD6D0070 */  sw         $t5, 0x70($t3)
    /* 6E16C 8006D56C 10000003 */  b          .L8006D57C
    /* 6E170 8006D570 8FA20034 */   lw        $v0, 0x34($sp)
    /* 6E174 8006D574 10000001 */  b          .L8006D57C
    /* 6E178 8006D578 00000000 */   nop
  .L8006D57C:
    /* 6E17C 8006D57C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 6E180 8006D580 27BD0038 */  addiu      $sp, $sp, 0x38
    /* 6E184 8006D584 03E00008 */  jr         $ra
    /* 6E188 8006D588 00000000 */   nop
endlabel _n_pullSubFrame

/* libultra audio: volume step for the sound chip. */
glabel _n_getRate
    /* 6E18C 8006D58C 27BDFFF0 */  addiu      $sp, $sp, -0x10
    /* 6E190 8006D590 14C0000E */  bnez       $a2, .L8006D5CC
    /* 6E194 8006D594 00000000 */   nop
    /* 6E198 8006D598 460E603E */  c.le.s     $f12, $f14
    /* 6E19C 8006D59C 00000000 */  nop
    /* 6E1A0 8006D5A0 45000007 */  bc1f       .L8006D5C0
    /* 6E1A4 8006D5A4 00000000 */   nop
    /* 6E1A8 8006D5A8 340EFFFF */  ori        $t6, $zero, 0xFFFF
    /* 6E1AC 8006D5AC A4EE0000 */  sh         $t6, 0x0($a3)
    /* 6E1B0 8006D5B0 10000078 */  b          .L8006D794
    /* 6E1B4 8006D5B4 24027FFF */   addiu     $v0, $zero, 0x7FFF
    /* 6E1B8 8006D5B8 10000004 */  b          .L8006D5CC
    /* 6E1BC 8006D5BC 00000000 */   nop
  .L8006D5C0:
    /* 6E1C0 8006D5C0 A4E00000 */  sh         $zero, 0x0($a3)
    /* 6E1C4 8006D5C4 10000073 */  b          .L8006D794
    /* 6E1C8 8006D5C8 24028000 */   addiu     $v0, $zero, -0x8000
  .L8006D5CC:
    /* 6E1CC 8006D5CC 44863000 */  mtc1       $a2, $f6
    /* 6E1D0 8006D5D0 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 6E1D4 8006D5D4 44812000 */  mtc1       $at, $f4
    /* 6E1D8 8006D5D8 46803220 */  cvt.s.w    $f8, $f6
    /* 6E1DC 8006D5DC 46082283 */  div.s      $f10, $f4, $f8
    /* 6E1E0 8006D5E0 E7AA0008 */  swc1       $f10, 0x8($sp)
    /* 6E1E4 8006D5E4 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 6E1E8 8006D5E8 44818000 */  mtc1       $at, $f16
    /* 6E1EC 8006D5EC 00000000 */  nop
    /* 6E1F0 8006D5F0 4610703C */  c.lt.s     $f14, $f16
    /* 6E1F4 8006D5F4 00000000 */  nop
    /* 6E1F8 8006D5F8 45000004 */  bc1f       .L8006D60C
    /* 6E1FC 8006D5FC 00000000 */   nop
    /* 6E200 8006D600 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 6E204 8006D604 44817000 */  mtc1       $at, $f14
    /* 6E208 8006D608 00000000 */  nop
  .L8006D60C:
    /* 6E20C 8006D60C 44809000 */  mtc1       $zero, $f18
    /* 6E210 8006D610 00000000 */  nop
    /* 6E214 8006D614 4612603E */  c.le.s     $f12, $f18
    /* 6E218 8006D618 00000000 */  nop
    /* 6E21C 8006D61C 45000004 */  bc1f       .L8006D630
    /* 6E220 8006D620 00000000 */   nop
    /* 6E224 8006D624 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 6E228 8006D628 44816000 */  mtc1       $at, $f12
    /* 6E22C 8006D62C 00000000 */  nop
  .L8006D630:
    /* 6E230 8006D630 460C7181 */  sub.s      $f6, $f14, $f12
    /* 6E234 8006D634 C7A40008 */  lwc1       $f4, 0x8($sp)
    /* 6E238 8006D638 3C014100 */  lui        $at, (0x41000000 >> 16)
    /* 6E23C 8006D63C 44815000 */  mtc1       $at, $f10
    /* 6E240 8006D640 46043202 */  mul.s      $f8, $f6, $f4
    /* 6E244 8006D644 00000000 */  nop
    /* 6E248 8006D648 460A4402 */  mul.s      $f16, $f8, $f10
    /* 6E24C 8006D64C E7B00004 */  swc1       $f16, 0x4($sp)
    /* 6E250 8006D650 C7B20004 */  lwc1       $f18, 0x4($sp)
    /* 6E254 8006D654 4600918D */  trunc.w.s  $f6, $f18
    /* 6E258 8006D658 44183000 */  mfc1       $t8, $f6
    /* 6E25C 8006D65C 00000000 */  nop
    /* 6E260 8006D660 A7B8000E */  sh         $t8, 0xE($sp)
    /* 6E264 8006D664 87B9000E */  lh         $t9, 0xE($sp)
    /* 6E268 8006D668 C7A40004 */  lwc1       $f4, 0x4($sp)
    /* 6E26C 8006D66C 44994000 */  mtc1       $t9, $f8
    /* 6E270 8006D670 00000000 */  nop
    /* 6E274 8006D674 468042A0 */  cvt.s.w    $f10, $f8
    /* 6E278 8006D678 460A2401 */  sub.s      $f16, $f4, $f10
    /* 6E27C 8006D67C E7B00000 */  swc1       $f16, 0x0($sp)
    /* 6E280 8006D680 87A8000E */  lh         $t0, 0xE($sp)
    /* 6E284 8006D684 2509FFFF */  addiu      $t1, $t0, -0x1
    /* 6E288 8006D688 A7A9000E */  sh         $t1, 0xE($sp)
    /* 6E28C 8006D68C 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 6E290 8006D690 44813000 */  mtc1       $at, $f6
    /* 6E294 8006D694 C7B20000 */  lwc1       $f18, 0x0($sp)
    /* 6E298 8006D698 46069200 */  add.s      $f8, $f18, $f6
    /* 6E29C 8006D69C E7A80000 */  swc1       $f8, 0x0($sp)
    /* 6E2A0 8006D6A0 C7A40000 */  lwc1       $f4, 0x0($sp)
    /* 6E2A4 8006D6A4 4600228D */  trunc.w.s  $f10, $f4
    /* 6E2A8 8006D6A8 440B5000 */  mfc1       $t3, $f10
    /* 6E2AC 8006D6AC 00000000 */  nop
    /* 6E2B0 8006D6B0 A7AB000C */  sh         $t3, 0xC($sp)
    /* 6E2B4 8006D6B4 87AC000E */  lh         $t4, 0xE($sp)
    /* 6E2B8 8006D6B8 87AD000C */  lh         $t5, 0xC($sp)
    /* 6E2BC 8006D6BC 018D7021 */  addu       $t6, $t4, $t5
    /* 6E2C0 8006D6C0 A7AE000E */  sh         $t6, 0xE($sp)
    /* 6E2C4 8006D6C4 87AF000C */  lh         $t7, 0xC($sp)
    /* 6E2C8 8006D6C8 C7B00000 */  lwc1       $f16, 0x0($sp)
    /* 6E2CC 8006D6CC 448F9000 */  mtc1       $t7, $f18
    /* 6E2D0 8006D6D0 00000000 */  nop
    /* 6E2D4 8006D6D4 468091A0 */  cvt.s.w    $f6, $f18
    /* 6E2D8 8006D6D8 46068201 */  sub.s      $f8, $f16, $f6
    /* 6E2DC 8006D6DC E7A80000 */  swc1       $f8, 0x0($sp)
    /* 6E2E0 8006D6E0 3C01800A */  lui        $at, %hi(D_8009BAE4)
    /* 6E2E4 8006D6E4 C424BAE4 */  lwc1       $f4, %lo(D_8009BAE4)($at)
    /* 6E2E8 8006D6E8 C7AA0000 */  lwc1       $f10, 0x0($sp)
    /* 6E2EC 8006D6EC 24190001 */  addiu      $t9, $zero, 0x1
    /* 6E2F0 8006D6F0 460A2482 */  mul.s      $f18, $f4, $f10
    /* 6E2F4 8006D6F4 4458F800 */  cfc1       $t8, $31
    /* 6E2F8 8006D6F8 44D9F800 */  ctc1       $t9, $31
    /* 6E2FC 8006D6FC 00000000 */  nop
    /* 6E300 8006D700 46009424 */  cvt.w.s    $f16, $f18
    /* 6E304 8006D704 4459F800 */  cfc1       $t9, $31
    /* 6E308 8006D708 00000000 */  nop
    /* 6E30C 8006D70C 33210004 */  andi       $at, $t9, 0x4
    /* 6E310 8006D710 33390078 */  andi       $t9, $t9, 0x78
    /* 6E314 8006D714 13200014 */  beqz       $t9, .L8006D768
    /* 6E318 8006D718 00000000 */   nop
    /* 6E31C 8006D71C 3C014F00 */  lui        $at, (0x4F000000 >> 16)
    /* 6E320 8006D720 44818000 */  mtc1       $at, $f16
    /* 6E324 8006D724 24190001 */  addiu      $t9, $zero, 0x1
    /* 6E328 8006D728 46109401 */  sub.s      $f16, $f18, $f16
    /* 6E32C 8006D72C 44D9F800 */  ctc1       $t9, $31
    /* 6E330 8006D730 00000000 */  nop
    /* 6E334 8006D734 46008424 */  cvt.w.s    $f16, $f16
    /* 6E338 8006D738 4459F800 */  cfc1       $t9, $31
    /* 6E33C 8006D73C 00000000 */  nop
    /* 6E340 8006D740 33210004 */  andi       $at, $t9, 0x4
    /* 6E344 8006D744 33390078 */  andi       $t9, $t9, 0x78
    /* 6E348 8006D748 17200005 */  bnez       $t9, .L8006D760
    /* 6E34C 8006D74C 00000000 */   nop
    /* 6E350 8006D750 44198000 */  mfc1       $t9, $f16
    /* 6E354 8006D754 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 6E358 8006D758 10000007 */  b          .L8006D778
    /* 6E35C 8006D75C 0321C825 */   or        $t9, $t9, $at
  .L8006D760:
    /* 6E360 8006D760 10000005 */  b          .L8006D778
    /* 6E364 8006D764 2419FFFF */   addiu     $t9, $zero, -0x1
  .L8006D768:
    /* 6E368 8006D768 44198000 */  mfc1       $t9, $f16
    /* 6E36C 8006D76C 00000000 */  nop
    /* 6E370 8006D770 0720FFFB */  bltz       $t9, .L8006D760
    /* 6E374 8006D774 00000000 */   nop
  .L8006D778:
    /* 6E378 8006D778 44D8F800 */  ctc1       $t8, $31
    /* 6E37C 8006D77C A4F90000 */  sh         $t9, 0x0($a3)
    /* 6E380 8006D780 00000000 */  nop
    /* 6E384 8006D784 10000003 */  b          .L8006D794
    /* 6E388 8006D788 87A2000E */   lh        $v0, 0xE($sp)
    /* 6E38C 8006D78C 10000001 */  b          .L8006D794
    /* 6E390 8006D790 00000000 */   nop
  .L8006D794:
    /* 6E394 8006D794 03E00008 */  jr         $ra
    /* 6E398 8006D798 27BD0010 */   addiu     $sp, $sp, 0x10
endlabel _n_getRate

/* libultra audio: volume after a number of samples. */
glabel _n_getVol
    /* 6E39C 8006D79C 00042400 */  sll        $a0, $a0, 16
    /* 6E3A0 8006D7A0 00063400 */  sll        $a2, $a2, 16
    /* 6E3A4 8006D7A4 00063403 */  sra        $a2, $a2, 16
    /* 6E3A8 8006D7A8 00042403 */  sra        $a0, $a0, 16
    /* 6E3AC 8006D7AC 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 6E3B0 8006D7B0 30E7FFFF */  andi       $a3, $a3, 0xFFFF
    /* 6E3B4 8006D7B4 000528C3 */  sra        $a1, $a1, 3
    /* 6E3B8 8006D7B8 14A00003 */  bnez       $a1, .L8006D7C8
    /* 6E3BC 8006D7BC 00000000 */   nop
    /* 6E3C0 8006D7C0 10000015 */  b          .L8006D818
    /* 6E3C4 8006D7C4 00801025 */   or        $v0, $a0, $zero
  .L8006D7C8:
    /* 6E3C8 8006D7C8 00E50019 */  multu      $a3, $a1
    /* 6E3CC 8006D7CC 00007012 */  mflo       $t6
    /* 6E3D0 8006D7D0 AFAE0004 */  sw         $t6, 0x4($sp)
    /* 6E3D4 8006D7D4 00000000 */  nop
    /* 6E3D8 8006D7D8 8FAF0004 */  lw         $t7, 0x4($sp)
    /* 6E3DC 8006D7DC 000FC403 */  sra        $t8, $t7, 16
    /* 6E3E0 8006D7E0 AFB80004 */  sw         $t8, 0x4($sp)
    /* 6E3E4 8006D7E4 00C50019 */  multu      $a2, $a1
    /* 6E3E8 8006D7E8 8FB90004 */  lw         $t9, 0x4($sp)
    /* 6E3EC 8006D7EC 00004012 */  mflo       $t0
    /* 6E3F0 8006D7F0 03284821 */  addu       $t1, $t9, $t0
    /* 6E3F4 8006D7F4 AFA90004 */  sw         $t1, 0x4($sp)
    /* 6E3F8 8006D7F8 8FAA0004 */  lw         $t2, 0x4($sp)
    /* 6E3FC 8006D7FC 008A2021 */  addu       $a0, $a0, $t2
    /* 6E400 8006D800 00042400 */  sll        $a0, $a0, 16
    /* 6E404 8006D804 00042403 */  sra        $a0, $a0, 16
    /* 6E408 8006D808 10000003 */  b          .L8006D818
    /* 6E40C 8006D80C 00801025 */   or        $v0, $a0, $zero
    /* 6E410 8006D810 10000001 */  b          .L8006D818
    /* 6E414 8006D814 00000000 */   nop
  .L8006D818:
    /* 6E418 8006D818 03E00008 */  jr         $ra
    /* 6E41C 8006D81C 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel _n_getVol

/* Fills the sine windows, powers and Huffman tables of the Layer 3 decoder. */
glabel mpegInitTables
    /* 6E420 8006D820 27BDFDA0 */  addiu      $sp, $sp, -0x260
    /* 6E424 8006D824 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 6E428 8006D828 240E0001 */  addiu      $t6, $zero, 0x1
    /* 6E42C 8006D82C AFAE0250 */  sw         $t6, 0x250($sp)
    /* 6E430 8006D830 3C18800A */  lui        $t8, %hi(D_800A2084)
    /* 6E434 8006D834 27182084 */  addiu      $t8, $t8, %lo(D_800A2084)
    /* 6E438 8006D838 8F080000 */  lw         $t0, 0x0($t8)
    /* 6E43C 8006D83C 8F190004 */  lw         $t9, 0x4($t8)
    /* 6E440 8006D840 27AF0238 */  addiu      $t7, $sp, 0x238
    /* 6E444 8006D844 ADE80000 */  sw         $t0, 0x0($t7)
    /* 6E448 8006D848 ADF90004 */  sw         $t9, 0x4($t7)
    /* 6E44C 8006D84C AFA00224 */  sw         $zero, 0x224($sp)
    /* 6E450 8006D850 AFA0025C */  sw         $zero, 0x25C($sp)
  .L8006D854:
    /* 6E454 8006D854 8FA9025C */  lw         $t1, 0x25C($sp)
    /* 6E458 8006D858 3C013F00 */  lui        $at, (0x3F000000 >> 16)
    /* 6E45C 8006D85C 44814000 */  mtc1       $at, $f8
    /* 6E460 8006D860 44892000 */  mtc1       $t1, $f4
    /* 6E464 8006D864 3C01800A */  lui        $at, %hi(D_800A2204)
    /* 6E468 8006D868 C4302204 */  lwc1       $f16, %lo(D_800A2204)($at)
    /* 6E46C 8006D86C 468021A0 */  cvt.s.w    $f6, $f4
    /* 6E470 8006D870 46083280 */  add.s      $f10, $f6, $f8
    /* 6E474 8006D874 46105302 */  mul.s      $f12, $f10, $f16
    /* 6E478 8006D878 0C01C95C */  jal        amSin
    /* 6E47C 8006D87C 00000000 */   nop
    /* 6E480 8006D880 8FAA025C */  lw         $t2, 0x25C($sp)
    /* 6E484 8006D884 3C01800C */  lui        $at, %hi(D_800BFF80)
    /* 6E488 8006D888 000A5880 */  sll        $t3, $t2, 2
    /* 6E48C 8006D88C 002B0821 */  addu       $at, $at, $t3
    /* 6E490 8006D890 E420FF80 */  swc1       $f0, %lo(D_800BFF80)($at)
    /* 6E494 8006D894 8FAC025C */  lw         $t4, 0x25C($sp)
    /* 6E498 8006D898 258D0001 */  addiu      $t5, $t4, 0x1
    /* 6E49C 8006D89C 29A10024 */  slti       $at, $t5, 0x24
    /* 6E4A0 8006D8A0 1420FFEC */  bnez       $at, .L8006D854
    /* 6E4A4 8006D8A4 AFAD025C */   sw        $t5, 0x25C($sp)
    /* 6E4A8 8006D8A8 AFA0025C */  sw         $zero, 0x25C($sp)
  .L8006D8AC:
    /* 6E4AC 8006D8AC 8FAE025C */  lw         $t6, 0x25C($sp)
    /* 6E4B0 8006D8B0 3C013F00 */  lui        $at, (0x3F000000 >> 16)
    /* 6E4B4 8006D8B4 44813000 */  mtc1       $at, $f6
    /* 6E4B8 8006D8B8 448E9000 */  mtc1       $t6, $f18
    /* 6E4BC 8006D8BC 3C01800A */  lui        $at, %hi(D_800A2208)
    /* 6E4C0 8006D8C0 C42A2208 */  lwc1       $f10, %lo(D_800A2208)($at)
    /* 6E4C4 8006D8C4 46809120 */  cvt.s.w    $f4, $f18
    /* 6E4C8 8006D8C8 46062200 */  add.s      $f8, $f4, $f6
    /* 6E4CC 8006D8CC 460A4302 */  mul.s      $f12, $f8, $f10
    /* 6E4D0 8006D8D0 0C01C95C */  jal        amSin
    /* 6E4D4 8006D8D4 00000000 */   nop
    /* 6E4D8 8006D8D8 8FAF025C */  lw         $t7, 0x25C($sp)
    /* 6E4DC 8006D8DC 3C01800C */  lui        $at, %hi(D_800C0010)
    /* 6E4E0 8006D8E0 000FC080 */  sll        $t8, $t7, 2
    /* 6E4E4 8006D8E4 00380821 */  addu       $at, $at, $t8
    /* 6E4E8 8006D8E8 E4200010 */  swc1       $f0, %lo(D_800C0010)($at)
    /* 6E4EC 8006D8EC 8FB9025C */  lw         $t9, 0x25C($sp)
    /* 6E4F0 8006D8F0 27280001 */  addiu      $t0, $t9, 0x1
    /* 6E4F4 8006D8F4 29010012 */  slti       $at, $t0, 0x12
    /* 6E4F8 8006D8F8 1420FFEC */  bnez       $at, .L8006D8AC
    /* 6E4FC 8006D8FC AFA8025C */   sw        $t0, 0x25C($sp)
    /* 6E500 8006D900 24090012 */  addiu      $t1, $zero, 0x12
    /* 6E504 8006D904 AFA9025C */  sw         $t1, 0x25C($sp)
  .L8006D908:
    /* 6E508 8006D908 8FAA025C */  lw         $t2, 0x25C($sp)
    /* 6E50C 8006D90C 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 6E510 8006D910 44818000 */  mtc1       $at, $f16
    /* 6E514 8006D914 3C01800C */  lui        $at, %hi(D_800C0010)
    /* 6E518 8006D918 000A5880 */  sll        $t3, $t2, 2
    /* 6E51C 8006D91C 002B0821 */  addu       $at, $at, $t3
    /* 6E520 8006D920 E4300010 */  swc1       $f16, %lo(D_800C0010)($at)
    /* 6E524 8006D924 8FAC025C */  lw         $t4, 0x25C($sp)
    /* 6E528 8006D928 258D0001 */  addiu      $t5, $t4, 0x1
    /* 6E52C 8006D92C 29A10018 */  slti       $at, $t5, 0x18
    /* 6E530 8006D930 1420FFF5 */  bnez       $at, .L8006D908
    /* 6E534 8006D934 AFAD025C */   sw        $t5, 0x25C($sp)
    /* 6E538 8006D938 240E0018 */  addiu      $t6, $zero, 0x18
    /* 6E53C 8006D93C AFAE025C */  sw         $t6, 0x25C($sp)
  .L8006D940:
    /* 6E540 8006D940 8FAF025C */  lw         $t7, 0x25C($sp)
    /* 6E544 8006D944 3C013F00 */  lui        $at, (0x3F000000 >> 16)
    /* 6E548 8006D948 44813000 */  mtc1       $at, $f6
    /* 6E54C 8006D94C 448F9000 */  mtc1       $t7, $f18
    /* 6E550 8006D950 3C014190 */  lui        $at, (0x41900000 >> 16)
    /* 6E554 8006D954 44815000 */  mtc1       $at, $f10
    /* 6E558 8006D958 46809120 */  cvt.s.w    $f4, $f18
    /* 6E55C 8006D95C 3C01800A */  lui        $at, %hi(D_800A220C)
    /* 6E560 8006D960 C432220C */  lwc1       $f18, %lo(D_800A220C)($at)
    /* 6E564 8006D964 46062200 */  add.s      $f8, $f4, $f6
    /* 6E568 8006D968 460A4401 */  sub.s      $f16, $f8, $f10
    /* 6E56C 8006D96C 46128302 */  mul.s      $f12, $f16, $f18
    /* 6E570 8006D970 0C01C95C */  jal        amSin
    /* 6E574 8006D974 00000000 */   nop
    /* 6E578 8006D978 8FB8025C */  lw         $t8, 0x25C($sp)
    /* 6E57C 8006D97C 3C01800C */  lui        $at, %hi(D_800C0010)
    /* 6E580 8006D980 0018C880 */  sll        $t9, $t8, 2
    /* 6E584 8006D984 00390821 */  addu       $at, $at, $t9
    /* 6E588 8006D988 E4200010 */  swc1       $f0, %lo(D_800C0010)($at)
    /* 6E58C 8006D98C 8FA8025C */  lw         $t0, 0x25C($sp)
    /* 6E590 8006D990 25090001 */  addiu      $t1, $t0, 0x1
    /* 6E594 8006D994 2921001E */  slti       $at, $t1, 0x1E
    /* 6E598 8006D998 1420FFE9 */  bnez       $at, .L8006D940
    /* 6E59C 8006D99C AFA9025C */   sw        $t1, 0x25C($sp)
    /* 6E5A0 8006D9A0 240A001E */  addiu      $t2, $zero, 0x1E
    /* 6E5A4 8006D9A4 AFAA025C */  sw         $t2, 0x25C($sp)
  .L8006D9A8:
    /* 6E5A8 8006D9A8 8FAB025C */  lw         $t3, 0x25C($sp)
    /* 6E5AC 8006D9AC 44802000 */  mtc1       $zero, $f4
    /* 6E5B0 8006D9B0 3C01800C */  lui        $at, %hi(D_800C0010)
    /* 6E5B4 8006D9B4 000B6080 */  sll        $t4, $t3, 2
    /* 6E5B8 8006D9B8 002C0821 */  addu       $at, $at, $t4
    /* 6E5BC 8006D9BC E4240010 */  swc1       $f4, %lo(D_800C0010)($at)
    /* 6E5C0 8006D9C0 8FAD025C */  lw         $t5, 0x25C($sp)
    /* 6E5C4 8006D9C4 25AE0001 */  addiu      $t6, $t5, 0x1
    /* 6E5C8 8006D9C8 29C10024 */  slti       $at, $t6, 0x24
    /* 6E5CC 8006D9CC 1420FFF6 */  bnez       $at, .L8006D9A8
    /* 6E5D0 8006D9D0 AFAE025C */   sw        $t6, 0x25C($sp)
    /* 6E5D4 8006D9D4 AFA0025C */  sw         $zero, 0x25C($sp)
  .L8006D9D8:
    /* 6E5D8 8006D9D8 8FAF025C */  lw         $t7, 0x25C($sp)
    /* 6E5DC 8006D9DC 44803000 */  mtc1       $zero, $f6
    /* 6E5E0 8006D9E0 3C01800C */  lui        $at, %hi(D_800C0130)
    /* 6E5E4 8006D9E4 000FC080 */  sll        $t8, $t7, 2
    /* 6E5E8 8006D9E8 00380821 */  addu       $at, $at, $t8
    /* 6E5EC 8006D9EC E4260130 */  swc1       $f6, %lo(D_800C0130)($at)
    /* 6E5F0 8006D9F0 8FB9025C */  lw         $t9, 0x25C($sp)
    /* 6E5F4 8006D9F4 27280001 */  addiu      $t0, $t9, 0x1
    /* 6E5F8 8006D9F8 29010006 */  slti       $at, $t0, 0x6
    /* 6E5FC 8006D9FC 1420FFF6 */  bnez       $at, .L8006D9D8
    /* 6E600 8006DA00 AFA8025C */   sw        $t0, 0x25C($sp)
    /* 6E604 8006DA04 24090006 */  addiu      $t1, $zero, 0x6
    /* 6E608 8006DA08 AFA9025C */  sw         $t1, 0x25C($sp)
  .L8006DA0C:
    /* 6E60C 8006DA0C 8FAA025C */  lw         $t2, 0x25C($sp)
    /* 6E610 8006DA10 3C013F00 */  lui        $at, (0x3F000000 >> 16)
    /* 6E614 8006DA14 44818000 */  mtc1       $at, $f16
    /* 6E618 8006DA18 448A4000 */  mtc1       $t2, $f8
    /* 6E61C 8006DA1C 3C0140C0 */  lui        $at, (0x40C00000 >> 16)
    /* 6E620 8006DA20 44812000 */  mtc1       $at, $f4
    /* 6E624 8006DA24 468042A0 */  cvt.s.w    $f10, $f8
    /* 6E628 8006DA28 3C01800A */  lui        $at, %hi(D_800A2210)
    /* 6E62C 8006DA2C C4282210 */  lwc1       $f8, %lo(D_800A2210)($at)
    /* 6E630 8006DA30 46105480 */  add.s      $f18, $f10, $f16
    /* 6E634 8006DA34 46049181 */  sub.s      $f6, $f18, $f4
    /* 6E638 8006DA38 46083302 */  mul.s      $f12, $f6, $f8
    /* 6E63C 8006DA3C 0C01C95C */  jal        amSin
    /* 6E640 8006DA40 00000000 */   nop
    /* 6E644 8006DA44 8FAB025C */  lw         $t3, 0x25C($sp)
    /* 6E648 8006DA48 3C01800C */  lui        $at, %hi(D_800C0130)
    /* 6E64C 8006DA4C 000B6080 */  sll        $t4, $t3, 2
    /* 6E650 8006DA50 002C0821 */  addu       $at, $at, $t4
    /* 6E654 8006DA54 E4200130 */  swc1       $f0, %lo(D_800C0130)($at)
    /* 6E658 8006DA58 8FAD025C */  lw         $t5, 0x25C($sp)
    /* 6E65C 8006DA5C 25AE0001 */  addiu      $t6, $t5, 0x1
    /* 6E660 8006DA60 29C1000C */  slti       $at, $t6, 0xC
    /* 6E664 8006DA64 1420FFE9 */  bnez       $at, .L8006DA0C
    /* 6E668 8006DA68 AFAE025C */   sw        $t6, 0x25C($sp)
    /* 6E66C 8006DA6C 240F000C */  addiu      $t7, $zero, 0xC
    /* 6E670 8006DA70 AFAF025C */  sw         $t7, 0x25C($sp)
  .L8006DA74:
    /* 6E674 8006DA74 8FB8025C */  lw         $t8, 0x25C($sp)
    /* 6E678 8006DA78 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 6E67C 8006DA7C 44815000 */  mtc1       $at, $f10
    /* 6E680 8006DA80 3C01800C */  lui        $at, %hi(D_800C0130)
    /* 6E684 8006DA84 0018C880 */  sll        $t9, $t8, 2
    /* 6E688 8006DA88 00390821 */  addu       $at, $at, $t9
    /* 6E68C 8006DA8C E42A0130 */  swc1       $f10, %lo(D_800C0130)($at)
    /* 6E690 8006DA90 8FA8025C */  lw         $t0, 0x25C($sp)
    /* 6E694 8006DA94 25090001 */  addiu      $t1, $t0, 0x1
    /* 6E698 8006DA98 29210012 */  slti       $at, $t1, 0x12
    /* 6E69C 8006DA9C 1420FFF5 */  bnez       $at, .L8006DA74
    /* 6E6A0 8006DAA0 AFA9025C */   sw        $t1, 0x25C($sp)
    /* 6E6A4 8006DAA4 240A0012 */  addiu      $t2, $zero, 0x12
    /* 6E6A8 8006DAA8 AFAA025C */  sw         $t2, 0x25C($sp)
  .L8006DAAC:
    /* 6E6AC 8006DAAC 8FAB025C */  lw         $t3, 0x25C($sp)
    /* 6E6B0 8006DAB0 3C013F00 */  lui        $at, (0x3F000000 >> 16)
    /* 6E6B4 8006DAB4 44812000 */  mtc1       $at, $f4
    /* 6E6B8 8006DAB8 448B8000 */  mtc1       $t3, $f16
    /* 6E6BC 8006DABC 3C01800A */  lui        $at, %hi(D_800A2214)
    /* 6E6C0 8006DAC0 C4282214 */  lwc1       $f8, %lo(D_800A2214)($at)
    /* 6E6C4 8006DAC4 468084A0 */  cvt.s.w    $f18, $f16
    /* 6E6C8 8006DAC8 46049180 */  add.s      $f6, $f18, $f4
    /* 6E6CC 8006DACC 46083302 */  mul.s      $f12, $f6, $f8
    /* 6E6D0 8006DAD0 0C01C95C */  jal        amSin
    /* 6E6D4 8006DAD4 00000000 */   nop
    /* 6E6D8 8006DAD8 8FAC025C */  lw         $t4, 0x25C($sp)
    /* 6E6DC 8006DADC 3C01800C */  lui        $at, %hi(D_800C0130)
    /* 6E6E0 8006DAE0 000C6880 */  sll        $t5, $t4, 2
    /* 6E6E4 8006DAE4 002D0821 */  addu       $at, $at, $t5
    /* 6E6E8 8006DAE8 E4200130 */  swc1       $f0, %lo(D_800C0130)($at)
    /* 6E6EC 8006DAEC 8FAE025C */  lw         $t6, 0x25C($sp)
    /* 6E6F0 8006DAF0 25CF0001 */  addiu      $t7, $t6, 0x1
    /* 6E6F4 8006DAF4 29E10024 */  slti       $at, $t7, 0x24
    /* 6E6F8 8006DAF8 1420FFEC */  bnez       $at, .L8006DAAC
    /* 6E6FC 8006DAFC AFAF025C */   sw        $t7, 0x25C($sp)
    /* 6E700 8006DB00 3C18800C */  lui        $t8, %hi(D_800C01C0)
    /* 6E704 8006DB04 8F1801C0 */  lw         $t8, %lo(D_800C01C0)($t8)
    /* 6E708 8006DB08 17000003 */  bnez       $t8, .L8006DB18
    /* 6E70C 8006DB0C 00000000 */   nop
    /* 6E710 8006DB10 1000015F */  b          .L8006E090
    /* 6E714 8006DB14 00001025 */   or        $v0, $zero, $zero
  .L8006DB18:
    /* 6E718 8006DB18 3C04800C */  lui        $a0, %hi(D_800C01C0)
    /* 6E71C 8006DB1C 8C8401C0 */  lw         $a0, %lo(D_800C01C0)($a0)
    /* 6E720 8006DB20 0C01F3F8 */  jal        bzero
    /* 6E724 8006DB24 3405A410 */   ori       $a1, $zero, 0xA410
    /* 6E728 8006DB28 AFA00254 */  sw         $zero, 0x254($sp)
  .L8006DB2C:
    /* 6E72C 8006DB2C 8FB90254 */  lw         $t9, 0x254($sp)
    /* 6E730 8006DB30 3C098009 */  lui        $t1, %hi(D_80096708)
    /* 6E734 8006DB34 00194080 */  sll        $t0, $t9, 2
    /* 6E738 8006DB38 01284821 */  addu       $t1, $t1, $t0
    /* 6E73C 8006DB3C 8D296708 */  lw         $t1, %lo(D_80096708)($t1)
    /* 6E740 8006DB40 AFA90244 */  sw         $t1, 0x244($sp)
    /* 6E744 8006DB44 8FAA0244 */  lw         $t2, 0x244($sp)
    /* 6E748 8006DB48 15400008 */  bnez       $t2, .L8006DB6C
    /* 6E74C 8006DB4C 00000000 */   nop
    /* 6E750 8006DB50 8FAB0254 */  lw         $t3, 0x254($sp)
    /* 6E754 8006DB54 3C01800C */  lui        $at, %hi(D_800C09D0)
    /* 6E758 8006DB58 000B6080 */  sll        $t4, $t3, 2
    /* 6E75C 8006DB5C 002C0821 */  addu       $at, $at, $t4
    /* 6E760 8006DB60 AC2009D0 */  sw         $zero, %lo(D_800C09D0)($at)
    /* 6E764 8006DB64 10000101 */  b          .L8006DF6C
    /* 6E768 8006DB68 00000000 */   nop
  .L8006DB6C:
    /* 6E76C 8006DB6C 8FAD0224 */  lw         $t5, 0x224($sp)
    /* 6E770 8006DB70 8FB90254 */  lw         $t9, 0x254($sp)
    /* 6E774 8006DB74 3C0F800C */  lui        $t7, %hi(D_800C01C0)
    /* 6E778 8006DB78 8DEF01C0 */  lw         $t7, %lo(D_800C01C0)($t7)
    /* 6E77C 8006DB7C 3C01800C */  lui        $at, %hi(D_800C09D0)
    /* 6E780 8006DB80 000D7080 */  sll        $t6, $t5, 2
    /* 6E784 8006DB84 00194080 */  sll        $t0, $t9, 2
    /* 6E788 8006DB88 00280821 */  addu       $at, $at, $t0
    /* 6E78C 8006DB8C 01CFC021 */  addu       $t8, $t6, $t7
    /* 6E790 8006DB90 AC3809D0 */  sw         $t8, %lo(D_800C09D0)($at)
    /* 6E794 8006DB94 8FA90254 */  lw         $t1, 0x254($sp)
    /* 6E798 8006DB98 3C0B800C */  lui        $t3, %hi(D_800C09D0)
    /* 6E79C 8006DB9C 00095080 */  sll        $t2, $t1, 2
    /* 6E7A0 8006DBA0 016A5821 */  addu       $t3, $t3, $t2
    /* 6E7A4 8006DBA4 8D6B09D0 */  lw         $t3, %lo(D_800C09D0)($t3)
    /* 6E7A8 8006DBA8 AFAB0240 */  sw         $t3, 0x240($sp)
    /* 6E7AC 8006DBAC AFA00258 */  sw         $zero, 0x258($sp)
  .L8006DBB0:
    /* 6E7B0 8006DBB0 8FAE0258 */  lw         $t6, 0x258($sp)
    /* 6E7B4 8006DBB4 8FAD0240 */  lw         $t5, 0x240($sp)
    /* 6E7B8 8006DBB8 240CFFFF */  addiu      $t4, $zero, -0x1
    /* 6E7BC 8006DBBC 000E7880 */  sll        $t7, $t6, 2
    /* 6E7C0 8006DBC0 01AFC821 */  addu       $t9, $t5, $t7
    /* 6E7C4 8006DBC4 A32C0002 */  sb         $t4, 0x2($t9)
    /* 6E7C8 8006DBC8 8FA90258 */  lw         $t1, 0x258($sp)
    /* 6E7CC 8006DBCC 8FA80240 */  lw         $t0, 0x240($sp)
    /* 6E7D0 8006DBD0 2418FFFF */  addiu      $t8, $zero, -0x1
    /* 6E7D4 8006DBD4 00095080 */  sll        $t2, $t1, 2
    /* 6E7D8 8006DBD8 010A5821 */  addu       $t3, $t0, $t2
    /* 6E7DC 8006DBDC A1780003 */  sb         $t8, 0x3($t3)
    /* 6E7E0 8006DBE0 8FAE0258 */  lw         $t6, 0x258($sp)
    /* 6E7E4 8006DBE4 25CD0001 */  addiu      $t5, $t6, 0x1
    /* 6E7E8 8006DBE8 29A12904 */  slti       $at, $t5, 0x2904
    /* 6E7EC 8006DBEC 1420FFF0 */  bnez       $at, .L8006DBB0
    /* 6E7F0 8006DBF0 AFAD0258 */   sw        $t5, 0x258($sp)
    /* 6E7F4 8006DBF4 240F0001 */  addiu      $t7, $zero, 0x1
    /* 6E7F8 8006DBF8 AFAF0220 */  sw         $t7, 0x220($sp)
    /* 6E7FC 8006DBFC 240C0001 */  addiu      $t4, $zero, 0x1
    /* 6E800 8006DC00 AFAC0218 */  sw         $t4, 0x218($sp)
    /* 6E804 8006DC04 27A40018 */  addiu      $a0, $sp, 0x18
    /* 6E808 8006DC08 0C01F3F8 */  jal        bzero
    /* 6E80C 8006DC0C 24050200 */   addiu     $a1, $zero, 0x200
    /* 6E810 8006DC10 24190001 */  addiu      $t9, $zero, 0x1
    /* 6E814 8006DC14 AFB90250 */  sw         $t9, 0x250($sp)
    /* 6E818 8006DC18 8FA90218 */  lw         $t1, 0x218($sp)
    /* 6E81C 8006DC1C 11200066 */  beqz       $t1, .L8006DDB8
    /* 6E820 8006DC20 00000000 */   nop
  .L8006DC24:
    /* 6E824 8006DC24 AFA00218 */  sw         $zero, 0x218($sp)
    /* 6E828 8006DC28 8FA80254 */  lw         $t0, 0x254($sp)
    /* 6E82C 8006DC2C 3C188009 */  lui        $t8, %hi(D_80096708)
    /* 6E830 8006DC30 AFA0021C */  sw         $zero, 0x21C($sp)
    /* 6E834 8006DC34 00085080 */  sll        $t2, $t0, 2
    /* 6E838 8006DC38 030AC021 */  addu       $t8, $t8, $t2
    /* 6E83C 8006DC3C 8F186708 */  lw         $t8, %lo(D_80096708)($t8)
    /* 6E840 8006DC40 24010064 */  addiu      $at, $zero, 0x64
    /* 6E844 8006DC44 AFB80244 */  sw         $t8, 0x244($sp)
    /* 6E848 8006DC48 930B0000 */  lbu        $t3, 0x0($t8)
    /* 6E84C 8006DC4C 11610054 */  beq        $t3, $at, .L8006DDA0
    /* 6E850 8006DC50 00000000 */   nop
  .L8006DC54:
    /* 6E854 8006DC54 8FAE021C */  lw         $t6, 0x21C($sp)
    /* 6E858 8006DC58 000E6840 */  sll        $t5, $t6, 1
    /* 6E85C 8006DC5C 03AD7821 */  addu       $t7, $sp, $t5
    /* 6E860 8006DC60 85EF0018 */  lh         $t7, 0x18($t7)
    /* 6E864 8006DC64 AFAF024C */  sw         $t7, 0x24C($sp)
    /* 6E868 8006DC68 8FB90244 */  lw         $t9, 0x244($sp)
    /* 6E86C 8006DC6C 8FAC0220 */  lw         $t4, 0x220($sp)
    /* 6E870 8006DC70 93290002 */  lbu        $t1, 0x2($t9)
    /* 6E874 8006DC74 012C082A */  slt        $at, $t1, $t4
    /* 6E878 8006DC78 1420003F */  bnez       $at, .L8006DD78
    /* 6E87C 8006DC7C 00000000 */   nop
    /* 6E880 8006DC80 8FAE0244 */  lw         $t6, 0x244($sp)
    /* 6E884 8006DC84 8FAF0220 */  lw         $t7, 0x220($sp)
    /* 6E888 8006DC88 8FAA024C */  lw         $t2, 0x24C($sp)
    /* 6E88C 8006DC8C 8DCD0004 */  lw         $t5, 0x4($t6)
    /* 6E890 8006DC90 8FA80240 */  lw         $t0, 0x240($sp)
    /* 6E894 8006DC94 000AC080 */  sll        $t8, $t2, 2
    /* 6E898 8006DC98 01AFC821 */  addu       $t9, $t5, $t7
    /* 6E89C 8006DC9C 932CFFFF */  lbu        $t4, -0x1($t9)
    /* 6E8A0 8006DCA0 01185821 */  addu       $t3, $t0, $t8
    /* 6E8A4 8006DCA4 016C4821 */  addu       $t1, $t3, $t4
    /* 6E8A8 8006DCA8 252AFFD0 */  addiu      $t2, $t1, -0x30
    /* 6E8AC 8006DCAC AFAA0248 */  sw         $t2, 0x248($sp)
    /* 6E8B0 8006DCB0 8FA80248 */  lw         $t0, 0x248($sp)
    /* 6E8B4 8006DCB4 91180000 */  lbu        $t8, 0x0($t0)
    /* 6E8B8 8006DCB8 1300000A */  beqz       $t8, .L8006DCE4
    /* 6E8BC 8006DCBC 00000000 */   nop
    /* 6E8C0 8006DCC0 8FAF021C */  lw         $t7, 0x21C($sp)
    /* 6E8C4 8006DCC4 8FAE0248 */  lw         $t6, 0x248($sp)
    /* 6E8C8 8006DCC8 000FC840 */  sll        $t9, $t7, 1
    /* 6E8CC 8006DCCC 03B95821 */  addu       $t3, $sp, $t9
    /* 6E8D0 8006DCD0 856B0018 */  lh         $t3, 0x18($t3)
    /* 6E8D4 8006DCD4 91CD0000 */  lbu        $t5, 0x0($t6)
    /* 6E8D8 8006DCD8 01AB6021 */  addu       $t4, $t5, $t3
    /* 6E8DC 8006DCDC 1000000A */  b          .L8006DD08
    /* 6E8E0 8006DCE0 AFAC024C */   sw        $t4, 0x24C($sp)
  .L8006DCE4:
    /* 6E8E4 8006DCE4 8FA90250 */  lw         $t1, 0x250($sp)
    /* 6E8E8 8006DCE8 8FAA024C */  lw         $t2, 0x24C($sp)
    /* 6E8EC 8006DCEC 8FB80248 */  lw         $t8, 0x248($sp)
    /* 6E8F0 8006DCF0 012A4023 */  subu       $t0, $t1, $t2
    /* 6E8F4 8006DCF4 A3080000 */  sb         $t0, 0x0($t8)
    /* 6E8F8 8006DCF8 8FAE0250 */  lw         $t6, 0x250($sp)
    /* 6E8FC 8006DCFC 25CF0001 */  addiu      $t7, $t6, 0x1
    /* 6E900 8006DD00 AFAF0250 */  sw         $t7, 0x250($sp)
    /* 6E904 8006DD04 AFAE024C */  sw         $t6, 0x24C($sp)
  .L8006DD08:
    /* 6E908 8006DD08 8FB90244 */  lw         $t9, 0x244($sp)
    /* 6E90C 8006DD0C 8FAB0220 */  lw         $t3, 0x220($sp)
    /* 6E910 8006DD10 932D0002 */  lbu        $t5, 0x2($t9)
    /* 6E914 8006DD14 15AB0010 */  bne        $t5, $t3, .L8006DD58
    /* 6E918 8006DD18 00000000 */   nop
    /* 6E91C 8006DD1C 8FAC0244 */  lw         $t4, 0x244($sp)
    /* 6E920 8006DD20 8FA8024C */  lw         $t0, 0x24C($sp)
    /* 6E924 8006DD24 8FAA0240 */  lw         $t2, 0x240($sp)
    /* 6E928 8006DD28 91890000 */  lbu        $t1, 0x0($t4)
    /* 6E92C 8006DD2C 0008C080 */  sll        $t8, $t0, 2
    /* 6E930 8006DD30 01587021 */  addu       $t6, $t2, $t8
    /* 6E934 8006DD34 A1C90002 */  sb         $t1, 0x2($t6)
    /* 6E938 8006DD38 8FAF0244 */  lw         $t7, 0x244($sp)
    /* 6E93C 8006DD3C 8FAB024C */  lw         $t3, 0x24C($sp)
    /* 6E940 8006DD40 8FAD0240 */  lw         $t5, 0x240($sp)
    /* 6E944 8006DD44 91F90001 */  lbu        $t9, 0x1($t7)
    /* 6E948 8006DD48 000B6080 */  sll        $t4, $t3, 2
    /* 6E94C 8006DD4C 01AC4021 */  addu       $t0, $t5, $t4
    /* 6E950 8006DD50 10000004 */  b          .L8006DD64
    /* 6E954 8006DD54 A1190003 */   sb        $t9, 0x3($t0)
  .L8006DD58:
    /* 6E958 8006DD58 8FAA0218 */  lw         $t2, 0x218($sp)
    /* 6E95C 8006DD5C 25580001 */  addiu      $t8, $t2, 0x1
    /* 6E960 8006DD60 AFB80218 */  sw         $t8, 0x218($sp)
  .L8006DD64:
    /* 6E964 8006DD64 8FAE021C */  lw         $t6, 0x21C($sp)
    /* 6E968 8006DD68 8FA9024C */  lw         $t1, 0x24C($sp)
    /* 6E96C 8006DD6C 000E7840 */  sll        $t7, $t6, 1
    /* 6E970 8006DD70 03AF5821 */  addu       $t3, $sp, $t7
    /* 6E974 8006DD74 A5690018 */  sh         $t1, 0x18($t3)
  .L8006DD78:
    /* 6E978 8006DD78 8FAD0244 */  lw         $t5, 0x244($sp)
    /* 6E97C 8006DD7C 8FB9021C */  lw         $t9, 0x21C($sp)
    /* 6E980 8006DD80 24010064 */  addiu      $at, $zero, 0x64
    /* 6E984 8006DD84 25AC0008 */  addiu      $t4, $t5, 0x8
    /* 6E988 8006DD88 27280001 */  addiu      $t0, $t9, 0x1
    /* 6E98C 8006DD8C AFA8021C */  sw         $t0, 0x21C($sp)
    /* 6E990 8006DD90 AFAC0244 */  sw         $t4, 0x244($sp)
    /* 6E994 8006DD94 918A0000 */  lbu        $t2, 0x0($t4)
    /* 6E998 8006DD98 1541FFAE */  bne        $t2, $at, .L8006DC54
    /* 6E99C 8006DD9C 00000000 */   nop
  .L8006DDA0:
    /* 6E9A0 8006DDA0 8FB80220 */  lw         $t8, 0x220($sp)
    /* 6E9A4 8006DDA4 270E0001 */  addiu      $t6, $t8, 0x1
    /* 6E9A8 8006DDA8 AFAE0220 */  sw         $t6, 0x220($sp)
    /* 6E9AC 8006DDAC 8FA90218 */  lw         $t1, 0x218($sp)
    /* 6E9B0 8006DDB0 1520FF9C */  bnez       $t1, .L8006DC24
    /* 6E9B4 8006DDB4 00000000 */   nop
  .L8006DDB8:
    /* 6E9B8 8006DDB8 8FAF0224 */  lw         $t7, 0x224($sp)
    /* 6E9BC 8006DDBC 8FAB0250 */  lw         $t3, 0x250($sp)
    /* 6E9C0 8006DDC0 01EB6821 */  addu       $t5, $t7, $t3
    /* 6E9C4 8006DDC4 AFAD0224 */  sw         $t5, 0x224($sp)
    /* 6E9C8 8006DDC8 8FB90254 */  lw         $t9, 0x254($sp)
    /* 6E9CC 8006DDCC 3C0C8009 */  lui        $t4, %hi(D_80096708)
    /* 6E9D0 8006DDD0 24010064 */  addiu      $at, $zero, 0x64
    /* 6E9D4 8006DDD4 00194080 */  sll        $t0, $t9, 2
    /* 6E9D8 8006DDD8 01886021 */  addu       $t4, $t4, $t0
    /* 6E9DC 8006DDDC 8D8C6708 */  lw         $t4, %lo(D_80096708)($t4)
    /* 6E9E0 8006DDE0 AFAC0244 */  sw         $t4, 0x244($sp)
    /* 6E9E4 8006DDE4 918A0000 */  lbu        $t2, 0x0($t4)
    /* 6E9E8 8006DDE8 11410060 */  beq        $t2, $at, .L8006DF6C
    /* 6E9EC 8006DDEC 00000000 */   nop
  .L8006DDF0:
    /* 6E9F0 8006DDF0 8FB80244 */  lw         $t8, 0x244($sp)
    /* 6E9F4 8006DDF4 930E0002 */  lbu        $t6, 0x2($t8)
    /* 6E9F8 8006DDF8 29C10008 */  slti       $at, $t6, 0x8
    /* 6E9FC 8006DDFC 10200003 */  beqz       $at, .L8006DE0C
    /* 6EA00 8006DE00 00000000 */   nop
    /* 6EA04 8006DE04 10000003 */  b          .L8006DE14
    /* 6EA08 8006DE08 AFAE0234 */   sw        $t6, 0x234($sp)
  .L8006DE0C:
    /* 6EA0C 8006DE0C 24090008 */  addiu      $t1, $zero, 0x8
    /* 6EA10 8006DE10 AFA90234 */  sw         $t1, 0x234($sp)
  .L8006DE14:
    /* 6EA14 8006DE14 A3A00233 */  sb         $zero, 0x233($sp)
    /* 6EA18 8006DE18 8FAF0234 */  lw         $t7, 0x234($sp)
    /* 6EA1C 8006DE1C AFA0025C */  sw         $zero, 0x25C($sp)
    /* 6EA20 8006DE20 19E00015 */  blez       $t7, .L8006DE78
    /* 6EA24 8006DE24 00000000 */   nop
  .L8006DE28:
    /* 6EA28 8006DE28 8FAB0244 */  lw         $t3, 0x244($sp)
    /* 6EA2C 8006DE2C 8FB9025C */  lw         $t9, 0x25C($sp)
    /* 6EA30 8006DE30 8D6D0004 */  lw         $t5, 0x4($t3)
    /* 6EA34 8006DE34 01B94021 */  addu       $t0, $t5, $t9
    /* 6EA38 8006DE38 910C0000 */  lbu        $t4, 0x0($t0)
    /* 6EA3C 8006DE3C 258AFFD0 */  addiu      $t2, $t4, -0x30
    /* 6EA40 8006DE40 11400007 */  beqz       $t2, .L8006DE60
    /* 6EA44 8006DE44 00000000 */   nop
    /* 6EA48 8006DE48 8FAE025C */  lw         $t6, 0x25C($sp)
    /* 6EA4C 8006DE4C 93B80233 */  lbu        $t8, 0x233($sp)
    /* 6EA50 8006DE50 03AE4821 */  addu       $t1, $sp, $t6
    /* 6EA54 8006DE54 91290238 */  lbu        $t1, 0x238($t1)
    /* 6EA58 8006DE58 03097825 */  or         $t7, $t8, $t1
    /* 6EA5C 8006DE5C A3AF0233 */  sb         $t7, 0x233($sp)
  .L8006DE60:
    /* 6EA60 8006DE60 8FAB025C */  lw         $t3, 0x25C($sp)
    /* 6EA64 8006DE64 8FB90234 */  lw         $t9, 0x234($sp)
    /* 6EA68 8006DE68 256D0001 */  addiu      $t5, $t3, 0x1
    /* 6EA6C 8006DE6C 01B9082A */  slt        $at, $t5, $t9
    /* 6EA70 8006DE70 1420FFED */  bnez       $at, .L8006DE28
    /* 6EA74 8006DE74 AFAD025C */   sw        $t5, 0x25C($sp)
  .L8006DE78:
    /* 6EA78 8006DE78 8FA80244 */  lw         $t0, 0x244($sp)
    /* 6EA7C 8006DE7C 910C0002 */  lbu        $t4, 0x2($t0)
    /* 6EA80 8006DE80 29810009 */  slti       $at, $t4, 0x9
    /* 6EA84 8006DE84 1420000A */  bnez       $at, .L8006DEB0
    /* 6EA88 8006DE88 00000000 */   nop
    /* 6EA8C 8006DE8C 8FAA0254 */  lw         $t2, 0x254($sp)
    /* 6EA90 8006DE90 93B80233 */  lbu        $t8, 0x233($sp)
    /* 6EA94 8006DE94 3C01800C */  lui        $at, %hi(D_800C2C58)
    /* 6EA98 8006DE98 000A7200 */  sll        $t6, $t2, 8
    /* 6EA9C 8006DE9C 01D84821 */  addu       $t1, $t6, $t8
    /* 6EAA0 8006DEA0 00290821 */  addu       $at, $at, $t1
    /* 6EAA4 8006DEA4 A0202C58 */  sb         $zero, %lo(D_800C2C58)($at)
    /* 6EAA8 8006DEA8 10000029 */  b          .L8006DF50
    /* 6EAAC 8006DEAC 00000000 */   nop
  .L8006DEB0:
    /* 6EAB0 8006DEB0 8FAF0234 */  lw         $t7, 0x234($sp)
    /* 6EAB4 8006DEB4 240B0100 */  addiu      $t3, $zero, 0x100
    /* 6EAB8 8006DEB8 01EB6807 */  srav       $t5, $t3, $t7
    /* 6EABC 8006DEBC AFAD022C */  sw         $t5, 0x22C($sp)
    /* 6EAC0 8006DEC0 8FB90244 */  lw         $t9, 0x244($sp)
    /* 6EAC4 8006DEC4 93280001 */  lbu        $t0, 0x1($t9)
    /* 6EAC8 8006DEC8 932A0000 */  lbu        $t2, 0x0($t9)
    /* 6EACC 8006DECC 00086100 */  sll        $t4, $t0, 4
    /* 6EAD0 8006DED0 018A7025 */  or         $t6, $t4, $t2
    /* 6EAD4 8006DED4 AFAE0228 */  sw         $t6, 0x228($sp)
    /* 6EAD8 8006DED8 8FB8022C */  lw         $t8, 0x22C($sp)
    /* 6EADC 8006DEDC AFA0025C */  sw         $zero, 0x25C($sp)
    /* 6EAE0 8006DEE0 1B00001B */  blez       $t8, .L8006DF50
    /* 6EAE4 8006DEE4 00000000 */   nop
  .L8006DEE8:
    /* 6EAE8 8006DEE8 93AB0233 */  lbu        $t3, 0x233($sp)
    /* 6EAEC 8006DEEC 8FAF025C */  lw         $t7, 0x25C($sp)
    /* 6EAF0 8006DEF0 8FA80254 */  lw         $t0, 0x254($sp)
    /* 6EAF4 8006DEF4 8FA90228 */  lw         $t1, 0x228($sp)
    /* 6EAF8 8006DEF8 016F6825 */  or         $t5, $t3, $t7
    /* 6EAFC 8006DEFC 0008CA00 */  sll        $t9, $t0, 8
    /* 6EB00 8006DF00 032D6021 */  addu       $t4, $t9, $t5
    /* 6EB04 8006DF04 3C01800C */  lui        $at, %hi(D_800C0A58)
    /* 6EB08 8006DF08 002C0821 */  addu       $at, $at, $t4
    /* 6EB0C 8006DF0C A0290A58 */  sb         $t1, %lo(D_800C0A58)($at)
    /* 6EB10 8006DF10 93AE0233 */  lbu        $t6, 0x233($sp)
    /* 6EB14 8006DF14 8FB8025C */  lw         $t8, 0x25C($sp)
    /* 6EB18 8006DF18 8FAF0254 */  lw         $t7, 0x254($sp)
    /* 6EB1C 8006DF1C 8FAA0234 */  lw         $t2, 0x234($sp)
    /* 6EB20 8006DF20 01D85825 */  or         $t3, $t6, $t8
    /* 6EB24 8006DF24 000F4200 */  sll        $t0, $t7, 8
    /* 6EB28 8006DF28 010BC821 */  addu       $t9, $t0, $t3
    /* 6EB2C 8006DF2C 3C01800C */  lui        $at, %hi(D_800C2C58)
    /* 6EB30 8006DF30 00390821 */  addu       $at, $at, $t9
    /* 6EB34 8006DF34 A02A2C58 */  sb         $t2, %lo(D_800C2C58)($at)
    /* 6EB38 8006DF38 8FAD025C */  lw         $t5, 0x25C($sp)
    /* 6EB3C 8006DF3C 8FAC022C */  lw         $t4, 0x22C($sp)
    /* 6EB40 8006DF40 25A90001 */  addiu      $t1, $t5, 0x1
    /* 6EB44 8006DF44 012C082A */  slt        $at, $t1, $t4
    /* 6EB48 8006DF48 1420FFE7 */  bnez       $at, .L8006DEE8
    /* 6EB4C 8006DF4C AFA9025C */   sw        $t1, 0x25C($sp)
  .L8006DF50:
    /* 6EB50 8006DF50 8FAE0244 */  lw         $t6, 0x244($sp)
    /* 6EB54 8006DF54 24010064 */  addiu      $at, $zero, 0x64
    /* 6EB58 8006DF58 25D80008 */  addiu      $t8, $t6, 0x8
    /* 6EB5C 8006DF5C AFB80244 */  sw         $t8, 0x244($sp)
    /* 6EB60 8006DF60 930F0000 */  lbu        $t7, 0x0($t8)
    /* 6EB64 8006DF64 15E1FFA2 */  bne        $t7, $at, .L8006DDF0
    /* 6EB68 8006DF68 00000000 */   nop
  .L8006DF6C:
    /* 6EB6C 8006DF6C 8FA80254 */  lw         $t0, 0x254($sp)
    /* 6EB70 8006DF70 250B0001 */  addiu      $t3, $t0, 0x1
    /* 6EB74 8006DF74 29610022 */  slti       $at, $t3, 0x22
    /* 6EB78 8006DF78 1420FEEC */  bnez       $at, .L8006DB2C
    /* 6EB7C 8006DF7C AFAB0254 */   sw        $t3, 0x254($sp)
    /* 6EB80 8006DF80 3C0A800C */  lui        $t2, %hi(D_800C01C4)
    /* 6EB84 8006DF84 8D4A01C4 */  lw         $t2, %lo(D_800C01C4)($t2)
    /* 6EB88 8006DF88 3C01800C */  lui        $at, %hi(D_800C01C8)
    /* 6EB8C 8006DF8C AC2A01C8 */  sw         $t2, %lo(D_800C01C8)($at)
    /* 6EB90 8006DF90 3C19800C */  lui        $t9, %hi(D_800C01C8)
    /* 6EB94 8006DF94 8F3901C8 */  lw         $t9, %lo(D_800C01C8)($t9)
    /* 6EB98 8006DF98 17200003 */  bnez       $t9, .L8006DFA8
    /* 6EB9C 8006DF9C 00000000 */   nop
    /* 6EBA0 8006DFA0 1000003B */  b          .L8006E090
    /* 6EBA4 8006DFA4 00001025 */   or        $v0, $zero, $zero
  .L8006DFA8:
    /* 6EBA8 8006DFA8 AFA0025C */  sw         $zero, 0x25C($sp)
  .L8006DFAC:
    /* 6EBAC 8006DFAC 8FAD025C */  lw         $t5, 0x25C($sp)
    /* 6EBB0 8006DFB0 3C01800A */  lui        $at, %hi(D_800A2218)
    /* 6EBB4 8006DFB4 C42E2218 */  lwc1       $f14, %lo(D_800A2218)($at)
    /* 6EBB8 8006DFB8 448D5000 */  mtc1       $t5, $f10
    /* 6EBBC 8006DFBC 0C01DE40 */  jal        pow
    /* 6EBC0 8006DFC0 46805320 */   cvt.s.w   $f12, $f10
    /* 6EBC4 8006DFC4 8FAC025C */  lw         $t4, 0x25C($sp)
    /* 6EBC8 8006DFC8 3C09800C */  lui        $t1, %hi(D_800C01C8)
    /* 6EBCC 8006DFCC 8D2901C8 */  lw         $t1, %lo(D_800C01C8)($t1)
    /* 6EBD0 8006DFD0 000C7080 */  sll        $t6, $t4, 2
    /* 6EBD4 8006DFD4 012EC021 */  addu       $t8, $t1, $t6
    /* 6EBD8 8006DFD8 E7000000 */  swc1       $f0, 0x0($t8)
    /* 6EBDC 8006DFDC 8FAF025C */  lw         $t7, 0x25C($sp)
    /* 6EBE0 8006DFE0 25E80001 */  addiu      $t0, $t7, 0x1
    /* 6EBE4 8006DFE4 29012000 */  slti       $at, $t0, 0x2000
    /* 6EBE8 8006DFE8 1420FFF0 */  bnez       $at, .L8006DFAC
    /* 6EBEC 8006DFEC AFA8025C */   sw        $t0, 0x25C($sp)
    /* 6EBF0 8006DFF0 AFA0025C */  sw         $zero, 0x25C($sp)
  .L8006DFF4:
    /* 6EBF4 8006DFF4 8FAB025C */  lw         $t3, 0x25C($sp)
    /* 6EBF8 8006DFF8 3C014000 */  lui        $at, (0x40000000 >> 16)
    /* 6EBFC 8006DFFC 44816000 */  mtc1       $at, $f12
    /* 6EC00 8006E000 448B8000 */  mtc1       $t3, $f16
    /* 6EC04 8006E004 3C01BF00 */  lui        $at, (0xBF000000 >> 16)
    /* 6EC08 8006E008 44812000 */  mtc1       $at, $f4
    /* 6EC0C 8006E00C 468084A0 */  cvt.s.w    $f18, $f16
    /* 6EC10 8006E010 46049382 */  mul.s      $f14, $f18, $f4
    /* 6EC14 8006E014 0C01DE40 */  jal        pow
    /* 6EC18 8006E018 00000000 */   nop
    /* 6EC1C 8006E01C 8FAA025C */  lw         $t2, 0x25C($sp)
    /* 6EC20 8006E020 3C01800C */  lui        $at, %hi(D_800C01D0)
    /* 6EC24 8006E024 000AC880 */  sll        $t9, $t2, 2
    /* 6EC28 8006E028 00390821 */  addu       $at, $at, $t9
    /* 6EC2C 8006E02C E42001D0 */  swc1       $f0, %lo(D_800C01D0)($at)
    /* 6EC30 8006E030 8FAD025C */  lw         $t5, 0x25C($sp)
    /* 6EC34 8006E034 3C014000 */  lui        $at, (0x40000000 >> 16)
    /* 6EC38 8006E038 44816000 */  mtc1       $at, $f12
    /* 6EC3C 8006E03C 448D3000 */  mtc1       $t5, $f6
    /* 6EC40 8006E040 3C01C000 */  lui        $at, (0xC0000000 >> 16)
    /* 6EC44 8006E044 44815000 */  mtc1       $at, $f10
    /* 6EC48 8006E048 46803220 */  cvt.s.w    $f8, $f6
    /* 6EC4C 8006E04C 460A4382 */  mul.s      $f14, $f8, $f10
    /* 6EC50 8006E050 0C01DE40 */  jal        pow
    /* 6EC54 8006E054 00000000 */   nop
    /* 6EC58 8006E058 8FAC025C */  lw         $t4, 0x25C($sp)
    /* 6EC5C 8006E05C 3C01800C */  lui        $at, %hi(D_800C05D0)
    /* 6EC60 8006E060 000C4880 */  sll        $t1, $t4, 2
    /* 6EC64 8006E064 00290821 */  addu       $at, $at, $t1
    /* 6EC68 8006E068 E42005D0 */  swc1       $f0, %lo(D_800C05D0)($at)
    /* 6EC6C 8006E06C 8FAE025C */  lw         $t6, 0x25C($sp)
    /* 6EC70 8006E070 25D80001 */  addiu      $t8, $t6, 0x1
    /* 6EC74 8006E074 2B010100 */  slti       $at, $t8, 0x100
    /* 6EC78 8006E078 1420FFDE */  bnez       $at, .L8006DFF4
    /* 6EC7C 8006E07C AFB8025C */   sw        $t8, 0x25C($sp)
    /* 6EC80 8006E080 10000003 */  b          .L8006E090
    /* 6EC84 8006E084 24020001 */   addiu     $v0, $zero, 0x1
    /* 6EC88 8006E088 10000001 */  b          .L8006E090
    /* 6EC8C 8006E08C 00000000 */   nop
  .L8006E090:
    /* 6EC90 8006E090 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 6EC94 8006E094 27BD0260 */  addiu      $sp, $sp, 0x260
    /* 6EC98 8006E098 03E00008 */  jr         $ra
    /* 6EC9C 8006E09C 00000000 */   nop
endlabel mpegInitTables

/* Layer 3: scales the values of a granule with gain and scale factors, and handles the two-channel modes. */
glabel mpegDequantise
    /* 6ECA0 8006E0A0 27BDFE40 */  addiu      $sp, $sp, -0x1C0
    /* 6ECA4 8006E0A4 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 6ECA8 8006E0A8 AFA401C0 */  sw         $a0, 0x1C0($sp)
    /* 6ECAC 8006E0AC AFA501C4 */  sw         $a1, 0x1C4($sp)
    /* 6ECB0 8006E0B0 AFA601C8 */  sw         $a2, 0x1C8($sp)
    /* 6ECB4 8006E0B4 AFB00018 */  sw         $s0, 0x18($sp)
    /* 6ECB8 8006E0B8 3C0F800A */  lui        $t7, %hi(D_800A208C)
    /* 6ECBC 8006E0BC 25EF208C */  addiu      $t7, $t7, %lo(D_800A208C)
    /* 6ECC0 8006E0C0 25E80054 */  addiu      $t0, $t7, 0x54
    /* 6ECC4 8006E0C4 27AE0158 */  addiu      $t6, $sp, 0x158
  .L8006E0C8:
    /* 6ECC8 8006E0C8 8DF90000 */  lw         $t9, 0x0($t7)
    /* 6ECCC 8006E0CC 25EF000C */  addiu      $t7, $t7, 0xC
    /* 6ECD0 8006E0D0 25CE000C */  addiu      $t6, $t6, 0xC
    /* 6ECD4 8006E0D4 ADD9FFF4 */  sw         $t9, -0xC($t6)
    /* 6ECD8 8006E0D8 8DF8FFF8 */  lw         $t8, -0x8($t7)
    /* 6ECDC 8006E0DC ADD8FFF8 */  sw         $t8, -0x8($t6)
    /* 6ECE0 8006E0E0 8DF9FFFC */  lw         $t9, -0x4($t7)
    /* 6ECE4 8006E0E4 15E8FFF8 */  bne        $t7, $t0, .L8006E0C8
    /* 6ECE8 8006E0E8 ADD9FFFC */   sw        $t9, -0x4($t6)
    /* 6ECEC 8006E0EC 8DF90000 */  lw         $t9, 0x0($t7)
    /* 6ECF0 8006E0F0 ADD90000 */  sw         $t9, 0x0($t6)
    /* 6ECF4 8006E0F4 8FA901C0 */  lw         $t1, 0x1C0($sp)
    /* 6ECF8 8006E0F8 8D2B3BA4 */  lw         $t3, 0x3BA4($t1)
    /* 6ECFC 8006E0FC 8D2A3BB4 */  lw         $t2, 0x3BB4($t1)
    /* 6ED00 8006E100 000B6080 */  sll        $t4, $t3, 2
    /* 6ED04 8006E104 018B6023 */  subu       $t4, $t4, $t3
    /* 6ED08 8006E108 014C6821 */  addu       $t5, $t2, $t4
    /* 6ED0C 8006E10C AFAD01BC */  sw         $t5, 0x1BC($sp)
    /* 6ED10 8006E110 8FAF01C4 */  lw         $t7, 0x1C4($sp)
    /* 6ED14 8006E114 8FA801C0 */  lw         $t0, 0x1C0($sp)
    /* 6ED18 8006E118 8FB901C8 */  lw         $t9, 0x1C8($sp)
    /* 6ED1C 8006E11C 000F7080 */  sll        $t6, $t7, 2
    /* 6ED20 8006E120 010EC021 */  addu       $t8, $t0, $t6
    /* 6ED24 8006E124 00194880 */  sll        $t1, $t9, 2
    /* 6ED28 8006E128 03095821 */  addu       $t3, $t8, $t1
    /* 6ED2C 8006E12C 8D6A3C98 */  lw         $t2, 0x3C98($t3)
    /* 6ED30 8006E130 11400033 */  beqz       $t2, .L8006E200
    /* 6ED34 8006E134 00000000 */   nop
    /* 6ED38 8006E138 8D6C3CA0 */  lw         $t4, 0x3CA0($t3)
    /* 6ED3C 8006E13C 24010002 */  addiu      $at, $zero, 0x2
    /* 6ED40 8006E140 1581002F */  bne        $t4, $at, .L8006E200
    /* 6ED44 8006E144 00000000 */   nop
    /* 6ED48 8006E148 8FAF01C4 */  lw         $t7, 0x1C4($sp)
    /* 6ED4C 8006E14C 8FAD01C0 */  lw         $t5, 0x1C0($sp)
    /* 6ED50 8006E150 8FB901C8 */  lw         $t9, 0x1C8($sp)
    /* 6ED54 8006E154 000F4080 */  sll        $t0, $t7, 2
    /* 6ED58 8006E158 01A87021 */  addu       $t6, $t5, $t0
    /* 6ED5C 8006E15C 0019C080 */  sll        $t8, $t9, 2
    /* 6ED60 8006E160 01D84821 */  addu       $t1, $t6, $t8
    /* 6ED64 8006E164 8D2A3CA8 */  lw         $t2, 0x3CA8($t1)
    /* 6ED68 8006E168 1140000C */  beqz       $t2, .L8006E19C
    /* 6ED6C 8006E16C 00000000 */   nop
    /* 6ED70 8006E170 8FAB01BC */  lw         $t3, 0x1BC($sp)
    /* 6ED74 8006E174 3C0F800A */  lui        $t7, %hi(D_8009FF6A)
    /* 6ED78 8006E178 000B60C0 */  sll        $t4, $t3, 3
    /* 6ED7C 8006E17C 018B6021 */  addu       $t4, $t4, $t3
    /* 6ED80 8006E180 000C6080 */  sll        $t4, $t4, 2
    /* 6ED84 8006E184 018B6021 */  addu       $t4, $t4, $t3
    /* 6ED88 8006E188 000C6040 */  sll        $t4, $t4, 1
    /* 6ED8C 8006E18C 01EC7821 */  addu       $t7, $t7, $t4
    /* 6ED90 8006E190 85EFFF6A */  lh         $t7, %lo(D_8009FF6A)($t7)
    /* 6ED94 8006E194 10000018 */  b          .L8006E1F8
    /* 6ED98 8006E198 AFAF01B8 */   sw        $t7, 0x1B8($sp)
  .L8006E19C:
    /* 6ED9C 8006E19C 8FAD01BC */  lw         $t5, 0x1BC($sp)
    /* 6EDA0 8006E1A0 3C19800A */  lui        $t9, %hi(D_8009FF98)
    /* 6EDA4 8006E1A4 000D40C0 */  sll        $t0, $t5, 3
    /* 6EDA8 8006E1A8 010D4021 */  addu       $t0, $t0, $t5
    /* 6EDAC 8006E1AC 00084080 */  sll        $t0, $t0, 2
    /* 6EDB0 8006E1B0 010D4021 */  addu       $t0, $t0, $t5
    /* 6EDB4 8006E1B4 00084040 */  sll        $t0, $t0, 1
    /* 6EDB8 8006E1B8 0328C821 */  addu       $t9, $t9, $t0
    /* 6EDBC 8006E1BC 8739FF98 */  lh         $t9, %lo(D_8009FF98)($t9)
    /* 6EDC0 8006E1C0 00197080 */  sll        $t6, $t9, 2
    /* 6EDC4 8006E1C4 01D97023 */  subu       $t6, $t6, $t9
    /* 6EDC8 8006E1C8 AFAE01B8 */  sw         $t6, 0x1B8($sp)
    /* 6EDCC 8006E1CC 8FB801BC */  lw         $t8, 0x1BC($sp)
    /* 6EDD0 8006E1D0 3C0A800A */  lui        $t2, %hi(D_8009FF98)
    /* 6EDD4 8006E1D4 001848C0 */  sll        $t1, $t8, 3
    /* 6EDD8 8006E1D8 01384821 */  addu       $t1, $t1, $t8
    /* 6EDDC 8006E1DC 00094880 */  sll        $t1, $t1, 2
    /* 6EDE0 8006E1E0 01384821 */  addu       $t1, $t1, $t8
    /* 6EDE4 8006E1E4 00094840 */  sll        $t1, $t1, 1
    /* 6EDE8 8006E1E8 01495021 */  addu       $t2, $t2, $t1
    /* 6EDEC 8006E1EC 854AFF98 */  lh         $t2, %lo(D_8009FF98)($t2)
    /* 6EDF0 8006E1F0 AFAA01B0 */  sw         $t2, 0x1B0($sp)
    /* 6EDF4 8006E1F4 AFA001B4 */  sw         $zero, 0x1B4($sp)
  .L8006E1F8:
    /* 6EDF8 8006E1F8 1000000B */  b          .L8006E228
    /* 6EDFC 8006E1FC 00000000 */   nop
  .L8006E200:
    /* 6EE00 8006E200 8FAB01BC */  lw         $t3, 0x1BC($sp)
    /* 6EE04 8006E204 3C0F800A */  lui        $t7, %hi(D_8009FF6A)
    /* 6EE08 8006E208 000B60C0 */  sll        $t4, $t3, 3
    /* 6EE0C 8006E20C 018B6021 */  addu       $t4, $t4, $t3
    /* 6EE10 8006E210 000C6080 */  sll        $t4, $t4, 2
    /* 6EE14 8006E214 018B6021 */  addu       $t4, $t4, $t3
    /* 6EE18 8006E218 000C6040 */  sll        $t4, $t4, 1
    /* 6EE1C 8006E21C 01EC7821 */  addu       $t7, $t7, $t4
    /* 6EE20 8006E220 85EFFF6A */  lh         $t7, %lo(D_8009FF6A)($t7)
    /* 6EE24 8006E224 AFAF01B8 */  sw         $t7, 0x1B8($sp)
  .L8006E228:
    /* 6EE28 8006E228 8FA801C4 */  lw         $t0, 0x1C4($sp)
    /* 6EE2C 8006E22C 8FAD01C0 */  lw         $t5, 0x1C0($sp)
    /* 6EE30 8006E230 8FB801C8 */  lw         $t8, 0x1C8($sp)
    /* 6EE34 8006E234 0008C880 */  sll        $t9, $t0, 2
    /* 6EE38 8006E238 01B97021 */  addu       $t6, $t5, $t9
    /* 6EE3C 8006E23C 00184880 */  sll        $t1, $t8, 2
    /* 6EE40 8006E240 01C95021 */  addu       $t2, $t6, $t1
    /* 6EE44 8006E244 8D4B3C88 */  lw         $t3, 0x3C88($t2)
    /* 6EE48 8006E248 3C014000 */  lui        $at, (0x40000000 >> 16)
    /* 6EE4C 8006E24C 44816000 */  mtc1       $at, $f12
    /* 6EE50 8006E250 448B2000 */  mtc1       $t3, $f4
    /* 6EE54 8006E254 3C014352 */  lui        $at, (0x43520000 >> 16)
    /* 6EE58 8006E258 44814000 */  mtc1       $at, $f8
    /* 6EE5C 8006E25C 468021A0 */  cvt.s.w    $f6, $f4
    /* 6EE60 8006E260 3C013E80 */  lui        $at, (0x3E800000 >> 16)
    /* 6EE64 8006E264 44818000 */  mtc1       $at, $f16
    /* 6EE68 8006E268 46083281 */  sub.s      $f10, $f6, $f8
    /* 6EE6C 8006E26C 46105382 */  mul.s      $f14, $f10, $f16
    /* 6EE70 8006E270 0C01DE40 */  jal        pow
    /* 6EE74 8006E274 00000000 */   nop
    /* 6EE78 8006E278 E7A00060 */  swc1       $f0, 0x60($sp)
    /* 6EE7C 8006E27C 8FAF01C4 */  lw         $t7, 0x1C4($sp)
    /* 6EE80 8006E280 8FAC01C0 */  lw         $t4, 0x1C0($sp)
    /* 6EE84 8006E284 8FB901C8 */  lw         $t9, 0x1C8($sp)
    /* 6EE88 8006E288 000F4080 */  sll        $t0, $t7, 2
    /* 6EE8C 8006E28C 01886821 */  addu       $t5, $t4, $t0
    /* 6EE90 8006E290 0019C080 */  sll        $t8, $t9, 2
    /* 6EE94 8006E294 01B87021 */  addu       $t6, $t5, $t8
    /* 6EE98 8006E298 8DC93CF8 */  lw         $t1, 0x3CF8($t6)
    /* 6EE9C 8006E29C AFA90054 */  sw         $t1, 0x54($sp)
    /* 6EEA0 8006E2A0 AFA0005C */  sw         $zero, 0x5C($sp)
  .L8006E2A4:
    /* 6EEA4 8006E2A4 8FAB01C4 */  lw         $t3, 0x1C4($sp)
    /* 6EEA8 8006E2A8 8FAA01C0 */  lw         $t2, 0x1C0($sp)
    /* 6EEAC 8006E2AC 8FA801C8 */  lw         $t0, 0x1C8($sp)
    /* 6EEB0 8006E2B0 8FAE005C */  lw         $t6, 0x5C($sp)
    /* 6EEB4 8006E2B4 000B7880 */  sll        $t7, $t3, 2
    /* 6EEB8 8006E2B8 014F6021 */  addu       $t4, $t2, $t7
    /* 6EEBC 8006E2BC 0008C880 */  sll        $t9, $t0, 2
    /* 6EEC0 8006E2C0 000E4880 */  sll        $t1, $t6, 2
    /* 6EEC4 8006E2C4 03A97821 */  addu       $t7, $sp, $t1
    /* 6EEC8 8006E2C8 01996821 */  addu       $t5, $t4, $t9
    /* 6EECC 8006E2CC 8DB83CF0 */  lw         $t8, 0x3CF0($t5)
    /* 6EED0 8006E2D0 8DEF0158 */  lw         $t7, 0x158($t7)
    /* 6EED4 8006E2D4 000BC940 */  sll        $t9, $t3, 5
    /* 6EED8 8006E2D8 032BC823 */  subu       $t9, $t9, $t3
    /* 6EEDC 8006E2DC 01F80019 */  multu      $t7, $t8
    /* 6EEE0 8006E2E0 00087140 */  sll        $t6, $t0, 5
    /* 6EEE4 8006E2E4 0019C8C0 */  sll        $t9, $t9, 3
    /* 6EEE8 8006E2E8 01C87023 */  subu       $t6, $t6, $t0
    /* 6EEEC 8006E2EC 000E70C0 */  sll        $t6, $t6, 3
    /* 6EEF0 8006E2F0 01596821 */  addu       $t5, $t2, $t9
    /* 6EEF4 8006E2F4 01AE7821 */  addu       $t7, $t5, $t6
    /* 6EEF8 8006E2F8 01E9C021 */  addu       $t8, $t7, $t1
    /* 6EEFC 8006E2FC 8F0B3D08 */  lw         $t3, 0x3D08($t8)
    /* 6EF00 8006E300 8FB90054 */  lw         $t9, 0x54($sp)
    /* 6EF04 8006E304 00006012 */  mflo       $t4
    /* 6EF08 8006E308 018B5021 */  addu       $t2, $t4, $t3
    /* 6EF0C 8006E30C 27280001 */  addiu      $t0, $t9, 0x1
    /* 6EF10 8006E310 01480019 */  multu      $t2, $t0
    /* 6EF14 8006E314 00006812 */  mflo       $t5
    /* 6EF18 8006E318 AFAD004C */  sw         $t5, 0x4C($sp)
    /* 6EF1C 8006E31C 00000000 */  nop
    /* 6EF20 8006E320 8FAE004C */  lw         $t6, 0x4C($sp)
    /* 6EF24 8006E324 3C01800C */  lui        $at, %hi(D_800C01D0)
    /* 6EF28 8006E328 C7A40060 */  lwc1       $f4, 0x60($sp)
    /* 6EF2C 8006E32C 000E7880 */  sll        $t7, $t6, 2
    /* 6EF30 8006E330 002F0821 */  addu       $at, $at, $t7
    /* 6EF34 8006E334 C43201D0 */  lwc1       $f18, %lo(D_800C01D0)($at)
    /* 6EF38 8006E338 8FA9005C */  lw         $t1, 0x5C($sp)
    /* 6EF3C 8006E33C 46049182 */  mul.s      $f6, $f18, $f4
    /* 6EF40 8006E340 0009C080 */  sll        $t8, $t1, 2
    /* 6EF44 8006E344 03B86021 */  addu       $t4, $sp, $t8
    /* 6EF48 8006E348 E5860100 */  swc1       $f6, 0x100($t4)
    /* 6EF4C 8006E34C 8FAB005C */  lw         $t3, 0x5C($sp)
    /* 6EF50 8006E350 25790001 */  addiu      $t9, $t3, 0x1
    /* 6EF54 8006E354 2B210016 */  slti       $at, $t9, 0x16
    /* 6EF58 8006E358 1420FFD2 */  bnez       $at, .L8006E2A4
    /* 6EF5C 8006E35C AFB9005C */   sw        $t9, 0x5C($sp)
    /* 6EF60 8006E360 AFA00058 */  sw         $zero, 0x58($sp)
  .L8006E364:
    /* 6EF64 8006E364 AFA0005C */  sw         $zero, 0x5C($sp)
  .L8006E368:
    /* 6EF68 8006E368 8FA801C4 */  lw         $t0, 0x1C4($sp)
    /* 6EF6C 8006E36C 8FAF01C8 */  lw         $t7, 0x1C8($sp)
    /* 6EF70 8006E370 8FAA01C0 */  lw         $t2, 0x1C0($sp)
    /* 6EF74 8006E374 00086880 */  sll        $t5, $t0, 2
    /* 6EF78 8006E378 8FAC0058 */  lw         $t4, 0x58($sp)
    /* 6EF7C 8006E37C 01A86823 */  subu       $t5, $t5, $t0
    /* 6EF80 8006E380 000F4880 */  sll        $t1, $t7, 2
    /* 6EF84 8006E384 000D6880 */  sll        $t5, $t5, 2
    /* 6EF88 8006E388 012F4823 */  subu       $t1, $t1, $t7
    /* 6EF8C 8006E38C 00094880 */  sll        $t1, $t1, 2
    /* 6EF90 8006E390 014D7021 */  addu       $t6, $t2, $t5
    /* 6EF94 8006E394 01C9C021 */  addu       $t8, $t6, $t1
    /* 6EF98 8006E398 000C5880 */  sll        $t3, $t4, 2
    /* 6EF9C 8006E39C 030BC821 */  addu       $t9, $t8, $t3
    /* 6EFA0 8006E3A0 8F283CC8 */  lw         $t0, 0x3CC8($t9)
    /* 6EFA4 8006E3A4 AFA80050 */  sw         $t0, 0x50($sp)
    /* 6EFA8 8006E3A8 8FAD01C4 */  lw         $t5, 0x1C4($sp)
    /* 6EFAC 8006E3AC 8FAB0058 */  lw         $t3, 0x58($sp)
    /* 6EFB0 8006E3B0 8FA901C8 */  lw         $t1, 0x1C8($sp)
    /* 6EFB4 8006E3B4 8FAA01C0 */  lw         $t2, 0x1C0($sp)
    /* 6EFB8 8006E3B8 000D7940 */  sll        $t7, $t5, 5
    /* 6EFBC 8006E3BC 01ED7823 */  subu       $t7, $t7, $t5
    /* 6EFC0 8006E3C0 000BC880 */  sll        $t9, $t3, 2
    /* 6EFC4 8006E3C4 000F78C0 */  sll        $t7, $t7, 3
    /* 6EFC8 8006E3C8 032BC823 */  subu       $t9, $t9, $t3
    /* 6EFCC 8006E3CC 00096140 */  sll        $t4, $t1, 5
    /* 6EFD0 8006E3D0 8FAD005C */  lw         $t5, 0x5C($sp)
    /* 6EFD4 8006E3D4 0019C880 */  sll        $t9, $t9, 2
    /* 6EFD8 8006E3D8 01896023 */  subu       $t4, $t4, $t1
    /* 6EFDC 8006E3DC 014F7021 */  addu       $t6, $t2, $t7
    /* 6EFE0 8006E3E0 000C60C0 */  sll        $t4, $t4, 3
    /* 6EFE4 8006E3E4 032BC821 */  addu       $t9, $t9, $t3
    /* 6EFE8 8006E3E8 0019C880 */  sll        $t9, $t9, 2
    /* 6EFEC 8006E3EC 01CCC021 */  addu       $t8, $t6, $t4
    /* 6EFF0 8006E3F0 03194021 */  addu       $t0, $t8, $t9
    /* 6EFF4 8006E3F4 000D5080 */  sll        $t2, $t5, 2
    /* 6EFF8 8006E3F8 8FAE0054 */  lw         $t6, 0x54($sp)
    /* 6EFFC 8006E3FC 010A7821 */  addu       $t7, $t0, $t2
    /* 6F000 8006E400 8DE93D64 */  lw         $t1, 0x3D64($t7)
    /* 6F004 8006E404 25CC0001 */  addiu      $t4, $t6, 0x1
    /* 6F008 8006E408 012C0019 */  multu      $t1, $t4
    /* 6F00C 8006E40C 00005812 */  mflo       $t3
    /* 6F010 8006E410 AFAB004C */  sw         $t3, 0x4C($sp)
    /* 6F014 8006E414 00000000 */  nop
    /* 6F018 8006E418 8FB80050 */  lw         $t8, 0x50($sp)
    /* 6F01C 8006E41C 3C01800C */  lui        $at, %hi(D_800C05D0)
    /* 6F020 8006E420 C7A80060 */  lwc1       $f8, 0x60($sp)
    /* 6F024 8006E424 0018C880 */  sll        $t9, $t8, 2
    /* 6F028 8006E428 00390821 */  addu       $at, $at, $t9
    /* 6F02C 8006E42C C42A05D0 */  lwc1       $f10, %lo(D_800C05D0)($at)
    /* 6F030 8006E430 8FAD004C */  lw         $t5, 0x4C($sp)
    /* 6F034 8006E434 3C01800C */  lui        $at, %hi(D_800C01D0)
    /* 6F038 8006E438 460A4402 */  mul.s      $f16, $f8, $f10
    /* 6F03C 8006E43C 000D4080 */  sll        $t0, $t5, 2
    /* 6F040 8006E440 00280821 */  addu       $at, $at, $t0
    /* 6F044 8006E444 C43201D0 */  lwc1       $f18, %lo(D_800C01D0)($at)
    /* 6F048 8006E448 8FAA0058 */  lw         $t2, 0x58($sp)
    /* 6F04C 8006E44C 8FAE005C */  lw         $t6, 0x5C($sp)
    /* 6F050 8006E450 46109102 */  mul.s      $f4, $f18, $f16
    /* 6F054 8006E454 000A7880 */  sll        $t7, $t2, 2
    /* 6F058 8006E458 01EA7823 */  subu       $t7, $t7, $t2
    /* 6F05C 8006E45C 000F7880 */  sll        $t7, $t7, 2
    /* 6F060 8006E460 01EA7821 */  addu       $t7, $t7, $t2
    /* 6F064 8006E464 000F7880 */  sll        $t7, $t7, 2
    /* 6F068 8006E468 000E4880 */  sll        $t1, $t6, 2
    /* 6F06C 8006E46C 01E96021 */  addu       $t4, $t7, $t1
    /* 6F070 8006E470 03AC5821 */  addu       $t3, $sp, $t4
    /* 6F074 8006E474 E5640064 */  swc1       $f4, 0x64($t3)
    /* 6F078 8006E478 8FB8005C */  lw         $t8, 0x5C($sp)
    /* 6F07C 8006E47C 27190001 */  addiu      $t9, $t8, 0x1
    /* 6F080 8006E480 2B21000D */  slti       $at, $t9, 0xD
    /* 6F084 8006E484 1420FFB8 */  bnez       $at, .L8006E368
    /* 6F088 8006E488 AFB9005C */   sw        $t9, 0x5C($sp)
    /* 6F08C 8006E48C 8FAD0058 */  lw         $t5, 0x58($sp)
    /* 6F090 8006E490 25A80001 */  addiu      $t0, $t5, 0x1
    /* 6F094 8006E494 29010003 */  slti       $at, $t0, 0x3
    /* 6F098 8006E498 1420FFB2 */  bnez       $at, .L8006E364
    /* 6F09C 8006E49C AFA80058 */   sw        $t0, 0x58($sp)
    /* 6F0A0 8006E4A0 AFA0005C */  sw         $zero, 0x5C($sp)
    /* 6F0A4 8006E4A4 AFA00048 */  sw         $zero, 0x48($sp)
    /* 6F0A8 8006E4A8 8FAE01C8 */  lw         $t6, 0x1C8($sp)
    /* 6F0AC 8006E4AC 8FAA01C0 */  lw         $t2, 0x1C0($sp)
    /* 6F0B0 8006E4B0 000E7880 */  sll        $t7, $t6, 2
    /* 6F0B4 8006E4B4 014F4821 */  addu       $t1, $t2, $t7
    /* 6F0B8 8006E4B8 8D2C465C */  lw         $t4, 0x465C($t1)
    /* 6F0BC 8006E4BC AFAC0044 */  sw         $t4, 0x44($sp)
    /* 6F0C0 8006E4C0 8FB801C8 */  lw         $t8, 0x1C8($sp)
    /* 6F0C4 8006E4C4 8FAB01C0 */  lw         $t3, 0x1C0($sp)
    /* 6F0C8 8006E4C8 0018C8C0 */  sll        $t9, $t8, 3
    /* 6F0CC 8006E4CC 0338C821 */  addu       $t9, $t9, $t8
    /* 6F0D0 8006E4D0 0019CA00 */  sll        $t9, $t9, 8
    /* 6F0D4 8006E4D4 01796821 */  addu       $t5, $t3, $t9
    /* 6F0D8 8006E4D8 25A84664 */  addiu      $t0, $t5, 0x4664
    /* 6F0DC 8006E4DC AFA80040 */  sw         $t0, 0x40($sp)
    /* 6F0E0 8006E4E0 8FAA01C8 */  lw         $t2, 0x1C8($sp)
    /* 6F0E4 8006E4E4 8FAE01C0 */  lw         $t6, 0x1C0($sp)
    /* 6F0E8 8006E4E8 000A78C0 */  sll        $t7, $t2, 3
    /* 6F0EC 8006E4EC 01EA7821 */  addu       $t7, $t7, $t2
    /* 6F0F0 8006E4F0 000F7940 */  sll        $t7, $t7, 5
    /* 6F0F4 8006E4F4 01EA7821 */  addu       $t7, $t7, $t2
    /* 6F0F8 8006E4F8 000F7880 */  sll        $t7, $t7, 2
    /* 6F0FC 8006E4FC 01CF4821 */  addu       $t1, $t6, $t7
    /* 6F100 8006E500 252C3F94 */  addiu      $t4, $t1, 0x3F94
    /* 6F104 8006E504 AFAC003C */  sw         $t4, 0x3C($sp)
    /* 6F108 8006E508 8FAB01C8 */  lw         $t3, 0x1C8($sp)
    /* 6F10C 8006E50C 8FB801C0 */  lw         $t8, 0x1C0($sp)
    /* 6F110 8006E510 000BC8C0 */  sll        $t9, $t3, 3
    /* 6F114 8006E514 032BC821 */  addu       $t9, $t9, $t3
    /* 6F118 8006E518 0019C940 */  sll        $t9, $t9, 5
    /* 6F11C 8006E51C 032BC821 */  addu       $t9, $t9, $t3
    /* 6F120 8006E520 0019C840 */  sll        $t9, $t9, 1
    /* 6F124 8006E524 03196821 */  addu       $t5, $t8, $t9
    /* 6F128 8006E528 25A84418 */  addiu      $t0, $t5, 0x4418
    /* 6F12C 8006E52C AFA80038 */  sw         $t0, 0x38($sp)
    /* 6F130 8006E530 8FAE01C4 */  lw         $t6, 0x1C4($sp)
    /* 6F134 8006E534 8FAA01C0 */  lw         $t2, 0x1C0($sp)
    /* 6F138 8006E538 8FAC01C8 */  lw         $t4, 0x1C8($sp)
    /* 6F13C 8006E53C 000E7880 */  sll        $t7, $t6, 2
    /* 6F140 8006E540 014F4821 */  addu       $t1, $t2, $t7
    /* 6F144 8006E544 000C5880 */  sll        $t3, $t4, 2
    /* 6F148 8006E548 012BC021 */  addu       $t8, $t1, $t3
    /* 6F14C 8006E54C 8F103CA0 */  lw         $s0, 0x3CA0($t8)
    /* 6F150 8006E550 3A100002 */  xori       $s0, $s0, 0x2
    /* 6F154 8006E554 2E100001 */  sltiu      $s0, $s0, 0x1
    /* 6F158 8006E558 12000003 */  beqz       $s0, .L8006E568
    /* 6F15C 8006E55C 00000000 */   nop
    /* 6F160 8006E560 8F103CA8 */  lw         $s0, 0x3CA8($t8)
    /* 6F164 8006E564 2E100001 */  sltiu      $s0, $s0, 0x1
  .L8006E568:
    /* 6F168 8006E568 AFB00034 */  sw         $s0, 0x34($sp)
    /* 6F16C 8006E56C 8FAD01C4 */  lw         $t5, 0x1C4($sp)
    /* 6F170 8006E570 8FB901C0 */  lw         $t9, 0x1C0($sp)
    /* 6F174 8006E574 8FAA01C8 */  lw         $t2, 0x1C8($sp)
    /* 6F178 8006E578 000D4080 */  sll        $t0, $t5, 2
    /* 6F17C 8006E57C 03287021 */  addu       $t6, $t9, $t0
    /* 6F180 8006E580 000A7880 */  sll        $t7, $t2, 2
    /* 6F184 8006E584 01CF6021 */  addu       $t4, $t6, $t7
    /* 6F188 8006E588 8D903CA0 */  lw         $s0, 0x3CA0($t4)
    /* 6F18C 8006E58C 3A100002 */  xori       $s0, $s0, 0x2
    /* 6F190 8006E590 2E100001 */  sltiu      $s0, $s0, 0x1
    /* 6F194 8006E594 12000003 */  beqz       $s0, .L8006E5A4
    /* 6F198 8006E598 00000000 */   nop
    /* 6F19C 8006E59C 8D903CA8 */  lw         $s0, 0x3CA8($t4)
    /* 6F1A0 8006E5A0 0010802B */  sltu       $s0, $zero, $s0
  .L8006E5A4:
    /* 6F1A4 8006E5A4 AFB00030 */  sw         $s0, 0x30($sp)
    /* 6F1A8 8006E5A8 8FAB01C4 */  lw         $t3, 0x1C4($sp)
    /* 6F1AC 8006E5AC 8FA901C0 */  lw         $t1, 0x1C0($sp)
    /* 6F1B0 8006E5B0 8FB901C8 */  lw         $t9, 0x1C8($sp)
    /* 6F1B4 8006E5B4 000BC080 */  sll        $t8, $t3, 2
    /* 6F1B8 8006E5B8 01386821 */  addu       $t5, $t1, $t8
    /* 6F1BC 8006E5BC 00194080 */  sll        $t0, $t9, 2
    /* 6F1C0 8006E5C0 01A85021 */  addu       $t2, $t5, $t0
    /* 6F1C4 8006E5C4 8D4E3C98 */  lw         $t6, 0x3C98($t2)
    /* 6F1C8 8006E5C8 AFAE002C */  sw         $t6, 0x2C($sp)
    /* 6F1CC 8006E5CC 8FAF0048 */  lw         $t7, 0x48($sp)
    /* 6F1D0 8006E5D0 8FAC0044 */  lw         $t4, 0x44($sp)
    /* 6F1D4 8006E5D4 01EC082A */  slt        $at, $t7, $t4
    /* 6F1D8 8006E5D8 102001A9 */  beqz       $at, .L8006EC80
    /* 6F1DC 8006E5DC 00000000 */   nop
  .L8006E5E0:
    /* 6F1E0 8006E5E0 8FAB01B8 */  lw         $t3, 0x1B8($sp)
    /* 6F1E4 8006E5E4 8FA90044 */  lw         $t1, 0x44($sp)
    /* 6F1E8 8006E5E8 012B082A */  slt        $at, $t1, $t3
    /* 6F1EC 8006E5EC 10200003 */  beqz       $at, .L8006E5FC
    /* 6F1F0 8006E5F0 00000000 */   nop
    /* 6F1F4 8006E5F4 8FB80044 */  lw         $t8, 0x44($sp)
    /* 6F1F8 8006E5F8 AFB801B8 */  sw         $t8, 0x1B8($sp)
  .L8006E5FC:
    /* 6F1FC 8006E5FC 8FB9002C */  lw         $t9, 0x2C($sp)
    /* 6F200 8006E600 1320001F */  beqz       $t9, .L8006E680
    /* 6F204 8006E604 00000000 */   nop
    /* 6F208 8006E608 8FAD0034 */  lw         $t5, 0x34($sp)
    /* 6F20C 8006E60C 15A00008 */  bnez       $t5, .L8006E630
    /* 6F210 8006E610 00000000 */   nop
    /* 6F214 8006E614 8FA80030 */  lw         $t0, 0x30($sp)
    /* 6F218 8006E618 11000019 */  beqz       $t0, .L8006E680
    /* 6F21C 8006E61C 00000000 */   nop
    /* 6F220 8006E620 8FAA0048 */  lw         $t2, 0x48($sp)
    /* 6F224 8006E624 29410024 */  slti       $at, $t2, 0x24
    /* 6F228 8006E628 14200015 */  bnez       $at, .L8006E680
    /* 6F22C 8006E62C 00000000 */   nop
  .L8006E630:
    /* 6F230 8006E630 8FAE0048 */  lw         $t6, 0x48($sp)
    /* 6F234 8006E634 8FAF01B4 */  lw         $t7, 0x1B4($sp)
    /* 6F238 8006E638 8FAB01B0 */  lw         $t3, 0x1B0($sp)
    /* 6F23C 8006E63C 01CF6023 */  subu       $t4, $t6, $t7
    /* 6F240 8006E640 018B001A */  div        $zero, $t4, $t3
    /* 6F244 8006E644 00004812 */  mflo       $t1
    /* 6F248 8006E648 AFA90058 */  sw         $t1, 0x58($sp)
    /* 6F24C 8006E64C 15600002 */  bnez       $t3, .L8006E658
    /* 6F250 8006E650 00000000 */   nop
    /* 6F254 8006E654 0007000D */  break      7
  .L8006E658:
    /* 6F258 8006E658 2401FFFF */  addiu      $at, $zero, -0x1
    /* 6F25C 8006E65C 15610004 */  bne        $t3, $at, .L8006E670
    /* 6F260 8006E660 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 6F264 8006E664 15810002 */  bne        $t4, $at, .L8006E670
    /* 6F268 8006E668 00000000 */   nop
    /* 6F26C 8006E66C 0006000D */  break      6
  .L8006E670:
    /* 6F270 8006E670 8FB801B4 */  lw         $t8, 0x1B4($sp)
    /* 6F274 8006E674 8FB901B0 */  lw         $t9, 0x1B0($sp)
    /* 6F278 8006E678 03196821 */  addu       $t5, $t8, $t9
    /* 6F27C 8006E67C AFAD0028 */  sw         $t5, 0x28($sp)
  .L8006E680:
    /* 6F280 8006E680 8FA80048 */  lw         $t0, 0x48($sp)
    /* 6F284 8006E684 8FAA01B8 */  lw         $t2, 0x1B8($sp)
    /* 6F288 8006E688 010A082A */  slt        $at, $t0, $t2
    /* 6F28C 8006E68C 1020008F */  beqz       $at, .L8006E8CC
    /* 6F290 8006E690 00000000 */   nop
  .L8006E694:
    /* 6F294 8006E694 8FAE002C */  lw         $t6, 0x2C($sp)
    /* 6F298 8006E698 11C00054 */  beqz       $t6, .L8006E7EC
    /* 6F29C 8006E69C 00000000 */   nop
    /* 6F2A0 8006E6A0 8FAF0034 */  lw         $t7, 0x34($sp)
    /* 6F2A4 8006E6A4 15E00008 */  bnez       $t7, .L8006E6C8
    /* 6F2A8 8006E6A8 00000000 */   nop
    /* 6F2AC 8006E6AC 8FAC0030 */  lw         $t4, 0x30($sp)
    /* 6F2B0 8006E6B0 1180004E */  beqz       $t4, .L8006E7EC
    /* 6F2B4 8006E6B4 00000000 */   nop
    /* 6F2B8 8006E6B8 8FAB0048 */  lw         $t3, 0x48($sp)
    /* 6F2BC 8006E6BC 29610024 */  slti       $at, $t3, 0x24
    /* 6F2C0 8006E6C0 1420004A */  bnez       $at, .L8006E7EC
    /* 6F2C4 8006E6C4 00000000 */   nop
  .L8006E6C8:
    /* 6F2C8 8006E6C8 8FA90048 */  lw         $t1, 0x48($sp)
    /* 6F2CC 8006E6CC 8FB80028 */  lw         $t8, 0x28($sp)
    /* 6F2D0 8006E6D0 0138082A */  slt        $at, $t1, $t8
    /* 6F2D4 8006E6D4 14200008 */  bnez       $at, .L8006E6F8
    /* 6F2D8 8006E6D8 00000000 */   nop
    /* 6F2DC 8006E6DC 8FB90028 */  lw         $t9, 0x28($sp)
    /* 6F2E0 8006E6E0 8FAD01B0 */  lw         $t5, 0x1B0($sp)
    /* 6F2E4 8006E6E4 032D4021 */  addu       $t0, $t9, $t5
    /* 6F2E8 8006E6E8 AFA80028 */  sw         $t0, 0x28($sp)
    /* 6F2EC 8006E6EC 8FAA0058 */  lw         $t2, 0x58($sp)
    /* 6F2F0 8006E6F0 254E0001 */  addiu      $t6, $t2, 0x1
    /* 6F2F4 8006E6F4 AFAE0058 */  sw         $t6, 0x58($sp)
  .L8006E6F8:
    /* 6F2F8 8006E6F8 8FAF0058 */  lw         $t7, 0x58($sp)
    /* 6F2FC 8006E6FC 27AB0064 */  addiu      $t3, $sp, 0x64
    /* 6F300 8006E700 000F6080 */  sll        $t4, $t7, 2
    /* 6F304 8006E704 018F6023 */  subu       $t4, $t4, $t7
    /* 6F308 8006E708 000C6080 */  sll        $t4, $t4, 2
    /* 6F30C 8006E70C 018F6021 */  addu       $t4, $t4, $t7
    /* 6F310 8006E710 000C6080 */  sll        $t4, $t4, 2
    /* 6F314 8006E714 018B4821 */  addu       $t1, $t4, $t3
    /* 6F318 8006E718 AFA90024 */  sw         $t1, 0x24($sp)
    /* 6F31C 8006E71C 8FB80038 */  lw         $t8, 0x38($sp)
    /* 6F320 8006E720 93100000 */  lbu        $s0, 0x0($t8)
    /* 6F324 8006E724 27190001 */  addiu      $t9, $t8, 0x1
    /* 6F328 8006E728 AFB90038 */  sw         $t9, 0x38($sp)
    /* 6F32C 8006E72C 12000018 */  beqz       $s0, .L8006E790
    /* 6F330 8006E730 00000000 */   nop
    /* 6F334 8006E734 8FAC003C */  lw         $t4, 0x3C($sp)
    /* 6F338 8006E738 8FA8005C */  lw         $t0, 0x5C($sp)
    /* 6F33C 8006E73C 3C0F800C */  lui        $t7, %hi(D_800C01C8)
    /* 6F340 8006E740 858B0000 */  lh         $t3, 0x0($t4)
    /* 6F344 8006E744 8DEF01C8 */  lw         $t7, %lo(D_800C01C8)($t7)
    /* 6F348 8006E748 8FAD0024 */  lw         $t5, 0x24($sp)
    /* 6F34C 8006E74C 00085080 */  sll        $t2, $t0, 2
    /* 6F350 8006E750 000B4880 */  sll        $t1, $t3, 2
    /* 6F354 8006E754 01E9C021 */  addu       $t8, $t7, $t1
    /* 6F358 8006E758 01AA7021 */  addu       $t6, $t5, $t2
    /* 6F35C 8006E75C C5C60000 */  lwc1       $f6, 0x0($t6)
    /* 6F360 8006E760 C7080000 */  lwc1       $f8, 0x0($t8)
    /* 6F364 8006E764 8FB90040 */  lw         $t9, 0x40($sp)
    /* 6F368 8006E768 46083282 */  mul.s      $f10, $f6, $f8
    /* 6F36C 8006E76C 46005487 */  neg.s      $f18, $f10
    /* 6F370 8006E770 E7320000 */  swc1       $f18, 0x0($t9)
    /* 6F374 8006E774 8FAA003C */  lw         $t2, 0x3C($sp)
    /* 6F378 8006E778 8FA80040 */  lw         $t0, 0x40($sp)
    /* 6F37C 8006E77C 254E0002 */  addiu      $t6, $t2, 0x2
    /* 6F380 8006E780 250D0004 */  addiu      $t5, $t0, 0x4
    /* 6F384 8006E784 AFAD0040 */  sw         $t5, 0x40($sp)
    /* 6F388 8006E788 10000016 */  b          .L8006E7E4
    /* 6F38C 8006E78C AFAE003C */   sw        $t6, 0x3C($sp)
  .L8006E790:
    /* 6F390 8006E790 8FB9003C */  lw         $t9, 0x3C($sp)
    /* 6F394 8006E794 8FAB005C */  lw         $t3, 0x5C($sp)
    /* 6F398 8006E798 3C18800C */  lui        $t8, %hi(D_800C01C8)
    /* 6F39C 8006E79C 87280000 */  lh         $t0, 0x0($t9)
    /* 6F3A0 8006E7A0 8F1801C8 */  lw         $t8, %lo(D_800C01C8)($t8)
    /* 6F3A4 8006E7A4 8FAC0024 */  lw         $t4, 0x24($sp)
    /* 6F3A8 8006E7A8 000B7880 */  sll        $t7, $t3, 2
    /* 6F3AC 8006E7AC 00086880 */  sll        $t5, $t0, 2
    /* 6F3B0 8006E7B0 030D5021 */  addu       $t2, $t8, $t5
    /* 6F3B4 8006E7B4 018F4821 */  addu       $t1, $t4, $t7
    /* 6F3B8 8006E7B8 C5300000 */  lwc1       $f16, 0x0($t1)
    /* 6F3BC 8006E7BC C5440000 */  lwc1       $f4, 0x0($t2)
    /* 6F3C0 8006E7C0 8FAE0040 */  lw         $t6, 0x40($sp)
    /* 6F3C4 8006E7C4 46048182 */  mul.s      $f6, $f16, $f4
    /* 6F3C8 8006E7C8 E5C60000 */  swc1       $f6, 0x0($t6)
    /* 6F3CC 8006E7CC 8FAF003C */  lw         $t7, 0x3C($sp)
    /* 6F3D0 8006E7D0 8FAB0040 */  lw         $t3, 0x40($sp)
    /* 6F3D4 8006E7D4 25E90002 */  addiu      $t1, $t7, 0x2
    /* 6F3D8 8006E7D8 256C0004 */  addiu      $t4, $t3, 0x4
    /* 6F3DC 8006E7DC AFAC0040 */  sw         $t4, 0x40($sp)
    /* 6F3E0 8006E7E0 AFA9003C */  sw         $t1, 0x3C($sp)
  .L8006E7E4:
    /* 6F3E4 8006E7E4 10000031 */  b          .L8006E8AC
    /* 6F3E8 8006E7E8 00000000 */   nop
  .L8006E7EC:
    /* 6F3EC 8006E7EC 8FB90038 */  lw         $t9, 0x38($sp)
    /* 6F3F0 8006E7F0 93300000 */  lbu        $s0, 0x0($t9)
    /* 6F3F4 8006E7F4 27280001 */  addiu      $t0, $t9, 0x1
    /* 6F3F8 8006E7F8 AFA80038 */  sw         $t0, 0x38($sp)
    /* 6F3FC 8006E7FC 12000017 */  beqz       $s0, .L8006E85C
    /* 6F400 8006E800 00000000 */   nop
    /* 6F404 8006E804 8FAD003C */  lw         $t5, 0x3C($sp)
    /* 6F408 8006E808 8FAC005C */  lw         $t4, 0x5C($sp)
    /* 6F40C 8006E80C 3C18800C */  lui        $t8, %hi(D_800C01C8)
    /* 6F410 8006E810 85AA0000 */  lh         $t2, 0x0($t5)
    /* 6F414 8006E814 8F1801C8 */  lw         $t8, %lo(D_800C01C8)($t8)
    /* 6F418 8006E818 000C7880 */  sll        $t7, $t4, 2
    /* 6F41C 8006E81C 000A7080 */  sll        $t6, $t2, 2
    /* 6F420 8006E820 03AF4821 */  addu       $t1, $sp, $t7
    /* 6F424 8006E824 030E5821 */  addu       $t3, $t8, $t6
    /* 6F428 8006E828 C5680000 */  lwc1       $f8, 0x0($t3)
    /* 6F42C 8006E82C C52A0100 */  lwc1       $f10, 0x100($t1)
    /* 6F430 8006E830 8FB90040 */  lw         $t9, 0x40($sp)
    /* 6F434 8006E834 46085482 */  mul.s      $f18, $f10, $f8
    /* 6F438 8006E838 46009407 */  neg.s      $f16, $f18
    /* 6F43C 8006E83C E7300000 */  swc1       $f16, 0x0($t9)
    /* 6F440 8006E840 8FAA003C */  lw         $t2, 0x3C($sp)
    /* 6F444 8006E844 8FA80040 */  lw         $t0, 0x40($sp)
    /* 6F448 8006E848 25580002 */  addiu      $t8, $t2, 0x2
    /* 6F44C 8006E84C 250D0004 */  addiu      $t5, $t0, 0x4
    /* 6F450 8006E850 AFAD0040 */  sw         $t5, 0x40($sp)
    /* 6F454 8006E854 10000015 */  b          .L8006E8AC
    /* 6F458 8006E858 AFB8003C */   sw        $t8, 0x3C($sp)
  .L8006E85C:
    /* 6F45C 8006E85C 8FAB003C */  lw         $t3, 0x3C($sp)
    /* 6F460 8006E860 8FB9005C */  lw         $t9, 0x5C($sp)
    /* 6F464 8006E864 3C0E800C */  lui        $t6, %hi(D_800C01C8)
    /* 6F468 8006E868 856C0000 */  lh         $t4, 0x0($t3)
    /* 6F46C 8006E86C 8DCE01C8 */  lw         $t6, %lo(D_800C01C8)($t6)
    /* 6F470 8006E870 00194080 */  sll        $t0, $t9, 2
    /* 6F474 8006E874 000C7880 */  sll        $t7, $t4, 2
    /* 6F478 8006E878 03A86821 */  addu       $t5, $sp, $t0
    /* 6F47C 8006E87C 01CF4821 */  addu       $t1, $t6, $t7
    /* 6F480 8006E880 C5240000 */  lwc1       $f4, 0x0($t1)
    /* 6F484 8006E884 C5A60100 */  lwc1       $f6, 0x100($t5)
    /* 6F488 8006E888 8FAA0040 */  lw         $t2, 0x40($sp)
    /* 6F48C 8006E88C 46043282 */  mul.s      $f10, $f6, $f4
    /* 6F490 8006E890 E54A0000 */  swc1       $f10, 0x0($t2)
    /* 6F494 8006E894 8FAC003C */  lw         $t4, 0x3C($sp)
    /* 6F498 8006E898 8FB80040 */  lw         $t8, 0x40($sp)
    /* 6F49C 8006E89C 258E0002 */  addiu      $t6, $t4, 0x2
    /* 6F4A0 8006E8A0 270B0004 */  addiu      $t3, $t8, 0x4
    /* 6F4A4 8006E8A4 AFAB0040 */  sw         $t3, 0x40($sp)
    /* 6F4A8 8006E8A8 AFAE003C */  sw         $t6, 0x3C($sp)
  .L8006E8AC:
    /* 6F4AC 8006E8AC 8FAF0048 */  lw         $t7, 0x48($sp)
    /* 6F4B0 8006E8B0 25E90001 */  addiu      $t1, $t7, 0x1
    /* 6F4B4 8006E8B4 AFA90048 */  sw         $t1, 0x48($sp)
    /* 6F4B8 8006E8B8 8FB90048 */  lw         $t9, 0x48($sp)
    /* 6F4BC 8006E8BC 8FA801B8 */  lw         $t0, 0x1B8($sp)
    /* 6F4C0 8006E8C0 0328082A */  slt        $at, $t9, $t0
    /* 6F4C4 8006E8C4 1420FF73 */  bnez       $at, .L8006E694
    /* 6F4C8 8006E8C8 00000000 */   nop
  .L8006E8CC:
    /* 6F4CC 8006E8CC 8FAA01C4 */  lw         $t2, 0x1C4($sp)
    /* 6F4D0 8006E8D0 8FAD01C0 */  lw         $t5, 0x1C0($sp)
    /* 6F4D4 8006E8D4 8FAC01C8 */  lw         $t4, 0x1C8($sp)
    /* 6F4D8 8006E8D8 000AC080 */  sll        $t8, $t2, 2
    /* 6F4DC 8006E8DC 01B85821 */  addu       $t3, $t5, $t8
    /* 6F4E0 8006E8E0 000C7080 */  sll        $t6, $t4, 2
    /* 6F4E4 8006E8E4 016E7821 */  addu       $t7, $t3, $t6
    /* 6F4E8 8006E8E8 8DE93C98 */  lw         $t1, 0x3C98($t7)
    /* 6F4EC 8006E8EC 112000D0 */  beqz       $t1, .L8006EC30
    /* 6F4F0 8006E8F0 00000000 */   nop
    /* 6F4F4 8006E8F4 8DF93CA0 */  lw         $t9, 0x3CA0($t7)
    /* 6F4F8 8006E8F8 24010002 */  addiu      $at, $zero, 0x2
    /* 6F4FC 8006E8FC 172100CC */  bne        $t9, $at, .L8006EC30
    /* 6F500 8006E900 00000000 */   nop
    /* 6F504 8006E904 8FAA01C4 */  lw         $t2, 0x1C4($sp)
    /* 6F508 8006E908 8FA801C0 */  lw         $t0, 0x1C0($sp)
    /* 6F50C 8006E90C 8FAC01C8 */  lw         $t4, 0x1C8($sp)
    /* 6F510 8006E910 000A6880 */  sll        $t5, $t2, 2
    /* 6F514 8006E914 010DC021 */  addu       $t8, $t0, $t5
    /* 6F518 8006E918 000C5880 */  sll        $t3, $t4, 2
    /* 6F51C 8006E91C 030B7021 */  addu       $t6, $t8, $t3
    /* 6F520 8006E920 8DC93CA8 */  lw         $t1, 0x3CA8($t6)
    /* 6F524 8006E924 1120008E */  beqz       $t1, .L8006EB60
    /* 6F528 8006E928 00000000 */   nop
    /* 6F52C 8006E92C 8FAF01BC */  lw         $t7, 0x1BC($sp)
    /* 6F530 8006E930 3C0A800A */  lui        $t2, %hi(D_8009FF78)
    /* 6F534 8006E934 8FA80048 */  lw         $t0, 0x48($sp)
    /* 6F538 8006E938 000FC8C0 */  sll        $t9, $t7, 3
    /* 6F53C 8006E93C 032FC821 */  addu       $t9, $t9, $t7
    /* 6F540 8006E940 0019C880 */  sll        $t9, $t9, 2
    /* 6F544 8006E944 032FC821 */  addu       $t9, $t9, $t7
    /* 6F548 8006E948 0019C840 */  sll        $t9, $t9, 1
    /* 6F54C 8006E94C 01595021 */  addu       $t2, $t2, $t9
    /* 6F550 8006E950 854AFF78 */  lh         $t2, %lo(D_8009FF78)($t2)
    /* 6F554 8006E954 15480031 */  bne        $t2, $t0, .L8006EA1C
    /* 6F558 8006E958 00000000 */   nop
    /* 6F55C 8006E95C 8FAD01BC */  lw         $t5, 0x1BC($sp)
    /* 6F560 8006E960 3C18800A */  lui        $t8, %hi(D_8009FF9E)
    /* 6F564 8006E964 000D60C0 */  sll        $t4, $t5, 3
    /* 6F568 8006E968 018D6021 */  addu       $t4, $t4, $t5
    /* 6F56C 8006E96C 000C6080 */  sll        $t4, $t4, 2
    /* 6F570 8006E970 018D6021 */  addu       $t4, $t4, $t5
    /* 6F574 8006E974 000C6040 */  sll        $t4, $t4, 1
    /* 6F578 8006E978 030CC021 */  addu       $t8, $t8, $t4
    /* 6F57C 8006E97C 8718FF9E */  lh         $t8, %lo(D_8009FF9E)($t8)
    /* 6F580 8006E980 00185880 */  sll        $t3, $t8, 2
    /* 6F584 8006E984 01785823 */  subu       $t3, $t3, $t8
    /* 6F588 8006E988 AFAB01B8 */  sw         $t3, 0x1B8($sp)
    /* 6F58C 8006E98C 240E0003 */  addiu      $t6, $zero, 0x3
    /* 6F590 8006E990 AFAE005C */  sw         $t6, 0x5C($sp)
    /* 6F594 8006E994 8FA901BC */  lw         $t1, 0x1BC($sp)
    /* 6F598 8006E998 8FB9005C */  lw         $t9, 0x5C($sp)
    /* 6F59C 8006E99C 3C0D800A */  lui        $t5, %hi(D_8009FF68)
    /* 6F5A0 8006E9A0 000978C0 */  sll        $t7, $t1, 3
    /* 6F5A4 8006E9A4 01E97821 */  addu       $t7, $t7, $t1
    /* 6F5A8 8006E9A8 000F7880 */  sll        $t7, $t7, 2
    /* 6F5AC 8006E9AC 01E97821 */  addu       $t7, $t7, $t1
    /* 6F5B0 8006E9B0 000F7840 */  sll        $t7, $t7, 1
    /* 6F5B4 8006E9B4 00195040 */  sll        $t2, $t9, 1
    /* 6F5B8 8006E9B8 25ADFF68 */  addiu      $t5, $t5, %lo(D_8009FF68)
    /* 6F5BC 8006E9BC 01EA4021 */  addu       $t0, $t7, $t2
    /* 6F5C0 8006E9C0 01EA5821 */  addu       $t3, $t7, $t2
    /* 6F5C4 8006E9C4 016D7021 */  addu       $t6, $t3, $t5
    /* 6F5C8 8006E9C8 010D6021 */  addu       $t4, $t0, $t5
    /* 6F5CC 8006E9CC 85980030 */  lh         $t8, 0x30($t4)
    /* 6F5D0 8006E9D0 85C9002E */  lh         $t1, 0x2E($t6)
    /* 6F5D4 8006E9D4 0309C823 */  subu       $t9, $t8, $t1
    /* 6F5D8 8006E9D8 AFB901B0 */  sw         $t9, 0x1B0($sp)
    /* 6F5DC 8006E9DC 8FA801BC */  lw         $t0, 0x1BC($sp)
    /* 6F5E0 8006E9E0 8FAF005C */  lw         $t7, 0x5C($sp)
    /* 6F5E4 8006E9E4 3C0D800A */  lui        $t5, %hi(D_8009FF96)
    /* 6F5E8 8006E9E8 000860C0 */  sll        $t4, $t0, 3
    /* 6F5EC 8006E9EC 01886021 */  addu       $t4, $t4, $t0
    /* 6F5F0 8006E9F0 000C6080 */  sll        $t4, $t4, 2
    /* 6F5F4 8006E9F4 01886021 */  addu       $t4, $t4, $t0
    /* 6F5F8 8006E9F8 000C6040 */  sll        $t4, $t4, 1
    /* 6F5FC 8006E9FC 000F5040 */  sll        $t2, $t7, 1
    /* 6F600 8006EA00 018A5821 */  addu       $t3, $t4, $t2
    /* 6F604 8006EA04 01AB6821 */  addu       $t5, $t5, $t3
    /* 6F608 8006EA08 85ADFF96 */  lh         $t5, %lo(D_8009FF96)($t5)
    /* 6F60C 8006EA0C 000D7080 */  sll        $t6, $t5, 2
    /* 6F610 8006EA10 01CD7023 */  subu       $t6, $t6, $t5
    /* 6F614 8006EA14 10000050 */  b          .L8006EB58
    /* 6F618 8006EA18 AFAE01B4 */   sw        $t6, 0x1B4($sp)
  .L8006EA1C:
    /* 6F61C 8006EA1C 8FA901BC */  lw         $t1, 0x1BC($sp)
    /* 6F620 8006EA20 3C08800A */  lui        $t0, %hi(D_8009FF78)
    /* 6F624 8006EA24 8FB80048 */  lw         $t8, 0x48($sp)
    /* 6F628 8006EA28 0009C8C0 */  sll        $t9, $t1, 3
    /* 6F62C 8006EA2C 0329C821 */  addu       $t9, $t9, $t1
    /* 6F630 8006EA30 0019C880 */  sll        $t9, $t9, 2
    /* 6F634 8006EA34 0329C821 */  addu       $t9, $t9, $t1
    /* 6F638 8006EA38 0019C840 */  sll        $t9, $t9, 1
    /* 6F63C 8006EA3C 01194021 */  addu       $t0, $t0, $t9
    /* 6F640 8006EA40 8508FF78 */  lh         $t0, %lo(D_8009FF78)($t0)
    /* 6F644 8006EA44 0308082A */  slt        $at, $t8, $t0
    /* 6F648 8006EA48 10200011 */  beqz       $at, .L8006EA90
    /* 6F64C 8006EA4C 00000000 */   nop
    /* 6F650 8006EA50 8FAF01BC */  lw         $t7, 0x1BC($sp)
    /* 6F654 8006EA54 8FB0005C */  lw         $s0, 0x5C($sp)
    /* 6F658 8006EA58 3C0D800A */  lui        $t5, %hi(D_8009FF6A)
    /* 6F65C 8006EA5C 000F60C0 */  sll        $t4, $t7, 3
    /* 6F660 8006EA60 018F6021 */  addu       $t4, $t4, $t7
    /* 6F664 8006EA64 000C6080 */  sll        $t4, $t4, 2
    /* 6F668 8006EA68 018F6021 */  addu       $t4, $t4, $t7
    /* 6F66C 8006EA6C 26100001 */  addiu      $s0, $s0, 0x1
    /* 6F670 8006EA70 00105040 */  sll        $t2, $s0, 1
    /* 6F674 8006EA74 000C6040 */  sll        $t4, $t4, 1
    /* 6F678 8006EA78 018A5821 */  addu       $t3, $t4, $t2
    /* 6F67C 8006EA7C 01AB6821 */  addu       $t5, $t5, $t3
    /* 6F680 8006EA80 85ADFF6A */  lh         $t5, %lo(D_8009FF6A)($t5)
    /* 6F684 8006EA84 AFB0005C */  sw         $s0, 0x5C($sp)
    /* 6F688 8006EA88 10000033 */  b          .L8006EB58
    /* 6F68C 8006EA8C AFAD01B8 */   sw        $t5, 0x1B8($sp)
  .L8006EA90:
    /* 6F690 8006EA90 8FAE01BC */  lw         $t6, 0x1BC($sp)
    /* 6F694 8006EA94 8FB0005C */  lw         $s0, 0x5C($sp)
    /* 6F698 8006EA98 3C08800A */  lui        $t0, %hi(D_8009FF98)
    /* 6F69C 8006EA9C 000E48C0 */  sll        $t1, $t6, 3
    /* 6F6A0 8006EAA0 012E4821 */  addu       $t1, $t1, $t6
    /* 6F6A4 8006EAA4 00094880 */  sll        $t1, $t1, 2
    /* 6F6A8 8006EAA8 012E4821 */  addu       $t1, $t1, $t6
    /* 6F6AC 8006EAAC 26100001 */  addiu      $s0, $s0, 0x1
    /* 6F6B0 8006EAB0 0010C840 */  sll        $t9, $s0, 1
    /* 6F6B4 8006EAB4 00094840 */  sll        $t1, $t1, 1
    /* 6F6B8 8006EAB8 0139C021 */  addu       $t8, $t1, $t9
    /* 6F6BC 8006EABC 01184021 */  addu       $t0, $t0, $t8
    /* 6F6C0 8006EAC0 8508FF98 */  lh         $t0, %lo(D_8009FF98)($t0)
    /* 6F6C4 8006EAC4 AFB0005C */  sw         $s0, 0x5C($sp)
    /* 6F6C8 8006EAC8 00087880 */  sll        $t7, $t0, 2
    /* 6F6CC 8006EACC 01E87823 */  subu       $t7, $t7, $t0
    /* 6F6D0 8006EAD0 AFAF01B8 */  sw         $t7, 0x1B8($sp)
    /* 6F6D4 8006EAD4 8FAC01BC */  lw         $t4, 0x1BC($sp)
    /* 6F6D8 8006EAD8 8FAB005C */  lw         $t3, 0x5C($sp)
    /* 6F6DC 8006EADC 3C09800A */  lui        $t1, %hi(D_8009FF68)
    /* 6F6E0 8006EAE0 000C50C0 */  sll        $t2, $t4, 3
    /* 6F6E4 8006EAE4 014C5021 */  addu       $t2, $t2, $t4
    /* 6F6E8 8006EAE8 000A5080 */  sll        $t2, $t2, 2
    /* 6F6EC 8006EAEC 014C5021 */  addu       $t2, $t2, $t4
    /* 6F6F0 8006EAF0 000A5040 */  sll        $t2, $t2, 1
    /* 6F6F4 8006EAF4 000B6840 */  sll        $t5, $t3, 1
    /* 6F6F8 8006EAF8 2529FF68 */  addiu      $t1, $t1, %lo(D_8009FF68)
    /* 6F6FC 8006EAFC 014D7021 */  addu       $t6, $t2, $t5
    /* 6F700 8006EB00 014D4021 */  addu       $t0, $t2, $t5
    /* 6F704 8006EB04 01097821 */  addu       $t7, $t0, $t1
    /* 6F708 8006EB08 01C9C821 */  addu       $t9, $t6, $t1
    /* 6F70C 8006EB0C 87380030 */  lh         $t8, 0x30($t9)
    /* 6F710 8006EB10 85EC002E */  lh         $t4, 0x2E($t7)
    /* 6F714 8006EB14 030C5823 */  subu       $t3, $t8, $t4
    /* 6F718 8006EB18 AFAB01B0 */  sw         $t3, 0x1B0($sp)
    /* 6F71C 8006EB1C 8FAE01BC */  lw         $t6, 0x1BC($sp)
    /* 6F720 8006EB20 8FAA005C */  lw         $t2, 0x5C($sp)
    /* 6F724 8006EB24 3C09800A */  lui        $t1, %hi(D_8009FF96)
    /* 6F728 8006EB28 000EC8C0 */  sll        $t9, $t6, 3
    /* 6F72C 8006EB2C 032EC821 */  addu       $t9, $t9, $t6
    /* 6F730 8006EB30 0019C880 */  sll        $t9, $t9, 2
    /* 6F734 8006EB34 032EC821 */  addu       $t9, $t9, $t6
    /* 6F738 8006EB38 0019C840 */  sll        $t9, $t9, 1
    /* 6F73C 8006EB3C 000A6840 */  sll        $t5, $t2, 1
    /* 6F740 8006EB40 032D4021 */  addu       $t0, $t9, $t5
    /* 6F744 8006EB44 01284821 */  addu       $t1, $t1, $t0
    /* 6F748 8006EB48 8529FF96 */  lh         $t1, %lo(D_8009FF96)($t1)
    /* 6F74C 8006EB4C 00097880 */  sll        $t7, $t1, 2
    /* 6F750 8006EB50 01E97823 */  subu       $t7, $t7, $t1
    /* 6F754 8006EB54 AFAF01B4 */  sw         $t7, 0x1B4($sp)
  .L8006EB58:
    /* 6F758 8006EB58 10000033 */  b          .L8006EC28
    /* 6F75C 8006EB5C 00000000 */   nop
  .L8006EB60:
    /* 6F760 8006EB60 8FB801BC */  lw         $t8, 0x1BC($sp)
    /* 6F764 8006EB64 8FB0005C */  lw         $s0, 0x5C($sp)
    /* 6F768 8006EB68 3C0A800A */  lui        $t2, %hi(D_8009FF98)
    /* 6F76C 8006EB6C 001860C0 */  sll        $t4, $t8, 3
    /* 6F770 8006EB70 01986021 */  addu       $t4, $t4, $t8
    /* 6F774 8006EB74 000C6080 */  sll        $t4, $t4, 2
    /* 6F778 8006EB78 01986021 */  addu       $t4, $t4, $t8
    /* 6F77C 8006EB7C 26100001 */  addiu      $s0, $s0, 0x1
    /* 6F780 8006EB80 00105840 */  sll        $t3, $s0, 1
    /* 6F784 8006EB84 000C6040 */  sll        $t4, $t4, 1
    /* 6F788 8006EB88 018B7021 */  addu       $t6, $t4, $t3
    /* 6F78C 8006EB8C 014E5021 */  addu       $t2, $t2, $t6
    /* 6F790 8006EB90 854AFF98 */  lh         $t2, %lo(D_8009FF98)($t2)
    /* 6F794 8006EB94 AFB0005C */  sw         $s0, 0x5C($sp)
    /* 6F798 8006EB98 000AC880 */  sll        $t9, $t2, 2
    /* 6F79C 8006EB9C 032AC823 */  subu       $t9, $t9, $t2
    /* 6F7A0 8006EBA0 AFB901B8 */  sw         $t9, 0x1B8($sp)
    /* 6F7A4 8006EBA4 8FAD01BC */  lw         $t5, 0x1BC($sp)
    /* 6F7A8 8006EBA8 8FA9005C */  lw         $t1, 0x5C($sp)
    /* 6F7AC 8006EBAC 3C0C800A */  lui        $t4, %hi(D_8009FF68)
    /* 6F7B0 8006EBB0 000D40C0 */  sll        $t0, $t5, 3
    /* 6F7B4 8006EBB4 010D4021 */  addu       $t0, $t0, $t5
    /* 6F7B8 8006EBB8 00084080 */  sll        $t0, $t0, 2
    /* 6F7BC 8006EBBC 010D4021 */  addu       $t0, $t0, $t5
    /* 6F7C0 8006EBC0 00084040 */  sll        $t0, $t0, 1
    /* 6F7C4 8006EBC4 00097840 */  sll        $t7, $t1, 1
    /* 6F7C8 8006EBC8 258CFF68 */  addiu      $t4, $t4, %lo(D_8009FF68)
    /* 6F7CC 8006EBCC 010FC021 */  addu       $t8, $t0, $t7
    /* 6F7D0 8006EBD0 010F5021 */  addu       $t2, $t0, $t7
    /* 6F7D4 8006EBD4 014CC821 */  addu       $t9, $t2, $t4
    /* 6F7D8 8006EBD8 030C5821 */  addu       $t3, $t8, $t4
    /* 6F7DC 8006EBDC 856E0030 */  lh         $t6, 0x30($t3)
    /* 6F7E0 8006EBE0 872D002E */  lh         $t5, 0x2E($t9)
    /* 6F7E4 8006EBE4 01CD4823 */  subu       $t1, $t6, $t5
    /* 6F7E8 8006EBE8 AFA901B0 */  sw         $t1, 0x1B0($sp)
    /* 6F7EC 8006EBEC 8FB801BC */  lw         $t8, 0x1BC($sp)
    /* 6F7F0 8006EBF0 8FA8005C */  lw         $t0, 0x5C($sp)
    /* 6F7F4 8006EBF4 3C0C800A */  lui        $t4, %hi(D_8009FF96)
    /* 6F7F8 8006EBF8 001858C0 */  sll        $t3, $t8, 3
    /* 6F7FC 8006EBFC 01785821 */  addu       $t3, $t3, $t8
    /* 6F800 8006EC00 000B5880 */  sll        $t3, $t3, 2
    /* 6F804 8006EC04 01785821 */  addu       $t3, $t3, $t8
    /* 6F808 8006EC08 000B5840 */  sll        $t3, $t3, 1
    /* 6F80C 8006EC0C 00087840 */  sll        $t7, $t0, 1
    /* 6F810 8006EC10 016F5021 */  addu       $t2, $t3, $t7
    /* 6F814 8006EC14 018A6021 */  addu       $t4, $t4, $t2
    /* 6F818 8006EC18 858CFF96 */  lh         $t4, %lo(D_8009FF96)($t4)
    /* 6F81C 8006EC1C 000CC880 */  sll        $t9, $t4, 2
    /* 6F820 8006EC20 032CC823 */  subu       $t9, $t9, $t4
    /* 6F824 8006EC24 AFB901B4 */  sw         $t9, 0x1B4($sp)
  .L8006EC28:
    /* 6F828 8006EC28 10000010 */  b          .L8006EC6C
    /* 6F82C 8006EC2C 00000000 */   nop
  .L8006EC30:
    /* 6F830 8006EC30 8FAE01BC */  lw         $t6, 0x1BC($sp)
    /* 6F834 8006EC34 8FB0005C */  lw         $s0, 0x5C($sp)
    /* 6F838 8006EC38 3C08800A */  lui        $t0, %hi(D_8009FF6A)
    /* 6F83C 8006EC3C 000E68C0 */  sll        $t5, $t6, 3
    /* 6F840 8006EC40 01AE6821 */  addu       $t5, $t5, $t6
    /* 6F844 8006EC44 000D6880 */  sll        $t5, $t5, 2
    /* 6F848 8006EC48 01AE6821 */  addu       $t5, $t5, $t6
    /* 6F84C 8006EC4C 26100001 */  addiu      $s0, $s0, 0x1
    /* 6F850 8006EC50 00104840 */  sll        $t1, $s0, 1
    /* 6F854 8006EC54 000D6840 */  sll        $t5, $t5, 1
    /* 6F858 8006EC58 01A9C021 */  addu       $t8, $t5, $t1
    /* 6F85C 8006EC5C 01184021 */  addu       $t0, $t0, $t8
    /* 6F860 8006EC60 8508FF6A */  lh         $t0, %lo(D_8009FF6A)($t0)
    /* 6F864 8006EC64 AFB0005C */  sw         $s0, 0x5C($sp)
    /* 6F868 8006EC68 AFA801B8 */  sw         $t0, 0x1B8($sp)
  .L8006EC6C:
    /* 6F86C 8006EC6C 8FAB0048 */  lw         $t3, 0x48($sp)
    /* 6F870 8006EC70 8FAF0044 */  lw         $t7, 0x44($sp)
    /* 6F874 8006EC74 016F082A */  slt        $at, $t3, $t7
    /* 6F878 8006EC78 1420FE59 */  bnez       $at, .L8006E5E0
    /* 6F87C 8006EC7C 00000000 */   nop
  .L8006EC80:
    /* 6F880 8006EC80 8FAA0048 */  lw         $t2, 0x48($sp)
    /* 6F884 8006EC84 29410240 */  slti       $at, $t2, 0x240
    /* 6F888 8006EC88 1020000B */  beqz       $at, .L8006ECB8
    /* 6F88C 8006EC8C 00000000 */   nop
    /* 6F890 8006EC90 8FB901C8 */  lw         $t9, 0x1C8($sp)
    /* 6F894 8006EC94 8FAC01C0 */  lw         $t4, 0x1C0($sp)
    /* 6F898 8006EC98 8FA40040 */  lw         $a0, 0x40($sp)
    /* 6F89C 8006EC9C 00197080 */  sll        $t6, $t9, 2
    /* 6F8A0 8006ECA0 018E6821 */  addu       $t5, $t4, $t6
    /* 6F8A4 8006ECA4 8DA54660 */  lw         $a1, 0x4660($t5)
    /* 6F8A8 8006ECA8 0C01F3F8 */  jal        bzero
    /* 6F8AC 8006ECAC 00052880 */   sll       $a1, $a1, 2
    /* 6F8B0 8006ECB0 10000005 */  b          .L8006ECC8
    /* 6F8B4 8006ECB4 24020001 */   addiu     $v0, $zero, 0x1
  .L8006ECB8:
    /* 6F8B8 8006ECB8 10000003 */  b          .L8006ECC8
    /* 6F8BC 8006ECBC 24020001 */   addiu     $v0, $zero, 0x1
    /* 6F8C0 8006ECC0 10000001 */  b          .L8006ECC8
    /* 6F8C4 8006ECC4 00000000 */   nop
  .L8006ECC8:
    /* 6F8C8 8006ECC8 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 6F8CC 8006ECCC 8FB00018 */  lw         $s0, 0x18($sp)
    /* 6F8D0 8006ECD0 27BD01C0 */  addiu      $sp, $sp, 0x1C0
    /* 6F8D4 8006ECD4 03E00008 */  jr         $ra
    /* 6F8D8 8006ECD8 00000000 */   nop
endlabel mpegDequantise

/* Layer 3: reads the scale factors of MPEG 1. */
glabel mpegReadScaleFactors
    /* 6F8DC 8006ECDC 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 6F8E0 8006ECE0 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 6F8E4 8006ECE4 AFA40038 */  sw         $a0, 0x38($sp)
    /* 6F8E8 8006ECE8 AFA5003C */  sw         $a1, 0x3C($sp)
    /* 6F8EC 8006ECEC AFA60040 */  sw         $a2, 0x40($sp)
    /* 6F8F0 8006ECF0 AFB10018 */  sw         $s1, 0x18($sp)
    /* 6F8F4 8006ECF4 AFB00014 */  sw         $s0, 0x14($sp)
    /* 6F8F8 8006ECF8 8FAF003C */  lw         $t7, 0x3C($sp)
    /* 6F8FC 8006ECFC 8FAE0038 */  lw         $t6, 0x38($sp)
    /* 6F900 8006ED00 8FA80040 */  lw         $t0, 0x40($sp)
    /* 6F904 8006ED04 000FC080 */  sll        $t8, $t7, 2
    /* 6F908 8006ED08 01D8C821 */  addu       $t9, $t6, $t8
    /* 6F90C 8006ED0C 00084880 */  sll        $t1, $t0, 2
    /* 6F910 8006ED10 03295021 */  addu       $t2, $t9, $t1
    /* 6F914 8006ED14 8D4B3C98 */  lw         $t3, 0x3C98($t2)
    /* 6F918 8006ED18 1160015C */  beqz       $t3, .L8006F28C
    /* 6F91C 8006ED1C 00000000 */   nop
    /* 6F920 8006ED20 8D4C3CA0 */  lw         $t4, 0x3CA0($t2)
    /* 6F924 8006ED24 24010002 */  addiu      $at, $zero, 0x2
    /* 6F928 8006ED28 15810158 */  bne        $t4, $at, .L8006F28C
    /* 6F92C 8006ED2C 00000000 */   nop
    /* 6F930 8006ED30 8FAF003C */  lw         $t7, 0x3C($sp)
    /* 6F934 8006ED34 8FAD0038 */  lw         $t5, 0x38($sp)
    /* 6F938 8006ED38 8FA80040 */  lw         $t0, 0x40($sp)
    /* 6F93C 8006ED3C 000F7080 */  sll        $t6, $t7, 2
    /* 6F940 8006ED40 01AEC021 */  addu       $t8, $t5, $t6
    /* 6F944 8006ED44 0008C880 */  sll        $t9, $t0, 2
    /* 6F948 8006ED48 03194821 */  addu       $t1, $t8, $t9
    /* 6F94C 8006ED4C 8D2B3CA8 */  lw         $t3, 0x3CA8($t1)
    /* 6F950 8006ED50 116000CF */  beqz       $t3, .L8006F090
    /* 6F954 8006ED54 00000000 */   nop
    /* 6F958 8006ED58 AFA00030 */  sw         $zero, 0x30($sp)
  .L8006ED5C:
    /* 6F95C 8006ED5C 8FAC003C */  lw         $t4, 0x3C($sp)
    /* 6F960 8006ED60 8FAA0038 */  lw         $t2, 0x38($sp)
    /* 6F964 8006ED64 8FAE0040 */  lw         $t6, 0x40($sp)
    /* 6F968 8006ED68 000C7880 */  sll        $t7, $t4, 2
    /* 6F96C 8006ED6C 014F6821 */  addu       $t5, $t2, $t7
    /* 6F970 8006ED70 000E4080 */  sll        $t0, $t6, 2
    /* 6F974 8006ED74 01A8C021 */  addu       $t8, $t5, $t0
    /* 6F978 8006ED78 8F193C90 */  lw         $t9, 0x3C90($t8)
    /* 6F97C 8006ED7C 3C09800A */  lui        $t1, %hi(D_800A012C)
    /* 6F980 8006ED80 01394821 */  addu       $t1, $t1, $t9
    /* 6F984 8006ED84 9129012C */  lbu        $t1, %lo(D_800A012C)($t1)
    /* 6F988 8006ED88 11200015 */  beqz       $t1, .L8006EDE0
    /* 6F98C 8006ED8C 00000000 */   nop
    /* 6F990 8006ED90 2544001C */  addiu      $a0, $t2, 0x1C
    /* 6F994 8006ED94 25452020 */  addiu      $a1, $t2, 0x2020
    /* 6F998 8006ED98 0C01DF3B */  jal        func_80077CEC
    /* 6F99C 8006ED9C 01203025 */   or        $a2, $t1, $zero
    /* 6F9A0 8006EDA0 8FAC003C */  lw         $t4, 0x3C($sp)
    /* 6F9A4 8006EDA4 8FAD0040 */  lw         $t5, 0x40($sp)
    /* 6F9A8 8006EDA8 8FAB0038 */  lw         $t3, 0x38($sp)
    /* 6F9AC 8006EDAC 000C7940 */  sll        $t7, $t4, 5
    /* 6F9B0 8006EDB0 8FB90030 */  lw         $t9, 0x30($sp)
    /* 6F9B4 8006EDB4 01EC7823 */  subu       $t7, $t7, $t4
    /* 6F9B8 8006EDB8 000D4140 */  sll        $t0, $t5, 5
    /* 6F9BC 8006EDBC 000F78C0 */  sll        $t7, $t7, 3
    /* 6F9C0 8006EDC0 010D4023 */  subu       $t0, $t0, $t5
    /* 6F9C4 8006EDC4 000840C0 */  sll        $t0, $t0, 3
    /* 6F9C8 8006EDC8 016F7021 */  addu       $t6, $t3, $t7
    /* 6F9CC 8006EDCC 01C8C021 */  addu       $t8, $t6, $t0
    /* 6F9D0 8006EDD0 00195080 */  sll        $t2, $t9, 2
    /* 6F9D4 8006EDD4 030A4821 */  addu       $t1, $t8, $t2
    /* 6F9D8 8006EDD8 10000010 */  b          .L8006EE1C
    /* 6F9DC 8006EDDC AD223D08 */   sw        $v0, 0x3D08($t1)
  .L8006EDE0:
    /* 6F9E0 8006EDE0 8FAB003C */  lw         $t3, 0x3C($sp)
    /* 6F9E4 8006EDE4 8FAE0040 */  lw         $t6, 0x40($sp)
    /* 6F9E8 8006EDE8 8FAC0038 */  lw         $t4, 0x38($sp)
    /* 6F9EC 8006EDEC 000B7940 */  sll        $t7, $t3, 5
    /* 6F9F0 8006EDF0 8FB80030 */  lw         $t8, 0x30($sp)
    /* 6F9F4 8006EDF4 01EB7823 */  subu       $t7, $t7, $t3
    /* 6F9F8 8006EDF8 000E4140 */  sll        $t0, $t6, 5
    /* 6F9FC 8006EDFC 000F78C0 */  sll        $t7, $t7, 3
    /* 6FA00 8006EE00 010E4023 */  subu       $t0, $t0, $t6
    /* 6FA04 8006EE04 000840C0 */  sll        $t0, $t0, 3
    /* 6FA08 8006EE08 018F6821 */  addu       $t5, $t4, $t7
    /* 6FA0C 8006EE0C 01A8C821 */  addu       $t9, $t5, $t0
    /* 6FA10 8006EE10 00185080 */  sll        $t2, $t8, 2
    /* 6FA14 8006EE14 032A4821 */  addu       $t1, $t9, $t2
    /* 6FA18 8006EE18 AD203D08 */  sw         $zero, 0x3D08($t1)
  .L8006EE1C:
    /* 6FA1C 8006EE1C 8FAB0030 */  lw         $t3, 0x30($sp)
    /* 6FA20 8006EE20 256C0001 */  addiu      $t4, $t3, 0x1
    /* 6FA24 8006EE24 29810008 */  slti       $at, $t4, 0x8
    /* 6FA28 8006EE28 1420FFCC */  bnez       $at, .L8006ED5C
    /* 6FA2C 8006EE2C AFAC0030 */   sw        $t4, 0x30($sp)
    /* 6FA30 8006EE30 240F0003 */  addiu      $t7, $zero, 0x3
    /* 6FA34 8006EE34 AFAF0030 */  sw         $t7, 0x30($sp)
  .L8006EE38:
    /* 6FA38 8006EE38 AFA0002C */  sw         $zero, 0x2C($sp)
  .L8006EE3C:
    /* 6FA3C 8006EE3C 8FAD003C */  lw         $t5, 0x3C($sp)
    /* 6FA40 8006EE40 8FAE0038 */  lw         $t6, 0x38($sp)
    /* 6FA44 8006EE44 8FB90040 */  lw         $t9, 0x40($sp)
    /* 6FA48 8006EE48 000D4080 */  sll        $t0, $t5, 2
    /* 6FA4C 8006EE4C 01C8C021 */  addu       $t8, $t6, $t0
    /* 6FA50 8006EE50 00195080 */  sll        $t2, $t9, 2
    /* 6FA54 8006EE54 030A4821 */  addu       $t1, $t8, $t2
    /* 6FA58 8006EE58 8D2B3C90 */  lw         $t3, 0x3C90($t1)
    /* 6FA5C 8006EE5C 3C0C800A */  lui        $t4, %hi(D_800A012C)
    /* 6FA60 8006EE60 018B6021 */  addu       $t4, $t4, $t3
    /* 6FA64 8006EE64 918C012C */  lbu        $t4, %lo(D_800A012C)($t4)
    /* 6FA68 8006EE68 1180001C */  beqz       $t4, .L8006EEDC
    /* 6FA6C 8006EE6C 00000000 */   nop
    /* 6FA70 8006EE70 25C4001C */  addiu      $a0, $t6, 0x1C
    /* 6FA74 8006EE74 25C52020 */  addiu      $a1, $t6, 0x2020
    /* 6FA78 8006EE78 0C01DF3B */  jal        func_80077CEC
    /* 6FA7C 8006EE7C 01803025 */   or        $a2, $t4, $zero
    /* 6FA80 8006EE80 8FAD003C */  lw         $t5, 0x3C($sp)
    /* 6FA84 8006EE84 8FAB002C */  lw         $t3, 0x2C($sp)
    /* 6FA88 8006EE88 8FB80040 */  lw         $t8, 0x40($sp)
    /* 6FA8C 8006EE8C 000D4140 */  sll        $t0, $t5, 5
    /* 6FA90 8006EE90 8FAF0038 */  lw         $t7, 0x38($sp)
    /* 6FA94 8006EE94 010D4023 */  subu       $t0, $t0, $t5
    /* 6FA98 8006EE98 000B7080 */  sll        $t6, $t3, 2
    /* 6FA9C 8006EE9C 01CB7023 */  subu       $t6, $t6, $t3
    /* 6FAA0 8006EEA0 00185140 */  sll        $t2, $t8, 5
    /* 6FAA4 8006EEA4 8FAD0030 */  lw         $t5, 0x30($sp)
    /* 6FAA8 8006EEA8 000E7080 */  sll        $t6, $t6, 2
    /* 6FAAC 8006EEAC 000840C0 */  sll        $t0, $t0, 3
    /* 6FAB0 8006EEB0 01585023 */  subu       $t2, $t2, $t8
    /* 6FAB4 8006EEB4 000A50C0 */  sll        $t2, $t2, 3
    /* 6FAB8 8006EEB8 01CB7021 */  addu       $t6, $t6, $t3
    /* 6FABC 8006EEBC 01E8C821 */  addu       $t9, $t7, $t0
    /* 6FAC0 8006EEC0 032A4821 */  addu       $t1, $t9, $t2
    /* 6FAC4 8006EEC4 000E7080 */  sll        $t6, $t6, 2
    /* 6FAC8 8006EEC8 012E6021 */  addu       $t4, $t1, $t6
    /* 6FACC 8006EECC 000D7880 */  sll        $t7, $t5, 2
    /* 6FAD0 8006EED0 018F4021 */  addu       $t0, $t4, $t7
    /* 6FAD4 8006EED4 10000017 */  b          .L8006EF34
    /* 6FAD8 8006EED8 AD023D64 */   sw        $v0, 0x3D64($t0)
  .L8006EEDC:
    /* 6FADC 8006EEDC 8FB9003C */  lw         $t9, 0x3C($sp)
    /* 6FAE0 8006EEE0 8FAC002C */  lw         $t4, 0x2C($sp)
    /* 6FAE4 8006EEE4 8FA90040 */  lw         $t1, 0x40($sp)
    /* 6FAE8 8006EEE8 00195140 */  sll        $t2, $t9, 5
    /* 6FAEC 8006EEEC 8FB80038 */  lw         $t8, 0x38($sp)
    /* 6FAF0 8006EEF0 01595023 */  subu       $t2, $t2, $t9
    /* 6FAF4 8006EEF4 000C7880 */  sll        $t7, $t4, 2
    /* 6FAF8 8006EEF8 01EC7823 */  subu       $t7, $t7, $t4
    /* 6FAFC 8006EEFC 00097140 */  sll        $t6, $t1, 5
    /* 6FB00 8006EF00 8FB90030 */  lw         $t9, 0x30($sp)
    /* 6FB04 8006EF04 000F7880 */  sll        $t7, $t7, 2
    /* 6FB08 8006EF08 000A50C0 */  sll        $t2, $t2, 3
    /* 6FB0C 8006EF0C 01C97023 */  subu       $t6, $t6, $t1
    /* 6FB10 8006EF10 000E70C0 */  sll        $t6, $t6, 3
    /* 6FB14 8006EF14 01EC7821 */  addu       $t7, $t7, $t4
    /* 6FB18 8006EF18 030A5821 */  addu       $t3, $t8, $t2
    /* 6FB1C 8006EF1C 016E6821 */  addu       $t5, $t3, $t6
    /* 6FB20 8006EF20 000F7880 */  sll        $t7, $t7, 2
    /* 6FB24 8006EF24 01AF4021 */  addu       $t0, $t5, $t7
    /* 6FB28 8006EF28 0019C080 */  sll        $t8, $t9, 2
    /* 6FB2C 8006EF2C 01185021 */  addu       $t2, $t0, $t8
    /* 6FB30 8006EF30 AD403D64 */  sw         $zero, 0x3D64($t2)
  .L8006EF34:
    /* 6FB34 8006EF34 8FA9002C */  lw         $t1, 0x2C($sp)
    /* 6FB38 8006EF38 252B0001 */  addiu      $t3, $t1, 0x1
    /* 6FB3C 8006EF3C 29610003 */  slti       $at, $t3, 0x3
    /* 6FB40 8006EF40 1420FFBE */  bnez       $at, .L8006EE3C
    /* 6FB44 8006EF44 AFAB002C */   sw        $t3, 0x2C($sp)
    /* 6FB48 8006EF48 8FAE0030 */  lw         $t6, 0x30($sp)
    /* 6FB4C 8006EF4C 25CC0001 */  addiu      $t4, $t6, 0x1
    /* 6FB50 8006EF50 29810006 */  slti       $at, $t4, 0x6
    /* 6FB54 8006EF54 1420FFB8 */  bnez       $at, .L8006EE38
    /* 6FB58 8006EF58 AFAC0030 */   sw        $t4, 0x30($sp)
    /* 6FB5C 8006EF5C 240D0006 */  addiu      $t5, $zero, 0x6
    /* 6FB60 8006EF60 AFAD0030 */  sw         $t5, 0x30($sp)
  .L8006EF64:
    /* 6FB64 8006EF64 AFA0002C */  sw         $zero, 0x2C($sp)
  .L8006EF68:
    /* 6FB68 8006EF68 8FB9003C */  lw         $t9, 0x3C($sp)
    /* 6FB6C 8006EF6C 8FAF0038 */  lw         $t7, 0x38($sp)
    /* 6FB70 8006EF70 8FAA0040 */  lw         $t2, 0x40($sp)
    /* 6FB74 8006EF74 00194080 */  sll        $t0, $t9, 2
    /* 6FB78 8006EF78 01E8C021 */  addu       $t8, $t7, $t0
    /* 6FB7C 8006EF7C 000A4880 */  sll        $t1, $t2, 2
    /* 6FB80 8006EF80 03095821 */  addu       $t3, $t8, $t1
    /* 6FB84 8006EF84 8D6E3C90 */  lw         $t6, 0x3C90($t3)
    /* 6FB88 8006EF88 3C0C800A */  lui        $t4, %hi(D_800A013C)
    /* 6FB8C 8006EF8C 018E6021 */  addu       $t4, $t4, $t6
    /* 6FB90 8006EF90 918C013C */  lbu        $t4, %lo(D_800A013C)($t4)
    /* 6FB94 8006EF94 1180001C */  beqz       $t4, .L8006F008
    /* 6FB98 8006EF98 00000000 */   nop
    /* 6FB9C 8006EF9C 25E4001C */  addiu      $a0, $t7, 0x1C
    /* 6FBA0 8006EFA0 25E52020 */  addiu      $a1, $t7, 0x2020
    /* 6FBA4 8006EFA4 0C01DF3B */  jal        func_80077CEC
    /* 6FBA8 8006EFA8 01803025 */   or        $a2, $t4, $zero
    /* 6FBAC 8006EFAC 8FB9003C */  lw         $t9, 0x3C($sp)
    /* 6FBB0 8006EFB0 8FAE002C */  lw         $t6, 0x2C($sp)
    /* 6FBB4 8006EFB4 8FB80040 */  lw         $t8, 0x40($sp)
    /* 6FBB8 8006EFB8 00194140 */  sll        $t0, $t9, 5
    /* 6FBBC 8006EFBC 8FAD0038 */  lw         $t5, 0x38($sp)
    /* 6FBC0 8006EFC0 01194023 */  subu       $t0, $t0, $t9
    /* 6FBC4 8006EFC4 000E7880 */  sll        $t7, $t6, 2
    /* 6FBC8 8006EFC8 01EE7823 */  subu       $t7, $t7, $t6
    /* 6FBCC 8006EFCC 00184940 */  sll        $t1, $t8, 5
    /* 6FBD0 8006EFD0 8FB90030 */  lw         $t9, 0x30($sp)
    /* 6FBD4 8006EFD4 000F7880 */  sll        $t7, $t7, 2
    /* 6FBD8 8006EFD8 000840C0 */  sll        $t0, $t0, 3
    /* 6FBDC 8006EFDC 01384823 */  subu       $t1, $t1, $t8
    /* 6FBE0 8006EFE0 000948C0 */  sll        $t1, $t1, 3
    /* 6FBE4 8006EFE4 01EE7821 */  addu       $t7, $t7, $t6
    /* 6FBE8 8006EFE8 01A85021 */  addu       $t2, $t5, $t0
    /* 6FBEC 8006EFEC 01495821 */  addu       $t3, $t2, $t1
    /* 6FBF0 8006EFF0 000F7880 */  sll        $t7, $t7, 2
    /* 6FBF4 8006EFF4 016F6021 */  addu       $t4, $t3, $t7
    /* 6FBF8 8006EFF8 00196880 */  sll        $t5, $t9, 2
    /* 6FBFC 8006EFFC 018D4021 */  addu       $t0, $t4, $t5
    /* 6FC00 8006F000 10000017 */  b          .L8006F060
    /* 6FC04 8006F004 AD023D64 */   sw        $v0, 0x3D64($t0)
  .L8006F008:
    /* 6FC08 8006F008 8FAA003C */  lw         $t2, 0x3C($sp)
    /* 6FC0C 8006F00C 8FAC002C */  lw         $t4, 0x2C($sp)
    /* 6FC10 8006F010 8FAB0040 */  lw         $t3, 0x40($sp)
    /* 6FC14 8006F014 000A4940 */  sll        $t1, $t2, 5
    /* 6FC18 8006F018 8FB80038 */  lw         $t8, 0x38($sp)
    /* 6FC1C 8006F01C 012A4823 */  subu       $t1, $t1, $t2
    /* 6FC20 8006F020 000C6880 */  sll        $t5, $t4, 2
    /* 6FC24 8006F024 01AC6823 */  subu       $t5, $t5, $t4
    /* 6FC28 8006F028 000B7940 */  sll        $t7, $t3, 5
    /* 6FC2C 8006F02C 8FAA0030 */  lw         $t2, 0x30($sp)
    /* 6FC30 8006F030 000D6880 */  sll        $t5, $t5, 2
    /* 6FC34 8006F034 000948C0 */  sll        $t1, $t1, 3
    /* 6FC38 8006F038 01EB7823 */  subu       $t7, $t7, $t3
    /* 6FC3C 8006F03C 000F78C0 */  sll        $t7, $t7, 3
    /* 6FC40 8006F040 01AC6821 */  addu       $t5, $t5, $t4
    /* 6FC44 8006F044 03097021 */  addu       $t6, $t8, $t1
    /* 6FC48 8006F048 01CFC821 */  addu       $t9, $t6, $t7
    /* 6FC4C 8006F04C 000D6880 */  sll        $t5, $t5, 2
    /* 6FC50 8006F050 032D4021 */  addu       $t0, $t9, $t5
    /* 6FC54 8006F054 000AC080 */  sll        $t8, $t2, 2
    /* 6FC58 8006F058 01184821 */  addu       $t1, $t0, $t8
    /* 6FC5C 8006F05C AD203D64 */  sw         $zero, 0x3D64($t1)
  .L8006F060:
    /* 6FC60 8006F060 8FAB002C */  lw         $t3, 0x2C($sp)
    /* 6FC64 8006F064 256E0001 */  addiu      $t6, $t3, 0x1
    /* 6FC68 8006F068 29C10003 */  slti       $at, $t6, 0x3
    /* 6FC6C 8006F06C 1420FFBE */  bnez       $at, .L8006EF68
    /* 6FC70 8006F070 AFAE002C */   sw        $t6, 0x2C($sp)
    /* 6FC74 8006F074 8FAF0030 */  lw         $t7, 0x30($sp)
    /* 6FC78 8006F078 25EC0001 */  addiu      $t4, $t7, 0x1
    /* 6FC7C 8006F07C 2981000C */  slti       $at, $t4, 0xC
    /* 6FC80 8006F080 1420FFB8 */  bnez       $at, .L8006EF64
    /* 6FC84 8006F084 AFAC0030 */   sw        $t4, 0x30($sp)
    /* 6FC88 8006F088 10000065 */  b          .L8006F220
    /* 6FC8C 8006F08C 00000000 */   nop
  .L8006F090:
    /* 6FC90 8006F090 AFA00034 */  sw         $zero, 0x34($sp)
  .L8006F094:
    /* 6FC94 8006F094 8FB90034 */  lw         $t9, 0x34($sp)
    /* 6FC98 8006F098 3C0D800A */  lui        $t5, %hi(D_800A0124)
    /* 6FC9C 8006F09C 25AD0124 */  addiu      $t5, $t5, %lo(D_800A0124)
    /* 6FCA0 8006F0A0 032D5021 */  addu       $t2, $t9, $t5
    /* 6FCA4 8006F0A4 91480005 */  lbu        $t0, 0x5($t2)
    /* 6FCA8 8006F0A8 AFA80030 */  sw         $t0, 0x30($sp)
    /* 6FCAC 8006F0AC 91580006 */  lbu        $t8, 0x6($t2)
    /* 6FCB0 8006F0B0 0118082A */  slt        $at, $t0, $t8
    /* 6FCB4 8006F0B4 10200055 */  beqz       $at, .L8006F20C
    /* 6FCB8 8006F0B8 00000000 */   nop
  .L8006F0BC:
    /* 6FCBC 8006F0BC AFA0002C */  sw         $zero, 0x2C($sp)
  .L8006F0C0:
    /* 6FCC0 8006F0C0 8FAB003C */  lw         $t3, 0x3C($sp)
    /* 6FCC4 8006F0C4 8FA90038 */  lw         $t1, 0x38($sp)
    /* 6FCC8 8006F0C8 8FAC0040 */  lw         $t4, 0x40($sp)
    /* 6FCCC 8006F0CC 000B7080 */  sll        $t6, $t3, 2
    /* 6FCD0 8006F0D0 012E7821 */  addu       $t7, $t1, $t6
    /* 6FCD4 8006F0D4 000CC880 */  sll        $t9, $t4, 2
    /* 6FCD8 8006F0D8 8FA80034 */  lw         $t0, 0x34($sp)
    /* 6FCDC 8006F0DC 01F96821 */  addu       $t5, $t7, $t9
    /* 6FCE0 8006F0E0 8DAA3C90 */  lw         $t2, 0x3C90($t5)
    /* 6FCE4 8006F0E4 3C0E800A */  lui        $t6, %hi(D_800A012C)
    /* 6FCE8 8006F0E8 0008C100 */  sll        $t8, $t0, 4
    /* 6FCEC 8006F0EC 25CE012C */  addiu      $t6, $t6, %lo(D_800A012C)
    /* 6FCF0 8006F0F0 030A5821 */  addu       $t3, $t8, $t2
    /* 6FCF4 8006F0F4 016E6021 */  addu       $t4, $t3, $t6
    /* 6FCF8 8006F0F8 918F0000 */  lbu        $t7, 0x0($t4)
    /* 6FCFC 8006F0FC 11E0001E */  beqz       $t7, .L8006F178
    /* 6FD00 8006F100 00000000 */   nop
    /* 6FD04 8006F104 030AC821 */  addu       $t9, $t8, $t2
    /* 6FD08 8006F108 032E6821 */  addu       $t5, $t9, $t6
    /* 6FD0C 8006F10C 91A60000 */  lbu        $a2, 0x0($t5)
    /* 6FD10 8006F110 2524001C */  addiu      $a0, $t1, 0x1C
    /* 6FD14 8006F114 0C01DF3B */  jal        func_80077CEC
    /* 6FD18 8006F118 25252020 */   addiu     $a1, $t1, 0x2020
    /* 6FD1C 8006F11C 8FAB003C */  lw         $t3, 0x3C($sp)
    /* 6FD20 8006F120 8FB9002C */  lw         $t9, 0x2C($sp)
    /* 6FD24 8006F124 8FA90040 */  lw         $t1, 0x40($sp)
    /* 6FD28 8006F128 000B6140 */  sll        $t4, $t3, 5
    /* 6FD2C 8006F12C 8FA80038 */  lw         $t0, 0x38($sp)
    /* 6FD30 8006F130 018B6023 */  subu       $t4, $t4, $t3
    /* 6FD34 8006F134 00197080 */  sll        $t6, $t9, 2
    /* 6FD38 8006F138 01D97023 */  subu       $t6, $t6, $t9
    /* 6FD3C 8006F13C 0009C140 */  sll        $t8, $t1, 5
    /* 6FD40 8006F140 8FAB0030 */  lw         $t3, 0x30($sp)
    /* 6FD44 8006F144 000E7080 */  sll        $t6, $t6, 2
    /* 6FD48 8006F148 000C60C0 */  sll        $t4, $t4, 3
    /* 6FD4C 8006F14C 0309C023 */  subu       $t8, $t8, $t1
    /* 6FD50 8006F150 0018C0C0 */  sll        $t8, $t8, 3
    /* 6FD54 8006F154 01D97021 */  addu       $t6, $t6, $t9
    /* 6FD58 8006F158 010C7821 */  addu       $t7, $t0, $t4
    /* 6FD5C 8006F15C 01F85021 */  addu       $t2, $t7, $t8
    /* 6FD60 8006F160 000E7080 */  sll        $t6, $t6, 2
    /* 6FD64 8006F164 014E6821 */  addu       $t5, $t2, $t6
    /* 6FD68 8006F168 000B4080 */  sll        $t0, $t3, 2
    /* 6FD6C 8006F16C 01A86021 */  addu       $t4, $t5, $t0
    /* 6FD70 8006F170 10000017 */  b          .L8006F1D0
    /* 6FD74 8006F174 AD823D64 */   sw        $v0, 0x3D64($t4)
  .L8006F178:
    /* 6FD78 8006F178 8FAF003C */  lw         $t7, 0x3C($sp)
    /* 6FD7C 8006F17C 8FAD002C */  lw         $t5, 0x2C($sp)
    /* 6FD80 8006F180 8FAA0040 */  lw         $t2, 0x40($sp)
    /* 6FD84 8006F184 000FC140 */  sll        $t8, $t7, 5
    /* 6FD88 8006F188 8FA90038 */  lw         $t1, 0x38($sp)
    /* 6FD8C 8006F18C 030FC023 */  subu       $t8, $t8, $t7
    /* 6FD90 8006F190 000D4080 */  sll        $t0, $t5, 2
    /* 6FD94 8006F194 010D4023 */  subu       $t0, $t0, $t5
    /* 6FD98 8006F198 000A7140 */  sll        $t6, $t2, 5
    /* 6FD9C 8006F19C 8FAF0030 */  lw         $t7, 0x30($sp)
    /* 6FDA0 8006F1A0 00084080 */  sll        $t0, $t0, 2
    /* 6FDA4 8006F1A4 0018C0C0 */  sll        $t8, $t8, 3
    /* 6FDA8 8006F1A8 01CA7023 */  subu       $t6, $t6, $t2
    /* 6FDAC 8006F1AC 000E70C0 */  sll        $t6, $t6, 3
    /* 6FDB0 8006F1B0 010D4021 */  addu       $t0, $t0, $t5
    /* 6FDB4 8006F1B4 0138C821 */  addu       $t9, $t1, $t8
    /* 6FDB8 8006F1B8 032E5821 */  addu       $t3, $t9, $t6
    /* 6FDBC 8006F1BC 00084080 */  sll        $t0, $t0, 2
    /* 6FDC0 8006F1C0 01686021 */  addu       $t4, $t3, $t0
    /* 6FDC4 8006F1C4 000F4880 */  sll        $t1, $t7, 2
    /* 6FDC8 8006F1C8 0189C021 */  addu       $t8, $t4, $t1
    /* 6FDCC 8006F1CC AF003D64 */  sw         $zero, 0x3D64($t8)
  .L8006F1D0:
    /* 6FDD0 8006F1D0 8FAA002C */  lw         $t2, 0x2C($sp)
    /* 6FDD4 8006F1D4 25590001 */  addiu      $t9, $t2, 0x1
    /* 6FDD8 8006F1D8 2B210003 */  slti       $at, $t9, 0x3
    /* 6FDDC 8006F1DC 1420FFB8 */  bnez       $at, .L8006F0C0
    /* 6FDE0 8006F1E0 AFB9002C */   sw        $t9, 0x2C($sp)
    /* 6FDE4 8006F1E4 8FAB0034 */  lw         $t3, 0x34($sp)
    /* 6FDE8 8006F1E8 3C08800A */  lui        $t0, %hi(D_800A012A)
    /* 6FDEC 8006F1EC 8FAE0030 */  lw         $t6, 0x30($sp)
    /* 6FDF0 8006F1F0 010B4021 */  addu       $t0, $t0, $t3
    /* 6FDF4 8006F1F4 9108012A */  lbu        $t0, %lo(D_800A012A)($t0)
    /* 6FDF8 8006F1F8 25CD0001 */  addiu      $t5, $t6, 0x1
    /* 6FDFC 8006F1FC AFAD0030 */  sw         $t5, 0x30($sp)
    /* 6FE00 8006F200 01A8082A */  slt        $at, $t5, $t0
    /* 6FE04 8006F204 1420FFAD */  bnez       $at, .L8006F0BC
    /* 6FE08 8006F208 00000000 */   nop
  .L8006F20C:
    /* 6FE0C 8006F20C 8FAF0034 */  lw         $t7, 0x34($sp)
    /* 6FE10 8006F210 25EC0001 */  addiu      $t4, $t7, 0x1
    /* 6FE14 8006F214 29810002 */  slti       $at, $t4, 0x2
    /* 6FE18 8006F218 1420FF9E */  bnez       $at, .L8006F094
    /* 6FE1C 8006F21C AFAC0034 */   sw        $t4, 0x34($sp)
  .L8006F220:
    /* 6FE20 8006F220 AFA0002C */  sw         $zero, 0x2C($sp)
  .L8006F224:
    /* 6FE24 8006F224 8FB8003C */  lw         $t8, 0x3C($sp)
    /* 6FE28 8006F228 8FA8002C */  lw         $t0, 0x2C($sp)
    /* 6FE2C 8006F22C 8FAE0040 */  lw         $t6, 0x40($sp)
    /* 6FE30 8006F230 8FA90038 */  lw         $t1, 0x38($sp)
    /* 6FE34 8006F234 00185140 */  sll        $t2, $t8, 5
    /* 6FE38 8006F238 00087880 */  sll        $t7, $t0, 2
    /* 6FE3C 8006F23C 01585023 */  subu       $t2, $t2, $t8
    /* 6FE40 8006F240 01E87823 */  subu       $t7, $t7, $t0
    /* 6FE44 8006F244 000E5940 */  sll        $t3, $t6, 5
    /* 6FE48 8006F248 000F7880 */  sll        $t7, $t7, 2
    /* 6FE4C 8006F24C 000A50C0 */  sll        $t2, $t2, 3
    /* 6FE50 8006F250 016E5823 */  subu       $t3, $t3, $t6
    /* 6FE54 8006F254 000B58C0 */  sll        $t3, $t3, 3
    /* 6FE58 8006F258 01E87821 */  addu       $t7, $t7, $t0
    /* 6FE5C 8006F25C 012AC821 */  addu       $t9, $t1, $t2
    /* 6FE60 8006F260 032B6821 */  addu       $t5, $t9, $t3
    /* 6FE64 8006F264 000F7880 */  sll        $t7, $t7, 2
    /* 6FE68 8006F268 01AF6021 */  addu       $t4, $t5, $t7
    /* 6FE6C 8006F26C AD803D94 */  sw         $zero, 0x3D94($t4)
    /* 6FE70 8006F270 8FB8002C */  lw         $t8, 0x2C($sp)
    /* 6FE74 8006F274 27090001 */  addiu      $t1, $t8, 0x1
    /* 6FE78 8006F278 29210003 */  slti       $at, $t1, 0x3
    /* 6FE7C 8006F27C 1420FFE9 */  bnez       $at, .L8006F224
    /* 6FE80 8006F280 AFA9002C */   sw        $t1, 0x2C($sp)
    /* 6FE84 8006F284 100000A1 */  b          .L8006F50C
    /* 6FE88 8006F288 00000000 */   nop
  .L8006F28C:
    /* 6FE8C 8006F28C AFA00034 */  sw         $zero, 0x34($sp)
  .L8006F290:
    /* 6FE90 8006F290 8FAE0040 */  lw         $t6, 0x40($sp)
    /* 6FE94 8006F294 8FAA0038 */  lw         $t2, 0x38($sp)
    /* 6FE98 8006F298 8FA80034 */  lw         $t0, 0x34($sp)
    /* 6FE9C 8006F29C 000EC9C0 */  sll        $t9, $t6, 7
    /* 6FEA0 8006F2A0 01595821 */  addu       $t3, $t2, $t9
    /* 6FEA4 8006F2A4 00086880 */  sll        $t5, $t0, 2
    /* 6FEA8 8006F2A8 016D7821 */  addu       $t7, $t3, $t5
    /* 6FEAC 8006F2AC 8DEC3BF8 */  lw         $t4, 0x3BF8($t7)
    /* 6FEB0 8006F2B0 11800004 */  beqz       $t4, .L8006F2C4
    /* 6FEB4 8006F2B4 00000000 */   nop
    /* 6FEB8 8006F2B8 8FB8003C */  lw         $t8, 0x3C($sp)
    /* 6FEBC 8006F2BC 17000063 */  bnez       $t8, .L8006F44C
    /* 6FEC0 8006F2C0 00000000 */   nop
  .L8006F2C4:
    /* 6FEC4 8006F2C4 8FA90034 */  lw         $t1, 0x34($sp)
    /* 6FEC8 8006F2C8 3C0E800A */  lui        $t6, %hi(D_800A0124)
    /* 6FECC 8006F2CC 25CE0124 */  addiu      $t6, $t6, %lo(D_800A0124)
    /* 6FED0 8006F2D0 012E5021 */  addu       $t2, $t1, $t6
    /* 6FED4 8006F2D4 91590000 */  lbu        $t9, 0x0($t2)
    /* 6FED8 8006F2D8 AFB90030 */  sw         $t9, 0x30($sp)
    /* 6FEDC 8006F2DC 91480001 */  lbu        $t0, 0x1($t2)
    /* 6FEE0 8006F2E0 0328082A */  slt        $at, $t9, $t0
    /* 6FEE4 8006F2E4 10200057 */  beqz       $at, .L8006F444
    /* 6FEE8 8006F2E8 00000000 */   nop
  .L8006F2EC:
    /* 6FEEC 8006F2EC 8FAB0034 */  lw         $t3, 0x34($sp)
    /* 6FEF0 8006F2F0 29610002 */  slti       $at, $t3, 0x2
    /* 6FEF4 8006F2F4 10200003 */  beqz       $at, .L8006F304
    /* 6FEF8 8006F2F8 00000000 */   nop
    /* 6FEFC 8006F2FC 10000002 */  b          .L8006F308
    /* 6FF00 8006F300 00008025 */   or        $s0, $zero, $zero
  .L8006F304:
    /* 6FF04 8006F304 24100001 */  addiu      $s0, $zero, 0x1
  .L8006F308:
    /* 6FF08 8006F308 8FAF003C */  lw         $t7, 0x3C($sp)
    /* 6FF0C 8006F30C 8FAD0038 */  lw         $t5, 0x38($sp)
    /* 6FF10 8006F310 8FA90040 */  lw         $t1, 0x40($sp)
    /* 6FF14 8006F314 000F6080 */  sll        $t4, $t7, 2
    /* 6FF18 8006F318 01ACC021 */  addu       $t8, $t5, $t4
    /* 6FF1C 8006F31C 00097080 */  sll        $t6, $t1, 2
    /* 6FF20 8006F320 030E5021 */  addu       $t2, $t8, $t6
    /* 6FF24 8006F324 8D593C90 */  lw         $t9, 0x3C90($t2)
    /* 6FF28 8006F328 00104100 */  sll        $t0, $s0, 4
    /* 6FF2C 8006F32C 3C0F800A */  lui        $t7, %hi(D_800A012C)
    /* 6FF30 8006F330 01195821 */  addu       $t3, $t0, $t9
    /* 6FF34 8006F334 01EB7821 */  addu       $t7, $t7, $t3
    /* 6FF38 8006F338 91EF012C */  lbu        $t7, %lo(D_800A012C)($t7)
    /* 6FF3C 8006F33C 11E00028 */  beqz       $t7, .L8006F3E0
    /* 6FF40 8006F340 00000000 */   nop
    /* 6FF44 8006F344 8FAD0034 */  lw         $t5, 0x34($sp)
    /* 6FF48 8006F348 29A10002 */  slti       $at, $t5, 0x2
    /* 6FF4C 8006F34C 10200003 */  beqz       $at, .L8006F35C
    /* 6FF50 8006F350 00000000 */   nop
    /* 6FF54 8006F354 10000002 */  b          .L8006F360
    /* 6FF58 8006F358 00008825 */   or        $s1, $zero, $zero
  .L8006F35C:
    /* 6FF5C 8006F35C 24110001 */  addiu      $s1, $zero, 0x1
  .L8006F360:
    /* 6FF60 8006F360 8FA9003C */  lw         $t1, 0x3C($sp)
    /* 6FF64 8006F364 8FAC0038 */  lw         $t4, 0x38($sp)
    /* 6FF68 8006F368 8FAA0040 */  lw         $t2, 0x40($sp)
    /* 6FF6C 8006F36C 0009C080 */  sll        $t8, $t1, 2
    /* 6FF70 8006F370 01987021 */  addu       $t6, $t4, $t8
    /* 6FF74 8006F374 000A4080 */  sll        $t0, $t2, 2
    /* 6FF78 8006F378 01C8C821 */  addu       $t9, $t6, $t0
    /* 6FF7C 8006F37C 8F2B3C90 */  lw         $t3, 0x3C90($t9)
    /* 6FF80 8006F380 00117900 */  sll        $t7, $s1, 4
    /* 6FF84 8006F384 3C06800A */  lui        $a2, %hi(D_800A012C)
    /* 6FF88 8006F388 01EB6821 */  addu       $t5, $t7, $t3
    /* 6FF8C 8006F38C 00CD3021 */  addu       $a2, $a2, $t5
    /* 6FF90 8006F390 90C6012C */  lbu        $a2, %lo(D_800A012C)($a2)
    /* 6FF94 8006F394 2584001C */  addiu      $a0, $t4, 0x1C
    /* 6FF98 8006F398 0C01DF3B */  jal        func_80077CEC
    /* 6FF9C 8006F39C 25852020 */   addiu     $a1, $t4, 0x2020
    /* 6FFA0 8006F3A0 8FAC003C */  lw         $t4, 0x3C($sp)
    /* 6FFA4 8006F3A4 8FAE0040 */  lw         $t6, 0x40($sp)
    /* 6FFA8 8006F3A8 8FA90038 */  lw         $t1, 0x38($sp)
    /* 6FFAC 8006F3AC 000CC140 */  sll        $t8, $t4, 5
    /* 6FFB0 8006F3B0 8FAF0030 */  lw         $t7, 0x30($sp)
    /* 6FFB4 8006F3B4 030CC023 */  subu       $t8, $t8, $t4
    /* 6FFB8 8006F3B8 000E4140 */  sll        $t0, $t6, 5
    /* 6FFBC 8006F3BC 0018C0C0 */  sll        $t8, $t8, 3
    /* 6FFC0 8006F3C0 010E4023 */  subu       $t0, $t0, $t6
    /* 6FFC4 8006F3C4 000840C0 */  sll        $t0, $t0, 3
    /* 6FFC8 8006F3C8 01385021 */  addu       $t2, $t1, $t8
    /* 6FFCC 8006F3CC 0148C821 */  addu       $t9, $t2, $t0
    /* 6FFD0 8006F3D0 000F5880 */  sll        $t3, $t7, 2
    /* 6FFD4 8006F3D4 032B6821 */  addu       $t5, $t9, $t3
    /* 6FFD8 8006F3D8 10000010 */  b          .L8006F41C
    /* 6FFDC 8006F3DC ADA23D08 */   sw        $v0, 0x3D08($t5)
  .L8006F3E0:
    /* 6FFE0 8006F3E0 8FA9003C */  lw         $t1, 0x3C($sp)
    /* 6FFE4 8006F3E4 8FAA0040 */  lw         $t2, 0x40($sp)
    /* 6FFE8 8006F3E8 8FAC0038 */  lw         $t4, 0x38($sp)
    /* 6FFEC 8006F3EC 0009C140 */  sll        $t8, $t1, 5
    /* 6FFF0 8006F3F0 8FB90030 */  lw         $t9, 0x30($sp)
    /* 6FFF4 8006F3F4 0309C023 */  subu       $t8, $t8, $t1
    /* 6FFF8 8006F3F8 000A4140 */  sll        $t0, $t2, 5
    /* 6FFFC 8006F3FC 0018C0C0 */  sll        $t8, $t8, 3
    /* 70000 8006F400 010A4023 */  subu       $t0, $t0, $t2
    /* 70004 8006F404 000840C0 */  sll        $t0, $t0, 3
    /* 70008 8006F408 01987021 */  addu       $t6, $t4, $t8
    /* 7000C 8006F40C 01C87821 */  addu       $t7, $t6, $t0
    /* 70010 8006F410 00195880 */  sll        $t3, $t9, 2
    /* 70014 8006F414 01EB6821 */  addu       $t5, $t7, $t3
    /* 70018 8006F418 ADA03D08 */  sw         $zero, 0x3D08($t5)
  .L8006F41C:
    /* 7001C 8006F41C 8FB80034 */  lw         $t8, 0x34($sp)
    /* 70020 8006F420 3C0A800A */  lui        $t2, %hi(D_800A0125)
    /* 70024 8006F424 8FA90030 */  lw         $t1, 0x30($sp)
    /* 70028 8006F428 01585021 */  addu       $t2, $t2, $t8
    /* 7002C 8006F42C 914A0125 */  lbu        $t2, %lo(D_800A0125)($t2)
    /* 70030 8006F430 252C0001 */  addiu      $t4, $t1, 0x1
    /* 70034 8006F434 AFAC0030 */  sw         $t4, 0x30($sp)
    /* 70038 8006F438 018A082A */  slt        $at, $t4, $t2
    /* 7003C 8006F43C 1420FFAB */  bnez       $at, .L8006F2EC
    /* 70040 8006F440 00000000 */   nop
  .L8006F444:
    /* 70044 8006F444 10000020 */  b          .L8006F4C8
    /* 70048 8006F448 00000000 */   nop
  .L8006F44C:
    /* 7004C 8006F44C 8FAE0034 */  lw         $t6, 0x34($sp)
    /* 70050 8006F450 3C08800A */  lui        $t0, %hi(D_800A0124)
    /* 70054 8006F454 25080124 */  addiu      $t0, $t0, %lo(D_800A0124)
    /* 70058 8006F458 01C8C821 */  addu       $t9, $t6, $t0
    /* 7005C 8006F45C 932F0000 */  lbu        $t7, 0x0($t9)
    /* 70060 8006F460 AFAF0030 */  sw         $t7, 0x30($sp)
    /* 70064 8006F464 932B0001 */  lbu        $t3, 0x1($t9)
    /* 70068 8006F468 01EB082A */  slt        $at, $t7, $t3
    /* 7006C 8006F46C 10200016 */  beqz       $at, .L8006F4C8
    /* 70070 8006F470 00000000 */   nop
  .L8006F474:
    /* 70074 8006F474 8FA90040 */  lw         $t1, 0x40($sp)
    /* 70078 8006F478 8FAD0038 */  lw         $t5, 0x38($sp)
    /* 7007C 8006F47C 8FAA0030 */  lw         $t2, 0x30($sp)
    /* 70080 8006F480 0009C140 */  sll        $t8, $t1, 5
    /* 70084 8006F484 0309C023 */  subu       $t8, $t8, $t1
    /* 70088 8006F488 0018C0C0 */  sll        $t8, $t8, 3
    /* 7008C 8006F48C 01B86021 */  addu       $t4, $t5, $t8
    /* 70090 8006F490 000A7080 */  sll        $t6, $t2, 2
    /* 70094 8006F494 018E4021 */  addu       $t0, $t4, $t6
    /* 70098 8006F498 8D193D08 */  lw         $t9, 0x3D08($t0)
    /* 7009C 8006F49C AD193E00 */  sw         $t9, 0x3E00($t0)
    /* 700A0 8006F4A0 8FA90034 */  lw         $t1, 0x34($sp)
    /* 700A4 8006F4A4 3C0D800A */  lui        $t5, %hi(D_800A0125)
    /* 700A8 8006F4A8 8FAF0030 */  lw         $t7, 0x30($sp)
    /* 700AC 8006F4AC 01A96821 */  addu       $t5, $t5, $t1
    /* 700B0 8006F4B0 91AD0125 */  lbu        $t5, %lo(D_800A0125)($t5)
    /* 700B4 8006F4B4 25EB0001 */  addiu      $t3, $t7, 0x1
    /* 700B8 8006F4B8 AFAB0030 */  sw         $t3, 0x30($sp)
    /* 700BC 8006F4BC 016D082A */  slt        $at, $t3, $t5
    /* 700C0 8006F4C0 1420FFEC */  bnez       $at, .L8006F474
    /* 700C4 8006F4C4 00000000 */   nop
  .L8006F4C8:
    /* 700C8 8006F4C8 8FB80034 */  lw         $t8, 0x34($sp)
    /* 700CC 8006F4CC 270A0001 */  addiu      $t2, $t8, 0x1
    /* 700D0 8006F4D0 29410004 */  slti       $at, $t2, 0x4
    /* 700D4 8006F4D4 1420FF6E */  bnez       $at, .L8006F290
    /* 700D8 8006F4D8 AFAA0034 */   sw        $t2, 0x34($sp)
    /* 700DC 8006F4DC 8FAE003C */  lw         $t6, 0x3C($sp)
    /* 700E0 8006F4E0 8FAF0040 */  lw         $t7, 0x40($sp)
    /* 700E4 8006F4E4 8FAC0038 */  lw         $t4, 0x38($sp)
    /* 700E8 8006F4E8 000EC940 */  sll        $t9, $t6, 5
    /* 700EC 8006F4EC 032EC823 */  subu       $t9, $t9, $t6
    /* 700F0 8006F4F0 000F4940 */  sll        $t1, $t7, 5
    /* 700F4 8006F4F4 0019C8C0 */  sll        $t9, $t9, 3
    /* 700F8 8006F4F8 012F4823 */  subu       $t1, $t1, $t7
    /* 700FC 8006F4FC 000948C0 */  sll        $t1, $t1, 3
    /* 70100 8006F500 01994021 */  addu       $t0, $t4, $t9
    /* 70104 8006F504 01095821 */  addu       $t3, $t0, $t1
    /* 70108 8006F508 AD603D60 */  sw         $zero, 0x3D60($t3)
  .L8006F50C:
    /* 7010C 8006F50C 10000003 */  b          .L8006F51C
    /* 70110 8006F510 24020001 */   addiu     $v0, $zero, 0x1
    /* 70114 8006F514 10000001 */  b          .L8006F51C
    /* 70118 8006F518 00000000 */   nop
  .L8006F51C:
    /* 7011C 8006F51C 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 70120 8006F520 8FB00014 */  lw         $s0, 0x14($sp)
    /* 70124 8006F524 8FB10018 */  lw         $s1, 0x18($sp)
    /* 70128 8006F528 03E00008 */  jr         $ra
    /* 7012C 8006F52C 27BD0038 */   addiu     $sp, $sp, 0x38
endlabel mpegReadScaleFactors

/* Layer 3: reads the scale factors of MPEG 2 (low rates). */
glabel mpegReadScaleFactorsLsf
    /* 70130 8006F530 27BDFE70 */  addiu      $sp, $sp, -0x190
    /* 70134 8006F534 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 70138 8006F538 AFA40190 */  sw         $a0, 0x190($sp)
    /* 7013C 8006F53C AFA50194 */  sw         $a1, 0x194($sp)
    /* 70140 8006F540 AFA60198 */  sw         $a2, 0x198($sp)
    /* 70144 8006F544 3C0F800A */  lui        $t7, %hi(D_800A20E4)
    /* 70148 8006F548 25EF20E4 */  addiu      $t7, $t7, %lo(D_800A20E4)
    /* 7014C 8006F54C 25E80120 */  addiu      $t0, $t7, 0x120
    /* 70150 8006F550 27AE0070 */  addiu      $t6, $sp, 0x70
  .L8006F554:
    /* 70154 8006F554 8DF90000 */  lw         $t9, 0x0($t7)
    /* 70158 8006F558 25EF000C */  addiu      $t7, $t7, 0xC
    /* 7015C 8006F55C 25CE000C */  addiu      $t6, $t6, 0xC
    /* 70160 8006F560 ADD9FFF4 */  sw         $t9, -0xC($t6)
    /* 70164 8006F564 8DF8FFF8 */  lw         $t8, -0x8($t7)
    /* 70168 8006F568 ADD8FFF8 */  sw         $t8, -0x8($t6)
    /* 7016C 8006F56C 8DF9FFFC */  lw         $t9, -0x4($t7)
    /* 70170 8006F570 15E8FFF8 */  bne        $t7, $t0, .L8006F554
    /* 70174 8006F574 ADD9FFFC */   sw        $t9, -0x4($t6)
    /* 70178 8006F578 8FAA0198 */  lw         $t2, 0x198($sp)
    /* 7017C 8006F57C 8FA90190 */  lw         $t1, 0x190($sp)
    /* 70180 8006F580 000A5880 */  sll        $t3, $t2, 2
    /* 70184 8006F584 012B6021 */  addu       $t4, $t1, $t3
    /* 70188 8006F588 8D8D3C90 */  lw         $t5, 0x3C90($t4)
    /* 7018C 8006F58C AFAD005C */  sw         $t5, 0x5C($sp)
    /* 70190 8006F590 8FAF0198 */  lw         $t7, 0x198($sp)
    /* 70194 8006F594 8FA80190 */  lw         $t0, 0x190($sp)
    /* 70198 8006F598 000F7080 */  sll        $t6, $t7, 2
    /* 7019C 8006F59C 010EC021 */  addu       $t8, $t0, $t6
    /* 701A0 8006F5A0 27193CF0 */  addiu      $t9, $t8, 0x3CF0
    /* 701A4 8006F5A4 AFB90058 */  sw         $t9, 0x58($sp)
    /* 701A8 8006F5A8 8FA90198 */  lw         $t1, 0x198($sp)
    /* 701AC 8006F5AC 8FAA0190 */  lw         $t2, 0x190($sp)
    /* 701B0 8006F5B0 00095880 */  sll        $t3, $t1, 2
    /* 701B4 8006F5B4 014B6021 */  addu       $t4, $t2, $t3
    /* 701B8 8006F5B8 8D8D3CA8 */  lw         $t5, 0x3CA8($t4)
    /* 701BC 8006F5BC AFAD0054 */  sw         $t5, 0x54($sp)
    /* 701C0 8006F5C0 8FA80198 */  lw         $t0, 0x198($sp)
    /* 701C4 8006F5C4 8FAF0190 */  lw         $t7, 0x190($sp)
    /* 701C8 8006F5C8 00087080 */  sll        $t6, $t0, 2
    /* 701CC 8006F5CC 01EEC021 */  addu       $t8, $t7, $t6
    /* 701D0 8006F5D0 8F193CA0 */  lw         $t9, 0x3CA0($t8)
    /* 701D4 8006F5D4 AFB90050 */  sw         $t9, 0x50($sp)
    /* 701D8 8006F5D8 8FAA0198 */  lw         $t2, 0x198($sp)
    /* 701DC 8006F5DC 8FA90190 */  lw         $t1, 0x190($sp)
    /* 701E0 8006F5E0 000A5880 */  sll        $t3, $t2, 2
    /* 701E4 8006F5E4 012B6021 */  addu       $t4, $t1, $t3
    /* 701E8 8006F5E8 8D8D3C98 */  lw         $t5, 0x3C98($t4)
    /* 701EC 8006F5EC AFAD004C */  sw         $t5, 0x4C($sp)
    /* 701F0 8006F5F0 8FA80190 */  lw         $t0, 0x190($sp)
    /* 701F4 8006F5F4 24010001 */  addiu      $at, $zero, 0x1
    /* 701F8 8006F5F8 8D0F3BC4 */  lw         $t7, 0x3BC4($t0)
    /* 701FC 8006F5FC 11E10004 */  beq        $t7, $at, .L8006F610
    /* 70200 8006F600 00000000 */   nop
    /* 70204 8006F604 24010003 */  addiu      $at, $zero, 0x3
    /* 70208 8006F608 15E10005 */  bne        $t7, $at, .L8006F620
    /* 7020C 8006F60C 00000000 */   nop
  .L8006F610:
    /* 70210 8006F610 8FAE0198 */  lw         $t6, 0x198($sp)
    /* 70214 8006F614 24010001 */  addiu      $at, $zero, 0x1
    /* 70218 8006F618 11C10074 */  beq        $t6, $at, .L8006F7EC
    /* 7021C 8006F61C 00000000 */   nop
  .L8006F620:
    /* 70220 8006F620 AFA00048 */  sw         $zero, 0x48($sp)
    /* 70224 8006F624 8FB8005C */  lw         $t8, 0x5C($sp)
    /* 70228 8006F628 2B010190 */  slti       $at, $t8, 0x190
    /* 7022C 8006F62C 10200026 */  beqz       $at, .L8006F6C8
    /* 70230 8006F630 00000000 */   nop
    /* 70234 8006F634 8FB9005C */  lw         $t9, 0x5C($sp)
    /* 70238 8006F638 24010005 */  addiu      $at, $zero, 0x5
    /* 7023C 8006F63C 27AB0060 */  addiu      $t3, $sp, 0x60
    /* 70240 8006F640 00195103 */  sra        $t2, $t9, 4
    /* 70244 8006F644 0141001A */  div        $zero, $t2, $at
    /* 70248 8006F648 00004812 */  mflo       $t1
    /* 7024C 8006F64C AD690000 */  sw         $t1, 0x0($t3)
    /* 70250 8006F650 00000000 */  nop
    /* 70254 8006F654 8FAC005C */  lw         $t4, 0x5C($sp)
    /* 70258 8006F658 24010005 */  addiu      $at, $zero, 0x5
    /* 7025C 8006F65C 27AF0060 */  addiu      $t7, $sp, 0x60
    /* 70260 8006F660 000C6903 */  sra        $t5, $t4, 4
    /* 70264 8006F664 01A1001A */  div        $zero, $t5, $at
    /* 70268 8006F668 00004010 */  mfhi       $t0
    /* 7026C 8006F66C ADE80004 */  sw         $t0, 0x4($t7)
    /* 70270 8006F670 00000000 */  nop
    /* 70274 8006F674 8FAE005C */  lw         $t6, 0x5C($sp)
    /* 70278 8006F678 27AA0060 */  addiu      $t2, $sp, 0x60
    /* 7027C 8006F67C 05C10004 */  bgez       $t6, .L8006F690
    /* 70280 8006F680 31D8000F */   andi      $t8, $t6, 0xF
    /* 70284 8006F684 13000002 */  beqz       $t8, .L8006F690
    /* 70288 8006F688 00000000 */   nop
    /* 7028C 8006F68C 2718FFF0 */  addiu      $t8, $t8, -0x10
  .L8006F690:
    /* 70290 8006F690 0018C883 */  sra        $t9, $t8, 2
    /* 70294 8006F694 AD590008 */  sw         $t9, 0x8($t2)
    /* 70298 8006F698 8FA9005C */  lw         $t1, 0x5C($sp)
    /* 7029C 8006F69C 27AC0060 */  addiu      $t4, $sp, 0x60
    /* 702A0 8006F6A0 05210004 */  bgez       $t1, .L8006F6B4
    /* 702A4 8006F6A4 312B0003 */   andi      $t3, $t1, 0x3
    /* 702A8 8006F6A8 11600002 */  beqz       $t3, .L8006F6B4
    /* 702AC 8006F6AC 00000000 */   nop
    /* 702B0 8006F6B0 256BFFFC */  addiu      $t3, $t3, -0x4
  .L8006F6B4:
    /* 702B4 8006F6B4 AD8B000C */  sw         $t3, 0xC($t4)
    /* 702B8 8006F6B8 8FAD0058 */  lw         $t5, 0x58($sp)
    /* 702BC 8006F6BC ADA00000 */  sw         $zero, 0x0($t5)
    /* 702C0 8006F6C0 1000004A */  b          .L8006F7EC
    /* 702C4 8006F6C4 AFA00044 */   sw        $zero, 0x44($sp)
  .L8006F6C8:
    /* 702C8 8006F6C8 8FA8005C */  lw         $t0, 0x5C($sp)
    /* 702CC 8006F6CC 29010190 */  slti       $at, $t0, 0x190
    /* 702D0 8006F6D0 14200026 */  bnez       $at, .L8006F76C
    /* 702D4 8006F6D4 00000000 */   nop
    /* 702D8 8006F6D8 290101F4 */  slti       $at, $t0, 0x1F4
    /* 702DC 8006F6DC 10200023 */  beqz       $at, .L8006F76C
    /* 702E0 8006F6E0 00000000 */   nop
    /* 702E4 8006F6E4 8FAF005C */  lw         $t7, 0x5C($sp)
    /* 702E8 8006F6E8 24010005 */  addiu      $at, $zero, 0x5
    /* 702EC 8006F6EC 27AA0060 */  addiu      $t2, $sp, 0x60
    /* 702F0 8006F6F0 25EEFE70 */  addiu      $t6, $t7, -0x190
    /* 702F4 8006F6F4 000EC083 */  sra        $t8, $t6, 2
    /* 702F8 8006F6F8 0301001A */  div        $zero, $t8, $at
    /* 702FC 8006F6FC 0000C812 */  mflo       $t9
    /* 70300 8006F700 AD590000 */  sw         $t9, 0x0($t2)
    /* 70304 8006F704 00000000 */  nop
    /* 70308 8006F708 8FA9005C */  lw         $t1, 0x5C($sp)
    /* 7030C 8006F70C 24010005 */  addiu      $at, $zero, 0x5
    /* 70310 8006F710 27A80060 */  addiu      $t0, $sp, 0x60
    /* 70314 8006F714 252BFE70 */  addiu      $t3, $t1, -0x190
    /* 70318 8006F718 000B6083 */  sra        $t4, $t3, 2
    /* 7031C 8006F71C 0181001A */  div        $zero, $t4, $at
    /* 70320 8006F720 00006810 */  mfhi       $t5
    /* 70324 8006F724 AD0D0004 */  sw         $t5, 0x4($t0)
    /* 70328 8006F728 00000000 */  nop
    /* 7032C 8006F72C 8FAF005C */  lw         $t7, 0x5C($sp)
    /* 70330 8006F730 27B90060 */  addiu      $t9, $sp, 0x60
    /* 70334 8006F734 25EEFE70 */  addiu      $t6, $t7, -0x190
    /* 70338 8006F738 05C10004 */  bgez       $t6, .L8006F74C
    /* 7033C 8006F73C 31D80003 */   andi      $t8, $t6, 0x3
    /* 70340 8006F740 13000002 */  beqz       $t8, .L8006F74C
    /* 70344 8006F744 00000000 */   nop
    /* 70348 8006F748 2718FFFC */  addiu      $t8, $t8, -0x4
  .L8006F74C:
    /* 7034C 8006F74C AF380008 */  sw         $t8, 0x8($t9)
    /* 70350 8006F750 27AA0060 */  addiu      $t2, $sp, 0x60
    /* 70354 8006F754 AD40000C */  sw         $zero, 0xC($t2)
    /* 70358 8006F758 8FA90058 */  lw         $t1, 0x58($sp)
    /* 7035C 8006F75C AD200000 */  sw         $zero, 0x0($t1)
    /* 70360 8006F760 240B0001 */  addiu      $t3, $zero, 0x1
    /* 70364 8006F764 10000021 */  b          .L8006F7EC
    /* 70368 8006F768 AFAB0044 */   sw        $t3, 0x44($sp)
  .L8006F76C:
    /* 7036C 8006F76C 8FAC005C */  lw         $t4, 0x5C($sp)
    /* 70370 8006F770 298101F4 */  slti       $at, $t4, 0x1F4
    /* 70374 8006F774 1420001D */  bnez       $at, .L8006F7EC
    /* 70378 8006F778 00000000 */   nop
    /* 7037C 8006F77C 29810200 */  slti       $at, $t4, 0x200
    /* 70380 8006F780 1020001A */  beqz       $at, .L8006F7EC
    /* 70384 8006F784 00000000 */   nop
    /* 70388 8006F788 8FAD005C */  lw         $t5, 0x5C($sp)
    /* 7038C 8006F78C 24010003 */  addiu      $at, $zero, 0x3
    /* 70390 8006F790 27AE0060 */  addiu      $t6, $sp, 0x60
    /* 70394 8006F794 25A8FE0C */  addiu      $t0, $t5, -0x1F4
    /* 70398 8006F798 0101001A */  div        $zero, $t0, $at
    /* 7039C 8006F79C 00007812 */  mflo       $t7
    /* 703A0 8006F7A0 ADCF0000 */  sw         $t7, 0x0($t6)
    /* 703A4 8006F7A4 00000000 */  nop
    /* 703A8 8006F7A8 8FB8005C */  lw         $t8, 0x5C($sp)
    /* 703AC 8006F7AC 24010003 */  addiu      $at, $zero, 0x3
    /* 703B0 8006F7B0 27A90060 */  addiu      $t1, $sp, 0x60
    /* 703B4 8006F7B4 2719FE0C */  addiu      $t9, $t8, -0x1F4
    /* 703B8 8006F7B8 0321001A */  div        $zero, $t9, $at
    /* 703BC 8006F7BC 00005010 */  mfhi       $t2
    /* 703C0 8006F7C0 AD2A0004 */  sw         $t2, 0x4($t1)
    /* 703C4 8006F7C4 00000000 */  nop
    /* 703C8 8006F7C8 27AB0060 */  addiu      $t3, $sp, 0x60
    /* 703CC 8006F7CC AD600008 */  sw         $zero, 0x8($t3)
    /* 703D0 8006F7D0 27AC0060 */  addiu      $t4, $sp, 0x60
    /* 703D4 8006F7D4 AD80000C */  sw         $zero, 0xC($t4)
    /* 703D8 8006F7D8 8FA80058 */  lw         $t0, 0x58($sp)
    /* 703DC 8006F7DC 240D0001 */  addiu      $t5, $zero, 0x1
    /* 703E0 8006F7E0 AD0D0000 */  sw         $t5, 0x0($t0)
    /* 703E4 8006F7E4 240F0002 */  addiu      $t7, $zero, 0x2
    /* 703E8 8006F7E8 AFAF0044 */  sw         $t7, 0x44($sp)
  .L8006F7EC:
    /* 703EC 8006F7EC 8FAE0190 */  lw         $t6, 0x190($sp)
    /* 703F0 8006F7F0 24010001 */  addiu      $at, $zero, 0x1
    /* 703F4 8006F7F4 8DD83BC4 */  lw         $t8, 0x3BC4($t6)
    /* 703F8 8006F7F8 13010004 */  beq        $t8, $at, .L8006F80C
    /* 703FC 8006F7FC 00000000 */   nop
    /* 70400 8006F800 24010003 */  addiu      $at, $zero, 0x3
    /* 70404 8006F804 17010083 */  bne        $t8, $at, .L8006FA14
    /* 70408 8006F808 00000000 */   nop
  .L8006F80C:
    /* 7040C 8006F80C 8FB90198 */  lw         $t9, 0x198($sp)
    /* 70410 8006F810 24010001 */  addiu      $at, $zero, 0x1
    /* 70414 8006F814 1721007F */  bne        $t9, $at, .L8006FA14
    /* 70418 8006F818 00000000 */   nop
    /* 7041C 8006F81C 8FAA005C */  lw         $t2, 0x5C($sp)
    /* 70420 8006F820 8FAB0190 */  lw         $t3, 0x190($sp)
    /* 70424 8006F824 05410004 */  bgez       $t2, .L8006F838
    /* 70428 8006F828 31490001 */   andi      $t1, $t2, 0x1
    /* 7042C 8006F82C 11200002 */  beqz       $t1, .L8006F838
    /* 70430 8006F830 00000000 */   nop
    /* 70434 8006F834 2529FFFE */  addiu      $t1, $t1, -0x2
  .L8006F838:
    /* 70438 8006F838 AD693EF8 */  sw         $t1, 0x3EF8($t3)
    /* 7043C 8006F83C 8FAC005C */  lw         $t4, 0x5C($sp)
    /* 70440 8006F840 000C6843 */  sra        $t5, $t4, 1
    /* 70444 8006F844 AFAD0038 */  sw         $t5, 0x38($sp)
    /* 70448 8006F848 24080001 */  addiu      $t0, $zero, 0x1
    /* 7044C 8006F84C AFA80048 */  sw         $t0, 0x48($sp)
    /* 70450 8006F850 8FAF0038 */  lw         $t7, 0x38($sp)
    /* 70454 8006F854 29E100B4 */  slti       $at, $t7, 0xB4
    /* 70458 8006F858 10200024 */  beqz       $at, .L8006F8EC
    /* 7045C 8006F85C 00000000 */   nop
    /* 70460 8006F860 8FAE0038 */  lw         $t6, 0x38($sp)
    /* 70464 8006F864 24010024 */  addiu      $at, $zero, 0x24
    /* 70468 8006F868 27B90060 */  addiu      $t9, $sp, 0x60
    /* 7046C 8006F86C 01C1001A */  div        $zero, $t6, $at
    /* 70470 8006F870 0000C012 */  mflo       $t8
    /* 70474 8006F874 AF380000 */  sw         $t8, 0x0($t9)
    /* 70478 8006F878 00000000 */  nop
    /* 7047C 8006F87C 8FAA0038 */  lw         $t2, 0x38($sp)
    /* 70480 8006F880 24010024 */  addiu      $at, $zero, 0x24
    /* 70484 8006F884 27AC0060 */  addiu      $t4, $sp, 0x60
    /* 70488 8006F888 0141001A */  div        $zero, $t2, $at
    /* 7048C 8006F88C 00004810 */  mfhi       $t1
    /* 70490 8006F890 24010006 */  addiu      $at, $zero, 0x6
    /* 70494 8006F894 00000000 */  nop
    /* 70498 8006F898 0121001A */  div        $zero, $t1, $at
    /* 7049C 8006F89C 00005812 */  mflo       $t3
    /* 704A0 8006F8A0 AD8B0004 */  sw         $t3, 0x4($t4)
    /* 704A4 8006F8A4 00000000 */  nop
    /* 704A8 8006F8A8 8FAD0038 */  lw         $t5, 0x38($sp)
    /* 704AC 8006F8AC 24010024 */  addiu      $at, $zero, 0x24
    /* 704B0 8006F8B0 27AE0060 */  addiu      $t6, $sp, 0x60
    /* 704B4 8006F8B4 01A1001A */  div        $zero, $t5, $at
    /* 704B8 8006F8B8 00004010 */  mfhi       $t0
    /* 704BC 8006F8BC 24010006 */  addiu      $at, $zero, 0x6
    /* 704C0 8006F8C0 00000000 */  nop
    /* 704C4 8006F8C4 0101001A */  div        $zero, $t0, $at
    /* 704C8 8006F8C8 00007810 */  mfhi       $t7
    /* 704CC 8006F8CC ADCF0008 */  sw         $t7, 0x8($t6)
    /* 704D0 8006F8D0 00000000 */  nop
    /* 704D4 8006F8D4 27B80060 */  addiu      $t8, $sp, 0x60
    /* 704D8 8006F8D8 AF00000C */  sw         $zero, 0xC($t8)
    /* 704DC 8006F8DC 8FB90058 */  lw         $t9, 0x58($sp)
    /* 704E0 8006F8E0 AF200000 */  sw         $zero, 0x0($t9)
    /* 704E4 8006F8E4 1000004B */  b          .L8006FA14
    /* 704E8 8006F8E8 AFA00044 */   sw        $zero, 0x44($sp)
  .L8006F8EC:
    /* 704EC 8006F8EC 8FAA0038 */  lw         $t2, 0x38($sp)
    /* 704F0 8006F8F0 294100B4 */  slti       $at, $t2, 0xB4
    /* 704F4 8006F8F4 14200028 */  bnez       $at, .L8006F998
    /* 704F8 8006F8F8 00000000 */   nop
    /* 704FC 8006F8FC 294100F4 */  slti       $at, $t2, 0xF4
    /* 70500 8006F900 10200025 */  beqz       $at, .L8006F998
    /* 70504 8006F904 00000000 */   nop
    /* 70508 8006F908 8FA90038 */  lw         $t1, 0x38($sp)
    /* 7050C 8006F90C 27A80060 */  addiu      $t0, $sp, 0x60
    /* 70510 8006F910 252BFF4C */  addiu      $t3, $t1, -0xB4
    /* 70514 8006F914 05610004 */  bgez       $t3, .L8006F928
    /* 70518 8006F918 316C003F */   andi      $t4, $t3, 0x3F
    /* 7051C 8006F91C 11800002 */  beqz       $t4, .L8006F928
    /* 70520 8006F920 00000000 */   nop
    /* 70524 8006F924 258CFFC0 */  addiu      $t4, $t4, -0x40
  .L8006F928:
    /* 70528 8006F928 000C6903 */  sra        $t5, $t4, 4
    /* 7052C 8006F92C AD0D0000 */  sw         $t5, 0x0($t0)
    /* 70530 8006F930 8FAF0038 */  lw         $t7, 0x38($sp)
    /* 70534 8006F934 27AA0060 */  addiu      $t2, $sp, 0x60
    /* 70538 8006F938 25EEFF4C */  addiu      $t6, $t7, -0xB4
    /* 7053C 8006F93C 05C10004 */  bgez       $t6, .L8006F950
    /* 70540 8006F940 31D8000F */   andi      $t8, $t6, 0xF
    /* 70544 8006F944 13000002 */  beqz       $t8, .L8006F950
    /* 70548 8006F948 00000000 */   nop
    /* 7054C 8006F94C 2718FFF0 */  addiu      $t8, $t8, -0x10
  .L8006F950:
    /* 70550 8006F950 0018C883 */  sra        $t9, $t8, 2
    /* 70554 8006F954 AD590004 */  sw         $t9, 0x4($t2)
    /* 70558 8006F958 8FA90038 */  lw         $t1, 0x38($sp)
    /* 7055C 8006F95C 27AD0060 */  addiu      $t5, $sp, 0x60
    /* 70560 8006F960 252BFF4C */  addiu      $t3, $t1, -0xB4
    /* 70564 8006F964 05610004 */  bgez       $t3, .L8006F978
    /* 70568 8006F968 316C0003 */   andi      $t4, $t3, 0x3
    /* 7056C 8006F96C 11800002 */  beqz       $t4, .L8006F978
    /* 70570 8006F970 00000000 */   nop
    /* 70574 8006F974 258CFFFC */  addiu      $t4, $t4, -0x4
  .L8006F978:
    /* 70578 8006F978 ADAC0008 */  sw         $t4, 0x8($t5)
    /* 7057C 8006F97C 27A80060 */  addiu      $t0, $sp, 0x60
    /* 70580 8006F980 AD00000C */  sw         $zero, 0xC($t0)
    /* 70584 8006F984 8FAF0058 */  lw         $t7, 0x58($sp)
    /* 70588 8006F988 ADE00000 */  sw         $zero, 0x0($t7)
    /* 7058C 8006F98C 240E0001 */  addiu      $t6, $zero, 0x1
    /* 70590 8006F990 10000020 */  b          .L8006FA14
    /* 70594 8006F994 AFAE0044 */   sw        $t6, 0x44($sp)
  .L8006F998:
    /* 70598 8006F998 8FB80038 */  lw         $t8, 0x38($sp)
    /* 7059C 8006F99C 2B0100F4 */  slti       $at, $t8, 0xF4
    /* 705A0 8006F9A0 1420001C */  bnez       $at, .L8006FA14
    /* 705A4 8006F9A4 00000000 */   nop
    /* 705A8 8006F9A8 2B0100FF */  slti       $at, $t8, 0xFF
    /* 705AC 8006F9AC 10200019 */  beqz       $at, .L8006FA14
    /* 705B0 8006F9B0 00000000 */   nop
    /* 705B4 8006F9B4 8FB90038 */  lw         $t9, 0x38($sp)
    /* 705B8 8006F9B8 24010003 */  addiu      $at, $zero, 0x3
    /* 705BC 8006F9BC 27AB0060 */  addiu      $t3, $sp, 0x60
    /* 705C0 8006F9C0 272AFF0C */  addiu      $t2, $t9, -0xF4
    /* 705C4 8006F9C4 0141001A */  div        $zero, $t2, $at
    /* 705C8 8006F9C8 00004812 */  mflo       $t1
    /* 705CC 8006F9CC AD690000 */  sw         $t1, 0x0($t3)
    /* 705D0 8006F9D0 00000000 */  nop
    /* 705D4 8006F9D4 8FAC0038 */  lw         $t4, 0x38($sp)
    /* 705D8 8006F9D8 24010003 */  addiu      $at, $zero, 0x3
    /* 705DC 8006F9DC 27AF0060 */  addiu      $t7, $sp, 0x60
    /* 705E0 8006F9E0 258DFF0C */  addiu      $t5, $t4, -0xF4
    /* 705E4 8006F9E4 01A1001A */  div        $zero, $t5, $at
    /* 705E8 8006F9E8 00004010 */  mfhi       $t0
    /* 705EC 8006F9EC ADE80004 */  sw         $t0, 0x4($t7)
    /* 705F0 8006F9F0 00000000 */  nop
    /* 705F4 8006F9F4 27AE0060 */  addiu      $t6, $sp, 0x60
    /* 705F8 8006F9F8 ADC00008 */  sw         $zero, 0x8($t6)
    /* 705FC 8006F9FC 27B80060 */  addiu      $t8, $sp, 0x60
    /* 70600 8006FA00 AF00000C */  sw         $zero, 0xC($t8)
    /* 70604 8006FA04 8FB90058 */  lw         $t9, 0x58($sp)
    /* 70608 8006FA08 AF200000 */  sw         $zero, 0x0($t9)
    /* 7060C 8006FA0C 240A0002 */  addiu      $t2, $zero, 0x2
    /* 70610 8006FA10 AFAA0044 */  sw         $t2, 0x44($sp)
  .L8006FA14:
    /* 70614 8006FA14 8FA9004C */  lw         $t1, 0x4C($sp)
    /* 70618 8006FA18 11200019 */  beqz       $t1, .L8006FA80
    /* 7061C 8006FA1C 00000000 */   nop
    /* 70620 8006FA20 8FAB0050 */  lw         $t3, 0x50($sp)
    /* 70624 8006FA24 24010002 */  addiu      $at, $zero, 0x2
    /* 70628 8006FA28 15610015 */  bne        $t3, $at, .L8006FA80
    /* 7062C 8006FA2C 00000000 */   nop
    /* 70630 8006FA30 8FAC0048 */  lw         $t4, 0x48($sp)
    /* 70634 8006FA34 8FA80044 */  lw         $t0, 0x44($sp)
    /* 70638 8006FA38 8FB80054 */  lw         $t8, 0x54($sp)
    /* 7063C 8006FA3C 000C68C0 */  sll        $t5, $t4, 3
    /* 70640 8006FA40 00087880 */  sll        $t7, $t0, 2
    /* 70644 8006FA44 01AC6821 */  addu       $t5, $t5, $t4
    /* 70648 8006FA48 01E87823 */  subu       $t7, $t7, $t0
    /* 7064C 8006FA4C 000F7900 */  sll        $t7, $t7, 4
    /* 70650 8006FA50 000D6900 */  sll        $t5, $t5, 4
    /* 70654 8006FA54 01AF7021 */  addu       $t6, $t5, $t7
    /* 70658 8006FA58 0018C900 */  sll        $t9, $t8, 4
    /* 7065C 8006FA5C 01D95021 */  addu       $t2, $t6, $t9
    /* 70660 8006FA60 25490010 */  addiu      $t1, $t2, 0x10
    /* 70664 8006FA64 27AB0070 */  addiu      $t3, $sp, 0x70
    /* 70668 8006FA68 012B2021 */  addu       $a0, $t1, $t3
    /* 7066C 8006FA6C 27A50028 */  addiu      $a1, $sp, 0x28
    /* 70670 8006FA70 0C01F140 */  jal        bcopy
    /* 70674 8006FA74 24060010 */   addiu     $a2, $zero, 0x10
    /* 70678 8006FA78 1000000F */  b          .L8006FAB8
    /* 7067C 8006FA7C 00000000 */   nop
  .L8006FA80:
    /* 70680 8006FA80 8FAC0048 */  lw         $t4, 0x48($sp)
    /* 70684 8006FA84 8FAD0044 */  lw         $t5, 0x44($sp)
    /* 70688 8006FA88 27AE0070 */  addiu      $t6, $sp, 0x70
    /* 7068C 8006FA8C 000C40C0 */  sll        $t0, $t4, 3
    /* 70690 8006FA90 000D7880 */  sll        $t7, $t5, 2
    /* 70694 8006FA94 010C4021 */  addu       $t0, $t0, $t4
    /* 70698 8006FA98 01ED7823 */  subu       $t7, $t7, $t5
    /* 7069C 8006FA9C 000F7900 */  sll        $t7, $t7, 4
    /* 706A0 8006FAA0 00084100 */  sll        $t0, $t0, 4
    /* 706A4 8006FAA4 010FC021 */  addu       $t8, $t0, $t7
    /* 706A8 8006FAA8 030E2021 */  addu       $a0, $t8, $t6
    /* 706AC 8006FAAC 27A50028 */  addiu      $a1, $sp, 0x28
    /* 706B0 8006FAB0 0C01F140 */  jal        bcopy
    /* 706B4 8006FAB4 24060010 */   addiu     $a2, $zero, 0x10
  .L8006FAB8:
    /* 706B8 8006FAB8 AFA00024 */  sw         $zero, 0x24($sp)
    /* 706BC 8006FABC 8FB9004C */  lw         $t9, 0x4C($sp)
    /* 706C0 8006FAC0 13200007 */  beqz       $t9, .L8006FAE0
    /* 706C4 8006FAC4 00000000 */   nop
    /* 706C8 8006FAC8 13200051 */  beqz       $t9, .L8006FC10
    /* 706CC 8006FACC 00000000 */   nop
    /* 706D0 8006FAD0 8FAA0050 */  lw         $t2, 0x50($sp)
    /* 706D4 8006FAD4 24010002 */  addiu      $at, $zero, 0x2
    /* 706D8 8006FAD8 1141004D */  beq        $t2, $at, .L8006FC10
    /* 706DC 8006FADC 00000000 */   nop
  .L8006FAE0:
    /* 706E0 8006FAE0 AFA00040 */  sw         $zero, 0x40($sp)
  .L8006FAE4:
    /* 706E4 8006FAE4 8FA90040 */  lw         $t1, 0x40($sp)
    /* 706E8 8006FAE8 00095880 */  sll        $t3, $t1, 2
    /* 706EC 8006FAEC 03AB6021 */  addu       $t4, $sp, $t3
    /* 706F0 8006FAF0 8D8C0060 */  lw         $t4, 0x60($t4)
    /* 706F4 8006FAF4 AFAC0020 */  sw         $t4, 0x20($sp)
    /* 706F8 8006FAF8 8FAD0020 */  lw         $t5, 0x20($sp)
    /* 706FC 8006FAFC 24080001 */  addiu      $t0, $zero, 0x1
    /* 70700 8006FB00 01A87804 */  sllv       $t7, $t0, $t5
    /* 70704 8006FB04 25F8FFFF */  addiu      $t8, $t7, -0x1
    /* 70708 8006FB08 AFB8001C */  sw         $t8, 0x1C($sp)
    /* 7070C 8006FB0C 8FAE0040 */  lw         $t6, 0x40($sp)
    /* 70710 8006FB10 AFA0003C */  sw         $zero, 0x3C($sp)
    /* 70714 8006FB14 000EC880 */  sll        $t9, $t6, 2
    /* 70718 8006FB18 03B95021 */  addu       $t2, $sp, $t9
    /* 7071C 8006FB1C 8D4A0028 */  lw         $t2, 0x28($t2)
    /* 70720 8006FB20 19400034 */  blez       $t2, .L8006FBF4
    /* 70724 8006FB24 00000000 */   nop
  .L8006FB28:
    /* 70728 8006FB28 8FA90020 */  lw         $t1, 0x20($sp)
    /* 7072C 8006FB2C 11200011 */  beqz       $t1, .L8006FB74
    /* 70730 8006FB30 00000000 */   nop
    /* 70734 8006FB34 8FAB0190 */  lw         $t3, 0x190($sp)
    /* 70738 8006FB38 01203025 */  or         $a2, $t1, $zero
    /* 7073C 8006FB3C 2564001C */  addiu      $a0, $t3, 0x1C
    /* 70740 8006FB40 0C01DF3B */  jal        func_80077CEC
    /* 70744 8006FB44 25652020 */   addiu     $a1, $t3, 0x2020
    /* 70748 8006FB48 8FA80198 */  lw         $t0, 0x198($sp)
    /* 7074C 8006FB4C 8FAC0190 */  lw         $t4, 0x190($sp)
    /* 70750 8006FB50 8FB80024 */  lw         $t8, 0x24($sp)
    /* 70754 8006FB54 00086940 */  sll        $t5, $t0, 5
    /* 70758 8006FB58 01A86823 */  subu       $t5, $t5, $t0
    /* 7075C 8006FB5C 000D68C0 */  sll        $t5, $t5, 3
    /* 70760 8006FB60 018D7821 */  addu       $t7, $t4, $t5
    /* 70764 8006FB64 00187080 */  sll        $t6, $t8, 2
    /* 70768 8006FB68 01EEC821 */  addu       $t9, $t7, $t6
    /* 7076C 8006FB6C 1000000B */  b          .L8006FB9C
    /* 70770 8006FB70 AF223D08 */   sw        $v0, 0x3D08($t9)
  .L8006FB74:
    /* 70774 8006FB74 8FAB0198 */  lw         $t3, 0x198($sp)
    /* 70778 8006FB78 8FAA0190 */  lw         $t2, 0x190($sp)
    /* 7077C 8006FB7C 8FAC0024 */  lw         $t4, 0x24($sp)
    /* 70780 8006FB80 000B4940 */  sll        $t1, $t3, 5
    /* 70784 8006FB84 012B4823 */  subu       $t1, $t1, $t3
    /* 70788 8006FB88 000948C0 */  sll        $t1, $t1, 3
    /* 7078C 8006FB8C 01494021 */  addu       $t0, $t2, $t1
    /* 70790 8006FB90 000C6880 */  sll        $t5, $t4, 2
    /* 70794 8006FB94 010DC021 */  addu       $t8, $t0, $t5
    /* 70798 8006FB98 AF003D08 */  sw         $zero, 0x3D08($t8)
  .L8006FB9C:
    /* 7079C 8006FB9C 8FAF0198 */  lw         $t7, 0x198($sp)
    /* 707A0 8006FBA0 11E00007 */  beqz       $t7, .L8006FBC0
    /* 707A4 8006FBA4 00000000 */   nop
    /* 707A8 8006FBA8 8FAB0024 */  lw         $t3, 0x24($sp)
    /* 707AC 8006FBAC 8FB90190 */  lw         $t9, 0x190($sp)
    /* 707B0 8006FBB0 8FAE001C */  lw         $t6, 0x1C($sp)
    /* 707B4 8006FBB4 000B5080 */  sll        $t2, $t3, 2
    /* 707B8 8006FBB8 032A4821 */  addu       $t1, $t9, $t2
    /* 707BC 8006FBBC AD2E3EFC */  sw         $t6, 0x3EFC($t1)
  .L8006FBC0:
    /* 707C0 8006FBC0 8FAC0024 */  lw         $t4, 0x24($sp)
    /* 707C4 8006FBC4 25880001 */  addiu      $t0, $t4, 0x1
    /* 707C8 8006FBC8 AFA80024 */  sw         $t0, 0x24($sp)
    /* 707CC 8006FBCC 8FAD003C */  lw         $t5, 0x3C($sp)
    /* 707D0 8006FBD0 8FAF0040 */  lw         $t7, 0x40($sp)
    /* 707D4 8006FBD4 25B80001 */  addiu      $t8, $t5, 0x1
    /* 707D8 8006FBD8 000F5880 */  sll        $t3, $t7, 2
    /* 707DC 8006FBDC 03ABC821 */  addu       $t9, $sp, $t3
    /* 707E0 8006FBE0 AFB8003C */  sw         $t8, 0x3C($sp)
    /* 707E4 8006FBE4 8F390028 */  lw         $t9, 0x28($t9)
    /* 707E8 8006FBE8 0319082A */  slt        $at, $t8, $t9
    /* 707EC 8006FBEC 1420FFCE */  bnez       $at, .L8006FB28
    /* 707F0 8006FBF0 00000000 */   nop
  .L8006FBF4:
    /* 707F4 8006FBF4 8FAA0040 */  lw         $t2, 0x40($sp)
    /* 707F8 8006FBF8 254E0001 */  addiu      $t6, $t2, 0x1
    /* 707FC 8006FBFC 29C10004 */  slti       $at, $t6, 0x4
    /* 70800 8006FC00 1420FFB8 */  bnez       $at, .L8006FAE4
    /* 70804 8006FC04 AFAE0040 */   sw        $t6, 0x40($sp)
    /* 70808 8006FC08 1000014F */  b          .L80070148
    /* 7080C 8006FC0C 00000000 */   nop
  .L8006FC10:
    /* 70810 8006FC10 8FA90050 */  lw         $t1, 0x50($sp)
    /* 70814 8006FC14 24010002 */  addiu      $at, $zero, 0x2
    /* 70818 8006FC18 1521014B */  bne        $t1, $at, .L80070148
    /* 7081C 8006FC1C 00000000 */   nop
    /* 70820 8006FC20 8FAC0054 */  lw         $t4, 0x54($sp)
    /* 70824 8006FC24 15800087 */  bnez       $t4, .L8006FE44
    /* 70828 8006FC28 00000000 */   nop
    /* 7082C 8006FC2C AFA00040 */  sw         $zero, 0x40($sp)
  .L8006FC30:
    /* 70830 8006FC30 8FA80040 */  lw         $t0, 0x40($sp)
    /* 70834 8006FC34 00086880 */  sll        $t5, $t0, 2
    /* 70838 8006FC38 03AD7821 */  addu       $t7, $sp, $t5
    /* 7083C 8006FC3C 8DEF0060 */  lw         $t7, 0x60($t7)
    /* 70840 8006FC40 AFAF0020 */  sw         $t7, 0x20($sp)
    /* 70844 8006FC44 8FAB0020 */  lw         $t3, 0x20($sp)
    /* 70848 8006FC48 24180001 */  addiu      $t8, $zero, 0x1
    /* 7084C 8006FC4C 0178C804 */  sllv       $t9, $t8, $t3
    /* 70850 8006FC50 272AFFFF */  addiu      $t2, $t9, -0x1
    /* 70854 8006FC54 AFAA001C */  sw         $t2, 0x1C($sp)
    /* 70858 8006FC58 8FAE0040 */  lw         $t6, 0x40($sp)
    /* 7085C 8006FC5C AFA0003C */  sw         $zero, 0x3C($sp)
    /* 70860 8006FC60 000E4880 */  sll        $t1, $t6, 2
    /* 70864 8006FC64 03A96021 */  addu       $t4, $sp, $t1
    /* 70868 8006FC68 8D8C0028 */  lw         $t4, 0x28($t4)
    /* 7086C 8006FC6C 1980006E */  blez       $t4, .L8006FE28
    /* 70870 8006FC70 00000000 */   nop
  .L8006FC74:
    /* 70874 8006FC74 8FA80020 */  lw         $t0, 0x20($sp)
    /* 70878 8006FC78 11000011 */  beqz       $t0, .L8006FCC0
    /* 7087C 8006FC7C 00000000 */   nop
    /* 70880 8006FC80 8FAD0190 */  lw         $t5, 0x190($sp)
    /* 70884 8006FC84 01003025 */  or         $a2, $t0, $zero
    /* 70888 8006FC88 25A4001C */  addiu      $a0, $t5, 0x1C
    /* 7088C 8006FC8C 0C01DF3B */  jal        func_80077CEC
    /* 70890 8006FC90 25A52020 */   addiu     $a1, $t5, 0x2020
    /* 70894 8006FC94 8FB80198 */  lw         $t8, 0x198($sp)
    /* 70898 8006FC98 8FAF0190 */  lw         $t7, 0x190($sp)
    /* 7089C 8006FC9C 8FAA0024 */  lw         $t2, 0x24($sp)
    /* 708A0 8006FCA0 00185940 */  sll        $t3, $t8, 5
    /* 708A4 8006FCA4 01785823 */  subu       $t3, $t3, $t8
    /* 708A8 8006FCA8 000B58C0 */  sll        $t3, $t3, 3
    /* 708AC 8006FCAC 01EBC821 */  addu       $t9, $t7, $t3
    /* 708B0 8006FCB0 000A7080 */  sll        $t6, $t2, 2
    /* 708B4 8006FCB4 032E4821 */  addu       $t1, $t9, $t6
    /* 708B8 8006FCB8 1000000B */  b          .L8006FCE8
    /* 708BC 8006FCBC AD223D64 */   sw        $v0, 0x3D64($t1)
  .L8006FCC0:
    /* 708C0 8006FCC0 8FAD0198 */  lw         $t5, 0x198($sp)
    /* 708C4 8006FCC4 8FAC0190 */  lw         $t4, 0x190($sp)
    /* 708C8 8006FCC8 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 708CC 8006FCCC 000D4140 */  sll        $t0, $t5, 5
    /* 708D0 8006FCD0 010D4023 */  subu       $t0, $t0, $t5
    /* 708D4 8006FCD4 000840C0 */  sll        $t0, $t0, 3
    /* 708D8 8006FCD8 0188C021 */  addu       $t8, $t4, $t0
    /* 708DC 8006FCDC 000F5880 */  sll        $t3, $t7, 2
    /* 708E0 8006FCE0 030B5021 */  addu       $t2, $t8, $t3
    /* 708E4 8006FCE4 AD403D64 */  sw         $zero, 0x3D64($t2)
  .L8006FCE8:
    /* 708E8 8006FCE8 8FB90020 */  lw         $t9, 0x20($sp)
    /* 708EC 8006FCEC 13200011 */  beqz       $t9, .L8006FD34
    /* 708F0 8006FCF0 00000000 */   nop
    /* 708F4 8006FCF4 8FAE0190 */  lw         $t6, 0x190($sp)
    /* 708F8 8006FCF8 03203025 */  or         $a2, $t9, $zero
    /* 708FC 8006FCFC 25C4001C */  addiu      $a0, $t6, 0x1C
    /* 70900 8006FD00 0C01DF3B */  jal        func_80077CEC
    /* 70904 8006FD04 25C52020 */   addiu     $a1, $t6, 0x2020
    /* 70908 8006FD08 8FAD0198 */  lw         $t5, 0x198($sp)
    /* 7090C 8006FD0C 8FA90190 */  lw         $t1, 0x190($sp)
    /* 70910 8006FD10 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 70914 8006FD14 000D6140 */  sll        $t4, $t5, 5
    /* 70918 8006FD18 018D6023 */  subu       $t4, $t4, $t5
    /* 7091C 8006FD1C 000C60C0 */  sll        $t4, $t4, 3
    /* 70920 8006FD20 012C4021 */  addu       $t0, $t1, $t4
    /* 70924 8006FD24 000FC080 */  sll        $t8, $t7, 2
    /* 70928 8006FD28 01185821 */  addu       $t3, $t0, $t8
    /* 7092C 8006FD2C 1000000B */  b          .L8006FD5C
    /* 70930 8006FD30 AD623D98 */   sw        $v0, 0x3D98($t3)
  .L8006FD34:
    /* 70934 8006FD34 8FAE0198 */  lw         $t6, 0x198($sp)
    /* 70938 8006FD38 8FAA0190 */  lw         $t2, 0x190($sp)
    /* 7093C 8006FD3C 8FA90024 */  lw         $t1, 0x24($sp)
    /* 70940 8006FD40 000EC940 */  sll        $t9, $t6, 5
    /* 70944 8006FD44 032EC823 */  subu       $t9, $t9, $t6
    /* 70948 8006FD48 0019C8C0 */  sll        $t9, $t9, 3
    /* 7094C 8006FD4C 01596821 */  addu       $t5, $t2, $t9
    /* 70950 8006FD50 00096080 */  sll        $t4, $t1, 2
    /* 70954 8006FD54 01AC7821 */  addu       $t7, $t5, $t4
    /* 70958 8006FD58 ADE03D98 */  sw         $zero, 0x3D98($t7)
  .L8006FD5C:
    /* 7095C 8006FD5C 8FA80020 */  lw         $t0, 0x20($sp)
    /* 70960 8006FD60 11000011 */  beqz       $t0, .L8006FDA8
    /* 70964 8006FD64 00000000 */   nop
    /* 70968 8006FD68 8FB80190 */  lw         $t8, 0x190($sp)
    /* 7096C 8006FD6C 01003025 */  or         $a2, $t0, $zero
    /* 70970 8006FD70 2704001C */  addiu      $a0, $t8, 0x1C
    /* 70974 8006FD74 0C01DF3B */  jal        func_80077CEC
    /* 70978 8006FD78 27052020 */   addiu     $a1, $t8, 0x2020
    /* 7097C 8006FD7C 8FAE0198 */  lw         $t6, 0x198($sp)
    /* 70980 8006FD80 8FAB0190 */  lw         $t3, 0x190($sp)
    /* 70984 8006FD84 8FA90024 */  lw         $t1, 0x24($sp)
    /* 70988 8006FD88 000E5140 */  sll        $t2, $t6, 5
    /* 7098C 8006FD8C 014E5023 */  subu       $t2, $t2, $t6
    /* 70990 8006FD90 000A50C0 */  sll        $t2, $t2, 3
    /* 70994 8006FD94 016AC821 */  addu       $t9, $t3, $t2
    /* 70998 8006FD98 00096880 */  sll        $t5, $t1, 2
    /* 7099C 8006FD9C 032D6021 */  addu       $t4, $t9, $t5
    /* 709A0 8006FDA0 1000000B */  b          .L8006FDD0
    /* 709A4 8006FDA4 AD823DCC */   sw        $v0, 0x3DCC($t4)
  .L8006FDA8:
    /* 709A8 8006FDA8 8FB80198 */  lw         $t8, 0x198($sp)
    /* 709AC 8006FDAC 8FAF0190 */  lw         $t7, 0x190($sp)
    /* 709B0 8006FDB0 8FAB0024 */  lw         $t3, 0x24($sp)
    /* 709B4 8006FDB4 00184140 */  sll        $t0, $t8, 5
    /* 709B8 8006FDB8 01184023 */  subu       $t0, $t0, $t8
    /* 709BC 8006FDBC 000840C0 */  sll        $t0, $t0, 3
    /* 709C0 8006FDC0 01E87021 */  addu       $t6, $t7, $t0
    /* 709C4 8006FDC4 000B5080 */  sll        $t2, $t3, 2
    /* 709C8 8006FDC8 01CA4821 */  addu       $t1, $t6, $t2
    /* 709CC 8006FDCC AD203DCC */  sw         $zero, 0x3DCC($t1)
  .L8006FDD0:
    /* 709D0 8006FDD0 8FB90198 */  lw         $t9, 0x198($sp)
    /* 709D4 8006FDD4 13200007 */  beqz       $t9, .L8006FDF4
    /* 709D8 8006FDD8 00000000 */   nop
    /* 709DC 8006FDDC 8FB80024 */  lw         $t8, 0x24($sp)
    /* 709E0 8006FDE0 8FAC0190 */  lw         $t4, 0x190($sp)
    /* 709E4 8006FDE4 8FAD001C */  lw         $t5, 0x1C($sp)
    /* 709E8 8006FDE8 00187880 */  sll        $t7, $t8, 2
    /* 709EC 8006FDEC 018F4021 */  addu       $t0, $t4, $t7
    /* 709F0 8006FDF0 AD0D3F14 */  sw         $t5, 0x3F14($t0)
  .L8006FDF4:
    /* 709F4 8006FDF4 8FAB0024 */  lw         $t3, 0x24($sp)
    /* 709F8 8006FDF8 256E0001 */  addiu      $t6, $t3, 0x1
    /* 709FC 8006FDFC AFAE0024 */  sw         $t6, 0x24($sp)
    /* 70A00 8006FE00 8FAA003C */  lw         $t2, 0x3C($sp)
    /* 70A04 8006FE04 8FB90040 */  lw         $t9, 0x40($sp)
    /* 70A08 8006FE08 25490003 */  addiu      $t1, $t2, 0x3
    /* 70A0C 8006FE0C 0019C080 */  sll        $t8, $t9, 2
    /* 70A10 8006FE10 03B86021 */  addu       $t4, $sp, $t8
    /* 70A14 8006FE14 AFA9003C */  sw         $t1, 0x3C($sp)
    /* 70A18 8006FE18 8D8C0028 */  lw         $t4, 0x28($t4)
    /* 70A1C 8006FE1C 012C082A */  slt        $at, $t1, $t4
    /* 70A20 8006FE20 1420FF94 */  bnez       $at, .L8006FC74
    /* 70A24 8006FE24 00000000 */   nop
  .L8006FE28:
    /* 70A28 8006FE28 8FAF0040 */  lw         $t7, 0x40($sp)
    /* 70A2C 8006FE2C 25ED0001 */  addiu      $t5, $t7, 0x1
    /* 70A30 8006FE30 29A10004 */  slti       $at, $t5, 0x4
    /* 70A34 8006FE34 1420FF7E */  bnez       $at, .L8006FC30
    /* 70A38 8006FE38 AFAD0040 */   sw        $t5, 0x40($sp)
    /* 70A3C 8006FE3C 100000C2 */  b          .L80070148
    /* 70A40 8006FE40 00000000 */   nop
  .L8006FE44:
    /* 70A44 8006FE44 27A80060 */  addiu      $t0, $sp, 0x60
    /* 70A48 8006FE48 8D0B0000 */  lw         $t3, 0x0($t0)
    /* 70A4C 8006FE4C AFAB0020 */  sw         $t3, 0x20($sp)
    /* 70A50 8006FE50 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 70A54 8006FE54 240A0001 */  addiu      $t2, $zero, 0x1
    /* 70A58 8006FE58 01CAC804 */  sllv       $t9, $t2, $t6
    /* 70A5C 8006FE5C 2738FFFF */  addiu      $t8, $t9, -0x1
    /* 70A60 8006FE60 AFB8001C */  sw         $t8, 0x1C($sp)
    /* 70A64 8006FE64 AFA0003C */  sw         $zero, 0x3C($sp)
  .L8006FE68:
    /* 70A68 8006FE68 8FA90020 */  lw         $t1, 0x20($sp)
    /* 70A6C 8006FE6C 11200011 */  beqz       $t1, .L8006FEB4
    /* 70A70 8006FE70 00000000 */   nop
    /* 70A74 8006FE74 8FAC0190 */  lw         $t4, 0x190($sp)
    /* 70A78 8006FE78 01203025 */  or         $a2, $t1, $zero
    /* 70A7C 8006FE7C 2584001C */  addiu      $a0, $t4, 0x1C
    /* 70A80 8006FE80 0C01DF3B */  jal        func_80077CEC
    /* 70A84 8006FE84 25852020 */   addiu     $a1, $t4, 0x2020
    /* 70A88 8006FE88 8FAD0198 */  lw         $t5, 0x198($sp)
    /* 70A8C 8006FE8C 8FAF0190 */  lw         $t7, 0x190($sp)
    /* 70A90 8006FE90 8FAA0024 */  lw         $t2, 0x24($sp)
    /* 70A94 8006FE94 000D4140 */  sll        $t0, $t5, 5
    /* 70A98 8006FE98 010D4023 */  subu       $t0, $t0, $t5
    /* 70A9C 8006FE9C 000840C0 */  sll        $t0, $t0, 3
    /* 70AA0 8006FEA0 01E85821 */  addu       $t3, $t7, $t0
    /* 70AA4 8006FEA4 000A7080 */  sll        $t6, $t2, 2
    /* 70AA8 8006FEA8 016EC821 */  addu       $t9, $t3, $t6
    /* 70AAC 8006FEAC 1000000B */  b          .L8006FEDC
    /* 70AB0 8006FEB0 AF223D08 */   sw        $v0, 0x3D08($t9)
  .L8006FEB4:
    /* 70AB4 8006FEB4 8FAC0198 */  lw         $t4, 0x198($sp)
    /* 70AB8 8006FEB8 8FB80190 */  lw         $t8, 0x190($sp)
    /* 70ABC 8006FEBC 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 70AC0 8006FEC0 000C4940 */  sll        $t1, $t4, 5
    /* 70AC4 8006FEC4 012C4823 */  subu       $t1, $t1, $t4
    /* 70AC8 8006FEC8 000948C0 */  sll        $t1, $t1, 3
    /* 70ACC 8006FECC 03096821 */  addu       $t5, $t8, $t1
    /* 70AD0 8006FED0 000F4080 */  sll        $t0, $t7, 2
    /* 70AD4 8006FED4 01A85021 */  addu       $t2, $t5, $t0
    /* 70AD8 8006FED8 AD403D08 */  sw         $zero, 0x3D08($t2)
  .L8006FEDC:
    /* 70ADC 8006FEDC 8FAB0198 */  lw         $t3, 0x198($sp)
    /* 70AE0 8006FEE0 11600007 */  beqz       $t3, .L8006FF00
    /* 70AE4 8006FEE4 00000000 */   nop
    /* 70AE8 8006FEE8 8FAC0024 */  lw         $t4, 0x24($sp)
    /* 70AEC 8006FEEC 8FB90190 */  lw         $t9, 0x190($sp)
    /* 70AF0 8006FEF0 8FAE001C */  lw         $t6, 0x1C($sp)
    /* 70AF4 8006FEF4 000CC080 */  sll        $t8, $t4, 2
    /* 70AF8 8006FEF8 03384821 */  addu       $t1, $t9, $t8
    /* 70AFC 8006FEFC AD2E3EFC */  sw         $t6, 0x3EFC($t1)
  .L8006FF00:
    /* 70B00 8006FF00 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 70B04 8006FF04 25ED0001 */  addiu      $t5, $t7, 0x1
    /* 70B08 8006FF08 AFAD0024 */  sw         $t5, 0x24($sp)
    /* 70B0C 8006FF0C 8FA8003C */  lw         $t0, 0x3C($sp)
    /* 70B10 8006FF10 250A0001 */  addiu      $t2, $t0, 0x1
    /* 70B14 8006FF14 29410006 */  slti       $at, $t2, 0x6
    /* 70B18 8006FF18 1420FFD3 */  bnez       $at, .L8006FE68
    /* 70B1C 8006FF1C AFAA003C */   sw        $t2, 0x3C($sp)
    /* 70B20 8006FF20 27AB0028 */  addiu      $t3, $sp, 0x28
    /* 70B24 8006FF24 8D6C0000 */  lw         $t4, 0x0($t3)
    /* 70B28 8006FF28 2599FFFA */  addiu      $t9, $t4, -0x6
    /* 70B2C 8006FF2C AD790000 */  sw         $t9, 0x0($t3)
    /* 70B30 8006FF30 24180003 */  addiu      $t8, $zero, 0x3
    /* 70B34 8006FF34 AFB80024 */  sw         $t8, 0x24($sp)
    /* 70B38 8006FF38 AFA00040 */  sw         $zero, 0x40($sp)
  .L8006FF3C:
    /* 70B3C 8006FF3C 8FAE0040 */  lw         $t6, 0x40($sp)
    /* 70B40 8006FF40 000E4880 */  sll        $t1, $t6, 2
    /* 70B44 8006FF44 03A97821 */  addu       $t7, $sp, $t1
    /* 70B48 8006FF48 8DEF0060 */  lw         $t7, 0x60($t7)
    /* 70B4C 8006FF4C AFAF0020 */  sw         $t7, 0x20($sp)
    /* 70B50 8006FF50 8FAD0020 */  lw         $t5, 0x20($sp)
    /* 70B54 8006FF54 24080001 */  addiu      $t0, $zero, 0x1
    /* 70B58 8006FF58 01A85004 */  sllv       $t2, $t0, $t5
    /* 70B5C 8006FF5C 254CFFFF */  addiu      $t4, $t2, -0x1
    /* 70B60 8006FF60 AFAC001C */  sw         $t4, 0x1C($sp)
    /* 70B64 8006FF64 8FB90040 */  lw         $t9, 0x40($sp)
    /* 70B68 8006FF68 AFA0003C */  sw         $zero, 0x3C($sp)
    /* 70B6C 8006FF6C 00195880 */  sll        $t3, $t9, 2
    /* 70B70 8006FF70 03ABC021 */  addu       $t8, $sp, $t3
    /* 70B74 8006FF74 8F180028 */  lw         $t8, 0x28($t8)
    /* 70B78 8006FF78 1B00006E */  blez       $t8, .L80070134
    /* 70B7C 8006FF7C 00000000 */   nop
  .L8006FF80:
    /* 70B80 8006FF80 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 70B84 8006FF84 11C00011 */  beqz       $t6, .L8006FFCC
    /* 70B88 8006FF88 00000000 */   nop
    /* 70B8C 8006FF8C 8FA90190 */  lw         $t1, 0x190($sp)
    /* 70B90 8006FF90 01C03025 */  or         $a2, $t6, $zero
    /* 70B94 8006FF94 2524001C */  addiu      $a0, $t1, 0x1C
    /* 70B98 8006FF98 0C01DF3B */  jal        func_80077CEC
    /* 70B9C 8006FF9C 25252020 */   addiu     $a1, $t1, 0x2020
    /* 70BA0 8006FFA0 8FA80198 */  lw         $t0, 0x198($sp)
    /* 70BA4 8006FFA4 8FAF0190 */  lw         $t7, 0x190($sp)
    /* 70BA8 8006FFA8 8FAC0024 */  lw         $t4, 0x24($sp)
    /* 70BAC 8006FFAC 00086940 */  sll        $t5, $t0, 5
    /* 70BB0 8006FFB0 01A86823 */  subu       $t5, $t5, $t0
    /* 70BB4 8006FFB4 000D68C0 */  sll        $t5, $t5, 3
    /* 70BB8 8006FFB8 01ED5021 */  addu       $t2, $t7, $t5
    /* 70BBC 8006FFBC 000CC880 */  sll        $t9, $t4, 2
    /* 70BC0 8006FFC0 01595821 */  addu       $t3, $t2, $t9
    /* 70BC4 8006FFC4 1000000B */  b          .L8006FFF4
    /* 70BC8 8006FFC8 AD623D64 */   sw        $v0, 0x3D64($t3)
  .L8006FFCC:
    /* 70BCC 8006FFCC 8FA90198 */  lw         $t1, 0x198($sp)
    /* 70BD0 8006FFD0 8FB80190 */  lw         $t8, 0x190($sp)
    /* 70BD4 8006FFD4 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 70BD8 8006FFD8 00097140 */  sll        $t6, $t1, 5
    /* 70BDC 8006FFDC 01C97023 */  subu       $t6, $t6, $t1
    /* 70BE0 8006FFE0 000E70C0 */  sll        $t6, $t6, 3
    /* 70BE4 8006FFE4 030E4021 */  addu       $t0, $t8, $t6
    /* 70BE8 8006FFE8 000F6880 */  sll        $t5, $t7, 2
    /* 70BEC 8006FFEC 010D6021 */  addu       $t4, $t0, $t5
    /* 70BF0 8006FFF0 AD803D64 */  sw         $zero, 0x3D64($t4)
  .L8006FFF4:
    /* 70BF4 8006FFF4 8FAA0020 */  lw         $t2, 0x20($sp)
    /* 70BF8 8006FFF8 11400011 */  beqz       $t2, .L80070040
    /* 70BFC 8006FFFC 00000000 */   nop
    /* 70C00 80070000 8FB90190 */  lw         $t9, 0x190($sp)
    /* 70C04 80070004 01403025 */  or         $a2, $t2, $zero
    /* 70C08 80070008 2724001C */  addiu      $a0, $t9, 0x1C
    /* 70C0C 8007000C 0C01DF3B */  jal        func_80077CEC
    /* 70C10 80070010 27252020 */   addiu     $a1, $t9, 0x2020
    /* 70C14 80070014 8FA90198 */  lw         $t1, 0x198($sp)
    /* 70C18 80070018 8FAB0190 */  lw         $t3, 0x190($sp)
    /* 70C1C 8007001C 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 70C20 80070020 0009C140 */  sll        $t8, $t1, 5
    /* 70C24 80070024 0309C023 */  subu       $t8, $t8, $t1
    /* 70C28 80070028 0018C0C0 */  sll        $t8, $t8, 3
    /* 70C2C 8007002C 01787021 */  addu       $t6, $t3, $t8
    /* 70C30 80070030 000F4080 */  sll        $t0, $t7, 2
    /* 70C34 80070034 01C86821 */  addu       $t5, $t6, $t0
    /* 70C38 80070038 1000000B */  b          .L80070068
    /* 70C3C 8007003C ADA23D98 */   sw        $v0, 0x3D98($t5)
  .L80070040:
    /* 70C40 80070040 8FB90198 */  lw         $t9, 0x198($sp)
    /* 70C44 80070044 8FAC0190 */  lw         $t4, 0x190($sp)
    /* 70C48 80070048 8FAB0024 */  lw         $t3, 0x24($sp)
    /* 70C4C 8007004C 00195140 */  sll        $t2, $t9, 5
    /* 70C50 80070050 01595023 */  subu       $t2, $t2, $t9
    /* 70C54 80070054 000A50C0 */  sll        $t2, $t2, 3
    /* 70C58 80070058 018A4821 */  addu       $t1, $t4, $t2
    /* 70C5C 8007005C 000BC080 */  sll        $t8, $t3, 2
    /* 70C60 80070060 01387821 */  addu       $t7, $t1, $t8
    /* 70C64 80070064 ADE03D98 */  sw         $zero, 0x3D98($t7)
  .L80070068:
    /* 70C68 80070068 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 70C6C 8007006C 11C00011 */  beqz       $t6, .L800700B4
    /* 70C70 80070070 00000000 */   nop
    /* 70C74 80070074 8FA80190 */  lw         $t0, 0x190($sp)
    /* 70C78 80070078 01C03025 */  or         $a2, $t6, $zero
    /* 70C7C 8007007C 2504001C */  addiu      $a0, $t0, 0x1C
    /* 70C80 80070080 0C01DF3B */  jal        func_80077CEC
    /* 70C84 80070084 25052020 */   addiu     $a1, $t0, 0x2020
    /* 70C88 80070088 8FB90198 */  lw         $t9, 0x198($sp)
    /* 70C8C 8007008C 8FAD0190 */  lw         $t5, 0x190($sp)
    /* 70C90 80070090 8FAB0024 */  lw         $t3, 0x24($sp)
    /* 70C94 80070094 00196140 */  sll        $t4, $t9, 5
    /* 70C98 80070098 01996023 */  subu       $t4, $t4, $t9
    /* 70C9C 8007009C 000C60C0 */  sll        $t4, $t4, 3
    /* 70CA0 800700A0 01AC5021 */  addu       $t2, $t5, $t4
    /* 70CA4 800700A4 000B4880 */  sll        $t1, $t3, 2
    /* 70CA8 800700A8 0149C021 */  addu       $t8, $t2, $t1
    /* 70CAC 800700AC 1000000B */  b          .L800700DC
    /* 70CB0 800700B0 AF023DCC */   sw        $v0, 0x3DCC($t8)
  .L800700B4:
    /* 70CB4 800700B4 8FA80198 */  lw         $t0, 0x198($sp)
    /* 70CB8 800700B8 8FAF0190 */  lw         $t7, 0x190($sp)
    /* 70CBC 800700BC 8FAD0024 */  lw         $t5, 0x24($sp)
    /* 70CC0 800700C0 00087140 */  sll        $t6, $t0, 5
    /* 70CC4 800700C4 01C87023 */  subu       $t6, $t6, $t0
    /* 70CC8 800700C8 000E70C0 */  sll        $t6, $t6, 3
    /* 70CCC 800700CC 01EEC821 */  addu       $t9, $t7, $t6
    /* 70CD0 800700D0 000D6080 */  sll        $t4, $t5, 2
    /* 70CD4 800700D4 032C5821 */  addu       $t3, $t9, $t4
    /* 70CD8 800700D8 AD603DCC */  sw         $zero, 0x3DCC($t3)
  .L800700DC:
    /* 70CDC 800700DC 8FAA0198 */  lw         $t2, 0x198($sp)
    /* 70CE0 800700E0 11400007 */  beqz       $t2, .L80070100
    /* 70CE4 800700E4 00000000 */   nop
    /* 70CE8 800700E8 8FA80024 */  lw         $t0, 0x24($sp)
    /* 70CEC 800700EC 8FB80190 */  lw         $t8, 0x190($sp)
    /* 70CF0 800700F0 8FA9001C */  lw         $t1, 0x1C($sp)
    /* 70CF4 800700F4 00087880 */  sll        $t7, $t0, 2
    /* 70CF8 800700F8 030F7021 */  addu       $t6, $t8, $t7
    /* 70CFC 800700FC ADC93F14 */  sw         $t1, 0x3F14($t6)
  .L80070100:
    /* 70D00 80070100 8FAD0024 */  lw         $t5, 0x24($sp)
    /* 70D04 80070104 25B90001 */  addiu      $t9, $t5, 0x1
    /* 70D08 80070108 AFB90024 */  sw         $t9, 0x24($sp)
    /* 70D0C 8007010C 8FAC003C */  lw         $t4, 0x3C($sp)
    /* 70D10 80070110 8FAA0040 */  lw         $t2, 0x40($sp)
    /* 70D14 80070114 258B0003 */  addiu      $t3, $t4, 0x3
    /* 70D18 80070118 000A4080 */  sll        $t0, $t2, 2
    /* 70D1C 8007011C 03A8C021 */  addu       $t8, $sp, $t0
    /* 70D20 80070120 AFAB003C */  sw         $t3, 0x3C($sp)
    /* 70D24 80070124 8F180028 */  lw         $t8, 0x28($t8)
    /* 70D28 80070128 0178082A */  slt        $at, $t3, $t8
    /* 70D2C 8007012C 1420FF94 */  bnez       $at, .L8006FF80
    /* 70D30 80070130 00000000 */   nop
  .L80070134:
    /* 70D34 80070134 8FAF0040 */  lw         $t7, 0x40($sp)
    /* 70D38 80070138 25E90001 */  addiu      $t1, $t7, 0x1
    /* 70D3C 8007013C 29210004 */  slti       $at, $t1, 0x4
    /* 70D40 80070140 1420FF7E */  bnez       $at, .L8006FF3C
    /* 70D44 80070144 AFA90040 */   sw        $t1, 0x40($sp)
  .L80070148:
    /* 70D48 80070148 10000003 */  b          .L80070158
    /* 70D4C 8007014C 24020001 */   addiu     $v0, $zero, 0x1
    /* 70D50 80070150 10000001 */  b          .L80070158
    /* 70D54 80070154 00000000 */   nop
  .L80070158:
    /* 70D58 80070158 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 70D5C 8007015C 27BD0190 */  addiu      $sp, $sp, 0x190
    /* 70D60 80070160 03E00008 */  jr         $ra
    /* 70D64 80070164 00000000 */   nop
endlabel mpegReadScaleFactorsLsf

/* Layer 3: scale factors and Huffman values of one channel. */
glabel mpegReadValues
    /* 70D68 80070168 27BDFF98 */  addiu      $sp, $sp, -0x68
    /* 70D6C 8007016C AFBF0024 */  sw         $ra, 0x24($sp)
    /* 70D70 80070170 AFA40068 */  sw         $a0, 0x68($sp)
    /* 70D74 80070174 AFA5006C */  sw         $a1, 0x6C($sp)
    /* 70D78 80070178 AFA60070 */  sw         $a2, 0x70($sp)
    /* 70D7C 8007017C 8FAE0068 */  lw         $t6, 0x68($sp)
    /* 70D80 80070180 8DCF2020 */  lw         $t7, 0x2020($t6)
    /* 70D84 80070184 AFAF0064 */  sw         $t7, 0x64($sp)
    /* 70D88 80070188 8FB80068 */  lw         $t8, 0x68($sp)
    /* 70D8C 8007018C 8F193BA4 */  lw         $t9, 0x3BA4($t8)
    /* 70D90 80070190 13200007 */  beqz       $t9, .L800701B0
    /* 70D94 80070194 00000000 */   nop
    /* 70D98 80070198 8FA40068 */  lw         $a0, 0x68($sp)
    /* 70D9C 8007019C 8FA5006C */  lw         $a1, 0x6C($sp)
    /* 70DA0 800701A0 0C01BB37 */  jal        mpegReadScaleFactors
    /* 70DA4 800701A4 8FA60070 */   lw        $a2, 0x70($sp)
    /* 70DA8 800701A8 10000005 */  b          .L800701C0
    /* 70DAC 800701AC 00000000 */   nop
  .L800701B0:
    /* 70DB0 800701B0 8FA40068 */  lw         $a0, 0x68($sp)
    /* 70DB4 800701B4 8FA5006C */  lw         $a1, 0x6C($sp)
    /* 70DB8 800701B8 0C01BD4C */  jal        mpegReadScaleFactorsLsf
    /* 70DBC 800701BC 8FA60070 */   lw        $a2, 0x70($sp)
  .L800701C0:
    /* 70DC0 800701C0 8FA9006C */  lw         $t1, 0x6C($sp)
    /* 70DC4 800701C4 8FA80068 */  lw         $t0, 0x68($sp)
    /* 70DC8 800701C8 8FAC0070 */  lw         $t4, 0x70($sp)
    /* 70DCC 800701CC 00095080 */  sll        $t2, $t1, 2
    /* 70DD0 800701D0 010A5821 */  addu       $t3, $t0, $t2
    /* 70DD4 800701D4 000C6880 */  sll        $t5, $t4, 2
    /* 70DD8 800701D8 016D7021 */  addu       $t6, $t3, $t5
    /* 70DDC 800701DC 8DCF3C80 */  lw         $t7, 0x3C80($t6)
    /* 70DE0 800701E0 000FC040 */  sll        $t8, $t7, 1
    /* 70DE4 800701E4 AFB80060 */  sw         $t8, 0x60($sp)
    /* 70DE8 800701E8 8FB90068 */  lw         $t9, 0x68($sp)
    /* 70DEC 800701EC 3C0D800A */  lui        $t5, %hi(D_8009FE10)
    /* 70DF0 800701F0 25ADFE10 */  addiu      $t5, $t5, %lo(D_8009FE10)
    /* 70DF4 800701F4 8F2A3BB4 */  lw         $t2, 0x3BB4($t9)
    /* 70DF8 800701F8 8F293BA4 */  lw         $t1, 0x3BA4($t9)
    /* 70DFC 800701FC 000A6080 */  sll        $t4, $t2, 2
    /* 70E00 80070200 018A6023 */  subu       $t4, $t4, $t2
    /* 70E04 80070204 000C6080 */  sll        $t4, $t4, 2
    /* 70E08 80070208 00094140 */  sll        $t0, $t1, 5
    /* 70E0C 8007020C 018A6023 */  subu       $t4, $t4, $t2
    /* 70E10 80070210 01094021 */  addu       $t0, $t0, $t1
    /* 70E14 80070214 00084080 */  sll        $t0, $t0, 2
    /* 70E18 80070218 000C6080 */  sll        $t4, $t4, 2
    /* 70E1C 8007021C 010C5821 */  addu       $t3, $t0, $t4
    /* 70E20 80070220 016D7021 */  addu       $t6, $t3, $t5
    /* 70E24 80070224 AFAE0050 */  sw         $t6, 0x50($sp)
    /* 70E28 80070228 8FAF0068 */  lw         $t7, 0x68($sp)
    /* 70E2C 8007022C 3C0C800A */  lui        $t4, %hi(D_8009FF18)
    /* 70E30 80070230 258CFF18 */  addiu      $t4, $t4, %lo(D_8009FF18)
    /* 70E34 80070234 8DF83BA4 */  lw         $t8, 0x3BA4($t7)
    /* 70E38 80070238 8DF93BB4 */  lw         $t9, 0x3BB4($t7)
    /* 70E3C 8007023C 00184880 */  sll        $t1, $t8, 2
    /* 70E40 80070240 00195080 */  sll        $t2, $t9, 2
    /* 70E44 80070244 01384821 */  addu       $t1, $t1, $t8
    /* 70E48 80070248 01595023 */  subu       $t2, $t2, $t9
    /* 70E4C 8007024C 000A5080 */  sll        $t2, $t2, 2
    /* 70E50 80070250 000948C0 */  sll        $t1, $t1, 3
    /* 70E54 80070254 01384823 */  subu       $t1, $t1, $t8
    /* 70E58 80070258 01595021 */  addu       $t2, $t2, $t9
    /* 70E5C 8007025C 012A4021 */  addu       $t0, $t1, $t2
    /* 70E60 80070260 010C5821 */  addu       $t3, $t0, $t4
    /* 70E64 80070264 AFAB004C */  sw         $t3, 0x4C($sp)
    /* 70E68 80070268 8FAE006C */  lw         $t6, 0x6C($sp)
    /* 70E6C 8007026C 8FAD0068 */  lw         $t5, 0x68($sp)
    /* 70E70 80070270 8FB90070 */  lw         $t9, 0x70($sp)
    /* 70E74 80070274 000EC080 */  sll        $t8, $t6, 2
    /* 70E78 80070278 01B87821 */  addu       $t7, $t5, $t8
    /* 70E7C 8007027C 00194880 */  sll        $t1, $t9, 2
    /* 70E80 80070280 01E95021 */  addu       $t2, $t7, $t1
    /* 70E84 80070284 8D483C98 */  lw         $t0, 0x3C98($t2)
    /* 70E88 80070288 1500003C */  bnez       $t0, .L8007037C
    /* 70E8C 8007028C 00000000 */   nop
    /* 70E90 80070290 8D4C3CA0 */  lw         $t4, 0x3CA0($t2)
    /* 70E94 80070294 15800039 */  bnez       $t4, .L8007037C
    /* 70E98 80070298 00000000 */   nop
    /* 70E9C 8007029C 8FAE006C */  lw         $t6, 0x6C($sp)
    /* 70EA0 800702A0 8FAB0068 */  lw         $t3, 0x68($sp)
    /* 70EA4 800702A4 8FB90070 */  lw         $t9, 0x70($sp)
    /* 70EA8 800702A8 000E6880 */  sll        $t5, $t6, 2
    /* 70EAC 800702AC 016DC021 */  addu       $t8, $t3, $t5
    /* 70EB0 800702B0 00197880 */  sll        $t7, $t9, 2
    /* 70EB4 800702B4 030F4821 */  addu       $t1, $t8, $t7
    /* 70EB8 800702B8 8D283CE0 */  lw         $t0, 0x3CE0($t1)
    /* 70EBC 800702BC 8FAC0050 */  lw         $t4, 0x50($sp)
    /* 70EC0 800702C0 27B90054 */  addiu      $t9, $sp, 0x54
    /* 70EC4 800702C4 00085040 */  sll        $t2, $t0, 1
    /* 70EC8 800702C8 018A7021 */  addu       $t6, $t4, $t2
    /* 70ECC 800702CC 85CB0000 */  lh         $t3, 0x0($t6)
    /* 70ED0 800702D0 256D0001 */  addiu      $t5, $t3, 0x1
    /* 70ED4 800702D4 AF2D0000 */  sw         $t5, 0x0($t9)
    /* 70ED8 800702D8 27B80054 */  addiu      $t8, $sp, 0x54
    /* 70EDC 800702DC 8F0F0000 */  lw         $t7, 0x0($t8)
    /* 70EE0 800702E0 8FA90060 */  lw         $t1, 0x60($sp)
    /* 70EE4 800702E4 012F082A */  slt        $at, $t1, $t7
    /* 70EE8 800702E8 10200008 */  beqz       $at, .L8007030C
    /* 70EEC 800702EC 00000000 */   nop
    /* 70EF0 800702F0 8FA80060 */  lw         $t0, 0x60($sp)
    /* 70EF4 800702F4 27AC0054 */  addiu      $t4, $sp, 0x54
    /* 70EF8 800702F8 27AA0054 */  addiu      $t2, $sp, 0x54
    /* 70EFC 800702FC AD880004 */  sw         $t0, 0x4($t4)
    /* 70F00 80070300 8D4E0004 */  lw         $t6, 0x4($t2)
    /* 70F04 80070304 1000001B */  b          .L80070374
    /* 70F08 80070308 AD4E0000 */   sw        $t6, 0x0($t2)
  .L8007030C:
    /* 70F0C 8007030C 8FAD006C */  lw         $t5, 0x6C($sp)
    /* 70F10 80070310 8FAB0068 */  lw         $t3, 0x68($sp)
    /* 70F14 80070314 8FAF0070 */  lw         $t7, 0x70($sp)
    /* 70F18 80070318 000DC880 */  sll        $t9, $t5, 2
    /* 70F1C 8007031C 0179C021 */  addu       $t8, $t3, $t9
    /* 70F20 80070320 000F4880 */  sll        $t1, $t7, 2
    /* 70F24 80070324 03094021 */  addu       $t0, $t8, $t1
    /* 70F28 80070328 8D0C3CE8 */  lw         $t4, 0x3CE8($t0)
    /* 70F2C 8007032C 8D0E3CE0 */  lw         $t6, 0x3CE0($t0)
    /* 70F30 80070330 8FAB0050 */  lw         $t3, 0x50($sp)
    /* 70F34 80070334 27A90054 */  addiu      $t1, $sp, 0x54
    /* 70F38 80070338 018E5021 */  addu       $t2, $t4, $t6
    /* 70F3C 8007033C 000A6840 */  sll        $t5, $t2, 1
    /* 70F40 80070340 016DC821 */  addu       $t9, $t3, $t5
    /* 70F44 80070344 872F0002 */  lh         $t7, 0x2($t9)
    /* 70F48 80070348 25F80001 */  addiu      $t8, $t7, 0x1
    /* 70F4C 8007034C AD380004 */  sw         $t8, 0x4($t1)
    /* 70F50 80070350 27A80054 */  addiu      $t0, $sp, 0x54
    /* 70F54 80070354 8D0C0004 */  lw         $t4, 0x4($t0)
    /* 70F58 80070358 8FAE0060 */  lw         $t6, 0x60($sp)
    /* 70F5C 8007035C 01CC082A */  slt        $at, $t6, $t4
    /* 70F60 80070360 10200004 */  beqz       $at, .L80070374
    /* 70F64 80070364 00000000 */   nop
    /* 70F68 80070368 8FAA0060 */  lw         $t2, 0x60($sp)
    /* 70F6C 8007036C 27AB0054 */  addiu      $t3, $sp, 0x54
    /* 70F70 80070370 AD6A0004 */  sw         $t2, 0x4($t3)
  .L80070374:
    /* 70F74 80070374 10000028 */  b          .L80070418
    /* 70F78 80070378 00000000 */   nop
  .L8007037C:
    /* 70F7C 8007037C 8FB9006C */  lw         $t9, 0x6C($sp)
    /* 70F80 80070380 8FAD0068 */  lw         $t5, 0x68($sp)
    /* 70F84 80070384 8FA90070 */  lw         $t1, 0x70($sp)
    /* 70F88 80070388 00197880 */  sll        $t7, $t9, 2
    /* 70F8C 8007038C 01AFC021 */  addu       $t8, $t5, $t7
    /* 70F90 80070390 00094080 */  sll        $t0, $t1, 2
    /* 70F94 80070394 03086021 */  addu       $t4, $t8, $t0
    /* 70F98 80070398 8D8E3CA0 */  lw         $t6, 0x3CA0($t4)
    /* 70F9C 8007039C 24010002 */  addiu      $at, $zero, 0x2
    /* 70FA0 800703A0 15C1000C */  bne        $t6, $at, .L800703D4
    /* 70FA4 800703A4 00000000 */   nop
    /* 70FA8 800703A8 8D8A3CA8 */  lw         $t2, 0x3CA8($t4)
    /* 70FAC 800703AC 15400009 */  bnez       $t2, .L800703D4
    /* 70FB0 800703B0 00000000 */   nop
    /* 70FB4 800703B4 8FAB004C */  lw         $t3, 0x4C($sp)
    /* 70FB8 800703B8 27A90054 */  addiu      $t1, $sp, 0x54
    /* 70FBC 800703BC 91790002 */  lbu        $t9, 0x2($t3)
    /* 70FC0 800703C0 00196880 */  sll        $t5, $t9, 2
    /* 70FC4 800703C4 01B96823 */  subu       $t5, $t5, $t9
    /* 70FC8 800703C8 25AF0003 */  addiu      $t7, $t5, 0x3
    /* 70FCC 800703CC 10000006 */  b          .L800703E8
    /* 70FD0 800703D0 AD2F0000 */   sw        $t7, 0x0($t1)
  .L800703D4:
    /* 70FD4 800703D4 8FB80050 */  lw         $t8, 0x50($sp)
    /* 70FD8 800703D8 27AC0054 */  addiu      $t4, $sp, 0x54
    /* 70FDC 800703DC 8708000E */  lh         $t0, 0xE($t8)
    /* 70FE0 800703E0 250E0001 */  addiu      $t6, $t0, 0x1
    /* 70FE4 800703E4 AD8E0000 */  sw         $t6, 0x0($t4)
  .L800703E8:
    /* 70FE8 800703E8 27AA0054 */  addiu      $t2, $sp, 0x54
    /* 70FEC 800703EC 8D4B0000 */  lw         $t3, 0x0($t2)
    /* 70FF0 800703F0 8FB90060 */  lw         $t9, 0x60($sp)
    /* 70FF4 800703F4 032B082A */  slt        $at, $t9, $t3
    /* 70FF8 800703F8 10200004 */  beqz       $at, .L8007040C
    /* 70FFC 800703FC 00000000 */   nop
    /* 71000 80070400 8FAD0060 */  lw         $t5, 0x60($sp)
    /* 71004 80070404 27AF0054 */  addiu      $t7, $sp, 0x54
    /* 71008 80070408 ADED0000 */  sw         $t5, 0x0($t7)
  .L8007040C:
    /* 7100C 8007040C 8FA90060 */  lw         $t1, 0x60($sp)
    /* 71010 80070410 27B80054 */  addiu      $t8, $sp, 0x54
    /* 71014 80070414 AF090004 */  sw         $t1, 0x4($t8)
  .L80070418:
    /* 71018 80070418 8FA80060 */  lw         $t0, 0x60($sp)
    /* 7101C 8007041C 27AE0054 */  addiu      $t6, $sp, 0x54
    /* 71020 80070420 ADC80008 */  sw         $t0, 0x8($t6)
    /* 71024 80070424 AFA00048 */  sw         $zero, 0x48($sp)
    /* 71028 80070428 8FAA0070 */  lw         $t2, 0x70($sp)
    /* 7102C 8007042C 8FAC0068 */  lw         $t4, 0x68($sp)
    /* 71030 80070430 000A58C0 */  sll        $t3, $t2, 3
    /* 71034 80070434 016A5821 */  addu       $t3, $t3, $t2
    /* 71038 80070438 000B5940 */  sll        $t3, $t3, 5
    /* 7103C 8007043C 016A5821 */  addu       $t3, $t3, $t2
    /* 71040 80070440 000B5880 */  sll        $t3, $t3, 2
    /* 71044 80070444 018BC821 */  addu       $t9, $t4, $t3
    /* 71048 80070448 272D3F94 */  addiu      $t5, $t9, 0x3F94
    /* 7104C 8007044C AFAD0044 */  sw         $t5, 0x44($sp)
    /* 71050 80070450 8FA90070 */  lw         $t1, 0x70($sp)
    /* 71054 80070454 8FAF0068 */  lw         $t7, 0x68($sp)
    /* 71058 80070458 0009C0C0 */  sll        $t8, $t1, 3
    /* 7105C 8007045C 0309C021 */  addu       $t8, $t8, $t1
    /* 71060 80070460 0018C140 */  sll        $t8, $t8, 5
    /* 71064 80070464 0309C021 */  addu       $t8, $t8, $t1
    /* 71068 80070468 0018C040 */  sll        $t8, $t8, 1
    /* 7106C 8007046C 01F84021 */  addu       $t0, $t7, $t8
    /* 71070 80070470 250E4418 */  addiu      $t6, $t0, 0x4418
    /* 71074 80070474 AFAE0040 */  sw         $t6, 0x40($sp)
    /* 71078 80070478 AFA0003C */  sw         $zero, 0x3C($sp)
  .L8007047C:
    /* 7107C 8007047C 8FAC006C */  lw         $t4, 0x6C($sp)
    /* 71080 80070480 8FAD0070 */  lw         $t5, 0x70($sp)
    /* 71084 80070484 8FAA0068 */  lw         $t2, 0x68($sp)
    /* 71088 80070488 000C5880 */  sll        $t3, $t4, 2
    /* 7108C 8007048C 8FB8003C */  lw         $t8, 0x3C($sp)
    /* 71090 80070490 016C5823 */  subu       $t3, $t3, $t4
    /* 71094 80070494 000D4880 */  sll        $t1, $t5, 2
    /* 71098 80070498 000B5880 */  sll        $t3, $t3, 2
    /* 7109C 8007049C 012D4823 */  subu       $t1, $t1, $t5
    /* 710A0 800704A0 00094880 */  sll        $t1, $t1, 2
    /* 710A4 800704A4 014BC821 */  addu       $t9, $t2, $t3
    /* 710A8 800704A8 03297821 */  addu       $t7, $t9, $t1
    /* 710AC 800704AC 00184080 */  sll        $t0, $t8, 2
    /* 710B0 800704B0 01E87021 */  addu       $t6, $t7, $t0
    /* 710B4 800704B4 8DCC3CB0 */  lw         $t4, 0x3CB0($t6)
    /* 710B8 800704B8 AFAC0038 */  sw         $t4, 0x38($sp)
    /* 710BC 800704BC 8FAA0038 */  lw         $t2, 0x38($sp)
    /* 710C0 800704C0 3C0D800A */  lui        $t5, %hi(D_8009FD88)
    /* 710C4 800704C4 000A5880 */  sll        $t3, $t2, 2
    /* 710C8 800704C8 01AB6821 */  addu       $t5, $t5, $t3
    /* 710CC 800704CC 8DADFD88 */  lw         $t5, %lo(D_8009FD88)($t5)
    /* 710D0 800704D0 AFAD0034 */  sw         $t5, 0x34($sp)
    /* 710D4 800704D4 8FB9003C */  lw         $t9, 0x3C($sp)
    /* 710D8 800704D8 00194880 */  sll        $t1, $t9, 2
    /* 710DC 800704DC 03A9C021 */  addu       $t8, $sp, $t1
    /* 710E0 800704E0 8F180054 */  lw         $t8, 0x54($t8)
    /* 710E4 800704E4 AFB80030 */  sw         $t8, 0x30($sp)
    /* 710E8 800704E8 8FAF0038 */  lw         $t7, 0x38($sp)
    /* 710EC 800704EC 3C0E800C */  lui        $t6, %hi(D_800C09D0)
    /* 710F0 800704F0 000F4080 */  sll        $t0, $t7, 2
    /* 710F4 800704F4 01C87021 */  addu       $t6, $t6, $t0
    /* 710F8 800704F8 8DCE09D0 */  lw         $t6, %lo(D_800C09D0)($t6)
    /* 710FC 800704FC 15C00011 */  bnez       $t6, .L80070544
    /* 71100 80070500 00000000 */   nop
    /* 71104 80070504 8FAC0030 */  lw         $t4, 0x30($sp)
    /* 71108 80070508 8FAA0048 */  lw         $t2, 0x48($sp)
    /* 7110C 8007050C 018A5823 */  subu       $t3, $t4, $t2
    /* 71110 80070510 AFAB002C */  sw         $t3, 0x2C($sp)
    /* 71114 80070514 8FA5002C */  lw         $a1, 0x2C($sp)
    /* 71118 80070518 8FA40044 */  lw         $a0, 0x44($sp)
    /* 7111C 8007051C 0C01F3F8 */  jal        bzero
    /* 71120 80070520 00052840 */   sll       $a1, $a1, 1
    /* 71124 80070524 8FB9002C */  lw         $t9, 0x2C($sp)
    /* 71128 80070528 8FAD0044 */  lw         $t5, 0x44($sp)
    /* 7112C 8007052C 00194840 */  sll        $t1, $t9, 1
    /* 71130 80070530 01A9C021 */  addu       $t8, $t5, $t1
    /* 71134 80070534 AFB80044 */  sw         $t8, 0x44($sp)
    /* 71138 80070538 8FAF0030 */  lw         $t7, 0x30($sp)
    /* 7113C 8007053C 10000010 */  b          .L80070580
    /* 71140 80070540 AFAF0048 */   sw        $t7, 0x48($sp)
  .L80070544:
    /* 71144 80070544 8FA80068 */  lw         $t0, 0x68($sp)
    /* 71148 80070548 8FAE0034 */  lw         $t6, 0x34($sp)
    /* 7114C 8007054C 8FAC0030 */  lw         $t4, 0x30($sp)
    /* 71150 80070550 27AA0044 */  addiu      $t2, $sp, 0x44
    /* 71154 80070554 27AB0040 */  addiu      $t3, $sp, 0x40
    /* 71158 80070558 AFAB001C */  sw         $t3, 0x1C($sp)
    /* 7115C 8007055C AFAA0018 */  sw         $t2, 0x18($sp)
    /* 71160 80070560 8FA60038 */  lw         $a2, 0x38($sp)
    /* 71164 80070564 8FA70048 */  lw         $a3, 0x48($sp)
    /* 71168 80070568 2504001C */  addiu      $a0, $t0, 0x1C
    /* 7116C 8007056C 25052020 */  addiu      $a1, $t0, 0x2020
    /* 71170 80070570 AFAE0010 */  sw         $t6, 0x10($sp)
    /* 71174 80070574 0C01DF48 */  jal        mpegHuffmanPairs
    /* 71178 80070578 AFAC0014 */   sw        $t4, 0x14($sp)
    /* 7117C 8007057C AFA20048 */  sw         $v0, 0x48($sp)
  .L80070580:
    /* 71180 80070580 8FB9003C */  lw         $t9, 0x3C($sp)
    /* 71184 80070584 272D0001 */  addiu      $t5, $t9, 0x1
    /* 71188 80070588 29A10003 */  slti       $at, $t5, 0x3
    /* 7118C 8007058C 1420FFBB */  bnez       $at, .L8007047C
    /* 71190 80070590 AFAD003C */   sw        $t5, 0x3C($sp)
    /* 71194 80070594 8FB8006C */  lw         $t8, 0x6C($sp)
    /* 71198 80070598 8FA90068 */  lw         $t1, 0x68($sp)
    /* 7119C 8007059C 8FAE0070 */  lw         $t6, 0x70($sp)
    /* 711A0 800705A0 00187880 */  sll        $t7, $t8, 2
    /* 711A4 800705A4 012F4021 */  addu       $t0, $t1, $t7
    /* 711A8 800705A8 000E6080 */  sll        $t4, $t6, 2
    /* 711AC 800705AC 010C5021 */  addu       $t2, $t0, $t4
    /* 711B0 800705B0 8D4B3D00 */  lw         $t3, 0x3D00($t2)
    /* 711B4 800705B4 25790020 */  addiu      $t9, $t3, 0x20
    /* 711B8 800705B8 AFB90038 */  sw         $t9, 0x38($sp)
    /* 711BC 800705BC 8FB8006C */  lw         $t8, 0x6C($sp)
    /* 711C0 800705C0 8FAD0068 */  lw         $t5, 0x68($sp)
    /* 711C4 800705C4 8FAE0070 */  lw         $t6, 0x70($sp)
    /* 711C8 800705C8 00184880 */  sll        $t1, $t8, 2
    /* 711CC 800705CC 01A97821 */  addu       $t7, $t5, $t1
    /* 711D0 800705D0 000E4080 */  sll        $t0, $t6, 2
    /* 711D4 800705D4 01E86021 */  addu       $t4, $t7, $t0
    /* 711D8 800705D8 8D8A3C78 */  lw         $t2, 0x3C78($t4)
    /* 711DC 800705DC 8FAB0064 */  lw         $t3, 0x64($sp)
    /* 711E0 800705E0 014BC821 */  addu       $t9, $t2, $t3
    /* 711E4 800705E4 AFB90028 */  sw         $t9, 0x28($sp)
    /* 711E8 800705E8 8FB80068 */  lw         $t8, 0x68($sp)
    /* 711EC 800705EC 8FAD0028 */  lw         $t5, 0x28($sp)
    /* 711F0 800705F0 27A90044 */  addiu      $t1, $sp, 0x44
    /* 711F4 800705F4 27AE0040 */  addiu      $t6, $sp, 0x40
    /* 711F8 800705F8 AFAE0018 */  sw         $t6, 0x18($sp)
    /* 711FC 800705FC AFA90014 */  sw         $t1, 0x14($sp)
    /* 71200 80070600 8FA60038 */  lw         $a2, 0x38($sp)
    /* 71204 80070604 8FA70048 */  lw         $a3, 0x48($sp)
    /* 71208 80070608 2704001C */  addiu      $a0, $t8, 0x1C
    /* 7120C 8007060C 27052020 */  addiu      $a1, $t8, 0x2020
    /* 71210 80070610 0C01DFB4 */  jal        mpegHuffmanQuads
    /* 71214 80070614 AFAD0010 */   sw        $t5, 0x10($sp)
    /* 71218 80070618 AFA20048 */  sw         $v0, 0x48($sp)
    /* 7121C 8007061C 8FAF0028 */  lw         $t7, 0x28($sp)
    /* 71220 80070620 8FA80068 */  lw         $t0, 0x68($sp)
    /* 71224 80070624 AD0F2020 */  sw         $t7, 0x2020($t0)
    /* 71228 80070628 8FAC0048 */  lw         $t4, 0x48($sp)
    /* 7122C 8007062C 29810241 */  slti       $at, $t4, 0x241
    /* 71230 80070630 14200008 */  bnez       $at, .L80070654
    /* 71234 80070634 00000000 */   nop
    /* 71238 80070638 8FB90070 */  lw         $t9, 0x70($sp)
    /* 7123C 8007063C 8FAB0068 */  lw         $t3, 0x68($sp)
    /* 71240 80070640 240A0240 */  addiu      $t2, $zero, 0x240
    /* 71244 80070644 0019C080 */  sll        $t8, $t9, 2
    /* 71248 80070648 01786821 */  addu       $t5, $t3, $t8
    /* 7124C 8007064C 10000007 */  b          .L8007066C
    /* 71250 80070650 ADAA465C */   sw        $t2, 0x465C($t5)
  .L80070654:
    /* 71254 80070654 8FAF0070 */  lw         $t7, 0x70($sp)
    /* 71258 80070658 8FAE0068 */  lw         $t6, 0x68($sp)
    /* 7125C 8007065C 8FA90048 */  lw         $t1, 0x48($sp)
    /* 71260 80070660 000F4080 */  sll        $t0, $t7, 2
    /* 71264 80070664 01C86021 */  addu       $t4, $t6, $t0
    /* 71268 80070668 AD89465C */  sw         $t1, 0x465C($t4)
  .L8007066C:
    /* 7126C 8007066C 8FB90048 */  lw         $t9, 0x48($sp)
    /* 71270 80070670 2B210240 */  slti       $at, $t9, 0x240
    /* 71274 80070674 10200013 */  beqz       $at, .L800706C4
    /* 71278 80070678 00000000 */   nop
    /* 7127C 8007067C 8FAF0070 */  lw         $t7, 0x70($sp)
    /* 71280 80070680 8FAB0048 */  lw         $t3, 0x48($sp)
    /* 71284 80070684 8FAD0068 */  lw         $t5, 0x68($sp)
    /* 71288 80070688 24180240 */  addiu      $t8, $zero, 0x240
    /* 7128C 8007068C 000F7080 */  sll        $t6, $t7, 2
    /* 71290 80070690 030B5023 */  subu       $t2, $t8, $t3
    /* 71294 80070694 01AE4021 */  addu       $t0, $t5, $t6
    /* 71298 80070698 AD0A4660 */  sw         $t2, 0x4660($t0)
    /* 7129C 8007069C 8FAC0070 */  lw         $t4, 0x70($sp)
    /* 712A0 800706A0 8FA90068 */  lw         $t1, 0x68($sp)
    /* 712A4 800706A4 8FA40044 */  lw         $a0, 0x44($sp)
    /* 712A8 800706A8 000CC880 */  sll        $t9, $t4, 2
    /* 712AC 800706AC 0139C021 */  addu       $t8, $t1, $t9
    /* 712B0 800706B0 8F054660 */  lw         $a1, 0x4660($t8)
    /* 712B4 800706B4 0C01F3F8 */  jal        bzero
    /* 712B8 800706B8 00052840 */   sll       $a1, $a1, 1
    /* 712BC 800706BC 10000006 */  b          .L800706D8
    /* 712C0 800706C0 00000000 */   nop
  .L800706C4:
    /* 712C4 800706C4 8FAF0070 */  lw         $t7, 0x70($sp)
    /* 712C8 800706C8 8FAB0068 */  lw         $t3, 0x68($sp)
    /* 712CC 800706CC 000F6880 */  sll        $t5, $t7, 2
    /* 712D0 800706D0 016D7021 */  addu       $t6, $t3, $t5
    /* 712D4 800706D4 ADC04660 */  sw         $zero, 0x4660($t6)
  .L800706D8:
    /* 712D8 800706D8 10000003 */  b          .L800706E8
    /* 712DC 800706DC 24020001 */   addiu     $v0, $zero, 0x1
    /* 712E0 800706E0 10000001 */  b          .L800706E8
    /* 712E4 800706E4 00000000 */   nop
  .L800706E8:
    /* 712E8 800706E8 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 712EC 800706EC 27BD0068 */  addiu      $sp, $sp, 0x68
    /* 712F0 800706F0 03E00008 */  jr         $ra
    /* 712F4 800706F4 00000000 */   nop
endlabel mpegReadValues

/* Layer 3: puts the values of short blocks in order. */
glabel mpegReorder
    /* 712F8 800706F8 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 712FC 800706FC 8C8E3BA4 */  lw         $t6, 0x3BA4($a0)
    /* 71300 80070700 8C983BB4 */  lw         $t8, 0x3BB4($a0)
    /* 71304 80070704 3C09800A */  lui        $t1, %hi(D_800A014C)
    /* 71308 80070708 000E78C0 */  sll        $t7, $t6, 3
    /* 7130C 8007070C 01EE7823 */  subu       $t7, $t7, $t6
    /* 71310 80070710 000F7880 */  sll        $t7, $t7, 2
    /* 71314 80070714 0018C8C0 */  sll        $t9, $t8, 3
    /* 71318 80070718 01EE7823 */  subu       $t7, $t7, $t6
    /* 7131C 8007071C 0338C821 */  addu       $t9, $t9, $t8
    /* 71320 80070720 0019C9C0 */  sll        $t9, $t9, 7
    /* 71324 80070724 000F79C0 */  sll        $t7, $t7, 7
    /* 71328 80070728 01F94021 */  addu       $t0, $t7, $t9
    /* 7132C 8007072C 2529014C */  addiu      $t1, $t1, %lo(D_800A014C)
    /* 71330 80070730 01095021 */  addu       $t2, $t0, $t1
    /* 71334 80070734 AFAA0014 */  sw         $t2, 0x14($sp)
    /* 71338 80070738 248B4F64 */  addiu      $t3, $a0, 0x4F64
    /* 7133C 8007073C AFAB0010 */  sw         $t3, 0x10($sp)
    /* 71340 80070740 248C4664 */  addiu      $t4, $a0, 0x4664
    /* 71344 80070744 AFAC000C */  sw         $t4, 0xC($sp)
    /* 71348 80070748 AFA00008 */  sw         $zero, 0x8($sp)
    /* 7134C 8007074C 00056880 */  sll        $t5, $a1, 2
    /* 71350 80070750 008D7021 */  addu       $t6, $a0, $t5
    /* 71354 80070754 8DD83C98 */  lw         $t8, 0x3C98($t6)
    /* 71358 80070758 1300003B */  beqz       $t8, .L80070848
    /* 7135C 8007075C 00000000 */   nop
    /* 71360 80070760 00057880 */  sll        $t7, $a1, 2
    /* 71364 80070764 008FC821 */  addu       $t9, $a0, $t7
    /* 71368 80070768 8F283CA0 */  lw         $t0, 0x3CA0($t9)
    /* 7136C 8007076C 24010002 */  addiu      $at, $zero, 0x2
    /* 71370 80070770 15010035 */  bne        $t0, $at, .L80070848
    /* 71374 80070774 00000000 */   nop
    /* 71378 80070778 00054880 */  sll        $t1, $a1, 2
    /* 7137C 8007077C 00895021 */  addu       $t2, $a0, $t1
    /* 71380 80070780 8D4B3CA8 */  lw         $t3, 0x3CA8($t2)
    /* 71384 80070784 11600015 */  beqz       $t3, .L800707DC
    /* 71388 80070788 00000000 */   nop
    /* 7138C 8007078C 8FAC0008 */  lw         $t4, 0x8($sp)
    /* 71390 80070790 29860024 */  slti       $a2, $t4, 0x24
    /* 71394 80070794 258D0001 */  addiu      $t5, $t4, 0x1
    /* 71398 80070798 10C00010 */  beqz       $a2, .L800707DC
    /* 7139C 8007079C AFAD0008 */   sw        $t5, 0x8($sp)
  .L800707A0:
    /* 713A0 800707A0 8FAE000C */  lw         $t6, 0xC($sp)
    /* 713A4 800707A4 8FB80010 */  lw         $t8, 0x10($sp)
    /* 713A8 800707A8 C5C40000 */  lwc1       $f4, 0x0($t6)
    /* 713AC 800707AC E7040000 */  swc1       $f4, 0x0($t8)
    /* 713B0 800707B0 8FA8000C */  lw         $t0, 0xC($sp)
    /* 713B4 800707B4 8FAF0010 */  lw         $t7, 0x10($sp)
    /* 713B8 800707B8 25090004 */  addiu      $t1, $t0, 0x4
    /* 713BC 800707BC 25F90004 */  addiu      $t9, $t7, 0x4
    /* 713C0 800707C0 AFB90010 */  sw         $t9, 0x10($sp)
    /* 713C4 800707C4 AFA9000C */  sw         $t1, 0xC($sp)
    /* 713C8 800707C8 8FAA0008 */  lw         $t2, 0x8($sp)
    /* 713CC 800707CC 29460024 */  slti       $a2, $t2, 0x24
    /* 713D0 800707D0 254B0001 */  addiu      $t3, $t2, 0x1
    /* 713D4 800707D4 14C0FFF2 */  bnez       $a2, .L800707A0
    /* 713D8 800707D8 AFAB0008 */   sw        $t3, 0x8($sp)
  .L800707DC:
    /* 713DC 800707DC 8FAC0008 */  lw         $t4, 0x8($sp)
    /* 713E0 800707E0 29810240 */  slti       $at, $t4, 0x240
    /* 713E4 800707E4 10200016 */  beqz       $at, .L80070840
    /* 713E8 800707E8 00000000 */   nop
  .L800707EC:
    /* 713EC 800707EC 8FB80008 */  lw         $t8, 0x8($sp)
    /* 713F0 800707F0 8FAE0014 */  lw         $t6, 0x14($sp)
    /* 713F4 800707F4 8FAD000C */  lw         $t5, 0xC($sp)
    /* 713F8 800707F8 00187840 */  sll        $t7, $t8, 1
    /* 713FC 800707FC 01CFC821 */  addu       $t9, $t6, $t7
    /* 71400 80070800 87280000 */  lh         $t0, 0x0($t9)
    /* 71404 80070804 8FAA0010 */  lw         $t2, 0x10($sp)
    /* 71408 80070808 C5A60000 */  lwc1       $f6, 0x0($t5)
    /* 7140C 8007080C 00084880 */  sll        $t1, $t0, 2
    /* 71410 80070810 01495821 */  addu       $t3, $t2, $t1
    /* 71414 80070814 E5660000 */  swc1       $f6, 0x0($t3)
    /* 71418 80070818 8FB8000C */  lw         $t8, 0xC($sp)
    /* 7141C 8007081C 8FAC0008 */  lw         $t4, 0x8($sp)
    /* 71420 80070820 270E0004 */  addiu      $t6, $t8, 0x4
    /* 71424 80070824 258D0001 */  addiu      $t5, $t4, 0x1
    /* 71428 80070828 AFAD0008 */  sw         $t5, 0x8($sp)
    /* 7142C 8007082C AFAE000C */  sw         $t6, 0xC($sp)
    /* 71430 80070830 8FAF0008 */  lw         $t7, 0x8($sp)
    /* 71434 80070834 29E10240 */  slti       $at, $t7, 0x240
    /* 71438 80070838 1420FFEC */  bnez       $at, .L800707EC
    /* 7143C 8007083C 00000000 */   nop
  .L80070840:
    /* 71440 80070840 10000015 */  b          .L80070898
    /* 71444 80070844 00000000 */   nop
  .L80070848:
    /* 71448 80070848 8FB90008 */  lw         $t9, 0x8($sp)
    /* 7144C 8007084C 2B260240 */  slti       $a2, $t9, 0x240
    /* 71450 80070850 27280001 */  addiu      $t0, $t9, 0x1
    /* 71454 80070854 10C00010 */  beqz       $a2, .L80070898
    /* 71458 80070858 AFA80008 */   sw        $t0, 0x8($sp)
  .L8007085C:
    /* 7145C 8007085C 8FAA000C */  lw         $t2, 0xC($sp)
    /* 71460 80070860 8FA90010 */  lw         $t1, 0x10($sp)
    /* 71464 80070864 C5480000 */  lwc1       $f8, 0x0($t2)
    /* 71468 80070868 E5280000 */  swc1       $f8, 0x0($t1)
    /* 7146C 8007086C 8FAD000C */  lw         $t5, 0xC($sp)
    /* 71470 80070870 8FAB0010 */  lw         $t3, 0x10($sp)
    /* 71474 80070874 25B80004 */  addiu      $t8, $t5, 0x4
    /* 71478 80070878 256C0004 */  addiu      $t4, $t3, 0x4
    /* 7147C 8007087C AFAC0010 */  sw         $t4, 0x10($sp)
    /* 71480 80070880 AFB8000C */  sw         $t8, 0xC($sp)
    /* 71484 80070884 8FAE0008 */  lw         $t6, 0x8($sp)
    /* 71488 80070888 29C60240 */  slti       $a2, $t6, 0x240
    /* 7148C 8007088C 25CF0001 */  addiu      $t7, $t6, 0x1
    /* 71490 80070890 14C0FFF2 */  bnez       $a2, .L8007085C
    /* 71494 80070894 AFAF0008 */   sw        $t7, 0x8($sp)
  .L80070898:
    /* 71498 80070898 10000003 */  b          .L800708A8
    /* 7149C 8007089C 24020001 */   addiu     $v0, $zero, 0x1
    /* 714A0 800708A0 10000001 */  b          .L800708A8
    /* 714A4 800708A4 00000000 */   nop
  .L800708A8:
    /* 714A8 800708A8 03E00008 */  jr         $ra
    /* 714AC 800708AC 27BD0018 */   addiu     $sp, $sp, 0x18
endlabel mpegReorder

/* Layer 3: alias reduction butterflies between the 32 bands. */
glabel mpegReduceAlias
    /* 714B0 800708B0 27BDFFF0 */  addiu      $sp, $sp, -0x10
    /* 714B4 800708B4 00057080 */  sll        $t6, $a1, 2
    /* 714B8 800708B8 008E7821 */  addu       $t7, $a0, $t6
    /* 714BC 800708BC 0006C080 */  sll        $t8, $a2, 2
    /* 714C0 800708C0 01F8C821 */  addu       $t9, $t7, $t8
    /* 714C4 800708C4 8F283C98 */  lw         $t0, 0x3C98($t9)
    /* 714C8 800708C8 1100000B */  beqz       $t0, .L800708F8
    /* 714CC 800708CC 00000000 */   nop
    /* 714D0 800708D0 00054880 */  sll        $t1, $a1, 2
    /* 714D4 800708D4 00895021 */  addu       $t2, $a0, $t1
    /* 714D8 800708D8 00065880 */  sll        $t3, $a2, 2
    /* 714DC 800708DC 014B6021 */  addu       $t4, $t2, $t3
    /* 714E0 800708E0 8D8D3CA0 */  lw         $t5, 0x3CA0($t4)
    /* 714E4 800708E4 24010002 */  addiu      $at, $zero, 0x2
    /* 714E8 800708E8 15A10003 */  bne        $t5, $at, .L800708F8
    /* 714EC 800708EC 00000000 */   nop
    /* 714F0 800708F0 10000117 */  b          .L80070D50
    /* 714F4 800708F4 24020001 */   addiu     $v0, $zero, 0x1
  .L800708F8:
    /* 714F8 800708F8 240E0001 */  addiu      $t6, $zero, 0x1
    /* 714FC 800708FC AFAE000C */  sw         $t6, 0xC($sp)
  .L80070900:
    /* 71500 80070900 8FB9000C */  lw         $t9, 0xC($sp)
    /* 71504 80070904 000678C0 */  sll        $t7, $a2, 3
    /* 71508 80070908 01E67821 */  addu       $t7, $t7, $a2
    /* 7150C 8007090C 001940C0 */  sll        $t0, $t9, 3
    /* 71510 80070910 000F7A00 */  sll        $t7, $t7, 8
    /* 71514 80070914 01194021 */  addu       $t0, $t0, $t9
    /* 71518 80070918 000840C0 */  sll        $t0, $t0, 3
    /* 7151C 8007091C 008FC021 */  addu       $t8, $a0, $t7
    /* 71520 80070920 03084821 */  addu       $t1, $t8, $t0
    /* 71524 80070924 252A4F64 */  addiu      $t2, $t1, 0x4F64
    /* 71528 80070928 AFAA0008 */  sw         $t2, 0x8($sp)
    /* 7152C 8007092C 8FAB0008 */  lw         $t3, 0x8($sp)
    /* 71530 80070930 C5640000 */  lwc1       $f4, 0x0($t3)
    /* 71534 80070934 E7A40004 */  swc1       $f4, 0x4($sp)
    /* 71538 80070938 8FAC0008 */  lw         $t4, 0x8($sp)
    /* 7153C 8007093C C586FFFC */  lwc1       $f6, -0x4($t4)
    /* 71540 80070940 E7A60000 */  swc1       $f6, 0x0($sp)
    /* 71544 80070944 3C0D800A */  lui        $t5, %hi(D_800A1C6C)
    /* 71548 80070948 25AD1C6C */  addiu      $t5, $t5, %lo(D_800A1C6C)
    /* 7154C 8007094C C5AA0000 */  lwc1       $f10, 0x0($t5)
    /* 71550 80070950 C7A80000 */  lwc1       $f8, 0x0($sp)
    /* 71554 80070954 3C0E800A */  lui        $t6, %hi(D_800A1C4C)
    /* 71558 80070958 25CE1C4C */  addiu      $t6, $t6, %lo(D_800A1C4C)
    /* 7155C 8007095C 460A4402 */  mul.s      $f16, $f8, $f10
    /* 71560 80070960 C5D20000 */  lwc1       $f18, 0x0($t6)
    /* 71564 80070964 C7A40004 */  lwc1       $f4, 0x4($sp)
    /* 71568 80070968 8FAF0008 */  lw         $t7, 0x8($sp)
    /* 7156C 8007096C 46049182 */  mul.s      $f6, $f18, $f4
    /* 71570 80070970 46068201 */  sub.s      $f8, $f16, $f6
    /* 71574 80070974 E5E8FFFC */  swc1       $f8, -0x4($t7)
    /* 71578 80070978 3C19800A */  lui        $t9, %hi(D_800A1C4C)
    /* 7157C 8007097C 27391C4C */  addiu      $t9, $t9, %lo(D_800A1C4C)
    /* 71580 80070980 C72A0000 */  lwc1       $f10, 0x0($t9)
    /* 71584 80070984 C7B20000 */  lwc1       $f18, 0x0($sp)
    /* 71588 80070988 3C18800A */  lui        $t8, %hi(D_800A1C6C)
    /* 7158C 8007098C 27181C6C */  addiu      $t8, $t8, %lo(D_800A1C6C)
    /* 71590 80070990 46125102 */  mul.s      $f4, $f10, $f18
    /* 71594 80070994 C7060000 */  lwc1       $f6, 0x0($t8)
    /* 71598 80070998 C7B00004 */  lwc1       $f16, 0x4($sp)
    /* 7159C 8007099C 8FA80008 */  lw         $t0, 0x8($sp)
    /* 715A0 800709A0 46068202 */  mul.s      $f8, $f16, $f6
    /* 715A4 800709A4 46082280 */  add.s      $f10, $f4, $f8
    /* 715A8 800709A8 E50A0000 */  swc1       $f10, 0x0($t0)
    /* 715AC 800709AC 8FA90008 */  lw         $t1, 0x8($sp)
    /* 715B0 800709B0 C5320004 */  lwc1       $f18, 0x4($t1)
    /* 715B4 800709B4 E7B20004 */  swc1       $f18, 0x4($sp)
    /* 715B8 800709B8 8FAA0008 */  lw         $t2, 0x8($sp)
    /* 715BC 800709BC C550FFF8 */  lwc1       $f16, -0x8($t2)
    /* 715C0 800709C0 E7B00000 */  swc1       $f16, 0x0($sp)
    /* 715C4 800709C4 3C0B800A */  lui        $t3, %hi(D_800A1C6C)
    /* 715C8 800709C8 256B1C6C */  addiu      $t3, $t3, %lo(D_800A1C6C)
    /* 715CC 800709CC C5640004 */  lwc1       $f4, 0x4($t3)
    /* 715D0 800709D0 C7A60000 */  lwc1       $f6, 0x0($sp)
    /* 715D4 800709D4 3C0C800A */  lui        $t4, %hi(D_800A1C4C)
    /* 715D8 800709D8 258C1C4C */  addiu      $t4, $t4, %lo(D_800A1C4C)
    /* 715DC 800709DC 46043202 */  mul.s      $f8, $f6, $f4
    /* 715E0 800709E0 C58A0004 */  lwc1       $f10, 0x4($t4)
    /* 715E4 800709E4 C7B20004 */  lwc1       $f18, 0x4($sp)
    /* 715E8 800709E8 8FAD0008 */  lw         $t5, 0x8($sp)
    /* 715EC 800709EC 46125402 */  mul.s      $f16, $f10, $f18
    /* 715F0 800709F0 46104181 */  sub.s      $f6, $f8, $f16
    /* 715F4 800709F4 E5A6FFF8 */  swc1       $f6, -0x8($t5)
    /* 715F8 800709F8 3C0E800A */  lui        $t6, %hi(D_800A1C4C)
    /* 715FC 800709FC 25CE1C4C */  addiu      $t6, $t6, %lo(D_800A1C4C)
    /* 71600 80070A00 C5C40004 */  lwc1       $f4, 0x4($t6)
    /* 71604 80070A04 C7AA0000 */  lwc1       $f10, 0x0($sp)
    /* 71608 80070A08 3C0F800A */  lui        $t7, %hi(D_800A1C6C)
    /* 7160C 80070A0C 25EF1C6C */  addiu      $t7, $t7, %lo(D_800A1C6C)
    /* 71610 80070A10 460A2482 */  mul.s      $f18, $f4, $f10
    /* 71614 80070A14 C5F00004 */  lwc1       $f16, 0x4($t7)
    /* 71618 80070A18 C7A80004 */  lwc1       $f8, 0x4($sp)
    /* 7161C 80070A1C 8FB90008 */  lw         $t9, 0x8($sp)
    /* 71620 80070A20 46104182 */  mul.s      $f6, $f8, $f16
    /* 71624 80070A24 46069100 */  add.s      $f4, $f18, $f6
    /* 71628 80070A28 E7240004 */  swc1       $f4, 0x4($t9)
    /* 7162C 80070A2C 8FB80008 */  lw         $t8, 0x8($sp)
    /* 71630 80070A30 C70A0008 */  lwc1       $f10, 0x8($t8)
    /* 71634 80070A34 E7AA0004 */  swc1       $f10, 0x4($sp)
    /* 71638 80070A38 8FA80008 */  lw         $t0, 0x8($sp)
    /* 7163C 80070A3C C508FFF4 */  lwc1       $f8, -0xC($t0)
    /* 71640 80070A40 E7A80000 */  swc1       $f8, 0x0($sp)
    /* 71644 80070A44 3C09800A */  lui        $t1, %hi(D_800A1C6C)
    /* 71648 80070A48 25291C6C */  addiu      $t1, $t1, %lo(D_800A1C6C)
    /* 7164C 80070A4C C5320008 */  lwc1       $f18, 0x8($t1)
    /* 71650 80070A50 C7B00000 */  lwc1       $f16, 0x0($sp)
    /* 71654 80070A54 3C0A800A */  lui        $t2, %hi(D_800A1C4C)
    /* 71658 80070A58 254A1C4C */  addiu      $t2, $t2, %lo(D_800A1C4C)
    /* 7165C 80070A5C 46128182 */  mul.s      $f6, $f16, $f18
    /* 71660 80070A60 C5440008 */  lwc1       $f4, 0x8($t2)
    /* 71664 80070A64 C7AA0004 */  lwc1       $f10, 0x4($sp)
    /* 71668 80070A68 8FAB0008 */  lw         $t3, 0x8($sp)
    /* 7166C 80070A6C 460A2202 */  mul.s      $f8, $f4, $f10
    /* 71670 80070A70 46083401 */  sub.s      $f16, $f6, $f8
    /* 71674 80070A74 E570FFF4 */  swc1       $f16, -0xC($t3)
    /* 71678 80070A78 3C0C800A */  lui        $t4, %hi(D_800A1C4C)
    /* 7167C 80070A7C 258C1C4C */  addiu      $t4, $t4, %lo(D_800A1C4C)
    /* 71680 80070A80 C5920008 */  lwc1       $f18, 0x8($t4)
    /* 71684 80070A84 C7A40000 */  lwc1       $f4, 0x0($sp)
    /* 71688 80070A88 3C0D800A */  lui        $t5, %hi(D_800A1C6C)
    /* 7168C 80070A8C 25AD1C6C */  addiu      $t5, $t5, %lo(D_800A1C6C)
    /* 71690 80070A90 46049282 */  mul.s      $f10, $f18, $f4
    /* 71694 80070A94 C5A80008 */  lwc1       $f8, 0x8($t5)
    /* 71698 80070A98 C7A60004 */  lwc1       $f6, 0x4($sp)
    /* 7169C 80070A9C 8FAE0008 */  lw         $t6, 0x8($sp)
    /* 716A0 80070AA0 46083402 */  mul.s      $f16, $f6, $f8
    /* 716A4 80070AA4 46105480 */  add.s      $f18, $f10, $f16
    /* 716A8 80070AA8 E5D20008 */  swc1       $f18, 0x8($t6)
    /* 716AC 80070AAC 8FAF0008 */  lw         $t7, 0x8($sp)
    /* 716B0 80070AB0 C5E4000C */  lwc1       $f4, 0xC($t7)
    /* 716B4 80070AB4 E7A40004 */  swc1       $f4, 0x4($sp)
    /* 716B8 80070AB8 8FB90008 */  lw         $t9, 0x8($sp)
    /* 716BC 80070ABC C726FFF0 */  lwc1       $f6, -0x10($t9)
    /* 716C0 80070AC0 E7A60000 */  swc1       $f6, 0x0($sp)
    /* 716C4 80070AC4 3C18800A */  lui        $t8, %hi(D_800A1C6C)
    /* 716C8 80070AC8 27181C6C */  addiu      $t8, $t8, %lo(D_800A1C6C)
    /* 716CC 80070ACC C70A000C */  lwc1       $f10, 0xC($t8)
    /* 716D0 80070AD0 C7A80000 */  lwc1       $f8, 0x0($sp)
    /* 716D4 80070AD4 3C08800A */  lui        $t0, %hi(D_800A1C4C)
    /* 716D8 80070AD8 25081C4C */  addiu      $t0, $t0, %lo(D_800A1C4C)
    /* 716DC 80070ADC 460A4402 */  mul.s      $f16, $f8, $f10
    /* 716E0 80070AE0 C512000C */  lwc1       $f18, 0xC($t0)
    /* 716E4 80070AE4 C7A40004 */  lwc1       $f4, 0x4($sp)
    /* 716E8 80070AE8 8FA90008 */  lw         $t1, 0x8($sp)
    /* 716EC 80070AEC 46049182 */  mul.s      $f6, $f18, $f4
    /* 716F0 80070AF0 46068201 */  sub.s      $f8, $f16, $f6
    /* 716F4 80070AF4 E528FFF0 */  swc1       $f8, -0x10($t1)
    /* 716F8 80070AF8 3C0A800A */  lui        $t2, %hi(D_800A1C4C)
    /* 716FC 80070AFC 254A1C4C */  addiu      $t2, $t2, %lo(D_800A1C4C)
    /* 71700 80070B00 C54A000C */  lwc1       $f10, 0xC($t2)
    /* 71704 80070B04 C7B20000 */  lwc1       $f18, 0x0($sp)
    /* 71708 80070B08 3C0B800A */  lui        $t3, %hi(D_800A1C6C)
    /* 7170C 80070B0C 256B1C6C */  addiu      $t3, $t3, %lo(D_800A1C6C)
    /* 71710 80070B10 46125102 */  mul.s      $f4, $f10, $f18
    /* 71714 80070B14 C566000C */  lwc1       $f6, 0xC($t3)
    /* 71718 80070B18 C7B00004 */  lwc1       $f16, 0x4($sp)
    /* 7171C 80070B1C 8FAC0008 */  lw         $t4, 0x8($sp)
    /* 71720 80070B20 46068202 */  mul.s      $f8, $f16, $f6
    /* 71724 80070B24 46082280 */  add.s      $f10, $f4, $f8
    /* 71728 80070B28 E58A000C */  swc1       $f10, 0xC($t4)
    /* 7172C 80070B2C 8FAD0008 */  lw         $t5, 0x8($sp)
    /* 71730 80070B30 C5B20010 */  lwc1       $f18, 0x10($t5)
    /* 71734 80070B34 E7B20004 */  swc1       $f18, 0x4($sp)
    /* 71738 80070B38 8FAE0008 */  lw         $t6, 0x8($sp)
    /* 7173C 80070B3C C5D0FFEC */  lwc1       $f16, -0x14($t6)
    /* 71740 80070B40 E7B00000 */  swc1       $f16, 0x0($sp)
    /* 71744 80070B44 3C0F800A */  lui        $t7, %hi(D_800A1C6C)
    /* 71748 80070B48 25EF1C6C */  addiu      $t7, $t7, %lo(D_800A1C6C)
    /* 7174C 80070B4C C5E40010 */  lwc1       $f4, 0x10($t7)
    /* 71750 80070B50 C7A60000 */  lwc1       $f6, 0x0($sp)
    /* 71754 80070B54 3C19800A */  lui        $t9, %hi(D_800A1C4C)
    /* 71758 80070B58 27391C4C */  addiu      $t9, $t9, %lo(D_800A1C4C)
    /* 7175C 80070B5C 46043202 */  mul.s      $f8, $f6, $f4
    /* 71760 80070B60 C72A0010 */  lwc1       $f10, 0x10($t9)
    /* 71764 80070B64 C7B20004 */  lwc1       $f18, 0x4($sp)
    /* 71768 80070B68 8FB80008 */  lw         $t8, 0x8($sp)
    /* 7176C 80070B6C 46125402 */  mul.s      $f16, $f10, $f18
    /* 71770 80070B70 46104181 */  sub.s      $f6, $f8, $f16
    /* 71774 80070B74 E706FFEC */  swc1       $f6, -0x14($t8)
    /* 71778 80070B78 3C08800A */  lui        $t0, %hi(D_800A1C4C)
    /* 7177C 80070B7C 25081C4C */  addiu      $t0, $t0, %lo(D_800A1C4C)
    /* 71780 80070B80 C5040010 */  lwc1       $f4, 0x10($t0)
    /* 71784 80070B84 C7AA0000 */  lwc1       $f10, 0x0($sp)
    /* 71788 80070B88 3C09800A */  lui        $t1, %hi(D_800A1C6C)
    /* 7178C 80070B8C 25291C6C */  addiu      $t1, $t1, %lo(D_800A1C6C)
    /* 71790 80070B90 460A2482 */  mul.s      $f18, $f4, $f10
    /* 71794 80070B94 C5300010 */  lwc1       $f16, 0x10($t1)
    /* 71798 80070B98 C7A80004 */  lwc1       $f8, 0x4($sp)
    /* 7179C 80070B9C 8FAA0008 */  lw         $t2, 0x8($sp)
    /* 717A0 80070BA0 46104182 */  mul.s      $f6, $f8, $f16
    /* 717A4 80070BA4 46069100 */  add.s      $f4, $f18, $f6
    /* 717A8 80070BA8 E5440010 */  swc1       $f4, 0x10($t2)
    /* 717AC 80070BAC 8FAB0008 */  lw         $t3, 0x8($sp)
    /* 717B0 80070BB0 C56A0014 */  lwc1       $f10, 0x14($t3)
    /* 717B4 80070BB4 E7AA0004 */  swc1       $f10, 0x4($sp)
    /* 717B8 80070BB8 8FAC0008 */  lw         $t4, 0x8($sp)
    /* 717BC 80070BBC C588FFE8 */  lwc1       $f8, -0x18($t4)
    /* 717C0 80070BC0 E7A80000 */  swc1       $f8, 0x0($sp)
    /* 717C4 80070BC4 3C0D800A */  lui        $t5, %hi(D_800A1C6C)
    /* 717C8 80070BC8 25AD1C6C */  addiu      $t5, $t5, %lo(D_800A1C6C)
    /* 717CC 80070BCC C5B20014 */  lwc1       $f18, 0x14($t5)
    /* 717D0 80070BD0 C7B00000 */  lwc1       $f16, 0x0($sp)
    /* 717D4 80070BD4 3C0E800A */  lui        $t6, %hi(D_800A1C4C)
    /* 717D8 80070BD8 25CE1C4C */  addiu      $t6, $t6, %lo(D_800A1C4C)
    /* 717DC 80070BDC 46128182 */  mul.s      $f6, $f16, $f18
    /* 717E0 80070BE0 C5C40014 */  lwc1       $f4, 0x14($t6)
    /* 717E4 80070BE4 C7AA0004 */  lwc1       $f10, 0x4($sp)
    /* 717E8 80070BE8 8FAF0008 */  lw         $t7, 0x8($sp)
    /* 717EC 80070BEC 460A2202 */  mul.s      $f8, $f4, $f10
    /* 717F0 80070BF0 46083401 */  sub.s      $f16, $f6, $f8
    /* 717F4 80070BF4 E5F0FFE8 */  swc1       $f16, -0x18($t7)
    /* 717F8 80070BF8 3C19800A */  lui        $t9, %hi(D_800A1C4C)
    /* 717FC 80070BFC 27391C4C */  addiu      $t9, $t9, %lo(D_800A1C4C)
    /* 71800 80070C00 C7320014 */  lwc1       $f18, 0x14($t9)
    /* 71804 80070C04 C7A40000 */  lwc1       $f4, 0x0($sp)
    /* 71808 80070C08 3C18800A */  lui        $t8, %hi(D_800A1C6C)
    /* 7180C 80070C0C 27181C6C */  addiu      $t8, $t8, %lo(D_800A1C6C)
    /* 71810 80070C10 46049282 */  mul.s      $f10, $f18, $f4
    /* 71814 80070C14 C7080014 */  lwc1       $f8, 0x14($t8)
    /* 71818 80070C18 C7A60004 */  lwc1       $f6, 0x4($sp)
    /* 7181C 80070C1C 8FA80008 */  lw         $t0, 0x8($sp)
    /* 71820 80070C20 46083402 */  mul.s      $f16, $f6, $f8
    /* 71824 80070C24 46105480 */  add.s      $f18, $f10, $f16
    /* 71828 80070C28 E5120014 */  swc1       $f18, 0x14($t0)
    /* 7182C 80070C2C 8FA90008 */  lw         $t1, 0x8($sp)
    /* 71830 80070C30 C5240018 */  lwc1       $f4, 0x18($t1)
    /* 71834 80070C34 E7A40004 */  swc1       $f4, 0x4($sp)
    /* 71838 80070C38 8FAA0008 */  lw         $t2, 0x8($sp)
    /* 7183C 80070C3C C546FFE4 */  lwc1       $f6, -0x1C($t2)
    /* 71840 80070C40 E7A60000 */  swc1       $f6, 0x0($sp)
    /* 71844 80070C44 3C0B800A */  lui        $t3, %hi(D_800A1C6C)
    /* 71848 80070C48 256B1C6C */  addiu      $t3, $t3, %lo(D_800A1C6C)
    /* 7184C 80070C4C C56A0018 */  lwc1       $f10, 0x18($t3)
    /* 71850 80070C50 C7A80000 */  lwc1       $f8, 0x0($sp)
    /* 71854 80070C54 3C0C800A */  lui        $t4, %hi(D_800A1C4C)
    /* 71858 80070C58 258C1C4C */  addiu      $t4, $t4, %lo(D_800A1C4C)
    /* 7185C 80070C5C 460A4402 */  mul.s      $f16, $f8, $f10
    /* 71860 80070C60 C5920018 */  lwc1       $f18, 0x18($t4)
    /* 71864 80070C64 C7A40004 */  lwc1       $f4, 0x4($sp)
    /* 71868 80070C68 8FAD0008 */  lw         $t5, 0x8($sp)
    /* 7186C 80070C6C 46049182 */  mul.s      $f6, $f18, $f4
    /* 71870 80070C70 46068201 */  sub.s      $f8, $f16, $f6
    /* 71874 80070C74 E5A8FFE4 */  swc1       $f8, -0x1C($t5)
    /* 71878 80070C78 3C0E800A */  lui        $t6, %hi(D_800A1C4C)
    /* 7187C 80070C7C 25CE1C4C */  addiu      $t6, $t6, %lo(D_800A1C4C)
    /* 71880 80070C80 C5CA0018 */  lwc1       $f10, 0x18($t6)
    /* 71884 80070C84 C7B20000 */  lwc1       $f18, 0x0($sp)
    /* 71888 80070C88 3C0F800A */  lui        $t7, %hi(D_800A1C6C)
    /* 7188C 80070C8C 25EF1C6C */  addiu      $t7, $t7, %lo(D_800A1C6C)
    /* 71890 80070C90 46125102 */  mul.s      $f4, $f10, $f18
    /* 71894 80070C94 C5E60018 */  lwc1       $f6, 0x18($t7)
    /* 71898 80070C98 C7B00004 */  lwc1       $f16, 0x4($sp)
    /* 7189C 80070C9C 8FB90008 */  lw         $t9, 0x8($sp)
    /* 718A0 80070CA0 46068202 */  mul.s      $f8, $f16, $f6
    /* 718A4 80070CA4 46082280 */  add.s      $f10, $f4, $f8
    /* 718A8 80070CA8 E72A0018 */  swc1       $f10, 0x18($t9)
    /* 718AC 80070CAC 8FB80008 */  lw         $t8, 0x8($sp)
    /* 718B0 80070CB0 C712001C */  lwc1       $f18, 0x1C($t8)
    /* 718B4 80070CB4 E7B20004 */  swc1       $f18, 0x4($sp)
    /* 718B8 80070CB8 8FA80008 */  lw         $t0, 0x8($sp)
    /* 718BC 80070CBC C510FFE0 */  lwc1       $f16, -0x20($t0)
    /* 718C0 80070CC0 E7B00000 */  swc1       $f16, 0x0($sp)
    /* 718C4 80070CC4 3C09800A */  lui        $t1, %hi(D_800A1C6C)
    /* 718C8 80070CC8 25291C6C */  addiu      $t1, $t1, %lo(D_800A1C6C)
    /* 718CC 80070CCC C524001C */  lwc1       $f4, 0x1C($t1)
    /* 718D0 80070CD0 C7A60000 */  lwc1       $f6, 0x0($sp)
    /* 718D4 80070CD4 3C0A800A */  lui        $t2, %hi(D_800A1C4C)
    /* 718D8 80070CD8 254A1C4C */  addiu      $t2, $t2, %lo(D_800A1C4C)
    /* 718DC 80070CDC 46043202 */  mul.s      $f8, $f6, $f4
    /* 718E0 80070CE0 C54A001C */  lwc1       $f10, 0x1C($t2)
    /* 718E4 80070CE4 C7B20004 */  lwc1       $f18, 0x4($sp)
    /* 718E8 80070CE8 8FAB0008 */  lw         $t3, 0x8($sp)
    /* 718EC 80070CEC 46125402 */  mul.s      $f16, $f10, $f18
    /* 718F0 80070CF0 46104181 */  sub.s      $f6, $f8, $f16
    /* 718F4 80070CF4 E566FFE0 */  swc1       $f6, -0x20($t3)
    /* 718F8 80070CF8 3C0C800A */  lui        $t4, %hi(D_800A1C4C)
    /* 718FC 80070CFC 258C1C4C */  addiu      $t4, $t4, %lo(D_800A1C4C)
    /* 71900 80070D00 C584001C */  lwc1       $f4, 0x1C($t4)
    /* 71904 80070D04 C7AA0000 */  lwc1       $f10, 0x0($sp)
    /* 71908 80070D08 3C0D800A */  lui        $t5, %hi(D_800A1C6C)
    /* 7190C 80070D0C 25AD1C6C */  addiu      $t5, $t5, %lo(D_800A1C6C)
    /* 71910 80070D10 460A2482 */  mul.s      $f18, $f4, $f10
    /* 71914 80070D14 C5B0001C */  lwc1       $f16, 0x1C($t5)
    /* 71918 80070D18 C7A80004 */  lwc1       $f8, 0x4($sp)
    /* 7191C 80070D1C 8FAE0008 */  lw         $t6, 0x8($sp)
    /* 71920 80070D20 46104182 */  mul.s      $f6, $f8, $f16
    /* 71924 80070D24 46069100 */  add.s      $f4, $f18, $f6
    /* 71928 80070D28 E5C4001C */  swc1       $f4, 0x1C($t6)
    /* 7192C 80070D2C 8FAF000C */  lw         $t7, 0xC($sp)
    /* 71930 80070D30 25F90001 */  addiu      $t9, $t7, 0x1
    /* 71934 80070D34 2B210020 */  slti       $at, $t9, 0x20
    /* 71938 80070D38 1420FEF1 */  bnez       $at, .L80070900
    /* 7193C 80070D3C AFB9000C */   sw        $t9, 0xC($sp)
    /* 71940 80070D40 10000003 */  b          .L80070D50
    /* 71944 80070D44 24020001 */   addiu     $v0, $zero, 0x1
    /* 71948 80070D48 10000001 */  b          .L80070D50
    /* 7194C 80070D4C 00000000 */   nop
  .L80070D50:
    /* 71950 80070D50 03E00008 */  jr         $ra
    /* 71954 80070D54 27BD0010 */   addiu     $sp, $sp, 0x10
endlabel mpegReduceAlias

/* Layer 3: reads the side information of a frame. */
glabel mpegReadSideInfo
    /* 71958 80070D58 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 7195C 80070D5C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 71960 80070D60 AFA40038 */  sw         $a0, 0x38($sp)
    /* 71964 80070D64 8FAE0038 */  lw         $t6, 0x38($sp)
    /* 71968 80070D68 8DCF3BA4 */  lw         $t7, 0x3BA4($t6)
    /* 7196C 80070D6C 11E0000E */  beqz       $t7, .L80070DA8
    /* 71970 80070D70 00000000 */   nop
    /* 71974 80070D74 8FB80038 */  lw         $t8, 0x38($sp)
    /* 71978 80070D78 24010003 */  addiu      $at, $zero, 0x3
    /* 7197C 80070D7C 8F193BC0 */  lw         $t9, 0x3BC0($t8)
    /* 71980 80070D80 17210004 */  bne        $t9, $at, .L80070D94
    /* 71984 80070D84 00000000 */   nop
    /* 71988 80070D88 24080011 */  addiu      $t0, $zero, 0x11
    /* 7198C 80070D8C 10000004 */  b          .L80070DA0
    /* 71990 80070D90 AF08206C */   sw        $t0, 0x206C($t8)
  .L80070D94:
    /* 71994 80070D94 8FAA0038 */  lw         $t2, 0x38($sp)
    /* 71998 80070D98 24090020 */  addiu      $t1, $zero, 0x20
    /* 7199C 80070D9C AD49206C */  sw         $t1, 0x206C($t2)
  .L80070DA0:
    /* 719A0 80070DA0 1000000C */  b          .L80070DD4
    /* 719A4 80070DA4 00000000 */   nop
  .L80070DA8:
    /* 719A8 80070DA8 8FAB0038 */  lw         $t3, 0x38($sp)
    /* 719AC 80070DAC 24010003 */  addiu      $at, $zero, 0x3
    /* 719B0 80070DB0 8D6C3BC0 */  lw         $t4, 0x3BC0($t3)
    /* 719B4 80070DB4 15810004 */  bne        $t4, $at, .L80070DC8
    /* 719B8 80070DB8 00000000 */   nop
    /* 719BC 80070DBC 240D0009 */  addiu      $t5, $zero, 0x9
    /* 719C0 80070DC0 10000004 */  b          .L80070DD4
    /* 719C4 80070DC4 AD6D206C */   sw        $t5, 0x206C($t3)
  .L80070DC8:
    /* 719C8 80070DC8 8FAF0038 */  lw         $t7, 0x38($sp)
    /* 719CC 80070DCC 240E0011 */  addiu      $t6, $zero, 0x11
    /* 719D0 80070DD0 ADEE206C */  sw         $t6, 0x206C($t7)
  .L80070DD4:
    /* 719D4 80070DD4 8FB90038 */  lw         $t9, 0x38($sp)
    /* 719D8 80070DD8 2407FFFF */  addiu      $a3, $zero, -0x1
    /* 719DC 80070DDC 8F282068 */  lw         $t0, 0x2068($t9)
    /* 719E0 80070DE0 8F240000 */  lw         $a0, 0x0($t9)
    /* 719E4 80070DE4 8F26206C */  lw         $a2, 0x206C($t9)
    /* 719E8 80070DE8 03282821 */  addu       $a1, $t9, $t0
    /* 719EC 80070DEC 8F390004 */  lw         $t9, 0x4($t9)
    /* 719F0 80070DF0 24A52024 */  addiu      $a1, $a1, 0x2024
    /* 719F4 80070DF4 0320F809 */  jalr       $t9
    /* 719F8 80070DF8 00000000 */   nop
    /* 719FC 80070DFC AFA20034 */  sw         $v0, 0x34($sp)
    /* 71A00 80070E00 8FB80038 */  lw         $t8, 0x38($sp)
    /* 71A04 80070E04 8FAA0034 */  lw         $t2, 0x34($sp)
    /* 71A08 80070E08 8F09206C */  lw         $t1, 0x206C($t8)
    /* 71A0C 80070E0C 112A0003 */  beq        $t1, $t2, .L80070E1C
    /* 71A10 80070E10 00000000 */   nop
    /* 71A14 80070E14 10000205 */  b          .L8007162C
    /* 71A18 80070E18 00001025 */   or        $v0, $zero, $zero
  .L80070E1C:
    /* 71A1C 80070E1C 8FAC0038 */  lw         $t4, 0x38($sp)
    /* 71A20 80070E20 8D8D0018 */  lw         $t5, 0x18($t4)
    /* 71A24 80070E24 8D8B206C */  lw         $t3, 0x206C($t4)
    /* 71A28 80070E28 01AB7021 */  addu       $t6, $t5, $t3
    /* 71A2C 80070E2C AD8E0018 */  sw         $t6, 0x18($t4)
    /* 71A30 80070E30 8FAF0038 */  lw         $t7, 0x38($sp)
    /* 71A34 80070E34 24010003 */  addiu      $at, $zero, 0x3
    /* 71A38 80070E38 8DE83BC0 */  lw         $t0, 0x3BC0($t7)
    /* 71A3C 80070E3C 15010004 */  bne        $t0, $at, .L80070E50
    /* 71A40 80070E40 00000000 */   nop
    /* 71A44 80070E44 24190001 */  addiu      $t9, $zero, 0x1
    /* 71A48 80070E48 10000004 */  b          .L80070E5C
    /* 71A4C 80070E4C ADF93F8C */   sw        $t9, 0x3F8C($t7)
  .L80070E50:
    /* 71A50 80070E50 8FA90038 */  lw         $t1, 0x38($sp)
    /* 71A54 80070E54 24180002 */  addiu      $t8, $zero, 0x2
    /* 71A58 80070E58 AD383F8C */  sw         $t8, 0x3F8C($t1)
  .L80070E5C:
    /* 71A5C 80070E5C 8FAA0038 */  lw         $t2, 0x38($sp)
    /* 71A60 80070E60 8D4D3BA4 */  lw         $t5, 0x3BA4($t2)
    /* 71A64 80070E64 11A00004 */  beqz       $t5, .L80070E78
    /* 71A68 80070E68 00000000 */   nop
    /* 71A6C 80070E6C 240B0002 */  addiu      $t3, $zero, 0x2
    /* 71A70 80070E70 10000004 */  b          .L80070E84
    /* 71A74 80070E74 AD4B3F90 */   sw        $t3, 0x3F90($t2)
  .L80070E78:
    /* 71A78 80070E78 8FAC0038 */  lw         $t4, 0x38($sp)
    /* 71A7C 80070E7C 240E0001 */  addiu      $t6, $zero, 0x1
    /* 71A80 80070E80 AD8E3F90 */  sw         $t6, 0x3F90($t4)
  .L80070E84:
    /* 71A84 80070E84 8FA80038 */  lw         $t0, 0x38($sp)
    /* 71A88 80070E88 8D193BA4 */  lw         $t9, 0x3BA4($t0)
    /* 71A8C 80070E8C 1320001A */  beqz       $t9, .L80070EF8
    /* 71A90 80070E90 00000000 */   nop
    /* 71A94 80070E94 8FAF0038 */  lw         $t7, 0x38($sp)
    /* 71A98 80070E98 24060009 */  addiu      $a2, $zero, 0x9
    /* 71A9C 80070E9C 25E42024 */  addiu      $a0, $t7, 0x2024
    /* 71AA0 80070EA0 0C01DF3B */  jal        func_80077CEC
    /* 71AA4 80070EA4 25E52064 */   addiu     $a1, $t7, 0x2064
    /* 71AA8 80070EA8 8FB80038 */  lw         $t8, 0x38($sp)
    /* 71AAC 80070EAC AF023BF4 */  sw         $v0, 0x3BF4($t8)
    /* 71AB0 80070EB0 8FA90038 */  lw         $t1, 0x38($sp)
    /* 71AB4 80070EB4 24010001 */  addiu      $at, $zero, 0x1
    /* 71AB8 80070EB8 8D2D3F8C */  lw         $t5, 0x3F8C($t1)
    /* 71ABC 80070EBC 15A10007 */  bne        $t5, $at, .L80070EDC
    /* 71AC0 80070EC0 00000000 */   nop
    /* 71AC4 80070EC4 25242024 */  addiu      $a0, $t1, 0x2024
    /* 71AC8 80070EC8 25252064 */  addiu      $a1, $t1, 0x2064
    /* 71ACC 80070ECC 0C01DF3B */  jal        func_80077CEC
    /* 71AD0 80070ED0 24060005 */   addiu     $a2, $zero, 0x5
    /* 71AD4 80070ED4 10000006 */  b          .L80070EF0
    /* 71AD8 80070ED8 00000000 */   nop
  .L80070EDC:
    /* 71ADC 80070EDC 8FAB0038 */  lw         $t3, 0x38($sp)
    /* 71AE0 80070EE0 24060003 */  addiu      $a2, $zero, 0x3
    /* 71AE4 80070EE4 25642024 */  addiu      $a0, $t3, 0x2024
    /* 71AE8 80070EE8 0C01DF3B */  jal        func_80077CEC
    /* 71AEC 80070EEC 25652064 */   addiu     $a1, $t3, 0x2064
  .L80070EF0:
    /* 71AF0 80070EF0 10000018 */  b          .L80070F54
    /* 71AF4 80070EF4 00000000 */   nop
  .L80070EF8:
    /* 71AF8 80070EF8 8FAA0038 */  lw         $t2, 0x38($sp)
    /* 71AFC 80070EFC 24060008 */  addiu      $a2, $zero, 0x8
    /* 71B00 80070F00 25442024 */  addiu      $a0, $t2, 0x2024
    /* 71B04 80070F04 0C01DF3B */  jal        func_80077CEC
    /* 71B08 80070F08 25452064 */   addiu     $a1, $t2, 0x2064
    /* 71B0C 80070F0C 8FAE0038 */  lw         $t6, 0x38($sp)
    /* 71B10 80070F10 ADC23BF4 */  sw         $v0, 0x3BF4($t6)
    /* 71B14 80070F14 8FAC0038 */  lw         $t4, 0x38($sp)
    /* 71B18 80070F18 24010001 */  addiu      $at, $zero, 0x1
    /* 71B1C 80070F1C 8D883F8C */  lw         $t0, 0x3F8C($t4)
    /* 71B20 80070F20 15010007 */  bne        $t0, $at, .L80070F40
    /* 71B24 80070F24 00000000 */   nop
    /* 71B28 80070F28 25842024 */  addiu      $a0, $t4, 0x2024
    /* 71B2C 80070F2C 25852064 */  addiu      $a1, $t4, 0x2064
    /* 71B30 80070F30 0C01DF3B */  jal        func_80077CEC
    /* 71B34 80070F34 24060001 */   addiu     $a2, $zero, 0x1
    /* 71B38 80070F38 10000006 */  b          .L80070F54
    /* 71B3C 80070F3C 00000000 */   nop
  .L80070F40:
    /* 71B40 80070F40 8FB90038 */  lw         $t9, 0x38($sp)
    /* 71B44 80070F44 24060002 */  addiu      $a2, $zero, 0x2
    /* 71B48 80070F48 27242024 */  addiu      $a0, $t9, 0x2024
    /* 71B4C 80070F4C 0C01DF3B */  jal        func_80077CEC
    /* 71B50 80070F50 27252064 */   addiu     $a1, $t9, 0x2064
  .L80070F54:
    /* 71B54 80070F54 8FAF0038 */  lw         $t7, 0x38($sp)
    /* 71B58 80070F58 8DF83BA4 */  lw         $t8, 0x3BA4($t7)
    /* 71B5C 80070F5C 13000021 */  beqz       $t8, .L80070FE4
    /* 71B60 80070F60 00000000 */   nop
    /* 71B64 80070F64 8FAD0038 */  lw         $t5, 0x38($sp)
    /* 71B68 80070F68 AFA00030 */  sw         $zero, 0x30($sp)
    /* 71B6C 80070F6C 8DA93F8C */  lw         $t1, 0x3F8C($t5)
    /* 71B70 80070F70 1920001C */  blez       $t1, .L80070FE4
    /* 71B74 80070F74 00000000 */   nop
  .L80070F78:
    /* 71B78 80070F78 AFA0002C */  sw         $zero, 0x2C($sp)
  .L80070F7C:
    /* 71B7C 80070F7C 8FAB0038 */  lw         $t3, 0x38($sp)
    /* 71B80 80070F80 24060001 */  addiu      $a2, $zero, 0x1
    /* 71B84 80070F84 25642024 */  addiu      $a0, $t3, 0x2024
    /* 71B88 80070F88 0C01DF3B */  jal        func_80077CEC
    /* 71B8C 80070F8C 25652064 */   addiu     $a1, $t3, 0x2064
    /* 71B90 80070F90 8FAE0030 */  lw         $t6, 0x30($sp)
    /* 71B94 80070F94 8FAA0038 */  lw         $t2, 0x38($sp)
    /* 71B98 80070F98 8FB9002C */  lw         $t9, 0x2C($sp)
    /* 71B9C 80070F9C 000E41C0 */  sll        $t0, $t6, 7
    /* 71BA0 80070FA0 01486021 */  addu       $t4, $t2, $t0
    /* 71BA4 80070FA4 00197880 */  sll        $t7, $t9, 2
    /* 71BA8 80070FA8 018FC021 */  addu       $t8, $t4, $t7
    /* 71BAC 80070FAC AF023BF8 */  sw         $v0, 0x3BF8($t8)
    /* 71BB0 80070FB0 8FAD002C */  lw         $t5, 0x2C($sp)
    /* 71BB4 80070FB4 25A90001 */  addiu      $t1, $t5, 0x1
    /* 71BB8 80070FB8 29210004 */  slti       $at, $t1, 0x4
    /* 71BBC 80070FBC 1420FFEF */  bnez       $at, .L80070F7C
    /* 71BC0 80070FC0 AFA9002C */   sw        $t1, 0x2C($sp)
    /* 71BC4 80070FC4 8FAB0030 */  lw         $t3, 0x30($sp)
    /* 71BC8 80070FC8 8FAA0038 */  lw         $t2, 0x38($sp)
    /* 71BCC 80070FCC 256E0001 */  addiu      $t6, $t3, 0x1
    /* 71BD0 80070FD0 AFAE0030 */  sw         $t6, 0x30($sp)
    /* 71BD4 80070FD4 8D483F8C */  lw         $t0, 0x3F8C($t2)
    /* 71BD8 80070FD8 01C8082A */  slt        $at, $t6, $t0
    /* 71BDC 80070FDC 1420FFE6 */  bnez       $at, .L80070F78
    /* 71BE0 80070FE0 00000000 */   nop
  .L80070FE4:
    /* 71BE4 80070FE4 8FB90038 */  lw         $t9, 0x38($sp)
    /* 71BE8 80070FE8 8F2C3BA4 */  lw         $t4, 0x3BA4($t9)
    /* 71BEC 80070FEC 11800004 */  beqz       $t4, .L80071000
    /* 71BF0 80070FF0 00000000 */   nop
    /* 71BF4 80070FF4 240F0004 */  addiu      $t7, $zero, 0x4
    /* 71BF8 80070FF8 10000003 */  b          .L80071008
    /* 71BFC 80070FFC AFAF0028 */   sw        $t7, 0x28($sp)
  .L80071000:
    /* 71C00 80071000 24180009 */  addiu      $t8, $zero, 0x9
    /* 71C04 80071004 AFB80028 */  sw         $t8, 0x28($sp)
  .L80071008:
    /* 71C08 80071008 8FAD0038 */  lw         $t5, 0x38($sp)
    /* 71C0C 8007100C AFA00024 */  sw         $zero, 0x24($sp)
    /* 71C10 80071010 8DA93F90 */  lw         $t1, 0x3F90($t5)
    /* 71C14 80071014 19200138 */  blez       $t1, .L800714F8
    /* 71C18 80071018 00000000 */   nop
  .L8007101C:
    /* 71C1C 8007101C 8FAB0038 */  lw         $t3, 0x38($sp)
    /* 71C20 80071020 AFA00030 */  sw         $zero, 0x30($sp)
    /* 71C24 80071024 8D6A3F8C */  lw         $t2, 0x3F8C($t3)
    /* 71C28 80071028 1940012B */  blez       $t2, .L800714D8
    /* 71C2C 8007102C 00000000 */   nop
  .L80071030:
    /* 71C30 80071030 8FAE0038 */  lw         $t6, 0x38($sp)
    /* 71C34 80071034 2406000C */  addiu      $a2, $zero, 0xC
    /* 71C38 80071038 25C42024 */  addiu      $a0, $t6, 0x2024
    /* 71C3C 8007103C 0C01DF3B */  jal        func_80077CEC
    /* 71C40 80071040 25C52064 */   addiu     $a1, $t6, 0x2064
    /* 71C44 80071044 8FB90024 */  lw         $t9, 0x24($sp)
    /* 71C48 80071048 8FA80038 */  lw         $t0, 0x38($sp)
    /* 71C4C 8007104C 8FB80030 */  lw         $t8, 0x30($sp)
    /* 71C50 80071050 00196080 */  sll        $t4, $t9, 2
    /* 71C54 80071054 010C7821 */  addu       $t7, $t0, $t4
    /* 71C58 80071058 00186880 */  sll        $t5, $t8, 2
    /* 71C5C 8007105C 01ED4821 */  addu       $t1, $t7, $t5
    /* 71C60 80071060 AD223C78 */  sw         $v0, 0x3C78($t1)
    /* 71C64 80071064 8FAB0038 */  lw         $t3, 0x38($sp)
    /* 71C68 80071068 24060009 */  addiu      $a2, $zero, 0x9
    /* 71C6C 8007106C 25642024 */  addiu      $a0, $t3, 0x2024
    /* 71C70 80071070 0C01DF3B */  jal        func_80077CEC
    /* 71C74 80071074 25652064 */   addiu     $a1, $t3, 0x2064
    /* 71C78 80071078 8FAE0024 */  lw         $t6, 0x24($sp)
    /* 71C7C 8007107C 8FAA0038 */  lw         $t2, 0x38($sp)
    /* 71C80 80071080 8FAC0030 */  lw         $t4, 0x30($sp)
    /* 71C84 80071084 000EC880 */  sll        $t9, $t6, 2
    /* 71C88 80071088 01594021 */  addu       $t0, $t2, $t9
    /* 71C8C 8007108C 000CC080 */  sll        $t8, $t4, 2
    /* 71C90 80071090 01187821 */  addu       $t7, $t0, $t8
    /* 71C94 80071094 ADE23C80 */  sw         $v0, 0x3C80($t7)
    /* 71C98 80071098 8FAD0038 */  lw         $t5, 0x38($sp)
    /* 71C9C 8007109C 24060008 */  addiu      $a2, $zero, 0x8
    /* 71CA0 800710A0 25A42024 */  addiu      $a0, $t5, 0x2024
    /* 71CA4 800710A4 0C01DF3B */  jal        func_80077CEC
    /* 71CA8 800710A8 25A52064 */   addiu     $a1, $t5, 0x2064
    /* 71CAC 800710AC 8FAB0024 */  lw         $t3, 0x24($sp)
    /* 71CB0 800710B0 8FA90038 */  lw         $t1, 0x38($sp)
    /* 71CB4 800710B4 8FB90030 */  lw         $t9, 0x30($sp)
    /* 71CB8 800710B8 000B7080 */  sll        $t6, $t3, 2
    /* 71CBC 800710BC 012E5021 */  addu       $t2, $t1, $t6
    /* 71CC0 800710C0 00196080 */  sll        $t4, $t9, 2
    /* 71CC4 800710C4 014C4021 */  addu       $t0, $t2, $t4
    /* 71CC8 800710C8 AD023C88 */  sw         $v0, 0x3C88($t0)
    /* 71CCC 800710CC 8FB80028 */  lw         $t8, 0x28($sp)
    /* 71CD0 800710D0 1300000F */  beqz       $t8, .L80071110
    /* 71CD4 800710D4 00000000 */   nop
    /* 71CD8 800710D8 8FAF0038 */  lw         $t7, 0x38($sp)
    /* 71CDC 800710DC 03003025 */  or         $a2, $t8, $zero
    /* 71CE0 800710E0 25E42024 */  addiu      $a0, $t7, 0x2024
    /* 71CE4 800710E4 0C01DF3B */  jal        func_80077CEC
    /* 71CE8 800710E8 25E52064 */   addiu     $a1, $t7, 0x2064
    /* 71CEC 800710EC 8FAB0024 */  lw         $t3, 0x24($sp)
    /* 71CF0 800710F0 8FAD0038 */  lw         $t5, 0x38($sp)
    /* 71CF4 800710F4 8FB90030 */  lw         $t9, 0x30($sp)
    /* 71CF8 800710F8 000B4880 */  sll        $t1, $t3, 2
    /* 71CFC 800710FC 01A97021 */  addu       $t6, $t5, $t1
    /* 71D00 80071100 00195080 */  sll        $t2, $t9, 2
    /* 71D04 80071104 01CA6021 */  addu       $t4, $t6, $t2
    /* 71D08 80071108 10000009 */  b          .L80071130
    /* 71D0C 8007110C AD823C90 */   sw        $v0, 0x3C90($t4)
  .L80071110:
    /* 71D10 80071110 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 71D14 80071114 8FA80038 */  lw         $t0, 0x38($sp)
    /* 71D18 80071118 8FAD0030 */  lw         $t5, 0x30($sp)
    /* 71D1C 8007111C 000FC080 */  sll        $t8, $t7, 2
    /* 71D20 80071120 01185821 */  addu       $t3, $t0, $t8
    /* 71D24 80071124 000D4880 */  sll        $t1, $t5, 2
    /* 71D28 80071128 0169C821 */  addu       $t9, $t3, $t1
    /* 71D2C 8007112C AF203C90 */  sw         $zero, 0x3C90($t9)
  .L80071130:
    /* 71D30 80071130 8FAE0038 */  lw         $t6, 0x38($sp)
    /* 71D34 80071134 24060001 */  addiu      $a2, $zero, 0x1
    /* 71D38 80071138 25C42024 */  addiu      $a0, $t6, 0x2024
    /* 71D3C 8007113C 0C01DF3B */  jal        func_80077CEC
    /* 71D40 80071140 25C52064 */   addiu     $a1, $t6, 0x2064
    /* 71D44 80071144 8FAC0024 */  lw         $t4, 0x24($sp)
    /* 71D48 80071148 8FAA0038 */  lw         $t2, 0x38($sp)
    /* 71D4C 8007114C 8FB80030 */  lw         $t8, 0x30($sp)
    /* 71D50 80071150 000C7880 */  sll        $t7, $t4, 2
    /* 71D54 80071154 014F4021 */  addu       $t0, $t2, $t7
    /* 71D58 80071158 00186880 */  sll        $t5, $t8, 2
    /* 71D5C 8007115C 010D5821 */  addu       $t3, $t0, $t5
    /* 71D60 80071160 AD623C98 */  sw         $v0, 0x3C98($t3)
    /* 71D64 80071164 8FB90024 */  lw         $t9, 0x24($sp)
    /* 71D68 80071168 8FA90038 */  lw         $t1, 0x38($sp)
    /* 71D6C 8007116C 8FAA0030 */  lw         $t2, 0x30($sp)
    /* 71D70 80071170 00197080 */  sll        $t6, $t9, 2
    /* 71D74 80071174 012E6021 */  addu       $t4, $t1, $t6
    /* 71D78 80071178 000A7880 */  sll        $t7, $t2, 2
    /* 71D7C 8007117C 018FC021 */  addu       $t8, $t4, $t7
    /* 71D80 80071180 8F083C98 */  lw         $t0, 0x3C98($t8)
    /* 71D84 80071184 1100005D */  beqz       $t0, .L800712FC
    /* 71D88 80071188 00000000 */   nop
    /* 71D8C 8007118C 8FAD0038 */  lw         $t5, 0x38($sp)
    /* 71D90 80071190 24060002 */  addiu      $a2, $zero, 0x2
    /* 71D94 80071194 25A42024 */  addiu      $a0, $t5, 0x2024
    /* 71D98 80071198 0C01DF3B */  jal        func_80077CEC
    /* 71D9C 8007119C 25A52064 */   addiu     $a1, $t5, 0x2064
    /* 71DA0 800711A0 8FB90024 */  lw         $t9, 0x24($sp)
    /* 71DA4 800711A4 8FAB0038 */  lw         $t3, 0x38($sp)
    /* 71DA8 800711A8 8FAA0030 */  lw         $t2, 0x30($sp)
    /* 71DAC 800711AC 00194880 */  sll        $t1, $t9, 2
    /* 71DB0 800711B0 01697021 */  addu       $t6, $t3, $t1
    /* 71DB4 800711B4 000A6080 */  sll        $t4, $t2, 2
    /* 71DB8 800711B8 01CC7821 */  addu       $t7, $t6, $t4
    /* 71DBC 800711BC ADE23CA0 */  sw         $v0, 0x3CA0($t7)
    /* 71DC0 800711C0 8FB80038 */  lw         $t8, 0x38($sp)
    /* 71DC4 800711C4 24060001 */  addiu      $a2, $zero, 0x1
    /* 71DC8 800711C8 27042024 */  addiu      $a0, $t8, 0x2024
    /* 71DCC 800711CC 0C01DF3B */  jal        func_80077CEC
    /* 71DD0 800711D0 27052064 */   addiu     $a1, $t8, 0x2064
    /* 71DD4 800711D4 8FAD0024 */  lw         $t5, 0x24($sp)
    /* 71DD8 800711D8 8FA80038 */  lw         $t0, 0x38($sp)
    /* 71DDC 800711DC 8FA90030 */  lw         $t1, 0x30($sp)
    /* 71DE0 800711E0 000DC880 */  sll        $t9, $t5, 2
    /* 71DE4 800711E4 01195821 */  addu       $t3, $t0, $t9
    /* 71DE8 800711E8 00095080 */  sll        $t2, $t1, 2
    /* 71DEC 800711EC 016A7021 */  addu       $t6, $t3, $t2
    /* 71DF0 800711F0 ADC23CA8 */  sw         $v0, 0x3CA8($t6)
    /* 71DF4 800711F4 AFA00020 */  sw         $zero, 0x20($sp)
  .L800711F8:
    /* 71DF8 800711F8 8FAC0038 */  lw         $t4, 0x38($sp)
    /* 71DFC 800711FC 24060005 */  addiu      $a2, $zero, 0x5
    /* 71E00 80071200 25842024 */  addiu      $a0, $t4, 0x2024
    /* 71E04 80071204 0C01DF3B */  jal        func_80077CEC
    /* 71E08 80071208 25852064 */   addiu     $a1, $t4, 0x2064
    /* 71E0C 8007120C 8FB80024 */  lw         $t8, 0x24($sp)
    /* 71E10 80071210 8FB90030 */  lw         $t9, 0x30($sp)
    /* 71E14 80071214 8FAF0038 */  lw         $t7, 0x38($sp)
    /* 71E18 80071218 00186880 */  sll        $t5, $t8, 2
    /* 71E1C 8007121C 8FAA0020 */  lw         $t2, 0x20($sp)
    /* 71E20 80071220 01B86823 */  subu       $t5, $t5, $t8
    /* 71E24 80071224 00194880 */  sll        $t1, $t9, 2
    /* 71E28 80071228 000D6880 */  sll        $t5, $t5, 2
    /* 71E2C 8007122C 01394823 */  subu       $t1, $t1, $t9
    /* 71E30 80071230 00094880 */  sll        $t1, $t1, 2
    /* 71E34 80071234 01ED4021 */  addu       $t0, $t7, $t5
    /* 71E38 80071238 01095821 */  addu       $t3, $t0, $t1
    /* 71E3C 8007123C 000A7080 */  sll        $t6, $t2, 2
    /* 71E40 80071240 016E6021 */  addu       $t4, $t3, $t6
    /* 71E44 80071244 AD823CB0 */  sw         $v0, 0x3CB0($t4)
    /* 71E48 80071248 8FB80020 */  lw         $t8, 0x20($sp)
    /* 71E4C 8007124C 270F0001 */  addiu      $t7, $t8, 0x1
    /* 71E50 80071250 29E10002 */  slti       $at, $t7, 0x2
    /* 71E54 80071254 1420FFE8 */  bnez       $at, .L800711F8
    /* 71E58 80071258 AFAF0020 */   sw        $t7, 0x20($sp)
    /* 71E5C 8007125C 8FB90024 */  lw         $t9, 0x24($sp)
    /* 71E60 80071260 8FAA0030 */  lw         $t2, 0x30($sp)
    /* 71E64 80071264 8FAD0038 */  lw         $t5, 0x38($sp)
    /* 71E68 80071268 00194080 */  sll        $t0, $t9, 2
    /* 71E6C 8007126C 01194023 */  subu       $t0, $t0, $t9
    /* 71E70 80071270 000A5880 */  sll        $t3, $t2, 2
    /* 71E74 80071274 00084080 */  sll        $t0, $t0, 2
    /* 71E78 80071278 016A5823 */  subu       $t3, $t3, $t2
    /* 71E7C 8007127C 000B5880 */  sll        $t3, $t3, 2
    /* 71E80 80071280 01A84821 */  addu       $t1, $t5, $t0
    /* 71E84 80071284 012B7021 */  addu       $t6, $t1, $t3
    /* 71E88 80071288 ADC03CB8 */  sw         $zero, 0x3CB8($t6)
    /* 71E8C 8007128C AFA0001C */  sw         $zero, 0x1C($sp)
  .L80071290:
    /* 71E90 80071290 8FAC0038 */  lw         $t4, 0x38($sp)
    /* 71E94 80071294 24060003 */  addiu      $a2, $zero, 0x3
    /* 71E98 80071298 25842024 */  addiu      $a0, $t4, 0x2024
    /* 71E9C 8007129C 0C01DF3B */  jal        func_80077CEC
    /* 71EA0 800712A0 25852064 */   addiu     $a1, $t4, 0x2064
    /* 71EA4 800712A4 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 71EA8 800712A8 8FA80030 */  lw         $t0, 0x30($sp)
    /* 71EAC 800712AC 8FB80038 */  lw         $t8, 0x38($sp)
    /* 71EB0 800712B0 000FC880 */  sll        $t9, $t7, 2
    /* 71EB4 800712B4 8FAB001C */  lw         $t3, 0x1C($sp)
    /* 71EB8 800712B8 032FC823 */  subu       $t9, $t9, $t7
    /* 71EBC 800712BC 00085080 */  sll        $t2, $t0, 2
    /* 71EC0 800712C0 0019C880 */  sll        $t9, $t9, 2
    /* 71EC4 800712C4 01485023 */  subu       $t2, $t2, $t0
    /* 71EC8 800712C8 000A5080 */  sll        $t2, $t2, 2
    /* 71ECC 800712CC 03196821 */  addu       $t5, $t8, $t9
    /* 71ED0 800712D0 01AA4821 */  addu       $t1, $t5, $t2
    /* 71ED4 800712D4 000B7080 */  sll        $t6, $t3, 2
    /* 71ED8 800712D8 012E6021 */  addu       $t4, $t1, $t6
    /* 71EDC 800712DC AD823CC8 */  sw         $v0, 0x3CC8($t4)
    /* 71EE0 800712E0 8FAF001C */  lw         $t7, 0x1C($sp)
    /* 71EE4 800712E4 25F80001 */  addiu      $t8, $t7, 0x1
    /* 71EE8 800712E8 2B010003 */  slti       $at, $t8, 0x3
    /* 71EEC 800712EC 1420FFE8 */  bnez       $at, .L80071290
    /* 71EF0 800712F0 AFB8001C */   sw        $t8, 0x1C($sp)
    /* 71EF4 800712F4 10000045 */  b          .L8007140C
    /* 71EF8 800712F8 00000000 */   nop
  .L800712FC:
    /* 71EFC 800712FC 8FA80024 */  lw         $t0, 0x24($sp)
    /* 71F00 80071300 8FB90038 */  lw         $t9, 0x38($sp)
    /* 71F04 80071304 8FAB0030 */  lw         $t3, 0x30($sp)
    /* 71F08 80071308 00086880 */  sll        $t5, $t0, 2
    /* 71F0C 8007130C 032D5021 */  addu       $t2, $t9, $t5
    /* 71F10 80071310 000B4880 */  sll        $t1, $t3, 2
    /* 71F14 80071314 01497021 */  addu       $t6, $t2, $t1
    /* 71F18 80071318 ADC03CA0 */  sw         $zero, 0x3CA0($t6)
    /* 71F1C 8007131C 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 71F20 80071320 8FAC0038 */  lw         $t4, 0x38($sp)
    /* 71F24 80071324 8FB90030 */  lw         $t9, 0x30($sp)
    /* 71F28 80071328 000FC080 */  sll        $t8, $t7, 2
    /* 71F2C 8007132C 01984021 */  addu       $t0, $t4, $t8
    /* 71F30 80071330 00196880 */  sll        $t5, $t9, 2
    /* 71F34 80071334 010D5821 */  addu       $t3, $t0, $t5
    /* 71F38 80071338 AD603CA8 */  sw         $zero, 0x3CA8($t3)
    /* 71F3C 8007133C AFA00020 */  sw         $zero, 0x20($sp)
  .L80071340:
    /* 71F40 80071340 8FAA0038 */  lw         $t2, 0x38($sp)
    /* 71F44 80071344 24060005 */  addiu      $a2, $zero, 0x5
    /* 71F48 80071348 25442024 */  addiu      $a0, $t2, 0x2024
    /* 71F4C 8007134C 0C01DF3B */  jal        func_80077CEC
    /* 71F50 80071350 25452064 */   addiu     $a1, $t2, 0x2064
    /* 71F54 80071354 8FAE0024 */  lw         $t6, 0x24($sp)
    /* 71F58 80071358 8FB80030 */  lw         $t8, 0x30($sp)
    /* 71F5C 8007135C 8FA90038 */  lw         $t1, 0x38($sp)
    /* 71F60 80071360 000E7880 */  sll        $t7, $t6, 2
    /* 71F64 80071364 8FAD0020 */  lw         $t5, 0x20($sp)
    /* 71F68 80071368 01EE7823 */  subu       $t7, $t7, $t6
    /* 71F6C 8007136C 0018C880 */  sll        $t9, $t8, 2
    /* 71F70 80071370 000F7880 */  sll        $t7, $t7, 2
    /* 71F74 80071374 0338C823 */  subu       $t9, $t9, $t8
    /* 71F78 80071378 0019C880 */  sll        $t9, $t9, 2
    /* 71F7C 8007137C 012F6021 */  addu       $t4, $t1, $t7
    /* 71F80 80071380 01994021 */  addu       $t0, $t4, $t9
    /* 71F84 80071384 000D5880 */  sll        $t3, $t5, 2
    /* 71F88 80071388 010B5021 */  addu       $t2, $t0, $t3
    /* 71F8C 8007138C AD423CB0 */  sw         $v0, 0x3CB0($t2)
    /* 71F90 80071390 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 71F94 80071394 25C90001 */  addiu      $t1, $t6, 0x1
    /* 71F98 80071398 29210003 */  slti       $at, $t1, 0x3
    /* 71F9C 8007139C 1420FFE8 */  bnez       $at, .L80071340
    /* 71FA0 800713A0 AFA90020 */   sw        $t1, 0x20($sp)
    /* 71FA4 800713A4 8FAF0038 */  lw         $t7, 0x38($sp)
    /* 71FA8 800713A8 24060004 */  addiu      $a2, $zero, 0x4
    /* 71FAC 800713AC 25E42024 */  addiu      $a0, $t7, 0x2024
    /* 71FB0 800713B0 0C01DF3B */  jal        func_80077CEC
    /* 71FB4 800713B4 25E52064 */   addiu     $a1, $t7, 0x2064
    /* 71FB8 800713B8 8FAC0024 */  lw         $t4, 0x24($sp)
    /* 71FBC 800713BC 8FB80038 */  lw         $t8, 0x38($sp)
    /* 71FC0 800713C0 8FA80030 */  lw         $t0, 0x30($sp)
    /* 71FC4 800713C4 000CC880 */  sll        $t9, $t4, 2
    /* 71FC8 800713C8 03196821 */  addu       $t5, $t8, $t9
    /* 71FCC 800713CC 00085880 */  sll        $t3, $t0, 2
    /* 71FD0 800713D0 01AB5021 */  addu       $t2, $t5, $t3
    /* 71FD4 800713D4 AD423CE0 */  sw         $v0, 0x3CE0($t2)
    /* 71FD8 800713D8 8FAE0038 */  lw         $t6, 0x38($sp)
    /* 71FDC 800713DC 24060003 */  addiu      $a2, $zero, 0x3
    /* 71FE0 800713E0 25C42024 */  addiu      $a0, $t6, 0x2024
    /* 71FE4 800713E4 0C01DF3B */  jal        func_80077CEC
    /* 71FE8 800713E8 25C52064 */   addiu     $a1, $t6, 0x2064
    /* 71FEC 800713EC 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 71FF0 800713F0 8FA90038 */  lw         $t1, 0x38($sp)
    /* 71FF4 800713F4 8FB90030 */  lw         $t9, 0x30($sp)
    /* 71FF8 800713F8 000F6080 */  sll        $t4, $t7, 2
    /* 71FFC 800713FC 012CC021 */  addu       $t8, $t1, $t4
    /* 72000 80071400 00194080 */  sll        $t0, $t9, 2
    /* 72004 80071404 03086821 */  addu       $t5, $t8, $t0
    /* 72008 80071408 ADA23CE8 */  sw         $v0, 0x3CE8($t5)
  .L8007140C:
    /* 7200C 8007140C 8FAB0038 */  lw         $t3, 0x38($sp)
    /* 72010 80071410 8D6A3BA4 */  lw         $t2, 0x3BA4($t3)
    /* 72014 80071414 1140000E */  beqz       $t2, .L80071450
    /* 72018 80071418 00000000 */   nop
    /* 7201C 8007141C 8FAE0038 */  lw         $t6, 0x38($sp)
    /* 72020 80071420 24060001 */  addiu      $a2, $zero, 0x1
    /* 72024 80071424 25C42024 */  addiu      $a0, $t6, 0x2024
    /* 72028 80071428 0C01DF3B */  jal        func_80077CEC
    /* 7202C 8007142C 25C52064 */   addiu     $a1, $t6, 0x2064
    /* 72030 80071430 8FA90024 */  lw         $t1, 0x24($sp)
    /* 72034 80071434 8FAF0038 */  lw         $t7, 0x38($sp)
    /* 72038 80071438 8FB80030 */  lw         $t8, 0x30($sp)
    /* 7203C 8007143C 00096080 */  sll        $t4, $t1, 2
    /* 72040 80071440 01ECC821 */  addu       $t9, $t7, $t4
    /* 72044 80071444 00184080 */  sll        $t0, $t8, 2
    /* 72048 80071448 03286821 */  addu       $t5, $t9, $t0
    /* 7204C 8007144C ADA23CF0 */  sw         $v0, 0x3CF0($t5)
  .L80071450:
    /* 72050 80071450 8FAB0038 */  lw         $t3, 0x38($sp)
    /* 72054 80071454 24060001 */  addiu      $a2, $zero, 0x1
    /* 72058 80071458 25642024 */  addiu      $a0, $t3, 0x2024
    /* 7205C 8007145C 0C01DF3B */  jal        func_80077CEC
    /* 72060 80071460 25652064 */   addiu     $a1, $t3, 0x2064
    /* 72064 80071464 8FAE0024 */  lw         $t6, 0x24($sp)
    /* 72068 80071468 8FAA0038 */  lw         $t2, 0x38($sp)
    /* 7206C 8007146C 8FAC0030 */  lw         $t4, 0x30($sp)
    /* 72070 80071470 000E4880 */  sll        $t1, $t6, 2
    /* 72074 80071474 01497821 */  addu       $t7, $t2, $t1
    /* 72078 80071478 000CC080 */  sll        $t8, $t4, 2
    /* 7207C 8007147C 01F8C821 */  addu       $t9, $t7, $t8
    /* 72080 80071480 AF223CF8 */  sw         $v0, 0x3CF8($t9)
    /* 72084 80071484 8FA80038 */  lw         $t0, 0x38($sp)
    /* 72088 80071488 24060001 */  addiu      $a2, $zero, 0x1
    /* 7208C 8007148C 25042024 */  addiu      $a0, $t0, 0x2024
    /* 72090 80071490 0C01DF3B */  jal        func_80077CEC
    /* 72094 80071494 25052064 */   addiu     $a1, $t0, 0x2064
    /* 72098 80071498 8FAB0024 */  lw         $t3, 0x24($sp)
    /* 7209C 8007149C 8FAD0038 */  lw         $t5, 0x38($sp)
    /* 720A0 800714A0 8FA90030 */  lw         $t1, 0x30($sp)
    /* 720A4 800714A4 000B7080 */  sll        $t6, $t3, 2
    /* 720A8 800714A8 01AE5021 */  addu       $t2, $t5, $t6
    /* 720AC 800714AC 00096080 */  sll        $t4, $t1, 2
    /* 720B0 800714B0 014C7821 */  addu       $t7, $t2, $t4
    /* 720B4 800714B4 ADE23D00 */  sw         $v0, 0x3D00($t7)
    /* 720B8 800714B8 8FB80030 */  lw         $t8, 0x30($sp)
    /* 720BC 800714BC 8FA80038 */  lw         $t0, 0x38($sp)
    /* 720C0 800714C0 27190001 */  addiu      $t9, $t8, 0x1
    /* 720C4 800714C4 AFB90030 */  sw         $t9, 0x30($sp)
    /* 720C8 800714C8 8D0B3F8C */  lw         $t3, 0x3F8C($t0)
    /* 720CC 800714CC 032B082A */  slt        $at, $t9, $t3
    /* 720D0 800714D0 1420FED7 */  bnez       $at, .L80071030
    /* 720D4 800714D4 00000000 */   nop
  .L800714D8:
    /* 720D8 800714D8 8FAD0024 */  lw         $t5, 0x24($sp)
    /* 720DC 800714DC 8FA90038 */  lw         $t1, 0x38($sp)
    /* 720E0 800714E0 25AE0001 */  addiu      $t6, $t5, 0x1
    /* 720E4 800714E4 AFAE0024 */  sw         $t6, 0x24($sp)
    /* 720E8 800714E8 8D2A3F90 */  lw         $t2, 0x3F90($t1)
    /* 720EC 800714EC 01CA082A */  slt        $at, $t6, $t2
    /* 720F0 800714F0 1420FECA */  bnez       $at, .L8007101C
    /* 720F4 800714F4 00000000 */   nop
  .L800714F8:
    /* 720F8 800714F8 8FAC0038 */  lw         $t4, 0x38($sp)
    /* 720FC 800714FC 3C0D800A */  lui        $t5, %hi(D_800A1C8C)
    /* 72100 80071500 8D8F3BA4 */  lw         $t7, 0x3BA4($t4)
    /* 72104 80071504 8D883BB0 */  lw         $t0, 0x3BB0($t4)
    /* 72108 80071508 000FC100 */  sll        $t8, $t7, 4
    /* 7210C 8007150C 030FC023 */  subu       $t8, $t8, $t7
    /* 72110 80071510 0018C080 */  sll        $t8, $t8, 2
    /* 72114 80071514 0008C880 */  sll        $t9, $t0, 2
    /* 72118 80071518 03195821 */  addu       $t3, $t8, $t9
    /* 7211C 8007151C 01AB6821 */  addu       $t5, $t5, $t3
    /* 72120 80071520 8DAD1C8C */  lw         $t5, %lo(D_800A1C8C)($t5)
    /* 72124 80071524 AD8D3F7C */  sw         $t5, 0x3F7C($t4)
    /* 72128 80071528 8FA90038 */  lw         $t1, 0x38($sp)
    /* 7212C 8007152C 3C19800A */  lui        $t9, %hi(D_800A1D04)
    /* 72130 80071530 8D2E3BA4 */  lw         $t6, 0x3BA4($t1)
    /* 72134 80071534 8D2F3BB4 */  lw         $t7, 0x3BB4($t1)
    /* 72138 80071538 000E5100 */  sll        $t2, $t6, 4
    /* 7213C 8007153C 000F4080 */  sll        $t0, $t7, 2
    /* 72140 80071540 0148C021 */  addu       $t8, $t2, $t0
    /* 72144 80071544 0338C821 */  addu       $t9, $t9, $t8
    /* 72148 80071548 8F391D04 */  lw         $t9, %lo(D_800A1D04)($t9)
    /* 7214C 8007154C AD393F80 */  sw         $t9, 0x3F80($t1)
    /* 72150 80071550 8FAB0038 */  lw         $t3, 0x38($sp)
    /* 72154 80071554 8D6D3BA4 */  lw         $t5, 0x3BA4($t3)
    /* 72158 80071558 11A00015 */  beqz       $t5, .L800715B0
    /* 7215C 8007155C 00000000 */   nop
    /* 72160 80071560 8FAC0038 */  lw         $t4, 0x38($sp)
    /* 72164 80071564 8D8E3F7C */  lw         $t6, 0x3F7C($t4)
    /* 72168 80071568 8D8A3F80 */  lw         $t2, 0x3F80($t4)
    /* 7216C 8007156C 000E78C0 */  sll        $t7, $t6, 3
    /* 72170 80071570 01EE7821 */  addu       $t7, $t7, $t6
    /* 72174 80071574 000F7900 */  sll        $t7, $t7, 4
    /* 72178 80071578 01EA001A */  div        $zero, $t7, $t2
    /* 7217C 8007157C 00004012 */  mflo       $t0
    /* 72180 80071580 AD883F84 */  sw         $t0, 0x3F84($t4)
    /* 72184 80071584 15400002 */  bnez       $t2, .L80071590
    /* 72188 80071588 00000000 */   nop
    /* 7218C 8007158C 0007000D */  break      7
  .L80071590:
    /* 72190 80071590 2401FFFF */  addiu      $at, $zero, -0x1
    /* 72194 80071594 15410004 */  bne        $t2, $at, .L800715A8
    /* 72198 80071598 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 7219C 8007159C 15E10002 */  bne        $t7, $at, .L800715A8
    /* 721A0 800715A0 00000000 */   nop
    /* 721A4 800715A4 0006000D */  break      6
  .L800715A8:
    /* 721A8 800715A8 10000013 */  b          .L800715F8
    /* 721AC 800715AC 00000000 */   nop
  .L800715B0:
    /* 721B0 800715B0 8FB80038 */  lw         $t8, 0x38($sp)
    /* 721B4 800715B4 8F193F7C */  lw         $t9, 0x3F7C($t8)
    /* 721B8 800715B8 8F0B3F80 */  lw         $t3, 0x3F80($t8)
    /* 721BC 800715BC 001948C0 */  sll        $t1, $t9, 3
    /* 721C0 800715C0 01394821 */  addu       $t1, $t1, $t9
    /* 721C4 800715C4 000948C0 */  sll        $t1, $t1, 3
    /* 721C8 800715C8 012B001A */  div        $zero, $t1, $t3
    /* 721CC 800715CC 00006812 */  mflo       $t5
    /* 721D0 800715D0 AF0D3F84 */  sw         $t5, 0x3F84($t8)
    /* 721D4 800715D4 15600002 */  bnez       $t3, .L800715E0
    /* 721D8 800715D8 00000000 */   nop
    /* 721DC 800715DC 0007000D */  break      7
  .L800715E0:
    /* 721E0 800715E0 2401FFFF */  addiu      $at, $zero, -0x1
    /* 721E4 800715E4 15610004 */  bne        $t3, $at, .L800715F8
    /* 721E8 800715E8 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 721EC 800715EC 15210002 */  bne        $t1, $at, .L800715F8
    /* 721F0 800715F0 00000000 */   nop
    /* 721F4 800715F4 0006000D */  break      6
  .L800715F8:
    /* 721F8 800715F8 8FAE0038 */  lw         $t6, 0x38($sp)
    /* 721FC 800715FC 8DCF3F84 */  lw         $t7, 0x3F84($t6)
    /* 72200 80071600 8DCA3BB8 */  lw         $t2, 0x3BB8($t6)
    /* 72204 80071604 8DCC2068 */  lw         $t4, 0x2068($t6)
    /* 72208 80071608 8DD9206C */  lw         $t9, 0x206C($t6)
    /* 7220C 8007160C 01EA4021 */  addu       $t0, $t7, $t2
    /* 72210 80071610 01994821 */  addu       $t1, $t4, $t9
    /* 72214 80071614 01095823 */  subu       $t3, $t0, $t1
    /* 72218 80071618 ADCB3F88 */  sw         $t3, 0x3F88($t6)
    /* 7221C 8007161C 10000003 */  b          .L8007162C
    /* 72220 80071620 24020001 */   addiu     $v0, $zero, 0x1
    /* 72224 80071624 10000001 */  b          .L8007162C
    /* 72228 80071628 00000000 */   nop
  .L8007162C:
    /* 7222C 8007162C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 72230 80071630 27BD0038 */  addiu      $sp, $sp, 0x38
    /* 72234 80071634 03E00008 */  jr         $ra
    /* 72238 80071638 00000000 */   nop
endlabel mpegReadSideInfo

/* Layer 3: decodes the channels of a frame and writes samples. */
glabel mpegDecodeFrame
    /* 7223C 8007163C 27BDF6A8 */  addiu      $sp, $sp, -0x958
    /* 72240 80071640 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 72244 80071644 AFA40958 */  sw         $a0, 0x958($sp)
    /* 72248 80071648 AFA00950 */  sw         $zero, 0x950($sp)
    /* 7224C 8007164C 8FAE0958 */  lw         $t6, 0x958($sp)
    /* 72250 80071650 8DCF3BA0 */  lw         $t7, 0x3BA0($t6)
    /* 72254 80071654 000FC0C0 */  sll        $t8, $t7, 3
    /* 72258 80071658 030FC021 */  addu       $t8, $t8, $t7
    /* 7225C 8007165C 0018C100 */  sll        $t8, $t8, 4
    /* 72260 80071660 030FC021 */  addu       $t8, $t8, $t7
    /* 72264 80071664 0018C0C0 */  sll        $t8, $t8, 3
    /* 72268 80071668 01D8C821 */  addu       $t9, $t6, $t8
    /* 7226C 8007166C 27282070 */  addiu      $t0, $t9, 0x2070
    /* 72270 80071670 AFA80934 */  sw         $t0, 0x934($sp)
    /* 72274 80071674 0C01C73C */  jal        mpegReadMainData
    /* 72278 80071678 8FA40958 */   lw        $a0, 0x958($sp)
    /* 7227C 8007167C AFA20954 */  sw         $v0, 0x954($sp)
    /* 72280 80071680 8FA90954 */  lw         $t1, 0x954($sp)
    /* 72284 80071684 2401FFFF */  addiu      $at, $zero, -0x1
    /* 72288 80071688 15210003 */  bne        $t1, $at, .L80071698
    /* 7228C 8007168C 00000000 */   nop
    /* 72290 80071690 10000192 */  b          .L80071CDC
    /* 72294 80071694 00001025 */   or        $v0, $zero, $zero
  .L80071698:
    /* 72298 80071698 8FAB0958 */  lw         $t3, 0x958($sp)
    /* 7229C 8007169C 8FAA0954 */  lw         $t2, 0x954($sp)
    /* 722A0 800716A0 8D6C3BF4 */  lw         $t4, 0x3BF4($t3)
    /* 722A4 800716A4 014C6823 */  subu       $t5, $t2, $t4
    /* 722A8 800716A8 000D78C0 */  sll        $t7, $t5, 3
    /* 722AC 800716AC AD6F2020 */  sw         $t7, 0x2020($t3)
    /* 722B0 800716B0 8FAE0958 */  lw         $t6, 0x958($sp)
    /* 722B4 800716B4 8DD82020 */  lw         $t8, 0x2020($t6)
    /* 722B8 800716B8 07010003 */  bgez       $t8, .L800716C8
    /* 722BC 800716BC 00000000 */   nop
    /* 722C0 800716C0 10000186 */  b          .L80071CDC
    /* 722C4 800716C4 24020001 */   addiu     $v0, $zero, 0x1
  .L800716C8:
    /* 722C8 800716C8 8FB90958 */  lw         $t9, 0x958($sp)
    /* 722CC 800716CC AFA0094C */  sw         $zero, 0x94C($sp)
    /* 722D0 800716D0 8F283F8C */  lw         $t0, 0x3F8C($t9)
    /* 722D4 800716D4 19000011 */  blez       $t0, .L8007171C
    /* 722D8 800716D8 00000000 */   nop
  .L800716DC:
    /* 722DC 800716DC 8FA40958 */  lw         $a0, 0x958($sp)
    /* 722E0 800716E0 8FA50950 */  lw         $a1, 0x950($sp)
    /* 722E4 800716E4 0C01C05A */  jal        mpegReadValues
    /* 722E8 800716E8 8FA6094C */   lw        $a2, 0x94C($sp)
    /* 722EC 800716EC 8FA40958 */  lw         $a0, 0x958($sp)
    /* 722F0 800716F0 8FA50950 */  lw         $a1, 0x950($sp)
    /* 722F4 800716F4 0C01B828 */  jal        mpegDequantise
    /* 722F8 800716F8 8FA6094C */   lw        $a2, 0x94C($sp)
    /* 722FC 800716FC 8FA9094C */  lw         $t1, 0x94C($sp)
    /* 72300 80071700 8FAC0958 */  lw         $t4, 0x958($sp)
    /* 72304 80071704 252A0001 */  addiu      $t2, $t1, 0x1
    /* 72308 80071708 AFAA094C */  sw         $t2, 0x94C($sp)
    /* 7230C 8007170C 8D8D3F8C */  lw         $t5, 0x3F8C($t4)
    /* 72310 80071710 014D082A */  slt        $at, $t2, $t5
    /* 72314 80071714 1420FFF1 */  bnez       $at, .L800716DC
    /* 72318 80071718 00000000 */   nop
  .L8007171C:
    /* 7231C 8007171C 8FA40958 */  lw         $a0, 0x958($sp)
    /* 72320 80071720 0C01C1BE */  jal        mpegReorder
    /* 72324 80071724 8FA50950 */   lw        $a1, 0x950($sp)
    /* 72328 80071728 8FAB0950 */  lw         $t3, 0x950($sp)
    /* 7232C 8007172C 8FAF0958 */  lw         $t7, 0x958($sp)
    /* 72330 80071730 000B7080 */  sll        $t6, $t3, 2
    /* 72334 80071734 01EEC021 */  addu       $t8, $t7, $t6
    /* 72338 80071738 8F193C98 */  lw         $t9, 0x3C98($t8)
    /* 7233C 8007173C 13200008 */  beqz       $t9, .L80071760
    /* 72340 80071740 00000000 */   nop
    /* 72344 80071744 8F083CA0 */  lw         $t0, 0x3CA0($t8)
    /* 72348 80071748 24010002 */  addiu      $at, $zero, 0x2
    /* 7234C 8007174C 15010004 */  bne        $t0, $at, .L80071760
    /* 72350 80071750 00000000 */   nop
    /* 72354 80071754 24090020 */  addiu      $t1, $zero, 0x20
    /* 72358 80071758 1000000B */  b          .L80071788
    /* 7235C 8007175C AFA90948 */   sw        $t1, 0x948($sp)
  .L80071760:
    /* 72360 80071760 8FAC0958 */  lw         $t4, 0x958($sp)
    /* 72364 80071764 24010012 */  addiu      $at, $zero, 0x12
    /* 72368 80071768 8D8A465C */  lw         $t2, 0x465C($t4)
    /* 7236C 8007176C 254DFFFF */  addiu      $t5, $t2, -0x1
    /* 72370 80071770 01A1001A */  div        $zero, $t5, $at
    /* 72374 80071774 00005812 */  mflo       $t3
    /* 72378 80071778 256F0001 */  addiu      $t7, $t3, 0x1
    /* 7237C 8007177C AFAF0944 */  sw         $t7, 0x944($sp)
    /* 72380 80071780 8FAE0944 */  lw         $t6, 0x944($sp)
    /* 72384 80071784 AFAE0948 */  sw         $t6, 0x948($sp)
  .L80071788:
    /* 72388 80071788 8FB90958 */  lw         $t9, 0x958($sp)
    /* 7238C 8007178C AFA0094C */  sw         $zero, 0x94C($sp)
    /* 72390 80071790 8F383F8C */  lw         $t8, 0x3F8C($t9)
    /* 72394 80071794 1B00014D */  blez       $t8, .L80071CCC
    /* 72398 80071798 00000000 */   nop
  .L8007179C:
    /* 7239C 8007179C 8FA40958 */  lw         $a0, 0x958($sp)
    /* 723A0 800717A0 8FA50950 */  lw         $a1, 0x950($sp)
    /* 723A4 800717A4 0C01C22C */  jal        mpegReduceAlias
    /* 723A8 800717A8 8FA6094C */   lw        $a2, 0x94C($sp)
    /* 723AC 800717AC 8FA90950 */  lw         $t1, 0x950($sp)
    /* 723B0 800717B0 8FA80958 */  lw         $t0, 0x958($sp)
    /* 723B4 800717B4 8FAD094C */  lw         $t5, 0x94C($sp)
    /* 723B8 800717B8 00096080 */  sll        $t4, $t1, 2
    /* 723BC 800717BC 010C5021 */  addu       $t2, $t0, $t4
    /* 723C0 800717C0 000D5880 */  sll        $t3, $t5, 2
    /* 723C4 800717C4 014B7821 */  addu       $t7, $t2, $t3
    /* 723C8 800717C8 8DEE3C98 */  lw         $t6, 0x3C98($t7)
    /* 723CC 800717CC 11C0000A */  beqz       $t6, .L800717F8
    /* 723D0 800717D0 00000000 */   nop
    /* 723D4 800717D4 8DF93CA0 */  lw         $t9, 0x3CA0($t7)
    /* 723D8 800717D8 24010002 */  addiu      $at, $zero, 0x2
    /* 723DC 800717DC 17210006 */  bne        $t9, $at, .L800717F8
    /* 723E0 800717E0 00000000 */   nop
    /* 723E4 800717E4 8DF83CA8 */  lw         $t8, 0x3CA8($t7)
    /* 723E8 800717E8 13000003 */  beqz       $t8, .L800717F8
    /* 723EC 800717EC 00000000 */   nop
    /* 723F0 800717F0 10000016 */  b          .L8007184C
    /* 723F4 800717F4 AFA00940 */   sw        $zero, 0x940($sp)
  .L800717F8:
    /* 723F8 800717F8 8FA80950 */  lw         $t0, 0x950($sp)
    /* 723FC 800717FC 8FA90958 */  lw         $t1, 0x958($sp)
    /* 72400 80071800 8FAA094C */  lw         $t2, 0x94C($sp)
    /* 72404 80071804 00086080 */  sll        $t4, $t0, 2
    /* 72408 80071808 012C6821 */  addu       $t5, $t1, $t4
    /* 7240C 8007180C 000A5880 */  sll        $t3, $t2, 2
    /* 72410 80071810 01AB7021 */  addu       $t6, $t5, $t3
    /* 72414 80071814 8DD93C98 */  lw         $t9, 0x3C98($t6)
    /* 72418 80071818 17200003 */  bnez       $t9, .L80071828
    /* 7241C 8007181C 00000000 */   nop
    /* 72420 80071820 1000000A */  b          .L8007184C
    /* 72424 80071824 AFA00940 */   sw        $zero, 0x940($sp)
  .L80071828:
    /* 72428 80071828 8FB80950 */  lw         $t8, 0x950($sp)
    /* 7242C 8007182C 8FAF0958 */  lw         $t7, 0x958($sp)
    /* 72430 80071830 8FAC094C */  lw         $t4, 0x94C($sp)
    /* 72434 80071834 00184080 */  sll        $t0, $t8, 2
    /* 72438 80071838 01E84821 */  addu       $t1, $t7, $t0
    /* 7243C 8007183C 000C5080 */  sll        $t2, $t4, 2
    /* 72440 80071840 012A6821 */  addu       $t5, $t1, $t2
    /* 72444 80071844 8DAB3CA0 */  lw         $t3, 0x3CA0($t5)
    /* 72448 80071848 AFAB0940 */  sw         $t3, 0x940($sp)
  .L8007184C:
    /* 7244C 8007184C 8FAE0940 */  lw         $t6, 0x940($sp)
    /* 72450 80071850 24010002 */  addiu      $at, $zero, 0x2
    /* 72454 80071854 15C1001A */  bne        $t6, $at, .L800718C0
    /* 72458 80071858 00000000 */   nop
    /* 7245C 8007185C AFA0093C */  sw         $zero, 0x93C($sp)
  .L80071860:
    /* 72460 80071860 8FB8094C */  lw         $t8, 0x94C($sp)
    /* 72464 80071864 8FAC093C */  lw         $t4, 0x93C($sp)
    /* 72468 80071868 8FB90958 */  lw         $t9, 0x958($sp)
    /* 7246C 8007186C 001878C0 */  sll        $t7, $t8, 3
    /* 72470 80071870 01F87821 */  addu       $t7, $t7, $t8
    /* 72474 80071874 000C48C0 */  sll        $t1, $t4, 3
    /* 72478 80071878 000F7A00 */  sll        $t7, $t7, 8
    /* 7247C 8007187C 012C4821 */  addu       $t1, $t1, $t4
    /* 72480 80071880 000948C0 */  sll        $t1, $t1, 3
    /* 72484 80071884 032F4021 */  addu       $t0, $t9, $t7
    /* 72488 80071888 01095021 */  addu       $t2, $t0, $t1
    /* 7248C 8007188C 27AD0034 */  addiu      $t5, $sp, 0x34
    /* 72490 80071890 012D3021 */  addu       $a2, $t1, $t5
    /* 72494 80071894 25444F64 */  addiu      $a0, $t2, 0x4F64
    /* 72498 80071898 25476A64 */  addiu      $a3, $t2, 0x6A64
    /* 7249C 8007189C 0C01E3DC */  jal        mpegImdctShort
    /* 724A0 800718A0 01802825 */   or        $a1, $t4, $zero
    /* 724A4 800718A4 8FAB093C */  lw         $t3, 0x93C($sp)
    /* 724A8 800718A8 256E0001 */  addiu      $t6, $t3, 0x1
    /* 724AC 800718AC 29C10002 */  slti       $at, $t6, 0x2
    /* 724B0 800718B0 1420FFEB */  bnez       $at, .L80071860
    /* 724B4 800718B4 AFAE093C */   sw        $t6, 0x93C($sp)
    /* 724B8 800718B8 10000020 */  b          .L8007193C
    /* 724BC 800718BC 00000000 */   nop
  .L800718C0:
    /* 724C0 800718C0 AFA0093C */  sw         $zero, 0x93C($sp)
  .L800718C4:
    /* 724C4 800718C4 8FB9094C */  lw         $t9, 0x94C($sp)
    /* 724C8 800718C8 8FAC093C */  lw         $t4, 0x93C($sp)
    /* 724CC 800718CC 8FAB0940 */  lw         $t3, 0x940($sp)
    /* 724D0 800718D0 8FB80958 */  lw         $t8, 0x958($sp)
    /* 724D4 800718D4 001978C0 */  sll        $t7, $t9, 3
    /* 724D8 800718D8 01F97821 */  addu       $t7, $t7, $t9
    /* 724DC 800718DC 000F7A00 */  sll        $t7, $t7, 8
    /* 724E0 800718E0 000C48C0 */  sll        $t1, $t4, 3
    /* 724E4 800718E4 000B70C0 */  sll        $t6, $t3, 3
    /* 724E8 800718E8 3C19800C */  lui        $t9, %hi(D_800BFF80)
    /* 724EC 800718EC 012C4821 */  addu       $t1, $t1, $t4
    /* 724F0 800718F0 01CB7021 */  addu       $t6, $t6, $t3
    /* 724F4 800718F4 030F4021 */  addu       $t0, $t8, $t7
    /* 724F8 800718F8 000E7100 */  sll        $t6, $t6, 4
    /* 724FC 800718FC 000948C0 */  sll        $t1, $t1, 3
    /* 72500 80071900 2739FF80 */  addiu      $t9, $t9, %lo(D_800BFF80)
    /* 72504 80071904 01D9C021 */  addu       $t8, $t6, $t9
    /* 72508 80071908 01096821 */  addu       $t5, $t0, $t1
    /* 7250C 8007190C 27AA0034 */  addiu      $t2, $sp, 0x34
    /* 72510 80071910 012A3021 */  addu       $a2, $t1, $t2
    /* 72514 80071914 25A44F64 */  addiu      $a0, $t5, 0x4F64
    /* 72518 80071918 25A76A64 */  addiu      $a3, $t5, 0x6A64
    /* 7251C 8007191C AFB80010 */  sw         $t8, 0x10($sp)
    /* 72520 80071920 0C01E01C */  jal        mpegImdctLong
    /* 72524 80071924 01802825 */   or        $a1, $t4, $zero
    /* 72528 80071928 8FAF093C */  lw         $t7, 0x93C($sp)
    /* 7252C 8007192C 25E80001 */  addiu      $t0, $t7, 0x1
    /* 72530 80071930 29010002 */  slti       $at, $t0, 0x2
    /* 72534 80071934 1420FFE3 */  bnez       $at, .L800718C4
    /* 72538 80071938 AFA8093C */   sw        $t0, 0x93C($sp)
  .L8007193C:
    /* 7253C 8007193C 8FA90950 */  lw         $t1, 0x950($sp)
    /* 72540 80071940 8FAC0958 */  lw         $t4, 0x958($sp)
    /* 72544 80071944 8FAB094C */  lw         $t3, 0x94C($sp)
    /* 72548 80071948 00095080 */  sll        $t2, $t1, 2
    /* 7254C 8007194C 018A6821 */  addu       $t5, $t4, $t2
    /* 72550 80071950 000B7080 */  sll        $t6, $t3, 2
    /* 72554 80071954 01AEC821 */  addu       $t9, $t5, $t6
    /* 72558 80071958 8F383C98 */  lw         $t8, 0x3C98($t9)
    /* 7255C 8007195C 1300000A */  beqz       $t8, .L80071988
    /* 72560 80071960 00000000 */   nop
    /* 72564 80071964 8F2F3CA0 */  lw         $t7, 0x3CA0($t9)
    /* 72568 80071968 24010002 */  addiu      $at, $zero, 0x2
    /* 7256C 8007196C 15E10006 */  bne        $t7, $at, .L80071988
    /* 72570 80071970 00000000 */   nop
    /* 72574 80071974 8F283CA8 */  lw         $t0, 0x3CA8($t9)
    /* 72578 80071978 11000003 */  beqz       $t0, .L80071988
    /* 7257C 8007197C 00000000 */   nop
    /* 72580 80071980 24090002 */  addiu      $t1, $zero, 0x2
    /* 72584 80071984 AFA90940 */  sw         $t1, 0x940($sp)
  .L80071988:
    /* 72588 80071988 8FAC0940 */  lw         $t4, 0x940($sp)
    /* 7258C 8007198C 24010002 */  addiu      $at, $zero, 0x2
    /* 72590 80071990 15810020 */  bne        $t4, $at, .L80071A14
    /* 72594 80071994 00000000 */   nop
    /* 72598 80071998 8FAB0948 */  lw         $t3, 0x948($sp)
    /* 7259C 8007199C 240A0002 */  addiu      $t2, $zero, 0x2
    /* 725A0 800719A0 AFAA093C */  sw         $t2, 0x93C($sp)
    /* 725A4 800719A4 29610003 */  slti       $at, $t3, 0x3
    /* 725A8 800719A8 14200018 */  bnez       $at, .L80071A0C
    /* 725AC 800719AC 00000000 */   nop
  .L800719B0:
    /* 725B0 800719B0 8FAE094C */  lw         $t6, 0x94C($sp)
    /* 725B4 800719B4 8FB9093C */  lw         $t9, 0x93C($sp)
    /* 725B8 800719B8 8FAD0958 */  lw         $t5, 0x958($sp)
    /* 725BC 800719BC 000EC0C0 */  sll        $t8, $t6, 3
    /* 725C0 800719C0 030EC021 */  addu       $t8, $t8, $t6
    /* 725C4 800719C4 001940C0 */  sll        $t0, $t9, 3
    /* 725C8 800719C8 0018C200 */  sll        $t8, $t8, 8
    /* 725CC 800719CC 01194021 */  addu       $t0, $t0, $t9
    /* 725D0 800719D0 000840C0 */  sll        $t0, $t0, 3
    /* 725D4 800719D4 01B87821 */  addu       $t7, $t5, $t8
    /* 725D8 800719D8 01E84821 */  addu       $t1, $t7, $t0
    /* 725DC 800719DC 27AC0034 */  addiu      $t4, $sp, 0x34
    /* 725E0 800719E0 010C3021 */  addu       $a2, $t0, $t4
    /* 725E4 800719E4 25244F64 */  addiu      $a0, $t1, 0x4F64
    /* 725E8 800719E8 25276A64 */  addiu      $a3, $t1, 0x6A64
    /* 725EC 800719EC 0C01E3DC */  jal        mpegImdctShort
    /* 725F0 800719F0 03202825 */   or        $a1, $t9, $zero
    /* 725F4 800719F4 8FAA093C */  lw         $t2, 0x93C($sp)
    /* 725F8 800719F8 8FAE0948 */  lw         $t6, 0x948($sp)
    /* 725FC 800719FC 254B0001 */  addiu      $t3, $t2, 0x1
    /* 72600 80071A00 016E082A */  slt        $at, $t3, $t6
    /* 72604 80071A04 1420FFEA */  bnez       $at, .L800719B0
    /* 72608 80071A08 AFAB093C */   sw        $t3, 0x93C($sp)
  .L80071A0C:
    /* 7260C 80071A0C 10000026 */  b          .L80071AA8
    /* 72610 80071A10 00000000 */   nop
  .L80071A14:
    /* 72614 80071A14 8FB80948 */  lw         $t8, 0x948($sp)
    /* 72618 80071A18 240D0002 */  addiu      $t5, $zero, 0x2
    /* 7261C 80071A1C AFAD093C */  sw         $t5, 0x93C($sp)
    /* 72620 80071A20 2B010003 */  slti       $at, $t8, 0x3
    /* 72624 80071A24 14200020 */  bnez       $at, .L80071AA8
    /* 72628 80071A28 00000000 */   nop
  .L80071A2C:
    /* 7262C 80071A2C 8FB9094C */  lw         $t9, 0x94C($sp)
    /* 72630 80071A30 8FA9093C */  lw         $t1, 0x93C($sp)
    /* 72634 80071A34 8FAD0940 */  lw         $t5, 0x940($sp)
    /* 72638 80071A38 8FAF0958 */  lw         $t7, 0x958($sp)
    /* 7263C 80071A3C 001940C0 */  sll        $t0, $t9, 3
    /* 72640 80071A40 01194021 */  addu       $t0, $t0, $t9
    /* 72644 80071A44 00084200 */  sll        $t0, $t0, 8
    /* 72648 80071A48 000950C0 */  sll        $t2, $t1, 3
    /* 7264C 80071A4C 000DC0C0 */  sll        $t8, $t5, 3
    /* 72650 80071A50 3C19800C */  lui        $t9, %hi(D_800BFF80)
    /* 72654 80071A54 01495021 */  addu       $t2, $t2, $t1
    /* 72658 80071A58 030DC021 */  addu       $t8, $t8, $t5
    /* 7265C 80071A5C 01E86021 */  addu       $t4, $t7, $t0
    /* 72660 80071A60 0018C100 */  sll        $t8, $t8, 4
    /* 72664 80071A64 000A50C0 */  sll        $t2, $t2, 3
    /* 72668 80071A68 2739FF80 */  addiu      $t9, $t9, %lo(D_800BFF80)
    /* 7266C 80071A6C 03197821 */  addu       $t7, $t8, $t9
    /* 72670 80071A70 018A5821 */  addu       $t3, $t4, $t2
    /* 72674 80071A74 27AE0034 */  addiu      $t6, $sp, 0x34
    /* 72678 80071A78 014E3021 */  addu       $a2, $t2, $t6
    /* 7267C 80071A7C 25644F64 */  addiu      $a0, $t3, 0x4F64
    /* 72680 80071A80 25676A64 */  addiu      $a3, $t3, 0x6A64
    /* 72684 80071A84 AFAF0010 */  sw         $t7, 0x10($sp)
    /* 72688 80071A88 0C01E01C */  jal        mpegImdctLong
    /* 7268C 80071A8C 01202825 */   or        $a1, $t1, $zero
    /* 72690 80071A90 8FA8093C */  lw         $t0, 0x93C($sp)
    /* 72694 80071A94 8FA90948 */  lw         $t1, 0x948($sp)
    /* 72698 80071A98 250C0001 */  addiu      $t4, $t0, 0x1
    /* 7269C 80071A9C 0189082A */  slt        $at, $t4, $t1
    /* 726A0 80071AA0 1420FFE2 */  bnez       $at, .L80071A2C
    /* 726A4 80071AA4 AFAC093C */   sw        $t4, 0x93C($sp)
  .L80071AA8:
    /* 726A8 80071AA8 8FAA093C */  lw         $t2, 0x93C($sp)
    /* 726AC 80071AAC 29410020 */  slti       $at, $t2, 0x20
    /* 726B0 80071AB0 10200026 */  beqz       $at, .L80071B4C
    /* 726B4 80071AB4 00000000 */   nop
  .L80071AB8:
    /* 726B8 80071AB8 8FAB094C */  lw         $t3, 0x94C($sp)
    /* 726BC 80071ABC 8FB9093C */  lw         $t9, 0x93C($sp)
    /* 726C0 80071AC0 8FAE0958 */  lw         $t6, 0x958($sp)
    /* 726C4 80071AC4 000B68C0 */  sll        $t5, $t3, 3
    /* 726C8 80071AC8 01AB6821 */  addu       $t5, $t5, $t3
    /* 726CC 80071ACC 001978C0 */  sll        $t7, $t9, 3
    /* 726D0 80071AD0 000D6A00 */  sll        $t5, $t5, 8
    /* 726D4 80071AD4 01F97821 */  addu       $t7, $t7, $t9
    /* 726D8 80071AD8 000F78C0 */  sll        $t7, $t7, 3
    /* 726DC 80071ADC 01CDC021 */  addu       $t8, $t6, $t5
    /* 726E0 80071AE0 030F2021 */  addu       $a0, $t8, $t7
    /* 726E4 80071AE4 27A80034 */  addiu      $t0, $sp, 0x34
    /* 726E8 80071AE8 01E82821 */  addu       $a1, $t7, $t0
    /* 726EC 80071AEC 24846A64 */  addiu      $a0, $a0, 0x6A64
    /* 726F0 80071AF0 0C01F140 */  jal        bcopy
    /* 726F4 80071AF4 24060048 */   addiu     $a2, $zero, 0x48
    /* 726F8 80071AF8 8FA9094C */  lw         $t1, 0x94C($sp)
    /* 726FC 80071AFC 8FAE093C */  lw         $t6, 0x93C($sp)
    /* 72700 80071B00 8FAC0958 */  lw         $t4, 0x958($sp)
    /* 72704 80071B04 000950C0 */  sll        $t2, $t1, 3
    /* 72708 80071B08 01495021 */  addu       $t2, $t2, $t1
    /* 7270C 80071B0C 000E68C0 */  sll        $t5, $t6, 3
    /* 72710 80071B10 000A5200 */  sll        $t2, $t2, 8
    /* 72714 80071B14 01AE6821 */  addu       $t5, $t5, $t6
    /* 72718 80071B18 000D68C0 */  sll        $t5, $t5, 3
    /* 7271C 80071B1C 018A5821 */  addu       $t3, $t4, $t2
    /* 72720 80071B20 016D2021 */  addu       $a0, $t3, $t5
    /* 72724 80071B24 24846A64 */  addiu      $a0, $a0, 0x6A64
    /* 72728 80071B28 0C01F3F8 */  jal        bzero
    /* 7272C 80071B2C 24050048 */   addiu     $a1, $zero, 0x48
    /* 72730 80071B30 8FB9093C */  lw         $t9, 0x93C($sp)
    /* 72734 80071B34 27380001 */  addiu      $t8, $t9, 0x1
    /* 72738 80071B38 AFB8093C */  sw         $t8, 0x93C($sp)
    /* 7273C 80071B3C 8FAF093C */  lw         $t7, 0x93C($sp)
    /* 72740 80071B40 29E10020 */  slti       $at, $t7, 0x20
    /* 72744 80071B44 1420FFDC */  bnez       $at, .L80071AB8
    /* 72748 80071B48 00000000 */   nop
  .L80071B4C:
    /* 7274C 80071B4C 3C014780 */  lui        $at, (0x47800000 >> 16)
    /* 72750 80071B50 44812000 */  mtc1       $at, $f4
    /* 72754 80071B54 00000000 */  nop
    /* 72758 80071B58 E7A40030 */  swc1       $f4, 0x30($sp)
    /* 7275C 80071B5C 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 72760 80071B60 44813000 */  mtc1       $at, $f6
    /* 72764 80071B64 00000000 */  nop
    /* 72768 80071B68 E7A60028 */  swc1       $f6, 0x28($sp)
    /* 7276C 80071B6C C7A80030 */  lwc1       $f8, 0x30($sp)
    /* 72770 80071B70 C7AA0028 */  lwc1       $f10, 0x28($sp)
    /* 72774 80071B74 3C014180 */  lui        $at, (0x41800000 >> 16)
    /* 72778 80071B78 44819000 */  mtc1       $at, $f18
    /* 7277C 80071B7C 460A4402 */  mul.s      $f16, $f8, $f10
    /* 72780 80071B80 00000000 */  nop
    /* 72784 80071B84 46128102 */  mul.s      $f4, $f16, $f18
    /* 72788 80071B88 4600218D */  trunc.w.s  $f6, $f4
    /* 7278C 80071B8C 44093000 */  mfc1       $t1, $f6
    /* 72790 80071B90 00000000 */  nop
    /* 72794 80071B94 AFA90020 */  sw         $t1, 0x20($sp)
    /* 72798 80071B98 8FAC0020 */  lw         $t4, 0x20($sp)
    /* 7279C 80071B9C 8FAE0934 */  lw         $t6, 0x934($sp)
    /* 727A0 80071BA0 000C5403 */  sra        $t2, $t4, 16
    /* 727A4 80071BA4 A5CA0000 */  sh         $t2, 0x0($t6)
    /* 727A8 80071BA8 8FAB0934 */  lw         $t3, 0x934($sp)
    /* 727AC 80071BAC 256D0002 */  addiu      $t5, $t3, 0x2
    /* 727B0 80071BB0 AFAD0934 */  sw         $t5, 0x934($sp)
    /* 727B4 80071BB4 8FB90020 */  lw         $t9, 0x20($sp)
    /* 727B8 80071BB8 8FAF0934 */  lw         $t7, 0x934($sp)
    /* 727BC 80071BBC 3338FFFF */  andi       $t8, $t9, 0xFFFF
    /* 727C0 80071BC0 A5F80000 */  sh         $t8, 0x0($t7)
    /* 727C4 80071BC4 8FA80934 */  lw         $t0, 0x934($sp)
    /* 727C8 80071BC8 25090002 */  addiu      $t1, $t0, 0x2
    /* 727CC 80071BCC AFA90934 */  sw         $t1, 0x934($sp)
    /* 727D0 80071BD0 8FAC0020 */  lw         $t4, 0x20($sp)
    /* 727D4 80071BD4 000C5023 */  negu       $t2, $t4
    /* 727D8 80071BD8 AFAA0020 */  sw         $t2, 0x20($sp)
    /* 727DC 80071BDC 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 727E0 80071BE0 8FAD0934 */  lw         $t5, 0x934($sp)
    /* 727E4 80071BE4 000E5C03 */  sra        $t3, $t6, 16
    /* 727E8 80071BE8 A5AB0000 */  sh         $t3, 0x0($t5)
    /* 727EC 80071BEC 8FB90934 */  lw         $t9, 0x934($sp)
    /* 727F0 80071BF0 27380002 */  addiu      $t8, $t9, 0x2
    /* 727F4 80071BF4 AFB80934 */  sw         $t8, 0x934($sp)
    /* 727F8 80071BF8 8FAF0020 */  lw         $t7, 0x20($sp)
    /* 727FC 80071BFC 8FA90934 */  lw         $t1, 0x934($sp)
    /* 72800 80071C00 31E8FFFF */  andi       $t0, $t7, 0xFFFF
    /* 72804 80071C04 A5280000 */  sh         $t0, 0x0($t1)
    /* 72808 80071C08 8FAC0934 */  lw         $t4, 0x934($sp)
    /* 7280C 80071C0C 258A0002 */  addiu      $t2, $t4, 0x2
    /* 72810 80071C10 AFAA0934 */  sw         $t2, 0x934($sp)
    /* 72814 80071C14 3C014500 */  lui        $at, (0x45000000 >> 16)
    /* 72818 80071C18 44814000 */  mtc1       $at, $f8
    /* 7281C 80071C1C C7AA0028 */  lwc1       $f10, 0x28($sp)
    /* 72820 80071C20 460A4403 */  div.s      $f16, $f8, $f10
    /* 72824 80071C24 E7B0002C */  swc1       $f16, 0x2C($sp)
    /* 72828 80071C28 AFA00938 */  sw         $zero, 0x938($sp)
  .L80071C2C:
    /* 7282C 80071C2C AFA0093C */  sw         $zero, 0x93C($sp)
  .L80071C30:
    /* 72830 80071C30 8FAE093C */  lw         $t6, 0x93C($sp)
    /* 72834 80071C34 8FAD0938 */  lw         $t5, 0x938($sp)
    /* 72838 80071C38 C7A4002C */  lwc1       $f4, 0x2C($sp)
    /* 7283C 80071C3C 000E58C0 */  sll        $t3, $t6, 3
    /* 72840 80071C40 016E5821 */  addu       $t3, $t3, $t6
    /* 72844 80071C44 000B58C0 */  sll        $t3, $t3, 3
    /* 72848 80071C48 000DC880 */  sll        $t9, $t5, 2
    /* 7284C 80071C4C 0179C021 */  addu       $t8, $t3, $t9
    /* 72850 80071C50 03B87821 */  addu       $t7, $sp, $t8
    /* 72854 80071C54 C5F20034 */  lwc1       $f18, 0x34($t7)
    /* 72858 80071C58 46049182 */  mul.s      $f6, $f18, $f4
    /* 7285C 80071C5C 4600320D */  trunc.w.s  $f8, $f6
    /* 72860 80071C60 44094000 */  mfc1       $t1, $f8
    /* 72864 80071C64 00000000 */  nop
    /* 72868 80071C68 AFA90024 */  sw         $t1, 0x24($sp)
    /* 7286C 80071C6C 8FAC0024 */  lw         $t4, 0x24($sp)
    /* 72870 80071C70 8FAA0934 */  lw         $t2, 0x934($sp)
    /* 72874 80071C74 A54C0000 */  sh         $t4, 0x0($t2)
    /* 72878 80071C78 8FAE0934 */  lw         $t6, 0x934($sp)
    /* 7287C 80071C7C 25CD0002 */  addiu      $t5, $t6, 0x2
    /* 72880 80071C80 AFAD0934 */  sw         $t5, 0x934($sp)
    /* 72884 80071C84 8FAB093C */  lw         $t3, 0x93C($sp)
    /* 72888 80071C88 25790001 */  addiu      $t9, $t3, 0x1
    /* 7288C 80071C8C 2B210020 */  slti       $at, $t9, 0x20
    /* 72890 80071C90 1420FFE7 */  bnez       $at, .L80071C30
    /* 72894 80071C94 AFB9093C */   sw        $t9, 0x93C($sp)
    /* 72898 80071C98 8FB80938 */  lw         $t8, 0x938($sp)
    /* 7289C 80071C9C 270F0001 */  addiu      $t7, $t8, 0x1
    /* 728A0 80071CA0 29E10012 */  slti       $at, $t7, 0x12
    /* 728A4 80071CA4 1420FFE1 */  bnez       $at, .L80071C2C
    /* 728A8 80071CA8 AFAF0938 */   sw        $t7, 0x938($sp)
    /* 728AC 80071CAC 8FA8094C */  lw         $t0, 0x94C($sp)
    /* 728B0 80071CB0 8FAC0958 */  lw         $t4, 0x958($sp)
    /* 728B4 80071CB4 25090001 */  addiu      $t1, $t0, 0x1
    /* 728B8 80071CB8 AFA9094C */  sw         $t1, 0x94C($sp)
    /* 728BC 80071CBC 8D8A3F8C */  lw         $t2, 0x3F8C($t4)
    /* 728C0 80071CC0 012A082A */  slt        $at, $t1, $t2
    /* 728C4 80071CC4 1420FEB5 */  bnez       $at, .L8007179C
    /* 728C8 80071CC8 00000000 */   nop
  .L80071CCC:
    /* 728CC 80071CCC 10000003 */  b          .L80071CDC
    /* 728D0 80071CD0 24020001 */   addiu     $v0, $zero, 0x1
    /* 728D4 80071CD4 10000001 */  b          .L80071CDC
    /* 728D8 80071CD8 00000000 */   nop
  .L80071CDC:
    /* 728DC 80071CDC 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 728E0 80071CE0 27BD0958 */  addiu      $sp, $sp, 0x958
    /* 728E4 80071CE4 03E00008 */  jr         $ra
    /* 728E8 80071CE8 00000000 */   nop
endlabel mpegDecodeFrame
    /* 728EC 80071CEC 00000000 */  nop
