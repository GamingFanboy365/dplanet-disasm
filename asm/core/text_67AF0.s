.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* posts event 15, start */
glabel n_alSeqpPlay
    /* 67AF0 80066EF0 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 67AF4 80066EF4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 67AF8 80066EF8 AFA40028 */  sw         $a0, 0x28($sp)
    /* 67AFC 80066EFC 240E000F */  addiu      $t6, $zero, 0xF
    /* 67B00 80066F00 A7AE0018 */  sh         $t6, 0x18($sp)
    /* 67B04 80066F04 8FA40028 */  lw         $a0, 0x28($sp)
    /* 67B08 80066F08 27A50018 */  addiu      $a1, $sp, 0x18
    /* 67B0C 80066F0C 00003025 */  or         $a2, $zero, $zero
    /* 67B10 80066F10 00003825 */  or         $a3, $zero, $zero
    /* 67B14 80066F14 0C01AE9C */  jal        n_alEvtqPostEvent
    /* 67B18 80066F18 24840048 */   addiu     $a0, $a0, 0x48
    /* 67B1C 80066F1C 10000001 */  b          .L80066F24
    /* 67B20 80066F20 00000000 */   nop
  .L80066F24:
    /* 67B24 80066F24 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 67B28 80066F28 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 67B2C 80066F2C 03E00008 */  jr         $ra
    /* 67B30 80066F30 00000000 */   nop
endlabel n_alSeqpPlay
    /* 67B34 80066F34 00000000 */  nop
    /* 67B38 80066F38 00000000 */  nop
    /* 67B3C 80066F3C 00000000 */  nop
