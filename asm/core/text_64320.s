.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* marks the link to the debugging computer as busy */
glabel diCommLock
    /* 64320 80063720 3C028009 */  lui        $v0, %hi(D_800938A8)
    /* 64324 80063724 244238A8 */  addiu      $v0, $v0, %lo(D_800938A8)
    /* 64328 80063728 AFA40000 */  sw         $a0, 0x0($sp)
    /* 6432C 8006372C 904E0000 */  lbu        $t6, 0x0($v0)
    /* 64330 80063730 240F0001 */  addiu      $t7, $zero, 0x1
    /* 64334 80063734 15C00002 */  bnez       $t6, .L80063740
    /* 64338 80063738 00000000 */   nop
    /* 6433C 8006373C A04F0000 */  sb         $t7, 0x0($v0)
  .L80063740:
    /* 64340 80063740 03E00008 */  jr         $ra
    /* 64344 80063744 00000000 */   nop
endlabel diCommLock

/* marks the link to the debugging computer as free */
glabel diCommUnlock
    /* 64348 80063748 3C028009 */  lui        $v0, %hi(D_800938A8)
    /* 6434C 8006374C 244238A8 */  addiu      $v0, $v0, %lo(D_800938A8)
    /* 64350 80063750 AFA40000 */  sw         $a0, 0x0($sp)
    /* 64354 80063754 904E0000 */  lbu        $t6, 0x0($v0)
    /* 64358 80063758 11C00002 */  beqz       $t6, .L80063764
    /* 6435C 8006375C 00000000 */   nop
    /* 64360 80063760 A0400000 */  sb         $zero, 0x0($v0)
  .L80063764:
    /* 64364 80063764 03E00008 */  jr         $ra
    /* 64368 80063768 00000000 */   nop
endlabel diCommUnlock

/* sends bytes with osWriteHost */
glabel diCommWrite
    /* 6436C 8006376C 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 64370 80063770 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 64374 80063774 AFA40018 */  sw         $a0, 0x18($sp)
    /* 64378 80063778 AFA5001C */  sw         $a1, 0x1C($sp)
    /* 6437C 8006377C 8FA40018 */  lw         $a0, 0x18($sp)
    /* 64380 80063780 0C0203BC */  jal        osWritebackDCache
    /* 64384 80063784 8FA5001C */   lw        $a1, 0x1C($sp)
    /* 64388 80063788 8FA40018 */  lw         $a0, 0x18($sp)
    /* 6438C 8006378C 0C02043C */  jal        osWriteHost
    /* 64390 80063790 8FA5001C */   lw        $a1, 0x1C($sp)
    /* 64394 80063794 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 64398 80063798 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 6439C 8006379C 03E00008 */  jr         $ra
    /* 643A0 800637A0 00000000 */   nop
endlabel diCommWrite

/* receives bytes with osReadHost */
glabel diCommRead
    /* 643A4 800637A4 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 643A8 800637A8 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 643AC 800637AC AFA40018 */  sw         $a0, 0x18($sp)
    /* 643B0 800637B0 AFA5001C */  sw         $a1, 0x1C($sp)
    /* 643B4 800637B4 8FA40018 */  lw         $a0, 0x18($sp)
    /* 643B8 800637B8 0C01F440 */  jal        osInvalDCache
    /* 643BC 800637BC 8FA5001C */   lw        $a1, 0x1C($sp)
    /* 643C0 800637C0 8FA40018 */  lw         $a0, 0x18($sp)
    /* 643C4 800637C4 0C0204A8 */  jal        osReadHost
    /* 643C8 800637C8 8FA5001C */   lw        $a1, 0x1C($sp)
    /* 643CC 800637CC 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 643D0 800637D0 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 643D4 800637D4 03E00008 */  jr         $ra
    /* 643D8 800637D8 00000000 */   nop
endlabel diCommRead

/* sends one word */
glabel diCommWriteWord
    /* 643DC 800637DC 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 643E0 800637E0 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 643E4 800637E4 AFA40018 */  sw         $a0, 0x18($sp)
    /* 643E8 800637E8 27A40018 */  addiu      $a0, $sp, 0x18
    /* 643EC 800637EC 0C018DDB */  jal        diCommWrite
    /* 643F0 800637F0 24050004 */   addiu     $a1, $zero, 0x4
    /* 643F4 800637F4 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 643F8 800637F8 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 643FC 800637FC 03E00008 */  jr         $ra
    /* 64400 80063800 00000000 */   nop
