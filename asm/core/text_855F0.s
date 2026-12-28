.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* libultra: debugger request that only answers -1. */
glabel __rmonPanic
    /* 855F0 800849F0 AFA40000 */  sw         $a0, 0x0($sp)
    /* 855F4 800849F4 03E00008 */  jr         $ra
    /* 855F8 800849F8 2402FFFF */   addiu     $v0, $zero, -0x1
endlabel __rmonPanic

/* libultra: calls the debugger function by its number (below 0x35). */
glabel __rmonExecute
    /* 855FC 800849FC 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 85600 80084A00 AFA40028 */  sw         $a0, 0x28($sp)
    /* 85604 80084A04 8FAE0028 */  lw         $t6, 0x28($sp)
    /* 85608 80084A08 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 8560C 80084A0C 91CF0004 */  lbu        $t7, 0x4($t6)
    /* 85610 80084A10 29E10035 */  slti       $at, $t7, 0x35
    /* 85614 80084A14 14200003 */  bnez       $at, .L80084A24
    /* 85618 80084A18 00000000 */   nop
    /* 8561C 80084A1C 10000017 */  b          .L80084A7C
    /* 85620 80084A20 2402FFFF */   addiu     $v0, $zero, -0x1
  .L80084A24:
    /* 85624 80084A24 8FB80028 */  lw         $t8, 0x28($sp)
    /* 85628 80084A28 93190004 */  lbu        $t9, 0x4($t8)
    /* 8562C 80084A2C 03002025 */  or         $a0, $t8, $zero
    /* 85630 80084A30 00194080 */  sll        $t0, $t9, 2
    /* 85634 80084A34 3C19800A */  lui        $t9, %hi(D_800980E0)
    /* 85638 80084A38 0328C821 */  addu       $t9, $t9, $t0
    /* 8563C 80084A3C 8F3980E0 */  lw         $t9, %lo(D_800980E0)($t9)
    /* 85640 80084A40 0320F809 */  jalr       $t9
    /* 85644 80084A44 00000000 */   nop
    /* 85648 80084A48 AFA20024 */  sw         $v0, 0x24($sp)
    /* 8564C 80084A4C 8FA90024 */  lw         $t1, 0x24($sp)
    /* 85650 80084A50 05210009 */  bgez       $t1, .L80084A78
    /* 85654 80084A54 00000000 */   nop
    /* 85658 80084A58 8FAA0028 */  lw         $t2, 0x28($sp)
    /* 8565C 80084A5C 27A40018 */  addiu      $a0, $sp, 0x18
    /* 85660 80084A60 2405000C */  addiu      $a1, $zero, 0xC
    /* 85664 80084A64 914B0004 */  lbu        $t3, 0x4($t2)
    /* 85668 80084A68 A7A9001E */  sh         $t1, 0x1E($sp)
    /* 8566C 80084A6C 24060001 */  addiu      $a2, $zero, 0x1
    /* 85670 80084A70 0C0223FE */  jal        __rmonSendReply
    /* 85674 80084A74 A3AB001C */   sb        $t3, 0x1C($sp)
  .L80084A78:
    /* 85678 80084A78 8FA20024 */  lw         $v0, 0x24($sp)
  .L80084A7C:
    /* 8567C 80084A7C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 85680 80084A80 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 85684 80084A84 03E00008 */  jr         $ra
    /* 85688 80084A88 00000000 */   nop
endlabel __rmonExecute
    /* 8568C 80084A8C 00000000 */  nop
