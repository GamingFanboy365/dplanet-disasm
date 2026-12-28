.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* libultra audio: pan (parameter 12). */
glabel n_alSynSetPan
    /* 6CF50 8006C350 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 6CF54 8006C354 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 6CF58 8006C358 AFA40020 */  sw         $a0, 0x20($sp)
    /* 6CF5C 8006C35C AFA50024 */  sw         $a1, 0x24($sp)
    /* 6CF60 8006C360 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 6CF64 8006C364 8DCF0008 */  lw         $t7, 0x8($t6)
    /* 6CF68 8006C368 11E0001F */  beqz       $t7, .L8006C3E8
    /* 6CF6C 8006C36C 00000000 */   nop
    /* 6CF70 8006C370 0C019145 */  jal        __n_allocParam
    /* 6CF74 8006C374 00000000 */   nop
    /* 6CF78 8006C378 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 6CF7C 8006C37C 8FB8001C */  lw         $t8, 0x1C($sp)
    /* 6CF80 8006C380 17000003 */  bnez       $t8, .L8006C390
    /* 6CF84 8006C384 00000000 */   nop
    /* 6CF88 8006C388 10000019 */  b          .L8006C3F0
    /* 6CF8C 8006C38C 00000000 */   nop
  .L8006C390:
    /* 6CF90 8006C390 8FA90020 */  lw         $t1, 0x20($sp)
    /* 6CF94 8006C394 3C198009 */  lui        $t9, %hi(D_800938B4)
    /* 6CF98 8006C398 8F3938B4 */  lw         $t9, %lo(D_800938B4)($t9)
    /* 6CF9C 8006C39C 8D2A0008 */  lw         $t2, 0x8($t1)
    /* 6CFA0 8006C3A0 8FAD001C */  lw         $t5, 0x1C($sp)
    /* 6CFA4 8006C3A4 8F28001C */  lw         $t0, 0x1C($t9)
    /* 6CFA8 8006C3A8 8D4B0088 */  lw         $t3, 0x88($t2)
    /* 6CFAC 8006C3AC 010B6021 */  addu       $t4, $t0, $t3
    /* 6CFB0 8006C3B0 ADAC0004 */  sw         $t4, 0x4($t5)
    /* 6CFB4 8006C3B4 8FAF001C */  lw         $t7, 0x1C($sp)
    /* 6CFB8 8006C3B8 240E000C */  addiu      $t6, $zero, 0xC
    /* 6CFBC 8006C3BC A5EE0008 */  sh         $t6, 0x8($t7)
    /* 6CFC0 8006C3C0 93B80027 */  lbu        $t8, 0x27($sp)
    /* 6CFC4 8006C3C4 8FB9001C */  lw         $t9, 0x1C($sp)
    /* 6CFC8 8006C3C8 AF38000C */  sw         $t8, 0xC($t9)
    /* 6CFCC 8006C3CC 8FA9001C */  lw         $t1, 0x1C($sp)
    /* 6CFD0 8006C3D0 AD200000 */  sw         $zero, 0x0($t1)
    /* 6CFD4 8006C3D4 8FAA0020 */  lw         $t2, 0x20($sp)
    /* 6CFD8 8006C3D8 24050003 */  addiu      $a1, $zero, 0x3
    /* 6CFDC 8006C3DC 8FA6001C */  lw         $a2, 0x1C($sp)
    /* 6CFE0 8006C3E0 0C01B459 */  jal        n_alEnvmixerParam
    /* 6CFE4 8006C3E4 8D440008 */   lw        $a0, 0x8($t2)
  .L8006C3E8:
    /* 6CFE8 8006C3E8 10000001 */  b          .L8006C3F0
    /* 6CFEC 8006C3EC 00000000 */   nop
  .L8006C3F0:
    /* 6CFF0 8006C3F0 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 6CFF4 8006C3F4 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 6CFF8 8006C3F8 03E00008 */  jr         $ra
    /* 6CFFC 8006C3FC 00000000 */   nop
