.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* posts event 14 with a bank */
glabel n_alSeqpSetBank
    /* 67B90 80066F90 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 67B94 80066F94 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 67B98 80066F98 AFA40028 */  sw         $a0, 0x28($sp)
    /* 67B9C 80066F9C AFA5002C */  sw         $a1, 0x2C($sp)
    /* 67BA0 80066FA0 240E000E */  addiu      $t6, $zero, 0xE
    /* 67BA4 80066FA4 A7AE0018 */  sh         $t6, 0x18($sp)
    /* 67BA8 80066FA8 8FAF002C */  lw         $t7, 0x2C($sp)
    /* 67BAC 80066FAC AFAF001C */  sw         $t7, 0x1C($sp)
    /* 67BB0 80066FB0 8FA40028 */  lw         $a0, 0x28($sp)
    /* 67BB4 80066FB4 27A50018 */  addiu      $a1, $sp, 0x18
    /* 67BB8 80066FB8 00003025 */  or         $a2, $zero, $zero
    /* 67BBC 80066FBC 00003825 */  or         $a3, $zero, $zero
    /* 67BC0 80066FC0 0C01AE9C */  jal        n_alEvtqPostEvent
    /* 67BC4 80066FC4 24840048 */   addiu     $a0, $a0, 0x48
    /* 67BC8 80066FC8 10000001 */  b          .L80066FD0
    /* 67BCC 80066FCC 00000000 */   nop
  .L80066FD0:
    /* 67BD0 80066FD0 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 67BD4 80066FD4 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 67BD8 80066FD8 03E00008 */  jr         $ra
    /* 67BDC 80066FDC 00000000 */   nop
endlabel n_alSeqpSetBank

/* posts event 13 with a sequence */
glabel n_alSeqpSetSeq
    /* 67BE0 80066FE0 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 67BE4 80066FE4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 67BE8 80066FE8 AFA40028 */  sw         $a0, 0x28($sp)
    /* 67BEC 80066FEC AFA5002C */  sw         $a1, 0x2C($sp)
    /* 67BF0 80066FF0 240E000D */  addiu      $t6, $zero, 0xD
    /* 67BF4 80066FF4 A7AE0018 */  sh         $t6, 0x18($sp)
    /* 67BF8 80066FF8 8FAF002C */  lw         $t7, 0x2C($sp)
    /* 67BFC 80066FFC AFAF001C */  sw         $t7, 0x1C($sp)
    /* 67C00 80067000 8FA40028 */  lw         $a0, 0x28($sp)
    /* 67C04 80067004 27A50018 */  addiu      $a1, $sp, 0x18
    /* 67C08 80067008 00003025 */  or         $a2, $zero, $zero
    /* 67C0C 8006700C 00003825 */  or         $a3, $zero, $zero
    /* 67C10 80067010 0C01AE9C */  jal        n_alEvtqPostEvent
    /* 67C14 80067014 24840048 */   addiu     $a0, $a0, 0x48
    /* 67C18 80067018 10000001 */  b          .L80067020
    /* 67C1C 8006701C 00000000 */   nop
  .L80067020:
    /* 67C20 80067020 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 67C24 80067024 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 67C28 80067028 03E00008 */  jr         $ra
    /* 67C2C 8006702C 00000000 */   nop
endlabel n_alSeqpSetSeq

/* posts event 10 with a volume */
glabel n_alSeqpSetVol
    /* 67C30 80067030 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 67C34 80067034 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 67C38 80067038 AFA40028 */  sw         $a0, 0x28($sp)
    /* 67C3C 8006703C AFA5002C */  sw         $a1, 0x2C($sp)
    /* 67C40 80067040 240E000A */  addiu      $t6, $zero, 0xA
    /* 67C44 80067044 A7AE0018 */  sh         $t6, 0x18($sp)
    /* 67C48 80067048 87AF002E */  lh         $t7, 0x2E($sp)
    /* 67C4C 8006704C A7AF001C */  sh         $t7, 0x1C($sp)
    /* 67C50 80067050 8FA40028 */  lw         $a0, 0x28($sp)
    /* 67C54 80067054 27A50018 */  addiu      $a1, $sp, 0x18
    /* 67C58 80067058 00003025 */  or         $a2, $zero, $zero
    /* 67C5C 8006705C 00003825 */  or         $a3, $zero, $zero
    /* 67C60 80067060 0C01AE9C */  jal        n_alEvtqPostEvent
    /* 67C64 80067064 24840048 */   addiu     $a0, $a0, 0x48
    /* 67C68 80067068 10000001 */  b          .L80067070
    /* 67C6C 8006706C 00000000 */   nop
  .L80067070:
    /* 67C70 80067070 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 67C74 80067074 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 67C78 80067078 03E00008 */  jr         $ra
    /* 67C7C 8006707C 00000000 */   nop
endlabel n_alSeqpSetVol

/* microseconds per tick divided by the sequence's scale, 0 without a sequence */
glabel n_alSeqpGetTempo
    /* 67C80 80067080 8C8E0018 */  lw         $t6, 0x18($a0)
    /* 67C84 80067084 15C00003 */  bnez       $t6, .L80067094
    /* 67C88 80067088 00000000 */   nop
    /* 67C8C 8006708C 03E00008 */  jr         $ra
    /* 67C90 80067090 00001025 */   or        $v0, $zero, $zero
  .L80067094:
    /* 67C94 80067094 8C8F0024 */  lw         $t7, 0x24($a0)
    /* 67C98 80067098 8C980018 */  lw         $t8, 0x18($a0)
    /* 67C9C 8006709C 448F2000 */  mtc1       $t7, $f4
    /* 67CA0 800670A0 C7080008 */  lwc1       $f8, 0x8($t8)
    /* 67CA4 800670A4 468021A0 */  cvt.s.w    $f6, $f4
    /* 67CA8 800670A8 46083283 */  div.s      $f10, $f6, $f8
    /* 67CAC 800670AC 4600540D */  trunc.w.s  $f16, $f10
    /* 67CB0 800670B0 44028000 */  mfc1       $v0, $f16
    /* 67CB4 800670B4 03E00008 */  jr         $ra
    /* 67CB8 800670B8 00000000 */   nop
    /* 67CBC 800670BC 03E00008 */  jr         $ra
    /* 67CC0 800670C0 00000000 */   nop
    /* 67CC4 800670C4 03E00008 */  jr         $ra
    /* 67CC8 800670C8 00000000 */   nop
endlabel n_alSeqpGetTempo
    /* 67CCC 800670CC 00000000 */  nop
