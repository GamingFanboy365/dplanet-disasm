.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* libultra audio: takes a note off the list of sounding notes. */
glabel __n_unmapVoice
    /* 7A2F0 800796F0 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 7A2F4 800796F4 AFA00004 */  sw         $zero, 0x4($sp)
    /* 7A2F8 800796F8 8C8E0064 */  lw         $t6, 0x64($a0)
    /* 7A2FC 800796FC AFAE0000 */  sw         $t6, 0x0($sp)
    /* 7A300 80079700 8FAF0000 */  lw         $t7, 0x0($sp)
    /* 7A304 80079704 11E00026 */  beqz       $t7, .L800797A0
    /* 7A308 80079708 00000000 */   nop
  .L8007970C:
    /* 7A30C 8007970C 8FB80000 */  lw         $t8, 0x0($sp)
    /* 7A310 80079710 27190004 */  addiu      $t9, $t8, 0x4
    /* 7A314 80079714 1725001C */  bne        $t9, $a1, .L80079788
    /* 7A318 80079718 00000000 */   nop
    /* 7A31C 8007971C 8FA80004 */  lw         $t0, 0x4($sp)
    /* 7A320 80079720 11000006 */  beqz       $t0, .L8007973C
    /* 7A324 80079724 00000000 */   nop
    /* 7A328 80079728 8FA90000 */  lw         $t1, 0x0($sp)
    /* 7A32C 8007972C 8FAB0004 */  lw         $t3, 0x4($sp)
    /* 7A330 80079730 8D2A0000 */  lw         $t2, 0x0($t1)
    /* 7A334 80079734 10000004 */  b          .L80079748
    /* 7A338 80079738 AD6A0000 */   sw        $t2, 0x0($t3)
  .L8007973C:
    /* 7A33C 8007973C 8FAC0000 */  lw         $t4, 0x0($sp)
    /* 7A340 80079740 8D8D0000 */  lw         $t5, 0x0($t4)
    /* 7A344 80079744 AC8D0064 */  sw         $t5, 0x64($a0)
  .L80079748:
    /* 7A348 80079748 8C8E0068 */  lw         $t6, 0x68($a0)
    /* 7A34C 8007974C 8FAF0000 */  lw         $t7, 0x0($sp)
    /* 7A350 80079750 15CF0003 */  bne        $t6, $t7, .L80079760
    /* 7A354 80079754 00000000 */   nop
    /* 7A358 80079758 8FB80004 */  lw         $t8, 0x4($sp)
    /* 7A35C 8007975C AC980068 */  sw         $t8, 0x68($a0)
  .L80079760:
    /* 7A360 80079760 8C99006C */  lw         $t9, 0x6C($a0)
    /* 7A364 80079764 8FA80000 */  lw         $t0, 0x0($sp)
    /* 7A368 80079768 AD190000 */  sw         $t9, 0x0($t0)
    /* 7A36C 8007976C 8FA90000 */  lw         $t1, 0x0($sp)
    /* 7A370 80079770 AC89006C */  sw         $t1, 0x6C($a0)
    /* 7A374 80079774 908A0089 */  lbu        $t2, 0x89($a0)
    /* 7A378 80079778 254BFFFF */  addiu      $t3, $t2, -0x1
    /* 7A37C 8007977C A08B0089 */  sb         $t3, 0x89($a0)
    /* 7A380 80079780 10000009 */  b          .L800797A8
    /* 7A384 80079784 00000000 */   nop
  .L80079788:
    /* 7A388 80079788 8FAC0000 */  lw         $t4, 0x0($sp)
    /* 7A38C 8007978C AFAC0004 */  sw         $t4, 0x4($sp)
    /* 7A390 80079790 8FAD0000 */  lw         $t5, 0x0($sp)
    /* 7A394 80079794 8DAE0000 */  lw         $t6, 0x0($t5)
    /* 7A398 80079798 15C0FFDC */  bnez       $t6, .L8007970C
    /* 7A39C 8007979C AFAE0000 */   sw        $t6, 0x0($sp)
  .L800797A0:
    /* 7A3A0 800797A0 10000001 */  b          .L800797A8
    /* 7A3A4 800797A4 00000000 */   nop
  .L800797A8:
    /* 7A3A8 800797A8 03E00008 */  jr         $ra
    /* 7A3AC 800797AC 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel __n_unmapVoice

/* libultra audio: lets a note fade out. */
glabel __n_seqpReleaseVoice
    /* 7A3B0 800797B0 27BDFFC0 */  addiu      $sp, $sp, -0x40
    /* 7A3B4 800797B4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7A3B8 800797B8 AFA40040 */  sw         $a0, 0x40($sp)
    /* 7A3BC 800797BC AFA50044 */  sw         $a1, 0x44($sp)
    /* 7A3C0 800797C0 AFA60048 */  sw         $a2, 0x48($sp)
    /* 7A3C4 800797C4 8FAE0044 */  lw         $t6, 0x44($sp)
    /* 7A3C8 800797C8 8DCF0010 */  lw         $t7, 0x10($t6)
    /* 7A3CC 800797CC AFAF002C */  sw         $t7, 0x2C($sp)
    /* 7A3D0 800797D0 8FB8002C */  lw         $t8, 0x2C($sp)
    /* 7A3D4 800797D4 93190034 */  lbu        $t9, 0x34($t8)
    /* 7A3D8 800797D8 1720002C */  bnez       $t9, .L8007988C
    /* 7A3DC 800797DC 00000000 */   nop
    /* 7A3E0 800797E0 8FA80040 */  lw         $t0, 0x40($sp)
    /* 7A3E4 800797E4 8D090050 */  lw         $t1, 0x50($t0)
    /* 7A3E8 800797E8 AFA90028 */  sw         $t1, 0x28($sp)
    /* 7A3EC 800797EC 8FAA0028 */  lw         $t2, 0x28($sp)
    /* 7A3F0 800797F0 11400026 */  beqz       $t2, .L8007988C
    /* 7A3F4 800797F4 00000000 */   nop
  .L800797F8:
    /* 7A3F8 800797F8 8FAB0028 */  lw         $t3, 0x28($sp)
    /* 7A3FC 800797FC 8D6C0000 */  lw         $t4, 0x0($t3)
    /* 7A400 80079800 AFAC0024 */  sw         $t4, 0x24($sp)
    /* 7A404 80079804 8FAD0028 */  lw         $t5, 0x28($sp)
    /* 7A408 80079808 AFAD0020 */  sw         $t5, 0x20($sp)
    /* 7A40C 8007980C 8FAE0024 */  lw         $t6, 0x24($sp)
    /* 7A410 80079810 AFAE001C */  sw         $t6, 0x1C($sp)
    /* 7A414 80079814 8FAF0020 */  lw         $t7, 0x20($sp)
    /* 7A418 80079818 24010006 */  addiu      $at, $zero, 0x6
    /* 7A41C 8007981C 85F8000C */  lh         $t8, 0xC($t7)
    /* 7A420 80079820 17010015 */  bne        $t8, $at, .L80079878
    /* 7A424 80079824 00000000 */   nop
    /* 7A428 80079828 8FB90020 */  lw         $t9, 0x20($sp)
    /* 7A42C 8007982C 8FA90044 */  lw         $t1, 0x44($sp)
    /* 7A430 80079830 8F280010 */  lw         $t0, 0x10($t9)
    /* 7A434 80079834 15090010 */  bne        $t0, $t1, .L80079878
    /* 7A438 80079838 00000000 */   nop
    /* 7A43C 8007983C 8FAA001C */  lw         $t2, 0x1C($sp)
    /* 7A440 80079840 11400007 */  beqz       $t2, .L80079860
    /* 7A444 80079844 00000000 */   nop
    /* 7A448 80079848 8FAB001C */  lw         $t3, 0x1C($sp)
    /* 7A44C 8007984C 8FAD0020 */  lw         $t5, 0x20($sp)
    /* 7A450 80079850 8D6C0008 */  lw         $t4, 0x8($t3)
    /* 7A454 80079854 8DAE0008 */  lw         $t6, 0x8($t5)
    /* 7A458 80079858 018E7821 */  addu       $t7, $t4, $t6
    /* 7A45C 8007985C AD6F0008 */  sw         $t7, 0x8($t3)
  .L80079860:
    /* 7A460 80079860 0C018EA5 */  jal        alUnlink
    /* 7A464 80079864 8FA40028 */   lw        $a0, 0x28($sp)
    /* 7A468 80079868 8FA50040 */  lw         $a1, 0x40($sp)
    /* 7A46C 8007986C 8FA40028 */  lw         $a0, 0x28($sp)
    /* 7A470 80079870 0C018E98 */  jal        alLink
    /* 7A474 80079874 24A50048 */   addiu     $a1, $a1, 0x48
  .L80079878:
    /* 7A478 80079878 8FB80024 */  lw         $t8, 0x24($sp)
    /* 7A47C 8007987C AFB80028 */  sw         $t8, 0x28($sp)
    /* 7A480 80079880 8FB90028 */  lw         $t9, 0x28($sp)
    /* 7A484 80079884 1720FFDC */  bnez       $t9, .L800797F8
    /* 7A488 80079888 00000000 */   nop
  .L8007988C:
    /* 7A48C 8007988C 8FA8002C */  lw         $t0, 0x2C($sp)
    /* 7A490 80079890 A1000033 */  sb         $zero, 0x33($t0)
    /* 7A494 80079894 8FAA002C */  lw         $t2, 0x2C($sp)
    /* 7A498 80079898 24090003 */  addiu      $t1, $zero, 0x3
    /* 7A49C 8007989C A1490034 */  sb         $t1, 0x34($t2)
    /* 7A4A0 800798A0 8FAD002C */  lw         $t5, 0x2C($sp)
    /* 7A4A4 800798A4 A1A00030 */  sb         $zero, 0x30($t5)
    /* 7A4A8 800798A8 8FAC0040 */  lw         $t4, 0x40($sp)
    /* 7A4AC 800798AC 8FAF0048 */  lw         $t7, 0x48($sp)
    /* 7A4B0 800798B0 8FB8002C */  lw         $t8, 0x2C($sp)
    /* 7A4B4 800798B4 8D8E001C */  lw         $t6, 0x1C($t4)
    /* 7A4B8 800798B8 01CF5821 */  addu       $t3, $t6, $t7
    /* 7A4BC 800798BC AF0B0024 */  sw         $t3, 0x24($t8)
    /* 7A4C0 800798C0 8FA40044 */  lw         $a0, 0x44($sp)
    /* 7A4C4 800798C4 0C01F0B4 */  jal        n_alSynSetPriority
    /* 7A4C8 800798C8 00002825 */   or        $a1, $zero, $zero
    /* 7A4CC 800798CC 8FA40044 */  lw         $a0, 0x44($sp)
    /* 7A4D0 800798D0 00002825 */  or         $a1, $zero, $zero
    /* 7A4D4 800798D4 0C01B054 */  jal        n_alSynSetVol
    /* 7A4D8 800798D8 8FA60048 */   lw        $a2, 0x48($sp)
    /* 7A4DC 800798DC 24190005 */  addiu      $t9, $zero, 0x5
    /* 7A4E0 800798E0 A7B90030 */  sh         $t9, 0x30($sp)
    /* 7A4E4 800798E4 8FA80044 */  lw         $t0, 0x44($sp)
    /* 7A4E8 800798E8 AFA80034 */  sw         $t0, 0x34($sp)
    /* 7A4EC 800798EC 8FA90048 */  lw         $t1, 0x48($sp)
    /* 7A4F0 800798F0 252A7D00 */  addiu      $t2, $t1, 0x7D00
    /* 7A4F4 800798F4 AFAA0048 */  sw         $t2, 0x48($sp)
    /* 7A4F8 800798F8 8FA40040 */  lw         $a0, 0x40($sp)
    /* 7A4FC 800798FC 27A50030 */  addiu      $a1, $sp, 0x30
    /* 7A500 80079900 8FA60048 */  lw         $a2, 0x48($sp)
    /* 7A504 80079904 00003825 */  or         $a3, $zero, $zero
    /* 7A508 80079908 0C01AE9C */  jal        n_alEvtqPostEvent
    /* 7A50C 8007990C 24840048 */   addiu     $a0, $a0, 0x48
    /* 7A510 80079910 10000001 */  b          .L80079918
    /* 7A514 80079914 00000000 */   nop
  .L80079918:
    /* 7A518 80079918 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7A51C 8007991C 27BD0040 */  addiu      $sp, $sp, 0x40
    /* 7A520 80079920 03E00008 */  jr         $ra
    /* 7A524 80079924 00000000 */   nop
endlabel __n_seqpReleaseVoice

