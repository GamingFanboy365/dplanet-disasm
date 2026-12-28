# DLL 227 (id 0x8012): Tumbleweed (objects: Tumbleweed1, Tumbleweed2, Tumbleweed3, Tumbleweed1twig, Tumbleweed2twig, Tumbleweed3twig)
# text 0x2170, rodata 0x40, data 0x10, bss 0x0
.include "dll.inc"

dll_header 13, 1, 1
dll_ctor   Tumbleweed_ctor
dll_dtor   Tumbleweed_dtor
dll_export Tumbleweed_setup  # 0
dll_export Tumbleweed_control  # 1
dll_export Tumbleweed_update  # 2
dll_export Tumbleweed_print  # 3
dll_export Tumbleweed_free  # 4
dll_export Tumbleweed_getModelFlags  # 5
dll_export Tumbleweed_getStateSize  # 6
dll_export Tumbleweed_getState  # 7
dll_export Tumbleweed_setHome  # 8
dll_export Tumbleweed_shakeOff  # 9
dll_export Tumbleweed_pullTo  # 10
dll_export Tumbleweed_isPulled  # 11
dll_export Tumbleweed_setTarget  # 12
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import gDLL_objcollide, 0x14
got_import objGetList, 0x18
got_import bitTableGet, 0x1C
got_import objAddObjectType, 0x20
got_import objHitsOff, 0x24
got_import gDLL_partfx, 0x28
got_import gDLL_amsfx, 0x2C
got_import gDLL_newday, 0x30
got_import D_8008C958, 0x34
got_import objGetPlayer, 0x38
got_import sqrtf, 0x3C
got_import objHitsOn, 0x40
got_import objGetHit, 0x44
got_import bitTableSet, 0x48
got_import objFreeObject, 0x4C
got_import objGetSidekick, 0x50
got_import vec3fDistanceSquaredXZ, 0x54
got_import objMove, 0x58
got_import objDrawModel, 0x5C
got_import objFreeObjectType, 0x60
got_import hitTrackGetHeights, 0x64
got_import joyGetPressed, 0x68
got_import joyMaskButtons, 0x6C
got_import objSendMessage, 0x70
got_import objNewPlacement, 0x74
got_import objSetupObject, 0x78
dll_gp_relocs
    .word Tumbleweed_setup
    .word Tumbleweed_control
    .word Tumbleweed_doEffects
    .word Tumbleweed_updateChaser
    .word Tumbleweed_updateRoller
    .word Tumbleweed_print
    .word Tumbleweed_free
    .word Tumbleweed_shakeOff
    .word Tumbleweed_pullTo
    .word Tumbleweed_rollAndBounce
    .word Tumbleweed_updateTwig
    .word Tumbleweed_checkPickup
    .word Tumbleweed_createTwig
dll_data_relocs
dll_got_end

dll_text

glabel Tumbleweed_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel Tumbleweed_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel Tumbleweed_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x50
/* 0028 */ sw     $s3, 0x2C($sp)
/* 002C */ sw     $a2, 0x58($sp)
/* 0030 */ or     $a2, $a1, $zero
/* 0034 */ or     $s3, $a0, $zero
/* 0038 */ sw     $ra, 0x34($sp)
/* 003C */ sw     $gp, 0x30($sp)
/* 0040 */ sw     $s2, 0x28($sp)
/* 0044 */ sw     $s1, 0x24($sp)
/* 0048 */ sw     $s0, 0x20($sp)
/* 004C */ sw     $a1, 0x54($sp)
/* 0050 */ lw     $s0, 0xB8($s3)
/* 0054 */ lwc1   $f4, 0xC($s3)
/* 0058 */ addiu  $t7, $zero, 0x1
/* 005C */ lui    $at, 0x4F00
/* 0060 */ swc1   $f4, 0x288($s0)
/* 0064 */ lwc1   $f6, 0x14($s3)
/* 0068 */ swc1   $f6, 0x28C($s0)
/* 006C */ lwc1   $f0, 0x1C($a2)
/* 0070 */ add.s  $f8, $f0, $f0
/* 0074 */ cfc1   $t6, $31
/* 0078 */ ctc1   $t7, $31
/* 007C */ nop
/* 0080 */ cvt.w.s $f10, $f8
/* 0084 */ cfc1   $t7, $31
/* 0088 */ nop
/* 008C */ andi   $t7, $t7, 0x78
/* 0090 */ beql   $t7, $zero, .LE0
/* 0094 */ mfc1   $t7, $f10
/* 0098 */ mtc1   $at, $f10
/* 009C */ addiu  $t7, $zero, 0x1
/* 00A0 */ sub.s  $f10, $f8, $f10
/* 00A4 */ ctc1   $t7, $31
/* 00A8 */ nop
/* 00AC */ cvt.w.s $f10, $f10
/* 00B0 */ cfc1   $t7, $31
/* 00B4 */ nop
/* 00B8 */ andi   $t7, $t7, 0x78
/* 00BC */ bnez   $t7, .LD4
/* 00C0 */ nop
/* 00C4 */ mfc1   $t7, $f10
/* 00C8 */ lui    $at, 0x8000
/* 00CC */ b      .LEC
/* 00D0 */ or     $t7, $t7, $at
.LD4:
/* 00D4 */ b      .LEC
/* 00D8 */ addiu  $t7, $zero, -0x1
/* 00DC */ mfc1   $t7, $f10
.LE0:
/* 00E0 */ nop
/* 00E4 */ bltz   $t7, .LD4
/* 00E8 */ nop
.LEC:
/* 00EC */ sh     $t7, 0x262($s0)
/* 00F0 */ lbu    $t8, 0x1B($a2)
/* 00F4 */ sb     $zero, 0x272($s0)
/* 00F8 */ ctc1   $t6, $31
/* 00FC */ sb     $t8, 0x271($s0)
/* 0100 */ lwc1   $f16, 0x8($s3)
/* 0104 */ addiu  $a0, $zero, 0xC8
/* 0108 */ addiu  $a1, $zero, 0x1F4
/* 010C */ swc1   $f16, 0x264($s0)
/* 0110 */ lw     $t9, GOT_mathRnd($gp)
/* 0114 */ jalr   $t9
/* 0118 */ nop
/* 011C */ mtc1   $v0, $f4
/* 0120 */ lwc1   $f18, 0x264($s0)
/* 0124 */ lw     $gp, 0x30($sp)
/* 0128 */ cvt.s.w $f6, $f4
/* 012C */ mtc1   $zero, $f0
/* 0130 */ sw     $zero, 0x280($s0)
/* 0134 */ addiu  $t1, $zero, 0x32
/* 0138 */ addiu  $t4, $zero, 0x3
/* 013C */ div.s  $f8, $f18, $f6
/* 0140 */ swc1   $f8, 0x268($s0)
/* 0144 */ lw     $v1, 0x64($s3)
/* 0148 */ swc1   $f0, 0x24($s3)
/* 014C */ swc1   $f0, 0x28($s3)
/* 0150 */ beqz   $v1, .L164
/* 0154 */ swc1   $f0, 0x2C($s3)
/* 0158 */ lw     $t9, 0x30($v1)
/* 015C */ ori    $t0, $t9, 0x810
/* 0160 */ sw     $t0, 0x30($v1)
.L164:
/* 0164 */ sh     $t1, 0x296($s0)
/* 0168 */ lh     $v0, 0x46($s3)
/* 016C */ addiu  $at, $zero, 0x40A
/* 0170 */ beq    $v0, $at, .L188
/* 0174 */ addiu  $at, $zero, 0x40B
/* 0178 */ beq    $v0, $at, .L188
/* 017C */ addiu  $at, $zero, 0x4BB
/* 0180 */ bne    $v0, $at, .L1B0
/* 0184 */ nop
.L188:
/* 0188 */ lbu    $t2, 0xAF($s3)
/* 018C */ lui    $at, 0x43F0
/* 0190 */ mtc1   $at, $f10
/* 0194 */ andi   $t3, $t2, 0xFFF7
/* 0198 */ sb     $t3, 0xAF($s3)
/* 019C */ lwc1   $f16, 0x264($s0)
/* 01A0 */ sb     $t4, 0x270($s0)
/* 01A4 */ swc1   $f10, 0x268($s0)
/* 01A8 */ b      .L2F4
/* 01AC */ swc1   $f16, 0x8($s3)
.L1B0:
/* 01B0 */ lw     $at, GOT_ro($gp)
/* 01B4 */ lw     $s1, GOT_gDLL_objcollide($gp)
/* 01B8 */ or     $a0, $s0, $zero
/* 01BC */ lwc1   $f4, %lo(ro_0)($at)
/* 01C0 */ or     $a1, $zero, $zero
/* 01C4 */ lui    $a2, 0x4
/* 01C8 */ swc1   $f4, 0x8($s3)
/* 01CC */ lw     $t5, 0x0($s1)
/* 01D0 */ addiu  $a3, $zero, 0x1
/* 01D4 */ lw     $t6, 0x0($t5)
/* 01D8 */ lw     $t9, 0x4($t6)  # gDLL_objcollide[0]
/* 01DC */ jalr   $t9
/* 01E0 */ nop
/* 01E4 */ lw     $t8, 0x0($s1)
/* 01E8 */ addiu  $t7, $zero, 0x4
/* 01EC */ sw     $t7, 0x10($sp)
/* 01F0 */ lw     $gp, 0x30($sp)
/* 01F4 */ lw     $t0, 0x0($t8)
/* 01F8 */ or     $a0, $s0, $zero
/* 01FC */ lw     $a2, GOT_data($gp)
/* 0200 */ lw     $t9, 0x8($t0)  # gDLL_objcollide[1]
/* 0204 */ lw     $a3, GOT_data($gp)
/* 0208 */ addiu  $a1, $zero, 0x1
/* 020C */ addiu  $a2, $a2, %lo(data_0)
/* 0210 */ jalr   $t9
/* 0214 */ addiu  $a3, $a3, %lo(data_C)
/* 0218 */ lw     $t1, 0x0($s1)
/* 021C */ lw     $gp, 0x30($sp)
/* 0220 */ or     $a0, $s3, $zero
/* 0224 */ lw     $t2, 0x0($t1)
/* 0228 */ or     $a1, $s0, $zero
/* 022C */ lw     $t9, 0x20($t2)  # gDLL_objcollide[7]
/* 0230 */ jalr   $t9
/* 0234 */ nop
/* 0238 */ lw     $gp, 0x30($sp)
/* 023C */ sb     $zero, 0x270($s0)
/* 0240 */ lbu    $t3, 0xAF($s3)
/* 0244 */ ori    $t4, $t3, 0x8
/* 0248 */ sb     $t4, 0xAF($s3)
/* 024C */ lbu    $t5, 0x271($s0)
/* 0250 */ andi   $t6, $t5, 0x1
/* 0254 */ beqz   $t6, .L2F4
/* 0258 */ nop
/* 025C */ lw     $t9, GOT_objGetList($gp)
/* 0260 */ addiu  $a0, $sp, 0x40
/* 0264 */ addiu  $a1, $sp, 0x3C
/* 0268 */ jalr   $t9
/* 026C */ nop
/* 0270 */ lw     $v1, 0x40($sp)
/* 0274 */ lw     $t7, 0x3C($sp)
/* 0278 */ lw     $gp, 0x30($sp)
/* 027C */ or     $s1, $v0, $zero
/* 0280 */ slt    $at, $v1, $t7
/* 0284 */ beqz   $at, .L2F4
/* 0288 */ addiu  $s2, $zero, 0x27F
.L28C:
/* 028C */ lw     $t8, 0x40($sp)
/* 0290 */ sll    $t0, $t8, 2
/* 0294 */ addu   $t1, $s1, $t0
/* 0298 */ lw     $v1, 0x0($t1)
/* 029C */ lh     $t2, 0x46($v1)
/* 02A0 */ bnel   $s2, $t2, .L2E0
/* 02A4 */ lw     $v1, 0x40($sp)
/* 02A8 */ sw     $v1, 0x27C($s0)
/* 02AC */ lw     $v0, 0x4C($v1)
/* 02B0 */ lh     $t3, 0x24($v0)
/* 02B4 */ sh     $t3, 0x284($s0)
/* 02B8 */ lw     $t9, GOT_bitTableGet($gp)
/* 02BC */ lh     $a0, 0x284($s0)
/* 02C0 */ jalr   $t9
/* 02C4 */ nop
/* 02C8 */ beqz   $v0, .L2D4
/* 02CC */ lw     $gp, 0x30($sp)
/* 02D0 */ sw     $zero, 0x27C($s0)
.L2D4:
/* 02D4 */ lw     $v1, 0x3C($sp)
/* 02D8 */ sw     $v1, 0x40($sp)
/* 02DC */ lw     $v1, 0x40($sp)
.L2E0:
/* 02E0 */ lw     $t4, 0x3C($sp)
/* 02E4 */ addiu  $v1, $v1, 0x1
/* 02E8 */ slt    $at, $v1, $t4
/* 02EC */ bnez   $at, .L28C
/* 02F0 */ sw     $v1, 0x40($sp)
.L2F4:
/* 02F4 */ lw     $t9, GOT_objAddObjectType($gp)
/* 02F8 */ or     $a0, $s3, $zero
/* 02FC */ addiu  $a1, $zero, 0x4
/* 0300 */ jalr   $t9
/* 0304 */ nop
/* 0308 */ lw     $gp, 0x30($sp)
/* 030C */ or     $a0, $s3, $zero
/* 0310 */ addiu  $a1, $zero, 0x33
/* 0314 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0318 */ jalr   $t9
/* 031C */ nop
/* 0320 */ lw     $gp, 0x30($sp)
/* 0324 */ or     $a0, $s3, $zero
/* 0328 */ lw     $t9, GOT_objHitsOff($gp)
/* 032C */ jalr   $t9
/* 0330 */ nop
/* 0334 */ lw     $gp, 0x30($sp)
/* 0338 */ lw     $ra, 0x34($sp)
/* 033C */ lw     $s0, 0x20($sp)
/* 0340 */ lw     $s1, 0x24($sp)
/* 0344 */ lw     $s2, 0x28($sp)
/* 0348 */ lw     $s3, 0x2C($sp)
/* 034C */ jr     $ra
/* 0350 */ addiu  $sp, $sp, 0x50

