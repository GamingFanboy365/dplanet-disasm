.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel osRecvMesg
    /* 7DF00 8007D300 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 7DF04 8007D304 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 7DF08 8007D308 AFA40028 */  sw         $a0, 0x28($sp)
    /* 7DF0C 8007D30C AFA5002C */  sw         $a1, 0x2C($sp)
    /* 7DF10 8007D310 AFA60030 */  sw         $a2, 0x30($sp)
    /* 7DF14 8007D314 AFB10018 */  sw         $s1, 0x18($sp)
    /* 7DF18 8007D318 0C01FE90 */  jal        __osDisableInt
    /* 7DF1C 8007D31C AFB00014 */   sw        $s0, 0x14($sp)
    /* 7DF20 8007D320 8FAE0028 */  lw         $t6, 0x28($sp)
    /* 7DF24 8007D324 00408025 */  or         $s0, $v0, $zero
    /* 7DF28 8007D328 8DCF0008 */  lw         $t7, 0x8($t6)
    /* 7DF2C 8007D32C 15E00012 */  bnez       $t7, .L8007D378
    /* 7DF30 8007D330 00000000 */   nop
  .L8007D334:
    /* 7DF34 8007D334 8FB80030 */  lw         $t8, 0x30($sp)
    /* 7DF38 8007D338 17000005 */  bnez       $t8, .L8007D350
    /* 7DF3C 8007D33C 00000000 */   nop
    /* 7DF40 8007D340 0C01FEAC */  jal        __osRestoreInt
    /* 7DF44 8007D344 02002025 */   or        $a0, $s0, $zero
    /* 7DF48 8007D348 10000036 */  b          .L8007D424
    /* 7DF4C 8007D34C 2402FFFF */   addiu     $v0, $zero, -0x1
  .L8007D350:
    /* 7DF50 8007D350 3C088009 */  lui        $t0, %hi(D_80097EE0)
    /* 7DF54 8007D354 8D087EE0 */  lw         $t0, %lo(D_80097EE0)($t0)
    /* 7DF58 8007D358 24190008 */  addiu      $t9, $zero, 0x8
    /* 7DF5C 8007D35C A5190010 */  sh         $t9, 0x10($t0)
    /* 7DF60 8007D360 0C0202C7 */  jal        __osEnqueueAndYield
    /* 7DF64 8007D364 8FA40028 */   lw        $a0, 0x28($sp)
    /* 7DF68 8007D368 8FA90028 */  lw         $t1, 0x28($sp)
    /* 7DF6C 8007D36C 8D2A0008 */  lw         $t2, 0x8($t1)
    /* 7DF70 8007D370 1140FFF0 */  beqz       $t2, .L8007D334
    /* 7DF74 8007D374 00000000 */   nop
  .L8007D378:
    /* 7DF78 8007D378 8FAB002C */  lw         $t3, 0x2C($sp)
    /* 7DF7C 8007D37C 11600008 */  beqz       $t3, .L8007D3A0
    /* 7DF80 8007D380 00000000 */   nop
    /* 7DF84 8007D384 8FAC0028 */  lw         $t4, 0x28($sp)
    /* 7DF88 8007D388 8D8E000C */  lw         $t6, 0xC($t4)
    /* 7DF8C 8007D38C 8D8D0014 */  lw         $t5, 0x14($t4)
    /* 7DF90 8007D390 000E7880 */  sll        $t7, $t6, 2
    /* 7DF94 8007D394 01AFC021 */  addu       $t8, $t5, $t7
    /* 7DF98 8007D398 8F190000 */  lw         $t9, 0x0($t8)
    /* 7DF9C 8007D39C AD790000 */  sw         $t9, 0x0($t3)
  .L8007D3A0:
    /* 7DFA0 8007D3A0 8FA80028 */  lw         $t0, 0x28($sp)
    /* 7DFA4 8007D3A4 8D09000C */  lw         $t1, 0xC($t0)
    /* 7DFA8 8007D3A8 8D0C0010 */  lw         $t4, 0x10($t0)
    /* 7DFAC 8007D3AC 252A0001 */  addiu      $t2, $t1, 0x1
    /* 7DFB0 8007D3B0 014C001A */  div        $zero, $t2, $t4
    /* 7DFB4 8007D3B4 00007010 */  mfhi       $t6
    /* 7DFB8 8007D3B8 AD0E000C */  sw         $t6, 0xC($t0)
    /* 7DFBC 8007D3BC 8FAD0028 */  lw         $t5, 0x28($sp)
    /* 7DFC0 8007D3C0 15800002 */  bnez       $t4, .L8007D3CC
    /* 7DFC4 8007D3C4 00000000 */   nop
    /* 7DFC8 8007D3C8 0007000D */  break      7
  .L8007D3CC:
    /* 7DFCC 8007D3CC 2401FFFF */  addiu      $at, $zero, -0x1
    /* 7DFD0 8007D3D0 15810004 */  bne        $t4, $at, .L8007D3E4
    /* 7DFD4 8007D3D4 3C018000 */   lui       $at, (0x80000000 >> 16)
    /* 7DFD8 8007D3D8 15410002 */  bne        $t2, $at, .L8007D3E4
    /* 7DFDC 8007D3DC 00000000 */   nop
    /* 7DFE0 8007D3E0 0006000D */  break      6
  .L8007D3E4:
    /* 7DFE4 8007D3E4 8DAF0008 */  lw         $t7, 0x8($t5)
    /* 7DFE8 8007D3E8 25F8FFFF */  addiu      $t8, $t7, -0x1
    /* 7DFEC 8007D3EC ADB80008 */  sw         $t8, 0x8($t5)
    /* 7DFF0 8007D3F0 8FB90028 */  lw         $t9, 0x28($sp)
    /* 7DFF4 8007D3F4 8F2B0004 */  lw         $t3, 0x4($t9)
    /* 7DFF8 8007D3F8 8D690000 */  lw         $t1, 0x0($t3)
    /* 7DFFC 8007D3FC 11200006 */  beqz       $t1, .L8007D418
    /* 7E000 8007D400 00000000 */   nop
    /* 7E004 8007D404 0C020319 */  jal        __osPopThread
    /* 7E008 8007D408 27240004 */   addiu     $a0, $t9, 0x4
    /* 7E00C 8007D40C 00408825 */  or         $s1, $v0, $zero
    /* 7E010 8007D410 0C01F350 */  jal        osStartThread
    /* 7E014 8007D414 02202025 */   or        $a0, $s1, $zero
  .L8007D418:
    /* 7E018 8007D418 0C01FEAC */  jal        __osRestoreInt
    /* 7E01C 8007D41C 02002025 */   or        $a0, $s0, $zero
    /* 7E020 8007D420 00001025 */  or         $v0, $zero, $zero
  .L8007D424:
    /* 7E024 8007D424 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 7E028 8007D428 8FB00014 */  lw         $s0, 0x14($sp)
    /* 7E02C 8007D42C 8FB10018 */  lw         $s1, 0x18($sp)
    /* 7E030 8007D430 03E00008 */  jr         $ra
    /* 7E034 8007D434 27BD0028 */   addiu     $sp, $sp, 0x28
endlabel osRecvMesg
    /* 7E038 8007D438 00000000 */  nop
    /* 7E03C 8007D43C 00000000 */  nop