/* libultra audio: does a note still need its end event? */
glabel __n_voiceNeedsNoteKill
    /* 7A528 80079928 27BDFFD0 */  addiu      $sp, $sp, -0x30
    /* 7A52C 8007992C AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7A530 80079930 AFA40030 */  sw         $a0, 0x30($sp)
    /* 7A534 80079934 AFA50034 */  sw         $a1, 0x34($sp)
    /* 7A538 80079938 AFA60038 */  sw         $a2, 0x38($sp)
    /* 7A53C 8007993C AFA00020 */  sw         $zero, 0x20($sp)
    /* 7A540 80079940 240E0001 */  addiu      $t6, $zero, 0x1
    /* 7A544 80079944 A3AE001F */  sb         $t6, 0x1F($sp)
    /* 7A548 80079948 8FAF0030 */  lw         $t7, 0x30($sp)
    /* 7A54C 8007994C 8DF80050 */  lw         $t8, 0x50($t7)
    /* 7A550 80079950 AFB8002C */  sw         $t8, 0x2C($sp)
    /* 7A554 80079954 8FB9002C */  lw         $t9, 0x2C($sp)
    /* 7A558 80079958 13200033 */  beqz       $t9, .L80079A28
    /* 7A55C 8007995C 00000000 */   nop
  .L80079960:
    /* 7A560 80079960 8FA8002C */  lw         $t0, 0x2C($sp)
    /* 7A564 80079964 8D090000 */  lw         $t1, 0x0($t0)
    /* 7A568 80079968 AFA90028 */  sw         $t1, 0x28($sp)
    /* 7A56C 8007996C 8FAA002C */  lw         $t2, 0x2C($sp)
    /* 7A570 80079970 AFAA0024 */  sw         $t2, 0x24($sp)
    /* 7A574 80079974 8FAC0024 */  lw         $t4, 0x24($sp)
    /* 7A578 80079978 8FAB0020 */  lw         $t3, 0x20($sp)
    /* 7A57C 8007997C 8D8D0008 */  lw         $t5, 0x8($t4)
    /* 7A580 80079980 016D7021 */  addu       $t6, $t3, $t5
    /* 7A584 80079984 AFAE0020 */  sw         $t6, 0x20($sp)
    /* 7A588 80079988 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 7A58C 8007998C 24010005 */  addiu      $at, $zero, 0x5
    /* 7A590 80079990 85F8000C */  lh         $t8, 0xC($t7)
    /* 7A594 80079994 1701001F */  bne        $t8, $at, .L80079A14
    /* 7A598 80079998 00000000 */   nop
    /* 7A59C 8007999C 8FB90024 */  lw         $t9, 0x24($sp)
    /* 7A5A0 800799A0 8FA90034 */  lw         $t1, 0x34($sp)
    /* 7A5A4 800799A4 8F280010 */  lw         $t0, 0x10($t9)
    /* 7A5A8 800799A8 1509001A */  bne        $t0, $t1, .L80079A14
    /* 7A5AC 800799AC 00000000 */   nop
    /* 7A5B0 800799B0 8FAA0020 */  lw         $t2, 0x20($sp)
    /* 7A5B4 800799B4 8FAC0038 */  lw         $t4, 0x38($sp)
    /* 7A5B8 800799B8 018A082A */  slt        $at, $t4, $t2
    /* 7A5BC 800799BC 10200012 */  beqz       $at, .L80079A08
    /* 7A5C0 800799C0 00000000 */   nop
    /* 7A5C4 800799C4 8FAB0028 */  lw         $t3, 0x28($sp)
    /* 7A5C8 800799C8 11600007 */  beqz       $t3, .L800799E8
    /* 7A5CC 800799CC 00000000 */   nop
    /* 7A5D0 800799D0 8FAD0028 */  lw         $t5, 0x28($sp)
    /* 7A5D4 800799D4 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 7A5D8 800799D8 8DAE0008 */  lw         $t6, 0x8($t5)
    /* 7A5DC 800799DC 8DF80008 */  lw         $t8, 0x8($t7)
    /* 7A5E0 800799E0 01D8C821 */  addu       $t9, $t6, $t8
    /* 7A5E4 800799E4 ADB90008 */  sw         $t9, 0x8($t5)
  .L800799E8:
    /* 7A5E8 800799E8 0C018EA5 */  jal        alUnlink
    /* 7A5EC 800799EC 8FA4002C */   lw        $a0, 0x2C($sp)
    /* 7A5F0 800799F0 8FA50030 */  lw         $a1, 0x30($sp)
    /* 7A5F4 800799F4 8FA4002C */  lw         $a0, 0x2C($sp)
    /* 7A5F8 800799F8 0C018E98 */  jal        alLink
    /* 7A5FC 800799FC 24A50048 */   addiu     $a1, $a1, 0x48
    /* 7A600 80079A00 10000002 */  b          .L80079A0C
    /* 7A604 80079A04 00000000 */   nop
  .L80079A08:
    /* 7A608 80079A08 A3A0001F */  sb         $zero, 0x1F($sp)
  .L80079A0C:
    /* 7A60C 80079A0C 10000006 */  b          .L80079A28
    /* 7A610 80079A10 00000000 */   nop
  .L80079A14:
    /* 7A614 80079A14 8FA80028 */  lw         $t0, 0x28($sp)
    /* 7A618 80079A18 AFA8002C */  sw         $t0, 0x2C($sp)
    /* 7A61C 80079A1C 8FA9002C */  lw         $t1, 0x2C($sp)
    /* 7A620 80079A20 1520FFCF */  bnez       $t1, .L80079960
    /* 7A624 80079A24 00000000 */   nop
  .L80079A28:
    /* 7A628 80079A28 10000003 */  b          .L80079A38
    /* 7A62C 80079A2C 93A2001F */   lbu       $v0, 0x1F($sp)
    /* 7A630 80079A30 10000001 */  b          .L80079A38
    /* 7A634 80079A34 00000000 */   nop
  .L80079A38:
    /* 7A638 80079A38 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7A63C 80079A3C 27BD0030 */  addiu      $sp, $sp, 0x30
    /* 7A640 80079A40 03E00008 */  jr         $ra
    /* 7A644 80079A44 00000000 */   nop
endlabel __n_voiceNeedsNoteKill

/* libultra audio: takes a note state for a key and channel. */
glabel __n_mapVoice
    /* 7A648 80079A48 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 7A64C 80079A4C 30A500FF */  andi       $a1, $a1, 0xFF
    /* 7A650 80079A50 30C600FF */  andi       $a2, $a2, 0xFF
    /* 7A654 80079A54 30E700FF */  andi       $a3, $a3, 0xFF
    /* 7A658 80079A58 8C8E006C */  lw         $t6, 0x6C($a0)
    /* 7A65C 80079A5C AFAE0004 */  sw         $t6, 0x4($sp)
    /* 7A660 80079A60 908F0089 */  lbu        $t7, 0x89($a0)
    /* 7A664 80079A64 90980088 */  lbu        $t8, 0x88($a0)
    /* 7A668 80079A68 030F082A */  slt        $at, $t8, $t7
    /* 7A66C 80079A6C 10200003 */  beqz       $at, .L80079A7C
    /* 7A670 80079A70 00000000 */   nop
    /* 7A674 80079A74 10000023 */  b          .L80079B04
    /* 7A678 80079A78 00001025 */   or        $v0, $zero, $zero
  .L80079A7C:
    /* 7A67C 80079A7C 8FB90004 */  lw         $t9, 0x4($sp)
    /* 7A680 80079A80 1320001C */  beqz       $t9, .L80079AF4
    /* 7A684 80079A84 00000000 */   nop
    /* 7A688 80079A88 8FA80004 */  lw         $t0, 0x4($sp)
    /* 7A68C 80079A8C 8D090000 */  lw         $t1, 0x0($t0)
    /* 7A690 80079A90 AC89006C */  sw         $t1, 0x6C($a0)
    /* 7A694 80079A94 8FAA0004 */  lw         $t2, 0x4($sp)
    /* 7A698 80079A98 AD400000 */  sw         $zero, 0x0($t2)
    /* 7A69C 80079A9C 8C8B0064 */  lw         $t3, 0x64($a0)
    /* 7A6A0 80079AA0 15600004 */  bnez       $t3, .L80079AB4
    /* 7A6A4 80079AA4 00000000 */   nop
    /* 7A6A8 80079AA8 8FAC0004 */  lw         $t4, 0x4($sp)
    /* 7A6AC 80079AAC 10000004 */  b          .L80079AC0
    /* 7A6B0 80079AB0 AC8C0064 */   sw        $t4, 0x64($a0)
  .L80079AB4:
    /* 7A6B4 80079AB4 8FAD0004 */  lw         $t5, 0x4($sp)
    /* 7A6B8 80079AB8 8C8E0068 */  lw         $t6, 0x68($a0)
    /* 7A6BC 80079ABC ADCD0000 */  sw         $t5, 0x0($t6)
  .L80079AC0:
    /* 7A6C0 80079AC0 8FAF0004 */  lw         $t7, 0x4($sp)
    /* 7A6C4 80079AC4 AC8F0068 */  sw         $t7, 0x68($a0)
    /* 7A6C8 80079AC8 8FB80004 */  lw         $t8, 0x4($sp)
    /* 7A6CC 80079ACC A3070031 */  sb         $a3, 0x31($t8)
    /* 7A6D0 80079AD0 8FB90004 */  lw         $t9, 0x4($sp)
    /* 7A6D4 80079AD4 A3250032 */  sb         $a1, 0x32($t9)
    /* 7A6D8 80079AD8 8FA80004 */  lw         $t0, 0x4($sp)
    /* 7A6DC 80079ADC A1060033 */  sb         $a2, 0x33($t0)
    /* 7A6E0 80079AE0 8FA90004 */  lw         $t1, 0x4($sp)
    /* 7A6E4 80079AE4 AD290014 */  sw         $t1, 0x14($t1)
    /* 7A6E8 80079AE8 908A0089 */  lbu        $t2, 0x89($a0)
    /* 7A6EC 80079AEC 254B0001 */  addiu      $t3, $t2, 0x1
    /* 7A6F0 80079AF0 A08B0089 */  sb         $t3, 0x89($a0)
  .L80079AF4:
    /* 7A6F4 80079AF4 10000003 */  b          .L80079B04
    /* 7A6F8 80079AF8 8FA20004 */   lw        $v0, 0x4($sp)
    /* 7A6FC 80079AFC 10000001 */  b          .L80079B04
    /* 7A700 80079B00 00000000 */   nop
  .L80079B04:
    /* 7A704 80079B04 03E00008 */  jr         $ra
    /* 7A708 80079B08 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel __n_mapVoice

/* libultra audio: finds the sounding note of a key and channel. */
glabel __n_lookupVoice
    /* 7A70C 80079B0C 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 7A710 80079B10 30A500FF */  andi       $a1, $a1, 0xFF
    /* 7A714 80079B14 30C600FF */  andi       $a2, $a2, 0xFF
    /* 7A718 80079B18 8C8E0064 */  lw         $t6, 0x64($a0)
    /* 7A71C 80079B1C AFAE0004 */  sw         $t6, 0x4($sp)
    /* 7A720 80079B20 8FAF0004 */  lw         $t7, 0x4($sp)
    /* 7A724 80079B24 11E00017 */  beqz       $t7, .L80079B84
    /* 7A728 80079B28 00000000 */   nop
  .L80079B2C:
    /* 7A72C 80079B2C 8FB80004 */  lw         $t8, 0x4($sp)
    /* 7A730 80079B30 93190032 */  lbu        $t9, 0x32($t8)
    /* 7A734 80079B34 1725000D */  bne        $t9, $a1, .L80079B6C
    /* 7A738 80079B38 00000000 */   nop
    /* 7A73C 80079B3C 93080031 */  lbu        $t0, 0x31($t8)
    /* 7A740 80079B40 1506000A */  bne        $t0, $a2, .L80079B6C
    /* 7A744 80079B44 00000000 */   nop
    /* 7A748 80079B48 93090035 */  lbu        $t1, 0x35($t8)
    /* 7A74C 80079B4C 24010003 */  addiu      $at, $zero, 0x3
    /* 7A750 80079B50 11210006 */  beq        $t1, $at, .L80079B6C
    /* 7A754 80079B54 00000000 */   nop
    /* 7A758 80079B58 24010004 */  addiu      $at, $zero, 0x4
    /* 7A75C 80079B5C 11210003 */  beq        $t1, $at, .L80079B6C
    /* 7A760 80079B60 00000000 */   nop
    /* 7A764 80079B64 1000000B */  b          .L80079B94
    /* 7A768 80079B68 8FA20004 */   lw        $v0, 0x4($sp)
  .L80079B6C:
    /* 7A76C 80079B6C 8FAA0004 */  lw         $t2, 0x4($sp)
    /* 7A770 80079B70 8D4B0000 */  lw         $t3, 0x0($t2)
    /* 7A774 80079B74 AFAB0004 */  sw         $t3, 0x4($sp)
    /* 7A778 80079B78 8FAC0004 */  lw         $t4, 0x4($sp)
    /* 7A77C 80079B7C 1580FFEB */  bnez       $t4, .L80079B2C
    /* 7A780 80079B80 00000000 */   nop
  .L80079B84:
    /* 7A784 80079B84 10000003 */  b          .L80079B94
    /* 7A788 80079B88 00001025 */   or        $v0, $zero, $zero
    /* 7A78C 80079B8C 10000001 */  b          .L80079B94
    /* 7A790 80079B90 00000000 */   nop
  .L80079B94:
    /* 7A794 80079B94 03E00008 */  jr         $ra
    /* 7A798 80079B98 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel __n_lookupVoice

/* libultra audio: finds the sample for key and velocity by halving. */
glabel __n_lookupSoundQuick
    /* 7A79C 80079B9C 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 7A7A0 80079BA0 30A500FF */  andi       $a1, $a1, 0xFF
    /* 7A7A4 80079BA4 30C600FF */  andi       $a2, $a2, 0xFF
    /* 7A7A8 80079BA8 30E700FF */  andi       $a3, $a3, 0xFF
    /* 7A7AC 80079BAC 8C8E0060 */  lw         $t6, 0x60($a0)
    /* 7A7B0 80079BB0 00077900 */  sll        $t7, $a3, 4
    /* 7A7B4 80079BB4 01E77823 */  subu       $t7, $t7, $a3
    /* 7A7B8 80079BB8 000F7880 */  sll        $t7, $t7, 2
    /* 7A7BC 80079BBC 01CFC021 */  addu       $t8, $t6, $t7
    /* 7A7C0 80079BC0 8F190000 */  lw         $t9, 0x0($t8)
    /* 7A7C4 80079BC4 AFB90014 */  sw         $t9, 0x14($sp)
    /* 7A7C8 80079BC8 24080001 */  addiu      $t0, $zero, 0x1
    /* 7A7CC 80079BCC AFA80010 */  sw         $t0, 0x10($sp)
    /* 7A7D0 80079BD0 8FA90014 */  lw         $t1, 0x14($sp)
    /* 7A7D4 80079BD4 852A000E */  lh         $t2, 0xE($t1)
    /* 7A7D8 80079BD8 AFAA000C */  sw         $t2, 0xC($sp)
    /* 7A7DC 80079BDC 8FAB000C */  lw         $t3, 0xC($sp)
    /* 7A7E0 80079BE0 8FAC0010 */  lw         $t4, 0x10($sp)
    /* 7A7E4 80079BE4 016C082A */  slt        $at, $t3, $t4
    /* 7A7E8 80079BE8 14200042 */  bnez       $at, .L80079CF4
    /* 7A7EC 80079BEC 00000000 */   nop
  .L80079BF0:
    /* 7A7F0 80079BF0 8FAD0010 */  lw         $t5, 0x10($sp)
    /* 7A7F4 80079BF4 8FAE000C */  lw         $t6, 0xC($sp)
    /* 7A7F8 80079BF8 01AE7821 */  addu       $t7, $t5, $t6
    /* 7A7FC 80079BFC 05E10003 */  bgez       $t7, .L80079C0C
    /* 7A800 80079C00 000FC043 */   sra       $t8, $t7, 1
    /* 7A804 80079C04 25E10001 */  addiu      $at, $t7, 0x1
    /* 7A808 80079C08 0001C043 */  sra        $t8, $at, 1
  .L80079C0C:
    /* 7A80C 80079C0C AFB80008 */  sw         $t8, 0x8($sp)
    /* 7A810 80079C10 8FA80008 */  lw         $t0, 0x8($sp)
    /* 7A814 80079C14 8FB90014 */  lw         $t9, 0x14($sp)
    /* 7A818 80079C18 00084880 */  sll        $t1, $t0, 2
    /* 7A81C 80079C1C 03295021 */  addu       $t2, $t9, $t1
    /* 7A820 80079C20 8D4B000C */  lw         $t3, 0xC($t2)
    /* 7A824 80079C24 8D6C0004 */  lw         $t4, 0x4($t3)
    /* 7A828 80079C28 AFAC0004 */  sw         $t4, 0x4($sp)
    /* 7A82C 80079C2C 8FAD0004 */  lw         $t5, 0x4($sp)
    /* 7A830 80079C30 91AE0002 */  lbu        $t6, 0x2($t5)
    /* 7A834 80079C34 00AE082A */  slt        $at, $a1, $t6
    /* 7A838 80079C38 14200015 */  bnez       $at, .L80079C90
    /* 7A83C 80079C3C 00000000 */   nop
    /* 7A840 80079C40 91AF0003 */  lbu        $t7, 0x3($t5)
    /* 7A844 80079C44 01E5082A */  slt        $at, $t7, $a1
    /* 7A848 80079C48 14200011 */  bnez       $at, .L80079C90
    /* 7A84C 80079C4C 00000000 */   nop
    /* 7A850 80079C50 91B80000 */  lbu        $t8, 0x0($t5)
    /* 7A854 80079C54 00D8082A */  slt        $at, $a2, $t8
    /* 7A858 80079C58 1420000D */  bnez       $at, .L80079C90
    /* 7A85C 80079C5C 00000000 */   nop
    /* 7A860 80079C60 91A80001 */  lbu        $t0, 0x1($t5)
    /* 7A864 80079C64 0106082A */  slt        $at, $t0, $a2
    /* 7A868 80079C68 14200009 */  bnez       $at, .L80079C90
    /* 7A86C 80079C6C 00000000 */   nop
    /* 7A870 80079C70 8FA90008 */  lw         $t1, 0x8($sp)
    /* 7A874 80079C74 8FB90014 */  lw         $t9, 0x14($sp)
    /* 7A878 80079C78 00095080 */  sll        $t2, $t1, 2
    /* 7A87C 80079C7C 032A5821 */  addu       $t3, $t9, $t2
    /* 7A880 80079C80 10000020 */  b          .L80079D04
    /* 7A884 80079C84 8D62000C */   lw        $v0, 0xC($t3)
    /* 7A888 80079C88 10000015 */  b          .L80079CE0
    /* 7A88C 80079C8C 00000000 */   nop
  .L80079C90:
    /* 7A890 80079C90 8FAC0004 */  lw         $t4, 0x4($sp)
    /* 7A894 80079C94 918E0002 */  lbu        $t6, 0x2($t4)
    /* 7A898 80079C98 00AE082A */  slt        $at, $a1, $t6
    /* 7A89C 80079C9C 14200009 */  bnez       $at, .L80079CC4
    /* 7A8A0 80079CA0 00000000 */   nop
    /* 7A8A4 80079CA4 918F0000 */  lbu        $t7, 0x0($t4)
    /* 7A8A8 80079CA8 00CF082A */  slt        $at, $a2, $t7
    /* 7A8AC 80079CAC 10200009 */  beqz       $at, .L80079CD4
    /* 7A8B0 80079CB0 00000000 */   nop
    /* 7A8B4 80079CB4 91980003 */  lbu        $t8, 0x3($t4)
    /* 7A8B8 80079CB8 0305082A */  slt        $at, $t8, $a1
    /* 7A8BC 80079CBC 14200005 */  bnez       $at, .L80079CD4
    /* 7A8C0 80079CC0 00000000 */   nop
  .L80079CC4:
    /* 7A8C4 80079CC4 8FAD0008 */  lw         $t5, 0x8($sp)
    /* 7A8C8 80079CC8 25A8FFFF */  addiu      $t0, $t5, -0x1
    /* 7A8CC 80079CCC 10000004 */  b          .L80079CE0
    /* 7A8D0 80079CD0 AFA8000C */   sw        $t0, 0xC($sp)
  .L80079CD4:
    /* 7A8D4 80079CD4 8FA90008 */  lw         $t1, 0x8($sp)
    /* 7A8D8 80079CD8 25390001 */  addiu      $t9, $t1, 0x1
    /* 7A8DC 80079CDC AFB90010 */  sw         $t9, 0x10($sp)
  .L80079CE0:
    /* 7A8E0 80079CE0 8FAA000C */  lw         $t2, 0xC($sp)
    /* 7A8E4 80079CE4 8FAB0010 */  lw         $t3, 0x10($sp)
    /* 7A8E8 80079CE8 014B082A */  slt        $at, $t2, $t3
    /* 7A8EC 80079CEC 1020FFC0 */  beqz       $at, .L80079BF0
    /* 7A8F0 80079CF0 00000000 */   nop
  .L80079CF4:
    /* 7A8F4 80079CF4 10000003 */  b          .L80079D04
    /* 7A8F8 80079CF8 00001025 */   or        $v0, $zero, $zero
    /* 7A8FC 80079CFC 10000001 */  b          .L80079D04
    /* 7A900 80079D00 00000000 */   nop
  .L80079D04:
    /* 7A904 80079D04 03E00008 */  jr         $ra
    /* 7A908 80079D08 27BD0018 */   addiu     $sp, $sp, 0x18
