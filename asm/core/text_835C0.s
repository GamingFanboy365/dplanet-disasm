.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel __osSpRawStartDma
    /* 835C0 800829C0 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 835C4 800829C4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 835C8 800829C8 AFA40018 */  sw         $a0, 0x18($sp)
    /* 835CC 800829CC AFA5001C */  sw         $a1, 0x1C($sp)
    /* 835D0 800829D0 AFA60020 */  sw         $a2, 0x20($sp)
    /* 835D4 800829D4 0C020A94 */  jal        __osSpDeviceBusy
    /* 835D8 800829D8 AFA70024 */   sw        $a3, 0x24($sp)
    /* 835DC 800829DC 10400003 */  beqz       $v0, .L800829EC
    /* 835E0 800829E0 8FAE001C */   lw        $t6, 0x1C($sp)
    /* 835E4 800829E4 10000013 */  b          .L80082A34
    /* 835E8 800829E8 2402FFFF */   addiu     $v0, $zero, -0x1
  .L800829EC:
    /* 835EC 800829EC 3C0FA404 */  lui        $t7, %hi(SP_MEM_ADDR_REG)
    /* 835F0 800829F0 ADEE0000 */  sw         $t6, %lo(SP_MEM_ADDR_REG)($t7)
    /* 835F4 800829F4 0C01F7A0 */  jal        osVirtualToPhysical
    /* 835F8 800829F8 8FA40020 */   lw        $a0, 0x20($sp)
    /* 835FC 800829FC 3C18A404 */  lui        $t8, %hi(SP_DRAM_ADDR_REG)
    /* 83600 80082A00 AF020004 */  sw         $v0, %lo(SP_DRAM_ADDR_REG)($t8)
    /* 83604 80082A04 8FB90018 */  lw         $t9, 0x18($sp)
    /* 83608 80082A08 8FAB0024 */  lw         $t3, 0x24($sp)
    /* 8360C 80082A0C 00001025 */  or         $v0, $zero, $zero
    /* 83610 80082A10 17200006 */  bnez       $t9, .L80082A2C
    /* 83614 80082A14 256CFFFF */   addiu     $t4, $t3, -0x1
    /* 83618 80082A18 8FA80024 */  lw         $t0, 0x24($sp)
    /* 8361C 80082A1C 3C0AA404 */  lui        $t2, %hi(SP_WR_LEN_REG)
    /* 83620 80082A20 2509FFFF */  addiu      $t1, $t0, -0x1
    /* 83624 80082A24 10000003 */  b          .L80082A34
    /* 83628 80082A28 AD49000C */   sw        $t1, %lo(SP_WR_LEN_REG)($t2)
  .L80082A2C:
    /* 8362C 80082A2C 3C0DA404 */  lui        $t5, %hi(SP_RD_LEN_REG)
    /* 83630 80082A30 ADAC0008 */  sw         $t4, %lo(SP_RD_LEN_REG)($t5)
  .L80082A34:
    /* 83634 80082A34 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 83638 80082A38 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 8363C 80082A3C 03E00008 */  jr         $ra
    /* 83640 80082A40 00000000 */   nop
endlabel __osSpRawStartDma
    /* 83644 80082A44 00000000 */  nop
    /* 83648 80082A48 00000000 */  nop
    /* 8364C 80082A4C 00000000 */  nop