endlabel n_alSynSetPan

/* libultra audio: pitch (parameter 7). */
glabel n_alSynSetPitch
    /* 6D000 8006C400 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 6D004 8006C404 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 6D008 8006C408 AFA40020 */  sw         $a0, 0x20($sp)
    /* 6D00C 8006C40C AFA50024 */  sw         $a1, 0x24($sp)
    /* 6D010 8006C410 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 6D014 8006C414 8DCF0008 */  lw         $t7, 0x8($t6)
    /* 6D018 8006C418 11E0001F */  beqz       $t7, .L8006C498
    /* 6D01C 8006C41C 00000000 */   nop
    /* 6D020 8006C420 0C019145 */  jal        __n_allocParam
    /* 6D024 8006C424 00000000 */   nop
    /* 6D028 8006C428 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 6D02C 8006C42C 8FB8001C */  lw         $t8, 0x1C($sp)
    /* 6D030 8006C430 17000003 */  bnez       $t8, .L8006C440
    /* 6D034 8006C434 00000000 */   nop
    /* 6D038 8006C438 10000019 */  b          .L8006C4A0
    /* 6D03C 8006C43C 00000000 */   nop
  .L8006C440:
    /* 6D040 8006C440 8FA90020 */  lw         $t1, 0x20($sp)
    /* 6D044 8006C444 3C198009 */  lui        $t9, %hi(D_800938B4)
    /* 6D048 8006C448 8F3938B4 */  lw         $t9, %lo(D_800938B4)($t9)
    /* 6D04C 8006C44C 8D2A0008 */  lw         $t2, 0x8($t1)
    /* 6D050 8006C450 8FAD001C */  lw         $t5, 0x1C($sp)
    /* 6D054 8006C454 8F28001C */  lw         $t0, 0x1C($t9)
    /* 6D058 8006C458 8D4B0088 */  lw         $t3, 0x88($t2)
    /* 6D05C 8006C45C 010B6021 */  addu       $t4, $t0, $t3
    /* 6D060 8006C460 ADAC0004 */  sw         $t4, 0x4($t5)
    /* 6D064 8006C464 8FAF001C */  lw         $t7, 0x1C($sp)
    /* 6D068 8006C468 240E0007 */  addiu      $t6, $zero, 0x7
    /* 6D06C 8006C46C A5EE0008 */  sh         $t6, 0x8($t7)
    /* 6D070 8006C470 C7A40024 */  lwc1       $f4, 0x24($sp)
    /* 6D074 8006C474 8FB8001C */  lw         $t8, 0x1C($sp)
    /* 6D078 8006C478 E704000C */  swc1       $f4, 0xC($t8)
    /* 6D07C 8006C47C 8FB9001C */  lw         $t9, 0x1C($sp)
    /* 6D080 8006C480 AF200000 */  sw         $zero, 0x0($t9)
    /* 6D084 8006C484 8FA90020 */  lw         $t1, 0x20($sp)
    /* 6D088 8006C488 24050003 */  addiu      $a1, $zero, 0x3
    /* 6D08C 8006C48C 8FA6001C */  lw         $a2, 0x1C($sp)
    /* 6D090 8006C490 0C01B459 */  jal        n_alEnvmixerParam
    /* 6D094 8006C494 8D240008 */   lw        $a0, 0x8($t1)
  .L8006C498:
    /* 6D098 8006C498 10000001 */  b          .L8006C4A0
    /* 6D09C 8006C49C 00000000 */   nop
  .L8006C4A0:
    /* 6D0A0 8006C4A0 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 6D0A4 8006C4A4 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 6D0A8 8006C4A8 03E00008 */  jr         $ra
    /* 6D0AC 8006C4AC 00000000 */   nop
endlabel n_alSynSetPitch

