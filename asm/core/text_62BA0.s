.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Debug aid: remember which object is in which phase (setup, control, print, update, free) for the crash screen. */
glabel diSetPhase
    /* 62BA0 80061FA0 04800006 */  bltz       $a0, .L80061FBC
    /* 62BA4 80061FA4 28810005 */   slti      $at, $a0, 0x5
    /* 62BA8 80061FA8 10200004 */  beqz       $at, .L80061FBC
    /* 62BAC 80061FAC 00047080 */   sll       $t6, $a0, 2
    /* 62BB0 80061FB0 3C01800C */  lui        $at, %hi(D_800BFD40)
    /* 62BB4 80061FB4 002E0821 */  addu       $at, $at, $t6
    /* 62BB8 80061FB8 AC25FD40 */  sw         $a1, %lo(D_800BFD40)($at)
  .L80061FBC:
    /* 62BBC 80061FBC 03E00008 */  jr         $ra
    /* 62BC0 80061FC0 00000000 */   nop
endlabel diSetPhase

/* Start the crash handler thread. */
glabel diInit
    /* 62BC4 80061FC4 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 62BC8 80061FC8 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 62BCC 80061FCC 3C0E800C */  lui        $t6, %hi(D_800BFB10)
    /* 62BD0 80061FD0 25CEFB10 */  addiu      $t6, $t6, %lo(D_800BFB10)
    /* 62BD4 80061FD4 3C04800C */  lui        $a0, %hi(D_800BFB10)
    /* 62BD8 80061FD8 3C068006 */  lui        $a2, %hi(diThreadMain)
    /* 62BDC 80061FDC 240F00FF */  addiu      $t7, $zero, 0xFF
    /* 62BE0 80061FE0 AFAF0014 */  sw         $t7, 0x14($sp)
    /* 62BE4 80061FE4 24C6204C */  addiu      $a2, $a2, %lo(diThreadMain)
    /* 62BE8 80061FE8 2484FB10 */  addiu      $a0, $a0, %lo(D_800BFB10)
    /* 62BEC 80061FEC AFAE0010 */  sw         $t6, 0x10($sp)
    /* 62BF0 80061FF0 2405FFFF */  addiu      $a1, $zero, -0x1
    /* 62BF4 80061FF4 0C017A64 */  jal        osCreateThread
    /* 62BF8 80061FF8 00003825 */   or        $a3, $zero, $zero
    /* 62BFC 80061FFC 3C04800C */  lui        $a0, %hi(D_800BFB10)
    /* 62C00 80062000 0C01F350 */  jal        osStartThread
    /* 62C04 80062004 2484FB10 */   addiu     $a0, $a0, %lo(D_800BFB10)
    /* 62C08 80062008 24040001 */  addiu      $a0, $zero, 0x1
    /* 62C0C 8006200C 3C08800C */  lui        $t0, %hi(D_800BFD40)
    /* 62C10 80062010 2418FFFF */  addiu      $t8, $zero, -0x1
    /* 62C14 80062014 3C01800C */  lui        $at, %hi(D_800BFD40)
    /* 62C18 80062018 2508FD40 */  addiu      $t0, $t0, %lo(D_800BFD40)
    /* 62C1C 8006201C 0004C880 */  sll        $t9, $a0, 2
    /* 62C20 80062020 AC38FD40 */  sw         $t8, %lo(D_800BFD40)($at)
    /* 62C24 80062024 2403FFFF */  addiu      $v1, $zero, -0x1
    /* 62C28 80062028 03281021 */  addu       $v0, $t9, $t0
    /* 62C2C 8006202C AC430004 */  sw         $v1, 0x4($v0)
    /* 62C30 80062030 AC430008 */  sw         $v1, 0x8($v0)
    /* 62C34 80062034 AC43000C */  sw         $v1, 0xC($v0)
    /* 62C38 80062038 AC430000 */  sw         $v1, 0x0($v0)
    /* 62C3C 8006203C 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 62C40 80062040 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 62C44 80062044 03E00008 */  jr         $ra
    /* 62C48 80062048 00000000 */   nop
endlabel diInit

glabel diThreadMain
    /* 62C4C 8006204C 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 62C50 80062050 AFB30020 */  sw         $s3, 0x20($sp)
    /* 62C54 80062054 3C13800C */  lui        $s3, %hi(D_800BFD58)
    /* 62C58 80062058 2673FD58 */  addiu      $s3, $s3, %lo(D_800BFD58)
    /* 62C5C 8006205C AFBF0024 */  sw         $ra, 0x24($sp)
    /* 62C60 80062060 AFB2001C */  sw         $s2, 0x1C($sp)
    /* 62C64 80062064 AFB10018 */  sw         $s1, 0x18($sp)
    /* 62C68 80062068 AFB00014 */  sw         $s0, 0x14($sp)
    /* 62C6C 8006206C AFA40030 */  sw         $a0, 0x30($sp)
    /* 62C70 80062070 3C05800C */  lui        $a1, %hi(D_800BFD70)
    /* 62C74 80062074 00008025 */  or         $s0, $zero, $zero
    /* 62C78 80062078 24A5FD70 */  addiu      $a1, $a1, %lo(D_800BFD70)
    /* 62C7C 8006207C 02602025 */  or         $a0, $s3, $zero
    /* 62C80 80062080 0C01F510 */  jal        osCreateMesgQueue
    /* 62C84 80062084 24060008 */   addiu     $a2, $zero, 0x8
    /* 62C88 80062088 2404000C */  addiu      $a0, $zero, 0xC
    /* 62C8C 8006208C 02602825 */  or         $a1, $s3, $zero
    /* 62C90 80062090 0C01F51C */  jal        osSetEventMesg
    /* 62C94 80062094 24060008 */   addiu     $a2, $zero, 0x8
    /* 62C98 80062098 2404000A */  addiu      $a0, $zero, 0xA
    /* 62C9C 8006209C 02602825 */  or         $a1, $s3, $zero
    /* 62CA0 800620A0 0C01F51C */  jal        osSetEventMesg
    /* 62CA4 800620A4 24060002 */   addiu     $a2, $zero, 0x2
    /* 62CA8 800620A8 3C05800C */  lui        $a1, %hi(D_800BFDB0)
    /* 62CAC 800620AC 3C06800C */  lui        $a2, %hi(D_800BFD90)
    /* 62CB0 800620B0 24C6FD90 */  addiu      $a2, $a2, %lo(D_800BFD90)
    /* 62CB4 800620B4 24A5FDB0 */  addiu      $a1, $a1, %lo(D_800BFDB0)
    /* 62CB8 800620B8 24040096 */  addiu      $a0, $zero, 0x96
    /* 62CBC 800620BC 0C01F93C */  jal        osCreatePiManager
    /* 62CC0 800620C0 24070008 */   addiu     $a3, $zero, 0x8
    /* 62CC4 800620C4 2412FFF7 */  addiu      $s2, $zero, -0x9
    /* 62CC8 800620C8 27B1002C */  addiu      $s1, $sp, 0x2C
    /* 62CCC 800620CC 02602025 */  or         $a0, $s3, $zero
  .L800620D0:
    /* 62CD0 800620D0 02202825 */  or         $a1, $s1, $zero
    /* 62CD4 800620D4 0C01F4C0 */  jal        osRecvMesg
    /* 62CD8 800620D8 24060001 */   addiu     $a2, $zero, 0x1
    /* 62CDC 800620DC 8FAE002C */  lw         $t6, 0x2C($sp)
    /* 62CE0 800620E0 020E8025 */  or         $s0, $s0, $t6
    /* 62CE4 800620E4 320F0008 */  andi       $t7, $s0, 0x8
    /* 62CE8 800620E8 15E00003 */  bnez       $t7, .L800620F8
    /* 62CEC 800620EC 32180002 */   andi      $t8, $s0, 0x2
    /* 62CF0 800620F0 5300FFF7 */  beql       $t8, $zero, .L800620D0
    /* 62CF4 800620F4 02602025 */   or        $a0, $s3, $zero
  .L800620F8:
    /* 62CF8 800620F8 0C01884F */  jal        diStopThreads
    /* 62CFC 800620FC 02128024 */   and       $s0, $s0, $s2
    /* 62D00 80062100 0C018B2E */  jal        diScreenInit
    /* 62D04 80062104 00000000 */   nop
    /* 62D08 80062108 0C018869 */  jal        diHandleFault
    /* 62D0C 8006210C 00000000 */   nop
    /* 62D10 80062110 1000FFEF */  b          .L800620D0
    /* 62D14 80062114 02602025 */   or        $a0, $s3, $zero
    /* 62D18 80062118 00000000 */  nop
    /* 62D1C 8006211C 00000000 */  nop
    /* 62D20 80062120 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 62D24 80062124 8FB00014 */  lw         $s0, 0x14($sp)
    /* 62D28 80062128 8FB10018 */  lw         $s1, 0x18($sp)
    /* 62D2C 8006212C 8FB2001C */  lw         $s2, 0x1C($sp)
    /* 62D30 80062130 8FB30020 */  lw         $s3, 0x20($sp)
    /* 62D34 80062134 03E00008 */  jr         $ra
    /* 62D38 80062138 27BD0030 */   addiu     $sp, $sp, 0x30
endlabel diThreadMain

/* DKR 75%. */
glabel diStopThreads
    /* 62D3C 8006213C 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 62D40 80062140 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 62D44 80062144 AFB10018 */  sw         $s1, 0x18($sp)
    /* 62D48 80062148 AFB00014 */  sw         $s0, 0x14($sp)
    /* 62D4C 8006214C 0C01FA14 */  jal        __osGetActiveQueue
    /* 62D50 80062150 00000000 */   nop
    /* 62D54 80062154 8C4E0004 */  lw         $t6, 0x4($v0)
    /* 62D58 80062158 2411FFFF */  addiu      $s1, $zero, -0x1
    /* 62D5C 8006215C 00408025 */  or         $s0, $v0, $zero
    /* 62D60 80062160 122E000B */  beq        $s1, $t6, .L80062190
    /* 62D64 80062164 01C01025 */   or        $v0, $t6, $zero
  .L80062168:
    /* 62D68 80062168 18400005 */  blez       $v0, .L80062180
    /* 62D6C 8006216C 28410080 */   slti      $at, $v0, 0x80
    /* 62D70 80062170 50200004 */  beql       $at, $zero, .L80062184
    /* 62D74 80062174 8E10000C */   lw        $s0, 0xC($s0)
    /* 62D78 80062178 0C01F770 */  jal        osStopThread
    /* 62D7C 8006217C 02002025 */   or        $a0, $s0, $zero
  .L80062180:
    /* 62D80 80062180 8E10000C */  lw         $s0, 0xC($s0)
  .L80062184:
    /* 62D84 80062184 8E020004 */  lw         $v0, 0x4($s0)
    /* 62D88 80062188 1622FFF7 */  bne        $s1, $v0, .L80062168
    /* 62D8C 8006218C 00000000 */   nop
  .L80062190:
    /* 62D90 80062190 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 62D94 80062194 8FB00014 */  lw         $s0, 0x14($sp)
    /* 62D98 80062198 8FB10018 */  lw         $s1, 0x18($sp)
    /* 62D9C 8006219C 03E00008 */  jr         $ra
    /* 62DA0 800621A0 27BD0020 */   addiu     $sp, $sp, 0x20
endlabel diStopThreads

/* Finds the thread that crashed and shows its state. */
glabel diHandleFault
    /* 62DA4 800621A4 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 62DA8 800621A8 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 62DAC 800621AC 0C01FA14 */  jal        __osGetActiveQueue
    /* 62DB0 800621B0 00000000 */   nop
    /* 62DB4 800621B4 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 62DB8 800621B8 8C4E0004 */  lw         $t6, 0x4($v0)
    /* 62DBC 800621BC 2403FFFF */  addiu      $v1, $zero, -0x1
    /* 62DC0 800621C0 3C04800C */  lui        $a0, %hi(D_800BFDE0)
    /* 62DC4 800621C4 106E0010 */  beq        $v1, $t6, .L80062208
    /* 62DC8 800621C8 00000000 */   nop
    /* 62DCC 800621CC 8C420004 */  lw         $v0, 0x4($v0)
  .L800621D0:
    /* 62DD0 800621D0 18400007 */  blez       $v0, .L800621F0
    /* 62DD4 800621D4 8FB8001C */   lw        $t8, 0x1C($sp)
    /* 62DD8 800621D8 97020012 */  lhu        $v0, 0x12($t8)
    /* 62DDC 800621DC 30590002 */  andi       $t9, $v0, 0x2
    /* 62DE0 800621E0 17200009 */  bnez       $t9, .L80062208
    /* 62DE4 800621E4 30480001 */   andi      $t0, $v0, 0x1
    /* 62DE8 800621E8 15000007 */  bnez       $t0, .L80062208
    /* 62DEC 800621EC 00000000 */   nop
  .L800621F0:
    /* 62DF0 800621F0 8FA9001C */  lw         $t1, 0x1C($sp)
    /* 62DF4 800621F4 8D2A000C */  lw         $t2, 0xC($t1)
    /* 62DF8 800621F8 AFAA001C */  sw         $t2, 0x1C($sp)
    /* 62DFC 800621FC 8D420004 */  lw         $v0, 0x4($t2)
    /* 62E00 80062200 1462FFF3 */  bne        $v1, $v0, .L800621D0
    /* 62E04 80062204 00000000 */   nop
  .L80062208:
    /* 62E08 80062208 0C01F63D */  jal        osContGetReadData
    /* 62E0C 8006220C 2484FDE0 */   addiu     $a0, $a0, %lo(D_800BFDE0)
    /* 62E10 80062210 3C04800C */  lui        $a0, %hi(D_800BFDC8)
    /* 62E14 80062214 0C01F61C */  jal        osContStartReadData
    /* 62E18 80062218 2484FDC8 */   addiu     $a0, $a0, %lo(D_800BFDC8)
    /* 62E1C 8006221C 3C04800C */  lui        $a0, %hi(D_800BFDE0)
    /* 62E20 80062220 3C05800C */  lui        $a1, %hi(D_800BFDF8)
    /* 62E24 80062224 24A5FDF8 */  addiu      $a1, $a1, %lo(D_800BFDF8)
    /* 62E28 80062228 2484FDE0 */  addiu      $a0, $a0, %lo(D_800BFDE0)
    /* 62E2C 8006222C 0C01F140 */  jal        bcopy
    /* 62E30 80062230 24060018 */   addiu     $a2, $zero, 0x18
    /* 62E34 80062234 27A4001C */  addiu      $a0, $sp, 0x1C
    /* 62E38 80062238 24050001 */  addiu      $a1, $zero, 0x1
    /* 62E3C 8006223C 0C018895 */  jal        diShowCpuInfo
    /* 62E40 80062240 00003025 */   or        $a2, $zero, $zero
    /* 62E44 80062244 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 62E48 80062248 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 62E4C 8006224C 03E00008 */  jr         $ra
    /* 62E50 80062250 00000000 */   nop
