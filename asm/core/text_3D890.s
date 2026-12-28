.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Allocates the texture list and loads files 0x25, 0x26 and 0x28 (TEX0.tab, TEXTABLE, TEX1.tab). */
glabel texInit
    /* 3D890 8003CC90 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 3D894 8003CC94 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 3D898 8003CC98 240415E0 */  addiu      $a0, $zero, 0x15E0
    /* 3D89C 8003CC9C 24050006 */  addiu      $a1, $zero, 0x6
    /* 3D8A0 8003CCA0 0C005AAA */  jal        mmAlloc
    /* 3D8A4 8003CCA4 00003025 */   or        $a2, $zero, $zero
    /* 3D8A8 8003CCA8 3C01800B */  lui        $at, %hi(D_800B49A8)
    /* 3D8AC 8003CCAC AC2249A8 */  sw         $v0, %lo(D_800B49A8)($at)
    /* 3D8B0 8003CCB0 3C01800B */  lui        $at, %hi(D_800B49B0)
    /* 3D8B4 8003CCB4 3C04800B */  lui        $a0, %hi(D_800B49A0)
    /* 3D8B8 8003CCB8 AC2049B0 */  sw         $zero, %lo(D_800B49B0)($at)
    /* 3D8BC 8003CCBC 248449A0 */  addiu      $a0, $a0, %lo(D_800B49A0)
    /* 3D8C0 8003CCC0 0C004986 */  jal        queueLoadFile
    /* 3D8C4 8003CCC4 24050028 */   addiu     $a1, $zero, 0x28
    /* 3D8C8 8003CCC8 3C04800B */  lui        $a0, %hi(D_800B49A4)
    /* 3D8CC 8003CCCC 248449A4 */  addiu      $a0, $a0, %lo(D_800B49A4)
    /* 3D8D0 8003CCD0 0C004986 */  jal        queueLoadFile
    /* 3D8D4 8003CCD4 24050025 */   addiu     $a1, $zero, 0x25
    /* 3D8D8 8003CCD8 3C04800B */  lui        $a0, %hi(D_800B49AC)
    /* 3D8DC 8003CCDC 248449AC */  addiu      $a0, $a0, %lo(D_800B49AC)
    /* 3D8E0 8003CCE0 0C004986 */  jal        queueLoadFile
    /* 3D8E4 8003CCE4 24050026 */   addiu     $a1, $zero, 0x26
    /* 3D8E8 8003CCE8 3C07800B */  lui        $a3, %hi(D_800B49A0)
    /* 3D8EC 8003CCEC 3C06800B */  lui        $a2, %hi(D_800B49B8)
    /* 3D8F0 8003CCF0 3C08800B */  lui        $t0, %hi(D_800B49C0)
    /* 3D8F4 8003CCF4 250849C0 */  addiu      $t0, $t0, %lo(D_800B49C0)
    /* 3D8F8 8003CCF8 24C649B8 */  addiu      $a2, $a2, %lo(D_800B49B8)
    /* 3D8FC 8003CCFC 24E749A0 */  addiu      $a3, $a3, %lo(D_800B49A0)
    /* 3D900 8003CD00 2404FFFF */  addiu      $a0, $zero, -0x1
  .L8003CD04:
    /* 3D904 8003CD04 8CE50000 */  lw         $a1, 0x0($a3)
    /* 3D908 8003CD08 24E70004 */  addiu      $a3, $a3, 0x4
    /* 3D90C 8003CD0C 00001825 */  or         $v1, $zero, $zero
    /* 3D910 8003CD10 8CAE0000 */  lw         $t6, 0x0($a1)
    /* 3D914 8003CD14 00A01025 */  or         $v0, $a1, $zero
    /* 3D918 8003CD18 508E0007 */  beql       $a0, $t6, .L8003CD38
    /* 3D91C 8003CD1C 24C60004 */   addiu     $a2, $a2, 0x4
    /* 3D920 8003CD20 8C4F0004 */  lw         $t7, 0x4($v0)
  .L8003CD24:
    /* 3D924 8003CD24 24630001 */  addiu      $v1, $v1, 0x1
    /* 3D928 8003CD28 24420004 */  addiu      $v0, $v0, 0x4
    /* 3D92C 8003CD2C 548FFFFD */  bnel       $a0, $t7, .L8003CD24
    /* 3D930 8003CD30 8C4F0004 */   lw        $t7, 0x4($v0)
    /* 3D934 8003CD34 24C60004 */  addiu      $a2, $a2, 0x4
  .L8003CD38:
    /* 3D938 8003CD38 2478FFFF */  addiu      $t8, $v1, -0x1
    /* 3D93C 8003CD3C 14C8FFF1 */  bne        $a2, $t0, .L8003CD04
    /* 3D940 8003CD40 ACD8FFFC */   sw        $t8, -0x4($a2)
    /* 3D944 8003CD44 24040108 */  addiu      $a0, $zero, 0x108
    /* 3D948 8003CD48 24050006 */  addiu      $a1, $zero, 0x6
    /* 3D94C 8003CD4C 0C005AAA */  jal        mmAlloc
    /* 3D950 8003CD50 00003025 */   or        $a2, $zero, $zero
    /* 3D954 8003CD54 3C01800B */  lui        $at, %hi(D_800B49C0)
    /* 3D958 8003CD58 AC2249C0 */  sw         $v0, %lo(D_800B49C0)($at)
    /* 3D95C 8003CD5C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 3D960 8003CD60 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 3D964 8003CD64 03E00008 */  jr         $ra
    /* 3D968 8003CD68 00000000 */   nop
endlabel texInit

/* memory tag for the textures loaded next */
glabel texSetAllocTag
    /* 3D96C 8003CD6C 3C018009 */  lui        $at, %hi(D_80092A40)
    /* 3D970 8003CD70 AC242A40 */  sw         $a0, %lo(D_80092A40)($at)
    /* 3D974 8003CD74 03E00008 */  jr         $ra
    /* 3D978 8003CD78 00000000 */   nop
endlabel texSetAllocTag

/* loads a texture by number, or returns the one already loaded */
glabel texLoad
    /* 3D97C 8003CD7C 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 3D980 8003CD80 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 3D984 8003CD84 00802825 */  or         $a1, $a0, $zero
    /* 3D988 8003CD88 AFA0001C */  sw         $zero, 0x1C($sp)
    /* 3D98C 8003CD8C 0C0049FC */  jal        queueLoadTexture
    /* 3D990 8003CD90 27A4001C */   addiu     $a0, $sp, 0x1C
    /* 3D994 8003CD94 8FA2001C */  lw         $v0, 0x1C($sp)
    /* 3D998 8003CD98 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 3D99C 8003CD9C 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 3D9A0 8003CDA0 03E00008 */  jr         $ra
    /* 3D9A4 8003CDA4 00000000 */   nop
endlabel texLoad

/* Finds a texture in memory or reads and unpacks it. */
glabel texLoadActual
    /* 3D9A8 8003CDA8 27BDFF88 */  addiu      $sp, $sp, -0x78
    /* 3D9AC 8003CDAC AFBF003C */  sw         $ra, 0x3C($sp)
    /* 3D9B0 8003CDB0 AFBE0038 */  sw         $fp, 0x38($sp)
    /* 3D9B4 8003CDB4 AFB70034 */  sw         $s7, 0x34($sp)
    /* 3D9B8 8003CDB8 AFB60030 */  sw         $s6, 0x30($sp)
    /* 3D9BC 8003CDBC AFB5002C */  sw         $s5, 0x2C($sp)
    /* 3D9C0 8003CDC0 AFB40028 */  sw         $s4, 0x28($sp)
    /* 3D9C4 8003CDC4 AFB30024 */  sw         $s3, 0x24($sp)
    /* 3D9C8 8003CDC8 AFB20020 */  sw         $s2, 0x20($sp)
    /* 3D9CC 8003CDCC AFB1001C */  sw         $s1, 0x1C($sp)
    /* 3D9D0 8003CDD0 AFB00018 */  sw         $s0, 0x18($sp)
    /* 3D9D4 8003CDD4 AFA5007C */  sw         $a1, 0x7C($sp)
    /* 3D9D8 8003CDD8 00803025 */  or         $a2, $a0, $zero
    /* 3D9DC 8003CDDC 3C05800B */  lui        $a1, %hi(D_800B49B0)
    /* 3D9E0 8003CDE0 8CA549B0 */  lw         $a1, %lo(D_800B49B0)($a1)
    /* 3D9E4 8003CDE4 00001025 */  or         $v0, $zero, $zero
    /* 3D9E8 8003CDE8 3C04800B */  lui        $a0, %hi(D_800B49A8)
    /* 3D9EC 8003CDEC 18A00010 */  blez       $a1, .L8003CE30
    /* 3D9F0 8003CDF0 00000000 */   nop
    /* 3D9F4 8003CDF4 8C8449A8 */  lw         $a0, %lo(D_800B49A8)($a0)
    /* 3D9F8 8003CDF8 000278C0 */  sll        $t7, $v0, 3
  .L8003CDFC:
    /* 3D9FC 8003CDFC 008F1821 */  addu       $v1, $a0, $t7
    /* 3DA00 8003CE00 8C780000 */  lw         $t8, 0x0($v1)
    /* 3DA04 8003CE04 24420001 */  addiu      $v0, $v0, 0x1
    /* 3DA08 8003CE08 0045082A */  slt        $at, $v0, $a1
    /* 3DA0C 8003CE0C 14D80006 */  bne        $a2, $t8, .L8003CE28
    /* 3DA10 8003CE10 00000000 */   nop
    /* 3DA14 8003CE14 8C620004 */  lw         $v0, 0x4($v1)
    /* 3DA18 8003CE18 90590005 */  lbu        $t9, 0x5($v0)
    /* 3DA1C 8003CE1C 27280001 */  addiu      $t0, $t9, 0x1
    /* 3DA20 8003CE20 100000BE */  b          .L8003D11C
    /* 3DA24 8003CE24 A0480005 */   sb        $t0, 0x5($v0)
  .L8003CE28:
    /* 3DA28 8003CE28 5420FFF4 */  bnel       $at, $zero, .L8003CDFC
    /* 3DA2C 8003CE2C 000278C0 */   sll       $t7, $v0, 3
  .L8003CE30:
    /* 3DA30 8003CE30 04C10003 */  bgez       $a2, .L8003CE40
    /* 3DA34 8003CE34 AFA60068 */   sw        $a2, 0x68($sp)
    /* 3DA38 8003CE38 10000006 */  b          .L8003CE54
    /* 3DA3C 8003CE3C 00063023 */   negu      $a2, $a2
  .L8003CE40:
    /* 3DA40 8003CE40 3C09800B */  lui        $t1, %hi(D_800B49AC)
    /* 3DA44 8003CE44 8D2949AC */  lw         $t1, %lo(D_800B49AC)($t1)
    /* 3DA48 8003CE48 00065040 */  sll        $t2, $a2, 1
    /* 3DA4C 8003CE4C 012A5821 */  addu       $t3, $t1, $t2
    /* 3DA50 8003CE50 95660000 */  lhu        $a2, 0x0($t3)
  .L8003CE54:
    /* 3DA54 8003CE54 30CCFFFF */  andi       $t4, $a2, 0xFFFF
    /* 3DA58 8003CE58 318D8000 */  andi       $t5, $t4, 0x8000
    /* 3DA5C 8003CE5C 11A00006 */  beqz       $t5, .L8003CE78
    /* 3DA60 8003CE60 01802025 */   or        $a0, $t4, $zero
    /* 3DA64 8003CE64 240E0024 */  addiu      $t6, $zero, 0x24
    /* 3DA68 8003CE68 24020001 */  addiu      $v0, $zero, 0x1
    /* 3DA6C 8003CE6C AFAE0074 */  sw         $t6, 0x74($sp)
    /* 3DA70 8003CE70 10000004 */  b          .L8003CE84
    /* 3DA74 8003CE74 31847FFF */   andi      $a0, $t4, 0x7FFF
  .L8003CE78:
    /* 3DA78 8003CE78 240F0027 */  addiu      $t7, $zero, 0x27
    /* 3DA7C 8003CE7C 00001025 */  or         $v0, $zero, $zero
    /* 3DA80 8003CE80 AFAF0074 */  sw         $t7, 0x74($sp)
  .L8003CE84:
    /* 3DA84 8003CE84 00022880 */  sll        $a1, $v0, 2
    /* 3DA88 8003CE88 3C18800B */  lui        $t8, %hi(D_800B49A0)
    /* 3DA8C 8003CE8C 0305C021 */  addu       $t8, $t8, $a1
    /* 3DA90 8003CE90 8F1849A0 */  lw         $t8, %lo(D_800B49A0)($t8)
    /* 3DA94 8003CE94 0004C880 */  sll        $t9, $a0, 2
    /* 3DA98 8003CE98 3C0600FF */  lui        $a2, (0xFFFFFF >> 16)
    /* 3DA9C 8003CE9C 03191021 */  addu       $v0, $t8, $t9
    /* 3DAA0 8003CEA0 8C430000 */  lw         $v1, 0x0($v0)
    /* 3DAA4 8003CEA4 8C490004 */  lw         $t1, 0x4($v0)
    /* 3DAA8 8003CEA8 34C6FFFF */  ori        $a2, $a2, (0xFFFFFF & 0xFFFF)
    /* 3DAAC 8003CEAC 0003F603 */  sra        $fp, $v1, 24
    /* 3DAB0 8003CEB0 33C800FF */  andi       $t0, $fp, 0xFF
    /* 3DAB4 8003CEB4 29010002 */  slti       $at, $t0, 0x2
    /* 3DAB8 8003CEB8 00668024 */  and        $s0, $v1, $a2
    /* 3DABC 8003CEBC 01265024 */  and        $t2, $t1, $a2
    /* 3DAC0 8003CEC0 0100F025 */  or         $fp, $t0, $zero
    /* 3DAC4 8003CEC4 1420000C */  bnez       $at, .L8003CEF8
    /* 3DAC8 8003CEC8 0150A823 */   subu      $s5, $t2, $s0
    /* 3DACC 8003CECC 25070001 */  addiu      $a3, $t0, 0x1
    /* 3DAD0 8003CED0 000758C0 */  sll        $t3, $a3, 3
    /* 3DAD4 8003CED4 3C05800B */  lui        $a1, %hi(D_800B49C0)
    /* 3DAD8 8003CED8 8CA549C0 */  lw         $a1, %lo(D_800B49C0)($a1)
    /* 3DADC 8003CEDC 01603825 */  or         $a3, $t3, $zero
    /* 3DAE0 8003CEE0 8FA40074 */  lw         $a0, 0x74($sp)
    /* 3DAE4 8003CEE4 02003025 */  or         $a2, $s0, $zero
    /* 3DAE8 8003CEE8 0C00DC91 */  jal        romReadFilePart
    /* 3DAEC 8003CEEC AFB00058 */   sw        $s0, 0x58($sp)
    /* 3DAF0 8003CEF0 10000010 */  b          .L8003CF34
    /* 3DAF4 8003CEF4 AFA00044 */   sw        $zero, 0x44($sp)
  .L8003CEF8:
    /* 3DAF8 8003CEF8 3C0C800B */  lui        $t4, %hi(D_800B49C0)
    /* 3DAFC 8003CEFC 8D8C49C0 */  lw         $t4, %lo(D_800B49C0)($t4)
    /* 3DB00 8003CF00 02002825 */  or         $a1, $s0, $zero
    /* 3DB04 8003CF04 24060001 */  addiu      $a2, $zero, 0x1
    /* 3DB08 8003CF08 AD800000 */  sw         $zero, 0x0($t4)
    /* 3DB0C 8003CF0C AFB00058 */  sw         $s0, 0x58($sp)
    /* 3DB10 8003CF10 0C00E913 */  jal        rzipReadFileSize
    /* 3DB14 8003CF14 8FA40074 */   lw        $a0, 0x74($sp)
    /* 3DB18 8003CF18 3C0D800B */  lui        $t5, %hi(D_800B49C0)
    /* 3DB1C 8003CF1C 8DAD49C0 */  lw         $t5, %lo(D_800B49C0)($t5)
    /* 3DB20 8003CF20 3C0E800B */  lui        $t6, %hi(D_800B49C0)
    /* 3DB24 8003CF24 ADA20004 */  sw         $v0, 0x4($t5)
    /* 3DB28 8003CF28 8DCE49C0 */  lw         $t6, %lo(D_800B49C0)($t6)
    /* 3DB2C 8003CF2C ADD50008 */  sw         $s5, 0x8($t6)
    /* 3DB30 8003CF30 AFA00044 */  sw         $zero, 0x44($sp)
  .L8003CF34:
    /* 3DB34 8003CF34 AFA00040 */  sw         $zero, 0x40($sp)
    /* 3DB38 8003CF38 1BC00051 */  blez       $fp, .L8003D080
    /* 3DB3C 8003CF3C 00008825 */   or        $s1, $zero, $zero
  .L8003CF40:
    /* 3DB40 8003CF40 3C02800B */  lui        $v0, %hi(D_800B49C0)
    /* 3DB44 8003CF44 8C4249C0 */  lw         $v0, %lo(D_800B49C0)($v0)
    /* 3DB48 8003CF48 02209025 */  or         $s2, $s1, $zero
    /* 3DB4C 8003CF4C 001278C0 */  sll        $t7, $s2, 3
    /* 3DB50 8003CF50 26360001 */  addiu      $s6, $s1, 0x1
    /* 3DB54 8003CF54 004F1821 */  addu       $v1, $v0, $t7
    /* 3DB58 8003CF58 8C740004 */  lw         $s4, 0x4($v1)
    /* 3DB5C 8003CF5C 0016C8C0 */  sll        $t9, $s6, 3
    /* 3DB60 8003CF60 00594021 */  addu       $t0, $v0, $t9
    /* 3DB64 8003CF64 8D090000 */  lw         $t1, 0x0($t0)
    /* 3DB68 8003CF68 8C6A0000 */  lw         $t2, 0x0($v1)
    /* 3DB6C 8003CF6C 3C058009 */  lui        $a1, %hi(D_80092A40)
    /* 3DB70 8003CF70 269700E4 */  addiu      $s7, $s4, 0xE4
    /* 3DB74 8003CF74 01E09025 */  or         $s2, $t7, $zero
    /* 3DB78 8003CF78 02E02025 */  or         $a0, $s7, $zero
    /* 3DB7C 8003CF7C 8CA52A40 */  lw         $a1, %lo(D_80092A40)($a1)
    /* 3DB80 8003CF80 00003025 */  or         $a2, $zero, $zero
    /* 3DB84 8003CF84 0C005AAA */  jal        mmAlloc
    /* 3DB88 8003CF88 012AA823 */   subu      $s5, $t1, $t2
    /* 3DB8C 8003CF8C 1440000A */  bnez       $v0, .L8003CFB8
    /* 3DB90 8003CF90 00408025 */   or        $s0, $v0, $zero
    /* 3DB94 8003CF94 24010001 */  addiu      $at, $zero, 0x1
    /* 3DB98 8003CF98 16C10003 */  bne        $s6, $at, .L8003CFA8
    /* 3DB9C 8003CF9C 001E5A00 */   sll       $t3, $fp, 8
    /* 3DBA0 8003CFA0 1000005E */  b          .L8003D11C
    /* 3DBA4 8003CFA4 00001025 */   or        $v0, $zero, $zero
  .L8003CFA8:
    /* 3DBA8 8003CFA8 8FAC0044 */  lw         $t4, 0x44($sp)
    /* 3DBAC 8003CFAC 27D60001 */  addiu      $s6, $fp, 0x1
    /* 3DBB0 8003CFB0 10000030 */  b          .L8003D074
    /* 3DBB4 8003CFB4 A58B000C */   sh        $t3, 0xC($t4)
  .L8003CFB8:
    /* 3DBB8 8003CFB8 02146821 */  addu       $t5, $s0, $s4
    /* 3DBBC 8003CFBC 01B51023 */  subu       $v0, $t5, $s5
    /* 3DBC0 8003CFC0 244200E4 */  addiu      $v0, $v0, 0xE4
    /* 3DBC4 8003CFC4 3C0F800B */  lui        $t7, %hi(D_800B49C0)
    /* 3DBC8 8003CFC8 8DEF49C0 */  lw         $t7, %lo(D_800B49C0)($t7)
    /* 3DBCC 8003CFCC 8FA80058 */  lw         $t0, 0x58($sp)
    /* 3DBD0 8003CFD0 8FA40074 */  lw         $a0, 0x74($sp)
    /* 3DBD4 8003CFD4 01F2C021 */  addu       $t8, $t7, $s2
    /* 3DBD8 8003CFD8 8F190000 */  lw         $t9, 0x0($t8)
    /* 3DBDC 8003CFDC 04410004 */  bgez       $v0, .L8003CFF0
    /* 3DBE0 8003CFE0 304E000F */   andi      $t6, $v0, 0xF
    /* 3DBE4 8003CFE4 11C00002 */  beqz       $t6, .L8003CFF0
    /* 3DBE8 8003CFE8 00000000 */   nop
    /* 3DBEC 8003CFEC 25CEFFF0 */  addiu      $t6, $t6, -0x10
  .L8003CFF0:
    /* 3DBF0 8003CFF0 004E9823 */  subu       $s3, $v0, $t6
    /* 3DBF4 8003CFF4 02602825 */  or         $a1, $s3, $zero
    /* 3DBF8 8003CFF8 02A03825 */  or         $a3, $s5, $zero
    /* 3DBFC 8003CFFC 0C00DC91 */  jal        romReadFilePart
    /* 3DC00 8003D000 03283021 */   addu      $a2, $t9, $t0
    /* 3DC04 8003D004 02602025 */  or         $a0, $s3, $zero
    /* 3DC08 8003D008 02002825 */  or         $a1, $s0, $zero
    /* 3DC0C 8003D00C 0C00E92D */  jal        rzipUncompress
    /* 3DC10 8003D010 02803025 */   or        $a2, $s4, $zero
    /* 3DC14 8003D014 AE000014 */  sw         $zero, 0x14($s0)
    /* 3DC18 8003D018 8FA90040 */  lw         $t1, 0x40($sp)
    /* 3DC1C 8003D01C 240B0001 */  addiu      $t3, $zero, 0x1
    /* 3DC20 8003D020 00176082 */  srl        $t4, $s7, 2
    /* 3DC24 8003D024 11200002 */  beqz       $t1, .L8003D030
    /* 3DC28 8003D028 02142021 */   addu      $a0, $s0, $s4
    /* 3DC2C 8003D02C AD300014 */  sw         $s0, 0x14($t1)
  .L8003D030:
    /* 3DC30 8003D030 16200005 */  bnez       $s1, .L8003D048
    /* 3DC34 8003D034 AFB00040 */   sw        $s0, 0x40($sp)
    /* 3DC38 8003D038 AFB00044 */  sw         $s0, 0x44($sp)
    /* 3DC3C 8003D03C 001E5200 */  sll        $t2, $fp, 8
    /* 3DC40 8003D040 10000002 */  b          .L8003D04C
    /* 3DC44 8003D044 A60A000C */   sh        $t2, 0xC($s0)
  .L8003D048:
    /* 3DC48 8003D048 A60B000C */  sh         $t3, 0xC($s0)
  .L8003D04C:
    /* 3DC4C 8003D04C 0C005E69 */  jal        mmAlign16
    /* 3DC50 8003D050 A60C0010 */   sh        $t4, 0x10($s0)
    /* 3DC54 8003D054 02002025 */  or         $a0, $s0, $zero
    /* 3DC58 8003D058 0C00F453 */  jal        texBuildDisplayList
    /* 3DC5C 8003D05C 00402825 */   or        $a1, $v0, $zero
    /* 3DC60 8003D060 00502823 */  subu       $a1, $v0, $s0
    /* 3DC64 8003D064 24A50008 */  addiu      $a1, $a1, 0x8
    /* 3DC68 8003D068 02002025 */  or         $a0, $s0, $zero
    /* 3DC6C 8003D06C 0C005AED */  jal        mmRealloc
    /* 3DC70 8003D070 00003025 */   or        $a2, $zero, $zero
  .L8003D074:
    /* 3DC74 8003D074 02DE082A */  slt        $at, $s6, $fp
    /* 3DC78 8003D078 1420FFB1 */  bnez       $at, .L8003CF40
    /* 3DC7C 8003D07C 02C08825 */   or        $s1, $s6, $zero
  .L8003D080:
    /* 3DC80 8003D080 3C07800B */  lui        $a3, %hi(D_800B49B0)
    /* 3DC84 8003D084 24E749B0 */  addiu      $a3, $a3, %lo(D_800B49B0)
    /* 3DC88 8003D088 8CE50000 */  lw         $a1, 0x0($a3)
    /* 3DC8C 8003D08C 00001025 */  or         $v0, $zero, $zero
    /* 3DC90 8003D090 3C04800B */  lui        $a0, %hi(D_800B49A8)
    /* 3DC94 8003D094 18A0000C */  blez       $a1, .L8003D0C8
    /* 3DC98 8003D098 3C0B800B */   lui       $t3, %hi(D_800B49A8)
    /* 3DC9C 8003D09C 8C8449A8 */  lw         $a0, %lo(D_800B49A8)($a0)
    /* 3DCA0 8003D0A0 2403FFFF */  addiu      $v1, $zero, -0x1
    /* 3DCA4 8003D0A4 000270C0 */  sll        $t6, $v0, 3
  .L8003D0A8:
    /* 3DCA8 8003D0A8 008E7821 */  addu       $t7, $a0, $t6
    /* 3DCAC 8003D0AC 8DF80000 */  lw         $t8, 0x0($t7)
    /* 3DCB0 8003D0B0 10780005 */  beq        $v1, $t8, .L8003D0C8
    /* 3DCB4 8003D0B4 00000000 */   nop
    /* 3DCB8 8003D0B8 24420001 */  addiu      $v0, $v0, 0x1
    /* 3DCBC 8003D0BC 0045082A */  slt        $at, $v0, $a1
    /* 3DCC0 8003D0C0 5420FFF9 */  bnel       $at, $zero, .L8003D0A8
    /* 3DCC4 8003D0C4 000270C0 */   sll       $t6, $v0, 3
  .L8003D0C8:
    /* 3DCC8 8003D0C8 3C04800B */  lui        $a0, %hi(D_800B49A8)
    /* 3DCCC 8003D0CC 8C8449A8 */  lw         $a0, %lo(D_800B49A8)($a0)
    /* 3DCD0 8003D0D0 14450003 */  bne        $v0, $a1, .L8003D0E0
    /* 3DCD4 8003D0D4 00023040 */   sll       $a2, $v0, 1
    /* 3DCD8 8003D0D8 24B90001 */  addiu      $t9, $a1, 0x1
    /* 3DCDC 8003D0DC ACF90000 */  sw         $t9, 0x0($a3)
  .L8003D0E0:
    /* 3DCE0 8003D0E0 8FA80068 */  lw         $t0, 0x68($sp)
    /* 3DCE4 8003D0E4 00061880 */  sll        $v1, $a2, 2
    /* 3DCE8 8003D0E8 00834821 */  addu       $t1, $a0, $v1
    /* 3DCEC 8003D0EC AD280000 */  sw         $t0, 0x0($t1)
    /* 3DCF0 8003D0F0 8D6B49A8 */  lw         $t3, %lo(D_800B49A8)($t3)
    /* 3DCF4 8003D0F4 8FAA0044 */  lw         $t2, 0x44($sp)
    /* 3DCF8 8003D0F8 01636021 */  addu       $t4, $t3, $v1
    /* 3DCFC 8003D0FC AD8A0004 */  sw         $t2, 0x4($t4)
    /* 3DD00 8003D100 8CED0000 */  lw         $t5, 0x0($a3)
    /* 3DD04 8003D104 8FA20044 */  lw         $v0, 0x44($sp)
    /* 3DD08 8003D108 29A102BD */  slti       $at, $t5, 0x2BD
    /* 3DD0C 8003D10C 14200003 */  bnez       $at, .L8003D11C
    /* 3DD10 8003D110 00000000 */   nop
    /* 3DD14 8003D114 10000001 */  b          .L8003D11C
    /* 3DD18 8003D118 00001025 */   or        $v0, $zero, $zero
  .L8003D11C:
    /* 3DD1C 8003D11C 8FBF003C */  lw         $ra, 0x3C($sp)
    /* 3DD20 8003D120 8FB00018 */  lw         $s0, 0x18($sp)
    /* 3DD24 8003D124 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 3DD28 8003D128 8FB20020 */  lw         $s2, 0x20($sp)
    /* 3DD2C 8003D12C 8FB30024 */  lw         $s3, 0x24($sp)
    /* 3DD30 8003D130 8FB40028 */  lw         $s4, 0x28($sp)
    /* 3DD34 8003D134 8FB5002C */  lw         $s5, 0x2C($sp)
    /* 3DD38 8003D138 8FB60030 */  lw         $s6, 0x30($sp)
    /* 3DD3C 8003D13C 8FB70034 */  lw         $s7, 0x34($sp)
    /* 3DD40 8003D140 8FBE0038 */  lw         $fp, 0x38($sp)
    /* 3DD44 8003D144 03E00008 */  jr         $ra
    /* 3DD48 8003D148 27BD0078 */   addiu     $sp, $sp, 0x78
endlabel texLoadActual

/* Writes the load commands of a texture and of its half-size copy or detail. */
glabel texBuildDisplayList
    /* 3DD4C 8003D14C 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 3DD50 8003D150 AFB00020 */  sw         $s0, 0x20($sp)
    /* 3DD54 8003D154 00808025 */  or         $s0, $a0, $zero
    /* 3DD58 8003D158 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 3DD5C 8003D15C AFA50034 */  sw         $a1, 0x34($sp)
    /* 3DD60 8003D160 860E0006 */  lh         $t6, 0x6($s0)
    /* 3DD64 8003D164 AE050008 */  sw         $a1, 0x8($s0)
    /* 3DD68 8003D168 27A40034 */  addiu      $a0, $sp, 0x34
    /* 3DD6C 8003D16C 31CF8000 */  andi       $t7, $t6, 0x8000
    /* 3DD70 8003D170 11E00004 */  beqz       $t7, .L8003D184
    /* 3DD74 8003D174 02002825 */   or        $a1, $s0, $zero
    /* 3DD78 8003D178 24060001 */  addiu      $a2, $zero, 0x1
    /* 3DD7C 8003D17C 10000003 */  b          .L8003D18C
    /* 3DD80 8003D180 24070100 */   addiu     $a3, $zero, 0x100
  .L8003D184:
    /* 3DD84 8003D184 00003025 */  or         $a2, $zero, $zero
    /* 3DD88 8003D188 00003825 */  or         $a3, $zero, $zero
  .L8003D18C:
    /* 3DD8C 8003D18C 0C00F495 */  jal        texWriteLoadCommands
    /* 3DD90 8003D190 AFA00010 */   sw        $zero, 0x10($sp)
    /* 3DD94 8003D194 8FB80034 */  lw         $t8, 0x34($sp)
    /* 3DD98 8003D198 8E190008 */  lw         $t9, 0x8($s0)
    /* 3DD9C 8003D19C 86020006 */  lh         $v0, 0x6($s0)
    /* 3DDA0 8003D1A0 27A40034 */  addiu      $a0, $sp, 0x34
    /* 3DDA4 8003D1A4 03194023 */  subu       $t0, $t8, $t9
    /* 3DDA8 8003D1A8 000848C3 */  sra        $t1, $t0, 3
    /* 3DDAC 8003D1AC 304AC000 */  andi       $t2, $v0, 0xC000
    /* 3DDB0 8003D1B0 15400022 */  bnez       $t2, .L8003D23C
    /* 3DDB4 8003D1B4 A6090012 */   sh        $t1, 0x12($s0)
    /* 3DDB8 8003D1B8 304B0040 */  andi       $t3, $v0, 0x40
    /* 3DDBC 8003D1BC 51600020 */  beql       $t3, $zero, .L8003D240
    /* 3DDC0 8003D1C0 8FA20034 */   lw        $v0, 0x34($sp)
    /* 3DDC4 8003D1C4 92020002 */  lbu        $v0, 0x2($s0)
    /* 3DDC8 8003D1C8 02002825 */  or         $a1, $s0, $zero
    /* 3DDCC 8003D1CC 24010007 */  addiu      $at, $zero, 0x7
    /* 3DDD0 8003D1D0 304C000F */  andi       $t4, $v0, 0xF
    /* 3DDD4 8003D1D4 1580000B */  bnez       $t4, .L8003D204
    /* 3DDD8 8003D1D8 01801025 */   or        $v0, $t4, $zero
    /* 3DDDC 8003D1DC 860D0018 */  lh         $t5, 0x18($s0)
    /* 3DDE0 8003D1E0 240E1000 */  addiu      $t6, $zero, 0x1000
    /* 3DDE4 8003D1E4 AFA00010 */  sw         $zero, 0x10($sp)
    /* 3DDE8 8003D1E8 01CD3823 */  subu       $a3, $t6, $t5
    /* 3DDEC 8003D1EC 000778C3 */  sra        $t7, $a3, 3
    /* 3DDF0 8003D1F0 01E03825 */  or         $a3, $t7, $zero
    /* 3DDF4 8003D1F4 0C00F495 */  jal        texWriteLoadCommands
    /* 3DDF8 8003D1F8 24060001 */   addiu     $a2, $zero, 0x1
    /* 3DDFC 8003D1FC 10000010 */  b          .L8003D240
    /* 3DE00 8003D200 8FA20034 */   lw        $v0, 0x34($sp)
  .L8003D204:
    /* 3DE04 8003D204 14410009 */  bne        $v0, $at, .L8003D22C
    /* 3DE08 8003D208 02002825 */   or        $a1, $s0, $zero
    /* 3DE0C 8003D20C 24180001 */  addiu      $t8, $zero, 0x1
    /* 3DE10 8003D210 AFB80010 */  sw         $t8, 0x10($sp)
    /* 3DE14 8003D214 02002825 */  or         $a1, $s0, $zero
    /* 3DE18 8003D218 24060001 */  addiu      $a2, $zero, 0x1
    /* 3DE1C 8003D21C 0C00F495 */  jal        texWriteLoadCommands
    /* 3DE20 8003D220 24070080 */   addiu     $a3, $zero, 0x80
    /* 3DE24 8003D224 10000006 */  b          .L8003D240
    /* 3DE28 8003D228 8FA20034 */   lw        $v0, 0x34($sp)
  .L8003D22C:
    /* 3DE2C 8003D22C 24060001 */  addiu      $a2, $zero, 0x1
    /* 3DE30 8003D230 24070100 */  addiu      $a3, $zero, 0x100
    /* 3DE34 8003D234 0C00F495 */  jal        texWriteLoadCommands
    /* 3DE38 8003D238 AFA00010 */   sw        $zero, 0x10($sp)
  .L8003D23C:
    /* 3DE3C 8003D23C 8FA20034 */  lw         $v0, 0x34($sp)
  .L8003D240:
    /* 3DE40 8003D240 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 3DE44 8003D244 8FB00020 */  lw         $s0, 0x20($sp)
    /* 3DE48 8003D248 27BD0038 */  addiu      $sp, $sp, 0x38
    /* 3DE4C 8003D24C 03E00008 */  jr         $ra
    /* 3DE50 8003D250 00000000 */   nop
endlabel texBuildDisplayList

/* Load, tile and size commands for one texture by its format. */
glabel texWriteLoadCommands
    /* 3DE54 8003D254 27BDFF50 */  addiu      $sp, $sp, -0xB0
    /* 3DE58 8003D258 AFB10018 */  sw         $s1, 0x18($sp)
    /* 3DE5C 8003D25C 00A08825 */  or         $s1, $a1, $zero
    /* 3DE60 8003D260 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 3DE64 8003D264 AFB00014 */  sw         $s0, 0x14($sp)
    /* 3DE68 8003D268 AFA400B0 */  sw         $a0, 0xB0($sp)
    /* 3DE6C 8003D26C AFA600B8 */  sw         $a2, 0xB8($sp)
    /* 3DE70 8003D270 AFA700BC */  sw         $a3, 0xBC($sp)
    /* 3DE74 8003D274 8FAE00B0 */  lw         $t6, 0xB0($sp)
    /* 3DE78 8003D278 92390001 */  lbu        $t9, 0x1($s1)
    /* 3DE7C 8003D27C 92220002 */  lbu        $v0, 0x2($s1)
    /* 3DE80 8003D280 922B0000 */  lbu        $t3, 0x0($s1)
    /* 3DE84 8003D284 8DD00000 */  lw         $s0, 0x0($t6)
    /* 3DE88 8003D288 AFB90080 */  sw         $t9, 0x80($sp)
    /* 3DE8C 8003D28C 9223001B */  lbu        $v1, 0x1B($s1)
    /* 3DE90 8003D290 0002F903 */  sra        $ra, $v0, 4
    /* 3DE94 8003D294 33EF000F */  andi       $t7, $ra, 0xF
    /* 3DE98 8003D298 01E0F825 */  or         $ra, $t7, $zero
    /* 3DE9C 8003D29C 306F00F0 */  andi       $t7, $v1, 0xF0
    /* 3DEA0 8003D2A0 000FC100 */  sll        $t8, $t7, 4
    /* 3DEA4 8003D2A4 306E000F */  andi       $t6, $v1, 0xF
    /* 3DEA8 8003D2A8 000E7A00 */  sll        $t7, $t6, 8
    /* 3DEAC 8003D2AC 3048000F */  andi       $t0, $v0, 0xF
    /* 3DEB0 8003D2B0 01785825 */  or         $t3, $t3, $t8
    /* 3DEB4 8003D2B4 2D010006 */  sltiu      $at, $t0, 0x6
    /* 3DEB8 8003D2B8 032FC025 */  or         $t8, $t9, $t7
    /* 3DEBC 8003D2BC AFB80080 */  sw         $t8, 0x80($sp)
    /* 3DEC0 8003D2C0 1020001C */  beqz       $at, .L8003D334
    /* 3DEC4 8003D2C4 AFA80024 */   sw        $t0, 0x24($sp)
    /* 3DEC8 8003D2C8 00087080 */  sll        $t6, $t0, 2
    /* 3DECC 8003D2CC 3C01800A */  lui        $at, %hi(jtbl_8009A43C)
    /* 3DED0 8003D2D0 002E0821 */  addu       $at, $at, $t6
    /* 3DED4 8003D2D4 8C2EA43C */  lw         $t6, %lo(jtbl_8009A43C)($at)
    /* 3DED8 8003D2D8 01C00008 */  jr         $t6
    /* 3DEDC 8003D2DC 00000000 */   nop
  jlabel .L8003D2E0
    /* 3DEE0 8003D2E0 24190003 */  addiu      $t9, $zero, 0x3
    /* 3DEE4 8003D2E4 AFB900AC */  sw         $t9, 0xAC($sp)
    /* 3DEE8 8003D2E8 240A0003 */  addiu      $t2, $zero, 0x3
    /* 3DEEC 8003D2EC 00006025 */  or         $t4, $zero, $zero
    /* 3DEF0 8003D2F0 00006825 */  or         $t5, $zero, $zero
    /* 3DEF4 8003D2F4 10000014 */  b          .L8003D348
    /* 3DEF8 8003D2F8 24020002 */   addiu     $v0, $zero, 0x2
  jlabel .L8003D2FC
    /* 3DEFC 8003D2FC 240F0002 */  addiu      $t7, $zero, 0x2
    /* 3DF00 8003D300 AFAF00AC */  sw         $t7, 0xAC($sp)
    /* 3DF04 8003D304 240A0002 */  addiu      $t2, $zero, 0x2
    /* 3DF08 8003D308 00006025 */  or         $t4, $zero, $zero
    /* 3DF0C 8003D30C 00006825 */  or         $t5, $zero, $zero
    /* 3DF10 8003D310 1000000D */  b          .L8003D348
    /* 3DF14 8003D314 24020002 */   addiu     $v0, $zero, 0x2
  jlabel .L8003D318
    /* 3DF18 8003D318 24180001 */  addiu      $t8, $zero, 0x1
    /* 3DF1C 8003D31C AFB800AC */  sw         $t8, 0xAC($sp)
    /* 3DF20 8003D320 240A0002 */  addiu      $t2, $zero, 0x2
    /* 3DF24 8003D324 240C0001 */  addiu      $t4, $zero, 0x1
    /* 3DF28 8003D328 240D0001 */  addiu      $t5, $zero, 0x1
    /* 3DF2C 8003D32C 10000006 */  b          .L8003D348
    /* 3DF30 8003D330 24020001 */   addiu     $v0, $zero, 0x1
  jlabel .L8003D334
    /* 3DF34 8003D334 AFA000AC */  sw         $zero, 0xAC($sp)
    /* 3DF38 8003D338 240A0002 */  addiu      $t2, $zero, 0x2
    /* 3DF3C 8003D33C 240C0003 */  addiu      $t4, $zero, 0x3
    /* 3DF40 8003D340 240D0002 */  addiu      $t5, $zero, 0x2
    /* 3DF44 8003D344 00001025 */  or         $v0, $zero, $zero
  .L8003D348:
    /* 3DF48 8003D348 8FAE0024 */  lw         $t6, 0x24($sp)
    /* 3DF4C 8003D34C 2DC10008 */  sltiu      $at, $t6, 0x8
    /* 3DF50 8003D350 10200016 */  beqz       $at, .L8003D3AC
    /* 3DF54 8003D354 000E7080 */   sll       $t6, $t6, 2
    /* 3DF58 8003D358 3C01800A */  lui        $at, %hi(jtbl_8009A454)
    /* 3DF5C 8003D35C 002E0821 */  addu       $at, $at, $t6
    /* 3DF60 8003D360 8C2EA454 */  lw         $t6, %lo(jtbl_8009A454)($at)
    /* 3DF64 8003D364 01C00008 */  jr         $t6
    /* 3DF68 8003D368 00000000 */   nop
  jlabel .L8003D36C
    /* 3DF6C 8003D36C 13E00004 */  beqz       $ra, .L8003D380
    /* 3DF70 8003D370 00004825 */   or        $t1, $zero, $zero
    /* 3DF74 8003D374 24010002 */  addiu      $at, $zero, 0x2
    /* 3DF78 8003D378 57E1000E */  bnel       $ra, $at, .L8003D3B4
    /* 3DF7C 8003D37C 8FB900AC */   lw        $t9, 0xAC($sp)
  .L8003D380:
    /* 3DF80 8003D380 86390006 */  lh         $t9, 0x6($s1)
    /* 3DF84 8003D384 372F0004 */  ori        $t7, $t9, 0x4
    /* 3DF88 8003D388 10000009 */  b          .L8003D3B0
    /* 3DF8C 8003D38C A62F0006 */   sh        $t7, 0x6($s1)
  jlabel .L8003D390
    /* 3DF90 8003D390 86380006 */  lh         $t8, 0x6($s1)
    /* 3DF94 8003D394 24090003 */  addiu      $t1, $zero, 0x3
    /* 3DF98 8003D398 370E0004 */  ori        $t6, $t8, 0x4
    /* 3DF9C 8003D39C 10000004 */  b          .L8003D3B0
    /* 3DFA0 8003D3A0 A62E0006 */   sh        $t6, 0x6($s1)
  jlabel .L8003D3A4
    /* 3DFA4 8003D3A4 10000002 */  b          .L8003D3B0
    /* 3DFA8 8003D3A8 24090002 */   addiu     $t1, $zero, 0x2
  jlabel .L8003D3AC
    /* 3DFAC 8003D3AC 24090004 */  addiu      $t1, $zero, 0x4
  .L8003D3B0:
    /* 3DFB0 8003D3B0 8FB900AC */  lw         $t9, 0xAC($sp)
  .L8003D3B4:
    /* 3DFB4 8003D3B4 31230007 */  andi       $v1, $t1, 0x7
    /* 3DFB8 8003D3B8 31440003 */  andi       $a0, $t2, 0x3
    /* 3DFBC 8003D3BC 17200003 */  bnez       $t9, .L8003D3CC
    /* 3DFC0 8003D3C0 3C01FD00 */   lui       $at, (0xFD000000 >> 16)
    /* 3DFC4 8003D3C4 10000005 */  b          .L8003D3DC
    /* 3DFC8 8003D3C8 000BF843 */   sra       $ra, $t3, 1
  .L8003D3CC:
    /* 3DFCC 8003D3CC 01620019 */  multu      $t3, $v0
    /* 3DFD0 8003D3D0 0000F812 */  mflo       $ra
    /* 3DFD4 8003D3D4 00000000 */  nop
    /* 3DFD8 8003D3D8 00000000 */  nop
  .L8003D3DC:
    /* 3DFDC 8003D3DC 862F0006 */  lh         $t7, 0x6($s1)
    /* 3DFE0 8003D3E0 0003CD40 */  sll        $t9, $v1, 21
    /* 3DFE4 8003D3E4 03201825 */  or         $v1, $t9, $zero
    /* 3DFE8 8003D3E8 31F8C000 */  andi       $t8, $t7, 0xC000
    /* 3DFEC 8003D3EC 13000073 */  beqz       $t8, .L8003D5BC
    /* 3DFF0 8003D3F0 02001025 */   or        $v0, $s0, $zero
    /* 3DFF4 8003D3F4 31230007 */  andi       $v1, $t1, 0x7
    /* 3DFF8 8003D3F8 00037540 */  sll        $t6, $v1, 21
    /* 3DFFC 8003D3FC 3C01FD00 */  lui        $at, (0xFD000000 >> 16)
    /* 3E000 8003D400 01C17825 */  or         $t7, $t6, $at
    /* 3E004 8003D404 3C018000 */  lui        $at, (0x80000020 >> 16)
    /* 3E008 8003D408 02001025 */  or         $v0, $s0, $zero
    /* 3E00C 8003D40C 31440003 */  andi       $a0, $t2, 0x3
    /* 3E010 8003D410 0004CCC0 */  sll        $t9, $a0, 19
    /* 3E014 8003D414 34210020 */  ori        $at, $at, (0x80000020 & 0xFFFF)
    /* 3E018 8003D418 01C01825 */  or         $v1, $t6, $zero
    /* 3E01C 8003D41C 02217021 */  addu       $t6, $s1, $at
    /* 3E020 8003D420 01F9C025 */  or         $t8, $t7, $t9
    /* 3E024 8003D424 AC580000 */  sw         $t8, 0x0($v0)
    /* 3E028 8003D428 AC4E0004 */  sw         $t6, 0x4($v0)
    /* 3E02C 8003D42C 03202025 */  or         $a0, $t9, $zero
    /* 3E030 8003D430 26100008 */  addiu      $s0, $s0, 0x8
    /* 3E034 8003D434 8FA700BC */  lw         $a3, 0xBC($sp)
    /* 3E038 8003D438 3C01F500 */  lui        $at, (0xF5000000 >> 16)
    /* 3E03C 8003D43C 00613025 */  or         $a2, $v1, $at
    /* 3E040 8003D440 00C47825 */  or         $t7, $a2, $a0
    /* 3E044 8003D444 30F901FF */  andi       $t9, $a3, 0x1FF
    /* 3E048 8003D448 01F9C025 */  or         $t8, $t7, $t9
    /* 3E04C 8003D44C 02002825 */  or         $a1, $s0, $zero
    /* 3E050 8003D450 ACB80000 */  sw         $t8, 0x0($a1)
    /* 3E054 8003D454 922E001E */  lbu        $t6, 0x1E($s1)
    /* 3E058 8003D458 03203825 */  or         $a3, $t9, $zero
    /* 3E05C 8003D45C 3C010700 */  lui        $at, (0x7000000 >> 16)
    /* 3E060 8003D460 31D90003 */  andi       $t9, $t6, 0x3
    /* 3E064 8003D464 922E001F */  lbu        $t6, 0x1F($s1)
    /* 3E068 8003D468 00197C80 */  sll        $t7, $t9, 18
    /* 3E06C 8003D46C 01E1C025 */  or         $t8, $t7, $at
    /* 3E070 8003D470 31D9000F */  andi       $t9, $t6, 0xF
    /* 3E074 8003D474 00197B80 */  sll        $t7, $t9, 14
    /* 3E078 8003D478 9239001C */  lbu        $t9, 0x1C($s1)
    /* 3E07C 8003D47C 030F7025 */  or         $t6, $t8, $t7
    /* 3E080 8003D480 26100008 */  addiu      $s0, $s0, 0x8
    /* 3E084 8003D484 33380003 */  andi       $t8, $t9, 0x3
    /* 3E088 8003D488 00187A00 */  sll        $t7, $t8, 8
    /* 3E08C 8003D48C 9238001D */  lbu        $t8, 0x1D($s1)
    /* 3E090 8003D490 01CFC825 */  or         $t9, $t6, $t7
    /* 3E094 8003D494 02004025 */  or         $t0, $s0, $zero
    /* 3E098 8003D498 330E000F */  andi       $t6, $t8, 0xF
    /* 3E09C 8003D49C 000E7900 */  sll        $t7, $t6, 4
    /* 3E0A0 8003D4A0 032FC025 */  or         $t8, $t9, $t7
    /* 3E0A4 8003D4A4 ACB80004 */  sw         $t8, 0x4($a1)
    /* 3E0A8 8003D4A8 3C0EE600 */  lui        $t6, (0xE6000000 >> 16)
    /* 3E0AC 8003D4AC AD0E0000 */  sw         $t6, 0x0($t0)
    /* 3E0B0 8003D4B0 26100008 */  addiu      $s0, $s0, 0x8
    /* 3E0B4 8003D4B4 AD000004 */  sw         $zero, 0x4($t0)
    /* 3E0B8 8003D4B8 02002825 */  or         $a1, $s0, $zero
    /* 3E0BC 8003D4BC 3C19F300 */  lui        $t9, (0xF3000000 >> 16)
    /* 3E0C0 8003D4C0 ACB90000 */  sw         $t9, 0x0($a1)
    /* 3E0C4 8003D4C4 8FAF0080 */  lw         $t7, 0x80($sp)
    /* 3E0C8 8003D4C8 26100008 */  addiu      $s0, $s0, 0x8
    /* 3E0CC 8003D4CC 3C08E700 */  lui        $t0, (0xE7000000 >> 16)
    /* 3E0D0 8003D4D0 016F0019 */  multu      $t3, $t7
    /* 3E0D4 8003D4D4 240407FF */  addiu      $a0, $zero, 0x7FF
    /* 3E0D8 8003D4D8 0000C012 */  mflo       $t8
    /* 3E0DC 8003D4DC 030C7021 */  addu       $t6, $t8, $t4
    /* 3E0E0 8003D4E0 01AE1007 */  srav       $v0, $t6, $t5
    /* 3E0E4 8003D4E4 2442FFFF */  addiu      $v0, $v0, -0x1
    /* 3E0E8 8003D4E8 284107FF */  slti       $at, $v0, 0x7FF
    /* 3E0EC 8003D4EC 10200003 */  beqz       $at, .L8003D4FC
    /* 3E0F0 8003D4F0 00000000 */   nop
    /* 3E0F4 8003D4F4 10000001 */  b          .L8003D4FC
    /* 3E0F8 8003D4F8 00402025 */   or        $a0, $v0, $zero
  .L8003D4FC:
    /* 3E0FC 8003D4FC 30990FFF */  andi       $t9, $a0, 0xFFF
    /* 3E100 8003D500 00197B00 */  sll        $t7, $t9, 12
    /* 3E104 8003D504 3C010700 */  lui        $at, (0x7000000 >> 16)
    /* 3E108 8003D508 01E1C025 */  or         $t8, $t7, $at
    /* 3E10C 8003D50C ACB80004 */  sw         $t8, 0x4($a1)
    /* 3E110 8003D510 02001025 */  or         $v0, $s0, $zero
    /* 3E114 8003D514 AC480000 */  sw         $t0, 0x0($v0)
    /* 3E118 8003D518 AC400004 */  sw         $zero, 0x4($v0)
    /* 3E11C 8003D51C 26100008 */  addiu      $s0, $s0, 0x8
    /* 3E120 8003D520 8FAE00AC */  lw         $t6, 0xAC($sp)
    /* 3E124 8003D524 02001825 */  or         $v1, $s0, $zero
    /* 3E128 8003D528 26100008 */  addiu      $s0, $s0, 0x8
    /* 3E12C 8003D52C 31D90003 */  andi       $t9, $t6, 0x3
    /* 3E130 8003D530 00197CC0 */  sll        $t7, $t9, 19
    /* 3E134 8003D534 27EE0007 */  addiu      $t6, $ra, 0x7
    /* 3E138 8003D538 000EC8C3 */  sra        $t9, $t6, 3
    /* 3E13C 8003D53C 00CFC025 */  or         $t8, $a2, $t7
    /* 3E140 8003D540 332F01FF */  andi       $t7, $t9, 0x1FF
    /* 3E144 8003D544 000F7240 */  sll        $t6, $t7, 9
    /* 3E148 8003D548 030EC825 */  or         $t9, $t8, $t6
    /* 3E14C 8003D54C 03277825 */  or         $t7, $t9, $a3
    /* 3E150 8003D550 AC6F0000 */  sw         $t7, 0x0($v1)
    /* 3E154 8003D554 8FB800B8 */  lw         $t8, 0xB8($sp)
    /* 3E158 8003D558 8FAF00C0 */  lw         $t7, 0xC0($sp)
    /* 3E15C 8003D55C 330E0007 */  andi       $t6, $t8, 0x7
    /* 3E160 8003D560 000ECE00 */  sll        $t9, $t6, 24
    /* 3E164 8003D564 31F8000F */  andi       $t8, $t7, 0xF
    /* 3E168 8003D568 00187500 */  sll        $t6, $t8, 20
    /* 3E16C 8003D56C 9238001E */  lbu        $t8, 0x1E($s1)
    /* 3E170 8003D570 032E7825 */  or         $t7, $t9, $t6
    /* 3E174 8003D574 33190003 */  andi       $t9, $t8, 0x3
    /* 3E178 8003D578 00197480 */  sll        $t6, $t9, 18
    /* 3E17C 8003D57C 9239001F */  lbu        $t9, 0x1F($s1)
    /* 3E180 8003D580 01EEC025 */  or         $t8, $t7, $t6
    /* 3E184 8003D584 332F000F */  andi       $t7, $t9, 0xF
    /* 3E188 8003D588 000F7380 */  sll        $t6, $t7, 14
    /* 3E18C 8003D58C 922F001C */  lbu        $t7, 0x1C($s1)
    /* 3E190 8003D590 030EC825 */  or         $t9, $t8, $t6
    /* 3E194 8003D594 31F80003 */  andi       $t8, $t7, 0x3
    /* 3E198 8003D598 00187200 */  sll        $t6, $t8, 8
    /* 3E19C 8003D59C 9238001D */  lbu        $t8, 0x1D($s1)
    /* 3E1A0 8003D5A0 032E7825 */  or         $t7, $t9, $t6
    /* 3E1A4 8003D5A4 3319000F */  andi       $t9, $t8, 0xF
    /* 3E1A8 8003D5A8 00197100 */  sll        $t6, $t9, 4
    /* 3E1AC 8003D5AC 01EEC025 */  or         $t8, $t7, $t6
    /* 3E1B0 8003D5B0 AC780004 */  sw         $t8, 0x4($v1)
    /* 3E1B4 8003D5B4 10000117 */  b          .L8003DA14
    /* 3E1B8 8003D5B8 02001025 */   or        $v0, $s0, $zero
  .L8003D5BC:
    /* 3E1BC 8003D5BC 03217025 */  or         $t6, $t9, $at
    /* 3E1C0 8003D5C0 3C018000 */  lui        $at, (0x80000020 >> 16)
    /* 3E1C4 8003D5C4 34210020 */  ori        $at, $at, (0x80000020 & 0xFFFF)
    /* 3E1C8 8003D5C8 00047CC0 */  sll        $t7, $a0, 19
    /* 3E1CC 8003D5CC 01CFC025 */  or         $t8, $t6, $t7
    /* 3E1D0 8003D5D0 0221C821 */  addu       $t9, $s1, $at
    /* 3E1D4 8003D5D4 AC590004 */  sw         $t9, 0x4($v0)
    /* 3E1D8 8003D5D8 AC580000 */  sw         $t8, 0x0($v0)
    /* 3E1DC 8003D5DC 01E02025 */  or         $a0, $t7, $zero
    /* 3E1E0 8003D5E0 26100008 */  addiu      $s0, $s0, 0x8
    /* 3E1E4 8003D5E4 8FA700BC */  lw         $a3, 0xBC($sp)
    /* 3E1E8 8003D5E8 3C01F500 */  lui        $at, (0xF5000000 >> 16)
    /* 3E1EC 8003D5EC 00613025 */  or         $a2, $v1, $at
    /* 3E1F0 8003D5F0 00C47025 */  or         $t6, $a2, $a0
    /* 3E1F4 8003D5F4 30EF01FF */  andi       $t7, $a3, 0x1FF
    /* 3E1F8 8003D5F8 01CFC025 */  or         $t8, $t6, $t7
    /* 3E1FC 8003D5FC 02002825 */  or         $a1, $s0, $zero
    /* 3E200 8003D600 ACB80000 */  sw         $t8, 0x0($a1)
    /* 3E204 8003D604 9239001E */  lbu        $t9, 0x1E($s1)
    /* 3E208 8003D608 01E03825 */  or         $a3, $t7, $zero
    /* 3E20C 8003D60C 3C010700 */  lui        $at, (0x7000000 >> 16)
    /* 3E210 8003D610 332F0003 */  andi       $t7, $t9, 0x3
    /* 3E214 8003D614 9239001F */  lbu        $t9, 0x1F($s1)
    /* 3E218 8003D618 000F7480 */  sll        $t6, $t7, 18
    /* 3E21C 8003D61C 01C1C025 */  or         $t8, $t6, $at
    /* 3E220 8003D620 332F000F */  andi       $t7, $t9, 0xF
    /* 3E224 8003D624 000F7380 */  sll        $t6, $t7, 14
    /* 3E228 8003D628 922F001C */  lbu        $t7, 0x1C($s1)
    /* 3E22C 8003D62C 030EC825 */  or         $t9, $t8, $t6
    /* 3E230 8003D630 26100008 */  addiu      $s0, $s0, 0x8
    /* 3E234 8003D634 31F80003 */  andi       $t8, $t7, 0x3
    /* 3E238 8003D638 00187200 */  sll        $t6, $t8, 8
    /* 3E23C 8003D63C 9238001D */  lbu        $t8, 0x1D($s1)
    /* 3E240 8003D640 032E7825 */  or         $t7, $t9, $t6
    /* 3E244 8003D644 02004025 */  or         $t0, $s0, $zero
    /* 3E248 8003D648 3319000F */  andi       $t9, $t8, 0xF
    /* 3E24C 8003D64C 00197100 */  sll        $t6, $t9, 4
    /* 3E250 8003D650 01EEC025 */  or         $t8, $t7, $t6
    /* 3E254 8003D654 ACB80004 */  sw         $t8, 0x4($a1)
    /* 3E258 8003D658 3C19E600 */  lui        $t9, (0xE6000000 >> 16)
    /* 3E25C 8003D65C AD190000 */  sw         $t9, 0x0($t0)
    /* 3E260 8003D660 26100008 */  addiu      $s0, $s0, 0x8
    /* 3E264 8003D664 AD000004 */  sw         $zero, 0x4($t0)
    /* 3E268 8003D668 02001825 */  or         $v1, $s0, $zero
    /* 3E26C 8003D66C 3C0FF300 */  lui        $t7, (0xF3000000 >> 16)
    /* 3E270 8003D670 AC6F0000 */  sw         $t7, 0x0($v1)
    /* 3E274 8003D674 8FAE0080 */  lw         $t6, 0x80($sp)
    /* 3E278 8003D678 26100008 */  addiu      $s0, $s0, 0x8
    /* 3E27C 8003D67C 3C08E700 */  lui        $t0, (0xE7000000 >> 16)
    /* 3E280 8003D680 016E0019 */  multu      $t3, $t6
    /* 3E284 8003D684 240407FF */  addiu      $a0, $zero, 0x7FF
    /* 3E288 8003D688 00005012 */  mflo       $t2
    /* 3E28C 8003D68C 014CC021 */  addu       $t8, $t2, $t4
    /* 3E290 8003D690 01B81007 */  srav       $v0, $t8, $t5
    /* 3E294 8003D694 2442FFFF */  addiu      $v0, $v0, -0x1
    /* 3E298 8003D698 284107FF */  slti       $at, $v0, 0x7FF
    /* 3E29C 8003D69C 10200003 */  beqz       $at, .L8003D6AC
    /* 3E2A0 8003D6A0 00000000 */   nop
    /* 3E2A4 8003D6A4 10000001 */  b          .L8003D6AC
    /* 3E2A8 8003D6A8 00402025 */   or        $a0, $v0, $zero
  .L8003D6AC:
    /* 3E2AC 8003D6AC 30990FFF */  andi       $t9, $a0, 0xFFF
    /* 3E2B0 8003D6B0 00197B00 */  sll        $t7, $t9, 12
    /* 3E2B4 8003D6B4 3C010700 */  lui        $at, (0x7000000 >> 16)
    /* 3E2B8 8003D6B8 01E17025 */  or         $t6, $t7, $at
    /* 3E2BC 8003D6BC AC6E0004 */  sw         $t6, 0x4($v1)
    /* 3E2C0 8003D6C0 02001025 */  or         $v0, $s0, $zero
    /* 3E2C4 8003D6C4 AC480000 */  sw         $t0, 0x0($v0)
    /* 3E2C8 8003D6C8 AC400004 */  sw         $zero, 0x4($v0)
    /* 3E2CC 8003D6CC 26100008 */  addiu      $s0, $s0, 0x8
    /* 3E2D0 8003D6D0 86380006 */  lh         $t8, 0x6($s1)
    /* 3E2D4 8003D6D4 8FAF00AC */  lw         $t7, 0xAC($sp)
    /* 3E2D8 8003D6D8 24010002 */  addiu      $at, $zero, 0x2
    /* 3E2DC 8003D6DC 33190100 */  andi       $t9, $t8, 0x100
    /* 3E2E0 8003D6E0 17200033 */  bnez       $t9, .L8003D7B0
    /* 3E2E4 8003D6E4 31EE0003 */   andi      $t6, $t7, 0x3
    /* 3E2E8 8003D6E8 000EC4C0 */  sll        $t8, $t6, 19
    /* 3E2EC 8003D6EC 27EF0007 */  addiu      $t7, $ra, 0x7
    /* 3E2F0 8003D6F0 000F70C3 */  sra        $t6, $t7, 3
    /* 3E2F4 8003D6F4 00D8C825 */  or         $t9, $a2, $t8
    /* 3E2F8 8003D6F8 31D801FF */  andi       $t8, $t6, 0x1FF
    /* 3E2FC 8003D6FC 00187A40 */  sll        $t7, $t8, 9
    /* 3E300 8003D700 032F7025 */  or         $t6, $t9, $t7
    /* 3E304 8003D704 01C7C025 */  or         $t8, $t6, $a3
    /* 3E308 8003D708 02001825 */  or         $v1, $s0, $zero
    /* 3E30C 8003D70C AC780000 */  sw         $t8, 0x0($v1)
    /* 3E310 8003D710 8FAE00C0 */  lw         $t6, 0xC0($sp)
    /* 3E314 8003D714 8FA200B8 */  lw         $v0, 0xB8($sp)
    /* 3E318 8003D718 26100008 */  addiu      $s0, $s0, 0x8
    /* 3E31C 8003D71C 31D8000F */  andi       $t8, $t6, 0xF
    /* 3E320 8003D720 30590007 */  andi       $t9, $v0, 0x7
    /* 3E324 8003D724 922E001E */  lbu        $t6, 0x1E($s1)
    /* 3E328 8003D728 00191600 */  sll        $v0, $t9, 24
    /* 3E32C 8003D72C 0018CD00 */  sll        $t9, $t8, 20
    /* 3E330 8003D730 00597825 */  or         $t7, $v0, $t9
    /* 3E334 8003D734 31D80003 */  andi       $t8, $t6, 0x3
    /* 3E338 8003D738 0018CC80 */  sll        $t9, $t8, 18
    /* 3E33C 8003D73C 9238001F */  lbu        $t8, 0x1F($s1)
    /* 3E340 8003D740 01F97025 */  or         $t6, $t7, $t9
    /* 3E344 8003D744 02002025 */  or         $a0, $s0, $zero
    /* 3E348 8003D748 330F000F */  andi       $t7, $t8, 0xF
    /* 3E34C 8003D74C 000FCB80 */  sll        $t9, $t7, 14
    /* 3E350 8003D750 922F001C */  lbu        $t7, 0x1C($s1)
    /* 3E354 8003D754 01D9C025 */  or         $t8, $t6, $t9
    /* 3E358 8003D758 26100008 */  addiu      $s0, $s0, 0x8
    /* 3E35C 8003D75C 31EE0003 */  andi       $t6, $t7, 0x3
    /* 3E360 8003D760 000ECA00 */  sll        $t9, $t6, 8
    /* 3E364 8003D764 922E001D */  lbu        $t6, 0x1D($s1)
    /* 3E368 8003D768 03197825 */  or         $t7, $t8, $t9
    /* 3E36C 8003D76C 31D8000F */  andi       $t8, $t6, 0xF
    /* 3E370 8003D770 0018C900 */  sll        $t9, $t8, 4
    /* 3E374 8003D774 01F97025 */  or         $t6, $t7, $t9
    /* 3E378 8003D778 AC6E0004 */  sw         $t6, 0x4($v1)
    /* 3E37C 8003D77C 256FFFFF */  addiu      $t7, $t3, -0x1
    /* 3E380 8003D780 000FC880 */  sll        $t9, $t7, 2
    /* 3E384 8003D784 3C18F200 */  lui        $t8, (0xF2000000 >> 16)
    /* 3E388 8003D788 AC980000 */  sw         $t8, 0x0($a0)
    /* 3E38C 8003D78C 332E0FFF */  andi       $t6, $t9, 0xFFF
    /* 3E390 8003D790 8FB90080 */  lw         $t9, 0x80($sp)
    /* 3E394 8003D794 000EC300 */  sll        $t8, $t6, 12
    /* 3E398 8003D798 00587825 */  or         $t7, $v0, $t8
    /* 3E39C 8003D79C 272EFFFF */  addiu      $t6, $t9, -0x1
    /* 3E3A0 8003D7A0 000EC080 */  sll        $t8, $t6, 2
    /* 3E3A4 8003D7A4 33190FFF */  andi       $t9, $t8, 0xFFF
    /* 3E3A8 8003D7A8 01F97025 */  or         $t6, $t7, $t9
    /* 3E3AC 8003D7AC AC8E0004 */  sw         $t6, 0x4($a0)
  .L8003D7B0:
    /* 3E3B0 8003D7B0 1521002B */  bne        $t1, $at, .L8003D860
    /* 3E3B4 8003D7B4 02001025 */   or        $v0, $s0, $zero
    /* 3E3B8 8003D7B8 000A7843 */  sra        $t7, $t2, 1
    /* 3E3BC 8003D7BC 3C018000 */  lui        $at, (0x80000020 >> 16)
    /* 3E3C0 8003D7C0 34210020 */  ori        $at, $at, (0x80000020 & 0xFFFF)
    /* 3E3C4 8003D7C4 022FC821 */  addu       $t9, $s1, $t7
    /* 3E3C8 8003D7C8 03217021 */  addu       $t6, $t9, $at
    /* 3E3CC 8003D7CC 3C18FD10 */  lui        $t8, (0xFD100000 >> 16)
    /* 3E3D0 8003D7D0 AC580000 */  sw         $t8, 0x0($v0)
    /* 3E3D4 8003D7D4 AC4E0004 */  sw         $t6, 0x4($v0)
    /* 3E3D8 8003D7D8 26100008 */  addiu      $s0, $s0, 0x8
    /* 3E3DC 8003D7DC 02001825 */  or         $v1, $s0, $zero
    /* 3E3E0 8003D7E0 3C18E800 */  lui        $t8, (0xE8000000 >> 16)
    /* 3E3E4 8003D7E4 AC780000 */  sw         $t8, 0x0($v1)
    /* 3E3E8 8003D7E8 AC600004 */  sw         $zero, 0x4($v1)
    /* 3E3EC 8003D7EC 26100008 */  addiu      $s0, $s0, 0x8
    /* 3E3F0 8003D7F0 8FAF00C0 */  lw         $t7, 0xC0($sp)
    /* 3E3F4 8003D7F4 02002025 */  or         $a0, $s0, $zero
    /* 3E3F8 8003D7F8 3C01F500 */  lui        $at, (0xF5000000 >> 16)
    /* 3E3FC 8003D7FC 31F9000F */  andi       $t9, $t7, 0xF
    /* 3E400 8003D800 00197100 */  sll        $t6, $t9, 4
    /* 3E404 8003D804 25D80100 */  addiu      $t8, $t6, 0x100
    /* 3E408 8003D808 330F01FF */  andi       $t7, $t8, 0x1FF
    /* 3E40C 8003D80C 01E1C825 */  or         $t9, $t7, $at
    /* 3E410 8003D810 3C0E0700 */  lui        $t6, (0x7000000 >> 16)
    /* 3E414 8003D814 AC8E0004 */  sw         $t6, 0x4($a0)
    /* 3E418 8003D818 AC990000 */  sw         $t9, 0x0($a0)
    /* 3E41C 8003D81C 26100008 */  addiu      $s0, $s0, 0x8
    /* 3E420 8003D820 02002825 */  or         $a1, $s0, $zero
    /* 3E424 8003D824 3C18E600 */  lui        $t8, (0xE6000000 >> 16)
    /* 3E428 8003D828 ACB80000 */  sw         $t8, 0x0($a1)
    /* 3E42C 8003D82C ACA00004 */  sw         $zero, 0x4($a1)
    /* 3E430 8003D830 26100008 */  addiu      $s0, $s0, 0x8
    /* 3E434 8003D834 02001025 */  or         $v0, $s0, $zero
    /* 3E438 8003D838 3C190703 */  lui        $t9, (0x703C000 >> 16)
    /* 3E43C 8003D83C 3739C000 */  ori        $t9, $t9, (0x703C000 & 0xFFFF)
    /* 3E440 8003D840 3C0FF000 */  lui        $t7, (0xF0000000 >> 16)
    /* 3E444 8003D844 AC4F0000 */  sw         $t7, 0x0($v0)
    /* 3E448 8003D848 AC590004 */  sw         $t9, 0x4($v0)
    /* 3E44C 8003D84C 26100008 */  addiu      $s0, $s0, 0x8
    /* 3E450 8003D850 02001825 */  or         $v1, $s0, $zero
    /* 3E454 8003D854 AC680000 */  sw         $t0, 0x0($v1)
    /* 3E458 8003D858 AC600004 */  sw         $zero, 0x4($v1)
    /* 3E45C 8003D85C 26100008 */  addiu      $s0, $s0, 0x8
  .L8003D860:
    /* 3E460 8003D860 862E0006 */  lh         $t6, 0x6($s1)
    /* 3E464 8003D864 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 3E468 8003D868 31D80100 */  andi       $t8, $t6, 0x100
    /* 3E46C 8003D86C 53000069 */  beql       $t8, $zero, .L8003DA14
    /* 3E470 8003D870 02001025 */   or        $v0, $s0, $zero
    /* 3E474 8003D874 15E00007 */  bnez       $t7, .L8003D894
    /* 3E478 8003D878 3C048009 */   lui       $a0, %hi(D_80092A00)
    /* 3E47C 8003D87C 24842A00 */  addiu      $a0, $a0, %lo(D_80092A00)
    /* 3E480 8003D880 02002825 */  or         $a1, $s0, $zero
    /* 3E484 8003D884 0C01F140 */  jal        bcopy
    /* 3E488 8003D888 24060040 */   addiu     $a2, $zero, 0x40
    /* 3E48C 8003D88C 10000060 */  b          .L8003DA10
    /* 3E490 8003D890 26100040 */   addiu     $s0, $s0, 0x40
  .L8003D894:
    /* 3E494 8003D894 9222001E */  lbu        $v0, 0x1E($s1)
    /* 3E498 8003D898 30590002 */  andi       $t9, $v0, 0x2
    /* 3E49C 8003D89C 1320000B */  beqz       $t9, .L8003D8CC
    /* 3E4A0 8003D8A0 03201025 */   or        $v0, $t9, $zero
    /* 3E4A4 8003D8A4 922E001C */  lbu        $t6, 0x1C($s1)
    /* 3E4A8 8003D8A8 3C048009 */  lui        $a0, %hi(D_800928C0)
    /* 3E4AC 8003D8AC 248428C0 */  addiu      $a0, $a0, %lo(D_800928C0)
    /* 3E4B0 8003D8B0 31D80002 */  andi       $t8, $t6, 0x2
    /* 3E4B4 8003D8B4 17000005 */  bnez       $t8, .L8003D8CC
    /* 3E4B8 8003D8B8 02002825 */   or        $a1, $s0, $zero
    /* 3E4BC 8003D8BC 0C01F140 */  jal        bcopy
    /* 3E4C0 8003D8C0 24060040 */   addiu     $a2, $zero, 0x40
    /* 3E4C4 8003D8C4 10000013 */  b          .L8003D914
    /* 3E4C8 8003D8C8 8E0E0004 */   lw        $t6, 0x4($s0)
  .L8003D8CC:
    /* 3E4CC 8003D8CC 1440000C */  bnez       $v0, .L8003D900
    /* 3E4D0 8003D8D0 3C048009 */   lui       $a0, %hi(D_80092880)
    /* 3E4D4 8003D8D4 922F001C */  lbu        $t7, 0x1C($s1)
    /* 3E4D8 8003D8D8 02002825 */  or         $a1, $s0, $zero
    /* 3E4DC 8003D8DC 24060040 */  addiu      $a2, $zero, 0x40
    /* 3E4E0 8003D8E0 31F90002 */  andi       $t9, $t7, 0x2
    /* 3E4E4 8003D8E4 13200006 */  beqz       $t9, .L8003D900
    /* 3E4E8 8003D8E8 00000000 */   nop
    /* 3E4EC 8003D8EC 3C048009 */  lui        $a0, %hi(D_80092900)
    /* 3E4F0 8003D8F0 0C01F140 */  jal        bcopy
    /* 3E4F4 8003D8F4 24842900 */   addiu     $a0, $a0, %lo(D_80092900)
    /* 3E4F8 8003D8F8 10000006 */  b          .L8003D914
    /* 3E4FC 8003D8FC 8E0E0004 */   lw        $t6, 0x4($s0)
  .L8003D900:
    /* 3E500 8003D900 24842880 */  addiu      $a0, $a0, %lo(D_80092880)
    /* 3E504 8003D904 02002825 */  or         $a1, $s0, $zero
    /* 3E508 8003D908 0C01F140 */  jal        bcopy
    /* 3E50C 8003D90C 24060040 */   addiu     $a2, $zero, 0x40
    /* 3E510 8003D910 8E0E0004 */  lw         $t6, 0x4($s0)
  .L8003D914:
    /* 3E514 8003D914 3C02FFF3 */  lui        $v0, (0xFFF3FFFF >> 16)
    /* 3E518 8003D918 3442FFFF */  ori        $v0, $v0, (0xFFF3FFFF & 0xFFFF)
    /* 3E51C 8003D91C 01C27824 */  and        $t7, $t6, $v0
    /* 3E520 8003D920 AE0F0004 */  sw         $t7, 0x4($s0)
    /* 3E524 8003D924 9239001E */  lbu        $t9, 0x1E($s1)
    /* 3E528 8003D928 2403FCFF */  addiu      $v1, $zero, -0x301
    /* 3E52C 8003D92C 26100040 */  addiu      $s0, $s0, 0x40
    /* 3E530 8003D930 332E0003 */  andi       $t6, $t9, 0x3
    /* 3E534 8003D934 000EC480 */  sll        $t8, $t6, 18
    /* 3E538 8003D938 01F8C825 */  or         $t9, $t7, $t8
    /* 3E53C 8003D93C AE19FFC4 */  sw         $t9, -0x3C($s0)
    /* 3E540 8003D940 0323C024 */  and        $t8, $t9, $v1
    /* 3E544 8003D944 AE18FFC4 */  sw         $t8, -0x3C($s0)
    /* 3E548 8003D948 9239001C */  lbu        $t9, 0x1C($s1)
    /* 3E54C 8003D94C 332E0003 */  andi       $t6, $t9, 0x3
    /* 3E550 8003D950 000E7A00 */  sll        $t7, $t6, 8
    /* 3E554 8003D954 8E0EFFD4 */  lw         $t6, -0x2C($s0)
    /* 3E558 8003D958 030FC825 */  or         $t9, $t8, $t7
    /* 3E55C 8003D95C AE19FFC4 */  sw         $t9, -0x3C($s0)
    /* 3E560 8003D960 01C27824 */  and        $t7, $t6, $v0
    /* 3E564 8003D964 AE0FFFD4 */  sw         $t7, -0x2C($s0)
    /* 3E568 8003D968 9239001E */  lbu        $t9, 0x1E($s1)
    /* 3E56C 8003D96C 332E0003 */  andi       $t6, $t9, 0x3
    /* 3E570 8003D970 000EC480 */  sll        $t8, $t6, 18
    /* 3E574 8003D974 01F8C825 */  or         $t9, $t7, $t8
    /* 3E578 8003D978 AE19FFD4 */  sw         $t9, -0x2C($s0)
    /* 3E57C 8003D97C 0323C024 */  and        $t8, $t9, $v1
    /* 3E580 8003D980 AE18FFD4 */  sw         $t8, -0x2C($s0)
    /* 3E584 8003D984 9239001C */  lbu        $t9, 0x1C($s1)
    /* 3E588 8003D988 332E0003 */  andi       $t6, $t9, 0x3
    /* 3E58C 8003D98C 000E7A00 */  sll        $t7, $t6, 8
    /* 3E590 8003D990 8E0EFFE4 */  lw         $t6, -0x1C($s0)
    /* 3E594 8003D994 030FC825 */  or         $t9, $t8, $t7
    /* 3E598 8003D998 AE19FFD4 */  sw         $t9, -0x2C($s0)
    /* 3E59C 8003D99C 01C27824 */  and        $t7, $t6, $v0
    /* 3E5A0 8003D9A0 AE0FFFE4 */  sw         $t7, -0x1C($s0)
    /* 3E5A4 8003D9A4 9239001E */  lbu        $t9, 0x1E($s1)
    /* 3E5A8 8003D9A8 332E0003 */  andi       $t6, $t9, 0x3
    /* 3E5AC 8003D9AC 000EC480 */  sll        $t8, $t6, 18
    /* 3E5B0 8003D9B0 01F8C825 */  or         $t9, $t7, $t8
    /* 3E5B4 8003D9B4 AE19FFE4 */  sw         $t9, -0x1C($s0)
    /* 3E5B8 8003D9B8 0323C024 */  and        $t8, $t9, $v1
    /* 3E5BC 8003D9BC AE18FFE4 */  sw         $t8, -0x1C($s0)
    /* 3E5C0 8003D9C0 9239001C */  lbu        $t9, 0x1C($s1)
    /* 3E5C4 8003D9C4 332E0003 */  andi       $t6, $t9, 0x3
    /* 3E5C8 8003D9C8 000E7A00 */  sll        $t7, $t6, 8
    /* 3E5CC 8003D9CC 8E0EFFF4 */  lw         $t6, -0xC($s0)
    /* 3E5D0 8003D9D0 030FC825 */  or         $t9, $t8, $t7
    /* 3E5D4 8003D9D4 AE19FFE4 */  sw         $t9, -0x1C($s0)
    /* 3E5D8 8003D9D8 01C27824 */  and        $t7, $t6, $v0
    /* 3E5DC 8003D9DC AE0FFFF4 */  sw         $t7, -0xC($s0)
    /* 3E5E0 8003D9E0 9239001E */  lbu        $t9, 0x1E($s1)
    /* 3E5E4 8003D9E4 332E0003 */  andi       $t6, $t9, 0x3
    /* 3E5E8 8003D9E8 000EC480 */  sll        $t8, $t6, 18
    /* 3E5EC 8003D9EC 01F8C825 */  or         $t9, $t7, $t8
    /* 3E5F0 8003D9F0 AE19FFF4 */  sw         $t9, -0xC($s0)
    /* 3E5F4 8003D9F4 0323C024 */  and        $t8, $t9, $v1
    /* 3E5F8 8003D9F8 AE18FFF4 */  sw         $t8, -0xC($s0)
    /* 3E5FC 8003D9FC 9239001C */  lbu        $t9, 0x1C($s1)
    /* 3E600 8003DA00 332E0003 */  andi       $t6, $t9, 0x3
    /* 3E604 8003DA04 000E7A00 */  sll        $t7, $t6, 8
    /* 3E608 8003DA08 030FC825 */  or         $t9, $t8, $t7
    /* 3E60C 8003DA0C AE19FFF4 */  sw         $t9, -0xC($s0)
  .L8003DA10:
    /* 3E610 8003DA10 02001025 */  or         $v0, $s0, $zero
  .L8003DA14:
    /* 3E614 8003DA14 3C0EDF00 */  lui        $t6, (0xDF000000 >> 16)
    /* 3E618 8003DA18 AC4E0000 */  sw         $t6, 0x0($v0)
    /* 3E61C 8003DA1C AC400004 */  sw         $zero, 0x4($v0)
    /* 3E620 8003DA20 26100008 */  addiu      $s0, $s0, 0x8
    /* 3E624 8003DA24 8FB800B0 */  lw         $t8, 0xB0($sp)
    /* 3E628 8003DA28 AF100000 */  sw         $s0, 0x0($t8)
    /* 3E62C 8003DA2C 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 3E630 8003DA30 8FB00014 */  lw         $s0, 0x14($sp)
    /* 3E634 8003DA34 8FB10018 */  lw         $s1, 0x18($sp)
    /* 3E638 8003DA38 03E00008 */  jr         $ra
    /* 3E63C 8003DA3C 27BD00B0 */   addiu     $sp, $sp, 0xB0
endlabel texWriteLoadCommands

/* Counts a texture's users down and frees it with all its frames. */
glabel texFreeTexture
    /* 3E640 8003DA40 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 3E644 8003DA44 AFB50028 */  sw         $s5, 0x28($sp)
    /* 3E648 8003DA48 0080A825 */  or         $s5, $a0, $zero
    /* 3E64C 8003DA4C AFBF002C */  sw         $ra, 0x2C($sp)
    /* 3E650 8003DA50 AFB40024 */  sw         $s4, 0x24($sp)
    /* 3E654 8003DA54 AFB30020 */  sw         $s3, 0x20($sp)
    /* 3E658 8003DA58 AFB2001C */  sw         $s2, 0x1C($sp)
    /* 3E65C 8003DA5C AFB10018 */  sw         $s1, 0x18($sp)
    /* 3E660 8003DA60 AFB00014 */  sw         $s0, 0x14($sp)
    /* 3E664 8003DA64 52A00035 */  beql       $s5, $zero, .L8003DB3C
    /* 3E668 8003DA68 8FBF002C */   lw        $ra, 0x2C($sp)
    /* 3E66C 8003DA6C 92AE0005 */  lbu        $t6, 0x5($s5)
    /* 3E670 8003DA70 3C03800B */  lui        $v1, %hi(D_800B49B0)
    /* 3E674 8003DA74 25CFFFFF */  addiu      $t7, $t6, -0x1
    /* 3E678 8003DA78 31F800FF */  andi       $t8, $t7, 0xFF
    /* 3E67C 8003DA7C 1F00002E */  bgtz       $t8, .L8003DB38
    /* 3E680 8003DA80 A2AF0005 */   sb        $t7, 0x5($s5)
    /* 3E684 8003DA84 8C6349B0 */  lw         $v1, %lo(D_800B49B0)($v1)
    /* 3E688 8003DA88 00001025 */  or         $v0, $zero, $zero
    /* 3E68C 8003DA8C 3C04800B */  lui        $a0, %hi(D_800B49A8)
    /* 3E690 8003DA90 5860002A */  blezl      $v1, .L8003DB3C
    /* 3E694 8003DA94 8FBF002C */   lw        $ra, 0x2C($sp)
    /* 3E698 8003DA98 8C8449A8 */  lw         $a0, %lo(D_800B49A8)($a0)
    /* 3E69C 8003DA9C 00409025 */  or         $s2, $v0, $zero
  .L8003DAA0:
    /* 3E6A0 8003DAA0 0012C8C0 */  sll        $t9, $s2, 3
    /* 3E6A4 8003DAA4 00994021 */  addu       $t0, $a0, $t9
    /* 3E6A8 8003DAA8 8D090004 */  lw         $t1, 0x4($t0)
    /* 3E6AC 8003DAAC 03209025 */  or         $s2, $t9, $zero
    /* 3E6B0 8003DAB0 56A9001E */  bnel       $s5, $t1, .L8003DB2C
    /* 3E6B4 8003DAB4 24420001 */   addiu     $v0, $v0, 0x1
    /* 3E6B8 8003DAB8 8EB00014 */  lw         $s0, 0x14($s5)
    /* 3E6BC 8003DABC 3C14A000 */  lui        $s4, (0xA0000000 >> 16)
    /* 3E6C0 8003DAC0 3C138000 */  lui        $s3, (0x80000000 >> 16)
    /* 3E6C4 8003DAC4 1200000C */  beqz       $s0, .L8003DAF8
    /* 3E6C8 8003DAC8 0213082B */   sltu      $at, $s0, $s3
  .L8003DACC:
    /* 3E6CC 8003DACC 14200003 */  bnez       $at, .L8003DADC
    /* 3E6D0 8003DAD0 0214082B */   sltu      $at, $s0, $s4
    /* 3E6D4 8003DAD4 14200003 */  bnez       $at, .L8003DAE4
    /* 3E6D8 8003DAD8 02002025 */   or        $a0, $s0, $zero
  .L8003DADC:
    /* 3E6DC 8003DADC 10000004 */  b          .L8003DAF0
    /* 3E6E0 8003DAE0 00008025 */   or        $s0, $zero, $zero
  .L8003DAE4:
    /* 3E6E4 8003DAE4 0C005CBA */  jal        mmFree
    /* 3E6E8 8003DAE8 8E110014 */   lw        $s1, 0x14($s0)
    /* 3E6EC 8003DAEC 02208025 */  or         $s0, $s1, $zero
  .L8003DAF0:
    /* 3E6F0 8003DAF0 5600FFF6 */  bnel       $s0, $zero, .L8003DACC
    /* 3E6F4 8003DAF4 0213082B */   sltu      $at, $s0, $s3
  .L8003DAF8:
    /* 3E6F8 8003DAF8 0C005CBA */  jal        mmFree
    /* 3E6FC 8003DAFC 02A02025 */   or        $a0, $s5, $zero
    /* 3E700 8003DB00 3C02800B */  lui        $v0, %hi(D_800B49A8)
    /* 3E704 8003DB04 244249A8 */  addiu      $v0, $v0, %lo(D_800B49A8)
    /* 3E708 8003DB08 8C4A0000 */  lw         $t2, 0x0($v0)
    /* 3E70C 8003DB0C 2403FFFF */  addiu      $v1, $zero, -0x1
    /* 3E710 8003DB10 01525821 */  addu       $t3, $t2, $s2
    /* 3E714 8003DB14 AD630000 */  sw         $v1, 0x0($t3)
    /* 3E718 8003DB18 8C4C0000 */  lw         $t4, 0x0($v0)
    /* 3E71C 8003DB1C 01926821 */  addu       $t5, $t4, $s2
    /* 3E720 8003DB20 10000005 */  b          .L8003DB38
    /* 3E724 8003DB24 ADA30004 */   sw        $v1, 0x4($t5)
    /* 3E728 8003DB28 24420001 */  addiu      $v0, $v0, 0x1
  .L8003DB2C:
    /* 3E72C 8003DB2C 0043082A */  slt        $at, $v0, $v1
    /* 3E730 8003DB30 5420FFDB */  bnel       $at, $zero, .L8003DAA0
    /* 3E734 8003DB34 00409025 */   or        $s2, $v0, $zero
  .L8003DB38:
    /* 3E738 8003DB38 8FBF002C */  lw         $ra, 0x2C($sp)
  .L8003DB3C:
    /* 3E73C 8003DB3C 8FB00014 */  lw         $s0, 0x14($sp)
    /* 3E740 8003DB40 8FB10018 */  lw         $s1, 0x18($sp)
    /* 3E744 8003DB44 8FB2001C */  lw         $s2, 0x1C($sp)
    /* 3E748 8003DB48 8FB30020 */  lw         $s3, 0x20($sp)
    /* 3E74C 8003DB4C 8FB40024 */  lw         $s4, 0x24($sp)
    /* 3E750 8003DB50 8FB50028 */  lw         $s5, 0x28($sp)
    /* 3E754 8003DB54 03E00008 */  jr         $ra
    /* 3E758 8003DB58 27BD0030 */   addiu     $sp, $sp, 0x30
endlabel texFreeTexture

/* forgets which texture and modes were set last */
glabel texResetState
    /* 3E75C 8003DB5C 3C018009 */  lui        $at, %hi(D_80092A48)
    /* 3E760 8003DB60 AC202A48 */  sw         $zero, %lo(D_80092A48)($at)
    /* 3E764 8003DB64 3C01800B */  lui        $at, %hi(D_800B49C4)
    /* 3E768 8003DB68 AC2049C4 */  sw         $zero, %lo(D_800B49C4)($at)
    /* 3E76C 8003DB6C 3C01800B */  lui        $at, %hi(D_800B49C8)
    /* 3E770 8003DB70 AC2049C8 */  sw         $zero, %lo(D_800B49C8)($at)
    /* 3E774 8003DB74 03E00008 */  jr         $ra
    /* 3E778 8003DB78 00000000 */   nop
endlabel texResetState

/* keeps the texture state aside */
glabel texSaveState
    /* 3E77C 8003DB7C 3C028009 */  lui        $v0, %hi(D_80092A48)
    /* 3E780 8003DB80 3C03800B */  lui        $v1, %hi(D_800B49C4)
    /* 3E784 8003DB84 3C04800B */  lui        $a0, %hi(D_800B49C8)
    /* 3E788 8003DB88 248449C8 */  addiu      $a0, $a0, %lo(D_800B49C8)
    /* 3E78C 8003DB8C 246349C4 */  addiu      $v1, $v1, %lo(D_800B49C4)
    /* 3E790 8003DB90 24422A48 */  addiu      $v0, $v0, %lo(D_80092A48)
    /* 3E794 8003DB94 8C4E0000 */  lw         $t6, 0x0($v0)
    /* 3E798 8003DB98 3C01800B */  lui        $at, %hi(D_800B49D4)
    /* 3E79C 8003DB9C AC2E49D4 */  sw         $t6, %lo(D_800B49D4)($at)
    /* 3E7A0 8003DBA0 8C6F0000 */  lw         $t7, 0x0($v1)
    /* 3E7A4 8003DBA4 3C01800B */  lui        $at, %hi(D_800B49CC)
    /* 3E7A8 8003DBA8 AC2F49CC */  sw         $t7, %lo(D_800B49CC)($at)
    /* 3E7AC 8003DBAC 8C980000 */  lw         $t8, 0x0($a0)
    /* 3E7B0 8003DBB0 3C01800B */  lui        $at, %hi(D_800B49D0)
    /* 3E7B4 8003DBB4 AC3849D0 */  sw         $t8, %lo(D_800B49D0)($at)
    /* 3E7B8 8003DBB8 AC400000 */  sw         $zero, 0x0($v0)
    /* 3E7BC 8003DBBC AC600000 */  sw         $zero, 0x0($v1)
    /* 3E7C0 8003DBC0 AC800000 */  sw         $zero, 0x0($a0)
    /* 3E7C4 8003DBC4 03E00008 */  jr         $ra
    /* 3E7C8 8003DBC8 00000000 */   nop
endlabel texSaveState

/* puts the state kept by texSaveState back */
glabel texRestoreState
    /* 3E7CC 8003DBCC 3C0E800B */  lui        $t6, %hi(D_800B49D4)
    /* 3E7D0 8003DBD0 8DCE49D4 */  lw         $t6, %lo(D_800B49D4)($t6)
    /* 3E7D4 8003DBD4 3C0F800B */  lui        $t7, %hi(D_800B49CC)
    /* 3E7D8 8003DBD8 8DEF49CC */  lw         $t7, %lo(D_800B49CC)($t7)
    /* 3E7DC 8003DBDC 3C018009 */  lui        $at, %hi(D_80092A48)
    /* 3E7E0 8003DBE0 3C18800B */  lui        $t8, %hi(D_800B49D0)
    /* 3E7E4 8003DBE4 AC2E2A48 */  sw         $t6, %lo(D_80092A48)($at)
    /* 3E7E8 8003DBE8 8F1849D0 */  lw         $t8, %lo(D_800B49D0)($t8)
    /* 3E7EC 8003DBEC 3C01800B */  lui        $at, %hi(D_800B49C4)
    /* 3E7F0 8003DBF0 AC2F49C4 */  sw         $t7, %lo(D_800B49C4)($at)
    /* 3E7F4 8003DBF4 3C01800B */  lui        $at, %hi(D_800B49C8)
    /* 3E7F8 8003DBF8 AC3849C8 */  sw         $t8, %lo(D_800B49C8)($at)
    /* 3E7FC 8003DBFC 03E00008 */  jr         $ra
    /* 3E800 8003DC00 00000000 */   nop
endlabel texRestoreState

/* Display list set-up for a texture of a map block, by the shape's flags. */
glabel texSetupBlock
    /* 3E804 8003DC04 27BDFF78 */  addiu      $sp, $sp, -0x88
    /* 3E808 8003DC08 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 3E80C 8003DC0C AFA40088 */  sw         $a0, 0x88($sp)
    /* 3E810 8003DC10 AFA5008C */  sw         $a1, 0x8C($sp)
    /* 3E814 8003DC14 AFA60090 */  sw         $a2, 0x90($sp)
    /* 3E818 8003DC18 AFA70094 */  sw         $a3, 0x94($sp)
    /* 3E81C 8003DC1C 8FAE0088 */  lw         $t6, 0x88($sp)
    /* 3E820 8003DC20 8FB8009C */  lw         $t8, 0x9C($sp)
    /* 3E824 8003DC24 3C01800B */  lui        $at, %hi(D_800B49D8)
    /* 3E828 8003DC28 8DCF0000 */  lw         $t7, 0x0($t6)
    /* 3E82C 8003DC2C 33190002 */  andi       $t9, $t8, 0x2
    /* 3E830 8003DC30 AC2049D8 */  sw         $zero, %lo(D_800B49D8)($at)
    /* 3E834 8003DC34 13200092 */  beqz       $t9, .L8003DE80
    /* 3E838 8003DC38 AFAF0054 */   sw        $t7, 0x54($sp)
    /* 3E83C 8003DC3C 8FAB008C */  lw         $t3, 0x8C($sp)
    /* 3E840 8003DC40 3C01800B */  lui        $at, %hi(D_800B49DC)
    /* 3E844 8003DC44 A02049DC */  sb         $zero, %lo(D_800B49DC)($at)
    /* 3E848 8003DC48 11600088 */  beqz       $t3, .L8003DE6C
    /* 3E84C 8003DC4C 00004025 */   or        $t0, $zero, $zero
    /* 3E850 8003DC50 8FA50094 */  lw         $a1, 0x94($sp)
    /* 3E854 8003DC54 9562000C */  lhu        $v0, 0xC($t3)
    /* 3E858 8003DC58 8FAD008C */  lw         $t5, 0x8C($sp)
    /* 3E85C 8003DC5C 00056403 */  sra        $t4, $a1, 16
    /* 3E860 8003DC60 10400003 */  beqz       $v0, .L8003DC70
    /* 3E864 8003DC64 01802825 */   or        $a1, $t4, $zero
    /* 3E868 8003DC68 10000002 */  b          .L8003DC74
    /* 3E86C 8003DC6C 00023203 */   sra       $a2, $v0, 8
  .L8003DC70:
    /* 3E870 8003DC70 00003025 */  or         $a2, $zero, $zero
  .L8003DC74:
    /* 3E874 8003DC74 28C10002 */  slti       $at, $a2, 0x2
    /* 3E878 8003DC78 01A03825 */  or         $a3, $t5, $zero
    /* 3E87C 8003DC7C 14200037 */  bnez       $at, .L8003DD5C
    /* 3E880 8003DC80 01A04025 */   or        $t0, $t5, $zero
    /* 3E884 8003DC84 00A6082A */  slt        $at, $a1, $a2
    /* 3E888 8003DC88 10200034 */  beqz       $at, .L8003DD5C
    /* 3E88C 8003DC8C 01A01825 */   or        $v1, $t5, $zero
    /* 3E890 8003DC90 18A00008 */  blez       $a1, .L8003DCB4
    /* 3E894 8003DC94 00001025 */   or        $v0, $zero, $zero
    /* 3E898 8003DC98 11A00006 */  beqz       $t5, .L8003DCB4
    /* 3E89C 8003DC9C 24420001 */   addiu     $v0, $v0, 0x1
  .L8003DCA0:
    /* 3E8A0 8003DCA0 0045082A */  slt        $at, $v0, $a1
    /* 3E8A4 8003DCA4 10200003 */  beqz       $at, .L8003DCB4
    /* 3E8A8 8003DCA8 8C630014 */   lw        $v1, 0x14($v1)
    /* 3E8AC 8003DCAC 5460FFFC */  bnel       $v1, $zero, .L8003DCA0
    /* 3E8B0 8003DCB0 24420001 */   addiu     $v0, $v0, 0x1
  .L8003DCB4:
    /* 3E8B4 8003DCB4 10600002 */  beqz       $v1, .L8003DCC0
    /* 3E8B8 8003DCB8 8FAE0090 */   lw        $t6, 0x90($sp)
    /* 3E8BC 8003DCBC 00603825 */  or         $a3, $v1, $zero
  .L8003DCC0:
    /* 3E8C0 8003DCC0 31CF0040 */  andi       $t7, $t6, 0x40
    /* 3E8C4 8003DCC4 11E00024 */  beqz       $t7, .L8003DD58
    /* 3E8C8 8003DCC8 8FA3008C */   lw        $v1, 0x8C($sp)
    /* 3E8CC 8003DCCC 000EC300 */  sll        $t8, $t6, 12
    /* 3E8D0 8003DCD0 0701000A */  bgez       $t8, .L8003DCFC
    /* 3E8D4 8003DCD4 00001025 */   or        $v0, $zero, $zero
    /* 3E8D8 8003DCD8 24A4FFFF */  addiu      $a0, $a1, -0x1
    /* 3E8DC 8003DCDC 04810011 */  bgez       $a0, .L8003DD24
    /* 3E8E0 8003DCE0 000ECB40 */   sll       $t9, $t6, 13
    /* 3E8E4 8003DCE4 07210003 */  bgez       $t9, .L8003DCF4
    /* 3E8E8 8003DCE8 00000000 */   nop
    /* 3E8EC 8003DCEC 1000000D */  b          .L8003DD24
    /* 3E8F0 8003DCF0 24840002 */   addiu     $a0, $a0, 0x2
  .L8003DCF4:
    /* 3E8F4 8003DCF4 1000000B */  b          .L8003DD24
    /* 3E8F8 8003DCF8 00002025 */   or        $a0, $zero, $zero
  .L8003DCFC:
    /* 3E8FC 8003DCFC 24A40001 */  addiu      $a0, $a1, 0x1
    /* 3E900 8003DD00 0086082A */  slt        $at, $a0, $a2
    /* 3E904 8003DD04 14200007 */  bnez       $at, .L8003DD24
    /* 3E908 8003DD08 8FAC0090 */   lw        $t4, 0x90($sp)
    /* 3E90C 8003DD0C 000C5B40 */  sll        $t3, $t4, 13
    /* 3E910 8003DD10 05630004 */  bgezl      $t3, .L8003DD24
    /* 3E914 8003DD14 24C4FFFF */   addiu     $a0, $a2, -0x1
    /* 3E918 8003DD18 10000002 */  b          .L8003DD24
    /* 3E91C 8003DD1C 2484FFFE */   addiu     $a0, $a0, -0x2
    /* 3E920 8003DD20 24C4FFFF */  addiu      $a0, $a2, -0x1
  .L8003DD24:
    /* 3E924 8003DD24 18800008 */  blez       $a0, .L8003DD48
    /* 3E928 8003DD28 8FAD008C */   lw        $t5, 0x8C($sp)
    /* 3E92C 8003DD2C 11A00006 */  beqz       $t5, .L8003DD48
    /* 3E930 8003DD30 24420001 */   addiu     $v0, $v0, 0x1
  .L8003DD34:
    /* 3E934 8003DD34 0044082A */  slt        $at, $v0, $a0
    /* 3E938 8003DD38 10200003 */  beqz       $at, .L8003DD48
    /* 3E93C 8003DD3C 8C630014 */   lw        $v1, 0x14($v1)
    /* 3E940 8003DD40 5460FFFC */  bnel       $v1, $zero, .L8003DD34
    /* 3E944 8003DD44 24420001 */   addiu     $v0, $v0, 0x1
  .L8003DD48:
    /* 3E948 8003DD48 50600005 */  beql       $v1, $zero, .L8003DD60
    /* 3E94C 8003DD4C 8FAF008C */   lw        $t7, 0x8C($sp)
    /* 3E950 8003DD50 10000002 */  b          .L8003DD5C
    /* 3E954 8003DD54 00604025 */   or        $t0, $v1, $zero
  .L8003DD58:
    /* 3E958 8003DD58 00E04025 */  or         $t0, $a3, $zero
  .L8003DD5C:
    /* 3E95C 8003DD5C 8FAF008C */  lw         $t7, 0x8C($sp)
  .L8003DD60:
    /* 3E960 8003DD60 3C04800B */  lui        $a0, %hi(D_800B49C4)
    /* 3E964 8003DD64 8FB90090 */  lw         $t9, 0x90($sp)
    /* 3E968 8003DD68 85E20006 */  lh         $v0, 0x6($t7)
    /* 3E96C 8003DD6C 248449C4 */  addiu      $a0, $a0, %lo(D_800B49C4)
    /* 3E970 8003DD70 8C8B0000 */  lw         $t3, 0x0($a0)
    /* 3E974 8003DD74 3043FEBF */  andi       $v1, $v0, 0xFEBF
    /* 3E978 8003DD78 0003C400 */  sll        $t8, $v1, 16
    /* 3E97C 8003DD7C 00187403 */  sra        $t6, $t8, 16
    /* 3E980 8003DD80 032E6025 */  or         $t4, $t9, $t6
    /* 3E984 8003DD84 14EB0008 */  bne        $a3, $t3, .L8003DDA8
    /* 3E988 8003DD88 AFAC0090 */   sw        $t4, 0x90($sp)
    /* 3E98C 8003DD8C 3C0D800B */  lui        $t5, %hi(D_800B49C8)
    /* 3E990 8003DD90 8DAD49C8 */  lw         $t5, %lo(D_800B49C8)($t5)
    /* 3E994 8003DD94 8FAF0098 */  lw         $t7, 0x98($sp)
    /* 3E998 8003DD98 550D0004 */  bnel       $t0, $t5, .L8003DDAC
    /* 3E99C 8003DD9C AC870000 */   sw        $a3, 0x0($a0)
    /* 3E9A0 8003DDA0 51E00029 */  beql       $t7, $zero, .L8003DE48
    /* 3E9A4 8003DDA4 8FB9008C */   lw        $t9, 0x8C($sp)
  .L8003DDA8:
    /* 3E9A8 8003DDA8 AC870000 */  sw         $a3, 0x0($a0)
  .L8003DDAC:
    /* 3E9AC 8003DDAC 3C01800B */  lui        $at, %hi(D_800B49C8)
    /* 3E9B0 8003DDB0 AC2849C8 */  sw         $t0, %lo(D_800B49C8)($at)
    /* 3E9B4 8003DDB4 3C09DE00 */  lui        $t1, (0xDE000000 >> 16)
    /* 3E9B8 8003DDB8 3C0A8000 */  lui        $t2, (0x80000000 >> 16)
    /* 3E9BC 8003DDBC 8CE30008 */  lw         $v1, 0x8($a3)
    /* 3E9C0 8003DDC0 8FB80054 */  lw         $t8, 0x54($sp)
    /* 3E9C4 8003DDC4 006AC821 */  addu       $t9, $v1, $t2
    /* 3E9C8 8003DDC8 270E0008 */  addiu      $t6, $t8, 0x8
    /* 3E9CC 8003DDCC AFAE0054 */  sw         $t6, 0x54($sp)
    /* 3E9D0 8003DDD0 AF190004 */  sw         $t9, 0x4($t8)
    /* 3E9D4 8003DDD4 AF090000 */  sw         $t1, 0x0($t8)
    /* 3E9D8 8003DDD8 8FAC008C */  lw         $t4, 0x8C($sp)
    /* 3E9DC 8003DDDC 858B0006 */  lh         $t3, 0x6($t4)
    /* 3E9E0 8003DDE0 8FAF0090 */  lw         $t7, 0x90($sp)
    /* 3E9E4 8003DDE4 316D0040 */  andi       $t5, $t3, 0x40
    /* 3E9E8 8003DDE8 11A00011 */  beqz       $t5, .L8003DE30
    /* 3E9EC 8003DDEC 31F80040 */   andi      $t8, $t7, 0x40
    /* 3E9F0 8003DDF0 1300000F */  beqz       $t8, .L8003DE30
    /* 3E9F4 8003DDF4 8FAE0054 */   lw        $t6, 0x54($sp)
    /* 3E9F8 8003DDF8 8D030008 */  lw         $v1, 0x8($t0)
    /* 3E9FC 8003DDFC 25D90008 */  addiu      $t9, $t6, 0x8
    /* 3EA00 8003DE00 AFB90054 */  sw         $t9, 0x54($sp)
    /* 3EA04 8003DE04 006A6021 */  addu       $t4, $v1, $t2
    /* 3EA08 8003DE08 ADCC0004 */  sw         $t4, 0x4($t6)
    /* 3EA0C 8003DE0C ADC90000 */  sw         $t1, 0x0($t6)
    /* 3EA10 8003DE10 8FAB0094 */  lw         $t3, 0x94($sp)
    /* 3EA14 8003DE14 27A40054 */  addiu      $a0, $sp, 0x54
    /* 3EA18 8003DE18 AFA00010 */  sw         $zero, 0x10($sp)
    /* 3EA1C 8003DE1C 000B6A03 */  sra        $t5, $t3, 8
    /* 3EA20 8003DE20 31A500FF */  andi       $a1, $t5, 0xFF
    /* 3EA24 8003DE24 30A600FF */  andi       $a2, $a1, 0xFF
    /* 3EA28 8003DE28 0C010568 */  jal        dlSetEnvColourAlways
    /* 3EA2C 8003DE2C 30A700FF */   andi      $a3, $a1, 0xFF
  .L8003DE30:
    /* 3EA30 8003DE30 8FAE008C */  lw         $t6, 0x8C($sp)
    /* 3EA34 8003DE34 24180001 */  addiu      $t8, $zero, 0x1
    /* 3EA38 8003DE38 3C01800B */  lui        $at, %hi(D_800B49DC)
    /* 3EA3C 8003DE3C A03849DC */  sb         $t8, %lo(D_800B49DC)($at)
    /* 3EA40 8003DE40 85C20006 */  lh         $v0, 0x6($t6)
    /* 3EA44 8003DE44 8FB9008C */  lw         $t9, 0x8C($sp)
  .L8003DE48:
    /* 3EA48 8003DE48 3C078009 */  lui        $a3, %hi(D_80092540)
    /* 3EA4C 8003DE4C 30450100 */  andi       $a1, $v0, 0x100
    /* 3EA50 8003DE50 93280002 */  lbu        $t0, 0x2($t9)
    /* 3EA54 8003DE54 24040001 */  addiu      $a0, $zero, 0x1
    /* 3EA58 8003DE58 24E72540 */  addiu      $a3, $a3, %lo(D_80092540)
    /* 3EA5C 8003DE5C 310C000F */  andi       $t4, $t0, 0xF
    /* 3EA60 8003DE60 398B0007 */  xori       $t3, $t4, 0x7
    /* 3EA64 8003DE64 1000001D */  b          .L8003DEDC
    /* 3EA68 8003DE68 2D680001 */   sltiu     $t0, $t3, 0x1
  .L8003DE6C:
    /* 3EA6C 8003DE6C 3C078009 */  lui        $a3, %hi(D_800927A0)
    /* 3EA70 8003DE70 00002825 */  or         $a1, $zero, $zero
    /* 3EA74 8003DE74 00002025 */  or         $a0, $zero, $zero
    /* 3EA78 8003DE78 10000018 */  b          .L8003DEDC
    /* 3EA7C 8003DE7C 24E727A0 */   addiu     $a3, $a3, %lo(D_800927A0)
  .L8003DE80:
    /* 3EA80 8003DE80 8FAD008C */  lw         $t5, 0x8C($sp)
    /* 3EA84 8003DE84 00004025 */  or         $t0, $zero, $zero
    /* 3EA88 8003DE88 00002825 */  or         $a1, $zero, $zero
    /* 3EA8C 8003DE8C 11A00011 */  beqz       $t5, .L8003DED4
    /* 3EA90 8003DE90 00002025 */   or        $a0, $zero, $zero
    /* 3EA94 8003DE94 85A20006 */  lh         $v0, 0x6($t5)
    /* 3EA98 8003DE98 8FAE0090 */  lw         $t6, 0x90($sp)
    /* 3EA9C 8003DE9C 3C078009 */  lui        $a3, %hi(D_80092540)
    /* 3EAA0 8003DEA0 3043FEBF */  andi       $v1, $v0, 0xFEBF
    /* 3EAA4 8003DEA4 00037C00 */  sll        $t7, $v1, 16
    /* 3EAA8 8003DEA8 000FC403 */  sra        $t8, $t7, 16
    /* 3EAAC 8003DEAC 01D8C825 */  or         $t9, $t6, $t8
    /* 3EAB0 8003DEB0 AFB90090 */  sw         $t9, 0x90($sp)
    /* 3EAB4 8003DEB4 91A80002 */  lbu        $t0, 0x2($t5)
    /* 3EAB8 8003DEB8 24040001 */  addiu      $a0, $zero, 0x1
    /* 3EABC 8003DEBC 24E72540 */  addiu      $a3, $a3, %lo(D_80092540)
    /* 3EAC0 8003DEC0 310C000F */  andi       $t4, $t0, 0xF
    /* 3EAC4 8003DEC4 398B0007 */  xori       $t3, $t4, 0x7
    /* 3EAC8 8003DEC8 2D680001 */  sltiu      $t0, $t3, 0x1
    /* 3EACC 8003DECC 10000003 */  b          .L8003DEDC
    /* 3EAD0 8003DED0 30450100 */   andi      $a1, $v0, 0x100
  .L8003DED4:
    /* 3EAD4 8003DED4 3C078009 */  lui        $a3, %hi(D_800927A0)
    /* 3EAD8 8003DED8 24E727A0 */  addiu      $a3, $a3, %lo(D_800927A0)
  .L8003DEDC:
    /* 3EADC 8003DEDC 8FAF009C */  lw         $t7, 0x9C($sp)
    /* 3EAE0 8003DEE0 3C198009 */  lui        $t9, %hi(D_80092A48)
    /* 3EAE4 8003DEE4 31F80001 */  andi       $t8, $t7, 0x1
    /* 3EAE8 8003DEE8 530000A2 */  beql       $t8, $zero, .L8003E174
    /* 3EAEC 8003DEEC 8FAD0054 */   lw        $t5, 0x54($sp)
    /* 3EAF0 8003DEF0 8F392A48 */  lw         $t9, %lo(D_80092A48)($t9)
    /* 3EAF4 8003DEF4 8FAE0090 */  lw         $t6, 0x90($sp)
    /* 3EAF8 8003DEF8 3C010001 */  lui        $at, (0x10000 >> 16)
    /* 3EAFC 8003DEFC 03206827 */  not        $t5, $t9
    /* 3EB00 8003DF00 01CD6024 */  and        $t4, $t6, $t5
    /* 3EB04 8003DF04 31830070 */  andi       $v1, $t4, 0x70
    /* 3EB08 8003DF08 00031103 */  sra        $v0, $v1, 4
    /* 3EB0C 8003DF0C AFAC0090 */  sw         $t4, 0x90($sp)
    /* 3EB10 8003DF10 10800025 */  beqz       $a0, .L8003DFA8
    /* 3EB14 8003DF14 00401825 */   or        $v1, $v0, $zero
    /* 3EB18 8003DF18 318F0400 */  andi       $t7, $t4, 0x400
    /* 3EB1C 8003DF1C 11E00007 */  beqz       $t7, .L8003DF3C
    /* 3EB20 8003DF20 8FB80090 */   lw        $t8, 0x90($sp)
    /* 3EB24 8003DF24 10A00003 */  beqz       $a1, .L8003DF34
    /* 3EB28 8003DF28 00000000 */   nop
    /* 3EB2C 8003DF2C 1000001E */  b          .L8003DFA8
    /* 3EB30 8003DF30 24020023 */   addiu     $v0, $zero, 0x23
  .L8003DF34:
    /* 3EB34 8003DF34 1000001C */  b          .L8003DFA8
    /* 3EB38 8003DF38 24020022 */   addiu     $v0, $zero, 0x22
  .L8003DF3C:
    /* 3EB3C 8003DF3C 0018CAC0 */  sll        $t9, $t8, 11
    /* 3EB40 8003DF40 07210003 */  bgez       $t9, .L8003DF50
    /* 3EB44 8003DF44 8FAE0090 */   lw        $t6, 0x90($sp)
    /* 3EB48 8003DF48 10000017 */  b          .L8003DFA8
    /* 3EB4C 8003DF4C 24620008 */   addiu     $v0, $v1, 0x8
  .L8003DF50:
    /* 3EB50 8003DF50 31CD0080 */  andi       $t5, $t6, 0x80
    /* 3EB54 8003DF54 11A00003 */  beqz       $t5, .L8003DF64
    /* 3EB58 8003DF58 8FAB0090 */   lw        $t3, 0x90($sp)
    /* 3EB5C 8003DF5C 10000012 */  b          .L8003DFA8
    /* 3EB60 8003DF60 24620010 */   addiu     $v0, $v1, 0x10
  .L8003DF64:
    /* 3EB64 8003DF64 000B6040 */  sll        $t4, $t3, 1
    /* 3EB68 8003DF68 05810003 */  bgez       $t4, .L8003DF78
    /* 3EB6C 8003DF6C 8FAF0090 */   lw        $t7, 0x90($sp)
    /* 3EB70 8003DF70 1000000D */  b          .L8003DFA8
    /* 3EB74 8003DF74 24020025 */   addiu     $v0, $zero, 0x25
  .L8003DF78:
    /* 3EB78 8003DF78 31F80200 */  andi       $t8, $t7, 0x200
    /* 3EB7C 8003DF7C 13000007 */  beqz       $t8, .L8003DF9C
    /* 3EB80 8003DF80 00000000 */   nop
    /* 3EB84 8003DF84 10A00003 */  beqz       $a1, .L8003DF94
    /* 3EB88 8003DF88 00000000 */   nop
    /* 3EB8C 8003DF8C 10000006 */  b          .L8003DFA8
    /* 3EB90 8003DF90 24020021 */   addiu     $v0, $zero, 0x21
  .L8003DF94:
    /* 3EB94 8003DF94 10000004 */  b          .L8003DFA8
    /* 3EB98 8003DF98 24620018 */   addiu     $v0, $v1, 0x18
  .L8003DF9C:
    /* 3EB9C 8003DF9C 50A00003 */  beql       $a1, $zero, .L8003DFAC
    /* 3EBA0 8003DFA0 0002C900 */   sll       $t9, $v0, 4
    /* 3EBA4 8003DFA4 24020020 */  addiu      $v0, $zero, 0x20
  .L8003DFA8:
    /* 3EBA8 8003DFA8 0002C900 */  sll        $t9, $v0, 4
  .L8003DFAC:
    /* 3EBAC 8003DFAC 00F92821 */  addu       $a1, $a3, $t9
    /* 3EBB0 8003DFB0 8CAD0008 */  lw         $t5, 0x8($a1)
    /* 3EBB4 8003DFB4 8FAE0090 */  lw         $t6, 0x90($sp)
    /* 3EBB8 8003DFB8 8CAC000C */  lw         $t4, 0xC($a1)
    /* 3EBBC 8003DFBC 3C030020 */  lui        $v1, (0x200004 >> 16)
    /* 3EBC0 8003DFC0 01CD5824 */  and        $t3, $t6, $t5
    /* 3EBC4 8003DFC4 018B3025 */  or         $a2, $t4, $t3
    /* 3EBC8 8003DFC8 30CF0002 */  andi       $t7, $a2, 0x2
    /* 3EBCC 8003DFCC 11E00003 */  beqz       $t7, .L8003DFDC
    /* 3EBD0 8003DFD0 34630004 */   ori       $v1, $v1, (0x200004 & 0xFFFF)
    /* 3EBD4 8003DFD4 3C030020 */  lui        $v1, (0x200005 >> 16)
    /* 3EBD8 8003DFD8 34630005 */  ori        $v1, $v1, (0x200005 & 0xFFFF)
  .L8003DFDC:
    /* 3EBDC 8003DFDC 30D80008 */  andi       $t8, $a2, 0x8
    /* 3EBE0 8003DFE0 13000003 */  beqz       $t8, .L8003DFF0
    /* 3EBE4 8003DFE4 8FAE0090 */   lw        $t6, 0x90($sp)
    /* 3EBE8 8003DFE8 0061C825 */  or         $t9, $v1, $at
    /* 3EBEC 8003DFEC 03201825 */  or         $v1, $t9, $zero
  .L8003DFF0:
    /* 3EBF0 8003DFF0 000E6800 */  sll        $t5, $t6, 0
    /* 3EBF4 8003DFF4 05A00003 */  bltz       $t5, .L8003E004
    /* 3EBF8 8003DFF8 8FA7009C */   lw        $a3, 0x9C($sp)
    /* 3EBFC 8003DFFC 346C0400 */  ori        $t4, $v1, 0x400
    /* 3EC00 8003E000 01801825 */  or         $v1, $t4, $zero
  .L8003E004:
    /* 3EC04 8003E004 30EB0004 */  andi       $t3, $a3, 0x4
    /* 3EC08 8003E008 11600009 */  beqz       $t3, .L8003E030
    /* 3EC0C 8003E00C 01603825 */   or        $a3, $t3, $zero
    /* 3EC10 8003E010 8FAF0054 */  lw         $t7, 0x54($sp)
    /* 3EC14 8003E014 3C19D900 */  lui        $t9, (0xD9000000 >> 16)
    /* 3EC18 8003E018 25F80008 */  addiu      $t8, $t7, 0x8
    /* 3EC1C 8003E01C AFB80054 */  sw         $t8, 0x54($sp)
    /* 3EC20 8003E020 ADE30004 */  sw         $v1, 0x4($t7)
    /* 3EC24 8003E024 ADF90000 */  sw         $t9, 0x0($t7)
    /* 3EC28 8003E028 10000010 */  b          .L8003E06C
    /* 3EC2C 8003E02C 8CAB0000 */   lw        $t3, 0x0($a1)
  .L8003E030:
    /* 3EC30 8003E030 8FAE0054 */  lw         $t6, 0x54($sp)
    /* 3EC34 8003E034 3C0DD900 */  lui        $t5, (0xD9000000 >> 16)
    /* 3EC38 8003E038 27A40054 */  addiu      $a0, $sp, 0x54
    /* 3EC3C 8003E03C ADCD0000 */  sw         $t5, 0x0($t6)
    /* 3EC40 8003E040 ADC30004 */  sw         $v1, 0x4($t6)
    /* 3EC44 8003E044 AFA50028 */  sw         $a1, 0x28($sp)
    /* 3EC48 8003E048 AFA6007C */  sw         $a2, 0x7C($sp)
    /* 3EC4C 8003E04C AFA70024 */  sw         $a3, 0x24($sp)
    /* 3EC50 8003E050 0C010484 */  jal        dlSetGeometryMode
    /* 3EC54 8003E054 AFA80048 */   sw        $t0, 0x48($sp)
    /* 3EC58 8003E058 8FA50028 */  lw         $a1, 0x28($sp)
    /* 3EC5C 8003E05C 8FA6007C */  lw         $a2, 0x7C($sp)
    /* 3EC60 8003E060 8FA70024 */  lw         $a3, 0x24($sp)
    /* 3EC64 8003E064 8FA80048 */  lw         $t0, 0x48($sp)
    /* 3EC68 8003E068 8CAB0000 */  lw         $t3, 0x0($a1)
  .L8003E06C:
    /* 3EC6C 8003E06C 000610C3 */  sra        $v0, $a2, 3
    /* 3EC70 8003E070 000260C0 */  sll        $t4, $v0, 3
    /* 3EC74 8003E074 016C7821 */  addu       $t7, $t3, $t4
    /* 3EC78 8003E078 8DF80000 */  lw         $t8, 0x0($t7)
    /* 3EC7C 8003E07C 8FB90054 */  lw         $t9, 0x54($sp)
    /* 3EC80 8003E080 27A40054 */  addiu      $a0, $sp, 0x54
    /* 3EC84 8003E084 AF380000 */  sw         $t8, 0x0($t9)
    /* 3EC88 8003E088 8CAD0000 */  lw         $t5, 0x0($a1)
    /* 3EC8C 8003E08C 8FAB0054 */  lw         $t3, 0x54($sp)
    /* 3EC90 8003E090 01AC7021 */  addu       $t6, $t5, $t4
    /* 3EC94 8003E094 8DCC0004 */  lw         $t4, 0x4($t6)
    /* 3EC98 8003E098 14E0000B */  bnez       $a3, .L8003E0C8
    /* 3EC9C 8003E09C AD6C0004 */   sw        $t4, 0x4($t3)
    /* 3ECA0 8003E0A0 AFA50028 */  sw         $a1, 0x28($sp)
    /* 3ECA4 8003E0A4 AFA6007C */  sw         $a2, 0x7C($sp)
    /* 3ECA8 8003E0A8 AFA70024 */  sw         $a3, 0x24($sp)
    /* 3ECAC 8003E0AC 0C010410 */  jal        dlSetCombine
    /* 3ECB0 8003E0B0 AFA80048 */   sw        $t0, 0x48($sp)
    /* 3ECB4 8003E0B4 8FA50028 */  lw         $a1, 0x28($sp)
    /* 3ECB8 8003E0B8 8FA6007C */  lw         $a2, 0x7C($sp)
    /* 3ECBC 8003E0BC 8FA70024 */  lw         $a3, 0x24($sp)
    /* 3ECC0 8003E0C0 10000004 */  b          .L8003E0D4
    /* 3ECC4 8003E0C4 8FA80048 */   lw        $t0, 0x48($sp)
  .L8003E0C8:
    /* 3ECC8 8003E0C8 8FAF0054 */  lw         $t7, 0x54($sp)
    /* 3ECCC 8003E0CC 25F80008 */  addiu      $t8, $t7, 0x8
    /* 3ECD0 8003E0D0 AFB80054 */  sw         $t8, 0x54($sp)
  .L8003E0D4:
    /* 3ECD4 8003E0D4 8CB90004 */  lw         $t9, 0x4($a1)
    /* 3ECD8 8003E0D8 000610C0 */  sll        $v0, $a2, 3
    /* 3ECDC 8003E0DC 8FAC0054 */  lw         $t4, 0x54($sp)
    /* 3ECE0 8003E0E0 03226821 */  addu       $t5, $t9, $v0
    /* 3ECE4 8003E0E4 8DAE0000 */  lw         $t6, 0x0($t5)
    /* 3ECE8 8003E0E8 27A40054 */  addiu      $a0, $sp, 0x54
    /* 3ECEC 8003E0EC AD8E0000 */  sw         $t6, 0x0($t4)
    /* 3ECF0 8003E0F0 8CAB0004 */  lw         $t3, 0x4($a1)
    /* 3ECF4 8003E0F4 8FB90054 */  lw         $t9, 0x54($sp)
    /* 3ECF8 8003E0F8 01627821 */  addu       $t7, $t3, $v0
    /* 3ECFC 8003E0FC 8DF80004 */  lw         $t8, 0x4($t7)
    /* 3ED00 8003E100 11000005 */  beqz       $t0, .L8003E118
    /* 3ED04 8003E104 AF380004 */   sw        $t8, 0x4($t9)
    /* 3ED08 8003E108 8FAD0054 */  lw         $t5, 0x54($sp)
    /* 3ED0C 8003E10C 8DAE0000 */  lw         $t6, 0x0($t5)
    /* 3ED10 8003E110 35CC8000 */  ori        $t4, $t6, 0x8000
    /* 3ED14 8003E114 ADAC0000 */  sw         $t4, 0x0($t5)
  .L8003E118:
    /* 3ED18 8003E118 14E00009 */  bnez       $a3, .L8003E140
    /* 3ED1C 8003E11C 8FAB0054 */   lw        $t3, 0x54($sp)
    /* 3ED20 8003E120 AFA20020 */  sw         $v0, 0x20($sp)
    /* 3ED24 8003E124 AFA50028 */  sw         $a1, 0x28($sp)
    /* 3ED28 8003E128 0C010446 */  jal        dlSetOtherMode
    /* 3ED2C 8003E12C AFA6007C */   sw        $a2, 0x7C($sp)
    /* 3ED30 8003E130 8FA20020 */  lw         $v0, 0x20($sp)
    /* 3ED34 8003E134 8FA50028 */  lw         $a1, 0x28($sp)
    /* 3ED38 8003E138 10000003 */  b          .L8003E148
    /* 3ED3C 8003E13C 8FA6007C */   lw        $a2, 0x7C($sp)
  .L8003E140:
    /* 3ED40 8003E140 256F0008 */  addiu      $t7, $t3, 0x8
    /* 3ED44 8003E144 AFAF0054 */  sw         $t7, 0x54($sp)
  .L8003E148:
    /* 3ED48 8003E148 30D80007 */  andi       $t8, $a2, 0x7
    /* 3ED4C 8003E14C 2B010004 */  slti       $at, $t8, 0x4
    /* 3ED50 8003E150 50200008 */  beql       $at, $zero, .L8003E174
    /* 3ED54 8003E154 8FAD0054 */   lw        $t5, 0x54($sp)
    /* 3ED58 8003E158 8CB90004 */  lw         $t9, 0x4($a1)
    /* 3ED5C 8003E15C 24420020 */  addiu      $v0, $v0, 0x20
    /* 3ED60 8003E160 3C01800B */  lui        $at, %hi(D_800B49D8)
    /* 3ED64 8003E164 03227021 */  addu       $t6, $t9, $v0
    /* 3ED68 8003E168 8DCC0004 */  lw         $t4, 0x4($t6)
    /* 3ED6C 8003E16C AC2C49D8 */  sw         $t4, %lo(D_800B49D8)($at)
    /* 3ED70 8003E170 8FAD0054 */  lw         $t5, 0x54($sp)
  .L8003E174:
    /* 3ED74 8003E174 8FAB0088 */  lw         $t3, 0x88($sp)
    /* 3ED78 8003E178 00001025 */  or         $v0, $zero, $zero
    /* 3ED7C 8003E17C AD6D0000 */  sw         $t5, 0x0($t3)
    /* 3ED80 8003E180 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 3ED84 8003E184 03E00008 */  jr         $ra
    /* 3ED88 8003E188 27BD0088 */   addiu     $sp, $sp, 0x88
endlabel texSetupBlock

/* Display list set-up for a texture with frame, combine and render mode by flags. */
glabel texSetup
    /* 3ED8C 8003E18C 27BDFF80 */  addiu      $sp, $sp, -0x80
    /* 3ED90 8003E190 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 3ED94 8003E194 AFA40080 */  sw         $a0, 0x80($sp)
    /* 3ED98 8003E198 AFA50084 */  sw         $a1, 0x84($sp)
    /* 3ED9C 8003E19C AFA60088 */  sw         $a2, 0x88($sp)
    /* 3EDA0 8003E1A0 AFA7008C */  sw         $a3, 0x8C($sp)
    /* 3EDA4 8003E1A4 8FAE0080 */  lw         $t6, 0x80($sp)
    /* 3EDA8 8003E1A8 8FB80084 */  lw         $t8, 0x84($sp)
    /* 3EDAC 8003E1AC 00004025 */  or         $t0, $zero, $zero
    /* 3EDB0 8003E1B0 8DCF0000 */  lw         $t7, 0x0($t6)
    /* 3EDB4 8003E1B4 00003025 */  or         $a2, $zero, $zero
    /* 3EDB8 8003E1B8 130000A9 */  beqz       $t8, .L8003E460
    /* 3EDBC 8003E1BC AFAF004C */   sw        $t7, 0x4C($sp)
    /* 3EDC0 8003E1C0 9702000C */  lhu        $v0, 0xC($t8)
    /* 3EDC4 8003E1C4 8FAB0090 */  lw         $t3, 0x90($sp)
    /* 3EDC8 8003E1C8 8FB90084 */  lw         $t9, 0x84($sp)
    /* 3EDCC 8003E1CC 10400003 */  beqz       $v0, .L8003E1DC
    /* 3EDD0 8003E1D0 000B2C03 */   sra       $a1, $t3, 16
    /* 3EDD4 8003E1D4 10000002 */  b          .L8003E1E0
    /* 3EDD8 8003E1D8 00023203 */   sra       $a2, $v0, 8
  .L8003E1DC:
    /* 3EDDC 8003E1DC 00003025 */  or         $a2, $zero, $zero
  .L8003E1E0:
    /* 3EDE0 8003E1E0 28C10002 */  slti       $at, $a2, 0x2
    /* 3EDE4 8003E1E4 03205025 */  or         $t2, $t9, $zero
    /* 3EDE8 8003E1E8 14200037 */  bnez       $at, .L8003E2C8
    /* 3EDEC 8003E1EC 03203825 */   or        $a3, $t9, $zero
    /* 3EDF0 8003E1F0 00A6082A */  slt        $at, $a1, $a2
    /* 3EDF4 8003E1F4 10200034 */  beqz       $at, .L8003E2C8
    /* 3EDF8 8003E1F8 03201825 */   or        $v1, $t9, $zero
    /* 3EDFC 8003E1FC 18A00008 */  blez       $a1, .L8003E220
    /* 3EE00 8003E200 00001025 */   or        $v0, $zero, $zero
    /* 3EE04 8003E204 13200006 */  beqz       $t9, .L8003E220
    /* 3EE08 8003E208 24420001 */   addiu     $v0, $v0, 0x1
  .L8003E20C:
    /* 3EE0C 8003E20C 0045082A */  slt        $at, $v0, $a1
    /* 3EE10 8003E210 10200003 */  beqz       $at, .L8003E220
    /* 3EE14 8003E214 8C630014 */   lw        $v1, 0x14($v1)
    /* 3EE18 8003E218 5460FFFC */  bnel       $v1, $zero, .L8003E20C
    /* 3EE1C 8003E21C 24420001 */   addiu     $v0, $v0, 0x1
  .L8003E220:
    /* 3EE20 8003E220 10600002 */  beqz       $v1, .L8003E22C
    /* 3EE24 8003E224 8FAC008C */   lw        $t4, 0x8C($sp)
    /* 3EE28 8003E228 00605025 */  or         $t2, $v1, $zero
  .L8003E22C:
    /* 3EE2C 8003E22C 318D0040 */  andi       $t5, $t4, 0x40
    /* 3EE30 8003E230 11A00024 */  beqz       $t5, .L8003E2C4
    /* 3EE34 8003E234 8FA30084 */   lw        $v1, 0x84($sp)
    /* 3EE38 8003E238 000C7300 */  sll        $t6, $t4, 12
    /* 3EE3C 8003E23C 05C1000A */  bgez       $t6, .L8003E268
    /* 3EE40 8003E240 00001025 */   or        $v0, $zero, $zero
    /* 3EE44 8003E244 24A4FFFF */  addiu      $a0, $a1, -0x1
    /* 3EE48 8003E248 04810011 */  bgez       $a0, .L8003E290
    /* 3EE4C 8003E24C 000C7B40 */   sll       $t7, $t4, 13
    /* 3EE50 8003E250 05E10003 */  bgez       $t7, .L8003E260
    /* 3EE54 8003E254 00000000 */   nop
    /* 3EE58 8003E258 1000000D */  b          .L8003E290
    /* 3EE5C 8003E25C 24840002 */   addiu     $a0, $a0, 0x2
  .L8003E260:
    /* 3EE60 8003E260 1000000B */  b          .L8003E290
    /* 3EE64 8003E264 00002025 */   or        $a0, $zero, $zero
  .L8003E268:
    /* 3EE68 8003E268 24A40001 */  addiu      $a0, $a1, 0x1
    /* 3EE6C 8003E26C 0086082A */  slt        $at, $a0, $a2
    /* 3EE70 8003E270 14200007 */  bnez       $at, .L8003E290
    /* 3EE74 8003E274 8FB8008C */   lw        $t8, 0x8C($sp)
    /* 3EE78 8003E278 0018CB40 */  sll        $t9, $t8, 13
    /* 3EE7C 8003E27C 07230004 */  bgezl      $t9, .L8003E290
    /* 3EE80 8003E280 24C4FFFF */   addiu     $a0, $a2, -0x1
    /* 3EE84 8003E284 10000002 */  b          .L8003E290
    /* 3EE88 8003E288 2484FFFE */   addiu     $a0, $a0, -0x2
    /* 3EE8C 8003E28C 24C4FFFF */  addiu      $a0, $a2, -0x1
  .L8003E290:
    /* 3EE90 8003E290 18800008 */  blez       $a0, .L8003E2B4
    /* 3EE94 8003E294 8FAD0084 */   lw        $t5, 0x84($sp)
    /* 3EE98 8003E298 11A00006 */  beqz       $t5, .L8003E2B4
    /* 3EE9C 8003E29C 24420001 */   addiu     $v0, $v0, 0x1
  .L8003E2A0:
    /* 3EEA0 8003E2A0 0044082A */  slt        $at, $v0, $a0
    /* 3EEA4 8003E2A4 10200003 */  beqz       $at, .L8003E2B4
    /* 3EEA8 8003E2A8 8C630014 */   lw        $v1, 0x14($v1)
    /* 3EEAC 8003E2AC 5460FFFC */  bnel       $v1, $zero, .L8003E2A0
    /* 3EEB0 8003E2B0 24420001 */   addiu     $v0, $v0, 0x1
  .L8003E2B4:
    /* 3EEB4 8003E2B4 50600005 */  beql       $v1, $zero, .L8003E2CC
    /* 3EEB8 8003E2B8 8FAE0088 */   lw        $t6, 0x88($sp)
    /* 3EEBC 8003E2BC 10000002 */  b          .L8003E2C8
    /* 3EEC0 8003E2C0 00603825 */   or        $a3, $v1, $zero
  .L8003E2C4:
    /* 3EEC4 8003E2C4 01403825 */  or         $a3, $t2, $zero
  .L8003E2C8:
    /* 3EEC8 8003E2C8 8FAE0088 */  lw         $t6, 0x88($sp)
  .L8003E2CC:
    /* 3EECC 8003E2CC 8FAC0084 */  lw         $t4, 0x84($sp)
    /* 3EED0 8003E2D0 8FB9008C */  lw         $t9, 0x8C($sp)
    /* 3EED4 8003E2D4 11C00002 */  beqz       $t6, .L8003E2E0
    /* 3EED8 8003E2D8 3C08DE00 */   lui       $t0, (0xDE000000 >> 16)
    /* 3EEDC 8003E2DC 01C03825 */  or         $a3, $t6, $zero
  .L8003E2E0:
    /* 3EEE0 8003E2E0 85830006 */  lh         $v1, 0x6($t4)
    /* 3EEE4 8003E2E4 3C04800B */  lui        $a0, %hi(D_800B49C4)
    /* 3EEE8 8003E2E8 248449C4 */  addiu      $a0, $a0, %lo(D_800B49C4)
    /* 3EEEC 8003E2EC 3062FEBF */  andi       $v0, $v1, 0xFEBF
    /* 3EEF0 8003E2F0 8C8E0000 */  lw         $t6, 0x0($a0)
    /* 3EEF4 8003E2F4 00027C00 */  sll        $t7, $v0, 16
    /* 3EEF8 8003E2F8 000FC403 */  sra        $t8, $t7, 16
    /* 3EEFC 8003E2FC 03386825 */  or         $t5, $t9, $t8
    /* 3EF00 8003E300 154E0008 */  bne        $t2, $t6, .L8003E324
    /* 3EF04 8003E304 AFAD008C */   sw        $t5, 0x8C($sp)
    /* 3EF08 8003E308 3C0C800B */  lui        $t4, %hi(D_800B49C8)
    /* 3EF0C 8003E30C 8D8C49C8 */  lw         $t4, %lo(D_800B49C8)($t4)
    /* 3EF10 8003E310 8FAF0094 */  lw         $t7, 0x94($sp)
    /* 3EF14 8003E314 54EC0004 */  bnel       $a3, $t4, .L8003E328
    /* 3EF18 8003E318 AC8A0000 */   sw        $t2, 0x0($a0)
    /* 3EF1C 8003E31C 51E00047 */  beql       $t7, $zero, .L8003E43C
    /* 3EF20 8003E320 8FAF0084 */   lw        $t7, 0x84($sp)
  .L8003E324:
    /* 3EF24 8003E324 AC8A0000 */  sw         $t2, 0x0($a0)
  .L8003E328:
    /* 3EF28 8003E328 3C01800B */  lui        $at, %hi(D_800B49C8)
    /* 3EF2C 8003E32C AC2749C8 */  sw         $a3, %lo(D_800B49C8)($at)
    /* 3EF30 8003E330 8FA5008C */  lw         $a1, 0x8C($sp)
    /* 3EF34 8003E334 3C098000 */  lui        $t1, (0x80000000 >> 16)
    /* 3EF38 8003E338 8D420008 */  lw         $v0, 0x8($t2)
    /* 3EF3C 8003E33C 8FB8004C */  lw         $t8, 0x4C($sp)
    /* 3EF40 8003E340 00496821 */  addu       $t5, $v0, $t1
    /* 3EF44 8003E344 27A4004C */  addiu      $a0, $sp, 0x4C
    /* 3EF48 8003E348 27190008 */  addiu      $t9, $t8, 0x8
    /* 3EF4C 8003E34C AFB9004C */  sw         $t9, 0x4C($sp)
    /* 3EF50 8003E350 AF0D0004 */  sw         $t5, 0x4($t8)
    /* 3EF54 8003E354 AF080000 */  sw         $t0, 0x0($t8)
    /* 3EF58 8003E358 8FAE0088 */  lw         $t6, 0x88($sp)
    /* 3EF5C 8003E35C 11C00010 */  beqz       $t6, .L8003E3A0
    /* 3EF60 8003E360 8CE20008 */   lw        $v0, 0x8($a3)
    /* 3EF64 8003E364 8FAC004C */  lw         $t4, 0x4C($sp)
    /* 3EF68 8003E368 0049C021 */  addu       $t8, $v0, $t1
    /* 3EF6C 8003E36C 2405007F */  addiu      $a1, $zero, 0x7F
    /* 3EF70 8003E370 258F0008 */  addiu      $t7, $t4, 0x8
    /* 3EF74 8003E374 AFAF004C */  sw         $t7, 0x4C($sp)
    /* 3EF78 8003E378 AD980004 */  sw         $t8, 0x4($t4)
    /* 3EF7C 8003E37C AD880000 */  sw         $t0, 0x0($t4)
    /* 3EF80 8003E380 2419007F */  addiu      $t9, $zero, 0x7F
    /* 3EF84 8003E384 AFB90010 */  sw         $t9, 0x10($sp)
    /* 3EF88 8003E388 2406007F */  addiu      $a2, $zero, 0x7F
    /* 3EF8C 8003E38C 0C010520 */  jal        dlSetEnvColour
    /* 3EF90 8003E390 2407007F */   addiu     $a3, $zero, 0x7F
    /* 3EF94 8003E394 8FAD0084 */  lw         $t5, 0x84($sp)
    /* 3EF98 8003E398 10000027 */  b          .L8003E438
    /* 3EF9C 8003E39C 85A30006 */   lh        $v1, 0x6($t5)
  .L8003E3A0:
    /* 3EFA0 8003E3A0 8FAE0084 */  lw         $t6, 0x84($sp)
    /* 3EFA4 8003E3A4 30AF0040 */  andi       $t7, $a1, 0x40
    /* 3EFA8 8003E3A8 30AD2000 */  andi       $t5, $a1, 0x2000
    /* 3EFAC 8003E3AC 85C30006 */  lh         $v1, 0x6($t6)
    /* 3EFB0 8003E3B0 306C0040 */  andi       $t4, $v1, 0x40
    /* 3EFB4 8003E3B4 11800016 */  beqz       $t4, .L8003E410
    /* 3EFB8 8003E3B8 00000000 */   nop
    /* 3EFBC 8003E3BC 11E00014 */  beqz       $t7, .L8003E410
    /* 3EFC0 8003E3C0 27A4004C */   addiu     $a0, $sp, 0x4C
    /* 3EFC4 8003E3C4 85580012 */  lh         $t8, 0x12($t2)
    /* 3EFC8 8003E3C8 8FAD004C */  lw         $t5, 0x4C($sp)
    /* 3EFCC 8003E3CC 01602825 */  or         $a1, $t3, $zero
    /* 3EFD0 8003E3D0 0018C8C0 */  sll        $t9, $t8, 3
    /* 3EFD4 8003E3D4 00591021 */  addu       $v0, $v0, $t9
    /* 3EFD8 8003E3D8 25AE0008 */  addiu      $t6, $t5, 0x8
    /* 3EFDC 8003E3DC AFAE004C */  sw         $t6, 0x4C($sp)
    /* 3EFE0 8003E3E0 00496021 */  addu       $t4, $v0, $t1
    /* 3EFE4 8003E3E4 ADAC0004 */  sw         $t4, 0x4($t5)
    /* 3EFE8 8003E3E8 ADA80000 */  sw         $t0, 0x0($t5)
    /* 3EFEC 8003E3EC 00057A03 */  sra        $t7, $a1, 8
    /* 3EFF0 8003E3F0 31E500FF */  andi       $a1, $t7, 0xFF
    /* 3EFF4 8003E3F4 30A600FF */  andi       $a2, $a1, 0xFF
    /* 3EFF8 8003E3F8 30A700FF */  andi       $a3, $a1, 0xFF
    /* 3EFFC 8003E3FC 0C010568 */  jal        dlSetEnvColourAlways
    /* 3F000 8003E400 AFA00010 */   sw        $zero, 0x10($sp)
    /* 3F004 8003E404 8FB90084 */  lw         $t9, 0x84($sp)
    /* 3F008 8003E408 1000000B */  b          .L8003E438
    /* 3F00C 8003E40C 87230006 */   lh        $v1, 0x6($t9)
  .L8003E410:
    /* 3F010 8003E410 11A00009 */  beqz       $t5, .L8003E438
    /* 3F014 8003E414 27A4004C */   addiu     $a0, $sp, 0x4C
    /* 3F018 8003E418 240E00A0 */  addiu      $t6, $zero, 0xA0
    /* 3F01C 8003E41C AFAE0010 */  sw         $t6, 0x10($sp)
    /* 3F020 8003E420 240500A0 */  addiu      $a1, $zero, 0xA0
    /* 3F024 8003E424 240600A0 */  addiu      $a2, $zero, 0xA0
    /* 3F028 8003E428 0C010520 */  jal        dlSetEnvColour
    /* 3F02C 8003E42C 240700A0 */   addiu     $a3, $zero, 0xA0
    /* 3F030 8003E430 8FAC0084 */  lw         $t4, 0x84($sp)
    /* 3F034 8003E434 85830006 */  lh         $v1, 0x6($t4)
  .L8003E438:
    /* 3F038 8003E438 8FAF0084 */  lw         $t7, 0x84($sp)
  .L8003E43C:
    /* 3F03C 8003E43C 3C078009 */  lui        $a3, %hi(D_80092540)
    /* 3F040 8003E440 30660100 */  andi       $a2, $v1, 0x100
    /* 3F044 8003E444 91E80002 */  lbu        $t0, 0x2($t7)
    /* 3F048 8003E448 24050001 */  addiu      $a1, $zero, 0x1
    /* 3F04C 8003E44C 24E72540 */  addiu      $a3, $a3, %lo(D_80092540)
    /* 3F050 8003E450 3118000F */  andi       $t8, $t0, 0xF
    /* 3F054 8003E454 3B190007 */  xori       $t9, $t8, 0x7
    /* 3F058 8003E458 10000004 */  b          .L8003E46C
    /* 3F05C 8003E45C 2F280001 */   sltiu     $t0, $t9, 0x1
  .L8003E460:
    /* 3F060 8003E460 3C078009 */  lui        $a3, %hi(D_800927A0)
    /* 3F064 8003E464 00002825 */  or         $a1, $zero, $zero
    /* 3F068 8003E468 24E727A0 */  addiu      $a3, $a3, %lo(D_800927A0)
  .L8003E46C:
    /* 3F06C 8003E46C 8FAD0098 */  lw         $t5, 0x98($sp)
    /* 3F070 8003E470 3C0C8009 */  lui        $t4, %hi(D_80092A48)
    /* 3F074 8003E474 51A0006F */  beql       $t5, $zero, .L8003E634
    /* 3F078 8003E478 8FB8004C */   lw        $t8, 0x4C($sp)
    /* 3F07C 8003E47C 8D8C2A48 */  lw         $t4, %lo(D_80092A48)($t4)
    /* 3F080 8003E480 8FAE008C */  lw         $t6, 0x8C($sp)
    /* 3F084 8003E484 3C010001 */  lui        $at, (0x10000 >> 16)
    /* 3F088 8003E488 01807827 */  not        $t7, $t4
    /* 3F08C 8003E48C 01CFC024 */  and        $t8, $t6, $t7
    /* 3F090 8003E490 33020070 */  andi       $v0, $t8, 0x70
    /* 3F094 8003E494 00022103 */  sra        $a0, $v0, 4
    /* 3F098 8003E498 AFB8008C */  sw         $t8, 0x8C($sp)
    /* 3F09C 8003E49C 10A00020 */  beqz       $a1, .L8003E520
    /* 3F0A0 8003E4A0 00801025 */   or        $v0, $a0, $zero
    /* 3F0A4 8003E4A4 330D0400 */  andi       $t5, $t8, 0x400
    /* 3F0A8 8003E4A8 11A00007 */  beqz       $t5, .L8003E4C8
    /* 3F0AC 8003E4AC 8FAC008C */   lw        $t4, 0x8C($sp)
    /* 3F0B0 8003E4B0 10C00003 */  beqz       $a2, .L8003E4C0
    /* 3F0B4 8003E4B4 00000000 */   nop
    /* 3F0B8 8003E4B8 10000019 */  b          .L8003E520
    /* 3F0BC 8003E4BC 24040023 */   addiu     $a0, $zero, 0x23
  .L8003E4C0:
    /* 3F0C0 8003E4C0 10000017 */  b          .L8003E520
    /* 3F0C4 8003E4C4 24040022 */   addiu     $a0, $zero, 0x22
  .L8003E4C8:
    /* 3F0C8 8003E4C8 000C72C0 */  sll        $t6, $t4, 11
    /* 3F0CC 8003E4CC 05C10003 */  bgez       $t6, .L8003E4DC
    /* 3F0D0 8003E4D0 8FAF008C */   lw        $t7, 0x8C($sp)
    /* 3F0D4 8003E4D4 10000012 */  b          .L8003E520
    /* 3F0D8 8003E4D8 24440008 */   addiu     $a0, $v0, 0x8
  .L8003E4DC:
    /* 3F0DC 8003E4DC 31F90080 */  andi       $t9, $t7, 0x80
    /* 3F0E0 8003E4E0 13200003 */  beqz       $t9, .L8003E4F0
    /* 3F0E4 8003E4E4 8FB8008C */   lw        $t8, 0x8C($sp)
    /* 3F0E8 8003E4E8 1000000D */  b          .L8003E520
    /* 3F0EC 8003E4EC 24440010 */   addiu     $a0, $v0, 0x10
  .L8003E4F0:
    /* 3F0F0 8003E4F0 330D0200 */  andi       $t5, $t8, 0x200
    /* 3F0F4 8003E4F4 11A00007 */  beqz       $t5, .L8003E514
    /* 3F0F8 8003E4F8 00000000 */   nop
    /* 3F0FC 8003E4FC 10C00003 */  beqz       $a2, .L8003E50C
    /* 3F100 8003E500 00000000 */   nop
    /* 3F104 8003E504 10000006 */  b          .L8003E520
    /* 3F108 8003E508 24040021 */   addiu     $a0, $zero, 0x21
  .L8003E50C:
    /* 3F10C 8003E50C 10000004 */  b          .L8003E520
    /* 3F110 8003E510 24440018 */   addiu     $a0, $v0, 0x18
  .L8003E514:
    /* 3F114 8003E514 50C00003 */  beql       $a2, $zero, .L8003E524
    /* 3F118 8003E518 00046100 */   sll       $t4, $a0, 4
    /* 3F11C 8003E51C 24040020 */  addiu      $a0, $zero, 0x20
  .L8003E520:
    /* 3F120 8003E520 00046100 */  sll        $t4, $a0, 4
  .L8003E524:
    /* 3F124 8003E524 00EC1821 */  addu       $v1, $a3, $t4
    /* 3F128 8003E528 8C6F0008 */  lw         $t7, 0x8($v1)
    /* 3F12C 8003E52C 8FAE008C */  lw         $t6, 0x8C($sp)
    /* 3F130 8003E530 8C78000C */  lw         $t8, 0xC($v1)
    /* 3F134 8003E534 3C020020 */  lui        $v0, (0x200004 >> 16)
    /* 3F138 8003E538 01CFC824 */  and        $t9, $t6, $t7
    /* 3F13C 8003E53C 03193025 */  or         $a2, $t8, $t9
    /* 3F140 8003E540 30CD0002 */  andi       $t5, $a2, 0x2
    /* 3F144 8003E544 11A00003 */  beqz       $t5, .L8003E554
    /* 3F148 8003E548 34420004 */   ori       $v0, $v0, (0x200004 & 0xFFFF)
    /* 3F14C 8003E54C 3C020020 */  lui        $v0, (0x200005 >> 16)
    /* 3F150 8003E550 34420005 */  ori        $v0, $v0, (0x200005 & 0xFFFF)
  .L8003E554:
    /* 3F154 8003E554 30CC0008 */  andi       $t4, $a2, 0x8
    /* 3F158 8003E558 11800003 */  beqz       $t4, .L8003E568
    /* 3F15C 8003E55C 8FAF008C */   lw        $t7, 0x8C($sp)
    /* 3F160 8003E560 00417025 */  or         $t6, $v0, $at
    /* 3F164 8003E564 01C01025 */  or         $v0, $t6, $zero
  .L8003E568:
    /* 3F168 8003E568 000FC000 */  sll        $t8, $t7, 0
    /* 3F16C 8003E56C 07000003 */  bltz       $t8, .L8003E57C
    /* 3F170 8003E570 8FAD004C */   lw        $t5, 0x4C($sp)
    /* 3F174 8003E574 34590400 */  ori        $t9, $v0, 0x400
    /* 3F178 8003E578 03201025 */  or         $v0, $t9, $zero
  .L8003E57C:
    /* 3F17C 8003E57C 3C0CD900 */  lui        $t4, (0xD9000000 >> 16)
    /* 3F180 8003E580 ADAC0000 */  sw         $t4, 0x0($t5)
    /* 3F184 8003E584 ADA20004 */  sw         $v0, 0x4($t5)
    /* 3F188 8003E588 27A4004C */  addiu      $a0, $sp, 0x4C
    /* 3F18C 8003E58C AFA30024 */  sw         $v1, 0x24($sp)
    /* 3F190 8003E590 AFA60074 */  sw         $a2, 0x74($sp)
    /* 3F194 8003E594 0C010484 */  jal        dlSetGeometryMode
    /* 3F198 8003E598 AFA80040 */   sw        $t0, 0x40($sp)
    /* 3F19C 8003E59C 8FA30024 */  lw         $v1, 0x24($sp)
    /* 3F1A0 8003E5A0 8FA60074 */  lw         $a2, 0x74($sp)
    /* 3F1A4 8003E5A4 8FAC004C */  lw         $t4, 0x4C($sp)
    /* 3F1A8 8003E5A8 8C6F0000 */  lw         $t7, 0x0($v1)
    /* 3F1AC 8003E5AC 000610C3 */  sra        $v0, $a2, 3
    /* 3F1B0 8003E5B0 000270C0 */  sll        $t6, $v0, 3
    /* 3F1B4 8003E5B4 01EEC021 */  addu       $t8, $t7, $t6
    /* 3F1B8 8003E5B8 8F190000 */  lw         $t9, 0x0($t8)
    /* 3F1BC 8003E5BC 27A4004C */  addiu      $a0, $sp, 0x4C
    /* 3F1C0 8003E5C0 AD990000 */  sw         $t9, 0x0($t4)
    /* 3F1C4 8003E5C4 8C6D0000 */  lw         $t5, 0x0($v1)
    /* 3F1C8 8003E5C8 8FB8004C */  lw         $t8, 0x4C($sp)
    /* 3F1CC 8003E5CC 01AE7021 */  addu       $t6, $t5, $t6
    /* 3F1D0 8003E5D0 8DCF0004 */  lw         $t7, 0x4($t6)
    /* 3F1D4 8003E5D4 0C010410 */  jal        dlSetCombine
    /* 3F1D8 8003E5D8 AF0F0004 */   sw        $t7, 0x4($t8)
    /* 3F1DC 8003E5DC 8FA30024 */  lw         $v1, 0x24($sp)
    /* 3F1E0 8003E5E0 8FA60074 */  lw         $a2, 0x74($sp)
    /* 3F1E4 8003E5E4 8FAE004C */  lw         $t6, 0x4C($sp)
    /* 3F1E8 8003E5E8 8C790004 */  lw         $t9, 0x4($v1)
    /* 3F1EC 8003E5EC 000610C0 */  sll        $v0, $a2, 3
    /* 3F1F0 8003E5F0 8FA80040 */  lw         $t0, 0x40($sp)
    /* 3F1F4 8003E5F4 03226021 */  addu       $t4, $t9, $v0
    /* 3F1F8 8003E5F8 8D8D0000 */  lw         $t5, 0x0($t4)
    /* 3F1FC 8003E5FC ADCD0000 */  sw         $t5, 0x0($t6)
    /* 3F200 8003E600 8C6F0004 */  lw         $t7, 0x4($v1)
    /* 3F204 8003E604 8FAC004C */  lw         $t4, 0x4C($sp)
    /* 3F208 8003E608 01E2C021 */  addu       $t8, $t7, $v0
    /* 3F20C 8003E60C 8F190004 */  lw         $t9, 0x4($t8)
    /* 3F210 8003E610 11000005 */  beqz       $t0, .L8003E628
    /* 3F214 8003E614 AD990004 */   sw        $t9, 0x4($t4)
    /* 3F218 8003E618 8FAD004C */  lw         $t5, 0x4C($sp)
    /* 3F21C 8003E61C 8DAE0000 */  lw         $t6, 0x0($t5)
    /* 3F220 8003E620 35CF8000 */  ori        $t7, $t6, 0x8000
    /* 3F224 8003E624 ADAF0000 */  sw         $t7, 0x0($t5)
  .L8003E628:
    /* 3F228 8003E628 0C010446 */  jal        dlSetOtherMode
    /* 3F22C 8003E62C 27A4004C */   addiu     $a0, $sp, 0x4C
    /* 3F230 8003E630 8FB8004C */  lw         $t8, 0x4C($sp)
  .L8003E634:
    /* 3F234 8003E634 8FB90080 */  lw         $t9, 0x80($sp)
    /* 3F238 8003E638 AF380000 */  sw         $t8, 0x0($t9)
    /* 3F23C 8003E63C 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 3F240 8003E640 03E00008 */  jr         $ra
    /* 3F244 8003E644 27BD0080 */   addiu     $sp, $sp, 0x80
endlabel texSetup

/* Moves the frame counter of an animated texture: loop, back and forth, or at random. */
glabel texAnimate
    /* 3F248 8003E648 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 3F24C 8003E64C AFB00018 */  sw         $s0, 0x18($sp)
    /* 3F250 8003E650 00808025 */  or         $s0, $a0, $zero
    /* 3F254 8003E654 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 3F258 8003E658 00A03825 */  or         $a3, $a1, $zero
    /* 3F25C 8003E65C 3C080008 */  lui        $t0, (0x80000 >> 16)
    /* 3F260 8003E660 8CE20000 */  lw         $v0, 0x0($a3)
    /* 3F264 8003E664 3C010004 */  lui        $at, (0x40000 >> 16)
    /* 3F268 8003E668 00021B80 */  sll        $v1, $v0, 14
    /* 3F26C 8003E66C 00485024 */  and        $t2, $v0, $t0
    /* 3F270 8003E670 0461003E */  bgez       $v1, .L8003E76C
    /* 3F274 8003E674 00414824 */   and       $t1, $v0, $at
    /* 3F278 8003E678 15200010 */  bnez       $t1, .L8003E6BC
    /* 3F27C 8003E67C 00002025 */   or        $a0, $zero, $zero
    /* 3F280 8003E680 240503E8 */  addiu      $a1, $zero, 0x3E8
    /* 3F284 8003E684 0C005571 */  jal        mathRnd
    /* 3F288 8003E688 AFA70024 */   sw        $a3, 0x24($sp)
    /* 3F28C 8003E68C 284103DA */  slti       $at, $v0, 0x3DA
    /* 3F290 8003E690 14200097 */  bnez       $at, .L8003E8F0
    /* 3F294 8003E694 8FA70024 */   lw        $a3, 0x24($sp)
    /* 3F298 8003E698 8CEE0000 */  lw         $t6, 0x0($a3)
    /* 3F29C 8003E69C 3C09FFF7 */  lui        $t1, (0xFFF7FFFF >> 16)
    /* 3F2A0 8003E6A0 3529FFFF */  ori        $t1, $t1, (0xFFF7FFFF & 0xFFFF)
    /* 3F2A4 8003E6A4 01C97824 */  and        $t7, $t6, $t1
    /* 3F2A8 8003E6A8 3C010004 */  lui        $at, (0x40000 >> 16)
    /* 3F2AC 8003E6AC ACEF0000 */  sw         $t7, 0x0($a3)
    /* 3F2B0 8003E6B0 01E1C825 */  or         $t9, $t7, $at
    /* 3F2B4 8003E6B4 1000008E */  b          .L8003E8F0
    /* 3F2B8 8003E6B8 ACF90000 */   sw        $t9, 0x0($a3)
  .L8003E6BC:
    /* 3F2BC 8003E6BC 1540001C */  bnez       $t2, .L8003E730
    /* 3F2C0 8003E6C0 3C0B8009 */   lui       $t3, %hi(D_8008C950)
    /* 3F2C4 8003E6C4 3C0C8009 */  lui        $t4, %hi(D_8008C950)
    /* 3F2C8 8003E6C8 918CC950 */  lbu        $t4, %lo(D_8008C950)($t4)
    /* 3F2CC 8003E6CC 960B000E */  lhu        $t3, 0xE($s0)
    /* 3F2D0 8003E6D0 8CCE0000 */  lw         $t6, 0x0($a2)
    /* 3F2D4 8003E6D4 016C0019 */  multu      $t3, $t4
    /* 3F2D8 8003E6D8 00006812 */  mflo       $t5
    /* 3F2DC 8003E6DC 01CD7821 */  addu       $t7, $t6, $t5
    /* 3F2E0 8003E6E0 ACCF0000 */  sw         $t7, 0x0($a2)
    /* 3F2E4 8003E6E4 9603000C */  lhu        $v1, 0xC($s0)
    /* 3F2E8 8003E6E8 01E3082A */  slt        $at, $t7, $v1
    /* 3F2EC 8003E6EC 14200080 */  bnez       $at, .L8003E8F0
    /* 3F2F0 8003E6F0 0003C040 */   sll       $t8, $v1, 1
    /* 3F2F4 8003E6F4 030FC823 */  subu       $t9, $t8, $t7
    /* 3F2F8 8003E6F8 272BFFFF */  addiu      $t3, $t9, -0x1
    /* 3F2FC 8003E6FC 05610008 */  bgez       $t3, .L8003E720
    /* 3F300 8003E700 ACCB0000 */   sw        $t3, 0x0($a2)
    /* 3F304 8003E704 ACC00000 */  sw         $zero, 0x0($a2)
    /* 3F308 8003E708 8CEE0000 */  lw         $t6, 0x0($a3)
    /* 3F30C 8003E70C 3C01FFF3 */  lui        $at, (0xFFF3FFFF >> 16)
    /* 3F310 8003E710 3421FFFF */  ori        $at, $at, (0xFFF3FFFF & 0xFFFF)
    /* 3F314 8003E714 01C16824 */  and        $t5, $t6, $at
    /* 3F318 8003E718 10000075 */  b          .L8003E8F0
    /* 3F31C 8003E71C ACED0000 */   sw        $t5, 0x0($a3)
  .L8003E720:
    /* 3F320 8003E720 8CEF0000 */  lw         $t7, 0x0($a3)
    /* 3F324 8003E724 01E8C025 */  or         $t8, $t7, $t0
    /* 3F328 8003E728 10000071 */  b          .L8003E8F0
    /* 3F32C 8003E72C ACF80000 */   sw        $t8, 0x0($a3)
  .L8003E730:
    /* 3F330 8003E730 9619000E */  lhu        $t9, 0xE($s0)
    /* 3F334 8003E734 916BC950 */  lbu        $t3, %lo(D_8008C950)($t3)
    /* 3F338 8003E738 8CCE0000 */  lw         $t6, 0x0($a2)
    /* 3F33C 8003E73C 032B0019 */  multu      $t9, $t3
    /* 3F340 8003E740 00006012 */  mflo       $t4
    /* 3F344 8003E744 01CC6823 */  subu       $t5, $t6, $t4
    /* 3F348 8003E748 05A10069 */  bgez       $t5, .L8003E8F0
    /* 3F34C 8003E74C ACCD0000 */   sw        $t5, 0x0($a2)
    /* 3F350 8003E750 ACC00000 */  sw         $zero, 0x0($a2)
    /* 3F354 8003E754 8CF80000 */  lw         $t8, 0x0($a3)
    /* 3F358 8003E758 3C01FFF3 */  lui        $at, (0xFFF3FFFF >> 16)
    /* 3F35C 8003E75C 3421FFFF */  ori        $at, $at, (0xFFF3FFFF & 0xFFFF)
    /* 3F360 8003E760 0301C824 */  and        $t9, $t8, $at
    /* 3F364 8003E764 10000062 */  b          .L8003E8F0
    /* 3F368 8003E768 ACF90000 */   sw        $t9, 0x0($a3)
  .L8003E76C:
    /* 3F36C 8003E76C 1120003D */  beqz       $t1, .L8003E864
    /* 3F370 8003E770 00000000 */   nop
    /* 3F374 8003E774 1540000A */  bnez       $t2, .L8003E7A0
    /* 3F378 8003E778 3C09FFF7 */   lui       $t1, (0xFFF7FFFF >> 16)
    /* 3F37C 8003E77C 3C0E8009 */  lui        $t6, %hi(D_8008C950)
    /* 3F380 8003E780 91CEC950 */  lbu        $t6, %lo(D_8008C950)($t6)
    /* 3F384 8003E784 960B000E */  lhu        $t3, 0xE($s0)
    /* 3F388 8003E788 8CCD0000 */  lw         $t5, 0x0($a2)
    /* 3F38C 8003E78C 016E0019 */  multu      $t3, $t6
    /* 3F390 8003E790 00006012 */  mflo       $t4
    /* 3F394 8003E794 01AC7821 */  addu       $t7, $t5, $t4
    /* 3F398 8003E798 10000009 */  b          .L8003E7C0
    /* 3F39C 8003E79C ACCF0000 */   sw        $t7, 0x0($a2)
  .L8003E7A0:
    /* 3F3A0 8003E7A0 3C198009 */  lui        $t9, %hi(D_8008C950)
    /* 3F3A4 8003E7A4 9339C950 */  lbu        $t9, %lo(D_8008C950)($t9)
    /* 3F3A8 8003E7A8 9618000E */  lhu        $t8, 0xE($s0)
    /* 3F3AC 8003E7AC 8CCE0000 */  lw         $t6, 0x0($a2)
    /* 3F3B0 8003E7B0 03190019 */  multu      $t8, $t9
    /* 3F3B4 8003E7B4 00005812 */  mflo       $t3
    /* 3F3B8 8003E7B8 01CB6823 */  subu       $t5, $t6, $t3
    /* 3F3BC 8003E7BC ACCD0000 */  sw         $t5, 0x0($a2)
  .L8003E7C0:
    /* 3F3C0 8003E7C0 3529FFFF */  ori        $t1, $t1, (0xFFF7FFFF & 0xFFFF)
    /* 3F3C4 8003E7C4 8CC20000 */  lw         $v0, 0x0($a2)
  .L8003E7C8:
    /* 3F3C8 8003E7C8 00002025 */  or         $a0, $zero, $zero
    /* 3F3CC 8003E7CC 04410007 */  bgez       $v0, .L8003E7EC
    /* 3F3D0 8003E7D0 00026023 */   negu      $t4, $v0
    /* 3F3D4 8003E7D4 ACCC0000 */  sw         $t4, 0x0($a2)
    /* 3F3D8 8003E7D8 8CEF0000 */  lw         $t7, 0x0($a3)
    /* 3F3DC 8003E7DC 24040001 */  addiu      $a0, $zero, 0x1
    /* 3F3E0 8003E7E0 01E9C024 */  and        $t8, $t7, $t1
    /* 3F3E4 8003E7E4 ACF80000 */  sw         $t8, 0x0($a3)
    /* 3F3E8 8003E7E8 8CC20000 */  lw         $v0, 0x0($a2)
  .L8003E7EC:
    /* 3F3EC 8003E7EC 86190006 */  lh         $t9, 0x6($s0)
    /* 3F3F0 8003E7F0 9603000C */  lhu        $v1, 0xC($s0)
    /* 3F3F4 8003E7F4 332E0040 */  andi       $t6, $t9, 0x40
    /* 3F3F8 8003E7F8 11C0000D */  beqz       $t6, .L8003E830
    /* 3F3FC 8003E7FC 0043082A */   slt       $at, $v0, $v1
    /* 3F400 8003E800 2465FF00 */  addiu      $a1, $v1, -0x100
    /* 3F404 8003E804 0045082A */  slt        $at, $v0, $a1
    /* 3F408 8003E808 14200012 */  bnez       $at, .L8003E854
    /* 3F40C 8003E80C 00055840 */   sll       $t3, $a1, 1
    /* 3F410 8003E810 01626823 */  subu       $t5, $t3, $v0
    /* 3F414 8003E814 25ACFFFF */  addiu      $t4, $t5, -0x1
    /* 3F418 8003E818 ACCC0000 */  sw         $t4, 0x0($a2)
    /* 3F41C 8003E81C 8CEF0000 */  lw         $t7, 0x0($a3)
    /* 3F420 8003E820 24040001 */  addiu      $a0, $zero, 0x1
    /* 3F424 8003E824 01E8C025 */  or         $t8, $t7, $t0
    /* 3F428 8003E828 1000000A */  b          .L8003E854
    /* 3F42C 8003E82C ACF80000 */   sw        $t8, 0x0($a3)
  .L8003E830:
    /* 3F430 8003E830 14200008 */  bnez       $at, .L8003E854
    /* 3F434 8003E834 0003C840 */   sll       $t9, $v1, 1
    /* 3F438 8003E838 03227023 */  subu       $t6, $t9, $v0
    /* 3F43C 8003E83C 25CBFFFF */  addiu      $t3, $t6, -0x1
    /* 3F440 8003E840 ACCB0000 */  sw         $t3, 0x0($a2)
    /* 3F444 8003E844 8CED0000 */  lw         $t5, 0x0($a3)
    /* 3F448 8003E848 24040001 */  addiu      $a0, $zero, 0x1
    /* 3F44C 8003E84C 01A86025 */  or         $t4, $t5, $t0
    /* 3F450 8003E850 ACEC0000 */  sw         $t4, 0x0($a3)
  .L8003E854:
    /* 3F454 8003E854 5480FFDC */  bnel       $a0, $zero, .L8003E7C8
    /* 3F458 8003E858 8CC20000 */   lw        $v0, 0x0($a2)
    /* 3F45C 8003E85C 10000025 */  b          .L8003E8F4
    /* 3F460 8003E860 8FBF001C */   lw        $ra, 0x1C($sp)
  .L8003E864:
    /* 3F464 8003E864 15400015 */  bnez       $t2, .L8003E8BC
    /* 3F468 8003E868 3C0F8009 */   lui       $t7, %hi(D_8008C950)
    /* 3F46C 8003E86C 3C188009 */  lui        $t8, %hi(D_8008C950)
    /* 3F470 8003E870 9318C950 */  lbu        $t8, %lo(D_8008C950)($t8)
    /* 3F474 8003E874 960F000E */  lhu        $t7, 0xE($s0)
    /* 3F478 8003E878 8CCE0000 */  lw         $t6, 0x0($a2)
    /* 3F47C 8003E87C 01F80019 */  multu      $t7, $t8
    /* 3F480 8003E880 0000C812 */  mflo       $t9
    /* 3F484 8003E884 01D91021 */  addu       $v0, $t6, $t9
    /* 3F488 8003E888 ACC20000 */  sw         $v0, 0x0($a2)
    /* 3F48C 8003E88C 9603000C */  lhu        $v1, 0xC($s0)
    /* 3F490 8003E890 0043082A */  slt        $at, $v0, $v1
    /* 3F494 8003E894 14200016 */  bnez       $at, .L8003E8F0
    /* 3F498 8003E898 00436823 */   subu      $t5, $v0, $v1
  .L8003E89C:
    /* 3F49C 8003E89C ACCD0000 */  sw         $t5, 0x0($a2)
    /* 3F4A0 8003E8A0 9603000C */  lhu        $v1, 0xC($s0)
    /* 3F4A4 8003E8A4 01A01025 */  or         $v0, $t5, $zero
    /* 3F4A8 8003E8A8 01A3082A */  slt        $at, $t5, $v1
    /* 3F4AC 8003E8AC 5020FFFB */  beql       $at, $zero, .L8003E89C
    /* 3F4B0 8003E8B0 00436823 */   subu      $t5, $v0, $v1
    /* 3F4B4 8003E8B4 1000000F */  b          .L8003E8F4
    /* 3F4B8 8003E8B8 8FBF001C */   lw        $ra, 0x1C($sp)
  .L8003E8BC:
    /* 3F4BC 8003E8BC 960C000E */  lhu        $t4, 0xE($s0)
    /* 3F4C0 8003E8C0 91EFC950 */  lbu        $t7, %lo(D_8008C950)($t7)
    /* 3F4C4 8003E8C4 8CCE0000 */  lw         $t6, 0x0($a2)
    /* 3F4C8 8003E8C8 018F0019 */  multu      $t4, $t7
    /* 3F4CC 8003E8CC 0000C012 */  mflo       $t8
    /* 3F4D0 8003E8D0 01D81023 */  subu       $v0, $t6, $t8
    /* 3F4D4 8003E8D4 04410006 */  bgez       $v0, .L8003E8F0
    /* 3F4D8 8003E8D8 ACC20000 */   sw        $v0, 0x0($a2)
  .L8003E8DC:
    /* 3F4DC 8003E8DC 960B000C */  lhu        $t3, 0xC($s0)
    /* 3F4E0 8003E8E0 004B6821 */  addu       $t5, $v0, $t3
    /* 3F4E4 8003E8E4 ACCD0000 */  sw         $t5, 0x0($a2)
    /* 3F4E8 8003E8E8 05A0FFFC */  bltz       $t5, .L8003E8DC
    /* 3F4EC 8003E8EC 01A01025 */   or        $v0, $t5, $zero
  .L8003E8F0:
    /* 3F4F0 8003E8F0 8FBF001C */  lw         $ra, 0x1C($sp)
  .L8003E8F4:
    /* 3F4F4 8003E8F4 8FB00018 */  lw         $s0, 0x18($sp)
    /* 3F4F8 8003E8F8 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 3F4FC 8003E8FC 03E00008 */  jr         $ra
    /* 3F500 8003E900 00000000 */   nop
endlabel texAnimate

/* the n-th picture of an animated texture */
glabel texGetFrame
    /* 3F504 8003E904 18A00013 */  blez       $a1, .L8003E954
    /* 3F508 8003E908 24830020 */   addiu     $v1, $a0, 0x20
    /* 3F50C 8003E90C 948E000C */  lhu        $t6, 0xC($a0)
    /* 3F510 8003E910 00057A03 */  sra        $t7, $a1, 8
    /* 3F514 8003E914 00801025 */  or         $v0, $a0, $zero
    /* 3F518 8003E918 00AE082A */  slt        $at, $a1, $t6
    /* 3F51C 8003E91C 1020000D */  beqz       $at, .L8003E954
    /* 3F520 8003E920 01E02825 */   or        $a1, $t7, $zero
    /* 3F524 8003E924 19E00008 */  blez       $t7, .L8003E948
    /* 3F528 8003E928 00003025 */   or        $a2, $zero, $zero
    /* 3F52C 8003E92C 10800006 */  beqz       $a0, .L8003E948
    /* 3F530 8003E930 24C60001 */   addiu     $a2, $a2, 0x1
  .L8003E934:
    /* 3F534 8003E934 00C5082A */  slt        $at, $a2, $a1
    /* 3F538 8003E938 10200003 */  beqz       $at, .L8003E948
    /* 3F53C 8003E93C 8C420014 */   lw        $v0, 0x14($v0)
    /* 3F540 8003E940 5440FFFC */  bnel       $v0, $zero, .L8003E934
    /* 3F544 8003E944 24C60001 */   addiu     $a2, $a2, 0x1
  .L8003E948:
    /* 3F548 8003E948 50400003 */  beql       $v0, $zero, .L8003E958
    /* 3F54C 8003E94C 00601025 */   or        $v0, $v1, $zero
    /* 3F550 8003E950 24430020 */  addiu      $v1, $v0, 0x20
  .L8003E954:
    /* 3F554 8003E954 00601025 */  or         $v0, $v1, $zero
  .L8003E958:
    /* 3F558 8003E958 03E00008 */  jr         $ra
    /* 3F55C 8003E95C 00000000 */   nop
endlabel texGetFrame

/* looks a texture up in the list of loaded ones */
glabel texFindLoaded
    /* 3F560 8003E960 3C03800B */  lui        $v1, %hi(D_800B49B0)
    /* 3F564 8003E964 8C6349B0 */  lw         $v1, %lo(D_800B49B0)($v1)
    /* 3F568 8003E968 00001025 */  or         $v0, $zero, $zero
    /* 3F56C 8003E96C 3C05800B */  lui        $a1, %hi(D_800B49A8)
    /* 3F570 8003E970 5860000E */  blezl      $v1, .L8003E9AC
    /* 3F574 8003E974 00001025 */   or        $v0, $zero, $zero
    /* 3F578 8003E978 8CA549A8 */  lw         $a1, %lo(D_800B49A8)($a1)
    /* 3F57C 8003E97C 000278C0 */  sll        $t7, $v0, 3
  .L8003E980:
    /* 3F580 8003E980 00AF3021 */  addu       $a2, $a1, $t7
    /* 3F584 8003E984 8CD80000 */  lw         $t8, 0x0($a2)
    /* 3F588 8003E988 24420001 */  addiu      $v0, $v0, 0x1
    /* 3F58C 8003E98C 0043082A */  slt        $at, $v0, $v1
    /* 3F590 8003E990 14980003 */  bne        $a0, $t8, .L8003E9A0
    /* 3F594 8003E994 00000000 */   nop
    /* 3F598 8003E998 03E00008 */  jr         $ra
    /* 3F59C 8003E99C 8CC20004 */   lw        $v0, 0x4($a2)
  .L8003E9A0:
    /* 3F5A0 8003E9A0 5420FFF7 */  bnel       $at, $zero, .L8003E980
    /* 3F5A4 8003E9A4 000278C0 */   sll       $t7, $v0, 3
    /* 3F5A8 8003E9A8 00001025 */  or         $v0, $zero, $zero
  .L8003E9AC:
    /* 3F5AC 8003E9AC 03E00008 */  jr         $ra
    /* 3F5B0 8003E9B0 00000000 */   nop
endlabel texFindLoaded

/* render mode bits texSetup must leave out */
glabel texBlockModes
    /* 3F5B4 8003E9B4 3C028009 */  lui        $v0, %hi(D_80092A48)
    /* 3F5B8 8003E9B8 24422A48 */  addiu      $v0, $v0, %lo(D_80092A48)
    /* 3F5BC 8003E9BC 8C4E0000 */  lw         $t6, 0x0($v0)
    /* 3F5C0 8003E9C0 01C47825 */  or         $t7, $t6, $a0
    /* 3F5C4 8003E9C4 AC4F0000 */  sw         $t7, 0x0($v0)
    /* 3F5C8 8003E9C8 03E00008 */  jr         $ra
    /* 3F5CC 8003E9CC 00000000 */   nop
endlabel texBlockModes

/* undoes texBlockModes */
glabel texAllowModes
    /* 3F5D0 8003E9D0 3C028009 */  lui        $v0, %hi(D_80092A48)
    /* 3F5D4 8003E9D4 24422A48 */  addiu      $v0, $v0, %lo(D_80092A48)
    /* 3F5D8 8003E9D8 8C4E0000 */  lw         $t6, 0x0($v0)
    /* 3F5DC 8003E9DC 00807827 */  not        $t7, $a0
    /* 3F5E0 8003E9E0 01CFC024 */  and        $t8, $t6, $t7
    /* 3F5E4 8003E9E4 AC580000 */  sw         $t8, 0x0($v0)
    /* 3F5E8 8003E9E8 03E00008 */  jr         $ra
    /* 3F5EC 8003E9EC 00000000 */   nop
endlabel texAllowModes

/* Runs the picture effect that is asked for on the finished frame. */
glabel pictureEffectRun
    /* 3F5F0 8003E9F0 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 3F5F4 8003E9F4 3C038009 */  lui        $v1, %hi(D_80092A50)
    /* 3F5F8 8003E9F8 24632A50 */  addiu      $v1, $v1, %lo(D_80092A50)
    /* 3F5FC 8003E9FC AFBF0014 */  sw         $ra, 0x14($sp)
    /* 3F600 8003EA00 AFA40018 */  sw         $a0, 0x18($sp)
    /* 3F604 8003EA04 AFA5001C */  sw         $a1, 0x1C($sp)
    /* 3F608 8003EA08 8C620000 */  lw         $v0, 0x0($v1)
    /* 3F60C 8003EA0C 3C01800B */  lui        $at, %hi(D_800B49E0)
    /* 3F610 8003EA10 18400026 */  blez       $v0, .L8003EAAC
    /* 3F614 8003EA14 00000000 */   nop
    /* 3F618 8003EA18 2401000A */  addiu      $at, $zero, 0xA
    /* 3F61C 8003EA1C 14410007 */  bne        $v0, $at, .L8003EA3C
    /* 3F620 8003EA20 3C02800B */   lui       $v0, %hi(D_800B49E0)
    /* 3F624 8003EA24 8C4249E0 */  lw         $v0, %lo(D_800B49E0)($v0)
    /* 3F628 8003EA28 14400004 */  bnez       $v0, .L8003EA3C
    /* 3F62C 8003EA2C 3C028009 */   lui       $v0, %hi(D_80092A54)
    /* 3F630 8003EA30 8C422A54 */  lw         $v0, %lo(D_80092A54)($v0)
    /* 3F634 8003EA34 3C01800B */  lui        $at, %hi(D_800B49E0)
    /* 3F638 8003EA38 AC2249E0 */  sw         $v0, %lo(D_800B49E0)($at)
  .L8003EA3C:
    /* 3F63C 8003EA3C 0C001293 */  jal        camGetBarHeight
    /* 3F640 8003EA40 00000000 */   nop
    /* 3F644 8003EA44 3C038009 */  lui        $v1, %hi(D_80092A50)
    /* 3F648 8003EA48 24632A50 */  addiu      $v1, $v1, %lo(D_80092A50)
    /* 3F64C 8003EA4C 3C058009 */  lui        $a1, %hi(D_80092A54)
    /* 3F650 8003EA50 8CA52A54 */  lw         $a1, %lo(D_80092A54)($a1)
    /* 3F654 8003EA54 8C660000 */  lw         $a2, 0x0($v1)
    /* 3F658 8003EA58 8FA40018 */  lw         $a0, 0x18($sp)
    /* 3F65C 8003EA5C 0C00FF9C */  jal        pictureEffectApply
    /* 3F660 8003EA60 00403825 */   or        $a3, $v0, $zero
    /* 3F664 8003EA64 3C038009 */  lui        $v1, %hi(D_80092A50)
    /* 3F668 8003EA68 24632A50 */  addiu      $v1, $v1, %lo(D_80092A50)
    /* 3F66C 8003EA6C 8C6E0000 */  lw         $t6, 0x0($v1)
    /* 3F670 8003EA70 2401000A */  addiu      $at, $zero, 0xA
    /* 3F674 8003EA74 3C02800B */  lui        $v0, %hi(D_800B49E0)
    /* 3F678 8003EA78 15C1000A */  bne        $t6, $at, .L8003EAA4
    /* 3F67C 8003EA7C 8FAF001C */   lw        $t7, 0x1C($sp)
    /* 3F680 8003EA80 8C4249E0 */  lw         $v0, %lo(D_800B49E0)($v0)
    /* 3F684 8003EA84 3C01800B */  lui        $at, %hi(D_800B49E0)
    /* 3F688 8003EA88 004F1023 */  subu       $v0, $v0, $t7
    /* 3F68C 8003EA8C 1C400008 */  bgtz       $v0, .L8003EAB0
    /* 3F690 8003EA90 AC2249E0 */   sw        $v0, %lo(D_800B49E0)($at)
    /* 3F694 8003EA94 AC600000 */  sw         $zero, 0x0($v1)
    /* 3F698 8003EA98 3C01800B */  lui        $at, %hi(D_800B49E0)
    /* 3F69C 8003EA9C 10000004 */  b          .L8003EAB0
    /* 3F6A0 8003EAA0 AC2049E0 */   sw        $zero, %lo(D_800B49E0)($at)
  .L8003EAA4:
    /* 3F6A4 8003EAA4 10000002 */  b          .L8003EAB0
    /* 3F6A8 8003EAA8 AC600000 */   sw        $zero, 0x0($v1)
  .L8003EAAC:
    /* 3F6AC 8003EAAC AC2049E0 */  sw         $zero, %lo(D_800B49E0)($at)
  .L8003EAB0:
    /* 3F6B0 8003EAB0 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 3F6B4 8003EAB4 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 3F6B8 8003EAB8 03E00008 */  jr         $ra
    /* 3F6BC 8003EABC 00000000 */   nop
endlabel pictureEffectRun

/* Copies a line shifted sideways, with a soft edge. */
glabel pictureShiftLine
    /* 3F6C0 8003EAC0 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 3F6C4 8003EAC4 AFB10018 */  sw         $s1, 0x18($sp)
    /* 3F6C8 8003EAC8 AFB00014 */  sw         $s0, 0x14($sp)
    /* 3F6CC 8003EACC 00C08025 */  or         $s0, $a2, $zero
    /* 3F6D0 8003EAD0 00E08825 */  or         $s1, $a3, $zero
    /* 3F6D4 8003EAD4 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 3F6D8 8003EAD8 AFA40030 */  sw         $a0, 0x30($sp)
    /* 3F6DC 8003EADC AFA50034 */  sw         $a1, 0x34($sp)
    /* 3F6E0 8003EAE0 1A00001C */  blez       $s0, .L8003EB54
    /* 3F6E4 8003EAE4 02202025 */   or        $a0, $s1, $zero
    /* 3F6E8 8003EAE8 8FAF0034 */  lw         $t7, 0x34($sp)
    /* 3F6EC 8003EAEC 00107040 */  sll        $t6, $s0, 1
    /* 3F6F0 8003EAF0 01D12021 */  addu       $a0, $t6, $s1
    /* 3F6F4 8003EAF4 AFA40028 */  sw         $a0, 0x28($sp)
    /* 3F6F8 8003EAF8 8FA50030 */  lw         $a1, 0x30($sp)
    /* 3F6FC 8003EAFC 0C00FB23 */  jal        pictureMovePixels
    /* 3F700 8003EB00 01F03023 */   subu      $a2, $t7, $s0
    /* 3F704 8003EB04 26050001 */  addiu      $a1, $s0, 0x1
    /* 3F708 8003EB08 0005C040 */  sll        $t8, $a1, 1
    /* 3F70C 8003EB0C 03002825 */  or         $a1, $t8, $zero
    /* 3F710 8003EB10 0C01F3F8 */  jal        bzero
    /* 3F714 8003EB14 02202025 */   or        $a0, $s1, $zero
    /* 3F718 8003EB18 2A01000B */  slti       $at, $s0, 0xB
    /* 3F71C 8003EB1C 14200003 */  bnez       $at, .L8003EB2C
    /* 3F720 8003EB20 8FB90028 */   lw        $t9, 0x28($sp)
    /* 3F724 8003EB24 10000002 */  b          .L8003EB30
    /* 3F728 8003EB28 2407000A */   addiu     $a3, $zero, 0xA
  .L8003EB2C:
    /* 3F72C 8003EB2C 02003825 */  or         $a3, $s0, $zero
  .L8003EB30:
    /* 3F730 8003EB30 00104840 */  sll        $t1, $s0, 1
    /* 3F734 8003EB34 02295021 */  addu       $t2, $s1, $t1
    /* 3F738 8003EB38 00074040 */  sll        $t0, $a3, 1
    /* 3F73C 8003EB3C 03282023 */  subu       $a0, $t9, $t0
    /* 3F740 8003EB40 95460002 */  lhu        $a2, 0x2($t2)
    /* 3F744 8003EB44 0C00FCB1 */  jal        pictureBlendPixels
    /* 3F748 8003EB48 00002825 */   or        $a1, $zero, $zero
    /* 3F74C 8003EB4C 1000001D */  b          .L8003EBC4
    /* 3F750 8003EB50 8FBF001C */   lw        $ra, 0x1C($sp)
  .L8003EB54:
    /* 3F754 8003EB54 8FAC0034 */  lw         $t4, 0x34($sp)
    /* 3F758 8003EB58 00108023 */  negu       $s0, $s0
    /* 3F75C 8003EB5C 8FAB0030 */  lw         $t3, 0x30($sp)
    /* 3F760 8003EB60 00101040 */  sll        $v0, $s0, 1
    /* 3F764 8003EB64 01903023 */  subu       $a2, $t4, $s0
    /* 3F768 8003EB68 AFA60024 */  sw         $a2, 0x24($sp)
    /* 3F76C 8003EB6C AFA20028 */  sw         $v0, 0x28($sp)
    /* 3F770 8003EB70 0C00FB23 */  jal        pictureMovePixels
    /* 3F774 8003EB74 004B2821 */   addu      $a1, $v0, $t3
    /* 3F778 8003EB78 8FA60024 */  lw         $a2, 0x24($sp)
    /* 3F77C 8003EB7C 8FA50028 */  lw         $a1, 0x28($sp)
    /* 3F780 8003EB80 00066840 */  sll        $t5, $a2, 1
    /* 3F784 8003EB84 0C01F3F8 */  jal        bzero
    /* 3F788 8003EB88 01B12021 */   addu      $a0, $t5, $s1
    /* 3F78C 8003EB8C 2A01000B */  slti       $at, $s0, 0xB
    /* 3F790 8003EB90 14200003 */  bnez       $at, .L8003EBA0
    /* 3F794 8003EB94 8FAE0034 */   lw        $t6, 0x34($sp)
    /* 3F798 8003EB98 10000002 */  b          .L8003EBA4
    /* 3F79C 8003EB9C 2407000A */   addiu     $a3, $zero, 0xA
  .L8003EBA0:
    /* 3F7A0 8003EBA0 02003825 */  or         $a3, $s0, $zero
  .L8003EBA4:
    /* 3F7A4 8003EBA4 8FB90028 */  lw         $t9, 0x28($sp)
    /* 3F7A8 8003EBA8 000E7840 */  sll        $t7, $t6, 1
    /* 3F7AC 8003EBAC 01F1C021 */  addu       $t8, $t7, $s1
    /* 3F7B0 8003EBB0 03192023 */  subu       $a0, $t8, $t9
    /* 3F7B4 8003EBB4 9485FFFC */  lhu        $a1, -0x4($a0)
    /* 3F7B8 8003EBB8 0C00FCB1 */  jal        pictureBlendPixels
    /* 3F7BC 8003EBBC 00003025 */   or        $a2, $zero, $zero
    /* 3F7C0 8003EBC0 8FBF001C */  lw         $ra, 0x1C($sp)
  .L8003EBC4:
    /* 3F7C4 8003EBC4 8FB00014 */  lw         $s0, 0x14($sp)
    /* 3F7C8 8003EBC8 8FB10018 */  lw         $s1, 0x18($sp)
    /* 3F7CC 8003EBCC 03E00008 */  jr         $ra
    /* 3F7D0 8003EBD0 27BD0030 */   addiu     $sp, $sp, 0x30
endlabel pictureShiftLine

/* Stretches each line of the frame about its middle and mixes it in. */
glabel pictureStretch
    /* 3F7D4 8003EBD4 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 3F7D8 8003EBD8 AFBF0034 */  sw         $ra, 0x34($sp)
    /* 3F7DC 8003EBDC AFB60030 */  sw         $s6, 0x30($sp)
    /* 3F7E0 8003EBE0 AFB5002C */  sw         $s5, 0x2C($sp)
    /* 3F7E4 8003EBE4 AFB40028 */  sw         $s4, 0x28($sp)
    /* 3F7E8 8003EBE8 AFB30024 */  sw         $s3, 0x24($sp)
    /* 3F7EC 8003EBEC AFB20020 */  sw         $s2, 0x20($sp)
    /* 3F7F0 8003EBF0 AFB1001C */  sw         $s1, 0x1C($sp)
    /* 3F7F4 8003EBF4 AFB00018 */  sw         $s0, 0x18($sp)
    /* 3F7F8 8003EBF8 00802825 */  or         $a1, $a0, $zero
    /* 3F7FC 8003EBFC 0C0175B2 */  jal        viGetSize
    /* 3F800 8003EC00 AFA50038 */   sw        $a1, 0x38($sp)
    /* 3F804 8003EC04 8FA50038 */  lw         $a1, 0x38($sp)
    /* 3F808 8003EC08 3043FFFF */  andi       $v1, $v0, 0xFFFF
    /* 3F80C 8003EC0C 3C10800C */  lui        $s0, %hi(D_800BCCA8)
    /* 3F810 8003EC10 3C11800C */  lui        $s1, %hi(D_800BCCAC)
    /* 3F814 8003EC14 00022403 */  sra        $a0, $v0, 16
    /* 3F818 8003EC18 0060A025 */  or         $s4, $v1, $zero
    /* 3F81C 8003EC1C 8E10CCA8 */  lw         $s0, %lo(D_800BCCA8)($s0)
    /* 3F820 8003EC20 8E31CCAC */  lw         $s1, %lo(D_800BCCAC)($s1)
    /* 3F824 8003EC24 2492FFFF */  addiu      $s2, $a0, -0x1
    /* 3F828 8003EC28 1080000E */  beqz       $a0, .L8003EC64
    /* 3F82C 8003EC2C 00652823 */   subu      $a1, $v1, $a1
    /* 3F830 8003EC30 0005A840 */  sll        $s5, $a1, 1
    /* 3F834 8003EC34 0075B023 */  subu       $s6, $v1, $s5
    /* 3F838 8003EC38 00039840 */  sll        $s3, $v1, 1
  .L8003EC3C:
    /* 3F83C 8003EC3C 02B02021 */  addu       $a0, $s5, $s0
    /* 3F840 8003EC40 02C02825 */  or         $a1, $s6, $zero
    /* 3F844 8003EC44 02803025 */  or         $a2, $s4, $zero
    /* 3F848 8003EC48 0C00FC7B */  jal        pictureStretchLine
    /* 3F84C 8003EC4C 02203825 */   or        $a3, $s1, $zero
    /* 3F850 8003EC50 02401025 */  or         $v0, $s2, $zero
    /* 3F854 8003EC54 02138021 */  addu       $s0, $s0, $s3
    /* 3F858 8003EC58 02338821 */  addu       $s1, $s1, $s3
    /* 3F85C 8003EC5C 1640FFF7 */  bnez       $s2, .L8003EC3C
    /* 3F860 8003EC60 2652FFFF */   addiu     $s2, $s2, -0x1
  .L8003EC64:
    /* 3F864 8003EC64 8FBF0034 */  lw         $ra, 0x34($sp)
    /* 3F868 8003EC68 8FB00018 */  lw         $s0, 0x18($sp)
    /* 3F86C 8003EC6C 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 3F870 8003EC70 8FB20020 */  lw         $s2, 0x20($sp)
    /* 3F874 8003EC74 8FB30024 */  lw         $s3, 0x24($sp)
    /* 3F878 8003EC78 8FB40028 */  lw         $s4, 0x28($sp)
    /* 3F87C 8003EC7C 8FB5002C */  lw         $s5, 0x2C($sp)
    /* 3F880 8003EC80 8FB60030 */  lw         $s6, 0x30($sp)
    /* 3F884 8003EC84 03E00008 */  jr         $ra
    /* 3F888 8003EC88 27BD0038 */   addiu     $sp, $sp, 0x38
endlabel pictureStretch

/* Moves 16-bit pixels, also when the areas overlap. */
glabel pictureMovePixels
    /* 3F88C 8003EC8C 0085082B */  sltu       $at, $a0, $a1
    /* 3F890 8003EC90 1020000D */  beqz       $at, .L8003ECC8
    /* 3F894 8003EC94 00061840 */   sll       $v1, $a2, 1
    /* 3F898 8003EC98 00C01025 */  or         $v0, $a2, $zero
    /* 3F89C 8003EC9C 10C00016 */  beqz       $a2, .L8003ECF8
    /* 3F8A0 8003ECA0 24C6FFFF */   addiu     $a2, $a2, -0x1
  .L8003ECA4:
    /* 3F8A4 8003ECA4 94AE0000 */  lhu        $t6, 0x0($a1)
    /* 3F8A8 8003ECA8 00C01025 */  or         $v0, $a2, $zero
    /* 3F8AC 8003ECAC 24840002 */  addiu      $a0, $a0, 0x2
    /* 3F8B0 8003ECB0 24A50002 */  addiu      $a1, $a1, 0x2
    /* 3F8B4 8003ECB4 A48EFFFE */  sh         $t6, -0x2($a0)
    /* 3F8B8 8003ECB8 14C0FFFA */  bnez       $a2, .L8003ECA4
    /* 3F8BC 8003ECBC 24C6FFFF */   addiu     $a2, $a2, -0x1
    /* 3F8C0 8003ECC0 03E00008 */  jr         $ra
    /* 3F8C4 8003ECC4 00000000 */   nop
  .L8003ECC8:
    /* 3F8C8 8003ECC8 00C01025 */  or         $v0, $a2, $zero
    /* 3F8CC 8003ECCC 00832021 */  addu       $a0, $a0, $v1
    /* 3F8D0 8003ECD0 00A32821 */  addu       $a1, $a1, $v1
    /* 3F8D4 8003ECD4 10C00008 */  beqz       $a2, .L8003ECF8
    /* 3F8D8 8003ECD8 24C6FFFF */   addiu     $a2, $a2, -0x1
  .L8003ECDC:
    /* 3F8DC 8003ECDC 94AF0000 */  lhu        $t7, 0x0($a1)
    /* 3F8E0 8003ECE0 00C01025 */  or         $v0, $a2, $zero
    /* 3F8E4 8003ECE4 2484FFFE */  addiu      $a0, $a0, -0x2
    /* 3F8E8 8003ECE8 24A5FFFE */  addiu      $a1, $a1, -0x2
    /* 3F8EC 8003ECEC A48F0002 */  sh         $t7, 0x2($a0)
    /* 3F8F0 8003ECF0 14C0FFFA */  bnez       $a2, .L8003ECDC
    /* 3F8F4 8003ECF4 24C6FFFF */   addiu     $a2, $a2, -0x1
  .L8003ECF8:
    /* 3F8F8 8003ECF8 03E00008 */  jr         $ra
    /* 3F8FC 8003ECFC 00000000 */   nop
endlabel pictureMovePixels

/* Like pictureMovePixels, with darker pixels at both ends. */
glabel pictureMovePixelsSoft
    /* 3F900 8003ED00 0085082B */  sltu       $at, $a0, $a1
    /* 3F904 8003ED04 10200044 */  beqz       $at, .L8003EE18
    /* 3F908 8003ED08 00061040 */   sll       $v0, $a2, 1
    /* 3F90C 8003ED0C 94AE0000 */  lhu        $t6, 0x0($a1)
    /* 3F910 8003ED10 2403C631 */  addiu      $v1, $zero, -0x39CF
    /* 3F914 8003ED14 2407E739 */  addiu      $a3, $zero, -0x18C7
    /* 3F918 8003ED18 01C37824 */  and        $t7, $t6, $v1
    /* 3F91C 8003ED1C 000FC0C3 */  sra        $t8, $t7, 3
    /* 3F920 8003ED20 A4980000 */  sh         $t8, 0x0($a0)
    /* 3F924 8003ED24 94B90002 */  lhu        $t9, 0x2($a1)
    /* 3F928 8003ED28 2408F7BD */  addiu      $t0, $zero, -0x843
    /* 3F92C 8003ED2C 24C6FFF4 */  addiu      $a2, $a2, -0xC
    /* 3F930 8003ED30 03274824 */  and        $t1, $t9, $a3
    /* 3F934 8003ED34 00095083 */  sra        $t2, $t1, 2
    /* 3F938 8003ED38 A48A0002 */  sh         $t2, 0x2($a0)
    /* 3F93C 8003ED3C 94AB0004 */  lhu        $t3, 0x4($a1)
    /* 3F940 8003ED40 00C01025 */  or         $v0, $a2, $zero
    /* 3F944 8003ED44 2484000C */  addiu      $a0, $a0, 0xC
    /* 3F948 8003ED48 01676024 */  and        $t4, $t3, $a3
    /* 3F94C 8003ED4C 000C6883 */  sra        $t5, $t4, 2
    /* 3F950 8003ED50 A48DFFF8 */  sh         $t5, -0x8($a0)
    /* 3F954 8003ED54 94AE0006 */  lhu        $t6, 0x6($a1)
    /* 3F958 8003ED58 24A5000C */  addiu      $a1, $a1, 0xC
    /* 3F95C 8003ED5C 01C87824 */  and        $t7, $t6, $t0
    /* 3F960 8003ED60 000FC043 */  sra        $t8, $t7, 1
    /* 3F964 8003ED64 A498FFFA */  sh         $t8, -0x6($a0)
    /* 3F968 8003ED68 94B9FFFC */  lhu        $t9, -0x4($a1)
    /* 3F96C 8003ED6C 03284824 */  and        $t1, $t9, $t0
    /* 3F970 8003ED70 00095043 */  sra        $t2, $t1, 1
    /* 3F974 8003ED74 A48AFFFC */  sh         $t2, -0x4($a0)
    /* 3F978 8003ED78 94ABFFFE */  lhu        $t3, -0x2($a1)
    /* 3F97C 8003ED7C 01686024 */  and        $t4, $t3, $t0
    /* 3F980 8003ED80 000C6843 */  sra        $t5, $t4, 1
    /* 3F984 8003ED84 A48DFFFE */  sh         $t5, -0x2($a0)
    /* 3F988 8003ED88 10C00008 */  beqz       $a2, .L8003EDAC
    /* 3F98C 8003ED8C 24C6FFFF */   addiu     $a2, $a2, -0x1
  .L8003ED90:
    /* 3F990 8003ED90 94AE0000 */  lhu        $t6, 0x0($a1)
    /* 3F994 8003ED94 00C01025 */  or         $v0, $a2, $zero
    /* 3F998 8003ED98 24840002 */  addiu      $a0, $a0, 0x2
    /* 3F99C 8003ED9C 24A50002 */  addiu      $a1, $a1, 0x2
    /* 3F9A0 8003EDA0 A48EFFFE */  sh         $t6, -0x2($a0)
    /* 3F9A4 8003EDA4 14C0FFFA */  bnez       $a2, .L8003ED90
    /* 3F9A8 8003EDA8 24C6FFFF */   addiu     $a2, $a2, -0x1
  .L8003EDAC:
    /* 3F9AC 8003EDAC 94AF0000 */  lhu        $t7, 0x0($a1)
    /* 3F9B0 8003EDB0 2484000A */  addiu      $a0, $a0, 0xA
    /* 3F9B4 8003EDB4 24A5000A */  addiu      $a1, $a1, 0xA
    /* 3F9B8 8003EDB8 01E8C024 */  and        $t8, $t7, $t0
    /* 3F9BC 8003EDBC 0018C843 */  sra        $t9, $t8, 1
    /* 3F9C0 8003EDC0 A499FFF6 */  sh         $t9, -0xA($a0)
    /* 3F9C4 8003EDC4 94A9FFF8 */  lhu        $t1, -0x8($a1)
    /* 3F9C8 8003EDC8 01285024 */  and        $t2, $t1, $t0
    /* 3F9CC 8003EDCC 000A5843 */  sra        $t3, $t2, 1
    /* 3F9D0 8003EDD0 A48BFFF8 */  sh         $t3, -0x8($a0)
    /* 3F9D4 8003EDD4 94ACFFFA */  lhu        $t4, -0x6($a1)
    /* 3F9D8 8003EDD8 01886824 */  and        $t5, $t4, $t0
    /* 3F9DC 8003EDDC 000D7043 */  sra        $t6, $t5, 1
    /* 3F9E0 8003EDE0 A48EFFFA */  sh         $t6, -0x6($a0)
    /* 3F9E4 8003EDE4 94AFFFFC */  lhu        $t7, -0x4($a1)
    /* 3F9E8 8003EDE8 01E7C024 */  and        $t8, $t7, $a3
    /* 3F9EC 8003EDEC 0018C883 */  sra        $t9, $t8, 2
    /* 3F9F0 8003EDF0 A499FFFC */  sh         $t9, -0x4($a0)
    /* 3F9F4 8003EDF4 94A9FFFE */  lhu        $t1, -0x2($a1)
    /* 3F9F8 8003EDF8 01275024 */  and        $t2, $t1, $a3
    /* 3F9FC 8003EDFC 000A5883 */  sra        $t3, $t2, 2
    /* 3FA00 8003EE00 A48BFFFE */  sh         $t3, -0x2($a0)
    /* 3FA04 8003EE04 94AC0000 */  lhu        $t4, 0x0($a1)
    /* 3FA08 8003EE08 01836824 */  and        $t5, $t4, $v1
    /* 3FA0C 8003EE0C 000D70C3 */  sra        $t6, $t5, 3
    /* 3FA10 8003EE10 03E00008 */  jr         $ra
    /* 3FA14 8003EE14 A48E0000 */   sh        $t6, 0x0($a0)
  .L8003EE18:
    /* 3FA18 8003EE18 00A22821 */  addu       $a1, $a1, $v0
    /* 3FA1C 8003EE1C 94AF0000 */  lhu        $t7, 0x0($a1)
    /* 3FA20 8003EE20 2403C631 */  addiu      $v1, $zero, -0x39CF
    /* 3FA24 8003EE24 00822021 */  addu       $a0, $a0, $v0
    /* 3FA28 8003EE28 01E3C024 */  and        $t8, $t7, $v1
    /* 3FA2C 8003EE2C 0018C8C3 */  sra        $t9, $t8, 3
    /* 3FA30 8003EE30 A4990000 */  sh         $t9, 0x0($a0)
    /* 3FA34 8003EE34 94A9FFFE */  lhu        $t1, -0x2($a1)
    /* 3FA38 8003EE38 2407E739 */  addiu      $a3, $zero, -0x18C7
    /* 3FA3C 8003EE3C 2408F7BD */  addiu      $t0, $zero, -0x843
    /* 3FA40 8003EE40 01275024 */  and        $t2, $t1, $a3
    /* 3FA44 8003EE44 000A5883 */  sra        $t3, $t2, 2
    /* 3FA48 8003EE48 A48BFFFE */  sh         $t3, -0x2($a0)
    /* 3FA4C 8003EE4C 94ACFFFC */  lhu        $t4, -0x4($a1)
    /* 3FA50 8003EE50 24C6FFF4 */  addiu      $a2, $a2, -0xC
    /* 3FA54 8003EE54 00C01025 */  or         $v0, $a2, $zero
    /* 3FA58 8003EE58 01876824 */  and        $t5, $t4, $a3
    /* 3FA5C 8003EE5C 000D7083 */  sra        $t6, $t5, 2
    /* 3FA60 8003EE60 A48EFFFC */  sh         $t6, -0x4($a0)
    /* 3FA64 8003EE64 94AFFFFA */  lhu        $t7, -0x6($a1)
    /* 3FA68 8003EE68 2484FFF4 */  addiu      $a0, $a0, -0xC
    /* 3FA6C 8003EE6C 24A5FFF4 */  addiu      $a1, $a1, -0xC
    /* 3FA70 8003EE70 01E8C024 */  and        $t8, $t7, $t0
    /* 3FA74 8003EE74 0018C843 */  sra        $t9, $t8, 1
    /* 3FA78 8003EE78 A4990006 */  sh         $t9, 0x6($a0)
    /* 3FA7C 8003EE7C 94A90004 */  lhu        $t1, 0x4($a1)
    /* 3FA80 8003EE80 01285024 */  and        $t2, $t1, $t0
    /* 3FA84 8003EE84 000A5843 */  sra        $t3, $t2, 1
    /* 3FA88 8003EE88 A48B0004 */  sh         $t3, 0x4($a0)
    /* 3FA8C 8003EE8C 94AC0002 */  lhu        $t4, 0x2($a1)
    /* 3FA90 8003EE90 01886824 */  and        $t5, $t4, $t0
    /* 3FA94 8003EE94 000D7043 */  sra        $t6, $t5, 1
    /* 3FA98 8003EE98 A48E0002 */  sh         $t6, 0x2($a0)
    /* 3FA9C 8003EE9C 10C00008 */  beqz       $a2, .L8003EEC0
    /* 3FAA0 8003EEA0 24C6FFFF */   addiu     $a2, $a2, -0x1
  .L8003EEA4:
    /* 3FAA4 8003EEA4 94AF0000 */  lhu        $t7, 0x0($a1)
    /* 3FAA8 8003EEA8 00C01025 */  or         $v0, $a2, $zero
    /* 3FAAC 8003EEAC 2484FFFE */  addiu      $a0, $a0, -0x2
    /* 3FAB0 8003EEB0 24A5FFFE */  addiu      $a1, $a1, -0x2
    /* 3FAB4 8003EEB4 A48F0002 */  sh         $t7, 0x2($a0)
    /* 3FAB8 8003EEB8 14C0FFFA */  bnez       $a2, .L8003EEA4
    /* 3FABC 8003EEBC 24C6FFFF */   addiu     $a2, $a2, -0x1
  .L8003EEC0:
    /* 3FAC0 8003EEC0 94B80000 */  lhu        $t8, 0x0($a1)
    /* 3FAC4 8003EEC4 2484FFF6 */  addiu      $a0, $a0, -0xA
    /* 3FAC8 8003EEC8 24A5FFF6 */  addiu      $a1, $a1, -0xA
    /* 3FACC 8003EECC 0308C824 */  and        $t9, $t8, $t0
    /* 3FAD0 8003EED0 00194843 */  sra        $t1, $t9, 1
    /* 3FAD4 8003EED4 A489000A */  sh         $t1, 0xA($a0)
    /* 3FAD8 8003EED8 94AA0008 */  lhu        $t2, 0x8($a1)
    /* 3FADC 8003EEDC 01485824 */  and        $t3, $t2, $t0
    /* 3FAE0 8003EEE0 000B6043 */  sra        $t4, $t3, 1
    /* 3FAE4 8003EEE4 A48C0008 */  sh         $t4, 0x8($a0)
    /* 3FAE8 8003EEE8 94AD0006 */  lhu        $t5, 0x6($a1)
    /* 3FAEC 8003EEEC 01A87024 */  and        $t6, $t5, $t0
    /* 3FAF0 8003EEF0 000E7843 */  sra        $t7, $t6, 1
    /* 3FAF4 8003EEF4 A48F0006 */  sh         $t7, 0x6($a0)
    /* 3FAF8 8003EEF8 94B80004 */  lhu        $t8, 0x4($a1)
    /* 3FAFC 8003EEFC 0307C824 */  and        $t9, $t8, $a3
    /* 3FB00 8003EF00 00194883 */  sra        $t1, $t9, 2
    /* 3FB04 8003EF04 A4890004 */  sh         $t1, 0x4($a0)
    /* 3FB08 8003EF08 94AA0002 */  lhu        $t2, 0x2($a1)
    /* 3FB0C 8003EF0C 01475824 */  and        $t3, $t2, $a3
    /* 3FB10 8003EF10 000B6083 */  sra        $t4, $t3, 2
    /* 3FB14 8003EF14 A48C0002 */  sh         $t4, 0x2($a0)
    /* 3FB18 8003EF18 94AD0000 */  lhu        $t5, 0x0($a1)
    /* 3FB1C 8003EF1C 01A37024 */  and        $t6, $t5, $v1
    /* 3FB20 8003EF20 000E78C3 */  sra        $t7, $t6, 3
    /* 3FB24 8003EF24 A48F0000 */  sh         $t7, 0x0($a0)
    /* 3FB28 8003EF28 03E00008 */  jr         $ra
    /* 3FB2C 8003EF2C 00000000 */   nop
endlabel pictureMovePixelsSoft

/* Shifts every line by the difference of two sine waves. */
glabel pictureWave
    /* 3FB30 8003EF30 27BDFFB8 */  addiu      $sp, $sp, -0x48
    /* 3FB34 8003EF34 AFBE0038 */  sw         $fp, 0x38($sp)
    /* 3FB38 8003EF38 AFB00018 */  sw         $s0, 0x18($sp)
    /* 3FB3C 8003EF3C 00808025 */  or         $s0, $a0, $zero
    /* 3FB40 8003EF40 00E0F025 */  or         $fp, $a3, $zero
    /* 3FB44 8003EF44 AFBF003C */  sw         $ra, 0x3C($sp)
    /* 3FB48 8003EF48 AFB70034 */  sw         $s7, 0x34($sp)
    /* 3FB4C 8003EF4C AFB60030 */  sw         $s6, 0x30($sp)
    /* 3FB50 8003EF50 AFB5002C */  sw         $s5, 0x2C($sp)
    /* 3FB54 8003EF54 AFB40028 */  sw         $s4, 0x28($sp)
    /* 3FB58 8003EF58 AFB30024 */  sw         $s3, 0x24($sp)
    /* 3FB5C 8003EF5C AFB20020 */  sw         $s2, 0x20($sp)
    /* 3FB60 8003EF60 AFB1001C */  sw         $s1, 0x1C($sp)
    /* 3FB64 8003EF64 AFA5004C */  sw         $a1, 0x4C($sp)
    /* 3FB68 8003EF68 AFA60050 */  sw         $a2, 0x50($sp)
    /* 3FB6C 8003EF6C 0C0175B2 */  jal        viGetSize
    /* 3FB70 8003EF70 00000000 */   nop
    /* 3FB74 8003EF74 00021C03 */  sra        $v1, $v0, 16
    /* 3FB78 8003EF78 3C14800C */  lui        $s4, %hi(D_800BCCAC)
    /* 3FB7C 8003EF7C 3C15800C */  lui        $s5, %hi(D_800BCCA8)
    /* 3FB80 8003EF80 3045FFFF */  andi       $a1, $v0, 0xFFFF
    /* 3FB84 8003EF84 AFA30040 */  sw         $v1, 0x40($sp)
    /* 3FB88 8003EF88 8E94CCAC */  lw         $s4, %lo(D_800BCCAC)($s4)
    /* 3FB8C 8003EF8C 8EB5CCA8 */  lw         $s5, %lo(D_800BCCA8)($s5)
    /* 3FB90 8003EF90 1860002C */  blez       $v1, .L8003F044
    /* 3FB94 8003EF94 0000B025 */   or        $s6, $zero, $zero
    /* 3FB98 8003EF98 03C09025 */  or         $s2, $fp, $zero
    /* 3FB9C 8003EF9C 8FBE0058 */  lw         $fp, 0x58($sp)
    /* 3FBA0 8003EFA0 8FB7005C */  lw         $s7, 0x5C($sp)
    /* 3FBA4 8003EFA4 02008825 */  or         $s1, $s0, $zero
    /* 3FBA8 8003EFA8 00059840 */  sll        $s3, $a1, 1
    /* 3FBAC 8003EFAC AFA50044 */  sw         $a1, 0x44($sp)
  .L8003EFB0:
    /* 3FBB0 8003EFB0 00112400 */  sll        $a0, $s1, 16
    /* 3FBB4 8003EFB4 00047403 */  sra        $t6, $a0, 16
    /* 3FBB8 8003EFB8 0C005877 */  jal        sins2
    /* 3FBBC 8003EFBC 01C02025 */   or        $a0, $t6, $zero
    /* 3FBC0 8003EFC0 8FAF004C */  lw         $t7, 0x4C($sp)
    /* 3FBC4 8003EFC4 00122400 */  sll        $a0, $s2, 16
    /* 3FBC8 8003EFC8 0004CC03 */  sra        $t9, $a0, 16
    /* 3FBCC 8003EFCC 004F0019 */  multu      $v0, $t7
    /* 3FBD0 8003EFD0 03202025 */  or         $a0, $t9, $zero
    /* 3FBD4 8003EFD4 00008012 */  mflo       $s0
    /* 3FBD8 8003EFD8 06010003 */  bgez       $s0, .L8003EFE8
    /* 3FBDC 8003EFDC 0010C3C3 */   sra       $t8, $s0, 15
    /* 3FBE0 8003EFE0 26017FFF */  addiu      $at, $s0, 0x7FFF
    /* 3FBE4 8003EFE4 0001C3C3 */  sra        $t8, $at, 15
  .L8003EFE8:
    /* 3FBE8 8003EFE8 0C005877 */  jal        sins2
    /* 3FBEC 8003EFEC 03008025 */   or        $s0, $t8, $zero
    /* 3FBF0 8003EFF0 005E0019 */  multu      $v0, $fp
    /* 3FBF4 8003EFF4 8FB90060 */  lw         $t9, 0x60($sp)
    /* 3FBF8 8003EFF8 02802025 */  or         $a0, $s4, $zero
    /* 3FBFC 8003EFFC 8FA50044 */  lw         $a1, 0x44($sp)
    /* 3FC00 8003F000 02A03825 */  or         $a3, $s5, $zero
    /* 3FC04 8003F004 00004012 */  mflo       $t0
    /* 3FC08 8003F008 05010003 */  bgez       $t0, .L8003F018
    /* 3FC0C 8003F00C 00084BC3 */   sra       $t1, $t0, 15
    /* 3FC10 8003F010 25017FFF */  addiu      $at, $t0, 0x7FFF
    /* 3FC14 8003F014 00014BC3 */  sra        $t1, $at, 15
  .L8003F018:
    /* 3FC18 8003F018 0320F809 */  jalr       $t9
    /* 3FC1C 8003F01C 02093023 */   subu      $a2, $s0, $t1
    /* 3FC20 8003F020 8FAB0040 */  lw         $t3, 0x40($sp)
    /* 3FC24 8003F024 8FAA0050 */  lw         $t2, 0x50($sp)
    /* 3FC28 8003F028 26D60001 */  addiu      $s6, $s6, 0x1
    /* 3FC2C 8003F02C 02CB082A */  slt        $at, $s6, $t3
    /* 3FC30 8003F030 02579021 */  addu       $s2, $s2, $s7
    /* 3FC34 8003F034 0293A021 */  addu       $s4, $s4, $s3
    /* 3FC38 8003F038 02B3A821 */  addu       $s5, $s5, $s3
    /* 3FC3C 8003F03C 1420FFDC */  bnez       $at, .L8003EFB0
    /* 3FC40 8003F040 022A8821 */   addu      $s1, $s1, $t2
  .L8003F044:
    /* 3FC44 8003F044 8FBF003C */  lw         $ra, 0x3C($sp)
    /* 3FC48 8003F048 8FB00018 */  lw         $s0, 0x18($sp)
    /* 3FC4C 8003F04C 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 3FC50 8003F050 8FB20020 */  lw         $s2, 0x20($sp)
    /* 3FC54 8003F054 8FB30024 */  lw         $s3, 0x24($sp)
    /* 3FC58 8003F058 8FB40028 */  lw         $s4, 0x28($sp)
    /* 3FC5C 8003F05C 8FB5002C */  lw         $s5, 0x2C($sp)
    /* 3FC60 8003F060 8FB60030 */  lw         $s6, 0x30($sp)
    /* 3FC64 8003F064 8FB70034 */  lw         $s7, 0x34($sp)
    /* 3FC68 8003F068 8FBE0038 */  lw         $fp, 0x38($sp)
    /* 3FC6C 8003F06C 03E00008 */  jr         $ra
    /* 3FC70 8003F070 27BD0048 */   addiu     $sp, $sp, 0x48
endlabel pictureWave

/* Squeezes a line about its middle. */
glabel pictureSqueezeLine
    /* 3FC74 8003F074 27BDFAA8 */  addiu      $sp, $sp, -0x558
    /* 3FC78 8003F078 AFB20020 */  sw         $s2, 0x20($sp)
    /* 3FC7C 8003F07C AFB1001C */  sw         $s1, 0x1C($sp)
    /* 3FC80 8003F080 AFB00018 */  sw         $s0, 0x18($sp)
    /* 3FC84 8003F084 00C08025 */  or         $s0, $a2, $zero
    /* 3FC88 8003F088 00A08825 */  or         $s1, $a1, $zero
    /* 3FC8C 8003F08C 00E09025 */  or         $s2, $a3, $zero
    /* 3FC90 8003F090 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 3FC94 8003F094 AFA40558 */  sw         $a0, 0x558($sp)
    /* 3FC98 8003F098 06010002 */  bgez       $s0, .L8003F0A4
    /* 3FC9C 8003F09C 00001025 */   or        $v0, $zero, $zero
    /* 3FCA0 8003F0A0 00108023 */  negu       $s0, $s0
  .L8003F0A4:
    /* 3FCA4 8003F0A4 00105040 */  sll        $t2, $s0, 1
    /* 3FCA8 8003F0A8 022A3823 */  subu       $a3, $s1, $t2
    /* 3FCAC 8003F0AC 27A40050 */  addiu      $a0, $sp, 0x50
    /* 3FCB0 8003F0B0 8FA30558 */  lw         $v1, 0x558($sp)
    /* 3FCB4 8003F0B4 00E03025 */  or         $a2, $a3, $zero
    /* 3FCB8 8003F0B8 18E0001D */  blez       $a3, .L8003F130
    /* 3FCBC 8003F0BC 00002825 */   or        $a1, $zero, $zero
    /* 3FCC0 8003F0C0 0227001A */  div        $zero, $s1, $a3
    /* 3FCC4 8003F0C4 00004812 */  mflo       $t1
    /* 3FCC8 8003F0C8 00004010 */  mfhi       $t0
    /* 3FCCC 8003F0CC 00097040 */  sll        $t6, $t1, 1
    /* 3FCD0 8003F0D0 01C04825 */  or         $t1, $t6, $zero
    /* 3FCD4 8003F0D4 14E00002 */  bnez       $a3, .L8003F0E0
    /* 3FCD8 8003F0D8 00000000 */   nop
    /* 3FCDC 8003F0DC 0007000D */  break      7
  .L8003F0E0:
    /* 3FCE0 8003F0E0 2401FFFF */  addiu      $at, $zero, -0x1
    /* 3FCE4 8003F0E4 14E10004 */  bne        $a3, $at, .L8003F0F8
    /* 3FCE8 8003F0E8 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 3FCEC 8003F0EC 16210002 */  bne        $s1, $at, .L8003F0F8
    /* 3FCF0 8003F0F0 00000000 */   nop
    /* 3FCF4 8003F0F4 0006000D */  break      6
  .L8003F0F8:
    /* 3FCF8 8003F0F8 946F0000 */  lhu        $t7, 0x0($v1)
    /* 3FCFC 8003F0FC 00481021 */  addu       $v0, $v0, $t0
    /* 3FD00 8003F100 00E2082A */  slt        $at, $a3, $v0
    /* 3FD04 8003F104 24840002 */  addiu      $a0, $a0, 0x2
    /* 3FD08 8003F108 10200005 */  beqz       $at, .L8003F120
    /* 3FD0C 8003F10C A48FFFFE */   sh        $t7, -0x2($a0)
  .L8003F110:
    /* 3FD10 8003F110 00471023 */  subu       $v0, $v0, $a3
    /* 3FD14 8003F114 00E2082A */  slt        $at, $a3, $v0
    /* 3FD18 8003F118 1420FFFD */  bnez       $at, .L8003F110
    /* 3FD1C 8003F11C 24630002 */   addiu     $v1, $v1, 0x2
  .L8003F120:
    /* 3FD20 8003F120 24A50001 */  addiu      $a1, $a1, 0x1
    /* 3FD24 8003F124 00A6082A */  slt        $at, $a1, $a2
    /* 3FD28 8003F128 1420FFF3 */  bnez       $at, .L8003F0F8
    /* 3FD2C 8003F12C 00691821 */   addu      $v1, $v1, $t1
  .L8003F130:
    /* 3FD30 8003F130 00101040 */  sll        $v0, $s0, 1
    /* 3FD34 8003F134 00522821 */  addu       $a1, $v0, $s2
    /* 3FD38 8003F138 AFA50028 */  sw         $a1, 0x28($sp)
    /* 3FD3C 8003F13C AFA2002C */  sw         $v0, 0x2C($sp)
    /* 3FD40 8003F140 27A40050 */  addiu      $a0, $sp, 0x50
    /* 3FD44 8003F144 00073040 */  sll        $a2, $a3, 1
    /* 3FD48 8003F148 0C01F140 */  jal        bcopy
    /* 3FD4C 8003F14C AFAA0034 */   sw        $t2, 0x34($sp)
    /* 3FD50 8003F150 2605FFFF */  addiu      $a1, $s0, -0x1
    /* 3FD54 8003F154 0005C040 */  sll        $t8, $a1, 1
    /* 3FD58 8003F158 03002825 */  or         $a1, $t8, $zero
    /* 3FD5C 8003F15C 0C01F3F8 */  jal        bzero
    /* 3FD60 8003F160 02402025 */   or        $a0, $s2, $zero
    /* 3FD64 8003F164 0230C823 */  subu       $t9, $s1, $s0
    /* 3FD68 8003F168 272BFFFF */  addiu      $t3, $t9, -0x1
    /* 3FD6C 8003F16C 000B6040 */  sll        $t4, $t3, 1
    /* 3FD70 8003F170 01922021 */  addu       $a0, $t4, $s2
    /* 3FD74 8003F174 0C01F3F8 */  jal        bzero
    /* 3FD78 8003F178 8FA5002C */   lw        $a1, 0x2C($sp)
    /* 3FD7C 8003F17C 2A01000B */  slti       $at, $s0, 0xB
    /* 3FD80 8003F180 14200003 */  bnez       $at, .L8003F190
    /* 3FD84 8003F184 8FAD0028 */   lw        $t5, 0x28($sp)
    /* 3FD88 8003F188 10000002 */  b          .L8003F194
    /* 3FD8C 8003F18C 2407000A */   addiu     $a3, $zero, 0xA
  .L8003F190:
    /* 3FD90 8003F190 02003825 */  or         $a3, $s0, $zero
  .L8003F194:
    /* 3FD94 8003F194 8FAF0034 */  lw         $t7, 0x34($sp)
    /* 3FD98 8003F198 00077040 */  sll        $t6, $a3, 1
    /* 3FD9C 8003F19C 01AE2023 */  subu       $a0, $t5, $t6
    /* 3FDA0 8003F1A0 024FC021 */  addu       $t8, $s2, $t7
    /* 3FDA4 8003F1A4 97060002 */  lhu        $a2, 0x2($t8)
    /* 3FDA8 8003F1A8 AFA70038 */  sw         $a3, 0x38($sp)
    /* 3FDAC 8003F1AC 0C00FCB1 */  jal        pictureBlendPixels
    /* 3FDB0 8003F1B0 00002825 */   or        $a1, $zero, $zero
    /* 3FDB4 8003F1B4 8FAC002C */  lw         $t4, 0x2C($sp)
    /* 3FDB8 8003F1B8 0011C840 */  sll        $t9, $s1, 1
    /* 3FDBC 8003F1BC 03325821 */  addu       $t3, $t9, $s2
    /* 3FDC0 8003F1C0 016C2023 */  subu       $a0, $t3, $t4
    /* 3FDC4 8003F1C4 8FA70038 */  lw         $a3, 0x38($sp)
    /* 3FDC8 8003F1C8 9485FFFC */  lhu        $a1, -0x4($a0)
    /* 3FDCC 8003F1CC 0C00FCB1 */  jal        pictureBlendPixels
    /* 3FDD0 8003F1D0 00003025 */   or        $a2, $zero, $zero
    /* 3FDD4 8003F1D4 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 3FDD8 8003F1D8 8FB00018 */  lw         $s0, 0x18($sp)
    /* 3FDDC 8003F1DC 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 3FDE0 8003F1E0 8FB20020 */  lw         $s2, 0x20($sp)
    /* 3FDE4 8003F1E4 03E00008 */  jr         $ra
    /* 3FDE8 8003F1E8 27BD0558 */   addiu     $sp, $sp, 0x558
endlabel pictureSqueezeLine

/* Stretches a line and mixes it half and half with the last one. */
glabel pictureStretchLine
    /* 3FDEC 8003F1EC 27BDFAC0 */  addiu      $sp, $sp, -0x540
    /* 3FDF0 8003F1F0 AFB00018 */  sw         $s0, 0x18($sp)
    /* 3FDF4 8003F1F4 00C08025 */  or         $s0, $a2, $zero
    /* 3FDF8 8003F1F8 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 3FDFC 8003F1FC AFA50544 */  sw         $a1, 0x544($sp)
    /* 3FE00 8003F200 00001025 */  or         $v0, $zero, $zero
    /* 3FE04 8003F204 27A80038 */  addiu      $t0, $sp, 0x38
    /* 3FE08 8003F208 00801825 */  or         $v1, $a0, $zero
    /* 3FE0C 8003F20C 1A000024 */  blez       $s0, .L8003F2A0
    /* 3FE10 8003F210 00004825 */   or        $t1, $zero, $zero
    /* 3FE14 8003F214 8FAE0544 */  lw         $t6, 0x544($sp)
    /* 3FE18 8003F218 2404F7BD */  addiu      $a0, $zero, -0x843
    /* 3FE1C 8003F21C 01D0001A */  div        $zero, $t6, $s0
    /* 3FE20 8003F220 00003012 */  mflo       $a2
    /* 3FE24 8003F224 00002810 */  mfhi       $a1
    /* 3FE28 8003F228 00067840 */  sll        $t7, $a2, 1
    /* 3FE2C 8003F22C 01E03025 */  or         $a2, $t7, $zero
    /* 3FE30 8003F230 16000002 */  bnez       $s0, .L8003F23C
    /* 3FE34 8003F234 00000000 */   nop
    /* 3FE38 8003F238 0007000D */  break      7
  .L8003F23C:
    /* 3FE3C 8003F23C 2401FFFF */  addiu      $at, $zero, -0x1
    /* 3FE40 8003F240 16010004 */  bne        $s0, $at, .L8003F254
    /* 3FE44 8003F244 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 3FE48 8003F248 15C10002 */  bne        $t6, $at, .L8003F254
    /* 3FE4C 8003F24C 00000000 */   nop
    /* 3FE50 8003F250 0006000D */  break      6
  .L8003F254:
    /* 3FE54 8003F254 95180000 */  lhu        $t8, 0x0($t0)
    /* 3FE58 8003F258 946B0000 */  lhu        $t3, 0x0($v1)
    /* 3FE5C 8003F25C 00451021 */  addu       $v0, $v0, $a1
    /* 3FE60 8003F260 0304C824 */  and        $t9, $t8, $a0
    /* 3FE64 8003F264 01646024 */  and        $t4, $t3, $a0
    /* 3FE68 8003F268 000C6843 */  sra        $t5, $t4, 1
    /* 3FE6C 8003F26C 00195043 */  sra        $t2, $t9, 1
    /* 3FE70 8003F270 014D7021 */  addu       $t6, $t2, $t5
    /* 3FE74 8003F274 0202082A */  slt        $at, $s0, $v0
    /* 3FE78 8003F278 A50E0000 */  sh         $t6, 0x0($t0)
    /* 3FE7C 8003F27C 10200005 */  beqz       $at, .L8003F294
    /* 3FE80 8003F280 25080002 */   addiu     $t0, $t0, 0x2
  .L8003F284:
    /* 3FE84 8003F284 00501023 */  subu       $v0, $v0, $s0
    /* 3FE88 8003F288 0202082A */  slt        $at, $s0, $v0
    /* 3FE8C 8003F28C 1420FFFD */  bnez       $at, .L8003F284
    /* 3FE90 8003F290 24630002 */   addiu     $v1, $v1, 0x2
  .L8003F294:
    /* 3FE94 8003F294 25290001 */  addiu      $t1, $t1, 0x1
    /* 3FE98 8003F298 1530FFEE */  bne        $t1, $s0, .L8003F254
    /* 3FE9C 8003F29C 00661821 */   addu      $v1, $v1, $a2
  .L8003F2A0:
    /* 3FEA0 8003F2A0 00103040 */  sll        $a2, $s0, 1
    /* 3FEA4 8003F2A4 00C72821 */  addu       $a1, $a2, $a3
    /* 3FEA8 8003F2A8 0C01F140 */  jal        bcopy
    /* 3FEAC 8003F2AC 27A40038 */   addiu     $a0, $sp, 0x38
    /* 3FEB0 8003F2B0 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 3FEB4 8003F2B4 8FB00018 */  lw         $s0, 0x18($sp)
    /* 3FEB8 8003F2B8 27BD0540 */  addiu      $sp, $sp, 0x540
    /* 3FEBC 8003F2BC 03E00008 */  jr         $ra
    /* 3FEC0 8003F2C0 00000000 */   nop
endlabel pictureStretchLine

/* Writes a run of pixels that goes from one colour to another. */
glabel pictureBlendPixels
    /* 3FEC4 8003F2C4 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 3FEC8 8003F2C8 AFB30014 */  sw         $s3, 0x14($sp)
    /* 3FECC 8003F2CC AFA5001C */  sw         $a1, 0x1C($sp)
    /* 3FED0 8003F2D0 AFA60020 */  sw         $a2, 0x20($sp)
    /* 3FED4 8003F2D4 30AEFFFF */  andi       $t6, $a1, 0xFFFF
    /* 3FED8 8003F2D8 30CFFFFF */  andi       $t7, $a2, 0xFFFF
    /* 3FEDC 8003F2DC 01E03025 */  or         $a2, $t7, $zero
    /* 3FEE0 8003F2E0 01C02825 */  or         $a1, $t6, $zero
    /* 3FEE4 8003F2E4 00809825 */  or         $s3, $a0, $zero
    /* 3FEE8 8003F2E8 AFB20010 */  sw         $s2, 0x10($sp)
    /* 3FEEC 8003F2EC AFB1000C */  sw         $s1, 0xC($sp)
    /* 3FEF0 8003F2F0 AFB00008 */  sw         $s0, 0x8($sp)
    /* 3FEF4 8003F2F4 10E00066 */  beqz       $a3, .L8003F490
    /* 3FEF8 8003F2F8 00C01825 */   or        $v1, $a2, $zero
    /* 3FEFC 8003F2FC 30A8F800 */  andi       $t0, $a1, 0xF800
    /* 3FF00 8003F300 0008C2C3 */  sra        $t8, $t0, 11
    /* 3FF04 8003F304 30D9F800 */  andi       $t9, $a2, 0xF800
    /* 3FF08 8003F308 001972C3 */  sra        $t6, $t9, 11
    /* 3FF0C 8003F30C 01D87823 */  subu       $t7, $t6, $t8
    /* 3FF10 8003F310 03004025 */  or         $t0, $t8, $zero
    /* 3FF14 8003F314 000FC200 */  sll        $t8, $t7, 8
    /* 3FF18 8003F318 0307001A */  div        $zero, $t8, $a3
    /* 3FF1C 8003F31C 00A02025 */  or         $a0, $a1, $zero
    /* 3FF20 8003F320 00001012 */  mflo       $v0
    /* 3FF24 8003F324 308A07C0 */  andi       $t2, $a0, 0x7C0
    /* 3FF28 8003F328 14E00002 */  bnez       $a3, .L8003F334
    /* 3FF2C 8003F32C 00000000 */   nop
    /* 3FF30 8003F330 0007000D */  break      7
  .L8003F334:
    /* 3FF34 8003F334 2401FFFF */  addiu      $at, $zero, -0x1
    /* 3FF38 8003F338 14E10004 */  bne        $a3, $at, .L8003F34C
    /* 3FF3C 8003F33C 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 3FF40 8003F340 17010002 */  bne        $t8, $at, .L8003F34C
    /* 3FF44 8003F344 00000000 */   nop
    /* 3FF48 8003F348 0006000D */  break      6
  .L8003F34C:
    /* 3FF4C 8003F34C 3059FFFF */  andi       $t9, $v0, 0xFFFF
    /* 3FF50 8003F350 000A7183 */  sra        $t6, $t2, 6
    /* 3FF54 8003F354 306F07C0 */  andi       $t7, $v1, 0x7C0
    /* 3FF58 8003F358 03201025 */  or         $v0, $t9, $zero
    /* 3FF5C 8003F35C 000FC183 */  sra        $t8, $t7, 6
    /* 3FF60 8003F360 030EC823 */  subu       $t9, $t8, $t6
    /* 3FF64 8003F364 01C05025 */  or         $t2, $t6, $zero
    /* 3FF68 8003F368 00197200 */  sll        $t6, $t9, 8
    /* 3FF6C 8003F36C 01C7001A */  div        $zero, $t6, $a3
    /* 3FF70 8003F370 00004812 */  mflo       $t1
    /* 3FF74 8003F374 308C003E */  andi       $t4, $a0, 0x3E
    /* 3FF78 8003F378 14E00002 */  bnez       $a3, .L8003F384
    /* 3FF7C 8003F37C 00000000 */   nop
    /* 3FF80 8003F380 0007000D */  break      7
  .L8003F384:
    /* 3FF84 8003F384 2401FFFF */  addiu      $at, $zero, -0x1
    /* 3FF88 8003F388 14E10004 */  bne        $a3, $at, .L8003F39C
    /* 3FF8C 8003F38C 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 3FF90 8003F390 15C10002 */  bne        $t6, $at, .L8003F39C
    /* 3FF94 8003F394 00000000 */   nop
    /* 3FF98 8003F398 0006000D */  break      6
  .L8003F39C:
    /* 3FF9C 8003F39C 312FFFFF */  andi       $t7, $t1, 0xFFFF
    /* 3FFA0 8003F3A0 000CC043 */  sra        $t8, $t4, 1
    /* 3FFA4 8003F3A4 3079003E */  andi       $t9, $v1, 0x3E
    /* 3FFA8 8003F3A8 01E04825 */  or         $t1, $t7, $zero
    /* 3FFAC 8003F3AC 00197043 */  sra        $t6, $t9, 1
    /* 3FFB0 8003F3B0 01D87823 */  subu       $t7, $t6, $t8
    /* 3FFB4 8003F3B4 03006025 */  or         $t4, $t8, $zero
    /* 3FFB8 8003F3B8 000FC200 */  sll        $t8, $t7, 8
    /* 3FFBC 8003F3BC 0307001A */  div        $zero, $t8, $a3
    /* 3FFC0 8003F3C0 14E00002 */  bnez       $a3, .L8003F3CC
    /* 3FFC4 8003F3C4 00000000 */   nop
    /* 3FFC8 8003F3C8 0007000D */  break      7
  .L8003F3CC:
    /* 3FFCC 8003F3CC 2401FFFF */  addiu      $at, $zero, -0x1
    /* 3FFD0 8003F3D0 14E10004 */  bne        $a3, $at, .L8003F3E4
    /* 3FFD4 8003F3D4 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 3FFD8 8003F3D8 17010002 */  bne        $t8, $at, .L8003F3E4
    /* 3FFDC 8003F3DC 00000000 */   nop
    /* 3FFE0 8003F3E0 0006000D */  break      6
  .L8003F3E4:
    /* 3FFE4 8003F3E4 00005812 */  mflo       $t3
    /* 3FFE8 8003F3E8 00086A00 */  sll        $t5, $t0, 8
    /* 3FFEC 8003F3EC 000A8200 */  sll        $s0, $t2, 8
    /* 3FFF0 8003F3F0 000C8A00 */  sll        $s1, $t4, 8
    /* 3FFF4 8003F3F4 00E09025 */  or         $s2, $a3, $zero
    /* 3FFF8 8003F3F8 3179FFFF */  andi       $t9, $t3, 0xFFFF
    /* 3FFFC 8003F3FC 31AEFFFF */  andi       $t6, $t5, 0xFFFF
    /* 40000 8003F400 320FFFFF */  andi       $t7, $s0, 0xFFFF
    /* 40004 8003F404 3238FFFF */  andi       $t8, $s1, 0xFFFF
    /* 40008 8003F408 03205825 */  or         $t3, $t9, $zero
    /* 4000C 8003F40C 01C06825 */  or         $t5, $t6, $zero
    /* 40010 8003F410 01E08025 */  or         $s0, $t7, $zero
    /* 40014 8003F414 03008825 */  or         $s1, $t8, $zero
    /* 40018 8003F418 10E0001D */  beqz       $a3, .L8003F490
    /* 4001C 8003F41C 24E7FFFF */   addiu     $a3, $a3, -0x1
    /* 40020 8003F420 01A01825 */  or         $v1, $t5, $zero
    /* 40024 8003F424 00402025 */  or         $a0, $v0, $zero
    /* 40028 8003F428 02002825 */  or         $a1, $s0, $zero
    /* 4002C 8003F42C 01203025 */  or         $a2, $t1, $zero
    /* 40030 8003F430 02204025 */  or         $t0, $s1, $zero
    /* 40034 8003F434 01605025 */  or         $t2, $t3, $zero
  .L8003F438:
    /* 40038 8003F438 00A68021 */  addu       $s0, $a1, $a2
    /* 4003C 8003F43C 3205FFFF */  andi       $a1, $s0, 0xFFFF
    /* 40040 8003F440 00646821 */  addu       $t5, $v1, $a0
    /* 40044 8003F444 31A3FFFF */  andi       $v1, $t5, 0xFFFF
    /* 40048 8003F448 00057203 */  sra        $t6, $a1, 8
    /* 4004C 8003F44C 010A8821 */  addu       $s1, $t0, $t2
    /* 40050 8003F450 000E7980 */  sll        $t7, $t6, 6
    /* 40054 8003F454 0003C203 */  sra        $t8, $v1, 8
    /* 40058 8003F458 3228FFFF */  andi       $t0, $s1, 0xFFFF
    /* 4005C 8003F45C 0018CAC0 */  sll        $t9, $t8, 11
    /* 40060 8003F460 032FC021 */  addu       $t8, $t9, $t7
    /* 40064 8003F464 00087203 */  sra        $t6, $t0, 8
    /* 40068 8003F468 000EC840 */  sll        $t9, $t6, 1
    /* 4006C 8003F46C 00E09025 */  or         $s2, $a3, $zero
    /* 40070 8003F470 03197821 */  addu       $t7, $t8, $t9
    /* 40074 8003F474 01008825 */  or         $s1, $t0, $zero
    /* 40078 8003F478 00606825 */  or         $t5, $v1, $zero
    /* 4007C 8003F47C 00A08025 */  or         $s0, $a1, $zero
    /* 40080 8003F480 A66F0000 */  sh         $t7, 0x0($s3)
    /* 40084 8003F484 26730002 */  addiu      $s3, $s3, 0x2
    /* 40088 8003F488 14E0FFEB */  bnez       $a3, .L8003F438
    /* 4008C 8003F48C 24E7FFFF */   addiu     $a3, $a3, -0x1
  .L8003F490:
    /* 40090 8003F490 8FB00008 */  lw         $s0, 0x8($sp)
    /* 40094 8003F494 8FB1000C */  lw         $s1, 0xC($sp)
    /* 40098 8003F498 8FB20010 */  lw         $s2, 0x10($sp)
    /* 4009C 8003F49C 8FB30014 */  lw         $s3, 0x14($sp)
    /* 400A0 8003F4A0 03E00008 */  jr         $ra
    /* 400A4 8003F4A4 27BD0018 */   addiu     $sp, $sp, 0x18
endlabel pictureBlendPixels

/* starts a screen effect with a strength; used by sequences */
glabel pictureSetEffect
    /* 400A8 8003F4A8 3C018009 */  lui        $at, %hi(D_80092A50)
    /* 400AC 8003F4AC AC242A50 */  sw         $a0, %lo(D_80092A50)($at)
    /* 400B0 8003F4B0 3C018009 */  lui        $at, %hi(D_80092A54)
    /* 400B4 8003F4B4 AC252A54 */  sw         $a1, %lo(D_80092A54)($at)
    /* 400B8 8003F4B8 03E00008 */  jr         $ra
    /* 400BC 8003F4BC 00000000 */   nop
endlabel pictureSetEffect

/* Replaces each pixel by the smallest channels of its neighbours. */
glabel pictureSmallest
    /* 400C0 8003F4C0 27BDFF98 */  addiu      $sp, $sp, -0x68
    /* 400C4 8003F4C4 AFB70034 */  sw         $s7, 0x34($sp)
    /* 400C8 8003F4C8 0080B825 */  or         $s7, $a0, $zero
    /* 400CC 8003F4CC AFBF003C */  sw         $ra, 0x3C($sp)
    /* 400D0 8003F4D0 AFBE0038 */  sw         $fp, 0x38($sp)
    /* 400D4 8003F4D4 AFB60030 */  sw         $s6, 0x30($sp)
    /* 400D8 8003F4D8 AFB5002C */  sw         $s5, 0x2C($sp)
    /* 400DC 8003F4DC AFB40028 */  sw         $s4, 0x28($sp)
    /* 400E0 8003F4E0 AFB30024 */  sw         $s3, 0x24($sp)
    /* 400E4 8003F4E4 AFB20020 */  sw         $s2, 0x20($sp)
    /* 400E8 8003F4E8 AFB1001C */  sw         $s1, 0x1C($sp)
    /* 400EC 8003F4EC AFB00018 */  sw         $s0, 0x18($sp)
    /* 400F0 8003F4F0 0C0175B2 */  jal        viGetSize
    /* 400F4 8003F4F4 00000000 */   nop
    /* 400F8 8003F4F8 00021C03 */  sra        $v1, $v0, 16
    /* 400FC 8003F4FC 3056FFFF */  andi       $s6, $v0, 0xFFFF
    /* 40100 8003F500 16E00021 */  bnez       $s7, .L8003F588
    /* 40104 8003F504 00602025 */   or        $a0, $v1, $zero
    /* 40108 8003F508 3C11800C */  lui        $s1, %hi(D_800BCCA8)
    /* 4010C 8003F50C 8E31CCA8 */  lw         $s1, %lo(D_800BCCA8)($s1)
    /* 40110 8003F510 3C12800C */  lui        $s2, %hi(D_800BCCAC)
    /* 40114 8003F514 246EFFFF */  addiu      $t6, $v1, -0x1
    /* 40118 8003F518 A620FFFE */  sh         $zero, -0x2($s1)
    /* 4011C 8003F51C 8E52CCAC */  lw         $s2, %lo(D_800BCCAC)($s2)
    /* 40120 8003F520 19C00043 */  blez       $t6, .L8003F630
    /* 40124 8003F524 0000F025 */   or        $fp, $zero, $zero
    /* 40128 8003F528 248FFFFF */  addiu      $t7, $a0, -0x1
    /* 4012C 8003F52C AFAF0044 */  sw         $t7, 0x44($sp)
  .L8003F530:
    /* 40130 8003F530 1AC0000F */  blez       $s6, .L8003F570
    /* 40134 8003F534 00008025 */   or        $s0, $zero, $zero
    /* 40138 8003F538 00169840 */  sll        $s3, $s6, 1
    /* 4013C 8003F53C 0016A040 */  sll        $s4, $s6, 1
  .L8003F540:
    /* 40140 8003F540 0233C023 */  subu       $t8, $s1, $s3
    /* 40144 8003F544 0234C821 */  addu       $t9, $s1, $s4
    /* 40148 8003F548 97270000 */  lhu        $a3, 0x0($t9)
    /* 4014C 8003F54C 97050000 */  lhu        $a1, 0x0($t8)
    /* 40150 8003F550 96440000 */  lhu        $a0, 0x0($s2)
    /* 40154 8003F554 0C00FF52 */  jal        pixelDarkest
    /* 40158 8003F558 96260000 */   lhu       $a2, 0x0($s1)
    /* 4015C 8003F55C 26100001 */  addiu      $s0, $s0, 0x1
    /* 40160 8003F560 A6420000 */  sh         $v0, 0x0($s2)
    /* 40164 8003F564 26520002 */  addiu      $s2, $s2, 0x2
    /* 40168 8003F568 1616FFF5 */  bne        $s0, $s6, .L8003F540
    /* 4016C 8003F56C 26310002 */   addiu     $s1, $s1, 0x2
  .L8003F570:
    /* 40170 8003F570 8FA80044 */  lw         $t0, 0x44($sp)
    /* 40174 8003F574 27DE0001 */  addiu      $fp, $fp, 0x1
    /* 40178 8003F578 17C8FFED */  bne        $fp, $t0, .L8003F530
    /* 4017C 8003F57C 00000000 */   nop
    /* 40180 8003F580 1000002C */  b          .L8003F634
    /* 40184 8003F584 8FBF003C */   lw        $ra, 0x3C($sp)
  .L8003F588:
    /* 40188 8003F588 3C11800C */  lui        $s1, %hi(D_800BCCA8)
    /* 4018C 8003F58C 8E31CCA8 */  lw         $s1, %lo(D_800BCCA8)($s1)
    /* 40190 8003F590 3C12800C */  lui        $s2, %hi(D_800BCCAC)
    /* 40194 8003F594 2469FFFF */  addiu      $t1, $v1, -0x1
    /* 40198 8003F598 A620FFFE */  sh         $zero, -0x2($s1)
    /* 4019C 8003F59C 8E52CCAC */  lw         $s2, %lo(D_800BCCAC)($s2)
    /* 401A0 8003F5A0 19200023 */  blez       $t1, .L8003F630
    /* 401A4 8003F5A4 0000F025 */   or        $fp, $zero, $zero
    /* 401A8 8003F5A8 248AFFFF */  addiu      $t2, $a0, -0x1
    /* 401AC 8003F5AC AFAA0044 */  sw         $t2, 0x44($sp)
  .L8003F5B0:
    /* 401B0 8003F5B0 1AC0001B */  blez       $s6, .L8003F620
    /* 401B4 8003F5B4 00008025 */   or        $s0, $zero, $zero
    /* 401B8 8003F5B8 240B0010 */  addiu      $t3, $zero, 0x10
    /* 401BC 8003F5BC 01776023 */  subu       $t4, $t3, $s7
    /* 401C0 8003F5C0 340DFFFF */  ori        $t5, $zero, 0xFFFF
    /* 401C4 8003F5C4 018D1007 */  srav       $v0, $t5, $t4
    /* 401C8 8003F5C8 000272C0 */  sll        $t6, $v0, 11
    /* 401CC 8003F5CC 00027980 */  sll        $t7, $v0, 6
    /* 401D0 8003F5D0 01CFC021 */  addu       $t8, $t6, $t7
    /* 401D4 8003F5D4 0002C840 */  sll        $t9, $v0, 1
    /* 401D8 8003F5D8 0319A821 */  addu       $s5, $t8, $t9
    /* 401DC 8003F5DC 02A0A827 */  not        $s5, $s5
    /* 401E0 8003F5E0 00169840 */  sll        $s3, $s6, 1
    /* 401E4 8003F5E4 0016A040 */  sll        $s4, $s6, 1
  .L8003F5E8:
    /* 401E8 8003F5E8 02334023 */  subu       $t0, $s1, $s3
    /* 401EC 8003F5EC 02344821 */  addu       $t1, $s1, $s4
    /* 401F0 8003F5F0 95270000 */  lhu        $a3, 0x0($t1)
    /* 401F4 8003F5F4 95050000 */  lhu        $a1, 0x0($t0)
    /* 401F8 8003F5F8 96440000 */  lhu        $a0, 0x0($s2)
    /* 401FC 8003F5FC 0C00FF52 */  jal        pixelDarkest
    /* 40200 8003F600 96260000 */   lhu       $a2, 0x0($s1)
    /* 40204 8003F604 00555024 */  and        $t2, $v0, $s5
    /* 40208 8003F608 26100001 */  addiu      $s0, $s0, 0x1
    /* 4020C 8003F60C 02EA5807 */  srav       $t3, $t2, $s7
    /* 40210 8003F610 A64B0000 */  sh         $t3, 0x0($s2)
    /* 40214 8003F614 26520002 */  addiu      $s2, $s2, 0x2
    /* 40218 8003F618 1616FFF3 */  bne        $s0, $s6, .L8003F5E8
    /* 4021C 8003F61C 26310002 */   addiu     $s1, $s1, 0x2
  .L8003F620:
    /* 40220 8003F620 8FAD0044 */  lw         $t5, 0x44($sp)
    /* 40224 8003F624 27DE0001 */  addiu      $fp, $fp, 0x1
    /* 40228 8003F628 17CDFFE1 */  bne        $fp, $t5, .L8003F5B0
    /* 4022C 8003F62C 00000000 */   nop
  .L8003F630:
    /* 40230 8003F630 8FBF003C */  lw         $ra, 0x3C($sp)
  .L8003F634:
    /* 40234 8003F634 8FB00018 */  lw         $s0, 0x18($sp)
    /* 40238 8003F638 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 4023C 8003F63C 8FB20020 */  lw         $s2, 0x20($sp)
    /* 40240 8003F640 8FB30024 */  lw         $s3, 0x24($sp)
    /* 40244 8003F644 8FB40028 */  lw         $s4, 0x28($sp)
    /* 40248 8003F648 8FB5002C */  lw         $s5, 0x2C($sp)
    /* 4024C 8003F64C 8FB60030 */  lw         $s6, 0x30($sp)
    /* 40250 8003F650 8FB70034 */  lw         $s7, 0x34($sp)
    /* 40254 8003F654 8FBE0038 */  lw         $fp, 0x38($sp)
    /* 40258 8003F658 03E00008 */  jr         $ra
    /* 4025C 8003F65C 27BD0068 */   addiu     $sp, $sp, 0x68
endlabel pictureSmallest

/* Replaces each pixel by the average of its four neighbours. */
glabel pictureBlur
    /* 40260 8003F660 27BDFFB8 */  addiu      $sp, $sp, -0x48
    /* 40264 8003F664 AFB70034 */  sw         $s7, 0x34($sp)
    /* 40268 8003F668 AFB30024 */  sw         $s3, 0x24($sp)
    /* 4026C 8003F66C AFB1001C */  sw         $s1, 0x1C($sp)
    /* 40270 8003F670 AFB00018 */  sw         $s0, 0x18($sp)
    /* 40274 8003F674 00E08025 */  or         $s0, $a3, $zero
    /* 40278 8003F678 00A08825 */  or         $s1, $a1, $zero
    /* 4027C 8003F67C 00C09825 */  or         $s3, $a2, $zero
    /* 40280 8003F680 0080B825 */  or         $s7, $a0, $zero
    /* 40284 8003F684 AFBF003C */  sw         $ra, 0x3C($sp)
    /* 40288 8003F688 AFBE0038 */  sw         $fp, 0x38($sp)
    /* 4028C 8003F68C AFB60030 */  sw         $s6, 0x30($sp)
    /* 40290 8003F690 AFB5002C */  sw         $s5, 0x2C($sp)
    /* 40294 8003F694 AFB40028 */  sw         $s4, 0x28($sp)
    /* 40298 8003F698 AFB20020 */  sw         $s2, 0x20($sp)
    /* 4029C 8003F69C 0C0175B2 */  jal        viGetSize
    /* 402A0 8003F6A0 00000000 */   nop
    /* 402A4 8003F6A4 304BFFFF */  andi       $t3, $v0, 0xFFFF
    /* 402A8 8003F6A8 00022403 */  sra        $a0, $v0, 16
    /* 402AC 8003F6AC 0160B025 */  or         $s6, $t3, $zero
    /* 402B0 8003F6B0 12000010 */  beqz       $s0, .L8003F6F4
    /* 402B4 8003F6B4 AFA40040 */   sw        $a0, 0x40($sp)
    /* 402B8 8003F6B8 00047080 */  sll        $t6, $a0, 2
    /* 402BC 8003F6BC 01C47023 */  subu       $t6, $t6, $a0
    /* 402C0 8003F6C0 000E70C0 */  sll        $t6, $t6, 3
    /* 402C4 8003F6C4 01C47023 */  subu       $t6, $t6, $a0
    /* 402C8 8003F6C8 000E7080 */  sll        $t6, $t6, 2
    /* 402CC 8003F6CC 01C47023 */  subu       $t6, $t6, $a0
    /* 402D0 8003F6D0 000E7040 */  sll        $t6, $t6, 1
    /* 402D4 8003F6D4 240100F0 */  addiu      $at, $zero, 0xF0
    /* 402D8 8003F6D8 01C1001A */  div        $zero, $t6, $at
    /* 402DC 8003F6DC 00007812 */  mflo       $t7
    /* 402E0 8003F6E0 008F1823 */  subu       $v1, $a0, $t7
    /* 402E4 8003F6E4 00031043 */  sra        $v0, $v1, 1
    /* 402E8 8003F6E8 0082C823 */  subu       $t9, $a0, $v0
    /* 402EC 8003F6EC 10000002 */  b          .L8003F6F8
    /* 402F0 8003F6F0 AFB90040 */   sw        $t9, 0x40($sp)
  .L8003F6F4:
    /* 402F4 8003F6F4 00001025 */  or         $v0, $zero, $zero
  .L8003F6F8:
    /* 402F8 8003F6F8 16E0004A */  bnez       $s7, .L8003F824
    /* 402FC 8003F6FC 00000000 */   nop
    /* 40300 8003F700 01620019 */  multu      $t3, $v0
    /* 40304 8003F704 3C04800C */  lui        $a0, %hi(D_800BCCAC)
    /* 40308 8003F708 2484CCAC */  addiu      $a0, $a0, %lo(D_800BCCAC)
    /* 4030C 8003F70C 8C8D0000 */  lw         $t5, 0x0($a0)
    /* 40310 8003F710 00117840 */  sll        $t7, $s1, 1
    /* 40314 8003F714 0040F025 */  or         $fp, $v0, $zero
    /* 40318 8003F718 00001812 */  mflo       $v1
    /* 4031C 8003F71C 00036040 */  sll        $t4, $v1, 1
    /* 40320 8003F720 018D7021 */  addu       $t6, $t4, $t5
    /* 40324 8003F724 026B0019 */  multu      $s3, $t3
    /* 40328 8003F728 01801825 */  or         $v1, $t4, $zero
    /* 4032C 8003F72C 01CFC021 */  addu       $t8, $t6, $t7
    /* 40330 8003F730 0000C812 */  mflo       $t9
    /* 40334 8003F734 00196040 */  sll        $t4, $t9, 1
    /* 40338 8003F738 030C8021 */  addu       $s0, $t8, $t4
    /* 4033C 8003F73C A600FFFE */  sh         $zero, -0x2($s0)
    /* 40340 8003F740 8FAE0040 */  lw         $t6, 0x40($sp)
    /* 40344 8003F744 8C8D0000 */  lw         $t5, 0x0($a0)
    /* 40348 8003F748 004E082A */  slt        $at, $v0, $t6
    /* 4034C 8003F74C 1020006A */  beqz       $at, .L8003F8F8
    /* 40350 8003F750 006D9021 */   addu      $s2, $v1, $t5
  .L8003F754:
    /* 40354 8003F754 1960002D */  blez       $t3, .L8003F80C
    /* 40358 8003F758 00008825 */   or        $s1, $zero, $zero
    /* 4035C 8003F75C 000B4840 */  sll        $t1, $t3, 1
    /* 40360 8003F760 000B5040 */  sll        $t2, $t3, 1
  .L8003F764:
    /* 40364 8003F764 02097821 */  addu       $t7, $s0, $t1
    /* 40368 8003F768 95E40000 */  lhu        $a0, 0x0($t7)
    /* 4036C 8003F76C 9602FFFE */  lhu        $v0, -0x2($s0)
    /* 40370 8003F770 020AC823 */  subu       $t9, $s0, $t2
    /* 40374 8003F774 97250000 */  lhu        $a1, 0x0($t9)
    /* 40378 8003F778 96030002 */  lhu        $v1, 0x2($s0)
    /* 4037C 8003F77C 3098F800 */  andi       $t8, $a0, 0xF800
    /* 40380 8003F780 304CF800 */  andi       $t4, $v0, 0xF800
    /* 40384 8003F784 030C6821 */  addu       $t5, $t8, $t4
    /* 40388 8003F788 30AEF800 */  andi       $t6, $a1, 0xF800
    /* 4038C 8003F78C 01AE7821 */  addu       $t7, $t5, $t6
    /* 40390 8003F790 3079F800 */  andi       $t9, $v1, 0xF800
    /* 40394 8003F794 01F93021 */  addu       $a2, $t7, $t9
    /* 40398 8003F798 0006C082 */  srl        $t8, $a2, 2
    /* 4039C 8003F79C 308D07C0 */  andi       $t5, $a0, 0x7C0
    /* 403A0 8003F7A0 304E07C0 */  andi       $t6, $v0, 0x7C0
    /* 403A4 8003F7A4 03003025 */  or         $a2, $t8, $zero
    /* 403A8 8003F7A8 01AE7821 */  addu       $t7, $t5, $t6
    /* 403AC 8003F7AC 30B907C0 */  andi       $t9, $a1, 0x7C0
    /* 403B0 8003F7B0 01F9C021 */  addu       $t8, $t7, $t9
    /* 403B4 8003F7B4 306C07C0 */  andi       $t4, $v1, 0x7C0
    /* 403B8 8003F7B8 030C3821 */  addu       $a3, $t8, $t4
    /* 403BC 8003F7BC 00076883 */  sra        $t5, $a3, 2
    /* 403C0 8003F7C0 308F003E */  andi       $t7, $a0, 0x3E
    /* 403C4 8003F7C4 3059003E */  andi       $t9, $v0, 0x3E
    /* 403C8 8003F7C8 01A03825 */  or         $a3, $t5, $zero
    /* 403CC 8003F7CC 01F9C021 */  addu       $t8, $t7, $t9
    /* 403D0 8003F7D0 30AC003E */  andi       $t4, $a1, 0x3E
    /* 403D4 8003F7D4 030C6821 */  addu       $t5, $t8, $t4
    /* 403D8 8003F7D8 306E003E */  andi       $t6, $v1, 0x3E
    /* 403DC 8003F7DC 01AE4021 */  addu       $t0, $t5, $t6
    /* 403E0 8003F7E0 0008C883 */  sra        $t9, $t0, 2
    /* 403E4 8003F7E4 30EC07C0 */  andi       $t4, $a3, 0x7C0
    /* 403E8 8003F7E8 30D8F800 */  andi       $t8, $a2, 0xF800
    /* 403EC 8003F7EC 030C6821 */  addu       $t5, $t8, $t4
    /* 403F0 8003F7F0 332E003E */  andi       $t6, $t9, 0x3E
    /* 403F4 8003F7F4 26310001 */  addiu      $s1, $s1, 0x1
    /* 403F8 8003F7F8 01AE7821 */  addu       $t7, $t5, $t6
    /* 403FC 8003F7FC A64F0000 */  sh         $t7, 0x0($s2)
    /* 40400 8003F800 26520002 */  addiu      $s2, $s2, 0x2
    /* 40404 8003F804 1636FFD7 */  bne        $s1, $s6, .L8003F764
    /* 40408 8003F808 26100002 */   addiu     $s0, $s0, 0x2
  .L8003F80C:
    /* 4040C 8003F80C 8FB90040 */  lw         $t9, 0x40($sp)
    /* 40410 8003F810 27DE0001 */  addiu      $fp, $fp, 0x1
    /* 40414 8003F814 17D9FFCF */  bne        $fp, $t9, .L8003F754
    /* 40418 8003F818 00000000 */   nop
    /* 4041C 8003F81C 10000037 */  b          .L8003F8FC
    /* 40420 8003F820 8FBF003C */   lw        $ra, 0x3C($sp)
  .L8003F824:
    /* 40424 8003F824 01620019 */  multu      $t3, $v0
    /* 40428 8003F828 3C04800C */  lui        $a0, %hi(D_800BCCAC)
    /* 4042C 8003F82C 2484CCAC */  addiu      $a0, $a0, %lo(D_800BCCAC)
    /* 40430 8003F830 8C8C0000 */  lw         $t4, 0x0($a0)
    /* 40434 8003F834 00117040 */  sll        $t6, $s1, 1
    /* 40438 8003F838 0040F025 */  or         $fp, $v0, $zero
    /* 4043C 8003F83C 00001812 */  mflo       $v1
    /* 40440 8003F840 0003C040 */  sll        $t8, $v1, 1
    /* 40444 8003F844 030C6821 */  addu       $t5, $t8, $t4
    /* 40448 8003F848 026B0019 */  multu      $s3, $t3
    /* 4044C 8003F84C 03001825 */  or         $v1, $t8, $zero
    /* 40450 8003F850 01AE7821 */  addu       $t7, $t5, $t6
    /* 40454 8003F854 0000C812 */  mflo       $t9
    /* 40458 8003F858 0019C040 */  sll        $t8, $t9, 1
    /* 4045C 8003F85C 01F88021 */  addu       $s0, $t7, $t8
    /* 40460 8003F860 A600FFFE */  sh         $zero, -0x2($s0)
    /* 40464 8003F864 8FAD0040 */  lw         $t5, 0x40($sp)
    /* 40468 8003F868 8C8C0000 */  lw         $t4, 0x0($a0)
    /* 4046C 8003F86C 004D082A */  slt        $at, $v0, $t5
    /* 40470 8003F870 10200021 */  beqz       $at, .L8003F8F8
    /* 40474 8003F874 006C9021 */   addu      $s2, $v1, $t4
  .L8003F878:
    /* 40478 8003F878 1AC0001B */  blez       $s6, .L8003F8E8
    /* 4047C 8003F87C 00008825 */   or        $s1, $zero, $zero
    /* 40480 8003F880 240E0010 */  addiu      $t6, $zero, 0x10
    /* 40484 8003F884 01D7C823 */  subu       $t9, $t6, $s7
    /* 40488 8003F888 340FFFFF */  ori        $t7, $zero, 0xFFFF
    /* 4048C 8003F88C 032F1007 */  srav       $v0, $t7, $t9
    /* 40490 8003F890 0002C2C0 */  sll        $t8, $v0, 11
    /* 40494 8003F894 00026180 */  sll        $t4, $v0, 6
    /* 40498 8003F898 030C6821 */  addu       $t5, $t8, $t4
    /* 4049C 8003F89C 00027040 */  sll        $t6, $v0, 1
    /* 404A0 8003F8A0 01AEA821 */  addu       $s5, $t5, $t6
    /* 404A4 8003F8A4 02A0A827 */  not        $s5, $s5
    /* 404A8 8003F8A8 00169840 */  sll        $s3, $s6, 1
    /* 404AC 8003F8AC 0016A040 */  sll        $s4, $s6, 1
  .L8003F8B0:
    /* 404B0 8003F8B0 02147823 */  subu       $t7, $s0, $s4
    /* 404B4 8003F8B4 0213C821 */  addu       $t9, $s0, $s3
    /* 404B8 8003F8B8 97270000 */  lhu        $a3, 0x0($t9)
    /* 404BC 8003F8BC 95E50000 */  lhu        $a1, 0x0($t7)
    /* 404C0 8003F8C0 9604FFFE */  lhu        $a0, -0x2($s0)
    /* 404C4 8003F8C4 0C00FEE2 */  jal        pixelAverage4
    /* 404C8 8003F8C8 96060002 */   lhu       $a2, 0x2($s0)
    /* 404CC 8003F8CC 0055C024 */  and        $t8, $v0, $s5
    /* 404D0 8003F8D0 26310001 */  addiu      $s1, $s1, 0x1
    /* 404D4 8003F8D4 02F86007 */  srav       $t4, $t8, $s7
    /* 404D8 8003F8D8 A64C0000 */  sh         $t4, 0x0($s2)
    /* 404DC 8003F8DC 26520002 */  addiu      $s2, $s2, 0x2
    /* 404E0 8003F8E0 1636FFF3 */  bne        $s1, $s6, .L8003F8B0
    /* 404E4 8003F8E4 26100002 */   addiu     $s0, $s0, 0x2
  .L8003F8E8:
    /* 404E8 8003F8E8 8FAD0040 */  lw         $t5, 0x40($sp)
    /* 404EC 8003F8EC 27DE0001 */  addiu      $fp, $fp, 0x1
    /* 404F0 8003F8F0 17CDFFE1 */  bne        $fp, $t5, .L8003F878
    /* 404F4 8003F8F4 00000000 */   nop
  .L8003F8F8:
    /* 404F8 8003F8F8 8FBF003C */  lw         $ra, 0x3C($sp)
  .L8003F8FC:
    /* 404FC 8003F8FC 8FB00018 */  lw         $s0, 0x18($sp)
    /* 40500 8003F900 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 40504 8003F904 8FB20020 */  lw         $s2, 0x20($sp)
    /* 40508 8003F908 8FB30024 */  lw         $s3, 0x24($sp)
    /* 4050C 8003F90C 8FB40028 */  lw         $s4, 0x28($sp)
    /* 40510 8003F910 8FB5002C */  lw         $s5, 0x2C($sp)
    /* 40514 8003F914 8FB60030 */  lw         $s6, 0x30($sp)
    /* 40518 8003F918 8FB70034 */  lw         $s7, 0x34($sp)
    /* 4051C 8003F91C 8FBE0038 */  lw         $fp, 0x38($sp)
    /* 40520 8003F920 03E00008 */  jr         $ra
    /* 40524 8003F924 27BD0048 */   addiu     $sp, $sp, 0x48
endlabel pictureBlur

/* Average of 3 x 3 pixels. */
glabel pixelAverage9
    /* 40528 8003F928 94860004 */  lhu        $a2, 0x4($a0)
    /* 4052C 8003F92C 94870000 */  lhu        $a3, 0x0($a0)
    /* 40530 8003F930 94880002 */  lhu        $t0, 0x2($a0)
    /* 40534 8003F934 30CEF800 */  andi       $t6, $a2, 0xF800
    /* 40538 8003F938 30EFF800 */  andi       $t7, $a3, 0xF800
    /* 4053C 8003F93C 01CFC021 */  addu       $t8, $t6, $t7
    /* 40540 8003F940 00055840 */  sll        $t3, $a1, 1
    /* 40544 8003F944 30CC07C0 */  andi       $t4, $a2, 0x7C0
    /* 40548 8003F948 30ED07C0 */  andi       $t5, $a3, 0x7C0
    /* 4054C 8003F94C 3119F800 */  andi       $t9, $t0, 0xF800
    /* 40550 8003F950 03191821 */  addu       $v1, $t8, $t9
    /* 40554 8003F954 018D7021 */  addu       $t6, $t4, $t5
    /* 40558 8003F958 008B2021 */  addu       $a0, $a0, $t3
    /* 4055C 8003F95C 30F9003E */  andi       $t9, $a3, 0x3E
    /* 40560 8003F960 310F07C0 */  andi       $t7, $t0, 0x7C0
    /* 40564 8003F964 310D003E */  andi       $t5, $t0, 0x3E
    /* 40568 8003F968 94880002 */  lhu        $t0, 0x2($a0)
    /* 4056C 8003F96C 94870000 */  lhu        $a3, 0x0($a0)
    /* 40570 8003F970 30D8003E */  andi       $t8, $a2, 0x3E
    /* 40574 8003F974 01CF4821 */  addu       $t1, $t6, $t7
    /* 40578 8003F978 94860004 */  lhu        $a2, 0x4($a0)
    /* 4057C 8003F97C 03196021 */  addu       $t4, $t8, $t9
    /* 40580 8003F980 310FF800 */  andi       $t7, $t0, 0xF800
    /* 40584 8003F984 30EEF800 */  andi       $t6, $a3, 0xF800
    /* 40588 8003F988 018D5021 */  addu       $t2, $t4, $t5
    /* 4058C 8003F98C 01CFC021 */  addu       $t8, $t6, $t7
    /* 40590 8003F990 30D9F800 */  andi       $t9, $a2, 0xF800
    /* 40594 8003F994 03196021 */  addu       $t4, $t8, $t9
    /* 40598 8003F998 310E07C0 */  andi       $t6, $t0, 0x7C0
    /* 4059C 8003F99C 30ED07C0 */  andi       $t5, $a3, 0x7C0
    /* 405A0 8003F9A0 01AE7821 */  addu       $t7, $t5, $t6
    /* 405A4 8003F9A4 006C1821 */  addu       $v1, $v1, $t4
    /* 405A8 8003F9A8 008B2021 */  addu       $a0, $a0, $t3
    /* 405AC 8003F9AC 310D003E */  andi       $t5, $t0, 0x3E
    /* 405B0 8003F9B0 30EC003E */  andi       $t4, $a3, 0x3E
    /* 405B4 8003F9B4 30D807C0 */  andi       $t8, $a2, 0x7C0
    /* 405B8 8003F9B8 01F8C821 */  addu       $t9, $t7, $t8
    /* 405BC 8003F9BC 94870000 */  lhu        $a3, 0x0($a0)
    /* 405C0 8003F9C0 94880002 */  lhu        $t0, 0x2($a0)
    /* 405C4 8003F9C4 018D7021 */  addu       $t6, $t4, $t5
    /* 405C8 8003F9C8 30CF003E */  andi       $t7, $a2, 0x3E
    /* 405CC 8003F9CC 94860004 */  lhu        $a2, 0x4($a0)
    /* 405D0 8003F9D0 01394821 */  addu       $t1, $t1, $t9
    /* 405D4 8003F9D4 01CFC021 */  addu       $t8, $t6, $t7
    /* 405D8 8003F9D8 30F9F800 */  andi       $t9, $a3, 0xF800
    /* 405DC 8003F9DC 310CF800 */  andi       $t4, $t0, 0xF800
    /* 405E0 8003F9E0 032C6821 */  addu       $t5, $t9, $t4
    /* 405E4 8003F9E4 30CEF800 */  andi       $t6, $a2, 0xF800
    /* 405E8 8003F9E8 01AE7821 */  addu       $t7, $t5, $t6
    /* 405EC 8003F9EC 24050009 */  addiu      $a1, $zero, 0x9
    /* 405F0 8003F9F0 006F1821 */  addu       $v1, $v1, $t7
    /* 405F4 8003F9F4 0065001B */  divu       $zero, $v1, $a1
    /* 405F8 8003F9F8 01585021 */  addu       $t2, $t2, $t8
    /* 405FC 8003F9FC 30F807C0 */  andi       $t8, $a3, 0x7C0
    /* 40600 8003FA00 311907C0 */  andi       $t9, $t0, 0x7C0
    /* 40604 8003FA04 00001812 */  mflo       $v1
    /* 40608 8003FA08 03196021 */  addu       $t4, $t8, $t9
    /* 4060C 8003FA0C 30CD07C0 */  andi       $t5, $a2, 0x7C0
    /* 40610 8003FA10 018D7021 */  addu       $t6, $t4, $t5
    /* 40614 8003FA14 012E4821 */  addu       $t1, $t1, $t6
    /* 40618 8003FA18 0125001B */  divu       $zero, $t1, $a1
    /* 4061C 8003FA1C 30EF003E */  andi       $t7, $a3, 0x3E
    /* 40620 8003FA20 3118003E */  andi       $t8, $t0, 0x3E
    /* 40624 8003FA24 00004812 */  mflo       $t1
    /* 40628 8003FA28 01F8C821 */  addu       $t9, $t7, $t8
    /* 4062C 8003FA2C 30CC003E */  andi       $t4, $a2, 0x3E
    /* 40630 8003FA30 032C6821 */  addu       $t5, $t9, $t4
    /* 40634 8003FA34 014D5021 */  addu       $t2, $t2, $t5
    /* 40638 8003FA38 0145001B */  divu       $zero, $t2, $a1
    /* 4063C 8003FA3C 00005012 */  mflo       $t2
    /* 40640 8003FA40 312F07C0 */  andi       $t7, $t1, 0x7C0
    /* 40644 8003FA44 306EF800 */  andi       $t6, $v1, 0xF800
    /* 40648 8003FA48 01CFC021 */  addu       $t8, $t6, $t7
    /* 4064C 8003FA4C 3159003E */  andi       $t9, $t2, 0x3E
    /* 40650 8003FA50 03191021 */  addu       $v0, $t8, $t9
    /* 40654 8003FA54 304CFFFF */  andi       $t4, $v0, 0xFFFF
    /* 40658 8003FA58 14A00002 */  bnez       $a1, .L8003FA64
    /* 4065C 8003FA5C 00000000 */   nop
    /* 40660 8003FA60 0007000D */  break      7
  .L8003FA64:
    /* 40664 8003FA64 01801025 */  or         $v0, $t4, $zero
    /* 40668 8003FA68 14A00002 */  bnez       $a1, .L8003FA74
    /* 4066C 8003FA6C 00000000 */   nop
    /* 40670 8003FA70 0007000D */  break      7
  .L8003FA74:
    /* 40674 8003FA74 14A00002 */  bnez       $a1, .L8003FA80
    /* 40678 8003FA78 00000000 */   nop
    /* 4067C 8003FA7C 0007000D */  break      7
  .L8003FA80:
    /* 40680 8003FA80 03E00008 */  jr         $ra
    /* 40684 8003FA84 00000000 */   nop
endlabel pixelAverage9

/* First pixel plus the differences of two pairs, by channel. */
glabel pixelAddDifferences
    /* 40688 8003FA88 AFA40000 */  sw         $a0, 0x0($sp)
    /* 4068C 8003FA8C 308EFFFF */  andi       $t6, $a0, 0xFFFF
    /* 40690 8003FA90 AFA50004 */  sw         $a1, 0x4($sp)
    /* 40694 8003FA94 30AFFFFF */  andi       $t7, $a1, 0xFFFF
    /* 40698 8003FA98 AFA60008 */  sw         $a2, 0x8($sp)
    /* 4069C 8003FA9C 30D8FFFF */  andi       $t8, $a2, 0xFFFF
    /* 406A0 8003FAA0 AFA7000C */  sw         $a3, 0xC($sp)
    /* 406A4 8003FAA4 30F9FFFF */  andi       $t9, $a3, 0xFFFF
    /* 406A8 8003FAA8 03203825 */  or         $a3, $t9, $zero
    /* 406AC 8003FAAC 03003025 */  or         $a2, $t8, $zero
    /* 406B0 8003FAB0 01E02825 */  or         $a1, $t7, $zero
    /* 406B4 8003FAB4 01C02025 */  or         $a0, $t6, $zero
    /* 406B8 8003FAB8 30ACF800 */  andi       $t4, $a1, 0xF800
    /* 406BC 8003FABC 30CEF800 */  andi       $t6, $a2, 0xF800
    /* 406C0 8003FAC0 97AB0012 */  lhu        $t3, 0x12($sp)
    /* 406C4 8003FAC4 000E7AC3 */  sra        $t7, $t6, 11
    /* 406C8 8003FAC8 000C6AC3 */  sra        $t5, $t4, 11
    /* 406CC 8003FACC 01AFC023 */  subu       $t8, $t5, $t7
    /* 406D0 8003FAD0 30F9F800 */  andi       $t9, $a3, 0xF800
    /* 406D4 8003FAD4 001962C3 */  sra        $t4, $t9, 11
    /* 406D8 8003FAD8 316DF800 */  andi       $t5, $t3, 0xF800
    /* 406DC 8003FADC 000D7AC3 */  sra        $t7, $t5, 11
    /* 406E0 8003FAE0 030C7021 */  addu       $t6, $t8, $t4
    /* 406E4 8003FAE4 01CFC823 */  subu       $t9, $t6, $t7
    /* 406E8 8003FAE8 0019C2C0 */  sll        $t8, $t9, 11
    /* 406EC 8003FAEC 308CF800 */  andi       $t4, $a0, 0xF800
    /* 406F0 8003FAF0 01987021 */  addu       $t6, $t4, $t8
    /* 406F4 8003FAF4 30D807C0 */  andi       $t8, $a2, 0x7C0
    /* 406F8 8003FAF8 30B907C0 */  andi       $t9, $a1, 0x7C0
    /* 406FC 8003FAFC 00196183 */  sra        $t4, $t9, 6
    /* 40700 8003FB00 00186983 */  sra        $t5, $t8, 6
    /* 40704 8003FB04 30F907C0 */  andi       $t9, $a3, 0x7C0
    /* 40708 8003FB08 31CFF800 */  andi       $t7, $t6, 0xF800
    /* 4070C 8003FB0C 018D7023 */  subu       $t6, $t4, $t5
    /* 40710 8003FB10 0019C183 */  sra        $t8, $t9, 6
    /* 40714 8003FB14 316D07C0 */  andi       $t5, $t3, 0x7C0
    /* 40718 8003FB18 000DC983 */  sra        $t9, $t5, 6
    /* 4071C 8003FB1C 01D86021 */  addu       $t4, $t6, $t8
    /* 40720 8003FB20 01997023 */  subu       $t6, $t4, $t9
    /* 40724 8003FB24 000EC180 */  sll        $t8, $t6, 6
    /* 40728 8003FB28 308D07C0 */  andi       $t5, $a0, 0x7C0
    /* 4072C 8003FB2C 01B8C821 */  addu       $t9, $t5, $t8
    /* 40730 8003FB30 332E07C0 */  andi       $t6, $t9, 0x7C0
    /* 40734 8003FB34 01EE6821 */  addu       $t5, $t7, $t6
    /* 40738 8003FB38 30D9003E */  andi       $t9, $a2, 0x3E
    /* 4073C 8003FB3C 30B8003E */  andi       $t8, $a1, 0x3E
    /* 40740 8003FB40 00186043 */  sra        $t4, $t8, 1
    /* 40744 8003FB44 00197843 */  sra        $t7, $t9, 1
    /* 40748 8003FB48 30F8003E */  andi       $t8, $a3, 0x3E
    /* 4074C 8003FB4C 0018C843 */  sra        $t9, $t8, 1
    /* 40750 8003FB50 018F7023 */  subu       $t6, $t4, $t7
    /* 40754 8003FB54 316F003E */  andi       $t7, $t3, 0x3E
    /* 40758 8003FB58 000FC043 */  sra        $t8, $t7, 1
    /* 4075C 8003FB5C 01D96021 */  addu       $t4, $t6, $t9
    /* 40760 8003FB60 01987023 */  subu       $t6, $t4, $t8
    /* 40764 8003FB64 000EC840 */  sll        $t9, $t6, 1
    /* 40768 8003FB68 308F003E */  andi       $t7, $a0, 0x3E
    /* 4076C 8003FB6C 01F9C021 */  addu       $t8, $t7, $t9
    /* 40770 8003FB70 330E003E */  andi       $t6, $t8, 0x3E
    /* 40774 8003FB74 01AE1021 */  addu       $v0, $t5, $t6
    /* 40778 8003FB78 304FFFFF */  andi       $t7, $v0, 0xFFFF
    /* 4077C 8003FB7C 01E01025 */  or         $v0, $t7, $zero
    /* 40780 8003FB80 03E00008 */  jr         $ra
    /* 40784 8003FB84 00000000 */   nop
endlabel pixelAddDifferences

/* Average of four pixels, by channel. */
glabel pixelAverage4
    /* 40788 8003FB88 AFA40000 */  sw         $a0, 0x0($sp)
    /* 4078C 8003FB8C 308EFFFF */  andi       $t6, $a0, 0xFFFF
    /* 40790 8003FB90 AFA50004 */  sw         $a1, 0x4($sp)
    /* 40794 8003FB94 30AFFFFF */  andi       $t7, $a1, 0xFFFF
    /* 40798 8003FB98 AFA60008 */  sw         $a2, 0x8($sp)
    /* 4079C 8003FB9C 30D8FFFF */  andi       $t8, $a2, 0xFFFF
    /* 407A0 8003FBA0 AFA7000C */  sw         $a3, 0xC($sp)
    /* 407A4 8003FBA4 30F9FFFF */  andi       $t9, $a3, 0xFFFF
    /* 407A8 8003FBA8 03203825 */  or         $a3, $t9, $zero
    /* 407AC 8003FBAC 03003025 */  or         $a2, $t8, $zero
    /* 407B0 8003FBB0 01E02825 */  or         $a1, $t7, $zero
    /* 407B4 8003FBB4 01C02025 */  or         $a0, $t6, $zero
    /* 407B8 8003FBB8 308BF800 */  andi       $t3, $a0, 0xF800
    /* 407BC 8003FBBC 30ACF800 */  andi       $t4, $a1, 0xF800
    /* 407C0 8003FBC0 016C6821 */  addu       $t5, $t3, $t4
    /* 407C4 8003FBC4 30CEF800 */  andi       $t6, $a2, 0xF800
    /* 407C8 8003FBC8 01AE7821 */  addu       $t7, $t5, $t6
    /* 407CC 8003FBCC 30F8F800 */  andi       $t8, $a3, 0xF800
    /* 407D0 8003FBD0 01F8C821 */  addu       $t9, $t7, $t8
    /* 407D4 8003FBD4 00196082 */  srl        $t4, $t9, 2
    /* 407D8 8003FBD8 30AF07C0 */  andi       $t7, $a1, 0x7C0
    /* 407DC 8003FBDC 308E07C0 */  andi       $t6, $a0, 0x7C0
    /* 407E0 8003FBE0 01CFC021 */  addu       $t8, $t6, $t7
    /* 407E4 8003FBE4 318DF800 */  andi       $t5, $t4, 0xF800
    /* 407E8 8003FBE8 30D907C0 */  andi       $t9, $a2, 0x7C0
    /* 407EC 8003FBEC 03195821 */  addu       $t3, $t8, $t9
    /* 407F0 8003FBF0 30EC07C0 */  andi       $t4, $a3, 0x7C0
    /* 407F4 8003FBF4 016C7021 */  addu       $t6, $t3, $t4
    /* 407F8 8003FBF8 000EC083 */  sra        $t8, $t6, 2
    /* 407FC 8003FBFC 331907C0 */  andi       $t9, $t8, 0x7C0
    /* 40800 8003FC00 01B95821 */  addu       $t3, $t5, $t9
    /* 40804 8003FC04 30AE003E */  andi       $t6, $a1, 0x3E
    /* 40808 8003FC08 308C003E */  andi       $t4, $a0, 0x3E
    /* 4080C 8003FC0C 018E7821 */  addu       $t7, $t4, $t6
    /* 40810 8003FC10 30D8003E */  andi       $t8, $a2, 0x3E
    /* 40814 8003FC14 01F86821 */  addu       $t5, $t7, $t8
    /* 40818 8003FC18 30F9003E */  andi       $t9, $a3, 0x3E
    /* 4081C 8003FC1C 01B96021 */  addu       $t4, $t5, $t9
    /* 40820 8003FC20 000C7883 */  sra        $t7, $t4, 2
    /* 40824 8003FC24 31F8003E */  andi       $t8, $t7, 0x3E
    /* 40828 8003FC28 01781021 */  addu       $v0, $t3, $t8
    /* 4082C 8003FC2C 304DFFFF */  andi       $t5, $v0, 0xFFFF
    /* 40830 8003FC30 01A01025 */  or         $v0, $t5, $zero
    /* 40834 8003FC34 03E00008 */  jr         $ra
    /* 40838 8003FC38 00000000 */   nop
endlabel pixelAverage4

/* Average of four pixels by halving twice. */
glabel pixelAverage4Fast
    /* 4083C 8003FC3C AFA40000 */  sw         $a0, 0x0($sp)
    /* 40840 8003FC40 308EFFFF */  andi       $t6, $a0, 0xFFFF
    /* 40844 8003FC44 AFA50004 */  sw         $a1, 0x4($sp)
    /* 40848 8003FC48 30AFFFFF */  andi       $t7, $a1, 0xFFFF
    /* 4084C 8003FC4C AFA60008 */  sw         $a2, 0x8($sp)
    /* 40850 8003FC50 30D8FFFF */  andi       $t8, $a2, 0xFFFF
    /* 40854 8003FC54 AFA7000C */  sw         $a3, 0xC($sp)
    /* 40858 8003FC58 30F9FFFF */  andi       $t9, $a3, 0xFFFF
    /* 4085C 8003FC5C 03203825 */  or         $a3, $t9, $zero
    /* 40860 8003FC60 03003025 */  or         $a2, $t8, $zero
    /* 40864 8003FC64 01E02825 */  or         $a1, $t7, $zero
    /* 40868 8003FC68 01C02025 */  or         $a0, $t6, $zero
    /* 4086C 8003FC6C 2403F7BD */  addiu      $v1, $zero, -0x843
    /* 40870 8003FC70 00834024 */  and        $t0, $a0, $v1
    /* 40874 8003FC74 00084843 */  sra        $t1, $t0, 1
    /* 40878 8003FC78 00A35024 */  and        $t2, $a1, $v1
    /* 4087C 8003FC7C 000A5843 */  sra        $t3, $t2, 1
    /* 40880 8003FC80 00C37824 */  and        $t7, $a2, $v1
    /* 40884 8003FC84 00E3C824 */  and        $t9, $a3, $v1
    /* 40888 8003FC88 00194043 */  sra        $t0, $t9, 1
    /* 4088C 8003FC8C 000FC043 */  sra        $t8, $t7, 1
    /* 40890 8003FC90 012B6021 */  addu       $t4, $t1, $t3
    /* 40894 8003FC94 03085021 */  addu       $t2, $t8, $t0
    /* 40898 8003FC98 01434824 */  and        $t1, $t2, $v1
    /* 4089C 8003FC9C 01836824 */  and        $t5, $t4, $v1
    /* 408A0 8003FCA0 000D7043 */  sra        $t6, $t5, 1
    /* 408A4 8003FCA4 00095843 */  sra        $t3, $t1, 1
    /* 408A8 8003FCA8 01CB1021 */  addu       $v0, $t6, $t3
    /* 408AC 8003FCAC 304CFFFF */  andi       $t4, $v0, 0xFFFF
    /* 408B0 8003FCB0 01801025 */  or         $v0, $t4, $zero
    /* 408B4 8003FCB4 03E00008 */  jr         $ra
    /* 408B8 8003FCB8 00000000 */   nop
endlabel pixelAverage4Fast

/* Largest value of each channel of two pixels. */
glabel pixelBrightest
    /* 408BC 8003FCBC AFA40000 */  sw         $a0, 0x0($sp)
    /* 408C0 8003FCC0 308EFFFF */  andi       $t6, $a0, 0xFFFF
    /* 408C4 8003FCC4 AFA50004 */  sw         $a1, 0x4($sp)
    /* 408C8 8003FCC8 30AFFFFF */  andi       $t7, $a1, 0xFFFF
    /* 408CC 8003FCCC 01E02825 */  or         $a1, $t7, $zero
    /* 408D0 8003FCD0 01C02025 */  or         $a0, $t6, $zero
    /* 408D4 8003FCD4 30A3F800 */  andi       $v1, $a1, 0xF800
    /* 408D8 8003FCD8 3087F800 */  andi       $a3, $a0, 0xF800
    /* 408DC 8003FCDC 0067082A */  slt        $at, $v1, $a3
    /* 408E0 8003FCE0 00A01025 */  or         $v0, $a1, $zero
    /* 408E4 8003FCE4 10200003 */  beqz       $at, .L8003FCF4
    /* 408E8 8003FCE8 00803025 */   or        $a2, $a0, $zero
    /* 408EC 8003FCEC 10000002 */  b          .L8003FCF8
    /* 408F0 8003FCF0 30E4FFFF */   andi      $a0, $a3, 0xFFFF
  .L8003FCF4:
    /* 408F4 8003FCF4 3064FFFF */  andi       $a0, $v1, 0xFFFF
  .L8003FCF8:
    /* 408F8 8003FCF8 304307C0 */  andi       $v1, $v0, 0x7C0
    /* 408FC 8003FCFC 30C507C0 */  andi       $a1, $a2, 0x7C0
    /* 40900 8003FD00 0065082A */  slt        $at, $v1, $a1
    /* 40904 8003FD04 10200003 */  beqz       $at, .L8003FD14
    /* 40908 8003FD08 3067FFFF */   andi      $a3, $v1, 0xFFFF
    /* 4090C 8003FD0C 10000001 */  b          .L8003FD14
    /* 40910 8003FD10 30A7FFFF */   andi      $a3, $a1, 0xFFFF
  .L8003FD14:
    /* 40914 8003FD14 3043003E */  andi       $v1, $v0, 0x3E
    /* 40918 8003FD18 30C5003E */  andi       $a1, $a2, 0x3E
    /* 4091C 8003FD1C 0065082A */  slt        $at, $v1, $a1
    /* 40920 8003FD20 10200003 */  beqz       $at, .L8003FD30
    /* 40924 8003FD24 0087C021 */   addu      $t8, $a0, $a3
    /* 40928 8003FD28 10000002 */  b          .L8003FD34
    /* 4092C 8003FD2C 30A6FFFF */   andi      $a2, $a1, 0xFFFF
  .L8003FD30:
    /* 40930 8003FD30 3066FFFF */  andi       $a2, $v1, 0xFFFF
  .L8003FD34:
    /* 40934 8003FD34 03061021 */  addu       $v0, $t8, $a2
    /* 40938 8003FD38 3059FFFF */  andi       $t9, $v0, 0xFFFF
    /* 4093C 8003FD3C 03201025 */  or         $v0, $t9, $zero
    /* 40940 8003FD40 03E00008 */  jr         $ra
    /* 40944 8003FD44 00000000 */   nop
endlabel pixelBrightest

/* darkest of several pixels */
glabel pixelDarkest
    /* 40948 8003FD48 AFA40000 */  sw         $a0, 0x0($sp)
    /* 4094C 8003FD4C 308EFFFF */  andi       $t6, $a0, 0xFFFF
    /* 40950 8003FD50 AFA50004 */  sw         $a1, 0x4($sp)
    /* 40954 8003FD54 30AFFFFF */  andi       $t7, $a1, 0xFFFF
    /* 40958 8003FD58 AFA7000C */  sw         $a3, 0xC($sp)
    /* 4095C 8003FD5C 30F8FFFF */  andi       $t8, $a3, 0xFFFF
    /* 40960 8003FD60 03003825 */  or         $a3, $t8, $zero
    /* 40964 8003FD64 01E02825 */  or         $a1, $t7, $zero
    /* 40968 8003FD68 01C02025 */  or         $a0, $t6, $zero
    /* 4096C 8003FD6C AFA60008 */  sw         $a2, 0x8($sp)
    /* 40970 8003FD70 3083F800 */  andi       $v1, $a0, 0xF800
    /* 40974 8003FD74 30AAF800 */  andi       $t2, $a1, 0xF800
    /* 40978 8003FD78 006A082A */  slt        $at, $v1, $t2
    /* 4097C 8003FD7C 00804025 */  or         $t0, $a0, $zero
    /* 40980 8003FD80 10200003 */  beqz       $at, .L8003FD90
    /* 40984 8003FD84 00A04825 */   or        $t1, $a1, $zero
    /* 40988 8003FD88 10000002 */  b          .L8003FD94
    /* 4098C 8003FD8C 3062FFFF */   andi      $v0, $v1, 0xFFFF
  .L8003FD90:
    /* 40990 8003FD90 3142FFFF */  andi       $v0, $t2, 0xFFFF
  .L8003FD94:
    /* 40994 8003FD94 310407C0 */  andi       $a0, $t0, 0x7C0
    /* 40998 8003FD98 312507C0 */  andi       $a1, $t1, 0x7C0
    /* 4099C 8003FD9C 0085082A */  slt        $at, $a0, $a1
    /* 409A0 8003FDA0 10200003 */  beqz       $at, .L8003FDB0
    /* 409A4 8003FDA4 30A3FFFF */   andi      $v1, $a1, 0xFFFF
    /* 409A8 8003FDA8 10000001 */  b          .L8003FDB0
    /* 409AC 8003FDAC 3083FFFF */   andi      $v1, $a0, 0xFFFF
  .L8003FDB0:
    /* 409B0 8003FDB0 3104003E */  andi       $a0, $t0, 0x3E
    /* 409B4 8003FDB4 3125003E */  andi       $a1, $t1, 0x3E
    /* 409B8 8003FDB8 0085082A */  slt        $at, $a0, $a1
    /* 409BC 8003FDBC 10200003 */  beqz       $at, .L8003FDCC
    /* 409C0 8003FDC0 30A6FFFF */   andi      $a2, $a1, 0xFFFF
    /* 409C4 8003FDC4 10000001 */  b          .L8003FDCC
    /* 409C8 8003FDC8 3086FFFF */   andi      $a2, $a0, 0xFFFF
  .L8003FDCC:
    /* 409CC 8003FDCC 97A4000A */  lhu        $a0, 0xA($sp)
    /* 409D0 8003FDD0 30E9F800 */  andi       $t1, $a3, 0xF800
    /* 409D4 8003FDD4 00E04025 */  or         $t0, $a3, $zero
    /* 409D8 8003FDD8 3085F800 */  andi       $a1, $a0, 0xF800
    /* 409DC 8003FDDC 00A9082A */  slt        $at, $a1, $t1
    /* 409E0 8003FDE0 10200003 */  beqz       $at, .L8003FDF0
    /* 409E4 8003FDE4 3127FFFF */   andi      $a3, $t1, 0xFFFF
    /* 409E8 8003FDE8 10000001 */  b          .L8003FDF0
    /* 409EC 8003FDEC 30A7FFFF */   andi      $a3, $a1, 0xFFFF
  .L8003FDF0:
    /* 409F0 8003FDF0 308507C0 */  andi       $a1, $a0, 0x7C0
    /* 409F4 8003FDF4 310907C0 */  andi       $t1, $t0, 0x7C0
    /* 409F8 8003FDF8 00A9082A */  slt        $at, $a1, $t1
    /* 409FC 8003FDFC 10200003 */  beqz       $at, .L8003FE0C
    /* 40A00 8003FE00 312AFFFF */   andi      $t2, $t1, 0xFFFF
    /* 40A04 8003FE04 10000001 */  b          .L8003FE0C
    /* 40A08 8003FE08 30AAFFFF */   andi      $t2, $a1, 0xFFFF
  .L8003FE0C:
    /* 40A0C 8003FE0C 3085003E */  andi       $a1, $a0, 0x3E
    /* 40A10 8003FE10 3109003E */  andi       $t1, $t0, 0x3E
    /* 40A14 8003FE14 00A9082A */  slt        $at, $a1, $t1
    /* 40A18 8003FE18 10200003 */  beqz       $at, .L8003FE28
    /* 40A1C 8003FE1C 3124FFFF */   andi      $a0, $t1, 0xFFFF
    /* 40A20 8003FE20 10000001 */  b          .L8003FE28
    /* 40A24 8003FE24 30A4FFFF */   andi      $a0, $a1, 0xFFFF
  .L8003FE28:
    /* 40A28 8003FE28 00E2082A */  slt        $at, $a3, $v0
    /* 40A2C 8003FE2C 10200002 */  beqz       $at, .L8003FE38
    /* 40A30 8003FE30 00402825 */   or        $a1, $v0, $zero
    /* 40A34 8003FE34 30E5FFFF */  andi       $a1, $a3, 0xFFFF
  .L8003FE38:
    /* 40A38 8003FE38 0143082A */  slt        $at, $t2, $v1
    /* 40A3C 8003FE3C 10200002 */  beqz       $at, .L8003FE48
    /* 40A40 8003FE40 00603825 */   or        $a3, $v1, $zero
    /* 40A44 8003FE44 3147FFFF */  andi       $a3, $t2, 0xFFFF
  .L8003FE48:
    /* 40A48 8003FE48 0086082A */  slt        $at, $a0, $a2
    /* 40A4C 8003FE4C 10200002 */  beqz       $at, .L8003FE58
    /* 40A50 8003FE50 00C01825 */   or        $v1, $a2, $zero
    /* 40A54 8003FE54 3083FFFF */  andi       $v1, $a0, 0xFFFF
  .L8003FE58:
    /* 40A58 8003FE58 00A7C821 */  addu       $t9, $a1, $a3
    /* 40A5C 8003FE5C 03231021 */  addu       $v0, $t9, $v1
    /* 40A60 8003FE60 304BFFFF */  andi       $t3, $v0, 0xFFFF
    /* 40A64 8003FE64 01601025 */  or         $v0, $t3, $zero
    /* 40A68 8003FE68 03E00008 */  jr         $ra
    /* 40A6C 8003FE6C 00000000 */   nop
endlabel pixelDarkest

/* Chooses the picture effect by number. */
glabel pictureEffectApply
    /* 40A70 8003FE70 27BDFF90 */  addiu      $sp, $sp, -0x70
    /* 40A74 8003FE74 AFB60038 */  sw         $s6, 0x38($sp)
    /* 40A78 8003FE78 AFB10024 */  sw         $s1, 0x24($sp)
    /* 40A7C 8003FE7C 00C08825 */  or         $s1, $a2, $zero
    /* 40A80 8003FE80 00A0B025 */  or         $s6, $a1, $zero
    /* 40A84 8003FE84 AFBF0044 */  sw         $ra, 0x44($sp)
    /* 40A88 8003FE88 AFBE0040 */  sw         $fp, 0x40($sp)
    /* 40A8C 8003FE8C AFB7003C */  sw         $s7, 0x3C($sp)
    /* 40A90 8003FE90 AFB50034 */  sw         $s5, 0x34($sp)
    /* 40A94 8003FE94 AFB40030 */  sw         $s4, 0x30($sp)
    /* 40A98 8003FE98 AFB3002C */  sw         $s3, 0x2C($sp)
    /* 40A9C 8003FE9C AFB20028 */  sw         $s2, 0x28($sp)
    /* 40AA0 8003FEA0 AFB00020 */  sw         $s0, 0x20($sp)
    /* 40AA4 8003FEA4 AFA40070 */  sw         $a0, 0x70($sp)
    /* 40AA8 8003FEA8 AFA7007C */  sw         $a3, 0x7C($sp)
    /* 40AAC 8003FEAC 44962000 */  mtc1       $s6, $f4
    /* 40AB0 8003FEB0 3C014140 */  lui        $at, (0x41400000 >> 16)
    /* 40AB4 8003FEB4 44814000 */  mtc1       $at, $f8
    /* 40AB8 8003FEB8 468021A0 */  cvt.s.w    $f6, $f4
    /* 40ABC 8003FEBC 0000B825 */  or         $s7, $zero, $zero
    /* 40AC0 8003FEC0 0000F025 */  or         $fp, $zero, $zero
    /* 40AC4 8003FEC4 46083281 */  sub.s      $f10, $f6, $f8
    /* 40AC8 8003FEC8 4600540D */  trunc.w.s  $f16, $f10
    /* 40ACC 8003FECC 44038000 */  mfc1       $v1, $f16
    /* 40AD0 8003FED0 00000000 */  nop
    /* 40AD4 8003FED4 04610002 */  bgez       $v1, .L8003FEE0
    /* 40AD8 8003FED8 00000000 */   nop
    /* 40ADC 8003FEDC 00001825 */  or         $v1, $zero, $zero
  .L8003FEE0:
    /* 40AE0 8003FEE0 0C0175B2 */  jal        viGetSize
    /* 40AE4 8003FEE4 AFA30068 */   sw        $v1, 0x68($sp)
    /* 40AE8 8003FEE8 3050FFFF */  andi       $s0, $v0, 0xFFFF
    /* 40AEC 8003FEEC 0C00DE49 */  jal        rcpWaitGfxTask
    /* 40AF0 8003FEF0 00029403 */   sra       $s2, $v0, 16
    /* 40AF4 8003FEF4 2638FFFB */  addiu      $t8, $s1, -0x5
    /* 40AF8 8003FEF8 2F01000A */  sltiu      $at, $t8, 0xA
    /* 40AFC 8003FEFC AFB10048 */  sw         $s1, 0x48($sp)
    /* 40B00 8003FF00 10200058 */  beqz       $at, .L80040064
    /* 40B04 8003FF04 02207825 */   or        $t7, $s1, $zero
    /* 40B08 8003FF08 0018C080 */  sll        $t8, $t8, 2
    /* 40B0C 8003FF0C 3C01800A */  lui        $at, %hi(jtbl_8009A4A4)
    /* 40B10 8003FF10 00380821 */  addu       $at, $at, $t8
    /* 40B14 8003FF14 8C38A4A4 */  lw         $t8, %lo(jtbl_8009A4A4)($at)
    /* 40B18 8003FF18 03000008 */  jr         $t8
    /* 40B1C 8003FF1C 00000000 */   nop
  jlabel .L8003FF20
    /* 40B20 8003FF20 3C11800C */  lui        $s1, %hi(D_800BCCAC)
    /* 40B24 8003FF24 3C15800C */  lui        $s5, %hi(D_800BCCA8)
    /* 40B28 8003FF28 26B5CCA8 */  addiu      $s5, $s5, %lo(D_800BCCA8)
    /* 40B2C 8003FF2C 2631CCAC */  addiu      $s1, $s1, %lo(D_800BCCAC)
    /* 40B30 8003FF30 8E240000 */  lw         $a0, 0x0($s1)
    /* 40B34 8003FF34 8EA50000 */  lw         $a1, 0x0($s5)
    /* 40B38 8003FF38 02003025 */  or         $a2, $s0, $zero
    /* 40B3C 8003FF3C 0C0103BF */  jal        pictureSetBits
    /* 40B40 8003FF40 02403825 */   or        $a3, $s2, $zero
    /* 40B44 8003FF44 8E240000 */  lw         $a0, 0x0($s1)
    /* 40B48 8003FF48 02002825 */  or         $a1, $s0, $zero
    /* 40B4C 8003FF4C 02403025 */  or         $a2, $s2, $zero
    /* 40B50 8003FF50 0C010248 */  jal        pictureClearRandomBits
    /* 40B54 8003FF54 2407000A */   addiu     $a3, $zero, 0xA
    /* 40B58 8003FF58 10000042 */  b          .L80040064
    /* 40B5C 8003FF5C 00000000 */   nop
  jlabel .L8003FF60
    /* 40B60 8003FF60 3C11800C */  lui        $s1, %hi(D_800BCCAC)
    /* 40B64 8003FF64 3C15800C */  lui        $s5, %hi(D_800BCCA8)
    /* 40B68 8003FF68 26B5CCA8 */  addiu      $s5, $s5, %lo(D_800BCCA8)
    /* 40B6C 8003FF6C 2631CCAC */  addiu      $s1, $s1, %lo(D_800BCCAC)
    /* 40B70 8003FF70 8E240000 */  lw         $a0, 0x0($s1)
    /* 40B74 8003FF74 8EA50000 */  lw         $a1, 0x0($s5)
    /* 40B78 8003FF78 02003025 */  or         $a2, $s0, $zero
    /* 40B7C 8003FF7C 0C0103BF */  jal        pictureSetBits
    /* 40B80 8003FF80 02403825 */   or        $a3, $s2, $zero
    /* 40B84 8003FF84 8E240000 */  lw         $a0, 0x0($s1)
    /* 40B88 8003FF88 02002825 */  or         $a1, $s0, $zero
    /* 40B8C 8003FF8C 0C010274 */  jal        pictureMarkCentre
    /* 40B90 8003FF90 02403025 */   or        $a2, $s2, $zero
    /* 40B94 8003FF94 10000033 */  b          .L80040064
    /* 40B98 8003FF98 00000000 */   nop
  jlabel .L8003FF9C
    /* 40B9C 8003FF9C 3C11800C */  lui        $s1, %hi(D_800BCCAC)
    /* 40BA0 8003FFA0 3C15800C */  lui        $s5, %hi(D_800BCCA8)
    /* 40BA4 8003FFA4 26B5CCA8 */  addiu      $s5, $s5, %lo(D_800BCCA8)
    /* 40BA8 8003FFA8 2631CCAC */  addiu      $s1, $s1, %lo(D_800BCCAC)
    /* 40BAC 8003FFAC 8E240000 */  lw         $a0, 0x0($s1)
    /* 40BB0 8003FFB0 8EA50000 */  lw         $a1, 0x0($s5)
    /* 40BB4 8003FFB4 02003025 */  or         $a2, $s0, $zero
    /* 40BB8 8003FFB8 0C0103BF */  jal        pictureSetBits
    /* 40BBC 8003FFBC 02403825 */   or        $a3, $s2, $zero
    /* 40BC0 8003FFC0 8E240000 */  lw         $a0, 0x0($s1)
    /* 40BC4 8003FFC4 02002825 */  or         $a1, $s0, $zero
    /* 40BC8 8003FFC8 02403025 */  or         $a2, $s2, $zero
    /* 40BCC 8003FFCC 0C010281 */  jal        pictureMarkRandomLeft
    /* 40BD0 8003FFD0 24070004 */   addiu     $a3, $zero, 0x4
    /* 40BD4 8003FFD4 10000023 */  b          .L80040064
    /* 40BD8 8003FFD8 00000000 */   nop
  jlabel .L8003FFDC
    /* 40BDC 8003FFDC 3C11800C */  lui        $s1, %hi(D_800BCCAC)
    /* 40BE0 8003FFE0 3C15800C */  lui        $s5, %hi(D_800BCCA8)
    /* 40BE4 8003FFE4 26B5CCA8 */  addiu      $s5, $s5, %lo(D_800BCCA8)
    /* 40BE8 8003FFE8 2631CCAC */  addiu      $s1, $s1, %lo(D_800BCCAC)
    /* 40BEC 8003FFEC 8E240000 */  lw         $a0, 0x0($s1)
    /* 40BF0 8003FFF0 8EA50000 */  lw         $a1, 0x0($s5)
    /* 40BF4 8003FFF4 02003025 */  or         $a2, $s0, $zero
    /* 40BF8 8003FFF8 0C0103BF */  jal        pictureSetBits
    /* 40BFC 8003FFFC 02403825 */   or        $a3, $s2, $zero
    /* 40C00 80040000 8E240000 */  lw         $a0, 0x0($s1)
    /* 40C04 80040004 02002825 */  or         $a1, $s0, $zero
    /* 40C08 80040008 0C0102CD */  jal        pictureMarkCorners
    /* 40C0C 8004000C 02403025 */   or        $a2, $s2, $zero
    /* 40C10 80040010 10000014 */  b          .L80040064
    /* 40C14 80040014 00000000 */   nop
  jlabel .L80040018
    /* 40C18 80040018 10000012 */  b          .L80040064
    /* 40C1C 8004001C 2417FFFF */   addiu     $s7, $zero, -0x1
  jlabel .L80040020
    /* 40C20 80040020 10000010 */  b          .L80040064
    /* 40C24 80040024 24170001 */   addiu     $s7, $zero, 0x1
  jlabel .L80040028
    /* 40C28 80040028 1000000E */  b          .L80040064
    /* 40C2C 8004002C 241EFFFF */   addiu     $fp, $zero, -0x1
  jlabel .L80040030
    /* 40C30 80040030 1000000C */  b          .L80040064
    /* 40C34 80040034 241E0001 */   addiu     $fp, $zero, 0x1
  jlabel .L80040038
    /* 40C38 80040038 3C11800C */  lui        $s1, %hi(D_800BCCAC)
    /* 40C3C 8004003C 3C15800C */  lui        $s5, %hi(D_800BCCA8)
    /* 40C40 80040040 26B5CCA8 */  addiu      $s5, $s5, %lo(D_800BCCA8)
    /* 40C44 80040044 2631CCAC */  addiu      $s1, $s1, %lo(D_800BCCAC)
    /* 40C48 80040048 8E250000 */  lw         $a1, 0x0($s1)
    /* 40C4C 8004004C 8EA40000 */  lw         $a0, 0x0($s5)
    /* 40C50 80040050 02003025 */  or         $a2, $s0, $zero
    /* 40C54 80040054 0C0100DE */  jal        pictureAverage
    /* 40C58 80040058 02403825 */   or        $a3, $s2, $zero
    /* 40C5C 8004005C 1000009B */  b          .L800402CC
    /* 40C60 80040060 8FBF0044 */   lw        $ra, 0x44($sp)
  jlabel .L80040064
    /* 40C64 80040064 3C11800C */  lui        $s1, %hi(D_800BCCAC)
    /* 40C68 80040068 3C15800C */  lui        $s5, %hi(D_800BCCA8)
    /* 40C6C 8004006C 26B5CCA8 */  addiu      $s5, $s5, %lo(D_800BCCA8)
    /* 40C70 80040070 2631CCAC */  addiu      $s1, $s1, %lo(D_800BCCAC)
    /* 40C74 80040074 1AC00094 */  blez       $s6, .L800402C8
    /* 40C78 80040078 00004025 */   or        $t0, $zero, $zero
    /* 40C7C 8004007C 02C0A025 */  or         $s4, $s6, $zero
    /* 40C80 80040080 24130001 */  addiu      $s3, $zero, 0x1
  .L80040084:
    /* 40C84 80040084 24010003 */  addiu      $at, $zero, 0x3
    /* 40C88 80040088 0281001A */  div        $zero, $s4, $at
    /* 40C8C 8004008C 00001812 */  mflo       $v1
    /* 40C90 80040090 28610005 */  slti       $at, $v1, 0x5
    /* 40C94 80040094 14200002 */  bnez       $at, .L800400A0
    /* 40C98 80040098 8FA40070 */   lw        $a0, 0x70($sp)
    /* 40C9C 8004009C 2403FFFF */  addiu      $v1, $zero, -0x1
  .L800400A0:
    /* 40CA0 800400A0 24050001 */  addiu      $a1, $zero, 0x1
    /* 40CA4 800400A4 8E260000 */  lw         $a2, 0x0($s1)
    /* 40CA8 800400A8 AFA30058 */  sw         $v1, 0x58($sp)
    /* 40CAC 800400AC 0C00F314 */  jal        dlSetSegment
    /* 40CB0 800400B0 AFA8006C */   sw        $t0, 0x6C($sp)
    /* 40CB4 800400B4 8FB90048 */  lw         $t9, 0x48($sp)
    /* 40CB8 800400B8 8FA30058 */  lw         $v1, 0x58($sp)
    /* 40CBC 800400BC 8FA8006C */  lw         $t0, 0x6C($sp)
    /* 40CC0 800400C0 2729FFFF */  addiu      $t1, $t9, -0x1
    /* 40CC4 800400C4 2D21000F */  sltiu      $at, $t1, 0xF
    /* 40CC8 800400C8 1020007B */  beqz       $at, .L800402B8
    /* 40CCC 800400CC 00094880 */   sll       $t1, $t1, 2
    /* 40CD0 800400D0 3C01800A */  lui        $at, %hi(jtbl_8009A4CC)
    /* 40CD4 800400D4 00290821 */  addu       $at, $at, $t1
    /* 40CD8 800400D8 8C29A4CC */  lw         $t1, %lo(jtbl_8009A4CC)($at)
    /* 40CDC 800400DC 01200008 */  jr         $t1
    /* 40CE0 800400E0 00000000 */   nop
  jlabel .L800400E4
    /* 40CE4 800400E4 02130019 */  multu      $s0, $s3
    /* 40CE8 800400E8 00105043 */  sra        $t2, $s0, 1
    /* 40CEC 800400EC 00102903 */  sra        $a1, $s0, 4
    /* 40CF0 800400F0 00005812 */  mflo       $t3
    /* 40CF4 800400F4 00000000 */  nop
    /* 40CF8 800400F8 00000000 */  nop
    /* 40CFC 800400FC 0176001A */  div        $zero, $t3, $s6
    /* 40D00 80040100 00006012 */  mflo       $t4
    /* 40D04 80040104 000C6843 */  sra        $t5, $t4, 1
    /* 40D08 80040108 16C00002 */  bnez       $s6, .L80040114
    /* 40D0C 8004010C 00000000 */   nop
    /* 40D10 80040110 0007000D */  break      7
  .L80040114:
    /* 40D14 80040114 2401FFFF */  addiu      $at, $zero, -0x1
    /* 40D18 80040118 16C10004 */  bne        $s6, $at, .L8004012C
    /* 40D1C 8004011C 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 40D20 80040120 15610002 */  bne        $t3, $at, .L8004012C
    /* 40D24 80040124 00000000 */   nop
    /* 40D28 80040128 0006000D */  break      6
  .L8004012C:
    /* 40D2C 8004012C 014D2023 */  subu       $a0, $t2, $t5
    /* 40D30 80040130 0C010164 */  jal        pictureWavyWipe
    /* 40D34 80040134 00000000 */   nop
    /* 40D38 80040138 10000060 */  b          .L800402BC
    /* 40D3C 8004013C 02604025 */   or        $t0, $s3, $zero
  jlabel .L80040140
    /* 40D40 80040140 2401FFFF */  addiu      $at, $zero, -0x1
    /* 40D44 80040144 1061005C */  beq        $v1, $at, .L800402B8
    /* 40D48 80040148 02003025 */   or        $a2, $s0, $zero
    /* 40D4C 8004014C 8E240000 */  lw         $a0, 0x0($s1)
    /* 40D50 80040150 8EA50000 */  lw         $a1, 0x0($s5)
    /* 40D54 80040154 02403825 */  or         $a3, $s2, $zero
    /* 40D58 80040158 0C0100EB */  jal        pictureFadeInto
    /* 40D5C 8004015C AFA30010 */   sw        $v1, 0x10($sp)
    /* 40D60 80040160 10000056 */  b          .L800402BC
    /* 40D64 80040164 02604025 */   or        $t0, $s3, $zero
  jlabel .L80040168
    /* 40D68 80040168 05010004 */  bgez       $t0, .L8004017C
    /* 40D6C 8004016C 310E0001 */   andi      $t6, $t0, 0x1
    /* 40D70 80040170 11C00002 */  beqz       $t6, .L8004017C
    /* 40D74 80040174 00000000 */   nop
    /* 40D78 80040178 25CEFFFE */  addiu      $t6, $t6, -0x2
  .L8004017C:
    /* 40D7C 8004017C 11C00013 */  beqz       $t6, .L800401CC
    /* 40D80 80040180 02002825 */   or        $a1, $s0, $zero
    /* 40D84 80040184 00107840 */  sll        $t7, $s0, 1
    /* 40D88 80040188 01F6001A */  div        $zero, $t7, $s6
    /* 40D8C 8004018C 00003812 */  mflo       $a3
    /* 40D90 80040190 8E240000 */  lw         $a0, 0x0($s1)
    /* 40D94 80040194 02403025 */  or         $a2, $s2, $zero
    /* 40D98 80040198 16C00002 */  bnez       $s6, .L800401A4
    /* 40D9C 8004019C 00000000 */   nop
    /* 40DA0 800401A0 0007000D */  break      7
  .L800401A4:
    /* 40DA4 800401A4 2401FFFF */  addiu      $at, $zero, -0x1
    /* 40DA8 800401A8 16C10004 */  bne        $s6, $at, .L800401BC
    /* 40DAC 800401AC 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 40DB0 800401B0 15E10002 */  bne        $t7, $at, .L800401BC
    /* 40DB4 800401B4 00000000 */   nop
    /* 40DB8 800401B8 0006000D */  break      6
  .L800401BC:
    /* 40DBC 800401BC 0C0101D5 */  jal        pictureSmear
    /* 40DC0 800401C0 00000000 */   nop
    /* 40DC4 800401C4 1000003D */  b          .L800402BC
    /* 40DC8 800401C8 02604025 */   or        $t0, $s3, $zero
  .L800401CC:
    /* 40DCC 800401CC 02080019 */  multu      $s0, $t0
    /* 40DD0 800401D0 8E240000 */  lw         $a0, 0x0($s1)
    /* 40DD4 800401D4 8EA50000 */  lw         $a1, 0x0($s5)
    /* 40DD8 800401D8 02003025 */  or         $a2, $s0, $zero
    /* 40DDC 800401DC 02403825 */  or         $a3, $s2, $zero
    /* 40DE0 800401E0 0000C012 */  mflo       $t8
    /* 40DE4 800401E4 00000000 */  nop
    /* 40DE8 800401E8 00000000 */  nop
    /* 40DEC 800401EC 0316001A */  div        $zero, $t8, $s6
    /* 40DF0 800401F0 0000C812 */  mflo       $t9
    /* 40DF4 800401F4 AFB90010 */  sw         $t9, 0x10($sp)
    /* 40DF8 800401F8 16C00002 */  bnez       $s6, .L80040204
    /* 40DFC 800401FC 00000000 */   nop
    /* 40E00 80040200 0007000D */  break      7
  .L80040204:
    /* 40E04 80040204 2401FFFF */  addiu      $at, $zero, -0x1
    /* 40E08 80040208 16C10004 */  bne        $s6, $at, .L8004021C
    /* 40E0C 8004020C 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 40E10 80040210 17010002 */  bne        $t8, $at, .L8004021C
    /* 40E14 80040214 00000000 */   nop
    /* 40E18 80040218 0006000D */  break      6
  .L8004021C:
    /* 40E1C 8004021C 0C01021C */  jal        pictureCopyColumns
    /* 40E20 80040220 00000000 */   nop
    /* 40E24 80040224 10000025 */  b          .L800402BC
    /* 40E28 80040228 02604025 */   or        $t0, $s3, $zero
  jlabel .L8004022C
    /* 40E2C 8004022C 8E240000 */  lw         $a0, 0x0($s1)
    /* 40E30 80040230 8EA50000 */  lw         $a1, 0x0($s5)
    /* 40E34 80040234 02403025 */  or         $a2, $s2, $zero
    /* 40E38 80040238 0C010334 */  jal        pictureSpreadBits
    /* 40E3C 8004023C 02003825 */   or        $a3, $s0, $zero
    /* 40E40 80040240 1000001E */  b          .L800402BC
    /* 40E44 80040244 02604025 */   or        $t0, $s3, $zero
  jlabel .L80040248
    /* 40E48 80040248 8FA20068 */  lw         $v0, 0x68($sp)
    /* 40E4C 8004024C 02003025 */  or         $a2, $s0, $zero
    /* 40E50 80040250 02403825 */  or         $a3, $s2, $zero
    /* 40E54 80040254 0102082A */  slt        $at, $t0, $v0
    /* 40E58 80040258 1020000C */  beqz       $at, .L8004028C
    /* 40E5C 8004025C 24090002 */   addiu     $t1, $zero, 0x2
    /* 40E60 80040260 0048082A */  slt        $at, $v0, $t0
    /* 40E64 80040264 10200003 */  beqz       $at, .L80040274
    /* 40E68 80040268 02E02825 */   or        $a1, $s7, $zero
    /* 40E6C 8004026C 10000002 */  b          .L80040278
    /* 40E70 80040270 24040001 */   addiu     $a0, $zero, 0x1
  .L80040274:
    /* 40E74 80040274 00002025 */  or         $a0, $zero, $zero
  .L80040278:
    /* 40E78 80040278 03C03025 */  or         $a2, $fp, $zero
    /* 40E7C 8004027C 0C00FD98 */  jal        pictureBlur
    /* 40E80 80040280 8FA7007C */   lw        $a3, 0x7C($sp)
    /* 40E84 80040284 1000000D */  b          .L800402BC
    /* 40E88 80040288 02604025 */   or        $t0, $s3, $zero
  .L8004028C:
    /* 40E8C 8004028C 8E240000 */  lw         $a0, 0x0($s1)
    /* 40E90 80040290 8EA50000 */  lw         $a1, 0x0($s5)
    /* 40E94 80040294 0C0100EB */  jal        pictureFadeInto
    /* 40E98 80040298 AFA90010 */   sw        $t1, 0x10($sp)
    /* 40E9C 8004029C 10000007 */  b          .L800402BC
    /* 40EA0 800402A0 02604025 */   or        $t0, $s3, $zero
  jlabel .L800402A4
    /* 40EA4 800402A4 00002025 */  or         $a0, $zero, $zero
    /* 40EA8 800402A8 02E02825 */  or         $a1, $s7, $zero
    /* 40EAC 800402AC 03C03025 */  or         $a2, $fp, $zero
    /* 40EB0 800402B0 0C00FD98 */  jal        pictureBlur
    /* 40EB4 800402B4 8FA7007C */   lw        $a3, 0x7C($sp)
  jlabel .L800402B8
    /* 40EB8 800402B8 02604025 */  or         $t0, $s3, $zero
  .L800402BC:
    /* 40EBC 800402BC 2694FFFF */  addiu      $s4, $s4, -0x1
    /* 40EC0 800402C0 1676FF70 */  bne        $s3, $s6, .L80040084
    /* 40EC4 800402C4 26730001 */   addiu     $s3, $s3, 0x1
  .L800402C8:
    /* 40EC8 800402C8 8FBF0044 */  lw         $ra, 0x44($sp)
  .L800402CC:
    /* 40ECC 800402CC 8FB00020 */  lw         $s0, 0x20($sp)
    /* 40ED0 800402D0 8FB10024 */  lw         $s1, 0x24($sp)
    /* 40ED4 800402D4 8FB20028 */  lw         $s2, 0x28($sp)
    /* 40ED8 800402D8 8FB3002C */  lw         $s3, 0x2C($sp)
    /* 40EDC 800402DC 8FB40030 */  lw         $s4, 0x30($sp)
    /* 40EE0 800402E0 8FB50034 */  lw         $s5, 0x34($sp)
    /* 40EE4 800402E4 8FB60038 */  lw         $s6, 0x38($sp)
    /* 40EE8 800402E8 8FB7003C */  lw         $s7, 0x3C($sp)
    /* 40EEC 800402EC 8FBE0040 */  lw         $fp, 0x40($sp)
    /* 40EF0 800402F0 03E00008 */  jr         $ra
    /* 40EF4 800402F4 27BD0070 */   addiu     $sp, $sp, 0x70
endlabel pictureEffectApply

/* Copies one bit of every pixel from one picture to another. */
glabel pictureCopyBit
    /* 40EF8 800402F8 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 40EFC 800402FC AFB00004 */  sw         $s0, 0x4($sp)
    /* 40F00 80040300 00A08025 */  or         $s0, $a1, $zero
    /* 40F04 80040304 18E00019 */  blez       $a3, .L8004036C
    /* 40F08 80040308 00001025 */   or        $v0, $zero, $zero
    /* 40F0C 8004030C 8FA50018 */  lw         $a1, 0x18($sp)
  .L80040310:
    /* 40F10 80040310 18C00011 */  blez       $a2, .L80040358
    /* 40F14 80040314 00001825 */   or        $v1, $zero, $zero
    /* 40F18 80040318 240E0001 */  addiu      $t6, $zero, 0x1
    /* 40F1C 8004031C 00AE4004 */  sllv       $t0, $t6, $a1
    /* 40F20 80040320 01004827 */  not        $t1, $t0
  .L80040324:
    /* 40F24 80040324 948F0000 */  lhu        $t7, 0x0($a0)
    /* 40F28 80040328 96190000 */  lhu        $t9, 0x0($s0)
    /* 40F2C 8004032C 24630001 */  addiu      $v1, $v1, 0x1
    /* 40F30 80040330 306CFFFF */  andi       $t4, $v1, 0xFFFF
    /* 40F34 80040334 01E9C024 */  and        $t8, $t7, $t1
    /* 40F38 80040338 03285024 */  and        $t2, $t9, $t0
    /* 40F3C 8004033C 0186082A */  slt        $at, $t4, $a2
    /* 40F40 80040340 030A5825 */  or         $t3, $t8, $t2
    /* 40F44 80040344 01801825 */  or         $v1, $t4, $zero
    /* 40F48 80040348 A48B0000 */  sh         $t3, 0x0($a0)
    /* 40F4C 8004034C 24840002 */  addiu      $a0, $a0, 0x2
    /* 40F50 80040350 1420FFF4 */  bnez       $at, .L80040324
    /* 40F54 80040354 26100002 */   addiu     $s0, $s0, 0x2
  .L80040358:
    /* 40F58 80040358 24420001 */  addiu      $v0, $v0, 0x1
    /* 40F5C 8004035C 304DFFFF */  andi       $t5, $v0, 0xFFFF
    /* 40F60 80040360 01A7082A */  slt        $at, $t5, $a3
    /* 40F64 80040364 1420FFEA */  bnez       $at, .L80040310
    /* 40F68 80040368 01A01025 */   or        $v0, $t5, $zero
  .L8004036C:
    /* 40F6C 8004036C 8FB00004 */  lw         $s0, 0x4($sp)
    /* 40F70 80040370 03E00008 */  jr         $ra
    /* 40F74 80040374 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel pictureCopyBit

/* pixelAverageLines over a whole picture */
glabel pictureAverage
    /* 40F78 80040378 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 40F7C 8004037C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 40F80 80040380 AFA60020 */  sw         $a2, 0x20($sp)
    /* 40F84 80040384 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 40F88 80040388 01C70019 */  multu      $t6, $a3
    /* 40F8C 8004038C 00003012 */  mflo       $a2
    /* 40F90 80040390 00067883 */  sra        $t7, $a2, 2
    /* 40F94 80040394 0C014C93 */  jal        pixelAverageLines
    /* 40F98 80040398 01E03025 */   or        $a2, $t7, $zero
    /* 40F9C 8004039C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 40FA0 800403A0 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 40FA4 800403A4 03E00008 */  jr         $ra
    /* 40FA8 800403A8 00000000 */   nop
endlabel pictureAverage

/* Moves one picture a step towards another. */
glabel pictureFadeInto
    /* 40FAC 800403AC 27BDFFF0 */  addiu      $sp, $sp, -0x10
    /* 40FB0 800403B0 AFB1000C */  sw         $s1, 0xC($sp)
    /* 40FB4 800403B4 AFB00008 */  sw         $s0, 0x8($sp)
    /* 40FB8 800403B8 00808025 */  or         $s0, $a0, $zero
    /* 40FBC 800403BC 00A08825 */  or         $s1, $a1, $zero
    /* 40FC0 800403C0 10E00025 */  beqz       $a3, .L80040458
    /* 40FC4 800403C4 00001025 */   or        $v0, $zero, $zero
    /* 40FC8 800403C8 8FA90020 */  lw         $t1, 0x20($sp)
  .L800403CC:
    /* 40FCC 800403CC 10C0001F */  beqz       $a2, .L8004044C
    /* 40FD0 800403D0 00001825 */   or        $v1, $zero, $zero
  .L800403D4:
    /* 40FD4 800403D4 96040000 */  lhu        $a0, 0x0($s0)
    /* 40FD8 800403D8 96250000 */  lhu        $a1, 0x0($s1)
    /* 40FDC 800403DC 24630001 */  addiu      $v1, $v1, 0x1
    /* 40FE0 800403E0 3088F800 */  andi       $t0, $a0, 0xF800
    /* 40FE4 800403E4 01287004 */  sllv       $t6, $t0, $t1
    /* 40FE8 800403E8 30AFF800 */  andi       $t7, $a1, 0xF800
    /* 40FEC 800403EC 01CFC021 */  addu       $t8, $t6, $t7
    /* 40FF0 800403F0 0308C823 */  subu       $t9, $t8, $t0
    /* 40FF4 800403F4 308A07C0 */  andi       $t2, $a0, 0x7C0
    /* 40FF8 800403F8 012A7004 */  sllv       $t6, $t2, $t1
    /* 40FFC 800403FC 01396006 */  srlv       $t4, $t9, $t1
    /* 41000 80040400 30AF07C0 */  andi       $t7, $a1, 0x7C0
    /* 41004 80040404 01CFC021 */  addu       $t8, $t6, $t7
    /* 41008 80040408 030AC823 */  subu       $t9, $t8, $t2
    /* 4100C 8004040C 318DF800 */  andi       $t5, $t4, 0xF800
    /* 41010 80040410 01396006 */  srlv       $t4, $t9, $t1
    /* 41014 80040414 318E07C0 */  andi       $t6, $t4, 0x7C0
    /* 41018 80040418 308B003E */  andi       $t3, $a0, 0x3E
    /* 4101C 8004041C 012BC004 */  sllv       $t8, $t3, $t1
    /* 41020 80040420 30B9003E */  andi       $t9, $a1, 0x3E
    /* 41024 80040424 03196021 */  addu       $t4, $t8, $t9
    /* 41028 80040428 01AE7821 */  addu       $t7, $t5, $t6
    /* 4102C 8004042C 018B6823 */  subu       $t5, $t4, $t3
    /* 41030 80040430 012D7006 */  srlv       $t6, $t5, $t1
    /* 41034 80040434 31D8003E */  andi       $t8, $t6, 0x3E
    /* 41038 80040438 01F8C821 */  addu       $t9, $t7, $t8
    /* 4103C 8004043C A6190000 */  sh         $t9, 0x0($s0)
    /* 41040 80040440 26100002 */  addiu      $s0, $s0, 0x2
    /* 41044 80040444 1466FFE3 */  bne        $v1, $a2, .L800403D4
    /* 41048 80040448 26310002 */   addiu     $s1, $s1, 0x2
  .L8004044C:
    /* 4104C 8004044C 24420001 */  addiu      $v0, $v0, 0x1
    /* 41050 80040450 1447FFDE */  bne        $v0, $a3, .L800403CC
    /* 41054 80040454 00000000 */   nop
  .L80040458:
    /* 41058 80040458 8FB00008 */  lw         $s0, 0x8($sp)
    /* 4105C 8004045C 8FB1000C */  lw         $s1, 0xC($sp)
    /* 41060 80040460 03E00008 */  jr         $ra
    /* 41064 80040464 27BD0010 */   addiu     $sp, $sp, 0x10
endlabel pictureFadeInto

/* Moves two pictures a step towards each other. */
glabel pictureFadeBoth
    /* 41068 80040468 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 4106C 8004046C AFB1000C */  sw         $s1, 0xC($sp)
    /* 41070 80040470 AFB00008 */  sw         $s0, 0x8($sp)
    /* 41074 80040474 00808025 */  or         $s0, $a0, $zero
    /* 41078 80040478 00A08825 */  or         $s1, $a1, $zero
    /* 4107C 8004047C AFB5001C */  sw         $s5, 0x1C($sp)
    /* 41080 80040480 AFB40018 */  sw         $s4, 0x18($sp)
    /* 41084 80040484 AFB30014 */  sw         $s3, 0x14($sp)
    /* 41088 80040488 AFB20010 */  sw         $s2, 0x10($sp)
    /* 4108C 8004048C 10E00038 */  beqz       $a3, .L80040570
    /* 41090 80040490 00001025 */   or        $v0, $zero, $zero
    /* 41094 80040494 8FA90030 */  lw         $t1, 0x30($sp)
  .L80040498:
    /* 41098 80040498 10C00032 */  beqz       $a2, .L80040564
    /* 4109C 8004049C 00001825 */   or        $v1, $zero, $zero
    /* 410A0 800404A0 2534FFFF */  addiu      $s4, $t1, -0x1
  .L800404A4:
    /* 410A4 800404A4 96040000 */  lhu        $a0, 0x0($s0)
    /* 410A8 800404A8 96250000 */  lhu        $a1, 0x0($s1)
    /* 410AC 800404AC 24630001 */  addiu      $v1, $v1, 0x1
    /* 410B0 800404B0 3088F800 */  andi       $t0, $a0, 0xF800
    /* 410B4 800404B4 30AAF800 */  andi       $t2, $a1, 0xF800
    /* 410B8 800404B8 028A7004 */  sllv       $t6, $t2, $s4
    /* 410BC 800404BC 01C87821 */  addu       $t7, $t6, $t0
    /* 410C0 800404C0 0128C004 */  sllv       $t8, $t0, $t1
    /* 410C4 800404C4 030AC821 */  addu       $t9, $t8, $t2
    /* 410C8 800404C8 01EAA823 */  subu       $s5, $t7, $t2
    /* 410CC 800404CC 03287023 */  subu       $t6, $t9, $t0
    /* 410D0 800404D0 012E7806 */  srlv       $t7, $t6, $t1
    /* 410D4 800404D4 308B07C0 */  andi       $t3, $a0, 0x7C0
    /* 410D8 800404D8 012BC804 */  sllv       $t9, $t3, $t1
    /* 410DC 800404DC 30AC07C0 */  andi       $t4, $a1, 0x7C0
    /* 410E0 800404E0 032C7021 */  addu       $t6, $t9, $t4
    /* 410E4 800404E4 31F8F800 */  andi       $t8, $t7, 0xF800
    /* 410E8 800404E8 01CB7823 */  subu       $t7, $t6, $t3
    /* 410EC 800404EC 012FC806 */  srlv       $t9, $t7, $t1
    /* 410F0 800404F0 332E07C0 */  andi       $t6, $t9, 0x7C0
    /* 410F4 800404F4 308D003E */  andi       $t5, $a0, 0x3E
    /* 410F8 800404F8 012DC804 */  sllv       $t9, $t5, $t1
    /* 410FC 800404FC 030E7821 */  addu       $t7, $t8, $t6
    /* 41100 80040500 30B2003E */  andi       $s2, $a1, 0x3E
    /* 41104 80040504 0332C021 */  addu       $t8, $t9, $s2
    /* 41108 80040508 030D7023 */  subu       $t6, $t8, $t5
    /* 4110C 8004050C 012EC806 */  srlv       $t9, $t6, $t1
    /* 41110 80040510 3338003E */  andi       $t8, $t9, 0x3E
    /* 41114 80040514 01F87021 */  addu       $t6, $t7, $t8
    /* 41118 80040518 028C7804 */  sllv       $t7, $t4, $s4
    /* 4111C 8004051C A60E0000 */  sh         $t6, 0x0($s0)
    /* 41120 80040520 01EBC021 */  addu       $t8, $t7, $t3
    /* 41124 80040524 030C7023 */  subu       $t6, $t8, $t4
    /* 41128 80040528 028E7806 */  srlv       $t7, $t6, $s4
    /* 4112C 8004052C 02959806 */  srlv       $s3, $s5, $s4
    /* 41130 80040530 31F807C0 */  andi       $t8, $t7, 0x7C0
    /* 41134 80040534 3279F800 */  andi       $t9, $s3, 0xF800
    /* 41138 80040538 03387021 */  addu       $t6, $t9, $t8
    /* 4113C 8004053C 02927804 */  sllv       $t7, $s2, $s4
    /* 41140 80040540 01EDC821 */  addu       $t9, $t7, $t5
    /* 41144 80040544 0332C023 */  subu       $t8, $t9, $s2
    /* 41148 80040548 02987806 */  srlv       $t7, $t8, $s4
    /* 4114C 8004054C 31F9003E */  andi       $t9, $t7, 0x3E
    /* 41150 80040550 01D9C021 */  addu       $t8, $t6, $t9
    /* 41154 80040554 A6380000 */  sh         $t8, 0x0($s1)
    /* 41158 80040558 26100002 */  addiu      $s0, $s0, 0x2
    /* 4115C 8004055C 1466FFD1 */  bne        $v1, $a2, .L800404A4
    /* 41160 80040560 26310002 */   addiu     $s1, $s1, 0x2
  .L80040564:
    /* 41164 80040564 24420001 */  addiu      $v0, $v0, 0x1
    /* 41168 80040568 1447FFCB */  bne        $v0, $a3, .L80040498
    /* 4116C 8004056C 00000000 */   nop
  .L80040570:
    /* 41170 80040570 8FB00008 */  lw         $s0, 0x8($sp)
    /* 41174 80040574 8FB1000C */  lw         $s1, 0xC($sp)
    /* 41178 80040578 8FB20010 */  lw         $s2, 0x10($sp)
    /* 4117C 8004057C 8FB30014 */  lw         $s3, 0x14($sp)
    /* 41180 80040580 8FB40018 */  lw         $s4, 0x18($sp)
    /* 41184 80040584 8FB5001C */  lw         $s5, 0x1C($sp)
    /* 41188 80040588 03E00008 */  jr         $ra
    /* 4118C 8004058C 27BD0020 */   addiu     $sp, $sp, 0x20
endlabel pictureFadeBoth

/* old picture stays between two wavy edges that move to the middle; screen effect 1 */
glabel pictureWavyWipe
    /* 41190 80040590 27BDFF90 */  addiu      $sp, $sp, -0x70
    /* 41194 80040594 AFBE0038 */  sw         $fp, 0x38($sp)
    /* 41198 80040598 00A0F025 */  or         $fp, $a1, $zero
    /* 4119C 8004059C AFBF003C */  sw         $ra, 0x3C($sp)
    /* 411A0 800405A0 AFB70034 */  sw         $s7, 0x34($sp)
    /* 411A4 800405A4 AFB60030 */  sw         $s6, 0x30($sp)
    /* 411A8 800405A8 AFB5002C */  sw         $s5, 0x2C($sp)
    /* 411AC 800405AC AFB40028 */  sw         $s4, 0x28($sp)
    /* 411B0 800405B0 AFB30024 */  sw         $s3, 0x24($sp)
    /* 411B4 800405B4 AFB20020 */  sw         $s2, 0x20($sp)
    /* 411B8 800405B8 AFB1001C */  sw         $s1, 0x1C($sp)
    /* 411BC 800405BC AFB00018 */  sw         $s0, 0x18($sp)
    /* 411C0 800405C0 AFA40070 */  sw         $a0, 0x70($sp)
    /* 411C4 800405C4 0C0175B2 */  jal        viGetSize
    /* 411C8 800405C8 00000000 */   nop
    /* 411CC 800405CC 00021C03 */  sra        $v1, $v0, 16
    /* 411D0 800405D0 3C15800C */  lui        $s5, %hi(D_800BCCA8)
    /* 411D4 800405D4 3C14800C */  lui        $s4, %hi(D_800BCCAC)
    /* 411D8 800405D8 3045FFFF */  andi       $a1, $v0, 0xFFFF
    /* 411DC 800405DC 00603025 */  or         $a2, $v1, $zero
    /* 411E0 800405E0 8EB5CCA8 */  lw         $s5, %lo(D_800BCCA8)($s5)
    /* 411E4 800405E4 8E94CCAC */  lw         $s4, %lo(D_800BCCAC)($s4)
    /* 411E8 800405E8 1860004E */  blez       $v1, .L80040724
    /* 411EC 800405EC 0000B025 */   or        $s6, $zero, $zero
    /* 411F0 800405F0 8FA20070 */  lw         $v0, 0x70($sp)
    /* 411F4 800405F4 00031883 */  sra        $v1, $v1, 2
    /* 411F8 800405F8 00057843 */  sra        $t7, $a1, 1
    /* 411FC 800405FC 00027043 */  sra        $t6, $v0, 1
    /* 41200 80040600 AFAE004C */  sw         $t6, 0x4C($sp)
    /* 41204 80040604 AFAF0044 */  sw         $t7, 0x44($sp)
    /* 41208 80040608 AFA30048 */  sw         $v1, 0x48($sp)
    /* 4120C 8004060C 0005B840 */  sll        $s7, $a1, 1
    /* 41210 80040610 AFA5006C */  sw         $a1, 0x6C($sp)
    /* 41214 80040614 AFA60068 */  sw         $a2, 0x68($sp)
  .L80040618:
    /* 41218 80040618 8FA2004C */  lw         $v0, 0x4C($sp)
    /* 4121C 8004061C 8FA30048 */  lw         $v1, 0x48($sp)
    /* 41220 80040620 8FA5006C */  lw         $a1, 0x6C($sp)
    /* 41224 80040624 0056C021 */  addu       $t8, $v0, $s6
    /* 41228 80040628 0018CBC0 */  sll        $t9, $t8, 15
    /* 4122C 8004062C 0323001B */  divu       $zero, $t9, $v1
    /* 41230 80040630 00002012 */  mflo       $a0
    /* 41234 80040634 00044C00 */  sll        $t1, $a0, 16
    /* 41238 80040638 8FA60068 */  lw         $a2, 0x68($sp)
    /* 4123C 8004063C 14600002 */  bnez       $v1, .L80040648
    /* 41240 80040640 00000000 */   nop
    /* 41244 80040644 0007000D */  break      7
  .L80040648:
    /* 41248 80040648 00092403 */  sra        $a0, $t1, 16
    /* 4124C 8004064C 0C005876 */  jal        coss2
    /* 41250 80040650 00000000 */   nop
    /* 41254 80040654 8FAB0070 */  lw         $t3, 0x70($sp)
    /* 41258 80040658 8FA80044 */  lw         $t0, 0x44($sp)
    /* 4125C 8004065C 00026303 */  sra        $t4, $v0, 12
    /* 41260 80040660 016C8823 */  subu       $s1, $t3, $t4
    /* 41264 80040664 0111082A */  slt        $at, $t0, $s1
    /* 41268 80040668 10200002 */  beqz       $at, .L80040674
    /* 4126C 8004066C 00001025 */   or        $v0, $zero, $zero
    /* 41270 80040670 01008825 */  or         $s1, $t0, $zero
  .L80040674:
    /* 41274 80040674 06210002 */  bgez       $s1, .L80040680
    /* 41278 80040678 03C09025 */   or        $s2, $fp, $zero
    /* 4127C 8004067C 00118823 */  negu       $s1, $s1
  .L80040680:
    /* 41280 80040680 03D1082A */  slt        $at, $fp, $s1
    /* 41284 80040684 10200003 */  beqz       $at, .L80040694
    /* 41288 80040688 00117840 */   sll       $t7, $s1, 1
    /* 4128C 8004068C 10000001 */  b          .L80040694
    /* 41290 80040690 023E1023 */   subu      $v0, $s1, $fp
  .L80040694:
    /* 41294 80040694 023E082A */  slt        $at, $s1, $fp
    /* 41298 80040698 10200003 */  beqz       $at, .L800406A8
    /* 4129C 8004069C 00029840 */   sll       $s3, $v0, 1
    /* 412A0 800406A0 10000001 */  b          .L800406A8
    /* 412A4 800406A4 02209025 */   or        $s2, $s1, $zero
  .L800406A8:
    /* 412A8 800406A8 00026840 */  sll        $t5, $v0, 1
    /* 412AC 800406AC 028D7021 */  addu       $t6, $s4, $t5
    /* 412B0 800406B0 02AFC021 */  addu       $t8, $s5, $t7
    /* 412B4 800406B4 97060000 */  lhu        $a2, 0x0($t8)
    /* 412B8 800406B8 95C50000 */  lhu        $a1, 0x0($t6)
    /* 412BC 800406BC 02742021 */  addu       $a0, $s3, $s4
    /* 412C0 800406C0 0C00FCB1 */  jal        pictureBlendPixels
    /* 412C4 800406C4 02403825 */   or        $a3, $s2, $zero
    /* 412C8 800406C8 02F41021 */  addu       $v0, $s7, $s4
    /* 412CC 800406CC 00118040 */  sll        $s0, $s1, 1
    /* 412D0 800406D0 02F5C821 */  addu       $t9, $s7, $s5
    /* 412D4 800406D4 03304823 */  subu       $t1, $t9, $s0
    /* 412D8 800406D8 00535023 */  subu       $t2, $v0, $s3
    /* 412DC 800406DC 95460000 */  lhu        $a2, 0x0($t2)
    /* 412E0 800406E0 95250000 */  lhu        $a1, 0x0($t1)
    /* 412E4 800406E4 00502023 */  subu       $a0, $v0, $s0
    /* 412E8 800406E8 0C00FCB1 */  jal        pictureBlendPixels
    /* 412EC 800406EC 02403825 */   or        $a3, $s2, $zero
    /* 412F0 800406F0 8FAB006C */  lw         $t3, 0x6C($sp)
    /* 412F4 800406F4 02152021 */  addu       $a0, $s0, $s5
    /* 412F8 800406F8 02142821 */  addu       $a1, $s0, $s4
    /* 412FC 800406FC 01703023 */  subu       $a2, $t3, $s0
    /* 41300 80040700 00066040 */  sll        $t4, $a2, 1
    /* 41304 80040704 0C01F140 */  jal        bcopy
    /* 41308 80040708 01803025 */   or        $a2, $t4, $zero
    /* 4130C 8004070C 8FAD0068 */  lw         $t5, 0x68($sp)
    /* 41310 80040710 26D60001 */  addiu      $s6, $s6, 0x1
    /* 41314 80040714 0297A021 */  addu       $s4, $s4, $s7
    /* 41318 80040718 02CD082A */  slt        $at, $s6, $t5
    /* 4131C 8004071C 1420FFBE */  bnez       $at, .L80040618
    /* 41320 80040720 02B7A821 */   addu      $s5, $s5, $s7
  .L80040724:
    /* 41324 80040724 8FBF003C */  lw         $ra, 0x3C($sp)
    /* 41328 80040728 8FB00018 */  lw         $s0, 0x18($sp)
    /* 4132C 8004072C 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 41330 80040730 8FB20020 */  lw         $s2, 0x20($sp)
    /* 41334 80040734 8FB30024 */  lw         $s3, 0x24($sp)
    /* 41338 80040738 8FB40028 */  lw         $s4, 0x28($sp)
    /* 4133C 8004073C 8FB5002C */  lw         $s5, 0x2C($sp)
    /* 41340 80040740 8FB60030 */  lw         $s6, 0x30($sp)
    /* 41344 80040744 8FB70034 */  lw         $s7, 0x34($sp)
    /* 41348 80040748 8FBE0038 */  lw         $fp, 0x38($sp)
    /* 4134C 8004074C 03E00008 */  jr         $ra
    /* 41350 80040750 27BD0070 */   addiu     $sp, $sp, 0x70
endlabel pictureWavyWipe

/* averages every pixel with one further left; half of screen effect 4 */
glabel pictureSmear
    /* 41354 80040754 00A71823 */  subu       $v1, $a1, $a3
    /* 41358 80040758 00601025 */  or         $v0, $v1, $zero
    /* 4135C 8004075C 18C00042 */  blez       $a2, .L80040868
    /* 41360 80040760 00004025 */   or        $t0, $zero, $zero
    /* 41364 80040764 00072840 */  sll        $a1, $a3, 1
    /* 41368 80040768 00852021 */  addu       $a0, $a0, $a1
  .L8004076C:
    /* 4136C 8004076C 1860003B */  blez       $v1, .L8004085C
    /* 41370 80040770 00003825 */   or        $a3, $zero, $zero
    /* 41374 80040774 306A0003 */  andi       $t2, $v1, 0x3
    /* 41378 80040778 1140000E */  beqz       $t2, .L800407B4
    /* 4137C 8004077C 01404825 */   or        $t1, $t2, $zero
  .L80040780:
    /* 41380 80040780 00857023 */  subu       $t6, $a0, $a1
    /* 41384 80040784 95CF0000 */  lhu        $t7, 0x0($t6)
    /* 41388 80040788 948B0000 */  lhu        $t3, 0x0($a0)
    /* 4138C 8004078C 24E70001 */  addiu      $a3, $a3, 0x1
    /* 41390 80040790 31F8F7BD */  andi       $t8, $t7, 0xF7BD
    /* 41394 80040794 316CF7BD */  andi       $t4, $t3, 0xF7BD
    /* 41398 80040798 000C6843 */  sra        $t5, $t4, 1
    /* 4139C 8004079C 0018C843 */  sra        $t9, $t8, 1
    /* 413A0 800407A0 032D7021 */  addu       $t6, $t9, $t5
    /* 413A4 800407A4 A48E0000 */  sh         $t6, 0x0($a0)
    /* 413A8 800407A8 1527FFF5 */  bne        $t1, $a3, .L80040780
    /* 413AC 800407AC 24840002 */   addiu     $a0, $a0, 0x2
    /* 413B0 800407B0 10E3002A */  beq        $a3, $v1, .L8004085C
  .L800407B4:
    /* 413B4 800407B4 00857823 */   subu      $t7, $a0, $a1
    /* 413B8 800407B8 95F80000 */  lhu        $t8, 0x0($t7)
    /* 413BC 800407BC 94990000 */  lhu        $t9, 0x0($a0)
    /* 413C0 800407C0 24840002 */  addiu      $a0, $a0, 0x2
    /* 413C4 800407C4 330BF7BD */  andi       $t3, $t8, 0xF7BD
    /* 413C8 800407C8 332DF7BD */  andi       $t5, $t9, 0xF7BD
    /* 413CC 800407CC 000D7043 */  sra        $t6, $t5, 1
    /* 413D0 800407D0 000B6043 */  sra        $t4, $t3, 1
    /* 413D4 800407D4 018E7821 */  addu       $t7, $t4, $t6
    /* 413D8 800407D8 0085C023 */  subu       $t8, $a0, $a1
    /* 413DC 800407DC A48FFFFE */  sh         $t7, -0x2($a0)
    /* 413E0 800407E0 970B0000 */  lhu        $t3, 0x0($t8)
    /* 413E4 800407E4 948C0000 */  lhu        $t4, 0x0($a0)
    /* 413E8 800407E8 24840002 */  addiu      $a0, $a0, 0x2
    /* 413EC 800407EC 3179F7BD */  andi       $t9, $t3, 0xF7BD
    /* 413F0 800407F0 318EF7BD */  andi       $t6, $t4, 0xF7BD
    /* 413F4 800407F4 000E7843 */  sra        $t7, $t6, 1
    /* 413F8 800407F8 00196843 */  sra        $t5, $t9, 1
    /* 413FC 800407FC 01AFC021 */  addu       $t8, $t5, $t7
    /* 41400 80040800 A498FFFE */  sh         $t8, -0x2($a0)
    /* 41404 80040804 00855823 */  subu       $t3, $a0, $a1
    /* 41408 80040808 95790000 */  lhu        $t9, 0x0($t3)
    /* 4140C 8004080C 948D0000 */  lhu        $t5, 0x0($a0)
    /* 41410 80040810 24840002 */  addiu      $a0, $a0, 0x2
    /* 41414 80040814 332CF7BD */  andi       $t4, $t9, 0xF7BD
    /* 41418 80040818 31AFF7BD */  andi       $t7, $t5, 0xF7BD
    /* 4141C 8004081C 000FC043 */  sra        $t8, $t7, 1
    /* 41420 80040820 000C7043 */  sra        $t6, $t4, 1
    /* 41424 80040824 01D85821 */  addu       $t3, $t6, $t8
    /* 41428 80040828 A48BFFFE */  sh         $t3, -0x2($a0)
    /* 4142C 8004082C 0085C823 */  subu       $t9, $a0, $a1
    /* 41430 80040830 972C0000 */  lhu        $t4, 0x0($t9)
    /* 41434 80040834 948E0000 */  lhu        $t6, 0x0($a0)
    /* 41438 80040838 24E70004 */  addiu      $a3, $a3, 0x4
    /* 4143C 8004083C 318DF7BD */  andi       $t5, $t4, 0xF7BD
    /* 41440 80040840 31D8F7BD */  andi       $t8, $t6, 0xF7BD
    /* 41444 80040844 00185843 */  sra        $t3, $t8, 1
    /* 41448 80040848 000D7843 */  sra        $t7, $t5, 1
    /* 4144C 8004084C 01EBC821 */  addu       $t9, $t7, $t3
    /* 41450 80040850 A4990000 */  sh         $t9, 0x0($a0)
    /* 41454 80040854 14E2FFD7 */  bne        $a3, $v0, .L800407B4
    /* 41458 80040858 24840002 */   addiu     $a0, $a0, 0x2
  .L8004085C:
    /* 4145C 8004085C 25080001 */  addiu      $t0, $t0, 0x1
    /* 41460 80040860 5506FFC2 */  bnel       $t0, $a2, .L8004076C
    /* 41464 80040864 00852021 */   addu      $a0, $a0, $a1
  .L80040868:
    /* 41468 80040868 03E00008 */  jr         $ra
    /* 4146C 8004086C 00000000 */   nop
endlabel pictureSmear

/* Copies a strip of columns from one picture to another. */
glabel pictureCopyColumns
    /* 41470 80040870 27BDFFF0 */  addiu      $sp, $sp, -0x10
    /* 41474 80040874 AFB1000C */  sw         $s1, 0xC($sp)
    /* 41478 80040878 AFB00008 */  sw         $s0, 0x8($sp)
    /* 4147C 8004087C 8FB00020 */  lw         $s0, 0x20($sp)
    /* 41480 80040880 00808825 */  or         $s1, $a0, $zero
    /* 41484 80040884 00D01023 */  subu       $v0, $a2, $s0
    /* 41488 80040888 00027040 */  sll        $t6, $v0, 1
    /* 4148C 8004088C 01C01025 */  or         $v0, $t6, $zero
    /* 41490 80040890 00AE2821 */  addu       $a1, $a1, $t6
    /* 41494 80040894 18E0001E */  blez       $a3, .L80040910
    /* 41498 80040898 00001825 */   or        $v1, $zero, $zero
  .L8004089C:
    /* 4149C 8004089C 1A000018 */  blez       $s0, .L80040900
    /* 414A0 800408A0 00002025 */   or        $a0, $zero, $zero
    /* 414A4 800408A4 32080003 */  andi       $t0, $s0, 0x3
    /* 414A8 800408A8 11000009 */  beqz       $t0, .L800408D0
    /* 414AC 800408AC 01003025 */   or        $a2, $t0, $zero
  .L800408B0:
    /* 414B0 800408B0 94AF0000 */  lhu        $t7, 0x0($a1)
    /* 414B4 800408B4 24840001 */  addiu      $a0, $a0, 0x1
    /* 414B8 800408B8 26310002 */  addiu      $s1, $s1, 0x2
    /* 414BC 800408BC 24A50002 */  addiu      $a1, $a1, 0x2
    /* 414C0 800408C0 14C4FFFB */  bne        $a2, $a0, .L800408B0
    /* 414C4 800408C4 A62FFFFE */   sh        $t7, -0x2($s1)
    /* 414C8 800408C8 5090000E */  beql       $a0, $s0, .L80040904
    /* 414CC 800408CC 24630001 */   addiu     $v1, $v1, 0x1
  .L800408D0:
    /* 414D0 800408D0 94B80000 */  lhu        $t8, 0x0($a1)
    /* 414D4 800408D4 24840004 */  addiu      $a0, $a0, 0x4
    /* 414D8 800408D8 26310008 */  addiu      $s1, $s1, 0x8
    /* 414DC 800408DC A638FFF8 */  sh         $t8, -0x8($s1)
    /* 414E0 800408E0 94B90002 */  lhu        $t9, 0x2($a1)
    /* 414E4 800408E4 24A50008 */  addiu      $a1, $a1, 0x8
    /* 414E8 800408E8 A639FFFA */  sh         $t9, -0x6($s1)
    /* 414EC 800408EC 94A9FFFC */  lhu        $t1, -0x4($a1)
    /* 414F0 800408F0 A629FFFC */  sh         $t1, -0x4($s1)
    /* 414F4 800408F4 94AAFFFE */  lhu        $t2, -0x2($a1)
    /* 414F8 800408F8 1490FFF5 */  bne        $a0, $s0, .L800408D0
    /* 414FC 800408FC A62AFFFE */   sh        $t2, -0x2($s1)
  .L80040900:
    /* 41500 80040900 24630001 */  addiu      $v1, $v1, 0x1
  .L80040904:
    /* 41504 80040904 00A22821 */  addu       $a1, $a1, $v0
    /* 41508 80040908 1467FFE4 */  bne        $v1, $a3, .L8004089C
    /* 4150C 8004090C 02228821 */   addu      $s1, $s1, $v0
  .L80040910:
    /* 41510 80040910 8FB00008 */  lw         $s0, 0x8($sp)
    /* 41514 80040914 8FB1000C */  lw         $s1, 0xC($sp)
    /* 41518 80040918 03E00008 */  jr         $ra
    /* 4151C 8004091C 27BD0010 */   addiu     $sp, $sp, 0x10
endlabel pictureCopyColumns

/* Clears the lowest bit of random pixels. */
glabel pictureClearRandomBits
    /* 41520 80040920 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 41524 80040924 AFB5002C */  sw         $s5, 0x2C($sp)
    /* 41528 80040928 AFB40028 */  sw         $s4, 0x28($sp)
    /* 4152C 8004092C AFB30024 */  sw         $s3, 0x24($sp)
    /* 41530 80040930 AFB1001C */  sw         $s1, 0x1C($sp)
    /* 41534 80040934 00A08825 */  or         $s1, $a1, $zero
    /* 41538 80040938 00E09825 */  or         $s3, $a3, $zero
    /* 4153C 8004093C 00C0A025 */  or         $s4, $a2, $zero
    /* 41540 80040940 0080A825 */  or         $s5, $a0, $zero
    /* 41544 80040944 AFBF0034 */  sw         $ra, 0x34($sp)
    /* 41548 80040948 AFB60030 */  sw         $s6, 0x30($sp)
    /* 4154C 8004094C AFB20020 */  sw         $s2, 0x20($sp)
    /* 41550 80040950 AFB00018 */  sw         $s0, 0x18($sp)
    /* 41554 80040954 1A600014 */  blez       $s3, .L800409A8
    /* 41558 80040958 00008025 */   or        $s0, $zero, $zero
    /* 4155C 8004095C 2416FFFE */  addiu      $s6, $zero, -0x2
  .L80040960:
    /* 41560 80040960 00002025 */  or         $a0, $zero, $zero
    /* 41564 80040964 0C005571 */  jal        mathRnd
    /* 41568 80040968 02202825 */   or        $a1, $s1, $zero
    /* 4156C 8004096C 00409025 */  or         $s2, $v0, $zero
    /* 41570 80040970 00002025 */  or         $a0, $zero, $zero
    /* 41574 80040974 0C005571 */  jal        mathRnd
    /* 41578 80040978 02802825 */   or        $a1, $s4, $zero
    /* 4157C 8004097C 00510019 */  multu      $v0, $s1
    /* 41580 80040980 0012C840 */  sll        $t9, $s2, 1
    /* 41584 80040984 26100001 */  addiu      $s0, $s0, 0x1
    /* 41588 80040988 00007012 */  mflo       $t6
    /* 4158C 8004098C 000E7840 */  sll        $t7, $t6, 1
    /* 41590 80040990 01F5C021 */  addu       $t8, $t7, $s5
    /* 41594 80040994 03191821 */  addu       $v1, $t8, $t9
    /* 41598 80040998 94680000 */  lhu        $t0, 0x0($v1)
    /* 4159C 8004099C 01164824 */  and        $t1, $t0, $s6
    /* 415A0 800409A0 1613FFEF */  bne        $s0, $s3, .L80040960
    /* 415A4 800409A4 A4690000 */   sh        $t1, 0x0($v1)
  .L800409A8:
    /* 415A8 800409A8 8FBF0034 */  lw         $ra, 0x34($sp)
    /* 415AC 800409AC 8FB00018 */  lw         $s0, 0x18($sp)
    /* 415B0 800409B0 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 415B4 800409B4 8FB20020 */  lw         $s2, 0x20($sp)
    /* 415B8 800409B8 8FB30024 */  lw         $s3, 0x24($sp)
    /* 415BC 800409BC 8FB40028 */  lw         $s4, 0x28($sp)
    /* 415C0 800409C0 8FB5002C */  lw         $s5, 0x2C($sp)
    /* 415C4 800409C4 8FB60030 */  lw         $s6, 0x30($sp)
    /* 415C8 800409C8 03E00008 */  jr         $ra
    /* 415CC 800409CC 27BD0038 */   addiu     $sp, $sp, 0x38
endlabel pictureClearRandomBits

/* clears the lowest bit of the middle pixel; start of screen effect 7 */
glabel pictureMarkCentre
    /* 415D0 800409D0 0006C843 */  sra        $t9, $a2, 1
    /* 415D4 800409D4 03250019 */  multu      $t9, $a1
    /* 415D8 800409D8 00057043 */  sra        $t6, $a1, 1
    /* 415DC 800409DC 000E7840 */  sll        $t7, $t6, 1
    /* 415E0 800409E0 008FC021 */  addu       $t8, $a0, $t7
    /* 415E4 800409E4 00004012 */  mflo       $t0
    /* 415E8 800409E8 00084840 */  sll        $t1, $t0, 1
    /* 415EC 800409EC 03091021 */  addu       $v0, $t8, $t1
    /* 415F0 800409F0 944A0000 */  lhu        $t2, 0x0($v0)
    /* 415F4 800409F4 314BFFFE */  andi       $t3, $t2, 0xFFFE
    /* 415F8 800409F8 A44B0000 */  sh         $t3, 0x0($v0)
    /* 415FC 800409FC 03E00008 */  jr         $ra
    /* 41600 80040A00 00000000 */   nop
endlabel pictureMarkCentre

/* clears the lowest bit of random pixels at the left edge; start of screen effect 8 */
glabel pictureMarkRandomLeft
    /* 41604 80040A04 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 41608 80040A08 AFB40024 */  sw         $s4, 0x24($sp)
    /* 4160C 80040A0C AFB30020 */  sw         $s3, 0x20($sp)
    /* 41610 80040A10 AFB2001C */  sw         $s2, 0x1C($sp)
    /* 41614 80040A14 AFB10018 */  sw         $s1, 0x18($sp)
    /* 41618 80040A18 00E08825 */  or         $s1, $a3, $zero
    /* 4161C 80040A1C 00C09025 */  or         $s2, $a2, $zero
    /* 41620 80040A20 00A09825 */  or         $s3, $a1, $zero
    /* 41624 80040A24 0080A025 */  or         $s4, $a0, $zero
    /* 41628 80040A28 AFBF002C */  sw         $ra, 0x2C($sp)
    /* 4162C 80040A2C AFB50028 */  sw         $s5, 0x28($sp)
    /* 41630 80040A30 AFB00014 */  sw         $s0, 0x14($sp)
    /* 41634 80040A34 1A20000E */  blez       $s1, .L80040A70
    /* 41638 80040A38 00008025 */   or        $s0, $zero, $zero
    /* 4163C 80040A3C 2415FFFE */  addiu      $s5, $zero, -0x2
  .L80040A40:
    /* 41640 80040A40 00002025 */  or         $a0, $zero, $zero
    /* 41644 80040A44 0C005571 */  jal        mathRnd
    /* 41648 80040A48 02402825 */   or        $a1, $s2, $zero
    /* 4164C 80040A4C 00530019 */  multu      $v0, $s3
    /* 41650 80040A50 26100001 */  addiu      $s0, $s0, 0x1
    /* 41654 80040A54 00007012 */  mflo       $t6
    /* 41658 80040A58 000E7840 */  sll        $t7, $t6, 1
    /* 4165C 80040A5C 01F41821 */  addu       $v1, $t7, $s4
    /* 41660 80040A60 94780000 */  lhu        $t8, 0x0($v1)
    /* 41664 80040A64 0315C824 */  and        $t9, $t8, $s5
    /* 41668 80040A68 1611FFF5 */  bne        $s0, $s1, .L80040A40
    /* 4166C 80040A6C A4790000 */   sh        $t9, 0x0($v1)
  .L80040A70:
    /* 41670 80040A70 8FBF002C */  lw         $ra, 0x2C($sp)
    /* 41674 80040A74 8FB00014 */  lw         $s0, 0x14($sp)
    /* 41678 80040A78 8FB10018 */  lw         $s1, 0x18($sp)
    /* 4167C 80040A7C 8FB2001C */  lw         $s2, 0x1C($sp)
    /* 41680 80040A80 8FB30020 */  lw         $s3, 0x20($sp)
    /* 41684 80040A84 8FB40024 */  lw         $s4, 0x24($sp)
    /* 41688 80040A88 8FB50028 */  lw         $s5, 0x28($sp)
    /* 4168C 80040A8C 03E00008 */  jr         $ra
    /* 41690 80040A90 27BD0030 */   addiu     $sp, $sp, 0x30
endlabel pictureMarkRandomLeft

/* same as pictureMarkRandomLeft, one line lower; no caller */
glabel pictureMarkRandomLeftNext
    /* 41694 80040A94 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 41698 80040A98 AFB5002C */  sw         $s5, 0x2C($sp)
    /* 4169C 80040A9C AFB40028 */  sw         $s4, 0x28($sp)
    /* 416A0 80040AA0 AFB20020 */  sw         $s2, 0x20($sp)
    /* 416A4 80040AA4 AFB1001C */  sw         $s1, 0x1C($sp)
    /* 416A8 80040AA8 00E08825 */  or         $s1, $a3, $zero
    /* 416AC 80040AAC 00A09025 */  or         $s2, $a1, $zero
    /* 416B0 80040AB0 00C0A025 */  or         $s4, $a2, $zero
    /* 416B4 80040AB4 0080A825 */  or         $s5, $a0, $zero
    /* 416B8 80040AB8 AFBF0034 */  sw         $ra, 0x34($sp)
    /* 416BC 80040ABC AFB60030 */  sw         $s6, 0x30($sp)
    /* 416C0 80040AC0 AFB30024 */  sw         $s3, 0x24($sp)
    /* 416C4 80040AC4 AFB00018 */  sw         $s0, 0x18($sp)
    /* 416C8 80040AC8 1A200010 */  blez       $s1, .L80040B0C
    /* 416CC 80040ACC 00008025 */   or        $s0, $zero, $zero
    /* 416D0 80040AD0 00129840 */  sll        $s3, $s2, 1
    /* 416D4 80040AD4 2416FFFE */  addiu      $s6, $zero, -0x2
  .L80040AD8:
    /* 416D8 80040AD8 00002025 */  or         $a0, $zero, $zero
    /* 416DC 80040ADC 0C005571 */  jal        mathRnd
    /* 416E0 80040AE0 02802825 */   or        $a1, $s4, $zero
    /* 416E4 80040AE4 00520019 */  multu      $v0, $s2
    /* 416E8 80040AE8 26100001 */  addiu      $s0, $s0, 0x1
    /* 416EC 80040AEC 00007012 */  mflo       $t6
    /* 416F0 80040AF0 000E7840 */  sll        $t7, $t6, 1
    /* 416F4 80040AF4 01F5C021 */  addu       $t8, $t7, $s5
    /* 416F8 80040AF8 03131821 */  addu       $v1, $t8, $s3
    /* 416FC 80040AFC 94790000 */  lhu        $t9, 0x0($v1)
    /* 41700 80040B00 03364024 */  and        $t0, $t9, $s6
    /* 41704 80040B04 1611FFF4 */  bne        $s0, $s1, .L80040AD8
    /* 41708 80040B08 A4680000 */   sh        $t0, 0x0($v1)
  .L80040B0C:
    /* 4170C 80040B0C 8FBF0034 */  lw         $ra, 0x34($sp)
    /* 41710 80040B10 8FB00018 */  lw         $s0, 0x18($sp)
    /* 41714 80040B14 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 41718 80040B18 8FB20020 */  lw         $s2, 0x20($sp)
    /* 4171C 80040B1C 8FB30024 */  lw         $s3, 0x24($sp)
    /* 41720 80040B20 8FB40028 */  lw         $s4, 0x28($sp)
    /* 41724 80040B24 8FB5002C */  lw         $s5, 0x2C($sp)
    /* 41728 80040B28 8FB60030 */  lw         $s6, 0x30($sp)
    /* 4172C 80040B2C 03E00008 */  jr         $ra
    /* 41730 80040B30 27BD0038 */   addiu     $sp, $sp, 0x38
endlabel pictureMarkRandomLeftNext

/* clears the lowest bit of four corner pixels; start of screen effect 9 */
glabel pictureMarkCorners
    /* 41734 80040B34 2409FFFE */  addiu      $t1, $zero, -0x2
    /* 41738 80040B38 00C50019 */  multu      $a2, $a1
    /* 4173C 80040B3C 00057040 */  sll        $t6, $a1, 1
    /* 41740 80040B40 008E1021 */  addu       $v0, $a0, $t6
    /* 41744 80040B44 944F0000 */  lhu        $t7, 0x0($v0)
    /* 41748 80040B48 01E9C024 */  and        $t8, $t7, $t1
    /* 4174C 80040B4C A4580000 */  sh         $t8, 0x0($v0)
    /* 41750 80040B50 94990000 */  lhu        $t9, 0x0($a0)
    /* 41754 80040B54 00001812 */  mflo       $v1
    /* 41758 80040B58 00035840 */  sll        $t3, $v1, 1
    /* 4175C 80040B5C 03295024 */  and        $t2, $t9, $t1
    /* 41760 80040B60 A48A0000 */  sh         $t2, 0x0($a0)
    /* 41764 80040B64 004B3821 */  addu       $a3, $v0, $t3
    /* 41768 80040B68 94EC0000 */  lhu        $t4, 0x0($a3)
    /* 4176C 80040B6C 008B4021 */  addu       $t0, $a0, $t3
    /* 41770 80040B70 01896824 */  and        $t5, $t4, $t1
    /* 41774 80040B74 A4ED0000 */  sh         $t5, 0x0($a3)
    /* 41778 80040B78 950E0000 */  lhu        $t6, 0x0($t0)
    /* 4177C 80040B7C 01C97824 */  and        $t7, $t6, $t1
    /* 41780 80040B80 A50F0000 */  sh         $t7, 0x0($t0)
    /* 41784 80040B84 03E00008 */  jr         $ra
    /* 41788 80040B88 00000000 */   nop
endlabel pictureMarkCorners

/* Copies the pixels whose lowest bit is clear in a third picture. */
glabel pictureCopyUnmarked
    /* 4178C 80040B8C 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 41790 80040B90 AFB00004 */  sw         $s0, 0x4($sp)
    /* 41794 80040B94 00808025 */  or         $s0, $a0, $zero
    /* 41798 80040B98 18E0004A */  blez       $a3, .L80040CC4
    /* 4179C 80040B9C 00001025 */   or        $v0, $zero, $zero
    /* 417A0 80040BA0 240AFFFE */  addiu      $t2, $zero, -0x2
    /* 417A4 80040BA4 8FA40018 */  lw         $a0, 0x18($sp)
  .L80040BA8:
    /* 417A8 80040BA8 18800043 */  blez       $a0, .L80040CB8
    /* 417AC 80040BAC 00001825 */   or        $v1, $zero, $zero
    /* 417B0 80040BB0 30890003 */  andi       $t1, $a0, 0x3
    /* 417B4 80040BB4 11200011 */  beqz       $t1, .L80040BFC
    /* 417B8 80040BB8 01204025 */   or        $t0, $t1, $zero
  .L80040BBC:
    /* 417BC 80040BBC 94CE0000 */  lhu        $t6, 0x0($a2)
    /* 417C0 80040BC0 24630001 */  addiu      $v1, $v1, 0x1
    /* 417C4 80040BC4 24C60002 */  addiu      $a2, $a2, 0x2
    /* 417C8 80040BC8 01C07827 */  not        $t7, $t6
    /* 417CC 80040BCC 31F80001 */  andi       $t8, $t7, 0x1
    /* 417D0 80040BD0 53000006 */  beql       $t8, $zero, .L80040BEC
    /* 417D4 80040BD4 26100002 */   addiu     $s0, $s0, 0x2
    /* 417D8 80040BD8 94AB0000 */  lhu        $t3, 0x0($a1)
    /* 417DC 80040BDC A60B0000 */  sh         $t3, 0x0($s0)
    /* 417E0 80040BE0 016A6024 */  and        $t4, $t3, $t2
    /* 417E4 80040BE4 A60C0000 */  sh         $t4, 0x0($s0)
    /* 417E8 80040BE8 26100002 */  addiu      $s0, $s0, 0x2
  .L80040BEC:
    /* 417EC 80040BEC 1503FFF3 */  bne        $t0, $v1, .L80040BBC
    /* 417F0 80040BF0 24A50002 */   addiu     $a1, $a1, 0x2
    /* 417F4 80040BF4 50640031 */  beql       $v1, $a0, .L80040CBC
    /* 417F8 80040BF8 24420001 */   addiu     $v0, $v0, 0x1
  .L80040BFC:
    /* 417FC 80040BFC 94CD0000 */  lhu        $t5, 0x0($a2)
    /* 41800 80040C00 24630004 */  addiu      $v1, $v1, 0x4
    /* 41804 80040C04 01A07027 */  not        $t6, $t5
    /* 41808 80040C08 31CF0001 */  andi       $t7, $t6, 0x1
    /* 4180C 80040C0C 51E00006 */  beql       $t7, $zero, .L80040C28
    /* 41810 80040C10 94CC0002 */   lhu       $t4, 0x2($a2)
    /* 41814 80040C14 94B90000 */  lhu        $t9, 0x0($a1)
    /* 41818 80040C18 A6190000 */  sh         $t9, 0x0($s0)
    /* 4181C 80040C1C 032A5824 */  and        $t3, $t9, $t2
    /* 41820 80040C20 A60B0000 */  sh         $t3, 0x0($s0)
    /* 41824 80040C24 94CC0002 */  lhu        $t4, 0x2($a2)
  .L80040C28:
    /* 41828 80040C28 26100002 */  addiu      $s0, $s0, 0x2
    /* 4182C 80040C2C 24A50002 */  addiu      $a1, $a1, 0x2
    /* 41830 80040C30 01806827 */  not        $t5, $t4
    /* 41834 80040C34 31AE0001 */  andi       $t6, $t5, 0x1
    /* 41838 80040C38 11C00005 */  beqz       $t6, .L80040C50
    /* 4183C 80040C3C 24C60002 */   addiu     $a2, $a2, 0x2
    /* 41840 80040C40 94B80000 */  lhu        $t8, 0x0($a1)
    /* 41844 80040C44 A6180000 */  sh         $t8, 0x0($s0)
    /* 41848 80040C48 030AC824 */  and        $t9, $t8, $t2
    /* 4184C 80040C4C A6190000 */  sh         $t9, 0x0($s0)
  .L80040C50:
    /* 41850 80040C50 94CB0002 */  lhu        $t3, 0x2($a2)
    /* 41854 80040C54 26100002 */  addiu      $s0, $s0, 0x2
    /* 41858 80040C58 24A50002 */  addiu      $a1, $a1, 0x2
    /* 4185C 80040C5C 01606027 */  not        $t4, $t3
    /* 41860 80040C60 318D0001 */  andi       $t5, $t4, 0x1
    /* 41864 80040C64 11A00005 */  beqz       $t5, .L80040C7C
    /* 41868 80040C68 24C60002 */   addiu     $a2, $a2, 0x2
    /* 4186C 80040C6C 94AF0000 */  lhu        $t7, 0x0($a1)
    /* 41870 80040C70 A60F0000 */  sh         $t7, 0x0($s0)
    /* 41874 80040C74 01EAC024 */  and        $t8, $t7, $t2
    /* 41878 80040C78 A6180000 */  sh         $t8, 0x0($s0)
  .L80040C7C:
    /* 4187C 80040C7C 94D90002 */  lhu        $t9, 0x2($a2)
    /* 41880 80040C80 26100002 */  addiu      $s0, $s0, 0x2
    /* 41884 80040C84 24A50002 */  addiu      $a1, $a1, 0x2
    /* 41888 80040C88 03205827 */  not        $t3, $t9
    /* 4188C 80040C8C 316C0001 */  andi       $t4, $t3, 0x1
    /* 41890 80040C90 11800005 */  beqz       $t4, .L80040CA8
    /* 41894 80040C94 24C60002 */   addiu     $a2, $a2, 0x2
    /* 41898 80040C98 94AE0000 */  lhu        $t6, 0x0($a1)
    /* 4189C 80040C9C A60E0000 */  sh         $t6, 0x0($s0)
    /* 418A0 80040CA0 01CA7824 */  and        $t7, $t6, $t2
    /* 418A4 80040CA4 A60F0000 */  sh         $t7, 0x0($s0)
  .L80040CA8:
    /* 418A8 80040CA8 26100002 */  addiu      $s0, $s0, 0x2
    /* 418AC 80040CAC 24A50002 */  addiu      $a1, $a1, 0x2
    /* 418B0 80040CB0 1464FFD2 */  bne        $v1, $a0, .L80040BFC
    /* 418B4 80040CB4 24C60002 */   addiu     $a2, $a2, 0x2
  .L80040CB8:
    /* 418B8 80040CB8 24420001 */  addiu      $v0, $v0, 0x1
  .L80040CBC:
    /* 418BC 80040CBC 1447FFBA */  bne        $v0, $a3, .L80040BA8
    /* 418C0 80040CC0 00000000 */   nop
  .L80040CC4:
    /* 418C4 80040CC4 8FB00004 */  lw         $s0, 0x4($sp)
    /* 418C8 80040CC8 03E00008 */  jr         $ra
    /* 418CC 80040CCC 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel pictureCopyUnmarked

/* Lets cleared pixels spread to those beside them. */
glabel pictureSpreadBits
    /* 418D0 80040CD0 27BDF590 */  addiu      $sp, $sp, -0xA70
    /* 418D4 80040CD4 AFB40028 */  sw         $s4, 0x28($sp)
    /* 418D8 80040CD8 AFB1001C */  sw         $s1, 0x1C($sp)
    /* 418DC 80040CDC AFB00018 */  sw         $s0, 0x18($sp)
    /* 418E0 80040CE0 00808025 */  or         $s0, $a0, $zero
    /* 418E4 80040CE4 00A08825 */  or         $s1, $a1, $zero
    /* 418E8 80040CE8 00E0A025 */  or         $s4, $a3, $zero
    /* 418EC 80040CEC AFBF003C */  sw         $ra, 0x3C($sp)
    /* 418F0 80040CF0 AFBE0038 */  sw         $fp, 0x38($sp)
    /* 418F4 80040CF4 AFB70034 */  sw         $s7, 0x34($sp)
    /* 418F8 80040CF8 AFB60030 */  sw         $s6, 0x30($sp)
    /* 418FC 80040CFC AFB5002C */  sw         $s5, 0x2C($sp)
    /* 41900 80040D00 AFB30024 */  sw         $s3, 0x24($sp)
    /* 41904 80040D04 AFB20020 */  sw         $s2, 0x20($sp)
    /* 41908 80040D08 AFA60A78 */  sw         $a2, 0xA78($sp)
    /* 4190C 80040D0C 0000F025 */  or         $fp, $zero, $zero
    /* 41910 80040D10 00002025 */  or         $a0, $zero, $zero
    /* 41914 80040D14 0C005571 */  jal        mathRnd
    /* 41918 80040D18 24050003 */   addiu     $a1, $zero, 0x3
    /* 4191C 80040D1C 2457FFFF */  addiu      $s7, $v0, -0x1
    /* 41920 80040D20 16E00002 */  bnez       $s7, .L80040D2C
    /* 41924 80040D24 00002025 */   or        $a0, $zero, $zero
    /* 41928 80040D28 24170001 */  addiu      $s7, $zero, 0x1
  .L80040D2C:
    /* 4192C 80040D2C 0C005571 */  jal        mathRnd
    /* 41930 80040D30 24050003 */   addiu     $a1, $zero, 0x3
    /* 41934 80040D34 244EFFFF */  addiu      $t6, $v0, -0x1
    /* 41938 80040D38 01D40019 */  multu      $t6, $s4
    /* 4193C 80040D3C 8FAF0A78 */  lw         $t7, 0xA78($sp)
    /* 41940 80040D40 0000B025 */  or         $s6, $zero, $zero
    /* 41944 80040D44 2413F7BD */  addiu      $s3, $zero, -0x843
    /* 41948 80040D48 2412FFFE */  addiu      $s2, $zero, -0x2
    /* 4194C 80040D4C 0000A812 */  mflo       $s5
    /* 41950 80040D50 59E00055 */  blezl      $t7, .L80040EA8
    /* 41954 80040D54 3BCD0001 */   xori      $t5, $fp, 0x1
  .L80040D58:
    /* 41958 80040D58 1A800035 */  blez       $s4, .L80040E30
    /* 4195C 80040D5C 00002825 */   or        $a1, $zero, $zero
    /* 41960 80040D60 001EC080 */  sll        $t8, $fp, 2
    /* 41964 80040D64 031EC021 */  addu       $t8, $t8, $fp
    /* 41968 80040D68 0018C200 */  sll        $t8, $t8, 8
    /* 4196C 80040D6C 27B9005C */  addiu      $t9, $sp, 0x5C
    /* 41970 80040D70 03191021 */  addu       $v0, $t8, $t9
    /* 41974 80040D74 00153840 */  sll        $a3, $s5, 1
    /* 41978 80040D78 00173040 */  sll        $a2, $s7, 1
    /* 4197C 80040D7C 00154040 */  sll        $t0, $s5, 1
  .L80040D80:
    /* 41980 80040D80 02074823 */  subu       $t1, $s0, $a3
    /* 41984 80040D84 01265021 */  addu       $t2, $t1, $a2
    /* 41988 80040D88 954B0000 */  lhu        $t3, 0x0($t2)
    /* 4198C 80040D8C 02067021 */  addu       $t6, $s0, $a2
    /* 41990 80040D90 95CF0000 */  lhu        $t7, 0x0($t6)
    /* 41994 80040D94 02085021 */  addu       $t2, $s0, $t0
    /* 41998 80040D98 01606027 */  not        $t4, $t3
    /* 4199C 80040D9C 954B0000 */  lhu        $t3, 0x0($t2)
    /* 419A0 80040DA0 318D0001 */  andi       $t5, $t4, 0x1
    /* 419A4 80040DA4 01E0C027 */  not        $t8, $t7
    /* 419A8 80040DA8 33190001 */  andi       $t9, $t8, 0x1
    /* 419AC 80040DAC 01606027 */  not        $t4, $t3
    /* 419B0 80040DB0 318E0001 */  andi       $t6, $t4, 0x1
    /* 419B4 80040DB4 01B94821 */  addu       $t1, $t5, $t9
    /* 419B8 80040DB8 012E7821 */  addu       $t7, $t1, $t6
    /* 419BC 80040DBC 11E00016 */  beqz       $t7, .L80040E18
    /* 419C0 80040DC0 24A50001 */   addiu     $a1, $a1, 0x1
    /* 419C4 80040DC4 96230000 */  lhu        $v1, 0x0($s1)
    /* 419C8 80040DC8 0060C027 */  not        $t8, $v1
    /* 419CC 80040DCC 330D0001 */  andi       $t5, $t8, 0x1
    /* 419D0 80040DD0 11A00003 */  beqz       $t5, .L80040DE0
    /* 419D4 80040DD4 00602025 */   or        $a0, $v1, $zero
    /* 419D8 80040DD8 1000000B */  b          .L80040E08
    /* 419DC 80040DDC A4430000 */   sh        $v1, 0x0($v0)
  .L80040DE0:
    /* 419E0 80040DE0 960B0000 */  lhu        $t3, 0x0($s0)
    /* 419E4 80040DE4 0093C824 */  and        $t9, $a0, $s3
    /* 419E8 80040DE8 00195043 */  sra        $t2, $t9, 1
    /* 419EC 80040DEC 01736024 */  and        $t4, $t3, $s3
    /* 419F0 80040DF0 000C4843 */  sra        $t1, $t4, 1
    /* 419F4 80040DF4 01497021 */  addu       $t6, $t2, $t1
    /* 419F8 80040DF8 A44E0000 */  sh         $t6, 0x0($v0)
    /* 419FC 80040DFC 962F0000 */  lhu        $t7, 0x0($s1)
    /* 41A00 80040E00 01F2C024 */  and        $t8, $t7, $s2
    /* 41A04 80040E04 A6380000 */  sh         $t8, 0x0($s1)
  .L80040E08:
    /* 41A08 80040E08 944D0000 */  lhu        $t5, 0x0($v0)
    /* 41A0C 80040E0C 01B2C824 */  and        $t9, $t5, $s2
    /* 41A10 80040E10 10000003 */  b          .L80040E20
    /* 41A14 80040E14 A4590000 */   sh        $t9, 0x0($v0)
  .L80040E18:
    /* 41A18 80040E18 960B0000 */  lhu        $t3, 0x0($s0)
    /* 41A1C 80040E1C A44B0000 */  sh         $t3, 0x0($v0)
  .L80040E20:
    /* 41A20 80040E20 24420002 */  addiu      $v0, $v0, 0x2
    /* 41A24 80040E24 26100002 */  addiu      $s0, $s0, 0x2
    /* 41A28 80040E28 14B4FFD5 */  bne        $a1, $s4, .L80040D80
    /* 41A2C 80040E2C 26310002 */   addiu     $s1, $s1, 0x2
  .L80040E30:
    /* 41A30 80040E30 00002025 */  or         $a0, $zero, $zero
    /* 41A34 80040E34 0C005571 */  jal        mathRnd
    /* 41A38 80040E38 24050003 */   addiu     $a1, $zero, 0x3
    /* 41A3C 80040E3C 2457FFFF */  addiu      $s7, $v0, -0x1
    /* 41A40 80040E40 16E00002 */  bnez       $s7, .L80040E4C
    /* 41A44 80040E44 00002025 */   or        $a0, $zero, $zero
    /* 41A48 80040E48 24170001 */  addiu      $s7, $zero, 0x1
  .L80040E4C:
    /* 41A4C 80040E4C 0C005571 */  jal        mathRnd
    /* 41A50 80040E50 24050003 */   addiu     $a1, $zero, 0x3
    /* 41A54 80040E54 244CFFFF */  addiu      $t4, $v0, -0x1
    /* 41A58 80040E58 01940019 */  multu      $t4, $s4
    /* 41A5C 80040E5C 3BCA0001 */  xori       $t2, $fp, 0x1
    /* 41A60 80040E60 000A4880 */  sll        $t1, $t2, 2
    /* 41A64 80040E64 012A4821 */  addu       $t1, $t1, $t2
    /* 41A68 80040E68 00094A00 */  sll        $t1, $t1, 8
    /* 41A6C 80040E6C 27AE005C */  addiu      $t6, $sp, 0x5C
    /* 41A70 80040E70 00143040 */  sll        $a2, $s4, 1
    /* 41A74 80040E74 0140F025 */  or         $fp, $t2, $zero
    /* 41A78 80040E78 00067840 */  sll        $t7, $a2, 1
    /* 41A7C 80040E7C 012E2021 */  addu       $a0, $t1, $t6
    /* 41A80 80040E80 0000A812 */  mflo       $s5
    /* 41A84 80040E84 52C00004 */  beql       $s6, $zero, .L80040E98
    /* 41A88 80040E88 8FB80A78 */   lw        $t8, 0xA78($sp)
    /* 41A8C 80040E8C 0C01F140 */  jal        bcopy
    /* 41A90 80040E90 020F2823 */   subu      $a1, $s0, $t7
    /* 41A94 80040E94 8FB80A78 */  lw         $t8, 0xA78($sp)
  .L80040E98:
    /* 41A98 80040E98 26D60001 */  addiu      $s6, $s6, 0x1
    /* 41A9C 80040E9C 16D8FFAE */  bne        $s6, $t8, .L80040D58
    /* 41AA0 80040EA0 00000000 */   nop
    /* 41AA4 80040EA4 3BCD0001 */  xori       $t5, $fp, 0x1
  .L80040EA8:
    /* 41AA8 80040EA8 000DC880 */  sll        $t9, $t5, 2
    /* 41AAC 80040EAC 032DC821 */  addu       $t9, $t9, $t5
    /* 41AB0 80040EB0 0019CA00 */  sll        $t9, $t9, 8
    /* 41AB4 80040EB4 27AB005C */  addiu      $t3, $sp, 0x5C
    /* 41AB8 80040EB8 00143040 */  sll        $a2, $s4, 1
    /* 41ABC 80040EBC 01A0F025 */  or         $fp, $t5, $zero
    /* 41AC0 80040EC0 02062823 */  subu       $a1, $s0, $a2
    /* 41AC4 80040EC4 0C01F140 */  jal        bcopy
    /* 41AC8 80040EC8 032B2021 */   addu      $a0, $t9, $t3
    /* 41ACC 80040ECC 8FBF003C */  lw         $ra, 0x3C($sp)
    /* 41AD0 80040ED0 8FB00018 */  lw         $s0, 0x18($sp)
    /* 41AD4 80040ED4 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 41AD8 80040ED8 8FB20020 */  lw         $s2, 0x20($sp)
    /* 41ADC 80040EDC 8FB30024 */  lw         $s3, 0x24($sp)
    /* 41AE0 80040EE0 8FB40028 */  lw         $s4, 0x28($sp)
    /* 41AE4 80040EE4 8FB5002C */  lw         $s5, 0x2C($sp)
    /* 41AE8 80040EE8 8FB60030 */  lw         $s6, 0x30($sp)
    /* 41AEC 80040EEC 8FB70034 */  lw         $s7, 0x34($sp)
    /* 41AF0 80040EF0 8FBE0038 */  lw         $fp, 0x38($sp)
    /* 41AF4 80040EF4 03E00008 */  jr         $ra
    /* 41AF8 80040EF8 27BD0A70 */   addiu     $sp, $sp, 0xA70
endlabel pictureSpreadBits

/* Sets the lowest bit of all pixels of two pictures. */
glabel pictureSetBits
    /* 41AFC 80040EFC 00C70019 */  multu      $a2, $a3
    /* 41B00 80040F00 00001025 */  or         $v0, $zero, $zero
    /* 41B04 80040F04 00001812 */  mflo       $v1
    /* 41B08 80040F08 30670003 */  andi       $a3, $v1, 0x3
    /* 41B0C 80040F0C 1860002B */  blez       $v1, .L80040FBC
    /* 41B10 80040F10 00000000 */   nop
    /* 41B14 80040F14 10E0000D */  beqz       $a3, .L80040F4C
    /* 41B18 80040F18 00E03025 */   or        $a2, $a3, $zero
  .L80040F1C:
    /* 41B1C 80040F1C 948E0000 */  lhu        $t6, 0x0($a0)
    /* 41B20 80040F20 24420001 */  addiu      $v0, $v0, 0x1
    /* 41B24 80040F24 24840002 */  addiu      $a0, $a0, 0x2
    /* 41B28 80040F28 35CF0001 */  ori        $t7, $t6, 0x1
    /* 41B2C 80040F2C A48FFFFE */  sh         $t7, -0x2($a0)
    /* 41B30 80040F30 94B80000 */  lhu        $t8, 0x0($a1)
    /* 41B34 80040F34 24A50002 */  addiu      $a1, $a1, 0x2
    /* 41B38 80040F38 37190001 */  ori        $t9, $t8, 0x1
    /* 41B3C 80040F3C 14C2FFF7 */  bne        $a2, $v0, .L80040F1C
    /* 41B40 80040F40 A4B9FFFE */   sh        $t9, -0x2($a1)
    /* 41B44 80040F44 1043001D */  beq        $v0, $v1, .L80040FBC
    /* 41B48 80040F48 00000000 */   nop
  .L80040F4C:
    /* 41B4C 80040F4C 94880000 */  lhu        $t0, 0x0($a0)
    /* 41B50 80040F50 24420004 */  addiu      $v0, $v0, 0x4
    /* 41B54 80040F54 24840008 */  addiu      $a0, $a0, 0x8
    /* 41B58 80040F58 35090001 */  ori        $t1, $t0, 0x1
    /* 41B5C 80040F5C A489FFF8 */  sh         $t1, -0x8($a0)
    /* 41B60 80040F60 94AA0000 */  lhu        $t2, 0x0($a1)
    /* 41B64 80040F64 24A50008 */  addiu      $a1, $a1, 0x8
    /* 41B68 80040F68 354B0001 */  ori        $t3, $t2, 0x1
    /* 41B6C 80040F6C A4ABFFF8 */  sh         $t3, -0x8($a1)
    /* 41B70 80040F70 948CFFFA */  lhu        $t4, -0x6($a0)
    /* 41B74 80040F74 358D0001 */  ori        $t5, $t4, 0x1
    /* 41B78 80040F78 A48DFFFA */  sh         $t5, -0x6($a0)
    /* 41B7C 80040F7C 94AEFFFA */  lhu        $t6, -0x6($a1)
    /* 41B80 80040F80 35CF0001 */  ori        $t7, $t6, 0x1
    /* 41B84 80040F84 A4AFFFFA */  sh         $t7, -0x6($a1)
    /* 41B88 80040F88 9498FFFC */  lhu        $t8, -0x4($a0)
    /* 41B8C 80040F8C 37190001 */  ori        $t9, $t8, 0x1
    /* 41B90 80040F90 A499FFFC */  sh         $t9, -0x4($a0)
    /* 41B94 80040F94 94A8FFFC */  lhu        $t0, -0x4($a1)
    /* 41B98 80040F98 35090001 */  ori        $t1, $t0, 0x1
    /* 41B9C 80040F9C A4A9FFFC */  sh         $t1, -0x4($a1)
    /* 41BA0 80040FA0 948AFFFE */  lhu        $t2, -0x2($a0)
    /* 41BA4 80040FA4 354B0001 */  ori        $t3, $t2, 0x1
    /* 41BA8 80040FA8 A48BFFFE */  sh         $t3, -0x2($a0)
    /* 41BAC 80040FAC 94ACFFFE */  lhu        $t4, -0x2($a1)
    /* 41BB0 80040FB0 358D0001 */  ori        $t5, $t4, 0x1
    /* 41BB4 80040FB4 1443FFE5 */  bne        $v0, $v1, .L80040F4C
    /* 41BB8 80040FB8 A4ADFFFE */   sh        $t5, -0x2($a1)
  .L80040FBC:
    /* 41BBC 80040FBC 03E00008 */  jr         $ra
    /* 41BC0 80040FC0 00000000 */   nop
endlabel pictureSetBits
    /* 41BC4 80040FC4 00000000 */  nop
    /* 41BC8 80040FC8 00000000 */  nop
    /* 41BCC 80040FCC 00000000 */  nop
