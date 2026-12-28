# DLL 615 (id 0x8196): WM_WallCrawler (objects: WM_WallCrawler, DR_BigSkeetla, DR_SmallSkeetla, Scorpion)
# text 0x1BB0, rodata 0x90, data 0x30, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   WM_WallCrawler_ctor
dll_dtor   WM_WallCrawler_dtor
dll_export WM_WallCrawler_setup  # 0
dll_export WM_WallCrawler_control  # 1
dll_export WM_WallCrawler_update  # 2
dll_export WM_WallCrawler_print  # 3
dll_export WM_WallCrawler_free  # 4
dll_export WM_WallCrawler_getModelFlags  # 5
dll_export WM_WallCrawler_getStateSize  # 6
dll_header_end

dll_got
got_import objAddToGroup, 0x10
got_import objAllocMessages, 0x14
got_import mathRnd, 0x18
got_import gDLL_objcollide, 0x1C
got_import objHitsOn, 0x20
got_import objHitsClearFlag40, 0x24
got_import objGetPlayer, 0x28
got_import objFindNearestInGroup, 0x2C
got_import bitTableGet, 0x30
got_import objSetAnim, 0x34
got_import gDLL_amsfx, 0x38
got_import D_8008C950, 0x3C
got_import objAdvanceAnim, 0x40
got_import bitTableSet, 0x44
got_import gDLL_partfx, 0x48
got_import objGetHit, 0x4C
got_import gDLL_newlfx, 0x50
got_import func_8002394C, 0x54
got_import vec3fDistance, 0x58
got_import D_8008C958, 0x5C
got_import sqrtf, 0x60
got_import hitTrackGetHeights, 0x64
got_import vec3fDistanceXZ, 0x68
got_import vec3fNormalise, 0x6C
got_import func_80060B20, 0x70
got_import objSendMessage, 0x74
got_import arctan2f, 0x78
got_import objAddHit, 0x7C
got_import objDrawModel, 0x80
got_import objRemoveFromGroup, 0x84
got_import vec3fRotate, 0x88
got_import func_800267A4, 0x8C
got_import objDelete, 0x90
got_import objListRemove, 0x94
dll_gp_relocs
    .word WM_WallCrawler_setup
    .word WM_WallCrawler_control
    .word WM_WallCrawler_update
    .word WM_WallCrawler_print
    .word WM_WallCrawler_free
    .word WM_WallCrawler_alignToSurface
    .word WM_WallCrawler_remove
dll_data_relocs
dll_got_end

dll_text

glabel WM_WallCrawler_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WM_WallCrawler_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WM_WallCrawler_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $s2, 0x24($sp)
/* 002C */ sw     $s1, 0x20($sp)
/* 0030 */ or     $s1, $a0, $zero
/* 0034 */ or     $s2, $a1, $zero
/* 0038 */ sw     $ra, 0x2C($sp)
/* 003C */ sw     $gp, 0x28($sp)
/* 0040 */ sw     $s0, 0x1C($sp)
/* 0044 */ sw     $a2, 0x38($sp)
/* 0048 */ lw     $t9, GOT_objAddToGroup($gp)
/* 004C */ lw     $s0, 0xB8($s1)
/* 0050 */ or     $a0, $s1, $zero
/* 0054 */ jalr   $t9
/* 0058 */ addiu  $a1, $zero, 0x4
/* 005C */ lb     $t6, 0x18($s2)
/* 0060 */ lw     $gp, 0x28($sp)
/* 0064 */ or     $a0, $s1, $zero
/* 0068 */ sll    $t7, $t6, 8
/* 006C */ sh     $t7, 0x0($s1)
/* 0070 */ lw     $t9, GOT_objAllocMessages($gp)
/* 0074 */ addiu  $a1, $zero, 0x2
/* 0078 */ jalr   $t9
/* 007C */ nop
/* 0080 */ lwc1   $f4, 0x8($s2)
/* 0084 */ lw     $gp, 0x28($sp)
/* 0088 */ addiu  $t6, $zero, 0x1
/* 008C */ swc1   $f4, 0x26C($s0)
/* 0090 */ lwc1   $f6, 0xC($s2)
/* 0094 */ lw     $t2, GOT_data($gp)
/* 0098 */ mtc1   $zero, $f4
/* 009C */ swc1   $f6, 0x270($s0)
/* 00A0 */ lwc1   $f8, 0x10($s2)
/* 00A4 */ addiu  $t2, $t2, %lo(data_0)
/* 00A8 */ swc1   $f8, 0x274($s0)
/* 00AC */ lh     $t8, 0x1A($s2)
/* 00B0 */ mtc1   $t8, $f10
/* 00B4 */ nop
/* 00B8 */ cvt.s.w $f16, $f10
/* 00BC */ swc1   $f16, 0x264($s0)
/* 00C0 */ lb     $t9, 0x19($s2)
/* 00C4 */ andi   $t0, $t9, 0xFF
/* 00C8 */ sll    $t1, $t0, 1
/* 00CC */ addu   $t3, $t1, $t2
/* 00D0 */ sb     $t9, 0x294($s0)
/* 00D4 */ lhu    $t4, 0x0($t3)
/* 00D8 */ sh     $zero, 0x286($s0)
/* 00DC */ sh     $zero, 0x288($s0)
/* 00E0 */ andi   $v0, $t4, 0xFFFF
/* 00E4 */ andi   $t5, $v0, 0x1
/* 00E8 */ beqz   $t5, .L100
/* 00EC */ sh     $t4, 0x290($s0)
/* 00F0 */ sh     $zero, 0x284($s0)
/* 00F4 */ sh     $zero, 0x4($s1)
/* 00F8 */ b      .L144
/* 00FC */ sb     $t6, 0x292($s0)
.L100:
/* 0100 */ andi   $t7, $v0, 0x8
/* 0104 */ beqz   $t7, .L134
/* 0108 */ addiu  $t0, $zero, 0x190
/* 010C */ lui    $at, 0x42C8
/* 0110 */ mtc1   $at, $f18
/* 0114 */ addiu  $t8, $zero, 0x4B0
/* 0118 */ sh     $zero, 0x284($s0)
/* 011C */ sh     $t8, 0x286($s0)
/* 0120 */ swc1   $f18, 0x264($s0)
/* 0124 */ sh     $zero, 0x4($s1)
/* 0128 */ addiu  $t9, $zero, 0x1
/* 012C */ b      .L144
/* 0130 */ sb     $t9, 0x292($s0)
.L134:
/* 0134 */ sh     $t0, 0x284($s0)
/* 0138 */ addiu  $t1, $zero, -0x7FFF
/* 013C */ sh     $t1, 0x4($s1)
/* 0140 */ sb     $zero, 0x292($s0)
.L144:
/* 0144 */ lhu    $t2, 0x290($s0)
/* 0148 */ andi   $t3, $t2, 0x40
/* 014C */ beql   $t3, $zero, .L15C
/* 0150 */ swc1   $f4, 0x280($s0)
/* 0154 */ sb     $zero, 0x36($s1)
/* 0158 */ swc1   $f4, 0x280($s0)
.L15C:
/* 015C */ lh     $t4, 0x1C($s2)
/* 0160 */ or     $a0, $zero, $zero
/* 0164 */ addiu  $a1, $zero, 0x50
/* 0168 */ sh     $t4, 0x28A($s0)
/* 016C */ lh     $t5, 0x28A($s0)
/* 0170 */ lwc1   $f6, 0xC($s2)
/* 0174 */ mtc1   $t5, $f8
/* 0178 */ nop
/* 017C */ cvt.s.w $f10, $f8
/* 0180 */ add.s  $f16, $f6, $f10
/* 0184 */ swc1   $f16, 0x10($s1)
/* 0188 */ lw     $t9, GOT_mathRnd($gp)
/* 018C */ jalr   $t9
/* 0190 */ nop
/* 0194 */ lui    $at, 0x42A0
/* 0198 */ mtc1   $at, $f18
/* 019C */ lw     $gp, 0x28($sp)
/* 01A0 */ lhu    $t8, 0x290($s0)
/* 01A4 */ addiu  $t6, $v0, 0x190
/* 01A8 */ sh     $t6, 0x28C($s0)
/* 01AC */ swc1   $f18, 0x268($s0)
/* 01B0 */ lh     $t7, 0x1E($s2)
/* 01B4 */ andi   $t9, $t8, 0x2
/* 01B8 */ beqz   $t9, .L23C
/* 01BC */ sh     $t7, 0x28E($s0)
/* 01C0 */ lw     $s2, GOT_gDLL_objcollide($gp)
/* 01C4 */ addiu  $t0, $zero, 0x1
/* 01C8 */ sb     $t0, 0x257($s0)
/* 01CC */ lw     $t1, 0x0($s2)
/* 01D0 */ or     $a0, $s0, $zero
/* 01D4 */ or     $a1, $zero, $zero
/* 01D8 */ lw     $t2, 0x0($t1)
/* 01DC */ or     $a2, $zero, $zero
/* 01E0 */ addiu  $a3, $zero, 0x1
/* 01E4 */ lw     $t9, 0x4($t2)  # gDLL_objcollide[0]
/* 01E8 */ jalr   $t9
/* 01EC */ nop
/* 01F0 */ lw     $t4, 0x0($s2)
/* 01F4 */ addiu  $t3, $zero, 0x4
/* 01F8 */ sw     $t3, 0x10($sp)
/* 01FC */ lw     $gp, 0x28($sp)
/* 0200 */ lw     $t5, 0x0($t4)
/* 0204 */ or     $a0, $s0, $zero
/* 0208 */ lw     $a2, GOT_data($gp)
/* 020C */ lw     $t9, 0x8($t5)  # gDLL_objcollide[1]
/* 0210 */ lw     $a3, GOT_data($gp)
/* 0214 */ addiu  $a1, $zero, 0x1
/* 0218 */ addiu  $a2, $a2, %lo(data_18)
/* 021C */ jalr   $t9
/* 0220 */ addiu  $a3, $a3, %lo(data_24)
/* 0224 */ lw     $t6, 0x0($s0)
/* 0228 */ lui    $at, 0x4
/* 022C */ ori    $at, $at, 0x8
/* 0230 */ lw     $gp, 0x28($sp)
/* 0234 */ or     $t7, $t6, $at
/* 0238 */ sw     $t7, 0x0($s0)
.L23C:
/* 023C */ lw     $t8, GOT_text($gp)
/* 0240 */ or     $a0, $s1, $zero
/* 0244 */ addiu  $t8, $t8, %lo(WM_WallCrawler_seqCallback)
/* 0248 */ sw     $t8, 0xBC($s1)
/* 024C */ lw     $t9, GOT_objHitsOn($gp)
/* 0250 */ jalr   $t9
/* 0254 */ nop
/* 0258 */ lw     $gp, 0x28($sp)
/* 025C */ or     $a0, $s1, $zero
/* 0260 */ lw     $t9, GOT_objHitsClearFlag40($gp)
/* 0264 */ jalr   $t9
/* 0268 */ nop
/* 026C */ lw     $gp, 0x28($sp)
/* 0270 */ lw     $ra, 0x2C($sp)
/* 0274 */ lw     $s0, 0x1C($sp)
/* 0278 */ lw     $s1, 0x20($sp)
/* 027C */ lw     $s2, 0x24($sp)
/* 0280 */ jr     $ra
/* 0284 */ addiu  $sp, $sp, 0x30

