.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Allocates the light list and the colour ramps. */
glabel lightInit
    /* 1D900 8001CD00 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 1D904 8001CD04 AFBF0034 */  sw         $ra, 0x34($sp)
    /* 1D908 8001CD08 AFB20030 */  sw         $s2, 0x30($sp)
    /* 1D90C 8001CD0C AFB1002C */  sw         $s1, 0x2C($sp)
    /* 1D910 8001CD10 AFB00028 */  sw         $s0, 0x28($sp)
    /* 1D914 8001CD14 24043648 */  addiu      $a0, $zero, 0x3648
    /* 1D918 8001CD18 24050012 */  addiu      $a1, $zero, 0x12
    /* 1D91C 8001CD1C 0C005AAA */  jal        mmAlloc
    /* 1D920 8001CD20 00003025 */   or        $a2, $zero, $zero
    /* 1D924 8001CD24 240E0001 */  addiu      $t6, $zero, 0x1
    /* 1D928 8001CD28 3C01800B */  lui        $at, %hi(D_800B1847)
    /* 1D92C 8001CD2C A02E1847 */  sb         $t6, %lo(D_800B1847)($at)
    /* 1D930 8001CD30 3C01800B */  lui        $at, %hi(D_800B1858)
    /* 1D934 8001CD34 AC221858 */  sw         $v0, %lo(D_800B1858)($at)
    /* 1D938 8001CD38 3C01800B */  lui        $at, %hi(D_800B1848)
    /* 1D93C 8001CD3C 244F0348 */  addiu      $t7, $v0, 0x348
    /* 1D940 8001CD40 3C108009 */  lui        $s0, %hi(D_80090CE8)
    /* 1D944 8001CD44 3C118009 */  lui        $s1, %hi(D_80090CB8)
    /* 1D948 8001CD48 AC2F1848 */  sw         $t7, %lo(D_800B1848)($at)
    /* 1D94C 8001CD4C 26310CB8 */  addiu      $s1, $s1, %lo(D_80090CB8)
    /* 1D950 8001CD50 26100CE8 */  addiu      $s0, $s0, %lo(D_80090CE8)
    /* 1D954 8001CD54 2412FFFF */  addiu      $s2, $zero, -0x1
  .L8001CD58:
    /* 1D958 8001CD58 92380001 */  lbu        $t8, 0x1($s1)
    /* 1D95C 8001CD5C 92390002 */  lbu        $t9, 0x2($s1)
    /* 1D960 8001CD60 92040000 */  lbu        $a0, 0x0($s0)
    /* 1D964 8001CD64 92050001 */  lbu        $a1, 0x1($s0)
    /* 1D968 8001CD68 92060002 */  lbu        $a2, 0x2($s0)
    /* 1D96C 8001CD6C 92270000 */  lbu        $a3, 0x0($s1)
    /* 1D970 8001CD70 AFB20018 */  sw         $s2, 0x18($sp)
    /* 1D974 8001CD74 AFA0001C */  sw         $zero, 0x1C($sp)
    /* 1D978 8001CD78 AFB80010 */  sw         $t8, 0x10($sp)
    /* 1D97C 8001CD7C 0C007552 */  jal        lightMakeRamp2
    /* 1D980 8001CD80 AFB90014 */   sw        $t9, 0x14($sp)
    /* 1D984 8001CD84 26520001 */  addiu      $s2, $s2, 0x1
    /* 1D988 8001CD88 2A410010 */  slti       $at, $s2, 0x10
    /* 1D98C 8001CD8C 26100003 */  addiu      $s0, $s0, 0x3
    /* 1D990 8001CD90 1420FFF1 */  bnez       $at, .L8001CD58
    /* 1D994 8001CD94 26310003 */   addiu     $s1, $s1, 0x3
    /* 1D998 8001CD98 3C01800B */  lui        $at, %hi(D_800B1860)
    /* 1D99C 8001CD9C 3C02800B */  lui        $v0, %hi(D_800B1868)
    /* 1D9A0 8001CDA0 3C03800B */  lui        $v1, %hi(D_800B18D8)
    /* 1D9A4 8001CDA4 246318D8 */  addiu      $v1, $v1, %lo(D_800B18D8)
    /* 1D9A8 8001CDA8 24421868 */  addiu      $v0, $v0, %lo(D_800B1868)
    /* 1D9AC 8001CDAC AC201860 */  sw         $zero, %lo(D_800B1860)($at)
    /* 1D9B0 8001CDB0 AC201864 */  sw         $zero, %lo(D_800B1864)($at)
  .L8001CDB4:
    /* 1D9B4 8001CDB4 24420010 */  addiu      $v0, $v0, 0x10
    /* 1D9B8 8001CDB8 AC40FFF4 */  sw         $zero, -0xC($v0)
    /* 1D9BC 8001CDBC AC40FFF8 */  sw         $zero, -0x8($v0)
    /* 1D9C0 8001CDC0 AC40FFFC */  sw         $zero, -0x4($v0)
    /* 1D9C4 8001CDC4 1443FFFB */  bne        $v0, $v1, .L8001CDB4
    /* 1D9C8 8001CDC8 AC40FFF0 */   sw        $zero, -0x10($v0)
    /* 1D9CC 8001CDCC 8FBF0034 */  lw         $ra, 0x34($sp)
    /* 1D9D0 8001CDD0 8FB00028 */  lw         $s0, 0x28($sp)
    /* 1D9D4 8001CDD4 8FB1002C */  lw         $s1, 0x2C($sp)
    /* 1D9D8 8001CDD8 8FB20030 */  lw         $s2, 0x30($sp)
    /* 1D9DC 8001CDDC 03E00008 */  jr         $ra
    /* 1D9E0 8001CDE0 27BD0038 */   addiu     $sp, $sp, 0x38
endlabel lightInit

/* Fades the general light colour to a new one, or back. */
glabel lightFadeColour
    /* 1D9E4 8001CDE4 AFA50004 */  sw         $a1, 0x4($sp)
    /* 1D9E8 8001CDE8 30AE00FF */  andi       $t6, $a1, 0xFF
    /* 1D9EC 8001CDEC AFA60008 */  sw         $a2, 0x8($sp)
    /* 1D9F0 8001CDF0 30CF00FF */  andi       $t7, $a2, 0xFF
    /* 1D9F4 8001CDF4 AFA7000C */  sw         $a3, 0xC($sp)
    /* 1D9F8 8001CDF8 30F800FF */  andi       $t8, $a3, 0xFF
    /* 1D9FC 8001CDFC 03003825 */  or         $a3, $t8, $zero
    /* 1DA00 8001CE00 01E03025 */  or         $a2, $t7, $zero
    /* 1DA04 8001CE04 01C02825 */  or         $a1, $t6, $zero
    /* 1DA08 8001CE08 AFA40000 */  sw         $a0, 0x0($sp)
    /* 1DA0C 8001CE0C 24030001 */  addiu      $v1, $zero, 0x1
    /* 1DA10 8001CE10 93A80013 */  lbu        $t0, 0x13($sp)
    /* 1DA14 8001CE14 3C028009 */  lui        $v0, %hi(D_80090C98)
    /* 1DA18 8001CE18 24420C98 */  addiu      $v0, $v0, %lo(D_80090C98)
    /* 1DA1C 8001CE1C 1468002E */  bne        $v1, $t0, .L8001CED8
    /* 1DA20 8001CE20 3C048009 */   lui       $a0, %hi(D_80090C60)
    /* 1DA24 8001CE24 44872000 */  mtc1       $a3, $f4
    /* 1DA28 8001CE28 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 1DA2C 8001CE2C 44811000 */  mtc1       $at, $f2
    /* 1DA30 8001CE30 24840C60 */  addiu      $a0, $a0, %lo(D_80090C60)
    /* 1DA34 8001CE34 04E10005 */  bgez       $a3, .L8001CE4C
    /* 1DA38 8001CE38 468021A0 */   cvt.s.w   $f6, $f4
    /* 1DA3C 8001CE3C 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 1DA40 8001CE40 44814000 */  mtc1       $at, $f8
    /* 1DA44 8001CE44 00000000 */  nop
    /* 1DA48 8001CE48 46083180 */  add.s      $f6, $f6, $f8
  .L8001CE4C:
    /* 1DA4C 8001CE4C 46061283 */  div.s      $f10, $f2, $f6
    /* 1DA50 8001CE50 3C018009 */  lui        $at, %hi(D_80090C64)
    /* 1DA54 8001CE54 44808000 */  mtc1       $zero, $f16
    /* 1DA58 8001CE58 3C03800B */  lui        $v1, %hi(D_800B1830)
    /* 1DA5C 8001CE5C 3C07800B */  lui        $a3, %hi(D_800B1832)
    /* 1DA60 8001CE60 E42A0C64 */  swc1       $f10, %lo(D_80090C64)($at)
    /* 1DA64 8001CE64 90590000 */  lbu        $t9, 0x0($v0)
    /* 1DA68 8001CE68 E4900000 */  swc1       $f16, 0x0($a0)
    /* 1DA6C 8001CE6C 3C018009 */  lui        $at, %hi(D_80090C80)
    /* 1DA70 8001CE70 1720000F */  bnez       $t9, .L8001CEB0
    /* 1DA74 8001CE74 3C04800B */   lui       $a0, %hi(D_800B1831)
    /* 1DA78 8001CE78 90631830 */  lbu        $v1, %lo(D_800B1830)($v1)
    /* 1DA7C 8001CE7C 90841831 */  lbu        $a0, %lo(D_800B1831)($a0)
    /* 1DA80 8001CE80 90E71832 */  lbu        $a3, %lo(D_800B1832)($a3)
    /* 1DA84 8001CE84 A0230C80 */  sb         $v1, %lo(D_80090C80)($at)
    /* 1DA88 8001CE88 3C018009 */  lui        $at, %hi(D_80090C84)
    /* 1DA8C 8001CE8C A0240C84 */  sb         $a0, %lo(D_80090C84)($at)
    /* 1DA90 8001CE90 3C018009 */  lui        $at, %hi(D_80090C88)
    /* 1DA94 8001CE94 A0270C88 */  sb         $a3, %lo(D_80090C88)($at)
    /* 1DA98 8001CE98 3C018009 */  lui        $at, %hi(D_80090C68)
    /* 1DA9C 8001CE9C A0230C68 */  sb         $v1, %lo(D_80090C68)($at)
    /* 1DAA0 8001CEA0 3C018009 */  lui        $at, %hi(D_80090C6C)
    /* 1DAA4 8001CEA4 A0240C6C */  sb         $a0, %lo(D_80090C6C)($at)
    /* 1DAA8 8001CEA8 3C018009 */  lui        $at, %hi(D_80090C70)
    /* 1DAAC 8001CEAC A0270C70 */  sb         $a3, %lo(D_80090C70)($at)
  .L8001CEB0:
    /* 1DAB0 8001CEB0 93AA0003 */  lbu        $t2, 0x3($sp)
    /* 1DAB4 8001CEB4 3C018009 */  lui        $at, %hi(D_80090C74)
    /* 1DAB8 8001CEB8 240B0001 */  addiu      $t3, $zero, 0x1
    /* 1DABC 8001CEBC A02A0C74 */  sb         $t2, %lo(D_80090C74)($at)
    /* 1DAC0 8001CEC0 3C018009 */  lui        $at, %hi(D_80090C78)
    /* 1DAC4 8001CEC4 A0250C78 */  sb         $a1, %lo(D_80090C78)($at)
    /* 1DAC8 8001CEC8 3C018009 */  lui        $at, %hi(D_80090C7C)
    /* 1DACC 8001CECC A0260C7C */  sb         $a2, %lo(D_80090C7C)($at)
    /* 1DAD0 8001CED0 03E00008 */  jr         $ra
    /* 1DAD4 8001CED4 A04B0000 */   sb        $t3, 0x0($v0)
  .L8001CED8:
    /* 1DAD8 8001CED8 150000C0 */  bnez       $t0, .L8001D1DC
    /* 1DADC 8001CEDC 3C028009 */   lui       $v0, %hi(D_80090C98)
    /* 1DAE0 8001CEE0 24420C98 */  addiu      $v0, $v0, %lo(D_80090C98)
    /* 1DAE4 8001CEE4 90450000 */  lbu        $a1, 0x0($v0)
    /* 1DAE8 8001CEE8 3C048009 */  lui        $a0, %hi(D_80090C60)
    /* 1DAEC 8001CEEC 24840C60 */  addiu      $a0, $a0, %lo(D_80090C60)
    /* 1DAF0 8001CEF0 10650002 */  beq        $v1, $a1, .L8001CEFC
    /* 1DAF4 8001CEF4 24010003 */   addiu     $at, $zero, 0x3
    /* 1DAF8 8001CEF8 14A100B8 */  bne        $a1, $at, .L8001D1DC
  .L8001CEFC:
    /* 1DAFC 8001CEFC 3C013F80 */   lui       $at, (0x3F800000 >> 16)
    /* 1DB00 8001CF00 44811000 */  mtc1       $at, $f2
    /* 1DB04 8001CF04 C4800000 */  lwc1       $f0, 0x0($a0)
    /* 1DB08 8001CF08 3C068009 */  lui        $a2, %hi(D_80090C80)
    /* 1DB0C 8001CF0C 3C0C8009 */  lui        $t4, %hi(D_80090C74)
    /* 1DB10 8001CF10 4602003E */  c.le.s     $f0, $f2
    /* 1DB14 8001CF14 3C188009 */  lui        $t8, %hi(D_80090C78)
    /* 1DB18 8001CF18 450200B1 */  bc1fl      .L8001D1E0
    /* 1DB1C 8001CF1C 3C013F80 */   lui       $at, (0x3F800000 >> 16)
    /* 1DB20 8001CF20 90C60C80 */  lbu        $a2, %lo(D_80090C80)($a2)
    /* 1DB24 8001CF24 3C09800B */  lui        $t1, %hi(D_800B1847)
    /* 1DB28 8001CF28 25291847 */  addiu      $t1, $t1, %lo(D_800B1847)
    /* 1DB2C 8001CF2C 44869000 */  mtc1       $a2, $f18
    /* 1DB30 8001CF30 3C078009 */  lui        $a3, %hi(D_80090C84)
    /* 1DB34 8001CF34 04C10005 */  bgez       $a2, .L8001CF4C
    /* 1DB38 8001CF38 46809120 */   cvt.s.w   $f4, $f18
    /* 1DB3C 8001CF3C 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 1DB40 8001CF40 44814000 */  mtc1       $at, $f8
    /* 1DB44 8001CF44 00000000 */  nop
    /* 1DB48 8001CF48 46082100 */  add.s      $f4, $f4, $f8
  .L8001CF4C:
    /* 1DB4C 8001CF4C 918C0C74 */  lbu        $t4, %lo(D_80090C74)($t4)
    /* 1DB50 8001CF50 240F0001 */  addiu      $t7, $zero, 0x1
    /* 1DB54 8001CF54 3C014F00 */  lui        $at, (0x4F000000 >> 16)
    /* 1DB58 8001CF58 01866823 */  subu       $t5, $t4, $a2
    /* 1DB5C 8001CF5C 448D3000 */  mtc1       $t5, $f6
    /* 1DB60 8001CF60 3C0C8009 */  lui        $t4, %hi(D_80090C7C)
    /* 1DB64 8001CF64 3C088009 */  lui        $t0, %hi(D_80090C88)
    /* 1DB68 8001CF68 468032A0 */  cvt.s.w    $f10, $f6
    /* 1DB6C 8001CF6C 460A0402 */  mul.s      $f16, $f0, $f10
    /* 1DB70 8001CF70 46102480 */  add.s      $f18, $f4, $f16
    /* 1DB74 8001CF74 444EF800 */  cfc1       $t6, $31
    /* 1DB78 8001CF78 44CFF800 */  ctc1       $t7, $31
    /* 1DB7C 8001CF7C 00000000 */  nop
    /* 1DB80 8001CF80 46009224 */  cvt.w.s    $f8, $f18
    /* 1DB84 8001CF84 444FF800 */  cfc1       $t7, $31
    /* 1DB88 8001CF88 00000000 */  nop
    /* 1DB8C 8001CF8C 31EF0078 */  andi       $t7, $t7, 0x78
    /* 1DB90 8001CF90 51E00013 */  beql       $t7, $zero, .L8001CFE0
    /* 1DB94 8001CF94 440F4000 */   mfc1      $t7, $f8
    /* 1DB98 8001CF98 44814000 */  mtc1       $at, $f8
    /* 1DB9C 8001CF9C 240F0001 */  addiu      $t7, $zero, 0x1
    /* 1DBA0 8001CFA0 46089201 */  sub.s      $f8, $f18, $f8
    /* 1DBA4 8001CFA4 44CFF800 */  ctc1       $t7, $31
    /* 1DBA8 8001CFA8 00000000 */  nop
    /* 1DBAC 8001CFAC 46004224 */  cvt.w.s    $f8, $f8
    /* 1DBB0 8001CFB0 444FF800 */  cfc1       $t7, $31
    /* 1DBB4 8001CFB4 00000000 */  nop
    /* 1DBB8 8001CFB8 31EF0078 */  andi       $t7, $t7, 0x78
    /* 1DBBC 8001CFBC 15E00005 */  bnez       $t7, .L8001CFD4
    /* 1DBC0 8001CFC0 00000000 */   nop
    /* 1DBC4 8001CFC4 440F4000 */  mfc1       $t7, $f8
    /* 1DBC8 8001CFC8 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 1DBCC 8001CFCC 10000007 */  b          .L8001CFEC
    /* 1DBD0 8001CFD0 01E17825 */   or        $t7, $t7, $at
  .L8001CFD4:
    /* 1DBD4 8001CFD4 10000005 */  b          .L8001CFEC
    /* 1DBD8 8001CFD8 240FFFFF */   addiu     $t7, $zero, -0x1
    /* 1DBDC 8001CFDC 440F4000 */  mfc1       $t7, $f8
  .L8001CFE0:
    /* 1DBE0 8001CFE0 00000000 */  nop
    /* 1DBE4 8001CFE4 05E0FFFB */  bltz       $t7, .L8001CFD4
    /* 1DBE8 8001CFE8 00000000 */   nop
  .L8001CFEC:
    /* 1DBEC 8001CFEC 90E70C84 */  lbu        $a3, %lo(D_80090C84)($a3)
    /* 1DBF0 8001CFF0 44CEF800 */  ctc1       $t6, $31
    /* 1DBF4 8001CFF4 3C018009 */  lui        $at, %hi(D_80090C68)
    /* 1DBF8 8001CFF8 44873000 */  mtc1       $a3, $f6
    /* 1DBFC 8001CFFC A02F0C68 */  sb         $t7, %lo(D_80090C68)($at)
    /* 1DC00 8001D000 04E10005 */  bgez       $a3, .L8001D018
    /* 1DC04 8001D004 468032A0 */   cvt.s.w   $f10, $f6
    /* 1DC08 8001D008 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 1DC0C 8001D00C 44812000 */  mtc1       $at, $f4
    /* 1DC10 8001D010 00000000 */  nop
    /* 1DC14 8001D014 46045280 */  add.s      $f10, $f10, $f4
  .L8001D018:
    /* 1DC18 8001D018 93180C78 */  lbu        $t8, %lo(D_80090C78)($t8)
    /* 1DC1C 8001D01C 240B0001 */  addiu      $t3, $zero, 0x1
    /* 1DC20 8001D020 3C014F00 */  lui        $at, (0x4F000000 >> 16)
    /* 1DC24 8001D024 0307C823 */  subu       $t9, $t8, $a3
    /* 1DC28 8001D028 44998000 */  mtc1       $t9, $f16
    /* 1DC2C 8001D02C 00000000 */  nop
    /* 1DC30 8001D030 468084A0 */  cvt.s.w    $f18, $f16
    /* 1DC34 8001D034 46120202 */  mul.s      $f8, $f0, $f18
    /* 1DC38 8001D038 46085180 */  add.s      $f6, $f10, $f8
    /* 1DC3C 8001D03C 444AF800 */  cfc1       $t2, $31
    /* 1DC40 8001D040 44CBF800 */  ctc1       $t3, $31
    /* 1DC44 8001D044 00000000 */  nop
    /* 1DC48 8001D048 46003124 */  cvt.w.s    $f4, $f6
    /* 1DC4C 8001D04C 444BF800 */  cfc1       $t3, $31
    /* 1DC50 8001D050 00000000 */  nop
    /* 1DC54 8001D054 316B0078 */  andi       $t3, $t3, 0x78
    /* 1DC58 8001D058 51600013 */  beql       $t3, $zero, .L8001D0A8
    /* 1DC5C 8001D05C 440B2000 */   mfc1      $t3, $f4
    /* 1DC60 8001D060 44812000 */  mtc1       $at, $f4
    /* 1DC64 8001D064 240B0001 */  addiu      $t3, $zero, 0x1
    /* 1DC68 8001D068 46043101 */  sub.s      $f4, $f6, $f4
    /* 1DC6C 8001D06C 44CBF800 */  ctc1       $t3, $31
    /* 1DC70 8001D070 00000000 */  nop
    /* 1DC74 8001D074 46002124 */  cvt.w.s    $f4, $f4
    /* 1DC78 8001D078 444BF800 */  cfc1       $t3, $31
    /* 1DC7C 8001D07C 00000000 */  nop
    /* 1DC80 8001D080 316B0078 */  andi       $t3, $t3, 0x78
    /* 1DC84 8001D084 15600005 */  bnez       $t3, .L8001D09C
    /* 1DC88 8001D088 00000000 */   nop
    /* 1DC8C 8001D08C 440B2000 */  mfc1       $t3, $f4
    /* 1DC90 8001D090 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 1DC94 8001D094 10000007 */  b          .L8001D0B4
    /* 1DC98 8001D098 01615825 */   or        $t3, $t3, $at
  .L8001D09C:
    /* 1DC9C 8001D09C 10000005 */  b          .L8001D0B4
    /* 1DCA0 8001D0A0 240BFFFF */   addiu     $t3, $zero, -0x1
    /* 1DCA4 8001D0A4 440B2000 */  mfc1       $t3, $f4
  .L8001D0A8:
    /* 1DCA8 8001D0A8 00000000 */  nop
    /* 1DCAC 8001D0AC 0560FFFB */  bltz       $t3, .L8001D09C
    /* 1DCB0 8001D0B0 00000000 */   nop
  .L8001D0B4:
    /* 1DCB4 8001D0B4 91080C88 */  lbu        $t0, %lo(D_80090C88)($t0)
    /* 1DCB8 8001D0B8 44CAF800 */  ctc1       $t2, $31
    /* 1DCBC 8001D0BC 3C018009 */  lui        $at, %hi(D_80090C6C)
    /* 1DCC0 8001D0C0 44888000 */  mtc1       $t0, $f16
    /* 1DCC4 8001D0C4 A02B0C6C */  sb         $t3, %lo(D_80090C6C)($at)
    /* 1DCC8 8001D0C8 05010005 */  bgez       $t0, .L8001D0E0
    /* 1DCCC 8001D0CC 468084A0 */   cvt.s.w   $f18, $f16
    /* 1DCD0 8001D0D0 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 1DCD4 8001D0D4 44815000 */  mtc1       $at, $f10
    /* 1DCD8 8001D0D8 00000000 */  nop
    /* 1DCDC 8001D0DC 460A9480 */  add.s      $f18, $f18, $f10
  .L8001D0E0:
    /* 1DCE0 8001D0E0 918C0C7C */  lbu        $t4, %lo(D_80090C7C)($t4)
    /* 1DCE4 8001D0E4 240F0001 */  addiu      $t7, $zero, 0x1
    /* 1DCE8 8001D0E8 3C014F00 */  lui        $at, (0x4F000000 >> 16)
    /* 1DCEC 8001D0EC 01886823 */  subu       $t5, $t4, $t0
    /* 1DCF0 8001D0F0 448D4000 */  mtc1       $t5, $f8
    /* 1DCF4 8001D0F4 00000000 */  nop
    /* 1DCF8 8001D0F8 468041A0 */  cvt.s.w    $f6, $f8
    /* 1DCFC 8001D0FC 46060102 */  mul.s      $f4, $f0, $f6
    /* 1DD00 8001D100 46049400 */  add.s      $f16, $f18, $f4
    /* 1DD04 8001D104 444EF800 */  cfc1       $t6, $31
    /* 1DD08 8001D108 44CFF800 */  ctc1       $t7, $31
    /* 1DD0C 8001D10C 00000000 */  nop
    /* 1DD10 8001D110 460082A4 */  cvt.w.s    $f10, $f16
    /* 1DD14 8001D114 444FF800 */  cfc1       $t7, $31
    /* 1DD18 8001D118 00000000 */  nop
    /* 1DD1C 8001D11C 31EF0078 */  andi       $t7, $t7, 0x78
    /* 1DD20 8001D120 51E00013 */  beql       $t7, $zero, .L8001D170
    /* 1DD24 8001D124 440F5000 */   mfc1      $t7, $f10
    /* 1DD28 8001D128 44815000 */  mtc1       $at, $f10
    /* 1DD2C 8001D12C 240F0001 */  addiu      $t7, $zero, 0x1
    /* 1DD30 8001D130 460A8281 */  sub.s      $f10, $f16, $f10
    /* 1DD34 8001D134 44CFF800 */  ctc1       $t7, $31
    /* 1DD38 8001D138 00000000 */  nop
    /* 1DD3C 8001D13C 460052A4 */  cvt.w.s    $f10, $f10
    /* 1DD40 8001D140 444FF800 */  cfc1       $t7, $31
    /* 1DD44 8001D144 00000000 */  nop
    /* 1DD48 8001D148 31EF0078 */  andi       $t7, $t7, 0x78
    /* 1DD4C 8001D14C 15E00005 */  bnez       $t7, .L8001D164
    /* 1DD50 8001D150 00000000 */   nop
    /* 1DD54 8001D154 440F5000 */  mfc1       $t7, $f10
    /* 1DD58 8001D158 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 1DD5C 8001D15C 10000007 */  b          .L8001D17C
    /* 1DD60 8001D160 01E17825 */   or        $t7, $t7, $at
  .L8001D164:
    /* 1DD64 8001D164 10000005 */  b          .L8001D17C
    /* 1DD68 8001D168 240FFFFF */   addiu     $t7, $zero, -0x1
    /* 1DD6C 8001D16C 440F5000 */  mfc1       $t7, $f10
  .L8001D170:
    /* 1DD70 8001D170 00000000 */  nop
    /* 1DD74 8001D174 05E0FFFB */  bltz       $t7, .L8001D164
    /* 1DD78 8001D178 00000000 */   nop
  .L8001D17C:
    /* 1DD7C 8001D17C 3C018009 */  lui        $at, %hi(D_80090C70)
    /* 1DD80 8001D180 A02F0C70 */  sb         $t7, %lo(D_80090C70)($at)
    /* 1DD84 8001D184 3C018009 */  lui        $at, %hi(D_80090C64)
    /* 1DD88 8001D188 44CEF800 */  ctc1       $t6, $31
    /* 1DD8C 8001D18C C4280C64 */  lwc1       $f8, %lo(D_80090C64)($at)
    /* 1DD90 8001D190 24180001 */  addiu      $t8, $zero, 0x1
    /* 1DD94 8001D194 A1380000 */  sb         $t8, 0x0($t1)
    /* 1DD98 8001D198 46080180 */  add.s      $f6, $f0, $f8
    /* 1DD9C 8001D19C E4860000 */  swc1       $f6, 0x0($a0)
    /* 1DDA0 8001D1A0 C4920000 */  lwc1       $f18, 0x0($a0)
    /* 1DDA4 8001D1A4 4612103C */  c.lt.s     $f2, $f18
    /* 1DDA8 8001D1A8 00000000 */  nop
    /* 1DDAC 8001D1AC 4500003C */  bc1f       .L8001D2A0
    /* 1DDB0 8001D1B0 00000000 */   nop
    /* 1DDB4 8001D1B4 14650004 */  bne        $v1, $a1, .L8001D1C8
    /* 1DDB8 8001D1B8 A1200000 */   sb        $zero, 0x0($t1)
    /* 1DDBC 8001D1BC 24190002 */  addiu      $t9, $zero, 0x2
    /* 1DDC0 8001D1C0 03E00008 */  jr         $ra
    /* 1DDC4 8001D1C4 A0590000 */   sb        $t9, 0x0($v0)
  .L8001D1C8:
    /* 1DDC8 8001D1C8 24010003 */  addiu      $at, $zero, 0x3
    /* 1DDCC 8001D1CC 14A10034 */  bne        $a1, $at, .L8001D2A0
    /* 1DDD0 8001D1D0 00000000 */   nop
    /* 1DDD4 8001D1D4 03E00008 */  jr         $ra
    /* 1DDD8 8001D1D8 A0400000 */   sb        $zero, 0x0($v0)
  .L8001D1DC:
    /* 1DDDC 8001D1DC 3C013F80 */  lui        $at, (0x3F800000 >> 16)
  .L8001D1E0:
    /* 1DDE0 8001D1E0 44811000 */  mtc1       $at, $f2
    /* 1DDE4 8001D1E4 3C028009 */  lui        $v0, %hi(D_80090C98)
    /* 1DDE8 8001D1E8 3C048009 */  lui        $a0, %hi(D_80090C60)
    /* 1DDEC 8001D1EC 24010003 */  addiu      $at, $zero, 0x3
    /* 1DDF0 8001D1F0 24840C60 */  addiu      $a0, $a0, %lo(D_80090C60)
    /* 1DDF4 8001D1F4 1501002A */  bne        $t0, $at, .L8001D2A0
    /* 1DDF8 8001D1F8 24420C98 */   addiu     $v0, $v0, %lo(D_80090C98)
    /* 1DDFC 8001D1FC 904A0000 */  lbu        $t2, 0x0($v0)
    /* 1DE00 8001D200 11400027 */  beqz       $t2, .L8001D2A0
    /* 1DE04 8001D204 00000000 */   nop
    /* 1DE08 8001D208 44872000 */  mtc1       $a3, $f4
    /* 1DE0C 8001D20C 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 1DE10 8001D210 04E10004 */  bgez       $a3, .L8001D224
    /* 1DE14 8001D214 46802420 */   cvt.s.w   $f16, $f4
    /* 1DE18 8001D218 44815000 */  mtc1       $at, $f10
    /* 1DE1C 8001D21C 00000000 */  nop
    /* 1DE20 8001D220 460A8400 */  add.s      $f16, $f16, $f10
  .L8001D224:
    /* 1DE24 8001D224 46101203 */  div.s      $f8, $f2, $f16
    /* 1DE28 8001D228 44803000 */  mtc1       $zero, $f6
    /* 1DE2C 8001D22C 3C018009 */  lui        $at, %hi(D_80090C64)
    /* 1DE30 8001D230 3C0B8009 */  lui        $t3, %hi(D_80090C8C)
    /* 1DE34 8001D234 3C0C8009 */  lui        $t4, %hi(D_80090C90)
    /* 1DE38 8001D238 3C0D8009 */  lui        $t5, %hi(D_80090C94)
    /* 1DE3C 8001D23C 3C0E8009 */  lui        $t6, %hi(D_80090C68)
    /* 1DE40 8001D240 3C0F8009 */  lui        $t7, %hi(D_80090C6C)
    /* 1DE44 8001D244 3C188009 */  lui        $t8, %hi(D_80090C70)
    /* 1DE48 8001D248 24190003 */  addiu      $t9, $zero, 0x3
    /* 1DE4C 8001D24C E4280C64 */  swc1       $f8, %lo(D_80090C64)($at)
    /* 1DE50 8001D250 E4860000 */  swc1       $f6, 0x0($a0)
    /* 1DE54 8001D254 916B0C8C */  lbu        $t3, %lo(D_80090C8C)($t3)
    /* 1DE58 8001D258 918C0C90 */  lbu        $t4, %lo(D_80090C90)($t4)
    /* 1DE5C 8001D25C 3C018009 */  lui        $at, %hi(D_80090C74)
    /* 1DE60 8001D260 A02B0C74 */  sb         $t3, %lo(D_80090C74)($at)
    /* 1DE64 8001D264 91AD0C94 */  lbu        $t5, %lo(D_80090C94)($t5)
    /* 1DE68 8001D268 3C018009 */  lui        $at, %hi(D_80090C78)
    /* 1DE6C 8001D26C A02C0C78 */  sb         $t4, %lo(D_80090C78)($at)
    /* 1DE70 8001D270 91CE0C68 */  lbu        $t6, %lo(D_80090C68)($t6)
    /* 1DE74 8001D274 3C018009 */  lui        $at, %hi(D_80090C7C)
    /* 1DE78 8001D278 A02D0C7C */  sb         $t5, %lo(D_80090C7C)($at)
    /* 1DE7C 8001D27C 91EF0C6C */  lbu        $t7, %lo(D_80090C6C)($t7)
    /* 1DE80 8001D280 3C018009 */  lui        $at, %hi(D_80090C80)
    /* 1DE84 8001D284 A02E0C80 */  sb         $t6, %lo(D_80090C80)($at)
    /* 1DE88 8001D288 93180C70 */  lbu        $t8, %lo(D_80090C70)($t8)
    /* 1DE8C 8001D28C 3C018009 */  lui        $at, %hi(D_80090C84)
    /* 1DE90 8001D290 A02F0C84 */  sb         $t7, %lo(D_80090C84)($at)
    /* 1DE94 8001D294 3C018009 */  lui        $at, %hi(D_80090C88)
    /* 1DE98 8001D298 A0380C88 */  sb         $t8, %lo(D_80090C88)($at)
    /* 1DE9C 8001D29C A0590000 */  sb         $t9, 0x0($v0)
  .L8001D2A0:
    /* 1DEA0 8001D2A0 03E00008 */  jr         $ra
    /* 1DEA4 8001D2A4 00000000 */   nop
