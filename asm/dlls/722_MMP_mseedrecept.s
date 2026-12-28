# DLL 722 (id 0x8201): MMP_mseedrecept (objects: MMP_mseedrecept)
# text 0xE90, rodata 0x30, data 0x0, bss 0x10
.include "dll.inc"

dll_header 11, 1, 0
dll_ctor   MMP_mseedrecept_ctor
dll_dtor   MMP_mseedrecept_dtor
dll_export MMP_mseedrecept_setup  # 0
dll_export MMP_mseedrecept_control  # 1
dll_export MMP_mseedrecept_update  # 2
dll_export MMP_mseedrecept_print  # 3
dll_export MMP_mseedrecept_free  # 4
dll_export MMP_mseedrecept_getModelFlags  # 5
dll_export MMP_mseedrecept_getStateSize  # 6
dll_export MMP_mseedrecept_kyteCommand  # 7
dll_export MMP_mseedrecept_emptyExport8  # 8
dll_export MMP_mseedrecept_kyteQuery  # 9
dll_export MMP_mseedrecept_getKyteTargetType  # 10
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import gDLL_amsfx, 0x14
got_import bitTableSet, 0x18
got_import gDLL_newday, 0x1C
got_import bitTableGet, 0x20
got_import gDLL_hud, 0x24
got_import gDLL_animseq, 0x28
got_import objGetSidekick, 0x2C
got_import mathRnd, 0x30
got_import gDLL_partfx, 0x34
got_import D_8008C958, 0x38
got_import mathSinF, 0x3C
got_import vec3fDistanceSquaredXZ, 0x40
got_import objSetNextTint, 0x44
got_import objDrawModel, 0x48
got_import objFreeObjectType, 0x4C
got_import gDLL_walkgroups, 0x50
dll_gp_relocs
    .word MMP_mseedrecept_setup
    .word MMP_mseedrecept_control
    .word MMP_mseedrecept_print
    .word MMP_mseedrecept_free
    .word MMP_mseedrecept_kyteCommand
    .word MMP_mseedrecept_finish
dll_data_relocs
dll_got_end

dll_text

glabel MMP_mseedrecept_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel MMP_mseedrecept_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel MMP_mseedrecept_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x2C($sp)
/* 0034 */ sw     $a2, 0x30($sp)
/* 0038 */ lw     $t6, GOT_text($gp)
/* 003C */ lw     $v0, 0xB8($a0)
/* 0040 */ addiu  $a1, $zero, 0x30
/* 0044 */ addiu  $t6, $t6, %lo(MMP_mseedrecept_seqCallback)
/* 0048 */ sw     $t6, 0xBC($a0)
/* 004C */ lw     $t7, 0x2C($sp)
/* 0050 */ lbu    $t8, 0x1F($t7)
/* 0054 */ sll    $t9, $t8, 8
/* 0058 */ sh     $t9, 0x0($a0)
/* 005C */ sb     $zero, 0x0($v0)
/* 0060 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0064 */ sw     $v0, 0x24($sp)
/* 0068 */ jalr   $t9
/* 006C */ nop
/* 0070 */ lw     $t0, 0x2C($sp)
/* 0074 */ lui    $at, 0x4
/* 0078 */ ori    $at, $at, 0x1A59
/* 007C */ lw     $v1, 0x14($t0)
/* 0080 */ lw     $gp, 0x18($sp)
/* 0084 */ lw     $v0, 0x24($sp)
/* 0088 */ beq    $v1, $at, .LD8
/* 008C */ addiu  $t3, $zero, 0x867
/* 0090 */ lui    $at, 0x4
/* 0094 */ ori    $at, $at, 0x1A5B
/* 0098 */ beq    $v1, $at, .LC8
/* 009C */ addiu  $t1, $zero, 0x866
/* 00A0 */ lui    $at, 0x4
/* 00A4 */ ori    $at, $at, 0x1A5C
/* 00A8 */ beq    $v1, $at, .LE8
/* 00AC */ addiu  $t5, $zero, 0x868
/* 00B0 */ lui    $at, 0x4
/* 00B4 */ ori    $at, $at, 0x1A5D
/* 00B8 */ beq    $v1, $at, .LF8
/* 00BC */ addiu  $t7, $zero, 0x869
/* 00C0 */ b      .L108
/* 00C4 */ sb     $zero, 0x1($v0)
.LC8:
/* 00C8 */ addiu  $t2, $zero, 0x856
/* 00CC */ sh     $t1, 0x8($v0)
/* 00D0 */ b      .L104
/* 00D4 */ sh     $t2, 0xA($v0)
.LD8:
/* 00D8 */ addiu  $t4, $zero, 0x858
/* 00DC */ sh     $t3, 0x8($v0)
/* 00E0 */ b      .L104
/* 00E4 */ sh     $t4, 0xA($v0)
.LE8:
/* 00E8 */ addiu  $t6, $zero, 0x85A
/* 00EC */ sh     $t5, 0x8($v0)
/* 00F0 */ b      .L104
/* 00F4 */ sh     $t6, 0xA($v0)
.LF8:
/* 00F8 */ addiu  $t8, $zero, 0x864
/* 00FC */ sh     $t7, 0x8($v0)
/* 0100 */ sh     $t8, 0xA($v0)
.L104:
/* 0104 */ sb     $zero, 0x1($v0)
.L108:
/* 0108 */ lw     $ra, 0x1C($sp)
/* 010C */ addiu  $sp, $sp, 0x28
/* 0110 */ jr     $ra
/* 0114 */ nop

