.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel __osSiDeviceBusy
    /* 84D00 80084100 3C0EA480 */  lui        $t6, %hi(SI_STATUS_REG)
    /* 84D04 80084104 8DC40018 */  lw         $a0, %lo(SI_STATUS_REG)($t6)
    /* 84D08 80084108 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 84D0C 8008410C 308F0003 */  andi       $t7, $a0, 0x3
    /* 84D10 80084110 11E00003 */  beqz       $t7, .L80084120
    /* 84D14 80084114 00000000 */   nop
    /* 84D18 80084118 10000002 */  b          .L80084124
    /* 84D1C 8008411C 24020001 */   addiu     $v0, $zero, 0x1
  .L80084120:
    /* 84D20 80084120 00001025 */  or         $v0, $zero, $zero
  .L80084124:
    /* 84D24 80084124 03E00008 */  jr         $ra
    /* 84D28 80084128 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel __osSiDeviceBusy
    /* 84D2C 8008412C 00000000 */  nop
