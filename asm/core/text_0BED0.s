.include "macro.inc"

.set noat
.set noreorder
.set gp=64

.section .text, "ax"

/* Sets up a priority heap in given buffers. */
glabel heapInit
    /* BED0 8000B2D0 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* BED4 8000B2D4 AFB00018 */  sw         $s0, 0x18($sp)
    /* BED8 8000B2D8 00808025 */  or         $s0, $a0, $zero
    /* BEDC 8000B2DC AFBF001C */  sw         $ra, 0x1C($sp)
    /* BEE0 8000B2E0 AFA50024 */  sw         $a1, 0x24($sp)
    /* BEE4 8000B2E4 8FAE0024 */  lw         $t6, 0x24($sp)
    /* BEE8 8000B2E8 AE06000C */  sw         $a2, 0xC($s0)
    /* BEEC 8000B2EC A6000000 */  sh         $zero, 0x0($s0)
    /* BEF0 8000B2F0 A6070002 */  sh         $a3, 0x2($s0)
    /* BEF4 8000B2F4 AE0E0008 */  sw         $t6, 0x8($s0)
    /* BEF8 8000B2F8 8FAF0030 */  lw         $t7, 0x30($sp)
    /* BEFC 8000B2FC 00072840 */  sll        $a1, $a3, 1
    /* BF00 8000B300 24A50002 */  addiu      $a1, $a1, 0x2
    /* BF04 8000B304 A60F0004 */  sh         $t7, 0x4($s0)
    /* BF08 8000B308 0C01F3F8 */  jal        bzero
    /* BF0C 8000B30C 8FA40024 */   lw        $a0, 0x24($sp)
    /* BF10 8000B310 8E190008 */  lw         $t9, 0x8($s0)
    /* BF14 8000B314 2418007F */  addiu      $t8, $zero, 0x7F
    /* BF18 8000B318 02001025 */  or         $v0, $s0, $zero
    /* BF1C 8000B31C A3380000 */  sb         $t8, 0x0($t9)
    /* BF20 8000B320 8FBF001C */  lw         $ra, 0x1C($sp)
    /* BF24 8000B324 8FB00018 */  lw         $s0, 0x18($sp)
    /* BF28 8000B328 27BD0020 */  addiu      $sp, $sp, 0x20
    /* BF2C 8000B32C 03E00008 */  jr         $ra
    /* BF30 8000B330 00000000 */   nop
endlabel heapInit

/* Allocates a priority heap. */
glabel heapAlloc
    /* BF34 8000B334 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* BF38 8000B338 AFBF0014 */  sw         $ra, 0x14($sp)
    /* BF3C 8000B33C AFA50024 */  sw         $a1, 0x24($sp)
    /* BF40 8000B340 00803825 */  or         $a3, $a0, $zero
    /* BF44 8000B344 8FAE0024 */  lw         $t6, 0x24($sp)
    /* BF48 8000B348 00071840 */  sll        $v1, $a3, 1
    /* BF4C 8000B34C AFA30018 */  sw         $v1, 0x18($sp)
    /* BF50 8000B350 01C70019 */  multu      $t6, $a3
    /* BF54 8000B354 2405001A */  addiu      $a1, $zero, 0x1A
    /* BF58 8000B358 00003025 */  or         $a2, $zero, $zero
    /* BF5C 8000B35C AFA70020 */  sw         $a3, 0x20($sp)
    /* BF60 8000B360 00007812 */  mflo       $t7
    /* BF64 8000B364 006F2021 */  addu       $a0, $v1, $t7
    /* BF68 8000B368 0C005AAA */  jal        mmAlloc
    /* BF6C 8000B36C 24840012 */   addiu     $a0, $a0, 0x12
    /* BF70 8000B370 8FA30018 */  lw         $v1, 0x18($sp)
    /* BF74 8000B374 8FA70020 */  lw         $a3, 0x20($sp)
    /* BF78 8000B378 24440010 */  addiu      $a0, $v0, 0x10
    /* BF7C 8000B37C 0083C021 */  addu       $t8, $a0, $v1
    /* BF80 8000B380 27190002 */  addiu      $t9, $t8, 0x2
    /* BF84 8000B384 AC440008 */  sw         $a0, 0x8($v0)
    /* BF88 8000B388 AC59000C */  sw         $t9, 0xC($v0)
    /* BF8C 8000B38C A4400000 */  sh         $zero, 0x0($v0)
    /* BF90 8000B390 A4470002 */  sh         $a3, 0x2($v0)
    /* BF94 8000B394 8FA80024 */  lw         $t0, 0x24($sp)
    /* BF98 8000B398 24650002 */  addiu      $a1, $v1, 0x2
    /* BF9C 8000B39C A4480004 */  sh         $t0, 0x4($v0)
    /* BFA0 8000B3A0 0C01F3F8 */  jal        bzero
    /* BFA4 8000B3A4 AFA2001C */   sw        $v0, 0x1C($sp)
    /* BFA8 8000B3A8 8FA2001C */  lw         $v0, 0x1C($sp)
    /* BFAC 8000B3AC 2409007F */  addiu      $t1, $zero, 0x7F
    /* BFB0 8000B3B0 8C4A0008 */  lw         $t2, 0x8($v0)
    /* BFB4 8000B3B4 A1490000 */  sb         $t1, 0x0($t2)
    /* BFB8 8000B3B8 8FBF0014 */  lw         $ra, 0x14($sp)
    /* BFBC 8000B3BC 03E00008 */  jr         $ra
    /* BFC0 8000B3C0 27BD0020 */   addiu     $sp, $sp, 0x20
