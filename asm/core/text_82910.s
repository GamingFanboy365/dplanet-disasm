.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel __osContRamRead
    /* 82910 80081D10 27BDFFA0 */  addiu      $sp, $sp, -0x60
    /* 82914 80081D14 AFBF003C */  sw         $ra, 0x3C($sp)
    /* 82918 80081D18 AFB60030 */  sw         $s6, 0x30($sp)
    /* 8291C 80081D1C AFB5002C */  sw         $s5, 0x2C($sp)
    /* 82920 80081D20 AFB1001C */  sw         $s1, 0x1C($sp)
    /* 82924 80081D24 00A08825 */  or         $s1, $a1, $zero
    /* 82928 80081D28 0080B025 */  or         $s6, $a0, $zero
    /* 8292C 80081D2C AFBE0038 */  sw         $fp, 0x38($sp)
    /* 82930 80081D30 AFB70034 */  sw         $s7, 0x34($sp)
    /* 82934 80081D34 AFB40028 */  sw         $s4, 0x28($sp)
    /* 82938 80081D38 AFB30024 */  sw         $s3, 0x24($sp)
    /* 8293C 80081D3C AFB20020 */  sw         $s2, 0x20($sp)
    /* 82940 80081D40 AFB00018 */  sw         $s0, 0x18($sp)
    /* 82944 80081D44 AFA60068 */  sw         $a2, 0x68($sp)
    /* 82948 80081D48 AFA7006C */  sw         $a3, 0x6C($sp)
    /* 8294C 80081D4C 0C01F6A8 */  jal        __osSiGetAccess
    /* 82950 80081D50 24150002 */   addiu     $s5, $zero, 0x2
    /* 82954 80081D54 97A5006A */  lhu        $a1, 0x6A($sp)
    /* 82958 80081D58 3C1E8009 */  lui        $fp, %hi(D_80097F60)
    /* 8295C 80081D5C 3C17800D */  lui        $s7, %hi(D_800CD430)
    /* 82960 80081D60 3C14800D */  lui        $s4, %hi(D_800CF960)
    /* 82964 80081D64 000570C3 */  sra        $t6, $a1, 3
    /* 82968 80081D68 00057940 */  sll        $t7, $a1, 5
    /* 8296C 80081D6C AFAF0040 */  sw         $t7, 0x40($sp)
    /* 82970 80081D70 AFAE0044 */  sw         $t6, 0x44($sp)
    /* 82974 80081D74 2694F960 */  addiu      $s4, $s4, %lo(D_800CF960)
    /* 82978 80081D78 26F7D430 */  addiu      $s7, $s7, %lo(D_800CD430)
    /* 8297C 80081D7C 27DE7F60 */  addiu      $fp, $fp, %lo(D_80097F60)
  .L80081D80:
    /* 82980 80081D80 92F80000 */  lbu        $t8, 0x0($s7)
    /* 82984 80081D84 24010002 */  addiu      $at, $zero, 0x2
    /* 82988 80081D88 97A5006A */  lhu        $a1, 0x6A($sp)
    /* 8298C 80081D8C 17010003 */  bne        $t8, $at, .L80081D9C
    /* 82990 80081D90 02808025 */   or        $s0, $s4, $zero
    /* 82994 80081D94 8FD90000 */  lw         $t9, 0x0($fp)
    /* 82998 80081D98 12390023 */  beq        $s1, $t9, .L80081E28
  .L80081D9C:
    /* 8299C 80081D9C 24080002 */   addiu     $t0, $zero, 0x2
    /* 829A0 80081DA0 A2E80000 */  sb         $t0, 0x0($s7)
    /* 829A4 80081DA4 AFD10000 */  sw         $s1, 0x0($fp)
    /* 829A8 80081DA8 1A200010 */  blez       $s1, .L80081DEC
    /* 829AC 80081DAC 00001025 */   or        $v0, $zero, $zero
    /* 829B0 80081DB0 32240003 */  andi       $a0, $s1, 0x3
    /* 829B4 80081DB4 10800006 */  beqz       $a0, .L80081DD0
    /* 829B8 80081DB8 00801825 */   or        $v1, $a0, $zero
  .L80081DBC:
    /* 829BC 80081DBC 24420001 */  addiu      $v0, $v0, 0x1
    /* 829C0 80081DC0 A2000000 */  sb         $zero, 0x0($s0)
    /* 829C4 80081DC4 1462FFFD */  bne        $v1, $v0, .L80081DBC
    /* 829C8 80081DC8 26100001 */   addiu     $s0, $s0, 0x1
    /* 829CC 80081DCC 10510007 */  beq        $v0, $s1, .L80081DEC
  .L80081DD0:
    /* 829D0 80081DD0 24420004 */   addiu     $v0, $v0, 0x4
    /* 829D4 80081DD4 A2000000 */  sb         $zero, 0x0($s0)
    /* 829D8 80081DD8 A2000001 */  sb         $zero, 0x1($s0)
    /* 829DC 80081DDC A2000002 */  sb         $zero, 0x2($s0)
    /* 829E0 80081DE0 A2000003 */  sb         $zero, 0x3($s0)
    /* 829E4 80081DE4 1451FFFA */  bne        $v0, $s1, .L80081DD0
    /* 829E8 80081DE8 26100004 */   addiu     $s0, $s0, 0x4
  .L80081DEC:
    /* 829EC 80081DEC 24090001 */  addiu      $t1, $zero, 0x1
    /* 829F0 80081DF0 AE89003C */  sw         $t1, 0x3C($s4)
    /* 829F4 80081DF4 240A00FF */  addiu      $t2, $zero, 0xFF
    /* 829F8 80081DF8 240B0003 */  addiu      $t3, $zero, 0x3
    /* 829FC 80081DFC 240C0021 */  addiu      $t4, $zero, 0x21
    /* 82A00 80081E00 240D0002 */  addiu      $t5, $zero, 0x2
    /* 82A04 80081E04 240E00FF */  addiu      $t6, $zero, 0xFF
    /* 82A08 80081E08 240F00FE */  addiu      $t7, $zero, 0xFE
    /* 82A0C 80081E0C A20A0000 */  sb         $t2, 0x0($s0)
    /* 82A10 80081E10 A20B0001 */  sb         $t3, 0x1($s0)
    /* 82A14 80081E14 A20C0002 */  sb         $t4, 0x2($s0)
    /* 82A18 80081E18 A20D0003 */  sb         $t5, 0x3($s0)
    /* 82A1C 80081E1C A20E0026 */  sb         $t6, 0x26($s0)
    /* 82A20 80081E20 10000002 */  b          .L80081E2C
    /* 82A24 80081E24 A20F0027 */   sb        $t7, 0x27($s0)
  .L80081E28:
    /* 82A28 80081E28 02918021 */  addu       $s0, $s4, $s1
  .L80081E2C:
    /* 82A2C 80081E2C 8FB80044 */  lw         $t8, 0x44($sp)
    /* 82A30 80081E30 30A4FFFF */  andi       $a0, $a1, 0xFFFF
    /* 82A34 80081E34 0C0206C8 */  jal        __osContAddressCrc
    /* 82A38 80081E38 A2180004 */   sb        $t8, 0x4($s0)
    /* 82A3C 80081E3C 8FB90040 */  lw         $t9, 0x40($sp)
    /* 82A40 80081E40 24040001 */  addiu      $a0, $zero, 0x1
    /* 82A44 80081E44 02802825 */  or         $a1, $s4, $zero
    /* 82A48 80081E48 00594025 */  or         $t0, $v0, $t9
    /* 82A4C 80081E4C 0C01F6C4 */  jal        __osSiRawStartDma
    /* 82A50 80081E50 A2080005 */   sb        $t0, 0x5($s0)
    /* 82A54 80081E54 02C02025 */  or         $a0, $s6, $zero
    /* 82A58 80081E58 00002825 */  or         $a1, $zero, $zero
    /* 82A5C 80081E5C 0C01F4C0 */  jal        osRecvMesg
    /* 82A60 80081E60 24060001 */   addiu     $a2, $zero, 0x1
    /* 82A64 80081E64 00002025 */  or         $a0, $zero, $zero
    /* 82A68 80081E68 0C01F6C4 */  jal        __osSiRawStartDma
    /* 82A6C 80081E6C 02802825 */   or        $a1, $s4, $zero
    /* 82A70 80081E70 02C02025 */  or         $a0, $s6, $zero
    /* 82A74 80081E74 00002825 */  or         $a1, $zero, $zero
    /* 82A78 80081E78 0C01F4C0 */  jal        osRecvMesg
    /* 82A7C 80081E7C 24060001 */   addiu     $a2, $zero, 0x1
    /* 82A80 80081E80 92130002 */  lbu        $s3, 0x2($s0)
    /* 82A84 80081E84 26120006 */  addiu      $s2, $s0, 0x6
    /* 82A88 80081E88 326900C0 */  andi       $t1, $s3, 0xC0
    /* 82A8C 80081E8C 00099903 */  sra        $s3, $t1, 4
    /* 82A90 80081E90 56600014 */  bnel       $s3, $zero, .L80081EE4
    /* 82A94 80081E94 24130001 */   addiu     $s3, $zero, 0x1
    /* 82A98 80081E98 0C0206FC */  jal        __osContDataCrc
    /* 82A9C 80081E9C 02402025 */   or        $a0, $s2, $zero
    /* 82AA0 80081EA0 920B0026 */  lbu        $t3, 0x26($s0)
    /* 82AA4 80081EA4 02402025 */  or         $a0, $s2, $zero
    /* 82AA8 80081EA8 8FA5006C */  lw         $a1, 0x6C($sp)
    /* 82AAC 80081EAC 11620008 */  beq        $t3, $v0, .L80081ED0
    /* 82AB0 80081EB0 00000000 */   nop
    /* 82AB4 80081EB4 02C02025 */  or         $a0, $s6, $zero
    /* 82AB8 80081EB8 0C0211B0 */  jal        __osPfsGetStatus
    /* 82ABC 80081EBC 02202825 */   or        $a1, $s1, $zero
    /* 82AC0 80081EC0 1440000D */  bnez       $v0, .L80081EF8
    /* 82AC4 80081EC4 00409825 */   or        $s3, $v0, $zero
    /* 82AC8 80081EC8 10000006 */  b          .L80081EE4
    /* 82ACC 80081ECC 24130004 */   addiu     $s3, $zero, 0x4
  .L80081ED0:
    /* 82AD0 80081ED0 0C01F140 */  jal        bcopy
    /* 82AD4 80081ED4 24060020 */   addiu     $a2, $zero, 0x20
    /* 82AD8 80081ED8 10000003 */  b          .L80081EE8
    /* 82ADC 80081EDC 24010004 */   addiu     $at, $zero, 0x4
    /* 82AE0 80081EE0 24130001 */  addiu      $s3, $zero, 0x1
  .L80081EE4:
    /* 82AE4 80081EE4 24010004 */  addiu      $at, $zero, 0x4
  .L80081EE8:
    /* 82AE8 80081EE8 16610003 */  bne        $s3, $at, .L80081EF8
    /* 82AEC 80081EEC 2AA20000 */   slti      $v0, $s5, 0x0
    /* 82AF0 80081EF0 1040FFA3 */  beqz       $v0, .L80081D80
    /* 82AF4 80081EF4 26B5FFFF */   addiu     $s5, $s5, -0x1
  .L80081EF8:
    /* 82AF8 80081EF8 0C01F6B9 */  jal        __osSiRelAccess
    /* 82AFC 80081EFC 00000000 */   nop
    /* 82B00 80081F00 8FBF003C */  lw         $ra, 0x3C($sp)
    /* 82B04 80081F04 02601025 */  or         $v0, $s3, $zero
    /* 82B08 80081F08 8FB30024 */  lw         $s3, 0x24($sp)
    /* 82B0C 80081F0C 8FB00018 */  lw         $s0, 0x18($sp)
    /* 82B10 80081F10 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 82B14 80081F14 8FB20020 */  lw         $s2, 0x20($sp)
    /* 82B18 80081F18 8FB40028 */  lw         $s4, 0x28($sp)
    /* 82B1C 80081F1C 8FB5002C */  lw         $s5, 0x2C($sp)
    /* 82B20 80081F20 8FB60030 */  lw         $s6, 0x30($sp)
    /* 82B24 80081F24 8FB70034 */  lw         $s7, 0x34($sp)
    /* 82B28 80081F28 8FBE0038 */  lw         $fp, 0x38($sp)
    /* 82B2C 80081F2C 03E00008 */  jr         $ra
    /* 82B30 80081F30 27BD0060 */   addiu     $sp, $sp, 0x60
endlabel __osContRamRead
    /* 82B34 80081F34 00000000 */  nop
    /* 82B38 80081F38 00000000 */  nop
    /* 82B3C 80081F3C 00000000 */  nop
