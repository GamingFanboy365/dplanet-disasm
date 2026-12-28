# DLL 538 (id 0x8149): DIMLavaSmash (objects: DIMLavaSmash)
# text 0x480, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DIMLavaSmash_ctor
dll_dtor   DIMLavaSmash_dtor
dll_export DIMLavaSmash_setup  # 0
dll_export DIMLavaSmash_control  # 1
dll_export DIMLavaSmash_update  # 2
dll_export DIMLavaSmash_print  # 3
dll_export DIMLavaSmash_free  # 4
dll_export DIMLavaSmash_getModelFlags  # 5
dll_export DIMLavaSmash_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import gDLL_animseq, 0x14
got_import objDrawModel, 0x18
got_import objGetHit, 0x1C
got_import gDLL_amsfx, 0x20
got_import bitTableSet, 0x24
got_import trackFindBlock, 0x28
got_import trackGetBlockByIndex, 0x2C
dll_gp_relocs
    .word DIMLavaSmash_setup
    .word DIMLavaSmash_control
    .word DIMLavaSmash_print
    .word DIMLavaSmash_seqCallback
    .word DIMLavaSmash_showBroken
dll_data_relocs
dll_got_end

dll_text

glabel DIMLavaSmash_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIMLavaSmash_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIMLavaSmash_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ sw     $a2, 0x30($sp)
/* 0030 */ or     $a2, $a0, $zero
/* 0034 */ or     $s0, $a1, $zero
/* 0038 */ sw     $ra, 0x1C($sp)
/* 003C */ sw     $gp, 0x18($sp)
/* 0040 */ sw     $a0, 0x28($sp)
/* 0044 */ lb     $t6, 0x18($s0)
/* 0048 */ lw     $t8, GOT_text($gp)
/* 004C */ lw     $a3, 0xB8($a2)
/* 0050 */ sll    $t7, $t6, 8
/* 0054 */ addiu  $t8, $t8, %lo(DIMLavaSmash_seqCallback)
/* 0058 */ sh     $t7, 0x0($a2)
/* 005C */ sw     $t8, 0xBC($a2)
/* 0060 */ lh     $t9, 0x1A($s0)
/* 0064 */ sb     $t9, 0x1($a3)
/* 0068 */ lh     $t0, 0x1C($s0)
/* 006C */ sb     $t0, 0x0($a3)
/* 0070 */ lw     $t9, GOT_bitTableGet($gp)
/* 0074 */ lh     $a0, 0x1E($s0)
/* 0078 */ sw     $a2, 0x28($sp)
/* 007C */ jalr   $t9
/* 0080 */ sw     $a3, 0x24($sp)
/* 0084 */ lw     $a3, 0x24($sp)
/* 0088 */ lw     $gp, 0x18($sp)
/* 008C */ lw     $a2, 0x28($sp)
/* 0090 */ andi   $t1, $v0, 0xFF
/* 0094 */ addiu  $at, $zero, 0x1
/* 0098 */ bne    $t1, $at, .LC0
/* 009C */ sb     $v0, 0x2($a3)
/* 00A0 */ lw     $t9, GOT_text($gp)
/* 00A4 */ or     $a0, $a2, $zero
/* 00A8 */ or     $a1, $a3, $zero
/* 00AC */ addiu  $t9, $t9, %lo(DIMLavaSmash_showBroken)
/* 00B0 */ jalr   $t9
/* 00B4 */ sw     $a2, 0x28($sp)
/* 00B8 */ lw     $gp, 0x18($sp)
/* 00BC */ lw     $a2, 0x28($sp)
.LC0:
/* 00C0 */ lb     $t2, 0x19($s0)
/* 00C4 */ lw     $v0, 0x54($a2)
/* 00C8 */ sb     $t2, 0xAD($a2)
/* 00CC */ lh     $t3, 0x58($v0)
/* 00D0 */ andi   $t4, $t3, 0xFFFE
/* 00D4 */ sh     $t4, 0x58($v0)
/* 00D8 */ lhu    $t5, 0xB0($a2)
/* 00DC */ ori    $t6, $t5, 0x2000
/* 00E0 */ sh     $t6, 0xB0($a2)
/* 00E4 */ lw     $ra, 0x1C($sp)
/* 00E8 */ lw     $s0, 0x14($sp)
/* 00EC */ jr     $ra
/* 00F0 */ addiu  $sp, $sp, 0x28

