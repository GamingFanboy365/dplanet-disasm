.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel __osSetFpcCsr
    /* 82260 80081660 4442F800 */  cfc1       $v0, $31
    /* 82264 80081664 44C4F800 */  ctc1       $a0, $31
    /* 82268 80081668 03E00008 */  jr         $ra
    /* 8226C 8008166C 00000000 */   nop
endlabel __osSetFpcCsr

glabel __osSiRawReadIo
    /* 82270 80081670 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 82274 80081674 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 82278 80081678 AFA40018 */  sw         $a0, 0x18($sp)
    /* 8227C 8008167C 0C021040 */  jal        __osSiDeviceBusy
    /* 82280 80081680 AFA5001C */   sw        $a1, 0x1C($sp)
    /* 82284 80081684 10400003 */  beqz       $v0, .L80081694
    /* 82288 80081688 8FAE0018 */   lw        $t6, 0x18($sp)
    /* 8228C 8008168C 10000007 */  b          .L800816AC
    /* 82290 80081690 2402FFFF */   addiu     $v0, $zero, -0x1
  .L80081694:
    /* 82294 80081694 3C01A000 */  lui        $at, %hi(D_A0000000)
    /* 82298 80081698 01C17825 */  or         $t7, $t6, $at
    /* 8229C 8008169C 8DF80000 */  lw         $t8, %lo(D_A0000000)($t7)
    /* 822A0 800816A0 8FB9001C */  lw         $t9, 0x1C($sp)
    /* 822A4 800816A4 00001025 */  or         $v0, $zero, $zero
    /* 822A8 800816A8 AF380000 */  sw         $t8, 0x0($t9)
  .L800816AC:
    /* 822AC 800816AC 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 822B0 800816B0 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 822B4 800816B4 03E00008 */  jr         $ra
    /* 822B8 800816B8 00000000 */   nop
endlabel __osSiRawReadIo
    /* 822BC 800816BC 00000000 */  nop