# export 1
glabel MMP_mseedrecept_control
/* 0118 */ lui    $gp, 0x0
/* 011C */ ori    $gp, $gp, 0x0
/* 0120 */ nop
/* 0124 */ addiu  $sp, $sp, -0x78
/* 0128 */ sw     $s3, 0x34($sp)
/* 012C */ or     $s3, $a0, $zero
/* 0130 */ sw     $ra, 0x3C($sp)
/* 0134 */ sw     $gp, 0x38($sp)
/* 0138 */ sw     $s2, 0x30($sp)
/* 013C */ sw     $s1, 0x2C($sp)
/* 0140 */ sw     $s0, 0x28($sp)
/* 0144 */ lw     $s1, 0xB8($s3)
/* 0148 */ lw     $s2, 0x4C($s3)
/* 014C */ addiu  $t8, $zero, 0x2
/* 0150 */ lbu    $t6, 0x1($s1)
/* 0154 */ andi   $t7, $t6, 0x1
/* 0158 */ beqz   $t7, .L1C8
/* 015C */ nop
/* 0160 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 0164 */ sb     $t8, 0x0($s1)
/* 0168 */ sw     $zero, 0x18($sp)
/* 016C */ lw     $t9, 0x0($t9)
/* 0170 */ sw     $zero, 0x14($sp)
/* 0174 */ sw     $zero, 0x10($sp)
/* 0178 */ lw     $t0, 0x0($t9)
/* 017C */ or     $a0, $s3, $zero
/* 0180 */ addiu  $a1, $zero, 0x798
/* 0184 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0188 */ addiu  $a2, $zero, 0x7F
/* 018C */ or     $a3, $zero, $zero
/* 0190 */ jalr   $t9
/* 0194 */ nop
/* 0198 */ lw     $gp, 0x38($sp)
/* 019C */ lh     $a0, 0x8($s1)
/* 01A0 */ addiu  $a1, $zero, 0x1
/* 01A4 */ lw     $t9, GOT_bitTableSet($gp)
/* 01A8 */ jalr   $t9
/* 01AC */ nop
/* 01B0 */ lbu    $t1, 0x1($s1)
/* 01B4 */ lw     $gp, 0x38($sp)
/* 01B8 */ addiu  $t3, $zero, 0xFF
/* 01BC */ andi   $t2, $t1, 0xFFFE
/* 01C0 */ sb     $t2, 0x1($s1)
/* 01C4 */ sb     $t3, 0x36($s3)
.L1C8:
/* 01C8 */ lw     $t4, GOT_gDLL_newday($gp)
/* 01CC */ addiu  $a0, $sp, 0x50
/* 01D0 */ lw     $t4, 0x0($t4)
/* 01D4 */ lw     $t5, 0x0($t4)
/* 01D8 */ lw     $t9, 0x24($t5)  # gDLL_newday[8]
/* 01DC */ jalr   $t9
/* 01E0 */ nop
/* 01E4 */ bnez   $v0, .L1FC
/* 01E8 */ lw     $gp, 0x38($sp)
/* 01EC */ lbu    $t6, 0x0($s1)
/* 01F0 */ addiu  $at, $zero, 0x3
/* 01F4 */ bnel   $t6, $at, .L210
/* 01F8 */ lbu    $t0, 0x1($s1)
.L1FC:
/* 01FC */ lbu    $t7, 0x1($s1)
/* 0200 */ ori    $t8, $t7, 0x2
/* 0204 */ b      .L218
/* 0208 */ sb     $t8, 0x1($s1)
/* 020C */ lbu    $t0, 0x1($s1)
.L210:
/* 0210 */ andi   $t1, $t0, 0xFFFD
/* 0214 */ sb     $t1, 0x1($s1)
.L218:
/* 0218 */ lbu    $v0, 0x0($s1)
/* 021C */ addiu  $t2, $zero, 0x1
/* 0220 */ lui    $at, 0x4120
/* 0224 */ beql   $v0, $zero, .L254
/* 0228 */ sb     $t2, 0x0($s1)
/* 022C */ addiu  $at, $zero, 0x1
/* 0230 */ beq    $v0, $at, .L2CC
/* 0234 */ addiu  $at, $zero, 0x2
/* 0238 */ beq    $v0, $at, .L36C
/* 023C */ addiu  $at, $zero, 0x3
/* 0240 */ beq    $v0, $at, .L700
/* 0244 */ nop
/* 0248 */ b      .L980
/* 024C */ lw     $ra, 0x3C($sp)
/* 0250 */ sb     $t2, 0x0($s1)
.L254:
/* 0254 */ lwc1   $f4, 0xC($s2)
/* 0258 */ mtc1   $at, $f6
/* 025C */ nop
/* 0260 */ sub.s  $f8, $f4, $f6
/* 0264 */ swc1   $f8, 0x10($s3)
/* 0268 */ lw     $t9, GOT_bitTableGet($gp)
/* 026C */ lh     $a0, 0x8($s1)
/* 0270 */ jalr   $t9
/* 0274 */ nop
/* 0278 */ beqz   $v0, .L298
/* 027C */ lw     $gp, 0x38($sp)
/* 0280 */ addiu  $t3, $zero, 0x2
/* 0284 */ sb     $t3, 0x0($s1)
/* 0288 */ lwc1   $f10, 0xC($s2)
/* 028C */ addiu  $t4, $zero, 0xFF
/* 0290 */ sb     $t4, 0x36($s3)
/* 0294 */ swc1   $f10, 0x10($s3)
.L298:
/* 0298 */ lw     $t9, GOT_bitTableGet($gp)
/* 029C */ lh     $a0, 0xA($s1)
/* 02A0 */ jalr   $t9
/* 02A4 */ nop
/* 02A8 */ beqz   $v0, .L97C
/* 02AC */ lw     $gp, 0x38($sp)
/* 02B0 */ lw     $t9, GOT_text($gp)
/* 02B4 */ or     $a0, $s3, $zero
/* 02B8 */ addiu  $t9, $t9, %lo(MMP_mseedrecept_finish)
/* 02BC */ jalr   $t9
/* 02C0 */ nop
/* 02C4 */ b      .L97C
/* 02C8 */ lw     $gp, 0x38($sp)
.L2CC:
/* 02CC */ lbu    $t5, 0xAF($s3)
/* 02D0 */ andi   $t9, $t5, 0x1
/* 02D4 */ beql   $t9, $zero, .L980
/* 02D8 */ lw     $ra, 0x3C($sp)
/* 02DC */ lw     $t6, GOT_gDLL_hud($gp)
/* 02E0 */ addiu  $a0, $zero, 0x86A
/* 02E4 */ lw     $t6, 0x0($t6)
/* 02E8 */ lw     $t7, 0x0($t6)
/* 02EC */ lw     $t9, 0x20($t7)  # gDLL_hud[7]
/* 02F0 */ jalr   $t9
/* 02F4 */ nop
/* 02F8 */ beqz   $v0, .L97C
/* 02FC */ lw     $gp, 0x38($sp)
/* 0300 */ lw     $t9, GOT_bitTableGet($gp)
/* 0304 */ addiu  $a0, $zero, 0x86A
/* 0308 */ jalr   $t9
/* 030C */ nop
/* 0310 */ lw     $gp, 0x38($sp)
/* 0314 */ beqz   $v0, .L97C
/* 0318 */ or     $s0, $v0, $zero
/* 031C */ lwc1   $f16, 0xC($s2)
/* 0320 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 0324 */ sb     $zero, 0x36($s3)
/* 0328 */ swc1   $f16, 0x10($s3)
/* 032C */ lw     $t8, 0x0($t8)
/* 0330 */ or     $a0, $zero, $zero
/* 0334 */ or     $a1, $s3, $zero
/* 0338 */ lw     $t0, 0x0($t8)
/* 033C */ addiu  $a2, $zero, -0x1
/* 0340 */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 0344 */ jalr   $t9
/* 0348 */ nop
/* 034C */ lw     $gp, 0x38($sp)
/* 0350 */ addiu  $a0, $zero, 0x86A
/* 0354 */ addiu  $a1, $s0, -0x1
/* 0358 */ lw     $t9, GOT_bitTableSet($gp)
/* 035C */ jalr   $t9
/* 0360 */ nop
/* 0364 */ b      .L97C
/* 0368 */ lw     $gp, 0x38($sp)
.L36C:
/* 036C */ lw     $t9, GOT_objGetSidekick($gp)
/* 0370 */ jalr   $t9
/* 0374 */ nop
/* 0378 */ lbu    $v1, 0x1($s1)
/* 037C */ lw     $gp, 0x38($sp)
/* 0380 */ or     $s0, $v0, $zero
/* 0384 */ andi   $t1, $v1, 0x2
/* 0388 */ beqz   $t1, .L688
/* 038C */ andi   $t2, $v1, 0x4
/* 0390 */ beqz   $t2, .L3FC
/* 0394 */ nop
/* 0398 */ lw     $t9, GOT_mathRnd($gp)
/* 039C */ addiu  $a0, $zero, -0x1
/* 03A0 */ addiu  $a1, $zero, 0x1
/* 03A4 */ jalr   $t9
/* 03A8 */ nop
/* 03AC */ mtc1   $v0, $f18
/* 03B0 */ lwc1   $f6, 0xC($s2)
/* 03B4 */ lw     $gp, 0x38($sp)
/* 03B8 */ cvt.s.w $f4, $f18
/* 03BC */ addiu  $t3, $zero, -0x1
/* 03C0 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 03C4 */ or     $a0, $s3, $zero
/* 03C8 */ addiu  $a1, $zero, 0x70F
/* 03CC */ or     $a2, $zero, $zero
/* 03D0 */ add.s  $f8, $f4, $f6
/* 03D4 */ addiu  $a3, $zero, 0x2
/* 03D8 */ swc1   $f8, 0x10($s3)
/* 03DC */ lw     $t4, 0x0($t4)
/* 03E0 */ sw     $zero, 0x14($sp)
/* 03E4 */ sw     $t3, 0x10($sp)
/* 03E8 */ lw     $t5, 0x0($t4)
/* 03EC */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 03F0 */ jalr   $t9
/* 03F4 */ nop
/* 03F8 */ lw     $gp, 0x38($sp)
.L3FC:
/* 03FC */ lw     $at, GOT_D_8008C958($gp)
/* 0400 */ lwc1   $f10, 0x10($s1)
/* 0404 */ mtc1   $zero, $f4
/* 0408 */ lwc1   $f16, 0x0($at)
/* 040C */ sub.s  $f18, $f10, $f16
/* 0410 */ swc1   $f18, 0x10($s1)
/* 0414 */ lwc1   $f6, 0x10($s1)
/* 0418 */ c.le.s $f6, $f4
/* 041C */ nop
/* 0420 */ bc1f   .L4E0
/* 0424 */ nop
/* 0428 */ lw     $t9, GOT_mathRnd($gp)
/* 042C */ or     $a0, $zero, $zero
/* 0430 */ addiu  $a1, $zero, 0x1
/* 0434 */ jalr   $t9
/* 0438 */ nop
/* 043C */ beqz   $v0, .L4B0
/* 0440 */ lw     $gp, 0x38($sp)
/* 0444 */ lui    $at, 0x4234
/* 0448 */ mtc1   $at, $f8
/* 044C */ addiu  $a0, $zero, 0xA71
/* 0450 */ addiu  $a1, $zero, 0xA72
/* 0454 */ swc1   $f8, 0x10($s1)
/* 0458 */ lw     $t9, GOT_mathRnd($gp)
/* 045C */ jalr   $t9
/* 0460 */ nop
/* 0464 */ lw     $gp, 0x38($sp)
/* 0468 */ sw     $zero, 0x10($sp)
/* 046C */ sw     $zero, 0x14($sp)
/* 0470 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0474 */ sw     $zero, 0x18($sp)
/* 0478 */ or     $a0, $s3, $zero
/* 047C */ lw     $t6, 0x0($t6)
/* 0480 */ andi   $a1, $v0, 0xFFFF
/* 0484 */ addiu  $a2, $zero, 0x7F
/* 0488 */ lw     $t7, 0x0($t6)
/* 048C */ or     $a3, $zero, $zero
/* 0490 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0494 */ jalr   $t9
/* 0498 */ nop
/* 049C */ lbu    $t8, 0x1($s1)
/* 04A0 */ lw     $gp, 0x38($sp)
/* 04A4 */ ori    $t0, $t8, 0x4
/* 04A8 */ b      .L4E0
/* 04AC */ sb     $t0, 0x1($s1)
.L4B0:
/* 04B0 */ lw     $t9, GOT_mathRnd($gp)
/* 04B4 */ addiu  $a0, $zero, 0x32
/* 04B8 */ addiu  $a1, $zero, 0xC8
/* 04BC */ jalr   $t9
/* 04C0 */ nop
/* 04C4 */ mtc1   $v0, $f10
/* 04C8 */ lbu    $t1, 0x1($s1)
/* 04CC */ lw     $gp, 0x38($sp)
/* 04D0 */ cvt.s.w $f16, $f10
/* 04D4 */ andi   $t2, $t1, 0xFFFB
/* 04D8 */ sb     $t2, 0x1($s1)
/* 04DC */ swc1   $f16, 0x10($s1)
.L4E0:
/* 04E0 */ lw     $t9, GOT_mathRnd($gp)
/* 04E4 */ addiu  $a0, $zero, -0x7
/* 04E8 */ addiu  $a1, $zero, 0x7
/* 04EC */ jalr   $t9
/* 04F0 */ nop
/* 04F4 */ mtc1   $v0, $f18
/* 04F8 */ lw     $gp, 0x38($sp)
/* 04FC */ lwc1   $f6, 0x8($s2)
/* 0500 */ cvt.s.w $f4, $f18
/* 0504 */ lw     $t9, GOT_mathRnd($gp)
/* 0508 */ or     $a0, $zero, $zero
/* 050C */ addiu  $a1, $zero, 0xA
/* 0510 */ add.s  $f8, $f4, $f6
/* 0514 */ jalr   $t9
/* 0518 */ swc1   $f8, 0x60($sp)
/* 051C */ mtc1   $v0, $f10
/* 0520 */ lw     $gp, 0x38($sp)
/* 0524 */ lwc1   $f18, 0xC($s2)
/* 0528 */ cvt.s.w $f16, $f10
/* 052C */ lw     $t9, GOT_mathRnd($gp)
/* 0530 */ addiu  $a0, $zero, -0x7
/* 0534 */ addiu  $a1, $zero, 0x7
/* 0538 */ add.s  $f4, $f16, $f18
/* 053C */ jalr   $t9
/* 0540 */ swc1   $f4, 0x64($sp)
/* 0544 */ mtc1   $v0, $f6
/* 0548 */ lwc1   $f10, 0x10($s2)
/* 054C */ lw     $gp, 0x38($sp)
/* 0550 */ cvt.s.w $f8, $f6
/* 0554 */ lw     $t9, GOT_mathSinF($gp)
/* 0558 */ add.s  $f16, $f8, $f10
/* 055C */ swc1   $f16, 0x68($sp)
/* 0560 */ jalr   $t9
/* 0564 */ lh     $a0, 0xC($s1)
/* 0568 */ lui    $at, 0x3F80
/* 056C */ mtc1   $at, $f18
/* 0570 */ lui    $at, 0x41C0
/* 0574 */ mtc1   $at, $f6
/* 0578 */ add.s  $f4, $f0, $f18
/* 057C */ addiu  $t4, $zero, 0x1
/* 0580 */ lui    $at, 0x4F00
/* 0584 */ lw     $gp, 0x38($sp)
/* 0588 */ mul.s  $f8, $f4, $f6
/* 058C */ or     $a0, $s3, $zero
/* 0590 */ addiu  $t5, $zero, -0x1
/* 0594 */ cfc1   $t3, $31
/* 0598 */ ctc1   $t4, $31
/* 059C */ nop
/* 05A0 */ cvt.w.s $f10, $f8
/* 05A4 */ cfc1   $t4, $31
/* 05A8 */ nop
/* 05AC */ andi   $t4, $t4, 0x78
/* 05B0 */ beql   $t4, $zero, .L600
/* 05B4 */ mfc1   $t4, $f10
/* 05B8 */ mtc1   $at, $f10
/* 05BC */ addiu  $t4, $zero, 0x1
/* 05C0 */ sub.s  $f10, $f8, $f10
/* 05C4 */ ctc1   $t4, $31
/* 05C8 */ nop
/* 05CC */ cvt.w.s $f10, $f10
/* 05D0 */ cfc1   $t4, $31
/* 05D4 */ nop
/* 05D8 */ andi   $t4, $t4, 0x78
/* 05DC */ bnez   $t4, .L5F4
/* 05E0 */ nop
/* 05E4 */ mfc1   $t4, $f10
/* 05E8 */ lui    $at, 0x8000
/* 05EC */ b      .L60C
/* 05F0 */ or     $t4, $t4, $at
.L5F4:
/* 05F4 */ b      .L60C
/* 05F8 */ addiu  $t4, $zero, -0x1
/* 05FC */ mfc1   $t4, $f10
.L600:
/* 0600 */ nop
/* 0604 */ bltz   $t4, .L5F4
/* 0608 */ nop
.L60C:
/* 060C */ lw     $t6, GOT_gDLL_partfx($gp)
/* 0610 */ lw     $at, GOT_bss($gp)
/* 0614 */ sw     $t5, 0x10($sp)
/* 0618 */ lw     $t6, 0x0($t6)
/* 061C */ sw     $zero, 0x14($sp)
/* 0620 */ sb     $t4, %lo(bss_0)($at)
/* 0624 */ lw     $t7, 0x0($t6)
/* 0628 */ ctc1   $t3, $31
/* 062C */ lui    $a3, 0x20
/* 0630 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 0634 */ ori    $a3, $a3, 0x1
/* 0638 */ addiu  $a1, $zero, 0x70D
/* 063C */ jalr   $t9
/* 0640 */ addiu  $a2, $sp, 0x54
/* 0644 */ lw     $gp, 0x38($sp)
/* 0648 */ addiu  $t8, $zero, -0x1
/* 064C */ sw     $t8, 0x10($sp)
/* 0650 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 0654 */ lw     $t0, GOT_bss($gp)
/* 0658 */ or     $a0, $s3, $zero
/* 065C */ lw     $t1, 0x0($t1)
/* 0660 */ addiu  $t0, $t0, %lo(bss_0)
/* 0664 */ sw     $t0, 0x14($sp)
/* 0668 */ lw     $t2, 0x0($t1)
/* 066C */ addiu  $a1, $zero, 0x70E
/* 0670 */ or     $a2, $zero, $zero
/* 0674 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0678 */ addiu  $a3, $zero, 0x2
/* 067C */ jalr   $t9
/* 0680 */ nop
/* 0684 */ lw     $gp, 0x38($sp)
.L688:
/* 0688 */ beql   $s0, $zero, .L980
/* 068C */ lw     $ra, 0x3C($sp)
/* 0690 */ lbu    $t3, 0xAF($s3)
/* 0694 */ andi   $t4, $t3, 0x4
/* 0698 */ beql   $t4, $zero, .L980
/* 069C */ lw     $ra, 0x3C($sp)
/* 06A0 */ lw     $t5, 0x68($s0)
/* 06A4 */ or     $a0, $s0, $zero
/* 06A8 */ addiu  $a1, $zero, 0x4
/* 06AC */ lw     $t6, 0x0($t5)
/* 06B0 */ lw     $t9, 0x3C($t6)
/* 06B4 */ jalr   $t9
/* 06B8 */ nop
/* 06BC */ lw     $gp, 0x38($sp)
/* 06C0 */ addiu  $a0, $zero, 0x4
/* 06C4 */ lw     $t7, GOT_gDLL_hud($gp)
/* 06C8 */ lw     $t7, 0x0($t7)
/* 06CC */ lw     $t8, 0x0($t7)
/* 06D0 */ lw     $t9, 0x20($t8)  # gDLL_hud[7]
/* 06D4 */ jalr   $t9
/* 06D8 */ nop
/* 06DC */ beqz   $v0, .L97C
/* 06E0 */ lw     $gp, 0x38($sp)
/* 06E4 */ lw     $t9, GOT_bitTableSet($gp)
/* 06E8 */ addiu  $a0, $zero, 0x46E
/* 06EC */ lhu    $a1, 0x1A($s2)
/* 06F0 */ jalr   $t9
/* 06F4 */ nop
/* 06F8 */ b      .L97C
/* 06FC */ lw     $gp, 0x38($sp)
.L700:
/* 0700 */ lw     $t9, GOT_objGetSidekick($gp)
/* 0704 */ jalr   $t9
/* 0708 */ nop
/* 070C */ lwc1   $f16, 0xC($s2)
/* 0710 */ lw     $gp, 0x38($sp)
/* 0714 */ addiu  $a0, $v0, 0x18
/* 0718 */ swc1   $f16, 0x10($s3)
/* 071C */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 0720 */ addiu  $a1, $s3, 0x18
/* 0724 */ jalr   $t9
/* 0728 */ nop
/* 072C */ lw     $gp, 0x38($sp)
/* 0730 */ lw     $at, GOT_ro($gp)
/* 0734 */ lwc1   $f18, %lo(ro_20)($at)
/* 0738 */ c.le.s $f0, $f18
/* 073C */ nop
/* 0740 */ bc1f   .L87C
/* 0744 */ nop
/* 0748 */ lh     $v1, 0xC($s1)
/* 074C */ addiu  $s0, $zero, -0x1
/* 0750 */ sra    $t0, $v1, 13
/* 0754 */ bltz   $t0, .L82C
/* 0758 */ nop
.L75C:
/* 075C */ lw     $t9, GOT_mathRnd($gp)
/* 0760 */ addiu  $a0, $zero, -0x7
/* 0764 */ addiu  $a1, $zero, 0x7
/* 0768 */ jalr   $t9
/* 076C */ nop
/* 0770 */ mtc1   $v0, $f4
/* 0774 */ lw     $gp, 0x38($sp)
/* 0778 */ lwc1   $f8, 0x8($s2)
/* 077C */ cvt.s.w $f6, $f4
/* 0780 */ lw     $t9, GOT_mathRnd($gp)
/* 0784 */ or     $a0, $zero, $zero
/* 0788 */ addiu  $a1, $zero, 0xA
/* 078C */ add.s  $f10, $f6, $f8
/* 0790 */ jalr   $t9
/* 0794 */ swc1   $f10, 0x60($sp)
/* 0798 */ mtc1   $v0, $f16
/* 079C */ lw     $gp, 0x38($sp)
/* 07A0 */ lwc1   $f4, 0xC($s2)
/* 07A4 */ cvt.s.w $f18, $f16
/* 07A8 */ lw     $t9, GOT_mathRnd($gp)
/* 07AC */ addiu  $a0, $zero, -0x7
/* 07B0 */ addiu  $a1, $zero, 0x7
/* 07B4 */ add.s  $f6, $f18, $f4
/* 07B8 */ jalr   $t9
/* 07BC */ swc1   $f6, 0x64($sp)
/* 07C0 */ mtc1   $v0, $f8
/* 07C4 */ lw     $gp, 0x38($sp)
/* 07C8 */ lwc1   $f16, 0x10($s2)
/* 07CC */ cvt.s.w $f10, $f8
/* 07D0 */ lw     $t2, GOT_gDLL_partfx($gp)
/* 07D4 */ addiu  $t1, $zero, -0x1
/* 07D8 */ sw     $t1, 0x10($sp)
/* 07DC */ lw     $t2, 0x0($t2)
/* 07E0 */ sw     $zero, 0x14($sp)
/* 07E4 */ add.s  $f18, $f10, $f16
/* 07E8 */ lui    $a3, 0x20
/* 07EC */ ori    $a3, $a3, 0x1
/* 07F0 */ or     $a0, $s3, $zero
/* 07F4 */ swc1   $f18, 0x68($sp)
/* 07F8 */ lw     $t3, 0x0($t2)
/* 07FC */ addiu  $a1, $zero, 0x70D
/* 0800 */ addiu  $a2, $sp, 0x54
/* 0804 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 0808 */ jalr   $t9
/* 080C */ nop
/* 0810 */ lh     $v1, 0xC($s1)
/* 0814 */ addiu  $s0, $s0, 0x1
/* 0818 */ lw     $gp, 0x38($sp)
/* 081C */ sra    $t4, $v1, 13
/* 0820 */ slt    $at, $s0, $t4
/* 0824 */ bnez   $at, .L75C
/* 0828 */ nop
.L82C:
/* 082C */ lw     $t8, GOT_gDLL_partfx($gp)
/* 0830 */ lw     $t7, GOT_bss($gp)
/* 0834 */ lw     $at, GOT_bss($gp)
/* 0838 */ lw     $t8, 0x0($t8)
/* 083C */ sra    $t5, $v1, 7
/* 0840 */ addiu  $t6, $zero, -0x1
/* 0844 */ addiu  $t7, $t7, %lo(bss_0)
/* 0848 */ sw     $t7, 0x14($sp)
/* 084C */ sw     $t6, 0x10($sp)
/* 0850 */ sb     $t5, %lo(bss_0)($at)
/* 0854 */ lw     $t0, 0x0($t8)
/* 0858 */ or     $a0, $s3, $zero
/* 085C */ addiu  $a1, $zero, 0x70E
/* 0860 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 0864 */ or     $a2, $zero, $zero
/* 0868 */ addiu  $a3, $zero, 0x2
/* 086C */ jalr   $t9
/* 0870 */ nop
/* 0874 */ b      .L97C
/* 0878 */ lw     $gp, 0x38($sp)
.L87C:
/* 087C */ lw     $t9, GOT_mathRnd($gp)
/* 0880 */ addiu  $a0, $zero, -0x7
/* 0884 */ addiu  $a1, $zero, 0x7
/* 0888 */ jalr   $t9
/* 088C */ nop
/* 0890 */ mtc1   $v0, $f4
/* 0894 */ lw     $gp, 0x38($sp)
/* 0898 */ lwc1   $f8, 0x8($s2)
/* 089C */ cvt.s.w $f6, $f4
/* 08A0 */ lw     $t9, GOT_mathRnd($gp)
/* 08A4 */ or     $a0, $zero, $zero
/* 08A8 */ addiu  $a1, $zero, 0xA
/* 08AC */ add.s  $f10, $f6, $f8
/* 08B0 */ jalr   $t9
/* 08B4 */ swc1   $f10, 0x60($sp)
/* 08B8 */ mtc1   $v0, $f16
/* 08BC */ lw     $gp, 0x38($sp)
/* 08C0 */ lwc1   $f4, 0xC($s2)
/* 08C4 */ cvt.s.w $f18, $f16
/* 08C8 */ lw     $t9, GOT_mathRnd($gp)
/* 08CC */ addiu  $a0, $zero, -0x7
/* 08D0 */ addiu  $a1, $zero, 0x7
/* 08D4 */ add.s  $f6, $f18, $f4
/* 08D8 */ jalr   $t9
/* 08DC */ swc1   $f6, 0x64($sp)
/* 08E0 */ mtc1   $v0, $f8
/* 08E4 */ lw     $gp, 0x38($sp)
/* 08E8 */ lwc1   $f16, 0x10($s2)
/* 08EC */ cvt.s.w $f10, $f8
/* 08F0 */ lw     $t3, GOT_gDLL_partfx($gp)
/* 08F4 */ lw     $at, GOT_bss($gp)
/* 08F8 */ addiu  $t1, $zero, 0x50
/* 08FC */ lw     $t3, 0x0($t3)
/* 0900 */ addiu  $t2, $zero, -0x1
/* 0904 */ add.s  $f18, $f10, $f16
/* 0908 */ sw     $t2, 0x10($sp)
/* 090C */ sw     $zero, 0x14($sp)
/* 0910 */ sb     $t1, %lo(bss_0)($at)
/* 0914 */ swc1   $f18, 0x68($sp)
/* 0918 */ lw     $t4, 0x0($t3)
/* 091C */ lui    $a3, 0x20
/* 0920 */ ori    $a3, $a3, 0x1
/* 0924 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 0928 */ or     $a0, $s3, $zero
/* 092C */ addiu  $a1, $zero, 0x70D
/* 0930 */ jalr   $t9
/* 0934 */ addiu  $a2, $sp, 0x54
/* 0938 */ lw     $gp, 0x38($sp)
/* 093C */ addiu  $t5, $zero, -0x1
/* 0940 */ sw     $t5, 0x10($sp)
/* 0944 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 0948 */ lw     $t6, GOT_bss($gp)
/* 094C */ or     $a0, $s3, $zero
/* 0950 */ lw     $t7, 0x0($t7)
/* 0954 */ addiu  $t6, $t6, %lo(bss_0)
/* 0958 */ sw     $t6, 0x14($sp)
/* 095C */ lw     $t8, 0x0($t7)
/* 0960 */ addiu  $a1, $zero, 0x70E
/* 0964 */ or     $a2, $zero, $zero
/* 0968 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 096C */ addiu  $a3, $zero, 0x2
/* 0970 */ jalr   $t9
/* 0974 */ nop
/* 0978 */ lw     $gp, 0x38($sp)
.L97C:
/* 097C */ lw     $ra, 0x3C($sp)
.L980:
/* 0980 */ lw     $s0, 0x28($sp)
/* 0984 */ lw     $s1, 0x2C($sp)
/* 0988 */ lw     $s2, 0x30($sp)
/* 098C */ lw     $s3, 0x34($sp)
/* 0990 */ jr     $ra
/* 0994 */ addiu  $sp, $sp, 0x78

