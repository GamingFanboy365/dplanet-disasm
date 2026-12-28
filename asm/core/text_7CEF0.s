.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Reads the arc cosine table in three ranges of accuracy. */
glabel acosTableRead
    /* 7CEF0 8007C2F0 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 7CEF4 8007C2F4 28817FE0 */  slti       $at, $a0, 0x7FE0
    /* 7CEF8 8007C2F8 1420000A */  bnez       $at, .L8007C324
    /* 7CEFC 8007C2FC 00000000 */   nop
    /* 7CF00 8007C300 240E0007 */  addiu      $t6, $zero, 0x7
    /* 7CF04 8007C304 AFAE0008 */  sw         $t6, 0x8($sp)
    /* 7CF08 8007C308 240F0003 */  addiu      $t7, $zero, 0x3
    /* 7CF0C 8007C30C AFAF0004 */  sw         $t7, 0x4($sp)
    /* 7CF10 8007C310 3C188009 */  lui        $t8, %hi(D_80096C2C)
    /* 7CF14 8007C314 27186C2C */  addiu      $t8, $t8, %lo(D_80096C2C)
    /* 7CF18 8007C318 AFB80000 */  sw         $t8, 0x0($sp)
    /* 7CF1C 8007C31C 10000014 */  b          .L8007C370
    /* 7CF20 8007C320 24848020 */   addiu     $a0, $a0, -0x7FE0
  .L8007C324:
    /* 7CF24 8007C324 28817800 */  slti       $at, $a0, 0x7800
    /* 7CF28 8007C328 1420000A */  bnez       $at, .L8007C354
    /* 7CF2C 8007C32C 00000000 */   nop
    /* 7CF30 8007C330 2419001F */  addiu      $t9, $zero, 0x1F
    /* 7CF34 8007C334 AFB90008 */  sw         $t9, 0x8($sp)
    /* 7CF38 8007C338 24080005 */  addiu      $t0, $zero, 0x5
    /* 7CF3C 8007C33C AFA80004 */  sw         $t0, 0x4($sp)
    /* 7CF40 8007C340 3C098009 */  lui        $t1, %hi(D_80096BAC)
    /* 7CF44 8007C344 25296BAC */  addiu      $t1, $t1, %lo(D_80096BAC)
    /* 7CF48 8007C348 AFA90000 */  sw         $t1, 0x0($sp)
    /* 7CF4C 8007C34C 10000008 */  b          .L8007C370
    /* 7CF50 8007C350 24848800 */   addiu     $a0, $a0, -0x7800
  .L8007C354:
    /* 7CF54 8007C354 240A01FF */  addiu      $t2, $zero, 0x1FF
    /* 7CF58 8007C358 AFAA0008 */  sw         $t2, 0x8($sp)
    /* 7CF5C 8007C35C 240B0009 */  addiu      $t3, $zero, 0x9
    /* 7CF60 8007C360 AFAB0004 */  sw         $t3, 0x4($sp)
    /* 7CF64 8007C364 3C0C8009 */  lui        $t4, %hi(D_80096B30)
    /* 7CF68 8007C368 258C6B30 */  addiu      $t4, $t4, %lo(D_80096B30)
    /* 7CF6C 8007C36C AFAC0000 */  sw         $t4, 0x0($sp)
  .L8007C370:
    /* 7CF70 8007C370 8FAD0004 */  lw         $t5, 0x4($sp)
    /* 7CF74 8007C374 01A47007 */  srav       $t6, $a0, $t5
    /* 7CF78 8007C378 AFAE000C */  sw         $t6, 0xC($sp)
    /* 7CF7C 8007C37C 8FB8000C */  lw         $t8, 0xC($sp)
    /* 7CF80 8007C380 8FAF0000 */  lw         $t7, 0x0($sp)
    /* 7CF84 8007C384 0018C840 */  sll        $t9, $t8, 1
    /* 7CF88 8007C388 01F94021 */  addu       $t0, $t7, $t9
    /* 7CF8C 8007C38C 95090000 */  lhu        $t1, 0x0($t0)
    /* 7CF90 8007C390 AFA90014 */  sw         $t1, 0x14($sp)
    /* 7CF94 8007C394 8FAB000C */  lw         $t3, 0xC($sp)
    /* 7CF98 8007C398 8FAA0000 */  lw         $t2, 0x0($sp)
    /* 7CF9C 8007C39C 000B6040 */  sll        $t4, $t3, 1
    /* 7CFA0 8007C3A0 014C6821 */  addu       $t5, $t2, $t4
    /* 7CFA4 8007C3A4 95AE0002 */  lhu        $t6, 0x2($t5)
    /* 7CFA8 8007C3A8 AFAE0010 */  sw         $t6, 0x10($sp)
    /* 7CFAC 8007C3AC 8FB80014 */  lw         $t8, 0x14($sp)
    /* 7CFB0 8007C3B0 8FAF0010 */  lw         $t7, 0x10($sp)
    /* 7CFB4 8007C3B4 8FA80008 */  lw         $t0, 0x8($sp)
    /* 7CFB8 8007C3B8 8FAA0004 */  lw         $t2, 0x4($sp)
    /* 7CFBC 8007C3BC 030FC823 */  subu       $t9, $t8, $t7
    /* 7CFC0 8007C3C0 00884824 */  and        $t1, $a0, $t0
    /* 7CFC4 8007C3C4 03290019 */  multu      $t9, $t1
    /* 7CFC8 8007C3C8 00005812 */  mflo       $t3
    /* 7CFCC 8007C3CC 014B6007 */  srav       $t4, $t3, $t2
    /* 7CFD0 8007C3D0 030C6823 */  subu       $t5, $t8, $t4
    /* 7CFD4 8007C3D4 AFAD0014 */  sw         $t5, 0x14($sp)
    /* 7CFD8 8007C3D8 10000003 */  b          .L8007C3E8
    /* 7CFDC 8007C3DC 8FA20014 */   lw        $v0, 0x14($sp)
    /* 7CFE0 8007C3E0 10000001 */  b          .L8007C3E8
    /* 7CFE4 8007C3E4 00000000 */   nop
  .L8007C3E8:
    /* 7CFE8 8007C3E8 03E00008 */  jr         $ra
    /* 7CFEC 8007C3EC 27BD0018 */   addiu     $sp, $sp, 0x18
