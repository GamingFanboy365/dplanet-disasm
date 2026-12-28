# DLL 452 (id 0x80F3): CCfirecrystal (objects: CCfirecrystal)
# text 0x680, rodata 0x30, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CCfirecrystal_ctor
dll_dtor   CCfirecrystal_dtor
dll_export CCfirecrystal_setup  # 0
dll_export CCfirecrystal_control  # 1
dll_export CCfirecrystal_update  # 2
dll_export CCfirecrystal_print  # 3
dll_export CCfirecrystal_free  # 4
dll_export CCfirecrystal_getModelFlags  # 5
dll_export CCfirecrystal_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import mmAlloc, 0x14
got_import queueReadFilePart, 0x18
got_import gDLL_newlfx, 0x1C
got_import objAllocMessages, 0x20
got_import mathRnd, 0x24
got_import objPopMessage, 0x28
got_func   CCfirecrystal_free, 0x2C
got_import objIsActivated, 0x30
got_import bitTableSet, 0x34
got_import bitTableIncrement, 0x38
got_import objGetPlayer, 0x3C
got_import objSendMessage, 0x40
got_import objDrawModel, 0x44
got_import objFreeObject, 0x48
got_import mmFree, 0x4C
got_import objNewPlacement, 0x50
got_import objSetupObject, 0x54
dll_gp_relocs
    .word CCfirecrystal_setup
    .word CCfirecrystal_control
    .word CCfirecrystal_print
    .word CCfirecrystal_free
    .word CCfirecrystal_createInner
    .word CCfirecrystal_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel CCfirecrystal_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CCfirecrystal_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CCfirecrystal_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $s1, 0x24($sp)
