.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* returns 0, nothing else; no caller */
glabel envFxReturnZero7D0
    /* 13D0 800007D0 AFA40000 */  sw         $a0, 0x0($sp)
    /* 13D4 800007D4 AFA50004 */  sw         $a1, 0x4($sp)
    /* 13D8 800007D8 AFA60008 */  sw         $a2, 0x8($sp)
    /* 13DC 800007DC AFA7000C */  sw         $a3, 0xC($sp)
    /* 13E0 800007E0 00001025 */  or         $v0, $zero, $zero
    /* 13E4 800007E4 03E00008 */  jr         $ra
    /* 13E8 800007E8 00000000 */   nop
endlabel envFxReturnZero7D0

/* always returns -1; called by animseqRunQueued for action 4 */
glabel envFxReturnMinusOne
    /* 13EC 800007EC AFA40000 */  sw         $a0, 0x0($sp)
    /* 13F0 800007F0 AFA50004 */  sw         $a1, 0x4($sp)
    /* 13F4 800007F4 AFA60008 */  sw         $a2, 0x8($sp)
    /* 13F8 800007F8 AFA7000C */  sw         $a3, 0xC($sp)
    /* 13FC 800007FC 2402FFFF */  addiu      $v0, $zero, -0x1
    /* 1400 80000800 03E00008 */  jr         $ra
    /* 1404 80000804 00000000 */   nop
endlabel envFxReturnMinusOne

/* returns 0, nothing else */
glabel envFxReturnZero808
    /* 1408 80000808 AFA40000 */  sw         $a0, 0x0($sp)
    /* 140C 8000080C AFA50004 */  sw         $a1, 0x4($sp)
    /* 1410 80000810 AFA60008 */  sw         $a2, 0x8($sp)
    /* 1414 80000814 AFA7000C */  sw         $a3, 0xC($sp)
    /* 1418 80000818 00001025 */  or         $v0, $zero, $zero
    /* 141C 8000081C 03E00008 */  jr         $ra
    /* 1420 80000820 00000000 */   nop
endlabel envFxReturnZero808

/* -1 reads D_8008C508, other values set it; clouds, expgfx and modgfx skip their work when it is 1 */
glabel envFxOffFlag
    /* 1424 80000824 2401FFFF */  addiu      $at, $zero, -0x1
    /* 1428 80000828 10810007 */  beq        $a0, $at, .L80000848
    /* 142C 8000082C 3C028009 */   lui       $v0, %hi(D_8008C50A)
    /* 1430 80000830 00041400 */  sll        $v0, $a0, 16
    /* 1434 80000834 3C018009 */  lui        $at, %hi(D_8008C508)
    /* 1438 80000838 00027403 */  sra        $t6, $v0, 16
    /* 143C 8000083C AC24C508 */  sw         $a0, %lo(D_8008C508)($at)
    /* 1440 80000840 03E00008 */  jr         $ra
    /* 1444 80000844 01C01025 */   or        $v0, $t6, $zero
  .L80000848:
    /* 1448 80000848 8442C50A */  lh         $v0, %lo(D_8008C50A)($v0)
    /* 144C 8000084C 03E00008 */  jr         $ra
    /* 1450 80000850 00000000 */   nop
endlabel envFxOffFlag
    /* 1454 80000854 00000000 */  nop
    /* 1458 80000858 00000000 */  nop
    /* 145C 8000085C 00000000 */  nop
