.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

glabel osCreateThread
    /* 5F590 8005E990 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 5F594 8005E994 AFB00018 */  sw         $s0, 0x18($sp)
    /* 5F598 8005E998 00808025 */  or         $s0, $a0, $zero
    /* 5F59C 8005E99C AFBF001C */  sw         $ra, 0x1C($sp)
    /* 5F5A0 8005E9A0 AE050014 */  sw         $a1, 0x14($s0)
    /* 5F5A4 8005E9A4 8FAE0034 */  lw         $t6, 0x34($sp)
    /* 5F5A8 8005E9A8 0007C7C3 */  sra        $t8, $a3, 31
    /* 5F5AC 8005E9AC AE000000 */  sw         $zero, 0x0($s0)
    /* 5F5B0 8005E9B0 AE000008 */  sw         $zero, 0x8($s0)
    /* 5F5B4 8005E9B4 AE06011C */  sw         $a2, 0x11C($s0)
    /* 5F5B8 8005E9B8 AE180038 */  sw         $t8, 0x38($s0)
    /* 5F5BC 8005E9BC AE07003C */  sw         $a3, 0x3C($s0)
    /* 5F5C0 8005E9C0 AE0E0004 */  sw         $t6, 0x4($s0)
    /* 5F5C4 8005E9C4 8FAF0030 */  lw         $t7, 0x30($sp)
    /* 5F5C8 8005E9C8 3C0C8008 */  lui        $t4, %hi(D_80080DF0)
    /* 5F5CC 8005E9CC 258C0DF0 */  addiu      $t4, $t4, %lo(D_80080DF0)
    /* 5F5D0 8005E9D0 000F47C3 */  sra        $t0, $t7, 31
    /* 5F5D4 8005E9D4 2DE10010 */  sltiu      $at, $t7, 0x10
    /* 5F5D8 8005E9D8 01015023 */  subu       $t2, $t0, $at
    /* 5F5DC 8005E9DC 3C0D0400 */  lui        $t5, (0x400FF03 >> 16)
    /* 5F5E0 8005E9E0 3C190100 */  lui        $t9, (0x1000800 >> 16)
    /* 5F5E4 8005E9E4 000C77C3 */  sra        $t6, $t4, 31
    /* 5F5E8 8005E9E8 35ADFF03 */  ori        $t5, $t5, (0x400FF03 & 0xFFFF)
    /* 5F5EC 8005E9EC 2418003F */  addiu      $t8, $zero, 0x3F
    /* 5F5F0 8005E9F0 37390800 */  ori        $t9, $t9, (0x1000800 & 0xFFFF)
    /* 5F5F4 8005E9F4 24080001 */  addiu      $t0, $zero, 0x1
    /* 5F5F8 8005E9F8 25EBFFF0 */  addiu      $t3, $t7, -0x10
    /* 5F5FC 8005E9FC AE0B00F4 */  sw         $t3, 0xF4($s0)
    /* 5F600 8005EA00 AE0A00F0 */  sw         $t2, 0xF0($s0)
    /* 5F604 8005EA04 AE0E0100 */  sw         $t6, 0x100($s0)
    /* 5F608 8005EA08 AE0C0104 */  sw         $t4, 0x104($s0)
    /* 5F60C 8005EA0C AE0D0118 */  sw         $t5, 0x118($s0)
    /* 5F610 8005EA10 AE180128 */  sw         $t8, 0x128($s0)
    /* 5F614 8005EA14 AE19012C */  sw         $t9, 0x12C($s0)
    /* 5F618 8005EA18 AE000018 */  sw         $zero, 0x18($s0)
    /* 5F61C 8005EA1C A6080010 */  sh         $t0, 0x10($s0)
    /* 5F620 8005EA20 0C01FE90 */  jal        __osDisableInt
    /* 5F624 8005EA24 A6000012 */   sh        $zero, 0x12($s0)
    /* 5F628 8005EA28 3C038009 */  lui        $v1, %hi(__osActiveQueue)
    /* 5F62C 8005EA2C 24637EDC */  addiu      $v1, $v1, %lo(__osActiveQueue)
    /* 5F630 8005EA30 8C690000 */  lw         $t1, 0x0($v1)
    /* 5F634 8005EA34 00402025 */  or         $a0, $v0, $zero
    /* 5F638 8005EA38 AE09000C */  sw         $t1, 0xC($s0)
    /* 5F63C 8005EA3C 0C01FEAC */  jal        __osRestoreInt
    /* 5F640 8005EA40 AC700000 */   sw        $s0, 0x0($v1)
    /* 5F644 8005EA44 8FBF001C */  lw         $ra, 0x1C($sp)
    /* 5F648 8005EA48 8FB00018 */  lw         $s0, 0x18($sp)
    /* 5F64C 8005EA4C 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 5F650 8005EA50 03E00008 */  jr         $ra
    /* 5F654 8005EA54 00000000 */   nop
endlabel osCreateThread
    /* 5F658 8005EA58 00000000 */  nop
    /* 5F65C 8005EA5C 00000000 */  nop
