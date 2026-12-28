.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel osContStartQuery
    /* 7E7C0 8007DBC0 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 7E7C4 8007DBC4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7E7C8 8007DBC8 AFA40020 */  sw         $a0, 0x20($sp)
    /* 7E7CC 8007DBCC 0C01F6A8 */  jal        __osSiGetAccess
    /* 7E7D0 8007DBD0 AFA0001C */   sw        $zero, 0x1C($sp)
    /* 7E7D4 8007DBD4 3C0E800D */  lui        $t6, %hi(D_800CD430)
    /* 7E7D8 8007DBD8 91CED430 */  lbu        $t6, %lo(D_800CD430)($t6)
    /* 7E7DC 8007DBDC 11C0000C */  beqz       $t6, .L8007DC10
    /* 7E7E0 8007DBE0 00000000 */   nop
    /* 7E7E4 8007DBE4 0C01F5DC */  jal        __osPackRequestData
    /* 7E7E8 8007DBE8 00002025 */   or        $a0, $zero, $zero
    /* 7E7EC 8007DBEC 3C05800D */  lui        $a1, %hi(D_800CD3F0)
    /* 7E7F0 8007DBF0 24A5D3F0 */  addiu      $a1, $a1, %lo(D_800CD3F0)
    /* 7E7F4 8007DBF4 0C01F6C4 */  jal        __osSiRawStartDma
    /* 7E7F8 8007DBF8 24040001 */   addiu     $a0, $zero, 0x1
    /* 7E7FC 8007DBFC AFA2001C */  sw         $v0, 0x1C($sp)
    /* 7E800 8007DC00 8FA40020 */  lw         $a0, 0x20($sp)
    /* 7E804 8007DC04 00002825 */  or         $a1, $zero, $zero
    /* 7E808 8007DC08 0C01F4C0 */  jal        osRecvMesg
    /* 7E80C 8007DC0C 24060001 */   addiu     $a2, $zero, 0x1
  .L8007DC10:
    /* 7E810 8007DC10 3C05800D */  lui        $a1, %hi(D_800CD3F0)
    /* 7E814 8007DC14 24A5D3F0 */  addiu      $a1, $a1, %lo(D_800CD3F0)
    /* 7E818 8007DC18 0C01F6C4 */  jal        __osSiRawStartDma
    /* 7E81C 8007DC1C 00002025 */   or        $a0, $zero, $zero
    /* 7E820 8007DC20 3C01800D */  lui        $at, %hi(D_800CD430)
    /* 7E824 8007DC24 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 7E828 8007DC28 0C01F6B9 */  jal        __osSiRelAccess
    /* 7E82C 8007DC2C A020D430 */   sb        $zero, %lo(D_800CD430)($at)
    /* 7E830 8007DC30 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7E834 8007DC34 8FA2001C */  lw         $v0, 0x1C($sp)
    /* 7E838 8007DC38 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 7E83C 8007DC3C 03E00008 */  jr         $ra
    /* 7E840 8007DC40 00000000 */   nop
endlabel osContStartQuery

glabel osContGetQuery
    /* 7E844 8007DC44 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 7E848 8007DC48 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7E84C 8007DC4C AFA40020 */  sw         $a0, 0x20($sp)
    /* 7E850 8007DC50 8FA50020 */  lw         $a1, 0x20($sp)
    /* 7E854 8007DC54 0C01F5A8 */  jal        __osContGetInitData
    /* 7E858 8007DC58 27A4001F */   addiu     $a0, $sp, 0x1F
    /* 7E85C 8007DC5C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7E860 8007DC60 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 7E864 8007DC64 03E00008 */  jr         $ra
    /* 7E868 8007DC68 00000000 */   nop
endlabel osContGetQuery
    /* 7E86C 8007DC6C 00000000 */  nop