endlabel diHandleFault

/* First crash page, "CPU + DLL INFO". */
glabel diShowCpuInfo
    /* 62E54 80062254 27BDFF70 */  addiu      $sp, $sp, -0x90
    /* 62E58 80062258 AFB7003C */  sw         $s7, 0x3C($sp)
    /* 62E5C 8006225C AFB50034 */  sw         $s5, 0x34($sp)
    /* 62E60 80062260 AFB40030 */  sw         $s4, 0x30($sp)
    /* 62E64 80062264 00A0A025 */  or         $s4, $a1, $zero
    /* 62E68 80062268 00C0A825 */  or         $s5, $a2, $zero
    /* 62E6C 8006226C 0080B825 */  or         $s7, $a0, $zero
    /* 62E70 80062270 AFBF0044 */  sw         $ra, 0x44($sp)
    /* 62E74 80062274 AFBE0040 */  sw         $fp, 0x40($sp)
    /* 62E78 80062278 AFB60038 */  sw         $s6, 0x38($sp)
    /* 62E7C 8006227C AFB3002C */  sw         $s3, 0x2C($sp)
    /* 62E80 80062280 AFB20028 */  sw         $s2, 0x28($sp)
    /* 62E84 80062284 AFB10024 */  sw         $s1, 0x24($sp)
    /* 62E88 80062288 AFB00020 */  sw         $s0, 0x20($sp)
    /* 62E8C 8006228C 00157080 */  sll        $t6, $s5, 2
    /* 62E90 80062290 02EE7821 */  addu       $t7, $s7, $t6
    /* 62E94 80062294 3C1E8009 */  lui        $fp, %hi(D_800937F0)
    /* 62E98 80062298 27DE37F0 */  addiu      $fp, $fp, %lo(D_800937F0)
    /* 62E9C 8006229C AFAF005C */  sw         $t7, 0x5C($sp)
    /* 62EA0 800622A0 2416FFFF */  addiu      $s6, $zero, -0x1
  .L800622A4:
    /* 62EA4 800622A4 8FB8005C */  lw         $t8, 0x5C($sp)
    /* 62EA8 800622A8 27A50078 */  addiu      $a1, $sp, 0x78
    /* 62EAC 800622AC 27A60074 */  addiu      $a2, $sp, 0x74
    /* 62EB0 800622B0 8F100000 */  lw         $s0, 0x0($t8)
    /* 62EB4 800622B4 0C002F47 */  jal        dllFindByAddress
    /* 62EB8 800622B8 8E040104 */   lw        $a0, 0x104($s0)
    /* 62EBC 800622BC 00409025 */  or         $s2, $v0, $zero
    /* 62EC0 800622C0 8E04011C */  lw         $a0, 0x11C($s0)
    /* 62EC4 800622C4 27A5006C */  addiu      $a1, $sp, 0x6C
    /* 62EC8 800622C8 0C002F47 */  jal        dllFindByAddress
    /* 62ECC 800622CC 27A60068 */   addiu     $a2, $sp, 0x68
    /* 62ED0 800622D0 0C018C35 */  jal        diClearScreen
    /* 62ED4 800622D4 00408825 */   or        $s1, $v0, $zero
    /* 62ED8 800622D8 24190006 */  addiu      $t9, $zero, 0x6
    /* 62EDC 800622DC 3C06800A */  lui        $a2, %hi(D_8009B34C)
    /* 62EE0 800622E0 AFD90000 */  sw         $t9, 0x0($fp)
    /* 62EE4 800622E4 24C6B34C */  addiu      $a2, $a2, %lo(D_8009B34C)
    /* 62EE8 800622E8 240400CC */  addiu      $a0, $zero, 0xCC
    /* 62EEC 800622EC 0C018BCD */  jal        diPrintAt
    /* 62EF0 800622F0 240500D6 */   addiu     $a1, $zero, 0xD6
    /* 62EF4 800622F4 AFC00000 */  sw         $zero, 0x0($fp)
    /* 62EF8 800622F8 3C06800A */  lui        $a2, %hi(D_8009B35C)
    /* 62EFC 800622FC 24C6B35C */  addiu      $a2, $a2, %lo(D_8009B35C)
    /* 62F00 80062300 8E070014 */  lw         $a3, 0x14($s0)
    /* 62F04 80062304 24040010 */  addiu      $a0, $zero, 0x10
    /* 62F08 80062308 0C018BCD */  jal        diPrintAt
    /* 62F0C 8006230C 24050018 */   addiu     $a1, $zero, 0x18
    /* 62F10 80062310 240A0003 */  addiu      $t2, $zero, 0x3
    /* 62F14 80062314 AFCA0000 */  sw         $t2, 0x0($fp)
    /* 62F18 80062318 3C06800A */  lui        $a2, %hi(D_8009B370)
    /* 62F1C 8006231C 26130020 */  addiu      $s3, $s0, 0x20
    /* 62F20 80062320 8E6700FC */  lw         $a3, 0xFC($s3)
    /* 62F24 80062324 24C6B370 */  addiu      $a2, $a2, %lo(D_8009B370)
    /* 62F28 80062328 24040010 */  addiu      $a0, $zero, 0x10
    /* 62F2C 8006232C 0C018BCD */  jal        diPrintAt
    /* 62F30 80062330 24050022 */   addiu     $a1, $zero, 0x22
    /* 62F34 80062334 12360013 */  beq        $s1, $s6, .L80062384
    /* 62F38 80062338 240B0005 */   addiu     $t3, $zero, 0x5
    /* 62F3C 8006233C AFCB0000 */  sw         $t3, 0x0($fp)
    /* 62F40 80062340 8E07011C */  lw         $a3, 0x11C($s0)
    /* 62F44 80062344 8FAC006C */  lw         $t4, 0x6C($sp)
    /* 62F48 80062348 24040010 */  addiu      $a0, $zero, 0x10
    /* 62F4C 8006234C 24050028 */  addiu      $a1, $zero, 0x28
    /* 62F50 80062350 00EC082B */  sltu       $at, $a3, $t4
    /* 62F54 80062354 14200006 */  bnez       $at, .L80062370
    /* 62F58 80062358 3C06800A */   lui       $a2, %hi(D_8009B37C)
    /* 62F5C 8006235C 8FAD0068 */  lw         $t5, 0x68($sp)
    /* 62F60 80062360 01A7082B */  sltu       $at, $t5, $a3
    /* 62F64 80062364 14200002 */  bnez       $at, .L80062370
    /* 62F68 80062368 00000000 */   nop
    /* 62F6C 8006236C 00EC3823 */  subu       $a3, $a3, $t4
  .L80062370:
    /* 62F70 80062370 24C6B37C */  addiu      $a2, $a2, %lo(D_8009B37C)
    /* 62F74 80062374 0C018BCD */  jal        diPrintAt
    /* 62F78 80062378 AFB10010 */   sw        $s1, 0x10($sp)
    /* 62F7C 8006237C 240E0003 */  addiu      $t6, $zero, 0x3
    /* 62F80 80062380 AFCE0000 */  sw         $t6, 0x0($fp)
  .L80062384:
    /* 62F84 80062384 8E670100 */  lw         $a3, 0x100($s3)
    /* 62F88 80062388 2401FFFF */  addiu      $at, $zero, -0x1
    /* 62F8C 8006238C 24040010 */  addiu      $a0, $zero, 0x10
    /* 62F90 80062390 14E1000B */  bne        $a3, $at, .L800623C0
    /* 62F94 80062394 2405002E */   addiu     $a1, $zero, 0x2E
    /* 62F98 80062398 8E690024 */  lw         $t1, 0x24($s3)
    /* 62F9C 8006239C 3C06800A */  lui        $a2, %hi(D_8009B398)
    /* 62FA0 800623A0 8E67001C */  lw         $a3, 0x1C($s3)
    /* 62FA4 800623A4 24C6B398 */  addiu      $a2, $a2, %lo(D_8009B398)
    /* 62FA8 800623A8 24040010 */  addiu      $a0, $zero, 0x10
    /* 62FAC 800623AC 2405002E */  addiu      $a1, $zero, 0x2E
    /* 62FB0 800623B0 0C018BCD */  jal        diPrintAt
    /* 62FB4 800623B4 AFA90010 */   sw        $t1, 0x10($sp)
    /* 62FB8 800623B8 1000000A */  b          .L800623E4
    /* 62FBC 800623BC 00000000 */   nop
  .L800623C0:
    /* 62FC0 800623C0 3C06800A */  lui        $a2, %hi(D_8009B3B0)
    /* 62FC4 800623C4 0C018BCD */  jal        diPrintAt
    /* 62FC8 800623C8 24C6B3B0 */   addiu     $a2, $a2, %lo(D_8009B3B0)
    /* 62FCC 800623CC 3C078009 */  lui        $a3, %hi(D_80093404)
    /* 62FD0 800623D0 24E73404 */  addiu      $a3, $a3, %lo(D_80093404)
    /* 62FD4 800623D4 240400A8 */  addiu      $a0, $zero, 0xA8
    /* 62FD8 800623D8 2405002E */  addiu      $a1, $zero, 0x2E
    /* 62FDC 800623DC 0C018BF0 */  jal        diPrintFlags
    /* 62FE0 800623E0 8E660100 */   lw        $a2, 0x100($s3)
  .L800623E4:
    /* 62FE4 800623E4 3C06800A */  lui        $a2, %hi(D_8009B3C0)
    /* 62FE8 800623E8 24C6B3C0 */  addiu      $a2, $a2, %lo(D_8009B3C0)
    /* 62FEC 800623EC 24040010 */  addiu      $a0, $zero, 0x10
    /* 62FF0 800623F0 24050034 */  addiu      $a1, $zero, 0x34
    /* 62FF4 800623F4 0C018BCD */  jal        diPrintAt
    /* 62FF8 800623F8 8E6700F8 */   lw        $a3, 0xF8($s3)
    /* 62FFC 800623FC 3C06800A */  lui        $a2, %hi(D_8009B3CC)
    /* 63000 80062400 24C6B3CC */  addiu      $a2, $a2, %lo(D_8009B3CC)
    /* 63004 80062404 24040010 */  addiu      $a0, $zero, 0x10
    /* 63008 80062408 2405003A */  addiu      $a1, $zero, 0x3A
    /* 6300C 8006240C 0C018BCD */  jal        diPrintAt
    /* 63010 80062410 8E670104 */   lw        $a3, 0x104($s3)
    /* 63014 80062414 240A0005 */  addiu      $t2, $zero, 0x5
    /* 63018 80062418 1256001F */  beq        $s2, $s6, .L80062498
    /* 6301C 8006241C AFCA0000 */   sw        $t2, 0x0($fp)
    /* 63020 80062420 8E0D0104 */  lw         $t5, 0x104($s0)
    /* 63024 80062424 8FAB0078 */  lw         $t3, 0x78($sp)
    /* 63028 80062428 24040010 */  addiu      $a0, $zero, 0x10
    /* 6302C 8006242C 24050040 */  addiu      $a1, $zero, 0x40
    /* 63030 80062430 01AB082B */  sltu       $at, $t5, $t3
    /* 63034 80062434 14200006 */  bnez       $at, .L80062450
    /* 63038 80062438 01A03825 */   or        $a3, $t5, $zero
    /* 6303C 8006243C 8FAE0074 */  lw         $t6, 0x74($sp)
    /* 63040 80062440 01CD082B */  sltu       $at, $t6, $t5
    /* 63044 80062444 14200002 */  bnez       $at, .L80062450
    /* 63048 80062448 00000000 */   nop
    /* 6304C 8006244C 01AB3823 */  subu       $a3, $t5, $t3
  .L80062450:
    /* 63050 80062450 3C06800A */  lui        $a2, %hi(D_8009B3DC)
    /* 63054 80062454 24C6B3DC */  addiu      $a2, $a2, %lo(D_8009B3DC)
    /* 63058 80062458 0C018BCD */  jal        diPrintAt
    /* 6305C 8006245C AFB20010 */   sw        $s2, 0x10($sp)
    /* 63060 80062460 3C06800A */  lui        $a2, %hi(D_8009B3F8)
    /* 63064 80062464 24C6B3F8 */  addiu      $a2, $a2, %lo(D_8009B3F8)
    /* 63068 80062468 24040010 */  addiu      $a0, $zero, 0x10
    /* 6306C 8006246C 2405004C */  addiu      $a1, $zero, 0x4C
    /* 63070 80062470 0C018BCD */  jal        diPrintAt
    /* 63074 80062474 8FA70078 */   lw        $a3, 0x78($sp)
    /* 63078 80062478 3C06800A */  lui        $a2, %hi(D_8009B408)
    /* 6307C 8006247C 24C6B408 */  addiu      $a2, $a2, %lo(D_8009B408)
    /* 63080 80062480 24040010 */  addiu      $a0, $zero, 0x10
    /* 63084 80062484 24050052 */  addiu      $a1, $zero, 0x52
    /* 63088 80062488 0C018BCD */  jal        diPrintAt
    /* 6308C 8006248C 8FA70074 */   lw        $a3, 0x74($sp)
    /* 63090 80062490 1000000A */  b          .L800624BC
    /* 63094 80062494 24190004 */   addiu     $t9, $zero, 0x4
  .L80062498:
    /* 63098 80062498 24180003 */  addiu      $t8, $zero, 0x3
    /* 6309C 8006249C AFD80000 */  sw         $t8, 0x0($fp)
    /* 630A0 800624A0 3C06800A */  lui        $a2, %hi(D_8009B418)
    /* 630A4 800624A4 24C6B418 */  addiu      $a2, $a2, %lo(D_8009B418)
    /* 630A8 800624A8 8E6700E4 */  lw         $a3, 0xE4($s3)
    /* 630AC 800624AC 24040010 */  addiu      $a0, $zero, 0x10
    /* 630B0 800624B0 0C018BCD */  jal        diPrintAt
    /* 630B4 800624B4 24050040 */   addiu     $a1, $zero, 0x40
    /* 630B8 800624B8 24190004 */  addiu      $t9, $zero, 0x4
  .L800624BC:
    /* 630BC 800624BC 3C10800C */  lui        $s0, %hi(D_800BFD40)
    /* 630C0 800624C0 AFD90000 */  sw         $t9, 0x0($fp)
    /* 630C4 800624C4 2412005E */  addiu      $s2, $zero, 0x5E
    /* 630C8 800624C8 2610FD40 */  addiu      $s0, $s0, %lo(D_800BFD40)
    /* 630CC 800624CC 00008825 */  or         $s1, $zero, $zero
  .L800624D0:
    /* 630D0 800624D0 8E020000 */  lw         $v0, 0x0($s0)
    /* 630D4 800624D4 24040010 */  addiu      $a0, $zero, 0x10
    /* 630D8 800624D8 02402825 */  or         $a1, $s2, $zero
    /* 630DC 800624DC 12C20008 */  beq        $s6, $v0, .L80062500
    /* 630E0 800624E0 3C06800A */   lui       $a2, %hi(D_8009B424)
    /* 630E4 800624E4 3C078009 */  lui        $a3, %hi(D_800937DC)
    /* 630E8 800624E8 00F13821 */  addu       $a3, $a3, $s1
    /* 630EC 800624EC 8CE737DC */  lw         $a3, %lo(D_800937DC)($a3)
    /* 630F0 800624F0 24C6B424 */  addiu      $a2, $a2, %lo(D_8009B424)
    /* 630F4 800624F4 0C018BCD */  jal        diPrintAt
    /* 630F8 800624F8 AFA20010 */   sw        $v0, 0x10($sp)
    /* 630FC 800624FC 26520006 */  addiu      $s2, $s2, 0x6
  .L80062500:
    /* 63100 80062500 3C0F800C */  lui        $t7, %hi(D_800BFD54)
    /* 63104 80062504 25EFFD54 */  addiu      $t7, $t7, %lo(D_800BFD54)
    /* 63108 80062508 26100004 */  addiu      $s0, $s0, 0x4
    /* 6310C 8006250C 160FFFF0 */  bne        $s0, $t7, .L800624D0
    /* 63110 80062510 26310004 */   addiu     $s1, $s1, 0x4
    /* 63114 80062514 240A0002 */  addiu      $t2, $zero, 0x2
    /* 63118 80062518 AFCA0000 */  sw         $t2, 0x0($fp)
    /* 6311C 8006251C 8E6F000C */  lw         $t7, 0xC($s3)
    /* 63120 80062520 8E670004 */  lw         $a3, 0x4($s3)
    /* 63124 80062524 26520006 */  addiu      $s2, $s2, 0x6
    /* 63128 80062528 AFAF0010 */  sw         $t7, 0x10($sp)
    /* 6312C 8006252C 8E790014 */  lw         $t9, 0x14($s3)
    /* 63130 80062530 3C06800A */  lui        $a2, %hi(D_8009B440)
    /* 63134 80062534 24C6B440 */  addiu      $a2, $a2, %lo(D_8009B440)
    /* 63138 80062538 02402825 */  or         $a1, $s2, $zero
    /* 6313C 8006253C 24040010 */  addiu      $a0, $zero, 0x10
    /* 63140 80062540 0C018BCD */  jal        diPrintAt
    /* 63144 80062544 AFB90014 */   sw        $t9, 0x14($sp)
    /* 63148 80062548 8E6D0024 */  lw         $t5, 0x24($s3)
    /* 6314C 8006254C 8E67001C */  lw         $a3, 0x1C($s3)
    /* 63150 80062550 26520006 */  addiu      $s2, $s2, 0x6
    /* 63154 80062554 AFAD0010 */  sw         $t5, 0x10($sp)
    /* 63158 80062558 8E6F002C */  lw         $t7, 0x2C($s3)
    /* 6315C 8006255C 3C06800A */  lui        $a2, %hi(D_8009B458)
    /* 63160 80062560 24C6B458 */  addiu      $a2, $a2, %lo(D_8009B458)
    /* 63164 80062564 02402825 */  or         $a1, $s2, $zero
    /* 63168 80062568 24040010 */  addiu      $a0, $zero, 0x10
    /* 6316C 8006256C 0C018BCD */  jal        diPrintAt
    /* 63170 80062570 AFAF0014 */   sw        $t7, 0x14($sp)
    /* 63174 80062574 8E6B003C */  lw         $t3, 0x3C($s3)
    /* 63178 80062578 8E670034 */  lw         $a3, 0x34($s3)
    /* 6317C 8006257C 26520006 */  addiu      $s2, $s2, 0x6
    /* 63180 80062580 AFAB0010 */  sw         $t3, 0x10($sp)
    /* 63184 80062584 8E6D0044 */  lw         $t5, 0x44($s3)
    /* 63188 80062588 3C06800A */  lui        $a2, %hi(D_8009B470)
    /* 6318C 8006258C 24C6B470 */  addiu      $a2, $a2, %lo(D_8009B470)
    /* 63190 80062590 02402825 */  or         $a1, $s2, $zero
    /* 63194 80062594 24040010 */  addiu      $a0, $zero, 0x10
    /* 63198 80062598 0C018BCD */  jal        diPrintAt
    /* 6319C 8006259C AFAD0014 */   sw        $t5, 0x14($sp)
    /* 631A0 800625A0 8E690054 */  lw         $t1, 0x54($s3)
    /* 631A4 800625A4 8E67004C */  lw         $a3, 0x4C($s3)
    /* 631A8 800625A8 26520006 */  addiu      $s2, $s2, 0x6
    /* 631AC 800625AC AFA90010 */  sw         $t1, 0x10($sp)
    /* 631B0 800625B0 8E6B005C */  lw         $t3, 0x5C($s3)
    /* 631B4 800625B4 3C06800A */  lui        $a2, %hi(D_8009B488)
    /* 631B8 800625B8 24C6B488 */  addiu      $a2, $a2, %lo(D_8009B488)
    /* 631BC 800625BC 02402825 */  or         $a1, $s2, $zero
    /* 631C0 800625C0 24040010 */  addiu      $a0, $zero, 0x10
    /* 631C4 800625C4 0C018BCD */  jal        diPrintAt
    /* 631C8 800625C8 AFAB0014 */   sw        $t3, 0x14($sp)
    /* 631CC 800625CC 8E79006C */  lw         $t9, 0x6C($s3)
    /* 631D0 800625D0 8E670064 */  lw         $a3, 0x64($s3)
    /* 631D4 800625D4 26520006 */  addiu      $s2, $s2, 0x6
    /* 631D8 800625D8 AFB90010 */  sw         $t9, 0x10($sp)
    /* 631DC 800625DC 8E690074 */  lw         $t1, 0x74($s3)
    /* 631E0 800625E0 3C06800A */  lui        $a2, %hi(D_8009B4A0)
    /* 631E4 800625E4 24C6B4A0 */  addiu      $a2, $a2, %lo(D_8009B4A0)
    /* 631E8 800625E8 02402825 */  or         $a1, $s2, $zero
    /* 631EC 800625EC 24040010 */  addiu      $a0, $zero, 0x10
    /* 631F0 800625F0 0C018BCD */  jal        diPrintAt
    /* 631F4 800625F4 AFA90014 */   sw        $t1, 0x14($sp)
    /* 631F8 800625F8 8E6F0084 */  lw         $t7, 0x84($s3)
    /* 631FC 800625FC 8E67007C */  lw         $a3, 0x7C($s3)
    /* 63200 80062600 26520006 */  addiu      $s2, $s2, 0x6
    /* 63204 80062604 AFAF0010 */  sw         $t7, 0x10($sp)
    /* 63208 80062608 8E79008C */  lw         $t9, 0x8C($s3)
    /* 6320C 8006260C 3C06800A */  lui        $a2, %hi(D_8009B4B8)
    /* 63210 80062610 24C6B4B8 */  addiu      $a2, $a2, %lo(D_8009B4B8)
    /* 63214 80062614 02402825 */  or         $a1, $s2, $zero
    /* 63218 80062618 24040010 */  addiu      $a0, $zero, 0x10
    /* 6321C 8006261C 0C018BCD */  jal        diPrintAt
    /* 63220 80062620 AFB90014 */   sw        $t9, 0x14($sp)
    /* 63224 80062624 8E6D009C */  lw         $t5, 0x9C($s3)
    /* 63228 80062628 8E670094 */  lw         $a3, 0x94($s3)
    /* 6322C 8006262C 26520006 */  addiu      $s2, $s2, 0x6
    /* 63230 80062630 AFAD0010 */  sw         $t5, 0x10($sp)
    /* 63234 80062634 8E6F00A4 */  lw         $t7, 0xA4($s3)
    /* 63238 80062638 3C06800A */  lui        $a2, %hi(D_8009B4D0)
    /* 6323C 8006263C 24C6B4D0 */  addiu      $a2, $a2, %lo(D_8009B4D0)
    /* 63240 80062640 02402825 */  or         $a1, $s2, $zero
    /* 63244 80062644 24040010 */  addiu      $a0, $zero, 0x10
    /* 63248 80062648 0C018BCD */  jal        diPrintAt
    /* 6324C 8006264C AFAF0014 */   sw        $t7, 0x14($sp)
    /* 63250 80062650 8E6B00B4 */  lw         $t3, 0xB4($s3)
    /* 63254 80062654 8E6700AC */  lw         $a3, 0xAC($s3)
    /* 63258 80062658 26520006 */  addiu      $s2, $s2, 0x6
    /* 6325C 8006265C AFAB0010 */  sw         $t3, 0x10($sp)
    /* 63260 80062660 8E6D00BC */  lw         $t5, 0xBC($s3)
    /* 63264 80062664 3C06800A */  lui        $a2, %hi(D_8009B4E8)
    /* 63268 80062668 24C6B4E8 */  addiu      $a2, $a2, %lo(D_8009B4E8)
    /* 6326C 8006266C 02402825 */  or         $a1, $s2, $zero
    /* 63270 80062670 24040010 */  addiu      $a0, $zero, 0x10
    /* 63274 80062674 0C018BCD */  jal        diPrintAt
    /* 63278 80062678 AFAD0014 */   sw        $t5, 0x14($sp)
    /* 6327C 8006267C 8E6900CC */  lw         $t1, 0xCC($s3)
    /* 63280 80062680 8E6700C4 */  lw         $a3, 0xC4($s3)
    /* 63284 80062684 26520006 */  addiu      $s2, $s2, 0x6
    /* 63288 80062688 AFA90010 */  sw         $t1, 0x10($sp)
    /* 6328C 8006268C 8E6B00D4 */  lw         $t3, 0xD4($s3)
    /* 63290 80062690 3C06800A */  lui        $a2, %hi(D_8009B500)
    /* 63294 80062694 24C6B500 */  addiu      $a2, $a2, %lo(D_8009B500)
    /* 63298 80062698 02402825 */  or         $a1, $s2, $zero
    /* 6329C 8006269C 24040010 */  addiu      $a0, $zero, 0x10
    /* 632A0 800626A0 0C018BCD */  jal        diPrintAt
    /* 632A4 800626A4 AFAB0014 */   sw        $t3, 0x14($sp)
    /* 632A8 800626A8 3C06800A */  lui        $a2, %hi(D_8009B518)
    /* 632AC 800626AC 26450006 */  addiu      $a1, $s2, 0x6
    /* 632B0 800626B0 24C6B518 */  addiu      $a2, $a2, %lo(D_8009B518)
    /* 632B4 800626B4 24040010 */  addiu      $a0, $zero, 0x10
    /* 632B8 800626B8 0C018BCD */  jal        diPrintAt
    /* 632BC 800626BC 8E6700DC */   lw        $a3, 0xDC($s3)
    /* 632C0 800626C0 3C06800A */  lui        $a2, %hi(D_8009B520)
    /* 632C4 800626C4 AFC00000 */  sw         $zero, 0x0($fp)
    /* 632C8 800626C8 24C6B520 */  addiu      $a2, $a2, %lo(D_8009B520)
    /* 632CC 800626CC 24040060 */  addiu      $a0, $zero, 0x60
    /* 632D0 800626D0 0C018BCD */  jal        diPrintAt
    /* 632D4 800626D4 240500DC */   addiu     $a1, $zero, 0xDC
  .L800626D8:
    /* 632D8 800626D8 0C018AFF */  jal        diReadJoy
    /* 632DC 800626DC 00000000 */   nop
    /* 632E0 800626E0 3C0D800C */  lui        $t5, %hi(D_800BFE10)
    /* 632E4 800626E4 95ADFE10 */  lhu        $t5, %lo(D_800BFE10)($t5)
    /* 632E8 800626E8 11A0FFFB */  beqz       $t5, .L800626D8
    /* 632EC 800626EC 00000000 */   nop
    /* 632F0 800626F0 24010001 */  addiu      $at, $zero, 0x1
    /* 632F4 800626F4 16810006 */  bne        $s4, $at, .L80062710
    /* 632F8 800626F8 02E02025 */   or        $a0, $s7, $zero
    /* 632FC 800626FC 02802825 */  or         $a1, $s4, $zero
    /* 63300 80062700 0C0189DC */  jal        diShowStackTrace
    /* 63304 80062704 02A03025 */   or        $a2, $s5, $zero
    /* 63308 80062708 1000FFF3 */  b          .L800626D8
    /* 6330C 8006270C 00000000 */   nop
  .L80062710:
    /* 63310 80062710 8FB8005C */  lw         $t8, 0x5C($sp)
    /* 63314 80062714 26B50001 */  addiu      $s5, $s5, 0x1
    /* 63318 80062718 02B4082A */  slt        $at, $s5, $s4
    /* 6331C 8006271C 27190004 */  addiu      $t9, $t8, 0x4
    /* 63320 80062720 1420FEE0 */  bnez       $at, .L800622A4
    /* 63324 80062724 AFB9005C */   sw        $t9, 0x5C($sp)
    /* 63328 80062728 0000A825 */  or         $s5, $zero, $zero
    /* 6332C 8006272C 1000FEDD */  b          .L800622A4
    /* 63330 80062730 AFB7005C */   sw        $s7, 0x5C($sp)
    /* 63334 80062734 00000000 */  nop
    /* 63338 80062738 00000000 */  nop
    /* 6333C 8006273C 00000000 */  nop
    /* 63340 80062740 8FBF0044 */  lw         $ra, 0x44($sp)
    /* 63344 80062744 8FB00020 */  lw         $s0, 0x20($sp)
    /* 63348 80062748 8FB10024 */  lw         $s1, 0x24($sp)
    /* 6334C 8006274C 8FB20028 */  lw         $s2, 0x28($sp)
    /* 63350 80062750 8FB3002C */  lw         $s3, 0x2C($sp)
    /* 63354 80062754 8FB40030 */  lw         $s4, 0x30($sp)
    /* 63358 80062758 8FB50034 */  lw         $s5, 0x34($sp)
    /* 6335C 8006275C 8FB60038 */  lw         $s6, 0x38($sp)
    /* 63360 80062760 8FB7003C */  lw         $s7, 0x3C($sp)
    /* 63364 80062764 8FBE0040 */  lw         $fp, 0x40($sp)
    /* 63368 80062768 03E00008 */  jr         $ra
    /* 6336C 8006276C 27BD0090 */   addiu     $sp, $sp, 0x90
