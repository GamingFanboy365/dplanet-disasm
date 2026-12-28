# DLL 507 (id 0x812A): SHqueenearthwal (objects: SHqueenearthwal)
# text 0x6C0, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   SHqueenearthwal_ctor
dll_dtor   SHqueenearthwal_dtor
dll_export SHqueenearthwal_setup  # 0
dll_export SHqueenearthwal_control  # 1
dll_export SHqueenearthwal_update  # 2
dll_export SHqueenearthwal_print  # 3
dll_export SHqueenearthwal_free  # 4
dll_export SHqueenearthwal_getModelFlags  # 5
dll_export SHqueenearthwal_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objSetAnim, 0x14
got_import D_8008C950, 0x18
got_import objAdvanceAnim, 0x1C
got_import joyMaskButtons, 0x20
got_import gDLL_animseq, 0x24
got_import bitTableSet, 0x28
got_import gDLL_hud, 0x2C
got_import gDLL_tasktext, 0x30
got_import objDrawModel, 0x34
got_import gDLL_gameplay, 0x38
got_import mapWarp, 0x3C
dll_gp_relocs
    .word SHqueenearthwal_setup
    .word SHqueenearthwal_control
    .word SHqueenearthwal_print
    .word SHqueenearthwal_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel SHqueenearthwal_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SHqueenearthwal_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SHqueenearthwal_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ lw     $t6, 0xB8($a2)
/* 0040 */ lw     $t9, GOT_text($gp)
/* 0044 */ addiu  $a0, $zero, 0xC2
/* 0048 */ sw     $t6, 0x24($sp)
/* 004C */ lb     $t7, 0x18($a1)
/* 0050 */ addiu  $t9, $t9, %lo(SHqueenearthwal_seqCallback)
/* 0054 */ sw     $t9, 0xBC($a2)
/* 0058 */ sll    $t8, $t7, 8
/* 005C */ sh     $t8, 0x0($a2)
/* 0060 */ lw     $t9, GOT_bitTableGet($gp)
/* 0064 */ jalr   $t9
/* 0068 */ nop
/* 006C */ lw     $t0, 0x24($sp)
/* 0070 */ lw     $gp, 0x18($sp)
/* 0074 */ addiu  $a0, $zero, 0xB0
/* 0078 */ sb     $v0, 0x1($t0)
/* 007C */ lw     $t9, GOT_bitTableGet($gp)
/* 0080 */ jalr   $t9
/* 0084 */ nop
/* 0088 */ lw     $t1, 0x24($sp)
/* 008C */ lw     $gp, 0x18($sp)
/* 0090 */ sb     $v0, 0x0($t1)
/* 0094 */ lw     $ra, 0x1C($sp)
/* 0098 */ jr     $ra
/* 009C */ addiu  $sp, $sp, 0x28

