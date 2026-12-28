.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel __osSpRawReadIo
    /* 8A260 80089660 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 8A264 80089664 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 8A268 80089668 AFA40018 */  sw         $a0, 0x18($sp)
    /* 8A26C 8008966C 0C020A94 */  jal        __osSpDeviceBusy
    /* 8A270 80089670 AFA5001C */   sw        $a1, 0x1C($sp)
    /* 8A274 80089674 10400003 */  beqz       $v0, .L80089684
    /* 8A278 80089678 8FAE0018 */   lw        $t6, 0x18($sp)
    /* 8A27C 8008967C 10000007 */  b          .L8008969C
    /* 8A280 80089680 2402FFFF */   addiu     $v0, $zero, -0x1
  .L80089684:
    /* 8A284 80089684 3C01A000 */  lui        $at, %hi(D_A0000000)
    /* 8A288 80089688 01C17825 */  or         $t7, $t6, $at
    /* 8A28C 8008968C 8DF80000 */  lw         $t8, %lo(D_A0000000)($t7)
    /* 8A290 80089690 8FB9001C */  lw         $t9, 0x1C($sp)
    /* 8A294 80089694 00001025 */  or         $v0, $zero, $zero
    /* 8A298 80089698 AF380000 */  sw         $t8, 0x0($t9)
  .L8008969C:
    /* 8A29C 8008969C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 8A2A0 800896A0 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 8A2A4 800896A4 03E00008 */  jr         $ra
    /* 8A2A8 800896A8 00000000 */   nop
endlabel __osSpRawReadIo
    /* 8A2AC 800896AC 00000000 */  nop
