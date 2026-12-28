.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Reads one 0x60-byte record of ENVFXACT.bin (file 0x49) and hands it to newclouds, newfog, newday or minic by its type byte. */
glabel envFxActionStart
    /* 1460 80000860 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 1464 80000864 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 1468 80000868 AFB00020 */  sw         $s0, 0x20($sp)
    /* 146C 8000086C AFA40028 */  sw         $a0, 0x28($sp)
    /* 1470 80000870 AFA5002C */  sw         $a1, 0x2C($sp)
    /* 1474 80000874 AFA60030 */  sw         $a2, 0x30($sp)
    /* 1478 80000878 AFA70034 */  sw         $a3, 0x34($sp)
    /* 147C 8000087C 24040060 */  addiu      $a0, $zero, 0x60
    /* 1480 80000880 2405FFFF */  addiu      $a1, $zero, -0x1
    /* 1484 80000884 0C005AAA */  jal        mmAlloc
    /* 1488 80000888 00003025 */   or        $a2, $zero, $zero
    /* 148C 8000088C 97A60032 */  lhu        $a2, 0x32($sp)
    /* 1490 80000890 00408025 */  or         $s0, $v0, $zero
    /* 1494 80000894 00402025 */  or         $a0, $v0, $zero
    /* 1498 80000898 00067080 */  sll        $t6, $a2, 2
    /* 149C 8000089C 01C67023 */  subu       $t6, $t6, $a2
    /* 14A0 800008A0 000E3140 */  sll        $a2, $t6, 5
    /* 14A4 800008A4 24050049 */  addiu      $a1, $zero, 0x49
    /* 14A8 800008A8 0C0049B8 */  jal        queueReadFilePart
    /* 14AC 800008AC 24070060 */   addiu     $a3, $zero, 0x60
    /* 14B0 800008B0 1200003D */  beqz       $s0, .L800009A8
    /* 14B4 800008B4 97A30032 */   lhu       $v1, 0x32($sp)
    /* 14B8 800008B8 9202005C */  lbu        $v0, 0x5C($s0)
    /* 14BC 800008BC 3C0F8009 */  lui        $t7, %hi(gDLL_newclouds)
    /* 14C0 800008C0 28410003 */  slti       $at, $v0, 0x3
    /* 14C4 800008C4 14200003 */  bnez       $at, .L800008D4
    /* 14C8 800008C8 24010004 */   addiu     $at, $zero, 0x4
    /* 14CC 800008CC 5441000D */  bnel       $v0, $at, .L80000904
    /* 14D0 800008D0 24010003 */   addiu     $at, $zero, 0x3
  .L800008D4:
    /* 14D4 800008D4 8DEFC988 */  lw         $t7, %lo(gDLL_newclouds)($t7)
    /* 14D8 800008D8 8FA40028 */  lw         $a0, 0x28($sp)
    /* 14DC 800008DC 8FA5002C */  lw         $a1, 0x2C($sp)
    /* 14E0 800008E0 8DF80000 */  lw         $t8, 0x0($t7)
    /* 14E4 800008E4 02003025 */  or         $a2, $s0, $zero
    /* 14E8 800008E8 8FA70034 */  lw         $a3, 0x34($sp)
    /* 14EC 800008EC 8F190004 */  lw         $t9, 0x4($t8)
    /* 14F0 800008F0 0320F809 */  jalr       $t9
    /* 14F4 800008F4 00000000 */   nop
    /* 14F8 800008F8 1000002B */  b          .L800009A8
    /* 14FC 800008FC 00000000 */   nop
    /* 1500 80000900 24010003 */  addiu      $at, $zero, 0x3
  .L80000904:
    /* 1504 80000904 1441000D */  bne        $v0, $at, .L8000093C
    /* 1508 80000908 3C088009 */   lui       $t0, %hi(gDLL_newfog)
    /* 150C 8000090C 8D08C984 */  lw         $t0, %lo(gDLL_newfog)($t0)
    /* 1510 80000910 AFA30010 */  sw         $v1, 0x10($sp)
    /* 1514 80000914 8FA40028 */  lw         $a0, 0x28($sp)
    /* 1518 80000918 8D090000 */  lw         $t1, 0x0($t0)
    /* 151C 8000091C 8FA5002C */  lw         $a1, 0x2C($sp)
    /* 1520 80000920 02003025 */  or         $a2, $s0, $zero
    /* 1524 80000924 8D390004 */  lw         $t9, 0x4($t1)
    /* 1528 80000928 8FA70034 */  lw         $a3, 0x34($sp)
    /* 152C 8000092C 0320F809 */  jalr       $t9
    /* 1530 80000930 00000000 */   nop
    /* 1534 80000934 1000001C */  b          .L800009A8
    /* 1538 80000938 00000000 */   nop
  .L8000093C:
    /* 153C 8000093C 24010005 */  addiu      $at, $zero, 0x5
    /* 1540 80000940 1441000C */  bne        $v0, $at, .L80000974
    /* 1544 80000944 3C0A8009 */   lui       $t2, %hi(gDLL_newday)
    /* 1548 80000948 8D4AC980 */  lw         $t2, %lo(gDLL_newday)($t2)
    /* 154C 8000094C 8FA40028 */  lw         $a0, 0x28($sp)
    /* 1550 80000950 8FA5002C */  lw         $a1, 0x2C($sp)
    /* 1554 80000954 8D4B0000 */  lw         $t3, 0x0($t2)
    /* 1558 80000958 02003025 */  or         $a2, $s0, $zero
    /* 155C 8000095C 8FA70034 */  lw         $a3, 0x34($sp)
    /* 1560 80000960 8D790004 */  lw         $t9, 0x4($t3)
    /* 1564 80000964 0320F809 */  jalr       $t9
    /* 1568 80000968 00000000 */   nop
    /* 156C 8000096C 1000000E */  b          .L800009A8
    /* 1570 80000970 00000000 */   nop
  .L80000974:
    /* 1574 80000974 24010006 */  addiu      $at, $zero, 0x6
    /* 1578 80000978 1441000B */  bne        $v0, $at, .L800009A8
    /* 157C 8000097C 3C0C8009 */   lui       $t4, %hi(gDLL_minic)
    /* 1580 80000980 8D8CC990 */  lw         $t4, %lo(gDLL_minic)($t4)
    /* 1584 80000984 AFA30010 */  sw         $v1, 0x10($sp)
    /* 1588 80000988 8FA40028 */  lw         $a0, 0x28($sp)
    /* 158C 8000098C 8D8D0000 */  lw         $t5, 0x0($t4)
    /* 1590 80000990 8FA5002C */  lw         $a1, 0x2C($sp)
    /* 1594 80000994 02003025 */  or         $a2, $s0, $zero
    /* 1598 80000998 8DB90004 */  lw         $t9, 0x4($t5)
    /* 159C 8000099C 8FA70034 */  lw         $a3, 0x34($sp)
    /* 15A0 800009A0 0320F809 */  jalr       $t9
    /* 15A4 800009A4 00000000 */   nop
  .L800009A8:
    /* 15A8 800009A8 0C005CBA */  jal        mmFree
    /* 15AC 800009AC 02002025 */   or        $a0, $s0, $zero
    /* 15B0 800009B0 00001025 */  or         $v0, $zero, $zero
    /* 15B4 800009B4 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 15B8 800009B8 8FB00020 */  lw         $s0, 0x20($sp)
    /* 15BC 800009BC 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 15C0 800009C0 03E00008 */  jr         $ra
    /* 15C4 800009C4 00000000 */   nop
