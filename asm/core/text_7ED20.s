.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* libultra: switches the Rumble Pak motor on or off. */
glabel __osMotorAccess
    /* 7ED20 8007E120 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 7ED24 8007E124 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 7ED28 8007E128 AFB00018 */  sw         $s0, 0x18($sp)
    /* 7ED2C 8007E12C 8C8E0008 */  lw         $t6, 0x8($a0)
    /* 7ED30 8007E130 8C990000 */  lw         $t9, 0x0($a0)
    /* 7ED34 8007E134 3C18800D */  lui        $t8, %hi(D_800CD4A0)
    /* 7ED38 8007E138 2718D4A0 */  addiu      $t8, $t8, %lo(D_800CD4A0)
    /* 7ED3C 8007E13C 000E7980 */  sll        $t7, $t6, 6
    /* 7ED40 8007E140 33290008 */  andi       $t1, $t9, 0x8
    /* 7ED44 8007E144 00808025 */  or         $s0, $a0, $zero
    /* 7ED48 8007E148 00A03825 */  or         $a3, $a1, $zero
    /* 7ED4C 8007E14C 15200003 */  bnez       $t1, .L8007E15C
    /* 7ED50 8007E150 01F84021 */   addu      $t0, $t7, $t8
    /* 7ED54 8007E154 10000047 */  b          .L8007E274
    /* 7ED58 8007E158 24020005 */   addiu     $v0, $zero, 0x5
  .L8007E15C:
    /* 7ED5C 8007E15C AFA70034 */  sw         $a3, 0x34($sp)
    /* 7ED60 8007E160 0C01F6A8 */  jal        __osSiGetAccess
    /* 7ED64 8007E164 AFA80024 */   sw        $t0, 0x24($sp)
    /* 7ED68 8007E168 8E0B0008 */  lw         $t3, 0x8($s0)
    /* 7ED6C 8007E16C 3C06800D */  lui        $a2, %hi(D_800CD4A0)
    /* 7ED70 8007E170 24C6D4A0 */  addiu      $a2, $a2, %lo(D_800CD4A0)
    /* 7ED74 8007E174 000B6180 */  sll        $t4, $t3, 6
    /* 7ED78 8007E178 00CC6821 */  addu       $t5, $a2, $t4
    /* 7ED7C 8007E17C 240A0001 */  addiu      $t2, $zero, 0x1
    /* 7ED80 8007E180 ADAA003C */  sw         $t2, 0x3C($t5)
    /* 7ED84 8007E184 8FA80024 */  lw         $t0, 0x24($sp)
    /* 7ED88 8007E188 8E0E0008 */  lw         $t6, 0x8($s0)
    /* 7ED8C 8007E18C 8FA70034 */  lw         $a3, 0x34($sp)
    /* 7ED90 8007E190 00001825 */  or         $v1, $zero, $zero
    /* 7ED94 8007E194 010E4021 */  addu       $t0, $t0, $t6
    /* 7ED98 8007E198 01001025 */  or         $v0, $t0, $zero
    /* 7ED9C 8007E19C 24040020 */  addiu      $a0, $zero, 0x20
  .L8007E1A0:
    /* 7EDA0 8007E1A0 24630004 */  addiu      $v1, $v1, 0x4
    /* 7EDA4 8007E1A4 A0470007 */  sb         $a3, 0x7($v0)
    /* 7EDA8 8007E1A8 A0470008 */  sb         $a3, 0x8($v0)
    /* 7EDAC 8007E1AC A0470009 */  sb         $a3, 0x9($v0)
    /* 7EDB0 8007E1B0 24420004 */  addiu      $v0, $v0, 0x4
    /* 7EDB4 8007E1B4 1464FFFA */  bne        $v1, $a0, .L8007E1A0
    /* 7EDB8 8007E1B8 A0470002 */   sb        $a3, 0x2($v0)
    /* 7EDBC 8007E1BC 240F00FE */  addiu      $t7, $zero, 0xFE
    /* 7EDC0 8007E1C0 3C01800D */  lui        $at, %hi(D_800CD430)
    /* 7EDC4 8007E1C4 A02FD430 */  sb         $t7, %lo(D_800CD430)($at)
    /* 7EDC8 8007E1C8 8E180008 */  lw         $t8, 0x8($s0)
    /* 7EDCC 8007E1CC AFA80024 */  sw         $t0, 0x24($sp)
    /* 7EDD0 8007E1D0 AFA70034 */  sw         $a3, 0x34($sp)
    /* 7EDD4 8007E1D4 0018C980 */  sll        $t9, $t8, 6
    /* 7EDD8 8007E1D8 00D92821 */  addu       $a1, $a2, $t9
    /* 7EDDC 8007E1DC 0C01F6C4 */  jal        __osSiRawStartDma
    /* 7EDE0 8007E1E0 24040001 */   addiu     $a0, $zero, 0x1
    /* 7EDE4 8007E1E4 8E040004 */  lw         $a0, 0x4($s0)
    /* 7EDE8 8007E1E8 00002825 */  or         $a1, $zero, $zero
    /* 7EDEC 8007E1EC 0C01F4C0 */  jal        osRecvMesg
    /* 7EDF0 8007E1F0 24060001 */   addiu     $a2, $zero, 0x1
    /* 7EDF4 8007E1F4 8E090008 */  lw         $t1, 0x8($s0)
    /* 7EDF8 8007E1F8 3C0C800D */  lui        $t4, %hi(D_800CD4A0)
    /* 7EDFC 8007E1FC 258CD4A0 */  addiu      $t4, $t4, %lo(D_800CD4A0)
    /* 7EE00 8007E200 00095980 */  sll        $t3, $t1, 6
    /* 7EE04 8007E204 016C2821 */  addu       $a1, $t3, $t4
    /* 7EE08 8007E208 0C01F6C4 */  jal        __osSiRawStartDma
    /* 7EE0C 8007E20C 00002025 */   or        $a0, $zero, $zero
    /* 7EE10 8007E210 8E040004 */  lw         $a0, 0x4($s0)
    /* 7EE14 8007E214 00002825 */  or         $a1, $zero, $zero
    /* 7EE18 8007E218 0C01F4C0 */  jal        osRecvMesg
    /* 7EE1C 8007E21C 24060001 */   addiu     $a2, $zero, 0x1
    /* 7EE20 8007E220 8FA80024 */  lw         $t0, 0x24($sp)
    /* 7EE24 8007E224 8FA70034 */  lw         $a3, 0x34($sp)
    /* 7EE28 8007E228 91100002 */  lbu        $s0, 0x2($t0)
    /* 7EE2C 8007E22C 320A00C0 */  andi       $t2, $s0, 0xC0
    /* 7EE30 8007E230 1540000D */  bnez       $t2, .L8007E268
    /* 7EE34 8007E234 01408025 */   or        $s0, $t2, $zero
    /* 7EE38 8007E238 54E00007 */  bnel       $a3, $zero, .L8007E258
    /* 7EE3C 8007E23C 910E0026 */   lbu       $t6, 0x26($t0)
    /* 7EE40 8007E240 910D0026 */  lbu        $t5, 0x26($t0)
    /* 7EE44 8007E244 11A00008 */  beqz       $t5, .L8007E268
    /* 7EE48 8007E248 00000000 */   nop
    /* 7EE4C 8007E24C 10000006 */  b          .L8007E268
    /* 7EE50 8007E250 24100004 */   addiu     $s0, $zero, 0x4
    /* 7EE54 8007E254 910E0026 */  lbu        $t6, 0x26($t0)
  .L8007E258:
    /* 7EE58 8007E258 240100EB */  addiu      $at, $zero, 0xEB
    /* 7EE5C 8007E25C 11C10002 */  beq        $t6, $at, .L8007E268
    /* 7EE60 8007E260 00000000 */   nop
    /* 7EE64 8007E264 24100004 */  addiu      $s0, $zero, 0x4
  .L8007E268:
    /* 7EE68 8007E268 0C01F6B9 */  jal        __osSiRelAccess
    /* 7EE6C 8007E26C 00000000 */   nop
    /* 7EE70 8007E270 02001025 */  or         $v0, $s0, $zero
  .L8007E274:
    /* 7EE74 8007E274 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 7EE78 8007E278 8FB00018 */  lw         $s0, 0x18($sp)
    /* 7EE7C 8007E27C 27BD0030 */  addiu      $sp, $sp, 0x30
    /* 7EE80 8007E280 03E00008 */  jr         $ra
    /* 7EE84 8007E284 00000000 */   nop
