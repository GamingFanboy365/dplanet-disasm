.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Handwritten function */

/* Layer 3: looks up one Huffman code (first 8 bits by table, then by tree). */
glabel mpegHuffmanCode
    /* 787F0 80077BF0 310C0007 */  andi       $t4, $t0, 0x7
    /* 787F4 80077BF4 240B0008 */  addiu      $t3, $zero, 0x8
    /* 787F8 80077BF8 908D0000 */  lbu        $t5, 0x0($a0)
    /* 787FC 80077BFC 908A0001 */  lbu        $t2, 0x1($a0)
    /* 78800 80077C00 000D4A00 */  sll        $t1, $t5, 8
    /* 78804 80077C04 012A4825 */  or         $t1, $t1, $t2
    /* 78808 80077C08 016C5822 */  sub        $t3, $t3, $t4 /* handwritten instruction */
    /* 7880C 80077C0C 01694806 */  srlv       $t1, $t1, $t3
    /* 78810 80077C10 312900FF */  andi       $t1, $t1, 0xFF
    /* 78814 80077C14 00065A00 */  sll        $t3, $a2, 8
    /* 78818 80077C18 01695820 */  add        $t3, $t3, $t1 /* handwritten instruction */
    /* 7881C 80077C1C 3C0A800C */  lui        $t2, %hi(D_800C2C58)
    /* 78820 80077C20 254A2C58 */  addiu      $t2, $t2, %lo(D_800C2C58)
    /* 78824 80077C24 016A5020 */  add        $t2, $t3, $t2 /* handwritten instruction */
    /* 78828 80077C28 914A0000 */  lbu        $t2, 0x0($t2)
    /* 7882C 80077C2C 1140000C */  beqz       $t2, .L80077C60
    /* 78830 80077C30 00000000 */   nop
    /* 78834 80077C34 010A4020 */  add        $t0, $t0, $t2 /* handwritten instruction */
    /* 78838 80077C38 018A6020 */  add        $t4, $t4, $t2 /* handwritten instruction */
    /* 7883C 80077C3C 000C60C2 */  srl        $t4, $t4, 3
    /* 78840 80077C40 008C2020 */  add        $a0, $a0, $t4 /* handwritten instruction */
    /* 78844 80077C44 3C0A800C */  lui        $t2, %hi(D_800C0A58)
    /* 78848 80077C48 254A0A58 */  addiu      $t2, $t2, %lo(D_800C0A58)
    /* 7884C 80077C4C 016A5020 */  add        $t2, $t3, $t2 /* handwritten instruction */
    /* 78850 80077C50 914A0000 */  lbu        $t2, 0x0($t2)
    /* 78854 80077C54 000A4902 */  srl        $t1, $t2, 4
    /* 78858 80077C58 03E00008 */  jr         $ra
    /* 7885C 80077C5C 3142000F */   andi      $v0, $t2, 0xF
  .L80077C60:
    /* 78860 80077C60 00107820 */  add        $t7, $zero, $s0 /* handwritten instruction */
    /* 78864 80077C64 31090007 */  andi       $t1, $t0, 0x7
    /* 78868 80077C68 240A0080 */  addiu      $t2, $zero, 0x80
    /* 7886C 80077C6C 012A5006 */  srlv       $t2, $t2, $t1
    /* 78870 80077C70 240EFFFF */  addiu      $t6, $zero, -0x1
  .L80077C74:
    /* 78874 80077C74 01AA6024 */  and        $t4, $t5, $t2
    /* 78878 80077C78 51800002 */  beql       $t4, $zero, .L80077C84
    /* 7887C 80077C7C 91EC0000 */   lbu       $t4, 0x0($t7)
    /* 78880 80077C80 91EC0001 */  lbu        $t4, 0x1($t7)
  .L80077C84:
    /* 78884 80077C84 000A5042 */  srl        $t2, $t2, 1
    /* 78888 80077C88 000C6080 */  sll        $t4, $t4, 2
    /* 7888C 80077C8C 15400004 */  bnez       $t2, .L80077CA0
    /* 78890 80077C90 01EC7820 */   add       $t7, $t7, $t4 /* handwritten instruction */
    /* 78894 80077C94 240A0080 */  addiu      $t2, $zero, 0x80
    /* 78898 80077C98 20840001 */  addi       $a0, $a0, 0x1 /* handwritten instruction */
    /* 7889C 80077C9C 908D0000 */  lbu        $t5, 0x0($a0)
  .L80077CA0:
    /* 788A0 80077CA0 81E90002 */  lb         $t1, 0x2($t7)
    /* 788A4 80077CA4 112EFFF3 */  beq        $t1, $t6, .L80077C74
    /* 788A8 80077CA8 21080001 */   addi      $t0, $t0, 0x1 /* handwritten instruction */
    /* 788AC 80077CAC 00091020 */  add        $v0, $zero, $t1 /* handwritten instruction */
    /* 788B0 80077CB0 03E00008 */  jr         $ra
    /* 788B4 80077CB4 81E90003 */   lb        $t1, 0x3($t7)