endlabel __n_lookupSoundQuick

/* libultra audio: volume of a note. */
glabel __n_vsVol
    /* 7A90C 80079D0C 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 7A910 80079D10 908E0036 */  lbu        $t6, 0x36($a0)
    /* 7A914 80079D14 908F0033 */  lbu        $t7, 0x33($a0)
    /* 7A918 80079D18 90990030 */  lbu        $t9, 0x30($a0)
    /* 7A91C 80079D1C 01CF0019 */  multu      $t6, $t7
    /* 7A920 80079D20 0000C012 */  mflo       $t8
    /* 7A924 80079D24 00000000 */  nop
    /* 7A928 80079D28 00000000 */  nop
    /* 7A92C 80079D2C 03190019 */  multu      $t8, $t9
    /* 7A930 80079D30 00004012 */  mflo       $t0
    /* 7A934 80079D34 00084983 */  sra        $t1, $t0, 6
    /* 7A938 80079D38 AFA90004 */  sw         $t1, 0x4($sp)
    /* 7A93C 80079D3C 8C8F0020 */  lw         $t7, 0x20($a0)
    /* 7A940 80079D40 84B90032 */  lh         $t9, 0x32($a1)
    /* 7A944 80079D44 908B0031 */  lbu        $t3, 0x31($a0)
    /* 7A948 80079D48 91F8000D */  lbu        $t8, 0xD($t7)
    /* 7A94C 80079D4C 8CAA0060 */  lw         $t2, 0x60($a1)
    /* 7A950 80079D50 000B6100 */  sll        $t4, $t3, 4
    /* 7A954 80079D54 03190019 */  multu      $t8, $t9
    /* 7A958 80079D58 018B6023 */  subu       $t4, $t4, $t3
    /* 7A95C 80079D5C 000C6080 */  sll        $t4, $t4, 2
    /* 7A960 80079D60 014C6821 */  addu       $t5, $t2, $t4
    /* 7A964 80079D64 91AE0009 */  lbu        $t6, 0x9($t5)
    /* 7A968 80079D68 00004012 */  mflo       $t0
    /* 7A96C 80079D6C 00000000 */  nop
    /* 7A970 80079D70 00000000 */  nop
    /* 7A974 80079D74 01C80019 */  multu      $t6, $t0
    /* 7A978 80079D78 00004812 */  mflo       $t1
    /* 7A97C 80079D7C 00095B83 */  sra        $t3, $t1, 14
    /* 7A980 80079D80 AFAB0000 */  sw         $t3, 0x0($sp)
    /* 7A984 80079D84 908C0031 */  lbu        $t4, 0x31($a0)
    /* 7A988 80079D88 8CAA0060 */  lw         $t2, 0x60($a1)
    /* 7A98C 80079D8C 240100FF */  addiu      $at, $zero, 0xFF
    /* 7A990 80079D90 000C6900 */  sll        $t5, $t4, 4
    /* 7A994 80079D94 01AC6823 */  subu       $t5, $t5, $t4
    /* 7A998 80079D98 000D6880 */  sll        $t5, $t5, 2
    /* 7A99C 80079D9C 014D7821 */  addu       $t7, $t2, $t5
    /* 7A9A0 80079DA0 91F8000D */  lbu        $t8, 0xD($t7)
    /* 7A9A4 80079DA4 1301000E */  beq        $t8, $at, .L80079DE0
    /* 7A9A8 80079DA8 00000000 */   nop
    /* 7A9AC 80079DAC 908E0031 */  lbu        $t6, 0x31($a0)
    /* 7A9B0 80079DB0 8CB90060 */  lw         $t9, 0x60($a1)
    /* 7A9B4 80079DB4 8FAC0000 */  lw         $t4, 0x0($sp)
    /* 7A9B8 80079DB8 000E4100 */  sll        $t0, $t6, 4
    /* 7A9BC 80079DBC 010E4023 */  subu       $t0, $t0, $t6
    /* 7A9C0 80079DC0 00084080 */  sll        $t0, $t0, 2
    /* 7A9C4 80079DC4 03284821 */  addu       $t1, $t9, $t0
    /* 7A9C8 80079DC8 912B000D */  lbu        $t3, 0xD($t1)
    /* 7A9CC 80079DCC 016C0019 */  multu      $t3, $t4
    /* 7A9D0 80079DD0 00005012 */  mflo       $t2
    /* 7A9D4 80079DD4 254D0001 */  addiu      $t5, $t2, 0x1
    /* 7A9D8 80079DD8 000D7A02 */  srl        $t7, $t5, 8
    /* 7A9DC 80079DDC AFAF0000 */  sw         $t7, 0x0($sp)
  .L80079DE0:
    /* 7A9E0 80079DE0 8FB80004 */  lw         $t8, 0x4($sp)
    /* 7A9E4 80079DE4 8FAE0000 */  lw         $t6, 0x0($sp)
    /* 7A9E8 80079DE8 030E0019 */  multu      $t8, $t6
    /* 7A9EC 80079DEC 0000C812 */  mflo       $t9
    /* 7A9F0 80079DF0 AFB90004 */  sw         $t9, 0x4($sp)
    /* 7A9F4 80079DF4 00000000 */  nop
    /* 7A9F8 80079DF8 8FA80004 */  lw         $t0, 0x4($sp)
    /* 7A9FC 80079DFC 00084BC2 */  srl        $t1, $t0, 15
    /* 7AA00 80079E00 AFA90004 */  sw         $t1, 0x4($sp)
    /* 7AA04 80079E04 10000003 */  b          .L80079E14
    /* 7AA08 80079E08 87A20006 */   lh        $v0, 0x6($sp)
    /* 7AA0C 80079E0C 10000001 */  b          .L80079E14
    /* 7AA10 80079E10 00000000 */   nop
  .L80079E14:
    /* 7AA14 80079E14 03E00008 */  jr         $ra
    /* 7AA18 80079E18 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel __n_vsVol

/* Effect share of a note, with the global share. */
glabel __n_vsFXMix
    /* 7AA1C 80079E1C 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 7AA20 80079E20 908F0031 */  lbu        $t7, 0x31($a0)
    /* 7AA24 80079E24 8CAE0060 */  lw         $t6, 0x60($a1)
    /* 7AA28 80079E28 000FC100 */  sll        $t8, $t7, 4
    /* 7AA2C 80079E2C 030FC023 */  subu       $t8, $t8, $t7
    /* 7AA30 80079E30 0018C080 */  sll        $t8, $t8, 2
    /* 7AA34 80079E34 01D8C821 */  addu       $t9, $t6, $t8
    /* 7AA38 80079E38 9329000A */  lbu        $t1, 0xA($t9)
    /* 7AA3C 80079E3C 312A0080 */  andi       $t2, $t1, 0x80
    /* 7AA40 80079E40 AFAA0014 */  sw         $t2, 0x14($sp)
    /* 7AA44 80079E44 3C0142FE */  lui        $at, (0x42FE0000 >> 16)
    /* 7AA48 80079E48 44813000 */  mtc1       $at, $f6
    /* 7AA4C 80079E4C C4A4007C */  lwc1       $f4, 0x7C($a1)
    /* 7AA50 80079E50 908C0031 */  lbu        $t4, 0x31($a0)
    /* 7AA54 80079E54 8CAB0060 */  lw         $t3, 0x60($a1)
    /* 7AA58 80079E58 46062202 */  mul.s      $f8, $f4, $f6
    /* 7AA5C 80079E5C 000C6900 */  sll        $t5, $t4, 4
    /* 7AA60 80079E60 01AC6823 */  subu       $t5, $t5, $t4
    /* 7AA64 80079E64 000D6880 */  sll        $t5, $t5, 2
    /* 7AA68 80079E68 016D7821 */  addu       $t7, $t3, $t5
    /* 7AA6C 80079E6C 91EE000A */  lbu        $t6, 0xA($t7)
    /* 7AA70 80079E70 C4A40080 */  lwc1       $f4, 0x80($a1)
    /* 7AA74 80079E74 4600428D */  trunc.w.s  $f10, $f8
    /* 7AA78 80079E78 31D8007F */  andi       $t8, $t6, 0x7F
    /* 7AA7C 80079E7C 44095000 */  mfc1       $t1, $f10
    /* 7AA80 80079E80 00000000 */  nop
    /* 7AA84 80079E84 03095021 */  addu       $t2, $t8, $t1
    /* 7AA88 80079E88 448A8000 */  mtc1       $t2, $f16
    /* 7AA8C 80079E8C 00000000 */  nop
    /* 7AA90 80079E90 468084A0 */  cvt.s.w    $f18, $f16
    /* 7AA94 80079E94 46049182 */  mul.s      $f6, $f18, $f4
    /* 7AA98 80079E98 4600320D */  trunc.w.s  $f8, $f6
    /* 7AA9C 80079E9C 440B4000 */  mfc1       $t3, $f8
    /* 7AAA0 80079EA0 00000000 */  nop
    /* 7AAA4 80079EA4 AFAB0010 */  sw         $t3, 0x10($sp)
    /* 7AAA8 80079EA8 8FAD0010 */  lw         $t5, 0x10($sp)
    /* 7AAAC 80079EAC 29A10080 */  slti       $at, $t5, 0x80
    /* 7AAB0 80079EB0 14200003 */  bnez       $at, .L80079EC0
    /* 7AAB4 80079EB4 00000000 */   nop
    /* 7AAB8 80079EB8 10000002 */  b          .L80079EC4
    /* 7AABC 80079EBC 2407007F */   addiu     $a3, $zero, 0x7F
  .L80079EC0:
    /* 7AAC0 80079EC0 8FA70010 */  lw         $a3, 0x10($sp)
  .L80079EC4:
    /* 7AAC4 80079EC4 04E10003 */  bgez       $a3, .L80079ED4
    /* 7AAC8 80079EC8 00000000 */   nop
    /* 7AACC 80079ECC 10000009 */  b          .L80079EF4
    /* 7AAD0 80079ED0 00003025 */   or        $a2, $zero, $zero
  .L80079ED4:
    /* 7AAD4 80079ED4 8FAF0010 */  lw         $t7, 0x10($sp)
    /* 7AAD8 80079ED8 29E10080 */  slti       $at, $t7, 0x80
    /* 7AADC 80079EDC 14200003 */  bnez       $at, .L80079EEC
    /* 7AAE0 80079EE0 00000000 */   nop
    /* 7AAE4 80079EE4 10000002 */  b          .L80079EF0
    /* 7AAE8 80079EE8 2408007F */   addiu     $t0, $zero, 0x7F
  .L80079EEC:
    /* 7AAEC 80079EEC 8FA80010 */  lw         $t0, 0x10($sp)
  .L80079EF0:
    /* 7AAF0 80079EF0 01003025 */  or         $a2, $t0, $zero
  .L80079EF4:
    /* 7AAF4 80079EF4 8FAE0014 */  lw         $t6, 0x14($sp)
    /* 7AAF8 80079EF8 00CE1025 */  or         $v0, $a2, $t6
    /* 7AAFC 80079EFC 10000003 */  b          .L80079F0C
    /* 7AB00 80079F00 304200FF */   andi      $v0, $v0, 0xFF
    /* 7AB04 80079F04 10000001 */  b          .L80079F0C
    /* 7AB08 80079F08 00000000 */   nop
  .L80079F0C:
    /* 7AB0C 80079F0C 03E00008 */  jr         $ra
    /* 7AB10 80079F10 27BD0018 */   addiu     $sp, $sp, 0x18