# export 1
glabel WM_WallCrawler_control
/* 0288 */ lui    $gp, 0x0
/* 028C */ ori    $gp, $gp, 0x0
/* 0290 */ nop
/* 0294 */ addiu  $sp, $sp, -0x90
/* 0298 */ sw     $s0, 0x28($sp)
/* 029C */ or     $s0, $a0, $zero
/* 02A0 */ sw     $ra, 0x34($sp)
/* 02A4 */ sw     $gp, 0x30($sp)
/* 02A8 */ sw     $s1, 0x2C($sp)
/* 02AC */ lui    $at, 0x447A
/* 02B0 */ mtc1   $at, $f4
/* 02B4 */ lui    $at, 0x3F80
/* 02B8 */ mtc1   $at, $f6
/* 02BC */ lw     $s1, 0xB8($s0)
/* 02C0 */ lw     $at, GOT_ro($gp)
/* 02C4 */ sw     $zero, 0x78($sp)
/* 02C8 */ sw     $zero, 0x54($sp)
/* 02CC */ lwc1   $f8, %lo(ro_48)($at)
/* 02D0 */ swc1   $f4, 0x68($sp)
/* 02D4 */ swc1   $f6, 0x64($sp)
/* 02D8 */ swc1   $f8, 0x4C($sp)
/* 02DC */ lhu    $t6, 0x290($s1)
/* 02E0 */ or     $t0, $zero, $zero
/* 02E4 */ addiu  $a0, $zero, 0xB
/* 02E8 */ andi   $t7, $t6, 0x10
/* 02EC */ bnez   $t7, .L314
/* 02F0 */ nop
/* 02F4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 02F8 */ sb     $zero, 0x5B($sp)
/* 02FC */ jalr   $t9
/* 0300 */ nop
/* 0304 */ lw     $gp, 0x30($sp)
/* 0308 */ lbu    $t0, 0x5B($sp)
/* 030C */ b      .L334
/* 0310 */ sw     $v0, 0x88($sp)
.L314:
/* 0314 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0318 */ or     $a1, $s0, $zero
/* 031C */ addiu  $a2, $sp, 0x4C
/* 0320 */ jalr   $t9
/* 0324 */ sb     $t0, 0x5B($sp)
/* 0328 */ lw     $gp, 0x30($sp)
/* 032C */ lbu    $t0, 0x5B($sp)
/* 0330 */ sw     $v0, 0x88($sp)
.L334:
/* 0334 */ beql   $v0, $zero, .L17A0
/* 0338 */ lw     $ra, 0x34($sp)
/* 033C */ lw     $t9, GOT_bitTableGet($gp)
/* 0340 */ addiu  $a0, $zero, 0x789
/* 0344 */ sb     $t0, 0x5B($sp)
/* 0348 */ jalr   $t9
/* 034C */ nop
/* 0350 */ lw     $gp, 0x30($sp)
/* 0354 */ mtc1   $v0, $f10
/* 0358 */ lbu    $t0, 0x5B($sp)
/* 035C */ lw     $at, GOT_ro($gp)
/* 0360 */ cvt.s.w $f16, $f10
/* 0364 */ bgez   $v0, .L37C
/* 0368 */ lwc1   $f0, %lo(ro_4C)($at)
/* 036C */ lui    $at, 0x4F80
/* 0370 */ mtc1   $at, $f18
/* 0374 */ nop
/* 0378 */ add.s  $f16, $f16, $f18
.L37C:
/* 037C */ mul.s  $f4, $f16, $f0
/* 0380 */ lw     $at, GOT_data($gp)
/* 0384 */ add.s  $f6, $f4, $f0
/* 0388 */ swc1   $f6, %lo(data_10)($at)
/* 038C */ lb     $t8, 0x292($s1)
/* 0390 */ addiu  $at, $zero, 0x6
/* 0394 */ bnel   $t8, $at, .L4E4
/* 0398 */ lhu    $t6, 0x290($s1)
/* 039C */ lbu    $t9, 0xAF($s0)
/* 03A0 */ lh     $t2, 0xA0($s0)
/* 03A4 */ addiu  $at, $zero, 0x1
/* 03A8 */ ori    $t1, $t9, 0x8
/* 03AC */ beq    $t2, $at, .L408
/* 03B0 */ sb     $t1, 0xAF($s0)
/* 03B4 */ lw     $t9, GOT_objSetAnim($gp)
/* 03B8 */ or     $a0, $s0, $zero
/* 03BC */ addiu  $a1, $zero, 0x1
/* 03C0 */ addiu  $a2, $zero, 0x0
/* 03C4 */ jalr   $t9
/* 03C8 */ or     $a3, $zero, $zero
/* 03CC */ lw     $gp, 0x30($sp)
/* 03D0 */ sw     $zero, 0x10($sp)
/* 03D4 */ sw     $zero, 0x14($sp)
/* 03D8 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 03DC */ sw     $zero, 0x18($sp)
/* 03E0 */ or     $a0, $s0, $zero
/* 03E4 */ lw     $t3, 0x0($t3)
/* 03E8 */ addiu  $a1, $zero, 0x7F9
/* 03EC */ addiu  $a2, $zero, 0x7F
/* 03F0 */ lw     $t4, 0x0($t3)
/* 03F4 */ or     $a3, $zero, $zero
/* 03F8 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 03FC */ jalr   $t9
/* 0400 */ nop
/* 0404 */ lw     $gp, 0x30($sp)
.L408:
/* 0408 */ lw     $at, GOT_ro($gp)
/* 040C */ lwc1   $f10, 0x98($s0)
/* 0410 */ lwc1   $f8, %lo(ro_50)($at)
/* 0414 */ c.lt.s $f8, $f10
/* 0418 */ nop
/* 041C */ bc1f   .L438
/* 0420 */ nop
/* 0424 */ lw     $at, GOT_ro($gp)
/* 0428 */ lwc1   $f18, 0x8($s0)
/* 042C */ lwc1   $f16, %lo(ro_54)($at)
/* 0430 */ mul.s  $f4, $f18, $f16
/* 0434 */ swc1   $f4, 0x8($s0)
.L438:
/* 0438 */ lw     $t5, GOT_D_8008C950($gp)
/* 043C */ lui    $a1, 0x3C23
/* 0440 */ ori    $a1, $a1, 0xD70A
/* 0444 */ lbu    $t5, 0x0($t5)
/* 0448 */ or     $a0, $s0, $zero
/* 044C */ lui    $at, 0x4F80
/* 0450 */ mtc1   $t5, $f6
/* 0454 */ bgez   $t5, .L468
/* 0458 */ cvt.s.w $f6, $f6
/* 045C */ mtc1   $at, $f8
/* 0460 */ nop
/* 0464 */ add.s  $f6, $f6, $f8
.L468:
/* 0468 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 046C */ mfc1   $a2, $f6
/* 0470 */ or     $a3, $zero, $zero
/* 0474 */ jalr   $t9
/* 0478 */ nop
/* 047C */ beqz   $v0, .L179C
/* 0480 */ lw     $gp, 0x30($sp)
/* 0484 */ lh     $a0, 0x28E($s1)
/* 0488 */ addiu  $at, $zero, -0x1
/* 048C */ beqz   $a0, .L4C4
/* 0490 */ nop
/* 0494 */ beq    $a0, $at, .L4C4
/* 0498 */ nop
/* 049C */ lw     $t9, GOT_bitTableGet($gp)
/* 04A0 */ jalr   $t9
/* 04A4 */ nop
/* 04A8 */ lw     $gp, 0x30($sp)
/* 04AC */ lh     $a0, 0x28E($s1)
/* 04B0 */ addiu  $a1, $v0, 0x1
/* 04B4 */ lw     $t9, GOT_bitTableSet($gp)
/* 04B8 */ jalr   $t9
/* 04BC */ nop
/* 04C0 */ lw     $gp, 0x30($sp)
.L4C4:
/* 04C4 */ lw     $t9, GOT_text($gp)
/* 04C8 */ or     $a0, $s0, $zero
/* 04CC */ addiu  $t9, $t9, %lo(WM_WallCrawler_remove)
/* 04D0 */ jalr   $t9
/* 04D4 */ nop
/* 04D8 */ b      .L179C
/* 04DC */ lw     $gp, 0x30($sp)
/* 04E0 */ lhu    $t6, 0x290($s1)
.L4E4:
/* 04E4 */ or     $a0, $s0, $zero
/* 04E8 */ or     $a1, $zero, $zero
/* 04EC */ andi   $t7, $t6, 0x8
/* 04F0 */ beqz   $t7, .L5DC
/* 04F4 */ nop
/* 04F8 */ lh     $v0, 0x286($s1)
/* 04FC */ beql   $v0, $zero, .L588
/* 0500 */ lh     $t6, 0x288($s1)
/* 0504 */ lw     $t8, GOT_D_8008C950($gp)
/* 0508 */ or     $v1, $zero, $zero
/* 050C */ lbu    $t8, 0x0($t8)
/* 0510 */ subu   $t1, $v0, $t8
/* 0514 */ sh     $t1, 0x286($s1)
/* 0518 */ lh     $t2, 0x286($s1)
/* 051C */ bgtz   $t2, .L5DC
/* 0520 */ nop
/* 0524 */ sh     $zero, 0x286($s1)
.L528:
/* 0528 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 052C */ addiu  $t3, $zero, -0x1
/* 0530 */ sw     $t3, 0x10($sp)
/* 0534 */ lw     $t4, 0x0($t4)
/* 0538 */ sw     $zero, 0x14($sp)
/* 053C */ sw     $v1, 0x7C($sp)
/* 0540 */ lw     $t9, 0x0($t4)
/* 0544 */ or     $a0, $s0, $zero
/* 0548 */ addiu  $a1, $zero, 0x1A3
/* 054C */ lw     $t9, 0x8($t9)  # gDLL_partfx[1]
/* 0550 */ or     $a2, $zero, $zero
/* 0554 */ or     $a3, $zero, $zero
/* 0558 */ jalr   $t9
/* 055C */ nop
/* 0560 */ lw     $v1, 0x7C($sp)
/* 0564 */ addiu  $at, $zero, 0x1E
/* 0568 */ lw     $gp, 0x30($sp)
/* 056C */ addiu  $v1, $v1, 0x1
/* 0570 */ bne    $v1, $at, .L528
/* 0574 */ nop
/* 0578 */ addiu  $t5, $zero, 0x64
/* 057C */ b      .L179C
/* 0580 */ sh     $t5, 0x288($s1)
/* 0584 */ lh     $t6, 0x288($s1)
.L588:
/* 0588 */ beqz   $t6, .L5DC
/* 058C */ nop
/* 0590 */ lbu    $t7, 0xAF($s0)
/* 0594 */ lw     $t2, GOT_D_8008C950($gp)
/* 0598 */ ori    $t8, $t7, 0x8
/* 059C */ sb     $t8, 0xAF($s0)
/* 05A0 */ lh     $t1, 0x288($s1)
/* 05A4 */ lbu    $t2, 0x0($t2)
/* 05A8 */ subu   $t3, $t1, $t2
/* 05AC */ sh     $t3, 0x288($s1)
/* 05B0 */ lh     $t4, 0x288($s1)
/* 05B4 */ bgtzl  $t4, .L17A0
/* 05B8 */ lw     $ra, 0x34($sp)
/* 05BC */ lw     $t9, GOT_text($gp)
/* 05C0 */ sh     $zero, 0x288($s1)
/* 05C4 */ or     $a0, $s0, $zero
/* 05C8 */ addiu  $t9, $t9, %lo(WM_WallCrawler_remove)
/* 05CC */ jalr   $t9
/* 05D0 */ nop
/* 05D4 */ b      .L179C
/* 05D8 */ lw     $gp, 0x30($sp)
.L5DC:
/* 05DC */ lw     $t9, GOT_objGetHit($gp)
/* 05E0 */ or     $a2, $zero, $zero
/* 05E4 */ or     $a3, $zero, $zero
/* 05E8 */ jalr   $t9
/* 05EC */ sb     $t0, 0x5B($sp)
/* 05F0 */ lw     $gp, 0x30($sp)
/* 05F4 */ beqz   $v0, .L634
/* 05F8 */ lbu    $t0, 0x5B($sp)
/* 05FC */ lhu    $t9, 0x290($s1)
/* 0600 */ addiu  $t6, $zero, 0x6
/* 0604 */ andi   $t5, $t9, 0x100
/* 0608 */ beqz   $t5, .L618
/* 060C */ nop
/* 0610 */ b      .L179C
/* 0614 */ sb     $t6, 0x292($s1)
.L618:
/* 0618 */ lw     $t9, GOT_text($gp)
/* 061C */ or     $a0, $s0, $zero
/* 0620 */ addiu  $t9, $t9, %lo(WM_WallCrawler_remove)
/* 0624 */ jalr   $t9
/* 0628 */ nop
/* 062C */ b      .L179C
/* 0630 */ lw     $gp, 0x30($sp)
.L634:
/* 0634 */ or     $v1, $zero, $zero
.L638:
/* 0638 */ lw     $t9, GOT_bitTableGet($gp)
/* 063C */ addiu  $a0, $v1, 0x2AA
/* 0640 */ sw     $v1, 0x7C($sp)
/* 0644 */ jalr   $t9
/* 0648 */ sb     $t0, 0x5B($sp)
/* 064C */ lw     $v1, 0x7C($sp)
/* 0650 */ lbu    $t0, 0x5B($sp)
/* 0654 */ lw     $gp, 0x30($sp)
/* 0658 */ addiu  $v1, $v1, 0x1
/* 065C */ addu   $t0, $t0, $v0
/* 0660 */ slti   $at, $v1, 0x6
/* 0664 */ andi   $t7, $t0, 0xFF
/* 0668 */ bnez   $at, .L638
/* 066C */ or     $t0, $t7, $zero
/* 0670 */ slti   $at, $t7, 0x6
/* 0674 */ bnez   $at, .L698
/* 0678 */ or     $a0, $s0, $zero
/* 067C */ lw     $t9, GOT_text($gp)
/* 0680 */ or     $a0, $s0, $zero
/* 0684 */ addiu  $t9, $t9, %lo(WM_WallCrawler_remove)
/* 0688 */ jalr   $t9
/* 068C */ nop
/* 0690 */ b      .L179C
/* 0694 */ lw     $gp, 0x30($sp)
.L698:
/* 0698 */ lw     $t9, GOT_objGetHit($gp)
/* 069C */ or     $a1, $zero, $zero
/* 06A0 */ or     $a2, $zero, $zero
/* 06A4 */ jalr   $t9
/* 06A8 */ or     $a3, $zero, $zero
/* 06AC */ lh     $v1, 0x284($s1)
/* 06B0 */ lw     $gp, 0x30($sp)
/* 06B4 */ beql   $v1, $zero, .L6E4
/* 06B8 */ lb     $v0, 0x292($s1)
/* 06BC */ lw     $t8, GOT_D_8008C950($gp)
/* 06C0 */ lbu    $t8, 0x0($t8)
/* 06C4 */ subu   $t1, $v1, $t8
/* 06C8 */ sh     $t1, 0x284($s1)
/* 06CC */ lh     $t2, 0x284($s1)
/* 06D0 */ bgezl  $t2, .L17A0
/* 06D4 */ lw     $ra, 0x34($sp)
/* 06D8 */ b      .L179C
/* 06DC */ sh     $zero, 0x284($s1)
/* 06E0 */ lb     $v0, 0x292($s1)
.L6E4:
/* 06E4 */ addiu  $at, $zero, 0x3
/* 06E8 */ beq    $v0, $at, .L700
/* 06EC */ addiu  $at, $zero, 0x1
/* 06F0 */ beq    $v0, $at, .L700
/* 06F4 */ addiu  $at, $zero, 0x5
/* 06F8 */ bnel   $v0, $at, .L8FC
/* 06FC */ lhu    $t4, 0x290($s1)
.L700:
/* 0700 */ lhu    $t3, 0x290($s1)
/* 0704 */ addiu  $at, $zero, 0x5
/* 0708 */ andi   $t4, $t3, 0x80
/* 070C */ bnel   $t4, $zero, .L8FC
/* 0710 */ lhu    $t4, 0x290($s1)
/* 0714 */ bne    $v0, $at, .L798
/* 0718 */ nop
/* 071C */ lw     $t9, GOT_gDLL_newlfx($gp)
/* 0720 */ lui    $at, 0x4248
/* 0724 */ mtc1   $at, $f18
/* 0728 */ lw     $t9, 0x0($t9)
/* 072C */ lwc1   $f10, 0x268($s1)
/* 0730 */ addiu  $a0, $s0, 0xC
/* 0734 */ lw     $t5, 0x0($t9)
/* 0738 */ add.s  $f16, $f10, $f18
/* 073C */ lw     $t9, 0x14($t5)  # gDLL_newlfx[4]
/* 0740 */ mfc1   $a1, $f16
/* 0744 */ jalr   $t9
/* 0748 */ nop
/* 074C */ mtc1   $zero, $f4
/* 0750 */ lw     $gp, 0x30($sp)
/* 0754 */ lui    $at, 0x41F0
/* 0758 */ c.lt.s $f0, $f4
/* 075C */ addiu  $t6, $zero, 0x3
/* 0760 */ addiu  $t7, $zero, 0x14
/* 0764 */ bc1tl  .L790
/* 0768 */ sb     $t6, 0x292($s1)
/* 076C */ lwc1   $f6, 0x268($s1)
/* 0770 */ mtc1   $at, $f8
/* 0774 */ nop
/* 0778 */ add.s  $f10, $f6, $f8
/* 077C */ c.lt.s $f10, $f0
/* 0780 */ nop
/* 0784 */ bc1fl  .L8FC
/* 0788 */ lhu    $t4, 0x290($s1)
/* 078C */ sb     $t6, 0x292($s1)
.L790:
/* 0790 */ b      .L8F8
/* 0794 */ sh     $t7, 0x284($s1)
.L798:
/* 0798 */ lw     $t8, GOT_gDLL_newlfx($gp)
/* 079C */ lui    $at, 0x41A0
/* 07A0 */ mtc1   $at, $f16
/* 07A4 */ lw     $t8, 0x0($t8)
/* 07A8 */ lwc1   $f18, 0x268($s1)
/* 07AC */ addiu  $a0, $s0, 0xC
/* 07B0 */ lw     $t1, 0x0($t8)
/* 07B4 */ add.s  $f4, $f18, $f16
/* 07B8 */ lw     $t9, 0x14($t1)  # gDLL_newlfx[4]
/* 07BC */ mfc1   $a1, $f4
/* 07C0 */ jalr   $t9
/* 07C4 */ nop
/* 07C8 */ mtc1   $zero, $f6
/* 07CC */ lw     $gp, 0x30($sp)
/* 07D0 */ c.le.s $f6, $f0
/* 07D4 */ nop
/* 07D8 */ bc1fl  .L8FC
/* 07DC */ lhu    $t4, 0x290($s1)
/* 07E0 */ lwc1   $f8, 0x268($s1)
/* 07E4 */ c.lt.s $f0, $f8
/* 07E8 */ nop
/* 07EC */ bc1fl  .L8FC
/* 07F0 */ lhu    $t4, 0x290($s1)
/* 07F4 */ lw     $t9, GOT_mathRnd($gp)
/* 07F8 */ or     $a0, $zero, $zero
/* 07FC */ addiu  $a1, $zero, 0x32
/* 0800 */ jalr   $t9
/* 0804 */ nop
/* 0808 */ bnez   $v0, .L848
/* 080C */ lw     $gp, 0x30($sp)
/* 0810 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0814 */ sw     $zero, 0x10($sp)
/* 0818 */ sw     $zero, 0x14($sp)
/* 081C */ lw     $t2, 0x0($t2)
/* 0820 */ sw     $zero, 0x18($sp)
/* 0824 */ or     $a0, $s0, $zero
/* 0828 */ lw     $t3, 0x0($t2)
/* 082C */ addiu  $a1, $zero, 0x7FA
/* 0830 */ addiu  $a2, $zero, 0x7F
/* 0834 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0838 */ or     $a3, $zero, $zero
/* 083C */ jalr   $t9
/* 0840 */ nop
/* 0844 */ lw     $gp, 0x30($sp)
.L848:
/* 0848 */ lh     $t4, 0x28C($s1)
/* 084C */ bgtzl  $t4, .L890
/* 0850 */ lb     $t8, 0x292($s1)
/* 0854 */ lhu    $t5, 0x290($s1)
/* 0858 */ addiu  $t7, $zero, 0x6
/* 085C */ andi   $t6, $t5, 0x100
/* 0860 */ beqz   $t6, .L870
/* 0864 */ nop
/* 0868 */ b      .L179C
/* 086C */ sb     $t7, 0x292($s1)
.L870:
/* 0870 */ lw     $t9, GOT_text($gp)
/* 0874 */ or     $a0, $s0, $zero
/* 0878 */ addiu  $t9, $t9, %lo(WM_WallCrawler_remove)
/* 087C */ jalr   $t9
/* 0880 */ nop
/* 0884 */ b      .L179C
/* 0888 */ lw     $gp, 0x30($sp)
/* 088C */ lb     $t8, 0x292($s1)
.L890:
/* 0890 */ addiu  $at, $zero, 0x5
/* 0894 */ beql   $t8, $at, .L8FC
/* 0898 */ lhu    $t4, 0x290($s1)
/* 089C */ lw     $a0, 0x260($s1)
/* 08A0 */ beql   $a0, $zero, .L8CC
/* 08A4 */ addiu  $t3, $zero, 0x5
/* 08A8 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 08AC */ lw     $t1, 0x0($t1)
/* 08B0 */ lw     $t2, 0x0($t1)
/* 08B4 */ lw     $t9, 0x1C($t2)  # gDLL_amsfx[6]
/* 08B8 */ jalr   $t9
/* 08BC */ nop
/* 08C0 */ lw     $gp, 0x30($sp)
/* 08C4 */ sw     $zero, 0x260($s1)
/* 08C8 */ addiu  $t3, $zero, 0x5
.L8CC:
/* 08CC */ sb     $t3, 0x292($s1)
/* 08D0 */ lwc1   $f10, 0x24($s0)
/* 08D4 */ lui    $at, 0x3E80
/* 08D8 */ mtc1   $at, $f0
/* 08DC */ lwc1   $f4, 0x2C($s0)
/* 08E0 */ neg.s  $f18, $f10
/* 08E4 */ mul.s  $f16, $f18, $f0
/* 08E8 */ neg.s  $f6, $f4
/* 08EC */ mul.s  $f8, $f6, $f0
/* 08F0 */ swc1   $f16, 0x24($s0)
/* 08F4 */ swc1   $f8, 0x2C($s0)
.L8F8:
/* 08F8 */ lhu    $t4, 0x290($s1)
.L8FC:
/* 08FC */ andi   $t5, $t4, 0x200
/* 0900 */ beql   $t5, $zero, .L9C4
/* 0904 */ lb     $t4, 0x292($s1)
/* 0908 */ lb     $t6, 0x292($s1)
/* 090C */ addiu  $at, $zero, 0x5
/* 0910 */ beql   $t6, $at, .L9C4
/* 0914 */ lb     $t4, 0x292($s1)
/* 0918 */ lw     $t9, GOT_func_8002394C($gp)
/* 091C */ jalr   $t9
/* 0920 */ nop
/* 0924 */ beqz   $v0, .L9C0
/* 0928 */ lw     $gp, 0x30($sp)
/* 092C */ lw     $t9, GOT_vec3fDistance($gp)
/* 0930 */ addiu  $a0, $s0, 0x18
/* 0934 */ addiu  $a1, $v0, 0x18
/* 0938 */ jalr   $t9
/* 093C */ sw     $v0, 0x84($sp)
/* 0940 */ lui    $at, 0x41F0
/* 0944 */ mtc1   $at, $f10
/* 0948 */ lw     $gp, 0x30($sp)
/* 094C */ lw     $a2, 0x84($sp)
/* 0950 */ c.lt.s $f0, $f10
/* 0954 */ nop
/* 0958 */ bc1fl  .L9C4
/* 095C */ lb     $t4, 0x292($s1)
/* 0960 */ lw     $t7, 0x68($a2)
/* 0964 */ or     $a0, $a2, $zero
/* 0968 */ lw     $t8, 0x0($t7)
/* 096C */ lw     $t9, 0x68($t8)
/* 0970 */ jalr   $t9
/* 0974 */ nop
/* 0978 */ beqz   $v0, .L9C0
/* 097C */ lw     $gp, 0x30($sp)
/* 0980 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0984 */ addiu  $t1, $zero, 0x5
/* 0988 */ sb     $t1, 0x292($s1)
/* 098C */ lw     $t2, 0x0($t2)
/* 0990 */ sw     $zero, 0x18($sp)
/* 0994 */ sw     $zero, 0x14($sp)
/* 0998 */ sw     $zero, 0x10($sp)
/* 099C */ lw     $t3, 0x0($t2)
/* 09A0 */ or     $a0, $s0, $zero
/* 09A4 */ addiu  $a1, $zero, 0x7FA
/* 09A8 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 09AC */ addiu  $a2, $zero, 0x7F
/* 09B0 */ or     $a3, $zero, $zero
/* 09B4 */ jalr   $t9
/* 09B8 */ nop
/* 09BC */ lw     $gp, 0x30($sp)
.L9C0:
/* 09C0 */ lb     $t4, 0x292($s1)
.L9C4:
/* 09C4 */ addiu  $at, $zero, 0x5
/* 09C8 */ bne    $t4, $at, .LD28
/* 09CC */ nop
/* 09D0 */ lhu    $t5, 0x290($s1)
/* 09D4 */ andi   $t6, $t5, 0x2
/* 09D8 */ beql   $t6, $zero, .LA60
/* 09DC */ lwc1   $f0, 0x24($s0)
/* 09E0 */ lw     $t7, GOT_gDLL_objcollide($gp)
/* 09E4 */ lw     $a2, GOT_D_8008C958($gp)
/* 09E8 */ or     $a0, $s0, $zero
/* 09EC */ lw     $t7, 0x0($t7)
/* 09F0 */ or     $a1, $s1, $zero
/* 09F4 */ lw     $a2, 0x0($a2)
/* 09F8 */ lw     $t8, 0x0($t7)
/* 09FC */ lw     $t9, 0x10($t8)  # gDLL_objcollide[3]
/* 0A00 */ jalr   $t9
/* 0A04 */ nop
/* 0A08 */ lw     $gp, 0x30($sp)
/* 0A0C */ or     $a0, $s0, $zero
/* 0A10 */ or     $a1, $s1, $zero
/* 0A14 */ lw     $t1, GOT_gDLL_objcollide($gp)
/* 0A18 */ lw     $t1, 0x0($t1)
/* 0A1C */ lw     $t2, 0x0($t1)
/* 0A20 */ lw     $t9, 0x14($t2)  # gDLL_objcollide[4]
/* 0A24 */ jalr   $t9
/* 0A28 */ nop
/* 0A2C */ lw     $gp, 0x30($sp)
/* 0A30 */ or     $a0, $s0, $zero
/* 0A34 */ or     $a1, $s1, $zero
/* 0A38 */ lw     $t3, GOT_gDLL_objcollide($gp)
/* 0A3C */ lw     $a2, GOT_D_8008C958($gp)
/* 0A40 */ lw     $t3, 0x0($t3)
/* 0A44 */ lw     $a2, 0x0($a2)
/* 0A48 */ lw     $t4, 0x0($t3)
/* 0A4C */ lw     $t9, 0x18($t4)  # gDLL_objcollide[5]
/* 0A50 */ jalr   $t9
/* 0A54 */ nop
/* 0A58 */ lw     $gp, 0x30($sp)
/* 0A5C */ lwc1   $f0, 0x24($s0)
.LA60:
/* 0A60 */ lwc1   $f2, 0x2C($s0)
/* 0A64 */ mtc1   $zero, $f4
/* 0A68 */ mul.s  $f18, $f0, $f0
/* 0A6C */ nop
/* 0A70 */ mul.s  $f16, $f2, $f2
/* 0A74 */ add.s  $f12, $f18, $f16
/* 0A78 */ c.eq.s $f12, $f4
/* 0A7C */ nop
/* 0A80 */ bc1t   .LA9C
/* 0A84 */ nop
/* 0A88 */ lw     $t9, GOT_sqrtf($gp)
/* 0A8C */ jalr   $t9
/* 0A90 */ nop
/* 0A94 */ lw     $gp, 0x30($sp)
/* 0A98 */ swc1   $f0, 0x64($sp)
.LA9C:
/* 0A9C */ lw     $at, GOT_ro($gp)
/* 0AA0 */ lwc1   $f8, 0x64($sp)
/* 0AA4 */ lw     $t5, GOT_D_8008C950($gp)
/* 0AA8 */ lwc1   $f6, %lo(ro_58)($at)
/* 0AAC */ lui    $at, 0x4F80
/* 0AB0 */ or     $a0, $s0, $zero
/* 0AB4 */ mul.s  $f0, $f6, $f8
/* 0AB8 */ swc1   $f0, 0x280($s1)
/* 0ABC */ lbu    $t5, 0x0($t5)
/* 0AC0 */ mfc1   $a1, $f0
/* 0AC4 */ mtc1   $t5, $f10
/* 0AC8 */ bgez   $t5, .LADC
/* 0ACC */ cvt.s.w $f10, $f10
/* 0AD0 */ mtc1   $at, $f18
/* 0AD4 */ nop
/* 0AD8 */ add.s  $f10, $f10, $f18
.LADC:
/* 0ADC */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0AE0 */ mfc1   $a2, $f10
/* 0AE4 */ or     $a3, $zero, $zero
/* 0AE8 */ jalr   $t9
/* 0AEC */ nop
/* 0AF0 */ lw     $gp, 0x30($sp)
/* 0AF4 */ lwc1   $f16, 0x24($s0)
/* 0AF8 */ lwc1   $f8, 0xC($s0)
/* 0AFC */ lw     $v1, GOT_D_8008C958($gp)
/* 0B00 */ lwc1   $f18, 0x2C($s0)
/* 0B04 */ lw     $t7, GOT_D_8008C950($gp)
/* 0B08 */ lwc1   $f4, 0x0($v1)
/* 0B0C */ mul.s  $f6, $f16, $f4
/* 0B10 */ add.s  $f10, $f8, $f6
/* 0B14 */ lwc1   $f8, 0x14($s0)
/* 0B18 */ swc1   $f10, 0xC($s0)
/* 0B1C */ lwc1   $f16, 0x0($v1)
/* 0B20 */ mul.s  $f4, $f18, $f16
/* 0B24 */ add.s  $f6, $f8, $f4
/* 0B28 */ swc1   $f6, 0x14($s0)
/* 0B2C */ lh     $t6, 0x28C($s1)
/* 0B30 */ lhu    $t1, 0x290($s1)
/* 0B34 */ lbu    $t7, 0x0($t7)
/* 0B38 */ andi   $t2, $t1, 0x4
/* 0B3C */ subu   $t8, $t6, $t7
/* 0B40 */ beqz   $t2, .LC40
/* 0B44 */ sh     $t8, 0x28C($s1)
/* 0B48 */ lw     $at, GOT_ro($gp)
/* 0B4C */ lw     $t9, GOT_hitTrackGetHeights($gp)
/* 0B50 */ addiu  $t3, $sp, 0x54
/* 0B54 */ lwc1   $f10, %lo(ro_5C)($at)
/* 0B58 */ or     $a0, $s0, $zero
/* 0B5C */ swc1   $f10, 0x4C($sp)
/* 0B60 */ lw     $a3, 0x14($s0)
/* 0B64 */ lw     $a2, 0x10($s0)
/* 0B68 */ lw     $a1, 0xC($s0)
/* 0B6C */ sw     $zero, 0x18($sp)
/* 0B70 */ sw     $zero, 0x14($sp)
/* 0B74 */ jalr   $t9
/* 0B78 */ sw     $t3, 0x10($sp)
/* 0B7C */ lw     $gp, 0x30($sp)
/* 0B80 */ or     $a0, $v0, $zero
/* 0B84 */ blez   $v0, .LBF0
/* 0B88 */ or     $v1, $zero, $zero
/* 0B8C */ lui    $at, 0xBF80
/* 0B90 */ mtc1   $at, $f12
/* 0B94 */ mtc1   $zero, $f2
/* 0B98 */ lw     $v0, 0x54($sp)
.LB9C:
/* 0B9C */ lw     $t4, 0x0($v0)
/* 0BA0 */ lwc1   $f16, 0x10($s0)
/* 0BA4 */ lwc1   $f8, 0x4C($sp)
/* 0BA8 */ lwc1   $f18, 0x0($t4)
/* 0BAC */ sub.s  $f0, $f18, $f16
/* 0BB0 */ c.lt.s $f0, $f2
/* 0BB4 */ nop
/* 0BB8 */ bc1fl  .LBCC
/* 0BBC */ c.lt.s $f0, $f8
/* 0BC0 */ mul.s  $f0, $f0, $f12
/* 0BC4 */ nop
/* 0BC8 */ c.lt.s $f0, $f8
.LBCC:
/* 0BCC */ nop
/* 0BD0 */ bc1fl  .LBE4
/* 0BD4 */ addiu  $v1, $v1, 0x1
/* 0BD8 */ sw     $v1, 0x78($sp)
/* 0BDC */ swc1   $f0, 0x4C($sp)
/* 0BE0 */ addiu  $v1, $v1, 0x1
.LBE4:
/* 0BE4 */ slt    $at, $v1, $a0
/* 0BE8 */ bnez   $at, .LB9C
/* 0BEC */ addiu  $v0, $v0, 0x4
.LBF0:
/* 0BF0 */ lw     $t9, 0x54($sp)
/* 0BF4 */ lw     $v0, 0x78($sp)
/* 0BF8 */ beqz   $t9, .LC34
/* 0BFC */ sll    $t5, $v0, 2
/* 0C00 */ addu   $t6, $t9, $t5
/* 0C04 */ lw     $t7, 0x0($t6)
/* 0C08 */ lw     $t9, GOT_text($gp)
/* 0C0C */ or     $a0, $s0, $zero
/* 0C10 */ lwc1   $f4, 0x0($t7)
/* 0C14 */ addiu  $t9, $t9, %lo(WM_WallCrawler_alignToSurface)
/* 0C18 */ swc1   $f4, 0x10($s0)
/* 0C1C */ lw     $t8, 0x54($sp)
/* 0C20 */ addu   $t1, $t8, $t5
/* 0C24 */ jalr   $t9
/* 0C28 */ lw     $a1, 0x0($t1)
/* 0C2C */ b      .LC48
/* 0C30 */ lw     $gp, 0x30($sp)
.LC34:
/* 0C34 */ lwc1   $f6, 0x270($s1)
/* 0C38 */ b      .LC48
/* 0C3C */ swc1   $f6, 0x10($s0)
.LC40:
/* 0C40 */ lwc1   $f10, 0x270($s1)
/* 0C44 */ swc1   $f10, 0x10($s0)
.LC48:
/* 0C48 */ lhu    $v0, 0x290($s1)
/* 0C4C */ andi   $t2, $v0, 0x80
/* 0C50 */ bnez   $t2, .LCD8
/* 0C54 */ andi   $t8, $v0, 0x200
/* 0C58 */ lh     $t3, 0x28C($s1)
/* 0C5C */ andi   $t4, $v0, 0x100
/* 0C60 */ bgtz   $t3, .LCD8
/* 0C64 */ nop
/* 0C68 */ beqz   $t4, .LC78
/* 0C6C */ addiu  $t5, $zero, 0x6
/* 0C70 */ b      .L179C
/* 0C74 */ sb     $t5, 0x292($s1)
.LC78:
/* 0C78 */ lw     $a0, 0x260($s1)
/* 0C7C */ sb     $zero, 0x292($s1)
/* 0C80 */ beql   $a0, $zero, .LCAC
/* 0C84 */ lwc1   $f18, 0x26C($s1)
/* 0C88 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 0C8C */ lw     $t9, 0x0($t9)
/* 0C90 */ lw     $t6, 0x0($t9)
/* 0C94 */ lw     $t9, 0x1C($t6)  # gDLL_amsfx[6]
/* 0C98 */ jalr   $t9
/* 0C9C */ nop
/* 0CA0 */ lw     $gp, 0x30($sp)
/* 0CA4 */ sw     $zero, 0x260($s1)
/* 0CA8 */ lwc1   $f18, 0x26C($s1)
.LCAC:
/* 0CAC */ swc1   $f18, 0xC($s0)
/* 0CB0 */ lh     $t7, 0x28A($s1)
/* 0CB4 */ lwc1   $f16, 0x270($s1)
/* 0CB8 */ mtc1   $t7, $f8
/* 0CBC */ nop
/* 0CC0 */ cvt.s.w $f4, $f8
/* 0CC4 */ add.s  $f6, $f16, $f4
/* 0CC8 */ swc1   $f6, 0x10($s0)
/* 0CCC */ lwc1   $f10, 0x274($s1)
/* 0CD0 */ b      .L179C
/* 0CD4 */ swc1   $f10, 0x14($s0)
.LCD8:
/* 0CD8 */ beql   $t8, $zero, .L17A0
/* 0CDC */ lw     $ra, 0x34($sp)
/* 0CE0 */ lw     $t9, GOT_mathRnd($gp)
/* 0CE4 */ or     $a0, $zero, $zero
/* 0CE8 */ addiu  $a1, $zero, 0x14
/* 0CEC */ jalr   $t9
/* 0CF0 */ nop
/* 0CF4 */ bnez   $v0, .L179C
/* 0CF8 */ lw     $gp, 0x30($sp)
/* 0CFC */ addiu  $t1, $zero, 0x3
/* 0D00 */ sb     $t1, 0x292($s1)
/* 0D04 */ lw     $t9, GOT_mathRnd($gp)
/* 0D08 */ or     $a0, $zero, $zero
/* 0D0C */ addiu  $a1, $zero, 0x14
/* 0D10 */ jalr   $t9
/* 0D14 */ nop
/* 0D18 */ lw     $gp, 0x30($sp)
/* 0D1C */ addiu  $t2, $v0, 0x32
/* 0D20 */ b      .L179C
/* 0D24 */ sh     $t2, 0x284($s1)
.LD28:
/* 0D28 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0D2C */ lw     $a0, 0x88($sp)
/* 0D30 */ addiu  $a1, $s0, 0x18
/* 0D34 */ jalr   $t9
/* 0D38 */ addiu  $a0, $a0, 0x18
/* 0D3C */ swc1   $f0, 0x68($sp)
/* 0D40 */ lwc1   $f18, 0x264($s1)
/* 0D44 */ lw     $gp, 0x30($sp)
/* 0D48 */ c.lt.s $f0, $f18
/* 0D4C */ nop
/* 0D50 */ bc1tl  .LD74
/* 0D54 */ lb     $v0, 0x292($s1)
/* 0D58 */ lw     $t9, GOT_bitTableGet($gp)
/* 0D5C */ addiu  $a0, $zero, 0x1D9
/* 0D60 */ jalr   $t9
/* 0D64 */ nop
/* 0D68 */ beqz   $v0, .L1624
/* 0D6C */ lw     $gp, 0x30($sp)
/* 0D70 */ lb     $v0, 0x292($s1)
.LD74:
/* 0D74 */ addiu  $t3, $zero, 0x1
/* 0D78 */ addiu  $t4, $zero, 0x1
/* 0D7C */ bnez   $v0, .LD98
/* 0D80 */ addiu  $at, $zero, 0x1
/* 0D84 */ sb     $t3, 0x292($s1)
/* 0D88 */ sh     $t4, 0x284($s1)
/* 0D8C */ sh     $zero, 0x4($s0)
/* 0D90 */ b      .L1700
/* 0D94 */ lb     $v0, 0x292($s1)
.LD98:
/* 0D98 */ bne    $v0, $at, .LE54
/* 0D9C */ lui    $at, 0xC120
/* 0DA0 */ mtc1   $at, $f8
/* 0DA4 */ lwc1   $f14, 0x28($s0)
/* 0DA8 */ c.lt.s $f8, $f14
/* 0DAC */ nop
/* 0DB0 */ bc1fl  .LDD8
/* 0DB4 */ lwc1   $f0, 0x270($s1)
/* 0DB8 */ lw     $at, GOT_ro($gp)
/* 0DBC */ lwc1   $f16, %lo(ro_60)($at)
/* 0DC0 */ lw     $at, GOT_D_8008C958($gp)
/* 0DC4 */ lwc1   $f4, 0x0($at)
/* 0DC8 */ mul.s  $f6, $f16, $f4
/* 0DCC */ add.s  $f10, $f14, $f6
/* 0DD0 */ swc1   $f10, 0x28($s0)
/* 0DD4 */ lwc1   $f0, 0x270($s1)
.LDD8:
/* 0DD8 */ lwc1   $f18, 0x10($s0)
/* 0DDC */ c.lt.s $f18, $f0
/* 0DE0 */ nop
/* 0DE4 */ bc1f   .LE4C
/* 0DE8 */ nop
/* 0DEC */ mtc1   $zero, $f8
/* 0DF0 */ swc1   $f0, 0x10($s0)
/* 0DF4 */ addiu  $t5, $zero, 0x3
/* 0DF8 */ swc1   $f8, 0x28($s0)
/* 0DFC */ sb     $t5, 0x292($s1)
/* 0E00 */ lw     $t9, GOT_mathRnd($gp)
/* 0E04 */ or     $a0, $zero, $zero
/* 0E08 */ addiu  $a1, $zero, 0x14
/* 0E0C */ jalr   $t9
/* 0E10 */ nop
/* 0E14 */ lwc1   $f0, 0x264($s1)
/* 0E18 */ lw     $gp, 0x30($sp)
/* 0E1C */ addiu  $t6, $v0, 0x32
/* 0E20 */ add.s  $f16, $f0, $f0
/* 0E24 */ sh     $t6, 0x284($s1)
/* 0E28 */ or     $a0, $s0, $zero
/* 0E2C */ or     $a1, $zero, $zero
/* 0E30 */ swc1   $f16, 0x264($s1)
/* 0E34 */ lw     $t9, GOT_objSetAnim($gp)
/* 0E38 */ addiu  $a2, $zero, 0x0
/* 0E3C */ or     $a3, $zero, $zero
/* 0E40 */ jalr   $t9
/* 0E44 */ nop
/* 0E48 */ lw     $gp, 0x30($sp)
.LE4C:
/* 0E4C */ b      .L1700
/* 0E50 */ lb     $v0, 0x292($s1)
.LE54:
/* 0E54 */ addiu  $at, $zero, 0x3
/* 0E58 */ bnel   $v0, $at, .L1704
/* 0E5C */ addiu  $at, $zero, 0x1
/* 0E60 */ lw     $t9, 0x260($s1)
/* 0E64 */ bnel   $t9, $zero, .LEA8
/* 0E68 */ lhu    $v0, 0x290($s1)
/* 0E6C */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0E70 */ sw     $zero, 0x10($sp)
/* 0E74 */ sw     $zero, 0x14($sp)
/* 0E78 */ lw     $t7, 0x0($t7)
/* 0E7C */ sw     $zero, 0x18($sp)
/* 0E80 */ or     $a0, $s0, $zero
/* 0E84 */ lw     $t8, 0x0($t7)
/* 0E88 */ addiu  $a1, $zero, 0x669
/* 0E8C */ addiu  $a2, $zero, 0x39
/* 0E90 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0E94 */ addiu  $a3, $s1, 0x260
/* 0E98 */ jalr   $t9
/* 0E9C */ nop
/* 0EA0 */ lw     $gp, 0x30($sp)
/* 0EA4 */ lhu    $v0, 0x290($s1)
.LEA8:
/* 0EA8 */ andi   $t1, $v0, 0x2
/* 0EAC */ beql   $t1, $zero, .LF38
/* 0EB0 */ andi   $t8, $v0, 0x4
/* 0EB4 */ lw     $t2, GOT_gDLL_objcollide($gp)
/* 0EB8 */ lw     $a2, GOT_D_8008C958($gp)
/* 0EBC */ or     $a0, $s0, $zero
/* 0EC0 */ lw     $t2, 0x0($t2)
/* 0EC4 */ or     $a1, $s1, $zero
/* 0EC8 */ lw     $a2, 0x0($a2)
/* 0ECC */ lw     $t3, 0x0($t2)
/* 0ED0 */ lw     $t9, 0x10($t3)  # gDLL_objcollide[3]
/* 0ED4 */ jalr   $t9
/* 0ED8 */ nop
/* 0EDC */ lw     $gp, 0x30($sp)
/* 0EE0 */ or     $a0, $s0, $zero
/* 0EE4 */ or     $a1, $s1, $zero
/* 0EE8 */ lw     $t4, GOT_gDLL_objcollide($gp)
/* 0EEC */ lw     $t4, 0x0($t4)
/* 0EF0 */ lw     $t5, 0x0($t4)
/* 0EF4 */ lw     $t9, 0x14($t5)  # gDLL_objcollide[4]
/* 0EF8 */ jalr   $t9
/* 0EFC */ nop
/* 0F00 */ lw     $gp, 0x30($sp)
/* 0F04 */ or     $a0, $s0, $zero
/* 0F08 */ or     $a1, $s1, $zero
/* 0F0C */ lw     $t6, GOT_gDLL_objcollide($gp)
/* 0F10 */ lw     $a2, GOT_D_8008C958($gp)
/* 0F14 */ lw     $t6, 0x0($t6)
/* 0F18 */ lw     $a2, 0x0($a2)
/* 0F1C */ lw     $t7, 0x0($t6)
/* 0F20 */ lw     $t9, 0x18($t7)  # gDLL_objcollide[5]
/* 0F24 */ jalr   $t9
/* 0F28 */ nop
/* 0F2C */ lw     $gp, 0x30($sp)
/* 0F30 */ lhu    $v0, 0x290($s1)
/* 0F34 */ andi   $t8, $v0, 0x4
.LF38:
/* 0F38 */ beql   $t8, $zero, .L1040
/* 0F3C */ lwc1   $f4, 0x270($s1)
/* 0F40 */ lw     $at, GOT_ro($gp)
/* 0F44 */ lw     $t9, GOT_hitTrackGetHeights($gp)
/* 0F48 */ addiu  $t1, $sp, 0x54
/* 0F4C */ lwc1   $f4, %lo(ro_64)($at)
/* 0F50 */ or     $a0, $s0, $zero
/* 0F54 */ swc1   $f4, 0x4C($sp)
/* 0F58 */ lw     $a3, 0x14($s0)
/* 0F5C */ lw     $a2, 0x10($s0)
/* 0F60 */ lw     $a1, 0xC($s0)
/* 0F64 */ sw     $zero, 0x18($sp)
/* 0F68 */ sw     $zero, 0x14($sp)
/* 0F6C */ jalr   $t9
/* 0F70 */ sw     $t1, 0x10($sp)
/* 0F74 */ lw     $gp, 0x30($sp)
/* 0F78 */ or     $a0, $v0, $zero
/* 0F7C */ blez   $v0, .LFE8
/* 0F80 */ or     $v1, $zero, $zero
/* 0F84 */ lui    $at, 0xBF80
/* 0F88 */ mtc1   $at, $f12
/* 0F8C */ mtc1   $zero, $f2
/* 0F90 */ lw     $v0, 0x54($sp)
.LF94:
/* 0F94 */ lw     $t2, 0x0($v0)
/* 0F98 */ lwc1   $f10, 0x10($s0)
/* 0F9C */ lwc1   $f18, 0x4C($sp)
/* 0FA0 */ lwc1   $f6, 0x0($t2)
/* 0FA4 */ sub.s  $f0, $f6, $f10
/* 0FA8 */ c.lt.s $f0, $f2
/* 0FAC */ nop
/* 0FB0 */ bc1fl  .LFC4
/* 0FB4 */ c.lt.s $f0, $f18
/* 0FB8 */ mul.s  $f0, $f0, $f12
/* 0FBC */ nop
/* 0FC0 */ c.lt.s $f0, $f18
.LFC4:
/* 0FC4 */ nop
/* 0FC8 */ bc1fl  .LFDC
/* 0FCC */ addiu  $v1, $v1, 0x1
/* 0FD0 */ sw     $v1, 0x78($sp)
/* 0FD4 */ swc1   $f0, 0x4C($sp)
/* 0FD8 */ addiu  $v1, $v1, 0x1
.LFDC:
/* 0FDC */ slt    $at, $v1, $a0
/* 0FE0 */ bnez   $at, .LF94
/* 0FE4 */ addiu  $v0, $v0, 0x4
.LFE8:
/* 0FE8 */ lw     $t3, 0x54($sp)
/* 0FEC */ lw     $v0, 0x78($sp)
/* 0FF0 */ beqz   $t3, .L1030
/* 0FF4 */ sll    $t4, $v0, 2
/* 0FF8 */ addu   $t5, $t3, $t4
/* 0FFC */ lw     $t6, 0x0($t5)
/* 1000 */ or     $a0, $s0, $zero
/* 1004 */ lwc1   $f8, 0x0($t6)
/* 1008 */ swc1   $f8, 0x10($s0)
/* 100C */ lw     $t7, 0x54($sp)
/* 1010 */ addu   $t9, $t7, $t4
/* 1014 */ lw     $a1, 0x0($t9)
/* 1018 */ lw     $t9, GOT_text($gp)
/* 101C */ addiu  $t9, $t9, %lo(WM_WallCrawler_alignToSurface)
/* 1020 */ jalr   $t9
/* 1024 */ nop
/* 1028 */ b      .L1044
/* 102C */ lw     $gp, 0x30($sp)
.L1030:
/* 1030 */ lwc1   $f16, 0x270($s1)
/* 1034 */ b      .L1044
/* 1038 */ swc1   $f16, 0x10($s0)
/* 103C */ lwc1   $f4, 0x270($s1)
.L1040:
/* 1040 */ swc1   $f4, 0x10($s0)
.L1044:
/* 1044 */ lw     $v0, 0x88($sp)
/* 1048 */ lwc1   $f10, 0xC($s0)
/* 104C */ lui    $at, 0x4396
/* 1050 */ lwc1   $f6, 0xC($v0)
/* 1054 */ mtc1   $at, $f0
/* 1058 */ lw     $v1, GOT_D_8008C958($gp)
/* 105C */ sub.s  $f18, $f6, $f10
/* 1060 */ swc1   $f18, 0x6C($sp)
/* 1064 */ lwc1   $f16, 0x10($s0)
/* 1068 */ lwc1   $f8, 0x10($v0)
/* 106C */ sub.s  $f4, $f8, $f16
/* 1070 */ lwc1   $f8, 0x6C($sp)
/* 1074 */ div.s  $f16, $f8, $f0
/* 1078 */ swc1   $f4, 0x70($sp)
/* 107C */ lwc1   $f10, 0x14($s0)
/* 1080 */ lwc1   $f6, 0x14($v0)
/* 1084 */ lwc1   $f4, 0x0($v1)
/* 1088 */ sub.s  $f18, $f6, $f10
/* 108C */ swc1   $f18, 0x74($sp)
/* 1090 */ mul.s  $f6, $f16, $f4
/* 1094 */ swc1   $f6, 0x24($s0)
/* 1098 */ lwc1   $f10, 0x70($sp)
/* 109C */ lwc1   $f8, 0x0($v1)
/* 10A0 */ div.s  $f18, $f10, $f0
/* 10A4 */ mul.s  $f16, $f18, $f8
/* 10A8 */ swc1   $f16, 0x28($s0)
/* 10AC */ lwc1   $f4, 0x74($sp)
/* 10B0 */ lwc1   $f10, 0x0($v1)
/* 10B4 */ div.s  $f6, $f4, $f0
/* 10B8 */ mul.s  $f18, $f6, $f10
/* 10BC */ swc1   $f18, 0x2C($s0)
/* 10C0 */ lhu    $t8, 0x290($s1)
/* 10C4 */ andi   $t1, $t8, 0x20
/* 10C8 */ beqz   $t1, .L1190
/* 10CC */ nop
/* 10D0 */ lwc1   $f0, 0x24($s0)
/* 10D4 */ lwc1   $f14, 0x28($s0)
/* 10D8 */ lwc1   $f2, 0x2C($s0)
/* 10DC */ mul.s  $f8, $f0, $f0
/* 10E0 */ lw     $t9, GOT_sqrtf($gp)
/* 10E4 */ mul.s  $f16, $f14, $f14
/* 10E8 */ add.s  $f4, $f8, $f16
/* 10EC */ mul.s  $f6, $f2, $f2
/* 10F0 */ jalr   $t9
/* 10F4 */ add.s  $f12, $f6, $f4
/* 10F8 */ lw     $gp, 0x30($sp)
/* 10FC */ lw     $at, GOT_data($gp)
/* 1100 */ lwc1   $f10, %lo(data_10)($at)
/* 1104 */ c.lt.s $f10, $f0
/* 1108 */ nop
/* 110C */ bc1f   .L1190
/* 1110 */ nop
/* 1114 */ lw     $t9, GOT_vec3fNormalise($gp)
/* 1118 */ addiu  $a0, $s0, 0x24
/* 111C */ jalr   $t9
/* 1120 */ nop
/* 1124 */ lw     $gp, 0x30($sp)
/* 1128 */ lwc1   $f6, 0x24($s0)
/* 112C */ lw     $v0, GOT_data($gp)
/* 1130 */ lw     $at, GOT_D_8008C958($gp)
/* 1134 */ addiu  $v0, $v0, %lo(data_10)
/* 1138 */ lwc1   $f8, 0x0($v0)
/* 113C */ lwc1   $f18, 0x0($at)
/* 1140 */ lw     $at, GOT_D_8008C958($gp)
/* 1144 */ mul.s  $f16, $f18, $f8
/* 1148 */ nop
/* 114C */ mul.s  $f4, $f6, $f16
/* 1150 */ lwc1   $f6, 0x28($s0)
/* 1154 */ swc1   $f4, 0x24($s0)
/* 1158 */ lwc1   $f18, 0x0($v0)
/* 115C */ lwc1   $f10, 0x0($at)
/* 1160 */ lw     $at, GOT_D_8008C958($gp)
/* 1164 */ mul.s  $f8, $f10, $f18
/* 1168 */ nop
/* 116C */ mul.s  $f16, $f6, $f8
/* 1170 */ lwc1   $f6, 0x2C($s0)
/* 1174 */ swc1   $f16, 0x28($s0)
/* 1178 */ lwc1   $f10, 0x0($v0)
/* 117C */ lwc1   $f4, 0x0($at)
/* 1180 */ mul.s  $f18, $f4, $f10
/* 1184 */ nop
/* 1188 */ mul.s  $f8, $f6, $f18
/* 118C */ swc1   $f8, 0x2C($s0)
.L1190:
/* 1190 */ lw     $t9, GOT_func_80060B20($gp)
/* 1194 */ lw     $a0, GOT_ro($gp)
/* 1198 */ addiu  $a1, $sp, 0x68
/* 119C */ jalr   $t9
/* 11A0 */ addiu  $a0, $a0, %lo(ro_0)
/* 11A4 */ lh     $t2, 0xA0($s0)
/* 11A8 */ lw     $gp, 0x30($sp)
/* 11AC */ bnel   $t2, $zero, .L1240
/* 11B0 */ lui    $at, 0x4150
/* 11B4 */ lhu    $t4, 0x290($s1)
/* 11B8 */ lwc1   $f16, 0x68($sp)
/* 11BC */ lui    $at, 0x4170
/* 11C0 */ andi   $t3, $t4, 0x400
/* 11C4 */ beql   $t3, $zero, .L1240
/* 11C8 */ lui    $at, 0x4150
/* 11CC */ mtc1   $at, $f4
/* 11D0 */ nop
/* 11D4 */ c.lt.s $f16, $f4
/* 11D8 */ nop
/* 11DC */ bc1fl  .L1240
/* 11E0 */ lui    $at, 0x4150
/* 11E4 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 11E8 */ sw     $zero, 0x10($sp)
/* 11EC */ sw     $zero, 0x14($sp)
/* 11F0 */ lw     $t5, 0x0($t5)
/* 11F4 */ sw     $zero, 0x18($sp)
/* 11F8 */ or     $a0, $s0, $zero
/* 11FC */ lw     $t6, 0x0($t5)
/* 1200 */ addiu  $a1, $zero, 0xB5B
/* 1204 */ addiu  $a2, $zero, 0x7F
/* 1208 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 120C */ or     $a3, $zero, $zero
/* 1210 */ jalr   $t9
/* 1214 */ nop
/* 1218 */ lw     $gp, 0x30($sp)
/* 121C */ or     $a0, $s0, $zero
/* 1220 */ addiu  $a1, $zero, 0x2
/* 1224 */ lw     $t9, GOT_objSetAnim($gp)
/* 1228 */ addiu  $a2, $zero, 0x0
/* 122C */ or     $a3, $zero, $zero
/* 1230 */ jalr   $t9
/* 1234 */ nop
/* 1238 */ lw     $gp, 0x30($sp)
/* 123C */ lui    $at, 0x4150
.L1240:
/* 1240 */ mtc1   $at, $f6
/* 1244 */ lwc1   $f10, 0x68($sp)
/* 1248 */ c.lt.s $f10, $f6
/* 124C */ nop
/* 1250 */ bc1t   .L1298
/* 1254 */ nop
/* 1258 */ lhu    $t7, 0x290($s1)
/* 125C */ andi   $t8, $t7, 0x10
/* 1260 */ beql   $t8, $zero, .L14B0
/* 1264 */ lw     $t1, 0x88($sp)
/* 1268 */ lw     $t1, 0x54($s0)
/* 126C */ lui    $at, 0x4248
/* 1270 */ lh     $t2, 0x58($t1)
/* 1274 */ andi   $t4, $t2, 0x8
/* 1278 */ beql   $t4, $zero, .L14B0
/* 127C */ lw     $t1, 0x88($sp)
/* 1280 */ mtc1   $at, $f18
/* 1284 */ nop
/* 1288 */ c.lt.s $f10, $f18
/* 128C */ nop
/* 1290 */ bc1fl  .L14B0
/* 1294 */ lw     $t1, 0x88($sp)
.L1298:
/* 1298 */ lw     $t0, GOT_data($gp)
/* 129C */ addiu  $at, $zero, 0x2
/* 12A0 */ addiu  $t0, $t0, %lo(data_14)
/* 12A4 */ lbu    $t3, 0x0($t0)
/* 12A8 */ addiu  $t5, $t3, 0x1
/* 12AC */ sb     $t5, 0x0($t0)
/* 12B0 */ lh     $t6, 0xA0($s0)
/* 12B4 */ bne    $t6, $at, .L131C
/* 12B8 */ nop
/* 12BC */ lw     $at, GOT_ro($gp)
/* 12C0 */ lwc1   $f0, 0x98($s0)
/* 12C4 */ lwc1   $f8, %lo(ro_68)($at)
/* 12C8 */ c.lt.s $f8, $f0
/* 12CC */ nop
/* 12D0 */ bc1f   .L131C
/* 12D4 */ nop
/* 12D8 */ lw     $at, GOT_ro($gp)
/* 12DC */ lw     $a0, 0x88($sp)
/* 12E0 */ lui    $a1, 0x6
/* 12E4 */ lwc1   $f16, %lo(ro_6C)($at)
/* 12E8 */ c.lt.s $f0, $f16
/* 12EC */ nop
/* 12F0 */ bc1f   .L131C
/* 12F4 */ nop
/* 12F8 */ lw     $t9, GOT_objSendMessage($gp)
/* 12FC */ ori    $a1, $a1, 0x4
/* 1300 */ or     $a2, $s0, $zero
/* 1304 */ jalr   $t9
/* 1308 */ addiu  $a3, $zero, 0x1
/* 130C */ lw     $gp, 0x30($sp)
/* 1310 */ lw     $t0, GOT_data($gp)
/* 1314 */ addiu  $t0, $t0, %lo(data_14)
/* 1318 */ sb     $zero, 0x0($t0)
.L131C:
/* 131C */ lw     $t9, GOT_bitTableGet($gp)
/* 1320 */ addiu  $a0, $zero, 0x1D9
/* 1324 */ jalr   $t9
/* 1328 */ nop
/* 132C */ lw     $gp, 0x30($sp)
/* 1330 */ lw     $t0, GOT_data($gp)
/* 1334 */ beqz   $v0, .L1350
/* 1338 */ addiu  $t0, $t0, %lo(data_14)
/* 133C */ sb     $zero, 0x0($t0)
/* 1340 */ lhu    $v0, 0x290($s1)
/* 1344 */ andi   $t9, $v0, 0x10
/* 1348 */ b      .L1410
/* 134C */ or     $v0, $t9, $zero
.L1350:
/* 1350 */ lbu    $v1, 0x0($t0)
/* 1354 */ slti   $at, $v1, 0x3
/* 1358 */ beqz   $at, .L137C
/* 135C */ nop
/* 1360 */ lhu    $v0, 0x290($s1)
/* 1364 */ slti   $at, $v1, 0x3
/* 1368 */ andi   $t7, $v0, 0x10
/* 136C */ beqz   $t7, .L1410
/* 1370 */ or     $v0, $t7, $zero
/* 1374 */ bnez   $at, .L1410
/* 1378 */ nop
.L137C:
/* 137C */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 1380 */ sw     $zero, 0x10($sp)
/* 1384 */ sw     $zero, 0x14($sp)
/* 1388 */ lw     $t8, 0x0($t8)
/* 138C */ sw     $zero, 0x18($sp)
/* 1390 */ or     $a0, $s0, $zero
/* 1394 */ lw     $t1, 0x0($t8)
/* 1398 */ addiu  $a1, $zero, 0x7F8
/* 139C */ addiu  $a2, $zero, 0x7F
/* 13A0 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 13A4 */ or     $a3, $zero, $zero
/* 13A8 */ jalr   $t9
/* 13AC */ nop
/* 13B0 */ lw     $gp, 0x30($sp)
/* 13B4 */ lhu    $t2, 0x290($s1)
/* 13B8 */ lw     $a0, 0x88($sp)
/* 13BC */ lw     $t0, GOT_data($gp)
/* 13C0 */ andi   $t4, $t2, 0x10
/* 13C4 */ bnez   $t4, .L13F4
/* 13C8 */ addiu  $t0, $t0, %lo(data_14)
/* 13CC */ lw     $t9, GOT_objSendMessage($gp)
/* 13D0 */ lui    $a1, 0x6
/* 13D4 */ ori    $a1, $a1, 0x4
/* 13D8 */ or     $a2, $s0, $zero
/* 13DC */ jalr   $t9
/* 13E0 */ addiu  $a3, $zero, 0x1
/* 13E4 */ lw     $gp, 0x30($sp)
/* 13E8 */ lw     $t0, GOT_data($gp)
/* 13EC */ b      .L1400
/* 13F0 */ addiu  $t0, $t0, %lo(data_14)
.L13F4:
/* 13F4 */ lbu    $t5, 0x295($s1)
/* 13F8 */ ori    $t6, $t5, 0x80
/* 13FC */ sb     $t6, 0x295($s1)
.L1400:
/* 1400 */ sb     $zero, 0x0($t0)
/* 1404 */ lhu    $v0, 0x290($s1)
/* 1408 */ andi   $t7, $v0, 0x10
/* 140C */ or     $v0, $t7, $zero
.L1410:
/* 1410 */ bnel   $v0, $zero, .L1458
/* 1414 */ lwc1   $f6, 0x24($s0)
/* 1418 */ lwc1   $f6, 0x24($s0)
/* 141C */ lui    $at, 0x41D0
/* 1420 */ mtc1   $at, $f0
/* 1424 */ neg.s  $f10, $f6
/* 1428 */ lwc1   $f6, 0x2C($s0)
/* 142C */ mul.s  $f18, $f10, $f0
/* 1430 */ lwc1   $f4, 0xC($s0)
/* 1434 */ neg.s  $f10, $f6
/* 1438 */ lwc1   $f16, 0x14($s0)
/* 143C */ add.s  $f8, $f4, $f18
/* 1440 */ mul.s  $f4, $f10, $f0
/* 1444 */ swc1   $f8, 0xC($s0)
/* 1448 */ add.s  $f18, $f16, $f4
/* 144C */ b      .L148C
/* 1450 */ swc1   $f18, 0x14($s0)
/* 1454 */ lwc1   $f6, 0x24($s0)
.L1458:
/* 1458 */ lui    $at, 0x4100
/* 145C */ mtc1   $at, $f0
/* 1460 */ neg.s  $f10, $f6
/* 1464 */ lwc1   $f6, 0x2C($s0)
/* 1468 */ mul.s  $f16, $f10, $f0
/* 146C */ lwc1   $f8, 0xC($s0)
/* 1470 */ neg.s  $f10, $f6
/* 1474 */ lwc1   $f18, 0x14($s0)
/* 1478 */ add.s  $f4, $f8, $f16
/* 147C */ mul.s  $f8, $f10, $f0
/* 1480 */ swc1   $f4, 0xC($s0)
/* 1484 */ add.s  $f16, $f18, $f8
/* 1488 */ swc1   $f16, 0x14($s0)
.L148C:
/* 148C */ lw     $t9, GOT_mathRnd($gp)
/* 1490 */ or     $a0, $zero, $zero
/* 1494 */ addiu  $a1, $zero, 0x14
/* 1498 */ jalr   $t9
/* 149C */ nop
/* 14A0 */ lw     $gp, 0x30($sp)
/* 14A4 */ addiu  $t8, $v0, 0x64
/* 14A8 */ sh     $t8, 0x284($s1)
/* 14AC */ lw     $t1, 0x88($sp)
.L14B0:
/* 14B0 */ lw     $t9, GOT_arctan2f($gp)
/* 14B4 */ lwc1   $f6, 0xC($s0)
/* 14B8 */ lwc1   $f18, 0x14($s0)
/* 14BC */ lwc1   $f4, 0xC($t1)
/* 14C0 */ lwc1   $f10, 0x14($t1)
/* 14C4 */ sub.s  $f12, $f4, $f6
/* 14C8 */ jalr   $t9
/* 14CC */ sub.s  $f14, $f10, $f18
/* 14D0 */ lwc1   $f0, 0x24($s0)
/* 14D4 */ lwc1   $f2, 0x2C($s0)
/* 14D8 */ mtc1   $zero, $f4
/* 14DC */ mul.s  $f8, $f0, $f0
/* 14E0 */ lw     $gp, 0x30($sp)
/* 14E4 */ addiu  $t9, $v0, 0x7FFF
/* 14E8 */ mul.s  $f16, $f2, $f2
/* 14EC */ sh     $t9, 0x0($s0)
/* 14F0 */ add.s  $f12, $f8, $f16
/* 14F4 */ c.eq.s $f12, $f4
/* 14F8 */ nop
/* 14FC */ bc1tl  .L151C
/* 1500 */ lh     $v0, 0xA0($s0)
/* 1504 */ lw     $t9, GOT_sqrtf($gp)
/* 1508 */ jalr   $t9
/* 150C */ nop
/* 1510 */ lw     $gp, 0x30($sp)
/* 1514 */ swc1   $f0, 0x64($sp)
/* 1518 */ lh     $v0, 0xA0($s0)
.L151C:
/* 151C */ addiu  $at, $zero, 0x1
/* 1520 */ beqz   $v0, .L1540
/* 1524 */ nop
/* 1528 */ beq    $v0, $at, .L1568
/* 152C */ addiu  $at, $zero, 0x2
/* 1530 */ beq    $v0, $at, .L1558
/* 1534 */ nop
/* 1538 */ b      .L1574
/* 153C */ nop
.L1540:
/* 1540 */ lw     $at, GOT_ro($gp)
/* 1544 */ lwc1   $f10, 0x64($sp)
/* 1548 */ lwc1   $f6, %lo(ro_70)($at)
/* 154C */ mul.s  $f18, $f6, $f10
/* 1550 */ b      .L1574
/* 1554 */ swc1   $f18, 0x280($s1)
.L1558:
/* 1558 */ lw     $at, GOT_ro($gp)
/* 155C */ lwc1   $f8, %lo(ro_74)($at)
/* 1560 */ b      .L1574
/* 1564 */ swc1   $f8, 0x280($s1)
.L1568:
/* 1568 */ lw     $at, GOT_ro($gp)
/* 156C */ lwc1   $f16, %lo(ro_78)($at)
/* 1570 */ swc1   $f16, 0x280($s1)
.L1574:
/* 1574 */ lw     $t2, GOT_D_8008C950($gp)
/* 1578 */ or     $a0, $s0, $zero
/* 157C */ lw     $a1, 0x280($s1)
/* 1580 */ lbu    $t2, 0x0($t2)
/* 1584 */ lui    $at, 0x4F80
/* 1588 */ mtc1   $t2, $f4
/* 158C */ bgez   $t2, .L15A0
/* 1590 */ cvt.s.w $f4, $f4
/* 1594 */ mtc1   $at, $f6
/* 1598 */ nop
/* 159C */ add.s  $f4, $f4, $f6
.L15A0:
/* 15A0 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 15A4 */ mfc1   $a2, $f4
/* 15A8 */ or     $a3, $zero, $zero
/* 15AC */ jalr   $t9
/* 15B0 */ nop
/* 15B4 */ beqz   $v0, .L15E4
/* 15B8 */ lw     $gp, 0x30($sp)
/* 15BC */ lh     $t4, 0xA0($s0)
/* 15C0 */ or     $a0, $s0, $zero
/* 15C4 */ beqz   $t4, .L15E4
/* 15C8 */ nop
/* 15CC */ lw     $t9, GOT_objSetAnim($gp)
/* 15D0 */ or     $a1, $zero, $zero
/* 15D4 */ addiu  $a2, $zero, 0x0
/* 15D8 */ jalr   $t9
/* 15DC */ or     $a3, $zero, $zero
/* 15E0 */ lw     $gp, 0x30($sp)
.L15E4:
/* 15E4 */ lw     $at, GOT_D_8008C958($gp)
/* 15E8 */ lwc1   $f10, 0x24($s0)
/* 15EC */ lwc1   $f16, 0xC($s0)
/* 15F0 */ lwc1   $f18, 0x0($at)
/* 15F4 */ lw     $at, GOT_D_8008C958($gp)
/* 15F8 */ lwc1   $f6, 0x2C($s0)
/* 15FC */ mul.s  $f8, $f10, $f18
/* 1600 */ add.s  $f4, $f16, $f8
/* 1604 */ lwc1   $f16, 0x14($s0)
/* 1608 */ swc1   $f4, 0xC($s0)
/* 160C */ lwc1   $f10, 0x0($at)
/* 1610 */ mul.s  $f18, $f6, $f10
/* 1614 */ add.s  $f8, $f16, $f18
/* 1618 */ swc1   $f8, 0x14($s0)
/* 161C */ b      .L1700
/* 1620 */ lb     $v0, 0x292($s1)
.L1624:
/* 1624 */ lb     $v0, 0x292($s1)
/* 1628 */ addiu  $at, $zero, 0x1
/* 162C */ bne    $v0, $at, .L1700
/* 1630 */ lui    $at, 0xBF80
/* 1634 */ mtc1   $at, $f12
/* 1638 */ lwc1   $f14, 0x28($s0)
/* 163C */ c.lt.s $f12, $f14
/* 1640 */ nop
/* 1644 */ bc1fl  .L166C
/* 1648 */ lwc1   $f2, 0x10($s0)
/* 164C */ lw     $at, GOT_ro($gp)
/* 1650 */ lwc1   $f4, %lo(ro_7C)($at)
/* 1654 */ lw     $at, GOT_D_8008C958($gp)
/* 1658 */ lwc1   $f6, 0x0($at)
/* 165C */ mul.s  $f10, $f4, $f6
/* 1660 */ add.s  $f16, $f14, $f10
/* 1664 */ swc1   $f16, 0x28($s0)
/* 1668 */ lwc1   $f2, 0x10($s0)
.L166C:
/* 166C */ lwc1   $f0, 0x270($s1)
/* 1670 */ c.lt.s $f2, $f0
/* 1674 */ nop
/* 1678 */ bc1f   .L16E4
/* 167C */ nop
/* 1680 */ mtc1   $zero, $f18
/* 1684 */ swc1   $f0, 0x10($s0)
/* 1688 */ addiu  $t3, $zero, 0x3
/* 168C */ swc1   $f18, 0x28($s0)
/* 1690 */ sb     $t3, 0x292($s1)
/* 1694 */ lw     $t9, GOT_mathRnd($gp)
/* 1698 */ or     $a0, $zero, $zero
/* 169C */ addiu  $a1, $zero, 0x14
/* 16A0 */ jalr   $t9
/* 16A4 */ nop
/* 16A8 */ lwc1   $f0, 0x264($s1)
/* 16AC */ lw     $gp, 0x30($sp)
/* 16B0 */ addiu  $t5, $v0, 0x32
/* 16B4 */ add.s  $f8, $f0, $f0
/* 16B8 */ sh     $t5, 0x284($s1)
/* 16BC */ or     $a0, $s0, $zero
/* 16C0 */ or     $a1, $zero, $zero
/* 16C4 */ swc1   $f8, 0x264($s1)
/* 16C8 */ lw     $t9, GOT_objSetAnim($gp)
/* 16CC */ addiu  $a2, $zero, 0x0
/* 16D0 */ or     $a3, $zero, $zero
/* 16D4 */ jalr   $t9
/* 16D8 */ nop
/* 16DC */ lw     $gp, 0x30($sp)
/* 16E0 */ lwc1   $f2, 0x10($s0)
.L16E4:
/* 16E4 */ lw     $at, GOT_D_8008C958($gp)
/* 16E8 */ lwc1   $f4, 0x28($s0)
/* 16EC */ lwc1   $f6, 0x0($at)
/* 16F0 */ mul.s  $f10, $f4, $f6
/* 16F4 */ add.s  $f16, $f2, $f10
/* 16F8 */ swc1   $f16, 0x10($s0)
/* 16FC */ lb     $v0, 0x292($s1)
.L1700:
/* 1700 */ addiu  $at, $zero, 0x1
.L1704:
/* 1704 */ bne    $v0, $at, .L1728
/* 1708 */ nop
/* 170C */ lw     $at, GOT_D_8008C958($gp)
/* 1710 */ lwc1   $f18, 0x28($s0)
/* 1714 */ lwc1   $f6, 0x10($s0)
/* 1718 */ lwc1   $f8, 0x0($at)
/* 171C */ mul.s  $f4, $f18, $f8
/* 1720 */ add.s  $f10, $f6, $f4
/* 1724 */ swc1   $f10, 0x10($s0)
.L1728:
/* 1728 */ lw     $t9, GOT_mathRnd($gp)
/* 172C */ or     $a0, $zero, $zero
/* 1730 */ addiu  $a1, $zero, 0x32
/* 1734 */ jalr   $t9
/* 1738 */ nop
/* 173C */ bnez   $v0, .L179C
/* 1740 */ lw     $gp, 0x30($sp)
/* 1744 */ lw     $t9, GOT_mathRnd($gp)
/* 1748 */ or     $a0, $zero, $zero
/* 174C */ addiu  $a1, $zero, 0x2
/* 1750 */ jalr   $t9
/* 1754 */ nop
/* 1758 */ lw     $gp, 0x30($sp)
/* 175C */ sw     $zero, 0x10($sp)
/* 1760 */ sw     $zero, 0x14($sp)
/* 1764 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 1768 */ sw     $zero, 0x18($sp)
/* 176C */ addiu  $a1, $v0, 0x7BB
/* 1770 */ lw     $t7, 0x0($t7)
/* 1774 */ andi   $t6, $a1, 0xFFFF
/* 1778 */ or     $a1, $t6, $zero
/* 177C */ lw     $t8, 0x0($t7)
/* 1780 */ or     $a0, $s0, $zero
/* 1784 */ addiu  $a2, $zero, 0x7F
/* 1788 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 178C */ or     $a3, $zero, $zero
/* 1790 */ jalr   $t9
/* 1794 */ nop
/* 1798 */ lw     $gp, 0x30($sp)
.L179C:
/* 179C */ lw     $ra, 0x34($sp)
.L17A0:
/* 17A0 */ lw     $s0, 0x28($sp)
/* 17A4 */ lw     $s1, 0x2C($sp)
/* 17A8 */ jr     $ra
/* 17AC */ addiu  $sp, $sp, 0x90