endlabel diShowCpuInfo

/* Second crash page, "STACK TRACE". */
glabel diShowStackTrace
    /* 63370 80062770 27BDFF88 */  addiu      $sp, $sp, -0x78
    /* 63374 80062774 AFBF003C */  sw         $ra, 0x3C($sp)
    /* 63378 80062778 AFB60038 */  sw         $s6, 0x38($sp)
    /* 6337C 8006277C AFB50034 */  sw         $s5, 0x34($sp)
    /* 63380 80062780 AFB40030 */  sw         $s4, 0x30($sp)
    /* 63384 80062784 AFB3002C */  sw         $s3, 0x2C($sp)
    /* 63388 80062788 AFB20028 */  sw         $s2, 0x28($sp)
    /* 6338C 8006278C AFB10024 */  sw         $s1, 0x24($sp)
    /* 63390 80062790 AFB00020 */  sw         $s0, 0x20($sp)
    /* 63394 80062794 AFA40078 */  sw         $a0, 0x78($sp)
    /* 63398 80062798 AFA5007C */  sw         $a1, 0x7C($sp)
    /* 6339C 8006279C AFA60080 */  sw         $a2, 0x80($sp)
    /* 633A0 800627A0 8FB80080 */  lw         $t8, 0x80($sp)
    /* 633A4 800627A4 8FAF0078 */  lw         $t7, 0x78($sp)
    /* 633A8 800627A8 240E001C */  addiu      $t6, $zero, 0x1C
    /* 633AC 800627AC 0018C880 */  sll        $t9, $t8, 2
    /* 633B0 800627B0 AFAE0060 */  sw         $t6, 0x60($sp)
    /* 633B4 800627B4 01F94021 */  addu       $t0, $t7, $t9
    /* 633B8 800627B8 0C018C35 */  jal        diClearScreen
    /* 633BC 800627BC 8D130000 */   lw        $s3, 0x0($t0)
    /* 633C0 800627C0 3C168009 */  lui        $s6, %hi(D_800937F0)
    /* 633C4 800627C4 26D637F0 */  addiu      $s6, $s6, %lo(D_800937F0)
    /* 633C8 800627C8 24090006 */  addiu      $t1, $zero, 0x6
    /* 633CC 800627CC 3C06800A */  lui        $a2, %hi(D_8009B540)
    /* 633D0 800627D0 AEC90000 */  sw         $t1, 0x0($s6)
    /* 633D4 800627D4 24C6B540 */  addiu      $a2, $a2, %lo(D_8009B540)
    /* 633D8 800627D8 240400DC */  addiu      $a0, $zero, 0xDC
    /* 633DC 800627DC 0C018BCD */  jal        diPrintAt
    /* 633E0 800627E0 240500D6 */   addiu     $a1, $zero, 0xD6
    /* 633E4 800627E4 AEC00000 */  sw         $zero, 0x0($s6)
    /* 633E8 800627E8 3C06800A */  lui        $a2, %hi(D_8009B54C)
    /* 633EC 800627EC 24C6B54C */  addiu      $a2, $a2, %lo(D_8009B54C)
    /* 633F0 800627F0 8E670014 */  lw         $a3, 0x14($s3)
    /* 633F4 800627F4 24040010 */  addiu      $a0, $zero, 0x10
    /* 633F8 800627F8 0C018BCD */  jal        diPrintAt
    /* 633FC 800627FC 24050018 */   addiu     $a1, $zero, 0x18
    /* 63400 80062800 3C06800A */  lui        $a2, %hi(D_8009B560)
    /* 63404 80062804 AEC00000 */  sw         $zero, 0x0($s6)
    /* 63408 80062808 24C6B560 */  addiu      $a2, $a2, %lo(D_8009B560)
    /* 6340C 8006280C 24040050 */  addiu      $a0, $zero, 0x50
    /* 63410 80062810 0C018BCD */  jal        diPrintAt
    /* 63414 80062814 240500DC */   addiu     $a1, $zero, 0xDC
    /* 63418 80062818 26620020 */  addiu      $v0, $s3, 0x20
    /* 6341C 8006281C 8C5100E4 */  lw         $s1, 0xE4($v0)
    /* 63420 80062820 8C5000FC */  lw         $s0, 0xFC($v0)
    /* 63424 80062824 8C5200D4 */  lw         $s2, 0xD4($v0)
    /* 63428 80062828 240E0003 */  addiu      $t6, $zero, 0x3
    /* 6342C 8006282C 3C06800A */  lui        $a2, %hi(D_8009B580)
    /* 63430 80062830 AECE0000 */  sw         $t6, 0x0($s6)
    /* 63434 80062834 24C6B580 */  addiu      $a2, $a2, %lo(D_8009B580)
    /* 63438 80062838 24040010 */  addiu      $a0, $zero, 0x10
    /* 6343C 8006283C 0C018BCD */  jal        diPrintAt
    /* 63440 80062840 24050024 */   addiu     $a1, $zero, 0x24
    /* 63444 80062844 3C06800A */  lui        $a2, %hi(D_8009B58C)
    /* 63448 80062848 24C6B58C */  addiu      $a2, $a2, %lo(D_8009B58C)
    /* 6344C 8006284C 240400C8 */  addiu      $a0, $zero, 0xC8
    /* 63450 80062850 0C018BCD */  jal        diPrintAt
    /* 63454 80062854 24050024 */   addiu     $a1, $zero, 0x24
    /* 63458 80062858 24180002 */  addiu      $t8, $zero, 0x2
    /* 6345C 8006285C 3C06800A */  lui        $a2, %hi(D_8009B59C)
    /* 63460 80062860 AED80000 */  sw         $t8, 0x0($s6)
    /* 63464 80062864 24C6B59C */  addiu      $a2, $a2, %lo(D_8009B59C)
    /* 63468 80062868 24040010 */  addiu      $a0, $zero, 0x10
    /* 6346C 8006286C 2405002A */  addiu      $a1, $zero, 0x2A
    /* 63470 80062870 00003825 */  or         $a3, $zero, $zero
    /* 63474 80062874 AFB00010 */  sw         $s0, 0x10($sp)
    /* 63478 80062878 0C018BCD */  jal        diPrintAt
    /* 6347C 8006287C AFB20014 */   sw        $s2, 0x14($sp)
    /* 63480 80062880 02202025 */  or         $a0, $s1, $zero
    /* 63484 80062884 27A50054 */  addiu      $a1, $sp, 0x54
    /* 63488 80062888 0C002F47 */  jal        dllFindByAddress
    /* 6348C 8006288C 27A60050 */   addiu     $a2, $sp, 0x50
    /* 63490 80062890 2401FFFF */  addiu      $at, $zero, -0x1
    /* 63494 80062894 10410010 */  beq        $v0, $at, .L800628D8
    /* 63498 80062898 00403825 */   or        $a3, $v0, $zero
    /* 6349C 8006289C 240F0005 */  addiu      $t7, $zero, 0x5
    /* 634A0 800628A0 3C06800A */  lui        $a2, %hi(D_8009B5AC)
    /* 634A4 800628A4 AECF0000 */  sw         $t7, 0x0($s6)
    /* 634A8 800628A8 24C6B5AC */  addiu      $a2, $a2, %lo(D_8009B5AC)
    /* 634AC 800628AC 240400C8 */  addiu      $a0, $zero, 0xC8
    /* 634B0 800628B0 0C018BCD */  jal        diPrintAt
    /* 634B4 800628B4 2405002A */   addiu     $a1, $zero, 0x2A
    /* 634B8 800628B8 3C06800A */  lui        $a2, %hi(D_8009B5B0)
    /* 634BC 800628BC 24C6B5B0 */  addiu      $a2, $a2, %lo(D_8009B5B0)
    /* 634C0 800628C0 240400F0 */  addiu      $a0, $zero, 0xF0
    /* 634C4 800628C4 2405002A */  addiu      $a1, $zero, 0x2A
    /* 634C8 800628C8 0C018BCD */  jal        diPrintAt
    /* 634CC 800628CC 8FA70054 */   lw        $a3, 0x54($sp)
    /* 634D0 800628D0 24190002 */  addiu      $t9, $zero, 0x2
    /* 634D4 800628D4 AED90000 */  sw         $t9, 0x0($s6)
  .L800628D8:
    /* 634D8 800628D8 24130030 */  addiu      $s3, $zero, 0x30
    /* 634DC 800628DC 1200005A */  beqz       $s0, .L80062A48
    /* 634E0 800628E0 24140001 */   addiu     $s4, $zero, 0x1
    /* 634E4 800628E4 2A81001C */  slti       $at, $s4, 0x1C
    /* 634E8 800628E8 10200057 */  beqz       $at, .L80062A48
    /* 634EC 800628EC 241527BD */   addiu     $s5, $zero, 0x27BD
    /* 634F0 800628F0 8E020000 */  lw         $v0, 0x0($s0)
  .L800628F4:
    /* 634F4 800628F4 3C01FC1F */  lui        $at, (0xFC1FFFFF >> 16)
    /* 634F8 800628F8 3421FFFF */  ori        $at, $at, (0xFC1FFFFF & 0xFFFF)
    /* 634FC 800628FC 00414024 */  and        $t0, $v0, $at
    /* 63500 80062900 3401F809 */  ori        $at, $zero, 0xF809
    /* 63504 80062904 15010004 */  bne        $t0, $at, .L80062918
    /* 63508 80062908 00021C02 */   srl       $v1, $v0, 16
    /* 6350C 8006290C 8E110004 */  lw         $s1, 0x4($s0)
    /* 63510 80062910 10000048 */  b          .L80062A34
    /* 63514 80062914 26100004 */   addiu     $s0, $s0, 0x4
  .L80062918:
    /* 63518 80062918 240103E0 */  addiu      $at, $zero, 0x3E0
    /* 6351C 8006291C 10610013 */  beq        $v1, $at, .L8006296C
    /* 63520 80062920 3059FFFF */   andi      $t9, $v0, 0xFFFF
    /* 63524 80062924 1075003F */  beq        $v1, $s5, .L80062A24
    /* 63528 80062928 3058FFFF */   andi      $t8, $v0, 0xFFFF
    /* 6352C 8006292C 34018FBF */  ori        $at, $zero, 0x8FBF
    /* 63530 80062930 10610009 */  beq        $v1, $at, .L80062958
    /* 63534 80062934 304DFFFF */   andi      $t5, $v0, 0xFFFF
    /* 63538 80062938 3401DFBF */  ori        $at, $zero, 0xDFBF
    /* 6353C 8006293C 1461003C */  bne        $v1, $at, .L80062A30
    /* 63540 80062940 3049FFFF */   andi      $t1, $v0, 0xFFFF
    /* 63544 80062944 00095082 */  srl        $t2, $t1, 2
    /* 63548 80062948 000A5880 */  sll        $t3, $t2, 2
    /* 6354C 8006294C 024B6021 */  addu       $t4, $s2, $t3
    /* 63550 80062950 10000037 */  b          .L80062A30
    /* 63554 80062954 8D910004 */   lw        $s1, 0x4($t4)
  .L80062958:
    /* 63558 80062958 000D7082 */  srl        $t6, $t5, 2
    /* 6355C 8006295C 000EC080 */  sll        $t8, $t6, 2
    /* 63560 80062960 02587821 */  addu       $t7, $s2, $t8
    /* 63564 80062964 10000032 */  b          .L80062A30
    /* 63568 80062968 8DF10000 */   lw        $s1, 0x0($t7)
  .L8006296C:
    /* 6356C 8006296C 24010008 */  addiu      $at, $zero, 0x8
    /* 63570 80062970 1721002F */  bne        $t9, $at, .L80062A30
    /* 63574 80062974 26080004 */   addiu     $t0, $s0, 0x4
    /* 63578 80062978 11000008 */  beqz       $t0, .L8006299C
    /* 6357C 8006297C 24040010 */   addiu     $a0, $zero, 0x10
    /* 63580 80062980 8E020004 */  lw         $v0, 0x4($s0)
    /* 63584 80062984 00024C02 */  srl        $t1, $v0, 16
    /* 63588 80062988 16A90004 */  bne        $s5, $t1, .L8006299C
    /* 6358C 8006298C 304AFFFF */   andi      $t2, $v0, 0xFFFF
    /* 63590 80062990 000A5882 */  srl        $t3, $t2, 2
    /* 63594 80062994 000B6080 */  sll        $t4, $t3, 2
    /* 63598 80062998 024C9021 */  addu       $s2, $s2, $t4
  .L8006299C:
    /* 6359C 8006299C 12200025 */  beqz       $s1, .L80062A34
    /* 635A0 800629A0 02208025 */   or        $s0, $s1, $zero
    /* 635A4 800629A4 3C06800A */  lui        $a2, %hi(D_8009B5B8)
    /* 635A8 800629A8 24C6B5B8 */  addiu      $a2, $a2, %lo(D_8009B5B8)
    /* 635AC 800629AC 02602825 */  or         $a1, $s3, $zero
    /* 635B0 800629B0 02803825 */  or         $a3, $s4, $zero
    /* 635B4 800629B4 AFB10010 */  sw         $s1, 0x10($sp)
    /* 635B8 800629B8 0C018BCD */  jal        diPrintAt
    /* 635BC 800629BC AFB20014 */   sw        $s2, 0x14($sp)
    /* 635C0 800629C0 02202025 */  or         $a0, $s1, $zero
    /* 635C4 800629C4 27A50054 */  addiu      $a1, $sp, 0x54
    /* 635C8 800629C8 0C002F47 */  jal        dllFindByAddress
    /* 635CC 800629CC 27A60050 */   addiu     $a2, $sp, 0x50
    /* 635D0 800629D0 2401FFFF */  addiu      $at, $zero, -0x1
    /* 635D4 800629D4 10410010 */  beq        $v0, $at, .L80062A18
    /* 635D8 800629D8 00403825 */   or        $a3, $v0, $zero
    /* 635DC 800629DC 240D0005 */  addiu      $t5, $zero, 0x5
    /* 635E0 800629E0 3C06800A */  lui        $a2, %hi(D_8009B5C8)
    /* 635E4 800629E4 AECD0000 */  sw         $t5, 0x0($s6)
    /* 635E8 800629E8 24C6B5C8 */  addiu      $a2, $a2, %lo(D_8009B5C8)
    /* 635EC 800629EC 240400C8 */  addiu      $a0, $zero, 0xC8
    /* 635F0 800629F0 0C018BCD */  jal        diPrintAt
    /* 635F4 800629F4 02602825 */   or        $a1, $s3, $zero
    /* 635F8 800629F8 3C06800A */  lui        $a2, %hi(D_8009B5CC)
    /* 635FC 800629FC 24C6B5CC */  addiu      $a2, $a2, %lo(D_8009B5CC)
    /* 63600 80062A00 240400F0 */  addiu      $a0, $zero, 0xF0
    /* 63604 80062A04 02602825 */  or         $a1, $s3, $zero
    /* 63608 80062A08 0C018BCD */  jal        diPrintAt
    /* 6360C 80062A0C 8FA70054 */   lw        $a3, 0x54($sp)
    /* 63610 80062A10 240E0002 */  addiu      $t6, $zero, 0x2
    /* 63614 80062A14 AECE0000 */  sw         $t6, 0x0($s6)
  .L80062A18:
    /* 63618 80062A18 26730006 */  addiu      $s3, $s3, 0x6
    /* 6361C 80062A1C 10000005 */  b          .L80062A34
    /* 63620 80062A20 26940001 */   addiu     $s4, $s4, 0x1
  .L80062A24:
    /* 63624 80062A24 00187882 */  srl        $t7, $t8, 2
    /* 63628 80062A28 000FC880 */  sll        $t9, $t7, 2
    /* 6362C 80062A2C 02599021 */  addu       $s2, $s2, $t9
  .L80062A30:
    /* 63630 80062A30 26100004 */  addiu      $s0, $s0, 0x4
  .L80062A34:
    /* 63634 80062A34 12000004 */  beqz       $s0, .L80062A48
    /* 63638 80062A38 8FA80060 */   lw        $t0, 0x60($sp)
    /* 6363C 80062A3C 0288082A */  slt        $at, $s4, $t0
    /* 63640 80062A40 5420FFAC */  bnel       $at, $zero, .L800628F4
    /* 63644 80062A44 8E020000 */   lw        $v0, 0x0($s0)
  .L80062A48:
    /* 63648 80062A48 3C10800C */  lui        $s0, %hi(D_800BFE10)
    /* 6364C 80062A4C 2610FE10 */  addiu      $s0, $s0, %lo(D_800BFE10)
  .L80062A50:
    /* 63650 80062A50 0C018AFF */  jal        diReadJoy
    /* 63654 80062A54 00000000 */   nop
    /* 63658 80062A58 96090000 */  lhu        $t1, 0x0($s0)
    /* 6365C 80062A5C 1120FFFC */  beqz       $t1, .L80062A50
    /* 63660 80062A60 00000000 */   nop
    /* 63664 80062A64 8FA40078 */  lw         $a0, 0x78($sp)
    /* 63668 80062A68 8FA5007C */  lw         $a1, 0x7C($sp)
    /* 6366C 80062A6C 0C018AAA */  jal        diShowFpuInfo
    /* 63670 80062A70 8FA60080 */   lw        $a2, 0x80($sp)
    /* 63674 80062A74 1000FFF6 */  b          .L80062A50
    /* 63678 80062A78 00000000 */   nop
    /* 6367C 80062A7C 00000000 */  nop
    /* 63680 80062A80 8FBF003C */  lw         $ra, 0x3C($sp)
    /* 63684 80062A84 8FB00020 */  lw         $s0, 0x20($sp)
    /* 63688 80062A88 8FB10024 */  lw         $s1, 0x24($sp)
    /* 6368C 80062A8C 8FB20028 */  lw         $s2, 0x28($sp)
    /* 63690 80062A90 8FB3002C */  lw         $s3, 0x2C($sp)
    /* 63694 80062A94 8FB40030 */  lw         $s4, 0x30($sp)
    /* 63698 80062A98 8FB50034 */  lw         $s5, 0x34($sp)
    /* 6369C 80062A9C 8FB60038 */  lw         $s6, 0x38($sp)
    /* 636A0 80062AA0 03E00008 */  jr         $ra
    /* 636A4 80062AA4 27BD0078 */   addiu     $sp, $sp, 0x78
