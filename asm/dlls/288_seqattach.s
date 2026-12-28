# DLL 288 (id 0x804F): seqattach (sits on the nearest object of a group, A plays a sequence and sets a bit; no object definition uses this DLL)
# text 0x470, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   seqattach_ctor
dll_dtor   seqattach_dtor
dll_export seqattach_setup  # 0
dll_export seqattach_control  # 1
dll_export seqattach_update  # 2
dll_export seqattach_print  # 3
dll_export seqattach_free  # 4
dll_export seqattach_getModelFlags  # 5
dll_export seqattach_getStateSize  # 6
dll_header_end

dll_got
got_import objFindNearestInGroup, 0x10
got_import bitTableGet, 0x14
got_import bitTableSet, 0x18
got_import mathRnd, 0x1C
got_import gDLL_animseq, 0x20
got_import objUpdateDefPoints, 0x24
got_import objDrawModel, 0x28
dll_gp_relocs
    .word seqattach_control
    .word seqattach_update
    .word seqattach_print
dll_data_relocs
dll_got_end

dll_text

glabel seqattach_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel seqattach_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel seqattach_setup
/* 0018 */ sw     $a2, 0x8($sp)
/* 001C */ lw     $v0, 0xB8($a0)
/* 0020 */ sb     $zero, 0x0($v0)
/* 0024 */ lbu    $t6, 0x1E($a1)
/* 0028 */ sb     $t6, 0x1($v0)
/* 002C */ lhu    $t7, 0xB0($a0)
/* 0030 */ ori    $t8, $t7, 0x4000
/* 0034 */ sh     $t8, 0xB0($a0)
/* 0038 */ jr     $ra
/* 003C */ nop