endlabel mpegHuffmanCode

/* Handwritten function */

/* next bits of the MP3 stream, position in registers */
glabel mpegHuffmanGetBits
    /* 788B8 80077CB8 88890000 */  lwl        $t1, 0x0($a0)
    /* 788BC 80077CBC 98890003 */  lwr        $t1, 0x3($a0)
    /* 788C0 80077CC0 310A0007 */  andi       $t2, $t0, 0x7
    /* 788C4 80077CC4 01515020 */  add        $t2, $t2, $s1 /* handwritten instruction */
    /* 788C8 80077CC8 000A50C2 */  srl        $t2, $t2, 3
    /* 788CC 80077CCC 008A2020 */  add        $a0, $a0, $t2 /* handwritten instruction */
    /* 788D0 80077CD0 310A0007 */  andi       $t2, $t0, 0x7
    /* 788D4 80077CD4 01494804 */  sllv       $t1, $t1, $t2
    /* 788D8 80077CD8 240A0020 */  addiu      $t2, $zero, 0x20
    /* 788DC 80077CDC 01515022 */  sub        $t2, $t2, $s1 /* handwritten instruction */
    /* 788E0 80077CE0 01491006 */  srlv       $v0, $t1, $t2
    /* 788E4 80077CE4 03E00008 */  jr         $ra
    /* 788E8 80077CE8 01114020 */   add       $t0, $t0, $s1 /* handwritten instruction */
endlabel mpegHuffmanGetBits

/* Handwritten function */

/* next bits of the MP3 stream, position in memory */
glabel mpegReadBits
    /* 788EC 80077CEC 8CA80000 */  lw         $t0, 0x0($a1)
    /* 788F0 80077CF0 000848C2 */  srl        $t1, $t0, 3
    /* 788F4 80077CF4 00892020 */  add        $a0, $a0, $t1 /* handwritten instruction */
    /* 788F8 80077CF8 88890000 */  lwl        $t1, 0x0($a0)
    /* 788FC 80077CFC 98890003 */  lwr        $t1, 0x3($a0)
    /* 78900 80077D00 310A0007 */  andi       $t2, $t0, 0x7
    /* 78904 80077D04 01494804 */  sllv       $t1, $t1, $t2
    /* 78908 80077D08 240A0020 */  addiu      $t2, $zero, 0x20
    /* 7890C 80077D0C 01465022 */  sub        $t2, $t2, $a2 /* handwritten instruction */
    /* 78910 80077D10 01491006 */  srlv       $v0, $t1, $t2
    /* 78914 80077D14 01064020 */  add        $t0, $t0, $a2 /* handwritten instruction */
    /* 78918 80077D18 03E00008 */  jr         $ra
    /* 7891C 80077D1C ACA80000 */   sw        $t0, 0x0($a1)
endlabel mpegReadBits

/* Handwritten function */