# export 1
glabel Tumbleweed_control
/* 0354 */ lui    $gp, 0x0
/* 0358 */ ori    $gp, $gp, 0x0
/* 035C */ nop
/* 0360 */ addiu  $sp, $sp, -0x28
/* 0364 */ sw     $s0, 0x14($sp)
/* 0368 */ or     $s0, $a0, $zero
/* 036C */ sw     $ra, 0x1C($sp)
/* 0370 */ sw     $gp, 0x18($sp)
/* 0374 */ lw     $t6, 0xB8($s0)
/* 0378 */ addiu  $at, $zero, 0x39D
/* 037C */ sw     $t6, 0x24($sp)
/* 0380 */ lh     $v0, 0x46($s0)
/* 0384 */ beq    $v0, $at, .L394
/* 0388 */ addiu  $at, $zero, 0x40A
/* 038C */ bne    $v0, $at, .L3B0
/* 0390 */ nop
.L394:
/* 0394 */ lw     $t9, GOT_text($gp)
/* 0398 */ or     $a0, $s0, $zero
/* 039C */ addiu  $t9, $t9, %lo(Tumbleweed_updateChaser)
/* 03A0 */ jalr   $t9
/* 03A4 */ nop
/* 03A8 */ b      .L3C8
/* 03AC */ lw     $gp, 0x18($sp)
.L3B0:
/* 03B0 */ lw     $t9, GOT_text($gp)
/* 03B4 */ or     $a0, $s0, $zero
/* 03B8 */ addiu  $t9, $t9, %lo(Tumbleweed_updateRoller)
/* 03BC */ jalr   $t9
/* 03C0 */ nop
/* 03C4 */ lw     $gp, 0x18($sp)
.L3C8:
/* 03C8 */ lw     $t9, GOT_text($gp)
/* 03CC */ or     $a0, $s0, $zero
/* 03D0 */ addiu  $t9, $t9, %lo(Tumbleweed_doEffects)
/* 03D4 */ jalr   $t9
/* 03D8 */ nop
/* 03DC */ lw     $t7, 0x24($sp)
/* 03E0 */ lw     $gp, 0x18($sp)
/* 03E4 */ lw     $a0, 0x27C($t7)
/* 03E8 */ beql   $a0, $zero, .L410
/* 03EC */ lw     $ra, 0x1C($sp)
/* 03F0 */ lw     $t8, 0x68($a0)
/* 03F4 */ or     $a1, $s0, $zero
/* 03F8 */ lw     $t9, 0x0($t8)
/* 03FC */ lw     $t9, 0x24($t9)
/* 0400 */ jalr   $t9
/* 0404 */ nop
/* 0408 */ lw     $gp, 0x18($sp)
/* 040C */ lw     $ra, 0x1C($sp)
.L410:
/* 0410 */ lw     $s0, 0x14($sp)
/* 0414 */ addiu  $sp, $sp, 0x28
/* 0418 */ jr     $ra
/* 041C */ nop

# carries out the effect bits: burst with sound, particles, end (state 4)
glabel Tumbleweed_doEffects
/* 0420 */ lui    $gp, 0x0
/* 0424 */ ori    $gp, $gp, 0x0
/* 0428 */ nop
/* 042C */ addiu  $sp, $sp, -0x40
/* 0430 */ sw     $s2, 0x2C($sp)
/* 0434 */ or     $s2, $a0, $zero
/* 0438 */ sw     $ra, 0x34($sp)
/* 043C */ sw     $gp, 0x30($sp)
/* 0440 */ sw     $s1, 0x28($sp)
/* 0444 */ sw     $s0, 0x24($sp)
/* 0448 */ lw     $t6, 0xB8($s2)
/* 044C */ sw     $t6, 0x3C($sp)
/* 0450 */ lbu    $v0, 0x272($t6)
/* 0454 */ andi   $t8, $v0, 0x1
/* 0458 */ beql   $t8, $zero, .L55C
/* 045C */ andi   $t8, $v0, 0x2
/* 0460 */ lh     $v0, 0x46($s2)
/* 0464 */ addiu  $at, $zero, 0x39D
/* 0468 */ addiu  $s0, $zero, 0x14
/* 046C */ beq    $v0, $at, .L48C
/* 0470 */ addiu  $at, $zero, 0x40A
/* 0474 */ beq    $v0, $at, .L48C
/* 0478 */ addiu  $at, $zero, 0x4BA
/* 047C */ beq    $v0, $at, .L48C
/* 0480 */ addiu  $at, $zero, 0x4BB
/* 0484 */ bnel   $v0, $at, .L4D8
/* 0488 */ addiu  $s0, $zero, 0x14
.L48C:
/* 048C */ lw     $s1, GOT_gDLL_partfx($gp)
.L490:
/* 0490 */ lw     $t0, 0x0($s1)
/* 0494 */ addiu  $t9, $zero, -0x1
/* 0498 */ sw     $t9, 0x10($sp)
/* 049C */ sw     $zero, 0x14($sp)
/* 04A0 */ lw     $t1, 0x0($t0)
/* 04A4 */ or     $a0, $s2, $zero
/* 04A8 */ addiu  $a1, $zero, 0x34D
/* 04AC */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 04B0 */ or     $a2, $zero, $zero
/* 04B4 */ addiu  $a3, $zero, 0x2
/* 04B8 */ jalr   $t9
/* 04BC */ nop
/* 04C0 */ addiu  $s0, $s0, -0x1
/* 04C4 */ bnez   $s0, .L490
/* 04C8 */ lw     $gp, 0x30($sp)
/* 04CC */ b      .L518
/* 04D0 */ nop
/* 04D4 */ addiu  $s0, $zero, 0x14
.L4D8:
/* 04D8 */ lw     $s1, GOT_gDLL_partfx($gp)
.L4DC:
/* 04DC */ lw     $t3, 0x0($s1)
/* 04E0 */ addiu  $t2, $zero, -0x1
/* 04E4 */ sw     $t2, 0x10($sp)
/* 04E8 */ sw     $zero, 0x14($sp)
/* 04EC */ lw     $t4, 0x0($t3)
/* 04F0 */ or     $a0, $s2, $zero
/* 04F4 */ addiu  $a1, $zero, 0x32E
/* 04F8 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 04FC */ or     $a2, $zero, $zero
/* 0500 */ addiu  $a3, $zero, 0x2
/* 0504 */ jalr   $t9
/* 0508 */ nop
/* 050C */ addiu  $s0, $s0, -0x1
/* 0510 */ bnez   $s0, .L4DC
/* 0514 */ lw     $gp, 0x30($sp)
.L518:
/* 0518 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 051C */ sw     $zero, 0x10($sp)
/* 0520 */ sw     $zero, 0x14($sp)
/* 0524 */ lw     $t5, 0x0($t5)
/* 0528 */ sw     $zero, 0x18($sp)
/* 052C */ or     $a0, $s2, $zero
/* 0530 */ lw     $t6, 0x0($t5)
/* 0534 */ addiu  $a1, $zero, 0x5F7
/* 0538 */ addiu  $a2, $zero, 0x7F
/* 053C */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 0540 */ or     $a3, $zero, $zero
/* 0544 */ jalr   $t9
/* 0548 */ nop
/* 054C */ lw     $t7, 0x3C($sp)
/* 0550 */ lw     $gp, 0x30($sp)
/* 0554 */ lbu    $v0, 0x272($t7)
/* 0558 */ andi   $t8, $v0, 0x2
.L55C:
/* 055C */ beqz   $t8, .L604
/* 0560 */ lw     $s1, GOT_gDLL_partfx($gp)
/* 0564 */ lh     $v0, 0x46($s2)
/* 0568 */ addiu  $at, $zero, 0x39D
/* 056C */ addiu  $t0, $zero, -0x1
/* 0570 */ beq    $v0, $at, .L590
/* 0574 */ addiu  $at, $zero, 0x40A
/* 0578 */ beq    $v0, $at, .L590
/* 057C */ addiu  $at, $zero, 0x4BA
/* 0580 */ beq    $v0, $at, .L590
/* 0584 */ addiu  $at, $zero, 0x4BB
/* 0588 */ bne    $v0, $at, .L5CC
/* 058C */ addiu  $t4, $zero, -0x1
.L590:
/* 0590 */ lw     $t1, 0x0($s1)
/* 0594 */ sw     $t0, 0x10($sp)
/* 0598 */ sw     $zero, 0x14($sp)
/* 059C */ lw     $t2, 0x0($t1)
/* 05A0 */ or     $a0, $s2, $zero
/* 05A4 */ addiu  $a1, $zero, 0x34C
/* 05A8 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 05AC */ or     $a2, $zero, $zero
/* 05B0 */ addiu  $a3, $zero, 0x2
/* 05B4 */ jalr   $t9
/* 05B8 */ nop
/* 05BC */ lw     $t3, 0x3C($sp)
/* 05C0 */ lw     $gp, 0x30($sp)
/* 05C4 */ b      .L604
/* 05C8 */ lbu    $v0, 0x272($t3)
.L5CC:
/* 05CC */ lw     $t5, 0x0($s1)
/* 05D0 */ sw     $t4, 0x10($sp)
/* 05D4 */ sw     $zero, 0x14($sp)
/* 05D8 */ lw     $t6, 0x0($t5)
/* 05DC */ or     $a0, $s2, $zero
/* 05E0 */ addiu  $a1, $zero, 0x32D
/* 05E4 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 05E8 */ or     $a2, $zero, $zero
/* 05EC */ addiu  $a3, $zero, 0x2
/* 05F0 */ jalr   $t9
/* 05F4 */ nop
/* 05F8 */ lw     $t7, 0x3C($sp)
/* 05FC */ lw     $gp, 0x30($sp)
/* 0600 */ lbu    $v0, 0x272($t7)
.L604:
/* 0604 */ andi   $t8, $v0, 0x4
/* 0608 */ beql   $t8, $zero, .L63C
/* 060C */ lw     $t4, 0x3C($sp)
/* 0610 */ lbu    $t0, 0xAF($s2)
/* 0614 */ sb     $zero, 0x36($s2)
/* 0618 */ lui    $at, 0x42F0
/* 061C */ ori    $t1, $t0, 0x8
/* 0620 */ sb     $t1, 0xAF($s2)
/* 0624 */ lw     $t3, 0x3C($sp)
/* 0628 */ mtc1   $at, $f4
/* 062C */ addiu  $t2, $zero, 0x4
/* 0630 */ sb     $t2, 0x270($t3)
/* 0634 */ swc1   $f4, 0x268($t3)
/* 0638 */ lw     $t4, 0x3C($sp)
.L63C:
/* 063C */ sb     $zero, 0x272($t4)
/* 0640 */ lw     $ra, 0x34($sp)
/* 0644 */ lw     $s0, 0x24($sp)
/* 0648 */ lw     $s1, 0x28($sp)
/* 064C */ lw     $s2, 0x2C($sp)
/* 0650 */ jr     $ra
/* 0654 */ addiu  $sp, $sp, 0x40