endlabel lightFadeColour

/* Fills a 256-step ramp from black to a colour. */
glabel lightMakeRamp
    /* 1DEA8 8001D2A8 AFA40000 */  sw         $a0, 0x0($sp)
    /* 1DEAC 8001D2AC 308E00FF */  andi       $t6, $a0, 0xFF
    /* 1DEB0 8001D2B0 AFA50004 */  sw         $a1, 0x4($sp)
    /* 1DEB4 8001D2B4 30AF00FF */  andi       $t7, $a1, 0xFF
    /* 1DEB8 8001D2B8 AFA60008 */  sw         $a2, 0x8($sp)
    /* 1DEBC 8001D2BC 30D800FF */  andi       $t8, $a2, 0xFF
    /* 1DEC0 8001D2C0 03003025 */  or         $a2, $t8, $zero
    /* 1DEC4 8001D2C4 01E02825 */  or         $a1, $t7, $zero
    /* 1DEC8 8001D2C8 01C02025 */  or         $a0, $t6, $zero
    /* 1DECC 8001D2CC 24E70001 */  addiu      $a3, $a3, 0x1
    /* 1DED0 8001D2D0 14E00014 */  bnez       $a3, .L8001D324
    /* 1DED4 8001D2D4 3C198009 */   lui       $t9, %hi(D_80090D18)
    /* 1DED8 8001D2D8 93390D18 */  lbu        $t9, %lo(D_80090D18)($t9)
    /* 1DEDC 8001D2DC 3C0C8009 */  lui        $t4, %hi(D_80090D1C)
    /* 1DEE0 8001D2E0 3C018009 */  lui        $at, %hi(D_80090D18)
    /* 1DEE4 8001D2E4 14990008 */  bne        $a0, $t9, .L8001D308
    /* 1DEE8 8001D2E8 240E0001 */   addiu     $t6, $zero, 0x1
    /* 1DEEC 8001D2EC 918C0D1C */  lbu        $t4, %lo(D_80090D1C)($t4)
    /* 1DEF0 8001D2F0 3C0D8009 */  lui        $t5, %hi(D_80090D20)
    /* 1DEF4 8001D2F4 14AC0004 */  bne        $a1, $t4, .L8001D308
    /* 1DEF8 8001D2F8 00000000 */   nop
    /* 1DEFC 8001D2FC 91AD0D20 */  lbu        $t5, %lo(D_80090D20)($t5)
    /* 1DF00 8001D300 10CD008F */  beq        $a2, $t5, .L8001D540
    /* 1DF04 8001D304 00000000 */   nop
  .L8001D308:
    /* 1DF08 8001D308 A0240D18 */  sb         $a0, %lo(D_80090D18)($at)
    /* 1DF0C 8001D30C 3C018009 */  lui        $at, %hi(D_80090D1C)
    /* 1DF10 8001D310 A0250D1C */  sb         $a1, %lo(D_80090D1C)($at)
    /* 1DF14 8001D314 3C018009 */  lui        $at, %hi(D_80090D20)
    /* 1DF18 8001D318 A0260D20 */  sb         $a2, %lo(D_80090D20)($at)
    /* 1DF1C 8001D31C 3C01800B */  lui        $at, %hi(D_800B1847)
    /* 1DF20 8001D320 A02E1847 */  sb         $t6, %lo(D_800B1847)($at)
  .L8001D324:
    /* 1DF24 8001D324 00074880 */  sll        $t1, $a3, 2
    /* 1DF28 8001D328 01274823 */  subu       $t1, $t1, $a3
    /* 1DF2C 8001D32C 3C07800B */  lui        $a3, %hi(D_800B1848)
    /* 1DF30 8001D330 00094A00 */  sll        $t1, $t1, 8
    /* 1DF34 8001D334 24E71848 */  addiu      $a3, $a3, %lo(D_800B1848)
    /* 1DF38 8001D338 00005025 */  or         $t2, $zero, $zero
    /* 1DF3C 8001D33C 00801025 */  or         $v0, $a0, $zero
    /* 1DF40 8001D340 00A01825 */  or         $v1, $a1, $zero
    /* 1DF44 8001D344 00C04025 */  or         $t0, $a2, $zero
    /* 1DF48 8001D348 240B0100 */  addiu      $t3, $zero, 0x100
  .L8001D34C:
    /* 1DF4C 8001D34C 004A0019 */  multu      $v0, $t2
    /* 1DF50 8001D350 8CF90000 */  lw         $t9, 0x0($a3)
    /* 1DF54 8001D354 25440001 */  addiu      $a0, $t2, 0x1
    /* 1DF58 8001D358 25450002 */  addiu      $a1, $t2, 0x2
    /* 1DF5C 8001D35C 03296021 */  addu       $t4, $t9, $t1
    /* 1DF60 8001D360 25290001 */  addiu      $t1, $t1, 0x1
    /* 1DF64 8001D364 25460003 */  addiu      $a2, $t2, 0x3
    /* 1DF68 8001D368 00007812 */  mflo       $t7
    /* 1DF6C 8001D36C 05E10003 */  bgez       $t7, .L8001D37C
    /* 1DF70 8001D370 000FC203 */   sra       $t8, $t7, 8
    /* 1DF74 8001D374 25E100FF */  addiu      $at, $t7, 0xFF
    /* 1DF78 8001D378 0001C203 */  sra        $t8, $at, 8
  .L8001D37C:
    /* 1DF7C 8001D37C 006A0019 */  multu      $v1, $t2
    /* 1DF80 8001D380 A1980000 */  sb         $t8, 0x0($t4)
    /* 1DF84 8001D384 8CEF0000 */  lw         $t7, 0x0($a3)
    /* 1DF88 8001D388 01E9C821 */  addu       $t9, $t7, $t1
    /* 1DF8C 8001D38C 25290001 */  addiu      $t1, $t1, 0x1
    /* 1DF90 8001D390 00006812 */  mflo       $t5
    /* 1DF94 8001D394 05A10003 */  bgez       $t5, .L8001D3A4
    /* 1DF98 8001D398 000D7203 */   sra       $t6, $t5, 8
    /* 1DF9C 8001D39C 25A100FF */  addiu      $at, $t5, 0xFF
    /* 1DFA0 8001D3A0 00017203 */  sra        $t6, $at, 8
  .L8001D3A4:
    /* 1DFA4 8001D3A4 010A0019 */  multu      $t0, $t2
    /* 1DFA8 8001D3A8 A32E0000 */  sb         $t6, 0x0($t9)
    /* 1DFAC 8001D3AC 8CED0000 */  lw         $t5, 0x0($a3)
    /* 1DFB0 8001D3B0 254A0004 */  addiu      $t2, $t2, 0x4
    /* 1DFB4 8001D3B4 01A97821 */  addu       $t7, $t5, $t1
    /* 1DFB8 8001D3B8 25290001 */  addiu      $t1, $t1, 0x1
    /* 1DFBC 8001D3BC 0000C012 */  mflo       $t8
    /* 1DFC0 8001D3C0 07010003 */  bgez       $t8, .L8001D3D0
    /* 1DFC4 8001D3C4 00186203 */   sra       $t4, $t8, 8
    /* 1DFC8 8001D3C8 270100FF */  addiu      $at, $t8, 0xFF
    /* 1DFCC 8001D3CC 00016203 */  sra        $t4, $at, 8
  .L8001D3D0:
    /* 1DFD0 8001D3D0 00440019 */  multu      $v0, $a0
    /* 1DFD4 8001D3D4 A1EC0000 */  sb         $t4, 0x0($t7)
    /* 1DFD8 8001D3D8 8CF80000 */  lw         $t8, 0x0($a3)
    /* 1DFDC 8001D3DC 03096821 */  addu       $t5, $t8, $t1
    /* 1DFE0 8001D3E0 25290001 */  addiu      $t1, $t1, 0x1
    /* 1DFE4 8001D3E4 00007012 */  mflo       $t6
    /* 1DFE8 8001D3E8 05C10003 */  bgez       $t6, .L8001D3F8
    /* 1DFEC 8001D3EC 000ECA03 */   sra       $t9, $t6, 8
    /* 1DFF0 8001D3F0 25C100FF */  addiu      $at, $t6, 0xFF
    /* 1DFF4 8001D3F4 0001CA03 */  sra        $t9, $at, 8
  .L8001D3F8:
    /* 1DFF8 8001D3F8 00640019 */  multu      $v1, $a0
    /* 1DFFC 8001D3FC A1B90000 */  sb         $t9, 0x0($t5)
    /* 1E000 8001D400 8CEE0000 */  lw         $t6, 0x0($a3)
    /* 1E004 8001D404 01C9C021 */  addu       $t8, $t6, $t1
    /* 1E008 8001D408 25290001 */  addiu      $t1, $t1, 0x1
    /* 1E00C 8001D40C 00006012 */  mflo       $t4
    /* 1E010 8001D410 05810003 */  bgez       $t4, .L8001D420
    /* 1E014 8001D414 000C7A03 */   sra       $t7, $t4, 8
    /* 1E018 8001D418 258100FF */  addiu      $at, $t4, 0xFF
    /* 1E01C 8001D41C 00017A03 */  sra        $t7, $at, 8
  .L8001D420:
    /* 1E020 8001D420 01040019 */  multu      $t0, $a0
    /* 1E024 8001D424 A30F0000 */  sb         $t7, 0x0($t8)
    /* 1E028 8001D428 8CEC0000 */  lw         $t4, 0x0($a3)
    /* 1E02C 8001D42C 01897021 */  addu       $t6, $t4, $t1
    /* 1E030 8001D430 25290001 */  addiu      $t1, $t1, 0x1
    /* 1E034 8001D434 0000C812 */  mflo       $t9
    /* 1E038 8001D438 07210003 */  bgez       $t9, .L8001D448
    /* 1E03C 8001D43C 00196A03 */   sra       $t5, $t9, 8
    /* 1E040 8001D440 272100FF */  addiu      $at, $t9, 0xFF
    /* 1E044 8001D444 00016A03 */  sra        $t5, $at, 8
  .L8001D448:
    /* 1E048 8001D448 00450019 */  multu      $v0, $a1
    /* 1E04C 8001D44C A1CD0000 */  sb         $t5, 0x0($t6)
    /* 1E050 8001D450 8CF90000 */  lw         $t9, 0x0($a3)
    /* 1E054 8001D454 03296021 */  addu       $t4, $t9, $t1
    /* 1E058 8001D458 25290001 */  addiu      $t1, $t1, 0x1
    /* 1E05C 8001D45C 00007812 */  mflo       $t7
    /* 1E060 8001D460 05E10003 */  bgez       $t7, .L8001D470
    /* 1E064 8001D464 000FC203 */   sra       $t8, $t7, 8
    /* 1E068 8001D468 25E100FF */  addiu      $at, $t7, 0xFF
    /* 1E06C 8001D46C 0001C203 */  sra        $t8, $at, 8
  .L8001D470:
    /* 1E070 8001D470 00650019 */  multu      $v1, $a1
    /* 1E074 8001D474 A1980000 */  sb         $t8, 0x0($t4)
    /* 1E078 8001D478 8CEF0000 */  lw         $t7, 0x0($a3)
    /* 1E07C 8001D47C 01E9C821 */  addu       $t9, $t7, $t1
    /* 1E080 8001D480 25290001 */  addiu      $t1, $t1, 0x1
    /* 1E084 8001D484 00006812 */  mflo       $t5
    /* 1E088 8001D488 05A10003 */  bgez       $t5, .L8001D498
    /* 1E08C 8001D48C 000D7203 */   sra       $t6, $t5, 8
    /* 1E090 8001D490 25A100FF */  addiu      $at, $t5, 0xFF
    /* 1E094 8001D494 00017203 */  sra        $t6, $at, 8
  .L8001D498:
    /* 1E098 8001D498 01050019 */  multu      $t0, $a1
    /* 1E09C 8001D49C A32E0000 */  sb         $t6, 0x0($t9)
    /* 1E0A0 8001D4A0 8CED0000 */  lw         $t5, 0x0($a3)
    /* 1E0A4 8001D4A4 01A97821 */  addu       $t7, $t5, $t1
    /* 1E0A8 8001D4A8 25290001 */  addiu      $t1, $t1, 0x1
    /* 1E0AC 8001D4AC 0000C012 */  mflo       $t8
    /* 1E0B0 8001D4B0 07010003 */  bgez       $t8, .L8001D4C0
    /* 1E0B4 8001D4B4 00186203 */   sra       $t4, $t8, 8
    /* 1E0B8 8001D4B8 270100FF */  addiu      $at, $t8, 0xFF
    /* 1E0BC 8001D4BC 00016203 */  sra        $t4, $at, 8
  .L8001D4C0:
    /* 1E0C0 8001D4C0 00460019 */  multu      $v0, $a2
    /* 1E0C4 8001D4C4 A1EC0000 */  sb         $t4, 0x0($t7)
    /* 1E0C8 8001D4C8 8CF80000 */  lw         $t8, 0x0($a3)
    /* 1E0CC 8001D4CC 03096821 */  addu       $t5, $t8, $t1
    /* 1E0D0 8001D4D0 25290001 */  addiu      $t1, $t1, 0x1
    /* 1E0D4 8001D4D4 00007012 */  mflo       $t6
    /* 1E0D8 8001D4D8 05C10003 */  bgez       $t6, .L8001D4E8
    /* 1E0DC 8001D4DC 000ECA03 */   sra       $t9, $t6, 8
    /* 1E0E0 8001D4E0 25C100FF */  addiu      $at, $t6, 0xFF
    /* 1E0E4 8001D4E4 0001CA03 */  sra        $t9, $at, 8
  .L8001D4E8:
    /* 1E0E8 8001D4E8 00660019 */  multu      $v1, $a2
    /* 1E0EC 8001D4EC A1B90000 */  sb         $t9, 0x0($t5)
    /* 1E0F0 8001D4F0 8CEE0000 */  lw         $t6, 0x0($a3)
    /* 1E0F4 8001D4F4 01C9C021 */  addu       $t8, $t6, $t1
    /* 1E0F8 8001D4F8 25290001 */  addiu      $t1, $t1, 0x1
    /* 1E0FC 8001D4FC 00006012 */  mflo       $t4
    /* 1E100 8001D500 05810003 */  bgez       $t4, .L8001D510
    /* 1E104 8001D504 000C7A03 */   sra       $t7, $t4, 8
    /* 1E108 8001D508 258100FF */  addiu      $at, $t4, 0xFF
    /* 1E10C 8001D50C 00017A03 */  sra        $t7, $at, 8
  .L8001D510:
    /* 1E110 8001D510 01060019 */  multu      $t0, $a2
    /* 1E114 8001D514 A30F0000 */  sb         $t7, 0x0($t8)
    /* 1E118 8001D518 8CEC0000 */  lw         $t4, 0x0($a3)
    /* 1E11C 8001D51C 01897021 */  addu       $t6, $t4, $t1
    /* 1E120 8001D520 25290001 */  addiu      $t1, $t1, 0x1
    /* 1E124 8001D524 0000C812 */  mflo       $t9
    /* 1E128 8001D528 07210003 */  bgez       $t9, .L8001D538
    /* 1E12C 8001D52C 00196A03 */   sra       $t5, $t9, 8
    /* 1E130 8001D530 272100FF */  addiu      $at, $t9, 0xFF
    /* 1E134 8001D534 00016A03 */  sra        $t5, $at, 8
  .L8001D538:
    /* 1E138 8001D538 154BFF84 */  bne        $t2, $t3, .L8001D34C
    /* 1E13C 8001D53C A1CD0000 */   sb        $t5, 0x0($t6)
  .L8001D540:
    /* 1E140 8001D540 03E00008 */  jr         $ra
    /* 1E144 8001D544 00000000 */   nop
endlabel lightMakeRamp