/* libultra audio: effect share (parameter 16). */
glabel n_alSynSetFXMix
    /* 6D0B0 8006C4B0 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 6D0B4 8006C4B4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 6D0B8 8006C4B8 AFA40020 */  sw         $a0, 0x20($sp)
    /* 6D0BC 8006C4BC AFA50024 */  sw         $a1, 0x24($sp)
    /* 6D0C0 8006C4C0 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 6D0C4 8006C4C4 8DCF0008 */  lw         $t7, 0x8($t6)
    /* 6D0C8 8006C4C8 11E0001F */  beqz       $t7, .L8006C548
    /* 6D0CC 8006C4CC 00000000 */   nop
    /* 6D0D0 8006C4D0 0C019145 */  jal        __n_allocParam
    /* 6D0D4 8006C4D4 00000000 */   nop
    /* 6D0D8 8006C4D8 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 6D0DC 8006C4DC 8FB8001C */  lw         $t8, 0x1C($sp)
    /* 6D0E0 8006C4E0 17000003 */  bnez       $t8, .L8006C4F0
    /* 6D0E4 8006C4E4 00000000 */   nop
    /* 6D0E8 8006C4E8 10000019 */  b          .L8006C550
    /* 6D0EC 8006C4EC 00000000 */   nop
  .L8006C4F0:
    /* 6D0F0 8006C4F0 8FA90020 */  lw         $t1, 0x20($sp)
    /* 6D0F4 8006C4F4 3C198009 */  lui        $t9, %hi(D_800938B4)
    /* 6D0F8 8006C4F8 8F3938B4 */  lw         $t9, %lo(D_800938B4)($t9)
    /* 6D0FC 8006C4FC 8D2A0008 */  lw         $t2, 0x8($t1)
    /* 6D100 8006C500 8FAD001C */  lw         $t5, 0x1C($sp)
    /* 6D104 8006C504 8F28001C */  lw         $t0, 0x1C($t9)
    /* 6D108 8006C508 8D4B0088 */  lw         $t3, 0x88($t2)
    /* 6D10C 8006C50C 010B6021 */  addu       $t4, $t0, $t3
    /* 6D110 8006C510 ADAC0004 */  sw         $t4, 0x4($t5)
    /* 6D114 8006C514 8FAF001C */  lw         $t7, 0x1C($sp)
    /* 6D118 8006C518 240E0010 */  addiu      $t6, $zero, 0x10
    /* 6D11C 8006C51C A5EE0008 */  sh         $t6, 0x8($t7)
    /* 6D120 8006C520 93B80027 */  lbu        $t8, 0x27($sp)
    /* 6D124 8006C524 8FB9001C */  lw         $t9, 0x1C($sp)
    /* 6D128 8006C528 AF38000C */  sw         $t8, 0xC($t9)
    /* 6D12C 8006C52C 8FA9001C */  lw         $t1, 0x1C($sp)
    /* 6D130 8006C530 AD200000 */  sw         $zero, 0x0($t1)
    /* 6D134 8006C534 8FAA0020 */  lw         $t2, 0x20($sp)
    /* 6D138 8006C538 24050003 */  addiu      $a1, $zero, 0x3
    /* 6D13C 8006C53C 8FA6001C */  lw         $a2, 0x1C($sp)
    /* 6D140 8006C540 0C01B459 */  jal        n_alEnvmixerParam
    /* 6D144 8006C544 8D440008 */   lw        $a0, 0x8($t2)
  .L8006C548:
    /* 6D148 8006C548 10000001 */  b          .L8006C550
    /* 6D14C 8006C54C 00000000 */   nop
  .L8006C550:
    /* 6D150 8006C550 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 6D154 8006C554 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 6D158 8006C558 03E00008 */  jr         $ra
    /* 6D15C 8006C55C 00000000 */   nop
endlabel n_alSynSetFXMix