endlabel heapAlloc

/* frees the heap */
glabel heapFree
    /* BFC4 8000B3C4 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* BFC8 8000B3C8 AFBF0014 */  sw         $ra, 0x14($sp)
    /* BFCC 8000B3CC 0C005CBA */  jal        mmFree
    /* BFD0 8000B3D0 00000000 */   nop
    /* BFD4 8000B3D4 8FBF0014 */  lw         $ra, 0x14($sp)
    /* BFD8 8000B3D8 27BD0018 */  addiu      $sp, $sp, 0x18
    /* BFDC 8000B3DC 03E00008 */  jr         $ra
    /* BFE0 8000B3E0 00000000 */   nop
endlabel heapFree

/* Adds an item with a priority to a heap. */
glabel heapInsert
    /* BFE4 8000B3E4 27BDFFE0 */  addiu      $sp, $sp, -0x20
    /* BFE8 8000B3E8 AFBF0014 */  sw         $ra, 0x14($sp)
    /* BFEC 8000B3EC AFA50024 */  sw         $a1, 0x24($sp)
    /* BFF0 8000B3F0 AFA60028 */  sw         $a2, 0x28($sp)
    /* BFF4 8000B3F4 00803825 */  or         $a3, $a0, $zero
    /* BFF8 8000B3F8 84E30002 */  lh         $v1, 0x2($a3)
    /* BFFC 8000B3FC 00001025 */  or         $v0, $zero, $zero
    /* C000 8000B400 5860000F */  blezl      $v1, .L8000B440
    /* C004 8000B404 84E60004 */   lh        $a2, 0x4($a3)
    /* C008 8000B408 8CE40008 */  lw         $a0, 0x8($a3)
    /* C00C 8000B40C 00027040 */  sll        $t6, $v0, 1
  .L8000B410:
    /* C010 8000B410 008E7821 */  addu       $t7, $a0, $t6
    /* C014 8000B414 91F80000 */  lbu        $t8, 0x0($t7)
    /* C018 8000B418 33190080 */  andi       $t9, $t8, 0x80
    /* C01C 8000B41C 57200004 */  bnel       $t9, $zero, .L8000B430
    /* C020 8000B420 24420001 */   addiu     $v0, $v0, 0x1
    /* C024 8000B424 AFA20018 */  sw         $v0, 0x18($sp)
    /* C028 8000B428 00601025 */  or         $v0, $v1, $zero
    /* C02C 8000B42C 24420001 */  addiu      $v0, $v0, 0x1
  .L8000B430:
    /* C030 8000B430 0043082A */  slt        $at, $v0, $v1
    /* C034 8000B434 5420FFF6 */  bnel       $at, $zero, .L8000B410
    /* C038 8000B438 00027040 */   sll       $t6, $v0, 1
    /* C03C 8000B43C 84E60004 */  lh         $a2, 0x4($a3)
  .L8000B440:
    /* C040 8000B440 8FA90018 */  lw         $t1, 0x18($sp)
    /* C044 8000B444 8CE8000C */  lw         $t0, 0xC($a3)
    /* C048 8000B448 AFA70020 */  sw         $a3, 0x20($sp)
    /* C04C 8000B44C 01260019 */  multu      $t1, $a2
    /* C050 8000B450 8FA40028 */  lw         $a0, 0x28($sp)
    /* C054 8000B454 00005012 */  mflo       $t2
    /* C058 8000B458 010A2821 */  addu       $a1, $t0, $t2
    /* C05C 8000B45C 0C01F140 */  jal        bcopy
    /* C060 8000B460 00000000 */   nop
    /* C064 8000B464 8FA70020 */  lw         $a3, 0x20($sp)
    /* C068 8000B468 8FA60018 */  lw         $a2, 0x18($sp)
    /* C06C 8000B46C 8CEB0008 */  lw         $t3, 0x8($a3)
    /* C070 8000B470 00066040 */  sll        $t4, $a2, 1
    /* C074 8000B474 016C1821 */  addu       $v1, $t3, $t4
    /* C078 8000B478 906D0000 */  lbu        $t5, 0x0($v1)
    /* C07C 8000B47C 35AE0080 */  ori        $t6, $t5, 0x80
    /* C080 8000B480 A06E0000 */  sb         $t6, 0x0($v1)
    /* C084 8000B484 84EF0000 */  lh         $t7, 0x0($a3)
    /* C088 8000B488 8CF90008 */  lw         $t9, 0x8($a3)
    /* C08C 8000B48C 25F80001 */  addiu      $t8, $t7, 0x1
    /* C090 8000B490 A4F80000 */  sh         $t8, 0x0($a3)
    /* C094 8000B494 84E90000 */  lh         $t1, 0x0($a3)
    /* C098 8000B498 00094040 */  sll        $t0, $t1, 1
    /* C09C 8000B49C 03285021 */  addu       $t2, $t9, $t0
    /* C0A0 8000B4A0 A1460001 */  sb         $a2, 0x1($t2)
    /* C0A4 8000B4A4 84EC0000 */  lh         $t4, 0x0($a3)
    /* C0A8 8000B4A8 8CEB0008 */  lw         $t3, 0x8($a3)
    /* C0AC 8000B4AC 000C6840 */  sll        $t5, $t4, 1
    /* C0B0 8000B4B0 016D1021 */  addu       $v0, $t3, $t5
    /* C0B4 8000B4B4 904E0000 */  lbu        $t6, 0x0($v0)
    /* C0B8 8000B4B8 31CF0080 */  andi       $t7, $t6, 0x80
    /* C0BC 8000B4BC A04F0000 */  sb         $t7, 0x0($v0)
    /* C0C0 8000B4C0 84E90000 */  lh         $t1, 0x0($a3)
    /* C0C4 8000B4C4 8CF80008 */  lw         $t8, 0x8($a3)
    /* C0C8 8000B4C8 93AA0027 */  lbu        $t2, 0x27($sp)
    /* C0CC 8000B4CC 0009C840 */  sll        $t9, $t1, 1
    /* C0D0 8000B4D0 03191021 */  addu       $v0, $t8, $t9
    /* C0D4 8000B4D4 90480000 */  lbu        $t0, 0x0($v0)
    /* C0D8 8000B4D8 010A6025 */  or         $t4, $t0, $t2
    /* C0DC 8000B4DC A04C0000 */  sb         $t4, 0x0($v0)
    /* C0E0 8000B4E0 84E50000 */  lh         $a1, 0x0($a3)
    /* C0E4 8000B4E4 0C002DB4 */  jal        heapSiftUp
    /* C0E8 8000B4E8 8CE40008 */   lw        $a0, 0x8($a3)
    /* C0EC 8000B4EC 8FBF0014 */  lw         $ra, 0x14($sp)
    /* C0F0 8000B4F0 27BD0020 */  addiu      $sp, $sp, 0x20
    /* C0F4 8000B4F4 03E00008 */  jr         $ra
    /* C0F8 8000B4F8 00000000 */   nop
