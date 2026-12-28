.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel memcpy
    /* 81C50 80081050 00801025 */  or         $v0, $a0, $zero
    /* 81C54 80081054 10C00007 */  beqz       $a2, .L80081074
    /* 81C58 80081058 00A01825 */   or        $v1, $a1, $zero
  .L8008105C:
    /* 81C5C 8008105C 906E0000 */  lbu        $t6, 0x0($v1)
    /* 81C60 80081060 24C6FFFF */  addiu      $a2, $a2, -0x1
    /* 81C64 80081064 24420001 */  addiu      $v0, $v0, 0x1
    /* 81C68 80081068 24630001 */  addiu      $v1, $v1, 0x1
    /* 81C6C 8008106C 14C0FFFB */  bnez       $a2, .L8008105C
    /* 81C70 80081070 A04EFFFF */   sb        $t6, -0x1($v0)
  .L80081074:
    /* 81C74 80081074 03E00008 */  jr         $ra
    /* 81C78 80081078 00801025 */   or        $v0, $a0, $zero
endlabel memcpy

glabel strlen
    /* 81C7C 8008107C 908E0000 */  lbu        $t6, 0x0($a0)
    /* 81C80 80081080 00801825 */  or         $v1, $a0, $zero
    /* 81C84 80081084 11C00005 */  beqz       $t6, .L8008109C
    /* 81C88 80081088 00000000 */   nop
    /* 81C8C 8008108C 906F0001 */  lbu        $t7, 0x1($v1)
  .L80081090:
    /* 81C90 80081090 24630001 */  addiu      $v1, $v1, 0x1
    /* 81C94 80081094 55E0FFFE */  bnel       $t7, $zero, .L80081090
    /* 81C98 80081098 906F0001 */   lbu       $t7, 0x1($v1)
  .L8008109C:
    /* 81C9C 8008109C 03E00008 */  jr         $ra
    /* 81CA0 800810A0 00641023 */   subu      $v0, $v1, $a0
endlabel strlen

glabel strchr
    /* 81CA4 800810A4 90830000 */  lbu        $v1, 0x0($a0)
    /* 81CA8 800810A8 30AE00FF */  andi       $t6, $a1, 0xFF
    /* 81CAC 800810AC 30A200FF */  andi       $v0, $a1, 0xFF
    /* 81CB0 800810B0 51C3000A */  beql       $t6, $v1, .L800810DC
    /* 81CB4 800810B4 00801025 */   or        $v0, $a0, $zero
  .L800810B8:
    /* 81CB8 800810B8 54600004 */  bnel       $v1, $zero, .L800810CC
    /* 81CBC 800810BC 90830001 */   lbu       $v1, 0x1($a0)
    /* 81CC0 800810C0 03E00008 */  jr         $ra
    /* 81CC4 800810C4 00001025 */   or        $v0, $zero, $zero
    /* 81CC8 800810C8 90830001 */  lbu        $v1, 0x1($a0)
  .L800810CC:
    /* 81CCC 800810CC 24840001 */  addiu      $a0, $a0, 0x1
    /* 81CD0 800810D0 1443FFF9 */  bne        $v0, $v1, .L800810B8
    /* 81CD4 800810D4 00000000 */   nop
    /* 81CD8 800810D8 00801025 */  or         $v0, $a0, $zero
  .L800810DC:
    /* 81CDC 800810DC 03E00008 */  jr         $ra
    /* 81CE0 800810E0 00000000 */   nop
endlabel strchr
    /* 81CE4 800810E4 00000000 */  nop
    /* 81CE8 800810E8 00000000 */  nop
    /* 81CEC 800810EC 00000000 */  nop
