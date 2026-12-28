.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel osEPiReadIo
    /* 81AA0 80080EA0 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 81AA4 80080EA4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 81AA8 80080EA8 AFA40020 */  sw         $a0, 0x20($sp)
    /* 81AAC 80080EAC AFA50024 */  sw         $a1, 0x24($sp)
    /* 81AB0 80080EB0 0C0207E4 */  jal        __osPiGetAccess
    /* 81AB4 80080EB4 AFA60028 */   sw        $a2, 0x28($sp)
    /* 81AB8 80080EB8 8FA40020 */  lw         $a0, 0x20($sp)
    /* 81ABC 80080EBC 8FA50024 */  lw         $a1, 0x24($sp)
    /* 81AC0 80080EC0 0C020CB8 */  jal        osEPiRawReadIo
    /* 81AC4 80080EC4 8FA60028 */   lw        $a2, 0x28($sp)
    /* 81AC8 80080EC8 0C0207F5 */  jal        __osPiRelAccess
    /* 81ACC 80080ECC AFA2001C */   sw        $v0, 0x1C($sp)
    /* 81AD0 80080ED0 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 81AD4 80080ED4 8FA2001C */  lw         $v0, 0x1C($sp)
    /* 81AD8 80080ED8 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 81ADC 80080EDC 03E00008 */  jr         $ra
    /* 81AE0 80080EE0 00000000 */   nop
endlabel osEPiReadIo
    /* 81AE4 80080EE4 00000000 */  nop
    /* 81AE8 80080EE8 00000000 */  nop
    /* 81AEC 80080EEC 00000000 */  nop
