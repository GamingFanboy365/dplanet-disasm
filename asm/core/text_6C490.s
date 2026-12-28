.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* libultra audio: adds the command that writes the output. */
glabel n_alSavePull
    /* 6C490 8006B890 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 6C494 8006B894 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 6C498 8006B898 AFA40028 */  sw         $a0, 0x28($sp)
    /* 6C49C 8006B89C AFA5002C */  sw         $a1, 0x2C($sp)
    /* 6C4A0 8006B8A0 8FAE002C */  lw         $t6, 0x2C($sp)
    /* 6C4A4 8006B8A4 AFAE0024 */  sw         $t6, 0x24($sp)
    /* 6C4A8 8006B8A8 8FA40028 */  lw         $a0, 0x28($sp)
    /* 6C4AC 8006B8AC 0C01D984 */  jal        n_alMainBusPull
    /* 6C4B0 8006B8B0 8FA50024 */   lw        $a1, 0x24($sp)
    /* 6C4B4 8006B8B4 AFA20024 */  sw         $v0, 0x24($sp)
    /* 6C4B8 8006B8B8 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 6C4BC 8006B8BC 25F80008 */  addiu      $t8, $t7, 0x8
    /* 6C4C0 8006B8C0 AFB80024 */  sw         $t8, 0x24($sp)
    /* 6C4C4 8006B8C4 AFAF0020 */  sw         $t7, 0x20($sp)
    /* 6C4C8 8006B8C8 8FA80020 */  lw         $t0, 0x20($sp)
    /* 6C4CC 8006B8CC 3C190D00 */  lui        $t9, (0xD000000 >> 16)
    /* 6C4D0 8006B8D0 AD190000 */  sw         $t9, 0x0($t0)
    /* 6C4D4 8006B8D4 8FA90024 */  lw         $t1, 0x24($sp)
    /* 6C4D8 8006B8D8 252A0008 */  addiu      $t2, $t1, 0x8
    /* 6C4DC 8006B8DC AFAA0024 */  sw         $t2, 0x24($sp)
    /* 6C4E0 8006B8E0 AFA9001C */  sw         $t1, 0x1C($sp)
    /* 6C4E4 8006B8E4 8FAC001C */  lw         $t4, 0x1C($sp)
    /* 6C4E8 8006B8E8 3C0B062E */  lui        $t3, (0x62E0000 >> 16)
    /* 6C4EC 8006B8EC AD8B0000 */  sw         $t3, 0x0($t4)
    /* 6C4F0 8006B8F0 3C0D8009 */  lui        $t5, %hi(D_800938B4)
    /* 6C4F4 8006B8F4 8DAD38B4 */  lw         $t5, %lo(D_800938B4)($t5)
    /* 6C4F8 8006B8F8 8FAF001C */  lw         $t7, 0x1C($sp)
    /* 6C4FC 8006B8FC 8DAE0048 */  lw         $t6, 0x48($t5)
    /* 6C500 8006B900 ADEE0004 */  sw         $t6, 0x4($t7)
    /* 6C504 8006B904 10000003 */  b          .L8006B914
    /* 6C508 8006B908 8FA20024 */   lw        $v0, 0x24($sp)
    /* 6C50C 8006B90C 10000001 */  b          .L8006B914
    /* 6C510 8006B910 00000000 */   nop
  .L8006B914:
    /* 6C514 8006B914 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 6C518 8006B918 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 6C51C 8006B91C 03E00008 */  jr         $ra
    /* 6C520 8006B920 00000000 */   nop
endlabel n_alSavePull
    /* 6C524 8006B924 00000000 */  nop
    /* 6C528 8006B928 00000000 */  nop
    /* 6C52C 8006B92C 00000000 */  nop
