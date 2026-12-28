.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel osYieldThread
    /* 855A0 800849A0 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 855A4 800849A4 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 855A8 800849A8 0C01FE90 */  jal        __osDisableInt
    /* 855AC 800849AC AFB00018 */   sw        $s0, 0x18($sp)
    /* 855B0 800849B0 3C0F8009 */  lui        $t7, %hi(D_80097EE0)
    /* 855B4 800849B4 8DEF7EE0 */  lw         $t7, %lo(D_80097EE0)($t7)
    /* 855B8 800849B8 240E0002 */  addiu      $t6, $zero, 0x2
    /* 855BC 800849BC 3C048009 */  lui        $a0, %hi(D_80097ED8)
    /* 855C0 800849C0 00408025 */  or         $s0, $v0, $zero
    /* 855C4 800849C4 24847ED8 */  addiu      $a0, $a0, %lo(D_80097ED8)
    /* 855C8 800849C8 0C0202C7 */  jal        __osEnqueueAndYield
    /* 855CC 800849CC A5EE0010 */   sh        $t6, 0x10($t7)
    /* 855D0 800849D0 0C01FEAC */  jal        __osRestoreInt
    /* 855D4 800849D4 02002025 */   or        $a0, $s0, $zero
    /* 855D8 800849D8 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 855DC 800849DC 8FB00018 */  lw         $s0, 0x18($sp)
    /* 855E0 800849E0 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 855E4 800849E4 03E00008 */  jr         $ra
    /* 855E8 800849E8 00000000 */   nop
endlabel osYieldThread
    /* 855EC 800849EC 00000000 */  nop