endlabel __n_vsFXMix

/* libultra audio: time left of an envelope step. */
glabel __n_vsDelta
    /* 7AB14 80079F14 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 7AB18 80079F18 8C8E0024 */  lw         $t6, 0x24($a0)
    /* 7AB1C 80079F1C 01C57823 */  subu       $t7, $t6, $a1
    /* 7AB20 80079F20 AFAF0004 */  sw         $t7, 0x4($sp)
    /* 7AB24 80079F24 8FB80004 */  lw         $t8, 0x4($sp)
    /* 7AB28 80079F28 07000005 */  bltz       $t8, .L80079F40
    /* 7AB2C 80079F2C 00000000 */   nop
    /* 7AB30 80079F30 10000007 */  b          .L80079F50
    /* 7AB34 80079F34 8FA20004 */   lw        $v0, 0x4($sp)
    /* 7AB38 80079F38 10000003 */  b          .L80079F48
    /* 7AB3C 80079F3C 00000000 */   nop
  .L80079F40:
    /* 7AB40 80079F40 10000003 */  b          .L80079F50
    /* 7AB44 80079F44 240203E8 */   addiu     $v0, $zero, 0x3E8
  .L80079F48:
    /* 7AB48 80079F48 10000001 */  b          .L80079F50
    /* 7AB4C 80079F4C 00000000 */   nop
  .L80079F50:
    /* 7AB50 80079F50 03E00008 */  jr         $ra
    /* 7AB54 80079F54 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel __n_vsDelta

/* libultra audio: pan of a note. */
glabel __n_vsPan
    /* 7AB58 80079F58 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 7AB5C 80079F5C 908F0031 */  lbu        $t7, 0x31($a0)
    /* 7AB60 80079F60 8CAE0060 */  lw         $t6, 0x60($a1)
    /* 7AB64 80079F64 8C890020 */  lw         $t1, 0x20($a0)
    /* 7AB68 80079F68 000FC100 */  sll        $t8, $t7, 4
    /* 7AB6C 80079F6C 030FC023 */  subu       $t8, $t8, $t7
    /* 7AB70 80079F70 0018C080 */  sll        $t8, $t8, 2
    /* 7AB74 80079F74 01D8C821 */  addu       $t9, $t6, $t8
    /* 7AB78 80079F78 93280007 */  lbu        $t0, 0x7($t9)
    /* 7AB7C 80079F7C 912A000C */  lbu        $t2, 0xC($t1)
    /* 7AB80 80079F80 010A5821 */  addu       $t3, $t0, $t2
    /* 7AB84 80079F84 256CFFC0 */  addiu      $t4, $t3, -0x40
    /* 7AB88 80079F88 AFAC0004 */  sw         $t4, 0x4($sp)
    /* 7AB8C 80079F8C 8FAD0004 */  lw         $t5, 0x4($sp)
    /* 7AB90 80079F90 19A00003 */  blez       $t5, .L80079FA0
    /* 7AB94 80079F94 00000000 */   nop
    /* 7AB98 80079F98 10000002 */  b          .L80079FA4
    /* 7AB9C 80079F9C 00000000 */   nop
  .L80079FA0:
    /* 7ABA0 80079FA0 AFA00004 */  sw         $zero, 0x4($sp)
  .L80079FA4:
    /* 7ABA4 80079FA4 8FAF0004 */  lw         $t7, 0x4($sp)
    /* 7ABA8 80079FA8 29E1007F */  slti       $at, $t7, 0x7F
    /* 7ABAC 80079FAC 10200003 */  beqz       $at, .L80079FBC
    /* 7ABB0 80079FB0 00000000 */   nop
    /* 7ABB4 80079FB4 10000003 */  b          .L80079FC4
    /* 7ABB8 80079FB8 00000000 */   nop
  .L80079FBC:
    /* 7ABBC 80079FBC 240E007F */  addiu      $t6, $zero, 0x7F
    /* 7ABC0 80079FC0 AFAE0004 */  sw         $t6, 0x4($sp)
  .L80079FC4:
    /* 7ABC4 80079FC4 10000003 */  b          .L80079FD4
    /* 7ABC8 80079FC8 93A20007 */   lbu       $v0, 0x7($sp)
    /* 7ABCC 80079FCC 10000001 */  b          .L80079FD4
    /* 7ABD0 80079FD0 00000000 */   nop
  .L80079FD4:
    /* 7ABD4 80079FD4 03E00008 */  jr         $ra
    /* 7ABD8 80079FD8 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel __n_vsPan

/* libultra audio: gives all channels the first instrument. */
glabel __n_initFromBank
    /* 7ABDC 80079FDC 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 7ABE0 80079FE0 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7ABE4 80079FE4 AFA40020 */  sw         $a0, 0x20($sp)
    /* 7ABE8 80079FE8 AFA50024 */  sw         $a1, 0x24($sp)
    /* 7ABEC 80079FEC AFA00018 */  sw         $zero, 0x18($sp)
    /* 7ABF0 80079FF0 8FAE0018 */  lw         $t6, 0x18($sp)
    /* 7ABF4 80079FF4 AFA0001C */  sw         $zero, 0x1C($sp)
    /* 7ABF8 80079FF8 15C0000C */  bnez       $t6, .L8007A02C
    /* 7ABFC 80079FFC 00000000 */   nop
  .L8007A000:
    /* 7AC00 8007A000 8FB8001C */  lw         $t8, 0x1C($sp)
    /* 7AC04 8007A004 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 7AC08 8007A008 0018C880 */  sll        $t9, $t8, 2
    /* 7AC0C 8007A00C 01F94021 */  addu       $t0, $t7, $t9
    /* 7AC10 8007A010 8D09000C */  lw         $t1, 0xC($t0)
    /* 7AC14 8007A014 AFA90018 */  sw         $t1, 0x18($sp)
    /* 7AC18 8007A018 8FAA001C */  lw         $t2, 0x1C($sp)
    /* 7AC1C 8007A01C 8FAC0018 */  lw         $t4, 0x18($sp)
    /* 7AC20 8007A020 254B0001 */  addiu      $t3, $t2, 0x1
    /* 7AC24 8007A024 1180FFF6 */  beqz       $t4, .L8007A000
    /* 7AC28 8007A028 AFAB001C */   sw        $t3, 0x1C($sp)
  .L8007A02C:
    /* 7AC2C 8007A02C 8FAD0020 */  lw         $t5, 0x20($sp)
    /* 7AC30 8007A030 AFA0001C */  sw         $zero, 0x1C($sp)
    /* 7AC34 8007A034 91AE0034 */  lbu        $t6, 0x34($t5)
    /* 7AC38 8007A038 19C00010 */  blez       $t6, .L8007A07C
    /* 7AC3C 8007A03C 00000000 */   nop
  .L8007A040:
    /* 7AC40 8007A040 8FA40020 */  lw         $a0, 0x20($sp)
    /* 7AC44 8007A044 0C01E852 */  jal        __n_resetPerfChanState
    /* 7AC48 8007A048 8FA5001C */   lw        $a1, 0x1C($sp)
    /* 7AC4C 8007A04C 8FA40020 */  lw         $a0, 0x20($sp)
    /* 7AC50 8007A050 8FA50018 */  lw         $a1, 0x18($sp)
    /* 7AC54 8007A054 0C01E8C4 */  jal        __n_setInstChanState
    /* 7AC58 8007A058 8FA6001C */   lw        $a2, 0x1C($sp)
    /* 7AC5C 8007A05C 8FB8001C */  lw         $t8, 0x1C($sp)
    /* 7AC60 8007A060 8FB90020 */  lw         $t9, 0x20($sp)
    /* 7AC64 8007A064 270F0001 */  addiu      $t7, $t8, 0x1
    /* 7AC68 8007A068 AFAF001C */  sw         $t7, 0x1C($sp)
    /* 7AC6C 8007A06C 93280034 */  lbu        $t0, 0x34($t9)
    /* 7AC70 8007A070 01E8082A */  slt        $at, $t7, $t0
    /* 7AC74 8007A074 1420FFF2 */  bnez       $at, .L8007A040
    /* 7AC78 8007A078 00000000 */   nop
  .L8007A07C:
    /* 7AC7C 8007A07C 8FA90024 */  lw         $t1, 0x24($sp)
    /* 7AC80 8007A080 8D2A0008 */  lw         $t2, 0x8($t1)
    /* 7AC84 8007A084 11400009 */  beqz       $t2, .L8007A0AC
    /* 7AC88 8007A088 00000000 */   nop
    /* 7AC8C 8007A08C 8FA40020 */  lw         $a0, 0x20($sp)
    /* 7AC90 8007A090 0C01E852 */  jal        __n_resetPerfChanState
    /* 7AC94 8007A094 8FA5001C */   lw        $a1, 0x1C($sp)
    /* 7AC98 8007A098 8FAB0024 */  lw         $t3, 0x24($sp)
    /* 7AC9C 8007A09C 8FA40020 */  lw         $a0, 0x20($sp)
    /* 7ACA0 8007A0A0 24060009 */  addiu      $a2, $zero, 0x9
    /* 7ACA4 8007A0A4 0C01E8C4 */  jal        __n_setInstChanState
    /* 7ACA8 8007A0A8 8D650008 */   lw        $a1, 0x8($t3)
  .L8007A0AC:
    /* 7ACAC 8007A0AC 10000001 */  b          .L8007A0B4
    /* 7ACB0 8007A0B0 00000000 */   nop
  .L8007A0B4:
    /* 7ACB4 8007A0B4 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7ACB8 8007A0B8 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 7ACBC 8007A0BC 03E00008 */  jr         $ra
    /* 7ACC0 8007A0C0 00000000 */   nop
