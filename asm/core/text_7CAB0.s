.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Exponential function by its series. */
glabel exp
    /* 7CAB0 8007BEB0 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 7CAB4 8007BEB4 46006005 */  abs.s      $f0, $f12
    /* 7CAB8 8007BEB8 E7A0000C */  swc1       $f0, 0xC($sp)
    /* 7CABC 8007BEBC 3C013400 */  lui        $at, (0x34000000 >> 16)
    /* 7CAC0 8007BEC0 44813000 */  mtc1       $at, $f6
    /* 7CAC4 8007BEC4 C7A4000C */  lwc1       $f4, 0xC($sp)
    /* 7CAC8 8007BEC8 4606203C */  c.lt.s     $f4, $f6
    /* 7CACC 8007BECC 00000000 */  nop
    /* 7CAD0 8007BED0 45000005 */  bc1f       .L8007BEE8
    /* 7CAD4 8007BED4 00000000 */   nop
    /* 7CAD8 8007BED8 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 7CADC 8007BEDC 44810000 */  mtc1       $at, $f0
    /* 7CAE0 8007BEE0 10000065 */  b          .L8007C078
    /* 7CAE4 8007BEE4 00000000 */   nop
  .L8007BEE8:
    /* 7CAE8 8007BEE8 3C01800A */  lui        $at, %hi(D_800A2740)
    /* 7CAEC 8007BEEC C42A2740 */  lwc1       $f10, %lo(D_800A2740)($at)
    /* 7CAF0 8007BEF0 C7A8000C */  lwc1       $f8, 0xC($sp)
    /* 7CAF4 8007BEF4 460A4403 */  div.s      $f16, $f8, $f10
    /* 7CAF8 8007BEF8 4600848D */  trunc.w.s  $f18, $f16
    /* 7CAFC 8007BEFC 440F9000 */  mfc1       $t7, $f18
    /* 7CB00 8007BF00 00000000 */  nop
    /* 7CB04 8007BF04 AFAF0004 */  sw         $t7, 0x4($sp)
    /* 7CB08 8007BF08 8FB80004 */  lw         $t8, 0x4($sp)
    /* 7CB0C 8007BF0C 2B010401 */  slti       $at, $t8, 0x401
    /* 7CB10 8007BF10 1420000F */  bnez       $at, .L8007BF50
    /* 7CB14 8007BF14 00000000 */   nop
    /* 7CB18 8007BF18 44802000 */  mtc1       $zero, $f4
    /* 7CB1C 8007BF1C 00000000 */  nop
    /* 7CB20 8007BF20 460C203E */  c.le.s     $f4, $f12
    /* 7CB24 8007BF24 00000000 */  nop
    /* 7CB28 8007BF28 45000006 */  bc1f       .L8007BF44
    /* 7CB2C 8007BF2C 00000000 */   nop
    /* 7CB30 8007BF30 3C01800A */  lui        $at, %hi(D_800A2744)
    /* 7CB34 8007BF34 10000050 */  b          .L8007C078
    /* 7CB38 8007BF38 C4202744 */   lwc1      $f0, %lo(D_800A2744)($at)
    /* 7CB3C 8007BF3C 10000004 */  b          .L8007BF50
    /* 7CB40 8007BF40 00000000 */   nop
  .L8007BF44:
    /* 7CB44 8007BF44 44800000 */  mtc1       $zero, $f0
    /* 7CB48 8007BF48 1000004B */  b          .L8007C078
    /* 7CB4C 8007BF4C 00000000 */   nop
  .L8007BF50:
    /* 7CB50 8007BF50 8FB90004 */  lw         $t9, 0x4($sp)
    /* 7CB54 8007BF54 3C01800A */  lui        $at, %hi(D_800A2748)
    /* 7CB58 8007BF58 C42A2748 */  lwc1       $f10, %lo(D_800A2748)($at)
    /* 7CB5C 8007BF5C 44993000 */  mtc1       $t9, $f6
    /* 7CB60 8007BF60 C7B2000C */  lwc1       $f18, 0xC($sp)
    /* 7CB64 8007BF64 46803220 */  cvt.s.w    $f8, $f6
    /* 7CB68 8007BF68 460A4402 */  mul.s      $f16, $f8, $f10
    /* 7CB6C 8007BF6C 46109101 */  sub.s      $f4, $f18, $f16
    /* 7CB70 8007BF70 E7A40010 */  swc1       $f4, 0x10($sp)
    /* 7CB74 8007BF74 24080001 */  addiu      $t0, $zero, 0x1
    /* 7CB78 8007BF78 AFA80008 */  sw         $t0, 0x8($sp)
    /* 7CB7C 8007BF7C 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 7CB80 8007BF80 44813000 */  mtc1       $at, $f6
    /* 7CB84 8007BF84 00000000 */  nop
    /* 7CB88 8007BF88 E7A6001C */  swc1       $f6, 0x1C($sp)
    /* 7CB8C 8007BF8C 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 7CB90 8007BF90 44814000 */  mtc1       $at, $f8
    /* 7CB94 8007BF94 00000000 */  nop
    /* 7CB98 8007BF98 E7A80018 */  swc1       $f8, 0x18($sp)
  .L8007BF9C:
    /* 7CB9C 8007BF9C C7AA001C */  lwc1       $f10, 0x1C($sp)
    /* 7CBA0 8007BFA0 E7AA0014 */  swc1       $f10, 0x14($sp)
    /* 7CBA4 8007BFA4 8FA90008 */  lw         $t1, 0x8($sp)
    /* 7CBA8 8007BFA8 C7B20010 */  lwc1       $f18, 0x10($sp)
    /* 7CBAC 8007BFAC C7A80018 */  lwc1       $f8, 0x18($sp)
    /* 7CBB0 8007BFB0 44898000 */  mtc1       $t1, $f16
    /* 7CBB4 8007BFB4 00000000 */  nop
    /* 7CBB8 8007BFB8 46808120 */  cvt.s.w    $f4, $f16
    /* 7CBBC 8007BFBC 46049183 */  div.s      $f6, $f18, $f4
    /* 7CBC0 8007BFC0 46064282 */  mul.s      $f10, $f8, $f6
    /* 7CBC4 8007BFC4 E7AA0018 */  swc1       $f10, 0x18($sp)
    /* 7CBC8 8007BFC8 C7B0001C */  lwc1       $f16, 0x1C($sp)
    /* 7CBCC 8007BFCC C7B20018 */  lwc1       $f18, 0x18($sp)
    /* 7CBD0 8007BFD0 46128100 */  add.s      $f4, $f16, $f18
    /* 7CBD4 8007BFD4 E7A4001C */  swc1       $f4, 0x1C($sp)
    /* 7CBD8 8007BFD8 8FAA0008 */  lw         $t2, 0x8($sp)
    /* 7CBDC 8007BFDC 254B0001 */  addiu      $t3, $t2, 0x1
    /* 7CBE0 8007BFE0 AFAB0008 */  sw         $t3, 0x8($sp)
    /* 7CBE4 8007BFE4 C7A8001C */  lwc1       $f8, 0x1C($sp)
    /* 7CBE8 8007BFE8 C7A60014 */  lwc1       $f6, 0x14($sp)
    /* 7CBEC 8007BFEC 46064032 */  c.eq.s     $f8, $f6
    /* 7CBF0 8007BFF0 00000000 */  nop
    /* 7CBF4 8007BFF4 4500FFE9 */  bc1f       .L8007BF9C
    /* 7CBF8 8007BFF8 00000000 */   nop
    /* 7CBFC 8007BFFC 8FAC0004 */  lw         $t4, 0x4($sp)
    /* 7CC00 8007C000 1180000C */  beqz       $t4, .L8007C034
    /* 7CC04 8007C004 00000000 */   nop
  .L8007C008:
    /* 7CC08 8007C008 3C014000 */  lui        $at, (0x40000000 >> 16)
    /* 7CC0C 8007C00C 44818000 */  mtc1       $at, $f16
    /* 7CC10 8007C010 C7AA001C */  lwc1       $f10, 0x1C($sp)
    /* 7CC14 8007C014 46105482 */  mul.s      $f18, $f10, $f16
    /* 7CC18 8007C018 E7B2001C */  swc1       $f18, 0x1C($sp)
    /* 7CC1C 8007C01C 8FAD0004 */  lw         $t5, 0x4($sp)
    /* 7CC20 8007C020 25AEFFFF */  addiu      $t6, $t5, -0x1
    /* 7CC24 8007C024 AFAE0004 */  sw         $t6, 0x4($sp)
    /* 7CC28 8007C028 8FAF0004 */  lw         $t7, 0x4($sp)
    /* 7CC2C 8007C02C 15E0FFF6 */  bnez       $t7, .L8007C008
    /* 7CC30 8007C030 00000000 */   nop
  .L8007C034:
    /* 7CC34 8007C034 44802000 */  mtc1       $zero, $f4
    /* 7CC38 8007C038 00000000 */  nop
    /* 7CC3C 8007C03C 460C203E */  c.le.s     $f4, $f12
    /* 7CC40 8007C040 00000000 */  nop
    /* 7CC44 8007C044 45000005 */  bc1f       .L8007C05C
    /* 7CC48 8007C048 00000000 */   nop
    /* 7CC4C 8007C04C 1000000A */  b          .L8007C078
    /* 7CC50 8007C050 C7A0001C */   lwc1      $f0, 0x1C($sp)
    /* 7CC54 8007C054 10000006 */  b          .L8007C070
    /* 7CC58 8007C058 00000000 */   nop
  .L8007C05C:
    /* 7CC5C 8007C05C 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 7CC60 8007C060 44814000 */  mtc1       $at, $f8
    /* 7CC64 8007C064 C7A6001C */  lwc1       $f6, 0x1C($sp)
    /* 7CC68 8007C068 10000003 */  b          .L8007C078
    /* 7CC6C 8007C06C 46064003 */   div.s     $f0, $f8, $f6
  .L8007C070:
    /* 7CC70 8007C070 10000001 */  b          .L8007C078
    /* 7CC74 8007C074 00000000 */   nop
  .L8007C078:
    /* 7CC78 8007C078 03E00008 */  jr         $ra
    /* 7CC7C 8007C07C 27BD0020 */   addiu     $sp, $sp, 0x20
