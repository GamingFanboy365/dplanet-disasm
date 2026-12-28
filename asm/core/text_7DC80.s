.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Handwritten function */

glabel osInvalICache
    /* 7DC80 8007D080 18A00011 */  blez       $a1, .L8007D0C8
    /* 7DC84 8007D084 00000000 */   nop
    /* 7DC88 8007D088 240B4000 */  addiu      $t3, $zero, 0x4000
    /* 7DC8C 8007D08C 00AB082B */  sltu       $at, $a1, $t3
    /* 7DC90 8007D090 1020000F */  beqz       $at, .L8007D0D0
    /* 7DC94 8007D094 00000000 */   nop
    /* 7DC98 8007D098 00804025 */  or         $t0, $a0, $zero
    /* 7DC9C 8007D09C 00854821 */  addu       $t1, $a0, $a1
    /* 7DCA0 8007D0A0 0109082B */  sltu       $at, $t0, $t1
    /* 7DCA4 8007D0A4 10200008 */  beqz       $at, .L8007D0C8
    /* 7DCA8 8007D0A8 00000000 */   nop
    /* 7DCAC 8007D0AC 310A001F */  andi       $t2, $t0, 0x1F
    /* 7DCB0 8007D0B0 2529FFE0 */  addiu      $t1, $t1, -0x20
    /* 7DCB4 8007D0B4 010A4023 */  subu       $t0, $t0, $t2
  .L8007D0B8:
    /* 7DCB8 8007D0B8 BD100000 */  cache      0x10, 0x0($t0) /* handwritten instruction */
    /* 7DCBC 8007D0BC 0109082B */  sltu       $at, $t0, $t1
    /* 7DCC0 8007D0C0 1420FFFD */  bnez       $at, .L8007D0B8
    /* 7DCC4 8007D0C4 25080020 */   addiu     $t0, $t0, 0x20
  .L8007D0C8:
    /* 7DCC8 8007D0C8 03E00008 */  jr         $ra
    /* 7DCCC 8007D0CC 00000000 */   nop
  .L8007D0D0:
    /* 7DCD0 8007D0D0 3C088000 */  lui        $t0, 0x8000
    /* 7DCD4 8007D0D4 010B4821 */  addu       $t1, $t0, $t3
    /* 7DCD8 8007D0D8 2529FFE0 */  addiu      $t1, $t1, -0x20
  .L8007D0DC:
    /* 7DCDC 8007D0DC BD000000 */  cache      0x00, 0x0($t0) /* handwritten instruction */
    /* 7DCE0 8007D0E0 0109082B */  sltu       $at, $t0, $t1
    /* 7DCE4 8007D0E4 1420FFFD */  bnez       $at, .L8007D0DC
    /* 7DCE8 8007D0E8 25080020 */   addiu     $t0, $t0, (0x80000020 & 0xFFFF)
    /* 7DCEC 8007D0EC 03E00008 */  jr         $ra
    /* 7DCF0 8007D0F0 00000000 */   nop
endlabel osInvalICache
    /* 7DCF4 8007D0F4 00000000 */  nop
    /* 7DCF8 8007D0F8 00000000 */  nop
    /* 7DCFC 8007D0FC 00000000 */  nop