endlabel __n_initFromBank

/* libultra audio: empties all channels. */
glabel __n_initChanState
    /* 7ACC4 8007A0C4 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 7ACC8 8007A0C8 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7ACCC 8007A0CC AFA40020 */  sw         $a0, 0x20($sp)
    /* 7ACD0 8007A0D0 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 7ACD4 8007A0D4 AFA0001C */  sw         $zero, 0x1C($sp)
    /* 7ACD8 8007A0D8 91CF0034 */  lbu        $t7, 0x34($t6)
    /* 7ACDC 8007A0DC 19E00014 */  blez       $t7, .L8007A130
    /* 7ACE0 8007A0E0 00000000 */   nop
  .L8007A0E4:
    /* 7ACE4 8007A0E4 8FB80020 */  lw         $t8, 0x20($sp)
    /* 7ACE8 8007A0E8 8FA8001C */  lw         $t0, 0x1C($sp)
    /* 7ACEC 8007A0EC 8F190060 */  lw         $t9, 0x60($t8)
    /* 7ACF0 8007A0F0 00084900 */  sll        $t1, $t0, 4
    /* 7ACF4 8007A0F4 01284823 */  subu       $t1, $t1, $t0
    /* 7ACF8 8007A0F8 00094880 */  sll        $t1, $t1, 2
    /* 7ACFC 8007A0FC 03295021 */  addu       $t2, $t9, $t1
    /* 7AD00 8007A100 AD400000 */  sw         $zero, 0x0($t2)
    /* 7AD04 8007A104 8FA40020 */  lw         $a0, 0x20($sp)
    /* 7AD08 8007A108 0C01E852 */  jal        __n_resetPerfChanState
    /* 7AD0C 8007A10C 8FA5001C */   lw        $a1, 0x1C($sp)
    /* 7AD10 8007A110 8FAB001C */  lw         $t3, 0x1C($sp)
    /* 7AD14 8007A114 8FAD0020 */  lw         $t5, 0x20($sp)
    /* 7AD18 8007A118 256C0001 */  addiu      $t4, $t3, 0x1
    /* 7AD1C 8007A11C AFAC001C */  sw         $t4, 0x1C($sp)
    /* 7AD20 8007A120 91AE0034 */  lbu        $t6, 0x34($t5)
    /* 7AD24 8007A124 018E082A */  slt        $at, $t4, $t6
    /* 7AD28 8007A128 1420FFEE */  bnez       $at, .L8007A0E4
    /* 7AD2C 8007A12C 00000000 */   nop
  .L8007A130:
    /* 7AD30 8007A130 10000001 */  b          .L8007A138
    /* 7AD34 8007A134 00000000 */   nop
  .L8007A138:
    /* 7AD38 8007A138 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7AD3C 8007A13C 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 7AD40 8007A140 03E00008 */  jr         $ra
    /* 7AD44 8007A144 00000000 */   nop
endlabel __n_initChanState

/* libultra audio: start values of a channel. */
glabel __n_resetPerfChanState
    /* 7AD48 8007A148 8C8E0060 */  lw         $t6, 0x60($a0)
    /* 7AD4C 8007A14C 00057900 */  sll        $t7, $a1, 4
    /* 7AD50 8007A150 01E57823 */  subu       $t7, $t7, $a1
    /* 7AD54 8007A154 000F7880 */  sll        $t7, $t7, 2
    /* 7AD58 8007A158 01CFC021 */  addu       $t8, $t6, $t7
    /* 7AD5C 8007A15C A3000006 */  sb         $zero, 0x6($t8)
    /* 7AD60 8007A160 8C990060 */  lw         $t9, 0x60($a0)
    /* 7AD64 8007A164 00054100 */  sll        $t0, $a1, 4
    /* 7AD68 8007A168 01054023 */  subu       $t0, $t0, $a1
    /* 7AD6C 8007A16C 00084080 */  sll        $t0, $t0, 2
    /* 7AD70 8007A170 03284821 */  addu       $t1, $t9, $t0
    /* 7AD74 8007A174 A120000A */  sb         $zero, 0xA($t1)
    /* 7AD78 8007A178 8C8B0060 */  lw         $t3, 0x60($a0)
    /* 7AD7C 8007A17C 00056100 */  sll        $t4, $a1, 4
    /* 7AD80 8007A180 01856023 */  subu       $t4, $t4, $a1
    /* 7AD84 8007A184 000C6080 */  sll        $t4, $t4, 2
    /* 7AD88 8007A188 240A0040 */  addiu      $t2, $zero, 0x40
    /* 7AD8C 8007A18C 016C6821 */  addu       $t5, $t3, $t4
    /* 7AD90 8007A190 A1AA0007 */  sb         $t2, 0x7($t5)
    /* 7AD94 8007A194 8C8F0060 */  lw         $t7, 0x60($a0)
    /* 7AD98 8007A198 0005C100 */  sll        $t8, $a1, 4
    /* 7AD9C 8007A19C 0305C023 */  subu       $t8, $t8, $a1
    /* 7ADA0 8007A1A0 0018C080 */  sll        $t8, $t8, 2
    /* 7ADA4 8007A1A4 240E007F */  addiu      $t6, $zero, 0x7F
    /* 7ADA8 8007A1A8 01F8C821 */  addu       $t9, $t7, $t8
    /* 7ADAC 8007A1AC A32E0009 */  sb         $t6, 0x9($t9)
    /* 7ADB0 8007A1B0 8C890060 */  lw         $t1, 0x60($a0)
    /* 7ADB4 8007A1B4 00055900 */  sll        $t3, $a1, 4
    /* 7ADB8 8007A1B8 01655823 */  subu       $t3, $t3, $a1
    /* 7ADBC 8007A1BC 000B5880 */  sll        $t3, $t3, 2
    /* 7ADC0 8007A1C0 24080005 */  addiu      $t0, $zero, 0x5
    /* 7ADC4 8007A1C4 012B6021 */  addu       $t4, $t1, $t3
    /* 7ADC8 8007A1C8 A1880008 */  sb         $t0, 0x8($t4)
    /* 7ADCC 8007A1CC 8C8A0060 */  lw         $t2, 0x60($a0)
    /* 7ADD0 8007A1D0 00056900 */  sll        $t5, $a1, 4
    /* 7ADD4 8007A1D4 01A56823 */  subu       $t5, $t5, $a1
    /* 7ADD8 8007A1D8 000D6880 */  sll        $t5, $t5, 2
    /* 7ADDC 8007A1DC 014D7821 */  addu       $t7, $t2, $t5
    /* 7ADE0 8007A1E0 A1E0000C */  sb         $zero, 0xC($t7)
    /* 7ADE4 8007A1E4 8C8E0060 */  lw         $t6, 0x60($a0)
    /* 7ADE8 8007A1E8 0005C900 */  sll        $t9, $a1, 4
    /* 7ADEC 8007A1EC 0325C823 */  subu       $t9, $t9, $a1
    /* 7ADF0 8007A1F0 0019C880 */  sll        $t9, $t9, 2
    /* 7ADF4 8007A1F4 241800C8 */  addiu      $t8, $zero, 0xC8
    /* 7ADF8 8007A1F8 01D94821 */  addu       $t1, $t6, $t9
    /* 7ADFC 8007A1FC A5380004 */  sh         $t8, 0x4($t1)
    /* 7AE00 8007A200 8C8B0060 */  lw         $t3, 0x60($a0)
    /* 7AE04 8007A204 3C013F80 */  lui        $at, (0x3F800000 >> 16)
    /* 7AE08 8007A208 00054100 */  sll        $t0, $a1, 4
    /* 7AE0C 8007A20C 44812000 */  mtc1       $at, $f4
    /* 7AE10 8007A210 01054023 */  subu       $t0, $t0, $a1
    /* 7AE14 8007A214 00084080 */  sll        $t0, $t0, 2
    /* 7AE18 8007A218 01686021 */  addu       $t4, $t3, $t0
    /* 7AE1C 8007A21C E5840018 */  swc1       $f4, 0x18($t4)
    /* 7AE20 8007A220 8C8A0060 */  lw         $t2, 0x60($a0)
    /* 7AE24 8007A224 00056900 */  sll        $t5, $a1, 4
    /* 7AE28 8007A228 01A56823 */  subu       $t5, $t5, $a1
    /* 7AE2C 8007A22C 000D6880 */  sll        $t5, $t5, 2
    /* 7AE30 8007A230 014D7821 */  addu       $t7, $t2, $t5
    /* 7AE34 8007A234 A1E00014 */  sb         $zero, 0x14($t7)
    /* 7AE38 8007A238 8C990060 */  lw         $t9, 0x60($a0)
    /* 7AE3C 8007A23C 0005C100 */  sll        $t8, $a1, 4
    /* 7AE40 8007A240 0305C023 */  subu       $t8, $t8, $a1
    /* 7AE44 8007A244 0018C080 */  sll        $t8, $t8, 2
    /* 7AE48 8007A248 240E00FF */  addiu      $t6, $zero, 0xFF
    /* 7AE4C 8007A24C 03384821 */  addu       $t1, $t9, $t8
    /* 7AE50 8007A250 A12E000D */  sb         $t6, 0xD($t1)
    /* 7AE54 8007A254 8C880060 */  lw         $t0, 0x60($a0)
    /* 7AE58 8007A258 00056100 */  sll        $t4, $a1, 4
    /* 7AE5C 8007A25C 01856023 */  subu       $t4, $t4, $a1
    /* 7AE60 8007A260 000C6080 */  sll        $t4, $t4, 2
    /* 7AE64 8007A264 240B00FF */  addiu      $t3, $zero, 0xFF
    /* 7AE68 8007A268 010C5021 */  addu       $t2, $t0, $t4
    /* 7AE6C 8007A26C A14B000E */  sb         $t3, 0xE($t2)
    /* 7AE70 8007A270 8C8D0060 */  lw         $t5, 0x60($a0)
    /* 7AE74 8007A274 00057900 */  sll        $t7, $a1, 4
    /* 7AE78 8007A278 01E57823 */  subu       $t7, $t7, $a1
    /* 7AE7C 8007A27C 000F7880 */  sll        $t7, $t7, 2
    /* 7AE80 8007A280 01AFC821 */  addu       $t9, $t5, $t7
    /* 7AE84 8007A284 A320000F */  sb         $zero, 0xF($t9)
    /* 7AE88 8007A288 8C980060 */  lw         $t8, 0x60($a0)
    /* 7AE8C 8007A28C 00057100 */  sll        $t6, $a1, 4
    /* 7AE90 8007A290 01C57023 */  subu       $t6, $t6, $a1
    /* 7AE94 8007A294 000E7080 */  sll        $t6, $t6, 2
    /* 7AE98 8007A298 030E4821 */  addu       $t1, $t8, $t6
    /* 7AE9C 8007A29C A120000B */  sb         $zero, 0xB($t1)
    /* 7AEA0 8007A2A0 8C880060 */  lw         $t0, 0x60($a0)
    /* 7AEA4 8007A2A4 00056100 */  sll        $t4, $a1, 4
    /* 7AEA8 8007A2A8 01856023 */  subu       $t4, $t4, $a1
    /* 7AEAC 8007A2AC 000C6080 */  sll        $t4, $t4, 2
    /* 7AEB0 8007A2B0 010C5821 */  addu       $t3, $t0, $t4
    /* 7AEB4 8007A2B4 A1600017 */  sb         $zero, 0x17($t3)
    /* 7AEB8 8007A2B8 8C8A0060 */  lw         $t2, 0x60($a0)
    /* 7AEBC 8007A2BC 00056900 */  sll        $t5, $a1, 4
    /* 7AEC0 8007A2C0 01A56823 */  subu       $t5, $t5, $a1
    /* 7AEC4 8007A2C4 000D6880 */  sll        $t5, $t5, 2
    /* 7AEC8 8007A2C8 014D7821 */  addu       $t7, $t2, $t5
    /* 7AECC 8007A2CC A1E00016 */  sb         $zero, 0x16($t7)
    /* 7AED0 8007A2D0 8C990060 */  lw         $t9, 0x60($a0)
    /* 7AED4 8007A2D4 0005C100 */  sll        $t8, $a1, 4
    /* 7AED8 8007A2D8 0305C023 */  subu       $t8, $t8, $a1
    /* 7AEDC 8007A2DC 0018C080 */  sll        $t8, $t8, 2
    /* 7AEE0 8007A2E0 03387021 */  addu       $t6, $t9, $t8
    /* 7AEE4 8007A2E4 A1C00015 */  sb         $zero, 0x15($t6)
    /* 7AEE8 8007A2E8 8C890060 */  lw         $t1, 0x60($a0)
    /* 7AEEC 8007A2EC 00054100 */  sll        $t0, $a1, 4
    /* 7AEF0 8007A2F0 01054023 */  subu       $t0, $t0, $a1
    /* 7AEF4 8007A2F4 00084080 */  sll        $t0, $t0, 2
    /* 7AEF8 8007A2F8 01286021 */  addu       $t4, $t1, $t0
    /* 7AEFC 8007A2FC A1800036 */  sb         $zero, 0x36($t4)
    /* 7AF00 8007A300 03E00008 */  jr         $ra
    /* 7AF04 8007A304 00000000 */   nop
    /* 7AF08 8007A308 03E00008 */  jr         $ra
    /* 7AF0C 8007A30C 00000000 */   nop
