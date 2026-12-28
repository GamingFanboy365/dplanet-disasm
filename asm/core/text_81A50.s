.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel osEPiWriteIo
    /* 81A50 80080E50 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 81A54 80080E54 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 81A58 80080E58 AFA40020 */  sw         $a0, 0x20($sp)
    /* 81A5C 80080E5C AFA50024 */  sw         $a1, 0x24($sp)
    /* 81A60 80080E60 0C0207E4 */  jal        __osPiGetAccess
    /* 81A64 80080E64 AFA60028 */   sw        $a2, 0x28($sp)
    /* 81A68 80080E68 8FA40020 */  lw         $a0, 0x20($sp)
    /* 81A6C 80080E6C 8FA50024 */  lw         $a1, 0x24($sp)
    /* 81A70 80080E70 0C020C60 */  jal        osEPiRawWriteIo
    /* 81A74 80080E74 8FA60028 */   lw        $a2, 0x28($sp)
    /* 81A78 80080E78 0C0207F5 */  jal        __osPiRelAccess
    /* 81A7C 80080E7C AFA2001C */   sw        $v0, 0x1C($sp)
    /* 81A80 80080E80 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 81A84 80080E84 8FA2001C */  lw         $v0, 0x1C($sp)
    /* 81A88 80080E88 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 81A8C 80080E8C 03E00008 */  jr         $ra
    /* 81A90 80080E90 00000000 */   nop
endlabel osEPiWriteIo
    /* 81A94 80080E94 00000000 */  nop
    /* 81A98 80080E98 00000000 */  nop
    /* 81A9C 80080E9C 00000000 */  nop