endlabel heapInsert

/* Copies out and removes the item with the highest priority. */
glabel heapPop
    /* C0FC 8000B4FC 27BDFFD8 */  addiu      $sp, $sp, -0x28
    /* C100 8000B500 AFBF0014 */  sw         $ra, 0x14($sp)
    /* C104 8000B504 00803825 */  or         $a3, $a0, $zero
    /* C108 8000B508 8CE20008 */  lw         $v0, 0x8($a3)
    /* C10C 8000B50C 2401FF7F */  addiu      $at, $zero, -0x81
    /* C110 8000B510 904E0002 */  lbu        $t6, 0x2($v0)
    /* C114 8000B514 90480003 */  lbu        $t0, 0x3($v0)
    /* C118 8000B518 01C17824 */  and        $t7, $t6, $at
    /* C11C 8000B51C AFAF001C */  sw         $t7, 0x1C($sp)
    /* C120 8000B520 84E60004 */  lh         $a2, 0x4($a3)
    /* C124 8000B524 8CF8000C */  lw         $t8, 0xC($a3)
    /* C128 8000B528 AFA70028 */  sw         $a3, 0x28($sp)
    /* C12C 8000B52C 01060019 */  multu      $t0, $a2
    /* C130 8000B530 AFA80020 */  sw         $t0, 0x20($sp)
    /* C134 8000B534 0000C812 */  mflo       $t9
    /* C138 8000B538 03192021 */  addu       $a0, $t8, $t9
    /* C13C 8000B53C 0C01F140 */  jal        bcopy
    /* C140 8000B540 00000000 */   nop
    /* C144 8000B544 8FA70028 */  lw         $a3, 0x28($sp)
    /* C148 8000B548 8FA80020 */  lw         $t0, 0x20($sp)
    /* C14C 8000B54C 24060001 */  addiu      $a2, $zero, 0x1
    /* C150 8000B550 8CEA0008 */  lw         $t2, 0x8($a3)
    /* C154 8000B554 00085840 */  sll        $t3, $t0, 1
    /* C158 8000B558 014B1821 */  addu       $v1, $t2, $t3
    /* C15C 8000B55C 906C0000 */  lbu        $t4, 0x0($v1)
    /* C160 8000B560 318DFF7F */  andi       $t5, $t4, 0xFF7F
    /* C164 8000B564 A06D0000 */  sb         $t5, 0x0($v1)
    /* C168 8000B568 8CE20008 */  lw         $v0, 0x8($a3)
    /* C16C 8000B56C 904E0002 */  lbu        $t6, 0x2($v0)
    /* C170 8000B570 31CF0080 */  andi       $t7, $t6, 0x80
    /* C174 8000B574 A04F0002 */  sb         $t7, 0x2($v0)
    /* C178 8000B578 84F90000 */  lh         $t9, 0x0($a3)
    /* C17C 8000B57C 8CE20008 */  lw         $v0, 0x8($a3)
    /* C180 8000B580 00195040 */  sll        $t2, $t9, 1
    /* C184 8000B584 004A5821 */  addu       $t3, $v0, $t2
    /* C188 8000B588 916C0000 */  lbu        $t4, 0x0($t3)
    /* C18C 8000B58C 90580002 */  lbu        $t8, 0x2($v0)
    /* C190 8000B590 318DFF7F */  andi       $t5, $t4, 0xFF7F
    /* C194 8000B594 030D7025 */  or         $t6, $t8, $t5
    /* C198 8000B598 A04E0002 */  sb         $t6, 0x2($v0)
    /* C19C 8000B59C 84EF0000 */  lh         $t7, 0x0($a3)
    /* C1A0 8000B5A0 8CE20008 */  lw         $v0, 0x8($a3)
    /* C1A4 8000B5A4 000FC840 */  sll        $t9, $t7, 1
    /* C1A8 8000B5A8 00595021 */  addu       $t2, $v0, $t9
    /* C1AC 8000B5AC 914B0001 */  lbu        $t3, 0x1($t2)
    /* C1B0 8000B5B0 A04B0003 */  sb         $t3, 0x3($v0)
    /* C1B4 8000B5B4 84EC0000 */  lh         $t4, 0x0($a3)
    /* C1B8 8000B5B8 8CE40008 */  lw         $a0, 0x8($a3)
    /* C1BC 8000B5BC 2598FFFF */  addiu      $t8, $t4, -0x1
    /* C1C0 8000B5C0 A4F80000 */  sh         $t8, 0x0($a3)
    /* C1C4 8000B5C4 0C002DE6 */  jal        heapSiftDown
    /* C1C8 8000B5C8 84E50000 */   lh        $a1, 0x0($a3)
    /* C1CC 8000B5CC 8FA2001C */  lw         $v0, 0x1C($sp)
    /* C1D0 8000B5D0 8FBF0014 */  lw         $ra, 0x14($sp)
    /* C1D4 8000B5D4 27BD0028 */  addiu      $sp, $sp, 0x28
    /* C1D8 8000B5D8 03E00008 */  jr         $ra
    /* C1DC 8000B5DC 00000000 */   nop
