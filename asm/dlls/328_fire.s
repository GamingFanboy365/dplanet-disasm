# DLL 328 (id 0x8077): fire (objects: fire)
# text 0x920, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   fire_ctor
dll_dtor   fire_dtor
dll_export fire_setup  # 0
dll_export fire_control  # 1
dll_export fire_update  # 2
dll_export fire_print  # 3
dll_export fire_free  # 4
dll_export fire_getModelFlags  # 5
dll_export fire_getStateSize  # 6
dll_header_end

dll_got
got_import objAllocMessages, 0x10
got_import bitTableGet, 0x14
got_import dllLoad, 0x18
got_import dllFree, 0x1C
got_import gDLL_modgfx, 0x20
got_import objSendMessage, 0x24
got_import objDrawModel, 0x28
got_import gDLL_amsfx, 0x2C
got_import objPopMessage, 0x30
got_import gDLL_animseq, 0x34
got_import bitTableSet, 0x38
got_import gDLL_partfx, 0x3C
dll_gp_relocs
    .word fire_setup
    .word fire_control
    .word fire_print
    .word fire_free
    .word fire_handleMessages
    .word fire_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel fire_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel fire_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel fire_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $s0, 0x1C($sp)
/* 002C */ sw     $a2, 0x38($sp)
/* 0030 */ or     $a2, $a1, $zero
/* 0034 */ or     $s0, $a0, $zero
/* 0038 */ sw     $ra, 0x24($sp)
/* 003C */ sw     $gp, 0x20($sp)
/* 0040 */ sw     $a1, 0x34($sp)
/* 0044 */ lw     $t6, 0xB8($s0)
/* 0048 */ lw     $t7, GOT_text($gp)
/* 004C */ or     $a0, $s0, $zero
/* 0050 */ sw     $t6, 0x28($sp)
/* 0054 */ addiu  $t7, $t7, %lo(fire_seqCallback)
/* 0058 */ sw     $t7, 0xBC($s0)
/* 005C */ lw     $t9, GOT_objAllocMessages($gp)
/* 0060 */ sw     $a2, 0x34($sp)
/* 0064 */ addiu  $a1, $zero, 0x2
/* 0068 */ jalr   $t9
/* 006C */ nop
/* 0070 */ lw     $a2, 0x34($sp)
/* 0074 */ lw     $gp, 0x20($sp)
/* 0078 */ addiu  $t4, $zero, 0x1
/* 007C */ lh     $v1, 0x1A($a2)
/* 0080 */ blez   $v1, .LE4
/* 0084 */ nop
/* 0088 */ mtc1   $v1, $f4
/* 008C */ lw     $at, GOT_ro($gp)
/* 0090 */ lw     $v0, 0x50($s0)
/* 0094 */ cvt.s.w $f6, $f4
/* 0098 */ lwc1   $f8, %lo(ro_0)($at)
/* 009C */ lwc1   $f10, 0x4($v0)
/* 00A0 */ lui    $at, 0x4F80
/* 00A4 */ div.s  $f0, $f6, $f8
/* 00A8 */ mul.s  $f16, $f10, $f0
/* 00AC */ swc1   $f16, 0x8($s0)
/* 00B0 */ lbu    $t8, 0x90($v0)
/* 00B4 */ mtc1   $t8, $f18
/* 00B8 */ bgez   $t8, .LCC
/* 00BC */ cvt.s.w $f4, $f18
/* 00C0 */ mtc1   $at, $f6
/* 00C4 */ nop
/* 00C8 */ add.s  $f4, $f4, $f6
.LCC:
/* 00CC */ mul.s  $f8, $f4, $f0
/* 00D0 */ lw     $t1, 0x54($s0)
/* 00D4 */ trunc.w.s $f10, $f8
/* 00D8 */ mfc1   $t0, $f10
/* 00DC */ b      .LF0
/* 00E0 */ sh     $t0, 0x52($t1)
.LE4:
/* 00E4 */ lw     $at, GOT_ro($gp)
/* 00E8 */ lwc1   $f16, %lo(ro_4)($at)
/* 00EC */ swc1   $f16, 0x8($s0)
.LF0:
/* 00F0 */ lb     $t2, 0x18($a2)
/* 00F4 */ lw     $v0, 0x28($sp)
/* 00F8 */ sw     $zero, 0xDC($s0)
/* 00FC */ sll    $t3, $t2, 8
/* 0100 */ sh     $t3, 0x0($s0)
/* 0104 */ sw     $t4, 0xE0($s0)
/* 0108 */ lh     $t5, 0x1E($a2)
/* 010C */ sh     $t5, 0x0($v0)
/* 0110 */ lw     $t9, GOT_bitTableGet($gp)
/* 0114 */ lh     $a0, 0x0($v0)
/* 0118 */ jalr   $t9
/* 011C */ nop
/* 0120 */ lw     $t6, 0x28($sp)
/* 0124 */ lw     $gp, 0x20($sp)
/* 0128 */ addiu  $a0, $zero, 0x1011
/* 012C */ sh     $v0, 0x2($t6)
/* 0130 */ lw     $t9, GOT_dllLoad($gp)
/* 0134 */ addiu  $a1, $zero, 0x1
/* 0138 */ jalr   $t9
/* 013C */ nop
/* 0140 */ addiu  $t7, $zero, -0x1
/* 0144 */ sw     $v0, 0x2C($sp)
/* 0148 */ sw     $t7, 0x10($sp)
/* 014C */ sw     $zero, 0x14($sp)
/* 0150 */ lw     $t8, 0x0($v0)
/* 0154 */ lui    $a3, 0x1
/* 0158 */ lw     $gp, 0x20($sp)
/* 015C */ lw     $t9, 0x4($t8)
/* 0160 */ ori    $a3, $a3, 0x4
/* 0164 */ or     $a0, $s0, $zero
/* 0168 */ or     $a1, $zero, $zero
/* 016C */ jalr   $t9
/* 0170 */ or     $a2, $zero, $zero
/* 0174 */ lw     $gp, 0x20($sp)
/* 0178 */ lw     $a0, 0x2C($sp)
/* 017C */ lw     $t9, GOT_dllFree($gp)
/* 0180 */ jalr   $t9
/* 0184 */ nop
/* 0188 */ lw     $gp, 0x20($sp)
/* 018C */ lw     $ra, 0x24($sp)
/* 0190 */ lw     $s0, 0x1C($sp)
/* 0194 */ addiu  $sp, $sp, 0x30
/* 0198 */ jr     $ra
/* 019C */ nop

