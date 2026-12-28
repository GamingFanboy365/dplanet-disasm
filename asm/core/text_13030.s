.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Loads file 8 and starts the speech decoder. */
glabel mpegAudioInit
    /* 13030 80012430 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 13034 80012434 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 13038 80012438 AFA40018 */  sw         $a0, 0x18($sp)
    /* 1303C 8001243C 3C048009 */  lui        $a0, %hi(D_8008C8E0)
    /* 13040 80012440 2484C8E0 */  addiu      $a0, $a0, %lo(D_8008C8E0)
    /* 13044 80012444 0C004986 */  jal        queueLoadFile
    /* 13048 80012448 24050008 */   addiu     $a1, $zero, 0x8
    /* 1304C 8001244C 0C019CD4 */  jal        mpegInit
    /* 13050 80012450 8FA40018 */   lw        $a0, 0x18($sp)
    /* 13054 80012454 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 13058 80012458 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 1305C 8001245C 03E00008 */  jr         $ra
    /* 13060 80012460 00000000 */   nop
endlabel mpegAudioInit

/* Finds track n in MPEG.bin (file 9) and starts it. */
glabel mpegPlayTrack
    /* 13064 80012464 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 13068 80012468 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 1306C 8001246C 00803825 */  or         $a3, $a0, $zero
    /* 13070 80012470 3C0E8009 */  lui        $t6, %hi(D_8008C8E0)
    /* 13074 80012474 8DCEC8E0 */  lw         $t6, %lo(D_8008C8E0)($t6)
    /* 13078 80012478 00073080 */  sll        $a2, $a3, 2
    /* 1307C 8001247C 24040009 */  addiu      $a0, $zero, 0x9
    /* 13080 80012480 01C67821 */  addu       $t7, $t6, $a2
    /* 13084 80012484 8DE50000 */  lw         $a1, 0x0($t7)
    /* 13088 80012488 0C00DCB2 */  jal        romFileAddress
    /* 1308C 8001248C AFA6001C */   sw        $a2, 0x1C($sp)
    /* 13090 80012490 3C188009 */  lui        $t8, %hi(D_8008C8E0)
    /* 13094 80012494 8FA6001C */  lw         $a2, 0x1C($sp)
    /* 13098 80012498 8F18C8E0 */  lw         $t8, %lo(D_8008C8E0)($t8)
    /* 1309C 8001249C 00402025 */  or         $a0, $v0, $zero
    /* 130A0 800124A0 03061821 */  addu       $v1, $t8, $a2
    /* 130A4 800124A4 8C790004 */  lw         $t9, 0x4($v1)
    /* 130A8 800124A8 8C680000 */  lw         $t0, 0x0($v1)
    /* 130AC 800124AC 10400005 */  beqz       $v0, .L800124C4
    /* 130B0 800124B0 03282823 */   subu      $a1, $t9, $t0
    /* 130B4 800124B4 50A00004 */  beql       $a1, $zero, .L800124C8
    /* 130B8 800124B8 8FBF0014 */   lw        $ra, 0x14($sp)
    /* 130BC 800124BC 0C019D3E */  jal        mpegStart
    /* 130C0 800124C0 00000000 */   nop
  .L800124C4:
    /* 130C4 800124C4 8FBF0014 */  lw         $ra, 0x14($sp)
  .L800124C8:
    /* 130C8 800124C8 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 130CC 800124CC 03E00008 */  jr         $ra
    /* 130D0 800124D0 00000000 */   nop
endlabel mpegPlayTrack
    /* 130D4 800124D4 00000000 */  nop
    /* 130D8 800124D8 00000000 */  nop
    /* 130DC 800124DC 00000000 */  nop