endlabel diShowStackTrace

/* Third crash page, "FPU INFO". Its register dump is switched off ("diabled"). */
glabel diShowFpuInfo
    /* 636A8 80062AA8 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 636AC 80062AAC AFB30020 */  sw         $s3, 0x20($sp)
    /* 636B0 80062AB0 AFB2001C */  sw         $s2, 0x1C($sp)
    /* 636B4 80062AB4 AFB10018 */  sw         $s1, 0x18($sp)
    /* 636B8 80062AB8 00808825 */  or         $s1, $a0, $zero
    /* 636BC 80062ABC 00C09025 */  or         $s2, $a2, $zero
    /* 636C0 80062AC0 00A09825 */  or         $s3, $a1, $zero
    /* 636C4 80062AC4 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 636C8 80062AC8 AFB00014 */  sw         $s0, 0x14($sp)
    /* 636CC 80062ACC 00127080 */  sll        $t6, $s2, 2
    /* 636D0 80062AD0 022E7821 */  addu       $t7, $s1, $t6
    /* 636D4 80062AD4 0C018C35 */  jal        diClearScreen
    /* 636D8 80062AD8 8DF00000 */   lw        $s0, 0x0($t7)
    /* 636DC 80062ADC 24180006 */  addiu      $t8, $zero, 0x6
    /* 636E0 80062AE0 3C018009 */  lui        $at, %hi(D_800937F0)
    /* 636E4 80062AE4 3C06800A */  lui        $a2, %hi(D_8009B5D4)
    /* 636E8 80062AE8 AC3837F0 */  sw         $t8, %lo(D_800937F0)($at)
    /* 636EC 80062AEC 24C6B5D4 */  addiu      $a2, $a2, %lo(D_8009B5D4)
    /* 636F0 80062AF0 240400F4 */  addiu      $a0, $zero, 0xF4
    /* 636F4 80062AF4 0C018BCD */  jal        diPrintAt
    /* 636F8 80062AF8 240500D6 */   addiu     $a1, $zero, 0xD6
    /* 636FC 80062AFC 3C018009 */  lui        $at, %hi(D_800937F0)
    /* 63700 80062B00 AC2037F0 */  sw         $zero, %lo(D_800937F0)($at)
    /* 63704 80062B04 3C06800A */  lui        $a2, %hi(D_8009B5E0)
    /* 63708 80062B08 24C6B5E0 */  addiu      $a2, $a2, %lo(D_8009B5E0)
    /* 6370C 80062B0C 8E070014 */  lw         $a3, 0x14($s0)
    /* 63710 80062B10 24040010 */  addiu      $a0, $zero, 0x10
    /* 63714 80062B14 0C018BCD */  jal        diPrintAt
    /* 63718 80062B18 24050018 */   addiu     $a1, $zero, 0x18
    /* 6371C 80062B1C 24190003 */  addiu      $t9, $zero, 0x3
    /* 63720 80062B20 3C018009 */  lui        $at, %hi(D_800937F0)
    /* 63724 80062B24 AC3937F0 */  sw         $t9, %lo(D_800937F0)($at)
    /* 63728 80062B28 26020020 */  addiu      $v0, $s0, 0x20
    /* 6372C 80062B2C 8C47010C */  lw         $a3, 0x10C($v0)
    /* 63730 80062B30 3C06800A */  lui        $a2, %hi(D_8009B5F4)
    /* 63734 80062B34 24C6B5F4 */  addiu      $a2, $a2, %lo(D_8009B5F4)
    /* 63738 80062B38 AFA2002C */  sw         $v0, 0x2C($sp)
    /* 6373C 80062B3C 24040010 */  addiu      $a0, $zero, 0x10
    /* 63740 80062B40 0C018BCD */  jal        diPrintAt
    /* 63744 80062B44 24050022 */   addiu     $a1, $zero, 0x22
    /* 63748 80062B48 8FA2002C */  lw         $v0, 0x2C($sp)
    /* 6374C 80062B4C 3C108009 */  lui        $s0, %hi(D_800937F0)
    /* 63750 80062B50 3C078009 */  lui        $a3, %hi(D_800936C8)
    /* 63754 80062B54 261037F0 */  addiu      $s0, $s0, %lo(D_800937F0)
    /* 63758 80062B58 24E736C8 */  addiu      $a3, $a3, %lo(D_800936C8)
    /* 6375C 80062B5C 24040010 */  addiu      $a0, $zero, 0x10
    /* 63760 80062B60 24050028 */  addiu      $a1, $zero, 0x28
    /* 63764 80062B64 0C018BF0 */  jal        diPrintFlags
    /* 63768 80062B68 8C46010C */   lw        $a2, 0x10C($v0)
    /* 6376C 80062B6C 24080002 */  addiu      $t0, $zero, 0x2
    /* 63770 80062B70 3C06800A */  lui        $a2, %hi(D_8009B604)
    /* 63774 80062B74 AE080000 */  sw         $t0, 0x0($s0)
    /* 63778 80062B78 24C6B604 */  addiu      $a2, $a2, %lo(D_8009B604)
    /* 6377C 80062B7C 24040010 */  addiu      $a0, $zero, 0x10
    /* 63780 80062B80 0C018BCD */  jal        diPrintAt
    /* 63784 80062B84 24050032 */   addiu     $a1, $zero, 0x32
    /* 63788 80062B88 3C06800A */  lui        $a2, %hi(D_8009B620)
    /* 6378C 80062B8C AE000000 */  sw         $zero, 0x0($s0)
    /* 63790 80062B90 24C6B620 */  addiu      $a2, $a2, %lo(D_8009B620)
    /* 63794 80062B94 24040050 */  addiu      $a0, $zero, 0x50
    /* 63798 80062B98 0C018BCD */  jal        diPrintAt
    /* 6379C 80062B9C 240500DC */   addiu     $a1, $zero, 0xDC
    /* 637A0 80062BA0 3C10800C */  lui        $s0, %hi(D_800BFE10)
    /* 637A4 80062BA4 2610FE10 */  addiu      $s0, $s0, %lo(D_800BFE10)
  .L80062BA8:
    /* 637A8 80062BA8 0C018AFF */  jal        diReadJoy
    /* 637AC 80062BAC 00000000 */   nop
    /* 637B0 80062BB0 96090000 */  lhu        $t1, 0x0($s0)
    /* 637B4 80062BB4 1120FFFC */  beqz       $t1, .L80062BA8
    /* 637B8 80062BB8 00000000 */   nop
    /* 637BC 80062BBC 02202025 */  or         $a0, $s1, $zero
    /* 637C0 80062BC0 02602825 */  or         $a1, $s3, $zero
    /* 637C4 80062BC4 0C018895 */  jal        diShowCpuInfo
    /* 637C8 80062BC8 02403025 */   or        $a2, $s2, $zero
    /* 637CC 80062BCC 1000FFF6 */  b          .L80062BA8
    /* 637D0 80062BD0 00000000 */   nop
    /* 637D4 80062BD4 00000000 */  nop
    /* 637D8 80062BD8 00000000 */  nop
    /* 637DC 80062BDC 00000000 */  nop
    /* 637E0 80062BE0 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 637E4 80062BE4 8FB00014 */  lw         $s0, 0x14($sp)
    /* 637E8 80062BE8 8FB10018 */  lw         $s1, 0x18($sp)
    /* 637EC 80062BEC 8FB2001C */  lw         $s2, 0x1C($sp)
    /* 637F0 80062BF0 8FB30020 */  lw         $s3, 0x20($sp)
    /* 637F4 80062BF4 03E00008 */  jr         $ra
    /* 637F8 80062BF8 27BD0038 */   addiu     $sp, $sp, 0x38
