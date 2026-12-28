.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Arc cosine as a float, from the integer table. */
glabel amAcos
    /* 7C670 8007BA70 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 7C674 8007BA74 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7C678 8007BA78 E7AC0020 */  swc1       $f12, 0x20($sp)
    /* 7C67C 8007BA7C 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 7C680 8007BA80 44813000 */  mtc1       $at, $f6
    /* 7C684 8007BA84 C7A40020 */  lwc1       $f4, 0x20($sp)
    /* 7C688 8007BA88 4604303E */  c.le.s     $f6, $f4
    /* 7C68C 8007BA8C 00000000 */  nop
    /* 7C690 8007BA90 45000004 */  bc1f       .L8007BAA4
    /* 7C694 8007BA94 00000000 */   nop
    /* 7C698 8007BA98 240E7FFF */  addiu      $t6, $zero, 0x7FFF
    /* 7C69C 8007BA9C 10000013 */  b          .L8007BAEC
    /* 7C6A0 8007BAA0 A7AE001E */   sh        $t6, 0x1E($sp)
  .L8007BAA4:
    /* 7C6A4 8007BAA4 3C01BF80 */  lui        $at, (0xBF800000 >> 16)
    /* 7C6A8 8007BAA8 44815000 */  mtc1       $at, $f10
    /* 7C6AC 8007BAAC C7A80020 */  lwc1       $f8, 0x20($sp)
    /* 7C6B0 8007BAB0 460A403E */  c.le.s     $f8, $f10
    /* 7C6B4 8007BAB4 00000000 */  nop
    /* 7C6B8 8007BAB8 45000004 */  bc1f       .L8007BACC
    /* 7C6BC 8007BABC 00000000 */   nop
    /* 7C6C0 8007BAC0 240F8001 */  addiu      $t7, $zero, -0x7FFF
    /* 7C6C4 8007BAC4 10000009 */  b          .L8007BAEC
    /* 7C6C8 8007BAC8 A7AF001E */   sh        $t7, 0x1E($sp)
  .L8007BACC:
    /* 7C6CC 8007BACC 3C01800A */  lui        $at, %hi(D_800A2710)
    /* 7C6D0 8007BAD0 C4322710 */  lwc1       $f18, %lo(D_800A2710)($at)
    /* 7C6D4 8007BAD4 C7B00020 */  lwc1       $f16, 0x20($sp)
    /* 7C6D8 8007BAD8 46128102 */  mul.s      $f4, $f16, $f18
    /* 7C6DC 8007BADC 4600218D */  trunc.w.s  $f6, $f4
    /* 7C6E0 8007BAE0 44193000 */  mfc1       $t9, $f6
    /* 7C6E4 8007BAE4 00000000 */  nop
    /* 7C6E8 8007BAE8 A7B9001E */  sh         $t9, 0x1E($sp)
  .L8007BAEC:
    /* 7C6EC 8007BAEC 0C01F0FC */  jal        acoss
    /* 7C6F0 8007BAF0 87A4001E */   lh        $a0, 0x1E($sp)
    /* 7C6F4 8007BAF4 A7A2001C */  sh         $v0, 0x1C($sp)
    /* 7C6F8 8007BAF8 97A8001C */  lhu        $t0, 0x1C($sp)
    /* 7C6FC 8007BAFC 44884000 */  mtc1       $t0, $f8
    /* 7C700 8007BB00 05010005 */  bgez       $t0, .L8007BB18
    /* 7C704 8007BB04 468042A0 */   cvt.s.w   $f10, $f8
    /* 7C708 8007BB08 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 7C70C 8007BB0C 44818000 */  mtc1       $at, $f16
    /* 7C710 8007BB10 00000000 */  nop
    /* 7C714 8007BB14 46105280 */  add.s      $f10, $f10, $f16
  .L8007BB18:
    /* 7C718 8007BB18 3C01800A */  lui        $at, %hi(D_800A2714)
    /* 7C71C 8007BB1C C4322714 */  lwc1       $f18, %lo(D_800A2714)($at)
    /* 7C720 8007BB20 3C01800A */  lui        $at, %hi(D_800A2718)
    /* 7C724 8007BB24 C4262718 */  lwc1       $f6, %lo(D_800A2718)($at)
    /* 7C728 8007BB28 46125102 */  mul.s      $f4, $f10, $f18
    /* 7C72C 8007BB2C 10000003 */  b          .L8007BB3C
    /* 7C730 8007BB30 46062003 */   div.s     $f0, $f4, $f6
    /* 7C734 8007BB34 10000001 */  b          .L8007BB3C
    /* 7C738 8007BB38 00000000 */   nop
  .L8007BB3C:
    /* 7C73C 8007BB3C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7C740 8007BB40 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 7C744 8007BB44 03E00008 */  jr         $ra
    /* 7C748 8007BB48 00000000 */   nop
