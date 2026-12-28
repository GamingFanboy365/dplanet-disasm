.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel osEPiStartDma
    /* 7EBE0 8007DFE0 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 7EBE4 8007DFE4 3C0E8009 */  lui        $t6, %hi(D_80096CA0)
    /* 7EBE8 8007DFE8 8DCE6CA0 */  lw         $t6, %lo(D_80096CA0)($t6)
    /* 7EBEC 8007DFEC AFBF001C */  sw         $ra, 0x1C($sp)
    /* 7EBF0 8007DFF0 AFA40028 */  sw         $a0, 0x28($sp)
    /* 7EBF4 8007DFF4 AFA5002C */  sw         $a1, 0x2C($sp)
    /* 7EBF8 8007DFF8 AFA60030 */  sw         $a2, 0x30($sp)
    /* 7EBFC 8007DFFC AFA70034 */  sw         $a3, 0x34($sp)
    /* 7EC00 8007E000 AFB10018 */  sw         $s1, 0x18($sp)
    /* 7EC04 8007E004 15C00003 */  bnez       $t6, .L8007E014
    /* 7EC08 8007E008 AFB00014 */   sw        $s0, 0x14($sp)
    /* 7EC0C 8007E00C 10000032 */  b          .L8007E0D8
    /* 7EC10 8007E010 2402FFFF */   addiu     $v0, $zero, -0x1
  .L8007E014:
    /* 7EC14 8007E014 8FAF0030 */  lw         $t7, 0x30($sp)
    /* 7EC18 8007E018 15E00005 */  bnez       $t7, .L8007E030
    /* 7EC1C 8007E01C 00000000 */   nop
    /* 7EC20 8007E020 8FB90028 */  lw         $t9, 0x28($sp)
    /* 7EC24 8007E024 2418000B */  addiu      $t8, $zero, 0xB
    /* 7EC28 8007E028 10000004 */  b          .L8007E03C
    /* 7EC2C 8007E02C A7380000 */   sh        $t8, 0x0($t9)
  .L8007E030:
    /* 7EC30 8007E030 8FA90028 */  lw         $t1, 0x28($sp)
    /* 7EC34 8007E034 2408000C */  addiu      $t0, $zero, 0xC
    /* 7EC38 8007E038 A5280000 */  sh         $t0, 0x0($t1)
  .L8007E03C:
    /* 7EC3C 8007E03C 8FAA002C */  lw         $t2, 0x2C($sp)
    /* 7EC40 8007E040 8FAB0028 */  lw         $t3, 0x28($sp)
    /* 7EC44 8007E044 24010001 */  addiu      $at, $zero, 0x1
    /* 7EC48 8007E048 A16A0002 */  sb         $t2, 0x2($t3)
    /* 7EC4C 8007E04C 8FAD0028 */  lw         $t5, 0x28($sp)
    /* 7EC50 8007E050 8FAC0040 */  lw         $t4, 0x40($sp)
    /* 7EC54 8007E054 ADAC0004 */  sw         $t4, 0x4($t5)
    /* 7EC58 8007E058 8FAF0028 */  lw         $t7, 0x28($sp)
    /* 7EC5C 8007E05C 8FAE0038 */  lw         $t6, 0x38($sp)
    /* 7EC60 8007E060 ADEE0008 */  sw         $t6, 0x8($t7)
    /* 7EC64 8007E064 8FB90028 */  lw         $t9, 0x28($sp)
    /* 7EC68 8007E068 8FB80034 */  lw         $t8, 0x34($sp)
    /* 7EC6C 8007E06C AF38000C */  sw         $t8, 0xC($t9)
    /* 7EC70 8007E070 8FA90028 */  lw         $t1, 0x28($sp)
    /* 7EC74 8007E074 8FA8003C */  lw         $t0, 0x3C($sp)
    /* 7EC78 8007E078 AD280010 */  sw         $t0, 0x10($t1)
    /* 7EC7C 8007E07C 8FAA0028 */  lw         $t2, 0x28($sp)
    /* 7EC80 8007E080 AD400014 */  sw         $zero, 0x14($t2)
    /* 7EC84 8007E084 8FAB002C */  lw         $t3, 0x2C($sp)
    /* 7EC88 8007E088 1561000A */  bne        $t3, $at, .L8007E0B4
    /* 7EC8C 8007E08C 00000000 */   nop
    /* 7EC90 8007E090 0C0206BC */  jal        osPiGetCmdQueue
    /* 7EC94 8007E094 00000000 */   nop
    /* 7EC98 8007E098 00408825 */  or         $s1, $v0, $zero
    /* 7EC9C 8007E09C 02202025 */  or         $a0, $s1, $zero
    /* 7ECA0 8007E0A0 8FA50028 */  lw         $a1, 0x28($sp)
    /* 7ECA4 8007E0A4 0C020668 */  jal        osJamMesg
    /* 7ECA8 8007E0A8 00003025 */   or        $a2, $zero, $zero
    /* 7ECAC 8007E0AC 10000009 */  b          .L8007E0D4
    /* 7ECB0 8007E0B0 00408025 */   or        $s0, $v0, $zero
  .L8007E0B4:
    /* 7ECB4 8007E0B4 0C0206BC */  jal        osPiGetCmdQueue
    /* 7ECB8 8007E0B8 00000000 */   nop
    /* 7ECBC 8007E0BC 00408825 */  or         $s1, $v0, $zero
    /* 7ECC0 8007E0C0 02202025 */  or         $a0, $s1, $zero
    /* 7ECC4 8007E0C4 8FA50028 */  lw         $a1, 0x28($sp)
    /* 7ECC8 8007E0C8 0C01F46C */  jal        osSendMesg
    /* 7ECCC 8007E0CC 00003025 */   or        $a2, $zero, $zero
    /* 7ECD0 8007E0D0 00408025 */  or         $s0, $v0, $zero
  .L8007E0D4:
    /* 7ECD4 8007E0D4 02001025 */  or         $v0, $s0, $zero
  .L8007E0D8:
    /* 7ECD8 8007E0D8 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 7ECDC 8007E0DC 8FB00014 */  lw         $s0, 0x14($sp)
    /* 7ECE0 8007E0E0 8FB10018 */  lw         $s1, 0x18($sp)
    /* 7ECE4 8007E0E4 03E00008 */  jr         $ra
    /* 7ECE8 8007E0E8 27BD0028 */   addiu     $sp, $sp, 0x28
endlabel osEPiStartDma
    /* 7ECEC 8007E0EC 00000000 */  nop
