.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel sqrtf
    /* 7DBD0 8007CFD0 03E00008 */  jr         $ra
    /* 7DBD4 8007CFD4 46006004 */   sqrt.s    $f0, $f12
endlabel sqrtf
    /* 7DBD8 8007CFD8 00000000 */  nop
    /* 7DBDC 8007CFDC 00000000 */  nop
