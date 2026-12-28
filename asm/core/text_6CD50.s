.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* libultra audio: volume change with time (parameter 11). */
glabel n_alSynSetVol
    /* 6CD50 8006C150 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 6CD54 8006C154 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 6CD58 8006C158 AFA40020 */  sw         $a0, 0x20($sp)
    /* 6CD5C 8006C15C AFA50024 */  sw         $a1, 0x24($sp)
    /* 6CD60 8006C160 AFA60028 */  sw         $a2, 0x28($sp)
    /* 6CD64 8006C164 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 6CD68 8006C168 8DCF0008 */  lw         $t7, 0x8($t6)
    /* 6CD6C 8006C16C 11E00023 */  beqz       $t7, .L8006C1FC
    /* 6CD70 8006C170 00000000 */   nop
    /* 6CD74 8006C174 0C019145 */  jal        __n_allocParam
    /* 6CD78 8006C178 00000000 */   nop
    /* 6CD7C 8006C17C AFA2001C */  sw         $v0, 0x1C($sp)
    /* 6CD80 8006C180 8FB8001C */  lw         $t8, 0x1C($sp)
    /* 6CD84 8006C184 17000003 */  bnez       $t8, .L8006C194
    /* 6CD88 8006C188 00000000 */   nop
    /* 6CD8C 8006C18C 1000001D */  b          .L8006C204
    /* 6CD90 8006C190 00000000 */   nop
  .L8006C194:
    /* 6CD94 8006C194 8FA90020 */  lw         $t1, 0x20($sp)
    /* 6CD98 8006C198 3C198009 */  lui        $t9, %hi(D_800938B4)
    /* 6CD9C 8006C19C 8F3938B4 */  lw         $t9, %lo(D_800938B4)($t9)
    /* 6CDA0 8006C1A0 8D2A0008 */  lw         $t2, 0x8($t1)
    /* 6CDA4 8006C1A4 8FAD001C */  lw         $t5, 0x1C($sp)
    /* 6CDA8 8006C1A8 8F28001C */  lw         $t0, 0x1C($t9)
    /* 6CDAC 8006C1AC 8D4B0088 */  lw         $t3, 0x88($t2)
    /* 6CDB0 8006C1B0 010B6021 */  addu       $t4, $t0, $t3
    /* 6CDB4 8006C1B4 ADAC0004 */  sw         $t4, 0x4($t5)
    /* 6CDB8 8006C1B8 8FAF001C */  lw         $t7, 0x1C($sp)
    /* 6CDBC 8006C1BC 240E000B */  addiu      $t6, $zero, 0xB
    /* 6CDC0 8006C1C0 A5EE0008 */  sh         $t6, 0x8($t7)
    /* 6CDC4 8006C1C4 87B80026 */  lh         $t8, 0x26($sp)
    /* 6CDC8 8006C1C8 8FB9001C */  lw         $t9, 0x1C($sp)
    /* 6CDCC 8006C1CC AF38000C */  sw         $t8, 0xC($t9)
    /* 6CDD0 8006C1D0 0C0191AA */  jal        _n_timeToSamples
    /* 6CDD4 8006C1D4 8FA40028 */   lw        $a0, 0x28($sp)
    /* 6CDD8 8006C1D8 8FA9001C */  lw         $t1, 0x1C($sp)
    /* 6CDDC 8006C1DC AD220010 */  sw         $v0, 0x10($t1)
    /* 6CDE0 8006C1E0 8FAA001C */  lw         $t2, 0x1C($sp)
    /* 6CDE4 8006C1E4 AD400000 */  sw         $zero, 0x0($t2)
    /* 6CDE8 8006C1E8 8FA80020 */  lw         $t0, 0x20($sp)
    /* 6CDEC 8006C1EC 24050003 */  addiu      $a1, $zero, 0x3
    /* 6CDF0 8006C1F0 8FA6001C */  lw         $a2, 0x1C($sp)
    /* 6CDF4 8006C1F4 0C01B459 */  jal        n_alEnvmixerParam
    /* 6CDF8 8006C1F8 8D040008 */   lw        $a0, 0x8($t0)
  .L8006C1FC:
    /* 6CDFC 8006C1FC 10000001 */  b          .L8006C204
    /* 6CE00 8006C200 00000000 */   nop
  .L8006C204:
    /* 6CE04 8006C204 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 6CE08 8006C208 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 6CE0C 8006C20C 03E00008 */  jr         $ra
    /* 6CE10 8006C210 00000000 */   nop
endlabel n_alSynSetVol
    /* 6CE14 8006C214 00000000 */  nop
    /* 6CE18 8006C218 00000000 */  nop
    /* 6CE1C 8006C21C 00000000 */  nop