# export 2
glabel WM_WallCrawler_update
/* 17B0 */ lui    $gp, 0x0
/* 17B4 */ ori    $gp, $gp, 0x0
/* 17B8 */ nop
/* 17BC */ addiu  $sp, $sp, -0x38
/* 17C0 */ sw     $ra, 0x24($sp)
/* 17C4 */ sw     $gp, 0x20($sp)
/* 17C8 */ sw     $a0, 0x38($sp)
/* 17CC */ lw     $at, GOT_ro($gp)
/* 17D0 */ lw     $t6, 0x38($sp)
/* 17D4 */ lwc1   $f4, %lo(ro_80)($at)
/* 17D8 */ lw     $v1, 0xB8($t6)
/* 17DC */ swc1   $f4, 0x2C($sp)
/* 17E0 */ lb     $t8, 0x295($v1)
/* 17E4 */ bgezl  $t8, .L187C
/* 17E8 */ lw     $ra, 0x24($sp)
/* 17EC */ lhu    $t9, 0x290($v1)
/* 17F0 */ addiu  $a0, $zero, 0xB
/* 17F4 */ andi   $t0, $t9, 0x10
/* 17F8 */ bnez   $t0, .L1820
/* 17FC */ nop
/* 1800 */ lw     $t9, GOT_objGetPlayer($gp)
/* 1804 */ sw     $v1, 0x34($sp)
/* 1808 */ jalr   $t9
/* 180C */ nop
/* 1810 */ lw     $gp, 0x20($sp)
/* 1814 */ lw     $v1, 0x34($sp)
/* 1818 */ b      .L1840
/* 181C */ or     $a0, $v0, $zero
.L1820:
/* 1820 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 1824 */ lw     $a1, 0x38($sp)
/* 1828 */ addiu  $a2, $sp, 0x2C
/* 182C */ jalr   $t9
/* 1830 */ sw     $v1, 0x34($sp)
/* 1834 */ lw     $gp, 0x20($sp)
/* 1838 */ lw     $v1, 0x34($sp)
/* 183C */ or     $a0, $v0, $zero
.L1840:
/* 1840 */ lw     $t9, GOT_objAddHit($gp)
/* 1844 */ lw     $a1, 0x38($sp)
/* 1848 */ addiu  $a2, $zero, 0xB
/* 184C */ addiu  $a3, $zero, 0x1
/* 1850 */ sw     $zero, 0x10($sp)
/* 1854 */ jalr   $t9
/* 1858 */ sw     $v1, 0x34($sp)
/* 185C */ lw     $v1, 0x34($sp)
/* 1860 */ lw     $gp, 0x20($sp)
/* 1864 */ addiu  $t1, $zero, 0x6
/* 1868 */ lbu    $t2, 0x295($v1)
/* 186C */ sb     $t1, 0x292($v1)
/* 1870 */ andi   $t3, $t2, 0xFF7F
/* 1874 */ sb     $t3, 0x295($v1)
/* 1878 */ lw     $ra, 0x24($sp)
.L187C:
/* 187C */ addiu  $sp, $sp, 0x38
/* 1880 */ jr     $ra
/* 1884 */ nop

