.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel osSendMesg
    /* 7DDB0 8007D1B0 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 7DDB4 8007D1B4 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 7DDB8 8007D1B8 AFA40038 */  sw         $a0, 0x38($sp)
    /* 7DDBC 8007D1BC AFA5003C */  sw         $a1, 0x3C($sp)
    /* 7DDC0 8007D1C0 AFA60040 */  sw         $a2, 0x40($sp)
    /* 7DDC4 8007D1C4 AFB20020 */  sw         $s2, 0x20($sp)
    /* 7DDC8 8007D1C8 AFB1001C */  sw         $s1, 0x1C($sp)
    /* 7DDCC 8007D1CC 0C01FE90 */  jal        __osDisableInt
    /* 7DDD0 8007D1D0 AFB00018 */   sw        $s0, 0x18($sp)
    /* 7DDD4 8007D1D4 8FAE0038 */  lw         $t6, 0x38($sp)
    /* 7DDD8 8007D1D8 00408025 */  or         $s0, $v0, $zero
    /* 7DDDC 8007D1DC 8DCF0008 */  lw         $t7, 0x8($t6)
    /* 7DDE0 8007D1E0 8DD80010 */  lw         $t8, 0x10($t6)
    /* 7DDE4 8007D1E4 01F8082A */  slt        $at, $t7, $t8
    /* 7DDE8 8007D1E8 14200018 */  bnez       $at, .L8007D24C
    /* 7DDEC 8007D1EC 00000000 */   nop
  .L8007D1F0:
    /* 7DDF0 8007D1F0 8FB90040 */  lw         $t9, 0x40($sp)
    /* 7DDF4 8007D1F4 24010001 */  addiu      $at, $zero, 0x1
    /* 7DDF8 8007D1F8 1721000A */  bne        $t9, $at, .L8007D224
    /* 7DDFC 8007D1FC 00000000 */   nop
    /* 7DE00 8007D200 3C098009 */  lui        $t1, %hi(D_80097EE0)
    /* 7DE04 8007D204 8D297EE0 */  lw         $t1, %lo(D_80097EE0)($t1)
    /* 7DE08 8007D208 24080008 */  addiu      $t0, $zero, 0x8
    /* 7DE0C 8007D20C A5280010 */  sh         $t0, 0x10($t1)
    /* 7DE10 8007D210 8FA40038 */  lw         $a0, 0x38($sp)
    /* 7DE14 8007D214 0C0202C7 */  jal        __osEnqueueAndYield
    /* 7DE18 8007D218 24840004 */   addiu     $a0, $a0, 0x4
    /* 7DE1C 8007D21C 10000005 */  b          .L8007D234
    /* 7DE20 8007D220 00000000 */   nop
  .L8007D224:
    /* 7DE24 8007D224 0C01FEAC */  jal        __osRestoreInt
    /* 7DE28 8007D228 02002025 */   or        $a0, $s0, $zero
    /* 7DE2C 8007D22C 1000002D */  b          .L8007D2E4
    /* 7DE30 8007D230 2402FFFF */   addiu     $v0, $zero, -0x1
  .L8007D234:
    /* 7DE34 8007D234 8FAA0038 */  lw         $t2, 0x38($sp)
    /* 7DE38 8007D238 8D4B0008 */  lw         $t3, 0x8($t2)
    /* 7DE3C 8007D23C 8D4C0010 */  lw         $t4, 0x10($t2)
    /* 7DE40 8007D240 016C082A */  slt        $at, $t3, $t4
    /* 7DE44 8007D244 1020FFEA */  beqz       $at, .L8007D1F0
    /* 7DE48 8007D248 00000000 */   nop
  .L8007D24C:
    /* 7DE4C 8007D24C 8FAD0038 */  lw         $t5, 0x38($sp)
    /* 7DE50 8007D250 8FA8003C */  lw         $t0, 0x3C($sp)
    /* 7DE54 8007D254 8DAE000C */  lw         $t6, 0xC($t5)
    /* 7DE58 8007D258 8DAF0008 */  lw         $t7, 0x8($t5)
    /* 7DE5C 8007D25C 8DB90010 */  lw         $t9, 0x10($t5)
    /* 7DE60 8007D260 8DA90014 */  lw         $t1, 0x14($t5)
    /* 7DE64 8007D264 01CFC021 */  addu       $t8, $t6, $t7
    /* 7DE68 8007D268 0319001A */  div        $zero, $t8, $t9
    /* 7DE6C 8007D26C 00008810 */  mfhi       $s1
    /* 7DE70 8007D270 00115080 */  sll        $t2, $s1, 2
    /* 7DE74 8007D274 012A5821 */  addu       $t3, $t1, $t2
    /* 7DE78 8007D278 AD680000 */  sw         $t0, 0x0($t3)
    /* 7DE7C 8007D27C 8FAC0038 */  lw         $t4, 0x38($sp)
    /* 7DE80 8007D280 17200002 */  bnez       $t9, .L8007D28C
    /* 7DE84 8007D284 00000000 */   nop
    /* 7DE88 8007D288 0007000D */  break      7
  .L8007D28C:
    /* 7DE8C 8007D28C 2401FFFF */  addiu      $at, $zero, -0x1
    /* 7DE90 8007D290 17210004 */  bne        $t9, $at, .L8007D2A4
    /* 7DE94 8007D294 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 7DE98 8007D298 17010002 */  bne        $t8, $at, .L8007D2A4
    /* 7DE9C 8007D29C 00000000 */   nop
    /* 7DEA0 8007D2A0 0006000D */  break      6
  .L8007D2A4:
    /* 7DEA4 8007D2A4 8D8E0008 */  lw         $t6, 0x8($t4)
    /* 7DEA8 8007D2A8 25CF0001 */  addiu      $t7, $t6, 0x1
    /* 7DEAC 8007D2AC AD8F0008 */  sw         $t7, 0x8($t4)
    /* 7DEB0 8007D2B0 8FB80038 */  lw         $t8, 0x38($sp)
    /* 7DEB4 8007D2B4 8F190000 */  lw         $t9, 0x0($t8)
    /* 7DEB8 8007D2B8 8F2D0000 */  lw         $t5, 0x0($t9)
    /* 7DEBC 8007D2BC 11A00006 */  beqz       $t5, .L8007D2D8
    /* 7DEC0 8007D2C0 00000000 */   nop
    /* 7DEC4 8007D2C4 0C020319 */  jal        __osPopThread
    /* 7DEC8 8007D2C8 03002025 */   or        $a0, $t8, $zero
    /* 7DECC 8007D2CC 00409025 */  or         $s2, $v0, $zero
    /* 7DED0 8007D2D0 0C01F350 */  jal        osStartThread
    /* 7DED4 8007D2D4 02402025 */   or        $a0, $s2, $zero
  .L8007D2D8:
    /* 7DED8 8007D2D8 0C01FEAC */  jal        __osRestoreInt
    /* 7DEDC 8007D2DC 02002025 */   or        $a0, $s0, $zero
    /* 7DEE0 8007D2E0 00001025 */  or         $v0, $zero, $zero
  .L8007D2E4:
    /* 7DEE4 8007D2E4 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 7DEE8 8007D2E8 8FB00018 */  lw         $s0, 0x18($sp)
    /* 7DEEC 8007D2EC 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 7DEF0 8007D2F0 8FB20020 */  lw         $s2, 0x20($sp)
    /* 7DEF4 8007D2F4 03E00008 */  jr         $ra
    /* 7DEF8 8007D2F8 27BD0038 */   addiu     $sp, $sp, 0x38
endlabel osSendMesg
    /* 7DEFC 8007D2FC 00000000 */  nop
