.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel __osSpSetPc
    /* 83580 80082980 3C0EA404 */  lui        $t6, %hi(SP_STATUS_REG)
    /* 83584 80082984 8DC50010 */  lw         $a1, %lo(SP_STATUS_REG)($t6)
    /* 83588 80082988 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 8358C 8008298C 30AF0001 */  andi       $t7, $a1, 0x1
    /* 83590 80082990 15E00003 */  bnez       $t7, .L800829A0
    /* 83594 80082994 00000000 */   nop
    /* 83598 80082998 10000004 */  b          .L800829AC
    /* 8359C 8008299C 2402FFFF */   addiu     $v0, $zero, -0x1
  .L800829A0:
    /* 835A0 800829A0 3C18A408 */  lui        $t8, %hi(SP_PC)
    /* 835A4 800829A4 AF040000 */  sw         $a0, %lo(SP_PC)($t8)
    /* 835A8 800829A8 00001025 */  or         $v0, $zero, $zero
  .L800829AC:
    /* 835AC 800829AC 03E00008 */  jr         $ra
    /* 835B0 800829B0 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel __osSpSetPc
    /* 835B4 800829B4 00000000 */  nop
    /* 835B8 800829B8 00000000 */  nop
    /* 835BC 800829BC 00000000 */  nop
