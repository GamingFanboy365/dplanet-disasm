.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* state of the sequence player */
glabel n_alSeqpGetState
    /* 67D60 80067160 03E00008 */  jr         $ra
    /* 67D64 80067164 8C82002C */   lw        $v0, 0x2C($a0)
endlabel n_alSeqpGetState

/* nothing but a return */
glabel n_alSeqpEmpty7168
    /* 67D68 80067168 03E00008 */  jr         $ra
    /* 67D6C 8006716C 00000000 */   nop
    /* 67D70 80067170 03E00008 */  jr         $ra
    /* 67D74 80067174 00000000 */   nop
endlabel n_alSeqpEmpty7168
    /* 67D78 80067178 00000000 */  nop
    /* 67D7C 8006717C 00000000 */  nop
