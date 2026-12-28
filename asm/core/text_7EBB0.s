.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Handwritten function */

glabel osWritebackDCacheAll
    /* 7EBB0 8007DFB0 3C088000 */  lui        $t0, 0x8000
    /* 7EBB4 8007DFB4 240A2000 */  addiu      $t2, $zero, 0x2000
    /* 7EBB8 8007DFB8 010A4821 */  addu       $t1, $t0, $t2
    /* 7EBBC 8007DFBC 2529FFF0 */  addiu      $t1, $t1, -0x10
  .L8007DFC0:
    /* 7EBC0 8007DFC0 BD010000 */  cache      0x01, 0x0($t0) /* handwritten instruction */
    /* 7EBC4 8007DFC4 0109082B */  sltu       $at, $t0, $t1
    /* 7EBC8 8007DFC8 1420FFFD */  bnez       $at, .L8007DFC0
    /* 7EBCC 8007DFCC 25080010 */   addiu     $t0, $t0, (0x80000010 & 0xFFFF)
    /* 7EBD0 8007DFD0 03E00008 */  jr         $ra
    /* 7EBD4 8007DFD4 00000000 */   nop
endlabel osWritebackDCacheAll
    /* 7EBD8 8007DFD8 00000000 */  nop
    /* 7EBDC 8007DFDC 00000000 */  nop
