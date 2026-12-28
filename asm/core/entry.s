.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Handwritten function */

/* Boot entry point: clear the BSS, set the stack pointer, jump to mainproc. */
glabel entrypoint
    /* 1000 80000400 3C08800A */  lui        $t0, %hi(D_800A3D70)
    /* 1004 80000404 3C090003 */  lui        $t1, (0x30600 >> 16)
    /* 1008 80000408 25083D70 */  addiu      $t0, $t0, %lo(D_800A3D70)
    /* 100C 8000040C 35290600 */  ori        $t1, $t1, (0x30600 & 0xFFFF)
  .L80000410:
    /* 1010 80000410 2129FFF8 */  addi       $t1, $t1, -0x8 /* handwritten instruction */
    /* 1014 80000414 AD000000 */  sw         $zero, 0x0($t0)
    /* 1018 80000418 AD000004 */  sw         $zero, 0x4($t0)
    /* 101C 8000041C 1520FFFC */  bnez       $t1, .L80000410
    /* 1020 80000420 21080008 */   addi      $t0, $t0, 0x8 /* handwritten instruction */
    /* 1024 80000424 3C0A8000 */  lui        $t2, %hi(mainproc)
    /* 1028 80000428 3C1D800A */  lui        $sp, %hi(D_800A7220)
    /* 102C 8000042C 254A1040 */  addiu      $t2, $t2, %lo(mainproc)
    /* 1030 80000430 01400008 */  jr         $t2
    /* 1034 80000434 27BD7220 */   addiu     $sp, $sp, %lo(D_800A7220)
endlabel entrypoint
    /* 1038 80000438 00000000 */  nop
    /* 103C 8000043C 00000000 */  nop
    /* 1040 80000440 00000000 */  nop
    /* 1044 80000444 00000000 */  nop
    /* 1048 80000448 00000000 */  nop
    /* 104C 8000044C 00000000 */  nop
