.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel osGetThreadPri
    /* 80620 8007FA20 14800003 */  bnez       $a0, .L8007FA30
    /* 80624 8007FA24 00000000 */   nop
    /* 80628 8007FA28 3C048009 */  lui        $a0, %hi(D_80097EE0)
    /* 8062C 8007FA2C 8C847EE0 */  lw         $a0, %lo(D_80097EE0)($a0)
  .L8007FA30:
    /* 80630 8007FA30 03E00008 */  jr         $ra
    /* 80634 8007FA34 8C820004 */   lw        $v0, 0x4($a0)
endlabel osGetThreadPri
    /* 80638 8007FA38 00000000 */  nop
    /* 8063C 8007FA3C 00000000 */  nop