# export 1
glabel SHqueenearthwal_control
/* 00A0 */ lui    $gp, 0x0
/* 00A4 */ ori    $gp, $gp, 0x0
/* 00A8 */ nop
/* 00AC */ addiu  $sp, $sp, -0x30
/* 00B0 */ sw     $s0, 0x18($sp)
/* 00B4 */ or     $s0, $a0, $zero
/* 00B8 */ sw     $ra, 0x24($sp)
/* 00BC */ sw     $gp, 0x20($sp)
/* 00C0 */ sw     $s1, 0x1C($sp)
/* 00C4 */ lw     $s1, 0xB8($s0)
/* 00C8 */ addiu  $at, $zero, 0x1
/* 00CC */ or     $a0, $s0, $zero
/* 00D0 */ lbu    $t6, 0x0($s1)
/* 00D4 */ sw     $t6, 0x28($sp)
/* 00D8 */ lbu    $t7, 0xAF($s0)
/* 00DC */ lh     $t9, 0xA0($s0)
/* 00E0 */ andi   $t8, $t7, 0xFFF7
/* 00E4 */ beq    $t9, $at, .L104
/* 00E8 */ sb     $t8, 0xAF($s0)
/* 00EC */ lw     $t9, GOT_objSetAnim($gp)
/* 00F0 */ addiu  $a1, $zero, 0x1
/* 00F4 */ addiu  $a2, $zero, 0x0
/* 00F8 */ jalr   $t9
/* 00FC */ or     $a3, $zero, $zero
/* 0100 */ lw     $gp, 0x20($sp)
.L104:
/* 0104 */ lw     $t0, GOT_D_8008C950($gp)
/* 0108 */ lui    $a1, 0x3BA3
/* 010C */ ori    $a1, $a1, 0xD70A
/* 0110 */ lbu    $t0, 0x0($t0)
/* 0114 */ or     $a0, $s0, $zero
/* 0118 */ lui    $at, 0x4F80
/* 011C */ mtc1   $t0, $f4
/* 0120 */ bgez   $t0, .L134
/* 0124 */ cvt.s.w $f4, $f4
/* 0128 */ mtc1   $at, $f6
/* 012C */ nop
/* 0130 */ add.s  $f4, $f4, $f6
.L134:
/* 0134 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0138 */ mfc1   $a2, $f4
/* 013C */ or     $a3, $zero, $zero
/* 0140 */ jalr   $t9
/* 0144 */ nop
/* 0148 */ lbu    $a1, 0x0($s1)
/* 014C */ lw     $gp, 0x20($sp)
/* 0150 */ addiu  $t4, $zero, 0x1
/* 0154 */ addiu  $t1, $a1, -0x1
/* 0158 */ sltiu  $at, $t1, 0x7
/* 015C */ beqz   $at, .L424
/* 0160 */ or     $v1, $a1, $zero
/* 0164 */ lw     $at, GOT_ro($gp)
/* 0168 */ sll    $t1, $t1, 2
/* 016C */ addu   $at, $at, $t1
/* 0170 */ lw     $t1, %lo(jtbl_0)($at)
/* 0174 */ addu   $t1, $t1, $gp
/* 0178 */ jr     $t1
/* 017C */ nop
.L180:
/* 0180 */ addiu  $t2, $zero, 0x2
/* 0184 */ andi   $a1, $t2, 0xFF
/* 0188 */ sb     $t2, 0x0($s1)
/* 018C */ b      .L430
/* 0190 */ or     $v1, $a1, $zero
.L194:
/* 0194 */ lbu    $t3, 0xAF($s0)
/* 0198 */ andi   $t4, $t3, 0x1
/* 019C */ beql   $t4, $zero, .L434
/* 01A0 */ lw     $t5, 0x28($sp)
/* 01A4 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 01A8 */ or     $a0, $zero, $zero
/* 01AC */ ori    $a1, $zero, 0x8000
/* 01B0 */ jalr   $t9
/* 01B4 */ nop
/* 01B8 */ lw     $gp, 0x20($sp)
/* 01BC */ addiu  $a0, $zero, 0x1
/* 01C0 */ or     $a1, $s0, $zero
/* 01C4 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 01C8 */ addiu  $a2, $zero, -0x1
/* 01CC */ lw     $t5, 0x0($t5)
/* 01D0 */ lw     $t6, 0x0($t5)
/* 01D4 */ lw     $t9, 0x48($t6)  # gDLL_animseq[17]
/* 01D8 */ jalr   $t9
/* 01DC */ nop
/* 01E0 */ lw     $gp, 0x20($sp)
/* 01E4 */ addiu  $a0, $zero, 0xBF
/* 01E8 */ addiu  $a1, $zero, 0x1
/* 01EC */ lw     $t9, GOT_bitTableSet($gp)
/* 01F0 */ jalr   $t9
/* 01F4 */ nop
/* 01F8 */ addiu  $t7, $zero, 0x3
/* 01FC */ lw     $gp, 0x20($sp)
/* 0200 */ andi   $a1, $t7, 0xFF
/* 0204 */ or     $v1, $a1, $zero
/* 0208 */ b      .L430
/* 020C */ sb     $t7, 0x0($s1)
.L210:
/* 0210 */ lbu    $t8, 0xAF($s0)
/* 0214 */ andi   $t0, $t8, 0x4
/* 0218 */ beql   $t0, $zero, .L378
/* 021C */ lbu    $a1, 0x0($s1)
/* 0220 */ lw     $t1, GOT_gDLL_hud($gp)
/* 0224 */ addiu  $a0, $zero, 0x66D
/* 0228 */ lw     $t1, 0x0($t1)
/* 022C */ lw     $t2, 0x0($t1)
/* 0230 */ lw     $t9, 0x20($t2)  # gDLL_hud[7]
/* 0234 */ jalr   $t9
/* 0238 */ nop
/* 023C */ beqz   $v0, .L324
/* 0240 */ lw     $gp, 0x20($sp)
/* 0244 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 0248 */ or     $a0, $zero, $zero
/* 024C */ ori    $a1, $zero, 0x8000
/* 0250 */ jalr   $t9
/* 0254 */ nop
/* 0258 */ lw     $gp, 0x20($sp)
/* 025C */ addiu  $a0, $zero, 0x66D
/* 0260 */ lw     $t9, GOT_bitTableGet($gp)
/* 0264 */ jalr   $t9
/* 0268 */ nop
/* 026C */ lbu    $t3, 0x1($s1)
/* 0270 */ lw     $gp, 0x20($sp)
/* 0274 */ addu   $t4, $t3, $v0
/* 0278 */ andi   $t5, $t4, 0xFF
/* 027C */ bgtz   $t5, .L2B0
/* 0280 */ sb     $t4, 0x1($s1)
/* 0284 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 0288 */ addiu  $a0, $zero, 0x3
/* 028C */ or     $a1, $s0, $zero
/* 0290 */ lw     $t6, 0x0($t6)
/* 0294 */ addiu  $a2, $zero, -0x1
/* 0298 */ lw     $t7, 0x0($t6)
/* 029C */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 02A0 */ jalr   $t9
/* 02A4 */ nop
/* 02A8 */ b      .L2F0
/* 02AC */ lw     $gp, 0x20($sp)
.L2B0:
/* 02B0 */ lw     $t0, GOT_gDLL_tasktext($gp)
/* 02B4 */ addiu  $t8, $zero, 0x4
/* 02B8 */ sb     $t8, 0x0($s1)
/* 02BC */ lw     $t0, 0x0($t0)
/* 02C0 */ addiu  $a0, $zero, 0xB
/* 02C4 */ lw     $t1, 0x0($t0)
/* 02C8 */ lw     $t9, 0x8($t1)  # gDLL_tasktext[1]
/* 02CC */ jalr   $t9
/* 02D0 */ nop
/* 02D4 */ lw     $gp, 0x20($sp)
/* 02D8 */ addiu  $a0, $zero, 0x8D4
/* 02DC */ addiu  $a1, $zero, 0x1
/* 02E0 */ lw     $t9, GOT_bitTableSet($gp)
/* 02E4 */ jalr   $t9
/* 02E8 */ nop
/* 02EC */ lw     $gp, 0x20($sp)
.L2F0:
/* 02F0 */ lw     $t9, GOT_bitTableSet($gp)
/* 02F4 */ addiu  $a0, $zero, 0x66D
/* 02F8 */ or     $a1, $zero, $zero
/* 02FC */ jalr   $t9
/* 0300 */ nop
/* 0304 */ lw     $gp, 0x20($sp)
/* 0308 */ addiu  $a0, $zero, 0xC2
/* 030C */ lbu    $a1, 0x1($s1)
/* 0310 */ lw     $t9, GOT_bitTableSet($gp)
/* 0314 */ jalr   $t9
/* 0318 */ nop
/* 031C */ b      .L374
/* 0320 */ lw     $gp, 0x20($sp)
.L324:
/* 0324 */ lbu    $t2, 0xAF($s0)
/* 0328 */ andi   $t3, $t2, 0x1
/* 032C */ beql   $t3, $zero, .L378
/* 0330 */ lbu    $a1, 0x0($s1)
/* 0334 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 0338 */ or     $a0, $zero, $zero
/* 033C */ ori    $a1, $zero, 0x8000
/* 0340 */ jalr   $t9
/* 0344 */ nop
/* 0348 */ lw     $gp, 0x20($sp)
/* 034C */ addiu  $a0, $zero, 0x4
/* 0350 */ or     $a1, $s0, $zero
/* 0354 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 0358 */ addiu  $a2, $zero, -0x1
/* 035C */ lw     $t4, 0x0($t4)
/* 0360 */ lw     $t5, 0x0($t4)
/* 0364 */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 0368 */ jalr   $t9
/* 036C */ nop
/* 0370 */ lw     $gp, 0x20($sp)
.L374:
/* 0374 */ lbu    $a1, 0x0($s1)
.L378:
/* 0378 */ b      .L430
/* 037C */ or     $v1, $a1, $zero
.L380:
/* 0380 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 0384 */ addiu  $a0, $zero, 0x2
/* 0388 */ or     $a1, $s0, $zero
/* 038C */ lw     $t6, 0x0($t6)
/* 0390 */ addiu  $a2, $zero, -0x1
/* 0394 */ lw     $t7, 0x0($t6)
/* 0398 */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 039C */ jalr   $t9
/* 03A0 */ nop
/* 03A4 */ lbu    $a1, 0x0($s1)
/* 03A8 */ lw     $gp, 0x20($sp)
/* 03AC */ b      .L430
/* 03B0 */ or     $v1, $a1, $zero
.L3B4:
/* 03B4 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 03B8 */ addiu  $a0, $zero, 0x6
/* 03BC */ or     $a1, $s0, $zero
/* 03C0 */ lw     $t8, 0x0($t8)
/* 03C4 */ addiu  $a2, $zero, -0x1
/* 03C8 */ lw     $t0, 0x0($t8)
/* 03CC */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 03D0 */ jalr   $t9
/* 03D4 */ nop
/* 03D8 */ lbu    $a1, 0x0($s1)
/* 03DC */ lw     $gp, 0x20($sp)
/* 03E0 */ b      .L430
/* 03E4 */ or     $v1, $a1, $zero
.L3E8:
/* 03E8 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 03EC */ addiu  $a0, $zero, 0x7
/* 03F0 */ or     $a1, $s0, $zero
/* 03F4 */ lw     $t1, 0x0($t1)
/* 03F8 */ addiu  $a2, $zero, -0x1
/* 03FC */ lw     $t2, 0x0($t1)
/* 0400 */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 0404 */ jalr   $t9
/* 0408 */ nop
/* 040C */ addiu  $t3, $zero, 0x7
/* 0410 */ lw     $gp, 0x20($sp)
/* 0414 */ andi   $a1, $t3, 0xFF
/* 0418 */ sb     $t3, 0x0($s1)
/* 041C */ b      .L430
/* 0420 */ or     $v1, $a1, $zero
.L424:
/* 0424 */ andi   $a1, $t4, 0xFF
/* 0428 */ sb     $t4, 0x0($s1)
/* 042C */ or     $v1, $a1, $zero
.L430:
/* 0430 */ lw     $t5, 0x28($sp)
.L434:
/* 0434 */ beql   $t5, $v1, .L454
/* 0438 */ lw     $ra, 0x24($sp)
/* 043C */ lw     $t9, GOT_bitTableSet($gp)
/* 0440 */ addiu  $a0, $zero, 0xB0
/* 0444 */ jalr   $t9
/* 0448 */ nop
/* 044C */ lw     $gp, 0x20($sp)
/* 0450 */ lw     $ra, 0x24($sp)
.L454:
/* 0454 */ lw     $s0, 0x18($sp)
/* 0458 */ lw     $s1, 0x1C($sp)
/* 045C */ jr     $ra
/* 0460 */ addiu  $sp, $sp, 0x30

