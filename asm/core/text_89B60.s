.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* libultra: sends the start of an answer. */
glabel __rmonSendHeaderData
    /* 89B60 80088F60 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 89B64 80088F64 AFA40030 */  sw         $a0, 0x30($sp)
    /* 89B68 80088F68 8FAE0030 */  lw         $t6, 0x30($sp)
    /* 89B6C 80088F6C AFBF001C */  sw         $ra, 0x1C($sp)
    /* 89B70 80088F70 AFA50034 */  sw         $a1, 0x34($sp)
    /* 89B74 80088F74 AFA60038 */  sw         $a2, 0x38($sp)
    /* 89B78 80088F78 AFB00018 */  sw         $s0, 0x18($sp)
    /* 89B7C 80088F7C 240F0002 */  addiu      $t7, $zero, 0x2
    /* 89B80 80088F80 AFAE0028 */  sw         $t6, 0x28($sp)
    /* 89B84 80088F84 A1CF0008 */  sb         $t7, 0x8($t6)
    /* 89B88 80088F88 8FB90030 */  lw         $t9, 0x30($sp)
    /* 89B8C 80088F8C 8FB80038 */  lw         $t8, 0x38($sp)
    /* 89B90 80088F90 A3380005 */  sb         $t8, 0x5($t9)
    /* 89B94 80088F94 8FA80034 */  lw         $t0, 0x34($sp)
    /* 89B98 80088F98 AFA0002C */  sw         $zero, 0x2C($sp)
    /* 89B9C 80088F9C 11000011 */  beqz       $t0, .L80088FE4
    /* 89BA0 80088FA0 00000000 */   nop
  .L80088FA4:
    /* 89BA4 80088FA4 8FAA002C */  lw         $t2, 0x2C($sp)
    /* 89BA8 80088FA8 8FA90028 */  lw         $t1, 0x28($sp)
    /* 89BAC 80088FAC 8FAB0034 */  lw         $t3, 0x34($sp)
    /* 89BB0 80088FB0 24060008 */  addiu      $a2, $zero, 0x8
    /* 89BB4 80088FB4 012A2021 */  addu       $a0, $t1, $t2
    /* 89BB8 80088FB8 0C0209B0 */  jal        __osRdbSend
    /* 89BBC 80088FBC 016A2823 */   subu      $a1, $t3, $t2
    /* 89BC0 80088FC0 8FAC002C */  lw         $t4, 0x2C($sp)
    /* 89BC4 80088FC4 00408025 */  or         $s0, $v0, $zero
    /* 89BC8 80088FC8 8FAE0034 */  lw         $t6, 0x34($sp)
    /* 89BCC 80088FCC 01906821 */  addu       $t5, $t4, $s0
    /* 89BD0 80088FD0 AFAD002C */  sw         $t5, 0x2C($sp)
    /* 89BD4 80088FD4 8FAF002C */  lw         $t7, 0x2C($sp)
    /* 89BD8 80088FD8 01EE082B */  sltu       $at, $t7, $t6
    /* 89BDC 80088FDC 1420FFF1 */  bnez       $at, .L80088FA4
    /* 89BE0 80088FE0 00000000 */   nop
  .L80088FE4:
    /* 89BE4 80088FE4 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 89BE8 80088FE8 8FB00018 */  lw         $s0, 0x18($sp)
    /* 89BEC 80088FEC 27BD0030 */  addiu      $sp, $sp, 0x30
    /* 89BF0 80088FF0 03E00008 */  jr         $ra
    /* 89BF4 80088FF4 00000000 */   nop
endlabel __rmonSendHeaderData