/* Layer 3: reads the pairs of large values. */
glabel mpegHuffmanPairs
    /* 78920 80077D20 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 78924 80077D24 AFBF0000 */  sw         $ra, 0x0($sp)
    /* 78928 80077D28 AFB00004 */  sw         $s0, 0x4($sp)
    /* 7892C 80077D2C AFB10008 */  sw         $s1, 0x8($sp)
    /* 78930 80077D30 AFB2000C */  sw         $s2, 0xC($sp)
    /* 78934 80077D34 AFB30010 */  sw         $s3, 0x10($sp)
    /* 78938 80077D38 AFB40014 */  sw         $s4, 0x14($sp)
    /* 7893C 80077D3C AFB50018 */  sw         $s5, 0x18($sp)
    /* 78940 80077D40 AFB6001C */  sw         $s6, 0x1C($sp)
    /* 78944 80077D44 AFB70020 */  sw         $s7, 0x20($sp)
    /* 78948 80077D48 AFBE0024 */  sw         $fp, 0x24($sp)
    /* 7894C 80077D4C AFBC0028 */  sw         $gp, 0x28($sp)
    /* 78950 80077D50 AFBF002C */  sw         $ra, 0x2C($sp)
    /* 78954 80077D54 8CA80000 */  lw         $t0, 0x0($a1)
    /* 78958 80077D58 00068080 */  sll        $s0, $a2, 2
    /* 7895C 80077D5C 3C09800C */  lui        $t1, %hi(D_800C09D0)
    /* 78960 80077D60 252909D0 */  addiu      $t1, $t1, %lo(D_800C09D0)
    /* 78964 80077D64 02098020 */  add        $s0, $s0, $t1 /* handwritten instruction */
    /* 78968 80077D68 8E100000 */  lw         $s0, 0x0($s0)
    /* 7896C 80077D6C 8FB10040 */  lw         $s1, 0x40($sp)
    /* 78970 80077D70 8FB20044 */  lw         $s2, 0x44($sp)
    /* 78974 80077D74 8FB30048 */  lw         $s3, 0x48($sp)
    /* 78978 80077D78 8FB4004C */  lw         $s4, 0x4C($sp)
    /* 7897C 80077D7C 8E730000 */  lw         $s3, 0x0($s3)
    /* 78980 80077D80 8E940000 */  lw         $s4, 0x0($s4)
    /* 78984 80077D84 000848C2 */  srl        $t1, $t0, 3
    /* 78988 80077D88 00892020 */  add        $a0, $a0, $t1 /* handwritten instruction */
    /* 7898C 80077D8C 02474822 */  sub        $t1, $s2, $a3 /* handwritten instruction */
    /* 78990 80077D90 1920003B */  blez       $t1, .L80077E80
    /* 78994 80077D94 00000000 */   nop
  .L80077D98:
    /* 78998 80077D98 0C01DEFC */  jal        mpegHuffmanCode
    /* 7899C 80077D9C 00000000 */   nop
    /* 789A0 80077DA0 12200007 */  beqz       $s1, .L80077DC0
    /* 789A4 80077DA4 0009B020 */   add       $s6, $zero, $t1 /* handwritten instruction */
    /* 789A8 80077DA8 240A000F */  addiu      $t2, $zero, 0xF
    /* 789AC 80077DAC 144A0004 */  bne        $v0, $t2, .L80077DC0
    /* 789B0 80077DB0 00000000 */   nop
    /* 789B4 80077DB4 0C01DF2E */  jal        mpegHuffmanGetBits
    /* 789B8 80077DB8 00000000 */   nop
    /* 789BC 80077DBC 2042000F */  addi       $v0, $v0, 0xF /* handwritten instruction */
  .L80077DC0:
    /* 789C0 80077DC0 5040000F */  beql       $v0, $zero, .L80077E00
    /* 789C4 80077DC4 A2800000 */   sb        $zero, 0x0($s4)
    /* 789C8 80077DC8 80890000 */  lb         $t1, 0x0($a0)
    /* 789CC 80077DCC 240B0007 */  addiu      $t3, $zero, 0x7
    /* 789D0 80077DD0 310A0007 */  andi       $t2, $t0, 0x7
    /* 789D4 80077DD4 214C0001 */  addi       $t4, $t2, 0x1 /* handwritten instruction */
    /* 789D8 80077DD8 000C60C2 */  srl        $t4, $t4, 3
    /* 789DC 80077DDC 008C2020 */  add        $a0, $a0, $t4 /* handwritten instruction */
    /* 789E0 80077DE0 016A5022 */  sub        $t2, $t3, $t2 /* handwritten instruction */
    /* 789E4 80077DE4 01494806 */  srlv       $t1, $t1, $t2
    /* 789E8 80077DE8 31290001 */  andi       $t1, $t1, 0x1
    /* 789EC 80077DEC 21080001 */  addi       $t0, $t0, 0x1 /* handwritten instruction */
    /* 789F0 80077DF0 240A0001 */  addiu      $t2, $zero, 0x1
    /* 789F4 80077DF4 51200002 */  beql       $t1, $zero, .L80077E00
    /* 789F8 80077DF8 A2800000 */   sb        $zero, 0x0($s4)
    /* 789FC 80077DFC A28A0000 */  sb         $t2, 0x0($s4)
  .L80077E00:
    /* 78A00 80077E00 12200008 */  beqz       $s1, .L80077E24
    /* 78A04 80077E04 0002B820 */   add       $s7, $zero, $v0 /* handwritten instruction */
    /* 78A08 80077E08 240A000F */  addiu      $t2, $zero, 0xF
    /* 78A0C 80077E0C 16CA0005 */  bne        $s6, $t2, .L80077E24
    /* 78A10 80077E10 00000000 */   nop
    /* 78A14 80077E14 0C01DF2E */  jal        mpegHuffmanGetBits
    /* 78A18 80077E18 00000000 */   nop
    /* 78A1C 80077E1C 2056000F */  addi       $s6, $v0, 0xF /* handwritten instruction */
    /* 78A20 80077E20 00171020 */  add        $v0, $zero, $s7 /* handwritten instruction */
  .L80077E24:
    /* 78A24 80077E24 A6620000 */  sh         $v0, 0x0($s3)
    /* 78A28 80077E28 A6760002 */  sh         $s6, 0x2($s3)
    /* 78A2C 80077E2C 22730004 */  addi       $s3, $s3, 0x4 /* handwritten instruction */
    /* 78A30 80077E30 52C0000F */  beql       $s6, $zero, .L80077E70
    /* 78A34 80077E34 A2800001 */   sb        $zero, 0x1($s4)
    /* 78A38 80077E38 80890000 */  lb         $t1, 0x0($a0)
    /* 78A3C 80077E3C 240B0007 */  addiu      $t3, $zero, 0x7
    /* 78A40 80077E40 310A0007 */  andi       $t2, $t0, 0x7
    /* 78A44 80077E44 214C0001 */  addi       $t4, $t2, 0x1 /* handwritten instruction */
    /* 78A48 80077E48 000C60C2 */  srl        $t4, $t4, 3
    /* 78A4C 80077E4C 008C2020 */  add        $a0, $a0, $t4 /* handwritten instruction */
    /* 78A50 80077E50 016A5022 */  sub        $t2, $t3, $t2 /* handwritten instruction */
    /* 78A54 80077E54 01494806 */  srlv       $t1, $t1, $t2
    /* 78A58 80077E58 31290001 */  andi       $t1, $t1, 0x1
    /* 78A5C 80077E5C 21080001 */  addi       $t0, $t0, 0x1 /* handwritten instruction */
    /* 78A60 80077E60 240A0001 */  addiu      $t2, $zero, 0x1
    /* 78A64 80077E64 51200002 */  beql       $t1, $zero, .L80077E70
    /* 78A68 80077E68 A2800001 */   sb        $zero, 0x1($s4)
    /* 78A6C 80077E6C A28A0001 */  sb         $t2, 0x1($s4)
  .L80077E70:
    /* 78A70 80077E70 20E70002 */  addi       $a3, $a3, 0x2 /* handwritten instruction */
    /* 78A74 80077E74 02474822 */  sub        $t1, $s2, $a3 /* handwritten instruction */
    /* 78A78 80077E78 1D20FFC7 */  bgtz       $t1, .L80077D98
    /* 78A7C 80077E7C 22940002 */   addi      $s4, $s4, 0x2 /* handwritten instruction */
  .L80077E80:
    /* 78A80 80077E80 ACA80000 */  sw         $t0, 0x0($a1)
    /* 78A84 80077E84 8FA80048 */  lw         $t0, 0x48($sp)
    /* 78A88 80077E88 8FA9004C */  lw         $t1, 0x4C($sp)
    /* 78A8C 80077E8C AD130000 */  sw         $s3, 0x0($t0)
    /* 78A90 80077E90 AD340000 */  sw         $s4, 0x0($t1)
    /* 78A94 80077E94 8FBF0000 */  lw         $ra, 0x0($sp)
    /* 78A98 80077E98 8FB00004 */  lw         $s0, 0x4($sp)
    /* 78A9C 80077E9C 8FB10008 */  lw         $s1, 0x8($sp)
    /* 78AA0 80077EA0 8FB2000C */  lw         $s2, 0xC($sp)
    /* 78AA4 80077EA4 8FB30010 */  lw         $s3, 0x10($sp)
    /* 78AA8 80077EA8 8FB40014 */  lw         $s4, 0x14($sp)
    /* 78AAC 80077EAC 8FB50018 */  lw         $s5, 0x18($sp)
    /* 78AB0 80077EB0 8FB6001C */  lw         $s6, 0x1C($sp)
    /* 78AB4 80077EB4 8FB70020 */  lw         $s7, 0x20($sp)
    /* 78AB8 80077EB8 8FBE0024 */  lw         $fp, 0x24($sp)
    /* 78ABC 80077EBC 8FBC0028 */  lw         $gp, 0x28($sp)
    /* 78AC0 80077EC0 8FBF002C */  lw         $ra, 0x2C($sp)
    /* 78AC4 80077EC4 27BD0030 */  addiu      $sp, $sp, 0x30
    /* 78AC8 80077EC8 03E00008 */  jr         $ra
    /* 78ACC 80077ECC 00071020 */   add       $v0, $zero, $a3 /* handwritten instruction */