/* Fills a 256-step ramp between two colours. */
glabel lightMakeRamp2
    /* 1E148 8001D548 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 1E14C 8001D54C AFB00014 */  sw         $s0, 0x14($sp)
    /* 1E150 8001D550 AFA60020 */  sw         $a2, 0x20($sp)
    /* 1E154 8001D554 AFA70024 */  sw         $a3, 0x24($sp)
    /* 1E158 8001D558 30CE00FF */  andi       $t6, $a2, 0xFF
    /* 1E15C 8001D55C 30EF00FF */  andi       $t7, $a3, 0xFF
    /* 1E160 8001D560 01E03825 */  or         $a3, $t7, $zero
    /* 1E164 8001D564 01C03025 */  or         $a2, $t6, $zero
    /* 1E168 8001D568 309000FF */  andi       $s0, $a0, 0xFF
    /* 1E16C 8001D56C F7B60008 */  sdc1       $f22, 0x8($sp)
    /* 1E170 8001D570 F7B40000 */  sdc1       $f20, 0x0($sp)
    /* 1E174 8001D574 AFA40018 */  sw         $a0, 0x18($sp)
    /* 1E178 8001D578 AFA5001C */  sw         $a1, 0x1C($sp)
    /* 1E17C 8001D57C 8FB80030 */  lw         $t8, 0x30($sp)
    /* 1E180 8001D580 93AC0037 */  lbu        $t4, 0x37($sp)
    /* 1E184 8001D584 3C013B80 */  lui        $at, (0x3B800000 >> 16)
    /* 1E188 8001D588 27190001 */  addiu      $t9, $t8, 0x1
    /* 1E18C 8001D58C 00191880 */  sll        $v1, $t9, 2
    /* 1E190 8001D590 44810000 */  mtc1       $at, $f0
    /* 1E194 8001D594 00791823 */  subu       $v1, $v1, $t9
    /* 1E198 8001D598 AFB90030 */  sw         $t9, 0x30($sp)
    /* 1E19C 8001D59C 11800156 */  beqz       $t4, .L8001DAF8
    /* 1E1A0 8001D5A0 00031A00 */   sll       $v1, $v1, 8
    /* 1E1A4 8001D5A4 448C2000 */  mtc1       $t4, $f4
    /* 1E1A8 8001D5A8 3C0B800B */  lui        $t3, %hi(D_800B1848)
    /* 1E1AC 8001D5AC 256B1848 */  addiu      $t3, $t3, %lo(D_800B1848)
    /* 1E1B0 8001D5B0 05810005 */  bgez       $t4, .L8001D5C8
    /* 1E1B4 8001D5B4 468021A0 */   cvt.s.w   $f6, $f4
    /* 1E1B8 8001D5B8 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 1E1BC 8001D5BC 44814000 */  mtc1       $at, $f8
    /* 1E1C0 8001D5C0 00000000 */  nop
    /* 1E1C4 8001D5C4 46083180 */  add.s      $f6, $f6, $f8
  .L8001D5C8:
    /* 1E1C8 8001D5C8 8D640000 */  lw         $a0, 0x0($t3)
    /* 1E1CC 8001D5CC 3C01437F */  lui        $at, (0x437F0000 >> 16)
    /* 1E1D0 8001D5D0 44815000 */  mtc1       $at, $f10
    /* 1E1D4 8001D5D4 908D0000 */  lbu        $t5, 0x0($a0)
    /* 1E1D8 8001D5D8 44902000 */  mtc1       $s0, $f4
    /* 1E1DC 8001D5DC 02002825 */  or         $a1, $s0, $zero
    /* 1E1E0 8001D5E0 01B00019 */  multu      $t5, $s0
    /* 1E1E4 8001D5E4 93AD001F */  lbu        $t5, 0x1F($sp)
    /* 1E1E8 8001D5E8 460A3083 */  div.s      $f2, $f6, $f10
    /* 1E1EC 8001D5EC 00001012 */  mflo       $v0
    /* 1E1F0 8001D5F0 00027203 */  sra        $t6, $v0, 8
    /* 1E1F4 8001D5F4 05C10002 */  bgez       $t6, .L8001D600
    /* 1E1F8 8001D5F8 01C01025 */   or        $v0, $t6, $zero
    /* 1E1FC 8001D5FC 00001025 */  or         $v0, $zero, $zero
  .L8001D600:
    /* 1E200 8001D600 06010005 */  bgez       $s0, .L8001D618
    /* 1E204 8001D604 46802220 */   cvt.s.w   $f8, $f4
    /* 1E208 8001D608 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 1E20C 8001D60C 44813000 */  mtc1       $at, $f6
    /* 1E210 8001D610 00000000 */  nop
    /* 1E214 8001D614 46064200 */  add.s      $f8, $f8, $f6
  .L8001D618:
    /* 1E218 8001D618 00457823 */  subu       $t7, $v0, $a1
    /* 1E21C 8001D61C 448F5000 */  mtc1       $t7, $f10
    /* 1E220 8001D620 24100001 */  addiu      $s0, $zero, 0x1
    /* 1E224 8001D624 46805120 */  cvt.s.w    $f4, $f10
    /* 1E228 8001D628 46041182 */  mul.s      $f6, $f2, $f4
    /* 1E22C 8001D62C 46064280 */  add.s      $f10, $f8, $f6
    /* 1E230 8001D630 4458F800 */  cfc1       $t8, $31
    /* 1E234 8001D634 44D0F800 */  ctc1       $s0, $31
    /* 1E238 8001D638 00000000 */  nop
    /* 1E23C 8001D63C 46005124 */  cvt.w.s    $f4, $f10
    /* 1E240 8001D640 4450F800 */  cfc1       $s0, $31
    /* 1E244 8001D644 00000000 */  nop
    /* 1E248 8001D648 32100078 */  andi       $s0, $s0, 0x78
    /* 1E24C 8001D64C 12000012 */  beqz       $s0, .L8001D698
    /* 1E250 8001D650 3C014F00 */   lui       $at, (0x4F000000 >> 16)
    /* 1E254 8001D654 44812000 */  mtc1       $at, $f4
    /* 1E258 8001D658 24100001 */  addiu      $s0, $zero, 0x1
    /* 1E25C 8001D65C 46045101 */  sub.s      $f4, $f10, $f4
    /* 1E260 8001D660 44D0F800 */  ctc1       $s0, $31
    /* 1E264 8001D664 00000000 */  nop
    /* 1E268 8001D668 46002124 */  cvt.w.s    $f4, $f4
    /* 1E26C 8001D66C 4450F800 */  cfc1       $s0, $31
    /* 1E270 8001D670 00000000 */  nop
    /* 1E274 8001D674 32100078 */  andi       $s0, $s0, 0x78
    /* 1E278 8001D678 16000005 */  bnez       $s0, .L8001D690
    /* 1E27C 8001D67C 00000000 */   nop
    /* 1E280 8001D680 44102000 */  mfc1       $s0, $f4
    /* 1E284 8001D684 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 1E288 8001D688 10000007 */  b          .L8001D6A8
    /* 1E28C 8001D68C 02018025 */   or        $s0, $s0, $at
  .L8001D690:
    /* 1E290 8001D690 10000005 */  b          .L8001D6A8
    /* 1E294 8001D694 2410FFFF */   addiu     $s0, $zero, -0x1
  .L8001D698:
    /* 1E298 8001D698 44102000 */  mfc1       $s0, $f4
    /* 1E29C 8001D69C 00000000 */  nop
    /* 1E2A0 8001D6A0 0600FFFB */  bltz       $s0, .L8001D690
    /* 1E2A4 8001D6A4 00000000 */   nop
  .L8001D6A8:
    /* 1E2A8 8001D6A8 908C0001 */  lbu        $t4, 0x1($a0)
    /* 1E2AC 8001D6AC 321900FF */  andi       $t9, $s0, 0xFF
    /* 1E2B0 8001D6B0 03208025 */  or         $s0, $t9, $zero
    /* 1E2B4 8001D6B4 018D0019 */  multu      $t4, $t5
    /* 1E2B8 8001D6B8 44D8F800 */  ctc1       $t8, $31
    /* 1E2BC 8001D6BC 44904000 */  mtc1       $s0, $f8
    /* 1E2C0 8001D6C0 00001012 */  mflo       $v0
    /* 1E2C4 8001D6C4 00027203 */  sra        $t6, $v0, 8
    /* 1E2C8 8001D6C8 05C10002 */  bgez       $t6, .L8001D6D4
    /* 1E2CC 8001D6CC 01C01025 */   or        $v0, $t6, $zero
    /* 1E2D0 8001D6D0 00001025 */  or         $v0, $zero, $zero
  .L8001D6D4:
    /* 1E2D4 8001D6D4 06010005 */  bgez       $s0, .L8001D6EC
    /* 1E2D8 8001D6D8 468041A0 */   cvt.s.w   $f6, $f8
    /* 1E2DC 8001D6DC 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 1E2E0 8001D6E0 44815000 */  mtc1       $at, $f10
    /* 1E2E4 8001D6E4 00000000 */  nop
    /* 1E2E8 8001D6E8 460A3180 */  add.s      $f6, $f6, $f10
  .L8001D6EC:
    /* 1E2EC 8001D6EC 00507823 */  subu       $t7, $v0, $s0
    /* 1E2F0 8001D6F0 448F2000 */  mtc1       $t7, $f4
    /* 1E2F4 8001D6F4 24100001 */  addiu      $s0, $zero, 0x1
    /* 1E2F8 8001D6F8 46802220 */  cvt.s.w    $f8, $f4
    /* 1E2FC 8001D6FC 46081282 */  mul.s      $f10, $f2, $f8
    /* 1E300 8001D700 460A3100 */  add.s      $f4, $f6, $f10
    /* 1E304 8001D704 4458F800 */  cfc1       $t8, $31
    /* 1E308 8001D708 44D0F800 */  ctc1       $s0, $31
    /* 1E30C 8001D70C 00000000 */  nop
    /* 1E310 8001D710 46002224 */  cvt.w.s    $f8, $f4
    /* 1E314 8001D714 4450F800 */  cfc1       $s0, $31
    /* 1E318 8001D718 00000000 */  nop
    /* 1E31C 8001D71C 32100078 */  andi       $s0, $s0, 0x78
    /* 1E320 8001D720 12000012 */  beqz       $s0, .L8001D76C
    /* 1E324 8001D724 3C014F00 */   lui       $at, (0x4F000000 >> 16)
    /* 1E328 8001D728 44814000 */  mtc1       $at, $f8
    /* 1E32C 8001D72C 24100001 */  addiu      $s0, $zero, 0x1
    /* 1E330 8001D730 46082201 */  sub.s      $f8, $f4, $f8
    /* 1E334 8001D734 44D0F800 */  ctc1       $s0, $31
    /* 1E338 8001D738 00000000 */  nop
    /* 1E33C 8001D73C 46004224 */  cvt.w.s    $f8, $f8
    /* 1E340 8001D740 4450F800 */  cfc1       $s0, $31
    /* 1E344 8001D744 00000000 */  nop
    /* 1E348 8001D748 32100078 */  andi       $s0, $s0, 0x78
    /* 1E34C 8001D74C 16000005 */  bnez       $s0, .L8001D764
    /* 1E350 8001D750 00000000 */   nop
    /* 1E354 8001D754 44104000 */  mfc1       $s0, $f8
    /* 1E358 8001D758 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 1E35C 8001D75C 10000007 */  b          .L8001D77C
    /* 1E360 8001D760 02018025 */   or        $s0, $s0, $at
  .L8001D764:
    /* 1E364 8001D764 10000005 */  b          .L8001D77C
    /* 1E368 8001D768 2410FFFF */   addiu     $s0, $zero, -0x1
  .L8001D76C:
    /* 1E36C 8001D76C 44104000 */  mfc1       $s0, $f8
    /* 1E370 8001D770 00000000 */  nop
    /* 1E374 8001D774 0600FFFB */  bltz       $s0, .L8001D764
    /* 1E378 8001D778 00000000 */   nop
  .L8001D77C:
    /* 1E37C 8001D77C 908C0002 */  lbu        $t4, 0x2($a0)
    /* 1E380 8001D780 321900FF */  andi       $t9, $s0, 0xFF
    /* 1E384 8001D784 03208025 */  or         $s0, $t9, $zero
    /* 1E388 8001D788 01860019 */  multu      $t4, $a2
    /* 1E38C 8001D78C 44D8F800 */  ctc1       $t8, $31
    /* 1E390 8001D790 44903000 */  mtc1       $s0, $f6
    /* 1E394 8001D794 00001012 */  mflo       $v0
    /* 1E398 8001D798 00026A03 */  sra        $t5, $v0, 8
    /* 1E39C 8001D79C 05A10002 */  bgez       $t5, .L8001D7A8
    /* 1E3A0 8001D7A0 01A01025 */   or        $v0, $t5, $zero
    /* 1E3A4 8001D7A4 00001025 */  or         $v0, $zero, $zero
  .L8001D7A8:
    /* 1E3A8 8001D7A8 06010005 */  bgez       $s0, .L8001D7C0
    /* 1E3AC 8001D7AC 468032A0 */   cvt.s.w   $f10, $f6
    /* 1E3B0 8001D7B0 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 1E3B4 8001D7B4 44812000 */  mtc1       $at, $f4
    /* 1E3B8 8001D7B8 00000000 */  nop
    /* 1E3BC 8001D7BC 46045280 */  add.s      $f10, $f10, $f4
  .L8001D7C0:
    /* 1E3C0 8001D7C0 00507023 */  subu       $t6, $v0, $s0
    /* 1E3C4 8001D7C4 448E4000 */  mtc1       $t6, $f8
    /* 1E3C8 8001D7C8 24100001 */  addiu      $s0, $zero, 0x1
    /* 1E3CC 8001D7CC 468041A0 */  cvt.s.w    $f6, $f8
    /* 1E3D0 8001D7D0 46061102 */  mul.s      $f4, $f2, $f6
    /* 1E3D4 8001D7D4 46045200 */  add.s      $f8, $f10, $f4
    /* 1E3D8 8001D7D8 444FF800 */  cfc1       $t7, $31
    /* 1E3DC 8001D7DC 44D0F800 */  ctc1       $s0, $31
    /* 1E3E0 8001D7E0 00000000 */  nop
    /* 1E3E4 8001D7E4 460041A4 */  cvt.w.s    $f6, $f8
    /* 1E3E8 8001D7E8 4450F800 */  cfc1       $s0, $31
    /* 1E3EC 8001D7EC 00000000 */  nop
    /* 1E3F0 8001D7F0 32100078 */  andi       $s0, $s0, 0x78
    /* 1E3F4 8001D7F4 12000012 */  beqz       $s0, .L8001D840
    /* 1E3F8 8001D7F8 3C014F00 */   lui       $at, (0x4F000000 >> 16)
    /* 1E3FC 8001D7FC 44813000 */  mtc1       $at, $f6
    /* 1E400 8001D800 24100001 */  addiu      $s0, $zero, 0x1
    /* 1E404 8001D804 46064181 */  sub.s      $f6, $f8, $f6
    /* 1E408 8001D808 44D0F800 */  ctc1       $s0, $31
    /* 1E40C 8001D80C 00000000 */  nop
    /* 1E410 8001D810 460031A4 */  cvt.w.s    $f6, $f6
    /* 1E414 8001D814 4450F800 */  cfc1       $s0, $31
    /* 1E418 8001D818 00000000 */  nop
    /* 1E41C 8001D81C 32100078 */  andi       $s0, $s0, 0x78
    /* 1E420 8001D820 16000005 */  bnez       $s0, .L8001D838
    /* 1E424 8001D824 00000000 */   nop
    /* 1E428 8001D828 44103000 */  mfc1       $s0, $f6
    /* 1E42C 8001D82C 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 1E430 8001D830 10000007 */  b          .L8001D850
    /* 1E434 8001D834 02018025 */   or        $s0, $s0, $at
  .L8001D838:
    /* 1E438 8001D838 10000005 */  b          .L8001D850
    /* 1E43C 8001D83C 2410FFFF */   addiu     $s0, $zero, -0x1
  .L8001D840:
    /* 1E440 8001D840 44103000 */  mfc1       $s0, $f6
    /* 1E444 8001D844 00000000 */  nop
    /* 1E448 8001D848 0600FFFB */  bltz       $s0, .L8001D838
    /* 1E44C 8001D84C 00000000 */   nop
  .L8001D850:
    /* 1E450 8001D850 909902FD */  lbu        $t9, 0x2FD($a0)
    /* 1E454 8001D854 44CFF800 */  ctc1       $t7, $31
    /* 1E458 8001D858 44875000 */  mtc1       $a3, $f10
    /* 1E45C 8001D85C 03270019 */  multu      $t9, $a3
    /* 1E460 8001D860 321800FF */  andi       $t8, $s0, 0xFF
    /* 1E464 8001D864 03008025 */  or         $s0, $t8, $zero
    /* 1E468 8001D868 00E02825 */  or         $a1, $a3, $zero
    /* 1E46C 8001D86C 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 1E470 8001D870 46805120 */  cvt.s.w    $f4, $f10
    /* 1E474 8001D874 00001012 */  mflo       $v0
    /* 1E478 8001D878 00026203 */  sra        $t4, $v0, 8
    /* 1E47C 8001D87C 05810002 */  bgez       $t4, .L8001D888
    /* 1E480 8001D880 01801025 */   or        $v0, $t4, $zero
    /* 1E484 8001D884 00001025 */  or         $v0, $zero, $zero
  .L8001D888:
    /* 1E488 8001D888 04E10004 */  bgez       $a3, .L8001D89C
    /* 1E48C 8001D88C 93A8002B */   lbu       $t0, 0x2B($sp)
    /* 1E490 8001D890 44814000 */  mtc1       $at, $f8
    /* 1E494 8001D894 00000000 */  nop
    /* 1E498 8001D898 46082100 */  add.s      $f4, $f4, $f8
  .L8001D89C:
    /* 1E49C 8001D89C 00456823 */  subu       $t5, $v0, $a1
    /* 1E4A0 8001D8A0 448D3000 */  mtc1       $t5, $f6
    /* 1E4A4 8001D8A4 24070001 */  addiu      $a3, $zero, 0x1
    /* 1E4A8 8001D8A8 3C014F00 */  lui        $at, (0x4F000000 >> 16)
    /* 1E4AC 8001D8AC 468032A0 */  cvt.s.w    $f10, $f6
    /* 1E4B0 8001D8B0 460A1202 */  mul.s      $f8, $f2, $f10
    /* 1E4B4 8001D8B4 46082180 */  add.s      $f6, $f4, $f8
    /* 1E4B8 8001D8B8 444EF800 */  cfc1       $t6, $31
    /* 1E4BC 8001D8BC 44C7F800 */  ctc1       $a3, $31
    /* 1E4C0 8001D8C0 00000000 */  nop
    /* 1E4C4 8001D8C4 460032A4 */  cvt.w.s    $f10, $f6
    /* 1E4C8 8001D8C8 4447F800 */  cfc1       $a3, $31
    /* 1E4CC 8001D8CC 00000000 */  nop
    /* 1E4D0 8001D8D0 30E70078 */  andi       $a3, $a3, 0x78
    /* 1E4D4 8001D8D4 50E00013 */  beql       $a3, $zero, .L8001D924
    /* 1E4D8 8001D8D8 44075000 */   mfc1      $a3, $f10
    /* 1E4DC 8001D8DC 44815000 */  mtc1       $at, $f10
    /* 1E4E0 8001D8E0 24070001 */  addiu      $a3, $zero, 0x1
    /* 1E4E4 8001D8E4 460A3281 */  sub.s      $f10, $f6, $f10
    /* 1E4E8 8001D8E8 44C7F800 */  ctc1       $a3, $31
    /* 1E4EC 8001D8EC 00000000 */  nop
    /* 1E4F0 8001D8F0 460052A4 */  cvt.w.s    $f10, $f10
    /* 1E4F4 8001D8F4 4447F800 */  cfc1       $a3, $31
    /* 1E4F8 8001D8F8 00000000 */  nop
    /* 1E4FC 8001D8FC 30E70078 */  andi       $a3, $a3, 0x78
    /* 1E500 8001D900 14E00005 */  bnez       $a3, .L8001D918
    /* 1E504 8001D904 00000000 */   nop
    /* 1E508 8001D908 44075000 */  mfc1       $a3, $f10
    /* 1E50C 8001D90C 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 1E510 8001D910 10000007 */  b          .L8001D930
    /* 1E514 8001D914 00E13825 */   or        $a3, $a3, $at
  .L8001D918:
    /* 1E518 8001D918 10000005 */  b          .L8001D930
    /* 1E51C 8001D91C 2407FFFF */   addiu     $a3, $zero, -0x1
    /* 1E520 8001D920 44075000 */  mfc1       $a3, $f10
  .L8001D924:
    /* 1E524 8001D924 00000000 */  nop
    /* 1E528 8001D928 04E0FFFB */  bltz       $a3, .L8001D918
    /* 1E52C 8001D92C 00000000 */   nop
  .L8001D930:
    /* 1E530 8001D930 909802FE */  lbu        $t8, 0x2FE($a0)
    /* 1E534 8001D934 44CEF800 */  ctc1       $t6, $31
    /* 1E538 8001D938 44882000 */  mtc1       $t0, $f4
    /* 1E53C 8001D93C 03080019 */  multu      $t8, $t0
    /* 1E540 8001D940 30EF00FF */  andi       $t7, $a3, 0xFF
    /* 1E544 8001D944 01E03825 */  or         $a3, $t7, $zero
    /* 1E548 8001D948 01004825 */  or         $t1, $t0, $zero
    /* 1E54C 8001D94C 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 1E550 8001D950 46802220 */  cvt.s.w    $f8, $f4
    /* 1E554 8001D954 00001012 */  mflo       $v0
    /* 1E558 8001D958 0002CA03 */  sra        $t9, $v0, 8
    /* 1E55C 8001D95C 07210002 */  bgez       $t9, .L8001D968
    /* 1E560 8001D960 03201025 */   or        $v0, $t9, $zero
    /* 1E564 8001D964 00001025 */  or         $v0, $zero, $zero
  .L8001D968:
    /* 1E568 8001D968 05010004 */  bgez       $t0, .L8001D97C
    /* 1E56C 8001D96C 93A5002F */   lbu       $a1, 0x2F($sp)
    /* 1E570 8001D970 44813000 */  mtc1       $at, $f6
    /* 1E574 8001D974 00000000 */  nop
    /* 1E578 8001D978 46064200 */  add.s      $f8, $f8, $f6
  .L8001D97C:
    /* 1E57C 8001D97C 00496023 */  subu       $t4, $v0, $t1
    /* 1E580 8001D980 448C5000 */  mtc1       $t4, $f10
    /* 1E584 8001D984 24080001 */  addiu      $t0, $zero, 0x1
    /* 1E588 8001D988 3C014F00 */  lui        $at, (0x4F000000 >> 16)
    /* 1E58C 8001D98C 46805120 */  cvt.s.w    $f4, $f10
    /* 1E590 8001D990 46041182 */  mul.s      $f6, $f2, $f4
    /* 1E594 8001D994 46064280 */  add.s      $f10, $f8, $f6
    /* 1E598 8001D998 444DF800 */  cfc1       $t5, $31
    /* 1E59C 8001D99C 44C8F800 */  ctc1       $t0, $31
    /* 1E5A0 8001D9A0 00000000 */  nop
    /* 1E5A4 8001D9A4 46005124 */  cvt.w.s    $f4, $f10
    /* 1E5A8 8001D9A8 4448F800 */  cfc1       $t0, $31
    /* 1E5AC 8001D9AC 00000000 */  nop
    /* 1E5B0 8001D9B0 31080078 */  andi       $t0, $t0, 0x78
    /* 1E5B4 8001D9B4 51000013 */  beql       $t0, $zero, .L8001DA04
    /* 1E5B8 8001D9B8 44082000 */   mfc1      $t0, $f4
    /* 1E5BC 8001D9BC 44812000 */  mtc1       $at, $f4
    /* 1E5C0 8001D9C0 24080001 */  addiu      $t0, $zero, 0x1
    /* 1E5C4 8001D9C4 46045101 */  sub.s      $f4, $f10, $f4
    /* 1E5C8 8001D9C8 44C8F800 */  ctc1       $t0, $31
    /* 1E5CC 8001D9CC 00000000 */  nop
    /* 1E5D0 8001D9D0 46002124 */  cvt.w.s    $f4, $f4
    /* 1E5D4 8001D9D4 4448F800 */  cfc1       $t0, $31
    /* 1E5D8 8001D9D8 00000000 */  nop
    /* 1E5DC 8001D9DC 31080078 */  andi       $t0, $t0, 0x78
    /* 1E5E0 8001D9E0 15000005 */  bnez       $t0, .L8001D9F8
    /* 1E5E4 8001D9E4 00000000 */   nop
    /* 1E5E8 8001D9E8 44082000 */  mfc1       $t0, $f4
    /* 1E5EC 8001D9EC 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 1E5F0 8001D9F0 10000007 */  b          .L8001DA10
    /* 1E5F4 8001D9F4 01014025 */   or        $t0, $t0, $at
  .L8001D9F8:
    /* 1E5F8 8001D9F8 10000005 */  b          .L8001DA10
    /* 1E5FC 8001D9FC 2408FFFF */   addiu     $t0, $zero, -0x1
    /* 1E600 8001DA00 44082000 */  mfc1       $t0, $f4
  .L8001DA04:
    /* 1E604 8001DA04 00000000 */  nop
    /* 1E608 8001DA08 0500FFFB */  bltz       $t0, .L8001D9F8
    /* 1E60C 8001DA0C 00000000 */   nop
  .L8001DA10:
    /* 1E610 8001DA10 908F02FF */  lbu        $t7, 0x2FF($a0)
    /* 1E614 8001DA14 44CDF800 */  ctc1       $t5, $31
    /* 1E618 8001DA18 310E00FF */  andi       $t6, $t0, 0xFF
    /* 1E61C 8001DA1C 01E50019 */  multu      $t7, $a1
    /* 1E620 8001DA20 44854000 */  mtc1       $a1, $f8
    /* 1E624 8001DA24 01C04025 */  or         $t0, $t6, $zero
    /* 1E628 8001DA28 00A05025 */  or         $t2, $a1, $zero
    /* 1E62C 8001DA2C 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 1E630 8001DA30 00001012 */  mflo       $v0
    /* 1E634 8001DA34 0002C203 */  sra        $t8, $v0, 8
    /* 1E638 8001DA38 07010002 */  bgez       $t8, .L8001DA44
    /* 1E63C 8001DA3C 03001025 */   or        $v0, $t8, $zero
    /* 1E640 8001DA40 00001025 */  or         $v0, $zero, $zero
  .L8001DA44:
    /* 1E644 8001DA44 04A10004 */  bgez       $a1, .L8001DA58
    /* 1E648 8001DA48 468041A0 */   cvt.s.w   $f6, $f8
    /* 1E64C 8001DA4C 44815000 */  mtc1       $at, $f10
    /* 1E650 8001DA50 00000000 */  nop
    /* 1E654 8001DA54 460A3180 */  add.s      $f6, $f6, $f10
  .L8001DA58:
    /* 1E658 8001DA58 004AC823 */  subu       $t9, $v0, $t2
    /* 1E65C 8001DA5C 44992000 */  mtc1       $t9, $f4
    /* 1E660 8001DA60 24050001 */  addiu      $a1, $zero, 0x1
    /* 1E664 8001DA64 3C014F00 */  lui        $at, (0x4F000000 >> 16)
    /* 1E668 8001DA68 46802220 */  cvt.s.w    $f8, $f4
    /* 1E66C 8001DA6C 46081282 */  mul.s      $f10, $f2, $f8
    /* 1E670 8001DA70 460A3100 */  add.s      $f4, $f6, $f10
    /* 1E674 8001DA74 444CF800 */  cfc1       $t4, $31
    /* 1E678 8001DA78 44C5F800 */  ctc1       $a1, $31
    /* 1E67C 8001DA7C 00000000 */  nop
    /* 1E680 8001DA80 46002224 */  cvt.w.s    $f8, $f4
    /* 1E684 8001DA84 4445F800 */  cfc1       $a1, $31
    /* 1E688 8001DA88 00000000 */  nop
    /* 1E68C 8001DA8C 30A50078 */  andi       $a1, $a1, 0x78
    /* 1E690 8001DA90 50A00013 */  beql       $a1, $zero, .L8001DAE0
    /* 1E694 8001DA94 44054000 */   mfc1      $a1, $f8
    /* 1E698 8001DA98 44814000 */  mtc1       $at, $f8
    /* 1E69C 8001DA9C 24050001 */  addiu      $a1, $zero, 0x1
    /* 1E6A0 8001DAA0 46082201 */  sub.s      $f8, $f4, $f8
    /* 1E6A4 8001DAA4 44C5F800 */  ctc1       $a1, $31
    /* 1E6A8 8001DAA8 00000000 */  nop
    /* 1E6AC 8001DAAC 46004224 */  cvt.w.s    $f8, $f8
    /* 1E6B0 8001DAB0 4445F800 */  cfc1       $a1, $31
    /* 1E6B4 8001DAB4 00000000 */  nop
    /* 1E6B8 8001DAB8 30A50078 */  andi       $a1, $a1, 0x78
    /* 1E6BC 8001DABC 14A00005 */  bnez       $a1, .L8001DAD4
    /* 1E6C0 8001DAC0 00000000 */   nop
    /* 1E6C4 8001DAC4 44054000 */  mfc1       $a1, $f8
    /* 1E6C8 8001DAC8 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 1E6CC 8001DACC 10000007 */  b          .L8001DAEC
    /* 1E6D0 8001DAD0 00A12825 */   or        $a1, $a1, $at
  .L8001DAD4:
    /* 1E6D4 8001DAD4 10000005 */  b          .L8001DAEC
    /* 1E6D8 8001DAD8 2405FFFF */   addiu     $a1, $zero, -0x1
    /* 1E6DC 8001DADC 44054000 */  mfc1       $a1, $f8
  .L8001DAE0:
    /* 1E6E0 8001DAE0 00000000 */  nop
    /* 1E6E4 8001DAE4 04A0FFFB */  bltz       $a1, .L8001DAD4
    /* 1E6E8 8001DAE8 00000000 */   nop
  .L8001DAEC:
    /* 1E6EC 8001DAEC 44CCF800 */  ctc1       $t4, $31
    /* 1E6F0 8001DAF0 A3A5002F */  sb         $a1, 0x2F($sp)
    /* 1E6F4 8001DAF4 A3A8002B */  sb         $t0, 0x2B($sp)
  .L8001DAF8:
    /* 1E6F8 8001DAF8 44903000 */  mtc1       $s0, $f6
    /* 1E6FC 8001DAFC 3C0B800B */  lui        $t3, %hi(D_800B1848)
    /* 1E700 8001DB00 256B1848 */  addiu      $t3, $t3, %lo(D_800B1848)
    /* 1E704 8001DB04 93A5002F */  lbu        $a1, 0x2F($sp)
    /* 1E708 8001DB08 93A8002B */  lbu        $t0, 0x2B($sp)
    /* 1E70C 8001DB0C 00001025 */  or         $v0, $zero, $zero
    /* 1E710 8001DB10 06010005 */  bgez       $s0, .L8001DB28
    /* 1E714 8001DB14 468030A0 */   cvt.s.w   $f2, $f6
    /* 1E718 8001DB18 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 1E71C 8001DB1C 44815000 */  mtc1       $at, $f10
    /* 1E720 8001DB20 00000000 */  nop
    /* 1E724 8001DB24 460A1080 */  add.s      $f2, $f2, $f10
  .L8001DB28:
    /* 1E728 8001DB28 93AF001F */  lbu        $t7, 0x1F($sp)
    /* 1E72C 8001DB2C 00F07023 */  subu       $t6, $a3, $s0
    /* 1E730 8001DB30 448E2000 */  mtc1       $t6, $f4
    /* 1E734 8001DB34 448F4000 */  mtc1       $t7, $f8
    /* 1E738 8001DB38 010FC023 */  subu       $t8, $t0, $t7
    /* 1E73C 8001DB3C 46802320 */  cvt.s.w    $f12, $f4
    /* 1E740 8001DB40 44862000 */  mtc1       $a2, $f4
    /* 1E744 8001DB44 44985000 */  mtc1       $t8, $f10
    /* 1E748 8001DB48 00A6C823 */  subu       $t9, $a1, $a2
    /* 1E74C 8001DB4C 05E10005 */  bgez       $t7, .L8001DB64
    /* 1E750 8001DB50 468043A0 */   cvt.s.w   $f14, $f8
    /* 1E754 8001DB54 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 1E758 8001DB58 44813000 */  mtc1       $at, $f6
    /* 1E75C 8001DB5C 00000000 */  nop
    /* 1E760 8001DB60 46067380 */  add.s      $f14, $f14, $f6
  .L8001DB64:
    /* 1E764 8001DB64 46805420 */  cvt.s.w    $f16, $f10
    /* 1E768 8001DB68 24040100 */  addiu      $a0, $zero, 0x100
    /* 1E76C 8001DB6C 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 1E770 8001DB70 04C10004 */  bgez       $a2, .L8001DB84
    /* 1E774 8001DB74 468024A0 */   cvt.s.w   $f18, $f4
    /* 1E778 8001DB78 44814000 */  mtc1       $at, $f8
    /* 1E77C 8001DB7C 00000000 */  nop
    /* 1E780 8001DB80 46089480 */  add.s      $f18, $f18, $f8
  .L8001DB84:
    /* 1E784 8001DB84 44993000 */  mtc1       $t9, $f6
    /* 1E788 8001DB88 3C01800A */  lui        $at, %hi(D_800994D0)
    /* 1E78C 8001DB8C C43694D0 */  lwc1       $f22, %lo(D_800994D0)($at)
    /* 1E790 8001DB90 46803520 */  cvt.s.w    $f20, $f6
  .L8001DB94:
    /* 1E794 8001DB94 460C0282 */  mul.s      $f10, $f0, $f12
    /* 1E798 8001DB98 240D0001 */  addiu      $t5, $zero, 0x1
    /* 1E79C 8001DB9C 3C014F00 */  lui        $at, (0x4F000000 >> 16)
    /* 1E7A0 8001DBA0 460A1100 */  add.s      $f4, $f2, $f10
    /* 1E7A4 8001DBA4 444CF800 */  cfc1       $t4, $31
    /* 1E7A8 8001DBA8 44CDF800 */  ctc1       $t5, $31
    /* 1E7AC 8001DBAC 00000000 */  nop
    /* 1E7B0 8001DBB0 46002224 */  cvt.w.s    $f8, $f4
    /* 1E7B4 8001DBB4 444DF800 */  cfc1       $t5, $31
    /* 1E7B8 8001DBB8 00000000 */  nop
    /* 1E7BC 8001DBBC 31AD0078 */  andi       $t5, $t5, 0x78
    /* 1E7C0 8001DBC0 51A00013 */  beql       $t5, $zero, .L8001DC10
    /* 1E7C4 8001DBC4 440D4000 */   mfc1      $t5, $f8
    /* 1E7C8 8001DBC8 44814000 */  mtc1       $at, $f8
    /* 1E7CC 8001DBCC 240D0001 */  addiu      $t5, $zero, 0x1
    /* 1E7D0 8001DBD0 46082201 */  sub.s      $f8, $f4, $f8
    /* 1E7D4 8001DBD4 44CDF800 */  ctc1       $t5, $31
    /* 1E7D8 8001DBD8 00000000 */  nop
    /* 1E7DC 8001DBDC 46004224 */  cvt.w.s    $f8, $f8
    /* 1E7E0 8001DBE0 444DF800 */  cfc1       $t5, $31
    /* 1E7E4 8001DBE4 00000000 */  nop
    /* 1E7E8 8001DBE8 31AD0078 */  andi       $t5, $t5, 0x78
    /* 1E7EC 8001DBEC 15A00005 */  bnez       $t5, .L8001DC04
    /* 1E7F0 8001DBF0 00000000 */   nop
    /* 1E7F4 8001DBF4 440D4000 */  mfc1       $t5, $f8
    /* 1E7F8 8001DBF8 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 1E7FC 8001DBFC 10000007 */  b          .L8001DC1C
    /* 1E800 8001DC00 01A16825 */   or        $t5, $t5, $at
  .L8001DC04:
    /* 1E804 8001DC04 10000005 */  b          .L8001DC1C
    /* 1E808 8001DC08 240DFFFF */   addiu     $t5, $zero, -0x1
    /* 1E80C 8001DC0C 440D4000 */  mfc1       $t5, $f8
  .L8001DC10:
    /* 1E810 8001DC10 00000000 */  nop
    /* 1E814 8001DC14 05A0FFFB */  bltz       $t5, .L8001DC04
    /* 1E818 8001DC18 00000000 */   nop
  .L8001DC1C:
    /* 1E81C 8001DC1C 44CCF800 */  ctc1       $t4, $31
    /* 1E820 8001DC20 24190001 */  addiu      $t9, $zero, 0x1
    /* 1E824 8001DC24 8D6E0000 */  lw         $t6, 0x0($t3)
    /* 1E828 8001DC28 46100182 */  mul.s      $f6, $f0, $f16
    /* 1E82C 8001DC2C 3C014F00 */  lui        $at, (0x4F000000 >> 16)
    /* 1E830 8001DC30 01C37821 */  addu       $t7, $t6, $v1
    /* 1E834 8001DC34 A1ED0000 */  sb         $t5, 0x0($t7)
    /* 1E838 8001DC38 24630001 */  addiu      $v1, $v1, 0x1
    /* 1E83C 8001DC3C 46067280 */  add.s      $f10, $f14, $f6
    /* 1E840 8001DC40 4458F800 */  cfc1       $t8, $31
    /* 1E844 8001DC44 44D9F800 */  ctc1       $t9, $31
    /* 1E848 8001DC48 00000000 */  nop
    /* 1E84C 8001DC4C 46005124 */  cvt.w.s    $f4, $f10
    /* 1E850 8001DC50 4459F800 */  cfc1       $t9, $31
    /* 1E854 8001DC54 00000000 */  nop
    /* 1E858 8001DC58 33390078 */  andi       $t9, $t9, 0x78
    /* 1E85C 8001DC5C 53200013 */  beql       $t9, $zero, .L8001DCAC
    /* 1E860 8001DC60 44192000 */   mfc1      $t9, $f4
    /* 1E864 8001DC64 44812000 */  mtc1       $at, $f4
    /* 1E868 8001DC68 24190001 */  addiu      $t9, $zero, 0x1
    /* 1E86C 8001DC6C 46045101 */  sub.s      $f4, $f10, $f4
    /* 1E870 8001DC70 44D9F800 */  ctc1       $t9, $31
    /* 1E874 8001DC74 00000000 */  nop
    /* 1E878 8001DC78 46002124 */  cvt.w.s    $f4, $f4
    /* 1E87C 8001DC7C 4459F800 */  cfc1       $t9, $31
    /* 1E880 8001DC80 00000000 */  nop
    /* 1E884 8001DC84 33390078 */  andi       $t9, $t9, 0x78
    /* 1E888 8001DC88 17200005 */  bnez       $t9, .L8001DCA0
    /* 1E88C 8001DC8C 00000000 */   nop
    /* 1E890 8001DC90 44192000 */  mfc1       $t9, $f4
    /* 1E894 8001DC94 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 1E898 8001DC98 10000007 */  b          .L8001DCB8
    /* 1E89C 8001DC9C 0321C825 */   or        $t9, $t9, $at
  .L8001DCA0:
    /* 1E8A0 8001DCA0 10000005 */  b          .L8001DCB8
    /* 1E8A4 8001DCA4 2419FFFF */   addiu     $t9, $zero, -0x1
    /* 1E8A8 8001DCA8 44192000 */  mfc1       $t9, $f4
  .L8001DCAC:
    /* 1E8AC 8001DCAC 00000000 */  nop
    /* 1E8B0 8001DCB0 0720FFFB */  bltz       $t9, .L8001DCA0
    /* 1E8B4 8001DCB4 00000000 */   nop
  .L8001DCB8:
    /* 1E8B8 8001DCB8 44D8F800 */  ctc1       $t8, $31
    /* 1E8BC 8001DCBC 240F0001 */  addiu      $t7, $zero, 0x1
    /* 1E8C0 8001DCC0 8D6C0000 */  lw         $t4, 0x0($t3)
    /* 1E8C4 8001DCC4 46140202 */  mul.s      $f8, $f0, $f20
    /* 1E8C8 8001DCC8 3C014F00 */  lui        $at, (0x4F000000 >> 16)
    /* 1E8CC 8001DCCC 01837021 */  addu       $t6, $t4, $v1
    /* 1E8D0 8001DCD0 A1D90000 */  sb         $t9, 0x0($t6)
    /* 1E8D4 8001DCD4 24630001 */  addiu      $v1, $v1, 0x1
    /* 1E8D8 8001DCD8 46089180 */  add.s      $f6, $f18, $f8
    /* 1E8DC 8001DCDC 444DF800 */  cfc1       $t5, $31
    /* 1E8E0 8001DCE0 44CFF800 */  ctc1       $t7, $31
    /* 1E8E4 8001DCE4 00000000 */  nop
    /* 1E8E8 8001DCE8 460032A4 */  cvt.w.s    $f10, $f6
    /* 1E8EC 8001DCEC 444FF800 */  cfc1       $t7, $31
    /* 1E8F0 8001DCF0 00000000 */  nop
    /* 1E8F4 8001DCF4 31EF0078 */  andi       $t7, $t7, 0x78
    /* 1E8F8 8001DCF8 51E00013 */  beql       $t7, $zero, .L8001DD48
    /* 1E8FC 8001DCFC 440F5000 */   mfc1      $t7, $f10
    /* 1E900 8001DD00 44815000 */  mtc1       $at, $f10
    /* 1E904 8001DD04 240F0001 */  addiu      $t7, $zero, 0x1
    /* 1E908 8001DD08 460A3281 */  sub.s      $f10, $f6, $f10
    /* 1E90C 8001DD0C 44CFF800 */  ctc1       $t7, $31
    /* 1E910 8001DD10 00000000 */  nop
    /* 1E914 8001DD14 460052A4 */  cvt.w.s    $f10, $f10
    /* 1E918 8001DD18 444FF800 */  cfc1       $t7, $31
    /* 1E91C 8001DD1C 00000000 */  nop
    /* 1E920 8001DD20 31EF0078 */  andi       $t7, $t7, 0x78
    /* 1E924 8001DD24 15E00005 */  bnez       $t7, .L8001DD3C
    /* 1E928 8001DD28 00000000 */   nop
    /* 1E92C 8001DD2C 440F5000 */  mfc1       $t7, $f10
    /* 1E930 8001DD30 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 1E934 8001DD34 10000007 */  b          .L8001DD54
    /* 1E938 8001DD38 01E17825 */   or        $t7, $t7, $at
  .L8001DD3C:
    /* 1E93C 8001DD3C 10000005 */  b          .L8001DD54
    /* 1E940 8001DD40 240FFFFF */   addiu     $t7, $zero, -0x1
    /* 1E944 8001DD44 440F5000 */  mfc1       $t7, $f10
  .L8001DD48:
    /* 1E948 8001DD48 00000000 */  nop
    /* 1E94C 8001DD4C 05E0FFFB */  bltz       $t7, .L8001DD3C
    /* 1E950 8001DD50 00000000 */   nop
  .L8001DD54:
    /* 1E954 8001DD54 44CDF800 */  ctc1       $t5, $31
    /* 1E958 8001DD58 240E0001 */  addiu      $t6, $zero, 0x1
    /* 1E95C 8001DD5C 8D780000 */  lw         $t8, 0x0($t3)
    /* 1E960 8001DD60 46160000 */  add.s      $f0, $f0, $f22
    /* 1E964 8001DD64 3C014F00 */  lui        $at, (0x4F000000 >> 16)
    /* 1E968 8001DD68 03036021 */  addu       $t4, $t8, $v1
    /* 1E96C 8001DD6C A18F0000 */  sb         $t7, 0x0($t4)
    /* 1E970 8001DD70 460C0102 */  mul.s      $f4, $f0, $f12
    /* 1E974 8001DD74 24630001 */  addiu      $v1, $v1, 0x1
    /* 1E978 8001DD78 46041200 */  add.s      $f8, $f2, $f4
    /* 1E97C 8001DD7C 4459F800 */  cfc1       $t9, $31
    /* 1E980 8001DD80 44CEF800 */  ctc1       $t6, $31
    /* 1E984 8001DD84 00000000 */  nop
    /* 1E988 8001DD88 460041A4 */  cvt.w.s    $f6, $f8
    /* 1E98C 8001DD8C 444EF800 */  cfc1       $t6, $31
    /* 1E990 8001DD90 00000000 */  nop
    /* 1E994 8001DD94 31CE0078 */  andi       $t6, $t6, 0x78
    /* 1E998 8001DD98 51C00013 */  beql       $t6, $zero, .L8001DDE8
    /* 1E99C 8001DD9C 440E3000 */   mfc1      $t6, $f6
    /* 1E9A0 8001DDA0 44813000 */  mtc1       $at, $f6
    /* 1E9A4 8001DDA4 240E0001 */  addiu      $t6, $zero, 0x1
    /* 1E9A8 8001DDA8 46064181 */  sub.s      $f6, $f8, $f6
    /* 1E9AC 8001DDAC 44CEF800 */  ctc1       $t6, $31
    /* 1E9B0 8001DDB0 00000000 */  nop
    /* 1E9B4 8001DDB4 460031A4 */  cvt.w.s    $f6, $f6
    /* 1E9B8 8001DDB8 444EF800 */  cfc1       $t6, $31
    /* 1E9BC 8001DDBC 00000000 */  nop
    /* 1E9C0 8001DDC0 31CE0078 */  andi       $t6, $t6, 0x78
    /* 1E9C4 8001DDC4 15C00005 */  bnez       $t6, .L8001DDDC
    /* 1E9C8 8001DDC8 00000000 */   nop
    /* 1E9CC 8001DDCC 440E3000 */  mfc1       $t6, $f6
    /* 1E9D0 8001DDD0 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 1E9D4 8001DDD4 10000007 */  b          .L8001DDF4
    /* 1E9D8 8001DDD8 01C17025 */   or        $t6, $t6, $at
  .L8001DDDC:
    /* 1E9DC 8001DDDC 10000005 */  b          .L8001DDF4
    /* 1E9E0 8001DDE0 240EFFFF */   addiu     $t6, $zero, -0x1
    /* 1E9E4 8001DDE4 440E3000 */  mfc1       $t6, $f6
  .L8001DDE8:
    /* 1E9E8 8001DDE8 00000000 */  nop
    /* 1E9EC 8001DDEC 05C0FFFB */  bltz       $t6, .L8001DDDC
    /* 1E9F0 8001DDF0 00000000 */   nop
  .L8001DDF4:
    /* 1E9F4 8001DDF4 44D9F800 */  ctc1       $t9, $31
    /* 1E9F8 8001DDF8 240C0001 */  addiu      $t4, $zero, 0x1
    /* 1E9FC 8001DDFC 8D6D0000 */  lw         $t5, 0x0($t3)
    /* 1EA00 8001DE00 46100282 */  mul.s      $f10, $f0, $f16
    /* 1EA04 8001DE04 3C014F00 */  lui        $at, (0x4F000000 >> 16)
    /* 1EA08 8001DE08 01A3C021 */  addu       $t8, $t5, $v1
    /* 1EA0C 8001DE0C A30E0000 */  sb         $t6, 0x0($t8)
    /* 1EA10 8001DE10 24630001 */  addiu      $v1, $v1, 0x1
    /* 1EA14 8001DE14 460A7100 */  add.s      $f4, $f14, $f10
    /* 1EA18 8001DE18 444FF800 */  cfc1       $t7, $31
    /* 1EA1C 8001DE1C 44CCF800 */  ctc1       $t4, $31
    /* 1EA20 8001DE20 00000000 */  nop
    /* 1EA24 8001DE24 46002224 */  cvt.w.s    $f8, $f4
    /* 1EA28 8001DE28 444CF800 */  cfc1       $t4, $31
    /* 1EA2C 8001DE2C 00000000 */  nop
    /* 1EA30 8001DE30 318C0078 */  andi       $t4, $t4, 0x78
    /* 1EA34 8001DE34 51800013 */  beql       $t4, $zero, .L8001DE84
    /* 1EA38 8001DE38 440C4000 */   mfc1      $t4, $f8
    /* 1EA3C 8001DE3C 44814000 */  mtc1       $at, $f8
    /* 1EA40 8001DE40 240C0001 */  addiu      $t4, $zero, 0x1
    /* 1EA44 8001DE44 46082201 */  sub.s      $f8, $f4, $f8
    /* 1EA48 8001DE48 44CCF800 */  ctc1       $t4, $31
    /* 1EA4C 8001DE4C 00000000 */  nop
    /* 1EA50 8001DE50 46004224 */  cvt.w.s    $f8, $f8
    /* 1EA54 8001DE54 444CF800 */  cfc1       $t4, $31
    /* 1EA58 8001DE58 00000000 */  nop
    /* 1EA5C 8001DE5C 318C0078 */  andi       $t4, $t4, 0x78
    /* 1EA60 8001DE60 15800005 */  bnez       $t4, .L8001DE78
    /* 1EA64 8001DE64 00000000 */   nop
    /* 1EA68 8001DE68 440C4000 */  mfc1       $t4, $f8
    /* 1EA6C 8001DE6C 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 1EA70 8001DE70 10000007 */  b          .L8001DE90
    /* 1EA74 8001DE74 01816025 */   or        $t4, $t4, $at
  .L8001DE78:
    /* 1EA78 8001DE78 10000005 */  b          .L8001DE90
    /* 1EA7C 8001DE7C 240CFFFF */   addiu     $t4, $zero, -0x1
    /* 1EA80 8001DE80 440C4000 */  mfc1       $t4, $f8
  .L8001DE84:
    /* 1EA84 8001DE84 00000000 */  nop
    /* 1EA88 8001DE88 0580FFFB */  bltz       $t4, .L8001DE78
    /* 1EA8C 8001DE8C 00000000 */   nop
  .L8001DE90:
    /* 1EA90 8001DE90 44CFF800 */  ctc1       $t7, $31
    /* 1EA94 8001DE94 24180001 */  addiu      $t8, $zero, 0x1
    /* 1EA98 8001DE98 8D790000 */  lw         $t9, 0x0($t3)
    /* 1EA9C 8001DE9C 46140182 */  mul.s      $f6, $f0, $f20
    /* 1EAA0 8001DEA0 3C014F00 */  lui        $at, (0x4F000000 >> 16)
    /* 1EAA4 8001DEA4 03236821 */  addu       $t5, $t9, $v1
    /* 1EAA8 8001DEA8 A1AC0000 */  sb         $t4, 0x0($t5)
    /* 1EAAC 8001DEAC 24630001 */  addiu      $v1, $v1, 0x1
    /* 1EAB0 8001DEB0 46069280 */  add.s      $f10, $f18, $f6
    /* 1EAB4 8001DEB4 444EF800 */  cfc1       $t6, $31
    /* 1EAB8 8001DEB8 44D8F800 */  ctc1       $t8, $31
    /* 1EABC 8001DEBC 00000000 */  nop
    /* 1EAC0 8001DEC0 46005124 */  cvt.w.s    $f4, $f10
    /* 1EAC4 8001DEC4 4458F800 */  cfc1       $t8, $31
    /* 1EAC8 8001DEC8 00000000 */  nop
    /* 1EACC 8001DECC 33180078 */  andi       $t8, $t8, 0x78
    /* 1EAD0 8001DED0 53000013 */  beql       $t8, $zero, .L8001DF20
    /* 1EAD4 8001DED4 44182000 */   mfc1      $t8, $f4
    /* 1EAD8 8001DED8 44812000 */  mtc1       $at, $f4
    /* 1EADC 8001DEDC 24180001 */  addiu      $t8, $zero, 0x1
    /* 1EAE0 8001DEE0 46045101 */  sub.s      $f4, $f10, $f4
    /* 1EAE4 8001DEE4 44D8F800 */  ctc1       $t8, $31
    /* 1EAE8 8001DEE8 00000000 */  nop
    /* 1EAEC 8001DEEC 46002124 */  cvt.w.s    $f4, $f4
    /* 1EAF0 8001DEF0 4458F800 */  cfc1       $t8, $31
    /* 1EAF4 8001DEF4 00000000 */  nop
    /* 1EAF8 8001DEF8 33180078 */  andi       $t8, $t8, 0x78
    /* 1EAFC 8001DEFC 17000005 */  bnez       $t8, .L8001DF14
    /* 1EB00 8001DF00 00000000 */   nop
    /* 1EB04 8001DF04 44182000 */  mfc1       $t8, $f4
    /* 1EB08 8001DF08 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 1EB0C 8001DF0C 10000007 */  b          .L8001DF2C
    /* 1EB10 8001DF10 0301C025 */   or        $t8, $t8, $at
  .L8001DF14:
    /* 1EB14 8001DF14 10000005 */  b          .L8001DF2C
    /* 1EB18 8001DF18 2418FFFF */   addiu     $t8, $zero, -0x1
    /* 1EB1C 8001DF1C 44182000 */  mfc1       $t8, $f4
  .L8001DF20:
    /* 1EB20 8001DF20 00000000 */  nop
    /* 1EB24 8001DF24 0700FFFB */  bltz       $t8, .L8001DF14
    /* 1EB28 8001DF28 00000000 */   nop
  .L8001DF2C:
    /* 1EB2C 8001DF2C 8D6F0000 */  lw         $t7, 0x0($t3)
    /* 1EB30 8001DF30 44CEF800 */  ctc1       $t6, $31
    /* 1EB34 8001DF34 24420002 */  addiu      $v0, $v0, 0x2
    /* 1EB38 8001DF38 01E3C821 */  addu       $t9, $t7, $v1
    /* 1EB3C 8001DF3C A3380000 */  sb         $t8, 0x0($t9)
    /* 1EB40 8001DF40 24630001 */  addiu      $v1, $v1, 0x1
    /* 1EB44 8001DF44 1444FF13 */  bne        $v0, $a0, .L8001DB94
    /* 1EB48 8001DF48 46160000 */   add.s     $f0, $f0, $f22
    /* 1EB4C 8001DF4C D7B40000 */  ldc1       $f20, 0x0($sp)
    /* 1EB50 8001DF50 D7B60008 */  ldc1       $f22, 0x8($sp)
    /* 1EB54 8001DF54 8FB00014 */  lw         $s0, 0x14($sp)
    /* 1EB58 8001DF58 03E00008 */  jr         $ra
    /* 1EB5C 8001DF5C 27BD0018 */   addiu     $sp, $sp, 0x18