# export 3
glabel WM_WallCrawler_print
/* 1888 */ lui    $gp, 0x0
/* 188C */ ori    $gp, $gp, 0x0
/* 1890 */ nop
/* 1894 */ addiu  $sp, $sp, -0x28
/* 1898 */ sw     $ra, 0x24($sp)
/* 189C */ sw     $gp, 0x20($sp)
/* 18A0 */ sw     $a1, 0x2C($sp)
/* 18A4 */ lw     $v1, 0xB8($a0)
/* 18A8 */ lhu    $t6, 0x290($v1)
/* 18AC */ andi   $t7, $t6, 0x40
/* 18B0 */ beql   $t7, $zero, .L1904
/* 18B4 */ lb     $t4, 0x3F($sp)
/* 18B8 */ lbu    $v0, 0x36($a0)
/* 18BC */ slti   $at, $v0, 0xFF
/* 18C0 */ beql   $at, $zero, .L1904
/* 18C4 */ lb     $t4, 0x3F($sp)
/* 18C8 */ lw     $a1, GOT_D_8008C950($gp)
/* 18CC */ addiu  $t8, $zero, 0xFF
/* 18D0 */ addiu  $t0, $zero, 0xFF
/* 18D4 */ lbu    $a1, 0x0($a1)
/* 18D8 */ subu   $t9, $t8, $a1
/* 18DC */ slt    $at, $t9, $v0
/* 18E0 */ beqz   $at, .L18FC
/* 18E4 */ addu   $t3, $v0, $a1
/* 18E8 */ sb     $t0, 0x36($a0)
/* 18EC */ lhu    $t1, 0x290($v1)
/* 18F0 */ andi   $t2, $t1, 0xFFBF
/* 18F4 */ b      .L1900
/* 18F8 */ sh     $t2, 0x290($v1)
.L18FC:
/* 18FC */ sb     $t3, 0x36($a0)
.L1900:
/* 1900 */ lb     $t4, 0x3F($sp)
.L1904:
/* 1904 */ beql   $t4, $zero, .L1940
/* 1908 */ lw     $ra, 0x24($sp)
/* 190C */ lh     $t5, 0x288($v1)
/* 1910 */ lw     $t6, 0x38($sp)
/* 1914 */ lui    $at, 0x3F80
/* 1918 */ bnel   $t5, $zero, .L1940
/* 191C */ lw     $ra, 0x24($sp)
/* 1920 */ lw     $t9, GOT_objDrawModel($gp)
/* 1924 */ mtc1   $at, $f4
/* 1928 */ lw     $a1, 0x2C($sp)
/* 192C */ sw     $t6, 0x10($sp)
/* 1930 */ jalr   $t9
/* 1934 */ swc1   $f4, 0x14($sp)
/* 1938 */ lw     $gp, 0x20($sp)
/* 193C */ lw     $ra, 0x24($sp)
.L1940:
/* 1940 */ addiu  $sp, $sp, 0x28
/* 1944 */ jr     $ra
/* 1948 */ nop