endlabel __osMotorAccess

/* libultra: prepares the controller command for the Rumble Pak. */
glabel _MakeMotorData
    /* 7EE88 8007E288 27BDFFB0 */  addiu      $sp, $sp, -0x50
    /* 7EE8C 8007E28C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7EE90 8007E290 00803025 */  or         $a2, $a0, $zero
    /* 7EE94 8007E294 240E00FF */  addiu      $t6, $zero, 0xFF
    /* 7EE98 8007E298 240F0023 */  addiu      $t7, $zero, 0x23
    /* 7EE9C 8007E29C 24180001 */  addiu      $t8, $zero, 0x1
    /* 7EEA0 8007E2A0 24190003 */  addiu      $t9, $zero, 0x3
    /* 7EEA4 8007E2A4 240800C0 */  addiu      $t0, $zero, 0xC0
    /* 7EEA8 8007E2A8 A3AE0024 */  sb         $t6, 0x24($sp)
    /* 7EEAC 8007E2AC A3AF0025 */  sb         $t7, 0x25($sp)
    /* 7EEB0 8007E2B0 A3B80026 */  sb         $t8, 0x26($sp)
    /* 7EEB4 8007E2B4 A3B90027 */  sb         $t9, 0x27($sp)
    /* 7EEB8 8007E2B8 A3A80028 */  sb         $t0, 0x28($sp)
    /* 7EEBC 8007E2BC AFA60050 */  sw         $a2, 0x50($sp)
    /* 7EEC0 8007E2C0 24040600 */  addiu      $a0, $zero, 0x600
    /* 7EEC4 8007E2C4 0C0206C8 */  jal        __osContAddressCrc
    /* 7EEC8 8007E2C8 AFA5004C */   sw        $a1, 0x4C($sp)
    /* 7EECC 8007E2CC 8FA60050 */  lw         $a2, 0x50($sp)
    /* 7EED0 8007E2D0 3449C000 */  ori        $t1, $v0, 0xC000
    /* 7EED4 8007E2D4 A3A90029 */  sb         $t1, 0x29($sp)
    /* 7EED8 8007E2D8 10C00012 */  beqz       $a2, .L8007E324
    /* 7EEDC 8007E2DC 8FA3004C */   lw        $v1, 0x4C($sp)
    /* 7EEE0 8007E2E0 18C00010 */  blez       $a2, .L8007E324
    /* 7EEE4 8007E2E4 00001025 */   or        $v0, $zero, $zero
    /* 7EEE8 8007E2E8 30C50003 */  andi       $a1, $a2, 0x3
    /* 7EEEC 8007E2EC 10A00006 */  beqz       $a1, .L8007E308
    /* 7EEF0 8007E2F0 00A02025 */   or        $a0, $a1, $zero
  .L8007E2F4:
    /* 7EEF4 8007E2F4 24420001 */  addiu      $v0, $v0, 0x1
    /* 7EEF8 8007E2F8 A0600000 */  sb         $zero, 0x0($v1)
    /* 7EEFC 8007E2FC 1482FFFD */  bne        $a0, $v0, .L8007E2F4
    /* 7EF00 8007E300 24630001 */   addiu     $v1, $v1, 0x1
    /* 7EF04 8007E304 10460007 */  beq        $v0, $a2, .L8007E324
  .L8007E308:
    /* 7EF08 8007E308 24420004 */   addiu     $v0, $v0, 0x4
    /* 7EF0C 8007E30C A0600001 */  sb         $zero, 0x1($v1)
    /* 7EF10 8007E310 A0600002 */  sb         $zero, 0x2($v1)
    /* 7EF14 8007E314 A0600003 */  sb         $zero, 0x3($v1)
    /* 7EF18 8007E318 24630004 */  addiu      $v1, $v1, 0x4
    /* 7EF1C 8007E31C 1446FFFA */  bne        $v0, $a2, .L8007E308
    /* 7EF20 8007E320 A060FFFC */   sb        $zero, -0x4($v1)
  .L8007E324:
    /* 7EF24 8007E324 27AA0024 */  addiu      $t2, $sp, 0x24
    /* 7EF28 8007E328 254C0024 */  addiu      $t4, $t2, 0x24
    /* 7EF2C 8007E32C 00606825 */  or         $t5, $v1, $zero
  .L8007E330:
    /* 7EF30 8007E330 8D410000 */  lw         $at, 0x0($t2)
    /* 7EF34 8007E334 254A000C */  addiu      $t2, $t2, 0xC
    /* 7EF38 8007E338 25AD000C */  addiu      $t5, $t5, 0xC
    /* 7EF3C 8007E33C A9A1FFF4 */  swl        $at, -0xC($t5)
    /* 7EF40 8007E340 B9A1FFF7 */  swr        $at, -0x9($t5)
    /* 7EF44 8007E344 8D41FFF8 */  lw         $at, -0x8($t2)
    /* 7EF48 8007E348 A9A1FFF8 */  swl        $at, -0x8($t5)
    /* 7EF4C 8007E34C B9A1FFFB */  swr        $at, -0x5($t5)
    /* 7EF50 8007E350 8D41FFFC */  lw         $at, -0x4($t2)
    /* 7EF54 8007E354 A9A1FFFC */  swl        $at, -0x4($t5)
    /* 7EF58 8007E358 154CFFF5 */  bne        $t2, $t4, .L8007E330
    /* 7EF5C 8007E35C B9A1FFFF */   swr       $at, -0x1($t5)
    /* 7EF60 8007E360 91410000 */  lbu        $at, 0x0($t2)
    /* 7EF64 8007E364 240E00FE */  addiu      $t6, $zero, 0xFE
    /* 7EF68 8007E368 24630027 */  addiu      $v1, $v1, 0x27
    /* 7EF6C 8007E36C A1A10000 */  sb         $at, 0x0($t5)
    /* 7EF70 8007E370 914C0001 */  lbu        $t4, 0x1($t2)
    /* 7EF74 8007E374 A1AC0001 */  sb         $t4, 0x1($t5)
    /* 7EF78 8007E378 91410002 */  lbu        $at, 0x2($t2)
    /* 7EF7C 8007E37C A1A10002 */  sb         $at, 0x2($t5)
    /* 7EF80 8007E380 A06E0000 */  sb         $t6, 0x0($v1)
    /* 7EF84 8007E384 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7EF88 8007E388 27BD0050 */  addiu      $sp, $sp, 0x50
    /* 7EF8C 8007E38C 03E00008 */  jr         $ra
    /* 7EF90 8007E390 00000000 */   nop