endlabel __n_resetPerfChanState

/* libultra audio: values of a channel from its instrument. */
glabel __n_setInstChanState
    /* 7AF10 8007A310 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 7AF14 8007A314 8C8E0060 */  lw         $t6, 0x60($a0)
    /* 7AF18 8007A318 00067900 */  sll        $t7, $a2, 4
    /* 7AF1C 8007A31C 01E67823 */  subu       $t7, $t7, $a2
    /* 7AF20 8007A320 000F7880 */  sll        $t7, $t7, 2
    /* 7AF24 8007A324 01CFC021 */  addu       $t8, $t6, $t7
    /* 7AF28 8007A328 AF050000 */  sw         $a1, 0x0($t8)
    /* 7AF2C 8007A32C 8C880060 */  lw         $t0, 0x60($a0)
    /* 7AF30 8007A330 00064900 */  sll        $t1, $a2, 4
    /* 7AF34 8007A334 90B90001 */  lbu        $t9, 0x1($a1)
    /* 7AF38 8007A338 01264823 */  subu       $t1, $t1, $a2
    /* 7AF3C 8007A33C 00094880 */  sll        $t1, $t1, 2
    /* 7AF40 8007A340 01095021 */  addu       $t2, $t0, $t1
    /* 7AF44 8007A344 A1590007 */  sb         $t9, 0x7($t2)
    /* 7AF48 8007A348 8C8C0060 */  lw         $t4, 0x60($a0)
    /* 7AF4C 8007A34C 00066900 */  sll        $t5, $a2, 4
    /* 7AF50 8007A350 90AB0000 */  lbu        $t3, 0x0($a1)
    /* 7AF54 8007A354 01A66823 */  subu       $t5, $t5, $a2
    /* 7AF58 8007A358 000D6880 */  sll        $t5, $t5, 2
    /* 7AF5C 8007A35C 018D7021 */  addu       $t6, $t4, $t5
    /* 7AF60 8007A360 A1CB0009 */  sb         $t3, 0x9($t6)
    /* 7AF64 8007A364 8C980060 */  lw         $t8, 0x60($a0)
    /* 7AF68 8007A368 00064100 */  sll        $t0, $a2, 4
    /* 7AF6C 8007A36C 90AF0002 */  lbu        $t7, 0x2($a1)
    /* 7AF70 8007A370 01064023 */  subu       $t0, $t0, $a2
    /* 7AF74 8007A374 00084080 */  sll        $t0, $t0, 2
    /* 7AF78 8007A378 03084821 */  addu       $t1, $t8, $t0
    /* 7AF7C 8007A37C A12F0008 */  sb         $t7, 0x8($t1)
    /* 7AF80 8007A380 8C8A0060 */  lw         $t2, 0x60($a0)
    /* 7AF84 8007A384 00066100 */  sll        $t4, $a2, 4
    /* 7AF88 8007A388 84B9000C */  lh         $t9, 0xC($a1)
    /* 7AF8C 8007A38C 01866023 */  subu       $t4, $t4, $a2
    /* 7AF90 8007A390 000C6080 */  sll        $t4, $t4, 2
    /* 7AF94 8007A394 014C6821 */  addu       $t5, $t2, $t4
    /* 7AF98 8007A398 A5B90004 */  sh         $t9, 0x4($t5)
    /* 7AF9C 8007A39C 84AB000E */  lh         $t3, 0xE($a1)
    /* 7AFA0 8007A3A0 15600003 */  bnez       $t3, .L8007A3B0
    /* 7AFA4 8007A3A4 00000000 */   nop
    /* 7AFA8 8007A3A8 1000007C */  b          .L8007A59C
    /* 7AFAC 8007A3AC 00000000 */   nop
  .L8007A3B0:
    /* 7AFB0 8007A3B0 8CAE0010 */  lw         $t6, 0x10($a1)
    /* 7AFB4 8007A3B4 AFAE0004 */  sw         $t6, 0x4($sp)
    /* 7AFB8 8007A3B8 8FB80004 */  lw         $t8, 0x4($sp)
    /* 7AFBC 8007A3BC 8C890060 */  lw         $t1, 0x60($a0)
    /* 7AFC0 8007A3C0 00065100 */  sll        $t2, $a2, 4
    /* 7AFC4 8007A3C4 8F080000 */  lw         $t0, 0x0($t8)
    /* 7AFC8 8007A3C8 01465023 */  subu       $t2, $t2, $a2
    /* 7AFCC 8007A3CC 000A5080 */  sll        $t2, $t2, 2
    /* 7AFD0 8007A3D0 8D0F0000 */  lw         $t7, 0x0($t0)
    /* 7AFD4 8007A3D4 012A6021 */  addu       $t4, $t1, $t2
    /* 7AFD8 8007A3D8 AD8F001C */  sw         $t7, 0x1C($t4)
    /* 7AFDC 8007A3DC 8FB90004 */  lw         $t9, 0x4($sp)
    /* 7AFE0 8007A3E0 8C8E0060 */  lw         $t6, 0x60($a0)
    /* 7AFE4 8007A3E4 0006C100 */  sll        $t8, $a2, 4
    /* 7AFE8 8007A3E8 8F2D0000 */  lw         $t5, 0x0($t9)
    /* 7AFEC 8007A3EC 0306C023 */  subu       $t8, $t8, $a2
    /* 7AFF0 8007A3F0 0018C080 */  sll        $t8, $t8, 2
    /* 7AFF4 8007A3F4 8DAB0004 */  lw         $t3, 0x4($t5)
    /* 7AFF8 8007A3F8 01D84021 */  addu       $t0, $t6, $t8
    /* 7AFFC 8007A3FC AD0B0020 */  sw         $t3, 0x20($t0)
    /* 7B000 8007A400 8FA90004 */  lw         $t1, 0x4($sp)
    /* 7B004 8007A404 8C8C0060 */  lw         $t4, 0x60($a0)
    /* 7B008 8007A408 0006C900 */  sll        $t9, $a2, 4
    /* 7B00C 8007A40C 8D2A0000 */  lw         $t2, 0x0($t1)
    /* 7B010 8007A410 0326C823 */  subu       $t9, $t9, $a2
    /* 7B014 8007A414 0019C880 */  sll        $t9, $t9, 2
    /* 7B018 8007A418 8D4F0008 */  lw         $t7, 0x8($t2)
    /* 7B01C 8007A41C 01996821 */  addu       $t5, $t4, $t9
    /* 7B020 8007A420 ADAF0024 */  sw         $t7, 0x24($t5)
    /* 7B024 8007A424 8FAE0004 */  lw         $t6, 0x4($sp)
    /* 7B028 8007A428 8C880060 */  lw         $t0, 0x60($a0)
    /* 7B02C 8007A42C 00064900 */  sll        $t1, $a2, 4
    /* 7B030 8007A430 8DD80000 */  lw         $t8, 0x0($t6)
    /* 7B034 8007A434 01264823 */  subu       $t1, $t1, $a2
    /* 7B038 8007A438 00094880 */  sll        $t1, $t1, 2
    /* 7B03C 8007A43C 930B000C */  lbu        $t3, 0xC($t8)
    /* 7B040 8007A440 01095021 */  addu       $t2, $t0, $t1
    /* 7B044 8007A444 A14B0029 */  sb         $t3, 0x29($t2)
    /* 7B048 8007A448 8FAC0004 */  lw         $t4, 0x4($sp)
    /* 7B04C 8007A44C 8C8D0060 */  lw         $t5, 0x60($a0)
    /* 7B050 8007A450 00067100 */  sll        $t6, $a2, 4
    /* 7B054 8007A454 8D990000 */  lw         $t9, 0x0($t4)
    /* 7B058 8007A458 01C67023 */  subu       $t6, $t6, $a2
    /* 7B05C 8007A45C 000E7080 */  sll        $t6, $t6, 2
    /* 7B060 8007A460 932F000D */  lbu        $t7, 0xD($t9)
    /* 7B064 8007A464 01AEC021 */  addu       $t8, $t5, $t6
    /* 7B068 8007A468 A30F002A */  sb         $t7, 0x2A($t8)
    /* 7B06C 8007A46C 8C880060 */  lw         $t0, 0x60($a0)
    /* 7B070 8007A470 00064900 */  sll        $t1, $a2, 4
    /* 7B074 8007A474 01264823 */  subu       $t1, $t1, $a2
    /* 7B078 8007A478 00094880 */  sll        $t1, $t1, 2
    /* 7B07C 8007A47C 01095821 */  addu       $t3, $t0, $t1
    /* 7B080 8007A480 A160002B */  sb         $zero, 0x2B($t3)
    /* 7B084 8007A484 8C8C0060 */  lw         $t4, 0x60($a0)
    /* 7B088 8007A488 0006C900 */  sll        $t9, $a2, 4
    /* 7B08C 8007A48C 90AA0004 */  lbu        $t2, 0x4($a1)
    /* 7B090 8007A490 0326C823 */  subu       $t9, $t9, $a2
    /* 7B094 8007A494 0019C880 */  sll        $t9, $t9, 2
    /* 7B098 8007A498 01996821 */  addu       $t5, $t4, $t9
    /* 7B09C 8007A49C A1AA002C */  sb         $t2, 0x2C($t5)
    /* 7B0A0 8007A4A0 8C8F0060 */  lw         $t7, 0x60($a0)
    /* 7B0A4 8007A4A4 0006C100 */  sll        $t8, $a2, 4
    /* 7B0A8 8007A4A8 90AE0005 */  lbu        $t6, 0x5($a1)
    /* 7B0AC 8007A4AC 0306C023 */  subu       $t8, $t8, $a2
    /* 7B0B0 8007A4B0 0018C080 */  sll        $t8, $t8, 2
    /* 7B0B4 8007A4B4 01F84021 */  addu       $t0, $t7, $t8
    /* 7B0B8 8007A4B8 A10E002D */  sb         $t6, 0x2D($t0)
    /* 7B0BC 8007A4BC 8C8B0060 */  lw         $t3, 0x60($a0)
    /* 7B0C0 8007A4C0 00066100 */  sll        $t4, $a2, 4
    /* 7B0C4 8007A4C4 90A90006 */  lbu        $t1, 0x6($a1)
    /* 7B0C8 8007A4C8 01866023 */  subu       $t4, $t4, $a2
    /* 7B0CC 8007A4CC 000C6080 */  sll        $t4, $t4, 2
    /* 7B0D0 8007A4D0 016CC821 */  addu       $t9, $t3, $t4
    /* 7B0D4 8007A4D4 A329002E */  sb         $t1, 0x2E($t9)
    /* 7B0D8 8007A4D8 8C8D0060 */  lw         $t5, 0x60($a0)
    /* 7B0DC 8007A4DC 00067900 */  sll        $t7, $a2, 4
    /* 7B0E0 8007A4E0 90AA0007 */  lbu        $t2, 0x7($a1)
    /* 7B0E4 8007A4E4 01E67823 */  subu       $t7, $t7, $a2
    /* 7B0E8 8007A4E8 000F7880 */  sll        $t7, $t7, 2
    /* 7B0EC 8007A4EC 01AFC021 */  addu       $t8, $t5, $t7
    /* 7B0F0 8007A4F0 A30A002F */  sb         $t2, 0x2F($t8)
    /* 7B0F4 8007A4F4 8C880060 */  lw         $t0, 0x60($a0)
    /* 7B0F8 8007A4F8 00065900 */  sll        $t3, $a2, 4
    /* 7B0FC 8007A4FC 90AE0008 */  lbu        $t6, 0x8($a1)
    /* 7B100 8007A500 01665823 */  subu       $t3, $t3, $a2
    /* 7B104 8007A504 000B5880 */  sll        $t3, $t3, 2
    /* 7B108 8007A508 010B6021 */  addu       $t4, $t0, $t3
    /* 7B10C 8007A50C A18E0030 */  sb         $t6, 0x30($t4)
    /* 7B110 8007A510 8C990060 */  lw         $t9, 0x60($a0)
    /* 7B114 8007A514 00066900 */  sll        $t5, $a2, 4
    /* 7B118 8007A518 90A90009 */  lbu        $t1, 0x9($a1)
    /* 7B11C 8007A51C 01A66823 */  subu       $t5, $t5, $a2
    /* 7B120 8007A520 000D6880 */  sll        $t5, $t5, 2
    /* 7B124 8007A524 032D7821 */  addu       $t7, $t9, $t5
    /* 7B128 8007A528 A1E90031 */  sb         $t1, 0x31($t7)
    /* 7B12C 8007A52C 8C980060 */  lw         $t8, 0x60($a0)
    /* 7B130 8007A530 00064100 */  sll        $t0, $a2, 4
    /* 7B134 8007A534 90AA000A */  lbu        $t2, 0xA($a1)
    /* 7B138 8007A538 01064023 */  subu       $t0, $t0, $a2
    /* 7B13C 8007A53C 00084080 */  sll        $t0, $t0, 2
    /* 7B140 8007A540 03085821 */  addu       $t3, $t8, $t0
    /* 7B144 8007A544 A16A0032 */  sb         $t2, 0x32($t3)
    /* 7B148 8007A548 8C8C0060 */  lw         $t4, 0x60($a0)
    /* 7B14C 8007A54C 0006C900 */  sll        $t9, $a2, 4
    /* 7B150 8007A550 90AE000B */  lbu        $t6, 0xB($a1)
    /* 7B154 8007A554 0326C823 */  subu       $t9, $t9, $a2
    /* 7B158 8007A558 0019C880 */  sll        $t9, $t9, 2
    /* 7B15C 8007A55C 01996821 */  addu       $t5, $t4, $t9
    /* 7B160 8007A560 A1AE0033 */  sb         $t6, 0x33($t5)
    /* 7B164 8007A564 8C890060 */  lw         $t1, 0x60($a0)
    /* 7B168 8007A568 00067900 */  sll        $t7, $a2, 4
    /* 7B16C 8007A56C 01E67823 */  subu       $t7, $t7, $a2
    /* 7B170 8007A570 000F7880 */  sll        $t7, $t7, 2
    /* 7B174 8007A574 012FC021 */  addu       $t8, $t1, $t7
    /* 7B178 8007A578 A3000028 */  sb         $zero, 0x28($t8)
    /* 7B17C 8007A57C 8C880060 */  lw         $t0, 0x60($a0)
    /* 7B180 8007A580 00065100 */  sll        $t2, $a2, 4
    /* 7B184 8007A584 01465023 */  subu       $t2, $t2, $a2
    /* 7B188 8007A588 000A5080 */  sll        $t2, $t2, 2
    /* 7B18C 8007A58C 010A5821 */  addu       $t3, $t0, $t2
    /* 7B190 8007A590 A1600035 */  sb         $zero, 0x35($t3)
    /* 7B194 8007A594 10000001 */  b          .L8007A59C
    /* 7B198 8007A598 00000000 */   nop
  .L8007A59C:
    /* 7B19C 8007A59C 03E00008 */  jr         $ra
    /* 7B1A0 8007A5A0 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel __n_setInstChanState

/* libultra audio: stops the oscillators of a note. */
glabel __n_seqpStopOsc
    /* 7B1A4 8007A5A4 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* 7B1A8 8007A5A8 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7B1AC 8007A5AC AFA40028 */  sw         $a0, 0x28($sp)
    /* 7B1B0 8007A5B0 AFA5002C */  sw         $a1, 0x2C($sp)
    /* 7B1B4 8007A5B4 8FAE0028 */  lw         $t6, 0x28($sp)
    /* 7B1B8 8007A5B8 8DCF0050 */  lw         $t7, 0x50($t6)
    /* 7B1BC 8007A5BC AFAF0024 */  sw         $t7, 0x24($sp)
    /* 7B1C0 8007A5C0 8FB80024 */  lw         $t8, 0x24($sp)
    /* 7B1C4 8007A5C4 13000040 */  beqz       $t8, .L8007A6C8
    /* 7B1C8 8007A5C8 00000000 */   nop
  .L8007A5CC:
    /* 7B1CC 8007A5CC 8FB90024 */  lw         $t9, 0x24($sp)
    /* 7B1D0 8007A5D0 8F280000 */  lw         $t0, 0x0($t9)
    /* 7B1D4 8007A5D4 AFA80020 */  sw         $t0, 0x20($sp)
    /* 7B1D8 8007A5D8 8FA90024 */  lw         $t1, 0x24($sp)
    /* 7B1DC 8007A5DC 852A000C */  lh         $t2, 0xC($t1)
    /* 7B1E0 8007A5E0 A7AA001E */  sh         $t2, 0x1E($sp)
    /* 7B1E4 8007A5E4 87AB001E */  lh         $t3, 0x1E($sp)
    /* 7B1E8 8007A5E8 24010016 */  addiu      $at, $zero, 0x16
    /* 7B1EC 8007A5EC 11610004 */  beq        $t3, $at, .L8007A600
    /* 7B1F0 8007A5F0 00000000 */   nop
    /* 7B1F4 8007A5F4 24010017 */  addiu      $at, $zero, 0x17
    /* 7B1F8 8007A5F8 1561002E */  bne        $t3, $at, .L8007A6B4
    /* 7B1FC 8007A5FC 00000000 */   nop
  .L8007A600:
    /* 7B200 8007A600 8FAC0024 */  lw         $t4, 0x24($sp)
    /* 7B204 8007A604 8FAE002C */  lw         $t6, 0x2C($sp)
    /* 7B208 8007A608 8D8D0010 */  lw         $t5, 0x10($t4)
    /* 7B20C 8007A60C 15AE0029 */  bne        $t5, $t6, .L8007A6B4
    /* 7B210 8007A610 00000000 */   nop
    /* 7B214 8007A614 8FB80028 */  lw         $t8, 0x28($sp)
    /* 7B218 8007A618 8FAF0024 */  lw         $t7, 0x24($sp)
    /* 7B21C 8007A61C 8F190078 */  lw         $t9, 0x78($t8)
    /* 7B220 8007A620 8DE40014 */  lw         $a0, 0x14($t7)
    /* 7B224 8007A624 0320F809 */  jalr       $t9
    /* 7B228 8007A628 00000000 */   nop
    /* 7B22C 8007A62C 0C018EA5 */  jal        alUnlink
    /* 7B230 8007A630 8FA40024 */   lw        $a0, 0x24($sp)
    /* 7B234 8007A634 8FA80020 */  lw         $t0, 0x20($sp)
    /* 7B238 8007A638 11000007 */  beqz       $t0, .L8007A658
    /* 7B23C 8007A63C 00000000 */   nop
    /* 7B240 8007A640 8FA90020 */  lw         $t1, 0x20($sp)
    /* 7B244 8007A644 8FAB0024 */  lw         $t3, 0x24($sp)
    /* 7B248 8007A648 8D2A0008 */  lw         $t2, 0x8($t1)
    /* 7B24C 8007A64C 8D6C0008 */  lw         $t4, 0x8($t3)
    /* 7B250 8007A650 014C6821 */  addu       $t5, $t2, $t4
    /* 7B254 8007A654 AD2D0008 */  sw         $t5, 0x8($t1)
  .L8007A658:
    /* 7B258 8007A658 8FA50028 */  lw         $a1, 0x28($sp)
    /* 7B25C 8007A65C 8FA40024 */  lw         $a0, 0x24($sp)
    /* 7B260 8007A660 0C018E98 */  jal        alLink
    /* 7B264 8007A664 24A50048 */   addiu     $a1, $a1, 0x48
    /* 7B268 8007A668 87AE001E */  lh         $t6, 0x1E($sp)
    /* 7B26C 8007A66C 24010016 */  addiu      $at, $zero, 0x16
    /* 7B270 8007A670 15C10006 */  bne        $t6, $at, .L8007A68C
    /* 7B274 8007A674 00000000 */   nop
    /* 7B278 8007A678 8FAF002C */  lw         $t7, 0x2C($sp)
    /* 7B27C 8007A67C 91F80037 */  lbu        $t8, 0x37($t7)
    /* 7B280 8007A680 331900FE */  andi       $t9, $t8, 0xFE
    /* 7B284 8007A684 10000005 */  b          .L8007A69C
    /* 7B288 8007A688 A1F90037 */   sb        $t9, 0x37($t7)
  .L8007A68C:
    /* 7B28C 8007A68C 8FA8002C */  lw         $t0, 0x2C($sp)
    /* 7B290 8007A690 910B0037 */  lbu        $t3, 0x37($t0)
    /* 7B294 8007A694 316A00FD */  andi       $t2, $t3, 0xFD
    /* 7B298 8007A698 A10A0037 */  sb         $t2, 0x37($t0)
  .L8007A69C:
    /* 7B29C 8007A69C 8FAC002C */  lw         $t4, 0x2C($sp)
    /* 7B2A0 8007A6A0 918D0037 */  lbu        $t5, 0x37($t4)
    /* 7B2A4 8007A6A4 15A00003 */  bnez       $t5, .L8007A6B4
    /* 7B2A8 8007A6A8 00000000 */   nop
    /* 7B2AC 8007A6AC 10000008 */  b          .L8007A6D0
    /* 7B2B0 8007A6B0 00000000 */   nop
  .L8007A6B4:
    /* 7B2B4 8007A6B4 8FA90020 */  lw         $t1, 0x20($sp)
    /* 7B2B8 8007A6B8 AFA90024 */  sw         $t1, 0x24($sp)
    /* 7B2BC 8007A6BC 8FAE0024 */  lw         $t6, 0x24($sp)
    /* 7B2C0 8007A6C0 15C0FFC2 */  bnez       $t6, .L8007A5CC
    /* 7B2C4 8007A6C4 00000000 */   nop
  .L8007A6C8:
    /* 7B2C8 8007A6C8 10000001 */  b          .L8007A6D0
    /* 7B2CC 8007A6CC 00000000 */   nop
  .L8007A6D0:
    /* 7B2D0 8007A6D0 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7B2D4 8007A6D4 27BD0028 */  addiu      $sp, $sp, 0x28
    /* 7B2D8 8007A6D8 03E00008 */  jr         $ra
    /* 7B2DC 8007A6DC 00000000 */   nop