# export 1
glabel seqattach_control
/* 0040 */ lui    $gp, 0x0
/* 0044 */ ori    $gp, $gp, 0x0
/* 0048 */ nop
/* 004C */ addiu  $sp, $sp, -0x38
/* 0050 */ sw     $ra, 0x1C($sp)
/* 0054 */ sw     $gp, 0x18($sp)
/* 0058 */ or     $a3, $a0, $zero
/* 005C */ lui    $at, 0x42C8
/* 0060 */ mtc1   $at, $f4
/* 0064 */ or     $a1, $a3, $zero
/* 0068 */ addiu  $a2, $sp, 0x34
/* 006C */ swc1   $f4, 0x34($sp)
/* 0070 */ lw     $v1, 0xB8($a3)
/* 0074 */ lw     $t0, 0x4C($a3)
/* 0078 */ lw     $v0, 0x4($v1)
/* 007C */ bnel   $v0, $zero, .L104
/* 0080 */ lwc1   $f6, 0xC($v0)
/* 0084 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0088 */ lbu    $a0, 0x1C($t0)
/* 008C */ sw     $t0, 0x30($sp)
/* 0090 */ sw     $a3, 0x38($sp)
/* 0094 */ jalr   $t9
/* 0098 */ sw     $v1, 0x2C($sp)
/* 009C */ lw     $v1, 0x2C($sp)
/* 00A0 */ lw     $gp, 0x18($sp)
/* 00A4 */ lw     $a3, 0x38($sp)
/* 00A8 */ lw     $t0, 0x30($sp)
/* 00AC */ beqz   $v0, .L380
/* 00B0 */ sw     $v0, 0x4($v1)
/* 00B4 */ lh     $a0, 0x1A($t0)
/* 00B8 */ addiu  $at, $zero, -0x1
/* 00BC */ bne    $a0, $at, .LCC
/* 00C0 */ nop
/* 00C4 */ b      .LF4
/* 00C8 */ sb     $zero, 0x2($v1)
.LCC:
/* 00CC */ lw     $t9, GOT_bitTableGet($gp)
/* 00D0 */ sw     $v1, 0x2C($sp)
/* 00D4 */ sw     $a3, 0x38($sp)
/* 00D8 */ jalr   $t9
/* 00DC */ sw     $t0, 0x30($sp)
/* 00E0 */ lw     $v1, 0x2C($sp)
/* 00E4 */ lw     $gp, 0x18($sp)
/* 00E8 */ lw     $a3, 0x38($sp)
/* 00EC */ lw     $t0, 0x30($sp)
/* 00F0 */ sb     $v0, 0x2($v1)
.LF4:
/* 00F4 */ addiu  $t6, $zero, 0x1
/* 00F8 */ sb     $t6, 0x0($v1)
/* 00FC */ lw     $v0, 0x4($v1)
/* 0100 */ lwc1   $f6, 0xC($v0)
.L104:
/* 0104 */ addiu  $at, $zero, 0x1
/* 0108 */ swc1   $f6, 0xC($a3)
/* 010C */ lw     $t7, 0x4($v1)
/* 0110 */ lwc1   $f8, 0x10($t7)
/* 0114 */ swc1   $f8, 0x10($a3)
/* 0118 */ lw     $t8, 0x4($v1)
/* 011C */ lwc1   $f10, 0x14($t8)
/* 0120 */ swc1   $f10, 0x14($a3)
/* 0124 */ lw     $t9, 0x4($v1)
/* 0128 */ lh     $t1, 0x0($t9)
/* 012C */ sh     $t1, 0x0($a3)
/* 0130 */ lw     $t2, 0x4($v1)
/* 0134 */ lh     $t3, 0x4($t2)
/* 0138 */ sh     $t3, 0x4($a3)
/* 013C */ lw     $t4, 0x4($v1)
/* 0140 */ lh     $t5, 0x2($t4)
/* 0144 */ sh     $t5, 0x2($a3)
/* 0148 */ lbu    $a0, 0x0($v1)
/* 014C */ beq    $a0, $at, .L16C
/* 0150 */ addiu  $at, $zero, 0x2
/* 0154 */ beq    $a0, $at, .L358
/* 0158 */ addiu  $at, $zero, 0x3
/* 015C */ beql   $a0, $at, .L384
/* 0160 */ lw     $ra, 0x1C($sp)
/* 0164 */ b      .L384
/* 0168 */ lw     $ra, 0x1C($sp)
.L16C:
/* 016C */ lbu    $t6, 0x2($v1)
/* 0170 */ beql   $t6, $zero, .L1B4
/* 0174 */ lh     $a0, 0x18($t0)
/* 0178 */ lbu    $t7, 0x1F($t0)
/* 017C */ andi   $t8, $t7, 0x1
/* 0180 */ bnel   $t8, $zero, .L1B4
/* 0184 */ lh     $a0, 0x18($t0)
/* 0188 */ lw     $v0, 0x4($v1)
/* 018C */ addiu  $t4, $zero, 0x3
/* 0190 */ lbu    $t9, 0xAF($v0)
/* 0194 */ andi   $t1, $t9, 0xFFDF
/* 0198 */ sb     $t1, 0xAF($v0)
/* 019C */ lbu    $t2, 0xAF($a3)
/* 01A0 */ ori    $t3, $t2, 0x8
/* 01A4 */ sb     $t3, 0xAF($a3)
/* 01A8 */ b      .L380
/* 01AC */ sb     $t4, 0x0($v1)
/* 01B0 */ lh     $a0, 0x18($t0)
.L1B4:
/* 01B4 */ addiu  $at, $zero, -0x1
/* 01B8 */ beql   $a0, $at, .L214
/* 01BC */ lbu    $t1, 0xAF($a3)
/* 01C0 */ lw     $t9, GOT_bitTableGet($gp)
/* 01C4 */ sw     $v1, 0x2C($sp)
/* 01C8 */ sw     $a3, 0x38($sp)
/* 01CC */ jalr   $t9
/* 01D0 */ sw     $t0, 0x30($sp)
/* 01D4 */ lw     $gp, 0x18($sp)
/* 01D8 */ lw     $v1, 0x2C($sp)
/* 01DC */ lw     $a3, 0x38($sp)
/* 01E0 */ bnez   $v0, .L210
/* 01E4 */ lw     $t0, 0x30($sp)
/* 01E8 */ lw     $v0, 0x4($v1)
/* 01EC */ addiu  $t9, $zero, 0x2
/* 01F0 */ lbu    $t5, 0xAF($v0)
/* 01F4 */ andi   $t6, $t5, 0xFFDF
/* 01F8 */ sb     $t6, 0xAF($v0)
/* 01FC */ lbu    $t7, 0xAF($a3)
/* 0200 */ ori    $t8, $t7, 0x8
/* 0204 */ sb     $t8, 0xAF($a3)
/* 0208 */ b      .L380
/* 020C */ sb     $t9, 0x0($v1)
.L210:
/* 0210 */ lbu    $t1, 0xAF($a3)
.L214:
/* 0214 */ andi   $t2, $t1, 0x1
/* 0218 */ beql   $t2, $zero, .L33C
/* 021C */ lw     $v0, 0x4($v1)
/* 0220 */ lbu    $t3, 0x1F($t0)
/* 0224 */ or     $a1, $zero, $zero
/* 0228 */ andi   $t4, $t3, 0x2
/* 022C */ beql   $t4, $zero, .L260
/* 0230 */ lh     $a0, 0x1A($t0)
/* 0234 */ lw     $t9, GOT_bitTableSet($gp)
/* 0238 */ lh     $a0, 0x18($t0)
/* 023C */ sw     $t0, 0x30($sp)
/* 0240 */ sw     $a3, 0x38($sp)
/* 0244 */ jalr   $t9
/* 0248 */ sw     $v1, 0x2C($sp)
/* 024C */ lw     $gp, 0x18($sp)
/* 0250 */ lw     $v1, 0x2C($sp)
/* 0254 */ lw     $a3, 0x38($sp)
/* 0258 */ lw     $t0, 0x30($sp)
/* 025C */ lh     $a0, 0x1A($t0)
.L260:
/* 0260 */ addiu  $at, $zero, -0x1
/* 0264 */ addiu  $a1, $zero, 0x1
/* 0268 */ beql   $a0, $at, .L298
/* 026C */ lbu    $t5, 0x1F($t0)
/* 0270 */ lw     $t9, GOT_bitTableSet($gp)
/* 0274 */ sw     $v1, 0x2C($sp)
/* 0278 */ sw     $a3, 0x38($sp)
/* 027C */ jalr   $t9
/* 0280 */ sw     $t0, 0x30($sp)
/* 0284 */ lw     $gp, 0x18($sp)
/* 0288 */ lw     $v1, 0x2C($sp)
/* 028C */ lw     $a3, 0x38($sp)
/* 0290 */ lw     $t0, 0x30($sp)
/* 0294 */ lbu    $t5, 0x1F($t0)
.L298:
/* 0298 */ andi   $t6, $t5, 0x4
/* 029C */ beql   $t6, $zero, .L2D4
/* 02A0 */ lbu    $t7, 0x1($v1)
/* 02A4 */ lw     $t9, GOT_mathRnd($gp)
/* 02A8 */ lbu    $a0, 0x1D($t0)
/* 02AC */ lbu    $a1, 0x1E($t0)
/* 02B0 */ sw     $a3, 0x38($sp)
/* 02B4 */ jalr   $t9
/* 02B8 */ sw     $v1, 0x2C($sp)
/* 02BC */ lw     $v1, 0x2C($sp)
/* 02C0 */ lw     $gp, 0x18($sp)
/* 02C4 */ lw     $a3, 0x38($sp)
/* 02C8 */ b      .L2F8
/* 02CC */ sb     $v0, 0x1($v1)
/* 02D0 */ lbu    $t7, 0x1($v1)
.L2D4:
/* 02D4 */ addiu  $t8, $t7, 0x1
/* 02D8 */ sb     $t8, 0x1($v1)
/* 02DC */ lbu    $t9, 0x1E($t0)
/* 02E0 */ andi   $t1, $t8, 0xFF
/* 02E4 */ slt    $at, $t9, $t1
/* 02E8 */ beql   $at, $zero, .L2FC
/* 02EC */ lbu    $t3, 0xAF($a3)
/* 02F0 */ lbu    $t2, 0x1D($t0)
/* 02F4 */ sb     $t2, 0x1($v1)
.L2F8:
/* 02F8 */ lbu    $t3, 0xAF($a3)
.L2FC:
/* 02FC */ lw     $t6, GOT_gDLL_animseq($gp)
/* 0300 */ addiu  $t5, $zero, 0x1
/* 0304 */ ori    $t4, $t3, 0x8
/* 0308 */ sb     $t4, 0xAF($a3)
/* 030C */ sb     $t5, 0x2($v1)
/* 0310 */ lw     $t6, 0x0($t6)
/* 0314 */ lbu    $a0, 0x1($v1)
/* 0318 */ or     $a1, $a3, $zero
/* 031C */ lw     $t7, 0x0($t6)
/* 0320 */ addiu  $a2, $zero, -0x1
/* 0324 */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 0328 */ jalr   $t9
/* 032C */ nop
/* 0330 */ b      .L380
/* 0334 */ lw     $gp, 0x18($sp)
/* 0338 */ lw     $v0, 0x4($v1)
.L33C:
/* 033C */ lbu    $t8, 0xAF($v0)
/* 0340 */ ori    $t1, $t8, 0x20
/* 0344 */ sb     $t1, 0xAF($v0)
/* 0348 */ lbu    $t2, 0xAF($a3)
/* 034C */ andi   $t3, $t2, 0xFFF7
/* 0350 */ b      .L380
/* 0354 */ sb     $t3, 0xAF($a3)
.L358:
/* 0358 */ lw     $t9, GOT_bitTableGet($gp)
/* 035C */ lh     $a0, 0x18($t0)
/* 0360 */ sw     $v1, 0x2C($sp)
/* 0364 */ jalr   $t9
/* 0368 */ nop
/* 036C */ lw     $gp, 0x18($sp)
/* 0370 */ beqz   $v0, .L380
/* 0374 */ lw     $v1, 0x2C($sp)
/* 0378 */ addiu  $t4, $zero, 0x1
/* 037C */ sb     $t4, 0x0($v1)
.L380:
/* 0380 */ lw     $ra, 0x1C($sp)
.L384:
/* 0384 */ addiu  $sp, $sp, 0x38
/* 0388 */ jr     $ra
/* 038C */ nop

