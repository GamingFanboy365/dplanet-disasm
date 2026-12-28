.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel __osPfsSelectBank
    /* 82890 80081C90 27BDFFA8 */  addiu      $sp, $sp, -0x58
    /* 82894 80081C94 AFB00020 */  sw         $s0, 0x20($sp)
    /* 82898 80081C98 30B000FF */  andi       $s0, $a1, 0xFF
    /* 8289C 80081C9C AFBF0024 */  sw         $ra, 0x24($sp)
    /* 828A0 80081CA0 AFA40058 */  sw         $a0, 0x58($sp)
    /* 828A4 80081CA4 AFA5005C */  sw         $a1, 0x5C($sp)
    /* 828A8 80081CA8 27A20038 */  addiu      $v0, $sp, 0x38
    /* 828AC 80081CAC 27A30058 */  addiu      $v1, $sp, 0x58
  .L80081CB0:
    /* 828B0 80081CB0 24420004 */  addiu      $v0, $v0, 0x4
    /* 828B4 80081CB4 A050FFFD */  sb         $s0, -0x3($v0)
    /* 828B8 80081CB8 A050FFFE */  sb         $s0, -0x2($v0)
    /* 828BC 80081CBC A050FFFF */  sb         $s0, -0x1($v0)
    /* 828C0 80081CC0 1443FFFB */  bne        $v0, $v1, .L80081CB0
    /* 828C4 80081CC4 A050FFFC */   sb        $s0, -0x4($v0)
    /* 828C8 80081CC8 8FAE0058 */  lw         $t6, 0x58($sp)
    /* 828CC 80081CCC 24060400 */  addiu      $a2, $zero, 0x400
    /* 828D0 80081CD0 27A70038 */  addiu      $a3, $sp, 0x38
    /* 828D4 80081CD4 8DC40004 */  lw         $a0, 0x4($t6)
    /* 828D8 80081CD8 8DC50008 */  lw         $a1, 0x8($t6)
    /* 828DC 80081CDC 0C02104C */  jal        __osContRamWrite
    /* 828E0 80081CE0 AFA00010 */   sw        $zero, 0x10($sp)
    /* 828E4 80081CE4 14400003 */  bnez       $v0, .L80081CF4
    /* 828E8 80081CE8 00401825 */   or        $v1, $v0, $zero
    /* 828EC 80081CEC 8FAF0058 */  lw         $t7, 0x58($sp)
    /* 828F0 80081CF0 A1F00065 */  sb         $s0, 0x65($t7)
  .L80081CF4:
    /* 828F4 80081CF4 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 828F8 80081CF8 8FB00020 */  lw         $s0, 0x20($sp)
    /* 828FC 80081CFC 27BD0058 */  addiu      $sp, $sp, 0x58
    /* 82900 80081D00 03E00008 */  jr         $ra
    /* 82904 80081D04 00601025 */   or        $v0, $v1, $zero
endlabel __osPfsSelectBank
    /* 82908 80081D08 00000000 */  nop
    /* 8290C 80081D0C 00000000 */  nop