# export 2
glabel MMP_mseedrecept_update
/* 0998 */ sw     $a0, 0x0($sp)
/* 099C */ jr     $ra
/* 09A0 */ nop

# export 3
glabel MMP_mseedrecept_print
/* 09A4 */ lui    $gp, 0x0
/* 09A8 */ ori    $gp, $gp, 0x0
/* 09AC */ nop
/* 09B0 */ addiu  $sp, $sp, -0x30
/* 09B4 */ sw     $ra, 0x24($sp)
/* 09B8 */ sw     $gp, 0x20($sp)
/* 09BC */ sw     $a0, 0x30($sp)
/* 09C0 */ sw     $a1, 0x34($sp)
/* 09C4 */ sw     $a2, 0x38($sp)
/* 09C8 */ sw     $a3, 0x3C($sp)
/* 09CC */ lb     $t7, 0x47($sp)
/* 09D0 */ lw     $t6, 0x30($sp)
/* 09D4 */ beqz   $t7, .LB78
/* 09D8 */ lw     $v0, 0xB8($t6)
/* 09DC */ lbu    $v1, 0x0($v0)
/* 09E0 */ addiu  $at, $zero, 0x2
/* 09E4 */ bnel   $v1, $at, .LAE8
/* 09E8 */ addiu  $at, $zero, 0x3
/* 09EC */ lbu    $t8, 0x1($v0)
/* 09F0 */ andi   $t9, $t8, 0x2
/* 09F4 */ beqz   $t9, .LB48
/* 09F8 */ nop
/* 09FC */ lh     $t0, 0xC($v0)
/* 0A00 */ addiu  $t1, $t0, 0x1000
/* 0A04 */ sh     $t1, 0xC($v0)
/* 0A08 */ lw     $t9, GOT_mathSinF($gp)
/* 0A0C */ lh     $a0, 0xC($v0)
/* 0A10 */ jalr   $t9
/* 0A14 */ nop
/* 0A18 */ lui    $at, 0x3F80
/* 0A1C */ mtc1   $at, $f4
/* 0A20 */ lui    $at, 0x427C
/* 0A24 */ mtc1   $at, $f8
/* 0A28 */ add.s  $f6, $f0, $f4
/* 0A2C */ addiu  $a0, $zero, 0x1
/* 0A30 */ lw     $gp, 0x20($sp)
/* 0A34 */ lui    $at, 0x4F00
/* 0A38 */ mul.s  $f10, $f6, $f8
/* 0A3C */ addiu  $a1, $zero, 0xFF
/* 0A40 */ addiu  $a2, $zero, 0xFF
/* 0A44 */ cfc1   $t2, $31
/* 0A48 */ ctc1   $a0, $31
/* 0A4C */ nop
/* 0A50 */ cvt.w.s $f16, $f10
/* 0A54 */ cfc1   $a0, $31
/* 0A58 */ nop
/* 0A5C */ andi   $a0, $a0, 0x78
/* 0A60 */ beql   $a0, $zero, .LAB0
/* 0A64 */ mfc1   $a0, $f16
/* 0A68 */ mtc1   $at, $f16
/* 0A6C */ addiu  $a0, $zero, 0x1
/* 0A70 */ sub.s  $f16, $f10, $f16
/* 0A74 */ ctc1   $a0, $31
/* 0A78 */ nop
/* 0A7C */ cvt.w.s $f16, $f16
/* 0A80 */ cfc1   $a0, $31
/* 0A84 */ nop
/* 0A88 */ andi   $a0, $a0, 0x78
/* 0A8C */ bnez   $a0, .LAA4
/* 0A90 */ nop
/* 0A94 */ mfc1   $a0, $f16
/* 0A98 */ lui    $at, 0x8000
/* 0A9C */ b      .LABC
/* 0AA0 */ or     $a0, $a0, $at
.LAA4:
/* 0AA4 */ b      .LABC
/* 0AA8 */ addiu  $a0, $zero, -0x1
/* 0AAC */ mfc1   $a0, $f16
.LAB0:
/* 0AB0 */ nop
/* 0AB4 */ bltz   $a0, .LAA4
/* 0AB8 */ nop
.LABC:
/* 0ABC */ or     $t3, $a0, $zero
/* 0AC0 */ lw     $t9, GOT_objSetNextTint($gp)
/* 0AC4 */ addiu  $a0, $t3, 0x7F
/* 0AC8 */ andi   $t4, $a0, 0xFF
/* 0ACC */ sll    $t5, $t4, 16
/* 0AD0 */ ctc1   $t2, $31
/* 0AD4 */ jalr   $t9
/* 0AD8 */ sra    $a0, $t5, 16
/* 0ADC */ b      .LB48
/* 0AE0 */ lw     $gp, 0x20($sp)
/* 0AE4 */ addiu  $at, $zero, 0x3
.LAE8:
/* 0AE8 */ bne    $v1, $at, .LB30
/* 0AEC */ nop
/* 0AF0 */ lh     $v1, 0xC($v0)
/* 0AF4 */ slti   $at, $v1, 0x7D00
/* 0AF8 */ beqz   $at, .LB04
/* 0AFC */ addiu  $t7, $v1, 0xFF
/* 0B00 */ sh     $t7, 0xC($v0)
.LB04:
/* 0B04 */ lbu    $a0, 0x2B($sp)
/* 0B08 */ addiu  $a1, $zero, 0xFF
/* 0B0C */ addiu  $a2, $zero, 0xFF
/* 0B10 */ sra    $t8, $a0, 7
/* 0B14 */ sll    $t9, $t8, 16
/* 0B18 */ sra    $a0, $t9, 16
/* 0B1C */ lw     $t9, GOT_objSetNextTint($gp)
/* 0B20 */ jalr   $t9
/* 0B24 */ nop
/* 0B28 */ b      .LB48
/* 0B2C */ lw     $gp, 0x20($sp)
.LB30:
/* 0B30 */ lw     $t9, GOT_objSetNextTint($gp)
/* 0B34 */ addiu  $a0, $zero, 0xFF
/* 0B38 */ addiu  $a1, $zero, 0xFF
/* 0B3C */ jalr   $t9
/* 0B40 */ addiu  $a2, $zero, 0xFF
/* 0B44 */ lw     $gp, 0x20($sp)
.LB48:
/* 0B48 */ lw     $t9, GOT_objDrawModel($gp)
/* 0B4C */ lui    $at, 0x3F80
/* 0B50 */ mtc1   $at, $f18
/* 0B54 */ lw     $t1, 0x40($sp)
/* 0B58 */ lw     $a0, 0x30($sp)
/* 0B5C */ lw     $a1, 0x34($sp)
/* 0B60 */ lw     $a2, 0x38($sp)
/* 0B64 */ lw     $a3, 0x3C($sp)
/* 0B68 */ sw     $t1, 0x10($sp)
/* 0B6C */ jalr   $t9
/* 0B70 */ swc1   $f18, 0x14($sp)
/* 0B74 */ lw     $gp, 0x20($sp)
.LB78:
/* 0B78 */ lw     $ra, 0x24($sp)
/* 0B7C */ addiu  $sp, $sp, 0x30
/* 0B80 */ jr     $ra
/* 0B84 */ nop