/* libultra: sends an answer to the debugger. */
glabel __rmonSendReply
    /* 89BF8 80088FF8 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 89BFC 80088FFC AFA40030 */  sw         $a0, 0x30($sp)
    /* 89C00 80089000 AFA50034 */  sw         $a1, 0x34($sp)
    /* 89C04 80089004 8FAE0034 */  lw         $t6, 0x34($sp)
    /* 89C08 80089008 8FAF0030 */  lw         $t7, 0x30($sp)
    /* 89C0C 8008900C AFBF001C */  sw         $ra, 0x1C($sp)
    /* 89C10 80089010 AFA60038 */  sw         $a2, 0x38($sp)
    /* 89C14 80089014 AFB00018 */  sw         $s0, 0x18($sp)
    /* 89C18 80089018 AFA00028 */  sw         $zero, 0x28($sp)
    /* 89C1C 8008901C ADEE0000 */  sw         $t6, 0x0($t7)
    /* 89C20 80089020 8FB90028 */  lw         $t9, 0x28($sp)
    /* 89C24 80089024 27B80034 */  addiu      $t8, $sp, 0x34
    /* 89C28 80089028 AFB8002C */  sw         $t8, 0x2C($sp)
    /* 89C2C 8008902C 2B210004 */  slti       $at, $t9, 0x4
    /* 89C30 80089030 10200010 */  beqz       $at, .L80089074
    /* 89C34 80089034 00000000 */   nop
  .L80089038:
    /* 89C38 80089038 8FA90028 */  lw         $t1, 0x28($sp)
    /* 89C3C 8008903C 8FA8002C */  lw         $t0, 0x2C($sp)
    /* 89C40 80089040 240A0004 */  addiu      $t2, $zero, 0x4
    /* 89C44 80089044 24060008 */  addiu      $a2, $zero, 0x8
    /* 89C48 80089048 01492823 */  subu       $a1, $t2, $t1
    /* 89C4C 8008904C 0C0209B0 */  jal        __osRdbSend
    /* 89C50 80089050 01092021 */   addu      $a0, $t0, $t1
    /* 89C54 80089054 8FAB0028 */  lw         $t3, 0x28($sp)
    /* 89C58 80089058 00408025 */  or         $s0, $v0, $zero
    /* 89C5C 8008905C 01706021 */  addu       $t4, $t3, $s0
    /* 89C60 80089060 AFAC0028 */  sw         $t4, 0x28($sp)
    /* 89C64 80089064 8FAD0028 */  lw         $t5, 0x28($sp)
    /* 89C68 80089068 29A10004 */  slti       $at, $t5, 0x4
    /* 89C6C 8008906C 1420FFF2 */  bnez       $at, .L80089038
    /* 89C70 80089070 00000000 */   nop
  .L80089074:
    /* 89C74 80089074 8FA40030 */  lw         $a0, 0x30($sp)
    /* 89C78 80089078 8FA50034 */  lw         $a1, 0x34($sp)
    /* 89C7C 8008907C 0C0223D8 */  jal        __rmonSendHeaderData
    /* 89C80 80089080 8FA60038 */   lw        $a2, 0x38($sp)
    /* 89C84 80089084 0C020B95 */  jal        __rmonSendHeader
    /* 89C88 80089088 00000000 */   nop
    /* 89C8C 8008908C 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 89C90 80089090 8FB00018 */  lw         $s0, 0x18($sp)
    /* 89C94 80089094 27BD0030 */  addiu      $sp, $sp, 0x30
    /* 89C98 80089098 03E00008 */  jr         $ra
    /* 89C9C 8008909C 00000000 */   nop
endlabel __rmonSendReply

