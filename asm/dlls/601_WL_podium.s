# DLL 601 (id 0x8188): WL_podium (objects: WL_podium)
# text 0x4D0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   WL_podium_ctor
dll_dtor   WL_podium_dtor
dll_export WL_podium_setup  # 0
dll_export WL_podium_control  # 1
dll_export WL_podium_update  # 2
dll_export WL_podium_print  # 3
dll_export WL_podium_free  # 4
dll_export WL_podium_getModelFlags  # 5
dll_export WL_podium_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objSetModelNo, 0x14
got_import gDLL_animseq, 0x18
got_import bitTableSet, 0x1C
got_import gDLL_hud, 0x20
got_import gDLL_gameplay, 0x24
got_import objDrawModel, 0x28
got_import gDLL_amsfx, 0x2C
dll_gp_relocs
    .word WL_podium_setup
    .word WL_podium_control
    .word WL_podium_print
    .word WL_podium_free
    .word WL_podium_seqCallback
dll_data_relocs
dll_got_end

dll_text

glabel WL_podium_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WL_podium_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WL_podium_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ or     $a3, $a1, $zero
/* 0040 */ lw     $t6, GOT_text($gp)
/* 0044 */ lw     $v0, 0xB8($a2)
/* 0048 */ addiu  $at, $zero, -0x1
/* 004C */ addiu  $t6, $t6, %lo(WL_podium_seqCallback)
/* 0050 */ sw     $t6, 0xBC($a2)
/* 0054 */ lb     $t7, 0x18($a3)
/* 0058 */ sw     $zero, 0xDC($a2)
/* 005C */ sll    $t8, $t7, 8
/* 0060 */ sh     $t8, 0x0($a2)
/* 0064 */ lh     $t9, 0x1E($a3)
/* 0068 */ sh     $t9, 0x4($v0)
/* 006C */ lh     $t0, 0x20($a3)
/* 0070 */ sh     $t0, 0x6($v0)
/* 0074 */ lb     $t1, 0x19($a3)
/* 0078 */ lh     $t2, 0x6($v0)
/* 007C */ sh     $t1, 0x8($v0)
/* 0080 */ beq    $t2, $at, .LEC
/* 0084 */ sw     $t2, 0x20($sp)
/* 0088 */ lw     $t9, GOT_bitTableGet($gp)
/* 008C */ or     $a0, $t2, $zero
/* 0090 */ sw     $a2, 0x28($sp)
/* 0094 */ jalr   $t9
/* 0098 */ sw     $a3, 0x2C($sp)
/* 009C */ lw     $gp, 0x18($sp)
/* 00A0 */ lw     $a2, 0x28($sp)
/* 00A4 */ beqz   $v0, .LEC
/* 00A8 */ lw     $a3, 0x2C($sp)
/* 00AC */ lui    $at, 0x41C8
/* 00B0 */ mtc1   $at, $f6
/* 00B4 */ lwc1   $f4, 0xC($a3)
/* 00B8 */ or     $a0, $a2, $zero
/* 00BC */ addiu  $a1, $zero, 0x1
/* 00C0 */ add.s  $f8, $f4, $f6
/* 00C4 */ swc1   $f8, 0x10($a2)
/* 00C8 */ lw     $t9, GOT_objSetModelNo($gp)
/* 00CC */ sw     $a2, 0x28($sp)
/* 00D0 */ jalr   $t9
/* 00D4 */ nop
/* 00D8 */ lw     $a2, 0x28($sp)
/* 00DC */ lw     $gp, 0x18($sp)
/* 00E0 */ lbu    $t4, 0xAF($a2)
/* 00E4 */ ori    $t5, $t4, 0x8
/* 00E8 */ sb     $t5, 0xAF($a2)
.LEC:
/* 00EC */ lw     $ra, 0x1C($sp)
/* 00F0 */ addiu  $sp, $sp, 0x28
/* 00F4 */ jr     $ra
/* 00F8 */ nop

