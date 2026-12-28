.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* libultra: sets up a log buffer. */
glabel osCreateLog
    /* 83BE0 80082FE0 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 83BE4 80082FE4 AFA40020 */  sw         $a0, 0x20($sp)
    /* 83BE8 80082FE8 AFA50024 */  sw         $a1, 0x24($sp)
    /* 83BEC 80082FEC 8FAE0024 */  lw         $t6, 0x24($sp)
    /* 83BF0 80082FF0 8FB80020 */  lw         $t8, 0x20($sp)
    /* 83BF4 80082FF4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 83BF8 80082FF8 000E7882 */  srl        $t7, $t6, 2
    /* 83BFC 80082FFC 33190003 */  andi       $t9, $t8, 0x3
    /* 83C00 80083000 13200005 */  beqz       $t9, .L80083018
    /* 83C04 80083004 AFAF0024 */   sw        $t7, 0x24($sp)
    /* 83C08 80083008 27280004 */  addiu      $t0, $t9, 0x4
    /* 83C0C 8008300C 25E9FFFF */  addiu      $t1, $t7, -0x1
    /* 83C10 80083010 AFA80020 */  sw         $t0, 0x20($sp)
    /* 83C14 80083014 AFA90024 */  sw         $t1, 0x24($sp)
  .L80083018:
    /* 83C18 80083018 0C01FE90 */  jal        __osDisableInt
    /* 83C1C 8008301C 00000000 */   nop
    /* 83C20 80083020 8FAA0020 */  lw         $t2, 0x20($sp)
    /* 83C24 80083024 8FAB0024 */  lw         $t3, 0x24($sp)
    /* 83C28 80083028 3C01800D */  lui        $at, %hi(D_800CF940)
    /* 83C2C 8008302C AC2AF940 */  sw         $t2, %lo(D_800CF940)($at)
    /* 83C30 80083030 3C01800D */  lui        $at, %hi(D_800CF944)
    /* 83C34 80083034 AC2BF944 */  sw         $t3, %lo(D_800CF944)($at)
    /* 83C38 80083038 3C01800D */  lui        $at, %hi(D_800CF948)
    /* 83C3C 8008303C AC20F948 */  sw         $zero, %lo(D_800CF948)($at)
    /* 83C40 80083040 3C01800D */  lui        $at, %hi(D_800CF94C)
    /* 83C44 80083044 AC20F94C */  sw         $zero, %lo(D_800CF94C)($at)
    /* 83C48 80083048 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 83C4C 8008304C 3C01800D */  lui        $at, %hi(D_800CF950)
    /* 83C50 80083050 AC20F950 */  sw         $zero, %lo(D_800CF950)($at)
    /* 83C54 80083054 0C01FEAC */  jal        __osRestoreInt
    /* 83C58 80083058 8FA4001C */   lw        $a0, 0x1C($sp)
    /* 83C5C 8008305C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 83C60 80083060 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 83C64 80083064 03E00008 */  jr         $ra
    /* 83C68 80083068 00000000 */   nop
endlabel osCreateLog
    /* 83C6C 8008306C 00000000 */  nop
