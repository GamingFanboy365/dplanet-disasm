.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel __osPiCreateAccessQueue
    /* 82B40 80081F40 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 82B44 80081F44 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 82B48 80081F48 240E0001 */  addiu      $t6, $zero, 0x1
    /* 82B4C 80081F4C 3C018009 */  lui        $at, %hi(D_80097F70)
    /* 82B50 80081F50 3C04800D */  lui        $a0, %hi(D_800CEF48)
    /* 82B54 80081F54 3C05800D */  lui        $a1, %hi(D_800CEF40)
    /* 82B58 80081F58 AC2E7F70 */  sw         $t6, %lo(D_80097F70)($at)
    /* 82B5C 80081F5C 24A5EF40 */  addiu      $a1, $a1, %lo(D_800CEF40)
    /* 82B60 80081F60 2484EF48 */  addiu      $a0, $a0, %lo(D_800CEF48)
    /* 82B64 80081F64 0C01F510 */  jal        osCreateMesgQueue
    /* 82B68 80081F68 24060001 */   addiu     $a2, $zero, 0x1
    /* 82B6C 80081F6C 3C04800D */  lui        $a0, %hi(D_800CEF48)
    /* 82B70 80081F70 2484EF48 */  addiu      $a0, $a0, %lo(D_800CEF48)
    /* 82B74 80081F74 00002825 */  or         $a1, $zero, $zero
    /* 82B78 80081F78 0C01F46C */  jal        osSendMesg
    /* 82B7C 80081F7C 00003025 */   or        $a2, $zero, $zero
    /* 82B80 80081F80 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 82B84 80081F84 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 82B88 80081F88 03E00008 */  jr         $ra
    /* 82B8C 80081F8C 00000000 */   nop
endlabel __osPiCreateAccessQueue

glabel __osPiGetAccess
    /* 82B90 80081F90 3C0E8009 */  lui        $t6, %hi(D_80097F70)
    /* 82B94 80081F94 8DCE7F70 */  lw         $t6, %lo(D_80097F70)($t6)
    /* 82B98 80081F98 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 82B9C 80081F9C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 82BA0 80081FA0 15C00003 */  bnez       $t6, .L80081FB0
    /* 82BA4 80081FA4 00000000 */   nop
    /* 82BA8 80081FA8 0C0207D0 */  jal        __osPiCreateAccessQueue
    /* 82BAC 80081FAC 00000000 */   nop
  .L80081FB0:
    /* 82BB0 80081FB0 3C04800D */  lui        $a0, %hi(D_800CEF48)
    /* 82BB4 80081FB4 2484EF48 */  addiu      $a0, $a0, %lo(D_800CEF48)
    /* 82BB8 80081FB8 27A5001C */  addiu      $a1, $sp, 0x1C
    /* 82BBC 80081FBC 0C01F4C0 */  jal        osRecvMesg
    /* 82BC0 80081FC0 24060001 */   addiu     $a2, $zero, 0x1
    /* 82BC4 80081FC4 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 82BC8 80081FC8 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 82BCC 80081FCC 03E00008 */  jr         $ra
    /* 82BD0 80081FD0 00000000 */   nop
endlabel __osPiGetAccess

glabel __osPiRelAccess
    /* 82BD4 80081FD4 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 82BD8 80081FD8 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 82BDC 80081FDC 3C04800D */  lui        $a0, %hi(D_800CEF48)
    /* 82BE0 80081FE0 2484EF48 */  addiu      $a0, $a0, %lo(D_800CEF48)
    /* 82BE4 80081FE4 00002825 */  or         $a1, $zero, $zero
    /* 82BE8 80081FE8 0C01F46C */  jal        osSendMesg
    /* 82BEC 80081FEC 00003025 */   or        $a2, $zero, $zero
    /* 82BF0 80081FF0 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 82BF4 80081FF4 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 82BF8 80081FF8 03E00008 */  jr         $ra
    /* 82BFC 80081FFC 00000000 */   nop
endlabel __osPiRelAccess