# export 2
glabel seqattach_update
/* 0390 */ lui    $gp, 0x0
/* 0394 */ ori    $gp, $gp, 0x0
/* 0398 */ nop
/* 039C */ addiu  $sp, $sp, -0x20
/* 03A0 */ sw     $ra, 0x1C($sp)
/* 03A4 */ sw     $gp, 0x18($sp)
/* 03A8 */ lw     $t6, 0x50($a0)
/* 03AC */ lw     $t7, 0x44($t6)
/* 03B0 */ andi   $t8, $t7, 0x1
/* 03B4 */ beql   $t8, $zero, .L3DC
/* 03B8 */ lw     $ra, 0x1C($sp)
/* 03BC */ lw     $t9, 0x74($a0)
/* 03C0 */ beql   $t9, $zero, .L3DC
/* 03C4 */ lw     $ra, 0x1C($sp)
/* 03C8 */ lw     $t9, GOT_objUpdateDefPoints($gp)
/* 03CC */ jalr   $t9
/* 03D0 */ nop
/* 03D4 */ lw     $gp, 0x18($sp)
/* 03D8 */ lw     $ra, 0x1C($sp)
.L3DC:
/* 03DC */ addiu  $sp, $sp, 0x20
/* 03E0 */ jr     $ra
/* 03E4 */ nop