endlabel heapPop

/* Removes an item of a heap by its place. */
glabel heapRemove
    /* C1E0 8000B5E0 27BDFFE8 */  addiu      $sp, $sp, -0x18
    /* C1E4 8000B5E4 AFBF0014 */  sw         $ra, 0x14($sp)
    /* C1E8 8000B5E8 AFA5001C */  sw         $a1, 0x1C($sp)
    /* C1EC 8000B5EC 00803825 */  or         $a3, $a0, $zero
    /* C1F0 8000B5F0 240AFF7F */  addiu      $t2, $zero, -0x81
    /* C1F4 8000B5F4 8FA6001C */  lw         $a2, 0x1C($sp)
    /* C1F8 8000B5F8 8CE20008 */  lw         $v0, 0x8($a3)
    /* C1FC 8000B5FC 00067040 */  sll        $t6, $a2, 1
    /* C200 8000B600 004E7821 */  addu       $t7, $v0, $t6
    /* C204 8000B604 91E90001 */  lbu        $t1, 0x1($t7)
    /* C208 8000B608 01C03025 */  or         $a2, $t6, $zero
    /* C20C 8000B60C 0009C040 */  sll        $t8, $t1, 1
    /* C210 8000B610 00584021 */  addu       $t0, $v0, $t8
    /* C214 8000B614 91190000 */  lbu        $t9, 0x0($t0)
    /* C218 8000B618 032A5824 */  and        $t3, $t9, $t2
    /* C21C 8000B61C A10B0000 */  sb         $t3, 0x0($t0)
    /* C220 8000B620 8CEC0008 */  lw         $t4, 0x8($a3)
    /* C224 8000B624 018E1821 */  addu       $v1, $t4, $t6
    /* C228 8000B628 906D0000 */  lbu        $t5, 0x0($v1)
    /* C22C 8000B62C 31AE0080 */  andi       $t6, $t5, 0x80
    /* C230 8000B630 A06E0000 */  sb         $t6, 0x0($v1)
    /* C234 8000B634 84F80000 */  lh         $t8, 0x0($a3)
    /* C238 8000B638 8CE20008 */  lw         $v0, 0x8($a3)
    /* C23C 8000B63C 0018C840 */  sll        $t9, $t8, 1
    /* C240 8000B640 00595821 */  addu       $t3, $v0, $t9
    /* C244 8000B644 916C0000 */  lbu        $t4, 0x0($t3)
    /* C248 8000B648 00461821 */  addu       $v1, $v0, $a2
    /* C24C 8000B64C 906F0000 */  lbu        $t7, 0x0($v1)
    /* C250 8000B650 018A6824 */  and        $t5, $t4, $t2
    /* C254 8000B654 01ED7025 */  or         $t6, $t7, $t5
    /* C258 8000B658 A06E0000 */  sb         $t6, 0x0($v1)
    /* C25C 8000B65C 84F80000 */  lh         $t8, 0x0($a3)
    /* C260 8000B660 8CE20008 */  lw         $v0, 0x8($a3)
    /* C264 8000B664 0018C840 */  sll        $t9, $t8, 1
    /* C268 8000B668 00595821 */  addu       $t3, $v0, $t9
    /* C26C 8000B66C 916C0001 */  lbu        $t4, 0x1($t3)
    /* C270 8000B670 00467821 */  addu       $t7, $v0, $a2
    /* C274 8000B674 A1EC0001 */  sb         $t4, 0x1($t7)
    /* C278 8000B678 84ED0000 */  lh         $t5, 0x0($a3)
    /* C27C 8000B67C 8CE40008 */  lw         $a0, 0x8($a3)
    /* C280 8000B680 25AEFFFF */  addiu      $t6, $t5, -0x1
    /* C284 8000B684 A4EE0000 */  sh         $t6, 0x0($a3)
    /* C288 8000B688 8FA6001C */  lw         $a2, 0x1C($sp)
    /* C28C 8000B68C 0C002DE6 */  jal        heapSiftDown
    /* C290 8000B690 84E50000 */   lh        $a1, 0x0($a3)
    /* C294 8000B694 8FBF0014 */  lw         $ra, 0x14($sp)
    /* C298 8000B698 27BD0018 */  addiu      $sp, $sp, 0x18
    /* C29C 8000B69C 03E00008 */  jr         $ra
    /* C2A0 8000B6A0 00000000 */   nop