# kind 1: grows at night, rolls after the player when he is near, leaves a twig when hit
glabel Tumbleweed_updateChaser
/* 0658 */ lui    $gp, 0x0
/* 065C */ ori    $gp, $gp, 0x0
/* 0660 */ nop
/* 0664 */ addiu  $sp, $sp, -0x50
/* 0668 */ sw     $s0, 0x18($sp)
/* 066C */ or     $s0, $a0, $zero
/* 0670 */ sw     $ra, 0x24($sp)
/* 0674 */ sw     $gp, 0x20($sp)
/* 0678 */ sw     $s1, 0x1C($sp)
/* 067C */ lw     $s1, 0xB8($s0)
/* 0680 */ addiu  $at, $zero, 0x1
/* 0684 */ lbu    $v0, 0x270($s1)
/* 0688 */ bnez   $v0, .L6F4
/* 068C */ nop
/* 0690 */ lw     $t6, GOT_gDLL_newday($gp)
/* 0694 */ addiu  $a0, $sp, 0x30
/* 0698 */ lw     $t6, 0x0($t6)
/* 069C */ lw     $t7, 0x0($t6)
/* 06A0 */ lw     $t9, 0x24($t7)  # gDLL_newday[8]
/* 06A4 */ jalr   $t9
/* 06A8 */ nop
/* 06AC */ beqz   $v0, .LBF0
/* 06B0 */ lw     $gp, 0x20($sp)
/* 06B4 */ lwc1   $f0, 0x8($s0)
/* 06B8 */ lwc1   $f4, 0x264($s1)
/* 06BC */ addiu  $t8, $zero, 0x1
/* 06C0 */ c.lt.s $f0, $f4
/* 06C4 */ nop
/* 06C8 */ bc1f   .L6EC
/* 06CC */ nop
/* 06D0 */ lw     $at, GOT_D_8008C958($gp)
/* 06D4 */ lwc1   $f6, 0x268($s1)
/* 06D8 */ lwc1   $f8, 0x0($at)
/* 06DC */ mul.s  $f10, $f6, $f8
/* 06E0 */ add.s  $f18, $f0, $f10
/* 06E4 */ b      .LBF0
/* 06E8 */ swc1   $f18, 0x8($s0)
.L6EC:
/* 06EC */ b      .LBF0
/* 06F0 */ sb     $t8, 0x270($s1)
.L6F4:
/* 06F4 */ bnel   $v0, $at, .L840
/* 06F8 */ addiu  $at, $zero, 0x2
/* 06FC */ lw     $t0, GOT_gDLL_newday($gp)
/* 0700 */ addiu  $a0, $sp, 0x30
/* 0704 */ lw     $t0, 0x0($t0)
/* 0708 */ lw     $t1, 0x0($t0)
/* 070C */ lw     $t9, 0x24($t1)  # gDLL_newday[8]
/* 0710 */ jalr   $t9
/* 0714 */ nop
/* 0718 */ beqz   $v0, .LBF0
/* 071C */ lw     $gp, 0x20($sp)
/* 0720 */ lw     $v0, 0x280($s1)
/* 0724 */ beqz   $v0, .L734
/* 0728 */ nop
/* 072C */ b      .L748
/* 0730 */ or     $v1, $v0, $zero
.L734:
/* 0734 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0738 */ jalr   $t9
/* 073C */ nop
/* 0740 */ lw     $gp, 0x20($sp)
/* 0744 */ or     $v1, $v0, $zero
.L748:
/* 0748 */ lwc1   $f4, 0xC($s0)
/* 074C */ lwc1   $f6, 0xC($v1)
/* 0750 */ lwc1   $f8, 0x14($s0)
/* 0754 */ lwc1   $f10, 0x14($v1)
/* 0758 */ sub.s  $f2, $f4, $f6
/* 075C */ lw     $t9, GOT_sqrtf($gp)
/* 0760 */ sub.s  $f14, $f8, $f10
/* 0764 */ mul.s  $f18, $f2, $f2
/* 0768 */ nop
/* 076C */ mul.s  $f4, $f14, $f14
/* 0770 */ jalr   $t9
/* 0774 */ add.s  $f12, $f18, $f4
/* 0778 */ cfc1   $t2, $31
/* 077C */ addiu  $t3, $zero, 0x1
/* 0780 */ ctc1   $t3, $31
/* 0784 */ lw     $gp, 0x20($sp)
/* 0788 */ lui    $at, 0x4F00
/* 078C */ cvt.w.s $f6, $f0
/* 0790 */ addiu  $t6, $zero, 0x2
/* 0794 */ cfc1   $t3, $31
/* 0798 */ nop
/* 079C */ andi   $t3, $t3, 0x78
/* 07A0 */ beql   $t3, $zero, .L7F0
/* 07A4 */ mfc1   $t3, $f6
/* 07A8 */ mtc1   $at, $f6
/* 07AC */ addiu  $t3, $zero, 0x1
/* 07B0 */ sub.s  $f6, $f0, $f6
/* 07B4 */ ctc1   $t3, $31
/* 07B8 */ nop
/* 07BC */ cvt.w.s $f6, $f6
/* 07C0 */ cfc1   $t3, $31
/* 07C4 */ nop
/* 07C8 */ andi   $t3, $t3, 0x78
/* 07CC */ bnez   $t3, .L7E4
/* 07D0 */ nop
/* 07D4 */ mfc1   $t3, $f6
/* 07D8 */ lui    $at, 0x8000
/* 07DC */ b      .L7FC
/* 07E0 */ or     $t3, $t3, $at
.L7E4:
/* 07E4 */ b      .L7FC
/* 07E8 */ addiu  $t3, $zero, -0x1
/* 07EC */ mfc1   $t3, $f6
.L7F0:
/* 07F0 */ nop
/* 07F4 */ bltz   $t3, .L7E4
/* 07F8 */ nop
.L7FC:
/* 07FC */ lhu    $t5, 0x262($s1)
/* 0800 */ andi   $t4, $t3, 0xFFFF
/* 0804 */ ctc1   $t2, $31
/* 0808 */ slt    $at, $t4, $t5
/* 080C */ beqz   $at, .LBF0
/* 0810 */ sh     $t3, 0x260($s1)
/* 0814 */ sb     $t6, 0x270($s1)
/* 0818 */ lbu    $t7, 0xAF($s0)
/* 081C */ or     $a0, $s0, $zero
/* 0820 */ andi   $t8, $t7, 0xFFF7
/* 0824 */ sb     $t8, 0xAF($s0)
/* 0828 */ lw     $t9, GOT_objHitsOn($gp)
/* 082C */ jalr   $t9
/* 0830 */ nop
/* 0834 */ b      .LBF0
/* 0838 */ lw     $gp, 0x20($sp)
/* 083C */ addiu  $at, $zero, 0x2
.L840:
/* 0840 */ bnel   $v0, $at, .LAF0
/* 0844 */ addiu  $at, $zero, 0x3
/* 0848 */ lw     $v0, 0x280($s1)
/* 084C */ beqz   $v0, .L85C
/* 0850 */ nop
/* 0854 */ b      .L870
/* 0858 */ or     $v1, $v0, $zero
.L85C:
/* 085C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0860 */ jalr   $t9
/* 0864 */ nop
/* 0868 */ lw     $gp, 0x20($sp)
/* 086C */ or     $v1, $v0, $zero
.L870:
/* 0870 */ lwc1   $f8, 0xC($s0)
/* 0874 */ lwc1   $f10, 0xC($v1)
/* 0878 */ lwc1   $f18, 0x14($s0)
/* 087C */ lwc1   $f4, 0x14($v1)
/* 0880 */ sub.s  $f2, $f8, $f10
/* 0884 */ lw     $t9, GOT_sqrtf($gp)
/* 0888 */ sub.s  $f14, $f18, $f4
/* 088C */ mul.s  $f6, $f2, $f2
/* 0890 */ swc1   $f2, 0x38($sp)
/* 0894 */ mul.s  $f8, $f14, $f14
/* 0898 */ swc1   $f14, 0x34($sp)
/* 089C */ jalr   $t9
/* 08A0 */ add.s  $f12, $f6, $f8
/* 08A4 */ cfc1   $t0, $31
/* 08A8 */ addiu  $t1, $zero, 0x1
/* 08AC */ ctc1   $t1, $31
/* 08B0 */ lui    $at, 0x41A0
/* 08B4 */ mtc1   $at, $f16
/* 08B8 */ cvt.w.s $f10, $f0
/* 08BC */ lui    $at, 0x4F00
/* 08C0 */ lw     $gp, 0x20($sp)
/* 08C4 */ lwc1   $f2, 0x38($sp)
/* 08C8 */ cfc1   $t1, $31
/* 08CC */ lwc1   $f14, 0x34($sp)
/* 08D0 */ andi   $t1, $t1, 0x78
/* 08D4 */ beql   $t1, $zero, .L924
/* 08D8 */ mfc1   $t1, $f10
/* 08DC */ mtc1   $at, $f10
/* 08E0 */ addiu  $t1, $zero, 0x1
/* 08E4 */ sub.s  $f10, $f0, $f10
/* 08E8 */ ctc1   $t1, $31
/* 08EC */ nop
/* 08F0 */ cvt.w.s $f10, $f10
/* 08F4 */ cfc1   $t1, $31
/* 08F8 */ nop
/* 08FC */ andi   $t1, $t1, 0x78
/* 0900 */ bnez   $t1, .L918
/* 0904 */ nop
/* 0908 */ mfc1   $t1, $f10
/* 090C */ lui    $at, 0x8000
/* 0910 */ b      .L930
/* 0914 */ or     $t1, $t1, $at
.L918:
/* 0918 */ b      .L930
/* 091C */ addiu  $t1, $zero, -0x1
/* 0920 */ mfc1   $t1, $f10
.L924:
/* 0924 */ nop
/* 0928 */ bltz   $t1, .L918
/* 092C */ nop
.L930:
/* 0930 */ andi   $t9, $t1, 0xFFFF
/* 0934 */ ctc1   $t0, $31
/* 0938 */ mtc1   $t9, $f18
/* 093C */ sh     $t1, 0x260($s1)
/* 0940 */ bgez   $t9, .L958
/* 0944 */ cvt.s.w $f12, $f18
/* 0948 */ lui    $at, 0x4F80
/* 094C */ mtc1   $at, $f4
/* 0950 */ nop
/* 0954 */ add.s  $f12, $f12, $f4
.L958:
/* 0958 */ c.lt.s $f16, $f12
/* 095C */ nop
/* 0960 */ bc1f   .L9E8
/* 0964 */ nop
/* 0968 */ mul.s  $f8, $f12, $f16
/* 096C */ lwc1   $f6, 0x24($s0)
/* 0970 */ lui    $at, 0x4436
/* 0974 */ mtc1   $at, $f0
/* 0978 */ lui    $at, 0x4F80
/* 097C */ lwc1   $f4, 0x2C($s0)
/* 0980 */ div.s  $f10, $f2, $f8
/* 0984 */ sub.s  $f18, $f6, $f10
/* 0988 */ swc1   $f18, 0x24($s0)
/* 098C */ lhu    $t2, 0x260($s1)
/* 0990 */ mtc1   $t2, $f8
/* 0994 */ bgez   $t2, .L9A8
/* 0998 */ cvt.s.w $f6, $f8
/* 099C */ mtc1   $at, $f10
/* 09A0 */ nop
/* 09A4 */ add.s  $f6, $f6, $f10
.L9A8:
/* 09A8 */ mul.s  $f18, $f6, $f16
/* 09AC */ lwc1   $f6, 0x24($s0)
/* 09B0 */ div.s  $f8, $f14, $f18
/* 09B4 */ mul.s  $f18, $f6, $f0
/* 09B8 */ sub.s  $f10, $f4, $f8
/* 09BC */ trunc.w.s $f4, $f18
/* 09C0 */ swc1   $f10, 0x2C($s0)
/* 09C4 */ mfc1   $t4, $f4
/* 09C8 */ nop
/* 09CC */ sh     $t4, 0x274($s1)
/* 09D0 */ lwc1   $f8, 0x2C($s0)
/* 09D4 */ mul.s  $f10, $f8, $f0
/* 09D8 */ trunc.w.s $f6, $f10
/* 09DC */ mfc1   $t6, $f6
/* 09E0 */ b      .LA18
/* 09E4 */ sh     $t6, 0x276($s1)
.L9E8:
/* 09E8 */ lw     $at, GOT_ro($gp)
/* 09EC */ lwc1   $f18, 0x24($s0)
/* 09F0 */ lwc1   $f10, 0x2C($s0)
/* 09F4 */ lwc1   $f0, %lo(ro_4)($at)
/* 09F8 */ mtc1   $zero, $f2
/* 09FC */ mul.s  $f4, $f18, $f0
/* 0A00 */ nop
/* 0A04 */ mul.s  $f6, $f10, $f0
/* 0A08 */ sub.s  $f8, $f2, $f4
/* 0A0C */ sub.s  $f18, $f2, $f6
/* 0A10 */ swc1   $f8, 0x24($s0)
/* 0A14 */ swc1   $f18, 0x2C($s0)
.LA18:
/* 0A18 */ lw     $t9, GOT_text($gp)
/* 0A1C */ or     $a0, $s0, $zero
/* 0A20 */ or     $a1, $s1, $zero
/* 0A24 */ addiu  $t9, $t9, %lo(Tumbleweed_rollAndBounce)
/* 0A28 */ jalr   $t9
/* 0A2C */ nop
/* 0A30 */ lw     $gp, 0x20($sp)
/* 0A34 */ or     $a0, $s0, $zero
/* 0A38 */ or     $a1, $s1, $zero
/* 0A3C */ lw     $t7, GOT_gDLL_objcollide($gp)
/* 0A40 */ lw     $a2, GOT_D_8008C958($gp)
/* 0A44 */ lw     $t7, 0x0($t7)
/* 0A48 */ lw     $a2, 0x0($a2)
/* 0A4C */ lw     $t8, 0x0($t7)
/* 0A50 */ lw     $t9, 0x18($t8)  # gDLL_objcollide[5]
/* 0A54 */ jalr   $t9
/* 0A58 */ nop
/* 0A5C */ lw     $gp, 0x20($sp)
/* 0A60 */ or     $a0, $s0, $zero
/* 0A64 */ addiu  $a1, $sp, 0x3C
/* 0A68 */ lw     $t9, GOT_objGetHit($gp)
/* 0A6C */ addiu  $a2, $sp, 0x48
/* 0A70 */ addiu  $a3, $sp, 0x44
/* 0A74 */ jalr   $t9
/* 0A78 */ nop
/* 0A7C */ beqz   $v0, .LBF0
/* 0A80 */ lw     $gp, 0x20($sp)
/* 0A84 */ lw     $t9, GOT_bitTableSet($gp)
/* 0A88 */ addiu  $a0, $zero, 0x642
/* 0A8C */ addiu  $a1, $zero, 0x1
/* 0A90 */ jalr   $t9
/* 0A94 */ nop
/* 0A98 */ lbu    $t0, 0x272($s1)
/* 0A9C */ lw     $t2, 0x27C($s1)
/* 0AA0 */ lw     $gp, 0x20($sp)
/* 0AA4 */ ori    $t1, $t0, 0x7
/* 0AA8 */ beqz   $t2, .LAD0
/* 0AAC */ sb     $t1, 0x272($s1)
/* 0AB0 */ lw     $t9, GOT_bitTableSet($gp)
/* 0AB4 */ lh     $a0, 0x284($s1)
/* 0AB8 */ addiu  $a1, $zero, 0x1
/* 0ABC */ jalr   $t9
/* 0AC0 */ nop
/* 0AC4 */ lw     $gp, 0x20($sp)
/* 0AC8 */ b      .LBF0
/* 0ACC */ sw     $zero, 0x27C($s1)
.LAD0:
/* 0AD0 */ lw     $t9, GOT_text($gp)
/* 0AD4 */ or     $a0, $s0, $zero
/* 0AD8 */ addiu  $t9, $t9, %lo(Tumbleweed_createTwig)
/* 0ADC */ jalr   $t9
/* 0AE0 */ nop
/* 0AE4 */ b      .LBF0
/* 0AE8 */ lw     $gp, 0x20($sp)
/* 0AEC */ addiu  $at, $zero, 0x3
.LAF0:
/* 0AF0 */ bnel   $v0, $at, .LBB4
/* 0AF4 */ mtc1   $zero, $f2
/* 0AF8 */ lw     $t9, GOT_text($gp)
/* 0AFC */ or     $a0, $s0, $zero
/* 0B00 */ addiu  $t9, $t9, %lo(Tumbleweed_updateTwig)
/* 0B04 */ jalr   $t9
/* 0B08 */ nop
/* 0B0C */ beqz   $v0, .LBF0
/* 0B10 */ lw     $gp, 0x20($sp)
/* 0B14 */ lw     $t9, GOT_objGetHit($gp)
/* 0B18 */ or     $a0, $s0, $zero
/* 0B1C */ addiu  $a1, $sp, 0x3C
/* 0B20 */ addiu  $a2, $sp, 0x48
/* 0B24 */ jalr   $t9
/* 0B28 */ addiu  $a3, $sp, 0x44
/* 0B2C */ beqz   $v0, .LB40
/* 0B30 */ lw     $gp, 0x20($sp)
/* 0B34 */ mtc1   $zero, $f2
/* 0B38 */ nop
/* 0B3C */ swc1   $f2, 0x268($s1)
.LB40:
/* 0B40 */ mtc1   $zero, $f2
/* 0B44 */ lwc1   $f0, 0x268($s1)
/* 0B48 */ c.le.s $f0, $f2
/* 0B4C */ nop
/* 0B50 */ bc1f   .LB68
/* 0B54 */ nop
/* 0B58 */ lbu    $t3, 0x272($s1)
/* 0B5C */ ori    $t4, $t3, 0x7
/* 0B60 */ b      .LB78
/* 0B64 */ sb     $t4, 0x272($s1)
.LB68:
/* 0B68 */ lw     $at, GOT_D_8008C958($gp)
/* 0B6C */ lwc1   $f4, 0x0($at)
/* 0B70 */ sub.s  $f8, $f0, $f4
/* 0B74 */ swc1   $f8, 0x268($s1)
.LB78:
/* 0B78 */ lw     $at, GOT_ro($gp)
/* 0B7C */ swc1   $f2, 0x24($s0)
/* 0B80 */ lwc1   $f10, 0x28($s0)
/* 0B84 */ lwc1   $f6, %lo(ro_8)($at)
/* 0B88 */ lw     $t9, GOT_text($gp)
/* 0B8C */ swc1   $f2, 0x2C($s0)
/* 0B90 */ div.s  $f18, $f10, $f6
/* 0B94 */ addiu  $t9, $t9, %lo(Tumbleweed_rollAndBounce)
/* 0B98 */ or     $a0, $s0, $zero
/* 0B9C */ or     $a1, $s1, $zero
/* 0BA0 */ jalr   $t9
/* 0BA4 */ swc1   $f18, 0x28($s0)
/* 0BA8 */ b      .LBF0
/* 0BAC */ lw     $gp, 0x20($sp)
/* 0BB0 */ mtc1   $zero, $f2
.LBB4:
/* 0BB4 */ lwc1   $f0, 0x268($s1)
/* 0BB8 */ c.le.s $f0, $f2
/* 0BBC */ nop
/* 0BC0 */ bc1f   .LBE0
/* 0BC4 */ nop
/* 0BC8 */ lw     $t9, GOT_objFreeObject($gp)
/* 0BCC */ or     $a0, $s0, $zero
/* 0BD0 */ jalr   $t9
/* 0BD4 */ nop
/* 0BD8 */ b      .LBF0
/* 0BDC */ lw     $gp, 0x20($sp)
.LBE0:
/* 0BE0 */ lw     $at, GOT_D_8008C958($gp)
/* 0BE4 */ lwc1   $f4, 0x0($at)
/* 0BE8 */ sub.s  $f8, $f0, $f4
/* 0BEC */ swc1   $f8, 0x268($s1)
.LBF0:
/* 0BF0 */ lw     $ra, 0x24($sp)
/* 0BF4 */ lw     $s0, 0x18($sp)
/* 0BF8 */ lw     $s1, 0x1C($sp)
/* 0BFC */ jr     $ra
/* 0C00 */ addiu  $sp, $sp, 0x50

