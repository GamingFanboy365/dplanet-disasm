.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel osViBlack
    /* 7F390 8007E790 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 7F394 8007E794 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 7F398 8007E798 AFA40028 */  sw         $a0, 0x28($sp)
    /* 7F39C 8007E79C 0C01FE90 */  jal        __osDisableInt
    /* 7F3A0 8007E7A0 AFB00018 */   sw        $s0, 0x18($sp)
    /* 7F3A4 8007E7A4 93AE002B */  lbu        $t6, 0x2B($sp)
    /* 7F3A8 8007E7A8 00408025 */  or         $s0, $v0, $zero
    /* 7F3AC 8007E7AC 11C00007 */  beqz       $t6, .L8007E7CC
    /* 7F3B0 8007E7B0 00000000 */   nop
    /* 7F3B4 8007E7B4 3C0F8009 */  lui        $t7, %hi(__osViNext)
    /* 7F3B8 8007E7B8 8DEF7EC4 */  lw         $t7, %lo(__osViNext)($t7)
    /* 7F3BC 8007E7BC 95F80000 */  lhu        $t8, 0x0($t7)
    /* 7F3C0 8007E7C0 37190020 */  ori        $t9, $t8, 0x20
    /* 7F3C4 8007E7C4 10000007 */  b          .L8007E7E4
    /* 7F3C8 8007E7C8 A5F90000 */   sh        $t9, 0x0($t7)
  .L8007E7CC:
    /* 7F3CC 8007E7CC 3C088009 */  lui        $t0, %hi(__osViNext)
    /* 7F3D0 8007E7D0 8D087EC4 */  lw         $t0, %lo(__osViNext)($t0)
    /* 7F3D4 8007E7D4 2401FFDF */  addiu      $at, $zero, -0x21
    /* 7F3D8 8007E7D8 95090000 */  lhu        $t1, 0x0($t0)
    /* 7F3DC 8007E7DC 01215024 */  and        $t2, $t1, $at
    /* 7F3E0 8007E7E0 A50A0000 */  sh         $t2, 0x0($t0)
  .L8007E7E4:
    /* 7F3E4 8007E7E4 0C01FEAC */  jal        __osRestoreInt
    /* 7F3E8 8007E7E8 02002025 */   or        $a0, $s0, $zero
    /* 7F3EC 8007E7EC 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 7F3F0 8007E7F0 8FB00018 */  lw         $s0, 0x18($sp)
    /* 7F3F4 8007E7F4 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 7F3F8 8007E7F8 03E00008 */  jr         $ra
    /* 7F3FC 8007E7FC 00000000 */   nop
endlabel osViBlack

glabel osViSwapBuffer
    /* 7F400 8007E800 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 7F404 8007E804 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7F408 8007E808 0C01FE90 */  jal        __osDisableInt
    /* 7F40C 8007E80C AFA40020 */   sw        $a0, 0x20($sp)
    /* 7F410 8007E810 3C0F8009 */  lui        $t7, %hi(__osViNext)
    /* 7F414 8007E814 8DEF7EC4 */  lw         $t7, %lo(__osViNext)($t7)
    /* 7F418 8007E818 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 7F41C 8007E81C AFA2001C */  sw         $v0, 0x1C($sp)
    /* 7F420 8007E820 3C188009 */  lui        $t8, %hi(__osViNext)
    /* 7F424 8007E824 ADEE0004 */  sw         $t6, 0x4($t7)
    /* 7F428 8007E828 8F187EC4 */  lw         $t8, %lo(__osViNext)($t8)
    /* 7F42C 8007E82C 97190000 */  lhu        $t9, 0x0($t8)
    /* 7F430 8007E830 37280010 */  ori        $t0, $t9, 0x10
    /* 7F434 8007E834 A7080000 */  sh         $t0, 0x0($t8)
    /* 7F438 8007E838 0C01FEAC */  jal        __osRestoreInt
    /* 7F43C 8007E83C 8FA4001C */   lw        $a0, 0x1C($sp)
    /* 7F440 8007E840 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7F444 8007E844 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 7F448 8007E848 03E00008 */  jr         $ra
    /* 7F44C 8007E84C 00000000 */   nop
endlabel osViSwapBuffer

glabel __osGetActiveQueue
    /* 7F450 8007E850 3C028009 */  lui        $v0, %hi(__osActiveQueue)
    /* 7F454 8007E854 03E00008 */  jr         $ra
    /* 7F458 8007E858 8C427EDC */   lw        $v0, %lo(__osActiveQueue)($v0)
endlabel __osGetActiveQueue
    /* 7F45C 8007E85C 00000000 */  nop
