.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel osViSetSpecialFeatures
    /* 7FEB0 8007F2B0 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 7FEB4 8007F2B4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7FEB8 8007F2B8 0C01FE90 */  jal        __osDisableInt
    /* 7FEBC 8007F2BC AFA40018 */   sw        $a0, 0x18($sp)
    /* 7FEC0 8007F2C0 8FA40018 */  lw         $a0, 0x18($sp)
    /* 7FEC4 8007F2C4 00402825 */  or         $a1, $v0, $zero
    /* 7FEC8 8007F2C8 3C038009 */  lui        $v1, %hi(__osViNext)
    /* 7FECC 8007F2CC 308E0001 */  andi       $t6, $a0, 0x1
    /* 7FED0 8007F2D0 11C00006 */  beqz       $t6, .L8007F2EC
    /* 7FED4 8007F2D4 30990002 */   andi      $t9, $a0, 0x2
    /* 7FED8 8007F2D8 24637EC4 */  addiu      $v1, $v1, %lo(__osViNext)
    /* 7FEDC 8007F2DC 8C620000 */  lw         $v0, 0x0($v1)
    /* 7FEE0 8007F2E0 8C4F000C */  lw         $t7, 0xC($v0)
    /* 7FEE4 8007F2E4 35F80008 */  ori        $t8, $t7, 0x8
    /* 7FEE8 8007F2E8 AC58000C */  sw         $t8, 0xC($v0)
  .L8007F2EC:
    /* 7FEEC 8007F2EC 3C038009 */  lui        $v1, %hi(__osViNext)
    /* 7FEF0 8007F2F0 13200006 */  beqz       $t9, .L8007F30C
    /* 7FEF4 8007F2F4 24637EC4 */   addiu     $v1, $v1, %lo(__osViNext)
    /* 7FEF8 8007F2F8 8C620000 */  lw         $v0, 0x0($v1)
    /* 7FEFC 8007F2FC 2401FFF7 */  addiu      $at, $zero, -0x9
    /* 7FF00 8007F300 8C48000C */  lw         $t0, 0xC($v0)
    /* 7FF04 8007F304 01014824 */  and        $t1, $t0, $at
    /* 7FF08 8007F308 AC49000C */  sw         $t1, 0xC($v0)
  .L8007F30C:
    /* 7FF0C 8007F30C 308A0004 */  andi       $t2, $a0, 0x4
    /* 7FF10 8007F310 11400005 */  beqz       $t2, .L8007F328
    /* 7FF14 8007F314 308D0008 */   andi      $t5, $a0, 0x8
    /* 7FF18 8007F318 8C620000 */  lw         $v0, 0x0($v1)
    /* 7FF1C 8007F31C 8C4B000C */  lw         $t3, 0xC($v0)
    /* 7FF20 8007F320 356C0004 */  ori        $t4, $t3, 0x4
    /* 7FF24 8007F324 AC4C000C */  sw         $t4, 0xC($v0)
  .L8007F328:
    /* 7FF28 8007F328 11A00006 */  beqz       $t5, .L8007F344
    /* 7FF2C 8007F32C 30980010 */   andi      $t8, $a0, 0x10
    /* 7FF30 8007F330 8C620000 */  lw         $v0, 0x0($v1)
    /* 7FF34 8007F334 2401FFFB */  addiu      $at, $zero, -0x5
    /* 7FF38 8007F338 8C4E000C */  lw         $t6, 0xC($v0)
    /* 7FF3C 8007F33C 01C17824 */  and        $t7, $t6, $at
    /* 7FF40 8007F340 AC4F000C */  sw         $t7, 0xC($v0)
  .L8007F344:
    /* 7FF44 8007F344 13000005 */  beqz       $t8, .L8007F35C
    /* 7FF48 8007F348 30890020 */   andi      $t1, $a0, 0x20
    /* 7FF4C 8007F34C 8C620000 */  lw         $v0, 0x0($v1)
    /* 7FF50 8007F350 8C59000C */  lw         $t9, 0xC($v0)
    /* 7FF54 8007F354 37280010 */  ori        $t0, $t9, 0x10
    /* 7FF58 8007F358 AC48000C */  sw         $t0, 0xC($v0)
  .L8007F35C:
    /* 7FF5C 8007F35C 11200006 */  beqz       $t1, .L8007F378
    /* 7FF60 8007F360 308C0040 */   andi      $t4, $a0, 0x40
    /* 7FF64 8007F364 8C620000 */  lw         $v0, 0x0($v1)
    /* 7FF68 8007F368 2401FFEF */  addiu      $at, $zero, -0x11
    /* 7FF6C 8007F36C 8C4A000C */  lw         $t2, 0xC($v0)
    /* 7FF70 8007F370 01415824 */  and        $t3, $t2, $at
    /* 7FF74 8007F374 AC4B000C */  sw         $t3, 0xC($v0)
  .L8007F378:
    /* 7FF78 8007F378 1180000B */  beqz       $t4, .L8007F3A8
    /* 7FF7C 8007F37C 30990080 */   andi      $t9, $a0, 0x80
    /* 7FF80 8007F380 8C620000 */  lw         $v0, 0x0($v1)
    /* 7FF84 8007F384 3C010001 */  lui        $at, (0x10000 >> 16)
    /* 7FF88 8007F388 8C4D000C */  lw         $t5, 0xC($v0)
    /* 7FF8C 8007F38C 01A17025 */  or         $t6, $t5, $at
    /* 7FF90 8007F390 AC4E000C */  sw         $t6, 0xC($v0)
    /* 7FF94 8007F394 8C620000 */  lw         $v0, 0x0($v1)
    /* 7FF98 8007F398 2401FCFF */  addiu      $at, $zero, -0x301
    /* 7FF9C 8007F39C 8C4F000C */  lw         $t7, 0xC($v0)
    /* 7FFA0 8007F3A0 01E1C024 */  and        $t8, $t7, $at
    /* 7FFA4 8007F3A4 AC58000C */  sw         $t8, 0xC($v0)
  .L8007F3A8:
    /* 7FFA8 8007F3A8 5320000F */  beql       $t9, $zero, .L8007F3E8
    /* 7FFAC 8007F3AC 8C620000 */   lw        $v0, 0x0($v1)
    /* 7FFB0 8007F3B0 8C620000 */  lw         $v0, 0x0($v1)
    /* 7FFB4 8007F3B4 3C01FFFE */  lui        $at, (0xFFFEFFFF >> 16)
    /* 7FFB8 8007F3B8 3421FFFF */  ori        $at, $at, (0xFFFEFFFF & 0xFFFF)
    /* 7FFBC 8007F3BC 8C48000C */  lw         $t0, 0xC($v0)
    /* 7FFC0 8007F3C0 01014824 */  and        $t1, $t0, $at
    /* 7FFC4 8007F3C4 AC49000C */  sw         $t1, 0xC($v0)
    /* 7FFC8 8007F3C8 8C620000 */  lw         $v0, 0x0($v1)
    /* 7FFCC 8007F3CC 8C4B0008 */  lw         $t3, 0x8($v0)
    /* 7FFD0 8007F3D0 8C4A000C */  lw         $t2, 0xC($v0)
    /* 7FFD4 8007F3D4 8D6C0004 */  lw         $t4, 0x4($t3)
    /* 7FFD8 8007F3D8 318D0300 */  andi       $t5, $t4, 0x300
    /* 7FFDC 8007F3DC 014D7025 */  or         $t6, $t2, $t5
    /* 7FFE0 8007F3E0 AC4E000C */  sw         $t6, 0xC($v0)
    /* 7FFE4 8007F3E4 8C620000 */  lw         $v0, 0x0($v1)
  .L8007F3E8:
    /* 7FFE8 8007F3E8 00A02025 */  or         $a0, $a1, $zero
    /* 7FFEC 8007F3EC 944F0000 */  lhu        $t7, 0x0($v0)
    /* 7FFF0 8007F3F0 35F80008 */  ori        $t8, $t7, 0x8
    /* 7FFF4 8007F3F4 0C01FEAC */  jal        __osRestoreInt
    /* 7FFF8 8007F3F8 A4580000 */   sh        $t8, 0x0($v0)
    /* 7FFFC 8007F3FC 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 80000 8007F400 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 80004 8007F404 03E00008 */  jr         $ra
    /* 80008 8007F408 00000000 */   nop
endlabel osViSetSpecialFeatures
    /* 8000C 8007F40C 00000000 */  nop