/* libultra: sends memory or RSP memory to the debugger. */
glabel __rmonSendData
    /* 89CA0 800890A0 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 89CA4 800890A4 AFA5003C */  sw         $a1, 0x3C($sp)
    /* 89CA8 800890A8 8FAF003C */  lw         $t7, 0x3C($sp)
    /* 89CAC 800890AC AFA40038 */  sw         $a0, 0x38($sp)
    /* 89CB0 800890B0 8FAE0038 */  lw         $t6, 0x38($sp)
    /* 89CB4 800890B4 25F80003 */  addiu      $t8, $t7, 0x3
    /* 89CB8 800890B8 0018C882 */  srl        $t9, $t8, 2
    /* 89CBC 800890BC 31C80003 */  andi       $t0, $t6, 0x3
    /* 89CC0 800890C0 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 89CC4 800890C4 AFB00018 */  sw         $s0, 0x18($sp)
    /* 89CC8 800890C8 AFB90030 */  sw         $t9, 0x30($sp)
    /* 89CCC 800890CC 15000022 */  bnez       $t0, .L80089158
    /* 89CD0 800890D0 AFAE0034 */   sw        $t6, 0x34($sp)
    /* 89CD4 800890D4 03208025 */  or         $s0, $t9, $zero
    /* 89CD8 800890D8 2729FFFF */  addiu      $t1, $t9, -0x1
    /* 89CDC 800890DC 12000031 */  beqz       $s0, .L800891A4
    /* 89CE0 800890E0 AFA90030 */   sw        $t1, 0x30($sp)
  .L800890E4:
    /* 89CE4 800890E4 8FAA0034 */  lw         $t2, 0x34($sp)
    /* 89CE8 800890E8 3C010400 */  lui        $at, (0x4000000 >> 16)
    /* 89CEC 800890EC 0141082B */  sltu       $at, $t2, $at
    /* 89CF0 800890F0 1420000D */  bnez       $at, .L80089128
    /* 89CF4 800890F4 3C010500 */   lui       $at, (0x5000000 >> 16)
    /* 89CF8 800890F8 0141082B */  sltu       $at, $t2, $at
    /* 89CFC 800890FC 1020000A */  beqz       $at, .L80089128
    /* 89D00 80089100 00000000 */   nop
    /* 89D04 80089104 254B0004 */  addiu      $t3, $t2, 0x4
    /* 89D08 80089108 AFAB0034 */  sw         $t3, 0x34($sp)
    /* 89D0C 8008910C 01402025 */  or         $a0, $t2, $zero
    /* 89D10 80089110 0C022598 */  jal        __osSpRawReadIo
    /* 89D14 80089114 27A5002C */   addiu     $a1, $sp, 0x2C
    /* 89D18 80089118 0C020BA9 */  jal        __rmonSendWord
    /* 89D1C 8008911C 8FA4002C */   lw        $a0, 0x2C($sp)
    /* 89D20 80089120 10000006 */  b          .L8008913C
    /* 89D24 80089124 00000000 */   nop
  .L80089128:
    /* 89D28 80089128 8FAC0034 */  lw         $t4, 0x34($sp)
    /* 89D2C 8008912C 8D840000 */  lw         $a0, 0x0($t4)
    /* 89D30 80089130 258D0004 */  addiu      $t5, $t4, 0x4
    /* 89D34 80089134 0C020BA9 */  jal        __rmonSendWord
    /* 89D38 80089138 AFAD0034 */   sw        $t5, 0x34($sp)
  .L8008913C:
    /* 89D3C 8008913C 8FAF0030 */  lw         $t7, 0x30($sp)
    /* 89D40 80089140 01E08025 */  or         $s0, $t7, $zero
    /* 89D44 80089144 25F8FFFF */  addiu      $t8, $t7, -0x1
    /* 89D48 80089148 1600FFE6 */  bnez       $s0, .L800890E4
    /* 89D4C 8008914C AFB80030 */   sw        $t8, 0x30($sp)
    /* 89D50 80089150 10000014 */  b          .L800891A4
    /* 89D54 80089154 00000000 */   nop
  .L80089158:
    /* 89D58 80089158 8FAE0030 */  lw         $t6, 0x30($sp)
    /* 89D5C 8008915C 01C08025 */  or         $s0, $t6, $zero
    /* 89D60 80089160 25C8FFFF */  addiu      $t0, $t6, -0x1
    /* 89D64 80089164 1200000F */  beqz       $s0, .L800891A4
    /* 89D68 80089168 AFA80030 */   sw        $t0, 0x30($sp)
  .L8008916C:
    /* 89D6C 8008916C 27A40028 */  addiu      $a0, $sp, 0x28
    /* 89D70 80089170 8FA50034 */  lw         $a1, 0x34($sp)
    /* 89D74 80089174 0C021903 */  jal        __rmonCopyBytes
    /* 89D78 80089178 24060004 */   addiu     $a2, $zero, 0x4
    /* 89D7C 8008917C 0C020BA9 */  jal        __rmonSendWord
    /* 89D80 80089180 8FA40028 */   lw        $a0, 0x28($sp)
    /* 89D84 80089184 8FAA0030 */  lw         $t2, 0x30($sp)
    /* 89D88 80089188 8FB90034 */  lw         $t9, 0x34($sp)
    /* 89D8C 8008918C 01408025 */  or         $s0, $t2, $zero
    /* 89D90 80089190 254BFFFF */  addiu      $t3, $t2, -0x1
    /* 89D94 80089194 27290004 */  addiu      $t1, $t9, 0x4
    /* 89D98 80089198 AFA90034 */  sw         $t1, 0x34($sp)
    /* 89D9C 8008919C 1600FFF3 */  bnez       $s0, .L8008916C
    /* 89DA0 800891A0 AFAB0030 */   sw        $t3, 0x30($sp)
  .L800891A4:
    /* 89DA4 800891A4 0C020B95 */  jal        __rmonSendHeader
    /* 89DA8 800891A8 00000000 */   nop
    /* 89DAC 800891AC 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 89DB0 800891B0 8FB00018 */  lw         $s0, 0x18($sp)
    /* 89DB4 800891B4 27BD0038 */  addiu      $sp, $sp, 0x38
    /* 89DB8 800891B8 03E00008 */  jr         $ra
    /* 89DBC 800891BC 00000000 */   nop
