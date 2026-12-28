.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel osStopThread
    /* 7E9C0 8007DDC0 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 7E9C4 8007DDC4 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 7E9C8 8007DDC8 AFA40038 */  sw         $a0, 0x38($sp)
    /* 7E9CC 8007DDCC AFB20020 */  sw         $s2, 0x20($sp)
    /* 7E9D0 8007DDD0 AFB1001C */  sw         $s1, 0x1C($sp)
    /* 7E9D4 8007DDD4 0C01FE90 */  jal        __osDisableInt
    /* 7E9D8 8007DDD8 AFB00018 */   sw        $s0, 0x18($sp)
    /* 7E9DC 8007DDDC 8FAE0038 */  lw         $t6, 0x38($sp)
    /* 7E9E0 8007DDE0 00408025 */  or         $s0, $v0, $zero
    /* 7E9E4 8007DDE4 15C00003 */  bnez       $t6, .L8007DDF4
    /* 7E9E8 8007DDE8 00000000 */   nop
    /* 7E9EC 8007DDEC 10000003 */  b          .L8007DDFC
    /* 7E9F0 8007DDF0 24110004 */   addiu     $s1, $zero, 0x4
  .L8007DDF4:
    /* 7E9F4 8007DDF4 8FAF0038 */  lw         $t7, 0x38($sp)
    /* 7E9F8 8007DDF8 95F10010 */  lhu        $s1, 0x10($t7)
  .L8007DDFC:
    /* 7E9FC 8007DDFC 02209025 */  or         $s2, $s1, $zero
    /* 7EA00 8007DE00 24010002 */  addiu      $at, $zero, 0x2
    /* 7EA04 8007DE04 1241000F */  beq        $s2, $at, .L8007DE44
    /* 7EA08 8007DE08 24010004 */   addiu     $at, $zero, 0x4
    /* 7EA0C 8007DE0C 12410005 */  beq        $s2, $at, .L8007DE24
    /* 7EA10 8007DE10 24010008 */   addiu     $at, $zero, 0x8
    /* 7EA14 8007DE14 1241000B */  beq        $s2, $at, .L8007DE44
    /* 7EA18 8007DE18 00000000 */   nop
    /* 7EA1C 8007DE1C 10000010 */  b          .L8007DE60
    /* 7EA20 8007DE20 00000000 */   nop
  .L8007DE24:
    /* 7EA24 8007DE24 3C198009 */  lui        $t9, %hi(D_80097EE0)
    /* 7EA28 8007DE28 8F397EE0 */  lw         $t9, %lo(D_80097EE0)($t9)
    /* 7EA2C 8007DE2C 24180001 */  addiu      $t8, $zero, 0x1
    /* 7EA30 8007DE30 00002025 */  or         $a0, $zero, $zero
    /* 7EA34 8007DE34 0C0202C7 */  jal        __osEnqueueAndYield
    /* 7EA38 8007DE38 A7380010 */   sh        $t8, 0x10($t9)
    /* 7EA3C 8007DE3C 10000008 */  b          .L8007DE60
    /* 7EA40 8007DE40 00000000 */   nop
  .L8007DE44:
    /* 7EA44 8007DE44 8FA90038 */  lw         $t1, 0x38($sp)
    /* 7EA48 8007DE48 24080001 */  addiu      $t0, $zero, 0x1
    /* 7EA4C 8007DE4C A5280010 */  sh         $t0, 0x10($t1)
    /* 7EA50 8007DE50 8FAA0038 */  lw         $t2, 0x38($sp)
    /* 7EA54 8007DE54 8D440008 */  lw         $a0, 0x8($t2)
    /* 7EA58 8007DE58 0C020014 */  jal        __osDequeueThread
    /* 7EA5C 8007DE5C 01402825 */   or        $a1, $t2, $zero
  .L8007DE60:
    /* 7EA60 8007DE60 0C01FEAC */  jal        __osRestoreInt
    /* 7EA64 8007DE64 02002025 */   or        $a0, $s0, $zero
    /* 7EA68 8007DE68 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 7EA6C 8007DE6C 8FB00018 */  lw         $s0, 0x18($sp)
    /* 7EA70 8007DE70 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 7EA74 8007DE74 8FB20020 */  lw         $s2, 0x20($sp)
    /* 7EA78 8007DE78 03E00008 */  jr         $ra
    /* 7EA7C 8007DE7C 27BD0038 */   addiu     $sp, $sp, 0x38
endlabel osStopThread

glabel osVirtualToPhysical
    /* 7EA80 8007DE80 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 7EA84 8007DE84 AFA40018 */  sw         $a0, 0x18($sp)
    /* 7EA88 8007DE88 8FAE0018 */  lw         $t6, 0x18($sp)
    /* 7EA8C 8007DE8C 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 7EA90 8007DE90 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7EA94 8007DE94 01C1082B */  sltu       $at, $t6, $at
    /* 7EA98 8007DE98 14200007 */  bnez       $at, .L8007DEB8
    /* 7EA9C 8007DE9C 3C01A000 */   lui       $at, (0xA0000000 >> 16)
    /* 7EAA0 8007DEA0 01C1082B */  sltu       $at, $t6, $at
    /* 7EAA4 8007DEA4 10200004 */  beqz       $at, .L8007DEB8
    /* 7EAA8 8007DEA8 3C011FFF */   lui       $at, (0x1FFFFFFF >> 16)
    /* 7EAAC 8007DEAC 3421FFFF */  ori        $at, $at, (0x1FFFFFFF & 0xFFFF)
    /* 7EAB0 8007DEB0 1000000E */  b          .L8007DEEC
    /* 7EAB4 8007DEB4 01C11024 */   and       $v0, $t6, $at
  .L8007DEB8:
    /* 7EAB8 8007DEB8 8FAF0018 */  lw         $t7, 0x18($sp)
    /* 7EABC 8007DEBC 3C01A000 */  lui        $at, (0xA0000000 >> 16)
    /* 7EAC0 8007DEC0 01E1082B */  sltu       $at, $t7, $at
    /* 7EAC4 8007DEC4 14200007 */  bnez       $at, .L8007DEE4
    /* 7EAC8 8007DEC8 3C01C000 */   lui       $at, (0xC0000000 >> 16)
    /* 7EACC 8007DECC 01E1082B */  sltu       $at, $t7, $at
    /* 7EAD0 8007DED0 10200004 */  beqz       $at, .L8007DEE4
    /* 7EAD4 8007DED4 3C011FFF */   lui       $at, (0x1FFFFFFF >> 16)
    /* 7EAD8 8007DED8 3421FFFF */  ori        $at, $at, (0x1FFFFFFF & 0xFFFF)
    /* 7EADC 8007DEDC 10000003 */  b          .L8007DEEC
    /* 7EAE0 8007DEE0 01E11024 */   and       $v0, $t7, $at
  .L8007DEE4:
    /* 7EAE4 8007DEE4 0C02062C */  jal        __osProbeTLB
    /* 7EAE8 8007DEE8 8FA40018 */   lw        $a0, 0x18($sp)
  .L8007DEEC:
    /* 7EAEC 8007DEEC 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7EAF0 8007DEF0 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 7EAF4 8007DEF4 03E00008 */  jr         $ra
    /* 7EAF8 8007DEF8 00000000 */   nop
endlabel osVirtualToPhysical
    /* 7EAFC 8007DEFC 00000000 */  nop