endlabel lightMakeRamp2

/* Lights the vertices of an object's model from the lights near it. */
glabel modelLight
    /* 1EB60 8001DF60 27BDFF50 */  addiu      $sp, $sp, -0xB0
    /* 1EB64 8001DF64 3C013F00 */  lui        $at, (0x3F000000 >> 16)
    /* 1EB68 8001DF68 AFB50048 */  sw         $s5, 0x48($sp)
    /* 1EB6C 8001DF6C 44810000 */  mtc1       $at, $f0
    /* 1EB70 8001DF70 0080A825 */  or         $s5, $a0, $zero
    /* 1EB74 8001DF74 AFBF0054 */  sw         $ra, 0x54($sp)
    /* 1EB78 8001DF78 AFB70050 */  sw         $s7, 0x50($sp)
    /* 1EB7C 8001DF7C AFB6004C */  sw         $s6, 0x4C($sp)
    /* 1EB80 8001DF80 AFB40044 */  sw         $s4, 0x44($sp)
    /* 1EB84 8001DF84 AFB30040 */  sw         $s3, 0x40($sp)
    /* 1EB88 8001DF88 AFB2003C */  sw         $s2, 0x3C($sp)
    /* 1EB8C 8001DF8C AFB10038 */  sw         $s1, 0x38($sp)
    /* 1EB90 8001DF90 AFB00034 */  sw         $s0, 0x34($sp)
    /* 1EB94 8001DF94 F7B40028 */  sdc1       $f20, 0x28($sp)
    /* 1EB98 8001DF98 AFA500B4 */  sw         $a1, 0xB4($sp)
    /* 1EB9C 8001DF9C 3C0F8009 */  lui        $t7, %hi(D_80090D24)
    /* 1EBA0 8001DFA0 25EF0D24 */  addiu      $t7, $t7, %lo(D_80090D24)
    /* 1EBA4 8001DFA4 8DE10000 */  lw         $at, 0x0($t7)
    /* 1EBA8 8001DFA8 27AE0080 */  addiu      $t6, $sp, 0x80
    /* 1EBAC 8001DFAC 8DE90004 */  lw         $t1, 0x4($t7)
    /* 1EBB0 8001DFB0 ADC10000 */  sw         $at, 0x0($t6)
    /* 1EBB4 8001DFB4 8DE10008 */  lw         $at, 0x8($t7)
    /* 1EBB8 8001DFB8 ADC90004 */  sw         $t1, 0x4($t6)
    /* 1EBBC 8001DFBC 3C168009 */  lui        $s6, %hi(D_80092A70)
    /* 1EBC0 8001DFC0 ADC10008 */  sw         $at, 0x8($t6)
    /* 1EBC4 8001DFC4 3C018009 */  lui        $at, %hi(D_80090CAC)
    /* 1EBC8 8001DFC8 C4240CAC */  lwc1       $f4, %lo(D_80090CAC)($at)
    /* 1EBCC 8001DFCC 240D0001 */  addiu      $t5, $zero, 0x1
    /* 1EBD0 8001DFD0 26D62A70 */  addiu      $s6, $s6, %lo(D_80092A70)
    /* 1EBD4 8001DFD4 4600203C */  c.lt.s     $f4, $f0
    /* 1EBD8 8001DFD8 E7A40098 */  swc1       $f4, 0x98($sp)
    /* 1EBDC 8001DFDC 45020003 */  bc1fl      .L8001DFEC
    /* 1EBE0 8001DFE0 8FAA00B4 */   lw        $t2, 0xB4($sp)
    /* 1EBE4 8001DFE4 E7A00098 */  swc1       $f0, 0x98($sp)
    /* 1EBE8 8001DFE8 8FAA00B4 */  lw         $t2, 0xB4($sp)
  .L8001DFEC:
    /* 1EBEC 8001DFEC 3C12800B */  lui        $s2, %hi(D_800B1860)
    /* 1EBF0 8001DFF0 26521860 */  addiu      $s2, $s2, %lo(D_800B1860)
    /* 1EBF4 8001DFF4 8D420000 */  lw         $v0, 0x0($t2)
    /* 1EBF8 8001DFF8 00008025 */  or         $s0, $zero, $zero
    /* 1EBFC 8001DFFC 27B4008C */  addiu      $s4, $sp, 0x8C
    /* 1EC00 8001E000 904B006F */  lbu        $t3, 0x6F($v0)
    /* 1EC04 8001E004 3C11800B */  lui        $s1, %hi(D_800B1858)
    /* 1EC08 8001E008 15600002 */  bnez       $t3, .L8001E014
    /* 1EC0C 8001E00C AFAB00A8 */   sw        $t3, 0xA8($sp)
    /* 1EC10 8001E010 AFAD00A8 */  sw         $t5, 0xA8($sp)
  .L8001E014:
    /* 1EC14 8001E014 C6A6000C */  lwc1       $f6, 0xC($s5)
    /* 1EC18 8001E018 C6C80000 */  lwc1       $f8, 0x0($s6)
    /* 1EC1C 8001E01C 3C178009 */  lui        $s7, %hi(D_80092A74)
    /* 1EC20 8001E020 26F72A74 */  addiu      $s7, $s7, %lo(D_80092A74)
    /* 1EC24 8001E024 46083281 */  sub.s      $f10, $f6, $f8
    /* 1EC28 8001E028 C6B00014 */  lwc1       $f16, 0x14($s5)
    /* 1EC2C 8001E02C 3C19800B */  lui        $t9, %hi(D_800B1845)
    /* 1EC30 8001E030 00009825 */  or         $s3, $zero, $zero
    /* 1EC34 8001E034 E6AA000C */  swc1       $f10, 0xC($s5)
    /* 1EC38 8001E038 C6F20000 */  lwc1       $f18, 0x0($s7)
    /* 1EC3C 8001E03C 46128101 */  sub.s      $f4, $f16, $f18
    /* 1EC40 8001E040 E6A40014 */  swc1       $f4, 0x14($s5)
    /* 1EC44 8001E044 93391845 */  lbu        $t9, %lo(D_800B1845)($t9)
    /* 1EC48 8001E048 1B2000AE */  blez       $t9, .L8001E304
    /* 1EC4C 8001E04C 00000000 */   nop
    /* 1EC50 8001E050 4480A000 */  mtc1       $zero, $f20
    /* 1EC54 8001E054 26311858 */  addiu      $s1, $s1, %lo(D_800B1858)
  .L8001E058:
    /* 1EC58 8001E058 8EA40030 */  lw         $a0, 0x30($s5)
    /* 1EC5C 8001E05C 5080005A */  beql       $a0, $zero, .L8001E1C8
    /* 1EC60 8001E060 8E4D0000 */   lw        $t5, 0x0($s2)
    /* 1EC64 8001E064 8E430000 */  lw         $v1, 0x0($s2)
    /* 1EC68 8001E068 02803825 */  or         $a3, $s4, $zero
    /* 1EC6C 8001E06C 50600036 */  beql       $v1, $zero, .L8001E148
    /* 1EC70 8001E070 8E380000 */   lw        $t8, 0x0($s1)
    /* 1EC74 8001E074 8E380000 */  lw         $t8, 0x0($s1)
    /* 1EC78 8001E078 C468000C */  lwc1       $f8, 0xC($v1)
    /* 1EC7C 8001E07C 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 1EC80 8001E080 03101021 */  addu       $v0, $t8, $s0
    /* 1EC84 8001E084 C4460010 */  lwc1       $f6, 0x10($v0)
    /* 1EC88 8001E088 27A40068 */  addiu      $a0, $sp, 0x68
    /* 1EC8C 8001E08C 02802825 */  or         $a1, $s4, $zero
    /* 1EC90 8001E090 46083281 */  sub.s      $f10, $f6, $f8
    /* 1EC94 8001E094 E7AA008C */  swc1       $f10, 0x8C($sp)
    /* 1EC98 8001E098 C4720010 */  lwc1       $f18, 0x10($v1)
    /* 1EC9C 8001E09C C4500014 */  lwc1       $f16, 0x14($v0)
    /* 1ECA0 8001E0A0 46128101 */  sub.s      $f4, $f16, $f18
    /* 1ECA4 8001E0A4 44818000 */  mtc1       $at, $f16
    /* 1ECA8 8001E0A8 E7A40090 */  swc1       $f4, 0x90($sp)
    /* 1ECAC 8001E0AC C4680014 */  lwc1       $f8, 0x14($v1)
    /* 1ECB0 8001E0B0 C4460018 */  lwc1       $f6, 0x18($v0)
    /* 1ECB4 8001E0B4 E7B40074 */  swc1       $f20, 0x74($sp)
    /* 1ECB8 8001E0B8 E7B40078 */  swc1       $f20, 0x78($sp)
    /* 1ECBC 8001E0BC 46083281 */  sub.s      $f10, $f6, $f8
    /* 1ECC0 8001E0C0 E7B4007C */  swc1       $f20, 0x7C($sp)
    /* 1ECC4 8001E0C4 A7A0006C */  sh         $zero, 0x6C($sp)
    /* 1ECC8 8001E0C8 A7A0006A */  sh         $zero, 0x6A($sp)
    /* 1ECCC 8001E0CC E7AA0094 */  swc1       $f10, 0x94($sp)
    /* 1ECD0 8001E0D0 E7B00070 */  swc1       $f16, 0x70($sp)
    /* 1ECD4 8001E0D4 846E0000 */  lh         $t6, 0x0($v1)
    /* 1ECD8 8001E0D8 000E7823 */  negu       $t7, $t6
    /* 1ECDC 8001E0DC 0C00576B */  jal        vec3fRotate
    /* 1ECE0 8001E0E0 A7AF0068 */   sh        $t7, 0x68($sp)
    /* 1ECE4 8001E0E4 C7B2008C */  lwc1       $f18, 0x8C($sp)
    /* 1ECE8 8001E0E8 C7A60090 */  lwc1       $f6, 0x90($sp)
    /* 1ECEC 8001E0EC C7AA0094 */  lwc1       $f10, 0x94($sp)
    /* 1ECF0 8001E0F0 4600910D */  trunc.w.s  $f4, $f18
    /* 1ECF4 8001E0F4 8E380000 */  lw         $t8, 0x0($s1)
    /* 1ECF8 8001E0F8 4600320D */  trunc.w.s  $f8, $f6
    /* 1ECFC 8001E0FC 440A2000 */  mfc1       $t2, $f4
    /* 1ED00 8001E100 03107021 */  addu       $t6, $t8, $s0
    /* 1ED04 8001E104 4600540D */  trunc.w.s  $f16, $f10
    /* 1ED08 8001E108 440C4000 */  mfc1       $t4, $f8
    /* 1ED0C 8001E10C AFAA0080 */  sw         $t2, 0x80($sp)
    /* 1ED10 8001E110 44198000 */  mfc1       $t9, $f16
    /* 1ED14 8001E114 AFAC0084 */  sw         $t4, 0x84($sp)
    /* 1ED18 8001E118 AFB90088 */  sw         $t9, 0x88($sp)
    /* 1ED1C 8001E11C A5CA0000 */  sh         $t2, 0x0($t6)
    /* 1ED20 8001E120 8E290000 */  lw         $t1, 0x0($s1)
    /* 1ED24 8001E124 8FAF0084 */  lw         $t7, 0x84($sp)
    /* 1ED28 8001E128 01305821 */  addu       $t3, $t1, $s0
    /* 1ED2C 8001E12C A56F0002 */  sh         $t7, 0x2($t3)
    /* 1ED30 8001E130 8E2D0000 */  lw         $t5, 0x0($s1)
    /* 1ED34 8001E134 8FAC0088 */  lw         $t4, 0x88($sp)
    /* 1ED38 8001E138 01B0C821 */  addu       $t9, $t5, $s0
    /* 1ED3C 8001E13C 1000006A */  b          .L8001E2E8
    /* 1ED40 8001E140 A72C0004 */   sh        $t4, 0x4($t9)
    /* 1ED44 8001E144 8E380000 */  lw         $t8, 0x0($s1)
  .L8001E148:
    /* 1ED48 8001E148 27AA0090 */  addiu      $t2, $sp, 0x90
    /* 1ED4C 8001E14C 27AE0094 */  addiu      $t6, $sp, 0x94
    /* 1ED50 8001E150 03101021 */  addu       $v0, $t8, $s0
    /* 1ED54 8001E154 C44C0010 */  lwc1       $f12, 0x10($v0)
    /* 1ED58 8001E158 C44E0014 */  lwc1       $f14, 0x14($v0)
    /* 1ED5C 8001E15C 8C460018 */  lw         $a2, 0x18($v0)
    /* 1ED60 8001E160 AFA40018 */  sw         $a0, 0x18($sp)
    /* 1ED64 8001E164 AFAE0014 */  sw         $t6, 0x14($sp)
    /* 1ED68 8001E168 0C001162 */  jal        carrierFromWorld
    /* 1ED6C 8001E16C AFAA0010 */   sw        $t2, 0x10($sp)
    /* 1ED70 8001E170 C7B2008C */  lwc1       $f18, 0x8C($sp)
    /* 1ED74 8001E174 8E2B0000 */  lw         $t3, 0x0($s1)
    /* 1ED78 8001E178 4600910D */  trunc.w.s  $f4, $f18
    /* 1ED7C 8001E17C 01706821 */  addu       $t5, $t3, $s0
    /* 1ED80 8001E180 440F2000 */  mfc1       $t7, $f4
    /* 1ED84 8001E184 00000000 */  nop
    /* 1ED88 8001E188 A5AF0000 */  sh         $t7, 0x0($t5)
    /* 1ED8C 8001E18C C7A60090 */  lwc1       $f6, 0x90($sp)
    /* 1ED90 8001E190 8E380000 */  lw         $t8, 0x0($s1)
    /* 1ED94 8001E194 4600320D */  trunc.w.s  $f8, $f6
    /* 1ED98 8001E198 03105021 */  addu       $t2, $t8, $s0
    /* 1ED9C 8001E19C 44194000 */  mfc1       $t9, $f8
    /* 1EDA0 8001E1A0 00000000 */  nop
    /* 1EDA4 8001E1A4 A5590002 */  sh         $t9, 0x2($t2)
    /* 1EDA8 8001E1A8 C7AA0094 */  lwc1       $f10, 0x94($sp)
    /* 1EDAC 8001E1AC 8E2B0000 */  lw         $t3, 0x0($s1)
    /* 1EDB0 8001E1B0 4600540D */  trunc.w.s  $f16, $f10
    /* 1EDB4 8001E1B4 01707821 */  addu       $t7, $t3, $s0
    /* 1EDB8 8001E1B8 44098000 */  mfc1       $t1, $f16
    /* 1EDBC 8001E1BC 1000004A */  b          .L8001E2E8
    /* 1EDC0 8001E1C0 A5E90004 */   sh        $t1, 0x4($t7)
    /* 1EDC4 8001E1C4 8E4D0000 */  lw         $t5, 0x0($s2)
  .L8001E1C8:
    /* 1EDC8 8001E1C8 51A0002F */  beql       $t5, $zero, .L8001E288
    /* 1EDCC 8001E1CC 8E2C0000 */   lw        $t4, 0x0($s1)
    /* 1EDD0 8001E1D0 8E2C0000 */  lw         $t4, 0x0($s1)
    /* 1EDD4 8001E1D4 01901021 */  addu       $v0, $t4, $s0
    /* 1EDD8 8001E1D8 C4520010 */  lwc1       $f18, 0x10($v0)
    /* 1EDDC 8001E1DC E7B2008C */  swc1       $f18, 0x8C($sp)
    /* 1EDE0 8001E1E0 C4440014 */  lwc1       $f4, 0x14($v0)
    /* 1EDE4 8001E1E4 C7A8008C */  lwc1       $f8, 0x8C($sp)
    /* 1EDE8 8001E1E8 E7A40090 */  swc1       $f4, 0x90($sp)
    /* 1EDEC 8001E1EC C4460018 */  lwc1       $f6, 0x18($v0)
    /* 1EDF0 8001E1F0 4600428D */  trunc.w.s  $f10, $f8
    /* 1EDF4 8001E1F4 C7B00090 */  lwc1       $f16, 0x90($sp)
    /* 1EDF8 8001E1F8 E7A60094 */  swc1       $f6, 0x94($sp)
    /* 1EDFC 8001E1FC C7A40094 */  lwc1       $f4, 0x94($sp)
    /* 1EE00 8001E200 44195000 */  mfc1       $t9, $f10
    /* 1EE04 8001E204 4600848D */  trunc.w.s  $f18, $f16
    /* 1EE08 8001E208 C6D00000 */  lwc1       $f16, 0x0($s6)
    /* 1EE0C 8001E20C 44994000 */  mtc1       $t9, $f8
    /* 1EE10 8001E210 4600218D */  trunc.w.s  $f6, $f4
    /* 1EE14 8001E214 440E9000 */  mfc1       $t6, $f18
    /* 1EE18 8001E218 AFB90080 */  sw         $t9, 0x80($sp)
    /* 1EE1C 8001E21C 468042A0 */  cvt.s.w    $f10, $f8
    /* 1EE20 8001E220 44093000 */  mfc1       $t1, $f6
    /* 1EE24 8001E224 AFAE0084 */  sw         $t6, 0x84($sp)
    /* 1EE28 8001E228 44893000 */  mtc1       $t1, $f6
    /* 1EE2C 8001E22C AFA90088 */  sw         $t1, 0x88($sp)
    /* 1EE30 8001E230 46105481 */  sub.s      $f18, $f10, $f16
    /* 1EE34 8001E234 C6EA0000 */  lwc1       $f10, 0x0($s7)
    /* 1EE38 8001E238 46803220 */  cvt.s.w    $f8, $f6
    /* 1EE3C 8001E23C 4600910D */  trunc.w.s  $f4, $f18
    /* 1EE40 8001E240 460A4401 */  sub.s      $f16, $f8, $f10
    /* 1EE44 8001E244 440D2000 */  mfc1       $t5, $f4
    /* 1EE48 8001E248 4600848D */  trunc.w.s  $f18, $f16
    /* 1EE4C 8001E24C AFAD0080 */  sw         $t5, 0x80($sp)
    /* 1EE50 8001E250 44189000 */  mfc1       $t8, $f18
    /* 1EE54 8001E254 00000000 */  nop
    /* 1EE58 8001E258 AFB80088 */  sw         $t8, 0x88($sp)
    /* 1EE5C 8001E25C A44D0000 */  sh         $t5, 0x0($v0)
    /* 1EE60 8001E260 8E2E0000 */  lw         $t6, 0x0($s1)
    /* 1EE64 8001E264 8FAA0084 */  lw         $t2, 0x84($sp)
    /* 1EE68 8001E268 01D05821 */  addu       $t3, $t6, $s0
    /* 1EE6C 8001E26C A56A0002 */  sh         $t2, 0x2($t3)
    /* 1EE70 8001E270 8E2F0000 */  lw         $t7, 0x0($s1)
    /* 1EE74 8001E274 8FB90088 */  lw         $t9, 0x88($sp)
    /* 1EE78 8001E278 01F04821 */  addu       $t1, $t7, $s0
    /* 1EE7C 8001E27C 1000001A */  b          .L8001E2E8
    /* 1EE80 8001E280 A5390004 */   sh        $t9, 0x4($t1)
    /* 1EE84 8001E284 8E2C0000 */  lw         $t4, 0x0($s1)
  .L8001E288:
    /* 1EE88 8001E288 C6C60000 */  lwc1       $f6, 0x0($s6)
    /* 1EE8C 8001E28C 01901021 */  addu       $v0, $t4, $s0
    /* 1EE90 8001E290 C4440010 */  lwc1       $f4, 0x10($v0)
    /* 1EE94 8001E294 46062201 */  sub.s      $f8, $f4, $f6
    /* 1EE98 8001E298 4600428D */  trunc.w.s  $f10, $f8
    /* 1EE9C 8001E29C 440D5000 */  mfc1       $t5, $f10
    /* 1EEA0 8001E2A0 00000000 */  nop
    /* 1EEA4 8001E2A4 A44D0000 */  sh         $t5, 0x0($v0)
    /* 1EEA8 8001E2A8 8E2E0000 */  lw         $t6, 0x0($s1)
    /* 1EEAC 8001E2AC 01D01021 */  addu       $v0, $t6, $s0
    /* 1EEB0 8001E2B0 C4500014 */  lwc1       $f16, 0x14($v0)
    /* 1EEB4 8001E2B4 4600848D */  trunc.w.s  $f18, $f16
    /* 1EEB8 8001E2B8 440B9000 */  mfc1       $t3, $f18
    /* 1EEBC 8001E2BC 00000000 */  nop
    /* 1EEC0 8001E2C0 A44B0002 */  sh         $t3, 0x2($v0)
    /* 1EEC4 8001E2C4 8E2F0000 */  lw         $t7, 0x0($s1)
    /* 1EEC8 8001E2C8 C6E60000 */  lwc1       $f6, 0x0($s7)
    /* 1EECC 8001E2CC 01F01021 */  addu       $v0, $t7, $s0
    /* 1EED0 8001E2D0 C4440018 */  lwc1       $f4, 0x18($v0)
    /* 1EED4 8001E2D4 46062201 */  sub.s      $f8, $f4, $f6
    /* 1EED8 8001E2D8 4600428D */  trunc.w.s  $f10, $f8
    /* 1EEDC 8001E2DC 44095000 */  mfc1       $t1, $f10
    /* 1EEE0 8001E2E0 00000000 */  nop
    /* 1EEE4 8001E2E4 A4490004 */  sh         $t1, 0x4($v0)
  .L8001E2E8:
    /* 1EEE8 8001E2E8 3C0C800B */  lui        $t4, %hi(D_800B1845)
    /* 1EEEC 8001E2EC 918C1845 */  lbu        $t4, %lo(D_800B1845)($t4)
    /* 1EEF0 8001E2F0 26730001 */  addiu      $s3, $s3, 0x1
    /* 1EEF4 8001E2F4 26520004 */  addiu      $s2, $s2, 0x4
    /* 1EEF8 8001E2F8 026C082A */  slt        $at, $s3, $t4
    /* 1EEFC 8001E2FC 1420FF56 */  bnez       $at, .L8001E058
    /* 1EF00 8001E300 2610001C */   addiu     $s0, $s0, 0x1C
  .L8001E304:
    /* 1EF04 8001E304 3C08800B */  lui        $t0, %hi(D_800B1848)
    /* 1EF08 8001E308 8D081848 */  lw         $t0, %lo(D_800B1848)($t0)
    /* 1EF0C 8001E30C 3C01800B */  lui        $at, %hi(D_800B1846)
    /* 1EF10 8001E310 3C13800B */  lui        $s3, %hi(D_800B184C)
    /* 1EF14 8001E314 2673184C */  addiu      $s3, $s3, %lo(D_800B184C)
    /* 1EF18 8001E318 A0201846 */  sb         $zero, %lo(D_800B1846)($at)
    /* 1EF1C 8001E31C AE680000 */  sw         $t0, 0x0($s3)
    /* 1EF20 8001E320 8EB80050 */  lw         $t8, 0x50($s5)
    /* 1EF24 8001E324 3C11800B */  lui        $s1, %hi(D_800B1858)
    /* 1EF28 8001E328 4480A000 */  mtc1       $zero, $f20
    /* 1EF2C 8001E32C 93020087 */  lbu        $v0, 0x87($t8)
    /* 1EF30 8001E330 26311858 */  addiu      $s1, $s1, %lo(D_800B1858)
    /* 1EF34 8001E334 3C10800B */  lui        $s0, %hi(D_800B1842)
    /* 1EF38 8001E338 304D000F */  andi       $t5, $v0, 0xF
    /* 1EF3C 8001E33C 11A00097 */  beqz       $t5, .L8001E59C
    /* 1EF40 8001E340 304E0001 */   andi      $t6, $v0, 0x1
    /* 1EF44 8001E344 11C00004 */  beqz       $t6, .L8001E358
    /* 1EF48 8001E348 26101842 */   addiu     $s0, $s0, %lo(D_800B1842)
    /* 1EF4C 8001E34C 250B2CD3 */  addiu      $t3, $t0, 0x2CD3
    /* 1EF50 8001E350 10000013 */  b          .L8001E3A0
    /* 1EF54 8001E354 AE6B0000 */   sw        $t3, 0x0($s3)
  .L8001E358:
    /* 1EF58 8001E358 304F0002 */  andi       $t7, $v0, 0x2
    /* 1EF5C 8001E35C 11E00005 */  beqz       $t7, .L8001E374
    /* 1EF60 8001E360 304C0004 */   andi      $t4, $v0, 0x4
    /* 1EF64 8001E364 8E790000 */  lw         $t9, 0x0($s3)
    /* 1EF68 8001E368 272929D6 */  addiu      $t1, $t9, 0x29D6
    /* 1EF6C 8001E36C 1000000C */  b          .L8001E3A0
    /* 1EF70 8001E370 AE690000 */   sw        $t1, 0x0($s3)
  .L8001E374:
    /* 1EF74 8001E374 11800005 */  beqz       $t4, .L8001E38C
    /* 1EF78 8001E378 304E0008 */   andi      $t6, $v0, 0x8
    /* 1EF7C 8001E37C 8E780000 */  lw         $t8, 0x0($s3)
    /* 1EF80 8001E380 270D26D9 */  addiu      $t5, $t8, 0x26D9
    /* 1EF84 8001E384 10000006 */  b          .L8001E3A0
    /* 1EF88 8001E388 AE6D0000 */   sw        $t5, 0x0($s3)
  .L8001E38C:
    /* 1EF8C 8001E38C 11C00004 */  beqz       $t6, .L8001E3A0
    /* 1EF90 8001E390 00000000 */   nop
    /* 1EF94 8001E394 8E6A0000 */  lw         $t2, 0x0($s3)
    /* 1EF98 8001E398 254B23DC */  addiu      $t3, $t2, 0x23DC
    /* 1EF9C 8001E39C AE6B0000 */  sw         $t3, 0x0($s3)
  .L8001E3A0:
    /* 1EFA0 8001E3A0 3C0F800B */  lui        $t7, %hi(D_800B1844)
    /* 1EFA4 8001E3A4 91EF1844 */  lbu        $t7, %lo(D_800B1844)($t7)
    /* 1EFA8 8001E3A8 240C0001 */  addiu      $t4, $zero, 0x1
    /* 1EFAC 8001E3AC 3C01800B */  lui        $at, %hi(D_800B1844)
    /* 1EFB0 8001E3B0 A02C1844 */  sb         $t4, %lo(D_800B1844)($at)
    /* 1EFB4 8001E3B4 3C018009 */  lui        $at, %hi(D_80090CB4)
    /* 1EFB8 8001E3B8 C4200CB4 */  lwc1       $f0, %lo(D_80090CB4)($at)
    /* 1EFBC 8001E3BC 3C12800B */  lui        $s2, %hi(D_800B1843)
    /* 1EFC0 8001E3C0 26521843 */  addiu      $s2, $s2, %lo(D_800B1843)
    /* 1EFC4 8001E3C4 4600A032 */  c.eq.s     $f20, $f0
    /* 1EFC8 8001E3C8 3C19800B */  lui        $t9, %hi(D_800B1841)
    /* 1EFCC 8001E3CC 3C09800B */  lui        $t1, %hi(D_800B1840)
    /* 1EFD0 8001E3D0 83391841 */  lb         $t9, %lo(D_800B1841)($t9)
    /* 1EFD4 8001E3D4 81291840 */  lb         $t1, %lo(D_800B1840)($t1)
    /* 1EFD8 8001E3D8 92180000 */  lbu        $t8, 0x0($s0)
    /* 1EFDC 8001E3DC 924D0000 */  lbu        $t5, 0x0($s2)
    /* 1EFE0 8001E3E0 A3AF00A1 */  sb         $t7, 0xA1($sp)
    /* 1EFE4 8001E3E4 A3B900A0 */  sb         $t9, 0xA0($sp)
    /* 1EFE8 8001E3E8 A3A9009F */  sb         $t1, 0x9F($sp)
    /* 1EFEC 8001E3EC A3B8009E */  sb         $t8, 0x9E($sp)
    /* 1EFF0 8001E3F0 45010008 */  bc1t       .L8001E414
    /* 1EFF4 8001E3F4 A3AD009D */   sb        $t5, 0x9D($sp)
    /* 1EFF8 8001E3F8 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 1EFFC 8001E3FC 44818000 */  mtc1       $at, $f16
    /* 1F000 8001E400 C7B20098 */  lwc1       $f18, 0x98($sp)
    /* 1F004 8001E404 46128101 */  sub.s      $f4, $f16, $f18
    /* 1F008 8001E408 46002182 */  mul.s      $f6, $f4, $f0
    /* 1F00C 8001E40C 46123200 */  add.s      $f8, $f6, $f18
    /* 1F010 8001E410 E7A80098 */  swc1       $f8, 0x98($sp)
  .L8001E414:
    /* 1F014 8001E414 8EAE0050 */  lw         $t6, 0x50($s5)
    /* 1F018 8001E418 C7A60098 */  lwc1       $f6, 0x98($sp)
    /* 1F01C 8001E41C 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 1F020 8001E420 91CA0086 */  lbu        $t2, 0x86($t6)
    /* 1F024 8001E424 448A5000 */  mtc1       $t2, $f10
    /* 1F028 8001E428 05410004 */  bgez       $t2, .L8001E43C
    /* 1F02C 8001E42C 46805420 */   cvt.s.w   $f16, $f10
    /* 1F030 8001E430 44812000 */  mtc1       $at, $f4
    /* 1F034 8001E434 00000000 */  nop
    /* 1F038 8001E438 46048400 */  add.s      $f16, $f16, $f4
  .L8001E43C:
    /* 1F03C 8001E43C 46068482 */  mul.s      $f18, $f16, $f6
    /* 1F040 8001E440 240F0001 */  addiu      $t7, $zero, 0x1
    /* 1F044 8001E444 3C014F00 */  lui        $at, (0x4F000000 >> 16)
    /* 1F048 8001E448 444BF800 */  cfc1       $t3, $31
    /* 1F04C 8001E44C 44CFF800 */  ctc1       $t7, $31
    /* 1F050 8001E450 00000000 */  nop
    /* 1F054 8001E454 46009224 */  cvt.w.s    $f8, $f18
    /* 1F058 8001E458 444FF800 */  cfc1       $t7, $31
    /* 1F05C 8001E45C 00000000 */  nop
    /* 1F060 8001E460 31EF0078 */  andi       $t7, $t7, 0x78
    /* 1F064 8001E464 51E00013 */  beql       $t7, $zero, .L8001E4B4
    /* 1F068 8001E468 440F4000 */   mfc1      $t7, $f8
    /* 1F06C 8001E46C 44814000 */  mtc1       $at, $f8
    /* 1F070 8001E470 240F0001 */  addiu      $t7, $zero, 0x1
    /* 1F074 8001E474 46089201 */  sub.s      $f8, $f18, $f8
    /* 1F078 8001E478 44CFF800 */  ctc1       $t7, $31
    /* 1F07C 8001E47C 00000000 */  nop
    /* 1F080 8001E480 46004224 */  cvt.w.s    $f8, $f8
    /* 1F084 8001E484 444FF800 */  cfc1       $t7, $31
    /* 1F088 8001E488 00000000 */  nop
    /* 1F08C 8001E48C 31EF0078 */  andi       $t7, $t7, 0x78
    /* 1F090 8001E490 15E00005 */  bnez       $t7, .L8001E4A8
    /* 1F094 8001E494 00000000 */   nop
    /* 1F098 8001E498 440F4000 */  mfc1       $t7, $f8
    /* 1F09C 8001E49C 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 1F0A0 8001E4A0 10000007 */  b          .L8001E4C0
    /* 1F0A4 8001E4A4 01E17825 */   or        $t7, $t7, $at
  .L8001E4A8:
    /* 1F0A8 8001E4A8 10000005 */  b          .L8001E4C0
    /* 1F0AC 8001E4AC 240FFFFF */   addiu     $t7, $zero, -0x1
    /* 1F0B0 8001E4B0 440F4000 */  mfc1       $t7, $f8
  .L8001E4B4:
    /* 1F0B4 8001E4B4 00000000 */  nop
    /* 1F0B8 8001E4B8 05E0FFFB */  bltz       $t7, .L8001E4A8
    /* 1F0BC 8001E4BC 00000000 */   nop
  .L8001E4C0:
    /* 1F0C0 8001E4C0 A24F0000 */  sb         $t7, 0x0($s2)
    /* 1F0C4 8001E4C4 8EB90050 */  lw         $t9, 0x50($s5)
    /* 1F0C8 8001E4C8 44CBF800 */  ctc1       $t3, $31
    /* 1F0CC 8001E4CC C7A60098 */  lwc1       $f6, 0x98($sp)
    /* 1F0D0 8001E4D0 93290085 */  lbu        $t1, 0x85($t9)
    /* 1F0D4 8001E4D4 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 1F0D8 8001E4D8 44895000 */  mtc1       $t1, $f10
    /* 1F0DC 8001E4DC 05210004 */  bgez       $t1, .L8001E4F0
    /* 1F0E0 8001E4E0 46805120 */   cvt.s.w   $f4, $f10
    /* 1F0E4 8001E4E4 44818000 */  mtc1       $at, $f16
    /* 1F0E8 8001E4E8 00000000 */  nop
    /* 1F0EC 8001E4EC 46102100 */  add.s      $f4, $f4, $f16
  .L8001E4F0:
    /* 1F0F0 8001E4F0 46062482 */  mul.s      $f18, $f4, $f6
    /* 1F0F4 8001E4F4 24180001 */  addiu      $t8, $zero, 0x1
    /* 1F0F8 8001E4F8 3C014F00 */  lui        $at, (0x4F000000 >> 16)
    /* 1F0FC 8001E4FC 444CF800 */  cfc1       $t4, $31
    /* 1F100 8001E500 44D8F800 */  ctc1       $t8, $31
    /* 1F104 8001E504 00000000 */  nop
    /* 1F108 8001E508 46009224 */  cvt.w.s    $f8, $f18
    /* 1F10C 8001E50C 4458F800 */  cfc1       $t8, $31
    /* 1F110 8001E510 00000000 */  nop
    /* 1F114 8001E514 33180078 */  andi       $t8, $t8, 0x78
    /* 1F118 8001E518 53000013 */  beql       $t8, $zero, .L8001E568
    /* 1F11C 8001E51C 44184000 */   mfc1      $t8, $f8
    /* 1F120 8001E520 44814000 */  mtc1       $at, $f8
    /* 1F124 8001E524 24180001 */  addiu      $t8, $zero, 0x1
    /* 1F128 8001E528 46089201 */  sub.s      $f8, $f18, $f8
    /* 1F12C 8001E52C 44D8F800 */  ctc1       $t8, $31
    /* 1F130 8001E530 00000000 */  nop
    /* 1F134 8001E534 46004224 */  cvt.w.s    $f8, $f8
    /* 1F138 8001E538 4458F800 */  cfc1       $t8, $31
    /* 1F13C 8001E53C 00000000 */  nop
    /* 1F140 8001E540 33180078 */  andi       $t8, $t8, 0x78
    /* 1F144 8001E544 17000005 */  bnez       $t8, .L8001E55C
    /* 1F148 8001E548 00000000 */   nop
    /* 1F14C 8001E54C 44184000 */  mfc1       $t8, $f8
    /* 1F150 8001E550 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 1F154 8001E554 10000007 */  b          .L8001E574
    /* 1F158 8001E558 0301C025 */   or        $t8, $t8, $at
  .L8001E55C:
    /* 1F15C 8001E55C 10000005 */  b          .L8001E574
    /* 1F160 8001E560 2418FFFF */   addiu     $t8, $zero, -0x1
    /* 1F164 8001E564 44184000 */  mfc1       $t8, $f8
  .L8001E568:
    /* 1F168 8001E568 00000000 */  nop
    /* 1F16C 8001E56C 0700FFFB */  bltz       $t8, .L8001E55C
    /* 1F170 8001E570 00000000 */   nop
  .L8001E574:
    /* 1F174 8001E574 A2180000 */  sb         $t8, 0x0($s0)
    /* 1F178 8001E578 8EAD0050 */  lw         $t5, 0x50($s5)
    /* 1F17C 8001E57C 3C01800B */  lui        $at, %hi(D_800B1840)
    /* 1F180 8001E580 44CCF800 */  ctc1       $t4, $31
    /* 1F184 8001E584 81AE0084 */  lb         $t6, 0x84($t5)
    /* 1F188 8001E588 A02E1840 */  sb         $t6, %lo(D_800B1840)($at)
    /* 1F18C 8001E58C 8EAA0050 */  lw         $t2, 0x50($s5)
    /* 1F190 8001E590 3C01800B */  lui        $at, %hi(D_800B1841)
    /* 1F194 8001E594 814B0083 */  lb         $t3, 0x83($t2)
    /* 1F198 8001E598 A02B1841 */  sb         $t3, %lo(D_800B1841)($at)
  .L8001E59C:
    /* 1F19C 8001E59C 92A200D5 */  lbu        $v0, 0xD5($s5)
    /* 1F1A0 8001E5A0 3C10800B */  lui        $s0, %hi(D_800B1842)
    /* 1F1A4 8001E5A4 3C12800B */  lui        $s2, %hi(D_800B1843)
    /* 1F1A8 8001E5A8 304F0020 */  andi       $t7, $v0, 0x20
    /* 1F1AC 8001E5AC 26521843 */  addiu      $s2, $s2, %lo(D_800B1843)
    /* 1F1B0 8001E5B0 11E00016 */  beqz       $t7, .L8001E60C
    /* 1F1B4 8001E5B4 26101842 */   addiu     $s0, $s0, %lo(D_800B1842)
    /* 1F1B8 8001E5B8 92430000 */  lbu        $v1, 0x0($s2)
    /* 1F1BC 8001E5BC 92020000 */  lbu        $v0, 0x0($s0)
    /* 1F1C0 8001E5C0 A3A300A2 */  sb         $v1, 0xA2($sp)
    /* 1F1C4 8001E5C4 92B900D7 */  lbu        $t9, 0xD7($s5)
    /* 1F1C8 8001E5C8 0040A025 */  or         $s4, $v0, $zero
    /* 1F1CC 8001E5CC 00790019 */  multu      $v1, $t9
    /* 1F1D0 8001E5D0 00004812 */  mflo       $t1
    /* 1F1D4 8001E5D4 00096203 */  sra        $t4, $t1, 8
    /* 1F1D8 8001E5D8 A24C0000 */  sb         $t4, 0x0($s2)
    /* 1F1DC 8001E5DC 8EB80050 */  lw         $t8, 0x50($s5)
    /* 1F1E0 8001E5E0 930D0087 */  lbu        $t5, 0x87($t8)
    /* 1F1E4 8001E5E4 31AE000F */  andi       $t6, $t5, 0xF
    /* 1F1E8 8001E5E8 15C00006 */  bnez       $t6, .L8001E604
    /* 1F1EC 8001E5EC 00000000 */   nop
    /* 1F1F0 8001E5F0 92AA00D7 */  lbu        $t2, 0xD7($s5)
    /* 1F1F4 8001E5F4 004A0019 */  multu      $v0, $t2
    /* 1F1F8 8001E5F8 00005812 */  mflo       $t3
    /* 1F1FC 8001E5FC 000B7A03 */  sra        $t7, $t3, 8
    /* 1F200 8001E600 A20F0000 */  sb         $t7, 0x0($s0)
  .L8001E604:
    /* 1F204 8001E604 10000031 */  b          .L8001E6CC
    /* 1F208 8001E608 A3B400A3 */   sb        $s4, 0xA3($sp)
  .L8001E60C:
    /* 1F20C 8001E60C 30430004 */  andi       $v1, $v0, 0x4
    /* 1F210 8001E610 10600012 */  beqz       $v1, .L8001E65C
    /* 1F214 8001E614 30590008 */   andi      $t9, $v0, 0x8
    /* 1F218 8001E618 13200010 */  beqz       $t9, .L8001E65C
    /* 1F21C 8001E61C 00000000 */   nop
    /* 1F220 8001E620 92430000 */  lbu        $v1, 0x0($s2)
    /* 1F224 8001E624 92140000 */  lbu        $s4, 0x0($s0)
    /* 1F228 8001E628 A3A300A2 */  sb         $v1, 0xA2($sp)
    /* 1F22C 8001E62C 92A900D7 */  lbu        $t1, 0xD7($s5)
    /* 1F230 8001E630 00690019 */  multu      $v1, $t1
    /* 1F234 8001E634 00006012 */  mflo       $t4
    /* 1F238 8001E638 000CC203 */  sra        $t8, $t4, 8
    /* 1F23C 8001E63C A2580000 */  sb         $t8, 0x0($s2)
    /* 1F240 8001E640 92AD00D7 */  lbu        $t5, 0xD7($s5)
    /* 1F244 8001E644 A3B400A3 */  sb         $s4, 0xA3($sp)
    /* 1F248 8001E648 028D0019 */  multu      $s4, $t5
    /* 1F24C 8001E64C 00007012 */  mflo       $t6
    /* 1F250 8001E650 000E5203 */  sra        $t2, $t6, 8
    /* 1F254 8001E654 1000001D */  b          .L8001E6CC
    /* 1F258 8001E658 A20A0000 */   sb        $t2, 0x0($s0)
  .L8001E65C:
    /* 1F25C 8001E65C 10600013 */  beqz       $v1, .L8001E6AC
    /* 1F260 8001E660 304A0008 */   andi      $t2, $v0, 0x8
    /* 1F264 8001E664 92430000 */  lbu        $v1, 0x0($s2)
    /* 1F268 8001E668 240400FF */  addiu      $a0, $zero, 0xFF
    /* 1F26C 8001E66C 92140000 */  lbu        $s4, 0x0($s0)
    /* 1F270 8001E670 A3A300A2 */  sb         $v1, 0xA2($sp)
    /* 1F274 8001E674 92AB00D7 */  lbu        $t3, 0xD7($s5)
    /* 1F278 8001E678 008B7823 */  subu       $t7, $a0, $t3
    /* 1F27C 8001E67C 006F0019 */  multu      $v1, $t7
    /* 1F280 8001E680 0000C812 */  mflo       $t9
    /* 1F284 8001E684 00194A03 */  sra        $t1, $t9, 8
    /* 1F288 8001E688 A2490000 */  sb         $t1, 0x0($s2)
    /* 1F28C 8001E68C 92AC00D7 */  lbu        $t4, 0xD7($s5)
    /* 1F290 8001E690 A3B400A3 */  sb         $s4, 0xA3($sp)
    /* 1F294 8001E694 008CC023 */  subu       $t8, $a0, $t4
    /* 1F298 8001E698 02980019 */  multu      $s4, $t8
    /* 1F29C 8001E69C 00006812 */  mflo       $t5
    /* 1F2A0 8001E6A0 000D7203 */  sra        $t6, $t5, 8
    /* 1F2A4 8001E6A4 10000009 */  b          .L8001E6CC
    /* 1F2A8 8001E6A8 A20E0000 */   sb        $t6, 0x0($s0)
  .L8001E6AC:
    /* 1F2AC 8001E6AC 51400008 */  beql       $t2, $zero, .L8001E6D0
    /* 1F2B0 8001E6B0 8FAF00B4 */   lw        $t7, 0xB4($sp)
    /* 1F2B4 8001E6B4 92140000 */  lbu        $s4, 0x0($s0)
    /* 1F2B8 8001E6B8 924B0000 */  lbu        $t3, 0x0($s2)
    /* 1F2BC 8001E6BC A2400000 */  sb         $zero, 0x0($s2)
    /* 1F2C0 8001E6C0 A2000000 */  sb         $zero, 0x0($s0)
    /* 1F2C4 8001E6C4 A3B400A3 */  sb         $s4, 0xA3($sp)
    /* 1F2C8 8001E6C8 A3AB00A2 */  sb         $t3, 0xA2($sp)
  .L8001E6CC:
    /* 1F2CC 8001E6CC 8FAF00B4 */  lw         $t7, 0xB4($sp)
  .L8001E6D0:
    /* 1F2D0 8001E6D0 93B400A3 */  lbu        $s4, 0xA3($sp)
    /* 1F2D4 8001E6D4 8FA600A8 */  lw         $a2, 0xA8($sp)
    /* 1F2D8 8001E6D8 95E20034 */  lhu        $v0, 0x34($t7)
    /* 1F2DC 8001E6DC 8DED0000 */  lw         $t5, 0x0($t7)
    /* 1F2E0 8001E6E0 0002C843 */  sra        $t9, $v0, 1
    /* 1F2E4 8001E6E4 33290001 */  andi       $t1, $t9, 0x1
    /* 1F2E8 8001E6E8 304E0001 */  andi       $t6, $v0, 0x1
    /* 1F2EC 8001E6EC 000E5080 */  sll        $t2, $t6, 2
    /* 1F2F0 8001E6F0 00096080 */  sll        $t4, $t1, 2
    /* 1F2F4 8001E6F4 01ECC021 */  addu       $t8, $t7, $t4
    /* 1F2F8 8001E6F8 01EA5821 */  addu       $t3, $t7, $t2
    /* 1F2FC 8001E6FC 8D67000C */  lw         $a3, 0xC($t3)
    /* 1F300 8001E700 8F040004 */  lw         $a0, 0x4($t8)
    /* 1F304 8001E704 8DA50018 */  lw         $a1, 0x18($t5)
    /* 1F308 8001E708 8E2C0000 */  lw         $t4, 0x0($s1)
    /* 1F30C 8001E70C 92490000 */  lbu        $t1, 0x0($s2)
    /* 1F310 8001E710 92190000 */  lbu        $t9, 0x0($s0)
    /* 1F314 8001E714 AFA80018 */  sw         $t0, 0x18($sp)
    /* 1F318 8001E718 AFAC001C */  sw         $t4, 0x1C($sp)
    /* 1F31C 8001E71C AFA90014 */  sw         $t1, 0x14($sp)
    /* 1F320 8001E720 AFB90010 */  sw         $t9, 0x10($sp)
    /* 1F324 8001E724 C6AA00A8 */  lwc1       $f10, 0xA8($s5)
    /* 1F328 8001E728 0C007E24 */  jal        modelLightVertices
    /* 1F32C 8001E72C E7AA0020 */   swc1      $f10, 0x20($sp)
    /* 1F330 8001E730 8EB80050 */  lw         $t8, 0x50($s5)
    /* 1F334 8001E734 93A300A2 */  lbu        $v1, 0xA2($sp)
    /* 1F338 8001E738 93AF00A1 */  lbu        $t7, 0xA1($sp)
    /* 1F33C 8001E73C 930D0087 */  lbu        $t5, 0x87($t8)
    /* 1F340 8001E740 3C01800B */  lui        $at, %hi(D_800B1844)
    /* 1F344 8001E744 31AE000F */  andi       $t6, $t5, 0xF
    /* 1F348 8001E748 11C0000D */  beqz       $t6, .L8001E780
    /* 1F34C 8001E74C 00000000 */   nop
    /* 1F350 8001E750 93AA009D */  lbu        $t2, 0x9D($sp)
    /* 1F354 8001E754 93AB009E */  lbu        $t3, 0x9E($sp)
    /* 1F358 8001E758 A02F1844 */  sb         $t7, %lo(D_800B1844)($at)
    /* 1F35C 8001E75C 83B900A0 */  lb         $t9, 0xA0($sp)
    /* 1F360 8001E760 83A9009F */  lb         $t1, 0x9F($sp)
    /* 1F364 8001E764 3C01800B */  lui        $at, %hi(D_800B1841)
    /* 1F368 8001E768 A24A0000 */  sb         $t2, 0x0($s2)
    /* 1F36C 8001E76C A20B0000 */  sb         $t3, 0x0($s0)
    /* 1F370 8001E770 A0391841 */  sb         $t9, %lo(D_800B1841)($at)
    /* 1F374 8001E774 3C01800B */  lui        $at, %hi(D_800B1840)
    /* 1F378 8001E778 A0291840 */  sb         $t1, %lo(D_800B1840)($at)
    /* 1F37C 8001E77C AE600000 */  sw         $zero, 0x0($s3)
  .L8001E780:
    /* 1F380 8001E780 3C018009 */  lui        $at, %hi(D_80090C9C)
    /* 1F384 8001E784 A0200C9C */  sb         $zero, %lo(D_80090C9C)($at)
    /* 1F388 8001E788 92A200D5 */  lbu        $v0, 0xD5($s5)
    /* 1F38C 8001E78C 304C0020 */  andi       $t4, $v0, 0x20
    /* 1F390 8001E790 11800004 */  beqz       $t4, .L8001E7A4
    /* 1F394 8001E794 30580004 */   andi      $t8, $v0, 0x4
    /* 1F398 8001E798 A2430000 */  sb         $v1, 0x0($s2)
    /* 1F39C 8001E79C 1000000A */  b          .L8001E7C8
    /* 1F3A0 8001E7A0 A2140000 */   sb        $s4, 0x0($s0)
  .L8001E7A4:
    /* 1F3A4 8001E7A4 13000004 */  beqz       $t8, .L8001E7B8
    /* 1F3A8 8001E7A8 304D0008 */   andi      $t5, $v0, 0x8
    /* 1F3AC 8001E7AC A2430000 */  sb         $v1, 0x0($s2)
    /* 1F3B0 8001E7B0 10000005 */  b          .L8001E7C8
    /* 1F3B4 8001E7B4 A2140000 */   sb        $s4, 0x0($s0)
  .L8001E7B8:
    /* 1F3B8 8001E7B8 51A00004 */  beql       $t5, $zero, .L8001E7CC
    /* 1F3BC 8001E7BC C6B0000C */   lwc1      $f16, 0xC($s5)
    /* 1F3C0 8001E7C0 A2430000 */  sb         $v1, 0x0($s2)
    /* 1F3C4 8001E7C4 A2140000 */  sb         $s4, 0x0($s0)
  .L8001E7C8:
    /* 1F3C8 8001E7C8 C6B0000C */  lwc1       $f16, 0xC($s5)
  .L8001E7CC:
    /* 1F3CC 8001E7CC C6C40000 */  lwc1       $f4, 0x0($s6)
    /* 1F3D0 8001E7D0 C6B20014 */  lwc1       $f18, 0x14($s5)
    /* 1F3D4 8001E7D4 46048180 */  add.s      $f6, $f16, $f4
    /* 1F3D8 8001E7D8 E6A6000C */  swc1       $f6, 0xC($s5)
    /* 1F3DC 8001E7DC C6E80000 */  lwc1       $f8, 0x0($s7)
    /* 1F3E0 8001E7E0 46089280 */  add.s      $f10, $f18, $f8
    /* 1F3E4 8001E7E4 E6AA0014 */  swc1       $f10, 0x14($s5)
    /* 1F3E8 8001E7E8 8FBF0054 */  lw         $ra, 0x54($sp)
    /* 1F3EC 8001E7EC D7B40028 */  ldc1       $f20, 0x28($sp)
    /* 1F3F0 8001E7F0 8FB00034 */  lw         $s0, 0x34($sp)
    /* 1F3F4 8001E7F4 8FB10038 */  lw         $s1, 0x38($sp)
    /* 1F3F8 8001E7F8 8FB2003C */  lw         $s2, 0x3C($sp)
    /* 1F3FC 8001E7FC 8FB30040 */  lw         $s3, 0x40($sp)
    /* 1F400 8001E800 8FB40044 */  lw         $s4, 0x44($sp)
    /* 1F404 8001E804 8FB50048 */  lw         $s5, 0x48($sp)
    /* 1F408 8001E808 8FB6004C */  lw         $s6, 0x4C($sp)
    /* 1F40C 8001E80C 8FB70050 */  lw         $s7, 0x50($sp)
    /* 1F410 8001E810 03E00008 */  jr         $ra
    /* 1F414 8001E814 27BD00B0 */   addiu     $sp, $sp, 0xB0
