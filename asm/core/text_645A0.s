.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* libultra audio: keeps the globals and calls n_alSynNew. */
glabel n_alInit
    /* 645A0 800639A0 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 645A4 800639A4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 645A8 800639A8 AFA40018 */  sw         $a0, 0x18($sp)
    /* 645AC 800639AC AFA5001C */  sw         $a1, 0x1C($sp)
    /* 645B0 800639B0 3C0E8009 */  lui        $t6, %hi(D_800938B0)
    /* 645B4 800639B4 8DCE38B0 */  lw         $t6, %lo(D_800938B0)($t6)
    /* 645B8 800639B8 15C0000E */  bnez       $t6, .L800639F4
    /* 645BC 800639BC 00000000 */   nop
    /* 645C0 800639C0 8FAF0018 */  lw         $t7, 0x18($sp)
    /* 645C4 800639C4 3C018009 */  lui        $at, %hi(D_800938B0)
    /* 645C8 800639C8 AC2F38B0 */  sw         $t7, %lo(D_800938B0)($at)
    /* 645CC 800639CC 3C188009 */  lui        $t8, %hi(D_800938B4)
    /* 645D0 800639D0 8F1838B4 */  lw         $t8, %lo(D_800938B4)($t8)
    /* 645D4 800639D4 17000007 */  bnez       $t8, .L800639F4
    /* 645D8 800639D8 00000000 */   nop
    /* 645DC 800639DC 3C198009 */  lui        $t9, %hi(D_800938B0)
    /* 645E0 800639E0 8F3938B0 */  lw         $t9, %lo(D_800938B0)($t9)
    /* 645E4 800639E4 3C018009 */  lui        $at, %hi(D_800938B4)
    /* 645E8 800639E8 AC3938B4 */  sw         $t9, %lo(D_800938B4)($at)
    /* 645EC 800639EC 0C018F3C */  jal        n_alSynNew
    /* 645F0 800639F0 8FA4001C */   lw        $a0, 0x1C($sp)
  .L800639F4:
    /* 645F4 800639F4 10000001 */  b          .L800639FC
    /* 645F8 800639F8 00000000 */   nop
  .L800639FC:
    /* 645FC 800639FC 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 64600 80063A00 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 64604 80063A04 03E00008 */  jr         $ra
    /* 64608 80063A08 00000000 */   nop
endlabel n_alInit

/* libultra audio: closes the synthesizer and clears the globals. */
glabel n_alClose
    /* 6460C 80063A0C 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 64610 80063A10 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 64614 80063A14 AFA40018 */  sw         $a0, 0x18($sp)
    /* 64618 80063A18 3C0E8009 */  lui        $t6, %hi(D_800938B0)
    /* 6461C 80063A1C 8DCE38B0 */  lw         $t6, %lo(D_800938B0)($t6)
    /* 64620 80063A20 11C00007 */  beqz       $t6, .L80063A40
    /* 64624 80063A24 00000000 */   nop
    /* 64628 80063A28 0C01A530 */  jal        func_800694C0
    /* 6462C 80063A2C 00000000 */   nop
    /* 64630 80063A30 3C018009 */  lui        $at, %hi(D_800938B0)
    /* 64634 80063A34 AC2038B0 */  sw         $zero, %lo(D_800938B0)($at)
    /* 64638 80063A38 3C018009 */  lui        $at, %hi(D_800938B4)
    /* 6463C 80063A3C AC2038B4 */  sw         $zero, %lo(D_800938B4)($at)
  .L80063A40:
    /* 64640 80063A40 10000001 */  b          .L80063A48
    /* 64644 80063A44 00000000 */   nop
  .L80063A48:
    /* 64648 80063A48 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 6464C 80063A4C 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 64650 80063A50 03E00008 */  jr         $ra
    /* 64654 80063A54 00000000 */   nop
endlabel n_alClose
    /* 64658 80063A58 00000000 */  nop
    /* 6465C 80063A5C 00000000 */  nop
