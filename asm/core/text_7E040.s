.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel osCreateMesgQueue
    /* 7E040 8007D440 3C0E8009 */  lui        $t6, %hi(D_80097ED0)
    /* 7E044 8007D444 3C0F8009 */  lui        $t7, %hi(D_80097ED0)
    /* 7E048 8007D448 25CE7ED0 */  addiu      $t6, $t6, %lo(D_80097ED0)
    /* 7E04C 8007D44C 25EF7ED0 */  addiu      $t7, $t7, %lo(D_80097ED0)
    /* 7E050 8007D450 AC8E0000 */  sw         $t6, 0x0($a0)
    /* 7E054 8007D454 AC8F0004 */  sw         $t7, 0x4($a0)
    /* 7E058 8007D458 AC800008 */  sw         $zero, 0x8($a0)
    /* 7E05C 8007D45C AC80000C */  sw         $zero, 0xC($a0)
    /* 7E060 8007D460 AC860010 */  sw         $a2, 0x10($a0)
    /* 7E064 8007D464 03E00008 */  jr         $ra
    /* 7E068 8007D468 AC850014 */   sw        $a1, 0x14($a0)
endlabel osCreateMesgQueue
    /* 7E06C 8007D46C 00000000 */  nop