# export 4
glabel WM_WallCrawler_free
/* 194C */ lui    $gp, 0x0
/* 1950 */ ori    $gp, $gp, 0x0
/* 1954 */ nop
/* 1958 */ addiu  $sp, $sp, -0x28
/* 195C */ sw     $ra, 0x1C($sp)
/* 1960 */ sw     $gp, 0x18($sp)
/* 1964 */ sw     $a1, 0x2C($sp)
/* 1968 */ or     $a2, $a0, $zero
/* 196C */ lw     $v0, 0xB8($a2)
/* 1970 */ lw     $a1, 0x260($v0)
/* 1974 */ beqz   $a1, .L19B0
/* 1978 */ nop
/* 197C */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 1980 */ sw     $v0, 0x24($sp)
/* 1984 */ sw     $a2, 0x28($sp)
/* 1988 */ lw     $t6, 0x0($t6)
/* 198C */ or     $a0, $a1, $zero
/* 1990 */ lw     $t7, 0x0($t6)
/* 1994 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 1998 */ jalr   $t9
/* 199C */ nop
/* 19A0 */ lw     $v0, 0x24($sp)
/* 19A4 */ lw     $gp, 0x18($sp)
/* 19A8 */ lw     $a2, 0x28($sp)
/* 19AC */ sw     $zero, 0x260($v0)
.L19B0:
/* 19B0 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 19B4 */ or     $a0, $a2, $zero
/* 19B8 */ addiu  $a1, $zero, 0x4
/* 19BC */ jalr   $t9
/* 19C0 */ nop
/* 19C4 */ lw     $gp, 0x18($sp)
/* 19C8 */ lw     $ra, 0x1C($sp)
/* 19CC */ addiu  $sp, $sp, 0x28
/* 19D0 */ jr     $ra
/* 19D4 */ nop

