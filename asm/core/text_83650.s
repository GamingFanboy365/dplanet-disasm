.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel __osSpDeviceBusy
    /* 83650 80082A50 3C0EA404 */  lui        $t6, %hi(SP_STATUS_REG)
    /* 83654 80082A54 8DC40010 */  lw         $a0, %lo(SP_STATUS_REG)($t6)
    /* 83658 80082A58 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 8365C 80082A5C 308F001C */  andi       $t7, $a0, 0x1C
    /* 83660 80082A60 11E00003 */  beqz       $t7, .L80082A70
    /* 83664 80082A64 00000000 */   nop
    /* 83668 80082A68 10000002 */  b          .L80082A74
    /* 8366C 80082A6C 24020001 */   addiu     $v0, $zero, 0x1
  .L80082A70:
    /* 83670 80082A70 00001025 */  or         $v0, $zero, $zero
  .L80082A74:
    /* 83674 80082A74 03E00008 */  jr         $ra
    /* 83678 80082A78 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel __osSpDeviceBusy
    /* 8367C 80082A7C 00000000 */  nop