# export 1
glabel WL_podium_control
/* 00FC */ lui    $gp, 0x0
/* 0100 */ ori    $gp, $gp, 0x0
/* 0104 */ nop
/* 0108 */ addiu  $sp, $sp, -0x28
/* 010C */ sw     $s0, 0x14($sp)
/* 0110 */ or     $s0, $a0, $zero
/* 0114 */ sw     $ra, 0x1C($sp)
/* 0118 */ sw     $gp, 0x18($sp)
/* 011C */ lw     $t6, 0xB8($s0)
/* 0120 */ sw     $t6, 0x24($sp)
/* 0124 */ lbu    $t7, 0xAF($s0)
/* 0128 */ andi   $t8, $t7, 0x4
/* 012C */ beqz   $t8, .L190
/* 0130 */ nop
/* 0134 */ lw     $t9, GOT_bitTableGet($gp)
/* 0138 */ addiu  $a0, $zero, 0x912
/* 013C */ jalr   $t9
/* 0140 */ nop
/* 0144 */ bnez   $v0, .L190
/* 0148 */ lw     $gp, 0x18($sp)
/* 014C */ lw     $t9, GOT_gDLL_animseq($gp)
/* 0150 */ addiu  $a0, $zero, 0x2
/* 0154 */ or     $a1, $s0, $zero
/* 0158 */ lw     $t9, 0x0($t9)
/* 015C */ addiu  $a2, $zero, -0x1
/* 0160 */ lw     $t0, 0x0($t9)
/* 0164 */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 0168 */ jalr   $t9
/* 016C */ nop
/* 0170 */ lw     $gp, 0x18($sp)
/* 0174 */ addiu  $a0, $zero, 0x912
/* 0178 */ addiu  $a1, $zero, 0x1
/* 017C */ lw     $t9, GOT_bitTableSet($gp)
/* 0180 */ jalr   $t9
/* 0184 */ nop
/* 0188 */ b      .L2D8
/* 018C */ lw     $gp, 0x18($sp)
.L190:
/* 0190 */ lw     $t9, GOT_bitTableGet($gp)
/* 0194 */ lw     $t1, 0x24($sp)
/* 0198 */ jalr   $t9
/* 019C */ lh     $a0, 0x4($t1)
/* 01A0 */ beqz   $v0, .L1B8
/* 01A4 */ lw     $gp, 0x18($sp)
/* 01A8 */ lbu    $t2, 0xAF($s0)
/* 01AC */ andi   $t3, $t2, 0xFFEF
/* 01B0 */ b      .L1C4
/* 01B4 */ sb     $t3, 0xAF($s0)
.L1B8:
/* 01B8 */ lbu    $t4, 0xAF($s0)
/* 01BC */ ori    $t5, $t4, 0x10
/* 01C0 */ sb     $t5, 0xAF($s0)
.L1C4:
/* 01C4 */ lbu    $t6, 0xAF($s0)
/* 01C8 */ andi   $t7, $t6, 0x4
/* 01CC */ beql   $t7, $zero, .L290
/* 01D0 */ lw     $t0, 0x24($sp)
/* 01D4 */ lw     $t0, GOT_gDLL_hud($gp)
/* 01D8 */ lw     $t8, 0x24($sp)
/* 01DC */ lw     $t0, 0x0($t0)
/* 01E0 */ lh     $a0, 0x4($t8)
/* 01E4 */ lw     $t9, 0x0($t0)
/* 01E8 */ lw     $t9, 0x20($t9)  # gDLL_hud[7]
/* 01EC */ jalr   $t9
/* 01F0 */ nop
/* 01F4 */ beqz   $v0, .L28C
/* 01F8 */ lw     $gp, 0x18($sp)
/* 01FC */ lw     $t1, 0xDC($s0)
/* 0200 */ bnel   $t1, $zero, .L290
/* 0204 */ lw     $t0, 0x24($sp)
/* 0208 */ lw     $t2, GOT_gDLL_gameplay($gp)
/* 020C */ lb     $a0, 0xAC($s0)
/* 0210 */ lw     $t2, 0x0($t2)
/* 0214 */ lw     $t3, 0x0($t2)
/* 0218 */ lw     $t9, 0x40($t3)  # gDLL_gameplay[15]
/* 021C */ jalr   $t9
/* 0220 */ nop
/* 0224 */ addiu  $at, $zero, 0x3
/* 0228 */ bne    $v0, $at, .L25C
/* 022C */ lw     $gp, 0x18($sp)
/* 0230 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 0234 */ addiu  $a0, $zero, 0x1
/* 0238 */ or     $a1, $s0, $zero
/* 023C */ lw     $t4, 0x0($t4)
/* 0240 */ addiu  $a2, $zero, -0x1
/* 0244 */ lw     $t5, 0x0($t4)
/* 0248 */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 024C */ jalr   $t9
/* 0250 */ nop
/* 0254 */ b      .L284
/* 0258 */ lw     $gp, 0x18($sp)
.L25C:
/* 025C */ lw     $t6, GOT_gDLL_animseq($gp)
/* 0260 */ or     $a0, $zero, $zero
/* 0264 */ or     $a1, $s0, $zero
/* 0268 */ lw     $t6, 0x0($t6)
/* 026C */ addiu  $a2, $zero, -0x1
/* 0270 */ lw     $t7, 0x0($t6)
/* 0274 */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 0278 */ jalr   $t9
/* 027C */ nop
/* 0280 */ lw     $gp, 0x18($sp)
.L284:
/* 0284 */ addiu  $t8, $zero, 0x1
/* 0288 */ sw     $t8, 0xDC($s0)
.L28C:
/* 028C */ lw     $t0, 0x24($sp)
.L290:
/* 0290 */ addiu  $at, $zero, -0x1
/* 0294 */ lh     $a0, 0x6($t0)
/* 0298 */ beql   $a0, $at, .L2DC
/* 029C */ lw     $ra, 0x1C($sp)
/* 02A0 */ lw     $t9, GOT_bitTableGet($gp)
/* 02A4 */ jalr   $t9
/* 02A8 */ nop
/* 02AC */ beqz   $v0, .L2D8
/* 02B0 */ lw     $gp, 0x18($sp)
/* 02B4 */ lb     $t1, 0xAD($s0)
/* 02B8 */ bnel   $t1, $zero, .L2DC
/* 02BC */ lw     $ra, 0x1C($sp)
/* 02C0 */ lw     $t9, GOT_objSetModelNo($gp)
/* 02C4 */ or     $a0, $s0, $zero
/* 02C8 */ addiu  $a1, $zero, 0x1
/* 02CC */ jalr   $t9
/* 02D0 */ nop
/* 02D4 */ lw     $gp, 0x18($sp)
.L2D8:
/* 02D8 */ lw     $ra, 0x1C($sp)
.L2DC:
/* 02DC */ lw     $s0, 0x14($sp)
/* 02E0 */ addiu  $sp, $sp, 0x28
/* 02E4 */ jr     $ra
/* 02E8 */ nop

