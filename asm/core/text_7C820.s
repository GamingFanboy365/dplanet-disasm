.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* libultra audio: resamples a voice to its pitch. */
glabel n_alResamplePull
    /* 7C820 8007BC20 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 7C824 8007BC24 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7C828 8007BC28 AFA40038 */  sw         $a0, 0x38($sp)
    /* 7C82C 8007BC2C AFA5003C */  sw         $a1, 0x3C($sp)
    /* 7C830 8007BC30 AFA60040 */  sw         $a2, 0x40($sp)
    /* 7C834 8007BC34 8FAE0040 */  lw         $t6, 0x40($sp)
    /* 7C838 8007BC38 AFAE0034 */  sw         $t6, 0x34($sp)
    /* 7C83C 8007BC3C 240F0170 */  addiu      $t7, $zero, 0x170
    /* 7C840 8007BC40 A7AF0032 */  sh         $t7, 0x32($sp)
    /* 7C844 8007BC44 8FB80038 */  lw         $t8, 0x38($sp)
    /* 7C848 8007BC48 8F190048 */  lw         $t9, 0x48($t8)
    /* 7C84C 8007BC4C 1320001C */  beqz       $t9, .L8007BCC0
    /* 7C850 8007BC50 00000000 */   nop
    /* 7C854 8007BC54 8FA40038 */  lw         $a0, 0x38($sp)
    /* 7C858 8007BC58 27A50032 */  addiu      $a1, $sp, 0x32
    /* 7C85C 8007BC5C 240600B8 */  addiu      $a2, $zero, 0xB8
    /* 7C860 8007BC60 0C01DA64 */  jal        n_alAdpcmPull
    /* 7C864 8007BC64 8FA70040 */   lw        $a3, 0x40($sp)
    /* 7C868 8007BC68 AFA20034 */  sw         $v0, 0x34($sp)
    /* 7C86C 8007BC6C 8FA80034 */  lw         $t0, 0x34($sp)
    /* 7C870 8007BC70 25090008 */  addiu      $t1, $t0, 0x8
    /* 7C874 8007BC74 AFA90034 */  sw         $t1, 0x34($sp)
    /* 7C878 8007BC78 AFA80020 */  sw         $t0, 0x20($sp)
    /* 7C87C 8007BC7C 87AA0032 */  lh         $t2, 0x32($sp)
    /* 7C880 8007BC80 3C0100FF */  lui        $at, (0xFFFFFF >> 16)
    /* 7C884 8007BC84 3421FFFF */  ori        $at, $at, (0xFFFFFF & 0xFFFF)
    /* 7C888 8007BC88 8FAD0020 */  lw         $t5, 0x20($sp)
    /* 7C88C 8007BC8C 01415824 */  and        $t3, $t2, $at
    /* 7C890 8007BC90 3C010A00 */  lui        $at, (0xA000000 >> 16)
    /* 7C894 8007BC94 01616025 */  or         $t4, $t3, $at
    /* 7C898 8007BC98 ADAC0000 */  sw         $t4, 0x0($t5)
    /* 7C89C 8007BC9C 8FAE003C */  lw         $t6, 0x3C($sp)
    /* 7C8A0 8007BCA0 8FA90020 */  lw         $t1, 0x20($sp)
    /* 7C8A4 8007BCA4 85CF0000 */  lh         $t7, 0x0($t6)
    /* 7C8A8 8007BCA8 31F8FFFF */  andi       $t8, $t7, 0xFFFF
    /* 7C8AC 8007BCAC 0018CC00 */  sll        $t9, $t8, 16
    /* 7C8B0 8007BCB0 37280170 */  ori        $t0, $t9, 0x170
    /* 7C8B4 8007BCB4 AD280004 */  sw         $t0, 0x4($t1)
    /* 7C8B8 8007BCB8 10000062 */  b          .L8007BE44
    /* 7C8BC 8007BCBC 00000000 */   nop
  .L8007BCC0:
    /* 7C8C0 8007BCC0 8FAA0038 */  lw         $t2, 0x38($sp)
    /* 7C8C4 8007BCC4 3C01800A */  lui        $at, %hi(D_800A2730)
    /* 7C8C8 8007BCC8 D4282730 */  ldc1       $f8, %lo(D_800A2730)($at)
    /* 7C8CC 8007BCCC C5440044 */  lwc1       $f4, 0x44($t2)
    /* 7C8D0 8007BCD0 460021A1 */  cvt.d.s    $f6, $f4
    /* 7C8D4 8007BCD4 4626403C */  c.lt.d     $f8, $f6
    /* 7C8D8 8007BCD8 00000000 */  nop
    /* 7C8DC 8007BCDC 45000005 */  bc1f       .L8007BCF4
    /* 7C8E0 8007BCE0 00000000 */   nop
    /* 7C8E4 8007BCE4 3C01800A */  lui        $at, %hi(D_800A2738)
    /* 7C8E8 8007BCE8 C42A2738 */  lwc1       $f10, %lo(D_800A2738)($at)
    /* 7C8EC 8007BCEC 8FAB0038 */  lw         $t3, 0x38($sp)
    /* 7C8F0 8007BCF0 E56A0044 */  swc1       $f10, 0x44($t3)
  .L8007BCF4:
    /* 7C8F4 8007BCF4 8FAC0038 */  lw         $t4, 0x38($sp)
    /* 7C8F8 8007BCF8 3C014700 */  lui        $at, (0x47000000 >> 16)
    /* 7C8FC 8007BCFC 44819000 */  mtc1       $at, $f18
    /* 7C900 8007BD00 C5900044 */  lwc1       $f16, 0x44($t4)
    /* 7C904 8007BD04 46128102 */  mul.s      $f4, $f16, $f18
    /* 7C908 8007BD08 4600218D */  trunc.w.s  $f6, $f4
    /* 7C90C 8007BD0C 440E3000 */  mfc1       $t6, $f6
    /* 7C910 8007BD10 00000000 */  nop
    /* 7C914 8007BD14 448E4000 */  mtc1       $t6, $f8
    /* 7C918 8007BD18 00000000 */  nop
    /* 7C91C 8007BD1C 468042A0 */  cvt.s.w    $f10, $f8
    /* 7C920 8007BD20 E58A0044 */  swc1       $f10, 0x44($t4)
    /* 7C924 8007BD24 8FAF0038 */  lw         $t7, 0x38($sp)
    /* 7C928 8007BD28 3C014700 */  lui        $at, (0x47000000 >> 16)
    /* 7C92C 8007BD2C 44819000 */  mtc1       $at, $f18
    /* 7C930 8007BD30 C5F00044 */  lwc1       $f16, 0x44($t7)
    /* 7C934 8007BD34 46128103 */  div.s      $f4, $f16, $f18
    /* 7C938 8007BD38 E5E40044 */  swc1       $f4, 0x44($t7)
    /* 7C93C 8007BD3C 8FB80038 */  lw         $t8, 0x38($sp)
    /* 7C940 8007BD40 3C014338 */  lui        $at, (0x43380000 >> 16)
    /* 7C944 8007BD44 44814000 */  mtc1       $at, $f8
    /* 7C948 8007BD48 C7060044 */  lwc1       $f6, 0x44($t8)
    /* 7C94C 8007BD4C C710004C */  lwc1       $f16, 0x4C($t8)
    /* 7C950 8007BD50 46083282 */  mul.s      $f10, $f6, $f8
    /* 7C954 8007BD54 460A8480 */  add.s      $f18, $f16, $f10
    /* 7C958 8007BD58 E7B20024 */  swc1       $f18, 0x24($sp)
    /* 7C95C 8007BD5C C7A40024 */  lwc1       $f4, 0x24($sp)
    /* 7C960 8007BD60 4600218D */  trunc.w.s  $f6, $f4
    /* 7C964 8007BD64 44083000 */  mfc1       $t0, $f6
    /* 7C968 8007BD68 00000000 */  nop
    /* 7C96C 8007BD6C AFA8002C */  sw         $t0, 0x2C($sp)
    /* 7C970 8007BD70 8FA9002C */  lw         $t1, 0x2C($sp)
    /* 7C974 8007BD74 C7A80024 */  lwc1       $f8, 0x24($sp)
    /* 7C978 8007BD78 8FAA0038 */  lw         $t2, 0x38($sp)
    /* 7C97C 8007BD7C 44898000 */  mtc1       $t1, $f16
    /* 7C980 8007BD80 00000000 */  nop
    /* 7C984 8007BD84 468082A0 */  cvt.s.w    $f10, $f16
    /* 7C988 8007BD88 460A4481 */  sub.s      $f18, $f8, $f10
    /* 7C98C 8007BD8C E552004C */  swc1       $f18, 0x4C($t2)
    /* 7C990 8007BD90 8FA40038 */  lw         $a0, 0x38($sp)
    /* 7C994 8007BD94 27A50032 */  addiu      $a1, $sp, 0x32
    /* 7C998 8007BD98 8FA6002C */  lw         $a2, 0x2C($sp)
    /* 7C99C 8007BD9C 0C01DA64 */  jal        n_alAdpcmPull
    /* 7C9A0 8007BDA0 8FA70040 */   lw        $a3, 0x40($sp)
    /* 7C9A4 8007BDA4 AFA20034 */  sw         $v0, 0x34($sp)
    /* 7C9A8 8007BDA8 8FAB0038 */  lw         $t3, 0x38($sp)
    /* 7C9AC 8007BDAC 3C014700 */  lui        $at, (0x47000000 >> 16)
    /* 7C9B0 8007BDB0 44813000 */  mtc1       $at, $f6
    /* 7C9B4 8007BDB4 C5640044 */  lwc1       $f4, 0x44($t3)
    /* 7C9B8 8007BDB8 46062402 */  mul.s      $f16, $f4, $f6
    /* 7C9BC 8007BDBC 4600820D */  trunc.w.s  $f8, $f16
    /* 7C9C0 8007BDC0 440E4000 */  mfc1       $t6, $f8
    /* 7C9C4 8007BDC4 00000000 */  nop
    /* 7C9C8 8007BDC8 AFAE0028 */  sw         $t6, 0x28($sp)
    /* 7C9CC 8007BDCC 8FAC0034 */  lw         $t4, 0x34($sp)
    /* 7C9D0 8007BDD0 258F0008 */  addiu      $t7, $t4, 0x8
    /* 7C9D4 8007BDD4 AFAF0034 */  sw         $t7, 0x34($sp)
    /* 7C9D8 8007BDD8 AFAC001C */  sw         $t4, 0x1C($sp)
    /* 7C9DC 8007BDDC 8FB80038 */  lw         $t8, 0x38($sp)
    /* 7C9E0 8007BDE0 0C01F7A0 */  jal        osVirtualToPhysical
    /* 7C9E4 8007BDE4 8F040040 */   lw        $a0, 0x40($t8)
    /* 7C9E8 8007BDE8 3C0100FF */  lui        $at, (0xFFFFFF >> 16)
    /* 7C9EC 8007BDEC 3421FFFF */  ori        $at, $at, (0xFFFFFF & 0xFFFF)
    /* 7C9F0 8007BDF0 8FA9001C */  lw         $t1, 0x1C($sp)
    /* 7C9F4 8007BDF4 0041C824 */  and        $t9, $v0, $at
    /* 7C9F8 8007BDF8 3C010500 */  lui        $at, (0x5000000 >> 16)
    /* 7C9FC 8007BDFC 03214025 */  or         $t0, $t9, $at
    /* 7CA00 8007BE00 AD280000 */  sw         $t0, 0x0($t1)
    /* 7CA04 8007BE04 8FAA0038 */  lw         $t2, 0x38($sp)
    /* 7CA08 8007BE08 8FAC0028 */  lw         $t4, 0x28($sp)
    /* 7CA0C 8007BE0C 87A80032 */  lh         $t0, 0x32($sp)
    /* 7CA10 8007BE10 8D4B0050 */  lw         $t3, 0x50($t2)
    /* 7CA14 8007BE14 318FFFFF */  andi       $t7, $t4, 0xFFFF
    /* 7CA18 8007BE18 000FC380 */  sll        $t8, $t7, 14
    /* 7CA1C 8007BE1C 316D0003 */  andi       $t5, $t3, 0x3
    /* 7CA20 8007BE20 000D7780 */  sll        $t6, $t5, 30
    /* 7CA24 8007BE24 8FAD001C */  lw         $t5, 0x1C($sp)
    /* 7CA28 8007BE28 31090FFF */  andi       $t1, $t0, 0xFFF
    /* 7CA2C 8007BE2C 00095080 */  sll        $t2, $t1, 2
    /* 7CA30 8007BE30 01D8C825 */  or         $t9, $t6, $t8
    /* 7CA34 8007BE34 032A5825 */  or         $t3, $t9, $t2
    /* 7CA38 8007BE38 ADAB0004 */  sw         $t3, 0x4($t5)
    /* 7CA3C 8007BE3C 8FAC0038 */  lw         $t4, 0x38($sp)
    /* 7CA40 8007BE40 AD800050 */  sw         $zero, 0x50($t4)
  .L8007BE44:
    /* 7CA44 8007BE44 10000003 */  b          .L8007BE54
    /* 7CA48 8007BE48 8FA20034 */   lw        $v0, 0x34($sp)
    /* 7CA4C 8007BE4C 10000001 */  b          .L8007BE54
    /* 7CA50 8007BE50 00000000 */   nop
  .L8007BE54:
    /* 7CA54 8007BE54 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7CA58 8007BE58 27BD0038 */  addiu      $sp, $sp, 0x38
    /* 7CA5C 8007BE5C 03E00008 */  jr         $ra
    /* 7CA60 8007BE60 00000000 */   nop