# export 1
glabel fire_control
/* 01A0 */ lui    $gp, 0x0
/* 01A4 */ ori    $gp, $gp, 0x0
/* 01A8 */ nop
/* 01AC */ addiu  $sp, $sp, -0x28
/* 01B0 */ sw     $ra, 0x1C($sp)
/* 01B4 */ sw     $gp, 0x18($sp)
/* 01B8 */ lw     $t9, GOT_text($gp)
/* 01BC */ lw     $t6, 0x4C($a0)
/* 01C0 */ sw     $a0, 0x28($sp)
/* 01C4 */ addiu  $t9, $t9, %lo(fire_handleMessages)
/* 01C8 */ jalr   $t9
/* 01CC */ sw     $t6, 0x24($sp)
/* 01D0 */ lw     $t7, 0x24($sp)
/* 01D4 */ lw     $gp, 0x18($sp)
/* 01D8 */ lw     $a0, 0x28($sp)
/* 01DC */ lb     $v0, 0x19($t7)
/* 01E0 */ addiu  $at, $zero, 0x1
/* 01E4 */ beql   $v0, $zero, .L200
/* 01E8 */ lw     $t8, 0xDC($a0)
/* 01EC */ beql   $v0, $at, .L22C
/* 01F0 */ lbu    $t1, 0xAF($a0)
/* 01F4 */ b      .L26C
/* 01F8 */ lw     $ra, 0x1C($sp)
/* 01FC */ lw     $t8, 0xDC($a0)
.L200:
/* 0200 */ beql   $t8, $zero, .L26C
/* 0204 */ lw     $ra, 0x1C($sp)
/* 0208 */ lw     $t9, GOT_gDLL_modgfx($gp)
/* 020C */ lw     $t9, 0x0($t9)
/* 0210 */ lw     $t0, 0x0($t9)
/* 0214 */ lw     $t9, 0x2C($t0)  # gDLL_modgfx[10]
/* 0218 */ jalr   $t9
/* 021C */ nop
/* 0220 */ b      .L268
/* 0224 */ lw     $gp, 0x18($sp)
/* 0228 */ lbu    $t1, 0xAF($a0)
.L22C:
/* 022C */ lw     $t3, 0xDC($a0)
/* 0230 */ lui    $a1, 0x5
/* 0234 */ ori    $t2, $t1, 0x8
/* 0238 */ bnez   $t3, .L268
/* 023C */ sb     $t2, 0xAF($a0)
/* 0240 */ lw     $t9, GOT_objSendMessage($gp)
/* 0244 */ ori    $a1, $a1, 0x1
/* 0248 */ or     $a2, $a0, $zero
/* 024C */ or     $a3, $zero, $zero
/* 0250 */ jalr   $t9
/* 0254 */ sw     $a0, 0x28($sp)
/* 0258 */ lw     $a0, 0x28($sp)
/* 025C */ lw     $gp, 0x18($sp)
/* 0260 */ addiu  $t4, $zero, 0x1
/* 0264 */ sw     $t4, 0xDC($a0)
.L268:
/* 0268 */ lw     $ra, 0x1C($sp)
.L26C:
/* 026C */ addiu  $sp, $sp, 0x28
/* 0270 */ jr     $ra
/* 0274 */ nop