# export 2
glabel WL_podium_update
/* 02EC */ sw     $a0, 0x0($sp)
/* 02F0 */ jr     $ra
/* 02F4 */ nop

# export 3
glabel WL_podium_print
/* 02F8 */ lui    $gp, 0x0
/* 02FC */ ori    $gp, $gp, 0x0
/* 0300 */ nop
/* 0304 */ addiu  $sp, $sp, -0x28
/* 0308 */ sw     $ra, 0x24($sp)
/* 030C */ sw     $gp, 0x20($sp)
/* 0310 */ lb     $t6, 0x3F($sp)
/* 0314 */ lw     $t7, 0x38($sp)
/* 0318 */ lui    $at, 0x3F80
/* 031C */ beql   $t6, $zero, .L340
/* 0320 */ lw     $ra, 0x24($sp)
/* 0324 */ lw     $t9, GOT_objDrawModel($gp)
/* 0328 */ mtc1   $at, $f18
/* 032C */ sw     $t7, 0x10($sp)
/* 0330 */ jalr   $t9
/* 0334 */ swc1   $f18, 0x14($sp)
/* 0338 */ lw     $gp, 0x20($sp)
/* 033C */ lw     $ra, 0x24($sp)
.L340:
/* 0340 */ addiu  $sp, $sp, 0x28
/* 0344 */ jr     $ra
/* 0348 */ nop

# export 4
glabel WL_podium_free
/* 034C */ lui    $gp, 0x0
/* 0350 */ ori    $gp, $gp, 0x0
/* 0354 */ nop
/* 0358 */ addiu  $sp, $sp, -0x20
/* 035C */ sw     $ra, 0x1C($sp)
/* 0360 */ sw     $gp, 0x18($sp)
/* 0364 */ sw     $a1, 0x24($sp)
/* 0368 */ lw     $v0, 0xB8($a0)
/* 036C */ lw     $a1, 0x0($v0)
/* 0370 */ beql   $a1, $zero, .L39C
/* 0374 */ lw     $ra, 0x1C($sp)
/* 0378 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 037C */ or     $a0, $a1, $zero
/* 0380 */ lw     $t6, 0x0($t6)
/* 0384 */ lw     $t7, 0x0($t6)
/* 0388 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 038C */ jalr   $t9
/* 0390 */ nop
/* 0394 */ lw     $gp, 0x18($sp)
/* 0398 */ lw     $ra, 0x1C($sp)
.L39C:
/* 039C */ addiu  $sp, $sp, 0x20
/* 03A0 */ jr     $ra
/* 03A4 */ nop