endlabel diShowFpuInfo

/* Reads the controller while a crash screen is shown. */
glabel diReadJoy
    /* 637FC 80062BFC 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 63800 80062C00 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 63804 80062C04 3C04800C */  lui        $a0, %hi(D_800BFDE0)
    /* 63808 80062C08 0C01F63D */  jal        osContGetReadData
    /* 6380C 80062C0C 2484FDE0 */   addiu     $a0, $a0, %lo(D_800BFDE0)
    /* 63810 80062C10 3C04800C */  lui        $a0, %hi(D_800BFDC8)
    /* 63814 80062C14 0C01F61C */  jal        osContStartReadData
    /* 63818 80062C18 2484FDC8 */   addiu     $a0, $a0, %lo(D_800BFDC8)
    /* 6381C 80062C1C 3C02800C */  lui        $v0, %hi(D_800BFDE0)
    /* 63820 80062C20 3C0E800C */  lui        $t6, %hi(D_800BFDF8)
    /* 63824 80062C24 95CEFDF8 */  lhu        $t6, %lo(D_800BFDF8)($t6)
    /* 63828 80062C28 9442FDE0 */  lhu        $v0, %lo(D_800BFDE0)($v0)
    /* 6382C 80062C2C 3C03800C */  lui        $v1, %hi(D_800BFDE6)
    /* 63830 80062C30 3C08800C */  lui        $t0, %hi(D_800BFDFE)
    /* 63834 80062C34 9508FDFE */  lhu        $t0, %lo(D_800BFDFE)($t0)
    /* 63838 80062C38 9463FDE6 */  lhu        $v1, %lo(D_800BFDE6)($v1)
    /* 6383C 80062C3C 3C04800C */  lui        $a0, %hi(D_800BFDEC)
    /* 63840 80062C40 3C0C800C */  lui        $t4, %hi(D_800BFE04)
    /* 63844 80062C44 3C05800C */  lui        $a1, %hi(D_800BFDF2)
    /* 63848 80062C48 3C18800C */  lui        $t8, %hi(D_800BFE0A)
    /* 6384C 80062C4C 9718FE0A */  lhu        $t8, %lo(D_800BFE0A)($t8)
    /* 63850 80062C50 94A5FDF2 */  lhu        $a1, %lo(D_800BFDF2)($a1)
    /* 63854 80062C54 958CFE04 */  lhu        $t4, %lo(D_800BFE04)($t4)
    /* 63858 80062C58 9484FDEC */  lhu        $a0, %lo(D_800BFDEC)($a0)
    /* 6385C 80062C5C 004E7826 */  xor        $t7, $v0, $t6
    /* 63860 80062C60 3C01800C */  lui        $at, %hi(D_800BFE10)
    /* 63864 80062C64 004FC824 */  and        $t9, $v0, $t7
    /* 63868 80062C68 A439FE10 */  sh         $t9, %lo(D_800BFE10)($at)
    /* 6386C 80062C6C 00684826 */  xor        $t1, $v1, $t0
    /* 63870 80062C70 00695824 */  and        $t3, $v1, $t1
    /* 63874 80062C74 00B8C826 */  xor        $t9, $a1, $t8
    /* 63878 80062C78 008C6826 */  xor        $t5, $a0, $t4
    /* 6387C 80062C7C 00B94824 */  and        $t1, $a1, $t9
    /* 63880 80062C80 008D7824 */  and        $t7, $a0, $t5
    /* 63884 80062C84 3C04800C */  lui        $a0, %hi(D_800BFDE0)
    /* 63888 80062C88 3C05800C */  lui        $a1, %hi(D_800BFDF8)
    /* 6388C 80062C8C A42FFE14 */  sh         $t7, %lo(D_800BFE14)($at)
    /* 63890 80062C90 A429FE16 */  sh         $t1, %lo(D_800BFE16)($at)
    /* 63894 80062C94 A42BFE12 */  sh         $t3, %lo(D_800BFE12)($at)
    /* 63898 80062C98 24A5FDF8 */  addiu      $a1, $a1, %lo(D_800BFDF8)
    /* 6389C 80062C9C 2484FDE0 */  addiu      $a0, $a0, %lo(D_800BFDE0)
    /* 638A0 80062CA0 0C01F140 */  jal        bcopy
    /* 638A4 80062CA4 24060018 */   addiu     $a2, $zero, 0x18
    /* 638A8 80062CA8 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 638AC 80062CAC 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 638B0 80062CB0 03E00008 */  jr         $ra
    /* 638B4 80062CB4 00000000 */   nop