# export 4
glabel MMP_mseedrecept_free
/* 0B88 */ lui    $gp, 0x0
/* 0B8C */ ori    $gp, $gp, 0x0
/* 0B90 */ nop
/* 0B94 */ addiu  $sp, $sp, -0x20
/* 0B98 */ sw     $ra, 0x1C($sp)
/* 0B9C */ sw     $gp, 0x18($sp)
/* 0BA0 */ sw     $a1, 0x24($sp)
/* 0BA4 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0BA8 */ addiu  $a1, $zero, 0x30
/* 0BAC */ jalr   $t9
/* 0BB0 */ nop
/* 0BB4 */ lw     $gp, 0x18($sp)
/* 0BB8 */ lw     $ra, 0x1C($sp)
/* 0BBC */ addiu  $sp, $sp, 0x20
/* 0BC0 */ jr     $ra
/* 0BC4 */ nop

# export 5
glabel MMP_mseedrecept_getModelFlags
/* 0BC8 */ sw     $a0, 0x0($sp)
/* 0BCC */ addiu  $v0, $zero, 0x1
/* 0BD0 */ jr     $ra
/* 0BD4 */ nop

# export 6
glabel MMP_mseedrecept_getStateSize
/* 0BD8 */ sw     $a0, 0x0($sp)
/* 0BDC */ sw     $a1, 0x4($sp)
/* 0BE0 */ addiu  $v0, $zero, 0x14
/* 0BE4 */ jr     $ra
/* 0BE8 */ nop

