# DLL 289 (id 0x8050): CClogpush (objects: CClogpush)
# text 0x500, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CClogpush_ctor
dll_dtor   CClogpush_dtor
dll_export CClogpush_setup  # 0
dll_export CClogpush_control  # 1
dll_export CClogpush_update  # 2
dll_export CClogpush_print  # 3
dll_export CClogpush_free  # 4
dll_export CClogpush_getModelFlags  # 5
dll_export CClogpush_getStateSize  # 6
dll_header_end

dll_got
got_import objFindNearestInGroup, 0x10
got_import bitTableGet, 0x14
got_import gDLL_animseq, 0x18
got_import gDLL_hud, 0x1C
got_import bitTableSet, 0x20
got_import objUpdateDefPoints, 0x24
got_import objDrawModel, 0x28
dll_gp_relocs
    .word CClogpush_control
    .word CClogpush_update
    .word CClogpush_print
dll_data_relocs
dll_got_end

dll_text

glabel CClogpush_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CClogpush_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CClogpush_setup
/* 0018 */ sw     $a1, 0x4($sp)
/* 001C */ sw     $a2, 0x8($sp)
/* 0020 */ lw     $v0, 0xB8($a0)
/* 0024 */ sb     $zero, 0x0($v0)
/* 0028 */ sw     $zero, 0x4($v0)
/* 002C */ lhu    $t6, 0xB0($a0)
/* 0030 */ ori    $t7, $t6, 0x4000
/* 0034 */ sh     $t7, 0xB0($a0)
/* 0038 */ jr     $ra
/* 003C */ nop