# export 2
glabel fire_update
/* 0278 */ sw     $a0, 0x0($sp)
/* 027C */ jr     $ra
/* 0280 */ nop

# export 3
glabel fire_print
/* 0284 */ lui    $gp, 0x0
/* 0288 */ ori    $gp, $gp, 0x0
/* 028C */ nop
/* 0290 */ addiu  $sp, $sp, -0x28
/* 0294 */ sw     $ra, 0x24($sp)
/* 0298 */ sw     $gp, 0x20($sp)
/* 029C */ lb     $t6, 0x3F($sp)
/* 02A0 */ lw     $t7, 0x38($sp)
/* 02A4 */ lui    $at, 0x3F80
/* 02A8 */ beql   $t6, $zero, .L2CC
/* 02AC */ lw     $ra, 0x24($sp)
/* 02B0 */ lw     $t9, GOT_objDrawModel($gp)
/* 02B4 */ mtc1   $at, $f18
/* 02B8 */ sw     $t7, 0x10($sp)
/* 02BC */ jalr   $t9
/* 02C0 */ swc1   $f18, 0x14($sp)
/* 02C4 */ lw     $gp, 0x20($sp)
/* 02C8 */ lw     $ra, 0x24($sp)
.L2CC:
/* 02CC */ addiu  $sp, $sp, 0x28
/* 02D0 */ jr     $ra
/* 02D4 */ nop

# export 4
glabel fire_free
/* 02D8 */ lui    $gp, 0x0
/* 02DC */ ori    $gp, $gp, 0x0
/* 02E0 */ nop
/* 02E4 */ addiu  $sp, $sp, -0x30
/* 02E8 */ sw     $ra, 0x2C($sp)
/* 02EC */ sw     $gp, 0x28($sp)
/* 02F0 */ sw     $s3, 0x24($sp)
/* 02F4 */ sw     $s2, 0x20($sp)
/* 02F8 */ sw     $s1, 0x1C($sp)
/* 02FC */ sw     $s0, 0x18($sp)
/* 0300 */ sw     $a0, 0x30($sp)
/* 0304 */ sw     $a1, 0x34($sp)
/* 0308 */ lw     $t6, 0x30($sp)
/* 030C */ or     $s0, $zero, $zero
/* 0310 */ addiu  $s3, $zero, 0x10
/* 0314 */ lw     $s2, GOT_gDLL_amsfx($gp)
/* 0318 */ lw     $s1, 0xB8($t6)
.L31C:
/* 031C */ lw     $a0, 0x8($s1)
/* 0320 */ beql   $a0, $zero, .L344
/* 0324 */ addiu  $s0, $s0, 0x4
/* 0328 */ lw     $t7, 0x0($s2)
/* 032C */ lw     $t8, 0x0($t7)
/* 0330 */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 0334 */ jalr   $t9
/* 0338 */ nop
/* 033C */ lw     $gp, 0x28($sp)
/* 0340 */ addiu  $s0, $s0, 0x4
.L344:
/* 0344 */ bne    $s0, $s3, .L31C
/* 0348 */ addiu  $s1, $s1, 0x4
/* 034C */ lw     $t0, GOT_gDLL_modgfx($gp)
/* 0350 */ lw     $a0, 0x30($sp)
/* 0354 */ lw     $t0, 0x0($t0)
/* 0358 */ lw     $t1, 0x0($t0)
/* 035C */ lw     $t9, 0x18($t1)  # gDLL_modgfx[5]
/* 0360 */ jalr   $t9
/* 0364 */ nop
/* 0368 */ lw     $gp, 0x28($sp)
/* 036C */ lw     $ra, 0x2C($sp)
/* 0370 */ lw     $s0, 0x18($sp)
/* 0374 */ lw     $s1, 0x1C($sp)
/* 0378 */ lw     $s2, 0x20($sp)
/* 037C */ lw     $s3, 0x24($sp)
/* 0380 */ jr     $ra
/* 0384 */ addiu  $sp, $sp, 0x30

