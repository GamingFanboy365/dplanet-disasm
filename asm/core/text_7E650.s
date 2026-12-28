.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel __osSiCreateAccessQueue
    /* 7E650 8007DA50 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 7E654 8007DA54 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7E658 8007DA58 240E0001 */  addiu      $t6, $zero, 0x1
    /* 7E65C 8007DA5C 3C018009 */  lui        $at, %hi(D_80096C80)
    /* 7E660 8007DA60 3C04800D */  lui        $a0, %hi(D_800CD488)
    /* 7E664 8007DA64 3C05800D */  lui        $a1, %hi(D_800CD480)
    /* 7E668 8007DA68 AC2E6C80 */  sw         $t6, %lo(D_80096C80)($at)
    /* 7E66C 8007DA6C 24A5D480 */  addiu      $a1, $a1, %lo(D_800CD480)
    /* 7E670 8007DA70 2484D488 */  addiu      $a0, $a0, %lo(D_800CD488)
    /* 7E674 8007DA74 0C01F510 */  jal        osCreateMesgQueue
    /* 7E678 8007DA78 24060001 */   addiu     $a2, $zero, 0x1
    /* 7E67C 8007DA7C 3C04800D */  lui        $a0, %hi(D_800CD488)
    /* 7E680 8007DA80 2484D488 */  addiu      $a0, $a0, %lo(D_800CD488)
    /* 7E684 8007DA84 00002825 */  or         $a1, $zero, $zero
    /* 7E688 8007DA88 0C01F46C */  jal        osSendMesg
    /* 7E68C 8007DA8C 00003025 */   or        $a2, $zero, $zero
    /* 7E690 8007DA90 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7E694 8007DA94 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 7E698 8007DA98 03E00008 */  jr         $ra
    /* 7E69C 8007DA9C 00000000 */   nop
endlabel __osSiCreateAccessQueue

glabel __osSiGetAccess
    /* 7E6A0 8007DAA0 3C0E8009 */  lui        $t6, %hi(D_80096C80)
    /* 7E6A4 8007DAA4 8DCE6C80 */  lw         $t6, %lo(D_80096C80)($t6)
    /* 7E6A8 8007DAA8 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 7E6AC 8007DAAC AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7E6B0 8007DAB0 15C00003 */  bnez       $t6, .L8007DAC0
    /* 7E6B4 8007DAB4 00000000 */   nop
    /* 7E6B8 8007DAB8 0C01F694 */  jal        __osSiCreateAccessQueue
    /* 7E6BC 8007DABC 00000000 */   nop
  .L8007DAC0:
    /* 7E6C0 8007DAC0 3C04800D */  lui        $a0, %hi(D_800CD488)
    /* 7E6C4 8007DAC4 2484D488 */  addiu      $a0, $a0, %lo(D_800CD488)
    /* 7E6C8 8007DAC8 27A5001C */  addiu      $a1, $sp, 0x1C
    /* 7E6CC 8007DACC 0C01F4C0 */  jal        osRecvMesg
    /* 7E6D0 8007DAD0 24060001 */   addiu     $a2, $zero, 0x1
    /* 7E6D4 8007DAD4 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7E6D8 8007DAD8 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 7E6DC 8007DADC 03E00008 */  jr         $ra
    /* 7E6E0 8007DAE0 00000000 */   nop
endlabel __osSiGetAccess

glabel __osSiRelAccess
    /* 7E6E4 8007DAE4 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 7E6E8 8007DAE8 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7E6EC 8007DAEC 3C04800D */  lui        $a0, %hi(D_800CD488)
    /* 7E6F0 8007DAF0 2484D488 */  addiu      $a0, $a0, %lo(D_800CD488)
    /* 7E6F4 8007DAF4 00002825 */  or         $a1, $zero, $zero
    /* 7E6F8 8007DAF8 0C01F46C */  jal        osSendMesg
    /* 7E6FC 8007DAFC 00003025 */   or        $a2, $zero, $zero
    /* 7E700 8007DB00 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7E704 8007DB04 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 7E708 8007DB08 03E00008 */  jr         $ra
    /* 7E70C 8007DB0C 00000000 */   nop
endlabel __osSiRelAccess