# export 2
glabel SHqueenearthwal_update
/* 0464 */ sw     $a0, 0x0($sp)
/* 0468 */ jr     $ra
/* 046C */ nop

# export 3
glabel SHqueenearthwal_print
/* 0470 */ lui    $gp, 0x0
/* 0474 */ ori    $gp, $gp, 0x0
/* 0478 */ nop
/* 047C */ addiu  $sp, $sp, -0x28
/* 0480 */ sw     $ra, 0x24($sp)
/* 0484 */ sw     $gp, 0x20($sp)
/* 0488 */ lb     $t6, 0x3F($sp)
/* 048C */ lw     $t7, 0x38($sp)
/* 0490 */ lui    $at, 0x3F80
/* 0494 */ beql   $t6, $zero, .L4B8
/* 0498 */ lw     $ra, 0x24($sp)
/* 049C */ lw     $t9, GOT_objDrawModel($gp)
/* 04A0 */ mtc1   $at, $f18
/* 04A4 */ sw     $t7, 0x10($sp)
/* 04A8 */ jalr   $t9
/* 04AC */ swc1   $f18, 0x14($sp)
/* 04B0 */ lw     $gp, 0x20($sp)
/* 04B4 */ lw     $ra, 0x24($sp)
.L4B8:
/* 04B8 */ addiu  $sp, $sp, 0x28
/* 04BC */ jr     $ra
/* 04C0 */ nop