# other kinds: hangs until hit, then rolls away from player or Tricky, or to a target or its home
glabel Tumbleweed_updateRoller
/* 0C04 */ lui    $gp, 0x0
/* 0C08 */ ori    $gp, $gp, 0x0
/* 0C0C */ nop
/* 0C10 */ addiu  $sp, $sp, -0x70
/* 0C14 */ sw     $s0, 0x18($sp)
/* 0C18 */ or     $s0, $a0, $zero
/* 0C1C */ sw     $ra, 0x24($sp)
/* 0C20 */ sw     $gp, 0x20($sp)
/* 0C24 */ sw     $s1, 0x1C($sp)
/* 0C28 */ lw     $s1, 0xB8($s0)
/* 0C2C */ addiu  $at, $zero, 0x1
/* 0C30 */ lbu    $v0, 0x270($s1)
/* 0C34 */ bnez   $v0, .LC7C
/* 0C38 */ nop
/* 0C3C */ lwc1   $f0, 0x8($s0)
/* 0C40 */ lwc1   $f4, 0x264($s1)
/* 0C44 */ c.lt.s $f0, $f4
/* 0C48 */ nop
/* 0C4C */ bc1fl  .LC74
/* 0C50 */ addiu  $t6, $zero, 0x1
/* 0C54 */ lw     $v1, GOT_D_8008C958($gp)
/* 0C58 */ lwc1   $f6, 0x268($s1)
/* 0C5C */ lwc1   $f8, 0x0($v1)
/* 0C60 */ mul.s  $f10, $f6, $f8
/* 0C64 */ add.s  $f4, $f0, $f10
/* 0C68 */ b      .L1504
/* 0C6C */ swc1   $f4, 0x8($s0)
/* 0C70 */ addiu  $t6, $zero, 0x1
.LC74:
/* 0C74 */ b      .L1504
/* 0C78 */ sb     $t6, 0x270($s1)
.LC7C:
/* 0C7C */ bne    $v0, $at, .LCDC
/* 0C80 */ or     $a0, $s0, $zero
/* 0C84 */ lw     $t9, GOT_objGetHit($gp)
/* 0C88 */ addiu  $a1, $sp, 0x5C
/* 0C8C */ addiu  $a2, $sp, 0x68
/* 0C90 */ jalr   $t9
/* 0C94 */ addiu  $a3, $sp, 0x64
/* 0C98 */ beqz   $v0, .L1504
/* 0C9C */ lw     $gp, 0x20($sp)
/* 0CA0 */ lw     $t9, GOT_objHitsOn($gp)
/* 0CA4 */ or     $a0, $s0, $zero
/* 0CA8 */ jalr   $t9
/* 0CAC */ nop
/* 0CB0 */ lw     $gp, 0x20($sp)
/* 0CB4 */ addiu  $t7, $zero, 0x2
/* 0CB8 */ sb     $t7, 0x270($s1)
/* 0CBC */ lbu    $t8, 0xAF($s0)
/* 0CC0 */ addiu  $at, $zero, -0x9
/* 0CC4 */ and    $t9, $t8, $at
/* 0CC8 */ sb     $t9, 0xAF($s0)
/* 0CCC */ lbu    $t0, 0x272($s1)
/* 0CD0 */ ori    $t1, $t0, 0x3
/* 0CD4 */ b      .L1504
/* 0CD8 */ sb     $t1, 0x272($s1)
.LCDC:
/* 0CDC */ addiu  $at, $zero, 0x2
/* 0CE0 */ bnel   $v0, $at, .L1248
/* 0CE4 */ addiu  $at, $zero, 0x3
/* 0CE8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0CEC */ jalr   $t9
/* 0CF0 */ nop
/* 0CF4 */ lwc1   $f6, 0xC($s0)
/* 0CF8 */ lwc1   $f8, 0xC($v0)
/* 0CFC */ lwc1   $f10, 0x14($s0)
/* 0D00 */ lwc1   $f4, 0x14($v0)
/* 0D04 */ sub.s  $f0, $f6, $f8
/* 0D08 */ lw     $gp, 0x20($sp)
/* 0D0C */ sub.s  $f2, $f10, $f4
/* 0D10 */ mul.s  $f6, $f0, $f0
/* 0D14 */ lw     $t9, GOT_objGetSidekick($gp)
/* 0D18 */ swc1   $f0, 0x50($sp)
/* 0D1C */ mul.s  $f8, $f2, $f2
/* 0D20 */ swc1   $f2, 0x4C($sp)
/* 0D24 */ add.s  $f14, $f6, $f8
/* 0D28 */ swc1   $f14, 0x40($sp)
/* 0D2C */ jalr   $t9
/* 0D30 */ swc1   $f14, 0x2C($sp)
/* 0D34 */ lw     $gp, 0x20($sp)
/* 0D38 */ lwc1   $f14, 0x2C($sp)
/* 0D3C */ beqz   $v0, .LDDC
/* 0D40 */ or     $a0, $v0, $zero
/* 0D44 */ lh     $t2, 0x46($v0)
/* 0D48 */ addiu  $at, $zero, 0x24
/* 0D4C */ bne    $t2, $at, .LDDC
/* 0D50 */ nop
/* 0D54 */ lw     $at, GOT_ro($gp)
/* 0D58 */ lwc1   $f10, %lo(ro_C)($at)
/* 0D5C */ c.lt.s $f14, $f10
/* 0D60 */ nop
/* 0D64 */ bc1fl  .LD9C
/* 0D68 */ lwc1   $f4, 0xC($s0)
/* 0D6C */ sw     $v0, 0x54($sp)
/* 0D70 */ swc1   $f14, 0x2C($sp)
/* 0D74 */ lw     $t3, 0x68($v0)
/* 0D78 */ addiu  $a1, $zero, 0x1
/* 0D7C */ lw     $t4, 0x0($t3)
/* 0D80 */ lw     $t9, 0x3C($t4)
/* 0D84 */ jalr   $t9
/* 0D88 */ nop
/* 0D8C */ lw     $gp, 0x20($sp)
/* 0D90 */ lw     $a0, 0x54($sp)
/* 0D94 */ lwc1   $f14, 0x2C($sp)
/* 0D98 */ lwc1   $f4, 0xC($s0)
.LD9C:
/* 0D9C */ lwc1   $f6, 0xC($a0)
/* 0DA0 */ lwc1   $f8, 0x14($s0)
/* 0DA4 */ lwc1   $f10, 0x14($a0)
/* 0DA8 */ sub.s  $f0, $f4, $f6
/* 0DAC */ sub.s  $f2, $f8, $f10
/* 0DB0 */ mul.s  $f4, $f0, $f0
/* 0DB4 */ nop
/* 0DB8 */ mul.s  $f6, $f2, $f2
/* 0DBC */ add.s  $f12, $f4, $f6
/* 0DC0 */ c.lt.s $f12, $f14
/* 0DC4 */ nop
/* 0DC8 */ bc1f   .LDDC
/* 0DCC */ nop
/* 0DD0 */ swc1   $f0, 0x50($sp)
/* 0DD4 */ swc1   $f2, 0x4C($sp)
/* 0DD8 */ swc1   $f12, 0x40($sp)
.LDDC:
/* 0DDC */ lw     $t9, GOT_sqrtf($gp)
/* 0DE0 */ lwc1   $f12, 0x40($sp)
/* 0DE4 */ jalr   $t9
/* 0DE8 */ nop
/* 0DEC */ cfc1   $t5, $31
/* 0DF0 */ addiu  $t6, $zero, 0x1
/* 0DF4 */ ctc1   $t6, $31
/* 0DF8 */ lw     $gp, 0x20($sp)
/* 0DFC */ lui    $at, 0x4F00
/* 0E00 */ cvt.w.s $f8, $f0
/* 0E04 */ cfc1   $t6, $31
/* 0E08 */ nop
/* 0E0C */ andi   $t6, $t6, 0x78
/* 0E10 */ beql   $t6, $zero, .LE60
/* 0E14 */ mfc1   $t6, $f8
/* 0E18 */ mtc1   $at, $f8
/* 0E1C */ addiu  $t6, $zero, 0x1
/* 0E20 */ sub.s  $f8, $f0, $f8
/* 0E24 */ ctc1   $t6, $31
/* 0E28 */ nop
/* 0E2C */ cvt.w.s $f8, $f8
/* 0E30 */ cfc1   $t6, $31
/* 0E34 */ nop
/* 0E38 */ andi   $t6, $t6, 0x78
/* 0E3C */ bnez   $t6, .LE54
/* 0E40 */ nop
/* 0E44 */ mfc1   $t6, $f8
/* 0E48 */ lui    $at, 0x8000
/* 0E4C */ b      .LE6C
/* 0E50 */ or     $t6, $t6, $at
.LE54:
/* 0E54 */ b      .LE6C
/* 0E58 */ addiu  $t6, $zero, -0x1
/* 0E5C */ mfc1   $t6, $f8
.LE60:
/* 0E60 */ nop
/* 0E64 */ bltz   $t6, .LE54
/* 0E68 */ nop
.LE6C:
/* 0E6C */ lw     $v1, 0x280($s1)
/* 0E70 */ ctc1   $t5, $31
/* 0E74 */ sh     $t6, 0x260($s1)
/* 0E78 */ beql   $v1, $zero, .LEA0
/* 0E7C */ lwc1   $f10, 0xC($s0)
/* 0E80 */ lwc1   $f10, 0xC($s0)
/* 0E84 */ lwc1   $f4, 0xC($v1)
/* 0E88 */ lwc1   $f6, 0x14($s0)
/* 0E8C */ lwc1   $f8, 0x14($v1)
/* 0E90 */ sub.s  $f14, $f10, $f4
/* 0E94 */ b      .LEB4
/* 0E98 */ sub.s  $f16, $f6, $f8
/* 0E9C */ lwc1   $f10, 0xC($s0)
.LEA0:
/* 0EA0 */ lwc1   $f4, 0x288($s1)
/* 0EA4 */ lwc1   $f6, 0x14($s0)
/* 0EA8 */ lwc1   $f8, 0x28C($s1)
/* 0EAC */ sub.s  $f14, $f10, $f4
/* 0EB0 */ sub.s  $f16, $f6, $f8
.LEB4:
/* 0EB4 */ mul.s  $f10, $f14, $f14
/* 0EB8 */ lw     $t9, GOT_sqrtf($gp)
/* 0EBC */ swc1   $f14, 0x48($sp)
/* 0EC0 */ mul.s  $f4, $f16, $f16
/* 0EC4 */ swc1   $f16, 0x44($sp)
/* 0EC8 */ jalr   $t9
/* 0ECC */ add.s  $f12, $f10, $f4
/* 0ED0 */ lw     $t7, 0x280($s1)
/* 0ED4 */ lw     $gp, 0x20($sp)
/* 0ED8 */ lwc1   $f14, 0x48($sp)
/* 0EDC */ beqz   $t7, .LFB4
/* 0EE0 */ lwc1   $f16, 0x44($sp)
/* 0EE4 */ cfc1   $t8, $31
/* 0EE8 */ addiu  $t0, $zero, 0x1
/* 0EEC */ ctc1   $t0, $31
/* 0EF0 */ lui    $at, 0x4120
/* 0EF4 */ mtc1   $at, $f18
/* 0EF8 */ cvt.w.s $f6, $f0
/* 0EFC */ lui    $at, 0x4F00
/* 0F00 */ cfc1   $t0, $31
/* 0F04 */ nop
/* 0F08 */ andi   $t0, $t0, 0x78
/* 0F0C */ beql   $t0, $zero, .LF5C
/* 0F10 */ mfc1   $t0, $f6
/* 0F14 */ mtc1   $at, $f6
/* 0F18 */ addiu  $t0, $zero, 0x1
/* 0F1C */ sub.s  $f6, $f0, $f6
/* 0F20 */ ctc1   $t0, $31
/* 0F24 */ nop
/* 0F28 */ cvt.w.s $f6, $f6
/* 0F2C */ cfc1   $t0, $31
/* 0F30 */ nop
/* 0F34 */ andi   $t0, $t0, 0x78
/* 0F38 */ bnez   $t0, .LF50
/* 0F3C */ nop
/* 0F40 */ mfc1   $t0, $f6
/* 0F44 */ lui    $at, 0x8000
/* 0F48 */ b      .LF68
/* 0F4C */ or     $t0, $t0, $at
.LF50:
/* 0F50 */ b      .LF68
/* 0F54 */ addiu  $t0, $zero, -0x1
/* 0F58 */ mfc1   $t0, $f6
.LF5C:
/* 0F5C */ nop
/* 0F60 */ bltz   $t0, .LF50
/* 0F64 */ nop
.LF68:
/* 0F68 */ andi   $t1, $t0, 0xFFFF
/* 0F6C */ mtc1   $t1, $f8
/* 0F70 */ ctc1   $t8, $31
/* 0F74 */ lui    $at, 0x4F80
/* 0F78 */ bgez   $t1, .LF8C
/* 0F7C */ cvt.s.w $f10, $f8
/* 0F80 */ mtc1   $at, $f4
/* 0F84 */ nop
/* 0F88 */ add.s  $f10, $f10, $f4
.LF8C:
/* 0F8C */ mul.s  $f2, $f10, $f18
/* 0F90 */ lwc1   $f6, 0x24($s0)
/* 0F94 */ lwc1   $f10, 0x2C($s0)
/* 0F98 */ div.s  $f8, $f14, $f2
/* 0F9C */ sub.s  $f4, $f6, $f8
/* 0FA0 */ div.s  $f6, $f16, $f2
/* 0FA4 */ swc1   $f4, 0x24($s0)
/* 0FA8 */ sub.s  $f8, $f10, $f6
/* 0FAC */ b      .L1170
/* 0FB0 */ swc1   $f8, 0x2C($s0)
.LFB4:
/* 0FB4 */ lhu    $v0, 0x260($s1)
/* 0FB8 */ lui    $at, 0x4316
/* 0FBC */ mtc1   $at, $f12
/* 0FC0 */ mtc1   $v0, $f4
/* 0FC4 */ lui    $at, 0x4F80
/* 0FC8 */ bgez   $v0, .LFDC
/* 0FCC */ cvt.s.w $f2, $f4
/* 0FD0 */ mtc1   $at, $f10
/* 0FD4 */ nop
/* 0FD8 */ add.s  $f2, $f2, $f10
.LFDC:
/* 0FDC */ c.lt.s $f2, $f12
/* 0FE0 */ nop
/* 0FE4 */ bc1fl  .L108C
/* 0FE8 */ cfc1   $t6, $31
/* 0FEC */ blez   $v0, .L1088
/* 0FF0 */ lui    $at, 0x4170
/* 0FF4 */ sub.s  $f8, $f2, $f12
/* 0FF8 */ mtc1   $at, $f0
/* 0FFC */ lwc1   $f6, 0x50($sp)
/* 1000 */ lui    $at, 0x4436
/* 1004 */ mul.s  $f4, $f8, $f0
/* 1008 */ lwc1   $f8, 0x24($s0)
/* 100C */ mtc1   $at, $f14
/* 1010 */ lui    $at, 0x4F80
/* 1014 */ div.s  $f10, $f6, $f4
/* 1018 */ sub.s  $f6, $f8, $f10
/* 101C */ swc1   $f6, 0x24($s0)
/* 1020 */ lhu    $t2, 0x260($s1)
/* 1024 */ lwc1   $f4, 0x4C($sp)
/* 1028 */ mtc1   $t2, $f8
/* 102C */ bgez   $t2, .L1040
/* 1030 */ cvt.s.w $f10, $f8
/* 1034 */ mtc1   $at, $f6
/* 1038 */ nop
/* 103C */ add.s  $f10, $f10, $f6
.L1040:
/* 1040 */ sub.s  $f8, $f10, $f12
/* 1044 */ mul.s  $f6, $f8, $f0
/* 1048 */ lwc1   $f8, 0x2C($s0)
/* 104C */ div.s  $f10, $f4, $f6
/* 1050 */ lwc1   $f6, 0x24($s0)
/* 1054 */ sub.s  $f4, $f8, $f10
/* 1058 */ mul.s  $f8, $f6, $f14
/* 105C */ swc1   $f4, 0x2C($s0)
/* 1060 */ trunc.w.s $f10, $f8
/* 1064 */ mfc1   $t4, $f10
/* 1068 */ nop
/* 106C */ sh     $t4, 0x274($s1)
/* 1070 */ lwc1   $f4, 0x2C($s0)
/* 1074 */ mul.s  $f6, $f4, $f14
/* 1078 */ trunc.w.s $f8, $f6
/* 107C */ mfc1   $t5, $f8
/* 1080 */ b      .L1170
/* 1084 */ sh     $t5, 0x276($s1)
.L1088:
/* 1088 */ cfc1   $t6, $31
.L108C:
/* 108C */ addiu  $v0, $zero, 0x1
/* 1090 */ ctc1   $v0, $31
/* 1094 */ lui    $at, 0x4120
/* 1098 */ mtc1   $at, $f18
/* 109C */ cvt.w.s $f10, $f0
/* 10A0 */ lui    $at, 0x4F00
/* 10A4 */ cfc1   $v0, $31
/* 10A8 */ nop
/* 10AC */ andi   $v0, $v0, 0x78
/* 10B0 */ beql   $v0, $zero, .L1100
/* 10B4 */ mfc1   $v0, $f10
/* 10B8 */ mtc1   $at, $f10
/* 10BC */ addiu  $v0, $zero, 0x1
/* 10C0 */ sub.s  $f10, $f0, $f10
/* 10C4 */ ctc1   $v0, $31
/* 10C8 */ nop
/* 10CC */ cvt.w.s $f10, $f10
/* 10D0 */ cfc1   $v0, $31
/* 10D4 */ nop
/* 10D8 */ andi   $v0, $v0, 0x78
/* 10DC */ bnez   $v0, .L10F4
/* 10E0 */ nop
/* 10E4 */ mfc1   $v0, $f10
/* 10E8 */ lui    $at, 0x8000
/* 10EC */ b      .L110C
/* 10F0 */ or     $v0, $v0, $at
.L10F4:
/* 10F4 */ b      .L110C
/* 10F8 */ addiu  $v0, $zero, -0x1
/* 10FC */ mfc1   $v0, $f10
.L1100:
/* 1100 */ nop
/* 1104 */ bltz   $v0, .L10F4
/* 1108 */ nop
.L110C:
/* 110C */ andi   $t7, $v0, 0xFFFF
/* 1110 */ or     $v0, $t7, $zero
/* 1114 */ mtc1   $v0, $f4
/* 1118 */ ctc1   $t6, $31
/* 111C */ lui    $at, 0x4F80
/* 1120 */ bgez   $t7, .L1134
/* 1124 */ cvt.s.w $f12, $f4
/* 1128 */ mtc1   $at, $f6
/* 112C */ nop
/* 1130 */ add.s  $f12, $f12, $f6
.L1134:
/* 1134 */ c.lt.s $f18, $f12
/* 1138 */ nop
/* 113C */ bc1f   .L1170
/* 1140 */ nop
/* 1144 */ blez   $v0, .L1170
/* 1148 */ nop
/* 114C */ mul.s  $f2, $f12, $f18
/* 1150 */ lwc1   $f8, 0x24($s0)
/* 1154 */ lwc1   $f6, 0x2C($s0)
/* 1158 */ div.s  $f10, $f14, $f2
/* 115C */ sub.s  $f4, $f8, $f10
/* 1160 */ div.s  $f8, $f16, $f2
/* 1164 */ swc1   $f4, 0x24($s0)
/* 1168 */ sub.s  $f10, $f6, $f8
/* 116C */ swc1   $f10, 0x2C($s0)
.L1170:
/* 1170 */ lw     $t9, GOT_text($gp)
/* 1174 */ or     $a0, $s0, $zero
/* 1178 */ or     $a1, $s1, $zero
/* 117C */ addiu  $t9, $t9, %lo(Tumbleweed_rollAndBounce)
/* 1180 */ jalr   $t9
/* 1184 */ nop
/* 1188 */ lw     $gp, 0x20($sp)
/* 118C */ or     $a0, $s0, $zero
/* 1190 */ or     $a1, $s1, $zero
/* 1194 */ lw     $t8, GOT_gDLL_objcollide($gp)
/* 1198 */ lw     $v1, GOT_D_8008C958($gp)
/* 119C */ lw     $t8, 0x0($t8)
/* 11A0 */ lw     $a2, 0x0($v1)
/* 11A4 */ lw     $t0, 0x0($t8)
/* 11A8 */ lw     $t9, 0x18($t0)  # gDLL_objcollide[5]
/* 11AC */ jalr   $t9
/* 11B0 */ nop
/* 11B4 */ lw     $gp, 0x20($sp)
/* 11B8 */ or     $a0, $s0, $zero
/* 11BC */ addiu  $a1, $sp, 0x5C
/* 11C0 */ lw     $t9, GOT_objGetHit($gp)
/* 11C4 */ addiu  $a2, $sp, 0x68
/* 11C8 */ addiu  $a3, $sp, 0x64
/* 11CC */ jalr   $t9
/* 11D0 */ nop
/* 11D4 */ beqz   $v0, .L1504
/* 11D8 */ lw     $gp, 0x20($sp)
/* 11DC */ lw     $t9, GOT_bitTableSet($gp)
/* 11E0 */ addiu  $a0, $zero, 0x642
/* 11E4 */ addiu  $a1, $zero, 0x1
/* 11E8 */ jalr   $t9
/* 11EC */ nop
/* 11F0 */ lbu    $t1, 0x272($s1)
/* 11F4 */ lw     $t3, 0x27C($s1)
/* 11F8 */ lw     $gp, 0x20($sp)
/* 11FC */ ori    $t2, $t1, 0x7
/* 1200 */ beqz   $t3, .L1228
/* 1204 */ sb     $t2, 0x272($s1)
/* 1208 */ lw     $t9, GOT_bitTableSet($gp)
/* 120C */ lh     $a0, 0x284($s1)
/* 1210 */ addiu  $a1, $zero, 0x1
/* 1214 */ jalr   $t9
/* 1218 */ nop
/* 121C */ lw     $gp, 0x20($sp)
/* 1220 */ b      .L1504
/* 1224 */ sw     $zero, 0x27C($s1)
.L1228:
/* 1228 */ lw     $t9, GOT_text($gp)
/* 122C */ or     $a0, $s0, $zero
/* 1230 */ addiu  $t9, $t9, %lo(Tumbleweed_createTwig)
/* 1234 */ jalr   $t9
/* 1238 */ nop
/* 123C */ b      .L1504
/* 1240 */ lw     $gp, 0x20($sp)
/* 1244 */ addiu  $at, $zero, 0x3
.L1248:
/* 1248 */ bnel   $v0, $at, .L130C
/* 124C */ addiu  $at, $zero, 0x5
/* 1250 */ lw     $t9, GOT_text($gp)
/* 1254 */ or     $a0, $s0, $zero
/* 1258 */ addiu  $t9, $t9, %lo(Tumbleweed_updateTwig)
/* 125C */ jalr   $t9
/* 1260 */ nop
/* 1264 */ beqz   $v0, .L1504
/* 1268 */ lw     $gp, 0x20($sp)
/* 126C */ lw     $t9, GOT_objGetHit($gp)
/* 1270 */ or     $a0, $s0, $zero
/* 1274 */ addiu  $a1, $sp, 0x5C
/* 1278 */ addiu  $a2, $sp, 0x68
/* 127C */ jalr   $t9
/* 1280 */ addiu  $a3, $sp, 0x64
/* 1284 */ beqz   $v0, .L1298
/* 1288 */ lw     $gp, 0x20($sp)
/* 128C */ mtc1   $zero, $f2
/* 1290 */ nop
/* 1294 */ swc1   $f2, 0x268($s1)
.L1298:
/* 1298 */ mtc1   $zero, $f2
/* 129C */ lwc1   $f0, 0x268($s1)
/* 12A0 */ c.le.s $f0, $f2
/* 12A4 */ nop
/* 12A8 */ bc1f   .L12C0
/* 12AC */ nop
/* 12B0 */ lbu    $t4, 0x272($s1)
/* 12B4 */ ori    $t5, $t4, 0x7
/* 12B8 */ b      .L12D0
/* 12BC */ sb     $t5, 0x272($s1)
.L12C0:
/* 12C0 */ lw     $v1, GOT_D_8008C958($gp)
/* 12C4 */ lwc1   $f4, 0x0($v1)
/* 12C8 */ sub.s  $f6, $f0, $f4
/* 12CC */ swc1   $f6, 0x268($s1)
.L12D0:
/* 12D0 */ lw     $at, GOT_ro($gp)
/* 12D4 */ swc1   $f2, 0x24($s0)
/* 12D8 */ lwc1   $f8, 0x28($s0)
/* 12DC */ lwc1   $f10, %lo(ro_10)($at)
/* 12E0 */ lw     $t9, GOT_text($gp)
/* 12E4 */ swc1   $f2, 0x2C($s0)
/* 12E8 */ div.s  $f4, $f8, $f10
/* 12EC */ addiu  $t9, $t9, %lo(Tumbleweed_rollAndBounce)
/* 12F0 */ or     $a0, $s0, $zero
/* 12F4 */ or     $a1, $s1, $zero
/* 12F8 */ jalr   $t9
/* 12FC */ swc1   $f4, 0x28($s0)
/* 1300 */ b      .L1504
/* 1304 */ lw     $gp, 0x20($sp)
/* 1308 */ addiu  $at, $zero, 0x5
.L130C:
/* 130C */ bnel   $v0, $at, .L1408
/* 1310 */ addiu  $at, $zero, 0x6
/* 1314 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 1318 */ addiu  $a0, $s0, 0xC
/* 131C */ lw     $a1, 0x290($s1)
/* 1320 */ jalr   $t9
/* 1324 */ sw     $a0, 0x2C($sp)
/* 1328 */ lw     $gp, 0x20($sp)
/* 132C */ swc1   $f0, 0x40($sp)
/* 1330 */ lwc1   $f6, 0x24($s0)
/* 1334 */ lw     $v1, GOT_D_8008C958($gp)
/* 1338 */ lwc1   $f10, 0x28($s0)
/* 133C */ lw     $t9, GOT_objMove($gp)
/* 1340 */ lwc1   $f2, 0x0($v1)
/* 1344 */ or     $a0, $s0, $zero
/* 1348 */ mul.s  $f8, $f6, $f2
/* 134C */ lwc1   $f6, 0x2C($s0)
/* 1350 */ mul.s  $f4, $f10, $f2
/* 1354 */ mfc1   $a1, $f8
/* 1358 */ mul.s  $f8, $f6, $f2
/* 135C */ mfc1   $a2, $f4
/* 1360 */ mfc1   $a3, $f8
/* 1364 */ jalr   $t9
/* 1368 */ nop
/* 136C */ lw     $gp, 0x20($sp)
/* 1370 */ lw     $a0, 0x2C($sp)
/* 1374 */ lw     $a1, 0x290($s1)
/* 1378 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 137C */ jalr   $t9
/* 1380 */ nop
/* 1384 */ lwc1   $f10, 0x40($sp)
/* 1388 */ lw     $gp, 0x20($sp)
/* 138C */ c.lt.s $f10, $f0
/* 1390 */ nop
/* 1394 */ bc1fl  .L1508
/* 1398 */ lw     $ra, 0x24($sp)
/* 139C */ lw     $t6, 0x290($s1)
/* 13A0 */ lwc1   $f0, 0xC($s0)
/* 13A4 */ lui    $at, 0x3F00
/* 13A8 */ lwc1   $f4, 0x0($t6)
/* 13AC */ mtc1   $at, $f14
/* 13B0 */ lwc1   $f12, 0x10($s0)
/* 13B4 */ sub.s  $f6, $f4, $f0
/* 13B8 */ lwc1   $f2, 0x14($s0)
/* 13BC */ addiu  $t0, $zero, 0x6
/* 13C0 */ mul.s  $f8, $f6, $f14
/* 13C4 */ add.s  $f10, $f0, $f8
/* 13C8 */ swc1   $f10, 0xC($s0)
/* 13CC */ lw     $t7, 0x290($s1)
/* 13D0 */ lwc1   $f4, 0x4($t7)
/* 13D4 */ sub.s  $f6, $f4, $f12
/* 13D8 */ mul.s  $f8, $f6, $f14
/* 13DC */ add.s  $f10, $f12, $f8
/* 13E0 */ swc1   $f10, 0x10($s0)
/* 13E4 */ lw     $t8, 0x290($s1)
/* 13E8 */ lwc1   $f4, 0x8($t8)
/* 13EC */ sub.s  $f6, $f4, $f2
/* 13F0 */ mul.s  $f8, $f6, $f14
/* 13F4 */ add.s  $f10, $f2, $f8
/* 13F8 */ swc1   $f10, 0x14($s0)
/* 13FC */ b      .L1504
/* 1400 */ sb     $t0, 0x270($s1)
/* 1404 */ addiu  $at, $zero, 0x6
.L1408:
/* 1408 */ bnel   $v0, $at, .L14C8
/* 140C */ mtc1   $zero, $f2
/* 1410 */ lw     $v1, GOT_D_8008C958($gp)
/* 1414 */ or     $v0, $zero, $zero
/* 1418 */ lwc1   $f4, 0x0($v1)
/* 141C */ trunc.w.s $f6, $f4
/* 1420 */ mfc1   $t1, $f6
/* 1424 */ nop
/* 1428 */ blez   $t1, .L146C
/* 142C */ nop
/* 1430 */ lw     $at, GOT_ro($gp)
/* 1434 */ lwc1   $f0, %lo(ro_14)($at)
/* 1438 */ lwc1   $f8, 0x8($s0)
.L143C:
/* 143C */ addiu  $v0, $v0, 0x1
/* 1440 */ andi   $t2, $v0, 0xFFFF
/* 1444 */ mul.s  $f10, $f8, $f0
/* 1448 */ or     $v0, $t2, $zero
/* 144C */ swc1   $f10, 0x8($s0)
/* 1450 */ lwc1   $f4, 0x0($v1)
/* 1454 */ trunc.w.s $f6, $f4
/* 1458 */ mfc1   $t4, $f6
/* 145C */ nop
/* 1460 */ slt    $at, $t2, $t4
/* 1464 */ bnel   $at, $zero, .L143C
/* 1468 */ lwc1   $f8, 0x8($s0)
.L146C:
/* 146C */ lw     $at, GOT_ro($gp)
/* 1470 */ lwc1   $f8, 0x8($s0)
/* 1474 */ lwc1   $f10, %lo(ro_18)($at)
/* 1478 */ c.lt.s $f8, $f10
/* 147C */ nop
/* 1480 */ bc1fl  .L14A0
/* 1484 */ lw     $t5, 0x290($s1)
/* 1488 */ lw     $t9, GOT_objFreeObject($gp)
/* 148C */ or     $a0, $s0, $zero
/* 1490 */ jalr   $t9
/* 1494 */ nop
/* 1498 */ lw     $gp, 0x20($sp)
/* 149C */ lw     $t5, 0x290($s1)
.L14A0:
/* 14A0 */ lwc1   $f4, 0x0($t5)
/* 14A4 */ swc1   $f4, 0xC($s0)
/* 14A8 */ lw     $t6, 0x290($s1)
/* 14AC */ lwc1   $f6, 0x4($t6)
/* 14B0 */ swc1   $f6, 0x10($s0)
/* 14B4 */ lw     $t7, 0x290($s1)
/* 14B8 */ lwc1   $f8, 0x8($t7)
/* 14BC */ b      .L1504
/* 14C0 */ swc1   $f8, 0x14($s0)
/* 14C4 */ mtc1   $zero, $f2
.L14C8:
/* 14C8 */ lwc1   $f0, 0x268($s1)
/* 14CC */ c.le.s $f0, $f2
/* 14D0 */ nop
/* 14D4 */ bc1f   .L14F4
/* 14D8 */ nop
/* 14DC */ lw     $t9, GOT_objFreeObject($gp)
/* 14E0 */ or     $a0, $s0, $zero
/* 14E4 */ jalr   $t9
/* 14E8 */ nop
/* 14EC */ b      .L1504
/* 14F0 */ lw     $gp, 0x20($sp)
.L14F4:
/* 14F4 */ lw     $v1, GOT_D_8008C958($gp)
/* 14F8 */ lwc1   $f10, 0x0($v1)
/* 14FC */ sub.s  $f4, $f0, $f10
/* 1500 */ swc1   $f4, 0x268($s1)
.L1504:
/* 1504 */ lw     $ra, 0x24($sp)
.L1508:
/* 1508 */ lw     $s0, 0x18($sp)
/* 150C */ lw     $s1, 0x1C($sp)
/* 1510 */ jr     $ra
/* 1514 */ addiu  $sp, $sp, 0x70