endlabel __rmonSendData

/* libultra: thread of the debugger, waits for its events. */
glabel rmonThreadMain
    /* 89DC0 800891C0 3C01800D */  lui        $at, %hi(D_800D3EF0)
    /* 89DC4 800891C4 AC203EF0 */  sw         $zero, %lo(D_800D3EF0)($at)
    /* 89DC8 800891C8 3C01800D */  lui        $at, %hi(D_800D4359)
    /* 89DCC 800891CC 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 89DD0 800891D0 A0204359 */  sb         $zero, %lo(D_800D4359)($at)
    /* 89DD4 800891D4 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 89DD8 800891D8 3C01800D */  lui        $at, %hi(D_800D4358)
    /* 89DDC 800891DC AFB00018 */  sw         $s0, 0x18($sp)
    /* 89DE0 800891E0 0C021DCF */  jal        rmonMain
    /* 89DE4 800891E4 A0204358 */   sb        $zero, %lo(D_800D4358)($at)
    /* 89DE8 800891E8 240E0001 */  addiu      $t6, $zero, 0x1
    /* 89DEC 800891EC 3C01800A */  lui        $at, %hi(D_80098200)
    /* 89DF0 800891F0 AC2E8200 */  sw         $t6, %lo(D_80098200)($at)
    /* 89DF4 800891F4 3C01800D */  lui        $at, %hi(D_800D435C)
    /* 89DF8 800891F8 AC20435C */  sw         $zero, %lo(D_800D435C)($at)
    /* 89DFC 800891FC 3C0F800D */  lui        $t7, %hi(D_800D3EF8)
    /* 89E00 80089200 25EF3EF8 */  addiu      $t7, $t7, %lo(D_800D3EF8)
    /* 89E04 80089204 3C01800D */  lui        $at, %hi(D_800D4360)
    /* 89E08 80089208 AC2F4360 */  sw         $t7, %lo(D_800D4360)($at)
    /* 89E0C 8008920C 00008025 */  or         $s0, $zero, $zero
  .L80089210:
    /* 89E10 80089210 3C04800D */  lui        $a0, %hi(D_800CFBA0)
    /* 89E14 80089214 2484FBA0 */  addiu      $a0, $a0, %lo(D_800CFBA0)
    /* 89E18 80089218 27A50020 */  addiu      $a1, $sp, 0x20
    /* 89E1C 8008921C 0C01F4C0 */  jal        osRecvMesg
    /* 89E20 80089220 24060001 */   addiu     $a2, $zero, 0x1
    /* 89E24 80089224 3C18800D */  lui        $t8, %hi(D_800D3EF0)
    /* 89E28 80089228 8F183EF0 */  lw         $t8, %lo(D_800D3EF0)($t8)
    /* 89E2C 8008922C 8FB90020 */  lw         $t9, 0x20($sp)
    /* 89E30 80089230 3C01800D */  lui        $at, %hi(D_800D3EF0)
    /* 89E34 80089234 3C09800D */  lui        $t1, %hi(D_800D3EF0)
    /* 89E38 80089238 03194025 */  or         $t0, $t8, $t9
    /* 89E3C 8008923C AC283EF0 */  sw         $t0, %lo(D_800D3EF0)($at)
    /* 89E40 80089240 8D293EF0 */  lw         $t1, %lo(D_800D3EF0)($t1)
    /* 89E44 80089244 312A0002 */  andi       $t2, $t1, 0x2
    /* 89E48 80089248 11400008 */  beqz       $t2, .L8008926C
    /* 89E4C 8008924C 00000000 */   nop
    /* 89E50 80089250 3C0B800D */  lui        $t3, %hi(D_800D3EF0)
    /* 89E54 80089254 8D6B3EF0 */  lw         $t3, %lo(D_800D3EF0)($t3)
    /* 89E58 80089258 2401FFFD */  addiu      $at, $zero, -0x3
    /* 89E5C 8008925C 01616024 */  and        $t4, $t3, $at
    /* 89E60 80089260 3C01800D */  lui        $at, %hi(D_800D3EF0)
    /* 89E64 80089264 0C02236E */  jal        __rmonHandleBreak
    /* 89E68 80089268 AC2C3EF0 */   sw        $t4, %lo(D_800D3EF0)($at)
  .L8008926C:
    /* 89E6C 8008926C 3C0D800D */  lui        $t5, %hi(D_800D3EF0)
    /* 89E70 80089270 8DAD3EF0 */  lw         $t5, %lo(D_800D3EF0)($t5)
    /* 89E74 80089274 31AE0004 */  andi       $t6, $t5, 0x4
    /* 89E78 80089278 11C00008 */  beqz       $t6, .L8008929C
    /* 89E7C 8008927C 00000000 */   nop
    /* 89E80 80089280 3C0F800D */  lui        $t7, %hi(D_800D3EF0)
    /* 89E84 80089284 8DEF3EF0 */  lw         $t7, %lo(D_800D3EF0)($t7)
    /* 89E88 80089288 2401FFFB */  addiu      $at, $zero, -0x5
    /* 89E8C 8008928C 01E1C024 */  and        $t8, $t7, $at
    /* 89E90 80089290 3C01800D */  lui        $at, %hi(D_800D3EF0)
    /* 89E94 80089294 0C02237A */  jal        __rmonHandleRspBreak
    /* 89E98 80089298 AC383EF0 */   sw        $t8, %lo(D_800D3EF0)($at)
  .L8008929C:
    /* 89E9C 8008929C 3C19800D */  lui        $t9, %hi(D_800D3EF0)
    /* 89EA0 800892A0 8F393EF0 */  lw         $t9, %lo(D_800D3EF0)($t9)
    /* 89EA4 800892A4 33280008 */  andi       $t0, $t9, 0x8
    /* 89EA8 800892A8 11000008 */  beqz       $t0, .L800892CC
    /* 89EAC 800892AC 00000000 */   nop
    /* 89EB0 800892B0 3C09800D */  lui        $t1, %hi(D_800D3EF0)
    /* 89EB4 800892B4 8D293EF0 */  lw         $t1, %lo(D_800D3EF0)($t1)
    /* 89EB8 800892B8 2401FFF7 */  addiu      $at, $zero, -0x9
    /* 89EBC 800892BC 01215024 */  and        $t2, $t1, $at
    /* 89EC0 800892C0 3C01800D */  lui        $at, %hi(D_800D3EF0)
    /* 89EC4 800892C4 0C022394 */  jal        __rmonHandleFault
    /* 89EC8 800892C8 AC2A3EF0 */   sw        $t2, %lo(D_800D3EF0)($at)
  .L800892CC:
    /* 89ECC 800892CC 3C0B800D */  lui        $t3, %hi(D_800D3EF0)
    /* 89ED0 800892D0 8D6B3EF0 */  lw         $t3, %lo(D_800D3EF0)($t3)
    /* 89ED4 800892D4 316C0010 */  andi       $t4, $t3, 0x10
    /* 89ED8 800892D8 11800006 */  beqz       $t4, .L800892F4
    /* 89EDC 800892DC 3C01800D */   lui       $at, %hi(D_800D3EF0)
    /* 89EE0 800892E0 8C203EF0 */  lw         $zero, %lo(D_800D3EF0)($at)
    /* 89EE4 800892E4 3C0D800D */  lui        $t5, %hi(D_800D3EF0)
    /* 89EE8 800892E8 8DAD3EF0 */  lw         $t5, %lo(D_800D3EF0)($t5)
    /* 89EEC 800892EC 31AE00EF */  andi       $t6, $t5, 0xEF
    /* 89EF0 800892F0 AC2E3EF0 */  sw         $t6, %lo(D_800D3EF0)($at)
  .L800892F4:
    /* 89EF4 800892F4 3C0F800D */  lui        $t7, %hi(D_800D3EF0)
    /* 89EF8 800892F8 8DEF3EF0 */  lw         $t7, %lo(D_800D3EF0)($t7)
    /* 89EFC 800892FC 31F80020 */  andi       $t8, $t7, 0x20
    /* 89F00 80089300 1300FFC3 */  beqz       $t8, .L80089210
    /* 89F04 80089304 00000000 */   nop
    /* 89F08 80089308 3C01800D */  lui        $at, %hi(D_800D3EF0)
    /* 89F0C 8008930C 8C203EF0 */  lw         $zero, %lo(D_800D3EF0)($at)
    /* 89F10 80089310 3C19800D */  lui        $t9, %hi(D_800D3EF0)
    /* 89F14 80089314 8F393EF0 */  lw         $t9, %lo(D_800D3EF0)($t9)
    /* 89F18 80089318 332800DF */  andi       $t0, $t9, 0xDF
    /* 89F1C 8008931C 1000FFBC */  b          .L80089210
    /* 89F20 80089320 AC283EF0 */   sw        $t0, %lo(D_800D3EF0)($at)
    /* 89F24 80089324 00000000 */  nop
    /* 89F28 80089328 00000000 */  nop
    /* 89F2C 8008932C 00000000 */  nop
    /* 89F30 80089330 00000000 */  nop
    /* 89F34 80089334 00000000 */  nop
    /* 89F38 80089338 00000000 */  nop
    /* 89F3C 8008933C 00000000 */  nop
    /* 89F40 80089340 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 89F44 80089344 8FB00018 */  lw         $s0, 0x18($sp)
    /* 89F48 80089348 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 89F4C 8008934C 03E00008 */  jr         $ra
    /* 89F50 80089350 00000000 */   nop
endlabel rmonThreadMain
    /* 89F54 80089354 00000000 */  nop
    /* 89F58 80089358 00000000 */  nop
    /* 89F5C 8008935C 00000000 */  nop
