.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* switches the link to a debugging computer on or off; diCommDebugTick */
glabel diCommSetOn
    /* 62B30 80061F30 AFA40000 */  sw         $a0, 0x0($sp)
    /* 62B34 80061F34 00047600 */  sll        $t6, $a0, 24
    /* 62B38 80061F38 3C028009 */  lui        $v0, %hi(D_800931F0)
    /* 62B3C 80061F3C 244231F0 */  addiu      $v0, $v0, %lo(D_800931F0)
    /* 62B40 80061F40 000E2603 */  sra        $a0, $t6, 24
    /* 62B44 80061F44 A0440000 */  sb         $a0, 0x0($v0)
    /* 62B48 80061F48 03E00008 */  jr         $ra
    /* 62B4C 80061F4C 00000000 */   nop
endlabel diCommSetOn

/* returns the flag of diCommSetOn */
glabel diCommIsOn
    /* 62B50 80061F50 3C028009 */  lui        $v0, %hi(D_800931F0)
    /* 62B54 80061F54 804231F0 */  lb         $v0, %lo(D_800931F0)($v0)
    /* 62B58 80061F58 03E00008 */  jr         $ra
    /* 62B5C 80061F5C 00000000 */   nop
endlabel diCommIsOn

/* runs diCommDebugTick when diCommSetOn is on */
glabel diCommTickIfOn
    /* 62B60 80061F60 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 62B64 80061F64 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 62B68 80061F68 3C0E8009 */  lui        $t6, %hi(D_800931F0)
    /* 62B6C 80061F6C 81CE31F0 */  lb         $t6, %lo(D_800931F0)($t6)
    /* 62B70 80061F70 15C00003 */  bnez       $t6, .L80061F80
    /* 62B74 80061F74 00000000 */   nop
    /* 62B78 80061F78 10000004 */  b          .L80061F8C
    /* 62B7C 80061F7C 00001025 */   or        $v0, $zero, $zero
  .L80061F80:
    /* 62B80 80061F80 0C018E34 */  jal        diCommDebugTick
    /* 62B84 80061F84 00000000 */   nop
    /* 62B88 80061F88 24020001 */  addiu      $v0, $zero, 0x1
  .L80061F8C:
    /* 62B8C 80061F8C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 62B90 80061F90 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 62B94 80061F94 03E00008 */  jr         $ra
    /* 62B98 80061F98 00000000 */   nop
endlabel diCommTickIfOn
    /* 62B9C 80061F9C 00000000 */  nop