endlabel diReadJoy

/* Prepares the crash screen by video mode and clears it. */
glabel diScreenInit
    /* 638B8 80062CB8 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 638BC 80062CBC AFBF001C */  sw         $ra, 0x1C($sp)
    /* 638C0 80062CC0 AFB10018 */  sw         $s1, 0x18($sp)
    /* 638C4 80062CC4 AFB00014 */  sw         $s0, 0x14($sp)
    /* 638C8 80062CC8 3C018009 */  lui        $at, %hi(D_800937F0)
    /* 638CC 80062CCC 0C017598 */  jal        viGetMode
    /* 638D0 80062CD0 AC2037F0 */   sw        $zero, %lo(D_800937F0)($at)
    /* 638D4 80062CD4 28410004 */  slti       $at, $v0, 0x4
    /* 638D8 80062CD8 14200009 */  bnez       $at, .L80062D00
    /* 638DC 80062CDC 00000000 */   nop
    /* 638E0 80062CE0 0C017598 */  jal        viGetMode
    /* 638E4 80062CE4 00000000 */   nop
    /* 638E8 80062CE8 28410007 */  slti       $at, $v0, 0x7
    /* 638EC 80062CEC 10200004 */  beqz       $at, .L80062D00
    /* 638F0 80062CF0 240E0001 */   addiu     $t6, $zero, 0x1
    /* 638F4 80062CF4 3C018009 */  lui        $at, %hi(D_800937F4)
    /* 638F8 80062CF8 10000003 */  b          .L80062D08
    /* 638FC 80062CFC AC2E37F4 */   sw        $t6, %lo(D_800937F4)($at)
  .L80062D00:
    /* 63900 80062D00 3C018009 */  lui        $at, %hi(D_800937F4)
    /* 63904 80062D04 AC2037F4 */  sw         $zero, %lo(D_800937F4)($at)
  .L80062D08:
    /* 63908 80062D08 00008025 */  or         $s0, $zero, $zero
    /* 6390C 80062D0C 24110064 */  addiu      $s1, $zero, 0x64
  .L80062D10:
    /* 63910 80062D10 0C018C35 */  jal        diClearScreen
    /* 63914 80062D14 00000000 */   nop
    /* 63918 80062D18 26100001 */  addiu      $s0, $s0, 0x1
    /* 6391C 80062D1C 1611FFFC */  bne        $s0, $s1, .L80062D10
    /* 63920 80062D20 00000000 */   nop
    /* 63924 80062D24 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 63928 80062D28 8FB00014 */  lw         $s0, 0x14($sp)
    /* 6392C 80062D2C 8FB10018 */  lw         $s1, 0x18($sp)
    /* 63930 80062D30 03E00008 */  jr         $ra
    /* 63934 80062D34 27BD0020 */   addiu     $sp, $sp, 0x20
endlabel diScreenInit

/* Draws a letter of the crash screen into the picture buffer. */
glabel diDrawChar
    /* 63938 80062D38 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 6393C 80062D3C AFB00018 */  sw         $s0, 0x18($sp)
    /* 63940 80062D40 00C08025 */  or         $s0, $a2, $zero
    /* 63944 80062D44 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 63948 80062D48 AFA40020 */  sw         $a0, 0x20($sp)
    /* 6394C 80062D4C AFA50024 */  sw         $a1, 0x24($sp)
    /* 63950 80062D50 0C0175B2 */  jal        viGetSize
    /* 63954 80062D54 00000000 */   nop
    /* 63958 80062D58 8FAE0024 */  lw         $t6, 0x24($sp)
    /* 6395C 80062D5C 304BFFFF */  andi       $t3, $v0, 0xFFFF
    /* 63960 80062D60 8FB80020 */  lw         $t8, 0x20($sp)
    /* 63964 80062D64 01CB0019 */  multu      $t6, $t3
    /* 63968 80062D68 3C0E800C */  lui        $t6, %hi(D_800BCCAC)
    /* 6396C 80062D6C 8DCECCAC */  lw         $t6, %lo(D_800BCCAC)($t6)
    /* 63970 80062D70 3C0C8009 */  lui        $t4, %hi(D_800937F4)
    /* 63974 80062D74 258C37F4 */  addiu      $t4, $t4, %lo(D_800937F4)
    /* 63978 80062D78 240A0004 */  addiu      $t2, $zero, 0x4
    /* 6397C 80062D7C 00007812 */  mflo       $t7
    /* 63980 80062D80 01F8C821 */  addu       $t9, $t7, $t8
    /* 63984 80062D84 3C0F8009 */  lui        $t7, %hi(D_800937F0)
    /* 63988 80062D88 8DEF37F0 */  lw         $t7, %lo(D_800937F0)($t7)
    /* 6398C 80062D8C 00196840 */  sll        $t5, $t9, 1
    /* 63990 80062D90 3C198009 */  lui        $t9, %hi(D_800933C4)
    /* 63994 80062D94 273933C4 */  addiu      $t9, $t9, %lo(D_800933C4)
    /* 63998 80062D98 000FC0C0 */  sll        $t8, $t7, 3
    /* 6399C 80062D9C 03193021 */  addu       $a2, $t8, $t9
    /* 639A0 80062DA0 01AE4021 */  addu       $t0, $t5, $t6
  .L80062DA4:
    /* 639A4 80062DA4 8D8D0000 */  lw         $t5, 0x0($t4)
    /* 639A8 80062DA8 24070001 */  addiu      $a3, $zero, 0x1
    /* 639AC 80062DAC 000B4840 */  sll        $t1, $t3, 1
    /* 639B0 80062DB0 51A00003 */  beql       $t5, $zero, .L80062DC0
    /* 639B4 80062DB4 00E01025 */   or        $v0, $a3, $zero
    /* 639B8 80062DB8 24070002 */  addiu      $a3, $zero, 0x2
    /* 639BC 80062DBC 00E01025 */  or         $v0, $a3, $zero
  .L80062DC0:
    /* 639C0 80062DC0 10E00014 */  beqz       $a3, .L80062E14
    /* 639C4 80062DC4 24E7FFFF */   addiu     $a3, $a3, -0x1
  .L80062DC8:
    /* 639C8 80062DC8 92050000 */  lbu        $a1, 0x0($s0)
    /* 639CC 80062DCC 01001025 */  or         $v0, $t0, $zero
    /* 639D0 80062DD0 01094021 */  addu       $t0, $t0, $t1
    /* 639D4 80062DD4 10A0000C */  beqz       $a1, .L80062E08
  .L80062DD8:
    /* 639D8 80062DD8 30AE0003 */   andi      $t6, $a1, 0x3
    /* 639DC 80062DDC 000E7840 */  sll        $t7, $t6, 1
    /* 639E0 80062DE0 00CF2021 */  addu       $a0, $a2, $t7
    /* 639E4 80062DE4 94980000 */  lhu        $t8, 0x0($a0)
    /* 639E8 80062DE8 00052882 */  srl        $a1, $a1, 2
    /* 639EC 80062DEC 30AD00FF */  andi       $t5, $a1, 0xFF
    /* 639F0 80062DF0 A4580000 */  sh         $t8, 0x0($v0)
    /* 639F4 80062DF4 94990000 */  lhu        $t9, 0x0($a0)
    /* 639F8 80062DF8 24420004 */  addiu      $v0, $v0, 0x4
    /* 639FC 80062DFC 01A02825 */  or         $a1, $t5, $zero
    /* 63A00 80062E00 15A0FFF5 */  bnez       $t5, .L80062DD8
    /* 63A04 80062E04 A459FFFE */   sh        $t9, -0x2($v0)
  .L80062E08:
    /* 63A08 80062E08 00E01025 */  or         $v0, $a3, $zero
    /* 63A0C 80062E0C 14E0FFEE */  bnez       $a3, .L80062DC8
    /* 63A10 80062E10 24E7FFFF */   addiu     $a3, $a3, -0x1
  .L80062E14:
    /* 63A14 80062E14 01401025 */  or         $v0, $t2, $zero
    /* 63A18 80062E18 26100001 */  addiu      $s0, $s0, 0x1
    /* 63A1C 80062E1C 1540FFE1 */  bnez       $t2, .L80062DA4
    /* 63A20 80062E20 254AFFFF */   addiu     $t2, $t2, -0x1
    /* 63A24 80062E24 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 63A28 80062E28 8FB00018 */  lw         $s0, 0x18($sp)
    /* 63A2C 80062E2C 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 63A30 80062E30 03E00008 */  jr         $ra
    /* 63A34 80062E34 00000000 */   nop
