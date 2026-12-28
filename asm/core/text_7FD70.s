.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel osGetTime
    /* 7FD70 8007F170 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 7FD74 8007F174 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 7FD78 8007F178 0C01FE90 */  jal        __osDisableInt
    /* 7FD7C 8007F17C AFB00018 */   sw        $s0, 0x18($sp)
    /* 7FD80 8007F180 0C01FBEC */  jal        osGetCount
    /* 7FD84 8007F184 00408025 */   or        $s0, $v0, $zero
    /* 7FD88 8007F188 AFA20034 */  sw         $v0, 0x34($sp)
    /* 7FD8C 8007F18C 3C0F800D */  lui        $t7, %hi(D_800CEEB8)
    /* 7FD90 8007F190 8DEFEEB8 */  lw         $t7, %lo(D_800CEEB8)($t7)
    /* 7FD94 8007F194 8FAE0034 */  lw         $t6, 0x34($sp)
    /* 7FD98 8007F198 3C08800D */  lui        $t0, %hi(D_800CEEB0)
    /* 7FD9C 8007F19C 3C09800D */  lui        $t1, %hi(D_800CEEB4)
    /* 7FDA0 8007F1A0 8D29EEB4 */  lw         $t1, %lo(D_800CEEB4)($t1)
    /* 7FDA4 8007F1A4 8D08EEB0 */  lw         $t0, %lo(D_800CEEB0)($t0)
    /* 7FDA8 8007F1A8 01CFC023 */  subu       $t8, $t6, $t7
    /* 7FDAC 8007F1AC AFB80030 */  sw         $t8, 0x30($sp)
    /* 7FDB0 8007F1B0 02002025 */  or         $a0, $s0, $zero
    /* 7FDB4 8007F1B4 AFA9002C */  sw         $t1, 0x2C($sp)
    /* 7FDB8 8007F1B8 0C01FEAC */  jal        __osRestoreInt
    /* 7FDBC 8007F1BC AFA80028 */   sw        $t0, 0x28($sp)
    /* 7FDC0 8007F1C0 8FB90030 */  lw         $t9, 0x30($sp)
    /* 7FDC4 8007F1C4 8FAD002C */  lw         $t5, 0x2C($sp)
    /* 7FDC8 8007F1C8 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 7FDCC 8007F1CC 03205825 */  or         $t3, $t9, $zero
    /* 7FDD0 8007F1D0 016D1821 */  addu       $v1, $t3, $t5
    /* 7FDD4 8007F1D4 8FAC0028 */  lw         $t4, 0x28($sp)
    /* 7FDD8 8007F1D8 240A0000 */  addiu      $t2, $zero, 0x0
    /* 7FDDC 8007F1DC 006D082B */  sltu       $at, $v1, $t5
    /* 7FDE0 8007F1E0 002A1021 */  addu       $v0, $at, $t2
    /* 7FDE4 8007F1E4 8FB00018 */  lw         $s0, 0x18($sp)
    /* 7FDE8 8007F1E8 27BD0038 */  addiu      $sp, $sp, 0x38
    /* 7FDEC 8007F1EC 03E00008 */  jr         $ra
    /* 7FDF0 8007F1F0 004C1021 */   addu      $v0, $v0, $t4
endlabel osGetTime
    /* 7FDF4 8007F1F4 00000000 */  nop
    /* 7FDF8 8007F1F8 00000000 */  nop
    /* 7FDFC 8007F1FC 00000000 */  nop