glabel osPiRawStartDma
    /* 82C00 80082000 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 82C04 80082004 3C03A460 */  lui        $v1, %hi(PI_STATUS_REG)
    /* 82C08 80082008 34630010 */  ori        $v1, $v1, %lo(PI_STATUS_REG)
    /* 82C0C 8008200C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 82C10 80082010 AFA40018 */  sw         $a0, 0x18($sp)
    /* 82C14 80082014 AFA5001C */  sw         $a1, 0x1C($sp)
    /* 82C18 80082018 8C620000 */  lw         $v0, 0x0($v1)
    /* 82C1C 8008201C 00C02025 */  or         $a0, $a2, $zero
    /* 82C20 80082020 304E0003 */  andi       $t6, $v0, 0x3
    /* 82C24 80082024 11C00005 */  beqz       $t6, .L8008203C
    /* 82C28 80082028 00000000 */   nop
    /* 82C2C 8008202C 8C620000 */  lw         $v0, 0x0($v1)
  .L80082030:
    /* 82C30 80082030 304F0003 */  andi       $t7, $v0, 0x3
    /* 82C34 80082034 55E0FFFE */  bnel       $t7, $zero, .L80082030
    /* 82C38 80082038 8C620000 */   lw        $v0, 0x0($v1)
  .L8008203C:
    /* 82C3C 8008203C 0C01F7A0 */  jal        osVirtualToPhysical
    /* 82C40 80082040 AFA70024 */   sw        $a3, 0x24($sp)
    /* 82C44 80082044 8FA30018 */  lw         $v1, 0x18($sp)
    /* 82C48 80082048 8FA70024 */  lw         $a3, 0x24($sp)
    /* 82C4C 8008204C 3C18A460 */  lui        $t8, %hi(PI_DRAM_ADDR_REG)
    /* 82C50 80082050 AF020000 */  sw         $v0, %lo(PI_DRAM_ADDR_REG)($t8)
    /* 82C54 80082054 3C198000 */  lui        $t9, %hi(osRomBase)
    /* 82C58 80082058 8F390308 */  lw         $t9, %lo(osRomBase)($t9)
    /* 82C5C 8008205C 8FA8001C */  lw         $t0, 0x1C($sp)
    /* 82C60 80082060 3C011FFF */  lui        $at, (0x1FFFFFFF >> 16)
    /* 82C64 80082064 3421FFFF */  ori        $at, $at, (0x1FFFFFFF & 0xFFFF)
    /* 82C68 80082068 03284825 */  or         $t1, $t9, $t0
    /* 82C6C 8008206C 01215024 */  and        $t2, $t1, $at
    /* 82C70 80082070 3C0BA460 */  lui        $t3, %hi(PI_CART_ADDR_REG)
    /* 82C74 80082074 10600006 */  beqz       $v1, .L80082090
    /* 82C78 80082078 AD6A0004 */   sw        $t2, %lo(PI_CART_ADDR_REG)($t3)
    /* 82C7C 8008207C 24010001 */  addiu      $at, $zero, 0x1
    /* 82C80 80082080 10610007 */  beq        $v1, $at, .L800820A0
    /* 82C84 80082084 24EEFFFF */   addiu     $t6, $a3, -0x1
    /* 82C88 80082088 1000000B */  b          .L800820B8
    /* 82C8C 8008208C 2402FFFF */   addiu     $v0, $zero, -0x1
  .L80082090:
    /* 82C90 80082090 24ECFFFF */  addiu      $t4, $a3, -0x1
    /* 82C94 80082094 3C0DA460 */  lui        $t5, %hi(PI_WR_LEN_REG)
    /* 82C98 80082098 10000006 */  b          .L800820B4
    /* 82C9C 8008209C ADAC000C */   sw        $t4, %lo(PI_WR_LEN_REG)($t5)
  .L800820A0:
    /* 82CA0 800820A0 3C0FA460 */  lui        $t7, %hi(PI_RD_LEN_REG)
    /* 82CA4 800820A4 10000003 */  b          .L800820B4
    /* 82CA8 800820A8 ADEE0008 */   sw        $t6, %lo(PI_RD_LEN_REG)($t7)
    /* 82CAC 800820AC 10000002 */  b          .L800820B8
    /* 82CB0 800820B0 2402FFFF */   addiu     $v0, $zero, -0x1
  .L800820B4:
    /* 82CB4 800820B4 00001025 */  or         $v0, $zero, $zero
  .L800820B8:
    /* 82CB8 800820B8 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 82CBC 800820BC 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 82CC0 800820C0 03E00008 */  jr         $ra
    /* 82CC4 800820C4 00000000 */   nop
endlabel osPiRawStartDma
    /* 82CC8 800820C8 00000000 */  nop
    /* 82CCC 800820CC 00000000 */  nop
