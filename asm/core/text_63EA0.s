.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* DKR 100%. */
glabel getStackPointer
    /* 63EA0 800632A0 03E00008 */  jr         $ra
    /* 63EA4 800632A4 03A01025 */   or        $v0, $sp, $zero
endlabel getStackPointer
    /* 63EA8 800632A8 00000000 */  nop
    /* 63EAC 800632AC 00000000 */  nop
