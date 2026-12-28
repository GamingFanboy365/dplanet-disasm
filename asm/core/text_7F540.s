.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Handwritten function */

glabel osSetIntMask
    /* 7F540 8007E940 400C6000 */  mfc0       $t4, $12 /* handwritten instruction */
    /* 7F544 8007E944 3182FF01 */  andi       $v0, $t4, 0xFF01
    /* 7F548 8007E948 3C088009 */  lui        $t0, %hi(D_80096C50)
    /* 7F54C 8007E94C 25086C50 */  addiu      $t0, $t0, %lo(D_80096C50)
    /* 7F550 8007E950 8D0B0000 */  lw         $t3, 0x0($t0)
    /* 7F554 8007E954 2401FFFF */  addiu      $at, $zero, -0x1
    /* 7F558 8007E958 01614026 */  xor        $t0, $t3, $at
    /* 7F55C 8007E95C 3108FF00 */  andi       $t0, $t0, 0xFF00
    /* 7F560 8007E960 00481025 */  or         $v0, $v0, $t0
    /* 7F564 8007E964 3C0AA430 */  lui        $t2, %hi(MI_INTR_MASK_REG)
    /* 7F568 8007E968 8D4A000C */  lw         $t2, %lo(MI_INTR_MASK_REG)($t2)
    /* 7F56C 8007E96C 11400005 */  beqz       $t2, .L8007E984
    /* 7F570 8007E970 000B4C02 */   srl       $t1, $t3, 16
    /* 7F574 8007E974 2401FFFF */  addiu      $at, $zero, -0x1
    /* 7F578 8007E978 01214826 */  xor        $t1, $t1, $at
    /* 7F57C 8007E97C 3129003F */  andi       $t1, $t1, 0x3F
    /* 7F580 8007E980 01495025 */  or         $t2, $t2, $t1
  .L8007E984:
    /* 7F584 8007E984 000A5400 */  sll        $t2, $t2, 16
    /* 7F588 8007E988 004A1025 */  or         $v0, $v0, $t2
    /* 7F58C 8007E98C 3C01003F */  lui        $at, (0x3F0000 >> 16)
    /* 7F590 8007E990 00814024 */  and        $t0, $a0, $at
    /* 7F594 8007E994 010B4024 */  and        $t0, $t0, $t3
    /* 7F598 8007E998 000843C2 */  srl        $t0, $t0, 15
    /* 7F59C 8007E99C 3C0A800A */  lui        $t2, %hi(D_800A2760)
    /* 7F5A0 8007E9A0 01485021 */  addu       $t2, $t2, $t0
    /* 7F5A4 8007E9A4 954A2760 */  lhu        $t2, %lo(D_800A2760)($t2)
    /* 7F5A8 8007E9A8 3C01A430 */  lui        $at, %hi(MI_INTR_MASK_REG)
    /* 7F5AC 8007E9AC AC2A000C */  sw         $t2, %lo(MI_INTR_MASK_REG)($at)
    /* 7F5B0 8007E9B0 3088FF01 */  andi       $t0, $a0, 0xFF01
    /* 7F5B4 8007E9B4 3169FF00 */  andi       $t1, $t3, 0xFF00
    /* 7F5B8 8007E9B8 01094024 */  and        $t0, $t0, $t1
    /* 7F5BC 8007E9BC 3C01FFFF */  lui        $at, (0xFFFF00FF >> 16)
    /* 7F5C0 8007E9C0 342100FF */  ori        $at, $at, (0xFFFF00FF & 0xFFFF)
    /* 7F5C4 8007E9C4 01816024 */  and        $t4, $t4, $at
    /* 7F5C8 8007E9C8 01886025 */  or         $t4, $t4, $t0
    /* 7F5CC 8007E9CC 408C6000 */  mtc0       $t4, $12 /* handwritten instruction */
    /* 7F5D0 8007E9D0 00000000 */  nop
    /* 7F5D4 8007E9D4 00000000 */  nop
    /* 7F5D8 8007E9D8 03E00008 */  jr         $ra
    /* 7F5DC 8007E9DC 00000000 */   nop
endlabel osSetIntMask

glabel __osSpSetStatus
    /* 7F5E0 8007E9E0 3C0EA404 */  lui        $t6, %hi(SP_STATUS_REG)
    /* 7F5E4 8007E9E4 03E00008 */  jr         $ra
    /* 7F5E8 8007E9E8 ADC40010 */   sw        $a0, %lo(SP_STATUS_REG)($t6)
endlabel __osSpSetStatus
    /* 7F5EC 8007E9EC 00000000 */  nop
