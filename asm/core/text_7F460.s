.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel osViSetMode
    /* 7F460 8007E860 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 7F464 8007E864 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 7F468 8007E868 AFA40028 */  sw         $a0, 0x28($sp)
    /* 7F46C 8007E86C 0C01FE90 */  jal        __osDisableInt
    /* 7F470 8007E870 AFB00018 */   sw        $s0, 0x18($sp)
    /* 7F474 8007E874 3C0F8009 */  lui        $t7, %hi(__osViNext)
    /* 7F478 8007E878 8DEF7EC4 */  lw         $t7, %lo(__osViNext)($t7)
    /* 7F47C 8007E87C 8FAE0028 */  lw         $t6, 0x28($sp)
    /* 7F480 8007E880 3C198009 */  lui        $t9, %hi(__osViNext)
    /* 7F484 8007E884 24180001 */  addiu      $t8, $zero, 0x1
    /* 7F488 8007E888 ADEE0008 */  sw         $t6, 0x8($t7)
    /* 7F48C 8007E88C 8F397EC4 */  lw         $t9, %lo(__osViNext)($t9)
    /* 7F490 8007E890 3C088009 */  lui        $t0, %hi(__osViNext)
    /* 7F494 8007E894 00408025 */  or         $s0, $v0, $zero
    /* 7F498 8007E898 A7380000 */  sh         $t8, 0x0($t9)
    /* 7F49C 8007E89C 8D087EC4 */  lw         $t0, %lo(__osViNext)($t0)
    /* 7F4A0 8007E8A0 02002025 */  or         $a0, $s0, $zero
    /* 7F4A4 8007E8A4 8D090008 */  lw         $t1, 0x8($t0)
    /* 7F4A8 8007E8A8 8D2A0004 */  lw         $t2, 0x4($t1)
    /* 7F4AC 8007E8AC 0C01FEAC */  jal        __osRestoreInt
    /* 7F4B0 8007E8B0 AD0A000C */   sw        $t2, 0xC($t0)
    /* 7F4B4 8007E8B4 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 7F4B8 8007E8B8 8FB00018 */  lw         $s0, 0x18($sp)
    /* 7F4BC 8007E8BC 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 7F4C0 8007E8C0 03E00008 */  jr         $ra
    /* 7F4C4 8007E8C4 00000000 */   nop
endlabel osViSetMode
    /* 7F4C8 8007E8C8 00000000 */  nop
    /* 7F4CC 8007E8CC 00000000 */  nop
