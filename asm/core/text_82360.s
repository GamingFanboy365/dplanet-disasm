.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Handwritten function */

glabel osMapTLBRdb
    /* 82360 80081760 40085000 */  mfc0       $t0, $10 /* handwritten instruction */
    /* 82364 80081764 2409001F */  addiu      $t1, $zero, 0x1F
    /* 82368 80081768 40890000 */  mtc0       $t1, $0 /* handwritten instruction */
    /* 8236C 8008176C 40802800 */  mtc0       $zero, $5 /* handwritten instruction */
    /* 82370 80081770 240A0017 */  addiu      $t2, $zero, 0x17
    /* 82374 80081774 3C09C000 */  lui        $t1, (0xC0000000 >> 16)
    /* 82378 80081778 40895000 */  mtc0       $t1, $10 /* handwritten instruction */
    /* 8237C 8008177C 3C098000 */  lui        $t1, (0x80000000 >> 16)
    /* 82380 80081780 00095982 */  srl        $t3, $t1, 6
    /* 82384 80081784 016A5825 */  or         $t3, $t3, $t2
    /* 82388 80081788 408B1000 */  mtc0       $t3, $2 /* handwritten instruction */
    /* 8238C 8008178C 24090001 */  addiu      $t1, $zero, 0x1
    /* 82390 80081790 40891800 */  mtc0       $t1, $3 /* handwritten instruction */
    /* 82394 80081794 00000000 */  nop
    /* 82398 80081798 42000002 */  tlbwi /* handwritten instruction */
    /* 8239C 8008179C 00000000 */  nop
    /* 823A0 800817A0 00000000 */  nop
    /* 823A4 800817A4 00000000 */  nop
    /* 823A8 800817A8 00000000 */  nop
    /* 823AC 800817AC 40885000 */  mtc0       $t0, $10 /* handwritten instruction */
    /* 823B0 800817B0 03E00008 */  jr         $ra
    /* 823B4 800817B4 00000000 */   nop
endlabel osMapTLBRdb
    /* 823B8 800817B8 00000000 */  nop
    /* 823BC 800817BC 00000000 */  nop