endlabel mpegHuffmanPairs

/* Handwritten function */

/* Layer 3: reads the groups of four small values. */
glabel mpegHuffmanQuads
    /* 78AD0 80077ED0 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 78AD4 80077ED4 AFBF0000 */  sw         $ra, 0x0($sp)
    /* 78AD8 80077ED8 AFB00004 */  sw         $s0, 0x4($sp)
    /* 78ADC 80077EDC AFB10008 */  sw         $s1, 0x8($sp)
    /* 78AE0 80077EE0 AFB2000C */  sw         $s2, 0xC($sp)
    /* 78AE4 80077EE4 AFB30010 */  sw         $s3, 0x10($sp)
    /* 78AE8 80077EE8 AFB40014 */  sw         $s4, 0x14($sp)
    /* 78AEC 80077EEC AFB50018 */  sw         $s5, 0x18($sp)
    /* 78AF0 80077EF0 AFB6001C */  sw         $s6, 0x1C($sp)
    /* 78AF4 80077EF4 AFB70020 */  sw         $s7, 0x20($sp)
    /* 78AF8 80077EF8 AFBE0024 */  sw         $fp, 0x24($sp)
    /* 78AFC 80077EFC AFBC0028 */  sw         $gp, 0x28($sp)
    /* 78B00 80077F00 AFBF002C */  sw         $ra, 0x2C($sp)
    /* 78B04 80077F04 8CA80000 */  lw         $t0, 0x0($a1)
    /* 78B08 80077F08 00068080 */  sll        $s0, $a2, 2
    /* 78B0C 80077F0C 3C09800C */  lui        $t1, %hi(D_800C09D0)
    /* 78B10 80077F10 252909D0 */  addiu      $t1, $t1, %lo(D_800C09D0)
    /* 78B14 80077F14 02098020 */  add        $s0, $s0, $t1 /* handwritten instruction */
    /* 78B18 80077F18 8E100000 */  lw         $s0, 0x0($s0)
    /* 78B1C 80077F1C 8FB20040 */  lw         $s2, 0x40($sp)
    /* 78B20 80077F20 8FB30044 */  lw         $s3, 0x44($sp)
    /* 78B24 80077F24 8FB40048 */  lw         $s4, 0x48($sp)
    /* 78B28 80077F28 8E730000 */  lw         $s3, 0x0($s3)
    /* 78B2C 80077F2C 8E940000 */  lw         $s4, 0x0($s4)
    /* 78B30 80077F30 000848C2 */  srl        $t1, $t0, 3
    /* 78B34 80077F34 00892020 */  add        $a0, $a0, $t1 /* handwritten instruction */
    /* 78B38 80077F38 02484822 */  sub        $t1, $s2, $t0 /* handwritten instruction */
    /* 78B3C 80077F3C 19200037 */  blez       $t1, .L8007801C
    /* 78B40 80077F40 00000000 */   nop
    /* 78B44 80077F44 20E9FDC0 */  addi       $t1, $a3, -0x240 /* handwritten instruction */
    /* 78B48 80077F48 05210034 */  bgez       $t1, .L8007801C
    /* 78B4C 80077F4C 00000000 */   nop
  .L80077F50:
    /* 78B50 80077F50 0C01DEFC */  jal        mpegHuffmanCode
    /* 78B54 80077F54 00000000 */   nop
    /* 78B58 80077F58 000258C2 */  srl        $t3, $v0, 3
    /* 78B5C 80077F5C 316B0001 */  andi       $t3, $t3, 0x1
    /* 78B60 80077F60 00026082 */  srl        $t4, $v0, 2
    /* 78B64 80077F64 318C0001 */  andi       $t4, $t4, 0x1
    /* 78B68 80077F68 00026842 */  srl        $t5, $v0, 1
    /* 78B6C 80077F6C 31AD0001 */  andi       $t5, $t5, 0x1
    /* 78B70 80077F70 304E0001 */  andi       $t6, $v0, 0x1
    /* 78B74 80077F74 A66B0000 */  sh         $t3, 0x0($s3)
    /* 78B78 80077F78 A66C0002 */  sh         $t4, 0x2($s3)
    /* 78B7C 80077F7C A66D0004 */  sh         $t5, 0x4($s3)
    /* 78B80 80077F80 A66E0006 */  sh         $t6, 0x6($s3)
    /* 78B84 80077F84 0C01DF2E */  jal        mpegHuffmanGetBits
    /* 78B88 80077F88 24110004 */   addiu     $s1, $zero, 0x4
    /* 78B8C 80077F8C 24110003 */  addiu      $s1, $zero, 0x3
    /* 78B90 80077F90 A2820000 */  sb         $v0, 0x0($s4)
    /* 78B94 80077F94 11600003 */  beqz       $t3, .L80077FA4
    /* 78B98 80077F98 02224806 */   srlv      $t1, $v0, $s1
    /* 78B9C 80077F9C 01695824 */  and        $t3, $t3, $t1
    /* 78BA0 80077FA0 2231FFFF */  addi       $s1, $s1, -0x1 /* handwritten instruction */
  .L80077FA4:
    /* 78BA4 80077FA4 11800004 */  beqz       $t4, .L80077FB8
    /* 78BA8 80077FA8 A28B0000 */   sb        $t3, 0x0($s4)
    /* 78BAC 80077FAC 02224806 */  srlv       $t1, $v0, $s1
    /* 78BB0 80077FB0 01896024 */  and        $t4, $t4, $t1
    /* 78BB4 80077FB4 2231FFFF */  addi       $s1, $s1, -0x1 /* handwritten instruction */
  .L80077FB8:
    /* 78BB8 80077FB8 11A00004 */  beqz       $t5, .L80077FCC
    /* 78BBC 80077FBC A28C0001 */   sb        $t4, 0x1($s4)
    /* 78BC0 80077FC0 02224806 */  srlv       $t1, $v0, $s1
    /* 78BC4 80077FC4 01A96824 */  and        $t5, $t5, $t1
    /* 78BC8 80077FC8 2231FFFF */  addi       $s1, $s1, -0x1 /* handwritten instruction */
  .L80077FCC:
    /* 78BCC 80077FCC 11C00004 */  beqz       $t6, .L80077FE0
    /* 78BD0 80077FD0 A28D0002 */   sb        $t5, 0x2($s4)
    /* 78BD4 80077FD4 02224806 */  srlv       $t1, $v0, $s1
    /* 78BD8 80077FD8 01C97024 */  and        $t6, $t6, $t1
    /* 78BDC 80077FDC 2231FFFF */  addi       $s1, $s1, -0x1 /* handwritten instruction */
  .L80077FE0:
    /* 78BE0 80077FE0 A28E0003 */  sb         $t6, 0x3($s4)
    /* 78BE4 80077FE4 22310001 */  addi       $s1, $s1, 0x1 /* handwritten instruction */
    /* 78BE8 80077FE8 31090007 */  andi       $t1, $t0, 0x7
    /* 78BEC 80077FEC 01314822 */  sub        $t1, $t1, $s1 /* handwritten instruction */
    /* 78BF0 80077FF0 05210002 */  bgez       $t1, .L80077FFC
    /* 78BF4 80077FF4 01114022 */   sub       $t0, $t0, $s1 /* handwritten instruction */
    /* 78BF8 80077FF8 2084FFFF */  addi       $a0, $a0, -0x1 /* handwritten instruction */
  .L80077FFC:
    /* 78BFC 80077FFC 22730008 */  addi       $s3, $s3, 0x8 /* handwritten instruction */
    /* 78C00 80078000 22940004 */  addi       $s4, $s4, 0x4 /* handwritten instruction */
    /* 78C04 80078004 20E70004 */  addi       $a3, $a3, 0x4 /* handwritten instruction */
    /* 78C08 80078008 20E9FDC0 */  addi       $t1, $a3, -0x240 /* handwritten instruction */
    /* 78C0C 8007800C 05210003 */  bgez       $t1, .L8007801C
    /* 78C10 80078010 02484822 */   sub       $t1, $s2, $t0 /* handwritten instruction */
    /* 78C14 80078014 1D20FFCE */  bgtz       $t1, .L80077F50
    /* 78C18 80078018 00000000 */   nop
  .L8007801C:
    /* 78C1C 8007801C ACA80000 */  sw         $t0, 0x0($a1)
    /* 78C20 80078020 8FA80044 */  lw         $t0, 0x44($sp)
    /* 78C24 80078024 8FA90048 */  lw         $t1, 0x48($sp)
    /* 78C28 80078028 AD130000 */  sw         $s3, 0x0($t0)
    /* 78C2C 8007802C AD340000 */  sw         $s4, 0x0($t1)
    /* 78C30 80078030 8FBF0000 */  lw         $ra, 0x0($sp)
    /* 78C34 80078034 8FB00004 */  lw         $s0, 0x4($sp)
    /* 78C38 80078038 8FB10008 */  lw         $s1, 0x8($sp)
    /* 78C3C 8007803C 8FB2000C */  lw         $s2, 0xC($sp)
    /* 78C40 80078040 8FB30010 */  lw         $s3, 0x10($sp)
    /* 78C44 80078044 8FB40014 */  lw         $s4, 0x14($sp)
    /* 78C48 80078048 8FB50018 */  lw         $s5, 0x18($sp)
    /* 78C4C 8007804C 8FB6001C */  lw         $s6, 0x1C($sp)
    /* 78C50 80078050 8FB70020 */  lw         $s7, 0x20($sp)
    /* 78C54 80078054 8FBE0024 */  lw         $fp, 0x24($sp)
    /* 78C58 80078058 8FBC0028 */  lw         $gp, 0x28($sp)
    /* 78C5C 8007805C 8FBF002C */  lw         $ra, 0x2C($sp)
    /* 78C60 80078060 27BD0030 */  addiu      $sp, $sp, 0x30
    /* 78C64 80078064 03E00008 */  jr         $ra
    /* 78C68 80078068 00071020 */   add       $v0, $zero, $a3 /* handwritten instruction */
endlabel mpegHuffmanQuads
    /* 78C6C 8007806C 00000000 */  nop