endlabel _MakeMotorData

glabel osMotorInit
    /* 7EF94 8007E394 27BDFFB8 */  addiu      $sp, $sp, -0x48
    /* 7EF98 8007E398 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 7EF9C 8007E39C AFB00018 */  sw         $s0, 0x18($sp)
    /* 7EFA0 8007E3A0 AFA40048 */  sw         $a0, 0x48($sp)
    /* 7EFA4 8007E3A4 AFA60050 */  sw         $a2, 0x50($sp)
    /* 7EFA8 8007E3A8 ACA40004 */  sw         $a0, 0x4($a1)
    /* 7EFAC 8007E3AC 8FAF0050 */  lw         $t7, 0x50($sp)
    /* 7EFB0 8007E3B0 241800FF */  addiu      $t8, $zero, 0xFF
    /* 7EFB4 8007E3B4 00A08025 */  or         $s0, $a1, $zero
    /* 7EFB8 8007E3B8 A0B80065 */  sb         $t8, 0x65($a1)
    /* 7EFBC 8007E3BC ACA00000 */  sw         $zero, 0x0($a1)
    /* 7EFC0 8007E3C0 00A02025 */  or         $a0, $a1, $zero
    /* 7EFC4 8007E3C4 ACAF0008 */  sw         $t7, 0x8($a1)
    /* 7EFC8 8007E3C8 0C020724 */  jal        __osPfsSelectBank
    /* 7EFCC 8007E3CC 240500FE */   addiu     $a1, $zero, 0xFE
    /* 7EFD0 8007E3D0 24010002 */  addiu      $at, $zero, 0x2
    /* 7EFD4 8007E3D4 14410005 */  bne        $v0, $at, .L8007E3EC
    /* 7EFD8 8007E3D8 00401825 */   or        $v1, $v0, $zero
    /* 7EFDC 8007E3DC 02002025 */  or         $a0, $s0, $zero
    /* 7EFE0 8007E3E0 0C020724 */  jal        __osPfsSelectBank
    /* 7EFE4 8007E3E4 24050080 */   addiu     $a1, $zero, 0x80
    /* 7EFE8 8007E3E8 00401825 */  or         $v1, $v0, $zero
  .L8007E3EC:
    /* 7EFEC 8007E3EC 10400003 */  beqz       $v0, .L8007E3FC
    /* 7EFF0 8007E3F0 8FA40048 */   lw        $a0, 0x48($sp)
    /* 7EFF4 8007E3F4 10000039 */  b          .L8007E4DC
    /* 7EFF8 8007E3F8 00601025 */   or        $v0, $v1, $zero
  .L8007E3FC:
    /* 7EFFC 8007E3FC 8FA50050 */  lw         $a1, 0x50($sp)
    /* 7F000 8007E400 24060400 */  addiu      $a2, $zero, 0x400
    /* 7F004 8007E404 0C020744 */  jal        __osContRamRead
    /* 7F008 8007E408 27A70024 */   addiu     $a3, $sp, 0x24
    /* 7F00C 8007E40C 24010002 */  addiu      $at, $zero, 0x2
    /* 7F010 8007E410 14410002 */  bne        $v0, $at, .L8007E41C
    /* 7F014 8007E414 00401825 */   or        $v1, $v0, $zero
    /* 7F018 8007E418 24030004 */  addiu      $v1, $zero, 0x4
  .L8007E41C:
    /* 7F01C 8007E41C 10600003 */  beqz       $v1, .L8007E42C
    /* 7F020 8007E420 93B90043 */   lbu       $t9, 0x43($sp)
    /* 7F024 8007E424 1000002D */  b          .L8007E4DC
    /* 7F028 8007E428 00601025 */   or        $v0, $v1, $zero
  .L8007E42C:
    /* 7F02C 8007E42C 240100FE */  addiu      $at, $zero, 0xFE
    /* 7F030 8007E430 17210003 */  bne        $t9, $at, .L8007E440
    /* 7F034 8007E434 02002025 */   or        $a0, $s0, $zero
    /* 7F038 8007E438 10000028 */  b          .L8007E4DC
    /* 7F03C 8007E43C 2402000B */   addiu     $v0, $zero, 0xB
  .L8007E440:
    /* 7F040 8007E440 0C020724 */  jal        __osPfsSelectBank
    /* 7F044 8007E444 24050080 */   addiu     $a1, $zero, 0x80
    /* 7F048 8007E448 24010002 */  addiu      $at, $zero, 0x2
    /* 7F04C 8007E44C 14410002 */  bne        $v0, $at, .L8007E458
    /* 7F050 8007E450 00401825 */   or        $v1, $v0, $zero
    /* 7F054 8007E454 24030004 */  addiu      $v1, $zero, 0x4
  .L8007E458:
    /* 7F058 8007E458 10600003 */  beqz       $v1, .L8007E468
    /* 7F05C 8007E45C 8FA40048 */   lw        $a0, 0x48($sp)
    /* 7F060 8007E460 1000001E */  b          .L8007E4DC
    /* 7F064 8007E464 00601025 */   or        $v0, $v1, $zero
  .L8007E468:
    /* 7F068 8007E468 8FA50050 */  lw         $a1, 0x50($sp)
    /* 7F06C 8007E46C 24060400 */  addiu      $a2, $zero, 0x400
    /* 7F070 8007E470 0C020744 */  jal        __osContRamRead
    /* 7F074 8007E474 27A70024 */   addiu     $a3, $sp, 0x24
    /* 7F078 8007E478 24010002 */  addiu      $at, $zero, 0x2
    /* 7F07C 8007E47C 14410002 */  bne        $v0, $at, .L8007E488
    /* 7F080 8007E480 00401825 */   or        $v1, $v0, $zero
    /* 7F084 8007E484 24030004 */  addiu      $v1, $zero, 0x4
  .L8007E488:
    /* 7F088 8007E488 10600003 */  beqz       $v1, .L8007E498
    /* 7F08C 8007E48C 93A80043 */   lbu       $t0, 0x43($sp)
    /* 7F090 8007E490 10000012 */  b          .L8007E4DC
    /* 7F094 8007E494 00601025 */   or        $v0, $v1, $zero
  .L8007E498:
    /* 7F098 8007E498 24010080 */  addiu      $at, $zero, 0x80
    /* 7F09C 8007E49C 51010004 */  beql       $t0, $at, .L8007E4B0
    /* 7F0A0 8007E4A0 8E090000 */   lw        $t1, 0x0($s0)
    /* 7F0A4 8007E4A4 1000000D */  b          .L8007E4DC
    /* 7F0A8 8007E4A8 2402000B */   addiu     $v0, $zero, 0xB
    /* 7F0AC 8007E4AC 8E090000 */  lw         $t1, 0x0($s0)
  .L8007E4B0:
    /* 7F0B0 8007E4B0 8FA40050 */  lw         $a0, 0x50($sp)
    /* 7F0B4 8007E4B4 3C0D800D */  lui        $t5, %hi(D_800CD4A0)
    /* 7F0B8 8007E4B8 312A0008 */  andi       $t2, $t1, 0x8
    /* 7F0BC 8007E4BC 15400004 */  bnez       $t2, .L8007E4D0
    /* 7F0C0 8007E4C0 00046180 */   sll       $t4, $a0, 6
    /* 7F0C4 8007E4C4 25ADD4A0 */  addiu      $t5, $t5, %lo(D_800CD4A0)
    /* 7F0C8 8007E4C8 0C01F8A2 */  jal        _MakeMotorData
    /* 7F0CC 8007E4CC 018D2821 */   addu      $a1, $t4, $t5
  .L8007E4D0:
    /* 7F0D0 8007E4D0 240E0008 */  addiu      $t6, $zero, 0x8
    /* 7F0D4 8007E4D4 AE0E0000 */  sw         $t6, 0x0($s0)
    /* 7F0D8 8007E4D8 00001025 */  or         $v0, $zero, $zero
  .L8007E4DC:
    /* 7F0DC 8007E4DC 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 7F0E0 8007E4E0 8FB00018 */  lw         $s0, 0x18($sp)
    /* 7F0E4 8007E4E4 27BD0048 */  addiu      $sp, $sp, 0x48
    /* 7F0E8 8007E4E8 03E00008 */  jr         $ra
    /* 7F0EC 8007E4EC 00000000 */   nop
