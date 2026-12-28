.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel __rmonRCPrunning
    /* 8A2B0 800896B0 3C08A404 */  lui        $t0, %hi(SP_STATUS_REG)
    /* 8A2B4 800896B4 8D080010 */  lw         $t0, %lo(SP_STATUS_REG)($t0)
    /* 8A2B8 800896B8 00001025 */  or         $v0, $zero, $zero
    /* 8A2BC 800896BC 31080003 */  andi       $t0, $t0, 0x3
    /* 8A2C0 800896C0 15000002 */  bnez       $t0, .L800896CC
    /* 8A2C4 800896C4 00000000 */   nop
    /* 8A2C8 800896C8 34420001 */  ori        $v0, $v0, 0x1
  .L800896CC:
    /* 8A2CC 800896CC 03E00008 */  jr         $ra
    /* 8A2D0 800896D0 00000000 */   nop
endlabel __rmonRCPrunning

glabel __rmonIdleRCP
    /* 8A2D4 800896D4 3C04A404 */  lui        $a0, %hi(SP_DMA_BUSY_REG)
    /* 8A2D8 800896D8 34840018 */  ori        $a0, $a0, %lo(SP_DMA_BUSY_REG)
  .L800896DC:
    /* 8A2DC 800896DC 8C820000 */  lw         $v0, 0x0($a0)
    /* 8A2E0 800896E0 1440FFFE */  bnez       $v0, .L800896DC
    /* 8A2E4 800896E4 00000000 */   nop
    /* 8A2E8 800896E8 3C04A404 */  lui        $a0, %hi(SP_STATUS_REG)
    /* 8A2EC 800896EC 24050082 */  addiu      $a1, $zero, 0x82
    /* 8A2F0 800896F0 34840010 */  ori        $a0, $a0, %lo(SP_STATUS_REG)
    /* 8A2F4 800896F4 AC850000 */  sw         $a1, 0x0($a0)
  .L800896F8:
    /* 8A2F8 800896F8 3C04A404 */  lui        $a0, %hi(SP_STATUS_REG)
    /* 8A2FC 800896FC 34840010 */  ori        $a0, $a0, %lo(SP_STATUS_REG)
    /* 8A300 80089700 8C820000 */  lw         $v0, 0x0($a0)
    /* 8A304 80089704 30420003 */  andi       $v0, $v0, 0x3
    /* 8A308 80089708 1040FFFB */  beqz       $v0, .L800896F8
    /* 8A30C 8008970C 00000000 */   nop
    /* 8A310 80089710 03E00008 */  jr         $ra
    /* 8A314 80089714 00000000 */   nop
endlabel __rmonIdleRCP

glabel __rmonStepRCP
    /* 8A318 80089718 3C04A404 */  lui        $a0, %hi(SP_STATUS_REG)
    /* 8A31C 8008971C 34840010 */  ori        $a0, $a0, %lo(SP_STATUS_REG)
    /* 8A320 80089720 240500C5 */  addiu      $a1, $zero, 0xC5
    /* 8A324 80089724 1000FFF4 */  b          .L800896F8
    /* 8A328 80089728 AC850000 */   sw        $a1, 0x0($a0)
endlabel __rmonStepRCP

glabel __rmonRunRCP
    /* 8A32C 8008972C 3C04A430 */  lui        $a0, %hi(MI_INTR_MASK_REG)
    /* 8A330 80089730 3484000C */  ori        $a0, $a0, %lo(MI_INTR_MASK_REG)
    /* 8A334 80089734 24050002 */  addiu      $a1, $zero, 0x2
    /* 8A338 80089738 AC850000 */  sw         $a1, 0x0($a0)
    /* 8A33C 8008973C 3C04A404 */  lui        $a0, %hi(SP_STATUS_REG)
    /* 8A340 80089740 34840010 */  ori        $a0, $a0, %lo(SP_STATUS_REG)
    /* 8A344 80089744 24050125 */  addiu      $a1, $zero, 0x125
    /* 8A348 80089748 03E00008 */  jr         $ra
    /* 8A34C 8008974C AC850000 */   sw        $a1, 0x0($a0)
endlabel __rmonRunRCP
