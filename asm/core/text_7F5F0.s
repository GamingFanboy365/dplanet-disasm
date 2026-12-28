.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel osDpSetStatus
    /* 7F5F0 8007E9F0 3C0EA410 */  lui        $t6, %hi(DPC_STATUS_REG)
    /* 7F5F4 8007E9F4 03E00008 */  jr         $ra
    /* 7F5F8 8007E9F8 ADC4000C */   sw        $a0, %lo(DPC_STATUS_REG)($t6)
endlabel osDpSetStatus
    /* 7F5FC 8007E9FC 00000000 */  nop
