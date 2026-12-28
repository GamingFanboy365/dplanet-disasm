.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Handwritten function */

glabel osWritebackDCache
    /* 81AF0 80080EF0 18A00011 */  blez       $a1, .L80080F38
    /* 81AF4 80080EF4 00000000 */   nop
    /* 81AF8 80080EF8 240B2000 */  addiu      $t3, $zero, 0x2000
    /* 81AFC 80080EFC 00AB082B */  sltu       $at, $a1, $t3
    /* 81B00 80080F00 1020000F */  beqz       $at, .L80080F40
    /* 81B04 80080F04 00000000 */   nop
    /* 81B08 80080F08 00804025 */  or         $t0, $a0, $zero
    /* 81B0C 80080F0C 00854821 */  addu       $t1, $a0, $a1
    /* 81B10 80080F10 0109082B */  sltu       $at, $t0, $t1
    /* 81B14 80080F14 10200008 */  beqz       $at, .L80080F38
    /* 81B18 80080F18 00000000 */   nop
    /* 81B1C 80080F1C 310A000F */  andi       $t2, $t0, 0xF
    /* 81B20 80080F20 2529FFF0 */  addiu      $t1, $t1, -0x10
    /* 81B24 80080F24 010A4023 */  subu       $t0, $t0, $t2
  .L80080F28:
    /* 81B28 80080F28 BD190000 */  cache      0x19, 0x0($t0) /* handwritten instruction */
    /* 81B2C 80080F2C 0109082B */  sltu       $at, $t0, $t1
    /* 81B30 80080F30 1420FFFD */  bnez       $at, .L80080F28
    /* 81B34 80080F34 25080010 */   addiu     $t0, $t0, 0x10
  .L80080F38:
    /* 81B38 80080F38 03E00008 */  jr         $ra
    /* 81B3C 80080F3C 00000000 */   nop
  .L80080F40:
    /* 81B40 80080F40 3C088000 */  lui        $t0, 0x8000
    /* 81B44 80080F44 010B4821 */  addu       $t1, $t0, $t3
    /* 81B48 80080F48 2529FFF0 */  addiu      $t1, $t1, -0x10
  .L80080F4C:
    /* 81B4C 80080F4C BD010000 */  cache      0x01, 0x0($t0) /* handwritten instruction */
    /* 81B50 80080F50 0109082B */  sltu       $at, $t0, $t1
    /* 81B54 80080F54 1420FFFD */  bnez       $at, .L80080F4C
    /* 81B58 80080F58 25080010 */   addiu     $t0, $t0, (0x80000010 & 0xFFFF)
    /* 81B5C 80080F5C 03E00008 */  jr         $ra
    /* 81B60 80080F60 00000000 */   nop
endlabel osWritebackDCache
    /* 81B64 80080F64 00000000 */  nop
    /* 81B68 80080F68 00000000 */  nop
    /* 81B6C 80080F6C 00000000 */  nop
