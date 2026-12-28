.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* display list command that sets a segment address */
glabel dlSetSegment
    /* 3D850 8003CC50 8C830000 */  lw         $v1, 0x0($a0)
    /* 3D854 8003CC54 00057880 */  sll        $t7, $a1, 2
    /* 3D858 8003CC58 31F8FFFF */  andi       $t8, $t7, 0xFFFF
    /* 3D85C 8003CC5C 3C01DB06 */  lui        $at, (0xDB060000 >> 16)
    /* 3D860 8003CC60 0301C825 */  or         $t9, $t8, $at
    /* 3D864 8003CC64 246E0008 */  addiu      $t6, $v1, 0x8
    /* 3D868 8003CC68 AC8E0000 */  sw         $t6, 0x0($a0)
    /* 3D86C 8003CC6C 3C018000 */  lui        $at, (0x80000000 >> 16)
    /* 3D870 8003CC70 00C14021 */  addu       $t0, $a2, $at
    /* 3D874 8003CC74 AC680004 */  sw         $t0, 0x4($v1)
    /* 3D878 8003CC78 AC790000 */  sw         $t9, 0x0($v1)
    /* 3D87C 8003CC7C 03E00008 */  jr         $ra
    /* 3D880 8003CC80 00000000 */   nop
endlabel dlSetSegment
    /* 3D884 8003CC84 00000000 */  nop
    /* 3D888 8003CC88 00000000 */  nop
    /* 3D88C 8003CC8C 00000000 */  nop
