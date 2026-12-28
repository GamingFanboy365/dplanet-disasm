.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel osEPiLinkHandle
    /* 81A00 80080E00 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 81A04 80080E04 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 81A08 80080E08 0C01FE90 */  jal        __osDisableInt
    /* 81A0C 80080E0C AFA40020 */   sw        $a0, 0x20($sp)
    /* 81A10 80080E10 3C0E8009 */  lui        $t6, %hi(__osPiTable)
    /* 81A14 80080E14 8DCE6CBC */  lw         $t6, %lo(__osPiTable)($t6)
    /* 81A18 80080E18 8FAF0020 */  lw         $t7, 0x20($sp)
    /* 81A1C 80080E1C AFA2001C */  sw         $v0, 0x1C($sp)
    /* 81A20 80080E20 3C018009 */  lui        $at, %hi(__osPiTable)
    /* 81A24 80080E24 ADEE0000 */  sw         $t6, 0x0($t7)
    /* 81A28 80080E28 8FB80020 */  lw         $t8, 0x20($sp)
    /* 81A2C 80080E2C 8FA4001C */  lw         $a0, 0x1C($sp)
    /* 81A30 80080E30 0C01FEAC */  jal        __osRestoreInt
    /* 81A34 80080E34 AC386CBC */   sw        $t8, %lo(__osPiTable)($at)
    /* 81A38 80080E38 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 81A3C 80080E3C 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 81A40 80080E40 00001025 */  or         $v0, $zero, $zero
    /* 81A44 80080E44 03E00008 */  jr         $ra
    /* 81A48 80080E48 00000000 */   nop
endlabel osEPiLinkHandle
    /* 81A4C 80080E4C 00000000 */  nop
