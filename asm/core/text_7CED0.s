.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* stores the priority of a voice */
glabel n_alSynSetPriority
    /* 7CED0 8007C2D0 00052C00 */  sll        $a1, $a1, 16
    /* 7CED4 8007C2D4 00052C03 */  sra        $a1, $a1, 16
    /* 7CED8 8007C2D8 A4850016 */  sh         $a1, 0x16($a0)
    /* 7CEDC 8007C2DC 03E00008 */  jr         $ra
    /* 7CEE0 8007C2E0 00000000 */   nop
    /* 7CEE4 8007C2E4 03E00008 */  jr         $ra
    /* 7CEE8 8007C2E8 00000000 */   nop
endlabel n_alSynSetPriority
    /* 7CEEC 8007C2EC 00000000 */  nop
