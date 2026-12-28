.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Handwritten function */

glabel __osGetCause
    /* 823C0 800817C0 40026800 */  mfc0       $v0, $13 /* handwritten instruction */
    /* 823C4 800817C4 03E00008 */  jr         $ra
    /* 823C8 800817C8 00000000 */   nop
endlabel __osGetCause
    /* 823CC 800817CC 00000000 */  nop
