.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel osEPiStartDma
    /* 81B70 80080F70 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 81B74 80080F74 3C0E8009 */  lui        $t6, %hi(D_80096CA0)
    /* 81B78 80080F78 8DCE6CA0 */  lw         $t6, %lo(D_80096CA0)($t6)
    /* 81B7C 80080F7C AFBF001C */  sw         $ra, 0x1C($sp)
    /* 81B80 80080F80 AFA40028 */  sw         $a0, 0x28($sp)
    /* 81B84 80080F84 AFA5002C */  sw         $a1, 0x2C($sp)
    /* 81B88 80080F88 AFA60030 */  sw         $a2, 0x30($sp)
    /* 81B8C 80080F8C AFB10018 */  sw         $s1, 0x18($sp)
    /* 81B90 80080F90 15C00003 */  bnez       $t6, .L80080FA0
    /* 81B94 80080F94 AFB00014 */   sw        $s0, 0x14($sp)
    /* 81B98 80080F98 10000025 */  b          .L80081030
    /* 81B9C 80080F9C 2402FFFF */   addiu     $v0, $zero, -0x1
  .L80080FA0:
    /* 81BA0 80080FA0 8FAF0028 */  lw         $t7, 0x28($sp)
    /* 81BA4 80080FA4 8FB8002C */  lw         $t8, 0x2C($sp)
    /* 81BA8 80080FA8 AF0F0014 */  sw         $t7, 0x14($t8)
    /* 81BAC 80080FAC 8FB90030 */  lw         $t9, 0x30($sp)
    /* 81BB0 80080FB0 17200005 */  bnez       $t9, .L80080FC8
    /* 81BB4 80080FB4 00000000 */   nop
    /* 81BB8 80080FB8 8FA9002C */  lw         $t1, 0x2C($sp)
    /* 81BBC 80080FBC 2408000F */  addiu      $t0, $zero, 0xF
    /* 81BC0 80080FC0 10000004 */  b          .L80080FD4
    /* 81BC4 80080FC4 A5280000 */   sh        $t0, 0x0($t1)
  .L80080FC8:
    /* 81BC8 80080FC8 8FAB002C */  lw         $t3, 0x2C($sp)
    /* 81BCC 80080FCC 240A0010 */  addiu      $t2, $zero, 0x10
    /* 81BD0 80080FD0 A56A0000 */  sh         $t2, 0x0($t3)
  .L80080FD4:
    /* 81BD4 80080FD4 8FAC002C */  lw         $t4, 0x2C($sp)
    /* 81BD8 80080FD8 24010001 */  addiu      $at, $zero, 0x1
    /* 81BDC 80080FDC 918D0002 */  lbu        $t5, 0x2($t4)
    /* 81BE0 80080FE0 15A1000A */  bne        $t5, $at, .L8008100C
    /* 81BE4 80080FE4 00000000 */   nop
    /* 81BE8 80080FE8 0C0206BC */  jal        osPiGetCmdQueue
    /* 81BEC 80080FEC 00000000 */   nop
    /* 81BF0 80080FF0 00408825 */  or         $s1, $v0, $zero
    /* 81BF4 80080FF4 02202025 */  or         $a0, $s1, $zero
    /* 81BF8 80080FF8 8FA5002C */  lw         $a1, 0x2C($sp)
    /* 81BFC 80080FFC 0C020668 */  jal        osJamMesg
    /* 81C00 80081000 00003025 */   or        $a2, $zero, $zero
    /* 81C04 80081004 10000009 */  b          .L8008102C
    /* 81C08 80081008 00408025 */   or        $s0, $v0, $zero
  .L8008100C:
    /* 81C0C 8008100C 0C0206BC */  jal        osPiGetCmdQueue
    /* 81C10 80081010 00000000 */   nop
    /* 81C14 80081014 00408825 */  or         $s1, $v0, $zero
    /* 81C18 80081018 02202025 */  or         $a0, $s1, $zero
    /* 81C1C 8008101C 8FA5002C */  lw         $a1, 0x2C($sp)
    /* 81C20 80081020 0C01F46C */  jal        osSendMesg
    /* 81C24 80081024 00003025 */   or        $a2, $zero, $zero
    /* 81C28 80081028 00408025 */  or         $s0, $v0, $zero
  .L8008102C:
    /* 81C2C 8008102C 02001025 */  or         $v0, $s0, $zero
  .L80081030:
    /* 81C30 80081030 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 81C34 80081034 8FB00014 */  lw         $s0, 0x14($sp)
    /* 81C38 80081038 8FB10018 */  lw         $s1, 0x18($sp)
    /* 81C3C 8008103C 03E00008 */  jr         $ra
    /* 81C40 80081040 27BD0028 */   addiu     $sp, $sp, 0x28
endlabel osEPiStartDma
    /* 81C44 80081044 00000000 */  nop
    /* 81C48 80081048 00000000 */  nop
    /* 81C4C 8008104C 00000000 */  nop