endlabel acosTableRead

/* Arc cosine with integers. */
glabel acoss
    /* 7CFF0 8007C3F0 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 7CFF4 8007C3F4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7CFF8 8007C3F8 AFA40020 */  sw         $a0, 0x20($sp)
    /* 7CFFC 8007C3FC 87AE0022 */  lh         $t6, 0x22($sp)
    /* 7D000 8007C400 05C00004 */  bltz       $t6, .L8007C414
    /* 7D004 8007C404 00000000 */   nop
    /* 7D008 8007C408 87AF0022 */  lh         $t7, 0x22($sp)
    /* 7D00C 8007C40C 10000004 */  b          .L8007C420
    /* 7D010 8007C410 AFAF001C */   sw        $t7, 0x1C($sp)
  .L8007C414:
    /* 7D014 8007C414 87B80022 */  lh         $t8, 0x22($sp)
    /* 7D018 8007C418 0018C823 */  negu       $t9, $t8
    /* 7D01C 8007C41C AFB9001C */  sw         $t9, 0x1C($sp)
  .L8007C420:
    /* 7D020 8007C420 0C01F0BC */  jal        acosTableRead
    /* 7D024 8007C424 8FA4001C */   lw        $a0, 0x1C($sp)
    /* 7D028 8007C428 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 7D02C 8007C42C 87A80022 */  lh         $t0, 0x22($sp)
    /* 7D030 8007C430 05010005 */  bgez       $t0, .L8007C448
    /* 7D034 8007C434 00000000 */   nop
    /* 7D038 8007C438 8FA9001C */  lw         $t1, 0x1C($sp)
    /* 7D03C 8007C43C 340AFFFF */  ori        $t2, $zero, 0xFFFF
    /* 7D040 8007C440 01495823 */  subu       $t3, $t2, $t1
    /* 7D044 8007C444 AFAB001C */  sw         $t3, 0x1C($sp)
  .L8007C448:
    /* 7D048 8007C448 10000003 */  b          .L8007C458
    /* 7D04C 8007C44C 97A2001E */   lhu       $v0, 0x1E($sp)
    /* 7D050 8007C450 10000001 */  b          .L8007C458
    /* 7D054 8007C454 00000000 */   nop
  .L8007C458:
    /* 7D058 8007C458 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7D05C 8007C45C 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 7D060 8007C460 03E00008 */  jr         $ra
    /* 7D064 8007C464 00000000 */   nop