# export 5
glabel WL_podium_getModelFlags
/* 03A8 */ sw     $a0, 0x0($sp)
/* 03AC */ or     $v0, $zero, $zero
/* 03B0 */ jr     $ra
/* 03B4 */ nop

# export 6
glabel WL_podium_getStateSize
/* 03B8 */ sw     $a0, 0x0($sp)
/* 03BC */ sw     $a1, 0x4($sp)
/* 03C0 */ addiu  $v0, $zero, 0xC
/* 03C4 */ jr     $ra
/* 03C8 */ nop

# sequence callback; event 1 sets its game bit
glabel WL_podium_seqCallback
/* 03CC */ lui    $gp, 0x0
/* 03D0 */ ori    $gp, $gp, 0x0
/* 03D4 */ nop
/* 03D8 */ addiu  $sp, $sp, -0x38
/* 03DC */ sw     $s4, 0x24($sp)
/* 03E0 */ sw     $s3, 0x20($sp)
/* 03E4 */ or     $s3, $a0, $zero
/* 03E8 */ or     $s4, $a2, $zero
/* 03EC */ sw     $ra, 0x34($sp)
/* 03F0 */ sw     $gp, 0x30($sp)
/* 03F4 */ sw     $s6, 0x2C($sp)
/* 03F8 */ sw     $s5, 0x28($sp)
/* 03FC */ sw     $s2, 0x1C($sp)
/* 0400 */ sw     $s1, 0x18($sp)
/* 0404 */ sw     $s0, 0x14($sp)
/* 0408 */ sw     $a1, 0x3C($sp)
/* 040C */ sw     $a3, 0x44($sp)
/* 0410 */ lbu    $v1, 0x98($s4)
/* 0414 */ lw     $s2, 0xB8($s3)
/* 0418 */ sb     $zero, 0x62($s4)
/* 041C */ blez   $v1, .L4A0
/* 0420 */ or     $s1, $zero, $zero
/* 0424 */ or     $s0, $s4, $zero
/* 0428 */ addiu  $s6, $zero, -0x1
/* 042C */ addiu  $s5, $zero, 0x1
.L430:
/* 0430 */ lbu    $v0, 0x8E($s0)
/* 0434 */ beql   $v0, $zero, .L494
/* 0438 */ addiu  $s1, $s1, 0x1
/* 043C */ bnel   $s5, $v0, .L48C
/* 0440 */ sb     $zero, 0x8E($s0)
/* 0444 */ lh     $a0, 0x6($s2)
/* 0448 */ beql   $s6, $a0, .L48C
/* 044C */ sb     $zero, 0x8E($s0)
/* 0450 */ lw     $t9, GOT_bitTableGet($gp)
/* 0454 */ jalr   $t9
/* 0458 */ nop
/* 045C */ bnez   $v0, .L488
/* 0460 */ lw     $gp, 0x30($sp)
/* 0464 */ lw     $t9, GOT_bitTableSet($gp)
/* 0468 */ lh     $a0, 0x6($s2)
/* 046C */ addiu  $a1, $zero, 0x1
/* 0470 */ jalr   $t9
/* 0474 */ nop
/* 0478 */ lbu    $t6, 0xAF($s3)
/* 047C */ lw     $gp, 0x30($sp)
/* 0480 */ ori    $t7, $t6, 0x8
/* 0484 */ sb     $t7, 0xAF($s3)
.L488:
/* 0488 */ sb     $zero, 0x8E($s0)
.L48C:
/* 048C */ lbu    $v1, 0x98($s4)
/* 0490 */ addiu  $s1, $s1, 0x1
.L494:
/* 0494 */ slt    $at, $s1, $v1
/* 0498 */ bnez   $at, .L430
/* 049C */ addiu  $s0, $s0, 0x1
.L4A0:
/* 04A0 */ or     $v0, $zero, $zero
/* 04A4 */ lw     $ra, 0x34($sp)
/* 04A8 */ lw     $s0, 0x14($sp)
/* 04AC */ lw     $s1, 0x18($sp)
/* 04B0 */ lw     $s2, 0x1C($sp)
/* 04B4 */ lw     $s3, 0x20($sp)
/* 04B8 */ lw     $s4, 0x24($sp)
/* 04BC */ lw     $s5, 0x28($sp)
/* 04C0 */ lw     $s6, 0x2C($sp)
/* 04C4 */ jr     $ra
/* 04C8 */ addiu  $sp, $sp, 0x38
/* 04CC */ nop