# export 2
glabel Tumbleweed_update
/* 1518 */ sw     $a0, 0x0($sp)
/* 151C */ jr     $ra
/* 1520 */ nop

# export 3
glabel Tumbleweed_print
/* 1524 */ lui    $gp, 0x0
/* 1528 */ ori    $gp, $gp, 0x0
/* 152C */ nop
/* 1530 */ addiu  $sp, $sp, -0x28
/* 1534 */ sw     $ra, 0x24($sp)
/* 1538 */ sw     $gp, 0x20($sp)
/* 153C */ lb     $t6, 0x3F($sp)
/* 1540 */ lw     $t7, 0x38($sp)
/* 1544 */ lui    $at, 0x3F80
/* 1548 */ blezl  $t6, .L156C
/* 154C */ lw     $ra, 0x24($sp)
/* 1550 */ lw     $t9, GOT_objDrawModel($gp)
/* 1554 */ mtc1   $at, $f18
/* 1558 */ sw     $t7, 0x10($sp)
/* 155C */ jalr   $t9
/* 1560 */ swc1   $f18, 0x14($sp)
/* 1564 */ lw     $gp, 0x20($sp)
/* 1568 */ lw     $ra, 0x24($sp)
.L156C:
/* 156C */ addiu  $sp, $sp, 0x28
/* 1570 */ jr     $ra
/* 1574 */ nop

