.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel __osDpDeviceBusy
    /* 83690 80082A90 3C0EA410 */  lui        $t6, %hi(DPC_STATUS_REG)
    /* 83694 80082A94 8DC4000C */  lw         $a0, %lo(DPC_STATUS_REG)($t6)
    /* 83698 80082A98 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 8369C 80082A9C 308F0100 */  andi       $t7, $a0, 0x100
    /* 836A0 80082AA0 11E00003 */  beqz       $t7, .L80082AB0
    /* 836A4 80082AA4 00000000 */   nop
    /* 836A8 80082AA8 10000002 */  b          .L80082AB4
    /* 836AC 80082AAC 24020001 */   addiu     $v0, $zero, 0x1
  .L80082AB0:
    /* 836B0 80082AB0 00001025 */  or         $v0, $zero, $zero
  .L80082AB4:
    /* 836B4 80082AB4 03E00008 */  jr         $ra
    /* 836B8 80082AB8 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel __osDpDeviceBusy
    /* 836BC 80082ABC 00000000 */  nop