# export 1
glabel DIMLavaSmash_control
/* 00F4 */ lui    $gp, 0x0
/* 00F8 */ ori    $gp, $gp, 0x0
/* 00FC */ nop
/* 0100 */ addiu  $sp, $sp, -0x20
/* 0104 */ sw     $ra, 0x1C($sp)
/* 0108 */ sw     $gp, 0x18($sp)
/* 010C */ or     $a1, $a0, $zero
/* 0110 */ lw     $v0, 0xB8($a1)
/* 0114 */ addiu  $at, $zero, 0x1
/* 0118 */ lbu    $t6, 0x2($v0)
/* 011C */ bnel   $t6, $at, .L13C
/* 0120 */ lw     $t9, 0xDC($a1)
/* 0124 */ lw     $v0, 0x54($a1)
/* 0128 */ lh     $t7, 0x58($v0)
/* 012C */ andi   $t8, $t7, 0xFFFE
/* 0130 */ b      .L184
/* 0134 */ sh     $t8, 0x58($v0)
/* 0138 */ lw     $t9, 0xDC($a1)
.L13C:
/* 013C */ bnel   $t9, $zero, .L188
/* 0140 */ lw     $ra, 0x1C($sp)
/* 0144 */ lb     $a0, 0x0($v0)
/* 0148 */ addiu  $at, $zero, -0x1
/* 014C */ beql   $a0, $at, .L180
/* 0150 */ addiu  $t2, $zero, 0x1
/* 0154 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 0158 */ sw     $a1, 0x20($sp)
/* 015C */ addiu  $a2, $zero, -0x1
/* 0160 */ lw     $t0, 0x0($t0)
/* 0164 */ lw     $t1, 0x0($t0)
/* 0168 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 016C */ jalr   $t9
/* 0170 */ nop
/* 0174 */ lw     $gp, 0x18($sp)
/* 0178 */ lw     $a1, 0x20($sp)
/* 017C */ addiu  $t2, $zero, 0x1
.L180:
/* 0180 */ sw     $t2, 0xDC($a1)
.L184:
/* 0184 */ lw     $ra, 0x1C($sp)
.L188:
/* 0188 */ addiu  $sp, $sp, 0x20
/* 018C */ jr     $ra
/* 0190 */ nop

# export 2
glabel DIMLavaSmash_update
/* 0194 */ sw     $a0, 0x0($sp)
/* 0198 */ jr     $ra
/* 019C */ nop

# export 3
glabel DIMLavaSmash_print
/* 01A0 */ lui    $gp, 0x0
/* 01A4 */ ori    $gp, $gp, 0x0
/* 01A8 */ nop
/* 01AC */ addiu  $sp, $sp, -0x28
/* 01B0 */ sw     $ra, 0x24($sp)
/* 01B4 */ sw     $gp, 0x20($sp)
/* 01B8 */ lw     $v0, 0xB8($a0)
/* 01BC */ addiu  $at, $zero, 0x2
/* 01C0 */ lb     $t7, 0x3F($sp)
/* 01C4 */ lbu    $t6, 0x2($v0)
/* 01C8 */ bnel   $t6, $at, .L1F8
/* 01CC */ lw     $ra, 0x24($sp)
/* 01D0 */ beqz   $t7, .L1F4
/* 01D4 */ lw     $t8, 0x38($sp)
/* 01D8 */ lw     $t9, GOT_objDrawModel($gp)
/* 01DC */ lui    $at, 0x3F80
/* 01E0 */ mtc1   $at, $f18
/* 01E4 */ sw     $t8, 0x10($sp)
/* 01E8 */ jalr   $t9
/* 01EC */ swc1   $f18, 0x14($sp)
/* 01F0 */ lw     $gp, 0x20($sp)
.L1F4:
/* 01F4 */ lw     $ra, 0x24($sp)
.L1F8:
/* 01F8 */ addiu  $sp, $sp, 0x28
/* 01FC */ jr     $ra
/* 0200 */ nop

# export 4
glabel DIMLavaSmash_free
/* 0204 */ sw     $a0, 0x0($sp)
/* 0208 */ sw     $a1, 0x4($sp)
/* 020C */ jr     $ra
/* 0210 */ nop

# export 5
glabel DIMLavaSmash_getModelFlags
/* 0214 */ sw     $a0, 0x0($sp)
/* 0218 */ or     $v0, $zero, $zero
/* 021C */ jr     $ra
/* 0220 */ nop