# export 5
glabel WM_WallCrawler_getModelFlags
/* 19D8 */ sw     $a0, 0x0($sp)
/* 19DC */ or     $v0, $zero, $zero
/* 19E0 */ jr     $ra
/* 19E4 */ nop

# export 6
glabel WM_WallCrawler_getStateSize
/* 19E8 */ sw     $a0, 0x0($sp)
/* 19EC */ sw     $a1, 0x4($sp)
/* 19F0 */ addiu  $v0, $zero, 0x298
/* 19F4 */ jr     $ra
/* 19F8 */ nop

# tilts the object to the normal at 4-0xC of its state
glabel WM_WallCrawler_alignToSurface
/* 19FC */ lui    $gp, 0x0
/* 1A00 */ ori    $gp, $gp, 0x0
/* 1A04 */ nop
/* 1A08 */ addiu  $sp, $sp, -0x50
/* 1A0C */ mtc1   $zero, $f0
/* 1A10 */ sw     $ra, 0x1C($sp)
/* 1A14 */ sw     $gp, 0x18($sp)
/* 1A18 */ sw     $a0, 0x50($sp)
/* 1A1C */ or     $a2, $a1, $zero
/* 1A20 */ lwc1   $f4, 0x4($a2)
/* 1A24 */ lui    $at, 0x3F80
/* 1A28 */ mtc1   $at, $f10
/* 1A2C */ swc1   $f4, 0x2C($sp)
/* 1A30 */ lwc1   $f6, 0x8($a2)
/* 1A34 */ lw     $t6, 0x50($sp)
/* 1A38 */ lw     $t9, GOT_vec3fRotate($gp)
/* 1A3C */ swc1   $f6, 0x30($sp)
/* 1A40 */ lwc1   $f8, 0xC($a2)
/* 1A44 */ swc1   $f0, 0x44($sp)
/* 1A48 */ swc1   $f0, 0x48($sp)
/* 1A4C */ swc1   $f0, 0x4C($sp)
/* 1A50 */ sh     $zero, 0x3C($sp)
/* 1A54 */ sh     $zero, 0x3A($sp)
/* 1A58 */ swc1   $f10, 0x40($sp)
/* 1A5C */ swc1   $f8, 0x34($sp)
/* 1A60 */ lh     $t7, 0x0($t6)
/* 1A64 */ addiu  $a0, $sp, 0x38
/* 1A68 */ addiu  $a1, $sp, 0x2C
/* 1A6C */ jalr   $t9
/* 1A70 */ sh     $t7, 0x38($sp)
/* 1A74 */ lw     $gp, 0x18($sp)
/* 1A78 */ lwc1   $f12, 0x2C($sp)
/* 1A7C */ lwc1   $f14, 0x30($sp)
/* 1A80 */ lw     $t9, GOT_arctan2f($gp)
/* 1A84 */ jalr   $t9
/* 1A88 */ nop
/* 1A8C */ lw     $gp, 0x18($sp)
/* 1A90 */ sw     $v0, 0x28($sp)
/* 1A94 */ lwc1   $f12, 0x34($sp)
/* 1A98 */ lw     $t9, GOT_arctan2f($gp)
/* 1A9C */ lwc1   $f14, 0x30($sp)
/* 1AA0 */ jalr   $t9
/* 1AA4 */ nop
/* 1AA8 */ lw     $v1, 0x50($sp)
/* 1AAC */ lw     $gp, 0x18($sp)
/* 1AB0 */ sh     $v0, 0x2($v1)
/* 1AB4 */ lw     $t8, 0x28($sp)
/* 1AB8 */ sh     $t8, 0x4($v1)
/* 1ABC */ lw     $ra, 0x1C($sp)
/* 1AC0 */ jr     $ra
/* 1AC4 */ addiu  $sp, $sp, 0x50

