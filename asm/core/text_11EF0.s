.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Raw SI transfer of a 64-byte command block for GameCube controllers. */
glabel gcJoyTransfer
    /* 11EF0 800112F0 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 11EF4 800112F4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 11EF8 800112F8 AFA40020 */  sw         $a0, 0x20($sp)
    /* 11EFC 800112FC AFA50024 */  sw         $a1, 0x24($sp)
    /* 11F00 80011300 0C01F6A8 */  jal        __osSiGetAccess
    /* 11F04 80011304 00000000 */   nop
    /* 11F08 80011308 24040001 */  addiu      $a0, $zero, 0x1
    /* 11F0C 8001130C 0C01F6C4 */  jal        __osSiRawStartDma
    /* 11F10 80011310 8FA50024 */   lw        $a1, 0x24($sp)
    /* 11F14 80011314 8FA40020 */  lw         $a0, 0x20($sp)
    /* 11F18 80011318 00002825 */  or         $a1, $zero, $zero
    /* 11F1C 8001131C 0C01F4C0 */  jal        osRecvMesg
    /* 11F20 80011320 24060001 */   addiu     $a2, $zero, 0x1
    /* 11F24 80011324 00002025 */  or         $a0, $zero, $zero
    /* 11F28 80011328 0C01F6C4 */  jal        __osSiRawStartDma
    /* 11F2C 8001132C 8FA50024 */   lw        $a1, 0x24($sp)
    /* 11F30 80011330 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 11F34 80011334 8FA40020 */  lw         $a0, 0x20($sp)
    /* 11F38 80011338 00002825 */  or         $a1, $zero, $zero
    /* 11F3C 8001133C 0C01F4C0 */  jal        osRecvMesg
    /* 11F40 80011340 24060001 */   addiu     $a2, $zero, 0x1
    /* 11F44 80011344 240E00FE */  addiu      $t6, $zero, 0xFE
    /* 11F48 80011348 3C01800D */  lui        $at, %hi(D_800CD430)
    /* 11F4C 8001134C 0C01F6B9 */  jal        __osSiRelAccess
    /* 11F50 80011350 A02ED430 */   sb        $t6, %lo(D_800CD430)($at)
    /* 11F54 80011354 8FA2001C */  lw         $v0, 0x1C($sp)
    /* 11F58 80011358 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 11F5C 8001135C 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 11F60 80011360 03E00008 */  jr         $ra
    /* 11F64 80011364 00000000 */   nop
endlabel gcJoyTransfer
    /* 11F68 80011368 00000000 */  nop
    /* 11F6C 8001136C 00000000 */  nop
