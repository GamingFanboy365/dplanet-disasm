.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel osSpTaskYielded
    /* 7FBC0 8007EFC0 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 7FBC4 8007EFC4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7FBC8 8007EFC8 0C020AA0 */  jal        __osSpGetStatus
    /* 7FBCC 8007EFCC AFA40020 */   sw        $a0, 0x20($sp)
    /* 7FBD0 8007EFD0 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 7FBD4 8007EFD4 8FAE001C */  lw         $t6, 0x1C($sp)
    /* 7FBD8 8007EFD8 31CF0100 */  andi       $t7, $t6, 0x100
    /* 7FBDC 8007EFDC 11E00004 */  beqz       $t7, .L8007EFF0
    /* 7FBE0 8007EFE0 00000000 */   nop
    /* 7FBE4 8007EFE4 24180001 */  addiu      $t8, $zero, 0x1
    /* 7FBE8 8007EFE8 10000002 */  b          .L8007EFF4
    /* 7FBEC 8007EFEC AFB80018 */   sw        $t8, 0x18($sp)
  .L8007EFF0:
    /* 7FBF0 8007EFF0 AFA00018 */  sw         $zero, 0x18($sp)
  .L8007EFF4:
    /* 7FBF4 8007EFF4 8FB9001C */  lw         $t9, 0x1C($sp)
    /* 7FBF8 8007EFF8 33280080 */  andi       $t0, $t9, 0x80
    /* 7FBFC 8007EFFC 1100000B */  beqz       $t0, .L8007F02C
    /* 7FC00 8007F000 00000000 */   nop
    /* 7FC04 8007F004 8FA90020 */  lw         $t1, 0x20($sp)
    /* 7FC08 8007F008 8FAB0018 */  lw         $t3, 0x18($sp)
    /* 7FC0C 8007F00C 2401FFFD */  addiu      $at, $zero, -0x3
    /* 7FC10 8007F010 8D2A0004 */  lw         $t2, 0x4($t1)
    /* 7FC14 8007F014 014B6025 */  or         $t4, $t2, $t3
    /* 7FC18 8007F018 AD2C0004 */  sw         $t4, 0x4($t1)
    /* 7FC1C 8007F01C 8FAD0020 */  lw         $t5, 0x20($sp)
    /* 7FC20 8007F020 8DAE0004 */  lw         $t6, 0x4($t5)
    /* 7FC24 8007F024 01C17824 */  and        $t7, $t6, $at
    /* 7FC28 8007F028 ADAF0004 */  sw         $t7, 0x4($t5)
  .L8007F02C:
    /* 7FC2C 8007F02C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7FC30 8007F030 8FA20018 */  lw         $v0, 0x18($sp)
    /* 7FC34 8007F034 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 7FC38 8007F038 03E00008 */  jr         $ra
    /* 7FC3C 8007F03C 00000000 */   nop
endlabel osSpTaskYielded

glabel osViGetCurrentFramebuffer
    /* 7FC40 8007F040 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 7FC44 8007F044 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 7FC48 8007F048 0C01FE90 */  jal        __osDisableInt
    /* 7FC4C 8007F04C AFB00018 */   sw        $s0, 0x18($sp)
    /* 7FC50 8007F050 3C0E8009 */  lui        $t6, %hi(__osViCurr)
    /* 7FC54 8007F054 8DCE7EC0 */  lw         $t6, %lo(__osViCurr)($t6)
    /* 7FC58 8007F058 00408025 */  or         $s0, $v0, $zero
    /* 7FC5C 8007F05C 02002025 */  or         $a0, $s0, $zero
    /* 7FC60 8007F060 8DCF0004 */  lw         $t7, 0x4($t6)
    /* 7FC64 8007F064 0C01FEAC */  jal        __osRestoreInt
    /* 7FC68 8007F068 AFAF0020 */   sw        $t7, 0x20($sp)
    /* 7FC6C 8007F06C 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 7FC70 8007F070 8FA20020 */  lw         $v0, 0x20($sp)
    /* 7FC74 8007F074 8FB00018 */  lw         $s0, 0x18($sp)
    /* 7FC78 8007F078 03E00008 */  jr         $ra
    /* 7FC7C 8007F07C 27BD0028 */   addiu     $sp, $sp, 0x28
endlabel osViGetCurrentFramebuffer