# export 4
glabel Tumbleweed_free
/* 1578 */ lui    $gp, 0x0
/* 157C */ ori    $gp, $gp, 0x0
/* 1580 */ nop
/* 1584 */ addiu  $sp, $sp, -0x48
/* 1588 */ sw     $s2, 0x1C($sp)
/* 158C */ or     $s2, $a0, $zero
/* 1590 */ sw     $ra, 0x24($sp)
/* 1594 */ sw     $gp, 0x20($sp)
/* 1598 */ sw     $s1, 0x18($sp)
/* 159C */ sw     $s0, 0x14($sp)
/* 15A0 */ sw     $a1, 0x4C($sp)
/* 15A4 */ lw     $t6, 0xB8($s2)
/* 15A8 */ addiu  $at, $zero, 0x39D
/* 15AC */ sw     $t6, 0x44($sp)
/* 15B0 */ lh     $v0, 0x46($s2)
/* 15B4 */ beq    $v0, $at, .L15F0
/* 15B8 */ addiu  $at, $zero, 0x3FB
/* 15BC */ beq    $v0, $at, .L15F8
/* 15C0 */ addiu  $at, $zero, 0x40A
/* 15C4 */ beq    $v0, $at, .L15F0
/* 15C8 */ addiu  $at, $zero, 0x40B
/* 15CC */ beq    $v0, $at, .L15F8
/* 15D0 */ addiu  $at, $zero, 0x4BA
/* 15D4 */ beq    $v0, $at, .L1600
/* 15D8 */ addiu  $s1, $zero, 0x4B9
/* 15DC */ addiu  $at, $zero, 0x4BB
/* 15E0 */ beq    $v0, $at, .L1600
/* 15E4 */ nop
/* 15E8 */ b      .L1600
/* 15EC */ lw     $s1, 0x34($sp)
.L15F0:
/* 15F0 */ b      .L1600
/* 15F4 */ addiu  $s1, $zero, 0x28D
.L15F8:
/* 15F8 */ b      .L1600
/* 15FC */ addiu  $s1, $zero, 0x3FD
.L1600:
/* 1600 */ lw     $t9, GOT_objGetList($gp)
/* 1604 */ addiu  $a0, $sp, 0x3C
/* 1608 */ addiu  $a1, $sp, 0x38
/* 160C */ jalr   $t9
/* 1610 */ nop
/* 1614 */ lw     $v1, 0x3C($sp)
/* 1618 */ lw     $t7, 0x38($sp)
/* 161C */ lw     $gp, 0x20($sp)
/* 1620 */ or     $s0, $v0, $zero
/* 1624 */ slt    $at, $v1, $t7
/* 1628 */ beql   $at, $zero, .L1684
/* 162C */ lw     $v0, 0x44($sp)
.L1630:
/* 1630 */ lw     $t8, 0x3C($sp)
/* 1634 */ sll    $t9, $t8, 2
/* 1638 */ addu   $t0, $s0, $t9
/* 163C */ lw     $a0, 0x0($t0)
/* 1640 */ lh     $t1, 0x46($a0)
/* 1644 */ bnel   $s1, $t1, .L166C
/* 1648 */ lw     $v1, 0x3C($sp)
/* 164C */ lw     $t2, 0x68($a0)
/* 1650 */ or     $a1, $s2, $zero
/* 1654 */ lw     $t3, 0x0($t2)
/* 1658 */ lw     $t9, 0x20($t3)
/* 165C */ jalr   $t9
/* 1660 */ nop
/* 1664 */ lw     $gp, 0x20($sp)
/* 1668 */ lw     $v1, 0x3C($sp)
.L166C:
/* 166C */ lw     $t4, 0x38($sp)
/* 1670 */ addiu  $v1, $v1, 0x1
/* 1674 */ slt    $at, $v1, $t4
/* 1678 */ bnez   $at, .L1630
/* 167C */ sw     $v1, 0x3C($sp)
/* 1680 */ lw     $v0, 0x44($sp)
.L1684:
/* 1684 */ lw     $t5, 0x27C($v0)
/* 1688 */ beqz   $t5, .L16B0
/* 168C */ nop
/* 1690 */ lw     $t9, GOT_bitTableSet($gp)
/* 1694 */ lh     $a0, 0x284($v0)
/* 1698 */ addiu  $a1, $zero, 0x1
/* 169C */ jalr   $t9
/* 16A0 */ nop
/* 16A4 */ lw     $t6, 0x44($sp)
/* 16A8 */ lw     $gp, 0x20($sp)
/* 16AC */ sw     $zero, 0x27C($t6)
.L16B0:
/* 16B0 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 16B4 */ or     $a0, $s2, $zero
/* 16B8 */ addiu  $a1, $zero, 0x4
/* 16BC */ jalr   $t9
/* 16C0 */ nop
/* 16C4 */ lw     $gp, 0x20($sp)
/* 16C8 */ or     $a0, $s2, $zero
/* 16CC */ addiu  $a1, $zero, 0x33
/* 16D0 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 16D4 */ jalr   $t9
/* 16D8 */ nop
/* 16DC */ lw     $gp, 0x20($sp)
/* 16E0 */ lw     $ra, 0x24($sp)
/* 16E4 */ lw     $s0, 0x14($sp)
/* 16E8 */ lw     $s1, 0x18($sp)
/* 16EC */ lw     $s2, 0x1C($sp)
/* 16F0 */ jr     $ra
/* 16F4 */ addiu  $sp, $sp, 0x48

# export 5
glabel Tumbleweed_getModelFlags
/* 16F8 */ sw     $a0, 0x0($sp)
/* 16FC */ or     $v0, $zero, $zero
/* 1700 */ jr     $ra
/* 1704 */ nop

# export 6
glabel Tumbleweed_getStateSize
/* 1708 */ sw     $a0, 0x0($sp)
/* 170C */ sw     $a1, 0x4($sp)
/* 1710 */ addiu  $v0, $zero, 0x29C
/* 1714 */ jr     $ra
/* 1718 */ nop

# returns field 0x270: 0 grows, 1 hangs, 2 rolls, 3 twig, 4 ends, 5 is pulled, 6 shrinks
# export 7
glabel Tumbleweed_getState
/* 171C */ lw     $v1, 0xB8($a0)
/* 1720 */ lbu    $v0, 0x270($v1)
/* 1724 */ jr     $ra
/* 1728 */ nop

# stores the x and z to which it rolls back
# export 8
glabel Tumbleweed_setHome
/* 172C */ mtc1   $a1, $f12
/* 1730 */ mtc1   $a2, $f14
/* 1734 */ nop
/* 1738 */ lw     $v0, 0xB8($a0)
/* 173C */ swc1   $f12, 0x288($v0)
/* 1740 */ swc1   $f14, 0x28C($v0)
/* 1744 */ jr     $ra
/* 1748 */ nop

# state 1: lets go of the bush and starts to roll
# export 9
glabel Tumbleweed_shakeOff
/* 174C */ lui    $gp, 0x0
/* 1750 */ ori    $gp, $gp, 0x0
/* 1754 */ nop
/* 1758 */ addiu  $sp, $sp, -0x28
/* 175C */ sw     $ra, 0x1C($sp)
/* 1760 */ sw     $gp, 0x18($sp)
/* 1764 */ lw     $v0, 0xB8($a0)
/* 1768 */ addiu  $at, $zero, 0x1
/* 176C */ lbu    $t6, 0x270($v0)
/* 1770 */ bnel   $t6, $at, .L17B4
/* 1774 */ lw     $ra, 0x1C($sp)
/* 1778 */ lw     $t9, GOT_objHitsOn($gp)
/* 177C */ sw     $v0, 0x24($sp)
/* 1780 */ sw     $a0, 0x28($sp)
/* 1784 */ jalr   $t9
/* 1788 */ nop
/* 178C */ lw     $v0, 0x24($sp)
/* 1790 */ lw     $a0, 0x28($sp)
/* 1794 */ lw     $gp, 0x18($sp)
/* 1798 */ addiu  $t7, $zero, 0x2
/* 179C */ sb     $t7, 0x270($v0)
/* 17A0 */ lbu    $t8, 0xAF($a0)
/* 17A4 */ addiu  $at, $zero, -0x9
/* 17A8 */ and    $t9, $t8, $at
/* 17AC */ sb     $t9, 0xAF($a0)
/* 17B0 */ lw     $ra, 0x1C($sp)
.L17B4:
/* 17B4 */ addiu  $sp, $sp, 0x28
/* 17B8 */ jr     $ra
/* 17BC */ nop

# speed that brings it to a point in 50 ticks; state 5
# export 10
glabel Tumbleweed_pullTo
/* 17C0 */ lui    $gp, 0x0
/* 17C4 */ ori    $gp, $gp, 0x0
/* 17C8 */ nop
/* 17CC */ lw     $at, GOT_ro($gp)
/* 17D0 */ lwc1   $f14, %lo(ro_1C)($at)
/* 17D4 */ lwc1   $f4, 0x0($a1)
/* 17D8 */ lwc1   $f6, 0xC($a0)
/* 17DC */ lwc1   $f8, 0x4($a1)
/* 17E0 */ lwc1   $f10, 0x10($a0)
/* 17E4 */ sub.s  $f0, $f4, $f6
/* 17E8 */ lwc1   $f16, 0x8($a1)
/* 17EC */ lwc1   $f18, 0x14($a0)
/* 17F0 */ sub.s  $f2, $f8, $f10
/* 17F4 */ mul.s  $f4, $f0, $f14
/* 17F8 */ lw     $v0, 0xB8($a0)
/* 17FC */ sub.s  $f12, $f16, $f18
/* 1800 */ mul.s  $f6, $f2, $f14
/* 1804 */ addiu  $t6, $zero, 0x5
/* 1808 */ mul.s  $f8, $f12, $f14
/* 180C */ swc1   $f4, 0x24($a0)
/* 1810 */ swc1   $f6, 0x28($a0)
/* 1814 */ swc1   $f8, 0x2C($a0)
/* 1818 */ sb     $t6, 0x270($v0)
/* 181C */ sw     $a1, 0x290($v0)
/* 1820 */ jr     $ra
/* 1824 */ nop

# returns if its state is 5
# export 11
glabel Tumbleweed_isPulled
/* 1828 */ lw     $v1, 0xB8($a0)
/* 182C */ lbu    $v0, 0x270($v1)
/* 1830 */ xori   $t6, $v0, 0x5
/* 1834 */ sltiu  $v0, $t6, 0x1
/* 1838 */ jr     $ra
/* 183C */ nop

# stores an object to which it rolls
# export 12
glabel Tumbleweed_setTarget
/* 1840 */ lw     $v0, 0xB8($a0)
/* 1844 */ sw     $a1, 0x280($v0)
/* 1848 */ jr     $ra
/* 184C */ nop

