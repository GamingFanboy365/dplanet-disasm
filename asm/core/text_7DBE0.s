.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel bzero
    /* 7DBE0 8007CFE0 28A1000C */  slti       $at, $a1, 0xC
    /* 7DBE4 8007CFE4 1420001D */  bnez       $at, .L8007D05C
    /* 7DBE8 8007CFE8 00041823 */   negu      $v1, $a0
    /* 7DBEC 8007CFEC 30630003 */  andi       $v1, $v1, 0x3
    /* 7DBF0 8007CFF0 10600003 */  beqz       $v1, .L8007D000
    /* 7DBF4 8007CFF4 00A32823 */   subu      $a1, $a1, $v1
    /* 7DBF8 8007CFF8 A8800000 */  swl        $zero, 0x0($a0)
    /* 7DBFC 8007CFFC 00832021 */  addu       $a0, $a0, $v1
  .L8007D000:
    /* 7DC00 8007D000 2401FFE0 */  addiu      $at, $zero, -0x20
    /* 7DC04 8007D004 00A13824 */  and        $a3, $a1, $at
    /* 7DC08 8007D008 10E0000C */  beqz       $a3, .L8007D03C
    /* 7DC0C 8007D00C 00A72823 */   subu      $a1, $a1, $a3
    /* 7DC10 8007D010 00E43821 */  addu       $a3, $a3, $a0
  .L8007D014:
    /* 7DC14 8007D014 24840020 */  addiu      $a0, $a0, 0x20
    /* 7DC18 8007D018 AC80FFE0 */  sw         $zero, -0x20($a0)
    /* 7DC1C 8007D01C AC80FFE4 */  sw         $zero, -0x1C($a0)
    /* 7DC20 8007D020 AC80FFE8 */  sw         $zero, -0x18($a0)
    /* 7DC24 8007D024 AC80FFEC */  sw         $zero, -0x14($a0)
    /* 7DC28 8007D028 AC80FFF0 */  sw         $zero, -0x10($a0)
    /* 7DC2C 8007D02C AC80FFF4 */  sw         $zero, -0xC($a0)
    /* 7DC30 8007D030 AC80FFF8 */  sw         $zero, -0x8($a0)
    /* 7DC34 8007D034 1487FFF7 */  bne        $a0, $a3, .L8007D014
    /* 7DC38 8007D038 AC80FFFC */   sw        $zero, -0x4($a0)
  .L8007D03C:
    /* 7DC3C 8007D03C 2401FFFC */  addiu      $at, $zero, -0x4
    /* 7DC40 8007D040 00A13824 */  and        $a3, $a1, $at
    /* 7DC44 8007D044 10E00005 */  beqz       $a3, .L8007D05C
    /* 7DC48 8007D048 00A72823 */   subu      $a1, $a1, $a3
    /* 7DC4C 8007D04C 00E43821 */  addu       $a3, $a3, $a0
  .L8007D050:
    /* 7DC50 8007D050 24840004 */  addiu      $a0, $a0, 0x4
    /* 7DC54 8007D054 1487FFFE */  bne        $a0, $a3, .L8007D050
    /* 7DC58 8007D058 AC80FFFC */   sw        $zero, -0x4($a0)
  .L8007D05C:
    /* 7DC5C 8007D05C 18A00005 */  blez       $a1, .L8007D074
    /* 7DC60 8007D060 00000000 */   nop
    /* 7DC64 8007D064 00A42821 */  addu       $a1, $a1, $a0
  .L8007D068:
    /* 7DC68 8007D068 24840001 */  addiu      $a0, $a0, 0x1
    /* 7DC6C 8007D06C 1485FFFE */  bne        $a0, $a1, .L8007D068
    /* 7DC70 8007D070 A080FFFF */   sb        $zero, -0x1($a0)
  .L8007D074:
    /* 7DC74 8007D074 03E00008 */  jr         $ra
    /* 7DC78 8007D078 00000000 */   nop
endlabel bzero
    /* 7DC7C 8007D07C 00000000 */  nop