endlabel osMotorInit

glabel osCreatePiManager
    /* 7F0F0 8007E4F0 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 7F0F4 8007E4F4 AFB00020 */  sw         $s0, 0x20($sp)
    /* 7F0F8 8007E4F8 3C108009 */  lui        $s0, %hi(D_80096CA0)
    /* 7F0FC 8007E4FC 26106CA0 */  addiu      $s0, $s0, %lo(D_80096CA0)
    /* 7F100 8007E500 8E0E0000 */  lw         $t6, 0x0($s0)
    /* 7F104 8007E504 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 7F108 8007E508 AFA40030 */  sw         $a0, 0x30($sp)
    /* 7F10C 8007E50C AFA50034 */  sw         $a1, 0x34($sp)
    /* 7F110 8007E510 15C0005E */  bnez       $t6, .L8007E68C
    /* 7F114 8007E514 AFA60038 */   sw        $a2, 0x38($sp)
    /* 7F118 8007E518 00A02025 */  or         $a0, $a1, $zero
    /* 7F11C 8007E51C 00C02825 */  or         $a1, $a2, $zero
    /* 7F120 8007E520 0C01F510 */  jal        osCreateMesgQueue
    /* 7F124 8007E524 00E03025 */   or        $a2, $a3, $zero
    /* 7F128 8007E528 3C04800D */  lui        $a0, %hi(D_800CEE30)
    /* 7F12C 8007E52C 3C05800D */  lui        $a1, %hi(D_800CEE48)
    /* 7F130 8007E530 24A5EE48 */  addiu      $a1, $a1, %lo(D_800CEE48)
    /* 7F134 8007E534 2484EE30 */  addiu      $a0, $a0, %lo(D_800CEE30)
    /* 7F138 8007E538 0C01F510 */  jal        osCreateMesgQueue
    /* 7F13C 8007E53C 24060001 */   addiu     $a2, $zero, 0x1
    /* 7F140 8007E540 3C0F8009 */  lui        $t7, %hi(D_80097F70)
    /* 7F144 8007E544 8DEF7F70 */  lw         $t7, %lo(D_80097F70)($t7)
    /* 7F148 8007E548 15E00003 */  bnez       $t7, .L8007E558
    /* 7F14C 8007E54C 00000000 */   nop
    /* 7F150 8007E550 0C0207D0 */  jal        __osPiCreateAccessQueue
    /* 7F154 8007E554 00000000 */   nop
  .L8007E558:
    /* 7F158 8007E558 3C05800D */  lui        $a1, %hi(D_800CEE30)
    /* 7F15C 8007E55C 3C062222 */  lui        $a2, (0x22222222 >> 16)
    /* 7F160 8007E560 34C62222 */  ori        $a2, $a2, (0x22222222 & 0xFFFF)
    /* 7F164 8007E564 24A5EE30 */  addiu      $a1, $a1, %lo(D_800CEE30)
    /* 7F168 8007E568 0C01F51C */  jal        osSetEventMesg
    /* 7F16C 8007E56C 24040008 */   addiu     $a0, $zero, 0x8
    /* 7F170 8007E570 2418FFFF */  addiu      $t8, $zero, -0x1
    /* 7F174 8007E574 AFB80028 */  sw         $t8, 0x28($sp)
    /* 7F178 8007E578 0C01FE88 */  jal        osGetThreadPri
    /* 7F17C 8007E57C 00002025 */   or        $a0, $zero, $zero
    /* 7F180 8007E580 8FB90030 */  lw         $t9, 0x30($sp)
    /* 7F184 8007E584 00002025 */  or         $a0, $zero, $zero
    /* 7F188 8007E588 0059082A */  slt        $at, $v0, $t9
    /* 7F18C 8007E58C 10200003 */  beqz       $at, .L8007E59C
    /* 7F190 8007E590 03202825 */   or        $a1, $t9, $zero
    /* 7F194 8007E594 0C01F3A4 */  jal        osSetThreadPri
    /* 7F198 8007E598 AFA20028 */   sw        $v0, 0x28($sp)
  .L8007E59C:
    /* 7F19C 8007E59C 0C01FE90 */  jal        __osDisableInt
    /* 7F1A0 8007E5A0 00000000 */   nop
    /* 7F1A4 8007E5A4 8FA90034 */  lw         $t1, 0x34($sp)
    /* 7F1A8 8007E5A8 8FAF0030 */  lw         $t7, 0x30($sp)
    /* 7F1AC 8007E5AC 3C04800D */  lui        $a0, %hi(D_800CD690)
    /* 7F1B0 8007E5B0 3C0A800D */  lui        $t2, %hi(D_800CEE30)
    /* 7F1B4 8007E5B4 3C0B800D */  lui        $t3, %hi(D_800CEF48)
    /* 7F1B8 8007E5B8 3C0C8008 */  lui        $t4, %hi(osPiRawStartDma)
    /* 7F1BC 8007E5BC 3C0D8008 */  lui        $t5, %hi(osEPiRawStartDma)
    /* 7F1C0 8007E5C0 3C0E800D */  lui        $t6, %hi(D_800CE840)
    /* 7F1C4 8007E5C4 2484D690 */  addiu      $a0, $a0, %lo(D_800CD690)
    /* 7F1C8 8007E5C8 24080001 */  addiu      $t0, $zero, 0x1
    /* 7F1CC 8007E5CC 254AEE30 */  addiu      $t2, $t2, %lo(D_800CEE30)
    /* 7F1D0 8007E5D0 256BEF48 */  addiu      $t3, $t3, %lo(D_800CEF48)
    /* 7F1D4 8007E5D4 258C2000 */  addiu      $t4, $t4, %lo(osPiRawStartDma)
    /* 7F1D8 8007E5D8 25AD20D0 */  addiu      $t5, $t5, %lo(osEPiRawStartDma)
    /* 7F1DC 8007E5DC 25CEE840 */  addiu      $t6, $t6, %lo(D_800CE840)
    /* 7F1E0 8007E5E0 3C068008 */  lui        $a2, %hi(__osDevMgrMain)
    /* 7F1E4 8007E5E4 AFA2002C */  sw         $v0, 0x2C($sp)
    /* 7F1E8 8007E5E8 AE080000 */  sw         $t0, 0x0($s0)
    /* 7F1EC 8007E5EC AE040004 */  sw         $a0, 0x4($s0)
    /* 7F1F0 8007E5F0 AE0A000C */  sw         $t2, 0xC($s0)
    /* 7F1F4 8007E5F4 AE0B0010 */  sw         $t3, 0x10($s0)
    /* 7F1F8 8007E5F8 AE0C0014 */  sw         $t4, 0x14($s0)
    /* 7F1FC 8007E5FC AE0D0018 */  sw         $t5, 0x18($s0)
    /* 7F200 8007E600 24C622B0 */  addiu      $a2, $a2, %lo(__osDevMgrMain)
    /* 7F204 8007E604 AFAE0010 */  sw         $t6, 0x10($sp)
    /* 7F208 8007E608 00002825 */  or         $a1, $zero, $zero
    /* 7F20C 8007E60C 02003825 */  or         $a3, $s0, $zero
    /* 7F210 8007E610 AE090008 */  sw         $t1, 0x8($s0)
    /* 7F214 8007E614 0C017A64 */  jal        osCreateThread
    /* 7F218 8007E618 AFAF0014 */   sw        $t7, 0x14($sp)
    /* 7F21C 8007E61C 3C04800D */  lui        $a0, %hi(D_800CD690)
    /* 7F220 8007E620 0C01F350 */  jal        osStartThread
    /* 7F224 8007E624 2484D690 */   addiu     $a0, $a0, %lo(D_800CD690)
    /* 7F228 8007E628 8FB90030 */  lw         $t9, 0x30($sp)
    /* 7F22C 8007E62C 3C10800D */  lui        $s0, %hi(D_800CE840)
    /* 7F230 8007E630 3C18800D */  lui        $t8, %hi(D_800CEDF0)
    /* 7F234 8007E634 2610E840 */  addiu      $s0, $s0, %lo(D_800CE840)
    /* 7F238 8007E638 2718EDF0 */  addiu      $t8, $t8, %lo(D_800CEDF0)
    /* 7F23C 8007E63C 3C068008 */  lui        $a2, %hi(ramromMain)
    /* 7F240 8007E640 2728FFFF */  addiu      $t0, $t9, -0x1
    /* 7F244 8007E644 AFA80014 */  sw         $t0, 0x14($sp)
    /* 7F248 8007E648 24C6E6A0 */  addiu      $a2, $a2, %lo(ramromMain)
    /* 7F24C 8007E64C AFB80010 */  sw         $t8, 0x10($sp)
    /* 7F250 8007E650 02002025 */  or         $a0, $s0, $zero
    /* 7F254 8007E654 00002825 */  or         $a1, $zero, $zero
    /* 7F258 8007E658 0C017A64 */  jal        osCreateThread
    /* 7F25C 8007E65C 00003825 */   or        $a3, $zero, $zero
    /* 7F260 8007E660 0C01F350 */  jal        osStartThread
    /* 7F264 8007E664 02002025 */   or        $a0, $s0, $zero
    /* 7F268 8007E668 0C01FEAC */  jal        __osRestoreInt
    /* 7F26C 8007E66C 8FA4002C */   lw        $a0, 0x2C($sp)
    /* 7F270 8007E670 8FA90028 */  lw         $t1, 0x28($sp)
    /* 7F274 8007E674 2401FFFF */  addiu      $at, $zero, -0x1
    /* 7F278 8007E678 00002025 */  or         $a0, $zero, $zero
    /* 7F27C 8007E67C 51210004 */  beql       $t1, $at, .L8007E690
    /* 7F280 8007E680 8FBF0024 */   lw        $ra, 0x24($sp)
    /* 7F284 8007E684 0C01F3A4 */  jal        osSetThreadPri
    /* 7F288 8007E688 01202825 */   or        $a1, $t1, $zero
  .L8007E68C:
    /* 7F28C 8007E68C 8FBF0024 */  lw         $ra, 0x24($sp)
  .L8007E690:
    /* 7F290 8007E690 8FB00020 */  lw         $s0, 0x20($sp)
    /* 7F294 8007E694 27BD0030 */  addiu      $sp, $sp, 0x30
    /* 7F298 8007E698 03E00008 */  jr         $ra
    /* 7F29C 8007E69C 00000000 */   nop
