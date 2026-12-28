.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel osSpTaskYield
    /* 7FE00 8007F200 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 7FE04 8007F204 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7FE08 8007F208 0C01FA78 */  jal        __osSpSetStatus
    /* 7FE0C 8007F20C 24040400 */   addiu     $a0, $zero, 0x400
    /* 7FE10 8007F210 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7FE14 8007F214 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 7FE18 8007F218 03E00008 */  jr         $ra
    /* 7FE1C 8007F21C 00000000 */   nop
endlabel osSpTaskYield

/* libultra: normalises a vector. */
glabel guNormalize
    /* 7FE20 8007F220 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 7FE24 8007F224 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7FE28 8007F228 C4820000 */  lwc1       $f2, 0x0($a0)
    /* 7FE2C 8007F22C C4AE0000 */  lwc1       $f14, 0x0($a1)
    /* 7FE30 8007F230 C4C00000 */  lwc1       $f0, 0x0($a2)
    /* 7FE34 8007F234 46021102 */  mul.s      $f4, $f2, $f2
    /* 7FE38 8007F238 AFA60020 */  sw         $a2, 0x20($sp)
    /* 7FE3C 8007F23C AFA5001C */  sw         $a1, 0x1C($sp)
    /* 7FE40 8007F240 460E7182 */  mul.s      $f6, $f14, $f14
    /* 7FE44 8007F244 AFA40018 */  sw         $a0, 0x18($sp)
    /* 7FE48 8007F248 46000282 */  mul.s      $f10, $f0, $f0
    /* 7FE4C 8007F24C 46062200 */  add.s      $f8, $f4, $f6
    /* 7FE50 8007F250 0C01F3F4 */  jal        sqrtf
    /* 7FE54 8007F254 46085300 */   add.s     $f12, $f10, $f8
    /* 7FE58 8007F258 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 7FE5C 8007F25C 44818000 */  mtc1       $at, $f16
    /* 7FE60 8007F260 8FA40018 */  lw         $a0, 0x18($sp)
    /* 7FE64 8007F264 8FA5001C */  lw         $a1, 0x1C($sp)
    /* 7FE68 8007F268 46008083 */  div.s      $f2, $f16, $f0
    /* 7FE6C 8007F26C C4920000 */  lwc1       $f18, 0x0($a0)
    /* 7FE70 8007F270 8FA60020 */  lw         $a2, 0x20($sp)
    /* 7FE74 8007F274 46029102 */  mul.s      $f4, $f18, $f2
    /* 7FE78 8007F278 E4840000 */  swc1       $f4, 0x0($a0)
    /* 7FE7C 8007F27C C4A60000 */  lwc1       $f6, 0x0($a1)
    /* 7FE80 8007F280 46023282 */  mul.s      $f10, $f6, $f2
    /* 7FE84 8007F284 E4AA0000 */  swc1       $f10, 0x0($a1)
    /* 7FE88 8007F288 C4C80000 */  lwc1       $f8, 0x0($a2)
    /* 7FE8C 8007F28C 46024402 */  mul.s      $f16, $f8, $f2
    /* 7FE90 8007F290 E4D00000 */  swc1       $f16, 0x0($a2)
    /* 7FE94 8007F294 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7FE98 8007F298 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 7FE9C 8007F29C 03E00008 */  jr         $ra
    /* 7FEA0 8007F2A0 00000000 */   nop
endlabel guNormalize
    /* 7FEA4 8007F2A4 00000000 */  nop
    /* 7FEA8 8007F2A8 00000000 */  nop
    /* 7FEAC 8007F2AC 00000000 */  nop