# limits speed, moves and spins it, gravity, bounces from the ground with sound by height
glabel Tumbleweed_rollAndBounce
/* 1850 */ lui    $gp, 0x0
/* 1854 */ ori    $gp, $gp, 0x0
/* 1858 */ nop
/* 185C */ addiu  $sp, $sp, -0x58
/* 1860 */ sw     $s0, 0x24($sp)
/* 1864 */ or     $s0, $a0, $zero
/* 1868 */ sw     $ra, 0x2C($sp)
/* 186C */ sw     $gp, 0x28($sp)
/* 1870 */ sw     $a1, 0x5C($sp)
/* 1874 */ sw     $zero, 0x48($sp)
/* 1878 */ lw     $at, GOT_ro($gp)
/* 187C */ lw     $t9, GOT_hitTrackGetHeights($gp)
/* 1880 */ lw     $a3, 0x14($s0)
/* 1884 */ lw     $a2, 0x10($s0)
/* 1888 */ lw     $a1, 0xC($s0)
/* 188C */ lwc1   $f2, %lo(ro_20)($at)
/* 1890 */ addiu  $t6, $sp, 0x48
/* 1894 */ sw     $t6, 0x10($sp)
/* 1898 */ sw     $zero, 0x18($sp)
/* 189C */ sw     $zero, 0x14($sp)
/* 18A0 */ or     $a0, $s0, $zero
/* 18A4 */ jalr   $t9
/* 18A8 */ swc1   $f2, 0x44($sp)
/* 18AC */ lw     $gp, 0x28($sp)
/* 18B0 */ lw     $a2, 0x5C($sp)
/* 18B4 */ lwc1   $f2, 0x44($sp)
/* 18B8 */ or     $a0, $v0, $zero
/* 18BC */ or     $v1, $zero, $zero
/* 18C0 */ blez   $v0, .L1930
/* 18C4 */ or     $a1, $zero, $zero
/* 18C8 */ lui    $at, 0xBF80
/* 18CC */ mtc1   $at, $f16
/* 18D0 */ lui    $at, 0x4120
/* 18D4 */ mtc1   $at, $f12
/* 18D8 */ mtc1   $zero, $f18
/* 18DC */ lwc1   $f14, 0x10($s0)
/* 18E0 */ lw     $v0, 0x48($sp)
.L18E4:
/* 18E4 */ lw     $t7, 0x0($v0)
/* 18E8 */ lwc1   $f4, 0x0($t7)
/* 18EC */ sub.s  $f0, $f14, $f4
/* 18F0 */ c.lt.s $f0, $f18
/* 18F4 */ nop
/* 18F8 */ bc1fl  .L190C
/* 18FC */ c.lt.s $f0, $f2
/* 1900 */ mul.s  $f6, $f0, $f16
/* 1904 */ add.s  $f0, $f6, $f12
/* 1908 */ c.lt.s $f0, $f2
.L190C:
/* 190C */ nop
/* 1910 */ bc1fl  .L1924
/* 1914 */ addiu  $v1, $v1, 0x1
/* 1918 */ or     $a1, $v1, $zero
/* 191C */ mov.s  $f2, $f0
/* 1920 */ addiu  $v1, $v1, 0x1
.L1924:
/* 1924 */ slt    $at, $v1, $a0
/* 1928 */ bnez   $at, .L18E4
/* 192C */ addiu  $v0, $v0, 0x4
.L1930:
/* 1930 */ lui    $at, 0x3F80
/* 1934 */ mtc1   $at, $f12
/* 1938 */ lwc1   $f0, 0x24($s0)
/* 193C */ lui    $at, 0xBF80
/* 1940 */ mtc1   $at, $f16
/* 1944 */ c.lt.s $f12, $f0
/* 1948 */ nop
/* 194C */ bc1fl  .L1960
/* 1950 */ c.lt.s $f0, $f16
/* 1954 */ b      .L1970
/* 1958 */ swc1   $f12, 0x24($s0)
/* 195C */ c.lt.s $f0, $f16
.L1960:
/* 1960 */ nop
/* 1964 */ bc1fl  .L1974
/* 1968 */ lh     $v0, 0x46($s0)
/* 196C */ swc1   $f16, 0x24($s0)
.L1970:
/* 1970 */ lh     $v0, 0x46($s0)
.L1974:
/* 1974 */ addiu  $at, $zero, 0x39D
/* 1978 */ beq    $v0, $at, .L1988
/* 197C */ addiu  $at, $zero, 0x40A
/* 1980 */ bnel   $v0, $at, .L19C0
/* 1984 */ lui    $at, 0x3FC0
.L1988:
/* 1988 */ lwc1   $f0, 0x28($s0)
/* 198C */ c.lt.s $f12, $f0
/* 1990 */ nop
/* 1994 */ bc1fl  .L19A8
/* 1998 */ c.lt.s $f0, $f16
/* 199C */ b      .L1A00
/* 19A0 */ swc1   $f12, 0x28($s0)
/* 19A4 */ c.lt.s $f0, $f16
.L19A8:
/* 19A8 */ nop
/* 19AC */ bc1fl  .L1A04
/* 19B0 */ lwc1   $f2, 0x2C($s0)
/* 19B4 */ b      .L1A00
/* 19B8 */ swc1   $f16, 0x28($s0)
/* 19BC */ lui    $at, 0x3FC0
.L19C0:
/* 19C0 */ mtc1   $at, $f2
/* 19C4 */ lwc1   $f0, 0x28($s0)
/* 19C8 */ lui    $at, 0xBFC0
/* 19CC */ c.lt.s $f2, $f0
/* 19D0 */ nop
/* 19D4 */ bc1fl  .L19E8
/* 19D8 */ mtc1   $at, $f2
/* 19DC */ b      .L1A00
/* 19E0 */ swc1   $f2, 0x28($s0)
/* 19E4 */ mtc1   $at, $f2
.L19E8:
/* 19E8 */ nop
/* 19EC */ c.lt.s $f0, $f2
/* 19F0 */ nop
/* 19F4 */ bc1fl  .L1A04
/* 19F8 */ lwc1   $f2, 0x2C($s0)
/* 19FC */ swc1   $f2, 0x28($s0)
.L1A00:
/* 1A00 */ lwc1   $f2, 0x2C($s0)
.L1A04:
/* 1A04 */ c.lt.s $f12, $f2
/* 1A08 */ nop
/* 1A0C */ bc1fl  .L1A24
/* 1A10 */ c.lt.s $f2, $f16
/* 1A14 */ swc1   $f12, 0x2C($s0)
/* 1A18 */ b      .L1A38
/* 1A1C */ lwc1   $f2, 0x2C($s0)
/* 1A20 */ c.lt.s $f2, $f16
.L1A24:
/* 1A24 */ nop
/* 1A28 */ bc1f   .L1A38
/* 1A2C */ nop
/* 1A30 */ swc1   $f16, 0x2C($s0)
/* 1A34 */ lwc1   $f2, 0x2C($s0)
.L1A38:
/* 1A38 */ lw     $v0, GOT_D_8008C958($gp)
/* 1A3C */ lwc1   $f8, 0x24($s0)
/* 1A40 */ lwc1   $f6, 0xC($s0)
/* 1A44 */ lwc1   $f10, 0x0($v0)
/* 1A48 */ lwc1   $f0, 0x28($s0)
/* 1A4C */ lh     $t9, 0x4($s0)
/* 1A50 */ mul.s  $f4, $f8, $f10
/* 1A54 */ lwc1   $f10, 0x10($s0)
/* 1A58 */ lh     $t3, 0x2($s0)
/* 1A5C */ lh     $t7, 0x0($s0)
/* 1A60 */ add.s  $f8, $f6, $f4
/* 1A64 */ swc1   $f8, 0xC($s0)
/* 1A68 */ lwc1   $f6, 0x0($v0)
/* 1A6C */ mul.s  $f4, $f0, $f6
/* 1A70 */ lwc1   $f6, 0x14($s0)
/* 1A74 */ add.s  $f8, $f10, $f4
/* 1A78 */ swc1   $f8, 0x10($s0)
/* 1A7C */ lwc1   $f10, 0x0($v0)
/* 1A80 */ mul.s  $f4, $f2, $f10
/* 1A84 */ add.s  $f8, $f6, $f4
/* 1A88 */ swc1   $f8, 0x14($s0)
/* 1A8C */ lh     $t8, 0x274($a2)
/* 1A90 */ lwc1   $f4, 0x0($v0)
/* 1A94 */ mtc1   $t8, $f10
/* 1A98 */ nop
/* 1A9C */ cvt.s.w $f6, $f10
/* 1AA0 */ mtc1   $t9, $f10
/* 1AA4 */ mul.s  $f8, $f6, $f4
/* 1AA8 */ cvt.s.w $f6, $f10
/* 1AAC */ add.s  $f4, $f6, $f8
/* 1AB0 */ trunc.w.s $f10, $f4
/* 1AB4 */ mfc1   $t1, $f10
/* 1AB8 */ nop
/* 1ABC */ sh     $t1, 0x4($s0)
/* 1AC0 */ lh     $t2, 0x276($a2)
/* 1AC4 */ lwc1   $f4, 0x0($v0)
/* 1AC8 */ sll    $t1, $a1, 2
/* 1ACC */ mtc1   $t2, $f6
/* 1AD0 */ nop
/* 1AD4 */ cvt.s.w $f8, $f6
/* 1AD8 */ mtc1   $t3, $f6
/* 1ADC */ mul.s  $f10, $f8, $f4
/* 1AE0 */ cvt.s.w $f8, $f6
/* 1AE4 */ add.s  $f4, $f8, $f10
/* 1AE8 */ trunc.w.s $f6, $f4
/* 1AEC */ mfc1   $t5, $f6
/* 1AF0 */ nop
/* 1AF4 */ sh     $t5, 0x2($s0)
/* 1AF8 */ lh     $t6, 0x278($a2)
/* 1AFC */ lwc1   $f4, 0x0($v0)
/* 1B00 */ mtc1   $t6, $f8
/* 1B04 */ nop
/* 1B08 */ cvt.s.w $f10, $f8
/* 1B0C */ mtc1   $t7, $f8
/* 1B10 */ mul.s  $f6, $f10, $f4
/* 1B14 */ cvt.s.w $f10, $f8
/* 1B18 */ add.s  $f4, $f10, $f6
/* 1B1C */ trunc.w.s $f8, $f4
/* 1B20 */ mfc1   $t9, $f8
/* 1B24 */ nop
/* 1B28 */ sh     $t9, 0x0($s0)
/* 1B2C */ lw     $t0, 0x48($sp)
/* 1B30 */ beqz   $t0, .L1D50
/* 1B34 */ addu   $t2, $t0, $t1
/* 1B38 */ lw     $t3, 0x0($t2)
/* 1B3C */ lui    $at, 0x40E0
/* 1B40 */ mtc1   $at, $f6
/* 1B44 */ lwc1   $f10, 0x0($t3)
/* 1B48 */ lwc1   $f4, 0x10($s0)
/* 1B4C */ add.s  $f2, $f10, $f6
/* 1B50 */ c.lt.s $f2, $f4
/* 1B54 */ nop
/* 1B58 */ bc1fl  .L1B78
/* 1B5C */ lh     $v0, 0x46($s0)
/* 1B60 */ lw     $at, GOT_ro($gp)
/* 1B64 */ lwc1   $f8, %lo(ro_24)($at)
/* 1B68 */ add.s  $f10, $f0, $f8
/* 1B6C */ b      .L1D50
/* 1B70 */ swc1   $f10, 0x28($s0)
/* 1B74 */ lh     $v0, 0x46($s0)
.L1B78:
/* 1B78 */ addiu  $at, $zero, 0x3FB
/* 1B7C */ swc1   $f2, 0x10($s0)
/* 1B80 */ beq    $v0, $at, .L1B90
/* 1B84 */ addiu  $at, $zero, 0x40B
/* 1B88 */ bne    $v0, $at, .L1C04
/* 1B8C */ nop
.L1B90:
/* 1B90 */ lw     $t9, GOT_mathRnd($gp)
/* 1B94 */ addiu  $a0, $zero, 0x8C
/* 1B98 */ addiu  $a1, $zero, 0xB4
/* 1B9C */ jalr   $t9
/* 1BA0 */ nop
/* 1BA4 */ lw     $a2, 0x5C($sp)
/* 1BA8 */ mtc1   $v0, $f10
/* 1BAC */ mtc1   $zero, $f18
/* 1BB0 */ lhu    $t4, 0x260($a2)
/* 1BB4 */ lw     $gp, 0x28($sp)
/* 1BB8 */ lui    $at, 0x4F80
/* 1BBC */ mtc1   $t4, $f6
/* 1BC0 */ nop
/* 1BC4 */ cvt.s.w $f4, $f6
/* 1BC8 */ bgez   $t4, .L1BDC
/* 1BCC */ cvt.s.w $f6, $f10
/* 1BD0 */ mtc1   $at, $f8
/* 1BD4 */ nop
/* 1BD8 */ add.s  $f4, $f4, $f8
.L1BDC:
/* 1BDC */ div.s  $f8, $f4, $f6
/* 1BE0 */ lw     $at, GOT_ro($gp)
/* 1BE4 */ lwc1   $f10, 0x28($s0)
/* 1BE8 */ lwc1   $f4, %lo(ro_28)($at)
/* 1BEC */ mul.s  $f6, $f10, $f4
/* 1BF0 */ nop
/* 1BF4 */ mul.s  $f10, $f8, $f6
/* 1BF8 */ sub.s  $f4, $f18, $f10
/* 1BFC */ b      .L1C74
/* 1C00 */ swc1   $f4, 0x28($s0)
.L1C04:
/* 1C04 */ lw     $t9, GOT_mathRnd($gp)
/* 1C08 */ addiu  $a0, $zero, 0x14
/* 1C0C */ addiu  $a1, $zero, 0x28
/* 1C10 */ jalr   $t9
/* 1C14 */ nop
/* 1C18 */ lw     $a2, 0x5C($sp)
/* 1C1C */ mtc1   $v0, $f4
/* 1C20 */ mtc1   $zero, $f18
/* 1C24 */ lhu    $t5, 0x260($a2)
/* 1C28 */ lw     $gp, 0x28($sp)
/* 1C2C */ lui    $at, 0x4F80
/* 1C30 */ mtc1   $t5, $f8
/* 1C34 */ nop
/* 1C38 */ cvt.s.w $f6, $f8
/* 1C3C */ bgez   $t5, .L1C50
/* 1C40 */ cvt.s.w $f8, $f4
/* 1C44 */ mtc1   $at, $f10
/* 1C48 */ nop
/* 1C4C */ add.s  $f6, $f6, $f10
.L1C50:
/* 1C50 */ div.s  $f10, $f6, $f8
/* 1C54 */ lw     $at, GOT_ro($gp)
/* 1C58 */ lwc1   $f4, 0x28($s0)
/* 1C5C */ lwc1   $f6, %lo(ro_2C)($at)
/* 1C60 */ mul.s  $f8, $f4, $f6
/* 1C64 */ nop
/* 1C68 */ mul.s  $f4, $f10, $f8
/* 1C6C */ sub.s  $f6, $f18, $f4
/* 1C70 */ swc1   $f6, 0x28($s0)
.L1C74:
/* 1C74 */ lui    $at, 0x4200
/* 1C78 */ mtc1   $at, $f8
/* 1C7C */ lwc1   $f10, 0x28($s0)
/* 1C80 */ mul.s  $f4, $f10, $f8
/* 1C84 */ trunc.w.s $f6, $f4
/* 1C88 */ mfc1   $v0, $f6
/* 1C8C */ nop
/* 1C90 */ slti   $at, $v0, 0x80
/* 1C94 */ bnel   $at, $zero, .L1CA4
/* 1C98 */ slti   $at, $v0, 0x11
/* 1C9C */ addiu  $v0, $zero, 0x7F
/* 1CA0 */ slti   $at, $v0, 0x11
.L1CA4:
/* 1CA4 */ bnez   $at, .L1D50
/* 1CA8 */ andi   $a2, $v0, 0xFF
/* 1CAC */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 1CB0 */ sw     $zero, 0x10($sp)
/* 1CB4 */ sw     $zero, 0x14($sp)
/* 1CB8 */ lw     $t7, 0x0($t7)
/* 1CBC */ sw     $zero, 0x18($sp)
/* 1CC0 */ sw     $a2, 0x34($sp)
/* 1CC4 */ lw     $t8, 0x0($t7)
/* 1CC8 */ or     $a0, $s0, $zero
/* 1CCC */ addiu  $a1, $zero, 0x5F6
/* 1CD0 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 1CD4 */ or     $a3, $zero, $zero
/* 1CD8 */ jalr   $t9
/* 1CDC */ nop
/* 1CE0 */ lw     $gp, 0x28($sp)
/* 1CE4 */ or     $a0, $zero, $zero
/* 1CE8 */ addiu  $a1, $zero, 0x5
/* 1CEC */ lw     $t9, GOT_mathRnd($gp)
/* 1CF0 */ jalr   $t9
/* 1CF4 */ nop
/* 1CF8 */ bnez   $v0, .L1D50
/* 1CFC */ lw     $gp, 0x28($sp)
/* 1D00 */ lw     $t9, GOT_mathRnd($gp)
/* 1D04 */ addiu  $a0, $zero, 0x614
/* 1D08 */ addiu  $a1, $zero, 0x615
/* 1D0C */ jalr   $t9
/* 1D10 */ nop
/* 1D14 */ lw     $gp, 0x28($sp)
/* 1D18 */ sw     $zero, 0x10($sp)
/* 1D1C */ sw     $zero, 0x14($sp)
/* 1D20 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 1D24 */ sw     $zero, 0x18($sp)
/* 1D28 */ or     $a0, $s0, $zero
/* 1D2C */ lw     $t0, 0x0($t0)
/* 1D30 */ andi   $a1, $v0, 0xFFFF
/* 1D34 */ lbu    $a2, 0x37($sp)
/* 1D38 */ lw     $t1, 0x0($t0)
/* 1D3C */ or     $a3, $zero, $zero
/* 1D40 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 1D44 */ jalr   $t9
/* 1D48 */ nop
/* 1D4C */ lw     $gp, 0x28($sp)
.L1D50:
/* 1D50 */ lw     $ra, 0x2C($sp)
/* 1D54 */ lw     $s0, 0x24($sp)
/* 1D58 */ addiu  $sp, $sp, 0x58
/* 1D5C */ jr     $ra
/* 1D60 */ nop