endlabel diDrawChar

/* Draws a text on the crash screen, with tab and line feed. */
glabel diDrawText
    /* 63A38 80062E38 27BDFFC8 */  addiu      $sp, $sp, -0x38
    /* 63A3C 80062E3C AFB20020 */  sw         $s2, 0x20($sp)
    /* 63A40 80062E40 AFB1001C */  sw         $s1, 0x1C($sp)
    /* 63A44 80062E44 AFB00018 */  sw         $s0, 0x18($sp)
    /* 63A48 80062E48 00808025 */  or         $s0, $a0, $zero
    /* 63A4C 80062E4C 00C08825 */  or         $s1, $a2, $zero
    /* 63A50 80062E50 00A09025 */  or         $s2, $a1, $zero
    /* 63A54 80062E54 AFBF0034 */  sw         $ra, 0x34($sp)
    /* 63A58 80062E58 AFB60030 */  sw         $s6, 0x30($sp)
    /* 63A5C 80062E5C AFB5002C */  sw         $s5, 0x2C($sp)
    /* 63A60 80062E60 AFB40028 */  sw         $s4, 0x28($sp)
    /* 63A64 80062E64 AFB30024 */  sw         $s3, 0x24($sp)
    /* 63A68 80062E68 92270000 */  lbu        $a3, 0x0($s1)
    /* 63A6C 80062E6C 3C158009 */  lui        $s5, %hi(D_80093200)
    /* 63A70 80062E70 26B53200 */  addiu      $s5, $s5, %lo(D_80093200)
    /* 63A74 80062E74 10E00023 */  beqz       $a3, .L80062F04
    /* 63A78 80062E78 24160005 */   addiu     $s6, $zero, 0x5
    /* 63A7C 80062E7C 24140009 */  addiu      $s4, $zero, 0x9
    /* 63A80 80062E80 2413000A */  addiu      $s3, $zero, 0xA
    /* 63A84 80062E84 30E200FF */  andi       $v0, $a3, 0xFF
  .L80062E88:
    /* 63A88 80062E88 16620004 */  bne        $s3, $v0, .L80062E9C
    /* 63A8C 80062E8C 26310001 */   addiu     $s1, $s1, 0x1
    /* 63A90 80062E90 26520006 */  addiu      $s2, $s2, 0x6
    /* 63A94 80062E94 10000018 */  b          .L80062EF8
    /* 63A98 80062E98 24100020 */   addiu     $s0, $zero, 0x20
  .L80062E9C:
    /* 63A9C 80062E9C 16820005 */  bne        $s4, $v0, .L80062EB4
    /* 63AA0 80062EA0 28410021 */   slti      $at, $v0, 0x21
    /* 63AA4 80062EA4 320E000F */  andi       $t6, $s0, 0xF
    /* 63AA8 80062EA8 020E8023 */  subu       $s0, $s0, $t6
    /* 63AAC 80062EAC 10000012 */  b          .L80062EF8
    /* 63AB0 80062EB0 26100010 */   addiu     $s0, $s0, 0x10
  .L80062EB4:
    /* 63AB4 80062EB4 50200004 */  beql       $at, $zero, .L80062EC8
    /* 63AB8 80062EB8 28410021 */   slti      $at, $v0, 0x21
    /* 63ABC 80062EBC 1000000E */  b          .L80062EF8
    /* 63AC0 80062EC0 26100004 */   addiu     $s0, $s0, 0x4
    /* 63AC4 80062EC4 28410021 */  slti       $at, $v0, 0x21
  .L80062EC8:
    /* 63AC8 80062EC8 1420000B */  bnez       $at, .L80062EF8
    /* 63ACC 80062ECC 2841007B */   slti      $at, $v0, 0x7B
    /* 63AD0 80062ED0 5020000A */  beql       $at, $zero, .L80062EFC
    /* 63AD4 80062ED4 92270000 */   lbu       $a3, 0x0($s1)
    /* 63AD8 80062ED8 00560019 */  multu      $v0, $s6
    /* 63ADC 80062EDC 02002025 */  or         $a0, $s0, $zero
    /* 63AE0 80062EE0 02402825 */  or         $a1, $s2, $zero
    /* 63AE4 80062EE4 00007812 */  mflo       $t7
    /* 63AE8 80062EE8 02AF3021 */  addu       $a2, $s5, $t7
    /* 63AEC 80062EEC 0C018B4E */  jal        diDrawChar
    /* 63AF0 80062EF0 24C6FF5B */   addiu     $a2, $a2, -0xA5
    /* 63AF4 80062EF4 26100008 */  addiu      $s0, $s0, 0x8
  .L80062EF8:
    /* 63AF8 80062EF8 92270000 */  lbu        $a3, 0x0($s1)
  .L80062EFC:
    /* 63AFC 80062EFC 54E0FFE2 */  bnel       $a3, $zero, .L80062E88
    /* 63B00 80062F00 30E200FF */   andi      $v0, $a3, 0xFF
  .L80062F04:
    /* 63B04 80062F04 0C01F7EC */  jal        osWritebackDCacheAll
    /* 63B08 80062F08 00000000 */   nop
    /* 63B0C 80062F0C 8FBF0034 */  lw         $ra, 0x34($sp)
    /* 63B10 80062F10 8FB00018 */  lw         $s0, 0x18($sp)
    /* 63B14 80062F14 8FB1001C */  lw         $s1, 0x1C($sp)
    /* 63B18 80062F18 8FB20020 */  lw         $s2, 0x20($sp)
    /* 63B1C 80062F1C 8FB30024 */  lw         $s3, 0x24($sp)
    /* 63B20 80062F20 8FB40028 */  lw         $s4, 0x28($sp)
    /* 63B24 80062F24 8FB5002C */  lw         $s5, 0x2C($sp)
    /* 63B28 80062F28 8FB60030 */  lw         $s6, 0x30($sp)
    /* 63B2C 80062F2C 03E00008 */  jr         $ra
    /* 63B30 80062F30 27BD0038 */   addiu     $sp, $sp, 0x38
endlabel diDrawText

/* Formatted text at a position of the crash screen. */
glabel diPrintAt
    /* 63B34 80062F34 27BDFEE0 */  addiu      $sp, $sp, -0x120
    /* 63B38 80062F38 AFA7012C */  sw         $a3, 0x12C($sp)
    /* 63B3C 80062F3C 00A03825 */  or         $a3, $a1, $zero
    /* 63B40 80062F40 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 63B44 80062F44 AFA40120 */  sw         $a0, 0x120($sp)
    /* 63B48 80062F48 AFA50124 */  sw         $a1, 0x124($sp)
    /* 63B4C 80062F4C AFA60128 */  sw         $a2, 0x128($sp)
    /* 63B50 80062F50 27A4001C */  addiu      $a0, $sp, 0x1C
    /* 63B54 80062F54 8FA50128 */  lw         $a1, 0x128($sp)
    /* 63B58 80062F58 27A6012C */  addiu      $a2, $sp, 0x12C
    /* 63B5C 80062F5C 0C017DC3 */  jal        vsprintf
    /* 63B60 80062F60 AFA70124 */   sw        $a3, 0x124($sp)
    /* 63B64 80062F64 3C028009 */  lui        $v0, %hi(D_800937F4)
    /* 63B68 80062F68 8C4237F4 */  lw         $v0, %lo(D_800937F4)($v0)
    /* 63B6C 80062F6C 8FA70124 */  lw         $a3, 0x124($sp)
    /* 63B70 80062F70 24010001 */  addiu      $at, $zero, 0x1
    /* 63B74 80062F74 1040000B */  beqz       $v0, .L80062FA4
    /* 63B78 80062F78 8FA40120 */   lw        $a0, 0x120($sp)
    /* 63B7C 80062F7C 54410004 */  bnel       $v0, $at, .L80062F90
    /* 63B80 80062F80 24E7FF98 */   addiu     $a3, $a3, -0x68
    /* 63B84 80062F84 10000002 */  b          .L80062F90
    /* 63B88 80062F88 24E7FFF8 */   addiu     $a3, $a3, -0x8
    /* 63B8C 80062F8C 24E7FF98 */  addiu      $a3, $a3, -0x68
  .L80062F90:
    /* 63B90 80062F90 04E00007 */  bltz       $a3, .L80062FB0
    /* 63B94 80062F94 28E10074 */   slti      $at, $a3, 0x74
    /* 63B98 80062F98 10200005 */  beqz       $at, .L80062FB0
    /* 63B9C 80062F9C 00077040 */   sll       $t6, $a3, 1
    /* 63BA0 80062FA0 01C03825 */  or         $a3, $t6, $zero
  .L80062FA4:
    /* 63BA4 80062FA4 00E02825 */  or         $a1, $a3, $zero
    /* 63BA8 80062FA8 0C018B8E */  jal        diDrawText
    /* 63BAC 80062FAC 27A6001C */   addiu     $a2, $sp, 0x1C
  .L80062FB0:
    /* 63BB0 80062FB0 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 63BB4 80062FB4 27BD0120 */  addiu      $sp, $sp, 0x120
    /* 63BB8 80062FB8 03E00008 */  jr         $ra
    /* 63BBC 80062FBC 00000000 */   nop
endlabel diPrintAt

/* Prints the names of the bits that are set in a register. */
glabel diPrintFlags
    /* 63BC0 80062FC0 27BDFEC0 */  addiu      $sp, $sp, -0x140
    /* 63BC4 80062FC4 AFB50028 */  sw         $s5, 0x28($sp)
    /* 63BC8 80062FC8 AFB10018 */  sw         $s1, 0x18($sp)
    /* 63BCC 80062FCC AFB00014 */  sw         $s0, 0x14($sp)
    /* 63BD0 80062FD0 00E08025 */  or         $s0, $a3, $zero
    /* 63BD4 80062FD4 27B10038 */  addiu      $s1, $sp, 0x38
    /* 63BD8 80062FD8 00C0A825 */  or         $s5, $a2, $zero
    /* 63BDC 80062FDC AFBF002C */  sw         $ra, 0x2C($sp)
    /* 63BE0 80062FE0 AFB40024 */  sw         $s4, 0x24($sp)
    /* 63BE4 80062FE4 AFB30020 */  sw         $s3, 0x20($sp)
    /* 63BE8 80062FE8 AFB2001C */  sw         $s2, 0x1C($sp)
    /* 63BEC 80062FEC AFA40140 */  sw         $a0, 0x140($sp)
    /* 63BF0 80062FF0 AFA50144 */  sw         $a1, 0x144($sp)
    /* 63BF4 80062FF4 3C05800A */  lui        $a1, %hi(D_8009B640)
    /* 63BF8 80062FF8 24120001 */  addiu      $s2, $zero, 0x1
    /* 63BFC 80062FFC 24A5B640 */  addiu      $a1, $a1, %lo(D_8009B640)
    /* 63C00 80063000 0C017DB7 */  jal        sprintf
    /* 63C04 80063004 02202025 */   or        $a0, $s1, $zero
    /* 63C08 80063008 0C02041F */  jal        strlen
    /* 63C0C 8006300C 02202025 */   or        $a0, $s1, $zero
    /* 63C10 80063010 8E030000 */  lw         $v1, 0x0($s0)
    /* 63C14 80063014 3C14800A */  lui        $s4, %hi(D_8009B644)
    /* 63C18 80063018 00403025 */  or         $a2, $v0, $zero
    /* 63C1C 8006301C 1060001A */  beqz       $v1, .L80063088
    /* 63C20 80063020 2694B644 */   addiu     $s4, $s4, %lo(D_8009B644)
    /* 63C24 80063024 3C13800A */  lui        $s3, %hi(D_8009B648)
    /* 63C28 80063028 2673B648 */  addiu      $s3, $s3, %lo(D_8009B648)
    /* 63C2C 8006302C 8E0E0004 */  lw         $t6, 0x4($s0)
  .L80063030:
    /* 63C30 80063030 00757824 */  and        $t7, $v1, $s5
    /* 63C34 80063034 55CF0011 */  bnel       $t6, $t7, .L8006307C
    /* 63C38 80063038 8E03000C */   lw        $v1, 0xC($s0)
    /* 63C3C 8006303C 12400003 */  beqz       $s2, .L8006304C
    /* 63C40 80063040 02262021 */   addu      $a0, $s1, $a2
    /* 63C44 80063044 10000003 */  b          .L80063054
    /* 63C48 80063048 00009025 */   or        $s2, $zero, $zero
  .L8006304C:
    /* 63C4C 8006304C 0C017DB7 */  jal        sprintf
    /* 63C50 80063050 02802825 */   or        $a1, $s4, $zero
  .L80063054:
    /* 63C54 80063054 0C02041F */  jal        strlen
    /* 63C58 80063058 02202025 */   or        $a0, $s1, $zero
    /* 63C5C 8006305C 02222021 */  addu       $a0, $s1, $v0
    /* 63C60 80063060 02602825 */  or         $a1, $s3, $zero
    /* 63C64 80063064 0C017DB7 */  jal        sprintf
    /* 63C68 80063068 8E060008 */   lw        $a2, 0x8($s0)
    /* 63C6C 8006306C 0C02041F */  jal        strlen
    /* 63C70 80063070 02202025 */   or        $a0, $s1, $zero
    /* 63C74 80063074 00403025 */  or         $a2, $v0, $zero
    /* 63C78 80063078 8E03000C */  lw         $v1, 0xC($s0)
  .L8006307C:
    /* 63C7C 8006307C 2610000C */  addiu      $s0, $s0, 0xC
    /* 63C80 80063080 5460FFEB */  bnel       $v1, $zero, .L80063030
    /* 63C84 80063084 8E0E0004 */   lw        $t6, 0x4($s0)
  .L80063088:
    /* 63C88 80063088 3C05800A */  lui        $a1, %hi(D_8009B64C)
    /* 63C8C 8006308C 24A5B64C */  addiu      $a1, $a1, %lo(D_8009B64C)
    /* 63C90 80063090 0C017DB7 */  jal        sprintf
    /* 63C94 80063094 02262021 */   addu      $a0, $s1, $a2
    /* 63C98 80063098 0C02041F */  jal        strlen
    /* 63C9C 8006309C 02202025 */   or        $a0, $s1, $zero
    /* 63CA0 800630A0 8FA40140 */  lw         $a0, 0x140($sp)
    /* 63CA4 800630A4 8FA50144 */  lw         $a1, 0x144($sp)
    /* 63CA8 800630A8 0C018BCD */  jal        diPrintAt
    /* 63CAC 800630AC 02203025 */   or        $a2, $s1, $zero
    /* 63CB0 800630B0 8FBF002C */  lw         $ra, 0x2C($sp)
    /* 63CB4 800630B4 8FB00014 */  lw         $s0, 0x14($sp)
    /* 63CB8 800630B8 8FB10018 */  lw         $s1, 0x18($sp)
    /* 63CBC 800630BC 8FB2001C */  lw         $s2, 0x1C($sp)
    /* 63CC0 800630C0 8FB30020 */  lw         $s3, 0x20($sp)
    /* 63CC4 800630C4 8FB40024 */  lw         $s4, 0x24($sp)
    /* 63CC8 800630C8 8FB50028 */  lw         $s5, 0x28($sp)
    /* 63CCC 800630CC 03E00008 */  jr         $ra
    /* 63CD0 800630D0 27BD0140 */   addiu     $sp, $sp, 0x140