# 0: Kyte starts to flame, 1: opens if a seed was planted
# export 7
glabel MMP_mseedrecept_kyteCommand
/* 0BEC */ lui    $gp, 0x0
/* 0BF0 */ ori    $gp, $gp, 0x0
/* 0BF4 */ nop
/* 0BF8 */ addiu  $sp, $sp, -0x38
/* 0BFC */ sw     $ra, 0x2C($sp)
/* 0C00 */ sw     $gp, 0x28($sp)
/* 0C04 */ sw     $a0, 0x38($sp)
/* 0C08 */ lw     $t6, 0x38($sp)
/* 0C0C */ addiu  $t0, $zero, 0x1
/* 0C10 */ addiu  $at, $zero, 0x1
/* 0C14 */ lw     $v1, 0xB8($t6)
/* 0C18 */ bnez   $a1, .LC44
/* 0C1C */ sw     $zero, 0x30($sp)
/* 0C20 */ lbu    $t7, 0x1($v1)
/* 0C24 */ andi   $t8, $t7, 0x2
/* 0C28 */ beqz   $t8, .LC3C
/* 0C2C */ nop
/* 0C30 */ addiu  $t9, $zero, 0x3
/* 0C34 */ sb     $t9, 0x0($v1)
/* 0C38 */ sh     $zero, 0xC($v1)
.LC3C:
/* 0C3C */ b      .LCEC
/* 0C40 */ sw     $t0, 0x30($sp)
.LC44:
/* 0C44 */ bnel   $a1, $at, .LCF0
/* 0C48 */ lw     $v0, 0x30($sp)
/* 0C4C */ lbu    $t1, 0x0($v1)
/* 0C50 */ addiu  $at, $zero, 0x3
/* 0C54 */ addiu  $t2, $zero, 0x1
/* 0C58 */ bne    $t1, $at, .LCB4
/* 0C5C */ nop
/* 0C60 */ lw     $t9, GOT_bitTableGet($gp)
/* 0C64 */ sw     $t2, 0x30($sp)
/* 0C68 */ lh     $a0, 0x8($v1)
/* 0C6C */ jalr   $t9
/* 0C70 */ sw     $v1, 0x34($sp)
/* 0C74 */ lw     $gp, 0x28($sp)
/* 0C78 */ beqz   $v0, .LCEC
/* 0C7C */ lw     $v1, 0x34($sp)
/* 0C80 */ lw     $t9, GOT_bitTableGet($gp)
/* 0C84 */ lh     $a0, 0xA($v1)
/* 0C88 */ jalr   $t9
/* 0C8C */ nop
/* 0C90 */ bnez   $v0, .LCEC
/* 0C94 */ lw     $gp, 0x28($sp)
/* 0C98 */ lw     $t9, GOT_text($gp)
/* 0C9C */ lw     $a0, 0x38($sp)
/* 0CA0 */ addiu  $t9, $t9, %lo(MMP_mseedrecept_finish)
/* 0CA4 */ jalr   $t9
/* 0CA8 */ nop
/* 0CAC */ b      .LCEC
/* 0CB0 */ lw     $gp, 0x28($sp)
.LCB4:
/* 0CB4 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0CB8 */ sw     $zero, 0x10($sp)
/* 0CBC */ sw     $zero, 0x14($sp)
/* 0CC0 */ lw     $t3, 0x0($t3)
/* 0CC4 */ sw     $zero, 0x18($sp)
/* 0CC8 */ lw     $a0, 0x38($sp)
/* 0CCC */ lw     $t4, 0x0($t3)
/* 0CD0 */ addiu  $a1, $zero, 0x912
/* 0CD4 */ addiu  $a2, $zero, 0x7F
/* 0CD8 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0CDC */ or     $a3, $zero, $zero
/* 0CE0 */ jalr   $t9
/* 0CE4 */ nop
/* 0CE8 */ lw     $gp, 0x28($sp)
.LCEC:
/* 0CEC */ lw     $v0, 0x30($sp)
.LCF0:
/* 0CF0 */ lw     $ra, 0x2C($sp)
/* 0CF4 */ addiu  $sp, $sp, 0x38
/* 0CF8 */ jr     $ra
/* 0CFC */ nop