/* 002C */ or     $s1, $a0, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $s0, 0x20($sp)
/* 003C */ sw     $a2, 0x38($sp)
/* 0040 */ lw     $t6, GOT_text($gp)
/* 0044 */ addiu  $at, $zero, -0x1
/* 0048 */ lw     $s0, 0xB8($s1)
/* 004C */ addiu  $t6, $t6, %lo(CCfirecrystal_seqCallback)
/* 0050 */ sw     $t6, 0xBC($s1)
/* 0054 */ lh     $a2, 0x18($a1)
/* 0058 */ addiu  $t7, $zero, 0x2
/* 005C */ addiu  $t8, $zero, 0x8
/* 0060 */ bne    $a2, $at, .L7C
/* 0064 */ addiu  $t9, $zero, 0x100
/* 0068 */ sb     $t7, 0x0($s0)
/* 006C */ lw     $t0, 0x54($s1)
/* 0070 */ sb     $t8, 0xAF($s1)
/* 0074 */ b      .L94
/* 0078 */ sh     $t9, 0x58($t0)
.L7C:
/* 007C */ lw     $t9, GOT_bitTableGet($gp)
/* 0080 */ or     $a0, $a2, $zero
/* 0084 */ jalr   $t9
/* 0088 */ nop
/* 008C */ lw     $gp, 0x28($sp)
/* 0090 */ sb     $v0, 0x0($s0)
.L94:
/* 0094 */ lbu    $t1, 0x0($s0)
/* 0098 */ addiu  $at, $zero, 0x1
/* 009C */ bne    $t1, $at, .LCC
/* 00A0 */ nop
/* 00A4 */ lw     $t4, 0x54($s1)
/* 00A8 */ addiu  $t2, $zero, 0x8
/* 00AC */ sb     $t2, 0xAF($s1)
/* 00B0 */ addiu  $t3, $zero, 0x100
/* 00B4 */ sh     $t3, 0x58($t4)
/* 00B8 */ sw     $zero, 0x10($s0)
/* 00BC */ sw     $zero, 0xC($s0)
/* 00C0 */ sw     $zero, 0x8($s0)
/* 00C4 */ b      .L1D8
/* 00C8 */ sw     $zero, 0x4($s0)
.LCC:
/* 00CC */ lw     $t9, GOT_mmAlloc($gp)
/* 00D0 */ addiu  $a0, $zero, 0x28
/* 00D4 */ addiu  $a1, $zero, 0x12
/* 00D8 */ jalr   $t9
/* 00DC */ or     $a2, $zero, $zero
/* 00E0 */ lw     $gp, 0x28($sp)
/* 00E4 */ sw     $v0, 0x14($s0)
/* 00E8 */ or     $a0, $v0, $zero
/* 00EC */ lw     $t9, GOT_queueReadFilePart($gp)
/* 00F0 */ addiu  $a1, $zero, 0xC
/* 00F4 */ addiu  $a2, $zero, 0x6158
/* 00F8 */ jalr   $t9
/* 00FC */ addiu  $a3, $zero, 0x28
/* 0100 */ lw     $gp, 0x28($sp)
/* 0104 */ lw     $t6, 0x14($s0)
/* 0108 */ ori    $t5, $zero, 0xFFFE
/* 010C */ lw     $t7, GOT_gDLL_newlfx($gp)
/* 0110 */ sh     $t5, 0x10($t6)
/* 0114 */ lw     $a2, 0x14($s0)
/* 0118 */ lw     $t7, 0x0($t7)
/* 011C */ sw     $zero, 0x14($sp)
/* 0120 */ sw     $zero, 0x10($sp)
/* 0124 */ lw     $t8, 0x0($t7)
/* 0128 */ or     $a0, $s1, $zero
/* 012C */ or     $a1, $s1, $zero
/* 0130 */ lw     $t9, 0x4($t8)  # gDLL_newlfx[0]
/* 0134 */ or     $a3, $zero, $zero
/* 0138 */ jalr   $t9
/* 013C */ nop
/* 0140 */ lw     $gp, 0x28($sp)
/* 0144 */ or     $a0, $s1, $zero
/* 0148 */ addiu  $a1, $zero, 0x40
/* 014C */ lw     $t9, GOT_text($gp)
/* 0150 */ or     $a2, $zero, $zero
/* 0154 */ addiu  $a3, $zero, 0x18
/* 0158 */ addiu  $t9, $t9, %lo(CCfirecrystal_createInner)
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ lw     $gp, 0x28($sp)
/* 0168 */ sw     $v0, 0x4($s0)
/* 016C */ or     $a0, $s1, $zero
/* 0170 */ lw     $t9, GOT_text($gp)
/* 0174 */ addiu  $a1, $zero, 0x40
/* 0178 */ addiu  $a2, $zero, 0x40
/* 017C */ addiu  $t9, $t9, %lo(CCfirecrystal_createInner)
/* 0180 */ jalr   $t9
/* 0184 */ addiu  $a3, $zero, 0x18
/* 0188 */ lw     $gp, 0x28($sp)
/* 018C */ sw     $v0, 0x8($s0)
/* 0190 */ or     $a0, $s1, $zero
/* 0194 */ lw     $t9, GOT_text($gp)
/* 0198 */ addiu  $a1, $zero, -0x38
/* 019C */ or     $a2, $zero, $zero
/* 01A0 */ addiu  $t9, $t9, %lo(CCfirecrystal_createInner)
/* 01A4 */ jalr   $t9
/* 01A8 */ addiu  $a3, $zero, 0x18
/* 01AC */ lw     $gp, 0x28($sp)
/* 01B0 */ sw     $v0, 0xC($s0)
/* 01B4 */ or     $a0, $s1, $zero
/* 01B8 */ lw     $t9, GOT_text($gp)
/* 01BC */ addiu  $a1, $zero, -0x38
/* 01C0 */ addiu  $a2, $zero, 0x40
/* 01C4 */ addiu  $t9, $t9, %lo(CCfirecrystal_createInner)
/* 01C8 */ jalr   $t9
/* 01CC */ addiu  $a3, $zero, 0x18
/* 01D0 */ lw     $gp, 0x28($sp)
/* 01D4 */ sw     $v0, 0x10($s0)
.L1D8:
/* 01D8 */ lw     $t9, GOT_objAllocMessages($gp)
/* 01DC */ or     $a0, $s1, $zero
/* 01E0 */ addiu  $a1, $zero, 0x1
/* 01E4 */ jalr   $t9
/* 01E8 */ nop
/* 01EC */ lhu    $t0, 0xB0($s1)
/* 01F0 */ lw     $gp, 0x28($sp)
/* 01F4 */ ori    $t1, $t0, 0x2000
/* 01F8 */ sh     $t1, 0xB0($s1)
/* 01FC */ lw     $ra, 0x2C($sp)
/* 0200 */ lw     $s0, 0x20($sp)
/* 0204 */ lw     $s1, 0x24($sp)
/* 0208 */ jr     $ra
/* 020C */ addiu  $sp, $sp, 0x30