glabel osViGetNextFramebuffer
    /* 7FC80 8007F080 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 7FC84 8007F084 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 7FC88 8007F088 0C01FE90 */  jal        __osDisableInt
    /* 7FC8C 8007F08C AFB00018 */   sw        $s0, 0x18($sp)
    /* 7FC90 8007F090 3C0E8009 */  lui        $t6, %hi(__osViNext)
    /* 7FC94 8007F094 8DCE7EC4 */  lw         $t6, %lo(__osViNext)($t6)
    /* 7FC98 8007F098 00408025 */  or         $s0, $v0, $zero
    /* 7FC9C 8007F09C 02002025 */  or         $a0, $s0, $zero
    /* 7FCA0 8007F0A0 8DCF0004 */  lw         $t7, 0x4($t6)
    /* 7FCA4 8007F0A4 0C01FEAC */  jal        __osRestoreInt
    /* 7FCA8 8007F0A8 AFAF0020 */   sw        $t7, 0x20($sp)
    /* 7FCAC 8007F0AC 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 7FCB0 8007F0B0 8FA20020 */  lw         $v0, 0x20($sp)
    /* 7FCB4 8007F0B4 8FB00018 */  lw         $s0, 0x18($sp)
    /* 7FCB8 8007F0B8 03E00008 */  jr         $ra
    /* 7FCBC 8007F0BC 27BD0028 */   addiu     $sp, $sp, 0x28
endlabel osViGetNextFramebuffer

glabel osDpSetNextBuffer
    /* 7FCC0 8007F0C0 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 7FCC4 8007F0C4 AFBF001C */  sw         $ra, 0x1C($sp)
    /* 7FCC8 8007F0C8 AFA40028 */  sw         $a0, 0x28($sp)
    /* 7FCCC 8007F0CC AFA60030 */  sw         $a2, 0x30($sp)
    /* 7FCD0 8007F0D0 AFA70034 */  sw         $a3, 0x34($sp)
    /* 7FCD4 8007F0D4 0C020AA4 */  jal        __osDpDeviceBusy
    /* 7FCD8 8007F0D8 AFB00018 */   sw        $s0, 0x18($sp)
    /* 7FCDC 8007F0DC 10400003 */  beqz       $v0, .L8007F0EC
    /* 7FCE0 8007F0E0 00000000 */   nop
    /* 7FCE4 8007F0E4 1000001B */  b          .L8007F154
    /* 7FCE8 8007F0E8 2402FFFF */   addiu     $v0, $zero, -0x1
  .L8007F0EC:
    /* 7FCEC 8007F0EC 240E0001 */  addiu      $t6, $zero, 0x1
    /* 7FCF0 8007F0F0 3C0FA410 */  lui        $t7, %hi(DPC_STATUS_REG)
    /* 7FCF4 8007F0F4 ADEE000C */  sw         $t6, %lo(DPC_STATUS_REG)($t7)
  .L8007F0F8:
    /* 7FCF8 8007F0F8 3C18A410 */  lui        $t8, %hi(DPC_STATUS_REG)
    /* 7FCFC 8007F0FC 8F10000C */  lw         $s0, %lo(DPC_STATUS_REG)($t8)
    /* 7FD00 8007F100 32190001 */  andi       $t9, $s0, 0x1
    /* 7FD04 8007F104 1720FFFC */  bnez       $t9, .L8007F0F8
    /* 7FD08 8007F108 00000000 */   nop
    /* 7FD0C 8007F10C 0C01F7A0 */  jal        osVirtualToPhysical
    /* 7FD10 8007F110 8FA40028 */   lw        $a0, 0x28($sp)
    /* 7FD14 8007F114 3C08A410 */  lui        $t0, %hi(DPC_START_REG)
    /* 7FD18 8007F118 AD020000 */  sw         $v0, %lo(DPC_START_REG)($t0)
    /* 7FD1C 8007F11C 0C01F7A0 */  jal        osVirtualToPhysical
    /* 7FD20 8007F120 8FA40028 */   lw        $a0, 0x28($sp)
    /* 7FD24 8007F124 8FAD0034 */  lw         $t5, 0x34($sp)
    /* 7FD28 8007F128 00405825 */  or         $t3, $v0, $zero
    /* 7FD2C 8007F12C 8FAC0030 */  lw         $t4, 0x30($sp)
    /* 7FD30 8007F130 016D7821 */  addu       $t7, $t3, $t5
    /* 7FD34 8007F134 240A0000 */  addiu      $t2, $zero, 0x0
    /* 7FD38 8007F138 01ED082B */  sltu       $at, $t7, $t5
    /* 7FD3C 8007F13C 002A7021 */  addu       $t6, $at, $t2
    /* 7FD40 8007F140 01E04825 */  or         $t1, $t7, $zero
    /* 7FD44 8007F144 3C18A410 */  lui        $t8, %hi(DPC_END_REG)
    /* 7FD48 8007F148 AF090004 */  sw         $t1, %lo(DPC_END_REG)($t8)
    /* 7FD4C 8007F14C 00001025 */  or         $v0, $zero, $zero
    /* 7FD50 8007F150 01CC7021 */  addu       $t6, $t6, $t4
  .L8007F154:
    /* 7FD54 8007F154 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 7FD58 8007F158 8FB00018 */  lw         $s0, 0x18($sp)
    /* 7FD5C 8007F15C 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 7FD60 8007F160 03E00008 */  jr         $ra
    /* 7FD64 8007F164 00000000 */   nop
endlabel osDpSetNextBuffer
    /* 7FD68 8007F168 00000000 */  nop
    /* 7FD6C 8007F16C 00000000 */  nop
