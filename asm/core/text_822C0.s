.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel __osSiRawWriteIo
    /* 822C0 800816C0 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 822C4 800816C4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 822C8 800816C8 AFA40018 */  sw         $a0, 0x18($sp)
    /* 822CC 800816CC 0C021040 */  jal        __osSiDeviceBusy
    /* 822D0 800816D0 AFA5001C */   sw        $a1, 0x1C($sp)
    /* 822D4 800816D4 10400003 */  beqz       $v0, .L800816E4
    /* 822D8 800816D8 8FAE001C */   lw        $t6, 0x1C($sp)
    /* 822DC 800816DC 10000006 */  b          .L800816F8
    /* 822E0 800816E0 2402FFFF */   addiu     $v0, $zero, -0x1
  .L800816E4:
    /* 822E4 800816E4 8FAF0018 */  lw         $t7, 0x18($sp)
    /* 822E8 800816E8 3C01A000 */  lui        $at, %hi(D_A0000000)
    /* 822EC 800816EC 00001025 */  or         $v0, $zero, $zero
    /* 822F0 800816F0 01E1C025 */  or         $t8, $t7, $at
    /* 822F4 800816F4 AF0E0000 */  sw         $t6, %lo(D_A0000000)($t8)
  .L800816F8:
    /* 822F8 800816F8 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 822FC 800816FC 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 82300 80081700 03E00008 */  jr         $ra
    /* 82304 80081704 00000000 */   nop
endlabel __osSiRawWriteIo
    /* 82308 80081708 00000000 */  nop
    /* 8230C 8008170C 00000000 */  nop
