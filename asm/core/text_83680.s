.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel __osSpGetStatus
    /* 83680 80082A80 3C0EA404 */  lui        $t6, %hi(SP_STATUS_REG)
    /* 83684 80082A84 03E00008 */  jr         $ra
    /* 83688 80082A88 8DC20010 */   lw        $v0, %lo(SP_STATUS_REG)($t6)
endlabel __osSpGetStatus
    /* 8368C 80082A8C 00000000 */  nop