endlabel modelLight

/* Multiplies vertex colours with the tint of each part of a model. */
glabel modelTintVertices
    /* 1F418 8001E818 27BDFF98 */  addiu      $sp, $sp, -0x68
    /* 1F41C 8001E81C AFBF002C */  sw         $ra, 0x2C($sp)
    /* 1F420 8001E820 AFBE0028 */  sw         $fp, 0x28($sp)
    /* 1F424 8001E824 AFB70024 */  sw         $s7, 0x24($sp)
    /* 1F428 8001E828 AFB60020 */  sw         $s6, 0x20($sp)
    /* 1F42C 8001E82C AFB5001C */  sw         $s5, 0x1C($sp)
    /* 1F430 8001E830 AFB40018 */  sw         $s4, 0x18($sp)
    /* 1F434 8001E834 AFB30014 */  sw         $s3, 0x14($sp)
    /* 1F438 8001E838 AFB20010 */  sw         $s2, 0x10($sp)
    /* 1F43C 8001E83C AFB1000C */  sw         $s1, 0xC($sp)
    /* 1F440 8001E840 AFB00008 */  sw         $s0, 0x8($sp)
    /* 1F444 8001E844 00A03825 */  or         $a3, $a1, $zero
    /* 1F448 8001E848 8C8E0070 */  lw         $t6, 0x70($a0)
    /* 1F44C 8001E84C 3C1F800B */  lui        $ra, %hi(D_800B1831)
    /* 1F450 8001E850 3C1E800B */  lui        $fp, %hi(D_800B1830)
    /* 1F454 8001E854 AFAE0034 */  sw         $t6, 0x34($sp)
    /* 1F458 8001E858 8C820050 */  lw         $v0, 0x50($a0)
    /* 1F45C 8001E85C 27DE1830 */  addiu      $fp, $fp, %lo(D_800B1830)
    /* 1F460 8001E860 27FF1831 */  addiu      $ra, $ra, %lo(D_800B1831)
    /* 1F464 8001E864 8C4F000C */  lw         $t7, 0xC($v0)
    /* 1F468 8001E868 0000B825 */  or         $s7, $zero, $zero
    /* 1F46C 8001E86C 24130005 */  addiu      $s3, $zero, 0x5
    /* 1F470 8001E870 AFAF0030 */  sw         $t7, 0x30($sp)
    /* 1F474 8001E874 90580071 */  lbu        $t8, 0x71($v0)
    /* 1F478 8001E878 24120004 */  addiu      $s2, $zero, 0x4
    /* 1F47C 8001E87C 24110001 */  addiu      $s1, $zero, 0x1
    /* 1F480 8001E880 AFB8005C */  sw         $t8, 0x5C($sp)
    /* 1F484 8001E884 94D90034 */  lhu        $t9, 0x34($a2)
    /* 1F488 8001E888 00197043 */  sra        $t6, $t9, 1
    /* 1F48C 8001E88C 31CF0001 */  andi       $t7, $t6, 0x1
    /* 1F490 8001E890 8FAE005C */  lw         $t6, 0x5C($sp)
    /* 1F494 8001E894 000FC080 */  sll        $t8, $t7, 2
    /* 1F498 8001E898 00D8C821 */  addu       $t9, $a2, $t8
    /* 1F49C 8001E89C 19C00075 */  blez       $t6, .L8001EA74
    /* 1F4A0 8001E8A0 8F340004 */   lw        $s4, 0x4($t9)
    /* 1F4A4 8001E8A4 90E30076 */  lbu        $v1, 0x76($a3)
  .L8001E8A8:
    /* 1F4A8 8001E8A8 1860006E */  blez       $v1, .L8001EA64
    /* 1F4AC 8001E8AC 8FAF0030 */   lw        $t7, 0x30($sp)
    /* 1F4B0 8001E8B0 0017C040 */  sll        $t8, $s7, 1
    /* 1F4B4 8001E8B4 01F8B021 */  addu       $s6, $t7, $t8
    /* 1F4B8 8001E8B8 26D60001 */  addiu      $s6, $s6, 0x1
    /* 1F4BC 8001E8BC 0000A825 */  or         $s5, $zero, $zero
    /* 1F4C0 8001E8C0 8CF9003C */  lw         $t9, 0x3C($a3)
  .L8001E8C4:
    /* 1F4C4 8001E8C4 03357021 */  addu       $t6, $t9, $s5
    /* 1F4C8 8001E8C8 91CF000B */  lbu        $t7, 0xB($t6)
    /* 1F4CC 8001E8CC 8CF90008 */  lw         $t9, 0x8($a3)
    /* 1F4D0 8001E8D0 26B5000C */  addiu      $s5, $s5, 0xC
    /* 1F4D4 8001E8D4 000FC100 */  sll        $t8, $t7, 4
    /* 1F4D8 8001E8D8 03192021 */  addu       $a0, $t8, $t9
    /* 1F4DC 8001E8DC 908E000B */  lbu        $t6, 0xB($a0)
    /* 1F4E0 8001E8E0 92CF0000 */  lbu        $t7, 0x0($s6)
    /* 1F4E4 8001E8E4 8FB80034 */  lw         $t8, 0x34($sp)
    /* 1F4E8 8001E8E8 0017C900 */  sll        $t9, $s7, 4
    /* 1F4EC 8001E8EC 15CF0057 */  bne        $t6, $t7, .L8001EA4C
    /* 1F4F0 8001E8F0 03192821 */   addu      $a1, $t8, $t9
    /* 1F4F4 8001E8F4 90AC000C */  lbu        $t4, 0xC($a1)
    /* 1F4F8 8001E8F8 84820006 */  lh         $v0, 0x6($a0)
    /* 1F4FC 8001E8FC 848B0016 */  lh         $t3, 0x16($a0)
    /* 1F500 8001E900 90AD000D */  lbu        $t5, 0xD($a1)
    /* 1F504 8001E904 15800009 */  bnez       $t4, .L8001E92C
    /* 1F508 8001E908 90B0000E */   lbu       $s0, 0xE($a1)
    /* 1F50C 8001E90C 55A00008 */  bnel       $t5, $zero, .L8001E930
    /* 1F510 8001E910 93CE0000 */   lbu       $t6, 0x0($fp)
    /* 1F514 8001E914 56000006 */  bnel       $s0, $zero, .L8001E930
    /* 1F518 8001E918 93CE0000 */   lbu       $t6, 0x0($fp)
    /* 1F51C 8001E91C 00031080 */  sll        $v0, $v1, 2
    /* 1F520 8001E920 00431023 */  subu       $v0, $v0, $v1
    /* 1F524 8001E924 1000004C */  b          .L8001EA58
    /* 1F528 8001E928 00021080 */   sll       $v0, $v0, 2
  .L8001E92C:
    /* 1F52C 8001E92C 93CE0000 */  lbu        $t6, 0x0($fp)
  .L8001E930:
    /* 1F530 8001E930 93F80000 */  lbu        $t8, 0x0($ra)
    /* 1F534 8001E934 004B082A */  slt        $at, $v0, $t3
    /* 1F538 8001E938 01CC3021 */  addu       $a2, $t6, $t4
    /* 1F53C 8001E93C 3C0E800B */  lui        $t6, %hi(D_800B1832)
    /* 1F540 8001E940 91CE1832 */  lbu        $t6, %lo(D_800B1832)($t6)
    /* 1F544 8001E944 00067843 */  sra        $t7, $a2, 1
    /* 1F548 8001E948 01E03025 */  or         $a2, $t7, $zero
    /* 1F54C 8001E94C 030D4021 */  addu       $t0, $t8, $t5
    /* 1F550 8001E950 01D04821 */  addu       $t1, $t6, $s0
    /* 1F554 8001E954 0008C843 */  sra        $t9, $t0, 1
    /* 1F558 8001E958 00097843 */  sra        $t7, $t1, 1
    /* 1F55C 8001E95C 03204025 */  or         $t0, $t9, $zero
    /* 1F560 8001E960 1020003A */  beqz       $at, .L8001EA4C
    /* 1F564 8001E964 01E04825 */   or        $t1, $t7, $zero
    /* 1F568 8001E968 00022100 */  sll        $a0, $v0, 4
    /* 1F56C 8001E96C 000B5100 */  sll        $t2, $t3, 4
    /* 1F570 8001E970 8CF80004 */  lw         $t8, 0x4($a3)
  .L8001E974:
    /* 1F574 8001E974 03042821 */  addu       $a1, $t8, $a0
    /* 1F578 8001E978 90A3000F */  lbu        $v1, 0xF($a1)
    /* 1F57C 8001E97C 5060002F */  beql       $v1, $zero, .L8001EA3C
    /* 1F580 8001E980 24840010 */   addiu     $a0, $a0, 0x10
    /* 1F584 8001E984 5223002D */  beql       $s1, $v1, .L8001EA3C
    /* 1F588 8001E988 24840010 */   addiu     $a0, $a0, 0x10
    /* 1F58C 8001E98C 12430003 */  beq        $s2, $v1, .L8001E99C
    /* 1F590 8001E990 02841021 */   addu      $v0, $s4, $a0
    /* 1F594 8001E994 56630016 */  bnel       $s3, $v1, .L8001E9F0
    /* 1F598 8001E998 90AE000C */   lbu       $t6, 0xC($a1)
  .L8001E99C:
    /* 1F59C 8001E99C 90B9000C */  lbu        $t9, 0xC($a1)
    /* 1F5A0 8001E9A0 03260019 */  multu      $t9, $a2
    /* 1F5A4 8001E9A4 00007012 */  mflo       $t6
    /* 1F5A8 8001E9A8 000E7A03 */  sra        $t7, $t6, 8
    /* 1F5AC 8001E9AC A04F000C */  sb         $t7, 0xC($v0)
    /* 1F5B0 8001E9B0 8CF80004 */  lw         $t8, 0x4($a3)
    /* 1F5B4 8001E9B4 0304C821 */  addu       $t9, $t8, $a0
    /* 1F5B8 8001E9B8 932E000D */  lbu        $t6, 0xD($t9)
    /* 1F5BC 8001E9BC 01C80019 */  multu      $t6, $t0
    /* 1F5C0 8001E9C0 00007812 */  mflo       $t7
    /* 1F5C4 8001E9C4 000FC203 */  sra        $t8, $t7, 8
    /* 1F5C8 8001E9C8 A058000D */  sb         $t8, 0xD($v0)
    /* 1F5CC 8001E9CC 8CF90004 */  lw         $t9, 0x4($a3)
    /* 1F5D0 8001E9D0 03247021 */  addu       $t6, $t9, $a0
    /* 1F5D4 8001E9D4 91CF000E */  lbu        $t7, 0xE($t6)
    /* 1F5D8 8001E9D8 01E90019 */  multu      $t7, $t1
    /* 1F5DC 8001E9DC 0000C012 */  mflo       $t8
    /* 1F5E0 8001E9E0 0018CA03 */  sra        $t9, $t8, 8
    /* 1F5E4 8001E9E4 10000014 */  b          .L8001EA38
    /* 1F5E8 8001E9E8 A059000E */   sb        $t9, 0xE($v0)
    /* 1F5EC 8001E9EC 90AE000C */  lbu        $t6, 0xC($a1)
  .L8001E9F0:
    /* 1F5F0 8001E9F0 01CC0019 */  multu      $t6, $t4
    /* 1F5F4 8001E9F4 00007812 */  mflo       $t7
    /* 1F5F8 8001E9F8 000FC203 */  sra        $t8, $t7, 8
    /* 1F5FC 8001E9FC A058000C */  sb         $t8, 0xC($v0)
    /* 1F600 8001EA00 8CF90004 */  lw         $t9, 0x4($a3)
    /* 1F604 8001EA04 03247021 */  addu       $t6, $t9, $a0
    /* 1F608 8001EA08 91CF000D */  lbu        $t7, 0xD($t6)
    /* 1F60C 8001EA0C 01ED0019 */  multu      $t7, $t5
    /* 1F610 8001EA10 0000C012 */  mflo       $t8
    /* 1F614 8001EA14 0018CA03 */  sra        $t9, $t8, 8
    /* 1F618 8001EA18 A059000D */  sb         $t9, 0xD($v0)
    /* 1F61C 8001EA1C 8CEE0004 */  lw         $t6, 0x4($a3)
    /* 1F620 8001EA20 01C47821 */  addu       $t7, $t6, $a0
    /* 1F624 8001EA24 91F8000E */  lbu        $t8, 0xE($t7)
    /* 1F628 8001EA28 03100019 */  multu      $t8, $s0
    /* 1F62C 8001EA2C 0000C812 */  mflo       $t9
    /* 1F630 8001EA30 00197203 */  sra        $t6, $t9, 8
    /* 1F634 8001EA34 A04E000E */  sb         $t6, 0xE($v0)
  .L8001EA38:
    /* 1F638 8001EA38 24840010 */  addiu      $a0, $a0, 0x10
  .L8001EA3C:
    /* 1F63C 8001EA3C 008A082A */  slt        $at, $a0, $t2
    /* 1F640 8001EA40 5420FFCC */  bnel       $at, $zero, .L8001E974
    /* 1F644 8001EA44 8CF80004 */   lw        $t8, 0x4($a3)
    /* 1F648 8001EA48 90E30076 */  lbu        $v1, 0x76($a3)
  .L8001EA4C:
    /* 1F64C 8001EA4C 00031080 */  sll        $v0, $v1, 2
    /* 1F650 8001EA50 00431023 */  subu       $v0, $v0, $v1
    /* 1F654 8001EA54 00021080 */  sll        $v0, $v0, 2
  .L8001EA58:
    /* 1F658 8001EA58 02A2082A */  slt        $at, $s5, $v0
    /* 1F65C 8001EA5C 5420FF99 */  bnel       $at, $zero, .L8001E8C4
    /* 1F660 8001EA60 8CF9003C */   lw        $t9, 0x3C($a3)
  .L8001EA64:
    /* 1F664 8001EA64 8FAF005C */  lw         $t7, 0x5C($sp)
    /* 1F668 8001EA68 26F70001 */  addiu      $s7, $s7, 0x1
    /* 1F66C 8001EA6C 16EFFF8E */  bne        $s7, $t7, .L8001E8A8
    /* 1F670 8001EA70 00000000 */   nop
  .L8001EA74:
    /* 1F674 8001EA74 8FBF002C */  lw         $ra, 0x2C($sp)
    /* 1F678 8001EA78 8FB00008 */  lw         $s0, 0x8($sp)
    /* 1F67C 8001EA7C 8FB1000C */  lw         $s1, 0xC($sp)
    /* 1F680 8001EA80 8FB20010 */  lw         $s2, 0x10($sp)
    /* 1F684 8001EA84 8FB30014 */  lw         $s3, 0x14($sp)
    /* 1F688 8001EA88 8FB40018 */  lw         $s4, 0x18($sp)
    /* 1F68C 8001EA8C 8FB5001C */  lw         $s5, 0x1C($sp)
    /* 1F690 8001EA90 8FB60020 */  lw         $s6, 0x20($sp)
    /* 1F694 8001EA94 8FB70024 */  lw         $s7, 0x24($sp)
    /* 1F698 8001EA98 8FBE0028 */  lw         $fp, 0x28($sp)
    /* 1F69C 8001EA9C 03E00008 */  jr         $ra
    /* 1F6A0 8001EAA0 27BD0068 */   addiu     $sp, $sp, 0x68
