.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Handwritten function */

glabel __osSetCompare
    /* 836C0 80082AC0 40845800 */  mtc0       $a0, $11 /* handwritten instruction */
    /* 836C4 80082AC4 03E00008 */  jr         $ra
    /* 836C8 80082AC8 00000000 */   nop
endlabel __osSetCompare
    /* 836CC 80082ACC 00000000 */  nop
