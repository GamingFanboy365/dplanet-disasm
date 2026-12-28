.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Handwritten function */

glabel __osProbeTLB
    /* 824B0 800818B0 40085000 */  mfc0       $t0, $10 /* handwritten instruction */
    /* 824B4 800818B4 310900FF */  andi       $t1, $t0, 0xFF
    /* 824B8 800818B8 2401E000 */  addiu      $at, $zero, -0x2000
    /* 824BC 800818BC 00815024 */  and        $t2, $a0, $at
    /* 824C0 800818C0 012A4825 */  or         $t1, $t1, $t2
    /* 824C4 800818C4 40895000 */  mtc0       $t1, $10 /* handwritten instruction */
    /* 824C8 800818C8 00000000 */  nop
    /* 824CC 800818CC 00000000 */  nop
    /* 824D0 800818D0 00000000 */  nop
    /* 824D4 800818D4 42000008 */  tlbp /* handwritten instruction */
    /* 824D8 800818D8 00000000 */  nop
    /* 824DC 800818DC 00000000 */  nop
    /* 824E0 800818E0 400B0000 */  mfc0       $t3, $0 /* handwritten instruction */
    /* 824E4 800818E4 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 824E8 800818E8 01615824 */  and        $t3, $t3, $at
    /* 824EC 800818EC 1560001A */  bnez       $t3, .L80081958
    /* 824F0 800818F0 00000000 */   nop
    /* 824F4 800818F4 42000001 */  tlbr /* handwritten instruction */
    /* 824F8 800818F8 00000000 */  nop
    /* 824FC 800818FC 00000000 */  nop
    /* 82500 80081900 00000000 */  nop
    /* 82504 80081904 400B2800 */  mfc0       $t3, $5 /* handwritten instruction */
    /* 82508 80081908 216B2000 */  addi       $t3, $t3, 0x2000 /* handwritten instruction */
    /* 8250C 8008190C 000B5842 */  srl        $t3, $t3, 1
    /* 82510 80081910 01646024 */  and        $t4, $t3, $a0
    /* 82514 80081914 15800004 */  bnez       $t4, .L80081928
    /* 82518 80081918 216BFFFF */   addi      $t3, $t3, -0x1 /* handwritten instruction */
    /* 8251C 8008191C 40021000 */  mfc0       $v0, $2 /* handwritten instruction */
    /* 82520 80081920 10000002 */  b          .L8008192C
    /* 82524 80081924 00000000 */   nop
  .L80081928:
    /* 82528 80081928 40021800 */  mfc0       $v0, $3 /* handwritten instruction */
  .L8008192C:
    /* 8252C 8008192C 304D0002 */  andi       $t5, $v0, 0x2
    /* 82530 80081930 11A00009 */  beqz       $t5, .L80081958
    /* 82534 80081934 00000000 */   nop
    /* 82538 80081938 3C013FFF */  lui        $at, (0x3FFFFFC0 >> 16)
    /* 8253C 8008193C 3421FFC0 */  ori        $at, $at, (0x3FFFFFC0 & 0xFFFF)
    /* 82540 80081940 00411024 */  and        $v0, $v0, $at
    /* 82544 80081944 00021180 */  sll        $v0, $v0, 6
    /* 82548 80081948 008B6824 */  and        $t5, $a0, $t3
    /* 8254C 8008194C 004D1020 */  add        $v0, $v0, $t5 /* handwritten instruction */
    /* 82550 80081950 10000002 */  b          .L8008195C
    /* 82554 80081954 00000000 */   nop
  .L80081958:
    /* 82558 80081958 2402FFFF */  addiu      $v0, $zero, -0x1
  .L8008195C:
    /* 8255C 8008195C 40885000 */  mtc0       $t0, $10 /* handwritten instruction */
    /* 82560 80081960 03E00008 */  jr         $ra
    /* 82564 80081964 00000000 */   nop
endlabel __osProbeTLB
    /* 82568 80081968 00000000 */  nop
    /* 8256C 8008196C 00000000 */  nop