# export 5
glabel fire_getModelFlags
/* 0388 */ sw     $a0, 0x0($sp)
/* 038C */ addiu  $v0, $zero, 0x1
/* 0390 */ jr     $ra
/* 0394 */ nop

# export 6
glabel fire_getStateSize
/* 0398 */ sw     $a0, 0x0($sp)
/* 039C */ sw     $a1, 0x4($sp)
/* 03A0 */ addiu  $v0, $zero, 0x18
/* 03A4 */ jr     $ra
/* 03A8 */ nop

# 0x50001 lights it, 0x50002 adds sparks and sound, 0x50003 puts it out, 0x60001/2 change the hit area
glabel fire_handleMessages
/* 03AC */ lui    $gp, 0x0
/* 03B0 */ ori    $gp, $gp, 0x0
/* 03B4 */ nop
/* 03B8 */ addiu  $sp, $sp, -0x90
/* 03BC */ sw     $s1, 0x30($sp)
/* 03C0 */ or     $s1, $a0, $zero
/* 03C4 */ sw     $ra, 0x4C($sp)
/* 03C8 */ sw     $gp, 0x48($sp)
/* 03CC */ sw     $s6, 0x44($sp)
/* 03D0 */ sw     $s5, 0x40($sp)
/* 03D4 */ sw     $s4, 0x3C($sp)
/* 03D8 */ sw     $s3, 0x38($sp)
/* 03DC */ sw     $s2, 0x34($sp)
/* 03E0 */ sw     $s0, 0x2C($sp)
/* 03E4 */ sdc1   $f20, 0x20($sp)
/* 03E8 */ lw     $t9, GOT_objPopMessage($gp)
/* 03EC */ sw     $zero, 0x7C($sp)
/* 03F0 */ lw     $s2, 0xB8($s1)
/* 03F4 */ lw     $s5, 0x4C($s1)
/* 03F8 */ or     $a0, $s1, $zero
/* 03FC */ addiu  $a1, $sp, 0x80
/* 0400 */ addiu  $a2, $sp, 0x78
/* 0404 */ jalr   $t9
/* 0408 */ addiu  $a3, $sp, 0x7C
/* 040C */ beqz   $v0, .L76C
/* 0410 */ lw     $gp, 0x48($sp)
/* 0414 */ mtc1   $zero, $f20
/* 0418 */ lw     $s6, GOT_gDLL_modgfx($gp)
/* 041C */ addiu  $s4, $zero, 0x1
/* 0420 */ lw     $s3, GOT_gDLL_amsfx($gp)
.L424:
/* 0424 */ lw     $v0, 0x80($sp)
/* 0428 */ lui    $at, 0x5
/* 042C */ ori    $at, $at, 0x1
/* 0430 */ beq    $v0, $at, .L508
/* 0434 */ lui    $at, 0x5
/* 0438 */ ori    $at, $at, 0x2
/* 043C */ beq    $v0, $at, .L618
/* 0440 */ lui    $at, 0x5
/* 0444 */ ori    $at, $at, 0x3
/* 0448 */ beq    $v0, $at, .L67C
/* 044C */ lui    $at, 0x6
/* 0450 */ ori    $at, $at, 0x1
/* 0454 */ beq    $v0, $at, .L748
/* 0458 */ lui    $at, 0x6
/* 045C */ ori    $at, $at, 0x2
/* 0460 */ beq    $v0, $at, .L738
/* 0464 */ lui    $at, 0x8
/* 0468 */ ori    $at, $at, 0x6
/* 046C */ bne    $v0, $at, .L74C
/* 0470 */ nop
/* 0474 */ lb     $t6, 0x19($s5)
/* 0478 */ bnez   $t6, .L74C
/* 047C */ nop
/* 0480 */ lw     $t7, 0xDC($s1)
/* 0484 */ lw     $t8, 0x7C($sp)
/* 0488 */ addiu  $at, $zero, 0x2C
/* 048C */ bnez   $t7, .L74C
/* 0490 */ nop
/* 0494 */ bne    $t8, $at, .L74C
/* 0498 */ nop
/* 049C */ lwc1   $f4, 0x8($s5)
/* 04A0 */ lw     $t9, GOT_gDLL_animseq($gp)
/* 04A4 */ or     $a0, $zero, $zero
/* 04A8 */ swc1   $f4, 0xC($s1)
/* 04AC */ lwc1   $f6, 0xC($s5)
/* 04B0 */ or     $a1, $s1, $zero
/* 04B4 */ addiu  $a2, $zero, -0x1
/* 04B8 */ swc1   $f6, 0x10($s1)
/* 04BC */ lwc1   $f8, 0x10($s5)
/* 04C0 */ swc1   $f8, 0x14($s1)
/* 04C4 */ lw     $t9, 0x0($t9)
/* 04C8 */ lw     $t0, 0x0($t9)
/* 04CC */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 04D0 */ jalr   $t9
/* 04D4 */ nop
/* 04D8 */ lw     $gp, 0x48($sp)
/* 04DC */ sw     $s4, 0xDC($s1)
/* 04E0 */ lh     $a0, 0x0($s2)
/* 04E4 */ lw     $t9, GOT_bitTableSet($gp)
/* 04E8 */ addiu  $a1, $zero, 0x1
/* 04EC */ jalr   $t9
/* 04F0 */ nop
/* 04F4 */ lbu    $t1, 0xAF($s1)
/* 04F8 */ lw     $gp, 0x48($sp)
/* 04FC */ ori    $t2, $t1, 0x8
/* 0500 */ b      .L74C
/* 0504 */ sb     $t2, 0xAF($s1)
.L508:
/* 0508 */ lb     $t3, 0x6($s2)
/* 050C */ bnez   $t3, .L74C
/* 0510 */ nop
/* 0514 */ lw     $a0, 0x8($s2)
/* 0518 */ addiu  $s0, $s2, 0x8
/* 051C */ beql   $a0, $zero, .L540
/* 0520 */ lw     $t6, 0x0($s3)
/* 0524 */ lw     $t4, 0x0($s3)
/* 0528 */ lw     $t5, 0x0($t4)
/* 052C */ lw     $t9, 0x1C($t5)  # gDLL_amsfx[6]
/* 0530 */ jalr   $t9
/* 0534 */ nop
/* 0538 */ lw     $gp, 0x48($sp)
/* 053C */ lw     $t6, 0x0($s3)
.L540:
/* 0540 */ sw     $zero, 0x10($sp)
/* 0544 */ sw     $zero, 0x14($sp)
/* 0548 */ sw     $zero, 0x18($sp)
/* 054C */ lw     $t7, 0x0($t6)
/* 0550 */ or     $a0, $s1, $zero
/* 0554 */ addiu  $a1, $zero, 0x10F
/* 0558 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 055C */ addiu  $a2, $zero, 0x7F
/* 0560 */ or     $a3, $s0, $zero
/* 0564 */ jalr   $t9
/* 0568 */ nop
/* 056C */ lw     $t8, 0x0($s6)
/* 0570 */ lw     $gp, 0x48($sp)
/* 0574 */ or     $a0, $s1, $zero
/* 0578 */ lw     $t0, 0x0($t8)
/* 057C */ lw     $t9, 0x2C($t0)  # gDLL_modgfx[10]
/* 0580 */ jalr   $t9
/* 0584 */ nop
/* 0588 */ lw     $gp, 0x48($sp)
/* 058C */ addiu  $a0, $zero, 0x1011
/* 0590 */ addiu  $a1, $zero, 0x1
/* 0594 */ lw     $t9, GOT_dllLoad($gp)
/* 0598 */ jalr   $t9
/* 059C */ nop
/* 05A0 */ lui    $at, 0x3F80
/* 05A4 */ mtc1   $at, $f10
/* 05A8 */ addiu  $t1, $zero, -0x1
/* 05AC */ swc1   $f20, 0x6C($sp)
/* 05B0 */ swc1   $f20, 0x70($sp)
/* 05B4 */ swc1   $f20, 0x74($sp)
/* 05B8 */ sh     $zero, 0x60($sp)
/* 05BC */ sh     $zero, 0x62($sp)
/* 05C0 */ sh     $zero, 0x64($sp)
/* 05C4 */ sw     $t1, 0x10($sp)
/* 05C8 */ sw     $zero, 0x14($sp)
/* 05CC */ swc1   $f10, 0x68($sp)
/* 05D0 */ lw     $t2, 0x0($v0)
/* 05D4 */ lui    $a3, 0x1
/* 05D8 */ lw     $gp, 0x48($sp)
/* 05DC */ lw     $t9, 0x4($t2)
/* 05E0 */ or     $s0, $v0, $zero
/* 05E4 */ ori    $a3, $a3, 0x4
/* 05E8 */ or     $a0, $s1, $zero
/* 05EC */ or     $a1, $zero, $zero
/* 05F0 */ jalr   $t9
/* 05F4 */ addiu  $a2, $sp, 0x60
/* 05F8 */ lw     $gp, 0x48($sp)
/* 05FC */ or     $a0, $s0, $zero
/* 0600 */ lw     $t9, GOT_dllFree($gp)
/* 0604 */ jalr   $t9
/* 0608 */ nop
/* 060C */ lw     $gp, 0x48($sp)
/* 0610 */ b      .L74C
/* 0614 */ sb     $s4, 0x6($s2)
.L618:
/* 0618 */ lw     $a0, 0xC($s2)
/* 061C */ addiu  $s0, $s2, 0xC
/* 0620 */ beql   $a0, $zero, .L644
/* 0624 */ lw     $t5, 0x0($s3)
/* 0628 */ lw     $t3, 0x0($s3)
/* 062C */ lw     $t4, 0x0($t3)
/* 0630 */ lw     $t9, 0x1C($t4)  # gDLL_amsfx[6]
/* 0634 */ jalr   $t9
/* 0638 */ nop
/* 063C */ lw     $gp, 0x48($sp)
/* 0640 */ lw     $t5, 0x0($s3)
.L644:
/* 0644 */ sw     $zero, 0x10($sp)
/* 0648 */ sw     $zero, 0x14($sp)
/* 064C */ sw     $zero, 0x18($sp)
/* 0650 */ lw     $t6, 0x0($t5)
/* 0654 */ or     $a0, $s1, $zero
/* 0658 */ addiu  $a1, $zero, 0x110
/* 065C */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 0660 */ addiu  $a2, $zero, 0x7F
/* 0664 */ or     $a3, $s0, $zero
/* 0668 */ jalr   $t9
/* 066C */ nop
/* 0670 */ lw     $gp, 0x48($sp)
/* 0674 */ b      .L74C
/* 0678 */ sb     $s4, 0x4($s2)
.L67C:
/* 067C */ lw     $a0, 0xC($s2)
/* 0680 */ beql   $a0, $zero, .L6A4
/* 0684 */ lw     $t0, 0x50($s1)
/* 0688 */ lw     $t7, 0x0($s3)
/* 068C */ lw     $t8, 0x0($t7)
/* 0690 */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 0694 */ jalr   $t9
/* 0698 */ nop
/* 069C */ lw     $gp, 0x48($sp)
/* 06A0 */ lw     $t0, 0x50($s1)
.L6A4:
/* 06A4 */ lw     $t2, 0x54($s1)
/* 06A8 */ or     $a0, $s1, $zero
/* 06AC */ lh     $t1, 0x96($t0)
/* 06B0 */ sh     $t1, 0x56($t2)
/* 06B4 */ sb     $zero, 0x4($s2)
/* 06B8 */ lw     $t3, 0x0($s6)
/* 06BC */ lw     $t4, 0x0($t3)
/* 06C0 */ lw     $t9, 0x2C($t4)  # gDLL_modgfx[10]
/* 06C4 */ jalr   $t9
/* 06C8 */ nop
/* 06CC */ lw     $gp, 0x48($sp)
/* 06D0 */ addiu  $a0, $zero, 0x100D
/* 06D4 */ addiu  $a1, $zero, 0x1
/* 06D8 */ lw     $t9, GOT_dllLoad($gp)
/* 06DC */ jalr   $t9
/* 06E0 */ nop
/* 06E4 */ addiu  $t5, $zero, -0x1
/* 06E8 */ sw     $t5, 0x10($sp)
/* 06EC */ sw     $zero, 0x14($sp)
/* 06F0 */ lw     $t6, 0x0($v0)
/* 06F4 */ lui    $a3, 0x1
/* 06F8 */ lw     $gp, 0x48($sp)
/* 06FC */ lw     $t9, 0x4($t6)
/* 0700 */ or     $s0, $v0, $zero
/* 0704 */ ori    $a3, $a3, 0x2
/* 0708 */ or     $a0, $s1, $zero
/* 070C */ or     $a1, $zero, $zero
/* 0710 */ jalr   $t9
/* 0714 */ or     $a2, $zero, $zero
/* 0718 */ lw     $gp, 0x48($sp)
/* 071C */ or     $a0, $s0, $zero
/* 0720 */ lw     $t9, GOT_dllFree($gp)
/* 0724 */ jalr   $t9
/* 0728 */ nop
/* 072C */ lw     $gp, 0x48($sp)
/* 0730 */ b      .L74C
/* 0734 */ sb     $zero, 0x6($s2)
.L738:
/* 0738 */ lw     $t8, 0x54($s1)
/* 073C */ addiu  $t7, $zero, 0x96
/* 0740 */ b      .L74C
/* 0744 */ sh     $t7, 0x56($t8)
.L748:
/* 0748 */ sb     $s4, 0x5($s2)
.L74C:
/* 074C */ lw     $t9, GOT_objPopMessage($gp)
/* 0750 */ or     $a0, $s1, $zero
/* 0754 */ addiu  $a1, $sp, 0x80
/* 0758 */ addiu  $a2, $sp, 0x78
/* 075C */ jalr   $t9
/* 0760 */ addiu  $a3, $sp, 0x7C
/* 0764 */ bnez   $v0, .L424
/* 0768 */ lw     $gp, 0x48($sp)
.L76C:
/* 076C */ lb     $t0, 0x5($s2)
/* 0770 */ beql   $t0, $zero, .L7B0
/* 0774 */ lb     $t9, 0x4($s2)
/* 0778 */ lw     $v0, 0x54($s1)
/* 077C */ lh     $t1, 0x52($v0)
/* 0780 */ addiu  $t2, $t1, -0x1
/* 0784 */ sh     $t2, 0x52($v0)
/* 0788 */ lw     $t3, 0x54($s1)
/* 078C */ lh     $t4, 0x52($t3)
/* 0790 */ bnel   $t4, $zero, .L7B0
/* 0794 */ lb     $t9, 0x4($s2)
/* 0798 */ sb     $zero, 0x5($s2)
/* 079C */ lw     $v0, 0x54($s1)
/* 07A0 */ lh     $t5, 0x58($v0)
/* 07A4 */ andi   $t6, $t5, 0xFFFE
/* 07A8 */ sh     $t6, 0x58($v0)
/* 07AC */ lb     $t9, 0x4($s2)
.L7B0:
/* 07B0 */ beql   $t9, $zero, .L854
/* 07B4 */ lw     $ra, 0x4C($sp)
/* 07B8 */ lw     $s0, GOT_gDLL_partfx($gp)
/* 07BC */ addiu  $t7, $zero, -0x1
/* 07C0 */ sw     $t7, 0x10($sp)
/* 07C4 */ lw     $t8, 0x0($s0)
/* 07C8 */ sw     $zero, 0x14($sp)
/* 07CC */ or     $a0, $s1, $zero
/* 07D0 */ lw     $t0, 0x0($t8)
/* 07D4 */ addiu  $a1, $zero, 0x6A
/* 07D8 */ or     $a2, $zero, $zero
/* 07DC */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 07E0 */ addiu  $a3, $zero, 0x1
/* 07E4 */ jalr   $t9
/* 07E8 */ nop
/* 07EC */ lw     $t2, 0x0($s0)
/* 07F0 */ addiu  $t1, $zero, -0x1
/* 07F4 */ sw     $t1, 0x10($sp)
/* 07F8 */ sw     $zero, 0x14($sp)
/* 07FC */ lw     $t3, 0x0($t2)
/* 0800 */ lw     $gp, 0x48($sp)
/* 0804 */ or     $a0, $s1, $zero
/* 0808 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 080C */ addiu  $a1, $zero, 0x6A
/* 0810 */ or     $a2, $zero, $zero
/* 0814 */ jalr   $t9
/* 0818 */ addiu  $a3, $zero, 0x1
/* 081C */ lw     $t5, 0x0($s0)
/* 0820 */ addiu  $t4, $zero, -0x1
/* 0824 */ sw     $t4, 0x10($sp)
/* 0828 */ sw     $zero, 0x14($sp)
/* 082C */ lw     $t6, 0x0($t5)
/* 0830 */ lw     $gp, 0x48($sp)
/* 0834 */ or     $a0, $s1, $zero
/* 0838 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 083C */ addiu  $a1, $zero, 0x6A
/* 0840 */ or     $a2, $zero, $zero
/* 0844 */ jalr   $t9
/* 0848 */ addiu  $a3, $zero, 0x1
/* 084C */ lw     $gp, 0x48($sp)
/* 0850 */ lw     $ra, 0x4C($sp)
.L854:
/* 0854 */ ldc1   $f20, 0x20($sp)
/* 0858 */ lw     $s0, 0x2C($sp)
/* 085C */ lw     $s1, 0x30($sp)
/* 0860 */ lw     $s2, 0x34($sp)
/* 0864 */ lw     $s3, 0x38($sp)
/* 0868 */ lw     $s4, 0x3C($sp)
/* 086C */ lw     $s5, 0x40($sp)
/* 0870 */ lw     $s6, 0x44($sp)
/* 0874 */ jr     $ra
/* 0878 */ addiu  $sp, $sp, 0x90

