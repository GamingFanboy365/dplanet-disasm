.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* libultra audio: puts an element into a linked list. */
glabel alLink
    /* 64660 80063A60 8CAE0000 */  lw         $t6, 0x0($a1)
    /* 64664 80063A64 AC8E0000 */  sw         $t6, 0x0($a0)
    /* 64668 80063A68 AC850004 */  sw         $a1, 0x4($a0)
    /* 6466C 80063A6C 8CAF0000 */  lw         $t7, 0x0($a1)
    /* 64670 80063A70 11E00003 */  beqz       $t7, .L80063A80
    /* 64674 80063A74 00000000 */   nop
    /* 64678 80063A78 8CB80000 */  lw         $t8, 0x0($a1)
    /* 6467C 80063A7C AF040004 */  sw         $a0, 0x4($t8)
  .L80063A80:
    /* 64680 80063A80 ACA40000 */  sw         $a0, 0x0($a1)
    /* 64684 80063A84 03E00008 */  jr         $ra
    /* 64688 80063A88 00000000 */   nop
    /* 6468C 80063A8C 03E00008 */  jr         $ra
    /* 64690 80063A90 00000000 */   nop
endlabel alLink

/* libultra audio: takes an element out of a linked list. */
glabel alUnlink
    /* 64694 80063A94 8C8E0000 */  lw         $t6, 0x0($a0)
    /* 64698 80063A98 11C00004 */  beqz       $t6, .L80063AAC
    /* 6469C 80063A9C 00000000 */   nop
    /* 646A0 80063AA0 8C8F0004 */  lw         $t7, 0x4($a0)
    /* 646A4 80063AA4 8C980000 */  lw         $t8, 0x0($a0)
    /* 646A8 80063AA8 AF0F0004 */  sw         $t7, 0x4($t8)
  .L80063AAC:
    /* 646AC 80063AAC 8C990004 */  lw         $t9, 0x4($a0)
    /* 646B0 80063AB0 13200004 */  beqz       $t9, .L80063AC4
    /* 646B4 80063AB4 00000000 */   nop
    /* 646B8 80063AB8 8C880000 */  lw         $t0, 0x0($a0)
    /* 646BC 80063ABC 8C890004 */  lw         $t1, 0x4($a0)
    /* 646C0 80063AC0 AD280000 */  sw         $t0, 0x0($t1)
  .L80063AC4:
    /* 646C4 80063AC4 03E00008 */  jr         $ra
    /* 646C8 80063AC8 00000000 */   nop
    /* 646CC 80063ACC 03E00008 */  jr         $ra
    /* 646D0 80063AD0 00000000 */   nop
endlabel alUnlink
    /* 646D4 80063AD4 00000000 */  nop
    /* 646D8 80063AD8 00000000 */  nop
    /* 646DC 80063ADC 00000000 */  nop