# returns 0
# export 8
glabel MMP_mseedrecept_emptyExport8
/* 0D00 */ sw     $a0, 0x0($sp)
/* 0D04 */ sw     $a1, 0x4($sp)
/* 0D08 */ sw     $a2, 0x8($sp)
/* 0D0C */ or     $v0, $zero, $zero
/* 0D10 */ jr     $ra
/* 0D14 */ nop

# always 0
# export 9
glabel MMP_mseedrecept_kyteQuery
/* 0D18 */ sw     $a0, 0x0($sp)
/* 0D1C */ sw     $a1, 0x4($sp)
/* 0D20 */ sw     $a2, 0x8($sp)
/* 0D24 */ or     $v0, $zero, $zero
/* 0D28 */ jr     $ra
/* 0D2C */ nop

# 2: target for flaming
# export 10
glabel MMP_mseedrecept_getKyteTargetType
/* 0D30 */ sw     $a0, 0x0($sp)
/* 0D34 */ addiu  $v0, $zero, 0x2
/* 0D38 */ jr     $ra
/* 0D3C */ nop

# sound 0x798, sets its done bit and that of the spot, state 4
glabel MMP_mseedrecept_finish
/* 0D40 */ lui    $gp, 0x0
/* 0D44 */ ori    $gp, $gp, 0x0
/* 0D48 */ nop
/* 0D4C */ addiu  $sp, $sp, -0x40
/* 0D50 */ sw     $s0, 0x28($sp)
/* 0D54 */ or     $s0, $a0, $zero
/* 0D58 */ sw     $ra, 0x34($sp)
/* 0D5C */ sw     $gp, 0x30($sp)
/* 0D60 */ sw     $s1, 0x2C($sp)
/* 0D64 */ lw     $t6, 0x4C($s0)
/* 0D68 */ lw     $s1, 0xB8($s0)
/* 0D6C */ lw     $t9, GOT_bitTableGet($gp)
/* 0D70 */ sw     $t6, 0x38($sp)
/* 0D74 */ lh     $a0, 0x8($s1)
/* 0D78 */ jalr   $t9
/* 0D7C */ nop
/* 0D80 */ beqz   $v0, .LE48
/* 0D84 */ lw     $gp, 0x30($sp)
/* 0D88 */ lbu    $t7, 0xAF($s0)
/* 0D8C */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 0D90 */ or     $a0, $s0, $zero
/* 0D94 */ ori    $t8, $t7, 0x8
/* 0D98 */ sb     $t8, 0xAF($s0)
/* 0D9C */ lw     $t9, 0x0($t9)
/* 0DA0 */ sw     $zero, 0x18($sp)
/* 0DA4 */ sw     $zero, 0x14($sp)
/* 0DA8 */ sw     $zero, 0x10($sp)
/* 0DAC */ lw     $t0, 0x0($t9)
/* 0DB0 */ addiu  $a1, $zero, 0x798
/* 0DB4 */ addiu  $a2, $zero, 0x7F
/* 0DB8 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0DBC */ or     $a3, $zero, $zero
/* 0DC0 */ jalr   $t9
/* 0DC4 */ nop
/* 0DC8 */ lw     $gp, 0x30($sp)
/* 0DCC */ lh     $a0, 0xA($s1)
/* 0DD0 */ addiu  $a1, $zero, 0x1
/* 0DD4 */ lw     $t9, GOT_bitTableSet($gp)
/* 0DD8 */ jalr   $t9
/* 0DDC */ nop
/* 0DE0 */ lw     $gp, 0x30($sp)
/* 0DE4 */ lw     $v0, 0x38($sp)
/* 0DE8 */ addiu  $t1, $zero, 0x4
/* 0DEC */ sb     $t1, 0x0($s1)
/* 0DF0 */ lwc1   $f4, 0xC($v0)
/* 0DF4 */ lw     $t2, GOT_gDLL_walkgroups($gp)
/* 0DF8 */ or     $a0, $s0, $zero
/* 0DFC */ swc1   $f4, 0x10($s0)
/* 0E00 */ lw     $t2, 0x0($t2)
/* 0E04 */ lhu    $a1, 0x1A($v0)
/* 0E08 */ lw     $t3, 0x0($t2)
/* 0E0C */ lw     $t9, 0x38($t3)  # gDLL_walkgroups[13]
/* 0E10 */ jalr   $t9
/* 0E14 */ nop
/* 0E18 */ lw     $gp, 0x30($sp)
/* 0E1C */ sw     $v0, 0x4($s1)
/* 0E20 */ lh     $t4, 0x32($v0)
/* 0E24 */ addiu  $at, $zero, -0x1
/* 0E28 */ beql   $t4, $at, .LE4C
/* 0E2C */ lw     $ra, 0x34($sp)
/* 0E30 */ lw     $t9, GOT_bitTableSet($gp)
/* 0E34 */ lh     $a0, 0x32($v0)
/* 0E38 */ addiu  $a1, $zero, 0x1
/* 0E3C */ jalr   $t9
/* 0E40 */ nop
/* 0E44 */ lw     $gp, 0x30($sp)
.LE48:
/* 0E48 */ lw     $ra, 0x34($sp)
.LE4C:
/* 0E4C */ lw     $s0, 0x28($sp)
/* 0E50 */ lw     $s1, 0x2C($sp)
/* 0E54 */ jr     $ra
/* 0E58 */ addiu  $sp, $sp, 0x40

# sequence callback: only sets flag 1
glabel MMP_mseedrecept_seqCallback
/* 0E5C */ sw     $a1, 0x4($sp)
/* 0E60 */ sw     $a2, 0x8($sp)
/* 0E64 */ sw     $a3, 0xC($sp)
/* 0E68 */ lw     $v1, 0xB8($a0)
/* 0E6C */ or     $v0, $zero, $zero
/* 0E70 */ lbu    $t6, 0x1($v1)
/* 0E74 */ ori    $t7, $t6, 0x1
/* 0E78 */ sb     $t7, 0x1($v1)
/* 0E7C */ jr     $ra
/* 0E80 */ nop
/* 0E84 */ nop
/* 0E88 */ nop
/* 0E8C */ nop

dll_rodata
ro_0:
    .asciz "Error romdef ident no known!\n"
    .balign 4
ro_20:
    .word 0x451C4000  # 2500f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x10