# export 6
glabel DIMLavaSmash_getStateSize
/* 0224 */ sw     $a0, 0x0($sp)
/* 0228 */ sw     $a1, 0x4($sp)
/* 022C */ addiu  $v0, $zero, 0x3
/* 0230 */ jr     $ra
/* 0234 */ nop

# Holds the sequence until a DIMLavaBall hits it while its bit is set.
glabel DIMLavaSmash_seqCallback
/* 0238 */ lui    $gp, 0x0
/* 023C */ ori    $gp, $gp, 0x0
/* 0240 */ nop
/* 0244 */ addiu  $sp, $sp, -0x48
/* 0248 */ sw     $s0, 0x28($sp)
/* 024C */ or     $s0, $a0, $zero
/* 0250 */ sw     $ra, 0x34($sp)
/* 0254 */ sw     $gp, 0x30($sp)
/* 0258 */ sw     $s1, 0x2C($sp)
/* 025C */ sw     $a1, 0x4C($sp)
/* 0260 */ sw     $a3, 0x54($sp)
/* 0264 */ lw     $s1, 0xB8($s0)
/* 0268 */ lw     $v0, 0x4C($s0)
/* 026C */ lbu    $v1, 0x2($s1)
/* 0270 */ sltiu  $t6, $v1, 0x1
/* 0274 */ beqz   $t6, .L348
/* 0278 */ or     $v1, $t6, $zero
/* 027C */ lw     $t9, GOT_bitTableGet($gp)
/* 0280 */ lh     $a0, 0x20($v0)
/* 0284 */ jalr   $t9
/* 0288 */ nop
/* 028C */ beqz   $v0, .L338
/* 0290 */ lw     $gp, 0x30($sp)
/* 0294 */ lw     $v0, 0x54($s0)
/* 0298 */ or     $a0, $s0, $zero
/* 029C */ addiu  $a1, $sp, 0x3C
/* 02A0 */ lh     $t7, 0x58($v0)
/* 02A4 */ or     $a2, $zero, $zero
/* 02A8 */ or     $a3, $zero, $zero
/* 02AC */ ori    $t8, $t7, 0x1
/* 02B0 */ sh     $t8, 0x58($v0)
/* 02B4 */ lw     $t9, GOT_objGetHit($gp)
/* 02B8 */ jalr   $t9
/* 02BC */ nop
/* 02C0 */ beqz   $v0, .L338
/* 02C4 */ lw     $gp, 0x30($sp)
/* 02C8 */ lw     $t9, 0x3C($sp)
/* 02CC */ addiu  $at, $zero, 0x18D
/* 02D0 */ addiu  $t1, $zero, 0x2
/* 02D4 */ lh     $t0, 0x46($t9)
/* 02D8 */ bnel   $t0, $at, .L33C
/* 02DC */ lbu    $v1, 0x2($s1)
/* 02E0 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 02E4 */ sb     $t1, 0x2($s1)
/* 02E8 */ sw     $zero, 0x18($sp)
/* 02EC */ lw     $t2, 0x0($t2)
/* 02F0 */ sw     $zero, 0x14($sp)
/* 02F4 */ sw     $zero, 0x10($sp)
/* 02F8 */ lw     $t3, 0x0($t2)
/* 02FC */ or     $a0, $s0, $zero
/* 0300 */ addiu  $a1, $zero, 0x341
/* 0304 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0308 */ addiu  $a2, $zero, 0x7F
/* 030C */ or     $a3, $zero, $zero
/* 0310 */ jalr   $t9
/* 0314 */ nop
/* 0318 */ lw     $gp, 0x30($sp)
/* 031C */ or     $a0, $s0, $zero
/* 0320 */ or     $a1, $s1, $zero
/* 0324 */ lw     $t9, GOT_text($gp)
/* 0328 */ addiu  $t9, $t9, %lo(DIMLavaSmash_showBroken)
/* 032C */ jalr   $t9
/* 0330 */ nop
/* 0334 */ lw     $gp, 0x30($sp)
.L338:
/* 0338 */ lbu    $v1, 0x2($s1)
.L33C:
/* 033C */ sltiu  $t4, $v1, 0x1
/* 0340 */ b      .L384
/* 0344 */ or     $v1, $t4, $zero
.L348:
/* 0348 */ lbu    $t5, 0x8D($a2)
/* 034C */ addiu  $at, $zero, 0x1
/* 0350 */ bnel   $t5, $at, .L388
/* 0354 */ or     $v0, $v1, $zero
/* 0358 */ lw     $t9, GOT_bitTableSet($gp)
/* 035C */ lh     $a0, 0x1E($v0)
/* 0360 */ addiu  $a1, $zero, 0x1
/* 0364 */ jalr   $t9
/* 0368 */ nop
/* 036C */ addiu  $t6, $zero, 0x1
/* 0370 */ andi   $v1, $t6, 0xFF
/* 0374 */ lw     $gp, 0x30($sp)
/* 0378 */ sltiu  $t7, $v1, 0x1
/* 037C */ or     $v1, $t7, $zero
/* 0380 */ sb     $t6, 0x2($s1)
.L384:
/* 0384 */ or     $v0, $v1, $zero
.L388:
/* 0388 */ lw     $ra, 0x34($sp)
/* 038C */ lw     $s0, 0x28($sp)
/* 0390 */ lw     $s1, 0x2C($sp)
/* 0394 */ jr     $ra
/* 0398 */ addiu  $sp, $sp, 0x48