# export 1
glabel CCfirecrystal_control
/* 0210 */ lui    $gp, 0x0
/* 0214 */ ori    $gp, $gp, 0x0
/* 0218 */ nop
/* 021C */ addiu  $sp, $sp, -0x40
/* 0220 */ sw     $s0, 0x14($sp)
/* 0224 */ or     $s0, $a0, $zero
/* 0228 */ sw     $ra, 0x2C($sp)
/* 022C */ sw     $gp, 0x28($sp)
/* 0230 */ sw     $s4, 0x24($sp)
/* 0234 */ sw     $s3, 0x20($sp)
/* 0238 */ sw     $s2, 0x1C($sp)
/* 023C */ sw     $s1, 0x18($sp)
/* 0240 */ lw     $t9, GOT_mathRnd($gp)
/* 0244 */ lw     $s1, 0x4C($s0)
/* 0248 */ lw     $s4, 0xB8($s0)
/* 024C */ or     $a0, $zero, $zero
/* 0250 */ jalr   $t9
/* 0254 */ addiu  $a1, $zero, 0x38
/* 0258 */ lw     $gp, 0x28($sp)
/* 025C */ addiu  $t6, $v0, 0x64
/* 0260 */ sb     $t6, 0x36($s0)
/* 0264 */ lbu    $v1, 0x0($s4)
/* 0268 */ addiu  $at, $zero, 0x3
/* 026C */ beqz   $v1, .L2F8
/* 0270 */ nop
/* 0274 */ bne    $v1, $at, .L388
/* 0278 */ addiu  $s3, $sp, 0x34
/* 027C */ lw     $t9, GOT_objPopMessage($gp)
/* 0280 */ or     $a0, $s0, $zero
/* 0284 */ or     $a1, $s3, $zero
/* 0288 */ or     $a2, $zero, $zero
/* 028C */ jalr   $t9
/* 0290 */ or     $a3, $zero, $zero
/* 0294 */ beqz   $v0, .L388
/* 0298 */ lw     $gp, 0x28($sp)
/* 029C */ lui    $s1, 0x7
/* 02A0 */ ori    $s1, $s1, 0xB
/* 02A4 */ addiu  $s2, $zero, 0x1
.L2A8:
/* 02A8 */ lw     $t7, 0x34($sp)
/* 02AC */ bne    $t7, $s1, .L2D0
/* 02B0 */ nop
/* 02B4 */ sb     $s2, 0x0($s4)
/* 02B8 */ lw     $t9, GOT_CCfirecrystal_free($gp)
/* 02BC */ or     $a0, $s0, $zero
/* 02C0 */ or     $a1, $zero, $zero
/* 02C4 */ jalr   $t9
/* 02C8 */ nop
/* 02CC */ lw     $gp, 0x28($sp)
.L2D0:
/* 02D0 */ lw     $t9, GOT_objPopMessage($gp)
/* 02D4 */ or     $a0, $s0, $zero
/* 02D8 */ or     $a1, $s3, $zero
/* 02DC */ or     $a2, $zero, $zero
/* 02E0 */ jalr   $t9
/* 02E4 */ or     $a3, $zero, $zero
/* 02E8 */ bnez   $v0, .L2A8
/* 02EC */ lw     $gp, 0x28($sp)
/* 02F0 */ b      .L38C
/* 02F4 */ lw     $ra, 0x2C($sp)
.L2F8:
/* 02F8 */ lw     $t9, GOT_objIsActivated($gp)
/* 02FC */ or     $a0, $s0, $zero
/* 0300 */ jalr   $t9
/* 0304 */ nop
/* 0308 */ beqz   $v0, .L388
/* 030C */ lw     $gp, 0x28($sp)
/* 0310 */ lw     $t9, GOT_bitTableSet($gp)
/* 0314 */ lh     $a0, 0x18($s1)
/* 0318 */ addiu  $a1, $zero, 0x1
/* 031C */ jalr   $t9
/* 0320 */ nop
/* 0324 */ lw     $gp, 0x28($sp)
/* 0328 */ addiu  $a0, $zero, 0x3D5
/* 032C */ lw     $t9, GOT_bitTableIncrement($gp)
/* 0330 */ jalr   $t9
/* 0334 */ nop
/* 0338 */ lw     $gp, 0x28($sp)
/* 033C */ addiu  $t8, $zero, 0x3
/* 0340 */ sb     $t8, 0x0($s4)
/* 0344 */ lw     $t1, 0x54($s0)
/* 0348 */ addiu  $t9, $zero, 0x8
/* 034C */ sb     $t9, 0xAF($s0)
/* 0350 */ addiu  $t0, $zero, 0x100
/* 0354 */ sh     $t0, 0x58($t1)
/* 0358 */ lw     $t9, GOT_objGetPlayer($gp)
/* 035C */ jalr   $t9
/* 0360 */ nop
/* 0364 */ lw     $gp, 0x28($sp)
/* 0368 */ lui    $a1, 0x7
/* 036C */ ori    $a1, $a1, 0xA
/* 0370 */ lw     $t9, GOT_objSendMessage($gp)
/* 0374 */ or     $a0, $v0, $zero
/* 0378 */ or     $a2, $s0, $zero
/* 037C */ jalr   $t9
/* 0380 */ addiu  $a3, $zero, 0x1EA
/* 0384 */ lw     $gp, 0x28($sp)
.L388:
/* 0388 */ lw     $ra, 0x2C($sp)
.L38C:
/* 038C */ lw     $s0, 0x14($sp)
/* 0390 */ lw     $s1, 0x18($sp)
/* 0394 */ lw     $s2, 0x1C($sp)
/* 0398 */ lw     $s3, 0x20($sp)
/* 039C */ lw     $s4, 0x24($sp)
/* 03A0 */ jr     $ra
/* 03A4 */ addiu  $sp, $sp, 0x40