endlabel n_alResamplePull

/* parameter handler of the resampler */
glabel n_alResampleParam
    /* 7CA64 8007BE64 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 7CA68 8007BE68 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7CA6C 8007BE6C AFA40018 */  sw         $a0, 0x18($sp)
    /* 7CA70 8007BE70 AFA5001C */  sw         $a1, 0x1C($sp)
    /* 7CA74 8007BE74 AFA60020 */  sw         $a2, 0x20($sp)
    /* 7CA78 8007BE78 8FA40018 */  lw         $a0, 0x18($sp)
    /* 7CA7C 8007BE7C 8FA5001C */  lw         $a1, 0x1C($sp)
    /* 7CA80 8007BE80 0C01DC0E */  jal        n_alLoadParam
    /* 7CA84 8007BE84 8FA60020 */   lw        $a2, 0x20($sp)
    /* 7CA88 8007BE88 10000003 */  b          .L8007BE98
    /* 7CA8C 8007BE8C 00001025 */   or        $v0, $zero, $zero
    /* 7CA90 8007BE90 10000001 */  b          .L8007BE98
    /* 7CA94 8007BE94 00000000 */   nop
  .L8007BE98:
    /* 7CA98 8007BE98 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7CA9C 8007BE9C 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 7CAA0 8007BEA0 03E00008 */  jr         $ra
    /* 7CAA4 8007BEA4 00000000 */   nop
endlabel n_alResampleParam
    /* 7CAA8 8007BEA8 00000000 */  nop
    /* 7CAAC 8007BEAC 00000000 */  nop
