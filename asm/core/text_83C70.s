.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel osDestroyThread
    /* 83C70 80083070 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 83C74 80083074 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 83C78 80083078 AFA40038 */  sw         $a0, 0x38($sp)
    /* 83C7C 8008307C AFB20020 */  sw         $s2, 0x20($sp)
    /* 83C80 80083080 AFB1001C */  sw         $s1, 0x1C($sp)
    /* 83C84 80083084 0C01FE90 */  jal        __osDisableInt
    /* 83C88 80083088 AFB00018 */   sw        $s0, 0x18($sp)
    /* 83C8C 8008308C 8FAE0038 */  lw         $t6, 0x38($sp)
    /* 83C90 80083090 00408025 */  or         $s0, $v0, $zero
    /* 83C94 80083094 15C00005 */  bnez       $t6, .L800830AC
    /* 83C98 80083098 00000000 */   nop
    /* 83C9C 8008309C 3C0F8009 */  lui        $t7, %hi(D_80097EE0)
    /* 83CA0 800830A0 8DEF7EE0 */  lw         $t7, %lo(D_80097EE0)($t7)
    /* 83CA4 800830A4 10000009 */  b          .L800830CC
    /* 83CA8 800830A8 AFAF0038 */   sw        $t7, 0x38($sp)
  .L800830AC:
    /* 83CAC 800830AC 8FB80038 */  lw         $t8, 0x38($sp)
    /* 83CB0 800830B0 24010001 */  addiu      $at, $zero, 0x1
    /* 83CB4 800830B4 97190010 */  lhu        $t9, 0x10($t8)
    /* 83CB8 800830B8 13210004 */  beq        $t9, $at, .L800830CC
    /* 83CBC 800830BC 00000000 */   nop
    /* 83CC0 800830C0 8F040008 */  lw         $a0, 0x8($t8)
    /* 83CC4 800830C4 0C020014 */  jal        __osDequeueThread
    /* 83CC8 800830C8 03002825 */   or        $a1, $t8, $zero
  .L800830CC:
    /* 83CCC 800830CC 3C088009 */  lui        $t0, %hi(__osActiveQueue)
    /* 83CD0 800830D0 8D087EDC */  lw         $t0, %lo(__osActiveQueue)($t0)
    /* 83CD4 800830D4 8FA90038 */  lw         $t1, 0x38($sp)
    /* 83CD8 800830D8 15090005 */  bne        $t0, $t1, .L800830F0
    /* 83CDC 800830DC 00000000 */   nop
    /* 83CE0 800830E0 8D0A000C */  lw         $t2, 0xC($t0)
    /* 83CE4 800830E4 3C018009 */  lui        $at, %hi(__osActiveQueue)
    /* 83CE8 800830E8 10000013 */  b          .L80083138
    /* 83CEC 800830EC AC2A7EDC */   sw        $t2, %lo(__osActiveQueue)($at)
  .L800830F0:
    /* 83CF0 800830F0 3C118009 */  lui        $s1, %hi(__osActiveQueue)
    /* 83CF4 800830F4 8E317EDC */  lw         $s1, %lo(__osActiveQueue)($s1)
    /* 83CF8 800830F8 2401FFFF */  addiu      $at, $zero, -0x1
    /* 83CFC 800830FC 8E2B0004 */  lw         $t3, 0x4($s1)
    /* 83D00 80083100 1161000D */  beq        $t3, $at, .L80083138
    /* 83D04 80083104 00000000 */   nop
  .L80083108:
    /* 83D08 80083108 8E32000C */  lw         $s2, 0xC($s1)
    /* 83D0C 8008310C 8FAC0038 */  lw         $t4, 0x38($sp)
    /* 83D10 80083110 164C0004 */  bne        $s2, $t4, .L80083124
    /* 83D14 80083114 00000000 */   nop
    /* 83D18 80083118 8D8D000C */  lw         $t5, 0xC($t4)
    /* 83D1C 8008311C 10000006 */  b          .L80083138
    /* 83D20 80083120 AE2D000C */   sw        $t5, 0xC($s1)
  .L80083124:
    /* 83D24 80083124 02408825 */  or         $s1, $s2, $zero
    /* 83D28 80083128 8E2E0004 */  lw         $t6, 0x4($s1)
    /* 83D2C 8008312C 2401FFFF */  addiu      $at, $zero, -0x1
    /* 83D30 80083130 15C1FFF5 */  bne        $t6, $at, .L80083108
    /* 83D34 80083134 00000000 */   nop
  .L80083138:
    /* 83D38 80083138 3C198009 */  lui        $t9, %hi(D_80097EE0)
    /* 83D3C 8008313C 8F397EE0 */  lw         $t9, %lo(D_80097EE0)($t9)
    /* 83D40 80083140 8FAF0038 */  lw         $t7, 0x38($sp)
    /* 83D44 80083144 15F90003 */  bne        $t7, $t9, .L80083154
    /* 83D48 80083148 00000000 */   nop
    /* 83D4C 8008314C 0C02031D */  jal        __osDispatchThread
    /* 83D50 80083150 00000000 */   nop
  .L80083154:
    /* 83D54 80083154 0C01FEAC */  jal        __osRestoreInt
    /* 83D58 80083158 02002025 */   or        $a0, $s0, $zero
    /* 83D5C 8008315C 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 83D60 80083160 8FB00018 */  lw         $s0, 0x18($sp)
    /* 83D64 80083164 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 83D68 80083168 8FB20020 */  lw         $s2, 0x20($sp)
    /* 83D6C 8008316C 03E00008 */  jr         $ra
    /* 83D70 80083170 27BD0038 */   addiu     $sp, $sp, 0x38
endlabel osDestroyThread
    /* 83D74 80083174 00000000 */  nop
    /* 83D78 80083178 00000000 */  nop
    /* 83D7C 8008317C 00000000 */  nop