# export 2
glabel CCfirecrystal_update
/* 03A8 */ sw     $a0, 0x0($sp)
/* 03AC */ jr     $ra
/* 03B0 */ nop

# export 3
glabel CCfirecrystal_print
/* 03B4 */ lui    $gp, 0x0
/* 03B8 */ ori    $gp, $gp, 0x0
/* 03BC */ nop
/* 03C0 */ addiu  $sp, $sp, -0x28
/* 03C4 */ sw     $ra, 0x24($sp)
/* 03C8 */ sw     $gp, 0x20($sp)
/* 03CC */ lb     $t6, 0x3F($sp)
/* 03D0 */ lw     $v0, 0xB8($a0)
/* 03D4 */ beql   $t6, $zero, .L410
/* 03D8 */ lw     $ra, 0x24($sp)
/* 03DC */ lbu    $t7, 0x0($v0)
/* 03E0 */ addiu  $at, $zero, 0x1
/* 03E4 */ lw     $t8, 0x38($sp)
/* 03E8 */ beql   $t7, $at, .L410
/* 03EC */ lw     $ra, 0x24($sp)
/* 03F0 */ lw     $t9, GOT_objDrawModel($gp)
/* 03F4 */ lui    $at, 0x3F80
/* 03F8 */ mtc1   $at, $f18
/* 03FC */ sw     $t8, 0x10($sp)
/* 0400 */ jalr   $t9
/* 0404 */ swc1   $f18, 0x14($sp)
/* 0408 */ lw     $gp, 0x20($sp)
/* 040C */ lw     $ra, 0x24($sp)
.L410:
/* 0410 */ addiu  $sp, $sp, 0x28
/* 0414 */ jr     $ra
/* 0418 */ nop

