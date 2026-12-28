.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* DKR 100%. */
glabel osSetTime
    /* 7ECF0 8007E0F0 AFA40000 */  sw         $a0, 0x0($sp)
    /* 7ECF4 8007E0F4 8FAE0000 */  lw         $t6, 0x0($sp)
    /* 7ECF8 8007E0F8 AFA50004 */  sw         $a1, 0x4($sp)
    /* 7ECFC 8007E0FC 3C01800D */  lui        $at, %hi(D_800CEEB0)
    /* 7ED00 8007E100 8FAF0004 */  lw         $t7, 0x4($sp)
    /* 7ED04 8007E104 AC2EEEB0 */  sw         $t6, %lo(D_800CEEB0)($at)
    /* 7ED08 8007E108 3C01800D */  lui        $at, %hi(D_800CEEB4)
    /* 7ED0C 8007E10C 03E00008 */  jr         $ra
    /* 7ED10 8007E110 AC2FEEB4 */   sw        $t7, %lo(D_800CEEB4)($at)
endlabel osSetTime
    /* 7ED14 8007E114 00000000 */  nop
    /* 7ED18 8007E118 00000000 */  nop
    /* 7ED1C 8007E11C 00000000 */  nop