endlabel osCreatePiManager

/* libultra: thread that hands the cartridge bus to the debugger. */
glabel ramromMain
    /* 7F2A0 8007E6A0 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 7F2A4 8007E6A4 AFB30020 */  sw         $s3, 0x20($sp)
    /* 7F2A8 8007E6A8 3C13800D */  lui        $s3, %hi(D_800CEDF0)
    /* 7F2AC 8007E6AC 2673EDF0 */  addiu      $s3, $s3, %lo(D_800CEDF0)
    /* 7F2B0 8007E6B0 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 7F2B4 8007E6B4 AFA40038 */  sw         $a0, 0x38($sp)
    /* 7F2B8 8007E6B8 3C05800D */  lui        $a1, %hi(D_800CEE08)
    /* 7F2BC 8007E6BC AFB2001C */  sw         $s2, 0x1C($sp)
    /* 7F2C0 8007E6C0 AFB10018 */  sw         $s1, 0x18($sp)
    /* 7F2C4 8007E6C4 AFB00014 */  sw         $s0, 0x14($sp)
    /* 7F2C8 8007E6C8 24A5EE08 */  addiu      $a1, $a1, %lo(D_800CEE08)
    /* 7F2CC 8007E6CC 02602025 */  or         $a0, $s3, $zero
    /* 7F2D0 8007E6D0 0C01F510 */  jal        osCreateMesgQueue
    /* 7F2D4 8007E6D4 24060001 */   addiu     $a2, $zero, 0x1
    /* 7F2D8 8007E6D8 3C12800D */  lui        $s2, %hi(D_800CEE10)
    /* 7F2DC 8007E6DC 2652EE10 */  addiu      $s2, $s2, %lo(D_800CEE10)
    /* 7F2E0 8007E6E0 3C05800D */  lui        $a1, %hi(D_800CEE28)
    /* 7F2E4 8007E6E4 24A5EE28 */  addiu      $a1, $a1, %lo(D_800CEE28)
    /* 7F2E8 8007E6E8 02402025 */  or         $a0, $s2, $zero
    /* 7F2EC 8007E6EC 0C01F510 */  jal        osCreateMesgQueue
    /* 7F2F0 8007E6F0 24060001 */   addiu     $a2, $zero, 0x1
    /* 7F2F4 8007E6F4 24040012 */  addiu      $a0, $zero, 0x12
    /* 7F2F8 8007E6F8 02602825 */  or         $a1, $s3, $zero
    /* 7F2FC 8007E6FC 0C01F51C */  jal        osSetEventMesg
    /* 7F300 8007E700 00003025 */   or        $a2, $zero, $zero
    /* 7F304 8007E704 24040013 */  addiu      $a0, $zero, 0x13
    /* 7F308 8007E708 02402825 */  or         $a1, $s2, $zero
    /* 7F30C 8007E70C 0C01F51C */  jal        osSetEventMesg
    /* 7F310 8007E710 00003025 */   or        $a2, $zero, $zero
    /* 7F314 8007E714 27B10030 */  addiu      $s1, $sp, 0x30
    /* 7F318 8007E718 02602025 */  or         $a0, $s3, $zero
  .L8007E71C:
    /* 7F31C 8007E71C 00002825 */  or         $a1, $zero, $zero
    /* 7F320 8007E720 0C01F4C0 */  jal        osRecvMesg
    /* 7F324 8007E724 24060001 */   addiu     $a2, $zero, 0x1
    /* 7F328 8007E728 0C0207E4 */  jal        __osPiGetAccess
    /* 7F32C 8007E72C 00000000 */   nop
    /* 7F330 8007E730 00008025 */  or         $s0, $zero, $zero
    /* 7F334 8007E734 02202025 */  or         $a0, $s1, $zero
  .L8007E738:
    /* 7F338 8007E738 24050001 */  addiu      $a1, $zero, 0x1
    /* 7F33C 8007E73C 0C0209B0 */  jal        __osRdbSend
    /* 7F340 8007E740 24060009 */   addiu     $a2, $zero, 0x9
    /* 7F344 8007E744 02028021 */  addu       $s0, $s0, $v0
    /* 7F348 8007E748 5200FFFB */  beql       $s0, $zero, .L8007E738
    /* 7F34C 8007E74C 02202025 */   or        $a0, $s1, $zero
    /* 7F350 8007E750 02402025 */  or         $a0, $s2, $zero
    /* 7F354 8007E754 00002825 */  or         $a1, $zero, $zero
    /* 7F358 8007E758 0C01F4C0 */  jal        osRecvMesg
    /* 7F35C 8007E75C 24060001 */   addiu     $a2, $zero, 0x1
    /* 7F360 8007E760 0C0207F5 */  jal        __osPiRelAccess
    /* 7F364 8007E764 00000000 */   nop
    /* 7F368 8007E768 1000FFEC */  b          .L8007E71C
    /* 7F36C 8007E76C 02602025 */   or        $a0, $s3, $zero
    /* 7F370 8007E770 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 7F374 8007E774 8FB00014 */  lw         $s0, 0x14($sp)
    /* 7F378 8007E778 8FB10018 */  lw         $s1, 0x18($sp)
    /* 7F37C 8007E77C 8FB2001C */  lw         $s2, 0x1C($sp)
    /* 7F380 8007E780 8FB30020 */  lw         $s3, 0x20($sp)
    /* 7F384 8007E784 03E00008 */  jr         $ra
    /* 7F388 8007E788 27BD0038 */   addiu     $sp, $sp, 0x38
endlabel ramromMain
    /* 7F38C 8007E78C 00000000 */  nop