# export 1
glabel CClogpush_control
/* 0040 */ lui    $gp, 0x0
/* 0044 */ ori    $gp, $gp, 0x0
/* 0048 */ nop
/* 004C */ addiu  $sp, $sp, -0x38
/* 0050 */ sw     $ra, 0x1C($sp)
/* 0054 */ sw     $gp, 0x18($sp)
/* 0058 */ sw     $s0, 0x14($sp)
/* 005C */ or     $a3, $a0, $zero
/* 0060 */ lui    $at, 0x42C8
/* 0064 */ mtc1   $at, $f4
/* 0068 */ or     $a1, $a3, $zero
/* 006C */ addiu  $a2, $sp, 0x34
/* 0070 */ swc1   $f4, 0x34($sp)
/* 0074 */ lw     $s0, 0xB8($a3)
/* 0078 */ lw     $t0, 0x4C($a3)
/* 007C */ lw     $v0, 0x4($s0)
/* 0080 */ bnel   $v0, $zero, .L128
/* 0084 */ lwc1   $f6, 0xC($v0)
/* 0088 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 008C */ lbu    $a0, 0x21($t0)
/* 0090 */ sw     $t0, 0x30($sp)
/* 0094 */ jalr   $t9
/* 0098 */ sw     $a3, 0x38($sp)
/* 009C */ lw     $gp, 0x18($sp)
/* 00A0 */ lw     $a3, 0x38($sp)
/* 00A4 */ lw     $t0, 0x30($sp)
/* 00A8 */ beqz   $v0, .L3EC
/* 00AC */ sw     $v0, 0x4($s0)
/* 00B0 */ lh     $a0, 0x1A($t0)
/* 00B4 */ addiu  $at, $zero, -0x1
/* 00B8 */ bne    $a0, $at, .LC8
/* 00BC */ nop
/* 00C0 */ b      .LEC
/* 00C4 */ sb     $zero, 0x1($s0)
.LC8:
/* 00C8 */ lw     $t9, GOT_bitTableGet($gp)
/* 00CC */ sw     $a3, 0x38($sp)
/* 00D0 */ sw     $t0, 0x30($sp)
/* 00D4 */ jalr   $t9
/* 00D8 */ nop
/* 00DC */ lw     $gp, 0x18($sp)
/* 00E0 */ lw     $a3, 0x38($sp)
/* 00E4 */ lw     $t0, 0x30($sp)
/* 00E8 */ sb     $v0, 0x1($s0)
.LEC:
/* 00EC */ lbu    $t6, 0x1($s0)
/* 00F0 */ beql   $t6, $zero, .L11C
/* 00F4 */ addiu  $t9, $zero, 0x2
/* 00F8 */ lh     $t7, 0x1E($t0)
/* 00FC */ addiu  $at, $zero, -0x1
/* 0100 */ addiu  $t8, $zero, 0x1
/* 0104 */ beql   $t7, $at, .L11C
/* 0108 */ addiu  $t9, $zero, 0x2
/* 010C */ sb     $t8, 0x0($s0)
/* 0110 */ b      .L124
/* 0114 */ lw     $v0, 0x4($s0)
/* 0118 */ addiu  $t9, $zero, 0x2
.L11C:
/* 011C */ sb     $t9, 0x0($s0)
/* 0120 */ lw     $v0, 0x4($s0)
.L124:
/* 0124 */ lwc1   $f6, 0xC($v0)
.L128:
/* 0128 */ addiu  $at, $zero, 0x1
/* 012C */ or     $a0, $a3, $zero
/* 0130 */ swc1   $f6, 0xC($a3)
/* 0134 */ lw     $t1, 0x4($s0)
/* 0138 */ lwc1   $f8, 0x10($t1)
/* 013C */ swc1   $f8, 0x10($a3)
/* 0140 */ lw     $t2, 0x4($s0)
/* 0144 */ lwc1   $f10, 0x14($t2)
/* 0148 */ swc1   $f10, 0x14($a3)
/* 014C */ lw     $t3, 0x4($s0)
/* 0150 */ lh     $t4, 0x0($t3)
/* 0154 */ sh     $t4, 0x0($a3)
/* 0158 */ lw     $t5, 0x4($s0)
/* 015C */ lh     $t6, 0x4($t5)
/* 0160 */ sh     $t6, 0x4($a3)
/* 0164 */ lw     $t7, 0x4($s0)
/* 0168 */ lh     $t8, 0x2($t7)
/* 016C */ sh     $t8, 0x2($a3)
/* 0170 */ lbu    $v1, 0x0($s0)
/* 0174 */ beq    $v1, $at, .L19C
/* 0178 */ addiu  $at, $zero, 0x2
/* 017C */ beq    $v1, $at, .L218
/* 0180 */ addiu  $at, $zero, 0x3
/* 0184 */ beq    $v1, $at, .L3CC
/* 0188 */ addiu  $at, $zero, 0x4
/* 018C */ beql   $v1, $at, .L3F0
/* 0190 */ lw     $ra, 0x1C($sp)
/* 0194 */ b      .L3F0
/* 0198 */ lw     $ra, 0x1C($sp)
.L19C:
/* 019C */ lw     $t9, GOT_text($gp)
/* 01A0 */ lw     $a1, 0x4($s0)
/* 01A4 */ sw     $t0, 0x30($sp)
/* 01A8 */ addiu  $t9, $t9, %lo(CClogpush_disablePrompt)
/* 01AC */ jalr   $t9
/* 01B0 */ sw     $a3, 0x38($sp)
/* 01B4 */ lw     $gp, 0x18($sp)
/* 01B8 */ lw     $t0, 0x30($sp)
/* 01BC */ lw     $a0, 0x38($sp)
/* 01C0 */ lw     $t9, GOT_gDLL_animseq($gp)
/* 01C4 */ lh     $a1, 0x1E($t0)
/* 01C8 */ lw     $t9, 0x0($t9)
/* 01CC */ lw     $t1, 0x0($t9)
/* 01D0 */ lw     $t9, 0x54($t1)  # gDLL_animseq[20]
/* 01D4 */ jalr   $t9
/* 01D8 */ nop
/* 01DC */ lw     $gp, 0x18($sp)
/* 01E0 */ lw     $t0, 0x30($sp)
/* 01E4 */ lw     $a1, 0x38($sp)
/* 01E8 */ lw     $t2, GOT_gDLL_animseq($gp)
/* 01EC */ lbu    $a0, 0x22($t0)
/* 01F0 */ lbu    $a2, 0x20($t0)
/* 01F4 */ lw     $t2, 0x0($t2)
/* 01F8 */ lw     $t3, 0x0($t2)
/* 01FC */ lw     $t9, 0x48($t3)  # gDLL_animseq[17]
/* 0200 */ jalr   $t9
/* 0204 */ nop
/* 0208 */ lw     $gp, 0x18($sp)
/* 020C */ addiu  $t4, $zero, 0x4
/* 0210 */ b      .L3EC
/* 0214 */ sb     $t4, 0x0($s0)
.L218:
/* 0218 */ lbu    $t5, 0x1($s0)
/* 021C */ beql   $t5, $zero, .L260
/* 0220 */ lh     $a0, 0x18($t0)
/* 0224 */ lbu    $t6, 0x23($t0)
/* 0228 */ andi   $t7, $t6, 0x1
/* 022C */ bnel   $t7, $zero, .L260
/* 0230 */ lh     $a0, 0x18($t0)
/* 0234 */ lw     $t9, GOT_text($gp)
/* 0238 */ or     $a0, $a3, $zero
/* 023C */ lw     $a1, 0x4($s0)
/* 0240 */ addiu  $t9, $t9, %lo(CClogpush_disablePrompt)
/* 0244 */ jalr   $t9
/* 0248 */ nop
/* 024C */ lw     $gp, 0x18($sp)
/* 0250 */ addiu  $t8, $zero, 0x4
/* 0254 */ b      .L3EC
/* 0258 */ sb     $t8, 0x0($s0)
/* 025C */ lh     $a0, 0x18($t0)
.L260:
/* 0260 */ addiu  $at, $zero, -0x1
/* 0264 */ beql   $a0, $at, .L2BC
/* 0268 */ lbu    $t2, 0xAF($a3)
/* 026C */ lw     $t9, GOT_bitTableGet($gp)
/* 0270 */ sw     $a3, 0x38($sp)
/* 0274 */ sw     $t0, 0x30($sp)
/* 0278 */ jalr   $t9
/* 027C */ nop
/* 0280 */ lw     $gp, 0x18($sp)
/* 0284 */ lw     $a3, 0x38($sp)
/* 0288 */ bnez   $v0, .L2B8
/* 028C */ lw     $t0, 0x30($sp)
/* 0290 */ lw     $t9, GOT_text($gp)
/* 0294 */ or     $a0, $a3, $zero
/* 0298 */ lw     $a1, 0x4($s0)
/* 029C */ addiu  $t9, $t9, %lo(CClogpush_disablePrompt)
/* 02A0 */ jalr   $t9
/* 02A4 */ nop
/* 02A8 */ lw     $gp, 0x18($sp)
/* 02AC */ addiu  $t1, $zero, 0x3
/* 02B0 */ b      .L3EC
/* 02B4 */ sb     $t1, 0x0($s0)
.L2B8:
/* 02B8 */ lbu    $t2, 0xAF($a3)
.L2BC:
/* 02BC */ andi   $t3, $t2, 0x1
/* 02C0 */ beql   $t3, $zero, .L3B0
/* 02C4 */ lw     $v0, 0x4($s0)
/* 02C8 */ lh     $a0, 0x1C($t0)
/* 02CC */ addiu  $at, $zero, -0x1
/* 02D0 */ beql   $a0, $at, .L30C
/* 02D4 */ lbu    $t5, 0x23($t0)
/* 02D8 */ lw     $t9, GOT_gDLL_hud($gp)
/* 02DC */ sw     $a3, 0x38($sp)
/* 02E0 */ sw     $t0, 0x30($sp)
/* 02E4 */ lw     $t9, 0x0($t9)
/* 02E8 */ lw     $t4, 0x0($t9)
/* 02EC */ lw     $t9, 0x20($t4)  # gDLL_hud[7]
/* 02F0 */ jalr   $t9
/* 02F4 */ nop
/* 02F8 */ lw     $gp, 0x18($sp)
/* 02FC */ lw     $a3, 0x38($sp)
/* 0300 */ beqz   $v0, .L3AC
/* 0304 */ lw     $t0, 0x30($sp)
/* 0308 */ lbu    $t5, 0x23($t0)
.L30C:
/* 030C */ or     $a1, $zero, $zero
/* 0310 */ andi   $t6, $t5, 0x2
/* 0314 */ beql   $t6, $zero, .L340
/* 0318 */ lh     $a0, 0x1A($t0)
/* 031C */ lw     $t9, GOT_bitTableSet($gp)
/* 0320 */ lh     $a0, 0x18($t0)
/* 0324 */ sw     $t0, 0x30($sp)
/* 0328 */ jalr   $t9
/* 032C */ sw     $a3, 0x38($sp)
/* 0330 */ lw     $gp, 0x18($sp)
/* 0334 */ lw     $a3, 0x38($sp)
/* 0338 */ lw     $t0, 0x30($sp)
/* 033C */ lh     $a0, 0x1A($t0)
.L340:
/* 0340 */ addiu  $at, $zero, -0x1
/* 0344 */ beql   $a0, $at, .L370
/* 0348 */ lbu    $t7, 0xAF($a3)
/* 034C */ lw     $t9, GOT_bitTableSet($gp)
/* 0350 */ addiu  $a1, $zero, 0x1
/* 0354 */ sw     $a3, 0x38($sp)
/* 0358 */ jalr   $t9
/* 035C */ sw     $t0, 0x30($sp)
/* 0360 */ lw     $gp, 0x18($sp)
/* 0364 */ lw     $a3, 0x38($sp)
/* 0368 */ lw     $t0, 0x30($sp)
/* 036C */ lbu    $t7, 0xAF($a3)
.L370:
/* 0370 */ lw     $t2, GOT_gDLL_animseq($gp)
/* 0374 */ addiu  $t1, $zero, 0x1
/* 0378 */ ori    $t8, $t7, 0x8
/* 037C */ sb     $t8, 0xAF($a3)
/* 0380 */ sb     $t1, 0x1($s0)
/* 0384 */ lw     $t2, 0x0($t2)
/* 0388 */ lbu    $a0, 0x22($t0)
/* 038C */ or     $a1, $a3, $zero
/* 0390 */ lw     $t3, 0x0($t2)
/* 0394 */ addiu  $a2, $zero, -0x1
/* 0398 */ lw     $t9, 0x48($t3)  # gDLL_animseq[17]
/* 039C */ jalr   $t9
/* 03A0 */ nop
/* 03A4 */ b      .L3EC
/* 03A8 */ lw     $gp, 0x18($sp)
.L3AC:
/* 03AC */ lw     $v0, 0x4($s0)
.L3B0:
/* 03B0 */ lbu    $t4, 0xAF($v0)
/* 03B4 */ ori    $t5, $t4, 0x20
/* 03B8 */ sb     $t5, 0xAF($v0)
/* 03BC */ lbu    $t6, 0xAF($a3)
/* 03C0 */ andi   $t7, $t6, 0xFFF7
/* 03C4 */ b      .L3EC
/* 03C8 */ sb     $t7, 0xAF($a3)
.L3CC:
/* 03CC */ lw     $t9, GOT_bitTableGet($gp)
/* 03D0 */ lh     $a0, 0x18($t0)
/* 03D4 */ jalr   $t9
/* 03D8 */ nop
/* 03DC */ beqz   $v0, .L3EC
/* 03E0 */ lw     $gp, 0x18($sp)
/* 03E4 */ addiu  $t8, $zero, 0x2
/* 03E8 */ sb     $t8, 0x0($s0)
.L3EC:
/* 03EC */ lw     $ra, 0x1C($sp)
.L3F0:
/* 03F0 */ lw     $s0, 0x14($sp)
/* 03F4 */ addiu  $sp, $sp, 0x38
/* 03F8 */ jr     $ra
/* 03FC */ nop