# sequence callback; sets state 1
glabel WM_WallCrawler_seqCallback
/* 1AC8 */ sw     $a1, 0x4($sp)
/* 1ACC */ sw     $a2, 0x8($sp)
/* 1AD0 */ lw     $v1, 0xB8($a0)
/* 1AD4 */ addiu  $t6, $zero, 0x1
/* 1AD8 */ or     $v0, $zero, $zero
/* 1ADC */ sb     $t6, 0x292($v1)
/* 1AE0 */ jr     $ra
/* 1AE4 */ nop

# deletes it if created by code, else takes it out of the lists and hides it
glabel WM_WallCrawler_remove
/* 1AE8 */ lui    $gp, 0x0
/* 1AEC */ ori    $gp, $gp, 0x0
/* 1AF0 */ nop
/* 1AF4 */ addiu  $sp, $sp, -0x20
/* 1AF8 */ sw     $s0, 0x14($sp)
/* 1AFC */ or     $s0, $a0, $zero
/* 1B00 */ sw     $ra, 0x1C($sp)
/* 1B04 */ sw     $gp, 0x18($sp)
/* 1B08 */ lw     $v0, 0x4C($s0)
/* 1B0C */ lw     $t6, 0x14($v0)
/* 1B10 */ bnez   $t6, .L1B44
/* 1B14 */ nop
/* 1B18 */ lw     $t9, GOT_func_800267A4($gp)
/* 1B1C */ or     $a0, $s0, $zero
/* 1B20 */ jalr   $t9
/* 1B24 */ nop
/* 1B28 */ lw     $gp, 0x18($sp)
/* 1B2C */ or     $a0, $s0, $zero
/* 1B30 */ lw     $t9, GOT_objDelete($gp)
/* 1B34 */ jalr   $t9
/* 1B38 */ nop
/* 1B3C */ b      .L1B90
/* 1B40 */ lw     $gp, 0x18($sp)
.L1B44:
/* 1B44 */ lw     $t9, GOT_objListRemove($gp)
/* 1B48 */ or     $a0, $s0, $zero
/* 1B4C */ jalr   $t9
/* 1B50 */ nop
/* 1B54 */ lw     $gp, 0x18($sp)
/* 1B58 */ or     $a0, $s0, $zero
/* 1B5C */ lw     $t9, GOT_func_800267A4($gp)
/* 1B60 */ jalr   $t9
/* 1B64 */ nop
/* 1B68 */ lw     $gp, 0x18($sp)
/* 1B6C */ or     $a0, $s0, $zero
/* 1B70 */ addiu  $a1, $zero, 0x4
/* 1B74 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 1B78 */ jalr   $t9
/* 1B7C */ nop
/* 1B80 */ lh     $t7, 0x6($s0)
/* 1B84 */ lw     $gp, 0x18($sp)
/* 1B88 */ ori    $t8, $t7, 0x4000
/* 1B8C */ sh     $t8, 0x6($s0)
.L1B90:
/* 1B90 */ lw     $ra, 0x1C($sp)
/* 1B94 */ lw     $s0, 0x14($sp)
/* 1B98 */ addiu  $sp, $sp, 0x20
/* 1B9C */ jr     $ra
/* 1BA0 */ nop
/* 1BA4 */ nop
/* 1BA8 */ nop
/* 1BAC */ nop

