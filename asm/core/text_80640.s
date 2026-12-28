.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Handwritten function */

glabel __osDisableInt
    /* 80640 8007FA40 3C0A8009 */  lui        $t2, %hi(D_80096C50)
    /* 80644 8007FA44 254A6C50 */  addiu      $t2, $t2, %lo(D_80096C50)
    /* 80648 8007FA48 8D4B0000 */  lw         $t3, 0x0($t2)
    /* 8064C 8007FA4C 316BFF00 */  andi       $t3, $t3, 0xFF00
    /* 80650 8007FA50 40086000 */  mfc0       $t0, $12 /* handwritten instruction */
    /* 80654 8007FA54 2401FFFE */  addiu      $at, $zero, -0x2
    /* 80658 8007FA58 01014824 */  and        $t1, $t0, $at
    /* 8065C 8007FA5C 40896000 */  mtc0       $t1, $12 /* handwritten instruction */
    /* 80660 8007FA60 31020001 */  andi       $v0, $t0, 0x1
    /* 80664 8007FA64 8D480000 */  lw         $t0, 0x0($t2)
    /* 80668 8007FA68 3108FF00 */  andi       $t0, $t0, 0xFF00
    /* 8066C 8007FA6C 110B000E */  beq        $t0, $t3, .L8007FAA8
    /* 80670 8007FA70 3C0A8009 */   lui       $t2, %hi(D_80097EE0)
    /* 80674 8007FA74 254A7EE0 */  addiu      $t2, $t2, %lo(D_80097EE0)
    /* 80678 8007FA78 8D490118 */  lw         $t1, 0x118($t2)
    /* 8067C 8007FA7C 312AFF00 */  andi       $t2, $t1, 0xFF00
    /* 80680 8007FA80 01485024 */  and        $t2, $t2, $t0
    /* 80684 8007FA84 3C01FFFF */  lui        $at, (0xFFFF00FF >> 16)
    /* 80688 8007FA88 342100FF */  ori        $at, $at, (0xFFFF00FF & 0xFFFF)
    /* 8068C 8007FA8C 01214824 */  and        $t1, $t1, $at
    /* 80690 8007FA90 012A4825 */  or         $t1, $t1, $t2
    /* 80694 8007FA94 2401FFFE */  addiu      $at, $zero, -0x2
    /* 80698 8007FA98 01214824 */  and        $t1, $t1, $at
    /* 8069C 8007FA9C 40896000 */  mtc0       $t1, $12 /* handwritten instruction */
    /* 806A0 8007FAA0 00000000 */  nop
    /* 806A4 8007FAA4 00000000 */  nop
  .L8007FAA8:
    /* 806A8 8007FAA8 03E00008 */  jr         $ra
    /* 806AC 8007FAAC 00000000 */   nop
endlabel __osDisableInt

/* Handwritten function */

glabel __osRestoreInt
    /* 806B0 8007FAB0 40086000 */  mfc0       $t0, $12 /* handwritten instruction */
    /* 806B4 8007FAB4 01044025 */  or         $t0, $t0, $a0
    /* 806B8 8007FAB8 40886000 */  mtc0       $t0, $12 /* handwritten instruction */
    /* 806BC 8007FABC 00000000 */  nop
    /* 806C0 8007FAC0 00000000 */  nop
    /* 806C4 8007FAC4 03E00008 */  jr         $ra
    /* 806C8 8007FAC8 00000000 */   nop
endlabel __osRestoreInt
    /* 806CC 8007FACC 00000000 */  nop