# export 2
glabel CClogpush_update
/* 0400 */ lui    $gp, 0x0
/* 0404 */ ori    $gp, $gp, 0x0
/* 0408 */ nop
/* 040C */ addiu  $sp, $sp, -0x20
/* 0410 */ sw     $ra, 0x1C($sp)
/* 0414 */ sw     $gp, 0x18($sp)
/* 0418 */ lw     $t6, 0x50($a0)
/* 041C */ lw     $t7, 0x44($t6)
/* 0420 */ andi   $t8, $t7, 0x1
/* 0424 */ beql   $t8, $zero, .L44C
/* 0428 */ lw     $ra, 0x1C($sp)
/* 042C */ lw     $t9, 0x74($a0)
/* 0430 */ beql   $t9, $zero, .L44C
/* 0434 */ lw     $ra, 0x1C($sp)
/* 0438 */ lw     $t9, GOT_objUpdateDefPoints($gp)
/* 043C */ jalr   $t9
/* 0440 */ nop
/* 0444 */ lw     $gp, 0x18($sp)
/* 0448 */ lw     $ra, 0x1C($sp)
.L44C:
/* 044C */ addiu  $sp, $sp, 0x20
/* 0450 */ jr     $ra
/* 0454 */ nop

# export 3
glabel CClogpush_print
/* 0458 */ lui    $gp, 0x0
/* 045C */ ori    $gp, $gp, 0x0
/* 0460 */ nop
/* 0464 */ addiu  $sp, $sp, -0x28
/* 0468 */ sw     $ra, 0x24($sp)
/* 046C */ sw     $gp, 0x20($sp)
/* 0470 */ lb     $t6, 0x3F($sp)
/* 0474 */ lw     $t7, 0x38($sp)
/* 0478 */ lui    $at, 0x3F80
/* 047C */ beql   $t6, $zero, .L4A0
/* 0480 */ lw     $ra, 0x24($sp)
/* 0484 */ lw     $t9, GOT_objDrawModel($gp)
/* 0488 */ mtc1   $at, $f18
/* 048C */ sw     $t7, 0x10($sp)
/* 0490 */ jalr   $t9
/* 0494 */ swc1   $f18, 0x14($sp)
/* 0498 */ lw     $gp, 0x20($sp)
/* 049C */ lw     $ra, 0x24($sp)
.L4A0:
/* 04A0 */ addiu  $sp, $sp, 0x28
/* 04A4 */ jr     $ra
/* 04A8 */ nop