dll_rodata
ro_0:
    .asciz " Range %f  "
    .balign 4
    .asciz " Set MOve "
    .balign 4
    .asciz " BITE "
    .balign 4
    .asciz " Free CRawler"
    .balign 4
    .asciz " Deactivateing Crawler "
    .balign 4
ro_48:
    .word 0x461C4000  # 10000f
ro_4C:
    .word 0x3DCCCCCD  # 0.1f
ro_50:
    .word 0x3ECCCCCD  # 0.4f
ro_54:
    .word 0x3F733333  # 0.95f
ro_58:
    .word 0xBD851EB8  # -0.065f
ro_5C:
    .word 0x461C4000  # 10000f
ro_60:
    .word 0xBDCCCCCD  # -0.1f
ro_64:
    .word 0x461C4000  # 10000f
ro_68:
    .word 0x3E99999A  # 0.3f
ro_6C:
    .word 0x3F333333  # 0.7f
ro_70:
    .word 0x3D851EB8  # 0.065f
ro_74:
    .word 0x3CF5C28F  # 0.03f
ro_78:
    .word 0x3C23D70A  # 0.01f
ro_7C:
    .word 0xBC23D70A  # -0.01f
ro_80:
    .word 0x47C35000  # 100000f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000002
    .word 0x00040001
    .word 0x000C03F7
    .word 0x0167050C
data_10:
    .word 0x3DCCCCCD  # 0.1f
data_14:
    .word 0x00000000
data_18:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_24:
    .word 0x41200000  # 10f
    .word 0x00000000
    .word 0x00000000