endlabel envFxActionStart

/* Same as envFxActionStart, but clears field 0x2A of fog records. */
glabel envFxActionStartNoFade
    /* 15C8 800009C8 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 15CC 800009CC AFBF0024 */  sw         $ra, 0x24($sp)
    /* 15D0 800009D0 AFB00020 */  sw         $s0, 0x20($sp)
    /* 15D4 800009D4 AFA40028 */  sw         $a0, 0x28($sp)
    /* 15D8 800009D8 AFA5002C */  sw         $a1, 0x2C($sp)
    /* 15DC 800009DC AFA60030 */  sw         $a2, 0x30($sp)
    /* 15E0 800009E0 AFA70034 */  sw         $a3, 0x34($sp)
    /* 15E4 800009E4 24040060 */  addiu      $a0, $zero, 0x60
    /* 15E8 800009E8 2405FFFF */  addiu      $a1, $zero, -0x1
    /* 15EC 800009EC 0C005AAA */  jal        mmAlloc
    /* 15F0 800009F0 00003025 */   or        $a2, $zero, $zero
    /* 15F4 800009F4 97A60032 */  lhu        $a2, 0x32($sp)
    /* 15F8 800009F8 00408025 */  or         $s0, $v0, $zero
    /* 15FC 800009FC 00402025 */  or         $a0, $v0, $zero
    /* 1600 80000A00 00067080 */  sll        $t6, $a2, 2
    /* 1604 80000A04 01C67023 */  subu       $t6, $t6, $a2
    /* 1608 80000A08 000E3140 */  sll        $a2, $t6, 5
    /* 160C 80000A0C 24050049 */  addiu      $a1, $zero, 0x49
    /* 1610 80000A10 0C0049B8 */  jal        queueReadFilePart
    /* 1614 80000A14 24070060 */   addiu     $a3, $zero, 0x60
    /* 1618 80000A18 1200003E */  beqz       $s0, .L80000B14
    /* 161C 80000A1C 97A30032 */   lhu       $v1, 0x32($sp)
    /* 1620 80000A20 9202005C */  lbu        $v0, 0x5C($s0)
    /* 1624 80000A24 3C0F8009 */  lui        $t7, %hi(gDLL_newclouds)
    /* 1628 80000A28 28410003 */  slti       $at, $v0, 0x3
    /* 162C 80000A2C 14200003 */  bnez       $at, .L80000A3C
    /* 1630 80000A30 24010004 */   addiu     $at, $zero, 0x4
    /* 1634 80000A34 5441000D */  bnel       $v0, $at, .L80000A6C
    /* 1638 80000A38 24010003 */   addiu     $at, $zero, 0x3
  .L80000A3C:
    /* 163C 80000A3C 8DEFC988 */  lw         $t7, %lo(gDLL_newclouds)($t7)
    /* 1640 80000A40 8FA40028 */  lw         $a0, 0x28($sp)
    /* 1644 80000A44 8FA5002C */  lw         $a1, 0x2C($sp)
    /* 1648 80000A48 8DF80000 */  lw         $t8, 0x0($t7)
    /* 164C 80000A4C 02003025 */  or         $a2, $s0, $zero
    /* 1650 80000A50 8FA70034 */  lw         $a3, 0x34($sp)
    /* 1654 80000A54 8F190004 */  lw         $t9, 0x4($t8)
    /* 1658 80000A58 0320F809 */  jalr       $t9
    /* 165C 80000A5C 00000000 */   nop
    /* 1660 80000A60 1000002C */  b          .L80000B14
    /* 1664 80000A64 00000000 */   nop
    /* 1668 80000A68 24010003 */  addiu      $at, $zero, 0x3
  .L80000A6C:
    /* 166C 80000A6C 1441000E */  bne        $v0, $at, .L80000AA8
    /* 1670 80000A70 3C088009 */   lui       $t0, %hi(gDLL_newfog)
    /* 1674 80000A74 A600002A */  sh         $zero, 0x2A($s0)
    /* 1678 80000A78 8D08C984 */  lw         $t0, %lo(gDLL_newfog)($t0)
    /* 167C 80000A7C AFA30010 */  sw         $v1, 0x10($sp)
    /* 1680 80000A80 8FA70034 */  lw         $a3, 0x34($sp)
    /* 1684 80000A84 8D090000 */  lw         $t1, 0x0($t0)
    /* 1688 80000A88 8FA5002C */  lw         $a1, 0x2C($sp)
    /* 168C 80000A8C 8FA40028 */  lw         $a0, 0x28($sp)
    /* 1690 80000A90 8D390004 */  lw         $t9, 0x4($t1)
    /* 1694 80000A94 02003025 */  or         $a2, $s0, $zero
    /* 1698 80000A98 0320F809 */  jalr       $t9
    /* 169C 80000A9C 00000000 */   nop
    /* 16A0 80000AA0 1000001C */  b          .L80000B14
    /* 16A4 80000AA4 00000000 */   nop
  .L80000AA8:
    /* 16A8 80000AA8 24010005 */  addiu      $at, $zero, 0x5
    /* 16AC 80000AAC 1441000C */  bne        $v0, $at, .L80000AE0
    /* 16B0 80000AB0 3C0A8009 */   lui       $t2, %hi(gDLL_newday)
    /* 16B4 80000AB4 8D4AC980 */  lw         $t2, %lo(gDLL_newday)($t2)
    /* 16B8 80000AB8 8FA40028 */  lw         $a0, 0x28($sp)
    /* 16BC 80000ABC 8FA5002C */  lw         $a1, 0x2C($sp)
    /* 16C0 80000AC0 8D4B0000 */  lw         $t3, 0x0($t2)
    /* 16C4 80000AC4 02003025 */  or         $a2, $s0, $zero
    /* 16C8 80000AC8 8FA70034 */  lw         $a3, 0x34($sp)
    /* 16CC 80000ACC 8D790004 */  lw         $t9, 0x4($t3)
    /* 16D0 80000AD0 0320F809 */  jalr       $t9
    /* 16D4 80000AD4 00000000 */   nop
    /* 16D8 80000AD8 1000000E */  b          .L80000B14
    /* 16DC 80000ADC 00000000 */   nop
  .L80000AE0:
    /* 16E0 80000AE0 24010006 */  addiu      $at, $zero, 0x6
    /* 16E4 80000AE4 1441000B */  bne        $v0, $at, .L80000B14
    /* 16E8 80000AE8 3C0C8009 */   lui       $t4, %hi(gDLL_minic)
    /* 16EC 80000AEC 8D8CC990 */  lw         $t4, %lo(gDLL_minic)($t4)
    /* 16F0 80000AF0 AFA30010 */  sw         $v1, 0x10($sp)
    /* 16F4 80000AF4 8FA40028 */  lw         $a0, 0x28($sp)
    /* 16F8 80000AF8 8D8D0000 */  lw         $t5, 0x0($t4)
    /* 16FC 80000AFC 8FA5002C */  lw         $a1, 0x2C($sp)
    /* 1700 80000B00 02003025 */  or         $a2, $s0, $zero
    /* 1704 80000B04 8DB90004 */  lw         $t9, 0x4($t5)
    /* 1708 80000B08 8FA70034 */  lw         $a3, 0x34($sp)
    /* 170C 80000B0C 0320F809 */  jalr       $t9
    /* 1710 80000B10 00000000 */   nop
  .L80000B14:
    /* 1714 80000B14 0C005CBA */  jal        mmFree
    /* 1718 80000B18 02002025 */   or        $a0, $s0, $zero
    /* 171C 80000B1C 00001025 */  or         $v0, $zero, $zero
    /* 1720 80000B20 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 1724 80000B24 8FB00020 */  lw         $s0, 0x20($sp)
    /* 1728 80000B28 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 172C 80000B2C 03E00008 */  jr         $ra
    /* 1730 80000B30 00000000 */   nop
endlabel envFxActionStartNoFade
    /* 1734 80000B34 00000000 */  nop
    /* 1738 80000B38 00000000 */  nop
    /* 173C 80000B3C 00000000 */  nop