# export 4
glabel CCfirecrystal_free
/* 041C */ lui    $gp, 0x0
/* 0420 */ ori    $gp, $gp, 0x0
/* 0424 */ nop
/* 0428 */ addiu  $sp, $sp, -0x38
/* 042C */ sw     $ra, 0x34($sp)
/* 0430 */ sw     $gp, 0x30($sp)
/* 0434 */ sw     $s3, 0x2C($sp)
/* 0438 */ sw     $s2, 0x28($sp)
/* 043C */ sw     $s1, 0x24($sp)
/* 0440 */ sw     $s0, 0x20($sp)
/* 0444 */ sw     $a0, 0x38($sp)
/* 0448 */ lw     $t6, 0x38($sp)
/* 044C */ or     $s1, $zero, $zero
/* 0450 */ bnez   $a1, .L48C
/* 0454 */ lw     $s3, 0xB8($t6)
/* 0458 */ or     $s0, $s3, $zero
/* 045C */ addiu  $s2, $zero, 0x10
.L460:
/* 0460 */ lw     $a0, 0x4($s0)
/* 0464 */ beql   $a0, $zero, .L484
/* 0468 */ addiu  $s1, $s1, 0x4
/* 046C */ lw     $t9, GOT_objFreeObject($gp)
/* 0470 */ jalr   $t9
/* 0474 */ nop
/* 0478 */ lw     $gp, 0x30($sp)
/* 047C */ sw     $zero, 0x4($s0)
/* 0480 */ addiu  $s1, $s1, 0x4
.L484:
/* 0484 */ bne    $s1, $s2, .L460
/* 0488 */ addiu  $s0, $s0, 0x4
.L48C:
/* 048C */ lw     $v0, 0x14($s3)
/* 0490 */ addiu  $t7, $zero, 0x2
/* 0494 */ beql   $v0, $zero, .L500
/* 0498 */ lw     $ra, 0x34($sp)
/* 049C */ sb     $t7, 0x12($v0)
/* 04A0 */ lw     $t8, 0x14($s3)
/* 04A4 */ lw     $t1, GOT_gDLL_newlfx($gp)
/* 04A8 */ or     $a3, $zero, $zero
/* 04AC */ sh     $zero, 0xE($t8)
/* 04B0 */ lw     $t9, 0x14($s3)
/* 04B4 */ sb     $zero, 0x1B($t9)
/* 04B8 */ lw     $t1, 0x0($t1)
/* 04BC */ lw     $a2, 0x14($s3)
/* 04C0 */ sw     $zero, 0x14($sp)
/* 04C4 */ sw     $zero, 0x10($sp)
/* 04C8 */ lw     $t2, 0x0($t1)
/* 04CC */ lw     $a1, 0x38($sp)
/* 04D0 */ lw     $t9, 0x4($t2)  # gDLL_newlfx[0]
/* 04D4 */ or     $a0, $a1, $zero
/* 04D8 */ jalr   $t9
/* 04DC */ nop
/* 04E0 */ lw     $gp, 0x30($sp)
/* 04E4 */ lw     $a0, 0x14($s3)
/* 04E8 */ lw     $t9, GOT_mmFree($gp)
/* 04EC */ jalr   $t9
/* 04F0 */ nop
/* 04F4 */ lw     $gp, 0x30($sp)
/* 04F8 */ sw     $zero, 0x14($s3)
/* 04FC */ lw     $ra, 0x34($sp)
.L500:
/* 0500 */ lw     $s0, 0x20($sp)
/* 0504 */ lw     $s1, 0x24($sp)
/* 0508 */ lw     $s2, 0x28($sp)
/* 050C */ lw     $s3, 0x2C($sp)
/* 0510 */ jr     $ra
/* 0514 */ addiu  $sp, $sp, 0x38

# export 5
glabel CCfirecrystal_getModelFlags
/* 0518 */ sw     $a0, 0x0($sp)
/* 051C */ or     $v0, $zero, $zero
/* 0520 */ jr     $ra
/* 0524 */ nop

# export 6
glabel CCfirecrystal_getStateSize
/* 0528 */ sw     $a0, 0x0($sp)
/* 052C */ sw     $a1, 0x4($sp)
/* 0530 */ addiu  $v0, $zero, 0x18
/* 0534 */ jr     $ra
/* 0538 */ nop