endlabel diCommWriteWord

/* sends a command number and remembers the last five */
glabel diCommWriteCommand
    /* 64404 80063804 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 64408 80063808 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 6440C 8006380C 3C0E8009 */  lui        $t6, %hi(D_800938A0)
    /* 64410 80063810 8DCE38A0 */  lw         $t6, %lo(D_800938A0)($t6)
    /* 64414 80063814 3C018009 */  lui        $at, %hi(D_800938A4)
    /* 64418 80063818 3C0F8009 */  lui        $t7, %hi(D_8009389C)
    /* 6441C 8006381C AC2E38A4 */  sw         $t6, %lo(D_800938A4)($at)
    /* 64420 80063820 8DEF389C */  lw         $t7, %lo(D_8009389C)($t7)
    /* 64424 80063824 3C188009 */  lui        $t8, %hi(D_80093898)
    /* 64428 80063828 3C198009 */  lui        $t9, %hi(D_80093894)
    /* 6442C 8006382C AC2F38A0 */  sw         $t7, %lo(D_800938A0)($at)
    /* 64430 80063830 8F183898 */  lw         $t8, %lo(D_80093898)($t8)
    /* 64434 80063834 3C018009 */  lui        $at, %hi(D_8009389C)
    /* 64438 80063838 AC38389C */  sw         $t8, %lo(D_8009389C)($at)
    /* 6443C 8006383C 8F393894 */  lw         $t9, %lo(D_80093894)($t9)
    /* 64440 80063840 AC243894 */  sw         $a0, %lo(D_80093894)($at)
    /* 64444 80063844 0C018DF7 */  jal        diCommWriteWord
    /* 64448 80063848 AC393898 */   sw        $t9, %lo(D_80093898)($at)
    /* 6444C 8006384C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 64450 80063850 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 64454 80063854 03E00008 */  jr         $ra
    /* 64458 80063858 00000000 */   nop
endlabel diCommWriteCommand

/* returns 0 */
glabel diCommReturnZero
    /* 6445C 8006385C 00001025 */  or         $v0, $zero, $zero
    /* 64460 80063860 03E00008 */  jr         $ra
    /* 64464 80063864 00000000 */   nop
endlabel diCommReturnZero

/* Named by its own debug string. */
glabel diCommGameCrashed
    /* 64468 80063868 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 6446C 8006386C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 64470 80063870 AFA40020 */  sw         $a0, 0x20($sp)
    /* 64474 80063874 AFA50024 */  sw         $a1, 0x24($sp)
    /* 64478 80063878 240E002E */  addiu      $t6, $zero, 0x2E
    /* 6447C 8006387C 3C04800A */  lui        $a0, %hi(D_8009B7B4)
    /* 64480 80063880 AFAE001C */  sw         $t6, 0x1C($sp)
    /* 64484 80063884 0C018DC8 */  jal        diCommLock
    /* 64488 80063888 2484B7B4 */   addiu     $a0, $a0, %lo(D_8009B7B4)
    /* 6448C 8006388C 27A4001C */  addiu      $a0, $sp, 0x1C
    /* 64490 80063890 0C018DDB */  jal        diCommWrite
    /* 64494 80063894 24050004 */   addiu     $a1, $zero, 0x4
    /* 64498 80063898 27A40020 */  addiu      $a0, $sp, 0x20
    /* 6449C 8006389C 0C018DDB */  jal        diCommWrite
    /* 644A0 800638A0 24050004 */   addiu     $a1, $zero, 0x4
    /* 644A4 800638A4 27A40024 */  addiu      $a0, $sp, 0x24
    /* 644A8 800638A8 0C018DDB */  jal        diCommWrite
    /* 644AC 800638AC 24050004 */   addiu     $a1, $zero, 0x4
    /* 644B0 800638B0 3C04800A */  lui        $a0, %hi(D_8009B7C8)
    /* 644B4 800638B4 0C018DD2 */  jal        diCommUnlock
    /* 644B8 800638B8 2484B7C8 */   addiu     $a0, $a0, %lo(D_8009B7C8)
    /* 644BC 800638BC 00001025 */  or         $v0, $zero, $zero
    /* 644C0 800638C0 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 644C4 800638C4 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 644C8 800638C8 03E00008 */  jr         $ra
    /* 644CC 800638CC 00000000 */   nop