/* libultra audio: stops a voice (parameter 15). */
glabel n_alSynStopVoice
    /* 6D160 8006C560 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 6D164 8006C564 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 6D168 8006C568 AFA40020 */  sw         $a0, 0x20($sp)
    /* 6D16C 8006C56C 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 6D170 8006C570 8DCF0008 */  lw         $t7, 0x8($t6)
    /* 6D174 8006C574 11E0001C */  beqz       $t7, .L8006C5E8
    /* 6D178 8006C578 00000000 */   nop
    /* 6D17C 8006C57C 0C019145 */  jal        __n_allocParam
    /* 6D180 8006C580 00000000 */   nop
    /* 6D184 8006C584 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 6D188 8006C588 8FB8001C */  lw         $t8, 0x1C($sp)
    /* 6D18C 8006C58C 17000003 */  bnez       $t8, .L8006C59C
    /* 6D190 8006C590 00000000 */   nop
    /* 6D194 8006C594 10000016 */  b          .L8006C5F0
    /* 6D198 8006C598 00000000 */   nop
  .L8006C59C:
    /* 6D19C 8006C59C 8FA90020 */  lw         $t1, 0x20($sp)
    /* 6D1A0 8006C5A0 3C198009 */  lui        $t9, %hi(D_800938B4)
    /* 6D1A4 8006C5A4 8F3938B4 */  lw         $t9, %lo(D_800938B4)($t9)
    /* 6D1A8 8006C5A8 8D2A0008 */  lw         $t2, 0x8($t1)
    /* 6D1AC 8006C5AC 8FAD001C */  lw         $t5, 0x1C($sp)
    /* 6D1B0 8006C5B0 8F28001C */  lw         $t0, 0x1C($t9)
    /* 6D1B4 8006C5B4 8D4B0088 */  lw         $t3, 0x88($t2)
    /* 6D1B8 8006C5B8 010B6021 */  addu       $t4, $t0, $t3
    /* 6D1BC 8006C5BC ADAC0004 */  sw         $t4, 0x4($t5)
    /* 6D1C0 8006C5C0 8FAF001C */  lw         $t7, 0x1C($sp)
    /* 6D1C4 8006C5C4 240E000F */  addiu      $t6, $zero, 0xF
    /* 6D1C8 8006C5C8 A5EE0008 */  sh         $t6, 0x8($t7)
    /* 6D1CC 8006C5CC 8FB8001C */  lw         $t8, 0x1C($sp)
    /* 6D1D0 8006C5D0 AF000000 */  sw         $zero, 0x0($t8)
    /* 6D1D4 8006C5D4 8FB90020 */  lw         $t9, 0x20($sp)
    /* 6D1D8 8006C5D8 24050003 */  addiu      $a1, $zero, 0x3
    /* 6D1DC 8006C5DC 8FA6001C */  lw         $a2, 0x1C($sp)
    /* 6D1E0 8006C5E0 0C01B459 */  jal        n_alEnvmixerParam
    /* 6D1E4 8006C5E4 8F240008 */   lw        $a0, 0x8($t9)
  .L8006C5E8:
    /* 6D1E8 8006C5E8 10000001 */  b          .L8006C5F0
    /* 6D1EC 8006C5EC 00000000 */   nop
  .L8006C5F0:
    /* 6D1F0 8006C5F0 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 6D1F4 8006C5F4 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 6D1F8 8006C5F8 03E00008 */  jr         $ra
    /* 6D1FC 8006C5FC 00000000 */   nop
endlabel n_alSynStopVoice