endlabel acoss

/* Arc sine with integers. */
glabel asins
    /* 7D068 8007C468 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 7D06C 8007C46C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7D070 8007C470 AFA40020 */  sw         $a0, 0x20($sp)
    /* 7D074 8007C474 87AE0022 */  lh         $t6, 0x22($sp)
    /* 7D078 8007C478 05C00004 */  bltz       $t6, .L8007C48C
    /* 7D07C 8007C47C 00000000 */   nop
    /* 7D080 8007C480 87AF0022 */  lh         $t7, 0x22($sp)
    /* 7D084 8007C484 10000004 */  b          .L8007C498
    /* 7D088 8007C488 AFAF001C */   sw        $t7, 0x1C($sp)
  .L8007C48C:
    /* 7D08C 8007C48C 87B80022 */  lh         $t8, 0x22($sp)
    /* 7D090 8007C490 0018C823 */  negu       $t9, $t8
    /* 7D094 8007C494 AFB9001C */  sw         $t9, 0x1C($sp)
  .L8007C498:
    /* 7D098 8007C498 0C01F0BC */  jal        acosTableRead
    /* 7D09C 8007C49C 8FA4001C */   lw        $a0, 0x1C($sp)
    /* 7D0A0 8007C4A0 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 7D0A4 8007C4A4 87A80022 */  lh         $t0, 0x22($sp)
    /* 7D0A8 8007C4A8 05000006 */  bltz       $t0, .L8007C4C4
    /* 7D0AC 8007C4AC 00000000 */   nop
    /* 7D0B0 8007C4B0 8FA9001C */  lw         $t1, 0x1C($sp)
    /* 7D0B4 8007C4B4 240A7FFF */  addiu      $t2, $zero, 0x7FFF
    /* 7D0B8 8007C4B8 01495823 */  subu       $t3, $t2, $t1
    /* 7D0BC 8007C4BC 10000005 */  b          .L8007C4D4
    /* 7D0C0 8007C4C0 AFAB001C */   sw        $t3, 0x1C($sp)
  .L8007C4C4:
    /* 7D0C4 8007C4C4 8FAC001C */  lw         $t4, 0x1C($sp)
    /* 7D0C8 8007C4C8 24018000 */  addiu      $at, $zero, -0x8000
    /* 7D0CC 8007C4CC 01816821 */  addu       $t5, $t4, $at
    /* 7D0D0 8007C4D0 AFAD001C */  sw         $t5, 0x1C($sp)
  .L8007C4D4:
    /* 7D0D4 8007C4D4 10000003 */  b          .L8007C4E4
    /* 7D0D8 8007C4D8 87A2001E */   lh        $v0, 0x1E($sp)
    /* 7D0DC 8007C4DC 10000001 */  b          .L8007C4E4
    /* 7D0E0 8007C4E0 00000000 */   nop
  .L8007C4E4:
    /* 7D0E4 8007C4E4 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7D0E8 8007C4E8 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 7D0EC 8007C4EC 03E00008 */  jr         $ra
    /* 7D0F0 8007C4F0 00000000 */   nop
endlabel asins
    /* 7D0F4 8007C4F4 00000000 */  nop
    /* 7D0F8 8007C4F8 00000000 */  nop
    /* 7D0FC 8007C4FC 00000000 */  nop