# export 4
glabel SHqueenearthwal_free
/* 04C4 */ sw     $a0, 0x0($sp)
/* 04C8 */ sw     $a1, 0x4($sp)
/* 04CC */ jr     $ra
/* 04D0 */ nop

# export 5
glabel SHqueenearthwal_getModelFlags
/* 04D4 */ sw     $a0, 0x0($sp)
/* 04D8 */ or     $v0, $zero, $zero
/* 04DC */ jr     $ra
/* 04E0 */ nop

# export 6
glabel SHqueenearthwal_getStateSize
/* 04E4 */ sw     $a0, 0x0($sp)
/* 04E8 */ sw     $a1, 0x4($sp)
/* 04EC */ addiu  $v0, $zero, 0x4
/* 04F0 */ jr     $ra
/* 04F4 */ nop

# Events 3 and 4: next stage, bits 0x486/0x487, act 0xB of map 4, warp 0x51.
glabel SHqueenearthwal_seqCallback
/* 04F8 */ lui    $gp, 0x0
/* 04FC */ ori    $gp, $gp, 0x0
/* 0500 */ nop
/* 0504 */ addiu  $sp, $sp, -0x48
/* 0508 */ sw     $s0, 0x18($sp)
/* 050C */ or     $s0, $a2, $zero
/* 0510 */ sw     $ra, 0x3C($sp)
/* 0514 */ sw     $gp, 0x38($sp)
/* 0518 */ sw     $s7, 0x34($sp)
/* 051C */ sw     $s6, 0x30($sp)
/* 0520 */ sw     $s5, 0x2C($sp)
/* 0524 */ sw     $s4, 0x28($sp)
/* 0528 */ sw     $s3, 0x24($sp)
/* 052C */ sw     $s2, 0x20($sp)
/* 0530 */ sw     $s1, 0x1C($sp)
/* 0534 */ sw     $a1, 0x4C($sp)
/* 0538 */ sw     $a3, 0x54($sp)
/* 053C */ lw     $s3, 0xB8($a0)
/* 0540 */ or     $s1, $s0, $zero
/* 0544 */ addiu  $s7, $zero, 0x5
/* 0548 */ lbu    $t6, 0x0($s3)
/* 054C */ addiu  $s6, $zero, 0x6
/* 0550 */ addiu  $s5, $zero, 0x4
/* 0554 */ sw     $t6, 0x40($sp)
/* 0558 */ lbu    $t7, 0xAF($a0)
/* 055C */ addiu  $s4, $zero, 0x3
/* 0560 */ ori    $t8, $t7, 0x8
/* 0564 */ sb     $t8, 0xAF($a0)
/* 0568 */ lbu    $v1, 0x98($s0)
/* 056C */ sb     $zero, 0x62($s0)
/* 0570 */ blezl  $v1, .L668
/* 0574 */ lbu    $a1, 0x0($s3)
/* 0578 */ lw     $s2, GOT_gDLL_gameplay($gp)
/* 057C */ lbu    $v0, 0x8E($s1)
.L580:
/* 0580 */ beql   $v0, $s4, .L59C
/* 0584 */ sb     $s7, 0x0($s3)
/* 0588 */ beql   $v0, $s5, .L5FC
/* 058C */ sb     $s6, 0x0($s3)
/* 0590 */ b      .L654
/* 0594 */ addu   $v0, $v1, $s0
/* 0598 */ sb     $s7, 0x0($s3)
.L59C:
/* 059C */ lw     $t9, 0x0($s2)
/* 05A0 */ or     $a0, $s5, $zero
/* 05A4 */ addiu  $a1, $zero, 0xB
/* 05A8 */ lw     $t0, 0x0($t9)
/* 05AC */ lw     $t9, 0x44($t0)  # gDLL_gameplay[16]
/* 05B0 */ jalr   $t9
/* 05B4 */ nop
/* 05B8 */ lw     $gp, 0x38($sp)
/* 05BC */ addiu  $a0, $zero, 0x486
/* 05C0 */ addiu  $a1, $zero, 0x1
/* 05C4 */ lw     $t9, GOT_bitTableSet($gp)
/* 05C8 */ jalr   $t9
/* 05CC */ nop
/* 05D0 */ lw     $gp, 0x38($sp)
/* 05D4 */ addiu  $a0, $zero, 0x51
/* 05D8 */ or     $a1, $zero, $zero
/* 05DC */ lw     $t9, GOT_mapWarp($gp)
/* 05E0 */ jalr   $t9
/* 05E4 */ nop
/* 05E8 */ lbu    $v1, 0x98($s0)
/* 05EC */ lw     $gp, 0x38($sp)
/* 05F0 */ b      .L654
/* 05F4 */ addu   $v0, $v1, $s0
/* 05F8 */ sb     $s6, 0x0($s3)
.L5FC:
/* 05FC */ lw     $t1, 0x0($s2)
/* 0600 */ or     $a0, $s5, $zero
/* 0604 */ addiu  $a1, $zero, 0xB
/* 0608 */ lw     $t2, 0x0($t1)
/* 060C */ lw     $t9, 0x44($t2)  # gDLL_gameplay[16]
/* 0610 */ jalr   $t9
/* 0614 */ nop
/* 0618 */ lw     $gp, 0x38($sp)
/* 061C */ addiu  $a0, $zero, 0x487
/* 0620 */ addiu  $a1, $zero, 0x1
/* 0624 */ lw     $t9, GOT_bitTableSet($gp)
/* 0628 */ jalr   $t9
/* 062C */ nop
/* 0630 */ lw     $gp, 0x38($sp)
/* 0634 */ addiu  $a0, $zero, 0x51
/* 0638 */ or     $a1, $zero, $zero
/* 063C */ lw     $t9, GOT_mapWarp($gp)
/* 0640 */ jalr   $t9
/* 0644 */ nop
/* 0648 */ lbu    $v1, 0x98($s0)
/* 064C */ lw     $gp, 0x38($sp)
/* 0650 */ addu   $v0, $v1, $s0
.L654:
/* 0654 */ addiu  $s1, $s1, 0x1
/* 0658 */ sltu   $at, $s1, $v0
/* 065C */ bnel   $at, $zero, .L580
/* 0660 */ lbu    $v0, 0x8E($s1)
/* 0664 */ lbu    $a1, 0x0($s3)
.L668:
/* 0668 */ lw     $t3, 0x40($sp)
/* 066C */ beql   $t3, $a1, .L68C
/* 0670 */ or     $v0, $zero, $zero
/* 0674 */ lw     $t9, GOT_bitTableSet($gp)
/* 0678 */ addiu  $a0, $zero, 0xB0
/* 067C */ jalr   $t9
/* 0680 */ nop
/* 0684 */ lw     $gp, 0x38($sp)
/* 0688 */ or     $v0, $zero, $zero
.L68C:
/* 068C */ lw     $ra, 0x3C($sp)
/* 0690 */ lw     $s0, 0x18($sp)
/* 0694 */ lw     $s1, 0x1C($sp)
/* 0698 */ lw     $s2, 0x20($sp)
/* 069C */ lw     $s3, 0x24($sp)
/* 06A0 */ lw     $s4, 0x28($sp)
/* 06A4 */ lw     $s5, 0x2C($sp)
/* 06A8 */ lw     $s6, 0x30($sp)
/* 06AC */ lw     $s7, 0x34($sp)
/* 06B0 */ jr     $ra
/* 06B4 */ addiu  $sp, $sp, 0x48
/* 06B8 */ nop
/* 06BC */ nop

dll_rodata
jtbl_0:
    .gpword .L180
    .gpword .L194
    .gpword .L210
    .gpword .L380
    .gpword .L3B4
    .gpword .L3E8
    .gpword .L430
    .word 0x00000000
