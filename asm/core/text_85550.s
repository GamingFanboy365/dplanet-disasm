.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel __osSetGlobalIntMask
    /* 85550 80084950 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 85554 80084954 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 85558 80084958 AFA40028 */  sw         $a0, 0x28($sp)
    /* 8555C 8008495C 0C01FE90 */  jal        __osDisableInt
    /* 85560 80084960 AFB00018 */   sw        $s0, 0x18($sp)
    /* 85564 80084964 3C0E8009 */  lui        $t6, %hi(D_80096C50)
    /* 85568 80084968 8DCE6C50 */  lw         $t6, %lo(D_80096C50)($t6)
    /* 8556C 8008496C 8FAF0028 */  lw         $t7, 0x28($sp)
    /* 85570 80084970 00408025 */  or         $s0, $v0, $zero
    /* 85574 80084974 3C018009 */  lui        $at, %hi(D_80096C50)
    /* 85578 80084978 01CFC025 */  or         $t8, $t6, $t7
    /* 8557C 8008497C AC386C50 */  sw         $t8, %lo(D_80096C50)($at)
    /* 85580 80084980 0C01FEAC */  jal        __osRestoreInt
    /* 85584 80084984 02002025 */   or        $a0, $s0, $zero
    /* 85588 80084988 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 8558C 8008498C 8FB00018 */  lw         $s0, 0x18($sp)
    /* 85590 80084990 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 85594 80084994 03E00008 */  jr         $ra
    /* 85598 80084998 00000000 */   nop
endlabel __osSetGlobalIntMask
    /* 8559C 8008499C 00000000 */  nop
