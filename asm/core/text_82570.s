.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel __osAiDeviceBusy
    /* 82570 80081970 3C0EA450 */  lui        $t6, %hi(AI_STATUS_REG)
    /* 82574 80081974 8DC4000C */  lw         $a0, %lo(AI_STATUS_REG)($t6)
    /* 82578 80081978 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 8257C 8008197C 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 82580 80081980 00817824 */  and        $t7, $a0, $at
    /* 82584 80081984 11E00003 */  beqz       $t7, .L80081994
    /* 82588 80081988 00000000 */   nop
    /* 8258C 8008198C 10000002 */  b          .L80081998
    /* 82590 80081990 24020001 */   addiu     $v0, $zero, 0x1
  .L80081994:
    /* 82594 80081994 00001025 */  or         $v0, $zero, $zero
  .L80081998:
    /* 82598 80081998 03E00008 */  jr         $ra
    /* 8259C 8008199C 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel __osAiDeviceBusy

glabel osJamMesg
    /* 825A0 800819A0 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 825A4 800819A4 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 825A8 800819A8 AFA40028 */  sw         $a0, 0x28($sp)
    /* 825AC 800819AC AFA5002C */  sw         $a1, 0x2C($sp)
    /* 825B0 800819B0 AFA60030 */  sw         $a2, 0x30($sp)
    /* 825B4 800819B4 AFB10018 */  sw         $s1, 0x18($sp)
    /* 825B8 800819B8 0C01FE90 */  jal        __osDisableInt
    /* 825BC 800819BC AFB00014 */   sw        $s0, 0x14($sp)
    /* 825C0 800819C0 8FAE0028 */  lw         $t6, 0x28($sp)
    /* 825C4 800819C4 00408025 */  or         $s0, $v0, $zero
    /* 825C8 800819C8 8DCF0008 */  lw         $t7, 0x8($t6)
    /* 825CC 800819CC 8DD80010 */  lw         $t8, 0x10($t6)
    /* 825D0 800819D0 01F8082A */  slt        $at, $t7, $t8
    /* 825D4 800819D4 14200018 */  bnez       $at, .L80081A38
    /* 825D8 800819D8 00000000 */   nop
  .L800819DC:
    /* 825DC 800819DC 8FB90030 */  lw         $t9, 0x30($sp)
    /* 825E0 800819E0 24010001 */  addiu      $at, $zero, 0x1
    /* 825E4 800819E4 1721000A */  bne        $t9, $at, .L80081A10
    /* 825E8 800819E8 00000000 */   nop
    /* 825EC 800819EC 3C098009 */  lui        $t1, %hi(D_80097EE0)
    /* 825F0 800819F0 8D297EE0 */  lw         $t1, %lo(D_80097EE0)($t1)
    /* 825F4 800819F4 24080008 */  addiu      $t0, $zero, 0x8
    /* 825F8 800819F8 A5280010 */  sh         $t0, 0x10($t1)
    /* 825FC 800819FC 8FA40028 */  lw         $a0, 0x28($sp)
    /* 82600 80081A00 0C0202C7 */  jal        __osEnqueueAndYield
    /* 82604 80081A04 24840004 */   addiu     $a0, $a0, 0x4
    /* 82608 80081A08 10000005 */  b          .L80081A20
    /* 8260C 80081A0C 00000000 */   nop
  .L80081A10:
    /* 82610 80081A10 0C01FEAC */  jal        __osRestoreInt
    /* 82614 80081A14 02002025 */   or        $a0, $s0, $zero
    /* 82618 80081A18 10000030 */  b          .L80081ADC
    /* 8261C 80081A1C 2402FFFF */   addiu     $v0, $zero, -0x1
  .L80081A20:
    /* 82620 80081A20 8FAA0028 */  lw         $t2, 0x28($sp)
    /* 82624 80081A24 8D4B0008 */  lw         $t3, 0x8($t2)
    /* 82628 80081A28 8D4C0010 */  lw         $t4, 0x10($t2)
    /* 8262C 80081A2C 016C082A */  slt        $at, $t3, $t4
    /* 82630 80081A30 1020FFEA */  beqz       $at, .L800819DC
    /* 82634 80081A34 00000000 */   nop
  .L80081A38:
    /* 82638 80081A38 8FAD0028 */  lw         $t5, 0x28($sp)
    /* 8263C 80081A3C 8DAE000C */  lw         $t6, 0xC($t5)
    /* 82640 80081A40 8DAF0010 */  lw         $t7, 0x10($t5)
    /* 82644 80081A44 01CFC021 */  addu       $t8, $t6, $t7
    /* 82648 80081A48 2719FFFF */  addiu      $t9, $t8, -0x1
    /* 8264C 80081A4C 032F001A */  div        $zero, $t9, $t7
    /* 82650 80081A50 00004010 */  mfhi       $t0
    /* 82654 80081A54 ADA8000C */  sw         $t0, 0xC($t5)
    /* 82658 80081A58 8FAA0028 */  lw         $t2, 0x28($sp)
    /* 8265C 80081A5C 8FA9002C */  lw         $t1, 0x2C($sp)
    /* 82660 80081A60 15E00002 */  bnez       $t7, .L80081A6C
    /* 82664 80081A64 00000000 */   nop
    /* 82668 80081A68 0007000D */  break      7
  .L80081A6C:
    /* 8266C 80081A6C 2401FFFF */  addiu      $at, $zero, -0x1
    /* 82670 80081A70 15E10004 */  bne        $t7, $at, .L80081A84
    /* 82674 80081A74 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 82678 80081A78 17210002 */  bne        $t9, $at, .L80081A84
    /* 8267C 80081A7C 00000000 */   nop
    /* 82680 80081A80 0006000D */  break      6
  .L80081A84:
    /* 82684 80081A84 8D4C000C */  lw         $t4, 0xC($t2)
    /* 82688 80081A88 8D4B0014 */  lw         $t3, 0x14($t2)
    /* 8268C 80081A8C 000C7080 */  sll        $t6, $t4, 2
    /* 82690 80081A90 016EC021 */  addu       $t8, $t3, $t6
    /* 82694 80081A94 AF090000 */  sw         $t1, 0x0($t8)
    /* 82698 80081A98 8FB90028 */  lw         $t9, 0x28($sp)
    /* 8269C 80081A9C 8F2F0008 */  lw         $t7, 0x8($t9)
    /* 826A0 80081AA0 25E80001 */  addiu      $t0, $t7, 0x1
    /* 826A4 80081AA4 AF280008 */  sw         $t0, 0x8($t9)
    /* 826A8 80081AA8 8FAD0028 */  lw         $t5, 0x28($sp)
    /* 826AC 80081AAC 8DAA0000 */  lw         $t2, 0x0($t5)
    /* 826B0 80081AB0 8D4C0000 */  lw         $t4, 0x0($t2)
    /* 826B4 80081AB4 11800006 */  beqz       $t4, .L80081AD0
    /* 826B8 80081AB8 00000000 */   nop
    /* 826BC 80081ABC 0C020319 */  jal        __osPopThread
    /* 826C0 80081AC0 01A02025 */   or        $a0, $t5, $zero
    /* 826C4 80081AC4 00408825 */  or         $s1, $v0, $zero
    /* 826C8 80081AC8 0C01F350 */  jal        osStartThread
    /* 826CC 80081ACC 02202025 */   or        $a0, $s1, $zero
  .L80081AD0:
    /* 826D0 80081AD0 0C01FEAC */  jal        __osRestoreInt
    /* 826D4 80081AD4 02002025 */   or        $a0, $s0, $zero
    /* 826D8 80081AD8 00001025 */  or         $v0, $zero, $zero
  .L80081ADC:
    /* 826DC 80081ADC 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 826E0 80081AE0 8FB00014 */  lw         $s0, 0x14($sp)
    /* 826E4 80081AE4 8FB10018 */  lw         $s1, 0x18($sp)
    /* 826E8 80081AE8 03E00008 */  jr         $ra
    /* 826EC 80081AEC 27BD0028 */   addiu     $sp, $sp, 0x28
endlabel osJamMesg

glabel osPiGetCmdQueue
    /* 826F0 80081AF0 3C0E8009 */  lui        $t6, %hi(D_80096CA0)
    /* 826F4 80081AF4 8DCE6CA0 */  lw         $t6, %lo(D_80096CA0)($t6)
    /* 826F8 80081AF8 15C00003 */  bnez       $t6, .L80081B08
    /* 826FC 80081AFC 00000000 */   nop
    /* 82700 80081B00 03E00008 */  jr         $ra
    /* 82704 80081B04 00001025 */   or        $v0, $zero, $zero
  .L80081B08:
    /* 82708 80081B08 3C028009 */  lui        $v0, %hi(D_80096CA8)
    /* 8270C 80081B0C 8C426CA8 */  lw         $v0, %lo(D_80096CA8)($v0)
    /* 82710 80081B10 03E00008 */  jr         $ra
    /* 82714 80081B14 00000000 */   nop
endlabel osPiGetCmdQueue
    /* 82718 80081B18 00000000 */  nop
    /* 8271C 80081B1C 00000000 */  nop