# handles messages; type 0 loses its hit area when its bit was already set
glabel fire_seqCallback
/* 087C */ lui    $gp, 0x0
/* 0880 */ ori    $gp, $gp, 0x0
/* 0884 */ nop
/* 0888 */ addiu  $sp, $sp, -0x28
/* 088C */ sw     $ra, 0x1C($sp)
/* 0890 */ sw     $gp, 0x18($sp)
/* 0894 */ sw     $a1, 0x2C($sp)
/* 0898 */ sw     $a2, 0x30($sp)
/* 089C */ lw     $t6, 0xB8($a0)
/* 08A0 */ lw     $t9, GOT_text($gp)
/* 08A4 */ sw     $t6, 0x24($sp)
/* 08A8 */ lw     $t7, 0x4C($a0)
/* 08AC */ addiu  $t9, $t9, %lo(fire_handleMessages)
/* 08B0 */ sw     $a0, 0x28($sp)
/* 08B4 */ jalr   $t9
/* 08B8 */ sw     $t7, 0x20($sp)
/* 08BC */ lw     $t8, 0x20($sp)
/* 08C0 */ lw     $gp, 0x18($sp)
/* 08C4 */ lw     $a0, 0x28($sp)
/* 08C8 */ lb     $t9, 0x19($t8)
/* 08CC */ lw     $t0, 0x24($sp)
/* 08D0 */ or     $v0, $zero, $zero
/* 08D4 */ bnez   $t9, .L90C
/* 08D8 */ nop
/* 08DC */ lh     $t1, 0x2($t0)
/* 08E0 */ lui    $a1, 0x6
/* 08E4 */ beqz   $t1, .L90C
/* 08E8 */ nop
/* 08EC */ lw     $t9, GOT_objSendMessage($gp)
/* 08F0 */ ori    $a1, $a1, 0x1
/* 08F4 */ or     $a2, $a0, $zero
/* 08F8 */ jalr   $t9
/* 08FC */ or     $a3, $zero, $zero
/* 0900 */ lw     $gp, 0x18($sp)
/* 0904 */ b      .L90C
/* 0908 */ addiu  $v0, $zero, 0x2
.L90C:
/* 090C */ lw     $ra, 0x1C($sp)
/* 0910 */ addiu  $sp, $sp, 0x28
/* 0914 */ jr     $ra
/* 0918 */ nop
/* 091C */ nop

dll_rodata
ro_0:
    .word 0x45FCE000  # 8092f
ro_4:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x00000000
