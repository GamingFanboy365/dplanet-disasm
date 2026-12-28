.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel osAiSetNextBuffer
    /* 7EB00 8007DF00 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 7EB04 8007DF04 3C0F8009 */  lui        $t7, %hi(D_80096C90)
    /* 7EB08 8007DF08 91EF6C90 */  lbu        $t7, %lo(D_80096C90)($t7)
    /* 7EB0C 8007DF0C AFA40020 */  sw         $a0, 0x20($sp)
    /* 7EB10 8007DF10 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 7EB14 8007DF14 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7EB18 8007DF18 AFA50024 */  sw         $a1, 0x24($sp)
    /* 7EB1C 8007DF1C 11E00003 */  beqz       $t7, .L8007DF2C
    /* 7EB20 8007DF20 AFAE001C */   sw        $t6, 0x1C($sp)
    /* 7EB24 8007DF24 25D8E000 */  addiu      $t8, $t6, -0x2000
    /* 7EB28 8007DF28 AFB8001C */  sw         $t8, 0x1C($sp)
  .L8007DF2C:
    /* 7EB2C 8007DF2C 8FB90020 */  lw         $t9, 0x20($sp)
    /* 7EB30 8007DF30 8FA80024 */  lw         $t0, 0x24($sp)
    /* 7EB34 8007DF34 03284821 */  addu       $t1, $t9, $t0
    /* 7EB38 8007DF38 312A1FFF */  andi       $t2, $t1, 0x1FFF
    /* 7EB3C 8007DF3C 15400005 */  bnez       $t2, .L8007DF54
    /* 7EB40 8007DF40 00000000 */   nop
    /* 7EB44 8007DF44 240B0001 */  addiu      $t3, $zero, 0x1
    /* 7EB48 8007DF48 3C018009 */  lui        $at, %hi(D_80096C90)
    /* 7EB4C 8007DF4C 10000003 */  b          .L8007DF5C
    /* 7EB50 8007DF50 A02B6C90 */   sb        $t3, %lo(D_80096C90)($at)
  .L8007DF54:
    /* 7EB54 8007DF54 3C018009 */  lui        $at, %hi(D_80096C90)
    /* 7EB58 8007DF58 A0206C90 */  sb         $zero, %lo(D_80096C90)($at)
  .L8007DF5C:
    /* 7EB5C 8007DF5C 0C02065C */  jal        __osAiDeviceBusy
    /* 7EB60 8007DF60 00000000 */   nop
    /* 7EB64 8007DF64 10400003 */  beqz       $v0, .L8007DF74
    /* 7EB68 8007DF68 00000000 */   nop
    /* 7EB6C 8007DF6C 10000009 */  b          .L8007DF94
    /* 7EB70 8007DF70 2402FFFF */   addiu     $v0, $zero, -0x1
  .L8007DF74:
    /* 7EB74 8007DF74 0C01F7A0 */  jal        osVirtualToPhysical
    /* 7EB78 8007DF78 8FA4001C */   lw        $a0, 0x1C($sp)
    /* 7EB7C 8007DF7C 3C0CA450 */  lui        $t4, %hi(AI_DRAM_ADDR_REG)
    /* 7EB80 8007DF80 AD820000 */  sw         $v0, %lo(AI_DRAM_ADDR_REG)($t4)
    /* 7EB84 8007DF84 8FAD0024 */  lw         $t5, 0x24($sp)
    /* 7EB88 8007DF88 3C0FA450 */  lui        $t7, %hi(AI_LEN_REG)
    /* 7EB8C 8007DF8C 00001025 */  or         $v0, $zero, $zero
    /* 7EB90 8007DF90 ADED0004 */  sw         $t5, %lo(AI_LEN_REG)($t7)
  .L8007DF94:
    /* 7EB94 8007DF94 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7EB98 8007DF98 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 7EB9C 8007DF9C 03E00008 */  jr         $ra
    /* 7EBA0 8007DFA0 00000000 */   nop
endlabel osAiSetNextBuffer
    /* 7EBA4 8007DFA4 00000000 */  nop
    /* 7EBA8 8007DFA8 00000000 */  nop
    /* 7EBAC 8007DFAC 00000000 */  nop
