.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* matrix for a view without perspective (floats) */
glabel mtxfOrtho
    /* 5F3D0 8005E7D0 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 5F3D4 8005E7D4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 5F3D8 8005E7D8 AFA5001C */  sw         $a1, 0x1C($sp)
    /* 5F3DC 8005E7DC AFA60020 */  sw         $a2, 0x20($sp)
    /* 5F3E0 8005E7E0 AFA70024 */  sw         $a3, 0x24($sp)
    /* 5F3E4 8005E7E4 0C01FFB8 */  jal        guMtxIdentF
    /* 5F3E8 8005E7E8 AFA40018 */   sw        $a0, 0x18($sp)
    /* 5F3EC 8005E7EC C7A40020 */  lwc1       $f4, 0x20($sp)
    /* 5F3F0 8005E7F0 C7A6001C */  lwc1       $f6, 0x1C($sp)
    /* 5F3F4 8005E7F4 3C014000 */  lui        $at, (0x40000000 >> 16)
    /* 5F3F8 8005E7F8 44814000 */  mtc1       $at, $f8
    /* 5F3FC 8005E7FC 46062001 */  sub.s      $f0, $f4, $f6
    /* 5F400 8005E800 8FA20018 */  lw         $v0, 0x18($sp)
    /* 5F404 8005E804 C7AE0028 */  lwc1       $f14, 0x28($sp)
    /* 5F408 8005E808 C7B00030 */  lwc1       $f16, 0x30($sp)
    /* 5F40C 8005E80C 46004283 */  div.s      $f10, $f8, $f0
    /* 5F410 8005E810 C7B2002C */  lwc1       $f18, 0x2C($sp)
    /* 5F414 8005E814 44813000 */  mtc1       $at, $f6
    /* 5F418 8005E818 3C01C000 */  lui        $at, (0xC0000000 >> 16)
    /* 5F41C 8005E81C 46128301 */  sub.s      $f12, $f16, $f18
    /* 5F420 8005E820 00001825 */  or         $v1, $zero, $zero
    /* 5F424 8005E824 24040004 */  addiu      $a0, $zero, 0x4
    /* 5F428 8005E828 E44A0000 */  swc1       $f10, 0x0($v0)
    /* 5F42C 8005E82C C7A40024 */  lwc1       $f4, 0x24($sp)
    /* 5F430 8005E830 44815000 */  mtc1       $at, $f10
    /* 5F434 8005E834 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 5F438 8005E838 46047081 */  sub.s      $f2, $f14, $f4
    /* 5F43C 8005E83C 460C5103 */  div.s      $f4, $f10, $f12
    /* 5F440 8005E840 46023203 */  div.s      $f8, $f6, $f2
    /* 5F444 8005E844 E4440028 */  swc1       $f4, 0x28($v0)
    /* 5F448 8005E848 E4480014 */  swc1       $f8, 0x14($v0)
    /* 5F44C 8005E84C C7A8001C */  lwc1       $f8, 0x1C($sp)
    /* 5F450 8005E850 C7A60020 */  lwc1       $f6, 0x20($sp)
    /* 5F454 8005E854 46083280 */  add.s      $f10, $f6, $f8
    /* 5F458 8005E858 46005107 */  neg.s      $f4, $f10
    /* 5F45C 8005E85C 46002183 */  div.s      $f6, $f4, $f0
    /* 5F460 8005E860 E4460030 */  swc1       $f6, 0x30($v0)
    /* 5F464 8005E864 C7A80024 */  lwc1       $f8, 0x24($sp)
    /* 5F468 8005E868 46087280 */  add.s      $f10, $f14, $f8
    /* 5F46C 8005E86C 46128200 */  add.s      $f8, $f16, $f18
    /* 5F470 8005E870 46005107 */  neg.s      $f4, $f10
    /* 5F474 8005E874 46004287 */  neg.s      $f10, $f8
    /* 5F478 8005E878 46022183 */  div.s      $f6, $f4, $f2
    /* 5F47C 8005E87C 460C5103 */  div.s      $f4, $f10, $f12
    /* 5F480 8005E880 E4460034 */  swc1       $f6, 0x34($v0)
    /* 5F484 8005E884 44813000 */  mtc1       $at, $f6
    /* 5F488 8005E888 00000000 */  nop
    /* 5F48C 8005E88C E446003C */  swc1       $f6, 0x3C($v0)
    /* 5F490 8005E890 E4440038 */  swc1       $f4, 0x38($v0)
    /* 5F494 8005E894 C7A00034 */  lwc1       $f0, 0x34($sp)
    /* 5F498 8005E898 C4480000 */  lwc1       $f8, 0x0($v0)
    /* 5F49C 8005E89C 24630001 */  addiu      $v1, $v1, 0x1
    /* 5F4A0 8005E8A0 C4520004 */  lwc1       $f18, 0x4($v0)
    /* 5F4A4 8005E8A4 46004302 */  mul.s      $f12, $f8, $f0
    /* 5F4A8 8005E8A8 C44E0008 */  lwc1       $f14, 0x8($v0)
    /* 5F4AC 8005E8AC 10640010 */  beq        $v1, $a0, .L8005E8F0
    /* 5F4B0 8005E8B0 C450000C */   lwc1      $f16, 0xC($v0)
  .L8005E8B4:
    /* 5F4B4 8005E8B4 46009282 */  mul.s      $f10, $f18, $f0
    /* 5F4B8 8005E8B8 C4480010 */  lwc1       $f8, 0x10($v0)
    /* 5F4BC 8005E8BC C4520014 */  lwc1       $f18, 0x14($v0)
    /* 5F4C0 8005E8C0 46007182 */  mul.s      $f6, $f14, $f0
    /* 5F4C4 8005E8C4 C44E0018 */  lwc1       $f14, 0x18($v0)
    /* 5F4C8 8005E8C8 24630001 */  addiu      $v1, $v1, 0x1
    /* 5F4CC 8005E8CC 46008102 */  mul.s      $f4, $f16, $f0
    /* 5F4D0 8005E8D0 C450001C */  lwc1       $f16, 0x1C($v0)
    /* 5F4D4 8005E8D4 E44C0000 */  swc1       $f12, 0x0($v0)
    /* 5F4D8 8005E8D8 46004302 */  mul.s      $f12, $f8, $f0
    /* 5F4DC 8005E8DC E44A0004 */  swc1       $f10, 0x4($v0)
    /* 5F4E0 8005E8E0 E4460008 */  swc1       $f6, 0x8($v0)
    /* 5F4E4 8005E8E4 24420010 */  addiu      $v0, $v0, 0x10
    /* 5F4E8 8005E8E8 1464FFF2 */  bne        $v1, $a0, .L8005E8B4
    /* 5F4EC 8005E8EC E444FFFC */   swc1      $f4, -0x4($v0)
  .L8005E8F0:
    /* 5F4F0 8005E8F0 46009282 */  mul.s      $f10, $f18, $f0
    /* 5F4F4 8005E8F4 24420010 */  addiu      $v0, $v0, 0x10
    /* 5F4F8 8005E8F8 E44CFFF0 */  swc1       $f12, -0x10($v0)
    /* 5F4FC 8005E8FC 46007182 */  mul.s      $f6, $f14, $f0
    /* 5F500 8005E900 00000000 */  nop
    /* 5F504 8005E904 46008102 */  mul.s      $f4, $f16, $f0
    /* 5F508 8005E908 E44AFFF4 */  swc1       $f10, -0xC($v0)
    /* 5F50C 8005E90C E446FFF8 */  swc1       $f6, -0x8($v0)
    /* 5F510 8005E910 E444FFFC */  swc1       $f4, -0x4($v0)
    /* 5F514 8005E914 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 5F518 8005E918 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 5F51C 8005E91C 03E00008 */  jr         $ra
    /* 5F520 8005E920 00000000 */   nop
