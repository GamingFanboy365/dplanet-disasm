.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel __osSpRawWriteIo
    /* 8A210 80089610 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 8A214 80089614 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 8A218 80089618 AFA40018 */  sw         $a0, 0x18($sp)
    /* 8A21C 8008961C 0C020A94 */  jal        __osSpDeviceBusy
    /* 8A220 80089620 AFA5001C */   sw        $a1, 0x1C($sp)
    /* 8A224 80089624 10400003 */  beqz       $v0, .L80089634
    /* 8A228 80089628 8FAE001C */   lw        $t6, 0x1C($sp)
    /* 8A22C 8008962C 10000006 */  b          .L80089648
    /* 8A230 80089630 2402FFFF */   addiu     $v0, $zero, -0x1
  .L80089634:
    /* 8A234 80089634 8FAF0018 */  lw         $t7, 0x18($sp)
    /* 8A238 80089638 3C01A000 */  lui        $at, %hi(D_A0000000)
    /* 8A23C 8008963C 00001025 */  or         $v0, $zero, $zero
    /* 8A240 80089640 01E1C025 */  or         $t8, $t7, $at
    /* 8A244 80089644 AF0E0000 */  sw         $t6, %lo(D_A0000000)($t8)
  .L80089648:
    /* 8A248 80089648 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 8A24C 8008964C 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 8A250 80089650 03E00008 */  jr         $ra
    /* 8A254 80089654 00000000 */   nop
endlabel __osSpRawWriteIo
    /* 8A258 80089658 00000000 */  nop
    /* 8A25C 8008965C 00000000 */  nop
