.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Handwritten function */

glabel osInvalDCache
    /* 7DD00 8007D100 18A0001F */  blez       $a1, .L8007D180
    /* 7DD04 8007D104 00000000 */   nop
    /* 7DD08 8007D108 240B2000 */  addiu      $t3, $zero, 0x2000
    /* 7DD0C 8007D10C 00AB082B */  sltu       $at, $a1, $t3
    /* 7DD10 8007D110 1020001D */  beqz       $at, .L8007D188
    /* 7DD14 8007D114 00000000 */   nop
    /* 7DD18 8007D118 00804025 */  or         $t0, $a0, $zero
    /* 7DD1C 8007D11C 00854821 */  addu       $t1, $a0, $a1
    /* 7DD20 8007D120 0109082B */  sltu       $at, $t0, $t1
    /* 7DD24 8007D124 10200016 */  beqz       $at, .L8007D180
    /* 7DD28 8007D128 00000000 */   nop
    /* 7DD2C 8007D12C 310A000F */  andi       $t2, $t0, 0xF
    /* 7DD30 8007D130 11400007 */  beqz       $t2, .L8007D150
    /* 7DD34 8007D134 2529FFF0 */   addiu     $t1, $t1, -0x10
    /* 7DD38 8007D138 010A4023 */  subu       $t0, $t0, $t2
    /* 7DD3C 8007D13C BD150000 */  cache      0x15, 0x0($t0) /* handwritten instruction */
    /* 7DD40 8007D140 0109082B */  sltu       $at, $t0, $t1
    /* 7DD44 8007D144 1020000E */  beqz       $at, .L8007D180
    /* 7DD48 8007D148 00000000 */   nop
    /* 7DD4C 8007D14C 25080010 */  addiu      $t0, $t0, 0x10
  .L8007D150:
    /* 7DD50 8007D150 312A000F */  andi       $t2, $t1, 0xF
    /* 7DD54 8007D154 11400006 */  beqz       $t2, .L8007D170
    /* 7DD58 8007D158 00000000 */   nop
    /* 7DD5C 8007D15C 012A4823 */  subu       $t1, $t1, $t2
    /* 7DD60 8007D160 BD350010 */  cache      0x15, 0x10($t1) /* handwritten instruction */
    /* 7DD64 8007D164 0128082B */  sltu       $at, $t1, $t0
    /* 7DD68 8007D168 14200005 */  bnez       $at, .L8007D180
    /* 7DD6C 8007D16C 00000000 */   nop
  .L8007D170:
    /* 7DD70 8007D170 BD110000 */  cache      0x11, 0x0($t0) /* handwritten instruction */
    /* 7DD74 8007D174 0109082B */  sltu       $at, $t0, $t1
    /* 7DD78 8007D178 1420FFFD */  bnez       $at, .L8007D170
    /* 7DD7C 8007D17C 25080010 */   addiu     $t0, $t0, 0x10
  .L8007D180:
    /* 7DD80 8007D180 03E00008 */  jr         $ra
    /* 7DD84 8007D184 00000000 */   nop
  .L8007D188:
    /* 7DD88 8007D188 3C088000 */  lui        $t0, 0x8000
    /* 7DD8C 8007D18C 010B4821 */  addu       $t1, $t0, $t3
    /* 7DD90 8007D190 2529FFF0 */  addiu      $t1, $t1, -0x10
  .L8007D194:
    /* 7DD94 8007D194 BD010000 */  cache      0x01, 0x0($t0) /* handwritten instruction */
    /* 7DD98 8007D198 0109082B */  sltu       $at, $t0, $t1
    /* 7DD9C 8007D19C 1420FFFD */  bnez       $at, .L8007D194
    /* 7DDA0 8007D1A0 25080010 */   addiu     $t0, $t0, (0x80000010 & 0xFFFF)
    /* 7DDA4 8007D1A4 03E00008 */  jr         $ra
    /* 7DDA8 8007D1A8 00000000 */   nop
endlabel osInvalDCache
    /* 7DDAC 8007D1AC 00000000 */  nop