endlabel heapRemove

/* count equals capacity */
glabel heapIsFull
    /* C2A4 8000B6A4 848E0002 */  lh         $t6, 0x2($a0)
    /* C2A8 8000B6A8 848F0000 */  lh         $t7, 0x0($a0)
    /* C2AC 8000B6AC 01CF1026 */  xor        $v0, $t6, $t7
    /* C2B0 8000B6B0 2C420001 */  sltiu      $v0, $v0, 0x1
    /* C2B4 8000B6B4 03E00008 */  jr         $ra
    /* C2B8 8000B6B8 00000000 */   nop
endlabel heapIsFull

/* count is 0 */
glabel heapIsEmpty
    /* C2BC 8000B6BC 84820000 */  lh         $v0, 0x0($a0)
    /* C2C0 8000B6C0 2C4E0001 */  sltiu      $t6, $v0, 0x1
    /* C2C4 8000B6C4 01C01025 */  or         $v0, $t6, $zero
    /* C2C8 8000B6C8 03E00008 */  jr         $ra
    /* C2CC 8000B6CC 00000000 */   nop
endlabel heapIsEmpty

/* Moves an entry of a heap up. */
glabel heapSiftUp
    /* C2D0 8000B6D0 240BFF7F */  addiu      $t3, $zero, -0x81
    /* C2D4 8000B6D4 00054843 */  sra        $t1, $a1, 1
    /* C2D8 8000B6D8 00057040 */  sll        $t6, $a1, 1
    /* C2DC 8000B6DC 3138FFFF */  andi       $t8, $t1, 0xFFFF
    /* C2E0 8000B6E0 008E1821 */  addu       $v1, $a0, $t6
    /* C2E4 8000B6E4 0018C840 */  sll        $t9, $t8, 1
    /* C2E8 8000B6E8 90660000 */  lbu        $a2, 0x0($v1)
    /* C2EC 8000B6EC 00996021 */  addu       $t4, $a0, $t9
    /* C2F0 8000B6F0 918D0000 */  lbu        $t5, 0x0($t4)
    /* C2F4 8000B6F4 00CB1024 */  and        $v0, $a2, $t3
    /* C2F8 8000B6F8 304AFFFF */  andi       $t2, $v0, 0xFFFF
    /* C2FC 8000B6FC 01AB7024 */  and        $t6, $t5, $t3
    /* C300 8000B700 01CA082A */  slt        $at, $t6, $t2
    /* C304 8000B704 90670001 */  lbu        $a3, 0x1($v1)
    /* C308 8000B708 1020001C */  beqz       $at, .L8000B77C
    /* C30C 8000B70C 3128FFFF */   andi      $t0, $t1, 0xFFFF
    /* C310 8000B710 00087840 */  sll        $t7, $t0, 1
    /* C314 8000B714 008F1021 */  addu       $v0, $a0, $t7
    /* C318 8000B718 0005C040 */  sll        $t8, $a1, 1
  .L8000B71C:
    /* C31C 8000B71C 00981821 */  addu       $v1, $a0, $t8
    /* C320 8000B720 906C0000 */  lbu        $t4, 0x0($v1)
    /* C324 8000B724 90590001 */  lbu        $t9, 0x1($v0)
    /* C328 8000B728 01002825 */  or         $a1, $t0, $zero
    /* C32C 8000B72C 318E0080 */  andi       $t6, $t4, 0x80
    /* C330 8000B730 A06E0000 */  sb         $t6, 0x0($v1)
    /* C334 8000B734 A0790001 */  sb         $t9, 0x1($v1)
    /* C338 8000B738 904F0000 */  lbu        $t7, 0x0($v0)
    /* C33C 8000B73C 00084043 */  sra        $t0, $t0, 1
    /* C340 8000B740 310CFFFF */  andi       $t4, $t0, 0xFFFF
    /* C344 8000B744 01EBC024 */  and        $t8, $t7, $t3
    /* C348 8000B748 01D8C825 */  or         $t9, $t6, $t8
    /* C34C 8000B74C 000C6840 */  sll        $t5, $t4, 1
    /* C350 8000B750 A0790000 */  sb         $t9, 0x0($v1)
    /* C354 8000B754 008D1021 */  addu       $v0, $a0, $t5
    /* C358 8000B758 904F0000 */  lbu        $t7, 0x0($v0)
    /* C35C 8000B75C 01804025 */  or         $t0, $t4, $zero
    /* C360 8000B760 01EB7024 */  and        $t6, $t7, $t3
    /* C364 8000B764 01CA082A */  slt        $at, $t6, $t2
    /* C368 8000B768 5420FFEC */  bnel       $at, $zero, .L8000B71C
    /* C36C 8000B76C 0005C040 */   sll       $t8, $a1, 1
    /* C370 8000B770 0005C040 */  sll        $t8, $a1, 1
    /* C374 8000B774 00981821 */  addu       $v1, $a0, $t8
    /* C378 8000B778 90660000 */  lbu        $a2, 0x0($v1)
  .L8000B77C:
    /* C37C 8000B77C 30CC0080 */  andi       $t4, $a2, 0x80
    /* C380 8000B780 A06C0000 */  sb         $t4, 0x0($v1)
    /* C384 8000B784 018A6825 */  or         $t5, $t4, $t2
    /* C388 8000B788 A06D0000 */  sb         $t5, 0x0($v1)
    /* C38C 8000B78C A0670001 */  sb         $a3, 0x1($v1)
    /* C390 8000B790 03E00008 */  jr         $ra
    /* C394 8000B794 00000000 */   nop