glabel __osSiRawStartDma
    /* 7E710 8007DB10 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 7E714 8007DB14 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7E718 8007DB18 AFA5001C */  sw         $a1, 0x1C($sp)
    /* 7E71C 8007DB1C 3C0EA480 */  lui        $t6, %hi(SI_STATUS_REG)
    /* 7E720 8007DB20 8DCF0018 */  lw         $t7, %lo(SI_STATUS_REG)($t6)
    /* 7E724 8007DB24 00803025 */  or         $a2, $a0, $zero
    /* 7E728 8007DB28 24010001 */  addiu      $at, $zero, 0x1
    /* 7E72C 8007DB2C 31F80003 */  andi       $t8, $t7, 0x3
    /* 7E730 8007DB30 13000003 */  beqz       $t8, .L8007DB40
    /* 7E734 8007DB34 00000000 */   nop
    /* 7E738 8007DB38 1000001C */  b          .L8007DBAC
    /* 7E73C 8007DB3C 2402FFFF */   addiu     $v0, $zero, -0x1
  .L8007DB40:
    /* 7E740 8007DB40 14C10005 */  bne        $a2, $at, .L8007DB58
    /* 7E744 8007DB44 8FA4001C */   lw        $a0, 0x1C($sp)
    /* 7E748 8007DB48 24050040 */  addiu      $a1, $zero, 0x40
    /* 7E74C 8007DB4C 0C0203BC */  jal        osWritebackDCache
    /* 7E750 8007DB50 AFA60018 */   sw        $a2, 0x18($sp)
    /* 7E754 8007DB54 8FA60018 */  lw         $a2, 0x18($sp)
  .L8007DB58:
    /* 7E758 8007DB58 8FA4001C */  lw         $a0, 0x1C($sp)
    /* 7E75C 8007DB5C 0C01F7A0 */  jal        osVirtualToPhysical
    /* 7E760 8007DB60 AFA60018 */   sw        $a2, 0x18($sp)
    /* 7E764 8007DB64 8FA60018 */  lw         $a2, 0x18($sp)
    /* 7E768 8007DB68 3C19A480 */  lui        $t9, %hi(SI_DRAM_ADDR_REG)
    /* 7E76C 8007DB6C AF220000 */  sw         $v0, %lo(SI_DRAM_ADDR_REG)($t9)
    /* 7E770 8007DB70 14C00006 */  bnez       $a2, .L8007DB8C
    /* 7E774 8007DB74 3C0A1FC0 */   lui       $t2, (0x1FC007C0 >> 16)
    /* 7E778 8007DB78 3C081FC0 */  lui        $t0, (0x1FC007C0 >> 16)
    /* 7E77C 8007DB7C 350807C0 */  ori        $t0, $t0, (0x1FC007C0 & 0xFFFF)
    /* 7E780 8007DB80 3C09A480 */  lui        $t1, %hi(SI_PIF_ADDR_RD64B_REG)
    /* 7E784 8007DB84 10000004 */  b          .L8007DB98
    /* 7E788 8007DB88 AD280004 */   sw        $t0, %lo(SI_PIF_ADDR_RD64B_REG)($t1)
  .L8007DB8C:
    /* 7E78C 8007DB8C 354A07C0 */  ori        $t2, $t2, (0x1FC007C0 & 0xFFFF)
    /* 7E790 8007DB90 3C0BA480 */  lui        $t3, %hi(SI_PIF_ADDR_WR64B_REG)
    /* 7E794 8007DB94 AD6A0010 */  sw         $t2, %lo(SI_PIF_ADDR_WR64B_REG)($t3)
  .L8007DB98:
    /* 7E798 8007DB98 14C00003 */  bnez       $a2, .L8007DBA8
    /* 7E79C 8007DB9C 8FA4001C */   lw        $a0, 0x1C($sp)
    /* 7E7A0 8007DBA0 0C01F440 */  jal        osInvalDCache
    /* 7E7A4 8007DBA4 24050040 */   addiu     $a1, $zero, 0x40
  .L8007DBA8:
    /* 7E7A8 8007DBA8 00001025 */  or         $v0, $zero, $zero
  .L8007DBAC:
    /* 7E7AC 8007DBAC 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7E7B0 8007DBB0 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 7E7B4 8007DBB4 03E00008 */  jr         $ra
    /* 7E7B8 8007DBB8 00000000 */   nop
endlabel __osSiRawStartDma
    /* 7E7BC 8007DBBC 00000000 */  nop