# export 3
glabel seqattach_print
/* 03E8 */ lui    $gp, 0x0
/* 03EC */ ori    $gp, $gp, 0x0
/* 03F0 */ nop
/* 03F4 */ addiu  $sp, $sp, -0x28
/* 03F8 */ sw     $ra, 0x24($sp)
/* 03FC */ sw     $gp, 0x20($sp)
/* 0400 */ lb     $t6, 0x3F($sp)
/* 0404 */ lw     $t7, 0x38($sp)
/* 0408 */ lui    $at, 0x3F80
/* 040C */ beql   $t6, $zero, .L430
/* 0410 */ lw     $ra, 0x24($sp)
/* 0414 */ lw     $t9, GOT_objDrawModel($gp)
/* 0418 */ mtc1   $at, $f18
/* 041C */ sw     $t7, 0x10($sp)
/* 0420 */ jalr   $t9
/* 0424 */ swc1   $f18, 0x14($sp)
/* 0428 */ lw     $gp, 0x20($sp)
/* 042C */ lw     $ra, 0x24($sp)
.L430:
/* 0430 */ addiu  $sp, $sp, 0x28
/* 0434 */ jr     $ra
/* 0438 */ nop

# export 4
glabel seqattach_free
/* 043C */ sw     $a0, 0x0($sp)
/* 0440 */ sw     $a1, 0x4($sp)
/* 0444 */ jr     $ra
/* 0448 */ nop

# export 5
glabel seqattach_getModelFlags
/* 044C */ sw     $a0, 0x0($sp)
/* 0450 */ or     $v0, $zero, $zero
/* 0454 */ jr     $ra
/* 0458 */ nop

# export 6
glabel seqattach_getStateSize
/* 045C */ sw     $a0, 0x0($sp)
/* 0460 */ sw     $a1, 0x4($sp)
/* 0464 */ addiu  $v0, $zero, 0x8
/* 0468 */ jr     $ra
/* 046C */ nop
