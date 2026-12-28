.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* nothing but a return; last of the osFlash functions */
glabel osFlashEmptyF3B0
    /* 5FFB0 8005F3B0 AFA40000 */  sw         $a0, 0x0($sp)
    /* 5FFB4 8005F3B4 AFA50004 */  sw         $a1, 0x4($sp)
    /* 5FFB8 8005F3B8 AFA60008 */  sw         $a2, 0x8($sp)
    /* 5FFBC 8005F3BC 03E00008 */  jr         $ra
    /* 5FFC0 8005F3C0 00000000 */   nop
endlabel osFlashEmptyF3B0

/* nothing but a return; last of the osFlash functions */
glabel osFlashEmptyF3C4
    /* 5FFC4 8005F3C4 AFA40000 */  sw         $a0, 0x0($sp)
    /* 5FFC8 8005F3C8 AFA50004 */  sw         $a1, 0x4($sp)
    /* 5FFCC 8005F3CC AFA60008 */  sw         $a2, 0x8($sp)
    /* 5FFD0 8005F3D0 03E00008 */  jr         $ra
    /* 5FFD4 8005F3D4 00000000 */   nop
endlabel osFlashEmptyF3C4
    /* 5FFD8 8005F3D8 00000000 */  nop
    /* 5FFDC 8005F3DC 00000000 */  nop