endlabel diCommGameCrashed

/* Named by its own debug string. */
glabel diCommDebugTick
    /* 644D0 800638D0 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 644D4 800638D4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 644D8 800638D8 3C04800A */  lui        $a0, %hi(D_8009B7DC)
    /* 644DC 800638DC 0C018DC8 */  jal        diCommLock
    /* 644E0 800638E0 2484B7DC */   addiu     $a0, $a0, %lo(D_8009B7DC)
    /* 644E4 800638E4 0C018E01 */  jal        diCommWriteCommand
    /* 644E8 800638E8 24040084 */   addiu     $a0, $zero, 0x84
    /* 644EC 800638EC 27A40024 */  addiu      $a0, $sp, 0x24
    /* 644F0 800638F0 0C018DE9 */  jal        diCommRead
    /* 644F4 800638F4 24050004 */   addiu     $a1, $zero, 0x4
    /* 644F8 800638F8 8FAE0024 */  lw         $t6, 0x24($sp)
    /* 644FC 800638FC 2DC10006 */  sltiu      $at, $t6, 0x6
    /* 64500 80063900 1020001E */  beqz       $at, .L8006397C
    /* 64504 80063904 000E7080 */   sll       $t6, $t6, 2
    /* 64508 80063908 3C01800A */  lui        $at, %hi(jtbl_8009B7FC)
    /* 6450C 8006390C 002E0821 */  addu       $at, $at, $t6
    /* 64510 80063910 8C2EB7FC */  lw         $t6, %lo(jtbl_8009B7FC)($at)
    /* 64514 80063914 01C00008 */  jr         $t6
    /* 64518 80063918 00000000 */   nop
  jlabel .L8006391C
    /* 6451C 8006391C 27A40020 */  addiu      $a0, $sp, 0x20
    /* 64520 80063920 0C018DE9 */  jal        diCommRead
    /* 64524 80063924 24050004 */   addiu     $a1, $zero, 0x4
    /* 64528 80063928 27A4001C */  addiu      $a0, $sp, 0x1C
    /* 6452C 8006392C 0C018DE9 */  jal        diCommRead
    /* 64530 80063930 24050004 */   addiu     $a1, $zero, 0x4
    /* 64534 80063934 8FA40020 */  lw         $a0, 0x20($sp)
    /* 64538 80063938 0C018DDB */  jal        diCommWrite
    /* 6453C 8006393C 8FA5001C */   lw        $a1, 0x1C($sp)
    /* 64540 80063940 1000000E */  b          .L8006397C
    /* 64544 80063944 00000000 */   nop
  jlabel .L80063948
    /* 64548 80063948 27A40020 */  addiu      $a0, $sp, 0x20
    /* 6454C 8006394C 0C018DE9 */  jal        diCommRead
    /* 64550 80063950 24050004 */   addiu     $a1, $zero, 0x4
    /* 64554 80063954 27A4001C */  addiu      $a0, $sp, 0x1C
    /* 64558 80063958 0C018DE9 */  jal        diCommRead
    /* 6455C 8006395C 24050004 */   addiu     $a1, $zero, 0x4
    /* 64560 80063960 8FA40020 */  lw         $a0, 0x20($sp)
    /* 64564 80063964 0C018DE9 */  jal        diCommRead
    /* 64568 80063968 8FA5001C */   lw        $a1, 0x1C($sp)
    /* 6456C 8006396C 10000003 */  b          .L8006397C
    /* 64570 80063970 00000000 */   nop
  jlabel .L80063974
    /* 64574 80063974 0C0187CC */  jal        diCommSetOn
    /* 64578 80063978 00002025 */   or        $a0, $zero, $zero
  jlabel .L8006397C
    /* 6457C 8006397C 3C04800A */  lui        $a0, %hi(D_8009B7EC)
    /* 64580 80063980 0C018DD2 */  jal        diCommUnlock
    /* 64584 80063984 2484B7EC */   addiu     $a0, $a0, %lo(D_8009B7EC)
    /* 64588 80063988 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 6458C 8006398C 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 64590 80063990 03E00008 */  jr         $ra
    /* 64594 80063994 00000000 */   nop
endlabel diCommDebugTick
    /* 64598 80063998 00000000 */  nop
    /* 6459C 8006399C 00000000 */  nop