# Creates a CCfirecrystalin at its place with three bytes of settings.
glabel CCfirecrystal_createInner
/* 053C */ lui    $gp, 0x0
/* 0540 */ ori    $gp, $gp, 0x0
/* 0544 */ nop
/* 0548 */ addiu  $sp, $sp, -0x30
/* 054C */ sw     $ra, 0x24($sp)
/* 0550 */ sw     $gp, 0x20($sp)
/* 0554 */ sw     $a0, 0x30($sp)
/* 0558 */ sw     $a1, 0x34($sp)
/* 055C */ sw     $a2, 0x38($sp)
/* 0560 */ sw     $a3, 0x3C($sp)
/* 0564 */ lw     $t6, 0x30($sp)
/* 0568 */ lw     $t9, GOT_objNewPlacement($gp)
/* 056C */ addiu  $a0, $zero, 0x20
/* 0570 */ lw     $v1, 0x4C($t6)
/* 0574 */ addiu  $a1, $zero, 0x2E8
/* 0578 */ jalr   $t9
/* 057C */ sw     $v1, 0x28($sp)
/* 0580 */ lw     $v1, 0x28($sp)
/* 0584 */ lw     $gp, 0x20($sp)
/* 0588 */ lw     $t0, 0x30($sp)
/* 058C */ lwc1   $f4, 0x8($v1)
/* 0590 */ addiu  $t7, $zero, 0x2
/* 0594 */ or     $a0, $v0, $zero
/* 0598 */ swc1   $f4, 0x8($v0)
/* 059C */ lwc1   $f6, 0xC($v1)
/* 05A0 */ addiu  $a1, $zero, 0x5
/* 05A4 */ addiu  $a2, $zero, -0x1
/* 05A8 */ swc1   $f6, 0xC($v0)
/* 05AC */ lwc1   $f8, 0x10($v1)
/* 05B0 */ sb     $t7, 0x4($v0)
/* 05B4 */ addiu  $a3, $zero, -0x1
/* 05B8 */ swc1   $f8, 0x10($v0)
/* 05BC */ lbu    $t8, 0x6($v1)
/* 05C0 */ sb     $t8, 0x6($v0)
/* 05C4 */ lbu    $t9, 0x5($v1)
/* 05C8 */ sb     $t9, 0x5($v0)
/* 05CC */ lbu    $t1, 0x7($v1)
/* 05D0 */ sw     $t0, 0x18($v0)
/* 05D4 */ sb     $t1, 0x7($v0)
/* 05D8 */ lb     $t2, 0x37($sp)
/* 05DC */ sb     $t2, 0x1C($v0)
/* 05E0 */ lb     $t3, 0x3B($sp)
/* 05E4 */ sb     $t3, 0x1D($v0)
/* 05E8 */ lbu    $t4, 0x3F($sp)
/* 05EC */ sb     $t4, 0x1E($v0)
/* 05F0 */ lw     $t9, GOT_objSetupObject($gp)
/* 05F4 */ lw     $t5, 0x30($t0)
/* 05F8 */ jalr   $t9
/* 05FC */ sw     $t5, 0x10($sp)
/* 0600 */ lw     $gp, 0x20($sp)
/* 0604 */ lw     $ra, 0x24($sp)
/* 0608 */ addiu  $sp, $sp, 0x30
/* 060C */ jr     $ra
/* 0610 */ nop

# Random opacity 100 to 156 each frame.
glabel CCfirecrystal_seqCallback
/* 0614 */ lui    $gp, 0x0
/* 0618 */ ori    $gp, $gp, 0x0
/* 061C */ nop
/* 0620 */ addiu  $sp, $sp, -0x20
/* 0624 */ sw     $ra, 0x1C($sp)
/* 0628 */ sw     $gp, 0x18($sp)
/* 062C */ sw     $a0, 0x20($sp)
/* 0630 */ sw     $a1, 0x24($sp)
/* 0634 */ sw     $a2, 0x28($sp)
/* 0638 */ sw     $a3, 0x2C($sp)
/* 063C */ lw     $t9, GOT_mathRnd($gp)
/* 0640 */ or     $a0, $zero, $zero
/* 0644 */ addiu  $a1, $zero, 0x38
/* 0648 */ jalr   $t9
/* 064C */ nop
/* 0650 */ lw     $t7, 0x20($sp)
/* 0654 */ addiu  $t6, $v0, 0x64
/* 0658 */ lw     $gp, 0x18($sp)
/* 065C */ or     $v0, $zero, $zero
/* 0660 */ sb     $t6, 0x36($t7)
/* 0664 */ lw     $ra, 0x1C($sp)
/* 0668 */ addiu  $sp, $sp, 0x20
/* 066C */ jr     $ra
/* 0670 */ nop
/* 0674 */ nop
/* 0678 */ nop
/* 067C */ nop

dll_rodata
ro_0:
    .asciz "trying to kill fire crystal light\n"
    .balign 4
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
