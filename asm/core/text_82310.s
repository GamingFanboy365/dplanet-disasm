.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Handwritten function */

glabel osUnmapTLBAll
    /* 82310 80081710 40085000 */  mfc0       $t0, $10 /* handwritten instruction */
    /* 82314 80081714 2409001E */  addiu      $t1, $zero, 0x1E
    /* 82318 80081718 3C0A8000 */  lui        $t2, (0x80000000 >> 16)
    /* 8231C 8008171C 408A5000 */  mtc0       $t2, $10 /* handwritten instruction */
    /* 82320 80081720 40801000 */  mtc0       $zero, $2 /* handwritten instruction */
    /* 82324 80081724 40801800 */  mtc0       $zero, $3 /* handwritten instruction */
  .L80081728:
    /* 82328 80081728 40890000 */  mtc0       $t1, $0 /* handwritten instruction */
    /* 8232C 8008172C 00000000 */  nop
    /* 82330 80081730 42000002 */  tlbwi /* handwritten instruction */
    /* 82334 80081734 00000000 */  nop
    /* 82338 80081738 00000000 */  nop
    /* 8233C 8008173C 2129FFFF */  addi       $t1, $t1, -0x1 /* handwritten instruction */
    /* 82340 80081740 0521FFF9 */  bgez       $t1, .L80081728
    /* 82344 80081744 00000000 */   nop
    /* 82348 80081748 40885000 */  mtc0       $t0, $10 /* handwritten instruction */
    /* 8234C 8008174C 03E00008 */  jr         $ra
    /* 82350 80081750 00000000 */   nop
endlabel osUnmapTLBAll
    /* 82354 80081754 00000000 */  nop
    /* 82358 80081758 00000000 */  nop
    /* 8235C 8008175C 00000000 */  nop