endlabel exp

/* Natural logarithm by halving and a series. */
glabel log
    /* 7CC80 8007C080 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 7CC84 8007C084 44802000 */  mtc1       $zero, $f4
    /* 7CC88 8007C088 00000000 */  nop
    /* 7CC8C 8007C08C 4604603C */  c.lt.s     $f12, $f4
    /* 7CC90 8007C090 00000000 */  nop
    /* 7CC94 8007C094 45000004 */  bc1f       .L8007C0A8
    /* 7CC98 8007C098 00000000 */   nop
    /* 7CC9C 8007C09C 44800000 */  mtc1       $zero, $f0
    /* 7CCA0 8007C0A0 10000069 */  b          .L8007C248
    /* 7CCA4 8007C0A4 00000000 */   nop
  .L8007C0A8:
    /* 7CCA8 8007C0A8 44803000 */  mtc1       $zero, $f6
    /* 7CCAC 8007C0AC 00000000 */  nop
    /* 7CCB0 8007C0B0 46066032 */  c.eq.s     $f12, $f6
    /* 7CCB4 8007C0B4 00000000 */  nop
    /* 7CCB8 8007C0B8 45000004 */  bc1f       .L8007C0CC
    /* 7CCBC 8007C0BC 00000000 */   nop
    /* 7CCC0 8007C0C0 44800000 */  mtc1       $zero, $f0
    /* 7CCC4 8007C0C4 10000060 */  b          .L8007C248
    /* 7CCC8 8007C0C8 00000000 */   nop
  .L8007C0CC:
    /* 7CCCC 8007C0CC 44804000 */  mtc1       $zero, $f8
    /* 7CCD0 8007C0D0 00000000 */  nop
    /* 7CCD4 8007C0D4 E7A80008 */  swc1       $f8, 0x8($sp)
    /* 7CCD8 8007C0D8 3C014000 */  lui        $at, (0x40000000 >> 16)
    /* 7CCDC 8007C0DC 44815000 */  mtc1       $at, $f10
    /* 7CCE0 8007C0E0 00000000 */  nop
    /* 7CCE4 8007C0E4 460C503E */  c.le.s     $f10, $f12
    /* 7CCE8 8007C0E8 00000000 */  nop
    /* 7CCEC 8007C0EC 45000011 */  bc1f       .L8007C134
    /* 7CCF0 8007C0F0 00000000 */   nop
  .L8007C0F4:
    /* 7CCF4 8007C0F4 3C014000 */  lui        $at, (0x40000000 >> 16)
    /* 7CCF8 8007C0F8 44818000 */  mtc1       $at, $f16
    /* 7CCFC 8007C0FC 00000000 */  nop
    /* 7CD00 8007C100 46106303 */  div.s      $f12, $f12, $f16
    /* 7CD04 8007C104 3C01800A */  lui        $at, %hi(D_800A2750)
    /* 7CD08 8007C108 C4242750 */  lwc1       $f4, %lo(D_800A2750)($at)
    /* 7CD0C 8007C10C C7B20008 */  lwc1       $f18, 0x8($sp)
    /* 7CD10 8007C110 46049180 */  add.s      $f6, $f18, $f4
    /* 7CD14 8007C114 E7A60008 */  swc1       $f6, 0x8($sp)
    /* 7CD18 8007C118 3C014000 */  lui        $at, (0x40000000 >> 16)
    /* 7CD1C 8007C11C 44814000 */  mtc1       $at, $f8
    /* 7CD20 8007C120 00000000 */  nop
    /* 7CD24 8007C124 460C403E */  c.le.s     $f8, $f12
    /* 7CD28 8007C128 00000000 */  nop
    /* 7CD2C 8007C12C 4501FFF1 */  bc1t       .L8007C0F4
    /* 7CD30 8007C130 00000000 */   nop
  .L8007C134:
    /* 7CD34 8007C134 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 7CD38 8007C138 44815000 */  mtc1       $at, $f10
    /* 7CD3C 8007C13C 00000000 */  nop
    /* 7CD40 8007C140 460A603C */  c.lt.s     $f12, $f10
    /* 7CD44 8007C144 00000000 */  nop
    /* 7CD48 8007C148 45000012 */  bc1f       .L8007C194
    /* 7CD4C 8007C14C 00000000 */   nop
  .L8007C150:
    /* 7CD50 8007C150 3C014000 */  lui        $at, (0x40000000 >> 16)
    /* 7CD54 8007C154 44818000 */  mtc1       $at, $f16
    /* 7CD58 8007C158 00000000 */  nop
    /* 7CD5C 8007C15C 46106302 */  mul.s      $f12, $f12, $f16
    /* 7CD60 8007C160 00000000 */  nop
    /* 7CD64 8007C164 3C01800A */  lui        $at, %hi(D_800A2754)
    /* 7CD68 8007C168 C4242754 */  lwc1       $f4, %lo(D_800A2754)($at)
    /* 7CD6C 8007C16C C7B20008 */  lwc1       $f18, 0x8($sp)
    /* 7CD70 8007C170 46049181 */  sub.s      $f6, $f18, $f4
    /* 7CD74 8007C174 E7A60008 */  swc1       $f6, 0x8($sp)
    /* 7CD78 8007C178 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 7CD7C 8007C17C 44814000 */  mtc1       $at, $f8
    /* 7CD80 8007C180 00000000 */  nop
    /* 7CD84 8007C184 4608603C */  c.lt.s     $f12, $f8
    /* 7CD88 8007C188 00000000 */  nop
    /* 7CD8C 8007C18C 4501FFF0 */  bc1t       .L8007C150
    /* 7CD90 8007C190 00000000 */   nop
  .L8007C194:
    /* 7CD94 8007C194 240E0001 */  addiu      $t6, $zero, 0x1
    /* 7CD98 8007C198 AFAE0014 */  sw         $t6, 0x14($sp)
    /* 7CD9C 8007C19C 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 7CDA0 8007C1A0 44815000 */  mtc1       $at, $f10
    /* 7CDA4 8007C1A4 44819000 */  mtc1       $at, $f18
    /* 7CDA8 8007C1A8 460A6401 */  sub.s      $f16, $f12, $f10
    /* 7CDAC 8007C1AC 46126100 */  add.s      $f4, $f12, $f18
    /* 7CDB0 8007C1B0 46048183 */  div.s      $f6, $f16, $f4
    /* 7CDB4 8007C1B4 E7A60010 */  swc1       $f6, 0x10($sp)
    /* 7CDB8 8007C1B8 3C014000 */  lui        $at, (0x40000000 >> 16)
    /* 7CDBC 8007C1BC 44814000 */  mtc1       $at, $f8
    /* 7CDC0 8007C1C0 C7AA0010 */  lwc1       $f10, 0x10($sp)
    /* 7CDC4 8007C1C4 460A4482 */  mul.s      $f18, $f8, $f10
    /* 7CDC8 8007C1C8 E7B2000C */  swc1       $f18, 0xC($sp)
    /* 7CDCC 8007C1CC C7B00010 */  lwc1       $f16, 0x10($sp)
    /* 7CDD0 8007C1D0 46108102 */  mul.s      $f4, $f16, $f16
    /* 7CDD4 8007C1D4 E7A40010 */  swc1       $f4, 0x10($sp)
  .L8007C1D8:
    /* 7CDD8 8007C1D8 C7A60008 */  lwc1       $f6, 0x8($sp)
    /* 7CDDC 8007C1DC E7A60004 */  swc1       $f6, 0x4($sp)
    /* 7CDE0 8007C1E0 8FAF0014 */  lw         $t7, 0x14($sp)
    /* 7CDE4 8007C1E4 C7A8000C */  lwc1       $f8, 0xC($sp)
    /* 7CDE8 8007C1E8 C7A40008 */  lwc1       $f4, 0x8($sp)
    /* 7CDEC 8007C1EC 448F5000 */  mtc1       $t7, $f10
    /* 7CDF0 8007C1F0 00000000 */  nop
    /* 7CDF4 8007C1F4 468054A0 */  cvt.s.w    $f18, $f10
    /* 7CDF8 8007C1F8 46124403 */  div.s      $f16, $f8, $f18
    /* 7CDFC 8007C1FC 46102180 */  add.s      $f6, $f4, $f16
    /* 7CE00 8007C200 E7A60008 */  swc1       $f6, 0x8($sp)
    /* 7CE04 8007C204 C7AA000C */  lwc1       $f10, 0xC($sp)
    /* 7CE08 8007C208 C7A80010 */  lwc1       $f8, 0x10($sp)
    /* 7CE0C 8007C20C 46085482 */  mul.s      $f18, $f10, $f8
    /* 7CE10 8007C210 E7B2000C */  swc1       $f18, 0xC($sp)
    /* 7CE14 8007C214 8FB80014 */  lw         $t8, 0x14($sp)
    /* 7CE18 8007C218 27190002 */  addiu      $t9, $t8, 0x2
    /* 7CE1C 8007C21C AFB90014 */  sw         $t9, 0x14($sp)
    /* 7CE20 8007C220 C7A40008 */  lwc1       $f4, 0x8($sp)
    /* 7CE24 8007C224 C7B00004 */  lwc1       $f16, 0x4($sp)
    /* 7CE28 8007C228 46102032 */  c.eq.s     $f4, $f16
    /* 7CE2C 8007C22C 00000000 */  nop
    /* 7CE30 8007C230 4500FFE9 */  bc1f       .L8007C1D8
    /* 7CE34 8007C234 00000000 */   nop
    /* 7CE38 8007C238 10000003 */  b          .L8007C248
    /* 7CE3C 8007C23C C7A00008 */   lwc1      $f0, 0x8($sp)
    /* 7CE40 8007C240 10000001 */  b          .L8007C248
    /* 7CE44 8007C244 00000000 */   nop
  .L8007C248:
    /* 7CE48 8007C248 03E00008 */  jr         $ra
    /* 7CE4C 8007C24C 27BD0018 */   addiu     $sp, $sp, 0x18