# Hides the whole polygon group of the map block and shows the next one.
glabel DIMLavaSmash_showBroken
/* 039C */ lui    $gp, 0x0
/* 03A0 */ ori    $gp, $gp, 0x0
/* 03A4 */ nop
/* 03A8 */ addiu  $sp, $sp, -0x20
/* 03AC */ sw     $s0, 0x14($sp)
/* 03B0 */ or     $s0, $a1, $zero
/* 03B4 */ sw     $ra, 0x1C($sp)
/* 03B8 */ sw     $gp, 0x18($sp)
/* 03BC */ lw     $t9, GOT_trackFindBlock($gp)
/* 03C0 */ lwc1   $f12, 0xC($a0)
/* 03C4 */ lwc1   $f14, 0x10($a0)
/* 03C8 */ jalr   $t9
/* 03CC */ lw     $a2, 0x14($a0)
/* 03D0 */ lw     $gp, 0x18($sp)
/* 03D4 */ or     $a0, $v0, $zero
/* 03D8 */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 03DC */ jalr   $t9
/* 03E0 */ nop
/* 03E4 */ beqz   $v0, .L464
/* 03E8 */ lw     $gp, 0x18($sp)
/* 03EC */ lh     $t6, 0x36($v0)
/* 03F0 */ lw     $v1, 0xC($v0)
/* 03F4 */ lui    $a2, 0x20
/* 03F8 */ sll    $t7, $t6, 2
/* 03FC */ subu   $t7, $t7, $t6
/* 0400 */ sll    $t7, $t7, 3
/* 0404 */ addu   $a3, $v1, $t7
/* 0408 */ sltu   $at, $v1, $a3
/* 040C */ beqz   $at, .L464
/* 0410 */ ori    $a2, $a2, 0x800
/* 0414 */ lui    $a1, 0xFFDF
/* 0418 */ ori    $a1, $a1, 0xFFFF
/* 041C */ lbu    $v0, 0x1($s0)
.L420:
/* 0420 */ lbu    $a0, 0x14($v1)
/* 0424 */ addiu  $t0, $v0, 0x1
/* 0428 */ bne    $v0, $a0, .L440
/* 042C */ nop
/* 0430 */ lw     $t8, 0x0($v1)
/* 0434 */ and    $t9, $t8, $a1
/* 0438 */ b      .L454
/* 043C */ sw     $t9, 0x0($v1)
.L440:
/* 0440 */ bnel   $t0, $a0, .L458
/* 0444 */ addiu  $v1, $v1, 0x18
/* 0448 */ lw     $t1, 0x0($v1)
/* 044C */ or     $t2, $t1, $a2
/* 0450 */ sw     $t2, 0x0($v1)
.L454:
/* 0454 */ addiu  $v1, $v1, 0x18
.L458:
/* 0458 */ sltu   $at, $v1, $a3
/* 045C */ bnel   $at, $zero, .L420
/* 0460 */ lbu    $v0, 0x1($s0)
.L464:
/* 0464 */ lw     $ra, 0x1C($sp)
/* 0468 */ lw     $s0, 0x14($sp)
/* 046C */ addiu  $sp, $sp, 0x20
/* 0470 */ jr     $ra
/* 0474 */ nop
/* 0478 */ nop
/* 047C */ nop