endlabel __n_seqpStopOsc

/* Filter frequency of a voice (parameter 19). */
glabel n_alSynSetFilterFreq
    /* 7B2E0 8007A6E0 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 7B2E4 8007A6E4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7B2E8 8007A6E8 AFA40020 */  sw         $a0, 0x20($sp)
    /* 7B2EC 8007A6EC AFA50024 */  sw         $a1, 0x24($sp)
    /* 7B2F0 8007A6F0 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 7B2F4 8007A6F4 8DCF0008 */  lw         $t7, 0x8($t6)
    /* 7B2F8 8007A6F8 11E0001F */  beqz       $t7, .L8007A778
    /* 7B2FC 8007A6FC 00000000 */   nop
    /* 7B300 8007A700 0C019145 */  jal        __n_allocParam
    /* 7B304 8007A704 00000000 */   nop
    /* 7B308 8007A708 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 7B30C 8007A70C 8FB8001C */  lw         $t8, 0x1C($sp)
    /* 7B310 8007A710 17000003 */  bnez       $t8, .L8007A720
    /* 7B314 8007A714 00000000 */   nop
    /* 7B318 8007A718 10000019 */  b          .L8007A780
    /* 7B31C 8007A71C 00000000 */   nop
  .L8007A720:
    /* 7B320 8007A720 8FA90020 */  lw         $t1, 0x20($sp)
    /* 7B324 8007A724 3C198009 */  lui        $t9, %hi(D_800938B4)
    /* 7B328 8007A728 8F3938B4 */  lw         $t9, %lo(D_800938B4)($t9)
    /* 7B32C 8007A72C 8D2A0008 */  lw         $t2, 0x8($t1)
    /* 7B330 8007A730 8FAD001C */  lw         $t5, 0x1C($sp)
    /* 7B334 8007A734 8F28001C */  lw         $t0, 0x1C($t9)
    /* 7B338 8007A738 8D4B0088 */  lw         $t3, 0x88($t2)
    /* 7B33C 8007A73C 010B6021 */  addu       $t4, $t0, $t3
    /* 7B340 8007A740 ADAC0004 */  sw         $t4, 0x4($t5)
    /* 7B344 8007A744 8FAF001C */  lw         $t7, 0x1C($sp)
    /* 7B348 8007A748 240E0013 */  addiu      $t6, $zero, 0x13
    /* 7B34C 8007A74C A5EE0008 */  sh         $t6, 0x8($t7)
    /* 7B350 8007A750 C7A40024 */  lwc1       $f4, 0x24($sp)
    /* 7B354 8007A754 8FB8001C */  lw         $t8, 0x1C($sp)
    /* 7B358 8007A758 E704000C */  swc1       $f4, 0xC($t8)
    /* 7B35C 8007A75C 8FB9001C */  lw         $t9, 0x1C($sp)
    /* 7B360 8007A760 AF200000 */  sw         $zero, 0x0($t9)
    /* 7B364 8007A764 8FA90020 */  lw         $t1, 0x20($sp)
    /* 7B368 8007A768 24050003 */  addiu      $a1, $zero, 0x3
    /* 7B36C 8007A76C 8FA6001C */  lw         $a2, 0x1C($sp)
    /* 7B370 8007A770 0C01B459 */  jal        n_alEnvmixerParam
    /* 7B374 8007A774 8D240008 */   lw        $a0, 0x8($t1)
  .L8007A778:
    /* 7B378 8007A778 10000001 */  b          .L8007A780
    /* 7B37C 8007A77C 00000000 */   nop
  .L8007A780:
    /* 7B380 8007A780 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7B384 8007A784 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 7B388 8007A788 03E00008 */  jr         $ra
    /* 7B38C 8007A78C 00000000 */   nop
endlabel n_alSynSetFilterFreq

