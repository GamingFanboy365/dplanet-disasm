.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel __osViGetCurrentContext
    /* 806D0 8007FAD0 3C028009 */  lui        $v0, %hi(__osViCurr)
    /* 806D4 8007FAD4 03E00008 */  jr         $ra
    /* 806D8 8007FAD8 8C427EC0 */   lw        $v0, %lo(__osViCurr)($v0)
endlabel __osViGetCurrentContext
    /* 806DC 8007FADC 00000000 */  nop
