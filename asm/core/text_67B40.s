.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* posts event 17, stop */
glabel n_alSeqpStop
    /* 67B40 80066F40 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 67B44 80066F44 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 67B48 80066F48 AFA40028 */  sw         $a0, 0x28($sp)
    /* 67B4C 80066F4C 240E0011 */  addiu      $t6, $zero, 0x11
    /* 67B50 80066F50 A7AE0018 */  sh         $t6, 0x18($sp)
    /* 67B54 80066F54 8FA40028 */  lw         $a0, 0x28($sp)
    /* 67B58 80066F58 27A50018 */  addiu      $a1, $sp, 0x18
    /* 67B5C 80066F5C 00003025 */  or         $a2, $zero, $zero
    /* 67B60 80066F60 00003825 */  or         $a3, $zero, $zero
    /* 67B64 80066F64 0C01AE9C */  jal        n_alEvtqPostEvent
    /* 67B68 80066F68 24840048 */   addiu     $a0, $a0, 0x48
    /* 67B6C 80066F6C 10000001 */  b          .L80066F74
    /* 67B70 80066F70 00000000 */   nop
  .L80066F74:
    /* 67B74 80066F74 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 67B78 80066F78 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 67B7C 80066F7C 03E00008 */  jr         $ra
    /* 67B80 80066F80 00000000 */   nop
endlabel n_alSeqpStop
    /* 67B84 80066F84 00000000 */  nop
    /* 67B88 80066F88 00000000 */  nop
    /* 67B8C 80066F8C 00000000 */  nop
