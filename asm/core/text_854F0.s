.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel __osResetGlobalIntMask
    /* 854F0 800848F0 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 854F4 800848F4 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 854F8 800848F8 AFA40028 */  sw         $a0, 0x28($sp)
    /* 854FC 800848FC 0C01FE90 */  jal        __osDisableInt
    /* 85500 80084900 AFB00018 */   sw        $s0, 0x18($sp)
    /* 85504 80084904 8FAF0028 */  lw         $t7, 0x28($sp)
    /* 85508 80084908 3C0E8009 */  lui        $t6, %hi(D_80096C50)
    /* 8550C 8008490C 8DCE6C50 */  lw         $t6, %lo(D_80096C50)($t6)
    /* 85510 80084910 2401FBFE */  addiu      $at, $zero, -0x402
    /* 85514 80084914 01E1C024 */  and        $t8, $t7, $at
    /* 85518 80084918 0300C827 */  not        $t9, $t8
    /* 8551C 8008491C 00408025 */  or         $s0, $v0, $zero
    /* 85520 80084920 3C018009 */  lui        $at, %hi(D_80096C50)
    /* 85524 80084924 01D94024 */  and        $t0, $t6, $t9
    /* 85528 80084928 AC286C50 */  sw         $t0, %lo(D_80096C50)($at)
    /* 8552C 8008492C 0C01FEAC */  jal        __osRestoreInt
    /* 85530 80084930 02002025 */   or        $a0, $s0, $zero
    /* 85534 80084934 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 85538 80084938 8FB00018 */  lw         $s0, 0x18($sp)
    /* 8553C 8008493C 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 85540 80084940 03E00008 */  jr         $ra
    /* 85544 80084944 00000000 */   nop
endlabel __osResetGlobalIntMask
    /* 85548 80084948 00000000 */  nop
    /* 8554C 8008494C 00000000 */  nop
