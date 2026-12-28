.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* libultra audio: starts a voice with all values (parameter 13). */
glabel n_alSynStartVoiceParams
    /* 6CE20 8006C220 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 6CE24 8006C224 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 6CE28 8006C228 AFA40020 */  sw         $a0, 0x20($sp)
    /* 6CE2C 8006C22C AFA50024 */  sw         $a1, 0x24($sp)
    /* 6CE30 8006C230 AFA60028 */  sw         $a2, 0x28($sp)
    /* 6CE34 8006C234 AFA7002C */  sw         $a3, 0x2C($sp)
    /* 6CE38 8006C238 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 6CE3C 8006C23C 8DCF0008 */  lw         $t7, 0x8($t6)
    /* 6CE40 8006C240 11E0003C */  beqz       $t7, .L8006C334
    /* 6CE44 8006C244 00000000 */   nop
    /* 6CE48 8006C248 0C019145 */  jal        __n_allocParam
    /* 6CE4C 8006C24C 00000000 */   nop
    /* 6CE50 8006C250 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 6CE54 8006C254 8FB8001C */  lw         $t8, 0x1C($sp)
    /* 6CE58 8006C258 17000003 */  bnez       $t8, .L8006C268
    /* 6CE5C 8006C25C 00000000 */   nop
    /* 6CE60 8006C260 10000036 */  b          .L8006C33C
    /* 6CE64 8006C264 00000000 */   nop
  .L8006C268:
    /* 6CE68 8006C268 8FA90020 */  lw         $t1, 0x20($sp)
    /* 6CE6C 8006C26C 3C198009 */  lui        $t9, %hi(D_800938B4)
    /* 6CE70 8006C270 8F3938B4 */  lw         $t9, %lo(D_800938B4)($t9)
    /* 6CE74 8006C274 8D2A0008 */  lw         $t2, 0x8($t1)
    /* 6CE78 8006C278 8FAD001C */  lw         $t5, 0x1C($sp)
    /* 6CE7C 8006C27C 8F28001C */  lw         $t0, 0x1C($t9)
    /* 6CE80 8006C280 8D4B0088 */  lw         $t3, 0x88($t2)
    /* 6CE84 8006C284 010B6021 */  addu       $t4, $t0, $t3
    /* 6CE88 8006C288 ADAC0004 */  sw         $t4, 0x4($t5)
    /* 6CE8C 8006C28C 8FAE001C */  lw         $t6, 0x1C($sp)
    /* 6CE90 8006C290 ADC00000 */  sw         $zero, 0x0($t6)
    /* 6CE94 8006C294 8FB8001C */  lw         $t8, 0x1C($sp)
    /* 6CE98 8006C298 240F000D */  addiu      $t7, $zero, 0xD
    /* 6CE9C 8006C29C A70F0008 */  sh         $t7, 0x8($t8)
    /* 6CEA0 8006C2A0 8FB90020 */  lw         $t9, 0x20($sp)
    /* 6CEA4 8006C2A4 8FAA001C */  lw         $t2, 0x1C($sp)
    /* 6CEA8 8006C2A8 8729001A */  lh         $t1, 0x1A($t9)
    /* 6CEAC 8006C2AC A549000A */  sh         $t1, 0xA($t2)
    /* 6CEB0 8006C2B0 93A80033 */  lbu        $t0, 0x33($sp)
    /* 6CEB4 8006C2B4 8FAB001C */  lw         $t3, 0x1C($sp)
    /* 6CEB8 8006C2B8 A1680012 */  sb         $t0, 0x12($t3)
    /* 6CEBC 8006C2BC 87AC002E */  lh         $t4, 0x2E($sp)
    /* 6CEC0 8006C2C0 8FAD001C */  lw         $t5, 0x1C($sp)
    /* 6CEC4 8006C2C4 A5AC0010 */  sh         $t4, 0x10($t5)
    /* 6CEC8 8006C2C8 93AE0037 */  lbu        $t6, 0x37($sp)
    /* 6CECC 8006C2CC 8FAF001C */  lw         $t7, 0x1C($sp)
    /* 6CED0 8006C2D0 A1EE0013 */  sb         $t6, 0x13($t7)
    /* 6CED4 8006C2D4 C7A40028 */  lwc1       $f4, 0x28($sp)
    /* 6CED8 8006C2D8 8FB8001C */  lw         $t8, 0x1C($sp)
    /* 6CEDC 8006C2DC E704000C */  swc1       $f4, 0xC($t8)
    /* 6CEE0 8006C2E0 93B90043 */  lbu        $t9, 0x43($sp)
    /* 6CEE4 8006C2E4 8FA9001C */  lw         $t1, 0x1C($sp)
    /* 6CEE8 8006C2E8 A1390014 */  sb         $t9, 0x14($t1)
    /* 6CEEC 8006C2EC 93AA003B */  lbu        $t2, 0x3B($sp)
    /* 6CEF0 8006C2F0 8FA8001C */  lw         $t0, 0x1C($sp)
    /* 6CEF4 8006C2F4 A10A0015 */  sb         $t2, 0x15($t0)
    /* 6CEF8 8006C2F8 C7A6003C */  lwc1       $f6, 0x3C($sp)
    /* 6CEFC 8006C2FC 8FAB001C */  lw         $t3, 0x1C($sp)
    /* 6CF00 8006C300 E5660018 */  swc1       $f6, 0x18($t3)
    /* 6CF04 8006C304 0C0191AA */  jal        _n_timeToSamples
    /* 6CF08 8006C308 8FA40044 */   lw        $a0, 0x44($sp)
    /* 6CF0C 8006C30C 8FAC001C */  lw         $t4, 0x1C($sp)
    /* 6CF10 8006C310 AD82001C */  sw         $v0, 0x1C($t4)
    /* 6CF14 8006C314 8FAD0024 */  lw         $t5, 0x24($sp)
    /* 6CF18 8006C318 8FAE001C */  lw         $t6, 0x1C($sp)
    /* 6CF1C 8006C31C ADCD0020 */  sw         $t5, 0x20($t6)
    /* 6CF20 8006C320 8FAF0020 */  lw         $t7, 0x20($sp)
    /* 6CF24 8006C324 24050003 */  addiu      $a1, $zero, 0x3
    /* 6CF28 8006C328 8FA6001C */  lw         $a2, 0x1C($sp)
    /* 6CF2C 8006C32C 0C01B459 */  jal        n_alEnvmixerParam
    /* 6CF30 8006C330 8DE40008 */   lw        $a0, 0x8($t7)
  .L8006C334:
    /* 6CF34 8006C334 10000001 */  b          .L8006C33C
    /* 6CF38 8006C338 00000000 */   nop
  .L8006C33C:
    /* 6CF3C 8006C33C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 6CF40 8006C340 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 6CF44 8006C344 03E00008 */  jr         $ra
    /* 6CF48 8006C348 00000000 */   nop
endlabel n_alSynStartVoiceParams
    /* 6CF4C 8006C34C 00000000 */  nop