endlabel modelTintVertices

/* takes a share of a colour off the ambient light; used by Beacon and WMinroom */
glabel lightDarkenSky
    /* 1F6A4 8001EAA4 AFA40000 */  sw         $a0, 0x0($sp)
    /* 1F6A8 8001EAA8 308E00FF */  andi       $t6, $a0, 0xFF
    /* 1F6AC 8001EAAC AFA50004 */  sw         $a1, 0x4($sp)
    /* 1F6B0 8001EAB0 30AF00FF */  andi       $t7, $a1, 0xFF
    /* 1F6B4 8001EAB4 AFA60008 */  sw         $a2, 0x8($sp)
    /* 1F6B8 8001EAB8 30D800FF */  andi       $t8, $a2, 0xFF
    /* 1F6BC 8001EABC 44876000 */  mtc1       $a3, $f12
    /* 1F6C0 8001EAC0 03003025 */  or         $a2, $t8, $zero
    /* 1F6C4 8001EAC4 01E02825 */  or         $a1, $t7, $zero
    /* 1F6C8 8001EAC8 01C02025 */  or         $a0, $t6, $zero
    /* 1F6CC 8001EACC 44842000 */  mtc1       $a0, $f4
    /* 1F6D0 8001EAD0 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 1F6D4 8001EAD4 04810004 */  bgez       $a0, .L8001EAE8
    /* 1F6D8 8001EAD8 468021A0 */   cvt.s.w   $f6, $f4
    /* 1F6DC 8001EADC 44814000 */  mtc1       $at, $f8
    /* 1F6E0 8001EAE0 00000000 */  nop
    /* 1F6E4 8001EAE4 46083180 */  add.s      $f6, $f6, $f8
  .L8001EAE8:
    /* 1F6E8 8001EAE8 460C3282 */  mul.s      $f10, $f6, $f12
    /* 1F6EC 8001EAEC 44852000 */  mtc1       $a1, $f4
    /* 1F6F0 8001EAF0 3C01800B */  lui        $at, %hi(D_800B1850)
    /* 1F6F4 8001EAF4 46802220 */  cvt.s.w    $f8, $f4
    /* 1F6F8 8001EAF8 46005407 */  neg.s      $f16, $f10
    /* 1F6FC 8001EAFC 4600848D */  trunc.w.s  $f18, $f16
    /* 1F700 8001EB00 44089000 */  mfc1       $t0, $f18
    /* 1F704 8001EB04 04A10005 */  bgez       $a1, .L8001EB1C
    /* 1F708 8001EB08 A4281850 */   sh        $t0, %lo(D_800B1850)($at)
    /* 1F70C 8001EB0C 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 1F710 8001EB10 44813000 */  mtc1       $at, $f6
    /* 1F714 8001EB14 00000000 */  nop
    /* 1F718 8001EB18 46064200 */  add.s      $f8, $f8, $f6
  .L8001EB1C:
    /* 1F71C 8001EB1C 460C4282 */  mul.s      $f10, $f8, $f12
    /* 1F720 8001EB20 44862000 */  mtc1       $a2, $f4
    /* 1F724 8001EB24 3C01800B */  lui        $at, %hi(D_800B1852)
    /* 1F728 8001EB28 468021A0 */  cvt.s.w    $f6, $f4
    /* 1F72C 8001EB2C 46005407 */  neg.s      $f16, $f10
    /* 1F730 8001EB30 4600848D */  trunc.w.s  $f18, $f16
    /* 1F734 8001EB34 440A9000 */  mfc1       $t2, $f18
    /* 1F738 8001EB38 04C10005 */  bgez       $a2, .L8001EB50
    /* 1F73C 8001EB3C A42A1852 */   sh        $t2, %lo(D_800B1852)($at)
    /* 1F740 8001EB40 3C014F80 */  lui        $at, (0x4F800000 >> 16)
    /* 1F744 8001EB44 44814000 */  mtc1       $at, $f8
    /* 1F748 8001EB48 00000000 */  nop
    /* 1F74C 8001EB4C 46083180 */  add.s      $f6, $f6, $f8
  .L8001EB50:
    /* 1F750 8001EB50 460C3282 */  mul.s      $f10, $f6, $f12
    /* 1F754 8001EB54 3C01800B */  lui        $at, %hi(D_800B1854)
    /* 1F758 8001EB58 240D0001 */  addiu      $t5, $zero, 0x1
    /* 1F75C 8001EB5C 46005407 */  neg.s      $f16, $f10
    /* 1F760 8001EB60 4600848D */  trunc.w.s  $f18, $f16
    /* 1F764 8001EB64 440C9000 */  mfc1       $t4, $f18
    /* 1F768 8001EB68 00000000 */  nop
    /* 1F76C 8001EB6C A42C1854 */  sh         $t4, %lo(D_800B1854)($at)
    /* 1F770 8001EB70 3C018009 */  lui        $at, %hi(D_80090CA4)
    /* 1F774 8001EB74 A02D0CA4 */  sb         $t5, %lo(D_80090CA4)($at)
    /* 1F778 8001EB78 03E00008 */  jr         $ra
    /* 1F77C 8001EB7C 00000000 */   nop
endlabel lightDarkenSky

/* Empties the list of lights for a new frame. */
glabel lightClear
    /* 1F780 8001EB80 3C01800B */  lui        $at, %hi(D_800B1845)
    /* 1F784 8001EB84 A0201845 */  sb         $zero, %lo(D_800B1845)($at)
    /* 1F788 8001EB88 3C01800B */  lui        $at, %hi(D_800B1846)
    /* 1F78C 8001EB8C 240E0001 */  addiu      $t6, $zero, 0x1
    /* 1F790 8001EB90 A02E1846 */  sb         $t6, %lo(D_800B1846)($at)
    /* 1F794 8001EB94 3C01800B */  lui        $at, %hi(D_800B1860)
    /* 1F798 8001EB98 3C03800B */  lui        $v1, %hi(D_800B1868)
    /* 1F79C 8001EB9C 3C02800B */  lui        $v0, %hi(D_800B18D8)
    /* 1F7A0 8001EBA0 244218D8 */  addiu      $v0, $v0, %lo(D_800B18D8)
    /* 1F7A4 8001EBA4 24631868 */  addiu      $v1, $v1, %lo(D_800B1868)
    /* 1F7A8 8001EBA8 AC201860 */  sw         $zero, %lo(D_800B1860)($at)
    /* 1F7AC 8001EBAC AC201864 */  sw         $zero, %lo(D_800B1864)($at)
  .L8001EBB0:
    /* 1F7B0 8001EBB0 24630010 */  addiu      $v1, $v1, 0x10
    /* 1F7B4 8001EBB4 AC60FFF4 */  sw         $zero, -0xC($v1)
    /* 1F7B8 8001EBB8 AC60FFF8 */  sw         $zero, -0x8($v1)
    /* 1F7BC 8001EBBC AC60FFFC */  sw         $zero, -0x4($v1)
    /* 1F7C0 8001EBC0 1462FFFB */  bne        $v1, $v0, .L8001EBB0
    /* 1F7C4 8001EBC4 AC60FFF0 */   sw        $zero, -0x10($v1)
    /* 1F7C8 8001EBC8 03E00008 */  jr         $ra
    /* 1F7CC 8001EBCC 00000000 */   nop
endlabel lightClear

/* flag: light comes from a fixed direction overhead; set by Trigger action 6 */
glabel lightSetOverhead
    /* 1F7D0 8001EBD0 3C018009 */  lui        $at, %hi(D_80090CB0)
    /* 1F7D4 8001EBD4 A0240CB0 */  sb         $a0, %lo(D_80090CB0)($at)
    /* 1F7D8 8001EBD8 03E00008 */  jr         $ra
    /* 1F7DC 8001EBDC 00000000 */   nop
endlabel lightSetOverhead

/* flag of lightSetOverhead; shadows and the drawn sun ask for it */
glabel lightIsOverhead
    /* 1F7E0 8001EBE0 3C028009 */  lui        $v0, %hi(D_80090CB0)
    /* 1F7E4 8001EBE4 90420CB0 */  lbu        $v0, %lo(D_80090CB0)($v0)
    /* 1F7E8 8001EBE8 03E00008 */  jr         $ra
    /* 1F7EC 8001EBEC 00000000 */   nop
endlabel lightIsOverhead