# twig: can be picked up, then keeps telling the player to hold it; returns 1 while not held
glabel Tumbleweed_updateTwig
/* 1D64 */ lui    $gp, 0x0
/* 1D68 */ ori    $gp, $gp, 0x0
/* 1D6C */ nop
/* 1D70 */ addiu  $sp, $sp, -0x50
/* 1D74 */ sw     $s1, 0x2C($sp)
/* 1D78 */ or     $s1, $a0, $zero
/* 1D7C */ sw     $ra, 0x34($sp)
/* 1D80 */ sw     $gp, 0x30($sp)
/* 1D84 */ sw     $s0, 0x28($sp)
/* 1D88 */ lw     $t9, GOT_objGetPlayer($gp)
/* 1D8C */ lw     $s0, 0xB8($s1)
/* 1D90 */ jalr   $t9
/* 1D94 */ nop
/* 1D98 */ sw     $v0, 0x48($sp)
/* 1D9C */ lbu    $t6, 0x298($s0)
/* 1DA0 */ lw     $gp, 0x30($sp)
/* 1DA4 */ bnez   $t6, .L1DEC
/* 1DA8 */ nop
/* 1DAC */ lw     $t9, GOT_text($gp)
/* 1DB0 */ or     $a0, $s1, $zero
/* 1DB4 */ addiu  $t9, $t9, %lo(Tumbleweed_checkPickup)
/* 1DB8 */ jalr   $t9
/* 1DBC */ nop
/* 1DC0 */ lw     $gp, 0x30($sp)
/* 1DC4 */ andi   $t7, $v0, 0xFF
/* 1DC8 */ beqz   $t7, .L1DD8
/* 1DCC */ sb     $v0, 0x298($s0)
/* 1DD0 */ addiu  $t8, $zero, 0x1
/* 1DD4 */ sb     $t8, 0x299($s0)
.L1DD8:
/* 1DD8 */ lbu    $t9, 0xAF($s1)
/* 1DDC */ addiu  $v0, $zero, 0x1
/* 1DE0 */ andi   $t0, $t9, 0xFFF7
/* 1DE4 */ b      .L1F8C
/* 1DE8 */ sb     $t0, 0xAF($s1)
.L1DEC:
/* 1DEC */ lw     $at, GOT_D_8008C958($gp)
/* 1DF0 */ lwc1   $f4, 0x26C($s0)
/* 1DF4 */ mtc1   $zero, $f16
/* 1DF8 */ lwc1   $f6, 0x0($at)
/* 1DFC */ sub.s  $f8, $f4, $f6
/* 1E00 */ swc1   $f8, 0x26C($s0)
/* 1E04 */ lwc1   $f10, 0x26C($s0)
/* 1E08 */ c.lt.s $f10, $f16
/* 1E0C */ nop
/* 1E10 */ bc1f   .L1EB8
/* 1E14 */ nop
/* 1E18 */ lw     $t9, GOT_mathRnd($gp)
/* 1E1C */ addiu  $a0, $zero, 0x78
/* 1E20 */ addiu  $a1, $zero, 0xF0
/* 1E24 */ jalr   $t9
/* 1E28 */ nop
/* 1E2C */ mtc1   $v0, $f18
/* 1E30 */ lw     $gp, 0x30($sp)
/* 1E34 */ addiu  $a0, $zero, 0x614
/* 1E38 */ cvt.s.w $f4, $f18
/* 1E3C */ addiu  $a1, $zero, 0x615
/* 1E40 */ swc1   $f4, 0x26C($s0)
/* 1E44 */ lw     $t9, GOT_mathRnd($gp)
/* 1E48 */ jalr   $t9
/* 1E4C */ nop
/* 1E50 */ lw     $gp, 0x30($sp)
/* 1E54 */ sw     $v0, 0x3C($sp)
/* 1E58 */ addiu  $a0, $zero, 0x5A
/* 1E5C */ lw     $t9, GOT_mathRnd($gp)
/* 1E60 */ addiu  $a1, $zero, 0x64
/* 1E64 */ jalr   $t9
/* 1E68 */ nop
/* 1E6C */ lw     $gp, 0x30($sp)
/* 1E70 */ sw     $zero, 0x10($sp)
/* 1E74 */ sw     $zero, 0x14($sp)
/* 1E78 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 1E7C */ sw     $zero, 0x18($sp)
/* 1E80 */ or     $a0, $s1, $zero
/* 1E84 */ lw     $t1, 0x0($t1)
/* 1E88 */ lhu    $a1, 0x3E($sp)
/* 1E8C */ andi   $a2, $v0, 0xFF
/* 1E90 */ lw     $t2, 0x0($t1)
/* 1E94 */ or     $a3, $zero, $zero
/* 1E98 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 1E9C */ jalr   $t9
/* 1EA0 */ nop
/* 1EA4 */ lw     $gp, 0x30($sp)
/* 1EA8 */ lw     $at, GOT_ro($gp)
/* 1EAC */ lwc1   $f6, %lo(ro_30)($at)
/* 1EB0 */ b      .L1EC4
/* 1EB4 */ swc1   $f6, 0x8($s1)
.L1EB8:
/* 1EB8 */ lw     $at, GOT_ro($gp)
/* 1EBC */ lwc1   $f8, %lo(ro_34)($at)
/* 1EC0 */ swc1   $f8, 0x8($s1)
.L1EC4:
/* 1EC4 */ lbu    $t3, 0xAF($s1)
/* 1EC8 */ mtc1   $zero, $f10
/* 1ECC */ or     $a0, $zero, $zero
/* 1ED0 */ ori    $t4, $t3, 0x8
/* 1ED4 */ sb     $t4, 0xAF($s1)
/* 1ED8 */ swc1   $f10, 0x268($s0)
/* 1EDC */ lw     $t9, GOT_joyGetPressed($gp)
/* 1EE0 */ jalr   $t9
/* 1EE4 */ nop
/* 1EE8 */ andi   $t5, $v0, 0x8000
/* 1EEC */ beqz   $t5, .L1F10
/* 1EF0 */ lw     $gp, 0x30($sp)
/* 1EF4 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 1EF8 */ or     $a0, $zero, $zero
/* 1EFC */ ori    $a1, $zero, 0x8000
/* 1F00 */ jalr   $t9
/* 1F04 */ nop
/* 1F08 */ lw     $gp, 0x30($sp)
/* 1F0C */ sb     $zero, 0x299($s0)
.L1F10:
/* 1F10 */ lw     $t6, 0xE0($s1)
/* 1F14 */ addiu  $at, $zero, 0x1
/* 1F18 */ addiu  $t7, $zero, 0x2
/* 1F1C */ bnel   $t6, $at, .L1F2C
/* 1F20 */ lbu    $t8, 0x298($s0)
/* 1F24 */ sb     $t7, 0x298($s0)
/* 1F28 */ lbu    $t8, 0x298($s0)
.L1F2C:
/* 1F2C */ addiu  $at, $zero, 0x2
/* 1F30 */ bnel   $t8, $at, .L1F50
/* 1F34 */ lbu    $t1, 0x299($s0)
/* 1F38 */ lw     $t0, 0xE0($s1)
/* 1F3C */ bnel   $t0, $zero, .L1F50
/* 1F40 */ lbu    $t1, 0x299($s0)
/* 1F44 */ sb     $zero, 0x298($s0)
/* 1F48 */ sb     $zero, 0x299($s0)
/* 1F4C */ lbu    $t1, 0x299($s0)
.L1F50:
/* 1F50 */ beql   $t1, $zero, .L1F8C
/* 1F54 */ or     $v0, $zero, $zero
/* 1F58 */ lh     $t2, 0x296($s0)
/* 1F5C */ lh     $t3, 0x294($s0)
/* 1F60 */ lui    $a1, 0x10
/* 1F64 */ sll    $t9, $t2, 16
/* 1F68 */ andi   $t4, $t3, 0xFFFF
/* 1F6C */ or     $a3, $t9, $t4
/* 1F70 */ lw     $t9, GOT_objSendMessage($gp)
/* 1F74 */ ori    $a1, $a1, 0x8
/* 1F78 */ lw     $a0, 0x48($sp)
/* 1F7C */ jalr   $t9
/* 1F80 */ or     $a2, $s1, $zero
/* 1F84 */ lw     $gp, 0x30($sp)
/* 1F88 */ or     $v0, $zero, $zero
.L1F8C:
/* 1F8C */ lw     $ra, 0x34($sp)
/* 1F90 */ lw     $s0, 0x28($sp)
/* 1F94 */ lw     $s1, 0x2C($sp)
/* 1F98 */ jr     $ra
/* 1F9C */ addiu  $sp, $sp, 0x50

# returns 1 when the player presses A at the twig
glabel Tumbleweed_checkPickup
/* 1FA0 */ lui    $gp, 0x0
/* 1FA4 */ ori    $gp, $gp, 0x0
/* 1FA8 */ nop
/* 1FAC */ addiu  $sp, $sp, -0x28
/* 1FB0 */ sw     $ra, 0x1C($sp)
/* 1FB4 */ sw     $gp, 0x18($sp)
/* 1FB8 */ lbu    $t6, 0xAF($a0)
/* 1FBC */ lw     $v0, 0xB8($a0)
/* 1FC0 */ or     $v1, $zero, $zero
/* 1FC4 */ andi   $t7, $t6, 0x1
/* 1FC8 */ beql   $t7, $zero, .L2028
/* 1FCC */ or     $v0, $v1, $zero
/* 1FD0 */ lw     $t8, 0xE0($a0)
/* 1FD4 */ bnel   $t8, $zero, .L2028
/* 1FD8 */ or     $v0, $v1, $zero
/* 1FDC */ sh     $zero, 0x294($v0)
/* 1FE0 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 1FE4 */ sw     $v0, 0x24($sp)
/* 1FE8 */ or     $a0, $zero, $zero
/* 1FEC */ jalr   $t9
/* 1FF0 */ ori    $a1, $zero, 0x8000
/* 1FF4 */ lw     $gp, 0x18($sp)
/* 1FF8 */ addiu  $a0, $zero, 0x78
/* 1FFC */ addiu  $a1, $zero, 0xF0
/* 2000 */ lw     $t9, GOT_mathRnd($gp)
/* 2004 */ jalr   $t9
/* 2008 */ nop
/* 200C */ mtc1   $v0, $f4
/* 2010 */ lw     $t9, 0x24($sp)
/* 2014 */ lw     $gp, 0x18($sp)
/* 2018 */ cvt.s.w $f6, $f4
/* 201C */ addiu  $v1, $zero, 0x1
/* 2020 */ swc1   $f6, 0x26C($t9)
/* 2024 */ or     $v0, $v1, $zero
.L2028:
/* 2028 */ lw     $ra, 0x1C($sp)
/* 202C */ addiu  $sp, $sp, 0x28
/* 2030 */ jr     $ra
/* 2034 */ nop

# creates the twig object of its kind at its place and angles
glabel Tumbleweed_createTwig
/* 2038 */ lui    $gp, 0x0
/* 203C */ ori    $gp, $gp, 0x0
/* 2040 */ nop
/* 2044 */ addiu  $sp, $sp, -0x30
/* 2048 */ sw     $s0, 0x1C($sp)
/* 204C */ or     $s0, $a0, $zero
/* 2050 */ sw     $ra, 0x24($sp)
/* 2054 */ sw     $gp, 0x20($sp)
/* 2058 */ lh     $v0, 0x46($s0)
/* 205C */ addiu  $at, $zero, 0x39D
/* 2060 */ beq    $v0, $at, .L2080
/* 2064 */ addiu  $at, $zero, 0x3FB
/* 2068 */ beq    $v0, $at, .L20A0
/* 206C */ addiu  $at, $zero, 0x4BA
/* 2070 */ beq    $v0, $at, .L20C0
/* 2074 */ nop
/* 2078 */ b      .L20DC
/* 207C */ lw     $a0, 0x2C($sp)
.L2080:
/* 2080 */ lw     $t9, GOT_objNewPlacement($gp)
/* 2084 */ addiu  $a0, $zero, 0x20
/* 2088 */ addiu  $a1, $zero, 0x40A
/* 208C */ jalr   $t9
/* 2090 */ nop
/* 2094 */ lw     $gp, 0x20($sp)
/* 2098 */ b      .L20DC
/* 209C */ or     $a0, $v0, $zero
.L20A0:
/* 20A0 */ lw     $t9, GOT_objNewPlacement($gp)
/* 20A4 */ addiu  $a0, $zero, 0x20
/* 20A8 */ addiu  $a1, $zero, 0x40B
/* 20AC */ jalr   $t9
/* 20B0 */ nop
/* 20B4 */ lw     $gp, 0x20($sp)
/* 20B8 */ b      .L20DC
/* 20BC */ or     $a0, $v0, $zero
.L20C0:
/* 20C0 */ lw     $t9, GOT_objNewPlacement($gp)
/* 20C4 */ addiu  $a0, $zero, 0x20
/* 20C8 */ addiu  $a1, $zero, 0x4BB
/* 20CC */ jalr   $t9
/* 20D0 */ nop
/* 20D4 */ lw     $gp, 0x20($sp)
/* 20D8 */ or     $a0, $v0, $zero
.L20DC:
/* 20DC */ lwc1   $f4, 0xC($s0)
/* 20E0 */ addiu  $t6, $zero, 0xFF
/* 20E4 */ addiu  $t7, $zero, 0x20
/* 20E8 */ swc1   $f4, 0x8($a0)
/* 20EC */ lwc1   $f6, 0x10($s0)
/* 20F0 */ addiu  $t8, $zero, 0x2
/* 20F4 */ lui    $at, 0x4280
/* 20F8 */ swc1   $f6, 0xC($a0)
/* 20FC */ lwc1   $f8, 0x14($s0)
/* 2100 */ sb     $t6, 0x7($a0)
/* 2104 */ sb     $t7, 0x4($a0)
/* 2108 */ sb     $t8, 0x5($a0)
/* 210C */ swc1   $f8, 0x10($a0)
/* 2110 */ lh     $t9, 0x4($s0)
/* 2114 */ mtc1   $at, $f10
/* 2118 */ addiu  $a1, $zero, 0x5
/* 211C */ sb     $t9, 0x18($a0)
/* 2120 */ lh     $t0, 0x2($s0)
/* 2124 */ addiu  $a3, $zero, -0x1
/* 2128 */ sb     $t0, 0x19($a0)
/* 212C */ lh     $t1, 0x0($s0)
/* 2130 */ sb     $zero, 0x1B($a0)
/* 2134 */ swc1   $f10, 0x1C($a0)
/* 2138 */ sb     $t1, 0x1A($a0)
/* 213C */ lw     $t9, GOT_objSetupObject($gp)
/* 2140 */ lw     $t2, 0x30($s0)
/* 2144 */ lb     $a2, 0xAC($s0)
/* 2148 */ jalr   $t9
/* 214C */ sw     $t2, 0x10($sp)
/* 2150 */ lw     $gp, 0x20($sp)
/* 2154 */ lw     $ra, 0x24($sp)
/* 2158 */ lw     $s0, 0x1C($sp)
/* 215C */ addiu  $sp, $sp, 0x30
/* 2160 */ jr     $ra
/* 2164 */ nop
/* 2168 */ nop
/* 216C */ nop

dll_rodata
ro_0:
    .word 0x3A83126F  # 0.001f
ro_4:
    .word 0x3F4CCCCD  # 0.8f
ro_8:
    .word 0x3F8CCCCD  # 1.1f
ro_C:
    .word 0x46EF4200  # 30625f
ro_10:
    .word 0x3F8CCCCD  # 1.1f
ro_14:
    .word 0x3F733333  # 0.95f
ro_18:
    .word 0x3C23D70A  # 0.01f
ro_1C:
    .word 0x3CA3D70A  # 0.02f
ro_20:
    .word 0x461C4000  # 10000f
ro_24:
    .word 0xBE2E147B  # -0.17f
ro_28:
    .word 0x3F4CCCCD  # 0.8f
ro_2C:
    .word 0x3F4CCCCD  # 0.8f
ro_30:
    .word 0x3E4CCCCD  # 0.2f
ro_34:
    .word 0x3E19999A  # 0.15f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_C:
    .word 0x41C80000  # 25f