endlabel diPrintFlags

/* writes black to the whole frame buffer */
glabel diClearScreen
    /* 63CD4 800630D4 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 63CD8 800630D8 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 63CDC 800630DC 0C0175B2 */  jal        viGetSize
    /* 63CE0 800630E0 00000000 */   nop
    /* 63CE4 800630E4 00027C02 */  srl        $t7, $v0, 16
    /* 63CE8 800630E8 31F8FFFF */  andi       $t8, $t7, 0xFFFF
    /* 63CEC 800630EC 304EFFFF */  andi       $t6, $v0, 0xFFFF
    /* 63CF0 800630F0 01D80019 */  multu      $t6, $t8
    /* 63CF4 800630F4 3C03800C */  lui        $v1, %hi(D_800BCCAC)
    /* 63CF8 800630F8 8C63CCAC */  lw         $v1, %lo(D_800BCCAC)($v1)
    /* 63CFC 800630FC 00002812 */  mflo       $a1
    /* 63D00 80063100 24A4FFFF */  addiu      $a0, $a1, -0x1
    /* 63D04 80063104 10A00005 */  beqz       $a1, .L8006311C
  .L80063108:
    /* 63D08 80063108 00801025 */   or        $v0, $a0, $zero
    /* 63D0C 8006310C A4600000 */  sh         $zero, 0x0($v1)
    /* 63D10 80063110 24630002 */  addiu      $v1, $v1, 0x2
    /* 63D14 80063114 1480FFFC */  bnez       $a0, .L80063108
    /* 63D18 80063118 2484FFFF */   addiu     $a0, $a0, -0x1
  .L8006311C:
    /* 63D1C 8006311C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 63D20 80063120 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 63D24 80063124 03E00008 */  jr         $ra
    /* 63D28 80063128 00000000 */   nop
endlabel diClearScreen

/* Keeps the last ten steps (kind and address) for the crash screen. */
glabel diRecordStep
    /* 63D2C 8006312C 3C068009 */  lui        $a2, %hi(D_80093808)
    /* 63D30 80063130 24C63808 */  addiu      $a2, $a2, %lo(D_80093808)
    /* 63D34 80063134 90CE0000 */  lbu        $t6, 0x0($a2)
    /* 63D38 80063138 300200FF */  andi       $v0, $zero, 0xFF
    /* 63D3C 8006313C 2841000A */  slti       $at, $v0, 0xA
    /* 63D40 80063140 15C00012 */  bnez       $t6, .L8006318C
    /* 63D44 80063144 24090001 */   addiu     $t1, $zero, 0x1
    /* 63D48 80063148 1020000F */  beqz       $at, .L80063188
    /* 63D4C 8006314C A0C00000 */   sb        $zero, 0x0($a2)
    /* 63D50 80063150 3C08800C */  lui        $t0, %hi(D_800BFE40)
    /* 63D54 80063154 3C07800C */  lui        $a3, %hi(D_800BFE18)
    /* 63D58 80063158 24E7FE18 */  addiu      $a3, $a3, %lo(D_800BFE18)
    /* 63D5C 8006315C 2508FE40 */  addiu      $t0, $t0, %lo(D_800BFE40)
  .L80063160:
    /* 63D60 80063160 00021880 */  sll        $v1, $v0, 2
    /* 63D64 80063164 24590001 */  addiu      $t9, $v0, 0x1
    /* 63D68 80063168 00E37821 */  addu       $t7, $a3, $v1
    /* 63D6C 8006316C 332200FF */  andi       $v0, $t9, 0xFF
    /* 63D70 80063170 ADE00000 */  sw         $zero, 0x0($t7)
    /* 63D74 80063174 0103C021 */  addu       $t8, $t0, $v1
    /* 63D78 80063178 2841000A */  slti       $at, $v0, 0xA
    /* 63D7C 8006317C AF000000 */  sw         $zero, 0x0($t8)
    /* 63D80 80063180 1420FFF7 */  bnez       $at, .L80063160
    /* 63D84 80063184 A0D90000 */   sb        $t9, 0x0($a2)
  .L80063188:
    /* 63D88 80063188 A0C90000 */  sb         $t1, 0x0($a2)
  .L8006318C:
    /* 63D8C 8006318C 3C038009 */  lui        $v1, %hi(D_80093804)
    /* 63D90 80063190 24633804 */  addiu      $v1, $v1, %lo(D_80093804)
    /* 63D94 80063194 906A0000 */  lbu        $t2, 0x0($v1)
    /* 63D98 80063198 3C07800C */  lui        $a3, %hi(D_800BFE18)
    /* 63D9C 8006319C 3C08800C */  lui        $t0, %hi(D_800BFE40)
    /* 63DA0 800631A0 254B0001 */  addiu      $t3, $t2, 0x1
    /* 63DA4 800631A4 316200FF */  andi       $v0, $t3, 0xFF
    /* 63DA8 800631A8 2401000A */  addiu      $at, $zero, 0xA
    /* 63DAC 800631AC 2508FE40 */  addiu      $t0, $t0, %lo(D_800BFE40)
    /* 63DB0 800631B0 24E7FE18 */  addiu      $a3, $a3, %lo(D_800BFE18)
    /* 63DB4 800631B4 14410003 */  bne        $v0, $at, .L800631C4
    /* 63DB8 800631B8 A06B0000 */   sb        $t3, 0x0($v1)
    /* 63DBC 800631BC A0600000 */  sb         $zero, 0x0($v1)
    /* 63DC0 800631C0 300200FF */  andi       $v0, $zero, 0xFF
  .L800631C4:
    /* 63DC4 800631C4 00021880 */  sll        $v1, $v0, 2
    /* 63DC8 800631C8 00E36021 */  addu       $t4, $a3, $v1
    /* 63DCC 800631CC AD840000 */  sw         $a0, 0x0($t4)
    /* 63DD0 800631D0 01036821 */  addu       $t5, $t0, $v1
    /* 63DD4 800631D4 ADA50000 */  sw         $a1, 0x0($t5)
    /* 63DD8 800631D8 03E00008 */  jr         $ra
    /* 63DDC 800631DC 00000000 */   nop
endlabel diRecordStep

/* walks through the ten recorded steps without doing anything */
glabel diEmptyStepLoop
    /* 63DE0 800631E0 3C038009 */  lui        $v1, %hi(D_80093804)
    /* 63DE4 800631E4 90633804 */  lbu        $v1, %lo(D_80093804)($v1)
    /* 63DE8 800631E8 2406000A */  addiu      $a2, $zero, 0xA
    /* 63DEC 800631EC 3C0F800C */  lui        $t7, %hi(D_800BFE18)
    /* 63DF0 800631F0 24620001 */  addiu      $v0, $v1, 0x1
    /* 63DF4 800631F4 14460002 */  bne        $v0, $a2, .L80063200
    /* 63DF8 800631F8 25EFFE18 */   addiu     $t7, $t7, %lo(D_800BFE18)
    /* 63DFC 800631FC 00001025 */  or         $v0, $zero, $zero
  .L80063200:
    /* 63E00 80063200 00027080 */  sll        $t6, $v0, 2
    /* 63E04 80063204 01CF2821 */  addu       $a1, $t6, $t7
    /* 63E08 80063208 24420001 */  addiu      $v0, $v0, 0x1
    /* 63E0C 8006320C 14460004 */  bne        $v0, $a2, .L80063220
    /* 63E10 80063210 24A50004 */   addiu     $a1, $a1, 0x4
    /* 63E14 80063214 3C05800C */  lui        $a1, %hi(D_800BFE18)
    /* 63E18 80063218 24A5FE18 */  addiu      $a1, $a1, %lo(D_800BFE18)
    /* 63E1C 8006321C 00001025 */  or         $v0, $zero, $zero
  .L80063220:
    /* 63E20 80063220 24040002 */  addiu      $a0, $zero, 0x2
    /* 63E24 80063224 24420001 */  addiu      $v0, $v0, 0x1
  .L80063228:
    /* 63E28 80063228 14460004 */  bne        $v0, $a2, .L8006323C
    /* 63E2C 8006322C 24A50004 */   addiu     $a1, $a1, 0x4
    /* 63E30 80063230 3C05800C */  lui        $a1, %hi(D_800BFE18)
    /* 63E34 80063234 24A5FE18 */  addiu      $a1, $a1, %lo(D_800BFE18)
    /* 63E38 80063238 00001025 */  or         $v0, $zero, $zero
  .L8006323C:
    /* 63E3C 8006323C 24420001 */  addiu      $v0, $v0, 0x1
    /* 63E40 80063240 14460004 */  bne        $v0, $a2, .L80063254
    /* 63E44 80063244 24A50004 */   addiu     $a1, $a1, 0x4
    /* 63E48 80063248 3C05800C */  lui        $a1, %hi(D_800BFE18)
    /* 63E4C 8006324C 24A5FE18 */  addiu      $a1, $a1, %lo(D_800BFE18)
    /* 63E50 80063250 00001025 */  or         $v0, $zero, $zero
  .L80063254:
    /* 63E54 80063254 24420001 */  addiu      $v0, $v0, 0x1
    /* 63E58 80063258 14460004 */  bne        $v0, $a2, .L8006326C
    /* 63E5C 8006325C 24A50004 */   addiu     $a1, $a1, 0x4
    /* 63E60 80063260 3C05800C */  lui        $a1, %hi(D_800BFE18)
    /* 63E64 80063264 24A5FE18 */  addiu      $a1, $a1, %lo(D_800BFE18)
    /* 63E68 80063268 00001025 */  or         $v0, $zero, $zero
  .L8006326C:
    /* 63E6C 8006326C 24420001 */  addiu      $v0, $v0, 0x1
    /* 63E70 80063270 14460004 */  bne        $v0, $a2, .L80063284
    /* 63E74 80063274 24A50004 */   addiu     $a1, $a1, 0x4
    /* 63E78 80063278 3C05800C */  lui        $a1, %hi(D_800BFE18)
    /* 63E7C 8006327C 24A5FE18 */  addiu      $a1, $a1, %lo(D_800BFE18)
    /* 63E80 80063280 00001025 */  or         $v0, $zero, $zero
  .L80063284:
    /* 63E84 80063284 24840004 */  addiu      $a0, $a0, 0x4
    /* 63E88 80063288 5486FFE7 */  bnel       $a0, $a2, .L80063228
    /* 63E8C 8006328C 24420001 */   addiu     $v0, $v0, 0x1
    /* 63E90 80063290 03E00008 */  jr         $ra
    /* 63E94 80063294 00000000 */   nop
endlabel diEmptyStepLoop
    /* 63E98 80063298 00000000 */  nop
    /* 63E9C 8006329C 00000000 */  nop