/* Sets direction and colours of the sun or moon light; called by newday. */
glabel lightSetSky
    /* 1F7F0 8001EBF0 27BDFFC0 */  addiu      $sp, $sp, -0x40
    /* 1F7F4 8001EBF4 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 1F7F8 8001EBF8 AFA60048 */  sw         $a2, 0x48($sp)
    /* 1F7FC 8001EBFC AFA7004C */  sw         $a3, 0x4C($sp)
    /* 1F800 8001EC00 3C0F8009 */  lui        $t7, %hi(D_80090D30)
    /* 1F804 8001EC04 25EF0D30 */  addiu      $t7, $t7, %lo(D_80090D30)
    /* 1F808 8001EC08 8DE10000 */  lw         $at, 0x0($t7)
    /* 1F80C 8001EC0C 27AE002C */  addiu      $t6, $sp, 0x2C
    /* 1F810 8001EC10 8DF90004 */  lw         $t9, 0x4($t7)
    /* 1F814 8001EC14 ADC10000 */  sw         $at, 0x0($t6)
    /* 1F818 8001EC18 8DE10008 */  lw         $at, 0x8($t7)
    /* 1F81C 8001EC1C 3C188009 */  lui        $t8, %hi(D_80090CA8)
    /* 1F820 8001EC20 ADD90004 */  sw         $t9, 0x4($t6)
    /* 1F824 8001EC24 ADC10008 */  sw         $at, 0x8($t6)
    /* 1F828 8001EC28 8F180CA8 */  lw         $t8, %lo(D_80090CA8)($t8)
    /* 1F82C 8001EC2C 3C0E8009 */  lui        $t6, %hi(D_80090D3C)
    /* 1F830 8001EC30 3C028009 */  lui        $v0, %hi(D_80090CB0)
    /* 1F834 8001EC34 17000113 */  bnez       $t8, .L8001F084
    /* 1F838 8001EC38 3C08800B */   lui       $t0, %hi(D_800B1830)
    /* 1F83C 8001EC3C 85CE0D3C */  lh         $t6, %lo(D_80090D3C)($t6)
    /* 1F840 8001EC40 3C014416 */  lui        $at, (0x44160000 >> 16)
    /* 1F844 8001EC44 44814000 */  mtc1       $at, $f8
    /* 1F848 8001EC48 448E2000 */  mtc1       $t6, $f4
    /* 1F84C 8001EC4C 93AD0053 */  lbu        $t5, 0x53($sp)
    /* 1F850 8001EC50 93B8004F */  lbu        $t8, 0x4F($sp)
    /* 1F854 8001EC54 468021A0 */  cvt.s.w    $f6, $f4
    /* 1F858 8001EC58 3C018009 */  lui        $at, %hi(D_80090D3C)
    /* 1F85C 8001EC5C 3C09800B */  lui        $t1, %hi(D_800B1831)
    /* 1F860 8001EC60 3C0A800B */  lui        $t2, %hi(D_800B1832)
    /* 1F864 8001EC64 254A1832 */  addiu      $t2, $t2, %lo(D_800B1832)
    /* 1F868 8001EC68 25291831 */  addiu      $t1, $t1, %lo(D_800B1831)
    /* 1F86C 8001EC6C 46083280 */  add.s      $f10, $f6, $f8
    /* 1F870 8001EC70 25081830 */  addiu      $t0, $t0, %lo(D_800B1830)
    /* 1F874 8001EC74 00002025 */  or         $a0, $zero, $zero
    /* 1F878 8001EC78 00002825 */  or         $a1, $zero, $zero
    /* 1F87C 8001EC7C 4600540D */  trunc.w.s  $f16, $f10
    /* 1F880 8001EC80 00003025 */  or         $a2, $zero, $zero
    /* 1F884 8001EC84 00003825 */  or         $a3, $zero, $zero
    /* 1F888 8001EC88 44198000 */  mfc1       $t9, $f16
    /* 1F88C 8001EC8C 00000000 */  nop
    /* 1F890 8001EC90 A4390D3C */  sh         $t9, %lo(D_80090D3C)($at)
    /* 1F894 8001EC94 01B8082A */  slt        $at, $t5, $t8
    /* 1F898 8001EC98 50200003 */  beql       $at, $zero, .L8001ECA8
    /* 1F89C 8001EC9C 83AB0057 */   lb        $t3, 0x57($sp)
    /* 1F8A0 8001ECA0 A3AD004F */  sb         $t5, 0x4F($sp)
    /* 1F8A4 8001ECA4 83AB0057 */  lb         $t3, 0x57($sp)
  .L8001ECA8:
    /* 1F8A8 8001ECA8 83AC005B */  lb         $t4, 0x5B($sp)
    /* 1F8AC 8001ECAC 3C038009 */  lui        $v1, %hi(D_80090CB4)
    /* 1F8B0 8001ECB0 24630CB4 */  addiu      $v1, $v1, %lo(D_80090CB4)
    /* 1F8B4 8001ECB4 018B082A */  slt        $at, $t4, $t3
    /* 1F8B8 8001ECB8 1420000A */  bnez       $at, .L8001ECE4
    /* 1F8BC 8001ECBC 2961007F */   slti      $at, $t3, 0x7F
    /* 1F8C0 8001ECC0 50200006 */  beql       $at, $zero, .L8001ECDC
    /* 1F8C4 8001ECC4 258CFFFF */   addiu     $t4, $t4, -0x1
    /* 1F8C8 8001ECC8 256B0001 */  addiu      $t3, $t3, 0x1
    /* 1F8CC 8001ECCC 000B7600 */  sll        $t6, $t3, 24
    /* 1F8D0 8001ECD0 10000004 */  b          .L8001ECE4
    /* 1F8D4 8001ECD4 000E5E03 */   sra       $t3, $t6, 24
    /* 1F8D8 8001ECD8 258CFFFF */  addiu      $t4, $t4, -0x1
  .L8001ECDC:
    /* 1F8DC 8001ECDC 000CCE00 */  sll        $t9, $t4, 24
    /* 1F8E0 8001ECE0 00196603 */  sra        $t4, $t9, 24
  .L8001ECE4:
    /* 1F8E4 8001ECE4 3C0E8009 */  lui        $t6, %hi(D_80090D40)
    /* 1F8E8 8001ECE8 91CE0D40 */  lbu        $t6, %lo(D_80090D40)($t6)
    /* 1F8EC 8001ECEC 90420CB0 */  lbu        $v0, %lo(D_80090CB0)($v0)
    /* 1F8F0 8001ECF0 3C018009 */  lui        $at, %hi(D_80090D40)
    /* 1F8F4 8001ECF4 104E0002 */  beq        $v0, $t6, .L8001ED00
    /* 1F8F8 8001ECF8 00000000 */   nop
    /* 1F8FC 8001ECFC A0220D40 */  sb         $v0, %lo(D_80090D40)($at)
  .L8001ED00:
    /* 1F900 8001ED00 1040002A */  beqz       $v0, .L8001EDAC
    /* 1F904 8001ED04 3C013F80 */   lui       $at, (0x3F800000 >> 16)
    /* 1F908 8001ED08 44811000 */  mtc1       $at, $f2
    /* 1F90C 8001ED0C C4600000 */  lwc1       $f0, 0x0($v1)
    /* 1F910 8001ED10 3C018009 */  lui        $at, %hi(D_8008C958)
    /* 1F914 8001ED14 46001032 */  c.eq.s     $f2, $f0
    /* 1F918 8001ED18 00000000 */  nop
    /* 1F91C 8001ED1C 45010023 */  bc1t       .L8001EDAC
    /* 1F920 8001ED20 00000000 */   nop
    /* 1F924 8001ED24 C432C958 */  lwc1       $f18, %lo(D_8008C958)($at)
    /* 1F928 8001ED28 3C01800A */  lui        $at, %hi(D_800994D4)
    /* 1F92C 8001ED2C C42494D4 */  lwc1       $f4, %lo(D_800994D4)($at)
    /* 1F930 8001ED30 3C018009 */  lui        $at, %hi(D_80090CB4)
    /* 1F934 8001ED34 46049182 */  mul.s      $f6, $f18, $f4
    /* 1F938 8001ED38 46060200 */  add.s      $f8, $f0, $f6
    /* 1F93C 8001ED3C E4280CB4 */  swc1       $f8, %lo(D_80090CB4)($at)
    /* 1F940 8001ED40 C4600000 */  lwc1       $f0, 0x0($v1)
    /* 1F944 8001ED44 4600103C */  c.lt.s     $f2, $f0
    /* 1F948 8001ED48 00000000 */  nop
    /* 1F94C 8001ED4C 45020004 */  bc1fl      .L8001ED60
    /* 1F950 8001ED50 C7AA002C */   lwc1      $f10, 0x2C($sp)
    /* 1F954 8001ED54 E4620000 */  swc1       $f2, 0x0($v1)
    /* 1F958 8001ED58 C4600000 */  lwc1       $f0, 0x0($v1)
    /* 1F95C 8001ED5C C7AA002C */  lwc1       $f10, 0x2C($sp)
  .L8001ED60:
    /* 1F960 8001ED60 C7A60030 */  lwc1       $f6, 0x30($sp)
    /* 1F964 8001ED64 3C01800B */  lui        $at, %hi(D_800B1834)
    /* 1F968 8001ED68 460C5401 */  sub.s      $f16, $f10, $f12
    /* 1F96C 8001ED6C 460E3201 */  sub.s      $f8, $f6, $f14
    /* 1F970 8001ED70 46008482 */  mul.s      $f18, $f16, $f0
    /* 1F974 8001ED74 460C9100 */  add.s      $f4, $f18, $f12
    /* 1F978 8001ED78 C7B20034 */  lwc1       $f18, 0x34($sp)
    /* 1F97C 8001ED7C 46004282 */  mul.s      $f10, $f8, $f0
    /* 1F980 8001ED80 E4241834 */  swc1       $f4, %lo(D_800B1834)($at)
    /* 1F984 8001ED84 C7A40048 */  lwc1       $f4, 0x48($sp)
    /* 1F988 8001ED88 3C01800B */  lui        $at, %hi(D_800B1838)
    /* 1F98C 8001ED8C 46049181 */  sub.s      $f6, $f18, $f4
    /* 1F990 8001ED90 460E5400 */  add.s      $f16, $f10, $f14
    /* 1F994 8001ED94 46003202 */  mul.s      $f8, $f6, $f0
    /* 1F998 8001ED98 E4301838 */  swc1       $f16, %lo(D_800B1838)($at)
    /* 1F99C 8001ED9C 3C01800B */  lui        $at, %hi(D_800B183C)
    /* 1F9A0 8001EDA0 46044280 */  add.s      $f10, $f8, $f4
    /* 1F9A4 8001EDA4 1000003F */  b          .L8001EEA4
    /* 1F9A8 8001EDA8 E42A183C */   swc1      $f10, %lo(D_800B183C)($at)
  .L8001EDAC:
    /* 1F9AC 8001EDAC 3C038009 */  lui        $v1, %hi(D_80090CB4)
    /* 1F9B0 8001EDB0 1440002A */  bnez       $v0, .L8001EE5C
    /* 1F9B4 8001EDB4 24630CB4 */   addiu     $v1, $v1, %lo(D_80090CB4)
    /* 1F9B8 8001EDB8 44801000 */  mtc1       $zero, $f2
    /* 1F9BC 8001EDBC C4600000 */  lwc1       $f0, 0x0($v1)
    /* 1F9C0 8001EDC0 3C018009 */  lui        $at, %hi(D_8008C958)
    /* 1F9C4 8001EDC4 46001032 */  c.eq.s     $f2, $f0
    /* 1F9C8 8001EDC8 00000000 */  nop
    /* 1F9CC 8001EDCC 45010023 */  bc1t       .L8001EE5C
    /* 1F9D0 8001EDD0 00000000 */   nop
    /* 1F9D4 8001EDD4 C430C958 */  lwc1       $f16, %lo(D_8008C958)($at)
    /* 1F9D8 8001EDD8 3C01800A */  lui        $at, %hi(D_800994D8)
    /* 1F9DC 8001EDDC C43294D8 */  lwc1       $f18, %lo(D_800994D8)($at)
    /* 1F9E0 8001EDE0 3C018009 */  lui        $at, %hi(D_80090CB4)
    /* 1F9E4 8001EDE4 46128182 */  mul.s      $f6, $f16, $f18
    /* 1F9E8 8001EDE8 46060201 */  sub.s      $f8, $f0, $f6
    /* 1F9EC 8001EDEC E4280CB4 */  swc1       $f8, %lo(D_80090CB4)($at)
    /* 1F9F0 8001EDF0 C4600000 */  lwc1       $f0, 0x0($v1)
    /* 1F9F4 8001EDF4 4602003C */  c.lt.s     $f0, $f2
    /* 1F9F8 8001EDF8 00000000 */  nop
    /* 1F9FC 8001EDFC 45020004 */  bc1fl      .L8001EE10
    /* 1FA00 8001EE00 C7A4002C */   lwc1      $f4, 0x2C($sp)
    /* 1FA04 8001EE04 E4620000 */  swc1       $f2, 0x0($v1)
    /* 1FA08 8001EE08 C4600000 */  lwc1       $f0, 0x0($v1)
    /* 1FA0C 8001EE0C C7A4002C */  lwc1       $f4, 0x2C($sp)
  .L8001EE10:
    /* 1FA10 8001EE10 C7A60030 */  lwc1       $f6, 0x30($sp)
    /* 1FA14 8001EE14 3C01800B */  lui        $at, %hi(D_800B1834)
    /* 1FA18 8001EE18 460C2281 */  sub.s      $f10, $f4, $f12
    /* 1FA1C 8001EE1C 460E3201 */  sub.s      $f8, $f6, $f14
    /* 1FA20 8001EE20 46005402 */  mul.s      $f16, $f10, $f0
    /* 1FA24 8001EE24 460C8480 */  add.s      $f18, $f16, $f12
    /* 1FA28 8001EE28 C7B00034 */  lwc1       $f16, 0x34($sp)
    /* 1FA2C 8001EE2C 46004102 */  mul.s      $f4, $f8, $f0
    /* 1FA30 8001EE30 E4321834 */  swc1       $f18, %lo(D_800B1834)($at)
    /* 1FA34 8001EE34 C7B20048 */  lwc1       $f18, 0x48($sp)
    /* 1FA38 8001EE38 3C01800B */  lui        $at, %hi(D_800B1838)
    /* 1FA3C 8001EE3C 46128181 */  sub.s      $f6, $f16, $f18
    /* 1FA40 8001EE40 460E2280 */  add.s      $f10, $f4, $f14
    /* 1FA44 8001EE44 46003202 */  mul.s      $f8, $f6, $f0
    /* 1FA48 8001EE48 E42A1838 */  swc1       $f10, %lo(D_800B1838)($at)
    /* 1FA4C 8001EE4C 3C01800B */  lui        $at, %hi(D_800B183C)
    /* 1FA50 8001EE50 46124100 */  add.s      $f4, $f8, $f18
    /* 1FA54 8001EE54 10000013 */  b          .L8001EEA4
    /* 1FA58 8001EE58 E424183C */   swc1      $f4, %lo(D_800B183C)($at)
  .L8001EE5C:
    /* 1FA5C 8001EE5C 1040000B */  beqz       $v0, .L8001EE8C
    /* 1FA60 8001EE60 3C01800B */   lui       $at, %hi(D_800B1834)
    /* 1FA64 8001EE64 C7AA002C */  lwc1       $f10, 0x2C($sp)
    /* 1FA68 8001EE68 C7B00030 */  lwc1       $f16, 0x30($sp)
    /* 1FA6C 8001EE6C 3C01800B */  lui        $at, %hi(D_800B1834)
    /* 1FA70 8001EE70 E42A1834 */  swc1       $f10, %lo(D_800B1834)($at)
    /* 1FA74 8001EE74 3C01800B */  lui        $at, %hi(D_800B1838)
    /* 1FA78 8001EE78 C7A60034 */  lwc1       $f6, 0x34($sp)
    /* 1FA7C 8001EE7C E4301838 */  swc1       $f16, %lo(D_800B1838)($at)
    /* 1FA80 8001EE80 3C01800B */  lui        $at, %hi(D_800B183C)
    /* 1FA84 8001EE84 10000007 */  b          .L8001EEA4
    /* 1FA88 8001EE88 E426183C */   swc1      $f6, %lo(D_800B183C)($at)
  .L8001EE8C:
    /* 1FA8C 8001EE8C E42C1834 */  swc1       $f12, %lo(D_800B1834)($at)
    /* 1FA90 8001EE90 C7A80048 */  lwc1       $f8, 0x48($sp)
    /* 1FA94 8001EE94 3C01800B */  lui        $at, %hi(D_800B1838)
    /* 1FA98 8001EE98 E42E1838 */  swc1       $f14, %lo(D_800B1838)($at)
    /* 1FA9C 8001EE9C 3C01800B */  lui        $at, %hi(D_800B183C)
    /* 1FAA0 8001EEA0 E428183C */  swc1       $f8, %lo(D_800B183C)($at)
  .L8001EEA4:
    /* 1FAA4 8001EEA4 93AF004F */  lbu        $t7, 0x4F($sp)
    /* 1FAA8 8001EEA8 3C01800B */  lui        $at, %hi(D_800B1842)
    /* 1FAAC 8001EEAC 93B80063 */  lbu        $t8, 0x63($sp)
    /* 1FAB0 8001EEB0 A02F1842 */  sb         $t7, %lo(D_800B1842)($at)
    /* 1FAB4 8001EEB4 3C01800B */  lui        $at, %hi(D_800B1843)
    /* 1FAB8 8001EEB8 A02D1843 */  sb         $t5, %lo(D_800B1843)($at)
    /* 1FABC 8001EEBC 3C01800B */  lui        $at, %hi(D_800B1840)
    /* 1FAC0 8001EEC0 A02B1840 */  sb         $t3, %lo(D_800B1840)($at)
    /* 1FAC4 8001EEC4 3C01800B */  lui        $at, %hi(D_800B1841)
    /* 1FAC8 8001EEC8 A02C1841 */  sb         $t4, %lo(D_800B1841)($at)
    /* 1FACC 8001EECC 93AF005F */  lbu        $t7, 0x5F($sp)
    /* 1FAD0 8001EED0 93AE0067 */  lbu        $t6, 0x67($sp)
    /* 1FAD4 8001EED4 3C018009 */  lui        $at, %hi(D_80090C8C)
    /* 1FAD8 8001EED8 A1380000 */  sb         $t8, 0x0($t1)
    /* 1FADC 8001EEDC A10F0000 */  sb         $t7, 0x0($t0)
    /* 1FAE0 8001EEE0 A14E0000 */  sb         $t6, 0x0($t2)
    /* 1FAE4 8001EEE4 A02F0C8C */  sb         $t7, %lo(D_80090C8C)($at)
    /* 1FAE8 8001EEE8 91390000 */  lbu        $t9, 0x0($t1)
    /* 1FAEC 8001EEEC 3C018009 */  lui        $at, %hi(D_80090C90)
    /* 1FAF0 8001EEF0 AFA00010 */  sw         $zero, 0x10($sp)
    /* 1FAF4 8001EEF4 A0390C90 */  sb         $t9, %lo(D_80090C90)($at)
    /* 1FAF8 8001EEF8 91580000 */  lbu        $t8, 0x0($t2)
    /* 1FAFC 8001EEFC 3C018009 */  lui        $at, %hi(D_80090C94)
    /* 1FB00 8001EF00 0C007379 */  jal        lightFadeColour
    /* 1FB04 8001EF04 A0380C94 */   sb        $t8, %lo(D_80090C94)($at)
    /* 1FB08 8001EF08 3C0E8009 */  lui        $t6, %hi(D_80090C98)
    /* 1FB0C 8001EF0C 91CE0C98 */  lbu        $t6, %lo(D_80090C98)($t6)
    /* 1FB10 8001EF10 3C08800B */  lui        $t0, %hi(D_800B1830)
    /* 1FB14 8001EF14 3C09800B */  lui        $t1, %hi(D_800B1831)
    /* 1FB18 8001EF18 3C0A800B */  lui        $t2, %hi(D_800B1832)
    /* 1FB1C 8001EF1C 254A1832 */  addiu      $t2, $t2, %lo(D_800B1832)
    /* 1FB20 8001EF20 25291831 */  addiu      $t1, $t1, %lo(D_800B1831)
    /* 1FB24 8001EF24 11C0000B */  beqz       $t6, .L8001EF54
    /* 1FB28 8001EF28 25081830 */   addiu     $t0, $t0, %lo(D_800B1830)
    /* 1FB2C 8001EF2C 3C0F8009 */  lui        $t7, %hi(D_80090C68)
    /* 1FB30 8001EF30 91EF0C68 */  lbu        $t7, %lo(D_80090C68)($t7)
    /* 1FB34 8001EF34 3C198009 */  lui        $t9, %hi(D_80090C6C)
    /* 1FB38 8001EF38 3C188009 */  lui        $t8, %hi(D_80090C70)
    /* 1FB3C 8001EF3C A10F0000 */  sb         $t7, 0x0($t0)
    /* 1FB40 8001EF40 93390C6C */  lbu        $t9, %lo(D_80090C6C)($t9)
    /* 1FB44 8001EF44 A1390000 */  sb         $t9, 0x0($t1)
    /* 1FB48 8001EF48 93180C70 */  lbu        $t8, %lo(D_80090C70)($t8)
    /* 1FB4C 8001EF4C 10000007 */  b          .L8001EF6C
    /* 1FB50 8001EF50 A1580000 */   sb        $t8, 0x0($t2)
  .L8001EF54:
    /* 1FB54 8001EF54 93AE005F */  lbu        $t6, 0x5F($sp)
    /* 1FB58 8001EF58 93AF0063 */  lbu        $t7, 0x63($sp)
    /* 1FB5C 8001EF5C 93B90067 */  lbu        $t9, 0x67($sp)
    /* 1FB60 8001EF60 A10E0000 */  sb         $t6, 0x0($t0)
    /* 1FB64 8001EF64 A12F0000 */  sb         $t7, 0x0($t1)
    /* 1FB68 8001EF68 A1590000 */  sb         $t9, 0x0($t2)
  .L8001EF6C:
    /* 1FB6C 8001EF6C 3C188009 */  lui        $t8, %hi(D_80090CA4)
    /* 1FB70 8001EF70 93180CA4 */  lbu        $t8, %lo(D_80090CA4)($t8)
    /* 1FB74 8001EF74 3C0F800B */  lui        $t7, %hi(D_800B1850)
    /* 1FB78 8001EF78 5300002A */  beql       $t8, $zero, .L8001F024
    /* 1FB7C 8001EF7C 91040000 */   lbu       $a0, 0x0($t0)
    /* 1FB80 8001EF80 910E0000 */  lbu        $t6, 0x0($t0)
    /* 1FB84 8001EF84 85EF1850 */  lh         $t7, %lo(D_800B1850)($t7)
    /* 1FB88 8001EF88 01CF1021 */  addu       $v0, $t6, $t7
    /* 1FB8C 8001EF8C 3C0F800B */  lui        $t7, %hi(D_800B1852)
    /* 1FB90 8001EF90 85EF1852 */  lh         $t7, %lo(D_800B1852)($t7)
    /* 1FB94 8001EF94 912E0000 */  lbu        $t6, 0x0($t1)
    /* 1FB98 8001EF98 0002CC00 */  sll        $t9, $v0, 16
    /* 1FB9C 8001EF9C 00191403 */  sra        $v0, $t9, 16
    /* 1FBA0 8001EFA0 01CF1821 */  addu       $v1, $t6, $t7
    /* 1FBA4 8001EFA4 3C0F800B */  lui        $t7, %hi(D_800B1854)
    /* 1FBA8 8001EFA8 85EF1854 */  lh         $t7, %lo(D_800B1854)($t7)
    /* 1FBAC 8001EFAC 914E0000 */  lbu        $t6, 0x0($t2)
    /* 1FBB0 8001EFB0 0003CC00 */  sll        $t9, $v1, 16
    /* 1FBB4 8001EFB4 00191C03 */  sra        $v1, $t9, 16
    /* 1FBB8 8001EFB8 01CF2021 */  addu       $a0, $t6, $t7
    /* 1FBBC 8001EFBC 0004CC00 */  sll        $t9, $a0, 16
    /* 1FBC0 8001EFC0 28410100 */  slti       $at, $v0, 0x100
    /* 1FBC4 8001EFC4 14200002 */  bnez       $at, .L8001EFD0
    /* 1FBC8 8001EFC8 00192403 */   sra       $a0, $t9, 16
    /* 1FBCC 8001EFCC 240200FF */  addiu      $v0, $zero, 0xFF
  .L8001EFD0:
    /* 1FBD0 8001EFD0 28610100 */  slti       $at, $v1, 0x100
    /* 1FBD4 8001EFD4 54200003 */  bnel       $at, $zero, .L8001EFE4
    /* 1FBD8 8001EFD8 28810100 */   slti      $at, $a0, 0x100
    /* 1FBDC 8001EFDC 240300FF */  addiu      $v1, $zero, 0xFF
    /* 1FBE0 8001EFE0 28810100 */  slti       $at, $a0, 0x100
  .L8001EFE4:
    /* 1FBE4 8001EFE4 14200002 */  bnez       $at, .L8001EFF0
    /* 1FBE8 8001EFE8 00000000 */   nop
    /* 1FBEC 8001EFEC 240400FF */  addiu      $a0, $zero, 0xFF
  .L8001EFF0:
    /* 1FBF0 8001EFF0 04410002 */  bgez       $v0, .L8001EFFC
    /* 1FBF4 8001EFF4 00000000 */   nop
    /* 1FBF8 8001EFF8 00001025 */  or         $v0, $zero, $zero
  .L8001EFFC:
    /* 1FBFC 8001EFFC 04610002 */  bgez       $v1, .L8001F008
    /* 1FC00 8001F000 00000000 */   nop
    /* 1FC04 8001F004 00001825 */  or         $v1, $zero, $zero
  .L8001F008:
    /* 1FC08 8001F008 04830003 */  bgezl      $a0, .L8001F018
    /* 1FC0C 8001F00C A1020000 */   sb        $v0, 0x0($t0)
    /* 1FC10 8001F010 00002025 */  or         $a0, $zero, $zero
    /* 1FC14 8001F014 A1020000 */  sb         $v0, 0x0($t0)
  .L8001F018:
    /* 1FC18 8001F018 A1230000 */  sb         $v1, 0x0($t1)
    /* 1FC1C 8001F01C A1440000 */  sb         $a0, 0x0($t2)
    /* 1FC20 8001F020 91040000 */  lbu        $a0, 0x0($t0)
  .L8001F024:
    /* 1FC24 8001F024 240200FF */  addiu      $v0, $zero, 0xFF
    /* 1FC28 8001F028 91250000 */  lbu        $a1, 0x0($t1)
    /* 1FC2C 8001F02C 14440005 */  bne        $v0, $a0, .L8001F044
    /* 1FC30 8001F030 91460000 */   lbu       $a2, 0x0($t2)
    /* 1FC34 8001F034 54450004 */  bnel       $v0, $a1, .L8001F048
    /* 1FC38 8001F038 240E0001 */   addiu     $t6, $zero, 0x1
    /* 1FC3C 8001F03C 10460008 */  beq        $v0, $a2, .L8001F060
    /* 1FC40 8001F040 3C01800B */   lui       $at, %hi(D_800B1844)
  .L8001F044:
    /* 1FC44 8001F044 240E0001 */  addiu      $t6, $zero, 0x1
  .L8001F048:
    /* 1FC48 8001F048 3C01800B */  lui        $at, %hi(D_800B1844)
    /* 1FC4C 8001F04C A02E1844 */  sb         $t6, %lo(D_800B1844)($at)
    /* 1FC50 8001F050 0C0074AA */  jal        lightMakeRamp
    /* 1FC54 8001F054 2407FFFF */   addiu     $a3, $zero, -0x1
    /* 1FC58 8001F058 10000002 */  b          .L8001F064
    /* 1FC5C 8001F05C 00000000 */   nop
  .L8001F060:
    /* 1FC60 8001F060 A0201844 */  sb         $zero, %lo(D_800B1844)($at)
  .L8001F064:
    /* 1FC64 8001F064 3C018009 */  lui        $at, %hi(D_80090CA4)
    /* 1FC68 8001F068 A0200CA4 */  sb         $zero, %lo(D_80090CA4)($at)
    /* 1FC6C 8001F06C 3C01800B */  lui        $at, %hi(D_800B1850)
    /* 1FC70 8001F070 A4201850 */  sh         $zero, %lo(D_800B1850)($at)
    /* 1FC74 8001F074 3C01800B */  lui        $at, %hi(D_800B1852)
    /* 1FC78 8001F078 A4201852 */  sh         $zero, %lo(D_800B1852)($at)
    /* 1FC7C 8001F07C 3C01800B */  lui        $at, %hi(D_800B1854)
    /* 1FC80 8001F080 A4201854 */  sh         $zero, %lo(D_800B1854)($at)
  .L8001F084:
    /* 1FC84 8001F084 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 1FC88 8001F088 27BD0040 */  addiu      $sp, $sp, 0x40
    /* 1FC8C 8001F08C 03E00008 */  jr         $ra
    /* 1FC90 8001F090 00000000 */   nop
endlabel lightSetSky

/* Texture coordinates for shiny surfaces: reflects the view direction off each normal. */
glabel modelCalcReflectionUvs
    /* 1FC94 8001F094 27BDFF08 */  addiu      $sp, $sp, -0xF8
    /* 1FC98 8001F098 AFBF006C */  sw         $ra, 0x6C($sp)
    /* 1FC9C 8001F09C AFBE0068 */  sw         $fp, 0x68($sp)
    /* 1FCA0 8001F0A0 AFB70064 */  sw         $s7, 0x64($sp)
    /* 1FCA4 8001F0A4 AFB60060 */  sw         $s6, 0x60($sp)
    /* 1FCA8 8001F0A8 AFB5005C */  sw         $s5, 0x5C($sp)
    /* 1FCAC 8001F0AC AFB40058 */  sw         $s4, 0x58($sp)
    /* 1FCB0 8001F0B0 AFB30054 */  sw         $s3, 0x54($sp)
    /* 1FCB4 8001F0B4 AFB20050 */  sw         $s2, 0x50($sp)
    /* 1FCB8 8001F0B8 AFB1004C */  sw         $s1, 0x4C($sp)
    /* 1FCBC 8001F0BC AFB00048 */  sw         $s0, 0x48($sp)
    /* 1FCC0 8001F0C0 F7BE0040 */  sdc1       $f30, 0x40($sp)
    /* 1FCC4 8001F0C4 F7BC0038 */  sdc1       $f28, 0x38($sp)
    /* 1FCC8 8001F0C8 F7BA0030 */  sdc1       $f26, 0x30($sp)
    /* 1FCCC 8001F0CC F7B80028 */  sdc1       $f24, 0x28($sp)
    /* 1FCD0 8001F0D0 F7B60020 */  sdc1       $f22, 0x20($sp)
    /* 1FCD4 8001F0D4 F7B40018 */  sdc1       $f20, 0x18($sp)
    /* 1FCD8 8001F0D8 AFA400F8 */  sw         $a0, 0xF8($sp)
    /* 1FCDC 8001F0DC 0C010763 */  jal        trackHasReflections
    /* 1FCE0 8001F0E0 00000000 */   nop
    /* 1FCE4 8001F0E4 504000E5 */  beql       $v0, $zero, .L8001F47C
    /* 1FCE8 8001F0E8 8FBF006C */   lw        $ra, 0x6C($sp)
    /* 1FCEC 8001F0EC 0C000DF6 */  jal        camGetActive
    /* 1FCF0 8001F0F0 00000000 */   nop
    /* 1FCF4 8001F0F4 3C018009 */  lui        $at, %hi(D_80092A70)
    /* 1FCF8 8001F0F8 C4262A70 */  lwc1       $f6, %lo(D_80092A70)($at)
    /* 1FCFC 8001F0FC C444000C */  lwc1       $f4, 0xC($v0)
    /* 1FD00 8001F100 8FA300F8 */  lw         $v1, 0xF8($sp)
    /* 1FD04 8001F104 3C018009 */  lui        $at, %hi(D_80092A74)
    /* 1FD08 8001F108 46062201 */  sub.s      $f8, $f4, $f6
    /* 1FD0C 8001F10C 8C640000 */  lw         $a0, 0x0($v1)
    /* 1FD10 8001F110 C4242A74 */  lwc1       $f4, %lo(D_80092A74)($at)
    /* 1FD14 8001F114 240EFFFF */  addiu      $t6, $zero, -0x1
    /* 1FD18 8001F118 E7A800EC */  swc1       $f8, 0xEC($sp)
    /* 1FD1C 8001F11C C44A0010 */  lwc1       $f10, 0x10($v0)
    /* 1FD20 8001F120 3C1E800C */  lui        $fp, %hi(D_800BB198)
    /* 1FD24 8001F124 27DEB198 */  addiu      $fp, $fp, %lo(D_800BB198)
    /* 1FD28 8001F128 E7AA00E8 */  swc1       $f10, 0xE8($sp)
    /* 1FD2C 8001F12C C4520014 */  lwc1       $f18, 0x14($v0)
    /* 1FD30 8001F130 AFAE0098 */  sw         $t6, 0x98($sp)
    /* 1FD34 8001F134 3C014380 */  lui        $at, (0x43800000 >> 16)
    /* 1FD38 8001F138 46049181 */  sub.s      $f6, $f18, $f4
    /* 1FD3C 8001F13C E7A600E4 */  swc1       $f6, 0xE4($sp)
    /* 1FD40 8001F140 946F0034 */  lhu        $t7, 0x34($v1)
    /* 1FD44 8001F144 000FC043 */  sra        $t8, $t7, 1
    /* 1FD48 8001F148 33190001 */  andi       $t9, $t8, 0x1
    /* 1FD4C 8001F14C 00194080 */  sll        $t0, $t9, 2
    /* 1FD50 8001F150 00684821 */  addu       $t1, $v1, $t0
    /* 1FD54 8001F154 8D2A0004 */  lw         $t2, 0x4($t1)
    /* 1FD58 8001F158 AFA000A4 */  sw         $zero, 0xA4($sp)
    /* 1FD5C 8001F15C AFAA008C */  sw         $t2, 0x8C($sp)
    /* 1FD60 8001F160 90850070 */  lbu        $a1, 0x70($a0)
    /* 1FD64 8001F164 58A000C5 */  blezl      $a1, .L8001F47C
    /* 1FD68 8001F168 8FBF006C */   lw        $ra, 0x6C($sp)
    /* 1FD6C 8001F16C 4481F000 */  mtc1       $at, $f30
    /* 1FD70 8001F170 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 1FD74 8001F174 4481E000 */  mtc1       $at, $f28
    /* 1FD78 8001F178 4480D000 */  mtc1       $zero, $f26
    /* 1FD7C 8001F17C AFA0007C */  sw         $zero, 0x7C($sp)
    /* 1FD80 8001F180 C7B800CC */  lwc1       $f24, 0xCC($sp)
    /* 1FD84 8001F184 C7B600D0 */  lwc1       $f22, 0xD0($sp)
    /* 1FD88 8001F188 C7B400D4 */  lwc1       $f20, 0xD4($sp)
    /* 1FD8C 8001F18C 8FB000BC */  lw         $s0, 0xBC($sp)
  .L8001F190:
    /* 1FD90 8001F190 8C8B0008 */  lw         $t3, 0x8($a0)
    /* 1FD94 8001F194 8FAC007C */  lw         $t4, 0x7C($sp)
    /* 1FD98 8001F198 0000B825 */  or         $s7, $zero, $zero
    /* 1FD9C 8001F19C 016C1021 */  addu       $v0, $t3, $t4
    /* 1FDA0 8001F1A0 8C4D000C */  lw         $t5, 0xC($v0)
    /* 1FDA4 8001F1A4 31AE4000 */  andi       $t6, $t5, 0x4000
    /* 1FDA8 8001F1A8 51C000A8 */  beql       $t6, $zero, .L8001F44C
    /* 1FDAC 8001F1AC 8FB800A4 */   lw        $t8, 0xA4($sp)
    /* 1FDB0 8001F1B0 844F0016 */  lh         $t7, 0x16($v0)
    /* 1FDB4 8001F1B4 84520006 */  lh         $s2, 0x6($v0)
    /* 1FDB8 8001F1B8 0000A025 */  or         $s4, $zero, $zero
    /* 1FDBC 8001F1BC AFAF00A8 */  sw         $t7, 0xA8($sp)
    /* 1FDC0 8001F1C0 024F082A */  slt        $at, $s2, $t7
    /* 1FDC4 8001F1C4 80530001 */  lb         $s3, 0x1($v0)
    /* 1FDC8 8001F1C8 1020009F */  beqz       $at, .L8001F448
    /* 1FDCC 8001F1CC 80550004 */   lb        $s5, 0x4($v0)
    /* 1FDD0 8001F1D0 8FB9008C */  lw         $t9, 0x8C($sp)
    /* 1FDD4 8001F1D4 00124100 */  sll        $t0, $s2, 4
    /* 1FDD8 8001F1D8 0012B040 */  sll        $s6, $s2, 1
    /* 1FDDC 8001F1DC AFA400F0 */  sw         $a0, 0xF0($sp)
    /* 1FDE0 8001F1E0 03288821 */  addu       $s1, $t9, $t0
    /* 1FDE4 8001F1E4 02F5082A */  slt        $at, $s7, $s5
  .L8001F1E8:
    /* 1FDE8 8001F1E8 8FA300F8 */  lw         $v1, 0xF8($sp)
    /* 1FDEC 8001F1EC 14200010 */  bnez       $at, .L8001F230
    /* 1FDF0 8001F1F0 8FA400F0 */   lw        $a0, 0xF0($sp)
    /* 1FDF4 8001F1F4 8FA900A4 */  lw         $t1, 0xA4($sp)
    /* 1FDF8 8001F1F8 8C820008 */  lw         $v0, 0x8($a0)
    /* 1FDFC 8001F1FC 8FAF00A8 */  lw         $t7, 0xA8($sp)
    /* 1FE00 8001F200 00095100 */  sll        $t2, $t1, 4
    /* 1FE04 8001F204 004A5821 */  addu       $t3, $v0, $t2
    /* 1FE08 8001F208 01746021 */  addu       $t4, $t3, $s4
    /* 1FE0C 8001F20C 26940001 */  addiu      $s4, $s4, 0x1
    /* 1FE10 8001F210 2A810002 */  slti       $at, $s4, 0x2
    /* 1FE14 8001F214 10200005 */  beqz       $at, .L8001F22C
    /* 1FE18 8001F218 81930001 */   lb        $s3, 0x1($t4)
    /* 1FE1C 8001F21C 8FAD007C */  lw         $t5, 0x7C($sp)
    /* 1FE20 8001F220 004D7021 */  addu       $t6, $v0, $t5
    /* 1FE24 8001F224 10000002 */  b          .L8001F230
    /* 1FE28 8001F228 81D50005 */   lb        $s5, 0x5($t6)
  .L8001F22C:
    /* 1FE2C 8001F22C 01F2A823 */  subu       $s5, $t7, $s2
  .L8001F230:
    /* 1FE30 8001F230 8C980014 */  lw         $t8, 0x14($a0)
    /* 1FE34 8001F234 8C890018 */  lw         $t1, 0x18($a0)
    /* 1FE38 8001F238 8FAD0098 */  lw         $t5, 0x98($sp)
    /* 1FE3C 8001F23C 0316C821 */  addu       $t9, $t8, $s6
    /* 1FE40 8001F240 87280000 */  lh         $t0, 0x0($t9)
    /* 1FE44 8001F244 01091021 */  addu       $v0, $t0, $t1
    /* 1FE48 8001F248 804A0000 */  lb         $t2, 0x0($v0)
    /* 1FE4C 8001F24C 24420002 */  addiu      $v0, $v0, 0x2
    /* 1FE50 8001F250 448A4000 */  mtc1       $t2, $f8
    /* 1FE54 8001F254 00000000 */  nop
    /* 1FE58 8001F258 468042A0 */  cvt.s.w    $f10, $f8
    /* 1FE5C 8001F25C E7AA00D8 */  swc1       $f10, 0xD8($sp)
    /* 1FE60 8001F260 804BFFFF */  lb         $t3, -0x1($v0)
    /* 1FE64 8001F264 448B9000 */  mtc1       $t3, $f18
    /* 1FE68 8001F268 00000000 */  nop
    /* 1FE6C 8001F26C 46809120 */  cvt.s.w    $f4, $f18
    /* 1FE70 8001F270 E7A400DC */  swc1       $f4, 0xDC($sp)
    /* 1FE74 8001F274 804C0000 */  lb         $t4, 0x0($v0)
    /* 1FE78 8001F278 AFA400F0 */  sw         $a0, 0xF0($sp)
    /* 1FE7C 8001F27C 448C3000 */  mtc1       $t4, $f6
    /* 1FE80 8001F280 00000000 */  nop
    /* 1FE84 8001F284 46803220 */  cvt.s.w    $f8, $f6
    /* 1FE88 8001F288 126D0032 */  beq        $s3, $t5, .L8001F354
    /* 1FE8C 8001F28C E7A800E0 */   swc1      $f8, 0xE0($sp)
    /* 1FE90 8001F290 946E0034 */  lhu        $t6, 0x34($v1)
    /* 1FE94 8001F294 00134980 */  sll        $t1, $s3, 6
    /* 1FE98 8001F298 C7AA00EC */  lwc1       $f10, 0xEC($sp)
    /* 1FE9C 8001F29C 31CF0001 */  andi       $t7, $t6, 0x1
    /* 1FEA0 8001F2A0 000FC080 */  sll        $t8, $t7, 2
    /* 1FEA4 8001F2A4 0078C821 */  addu       $t9, $v1, $t8
    /* 1FEA8 8001F2A8 8F30000C */  lw         $s0, 0xC($t9)
    /* 1FEAC 8001F2AC C7A400E8 */  lwc1       $f4, 0xE8($sp)
    /* 1FEB0 8001F2B0 C7A800E4 */  lwc1       $f8, 0xE4($sp)
    /* 1FEB4 8001F2B4 02098021 */  addu       $s0, $s0, $t1
    /* 1FEB8 8001F2B8 C6120030 */  lwc1       $f18, 0x30($s0)
    /* 1FEBC 8001F2BC C6060034 */  lwc1       $f6, 0x34($s0)
    /* 1FEC0 8001F2C0 46125501 */  sub.s      $f20, $f10, $f18
    /* 1FEC4 8001F2C4 C60A0038 */  lwc1       $f10, 0x38($s0)
    /* 1FEC8 8001F2C8 AFA400F0 */  sw         $a0, 0xF0($sp)
    /* 1FECC 8001F2CC 46062581 */  sub.s      $f22, $f4, $f6
    /* 1FED0 8001F2D0 4614A482 */  mul.s      $f18, $f20, $f20
    /* 1FED4 8001F2D4 AFB30098 */  sw         $s3, 0x98($sp)
    /* 1FED8 8001F2D8 460A4601 */  sub.s      $f24, $f8, $f10
    /* 1FEDC 8001F2DC 4616B102 */  mul.s      $f4, $f22, $f22
    /* 1FEE0 8001F2E0 46049180 */  add.s      $f6, $f18, $f4
    /* 1FEE4 8001F2E4 4618C202 */  mul.s      $f8, $f24, $f24
    /* 1FEE8 8001F2E8 0C01F3F4 */  jal        sqrtf
    /* 1FEEC 8001F2EC 46083300 */   add.s     $f12, $f6, $f8
    /* 1FEF0 8001F2F0 461A0032 */  c.eq.s     $f0, $f26
    /* 1FEF4 8001F2F4 00000000 */  nop
    /* 1FEF8 8001F2F8 45030004 */  bc1tl      .L8001F30C
    /* 1FEFC 8001F2FC 4600D086 */   mov.s     $f2, $f26
    /* 1FF00 8001F300 10000002 */  b          .L8001F30C
    /* 1FF04 8001F304 4600E083 */   div.s     $f2, $f28, $f0
    /* 1FF08 8001F308 4600D086 */  mov.s      $f2, $f26
  .L8001F30C:
    /* 1FF0C 8001F30C 4602A502 */  mul.s      $f20, $f20, $f2
    /* 1FF10 8001F310 C7CA0000 */  lwc1       $f10, 0x0($fp)
    /* 1FF14 8001F314 C6120030 */  lwc1       $f18, 0x30($s0)
    /* 1FF18 8001F318 4602B582 */  mul.s      $f22, $f22, $f2
    /* 1FF1C 8001F31C C7C40004 */  lwc1       $f4, 0x4($fp)
    /* 1FF20 8001F320 46125001 */  sub.s      $f0, $f10, $f18
    /* 1FF24 8001F324 C6060034 */  lwc1       $f6, 0x34($s0)
    /* 1FF28 8001F328 4602C602 */  mul.s      $f24, $f24, $f2
    /* 1FF2C 8001F32C C60A0038 */  lwc1       $f10, 0x38($s0)
    /* 1FF30 8001F330 46062381 */  sub.s      $f14, $f4, $f6
    /* 1FF34 8001F334 46000482 */  mul.s      $f18, $f0, $f0
    /* 1FF38 8001F338 C7C80008 */  lwc1       $f8, 0x8($fp)
    /* 1FF3C 8001F33C 460E7102 */  mul.s      $f4, $f14, $f14
    /* 1FF40 8001F340 460A4401 */  sub.s      $f16, $f8, $f10
    /* 1FF44 8001F344 46108202 */  mul.s      $f8, $f16, $f16
    /* 1FF48 8001F348 46049180 */  add.s      $f6, $f18, $f4
    /* 1FF4C 8001F34C 0C01F3F4 */  jal        sqrtf
    /* 1FF50 8001F350 46083300 */   add.s     $f12, $f6, $f8
  .L8001F354:
    /* 1FF54 8001F354 27A500D8 */  addiu      $a1, $sp, 0xD8
    /* 1FF58 8001F358 00A03025 */  or         $a2, $a1, $zero
    /* 1FF5C 8001F35C 0C0053DC */  jal        mtxfTransformDir
    /* 1FF60 8001F360 02002025 */   or        $a0, $s0, $zero
    /* 1FF64 8001F364 C7A000D8 */  lwc1       $f0, 0xD8($sp)
    /* 1FF68 8001F368 C7A200DC */  lwc1       $f2, 0xDC($sp)
    /* 1FF6C 8001F36C C7AE00E0 */  lwc1       $f14, 0xE0($sp)
    /* 1FF70 8001F370 46000282 */  mul.s      $f10, $f0, $f0
    /* 1FF74 8001F374 00000000 */  nop
    /* 1FF78 8001F378 46021482 */  mul.s      $f18, $f2, $f2
    /* 1FF7C 8001F37C 46125100 */  add.s      $f4, $f10, $f18
    /* 1FF80 8001F380 460E7182 */  mul.s      $f6, $f14, $f14
    /* 1FF84 8001F384 0C01F3F4 */  jal        sqrtf
    /* 1FF88 8001F388 46043300 */   add.s     $f12, $f6, $f4
    /* 1FF8C 8001F38C 461A0032 */  c.eq.s     $f0, $f26
    /* 1FF90 8001F390 C7A800D8 */  lwc1       $f8, 0xD8($sp)
    /* 1FF94 8001F394 45030004 */  bc1tl      .L8001F3A8
    /* 1FF98 8001F398 4600D086 */   mov.s     $f2, $f26
    /* 1FF9C 8001F39C 10000002 */  b          .L8001F3A8
    /* 1FFA0 8001F3A0 4600E083 */   div.s     $f2, $f28, $f0
    /* 1FFA4 8001F3A4 4600D086 */  mov.s      $f2, $f26
  .L8001F3A8:
    /* 1FFA8 8001F3A8 46024282 */  mul.s      $f10, $f8, $f2
    /* 1FFAC 8001F3AC C7B200DC */  lwc1       $f18, 0xDC($sp)
    /* 1FFB0 8001F3B0 C7A400E0 */  lwc1       $f4, 0xE0($sp)
    /* 1FFB4 8001F3B4 26520001 */  addiu      $s2, $s2, 0x1
    /* 1FFB8 8001F3B8 46029182 */  mul.s      $f6, $f18, $f2
    /* 1FFBC 8001F3BC 26D60002 */  addiu      $s6, $s6, 0x2
    /* 1FFC0 8001F3C0 26310010 */  addiu      $s1, $s1, 0x10
    /* 1FFC4 8001F3C4 46022202 */  mul.s      $f8, $f4, $f2
    /* 1FFC8 8001F3C8 E7AA00D8 */  swc1       $f10, 0xD8($sp)
    /* 1FFCC 8001F3CC 26F70001 */  addiu      $s7, $s7, 0x1
    /* 1FFD0 8001F3D0 46145482 */  mul.s      $f18, $f10, $f20
    /* 1FFD4 8001F3D4 E7A600DC */  swc1       $f6, 0xDC($sp)
    /* 1FFD8 8001F3D8 46163102 */  mul.s      $f4, $f6, $f22
    /* 1FFDC 8001F3DC E7A800E0 */  swc1       $f8, 0xE0($sp)
    /* 1FFE0 8001F3E0 46049480 */  add.s      $f18, $f18, $f4
    /* 1FFE4 8001F3E4 46184102 */  mul.s      $f4, $f8, $f24
    /* 1FFE8 8001F3E8 46122000 */  add.s      $f0, $f4, $f18
    /* 1FFEC 8001F3EC 46000080 */  add.s      $f2, $f0, $f0
    /* 1FFF0 8001F3F0 46025202 */  mul.s      $f8, $f10, $f2
    /* 1FFF4 8001F3F4 46144301 */  sub.s      $f12, $f8, $f20
    /* 1FFF8 8001F3F8 46023102 */  mul.s      $f4, $f6, $f2
    /* 1FFFC 8001F3FC 461C6480 */  add.s      $f18, $f12, $f28
    /* 20000 8001F400 46162381 */  sub.s      $f14, $f4, $f22
    /* 20004 8001F404 461E9282 */  mul.s      $f10, $f18, $f30
    /* 20008 8001F408 461C7180 */  add.s      $f6, $f14, $f28
    /* 2000C 8001F40C 4600520D */  trunc.w.s  $f8, $f10
    /* 20010 8001F410 461E3102 */  mul.s      $f4, $f6, $f30
    /* 20014 8001F414 440B4000 */  mfc1       $t3, $f8
    /* 20018 8001F418 00000000 */  nop
    /* 2001C 8001F41C A62BFFF8 */  sh         $t3, -0x8($s1)
    /* 20020 8001F420 4600248D */  trunc.w.s  $f18, $f4
    /* 20024 8001F424 440D9000 */  mfc1       $t5, $f18
    /* 20028 8001F428 00000000 */  nop
    /* 2002C 8001F42C A62DFFFA */  sh         $t5, -0x6($s1)
    /* 20030 8001F430 8FAE00A8 */  lw         $t6, 0xA8($sp)
    /* 20034 8001F434 024E082A */  slt        $at, $s2, $t6
    /* 20038 8001F438 5420FF6B */  bnel       $at, $zero, .L8001F1E8
    /* 2003C 8001F43C 02F5082A */   slt       $at, $s7, $s5
    /* 20040 8001F440 8FA400F0 */  lw         $a0, 0xF0($sp)
    /* 20044 8001F444 90850070 */  lbu        $a1, 0x70($a0)
  .L8001F448:
    /* 20048 8001F448 8FB800A4 */  lw         $t8, 0xA4($sp)
  .L8001F44C:
    /* 2004C 8001F44C 8FA8007C */  lw         $t0, 0x7C($sp)
    /* 20050 8001F450 27190001 */  addiu      $t9, $t8, 0x1
    /* 20054 8001F454 0325082A */  slt        $at, $t9, $a1
    /* 20058 8001F458 25090010 */  addiu      $t1, $t0, 0x10
    /* 2005C 8001F45C AFA9007C */  sw         $t1, 0x7C($sp)
    /* 20060 8001F460 1420FF4B */  bnez       $at, .L8001F190
    /* 20064 8001F464 AFB900A4 */   sw        $t9, 0xA4($sp)
    /* 20068 8001F468 E7B800CC */  swc1       $f24, 0xCC($sp)
    /* 2006C 8001F46C E7B600D0 */  swc1       $f22, 0xD0($sp)
    /* 20070 8001F470 E7B400D4 */  swc1       $f20, 0xD4($sp)
    /* 20074 8001F474 AFB000BC */  sw         $s0, 0xBC($sp)
    /* 20078 8001F478 8FBF006C */  lw         $ra, 0x6C($sp)
  .L8001F47C:
    /* 2007C 8001F47C D7B40018 */  ldc1       $f20, 0x18($sp)
    /* 20080 8001F480 D7B60020 */  ldc1       $f22, 0x20($sp)
    /* 20084 8001F484 D7B80028 */  ldc1       $f24, 0x28($sp)
    /* 20088 8001F488 D7BA0030 */  ldc1       $f26, 0x30($sp)
    /* 2008C 8001F48C D7BC0038 */  ldc1       $f28, 0x38($sp)
    /* 20090 8001F490 D7BE0040 */  ldc1       $f30, 0x40($sp)
    /* 20094 8001F494 8FB00048 */  lw         $s0, 0x48($sp)
    /* 20098 8001F498 8FB1004C */  lw         $s1, 0x4C($sp)
    /* 2009C 8001F49C 8FB20050 */  lw         $s2, 0x50($sp)
    /* 200A0 8001F4A0 8FB30054 */  lw         $s3, 0x54($sp)
    /* 200A4 8001F4A4 8FB40058 */  lw         $s4, 0x58($sp)
    /* 200A8 8001F4A8 8FB5005C */  lw         $s5, 0x5C($sp)
    /* 200AC 8001F4AC 8FB60060 */  lw         $s6, 0x60($sp)
    /* 200B0 8001F4B0 8FB70064 */  lw         $s7, 0x64($sp)
    /* 200B4 8001F4B4 8FBE0068 */  lw         $fp, 0x68($sp)
    /* 200B8 8001F4B8 03E00008 */  jr         $ra
    /* 200BC 8001F4BC 27BD00F8 */   addiu     $sp, $sp, 0xF8