/* Filter resonance of a voice (parameter 18). */
glabel n_alSynSetFilterRes
    /* 7B390 8007A790 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 7B394 8007A794 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7B398 8007A798 AFA40020 */  sw         $a0, 0x20($sp)
    /* 7B39C 8007A79C AFA50024 */  sw         $a1, 0x24($sp)
    /* 7B3A0 8007A7A0 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 7B3A4 8007A7A4 8DCF0008 */  lw         $t7, 0x8($t6)
    /* 7B3A8 8007A7A8 11E0001F */  beqz       $t7, .L8007A828
    /* 7B3AC 8007A7AC 00000000 */   nop
    /* 7B3B0 8007A7B0 0C019145 */  jal        __n_allocParam
    /* 7B3B4 8007A7B4 00000000 */   nop
    /* 7B3B8 8007A7B8 AFA2001C */  sw         $v0, 0x1C($sp)
    /* 7B3BC 8007A7BC 8FB8001C */  lw         $t8, 0x1C($sp)
    /* 7B3C0 8007A7C0 17000003 */  bnez       $t8, .L8007A7D0
    /* 7B3C4 8007A7C4 00000000 */   nop
    /* 7B3C8 8007A7C8 10000019 */  b          .L8007A830
    /* 7B3CC 8007A7CC 00000000 */   nop
  .L8007A7D0:
    /* 7B3D0 8007A7D0 8FA90020 */  lw         $t1, 0x20($sp)
    /* 7B3D4 8007A7D4 3C198009 */  lui        $t9, %hi(D_800938B4)
    /* 7B3D8 8007A7D8 8F3938B4 */  lw         $t9, %lo(D_800938B4)($t9)
    /* 7B3DC 8007A7DC 8D2A0008 */  lw         $t2, 0x8($t1)
    /* 7B3E0 8007A7E0 8FAD001C */  lw         $t5, 0x1C($sp)
    /* 7B3E4 8007A7E4 8F28001C */  lw         $t0, 0x1C($t9)
    /* 7B3E8 8007A7E8 8D4B0088 */  lw         $t3, 0x88($t2)
    /* 7B3EC 8007A7EC 010B6021 */  addu       $t4, $t0, $t3
    /* 7B3F0 8007A7F0 ADAC0004 */  sw         $t4, 0x4($t5)
    /* 7B3F4 8007A7F4 8FAF001C */  lw         $t7, 0x1C($sp)
    /* 7B3F8 8007A7F8 240E0012 */  addiu      $t6, $zero, 0x12
    /* 7B3FC 8007A7FC A5EE0008 */  sh         $t6, 0x8($t7)
    /* 7B400 8007A800 93B80027 */  lbu        $t8, 0x27($sp)
    /* 7B404 8007A804 8FB9001C */  lw         $t9, 0x1C($sp)
    /* 7B408 8007A808 AF38000C */  sw         $t8, 0xC($t9)
    /* 7B40C 8007A80C 8FA9001C */  lw         $t1, 0x1C($sp)
    /* 7B410 8007A810 AD200000 */  sw         $zero, 0x0($t1)
    /* 7B414 8007A814 8FAA0020 */  lw         $t2, 0x20($sp)
    /* 7B418 8007A818 24050003 */  addiu      $a1, $zero, 0x3
    /* 7B41C 8007A81C 8FA6001C */  lw         $a2, 0x1C($sp)
    /* 7B420 8007A820 0C01B459 */  jal        n_alEnvmixerParam
    /* 7B424 8007A824 8D440008 */   lw        $a0, 0x8($t2)
  .L8007A828:
    /* 7B428 8007A828 10000001 */  b          .L8007A830
    /* 7B42C 8007A82C 00000000 */   nop
  .L8007A830:
    /* 7B430 8007A830 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7B434 8007A834 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 7B438 8007A838 03E00008 */  jr         $ra
    /* 7B43C 8007A83C 00000000 */   nop
endlabel n_alSynSetFilterRes

/* libultra audio: the effect unit of a bus. */
glabel n_alSynGetFXRef
    /* 7B440 8007A840 00042400 */  sll        $a0, $a0, 16
    /* 7B444 8007A844 00042403 */  sra        $a0, $a0, 16
    /* 7B448 8007A848 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 7B44C 8007A84C 3C0E8009 */  lui        $t6, %hi(D_800938B4)
    /* 7B450 8007A850 8DCE38B4 */  lw         $t6, %lo(D_800938B4)($t6)
    /* 7B454 8007A854 8DCF0030 */  lw         $t7, 0x30($t6)
    /* 7B458 8007A858 AFAF0004 */  sw         $t7, 0x4($sp)
    /* 7B45C 8007A85C 8FB80004 */  lw         $t8, 0x4($sp)
    /* 7B460 8007A860 3C088007 */  lui        $t0, %hi(n_alFxPull)
    /* 7B464 8007A864 25089570 */  addiu      $t0, $t0, %lo(n_alFxPull)
    /* 7B468 8007A868 8F190004 */  lw         $t9, 0x4($t8)
    /* 7B46C 8007A86C 1728000C */  bne        $t9, $t0, .L8007A8A0
    /* 7B470 8007A870 00000000 */   nop
    /* 7B474 8007A874 3C098009 */  lui        $t1, %hi(D_800938B4)
    /* 7B478 8007A878 8D2938B4 */  lw         $t1, %lo(D_800938B4)($t1)
    /* 7B47C 8007A87C 000458C0 */  sll        $t3, $a0, 3
    /* 7B480 8007A880 01645821 */  addu       $t3, $t3, $a0
    /* 7B484 8007A884 8D2A0034 */  lw         $t2, 0x34($t1)
    /* 7B488 8007A888 000B58C0 */  sll        $t3, $t3, 3
    /* 7B48C 8007A88C 014B6021 */  addu       $t4, $t2, $t3
    /* 7B490 8007A890 10000007 */  b          .L8007A8B0
    /* 7B494 8007A894 8D820020 */   lw        $v0, 0x20($t4)
    /* 7B498 8007A898 10000003 */  b          .L8007A8A8
    /* 7B49C 8007A89C 00000000 */   nop
  .L8007A8A0:
    /* 7B4A0 8007A8A0 10000003 */  b          .L8007A8B0
    /* 7B4A4 8007A8A4 00001025 */   or        $v0, $zero, $zero
  .L8007A8A8:
    /* 7B4A8 8007A8A8 10000001 */  b          .L8007A8B0
    /* 7B4AC 8007A8AC 00000000 */   nop
  .L8007A8B0:
    /* 7B4B0 8007A8B0 03E00008 */  jr         $ra
    /* 7B4B4 8007A8B4 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel n_alSynGetFXRef

/* Filter values of a bus. */
glabel amGetBusFilter
    /* 7B4B8 8007A8B8 00042400 */  sll        $a0, $a0, 16
    /* 7B4BC 8007A8BC 00042403 */  sra        $a0, $a0, 16
    /* 7B4C0 8007A8C0 27BDFFF8 */  addiu      $sp, $sp, -0x8
    /* 7B4C4 8007A8C4 3C0E8009 */  lui        $t6, %hi(D_800938B4)
    /* 7B4C8 8007A8C8 8DCE38B4 */  lw         $t6, %lo(D_800938B4)($t6)
    /* 7B4CC 8007A8CC 8DCF0030 */  lw         $t7, 0x30($t6)
    /* 7B4D0 8007A8D0 AFAF0004 */  sw         $t7, 0x4($sp)
    /* 7B4D4 8007A8D4 8FB80004 */  lw         $t8, 0x4($sp)
    /* 7B4D8 8007A8D8 3C088007 */  lui        $t0, %hi(n_alFxPull)
    /* 7B4DC 8007A8DC 25089570 */  addiu      $t0, $t0, %lo(n_alFxPull)
    /* 7B4E0 8007A8E0 8F190004 */  lw         $t9, 0x4($t8)
    /* 7B4E4 8007A8E4 1728000C */  bne        $t9, $t0, .L8007A918
    /* 7B4E8 8007A8E8 00000000 */   nop
    /* 7B4EC 8007A8EC 3C098009 */  lui        $t1, %hi(D_800938B4)
    /* 7B4F0 8007A8F0 8D2938B4 */  lw         $t1, %lo(D_800938B4)($t1)
    /* 7B4F4 8007A8F4 000458C0 */  sll        $t3, $a0, 3
    /* 7B4F8 8007A8F8 01645821 */  addu       $t3, $t3, $a0
    /* 7B4FC 8007A8FC 8D2A0034 */  lw         $t2, 0x34($t1)
    /* 7B500 8007A900 000B58C0 */  sll        $t3, $t3, 3
    /* 7B504 8007A904 014B6021 */  addu       $t4, $t2, $t3
    /* 7B508 8007A908 10000007 */  b          .L8007A928
    /* 7B50C 8007A90C 8D820044 */   lw        $v0, 0x44($t4)
    /* 7B510 8007A910 10000003 */  b          .L8007A920
    /* 7B514 8007A914 00000000 */   nop
  .L8007A918:
    /* 7B518 8007A918 10000003 */  b          .L8007A928
    /* 7B51C 8007A91C 00001025 */   or        $v0, $zero, $zero
  .L8007A920:
    /* 7B520 8007A920 10000001 */  b          .L8007A928
    /* 7B524 8007A924 00000000 */   nop
  .L8007A928:
    /* 7B528 8007A928 03E00008 */  jr         $ra
    /* 7B52C 8007A92C 27BD0008 */   addiu     $sp, $sp, 0x8
endlabel amGetBusFilter

/* passes a parameter on to n_alFxParamHdl */
glabel n_alSynSetFXParam
    /* 7B530 8007A930 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* 7B534 8007A934 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7B538 8007A938 AFA40020 */  sw         $a0, 0x20($sp)
    /* 7B53C 8007A93C AFA50024 */  sw         $a1, 0x24($sp)
    /* 7B540 8007A940 AFA60028 */  sw         $a2, 0x28($sp)
    /* 7B544 8007A944 8FAE0020 */  lw         $t6, 0x20($sp)
    /* 7B548 8007A948 AFAE001C */  sw         $t6, 0x1C($sp)
    /* 7B54C 8007A94C 8FA4001C */  lw         $a0, 0x1C($sp)
    /* 7B550 8007A950 87A50026 */  lh         $a1, 0x26($sp)
    /* 7B554 8007A954 0C01A76C */  jal        n_alFxParamHdl
    /* 7B558 8007A958 8FA60028 */   lw        $a2, 0x28($sp)
    /* 7B55C 8007A95C 10000001 */  b          .L8007A964
    /* 7B560 8007A960 00000000 */   nop
  .L8007A964:
    /* 7B564 8007A964 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7B568 8007A968 27BD0020 */  addiu      $sp, $sp, 0x20
    /* 7B56C 8007A96C 03E00008 */  jr         $ra
    /* 7B570 8007A970 00000000 */   nop
endlabel n_alSynSetFXParam

/* Sets frequency or resonance of a bus filter. */
glabel amSetBusFilterParam
    /* 7B574 8007A974 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* 7B578 8007A978 AFBF0014 */  sw         $ra, 0x14($sp)
    /* 7B57C 8007A97C AFA40018 */  sw         $a0, 0x18($sp)
    /* 7B580 8007A980 AFA5001C */  sw         $a1, 0x1C($sp)
    /* 7B584 8007A984 AFA60020 */  sw         $a2, 0x20($sp)
    /* 7B588 8007A988 87AE001E */  lh         $t6, 0x1E($sp)
    /* 7B58C 8007A98C 24010008 */  addiu      $at, $zero, 0x8
    /* 7B590 8007A990 15C1000E */  bne        $t6, $at, .L8007A9CC
    /* 7B594 8007A994 00000000 */   nop
    /* 7B598 8007A998 8FAF0020 */  lw         $t7, 0x20($sp)
    /* 7B59C 8007A99C 3C01800A */  lui        $at, %hi(D_800A2700)
    /* 7B5A0 8007A9A0 C4282700 */  lwc1       $f8, %lo(D_800A2700)($at)
    /* 7B5A4 8007A9A4 8DF80000 */  lw         $t8, 0x0($t7)
    /* 7B5A8 8007A9A8 8FA90018 */  lw         $t1, 0x18($sp)
    /* 7B5AC 8007A9AC 44982000 */  mtc1       $t8, $f4
    /* 7B5B0 8007A9B0 00000000 */  nop
    /* 7B5B4 8007A9B4 468021A0 */  cvt.s.w    $f6, $f4
    /* 7B5B8 8007A9B8 46083282 */  mul.s      $f10, $f6, $f8
    /* 7B5BC 8007A9BC 4600540D */  trunc.w.s  $f16, $f10
    /* 7B5C0 8007A9C0 44088000 */  mfc1       $t0, $f16
    /* 7B5C4 8007A9C4 10000009 */  b          .L8007A9EC
    /* 7B5C8 8007A9C8 A5280002 */   sh        $t0, 0x2($t1)
  .L8007A9CC:
    /* 7B5CC 8007A9CC 87AA001E */  lh         $t2, 0x1E($sp)
    /* 7B5D0 8007A9D0 24010009 */  addiu      $at, $zero, 0x9
    /* 7B5D4 8007A9D4 15410005 */  bne        $t2, $at, .L8007A9EC
    /* 7B5D8 8007A9D8 00000000 */   nop
    /* 7B5DC 8007A9DC 8FAB0020 */  lw         $t3, 0x20($sp)
    /* 7B5E0 8007A9E0 8FAD0018 */  lw         $t5, 0x18($sp)
    /* 7B5E4 8007A9E4 8D6C0000 */  lw         $t4, 0x0($t3)
    /* 7B5E8 8007A9E8 A5AC0000 */  sh         $t4, 0x0($t5)
  .L8007A9EC:
    /* 7B5EC 8007A9EC 3C0E8009 */  lui        $t6, %hi(D_800938B4)
    /* 7B5F0 8007A9F0 8DCE38B4 */  lw         $t6, %lo(D_800938B4)($t6)
    /* 7B5F4 8007A9F4 8FA40018 */  lw         $a0, 0x18($sp)
    /* 7B5F8 8007A9F8 8DCF0040 */  lw         $t7, 0x40($t6)
    /* 7B5FC 8007A9FC 448F9000 */  mtc1       $t7, $f18
    /* 7B600 8007AA00 00000000 */  nop
    /* 7B604 8007AA04 468094A0 */  cvt.s.w    $f18, $f18
    /* 7B608 8007AA08 44059000 */  mfc1       $a1, $f18
    /* 7B60C 8007AA0C 0C01ABB1 */  jal        amSetFilter
    /* 7B610 8007AA10 00000000 */   nop
    /* 7B614 8007AA14 10000001 */  b          .L8007AA1C
    /* 7B618 8007AA18 00000000 */   nop
  .L8007AA1C:
    /* 7B61C 8007AA1C 8FBF0014 */  lw         $ra, 0x14($sp)
    /* 7B620 8007AA20 27BD0018 */  addiu      $sp, $sp, 0x18
    /* 7B624 8007AA24 03E00008 */  jr         $ra
    /* 7B628 8007AA28 00000000 */   nop
endlabel amSetBusFilterParam
    /* 7B62C 8007AA2C 00000000 */  nop