/* libultra audio: gives a hardware voice back. */
glabel n_alSynFreeVoice
    /* 6D200 8006C600 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 6D204 8006C604 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 6D208 8006C608 AFA40020 */  sw         $a0, 0x20($sp)
    /* 6D20C 8006C60C 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 6D210 8006C610 8DCF0008 */  lw         $t7, 0x8($t6)
    /* 6D214 8006C614 11E00029 */  beqz       $t7, .L8006C6BC
    /* 6D218 8006C618 00000000 */   nop
    /* 6D21C 8006C61C 8FB80020 */  lw         $t8, 0x20($sp)
    /* 6D220 8006C620 8F190008 */  lw         $t9, 0x8($t8)
    /* 6D224 8006C624 8F280088 */  lw         $t0, 0x88($t9)
    /* 6D228 8006C628 1100001F */  beqz       $t0, .L8006C6A8
    /* 6D22C 8006C62C 00000000 */   nop
    /* 6D230 8006C630 0C019145 */  jal        __n_allocParam
    /* 6D234 8006C634 00000000 */   nop
    /* 6D238 8006C638 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 6D23C 8006C63C 8FA9001C */  lw         $t1, 0x1C($sp)
    /* 6D240 8006C640 15200003 */  bnez       $t1, .L8006C650
    /* 6D244 8006C644 00000000 */   nop
    /* 6D248 8006C648 1000001E */  b          .L8006C6C4
    /* 6D24C 8006C64C 00000000 */   nop
  .L8006C650:
    /* 6D250 8006C650 8FAC0020 */  lw         $t4, 0x20($sp)
    /* 6D254 8006C654 3C0A8009 */  lui        $t2, %hi(D_800938B4)
    /* 6D258 8006C658 8D4A38B4 */  lw         $t2, %lo(D_800938B4)($t2)
    /* 6D25C 8006C65C 8D8D0008 */  lw         $t5, 0x8($t4)
    /* 6D260 8006C660 8FB8001C */  lw         $t8, 0x1C($sp)
    /* 6D264 8006C664 8D4B001C */  lw         $t3, 0x1C($t2)
    /* 6D268 8006C668 8DAE0088 */  lw         $t6, 0x88($t5)
    /* 6D26C 8006C66C 016E7821 */  addu       $t7, $t3, $t6
    /* 6D270 8006C670 AF0F0004 */  sw         $t7, 0x4($t8)
    /* 6D274 8006C674 8FB9001C */  lw         $t9, 0x1C($sp)
    /* 6D278 8006C678 A7200008 */  sh         $zero, 0x8($t9)
    /* 6D27C 8006C67C 8FA80020 */  lw         $t0, 0x20($sp)
    /* 6D280 8006C680 8FAA001C */  lw         $t2, 0x1C($sp)
    /* 6D284 8006C684 8D090008 */  lw         $t1, 0x8($t0)
    /* 6D288 8006C688 AD49000C */  sw         $t1, 0xC($t2)
    /* 6D28C 8006C68C 8FAC0020 */  lw         $t4, 0x20($sp)
    /* 6D290 8006C690 24050003 */  addiu      $a1, $zero, 0x3
    /* 6D294 8006C694 8FA6001C */  lw         $a2, 0x1C($sp)
    /* 6D298 8006C698 0C01B459 */  jal        n_alEnvmixerParam
    /* 6D29C 8006C69C 8D840008 */   lw        $a0, 0x8($t4)
    /* 6D2A0 8006C6A0 10000004 */  b          .L8006C6B4
    /* 6D2A4 8006C6A4 00000000 */   nop
  .L8006C6A8:
    /* 6D2A8 8006C6A8 8FAD0020 */  lw         $t5, 0x20($sp)
    /* 6D2AC 8006C6AC 0C019181 */  jal        __n_freePVoice
    /* 6D2B0 8006C6B0 8DA40008 */   lw        $a0, 0x8($t5)
  .L8006C6B4:
    /* 6D2B4 8006C6B4 8FAB0020 */  lw         $t3, 0x20($sp)
    /* 6D2B8 8006C6B8 AD600008 */  sw         $zero, 0x8($t3)
  .L8006C6BC:
    /* 6D2BC 8006C6BC 10000001 */  b          .L8006C6C4
    /* 6D2C0 8006C6C0 00000000 */   nop
  .L8006C6C4:
    /* 6D2C4 8006C6C4 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 6D2C8 8006C6C8 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 6D2CC 8006C6CC 03E00008 */  jr         $ra
    /* 6D2D0 8006C6D0 00000000 */   nop
endlabel n_alSynFreeVoice
    /* 6D2D4 8006C6D4 00000000 */  nop
    /* 6D2D8 8006C6D8 00000000 */  nop
    /* 6D2DC 8006C6DC 00000000 */  nop
