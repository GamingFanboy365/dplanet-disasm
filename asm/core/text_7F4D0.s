.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel osViSetEvent
    /* 7F4D0 8007E8D0 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 7F4D4 8007E8D4 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 7F4D8 8007E8D8 AFA40028 */  sw         $a0, 0x28($sp)
    /* 7F4DC 8007E8DC AFA5002C */  sw         $a1, 0x2C($sp)
    /* 7F4E0 8007E8E0 AFA60030 */  sw         $a2, 0x30($sp)
    /* 7F4E4 8007E8E4 0C01FE90 */  jal        __osDisableInt
    /* 7F4E8 8007E8E8 AFB00018 */   sw        $s0, 0x18($sp)
    /* 7F4EC 8007E8EC 3C0F8009 */  lui        $t7, %hi(__osViNext)
    /* 7F4F0 8007E8F0 8DEF7EC4 */  lw         $t7, %lo(__osViNext)($t7)
    /* 7F4F4 8007E8F4 8FAE0028 */  lw         $t6, 0x28($sp)
    /* 7F4F8 8007E8F8 3C198009 */  lui        $t9, %hi(__osViNext)
    /* 7F4FC 8007E8FC 3C098009 */  lui        $t1, %hi(__osViNext)
    /* 7F500 8007E900 ADEE0010 */  sw         $t6, 0x10($t7)
    /* 7F504 8007E904 8F397EC4 */  lw         $t9, %lo(__osViNext)($t9)
    /* 7F508 8007E908 8FB8002C */  lw         $t8, 0x2C($sp)
    /* 7F50C 8007E90C 00408025 */  or         $s0, $v0, $zero
    /* 7F510 8007E910 02002025 */  or         $a0, $s0, $zero
    /* 7F514 8007E914 AF380014 */  sw         $t8, 0x14($t9)
    /* 7F518 8007E918 8D297EC4 */  lw         $t1, %lo(__osViNext)($t1)
    /* 7F51C 8007E91C 8FA80030 */  lw         $t0, 0x30($sp)
    /* 7F520 8007E920 0C01FEAC */  jal        __osRestoreInt
    /* 7F524 8007E924 A5280002 */   sh        $t0, 0x2($t1)
    /* 7F528 8007E928 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 7F52C 8007E92C 8FB00018 */  lw         $s0, 0x18($sp)
    /* 7F530 8007E930 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 7F534 8007E934 03E00008 */  jr         $ra
    /* 7F538 8007E938 00000000 */   nop
endlabel osViSetEvent
    /* 7F53C 8007E93C 00000000 */  nop
