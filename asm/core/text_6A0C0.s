.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* clears the list of players of the synthesizer */
glabel n_alSynDelete
    /* 6A0C0 800694C0 3C0E8009 */  lui        $t6, %hi(D_800938B4)
    /* 6A0C4 800694C4 8DCE38B4 */  lw         $t6, %lo(D_800938B4)($t6)
    /* 6A0C8 800694C8 ADC00000 */  sw         $zero, 0x0($t6)
    /* 6A0CC 800694CC 03E00008 */  jr         $ra
    /* 6A0D0 800694D0 00000000 */   nop
    /* 6A0D4 800694D4 03E00008 */  jr         $ra
    /* 6A0D8 800694D8 00000000 */   nop
endlabel n_alSynDelete
    /* 6A0DC 800694DC 00000000 */  nop