endlabel amAcos

/* Arc sine as a float, from the integer table. */
glabel amAsin
    /* 7C74C 8007BB4C 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 7C750 8007BB50 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7C754 8007BB54 E7AC0020 */  swc1       $f12, 0x20($sp)
    /* 7C758 8007BB58 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 7C75C 8007BB5C 44813000 */  mtc1       $at, $f6
    /* 7C760 8007BB60 C7A40020 */  lwc1       $f4, 0x20($sp)
    /* 7C764 8007BB64 4604303E */  c.le.s     $f6, $f4
    /* 7C768 8007BB68 00000000 */  nop
    /* 7C76C 8007BB6C 45000004 */  bc1f       .L8007BB80
    /* 7C770 8007BB70 00000000 */   nop
    /* 7C774 8007BB74 240E7FFF */  addiu      $t6, $zero, 0x7FFF
    /* 7C778 8007BB78 10000013 */  b          .L8007BBC8
    /* 7C77C 8007BB7C A7AE001E */   sh        $t6, 0x1E($sp)
  .L8007BB80:
    /* 7C780 8007BB80 3C01BF80 */  lui        $at, (0xBF800000 >> 16)
    /* 7C784 8007BB84 44815000 */  mtc1       $at, $f10
    /* 7C788 8007BB88 C7A80020 */  lwc1       $f8, 0x20($sp)
    /* 7C78C 8007BB8C 460A403E */  c.le.s     $f8, $f10
    /* 7C790 8007BB90 00000000 */  nop
    /* 7C794 8007BB94 45000004 */  bc1f       .L8007BBA8
    /* 7C798 8007BB98 00000000 */   nop
    /* 7C79C 8007BB9C 240F8001 */  addiu      $t7, $zero, -0x7FFF
    /* 7C7A0 8007BBA0 10000009 */  b          .L8007BBC8
    /* 7C7A4 8007BBA4 A7AF001E */   sh        $t7, 0x1E($sp)
  .L8007BBA8:
    /* 7C7A8 8007BBA8 3C01800A */  lui        $at, %hi(D_800A271C)
    /* 7C7AC 8007BBAC C432271C */  lwc1       $f18, %lo(D_800A271C)($at)
    /* 7C7B0 8007BBB0 C7B00020 */  lwc1       $f16, 0x20($sp)
    /* 7C7B4 8007BBB4 46128102 */  mul.s      $f4, $f16, $f18
    /* 7C7B8 8007BBB8 4600218D */  trunc.w.s  $f6, $f4
    /* 7C7BC 8007BBBC 44193000 */  mfc1       $t9, $f6
    /* 7C7C0 8007BBC0 00000000 */  nop
    /* 7C7C4 8007BBC4 A7B9001E */  sh         $t9, 0x1E($sp)
  .L8007BBC8:
    /* 7C7C8 8007BBC8 0C01F11A */  jal        asins
    /* 7C7CC 8007BBCC 87A4001E */   lh        $a0, 0x1E($sp)
    /* 7C7D0 8007BBD0 A7A2001C */  sh         $v0, 0x1C($sp)
    /* 7C7D4 8007BBD4 87A8001C */  lh         $t0, 0x1C($sp)
    /* 7C7D8 8007BBD8 3C01800A */  lui        $at, %hi(D_800A2720)
    /* 7C7DC 8007BBDC C4302720 */  lwc1       $f16, %lo(D_800A2720)($at)
    /* 7C7E0 8007BBE0 44884000 */  mtc1       $t0, $f8
    /* 7C7E4 8007BBE4 3C01800A */  lui        $at, %hi(D_800A2724)
    /* 7C7E8 8007BBE8 C4242724 */  lwc1       $f4, %lo(D_800A2724)($at)
    /* 7C7EC 8007BBEC 468042A0 */  cvt.s.w    $f10, $f8
    /* 7C7F0 8007BBF0 46105482 */  mul.s      $f18, $f10, $f16
    /* 7C7F4 8007BBF4 10000003 */  b          .L8007BC04
    /* 7C7F8 8007BBF8 46049003 */   div.s     $f0, $f18, $f4
    /* 7C7FC 8007BBFC 10000001 */  b          .L8007BC04
    /* 7C800 8007BC00 00000000 */   nop
  .L8007BC04:
    /* 7C804 8007BC04 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7C808 8007BC08 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 7C80C 8007BC0C 03E00008 */  jr         $ra
    /* 7C810 8007BC10 00000000 */   nop
endlabel amAsin
    /* 7C814 8007BC14 00000000 */  nop
    /* 7C818 8007BC18 00000000 */  nop
    /* 7C81C 8007BC1C 00000000 */  nop