endlabel modelCalcReflectionUvs

/* The same for shiny surfaces of a map block, with the normal pointing up. */
glabel blockCalcReflectionUvs
    /* 200C0 8001F4C0 27BDFF48 */  addiu      $sp, $sp, -0xB8
    /* 200C4 8001F4C4 AFB5005C */  sw         $s5, 0x5C($sp)
    /* 200C8 8001F4C8 AFB1004C */  sw         $s1, 0x4C($sp)
    /* 200CC 8001F4CC AFB00048 */  sw         $s0, 0x48($sp)
    /* 200D0 8001F4D0 00A08025 */  or         $s0, $a1, $zero
    /* 200D4 8001F4D4 00C08825 */  or         $s1, $a2, $zero
    /* 200D8 8001F4D8 0080A825 */  or         $s5, $a0, $zero
    /* 200DC 8001F4DC AFBF006C */  sw         $ra, 0x6C($sp)
    /* 200E0 8001F4E0 AFBE0068 */  sw         $fp, 0x68($sp)
    /* 200E4 8001F4E4 AFB70064 */  sw         $s7, 0x64($sp)
    /* 200E8 8001F4E8 AFB60060 */  sw         $s6, 0x60($sp)
    /* 200EC 8001F4EC AFB40058 */  sw         $s4, 0x58($sp)
    /* 200F0 8001F4F0 AFB30054 */  sw         $s3, 0x54($sp)
    /* 200F4 8001F4F4 AFB20050 */  sw         $s2, 0x50($sp)
    /* 200F8 8001F4F8 F7BE0040 */  sdc1       $f30, 0x40($sp)
    /* 200FC 8001F4FC F7BC0038 */  sdc1       $f28, 0x38($sp)
    /* 20100 8001F500 F7BA0030 */  sdc1       $f26, 0x30($sp)
    /* 20104 8001F504 F7B80028 */  sdc1       $f24, 0x28($sp)
    /* 20108 8001F508 F7B60020 */  sdc1       $f22, 0x20($sp)
    /* 2010C 8001F50C F7B40018 */  sdc1       $f20, 0x18($sp)
    /* 20110 8001F510 0C000DF6 */  jal        camGetActive
    /* 20114 8001F514 00000000 */   nop
    /* 20118 8001F518 44905000 */  mtc1       $s0, $f10
    /* 2011C 8001F51C 3C014420 */  lui        $at, (0x44200000 >> 16)
    /* 20120 8001F520 44810000 */  mtc1       $at, $f0
    /* 20124 8001F524 468051A0 */  cvt.s.w    $f6, $f10
    /* 20128 8001F528 3C018009 */  lui        $at, %hi(D_80092A70)
    /* 2012C 8001F52C C4242A70 */  lwc1       $f4, %lo(D_80092A70)($at)
    /* 20130 8001F530 3C018009 */  lui        $at, %hi(D_80092A74)
    /* 20134 8001F534 0000B025 */  or         $s6, $zero, $zero
    /* 20138 8001F538 0000B825 */  or         $s7, $zero, $zero
    /* 2013C 8001F53C 46003202 */  mul.s      $f8, $f6, $f0
    /* 20140 8001F540 C446000C */  lwc1       $f6, 0xC($v0)
    /* 20144 8001F544 3C13800C */  lui        $s3, %hi(D_800BB198)
    /* 20148 8001F548 46044280 */  add.s      $f10, $f8, $f4
    /* 2014C 8001F54C 460A3201 */  sub.s      $f8, $f6, $f10
    /* 20150 8001F550 44913000 */  mtc1       $s1, $f6
    /* 20154 8001F554 00000000 */  nop
    /* 20158 8001F558 468032A0 */  cvt.s.w    $f10, $f6
    /* 2015C 8001F55C E7A8009C */  swc1       $f8, 0x9C($sp)
    /* 20160 8001F560 C4440010 */  lwc1       $f4, 0x10($v0)
    /* 20164 8001F564 E7A40098 */  swc1       $f4, 0x98($sp)
    /* 20168 8001F568 46005202 */  mul.s      $f8, $f10, $f0
    /* 2016C 8001F56C C4242A74 */  lwc1       $f4, %lo(D_80092A74)($at)
    /* 20170 8001F570 C44A0014 */  lwc1       $f10, 0x14($v0)
    /* 20174 8001F574 46044180 */  add.s      $f6, $f8, $f4
    /* 20178 8001F578 46065201 */  sub.s      $f8, $f10, $f6
    /* 2017C 8001F57C E7A80094 */  swc1       $f8, 0x94($sp)
    /* 20180 8001F580 86AA0030 */  lh         $t2, 0x30($s5)
    /* 20184 8001F584 86A40036 */  lh         $a0, 0x36($s5)
    /* 20188 8001F588 314B0001 */  andi       $t3, $t2, 0x1
    /* 2018C 8001F58C 396C0001 */  xori       $t4, $t3, 0x1
    /* 20190 8001F590 000C6880 */  sll        $t5, $t4, 2
    /* 20194 8001F594 02AD7021 */  addu       $t6, $s5, $t5
    /* 20198 8001F598 1880008E */  blez       $a0, .L8001F7D4
    /* 2019C 8001F59C 8DDE0020 */   lw        $fp, 0x20($t6)
    /* 201A0 8001F5A0 44809000 */  mtc1       $zero, $f18
    /* 201A4 8001F5A4 2673B198 */  addiu      $s3, $s3, %lo(D_800BB198)
  .L8001F5A8:
    /* 201A8 8001F5A8 8EAF000C */  lw         $t7, 0xC($s5)
    /* 201AC 8001F5AC 01F71021 */  addu       $v0, $t7, $s7
    /* 201B0 8001F5B0 8C430000 */  lw         $v1, 0x0($v0)
    /* 201B4 8001F5B4 30784000 */  andi       $t8, $v1, 0x4000
    /* 201B8 8001F5B8 13000082 */  beqz       $t8, .L8001F7C4
    /* 201BC 8001F5BC 0003C8C0 */   sll       $t9, $v1, 3
    /* 201C0 8001F5C0 07230081 */  bgezl      $t9, .L8001F7C8
    /* 201C4 8001F5C4 26D60001 */   addiu     $s6, $s6, 0x1
    /* 201C8 8001F5C8 84510004 */  lh         $s1, 0x4($v0)
    /* 201CC 8001F5CC 8454001C */  lh         $s4, 0x1C($v0)
    /* 201D0 8001F5D0 00119100 */  sll        $s2, $s1, 4
    /* 201D4 8001F5D4 0234082A */  slt        $at, $s1, $s4
    /* 201D8 8001F5D8 1020007A */  beqz       $at, .L8001F7C4
    /* 201DC 8001F5DC 03D28021 */   addu      $s0, $fp, $s2
  .L8001F5E0:
    /* 201E0 8001F5E0 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 201E4 8001F5E4 44812000 */  mtc1       $at, $f4
    /* 201E8 8001F5E8 E7B20088 */  swc1       $f18, 0x88($sp)
    /* 201EC 8001F5EC E7B20090 */  swc1       $f18, 0x90($sp)
    /* 201F0 8001F5F0 E7A4008C */  swc1       $f4, 0x8C($sp)
    /* 201F4 8001F5F4 8EA80004 */  lw         $t0, 0x4($s5)
    /* 201F8 8001F5F8 C7A4009C */  lwc1       $f4, 0x9C($sp)
    /* 201FC 8001F5FC 01121021 */  addu       $v0, $t0, $s2
    /* 20200 8001F600 84490000 */  lh         $t1, 0x0($v0)
    /* 20204 8001F604 844A0002 */  lh         $t2, 0x2($v0)
    /* 20208 8001F608 844B0004 */  lh         $t3, 0x4($v0)
    /* 2020C 8001F60C 44895000 */  mtc1       $t1, $f10
    /* 20210 8001F610 448A3000 */  mtc1       $t2, $f6
    /* 20214 8001F614 448B4000 */  mtc1       $t3, $f8
    /* 20218 8001F618 468056A0 */  cvt.s.w    $f26, $f10
    /* 2021C 8001F61C C7AA0098 */  lwc1       $f10, 0x98($sp)
    /* 20220 8001F620 46803720 */  cvt.s.w    $f28, $f6
    /* 20224 8001F624 C7A60094 */  lwc1       $f6, 0x94($sp)
    /* 20228 8001F628 461A2501 */  sub.s      $f20, $f4, $f26
    /* 2022C 8001F62C 468047A0 */  cvt.s.w    $f30, $f8
    /* 20230 8001F630 4614A202 */  mul.s      $f8, $f20, $f20
    /* 20234 8001F634 461C5581 */  sub.s      $f22, $f10, $f28
    /* 20238 8001F638 461E3601 */  sub.s      $f24, $f6, $f30
    /* 2023C 8001F63C 4616B102 */  mul.s      $f4, $f22, $f22
    /* 20240 8001F640 46044280 */  add.s      $f10, $f8, $f4
    /* 20244 8001F644 4618C182 */  mul.s      $f6, $f24, $f24
    /* 20248 8001F648 0C01F3F4 */  jal        sqrtf
    /* 2024C 8001F64C 46065300 */   add.s     $f12, $f10, $f6
    /* 20250 8001F650 44809000 */  mtc1       $zero, $f18
    /* 20254 8001F654 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 20258 8001F658 46120032 */  c.eq.s     $f0, $f18
    /* 2025C 8001F65C 00000000 */  nop
    /* 20260 8001F660 45030005 */  bc1tl      .L8001F678
    /* 20264 8001F664 46009086 */   mov.s     $f2, $f18
    /* 20268 8001F668 44814000 */  mtc1       $at, $f8
    /* 2026C 8001F66C 10000002 */  b          .L8001F678
    /* 20270 8001F670 46004083 */   div.s     $f2, $f8, $f0
    /* 20274 8001F674 46009086 */  mov.s      $f2, $f18
  .L8001F678:
    /* 20278 8001F678 4602A102 */  mul.s      $f4, $f20, $f2
    /* 2027C 8001F67C C6680000 */  lwc1       $f8, 0x0($s3)
    /* 20280 8001F680 4602B282 */  mul.s      $f10, $f22, $f2
    /* 20284 8001F684 461A4001 */  sub.s      $f0, $f8, $f26
    /* 20288 8001F688 4602C182 */  mul.s      $f6, $f24, $f2
    /* 2028C 8001F68C E7A40084 */  swc1       $f4, 0x84($sp)
    /* 20290 8001F690 C6640004 */  lwc1       $f4, 0x4($s3)
    /* 20294 8001F694 E7AA0080 */  swc1       $f10, 0x80($sp)
    /* 20298 8001F698 461C2381 */  sub.s      $f14, $f4, $f28
    /* 2029C 8001F69C C66A0008 */  lwc1       $f10, 0x8($s3)
    /* 202A0 8001F6A0 E7A6007C */  swc1       $f6, 0x7C($sp)
    /* 202A4 8001F6A4 46000182 */  mul.s      $f6, $f0, $f0
    /* 202A8 8001F6A8 461E5401 */  sub.s      $f16, $f10, $f30
    /* 202AC 8001F6AC 460E7202 */  mul.s      $f8, $f14, $f14
    /* 202B0 8001F6B0 46083100 */  add.s      $f4, $f6, $f8
    /* 202B4 8001F6B4 46108282 */  mul.s      $f10, $f16, $f16
    /* 202B8 8001F6B8 0C01F3F4 */  jal        sqrtf
    /* 202BC 8001F6BC 460A2300 */   add.s     $f12, $f4, $f10
    /* 202C0 8001F6C0 C7A00088 */  lwc1       $f0, 0x88($sp)
    /* 202C4 8001F6C4 C7A2008C */  lwc1       $f2, 0x8C($sp)
    /* 202C8 8001F6C8 C7AE0090 */  lwc1       $f14, 0x90($sp)
    /* 202CC 8001F6CC 46000182 */  mul.s      $f6, $f0, $f0
    /* 202D0 8001F6D0 00000000 */  nop
    /* 202D4 8001F6D4 46021202 */  mul.s      $f8, $f2, $f2
    /* 202D8 8001F6D8 46083100 */  add.s      $f4, $f6, $f8
    /* 202DC 8001F6DC 460E7282 */  mul.s      $f10, $f14, $f14
    /* 202E0 8001F6E0 0C01F3F4 */  jal        sqrtf
    /* 202E4 8001F6E4 46045300 */   add.s     $f12, $f10, $f4
    /* 202E8 8001F6E8 44809000 */  mtc1       $zero, $f18
    /* 202EC 8001F6EC 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 202F0 8001F6F0 C7A60088 */  lwc1       $f6, 0x88($sp)
    /* 202F4 8001F6F4 46120032 */  c.eq.s     $f0, $f18
    /* 202F8 8001F6F8 00000000 */  nop
    /* 202FC 8001F6FC 45030006 */  bc1tl      .L8001F718
    /* 20300 8001F700 4481C000 */   mtc1      $at, $f24
    /* 20304 8001F704 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 20308 8001F708 4481C000 */  mtc1       $at, $f24
    /* 2030C 8001F70C 10000003 */  b          .L8001F71C
    /* 20310 8001F710 4600C083 */   div.s     $f2, $f24, $f0
    /* 20314 8001F714 4481C000 */  mtc1       $at, $f24
  .L8001F718:
    /* 20318 8001F718 46009086 */  mov.s      $f2, $f18
  .L8001F71C:
    /* 2031C 8001F71C 46023202 */  mul.s      $f8, $f6, $f2
    /* 20320 8001F720 C7AA008C */  lwc1       $f10, 0x8C($sp)
    /* 20324 8001F724 C7A60090 */  lwc1       $f6, 0x90($sp)
    /* 20328 8001F728 C7B00084 */  lwc1       $f16, 0x84($sp)
    /* 2032C 8001F72C 46025102 */  mul.s      $f4, $f10, $f2
    /* 20330 8001F730 C7B40080 */  lwc1       $f20, 0x80($sp)
    /* 20334 8001F734 3C014480 */  lui        $at, (0x44800000 >> 16)
    /* 20338 8001F738 46023282 */  mul.s      $f10, $f6, $f2
    /* 2033C 8001F73C C7A6007C */  lwc1       $f6, 0x7C($sp)
    /* 20340 8001F740 E7A80088 */  swc1       $f8, 0x88($sp)
    /* 20344 8001F744 4481B000 */  mtc1       $at, $f22
    /* 20348 8001F748 E7A4008C */  swc1       $f4, 0x8C($sp)
    /* 2034C 8001F74C 26310001 */  addiu      $s1, $s1, 0x1
    /* 20350 8001F750 0234082A */  slt        $at, $s1, $s4
    /* 20354 8001F754 E7AA0090 */  swc1       $f10, 0x90($sp)
    /* 20358 8001F758 46065282 */  mul.s      $f10, $f10, $f6
    /* 2035C 8001F75C 26520010 */  addiu      $s2, $s2, 0x10
    /* 20360 8001F760 26100010 */  addiu      $s0, $s0, 0x10
    /* 20364 8001F764 46104182 */  mul.s      $f6, $f8, $f16
    /* 20368 8001F768 E7AA0070 */  swc1       $f10, 0x70($sp)
    /* 2036C 8001F76C 46142282 */  mul.s      $f10, $f4, $f20
    /* 20370 8001F770 460A3180 */  add.s      $f6, $f6, $f10
    /* 20374 8001F774 C7AA0070 */  lwc1       $f10, 0x70($sp)
    /* 20378 8001F778 46065000 */  add.s      $f0, $f10, $f6
    /* 2037C 8001F77C 46000080 */  add.s      $f2, $f0, $f0
    /* 20380 8001F780 46024282 */  mul.s      $f10, $f8, $f2
    /* 20384 8001F784 46105301 */  sub.s      $f12, $f10, $f16
    /* 20388 8001F788 46022182 */  mul.s      $f6, $f4, $f2
    /* 2038C 8001F78C 46186200 */  add.s      $f8, $f12, $f24
    /* 20390 8001F790 46143381 */  sub.s      $f14, $f6, $f20
    /* 20394 8001F794 46164282 */  mul.s      $f10, $f8, $f22
    /* 20398 8001F798 46187180 */  add.s      $f6, $f14, $f24
    /* 2039C 8001F79C 4600510D */  trunc.w.s  $f4, $f10
    /* 203A0 8001F7A0 46163202 */  mul.s      $f8, $f6, $f22
    /* 203A4 8001F7A4 440D2000 */  mfc1       $t5, $f4
    /* 203A8 8001F7A8 00000000 */  nop
    /* 203AC 8001F7AC A60DFFF8 */  sh         $t5, -0x8($s0)
    /* 203B0 8001F7B0 4600428D */  trunc.w.s  $f10, $f8
    /* 203B4 8001F7B4 440F5000 */  mfc1       $t7, $f10
    /* 203B8 8001F7B8 1420FF89 */  bnez       $at, .L8001F5E0
    /* 203BC 8001F7BC A60FFFFA */   sh        $t7, -0x6($s0)
    /* 203C0 8001F7C0 86A40036 */  lh         $a0, 0x36($s5)
  .L8001F7C4:
    /* 203C4 8001F7C4 26D60001 */  addiu      $s6, $s6, 0x1
  .L8001F7C8:
    /* 203C8 8001F7C8 02C4082A */  slt        $at, $s6, $a0
    /* 203CC 8001F7CC 1420FF76 */  bnez       $at, .L8001F5A8
    /* 203D0 8001F7D0 26F70018 */   addiu     $s7, $s7, 0x18
  .L8001F7D4:
    /* 203D4 8001F7D4 8FBF006C */  lw         $ra, 0x6C($sp)
    /* 203D8 8001F7D8 D7B40018 */  ldc1       $f20, 0x18($sp)
    /* 203DC 8001F7DC D7B60020 */  ldc1       $f22, 0x20($sp)
    /* 203E0 8001F7E0 D7B80028 */  ldc1       $f24, 0x28($sp)
    /* 203E4 8001F7E4 D7BA0030 */  ldc1       $f26, 0x30($sp)
    /* 203E8 8001F7E8 D7BC0038 */  ldc1       $f28, 0x38($sp)
    /* 203EC 8001F7EC D7BE0040 */  ldc1       $f30, 0x40($sp)
    /* 203F0 8001F7F0 8FB00048 */  lw         $s0, 0x48($sp)
    /* 203F4 8001F7F4 8FB1004C */  lw         $s1, 0x4C($sp)
    /* 203F8 8001F7F8 8FB20050 */  lw         $s2, 0x50($sp)
    /* 203FC 8001F7FC 8FB30054 */  lw         $s3, 0x54($sp)
    /* 20400 8001F800 8FB40058 */  lw         $s4, 0x58($sp)
    /* 20404 8001F804 8FB5005C */  lw         $s5, 0x5C($sp)
    /* 20408 8001F808 8FB60060 */  lw         $s6, 0x60($sp)
    /* 2040C 8001F80C 8FB70064 */  lw         $s7, 0x64($sp)
    /* 20410 8001F810 8FBE0068 */  lw         $fp, 0x68($sp)
    /* 20414 8001F814 03E00008 */  jr         $ra
    /* 20418 8001F818 27BD00B8 */   addiu     $sp, $sp, 0xB8
endlabel blockCalcReflectionUvs

/* Returns the three bytes of the ambient light colour. */
glabel lightGetAmbient
    /* 2041C 8001F81C 3C0E800B */  lui        $t6, %hi(D_800B1830)
    /* 20420 8001F820 91CE1830 */  lbu        $t6, %lo(D_800B1830)($t6)
    /* 20424 8001F824 3C0F800B */  lui        $t7, %hi(D_800B1831)
    /* 20428 8001F828 3C18800B */  lui        $t8, %hi(D_800B1832)
    /* 2042C 8001F82C A08E0000 */  sb         $t6, 0x0($a0)
    /* 20430 8001F830 91EF1831 */  lbu        $t7, %lo(D_800B1831)($t7)
    /* 20434 8001F834 A0AF0000 */  sb         $t7, 0x0($a1)
    /* 20438 8001F838 93181832 */  lbu        $t8, %lo(D_800B1832)($t8)
    /* 2043C 8001F83C A0D80000 */  sb         $t8, 0x0($a2)
    /* 20440 8001F840 03E00008 */  jr         $ra
    /* 20444 8001F844 00000000 */   nop
endlabel lightGetAmbient

/* Sets the primitive colour to the general light colour. */
glabel lightSetPrimColour
    /* 20448 8001F848 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 2044C 8001F84C AFBF001C */  sw         $ra, 0x1C($sp)
    /* 20450 8001F850 3C05800B */  lui        $a1, %hi(D_800B1830)
    /* 20454 8001F854 3C06800B */  lui        $a2, %hi(D_800B1831)
    /* 20458 8001F858 3C07800B */  lui        $a3, %hi(D_800B1832)
    /* 2045C 8001F85C 240E00FF */  addiu      $t6, $zero, 0xFF
    /* 20460 8001F860 AFAE0010 */  sw         $t6, 0x10($sp)
    /* 20464 8001F864 90E71832 */  lbu        $a3, %lo(D_800B1832)($a3)
    /* 20468 8001F868 90C61831 */  lbu        $a2, %lo(D_800B1831)($a2)
    /* 2046C 8001F86C 0C0104CA */  jal        dlSetPrimColour
    /* 20470 8001F870 90A51830 */   lbu       $a1, %lo(D_800B1830)($a1)
    /* 20474 8001F874 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 20478 8001F878 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 2047C 8001F87C 03E00008 */  jr         $ra
    /* 20480 8001F880 00000000 */   nop
endlabel lightSetPrimColour
    /* 20484 8001F884 00000000 */  nop
    /* 20488 8001F888 00000000 */  nop
    /* 2048C 8001F88C 00000000 */  nop