endlabel heapSiftUp

/* Moves an entry of a heap down. */
glabel heapSiftDown
    /* C398 8000B798 27BDFFF0 */  addiu      $sp, $sp, -0x10
    /* C39C 8000B79C AFB1000C */  sw         $s1, 0xC($sp)
    /* C3A0 8000B7A0 2411FF7F */  addiu      $s1, $zero, -0x81
    /* C3A4 8000B7A4 AFB00008 */  sw         $s0, 0x8($sp)
    /* C3A8 8000B7A8 00067040 */  sll        $t6, $a2, 1
    /* C3AC 8000B7AC 008E1821 */  addu       $v1, $a0, $t6
    /* C3B0 8000B7B0 90670000 */  lbu        $a3, 0x0($v1)
    /* C3B4 8000B7B4 00054843 */  sra        $t1, $a1, 1
    /* C3B8 8000B7B8 0126082A */  slt        $at, $t1, $a2
    /* C3BC 8000B7BC 00F11024 */  and        $v0, $a3, $s1
    /* C3C0 8000B7C0 304FFFFF */  andi       $t7, $v0, 0xFFFF
    /* C3C4 8000B7C4 01E01025 */  or         $v0, $t7, $zero
    /* C3C8 8000B7C8 1420002B */  bnez       $at, .L8000B878
    /* C3CC 8000B7CC 90680001 */   lbu       $t0, 0x1($v1)
    /* C3D0 8000B7D0 01E08025 */  or         $s0, $t7, $zero
  .L8000B7D4:
    /* C3D4 8000B7D4 00C65821 */  addu       $t3, $a2, $a2
    /* C3D8 8000B7D8 316CFFFF */  andi       $t4, $t3, 0xFFFF
    /* C3DC 8000B7DC 0006C040 */  sll        $t8, $a2, 1
    /* C3E0 8000B7E0 00981821 */  addu       $v1, $a0, $t8
    /* C3E4 8000B7E4 0185082A */  slt        $at, $t4, $a1
    /* C3E8 8000B7E8 316AFFFF */  andi       $t2, $t3, 0xFFFF
    /* C3EC 8000B7EC 1020000D */  beqz       $at, .L8000B824
    /* C3F0 8000B7F0 90670000 */   lbu       $a3, 0x0($v1)
    /* C3F4 8000B7F4 000CC840 */  sll        $t9, $t4, 1
    /* C3F8 8000B7F8 00997021 */  addu       $t6, $a0, $t9
    /* C3FC 8000B7FC 91CF0000 */  lbu        $t7, 0x0($t6)
    /* C400 8000B800 01F1C024 */  and        $t8, $t7, $s1
    /* C404 8000B804 91CF0002 */  lbu        $t7, 0x2($t6)
    /* C408 8000B808 01F1C824 */  and        $t9, $t7, $s1
    /* C40C 8000B80C 0319082A */  slt        $at, $t8, $t9
    /* C410 8000B810 50200005 */  beql       $at, $zero, .L8000B828
    /* C414 8000B814 000A7840 */   sll       $t7, $t2, 1
    /* C418 8000B818 258A0001 */  addiu      $t2, $t4, 0x1
    /* C41C 8000B81C 314EFFFF */  andi       $t6, $t2, 0xFFFF
    /* C420 8000B820 01C05025 */  or         $t2, $t6, $zero
  .L8000B824:
    /* C424 8000B824 000A7840 */  sll        $t7, $t2, 1
  .L8000B828:
    /* C428 8000B828 008F5821 */  addu       $t3, $a0, $t7
    /* C42C 8000B82C 91780000 */  lbu        $t8, 0x0($t3)
    /* C430 8000B830 30EF0080 */  andi       $t7, $a3, 0x80
    /* C434 8000B834 0311C824 */  and        $t9, $t8, $s1
    /* C438 8000B838 0219082A */  slt        $at, $s0, $t9
    /* C43C 8000B83C 5020000F */  beql       $at, $zero, .L8000B87C
    /* C440 8000B840 30EE0080 */   andi      $t6, $a3, 0x80
    /* C444 8000B844 A06F0000 */  sb         $t7, 0x0($v1)
    /* C448 8000B848 91780000 */  lbu        $t8, 0x0($t3)
    /* C44C 8000B84C 012A082A */  slt        $at, $t1, $t2
    /* C450 8000B850 01403025 */  or         $a2, $t2, $zero
    /* C454 8000B854 0311C824 */  and        $t9, $t8, $s1
    /* C458 8000B858 01F97025 */  or         $t6, $t7, $t9
    /* C45C 8000B85C A06E0000 */  sb         $t6, 0x0($v1)
    /* C460 8000B860 91780001 */  lbu        $t8, 0x1($t3)
    /* C464 8000B864 1020FFDB */  beqz       $at, .L8000B7D4
    /* C468 8000B868 A0780001 */   sb        $t8, 0x1($v1)
    /* C46C 8000B86C 000A7840 */  sll        $t7, $t2, 1
    /* C470 8000B870 008F1821 */  addu       $v1, $a0, $t7
    /* C474 8000B874 90670000 */  lbu        $a3, 0x0($v1)
  .L8000B878:
    /* C478 8000B878 30EE0080 */  andi       $t6, $a3, 0x80
  .L8000B87C:
    /* C47C 8000B87C A06E0000 */  sb         $t6, 0x0($v1)
    /* C480 8000B880 01C2C025 */  or         $t8, $t6, $v0
    /* C484 8000B884 A0780000 */  sb         $t8, 0x0($v1)
    /* C488 8000B888 A0680001 */  sb         $t0, 0x1($v1)
    /* C48C 8000B88C 8FB00008 */  lw         $s0, 0x8($sp)
    /* C490 8000B890 8FB1000C */  lw         $s1, 0xC($sp)
    /* C494 8000B894 03E00008 */  jr         $ra
    /* C498 8000B898 27BD0010 */   addiu     $sp, $sp, 0x10
endlabel heapSiftDown

/* nothing but a return */
glabel heapEmptyB89C
    /* C49C 8000B89C AFA40000 */  sw         $a0, 0x0($sp)
    /* C4A0 8000B8A0 03E00008 */  jr         $ra
    /* C4A4 8000B8A4 00000000 */   nop
endlabel heapEmptyB89C
    /* C4A8 8000B8A8 00000000 */  nop
    /* C4AC 8000B8AC 00000000 */  nop
