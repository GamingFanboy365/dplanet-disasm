.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* takes the sequence player out of the synthesizer */
glabel n_alSeqpDelete
    /* 67AC0 80066EC0 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 67AC4 80066EC4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 67AC8 80066EC8 AFA40018 */  sw         $a0, 0x18($sp)
    /* 67ACC 80066ECC 0C01B1DC */  jal        n_alSynRemovePlayer
    /* 67AD0 80066ED0 8FA40018 */   lw        $a0, 0x18($sp)
    /* 67AD4 80066ED4 10000001 */  b          .L80066EDC
    /* 67AD8 80066ED8 00000000 */   nop
  .L80066EDC:
    /* 67ADC 80066EDC 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 67AE0 80066EE0 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 67AE4 80066EE4 03E00008 */  jr         $ra
    /* 67AE8 80066EE8 00000000 */   nop
endlabel n_alSeqpDelete
    /* 67AEC 80066EEC 00000000 */  nop