endlabel mtxfOrtho

/* mtxfOrtho and guMtxF2L */
glabel mtxOrtho
    /* 5F524 8005E924 27BDFF98 */  addiu      $sp, $sp, -0x68
    /* 5F528 8005E928 44856000 */  mtc1       $a1, $f12
    /* 5F52C 8005E92C 44867000 */  mtc1       $a2, $f14
    /* 5F530 8005E930 AFBF0024 */  sw         $ra, 0x24($sp)
    /* 5F534 8005E934 AFA40068 */  sw         $a0, 0x68($sp)
    /* 5F538 8005E938 AFA70074 */  sw         $a3, 0x74($sp)
    /* 5F53C 8005E93C C7A40078 */  lwc1       $f4, 0x78($sp)
    /* 5F540 8005E940 C7A6007C */  lwc1       $f6, 0x7C($sp)
    /* 5F544 8005E944 C7A80080 */  lwc1       $f8, 0x80($sp)
    /* 5F548 8005E948 C7AA0084 */  lwc1       $f10, 0x84($sp)
    /* 5F54C 8005E94C 44056000 */  mfc1       $a1, $f12
    /* 5F550 8005E950 44067000 */  mfc1       $a2, $f14
    /* 5F554 8005E954 27A40028 */  addiu      $a0, $sp, 0x28
    /* 5F558 8005E958 8FA70074 */  lw         $a3, 0x74($sp)
    /* 5F55C 8005E95C E7A40010 */  swc1       $f4, 0x10($sp)
    /* 5F560 8005E960 E7A60014 */  swc1       $f6, 0x14($sp)
    /* 5F564 8005E964 E7A80018 */  swc1       $f8, 0x18($sp)
    /* 5F568 8005E968 0C0179F4 */  jal        mtxfOrtho
    /* 5F56C 8005E96C E7AA001C */   swc1      $f10, 0x1C($sp)
    /* 5F570 8005E970 27A40028 */  addiu      $a0, $sp, 0x28
    /* 5F574 8005E974 0C01FF78 */  jal        guMtxF2L
    /* 5F578 8005E978 8FA50068 */   lw        $a1, 0x68($sp)
    /* 5F57C 8005E97C 8FBF0024 */  lw         $ra, 0x24($sp)
    /* 5F580 8005E980 27BD0068 */  addiu      $sp, $sp, 0x68
    /* 5F584 8005E984 03E00008 */  jr         $ra
    /* 5F588 8005E988 00000000 */   nop
endlabel mtxOrtho
    /* 5F58C 8005E98C 00000000 */  nop