# export 4
glabel CClogpush_free
/* 04AC */ sw     $a0, 0x0($sp)
/* 04B0 */ sw     $a1, 0x4($sp)
/* 04B4 */ jr     $ra
/* 04B8 */ nop

# export 5
glabel CClogpush_getModelFlags
/* 04BC */ sw     $a0, 0x0($sp)
/* 04C0 */ or     $v0, $zero, $zero
/* 04C4 */ jr     $ra
/* 04C8 */ nop

# export 6
glabel CClogpush_getStateSize
/* 04CC */ sw     $a0, 0x0($sp)
/* 04D0 */ sw     $a1, 0x4($sp)
/* 04D4 */ addiu  $v0, $zero, 0x8
/* 04D8 */ jr     $ra
/* 04DC */ nop

# flags of both objects so that it cannot be used
glabel CClogpush_disablePrompt
/* 04E0 */ lbu    $t6, 0xAF($a1)
/* 04E4 */ andi   $t7, $t6, 0xFFDF
/* 04E8 */ sb     $t7, 0xAF($a1)
/* 04EC */ lbu    $t8, 0xAF($a0)
/* 04F0 */ ori    $t9, $t8, 0x8
/* 04F4 */ sb     $t9, 0xAF($a0)
/* 04F8 */ jr     $ra
/* 04FC */ nop
