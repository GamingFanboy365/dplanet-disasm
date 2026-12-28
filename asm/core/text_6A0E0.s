.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* libultra audio: creates the effect unit of a bus. */
glabel n_alSynAllocFX
    /* 6A0E0 800694E0 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 6A0E4 800694E4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 6A0E8 800694E8 AFA40018 */  sw         $a0, 0x18($sp)
    /* 6A0EC 800694EC AFA5001C */  sw         $a1, 0x1C($sp)
    /* 6A0F0 800694F0 AFA60020 */  sw         $a2, 0x20($sp)
    /* 6A0F4 800694F4 3C0E8009 */  lui        $t6, %hi(D_800938B4)
    /* 6A0F8 800694F8 8DCE38B4 */  lw         $t6, %lo(D_800938B4)($t6)
    /* 6A0FC 800694FC 87B8001A */  lh         $t8, 0x1A($sp)
    /* 6A100 80069500 8FA5001C */  lw         $a1, 0x1C($sp)
    /* 6A104 80069504 8DCF0034 */  lw         $t7, 0x34($t6)
    /* 6A108 80069508 0018C8C0 */  sll        $t9, $t8, 3
    /* 6A10C 8006950C 0338C821 */  addu       $t9, $t9, $t8
    /* 6A110 80069510 0019C8C0 */  sll        $t9, $t9, 3
    /* 6A114 80069514 01F92021 */  addu       $a0, $t7, $t9
    /* 6A118 80069518 24840024 */  addiu      $a0, $a0, 0x24
    /* 6A11C 8006951C 8FA70020 */  lw         $a3, 0x20($sp)
    /* 6A120 80069520 0C01AC2C */  jal        n_alFxNew
    /* 6A124 80069524 03003025 */   or        $a2, $t8, $zero
    /* 6A128 80069528 3C088009 */  lui        $t0, %hi(D_800938B4)
    /* 6A12C 8006952C 8D0838B4 */  lw         $t0, %lo(D_800938B4)($t0)
    /* 6A130 80069530 87AA001A */  lh         $t2, 0x1A($sp)
    /* 6A134 80069534 8D090034 */  lw         $t1, 0x34($t0)
    /* 6A138 80069538 000A58C0 */  sll        $t3, $t2, 3
    /* 6A13C 8006953C 016A5821 */  addu       $t3, $t3, $t2
    /* 6A140 80069540 000B58C0 */  sll        $t3, $t3, 3
    /* 6A144 80069544 012B6021 */  addu       $t4, $t1, $t3
    /* 6A148 80069548 10000003 */  b          .L80069558
    /* 6A14C 8006954C 8D820024 */   lw        $v0, 0x24($t4)
    /* 6A150 80069550 10000001 */  b          .L80069558
    /* 6A154 80069554 00000000 */   nop
  .L80069558:
    /* 6A158 80069558 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 6A15C 8006955C 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 6A160 80069560 03E00008 */  jr         $ra
    /* 6A164 80069564 00000000 */   nop
endlabel n_alSynAllocFX
    /* 6A168 80069568 00000000 */  nop
    /* 6A16C 8006956C 00000000 */  nop