endlabel log

/* Posts a controller event for a channel. */
glabel n_alCSPSendController
    /* 7CE50 8007C250 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 7CE54 8007C254 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7CE58 8007C258 AFA40030 */  sw         $a0, 0x30($sp)
    /* 7CE5C 8007C25C AFA50034 */  sw         $a1, 0x34($sp)
    /* 7CE60 8007C260 AFA60038 */  sw         $a2, 0x38($sp)
    /* 7CE64 8007C264 AFA7003C */  sw         $a3, 0x3C($sp)
    /* 7CE68 8007C268 240E0002 */  addiu      $t6, $zero, 0x2
    /* 7CE6C 8007C26C A7AE0020 */  sh         $t6, 0x20($sp)
    /* 7CE70 8007C270 AFA00024 */  sw         $zero, 0x24($sp)
    /* 7CE74 8007C274 93AF003B */  lbu        $t7, 0x3B($sp)
    /* 7CE78 8007C278 A3AF0028 */  sb         $t7, 0x28($sp)
    /* 7CE7C 8007C27C 93B8003F */  lbu        $t8, 0x3F($sp)
    /* 7CE80 8007C280 A3B80029 */  sb         $t8, 0x29($sp)
    /* 7CE84 8007C284 93B90043 */  lbu        $t9, 0x43($sp)
    /* 7CE88 8007C288 A3B9002A */  sb         $t9, 0x2A($sp)
    /* 7CE8C 8007C28C AFA0002C */  sw         $zero, 0x2C($sp)
    /* 7CE90 8007C290 8FA80034 */  lw         $t0, 0x34($sp)
    /* 7CE94 8007C294 AFA8001C */  sw         $t0, 0x1C($sp)
    /* 7CE98 8007C298 8FA40030 */  lw         $a0, 0x30($sp)
    /* 7CE9C 8007C29C 27A50020 */  addiu      $a1, $sp, 0x20
    /* 7CEA0 8007C2A0 8FA6001C */  lw         $a2, 0x1C($sp)
    /* 7CEA4 8007C2A4 00003825 */  or         $a3, $zero, $zero
    /* 7CEA8 8007C2A8 0C01AE9C */  jal        n_alEvtqPostEvent
    /* 7CEAC 8007C2AC 24840048 */   addiu     $a0, $a0, 0x48
    /* 7CEB0 8007C2B0 10000001 */  b          .L8007C2B8
    /* 7CEB4 8007C2B4 00000000 */   nop
  .L8007C2B8:
    /* 7CEB8 8007C2B8 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7CEBC 8007C2BC 27BD0030 */  addiu      $sp, $sp, 0x30
    /* 7CEC0 8007C2C0 03E00008 */  jr         $ra
    /* 7CEC4 8007C2C4 00000000 */   nop
endlabel n_alCSPSendController
    /* 7CEC8 8007C2C8 00000000 */  nop
    /* 7CECC 8007C2CC 00000000 */  nop
